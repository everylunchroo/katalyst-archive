return function()
	return function(CTX)
		local e = game:GetService("Players")
		local j = game:GetService("ReplicatedStorage")
		local l = game:GetService("RunService")
		local m = game:GetService("TweenService")
		local o = game:GetService("UserInputService")
		local u = game:GetService("ProximityPromptService")
		local z = game:GetService("TeleportService")
		local A = game:GetService("HttpService")
		local B = game:GetService("Lighting")
		local C = game:GetService("VirtualUser")
		local D = e.LocalPlayer
		local E = CTX.ZeroUI()
		local F = "MOBILE_Your_Bizarre_Adventure"
		local G = {
			"Whitesnake",
			"White Album",
			"King Crimson",
			"The World",
			"Star Platinum",
			"Crazy Diamond",
			"Gold Experience",
			"Killer Queen",
			"Magician's Red",
			"Purple Haze",
			"Sticky Fingers",
			"Mr. President",
			"Aerosmith",
			"Cream",
			"Beach Boy",
			"Red Hot Chili Pepper",
			"The Hand",
			"Anubis",
			"Stone Free",
			"Six Pistols",
			"Hermit Purple",
			"Hierophant Green",
			"Silver Chariot",
			"Soft & Wet",
			"The World Alternate Universe",
			"Scary Monsters",
			"Tusk ACT 1",
			"D4C",
		}
		local H = {
			"Any Shiny",
			"Star Waifu",
			"Star Waifu: The World",
			"Shadow The Waifu",
			"OVA Platinum",
			"Ghost World",
			"The World 2",
			"Manga Crimson",
			"Female Hando",
			"One Above All",
			"Spirit Bomb Sword",
			"Jack-o-Platinum",
			"Tomb Crypt Tusk",
			"Tusk Dark Determination",
			"STW Alternate",
			"Biblically Accurate Experience",
			"Golden Retribution",
			"The Greatest Peak",
			"Hidden Leaf Hero",
			"The Control Devil",
			"Warhammer Titan",
		}
		local I = {
			"Mysterious Arrow",
			"Rokakaka",
			"Pure Rokakaka",
			"Rib Cage of The Saint's Corpse",
			"Gold Coin",
			"Diamond",
			"Quinton's Glove",
			"Ancient Scroll",
			"Steel Ball",
			"Stone Mask",
			"Zeppelin's Headband",
			"DIO's Diary",
			"Left Arm of The Saint's Corpse",
			"Pelvis of The Saint's Corpse",
			"Heart of The Saint's Corpse",
			"Lucky Arrow",
			"Lucky Stone Mask",
		}
		local J = {
			"Auto (Best for Level)",
			"Officer Sam [Lvl. 1+]",
			"Deputy Bertrude [Lvl. 10+]",
			"Homeless Man Jill [Lvl. 15+]",
			"Dracula [Lvl. 20+]",
			"Dio [Lvl. 35+]",
			"Jotaro Kujo",
			"Heaven Ascension Dio",
		}
		local K = {
			{ Label = "1x Rokakaka ($2,500)", RemoteName = "1x Rokakaka" },
			{ Label = "1x Pure Rokakaka ($4,000)", RemoteName = "1x Pure Rokakaka" },
			{ Label = "1x Rib Cage ($3,500)", RemoteName = "1x Rib Cage of the Saint's Corpse" },
			{ Label = "1x Mysterious Arrow", RemoteName = "1x Mysterious Arrow" },
			{ Label = "1x DIO's Diary ($20,000)", RemoteName = "1x DIO's Diary" },
			{ Label = "1x Left Arm of the Saint's Corpse", RemoteName = "1x Left Arm of the Saint's Corpse" },
			{ Label = "1x Pelvis ($45,000)", RemoteName = "1x Pelvis of The Saint's Corpse" },
		}
		local L = {
			["Safe Zone"] = _cf(0, 220, 0),
			["Train Station"] = _cf(-215, 3, -445),
			["Naples' Sewers"] = _cf(-350, -35, 110),
			["Coliseum"] = _cf(-685, 3, -155),
			["Parking Lot"] = _cf(255, 3, -165),
			["Prison Bridge"] = _cf(1080, 3, 220),
			["Merchants Keep"] = _cf(-110, 3, 290),
			["Tallest Peak"] = _cf(-135, 315, -180),
		}
		local M = {
			MAIN_ItemsToFarm = {
				["Mysterious Arrow"] = _T,
				["Rokakaka"] = _T,
				["Lucky Arrow"] = _T,
				["Rib Cage of The Saint's Corpse"] = _T,
			},
			MAIN_ItemFarmMethod = "Tween",
			MAIN_EnableItemFarm = _F,
			MAIN_ItemSpawnNotifier = _F,
			MAIN_NotifyOnlySelectedItems = _F,
			MAIN_ServerHopOnEmpty = _F,
			MAIN_BuyItemsWhileFarming = _F,
			MAIN_ItemsToSellWhileFarming = { ["Gold Coin"] = _T, ["Diamond"] = _T },
			MAIN_WhenToSell = "Full",
			MAIN_IF_PickupBaseSeconds = 0.25,
			MAIN_IF_HopOnEmptyWaitSeconds = 12,
			LF_QuestSelect = "Auto (Best for Level)",
			LF_FarmingMethod = "Auto (Detect)",
			LF_FarmPosition = "Below",
			LF_FarmDistance = 8,
			LF_KillDelay = 0.1,
			LF_Toggle = _F,
			NQ_Toggle = _F,
			PF_PlayerSelect = "",
			PF_Toggle = _F,
			FARM_AutoHamonCharge = _F,
			FARM_HamonChargeStart = 20,
			FARM_HamonChargeEnd = 90,
			MAIN_StandsToFarm = {},
			MAIN_StopOnAnyShiny = _F,
			MAIN_SwapSlotOnDesired = _F,
			MAIN_EnableStandFarm = _F,
			MAIN_ShinyTarget = "Any Shiny",
			MAIN_EnableShinyFarm = _F,
			MAIN_EnableRibFarm = _F,
			MAIN_PityGoal = 3.0,
			MAIN_EnablePityFarm = _F,
			MAIN_DisplayPityHUD = _F,
			MAIN_PityAutoBuyMaterials = _F,
			MAIN_HopModePity = "Smallest",
			AS_AutoPrestige = _F,
			AS_AutoTuskStopAt = "ACT 4",
			AS_AutoTA4 = _F,
			MAIN_EnableAutoMIH = _F,
			LF_AutoSTW = _F,
			AS_AutoWRFarm = _F,
			AS_AutoWRRefillRokas = _F,
			SET_StandToggleRetryCap = 6,
			SET_PityRollRetryCap = 12,
			SET_PityBuyBuffer = 2,
			NPC_ShopItem = "1x Rokakaka ($2,500)",
			MAIN_AutoBuyLuckyArrow = _F,
			MISC_AutoGamble = _F,
			DLG_FinishNpc = "",
			COMBAT_AutoParry = _F,
			COMBAT_AutoParryDistance = 18,
			COMBAT_AutoParryTiming = 60,
			COMBAT_AutoBarrage = _F,
			COMBAT_AutoBarrageRadius = 12,
			COMBAT_CamLock_Enabled = _F,
			COMBAT_CamLock_TargetPart = "HumanoidRootPart",
			COMBAT_CamLock_FOV = 220,
			COMBAT_CamLock_Smoothing = 0.25,
			COMBAT_FlyingPilot = _F,
			COMBAT_InfPilotRange = _F,
			COMBAT_PilotSpeedChanger = _F,
			COMBAT_PilotSpeed = 48,
			SA_TargetName = "",
			SA_StandAttach = _F,
			SA_ViewStand = _F,
			COMBAT_SF_PlayerSelect = "",
			COMBAT_SF_KillEnabled = _F,
			TROLL_Kidnap_PlayerSelect = "",
			AntiTimestop = _F,
			ANTI_ChariotRequiem = _F,
			AntiVampBurn = _F,
			YBAntiFling = _F,
			PlayerESPEnabled = _F,
			PlayerESPColor = _cr(0, 210, 255),
			ShowLocalESP = _F,
			ESPTargetPlayer = "All",
			YBMobESP = _F,
			YBMobESPColor = _cr(255, 105, 80),
			YBMobESPMaxDist = 2500,
			YBItemESP = _F,
			YBItemESPColor = _cr(255, 225, 70),
			Fly = _F,
			YBFlySpeed = 90,
			Speedhack = _F,
			YBSpeed = 42,
			LOCAL_AutoSprint = _F,
			LOCAL_InfiniteDash = _F,
			LOCAL_DashPower = 80,
			LOCAL_DashDelay = 0.4,
			YBInfJump = _F,
			YBJumpHeight = 52,
			YBBunnyHop = _F,
			YBSpinbot = _F,
			YBSpinSpeed = 20,
			Noclip = _F,
			YBAutoRetreat = _F,
			YBRetreatAt = 25,
			TP_Location = "Safe Zone",
			YBDeathReturn = _F,
			LastDeathPos = nil,
			YBFullbright = _F,
			YBFov = _F,
			YBFovValue = 75,
			YBInfZoom = _F,
			YBHideMap = _F,
			MISC_LowGraphics = _F,
			YBPotato = _F,
			YBNo3D = _F,
			YBNearbyAlert = _F,
			YBNearbyRange = 180,
			AntiKick = _F,
			YBAntiVoid = _F,
			YBAntiAfk = _F,
			InstantPrompts = _F,
			HopTo = "Smallest",
			LOCAL_ServerHopMinPlayers = 1,
			LOCAL_ServerHopMaxPlayers = 14,
			ServerLink = "",
		}
		local N = {}
		local O = {}
		local P = {}
		local Q = {
			FlyBV = nil,
			FlyBG = nil,
			VoidFloor = nil,
			Lighting = nil,
			FOV = nil,
			MaxZoom = nil,
			RejoinSpot = nil,
			PityLabel = nil,
			StatusLabel = nil,
		}
		local function R(T, fn, ...)
			local ok, U = _pc(fn, ...)
			if not ok and not O[T] then
				O[T] = _T
				warn("[KatalystHub:" .. F .. "] " .. _ts(T) .. ": " .. _ts(U))
			end
			return ok, U
		end
		local function T(U)
			local V = N[U]
			if V then
				if _tf(V) == "RBXScriptConnection" or (type(V) == "table" and type(V.Disconnect) == "function") then
					_pc(function()
						V:Disconnect()
					end)
				end
				N[U] = nil
			end
		end
		local function U(V, W, fn)
			T(V)
			M[V] = _T
			_tks(function()
				while M[V] and not E.Unloaded do
					R("Loop:" .. V, fn)
					_tkw(W)
				end
			end)
		end
		local function V()
			return D and D.Character
		end
		local function W(X)
			local Y = X or V()
			return Y and Y:FindFirstChild("HumanoidRootPart")
		end
		local function X(Y)
			local Z = Y or V()
			return Z and Z:FindFirstChildOfClass("Humanoid")
		end
		local function Y()
			local Z = V()
			local re = Z and Z:FindFirstChild("RemoteEvent")
			if not re and D then
				local aa = workspace:FindFirstChild("Living")
				local ab = aa and aa:FindFirstChild(D.Name)
				re = ab and ab:FindFirstChild("RemoteEvent")
			end
			return re
		end
		local function Z()
			local aa = V()
			local rf = aa and aa:FindFirstChild("RemoteFunction")
			if not rf and D then
				local ab = workspace:FindFirstChild("Living")
				local ac = ab and ab:FindFirstChild(D.Name)
				rf = ac and ac:FindFirstChild("RemoteFunction")
			end
			return rf
		end
		local function aa(...)
			local re = Y()
			if re and type(re.FireServer) == "function" then
				R("CharRE", re.FireServer, re, ...)
				return _T
			end
			return _F
		end
		local function ab(...)
			local rf = Z()
			if rf and type(rf.InvokeServer) == "function" then
				local ac = { ... }
				local ok, ad = R("CharRF", function()
					return rf:InvokeServer(table.unpack(ac))
				end)
				return ok, ad
			end
			return _F, nil
		end
		local function ac(ad, ae, af)
			aa("EndDialogue", { NPC = ad, Dialogue = ae or "Dialogue2", Option = af or "Option1" })
		end
		local function ad(ae)
			local nd = j:FindFirstChild("NewDialogue")
			local af = nd and nd:FindFirstChild(ae)
			if af then
				aa("PromptTriggered", af)
				return _T
			end
			return _F
		end
		local function ae(af)
			local ag = V()
			if not ag then
				return
			end
			local ah = ag:FindFirstChild("StandMorph")
			local ai = ah ~= nil
			if af == nil or ai ~= af then
				ab("ToggleStand", "Toggle")
			end
		end
		local function af()
			local ag = D and D:FindFirstChild("PlayerStats")
			local ah = ag and ag:FindFirstChild("Money")
			return (ah and _tn(ah.Value)) or 0
		end
		local function ag()
			local ah = D and D:FindFirstChild("PlayerStats")
			local ai = ah and ah:FindFirstChild("Stand")
			return (ai and _ts(ai.Value)) or "None"
		end
		local function ah()
			local ai = D and D:FindFirstChild("PlayerStats")
			local aj = ai and ai:FindFirstChild("PityCount")
			return (aj and _tn(aj.Value)) or 0
		end
		local function ai(aj)
			local ak = 0
			local bp = D and D:FindFirstChild("Backpack")
			if bp then
				for _, am in _ip(bp:GetChildren()) do
					if am:IsA("Tool") and am.Name:lower() == aj:lower() then
						ak += 1
					end
				end
			end
			return ak
		end
		local function aj(ak)
			local bp = D and D:FindFirstChild("Backpack")
			local am = X()
			if not bp or not am then
				return _F
			end
			for _, an in _ip(bp:GetChildren()) do
				if an:IsA("Tool") and an.Name:lower():find(ak:lower(), 1, _T) then
					am:EquipTool(an)
					_tkw(0.12)
					an:Activate()
					return _T
				end
			end
			return _F
		end
		local function ak(am)
			local an = W()
			if not an or not am then
				return _F
			end
			if _tf(am) == "Vector3" then
				am = _cf(am)
			elseif _tf(am) == "Instance" then
				if am:IsA("Model") then
					am = am:GetPivot()
				elseif am:IsA("BasePart") then
					am = am.CFrame
				else
					return _F
				end
			end
			local aq = (an.Position - am.Position).Magnitude
			if M.MAIN_ItemFarmMethod == "Instant" or aq <= 35 then
				an.CFrame = am
				return _T
			end
			local ar = _mc(aq / 240, 0.08, 4.5)
			local tw = m:Create(an, _tw(ar, Enum.EasingStyle.Linear), { CFrame = am })
			tw:Play()
			tw.Completed:Wait()
			return _T
		end
		local function am(an)
			if an and an:IsA("ProximityPrompt") and an.Enabled and type(fireproximityprompt) == "function" then
				return R("Prompt", fireproximityprompt, an)
			end
			return _F
		end
		local function an(aq)
			local ar = P[aq]
			if ar then
				_pc(function()
					if ar.Highlight then
						ar.Highlight:Destroy()
					end
					if ar.Billboard then
						ar.Billboard:Destroy()
					end
				end)
				P[aq] = nil
			end
		end
		local function aq(ar)
			for k in _pr(P) do
				if k:sub(1, #ar) == ar then
					an(k)
				end
			end
		end
		local function ar(as, at, au, av)
			if not at or not at.Parent then
				an(as)
				return
			end
			local aw = P[as]
			if not aw then
				local hl = _iw("Highlight")
				hl.Name = "ZeroYBAHL"
				hl.FillTransparency = 0.65
				hl.OutlineTransparency = 0
				hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
				hl.Adornee = at
				hl.Parent = at
				local bb = _iw("BillboardGui")
				bb.Name = "ZeroYBABB"
				bb.Size = _uo(180, 36)
				bb.StudsOffset = _vn(0, 3, 0)
				bb.AlwaysOnTop = _T
				bb.Adornee = at:IsA("Model")
						and (at:FindFirstChild("Head") or at:FindFirstChild("HumanoidRootPart") or at.PrimaryPart)
					or at
				bb.Parent = at
				local ax = _iw("TextLabel")
				ax.Size = _us(1, 1)
				ax.BackgroundTransparency = 1
				ax.Font = Enum.Font.GothamBold
				ax.TextSize = 13
				ax.TextStrokeTransparency = 0.25
				ax.Parent = bb
				aw = { Highlight = hl, Billboard = bb, Label = ax }
				P[as] = aw
			end
			aw.Highlight.FillColor = av
			aw.Highlight.OutlineColor = av
			aw.Label.TextColor3 = av
			aw.Label.Text = au
		end
		local function as()
			local at = { "All" }
			for _, au in _ip(e:GetPlayers()) do
				if au ~= D then
					_tin(at, au.Name)
				end
			end
			return at
		end
		local function at()
			local au = {}
			local av = workspace:FindFirstChild("Living")
			if not av then
				return au
			end
			for _, aw in _ip(av:GetChildren()) do
				if aw:IsA("Model") and not e:GetPlayerFromCharacter(aw) then
					local ax = aw:FindFirstChildOfClass("Humanoid")
					local ay = aw:FindFirstChild("HumanoidRootPart")
					if ax and ay and ax.Health > 0 then
						_tin(au, aw)
					end
				end
			end
			return au
		end
		local function au(av)
			local aw = (av == "Fullest") and "Desc" or "Asc"
			local ax = _sf(
				"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
				game.PlaceId,
				aw
			)
			local ok, ay = _pc(game.HttpGet, game, ax)
			if ok and type(ay) == "string" then
				local az, aA = _pc(A.JSONDecode, A, ay)
				if az and type(aA) == "table" and type(aA.data) == "table" then
					local aB, aC = nil, math.huge
					for _, aD in _ip(aA.data) do
						local aE = _tn(aD.playing) or 0
						if
							aD.id ~= game.JobId
							and aE < (aD.maxPlayers or 100)
							and aE >= M.LOCAL_ServerHopMinPlayers
							and aE <= M.LOCAL_ServerHopMaxPlayers
						then
							if av == "Lowest Ping" then
								local p = _tn(aD.ping) or 9999
								if p < aC then
									aC = p
									aB = aD.id
								end
							else
								aB = aD.id
								break
							end
						end
					end
					if aB then
						z:TeleportToPlaceInstance(game.PlaceId, aB, D)
						return _T
					end
				end
			end
			E:Notify({ Title = "Server Hop", Description = "No server matched your player filter", Time = 4 })
			return _F
		end
		local function av(aw)
			if Q.StatusLabel and Q.StatusLabel.SetText then
				Q.StatusLabel:SetText("Status: " .. _ts(aw))
			end
		end
		local function aw()
			local ax = {}
			local ay = workspace:FindFirstChild("Item_Spawns")
			local az = ay and ay:FindFirstChild("Items")
			if not az then
				return ax
			end
			for _, aA in _ip(az:GetDescendants()) do
				if aA:IsA("ProximityPrompt") and aA.Enabled and aA.Parent then
					local aB = (#aA.ObjectText > 0 and aA.ObjectText) or aA.Parent.Name
					_tin(ax, { Prompt = aA, Name = aB, Part = aA.Parent })
				end
			end
			return ax
		end
		local function ax()
			local ay = W()
			if not ay then
				return
			end
			local az = aw()
			local aA, aB = nil, math.huge
			for _, aC in _ip(az) do
				local aD = next(M.MAIN_ItemsToFarm) == nil
				if not aD then
					for aE, on in _pr(M.MAIN_ItemsToFarm) do
						if on and aC.Name:lower():find(aE:lower(), 1, _T) then
							aD = _T
							break
						end
					end
				end
				if aD then
					local aE = aC.Part:IsA("BasePart") and aC.Part.Position
						or (aC.Part:IsA("Model") and aC.Part:GetPivot().Position)
					if aE then
						local d = (aE - ay.Position).Magnitude
						if d < aB then
							aB = d
							aA = aC
						end
					end
				end
			end
			if aA then
				av("Grabbing " .. aA.Name)
				ak(aA.Part)
				_tkw(M.MAIN_IF_PickupBaseSeconds)
				am(aA.Prompt)
			else
				av("No matching items spawned")
				if M.MAIN_ServerHopOnEmpty then
					_tkw(M.MAIN_IF_HopOnEmptyWaitSeconds)
					if M.MAIN_EnableItemFarm then
						au(M.HopTo)
					end
				end
			end
		end
		local function ay(az)
			local aA = W()
			local aB = az and az:FindFirstChild("HumanoidRootPart")
			local aC = az and az:FindFirstChildOfClass("Humanoid")
			if not aA or not aB or not aC or aC.Health <= 0 then
				return
			end
			local aD = _cf(0, -M.LF_FarmDistance, 0)
			if M.LF_FarmPosition == "Behind" then
				aD = _cf(0, 0, M.LF_FarmDistance)
			elseif M.LF_FarmPosition == "Above" then
				aD = _cf(0, M.LF_FarmDistance, 0)
			end
			aA.CFrame = _CF.lookAt((aB.CFrame * aD).Position, aB.Position)
			if M.LF_FarmingMethod ~= "Handheld/Fist" then
				ae(_T)
			end
			aa("Attack", "m1")
		end
		local az = {}
		local aA = E:CreateWindow({
			Title = "KATALYST",
			SubTitle = "YOUR BIZARRE ADVENTURE",
			ConfigFolder = "KatalystHub_YBA",
			Width = 740,
			Height = 500,
			Keybind = Enum.KeyCode.RightControl,
		})
		aA:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"YBA Full Premium Hub (KatalystUI)",
				"Item Farm, Quest & NPC Farm, Player Farm & Hamon Charge",
				"Stand / Shiny / Rib / Pity / Tusk / MIH / STW / WR / Prestige",
				"Auto Parry, Barrage, Camera Lock, Flying Pilot, Stand Attach, Sticky Fingers",
				"Player / Mob / Item ESP, Teleports, Server Browser & Anti-Timestop",
			},
		})
		local aB = aA:AddCategory("Main")
		local aC = aB:AddTab("Farm", "coins")
		az.FarmTab = aC
		local aD = aC:AddSubTab("Item Farm", "package")
		az.FarmItemSub = aD
		local aE = aC:AddSubTab("NPC & Quest Farm", "swords")
		az.FarmNpcSub = aE
		local aF = aB:AddTab("Stands & Pity", "sparkles")
		az.StandsTab = aF
		local aG = aF:AddSubTab("Stand & Shiny", "dices")
		az.StandsRollSub = aG
		local aH = aF:AddSubTab("Evo & Pity", "trending-up")
		az.StandsPitySub = aH
		local aI = aB:AddTab("NPCs & Shop", "shopping-cart")
		az.NpcShopTab = aI
		local aJ = aA:AddCategory("Combat & Visuals")
		local aK = aJ:AddTab("Combat & Pilot", "shield")
		az.CombatTab = aK
		local aL = aJ:AddTab("ESP", "eye")
		az.EspTab = aL
		local aM = aA:AddCategory("Misc")
		local aN = aM:AddTab("Player & Travel", "move")
		az.TravelTab = aN
		local aO = aM:AddTab("Server & Utility", "sliders")
		az.ServerTab = aO
		do
			local aP = aD:AddGroupbox("Item Farm", "package")
			Q.StatusLabel = aP:AddLabel("Status: Idle")
			aP:AddDropdown("MAIN_ItemsToFarm", {
				Text = "Items To Farm",
				Values = I,
				Multi = _T,
				Default = M.MAIN_ItemsToFarm,
				Callback = function(v)
					M.MAIN_ItemsToFarm = type(v) == "table" and v or {}
				end,
			})
			aP:AddDropdown("MAIN_ItemFarmMethod", {
				Text = "Travel Method",
				Values = { "Tween", "Instant" },
				Default = "Tween",
				Callback = function(v)
					M.MAIN_ItemFarmMethod = _ts(v or "Tween")
				end,
			})
			aP:AddToggle("MAIN_EnableItemFarm", {
				Text = "Item Farm",
				Description = "Scans Item_Spawns and collects selected items",
				Default = _F,
				Callback = function(aQ)
					if aQ then
						U("MAIN_EnableItemFarm", 0.35, ax)
					else
						M.MAIN_EnableItemFarm = _F
						T("MAIN_EnableItemFarm")
						av("Idle")
					end
				end,
			})
			aP:AddToggle("MAIN_ServerHopOnEmpty", {
				Text = "Hop When Empty",
				Default = _F,
				Callback = function(v)
					M.MAIN_ServerHopOnEmpty = v
				end,
			})
			aP:AddSlider("MAIN_IF_PickupBaseSeconds", {
				Text = "Pickup Delay (s)",
				Default = 0.25,
				Min = 0.05,
				Max = 1.5,
				Decimals = 2,
				Suffix = "s",
				Callback = function(v)
					M.MAIN_IF_PickupBaseSeconds = _tn(v) or 0.25
				end,
			})
			aP:AddSlider("MAIN_IF_HopOnEmptyWaitSeconds", {
				Text = "Hop Wait (s)",
				Default = 12,
				Min = 2,
				Max = 60,
				Decimals = 0,
				Suffix = "s",
				Callback = function(v)
					M.MAIN_IF_HopOnEmptyWaitSeconds = _tn(v) or 12
				end,
			})
			aP:AddToggle("MAIN_ItemSpawnNotifier", {
				Text = "Spawn Alerts",
				Description = "Notifies when rare items spawn in workspace",
				Default = _F,
				Callback = function(aQ)
					M.MAIN_ItemSpawnNotifier = aQ
					T("ItemNotifier")
					if aQ then
						local aR = workspace:FindFirstChild("Item_Spawns")
							and workspace.Item_Spawns:FindFirstChild("Items")
						if aR then
							N.ItemNotifier = aR.DescendantAdded:Connect(function(aS)
								if aS:IsA("ProximityPrompt") then
									local aT = (#aS.ObjectText > 0 and aS.ObjectText)
										or (aS.Parent and aS.Parent.Name)
										or "Item"
									if not M.MAIN_NotifyOnlySelectedItems or M.MAIN_ItemsToFarm[aT] then
										E:Notify({ Title = "Item Spawned", Description = aT .. " spawned!", Time = 4 })
									end
								end
							end)
						end
					end
				end,
			})
			aP:AddButton({
				Text = "Sell Gold Coins",
				Callback = function()
					ac("Merchant", "Dialogue5", "Option1")
					E:Notify({ Title = "Shop", Description = "Attempted to sell Gold Coins", Time = 3 })
				end,
			})
		end
		do
			local aP = aE:AddGroupbox("NPC & Quest Farm", "swords")
			aP:AddDropdown("LF_QuestSelect", {
				Text = "Quest Target",
				Values = J,
				Default = "Auto (Best for Level)",
				Callback = function(v)
					M.LF_QuestSelect = _ts(v or "Auto (Best for Level)")
				end,
			})
			aP:AddDropdown("LF_FarmingMethod", {
				Text = "Farming Method",
				Values = { "Auto (Detect)", "Stand", "Handheld/Fist" },
				Default = "Auto (Detect)",
				Callback = function(v)
					M.LF_FarmingMethod = _ts(v or "Auto (Detect)")
				end,
			})
			aP:AddDropdown("LF_FarmPosition", {
				Text = "Position",
				Values = { "Below", "Behind", "Above" },
				Default = "Below",
				Callback = function(v)
					M.LF_FarmPosition = _ts(v or "Below")
				end,
			})
			aP:AddSlider("LF_FarmDistance", {
				Text = "Distance",
				Default = 8,
				Min = 2,
				Max = 35,
				Decimals = 0,
				Callback = function(v)
					M.LF_FarmDistance = _tn(v) or 8
				end,
			})
			aP:AddToggle("LF_Toggle", {
				Text = "NPC Farm (Quest)",
				Default = _F,
				Callback = function(aQ)
					if aQ then
						if M.NQ_Toggle then
							E:Notify({ Title = "NPC Farm", Description = "Turn off NPC Killer (No Quest) first", Time = 3 })
							return
						end
						U("LF_Toggle", 0.12, function()
							local aR = M.LF_QuestSelect
							if aR == "Auto (Best for Level)" then
								local aS = D and D:FindFirstChild("PlayerStats")
								local aT = aS and aS:FindFirstChild("Level") and _tn(aS.Level.Value) or 1
								if aT >= 35 then
									aR = "Dio"
								elseif aT >= 20 then
									aR = "Vampire"
								elseif aT >= 15 then
									aR = "Zombie Henchman"
								elseif aT >= 10 then
									aR = "Corrupt Police"
								else
									aR = "Thug"
								end
							end
							local aS = aR:gsub("%s*%[.-%]", "")
							for _, aT in _ip(at()) do
								if aT.Name:lower():find(aS:lower(), 1, _T) then
									ay(aT)
									return
								end
							end
						end)
					else
						M.LF_Toggle = _F
						T("LF_Toggle")
					end
				end,
			})
			aP:AddToggle("NQ_Toggle", {
				Text = "NPC Killer (No Quest)",
				Default = _F,
				Callback = function(aQ)
					if aQ then
						if M.LF_Toggle then
							E:Notify({ Title = "NPC Killer", Description = "Turn off NPC Farm (Quest) first", Time = 3 })
							return
						end
						U("NQ_Toggle", 0.12, function()
							local aR = W()
							if not aR then
								return
							end
							local aS, aT = nil, math.huge
							for _, aU in _ip(at()) do
								local r = aU:FindFirstChild("HumanoidRootPart")
								if r then
									local d = (r.Position - aR.Position).Magnitude
									if d < aT then
										aT = d
										aS = aU
									end
								end
							end
							if aS then
								ay(aS)
							end
						end)
					else
						M.NQ_Toggle = _F
						T("NQ_Toggle")
					end
				end,
			})
		end
		do
			local aP = aE:AddGroupbox("Player Farm & Hamon", "zap")
			aP:AddDropdown("PF_PlayerSelect", {
				Text = "Target Player",
				Values = as(),
				Default = "All",
				Callback = function(v)
					M.PF_PlayerSelect = _ts(v or "All")
				end,
			})
			aP:AddToggle("PF_Toggle", {
				Text = "Player Farm",
				Default = _F,
				Callback = function(aQ)
					if aQ then
						U("PF_Toggle", 0.12, function()
							for _, aR in _ip(e:GetPlayers()) do
								if
									aR ~= D
									and aR.Character
									and (
										M.PF_PlayerSelect == "All"
										or M.PF_PlayerSelect == ""
										or aR.Name == M.PF_PlayerSelect
									)
								then
									local h = aR.Character:FindFirstChildOfClass("Humanoid")
									if h and h.Health > 0 then
										ay(aR.Character)
										return
									end
								end
							end
						end)
					else
						M.PF_Toggle = _F
						T("PF_Toggle")
					end
				end,
			})
			aP:AddToggle("FARM_AutoHamonCharge", {
				Text = "Auto Hamon Charge",
				Description = "Keeps your Hamon breath charged",
				Default = _F,
				Callback = function(aQ)
					if aQ then
						U("FARM_AutoHamonCharge", 0.4, function()
							local aR = D and D:FindFirstChild("Hamon", _T)
							local aS = aR and aR:IsA("ValueBase") and _tn(aR.Value) or 100
							if aS <= M.FARM_HamonChargeStart then
								aa("InputBegan", { Input = Enum.KeyCode.G })
								_tkw(0.8)
								aa("InputEnded", { Input = Enum.KeyCode.G })
							end
						end)
					else
						M.FARM_AutoHamonCharge = _F
						T("FARM_AutoHamonCharge")
					end
				end,
			})
			aP:AddSlider("FARM_HamonChargeStart", {
				Text = "Charge Below",
				Default = 20,
				Min = 5,
				Max = 80,
				Decimals = 0,
				Callback = function(v)
					M.FARM_HamonChargeStart = _tn(v) or 20
				end,
			})
		end
		do
			local aP = aG:AddGroupbox("Stand & Shiny Farm", "dices")
			aP:AddDropdown("MAIN_StandsToFarm", {
				Text = "Stands",
				Description = "Stands it rolls for",
				Values = G,
				Multi = _T,
				Default = {},
				Callback = function(v)
					M.MAIN_StandsToFarm = type(v) == "table" and v or {}
				end,
			})
			aP:AddToggle("MAIN_StopOnAnyShiny", {
				Text = "Stop On Shiny",
				Description = "Stops when you roll any shiny",
				Default = _F,
				Callback = function(v)
					M.MAIN_StopOnAnyShiny = v
				end,
			})
			aP:AddToggle("MAIN_SwapSlotOnDesired", {
				Text = "Swap Slot On Hit",
				Description = "Stores a stand you want and keeps rolling",
				Default = _F,
				Callback = function(v)
					M.MAIN_SwapSlotOnDesired = v
				end,
			})
			aP:AddToggle("MAIN_EnableStandFarm", {
				Text = "Stand Farm",
				Description = "Rolls until you get a stand you picked",
				Default = _F,
				Callback = function(aQ)
					if aQ then
						U("MAIN_EnableStandFarm", 1.5, function()
							local aR = ag()
							if M.MAIN_StandsToFarm[aR] then
								E:Notify({ Title = "Stand Farm", Description = "Obtained " .. aR .. "!", Time = 5 })
								M.MAIN_EnableStandFarm = _F
								T("MAIN_EnableStandFarm")
								return
							end
							if aR ~= "None" and #aR > 0 then
								aj("Rokakaka")
							else
								aj("Mysterious Arrow")
							end
						end)
					else
						M.MAIN_EnableStandFarm = _F
						T("MAIN_EnableStandFarm")
					end
				end,
			})
			aP:AddDivider()
			aP:AddDropdown("MAIN_ShinyTarget", {
				Text = "Target Shiny",
				Description = "Shiny it rolls for",
				Values = H,
				Default = "Any Shiny",
				Callback = function(v)
					M.MAIN_ShinyTarget = _ts(v or "Any Shiny")
				end,
			})
			aP:AddToggle("MAIN_EnableShinyFarm", {
				Text = "Shiny Farm",
				Description = "Rolls until you get a shiny",
				Default = _F,
				Callback = function(aQ)
					if aQ then
						U("MAIN_EnableShinyFarm", 1.5, function()
							local aR = ag()
							if aR ~= "None" and #aR > 0 then
								aj("Rokakaka")
							else
								aj("Mysterious Arrow")
							end
						end)
					else
						M.MAIN_EnableShinyFarm = _F
						T("MAIN_EnableShinyFarm")
					end
				end,
			})
			aP:AddToggle("MAIN_EnableRibFarm", {
				Text = "Rib Farm",
				Description = "Uses your Rib Cages one by one",
				Default = _F,
				Callback = function(aQ)
					if aQ then
						U("MAIN_EnableRibFarm", 1.5, function()
							local aR = ag()
							if M.MAIN_StandsToFarm[aR] then
								M.MAIN_EnableRibFarm = _F
								T("MAIN_EnableRibFarm")
								return
							end
							if ai("Rib Cage of The Saint's Corpse") > 0 then
								aj("Rib Cage")
							else
								E:Notify({ Title = "Rib Farm", Description = "No Rib Cages left. Stopping.", Time = 4 })
								M.MAIN_EnableRibFarm = _F
								T("MAIN_EnableRibFarm")
							end
						end)
					else
						M.MAIN_EnableRibFarm = _F
						T("MAIN_EnableRibFarm")
					end
				end,
			})
		end
		do
			local aP = aH:AddGroupbox("Pity & Evolutions", "trending-up")
			Q.PityLabel = aP:AddLabel("Current Pity: 0")
			aP:AddSlider("MAIN_PityGoal", {
				Text = "Pity Goal (%)",
				Default = 3.0,
				Min = 1.0,
				Max = 10.0,
				Decimals = 1,
				Suffix = "%",
				Callback = function(v)
					M.MAIN_PityGoal = _tn(v) or 3.0
				end,
			})
			aP:AddToggle("MAIN_EnablePityFarm", {
				Text = "Pity Farm",
				Description = "Rolls arrows & rokas until reaching your pity goal",
				Default = _F,
				Callback = function(aQ)
					if aQ then
						U("MAIN_EnablePityFarm", 1.6, function()
							local aR = ah()
							if Q.PityLabel then
								Q.PityLabel:SetText("Current Pity: " .. _ts(aR))
							end
							if aR >= M.MAIN_PityGoal then
								E:Notify({ Title = "Pity Farm", Description = "Pity goal reached (" .. _ts(aR) .. ")", Time = 5 })
								M.MAIN_EnablePityFarm = _F
								T("MAIN_EnablePityFarm")
								return
							end
							if M.MAIN_PityAutoBuyMaterials and af() >= 2500 and ai("Rokakaka") == 0 then
								aa("PurchaseShopItem", { ItemName = "1x Rokakaka" })
							end
							if ag() ~= "None" then
								aj("Rokakaka")
							else
								aj("Mysterious Arrow")
							end
						end)
					else
						M.MAIN_EnablePityFarm = _F
						T("MAIN_EnablePityFarm")
					end
				end,
			})
			aP:AddToggle("MAIN_PityAutoBuyMaterials", {
				Text = "Auto Buy Materials",
				Default = _F,
				Callback = function(v)
					M.MAIN_PityAutoBuyMaterials = v
				end,
			})
			aP:AddButton({
				Text = "Reset Pity Flags",
				Description = "Clears the pity farm's saved state",
				Callback = function()
					M.MAIN_EnablePityFarm = _F
					T("MAIN_EnablePityFarm")
					if Q.PityLabel then
						Q.PityLabel:SetText("Current Pity: " .. _ts(ah()))
					end
					E:Notify({ Title = "Pity Farm", Description = "All pity farm flags reset.", Time = 3 })
				end,
			})
			aP:AddDivider()
			aP:AddToggle("AS_AutoPrestige", {
				Text = "Auto Prestige",
				Description = "Levels up and prestiges automatically",
				Default = _F,
				Callback = function(aQ)
					if aQ then
						U("AS_AutoPrestige", 3.0, function()
							local aR = D and D:FindFirstChild("PlayerStats")
							local aS = aR and aR:FindFirstChild("Level") and _tn(aR.Level.Value) or 1
							if aS >= 35 then
								ac("Prestige Master Will", "Dialogue2", "Option1")
							end
						end)
					else
						M.AS_AutoPrestige = _F
						T("AS_AutoPrestige")
					end
				end,
			})
			aP:AddDropdown("AS_AutoTuskStopAt", {
				Text = "Tusk Target Act",
				Values = { "ACT 1", "ACT 2", "ACT 3", "ACT 4" },
				Default = "ACT 4",
				Callback = function(v)
					M.AS_AutoTuskStopAt = _ts(v or "ACT 4")
				end,
			})
			aP:AddToggle("AS_AutoTA4", {
				Text = "Auto Tusk",
				Description = "Rolls Tusk ACT 1 and evolves with Left Arm, Jesus & Pelvis",
				Default = _F,
				Callback = function(aQ)
					if aQ then
						U("AS_AutoTA4", 1.8, function()
							local aR = ag()
							if aR == "Tusk ACT 1" and M.AS_AutoTuskStopAt ~= "ACT 1" then
								aj("Left Arm")
							elseif
								aR == "Tusk ACT 2"
								and M.AS_AutoTuskStopAt ~= "ACT 1"
								and M.AS_AutoTuskStopAt ~= "ACT 2"
							then
								ad("Jesus")
							elseif aR == "Tusk ACT 3" and M.AS_AutoTuskStopAt == "ACT 4" then
								aj("Pelvis")
							elseif aR == "Tusk ACT 4" then
								M.AS_AutoTA4 = _F
								T("AS_AutoTA4")
							end
						end)
					else
						M.AS_AutoTA4 = _F
						T("AS_AutoTA4")
					end
				end,
			})
			aP:AddToggle("MAIN_EnableAutoMIH", {
				Text = "Auto MIH",
				Description = "Fires Made in Heaven dialogues & progression",
				Default = _F,
				Callback = function(aQ)
					if aQ then
						U("MAIN_EnableAutoMIH", 2.0, function()
							ac("Green Baby", "Dialogue2", "Option1")
							ac("Path to Heaven", "Dialogue8", "Option1")
							ac("Heaven Ascension DEO Quest", "Dialogue5", "Option1")
							ac("Pucci", "MIH9", "Option1")
						end)
					else
						M.MAIN_EnableAutoMIH = _F
						T("MAIN_EnableAutoMIH")
					end
				end,
			})
			aP:AddToggle("LF_AutoSTW", {
				Text = "Auto STW",
				Description = "Automates Shadow The World unlock steps",
				Default = _F,
				Callback = function(aQ)
					if aQ then
						U("LF_AutoSTW", 2.0, function()
							ac("Enya the Hag", "Dialogue2", "Option1")
						end)
					else
						M.LF_AutoSTW = _F
						T("LF_AutoSTW")
					end
				end,
			})
		end
		do
			local aP = aI:AddGroupbox("Skills & Story Dialogues", "message-square")
			aP:AddButton({
				Text = "Learn Worthiness (I-V)",
				Callback = function()
					for _, sk in _ip({ "Worthiness I", "Worthiness II", "Worthiness III", "Worthiness IV", "Worthiness V" }) do
						ab("LearnSkill", { Skill = sk, SkillTreeType = "Character" })
					end
					E:Notify({ Title = "Skills", Description = "Worthiness I-V requested", Time = 3 })
				end,
			})
			aP:AddButton({
				Text = "Learn Sprinting",
				Callback = function()
					ab("ToggleSprinting")
				end,
			})
			aP:AddButton({
				Text = "Learn All Stand Skills",
				Callback = function()
					local aQ = D and D:FindFirstChild("StandSkillTree", _T)
					if aQ then
						for _, aR in _ip(aQ:GetChildren()) do
							ab("LearnSkill", { Skill = aR.Name, SkillTreeType = "Stand" })
						end
						E:Notify({ Title = "Skills", Description = "All stand skills learned.", Time = 3 })
					else
						E:Notify({ Title = "Skills", Description = "Stand Skill Tree not found.", Time = 3 })
					end
				end,
			})
			aP:AddButton({
				Text = "Toggle Stand",
				Callback = function()
					ae(nil)
				end,
			})
			aP:AddButton({
				Text = "Trigger Jesus Dialogue",
				Callback = function()
					ad("Jesus")
					E:Notify({ Title = "Dialogues", Description = "Jesus dialogue triggered.", Time = 3 })
				end,
			})
			aP:AddButton({
				Text = "Skip Storylines (#1-#14)",
				Callback = function()
					for i = 1, 14 do
						ac("Storyline #" .. i, "Dialogue2", "Option1")
					end
					E:Notify({ Title = "Storylines", Description = "Storyline dialogues fired.", Time = 3 })
				end,
			})
			aP:AddInput("DLG_FinishNpc", {
				Text = "NPC Dialogue Name",
				Placeholder = "Exact NPC name...",
				Callback = function(v)
					M.DLG_FinishNpc = _ts(v or "")
				end,
			})
			aP:AddButton({
				Text = "Finish NPC Dialogue",
				Callback = function()
					if #M.DLG_FinishNpc == 0 then
						E:Notify({ Title = "Dialogues", Description = "Pick an NPC first.", Time = 3 })
						return
					end
					ac(M.DLG_FinishNpc, "Dialogue2", "Option1")
				end,
			})
		end
		do
			local aP = aI:AddGroupbox("Shop, Specs & Gamble", "shopping-cart")
			local aQ = {}
			for _, s in _ip(K) do
				_tin(aQ, s.Label)
			end
			aP:AddDropdown("NPC_ShopItem", {
				Text = "Shop Item",
				Values = aQ,
				Default = aQ[1],
				Callback = function(v)
					M.NPC_ShopItem = _ts(v or aQ[1])
				end,
			})
			aP:AddButton({
				Text = "Purchase Selected Item",
				Callback = function()
					for _, s in _ip(K) do
						if s.Label == M.NPC_ShopItem then
							aa("PurchaseShopItem", { ItemName = s.RemoteName })
							break
						end
					end
				end,
			})
			aP:AddToggle("MAIN_AutoBuyLuckyArrow", {
				Text = "Auto Buy Lucky Arrow ($75k)",
				Default = _F,
				Callback = function(aR)
					if aR then
						U("MAIN_AutoBuyLuckyArrow", 4.0, function()
							if af() >= 75000 then
								aa("PurchaseShopItem", { ItemName = "1x Lucky Arrow" })
							end
						end)
					else
						M.MAIN_AutoBuyLuckyArrow = _F
						T("MAIN_AutoBuyLuckyArrow")
					end
				end,
			})
			aP:AddToggle("MISC_AutoGamble", {
				Text = "Auto Gamble (Item Machine)",
				Default = _F,
				Callback = function(aR)
					if aR then
						U("MISC_AutoGamble", 1.2, function()
							ac("Item Machine", "Dialogue2", "Option1")
						end)
					else
						M.MISC_AutoGamble = _F
						T("MISC_AutoGamble")
					end
				end,
			})
			aP:AddDivider()
			aP:AddButton({
				Text = "Buy Vampire (Stone Mask + $10k)",
				Callback = function()
					ac("Elder Vampire Roomy", "Dialogue5", "Option1")
				end,
			})
			aP:AddButton({
				Text = "Buy Sword Style (Scroll + $10k)",
				Callback = function()
					ac("Uzurashi", "Dialogue5", "Option1")
				end,
			})
			aP:AddButton({
				Text = "Buy Spin (Steel Ball + $10k)",
				Callback = function()
					ac("Gyro", "Dialogue2", "Option1")
				end,
			})
			aP:AddButton({
				Text = "Buy Boxing Gloves ($1k)",
				Callback = function()
					ac("Boxing Gloves", "Dialogue1", "Option1")
				end,
			})
		end
		do
			local aP = aK:AddGroupbox("Auto Parry & Camera Lock", "shield")
			local aQ = aP:AddToggle("COMBAT_AutoParry", {
				Text = "Auto Parry",
				Default = _F,
				Callback = function(aR)
					M.COMBAT_AutoParry = aR
					T("COMBAT_AutoParry")
					if aR then
						local aS = 0
						N.COMBAT_AutoParry = l.Heartbeat:Connect(function()
							local aT = W()
							if not aT or os.clock() - aS < 0.28 then
								return
							end
							for _, aU in _ip(e:GetPlayers()) do
								if aU ~= D and aU.Character then
									local r = aU.Character:FindFirstChild("HumanoidRootPart")
									local h = aU.Character:FindFirstChildOfClass("Humanoid")
									if
										r
										and h
										and (r.Position - aT.Position).Magnitude <= M.COMBAT_AutoParryDistance
									then
										if #(h:GetPlayingAnimationTracks()) > 0 then
											aS = os.clock()
											aa("InputBegan", { Input = Enum.KeyCode.F })
											_tkd(0.14, function()
												aa("InputEnded", { Input = Enum.KeyCode.F })
											end)
											break
										end
									end
								end
							end
						end)
					end
				end,
			})
			E:BindKeybind(aQ, { Default = Enum.KeyCode.P })
			aP:AddSlider("COMBAT_AutoParryDistance", {
				Text = "Parry Range",
				Default = 18,
				Min = 6,
				Max = 40,
				Decimals = 0,
				Callback = function(v)
					M.COMBAT_AutoParryDistance = _tn(v) or 18
				end,
			})
			aP:AddToggle("COMBAT_AutoBarrage", {
				Text = "Auto Barrage",
				Description = "Barrages anyone who gets close",
				Default = _F,
				Callback = function(aR)
					if aR then
						U("COMBAT_AutoBarrage", 0.5, function()
							local aS = W()
							if not aS then
								return
							end
							for _, aT in _ip(e:GetPlayers()) do
								if aT ~= D and aT.Character then
									local r = aT.Character:FindFirstChild("HumanoidRootPart")
									if r and (r.Position - aS.Position).Magnitude <= M.COMBAT_AutoBarrageRadius then
										aa("InputBegan", { Input = Enum.KeyCode.E })
										_tkw(0.15)
										aa("InputEnded", { Input = Enum.KeyCode.E })
										break
									end
								end
							end
						end)
					else
						M.COMBAT_AutoBarrage = _F
						T("COMBAT_AutoBarrage")
					end
				end,
			})
			aP:AddSlider("COMBAT_AutoBarrageRadius", {
				Text = "Barrage Range",
				Default = 12,
				Min = 4,
				Max = 25,
				Decimals = 0,
				Callback = function(v)
					M.COMBAT_AutoBarrageRadius = _tn(v) or 12
				end,
			})
			local aR = aP:AddToggle("COMBAT_CamLock_Enabled", {
				Text = "Camera Lock",
				Default = _F,
				Callback = function(aS)
					M.COMBAT_CamLock_Enabled = aS
					T("COMBAT_CamLock_Enabled")
					if aS then
						N.COMBAT_CamLock_Enabled = l.RenderStepped:Connect(function()
							local aT = workspace.CurrentCamera
							local aU = W()
							if not aT or not aU then
								return
							end
							local aV, aW = nil, math.huge
							for _, aX in _ip(e:GetPlayers()) do
								if aX ~= D and aX.Character then
									local aY = aX.Character:FindFirstChild(M.COMBAT_CamLock_TargetPart)
										or aX.Character:FindFirstChild("HumanoidRootPart")
									local h = aX.Character:FindFirstChildOfClass("Humanoid")
									if aY and h and h.Health > 0 then
										local d = (aY.Position - aU.Position).Magnitude
										if d < aW and d <= 250 then
											aW = d
											aV = aY
										end
									end
								end
							end
							if aV then
								local aX = _CF.lookAt(aT.CFrame.Position, aV.Position)
								aT.CFrame = aT.CFrame:Lerp(aX, _mc(M.COMBAT_CamLock_Smoothing, 0.05, 1))
							end
						end)
					end
				end,
			})
			E:BindKeybind(aR, { Default = Enum.KeyCode.C })
		end
		do
			local aP = aK:AddGroupbox("Pilot, Attach & Protections", "navigation")
			local aQ = aP:AddToggle("COMBAT_FlyingPilot", {
				Text = "Flying Pilot",
				Description = "Fly your stand directly while staying safely underneath",
				Default = _F,
				Callback = function(aR)
					M.COMBAT_FlyingPilot = aR
					T("COMBAT_FlyingPilot")
					if aR then
						ae(_T)
						N.COMBAT_FlyingPilot = l.RenderStepped:Connect(function(dt)
							local aS = V()
							local aT = aS and aS:FindFirstChild("StandMorph")
							local aU = aT and aT:FindFirstChild("HumanoidRootPart")
							local aV = workspace.CurrentCamera
							if not aU or not aV then
								return
							end
							local aW = _V3.zero
							if o:IsKeyDown(Enum.KeyCode.W) then
								aW += aV.CFrame.LookVector
							end
							if o:IsKeyDown(Enum.KeyCode.S) then
								aW -= aV.CFrame.LookVector
							end
							if o:IsKeyDown(Enum.KeyCode.D) then
								aW += aV.CFrame.RightVector
							end
							if o:IsKeyDown(Enum.KeyCode.A) then
								aW -= aV.CFrame.RightVector
							end
							if aW.Magnitude > 0 then
								aU.CFrame = aU.CFrame + aW.Unit * (M.COMBAT_PilotSpeed * dt)
							end
						end)
					end
				end,
			})
			E:BindKeybind(aQ, { Default = Enum.KeyCode.L })
			aP:AddSlider("COMBAT_PilotSpeed", {
				Text = "Pilot Speed",
				Default = 48,
				Min = 16,
				Max = 150,
				Decimals = 0,
				Callback = function(v)
					M.COMBAT_PilotSpeed = _tn(v) or 48
				end,
			})
			local aR = aP:AddToggle("SA_StandAttach", {
				Text = "Stand Attach",
				Description = "Sticks your stand onto the picked player",
				Default = _F,
				Callback = function(aS)
					M.SA_StandAttach = aS
					T("SA_StandAttach")
					if aS then
						N.SA_StandAttach = l.Heartbeat:Connect(function()
							local aT = V()
							local aU = aT and aT:FindFirstChild("StandMorph")
							local aV = aU and aU:FindFirstChild("HumanoidRootPart")
							if not aV then
								return
							end
							for _, aW in _ip(e:GetPlayers()) do
								if
									aW ~= D
									and aW.Character
									and (
										M.SA_TargetName == ""
										or M.SA_TargetName == "All"
										or aW.Name == M.SA_TargetName
									)
								then
									local aX = aW.Character:FindFirstChild("HumanoidRootPart")
									if aX then
										aV.CFrame = aX.CFrame * _cf(0, 0, 2.5)
										break
									end
								end
							end
						end)
					end
				end,
			})
			E:BindKeybind(aR, { Default = Enum.KeyCode.V })
			aP:AddDropdown("SA_TargetName", {
				Text = "Attach Target",
				Values = as(),
				Default = "All",
				Callback = function(v)
					M.SA_TargetName = _ts(v or "All")
				end,
			})
			aP:AddToggle("AntiTimestop", {
				Text = "Anti Timestop",
				Default = _F,
				Callback = function(aS)
					M.AntiTimestop = aS
					T("AntiTimestop")
					if aS then
						N.AntiTimestop = l.Heartbeat:Connect(function()
							local aT = V()
							if aT then
								for _, p in _ip(aT:GetDescendants()) do
									if p:IsA("BasePart") and p.Anchored then
										p.Anchored = _F
									end
								end
							end
						end)
					end
				end,
			})
			aP:AddToggle("AntiVampBurn", {
				Text = "Anti Vamp Burn",
				Default = _F,
				Callback = function(aS)
					M.AntiVampBurn = aS
					T("AntiVampBurn")
					if aS then
						N.AntiVampBurn = l.Heartbeat:Connect(function()
							local aT = V()
							local aU = aT and aT:FindFirstChild("SunlightBurn", _T)
							if aU then
								aU:Destroy()
							end
						end)
					end
				end,
			})
			aP:AddToggle("YBAntiFling", {
				Text = "Anti Fling",
				Default = _F,
				Callback = function(aS)
					M.YBAntiFling = aS
					T("YBAntiFling")
					if aS then
						N.YBAntiFling = l.Stepped:Connect(function()
							for _, aT in _ip(e:GetPlayers()) do
								if aT ~= D and aT.Character then
									for _, aU in _ip(aT.Character:GetDescendants()) do
										if aU:IsA("BasePart") then
											aU.CanCollide = _F
										end
									end
								end
							end
						end)
					end
				end,
			})
		end
		do
			local aP = aL:AddGroupbox("Player & Target ESP", "eye")
			aP:AddToggle("PlayerESPEnabled", {
				Text = "Player ESP",
				Default = _F,
				Callback = function(aQ)
					M.PlayerESPEnabled = aQ
					if aQ then
						U("PlayerESPEnabled", 0.35, function()
							local aR = W()
							if not aR then
								return
							end
							for _, aS in _ip(e:GetPlayers()) do
								if (aS ~= D or M.ShowLocalESP) and aS.Character then
									local r = aS.Character:FindFirstChild("HumanoidRootPart")
									local h = aS.Character:FindFirstChildOfClass("Humanoid")
									if r and h and h.Health > 0 then
										if M.ESPTargetPlayer == "All" or aS.Name == M.ESPTargetPlayer then
											local aT = _mf((r.Position - aR.Position).Magnitude)
											ar(
												"plr_" .. aS.UserId,
												aS.Character,
												_sf("%s [%dm] (%d)", aS.DisplayName, aT, _mf(h.Health)),
												M.PlayerESPColor
											)
										else
											an("plr_" .. aS.UserId)
										end
									end
								end
							end
						end)
					else
						T("PlayerESPEnabled")
						aq("plr_")
					end
				end,
			})
			aP:AddColorPicker("PlayerESPColor", {
				Text = "Player ESP Color",
				Default = _cr(0, 210, 255),
				Callback = function(c)
					M.PlayerESPColor = c
				end,
			})
			aP:AddToggle("ShowLocalESP", {
				Text = "Show Local Player",
				Default = _F,
				Callback = function(v)
					M.ShowLocalESP = v
				end,
			})
			aP:AddDropdown("ESPTargetPlayer", {
				Text = "ESP Target",
				Values = as(),
				Default = "All",
				Callback = function(v)
					M.ESPTargetPlayer = _ts(v or "All")
				end,
			})
			aP:AddButton({
				Text = "Refresh Player List",
				Callback = function()
					local aQ = as()
					if E.Options.ESPTargetPlayer and E.Options.ESPTargetPlayer.SetValues then
						E.Options.ESPTargetPlayer:SetValues(aQ)
					end
					if E.Options.PF_PlayerSelect and E.Options.PF_PlayerSelect.SetValues then
						E.Options.PF_PlayerSelect:SetValues(aQ)
					end
					if E.Options.SA_TargetName and E.Options.SA_TargetName.SetValues then
						E.Options.SA_TargetName:SetValues(aQ)
					end
					E:Notify({ Title = "Players", Description = "Player list refreshed.", Time = 2 })
				end,
			})
		end
		do
			local aP = aL:AddGroupbox("Mob & Item ESP", "skull")
			aP:AddToggle("YBMobESP", {
				Text = "Mob ESP",
				Default = _F,
				Callback = function(aQ)
					M.YBMobESP = aQ
					if aQ then
						U("YBMobESP", 0.45, function()
							local aR = W()
							if not aR then
								return
							end
							for _, aS in _ip(at()) do
								local r = aS:FindFirstChild("HumanoidRootPart")
								local h = aS:FindFirstChildOfClass("Humanoid")
								if r and h then
									local aT = _mf((r.Position - aR.Position).Magnitude)
									if aT <= M.YBMobESPMaxDist then
										ar(
											"mob_" .. _ts(aS:GetDebugId()),
											aS,
											_sf("%s [%dm] (%d)", aS.Name, aT, _mf(h.Health)),
											M.YBMobESPColor
										)
									end
								end
							end
						end)
					else
						T("YBMobESP")
						aq("mob_")
					end
				end,
			})
			aP:AddColorPicker("YBMobESPColor", {
				Text = "Mob ESP Color",
				Default = _cr(255, 105, 80),
				Callback = function(c)
					M.YBMobESPColor = c
				end,
			})
			aP:AddToggle("YBItemESP", {
				Text = "Item ESP",
				Default = _F,
				Callback = function(aQ)
					M.YBItemESP = aQ
					if aQ then
						U("YBItemESP", 0.8, function()
							local aR = W()
							if not aR then
								return
							end
							for _, aS in _ip(aw()) do
								local aT = aS.Part:IsA("BasePart") and aS.Part.Position
									or (aS.Part:IsA("Model") and aS.Part:GetPivot().Position)
								if aT then
									local aU = _mf((aT - aR.Position).Magnitude)
									ar(
										"item_" .. _ts(aS.Part:GetDebugId()),
										aS.Part,
										_sf("%s [%dm]", aS.Name, aU),
										M.YBItemESPColor
									)
								end
							end
						end)
					else
						T("YBItemESP")
						aq("item_")
					end
				end,
			})
			aP:AddColorPicker("YBItemESPColor", {
				Text = "Item ESP Color",
				Default = _cr(255, 225, 70),
				Callback = function(c)
					M.YBItemESPColor = c
				end,
			})
		end
		do
			local aP = aN:AddGroupbox("Movement", "move")
			local aQ = aP:AddToggle("Fly", {
				Text = "Fly",
				Default = _F,
				Callback = function(aR)
					M.Fly = aR
					T("Fly")
					if Q.FlyBV then
						Q.FlyBV:Destroy()
						Q.FlyBV = nil
					end
					if Q.FlyBG then
						Q.FlyBG:Destroy()
						Q.FlyBG = nil
					end
					local aS = X()
					if aS then
						aS.PlatformStand = _F
					end
					if aR then
						N.Fly = l.RenderStepped:Connect(function()
							local aT = W()
							local h = X()
							local aU = workspace.CurrentCamera
							if not aT or not h or not aU then
								return
							end
							if not Q.FlyBV or not Q.FlyBV.Parent then
								local bv = _iw("BodyVelocity")
								bv.MaxForce = _vn(1e5, 1e5, 1e5)
								bv.Parent = aT
								Q.FlyBV = bv
							end
							if not Q.FlyBG or not Q.FlyBG.Parent then
								local bg = _iw("BodyGyro")
								bg.MaxTorque = _vn(1e5, 1e5, 1e5)
								bg.P = 9000
								bg.Parent = aT
								Q.FlyBG = bg
							end
							h.PlatformStand = _T
							local aV = _V3.zero
							if o:IsKeyDown(Enum.KeyCode.W) then
								aV += aU.CFrame.LookVector
							end
							if o:IsKeyDown(Enum.KeyCode.S) then
								aV -= aU.CFrame.LookVector
							end
							if o:IsKeyDown(Enum.KeyCode.D) then
								aV += aU.CFrame.RightVector
							end
							if o:IsKeyDown(Enum.KeyCode.A) then
								aV -= aU.CFrame.RightVector
							end
							if o:IsKeyDown(Enum.KeyCode.Space) then
								aV += _vn(0, 1, 0)
							end
							if o:IsKeyDown(Enum.KeyCode.LeftShift) then
								aV -= _vn(0, 1, 0)
							end
							Q.FlyBV.Velocity = aV.Magnitude > 0 and aV.Unit * M.YBFlySpeed or _V3.zero
							Q.FlyBG.CFrame = aU.CFrame
						end)
					end
				end,
			})
			E:BindKeybind(aQ, { Default = Enum.KeyCode.Y })
			aP:AddSlider("YBFlySpeed", {
				Text = "Fly Speed",
				Default = 90,
				Min = 20,
				Max = 300,
				Decimals = 0,
				Callback = function(v)
					M.YBFlySpeed = _tn(v) or 90
				end,
			})
			aP:AddToggle("Speedhack", {
				Text = "Speedhack",
				Default = _F,
				Callback = function(aR)
					M.Speedhack = aR
					T("Speedhack")
					local aS = X()
					if aR then
						N.Speedhack = l.Heartbeat:Connect(function()
							local h = X()
							if h then
								h.WalkSpeed = M.YBSpeed
							end
						end)
					elseif aS then
						aS.WalkSpeed = 16
					end
				end,
			})
			aP:AddSlider("YBSpeed", {
				Text = "WalkSpeed",
				Default = 42,
				Min = 16,
				Max = 200,
				Decimals = 0,
				Callback = function(v)
					M.YBSpeed = _tn(v) or 42
				end,
			})
			aP:AddToggle("LOCAL_AutoSprint", {
				Text = "Auto Sprint",
				Description = "Keeps you sprinting",
				Default = _F,
				Callback = function(aR)
					if aR then
						U("LOCAL_AutoSprint", 0.6, function()
							local aS = V()
							if aS and not aS:GetAttribute("Sprinting") then
								ab("ToggleSprinting")
							end
						end)
					else
						M.LOCAL_AutoSprint = _F
						T("LOCAL_AutoSprint")
					end
				end,
			})
			aP:AddToggle("YBInfJump", {
				Text = "Infinite Jump",
				Default = _F,
				Callback = function(aR)
					M.YBInfJump = aR
					T("YBInfJump")
					if aR then
						N.YBInfJump = o.JumpRequest:Connect(function()
							local aS = W()
							if aS then
								aS.AssemblyLinearVelocity =
									_vn(aS.AssemblyLinearVelocity.X, M.YBJumpHeight, aS.AssemblyLinearVelocity.Z)
							end
						end)
					end
				end,
			})
			local aR = aP:AddToggle("Noclip", {
				Text = "Noclip",
				Default = _F,
				Callback = function(aS)
					M.Noclip = aS
					T("Noclip")
					if aS then
						N.Noclip = l.Stepped:Connect(function()
							local aT = V()
							if aT then
								for _, p in _ip(aT:GetDescendants()) do
									if p:IsA("BasePart") then
										p.CanCollide = _F
									end
								end
							end
						end)
					else
						local aT = V()
						if aT then
							for _, p in _ip(aT:GetDescendants()) do
								if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
									p.CanCollide = _T
								end
							end
						end
					end
				end,
			})
			E:BindKeybind(aR, { Default = Enum.KeyCode.T })
		end
		do
			local aP = aN:AddGroupbox("Teleports", "compass")
			local aQ = {}
			for k in _pr(L) do
				_tin(aQ, k)
			end
			table.sort(aQ)
			aP:AddDropdown("TP_Location", {
				Text = "Location",
				Values = aQ,
				Default = "Safe Zone",
				Callback = function(v)
					M.TP_Location = _ts(v or "Safe Zone")
				end,
			})
			aP:AddButton({
				Text = "Teleport To Location",
				Callback = function()
					local cf = L[M.TP_Location]
					if cf then
						ak(cf)
					end
				end,
			})
			aP:AddButton({
				Text = "Safe Zone",
				Description = "Teleports you somewhere safe",
				Callback = function()
					ak(L["Safe Zone"])
				end,
			})
			aP:AddButton({
				Text = "Give ClickTP",
				Description = "Adds a ClickTP tool to your backpack",
				Callback = function()
					local bp = D and D:FindFirstChild("Backpack")
					if bp and not bp:FindFirstChild("ClickTP") then
						local aR = _iw("Tool")
						aR.Name = "ClickTP"
						aR.RequiresHandle = _F
						aR.Activated:Connect(function()
							local aS = D:GetMouse()
							local aT = W()
							if aT and aS and aS.Hit then
								aT.CFrame = _cf(aS.Hit.Position + _vn(0, 3, 0))
							end
						end)
						aR.Parent = bp
						E:Notify({ Title = "ClickTP", Description = "Added ClickTP to backpack.", Time = 3 })
					end
				end,
			})
			aP:AddToggle("YBDeathReturn", {
				Text = "TP Back On Death",
				Default = _F,
				Callback = function(aR)
					M.YBDeathReturn = aR
					T("DeathReturn")
					if aR and D then
						local function aS(aT)
							local aU = aT and aT:FindFirstChildOfClass("Humanoid")
							if aU then
								aU.Died:Connect(function()
									local r = W(aT)
									if r then
										M.LastDeathPos = r.CFrame
									end
								end)
							end
						end
						if D.Character then
							aS(D.Character)
						end
						N.DeathReturn = D.CharacterAdded:Connect(function(aT)
							local r = aT:WaitForChild("HumanoidRootPart", 5)
							if M.YBDeathReturn and r and M.LastDeathPos then
								_tkw(0.45)
								r.CFrame = M.LastDeathPos
							end
							aS(aT)
						end)
					end
				end,
			})
		end
		do
			local aP = aO:AddGroupbox("Visuals & Performance", "sun")
			aP:AddToggle("YBFullbright", {
				Text = "FullBright",
				Default = _F,
				Callback = function(aQ)
					M.YBFullbright = aQ
					if aQ then
						Q.Lighting = { Brightness = B.Brightness, FogEnd = B.FogEnd, GlobalShadows = B.GlobalShadows }
						B.Brightness = 2
						B.FogEnd = 1e6
						B.GlobalShadows = _F
					elseif Q.Lighting then
						B.Brightness = Q.Lighting.Brightness
						B.FogEnd = Q.Lighting.FogEnd
						B.GlobalShadows = Q.Lighting.GlobalShadows
						Q.Lighting = nil
					end
				end,
			})
			aP:AddToggle("YBFov", {
				Text = "Field Of View",
				Default = _F,
				Callback = function(aQ)
					M.YBFov = aQ
					T("YBFov")
					local aR = workspace.CurrentCamera
					if aQ then
						if aR then
							Q.FOV = aR.FieldOfView
						end
						N.YBFov = l.RenderStepped:Connect(function()
							local c = workspace.CurrentCamera
							if c then
								c.FieldOfView = M.YBFovValue
							end
						end)
					elseif aR and Q.FOV then
						aR.FieldOfView = Q.FOV
						Q.FOV = nil
					end
				end,
			})
			aP:AddSlider("YBFovValue", {
				Text = "FOV Value",
				Default = 75,
				Min = 50,
				Max = 120,
				Decimals = 0,
				Callback = function(v)
					M.YBFovValue = _tn(v) or 75
				end,
			})
			aP:AddToggle("YBInfZoom", {
				Text = "Infinite Zoom",
				Default = _F,
				Callback = function(aQ)
					M.YBInfZoom = aQ
					if D then
						if aQ then
							Q.MaxZoom = D.CameraMaxZoomDistance
							D.CameraMaxZoomDistance = 1e5
						elseif Q.MaxZoom then
							D.CameraMaxZoomDistance = Q.MaxZoom
							Q.MaxZoom = nil
						end
					end
				end,
			})
			aP:AddToggle("MISC_LowGraphics", {
				Text = "Low Graphics / Potato Mode",
				Default = _F,
				Callback = function(aQ)
					M.MISC_LowGraphics = aQ
					if aQ then
						B.GlobalShadows = _F
						for _, aR in _ip(workspace:GetDescendants()) do
							if aR:IsA("ParticleEmitter") or aR:IsA("Trail") or aR:IsA("Beam") then
								aR.Enabled = _F
							end
						end
					else
						B.GlobalShadows = _T
					end
				end,
			})
			aP:AddToggle("YBNo3D", {
				Text = "Disable 3D Rendering",
				Default = _F,
				Callback = function(aQ)
					M.YBNo3D = aQ
					_pc(function()
						l:Set3dRenderingEnabled(not aQ)
					end)
				end,
			})
		end
		do
			local aP = aO:AddGroupbox("Server Browser & Safety", "shield-check")
			aP:AddToggle("YBAntiVoid", {
				Text = "Anti Void",
				Default = _F,
				Callback = function(aQ)
					M.YBAntiVoid = aQ
					if aQ then
						if not Q.VoidFloor then
							local p = _iw("Part")
							p.Name = "ZeroYBA_VoidFloor"
							p.Anchored = _T
							p.CanCollide = _T
							p.Transparency = 1
							p.Size = _vn(4096, 4, 4096)
							p.Position = _vn(0, -140, 0)
							p.Parent = workspace
							Q.VoidFloor = p
						end
					elseif Q.VoidFloor then
						Q.VoidFloor:Destroy()
						Q.VoidFloor = nil
					end
				end,
			})
			aP:AddToggle("YBAntiAfk", {
				Text = "Anti AFK",
				Default = _F,
				Callback = function(aQ)
					M.YBAntiAfk = aQ
					T("YBAntiAfk")
					if aQ and D and D.Idled then
						N.YBAntiAfk = D.Idled:Connect(function()
							R("AntiAfk", function()
								C:CaptureController()
								C:ClickButton2(_v2(0, 0))
							end)
						end)
					end
				end,
			})
			aP:AddToggle("InstantPrompts", {
				Text = "Instant ProximityPrompts",
				Default = _F,
				Callback = function(aQ)
					M.InstantPrompts = aQ
					T("InstantPrompts")
					if aQ then
						N.InstantPrompts = u.PromptButtonHoldBegan:Connect(function(aR)
							am(aR)
						end)
					end
				end,
			})
			aP:AddDropdown("HopTo", {
				Text = "Hop To",
				Values = { "Smallest", "Fullest", "Lowest Ping" },
				Default = "Smallest",
				Callback = function(v)
					M.HopTo = _ts(v or "Smallest")
				end,
			})
			aP:AddSlider("LOCAL_ServerHopMinPlayers", {
				Text = "Min Players",
				Default = 1,
				Min = 0,
				Max = 16,
				Decimals = 0,
				Callback = function(v)
					M.LOCAL_ServerHopMinPlayers = _tn(v) or 1
				end,
			})
			aP:AddSlider("LOCAL_ServerHopMaxPlayers", {
				Text = "Max Players",
				Default = 14,
				Min = 1,
				Max = 20,
				Decimals = 0,
				Callback = function(v)
					M.LOCAL_ServerHopMaxPlayers = _tn(v) or 14
				end,
			})
			aP:AddInput("ServerLink", {
				Text = "Join By Link / Job ID",
				Placeholder = "Paste Job ID or server link",
				Callback = function(v)
					M.ServerLink = _ts(v or "")
				end,
			})
			aP:AddButton({
				Text = "Join Link",
				Callback = function()
					local aQ = M.ServerLink:match("gameInstanceId=([%x%-]+)") or M.ServerLink:match("([%x%-]+)")
					if aQ and #aQ > 8 then
						z:TeleportToPlaceInstance(game.PlaceId, aQ, D)
					else
						E:Notify({ Title = "Join Link", Description = "Invalid server link or Job ID", Time = 3 })
					end
				end,
			})
			aP:AddButton({
				Text = "Rejoin Server",
				Callback = function()
					R("Rejoin", function()
						z:TeleportToPlaceInstance(game.PlaceId, game.JobId, D)
					end)
				end,
			})
			aP:AddButton({
				Text = "Server Hop",
				Callback = function()
					au(M.HopTo)
				end,
			})
		end
		E:OnUnload(function()
			for k in _pr(M) do
				if type(M[k]) == "boolean" then
					M[k] = _F
				end
			end
			for aP in _pr(N) do
				T(aP)
			end
			for aP in _pr(P) do
				an(aP)
			end
			if Q.FlyBV then
				Q.FlyBV:Destroy()
				Q.FlyBV = nil
			end
			if Q.FlyBG then
				Q.FlyBG:Destroy()
				Q.FlyBG = nil
			end
			if Q.VoidFloor then
				Q.VoidFloor:Destroy()
				Q.VoidFloor = nil
			end
			local h = X()
			if h then
				h.PlatformStand = _F
				h.WalkSpeed = 16
			end
			local aP = workspace.CurrentCamera
			if aP and Q.FOV then
				aP.FieldOfView = Q.FOV
				Q.FOV = nil
			end
			if D and Q.MaxZoom then
				D.CameraMaxZoomDistance = Q.MaxZoom
				Q.MaxZoom = nil
			end
			if Q.Lighting then
				B.Brightness = Q.Lighting.Brightness
				B.FogEnd = Q.Lighting.FogEnd
				B.GlobalShadows = Q.Lighting.GlobalShadows
				Q.Lighting = nil
			end
			_pc(function()
				l:Set3dRenderingEnabled(_T)
			end)
		end)
		local S =
			{ Unloaded = _F, Connections = N, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = M }
		local function aP(aQ, aR)
			if type(M) == "table" and M[aQ] ~= nil then
				return M[aQ]
			end
			local aS = E and E.Flags or {}
			if aS[aQ] ~= nil then
				return aS[aQ]
			end
			local aT = E and E.Options and E.Options[aQ]
			if type(aT) == "table" and aT.Value ~= nil then
				return aT.Value
			end
			return aR
		end
		local aQ = {
			CLEAN_SLUG = F,
			Library = E,
			Window = aA,
			Tabs = az,
			S = S,
			safeCall = R,
			getFlag = aP,
			Players = e,
			ReplicatedStorage = j,
			RunService = l,
			TweenService = m,
			UserInputService = o,
			ProximityPromptService = u,
			TeleportService = z,
			HttpService = A,
			Lighting = B,
			VirtualUser = C,
			LocalPlayer = D,
			STAND_LIST = G,
			SHINY_LIST = H,
			ITEM_LIST = I,
			QUEST_LIST = J,
			SHOP_ITEMS = K,
			LOCATION_POSITIONS = L,
			State = M,
			Connections = N,
			WarnedTags = O,
			EspObjects = P,
			SavedOriginals = Q,
			clearConnection = T,
			startWorkerLoop = U,
			getCharacter = V,
			getRoot = W,
			getHumanoid = X,
			getCharRemoteEvent = Y,
			getCharRemoteFunction = Z,
			fireCharRE = aa,
			invokeCharRF = ab,
			fireDialogue = ac,
			triggerNewDialogue = ad,
			toggleStand = ae,
			getPlayerMoney = af,
			getCurrentStandName = ag,
			getCurrentPity = ah,
			countBackpackItem = ai,
			useToolByName = aj,
			teleportTo = ak,
			firePrompt = am,
			clearEspEntry = an,
			clearEspPrefix = aq,
			upsertEsp = ar,
			getPlayerNames = as,
			collectLiveMobs = at,
			serverHop = au,
			setFarmStatus = av,
			collectSpawnedItems = aw,
			runItemFarmStep = ax,
			fightTargetModel = ay,
			MainCategory = aB,
			FarmTab = aC,
			FarmItemSub = aD,
			FarmNpcSub = aE,
			StandsTab = aF,
			StandsRollSub = aG,
			StandsPitySub = aH,
			NpcShopTab = aI,
			CombatCategory = aJ,
			CombatTab = aK,
			EspTab = aL,
			MiscCategory = aM,
			TravelTab = aN,
			ServerTab = aO,
		}
		do
			local aR = (function()
				return function(aS)
					local aT = aS.Library
					local aU = aS.Window
					local aV = aS.Tabs or {}
					local S = aS.S or {}
					local aW = aS.State or {}
					local aX = aS.Connections or S.Connections or {}
					local aY = aS.SavedOriginals or {}
					local aZ = aS.Exec or {}
					local a0 = aS.safeCall
						or function(a1, fn, ...)
							local ok, a2 = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:YBA] " .. _ts(a1) .. ": " .. _ts(a2))
							end
							return ok, a2
						end
					local a1 = aS.clearConnection
						or function(a2)
							local a3 = aX[a2]
							if a3 then
								_pc(function()
									a3:Disconnect()
								end)
								aX[a2] = nil
							end
						end
					local a2 = aS.getFlag
						or function(a3, a4)
							if type(aW) == "table" and aW[a3] ~= nil then
								return aW[a3]
							end
							local a5 = aT and aT.Flags or {}
							if a5[a3] ~= nil then
								return a5[a3]
							end
							local a6 = aT and aT.Options and aT.Options[a3]
							if type(a6) == "table" and a6.Value ~= nil then
								return a6.Value
							end
							return a4
						end
					local a3 = aS.Players
					local a4 = aS.ReplicatedStorage
					local a5 = aS.RunService
					local a6 = aS.TweenService
					local a7 = aS.UserInputService
					local a8 = aS.ProximityPromptService
					local a9 = aS.TeleportService
					local a_ = aS.HttpService
					local ba = aS.Lighting
					local bc = aS.VirtualUser
					local bd = aS.LocalPlayer or (a3 and a3.LocalPlayer)
					local be = aS.ITEM_LIST or {}
					local bf = aS.QUEST_LIST or {}
					local bh = aS.SHOP_ITEMS or {}
					local bi = aS.LOCATION_POSITIONS or {}
					local bj = aS.Framework or {}
					local bk = aS.RemotesExt or {}
					local bl = aS.HooksExt or {}
					local bm = aS.FarmExt or {}
					local bn = aS.UIExt or {}
					aS.Framework = bj
					aS.RemotesExt = bk
					aS.Remotes = aS.Remotes or bk
					aS.HooksExt = bl
					aS.Hooks = aS.Hooks or bl
					aS.FarmExt = bm
					aS.Farm = aS.Farm or bm
					aS.UIExt = bn
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					S.Hooks = S.Hooks or {}
					S.Remotes = S.Remotes or {}
					S.Farm = S.Farm or {}
					S.Framework = S.Framework or {}
					local function bo()
						local gg = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
						if type(gg) == "function" then
							local ok, bq = _pc(gg)
							if ok and type(bq) == "table" then
								return bq
							end
						end
						if type(aS.genv) == "table" then
							return aS.genv
						end
						return _G
					end
					local bq = bo()
					local function br(bs)
						if type(aZ) == "table" then
							local ev = _rg(aZ, bs)
							if ev ~= nil then
								return ev
							end
						end
						if type(bq) == "table" then
							local gv = _rg(bq, bs)
							if gv ~= nil then
								return gv
							end
						end
						if type(_G) == "table" then
							local g = _rg(_G, bs)
							if g ~= nil then
								return g
							end
						end
						return nil
					end
					local bs = br("hookmetamethod")
					local bt = br("hookfunction")
					local bu = br("getgc")
					local bw = br("filtergc")
					local bx = br("getconnections")
					local by = br("newcclosure") or function(fn)
						return fn
					end
					local bz = br("checkcaller") or function()
						return _F
					end
					local bA = br("islclosure") or function()
						return _T
					end
					local bB = br("getnamecallmethod")
					local bC = br("getrenv")
					local bD = br("getsenv")
					local bE = br("cloneref") or br("clonereference") or function(bF)
						return bF
					end
					local bF = br("getrawmetatable")
					local bG = br("setreadonly")
					local bH = br("getnilinstances")
					local bI = br("fireproximityprompt")
					local bJ = br("firetouchinterest")
					local bK = br("fireclickdetector")
					local bL = br("firesignal")
					local bM = br("replicatesignal")
					local bN = br("getthreadidentity") or br("getidentity")
					local bO = br("setthreadidentity") or br("set_thread_identity") or br("setthreadcontext")
					local bP = br("getcallingscript")
					local bQ = br("request") or br("http_request")
					local bR = br("queue_on_teleport") or br("queueonteleport")
					local bS = br("isfile")
					local bT = br("readfile")
					local bU = br("writefile")
					local bV = br("delfile")
					local bW = br("makefolder")
					local bX = br("isfolder")
					local bY = br("listfiles")
					local bZ = br("getcustomasset")
					local b0 = br("gethui")
					local b1 = br("setclipboard")
					local b2 = br("setfpscap")
					local b3 = br("identifyexecutor")
					local b4 = (debug and type(debug.getconstants) == "function" and debug.getconstants)
						or br("getconstants")
					local b5 = (debug and type(debug.getinfo) == "function" and debug.getinfo) or br("getinfo")
					local function b6(b7)
						if _tf(b7) ~= "Instance" then
							return b7
						end
						local ok, b8 = _pc(bE, b7)
						if ok and _tf(b8) == "Instance" then
							return b8
						end
						return b7
					end
					local function b7(b8)
						if not game or type(game.GetService) ~= "function" then
							return nil
						end
						local ok, b9 = _pc(game.GetService, game, b8)
						if ok and b9 ~= nil then
							return b6(b9)
						end
						return nil
					end
					local b8 = b7("CoreGui")
					local b9 = b7("GuiService")
					local b_ = b7("Stats")
					local ca = b7("MarketplaceService")
					local cb = b7("StarterGui")
					local ce = b7("TextChatService")
					local function ci()
						if type(os) == "table" and type(os.clock) == "function" then
							return os.clock()
						end
						return tick()
					end
					local function cj(ck, cl, cm, cn)
						if aT and type(aT.Notify) == "function" then
							_pc(
								aT.Notify,
								aT,
								{ Title = _ts(ck or "Katalyst"), Description = _ts(cl or ""), Time = _tn(cm) or 3, Type = cn }
							)
						end
					end
					local function ck(cl)
						if not aT or type(cl) ~= "string" or cl == "" then
							return _F
						end
						local cm = type(aT.Options) == "table" and aT.Options[cl] ~= nil
						local cn = type(aT.Toggles) == "table" and aT.Toggles[cl] ~= nil
						return (not cm) and not cn
					end
					local function cl(cm, cn)
						if not aT or type(cn) ~= "function" then
							return _F
						end
						local co = (type(aT.Options) == "table" and aT.Options[cm])
							or (type(aT.Toggles) == "table" and aT.Toggles[cm])
						if type(co) ~= "table" then
							return _F
						end
						if type(co.OnChanged) == "function" then
							local ok = _pc(co.OnChanged, co, cn)
							if ok then
								return _T
							end
						end
						if type(co.Callback) == "function" then
							local cp = co.Callback
							co.Callback = function(v, ...)
								local cq = cp(v, ...)
								_pc(cn, v)
								return cq
							end
							return _T
						end
						return _F
					end
					local function cm(cn)
						if not cn then
							return
						end
						if _tf(cn) == "RBXScriptConnection" or type(cn) == "userdata" then
							_pc(function()
								cn:Disconnect()
							end)
							return
						end
						if type(cn) == "table" then
							if type(cn.Disconnect) == "function" then
								_pc(cn.Disconnect, cn)
							elseif type(cn.Destroy) == "function" then
								_pc(cn.Destroy, cn)
							elseif type(cn.stop) == "function" then
								_pc(cn.stop, cn)
							end
						elseif type(cn) == "function" then
							_pc(cn)
						end
					end
					local function cn(co, cp, cq)
						if _tf(co) ~= "Instance" or type(cp) ~= "string" then
							return nil
						end
						local ok, cr = _pc(co.FindFirstChild, co, cp, cq == _T)
						if ok then
							return cr
						end
						return nil
					end
					local function co(cp)
						local cq = cp or bd
						if _tf(cq) ~= "Instance" then
							return nil
						end
						local ch = cq.Character
						if _tf(ch) == "Instance" and ch.Parent then
							return ch
						end
						local cr = cn(workspace, "Living")
						if cr then
							return cn(cr, cq.Name)
						end
						return nil
					end
					local function cp(cq)
						local cr = cq or co()
						return cn(cr, "HumanoidRootPart")
					end
					local function cq(cr)
						local cs = cr or co()
						if _tf(cs) ~= "Instance" then
							return nil
						end
						local ok, ct = _pc(cs.FindFirstChildOfClass, cs, "Humanoid")
						return ok and ct or nil
					end
					local function cr(cs)
						local ct = cs or co()
						return cn(ct, "StandMorph")
					end
					local function cs(ct)
						local cu = ct or bd
						return cn(cu, "PlayerStats")
					end
					local function ct(cu, cv, cw)
						local cx = cs(cu)
						local cy = cn(cx, cv)
						if cy and cy:IsA("ValueBase") then
							return cy.Value
						end
						return cw
					end
					local function cu(cv)
						local cw = cv or bd
						return cn(cw, "Backpack")
					end
					local function cv(cw)
						local cx = cw or bd
						return cn(cx, "PlayerGui")
					end
					local function cw()
						local cx = 60
						if b_ then
							_pc(function()
								local cy = b_:FindFirstChild("Network")
								local cz = cy and cy:FindFirstChild("ServerStatsItem")
								local dp = cz and cz:FindFirstChild("Data Ping")
								if dp and type(dp.GetValue) == "function" then
									cx = _tn(dp:GetValue()) or cx
								end
							end)
						end
						return _mx(0, cx)
					end
					local function cx(cy)
						local cz = _tn(cy) or 0
						if aW.PingCompensation then
							local cA = _tn(aW.PingDelayCap) or 0.35
							local cB = _mc(cw() / 1000, 0, cA)
							return _mx(cz, 0.06) + cB
						end
						return cz
					end
					local cy = S.Hooks
					cy.Originals = cy.Originals or {}
					cy.Installed = cy.Installed or {}
					cy.DisabledConnections = cy.DisabledConnections or {}
					cy.PatchedGCTables = cy.PatchedGCTables or {}
					cy.BypassLogs = cy.BypassLogs or {}
					cy.RemoteTraffic = cy.RemoteTraffic or {}
					cy.ModuleConns = cy.ModuleConns or {}
					cy.CreatedGuis = cy.CreatedGuis or {}
					cy.CreatedTools = cy.CreatedTools or {}
					cy.InfPilotConn = cy.InfPilotConn or nil
					cy.KeySpoofEnabled = cy.KeySpoofEnabled ~= _F
					local cz = S.Remotes
					cz.LastCharRE = cz.LastCharRE or nil
					cz.LastCharRF = cz.LastCharRF or nil
					cz.RequiredModules = cz.RequiredModules or {}
					cz.LastStandToggleAt = cz.LastStandToggleAt or 0
					cz.LastDialogueAt = cz.LastDialogueAt or 0
					local cA = S.Farm
					cA.ItemCache = cA.ItemCache or {}
					cA.ItemCacheInit = cA.ItemCacheInit or _F
					cA.ItemFarmRunning = cA.ItemFarmRunning or _F
					cA.ItemFarmStatus = cA.ItemFarmStatus or "Idle"
					cA.LastSellAt = cA.LastSellAt or 0
					cA.LastBuyAt = cA.LastBuyAt or 0
					cA.LastHopCheckAt = cA.LastHopCheckAt or 0
					cA.NoQuestKillEnabled = cA.NoQuestKillEnabled or _F
					cA.QuestFarmActive = cA.QuestFarmActive or _F
					cA.PlayerFarmActive = cA.PlayerFarmActive or _F
					cA.CurrentQuest = cA.CurrentQuest or nil
					cA.CurrentEnemy = cA.CurrentEnemy or nil
					cA.OriginalCFrame = cA.OriginalCFrame or nil
					cA.CompletedQuest = cA.CompletedQuest or _F
					cA.NoclipActive = cA.NoclipActive or _F
					cA.NoclipConn = cA.NoclipConn or nil
					cA.HamonConsumers = cA.HamonConsumers or {}
					cA.HamonLoopActive = cA.HamonLoopActive or _F
					cA.HamonCharging = cA.HamonCharging or _F
					cA.HamonStart = _tn(aW.FARM_HamonChargeStart) or 20
					cA.HamonEnd = _tn(aW.FARM_HamonChargeEnd) or 90
					cA.CachedSellables = cA.CachedSellables or nil
					cA.SellablesScanned = cA.SellablesScanned or _F
					cA.LastVelocityZeroAt = cA.LastVelocityZeroAt or 0
					cA.ServerListMap = cA.ServerListMap or {}
					local function cB(cC, cD)
						if not cD then
							return nil
						end
						local cE = cy.ModuleConns[cC]
						if cE then
							cm(cE)
						end
						cy.ModuleConns[cC] = cD
						return cD
					end
					local function cC(cD)
						local cE = cy.ModuleConns[cD]
						if cE then
							cm(cE)
							cy.ModuleConns[cD] = nil
						end
					end
					local function cD(cE)
						local cF = _sf("[%.2f] %s", ci(), _ts(cE))
						_tin(cy.BypassLogs, cF)
						if #cy.BypassLogs > 200 then
							_trm(cy.BypassLogs, 1)
						end
					end
					do
						function bj.newMaid()
							local cE = { jobs = {}, named = {} }
							function cE:Give(cF, cG)
								if cF == nil then
									return cF
								end
								if type(cG) == "string" and cG ~= "" then
									self:Drop(cG)
									self.named[cG] = cF
								end
								_tin(self.jobs, cF)
								return cF
							end
							function cE:Has(cF)
								return self.named[cF] ~= nil
							end
							function cE:Drop(cF)
								local cG = self.named[cF]
								if cG ~= nil then
									self.named[cF] = nil
									cm(cG)
									for i = #self.jobs, 1, -1 do
										if self.jobs[i] == cG then
											_trm(self.jobs, i)
										end
									end
								end
							end
							function cE:Clean()
								local cF = self.jobs
								self.jobs = {}
								self.named = {}
								for i = #cF, 1, -1 do
									cm(cF[i])
								end
							end
							return cE
						end
						local cE = S.Framework.MainMaid or bj.newMaid()
						S.Framework.MainMaid = cE
						local cF = S.Framework.SchedTasks or {}
						S.Framework.SchedTasks = cF
						bj.Sched = bj.Sched or {}
						function bj.Sched.every(cG, cH, fn)
							if type(cG) ~= "string" or type(fn) ~= "function" then
								return nil
							end
							cF[cG] = { interval = _mx(0.05, _tn(cH) or 1), acc = 0, fn = fn, enabled = _T }
							return {
								Disconnect = function()
									cF[cG] = nil
								end,
							}
						end
						function bj.Sched.stop(cG)
							cF[cG] = nil
						end
						function bj.Sched.stopAll()
							table.clear(cF)
						end
						function bj.Sched.step(dt)
							if S.Unloaded then
								return
							end
							local cG = _tn(dt) or 0.016
							for cH, cI in _pr(cF) do
								if cI.enabled then
									cI.acc = cI.acc + cG
									if cI.acc >= cI.interval then
										cI.acc = 0
										a0("Sched:" .. cH, cI.fn)
									end
								end
							end
						end
						function bj.trim(cG)
							return (_ts(cG or ""):gsub("^%s+", ""):gsub("%s+$", ""))
						end
						function bj.sanitizeName(cG)
							local s = _ts(cG or "Script"):gsub("[^%w]+", "_")
							s = s:gsub("^_+", ""):gsub("_+$", "")
							if s == "" then
								s = "ZeroScript"
							end
							return s:sub(1, 40)
						end
						function bj.getInstancePath(cG, cH)
							local cI = {}
							local cJ = cG
							local cK = cH or game
							while _tf(cJ) == "Instance" and cJ ~= cK do
								_tin(cI, 1, cJ.Name .. ":" .. cJ.ClassName)
								cJ = cJ.Parent
							end
							return _tcc(cI, "/")
						end
						function bj.computePosition(cG)
							local t = _tf(cG)
							if t == "Vector3" then
								return cG
							elseif t == "CFrame" then
								return cG.Position
							elseif t == "Instance" then
								if cG:IsA("BasePart") then
									return cG.Position
								elseif cG:IsA("Attachment") then
									return cG.WorldPosition
								elseif cG:IsA("Model") then
									local cH = cn(cG, "HumanoidRootPart") or cG.PrimaryPart
									if cH and cH:IsA("BasePart") then
										return cH.Position
									end
									local ok, cI = _pc(cG.GetPivot, cG)
									if ok and _tf(cI) == "CFrame" then
										return cI.Position
									end
								end
							end
							return nil
						end
						function bj.resolveChildren(cG)
							if _tf(cG) == "Instance" then
								return cG:GetChildren()
							elseif type(cG) == "table" then
								return cG
							elseif type(cG) == "string" and #cG > 0 then
								local cH = {}
								local cI = cG:lower()
								for _, cJ in _ip(workspace:GetDescendants()) do
									if cJ.Name:lower():find(cI, 1, _T) then
										_tin(cH, cJ)
									end
								end
								return cH
							end
							return {}
						end
						function bj.getExecutorLabel()
							if type(b3) == "function" then
								local ok, cG, cH = _pc(b3)
								if ok and type(cG) == "string" and cG ~= "" then
									if type(cH) == "string" and cH ~= "" then
										return cG .. " (" .. cH .. ")"
									end
									return cG
								end
							end
							return "Standard Luau"
						end
						local cG = { Active = _F, NameMap = {}, TextLabels = _sm({}, { __mode = "k" }) }
						function bj.rewriteLabelIdentity(cH)
							if _tf(cH) ~= "Instance" or not cH:IsA("TextLabel") then
								return
							end
							local cI = cH.Text
							if type(cI) ~= "string" or cI == "" then
								return
							end
							for cJ, cK in _pr(cG.NameMap) do
								if type(cJ) == "string" and #cJ > 0 and cI:find(cJ, 1, _T) then
									cH.Text = cI:gsub(cJ, _ts(cK))
									break
								end
							end
						end
						function bj.watchTextLabel(cH)
							if _tf(cH) ~= "Instance" or cG.TextLabels[cH] then
								return
							end
							cG.TextLabels[cH] = _T
							cE:Give(cH:GetPropertyChangedSignal("Text"):Connect(function()
								if cG.Active then
									bj.rewriteLabelIdentity(cH)
								end
							end))
							if cG.Active then
								bj.rewriteLabelIdentity(cH)
							end
						end
						function bj.setIdentitySpoof(cH, cI)
							cG.Active = cH == _T
							if not cH then
								cE:Drop("identity.humanoids")
								cE:Drop("identity.players")
								return
							end
							if bd then
								local cJ = _ts(cI or aW.SpoofUsername or "Anonymous")
								cG.NameMap[bd.Name] = cJ
								cG.NameMap[bd.DisplayName] = cJ
							end
							local cJ = {}
							local pg = cv()
							if pg then
								_tin(cJ, pg)
							end
							if b8 then
								_tin(cJ, b8)
							end
							for _, cK in _ip(cJ) do
								for _, cL in _ip(cK:GetDescendants()) do
									if cL:IsA("TextLabel") then
										bj.watchTextLabel(cL)
									end
								end
								cE:Give(cK.DescendantAdded:Connect(function(cL)
									task.defer(function()
										if cG.Active and cL:IsA("TextLabel") then
											bj.watchTextLabel(cL)
										end
									end)
								end))
							end
							if a3 then
								cE:Give(
									a3.PlayerAdded:Connect(function(cK)
										cE:Give(cK.CharacterAdded:Connect(function(ch)
											_tkw(0.2)
											if not cG.Active then
												return
											end
											local cL = cq(ch)
											if cL and cG.NameMap[cL.DisplayName] then
												_pc(function()
													cL.DisplayName = cG.NameMap[cL.DisplayName]
												end)
											end
										end))
									end),
									"identity.players"
								)
							end
							bj.Sched.every("identity.humanoids", 1, function()
								if not cG.Active or not a3 then
									return
								end
								for _, cK in _ip(a3:GetPlayers()) do
									local ch = cK.Character
									if ch then
										local cL = cq(ch)
										if cL then
											local cM = cG.NameMap[cL.DisplayName] or cG.NameMap[cK.Name]
											if cM and cL.DisplayName ~= cM then
												_pc(function()
													cL.DisplayName = cM
												end)
											end
										end
									end
								end
							end)
						end
						local cH = "KatalystHub"
						local cI = "KatalystHub/YBA"
						local cJ = cI .. "/hop_history.json"
						local cK = cI .. "/rejoin_spot.json"
						local cL = cI .. "/pending_events.json"
						local function cM()
							if type(bW) ~= "function" then
								return _F
							end
							_pc(bW, cH)
							_pc(bW, cI)
							_pc(bW, cI .. "/scripts")
							return _T
						end
						function bj.getAutoloadPath(cN)
							if cN and bd then
								return cI .. "/autoload_" .. _ts(bd.UserId) .. ".txt"
							end
							return cI .. "/autoload.txt"
						end
						function bj.loadHopHistory()
							if type(bS) ~= "function" or type(bT) ~= "function" or not a_ then
								return {}
							end
							local cN, cO = _pc(bS, cJ)
							if not cN or not cO then
								return {}
							end
							local cP, cQ = _pc(bT, cJ)
							if not cP or type(cQ) ~= "string" then
								return {}
							end
							local cR, cS = _pc(a_.JSONDecode, a_, cQ)
							if not cR or type(cS) ~= "table" then
								return {}
							end
							local cT = os.time()
							local cU = {}
							for cV, ts in _pr(cS) do
								if type(ts) == "number" and (cT - ts) < 900 then
									cU[_ts(cV)] = ts
								end
							end
							return cU
						end
						function bj.recordHopHistory(cN)
							if type(cN) ~= "string" or cN == "" or type(bU) ~= "function" or not a_ then
								return _F
							end
							cM()
							local cO = bj.loadHopHistory()
							cO[cN] = os.time()
							local cP, cQ = _pc(a_.JSONEncode, a_, cO)
							if cP and type(cQ) == "string" then
								return _pc(bU, cJ, cQ)
							end
							return _F
						end
						function bj.saveRejoinSpot()
							local cN = cp()
							if not cN or type(bU) ~= "function" or not a_ then
								return _F
							end
							cM()
							local cO = { cN.CFrame:GetComponents() }
							local cP = { place = game.PlaceId, at = os.time(), cf = cO }
							local cQ, cR = _pc(a_.JSONEncode, a_, cP)
							if cQ and type(cR) == "string" then
								return _pc(bU, cK, cR)
							end
							return _F
						end
						function bj.tryRestoreRejoinSpot()
							if type(bS) ~= "function" or type(bT) ~= "function" or not a_ then
								return _F
							end
							local cN, cO = _pc(bS, cK)
							if not cN or not cO then
								return _F
							end
							local cP, cQ = _pc(bT, cK)
							if type(bV) == "function" then
								_pc(bV, cK)
							end
							if not cP or type(cQ) ~= "string" then
								return _F
							end
							local cR, cS = _pc(a_.JSONDecode, a_, cQ)
							if not cR or type(cS) ~= "table" then
								return _F
							end
							if
								cS.place ~= game.PlaceId
								or (os.time() - (_tn(cS.at) or 0)) > 120
								or type(cS.cf) ~= "table"
								or #cS.cf < 12
							then
								return _F
							end
							local cf = _cf(table.unpack(cS.cf, 1, 12))
							_tks(function()
								local ch = co()
								if not ch and bd then
									ch = bd.CharacterAdded:Wait()
								end
								if ch then
									local cT = ch:WaitForChild("HumanoidRootPart", 8)
									if cT then
										_tkw(0.35)
										cT.CFrame = cf
										cj("Rejoin Spot", "Restored your saved position.", 3, "Info")
									end
								end
							end)
							return _T
						end
						function bj.saveScriptFile(cN, cO)
							if type(bU) ~= "function" or type(cO) ~= "string" then
								return _F, "Executor writefile unavailable"
							end
							cM()
							local cP = cN and bj.sanitizeName(cN) or os.date("%Y-%m-%d_%H-%M-%S")
							local cQ = cI .. "/scripts/" .. cP .. ".lua"
							local ok, cR = _pc(bU, cQ, cO)
							if ok then
								return _T, cQ
							end
							return _F, _ts(cR)
						end
						function bj.queueRestoreItemFarm()
							if type(bq) == "table" then
								_rs(bq, "_zeroRestoreItemFarm", _T)
							end
							if type(bR) == "function" then
								_pc(bR, "getgenv()._zeroRestoreItemFarm = true")
							end
						end
						function bj.fetchPublicServers(cN)
							if not a_ then
								return {}
							end
							local cO = (cN == "Asc" or cN == "Desc") and cN or "Desc"
							local cP = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								cO
							)
							local cQ, cR = _pc(game.HttpGet, game, cP)
							if not cQ or type(cR) ~= "string" then
								return {}
							end
							local cS, cT = _pc(a_.JSONDecode, a_, cR)
							if not cS or type(cT) ~= "table" or type(cT.data) ~= "table" then
								return {}
							end
							local cU = {}
							for _, cV in _ip(cT.data) do
								if
									type(cV) == "table"
									and cV.id ~= game.JobId
									and cV.playing
									and cV.maxPlayers
									and cV.playing < cV.maxPlayers
								then
									_tin(cU, cV)
								end
							end
							return cU
						end
						function bj.teleportToServer(cN, cO)
							if not a9 or not bd then
								return _F
							end
							local ok = _pc(a9.TeleportToPlaceInstance, a9, cN or game.PlaceId, cO, bd)
							if not ok then
								cj("Server Hop", "Couldn't join that server", 3, "Warn")
							end
							return ok
						end
						function bj.hopServer(cN)
							local cO = _ts(cN or aW.HopTo or "Smallest")
							local cP = (cO == "Smallest") and "Asc" or "Desc"
							local cQ = bj.fetchPublicServers(cP)
							if #cQ == 0 then
								cj("Server Hop", "No other server found, rejoining", 3, "Info")
								return bj.teleportToServer(game.PlaceId, game.JobId)
							end
							local cR = bj.loadHopHistory()
							local cS = _tn(aW.LOCAL_ServerHopMinPlayers) or 1
							local cT = _tn(aW.LOCAL_ServerHopMaxPlayers) or 14
							local function cU(cV, cW, cX)
								local cY = {}
								for _, cZ in _ip(cV) do
									local c0 = _tn(cZ.playing) or 0
									local c1 = (not cW) or (c0 >= cS and c0 <= cT)
									local c2 = (not cX) or not cR[cZ.id]
									if c1 and c2 then
										_tin(cY, cZ)
									end
								end
								if #cY == 0 then
									return nil
								end
								if cO == "Random" then
									return cY[math.random(1, #cY)]
								elseif cO == "Lowest Ping" then
									local cZ = cY[1]
									for i = 2, #cY do
										if (_tn(cY[i].ping) or 9999) < (_tn(cZ.ping) or 9999) then
											cZ = cY[i]
										end
									end
									return cZ
								end
								return cY[1]
							end
							local cV = cU(cQ, _T, _T)
							if not cV then
								cj(
									"Server Hop",
									"No server matched your Min/Max players; widening search...",
									2,
									"Info"
								)
								cV = cU(cQ, _F, _T) or cU(cQ, _F, _F)
							end
							if cV and cV.id then
								bj.recordHopHistory(game.JobId)
								cj(
									"Server Hop",
									_sf("Hopping to server (%d/%d players)", cV.playing or 0, cV.maxPlayers or 0),
									3,
									"Info"
								)
								return bj.teleportToServer(game.PlaceId, cV.id)
							end
							cj("Server Hop", "No other server found, rejoining", 3, "Info")
							return bj.teleportToServer(game.PlaceId, game.JobId)
						end
						function bj.refreshServerBrowser()
							local cN = bj.fetchPublicServers("Desc")
							local cO = {}
							table.clear(cA.ServerListMap)
							for i, cP in _ip(cN) do
								local cQ = cP.ping and (_ts(cP.ping) .. "ms") or "?ms"
								local cR =
									_sf("#%d  %d/%d players  %s", i, _tn(cP.playing) or 0, _tn(cP.maxPlayers) or 0, cQ)
								_tin(cO, cR)
								cA.ServerListMap[cR] = cP.id
							end
							if #cO == 0 then
								cO = { "No servers found" }
							end
							local cP = aT and aT.Options and aT.Options.ServerPick
							if cP and type(cP.SetValues) == "function" then
								_pc(cP.SetValues, cP, cO)
							end
							return cO
						end
						function bj.joinSelectedServer()
							local cN = aT and aT.Options and aT.Options.ServerPick
							local cO = cN and cN.Value or ""
							local cP = cA.ServerListMap[cO]
							if not cP then
								cj("Server Browser", "Pick a server first", 3, "Warn")
								return _F
							end
							cj("Server Browser", "Joining selected server...", 2, "Info")
							return bj.teleportToServer(game.PlaceId, cP)
						end
						function bj.copyServerLink()
							local cN =
								_sf("https://www.roblox.com/games/%d?gameInstanceId=%s", game.PlaceId, _ts(game.JobId))
							if type(b1) == "function" then
								local ok = _pc(b1, cN)
								if ok then
									cj("Server Link", "Invite copied to clipboard", 3, "Info")
									return _T
								end
							end
							cj("Server Link", cN, 5, "Info")
							return _F
						end
						function bj.createSafeScreenGui(cN)
							local sg = _iw("ScreenGui")
							sg.Name = _ts(cN or "ZeroYBA_Overlay")
							sg.ResetOnSpawn = _F
							sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
							local cO = nil
							if type(b0) == "function" then
								local ok, cP = _pc(b0)
								if ok and _tf(cP) == "Instance" then
									cO = cP
								end
							end
							if not cO then
								cO = b8 or cv()
							end
							if cO then
								sg.Parent = cO
							end
							_tin(cy.CreatedGuis, sg)
							return sg
						end
						function bj.startChatAndBanWatch()
							if ce and ce.ChatVersion == Enum.ChatVersion.TextChatService and ce.MessageReceived then
								cE:Give(
									ce.MessageReceived:Connect(function(cN)
										if S.Unloaded or not cN then
											return
										end
										if not cN.TextSource and type(cN.Text) == "string" then
											local cO = cN.Text:lower()
											if cO:find("spawned", 1, _T) and aW.MAIN_ItemSpawnNotifier then
												cj("Chat Alert", cN.Text, 4, "Info")
											end
										end
									end),
									"events.textchat"
								)
							end
							if bd and bd.Chatted then
								_pc(function()
									cE:Give(
										bd.Chatted:Connect(function(cN)
											if S.Unloaded or type(cN) ~= "string" then
												return
											end
											if cN == "/rejoin" then
												bj.saveRejoinSpot()
												bj.teleportToServer(game.PlaceId, game.JobId)
											end
										end),
										"events.chatted"
									)
								end)
							end
							if b9 and b9.ErrorMessageChanged then
								_pc(function()
									cE:Give(
										b9.ErrorMessageChanged:Connect(function()
											if S.Unloaded or type(bU) ~= "function" or not a_ then
												return
											end
											local cN, cO = _pc(b9.GetErrorMessage, b9)
											if cN and type(cO) == "string" and #cO > 0 then
												cM()
												local cP = {}
												if type(bS) == "function" and type(bT) == "function" then
													local cQ, ex = _pc(bS, cL)
													if cQ and ex then
														local cR, cS = _pc(bT, cL)
														local cT, cU = cR and _pc(a_.JSONDecode, a_, cS)
														if cT and type(cU) == "table" then
															cP = cU
														end
													end
												end
												_tin(cP, { t = os.time(), placeId = game.PlaceId, message = cO })
												_pc(bU, cL, a_:JSONEncode(cP))
											end
										end),
										"events.banwatch"
									)
								end)
							end
						end
						function bn.createStatusLabel(cN, cO, cP)
							local cQ = cN:AddLabel(_ts(cO) .. ": " .. _ts(cP))
							return {
								Set = function(_, cR)
									if cQ and type(cQ.SetText) == "function" then
										cQ:SetText(_ts(cO) .. ": " .. _ts(cR))
									end
								end,
								Raw = cQ,
							}
						end
						function bn.wrapListCallback(fn)
							return function(cN)
								if type(cN) == "table" then
									local cO = {}
									for k, v in _pr(cN) do
										if type(k) == "number" then
											_tin(cO, v)
										elseif v == _T then
											_tin(cO, k)
										end
									end
									return fn(cO)
								end
								return fn({ cN })
							end
						end
						function bn.balanceTabColumns(cN)
							if
								type(cN) ~= "table"
								or cN.Fixed
								or type(cN.Groupboxes) ~= "table"
								or type(cN.Columns) ~= "table"
							then
								return
							end
							local cO = {}
							for _, gb in _ip(cN.Groupboxes) do
								if
									gb.Card
									and gb.Card.Parent
									and (gb.Card.Parent == cN.Columns[1] or gb.Card.Parent == cN.Columns[2])
								then
									_tin(cO, gb)
								end
							end
							if #cO < 2 then
								return
							end
							local cP = {}
							for i, gb in _ip(cO) do
								cP[i] = (gb.Card.AbsoluteSize and gb.Card.AbsoluteSize.Y or 100) + 10
							end
							local cQ, cR = 0, 0
							for i, gb in _ip(cO) do
								if cQ <= cR then
									gb.Card.Parent = cN.Columns[1]
									gb.HomeColumn = cN.Columns[1]
									cQ += cP[i]
								else
									gb.Card.Parent = cN.Columns[2] or cN.Columns[1]
									gb.HomeColumn = gb.Card.Parent
									cR += cP[i]
								end
							end
						end
						function bj.applyLowGraphics(cN)
							aW.MISC_LowGraphics = cN == _T
							if ba then
								ba.GlobalShadows = not aW.MISC_LowGraphics
							end
							if aW.MISC_LowGraphics then
								_pc(function()
									settings().Rendering.QualityLevel = 1
								end)
								for _, cO in _ip(workspace:GetDescendants()) do
									if cO:IsA("ParticleEmitter") or cO:IsA("Trail") or cO:IsA("Beam") then
										cO.Enabled = _F
									end
								end
							end
						end
						function bj.set3DRendering(cN)
							aW.YBNo3D = not cN
							if a5 then
								_pc(a5.Set3dRenderingEnabled, a5, cN == _T)
							end
						end
					end
					do
						local function cE(cF, cG, cH)
							if not aW.RemoteTrafficSpy then
								return
							end
							local cI = cH and cH[1]
							if cI == "InputBegan" or cI == "InputEnded" then
								return
							end
							_tin(
								cy.RemoteTraffic,
								{
									t = ci(),
									kind = cF,
									remote = _tf(cG) == "Instance" and cG:GetFullName() or _ts(cG),
									action = _ts(cI),
								}
							)
							if #cy.RemoteTraffic > 120 then
								_trm(cy.RemoteTraffic, 1)
							end
						end
						function bk.getRemoteEvent(cF)
							local cG = cF or co()
							if _tf(cG) == "Instance" then
								local re = cn(cG, "RemoteEvent")
								if re and re:IsA("RemoteEvent") then
									cz.LastCharRE = re
									return re
								end
							end
							local cH = cn(workspace, "Living")
							if cH and bd then
								local cI = cn(cH, bd.Name)
								local re = cn(cI, "RemoteEvent")
								if re and re:IsA("RemoteEvent") then
									cz.LastCharRE = re
									return re
								end
							end
							if _tf(cz.LastCharRE) == "Instance" and cz.LastCharRE.Parent then
								return cz.LastCharRE
							end
							return nil
						end
						function bk.getRemoteFunction(cF)
							local cG = cF or co()
							if _tf(cG) == "Instance" then
								local rf = cn(cG, "RemoteFunction")
								if rf and rf:IsA("RemoteFunction") then
									cz.LastCharRF = rf
									return rf
								end
							end
							local cH = cn(workspace, "Living")
							if cH and bd then
								local cI = cn(cH, bd.Name)
								local rf = cn(cI, "RemoteFunction")
								if rf and rf:IsA("RemoteFunction") then
									cz.LastCharRF = rf
									return rf
								end
							end
							if _tf(cz.LastCharRF) == "Instance" and cz.LastCharRF.Parent then
								return cz.LastCharRF
							end
							return nil
						end
						function bk.fireServer(...)
							local cF = table.pack(...)
							local re = bk.getRemoteEvent()
							if not re or type(re.FireServer) ~= "function" then
								return _F
							end
							cE("FireServer", re, cF)
							local ok = a0("RemotesExt.FireServer", function()
								re:FireServer(table.unpack(cF, 1, cF.n))
							end)
							return ok
						end
						function bk.invokeServer(...)
							local cF = table.pack(...)
							local rf = bk.getRemoteFunction()
							if not rf or type(rf.InvokeServer) ~= "function" then
								return _F, nil
							end
							cE("InvokeServer", rf, cF)
							local ok, cG = a0("RemotesExt.InvokeServer", function()
								return rf:InvokeServer(table.unpack(cF, 1, cF.n))
							end)
							return ok, cG
						end
						function bk.getNewDialogueFolder()
							return cn(a4, "NewDialogue") or cn(a4, "Dialogue") or cn(a4, "Dialogues")
						end
						function bk.endDialogue(cF, cG, cH)
							cz.LastDialogueAt = ci()
							local cI =
								{ NPC = _ts(cF), Dialogue = _ts(cG or "Dialogue2"), Option = _ts(cH or "Option1") }
							local ok = bk.fireServer("EndDialogue", cI)
							if not ok then
								local cJ = bk.invokeServer("EndDialogue", cI)
								return cJ
							end
							return ok
						end
						function bk.endDialogueRF(cF, cG, cH)
							cz.LastDialogueAt = ci()
							local cI =
								{ NPC = _ts(cF), Dialogue = _ts(cG or "Dialogue2"), Option = _ts(cH or "Option1") }
							local ok = bk.invokeServer("EndDialogue", cI)
							if not ok then
								return bk.fireServer("EndDialogue", cI)
							end
							return ok
						end
						function bk.triggerPromptDialogue(cF)
							local cG = bk.getNewDialogueFolder()
							if not cG then
								return _F
							end
							local cH = cn(cG, _ts(cF))
							if not cH then
								return _F
							end
							return bk.fireServer("PromptTriggered", cH)
						end
						function bk.fireGuiButton(cF)
							if _tf(cF) ~= "Instance" then
								return _F
							end
							local cG = cF.MouseButton1Click
							if not cG then
								return _F
							end
							local cH = _F
							if type(bL) == "function" then
								local ok = _pc(bL, cG)
								if ok then
									cH = _T
								end
							end
							if type(bx) == "function" then
								local cI, cJ = _pc(bx, cG)
								if cI and type(cJ) == "table" then
									for _, cK in _ip(cJ) do
										if cK and type(cK.Fire) == "function" then
											_pc(cK.Fire, cK)
											cH = _T
										end
									end
								end
							end
							if not cH and type(cG.Fire) == "function" then
								_pc(cG.Fire, cG)
								cH = _T
							end
							return cH
						end
						function bk.clickDialogueContinueAndOption(cF)
							local pg = cv()
							local dg = cn(pg, "DialogueGui")
							local cG = cn(dg, "Frame")
							if not cG then
								return _F
							end
							local cH = cn(cG, "ClickContinue")
							if cH then
								bk.fireGuiButton(cH)
							end
							local cI = cn(cG, "Options")
							local cJ = cI and cn(cI, _ts(cF or "Option1"))
							local cK = cJ and cn(cJ, "TextButton")
							if cK then
								bk.fireGuiButton(cK)
							end
							return _T
						end
						function bk.skipJotaroDialogue()
							local cF = bk.getNewDialogueFolder()
							if cF then
								local cG = cn(cF, "Jotaro.") or cn(cF, "Jotaro") or cn(cF, "Jotaro Kujo")
								if cG then
									bk.fireServer("PromptTriggered", cG)
								end
							end
							cj("Dialogues", "Skipping Jotaro Dialogue...", 3, "Info")
							_tks(function()
								for _ = 1, 40 do
									if S.Unloaded then
										break
									end
									bk.clickDialogueContinueAndOption("Option1")
									_tkw(0.1)
								end
							end)
							return _T
						end
						function bk.fireProximityPrompt(cF)
							if _tf(cF) ~= "Instance" then
								return _F
							end
							local cG = cF:IsA("ProximityPrompt") and cF
								or cF:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not cG then
								return _F
							end
							if type(bI) == "function" then
								local ok = _pc(bI, cG)
								if ok then
									return _T
								end
							end
							_pc(function()
								if type(cG.InputHoldBegin) == "function" then
									cG:InputHoldBegin()
									_tkw(_mn(cG.HoldDuration or 0.1, 0.35))
									cG:InputHoldEnd()
								end
							end)
							return _F
						end
						function bk.fireClickDetector(cF)
							if _tf(cF) ~= "Instance" then
								return _F
							end
							local cd = cF:IsA("ClickDetector") and cF or cF:FindFirstChildWhichIsA("ClickDetector", _T)
							if not cd or type(bK) ~= "function" then
								return _F
							end
							return (_pc(bK, cd))
						end
						function bk.fireTouchInterest(cF)
							if _tf(cF) ~= "Instance" or type(bJ) ~= "function" then
								return _F
							end
							local cG = cp()
							if not cG then
								return _F
							end
							local cH = cF:IsA("BasePart") and cF or cF:FindFirstChildWhichIsA("BasePart", _T)
							if not cH then
								return _F
							end
							local ok = _pc(bJ, cG, cH, 0)
							_tkw()
							_pc(bJ, cG, cH, 1)
							return ok
						end
						function bk.isStandSummoned()
							local ch = co()
							if not ch then
								return _F
							end
							if cn(ch, "StandMorph") ~= nil then
								return _T
							end
							local cF = cn(ch, "SummonedStand")
							if cF and cF:IsA("BoolValue") then
								return cF.Value == _T
							end
							return _F
						end
						function bk.toggleStand(cF)
							local cG = bk.isStandSummoned()
							if cF ~= nil and cG == cF then
								return _T
							end
							if (ci() - cz.LastStandToggleAt) < 0.12 then
								return cG
							end
							cz.LastStandToggleAt = ci()
							local ok = bk.invokeServer("ToggleStand", "Toggle")
							_tkw(0.08)
							return ok
						end
						function bk.toggleSprinting()
							local ch = co()
							if not ch then
								return _F
							end
							if ch:GetAttribute("Sprinting") then
								return _T
							end
							return (bk.invokeServer("ToggleSprinting"))
						end
						function bk.learnSkill(cF, cG)
							return (
								bk.invokeServer(
									"LearnSkill",
									{ Skill = _ts(cF), SkillTreeType = _ts(cG or "Character") }
								)
							)
						end
						function bk.learnWorthiness()
							for _, sk in _ip({
								"Worthiness I",
								"Worthiness II",
								"Worthiness III",
								"Worthiness IV",
								"Worthiness V",
							}) do
								bk.learnSkill(sk, "Character")
							end
						end
						function bk.learnHamonBreathing()
							return bk.learnSkill("Hamon Breathing", "Spec")
						end
						function bk.learnAllStandSkills()
							local cF = bd and cn(bd, "StandSkillTree", _T)
							if not cF then
								return _F
							end
							for _, cG in _ip(cF:GetChildren()) do
								bk.learnSkill(cG.Name, "Stand")
							end
							return _T
						end
						function bk.attackM1()
							return bk.fireServer("Attack", "m1")
						end
						function bk.inputBegan(cF)
							return bk.fireServer("InputBegan", { Input = cF })
						end
						function bk.inputEnded(cF)
							return bk.fireServer("InputEnded", { Input = cF })
						end
						function bk.purchaseShopItem(cF, cG, cH)
							local cI = _ts(cF or "")
							if cI == "" then
								return _F
							end
							if cG ~= nil or cH ~= nil then
								return bk.fireServer("PurchaseShopItem", { ItemName = cI }, cG, cH)
							end
							return bk.fireServer("PurchaseShopItem", { ItemName = cI })
						end
						function bk.purchaseShopItemsBatch(cF)
							if type(cF) ~= "table" then
								return
							end
							for cG, cH in _pr(cF) do
								local cI = (type(cG) == "number" and cH) or (cH == _T and cG) or nil
								if type(cI) == "string" and #cI > 0 then
									bk.purchaseShopItem(cI)
									_tkw(0.08)
								end
							end
						end
						function bk.getActiveQuests()
							local cF = {}
							local pg = cv()
							local cG = cn(pg, "HUD")
							local cH = cn(cG, "Main")
							local cI = cn(cH, "Frames")
							local cJ = cn(cI, "Quest")
							local cK = cn(cJ, "Quests")
							if not cK then
								return cF
							end
							for _, cL in _ip(cK:GetChildren()) do
								if cL:IsA("GuiObject") and cL.Visible ~= _F then
									local cM = cn(cL, "Title", _T)
									local cN = (cM and cM:IsA("TextLabel") and cM.Text) or cL.Name
									cF[_ts(cN)] = cL
								end
							end
							return cF
						end
						function bk.requireModuleSafe(cF)
							if _tf(cF) ~= "Instance" or not cF:IsA("ModuleScript") then
								return _F, nil
							end
							if cz.RequiredModules[cF] ~= nil then
								return _T, cz.RequiredModules[cF]
							end
							local cG = 8
							if type(bN) == "function" then
								local cH, id = _pc(bN)
								if cH and type(id) == "number" then
									cG = id
								end
							end
							local cH = _F
							local cI, cJ = _F, nil
							_tks(function()
								if type(bO) == "function" then
									_pc(bO, 2)
								end
								cI, cJ = _pc(require, cF)
								if type(bO) == "function" then
									_pc(bO, cG)
								end
								cH = _T
							end)
							local t0 = ci()
							local cK = 0
							while not cH and cK < 40 and (ci() - t0) < 4 do
								cK += 1
								_tkw()
							end
							if cI and cJ ~= nil then
								cz.RequiredModules[cF] = cJ
							end
							return cI, cJ
						end
						aS.getCharRemoteEvent = bk.getRemoteEvent
						aS.getCharRemoteFunction = bk.getRemoteFunction
						aS.fireCharRE = bk.fireServer
						aS.invokeCharRF = bk.invokeServer
						aS.fireDialogue = bk.endDialogue
						aS.triggerNewDialogue = bk.triggerPromptDialogue
						aS.firePrompt = bk.fireProximityPrompt
						aS.toggleStand = bk.toggleStand
					end
					do
						local function cE(cF)
							if _tf(cF) ~= "Instance" or not cF:IsA("RemoteFunction") then
								return _F
							end
							local cG = _ts(cF.Name)
							if cG == "Returner" or cG == "KeyCheck" or cG == "Check" then
								return _T
							end
							local cH = cF.Parent
							if cH and cH == a4 and (cG:find("Return", 1, _T) or cG:find("Key", 1, _T)) then
								return _T
							end
							return _F
						end
						function bl.installNamecallHook()
							if cy.Installed.NamecallExt then
								return _T
							end
							local cF = _F
							if type(bs) == "function" and type(bB) == "function" then
								local ok, cG = _pc(function()
									return bs(
										game,
										"__namecall",
										by(function(self, ...)
											if not S.Unloaded and not bz() then
												local cH = _ts(bB())
												local cI = cH:lower()
												if aW.AntiKick and self == bd and cI == "kick" then
													cD("Blocked LocalPlayer:Kick via __namecall")
													_tks(cj, "Anti Kick", "Blocked a kick", 3, "Warn")
													return nil
												end
												if cy.KeySpoofEnabled and cH == "InvokeServer" and cE(self) then
													cD("Spoofed AC key check on " .. _ts(self))
													return "  ___XP DE KEY"
												end
												if
													aW.RemoteTrafficSpy
													and _tf(self) == "Instance"
													and (cH == "FireServer" or cH == "InvokeServer")
												then
													local cJ = { ... }
													_tin(
														cy.RemoteTraffic,
														{ t = ci(), kind = cH, remote = self:GetFullName(), action = _ts(
															cJ[1]
														) }
													)
													if #cy.RemoteTraffic > 120 then
														_trm(cy.RemoteTraffic, 1)
													end
												end
											end
											local cH = cy.Originals.Namecall
											return cH(self, ...)
										end)
									)
								end)
								if ok and type(cG) == "function" then
									cy.Originals.Namecall = cG
									cy.Installed.NamecallExt = _T
									cF = _T
									cD("Installed __namecall hook via hookmetamethod")
								end
							end
							if not cF and type(bF) == "function" and type(bG) == "function" then
								local cG, mt = _pc(bF, game)
								if cG and type(mt) == "table" and type(mt.__namecall) == "function" then
									local cH = mt.__namecall
									local cI = bB or function()
										return ""
									end
									local cJ = _pc(function()
										bG(mt, _F)
										mt.__namecall = by(function(self, ...)
											if not S.Unloaded and not bz() then
												local cK = _ts(cI())
												if aW.AntiKick and self == bd and cK:lower() == "kick" then
													_tks(cj, "Anti Kick", "Blocked a kick", 3, "Warn")
													return nil
												end
												if cy.KeySpoofEnabled and cK == "InvokeServer" and cE(self) then
													return "  ___XP DE KEY"
												end
											end
											return cH(self, ...)
										end)
										bG(mt, _T)
									end)
									if cJ then
										cy.Originals.NamecallRaw = cH
										cy.Installed.NamecallExt = _T
										cF = _T
										cD("Installed __namecall hook via getrawmetatable")
									end
								end
							end
							return cF
						end
						function bl.installKickHook()
							if cy.Installed.KickExt or not bd or type(bt) ~= "function" then
								return _F
							end
							local cF = bd.Kick
							if type(cF) ~= "function" then
								return _F
							end
							local ok, cG = _pc(function()
								return bt(
									cF,
									by(function(self, ...)
										if not S.Unloaded and aW.AntiKick and self == bd and not bz() then
											cD("Blocked LocalPlayer.Kick function call")
											_tks(cj, "Anti Kick", "Blocked a kick", 3, "Warn")
											return nil
										end
										local cH = cy.Originals.Kick
										return cH(self, ...)
									end)
								)
							end)
							if ok and type(cG) == "function" then
								cy.Originals.Kick = cG
								cy.Installed.KickExt = _T
								cD("Installed LocalPlayer.Kick hookfunction")
								return _T
							end
							return _F
						end
						function bl.installNewIndexHook()
							if cy.Installed.NewIndexExt or type(bs) ~= "function" then
								return _F
							end
							local ok, cF = _pc(function()
								return bs(
									game,
									"__newindex",
									by(function(self, cG, cH)
										if not S.Unloaded and not bz() and _tf(self) == "Instance" then
											if aW.AntiVampBurn and self.Name == "Race" and cG == "Value" and bd then
												local cI = cs()
												if cI and self.Parent == cI then
													return nil
												end
											end
											if aW.AntiTimestop and cG == "Anchored" and cH == _T then
												local ch = co()
												if ch and self:IsDescendantOf(ch) then
													return nil
												end
											end
										end
										local cI = cy.Originals.NewIndex
										return cI(self, cG, cH)
									end)
								)
							end)
							if ok and type(cF) == "function" then
								cy.Originals.NewIndex = cF
								cy.Installed.NewIndexExt = _T
								cD("Installed __newindex hook via hookmetamethod")
								return _T
							end
							return _F
						end
						function bl.disableSignalConnections(cF, cG)
							if not cF or type(bx) ~= "function" then
								return 0
							end
							local cH = 0
							local ok, cI = _pc(bx, cF)
							if ok and type(cI) == "table" then
								for _, cJ in _ip(cI) do
									if cJ and type(cJ.Disable) == "function" then
										local cK = _pc(cJ.Disable, cJ)
										if cK then
											_tin(cy.DisabledConnections, cJ)
											cH += 1
										end
									end
								end
							end
							if cH > 0 then
								cD("Disabled " .. _ts(cH) .. " connections on " .. _ts(cG))
							end
							return cH
						end
						function bl.disconnectLuaKick()
							local cF = 0
							if b9 and b9.ErrorMessageChanged then
								cF += bl.disableSignalConnections(
									b9.ErrorMessageChanged,
									"GuiService.ErrorMessageChanged"
								)
							end
							if bd and bd.Idled then
								cF += bl.disableSignalConnections(bd.Idled, "LocalPlayer.Idled")
							end
							return cF
						end
						function bl.scanAndPatchGCCooldowns(cF)
							if type(bu) ~= "function" then
								return 0
							end
							local cG = 0
							local ok, cH = _pc(bu, _T)
							if not ok or type(cH) ~= "table" then
								return 0
							end
							for _, cI in _ip(cH) do
								if type(cI) == "table" then
									local cJ = _rg(cI, "DashCooldown")
									local cK = _rg(cI, "BarrageCooldown")
									if type(cJ) == "number" and cJ > 0.05 then
										if not cy.PatchedGCTables[cI] then
											cy.PatchedGCTables[cI] = {}
										end
										if cy.PatchedGCTables[cI].DashCooldown == nil then
											cy.PatchedGCTables[cI].DashCooldown = cJ
										end
										_pc(function()
											_rs(cI, "DashCooldown", 0.05)
										end)
										cG += 1
									end
									if type(cK) == "number" and cK > 0.1 then
										if not cy.PatchedGCTables[cI] then
											cy.PatchedGCTables[cI] = {}
										end
										if cy.PatchedGCTables[cI].BarrageCooldown == nil then
											cy.PatchedGCTables[cI].BarrageCooldown = cK
										end
										_pc(function()
											_rs(cI, "BarrageCooldown", 0.1)
										end)
										cG += 1
									end
								end
							end
							if cF then
								cD("GC scan patched " .. _ts(cG) .. " cooldown entries")
							end
							return cG
						end
						function bl.restoreGCCooldowns()
							for cF, cG in _pr(cy.PatchedGCTables) do
								if type(cF) == "table" and type(cG) == "table" then
									for k, v in _pr(cG) do
										_pc(rawset, cF, k, v)
									end
								end
								cy.PatchedGCTables[cF] = nil
							end
						end
						function bl.applyInfPilotRange(cF)
							aW.COMBAT_InfPilotRange = cF == _T
							cC("InfPilotRange")
							if not aW.COMBAT_InfPilotRange then
								return
							end
							local function cG()
								local cH = cr()
								if cH then
									local cI = cn(cH, "IsPiloting")
									if cI and cI:IsA("ValueBase") then
										cI.Value = 999999
									end
								end
							end
							cG()
							if a5 then
								cB(
									"InfPilotRange",
									a5.Heartbeat:Connect(function()
										if S.Unloaded or not aW.COMBAT_InfPilotRange then
											return
										end
										cG()
									end)
								)
							end
						end
						function bl.applyAntiVampBurn(cF)
							aW.AntiVampBurn = cF == _T
							cC("AntiVampBurnExt")
							if not aW.AntiVampBurn then
								return
							end
							bl.installNewIndexHook()
							if a5 then
								cB(
									"AntiVampBurnExt",
									a5.Heartbeat:Connect(function()
										if S.Unloaded or not aW.AntiVampBurn then
											return
										end
										local ch = co()
										local cG = ch and cn(ch, "SunlightBurn", _T)
										if cG then
											_pc(cG.Destroy, cG)
										end
										local cH = cs()
										local cI = cH and cn(cH, "Race")
										if cI and cI:IsA("StringValue") and cI.Value == "Vampire" then
											_pc(function()
												cI.Value = "Human"
											end)
										end
									end)
								)
							end
						end
						function bl.stepFrame()
							if S.Unloaded then
								return
							end
							if aW.COMBAT_InfPilotRange then
								local cF = cr()
								local cG = cF and cn(cF, "IsPiloting")
								if cG and cG:IsA("ValueBase") and cG.Value ~= 999999 then
									cG.Value = 999999
								end
							end
						end
						function bl.installAllCoreHooks()
							bl.installNamecallHook()
							if aW.AntiKick then
								bl.installKickHook()
							end
							if aW.AntiVampBurn or aW.AntiTimestop then
								bl.installNewIndexHook()
							end
							if bd then
								cB(
									"HooksExt_CharAdded",
									bd.CharacterAdded:Connect(function()
										if S.Unloaded then
											return
										end
										_tkw(0.8)
										cz.LastCharRE = nil
										cz.LastCharRF = nil
										if aW.COMBAT_InfPilotRange then
											bl.applyInfPilotRange(_T)
										end
									end)
								)
							end
						end
						function bl.restoreHooksOnly()
							for i = #cy.DisabledConnections, 1, -1 do
								local c = cy.DisabledConnections[i]
								cy.DisabledConnections[i] = nil
								if c and type(c.Enable) == "function" then
									_pc(c.Enable, c)
								end
							end
							bl.restoreGCCooldowns()
							if cy.Originals.NamecallRaw and type(bF) == "function" and type(bG) == "function" then
								local cF, mt = _pc(bF, game)
								if cF and type(mt) == "table" then
									_pc(function()
										bG(mt, _F)
										mt.__namecall = cy.Originals.NamecallRaw
										bG(mt, _T)
									end)
								end
								cy.Originals.NamecallRaw = nil
							end
							if cy.Originals.Kick and type(bt) == "function" and bd then
								_pc(bt, bd.Kick, cy.Originals.Kick)
								cy.Originals.Kick = nil
							end
							cD("restoreHooksOnly completed")
						end
						function bl.restoreAll()
							bl.restoreHooksOnly()
							for k in _pr(cy.ModuleConns) do
								cC(k)
							end
							for i = #cy.CreatedTools, 1, -1 do
								local t = cy.CreatedTools[i]
								cy.CreatedTools[i] = nil
								if _tf(t) == "Instance" then
									_pc(t.Destroy, t)
								end
							end
							for i = #cy.CreatedGuis, 1, -1 do
								local g = cy.CreatedGuis[i]
								cy.CreatedGuis[i] = nil
								if _tf(g) == "Instance" then
									_pc(g.Destroy, g)
								end
							end
							cy.KeySpoofEnabled = _F
							cD("HooksExt.restoreAll completed")
						end
					end
					do
						bm.ITEM_CAPS = {
							["Mysterious Arrow"] = 25,
							["Rokakaka"] = 25,
							["Gold Coin"] = 45,
							["Diamond"] = 25,
							["Pure Rokakaka"] = 999,
							["Quinton's Glove"] = 10,
							["Steel Ball"] = 10,
							["Rib Cage of The Saint's Corpse"] = 10,
							["Zeppeli's Headband"] = 10,
							["Zeppelin's Headband"] = 10,
							["Zeppeli's Hat"] = 10,
							["Caesar's Headband"] = 10,
							["Clackers"] = 10,
							["Stone Mask"] = 10,
							["Ancient Scroll"] = 10,
							["Dio's Diary"] = 10,
							["DIO's Diary"] = 10,
							["Left Arm of The Saint's Corpse"] = 999,
							["Pelvis of The Saint's Corpse"] = 999,
							["Heart of The Saint's Corpse"] = 999,
							["Lucky Stone Mask"] = 999,
							["Lucky Arrow"] = 999,
							["Gold Umbrella"] = 999,
							["Christmas Present"] = 999,
						}
						bm.NON_SELLABLE_SET = {
							["Blue Candy"] = _T,
							["Red Candy"] = _T,
							["Green Candy"] = _T,
							["Yellow Candy"] = _T,
							["Lucky Arrow"] = _T,
							["Lucky Stone Mask"] = _T,
							["Christmas Present"] = _T,
						}
						bm.DEFAULT_SELLABLES = {
							["Gold Coin"] = _T,
							["Diamond"] = _T,
							["Quinton's Glove"] = _T,
							["Steel Ball"] = _T,
							["Stone Mask"] = _T,
							["Ancient Scroll"] = _T,
							["Zeppeli's Headband"] = _T,
							["Zeppelin's Headband"] = _T,
							["Zeppeli's Hat"] = _T,
							["Caesar's Headband"] = _T,
							["Clackers"] = _T,
							["Mysterious Arrow"] = _T,
							["Rokakaka"] = _T,
							["Pure Rokakaka"] = _T,
							["Rib Cage of The Saint's Corpse"] = _T,
							["Dio's Diary"] = _T,
							["DIO's Diary"] = _T,
						}
						bm.SHOP_COSTS = {
							["Mysterious Arrow"] = { cost = 750, shopItem = "1x Mysterious Arrow" },
							["Rokakaka"] = { cost = 2500, shopItem = "1x Rokakaka" },
							["Pure Rokakaka"] = { cost = 4000, shopItem = "1x Pure Rokakaka" },
							["Rib Cage of The Saint's Corpse"] = {
								cost = 3500,
								shopItem = "1x Rib Cage of the Saint's Corpse",
							},
							["DIO's Diary"] = { cost = 20000, shopItem = "1x DIO's Diary" },
							["Pelvis of The Saint's Corpse"] = { cost = 45000, shopItem = "1x Pelvis of The Saint's Corpse" },
							["Lucky Arrow"] = { cost = 75000, shopItem = "1x Lucky Arrow" },
						}
						local cE = {
							["Zeppelin's Headband"] = { "Zeppelin's Headband", "Zeppeli's Headband" },
							["Zeppeli's Headband"] = { "Zeppeli's Headband", "Zeppelin's Headband" },
							["DIO's Diary"] = { "DIO's Diary", "Dio's Diary" },
							["Dio's Diary"] = { "Dio's Diary", "DIO's Diary" },
							["Rib Cage of The Saint's Corpse"] = {
								"Rib Cage of The Saint's Corpse",
								"Rib Cage of the Saint's Corpse",
							},
						}
						local function cF(cG)
							local cH = _ts(cG or "")
							if cE[cH] then
								return cE[cH]
							end
							return { cH }
						end
						function bm.setItemFarmStatus(cG)
							cA.ItemFarmStatus = _ts(cG or "Idle")
							local cH = aY and aY.StatusLabel
							if cH and type(cH.SetText) == "function" then
								_pc(cH.SetText, cH, "Status: " .. cA.ItemFarmStatus)
							end
						end
						function bm.countItem(cG)
							local cH = 0
							local cI = cF(cG)
							local cJ = {}
							for _, a in _ip(cI) do
								cJ[a:lower()] = _T
							end
							local bp = cu()
							if bp then
								for _, cK in _ip(bp:GetChildren()) do
									if cK:IsA("Tool") and cJ[cK.Name:lower()] then
										cH += 1
									end
								end
							end
							local ch = co()
							if ch then
								for _, cK in _ip(ch:GetChildren()) do
									if cK:IsA("Tool") and cJ[cK.Name:lower()] then
										cH += 1
									end
								end
							end
							return cH
						end
						function bm.getItemCap(cG)
							for _, a in _ip(cF(cG)) do
								if bm.ITEM_CAPS[a] then
									return bm.ITEM_CAPS[a]
								end
							end
							return 999
						end
						function bm.isItemFull(cG)
							local cH = bm.getItemCap(cG)
							if cH >= 999 then
								return _F
							end
							return bm.countItem(cG) >= cH
						end
						function bm.unequipAllTools()
							local cG = cq()
							if cG and type(cG.UnequipTools) == "function" then
								_pc(cG.UnequipTools, cG)
							end
							local ch = co()
							local bp = cu()
							if ch and bp then
								for _, cH in _ip(ch:GetChildren()) do
									if cH:IsA("Tool") then
										_pc(function()
											cH.Parent = bp
										end)
									end
								end
							end
						end
						function bm.findBackpackTool(cG)
							local bp = cu()
							local ch = co()
							local cH = cF(cG)
							for _, cI in _ip({ ch, bp }) do
								if cI then
									for _, cJ in _ip(cI:GetChildren()) do
										if cJ:IsA("Tool") then
											local tl = cJ.Name:lower()
											for _, a in _ip(cH) do
												local al = a:lower()
												if tl == al or tl:find(al, 1, _T) then
													return cJ
												end
											end
										end
									end
								end
							end
							return nil
						end
						function bm.equipTool(cG)
							local cH = bm.findBackpackTool(cG)
							local ch = co()
							local cI = cq(ch)
							if not cH or not cI then
								return nil
							end
							if cH.Parent ~= ch then
								_pc(cI.EquipTool, cI, cH)
								_tkw(0.08)
							end
							return cH
						end
						function bm.useTool(cG)
							local cH = bm.equipTool(cG)
							if not cH then
								return _F
							end
							_pc(cH.Activate, cH)
							return _T
						end
						function bm.discoverSellableSet()
							if cA.SellablesScanned and type(cA.CachedSellables) == "table" then
								return cA.CachedSellables
							end
							local cG = {}
							for k, v in _pr(bm.DEFAULT_SELLABLES) do
								cG[k] = v
							end
							local cH = cn(a4, "Modules")
							if cH then
								for _, cI in _ip(cH:GetDescendants()) do
									if cI:IsA("ModuleScript") then
										local cJ, cK = bk.requireModuleSafe(cI)
										if cJ and type(cK) == "table" and type(cK.SellableItems) == "table" then
											for cL in _pr(cK.SellableItems) do
												if type(cL) == "string" and not bm.NON_SELLABLE_SET[cL] then
													cG[cL] = _T
												end
											end
										end
									end
								end
							end
							cA.CachedSellables = cG
							cA.SellablesScanned = _T
							return cG
						end
						function bm.collectMatchingTools(cG)
							local cH = {}
							local cI = bm.discoverSellableSet()
							local bp = cu()
							local ch = co()
							for _, cJ in _ip({ bp, ch }) do
								if cJ then
									for _, cK in _ip(cJ:GetChildren()) do
										if cK:IsA("Tool") and not bm.NON_SELLABLE_SET[cK.Name] then
											local cL = (cG == nil and cI[cK.Name])
												or (type(cG) == "table" and cG[cK.Name] == _T)
											if cL then
												_tin(cH, cK)
											end
										end
									end
								end
							end
							return cH
						end
						function bm.sellToolsBySet(cG)
							local cH = bm.collectMatchingTools(cG)
							if #cH == 0 then
								return 0
							end
							bm.unequipAllTools()
							_tkw(0.1)
							local ch = co()
							local cI = cq(ch)
							if not ch or not cI then
								return 0
							end
							local cJ = 0
							for _, cK in _ip(cH) do
								if S.Unloaded then
									break
								end
								if cK and cK.Parent then
									_pc(cI.EquipTool, cI, cK)
									_tkw(0.08)
									bk.endDialogue("Merchant", "Dialogue5", "Option1")
									cJ += 1
									_tkw(cx(0.14))
								end
							end
							return cJ
						end
						function bm.sellGoldCoins()
							local cG = bm.sellToolsBySet({ ["Gold Coin"] = _T })
							cj("Shop", "Sold " .. _ts(cG) .. " Gold Coin(s).", 3, "Info")
							return cG
						end
						function bm.sellInventory()
							local cG = bm.sellToolsBySet(nil)
							cj("Shop", "Sold " .. _ts(cG) .. " sellable item(s).", 3, "Info")
							return cG
						end
						function bm.gambleItemMachine()
							local cG = _tn(ct(bd, "Money", 0)) or 0
							if cG < 1500 or bm.countItem("Gold Coin") <= 0 then
								return _F
							end
							bk.endDialogue("Item Machine", "Dialogue2", "Option1")
							return _T
						end
						function bm.autoBuyStep()
							if not aW.MAIN_BuyItemsWhileFarming then
								return 0
							end
							if (ci() - cA.LastBuyAt) < 1.2 then
								return 0
							end
							cA.LastBuyAt = ci()
							local cG = _tn(ct(bd, "Money", 0)) or 0
							local cH = 0
							local cI = type(aW.MAIN_ItemsToFarm) == "table" and aW.MAIN_ItemsToFarm or {}
							for cJ, cK in _pr(cI) do
								if cK then
									local cL = bm.SHOP_COSTS[cJ]
									if cL and cG >= cL.cost and not bm.isItemFull(cJ) then
										bk.purchaseShopItem(cL.shopItem)
										cG -= cL.cost
										cH += 1
										_tkw(0.12)
									end
								end
							end
							return cH
						end
						function bm.autoSellStep(cG)
							local cH = type(aW.MAIN_ItemsToSellWhileFarming) == "table"
									and aW.MAIN_ItemsToSellWhileFarming
								or {}
							if next(cH) == nil then
								return 0
							end
							local cI = _ts(aW.MAIN_WhenToSell or "Full")
							if cI == "Never" then
								return 0
							end
							if (ci() - cA.LastSellAt) < 1.5 then
								return 0
							end
							local cJ = (cI == "Always")
							if not cJ then
								for cK, on in _pr(cH) do
									if on then
										local cL = bm.countItem(cK)
										local cM = bm.getItemCap(cK)
										if
											(cI == "Full" and cL >= cM)
											or (cG and cL >= cM)
											or (cI == "Half" and cL >= _mf(cM / 2))
										then
											cJ = _T
											break
										end
									end
								end
							end
							if not cJ then
								return 0
							end
							cA.LastSellAt = ci()
							return bm.sellToolsBySet(cH)
						end
						local function cG(cH)
							if _tf(cH) ~= "Instance" or not cH:IsA("ProximityPrompt") or not cH.Parent then
								return nil
							end
							local cI = (#cH.ObjectText > 0 and cH.ObjectText) or cH.Parent.Name
							return { Prompt = cH, Name = _ts(cI), Part = cH.Parent }
						end
						function bm.initItemSpawnWatcher()
							local cH = S.Framework and S.Framework.MainMaid
							if not cH then
								cH = bj.newMaid()
								if S.Framework then
									S.Framework.MainMaid = cH
								end
							end
							if cA.ItemCacheInit then
								return
							end
							local cI = cn(workspace, "Item_Spawns")
							local cJ = cn(cI, "Items")
							if not cJ then
								return
							end
							cA.ItemCacheInit = _T
							table.clear(cA.ItemCache)
							for _, cK in _ip(cJ:GetDescendants()) do
								if cK:IsA("ProximityPrompt") then
									cA.ItemCache[cK] = cG(cK)
								end
							end
							cH:Give(
								cJ.DescendantAdded:Connect(function(cK)
									if S.Unloaded then
										return
									end
									if cK:IsA("ProximityPrompt") then
										local cL = cG(cK)
										cA.ItemCache[cK] = cL
										if cL and aW.MAIN_ItemSpawnNotifier then
											local cM = not aW.MAIN_NotifyOnlySelectedItems
											if not cM and type(aW.MAIN_ItemsToFarm) == "table" then
												for cN, on in _pr(aW.MAIN_ItemsToFarm) do
													if on and cL.Name:lower():find(cN:lower(), 1, _T) then
														cM = _T
														break
													end
												end
											end
											if cM then
												cj("Item Spawned", cL.Name .. " spawned!", 4, "Info")
											end
										end
									end
								end),
								"farm.itemAdded"
							)
							cH:Give(
								cJ.DescendantRemoving:Connect(function(cK)
									cA.ItemCache[cK] = nil
								end),
								"farm.itemRemoving"
							)
						end
						function bm.collectSpawnedItems()
							bm.initItemSpawnWatcher()
							local cH = {}
							if next(cA.ItemCache) ~= nil then
								for cI, cJ in _pr(cA.ItemCache) do
									if cI.Parent and cI.Enabled and cJ.Part and cJ.Part.Parent then
										_tin(cH, cJ)
									else
										cA.ItemCache[cI] = nil
									end
								end
								if #cH > 0 then
									return cH
								end
							end
							local cI = cn(workspace, "Item_Spawns")
							local cJ = cn(cI, "Items")
							if not cJ then
								return cH
							end
							for _, cK in _ip(cJ:GetDescendants()) do
								if cK:IsA("ProximityPrompt") and cK.Enabled and cK.Parent then
									local cL = cG(cK)
									if cL then
										cA.ItemCache[cK] = cL
										_tin(cH, cL)
									end
								end
							end
							return cH
						end
						function bm.enableFarmNoclip()
							if cA.NoclipActive then
								return
							end
							cA.NoclipActive = _T
							local cH = {
								"HumanoidRootPart",
								"Head",
								"Torso",
								"UpperTorso",
								"LowerTorso",
								"LeftArm",
								"RightArm",
								"LeftLeg",
								"RightLeg",
							}
							if a5 and a5.Stepped then
								cA.NoclipConn = a5.Stepped:Connect(function()
									if S.Unloaded or not cA.NoclipActive then
										return
									end
									local ch = co()
									if ch then
										for _, cI in _ip(cH) do
											local p = cn(ch, cI)
											if p and p:IsA("BasePart") then
												p.CanCollide = _F
											end
										end
									end
								end)
							end
						end
						function bm.disableFarmNoclip()
							cA.NoclipActive = _F
							if cA.NoclipConn then
								cm(cA.NoclipConn)
								cA.NoclipConn = nil
							end
						end
						function bm.zeroRootVelocity()
							local cH = cp()
							if cH then
								cH.AssemblyLinearVelocity = _V3.zero
								cH.AssemblyAngularVelocity = _V3.zero
							end
						end
						function bm.teleportToSafeUp()
							local cH = cp()
							if not cH then
								return
							end
							local cI = _tn(workspace.FallenPartsDestroyHeight) or -500
							local cJ = cH.Position
							if cJ.Y < cI + 120 then
								cH.CFrame = _cf(cJ.X, cI + 200, cJ.Z)
							else
								cH.CFrame = cH.CFrame * _cf(0, 180, 0)
							end
							bm.zeroRootVelocity()
						end
						function bm.travelToTarget(cH)
							local cI = cp()
							if not cI or not cH then
								return _F
							end
							local cJ = bj.computePosition(cH)
							if not cJ then
								return _F
							end
							local cK = (_tf(cH) == "CFrame" and cH) or _cf(cJ)
							local cL = (cI.Position - cK.Position).Magnitude
							if aW.MAIN_ItemFarmMethod == "Instant" or cL <= 32 or not a6 then
								bm.zeroRootVelocity()
								cI.CFrame = cK
								return _T
							end
							bm.enableFarmNoclip()
							local cM = _mc(cL / 240, 0.08, 4.5)
							local tw = a6:Create(cI, _tw(cM, Enum.EasingStyle.Linear), { CFrame = cK })
							tw:Play()
							tw.Completed:Wait()
							bm.zeroRootVelocity()
							return _T
						end
						local function cH(cI)
							local cJ = type(aW.MAIN_ItemsToFarm) == "table" and aW.MAIN_ItemsToFarm or {}
							if next(cJ) == nil then
								return _T
							end
							local cK = _ts(cI):lower()
							for cL, cM in _pr(cJ) do
								if cM then
									for _, cN in _ip(cF(cL)) do
										if cK:find(cN:lower(), 1, _T) then
											return _T
										end
									end
								end
							end
							return _F
						end
						function bm.runItemFarmStep()
							if S.Unloaded or not aW.MAIN_EnableItemFarm then
								return
							end
							local cI = cp()
							if not cI then
								bm.setItemFarmStatus("Waiting for character...")
								return
							end
							bm.autoSellStep(_F)
							bm.autoBuyStep()
							local cJ = bm.collectSpawnedItems()
							local cK, cL = nil, math.huge
							for _, cM in _ip(cJ) do
								if cH(cM.Name) and not bm.isItemFull(cM.Name) then
									local cN = bj.computePosition(cM.Part)
									if cN then
										local d = (cN - cI.Position).Magnitude
										if d < cL then
											cL = d
											cK = cM
										end
									end
								end
							end
							if cK then
								cA.LastHopCheckAt = 0
								bm.setItemFarmStatus("Grabbing " .. cK.Name)
								bm.travelToTarget(cK.Part)
								_tkw(cx(aW.MAIN_IF_PickupBaseSeconds or 0.25))
								if aW.MAIN_EnableItemFarm and cK.Prompt and cK.Prompt.Parent then
									bk.fireProximityPrompt(cK.Prompt)
									_tkw(0.08)
									bm.autoSellStep(_T)
								end
								return
							end
							bm.setItemFarmStatus("Scanning item spawns...")
							if aW.MAIN_ServerHopOnEmpty then
								if cA.LastHopCheckAt == 0 then
									cA.LastHopCheckAt = ci()
								end
								local cM = _tn(aW.MAIN_IF_HopOnEmptyWaitSeconds) or 12
								if (ci() - cA.LastHopCheckAt) >= cM and aW.MAIN_EnableItemFarm then
									cA.LastHopCheckAt = ci()
									if aW.SET_AutoRestoreItemFarm ~= _F then
										bj.queueRestoreItemFarm()
									end
									bm.setItemFarmStatus("Server hopping...")
									bj.hopServer(aW.HopTo)
								end
							end
						end
						function bm.startItemFarm()
							if cA.ItemFarmRunning then
								return
							end
							aW.MAIN_EnableItemFarm = _T
							cA.ItemFarmRunning = _T
							cA.LastHopCheckAt = 0
							bm.initItemSpawnWatcher()
							bm.setItemFarmStatus("Scanning item spawns...")
							_tks(function()
								while aW.MAIN_EnableItemFarm and not S.Unloaded do
									a0("FarmExt.ItemFarm", bm.runItemFarmStep)
									_tkw(0.35)
								end
								cA.ItemFarmRunning = _F
								bm.disableFarmNoclip()
								bm.setItemFarmStatus("Idle")
							end)
						end
						function bm.stopItemFarm()
							aW.MAIN_EnableItemFarm = _F
							cA.ItemFarmRunning = _F
							cA.LastHopCheckAt = 0
							a1("MAIN_EnableItemFarm")
							bm.disableFarmNoclip()
							bm.setItemFarmStatus("Idle")
						end
					end
					do
						bm.NO_KEEPALIVE_STANDS = {
							["Beach Boy"] = _T,
							["Hermit Purple"] = _T,
							["Mr. President"] = _T,
							["Six Pistols"] = _T,
							["Sex Pistols"] = _T,
							["Anubis"] = _T,
							["None"] = _T,
						}
						bm.QUEST_DEFS = {
							["Officer Sam [Lvl. 1+]"] = {
								MinLevel = 1,
								NPC = "Officer Sam",
								Dialogue = "Dialogue2",
								Option = "Option1",
								QuestTitle = "Defeat 5 Thugs",
								EnemyName = "Thug",
								Boss = _F,
							},
							["Deputy Bertrude [Lvl. 10+]"] = {
								MinLevel = 10,
								NPC = "Deputy Bertrude",
								Dialogue = "Dialogue2",
								Option = "Option1",
								QuestTitle = "Defeat 5 Corrupt Police",
								EnemyName = "Corrupt Police",
								Boss = _F,
							},
							["Homeless Man Jill [Lvl. 15+]"] = {
								MinLevel = 15,
								NPC = "Homeless Man Jill",
								Dialogue = "Dialogue2",
								Option = "Option1",
								QuestTitle = "Defeat 5 Zombie Henchmen",
								EnemyName = "Zombie Henchman",
								Boss = _F,
							},
							["Dracula [Lvl. 20+]"] = {
								MinLevel = 20,
								NPC = "Dracula",
								Dialogue = "Dialogue2",
								Option = "Option1",
								QuestTitle = "Defeat 3 Vampires",
								EnemyName = "Vampire",
								Boss = _F,
							},
							["Dio [Lvl. 35+]"] = {
								MinLevel = 35,
								NPC = "Dio",
								Dialogue = "Dialogue2",
								Option = "Option1",
								QuestTitle = "Defeat Dio",
								EnemyName = "Dio",
								Boss = _T,
							},
							["Jotaro Kujo"] = {
								MinLevel = 35,
								NPC = "Jotaro Kujo",
								Dialogue = "Dialogue2",
								Option = "Option1",
								QuestTitle = "Defeat Jotaro Kujo",
								EnemyName = "Jotaro Kujo",
								Boss = _T,
							},
							["Heaven Ascension Dio"] = {
								MinLevel = 40,
								NPC = "Heaven Ascension DEO Quest",
								Dialogue = "Dialogue5",
								Option = "Option1",
								QuestTitle = "Defeat Heaven Ascension Dio",
								EnemyName = "Heaven Ascension Dio",
								Boss = _T,
							},
						}
						bm.STORYLINE_STEPS = {
							{ Npc = "#1", Dialogue = "Dialogue2" },
							{ Npc = "#1", Dialogue = "Dialogue6" },
							{ Npc = "#1", Dialogue = "Dialogue6" },
							{ Npc = "#2", Dialogue = "Dialogue3" },
							{ Npc = "#3", Dialogue = "Dialogue3" },
							{ Npc = "#3", Dialogue = "Dialogue3" },
							{ Npc = "#3", Dialogue = "Dialogue6" },
							{ Npc = "#4", Dialogue = "Dialogue3" },
							{ Npc = "#5", Dialogue = "Dialogue5" },
							{ Npc = "#6", Dialogue = "Dialogue5" },
							{ Npc = "#7", Dialogue = "Dialogue5" },
							{ Npc = "#8", Dialogue = "Dialogue3" },
							{ Npc = "#9", Dialogue = "Dialogue6" },
							{ Npc = "#10", Dialogue = "Dialogue3" },
							{ Npc = "#11", Dialogue = "Dialogue5" },
							{ Npc = "#11", Dialogue = "Dialogue5" },
							{ Npc = "#12", Dialogue = "Dialogue5" },
							{ Npc = "#14", Dialogue = "Dialogue4" },
						}
						function bm.skipAllStorylines()
							cj("Storylines", "Firing Storyline #1-#14 dialogues...", 3, "Info")
							_tks(function()
								for _, cE in _ip(bm.STORYLINE_STEPS) do
									if S.Unloaded then
										break
									end
									bk.endDialogue("Storyline " .. cE.Npc, cE.Dialogue, "Option1")
									_tkw(0.22)
								end
								cj("Storylines", "Storyline dialogues completed.", 3, "Info")
							end)
						end
						function bm.isHandheldMethod()
							local cE = aW.LF_FarmingMethod
							if type(cE) == "table" then
								cE = cE[1]
							end
							cE = _ts(cE or "Auto (Detect)")
							if cE == "Handheld/Fist" then
								return _T
							end
							if cE == "Auto" or cE == "Auto (Detect)" then
								local cF = _ts(ct(bd, "Stand", "None"))
								return bm.NO_KEEPALIVE_STANDS[cF] == _T
							end
							return _F
						end
						function bm.ensureCombatReady()
							local ch = co()
							if not ch then
								return _F
							end
							local cE = _ts(ct(bd, "Stand", "None"))
							if bm.isHandheldMethod() then
								if bm.NO_KEEPALIVE_STANDS[cE] and cE ~= "None" then
									local cF = ch:FindFirstChildWhichIsA("Tool")
									if not cF then
										local bp = cu()
										local cG = bp and bp:FindFirstChildWhichIsA("Tool")
										local cH = cq(ch)
										if cG and cH then
											_pc(cH.EquipTool, cH, cG)
										end
									end
								end
								return _T
							end
							if cE == "None" then
								return _T
							end
							if not bk.isStandSummoned() then
								bk.toggleStand(_T)
							end
							return _T
						end
						function bm.computeCombatCFrame(cE)
							local cF = _tn(aW.LF_FarmDistance) or 8
							local cG = _ts(aW.LF_FarmPosition or "Below")
							local cH = _tn(aW.LF_OffsetX) or 0
							local cI = _tn(aW.LF_OffsetY) or 0
							local cJ = _tn(aW.LF_OffsetZ) or 0
							local cK = _cf(cH, -cF + cI, cJ)
							if cG == "Above" then
								cK = _cf(cH, cF + cI, cJ)
							elseif cG == "Behind" then
								cK = _cf(cH, cI, cF + cJ)
							elseif cG == "In Front" then
								cK = _cf(cH, cI, -cF + cJ)
							end
							local cL = (cE.CFrame * cK).Position
							return _CF.lookAt(cL, cE.Position)
						end
						function bm.isModelAlive(cE)
							if _tf(cE) ~= "Instance" or not cE.Parent then
								return _F
							end
							local cF = cn(cE, "Health")
							if cF and cF:IsA("ValueBase") and _tn(cF.Value) then
								return _tn(cF.Value) > 0
							end
							local cG = cq(cE)
							if cG then
								return cG.Health > 0
							end
							return _F
						end
						function bm.collectLivingEnemies(cE)
							local cF = {}
							local cG = cn(workspace, "Living")
							if not cG then
								return cF
							end
							local cH = type(cE) == "string" and #cE > 0 and cE:lower() or nil
							for _, cI in _ip(cG:GetChildren()) do
								if cI:IsA("Model") and (not a3 or not a3:GetPlayerFromCharacter(cI)) then
									local cJ = cn(cI, "HumanoidRootPart")
									if cJ and bm.isModelAlive(cI) then
										if not cH or cI.Name:lower():find(cH, 1, _T) then
											_tin(cF, cI)
										end
									end
								end
							end
							return cF
						end
						function bm.findAliveMob(cE)
							local cF = bm.collectLivingEnemies(cE)
							if #cF == 0 then
								return nil
							end
							local cG = cp()
							if not cG then
								return cF[1]
							end
							local cH, cI = cF[1], math.huge
							for _, cJ in _ip(cF) do
								local cK = cn(cJ, "HumanoidRootPart")
								if cK then
									local d = (cK.Position - cG.Position).Magnitude
									if d < cI then
										cI = d
										cH = cJ
									end
								end
							end
							return cH
						end
						function bm.getLivingMobKinds()
							local cE = {}
							local cF = {}
							for _, cG in _ip(bm.collectLivingEnemies(nil)) do
								if not cE[cG.Name] then
									cE[cG.Name] = _T
									_tin(cF, cG.Name)
								end
							end
							table.sort(cF)
							return cF
						end
						function bm.resolveSelectedQuest()
							local cE = _ts(aW.LF_QuestSelect or "Auto (Best for Level)")
							if cE == "Auto (Best for Level)" then
								local cF = _tn(ct(bd, "Level", 1)) or 1
								if cF >= 35 then
									cE = "Dio [Lvl. 35+]"
								elseif cF >= 20 then
									cE = "Dracula [Lvl. 20+]"
								elseif cF >= 15 then
									cE = "Homeless Man Jill [Lvl. 15+]"
								elseif cF >= 10 then
									cE = "Deputy Bertrude [Lvl. 10+]"
								else
									cE = "Officer Sam [Lvl. 1+]"
								end
							end
							local cF = bm.QUEST_DEFS[cE]
							if cF then
								return cF
							end
							local cG = cE:gsub("%s*%[.-%]", "")
							return {
								MinLevel = 1,
								NPC = cG,
								Dialogue = "Dialogue2",
								Option = "Option1",
								QuestTitle = cG,
								EnemyName = cG,
								Boss = _F,
							}
						end
						function bm.ensureQuestAccepted(cE)
							if not cE or not cE.NPC then
								return _F
							end
							local cF = bk.getActiveQuests()
							for cG in _pr(cF) do
								if
									cG:lower():find(cE.EnemyName:lower(), 1, _T)
									or cG:lower():find(cE.QuestTitle:lower(), 1, _T)
								then
									cA.CurrentQuest = cG
									return _T
								end
							end
							bk.endDialogue(cE.NPC, cE.Dialogue or "Dialogue2", cE.Option or "Option1")
							return _T
						end
						function bm.fightTargetModel(cE)
							local cF = cp()
							local cG = cn(cE, "HumanoidRootPart")
							if not cF or not cG or not bm.isModelAlive(cE) then
								return _F
							end
							cA.CurrentEnemy = cE
							bm.enableFarmNoclip()
							bm.zeroRootVelocity()
							bm.ensureCombatReady()
							cF.CFrame = bm.computeCombatCFrame(cG)
							bk.attackM1()
							return _T
						end
						function bm.getOtherPlayerNames(cE)
							local cF = cE and { "All" } or {}
							if not a3 then
								return cF
							end
							local cG = {}
							for _, cH in _ip(a3:GetPlayers()) do
								if cH ~= bd then
									_tin(cG, cH.Name)
								end
							end
							table.sort(cG)
							for _, n in _ip(cG) do
								_tin(cF, n)
							end
							return cF
						end
						function bm.shouldSkipPlayer(cE)
							if not cE or cE == bd then
								return _T
							end
							if aW.PF_IgnoreFriends and bd then
								local ok, cF = _pc(cE.IsFriendsWith, cE, bd.UserId)
								if ok and cF then
									return _T
								end
							end
							return _F
						end
						function bm.refreshFarmPlayerDropdown()
							local cE = bm.getOtherPlayerNames(_T)
							local cF = aT and aT.Options and aT.Options.PF_PlayerSelect
							if cF and type(cF.SetValues) == "function" then
								_pc(cF.SetValues, cF, cE)
							end
							cj("Player Farm", "Refreshed: " .. _ts(_mx(0, #cE - 1)) .. " player(s) found", 3, "Info")
							return cE
						end
						local function cE()
							local cF = _ts(ct(bd, "Spec", ""))
							if cF:lower():find("hamon", 1, _T) then
								return _T
							end
							local ch = co()
							if ch and cn(ch, "Hamon") then
								return _T
							end
							local cG = bd and cn(bd, "SpecSkillTree")
							if cG and cn(cG, "Hamon Breathing") then
								return _T
							end
							return _F
						end
						local function cF()
							local ch = co()
							local cG = ch and cn(ch, "Hamon")
							if cG and cG:IsA("ValueBase") then
								return _tn(cG.Value) or 100
							end
							return 100
						end
						local function cG()
							if cA.HamonLoopActive then
								return
							end
							cA.HamonLoopActive = _T
							_tks(function()
								while next(cA.HamonConsumers) ~= nil and not S.Unloaded do
									a0("FarmExt.HamonCharge", function()
										if cE() then
											local cH = cF()
											local cI = _tn(cA.HamonStart) or _tn(aW.FARM_HamonChargeStart) or 20
											local cJ = _tn(cA.HamonEnd) or _tn(aW.FARM_HamonChargeEnd) or 90
											if cH <= cI and not cA.HamonCharging then
												cA.HamonCharging = _T
												bk.inputBegan(Enum.KeyCode.G)
												local t0 = ci()
												while
													next(cA.HamonConsumers) ~= nil
													and not S.Unloaded
													and cF() < cJ
													and (ci() - t0) < 4
												do
													_tkw(0.08)
												end
												bk.inputEnded(Enum.KeyCode.G)
												cA.HamonCharging = _F
											end
										end
									end)
									_tkw(0.12)
								end
								if cA.HamonCharging then
									bk.inputEnded(Enum.KeyCode.G)
									cA.HamonCharging = _F
								end
								cA.HamonLoopActive = _F
							end)
						end
						function bm.setHamonConsumer(cH, cI)
							local cJ = _ts(cH or "manual")
							if cI then
								cA.HamonConsumers[cJ] = _T
								cG()
							else
								cA.HamonConsumers[cJ] = nil
							end
						end
						function bm.setHamonRange(cH, cI)
							if cH ~= nil then
								cA.HamonStart = _mc(_tn(cH) or 20, 0, 99)
								aW.FARM_HamonChargeStart = cA.HamonStart
							end
							if cI ~= nil then
								cA.HamonEnd = _mc(_tn(cI) or 90, 1, 100)
								aW.FARM_HamonChargeEnd = cA.HamonEnd
							end
							if cA.HamonEnd <= cA.HamonStart then
								cA.HamonEnd = _mn(100, cA.HamonStart + 1)
							end
						end
						if type(bq) == "table" then
							_rs(bq, "__zeroHamonCharge", {
								set = bm.setHamonConsumer,
								setRange = bm.setHamonRange,
								getStart = function()
									return cA.HamonStart
								end,
								getEnd = function()
									return cA.HamonEnd
								end,
							})
						end
						function bm.startQuestFarm()
							if cA.NoQuestKillEnabled or aW.NQ_Toggle then
								aW.LF_Toggle = _F
								cj(
									"NPC Farm",
									"Turn off NPC Killer (No Quest) first. Only one combat farm can run at a time.",
									3,
									"Warn"
								)
								return _F
							end
							if cA.PlayerFarmActive or aW.PF_Toggle then
								aW.LF_Toggle = _F
								cj("NPC Farm", "Turn off Player Farm first.", 3, "Warn")
								return _F
							end
							if cA.QuestFarmActive then
								return _T
							end
							local cH = cp()
							if cH then
								cA.OriginalCFrame = cH.CFrame
							end
							aW.LF_Toggle = _T
							cA.QuestFarmActive = _T
							bm.setHamonConsumer("quest_farm", aW.FARM_AutoHamonCharge == _T)
							_tks(function()
								local cI = 0
								while aW.LF_Toggle and not S.Unloaded do
									a0("FarmExt.QuestFarm", function()
										local cJ = bm.resolveSelectedQuest()
										if (ci() - cI) >= 1.0 then
											cI = ci()
											bm.ensureQuestAccepted(cJ)
										end
										local cK = bm.findAliveMob(cJ.EnemyName)
										if cK then
											bm.fightTargetModel(cK)
										end
									end)
									_tkw(_mx(0.08, _tn(aW.LF_KillDelay) or 0.1))
								end
								cA.QuestFarmActive = _F
								cA.CurrentEnemy = nil
								bm.setHamonConsumer("quest_farm", _F)
								bm.disableFarmNoclip()
								local r = cp()
								if r and cA.OriginalCFrame then
									_pc(function()
										r.CFrame = cA.OriginalCFrame
									end)
									cA.OriginalCFrame = nil
								end
							end)
							return _T
						end
						function bm.stopQuestFarm()
							aW.LF_Toggle = _F
							cA.QuestFarmActive = _F
							cA.CurrentEnemy = nil
							a1("LF_Toggle")
							bm.setHamonConsumer("quest_farm", _F)
							bm.disableFarmNoclip()
						end
						function bm.startNoQuestFarm()
							if cA.QuestFarmActive or aW.LF_Toggle then
								aW.NQ_Toggle = _F
								cj("NPC Killer", "Turn off NPC Farm (Quest) first.", 3, "Warn")
								return _F
							end
							if cA.PlayerFarmActive or aW.PF_Toggle then
								aW.NQ_Toggle = _F
								cj("NPC Killer", "Turn off Player Farm first.", 3, "Warn")
								return _F
							end
							if cA.NoQuestKillEnabled then
								return _T
							end
							local cH = cp()
							if cH then
								cA.OriginalCFrame = cH.CFrame
							end
							aW.NQ_Toggle = _T
							cA.NoQuestKillEnabled = _T
							_tks(function()
								while aW.NQ_Toggle and not S.Unloaded do
									a0("FarmExt.NoQuestFarm", function()
										local cI = _ts(aW.NQ_TargetMob or "Nearest")
										local cJ = (cI ~= "" and cI ~= "Nearest" and cI ~= "All") and cI or nil
										local cK = bm.findAliveMob(cJ)
										if cK then
											bm.fightTargetModel(cK)
										end
									end)
									_tkw(_mx(0.08, _tn(aW.LF_KillDelay) or 0.1))
								end
								cA.NoQuestKillEnabled = _F
								cA.CurrentEnemy = nil
								bm.disableFarmNoclip()
								local r = cp()
								if r and cA.OriginalCFrame then
									_pc(function()
										r.CFrame = cA.OriginalCFrame
									end)
									cA.OriginalCFrame = nil
								end
							end)
							return _T
						end
						function bm.stopNoQuestFarm()
							aW.NQ_Toggle = _F
							cA.NoQuestKillEnabled = _F
							cA.CurrentEnemy = nil
							a1("NQ_Toggle")
							bm.disableFarmNoclip()
						end
						function bm.startPlayerFarm()
							if cA.QuestFarmActive or aW.LF_Toggle or cA.NoQuestKillEnabled or aW.NQ_Toggle then
								aW.PF_Toggle = _F
								cj("Player Farm", "Turn off NPC Farm / NPC Killer first.", 3, "Warn")
								return _F
							end
							if cA.PlayerFarmActive then
								return _T
							end
							aW.PF_Toggle = _T
							cA.PlayerFarmActive = _T
							if type(bq) == "table" then
								_rs(bq, "__zeroPlayerFarmActive", _T)
							end
							_tks(function()
								while aW.PF_Toggle and not S.Unloaded do
									a0("FarmExt.PlayerFarm", function()
										if not a3 then
											return
										end
										local cH = _ts(aW.PF_PlayerSelect or "All")
										for _, cI in _ip(a3:GetPlayers()) do
											if not bm.shouldSkipPlayer(cI) then
												if cH == "All" or cH == "" or cI.Name == cH then
													local ch = cI.Character
													if ch and bm.isModelAlive(ch) then
														bm.fightTargetModel(ch)
														return
													end
												end
											end
										end
									end)
									_tkw(_mx(0.08, _tn(aW.LF_KillDelay) or 0.1))
								end
								cA.PlayerFarmActive = _F
								cA.CurrentEnemy = nil
								if type(bq) == "table" then
									_rs(bq, "__zeroPlayerFarmActive", _F)
								end
								bm.disableFarmNoclip()
							end)
							return _T
						end
						function bm.stopPlayerFarm()
							aW.PF_Toggle = _F
							cA.PlayerFarmActive = _F
							cA.CurrentEnemy = nil
							if type(bq) == "table" then
								_rs(bq, "__zeroPlayerFarmActive", _F)
							end
							a1("PF_Toggle")
							bm.disableFarmNoclip()
						end
						function bm.stepFrame()
							if S.Unloaded then
								return
							end
							if
								cA.QuestFarmActive
								or cA.NoQuestKillEnabled
								or cA.PlayerFarmActive
								or cA.ItemFarmRunning
							then
								bm.zeroRootVelocity()
							end
						end
						function bm.stopAll()
							bm.stopItemFarm()
							bm.stopQuestFarm()
							bm.stopNoQuestFarm()
							bm.stopPlayerFarm()
							table.clear(cA.HamonConsumers)
							if cA.HamonCharging then
								bk.inputEnded(Enum.KeyCode.G)
								cA.HamonCharging = _F
							end
							bm.disableFarmNoclip()
						end
						aS.countBackpackItem = bm.countItem
						aS.useToolByName = bm.useTool
						aS.teleportTo = bm.travelToTarget
						aS.collectSpawnedItems = bm.collectSpawnedItems
						aS.runItemFarmStep = bm.runItemFarmStep
						aS.fightTargetModel = bm.fightTargetModel
						aS.serverHop = bj.hopServer
						aS.setFarmStatus = bm.setItemFarmStatus
					end
					do
						cl("MAIN_EnableItemFarm", function(cE)
							if cE then
								bm.startItemFarm()
							else
								bm.stopItemFarm()
							end
						end)
						cl("MAIN_ItemSpawnNotifier", function(cE)
							aW.MAIN_ItemSpawnNotifier = cE == _T
							if cE then
								bm.initItemSpawnWatcher()
							end
						end)
						cl("LF_Toggle", function(cE)
							if cE then
								bm.startQuestFarm()
							else
								bm.stopQuestFarm()
							end
						end)
						cl("NQ_Toggle", function(cE)
							if cE then
								bm.startNoQuestFarm()
							else
								bm.stopNoQuestFarm()
							end
						end)
						cl("PF_Toggle", function(cE)
							if cE then
								bm.startPlayerFarm()
							else
								bm.stopPlayerFarm()
							end
						end)
						cl("FARM_AutoHamonCharge", function(cE)
							aW.FARM_AutoHamonCharge = cE == _T
							bm.setHamonConsumer("manual", aW.FARM_AutoHamonCharge)
						end)
						cl("FARM_HamonChargeStart", function(v)
							bm.setHamonRange(v, nil)
						end)
						cl("AntiKick", function(cE)
							aW.AntiKick = cE == _T
							if aW.AntiKick then
								bl.installNamecallHook()
								bl.installKickHook()
							end
						end)
						cl("AntiVampBurn", function(cE)
							bl.applyAntiVampBurn(cE == _T)
						end)
						cl("COMBAT_InfPilotRange", function(cE)
							bl.applyInfPilotRange(cE == _T)
						end)
						cl("MISC_LowGraphics", function(cE)
							bj.applyLowGraphics(cE == _T)
						end)
						local cE = aV.FarmItemSub
						if cE and type(cE.AddGroupbox) == "function" then
							local cF = ck("MAIN_NotifyOnlySelectedItems")
								or ck("MAIN_BuyItemsWhileFarming")
								or ck("MAIN_ItemsToSellWhileFarming")
								or ck("MAIN_WhenToSell")
							if cF then
								local cG = cE:AddGroupbox("Auto Sell, Buy & Arcade", "shopping-bag")
								if ck("MAIN_NotifyOnlySelectedItems") then
									cG:AddToggle("MAIN_NotifyOnlySelectedItems", {
										Text = "Alert Selected Only",
										Description = "Only notify for items selected in Items To Farm",
										Default = aW.MAIN_NotifyOnlySelectedItems == _T,
										Callback = function(v)
											aW.MAIN_NotifyOnlySelectedItems = v == _T
										end,
									})
								end
								if ck("MAIN_BuyItemsWhileFarming") then
									cG:AddToggle("MAIN_BuyItemsWhileFarming", {
										Text = "Auto Buy While Farming",
										Description = "Buys selected shoppable items when you have enough cash",
										Default = aW.MAIN_BuyItemsWhileFarming == _T,
										Callback = function(v)
											aW.MAIN_BuyItemsWhileFarming = v == _T
										end,
									})
								end
								if ck("MAIN_ItemsToSellWhileFarming") then
									cG:AddDropdown("MAIN_ItemsToSellWhileFarming", {
										Text = "Items To Auto-Sell",
										Values = be,
										Multi = _T,
										Default = aW.MAIN_ItemsToSellWhileFarming
											or { ["Gold Coin"] = _T, ["Diamond"] = _T },
										Callback = function(v)
											aW.MAIN_ItemsToSellWhileFarming = type(v) == "table" and v or {}
										end,
									})
								end
								if ck("MAIN_WhenToSell") then
									cG:AddDropdown("MAIN_WhenToSell", {
										Text = "When To Sell",
										Values = { "Full", "Half", "Always", "Never" },
										Default = _ts(aW.MAIN_WhenToSell or "Full"),
										Callback = function(v)
											aW.MAIN_WhenToSell = _ts(v or "Full")
										end,
									})
								end
								cG:AddButton({
									Text = "Sell Full Inventory",
									Description = "Sells every sellable item (preserves candies & lucky items)",
									Callback = function()
										_tks(bm.sellInventory)
									end,
								})
								cG:AddButton({
									Text = "Gamble Item Machine ($1.5k + Coin)",
									Description = "Spins the Arcade Item Machine once",
									Callback = function()
										if not bm.gambleItemMachine() then
											cj("Arcade", "Need a Gold Coin and $1,500!", 3, "Warn")
										end
									end,
								})
							end
						end
						local cF = aV.FarmNpcSub
						if cF and type(cF.AddGroupbox) == "function" then
							local cG = ck("LF_KillDelay")
								or ck("FARM_HamonChargeEnd")
								or ck("NQ_TargetMob")
								or ck("PF_IgnoreFriends")
							if cG then
								local cH = cF:AddGroupbox("Farm Tuning & Storyline", "sliders")
								if ck("LF_KillDelay") then
									cH:AddSlider("LF_KillDelay", {
										Text = "Attack Loop Delay",
										Default = _tn(aW.LF_KillDelay) or 0.1,
										Min = 0.05,
										Max = 1.0,
										Decimals = 2,
										Suffix = "s",
										Callback = function(v)
											aW.LF_KillDelay = _tn(v) or 0.1
										end,
									})
								end
								if ck("NQ_TargetMob") then
									local cI = {
										"Nearest",
										"Thug",
										"Alpha Thug",
										"Corrupt Police",
										"Zombie Henchman",
										"Vampire",
										"Dio",
										"Jotaro Kujo",
										"Heaven Ascension Dio",
										"The Idol",
									}
									cH:AddDropdown("NQ_TargetMob", {
										Text = "No-Quest Mob Target",
										Values = cI,
										Default = "Nearest",
										Callback = function(v)
											aW.NQ_TargetMob = _ts(v or "Nearest")
											if aW.NQ_TargetMob == "The Idol" then
												cj(
													"NPC Farm",
													"High damage M1 stands are recommended for The Idol farm.",
													5,
													"Info"
												)
											end
										end,
									})
								end
								if ck("FARM_HamonChargeEnd") then
									cH:AddSlider("FARM_HamonChargeEnd", {
										Text = "Hamon Charge Stop (%)",
										Default = _tn(aW.FARM_HamonChargeEnd) or 90,
										Min = 20,
										Max = 100,
										Decimals = 0,
										Suffix = "%",
										Callback = function(v)
											bm.setHamonRange(nil, v)
										end,
									})
								end
								if ck("PF_IgnoreFriends") then
									cH:AddToggle("PF_IgnoreFriends", {
										Text = "Player Farm: Ignore Friends",
										Default = _F,
										Callback = function(v)
											aW.PF_IgnoreFriends = v == _T
										end,
									})
								end
								cH:AddButton({
									Text = "Refresh Farm Player List",
									Description = "Updates Target Player list for Player Farm",
									Callback = function()
										bm.refreshFarmPlayerDropdown()
									end,
								})
								cH:AddButton({
									Text = "Run Storyline Dialogues (#1-#14)",
									Description = "Fires the full 18-step Storyline quest dialogue sequence",
									Callback = function()
										bm.skipAllStorylines()
									end,
								})
								cH:AddButton({
									Text = "Skip Jotaro Corpse Dialogue",
									Description = "Triggers Jotaro prompt and skips DialogueGui options",
									Callback = function()
										bk.skipJotaroDialogue()
									end,
								})
							end
						end
						local cG = aV.ServerTab
						if cG and type(cG.AddGroupbox) == "function" then
							local cH = ck("PingCompensation") or ck("RemoteTrafficSpy") or ck("SET_AutoRestoreItemFarm")
							if cH then
								local cI = cG:AddGroupbox("Hooks, Ping & Rejoin", "shield-alert")
								if ck("PingCompensation") then
									cI:AddToggle("PingCompensation", {
										Text = "Ping Compensation",
										Description = "Scales item pickup and dialogue waits by live ping",
										Default = _F,
										Callback = function(v)
											aW.PingCompensation = v == _T
										end,
									})
								end
								if ck("RemoteTrafficSpy") then
									cI:AddToggle("RemoteTrafficSpy", {
										Text = "Remote Traffic Spy",
										Description = "Records non-input RemoteEvent/RemoteFunction calls",
										Default = _F,
										Callback = function(v)
											aW.RemoteTrafficSpy = v == _T
										end,
									})
								end
								if ck("SET_AutoRestoreItemFarm") then
									cI:AddToggle("SET_AutoRestoreItemFarm", {
										Text = "Restore Item Farm After Hop",
										Description = "Resumes Item Farm automatically after server hopping",
										Default = _T,
										Callback = function(v)
											aW.SET_AutoRestoreItemFarm = v == _T
										end,
									})
								end
								cI:AddButton({
									Text = "Rejoin Same Spot",
									Description = "Saves your current CFrame and rejoins this server",
									Callback = function()
										bj.saveRejoinSpot()
										bj.teleportToServer(game.PlaceId, game.JobId)
									end,
								})
								cI:AddButton({
									Text = "Disconnect Lua Kick Signals",
									Description = "Disables ErrorMessageChanged connections via getconnections",
									Callback = function()
										local cJ = bl.disconnectLuaKick()
										cj("Hooks", "Disabled " .. _ts(cJ) .. " signal connection(s)", 3, "Info")
									end,
								})
								cI:AddButton({
									Text = "Hook & Remote Diagnostics",
									Description = "Displays active hook state, ping, and executor info",
									Callback = function()
										local cJ = _sf(
											"Exec=%s | Namecall=%s | NewIndex=%s | Ping=%dms | Traffic=%d",
											bj.getExecutorLabel(),
											_ts(cy.Installed.NamecallExt == _T),
											_ts(cy.Installed.NewIndexExt == _T),
											_mf(cw()),
											#cy.RemoteTraffic
										)
										cj("Diagnostics", cJ, 5, "Info")
									end,
								})
							end
						end
					end
					bl.installAllCoreHooks()
					bj.startChatAndBanWatch()
					bj.tryRestoreRejoinSpot()
					bm.initItemSpawnWatcher()
					if type(bq) == "table" and _rg(bq, "_zeroRestoreItemFarm") then
						_rs(bq, "_zeroRestoreItemFarm", nil)
						_tkd(2.5, function()
							if not S.Unloaded and not cA.ItemFarmRunning then
								bm.startItemFarm()
								cj("Item Farm", "Auto-restored after server hop!", 4, "Info")
							end
						end)
					end
					if type(S.StepHooks) == "table" then
						_tin(S.StepHooks, { name = "Mod01_Framework_Sched", fn = bj.Sched.step })
						_tin(S.StepHooks, { name = "Mod01_HooksExt_Step", fn = bl.stepFrame })
						_tin(S.StepHooks, { name = "Mod01_FarmExt_Step", fn = bm.stepFrame })
					end
					if type(S.RenderHooks) == "table" then
						_tin(S.RenderHooks, {
							name = "Mod01_FarmStatus_Render",
							fn = function()
								if
									cA.ItemFarmRunning
									and aY
									and aY.StatusLabel
									and type(aY.StatusLabel.SetText) == "function"
								then
									local cE = "Status: " .. _ts(cA.ItemFarmStatus)
									if cA.LastRenderedStatus ~= cE then
										cA.LastRenderedStatus = cE
										_pc(aY.StatusLabel.SetText, aY.StatusLabel, cE)
									end
								end
							end,
						})
					end
					if type(S.UnloadHooks) == "table" then
						_tin(S.UnloadHooks, function()
							bm.stopAll()
							bl.restoreAll()
							bj.Sched.stopAll()
							if S.Framework and S.Framework.MainMaid then
								S.Framework.MainMaid:Clean()
							end
						end)
					end
				end
			end)()
			if type(aR) == "function" then
				aR(aQ)
			end
		end
		do
			local aR = (function()
				return function(aS)
					local aT = aS.Library
					local aU = aS.Tabs or {}
					local S = aS.S
					local aV = aS.State
					local aW = aS.Connections
					local aX = aS.SavedOriginals
					local aY = aS.safeCall
					local aZ = aS.getFlag
					local a0 = aS.Players or game:GetService("Players")
					local a1 = aS.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local a2 = aS.RunService or game:GetService("RunService")
					local a3 = aS.TweenService or game:GetService("TweenService")
					local a4 = aS.UserInputService or game:GetService("UserInputService")
					local a5 = aS.TeleportService or game:GetService("TeleportService")
					local a6 = aS.HttpService or game:GetService("HttpService")
					local a7 = aS.Lighting or game:GetService("Lighting")
					local a8 = aS.VirtualUser or game:GetService("VirtualUser")
					local a9 = aS.LocalPlayer or a0.LocalPlayer
					local a_ = aU.StandsRollSub or aS.StandsRollSub
					local ba = aU.StandsPitySub or aS.StandsPitySub
					local bc = aU.NpcShopTab or aS.NpcShopTab
					local bd = aU.CombatTab or aS.CombatTab
					aS.StandsCombatExt = aS.StandsCombatExt or {}
					local be = aS.StandsCombatExt
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					local bf = {
						MAIN_DisplayPityHUD = _F,
						MAIN_HopModePity = "Smallest",
						MAIN_RibUseArrowsToo = _F,
						SET_StandToggleRetryCap = 70,
						SET_PityRollRetryCap = 680,
						SET_PityBuyBuffer = 3,
						AS_AutoPrestigeOverlay = _F,
						AS_AutoWRFarm = _F,
						AS_AutoWRRefillRokas = _F,
						AS_AutoWRRokaAmount = 5,
						AS_WRDiscCap = 5,
						SET_WebhookEnabled = _F,
						SET_WebhookURL = "",
						SET_WebhookPingUserId = "",
						NPC_Style = "Boxing",
						COMBAT_AutoParryTiming = 60,
						COMBAT_AutoParryProjectileBonus = 12,
						COMBAT_CamLock_TargetPart = "HumanoidRootPart",
						COMBAT_CamLock_FOV = 220,
						COMBAT_CamLock_Smoothing = 0.25,
						COMBAT_CamLock_MaxDistance = 250,
						COMBAT_CamLock_Predict = _T,
						COMBAT_CamLock_IgnoreFriends = _F,
						COMBAT_CamLock_ShowFOV = _F,
						COMBAT_CamLock_HoldButton = _F,
						COMBAT_InfPilotRange = _F,
						COMBAT_PilotSpeedChanger = _F,
						SA_ViewStand = _F,
						COMBAT_SF_PlayerSelect = "All",
						COMBAT_SF_KillEnabled = _F,
						TROLL_Kidnap_PlayerSelect = "All",
						TROLL_Kidnap_Manual = "",
						ANTI_ChariotRequiem = _F,
						COMBAT_SBR_HorseBoost = _F,
						COMBAT_SBR_HorseSpeed = 65,
					}
					for k, v in _pr(bf) do
						if aV[k] == nil then
							aV[k] = v
						end
					end
					local function bh(bi)
						local v = _rg(_G, bi)
						if v ~= nil then
							return v
						end
						local bj = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
						if type(bj) == "function" then
							local ok, bk = _pc(bj)
							if ok and type(bk) == "table" then
								return _rg(bk, bi)
							end
						end
						return nil
					end
					local function bi()
						local bj = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
						if type(bj) == "function" then
							local ok, bk = _pc(bj)
							if ok and type(bk) == "table" then
								return bk
							end
						end
						return _G
					end
					local function bj(bk, bl, bm)
						if aT and type(aT.Notify) == "function" then
							_pc(function()
								aT:Notify({ Title = _ts(bk or "Katalyst"), Description = _ts(bl or ""), Time = _tn(bm)
									or 3.5 })
							end)
						end
					end
					local function bk(bl)
						if not aT then
							return _T
						end
						local bm = aT.Options
						local bn = aT.Toggles
						if bm and bm[bl] ~= nil then
							return _T
						end
						if bn and bn[bl] ~= nil then
							return _T
						end
						return _F
					end
					local function bl(bm)
						return aT
							and (not aT.Options or aT.Options[bm] == nil)
							and (not aT.Toggles or aT.Toggles[bm] == nil)
					end
					local function bm(bn)
						if not aT then
							return nil
						end
						if aT.Toggles and aT.Toggles[bn] ~= nil then
							return aT.Toggles[bn]
						end
						if aT.Options and aT.Options[bn] ~= nil then
							return aT.Options[bn]
						end
						return nil
					end
					local bn = {}
					local function bo(bq, br)
						aV[bq] = br
						if bn[bq] then
							return
						end
						local bs = bm(bq)
						if type(bs) == "table" and type(bs.SetValue) == "function" and bs.Value ~= br then
							bn[bq] = _T
							_pc(bs.SetValue, bs, br)
							bn[bq] = nil
						end
					end
					local function bq(br)
						if not br then
							return _F
						end
						local fs = bh("firesignal")
						if type(fs) == "function" then
							local ok = _pc(fs, br)
							if ok then
								return _T
							end
						end
						local gc = bh("getconnections")
						if type(gc) == "function" then
							local ok, bs = _pc(gc, br)
							if ok and type(bs) == "table" then
								for _, bt in _ip(bs) do
									_pc(function()
										if type(bt.Fire) == "function" then
											bt:Fire()
										elseif type(bt.Function) == "function" then
											bt.Function()
										end
									end)
								end
								return _T
							end
						end
						if type(br) == "userdata" or type(br) == "table" then
							local ok = _pc(function()
								if type(br.Fire) == "function" then
									br:Fire()
								end
							end)
							return ok
						end
						return _F
					end
					local function br(bs)
						if not bs or not bs:IsA("ProximityPrompt") or not bs.Enabled then
							return _F
						end
						local bt = bh("fireproximityprompt")
						if type(bt) == "function" then
							local ok = _pc(bt, bs)
							return ok
						end
						return _F
					end
					local function bs(bt, bu)
						if not bt or not bu then
							return _F
						end
						local bw = bh("firetouchinterest")
						if type(bw) == "function" then
							_pc(bw, bt, bu, 0)
							_tkw()
							_pc(bw, bt, bu, 1)
							return _T
						end
						return _F
					end
					local function bt()
						local bu = bh("gethui")
						if type(bu) == "function" then
							local ok, bw = _pc(bu)
							if ok and _tf(bw) == "Instance" then
								return bw
							end
						end
						local bw, cg = _pc(function()
							return game:GetService("CoreGui")
						end)
						if bw and cg then
							return cg
						end
						return a9 and a9:FindFirstChildOfClass("PlayerGui")
					end
					local bu = {}
					be.Core = bu
					do
						local bw = {
							["Mysterious Arrow"] = 25,
							["Rokakaka"] = 25,
							["Gold Coin"] = 45,
							["Diamond"] = 25,
							["Pure Rokakaka"] = 999,
							["Quinton's Glove"] = 10,
							["Steel Ball"] = 10,
							["Rib Cage of The Saint's Corpse"] = 10,
							["Zeppeli's Headband"] = 10,
							["Zeppeli's Hat"] = 10,
							["Caesar's Headband"] = 10,
							["Clackers"] = 10,
							["Stone Mask"] = 10,
							["Ancient Scroll"] = 10,
							["DIO's Diary"] = 10,
							["Dio's Diary"] = 10,
							["Lucky Stone Mask"] = 999,
							["Lucky Arrow"] = 999,
							["Gold Umbrella"] = 999,
							["Christmas Present"] = 999,
						}
						local bx = {
							["Blue Candy"] = _T,
							["Red Candy"] = _T,
							["Green Candy"] = _T,
							["Yellow Candy"] = _T,
							["Lucky Arrow"] = _T,
							["Lucky Stone Mask"] = _T,
							["Christmas Present"] = _T,
							["Left Arm of The Saint's Corpse"] = _T,
							["Pelvis of The Saint's Corpse"] = _T,
							["Heart of The Saint's Corpse"] = _T,
							["Requiem Arrow"] = _T,
							["Green Baby"] = _T,
							["Dio's Bone"] = _T,
						}
						local by = aS.STAND_LIST
							or {
								"Whitesnake",
								"White Album",
								"King Crimson",
								"The World",
								"Star Platinum",
								"Crazy Diamond",
								"Gold Experience",
								"Killer Queen",
								"Magician's Red",
								"Purple Haze",
								"Sticky Fingers",
								"Mr. President",
								"Aerosmith",
								"Cream",
								"Beach Boy",
								"Red Hot Chili Pepper",
								"The Hand",
								"Anubis",
								"Stone Free",
								"Six Pistols",
								"Hermit Purple",
								"Hierophant Green",
								"Silver Chariot",
								"Soft & Wet",
								"The World Alternate Universe",
								"Scary Monsters",
								"Tusk ACT 1",
								"D4C",
							}
						local bz = aS.SHINY_LIST
							or {
								"Any Shiny",
								"Star Waifu",
								"Star Waifu: The World",
								"Shadow The Waifu",
								"OVA Platinum",
								"Ghost World",
								"The World 2",
								"Manga Crimson",
								"Female Hando",
								"One Above All",
								"Spirit Bomb Sword",
								"Jack-o-Platinum",
								"Tomb Crypt Tusk",
								"Tusk Dark Determination",
								"STW Alternate",
								"Biblically Accurate Experience",
								"Golden Retribution",
								"The Greatest Peak",
								"Hidden Leaf Hero",
								"The Control Devil",
								"Warhammer Titan",
								"Charmy Green",
								"OVA Silver Chariot",
								"Spearmint Chariot",
								"Toy Sticky Fingers",
								"Manga WR",
								"Molted Chariot",
							}
						local bA = {
							["Star Platinum"] = _T,
							["Star Platinum: The World"] = _T,
							["Hermit Purple"] = _T,
							["Crazy Diamond"] = _T,
							["Gold Experience"] = _T,
							["Gold Experience Requiem"] = _T,
							["Stone Free"] = _T,
							["Tusk ACT 1"] = _T,
							["Tusk ACT 2"] = _T,
							["Tusk ACT 3"] = _T,
							["Tusk ACT 4"] = _T,
							["Soft & Wet"] = _T,
							["Soft & Wet: Go Beyond"] = _T,
						}
						local bB = {
							["Star Platinum"] = _T,
							["Gold Experience"] = _T,
							["Silver Chariot"] = _T,
							["King Crimson"] = _T,
							["Killer Queen"] = _T,
						}
						local bC = {
							"Hamon",
							"Hamon (Jonathan Joestar)",
							"Hamon (Joseph Joestar)",
							"Hamon (Caesar)",
							"Hamon (William Zeppeli)",
						}
						local bD = {}
						local bE = nil
						local bF = {
							"HumanoidRootPart",
							"Head",
							"Torso",
							"LeftArm",
							"RightArm",
							"LeftLeg",
							"RightLeg",
							"UpperTorso",
							"LowerTorso",
						}
						local function bG(bH)
							local bI = bH or a9
							if not bI then
								return nil
							end
							local bJ = bI.Character
							if bJ and bJ.Parent then
								return bJ
							end
							local bK = workspace:FindFirstChild("Living")
							if bK then
								local bL = bK:FindFirstChild(bI.Name)
								if bL and bL:IsA("Model") then
									return bL
								end
							end
							return bJ
						end
						local function bH(bI)
							local bJ = bI or bG()
							if not bJ then
								return nil
							end
							return bJ:FindFirstChild("HumanoidRootPart") or bJ.PrimaryPart
						end
						local function bI(bJ)
							local bK = bJ or bG()
							if not bK then
								return nil
							end
							return bK:FindFirstChildOfClass("Humanoid")
						end
						local function bJ(bK)
							if not bK or not bK.Parent then
								return _F
							end
							local hv = bK:FindFirstChild("Health")
							if hv and hv:IsA("ValueBase") then
								return _tn(hv.Value) and _tn(hv.Value) > 0
							end
							local bL = bK:FindFirstChildOfClass("Humanoid")
							return bL ~= nil and bL.Health > 0
						end
						local function bK()
							local bL = bG()
							local re = bL and bL:FindFirstChild("RemoteEvent")
							if not re and a9 then
								local bM = workspace:FindFirstChild("Living")
								local bN = bM and bM:FindFirstChild(a9.Name)
								re = bN and bN:FindFirstChild("RemoteEvent")
							end
							return re
						end
						local function bL()
							local bM = bG()
							local rf = bM and bM:FindFirstChild("RemoteFunction")
							if not rf and a9 then
								local bN = workspace:FindFirstChild("Living")
								local bO = bN and bN:FindFirstChild(a9.Name)
								rf = bO and bO:FindFirstChild("RemoteFunction")
							end
							return rf
						end
						local function bM(...)
							local re = bK()
							if re and type(re.FireServer) == "function" then
								local bN = table.pack(...)
								local ok = _pc(function()
									re:FireServer(table.unpack(bN, 1, bN.n))
								end)
								return ok
							end
							return _F
						end
						local function bN(...)
							local rf = bL()
							if rf and type(rf.InvokeServer) == "function" then
								local bO = table.pack(...)
								local ok, bP = _pc(function()
									return rf:InvokeServer(table.unpack(bO, 1, bO.n))
								end)
								return ok, bP
							end
							return _F, nil
						end
						local function bO(bP, bQ, bR)
							return bM(
								"EndDialogue",
								{ NPC = bP, Dialogue = bQ or "Dialogue2", Option = bR or "Option1" }
							)
						end
						local function bP(bQ)
							local nd = a1:FindFirstChild("NewDialogue")
							local bR = nd and nd:FindFirstChild(bQ)
							if bR then
								return bM("PromptTriggered", bR)
							end
							return _F
						end
						local function bQ(bR)
							local bS = bR or a9
							return bS and bS:FindFirstChild("PlayerStats")
						end
						local function bR(bS, bT, bU)
							local bV = bQ(bU)
							if not bV then
								return bT
							end
							local bW = bV:FindFirstChild(bS)
							if bW and bW:IsA("ValueBase") then
								return bW.Value
							end
							return bT
						end
						local function bS()
							return _tn(bR("Level", 1)) or 1
						end
						local function bT()
							return _tn(bR("Prestige", 0)) or 0
						end
						local function bU()
							return _tn(bR("Money", 0)) or 0
						end
						local function bV()
							local v = bR("PityCount", nil)
							if v == nil then
								v = bR("Pity", 0)
							end
							return _tn(v) or 0
						end
						local function bW(bX)
							local bY = bR("Stand", "None", bX)
							local bZ = _ts(bY or "None")
							if bZ == "" then
								return "None"
							end
							return bZ
						end
						local function bX(bY)
							local bZ = bY or a9
							if not bZ then
								return ""
							end
							local b0 = bQ(bZ)
							if b0 then
								for _, b1 in _ip({ "StandSkin", "Skin", "Shiny" }) do
									local b2 = b0:FindFirstChild(b1)
									if b2 and b2:IsA("ValueBase") then
										local s = _ts(b2.Value or "")
										if s ~= "" and s ~= "None" and s ~= "Default" then
											return s
										end
									end
								end
							end
							local b1 = bG(bZ)
							local b2 = b1 and b1:FindFirstChild("StandMorph")
							if b2 then
								local b3 = b2:GetAttribute("Skin") or b2:GetAttribute("StandSkin")
								if b3 and _ts(b3) ~= "" and _ts(b3) ~= "None" then
									return _ts(b3)
								end
								local b4 = b2:FindFirstChild("StandSkin") or b2:FindFirstChild("Skin")
								if b4 and b4:IsA("ValueBase") then
									local s = _ts(b4.Value or "")
									if s ~= "" and s ~= "None" and s ~= "Default" then
										return s
									end
								end
							end
							local b3 = bZ:GetAttribute("StandSkin")
							if b3 and _ts(b3) ~= "" and _ts(b3) ~= "None" then
								return _ts(b3)
							end
							return ""
						end
						local function bY(bZ)
							local b0 = bR("Spec", "None", bZ)
							local b1 = _ts(b0 or "None")
							if b1 == "" then
								return "None"
							end
							return b1
						end
						local function bZ(b0)
							local b1 = bR("Race", "Human", b0)
							return _ts(b1 or "Human")
						end
						local function b0(b1)
							local b2 = bX(b1)
							return b2 ~= "" and b2 ~= "None" and b2 ~= "Default"
						end
						local function b1(b2)
							local b3 = b2 or bG()
							return b3 and b3:FindFirstChild("StandMorph")
						end
						local function b2()
							return b1() ~= nil
						end
						local function b3(b4, b5)
							local b6 = os.clock() + (_tn(b5) or 2.5)
							local b7 = 0
							local b8 = math.ceil((_tn(b5) or 2.5) / 0.08) + 4
							while os.clock() < b6 and b7 < b8 and not S.Unloaded do
								b7 += 1
								if b2() == b4 then
									return _T
								end
								_tkw(0.08)
							end
							return b2() == b4
						end
						local function b4(b5)
							local b6 = bG()
							if not b6 then
								return _F
							end
							local b7 = b1(b6) ~= nil
							if b5 == nil or b7 ~= b5 then
								bN("ToggleStand", "Toggle")
								if b5 ~= nil then
									return b3(b5, 2.0)
								end
							end
							return _T
						end
						local function b5()
							if bW() == "None" then
								return _F
							end
							if b2() then
								return _T
							end
							local b6 = _mx(5, _tn(aV.SET_StandToggleRetryCap) or 70)
							for i = 1, b6 do
								if S.Unloaded then
									return _F
								end
								if b2() then
									return _T
								end
								bN("ToggleStand", "Toggle")
								_tkw(0.18)
								if b2() then
									return _T
								end
								if i % 15 == 0 then
									_tkw(0.25)
								end
							end
							return b2()
						end
						local function b6()
							if not b2() then
								return _T
							end
							bN("ToggleStand", "Toggle")
							return b3(_F, 2.0)
						end
						local function b7()
							if bW() == "None" then
								return _F
							end
							if b2() then
								return _T
							end
							bj("Stand Recovery", "Stand cannot be equipped bug. Respawning...", 3.5)
							local b8 = bI()
							if b8 and b8.Health > 0 then
								b8.Health = 0
							end
							if a9 then
								local b9 = a9.CharacterAdded:Wait()
								if b9 then
									b9:WaitForChild("HumanoidRootPart", 8)
									_tkw(0.6)
								end
							end
							return b5()
						end
						local function b8()
							if b5() then
								return _T
							end
							return b7()
						end
						local function b9()
							return a9 and a9:FindFirstChild("Backpack")
						end
						local function b_(ca, cb)
							local ce = _ts(ca or ""):lower()
							if ce == "" then
								return nil
							end
							if cb then
								local ci = bG()
								if ci then
									for _, cj in _ip(ci:GetChildren()) do
										if cj:IsA("Tool") and cj.Name:lower():find(ce, 1, _T) then
											return cj
										end
									end
								end
							end
							local bp = b9()
							if bp then
								for _, ci in _ip(bp:GetChildren()) do
									if ci:IsA("Tool") and ci.Name:lower():find(ce, 1, _T) then
										return ci
									end
								end
							end
							return nil
						end
						local function ca(cb)
							local ce = _ts(cb or ""):lower()
							if ce == "" then
								return 0
							end
							local ci = 0
							local bp = b9()
							if bp then
								for _, cj in _ip(bp:GetChildren()) do
									if
										cj:IsA("Tool") and (cj.Name:lower() == ce or cj.Name:lower():find(ce, 1, _T))
									then
										ci += 1
									end
								end
							end
							local cj = bG()
							if cj then
								for _, ck in _ip(cj:GetChildren()) do
									if
										ck:IsA("Tool") and (ck.Name:lower() == ce or ck.Name:lower():find(ce, 1, _T))
									then
										ci += 1
									end
								end
							end
							return ci
						end
						local function cb()
							local ce = bI()
							if ce then
								_pc(function()
									ce:UnequipTools()
								end)
							end
							local ci = bG()
							local bp = b9()
							if ci and bp then
								for _, cj in _ip(ci:GetChildren()) do
									if cj:IsA("Tool") then
										cj.Parent = bp
									end
								end
							end
						end
						local function ce(ci)
							local cj = bG()
							local ck = bI(cj)
							if not cj or not ck then
								return nil
							end
							local cl = b_(ci, _T)
							if not cl then
								return nil
							end
							if cl.Parent ~= cj then
								_pc(function()
									ck:EquipTool(cl)
								end)
								if cl.Parent ~= cj then
									cl.Parent = cj
								end
								_tkw(0.14)
							end
							return cl
						end
						local function ci(cj, ck, cl)
							local cm = ca(cj)
							if cm <= 0 then
								return _F, "missing"
							end
							cb()
							_tkw(0.08)
							local cn = ce(cj)
							if not cn then
								return _F, "equip_failed"
							end
							_pc(function()
								cn:Activate()
							end)
							_tkw(0.18)
							local co = ck or cn.Name
							bO(co, "Dialogue2", "Option1")
							if co ~= cj then
								bO(cj, "Dialogue2", "Option1")
							end
							local cp = os.clock() + (_tn(cl) or 3.5)
							local cq = 0
							local cr = math.ceil((_tn(cl) or 3.5) / 0.15) + 4
							while os.clock() < cp and cq < cr and not S.Unloaded do
								cq += 1
								if ca(cj) < cm then
									_tkw(0.22)
									return _T, "consumed"
								end
								_tkw(0.15)
							end
							cb()
							return ca(cj) < cm, "timeout"
						end
						local function cj(ck, cl)
							if not a9 then
								return _F
							end
							local cm = a9:FindFirstChild(ck, _T)
							if not cm then
								return _F
							end
							local cn = cm:FindFirstChild(cl)
							if cn and cn:IsA("ValueBase") then
								return cn.Value == _T
							end
							return _F
						end
						local function ck(cl)
							return cj("StandSkillTree", cl)
						end
						local function cl(cm)
							return cj("SpecSkillTree", cm)
						end
						local function cm(cn)
							return cj("CharacterSkillTree", cn)
						end
						local function cn(co, cp)
							return bN("LearnSkill", { Skill = co, SkillTreeType = cp or "Character" })
						end
						local function co(cp)
							local cq = {
								"Worthiness",
								"Worthiness I",
								"Worthiness II",
								"Worthiness III",
								"Worthiness IV",
								"Worthiness V",
							}
							local cr = _mc(_tn(cp) or 5, 1, 5)
							local cs = cr + 1
							for i = 1, cs do
								local sk = cq[i]
								if sk and not cm(sk) then
									cn(sk, "Character")
									_tkw(0.06)
								end
							end
							return cm("Worthiness V") or cm("Worthiness")
						end
						local function cp()
							if not a9 then
								return 0
							end
							local cq = a9:FindFirstChild("StandSkillTree", _T)
							if not cq then
								return 0
							end
							local cr = 0
							for _, cs in _ip(cq:GetChildren()) do
								if cs:IsA("ValueBase") and cs.Value ~= _T then
									cn(cs.Name, "Stand")
									cr += 1
									_tkw(0.04)
								end
							end
							return cr
						end
						local function cq()
							if not a9 then
								return 0
							end
							local cr = a9:FindFirstChild("StandSkillTree", _T)
							if not cr then
								return 0
							end
							local cs = 0
							for _, ct in _ip(cr:GetChildren()) do
								if ct.Name:lower():find("destructive power", 1, _T) then
									cn(ct.Name, "Stand")
									cs += 1
									_tkw(0.05)
								end
							end
							return cs
						end
						local function cr()
							local cs = bQ()
							if not cs then
								return nil
							end
							for i = 1, 25 do
								local ct = "Slot" .. _ts(i)
								local cu = cs:FindFirstChild(ct)
								if cu and cu:IsA("ValueBase") then
									local cv = _ts(cu.Value or "")
									if cv == "" or cv == "None" then
										return ct, i
									end
								end
							end
							return nil
						end
						local function cs(ct)
							if not ct then
								ct = cr()
							end
							if not ct then
								return _F, "No empty stand slot found (Slot1-25)."
							end
							local ok = bN("EquipStand", ct)
							if not ok then
								bM("EquipStand", ct)
							end
							_tkw(0.4)
							return _T, ct
						end
						local function ct(cu)
							if cu then
								if bE then
									return
								end
								bE = a2.Stepped:Connect(function()
									if S.Unloaded then
										return
									end
									local cv = bG()
									if not cv then
										return
									end
									for _, cw in _ip(bF) do
										local p = cv:FindFirstChild(cw)
										if p and p:IsA("BasePart") and p.CanCollide then
											p.CanCollide = _F
										end
									end
								end)
							else
								if bE then
									_pc(function()
										bE:Disconnect()
									end)
									bE = nil
								end
							end
						end
						local function cu(cv)
							bD[cv] = _T
							ct(_T)
						end
						local function cv(cw)
							bD[cw] = nil
							if next(bD) == nil then
								ct(_F)
							end
						end
						local function cw(cx)
							local r = cx or bH()
							if r and r:IsA("BasePart") then
								r.AssemblyLinearVelocity = _V3.zero
								r.AssemblyAngularVelocity = _V3.zero
							end
						end
						local function cx()
							local cy = bH()
							if not cy then
								return
							end
							local cz = _tn(workspace.FallenPartsDestroyHeight) or -500
							local cA = cy.Position
							if cA.Y < cz + 100 then
								cy.CFrame = _cf(cA.X, cz + 180, cA.Z)
							else
								cy.CFrame = cy.CFrame * _cf(0, 210, 0)
							end
							cw(cy)
						end
						local function cy()
							local cz = bH()
							if not cz then
								return nil
							end
							local cA = _iw("Part")
							cA.Name = "ZeroTempPlatform_" .. _ts(math.random(1000, 99999))
							cA.Anchored = _T
							cA.CanCollide = _T
							cA.Size = _vn(24, 2, 24)
							cA.Transparency = 1
							cA.CFrame = cz.CFrame * _cf(0, 210, 0)
							cA.Parent = workspace
							cz.CFrame = cA.CFrame * _cf(0, 4, 0)
							cw(cz)
							_tkd(8, function()
								if cA and cA.Parent then
									cA:Destroy()
								end
							end)
							return cA
						end
						local function cz(cA, cB, cC)
							if not aV.SET_WebhookEnabled then
								return _F
							end
							local cD = _ts(aV.SET_WebhookURL or ""):gsub("^%s+", ""):gsub("%s+$", "")
							if cD == "" or not cD:match("^https?://") then
								return _F
							end
							local cE = bh("request") or bh("http_request")
							if type(cE) ~= "function" then
								local cF = bh("syn")
								if type(cF) == "table" and type(cF.request) == "function" then
									cE = cF.request
								end
							end
							if type(cE) ~= "function" then
								return _F
							end
							local cF = _ts(aV.SET_WebhookPingUserId or ""):gsub("%s+", "")
							local cG = (#cF > 0 and ("<@" .. cF .. ">")) or ""
							local cH = a6:JSONEncode({
								username = "Katalyst | YBA",
								content = cG,
								embeds = {
									{
										title = _ts(cA or "Katalyst Update"),
										color = _tn(cC) or 16744258,
										fields = {
											{
												name = "Account",
												value = "||" .. _ts(a9 and a9.Name or "Unknown") .. "||",
												inline = _T,
											},
											{ name = "Info", value = _ts(cB or ""), inline = _F },
										},
									},
								},
							})
							local ok = _pc(
								cE,
								{ Url = cD, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = cH }
							)
							return ok
						end
						bu.ITEM_CAPS = bw
						bu.NON_SELLABLE_SET = bx
						bu.STAND_CATALOG = by
						bu.SHINY_CATALOG = bz
						bu.JOESTAR_STANDS = bA
						bu.REQUIEM_STANDS = bB
						bu.HAMON_STYLES = bC
						bu.getCharacter = bG
						bu.getRoot = bH
						bu.getHumanoid = bI
						bu.isModelAlive = bJ
						bu.getRemoteEvent = bK
						bu.getRemoteFunction = bL
						bu.fireRE = bM
						bu.invokeRF = bN
						bu.fireDialogue = bO
						bu.triggerNewDialogue = bP
						bu.getPlayerStats = bQ
						bu.getStatValue = bR
						bu.getLevel = bS
						bu.getPrestige = bT
						bu.getMoney = bU
						bu.getPity = bV
						bu.getStandName = bW
						bu.getStandSkin = bX
						bu.getSpecName = bY
						bu.getRaceName = bZ
						bu.isShinyActive = b0
						bu.getStandMorph = b1
						bu.isStandSummoned = b2
						bu.waitForStandState = b3
						bu.toggleStand = b4
						bu.summonStand = b5
						bu.desummonStand = b6
						bu.handleStandSummonBug = b7
						bu.tryRecoverStandMorph = b8
						bu.getBackpack = b9
						bu.findTool = b_
						bu.countItem = ca
						bu.unequipAllTools = cb
						bu.equipAndHoldItem = ce
						bu.useConsumableItem = ci
						bu.hasStandSkill = ck
						bu.hasSpecSkill = cl
						bu.hasCharacterSkill = cm
						bu.learnSkill = cn
						bu.learnWorthiness = co
						bu.learnAllStandSkills = cp
						bu.learnAllDestructivePower = cq
						bu.findEmptyStandSlot = cr
						bu.swapStandToSlot = cs
						bu.setNoclipActive = ct
						bu.beginFarmFocus = cu
						bu.endFarmFocus = cv
						bu.zeroVelocity = cw
						bu.teleportUp = cx
						bu.teleportUpTemp = cy
						bu.sendWebhook = cz
						_tin(S.UnloadHooks, function()
							table.clear(bD)
							ct(_F)
						end)
					end
					local bw = {}
					be.Roll = bw
					do
						local bx = 0
						local by = 0
						local bz = 0
						local function bA(bB)
							if type(aV.MAIN_StandsToFarm) ~= "table" then
								return _F
							end
							if aV.MAIN_StandsToFarm[bB] then
								return _T
							end
							local bC = _ts(bB or ""):lower()
							for k, on in _pr(aV.MAIN_StandsToFarm) do
								if on and _ts(k):lower() == bC then
									return _T
								end
							end
							return _F
						end
						local function bB(bC)
							local bD = _ts(bC or "")
							if bD == "" or bD == "None" or bD == "Default" then
								return _F
							end
							local bE = _ts(aV.MAIN_ShinyTarget or "Any Shiny")
							if bE == "Any Shiny" or bE == "" then
								return _T
							end
							return bD:lower() == bE:lower() or bD:lower():find(bE:lower(), 1, _T) ~= nil
						end
						local function bC(bD, bE)
							local bF = os.clock() + (_tn(bE) or 4.5)
							local bG = 0
							local bH = math.ceil((_tn(bE) or 4.5) / 0.15) + 4
							while os.clock() < bF and bG < bH and not S.Unloaded do
								bG += 1
								local bI = bu.getStandName()
								if bI ~= bD and bI ~= "None" then
									return bI
								end
								_tkw(0.15)
							end
							return bu.getStandName()
						end
						local function bD(bE)
							local bF = os.clock() + (_tn(bE) or 4.5)
							local bG = 0
							local bH = math.ceil((_tn(bE) or 4.5) / 0.15) + 4
							while os.clock() < bF and bG < bH and not S.Unloaded do
								bG += 1
								if bu.getStandName() == "None" then
									return _T
								end
								_tkw(0.15)
							end
							return bu.getStandName() == "None"
						end
						local function bE(bF)
							bx += 1
							bo("MAIN_EnableStandFarm", _F)
							if aS.clearConnection then
								aS.clearConnection("MAIN_EnableStandFarm")
							end
							bu.endFarmFocus("StandFarm")
							if bF then
								bj("Stand Farm", bF, 4)
							end
						end
						local function bF(bG)
							by += 1
							bo("MAIN_EnableShinyFarm", _F)
							if aS.clearConnection then
								aS.clearConnection("MAIN_EnableShinyFarm")
							end
							bu.endFarmFocus("ShinyFarm")
							if bG then
								bj("Shiny Farm", bG, 4)
							end
						end
						local function bG(bH)
							bz += 1
							bo("MAIN_EnableRibFarm", _F)
							if aS.clearConnection then
								aS.clearConnection("MAIN_EnableRibFarm")
							end
							bu.endFarmFocus("RibFarm")
							if bH then
								bj("Rib Farm", bH, 4)
							end
						end
						local function bH()
							if bu.getLevel() < 3 then
								return _F, "Need at least level 3 to use arrows."
							end
							local bI = bu.getStandName()
							if bI ~= "None" then
								if bu.countItem("Rokakaka") <= 0 then
									return _F, "No Rokakaka left. Stopping."
								end
								local bJ = bu.useConsumableItem("Rokakaka", "Rokakaka", 4.0)
								if not bJ then
									return _F, "Failed to consume Rokakaka."
								end
								bD(5.0)
								_tkw(0.35)
							end
							if bu.countItem("Mysterious Arrow") <= 0 then
								return _F, "No Mysterious Arrows left. Stopping."
							end
							bu.learnWorthiness(2)
							local bJ = bu.getStandName()
							local bK = bu.useConsumableItem("Mysterious Arrow", "Mysterious Arrow", 4.0)
							if not bK then
								return _F, "Failed to use Mysterious Arrow."
							end
							local bL = bC(bJ, 5.0)
							if bL == "None" then
								bu.tryRecoverStandMorph()
								bL = bu.getStandName()
							end
							return _T, bL
						end
						local function bI()
							if bu.getLevel() < 3 then
								bE("Need at least level 3 to get stands.")
								return
							end
							if type(aV.MAIN_StandsToFarm) ~= "table" or next(aV.MAIN_StandsToFarm) == nil then
								bE("Please select a stand first.")
								return
							end
							local bJ = bu.getStandName()
							if bA(bJ) and not aV.MAIN_SwapSlotOnDesired then
								bE("You already have a selected stand!")
								return
							end
							if aS.clearConnection then
								aS.clearConnection("MAIN_EnableStandFarm")
							end
							bx += 1
							local bK = bx
							aV.MAIN_EnableStandFarm = _T
							bu.beginFarmFocus("StandFarm")
							bj("Stand Farm", "Started rolling for selected stands...", 3)
							_tks(function()
								while aV.MAIN_EnableStandFarm and bx == bK and not S.Unloaded do
									local bL = bu.getStandName()
									local bM = bu.getStandSkin()
									if aV.MAIN_StopOnAnyShiny and bM ~= "" then
										local bN = "Shiny/skin obtained! (" .. bM .. " on " .. bL .. ")"
										bu.sendWebhook("Shiny Obtained", bN, 16766720)
										bE(bN)
										break
									end
									if bA(bL) then
										local bN = "Got the stand you wanted: " .. bL
										bu.sendWebhook("Stand Obtained", bN, 65380)
										if aV.MAIN_SwapSlotOnDesired then
											local bO, bP = bu.swapStandToSlot()
											if not bO then
												bE(bP)
												break
											end
											bj(
												"Stand Farm",
												"Stored " .. bL .. " in " .. _ts(bP) .. ". Continuing...",
												3.5
											)
										else
											bE(bN)
											break
										end
									end
									local ok, bN = bH()
									if not ok then
										bE(bN)
										break
									end
									_tkw(0.45)
								end
								bu.endFarmFocus("StandFarm")
							end)
						end
						local function bJ()
							if bu.getLevel() < 3 then
								bF("Need at least level 3 to get stands.")
								return
							end
							if aS.clearConnection then
								aS.clearConnection("MAIN_EnableShinyFarm")
							end
							by += 1
							local bK = by
							aV.MAIN_EnableShinyFarm = _T
							bu.beginFarmFocus("ShinyFarm")
							bj("Shiny Farm", "Started rolling for " .. _ts(aV.MAIN_ShinyTarget or "Any Shiny"), 3)
							_tks(function()
								while aV.MAIN_EnableShinyFarm and by == bK and not S.Unloaded do
									local bL = bu.getStandName()
									local bM = bu.getStandSkin()
									if bB(bM) then
										local bN = "Got shiny! " .. bM .. " (" .. bL .. ")"
										bu.sendWebhook("Shiny Farm Hit", bN, 16766720)
										if aV.MAIN_SwapSlotOnDesired then
											local bO, bP = bu.swapStandToSlot()
											if not bO then
												bF(bP)
												break
											end
											bj("Shiny Farm", "Stored " .. bM .. " in " .. _ts(bP), 3.5)
										else
											bF(bN)
											break
										end
									end
									local ok, bN = bH()
									if not ok then
										bF(bN)
										break
									end
									_tkw(0.45)
								end
								bu.endFarmFocus("ShinyFarm")
							end)
						end
						local function bK()
							local bL = "Rib Cage of The Saint's Corpse"
							if bu.countItem(bL) <= 0 then
								return _F, "No Rib Cages left. Stopping."
							end
							bu.learnWorthiness(5)
							local bM = bu.getStandName()
							local ok = bu.useConsumableItem(bL, bL, 4.0)
							if not ok then
								return _F, "Failed to use Rib Cage. Stopping."
							end
							local bN = bC(bM, 4.5)
							return _T, bN
						end
						local function bL()
							if bu.getLevel() < 3 then
								bG("Need at least level 3 to get stands.")
								return
							end
							if aS.clearConnection then
								aS.clearConnection("MAIN_EnableRibFarm")
							end
							bz += 1
							local bM = bz
							aV.MAIN_EnableRibFarm = _T
							bu.beginFarmFocus("RibFarm")
							bj("Rib Farm", "Using Rib Cages...", 3)
							_tks(function()
								while aV.MAIN_EnableRibFarm and bz == bM and not S.Unloaded do
									local bN = bu.getStandName()
									local bO = bu.getStandSkin()
									if aV.MAIN_StopOnAnyShiny and bO ~= "" then
										bG("Shiny/skin obtained! (" .. bO .. ")")
										break
									end
									if bA(bN) then
										if aV.MAIN_SwapSlotOnDesired then
											local bP, bQ = bu.swapStandToSlot()
											if not bP then
												bG(bQ)
												break
											end
											bj("Rib Farm", "Stored " .. bN .. " in " .. _ts(bQ), 3)
										else
											bG("Got the stand you wanted: " .. bN)
											break
										end
									end
									local ok, bP = bK()
									if not ok then
										if aV.MAIN_RibUseArrowsToo and bu.countItem("Mysterious Arrow") > 0 then
											local bQ, bR = bH()
											if not bQ then
												bG(bR)
												break
											end
										else
											bG(bP)
											break
										end
									end
									_tkw(0.5)
								end
								bu.endFarmFocus("RibFarm")
							end)
						end
						local function bM()
							local bN = bu.getStandName()
							if not bu.REQUIEM_STANDS[bN] then
								bj(
									"Requiem Arrow",
									"Stopped. Equip Star Platinum, SPTW, Silver Chariot, D4C, KC, or KCR.",
									4
								)
								return _F
							end
							if bu.countItem("Requiem Arrow") <= 0 then
								bj("Requiem Arrow", "Requiem Arrow not found in Backpack.", 3.5)
								return _F
							end
							bj("Requiem Arrow", "Found Requiem Arrow! Attempting to use...", 3)
							bu.learnWorthiness(5)
							local ok = bu.useConsumableItem("Requiem Arrow", "Requiem Arrow", 4.5)
							if ok then
								bj("Requiem Arrow", "Used Requiem Arrow on " .. bN, 4)
							else
								bj("Requiem Arrow", "Could not activate Requiem Arrow (check Worthiness V).", 4)
							end
							return ok
						end
						bw.isDesiredStand = bA
						bw.isDesiredShiny = bB
						bw.performOneArrowRoll = bH
						bw.startStandFarm = bI
						bw.stopStandFarm = bE
						bw.startShinyFarm = bJ
						bw.stopShinyFarm = bF
						bw.useOneRibCage = bK
						bw.startRibFarm = bL
						bw.stopRibFarm = bG
						bw.useRequiemArrow = bM
						if a_ then
							local bN = a_:AddGroupbox("Stand Roll Extras & Presets", "sparkles")
							if bl("MAIN_StandsToFarm") then
								bN:AddDropdown("MAIN_StandsToFarm", {
									Text = "Stands",
									Description = "Stands it rolls for",
									Values = bu.STAND_CATALOG,
									Multi = _T,
									Default = {},
									Callback = function(v)
										aV.MAIN_StandsToFarm = type(v) == "table" and v or {}
									end,
								})
							end
							if bl("MAIN_StopOnAnyShiny") then
								bN:AddToggle("MAIN_StopOnAnyShiny", {
									Text = "Stop On Shiny",
									Description = "Stops when you roll any shiny",
									Default = _F,
									Callback = function(v)
										aV.MAIN_StopOnAnyShiny = v == _T
									end,
								})
							end
							if bl("MAIN_SwapSlotOnDesired") then
								bN:AddToggle("MAIN_SwapSlotOnDesired", {
									Text = "Swap Slot On Hit",
									Description = "Stores a stand you want and keeps rolling",
									Default = _F,
									Callback = function(v)
										aV.MAIN_SwapSlotOnDesired = v == _T
									end,
								})
							end
							if bl("MAIN_EnableStandFarm") then
								bN:AddToggle("MAIN_EnableStandFarm", {
									Text = "Stand Farm",
									Description = "Rolls until you get a stand you picked",
									Default = _F,
									Callback = function(bO)
										if bO then
											bI()
										else
											bE("Stopped.")
										end
									end,
								})
							end
							if bl("MAIN_ShinyTarget") then
								bN:AddDropdown("MAIN_ShinyTarget", {
									Text = "Target Shiny",
									Description = "Shiny it rolls for",
									Values = bu.SHINY_CATALOG,
									Default = "Any Shiny",
									Callback = function(v)
										aV.MAIN_ShinyTarget = _ts(v or "Any Shiny")
									end,
								})
							end
							if bl("MAIN_EnableShinyFarm") then
								bN:AddToggle("MAIN_EnableShinyFarm", {
									Text = "Shiny Farm",
									Description = "Rolls until you get a shiny",
									Default = _F,
									Callback = function(bO)
										if bO then
											bJ()
										else
											bF("Stopped.")
										end
									end,
								})
							end
							if bl("MAIN_EnableRibFarm") then
								bN:AddToggle("MAIN_EnableRibFarm", {
									Text = "Rib Farm",
									Description = "Uses your Rib Cages one by one",
									Default = _F,
									Callback = function(bO)
										if bO then
											bL()
										else
											bG("Stopped.")
										end
									end,
								})
							end
							if bl("MAIN_RibUseArrowsToo") then
								bN:AddToggle("MAIN_RibUseArrowsToo", {
									Text = "Roll Arrows After Ribs",
									Description = "Rolls arrows too, not just Rib Cages",
									Default = _F,
									Callback = function(v)
										aV.MAIN_RibUseArrowsToo = v == _T
									end,
								})
							end
							if bl("SET_StandToggleRetryCap") then
								bN:AddSlider("SET_StandToggleRetryCap", {
									Text = "Stand Retries",
									Description = "Most summon tries it makes",
									Default = 70,
									Min = 10,
									Max = 200,
									Decimals = 0,
									Callback = function(v)
										aV.SET_StandToggleRetryCap = _tn(v) or 70
									end,
								})
							end
							if not aV._ExtUI_StandsRollButtons then
								aV._ExtUI_StandsRollButtons = _T
								bN:AddButton({
									Text = "Use Requiem Arrow",
									Description = "Uses a Requiem Arrow if holding an eligible stand",
									Callback = function()
										_tks(bM)
									end,
								})
								bN:AddButton({
									Text = "Store Stand To Free Slot",
									Description = "Moves current stand into an open Slot1-25",
									Callback = function()
										local ok, bO = bu.swapStandToSlot()
										bj("Stand Storage", ok and ("Swapped to " .. _ts(bO)) or _ts(bO), 3.5)
									end,
								})
								bN:AddButton({
									Text = "Recover Bugged Stand",
									Description = "Resets if stand equip is desynced",
									Callback = function()
										_tks(bu.tryRecoverStandMorph)
									end,
								})
							end
						end
						_tin(S.UnloadHooks, function()
							bx += 1
							by += 1
							bz += 1
						end)
					end
					local bx = {}
					local by = {}
					be.Pity = bx
					be.Evolutions = by
					do
						local bz = 0
						local bA = 0
						local bB = 0
						local bC = 0
						local bD = 0
						local bE = 0
						local bF = nil
						local bG = {}
						local bH = nil
						local bI = nil
						local bJ = {
							["Mysterious Arrow"] = { cost = 750, shopItem = "1x Mysterious Arrow" },
							["Rokakaka"] = { cost = 2500, shopItem = "1x Rokakaka" },
							["Rib Cage of The Saint's Corpse"] = {
								cost = 3500,
								shopItem = "1x Rib Cage of the Saint's Corpse",
							},
						}
						local function bK()
							return _mx(1, _tn(aV.SET_PityBuyBuffer) or 3)
						end
						local function bL()
							local bM = bK()
							local bN = _F
							local bO =
								{ { name = "Mysterious Arrow", minNeed = bM }, { name = "Rokakaka", minNeed = bM } }
							for _, bP in _ip(bO) do
								local bQ = bu.countItem(bP.name)
								local bR = bJ[bP.name]
								while bQ < bP.minNeed and bR and bu.getMoney() >= bR.cost and not S.Unloaded do
									bu.fireRE("PurchaseShopItem", { ItemName = bR.shopItem })
									bN = _T
									bQ += 1
									_tkw(0.28)
								end
							end
							if bN then
								bj("Pity Farm", "Restocked materials from shop. Resuming.", 2.5)
							end
							return bu.countItem("Mysterious Arrow") > 0 and bu.countItem("Rokakaka") > 0
						end
						local function bM()
							local bp = bu.getBackpack()
							if not bp then
								return
							end
							bu.unequipAllTools()
							_tkw(0.1)
							local bN = _F
							for _, bO in _ip(bp:GetChildren()) do
								if bO:IsA("Tool") and not bu.NON_SELLABLE_SET[bO.Name] then
									if
										bO.Name == "Gold Coin"
										or bO.Name == "Diamond"
										or bO.Name == "Quinton's Glove"
										or bO.Name == "Steel Ball"
										or bO.Name == "Stone Mask"
										or bO.Name == "Ancient Scroll"
									then
										bu.equipAndHoldItem(bO.Name)
										bu.fireDialogue("Merchant", "Dialogue5", "Option1")
										bN = _T
										_tkw(0.15)
									end
								end
							end
							if bN then
								bu.unequipAllTools()
							end
						end
						local function bN()
							local bO = bu.getPity()
							local bP = _tn(aV.MAIN_PityGoal) or 3.0
							local bQ = bP * 0.5
							local bR = bu.countItem("Mysterious Arrow")
							local bS = bu.countItem("Rokakaka")
							local bT = bu.countItem("Rib Cage of The Saint's Corpse")
							if aX.PityLabel and type(aX.PityLabel.SetText) == "function" then
								aX.PityLabel:SetText(_sf("Current Pity: %.2f%% | Goal: %.1f%%", bO, bP))
							end
							if bF and bF.Parent then
								if bG.Current then
									bG.Current.Text = _sf("Current Pity: %.2f%%", bO)
								end
								if bG.Half then
									bG.Half.Text = _sf("Half Pity: %.2f%%", bQ)
								end
								if bG.Wanted then
									bG.Wanted.Text = _sf("Pity Wanted: %.1f%%", bP)
								end
								if bG.Stock then
									bG.Stock.Text = _sf("Arrows %d · Rokakakas %d · Rib Cages %d", bR, bS, bT)
								end
							end
						end
						local function bO()
							if bF then
								_pc(function()
									bF:Destroy()
								end)
								bF = nil
								table.clear(bG)
							end
						end
						local function bP()
							bO()
							local bQ = bt()
							if not bQ then
								return
							end
							local sg = _iw("ScreenGui")
							sg.Name = "ZeroPityShower"
							sg.ResetOnSpawn = _F
							sg.DisplayOrder = 950
							sg.Parent = bQ
							local bR = _iw("Frame")
							bR.Size = _uo(265, 112)
							bR.Position = _un(0, 18, 0.5, -56)
							bR.BackgroundColor3 = _cr(18, 20, 26)
							bR.BackgroundTransparency = 0.12
							bR.BorderSizePixel = 0
							bR.Active = _T
							bR.Draggable = _T
							bR.Parent = sg
							local bS = _iw("UICorner")
							bS.CornerRadius = UDim.new(0, 8)
							bS.Parent = bR
							local bT = _iw("UIStroke")
							bT.Color = _cr(90, 175, 255)
							bT.Thickness = 1.2
							bT.Transparency = 0.3
							bT.Parent = bR
							local bU = _iw("UIPadding")
							bU.PaddingTop = UDim.new(0, 8)
							bU.PaddingLeft = UDim.new(0, 10)
							bU.PaddingRight = UDim.new(0, 10)
							bU.Parent = bR
							local bV = _iw("UIListLayout")
							bV.Padding = UDim.new(0, 3)
							bV.SortOrder = Enum.SortOrder.LayoutOrder
							bV.Parent = bR
							local function bW(bX, bY, bZ)
								local b0 = _iw("TextLabel")
								b0.Size = _un(1, 0, 0, 20)
								b0.BackgroundTransparency = 1
								b0.Font = Enum.Font.GothamSemibold
								b0.TextSize = 13
								b0.TextXAlignment = Enum.TextXAlignment.Left
								b0.TextColor3 = bZ or _cr(235, 240, 250)
								b0.Text = bY
								b0.LayoutOrder = bX
								b0.Parent = bR
								return b0
							end
							bG.Current = bW(1, "Current Pity: N/A", _cr(110, 220, 255))
							bG.Half = bW(2, "Half Pity: N/A", _cr(205, 212, 226))
							bG.Wanted = bW(3, "Pity Wanted: N/A", _cr(255, 210, 110))
							bG.Stock = bW(4, "Arrows - · Rokakakas - · Rib Cages -", _cr(175, 185, 200))
							bF = sg
							bN()
						end
						local function bQ(bR)
							aV.MAIN_DisplayPityHUD = bR == _T
							if bR then
								bP()
							else
								bO()
							end
						end
						local function bR()
							bz += 1
							bo("MAIN_EnablePityFarm", _F)
							if aS.clearConnection then
								aS.clearConnection("MAIN_EnablePityFarm")
							end
							local bS = bi()
							bS._zeroPityAutoBuy = { enabled = aV.MAIN_PityAutoBuyMaterials == _T, buffer = bK() }
							bN()
							bj("Pity Farm", "All pity farm flags reset.", 3)
						end
						local function bS(bT)
							bz += 1
							bo("MAIN_EnablePityFarm", _F)
							if aS.clearConnection then
								aS.clearConnection("MAIN_EnablePityFarm")
							end
							bu.endFarmFocus("PityFarm")
							if bT then
								bj("Pity Farm", bT, 4)
							end
						end
						local function bT()
							local bU = _tn(aV.MAIN_PityGoal) or 0
							if bU < 1 or bU > 10 then
								bS("Set a Pity Goal first (1-10).")
								return
							end
							local bV = bu.getPity()
							if bV >= bU then
								bS("Goal must exceed current pity (" .. _ts(bV) .. "%).")
								return
							end
							if aS.clearConnection then
								aS.clearConnection("MAIN_EnablePityFarm")
							end
							bz += 1
							local bW = bz
							aV.MAIN_EnablePityFarm = _T
							bu.beginFarmFocus("PityFarm")
							bj("Pity Farm", _sf("Farming pity up to %.1f%%...", bU), 3)
							_tks(function()
								local bX = 0
								local bY = _mx(10, _tn(aV.SET_PityRollRetryCap) or 680)
								while aV.MAIN_EnablePityFarm and bz == bW and not S.Unloaded do
									local bZ = bu.getPity()
									bN()
									if bZ >= bU then
										local b0 = "Pity Farm goal reached! Pity: " .. _ts(bZ) .. "%"
										bu.sendWebhook("Pity Goal Reached", b0, 65380)
										bS(b0)
										break
									end
									if bX >= bY then
										bS("Reached Pity Roll cap (" .. _ts(bY) .. "). Stopping.")
										break
									end
									if aV.MAIN_StopOnAnyShiny and bu.isShinyActive() then
										local b0 = bu.getStandSkin()
										bu.sendWebhook("Shiny While Pity Farming", "Got shiny: " .. b0, 16766720)
										bS("Got shiny! " .. b0)
										break
									end
									if aV.MAIN_PityAutoBuyMaterials then
										local b0 = bL()
										if not b0 then
											if aV.MAIN_EnableItemFarm then
												bS("Turn off Item Farm so Auto Pity can farm cash for materials.")
												break
											end
											bj(
												"Pity Farm",
												"Low on cash - farming & selling items to afford materials...",
												3
											)
											if aS.runItemFarmStep then
												aS.runItemFarmStep()
											end
											bM()
											_tkw(0.6)
											continue
										end
									end
									local ok, b0 = bw.performOneArrowRoll()
									if not ok then
										if aV.MAIN_HopModePity and aV.MAIN_HopModePity ~= "None" and aS.serverHop then
											bj("Pity Farm", _ts(b0) .. " Trying server hop...", 3)
											aS.serverHop(_ts(aV.MAIN_HopModePity))
											break
										else
											bS(b0)
											break
										end
									end
									bX += 1
									_tkw(0.45)
								end
								bu.endFarmFocus("PityFarm")
							end)
						end
						local function bU()
							if bH then
								_pc(function()
									bH:Destroy()
								end)
								bH = nil
								bI = nil
							end
						end
						local function bV()
							bU()
							local bW = bt()
							if not bW then
								return
							end
							local sg = _iw("ScreenGui")
							sg.Name = "ZeroAutoPrestigeOverlay"
							sg.IgnoreGuiInset = _T
							sg.DisplayOrder = 900
							sg.ResetOnSpawn = _F
							sg.Parent = bW
							local bg = _iw("Frame")
							bg.Size = _us(1, 1)
							bg.BackgroundColor3 = _cr(10, 12, 16)
							bg.BackgroundTransparency = 0.15
							bg.Parent = sg
							local bX = _iw("TextLabel")
							bX.Size = _un(1, 0, 0, 42)
							bX.Position = _un(0, 0, 0.42, 0)
							bX.BackgroundTransparency = 1
							bX.Font = Enum.Font.GothamBold
							bX.TextSize = 24
							bX.TextColor3 = _cr(115, 195, 255)
							bX.Text = "Katalyst Auto Prestige"
							bX.Parent = bg
							local bY = _iw("TextLabel")
							bY.Size = _un(1, 0, 0, 28)
							bY.Position = _un(0, 0, 0.48, 0)
							bY.BackgroundTransparency = 1
							bY.Font = Enum.Font.GothamMedium
							bY.TextSize = 15
							bY.TextColor3 = _cr(220, 225, 235)
							bY.Text = "Status: Running"
							bY.Parent = bg
							bH = sg
							bI = bY
						end
						local function bW(bX)
							if bI and bI.Parent then
								bI.Text = _ts(bX or "")
							end
						end
						local function bX(bY)
							bA += 1
							bo("AS_AutoPrestige", _F)
							if aS.clearConnection then
								aS.clearConnection("AS_AutoPrestige")
							end
							bu.endFarmFocus("AutoPrestige")
							bU()
							if bY then
								bj("Auto Prestige", bY, 4)
							end
						end
						local function bY()
							if aS.clearConnection then
								aS.clearConnection("AS_AutoPrestige")
							end
							bA += 1
							local bZ = bA
							aV.AS_AutoPrestige = _T
							bu.beginFarmFocus("AutoPrestige")
							if aV.AS_AutoPrestigeOverlay then
								bV()
							end
							bj("Auto Prestige", "Started.", 3)
							_tks(function()
								while aV.AS_AutoPrestige and bA == bZ and not S.Unloaded do
									local b0 = bu.getPrestige()
									local b1 = bu.getLevel()
									bW(_sf("Level %d | Prestige %d", b1, b0))
									if b0 >= 3 and b1 >= 50 then
										bu.sendWebhook(
											"Auto Prestige Complete",
											"Reached Max Prestige 3 & Level 50!",
											65380
										)
										bX("Max Prestige (3) & Level 50 reached!")
										break
									end
									local b2 = 35 + (b0 * 5)
									if b1 >= b2 and bu.getMoney() >= 5000 then
										bW("Firing prestige...")
										local b3 = b0
										bu.fireDialogue("Prestige Master Will", "Dialogue2", "Option1")
										_tkw(1.8)
										local b4 = bu.getPrestige()
										if b4 > b3 then
											local b5 = "Prestiged to " .. _ts(b4)
											bj("Auto Prestige", b5, 4)
											bu.sendWebhook("Auto Prestige Update", b5, 65380)
										end
									else
										if aS.collectLiveMobs and aS.fightTargetModel then
											local b3 = aS.collectLiveMobs()
											local b4 = (b1 >= 35 and "Dio")
												or (b1 >= 20 and "Vampire")
												or (b1 >= 15 and "Zombie Henchman")
												or (b1 >= 10 and "Corrupt Police")
												or "Thug"
											for _, b5 in _ip(b3) do
												if b5.Name:lower():find(b4:lower(), 1, _T) then
													aS.fightTargetModel(b5)
													break
												end
											end
										end
									end
									_tkw(0.25)
								end
								bu.endFarmFocus("AutoPrestige")
							end)
						end
						local function bZ(b0)
							bB += 1
							bo("AS_AutoTA4", _F)
							if aS.clearConnection then
								aS.clearConnection("AS_AutoTA4")
							end
							bu.endFarmFocus("AutoTusk")
							if b0 then
								bj("Auto Tusk", b0, 4)
							end
						end
						local function b0(b1)
							if b1 == "Tusk ACT 1" then
								return 1
							elseif b1 == "Tusk ACT 2" then
								return 2
							elseif b1 == "Tusk ACT 3" then
								return 3
							elseif b1 == "Tusk ACT 4" then
								return 4
							end
							return 0
						end
						local function b1()
							if aS.clearConnection then
								aS.clearConnection("AS_AutoTA4")
							end
							bB += 1
							local b2 = bB
							aV.AS_AutoTA4 = _T
							bu.beginFarmFocus("AutoTusk")
							local b3 = _ts(aV.AS_AutoTuskStopAt or "ACT 4")
							local b4 = _tn(b3:match("%d+")) or 4
							bj("Auto Tusk", "Started (target: " .. b3 .. ")", 3)
							_tks(function()
								local b5 = 0
								while aV.AS_AutoTA4 and bB == b2 and not S.Unloaded do
									local b6 = bu.getStandName()
									local b7 = b0(b6)
									if b7 >= b4 and b7 > 0 then
										local b8 = "Done: Tusk ACT " .. _ts(b7)
										bu.sendWebhook("Auto Tusk Complete", b8, 65380)
										bZ(b8)
										break
									end
									if b7 == 0 then
										b5 += 1
										if b5 > 80 then
											bZ("Could not roll Tusk ACT 1 within 80 tries.")
											break
										end
										bj("Auto Tusk", "Phase 1: rolling for Tusk ACT 1 (try " .. _ts(b5) .. ")", 2)
										local ok, b8 = bw.useOneRibCage()
										if not ok then
											bZ(b8 or "No Rib Cage")
											break
										end
									elseif b7 == 1 then
										if bu.getPrestige() < 1 then
											bZ("Need Prestige 1+ to evolve Tusk ACT 1 → ACT 2.")
											break
										end
										if bu.countItem("Left Arm") <= 0 then
											if bu.getMoney() >= 15000 then
												bu.fireRE(
													"PurchaseShopItem",
													{ ItemName = "1x Left Arm of the Saint's Corpse" }
												)
												_tkw(0.4)
											end
										end
										if bu.countItem("Left Arm") <= 0 then
											bZ("No Left Arm")
											break
										end
										bu.learnWorthiness(5)
										bj("Auto Tusk", "Phase 2: using Left Arm for Tusk ACT 2", 2.5)
										bu.useConsumableItem("Left Arm", "Left Arm of The Saint's Corpse", 4.5)
									elseif b7 == 2 then
										bu.learnWorthiness(5)
										bj("Auto Tusk", "Phase 3: Jesus dialogue for Tusk ACT 3", 2.5)
										if not bu.triggerNewDialogue("Jesus") then
											bu.fireDialogue("Jesus", "Dialogue2", "Option1")
										end
										_tkw(1.5)
									elseif b7 == 3 then
										if bu.countItem("Pelvis") <= 0 then
											if bu.getMoney() >= 45000 then
												bu.fireRE(
													"PurchaseShopItem",
													{ ItemName = "1x Pelvis of The Saint's Corpse" }
												)
												_tkw(0.4)
											end
										end
										if bu.countItem("Pelvis") <= 0 then
											bZ("No Pelvis")
											break
										end
										bu.learnWorthiness(5)
										bj("Auto Tusk", "Phase 4: using Pelvis for Tusk ACT 4", 2.5)
										bu.useConsumableItem("Pelvis", "Pelvis of The Saint's Corpse", 4.5)
									end
									_tkw(0.85)
								end
								bu.endFarmFocus("AutoTusk")
							end)
						end
						local function b2()
							local b3 = {
								"Dio's Plan",
								"Alpha Thugs",
								"Corrupt Police",
								"Zombie Henchman",
								"Vampire",
								"Green Baby",
							}
							for _, b4 in _ip(b3) do
								bu.fireDialogue("Pucci", b4, "Option1")
								_tkw(0.08)
							end
						end
						local function b3()
							bu.fireDialogue("Green Baby", "Dialogue2", "Option1")
							bu.fireDialogue("Pucci", "MIH12", "Option1")
							bu.fireDialogue("Pucci", "MIH6", "Option1")
							if bu.getStandName() == "C-Moon" and bu.countItem("Dio's Bone") <= 0 then
								bu.fireDialogue("Path to Heaven", "Dialogue8", "Option1")
							end
							bu.fireDialogue("Heaven Ascension DEO Quest", "Dialogue5", "Option1")
							bu.fireDialogue("Pucci", "MIH9", "Option1")
						end
						local function b4()
							local b5 = {}
							if not a9 then
								return b5
							end
							local b6 = a9:FindFirstChildOfClass("PlayerGui")
							local b7 = b6 and b6:FindFirstChild("HUD")
							local b8 = b7 and b7:FindFirstChild("Main")
							local b9 = b8 and b8:FindFirstChild("Frames")
							local b_ = b9 and b9:FindFirstChild("Quest")
							if b_ then
								for _, ca in _ip(b_:GetDescendants()) do
									if ca:IsA("TextLabel") and #ca.Text > 0 then
										b5[ca.Text] = _T
									end
								end
							end
							local ca = a9:FindFirstChild("CurrentQuest", _T)
							if ca and ca:IsA("ValueBase") then
								b5[_ts(ca.Value)] = _T
							end
							return b5
						end
						local function b5(b6)
							bC += 1
							bo("MAIN_EnableAutoMIH", _F)
							if aS.clearConnection then
								aS.clearConnection("MAIN_EnableAutoMIH")
							end
							bu.endFarmFocus("AutoMIH")
							if b6 then
								bj("Auto MIH", b6, 4)
							end
						end
						local function b6()
							if aS.clearConnection then
								aS.clearConnection("MAIN_EnableAutoMIH")
							end
							bC += 1
							local b7 = bC
							aV.MAIN_EnableAutoMIH = _T
							bu.beginFarmFocus("AutoMIH")
							bj("Auto MIH", "Started!", 3)
							_tks(function()
								local b8 = {
									{ quest = "Defeat 30 Thugs (Dio's Plan)", mob = "Thug" },
									{ quest = "Defeat 25 Alpha Thugs (Dio's Plan)", mob = "Alpha Thug" },
									{ quest = "Defeat 20 Corrupt Police (Dio's Plan)", mob = "Corrupt Police" },
									{ quest = "Defeat 15 Zombie Henchman (Dio's Plan)", mob = "Zombie Henchman" },
									{ quest = "Defeat 10 Vampires (Dio's Plan)", mob = "Vampire" },
								}
								while aV.MAIN_EnableAutoMIH and bC == b7 and not S.Unloaded do
									local b9 = bu.getStandName()
									if b9 == "Made in Heaven" then
										bu.sendWebhook("Auto MIH Complete", "Made in Heaven obtained!", 65380)
										b5("Made in Heaven obtained!")
										break
									end
									if b9 == "Whitesnake" then
										if bu.countItem("Green Baby") > 0 then
											bu.learnWorthiness(5)
											bu.useConsumableItem("Green Baby", "Green Baby", 4.5)
										else
											bu.tryRecoverStandMorph()
											b2()
											b3()
											local b_ = b4()
											local ca = _F
											if aS.collectLiveMobs and aS.fightTargetModel then
												local cb = aS.collectLiveMobs()
												for _, qt in _ip(b8) do
													if b_[qt.quest] then
														for _, ce in _ip(cb) do
															if ce.Name:lower():find(qt.mob:lower(), 1, _T) then
																aS.fightTargetModel(ce)
																ca = _T
																break
															end
														end
														if ca then
															break
														end
													end
												end
											end
										end
									elseif b9 == "C-Moon" then
										b3()
										if bu.countItem("Dio's Bone") > 0 then
											bu.learnWorthiness(5)
											bu.useConsumableItem("Dio's Bone", "Dio's Bone", 4.0)
											bu.fireDialogue("Pucci", "MIH9", "Option1")
										elseif aS.collectLiveMobs and aS.fightTargetModel then
											for _, b_ in _ip(aS.collectLiveMobs()) do
												if b_.Name == "Heaven Ascension Dio" or b_.Name == "Jotaro Kujo" then
													aS.fightTargetModel(b_)
													break
												end
											end
										end
									else
										b3()
									end
									_tkw(0.35)
								end
								bu.endFarmFocus("AutoMIH")
							end)
						end
						local function b7(b8)
							local b9 = bu.getCharacter(b8)
							local b_ = bu.getSpecName(b8)
							local ca = bu.getStandName(b8)
							if b_:lower():find("hamon", 1, _T) then
								return "hamon"
							end
							if b9 and b9:FindFirstChild("Hamon") then
								return "hamon"
							end
							if bu.JOESTAR_STANDS[ca] then
								return "joestar"
							end
							return "none"
						end
						local function b8()
							local b9 = {}
							for _, b_ in _ip(a0:GetPlayers()) do
								if b_ ~= a9 and bu.isModelAlive(bu.getCharacter(b_)) then
									local ca = b7(b_)
									if ca == "hamon" then
										_tin(b9, b_)
									end
								end
							end
							return b9
						end
						local function b9(b_)
							bD += 1
							bo("LF_AutoSTW", _F)
							bi().__zeroAutoStwActive = _F
							if aS.clearConnection then
								aS.clearConnection("LF_AutoSTW")
							end
							bu.endFarmFocus("AutoSTW")
							if b_ then
								bj("Auto STW", b_, 4)
							end
						end
						local function b_()
							if bu.getStandName() ~= "The World" and bu.getStandName() ~= "Shadow The World" then
								b9("You need The World equipped to start Auto STW.")
								return
							end
							local ca = bu.findTool("DIO's Headband", _T) or bu.findTool("DIOs Headband", _T)
							if not ca then
								b9("You need DIO's Headband in your inventory.")
								return
							end
							if aS.clearConnection then
								aS.clearConnection("LF_AutoSTW")
							end
							bD += 1
							local cb = bD
							aV.LF_AutoSTW = _T
							bi().__zeroAutoStwActive = _T
							bu.beginFarmFocus("AutoSTW")
							bj("Auto STW", "Started. Targeting Jonathan/Joseph Hamon users.", 3.5)
							_tks(function()
								local ce = bi()
								local ci = 0
								local cj = 0
								while aV.LF_AutoSTW and bD == cb and not S.Unloaded do
									if bu.getStandName() == "Shadow The World" then
										b9("Completed: STW unlocked. Stopping.")
										break
									end
									if ci < 20 then
										local ck = b8()
										if #ck == 0 then
											bj("Auto STW", "No Jonathan/Joseph Hamon users found", 3)
											if aS.serverHop then
												aS.serverHop(aV.HopTo or "Fullest")
											end
											break
										end
										local cl = ck[1]
										local cm = bu.getCharacter(cl)
										if cm and aS.fightTargetModel then
											aS.fightTargetModel(cm)
											if not bu.isModelAlive(cm) then
												ci += 1
												if ci == 20 then
													bj(
														"Auto STW",
														"Phase 1 (20 Hamon) done. Talking to Enya for Joestar quest.",
														3.5
													)
												end
											end
										end
									elseif cj < 15 then
										bu.fireDialogue("Enya the Hag", "Dialogue2", "Option1")
										local ck = nil
										for _, cl in _ip(a0:GetPlayers()) do
											if
												cl ~= a9
												and bu.isModelAlive(bu.getCharacter(cl))
												and b7(cl) == "joestar"
											then
												ck = cl
												break
											end
										end
										if ck and aS.fightTargetModel then
											local cl = bu.getCharacter(ck)
											aS.fightTargetModel(cl)
											if cl and not bu.isModelAlive(cl) then
												cj += 1
											end
										end
									else
										bj("Auto STW", "Phase 2 done: closing Enya dialogue", 3)
										bu.fireDialogue("Enya the Hag", "Dialogue2", "Option1")
										_tkw(1.2)
									end
									_tkw(0.25)
								end
								ce.__zeroAutoStwActive = _F
								bu.endFarmFocus("AutoSTW")
							end)
						end
						local function ca(cb)
							bE += 1
							bo("AS_AutoWRFarm", _F)
							bu.endFarmFocus("AutoWR")
							if cb then
								bj("Auto WR", cb, 4)
							end
						end
						local function cb()
							bE += 1
							local ce = bE
							aV.AS_AutoWRFarm = _T
							bu.beginFarmFocus("AutoWR")
							bj("Auto WR", "Started Weather Report disc farm.", 3)
							_tks(function()
								while aV.AS_AutoWRFarm and bE == ce and not S.Unloaded do
									local ci = bu.countItem("Weather Report's Disc")
									local cj = _mx(1, _tn(aV.AS_WRDiscCap) or 5)
									if ci >= cj then
										ca("WR Disc slots full (" .. _ts(ci) .. "/" .. _ts(cj) .. ").")
										break
									end
									if aV.AS_AutoWRRefillRokas and bu.countItem("Rokakaka") <= 0 then
										local ck = _mx(1, _tn(aV.AS_AutoWRRokaAmount) or 5)
										for _ = 1, ck do
											if bu.getMoney() >= 2500 then
												bu.fireRE("PurchaseShopItem", { ItemName = "1x Rokakaka" })
												_tkw(0.25)
											else
												break
											end
										end
									end
									if ci > 0 and bu.getStandName() ~= "Weather Report" then
										bu.learnWorthiness(5)
										bu.useConsumableItem("Weather Report's Disc", "Weather Report's Disc", 4.0)
									else
										if aS.collectSpawnedItems and aS.teleportTo then
											for _, ck in _ip(aS.collectSpawnedItems()) do
												if ck.Name:lower():find("weather report", 1, _T) then
													aS.teleportTo(ck.Part)
													_tkw(0.25)
													br(ck.Prompt)
													break
												end
											end
										end
									end
									_tkw(1.0)
								end
								bu.endFarmFocus("AutoWR")
							end)
						end
						bx.stockUpMaterials = bL
						bx.sellSpareFarmingLoot = bM
						bx.createPityHud = bP
						bx.destroyPityHud = bO
						bx.updatePityHud = bN
						bx.setPityHudVisible = bQ
						bx.resetPityFlags = bR
						bx.startPityFarm = bT
						bx.stopPityFarm = bS
						by.startAutoPrestige = bY
						by.stopAutoPrestige = bX
						by.startAutoTusk = b1
						by.stopAutoTusk = bZ
						by.firePucciDialogues = b2
						by.fireMIHDialogues = b3
						by.startAutoMIH = b6
						by.stopAutoMIH = b5
						by.scanHamonUsers = b8
						by.startAutoSTW = b_
						by.stopAutoSTW = b9
						by.startAutoWR = cb
						by.stopAutoWR = ca
						if ba then
							local ce = ba:AddGroupbox("Pity HUD, Retries & Webhooks", "gauge")
							if bl("MAIN_PityGoal") then
								ce:AddSlider("MAIN_PityGoal", {
									Text = "Pity Goal (%)",
									Default = 3.0,
									Min = 1.0,
									Max = 10.0,
									Decimals = 1,
									Suffix = "%",
									Callback = function(v)
										aV.MAIN_PityGoal = _tn(v) or 3.0
										bN()
									end,
								})
							end
							if bl("MAIN_EnablePityFarm") then
								ce:AddToggle("MAIN_EnablePityFarm", {
									Text = "Pity Farm",
									Description = "Builds your pity up to the goal",
									Default = _F,
									Callback = function(ci)
										if ci then
											bT()
										else
											bS("Stopped.")
										end
									end,
								})
							end
							if bl("MAIN_PityAutoBuyMaterials") then
								ce:AddToggle("MAIN_PityAutoBuyMaterials", {
									Text = "Auto Buy Materials",
									Default = _F,
									Callback = function(v)
										aV.MAIN_PityAutoBuyMaterials = v == _T
									end,
								})
							end
							if bl("MAIN_DisplayPityHUD") then
								ce:AddToggle("MAIN_DisplayPityHUD", {
									Text = "Pity HUD",
									Description = "Shows your pity on screen",
									Default = _F,
									Callback = function(v)
										bQ(v)
									end,
								})
							end
							if bl("MAIN_HopModePity") then
								ce:AddDropdown("MAIN_HopModePity", {
									Text = "Pity Hop Mode",
									Description = "Hops servers between pity runs",
									Values = { "None", "Smallest", "Fullest", "Lowest Ping" },
									Default = "Smallest",
									Callback = function(v)
										aV.MAIN_HopModePity = _ts(v or "Smallest")
									end,
								})
							end
							if bl("SET_PityRollRetryCap") then
								ce:AddSlider("SET_PityRollRetryCap", {
									Text = "Pity Rolls",
									Description = "Most rolls before it gives up",
									Default = 680,
									Min = 50,
									Max = 1000,
									Decimals = 0,
									Callback = function(v)
										aV.SET_PityRollRetryCap = _tn(v) or 680
									end,
								})
							end
							if bl("SET_PityBuyBuffer") then
								ce:AddSlider("SET_PityBuyBuffer", {
									Text = "Stock Buffer",
									Description = "Spare materials it keeps",
									Default = 3,
									Min = 1,
									Max = 10,
									Decimals = 0,
									Callback = function(v)
										aV.SET_PityBuyBuffer = _tn(v) or 3
									end,
								})
							end
							local ci = ba:AddGroupbox("Weather Report & Prestige Webhook", "cloud-lightning")
							if bl("AS_AutoPrestige") then
								ci:AddToggle("AS_AutoPrestige", {
									Text = "Auto Prestige",
									Description = "Levels up and prestiges for you",
									Default = _F,
									Callback = function(cj)
										if cj then
											bY()
										else
											bX("Stopped.")
										end
									end,
								})
							end
							if bl("AS_AutoPrestigeOverlay") then
								ci:AddToggle("AS_AutoPrestigeOverlay", {
									Text = "AFK Prestige Overlay",
									Description = "Blanks the world for AFK farming",
									Default = _F,
									Callback = function(v)
										aV.AS_AutoPrestigeOverlay = v == _T
										if not v then
											bU()
										elseif aV.AS_AutoPrestige then
											bV()
										end
									end,
								})
							end
							if bl("SET_WebhookEnabled") then
								ci:AddToggle("SET_WebhookEnabled", {
									Text = "Discord Webhook",
									Description = "Discord Webhook for Auto Prestige Updates",
									Default = _F,
									Callback = function(v)
										aV.SET_WebhookEnabled = v == _T
									end,
								})
							end
							if bl("SET_WebhookURL") then
								ci:AddInput("SET_WebhookURL", {
									Text = "Webhook URL",
									Placeholder = "Your Discord webhook link",
									Callback = function(v)
										aV.SET_WebhookURL = _ts(v or "")
									end,
								})
							end
							if bl("SET_WebhookPingUserId") then
								ci:AddInput("SET_WebhookPingUserId", {
									Text = "Discord User ID",
									Placeholder = "Optional user ID to ping",
									Callback = function(v)
										aV.SET_WebhookPingUserId = _ts(v or "")
									end,
								})
							end
							if bl("AS_AutoTuskStopAt") then
								ci:AddDropdown("AS_AutoTuskStopAt", {
									Text = "Tusk Target Act",
									Values = { "ACT 1", "ACT 2", "ACT 3", "ACT 4" },
									Default = "ACT 4",
									Callback = function(v)
										aV.AS_AutoTuskStopAt = _ts(v or "ACT 4")
									end,
								})
							end
							if bl("AS_AutoTA4") then
								ci:AddToggle("AS_AutoTA4", {
									Text = "Auto Tusk",
									Description = "Rolls Tusk and evolves it to ACT 4",
									Default = _F,
									Callback = function(cj)
										if cj then
											b1()
										else
											bZ("Stopped.")
										end
									end,
								})
							end
							if bl("MAIN_EnableAutoMIH") then
								ci:AddToggle("MAIN_EnableAutoMIH", {
									Text = "Auto MIH",
									Description = "Gets you Made in Heaven",
									Default = _F,
									Callback = function(cj)
										if cj then
											b6()
										else
											b5("Stopped.")
										end
									end,
								})
							end
							if bl("LF_AutoSTW") then
								ci:AddToggle("LF_AutoSTW", {
									Text = "Auto STW",
									Description = "Automates Shadow The World unlock steps",
									Default = _F,
									Callback = function(cj)
										if cj then
											b_()
										else
											b9("Stopped.")
										end
									end,
								})
							end
							if bl("AS_AutoWRFarm") then
								ci:AddToggle("AS_AutoWRFarm", {
									Text = "Auto WR Farm",
									Description = "Farms and uses Weather Report discs",
									Default = _F,
									Callback = function(cj)
										if cj then
											cb()
										else
											ca("Stopped.")
										end
									end,
								})
							end
							if bl("AS_AutoWRRefillRokas") then
								ci:AddToggle("AS_AutoWRRefillRokas", {
									Text = "Refill Rokakakas (WR)",
									Description = "Buys Rokakakas when you run out",
									Default = _F,
									Callback = function(v)
										aV.AS_AutoWRRefillRokas = v == _T
									end,
								})
							end
							if bl("AS_AutoWRRokaAmount") then
								ci:AddSlider("AS_AutoWRRokaAmount", {
									Text = "WR Roka Buy Amount",
									Description = "How many Rokakakas it buys",
									Default = 5,
									Min = 1,
									Max = 25,
									Decimals = 0,
									Callback = function(v)
										aV.AS_AutoWRRokaAmount = _tn(v) or 5
									end,
								})
							end
							if bl("AS_WRDiscCap") then
								ci:AddSlider("AS_WRDiscCap", {
									Text = "WR Disc Cap",
									Default = 5,
									Min = 1,
									Max = 20,
									Decimals = 0,
									Callback = function(v)
										aV.AS_WRDiscCap = _tn(v) or 5
									end,
								})
							end
							if not aV._ExtUI_StandsPityButtons then
								aV._ExtUI_StandsPityButtons = _T
								ci:AddButton({
									Text = "Scan Hamon Users",
									Description = "Finds Hamon users in the server",
									Callback = function()
										local cj = b8()
										if #cj == 0 then
											bj("Auto STW", "No Jonathan/Joseph Hamon users found", 3.5)
										else
											local ck = {}
											for _, p in _ip(cj) do
												_tin(ck, p.Name)
											end
											bj("Auto STW", "Hamon user found: " .. _tcc(ck, ", "), 4)
										end
									end,
								})
								ci:AddButton({
									Text = "Fire Pucci Dialogues",
									Description = "Pucci's Made in Heaven dialogue",
									Callback = function()
										_tks(function()
											b2()
											b3()
											bj("MIH Dialogues", "Pucci dialogues fired.", 3)
										end)
									end,
								})
							end
						end
						_tin(S.UnloadHooks, function()
							bz += 1
							bA += 1
							bB += 1
							bC += 1
							bD += 1
							bE += 1
							bO()
							bU()
							bi().__zeroAutoStwActive = _F
						end)
					end
					local bz = {}
					be.Shop = bz
					do
						local bA = 0
						local bB = 0
						local bC = {
							{ npc = "#1", dlg = "Dialogue2" },
							{ npc = "#1", dlg = "Dialogue6" },
							{ npc = "#1", dlg = "Dialogue6" },
							{ npc = "#2", dlg = "Dialogue3" },
							{ npc = "#3", dlg = "Dialogue3" },
							{ npc = "#3", dlg = "Dialogue3" },
							{ npc = "#3", dlg = "Dialogue6" },
							{ npc = "#4", dlg = "Dialogue3" },
							{ npc = "#5", dlg = "Dialogue5" },
							{ npc = "#6", dlg = "Dialogue5" },
							{ npc = "#7", dlg = "Dialogue5" },
							{ npc = "#8", dlg = "Dialogue4" },
							{ npc = "#9", dlg = "Dialogue7" },
							{ npc = "#10", dlg = "Dialogue6" },
							{ npc = "#11", dlg = "Dialogue8" },
							{ npc = "#11", dlg = "Dialogue11" },
							{ npc = "#12", dlg = "Dialogue3" },
							{ npc = "#14", dlg = "Dialogue2" },
						}
						local bD = {
							{
								Label = "1x Rokakaka ($2,500)",
								RemoteName = "1x Rokakaka",
								Cost = 2500,
								Msg = "Rokakaka purchased!",
							},
							{
								Label = "1x Pure Rokakaka ($4,000)",
								RemoteName = "1x Pure Rokakaka",
								Cost = 4000,
								Msg = "Pure Rokakaka purchased!",
							},
							{
								Label = "1x Rib Cage ($3,500)",
								RemoteName = "1x Rib Cage of the Saint's Corpse",
								Cost = 3500,
								Msg = "Rib Cage purchased!",
							},
							{
								Label = "1x Mysterious Arrow ($750)",
								RemoteName = "1x Mysterious Arrow",
								Cost = 750,
								Msg = "Mysterious Arrow purchased!",
							},
							{
								Label = "1x DIO's Diary ($20,000)",
								RemoteName = "1x DIO's Diary",
								Cost = 20000,
								Msg = "DIO's Diary purchased!",
							},
							{
								Label = "1x Left Arm ($15,000)",
								RemoteName = "1x Left Arm of the Saint's Corpse",
								Cost = 15000,
								Msg = "Left Arm purchased!",
							},
							{
								Label = "1x Pelvis ($45,000)",
								RemoteName = "1x Pelvis of The Saint's Corpse",
								Cost = 45000,
								Msg = "Pelvis purchased!",
							},
							{
								Label = "1x Lucky Arrow ($75,000)",
								RemoteName = "1x Lucky Arrow",
								Cost = 75000,
								Msg = "Lucky Arrow purchased!",
							},
						}
						local bE = {
							"Boxing (Quinton's Glove + $10,000)",
							"Boxing Gloves ($1,000, requires Boxing Style)",
							"Hamon (Caesar's Headband / Clackers / Zeppeli's Hat + $10,000)",
							"Vampire (Stone Mask + $10,000)",
							"Sword Style (Ancient Scroll + $10,000)",
							"Pluck (requires Sword Style)",
							"Spin (Steel Ball + $10,000)",
						}
						local function bF()
							for _, bG in _ip(bC) do
								bu.fireDialogue("Storyline " .. bG.npc, bG.dlg, "Option1")
								_tkw(0.05)
							end
							bj("Storylines", "Skipping Storyline #1 through #14", 3)
						end
						local function bG()
							local nd = a1:FindFirstChild("NewDialogue")
							if nd then
								local bH = nd:FindFirstChild("Jotaro.")
									or nd:FindFirstChild("Jotaro")
									or nd:FindFirstChild("Jotaro Kujo")
								if bH then
									bu.fireRE("PromptTriggered", bH)
								end
							end
							bj("Dialogues", "Skipping Jotaro Dialogue...", 3)
							_tks(function()
								local bH = a9 and a9:FindFirstChildOfClass("PlayerGui")
								if not bH then
									return
								end
								for _ = 1, 40 do
									local bI = bH:FindFirstChild("DialogueGui")
									local bJ = bI and bI:FindFirstChild("Frame")
									if bJ then
										local bK = bJ:FindFirstChild("ClickContinue")
										if bK and bK:FindFirstChild("MouseButton1Click") then
											bq(bK.MouseButton1Click)
										elseif bK and bK.MouseButton1Click then
											bq(bK.MouseButton1Click)
										end
										local bL = bJ:FindFirstChild("Options")
										local bM = bL and bL:FindFirstChild("Option1")
										local bN = bM and bM:FindFirstChild("TextButton")
										if bN and bN.MouseButton1Click then
											bq(bN.MouseButton1Click)
										end
									end
									_tkw(0.1)
								end
							end)
						end
						local function bH(bI)
							local bJ = _ts(bI or aV.NPC_ShopItem or "")
							for _, bK in _ip(bD) do
								if bK.Label == bJ or bK.RemoteName == bJ or bK.Label:find(bJ, 1, _T) then
									if bu.getMoney() < bK.Cost then
										bj("Shop", "Need $" .. _ts(bK.Cost) .. "!", 3)
										return _F
									end
									bu.fireRE("PurchaseShopItem", { ItemName = bK.RemoteName })
									bj("Shop", bK.Msg, 3)
									return _T
								end
							end
							bu.fireRE("PurchaseShopItem", { ItemName = bJ })
							return _T
						end
						local function bI(bJ)
							local bK = _ts(bJ or aV.NPC_Style or "")
							local bL = bu.getMoney()
							if bK:find("Boxing Gloves", 1, _T) then
								if bL < 1000 then
									bj("Specs", "Need $1,000!", 3)
									return _F
								end
								bu.fireDialogue("Boxing Gloves", "Dialogue1", "Option1")
								bj("Specs", "Boxing Gloves purchased!", 3)
								return _T
							elseif bK:find("Boxing", 1, _T) then
								if not bu.findTool("Quinton's Glove", _T) or bL < 10000 then
									bj("Specs", "Need Quinton's Glove and $10,000!", 3)
									return _F
								end
								bu.fireDialogue("Quinton", "Dialogue2", "Option1")
								bj("Specs", "Boxing purchased!", 3)
								return _T
							elseif bK:find("Vampire", 1, _T) then
								if not bu.findTool("Stone Mask", _T) or bL < 10000 then
									bj("Specs", "Need a Stone Mask and $10,000!", 3)
									return _F
								end
								bu.fireDialogue("Elder Vampire Roomy", "Dialogue5", "Option1")
								bj("Specs", "Vampire purchased!", 3)
								return _T
							elseif bK:find("Sword Style", 1, _T) then
								if not bu.findTool("Ancient Scroll", _T) or bL < 10000 then
									bj("Specs", "Need an Ancient Scroll and $10,000!", 3)
									return _F
								end
								bu.fireDialogue("Uzurashi", "Dialogue5", "Option1")
								bj("Specs", "Sword Style purchased!", 3)
								return _T
							elseif bK:find("Pluck", 1, _T) then
								local bM = bu.getSpecName()
								if not bM:lower():find("sword", 1, _T) then
									bj("Specs", "Need the Sword fighting style first!", 3)
									return _F
								end
								bu.fireDialogue("Uzurashi", "Dialogue2", "Option1")
								bj("Specs", "Pluck purchased!", 3)
								return _T
							elseif bK:find("Spin", 1, _T) then
								if not bu.findTool("Steel Ball", _T) or bL < 10000 then
									bj("Specs", "Need a Steel Ball and $10,000!", 3)
									return _F
								end
								bu.fireDialogue("Gyro", "Dialogue2", "Option1")
								bj("Specs", "Spin purchased!", 3)
								return _T
							elseif bK:find("Hamon", 1, _T) then
								if bu.getSpecName():lower():find("hamon", 1, _T) then
									bj("Specs", "You already have Hamon!", 3)
									return _F
								end
								if bL < 10000 then
									bj("Specs", "Need $10,000 for Hamon", 3)
									return _F
								end
								local bM = bu.findTool("Caesar's Headband", _T)
									or bu.findTool("Clackers", _T)
									or bu.findTool("Zeppeli's Hat", _T)
									or bu.findTool("Zeppeli's Headband", _T)
								if not bM then
									bj("Specs", "Need Caesar's Headband / Clackers / Zeppeli's Hat!", 3.5)
									return _F
								end
								bu.fireDialogue("Jonathan Joestar", "Dialogue2", "Option1")
								bu.fireDialogue("Joseph Joestar", "Dialogue2", "Option1")
								bj("Specs", "Hamon style purchased!", 3)
								return _T
							end
							return _F
						end
						local function bJ()
							bu.unequipAllTools()
							_tkw(0.08)
							if bu.findTool("Gold Coin", _T) then
								bu.equipAndHoldItem("Gold Coin")
							end
							bu.fireDialogue("Merchant", "Dialogue5", "Option1")
							bu.unequipAllTools()
							bj("Shop", "Gold Coins sold.", 3)
						end
						local function bK()
							local bp = bu.getBackpack()
							if not bp then
								return 0
							end
							bu.unequipAllTools()
							_tkw(0.12)
							local bL = 0
							for _, bM in _ip(bp:GetChildren()) do
								if bM:IsA("Tool") and not bu.NON_SELLABLE_SET[bM.Name] then
									if bu.ITEM_CAPS[bM.Name] ~= nil then
										bu.equipAndHoldItem(bM.Name)
										bu.fireDialogue("Merchant", "Dialogue5", "Option1")
										bL += 1
										_tkw(0.14)
									end
								end
							end
							bu.unequipAllTools()
							bj("Shop", "Sold " .. _ts(bL) .. " inventory stack(s).", 3)
							return bL
						end
						local function bL()
							if aS.clearConnection then
								aS.clearConnection("MISC_AutoGamble")
							end
							bA += 1
							local bM = bA
							aV.MISC_AutoGamble = _T
							bj("Auto Gamble", "Auto Gamble enabled.", 2.5)
							_tks(function()
								while aV.MISC_AutoGamble and bA == bM and not S.Unloaded do
									if bu.getMoney() >= 1500 and bu.countItem("Gold Coin") > 0 then
										bu.fireDialogue("Item Machine", "Dialogue2", "Option1")
									end
									_tkw(0.5)
								end
							end)
						end
						local function bM()
							bA += 1
							bo("MISC_AutoGamble", _F)
							if aS.clearConnection then
								aS.clearConnection("MISC_AutoGamble")
							end
							bj("Auto Gamble", "Auto Gamble disabled.", 2.5)
						end
						local function bN()
							if aS.clearConnection then
								aS.clearConnection("MAIN_AutoBuyLuckyArrow")
							end
							bB += 1
							local bO = bB
							aV.MAIN_AutoBuyLuckyArrow = _T
							bj("Shop", "Auto Buy Lucky Arrow enabled.", 2.5)
							_tks(function()
								while aV.MAIN_AutoBuyLuckyArrow and bB == bO and not S.Unloaded do
									if bu.getMoney() >= 75000 then
										bu.fireRE("PurchaseShopItem", { ItemName = "1x Lucky Arrow" })
									end
									_tkw(3.5)
								end
							end)
						end
						local function bO()
							bB += 1
							bo("MAIN_AutoBuyLuckyArrow", _F)
							if aS.clearConnection then
								aS.clearConnection("MAIN_AutoBuyLuckyArrow")
							end
							bj("Shop", "Auto Buy Lucky Arrow disabled.", 2.5)
						end
						local function bP()
							local ok = bu.triggerNewDialogue("Halloween Event")
							if ok then
								bj("Dialogues", "Halloween Event opened.", 3)
							else
								bj("Dialogues", "Halloween Event dialogue not available.", 3)
							end
							return ok
						end
						bz.STORYLINE_SEQUENCE = bC
						bz.SHOP_CATALOG = bD
						bz.SPEC_NAMES = bE
						bz.skipAllStorylines = bF
						bz.skipJotaroDialogue = bG
						bz.purchaseShopItem = bH
						bz.purchaseSpec = bI
						bz.sellGoldCoins = bJ
						bz.sellInventory = bK
						bz.startAutoGamble = bL
						bz.stopAutoGamble = bM
						bz.startAutoBuyLuckyArrow = bN
						bz.stopAutoBuyLuckyArrow = bO
						bz.triggerHalloweenEvent = bP
						if bc then
							local bQ = bc:AddGroupbox("Spec Vendors, Presets & Dialogues", "award")
							if bl("NPC_Style") then
								bQ:AddDropdown("NPC_Style", {
									Text = "Fighting Style / Spec",
									Values = bE,
									Default = bE[1],
									Callback = function(v)
										aV.NPC_Style = _ts(v or bE[1])
									end,
								})
							end
							if bl("NPC_ShopItem") then
								local bR = {}
								for _, bS in _ip(bD) do
									_tin(bR, bS.Label)
								end
								bQ:AddDropdown("NPC_ShopItem", {
									Text = "Shop Item",
									Values = bR,
									Default = bR[1],
									Callback = function(v)
										aV.NPC_ShopItem = _ts(v or bR[1])
									end,
								})
							end
							if bl("MAIN_AutoBuyLuckyArrow") then
								bQ:AddToggle("MAIN_AutoBuyLuckyArrow", {
									Text = "Auto Buy Lucky Arrow",
									Description = "Buys Lucky Arrows once you have $75,000",
									Default = _F,
									Callback = function(bR)
										if bR then
											bN()
										else
											bO()
										end
									end,
								})
							end
							if bl("MISC_AutoGamble") then
								bQ:AddToggle("MISC_AutoGamble", {
									Text = "Auto Gamble",
									Description = "Gambles Gold Coins at the Item Machine",
									Default = _F,
									Callback = function(bR)
										if bR then
											bL()
										else
											bM()
										end
									end,
								})
							end
							if bl("DLG_FinishNpc") then
								bQ:AddInput("DLG_FinishNpc", {
									Text = "NPC Dialogue Name",
									Placeholder = "Exact NPC name...",
									Callback = function(v)
										aV.DLG_FinishNpc = _ts(v or "")
									end,
								})
							end
							if not aV._ExtUI_NpcShopButtons then
								aV._ExtUI_NpcShopButtons = _T
								bQ:AddButton({
									Text = "Buy Selected Spec",
									Description = "Purchases the chosen fighting style",
									Callback = function()
										bI(aV.NPC_Style)
									end,
								})
								bQ:AddButton({
									Text = "Learn Hamon Breathing",
									Description = "Learns Hamon Breathing",
									Callback = function()
										bu.learnSkill("Hamon Breathing", "Spec")
										bj("Skills", "Hamon Breathing learned.", 3)
									end,
								})
								bQ:AddButton({
									Text = "Learn Destructive Power",
									Description = "Learns every Destructive Power skill",
									Callback = function()
										local n = bu.learnAllDestructivePower()
										bj("Skills", "Learned " .. _ts(n) .. " Destructive Power node(s).", 3)
									end,
								})
								bQ:AddButton({
									Text = "Sell Inventory",
									Description = "Sells everything you can sell",
									Callback = function()
										_tks(bK)
									end,
								})
								bQ:AddButton({
									Text = "Skip Jotaro Dialogue",
									Description = "Skips Jotaro's dialogue",
									Callback = function()
										bG()
									end,
								})
								bQ:AddButton({
									Text = "Fire All Storylines (#1-#14)",
									Description = "Runs every storyline dialogue",
									Callback = function()
										_tks(bF)
									end,
								})
								bQ:AddButton({
									Text = "Trigger Halloween Event",
									Description = "Opens Halloween Event dialogue",
									Callback = function()
										bP()
									end,
								})
							end
						end
						_tin(S.UnloadHooks, function()
							bA += 1
							bB += 1
						end)
					end
					local bA = {}
					be.Combat = bA
					do
						local bB = {
							LastBlock = 0,
							BlockProcsUntil = 0,
							BlockActions = _F,
							IsRagdolled = _F,
							CurrentlyBlocking = _F,
							AnimConns = {},
							RagdollConns = {},
							ProjConn = nil,
						}
						local bC = {
							["rbxassetid://7217913060"] = { def = 0.2 },
							["rbxassetid://4725629903"] = { def = 0.2 },
							["rbxassetid://6032844827"] = { def = 0.2 },
							["rbxassetid://163619849"] = { def = 0.2 },
							["rbxassetid://7217914447"] = {
								def = 0.2,
								chckfunc = function(bD)
									local bE = bD and bD:FindFirstChild("StandMorph")
									local sn = bE and bE:FindFirstChild("Stand Name")
									return sn ~= nil and sn.Value == "Star Platinum"
								end,
							},
							["rbxassetid://5381082423"] = { def = 0.22 },
							["rbxassetid://5415024829"] = { def = 0.22 },
							["rbxassetid://6167681048"] = { def = 0.22 },
							["rbxassetid://7124321902"] = { def = 0.24 },
							["rbxassetid://3893898856"] = { def = 0.2 },
							["rbxassetid://4491542316"] = { def = 0.2 },
						}
						local bD = {
							["rbxassetid://11876873350"] = _T,
							["rbxassetid://12293318922"] = _T,
							["rbxassetid://13819646949"] = _T,
							["rbxassetid://6780937804"] = _T,
							["rbxassetid://6780982308"] = _T,
							["rbxassetid://10443019808"] = _T,
						}
						local bE = {
							{ pattern = "Knife", dist = 24 },
							{ pattern = "Emerald", dist = 26 },
							{ pattern = "CrossFirePiece", dist = 28 },
							{ pattern = "Bubble", dist = 24 },
							{ pattern = "Nail", dist = 24 },
							{ pattern = "FloorDash", dist = 40 },
							{ pattern = "GroundIndicator", dist = 30 },
						}
						local function bF()
							local bG = bu.getCharacter()
							if not bG then
								return _T
							end
							if bG:FindFirstChild("RagdollParts") then
								bB.IsRagdolled = _T
								return _T
							end
							bB.IsRagdolled = _F
							if bB.BlockActions or os.clock() < bB.BlockProcsUntil then
								return _T
							end
							return _F
						end
						local function bG(bH, bI)
							if not aV.COMBAT_AutoParry or bF() then
								return
							end
							local bJ = _tn(bI) or ((_tn(aV.COMBAT_AutoParryTiming) or 60) / 1000)
							if bJ > 0 then
								_tkw(bJ)
							end
							if not aV.COMBAT_AutoParry or bF() then
								return
							end
							local bK = os.clock()
							if bK - bB.LastBlock < 0.14 then
								return
							end
							bB.LastBlock = bK
							bB.CurrentlyBlocking = _T
							bu.fireRE("InputBegan", { Input = Enum.KeyCode.F })
							_tkd(_mc(_tn(bH) or 0.22, 0.1, 0.75), function()
								if bB.CurrentlyBlocking then
									bB.CurrentlyBlocking = _F
									bu.fireRE("InputEnded", { Input = Enum.KeyCode.F })
								end
							end)
						end
						local function bH(bI, bJ)
							if not bI or bB.AnimConns[bI] then
								return
							end
							bB.AnimConns[bI] = bI.AnimationPlayed:Connect(function(bK)
								if not aV.COMBAT_AutoParry or S.Unloaded then
									return
								end
								local bL = bK and bK.Animation
								local bM = bL and bL.AnimationId
								if not bM then
									return
								end
								if bD[bM] then
									if bB.CurrentlyBlocking then
										bB.CurrentlyBlocking = _F
										bu.fireRE("InputEnded", { Input = Enum.KeyCode.F })
									end
									return
								end
								local bN = bC[bM]
								if not bN then
									return
								end
								if type(bN.chckfunc) == "function" and not bN.chckfunc(bJ) then
									return
								end
								local bO = bu.getRoot()
								local bP = bu.getRoot(bJ)
								if not bO or not bP then
									return
								end
								local bQ = _tn(aV.COMBAT_AutoParryDistance) or 18
								if (bP.Position - bO.Position).Magnitude <= bQ then
									_tks(bG, bN.def or 0.2, 0.02)
								end
							end)
						end
						local function bI(bJ)
							if not bJ or bJ == bu.getCharacter() then
								return
							end
							local bK = bJ:FindFirstChildOfClass("Humanoid")
							local bL = bK and bK:FindFirstChildOfClass("Animator")
							if bL then
								bH(bL, bJ)
							end
							local bM = bJ:FindFirstChild("StandMorph")
							local bN = bM and bM:FindFirstChildOfClass("AnimationController")
							local bO = bN and bN:FindFirstChildOfClass("Animator")
							if bO then
								bH(bO, bJ)
							end
						end
						local function bJ()
							if bB.ProjConn then
								return
							end
							bB.ProjConn = workspace.DescendantAdded:Connect(function(bK)
								if not aV.COMBAT_AutoParry or S.Unloaded then
									return
								end
								if bK:IsA("Animator") then
									local bL = bK:FindFirstAncestorOfClass("Model")
									if bL and bL ~= bu.getCharacter() then
										bH(bK, bL)
									end
									return
								end
								local bL = bu.getRoot()
								if not bL then
									return
								end
								local bM = bK.Name
								for _, bN in _ip(bE) do
									if bM:find(bN.pattern, 1, _T) then
										local bO = nil
										if bK:IsA("BasePart") then
											bO = bK.Position
										elseif bK:IsA("Model") then
											local ok, bP = _pc(bK.GetPivot, bK)
											if ok then
												bO = bP.Position
											end
										end
										if bO then
											local bP = _tn(aV.COMBAT_AutoParryProjectileBonus) or 12
											if (bO - bL.Position).Magnitude <= (bN.dist + bP) then
												_tks(bG, 0.25, 0)
											end
										end
										break
									end
								end
							end)
							for _, bK in _ip(a0:GetPlayers()) do
								if bK ~= a9 and bK.Character then
									bI(bK.Character)
								end
							end
						end
						local function bK()
							if bB.ProjConn then
								_pc(function()
									bB.ProjConn:Disconnect()
								end)
								bB.ProjConn = nil
							end
							for bL, bM in _pr(bB.AnimConns) do
								_pc(function()
									bM:Disconnect()
								end)
								bB.AnimConns[bL] = nil
							end
							if bB.CurrentlyBlocking then
								bB.CurrentlyBlocking = _F
								bu.fireRE("InputEnded", { Input = Enum.KeyCode.F })
							end
						end
						local function bL()
							if not aV.COMBAT_AutoParry then
								if bB.ProjConn then
									bK()
								end
								return
							end
							if not bB.ProjConn then
								bJ()
							end
							if bF() then
								return
							end
							local bM = bu.getRoot()
							if not bM then
								return
							end
							local bN = _tn(aV.COMBAT_AutoParryDistance) or 18
							if os.clock() - bB.LastBlock < 0.28 then
								return
							end
							for _, bO in _ip(a0:GetPlayers()) do
								if bO ~= a9 and bO.Character then
									local r = bu.getRoot(bO.Character)
									local h = bu.getHumanoid(bO.Character)
									if r and h and h.Health > 0 and (r.Position - bM.Position).Magnitude <= bN then
										local bP = h:GetPlayingAnimationTracks()
										for _, bQ in _ip(bP) do
											local bR = bQ.Animation and bQ.Animation.AnimationId
											if bR and bC[bR] then
												_tks(bG, bC[bR].def or 0.2, 0.02)
												return
											end
										end
									end
								end
							end
						end
						local bM = 0
						local function bN()
							if not aV.COMBAT_AutoBarrage then
								return
							end
							if os.clock() - bM < 0.55 then
								return
							end
							local bO = bu.getRoot()
							if not bO then
								return
							end
							local bP = _tn(aV.COMBAT_AutoBarrageRadius) or 12
							for _, bQ in _ip(a0:GetPlayers()) do
								if bQ ~= a9 and bQ.Character and bu.isModelAlive(bQ.Character) then
									local r = bu.getRoot(bQ.Character)
									if r and (r.Position - bO.Position).Magnitude <= bP then
										bM = os.clock()
										bu.toggleStand(_T)
										bu.fireRE("InputBegan", { Input = Enum.KeyCode.E })
										_tkd(0.15, function()
											bu.fireRE("InputEnded", { Input = Enum.KeyCode.E })
										end)
										break
									end
								end
							end
						end
						local bO = nil
						local function bP()
							if bO then
								_pc(function()
									bO.Visible = _F
									bO:Remove()
								end)
								bO = nil
							end
						end
						local function bQ()
							if bO then
								return bO
							end
							local bR = bh("Drawing")
							if type(bR) ~= "table" and type(bR) ~= "userdata" then
								return nil
							end
							local ok, bS = _pc(bR.new, "Circle")
							if ok and bS then
								bS.Filled = _F
								bS.Thickness = 1.4
								bS.Transparency = 0.75
								bS.NumSides = 64
								bS.Color = _cr(90, 190, 255)
								bO = bS
								return bS
							end
							return nil
						end
						local function bR(bS, bT)
							local bU = a4:GetMouseLocation()
							local bV = _tn(aV.COMBAT_CamLock_MaxDistance) or 250
							local bW = _tn(aV.COMBAT_CamLock_FOV) or 220
							local bX = _ts(aV.COMBAT_CamLock_TargetPart or "HumanoidRootPart")
							local bY, bZ = nil, math.huge
							for _, b0 in _ip(a0:GetPlayers()) do
								if b0 ~= a9 and b0.Character and bu.isModelAlive(b0.Character) then
									local b1 = _F
									if aV.COMBAT_CamLock_IgnoreFriends and a9 then
										local b2, b3 = _pc(a9.IsFriendsWith, a9, b0.UserId)
										if b2 and b3 then
											b1 = _T
										end
									end
									if not b1 then
										local b2 = b0.Character:FindFirstChild(bX) or bu.getRoot(b0.Character)
										if b2 and b2:IsA("BasePart") then
											local b3 = (b2.Position - bT.Position).Magnitude
											if b3 <= bV then
												local b4, b5 = bS:WorldToViewportPoint(b2.Position)
												if b5 then
													local b6 = (_v2(b4.X, b4.Y) - bU).Magnitude
													if b6 <= bW and b6 < bZ then
														bZ = b6
														bY = b2
													end
												end
											end
										end
									end
								end
							end
							return bY
						end
						local function bS()
							if not aV.COMBAT_CamLock_Enabled then
								if bO then
									bO.Visible = _F
								end
								return
							end
							local bT = workspace.CurrentCamera
							local bU = bu.getRoot()
							if not bT or not bU then
								return
							end
							if aV.COMBAT_CamLock_ShowFOV then
								local bV = bQ()
								if bV then
									bV.Visible = _T
									bV.Radius = _tn(aV.COMBAT_CamLock_FOV) or 220
									bV.Position = a4:GetMouseLocation()
								end
							elseif bO then
								bO.Visible = _F
							end
							if
								aV.COMBAT_CamLock_HoldButton
								and not a4:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
							then
								return
							end
							local bV = bR(bT, bU)
							if bV then
								local bW = bV.Position
								if aV.COMBAT_CamLock_Predict then
									bW = bW + (bV.AssemblyLinearVelocity * 0.085)
								end
								local bX = _CF.lookAt(bT.CFrame.Position, bW)
								local bY = _mc(_tn(aV.COMBAT_CamLock_Smoothing) or 0.25, 0.05, 1)
								bT.CFrame = bT.CFrame:Lerp(bX, bY)
							end
						end
						local bT = { FlyingActive = _F, StandPilotActive = _F, TempMoved = {}, OrigCamSubj = nil }
						local function bU(bV)
							local bW = a1:FindFirstChild(bV)
							if not bW then
								return
							end
							local bX = workspace:FindFirstChild("Locations")
							for _, bY in _ip(bW:GetChildren()) do
								if bY.Name == "Naples' Sewers" and bX then
									bY.Parent = bX
								end
							end
							bW:Destroy()
						end
						local function bV()
							bT.FlyingActive = _F
							bU("TempStorageFlyingPilot")
							local bW = bu.getCharacter()
							if bW then
								local fc = bW:FindFirstChild("FocusCam")
								if fc then
									fc:Destroy()
								end
								for _, bX in _ip(bW:GetDescendants()) do
									if bX:IsA("BasePart") and bX.Name ~= "HumanoidRootPart" then
										bX.CanCollide = _T
									end
								end
							end
							local bX = workspace.CurrentCamera
							local bY = bu.getHumanoid()
							if bX and bY then
								bX.CameraSubject = bY
							end
						end
						local function bW(bX)
							aV.COMBAT_FlyingPilot = bX == _T
							if aS.clearConnection then
								aS.clearConnection("COMBAT_FlyingPilot")
							end
							if bX then
								local bY = bu.getCharacter()
								if not bY or not bu.getRoot(bY) or not bu.getHumanoid(bY) then
									bo("COMBAT_FlyingPilot", _F)
									bj("Pilot", "Character not ready!", 3)
									return _F
								end
								bu.tryRecoverStandMorph()
								local bZ = bu.getStandMorph(bY)
								local b0 = bZ and (bZ:FindFirstChild("HumanoidRootPart") or bZ.PrimaryPart)
								if not b0 then
									bo("COMBAT_FlyingPilot", _F)
									bj("Pilot", "Stand not properly loaded!", 3)
									return _F
								end
								local b1 = workspace:FindFirstChild("Locations")
								local b2 = b1 and b1:FindFirstChild("Naples' Sewers")
								if b2 then
									local b3 = a1:FindFirstChild("TempStorageFlyingPilot") or _iw("Folder")
									b3.Name = "TempStorageFlyingPilot"
									b3.Parent = a1
									b2.Parent = b3
								end
								bT.FlyingActive = _T
								local b3 = workspace.CurrentCamera
								local b4 = bZ:FindFirstChildOfClass("Humanoid")
								if b3 and b4 then
									b3.CameraSubject = b4
								end
								bj(
									"Pilot",
									"Flying Pilot ON: WASD vs camera. Stand max 30 studs above ground; you stay 35 under the stand.",
									4
								)
								return _T
							else
								bV()
								bj("Pilot", "Flying Pilot disabled.", 2.5)
								return _T
							end
						end
						local function bX(dt)
							if not aV.COMBAT_FlyingPilot or not bT.FlyingActive then
								return
							end
							local bY = bu.getCharacter()
							local bZ = bu.getRoot(bY)
							local b0 = bu.getStandMorph(bY)
							local b1 = b0 and (b0:FindFirstChild("HumanoidRootPart") or b0.PrimaryPart)
							local b2 = workspace.CurrentCamera
							if not bZ or not b1 or not b2 then
								return
							end
							local b3 = _V3.zero
							if a4:IsKeyDown(Enum.KeyCode.W) then
								b3 += b2.CFrame.LookVector
							end
							if a4:IsKeyDown(Enum.KeyCode.S) then
								b3 -= b2.CFrame.LookVector
							end
							if a4:IsKeyDown(Enum.KeyCode.D) then
								b3 += b2.CFrame.RightVector
							end
							if a4:IsKeyDown(Enum.KeyCode.A) then
								b3 -= b2.CFrame.RightVector
							end
							if a4:IsKeyDown(Enum.KeyCode.Space) then
								b3 += _vn(0, 1, 0)
							end
							if a4:IsKeyDown(Enum.KeyCode.LeftShift) then
								b3 -= _vn(0, 1, 0)
							end
							local b4 = _tn(aV.COMBAT_PilotSpeed) or 48
							if b3.Magnitude > 0 then
								b1.CFrame = b1.CFrame + (b3.Unit * b4 * (dt or 0.016))
							end
							bu.zeroVelocity(b1)
							bZ.CFrame = _cf(b1.Position - _vn(0, 35, 0))
							bu.zeroVelocity(bZ)
						end
						local function bY()
							if not aV.COMBAT_InfPilotRange and not aV.COMBAT_PilotSpeedChanger then
								return
							end
							local bZ = bu.getCharacter()
							local b0 = bu.getStandMorph(bZ)
							if not b0 then
								return
							end
							if aV.COMBAT_InfPilotRange then
								local b1 = b0:FindFirstChild("IsPiloting")
								if b1 and b1:IsA("ValueBase") then
									_pc(function()
										b0:SetAttribute("PilotRange", 999999)
									end)
								end
								if b0:GetAttribute("MaxPilotRange") ~= nil then
									b0:SetAttribute("MaxPilotRange", 999999)
								end
							end
							if aV.COMBAT_PilotSpeedChanger then
								local b1 = b0:FindFirstChildOfClass("Humanoid")
								if b1 then
									b1.WalkSpeed = _tn(aV.COMBAT_PilotSpeed) or 48
								end
							end
						end
						local function bZ(b0)
							local b1 = bu.getStandMorph()
							local b2 = b1 and (b1.PrimaryPart or b1:FindFirstChild("HumanoidRootPart"))
							if not b2 then
								return
							end
							local b3 = b2:FindFirstChild("StandAttach")
							if not b3 then
								return
							end
							local ao = b3:FindFirstChild("AlignOrientation")
							local ap = b3:FindFirstChild("AlignPosition")
							if ao then
								ao.Enabled = b0
							end
							if ap then
								ap.Enabled = b0
							end
						end
						local function b0(b1)
							aV.SA_ViewStand = b1 == _T
							local b2 = workspace.CurrentCamera
							if not b2 then
								return
							end
							if b1 then
								local b3 = bu.getStandMorph()
								local b4 = b3 and (b3:FindFirstChild("HumanoidRootPart") or b3.PrimaryPart)
								local b5 = b3 and b3:FindFirstChildOfClass("Humanoid")
								if not b4 then
									bo("SA_ViewStand", _F)
									bj("Stand Attach", "Can't view: stand missing HRP.", 3)
									return
								end
								b2.CameraSubject = b5 or b4
								bj("Stand Attach", "Now viewing your stand.", 2.5)
							else
								local b3 = bu.getHumanoid()
								if b3 then
									b2.CameraSubject = b3
								end
							end
						end
						local function b1()
							if not aV.SA_StandAttach then
								return
							end
							local b2 = bu.getStandMorph()
							local b3 = b2 and (b2:FindFirstChild("HumanoidRootPart") or b2.PrimaryPart)
							if not b3 then
								return
							end
							bZ(_F)
							for _, b4 in _ip(a0:GetPlayers()) do
								if b4 ~= a9 and b4.Character and bu.isModelAlive(b4.Character) then
									if
										aV.SA_TargetName == ""
										or aV.SA_TargetName == "All"
										or b4.Name == aV.SA_TargetName
									then
										local b5 = bu.getRoot(b4.Character)
										if b5 then
											b3.CFrame = b5.CFrame * _cf(0, 0, 2.5)
											bu.zeroVelocity(b3)
											break
										end
									end
								end
							end
						end
						local b2 = 0
						local function b3()
							b2 += 1
							bo("COMBAT_SF_KillEnabled", _F)
							bu.endFarmFocus("StickyFingers")
							bj("Sticky Fingers", "Sticky Fingers Kill disabled.", 2.5)
						end
						local function b4()
							if bu.getStandName() ~= "Sticky Fingers" then
								b3()
								bj("Sticky Fingers", "You must have Sticky Fingers equipped!", 3.5)
								return
							end
							b2 += 1
							local b5 = b2
							aV.COMBAT_SF_KillEnabled = _T
							bu.beginFarmFocus("StickyFingers")
							bj("Sticky Fingers", "Use Sticky Fingers Moveset!", 3)
							_tks(function()
								while aV.COMBAT_SF_KillEnabled and b2 == b5 and not S.Unloaded do
									if bu.getStandName() ~= "Sticky Fingers" then
										b3()
										break
									end
									bu.toggleStand(_T)
									for _, b6 in _ip(a0:GetPlayers()) do
										if b6 ~= a9 and b6.Character and bu.isModelAlive(b6.Character) then
											if
												aV.COMBAT_SF_PlayerSelect == "All"
												or aV.COMBAT_SF_PlayerSelect == ""
												or b6.Name == aV.COMBAT_SF_PlayerSelect
											then
												local b7 = bu.getRoot()
												local b8 = bu.getRoot(b6.Character)
												if b7 and b8 then
													b7.CFrame = b8.CFrame * _cf(0, -6.5, 1.5)
													bu.zeroVelocity(b7)
													bu.fireRE("Attack", "m1")
													bu.fireRE("InputBegan", { Input = Enum.KeyCode.T })
													_tkw(0.08)
													bu.fireRE("InputEnded", { Input = Enum.KeyCode.T })
												end
												break
											end
										end
									end
									_tkw(0.14)
								end
								bu.endFarmFocus("StickyFingers")
							end)
						end
						local function b5(b6)
							if bu.getStandName() ~= "Mr. President" then
								bj("Kidnapper", "Equip Mr. President first.", 3.5)
								return _F
							end
							local b7 = _ts(b6 or "")
							if b7 == "" or b7 == "All" then
								b7 = _ts(aV.TROLL_Kidnap_Manual or "")
							end
							if b7 == "" then
								b7 = _ts(aV.TROLL_Kidnap_PlayerSelect or "")
							end
							if b7 == "" or b7 == "All" then
								bj("Kidnapper", "Type a name to kidnap", 3)
								return _F
							end
							local b8 = nil
							for _, b9 in _ip(a0:GetPlayers()) do
								if
									b9 ~= a9
									and (
										b9.Name:lower():find(b7:lower(), 1, _T)
										or b9.DisplayName:lower():find(b7:lower(), 1, _T)
									)
								then
									b8 = b9
									break
								end
							end
							if not b8 or not b8.Character then
								bj("Kidnapper", "Target player not found.", 3)
								return _F
							end
							local b9 = bu.getRoot()
							local b_ = bu.getRoot(b8.Character)
							if not b9 or not b_ then
								return _F
							end
							bj("Kidnapper", "Starting Mr. President Kidnapper!", 3)
							bu.toggleStand(_T)
							b9.CFrame = b_.CFrame * _cf(0, 0, 2)
							_tkw(0.12)
							bu.fireRE("InputBegan", { Input = Enum.KeyCode.T })
							_tkw(0.15)
							bu.fireRE("InputEnded", { Input = Enum.KeyCode.T })
							return _T
						end
						local function b6()
							if not aV.AntiTimestop then
								return
							end
							local b7 = bu.getCharacter()
							if not b7 then
								return
							end
							for _, b8 in _ip(b7:GetDescendants()) do
								if b8:IsA("BasePart") and b8.Anchored then
									b8.Anchored = _F
								elseif b8.Name == "TimeStop" or b8.Name == "Timestop" then
									_pc(function()
										b8:Destroy()
									end)
								end
							end
							local cc = a7:FindFirstChild("TimeStopColorCorrection") or a7:FindFirstChild("TSColor")
							if cc and cc:IsA("ColorCorrectionEffect") then
								cc.Enabled = _F
							end
						end
						local function b7()
							if not aV.ANTI_ChariotRequiem then
								return
							end
							local b8 = bu.getCharacter()
							if not b8 then
								return
							end
							local b9 = bu.getHumanoid(b8)
							if b9 then
								if b9.PlatformStand then
									b9.PlatformStand = _F
								end
								if b9.Sit then
									b9.Sit = _F
								end
							end
							for _, b_ in _ip(b8:GetChildren()) do
								local n = b_.Name:lower()
								if
									n:find("sleep", 1, _T)
									or n:find("chariot", 1, _T)
									or n:find("soul", 1, _T)
									or n == "RagdollParts"
								then
									_pc(function()
										b_:Destroy()
									end)
								end
							end
						end
						local function b8()
							if not aV.AntiVampBurn then
								return
							end
							local b9 = bu.getCharacter()
							if b9 then
								local b_ = b9:FindFirstChild("SunlightBurn", _T)
								if b_ then
									_pc(function()
										b_:Destroy()
									end)
								end
							end
							local b_ = bu.getPlayerStats()
							local ca = b_ and b_:FindFirstChild("Race")
							if ca and ca:IsA("StringValue") and ca.Value == "Vampire" then
								aX.OriginalRace = aX.OriginalRace or "Vampire"
								ca.Value = "Human"
							end
						end
						local function b9()
							if not aV.YBAntiFling then
								return
							end
							for _, b_ in _ip(a0:GetPlayers()) do
								if b_ ~= a9 and b_.Character then
									for _, ca in _ip(b_.Character:GetDescendants()) do
										if ca:IsA("BasePart") and ca.CanCollide then
											ca.CanCollide = _F
										end
									end
								end
							end
						end
						local b_ = {}
						be.SBR = b_
						local function ca()
							local cb = bu.getCharacter()
							local ce = bu.getHumanoid(cb)
							if ce and ce.SeatPart and ce.SeatPart.Parent then
								local ci = ce.SeatPart.Parent
								if ci:IsA("Model") and ci.Name:lower():find("horse", 1, _T) then
									return ci
								end
							end
							local ci = workspace:FindFirstChild("Horses")
							if ci and a9 then
								for _, h in _ip(ci:GetChildren()) do
									if h.Name:find(a9.Name, 1, _T) then
										return h
									end
								end
							end
							return nil
						end
						local function cb()
							if not aV.COMBAT_SBR_HorseBoost then
								return
							end
							local ce = ca()
							if not ce then
								return
							end
							local ci = ce:FindFirstChildOfClass("Humanoid")
							local cj = _tn(aV.COMBAT_SBR_HorseSpeed) or 65
							if ci then
								ci.WalkSpeed = cj
							end
							local ck = ce:FindFirstChild("Speed")
							if ck and ck:IsA("NumberValue") then
								ck.Value = cj
							end
						end
						local function ce()
							bu.toggleStand(_T)
							_tkw(0.15)
							for _ = 1, 3 do
								bu.fireRE("Attack", "m1")
								_tkw(0.12)
							end
							bu.fireRE("InputBegan", { Input = Enum.KeyCode.E })
							_tkw(0.18)
							bu.fireRE("InputEnded", { Input = Enum.KeyCode.E })
							bu.fireRE("InputBegan", { Input = Enum.KeyCode.R })
							_tkw(0.08)
							bu.fireRE("InputEnded", { Input = Enum.KeyCode.R })
						end
						b_.getLocalHorse = ca
						b_.stepSBRHelpers = cb
						b_.quickStandCombo = ce
						bA.holdBlockFor = bG
						bA.stepAutoParry = bL
						bA.teardownAutoParryHooks = bK
						bA.stepAutoBarrage = bN
						bA.renderCamLock = bS
						bA.destroyCamLockVisuals = bP
						bA.toggleFlyingPilot = bW
						bA.cleanupFlyingPilot = bV
						bA.stepFlyingPilot = bX
						bA.stepInfinitePilotRange = bY
						bA.setStandAlignEnabled = bZ
						bA.setViewStand = b0
						bA.stepStandAttach = b1
						bA.startStickyFingersKill = b4
						bA.stopStickyFingersKill = b3
						bA.kidnapTarget = b5
						bA.stepAntiTimestop = b6
						bA.stepAntiChariotRequiem = b7
						bA.stepAntiVampBurn = b8
						bA.stepAntiFling = b9
						if bd then
							local ci = bd:AddGroupbox("Parry Tuning & Camera Lock Settings", "crosshair")
							if bl("COMBAT_AutoParryTiming") then
								ci:AddSlider("COMBAT_AutoParryTiming", {
									Text = "Parry Timing (ms)",
									Description = "How long it waits to block",
									Default = 60,
									Min = 0,
									Max = 250,
									Decimals = 0,
									Suffix = "ms",
									Callback = function(v)
										aV.COMBAT_AutoParryTiming = _tn(v) or 60
									end,
								})
							end
							if bl("COMBAT_AutoParryProjectileBonus") then
								ci:AddSlider("COMBAT_AutoParryProjectileBonus", {
									Text = "Projectile Range Bonus",
									Default = 12,
									Min = 0,
									Max = 40,
									Decimals = 0,
									Callback = function(v)
										aV.COMBAT_AutoParryProjectileBonus = _tn(v) or 12
									end,
								})
							end
							if bl("COMBAT_CamLock_TargetPart") then
								ci:AddDropdown("COMBAT_CamLock_TargetPart", {
									Text = "Lock Target Part",
									Values = { "HumanoidRootPart", "Head", "UpperTorso", "Torso" },
									Default = "HumanoidRootPart",
									Callback = function(v)
										aV.COMBAT_CamLock_TargetPart = _ts(v or "HumanoidRootPart")
									end,
								})
							end
							if bl("COMBAT_CamLock_FOV") then
								ci:AddSlider("COMBAT_CamLock_FOV", {
									Text = "CamLock FOV",
									Default = 220,
									Min = 40,
									Max = 600,
									Decimals = 0,
									Callback = function(v)
										aV.COMBAT_CamLock_FOV = _tn(v) or 220
									end,
								})
							end
							if bl("COMBAT_CamLock_MaxDistance") then
								ci:AddSlider("COMBAT_CamLock_MaxDistance", {
									Text = "CamLock Distance",
									Default = 250,
									Min = 30,
									Max = 600,
									Decimals = 0,
									Callback = function(v)
										aV.COMBAT_CamLock_MaxDistance = _tn(v) or 250
									end,
								})
							end
							if bl("COMBAT_CamLock_Smoothing") then
								ci:AddSlider("COMBAT_CamLock_Smoothing", {
									Text = "CamLock Smoothing",
									Default = 0.25,
									Min = 0.05,
									Max = 1.0,
									Decimals = 2,
									Callback = function(v)
										aV.COMBAT_CamLock_Smoothing = _tn(v) or 0.25
									end,
								})
							end
							if bl("COMBAT_CamLock_Predict") then
								ci:AddToggle("COMBAT_CamLock_Predict", {
									Text = "CamLock Velocity Predict",
									Default = _T,
									Callback = function(v)
										aV.COMBAT_CamLock_Predict = v == _T
									end,
								})
							end
							if bl("COMBAT_CamLock_IgnoreFriends") then
								ci:AddToggle("COMBAT_CamLock_IgnoreFriends", {
									Text = "CamLock Ignore Friends",
									Default = _F,
									Callback = function(v)
										aV.COMBAT_CamLock_IgnoreFriends = v == _T
									end,
								})
							end
							if bl("COMBAT_CamLock_ShowFOV") then
								ci:AddToggle("COMBAT_CamLock_ShowFOV", {
									Text = "Show CamLock FOV Circle",
									Default = _F,
									Callback = function(v)
										aV.COMBAT_CamLock_ShowFOV = v == _T
										if not v and bO then
											bO.Visible = _F
										end
									end,
								})
							end
							if bl("COMBAT_CamLock_HoldButton") then
								ci:AddToggle("COMBAT_CamLock_HoldButton", {
									Text = "Hold RMB To Lock",
									Default = _F,
									Callback = function(v)
										aV.COMBAT_CamLock_HoldButton = v == _T
									end,
								})
							end
							local cj = bd:AddGroupbox("Pilot, Sticky Fingers, Kidnap & SBR", "swords")
							if bl("COMBAT_InfPilotRange") then
								cj:AddToggle("COMBAT_InfPilotRange", {
									Text = "Infinite Pilot Range",
									Description = "Pilot your stand anywhere",
									Default = _F,
									Callback = function(v)
										aV.COMBAT_InfPilotRange = v == _T
										bj(
											"Pilot",
											v and "Infinite Pilot Range enabled." or "Infinite Pilot Range disabled.",
											2.5
										)
									end,
								})
							end
							if bl("COMBAT_PilotSpeedChanger") then
								cj:AddToggle("COMBAT_PilotSpeedChanger", {
									Text = "Pilot Speed Changer",
									Description = "Changes how fast you pilot",
									Default = _F,
									Callback = function(v)
										aV.COMBAT_PilotSpeedChanger = v == _T
									end,
								})
							end
							if bl("SA_ViewStand") then
								cj:AddToggle("SA_ViewStand", {
									Text = "View Stand",
									Description = "Watch from your stand",
									Default = _F,
									Callback = function(v)
										b0(v)
									end,
								})
							end
							if bl("COMBAT_SF_PlayerSelect") then
								local ck = aS.getPlayerNames and aS.getPlayerNames() or { "All" }
								cj:AddDropdown("COMBAT_SF_PlayerSelect", {
									Text = "Sticky Fingers Target",
									Values = ck,
									Default = "All",
									Callback = function(v)
										aV.COMBAT_SF_PlayerSelect = _ts(v or "All")
									end,
								})
							end
							if bl("COMBAT_SF_KillEnabled") then
								cj:AddToggle("COMBAT_SF_KillEnabled", {
									Text = "Sticky Fingers Kill",
									Description = "Kills the picked players with Sticky Fingers",
									Default = _F,
									Callback = function(ck)
										if ck then
											b4()
										else
											b3()
										end
									end,
								})
							end
							if bl("TROLL_Kidnap_PlayerSelect") then
								local ck = aS.getPlayerNames and aS.getPlayerNames() or { "All" }
								cj:AddDropdown("TROLL_Kidnap_PlayerSelect", {
									Text = "Kidnap Target",
									Description = "Who to kidnap",
									Values = ck,
									Default = "All",
									Callback = function(v)
										aV.TROLL_Kidnap_PlayerSelect = _ts(v or "All")
									end,
								})
							end
							if bl("TROLL_Kidnap_Manual") then
								cj:AddInput("TROLL_Kidnap_Manual", {
									Text = "Manual Kidnap Name",
									Placeholder = "Type a name to kidnap",
									Callback = function(v)
										aV.TROLL_Kidnap_Manual = _ts(v or "")
									end,
								})
							end
							if bl("ANTI_ChariotRequiem") then
								cj:AddToggle("ANTI_ChariotRequiem", {
									Text = "Anti Chariot Requiem",
									Description = "Blocks Chariot Requiem on you",
									Default = _F,
									Callback = function(v)
										aV.ANTI_ChariotRequiem = v == _T
									end,
								})
							end
							if bl("COMBAT_SBR_HorseBoost") then
								cj:AddToggle("COMBAT_SBR_HorseBoost", {
									Text = "SBR Horse Speed Boost",
									Description = "Boosts your mounted SBR horse speed",
									Default = _F,
									Callback = function(v)
										aV.COMBAT_SBR_HorseBoost = v == _T
									end,
								})
							end
							if bl("COMBAT_SBR_HorseSpeed") then
								cj:AddSlider("COMBAT_SBR_HorseSpeed", {
									Text = "SBR Horse Speed",
									Default = 65,
									Min = 30,
									Max = 140,
									Decimals = 0,
									Callback = function(v)
										aV.COMBAT_SBR_HorseSpeed = _tn(v) or 65
									end,
								})
							end
							if not aV._ExtUI_CombatButtons then
								aV._ExtUI_CombatButtons = _T
								cj:AddButton({
									Text = "Kidnap Target (Mr. President)",
									Callback = function()
										_tks(b5)
									end,
								})
								cj:AddButton({
									Text = "Quick Stand Combo (M1+E+R)",
									Callback = function()
										_tks(ce)
									end,
								})
								cj:AddButton({
									Text = "Refresh Combat Player Lists",
									Description = "Refreshes Sticky Fingers & Kidnap target lists",
									Callback = function()
										local ck = aS.getPlayerNames and aS.getPlayerNames() or { "All" }
										for _, cl in _ip({
											"COMBAT_SF_PlayerSelect",
											"TROLL_Kidnap_PlayerSelect",
											"SA_TargetName",
										}) do
											local cm = bm(cl)
											if cm and type(cm.SetValues) == "function" then
												_pc(cm.SetValues, cm, ck)
											end
										end
										bj("Combat", "Player list refreshed.", 2)
									end,
								})
							end
						end
						_tin(S.UnloadHooks, function()
							b2 += 1
							bK()
							bP()
							bV()
							bZ(_T)
							if aX.OriginalRace then
								local ci = bu.getPlayerStats()
								local cj = ci and ci:FindFirstChild("Race")
								if cj and cj:IsA("StringValue") then
									cj.Value = aX.OriginalRace
								end
								aX.OriginalRace = nil
							end
						end)
					end
					do
						local bB = {
							MAIN_EnableStandFarm = aV.MAIN_EnableStandFarm == _T,
							MAIN_EnableShinyFarm = aV.MAIN_EnableShinyFarm == _T,
							MAIN_EnableRibFarm = aV.MAIN_EnableRibFarm == _T,
							MAIN_EnablePityFarm = aV.MAIN_EnablePityFarm == _T,
							AS_AutoPrestige = aV.AS_AutoPrestige == _T,
							AS_AutoTA4 = aV.AS_AutoTA4 == _T,
							MAIN_EnableAutoMIH = aV.MAIN_EnableAutoMIH == _T,
							LF_AutoSTW = aV.LF_AutoSTW == _T,
							MISC_AutoGamble = aV.MISC_AutoGamble == _T,
							MAIN_AutoBuyLuckyArrow = aV.MAIN_AutoBuyLuckyArrow == _T,
							COMBAT_FlyingPilot = aV.COMBAT_FlyingPilot == _T,
							SA_StandAttach = aV.SA_StandAttach == _T,
						}
						local bC = 0
						local function bD(dt)
							bC += (dt or 0.016)
							if bC >= 0.45 then
								bC = 0
								if aV.MAIN_DisplayPityHUD or aV.MAIN_EnablePityFarm then
									bx.updatePityHud()
								end
							end
							local bE = {
								{ flag = "MAIN_EnableStandFarm", on = bw.startStandFarm, off = bw.stopStandFarm },
								{ flag = "MAIN_EnableShinyFarm", on = bw.startShinyFarm, off = bw.stopShinyFarm },
								{ flag = "MAIN_EnableRibFarm", on = bw.startRibFarm, off = bw.stopRibFarm },
								{ flag = "MAIN_EnablePityFarm", on = bx.startPityFarm, off = bx.stopPityFarm },
								{ flag = "AS_AutoPrestige", on = by.startAutoPrestige, off = by.stopAutoPrestige },
								{ flag = "AS_AutoTA4", on = by.startAutoTusk, off = by.stopAutoTusk },
								{ flag = "MAIN_EnableAutoMIH", on = by.startAutoMIH, off = by.stopAutoMIH },
								{ flag = "LF_AutoSTW", on = by.startAutoSTW, off = by.stopAutoSTW },
								{ flag = "MISC_AutoGamble", on = bz.startAutoGamble, off = bz.stopAutoGamble },
								{
									flag = "MAIN_AutoBuyLuckyArrow",
									on = bz.startAutoBuyLuckyArrow,
									off = bz.stopAutoBuyLuckyArrow,
								},
							}
							for _, bF in _ip(bE) do
								local bG = aZ(bF.flag, _F) == _T
								if bG ~= bB[bF.flag] then
									bB[bF.flag] = bG
									if bG then
										bF.on()
									else
										bF.off()
									end
								end
							end
							local bF = aZ("COMBAT_FlyingPilot", _F) == _T
							if bF ~= bB.COMBAT_FlyingPilot then
								bB.COMBAT_FlyingPilot = bF
								bA.toggleFlyingPilot(bF)
							end
							local bG = aZ("SA_StandAttach", _F) == _T
							if bG ~= bB.SA_StandAttach then
								bB.SA_StandAttach = bG
								if not bG then
									bA.setStandAlignEnabled(_T)
								end
							end
						end
						_tin(S.StepHooks, {
							name = "StandsCombatExt_Step",
							fn = function(dt)
								bD(dt)
								bA.stepAutoParry()
								bA.stepAutoBarrage()
								bA.stepInfinitePilotRange()
								bA.stepStandAttach()
								bA.stepAntiTimestop()
								bA.stepAntiChariotRequiem()
								bA.stepAntiVampBurn()
								bA.stepAntiFling()
								be.SBR.stepSBRHelpers()
							end,
						})
						_tin(S.RenderHooks, {
							name = "StandsCombatExt_Render",
							fn = function(dt)
								bA.renderCamLock(dt)
								bA.stepFlyingPilot(dt)
							end,
						})
					end
				end
			end)()
			if type(aR) == "function" then
				aR(aQ)
			end
		end
		do
			local aR = (function()
				return function(aS)
					if type(aS) ~= "table" then
						return
					end
					local aT = aS.Library
					local aU = aS.Window
					local aV = aS.Tabs or {}
					local S = aS.S or {}
					local aW = aS.State or {}
					local aX = aS.Connections or {}
					local aY = aS.EspObjects or {}
					local aZ = aS.SavedOriginals or {}
					local a0 = aS.safeCall or function(_, fn, ...)
						return _pc(fn, ...)
					end
					local a1 = aS.getFlag or function(a2, a3)
						if aW[a2] ~= nil then
							return aW[a2]
						end
						return a3
					end
					local a2 = aS.clearConnection
						or function(a3)
							local a4 = aX[a3]
							if a4 then
								_pc(function()
									a4:Disconnect()
								end)
								aX[a3] = nil
							end
						end
					local a3 = aV.EspTab or aS.EspTab
					local a4 = aV.TravelTab or aS.TravelTab
					local a5 = aV.ServerTab or aS.ServerTab
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					local a6 = aS.VisualsExt or {}
					aS.VisualsExt = a6
					local a7 = {}
					do
						local function a8(a9)
							local a_ = aS[a9]
							if a_ then
								return a_
							end
							local ok, ba = _pc(function()
								return game:GetService(a9)
							end)
							return ok and ba or nil
						end
						local a9 = a8("Players")
						local a_ = a8("RunService")
						local ba = a8("TweenService")
						local bc = a8("UserInputService")
						local bd = a8("ProximityPromptService")
						local be = a8("TeleportService")
						local bf = a8("HttpService")
						local bh = a8("Lighting")
						local bi = a8("VirtualUser")
						local bj = a8("GuiService")
						local bk = a8("Stats")
						local bl = aS.LocalPlayer or (a9 and a9.LocalPlayer)
						local function bm(bn)
							local bo = _rg(_G, bn)
							if bo ~= nil then
								return bo
							end
							local bq = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(bq) == "function" then
								local ok, br = _pc(bq)
								if ok and type(br) == "table" then
									local bs = _rg(br, bn)
									if bs ~= nil then
										return bs
									end
								end
							end
							return nil
						end
						local function bn()
							local bo = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(bo) == "function" then
								local ok, bq = _pc(bo)
								if ok and type(bq) == "table" then
									return bq
								end
							end
							return _G
						end
						local function bo()
							local d = bm("Drawing")
							if type(d) == "table" and type(d.new) == "function" then
								return d
							end
							return nil
						end
						local function bq()
							local br = bm("request") or bm("http_request")
							if type(br) == "function" then
								return br
							end
							local bs = bm("syn")
							if type(bs) == "table" and type(bs.request) == "function" then
								return bs.request
							end
							local bt = bm("http")
							if type(bt) == "table" and type(bt.request) == "function" then
								return bt.request
							end
							local bu = bm("fluxus")
							if type(bu) == "table" and type(bu.request) == "function" then
								return bu.request
							end
							return nil
						end
						local function br()
							local bs = bm("setclipboard") or bm("toclipboard")
							if type(bs) == "function" then
								return bs
							end
							local bt = bm("syn")
							if type(bt) == "table" and type(bt.write_clipboard) == "function" then
								return bt.write_clipboard
							end
							return nil
						end
						local function bs()
							local q = bm("queue_on_teleport") or bm("queueonteleport")
							if type(q) == "function" then
								return q
							end
							local bt = bm("syn")
							if type(bt) == "table" and type(bt.queue_on_teleport) == "function" then
								return bt.queue_on_teleport
							end
							local bu = bm("fluxus")
							if type(bu) == "table" and type(bu.queue_on_teleport) == "function" then
								return bu.queue_on_teleport
							end
							return nil
						end
						local function bt()
							local bu = bm("isfile")
							local bw = bm("readfile")
							local bx = bm("writefile")
							local by = bm("delfile")
							local bz = bm("isfolder")
							local bA = bm("makefolder")
							if type(bu) == "function" and type(bw) == "function" and type(bx) == "function" then
								return {
									isfile = bu,
									readfile = bw,
									writefile = bx,
									delfile = type(by) == "function" and by or nil,
									isfolder = type(bz) == "function" and bz or nil,
									makefolder = type(bA) == "function" and bA or nil,
								}
							end
							return nil
						end
						local function bu()
							return {
								hookmetamethod = bm("hookmetamethod"),
								newcclosure = bm("newcclosure"),
								checkcaller = bm("checkcaller"),
								getnamecallmethod = bm("getnamecallmethod"),
								setfpscap = bm("setfpscap"),
								fireproximityprompt = bm("fireproximityprompt"),
							}
						end
						local function bw(bx)
							local fs = bt()
							if not fs or not fs.isfolder or not fs.makefolder then
								return _F
							end
							local by = ""
							for bz in _ts(bx):gmatch("[^/\\]+") do
								by = (by == "") and bz or (by .. "/" .. bz)
								local bA, bB = _pc(fs.isfolder, by)
								if bA and not bB then
									_pc(fs.makefolder, by)
								end
							end
							return _T
						end
						local function bx()
							local ws = workspace
							if not ws then
								return nil
							end
							local ok, by = _pc(function()
								return ws.CurrentCamera
							end)
							return ok and by or nil
						end
						local function by(bz)
							local bA = bz or bl
							if not bA then
								return nil
							end
							local ok, bB = _pc(function()
								return bA.Character
							end)
							return ok and bB or nil
						end
						local function bz(bA)
							local c = bA or by()
							if not c then
								return nil
							end
							return c:FindFirstChild("HumanoidRootPart") or c.PrimaryPart
						end
						local function bA(bB)
							local c = bB or by()
							if not c then
								return nil
							end
							return c:FindFirstChildOfClass("Humanoid")
						end
						local function bB(bC)
							if not bC or not bC.Parent then
								return _F
							end
							local bD = bC:FindFirstChildOfClass("Humanoid")
							local bE = bC:FindFirstChild("HumanoidRootPart")
							if not bD or not bE then
								return _F
							end
							return bD.Health > 0
						end
						local function bC(bD, bE)
							if not bD then
								return nil
							end
							local bF = bD:FindFirstChild("PlayerStats")
							if not bF then
								return nil
							end
							local bG = bF:FindFirstChild(bE)
							if not bG then
								return nil
							end
							local ok, bH = _pc(function()
								return bG.Value
							end)
							if not ok or bH == nil then
								return nil
							end
							local bI = _ts(bH)
							if bI == "" or bI == "None" then
								return nil
							end
							return bI
						end
						local function bD(n)
							local bE = _mf(_tn(n) or 0)
							local bF = _ts(_ma(bE))
							local bG = bF:reverse():gsub("(%d%d%d)", "%1,"):reverse()
							if bG:sub(1, 1) == "," then
								bG = bG:sub(2)
							end
							return (bE < 0 and "-" or "") .. bG
						end
						local function bE(s)
							local bF = _ts(s or "")
							return (bF:gsub("^%s+", ""):gsub("%s+$", ""))
						end
						local function bF(bG)
							if _tf(bG) == "Instance" then
								return bG
							end
							local bH = game
							for bI in _ts(bG or ""):gmatch("[^%./\\]+") do
								if not bH then
									return nil
								end
								if bI == "game" then
									continue
								elseif bI == "workspace" or bI == "Workspace" then
									bH = workspace
								else
									bH = bH:FindFirstChild(bI)
								end
							end
							return bH
						end
						local function bG(bH, bI, bJ)
							if aT and type(aT.Notify) == "function" then
								_pc(function()
									aT:Notify({ Title = _ts(bH or "Katalyst"), Description = _ts(bI or ""), Time = _tn(
										bJ
									) or 3 })
								end)
							end
						end
						local function bH(bI)
							local bJ = aT and aT.Options
							local bK = aT and aT.Toggles
							return (not bJ or bJ[bI] == nil) and (not bK or bK[bI] == nil)
						end
						local function bI(bJ, bK, bL)
							if not bJ or not bH(bK) then
								return nil
							end
							return bJ:AddToggle(bK, bL)
						end
						local function bJ(bK, bL, bM)
							if not bK or not bH(bL) then
								return nil
							end
							return bK:AddSlider(bL, bM)
						end
						local function bK(bL, bM, bN)
							if not bL or not bH(bM) then
								return nil
							end
							return bL:AddDropdown(bM, bN)
						end
						local function bL(bM, bN, bO)
							if not bM or not bH(bN) then
								return nil
							end
							return bM:AddInput(bN, bO)
						end
						local function bM(bN, bO, bP)
							if not bN or not bH(bO) then
								return nil
							end
							return bN:AddColorPicker(bO, bP)
						end
						local function bN(bO, bP)
							if bO and aT and type(aT.BindKeybind) == "function" then
								_pc(function()
									aT:BindKeybind(bO, bP)
								end)
							end
						end
						local function bO(bP, bQ)
							if aW[bP] == nil then
								aW[bP] = bQ
							end
						end
						bO("PlayerESPMaxDist", 3500)
						bO("ESPTargetOnly", _F)
						bO("ESPNearestOnly", _F)
						bO("ESPIgnoreFriends", _F)
						bO("ESPBoxes", _T)
						bO("ESPBoxTopColor", _cr(0, 210, 255))
						bO("ESPBoxBotColor", _cr(115, 95, 255))
						bO("ESPGlow", _T)
						bO("ESPGlowBotTrans", 0.45)
						bO("ESPChams", _T)
						bO("ESPChamsFillTrans", 0.65)
						bO("ESPChamsOutlineTrans", 0)
						bO("ESPTracers", _F)
						bO("ESPTracerOrigin", "Bottom")
						bO("ESPHealthBar", _T)
						bO("ESPSkeleton", _F)
						bO("ESPShowStand", _T)
						bO("ESPFont", "JetBrains Mono")
						bO("YBMobESPMaxDist", 2500)
						bO("YBMobESPBoxes", _F)
						bO("YBMobESPFilter", "All")
						bO("YBItemESPBoxes", _T)
						bO("YBItemESPMaxDist", 3000)
						bO("YBItemESPOnlySelected", _F)
						bO("YBItemESPRareOnly", _F)
						bO("YBFlyMethod", "BodyVelocity")
						bO("YBFlyNoClip", _F)
						bO("YBSpeedMethod", "WalkSpeed")
						bO("YBTravelMethod", "Tween")
						bO("YBTravelSpeed", 240)
						bO("LOCAL_InfiniteDash", _F)
						bO("LOCAL_DashPower", 80)
						bO("LOCAL_DashDelay", 0.4)
						bO("YBJumpHeight", 52)
						bO("YBBunnyHop", _F)
						bO("YBSpinbot", _F)
						bO("YBSpinSpeed", 20)
						bO("YBFreezeCharacter", _F)
						bO("YBInvisibility", _F)
						bO("YBAutoRetreat", _F)
						bO("YBRetreatAt", 25)
						bO("TP_NpcTarget", "")
						bO("TP_PlayerTarget", "")
						bO("SpectateTargetPlayer", "")
						bO("SpectateEnabled", _F)
						bO("YBNoFog", _F)
						bO("YBNoAtmosphere", _F)
						bO("YBTimeChanger", _F)
						bO("YBTimeValue", 14)
						bO("YBAmbientOverride", _F)
						bO("YBAmbientColor", _cr(185, 185, 185))
						bO("YBHideMap", _F)
						bO("YBHideMapTrans", 1)
						bO("YBPotato", _F)
						bO("YBFpsCapEnabled", _F)
						bO("YBFpsCapValue", 60)
						bO("YBNearbyAlert", _F)
						bO("YBNearbyRange", 180)
						bO("YBJoinLeaveLogger", _F)
						bO("YBChatLogger", _F)
						bO("AutoRejoin", _F)
						bO("AutoRejoinDelay", 4)
						bO("AutoLeaveEnabled", _F)
						bO("AutoLeaveMinutes", 60)
						bO("ServerPick", "")
						bO("YBAvoidVisitedServers", _T)
						bO("SET_WebhookEnabled", _F)
						bO("SET_WebhookLink", "")
						bO("SET_DiscordUserId", "")
						bO("SET_WebhookNotifyStand", _T)
						bO("SET_WebhookNotifyShiny", _T)
						bO("SET_WebhookNotifyItem", _T)
						bO("SET_WebhookNotifyPrestige", _T)
						a7.Services = {
							Players = a9,
							RunService = a_,
							TweenService = ba,
							UserInputService = bc,
							ProximityPromptService = bd,
							TeleportService = be,
							HttpService = bf,
							Lighting = bh,
							VirtualUser = bi,
							GuiService = bj,
							StatsService = bk,
						}
						a7.LocalPlayer = bl
						a7.resolveExecGlobal = bm
						a7.getEnvTable = bn
						a7.getDrawingLib = bo
						a7.getHttpRequestFn = bq
						a7.getClipboardFn = br
						a7.getQueueOnTeleportFn = bs
						a7.getFileApi = bt
						a7.getHookApi = bu
						a7.ensureFolderPath = bw
						a7.getCamera = bx
						a7.getCharacter = by
						a7.getRoot = bz
						a7.getHumanoid = bA
						a7.isAliveChar = bB
						a7.readPlayerStat = bC
						a7.formatCommas = bD
						a7.trimString = bE
						a7.resolveInstancePath = bF
						a7.notify = bG
						a7.isMissingFlag = bH
						a7.safeAddToggle = bI
						a7.safeAddSlider = bJ
						a7.safeAddDropdown = bK
						a7.safeAddInput = bL
						a7.safeAddColorPicker = bM
						a7.safeAddKeybind = bN
					end
					do
						local a8 = a7.Services.Players
						local a9 = a7.LocalPlayer
						local a_ = a7.getDrawingLib
						local ba = a7.getCamera
						local bc = a7.getRoot
						local bd = a7.isAliveChar
						local be = a7.readPlayerStat
						local bf = a7.notify
						local bh = {
							"JetBrains Mono",
							"RobotoCondensed",
							"Space Mono",
							"Fira Sans",
							"Press Start 2P",
							"Silkscreen",
							"Comic Neue",
							"Merriweather",
							"Russo One",
							"Ubuntu Mono",
							"Share Tech Mono",
							"Rajdhani",
							"Poppins",
						}
						local bi = {
							["JetBrains Mono"] = Enum.Font.Code,
							["RobotoCondensed"] = Enum.Font.RobotoCondensed,
							["Space Mono"] = Enum.Font.Code,
							["Fira Sans"] = Enum.Font.Gotham,
							["Press Start 2P"] = Enum.Font.Arcade,
							["Silkscreen"] = Enum.Font.Arcade,
							["Comic Neue"] = Enum.Font.Cartoon,
							["Merriweather"] = Enum.Font.Serif,
							["Russo One"] = Enum.Font.SciFi,
							["Ubuntu Mono"] = Enum.Font.Code,
							["Share Tech Mono"] = Enum.Font.Code,
							["Rajdhani"] = Enum.Font.GothamBold,
							["Poppins"] = Enum.Font.GothamMedium,
						}
						local bj = {
							["JetBrains Mono"] = 2,
							["RobotoCondensed"] = 0,
							["Space Mono"] = 3,
							["Fira Sans"] = 0,
							["Press Start 2P"] = 3,
							["Silkscreen"] = 3,
							["Comic Neue"] = 1,
							["Merriweather"] = 1,
							["Russo One"] = 0,
							["Ubuntu Mono"] = 3,
							["Share Tech Mono"] = 3,
							["Rajdhani"] = 2,
							["Poppins"] = 0,
						}
						local bk = {
							"dio",
							"jotaro",
							"diavolo",
							"ghiaccio",
							"pesci",
							"risotto",
							"doppio",
							"brunno",
							"bucciarati",
							"kujo",
							"krampus",
							"joe",
							"heaven ascension",
							"fugone",
							"pannacotta",
							"deovolo",
						}
						local bl = {
							"lucky",
							"pelvis",
							"heart",
							"left arm",
							"diary",
							"rib cage",
							"pure roka",
							"stone mask",
							"requiem",
						}
						local bm = {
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
						local bn = {
							{ "Head", "Torso" },
							{ "Torso", "Left Arm" },
							{ "Torso", "Right Arm" },
							{ "Torso", "Left Leg" },
							{ "Torso", "Right Leg" },
						}
						local bo = {}
						local bq = {}
						local br = {}
						local bs = {}
						local bt = {}
						local bu = 0
						local bw = Enum.Font.Code
						local bx = 2
						local by = _F
						local bz = _F
						local bA = _F
						local function bB(bC)
							local bD = _ts(bC or aW.ESPFont or "JetBrains Mono")
							bw = bi[bD] or Enum.Font.Code
							bx = bj[bD] or 2
							for _, bE in _pr(aY) do
								if bE and bE.Label then
									_pc(function()
										bE.Label.Font = bw
									end)
								end
							end
							for _, bE in _pr(bo) do
								if bE and bE.Label then
									_pc(function()
										bE.Label.Font = bx
									end)
								end
							end
						end
						local function bC(bD)
							if not bD or bD == a9 then
								return _F
							end
							local bE = bD.UserId
							if bt[bE] ~= nil then
								return bt[bE]
							end
							local ok, bF = _pc(function()
								return a9 and a9:IsFriendsWith(bE)
							end)
							local bG = (ok and bF == _T) or _F
							bt[bE] = bG
							return bG
						end
						local function bD(bE)
							local bF = _ts(bE or ""):lower()
							for _, kw in _ip(bk) do
								if bF:find(kw, 1, _T) then
									return _T
								end
							end
							return _F
						end
						local function bE(bF)
							local bG = _ts(bF or ""):lower()
							for _, kw in _ip(bl) do
								if bG:find(kw, 1, _T) then
									return _T
								end
							end
							return _F
						end
						local function bF(bG)
							local bH = a_()
							if not bH then
								return nil
							end
							local ok, bI = _pc(bH.new, bG)
							if ok and bI then
								return bI
							end
							return nil
						end
						local function bG(bH)
							if not bH then
								return
							end
							_pc(function()
								bH.Visible = _F
							end)
							_pc(function()
								if type(bH.Remove) == "function" then
									bH:Remove()
								elseif type(bH.Destroy) == "function" then
									bH:Destroy()
								end
							end)
						end
						local function bH(bI)
							local bJ = a_()
							if not bJ then
								return nil
							end
							local bK = {
								BoxOutline = bF("Square"),
								BoxTop = bF("Square"),
								BoxGlow = bF("Square"),
								HealthOutline = bF("Square"),
								HealthFill = bF("Square"),
								Tracer = bF("Line"),
								Label = bF("Text"),
								Bones = {},
							}
							if bK.BoxOutline then
								bK.BoxOutline.Filled = _F
								bK.BoxOutline.Thickness = 3
								bK.BoxOutline.Color = _cn(0, 0, 0)
								bK.BoxOutline.Transparency = 0.75
								bK.BoxOutline.Visible = _F
							end
							if bK.BoxTop then
								bK.BoxTop.Filled = _F
								bK.BoxTop.Thickness = 1.5
								bK.BoxTop.Transparency = 1
								bK.BoxTop.Visible = _F
							end
							if bK.BoxGlow then
								bK.BoxGlow.Filled = _T
								bK.BoxGlow.Thickness = 0
								bK.BoxGlow.Transparency = 0.25
								bK.BoxGlow.Visible = _F
							end
							if bK.HealthOutline then
								bK.HealthOutline.Filled = _T
								bK.HealthOutline.Color = _cn(0, 0, 0)
								bK.HealthOutline.Transparency = 0.85
								bK.HealthOutline.Visible = _F
							end
							if bK.HealthFill then
								bK.HealthFill.Filled = _T
								bK.HealthFill.Transparency = 1
								bK.HealthFill.Visible = _F
							end
							if bK.Tracer then
								bK.Tracer.Thickness = 1.4
								bK.Tracer.Transparency = 0.85
								bK.Tracer.Visible = _F
							end
							if bK.Label then
								bK.Label.Size = 13
								bK.Label.Center = _T
								bK.Label.Outline = _T
								bK.Label.OutlineColor = _cn(0, 0, 0)
								bK.Label.Font = bx
								bK.Label.Transparency = 1
								bK.Label.Visible = _F
							end
							if bI then
								for i = 1, 14 do
									local ln = bF("Line")
									if ln then
										ln.Thickness = 1.25
										ln.Transparency = 0.9
										ln.Visible = _F
									end
									bK.Bones[i] = ln
								end
							end
							return bK
						end
						local function bI(bJ)
							if not bJ then
								return
							end
							local bK =
								{ "BoxOutline", "BoxTop", "BoxGlow", "HealthOutline", "HealthFill", "Tracer", "Label" }
							for _, f in _ip(bK) do
								local d = bJ[f]
								if d then
									_pc(function()
										d.Visible = _F
									end)
								end
							end
							if bJ.Bones then
								for _, ln in _ip(bJ.Bones) do
									if ln then
										_pc(function()
											ln.Visible = _F
										end)
									end
								end
							end
						end
						local function bJ(bK)
							local bL = bo[bK]
							if not bL then
								return
							end
							bI(bL)
							local bM =
								{ "BoxOutline", "BoxTop", "BoxGlow", "HealthOutline", "HealthFill", "Tracer", "Label" }
							for _, f in _ip(bM) do
								bG(bL[f])
								bL[f] = nil
							end
							if bL.Bones then
								for i, ln in _ip(bL.Bones) do
									bG(ln)
									bL.Bones[i] = nil
								end
							end
							bo[bK] = nil
						end
						local function bK(bL)
							local bM = bq[bL]
							if not bM then
								return
							end
							_pc(function()
								if bM.Highlight then
									bM.Highlight:Destroy()
								end
								if bM.Billboard then
									bM.Billboard:Destroy()
								end
							end)
							bq[bL] = nil
						end
						local function bL(bM)
							for k in _pr(bq) do
								if k:sub(1, #bM) == bM then
									bK(k)
								end
							end
						end
						local function bM(bN)
							for k in _pr(bo) do
								if k:sub(1, #bN) == bN then
									bJ(k)
								end
							end
						end
						local function bN(bO, bP, bQ, bR, bS, bT, bU)
							if not bP or not bP.Parent then
								bK(bO)
								return
							end
							local bV = bq[bO]
							if not bV then
								bV = {}
								bq[bO] = bV
							end
							if bT then
								if not bV.Highlight or not bV.Highlight.Parent then
									local hl = _iw("Highlight")
									hl.Name = "ZeroYBA_SlimetimeHL"
									hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
									hl.Adornee = bP
									hl.Parent = bP
									bV.Highlight = hl
								end
								bV.Highlight.FillColor = bR
								bV.Highlight.OutlineColor = bS or bR
								bV.Highlight.FillTransparency = _tn(aW.ESPChamsFillTrans) or 0.65
								bV.Highlight.OutlineTransparency = _tn(aW.ESPChamsOutlineTrans) or 0
								bV.Highlight.Enabled = _T
							elseif bV.Highlight then
								_pc(function()
									bV.Highlight:Destroy()
								end)
								bV.Highlight = nil
							end
							if bU then
								local bW = bP
								if bP:IsA("Model") then
									bW = bP:FindFirstChild("Head")
										or bP:FindFirstChild("HumanoidRootPart")
										or bP.PrimaryPart
										or bP
								end
								if not bV.Billboard or not bV.Billboard.Parent then
									local bb = _iw("BillboardGui")
									bb.Name = "ZeroYBA_SlimetimeBB"
									bb.Size = _uo(210, 42)
									bb.StudsOffset = _vn(0, 3.2, 0)
									bb.AlwaysOnTop = _T
									bb.Adornee = bW
									bb.Parent = bP
									local bX = _iw("TextLabel")
									bX.Size = _us(1, 1)
									bX.BackgroundTransparency = 1
									bX.Font = bw
									bX.TextSize = 13
									bX.TextStrokeTransparency = 0.2
									bX.TextYAlignment = Enum.TextYAlignment.Center
									bX.Parent = bb
									bV.Billboard = bb
									bV.Label = bX
								end
								bV.Billboard.Adornee = bW
								bV.Label.Font = bw
								bV.Label.TextColor3 = bR
								bV.Label.Text = bQ
							elseif bV.Billboard then
								_pc(function()
									bV.Billboard:Destroy()
								end)
								bV.Billboard = nil
								bV.Label = nil
							end
						end
						local function bO(bP, bQ)
							if not bP or not bQ then
								return _F
							end
							local cf, bR
							if bQ:IsA("Model") then
								local bS, bT, bU = _pc(bQ.GetBoundingBox, bQ)
								if bS and bT and bU then
									cf = bT
									bR = _vn(_mn(bU.X, 7), _mn(bU.Y, 9), _mn(bU.Z, 7))
								else
									local bV = bQ:FindFirstChild("HumanoidRootPart")
									if not bV then
										return _F
									end
									cf = bV.CFrame
									bR = _vn(4, 5.5, 2)
								end
							elseif bQ:IsA("BasePart") then
								cf = bQ.CFrame
								bR = bQ.Size
							else
								return _F
							end
							local bS = bR * 0.5
							local bT, bU = math.huge, math.huge
							local bV, bW = -math.huge, -math.huge
							local bX = _F
							for sx = -1, 1, 2 do
								for sy = -1, 1, 2 do
									for sz = -1, 1, 2 do
										local bY = (cf * _cf(bS.X * sx, bS.Y * sy, bS.Z * sz)).Position
										local bZ, b0 = bP:WorldToViewportPoint(bY)
										if bZ.Z > 0 then
											if b0 then
												bX = _T
											end
											if bZ.X < bT then
												bT = bZ.X
											end
											if bZ.Y < bU then
												bU = bZ.Y
											end
											if bZ.X > bV then
												bV = bZ.X
											end
											if bZ.Y > bW then
												bW = bZ.Y
											end
										end
									end
								end
							end
							if not bX or bT == math.huge then
								return _F
							end
							local bY = _mx(8, bV - bT)
							local bZ = _mx(12, bW - bU)
							return _T, bT, bU, bY, bZ
						end
						local function bP(bQ)
							local vp = bQ.ViewportSize
							local bR = _ts(aW.ESPTracerOrigin or "Bottom")
							if bR == "Top" then
								return _v2(vp.X * 0.5, 0)
							elseif bR == "Center" then
								return _v2(vp.X * 0.5, vp.Y * 0.5)
							end
							return _v2(vp.X * 0.5, vp.Y)
						end
						local function bQ(bR)
							local t = _mc(bR or 1, 0, 1)
							return _cr(_mf(255 * (1 - t)), _mf(255 * t), 45)
						end
						local function bR(bS, bT, bU, bV, bW, bX, bY, bZ, b0, b1)
							local b2 = bo[bS]
							if not b2 then
								b2 = bH(b1)
								if not b2 then
									return _F
								end
								bo[bS] = b2
							end
							local ok, x, y, w, h = bO(bT, bU)
							if not ok then
								bI(b2)
								return _T
							end
							local b3 = aW.ESPBoxTopColor or bW
							local b4 = aW.ESPBoxBotColor or bW
							if bY and b2.BoxTop and b2.BoxOutline then
								b2.BoxOutline.Position = _v2(x - 1, y - 1)
								b2.BoxOutline.Size = _v2(w + 2, h + 2)
								b2.BoxOutline.Visible = _T
								b2.BoxTop.Position = _v2(x, y)
								b2.BoxTop.Size = _v2(w, h)
								b2.BoxTop.Color = bW or b3
								b2.BoxTop.Visible = _T
								if aW.ESPGlow and b2.BoxGlow then
									b2.BoxGlow.Position = _v2(x, y)
									b2.BoxGlow.Size = _v2(w, h)
									b2.BoxGlow.Color = b4
									b2.BoxGlow.Transparency = _mc(1 - (_tn(aW.ESPGlowBotTrans) or 0.45), 0.05, 0.85)
									b2.BoxGlow.Visible = _T
								elseif b2.BoxGlow then
									b2.BoxGlow.Visible = _F
								end
							else
								if b2.BoxOutline then
									b2.BoxOutline.Visible = _F
								end
								if b2.BoxTop then
									b2.BoxTop.Visible = _F
								end
								if b2.BoxGlow then
									b2.BoxGlow.Visible = _F
								end
							end
							if bZ and bX ~= nil and b2.HealthOutline and b2.HealthFill then
								local b5 = 3
								local b6 = x - 6
								local b7 = _mc(bX, 0, 1)
								local b8 = _mx(1, h * b7)
								b2.HealthOutline.Position = _v2(b6 - 1, y - 1)
								b2.HealthOutline.Size = _v2(b5 + 2, h + 2)
								b2.HealthOutline.Visible = _T
								b2.HealthFill.Position = _v2(b6, y + (h - b8))
								b2.HealthFill.Size = _v2(b5, b8)
								b2.HealthFill.Color = bQ(b7)
								b2.HealthFill.Visible = _T
							else
								if b2.HealthOutline then
									b2.HealthOutline.Visible = _F
								end
								if b2.HealthFill then
									b2.HealthFill.Visible = _F
								end
							end
							if b0 and b2.Tracer then
								b2.Tracer.From = bP(bT)
								b2.Tracer.To = _v2(x + w * 0.5, y + h)
								b2.Tracer.Color = bW
								b2.Tracer.Visible = _T
							elseif b2.Tracer then
								b2.Tracer.Visible = _F
							end
							if b2.Label then
								b2.Label.Text = bV
								b2.Label.Color = bW
								b2.Label.Position = _v2(x + w * 0.5, y - 16)
								b2.Label.Font = bx
								b2.Label.Visible = _T
							end
							if b1 and bU:IsA("Model") and b2.Bones then
								local b5 = bU:FindFirstChild("UpperTorso") and bm or bn
								for i, ln in _ip(b2.Bones) do
									if ln then
										local b6 = b5[i]
										if b6 then
											local p1 = bU:FindFirstChild(b6[1])
											local p2 = bU:FindFirstChild(b6[2])
											if p1 and p1:IsA("BasePart") and p2 and p2:IsA("BasePart") then
												local v1, b7 = bT:WorldToViewportPoint(p1.Position)
												local v2, b8 = bT:WorldToViewportPoint(p2.Position)
												if v1.Z > 0 and v2.Z > 0 and (b7 or b8) then
													ln.From = _v2(v1.X, v1.Y)
													ln.To = _v2(v2.X, v2.Y)
													ln.Color = bW
													ln.Visible = _T
												else
													ln.Visible = _F
												end
											else
												ln.Visible = _F
											end
										else
											ln.Visible = _F
										end
									end
								end
							elseif b2.Bones then
								for _, ln in _ip(b2.Bones) do
									if ln then
										ln.Visible = _F
									end
								end
							end
							return _T
						end
						local function bS(bT)
							local bU = os.clock()
							if not bT and (bU - bu) < 0.35 then
								return
							end
							bu = bU
							if aW.YBMobESP and type(aS.collectLiveMobs) == "function" then
								br = aS.collectLiveMobs()
							elseif not aW.YBMobESP then
								br = {}
							end
							if aW.YBItemESP and type(aS.collectSpawnedItems) == "function" then
								bs = aS.collectSpawnedItems()
							elseif not aW.YBItemESP then
								bs = {}
							end
						end
						local function bT(bU, bV, bW)
							if not aW.PlayerESPEnabled or not a8 then
								if by == _F and type(aS.clearEspPrefix) == "function" then
									aS.clearEspPrefix("plr_")
									by = _T
								end
								bL("plr_")
								bM("plr_")
								return
							end
							by = _F
							local bX = bW and (aW.ESPBoxes or aW.ESPTracers or aW.ESPSkeleton or aW.ESPHealthBar)
							if bX and type(aS.clearEspPrefix) == "function" then
								aS.clearEspPrefix("plr_")
							end
							local bY = _tn(aW.PlayerESPMaxDist) or 3500
							local bZ = _ts(aW.ESPTargetPlayer or "All")
							local b0 = aW.ESPTargetOnly == _T and bZ ~= "All" and bZ ~= ""
							local b1 = aW.ESPNearestOnly == _T
							local b2 = aW.ESPIgnoreFriends == _T
							local b3 = aW.PlayerESPColor or _cr(0, 210, 255)
							local b4 = {}
							local b5, b6 = nil, math.huge
							for _, b7 in _ip(a8:GetPlayers()) do
								local b8 = "plr_" .. _ts(b7.UserId)
								local b9 = _T
								if b7 == a9 and not aW.ShowLocalESP then
									b9 = _F
								elseif b2 and bC(b7) then
									b9 = _F
								elseif (b0 or (bZ ~= "All" and bZ ~= "")) and b7.Name ~= bZ then
									b9 = _F
								end
								local b_ = b9 and b7.Character or nil
								if b9 and b_ and bd(b_) then
									local r = b_:FindFirstChild("HumanoidRootPart")
									local h = b_:FindFirstChildOfClass("Humanoid")
									local ca = (r and bV) and (r.Position - bV.Position).Magnitude or 0
									if ca <= bY and h then
										local cb = { key = b8, plr = b7, char = b_, hum = h, dist = ca }
										_tin(b4, cb)
										if ca < b6 and b7 ~= a9 then
											b6 = ca
											b5 = b7
										end
									end
								else
									bK(b8)
									bJ(b8)
								end
							end
							local b7 = {}
							for _, b8 in _ip(b4) do
								local b9 = _T
								if b1 and b5 and b8.plr ~= b5 then
									b9 = _F
								end
								if b9 then
									b7[b8.key] = _T
									local b_ = { b8.plr.DisplayName }
									if aW.ESPShowStand then
										local ca = be(b8.plr, "Stand")
										if ca then
											_tin(b_, "[" .. ca .. "]")
										end
									end
									_tin(b_, _sf("[%dm]", _mf(b8.dist)))
									_tin(b_, _sf("(%d/%d)", _mf(b8.hum.Health), _mf(b8.hum.MaxHealth)))
									local ca = _tcc(b_, " ")
									local cb = b8.hum.MaxHealth > 0 and (b8.hum.Health / b8.hum.MaxHealth) or 1
									if bX then
										bR(
											b8.key,
											bU,
											b8.char,
											ca,
											b3,
											cb,
											aW.ESPBoxes,
											aW.ESPHealthBar,
											aW.ESPTracers,
											aW.ESPSkeleton
										)
										if aW.ESPChams then
											bN(b8.key, b8.char, ca, b3, b3, _T, _F)
										else
											bK(b8.key)
										end
									else
										bJ(b8.key)
										if aW.ESPChams then
											bN(b8.key, b8.char, ca, b3, b3, _T, _T)
										else
											bK(b8.key)
										end
									end
								end
							end
							for k in _pr(bo) do
								if k:sub(1, 4) == "plr_" and not b7[k] then
									bJ(k)
								end
							end
							for k in _pr(bq) do
								if k:sub(1, 4) == "plr_" and not b7[k] then
									bK(k)
								end
							end
						end
						local function bU(bV, bW, bX)
							if not aW.YBMobESP then
								if not bz and type(aS.clearEspPrefix) == "function" then
									aS.clearEspPrefix("mob_")
									bz = _T
								end
								bL("mob_")
								bM("mob_")
								return
							end
							bz = _F
							local bY = _tn(aW.YBMobESPMaxDist) or 2500
							local bZ = _ts(aW.YBMobESPFilter or "All")
							local b0 = aW.YBMobESPColor or _cr(255, 105, 80)
							local b1 = bX and (aW.YBMobESPBoxes or aW.ESPTracers or aW.ESPHealthBar)
							if b1 and type(aS.clearEspPrefix) == "function" then
								aS.clearEspPrefix("mob_")
							end
							local b2 = {}
							for _, b3 in _ip(br) do
								if b3 and b3.Parent and bd(b3) then
									local b4 = bD(b3.Name)
									if bZ ~= "Bosses Only" or b4 then
										local r = b3:FindFirstChild("HumanoidRootPart")
										local h = b3:FindFirstChildOfClass("Humanoid")
										local b5 = (r and bW) and (r.Position - bW.Position).Magnitude or 0
										if r and h and b5 <= bY then
											local b6 = "mob_" .. _ts(b3:GetDebugId())
											b2[b6] = _T
											local b7 = b4 and _cr(255, 75, 75) or b0
											local b8 = _sf(
												"%s%s [%dm] (%d)",
												b4 and "[BOSS] " or "",
												b3.Name,
												_mf(b5),
												_mf(h.Health)
											)
											local b9 = h.MaxHealth > 0 and (h.Health / h.MaxHealth) or 1
											if b1 then
												bR(b6, bV, b3, b8, b7, b9, aW.YBMobESPBoxes, aW.ESPHealthBar, _F, _F)
												if aW.ESPChams then
													bN(b6, b3, b8, b7, b7, _T, _F)
												else
													bK(b6)
												end
											else
												bJ(b6)
												bN(b6, b3, b8, b7, b7, aW.ESPChams, _T)
											end
										end
									end
								end
							end
							for k in _pr(bo) do
								if k:sub(1, 4) == "mob_" and not b2[k] then
									bJ(k)
								end
							end
							for k in _pr(bq) do
								if k:sub(1, 4) == "mob_" and not b2[k] then
									bK(k)
								end
							end
						end
						local function bV(bW, bX, bY)
							if not aW.YBItemESP then
								if not bA and type(aS.clearEspPrefix) == "function" then
									aS.clearEspPrefix("item_")
									bA = _T
								end
								bL("item_")
								bM("item_")
								return
							end
							bA = _F
							local bZ = _tn(aW.YBItemESPMaxDist) or 3000
							local b0 = aW.YBItemESPColor or _cr(255, 225, 70)
							local b1 = bY and aW.YBItemESPBoxes
							if b1 and type(aS.clearEspPrefix) == "function" then
								aS.clearEspPrefix("item_")
							end
							local b2 = {}
							for _, b3 in _ip(bs) do
								local b4 = b3 and b3.Part
								if b4 and b4.Parent then
									local b5 = _T
									if
										aW.YBItemESPOnlySelected
										and type(aW.MAIN_ItemsToFarm) == "table"
										and next(aW.MAIN_ItemsToFarm) ~= nil
									then
										b5 = _F
										for b6, on in _pr(aW.MAIN_ItemsToFarm) do
											if on and b3.Name:lower():find(b6:lower(), 1, _T) then
												b5 = _T
												break
											end
										end
									end
									if b5 and aW.YBItemESPRareOnly and not bE(b3.Name) then
										b5 = _F
									end
									if b5 then
										local b6 = b4:IsA("BasePart") and b4.Position
											or (b4:IsA("Model") and b4:GetPivot().Position)
										local b7 = (b6 and bX) and (b6 - bX.Position).Magnitude or 0
										if b6 and b7 <= bZ then
											local b8 = "item_" .. _ts(b4:GetDebugId())
											b2[b8] = _T
											local b9 = bE(b3.Name)
											local b_ = b9 and _cr(255, 195, 45) or b0
											local ca = _sf("%s%s [%dm]", b9 and "* " or "", b3.Name, _mf(b7))
											if b1 then
												bR(b8, bW, b4, ca, b_, nil, _T, _F, b9 and aW.ESPTracers, _F)
												if aW.ESPChams then
													bN(b8, b4, ca, b_, b_, _T, _F)
												else
													bK(b8)
												end
											else
												bJ(b8)
												bN(b8, b4, ca, b_, b_, aW.ESPChams, _T)
											end
										end
									end
								end
							end
							for k in _pr(bo) do
								if k:sub(1, 5) == "item_" and not b2[k] then
									bJ(k)
								end
							end
							for k in _pr(bq) do
								if k:sub(1, 5) == "item_" and not b2[k] then
									bK(k)
								end
							end
						end
						local function bW()
							local bX = type(aS.getPlayerNames) == "function" and aS.getPlayerNames() or { "All" }
							if aT and aT.Options then
								for _, bY in _ip({
									"ESPTargetPlayer",
									"PF_PlayerSelect",
									"SA_TargetName",
									"TP_PlayerTarget",
									"SpectateTargetPlayer",
								}) do
									local bZ = aT.Options[bY]
									if bZ and type(bZ.SetValues) == "function" then
										_pc(function()
											bZ:SetValues(bX)
										end)
									end
								end
							end
							return bX
						end
						local function bX()
							for k in _pr(bo) do
								bJ(k)
							end
							bL("")
							if type(aS.clearEspPrefix) == "function" then
								aS.clearEspPrefix("")
							end
						end
						local function bY()
							if S.Unloaded then
								return
							end
							local bZ = aW.PlayerESPEnabled or aW.YBMobESP or aW.YBItemESP
							if not bZ then
								if next(bo) ~= nil or next(bq) ~= nil then
									bX()
								end
								return
							end
							local b0 = ba()
							local b1 = bc()
							if not b0 or not b1 then
								return
							end
							bS(_F)
							local b2 = a_() ~= nil
							bT(b0, b1, b2)
							bU(b0, b1, b2)
							bV(b0, b1, b2)
						end
						if a8 then
							a2("M03_PlayerAdded")
							aX.M03_PlayerAdded = a8.PlayerAdded:Connect(function()
								_tkd(0.25, bW)
							end)
							a2("M03_PlayerRemoving")
							aX.M03_PlayerRemoving = a8.PlayerRemoving:Connect(function(bZ)
								if bZ then
									local b0 = "plr_" .. _ts(bZ.UserId)
									bK(b0)
									bJ(b0)
									if type(aS.clearEspEntry) == "function" then
										aS.clearEspEntry(b0)
									end
								end
								_tkd(0.25, bW)
							end)
						end
						if a3 and not a7.EspUiBuilt then
							a7.EspUiBuilt = _T
							local bZ = a3:AddGroupbox("ESP Style & Visuals", "brush")
							a7.safeAddToggle(bZ, "ESPBoxes", {
								Text = "2D Boxes",
								Description = "Draws Slimetime 2D boxes around ESP targets",
								Default = aW.ESPBoxes,
								Callback = function(v)
									aW.ESPBoxes = v == _T
								end,
							})
							a7.safeAddToggle(bZ, "ESPGlow", {
								Text = "Box Glow",
								Description = "Add a glow fill inside the ESP boxes",
								Default = aW.ESPGlow,
								Callback = function(v)
									aW.ESPGlow = v == _T
								end,
							})
							a7.safeAddSlider(bZ, "ESPGlowBotTrans", {
								Text = "Glow Bot Trans",
								Description = "How see-through the glow's bottom is",
								Default = aW.ESPGlowBotTrans,
								Min = 0,
								Max = 1,
								Decimals = 2,
								Callback = function(v)
									aW.ESPGlowBotTrans = _tn(v) or 0.45
								end,
							})
							a7.safeAddColorPicker(bZ, "ESPBoxTopColor", {
								Text = "Box Top Color",
								Default = aW.ESPBoxTopColor,
								Callback = function(c)
									aW.ESPBoxTopColor = c
								end,
							})
							a7.safeAddColorPicker(bZ, "ESPBoxBotColor", {
								Text = "Box Bot Color",
								Default = aW.ESPBoxBotColor,
								Callback = function(c)
									aW.ESPBoxBotColor = c
								end,
							})
							a7.safeAddToggle(bZ, "ESPChams", {
								Text = "Chams (Highlight)",
								Description = "See every target through walls",
								Default = aW.ESPChams,
								Callback = function(v)
									aW.ESPChams = v == _T
								end,
							})
							a7.safeAddToggle(bZ, "ESPHealthBar", {
								Text = "Health Bar",
								Default = aW.ESPHealthBar,
								Callback = function(v)
									aW.ESPHealthBar = v == _T
								end,
							})
							a7.safeAddToggle(bZ, "ESPSkeleton", {
								Text = "Skeleton ESP",
								Default = aW.ESPSkeleton,
								Callback = function(v)
									aW.ESPSkeleton = v == _T
								end,
							})
							a7.safeAddToggle(bZ, "ESPTracers", {
								Text = "Tracers",
								Default = aW.ESPTracers,
								Callback = function(v)
									aW.ESPTracers = v == _T
								end,
							})
							a7.safeAddDropdown(bZ, "ESPTracerOrigin", {
								Text = "Tracer Origin",
								Values = { "Bottom", "Center", "Top" },
								Default = aW.ESPTracerOrigin,
								Callback = function(v)
									aW.ESPTracerOrigin = _ts(v or "Bottom")
								end,
							})
							a7.safeAddDropdown(bZ, "ESPFont", {
								Text = "ESP Font",
								Values = bh,
								Default = aW.ESPFont,
								Callback = function(v)
									aW.ESPFont = _ts(v or "JetBrains Mono")
									bB(aW.ESPFont)
								end,
							})
							local b0 = a3:AddGroupbox("ESP Filters & Ranges", "filter")
							a7.safeAddToggle(b0, "ESPShowStand", {
								Text = "Show Player Stand",
								Default = aW.ESPShowStand,
								Callback = function(v)
									aW.ESPShowStand = v == _T
								end,
							})
							a7.safeAddToggle(b0, "ESPTargetOnly", {
								Text = "Target Only",
								Description = "Only show ESP on the selected target",
								Default = aW.ESPTargetOnly,
								Callback = function(v)
									aW.ESPTargetOnly = v == _T
								end,
							})
							a7.safeAddToggle(b0, "ESPNearestOnly", {
								Text = "Nearest Player Only",
								Default = aW.ESPNearestOnly,
								Callback = function(v)
									aW.ESPNearestOnly = v == _T
								end,
							})
							a7.safeAddToggle(b0, "ESPIgnoreFriends", {
								Text = "Ignore Friends",
								Default = aW.ESPIgnoreFriends,
								Callback = function(v)
									aW.ESPIgnoreFriends = v == _T
								end,
							})
							a7.safeAddToggle(b0, "ShowLocalESP", {
								Text = "Local Player ESP",
								Default = aW.ShowLocalESP,
								Callback = function(v)
									aW.ShowLocalESP = v == _T
								end,
							})
							b0:AddButton({
								Text = "Refresh Players",
								Callback = function()
									bf("Player ESP", "Player ESP list refreshed", 2)
								end,
							})
							a7.safeAddSlider(b0, "PlayerESPMaxDist", {
								Text = "Player Max Distance",
								Default = aW.PlayerESPMaxDist,
								Min = 200,
								Max = 6000,
								Decimals = 0,
								Suffix = "m",
								Callback = function(v)
									aW.PlayerESPMaxDist = _tn(v) or 3500
								end,
							})
							a7.safeAddSlider(b0, "YBMobESPMaxDist", {
								Text = "Mob Max Distance",
								Default = aW.YBMobESPMaxDist,
								Min = 200,
								Max = 5000,
								Decimals = 0,
								Suffix = "m",
								Callback = function(v)
									aW.YBMobESPMaxDist = _tn(v) or 2500
								end,
							})
							a7.safeAddDropdown(b0, "YBMobESPFilter", {
								Text = "Mob ESP Filter",
								Values = { "All", "Bosses Only" },
								Default = aW.YBMobESPFilter,
								Callback = function(v)
									aW.YBMobESPFilter = _ts(v or "All")
								end,
							})
							a7.safeAddToggle(b0, "YBMobESPBoxes", {
								Text = "Mob 2D Boxes",
								Default = aW.YBMobESPBoxes,
								Callback = function(v)
									aW.YBMobESPBoxes = v == _T
								end,
							})
							a7.safeAddToggle(b0, "YBItemESPBoxes", {
								Text = "Item 2D Boxes",
								Default = aW.YBItemESPBoxes,
								Callback = function(v)
									aW.YBItemESPBoxes = v == _T
								end,
							})
							a7.safeAddToggle(b0, "YBItemESPOnlySelected", {
								Text = "Only Selected Farm Items",
								Default = aW.YBItemESPOnlySelected,
								Callback = function(v)
									aW.YBItemESPOnlySelected = v == _T
								end,
							})
							a7.safeAddToggle(b0, "YBItemESPRareOnly", {
								Text = "Rare Items Only",
								Default = aW.YBItemESPRareOnly,
								Callback = function(v)
									aW.YBItemESPRareOnly = v == _T
								end,
							})
							a7.safeAddSlider(b0, "YBItemESPMaxDist", {
								Text = "Item Max Distance",
								Default = aW.YBItemESPMaxDist,
								Min = 200,
								Max = 6000,
								Decimals = 0,
								Suffix = "m",
								Callback = function(v)
									aW.YBItemESPMaxDist = _tn(v) or 3000
								end,
							})
							b0:AddButton({
								Text = "Clear ESP Cache",
								Description = "Removes all active ESP drawings and highlights",
								Callback = function()
									bX()
									bf("ESP", "Cleared all ESP drawings and highlights.", 2)
								end,
							})
						end
						a6.setEspFont = bB
						a6.clearAllEsp = bX
						a6.refreshEsp = bY
						a6.refreshPlayerDropdowns = bW
						a6.isBossMob = bD
						a6.isRareYbaItem = bE
						a7.renderEspFrame = bY
						a7.clearAllEsp = bX
						a7.refreshAllPlayerDropdowns = bW
					end
					do
						local a8 = a7.Services.Players
						local a9 = a7.Services.RunService
						local a_ = a7.Services.TweenService
						local ba = a7.Services.UserInputService
						local bc = a7.LocalPlayer
						local bd = a7.getCamera
						local be = a7.getCharacter
						local bf = a7.getRoot
						local bh = a7.getHumanoid
						local bi = a7.isAliveChar
						local bj = a7.notify
						local bk = {
							["Safe Zone"] = _cf(0, 220, 0),
							["Train Station"] = _cf(-215, 3, -445),
							["Naples' Sewers"] = _cf(-350, -35, 110),
							["Coliseum"] = _cf(-685, 3, -155),
							["Parking Lot"] = _cf(255, 3, -165),
							["Prison Bridge"] = _cf(1080, 3, 220),
							["Merchants Keep"] = _cf(-110, 3, 290),
							["Tallest Peak"] = _cf(-135, 315, -180),
							["Arcade"] = _cf(250, 3, -380),
							["Cafe"] = _cf(-80, 3, -320),
							["Pizza Shop"] = _cf(-40, 3, -460),
							["Main Gate"] = _cf(-165, 3, -25),
							["Diavolo Castle"] = _cf(-520, 45, 290),
							["Train To Hell"] = _cf(430, 3, 185),
						}
						if type(aS.LOCATION_POSITIONS) == "table" then
							for k, v in _pr(aS.LOCATION_POSITIONS) do
								bk[k] = v
							end
						end
						local bl = {
							"HumanoidRootPart",
							"Head",
							"Torso",
							"UpperTorso",
							"LowerTorso",
							"LeftArm",
							"RightArm",
							"LeftLeg",
							"RightLeg",
							"LeftUpperArm",
							"LeftLowerArm",
							"LeftHand",
							"RightUpperArm",
							"RightLowerArm",
							"RightHand",
							"LeftUpperLeg",
							"LeftLowerLeg",
							"LeftFoot",
							"RightUpperLeg",
							"RightLowerLeg",
							"RightFoot",
						}
						local bm = 0
						local bn = {}
						local bo = {}
						local bq = nil
						local br = _F
						local bs = 0
						local bt = 0
						local bu = nil
						local bw = nil
						local bx = 0
						local by = nil
						local bz = nil
						local bA = nil
						local bB = {}
						local function bC(bD)
							if _tf(bD) == "CFrame" then
								return bD
							elseif _tf(bD) == "Vector3" then
								return _cf(bD)
							elseif _tf(bD) == "Instance" then
								if bD:IsA("Model") then
									return bD:GetPivot()
								elseif bD:IsA("BasePart") then
									return bD.CFrame
								end
							end
							return nil
						end
						local function bD()
							bm += 1
						end
						local function bE()
							bm = _mx(0, bm - 1)
							if bm == 0 and not aW.Noclip and not (aW.Fly and aW.YBFlyNoClip) then
								local bF = be()
								if bF then
									for _, p in _ip(bF:GetDescendants()) do
										if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
											p.CanCollide = _T
										end
									end
								end
							end
						end
						local function bF(bG)
							if not bG then
								return
							end
							for _, bH in _ip(bl) do
								local p = bG:FindFirstChild(bH)
								if p and p:IsA("BasePart") and p.CanCollide then
									p.CanCollide = _F
								end
							end
							for _, p in _ip(bG:GetDescendants()) do
								if p:IsA("BasePart") and p.CanCollide then
									p.CanCollide = _F
								end
							end
						end
						local function bG()
							local bH = be()
							if not bH then
								return
							end
							for _, p in _ip(bH:GetDescendants()) do
								if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
									p.CanCollide = _T
								end
							end
						end
						local function bH()
							br = _T
							if bq then
								_pc(function()
									bq:Cancel()
								end)
								bq = nil
							end
						end
						local function bI(bJ, bK)
							local bL = bf()
							if not bL or not bJ then
								return _F
							end
							br = _F
							bD()
							local bM = bL.Position
							local bN = bJ.Position
							local bO = (bN - bM).Magnitude
							local bP = _mx(_tn(bK) or _tn(aW.YBTravelSpeed) or 240, 20)
							if bO <= 35 then
								bL.AssemblyLinearVelocity = _V3.zero
								bL.CFrame = bJ
								bE()
								return _T
							end
							local bQ = _mc(bO / bP, 0.08, 12)
							local bR = os.clock()
							local ok = _F
							local bS = 0
							local bT = math.ceil(bQ / 0.016) + 20
							while not S.Unloaded and not br do
								bS += 1
								local bU = bf()
								if not bU or not bU.Parent or not bi(be()) then
									break
								end
								local bV = _mn((os.clock() - bR) / bQ, 1)
								local bW = bM:Lerp(bN, bV)
								bU.AssemblyLinearVelocity = _V3.zero
								bU.AssemblyAngularVelocity = _V3.zero
								bU.CFrame = _cf(bW) * bJ.Rotation
								if bV >= 1 or bS >= bT then
									bU.CFrame = bJ
									ok = _T
									break
								end
								if a9 then
									a9.Heartbeat:Wait()
								else
									_tkw(0.016)
								end
							end
							bE()
							return ok
						end
						local function bJ(bK, bL)
							local bM = bf()
							if not bM or not bK or not a_ then
								return _F
							end
							bH()
							bD()
							local bN = (bK.Position - bM.Position).Magnitude
							local bO = _mx(_tn(bL) or _tn(aW.YBTravelSpeed) or 240, 20)
							if bN <= 35 then
								bM.AssemblyLinearVelocity = _V3.zero
								bM.CFrame = bK
								bE()
								return _T
							end
							local bP = _mc(bN / bO, 0.08, 12)
							local tw = a_:Create(bM, _tw(bP, Enum.EasingStyle.Linear), { CFrame = bK })
							bq = tw
							tw:Play()
							local bQ = _F
							tw.Completed:Once(function()
								bQ = _T
							end)
							local bR = 0
							local bS = math.ceil(bP / 0.03) + 12
							while not bQ and bR < bS and not S.Unloaded do
								bR += 1
								if not bf() or not bi(be()) then
									_pc(function()
										tw:Cancel()
									end)
									break
								end
								local r = bf()
								if r then
									r.AssemblyLinearVelocity = _V3.zero
								end
								_tkw(0.03)
							end
							if not bQ and bR >= bS then
								local r = bf()
								if r then
									r.CFrame = bK
								end
								bQ = _T
							end
							if bq == tw then
								bq = nil
							end
							bE()
							return bQ
						end
						local function bK(bL, bM)
							local bN = bC(bL)
							if not bN then
								return _F
							end
							local bO = bf()
							if not bO then
								return _F
							end
							local bP = _ts(bM or aW.YBTravelMethod or aW.MAIN_ItemFarmMethod or "Tween")
							local bQ = (bO.Position - bN.Position).Magnitude
							if bQ > 400 and bP ~= "Instant" then
								_tkw(0.15)
							end
							if bP == "Instant" or bQ <= 35 then
								bO.AssemblyLinearVelocity = _V3.zero
								bO.CFrame = bN
								return _T
							elseif bP == "Lerp" then
								return bI(bN, aW.YBTravelSpeed)
							end
							return bJ(bN, aW.YBTravelSpeed)
						end
						local function bL()
							local bM = bf()
							if not bM then
								return _F
							end
							local bN = workspace and workspace.FallenPartsDestroyHeight or -500
							local p = bM.Position
							if p.Y < bN + 100 then
								bM.Position = _vn(p.X, bN + 180, p.Z)
							end
							bM.Anchored = _T
							bM.AssemblyLinearVelocity = _V3.zero
							return _T
						end
						local function bM()
							local bN = bf()
							if not bN or not workspace then
								return nil
							end
							local bO = _iw("Part")
							bO.Name = "ZeroTempSafePlatform_" .. _ts(math.random(1000, 99999))
							bO.Anchored = _T
							bO.CanCollide = _T
							bO.Size = _vn(120, 2, 120)
							bO.Transparency = 1
							bO.CFrame = bN.CFrame * _cf(0, 206, 0)
							bO.Parent = workspace
							_tin(bB, bO)
							bN.AssemblyLinearVelocity = _V3.zero
							bN.CFrame = bO.CFrame * _cf(0, 5, 0)
							return bO
						end
						local function bN()
							for i, p in _ip(bB) do
								if p and p.Parent then
									_pc(function()
										p:Destroy()
									end)
								end
								bB[i] = nil
							end
						end
						local function bO(bP)
							if not bP then
								return
							end
							_pc(function()
								bP:SetStateEnabled(Enum.HumanoidStateType.Jumping, _T)
								bP:SetStateEnabled(Enum.HumanoidStateType.Freefall, _T)
								bP:SetStateEnabled(Enum.HumanoidStateType.Running, _T)
								if bP.UseJumpPower then
									if bP.JumpPower <= 0 then
										bP.JumpPower = 50
									end
								elseif bP.JumpHeight <= 0 then
									bP.JumpHeight = 7.2
								end
							end)
						end
						local function bP(bQ)
							local bR = os.clock()
							local bS = _mx(_tn(aW.LOCAL_DashDelay) or 0.4, 0.05)
							if (bR - bs) < bS then
								return _F
							end
							local bT = bf()
							local bU = bh()
							local bV = bd()
							if not bT or not bU or bU.Health <= 0 then
								return _F
							end
							bs = bR
							local bW = bQ
							if not bW or bW.Magnitude < 0.05 then
								if bU.MoveDirection.Magnitude > 0.05 then
									bW = bU.MoveDirection
								elseif bV then
									local bX = bV.CFrame.LookVector
									bW = _vn(bX.X, 0, bX.Z)
								else
									bW = bT.CFrame.LookVector
								end
							end
							if bW.Magnitude < 0.01 then
								bW = bT.CFrame.LookVector
							end
							local bX = _mc(_tn(aW.LOCAL_DashPower) or 80, 15, 250)
							local bY = bT.AssemblyLinearVelocity
							bT.AssemblyLinearVelocity = bW.Unit * bX + _vn(0, _mx(bY.Y, 12), 0)
							return _T
						end
						local function bQ(bR)
							aW.YBFreezeCharacter = bR == _T
							local bS = bf()
							if not bS then
								return
							end
							if aW.YBFreezeCharacter then
								bS.AssemblyLinearVelocity = _V3.zero
								bS.AssemblyAngularVelocity = _V3.zero
								bS.Anchored = _T
							else
								bS.Anchored = _F
							end
						end
						local function bR()
							for bS, bT in _pr(bn) do
								if bS and bS.Parent then
									_pc(function()
										bS.Transparency = bT
									end)
								end
								bn[bS] = nil
							end
						end
						local function bS()
							if not aW.YBInvisibility then
								if next(bn) ~= nil then
									bR()
								end
								return
							end
							local bT = be()
							if not bT then
								return
							end
							for _, bU in _ip(bT:GetDescendants()) do
								if bU:IsA("BasePart") and bU.Name ~= "HumanoidRootPart" then
									if bn[bU] == nil then
										bn[bU] = bU.Transparency
									end
									if bU.Transparency ~= 1 then
										bU.Transparency = 1
									end
								elseif bU:IsA("Decal") then
									if bn[bU] == nil then
										bn[bU] = bU.Transparency
									end
									if bU.Transparency ~= 1 then
										bU.Transparency = 1
									end
								end
							end
						end
						local function bT(bU)
							local bV = be()
							local bW = bh(bV)
							if not bW then
								bj("Scale", "No character found.", 2)
								return _F
							end
							local s = _mc(_tn(bU) or 1, 0.35, 3.0)
							for _, bX in _ip({ "BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale" }) do
								local bY = bW:FindFirstChild(bX)
								if bY and bY:IsA("NumberValue") then
									if bo[bX] == nil then
										bo[bX] = bY.Value
									end
									bY.Value = s
								end
							end
							return _T
						end
						local function bU()
							local bV = bh()
							if not bV then
								return
							end
							for bW, bX in _pr(bo) do
								local bY = bV:FindFirstChild(bW)
								if bY and bY:IsA("NumberValue") then
									bY.Value = bX
								end
								bo[bW] = nil
							end
						end
						local function bV()
							local bW = {}
							local bX = {}
							local bY = workspace and workspace:FindFirstChild("Dialogues")
							if bY then
								for _, bZ in _ip(bY:GetChildren()) do
									if not bX[bZ.Name] then
										bX[bZ.Name] = _T
										_tin(bW, bZ.Name)
									end
								end
							end
							local bZ = workspace and workspace:FindFirstChild("NPCs")
							if bZ then
								for _, b0 in _ip(bZ:GetChildren()) do
									if not bX[b0.Name] then
										bX[b0.Name] = _T
										_tin(bW, b0.Name)
									end
								end
							end
							table.sort(bW)
							return bW
						end
						local function bW(bX)
							if not bX or bX == "" then
								return nil
							end
							local bY = bX:lower()
							for _, bZ in _ip({ "Dialogues", "NPCs", "Living" }) do
								local b0 = workspace and workspace:FindFirstChild(bZ)
								if b0 then
									local b1 = b0:FindFirstChild(bX)
									if b1 then
										return b1
									end
									for _, b2 in _ip(b0:GetChildren()) do
										if b2.Name:lower():find(bY, 1, _T) then
											return b2
										end
									end
								end
							end
							return nil
						end
						local function bX()
							aW.SpectateEnabled = _F
							a2("M03_SpectateGuard")
							local bY = bd()
							local bZ = bh()
							if bY then
								if bZ then
									bY.CameraSubject = bZ
								elseif bz and bz.Parent then
									bY.CameraSubject = bz
								end
								bY.CameraType = bA or Enum.CameraType.Custom
							end
							bz = nil
							bA = nil
						end
						local function bY(bZ)
							local b0 = _ts(bZ or aW.SpectateTargetPlayer or "")
							if b0 == "" or b0 == "All" or not a8 then
								bX()
								bj("Spectate", "Pick a specific player to spectate.", 3)
								return _F
							end
							local b1 = a8:FindFirstChild(b0)
							if not b1 or b1 == bc then
								bX()
								bj("Spectate", "Player not found: " .. b0, 3)
								return _F
							end
							local b2 = bd()
							if not b2 then
								return _F
							end
							if not bz then
								bz = b2.CameraSubject
								bA = b2.CameraType
							end
							aW.SpectateEnabled = _T
							bj("Spectate", "Spectating " .. b1.DisplayName, 2)
							return _T
						end
						local function bZ()
							if not aW.SpectateEnabled or not a8 then
								return
							end
							local b0 = _ts(aW.SpectateTargetPlayer or "")
							local b1 = a8:FindFirstChild(b0)
							if not b1 or not b1.Parent then
								bX()
								bj("Spectate", "Target player left; camera restored.", 2)
								return
							end
							local b2 = bd()
							local b3 = b1.Character
							local b4 = b3 and b3:FindFirstChildOfClass("Humanoid")
							if b2 and b4 and b2.CameraSubject ~= b4 then
								b2.CameraSubject = b4
							end
						end
						local function b0()
							local bp = bc and bc:FindFirstChild("Backpack")
							if not bp then
								bj("ClickTP", "Backpack not ready.", 2)
								return _F
							end
							local b1 = bp:FindFirstChild("ClickTP")
							if b1 then
								b1:Destroy()
							end
							local b2 = _iw("Tool")
							b2.Name = "ClickTP"
							b2.RequiresHandle = _F
							b2.CanBeDropped = _F
							b2.ToolTip = "Teleport to mouse click"
							local b3 = _F
							b2.Activated:Connect(function()
								if b3 or not bc then
									return
								end
								b3 = _T
								_tkd(0.08, function()
									b3 = _F
								end)
								local b4 = bf()
								local b5, b6 = _pc(function()
									return bc:GetMouse()
								end)
								if b4 and b5 and b6 and b6.Hit then
									b4.AssemblyLinearVelocity = _V3.zero
									b4.CFrame = _cf(b6.Hit.Position + _vn(0, 3, 0))
								end
							end)
							b2.Parent = bp
							bj("ClickTP", "Added ClickTP to backpack.", 3)
							return _T
						end
						local function b1()
							if not aW.YBAutoRetreat then
								return
							end
							local b2 = bh()
							local b3 = bf()
							if not b2 or not b3 or b2.Health <= 0 or b2.MaxHealth <= 0 then
								return
							end
							local b4 = (b2.Health / b2.MaxHealth) * 100
							local b5 = _tn(aW.YBRetreatAt) or 25
							if b4 <= b5 and (os.clock() - bt) >= 5 then
								bt = os.clock()
								bu = b3.CFrame
								local b6 = bk["Safe Zone"] or _cf(0, 220, 0)
								_tks(function()
									bK(b6, "Instant")
								end)
								bj("Auto Retreat", _sf("HP %.0f%% <= %d%% — retreated to Safe Zone!", b4, b5), 4)
							end
						end
						local function b2(b3, b4)
							local b5 = _V3.zero
							if ba and b3 then
								if ba:IsKeyDown(Enum.KeyCode.W) then
									b5 += b3.CFrame.LookVector
								end
								if ba:IsKeyDown(Enum.KeyCode.S) then
									b5 -= b3.CFrame.LookVector
								end
								if ba:IsKeyDown(Enum.KeyCode.D) then
									b5 += b3.CFrame.RightVector
								end
								if ba:IsKeyDown(Enum.KeyCode.A) then
									b5 -= b3.CFrame.RightVector
								end
								if ba:IsKeyDown(Enum.KeyCode.Space) then
									b5 += _vn(0, 1, 0)
								end
								if ba:IsKeyDown(Enum.KeyCode.LeftShift) then
									b5 -= _vn(0, 1, 0)
								end
							end
							if b5.Magnitude < 0.05 and b4 and b4.MoveDirection.Magnitude > 0.05 then
								b5 = b4.MoveDirection
							end
							return b5
						end
						local function b3(dt)
							if S.Unloaded then
								return
							end
							local b4 = be()
							local b5 = bf(b4)
							local b6 = bh(b4)
							local b7 = bd()
							if aW.Fly and b5 and b6 and b7 then
								local b8 = _ts(aW.YBFlyMethod or "BodyVelocity")
								if b8 == "CFrame" then
									if aZ.FlyBV then
										aZ.FlyBV:Destroy()
										aZ.FlyBV = nil
									end
									if aZ.FlyBG then
										aZ.FlyBG:Destroy()
										aZ.FlyBG = nil
									end
									b6.PlatformStand = _T
									b5.AssemblyLinearVelocity = _V3.zero
									b5.AssemblyAngularVelocity = _V3.zero
									local b9 = b2(b7, b6)
									local b_ = _tn(aW.YBFlySpeed) or 90
									if b9.Magnitude > 0.01 then
										b5.CFrame = _cf(b5.Position + b9.Unit * (b_ * dt)) * b7.CFrame.Rotation
									else
										b5.CFrame = _cf(b5.Position) * b7.CFrame.Rotation
									end
								elseif bw == "CFrame" then
									b6.PlatformStand = _F
								end
								bw = b8
							elseif bw == "CFrame" and b6 then
								b6.PlatformStand = _F
								bw = nil
							end
							if aW.YBSpinbot and b5 and b6 and b6.Health > 0 then
								if by == nil then
									by = b6.AutoRotate
								end
								b6.AutoRotate = _F
								local b8 = _tn(aW.YBSpinSpeed) or 20
								bx = (bx + b8 * dt) % (math.pi * 2)
								local b9 = b5.Position
								b5.CFrame = _cf(b9) * _ca(0, bx, 0)
							elseif by ~= nil and b6 then
								b6.AutoRotate = by
								by = nil
							end
							bZ()
						end
						local function b4(dt)
							if S.Unloaded then
								return
							end
							local b5 = be()
							local b6 = bf(b5)
							local b7 = bh(b5)
							if aW.Speedhack and b6 and b7 and b7.Health > 0 then
								if aW.YBSpeedMethod == "CFrame" and b7.MoveDirection.Magnitude > 0.05 then
									local b8 = _mx((_tn(aW.YBSpeed) or 42) - 16, 0)
									b6.CFrame = b6.CFrame + b7.MoveDirection.Unit * (b8 * dt)
								end
							end
							if aW.YBBunnyHop and b7 and b7.Health > 0 then
								if b7.MoveDirection.Magnitude > 0.1 and b7.FloorMaterial ~= Enum.Material.Air then
									bO(b7)
									b7.Jump = _T
								end
							end
							if b5 and (aW.Noclip or (aW.Fly and aW.YBFlyNoClip) or bm > 0) then
								bF(b5)
							end
							if aW.YBFreezeCharacter and b6 then
								b6.AssemblyLinearVelocity = _V3.zero
								b6.AssemblyAngularVelocity = _V3.zero
								b6.Anchored = _T
							end
							bS()
							b1()
						end
						if ba then
							a2("M03_TravelInputBegan")
							aX.M03_TravelInputBegan = ba.InputBegan:Connect(function(b5, b6)
								if b6 or S.Unloaded then
									return
								end
								if aW.LOCAL_InfiniteDash and b5.KeyCode == Enum.KeyCode.Q then
									bP()
								end
								if aW.YBInfJump and b5.KeyCode == Enum.KeyCode.Space then
									local b7 = bh()
									if b7 then
										bO(b7)
									end
								end
							end)
						end
						if bc then
							a2("M03_CharAddedTravel")
							aX.M03_CharAddedTravel = bc.CharacterAdded:Connect(function()
								bn = {}
								bo = {}
								by = nil
								if aW.YBFreezeCharacter then
									aW.YBFreezeCharacter = _F
								end
							end)
						end
						if a4 and not a7.TravelUiBuilt then
							a7.TravelUiBuilt = _T
							local b5 = a4:AddGroupbox("Dash, Jump & Spin", "zap")
							a7.safeAddDropdown(b5, "YBFlyMethod", {
								Text = "Fly Method",
								Values = { "BodyVelocity", "CFrame" },
								Default = aW.YBFlyMethod,
								Callback = function(v)
									aW.YBFlyMethod = _ts(v or "BodyVelocity")
								end,
							})
							a7.safeAddToggle(b5, "YBFlyNoClip", {
								Text = "Fly Noclip",
								Description = "Walk through walls automatically while flying",
								Default = aW.YBFlyNoClip,
								Callback = function(v)
									aW.YBFlyNoClip = v == _T
									if not aW.YBFlyNoClip and not aW.Noclip then
										bG()
									end
								end,
							})
							a7.safeAddDropdown(b5, "YBSpeedMethod", {
								Text = "Speed Method",
								Values = { "WalkSpeed", "CFrame" },
								Default = aW.YBSpeedMethod,
								Callback = function(v)
									aW.YBSpeedMethod = _ts(v or "WalkSpeed")
								end,
							})
							a7.safeAddSlider(b5, "YBJumpHeight", {
								Text = "Infinite Jump Height",
								Default = aW.YBJumpHeight,
								Min = 25,
								Max = 150,
								Decimals = 0,
								Callback = function(v)
									aW.YBJumpHeight = _tn(v) or 52
								end,
							})
							a7.safeAddToggle(b5, "YBBunnyHop", {
								Text = "Bunny Hop",
								Description = "Continuously jumps while moving",
								Default = aW.YBBunnyHop,
								Callback = function(v)
									aW.YBBunnyHop = v == _T
								end,
							})
							a7.safeAddToggle(b5, "LOCAL_InfiniteDash", {
								Text = "Infinite Dash (Q)",
								Description = "Removes dash cooldown and lets you dash freely",
								Default = aW.LOCAL_InfiniteDash,
								Callback = function(v)
									aW.LOCAL_InfiniteDash = v == _T
									bj(
										"Movement",
										aW.LOCAL_InfiniteDash and "Infinite Dash enabled." or "Infinite Dash disabled.",
										2
									)
								end,
							})
							a7.safeAddSlider(b5, "LOCAL_DashPower", {
								Text = "Dash Power",
								Default = aW.LOCAL_DashPower,
								Min = 25,
								Max = 200,
								Decimals = 0,
								Callback = function(v)
									aW.LOCAL_DashPower = _tn(v) or 80
								end,
							})
							a7.safeAddSlider(b5, "LOCAL_DashDelay", {
								Text = "Dash Delay",
								Description = "Wait between dashes",
								Default = aW.LOCAL_DashDelay,
								Min = 0.05,
								Max = 2.0,
								Decimals = 2,
								Suffix = "s",
								Callback = function(v)
									aW.LOCAL_DashDelay = _tn(v) or 0.4
								end,
							})
							b5:AddButton({
								Text = "Dash Now",
								Description = "Triggers a forward dash immediately (great for mobile)",
								Callback = function()
									bP()
								end,
							})
							a7.safeAddToggle(b5, "YBSpinbot", {
								Text = "Spinbot",
								Default = aW.YBSpinbot,
								Callback = function(v)
									aW.YBSpinbot = v == _T
									if not aW.YBSpinbot then
										local b6 = bh()
										if b6 and by ~= nil then
											b6.AutoRotate = by
											by = nil
										end
									end
								end,
							})
							a7.safeAddSlider(b5, "YBSpinSpeed", {
								Text = "Spin Speed",
								Default = aW.YBSpinSpeed,
								Min = 2,
								Max = 60,
								Decimals = 0,
								Callback = function(v)
									aW.YBSpinSpeed = _tn(v) or 20
								end,
							})
							local b6 = a4:AddGroupbox("Stealth, Freeze & Retreat", "shield-alert")
							a7.safeAddToggle(b6, "YBFreezeCharacter", {
								Text = "Freeze Character",
								Description = "Anchors your character in place",
								Default = aW.YBFreezeCharacter,
								Callback = function(v)
									bQ(v == _T)
								end,
							})
							a7.safeAddToggle(b6, "YBInvisibility", {
								Text = "Client Invisibility",
								Description = "Makes your character parts transparent locally",
								Default = aW.YBInvisibility,
								Callback = function(v)
									aW.YBInvisibility = v == _T
									if not aW.YBInvisibility then
										bR()
									end
								end,
							})
							a7.safeAddToggle(b6, "YBAutoRetreat", {
								Text = "Auto Retreat",
								Description = "Teleports to Safe Zone when HP drops low",
								Default = aW.YBAutoRetreat,
								Callback = function(v)
									aW.YBAutoRetreat = v == _T
								end,
							})
							a7.safeAddSlider(b6, "YBRetreatAt", {
								Text = "Retreat HP (%)",
								Default = aW.YBRetreatAt,
								Min = 5,
								Max = 80,
								Decimals = 0,
								Suffix = "%",
								Callback = function(v)
									aW.YBRetreatAt = _tn(v) or 25
								end,
							})
							b6:AddButton({
								Text = "Return From Retreat",
								Description = "Teleports back to where you retreated from",
								Callback = function()
									if bu then
										bK(bu)
									else
										bj("Retreat", "No previous retreat position saved.", 2)
									end
								end,
							})
							b6:AddButton({
								Text = "Return To Last Death",
								Description = "Teleports back to your last recorded death position",
								Callback = function()
									if aW.LastDeathPos then
										bK(aW.LastDeathPos)
									else
										bj("Death Return", "No death position recorded yet.", 2)
									end
								end,
							})
							b6:AddButton({
								Text = "Elevate High Platform",
								Description = "Spawns a temporary invisible sky platform and moves you up",
								Callback = function()
									bM()
								end,
							})
							local b7 = a4:AddGroupbox("Safe Travel, NPCs & Spectate", "navigation")
							a7.safeAddDropdown(b7, "YBTravelMethod", {
								Text = "Travel Method",
								Values = { "Tween", "Lerp", "Instant" },
								Default = aW.YBTravelMethod,
								Callback = function(v)
									aW.YBTravelMethod = _ts(v or "Tween")
								end,
							})
							a7.safeAddSlider(b7, "YBTravelSpeed", {
								Text = "Travel Speed",
								Default = aW.YBTravelSpeed,
								Min = 60,
								Max = 500,
								Decimals = 0,
								Callback = function(v)
									aW.YBTravelSpeed = _tn(v) or 240
								end,
							})
							local b8 = bV()
							a7.safeAddDropdown(b7, "TP_NpcTarget", {
								Text = "NPC Target",
								Values = #b8 > 0 and b8 or { "None" },
								Default = b8[1] or "None",
								Callback = function(v)
									aW.TP_NpcTarget = _ts(v or "")
								end,
							})
							b7:AddButton({
								Text = "Teleport To NPC",
								Callback = function()
									local b9 = bW(aW.TP_NpcTarget)
									if b9 then
										bK(b9)
									else
										bj("NPC Teleport", "NPC not found in workspace.", 3)
									end
								end,
							})
							b7:AddButton({
								Text = "Refresh NPC List",
								Callback = function()
									local b9 = bV()
									local b_ = aT and aT.Options and aT.Options.TP_NpcTarget
									if b_ and type(b_.SetValues) == "function" then
										b_:SetValues(#b9 > 0 and b9 or { "None" })
									end
									bj("NPCs", "Found " .. _ts(#b9) .. " NPCs.", 2)
								end,
							})
							local b9 = type(aS.getPlayerNames) == "function" and aS.getPlayerNames() or { "All" }
							a7.safeAddDropdown(b7, "TP_PlayerTarget", {
								Text = "Teleport Player",
								Values = b9,
								Default = "All",
								Callback = function(v)
									aW.TP_PlayerTarget = _ts(v or "All")
								end,
							})
							b7:AddButton({
								Text = "Teleport To Player",
								Callback = function()
									if not a8 then
										return
									end
									local b_ = a8:FindFirstChild(_ts(aW.TP_PlayerTarget or ""))
									local ca = b_ and b_.Character and b_.Character:FindFirstChild("HumanoidRootPart")
									if ca then
										bK(ca.CFrame * _cf(0, 0, 3))
									else
										bj("Teleport", "Pick an alive player first.", 3)
									end
								end,
							})
							a7.safeAddDropdown(b7, "SpectateTargetPlayer", {
								Text = "Spectate Player",
								Values = b9,
								Default = "All",
								Callback = function(v)
									aW.SpectateTargetPlayer = _ts(v or "All")
									if aW.SpectateEnabled then
										bY(aW.SpectateTargetPlayer)
									end
								end,
							})
							b7:AddButton({
								Text = "Spectate / Stop",
								Description = "Toggles camera spectating on the selected player",
								Callback = function()
									if aW.SpectateEnabled then
										bX()
										bj("Spectate", "Stopped spectating.", 2)
									else
										bY(aW.SpectateTargetPlayer)
									end
								end,
							})
						end
						a6.EXTENDED_LOCATIONS = bk
						a6.safeTeleport = bK
						a6.tweenTo = bJ
						a6.lerpTo = bI
						a6.cancelTravel = bH
						a6.teleportUp = bL
						a6.teleportUpTemp = bM
						a6.giveClickTP = b0
						a6.doInfiniteDash = bP
						a6.setCharacterFrozen = bQ
						a6.spectatePlayer = bY
						a6.stopSpectate = bX
						a6.getNpcList = bV
						a6.teleportToNpc = function(b5)
							local b6 = bW(b5)
							return b6 and bK(b6) or _F
						end
						a6.applyCharacterScale = bT
						a6.restoreCharacterScale = bU
						a6.checkAutoRetreat = b1
						a7.stepMovementRender = b3
						a7.stepMovementHeartbeat = b4
						a7.cleanupTravel = function()
							bH()
							bN()
							bR()
							bU()
							bX()
							local b5 = bf()
							if b5 then
								b5.Anchored = _F
							end
							local b6 = bh()
							if b6 then
								b6.PlatformStand = _F
								if by ~= nil then
									b6.AutoRotate = by
									by = nil
								end
							end
							bG()
						end
					end
					do
						local a8 = a7.Services.Players
						local a9 = a7.Services.RunService
						local a_ = a7.Services.Lighting
						local ba = a7.Services.ProximityPromptService
						local bc = a7.LocalPlayer
						local bd = a7.getHookApi
						local be = a7.getCamera
						local bf = a7.getRoot
						local bh = a7.notify
						local bi = nil
						local bj = {}
						local bk = nil
						local bl = {}
						local bm = {}
						local bn = {}
						local bo = {}
						local bq = nil
						local br = nil
						local bs = _F
						local bt = 0
						local bu = {}
						local bw = 0
						local bx = _F
						local by = _F
						local bz = _F
						local bA = _F
						local bB = _F
						local bC = _F
						local bD = nil
						local function bE()
							if bi or not a_ then
								return
							end
							bi = {
								Brightness = a_.Brightness,
								ClockTime = a_.ClockTime,
								FogEnd = a_.FogEnd,
								FogStart = a_.FogStart,
								FogColor = a_.FogColor,
								GlobalShadows = a_.GlobalShadows,
								Ambient = a_.Ambient,
								OutdoorAmbient = a_.OutdoorAmbient,
							}
						end
						local function bF()
							if not a_ then
								return
							end
							local bG = aW.YBFullbright
								or aW.YBNoFog
								or aW.YBNoAtmosphere
								or aW.YBTimeChanger
								or aW.YBAmbientOverride
							if not bG then
								if bi then
									a_.Brightness = bi.Brightness
									a_.ClockTime = bi.ClockTime
									a_.FogEnd = bi.FogEnd
									a_.FogStart = bi.FogStart
									a_.FogColor = bi.FogColor
									a_.GlobalShadows = bi.GlobalShadows
									a_.Ambient = bi.Ambient
									a_.OutdoorAmbient = bi.OutdoorAmbient
									bi = nil
								end
								for bH, bI in _pr(bj) do
									if bH and bH.Parent then
										_pc(function()
											if bH:IsA("Atmosphere") then
												bH.Density = bI.Density
												bH.Haze = bI.Haze
											elseif bH:IsA("PostEffect") then
												bH.Enabled = bI.Enabled
											end
										end)
									end
									bj[bH] = nil
								end
								return
							end
							bE()
							if aW.YBFullbright then
								a_.Brightness = 2
								a_.GlobalShadows = _F
								a_.Ambient = _cr(190, 190, 190)
								a_.OutdoorAmbient = _cr(190, 190, 190)
							end
							if aW.YBNoFog then
								a_.FogStart = 1e6
								a_.FogEnd = 1e6
							end
							if aW.YBTimeChanger then
								a_.ClockTime = _tn(aW.YBTimeValue) or 14
							end
							if aW.YBAmbientOverride and aW.YBAmbientColor then
								a_.Ambient = aW.YBAmbientColor
								a_.OutdoorAmbient = aW.YBAmbientColor
							end
							if aW.YBNoAtmosphere or aW.YBNoFog then
								for _, bH in _ip(a_:GetChildren()) do
									if bH:IsA("Atmosphere") then
										if not bj[bH] then
											bj[bH] = { Density = bH.Density, Haze = bH.Haze }
										end
										bH.Density = 0
										bH.Haze = 0
									elseif aW.YBNoAtmosphere and bH:IsA("PostEffect") then
										if not bj[bH] then
											bj[bH] = { Enabled = bH.Enabled }
										end
										bH.Enabled = _F
									end
								end
							end
						end
						local function bG()
							aW.YBFullbright = _F
							aW.YBNoFog = _F
							aW.YBNoAtmosphere = _F
							aW.YBTimeChanger = _F
							aW.YBAmbientOverride = _F
							bF()
						end
						local function bH(bI)
							if not bc then
								return
							end
							if bI then
								if not bk then
									bk = {
										minZoom = bc.CameraMinZoomDistance,
										maxZoom = bc.CameraMaxZoomDistance,
										mode = bc.CameraMode,
									}
								end
								_pc(function()
									bc.CameraMinZoomDistance = 0.5
									bc.CameraMaxZoomDistance = 1e5
									bc.CameraMode = Enum.CameraMode.Classic
								end)
							elseif bk then
								local bJ = bk
								bk = nil
								_pc(function()
									bc.CameraMinZoomDistance = bJ.minZoom
									bc.CameraMaxZoomDistance = bJ.maxZoom
									bc.CameraMode = bJ.mode
								end)
							end
						end
						local function bI(bJ)
							if not a8 then
								return _F
							end
							local bK = bJ
							while bK and bK ~= workspace do
								if
									bK:IsA("Model")
									and (bK:FindFirstChildOfClass("Humanoid") or a8:GetPlayerFromCharacter(bK))
								then
									return _T
								end
								if
									bK.Name == "Living"
									or bK.Name == "Item_Spawns"
									or bK.Name == "Dialogues"
									or bK.Name == "NPCs"
								then
									return _T
								end
								bK = bK.Parent
							end
							return _F
						end
						local function bJ()
							for bK, bL in _pr(bl) do
								if bK and bK.Parent then
									_pc(function()
										bK.Transparency = bL
									end)
								end
								bl[bK] = nil
							end
						end
						local function bK(bL)
							if not bL then
								bJ()
								return
							end
							if not workspace then
								return
							end
							local bM = _mc(_tn(aW.YBHideMapTrans) or 1, 0, 1)
							local bN = workspace:FindFirstChild("Map") or workspace
							local bO = 0
							for _, bP in _ip(bN:GetDescendants()) do
								if (bP:IsA("BasePart") or bP:IsA("Decal") or bP:IsA("Texture")) and not bI(bP) then
									if bP.Name ~= "ZeroYBA_VoidFloor" then
										if bl[bP] == nil then
											bl[bP] = bP.Transparency
										end
										bP.Transparency = bM
										bO += 1
										if bO % 2500 == 0 then
											_tkw()
										end
									end
								end
							end
						end
						local function bL(bM)
							if not workspace or not a_ then
								return
							end
							if bM then
								bE()
								a_.GlobalShadows = _F
								local bN = 0
								for _, bO in _ip(workspace:GetDescendants()) do
									if
										bO:IsA("ParticleEmitter")
										or bO:IsA("Trail")
										or bO:IsA("Beam")
										or bO:IsA("Fire")
										or bO:IsA("Smoke")
										or bO:IsA("Sparkles")
									then
										if bm[bO] == nil then
											bm[bO] = bO.Enabled
										end
										bO.Enabled = _F
										bN += 1
										if bN % 2500 == 0 then
											_tkw()
										end
									end
								end
							else
								for bN, bO in _pr(bm) do
									if bN and bN.Parent then
										_pc(function()
											bN.Enabled = bO
										end)
									end
									bm[bN] = nil
								end
								if not aW.YBFullbright and bi then
									a_.GlobalShadows = bi.GlobalShadows
								end
							end
						end
						local function bM()
							local bN = 0
							for bO, bP in _pr(bn) do
								if bO and bO.Parent then
									_pc(function()
										if bP.Material ~= nil then
											bO.Material = bP.Material
										end
										if bP.CastShadow ~= nil then
											bO.CastShadow = bP.CastShadow
										end
										if bP.Transparency ~= nil then
											bO.Transparency = bP.Transparency
										end
									end)
								end
								bn[bO] = nil
								bN += 1
								if bN % 3000 == 0 then
									_tkw()
								end
							end
							if bD and bD.SetText then
								bD:SetText("Potato Mode: off")
							end
						end
						local function bN(bO)
							if not bO then
								bM()
								return
							end
							if not workspace then
								return
							end
							if bD and bD.SetText then
								bD:SetText("Potato Mode: applying...")
							end
							bL(_T)
							local bP = 0
							for _, bQ in _ip(workspace:GetDescendants()) do
								if not bI(bQ) then
									if bQ:IsA("BasePart") then
										if not bn[bQ] then
											bn[bQ] = { Material = bQ.Material, CastShadow = bQ.CastShadow }
										end
										bQ.Material = Enum.Material.SmoothPlastic
										bQ.CastShadow = _F
										bP += 1
									elseif bQ:IsA("Decal") or bQ:IsA("Texture") then
										if not bn[bQ] then
											bn[bQ] = { Transparency = bQ.Transparency }
										end
										bQ.Transparency = 1
										bP += 1
									end
									if bP % 3000 == 0 then
										_tkw()
									end
								end
							end
							_pc(function()
								local bQ = workspace:FindFirstChildOfClass("Terrain")
								if bQ then
									bQ.WaterWaveSize = 0
									bQ.WaterWaveSpeed = 0
									bQ.WaterReflectance = 0
									bQ.WaterTransparency = 0
								end
							end)
							if bD and bD.SetText then
								bD:SetText("Potato Mode: ON")
							end
						end
						local function bO(bP, bQ)
							local bR = bd()
							if type(bR.setfpscap) ~= "function" then
								return _F
							end
							local bS = bP and _mc(_tn(bQ) or 60, 15, 360) or 0
							return _pc(bR.setfpscap, bS)
						end
						local function bP()
							if bs then
								return _T
							end
							local bQ = bd()
							if
								type(bQ.hookmetamethod) ~= "function"
								or type(bQ.newcclosure) ~= "function"
								or type(bQ.checkcaller) ~= "function"
								or type(bQ.getnamecallmethod) ~= "function"
							then
								bh("Anti Kick", "Executor does not support hookmetamethod.", 3)
								return _F
							end
							local bR = _pc(function()
								local bS
								bS = bQ.hookmetamethod(
									game,
									"__namecall",
									bQ.newcclosure(function(self, ...)
										if aW.AntiKick and self == bc and not bQ.checkcaller() then
											local bT = _ts(bQ.getnamecallmethod() or ""):lower()
											if bT == "kick" then
												local bU = os.clock()
												if (bU - bt) > 2 then
													bt = bU
													_tks(function()
														bh("Anti Kick", "Blocked a kick", 3)
													end)
												end
												return nil
											end
										end
										return bS(self, ...)
									end)
								)
							end)
							bs = bR
							if bR then
								bh("Anti Kick", "Client kick hook active.", 3)
							end
							return bR
						end
						local function bQ(bR)
							if not workspace then
								return
							end
							if bR then
								if bq == nil then
									_pc(function()
										bq = workspace.FallenPartsDestroyHeight
									end)
								end
								_pc(function()
									workspace.FallenPartsDestroyHeight = -50000
								end)
							elseif bq ~= nil then
								local bS = bq
								bq = nil
								_pc(function()
									workspace.FallenPartsDestroyHeight = bS
								end)
							end
						end
						local function bR()
							if not aW.YBAntiVoid then
								return
							end
							local bS = bf()
							if not bS then
								return
							end
							local bT = bS.Position
							if bT.Y > -45 and bT.Y < 1500 then
								br = bS.CFrame
							elseif bT.Y < -130 then
								bS.AssemblyLinearVelocity = _V3.zero
								bS.AssemblyAngularVelocity = _V3.zero
								if br then
									bS.CFrame = br + _vn(0, 4, 0)
								else
									bS.CFrame = _cf(0, 220, 0)
								end
							end
						end
						local function bS(bT)
							if not workspace then
								return
							end
							a2("M03_PromptAdded")
							if bT then
								for _, bU in _ip(workspace:GetDescendants()) do
									if bU:IsA("ProximityPrompt") then
										if bo[bU] == nil then
											bo[bU] = bU.HoldDuration
										end
										bU.HoldDuration = 0
									end
								end
								aX.M03_PromptAdded = workspace.DescendantAdded:Connect(function(bU)
									if aW.InstantPrompts and bU:IsA("ProximityPrompt") then
										if bo[bU] == nil then
											bo[bU] = bU.HoldDuration
										end
										bU.HoldDuration = 0
									end
								end)
							else
								for bU, bV in _pr(bo) do
									if bU and bU.Parent then
										_pc(function()
											bU.HoldDuration = bV
										end)
									end
									bo[bU] = nil
								end
							end
						end
						local function bT()
							if not aW.YBNearbyAlert or not a8 then
								return
							end
							local bU = bf()
							if not bU then
								return
							end
							local bV = _tn(aW.YBNearbyRange) or 180
							local bW = os.clock()
							for _, bX in _ip(a8:GetPlayers()) do
								if bX ~= bc and bX.Character then
									local r = bX.Character:FindFirstChild("HumanoidRootPart")
									if r then
										local bY = (r.Position - bU.Position).Magnitude
										if bY <= bV then
											local bZ = bu[bX.UserId] or 0
											if (bW - bZ) >= 12 then
												bu[bX.UserId] = bW
												local b0 = a7.readPlayerStat(bX, "Stand")
												local b1 = b0 and (" [" .. b0 .. "]") or ""
												bh(
													"Nearby Player",
													_sf("%s%s is %dm away!", bX.DisplayName, b1, _mf(bY)),
													3
												)
											end
										end
									end
								end
							end
						end
						local function bU()
							if not a8 then
								return
							end
							a2("M03_LoggerAdded")
							a2("M03_LoggerRemoving")
							a2("M03_LocalChatted")
							aX.M03_LoggerAdded = a8.PlayerAdded:Connect(function(bV)
								if aW.YBJoinLeaveLogger and bV ~= bc then
									bh("Player Joined", _sf("%s (@%s) joined the server", bV.DisplayName, bV.Name), 3)
								end
							end)
							aX.M03_LoggerRemoving = a8.PlayerRemoving:Connect(function(bV)
								if aW.YBJoinLeaveLogger and bV ~= bc then
									bh("Player Left", _sf("%s (@%s) left the server", bV.DisplayName, bV.Name), 3)
								end
								if bV then
									bu[bV.UserId] = nil
								end
							end)
							if bc and bc.Chatted then
								aX.M03_LocalChatted = bc.Chatted:Connect(function(bV)
									if aW.YBChatLogger and type(bV) == "string" and #bV > 0 then
										if bV:lower() == "!rejoin" and type(a6.rejoinServer) == "function" then
											a6.rejoinServer()
										elseif bV:lower() == "!hop" and type(a6.serverHop) == "function" then
											a6.serverHop(aW.HopTo)
										end
									end
								end)
							end
						end
						bU()
						local function bV()
							if S.Unloaded then
								return
							end
							local bW = os.clock()
							if (bW - bw) >= 0.5 then
								bw = bW
								bF()
							end
							if aW.MISC_LowGraphics ~= bx then
								bx = aW.MISC_LowGraphics == _T
								_tks(bL, bx)
							end
							if aW.YBPotato ~= by then
								by = aW.YBPotato == _T
								_tks(bN, by)
							end
							if aW.YBHideMap ~= bz then
								bz = aW.YBHideMap == _T
								_tks(bK, bz)
							end
							if aW.YBAntiVoid ~= bA then
								bA = aW.YBAntiVoid == _T
								bQ(bA)
							end
							if aW.InstantPrompts ~= bB then
								bB = aW.InstantPrompts == _T
								bS(bB)
							end
							if aW.YBInfZoom ~= bC then
								bC = aW.YBInfZoom == _T
								bH(bC)
							end
							bR()
							bT()
						end
						if a5 and not a7.ServerVisualUiBuilt then
							a7.ServerVisualUiBuilt = _T
							local bW = a5:AddGroupbox("Lighting, Map & Performance", "sun")
							a7.safeAddToggle(bW, "YBNoFog", {
								Text = "No Fog",
								Default = aW.YBNoFog,
								Callback = function(v)
									aW.YBNoFog = v == _T
									bF()
								end,
							})
							a7.safeAddToggle(bW, "YBNoAtmosphere", {
								Text = "No Atmosphere / PostFX",
								Default = aW.YBNoAtmosphere,
								Callback = function(v)
									aW.YBNoAtmosphere = v == _T
									bF()
								end,
							})
							a7.safeAddToggle(bW, "YBTimeChanger", {
								Text = "Time Changer",
								Default = aW.YBTimeChanger,
								Callback = function(v)
									aW.YBTimeChanger = v == _T
									bF()
								end,
							})
							a7.safeAddSlider(bW, "YBTimeValue", {
								Text = "Clock Time",
								Default = aW.YBTimeValue,
								Min = 0,
								Max = 24,
								Decimals = 1,
								Callback = function(v)
									aW.YBTimeValue = _tn(v) or 14
									if aW.YBTimeChanger then
										bF()
									end
								end,
							})
							a7.safeAddToggle(bW, "YBAmbientOverride", {
								Text = "Custom Ambient",
								Default = aW.YBAmbientOverride,
								Callback = function(v)
									aW.YBAmbientOverride = v == _T
									bF()
								end,
							})
							a7.safeAddColorPicker(bW, "YBAmbientColor", {
								Text = "Ambient Color",
								Default = aW.YBAmbientColor,
								Callback = function(c)
									aW.YBAmbientColor = c
									if aW.YBAmbientOverride then
										bF()
									end
								end,
							})
							a7.safeAddToggle(bW, "YBHideMap", {
								Text = "Hide Map / X-Ray",
								Description = "Makes map geometry transparent",
								Default = aW.YBHideMap,
								Callback = function(v)
									aW.YBHideMap = v == _T
									bz = aW.YBHideMap
									_tks(bK, aW.YBHideMap)
								end,
							})
							a7.safeAddSlider(bW, "YBHideMapTrans", {
								Text = "Map Transparency",
								Default = aW.YBHideMapTrans,
								Min = 0.25,
								Max = 1,
								Decimals = 2,
								Callback = function(v)
									aW.YBHideMapTrans = _tn(v) or 1
									if aW.YBHideMap then
										_tks(bK, _T)
									end
								end,
							})
							bD = bW:AddLabel("Potato Mode: off")
							a7.safeAddToggle(bW, "YBPotato", {
								Text = "Potato Mode (Max FPS)",
								Description = "Strips materials, shadows, decals & particles",
								Default = aW.YBPotato,
								Callback = function(v)
									aW.YBPotato = v == _T
									by = aW.YBPotato
									_tks(bN, aW.YBPotato)
								end,
							})
							a7.safeAddToggle(bW, "YBFpsCapEnabled", {
								Text = "FPS Cap Override",
								Default = aW.YBFpsCapEnabled,
								Callback = function(v)
									aW.YBFpsCapEnabled = v == _T
									bO(aW.YBFpsCapEnabled, aW.YBFpsCapValue)
								end,
							})
							a7.safeAddSlider(bW, "YBFpsCapValue", {
								Text = "FPS Limit",
								Default = aW.YBFpsCapValue,
								Min = 15,
								Max = 240,
								Decimals = 0,
								Callback = function(v)
									aW.YBFpsCapValue = _tn(v) or 60
									if aW.YBFpsCapEnabled then
										bO(_T, aW.YBFpsCapValue)
									end
								end,
							})
							local bX = a5:AddGroupbox("Protections & Alerts", "shield-alert")
							a7.safeAddToggle(bX, "AntiKick", {
								Text = "Anti Kick",
								Description = "Blocks client-side kick calls",
								Default = aW.AntiKick,
								Callback = function(v)
									aW.AntiKick = v == _T
									if aW.AntiKick then
										bP()
									end
								end,
							})
							a7.safeAddToggle(bX, "YBNearbyAlert", {
								Text = "Nearby Player Alert",
								Description = "Notifies when a player enters your radius",
								Default = aW.YBNearbyAlert,
								Callback = function(v)
									aW.YBNearbyAlert = v == _T
								end,
							})
							a7.safeAddSlider(bX, "YBNearbyRange", {
								Text = "Nearby Range",
								Description = "How close counts as nearby",
								Default = aW.YBNearbyRange,
								Min = 40,
								Max = 500,
								Decimals = 0,
								Suffix = "m",
								Callback = function(v)
									aW.YBNearbyRange = _tn(v) or 180
								end,
							})
							a7.safeAddToggle(bX, "YBJoinLeaveLogger", {
								Text = "Join / Leave Logger",
								Default = aW.YBJoinLeaveLogger,
								Callback = function(v)
									aW.YBJoinLeaveLogger = v == _T
								end,
							})
							a7.safeAddToggle(bX, "YBChatLogger", {
								Text = "Chat Commands (!hop / !rejoin)",
								Default = aW.YBChatLogger,
								Callback = function(v)
									aW.YBChatLogger = v == _T
								end,
							})
						end
						a6.applyLightingVisuals = bF
						a6.restoreLightingVisuals = bG
						a6.setInfZoom = bH
						a6.setHideMap = function(on)
							aW.YBHideMap = on == _T
							bz = aW.YBHideMap
							bK(aW.YBHideMap)
						end
						a6.setLowGraphics = function(on)
							aW.MISC_LowGraphics = on == _T
							bx = aW.MISC_LowGraphics
							bL(aW.MISC_LowGraphics)
						end
						a6.setPotatoMode = function(on)
							aW.YBPotato = on == _T
							by = aW.YBPotato
							bN(aW.YBPotato)
						end
						a6.set3DRendering = function(bW)
							aW.YBNo3D = not bW
							if a9 then
								_pc(a9.Set3dRenderingEnabled, a9, bW ~= _F)
							end
						end
						a6.installAntiKickHook = bP
						a7.stepWorldAndSafety = bV
						a7.cleanupWorldAndSafety = function()
							bG()
							bH(_F)
							bJ()
							bL(_F)
							bM()
							bQ(_F)
							bS(_F)
							bO(_F, 0)
							if a9 then
								_pc(a9.Set3dRenderingEnabled, a9, _T)
							end
						end
					end
					do
						local a8 = a7.Services.Players
						local a9 = a7.Services.TeleportService
						local a_ = a7.Services.HttpService
						local ba = a7.Services.GuiService
						local bc = a7.Services.StatsService
						local bd = a7.LocalPlayer
						local be = a7.getHttpRequestFn
						local bf = a7.getClipboardFn
						local bh = a7.getQueueOnTeleportFn
						local bi = a7.getFileApi
						local bj = a7.ensureFolderPath
						local bk = a7.getRoot
						local bl = a7.trimString
						local bm = a7.formatCommas
						local bn = a7.notify
						local bo = "KatalystHub/YBA/hop_history.json"
						local bq = "KatalystHub/YBA/rejoin_spot.json"
						local br = 900
						local bs = 180
						local bt = {}
						local bu = {}
						local bw = _F
						local bx = _F
						local by = nil
						local bz = 0
						local bA = nil
						local bB = nil
						local function bC()
							local fs = bi()
							if not fs or not a_ then
								return {}
							end
							local bD, bE = _pc(fs.isfile, bo)
							if not bD or not bE then
								return {}
							end
							local bF, bG = _pc(fs.readfile, bo)
							if not bF or type(bG) ~= "string" then
								return {}
							end
							local bH, bI = _pc(a_.JSONDecode, a_, bG)
							if not bH or type(bI) ~= "table" then
								return {}
							end
							local bJ = os.time()
							local bK = {}
							for bL, ts in _pr(bI) do
								if type(ts) == "number" and (bJ - ts) < br then
									bK[_ts(bL)] = ts
								end
							end
							return bK
						end
						local function bD(bE)
							local fs = bi()
							if not fs or not a_ or type(bE) ~= "table" then
								return _F
							end
							bj("KatalystHub/YBA")
							local bF, bG = _pc(a_.JSONEncode, a_, bE)
							if not bF or type(bG) ~= "string" then
								return _F
							end
							return _pc(fs.writefile, bo, bG)
						end
						local function bE(bF)
							local bG = _ts(bF or game.JobId or "")
							if bG == "" then
								return _F
							end
							local bH = bC()
							bH[bG] = os.time()
							return bD(bH)
						end
						_pc(bE, game.JobId)
						local function bF(bG)
							if not a_ then
								return nil
							end
							local bH, bI = _pc(game.HttpGet, game, bG)
							if bH and type(bI) == "string" and #bI > 0 then
								local bJ, bK = _pc(a_.JSONDecode, a_, bI)
								if bJ and type(bK) == "table" then
									return bK
								end
							end
							local bJ = be()
							if type(bJ) == "function" then
								local bK, bL = _pc(bJ, { Url = bG, Method = "GET" })
								if bK and type(bL) == "table" and type(bL.Body) == "string" then
									local bM, bN = _pc(a_.JSONDecode, a_, bL.Body)
									if bM and type(bN) == "table" then
										return bN
									end
								end
							end
							return nil
						end
						local function bG(bH)
							local bI = (bH == "Asc" or bH == "Desc") and bH or "Desc"
							local bJ = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								bI
							)
							local bK = bF(bJ)
							local bL = {}
							if type(bK) == "table" and type(bK.data) == "table" then
								for _, bM in _ip(bK.data) do
									if type(bM) == "table" and bM.id and bM.id ~= game.JobId then
										local bN = _tn(bM.playing) or 0
										local bO = _tn(bM.maxPlayers) or 100
										if bN < bO then
											_tin(
												bL,
												{
													id = _ts(bM.id),
													playing = bN,
													maxPlayers = bO,
													ping = _tn(bM.ping) or 999,
													fps = _tn(bM.fps) or 60,
												}
											)
										end
									end
								end
							end
							return bL
						end
						local function bH(bI, bJ)
							return _sf("#%d  %d/%d players  %dms", bI, bJ.playing, bJ.maxPlayers, _mf(bJ.ping))
						end
						local function bI()
							local bJ = (aW.HopTo == "Smallest") and "Asc" or "Desc"
							local bK = bG(bJ)
							bt = bK
							bu = {}
							local bL = {}
							for i, bM in _ip(bK) do
								local bN = bH(i, bM)
								_tin(bL, bN)
								bu[bN] = bM.id
							end
							if #bL == 0 then
								bL = { "No servers found" }
							else
								aW.ServerPick = bL[1]
							end
							local bM = aT and aT.Options and aT.Options.ServerPick
							if bM and type(bM.SetValues) == "function" then
								_pc(function()
									bM:SetValues(bL)
								end)
							end
							bn("Server Browser", _sf("Loaded %d available servers.", #bK), 2)
							return bK
						end
						local function bJ(bK, bL)
							if not a9 or not bd then
								return _F
							end
							bE(game.JobId)
							if aW.MAIN_EnableItemFarm then
								local bM = a7.getEnvTable()
								bM._zeroRestoreItemFarm = _T
							end
							local ok, bM = _pc(function()
								a9:TeleportToPlaceInstance(bK, bL, bd)
							end)
							if not ok then
								bn("Teleport", "Couldn't join server: " .. _ts(bM), 4)
							end
							return ok
						end
						local function bK(bL, bM, bN, bO, bP)
							local bQ = {}
							for _, bR in _ip(bL) do
								if bR.playing >= bN and bR.playing <= bO then
									if not aW.YBAvoidVisitedServers or not bP[bR.id] then
										_tin(bQ, bR)
									end
								end
							end
							if #bQ == 0 and aW.YBAvoidVisitedServers then
								for _, bR in _ip(bL) do
									if bR.playing >= bN and bR.playing <= bO then
										_tin(bQ, bR)
									end
								end
							end
							if #bQ == 0 then
								return nil
							end
							if bM == "Lowest Ping" then
								table.sort(bQ, function(a, b)
									return a.ping < b.ping
								end)
								return bQ[1]
							elseif bM == "Random" then
								return bQ[math.random(1, #bQ)]
							elseif bM == "Fullest" then
								table.sort(bQ, function(a, b)
									return a.playing > b.playing
								end)
								return bQ[1]
							else
								table.sort(bQ, function(a, b)
									return a.playing < b.playing
								end)
								return bQ[1]
							end
						end
						local function bL(bM)
							if bw then
								bn("Server Hop", "Hop isn't ready yet", 2)
								return _F
							end
							bw = _T
							_tkd(6, function()
								bw = _F
							end)
							local bN = _ts(bM or aW.HopTo or "Smallest")
							local bO = (bN == "Smallest") and "Asc" or "Desc"
							local bP = bG(bO)
							local bQ = _tn(aW.LOCAL_ServerHopMinPlayers) or 1
							local bR = _tn(aW.LOCAL_ServerHopMaxPlayers) or 14
							if bR < bQ then
								bQ = bR
							end
							local bS = bC()
							local bT = bK(bP, bN, bQ, bR, bS)
							if not bT and #bP > 0 then
								bn("Server Hop", "No server matched your Min/Max players; widening search...", 3)
								bT = bK(bP, bN, 0, 100, bS)
							end
							if bT then
								bn(
									"Server Hop",
									_sf("Joining %d/%d server (%dms)...", bT.playing, bT.maxPlayers, _mf(bT.ping)),
									3
								)
								return bJ(game.PlaceId, bT.id)
							end
							bn("Server Hop", "No other server found, rejoining...", 3)
							return bJ(game.PlaceId, game.JobId)
						end
						local function bM()
							bn("Rejoin", "Rejoining this server...", 3)
							return bJ(game.PlaceId, game.JobId)
						end
						local function bN()
							local fs = bi()
							local bO = bk()
							if fs and a_ and bO then
								bj("KatalystHub/YBA")
								local bP = { place = game.PlaceId, at = os.time(), cf = { bO.CFrame:GetComponents() } }
								local bQ, bR = _pc(a_.JSONEncode, a_, bP)
								if bQ and type(bR) == "string" then
									_pc(fs.writefile, bq, bR)
								end
							end
							local bP = bh()
							if type(bP) == "function" then
								_pc(bP, [[-- KatalystHub rejoin_spot marker preserved]])
							end
							bn("Rejoin Same Spot", "Saved position. Rejoining...", 3)
							return bJ(game.PlaceId, game.JobId)
						end
						_tks(function()
							local fs = bi()
							if not fs or not a_ then
								return
							end
							local bO, bP = _pc(fs.isfile, bq)
							if not bO or not bP then
								return
							end
							local bQ, bR = _pc(fs.readfile, bq)
							if fs.delfile then
								_pc(fs.delfile, bq)
							end
							if not bQ or type(bR) ~= "string" then
								return
							end
							local bS, bT = _pc(a_.JSONDecode, a_, bR)
							if not bS or type(bT) ~= "table" then
								return
							end
							if bT.place ~= game.PlaceId or (os.time() - (_tn(bT.at) or 0)) > bs then
								return
							end
							if type(bT.cf) ~= "table" or #bT.cf < 12 then
								return
							end
							local bU = _cf(table.unpack(bT.cf, 1, 12))
							local bV = 0
							while bV < 12 and not bk() and not S.Unloaded do
								_tkw(0.25)
								bV += 0.25
							end
							local r = bk()
							if r and not S.Unloaded then
								_tkw(0.4)
								r.AssemblyLinearVelocity = _V3.zero
								r.CFrame = bU
								bn("Rejoin Same Spot", "Restored your saved position!", 3)
							end
						end)
						local function bO()
							local bP = _sf(
								"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
								game.PlaceId,
								_ts(game.JobId)
							)
							local bQ = bf()
							if type(bQ) == "function" then
								_pc(bQ, bP)
								bn("Server Link", "Invite copied to clipboard.", 3)
							else
								bn("Server Link", bP, 5)
							end
							return bP
						end
						local function bP(bQ)
							local bR = bl(bQ or aW.ServerLink)
							local bS = bR:match("gameInstanceId=([%x%-]+)") or bR:match("([%x%-]+)")
							if bS and #bS > 8 then
								return bJ(game.PlaceId, bS)
							end
							bn("Join Link", "Invalid server link or Job ID.", 3)
							return _F
						end
						local function bQ(bR)
							local bS = bl(bR)
							if bS == "" then
								return nil
							end
							if
								bS:match("^https://discord%.com/api/webhooks/")
								or bS:match("^https://discordapp%.com/api/webhooks/")
								or bS:match("^https://ptb%.discord%.com/api/webhooks/")
								or bS:match("^https://canary%.discord%.com/api/webhooks/")
							then
								return bS
							end
							return nil
						end
						local function bR(bS, bT, bU, bV, bW)
							if not aW.SET_WebhookEnabled and bV ~= "FORCE_TEST" then
								return _F
							end
							local bX = bQ(aW.SET_WebhookLink)
							if not bX then
								if bV == "FORCE_TEST" then
									bn("Webhook", "Paste a valid Discord webhook URL first.", 3)
								end
								return _F
							end
							local bY = be()
							if type(bY) ~= "function" or not a_ then
								if bV == "FORCE_TEST" then
									bn("Webhook", "Your executor can't send HTTP requests.", 4)
								end
								return _F
							end
							local bZ = os.clock()
							if bV ~= "FORCE_TEST" and (bZ - bz) < 1.5 then
								return _F
							end
							bz = bZ
							local b0 = {
								{ name = "Account", value = "||" .. (bd and bd.Name or "Unknown") .. "||", inline = _T },
								{ name = "Stand", value = _ts(a7.readPlayerStat(bd, "Stand") or "None"), inline = _T },
								{
									name = "Money",
									value = "$" .. bm(
											type(aS.getPlayerMoney) == "function" and aS.getPlayerMoney() or 0
										),
									inline = _T,
								},
							}
							if type(bV) == "table" then
								for _, f in _ip(bV) do
									_tin(b0, f)
								end
							end
							local b1 = ""
							local b2 = bl(aW.SET_DiscordUserId)
							if bW and b2:match("^%d+$") then
								b1 = "<@" .. b2 .. ">"
							end
							local b3 = {
								username = "Katalyst | YBA",
								content = b1,
								embeds = {
									{
										title = _ts(bS or "Katalyst Notification"),
										description = _ts(bT or ""),
										color = _tn(bU) or 16744258,
										fields = b0,
										footer = { text = "Katalyst • PlaceId " .. _ts(game.PlaceId) },
									},
								},
							}
							local b4, b5 = _pc(a_.JSONEncode, a_, b3)
							if not b4 or type(b5) ~= "string" then
								return _F
							end
							_tks(function()
								local b6, b7 = _pc(
									bY,
									{
										Url = bX,
										Method = "POST",
										Headers = {
											["Content-Type"] = "application/json",
											["content-type"] = "application/json",
										},
										Body = b5,
									}
								)
								if bV == "FORCE_TEST" then
									if b6 and (type(b7) ~= "table" or (b7.StatusCode or 200) < 400) then
										bn("Webhook", "Webhook test from Katalyst: it works!", 4)
									else
										bn("Webhook", "Webhook test failed.", 4)
									end
								end
							end)
							return _T
						end
						local function bS()
							return bR(
								"Katalyst Test",
								"Webhook test from Katalyst: it works!",
								5763719,
								"FORCE_TEST",
								_T
							)
						end
						if ba then
							a2("M03_GuiErrorRejoin")
							_pc(function()
								aX.M03_GuiErrorRejoin = ba.ErrorMessageChanged:Connect(function(bT)
									if aW.AutoRejoin and not bx and type(bT) == "string" and #bT > 0 then
										bx = _T
										local bU = _mc(_tn(aW.AutoRejoinDelay) or 4, 1, 30)
										_tkd(bU, function()
											bx = _F
											if aW.AutoRejoin and not S.Unloaded then
												bM()
											end
										end)
									end
								end)
							end)
						end
						if a9 then
							a2("M03_TeleportFailed")
							_pc(function()
								aX.M03_TeleportFailed = a9.TeleportInitFailed:Connect(function(_, _, bT)
									if aW.AutoRejoin and not bx then
										bx = _T
										bn("Auto Rejoin", "Teleport failed (" .. _ts(bT) .. "), retrying...", 3)
										_tkd(3, function()
											bx = _F
											if aW.AutoRejoin and not S.Unloaded then
												bL(aW.HopTo)
											end
										end)
									end
								end)
							end)
						end
						if workspace then
							local bT = workspace:FindFirstChild("Item_Spawns")
							local bU = bT and bT:FindFirstChild("Items")
							if bU then
								a2("M03_WebhookItemSpawn")
								aX.M03_WebhookItemSpawn = bU.DescendantAdded:Connect(function(bV)
									if
										aW.SET_WebhookEnabled
										and aW.SET_WebhookNotifyItem
										and bV:IsA("ProximityPrompt")
									then
										local bW = (#bV.ObjectText > 0 and bV.ObjectText)
											or (bV.Parent and bV.Parent.Name)
											or "Item"
										if a7.isRareYbaItem and a7.isRareYbaItem(bW) then
											bR(
												"Rare Item Spawned",
												bW .. " spawned in your server!",
												16763904,
												{ { name = "Item", value = bW, inline = _T } },
												_T
											)
										end
									end
								end)
							end
						end
						if bd then
							local bT = bd:FindFirstChild("PlayerStats")
							local bU = bT and bT:FindFirstChild("Stand")
							if bU and bU:IsA("ValueBase") then
								a2("M03_WebhookStandWatch")
								aX.M03_WebhookStandWatch = bU.Changed:Connect(function(bV)
									if
										aW.SET_WebhookEnabled
										and aW.SET_WebhookNotifyStand
										and _ts(bV) ~= ""
										and _ts(bV) ~= "None"
									then
										bR(
											"Stand Obtained",
											"Rolled stand: **" .. _ts(bV) .. "**",
											3447003,
											{ { name = "New Stand", value = _ts(bV), inline = _T } },
											_F
										)
									end
								end)
							end
						end
						local bT = 0
						local function bU()
							if S.Unloaded then
								return
							end
							local bV = os.clock()
							if (bV - bT) >= 1 then
								bT = bV
								if bA and bA.SetText then
									local bW = a8 and #a8:GetPlayers() or 0
									local bX = a8 and a8.MaxPlayers or 0
									local bY = 0
									if bc then
										_pc(function()
											bY = _mf(bc.Network.ServerStatsItem["Data Ping"]:GetValue())
										end)
									end
									bA:SetText(_sf("Players: %d/%d | Ping: %dms", bW, bX, bY))
								end
								if aW.AutoLeaveEnabled then
									if not by then
										by = bV
									end
									local bW = _mx(1, (_tn(aW.AutoLeaveMinutes) or 60) * 60)
									local bX = _mx(0, _mf(bW - (bV - by)))
									if bB and bB.SetText then
										bB:SetText(_sf("Auto Leave: %02d:%02d left", _mf(bX / 60), bX % 60))
									end
									if bX <= 0 then
										aW.AutoLeaveEnabled = _F
										by = nil
										if bd then
											_pc(function()
												bd:Kick("Katalyst Auto-Leave timer finished.")
											end)
										end
									end
								elseif by then
									by = nil
									if bB and bB.SetText then
										bB:SetText("Auto Leave: off")
									end
								end
							end
						end
						if aT and aT.Options then
							local bV = aT.Options.LOCAL_ServerHopMinPlayers
							local bW = aT.Options.LOCAL_ServerHopMaxPlayers
							if bV and type(bV.OnChanged) == "function" then
								bV:OnChanged(function(v)
									aW.LOCAL_ServerHopMinPlayers = _tn(v) or aW.LOCAL_ServerHopMinPlayers
									if aW.LOCAL_ServerHopMinPlayers > aW.LOCAL_ServerHopMaxPlayers then
										aW.LOCAL_ServerHopMaxPlayers = aW.LOCAL_ServerHopMinPlayers
									end
								end)
							end
							if bW and type(bW.OnChanged) == "function" then
								bW:OnChanged(function(v)
									aW.LOCAL_ServerHopMaxPlayers = _tn(v) or aW.LOCAL_ServerHopMaxPlayers
									if aW.LOCAL_ServerHopMaxPlayers < aW.LOCAL_ServerHopMinPlayers then
										aW.LOCAL_ServerHopMinPlayers = aW.LOCAL_ServerHopMaxPlayers
									end
								end)
							end
						end
						if a5 and not a7.ServerBrowserUiBuilt then
							a7.ServerBrowserUiBuilt = _T
							local bV = a5:AddGroupbox("Server Browser & Hop", "list")
							bA = bV:AddLabel("Players: -/- | Ping: -ms")
							a7.safeAddDropdown(bV, "ServerPick", {
								Text = "Servers",
								Description = "Other servers of this game",
								Values = { "Press Refresh" },
								Default = "Press Refresh",
								Callback = function(v)
									aW.ServerPick = _ts(v or "")
								end,
							})
							a7.safeAddToggle(bV, "YBAvoidVisitedServers", {
								Text = "Avoid Recent Servers",
								Description = "Skips servers in hop_history.json (15 min TTL)",
								Default = aW.YBAvoidVisitedServers,
								Callback = function(v)
									aW.YBAvoidVisitedServers = v == _T
								end,
							})
							bV:AddButton({
								Text = "Refresh Servers",
								Description = "Lists public servers with open slots",
								Callback = function()
									_tks(bI)
								end,
							})
							bV:AddButton({
								Text = "Join Selected Server",
								Description = "Joins the server picked in the list",
								Callback = function()
									local bW = bu[aW.ServerPick]
									if bW then
										bJ(game.PlaceId, bW)
									else
										bn("Server Browser", "Press Refresh and pick a server first.", 3)
									end
								end,
							})
							bV:AddButton({
								Text = "Smart Server Hop",
								Description = "Hops using Hop To mode + hop history avoidance",
								Callback = function()
									_tks(bL, aW.HopTo)
								end,
							})
							bV:AddButton({
								Text = "Rejoin Same Spot",
								Description = "Saves your exact CFrame, rejoins, and teleports back",
								Callback = function()
									_tks(bN)
								end,
							})
							bV:AddButton({
								Text = "Copy Server Link",
								Description = "Copies a join link for this server",
								Callback = function()
									bO()
								end,
							})
							local bW = a5:AddGroupbox("Auto Rejoin & Auto Leave", "clock")
							bB = bW:AddLabel("Auto Leave: off")
							a7.safeAddToggle(bW, "AutoRejoin", {
								Text = "Auto Rejoin On Kick / Error",
								Default = aW.AutoRejoin,
								Callback = function(v)
									aW.AutoRejoin = v == _T
								end,
							})
							a7.safeAddSlider(bW, "AutoRejoinDelay", {
								Text = "Auto Rejoin Delay",
								Default = aW.AutoRejoinDelay,
								Min = 1,
								Max = 20,
								Decimals = 0,
								Suffix = "s",
								Callback = function(v)
									aW.AutoRejoinDelay = _tn(v) or 4
								end,
							})
							a7.safeAddToggle(bW, "AutoLeaveEnabled", {
								Text = "Auto Leave Timer",
								Description = "Leaves the server after your minutes",
								Default = aW.AutoLeaveEnabled,
								Callback = function(v)
									aW.AutoLeaveEnabled = v == _T
									by = aW.AutoLeaveEnabled and os.clock() or nil
								end,
							})
							a7.safeAddSlider(bW, "AutoLeaveMinutes", {
								Text = "Leave After (Minutes)",
								Default = aW.AutoLeaveMinutes,
								Min = 1,
								Max = 240,
								Decimals = 0,
								Suffix = "m",
								Callback = function(v)
									aW.AutoLeaveMinutes = _tn(v) or 60
								end,
							})
							local bX = a5:AddGroupbox("Discord Webhooks", "megaphone")
							a7.safeAddToggle(bX, "SET_WebhookEnabled", {
								Text = "Enable Discord Webhooks",
								Default = aW.SET_WebhookEnabled,
								Callback = function(v)
									aW.SET_WebhookEnabled = v == _T
									if aW.SET_WebhookEnabled and bQ(aW.SET_WebhookLink) then
										bn("Webhook", "Webhook connected. Updates enabled.", 3)
									end
								end,
							})
							a7.safeAddInput(bX, "SET_WebhookLink", {
								Text = "Webhook URL",
								Placeholder = "Your Discord webhook link",
								Default = aW.SET_WebhookLink,
								Callback = function(v)
									aW.SET_WebhookLink = bl(v)
								end,
							})
							a7.safeAddInput(bX, "SET_DiscordUserId", {
								Text = "Discord User ID (Ping)",
								Placeholder = "Numeric Discord user ID",
								Default = aW.SET_DiscordUserId,
								Callback = function(v)
									aW.SET_DiscordUserId = bl(v)
								end,
							})
							a7.safeAddToggle(bX, "SET_WebhookNotifyStand", {
								Text = "Notify On Stand Roll",
								Default = aW.SET_WebhookNotifyStand,
								Callback = function(v)
									aW.SET_WebhookNotifyStand = v == _T
								end,
							})
							bX:AddButton({
								Text = "Do Not Press",
								Description = "Plays prank animation & sound FX locally",
								Callback = function()
									local bY = V()
									local bZ = bY and bY:FindFirstChildOfClass("Humanoid")
									if bZ then
										local b0 = _iw("Animation")
										b0.AnimationId = "rbxassetid://698251653"
										_pc(function()
											local b1 = bZ:LoadAnimation(b0)
											if b1 then
												b1:Play()
											end
										end)
									end
									local b0 = bk()
									if b0 then
										local b1 = _iw("Sound")
										b1.SoundId = "rbxassetid://6029007816"
										b1.Parent = b0
										_pc(function()
											b1:Play()
										end)
									end
									bn("Server", "Told you not to press it!", 3)
								end,
							})
							a7.safeAddToggle(bX, "SET_WebhookNotifyItem", {
								Text = "Notify On Rare Item Spawn",
								Default = aW.SET_WebhookNotifyItem,
								Callback = function(v)
									aW.SET_WebhookNotifyItem = v == _T
								end,
							})
							a7.safeAddToggle(bX, "SET_WebhookNotifyPrestige", {
								Text = "Notify On Auto Prestige",
								Default = aW.SET_WebhookNotifyPrestige,
								Callback = function(v)
									aW.SET_WebhookNotifyPrestige = v == _T
								end,
							})
							bX:AddButton({
								Text = "Test Webhook",
								Description = "Sends a test embed to your Discord webhook",
								Callback = function()
									bS()
								end,
							})
						end
						a6.fetchServers = bG
						a6.refreshServerBrowser = bI
						a6.serverHop = bL
						a6.rejoinServer = bM
						a6.rejoinSameSpot = bN
						a6.copyServerLink = bO
						a6.joinByLink = bP
						a6.loadHopHistory = bC
						a6.recordHopHistory = bE
						a6.sendWebhook = bR
						a6.testWebhook = bS
						a6.sendPrestigeWebhook = function(bV)
							if aW.SET_WebhookEnabled and aW.SET_WebhookNotifyPrestige then
								return bR(
									"Auto Prestige Update",
									_ts(bV or "Prestige milestone reached"),
									16744258,
									nil,
									_T
								)
							end
							return _F
						end
						a7.stepServerAndTimers = bU
					end
					do
						_tin(S.RenderHooks, {
							name = "M03_RenderEspAndMovement",
							fn = function(dt)
								if a7.renderEspFrame then
									a7.renderEspFrame()
								end
								if a7.stepMovementRender then
									a7.stepMovementRender(dt)
								end
							end,
						})
						_tin(S.StepHooks, {
							name = "M03_StepMovementWorldServer",
							fn = function(dt)
								if a7.stepMovementHeartbeat then
									a7.stepMovementHeartbeat(dt)
								end
								if a7.stepWorldAndSafety then
									a7.stepWorldAndSafety()
								end
								if a7.stepServerAndTimers then
									a7.stepServerAndTimers()
								end
							end,
						})
						_tin(S.UnloadHooks, function()
							for _, a8 in _ip({
								"M03_PlayerAdded",
								"M03_PlayerRemoving",
								"M03_TravelInputBegan",
								"M03_CharAddedTravel",
								"M03_SpectateGuard",
								"M03_PromptAdded",
								"M03_LoggerAdded",
								"M03_LoggerRemoving",
								"M03_LocalChatted",
								"M03_GuiErrorRejoin",
								"M03_TeleportFailed",
								"M03_WebhookItemSpawn",
								"M03_WebhookStandWatch",
							}) do
								a2(a8)
							end
							if a7.clearAllEsp then
								_pc(a7.clearAllEsp)
							end
							if a7.cleanupTravel then
								_pc(a7.cleanupTravel)
							end
							if a7.cleanupWorldAndSafety then
								_pc(a7.cleanupWorldAndSafety)
							end
						end)
					end
					return a6
				end
			end)()
			if type(aR) == "function" then
				aR(aQ)
			end
		end
		do
			local aR = (function()
				return function(aS)
					local aT = aS.Library
					local aU = aS.Window
					local S = aS.S
					local aV = aS.safeCall
					local aW = aS.CLEAN_SLUG
					local aX = aS.RunService
						or (aS.Services and aS.Services.RunService)
						or _pc(function()
							return game:GetService("RunService")
						end) and game:GetService("RunService")
					local aY = {}
					if aX then
						_tin(
							aY,
							aX.Heartbeat:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, aZ in _ip(S.StepHooks or {}) do
									if type(aZ) == "function" then
										aV("StepHook_" .. _ts(i), aZ, dt)
									elseif type(aZ) == "table" and type(aZ.fn) == "function" then
										aV(aZ.name or ("StepHook_" .. _ts(i)), aZ.fn, dt)
									end
								end
							end)
						)
						_tin(
							aY,
							aX.RenderStepped:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, aZ in _ip(S.RenderHooks or {}) do
									if type(aZ) == "function" then
										aV("RenderHook_" .. _ts(i), aZ, dt)
									elseif type(aZ) == "table" and type(aZ.fn) == "function" then
										aV(aZ.name or ("RenderHook_" .. _ts(i)), aZ.fn, dt)
									end
								end
							end)
						)
					end
					aT:OnUnload(function()
						S.Unloaded = _T
						for _, c in _ip(aY) do
							if c and c.Disconnect then
								_pc(function()
									c:Disconnect()
								end)
							end
						end
						table.clear(aY)
						for _, fn in _ip(S.UnloadHooks or {}) do
							if type(fn) == "function" then
								_pc(fn)
							end
						end
					end)
					aT:CreateSettingsTab(aU)
					aT:TryAutoload("KatalystHub_" .. aW)
				end
			end)()
			if type(aR) == "function" then
				aR(aQ)
			end
		end
	end
end
