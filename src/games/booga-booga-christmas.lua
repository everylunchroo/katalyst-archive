return function()
	return function(CTX)
		local e = game:GetService("Players")
		local j = game:GetService("ReplicatedStorage")
		local l = game:GetService("RunService")
		local o = game:GetService("UserInputService")
		local q = game:GetService("Lighting")
		local u = game:GetService("TeleportService")
		local y = game:GetService("HttpService")
		local A = game:GetService("VirtualUser")
		local B = game:GetService("VirtualInputManager")
		local C = e.LocalPlayer
		local D = CTX.ZeroUI()
		local E = "Booga_Booga_Christmas"
		local F = 11729688377
		local G = 11879754496
		local H = {
			TurnOnAura = _F,
			AuraTypeSelection = "SwingHit",
			PlayerReachRange = 18,
			FaceEnemyEnabled = _F,
			HitboxEnabled = _F,
			HitboxSize = 8,
			AutoHealEnabled = _F,
			HealFruit = "Bloodfruit",
			HealThreshold = 65,
			SmartHealEnabled = _F,
			AutoEatEnabled = _F,
			EatFruit = "Berry",
			EatThreshold = 60,
			AutoBoltEnabled = _F,
			AutoBoltRange = 60,
			CritterAuraEnabled = _F,
			PlantEnabled = _F,
			PlantFruit = "Bloodfruit",
			PlantRange = 30,
			HarvestEnabled = _F,
			HarvestRange = 30,
			TweenToPlantBox = _F,
			PlantingTweenSpeed = 25,
			GoldNodeAuraEnabled = _F,
			IceAuraEnabled = _F,
			ResourceAuraEnabled = _F,
			ResourceRange = 30,
			AutoPickupEnabled = _F,
			PickupRange = 28,
			PickupDelay = 0.15,
			CraftItemName = "",
			AutoCraftEnabled = _F,
			CraftDelay = 1.0,
			AutoCraftPotionEnabled = _F,
			SelectedPotion = "Health Potion",
			AutoFuelEnabled = _F,
			FuelType = "Log",
			AutoSandEnabled = _F,
			AutoRebirthEnabled = _F,
			RebirthLevel = 100,
			SelectedPlacementType = "Plant Box",
			PlacementAmountX = 3,
			PlacementSpacingX = 5.1,
			PlacementSpacingZ = 5.1,
			AutoChestEnabled = _F,
			MultiCoinPresserEnabled = _F,
			AutoSkipCrate = _F,
			PlayerESPEnabled = _F,
			PlayerESPColor = _cr(80, 220, 255),
			ShowLocalESP = _F,
			ESP_ShowNames = _T,
			ESP_ShowPlayersHealth = _T,
			ESP_ShowDistance = _T,
			OreESPEnabled = _F,
			GodBossESPEnabled = _F,
			TribeTotemESPEnabled = _F,
			ItemESPEnabled = _F,
			ItemESPQuery = "",
			YBNoShadows = _F,
			YBHideMap = _F,
			PotatoMode = _F,
			FreeCam = _F,
			FreeCamSpeed = 60,
			WalkSpeedEnabled = _F,
			WalkSpeed = 22,
			MaxSlopeEnabled = _F,
			HipHeightEnabled = _F,
			HipHeight = 2,
			BigHead = _F,
			Noclip = _F,
			Fly = _F,
			FlySpeed = 65,
			StaffDetectionsEnabled = _F,
			LeaveOnStaff = _F,
			YBNearbyAlert = _F,
			AutoRespawnEnabled = _F,
			ServerHopMode = "OverWorld Servers",
		}
		local I = {}
		local J = {}
		local K = {}
		local L = {}
		local M = {}
		local N = {}
		local O = {}
		local P = {}
		local Q = {}
		local R = {}
		local T = {
			WalkSpeed = nil,
			MaxSlopeAngle = nil,
			HipHeight = nil,
			HeadSize = nil,
			GlobalShadows = nil,
			CameraType = nil,
			CameraSubject = nil,
			FreeCamCFrame = nil,
			FlyBV = nil,
			FlyBG = nil,
			LastHealAt = 0,
			LastEatAt = 0,
			LastAuraAt = 0,
			LastNodeAt = 0,
			LastPickupAt = 0,
			LastPlantAt = 0,
			LastHarvestAt = 0,
		}
		local function U(V, fn, ...)
			local ok, W = _pc(fn, ...)
			if not ok and not J[V] then
				J[V] = _T
				warn("[KatalystHub:" .. E .. "] " .. _ts(V) .. ": " .. _ts(W))
			end
			return ok, W
		end
		local function V(W)
			local X = I[W]
			if X then
				if _tf(X) == "RBXScriptConnection" or (type(X) == "table" and type(X.Disconnect) == "function") then
					_pc(function()
						X:Disconnect()
					end)
				end
				I[W] = nil
			end
		end
		local function W()
			return C and C.Character or nil
		end
		local function X()
			local Y = W()
			return Y and Y:FindFirstChildOfClass("Humanoid") or nil
		end
		local function Y()
			local Z = W()
			return Z and (Z:FindFirstChild("HumanoidRootPart") or Z.PrimaryPart) or nil
		end
		local function Z()
			return j:FindFirstChild("Modules")
		end
		local function aa(ab)
			local ac = Z()
			local ad = ac and ac:FindFirstChild(ab)
			if ad and ad:IsA("ModuleScript") then
				local ok, ae = _pc(require, ad)
				if ok then
					return ae
				end
			end
			return nil
		end
		local function ab()
			return j:FindFirstChild("ByteNetReliable") or j:FindFirstChild("ByteNetReliable", _T)
		end
		local function ac(ad)
			if not ad or ad == "" then
				return nil
			end
			if K[ad] then
				return K[ad]
			end
			local ae = aa("Packets")
			if type(ae) == "table" and type(ae[ad]) == "table" then
				local af = ae[ad]
				for _, ag in _ip({ "id", "Id", "_id", "packetId", "packetID", "ID" }) do
					local ah = af[ag]
					if type(ah) == "number" and ah > 0 then
						K[ad] = ah
						return ah
					end
				end
			end
			return nil
		end
		local function ad(ae)
			if not ae or ae == "" then
				return nil
			end
			local af = aa("ItemIDS")
			if type(af) == "table" then
				if type(af[ae]) == "number" then
					return af[ae]
				end
				local ag = ae:lower()
				for k, v in _pr(af) do
					if type(k) == "string" and k:lower() == ag and type(v) == "number" then
						return v
					end
				end
			end
			return nil
		end
		local function ae(af)
			local ag = aa("Packets")
			if type(ag) == "table" and type(ag[af]) == "table" and type(ag[af].send) == "function" then
				U("PacketSend:" .. af, ag[af].send)
				return _T
			end
			local ah = ab()
			local ai = ac(af)
			if ah and ai then
				local aj = buffer.create(2)
				buffer.writeu8(aj, 0, 0)
				buffer.writeu8(aj, 1, ai)
				U("ByteNet:" .. af, ah.FireServer, ah, aj)
				return _T
			end
			return _F
		end
		local function af(ag)
			local ah = ad(ag)
			local ai = ac("CraftItem")
			local aj = ab()
			if aj and ai and ah then
				local ak = buffer.create(4)
				buffer.writeu8(ak, 0, 0)
				buffer.writeu8(ak, 1, ai)
				buffer.writeu16(ak, 2, ah)
				U("ByteNet:CraftItem", aj.FireServer, aj, ak)
				return _T
			end
			local ak = aa("Packets")
			if
				type(ak) == "table"
				and type(ak.CraftItem) == "table"
				and type(ak.CraftItem.send) == "function"
				and ah
			then
				U("Packet:CraftItem", ak.CraftItem.send, ah)
				return _T
			end
			return _F
		end
		local function ag(ah)
			local ai = ad(ah)
			if not ai then
				return _F
			end
			local aj = ac("UseBagItem")
			local ak = ab()
			if ak and aj then
				local al = buffer.create(8)
				buffer.writeu8(al, 0, 0)
				buffer.writeu8(al, 1, aj)
				buffer.writeu32(al, 2, 1)
				buffer.writeu16(al, 6, ai)
				U("ByteNet:UseBagItem", ak.FireServer, ak, al)
				return _T
			end
			return _F
		end
		local function ah(ai, aj, cf)
			local ak = cf.Position
			local rx, ry, rz = cf:ToOrientation()
			buffer.writef32(ai, aj, ak.X)
			buffer.writef32(ai, aj + 4, ak.Y)
			buffer.writef32(ai, aj + 8, ak.Z)
			buffer.writei16(ai, aj + 12, _mc(_mf(rx * 1000), -32767, 32767))
			buffer.writei16(ai, aj + 14, _mc(_mf(ry * 1000), -32767, 32767))
			buffer.writei16(ai, aj + 16, _mc(_mf(rz * 1000), -32767, 32767))
		end
		local function ai(aj, cf)
			local ak = aa("Packets")
			if
				type(ak) == "table"
				and type(ak.PlaceStructure) == "table"
				and type(ak.PlaceStructure.send) == "function"
			then
				U("Packet:PlaceStructure", ak.PlaceStructure.send, { buildingName = aj, cframe = cf })
				return _T
			end
			local al = ab()
			local am = ac("PlaceStructure")
			if al and am and type(aj) == "string" and #aj > 0 then
				local an = #aj
				local ao = buffer.create(4 + an + 18)
				buffer.writeu8(ao, 0, 0)
				buffer.writeu8(ao, 1, am)
				buffer.writeu16(ao, 2, an)
				buffer.writestring(ao, 4, aj)
				ah(ao, 4 + an, cf)
				U("ByteNet:PlaceStructure", al.FireServer, al, ao)
				return _T
			end
			return _F
		end
		local function aj(ak, al)
			local am = Y()
			if not am then
				return
			end
			for _, an in _ip(workspace:GetDescendants()) do
				if an:IsA("ProximityPrompt") and an.Enabled then
					local ao = an.Parent
					local ap = ao and (ao:IsA("BasePart") and ao or ao:FindFirstChildWhichIsA("BasePart", _T))
					if ap and (ap.Position - am.Position).Magnitude <= ak then
						if not al or (ao.Name:lower():find(al) or an.ObjectText:lower():find(al)) then
							if type(fireproximityprompt) == "function" then
								_pc(fireproximityprompt, an)
							end
						end
					end
				elseif an:IsA("ClickDetector") then
					local ao = an.Parent
					local ap = ao and (ao:IsA("BasePart") and ao or ao:FindFirstChildWhichIsA("BasePart", _T))
					if ap and (ap.Position - am.Position).Magnitude <= ak then
						if not al or ao.Name:lower():find(al) then
							if type(fireclickdetector) == "function" then
								_pc(fireclickdetector, an)
							end
						end
					end
				end
			end
		end
		local function ak(al)
			local am = Y()
			if not am then
				return
			end
			if H.FaceEnemyEnabled and al then
				am.CFrame = _CF.lookAt(am.Position, _vn(al.X, am.Position.Y, al.Z))
			end
			if H.AuraTypeSelection == "SwingHit" then
				local an = W()
				local ao = an and an:FindFirstChildOfClass("Tool")
				if ao then
					ao:Activate()
				end
			end
			ae("ClientSwing")
		end
		local function al()
			for am, an in _pr(O) do
				if _tf(am) == "Instance" and am.Parent and am:IsA("BasePart") then
					am.Size = an
					am.Transparency = 1
					am.CanCollide = _F
				end
			end
			table.clear(O)
		end
		local function am()
			for an, ao in _pr(N) do
				if _tf(an) == "Instance" and an.Parent and an:IsA("BasePart") then
					an.CanCollide = ao
				end
			end
			table.clear(N)
		end
		local function an()
			if T.FlyBV then
				_pc(function()
					T.FlyBV:Destroy()
				end)
				T.FlyBV = nil
			end
			if T.FlyBG then
				_pc(function()
					T.FlyBG:Destroy()
				end)
				T.FlyBG = nil
			end
			local ao = X()
			if ao then
				ao.PlatformStand = _F
			end
		end
		local function ao()
			for ap, aq in _pr(P) do
				if _tf(ap) == "Instance" and ap.Parent and ap:IsA("BasePart") then
					ap.LocalTransparencyModifier = aq
				end
			end
			table.clear(P)
		end
		local function ap()
			for aq, ar in _pr(Q) do
				if _tf(aq) == "Instance" and aq.Parent then
					if aq:IsA("BasePart") then
						aq.Material = ar
					elseif aq:IsA("ParticleEmitter") or aq:IsA("Trail") or aq:IsA("Smoke") then
						aq.Enabled = ar
					end
				end
			end
			table.clear(Q)
		end
		local function aq(ar, as)
			local at = ar[as]
			if at then
				if at.Highlight then
					_pc(function()
						at.Highlight:Destroy()
					end)
				end
				if at.Billboard then
					_pc(function()
						at.Billboard:Destroy()
					end)
				end
				ar[as] = nil
			end
		end
		local function ar()
			for as in _pr(L) do
				aq(L, as)
			end
			for as in _pr(M) do
				aq(M, as)
			end
		end
		local function as(at, au, av)
			if not at or not at.Parent then
				return
			end
			local aw = at:IsA("BasePart") and at or (at.PrimaryPart or at:FindFirstChildWhichIsA("BasePart", _T))
			if not aw then
				return
			end
			local ay = M[at]
			if not ay then
				ay = {}
				M[at] = ay
			end
			if not ay.Highlight or ay.Highlight.Parent ~= at then
				if ay.Highlight then
					_pc(function()
						ay.Highlight:Destroy()
					end)
				end
				local hl = _iw("Highlight")
				hl.Name = "_KH_BoogaWorldHL"
				hl.Adornee = at
				hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
				hl.Parent = at
				ay.Highlight = hl
			end
			ay.Highlight.FillColor = av
			ay.Highlight.OutlineColor = av
			ay.Highlight.FillTransparency = 0.65
			ay.Highlight.OutlineTransparency = 0
			if not ay.Billboard or ay.Billboard.Parent ~= aw then
				if ay.Billboard then
					_pc(function()
						ay.Billboard:Destroy()
					end)
				end
				local bb = _iw("BillboardGui")
				bb.Name = "_KH_BoogaWorldBB"
				bb.Adornee = aw
				bb.Size = _uo(180, 34)
				bb.StudsOffsetWorldSpace = _vn(0, 2.5, 0)
				bb.AlwaysOnTop = _T
				bb.Parent = aw
				local aA = _iw("TextLabel")
				aA.Size = _us(1, 1)
				aA.BackgroundTransparency = 1
				aA.Font = Enum.Font.GothamBold
				aA.TextSize = 13
				aA.TextStrokeTransparency = 0.25
				aA.Parent = bb
				ay.Billboard = bb
				ay.Label = aA
			end
			local aA = Y()
			ay.Label.TextColor3 = av
			if aA then
				ay.Label.Text = _sf("%s [%dm]", au, _mf((aw.Position - aA.Position).Magnitude))
			else
				ay.Label.Text = au
			end
		end
		local function at()
			local au = Y()
			if H.PlayerESPEnabled then
				for _, av in _ip(e:GetPlayers()) do
					local aw = (av == C and not H.ShowLocalESP)
					local ch = av.Character
					local ay = ch and ch:FindFirstChildOfClass("Humanoid")
					local aA = ch and ch:FindFirstChild("HumanoidRootPart")
					local aB = ch and (ch:FindFirstChild("Head") or aA)
					if aw or not ch or not ay or not aB or ay.Health <= 0 then
						aq(L, av)
					else
						local aC = L[av]
						if not aC then
							aC = {}
							L[av] = aC
						end
						if not aC.Highlight or aC.Highlight.Parent ~= ch then
							if aC.Highlight then
								_pc(function()
									aC.Highlight:Destroy()
								end)
							end
							local hl = _iw("Highlight")
							hl.Name = "_KH_BoogaPlayerHL"
							hl.Adornee = ch
							hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
							hl.Parent = ch
							aC.Highlight = hl
						end
						aC.Highlight.FillColor = H.PlayerESPColor
						aC.Highlight.OutlineColor = H.PlayerESPColor
						aC.Highlight.FillTransparency = 0.55
						aC.Highlight.OutlineTransparency = 0
						if H.ESP_ShowNames or H.ESP_ShowPlayersHealth or H.ESP_ShowDistance then
							if not aC.Billboard or aC.Billboard.Parent ~= aB then
								if aC.Billboard then
									_pc(function()
										aC.Billboard:Destroy()
									end)
								end
								local bb = _iw("BillboardGui")
								bb.Name = "_KH_BoogaPlayerBB"
								bb.Adornee = aB
								bb.Size = _uo(200, 40)
								bb.StudsOffsetWorldSpace = _vn(0, 2.8, 0)
								bb.AlwaysOnTop = _T
								bb.Parent = aB
								local aD = _iw("TextLabel")
								aD.Size = _us(1, 1)
								aD.BackgroundTransparency = 1
								aD.Font = Enum.Font.GothamBold
								aD.TextSize = 13
								aD.TextStrokeTransparency = 0.25
								aD.Parent = bb
								aC.Billboard = bb
								aC.Label = aD
							end
							local aD = {}
							if H.ESP_ShowNames then
								_tin(aD, av.DisplayName ~= "" and av.DisplayName or av.Name)
							end
							if H.ESP_ShowPlayersHealth then
								_tin(aD, _sf("[%d/%d]", _mf(ay.Health), _mf(ay.MaxHealth)))
							end
							if H.ESP_ShowDistance and au and aA then
								_tin(aD, _sf("%dm", _mf((aA.Position - au.Position).Magnitude)))
							end
							aC.Label.TextColor3 = H.PlayerESPColor
							aC.Label.Text = _tcc(aD, " ")
						elseif aC.Billboard then
							aC.Billboard:Destroy()
							aC.Billboard = nil
							aC.Label = nil
						end
					end
				end
				for av in _pr(L) do
					if not av.Parent then
						aq(L, av)
					end
				end
			else
				for av in _pr(L) do
					aq(L, av)
				end
			end
			local av = {}
			if H.OreESPEnabled or H.GodBossESPEnabled or H.TribeTotemESPEnabled or H.ItemESPEnabled then
				local aw = H.ItemESPQuery:lower()
				for _, ay in _ip(workspace:GetChildren()) do
					local nm = ay.Name:lower()
					if
						H.OreESPEnabled
						and (
							nm:find("gold")
							or nm:find("crystal")
							or nm:find("emerald")
							or nm:find("iron")
							or nm:find("coal")
							or nm:find("ice")
						)
					then
						av[ay] = _T
						as(ay, ay.Name, _cr(255, 215, 60))
					elseif
						H.GodBossESPEnabled
						and (
							nm:find("god")
							or nm:find("queen")
							or nm:find("boss")
							or nm:find("shelly")
							or nm:find("guardian")
						)
					then
						av[ay] = _T
						as(ay, ay.Name, _cr(255, 75, 75))
					elseif H.TribeTotemESPEnabled and nm:find("totem") then
						av[ay] = _T
						as(ay, ay.Name, _cr(160, 120, 255))
					elseif H.ItemESPEnabled and ay:FindFirstChild("Pickup") then
						if aw == "" or nm:find(aw, 1, _T) then
							av[ay] = _T
							as(ay, ay.Name, _cr(110, 255, 140))
						end
					end
				end
				local ay = workspace:FindFirstChild("Items")
				if H.ItemESPEnabled and ay then
					for _, aA in _ip(ay:GetChildren()) do
						if aw == "" or aA.Name:lower():find(aw, 1, _T) then
							av[aA] = _T
							as(aA, aA.Name, _cr(110, 255, 140))
						end
					end
				end
			end
			for aw in _pr(M) do
				if not av[aw] or not aw.Parent then
					aq(M, aw)
				end
			end
		end
		local function au()
			V("ESPLoop")
			if
				H.PlayerESPEnabled
				or H.OreESPEnabled
				or H.GodBossESPEnabled
				or H.TribeTotemESPEnabled
				or H.ItemESPEnabled
			then
				I.ESPLoop = l.Heartbeat:Connect(function()
					U("ESP:Update", at)
				end)
			else
				ar()
			end
		end
		local function av(aw)
			if not aw or aw == C then
				return _F
			end
			local ok, ay = _pc(aw.GetRankInGroup, aw, game.CreatorId)
			if ok and type(ay) == "number" and ay >= 100 then
				return _T
			end
			return aw:GetAttribute("IsAdmin") == _T or aw:GetAttribute("Staff") == _T
		end
		local function aw(ay)
			U("ServerHop", function()
				local aA = ay == "Void Servers" and G or F
				local aB = _sf(
					"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&excludeFullGames=true&limit=100",
					aA
				)
				local ok, aC = _pc(game.HttpGet, game, aB)
				if ok and type(aC) == "string" then
					local aD = y:JSONDecode(aC)
					for _, aE in _ip((type(aD) == "table" and aD.data) or {}) do
						if aE.id ~= game.JobId and (aE.playing or 0) < (aE.maxPlayers or 100) then
							u:TeleportToPlaceInstance(aA, aE.id, C)
							return
						end
					end
				end
				u:Teleport(aA, C)
			end)
		end
		local ay = {}
		local aA = D:CreateWindow({
			Title = "KATALYST",
			SubTitle = "BOOGA BOOGA [CHRISTMAS!]",
			ConfigFolder = "KatalystHub_" .. E,
			Width = 790,
			Height = 550,
			Keybind = Enum.KeyCode.RightControl,
		})
		aA:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"ByteNetReliable binary packet encoder (CraftItem, UseBagItem, PlaceStructure, ClientSwing)",
				"Kill Aura, Hitbox Expander, Auto Heal (Bloodfruit/Jelly), Auto Eat & Auto Bolt",
				"Auto Plant / Harvest, Gold & Ice Node Auras, Auto Pickup & Structure Grid Builder",
				"Ore / God Boss / Tribe Totem / Item ESP, Staff Detection & Void/OverWorld Hop",
			},
		})
		local aB = aA:AddCategory("Combat")
		local aC = aB:AddTab("Combat / PvP", "swords")
		ay.PvPTab = aC
		local aD = aA:AddCategory("Farming")
		local aE = aD:AddTab("Farming & Nodes", "wheat")
		ay.NodesTab = aE
		local aF = aD:AddTab("Automation", "cog")
		ay.AutoTab = aF
		local aG = aD:AddTab("Building & Crates", "hammer")
		ay.BuildTab = aG
		local aH = aA:AddCategory("Visuals")
		local aI = aH:AddTab("ESP / Visuals", "eye")
		ay.ESPTab = aI
		local aJ = aH:AddTab("World / Misc", "sun")
		ay.WorldTab = aJ
		local aK = aA:AddCategory("Misc")
		local aL = aK:AddTab("Movement & Safety", "shield")
		ay.UtilityTab = aL
		do
			local aM = aC:AddGroupbox("Kill Aura & Reach", "swords")
			local aN = aM:AddToggle("TurnOnAura", {
				Text = "Kill Aura",
				Description = "Swings at nearby players within reach",
				Default = _F,
				Callback = function(aO)
					H.TurnOnAura = aO
					V("KillAura")
					if aO then
						I.KillAura = l.Heartbeat:Connect(function()
							if not H.TurnOnAura then
								return
							end
							local aP = os.clock()
							if aP - T.LastAuraAt < 0.14 then
								return
							end
							local aQ = Y()
							if not aQ then
								return
							end
							for _, aR in _ip(e:GetPlayers()) do
								if aR ~= C and aR.Character then
									local aS = aR.Character:FindFirstChildOfClass("Humanoid")
									local aT = aR.Character:FindFirstChild("HumanoidRootPart")
									if
										aS
										and aS.Health > 0
										and aT
										and (aT.Position - aQ.Position).Magnitude <= H.PlayerReachRange
									then
										T.LastAuraAt = aP
										ak(aT.Position)
										break
									end
								end
							end
						end)
					end
				end,
			})
			D:BindKeybind(aN, { Mode = "Toggle" })
			aM:AddDropdown("AuraTypeSelection", {
				Text = "Aura Mode",
				Values = { "SwingHit", "NoSwingHit" },
				Default = "SwingHit",
				Callback = function(aO)
					if type(aO) == "string" then
						H.AuraTypeSelection = aO
					end
				end,
			})
			aM:AddSlider("PlayerReachRange", {
				Text = "Reach Range",
				Default = 18,
				Min = 5,
				Max = 40,
				Decimals = 0,
				Callback = function(aO)
					H.PlayerReachRange = _tn(aO) or 18
				end,
			})
			aM:AddToggle("FaceEnemyEnabled", {
				Text = "Face Enemy",
				Default = _F,
				Callback = function(aO)
					H.FaceEnemyEnabled = aO
				end,
			})
			aM:AddToggle("HitboxEnabled", {
				Text = "Hitbox Expander",
				Default = _F,
				Callback = function(aO)
					H.HitboxEnabled = aO
					V("HitboxLoop")
					if aO then
						I.HitboxLoop = l.Heartbeat:Connect(function()
							if not H.HitboxEnabled then
								return
							end
							for _, aP in _ip(e:GetPlayers()) do
								if aP ~= C and aP.Character then
									local aQ = aP.Character:FindFirstChild("HumanoidRootPart")
									if aQ then
										if O[aQ] == nil then
											O[aQ] = aQ.Size
										end
										aQ.Size = _vn(H.HitboxSize, H.HitboxSize, H.HitboxSize)
										aQ.Transparency = 0.7
										aQ.CanCollide = _F
									end
								end
							end
						end)
					else
						al()
					end
				end,
			})
			aM:AddSlider("HitboxSize", {
				Text = "Hitbox Size",
				Default = 8,
				Min = 2,
				Max = 25,
				Decimals = 1,
				Callback = function(aO)
					H.HitboxSize = _tn(aO) or 8
				end,
			})
		end
		do
			local aM = aC:AddGroupbox("Healing & Food", "heart")
			local aN = aM:AddToggle("AutoHealEnabled", {
				Text = "Auto Heal",
				Description = "Consumes your chosen heal fruit when health drops below threshold",
				Default = _F,
				Callback = function(aO)
					H.AutoHealEnabled = aO
					V("AutoHeal")
					if aO then
						I.AutoHeal = l.Heartbeat:Connect(function()
							if not H.AutoHealEnabled then
								return
							end
							local aP = X()
							if not aP or aP.MaxHealth <= 0 or aP.Health <= 0 then
								return
							end
							local aQ = (aP.Health / aP.MaxHealth) * 100
							if aQ <= H.HealThreshold then
								local aR = os.clock()
								local aS = H.SmartHealEnabled and 0.08 or 0.18
								if aR - T.LastHealAt >= aS then
									T.LastHealAt = aR
									ag(H.HealFruit)
									if H.SmartHealEnabled and aQ <= 45 then
										ag(H.HealFruit)
									end
								end
							end
						end)
					end
				end,
			})
			D:BindKeybind(aN, { Mode = "Toggle" })
			aM:AddDropdown("HealFruit", {
				Text = "Heal Fruit",
				Values = { "Bloodfruit", "Jelly", "Coconut", "Bluefruit", "Berry", "Carrot", "Apple" },
				Default = "Bloodfruit",
				Callback = function(aO)
					if type(aO) == "string" then
						H.HealFruit = aO
					end
				end,
			})
			aM:AddSlider("HealThreshold", {
				Text = "Heal Threshold (%)",
				Default = 65,
				Min = 10,
				Max = 95,
				Decimals = 0,
				Callback = function(aO)
					H.HealThreshold = _tn(aO) or 65
				end,
			})
			aM:AddToggle("SmartHealEnabled", {
				Text = "Smart Heal",
				Description = "Double-consumes on critical HP",
				Default = _F,
				Callback = function(aO)
					H.SmartHealEnabled = aO
				end,
			})
			aM:AddToggle("AutoEatEnabled", {
				Text = "Auto Eat",
				Default = _F,
				Callback = function(aO)
					H.AutoEatEnabled = aO
					V("AutoEat")
					if aO then
						I.AutoEat = l.Heartbeat:Connect(function()
							if not H.AutoEatEnabled then
								return
							end
							local aP = os.clock()
							if aP - T.LastEatAt < 1.5 then
								return
							end
							local aQ = W()
							local aR = (C and C:GetAttribute("Hunger")) or (aQ and aQ:GetAttribute("Hunger"))
							if type(aR) == "number" and aR <= H.EatThreshold then
								T.LastEatAt = aP
								ag(H.EatFruit)
							end
						end)
					end
				end,
			})
			aM:AddDropdown("EatFruit", {
				Text = "Eat Fruit",
				Values = { "Berry", "Bloodfruit", "Apple", "Coconut", "Carrot", "Cooked Meat" },
				Default = "Berry",
				Callback = function(aO)
					if type(aO) == "string" then
						H.EatFruit = aO
					end
				end,
			})
			aM:AddSlider("EatThreshold", {
				Text = "Eat Threshold (%)",
				Default = 60,
				Min = 10,
				Max = 95,
				Decimals = 0,
				Callback = function(aO)
					H.EatThreshold = _tn(aO) or 60
				end,
			})
		end
		do
			local aM = aC:AddGroupbox("Ballista & Critters", "crosshair")
			aM:AddToggle("AutoBoltEnabled", {
				Text = "Auto Bolt",
				Description = "Triggers nearby Ballista / ranged shots when enemies enter range",
				Default = _F,
				Callback = function(aN)
					H.AutoBoltEnabled = aN
					if aN then
						_tks(function()
							while H.AutoBoltEnabled and not D.Unloaded do
								U("AutoBolt", function()
									local aO = Y()
									if not aO then
										return
									end
									for _, aP in _ip(e:GetPlayers()) do
										if aP ~= C and aP.Character then
											local aQ = aP.Character:FindFirstChild("HumanoidRootPart")
											if aQ and (aQ.Position - aO.Position).Magnitude <= H.AutoBoltRange then
												aj(20, "ballista")
												break
											end
										end
									end
								end)
								_tkw(0.35)
							end
						end)
					end
				end,
			})
			aM:AddSlider("AutoBoltRange", {
				Text = "Auto Bolt Range",
				Default = 60,
				Min = 15,
				Max = 150,
				Decimals = 0,
				Callback = function(aN)
					H.AutoBoltRange = _tn(aN) or 60
				end,
			})
			aM:AddToggle("CritterAuraEnabled", {
				Text = "Critter Aura",
				Description = "Attacks nearby workspace critters",
				Default = _F,
				Callback = function(aN)
					H.CritterAuraEnabled = aN
					if aN then
						_tks(function()
							while H.CritterAuraEnabled and not D.Unloaded do
								U("CritterAura", function()
									local aO = Y()
									local aP = workspace:FindFirstChild("Critters")
									if not aO or not aP then
										return
									end
									for _, cr in _ip(aP:GetChildren()) do
										local aQ = cr:IsA("BasePart") and cr
											or (
												cr:IsA("Model")
												and (cr.PrimaryPart or cr:FindFirstChildWhichIsA("BasePart", _T))
											)
										if aQ and (aQ.Position - aO.Position).Magnitude <= H.PlayerReachRange then
											ak(aQ.Position)
											break
										end
									end
								end)
								_tkw(0.2)
							end
						end)
					end
				end,
			})
		end
		do
			local aM = aE:AddGroupbox("Plant & Harvest", "sprout")
			aM:AddToggle("PlantEnabled", {
				Text = "Auto Plant",
				Description = "Plants selected fruit in nearby Plant Boxes",
				Default = _F,
				Callback = function(aN)
					H.PlantEnabled = aN
					if aN then
						_tks(function()
							while H.PlantEnabled and not D.Unloaded do
								U("AutoPlant", function()
									local aO = Y()
									if not aO then
										return
									end
									for _, aP in _ip(workspace:GetDescendants()) do
										if not H.PlantEnabled then
											break
										end
										if aP:IsA("Model") and aP.Name == "Plant Box" then
											local aQ = aP.PrimaryPart or aP:FindFirstChildWhichIsA("BasePart", _T)
											if aQ and (aQ.Position - aO.Position).Magnitude <= H.PlantRange then
												if H.TweenToPlantBox then
													aO.CFrame = _cf(aQ.Position + _vn(0, 3, 0))
												end
												aj(12, "plant")
												ag(H.PlantFruit)
											end
										end
									end
								end)
								_tkw(0.25)
							end
						end)
					end
				end,
			})
			aM:AddDropdown("PlantFruit", {
				Text = "Plant Fruit",
				Values = { "Bloodfruit", "Bluefruit", "Jelly", "Lemon", "Apple", "Strawberry", "Carrot" },
				Default = "Bloodfruit",
				Callback = function(aN)
					if type(aN) == "string" then
						H.PlantFruit = aN
					end
				end,
			})
			aM:AddSlider("PlantRange", {
				Text = "Plant Range",
				Default = 30,
				Min = 10,
				Max = 80,
				Decimals = 0,
				Callback = function(aN)
					H.PlantRange = _tn(aN) or 30
				end,
			})
			aM:AddToggle("HarvestEnabled", {
				Text = "Auto Harvest",
				Description = "Harvests nearby grown crops and bushes",
				Default = _F,
				Callback = function(aN)
					H.HarvestEnabled = aN
					if aN then
						_tks(function()
							while H.HarvestEnabled and not D.Unloaded do
								U("AutoHarvest", function()
									aj(H.HarvestRange, "harvest")
									aj(H.HarvestRange, "pick")
								end)
								_tkw(0.25)
							end
						end)
					end
				end,
			})
			aM:AddSlider("HarvestRange", {
				Text = "Harvest Range",
				Default = 30,
				Min = 10,
				Max = 80,
				Decimals = 0,
				Callback = function(aN)
					H.HarvestRange = _tn(aN) or 30
				end,
			})
			aM:AddToggle("TweenToPlantBox", {
				Text = "Move to Plant Box",
				Default = _F,
				Callback = function(aN)
					H.TweenToPlantBox = aN
				end,
			})
			aM:AddSlider("PlantingTweenSpeed", {
				Text = "Plant Move Speed",
				Default = 25,
				Min = 10,
				Max = 80,
				Decimals = 0,
				Callback = function(aN)
					H.PlantingTweenSpeed = _tn(aN) or 25
				end,
			})
		end
		do
			local aM = aE:AddGroupbox("Node Farm & Pickup", "gem")
			aM:AddToggle("GoldNodeAuraEnabled", {
				Text = "Gold Node Aura",
				Description = "Swings at nearby Gold Nodes",
				Default = _F,
				Callback = function(aN)
					H.GoldNodeAuraEnabled = aN
					if aN then
						_tks(function()
							while H.GoldNodeAuraEnabled and not D.Unloaded do
								U("GoldNodeAura", function()
									local aO = Y()
									if not aO then
										return
									end
									for _, aP in _ip(workspace:GetChildren()) do
										local nm = aP.Name:lower()
										if nm:find("gold") then
											local aQ = aP:IsA("BasePart") and aP
												or (
													aP:IsA("Model")
													and (aP.PrimaryPart or aP:FindFirstChildWhichIsA("BasePart", _T))
												)
											if aQ and (aQ.Position - aO.Position).Magnitude <= H.ResourceRange then
												ak(aQ.Position)
												break
											end
										end
									end
								end)
								_tkw(0.18)
							end
						end)
					end
				end,
			})
			aM:AddToggle("IceAuraEnabled", {
				Text = "Ice / Crystal Node Aura",
				Description = "Swings at nearby Ice Nodes & Crystal Lodes",
				Default = _F,
				Callback = function(aN)
					H.IceAuraEnabled = aN
					if aN then
						_tks(function()
							while H.IceAuraEnabled and not D.Unloaded do
								U("IceAura", function()
									local aO = Y()
									if not aO then
										return
									end
									for _, aP in _ip(workspace:GetChildren()) do
										local nm = aP.Name:lower()
										if nm:find("ice") or nm:find("crystal") then
											local aQ = aP:IsA("BasePart") and aP
												or (
													aP:IsA("Model")
													and (aP.PrimaryPart or aP:FindFirstChildWhichIsA("BasePart", _T))
												)
											if aQ and (aQ.Position - aO.Position).Magnitude <= H.ResourceRange then
												ak(aQ.Position)
												break
											end
										end
									end
								end)
								_tkw(0.18)
							end
						end)
					end
				end,
			})
			aM:AddToggle("ResourceAuraEnabled", {
				Text = "Resource Aura (All Nodes)",
				Description = "Swings at nearby ore, stone, and wood nodes",
				Default = _F,
				Callback = function(aN)
					H.ResourceAuraEnabled = aN
					if aN then
						_tks(function()
							while H.ResourceAuraEnabled and not D.Unloaded do
								U("ResourceAura", function()
									local aO = Y()
									if not aO then
										return
									end
									for _, aP in _ip(workspace:GetChildren()) do
										if
											aP:GetAttribute("Health") ~= nil
											or aP:FindFirstChild("Health")
											or aP:FindFirstChild("Node")
										then
											local aQ = aP:IsA("BasePart") and aP
												or (
													aP:IsA("Model")
													and (aP.PrimaryPart or aP:FindFirstChildWhichIsA("BasePart", _T))
												)
											if aQ and (aQ.Position - aO.Position).Magnitude <= H.ResourceRange then
												ak(aQ.Position)
												break
											end
										end
									end
								end)
								_tkw(0.18)
							end
						end)
					end
				end,
			})
			aM:AddSlider("ResourceRange", {
				Text = "Resource Range",
				Default = 30,
				Min = 10,
				Max = 80,
				Decimals = 0,
				Callback = function(aN)
					H.ResourceRange = _tn(aN) or 30
				end,
			})
			aM:AddToggle("AutoPickupEnabled", {
				Text = "Auto Pickup Items",
				Default = _F,
				Callback = function(aN)
					H.AutoPickupEnabled = aN
					if aN then
						_tks(function()
							while H.AutoPickupEnabled and not D.Unloaded do
								U("AutoPickup", function()
									aj(H.PickupRange, nil)
								end)
								_tkw(_mx(0.05, H.PickupDelay))
							end
						end)
					end
				end,
			})
			aM:AddSlider("PickupRange", {
				Text = "Pickup Range",
				Default = 28,
				Min = 5,
				Max = 60,
				Decimals = 0,
				Callback = function(aN)
					H.PickupRange = _tn(aN) or 28
				end,
			})
			aM:AddSlider("PickupDelay", {
				Text = "Pickup Delay (s)",
				Default = 0.15,
				Min = 0.05,
				Max = 1.0,
				Decimals = 2,
				Callback = function(aN)
					H.PickupDelay = _tn(aN) or 0.15
				end,
			})
		end
		do
			local aM = aF:AddGroupbox("Crafting & Potions", "wrench")
			aM:AddInput("CraftItemName", {
				Text = "Craft Item Name",
				Placeholder = "e.g. Plant Box, Wood Wall",
				Default = "",
				Callback = function(aN)
					H.CraftItemName = _ts(aN or "")
				end,
			})
			aM:AddToggle("AutoCraftEnabled", {
				Text = "Auto Craft",
				Description = "Crafts the item above repeatedly via CraftItem packet",
				Default = _F,
				Callback = function(aN)
					H.AutoCraftEnabled = aN
					if aN then
						_tks(function()
							while H.AutoCraftEnabled and not D.Unloaded do
								if H.CraftItemName ~= "" then
									af(H.CraftItemName)
								end
								_tkw(_mx(0.2, H.CraftDelay))
							end
						end)
					end
				end,
			})
			aM:AddSlider("CraftDelay", {
				Text = "Craft Delay (s)",
				Default = 1.0,
				Min = 0.2,
				Max = 10.0,
				Decimals = 1,
				Callback = function(aN)
					H.CraftDelay = _tn(aN) or 1.0
				end,
			})
			aM:AddDropdown("SelectedPotion", {
				Text = "Potion",
				Values = { "Health Potion", "Speed Potion", "Strength Potion", "Haste Potion" },
				Default = "Health Potion",
				Callback = function(aN)
					if type(aN) == "string" then
						H.SelectedPotion = aN
					end
				end,
			})
			aM:AddToggle("AutoCraftPotionEnabled", {
				Text = "Auto Craft Potion",
				Default = _F,
				Callback = function(aN)
					H.AutoCraftPotionEnabled = aN
					if aN then
						_tks(function()
							while H.AutoCraftPotionEnabled and not D.Unloaded do
								af(H.SelectedPotion)
								_tkw(1.0)
							end
						end)
					end
				end,
			})
		end
		do
			local aM = aF:AddGroupbox("Campfire, Sand & Rebirth", "flame")
			aM:AddDropdown("FuelType", {
				Text = "Fuel Type",
				Values = { "Log", "Wood", "Leaves", "Coal" },
				Default = "Log",
				Callback = function(aN)
					if type(aN) == "string" then
						H.FuelType = aN
					end
				end,
			})
			aM:AddToggle("AutoFuelEnabled", {
				Text = "Auto Fuel Campfire",
				Default = _F,
				Callback = function(aN)
					H.AutoFuelEnabled = aN
					if aN then
						_tks(function()
							while H.AutoFuelEnabled and not D.Unloaded do
								U("AutoFuel", function()
									aj(18, "campfire")
									aj(18, "fuel")
								end)
								_tkw(1.0)
							end
						end)
					end
				end,
			})
			aM:AddToggle("AutoSandEnabled", {
				Text = "Auto Sand",
				Default = _F,
				Callback = function(aN)
					H.AutoSandEnabled = aN
					if aN then
						_tks(function()
							while H.AutoSandEnabled and not D.Unloaded do
								U("AutoSand", function()
									local aO = Y()
									if not aO then
										return
									end
									for _, aP in _ip(workspace:GetChildren()) do
										if aP.Name:lower():find("sand") then
											local aQ = aP:IsA("BasePart") and aP
												or (
													aP:IsA("Model")
													and (aP.PrimaryPart or aP:FindFirstChildWhichIsA("BasePart", _T))
												)
											if aQ and (aQ.Position - aO.Position).Magnitude <= H.ResourceRange then
												ak(aQ.Position)
												break
											end
										end
									end
								end)
								_tkw(0.25)
							end
						end)
					end
				end,
			})
			aM:AddSlider("RebirthLevel", {
				Text = "Rebirth Level",
				Default = 100,
				Min = 10,
				Max = 200,
				Decimals = 0,
				Callback = function(aN)
					H.RebirthLevel = _tn(aN) or 100
				end,
			})
			aM:AddToggle("AutoRebirthEnabled", {
				Text = "Auto Rebirth",
				Default = _F,
				Callback = function(aN)
					H.AutoRebirthEnabled = aN
					if aN then
						_tks(function()
							while H.AutoRebirthEnabled and not D.Unloaded do
								U("AutoRebirth", function()
									local ls = C and C:FindFirstChild("leaderstats")
									local aO = ls and (ls:FindFirstChild("Level") or ls:FindFirstChild("Lvl"))
									if aO and _tn(aO.Value) and _tn(aO.Value) >= H.RebirthLevel then
										ae("Rebirth")
									end
								end)
								_tkw(2.0)
							end
						end)
					end
				end,
			})
		end
		do
			local aM = aG:AddGroupbox("Building / Placement", "box")
			aM:AddDropdown("SelectedPlacementType", {
				Text = "Structure",
				Values = { "Plant Box", "Wood Wall", "Stone Wall", "Chest", "Campfire", "Big Ol' Hut" },
				Default = "Plant Box",
				Callback = function(aN)
					if type(aN) == "string" then
						H.SelectedPlacementType = aN
					end
				end,
			})
			aM:AddSlider("PlacementAmountX", {
				Text = "Row Count",
				Default = 3,
				Min = 1,
				Max = 8,
				Decimals = 0,
				Callback = function(aN)
					H.PlacementAmountX = _tn(aN) or 3
				end,
			})
			aM:AddSlider("PlacementSpacingX", {
				Text = "Pinch Spacing (left/right)",
				Default = 5.1,
				Min = 2,
				Max = 15,
				Decimals = 1,
				Callback = function(aN)
					H.PlacementSpacingX = _tn(aN) or 5.1
				end,
			})
			aM:AddSlider("PlacementSpacingZ", {
				Text = "Pinch Distance (fwd/back)",
				Default = 5.1,
				Min = 2,
				Max = 15,
				Decimals = 1,
				Callback = function(aN)
					H.PlacementSpacingZ = _tn(aN) or 5.1
				end,
			})
			aM:AddButton({
				Text = "Place Structure Grid",
				Description = "Places a row of the selected structure in front of you",
				Callback = function()
					local aN = Y()
					if not aN then
						return
					end
					for i = 1, H.PlacementAmountX do
						local aO = (i - ((H.PlacementAmountX + 1) * 0.5)) * H.PlacementSpacingX
						local aP = aN.CFrame * _cf(aO, -2, -H.PlacementSpacingZ)
						ai(H.SelectedPlacementType, aP)
						_tkw(0.08)
					end
				end,
			})
			aM:AddButton({
				Text = "Place Quick Hut",
				Description = "Places Big Ol' Hut at your position",
				Callback = function()
					local aN = Y()
					if aN then
						ai("Big Ol' Hut", aN.CFrame * _cf(0, -2, 0))
					end
				end,
			})
		end
		do
			local aM = aG:AddGroupbox("Chests, Coins & Crates", "gift")
			aM:AddToggle("AutoChestEnabled", {
				Text = "Auto Chest",
				Default = _F,
				Callback = function(aN)
					H.AutoChestEnabled = aN
					if aN then
						_tks(function()
							while H.AutoChestEnabled and not D.Unloaded do
								U("AutoChest", function()
									aj(25, "chest")
								end)
								_tkw(0.5)
							end
						end)
					end
				end,
			})
			aM:AddToggle("MultiCoinPresserEnabled", {
				Text = "Auto Coin Press",
				Default = _F,
				Callback = function(aN)
					H.MultiCoinPresserEnabled = aN
					if aN then
						_tks(function()
							while H.MultiCoinPresserEnabled and not D.Unloaded do
								U("CoinPress", function()
									aj(25, "coin")
								end)
								_tkw(0.5)
							end
						end)
					end
				end,
			})
			aM:AddButton({
				Text = "Open Skin Crate",
				Callback = function()
					local aN = j:FindFirstChild("OpenSkinCrate", _T) or j:FindFirstChild("PurchaseChest", _T)
					if aN and aN:IsA("RemoteEvent") then
						U("OpenSkinCrate", aN.FireServer, aN)
					elseif aN and aN:IsA("RemoteFunction") then
						U("OpenSkinCrate", aN.InvokeServer, aN)
					else
						ae("OpenSkinCrate")
					end
				end,
			})
			aM:AddToggle("AutoSkipCrate", {
				Text = "Auto Skip Crate",
				Default = _F,
				Callback = function(aN)
					H.AutoSkipCrate = aN
					V("AutoSkipCrate")
					if aN then
						I.AutoSkipCrate = l.Heartbeat:Connect(function()
							if not H.AutoSkipCrate then
								return
							end
							local pg = C and C:FindFirstChildOfClass("PlayerGui")
							if pg then
								for _, aO in _ip(pg:GetDescendants()) do
									if aO:IsA("TextButton") and aO.Visible and aO.Text:lower():find("skip") then
										B:SendMouseButtonEvent(
											aO.AbsolutePosition.X + aO.AbsoluteSize.X * 0.5,
											aO.AbsolutePosition.Y + aO.AbsoluteSize.Y * 0.5,
											0,
											_T,
											game,
											0
										)
										B:SendMouseButtonEvent(
											aO.AbsolutePosition.X + aO.AbsoluteSize.X * 0.5,
											aO.AbsolutePosition.Y + aO.AbsoluteSize.Y * 0.5,
											0,
											_F,
											game,
											0
										)
									end
								end
							end
						end)
					end
				end,
			})
		end
		do
			local aM = aI:AddGroupbox("Player & World ESP", "eye")
			aM:AddToggle("PlayerESPEnabled", {
				Text = "Player ESP",
				Default = _F,
				Callback = function(aN)
					H.PlayerESPEnabled = aN
					au()
				end,
			})
			aM:AddColorPicker("PlayerESPColor", {
				Text = "Player ESP Color",
				Default = H.PlayerESPColor,
				Callback = function(aN)
					if _tf(aN) == "Color3" then
						H.PlayerESPColor = aN
					end
				end,
			})
			aM:AddToggle("ShowLocalESP", {
				Text = "Show Local Player",
				Default = _F,
				Callback = function(aN)
					H.ShowLocalESP = aN
				end,
			})
			aM:AddToggle("ESP_ShowNames", {
				Text = "Show Names",
				Default = _T,
				Callback = function(aN)
					H.ESP_ShowNames = aN
				end,
			})
			aM:AddToggle("ESP_ShowPlayersHealth", {
				Text = "Show Health",
				Default = _T,
				Callback = function(aN)
					H.ESP_ShowPlayersHealth = aN
				end,
			})
			aM:AddToggle("ESP_ShowDistance", {
				Text = "Show Distance",
				Default = _T,
				Callback = function(aN)
					H.ESP_ShowDistance = aN
				end,
			})
			aM:AddToggle("OreESPEnabled", {
				Text = "Ore / Gold / Crystal ESP",
				Default = _F,
				Callback = function(aN)
					H.OreESPEnabled = aN
					au()
				end,
			})
			aM:AddToggle("GodBossESPEnabled", {
				Text = "God / Boss ESP",
				Default = _F,
				Callback = function(aN)
					H.GodBossESPEnabled = aN
					au()
				end,
			})
			aM:AddToggle("TribeTotemESPEnabled", {
				Text = "Tribe Totem ESP",
				Default = _F,
				Callback = function(aN)
					H.TribeTotemESPEnabled = aN
					au()
				end,
			})
			aM:AddToggle("ItemESPEnabled", {
				Text = "Item ESP",
				Default = _F,
				Callback = function(aN)
					H.ItemESPEnabled = aN
					au()
				end,
			})
			aM:AddInput("ItemESPQuery", {
				Text = "Item Filter",
				Placeholder = "e.g. Gold, Bloodfruit",
				Default = "",
				Callback = function(aN)
					H.ItemESPQuery = _ts(aN or "")
				end,
			})
		end
		do
			local aM = aJ:AddGroupbox("World & Camera", "sun")
			aM:AddToggle("YBNoShadows", {
				Text = "No Shadows",
				Default = _F,
				Callback = function(aN)
					H.YBNoShadows = aN
					if aN then
						if T.GlobalShadows == nil then
							T.GlobalShadows = q.GlobalShadows
						end
						q.GlobalShadows = _F
					elseif T.GlobalShadows ~= nil then
						q.GlobalShadows = T.GlobalShadows
						T.GlobalShadows = nil
					end
				end,
			})
			aM:AddToggle("YBHideMap", {
				Text = "Hide Map Details",
				Default = _F,
				Callback = function(aN)
					H.YBHideMap = aN
					if aN then
						for _, aO in _ip(workspace:GetDescendants()) do
							if
								aO:IsA("BasePart")
								and not e:GetPlayerFromCharacter(aO.Parent)
								and aO.Name ~= "Terrain"
							then
								if P[aO] == nil then
									P[aO] = aO.LocalTransparencyModifier
								end
								aO.LocalTransparencyModifier = 1
							end
						end
					else
						ao()
					end
				end,
			})
			aM:AddToggle("PotatoMode", {
				Text = "Potato Mode (FPS Boost)",
				Default = _F,
				Callback = function(aN)
					H.PotatoMode = aN
					if aN then
						for _, aO in _ip(workspace:GetDescendants()) do
							if aO:IsA("BasePart") then
								if Q[aO] == nil then
									Q[aO] = aO.Material
								end
								aO.Material = Enum.Material.SmoothPlastic
							elseif aO:IsA("ParticleEmitter") or aO:IsA("Trail") or aO:IsA("Smoke") then
								if Q[aO] == nil then
									Q[aO] = aO.Enabled
								end
								aO.Enabled = _F
							end
						end
					else
						ap()
					end
				end,
			})
			local aN = aM:AddToggle("FreeCam", {
				Text = "Free Cam",
				Default = _F,
				Callback = function(aO)
					H.FreeCam = aO
					V("FreeCam")
					local aP = workspace.CurrentCamera
					local aQ = X()
					if aO and aP then
						T.CameraType = aP.CameraType
						T.CameraSubject = aP.CameraSubject
						T.FreeCamCFrame = aP.CFrame
						if aQ then
							aQ.WalkSpeed = 0
						end
						aP.CameraType = Enum.CameraType.Scriptable
						I.FreeCam = l.RenderStepped:Connect(function(dt)
							if not H.FreeCam then
								return
							end
							local c = workspace.CurrentCamera
							if not c then
								return
							end
							local cf = T.FreeCamCFrame or c.CFrame
							local aR = _V3.zero
							if o:IsKeyDown(Enum.KeyCode.W) then
								aR += cf.LookVector
							end
							if o:IsKeyDown(Enum.KeyCode.S) then
								aR -= cf.LookVector
							end
							if o:IsKeyDown(Enum.KeyCode.D) then
								aR += cf.RightVector
							end
							if o:IsKeyDown(Enum.KeyCode.A) then
								aR -= cf.RightVector
							end
							if o:IsKeyDown(Enum.KeyCode.Space) then
								aR += _vn(0, 1, 0)
							end
							if o:IsKeyDown(Enum.KeyCode.LeftControl) then
								aR -= _vn(0, 1, 0)
							end
							if aR.Magnitude > 0 then
								cf = cf + aR.Unit * H.FreeCamSpeed * dt
							end
							T.FreeCamCFrame = cf
							c.CFrame = cf
						end)
					else
						if aP then
							aP.CameraType = T.CameraType or Enum.CameraType.Custom
							if T.CameraSubject then
								aP.CameraSubject = T.CameraSubject
							elseif aQ then
								aP.CameraSubject = aQ
							end
						end
						if aQ and not H.WalkSpeedEnabled then
							aQ.WalkSpeed = T.WalkSpeed or 16
						end
						T.FreeCamCFrame = nil
					end
				end,
			})
			D:BindKeybind(aN, { Mode = "Toggle" })
			aM:AddSlider("FreeCamSpeed", {
				Text = "Free Cam Speed",
				Default = 60,
				Min = 10,
				Max = 200,
				Decimals = 0,
				Callback = function(aO)
					H.FreeCamSpeed = _tn(aO) or 60
				end,
			})
		end
		do
			local aM = aL:AddGroupbox("Movement", "footprints")
			aM:AddToggle("WalkSpeedEnabled", {
				Text = "Custom WalkSpeed",
				Default = _F,
				Callback = function(aN)
					H.WalkSpeedEnabled = aN
					V("WalkSpeed")
					local aO = X()
					if aN then
						if aO and T.WalkSpeed == nil then
							T.WalkSpeed = aO.WalkSpeed
						end
						I.WalkSpeed = l.Heartbeat:Connect(function()
							local h = X()
							if h and H.WalkSpeedEnabled then
								h.WalkSpeed = H.WalkSpeed
							end
						end)
					else
						if aO then
							aO.WalkSpeed = T.WalkSpeed or 16
						end
						T.WalkSpeed = nil
					end
				end,
			})
			aM:AddSlider("WalkSpeed", {
				Text = "WalkSpeed",
				Default = 22,
				Min = 16,
				Max = 80,
				Decimals = 0,
				Callback = function(aN)
					H.WalkSpeed = _tn(aN) or 22
				end,
			})
			aM:AddToggle("MaxSlopeEnabled", {
				Text = "Steep Climb",
				Description = "Allows walking up steep slopes",
				Default = _F,
				Callback = function(aN)
					H.MaxSlopeEnabled = aN
					V("MaxSlope")
					local aO = X()
					if aN then
						if aO and T.MaxSlopeAngle == nil then
							T.MaxSlopeAngle = aO.MaxSlopeAngle
						end
						I.MaxSlope = l.Heartbeat:Connect(function()
							local h = X()
							if h and H.MaxSlopeEnabled then
								h.MaxSlopeAngle = 89
							end
						end)
					else
						if aO then
							aO.MaxSlopeAngle = T.MaxSlopeAngle or 89
						end
						T.MaxSlopeAngle = nil
					end
				end,
			})
			aM:AddToggle("HipHeightEnabled", {
				Text = "Custom HipHeight",
				Default = _F,
				Callback = function(aN)
					H.HipHeightEnabled = aN
					V("HipHeight")
					local aO = X()
					if aN then
						if aO and T.HipHeight == nil then
							T.HipHeight = aO.HipHeight
						end
						I.HipHeight = l.Heartbeat:Connect(function()
							local h = X()
							if h and H.HipHeightEnabled then
								h.HipHeight = H.HipHeight
							end
						end)
					else
						if aO and T.HipHeight ~= nil then
							aO.HipHeight = T.HipHeight
						end
						T.HipHeight = nil
					end
				end,
			})
			aM:AddSlider("HipHeight", {
				Text = "HipHeight",
				Default = 2,
				Min = 0,
				Max = 25,
				Decimals = 1,
				Callback = function(aN)
					H.HipHeight = _tn(aN) or 2
				end,
			})
			aM:AddToggle("BigHead", {
				Text = "Big Head",
				Default = _F,
				Callback = function(aN)
					H.BigHead = aN
					local aO = W()
					local aP = aO and aO:FindFirstChild("Head")
					if aP and aP:IsA("BasePart") then
						if aN then
							if T.HeadSize == nil then
								T.HeadSize = aP.Size
							end
							aP.Size = _vn(4, 4, 4)
						elseif T.HeadSize then
							aP.Size = T.HeadSize
							T.HeadSize = nil
						end
					end
				end,
			})
			local aN = aM:AddToggle("Noclip", {
				Text = "Noclip",
				Description = "Phase through walls and objects",
				Default = _F,
				Callback = function(aO)
					H.Noclip = aO
					V("Noclip")
					if aO then
						I.Noclip = l.Stepped:Connect(function()
							local aP = W()
							if not aP or not H.Noclip then
								return
							end
							for _, aQ in _ip(aP:GetDescendants()) do
								if aQ:IsA("BasePart") then
									if N[aQ] == nil then
										N[aQ] = aQ.CanCollide
									end
									aQ.CanCollide = _F
								end
							end
						end)
					else
						am()
					end
				end,
			})
			D:BindKeybind(aN, { Mode = "Toggle" })
			local aO = aM:AddToggle("Fly", {
				Text = "Fly",
				Default = _F,
				Callback = function(aP)
					H.Fly = aP
					V("Fly")
					an()
					if aP then
						local aQ = Y()
						local aR = X()
						if not aQ or not aR then
							return
						end
						aR.PlatformStand = _T
						local bv = _iw("BodyVelocity")
						bv.MaxForce = _vn(1e6, 1e6, 1e6)
						bv.Velocity = _V3.zero
						bv.Parent = aQ
						local bg = _iw("BodyGyro")
						bg.MaxTorque = _vn(1e6, 1e6, 1e6)
						bg.P = 90000
						bg.CFrame = aQ.CFrame
						bg.Parent = aQ
						T.FlyBV = bv
						T.FlyBG = bg
						I.Fly = l.RenderStepped:Connect(function()
							if not H.Fly then
								return
							end
							local r = Y()
							local aS = workspace.CurrentCamera
							if not r or not aS or not bv.Parent or not bg.Parent then
								an()
								return
							end
							local aT = _V3.zero
							if o:IsKeyDown(Enum.KeyCode.W) then
								aT += aS.CFrame.LookVector
							end
							if o:IsKeyDown(Enum.KeyCode.S) then
								aT -= aS.CFrame.LookVector
							end
							if o:IsKeyDown(Enum.KeyCode.D) then
								aT += aS.CFrame.RightVector
							end
							if o:IsKeyDown(Enum.KeyCode.A) then
								aT -= aS.CFrame.RightVector
							end
							if o:IsKeyDown(Enum.KeyCode.Space) then
								aT += _vn(0, 1, 0)
							end
							if o:IsKeyDown(Enum.KeyCode.LeftControl) then
								aT -= _vn(0, 1, 0)
							end
							if aT.Magnitude > 0 then
								aT = aT.Unit
							end
							bv.Velocity = aT * H.FlySpeed
							bg.CFrame = aS.CFrame
						end)
					end
				end,
			})
			D:BindKeybind(aO, { Mode = "Toggle" })
			aM:AddSlider("FlySpeed", {
				Text = "Fly Speed",
				Default = 65,
				Min = 16,
				Max = 250,
				Decimals = 0,
				Callback = function(aP)
					H.FlySpeed = _tn(aP) or 65
				end,
			})
		end
		do
			local aM = aL:AddGroupbox("Protections & Server", "server")
			aM:AddToggle("StaffDetectionsEnabled", {
				Text = "Staff Detection Alert",
				Default = _F,
				Callback = function(aN)
					H.StaffDetectionsEnabled = aN
					if aN then
						for _, aO in _ip(e:GetPlayers()) do
							if av(aO) then
								D:Notify({ Title = "Staff Detected", Description = aO.Name .. " is in this server", Time = 5 })
								if H.LeaveOnStaff and C then
									C:Kick("Staff detected: " .. aO.Name)
								end
							end
						end
					end
				end,
			})
			aM:AddToggle("LeaveOnStaff", {
				Text = "Leave On Staff Join",
				Default = _F,
				Callback = function(aN)
					H.LeaveOnStaff = aN
				end,
			})
			aM:AddToggle("YBNearbyAlert", {
				Text = "Nearby Player Alert",
				Default = _F,
				Callback = function(aN)
					H.YBNearbyAlert = aN
					V("YBNearbyAlert")
					table.clear(R)
					if aN then
						I.YBNearbyAlert = l.Heartbeat:Connect(function()
							local aO = Y()
							if not aO or not H.YBNearbyAlert then
								return
							end
							local aP = os.clock()
							for _, aQ in _ip(e:GetPlayers()) do
								if aQ ~= C then
									local aR = aQ.Character and aQ.Character:FindFirstChild("HumanoidRootPart")
									if aR then
										local d = (aR.Position - aO.Position).Magnitude
										if d <= 75 and (aP - (R[aQ] or 0)) > 12 then
											R[aQ] = aP
											D:Notify({
												Title = "Nearby Player",
												Description = _sf("%s is %dm away", aQ.Name, _mf(d)),
												Time = 3,
											})
										end
									end
								end
							end
						end)
					end
				end,
			})
			aM:AddToggle("AutoRespawnEnabled", {
				Text = "Auto Respawn",
				Default = _F,
				Callback = function(aN)
					H.AutoRespawnEnabled = aN
					V("AutoRespawn")
					if aN then
						I.AutoRespawn = l.Heartbeat:Connect(function()
							if not H.AutoRespawnEnabled then
								return
							end
							local aO = X()
							if aO and aO.Health <= 0 then
								ae("SpawnCharacter")
							end
						end)
					end
				end,
			})
			aM:AddButton({
				Text = "Kill Self",
				Callback = function()
					local aN = X()
					if aN then
						aN.Health = 0
					end
				end,
			})
			aM:AddDropdown("ServerHopMode", {
				Text = "Target Realm",
				Values = { "OverWorld Servers", "Void Servers" },
				Default = "OverWorld Servers",
				Callback = function(aN)
					if type(aN) == "string" then
						H.ServerHopMode = aN
					end
				end,
			})
			aM:AddButton({
				Text = "Server Hop",
				Callback = function()
					aw(H.ServerHopMode)
				end,
			})
			aM:AddButton({
				Text = "Rejoin Server",
				Callback = function()
					U("Rejoin", function()
						u:TeleportToPlaceInstance(game.PlaceId, game.JobId, C)
					end)
				end,
			})
		end
		I.PlayerAddedStaff = e.PlayerAdded:Connect(function(aM)
			if H.StaffDetectionsEnabled and av(aM) then
				D:Notify({ Title = "Staff Joined", Description = aM.Name .. " joined the server", Time = 5 })
				if H.LeaveOnStaff and C then
					C:Kick("Staff joined: " .. aM.Name)
				end
			end
		end)
		I.PlayerRemovingESP = e.PlayerRemoving:Connect(function(aM)
			aq(L, aM)
		end)
		D:OnUnload(function()
			for k, v in _pr(H) do
				if type(v) == "boolean" then
					H[k] = _F
				end
			end
			for aM in _pr(I) do
				V(aM)
			end
			an()
			al()
			am()
			ao()
			ap()
			ar()
			local aM = X()
			if aM then
				aM.WalkSpeed = T.WalkSpeed or 16
				if T.MaxSlopeAngle ~= nil then
					aM.MaxSlopeAngle = T.MaxSlopeAngle
				end
				if T.HipHeight ~= nil then
					aM.HipHeight = T.HipHeight
				end
			end
			local aN = W()
			local aO = aN and aN:FindFirstChild("Head")
			if aO and aO:IsA("BasePart") and T.HeadSize then
				aO.Size = T.HeadSize
			end
			if T.GlobalShadows ~= nil then
				q.GlobalShadows = T.GlobalShadows
			end
			local aP = workspace.CurrentCamera
			if aP then
				if T.CameraType then
					aP.CameraType = T.CameraType
				end
				if T.CameraSubject then
					aP.CameraSubject = T.CameraSubject
				end
			end
		end)
		local S =
			{ Unloaded = _F, Connections = I, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = H }
		local function aM(aN, aO)
			if type(H) == "table" and H[aN] ~= nil then
				return H[aN]
			end
			local aP = D and D.Flags or {}
			if aP[aN] ~= nil then
				return aP[aN]
			end
			local aQ = D and D.Options and D.Options[aN]
			if type(aQ) == "table" and aQ.Value ~= nil then
				return aQ.Value
			end
			return aO
		end
		local aN = {
			CLEAN_SLUG = E,
			Library = D,
			Window = aA,
			Tabs = ay,
			S = S,
			safeCall = U,
			getFlag = aM,
			Players = e,
			ReplicatedStorage = j,
			RunService = l,
			UserInputService = o,
			Lighting = q,
			TeleportService = u,
			HttpService = y,
			VirtualUser = A,
			VirtualInputManager = B,
			LocalPlayer = C,
			OVERWORLD_PLACE_ID = F,
			VOID_PLACE_ID = G,
			State = H,
			Connections = I,
			WarnedTags = J,
			PACKET_IDS = K,
			PlayerESPObjects = L,
			WorldESPObjects = M,
			NoclipCache = N,
			HitboxCache = O,
			MapHideCache = P,
			PotatoCache = Q,
			NearbyNotified = R,
			SavedOriginals = T,
			clearConnection = V,
			getCharacter = W,
			getHumanoid = X,
			getRoot = Y,
			getModulesFolder = Z,
			safeRequireModule = aa,
			getByteNetRemote = ab,
			getPacketId = ac,
			getItemIdByName = ad,
			sendSinglePacket = ae,
			sendCraftPacket = af,
			sendUseBagItem = ag,
			write18ByteCFrame = ah,
			sendPlaceStructure = ai,
			activateNearbyInteractables = aj,
			swingAtTarget = ak,
			restoreHitboxes = al,
			restoreNoclip = am,
			clearFlyInstances = an,
			restoreHiddenMap = ao,
			restorePotatoMode = ap,
			destroyESPEntry = aq,
			clearAllESP = ar,
			upsertWorldESP = as,
			updateAllESP = at,
			ensureESPLoop = au,
			isPlayerStaff = av,
			performServerHop = aw,
			CombatCategory = aB,
			PvPTab = aC,
			FarmingCategory = aD,
			NodesTab = aE,
			AutoTab = aF,
			BuildTab = aG,
			VisualsCategory = aH,
			ESPTab = aI,
			WorldTab = aJ,
			MiscCategory = aK,
			UtilityTab = aL,
		}
		do
			local aO = (function()
				return function(aP)
					assert(type(aP) == "table", "[BoogaBooga:01] ctx table required")
					local S = aP.S or {}
					local aQ = aP.Library
					local aR = aP.Window
					local aS = aP.Tabs or {}
					local aT = aP.State or {}
					local aU = aP.Connections or S.Connections or {}
					local aV = aP.SavedOriginals or {}
					local aW = aP.HitboxCache or {}
					local aX = aP.PACKET_IDS or {}
					local aY = aP.CLEAN_SLUG or "Booga_Booga_Christmas"
					local aZ = aP.safeCall
						or function(a2, fn, ...)
							if type(a2) == "function" then
								return _pc(a2, fn, ...)
							end
							return _pc(fn, ...)
						end
					local a2 = aP.getFlag
						or function(a3, a4)
							if type(aT) == "table" and aT[a3] ~= nil then
								return aT[a3]
							end
							local a5 = aQ and aQ.Flags or {}
							if a5[a3] ~= nil then
								return a5[a3]
							end
							local a6 = aQ and aQ.Options and aQ.Options[a3]
							if type(a6) == "table" and a6.Value ~= nil then
								return a6.Value
							end
							local a7 = aQ and aQ.Toggles and aQ.Toggles[a3]
							if type(a7) == "table" and a7.Value ~= nil then
								return a7.Value
							end
							return a4
						end
					local a3 = aP.Players or game:GetService("Players")
					local a4 = aP.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local a5 = aP.RunService or game:GetService("RunService")
					local a6 = aP.UserInputService or game:GetService("UserInputService")
					local a7 = aP.VirtualInputManager or game:GetService("VirtualInputManager")
					local a8 = aP.HttpService or game:GetService("HttpService")
					local a9 = game:GetService("TweenService")
					local a_ = game:GetService("Stats")
					local ba = game:GetService("Workspace")
					local bc = aP.LocalPlayer or a3.LocalPlayer
					local bd = aS.PvPTab or aP.PvPTab
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					local be = aP.RemotesExt or {}
					local bf = aP.HooksExt or {}
					local bh = aP.PvPExt or {}
					aP.RemotesExt = be
					aP.HooksExt = bf
					aP.PvPExt = bh
					local bi = {}
					local function bj(bk, bl)
						if bk then
							_tin(bi, bk)
							if bl and type(aU) == "table" then
								local bm = aU[bl]
								if bm and bm ~= bk and type(bm) ~= "table" then
									_pc(function()
										bm:Disconnect()
									end)
								end
								aU[bl] = bk
							end
						end
						return bk
					end
					local function bk(bl)
						if type(aP.clearConnection) == "function" then
							aP.clearConnection(bl)
							return
						end
						local c = aU[bl]
						if c then
							_pc(function()
								c:Disconnect()
							end)
							aU[bl] = nil
						end
					end
					local function bl(bm, fn)
						_tin(S.StepHooks, { name = bm, fn = fn })
					end
					local function bm(bn, fn)
						_tin(S.RenderHooks, { name = bn, fn = fn })
					end
					local function bn(fn)
						_tin(S.UnloadHooks, fn)
					end
					local function bo(bq)
						if not aQ then
							return _F
						end
						if aQ.Options and aQ.Options[bq] ~= nil then
							return _F
						end
						if aQ.Toggles and aQ.Toggles[bq] ~= nil then
							return _F
						end
						return _T
					end
					local function bq(br, bs, bt)
						if aQ and type(aQ.Notify) == "function" then
							_pc(function()
								aQ:Notify({ Title = _ts(br), Description = _ts(bs), Time = bt or 3 })
							end)
						end
					end
					local function br()
						local ok, gs = _pc(function()
							return game:GetService("GuiService")
						end)
						if ok and gs then
							return gs
						end
						return nil
					end
					local function bs()
						local ok, cs = _pc(function()
							return game:GetService("CaptureService")
						end)
						if ok and cs then
							return cs
						end
						return nil
					end
					local function bt()
						local ok, cg = _pc(function()
							return game:GetService("CoreGui")
						end)
						if ok and cg then
							return cg
						end
						return nil
					end
					local bu = {}
					local bw = {}
					local by = {}
					do
						local function bz(bA)
							local bB = _rg(_G, bA)
							if bB ~= nil then
								return bB
							end
							local bC = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(bC) == "function" then
								local ok, bD = _pc(bC)
								if ok and type(bD) == "table" then
									local gv = _rg(bD, bA)
									if gv ~= nil then
										return gv
									end
								end
							end
							return nil
						end
						local bA = {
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
							"firesignal",
							"fireproximityprompt",
							"fireclickdetector",
							"firetouchinterest",
							"get" .. "u" .. "pvalues",
							"set" .. "u" .. "pvalue",
							"getconstants",
							"setconstant",
							"getrenv",
							"getgenv",
							"cloneref",
							"decompile",
							"setthreadidentity",
							"setidentity",
							"set_thread_identity",
							"sethiddenfile",
							"sethidden",
							"sethiddenproperty",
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
							"gethui",
						}
						for _, bB in _ip(bA) do
							bu[bB] = bz(bB)
						end
						if not bu.request and type(bu.http_request) == "function" then
							bu.request = bu.http_request
						end
						if not bu.request then
							local bB = bz("syn")
							if type(bB) == "table" and type(_rg(bB, "request")) == "function" then
								bu.request = _rg(bB, "request")
							end
						end
						if not bu.request then
							local bB = bz("http")
							if type(bB) == "table" and type(_rg(bB, "request")) == "function" then
								bu.request = _rg(bB, "request")
							end
						end
						if not bu.hookfunction and type(bu.replaceclosure) == "function" then
							bu.hookfunction = bu.replaceclosure
						end
						if not bu.setclipboard and type(bu.toclipboard) == "function" then
							bu.setclipboard = bu.toclipboard
						end
						if not bu.setthreadidentity then
							bu.setthreadidentity = bu.setidentity or bu.set_thread_identity
						end
						function bu.SafeIsFolder(bB)
							if type(bu.isfolder) ~= "function" then
								return _F
							end
							local ok, bC = _pc(bu.isfolder, bB)
							return ok and bC == _T
						end
						function bu.SafeMakeFolder(bB)
							if type(bu.makefolder) ~= "function" then
								return _F
							end
							if bu.SafeIsFolder(bB) then
								return _T
							end
							local ok = _pc(bu.makefolder, bB)
							return ok
						end
						function bu.SafeIsFile(bB)
							if type(bu.isfile) ~= "function" then
								return _F
							end
							local ok, bC = _pc(bu.isfile, bB)
							return ok and bC == _T
						end
						function bu.SafeReadFile(bB)
							if type(bu.readfile) ~= "function" or not bu.SafeIsFile(bB) then
								return nil
							end
							local ok, bC = _pc(bu.readfile, bB)
							if ok and type(bC) == "string" then
								return bC
							end
							return nil
						end
						function bu.SafeWriteFile(bB, bC)
							if type(bu.writefile) ~= "function" then
								return _F
							end
							local ok = _pc(bu.writefile, bB, _ts(bC))
							return ok
						end
						function bu.SafeFireProximityPrompt(bB)
							if _tf(bB) ~= "Instance" then
								return _F
							end
							local bC = bB:IsA("ProximityPrompt") and bB
								or bB:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not bC then
								return _F
							end
							if type(bu.fireproximityprompt) == "function" then
								local ok = _pc(bu.fireproximityprompt, bC)
								return ok
							end
							return _F
						end
						function bu.SafeFireSignal(bB)
							if not bB then
								return _F
							end
							if type(bu.firesignal) == "function" then
								local ok = _pc(bu.firesignal, bB)
								return ok
							end
							if type(bu.getconnections) == "function" then
								local ok, bC = _pc(bu.getconnections, bB)
								if ok and type(bC) == "table" then
									for _, bD in _ip(bC) do
										if bD and type(bD.Fire) == "function" then
											_pc(bD.Fire, bD)
										elseif bD and type(bD.Function) == "function" then
											_pc(bD.Function)
										end
									end
									return _T
								end
							end
							return _F
						end
						function bu.EnsureBoogaFolders()
							bu.SafeMakeFolder("ASTER")
							bu.SafeMakeFolder("ASTER/Booga")
							bu.SafeMakeFolder("ASTER/sys")
							bu.SafeMakeFolder("ASTER/sys/c7")
							bu.SafeMakeFolder("KatalystHub")
							bu.SafeMakeFolder("KatalystHub/BoogaBooga")
						end
						function bu.ReadJSON(bB)
							local bC = bu.SafeReadFile(bB)
							if not bC or bC == "" then
								return nil
							end
							local ok, bD = _pc(a8.JSONDecode, a8, bC)
							if ok and type(bD) == "table" then
								return bD
							end
							return nil
						end
						function bu.WriteJSON(bB, bC)
							if type(bC) ~= "table" then
								return _F
							end
							bu.EnsureBoogaFolders()
							local ok, bD = _pc(a8.JSONEncode, a8, bC)
							if ok and type(bD) == "string" then
								return bu.SafeWriteFile(bB, bD)
							end
							return _F
						end
						function bu.XORDecode(bB, bC)
							if type(bB) ~= "table" then
								return ""
							end
							local bD = table.create(#bB)
							local bE = _tn(bC) or 29
							for i = 1, #bB do
								local b = _tn(bB[i]) or 0
								bD[i] = string.char(bit32.bxor(b, (i * bE + 7) % 256))
							end
							return _tcc(bD)
						end
						bu.EnsureBoogaFolders()
					end
					do
						local bz = {}
						local bA = {}
						function bw:Give(bB, bC)
							if bC ~= nil then
								if bA[bC] ~= nil then
									self:Drop(bC)
								end
								bA[bC] = bB
							else
								_tin(bz, bB)
							end
							return bB
						end
						function bw:Has(bB)
							return bA[bB] ~= nil
						end
						local function bB(bC)
							if bC == nil then
								return
							end
							local t = _tf(bC)
							if t == "RBXScriptConnection" then
								_pc(function()
									bC:Disconnect()
								end)
							elseif t == "Instance" then
								_pc(function()
									bC:Destroy()
								end)
							elseif type(bC) == "function" then
								_pc(bC)
							elseif type(bC) == "table" then
								if type(bC.Disconnect) == "function" then
									_pc(bC.Disconnect, bC)
								elseif type(bC.Destroy) == "function" then
									_pc(bC.Destroy, bC)
								elseif type(bC.DoCleaning) == "function" then
									_pc(bC.DoCleaning, bC)
								end
							end
						end
						function bw:Drop(bC)
							local bD = bA[bC]
							if bD ~= nil then
								bA[bC] = nil
								bB(bD)
							end
						end
						function bw:DoCleaning()
							for k, bC in _pr(bA) do
								bA[k] = nil
								bB(bC)
							end
							for i = #bz, 1, -1 do
								local bC = bz[i]
								bz[i] = nil
								bB(bC)
							end
						end
						bw.Destroy = bw.DoCleaning
					end
					do
						by.jobs = {}
						by.active = _T
						function by.every(bz, bA, fn, bB)
							if type(fn) ~= "function" then
								return
							end
							by.jobs[bz] =
								{ every = _tn(bA) or 0, due = os.clock() + (_tn(bB) or 0), fn = fn, busy = _F, warned = _F }
						end
						function by.stop(bz)
							by.jobs[bz] = nil
						end
						function by.has(bz)
							return by.jobs[bz] ~= nil
						end
						function by.step(dt)
							if not by.active or S.Unloaded then
								return
							end
							local bz = os.clock()
							for bA, bB in _pr(by.jobs) do
								if bB and bB.due <= bz and not bB.busy then
									bB.due = bz + bB.every
									bB.busy = _T
									local ok, bC = _pc(bB.fn, dt)
									bB.busy = _F
									if not ok and not bB.warned then
										bB.warned = _T
										warn("[KatalystHub:" .. aY .. "] Scheduler[" .. _ts(bA) .. "]: " .. _ts(bC))
									end
								end
							end
						end
						function by.shutdown()
							by.active = _F
							table.clear(by.jobs)
						end
						bl("Module01_Scheduler", by.step)
						bn(by.shutdown)
					end
					local bz = {}
					do
						function bz.GetCharacter(bA)
							local bB = bA or bc
							if not bB then
								return nil
							end
							local bC = ba:FindFirstChild("Players")
							if bC then
								local bD = bC:FindFirstChild(bB.Name)
								if bD then
									return bD
								end
							end
							return bB.Character
						end
						function bz.GetLocalCharacter()
							return bz.GetCharacter(bc)
						end
						function bz.GetHumanoid(bA)
							local c = bA or bz.GetLocalCharacter()
							if not c then
								return nil
							end
							return c:FindFirstChildOfClass("Humanoid") or c:FindFirstChild("Humanoid")
						end
						function bz.GetRoot(bA)
							local c = bA or bz.GetLocalCharacter()
							if not c then
								return nil
							end
							local bB = c:FindFirstChild("HumanoidRootPart")
							if bB and bB:IsA("BasePart") then
								return bB
							end
							local bC = c:FindFirstChild("Hitbox")
							if bC and bC:IsA("BasePart") then
								return bC
							end
							if c:IsA("Model") and c.PrimaryPart then
								return c.PrimaryPart
							end
							return c:FindFirstChildWhichIsA("BasePart")
						end
						function bz.IsAlive(bA)
							local bB = bz.GetHumanoid(bA)
							return bB ~= nil and bB.Health > 0
						end
						function bz.GetModel(bA)
							if _tf(bA) ~= "Instance" then
								return nil
							end
							if bA:IsA("Model") then
								return bA
							end
							return bA:FindFirstAncestorOfClass("Model")
						end
						function bz.GetEntityPart(bA)
							if _tf(bA) ~= "Instance" then
								return nil
							end
							if bA:IsA("BasePart") then
								return bA
							end
							if bA:IsA("Model") then
								return bA.PrimaryPart
									or bA:FindFirstChild("HumanoidRootPart")
									or bA:FindFirstChild("Hitbox")
									or bA:FindFirstChildWhichIsA("BasePart", _T)
							end
							return nil
						end
						function bz.GetEntityPosition(bA)
							if _tf(bA) ~= "Instance" then
								return nil
							end
							if bA:IsA("Model") then
								local ok, bB = _pc(bA.GetPivot, bA)
								if ok and _tf(bB) == "CFrame" then
									return bB.Position
								end
							end
							local bB = bz.GetEntityPart(bA)
							if bB then
								return bB.Position
							end
							return nil
						end
						function bz.GetEntityId(bA)
							if _tf(bA) ~= "Instance" then
								return nil
							end
							local bB = { "EntityID", "ID", "NetworkID", "NetworkId", "entityId" }
							for _, bC in _ip(bB) do
								local bD = bA:GetAttribute(bC)
								if type(bD) == "number" and bD > 0 then
									return _mf(bD)
								end
							end
							for _, v in _pr(bA:GetAttributes()) do
								if type(v) == "number" and v > 1000 then
									return _mf(v)
								end
							end
							local bC = bA:FindFirstChildWhichIsA("IntValue", _T)
							if bC and bC.Value > 1000 then
								return _mf(bC.Value)
							end
							local bD = bA:FindFirstChildWhichIsA("NumberValue", _T)
							if bD and bD.Value > 1000 then
								return _mf(bD.Value)
							end
							return nil
						end
						function bz.ClosestPointOnPart(bA, bB)
							if _tf(bA) ~= "Instance" or _tf(bB) ~= "Vector3" then
								return nil
							end
							if bA:IsA("BasePart") then
								local bC = bA.CFrame:PointToObjectSpace(bB)
								local bD = bA.Size * 0.5
								local bE = _vn(_mc(bC.X, -bD.X, bD.X), _mc(bC.Y, -bD.Y, bD.Y), _mc(bC.Z, -bD.Z, bD.Z))
								return bA.CFrame:PointToWorldSpace(bE)
							end
							return bA.Position
						end
						function bz.HorizontalDistance(a, b)
							return (_vn(a.X, 0, a.Z) - _vn(b.X, 0, b.Z)).Magnitude
						end
						function bz.GetToolHandle(bA)
							if _tf(bA) ~= "Instance" or not bA.Parent then
								return nil
							end
							if bA:IsA("Tool") then
								local h = bA:FindFirstChild("Handle")
								if h and h:IsA("BasePart") then
									return h
								end
							end
							local bB = bA:FindFirstChild("Handle", _T)
							if bB and bB:IsA("BasePart") then
								return bB
							end
							return nil
						end
						function bz.GetEquippedTool(bA)
							local c = bA or bz.GetLocalCharacter()
							if not c then
								return nil
							end
							local bB = c:FindFirstChildOfClass("Tool")
							if bB then
								return bB
							end
							local bC = c:FindFirstChild("Tools")
							if bC then
								for _, bD in _ip(bC:GetChildren()) do
									if bD:IsA("Tool") or bD:IsA("Model") then
										return bD
									end
								end
							end
							return nil
						end
						function bz.GetServerPing()
							local ok, bA = _pc(function()
								if a_ and a_.Network and a_.Network.ServerStatsItem then
									local bB = a_.Network.ServerStatsItem["Data Ping"]
									if bB and type(bB.GetValue) == "function" then
										return bB:GetValue()
									end
								end
								return 0
							end)
							if ok and type(bA) == "number" then
								return _mc(bA / 1000, 0, 0.45)
							end
							return 0.06
						end
						function bz.GetClientFPS()
							local ft = a_ and a_:FindFirstChild("FrameTime")
							if ft and type(ft.GetValue) == "function" then
								local ok, bA = _pc(ft.GetValue, ft)
								if ok and type(bA) == "number" and bA > 0.0005 then
									return 1 / bA
								end
							end
							return 60
						end
					end
					do
						local bA = "ASTER/Booga/packet_ids.json"
						local bB = "ASTER/sys/c7/f2a91b.dat"
						local bC = "ASTER/Booga/discovered_items.json"
						local bD = {
							ClientSwing = _T,
							SwingTool = _T,
							UseBagItem = _T,
							Pickup = _T,
							CraftItem = _T,
							CraftPotion = _T,
							PlaceStructure = _T,
							InteractStructure = _T,
							Rebirth = _T,
							SpawnCharacter = _T,
							OpenSkinCrate = _T,
							PurchaseChest = _T,
							PurchaseFromShop = _T,
							PurchaseMojoItem = _T,
							EquipTool = _T,
							UnequipTools = _T,
							RequestBedSpawn = _T,
							DropBagItem = _T,
							VoodooSpell = _T,
							ApplySaddle = _T,
						}
						local bE = {}
						local bF = {}
						local bG = {}
						local bH = {}
						local bI = {}
						local bJ = nil
						local bK = nil
						local bL = nil
						local bM = _F
						local bN = {}
						local bO = {}
						local bP = { used = {}, perMinute = 180, readyAt = 0 }
						local function bQ()
							if type(aP.getModulesFolder) == "function" then
								local ok, bR = _pc(aP.getModulesFolder)
								if ok and bR then
									return bR
								end
							end
							return a4:FindFirstChild("Modules") or a4:WaitForChild("Modules", 5)
						end
						function be.SafeRequire(bR)
							if _tf(bR) == "Instance" and bR:IsA("ModuleScript") then
								if bI[bR] ~= nil then
									return bI[bR] ~= _F and bI[bR] or nil
								end
								local ok, bS = _pc(require, bR)
								if ok and bS ~= nil then
									bI[bR] = bS
									return bS
								end
								bI[bR] = _F
								return nil
							end
							if type(bR) == "string" then
								if bI[bR] ~= nil then
									return bI[bR] ~= _F and bI[bR] or nil
								end
								local bS = bQ()
								local bT = bS and bS:FindFirstChild(bR)
								if bT and bT:IsA("ModuleScript") then
									local ok, bU = _pc(require, bT)
									if ok and bU ~= nil then
										bI[bR] = bU
										return bU
									end
								end
								bI[bR] = _F
							end
							return nil
						end
						function be.GetCoreModules()
							return {
								Packets = be.SafeRequire("Packets"),
								ColorData = be.SafeRequire("ColorData"),
								GameUtil = be.SafeRequire("GameUtil"),
								ItemData = be.SafeRequire("ItemData"),
								ItemIDS = be.SafeRequire("ItemIDS"),
							}
						end
						function be.GetProjectileClass()
							local bR = a4:FindFirstChild("Game")
							local bS = bR and bR:FindFirstChild("classes")
							local bT = bS and bS:FindFirstChild("projectile")
							if bT and bT:IsA("ModuleScript") then
								return be.SafeRequire(bT)
							end
							return nil
						end
						function be.GetByteNetRemote()
							if bJ and bJ.Parent then
								return bJ
							end
							local bR = a4:FindFirstChild("ByteNetReliable")
							if bR and bR:IsA("RemoteEvent") then
								bJ = bR
								return bR
							end
							local bS = a4:FindFirstChild("ByteNetReliable", _T)
							if bS and bS:IsA("RemoteEvent") then
								bJ = bS
								return bS
							end
							if type(aP.getByteNetRemote) == "function" then
								local ok, bT = _pc(aP.getByteNetRemote)
								if ok and _tf(bT) == "Instance" and bT:IsA("RemoteEvent") then
									bJ = bT
									return bT
								end
							end
							return nil
						end
						function be.GetProjectileRemote()
							if bL and bL.Parent then
								return bL
							end
							local bR = a4:FindFirstChild("Events")
							local bS = (bR and bR:FindFirstChild("CreateProjectile"))
								or a4:FindFirstChild("CreateProjectile", _T)
							if bS and (bS:IsA("RemoteEvent") or bS:IsA("UnreliableRemoteEvent")) then
								bL = bS
								return bS
							end
							return nil
						end
						function be.GetTribeRemote()
							if bK ~= nil then
								if bK == _F or not bK.Parent then
									if bK == _F then
										return nil
									end
								else
									return bK
								end
							end
							local bR = a4:FindFirstChild("Events")
							local bS = bR and bR:FindFirstChild("RequestTribeData")
							if bS and bS:IsA("RemoteFunction") then
								bK = bS
								return bS
							end
							bK = _F
							return nil
						end
						local function bR(bS)
							if type(bS) == "number" and bS == bS and bS > 0 then
								return _mf(bS)
							end
							if type(bS) ~= "table" then
								return nil
							end
							for _, bT in _ip({ "id", "Id", "_id", "packetId", "packetID", "ID" }) do
								local bU = _rg(bS, bT)
								if type(bU) == "number" and bU == bU and bU > 0 then
									return _mf(bU)
								end
							end
							return nil
						end
						be.ExtractPacketIdFromEntry = bR
						function be.LoadPacketIdCache()
							local bS = bu.ReadJSON(bB)
							if not bS then
								bS = bu.ReadJSON(bA)
							end
							if type(bS) == "table" then
								for k, v in _pr(bS) do
									if type(k) == "string" and type(v) == "number" and v > 0 then
										aX[k] = _mf(v)
									end
								end
								return bS
							end
							return nil
						end
						function be.SavePacketIdCache()
							local bS = {}
							for k, v in _pr(aX) do
								if type(v) == "number" and v > 0 then
									bS[_ts(k)] = _mf(v)
								end
							end
							bu.WriteJSON(bA, bS)
							bu.WriteJSON(bB, bS)
							return _T
						end
						function be.SyncPacketIDs()
							local bS = be.SafeRequire("Packets")
							local bT = _F
							if type(bS) == "table" then
								for bU, bV in _pr(bS) do
									if type(bU) == "string" then
										local bW = bR(bV)
										if bW then
											aX[bU] = bW
											bT = _T
										end
									end
								end
							end
							if bT then
								be.SavePacketIdCache()
							end
							return bT
						end
						function be.GetPacketId(bS)
							if type(bS) ~= "string" or bS == "" then
								return nil
							end
							if type(aX[bS]) == "number" and aX[bS] > 0 then
								return aX[bS]
							end
							local bT = be.SafeRequire("Packets")
							if type(bT) == "table" then
								local bU = bR(bT[bS])
								if bU then
									aX[bS] = bU
									return bU
								end
							end
							if type(aP.getPacketId) == "function" then
								local ok, bU = _pc(aP.getPacketId, bS)
								if ok and type(bU) == "number" and bU > 0 then
									aX[bS] = bU
									return bU
								end
							end
							return nil
						end
						function be.ResolvePacketId(...)
							local n = _sl("#", ...)
							for i = 1, n do
								local bS = _sl(i, ...)
								local bT = be.GetPacketId(bS)
								if bT then
									return bT, bS
								end
							end
							return nil, nil
						end
						function be.StartPacketIdAutoSync()
							if bM then
								return
							end
							bM = _T
							be.LoadPacketIdCache()
							be.SyncPacketIDs()
							by.every("PacketIdAutoSync", 15, function()
								be.SyncPacketIDs()
							end, 5)
						end
						function be.GetSaddleApplyPacketId()
							return be.ResolvePacketId("ApplySaddle", "SaddleAnimal", "MountSaddle", "UseBagItem")
						end
						function be.GetFishingPacketIDs()
							return {
								Cast = be.ResolvePacketId("CastRod", "StartFishing", "FishingCast", "UseBagItem"),
								Reel = be.ResolvePacketId("ReelRod", "CatchFish", "FinishFishing", "ClientSwing"),
							}
						end
						function be.ScanCraftMenuForItemID(bS)
							if type(bS) ~= "string" or bS == "" then
								return nil
							end
							local bT = bS:lower()
							local pg = bc and bc:FindFirstChildOfClass("PlayerGui")
							if not pg then
								return nil
							end
							local bU = pg:FindFirstChild("MainGui")
							if not bU then
								return nil
							end
							for _, bV in _ip(bU:GetDescendants()) do
								if bV.Name:lower() == bT then
									local bW = bV:GetAttribute("ItemID")
										or bV:GetAttribute("ID")
										or bV:GetAttribute("Id")
									if type(bW) == "number" and bW > 0 then
										return _mf(bW)
									end
								end
							end
							return nil
						end
						function be.AutoDiscoverItemID(bS)
							if type(bS) ~= "string" or bS == "" then
								return nil
							end
							local bT = bE[bS]
							if type(bT) == "number" and bT > 0 then
								return bT
							end
							if type(bT) == "string" then
								local bU = _tn(bT)
								if bU and bU > 0 then
									return bU
								end
							end
							local bU = be.SafeRequire("ItemIDS")
							local bV = bS:lower()
							if type(bU) == "table" then
								if type(bU[bS]) == "number" and bU[bS] > 0 then
									bE[bS] = bU[bS]
									bF[bU[bS]] = bS
									return bU[bS]
								end
								for k, v in _pr(bU) do
									if type(k) == "string" and k:lower() == bV and type(v) == "number" and v > 0 then
										bE[bS] = v
										bE[k] = v
										bF[v] = k
										return v
									end
								end
							end
							local bW = be.SafeRequire("ItemData")
							if type(bW) == "table" then
								local bX = bW[bS]
								if type(bX) == "table" then
									local bY = _tn(bX.id or bX.Id or bX.ID or bX.itemId)
									if bY and bY > 0 then
										bE[bS] = bY
										bF[bY] = bS
										return bY
									end
								end
								for k, bY in _pr(bW) do
									if type(bY) == "table" then
										local bZ = bY.name or bY.Name or (type(k) == "string" and k or "")
										if type(bZ) == "string" and bZ:lower() == bV then
											local b0 = _tn(bY.id or bY.Id or bY.ID or bY.itemId or k)
											if b0 and b0 > 0 then
												bE[bS] = b0
												bF[b0] = bZ
												return b0
											end
										end
									end
								end
							end
							local bX = be.ScanCraftMenuForItemID(bS)
							if bX then
								bE[bS] = bX
								bF[bX] = bS
								return bX
							end
							if type(aP.getItemIdByName) == "function" then
								local ok, bY = _pc(aP.getItemIdByName, bS)
								if ok and type(bY) == "number" and bY > 0 then
									bE[bS] = bY
									bF[bY] = bS
									return bY
								end
							end
							return nil
						end
						function be.LoadDiscoveredItems()
							local bS = bu.ReadJSON(bC)
							if type(bS) == "table" then
								for k, v in _pr(bS) do
									local bT = _tn(v)
									if type(k) == "string" and bT and bT > 0 then
										bE[k] = bT
										bF[bT] = k
									end
								end
							end
						end
						function be.SaveDiscoveredItem(bS, bT)
							if type(bS) ~= "string" or bS == "" then
								return
							end
							local bU = _tn(bT)
							if not bU or bU <= 0 then
								return
							end
							local bV = bu.ReadJSON(bC) or {}
							bV[bS] = bU
							bu.WriteJSON(bC, bV)
						end
						function be.ResolveCraftItemID(bS)
							if type(bS) ~= "string" or bS == "" then
								return nil
							end
							local bT = bE[bS]
							if type(bT) == "number" and bT > 0 then
								return bT
							end
							if type(bT) == "string" then
								local bU = _tn(bT)
								if bU and bU > 0 then
									return bU
								end
							end
							local bU = be.AutoDiscoverItemID(bS)
							if type(bU) == "number" and bU > 0 then
								return bU
							end
							return nil
						end
						function be.ResolveHealFruitItemId(bS)
							if type(bS) ~= "string" or bS == "" then
								return nil
							end
							local bT = bG[bS]
							if bT == _F then
								return nil
							end
							if type(bT) == "number" and bT > 0 then
								return bT
							end
							local bU = be.AutoDiscoverItemID(bS)
							if type(bU) == "number" and bU > 0 then
								bG[bS] = bU
								bH[bS] = bU
								return bU
							end
							bG[bS] = _F
							return nil
						end
						function be.InvalidateHealFruitCache()
							table.clear(bG)
						end
						function be.GetToolSlot(bS)
							if type(bS) ~= "string" or bS == "" then
								return nil
							end
							local bT = be.SafeRequire("GameUtil")
							local bU = type(bT) == "table" and type(bT.Data) == "table" and bT.Data.toolbar
							if type(bU) == "table" then
								for bV = 1, 6 do
									local bW = bU[bV]
									if type(bW) == "table" and bW.name == bS then
										return bV
									end
								end
							end
							return nil
						end
						function be.GetGuiObjectQuantity(bS)
							if _tf(bS) ~= "Instance" or not bS:IsA("GuiObject") then
								return 0
							end
							local bT = bS:GetAttribute("Count")
								or bS:GetAttribute("Amount")
								or bS:GetAttribute("Quantity")
							if bT == nil then
								local bU = bS:FindFirstChild("QuantityImage")
								local bV = bU and bU:FindFirstChild("QuantityText")
								if bV and (bV:IsA("TextLabel") or bV:IsA("TextBox")) then
									local bW = _ts(bV.Text or ""):match("%d+")
									return _tn(bW) or 1
								end
								return 1
							end
							return _tn(bT) or 0
						end
						function be.GetInventoryListContainer()
							if not bc then
								return nil
							end
							local pg = bc:FindFirstChildOfClass("PlayerGui")
							local bS = pg and pg:FindFirstChild("MainGui")
							local bT = bS and bS:FindFirstChild("RightPanel")
							local bU = bT and bT:FindFirstChild("Inventory")
							return bU and bU:FindFirstChild("List") or nil
						end
						function be.GetInventorySlotAndCount(bS)
							if type(bS) ~= "string" or bS == "" then
								return nil, 0
							end
							local bT = be.GetInventoryListContainer()
							if bT then
								local bU = bT:FindFirstChild(bS)
								if bU then
									local bV = (bU:IsA("GuiObject") and bU.LayoutOrder) or 1
									return bV, be.GetGuiObjectQuantity(bU)
								end
							end
							local bU = be.SafeRequire("GameUtil")
							local bV = type(bU) == "table" and type(bU.Data) == "table" and bU.Data.inventory
							if type(bV) == "table" then
								for bW, bX in _pr(bV) do
									if type(bX) == "table" and bX.name == bS then
										return _tn(bW) or 1, _tn(bX.quantity or bX.count or 1) or 1
									end
								end
							end
							return nil, 0
						end
						function be.IsToolEquipped(bS)
							if type(bS) ~= "string" or bS == "" then
								return _F
							end
							local bT = bz.GetLocalCharacter()
							if bT then
								local bU = bT:FindFirstChild("Tools")
								if bU and bU:FindFirstChild(bS) then
									return _T
								end
								if bT:FindFirstChild(bS) then
									return _T
								end
							end
							if bc and bc.Character then
								if bc.Character:FindFirstChild(bS) then
									return _T
								end
								local bU = bc.Character:FindFirstChild("Tools")
								if bU and bU:FindFirstChild(bS) then
									return _T
								end
							end
							return _F
						end
						function be.CanSendPacketNow()
							local bS = os.clock()
							if bS < bP.readyAt then
								return _F
							end
							for i = #bP.used, 1, -1 do
								if bS - bP.used[i] >= 62 then
									_trm(bP.used, i)
								end
							end
							return #bP.used < bP.perMinute
						end
						local function bS()
							_tin(bP.used, os.clock())
						end
						function be.FireSinglePacket(bT)
							local bU = be.SafeRequire("Packets")
							if type(bU) == "table" and type(bU[bT]) == "table" and type(bU[bT].send) == "function" then
								bS()
								local ok = aZ("Packet:" .. bT, bU[bT].send)
								return ok
							end
							local bV = be.GetByteNetRemote()
							local bW = be.GetPacketId(bT)
							if bV and bW then
								local bX = buffer.create(2)
								buffer.writeu8(bX, 0, 0)
								buffer.writeu8(bX, 1, bW)
								bS()
								local ok = aZ("ByteNet:" .. bT, bV.FireServer, bV, bX)
								return ok
							end
							return _F
						end
						function be.SendClientSwing()
							local bT = be.GetPacketId("ClientSwing")
							local bU = be.GetByteNetRemote()
							if bU and bT then
								local bV = buffer.create(2)
								buffer.writeu8(bV, 0, 0)
								buffer.writeu8(bV, 1, bT)
								bS()
								bU:FireServer(bV)
								return _T
							end
							return be.FireSinglePacket("ClientSwing")
						end
						function be.FireByteNetSwingTool(bT, bU, bV)
							if type(bT) ~= "table" or #bT == 0 then
								return _F
							end
							local bW = be.GetPacketId("SwingTool")
							local bX = be.GetByteNetRemote()
							if not (bX and bW) then
								return be.SendClientSwing()
							end
							local bY = _mc(_tn(type(bV) == "table" and bV.maxPerPacket) or 1, 1, 9)
							local bZ = _mn(#bT, bY)
							local b0 = buffer.create(3 + bZ * 4)
							buffer.writeu8(b0, 0, 0)
							buffer.writeu8(b0, 1, bW)
							buffer.writeu8(b0, 2, bZ)
							for i = 1, bZ do
								buffer.writeu32(b0, 3 + (i - 1) * 4, _mf(_tn(bT[i]) or 0))
							end
							bS()
							aZ("ByteNet:SwingTool", bX.FireServer, bX, b0)
							return _T
						end
						function be.FireByteNetSwingToolPackedMultiHit(bT, bU, bV)
							if type(bT) ~= "table" or #bT == 0 then
								return _F
							end
							local bW = _mc(_tn(type(bV) == "table" and bV.maxTargets) or 4, 1, 9)
							local bX = be.SafeRequire("Packets")
							if
								type(bX) == "table"
								and type(bX.SwingTool) == "table"
								and type(bX.SwingTool.send) == "function"
							then
								local bY = {}
								for i = 1, _mn(#bT, bW) do
									_tin(bY, _mf(_tn(bT[i]) or 0))
								end
								bS()
								local ok = aZ("Packets:SwingToolMulti", bX.SwingTool.send, bY)
								if ok then
									return _T
								end
							end
							return be.FireByteNetSwingTool(bT, bU, { maxPerPacket = bW })
						end
						function be.FireByteNetPickup(bT)
							local bU = be.GetByteNetRemote()
							local bV = be.GetPacketId("Pickup")
							local bW = _mf(_tn(bT) or 0)
							if bU and bV and bW > 0 then
								local bX = buffer.create(6)
								buffer.writeu8(bX, 0, 0)
								buffer.writeu8(bX, 1, bV)
								buffer.writeu32(bX, 2, bW)
								bS()
								aZ("ByteNet:Pickup", bU.FireServer, bU, bX)
								return _T
							end
							return _F
						end
						function be.FireUseBagItem(bT, bU)
							local bV = be.AutoDiscoverItemID(bT)
							if not bV then
								return _F
							end
							local bW = be.GetPacketId("UseBagItem")
							local bX = be.GetByteNetRemote()
							local bY = _tn(bU)
							if not bY then
								local bZ = be.GetInventorySlotAndCount(bT)
								bY = bZ or 1
							end
							if bX and bW then
								local bZ = buffer.create(8)
								buffer.writeu8(bZ, 0, 0)
								buffer.writeu8(bZ, 1, bW)
								buffer.writeu32(bZ, 2, _mx(1, _mf(bY)))
								buffer.writeu16(bZ, 6, _mf(bV))
								bS()
								aZ("ByteNet:UseBagItem", bX.FireServer, bX, bZ)
								return _T
							end
							local bZ = be.SafeRequire("Packets")
							if
								type(bZ) == "table"
								and type(bZ.UseBagItem) == "table"
								and type(bZ.UseBagItem.send) == "function"
							then
								bS()
								aZ("Packets:UseBagItem", bZ.UseBagItem.send, bV)
								return _T
							end
							return _F
						end
						function be.EquipItemPacket(bT)
							if type(bT) ~= "string" or bT == "" then
								return _F
							end
							if be.IsToolEquipped(bT) then
								return _T
							end
							local bU = be.GetToolSlot(bT)
							local bV = be.GetPacketId("EquipTool")
							local bW = be.GetByteNetRemote()
							if bW and bV and bU then
								local bX = buffer.create(3)
								buffer.writeu8(bX, 0, 0)
								buffer.writeu8(bX, 1, bV)
								buffer.writeu8(bX, 2, bU)
								bS()
								aZ("ByteNet:EquipTool", bW.FireServer, bW, bX)
							end
							local bX = be.AutoDiscoverItemID(bT)
							if bX and not be.IsToolEquipped(bT) then
								be.FireUseBagItem(bT, bU or 1)
							end
							local bp = bc and bc:FindFirstChildOfClass("Backpack")
							local bY = bz.GetLocalCharacter()
							local bZ = bz.GetHumanoid(bY)
							if bp and bZ then
								local b0 = bp:FindFirstChild(bT)
								if b0 and b0:IsA("Tool") then
									_pc(bZ.EquipTool, bZ, b0)
									return _T
								end
							end
							return be.IsToolEquipped(bT)
						end
						function be.SendRequestBedSpawn()
							local bT = be.GetByteNetRemote()
							local bU = be.GetPacketId("RequestBedSpawn")
							if not (bT and bU) then
								return _F
							end
							local bV = buffer.create(4)
							buffer.writeu8(bV, 0, 0)
							buffer.writeu8(bV, 1, bU)
							buffer.writeu16(bV, 2, 1)
							bT:FireServer(bV)
							_tkw(0.2)
							local bW = buffer.create(2)
							buffer.writeu8(bW, 0, 0)
							buffer.writeu8(bW, 1, bU)
							bT:FireServer(bW)
							return _T
						end
						function be.SendCraftItem(bT)
							local bU = be.ResolveCraftItemID(bT)
							if not bU then
								return _F
							end
							local bV = be.GetPacketId("CraftItem")
							local bW = be.GetByteNetRemote()
							if bW and bV then
								local bX = buffer.create(4)
								buffer.writeu8(bX, 0, 0)
								buffer.writeu8(bX, 1, bV)
								buffer.writeu16(bX, 2, bU)
								bS()
								bW:FireServer(bX)
								return _T
							end
							return _F
						end
						function be.SendCraftPotion(bT)
							local bU = be.ResolveCraftItemID(bT)
							if not bU then
								return _F
							end
							local bV = be.GetPacketId("CraftPotion") or be.GetPacketId("CraftItem")
							local bW = be.GetByteNetRemote()
							if bW and bV then
								local bX = buffer.create(4)
								buffer.writeu8(bX, 0, 0)
								buffer.writeu8(bX, 1, bV)
								buffer.writeu16(bX, 2, bU)
								bS()
								bW:FireServer(bX)
								return _T
							end
							return _F
						end
						function be.SendSaddleApply(bT)
							local bU = be.GetByteNetRemote()
							local bV = be.GetSaddleApplyPacketId()
							local bW = _mf(_tn(bT) or 0)
							if bU and bV and bW > 0 then
								local bX = buffer.create(7)
								buffer.writeu8(bX, 0, 0)
								buffer.writeu8(bX, 1, bV)
								buffer.writeu8(bX, 2, 1)
								buffer.writeu32(bX, 3, bW)
								bU:FireServer(bX)
								return _T
							end
							return _F
						end
						function be.SendVoodooPacket(bT)
							local bU = be.ResolvePacketId("VoodooSpell", "CastVoodoo", "UseVoodoo")
							local bV = be.GetByteNetRemote()
							if bV and bU and _tf(bT) == "Vector3" then
								local bW = buffer.create(14)
								buffer.writeu8(bW, 0, 0)
								buffer.writeu8(bW, 1, bU)
								buffer.writef32(bW, 2, bT.X)
								buffer.writef32(bW, 6, bT.Y)
								buffer.writef32(bW, 10, bT.Z)
								bV:FireServer(bW)
								return _T
							end
							local bW = a4:FindFirstChild("VoodooSpell", _T)
							if bW and bW:IsA("RemoteEvent") then
								bW:FireServer(bT)
								return _T
							end
							return _F
						end
						function be.FetchTribeData()
							local bT = be.GetTribeRemote()
							if not bT or _tf(bT.InvokeServer) ~= "function" then
								return bN
							end
							local ok, bU = _pc(bT.InvokeServer, bT)
							if ok and type(bU) == "table" then
								bN = bU
								table.clear(bO)
								local bV = bU.members or bU.Members or bU.players or bU
								if type(bV) == "table" then
									for k, v in _pr(bV) do
										if type(v) == "string" then
											bO[v:lower()] = _T
										elseif type(v) == "table" and type(v.Name or v.name) == "string" then
											bO[(v.Name or v.name):lower()] = _T
										elseif type(k) == "string" and v == _T then
											bO[k:lower()] = _T
										end
									end
								end
							end
							return bN
						end
						function be.IsTribeAlly(bT)
							if _tf(bT) ~= "Instance" or not bT:IsA("Player") then
								return _F
							end
							if bT == bc then
								return _T
							end
							if bO[bT.Name:lower()] then
								return _T
							end
							if bc then
								local bU = bc:GetAttribute("Tribe") or bc:GetAttribute("Clan")
								local bV = bT:GetAttribute("Tribe") or bT:GetAttribute("Clan")
								if type(bU) == "string" and bU ~= "" and bU == bV then
									return _T
								end
							end
							return _F
						end
						be.PacketDataStatic = bD
						be.CraftNameToID = bE
						be.CraftItemIDs = bF
						be.LoadDiscoveredItems()
						be.StartPacketIdAutoSync()
						by.every("TribeDataSync", 12, function()
							be.FetchTribeData()
						end, 2)
					end
					local bA = {
						TargetChar = nil,
						TargetPart = nil,
						VelocityHistory = {},
						EventShotPassthroughDisabled = _F,
						SavedProjectileProps = {},
						EngineReady = _F,
					}
					do
						local bB = _F
						local bC = nil
						local bD = {}
						local bE = _sm({}, { __mode = "k" })
						local bF = {}
						local bG = {}
						local bH = _F
						local bI = _F
						local bJ = _F
						local function bK()
							table.clear(bG)
							for bL, bM in _pr(aX) do
								if type(bM) == "number" then
									bG[bM] = bL
								end
							end
						end
						function bf.IsSilentAimActive()
							return aT.SilentAimbot == _T or aT.AutoShoot == _T or aT.AutoShootCritter == _T
						end
						function bf.GetNetSpyLog()
							return bF
						end
						function bf.ClearNetSpyLog()
							table.clear(bF)
						end
						function bf.DisableEventShotBlocking()
							bA.EventShotPassthroughDisabled = _T
						end
						function bf.RestoreEventShotPassthrough()
							bA.EventShotPassthroughDisabled = _F
							for bL, bM in _pr(bA.SavedProjectileProps) do
								if _tf(bL) == "Instance" and bL.Parent and bL:IsA("BasePart") then
									_pc(function()
										bL.CanQuery = bM.CanQuery
									end)
								end
							end
							table.clear(bA.SavedProjectileProps)
						end
						function bf.ScheduleEventShotPassthroughOnHit(bL)
							if _tf(bL) ~= "Instance" or not bL:IsA("BasePart") then
								return
							end
							if not bA.EventShotPassthroughDisabled then
								return
							end
							if not bA.SavedProjectileProps[bL] then
								bA.SavedProjectileProps[bL] = { CanQuery = bL.CanQuery }
							end
							_pc(function()
								bL.CanQuery = _F
							end)
						end
						function bf.StripTouchTransmitters(bL)
							if _tf(bL) ~= "Instance" or bE[bL] then
								return
							end
							bE[bL] = _T
							if type(bu.getconnections) == "function" then
								local ok, bM = _pc(bu.getconnections, bL.Touched)
								if ok and type(bM) == "table" then
									for _, bN in _ip(bM) do
										if bN and type(bN.Disable) == "function" then
											_pc(bN.Disable, bN)
										elseif bN and type(bN.Disconnect) == "function" then
											_pc(bN.Disconnect, bN)
										end
									end
								end
							end
							for _, bM in _ip(bL:GetChildren()) do
								if bM:IsA("TouchTransmitter") then
									_pc(bM.Destroy, bM)
								end
							end
						end
						function bf.ComputeLeadAimDirection(bL, bM, bN, bO)
							if _tf(bL) ~= "Vector3" or _tf(bM) ~= "Instance" then
								return nil
							end
							local bP = bM.Position
							local bQ = _V3.zero
							local bR = bA.VelocityHistory[bN]
							if type(bR) == "table" and _tf(bR.vel) == "Vector3" then
								bQ = bR.vel
							elseif bM:IsA("BasePart") then
								bQ = bM.AssemblyLinearVelocity
							end
							local bS = _tn(aT.SilentAimLeadMult) or 1.0
							local bT = _tn(aT.SilentAimFlatCap) or 0.35
							local bU = _tn(aT.SilentAimHighArcCap) or 0.75
							local bV = 195
							if type(bO) == "table" and _tn(bO.speed) then
								bV = _mx(40, _tn(bO.speed))
							end
							local bW = (bP - bL).Magnitude
							local bX = _mc((bW / bV) * bS, 0, bU)
							local bY = 0.5 * 35 * bX * bX
							local bZ = bP + bQ * _mn(bX, bT + 0.35) + _vn(0, bY, 0)
							local b0 = bZ - bL
							if b0.Magnitude > 0.001 then
								return b0.Unit
							end
							return nil
						end
						function bf.ApplyProjectilePayloadRedirect(bL)
							if type(bL) ~= "table" then
								return _F
							end
							if type(bh.ResolveSilentAimTarget) ~= "function" then
								return _F
							end
							local ok, bM, bN = bh.ResolveSilentAimTarget()
							if not (ok and bM and bN) then
								return _F
							end
							bL.drawStrength = 1
							if _tf(bL.originCF) == "CFrame" then
								local bO = bL.originCF.Position
								local bP = bf.ComputeLeadAimDirection(bO, bN, bM, bL)
								if bP and bP.Magnitude > 0 then
									bL.originCF = _CF.lookAt(bO, bO + bP)
									return _T
								end
							end
							return _F
						end
						local function bL(bM)
							if _tf(bM) ~= "buffer" then
								return
							end
							local bN = buffer.len(bM)
							if bN < 2 then
								return
							end
							local bO = buffer.readu8(bM, 1)
							bK()
							local bP = bG[bO] or ("Packet_" .. _ts(bO))
							if #bF >= 120 then
								_trm(bF, 1)
							end
							_tin(bF, { t = os.clock(), id = bO, name = bP, len = bN })
						end
						function bf.InstallNamecallHook()
							if bB then
								return _T
							end
							if type(bu.hookmetamethod) ~= "function" or type(bu.getnamecallmethod) ~= "function" then
								return _F
							end
							local bM = be.GetByteNetRemote()
							local bN = bu.checkcaller
							local bO = bu.getnamecallmethod
							local bP = bu.newcclosure or function(f)
								return f
							end
							local bQ, bR = _pc(
								bu.hookmetamethod,
								game,
								"__namecall",
								bP(function(self, ...)
									local bS = bO()
									local bT = type(bN) == "function" and bN() or _F
									if bS == "FireServer" and _tf(self) == "Instance" then
										if self.Name == "CreateProjectile" and bf.IsSilentAimActive() then
											local bU = _sl(1, ...)
											if type(bU) == "table" then
												_pc(bf.ApplyProjectilePayloadRedirect, bU)
											end
										elseif not bT and (self == bM or self.Name == "ByteNetReliable") then
											local bU = _sl(1, ...)
											_pc(bL, bU)
										end
									end
									if bC then
										return bC(self, ...)
									end
									return nil
								end)
							)
							if bQ and type(bR) == "function" then
								bC = bR
								bB = _T
								return _T
							end
							return _F
						end
						function bf.InstallProjectileClassHook()
							if bJ then
								return _T
							end
							if type(bu.hookfunction) ~= "function" then
								return _F
							end
							local bM = be.GetProjectileClass()
							if type(bM) ~= "table" then
								return _F
							end
							local bN = bu.newcclosure or function(f)
								return f
							end
							for _, bO in _ip({ "new", "Fire", "fire", "Create", "create", "Launch" }) do
								local fn = _rg(bM, bO)
								if type(fn) == "function" then
									local bP
									local ok, bQ = _pc(
										bu.hookfunction,
										fn,
										bN(function(...)
											if bf.IsSilentAimActive() then
												local bR = table.pack(...)
												for i = 1, bR.n do
													if type(bR[i]) == "table" and _tf(bR[i].originCF) == "CFrame" then
														_pc(bf.ApplyProjectilePayloadRedirect, bR[i])
													end
												end
												return bP(table.unpack(bR, 1, bR.n))
											end
											return bP(...)
										end)
									)
									if ok and type(bQ) == "function" then
										bP = bQ
										_tin(bD, { target = fn, original = bQ })
										bJ = _T
										break
									end
								end
							end
							return bJ
						end
						function bf.InstallAntiStunConnections()
							if bI then
								return _T
							end
							bI = _T
							local function bM(bN)
								if _tf(bN) ~= "Instance" then
									return
								end
								local bO = bN:FindFirstChildOfClass("Humanoid") or bN:WaitForChild("Humanoid", 5)
								if not bO then
									return
								end
								bj(
									bO.StateChanged:Connect(function(_, bP)
										if not (aT.AntiStunEnabled or aT.AntiStompEnabled) then
											return
										end
										if
											bP == Enum.HumanoidStateType.Ragdoll
											or bP == Enum.HumanoidStateType.FallingDown
											or bP == Enum.HumanoidStateType.PlatformStanding
											or bP == Enum.HumanoidStateType.Physics
										then
											_pc(function()
												bO:SetStateEnabled(Enum.HumanoidStateType.Running, _T)
												bO:SetStateEnabled(Enum.HumanoidStateType.Jumping, _T)
												bO:SetStateEnabled(Enum.HumanoidStateType.Freefall, _T)
												bO.PlatformStand = _F
												bO.Sit = _F
												bO:ChangeState(Enum.HumanoidStateType.Running)
											end)
										end
									end),
									"AntiStun_StateChanged"
								)
								bj(
									bO:GetPropertyChangedSignal("PlatformStand"):Connect(function()
										if (aT.AntiStunEnabled or aT.AntiStompEnabled) and bO.PlatformStand then
											bO.PlatformStand = _F
										end
									end),
									"AntiStunPlatformStand"
								)
								bj(
									bO:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
										if
											aT.AntiStunEnabled
											and not aT.WalkSpeedEnabled
											and bO.WalkSpeed < 16
											and bO.Health > 0
										then
											bO.WalkSpeed = 16
										end
									end),
									"AntiStun_WalkSpeed"
								)
							end
							if bc then
								if bc.Character then
									bM(bc.Character)
								end
								bj(
									bc.CharacterAdded:Connect(function(bN)
										bM(bN)
									end),
									"AntiStun_CharAdded"
								)
								if bc.Chatted then
									bj(
										bc.Chatted:Connect(function(bN)
											if type(bN) == "string" and bN:lower() == "/reheal" then
												if type(bh.ExecuteHeal) == "function" then
													bh.ExecuteHeal(_T)
												end
											end
										end),
										"Combat_ChattedGuard"
									)
								end
							end
							local bN = br()
							if bN and bN.ErrorMessageChanged then
								bj(
									bN.ErrorMessageChanged:Connect(function()
										if aT.AntiStompEnabled then
											local bO = bz.GetLocalCharacter()
											local bP = bz.GetHumanoid(bO)
											if bP and bP.Health > 0 and bP.PlatformStand then
												bP.PlatformStand = _F
											end
										end
									end),
									"Combat_GuiServiceGuard"
								)
							end
							return _T
						end
						function bf.ScanGCForLiveTables()
							if type(bu.getgc) ~= "function" then
								return { scanned = 0, packetsFound = 0, itemsFound = 0 }
							end
							local ok, bM = _pc(bu.getgc, _T)
							if not ok or type(bM) ~= "table" then
								return { scanned = 0, packetsFound = 0, itemsFound = 0 }
							end
							local bN = 0
							local bO = 0
							local bP = 0
							for _, bQ in _ip(bM) do
								bN += 1
								if type(bQ) == "table" then
									local bR = _rg(bQ, "ClientSwing") or _rg(bQ, "SwingTool")
									if type(bR) == "table" then
										for k, v in _pr(bQ) do
											if type(k) == "string" and type(v) == "table" then
												local bS = be.ExtractPacketIdFromEntry
														and be.ExtractPacketIdFromEntry(v)
													or nil
												if bS and not aX[k] then
													aX[k] = bS
													bO += 1
												end
											end
										end
									end
									local bS = _rg(bQ, "Bloodfruit")
									if type(bS) == "number" and bS > 0 and bS < 65535 then
										for k, v in _pr(bQ) do
											if type(k) == "string" and type(v) == "number" and v > 0 and v < 65535 then
												if not be.CraftNameToID[k] then
													be.CraftNameToID[k] = _mf(v)
													be.CraftItemIDs[_mf(v)] = k
													bP += 1
												end
											end
										end
									end
								end
								if bN >= 8000 then
									break
								end
							end
							if bO > 0 then
								be.SavePacketIdCache()
							end
							return { scanned = bN, packetsFound = bO, itemsFound = bP }
						end
						function bf.EnsureCaptureHook()
							if bH then
								return _T
							end
							local cs = bs()
							if not cs then
								return _F
							end
							bH = _T
							return _T
						end
						function bf.RestoreAllHooks()
							if bB and bC and type(bu.hookmetamethod) == "function" then
								_pc(bu.hookmetamethod, game, "__namecall", bC)
								bB = _F
								bC = nil
							end
							if type(bu.restorefunction) == "function" then
								for _, bM in _ip(bD) do
									_pc(bu.restorefunction, bM.target)
								end
							elseif type(bu.hookfunction) == "function" then
								for _, bM in _ip(bD) do
									_pc(bu.hookfunction, bM.target, bM.original)
								end
							end
							table.clear(bD)
							bJ = _F
							bf.RestoreEventShotPassthrough()
						end
						bf.InstallNamecallHook()
						bf.InstallProjectileClassHook()
						bf.InstallAntiStunConnections()
						bf.EnsureCaptureHook()
						bn(bf.RestoreAllHooks)
					end
					do
						local bB = nil
						local bC = nil
						local bD = nil
						local bE = nil
						local bF = nil
						local bG = nil
						local bH = {}
						local function bI(bJ)
							table.clear(bH)
							for bK in _ts(bJ or ""):gmatch("[^,]+") do
								local bL = bK:match("^%s*(.-)%s*$"):lower()
								if bL ~= "" then
									bH[bL] = _T
								end
							end
						end
						function bh.SetWhitelist(bJ)
							bI(bJ)
						end
						function bh.IsPlayerWhitelisted(bJ)
							if _tf(bJ) ~= "Instance" or not bJ:IsA("Player") then
								return _T
							end
							if bJ == bc then
								return _T
							end
							if bH[bJ.Name:lower()] then
								return _T
							end
							if be.IsTribeAlly(bJ) then
								return _T
							end
							return _F
						end
						function bh.GetPlayerListStrings()
							local bJ = { "-- None --" }
							for _, bK in _ip(a3:GetPlayers()) do
								if bK ~= bc then
									_tin(bJ, bK.Name)
								end
							end
							table.sort(bJ, function(a, b)
								if a == "-- None --" then
									return _T
								end
								if b == "-- None --" then
									return _F
								end
								return a:lower() < b:lower()
							end)
							return bJ
						end
						function bh.GetSilentAimTargetPart(bJ)
							if _tf(bJ) ~= "Instance" then
								return nil
							end
							local bK = _ts(aT.SilentAimTargetPart or "HumanoidRootPart")
							local p = bJ:FindFirstChild(bK)
							if p and p:IsA("BasePart") then
								return p
							end
							for _, bL in _ip({ "HumanoidRootPart", "UpperTorso", "Head", "Torso", "Hitbox" }) do
								local bM = bJ:FindFirstChild(bL)
								if bM and bM:IsA("BasePart") then
									return bM
								end
							end
							return bJ:FindFirstChildWhichIsA("BasePart")
						end
						function bh.GetFOVCenter(bJ)
							if aT.MoveFOV then
								local ok, bK = _pc(a6.GetMouseLocation, a6)
								if ok and _tf(bK) == "Vector2" and (bK.X > 1 or bK.Y > 1) then
									return bK
								end
							end
							local vp = bJ and bJ.ViewportSize or _v2(1920, 1080)
							return _v2(vp.X * 0.5, vp.Y * 0.5)
						end
						function bh.SetFOVCircleVisible(bJ)
							if not bB and type(bu.Drawing) == "table" or type(bu.Drawing) == "function" then
								local ok, bK = _pc(function()
									local d = bu.Drawing.new("Circle")
									d.Thickness = 1.6
									d.NumSides = 64
									d.Filled = _F
									d.Color = _cr(255, 110, 130)
									d.Transparency = 0.85
									d.Visible = _F
									return d
								end)
								if ok and bK then
									bB = bK
								end
							end
							if bB then
								_pc(function()
									bB.Visible = bJ == _T
								end)
								return
							end
							if bJ and not bC then
								local pg = bc and bc:FindFirstChildOfClass("PlayerGui")
								local cg = bt()
								local bK = (type(bu.gethui) == "function" and _pc(bu.gethui) and _sl(2, _pc(bu.gethui)))
									or cg
									or pg
								if bK then
									local sg = _iw("ScreenGui")
									sg.Name = "KATALYST_FOV_Overlay"
									sg.IgnoreGuiInset = _T
									sg.ResetOnSpawn = _F
									sg.DisplayOrder = 950
									sg.Parent = bK
									local bL = _iw("Frame")
									bL.Name = "FOVRing"
									bL.AnchorPoint = _v2(0.5, 0.5)
									bL.BackgroundTransparency = 1
									bL.Size = _uo(180, 180)
									bL.Position = _us(0.5, 0.5)
									bL.Parent = sg
									local bM = _iw("UICorner")
									bM.CornerRadius = UDim.new(1, 0)
									bM.Parent = bL
									local bN = _iw("UIStroke")
									bN.Thickness = 1.5
									bN.Color = _cr(255, 110, 130)
									bN.Transparency = 0.15
									bN.Parent = bL
									bC = sg
									bD = bL
								end
							end
							if bC then
								bC.Enabled = bJ == _T
							end
						end
						function bh.UpdateFOVCircle(bJ)
							local bK = _mc(_tn(aT.HitboxFOVSize) or 140, 20, 800)
							local bL = bh.GetFOVCenter(bJ)
							if bB then
								_pc(function()
									bB.Position = bL
									bB.Radius = bK
								end)
							elseif bD then
								bD.Position = _uo(bL.X, bL.Y)
								bD.Size = _uo(bK * 2, bK * 2)
							end
						end
						function bh.HasGodArmorPiece(bJ)
							if _tf(bJ) ~= "Instance" then
								return _F
							end
							for _, bK in _ip(bJ:GetChildren()) do
								local nm = bK.Name:lower()
								if
									nm:find("god")
									and (nm:find("halo") or nm:find("chest") or nm:find("legs") or bK:IsA("Accessory"))
								then
									return _T
								end
							end
							return _F
						end
						function bh.ResolveBestCombatPlayer(bJ, bK)
							local bL = bz.GetRoot()
							if not bL then
								return nil, nil, math.huge
							end
							local bM = _ts(aT.SelectedTargetPlayer or "")
							if bM ~= "" and bM ~= "-- None --" then
								local bN = a3:FindFirstChild(bM)
								if bN and bN ~= bc then
									local bO = bz.GetCharacter(bN)
									local bP = bz.GetRoot(bO)
									if bO and bP and bz.IsAlive(bO) then
										local d = (bP.Position - bL.Position).Magnitude
										if not bJ or d <= bJ then
											return bN, bO, d
										end
									end
								end
							end
							local bN = _ts(aT.TargetMode or "Nearest")
							local bO = nil
							local bP = nil
							local bQ = math.huge
							for _, bR in _ip(a3:GetPlayers()) do
								if bR ~= bc and (bK or not bh.IsPlayerWhitelisted(bR)) then
									local bS = bz.GetCharacter(bR)
									local bT = bz.GetHumanoid(bS)
									local bU = bz.GetRoot(bS)
									if bS and bT and bU and bT.Health > 0 then
										local bV = (bU.Position - bL.Position).Magnitude
										if not bJ or bV <= bJ then
											local bW = bN ~= "Target GodOnly" or bh.HasGodArmorPiece(bS)
											if bW then
												local bX = bV
												if bN == "Lowest Health" then
													bX = bT.Health * 10 + bV * 0.1
												end
												if bX < bQ then
													bQ = bX
													bO = bR
													bP = bS
												end
											end
										end
									end
								end
							end
							return bO, bP, bQ
						end
						function bh.SaGetBestTarget(bJ)
							local bK = bJ or ba.CurrentCamera
							if not bK then
								return nil, nil
							end
							local bL = bh.GetFOVCenter(bK)
							local bM = _mc(_tn(aT.HitboxFOVSize) or 140, 20, 1200)
							local bN = bz.GetRoot()
							local bO = nil
							local bP = nil
							local bQ = bM
							if aT.SilentAimbot or aT.AutoShoot then
								for _, bR in _ip(a3:GetPlayers()) do
									if bR ~= bc and not bh.IsPlayerWhitelisted(bR) then
										local bS = bz.GetCharacter(bR)
										local bT = bS and bh.GetSilentAimTargetPart(bS)
										if bS and bT and bz.IsAlive(bS) then
											local bU, bV = bK:WorldToViewportPoint(bT.Position)
											if bV and bU.Z > 0 then
												local bW = (_v2(bU.X, bU.Y) - bL).Magnitude
												if bW <= bQ then
													bQ = bW
													bO = bS
													bP = bT
												end
											end
										end
									end
								end
							end
							if not bP and aT.AutoShootCritter then
								local bR = ba:FindFirstChild("Critters")
								if bR then
									for _, cr in _ip(bR:GetChildren()) do
										local bS = bz.GetEntityPart(cr)
										if bS and (not bN or (bS.Position - bN.Position).Magnitude <= 220) then
											local bT, bU = bK:WorldToViewportPoint(bS.Position)
											if bU and bT.Z > 0 then
												local bV = (_v2(bT.X, bT.Y) - bL).Magnitude
												if bV <= bQ then
													bQ = bV
													bO = cr
													bP = bS
												end
											end
										end
									end
								end
							end
							return bO, bP
						end
						function bh.ResolveSilentAimTarget()
							local bJ = ba.CurrentCamera
							if not bJ then
								return _F, nil, nil
							end
							local bK, bL = bh.SaGetBestTarget(bJ)
							if bK and bL then
								bA.TargetChar = bK
								bA.TargetPart = bL
								return _T, bK, bL
							end
							return _F, nil, nil
						end
						function bh.UpdateVelocityHistory(dt)
							local bJ = _mx(dt or 0.016, 0.005)
							for _, bK in _ip(a3:GetPlayers()) do
								if bK ~= bc then
									local bL = bz.GetCharacter(bK)
									local bM = bz.GetRoot(bL)
									if bL and bM then
										local bN = bA.VelocityHistory[bL]
										if bN and _tf(bN.pos) == "Vector3" then
											local bO = (bM.Position - bN.pos) / bJ
											bN.vel = bN.vel:Lerp(bO, 0.35)
											bN.pos = bM.Position
										else
											bA.VelocityHistory[bL] =
												{ pos = bM.Position, vel = bM.AssemblyLinearVelocity }
										end
									end
								end
							end
						end
						function bh.UpdateTargetHighlight(bJ)
							if not aT.TargetHighlightEnabled or not bJ or not bJ.Parent then
								if bE then
									_pc(bE.Destroy, bE)
									bE = nil
								end
								if bF then
									_pc(bF.Destroy, bF)
									bF = nil
									bG = nil
								end
								return
							end
							if not bE or bE.Adornee ~= bJ then
								if bE then
									_pc(bE.Destroy, bE)
								end
								local hl = _iw("Highlight")
								hl.Name = "TargetHighlightBox"
								hl.Adornee = bJ
								hl.FillColor = _cr(255, 70, 90)
								hl.OutlineColor = _cr(255, 220, 220)
								hl.FillTransparency = 0.65
								hl.OutlineTransparency = 0
								hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
								hl.Parent = bJ
								bE = hl
							end
							local bK = bJ:FindFirstChild("Head") or bz.GetRoot(bJ)
							if bK and (not bF or bF.Adornee ~= bK) then
								if bF then
									_pc(bF.Destroy, bF)
								end
								local bb = _iw("BillboardGui")
								bb.Name = "TargetLabelGui"
								bb.Adornee = bK
								bb.Size = _uo(160, 28)
								bb.StudsOffsetWorldSpace = _vn(0, 3.6, 0)
								bb.AlwaysOnTop = _T
								bb.Parent = bK
								local bL = _iw("TextLabel")
								bL.Size = _us(1, 1)
								bL.BackgroundTransparency = 1
								bL.Font = Enum.Font.GothamBold
								bL.TextSize = 13
								bL.TextColor3 = _cr(255, 95, 110)
								bL.TextStrokeTransparency = 0.2
								bL.Text = "TARGET: " .. bJ.Name
								bL.Parent = bb
								bF = bb
								bG = bL
							elseif bG then
								bG.Text = "TARGET: " .. bJ.Name
							end
						end
						bj(
							a3.PlayerRemoving:Connect(function(bJ)
								local bK = bz.GetCharacter(bJ)
								if bK then
									bA.VelocityHistory[bK] = nil
								end
								if bJ.Character == bA.TargetChar or bK == bA.TargetChar then
									bA.TargetChar = nil
									bA.TargetPart = nil
								end
							end),
							"SilentAimPlayerRemoving"
						)
						bm("Module01_SilentAimFOV", function(dt)
							bh.UpdateVelocityHistory(dt)
							local bJ = bf.IsSilentAimActive()
							local bK = aT.ShowFOVCircle == _T
							if not bJ and not bK then
								bA.TargetChar = nil
								bA.TargetPart = nil
								bh.SetFOVCircleVisible(_F)
								return
							end
							bh.SetFOVCircleVisible(bK)
							local bL = ba.CurrentCamera
							if bL then
								if bK then
									bh.UpdateFOVCircle(bL)
								end
								if bJ then
									local bM, bN = bh.SaGetBestTarget(bL)
									bA.TargetChar = bM
									bA.TargetPart = bN
								end
							end
						end)
						bn(function()
							if bB then
								_pc(function()
									bB:Remove()
								end)
								bB = nil
							end
							if bC then
								_pc(bC.Destroy, bC)
								bC = nil
								bD = nil
							end
							if bE then
								_pc(bE.Destroy, bE)
								bE = nil
							end
							if bF then
								_pc(bF.Destroy, bF)
								bF = nil
								bG = nil
							end
						end)
					end
					do
						local bB = nil
						local bC = {}
						local bD = {}
						local bE = 0
						local bF = 0
						local bG = "SwingHit"
						local function bH(bI)
							if type(bI) ~= "string" then
								return _F
							end
							local bJ = bI:lower()
							return bJ:find("bow") ~= nil or bJ:find("crossbow") ~= nil or bJ:find("sling") ~= nil
						end
						function bh.IsCombatSwingHitActive()
							return (aT.TurnOnAura == _T or aT.AutoHitStartEnabled == _T)
								and (aT.AuraTypeSelection == "SwingHit" or bG == "SwingHit")
						end
						function bh.PlayAuraLegitSwing()
							local bI = bz.GetLocalCharacter()
							if not bI then
								return
							end
							local bJ = bz.GetEquippedTool(bI)
							if bJ and bJ:IsA("Tool") then
								_pc(bJ.Activate, bJ)
							end
							if aT.AuraLegitSwing then
								local bK = bI:FindFirstChildOfClass("Humanoid")
								if bK then
									local bL = bK:FindFirstChildOfClass("Animator")
									if bL then
										for _, bM in _ip(bL:GetPlayingAnimationTracks()) do
											if bM.Name:lower():find("swing") then
												return
											end
										end
									end
								end
							end
						end
						function bh.SwingAtTargets(bI, bJ)
							local bK = bz.GetRoot()
							if not bK then
								return
							end
							if aT.FaceEnemyEnabled and _tf(bJ) == "Vector3" then
								local bL = _vn(bJ.X, bK.Position.Y, bJ.Z)
								if (bL - bK.Position).Magnitude > 0.05 then
									bK.CFrame = _CF.lookAt(bK.Position, bL)
								end
							end
							if aT.AuraTypeSelection == "SwingHit" or aT.AuraLegitSwing then
								bh.PlayAuraLegitSwing()
							end
							local bL = {}
							if type(bI) == "table" then
								for _, bM in _ip(bI) do
									local bN = bz.GetEntityId(bM)
									if bN then
										_tin(bL, bN)
									end
								end
							end
							if #bL > 0 then
								if aT.PlayerSwingPackedMultiHit then
									local bM = _mc(_tn(aT.PlayerTargetCount) or 4, 1, 9)
									be.FireByteNetSwingToolPackedMultiHit(bL, bK, { maxTargets = bM })
								else
									be.FireByteNetSwingTool(bL, bK, { maxPerPacket = 1 })
								end
							end
							be.SendClientSwing()
						end
						function bh.HideReachRangeVisual()
							if bB then
								_pc(bB.Destroy, bB)
								bB = nil
							end
						end
						function bh.ApplyReachVisualOnly()
							if not aT.PlayerReachVisualEnabled then
								bh.HideReachRangeVisual()
								return
							end
							local bI = bz.GetRoot()
							if not bI then
								bh.HideReachRangeVisual()
								return
							end
							local bJ = _mc(_tn(aT.PlayerReachRange) or 18, 2, 45)
							if not bB or bB.Parent ~= bI then
								bh.HideReachRangeVisual()
								local bK = _iw("SelectionBox")
								bK.Name = "ReachVisualBox"
								bK.Color3 = _cr(90, 210, 255)
								bK.LineThickness = 0.06
								bK.SurfaceColor3 = _cr(90, 210, 255)
								bK.SurfaceTransparency = 0.88
								bK.Adornee = bI
								bK.Parent = bI
								bB = bK
							end
							local bK = bz.GetEquippedTool()
							local bL = bz.GetToolHandle(bK)
							if bL then
								bB.Adornee = bL
							else
								bB.Adornee = bI
							end
							bI:SetAttribute("VisualReach", bJ)
						end
						function bh.RestorePlayerReach()
							for bI, bJ in _pr(bC) do
								if _tf(bI) == "Instance" and bI.Parent and bI:IsA("BasePart") then
									_pc(function()
										bI.Size = bJ
										bI.Massless = _F
									end)
								end
							end
							table.clear(bC)
							bh.HideReachRangeVisual()
						end
						function bh.ApplyPlayerReach()
							if not aT.PlayerReachEnabled then
								bh.RestorePlayerReach()
								if aT.PlayerReachVisualEnabled then
									bh.ApplyReachVisualOnly()
								end
								return
							end
							local bI = bz.GetLocalCharacter()
							local bJ = bz.GetEquippedTool(bI)
							local bK = bz.GetToolHandle(bJ)
							local bL = _mc(_tn(aT.PlayerReachRange) or 18, 2, 40)
							if bK then
								if bC[bK] == nil then
									bC[bK] = bK.Size
								end
								bK.Massless = _T
								bK.CanCollide = _F
								bK.Size = _vn(bL, bL, bL)
							end
							if aT.PlayerReachVisualEnabled then
								bh.ApplyReachVisualOnly()
							else
								bh.HideReachRangeVisual()
							end
						end
						function bh.RestoreExtendedHitboxes()
							for bI, bJ in _pr(aW) do
								if _tf(bI) == "Instance" and bI.Parent and bI:IsA("BasePart") then
									_pc(function()
										bI.Size = bJ
										bI.Transparency = 1
										bI.CanCollide = _F
									end)
								end
								aW[bI] = nil
							end
							for bI, bJ in _pr(bD) do
								if bJ then
									_pc(bJ.Destroy, bJ)
								end
								bD[bI] = nil
							end
						end
						function bh.StepHitboxExpander()
							if not aT.HitboxEnabled and not aT.HitboxVisuals then
								if next(aW) ~= nil or next(bD) ~= nil then
									bh.RestoreExtendedHitboxes()
								end
								return
							end
							if aT.HitboxBowOnly then
								local eq = bz.GetEquippedTool()
								if not (eq and bH(eq.Name)) then
									if next(aW) ~= nil then
										bh.RestoreExtendedHitboxes()
									end
									return
								end
							end
							local bI = _mc(_tn(aT.HitboxSize) or 8, 2, 30)
							local bJ = {}
							for _, bK in _ip(a3:GetPlayers()) do
								if bK ~= bc and not bh.IsPlayerWhitelisted(bK) then
									local bL = bz.GetCharacter(bK)
									local bM = bz.GetHumanoid(bL)
									if bL and bM and bM.Health > 0 then
										local bN = bL:FindFirstChild("Hitbox")
											or bL:FindFirstChild("HumanoidRootPart")
											or bL:FindFirstChild("default")
										if bN and bN:IsA("BasePart") then
											bJ[bN] = _T
											if aT.HitboxEnabled then
												if aW[bN] == nil then
													aW[bN] = bN.Size
												end
												bN.Size = _vn(bI, bI, bI)
												bN.Transparency = 0.72
												bN.CanCollide = _F
												bN.CastShadow = _F
											end
											if aT.HitboxVisuals then
												local bO = bD[bN]
												if not bO or bO.Parent ~= bN then
													if bO then
														_pc(bO.Destroy, bO)
													end
													local sb = _iw("SelectionBox")
													sb.Name = "ESPHitboxVisual"
													sb.Adornee = bN
													sb.Color3 = _cr(255, 95, 95)
													sb.LineThickness = 0.04
													sb.SurfaceColor3 = _cr(255, 95, 95)
													sb.SurfaceTransparency = 0.85
													sb.Parent = bN
													bD[bN] = sb
												end
											elseif bD[bN] then
												_pc(bD[bN].Destroy, bD[bN])
												bD[bN] = nil
											end
										end
									end
								end
							end
							for bK, bL in _pr(aW) do
								if not bJ[bK] or not bK.Parent then
									if bK.Parent then
										_pc(function()
											bK.Size = bL
											bK.Transparency = 1
										end)
									end
									aW[bK] = nil
								end
							end
							for bK, bL in _pr(bD) do
								if not bJ[bK] or not bK.Parent then
									if bL then
										_pc(bL.Destroy, bL)
									end
									bD[bK] = nil
								end
							end
						end
						function bh.StepKillAura()
							local bI = aT.TurnOnAura == _T or aT.AutoHitStartEnabled == _T
							if not bI then
								bh.UpdateTargetHighlight(nil)
								return
							end
							local bJ = os.clock()
							local bK = _tn(aT.AutoHitCooldown) or 0.14
							if bJ - bE < bK then
								return
							end
							local bL = bz.GetRoot()
							if not bL then
								return
							end
							local bM = _tn(aT.PlayerReachRange) or 18
							local bN, bO = bh.ResolveBestCombatPlayer(bM, _F)
							bh.UpdateTargetHighlight(bO)
							if bO then
								local bP = bz.GetRoot(bO)
								if bP then
									bE = bJ
									local bQ = { bO }
									if aT.PlayerSwingPackedMultiHit then
										for _, bR in _ip(a3:GetPlayers()) do
											if bR ~= bc and bR ~= bN and not bh.IsPlayerWhitelisted(bR) then
												local ch = bz.GetCharacter(bR)
												local bS = bz.GetRoot(ch)
												if
													ch
													and bS
													and bz.IsAlive(ch)
													and (bS.Position - bL.Position).Magnitude <= bM
												then
													_tin(bQ, ch)
												end
											end
										end
									end
									bh.SwingAtTargets(bQ, bP.Position)
								end
							end
						end
						function bh.StepFaceAndTrace()
							local bI = bz.GetLocalCharacter()
							local bJ = bz.GetHumanoid(bI)
							local bK = bz.GetRoot(bI)
							if not (bI and bJ and bK and bJ.Health > 0) then
								return
							end
							if aT.FaceEnemyEnabled then
								bJ.AutoRotate = _F
								local bL = _mx(_tn(aT.TraceRange) or 35, _tn(aT.PlayerReachRange) or 18)
								local _, bM = bh.ResolveBestCombatPlayer(bL, _F)
								local bN = bz.GetRoot(bM)
								if bN then
									local bO = _vn(bN.Position.X, bK.Position.Y, bN.Position.Z)
									if (bO - bK.Position).Magnitude > 0.1 then
										bK.CFrame = _CF.lookAt(bK.Position, bO)
									end
								end
							else
								if bJ.AutoRotate == _F and not aT.FreeCam then
									bJ.AutoRotate = _T
								end
							end
							local bL = aT.AutoTraceEnabled == _T or aT.FollowEnabled == _T
							if bL then
								local bM = bJ.MaxHealth > 0 and (bJ.Health / bJ.MaxHealth) * 100 or 100
								local bN = _tn(aT.AutoTraceHealth) or 25
								if aT.AutoTraceEnabled and bM < bN then
									return
								end
								local bO = os.clock()
								if bO - bF < 0.08 then
									return
								end
								bF = bO
								local bP = aT.FollowEnabled and 250 or (_tn(aT.TraceRange) or 45)
								local _, bQ = bh.ResolveBestCombatPlayer(bP, _F)
								local bR = bz.GetRoot(bQ)
								if bR then
									local bS = (bR.Position - bK.Position).Magnitude
									if bS > 4.5 then
										bJ:MoveTo(bR.Position)
										if
											bR.Position.Y > bK.Position.Y + 3
											and bJ.FloorMaterial ~= Enum.Material.Air
										then
											bJ:ChangeState(Enum.HumanoidStateType.Jumping)
										end
									end
								end
							end
						end
						function bh.SetAutoHitMode(bI)
							if type(bI) == "string" and (bI == "SwingHit" or bI == "NoSwingHit" or bI == "AutoHit") then
								bG = bI
								aT.AuraTypeSelection = bI == "NoSwingHit" and "NoSwingHit" or "SwingHit"
							end
						end
						bl("Module01_CombatStep", function()
							bh.StepHitboxExpander()
							bh.ApplyPlayerReach()
							bh.StepKillAura()
							bh.StepFaceAndTrace()
						end)
						bn(function()
							bh.RestorePlayerReach()
							bh.RestoreExtendedHitboxes()
							bh.UpdateTargetHighlight(nil)
							local bI = bz.GetHumanoid()
							if bI then
								bI.AutoRotate = _T
							end
						end)
					end
					do
						local bB = 0
						local bC = 0
						local bD = 0
						function bh.GetWorkspaceCrittersFolder()
							return ba:FindFirstChild("Critters")
						end
						function bh.GetWorkspaceCritterName(cr)
							if _tf(cr) ~= "Instance" then
								return ""
							end
							local bE = cr:GetAttribute("CritterType")
								or cr:GetAttribute("Name")
								or cr:GetAttribute("Type")
							if type(bE) == "string" and bE ~= "" then
								return bE
							end
							return cr.Name
						end
						function bh.IsCritterAlive(cr)
							if _tf(cr) ~= "Instance" or not cr.Parent then
								return _F
							end
							local hp = cr:GetAttribute("Health")
							if type(hp) == "number" then
								return hp > 0
							end
							local bE = cr:FindFirstChildOfClass("Humanoid")
							if bE then
								return bE.Health > 0
							end
							local bF = cr:FindFirstChild("Health")
							if bF and bF:IsA("NumberValue") then
								return bF.Value > 0
							end
							return _T
						end
						function bh.MatchesSelectedBowCritter(cr)
							local bE = aT.SelectedBowCritters
							if type(bE) ~= "table" then
								return _T
							end
							if bE.All == _T or bE.AllOptions == _T then
								return _T
							end
							local bF = _F
							for k, v in _pr(bE) do
								if v == _T or (type(k) == "number" and type(v) == "string" and v ~= "") then
									bF = _T
									break
								end
							end
							if not bF then
								return _T
							end
							local bG = bh.GetWorkspaceCritterName(cr)
							if bE[bG] == _T then
								return _T
							end
							for _, v in _ip(bE) do
								if v == "All" or v == "AllOptions" or v == bG then
									return _T
								end
							end
							return _F
						end
						function bh.FireBowAtTarget(bE, bF)
							if not (bE and bF) then
								return _F
							end
							local bG = bz.GetRoot()
							if not bG then
								return _F
							end
							local bH = _ts(aT.SelectedBowTool or "Iron Bow")
							if bH ~= "" and not be.IsToolEquipped(bH) then
								be.EquipItemPacket(bH)
							end
							local bI = _cf(bG.Position + _vn(0, 1.8, 0))
							local bJ = bf.ComputeLeadAimDirection(bI.Position, bF, bE, { speed = 195 })
							if not bJ then
								return _F
							end
							local bK = {
								drawStrength = 1,
								originCF = _CF.lookAt(bI.Position, bI.Position + bJ),
								projectileName = bH,
							}
							local bL = be.GetProjectileRemote()
							if bL then
								_pc(bL.FireServer, bL, bK)
								return _T
							end
							return _F
						end
						function bh.StepAutoShootAndBolt()
							local bE = os.clock()
							if aT.AutoBoltEnabled and bE - bB >= 0.35 then
								local bF = bz.GetRoot()
								if bF then
									local bG = _tn(aT.AutoBoltRange) or 60
									local bH = _tn(aT.AutoBoltThreshold) or 100
									local bI, bJ = bh.ResolveBestCombatPlayer(bG, _F)
									if bI and bJ then
										local bK = bz.GetHumanoid(bJ)
										local bL = (bK and bK.MaxHealth > 0) and (bK.Health / bK.MaxHealth) * 100 or 100
										if bL <= bH then
											bB = bE
											if type(aP.activateNearbyInteractables) == "function" then
												_pc(aP.activateNearbyInteractables, 22, "ballista")
											end
											local bM = bh.GetSilentAimTargetPart(bJ)
											if bM then
												bh.FireBowAtTarget(bJ, bM)
											end
										end
									end
								end
							end
							if (aT.AutoShoot or aT.AutoShootCritter) and bE - bC >= 0.45 then
								local bF = ba.CurrentCamera
								if bF then
									local bG, bH = bh.SaGetBestTarget(bF)
									if bG and bH then
										if aT.AutoShootCritter and not a3:GetPlayerFromCharacter(bG) then
											if bh.MatchesSelectedBowCritter(bG) then
												bC = bE
												bh.FireBowAtTarget(bG, bH)
											end
										elseif aT.AutoShoot then
											bC = bE
											bh.FireBowAtTarget(bG, bH)
										end
									end
								end
							end
						end
						function bh.StepCritterAura()
							if not aT.CritterAuraEnabled then
								return
							end
							local bE = os.clock()
							if bE - bD < 0.18 then
								return
							end
							local bF = bz.GetRoot()
							local bG = bh.GetWorkspaceCrittersFolder()
							if not (bF and bG) then
								return
							end
							local bH = _tn(aT.PlayerReachRange) or 22
							local bI = {}
							local bJ = nil
							local bK = bH
							for _, cr in _ip(bG:GetChildren()) do
								if bh.IsCritterAlive(cr) then
									local bL = bz.GetEntityPart(cr)
									if bL then
										local d = (bL.Position - bF.Position).Magnitude
										if d <= bH then
											_tin(bI, cr)
											if d < bK then
												bK = d
												bJ = bL.Position
											end
										end
									end
								end
							end
							if #bI > 0 then
								bD = bE
								bh.SwingAtTargets(bI, bJ)
							end
						end
						bl("Module01_RangedAndCritters", function()
							bh.StepAutoShootAndBolt()
							bh.StepCritterAura()
						end)
					end
					do
						local bB = {
							lastHealAt = 0,
							lastHealthSeen = nil,
							lastDamageAt = 0,
							recentHits = {},
							adaptiveDelay = 0.08,
							burstRunning = _F,
							lastEatAt = 0,
							lastSetSwitchAt = 0,
							originalSetEquipped = nil,
							switchedDown = _F,
						}
						local bC = {
							["God Set"] = { "God Halo", "God Chestplate", "God Legs" },
							["Void Set"] = { "Void Shroud", "Void Chestplate", "Void Greaves" },
							["Emerald Set"] = { "Emerald Helmet", "Emerald Chestplate", "Emerald Greaves" },
							["Crystal Set"] = { "Crystal Crown", "Crystal Chestplate", "Crystal Greaves" },
							["Magnetite Set"] = { "Magnetite Mask", "Magnetite Chestplate", "Magnetite Greaves" },
							["Adurite Set"] = { "Adurite Helmet", "Adurite Chestplate", "Adurite Greaves" },
							["Pink Diamond Set"] = {
								"Pink Diamond Crown",
								"Pink Diamond Chestplate",
								"Pink Diamond Greaves",
							},
							["Steel Set"] = { "Steel Helmet", "Steel Chestplate", "Steel Greaves" },
							["Iron Set"] = { "Iron Helmet", "Iron Chestplate", "Iron Greaves" },
							["Leaf Set"] = { "Leaf Hat", "Leaf Chestplate", "Leaf Pants" },
						}
						function bh.IsSmartHealOn()
							return aT.AutoHealEnabled == _T and aT.SmartHealEnabled == _T
						end
						function bh.ResetHealAdaptiveState()
							bB.lastHealthSeen = nil
							bB.lastDamageAt = 0
							bB.adaptiveDelay = 0.08
							bB.burstRunning = _F
							table.clear(bB.recentHits)
							be.InvalidateHealFruitCache()
						end
						function bh.ExecuteHeal(bD)
							local bE = _ts(aT.HealFruit or "Bloodfruit")
							if bE == "" then
								bE = "Bloodfruit"
							end
							local bF = os.clock()
							local bG = bh.IsSmartHealOn() and bB.adaptiveDelay or 0.16
							if not bD and (bF - bB.lastHealAt) < bG then
								return _F
							end
							bB.lastHealAt = bF
							local bH = _ts(aT.AutoHealType or "AutoHeal")
							if bH == "SwingTool" then
								bH = "SwingHeal AnimationOnly"
								aT.AutoHealType = bH
							end
							if bH == "SwingHeal AnimationOnly" then
								local bI = bz.GetEquippedTool()
								if bI and bI:IsA("Tool") then
									_pc(bI.Activate, bI)
								end
							end
							local bI = be.FireUseBagItem(bE)
							if not bI and type(aP.sendUseBagItem) == "function" then
								bI = aP.sendUseBagItem(bE)
							end
							return bI
						end
						local function bD(bE)
							local bF = _tn(aT.HealDoubleHitWindow) or 0.65
							for i = #bB.recentHits, 1, -1 do
								if bE - bB.recentHits[i] > bF then
									_trm(bB.recentHits, i)
								end
							end
							return #bB.recentHits
						end
						local function bE()
							if bB.burstRunning or not bh.IsSmartHealOn() then
								return
							end
							bB.burstRunning = _T
							_tks(function()
								for _ = 1, 8 do
									if not bh.IsSmartHealOn() or S.Unloaded then
										break
									end
									local bF = bz.GetHumanoid()
									if not bF or bF.Health <= 0 or bF.MaxHealth <= 0 then
										break
									end
									if (bF.Health / bF.MaxHealth) * 100 >= 98 then
										break
									end
									bh.ExecuteHeal(_T)
									_tkw(0.03)
								end
								bB.burstRunning = _F
							end)
						end
						function bh.BindSmartHealHealthWatch(bF)
							bk("SmartHeal_HealthConn")
							if _tf(bF) ~= "Instance" then
								return
							end
							local bG = bF:FindFirstChildOfClass("Humanoid") or bF:WaitForChild("Humanoid", 5)
							if not bG then
								return
							end
							bB.lastHealthSeen = bG.Health
							bj(
								bG.HealthChanged:Connect(function(bH)
									local bI = os.clock()
									local bJ = bB.lastHealthSeen
									bB.lastHealthSeen = bH
									if not bh.IsSmartHealOn() then
										return
									end
									if bJ and bH < bJ - 0.01 then
										bB.lastDamageAt = bI
										_tin(bB.recentHits, bI)
										local bK = bD(bI)
										if bK >= 2 then
											bE()
										else
											bh.ExecuteHeal(_T)
										end
									elseif bJ and bH > bJ + 0.75 then
										bB.adaptiveDelay = _mx(0.05, bB.adaptiveDelay - 0.012)
									end
								end),
								"SmartHeal_HealthConn"
							)
						end
						function bh.EquipArmorSet(bF)
							local bG = bC[bF]
							if type(bG) ~= "table" then
								return _F
							end
							for _, bH in _ip(bG) do
								be.FireUseBagItem(bH)
							end
							return _T
						end
						function bh.StepHealingEatAndSets()
							local bF = bz.GetLocalCharacter()
							local bG = bz.GetHumanoid(bF)
							if not (bF and bG and bG.Health > 0 and bG.MaxHealth > 0) then
								return
							end
							local bH = (bG.Health / bG.MaxHealth) * 100
							if aT.AutoHealEnabled then
								local bI = _tn(aT.HealThreshold) or 65
								if bH <= bI then
									bh.ExecuteHeal(_F)
									if bh.IsSmartHealOn() and bH <= 45 then
										bh.ExecuteHeal(_T)
									end
								end
							end
							if aT.AutoEatEnabled then
								local bI = os.clock()
								if bI - bB.lastEatAt >= 1.5 then
									local bJ = (bc and bc:GetAttribute("Hunger")) or bF:GetAttribute("Hunger")
									local bK = _tn(aT.EatThreshold) or 60
									if type(bJ) == "number" and bJ <= bK then
										bB.lastEatAt = bI
										be.FireUseBagItem(_ts(aT.EatFruit or "Berry"))
									end
								end
							end
							if aT.WasteFruitsEnabled or aT.EatCapEnabled then
								local bI = os.clock()
								if bI - bB.lastEatAt >= 0.45 then
									local bJ = _ts(aT.WasteFruit or "Bloodfruit")
									local bK = _tn(aT.FruitsCapAmount) or _tn(aT.EatCap) or 100
									local _, bL = be.GetInventorySlotAndCount(bJ)
									if bL > bK then
										bB.lastEatAt = bI
										be.FireUseBagItem(bJ)
									end
								end
							end
							if aT.AutoSwitchSetsEnabled then
								local bI = os.clock()
								if bI - bB.lastSetSwitchAt >= 0.6 then
									local bJ = _tn(aT.SelectSwitchHealth) or 45
									local bK = _ts(aT.SelectedSwitchSet or "God Set")
									if bH <= bJ and not bB.switchedDown then
										bB.lastSetSwitchAt = bI
										bB.switchedDown = _T
										bh.EquipArmorSet(bK)
									elseif aT.AutoSwitchBack and bB.switchedDown and bH >= _mn(92, bJ + 25) then
										bB.lastSetSwitchAt = bI
										bB.switchedDown = _F
										if type(bB.originalSetEquipped) == "string" then
											bh.EquipArmorSet(bB.originalSetEquipped)
										end
									end
								end
							end
						end
						if bc then
							if bc.Character then
								bh.BindSmartHealHealthWatch(bc.Character)
							end
							bj(
								bc.CharacterAdded:Connect(function(bF)
									bh.ResetHealAdaptiveState()
									bh.BindSmartHealHealthWatch(bF)
								end),
								"SmartHeal_CharAdded"
							)
						end
						bj(
							a6.InputBegan:Connect(function(bF, bG)
								if bG or S.Unloaded then
									return
								end
								local kc = bF.KeyCode and bF.KeyCode.Name or ""
								if
									type(aT.QuickHealKey) == "string"
									and aT.QuickHealKey ~= ""
									and kc == _ts(aT.QuickHealKey):upper()
								then
									bh.ExecuteHeal(_T)
								elseif
									type(aT.FollowKey) == "string"
									and aT.FollowKey ~= ""
									and kc == _ts(aT.FollowKey):upper()
								then
									aT.FollowEnabled = not aT.FollowEnabled
								elseif
									type(aT.AutoHitKey) == "string"
									and aT.AutoHitKey ~= ""
									and kc == _ts(aT.AutoHitKey):upper()
								then
									aT.TurnOnAura = not aT.TurnOnAura
									if aQ and aQ.Toggles and aQ.Toggles.TurnOnAura then
										_pc(aQ.Toggles.TurnOnAura.SetValue, aQ.Toggles.TurnOnAura, aT.TurnOnAura)
									end
								elseif
									type(aT.VoodooKey) == "string"
									and aT.VoodooKey ~= ""
									and kc == _ts(aT.VoodooKey):upper()
								then
									local _, bH = bh.ResolveBestCombatPlayer(120, _F)
									local bI = bz.GetRoot(bH)
									if bI then
										be.SendVoodooPacket(bI.Position)
									end
								end
							end),
							"Combat_KeybindListener"
						)
						bl("Module01_HealingEatSets", bh.StepHealingEatAndSets)
					end
					do
						local bB = {
							["God Halo"] = { equip = _T, slot = "Head" },
							["God Chestplate"] = { equip = _T, slot = "Chest" },
							["God Legs"] = { equip = _T, slot = "Legs" },
							["God Pick"] = { equip = _T, slot = "Tool" },
							["God Axe"] = { equip = _T, slot = "Tool" },
							["God Rock"] = { equip = _T, slot = "Tool" },
							["God Sling"] = { equip = _T, slot = "Tool" },
							["Void Shroud"] = { equip = _T, slot = "Head" },
							["Void Chestplate"] = { equip = _T, slot = "Chest" },
							["Void Greaves"] = { equip = _T, slot = "Legs" },
							["Emerald Helmet"] = { equip = _T, slot = "Head" },
							["Emerald Chestplate"] = { equip = _T, slot = "Chest" },
							["Emerald Greaves"] = { equip = _T, slot = "Legs" },
							["Crystal Crown"] = { equip = _T, slot = "Head" },
							["Crystal Chestplate"] = { equip = _T, slot = "Chest" },
							["Crystal Greaves"] = { equip = _T, slot = "Legs" },
							["Magnetite Mask"] = { equip = _T, slot = "Head" },
							["Magnetite Chestplate"] = { equip = _T, slot = "Chest" },
							["Magnetite Greaves"] = { equip = _T, slot = "Legs" },
							["Magnetite Crossbow"] = { equip = _T, slot = "Tool" },
							["Adurite Helmet"] = { equip = _T, slot = "Head" },
							["Adurite Chestplate"] = { equip = _T, slot = "Chest" },
							["Adurite Greaves"] = { equip = _T, slot = "Legs" },
							["Iron Bow"] = { equip = _T, slot = "Tool" },
						}
						local bC = nil
						local bD = 0
						local bE = 0
						local bF = {}
						local bG = {}
						local bH = { deaths = 0, heals = 0, swings = 0 }
						local function bI(bJ)
							if be.GetToolSlot(bJ) then
								return _T
							end
							local bK = _sl(1, be.GetInventorySlotAndCount(bJ))
							if bK then
								return _T
							end
							local bp = bc and bc:FindFirstChildOfClass("Backpack")
							if bp and bp:FindFirstChild(bJ) then
								return _T
							end
							local bL = bz.GetLocalCharacter()
							if bL and bL:FindFirstChild(bJ) then
								return _T
							end
							return _F
						end
						function bh.StepAutoCraftEquip()
							if not aT.AutoCraftEquipEnabled then
								return
							end
							local bJ = os.clock()
							if bJ - bE < 0.45 then
								return
							end
							bE = bJ
							local bK = aT.SelectedCraftEquipItems
							if type(bK) ~= "table" then
								return
							end
							for bL, bM in _pr(bK) do
								if bM and bB[bL] then
									local bN = bI(bL)
									if not bN then
										be.SendCraftItem(bL)
									elseif bB[bL].equip and not be.IsToolEquipped(bL) then
										be.EquipItemPacket(bL)
									end
								end
							end
						end
						function bh.SetRetreatSpotHere()
							local bJ = bz.GetRoot()
							if bJ then
								bC = bJ.CFrame
								return _T, bC
							end
							return _F, nil
						end
						function bh.ClearRetreatSpot()
							bC = nil
						end
						function bh.GetRetreatSpot()
							return bC
						end
						function bh.StepAutoRetreat()
							if not aT.YBAutoRetreat or not bC then
								return
							end
							local bJ = os.clock()
							if bJ - bD < 0.8 then
								return
							end
							local bK = bz.GetLocalCharacter()
							local bL = bz.GetHumanoid(bK)
							local bM = bz.GetRoot(bK)
							if not (bK and bL and bM and bL.Health > 0 and bL.MaxHealth > 0) then
								return
							end
							local bN = (bL.Health / bL.MaxHealth) * 100
							local bO = _tn(aT.YBRetreatAt) or 30
							if bN <= bO then
								bD = bJ
								bM.CFrame = bC
								bh.ExecuteHeal(_T)
							end
						end
						function bh.IsValidWebhookUrl(bJ)
							if type(bJ) ~= "string" then
								return _F
							end
							local bK = bJ:match("^%s*(.-)%s*$")
							if bK == "" or not bK:match("^https?://") then
								return _F
							end
							if bK:match("discord%.com/api/webhooks/%d+/[%w%-_]+") then
								return _T
							end
							return bK:match("^https?://[%w%.%-]+") ~= nil
						end
						function bh.EnqueueWebhookEmbed(bJ, bK, bL, bM)
							if not aT.WebhookEnabled then
								return _F
							end
							local bN = _ts(aT.WebhookURL or "")
							if not bh.IsValidWebhookUrl(bN) then
								return _F
							end
							if #bG >= 20 then
								return _F
							end
							_tin(
								bG,
								{
									username = "AsterUpdates",
									embeds = { { title = bJ, description = bK, color = _tn(bL) or 10038562, fields = bM
										or {} } },
								}
							)
							return _T
						end
						local function bJ()
							if #bG == 0 or type(bu.request) ~= "function" then
								return
							end
							local bK = _ts(aT.WebhookURL or "")
							if not bh.IsValidWebhookUrl(bK) then
								table.clear(bG)
								return
							end
							local bL = _trm(bG, 1)
							local ok, bM = _pc(a8.JSONEncode, a8, bL)
							if ok and type(bM) == "string" then
								_pc(
									bu.request,
									{ Url = bK, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = bM }
								)
							end
						end
						function bh.CreateMobileCombatWidget(bK)
							if type(bK) ~= "table" or type(bK.guiName) ~= "string" then
								return nil
							end
							if bF[bK.guiName] then
								return bF[bK.guiName]
							end
							local pg = bc and bc:FindFirstChildOfClass("PlayerGui")
							if not pg then
								return nil
							end
							local sg = _iw("ScreenGui")
							sg.Name = bK.guiName
							sg.ResetOnSpawn = _F
							sg.IgnoreGuiInset = _T
							sg.DisplayOrder = 920
							sg.Parent = pg
							local bL = _iw("TextButton")
							bL.Size = _uo(94, 34)
							bL.Position = bK.position or _us(0.84, 0.55)
							bL.BackgroundColor3 = _cr(24, 24, 32)
							bL.BackgroundTransparency = 0.15
							bL.TextColor3 = _cr(240, 240, 245)
							bL.Font = Enum.Font.GothamBold
							bL.TextSize = 13
							bL.AutoButtonColor = _F
							bL.Parent = sg
							local bM = _iw("UICorner")
							bM.CornerRadius = UDim.new(0, 8)
							bM.Parent = bL
							local bN = _iw("UIStroke")
							bN.Color = _cr(115, 165, 255)
							bN.Thickness = 1.4
							bN.Parent = bL
							local bO = {
								gui = sg,
								button = bL,
								stroke = bN,
								destroyed = _F,
								isOn = bK.initialOn == _T,
								label = _ts(bK.label or "Action"),
							}
							local function bP()
								if bK.mode == "action" then
									bL.Text = bO.label
								else
									bL.Text = _sf("%s: %s", bO.label, bO.isOn and "ON" or "OFF")
									bN.Color = bO.isOn and _cr(95, 235, 145) or _cr(115, 165, 255)
								end
							end
							bP()
							function bO.setToggleState(bQ, bR)
								if type(bR) == "string" then
									bO.label = bR
								end
								bO.isOn = bQ == _T
								bP()
							end
							function bO.destroy()
								if bO.destroyed then
									return
								end
								bO.destroyed = _T
								_pc(sg.Destroy, sg)
								bF[bK.guiName] = nil
							end
							local bQ = nil
							local bR = nil
							bL.InputBegan:Connect(function(bS)
								if aT.LockMobileButtons then
									return
								end
								if
									bS.UserInputType == Enum.UserInputType.MouseButton1
									or bS.UserInputType == Enum.UserInputType.Touch
								then
									bQ = bS.Position
									bR = bL.Position
								end
							end)
							bL.InputChanged:Connect(function(bS)
								if
									bQ
									and bR
									and (
										bS.UserInputType == Enum.UserInputType.MouseMovement
										or bS.UserInputType == Enum.UserInputType.Touch
									)
								then
									local bT = bS.Position - bQ
									bL.Position = _un(bR.X.Scale, bR.X.Offset + bT.X, bR.Y.Scale, bR.Y.Offset + bT.Y)
								end
							end)
							bL.InputEnded:Connect(function(bS)
								if
									bS.UserInputType == Enum.UserInputType.MouseButton1
									or bS.UserInputType == Enum.UserInputType.Touch
								then
									bQ = nil
									bR = nil
								end
							end)
							bL.Activated:Connect(function()
								if type(bK.onActivated) == "function" then
									bK.onActivated(bO)
								end
							end)
							bF[bK.guiName] = bO
							return bO
						end
						function bh.SyncMobileCombatWidgets()
							if aT.MobileAutoHitButton then
								bh.CreateMobileCombatWidget({
									guiName = "AsterAutoHitGui",
									label = "Hit",
									position = _us(0.84, 0.48),
									mode = "toggle",
									initialOn = aT.TurnOnAura == _T,
									onActivated = function(w)
										aT.TurnOnAura = not aT.TurnOnAura
										w.setToggleState(aT.TurnOnAura)
									end,
								})
							elseif bF.AsterAutoHitGui then
								bF.AsterAutoHitGui.destroy()
							end
							if aT.MobileAutoHealButton then
								bh.CreateMobileCombatWidget({
									guiName = "AsterHealGui",
									label = "Heal",
									position = _us(0.84, 0.55),
									mode = "toggle",
									initialOn = aT.AutoHealEnabled == _T,
									onActivated = function(w)
										aT.AutoHealEnabled = not aT.AutoHealEnabled
										w.setToggleState(aT.AutoHealEnabled)
									end,
								})
							elseif bF.AsterHealGui then
								bF.AsterHealGui.destroy()
							end
							if aT.MobileFollowButton then
								bh.CreateMobileCombatWidget({
									guiName = "AsterFollowGui",
									label = "Follow",
									position = _us(0.84, 0.62),
									mode = "toggle",
									initialOn = aT.FollowEnabled == _T,
									onActivated = function(w)
										aT.FollowEnabled = not aT.FollowEnabled
										w.setToggleState(aT.FollowEnabled)
									end,
								})
							elseif bF.AsterFollowGui then
								bF.AsterFollowGui.destroy()
							end
							if aT.MobileVoodooButton then
								bh.CreateMobileCombatWidget({
									guiName = "AsterVoodooGui",
									label = "Voodoo",
									position = _us(0.84, 0.69),
									mode = "action",
									onActivated = function()
										local _, bK = bh.ResolveBestCombatPlayer(120, _F)
										local bL = bz.GetRoot(bK)
										if bL then
											be.SendVoodooPacket(bL.Position)
										end
									end,
								})
							elseif bF.AsterVoodooGui then
								bF.AsterVoodooGui.destroy()
							end
						end
						function bh.TryBedRespawn()
							if be.SendRequestBedSpawn() then
								return _T
							end
							local pg = bc and bc:FindFirstChildOfClass("PlayerGui")
							if not pg then
								return _F
							end
							for _, bK in _ip(pg:GetDescendants()) do
								if (bK:IsA("TextButton") or bK:IsA("ImageButton")) and bK.Visible then
									local nm = bK.Name:lower()
									local bL = bK:IsA("TextButton") and bK.Text:lower() or ""
									if nm:find("bed") or bL:find("bed") or nm:find("spawn") or bL:find("spawn") then
										bu.SafeFireSignal(bK.MouseButton1Click)
										bu.SafeFireSignal(bK.Activated)
										return _T
									end
								end
							end
							return _F
						end
						function bh.GetCombatStats()
							return bH
						end
						by.every("Module01_WebhookFlush", 2, bJ, 1)
						bl("Module01_CraftRetreatStep", function()
							bh.StepAutoCraftEquip()
							bh.StepAutoRetreat()
						end)
						bn(function()
							for _, w in _pr(bF) do
								if w and w.destroy then
									w.destroy()
								end
							end
							table.clear(bF)
							table.clear(bG)
						end)
					end
					do
						if bd then
							local bB = bo("TargetMode")
								or bo("SelectedTargetPlayer")
								or bo("SilentAimbot")
								or bo("ShowFOVCircle")
								or bo("AntiStunEnabled")
							if bB then
								local bC = bd:AddGroupbox("Silent Aim, Reach & Anti-Stun", "target")
								if bo("PlayerReachEnabled") then
									bC:AddToggle("PlayerReachEnabled", {
										Text = "Player Reach (Tool Hitbox)",
										Description = "Expands equipped tool Handle reach to PlayerReachRange",
										Default = _F,
										Callback = function(bD)
											aT.PlayerReachEnabled = bD == _T
											_pc(bh.ApplyPlayerReach)
										end,
									})
								end
								if bo("PlayerReachVisualEnabled") then
									bC:AddToggle("PlayerReachVisualEnabled", {
										Text = "Reach Visual Box",
										Default = _F,
										Callback = function(bD)
											aT.PlayerReachVisualEnabled = bD == _T
											_pc(bh.ApplyReachVisualOnly)
										end,
									})
								end
								if bo("AuraLegitSwing") then
									bC:AddToggle("AuraLegitSwing", {
										Text = "Legit Swing Animation",
										Default = _F,
										Callback = function(bD)
											aT.AuraLegitSwing = bD == _T
										end,
									})
								end
								if bo("PlayerSwingPackedMultiHit") then
									bC:AddToggle("PlayerSwingPackedMultiHit", {
										Text = "Multi-Hit Packed Swing",
										Default = _F,
										Callback = function(bD)
											aT.PlayerSwingPackedMultiHit = bD == _T
										end,
									})
								end
								if bo("PlayerTargetCount") then
									bC:AddSlider("PlayerTargetCount", {
										Text = "Multi-Hit Target Count",
										Default = 3,
										Min = 1,
										Max = 9,
										Decimals = 0,
										Callback = function(bD)
											aT.PlayerTargetCount = _mc(_tn(bD) or 3, 1, 9)
										end,
									})
								end
								if bo("TargetMode") then
									bC:AddDropdown("TargetMode", {
										Text = "Target Mode",
										Values = { "Nearest", "Lowest Health", "Auto Target Mode", "Target GodOnly" },
										Default = "Nearest",
										Callback = function(bD)
											if type(bD) == "string" then
												aT.TargetMode = bD
											end
										end,
									})
								end
								if bo("SelectedTargetPlayer") then
									bC:AddDropdown("SelectedTargetPlayer", {
										Text = "Target Player",
										Values = bh.GetPlayerListStrings(),
										Default = "-- None --",
										Callback = function(bD)
											if type(bD) == "string" then
												aT.SelectedTargetPlayer = bD
											end
										end,
									})
								end
								if bo("TargetHighlightEnabled") then
									bC:AddToggle("TargetHighlightEnabled", {
										Text = "Target Highlight",
										Default = _F,
										Callback = function(bD)
											aT.TargetHighlightEnabled = bD == _T
											if not bD then
												bh.UpdateTargetHighlight(nil)
											end
										end,
									})
								end
								if bo("AutoTraceEnabled") then
									bC:AddToggle("AutoTraceEnabled", {
										Text = "Auto Trace / Chase",
										Default = _F,
										Callback = function(bD)
											aT.AutoTraceEnabled = bD == _T
										end,
									})
								end
								if bo("TraceRange") then
									bC:AddSlider("TraceRange", {
										Text = "Trace Range",
										Default = 45,
										Min = 15,
										Max = 150,
										Decimals = 0,
										Callback = function(bD)
											aT.TraceRange = _tn(bD) or 45
										end,
									})
								end
								if bo("AutoTraceHealth") then
									bC:AddSlider("AutoTraceHealth", {
										Text = "Min Health % to Trace",
										Default = 25,
										Min = 5,
										Max = 95,
										Decimals = 0,
										Callback = function(bD)
											aT.AutoTraceHealth = _tn(bD) or 25
										end,
									})
								end
								if bo("SilentAimbot") then
									bC:AddToggle("SilentAimbot", {
										Text = "Silent Aimbot (Bow / Ranged)",
										Description = "Redirects CreateProjectile shots to predicted target within FOV",
										Default = _F,
										Callback = function(bD)
											aT.SilentAimbot = bD == _T
											if not bD and not aT.AutoShoot and not aT.AutoShootCritter then
												bf.RestoreEventShotPassthrough()
											end
										end,
									})
								end
								if bo("SilentAimTargetPart") then
									bC:AddDropdown("SilentAimTargetPart", {
										Text = "Silent Aimbot Part",
										Values = { "HumanoidRootPart", "UpperTorso", "Head" },
										Default = "HumanoidRootPart",
										Callback = function(bD)
											if type(bD) == "string" then
												aT.SilentAimTargetPart = bD
											end
										end,
									})
								end
								if bo("ShowFOVCircle") then
									bC:AddToggle("ShowFOVCircle", {
										Text = "Show FOV Circle",
										Default = _F,
										Callback = function(bD)
											aT.ShowFOVCircle = bD == _T
										end,
									})
								end
								if bo("HitboxFOVSize") then
									bC:AddSlider("HitboxFOVSize", {
										Text = "FOV Circle Radius",
										Default = 140,
										Min = 30,
										Max = 500,
										Decimals = 0,
										Callback = function(bD)
											aT.HitboxFOVSize = _tn(bD) or 140
										end,
									})
								end
								if bo("MoveFOV") then
									bC:AddToggle("MoveFOV", {
										Text = "Move Circle FOV (Follow Cursor)",
										Default = _F,
										Callback = function(bD)
											aT.MoveFOV = bD == _T
										end,
									})
								end
								if bo("HitboxBowOnly") then
									bC:AddToggle("HitboxBowOnly", {
										Text = "Hitbox Bow Only",
										Default = _F,
										Callback = function(bD)
											aT.HitboxBowOnly = bD == _T
										end,
									})
								end
								if bo("HitboxVisuals") then
									bC:AddToggle("HitboxVisuals", {
										Text = "Show Hitbox Outline",
										Default = _F,
										Callback = function(bD)
											aT.HitboxVisuals = bD == _T
										end,
									})
								end
								if bo("SelectedBowTool") then
									bC:AddDropdown("SelectedBowTool", {
										Text = "Bow Weapon",
										Values = { "Iron Bow", "Magnetite Crossbow", "God Sling" },
										Default = "Iron Bow",
										Callback = function(bD)
											if type(bD) == "string" then
												aT.SelectedBowTool = bD
											end
										end,
									})
								end
								if bo("AutoShoot") then
									bC:AddToggle("AutoShoot", {
										Text = "Auto Shoot Players",
										Default = _F,
										Callback = function(bD)
											aT.AutoShoot = bD == _T
										end,
									})
								end
								if bo("AutoShootCritter") then
									bC:AddToggle("AutoShootCritter", {
										Text = "Auto Shoot Critters",
										Default = _F,
										Callback = function(bD)
											aT.AutoShootCritter = bD == _T
										end,
									})
								end
								if bo("AutoBoltThreshold") then
									bC:AddSlider("AutoBoltThreshold", {
										Text = "Auto Bolt Health %",
										Default = 100,
										Min = 10,
										Max = 100,
										Decimals = 0,
										Callback = function(bD)
											aT.AutoBoltThreshold = _tn(bD) or 100
										end,
									})
								end
								if bo("AntiStunEnabled") then
									bC:AddToggle("AntiStunEnabled", {
										Text = "Anti-Stun / Anti-Ragdoll",
										Description = "Clears PlatformStand/Ragdoll/slowdown states during combat",
										Default = _F,
										Callback = function(bD)
											aT.AntiStunEnabled = bD == _T
										end,
									})
								end
								if bo("AntiStompEnabled") then
									bC:AddToggle("AntiStompEnabled", {
										Text = "Anti-Stomp Guard",
										Default = _F,
										Callback = function(bD)
											aT.AntiStompEnabled = bD == _T
										end,
									})
								end
							end
							local bC = bo("AutoSwitchSetsEnabled")
								or bo("SelectedSwitchSet")
								or bo("AutoHealType")
								or bo("HealDoubleHitWindow")
							if bC then
								local bD = bd:AddGroupbox("Armor Swap & Smart Heal Tuning", "shield")
								if bo("AutoHealType") then
									bD:AddDropdown("AutoHealType", {
										Text = "Auto Heal Mode",
										Values = { "AutoHeal", "SwingHeal AnimationOnly" },
										Default = "AutoHeal",
										Callback = function(bE)
											if type(bE) == "string" then
												aT.AutoHealType = bE
											end
										end,
									})
								end
								if bo("HealDoubleHitWindow") then
									bD:AddSlider("HealDoubleHitWindow", {
										Text = "Double-Hit Window (s)",
										Default = 0.65,
										Min = 0.2,
										Max = 1.5,
										Decimals = 2,
										Callback = function(bE)
											aT.HealDoubleHitWindow = _tn(bE) or 0.65
										end,
									})
								end
								if bo("AutoSwitchSetsEnabled") then
									bD:AddToggle("AutoSwitchSetsEnabled", {
										Text = "Auto Switch Armor Set",
										Default = _F,
										Callback = function(bE)
											aT.AutoSwitchSetsEnabled = bE == _T
										end,
									})
								end
								if bo("SelectedSwitchSet") then
									bD:AddDropdown("SelectedSwitchSet", {
										Text = "Fallback Armor Set",
										Values = {
											"God Set",
											"Void Set",
											"Emerald Set",
											"Crystal Set",
											"Magnetite Set",
											"Adurite Set",
											"Pink Diamond Set",
											"Steel Set",
											"Iron Set",
										},
										Default = "God Set",
										Callback = function(bE)
											if type(bE) == "string" then
												aT.SelectedSwitchSet = bE
											end
										end,
									})
								end
								if bo("SelectSwitchHealth") then
									bD:AddSlider("SelectSwitchHealth", {
										Text = "Switch Set Below HP %",
										Default = 45,
										Min = 10,
										Max = 90,
										Decimals = 0,
										Callback = function(bE)
											aT.SelectSwitchHealth = _tn(bE) or 45
										end,
									})
								end
								if bo("AutoSwitchBack") then
									bD:AddToggle("AutoSwitchBack", {
										Text = "Auto Switch Back on Recover",
										Default = _T,
										Callback = function(bE)
											aT.AutoSwitchBack = bE == _T
										end,
									})
								end
								if bo("WasteFruitsEnabled") then
									bD:AddToggle("WasteFruitsEnabled", {
										Text = "Eat Down to Cap (Waste Fruits)",
										Default = _F,
										Callback = function(bE)
											aT.WasteFruitsEnabled = bE == _T
										end,
									})
								end
								if bo("FruitsCapAmount") then
									bD:AddSlider("FruitsCapAmount", {
										Text = "Fruit Cap Amount",
										Default = 100,
										Min = 10,
										Max = 500,
										Decimals = 0,
										Callback = function(bE)
											aT.FruitsCapAmount = _tn(bE) or 100
											aT.EatCap = aT.FruitsCapAmount
										end,
									})
								end
								if bo("YBAutoRetreat") then
									bD:AddToggle("YBAutoRetreat", {
										Text = "Auto Retreat",
										Description = "Teleports to saved retreat spot below HP threshold",
										Default = _F,
										Callback = function(bE)
											aT.YBAutoRetreat = bE == _T
										end,
									})
								end
								if bo("YBRetreatAt") then
									bD:AddSlider("YBRetreatAt", {
										Text = "Retreat Health %",
										Default = 30,
										Min = 5,
										Max = 85,
										Decimals = 0,
										Callback = function(bE)
											aT.YBRetreatAt = _tn(bE) or 30
										end,
									})
								end
								if bo("SaveRetreatSpotBtn") then
									bD:AddButton({
										Text = "Save Retreat Spot",
										Callback = function()
											local ok, cf = bh.SetRetreatSpotHere()
											if ok and cf then
												bq(
													"Retreat Spot",
													_sf("Saved at %.0f, %.0f, %.0f", cf.X, cf.Y, cf.Z),
													3
												)
											end
										end,
									})
								end
								if bo("ClearRetreatSpotBtn") then
									bD:AddButton({
										Text = "Clear Retreat Spot",
										Callback = function()
											bh.ClearRetreatSpot()
											bq("Retreat Spot", "Cleared saved retreat spot", 2)
										end,
									})
								end
							end
							local bD = bo("AutoCraftEquipEnabled")
								or bo("MobileAutoHitButton")
								or bo("MobileAutoHealButton")
							if bD then
								local bE = bd:AddGroupbox("Auto Gear, Keybinds & Mobile", "wrench")
								if bo("AutoCraftEquipEnabled") then
									bE:AddToggle("AutoCraftEquipEnabled", {
										Text = "Auto Craft & Equip Gear",
										Default = _F,
										Callback = function(bF)
											aT.AutoCraftEquipEnabled = bF == _T
										end,
									})
								end
								if bo("SelectedCraftEquipItems") then
									bE:AddDropdown("SelectedCraftEquipItems", {
										Text = "Craft & Equip Items",
										Multi = _T,
										Values = {
											"God Halo",
											"God Chestplate",
											"God Legs",
											"God Pick",
											"God Axe",
											"God Rock",
											"God Sling",
											"Void Shroud",
											"Void Chestplate",
											"Void Greaves",
											"Emerald Helmet",
											"Emerald Chestplate",
											"Emerald Greaves",
											"Crystal Crown",
											"Crystal Chestplate",
											"Crystal Greaves",
											"Magnetite Mask",
											"Magnetite Chestplate",
											"Magnetite Greaves",
											"Magnetite Crossbow",
											"Iron Bow",
										},
										Default = {},
										Callback = function(bF)
											if type(bF) == "table" then
												aT.SelectedCraftEquipItems = bF
											end
										end,
									})
								end
								if bo("CritterSwingPackedMultiHit") then
									bE:AddToggle("CritterSwingPackedMultiHit", {
										Text = "Critter Packed Multi-Hit",
										Default = _F,
										Callback = function(bF)
											aT.CritterSwingPackedMultiHit = bF == _T
										end,
									})
								end
								if bo("CritterTargetCount") then
									bE:AddSlider("CritterTargetCount", {
										Text = "Critter Target Count",
										Default = 3,
										Min = 1,
										Max = 9,
										Decimals = 0,
										Callback = function(bF)
											aT.CritterTargetCount = _mc(_tn(bF) or 3, 1, 9)
										end,
									})
								end
								if bo("QuickHealKey") then
									bE:AddInput("QuickHealKey", {
										Text = "Quick Heal Key",
										Placeholder = "e.g. Q",
										Default = "",
										Callback = function(bF)
											aT.QuickHealKey = _ts(bF or ""):upper()
										end,
									})
								end
								if bo("AutoHitKey") then
									bE:AddInput("AutoHitKey", {
										Text = "Kill Aura Toggle Key",
										Placeholder = "e.g. R",
										Default = "",
										Callback = function(bF)
											aT.AutoHitKey = _ts(bF or ""):upper()
										end,
									})
								end
								if bo("FollowKey") then
									bE:AddInput("FollowKey", {
										Text = "Follow Target Key",
										Placeholder = "e.g. F",
										Default = "",
										Callback = function(bF)
											aT.FollowKey = _ts(bF or ""):upper()
										end,
									})
								end
								if bo("VoodooKey") then
									bE:AddInput("VoodooKey", {
										Text = "Voodoo Spell Key",
										Placeholder = "e.g. V",
										Default = "",
										Callback = function(bF)
											aT.VoodooKey = _ts(bF or ""):upper()
										end,
									})
								end
								if bo("MobileAutoHitButton") then
									bE:AddToggle("MobileAutoHitButton", {
										Text = "Mobile AutoHit Button",
										Default = _F,
										Callback = function(bF)
											aT.MobileAutoHitButton = bF == _T
											bh.SyncMobileCombatWidgets()
										end,
									})
								end
								if bo("MobileAutoHealButton") then
									bE:AddToggle("MobileAutoHealButton", {
										Text = "Mobile AutoHeal Button",
										Default = _F,
										Callback = function(bF)
											aT.MobileAutoHealButton = bF == _T
											bh.SyncMobileCombatWidgets()
										end,
									})
								end
								if bo("MobileFollowButton") then
									bE:AddToggle("MobileFollowButton", {
										Text = "Mobile Follow Button",
										Default = _F,
										Callback = function(bF)
											aT.MobileFollowButton = bF == _T
											bh.SyncMobileCombatWidgets()
										end,
									})
								end
								if bo("MobileVoodooButton") then
									bE:AddToggle("MobileVoodooButton", {
										Text = "Mobile Voodoo Button",
										Default = _F,
										Callback = function(bF)
											aT.MobileVoodooButton = bF == _T
											bh.SyncMobileCombatWidgets()
										end,
									})
								end
							end
						end
					end
					be.Exec = bu
					be.Helpers = bz
					be.Scheduler = by
					bf.Maid = bw
					bh.Helpers = bz
					bn(function()
						for _, bB in _ip(bi) do
							if bB and bB.Disconnect then
								_pc(bB.Disconnect, bB)
							end
						end
						table.clear(bi)
						bw:DoCleaning()
					end)
				end
			end)()
			if type(aO) == "function" then
				aO(aN)
			end
		end
		do
			local aO = (function()
				return function(aP)
					if type(aP) ~= "table" then
						return
					end
					local aQ = aP.Library
					local aR = aP.Window
					local aS = aP.Tabs or {}
					local aT = aS.NodesTab or aP.NodesTab
					local S = aP.S or {}
					local aU = aP.State or S.State or {}
					local aV = aP.SavedOriginals or {}
					local aW = aP.Players or game:GetService("Players")
					local aX = aP.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local aY = aP.RunService or game:GetService("RunService")
					local aZ = aP.HttpService or game:GetService("HttpService")
					local a2 = nil
					local a3 = nil
					local a4 = workspace
					_pc(function()
						a2 = game:GetService("TweenService")
					end)
					_pc(function()
						a3 = game:GetService("CollectionService")
					end)
					local a5 = aP.LocalPlayer or (aW and aW.LocalPlayer)
					local a6 = aP.safeCall
						or function(a7, fn, ...)
							local ok, a8 = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:BoogaNodes] " .. _ts(a7) .. ": " .. _ts(a8))
							end
							return ok, a8
						end
					local a7 = aP.getFlag
						or function(a8, a9)
							if type(aU) == "table" and aU[a8] ~= nil then
								return aU[a8]
							end
							local a_ = aQ and aQ.Flags or {}
							if a_[a8] ~= nil then
								return a_[a8]
							end
							local ba = aQ and aQ.Options and aQ.Options[a8]
							if type(ba) == "table" and ba.Value ~= nil then
								return ba.Value
							end
							return a9
						end
					aP.NodesExt = aP.NodesExt or {}
					local a8 = aP.NodesExt
					S.StepHooks = S.StepHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.State = S.State or aU
					local a9 = {
						NodeTargetGold = _T,
						NodeTargetCrystal = _T,
						NodeTargetEmerald = _T,
						NodeTargetCoal = _T,
						NodeTargetIron = _T,
						NodeTargetIce = _T,
						NodeTargetTrees = _T,
						NodeTargetBushes = _T,
						NodeTargetHoliday = _T,
						NodeTargetStone = _F,
						NodePriorityMode = "Value Priority",
						NodeNameFilter = "",
						NodeSkipUnderground = _T,
						NodeSkipDepleted = _T,
						ResourceTargetCount = 3,
						ResourceSwingPackedMultiHit = _T,
						ResourceSwingDelay = 0.16,
						NodeAutoEquipTool = _T,
						FarmTool = "Auto",
						GoldHoeType = "Wood Hoe",
						ResourceAuraMode = "SwingHit",
						UseLegitSwingAnim = _F,
						PickupBatchSize = 6,
						PickupFilterQuery = "",
						PickupCoinsPriority = _T,
						AutoCoinPressNodes = _F,
						TeleportGoldToChest = _F,
						TeleportEssenceToChest = _F,
						BigChests = _F,
						ChestHitboxSize = 10,
						AutoChestSelectedChest = "Chest",
						ChestSlots = {},
						CritterTargetCount = 3,
						CritterFilterType = "All",
						AutoBossNodeEnabled = _F,
						AutoSaddleEnabled = _F,
						PathFinderEnabled = _F,
						PathFinderItem = "Gold Node",
						PathFinderMoveMode = "Smooth Walk",
						GoldCircuitEnabled = _F,
						GoldSpeed = 28,
						GoldNoclip = _F,
						TweenRange = 60,
						TweenToBush = _F,
						TweenToBushAndBox = _F,
						CachePlantBoxes = _T,
						MultiPlantFruits = "Bloodfruit",
						PlantMode = "MultiPlantBoxPlacement",
					}
					for a_, ba in _pr(a9) do
						if aU[a_] == nil then
							aU[a_] = ba
						end
					end
					local RT = {
						ModuleConns = {},
						Folders = { Resources = nil, Critters = nil, Crops = nil, Deployables = nil, Items = nil, DroppedItems = nil },
						FolderWatchers = {},
						Caches = {
							Resources = {},
							Critters = {},
							Crops = {},
							Deployables = {},
							PlantBoxes = {},
							ResourceScanAt = 0,
							CritterScanAt = 0,
							CropScanAt = 0,
							DeployableScanAt = 0,
							PlantBoxScanAt = 0,
							EntityIds = _sm({}, { __mode = "k" }),
							DiscoveredItemIds = {},
							PacketIds = aP.PACKET_IDS or {},
						},
						Timing = {
							LastNodeSwingAt = 0,
							LastGoldSwingAt = 0,
							LastIceSwingAt = 0,
							LastBossSwingAt = 0,
							LastCritterSwingAt = 0,
							LastEquipAt = 0,
							LastDropCollectAt = 0,
							LastCoinPressAt = 0,
							LastChestTeleportAt = 0,
							LastBigChestScanAt = 0,
							LastPlantExtendAt = 0,
							LastTelemetryAt = 0,
							LastAnimAt = 0,
							WalkMoveToAt = 0,
						},
						Stats = {
							NodesSwung = 0,
							GoldSwung = 0,
							CrystalSwung = 0,
							HolidaySwung = 0,
							DropsCollected = 0,
							CoinsCollected = 0,
							ChestsFed = 0,
							CoinPressesTriggered = 0,
							CrittersHit = 0,
							BossesHit = 0,
							LastTargetName = "Idle",
							LastEquipTool = "None",
						},
						PathFinder = {
							active = _F,
							cachedName = nil,
							cachedTarget = nil,
							activeOre = nil,
							cachedPos = nil,
							cachedCFrame = nil,
							cachedAt = 0,
							mapScanAt = 0,
							mapScanItemName = nil,
							routeScanFor = nil,
							computing = _F,
							pathFailCount = 0,
							walkTargetDist = nil,
							walkTargetSince = nil,
							plannedRoute = nil,
							plannedRouteJumps = nil,
							plannedRouteIndex = 1,
							plannedRouteFor = nil,
							routeTargetSince = nil,
							lastRouteIndex = nil,
							routeStuckDist = nil,
							mapOreCache = {},
							oreCFrameTable = {},
							reachCache = {},
							rayParams = nil,
							rayParamsAt = 0,
						},
						Circuit = {
							Active = _F,
							Waypoints = {},
							WaypointIndex = 1,
							CurrentTarget = nil,
							NoclipParts = {},
							NoclipActive = _F,
							BodyVelocity = nil,
							BodyGyro = nil,
							LastArrivedAt = 0,
						},
						PlantMove = {
							AlignPosition = nil,
							Attachment0 = nil,
							Attachment1 = nil,
							BodyVelocity = nil,
							BodyGyro = nil,
							SavedWalkSpeed = nil,
							IsTweening = _F,
						},
						BigChestCache = {},
						Cooldowns = {},
						Labels = {},
						AttachedFlags = {},
						LastCharacter = nil,
					}
					local a_ = {}
					local ba = {}
					local bc = {}
					local bd = {}
					local be = {}
					local bf = {}
					local bh = {}
					local bi = {}
					local bj = {}
					local UI = {}
					do
						local function bk(bl)
							local fn = _rg(_G, bl)
							if type(fn) == "function" then
								return fn
							end
							local bm = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(bm) == "function" then
								local ok, bn = _pc(bm)
								if ok and type(bn) == "table" and type(bn[bl]) == "function" then
									return bn[bl]
								end
							end
							return nil
						end
						function a_.resolveExecGlobal(bl)
							return bk(bl)
						end
						function a_.safeEnsureFolder(bl)
							local bm = bk("isfolder")
							local bn = bk("makefolder")
							if type(bn) ~= "function" then
								return _F
							end
							if type(bm) == "function" then
								local ok, bo = _pc(bm, bl)
								if ok and bo then
									return _T
								end
							end
							local ok = _pc(bn, bl)
							return ok
						end
						function a_.safeReadJSON(bl)
							local bm = bk("isfile")
							local bn = bk("readfile")
							if type(bn) ~= "function" then
								return nil
							end
							if type(bm) == "function" then
								local bo, bq = _pc(bm, bl)
								if not bo or not bq then
									return nil
								end
							end
							local bo, bq = _pc(bn, bl)
							if not bo or type(bq) ~= "string" or bq == "" then
								return nil
							end
							if not aZ then
								return nil
							end
							local br, bs = _pc(aZ.JSONDecode, aZ, bq)
							if br and type(bs) == "table" then
								return bs
							end
							return nil
						end
						function a_.safeWriteJSON(bl, bm)
							local bn = bk("writefile")
							if type(bn) ~= "function" or not aZ then
								return _F
							end
							local bo = bl:match("^(.*)[/\\]")
							if bo and bo ~= "" then
								a_.safeEnsureFolder(bo)
							end
							local bq, br = _pc(aZ.JSONEncode, aZ, bm)
							if not bq or type(br) ~= "string" then
								return _F
							end
							local bs = _pc(bn, bl, br)
							return bs
						end
						function a_.firePrompt(bl)
							if _tf(bl) ~= "Instance" then
								return _F
							end
							local bm = bl:IsA("ProximityPrompt") and bl
								or bl:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not bm or not bm.Enabled then
								return _F
							end
							local bn = bk("fireproximityprompt")
							if type(bn) == "function" then
								local ok = _pc(bn, bm)
								return ok
							end
							return _F
						end
						function a_.fireClick(bl)
							if _tf(bl) ~= "Instance" then
								return _F
							end
							local cd = bl:IsA("ClickDetector") and bl or bl:FindFirstChildWhichIsA("ClickDetector", _T)
							if not cd then
								return _F
							end
							local bm = bk("fireclickdetector")
							if type(bm) == "function" then
								local ok = _pc(bm, cd)
								return ok
							end
							return _F
						end
						function a_.getCharacter()
							if type(aP.getCharacter) == "function" then
								return aP.getCharacter()
							end
							return a5 and a5.Character or nil
						end
						function a_.getHumanoid()
							if type(aP.getHumanoid) == "function" then
								return aP.getHumanoid()
							end
							local bl = a_.getCharacter()
							if not bl then
								return nil
							end
							return bl:FindFirstChildOfClass("Humanoid") or bl:FindFirstChild("Humanoid")
						end
						function a_.getRoot()
							if type(aP.getRoot) == "function" then
								return aP.getRoot()
							end
							local bl = a_.getCharacter()
							if not bl then
								return nil
							end
							return bl:FindFirstChild("HumanoidRootPart") or bl.PrimaryPart
						end
						function a_.isAlive()
							local bl = a_.getHumanoid()
							local bm = a_.getRoot()
							return bl ~= nil and bl.Health > 0 and bm ~= nil and bm.Parent ~= nil
						end
						function a_.getPos()
							local bl = a_.getRoot()
							return bl and bl.Position or nil
						end
						function a_.flatDistance(a, b)
							if not a or not b then
								return math.huge
							end
							return _vn(a.X - b.X, 0, a.Z - b.Z).Magnitude
						end
						function a_.dist3D(a, b)
							if not a or not b then
								return math.huge
							end
							return (a - b).Magnitude
						end
						function a_.getNodePart(bl)
							if _tf(bl) ~= "Instance" then
								return nil
							end
							if bl:IsA("BasePart") then
								return bl
							end
							local bm = bl:FindFirstChild("Node")
							if bm and bm:IsA("BasePart") then
								return bm
							end
							local bn = bl:FindFirstChild("Crystal Guardian", _T)
							if bn and bn:IsA("BasePart") then
								return bn
							end
							if bl:IsA("Model") then
								if bl.PrimaryPart then
									return bl.PrimaryPart
								end
								local bo = bl:FindFirstChild("HumanoidRootPart")
								if bo and bo:IsA("BasePart") then
									return bo
								end
							end
							return bl:FindFirstChildWhichIsA("BasePart", _T)
						end
						function a_.getNodeCFrame(bl)
							if _tf(bl) ~= "Instance" then
								return nil
							end
							local bm = a_.getNodePart(bl)
							if bm then
								return bm.CFrame
							end
							if bl:IsA("Model") then
								local ok, cf = _pc(bl.GetPivot, bl)
								if ok then
									return cf
								end
							end
							return nil
						end
						function a_.posOf(bl)
							local t = _tf(bl)
							if t == "Vector3" then
								return bl
							elseif t == "CFrame" then
								return bl.Position
							elseif t == "Instance" then
								if bl:IsA("BasePart") then
									return bl.Position
								elseif bl:IsA("Attachment") then
									return bl.WorldPosition
								elseif bl:IsA("Model") then
									local bm = a_.getNodePart(bl)
									if bm then
										return bm.Position
									end
									local ok, bn = _pc(bl.GetPivot, bl)
									if ok then
										return bn.Position
									end
								end
							end
							return nil
						end
						function a_.nearest(bl, bm, bn, bo)
							bn = bn or a_.getPos()
							if not bn then
								return nil, math.huge
							end
							bm = bm or a_.posOf
							local bq = bo or math.huge
							local br = nil
							for _, bs in _ip(bl) do
								local p = bm(bs)
								if p then
									local d = (p - bn).Magnitude
									if d < bq then
										bq = d
										br = bs
									end
								end
							end
							return br, bq
						end
						function a_.trim(bl)
							if type(bl) ~= "string" then
								return ""
							end
							return bl:match("^%s*(.-)%s*$") or ""
						end
						function a_.splitTokens(bl)
							local bm = {}
							if type(bl) ~= "string" or bl == "" then
								return bm
							end
							for bn in bl:gmatch("[^,;]+") do
								local bo = a_.trim(bn):lower()
								if bo ~= "" then
									_tin(bm, bo)
								end
							end
							return bm
						end
						function a_.onCooldown(bl, bm)
							local bn = os.clock()
							local bo = RT.Cooldowns[bl]
							if bo and bn < bo then
								return _T
							end
							if bm and bm > 0 then
								RT.Cooldowns[bl] = bn + bm
							end
							return _F
						end
						function a_.pruneCooldowns()
							local bl = os.clock()
							for k, bm in _pr(RT.Cooldowns) do
								if bl >= bm then
									RT.Cooldowns[k] = nil
								end
							end
						end
						function a_.isUnderground(bl, bm)
							if not bl or not bm then
								return _F
							end
							if bl.Y < bm.Y - 8 then
								return _T
							end
							return _F
						end
					end
					do
						local bk = "ASTER/Booga/packet_ids.json"
						local bl = "ASTER/Booga/discovered_items.json"
						function ba.getModulesFolder()
							if type(aP.getModulesFolder) == "function" then
								return aP.getModulesFolder()
							end
							return aX and aX:FindFirstChild("Modules") or nil
						end
						function ba.safeRequire(bm)
							if type(aP.safeRequireModule) == "function" then
								return aP.safeRequireModule(bm)
							end
							local bn = ba.getModulesFolder()
							local bo = bn and bn:FindFirstChild(bm)
							if bo and bo:IsA("ModuleScript") then
								local ok, bq = _pc(require, bo)
								if ok then
									return bq
								end
							end
							return nil
						end
						function ba.getByteNetRemote()
							if type(aP.getByteNetRemote) == "function" then
								local bm = aP.getByteNetRemote()
								if bm then
									return bm
								end
							end
							if not aX then
								return nil
							end
							return aX:FindFirstChild("ByteNetReliable") or aX:FindFirstChild("ByteNetReliable", _T)
						end
						function ba.loadCachedPacketIds()
							local bm = a_.safeReadJSON(bk)
							if type(bm) == "table" then
								for k, v in _pr(bm) do
									if type(k) == "string" and type(v) == "number" and v > 0 and v == v then
										RT.Caches.PacketIds[k] = v
									end
								end
							end
							local bn = a_.safeReadJSON(bl)
							if type(bn) == "table" then
								for k, v in _pr(bn) do
									if type(k) == "string" and type(v) == "number" and v > 0 then
										RT.Caches.DiscoveredItemIds[k] = v
									end
								end
							end
						end
						function ba.getPacketId(bm)
							if type(bm) ~= "string" or bm == "" then
								return nil
							end
							if RT.Caches.PacketIds[bm] then
								return RT.Caches.PacketIds[bm]
							end
							if type(aP.getPacketId) == "function" then
								local id = aP.getPacketId(bm)
								if type(id) == "number" and id > 0 then
									RT.Caches.PacketIds[bm] = id
									return id
								end
							end
							local bn = ba.safeRequire("Packets")
							if type(bn) == "table" and type(bn[bm]) == "table" then
								local bo = bn[bm]
								for _, bq in _ip({ "id", "Id", "_id", "packetId", "packetID", "ID" }) do
									local br = bo[bq]
									if type(br) == "number" and br > 0 then
										RT.Caches.PacketIds[bm] = br
										return br
									end
								end
							end
							return nil
						end
						function ba.resolveAnyPacketId(...)
							local n = _sl("#", ...)
							for i = 1, n do
								local bm = _sl(i, ...)
								local bn = ba.getPacketId(bm)
								if bn then
									return bn, bm
								end
							end
							return nil, nil
						end
						function ba.getItemId(bm)
							if type(bm) ~= "string" or bm == "" then
								return nil
							end
							if RT.Caches.DiscoveredItemIds[bm] then
								return RT.Caches.DiscoveredItemIds[bm]
							end
							if type(aP.getItemIdByName) == "function" then
								local id = aP.getItemIdByName(bm)
								if type(id) == "number" and id > 0 then
									RT.Caches.DiscoveredItemIds[bm] = id
									return id
								end
							end
							local bn = ba.safeRequire("ItemIDS")
							if type(bn) == "table" then
								if type(bn[bm]) == "number" then
									RT.Caches.DiscoveredItemIds[bm] = bn[bm]
									return bn[bm]
								end
								local bo = bm:lower()
								for k, v in _pr(bn) do
									if type(k) == "string" and k:lower() == bo and type(v) == "number" then
										RT.Caches.DiscoveredItemIds[bm] = v
										return v
									end
								end
							end
							local bo = ba.safeRequire("ItemData")
							if type(bo) == "table" then
								local bq = bo[bm]
								if type(bq) == "table" then
									local id = bq.id or bq.Id or bq.itemID or bq.ItemID
									if type(id) == "number" and id > 0 then
										RT.Caches.DiscoveredItemIds[bm] = id
										return id
									end
								end
							end
							return nil
						end
						function ba.resolveNodeItemId(bm)
							if type(bm) ~= "string" or bm == "" then
								return 0
							end
							local id = ba.getItemId(bm)
							if id then
								return id
							end
							local bn = a_.trim(bm:gsub(" Node", ""):gsub(" Lode", ""):gsub(" Ore", ""))
							if bn ~= "" and bn ~= bm then
								local bo = ba.getItemId(bn)
								if bo then
									return bo
								end
							end
							return 0
						end
						function ba.getEntityId(bm)
							if _tf(bm) ~= "Instance" then
								return nil
							end
							local bn = RT.Caches.EntityIds[bm]
							if bn then
								return bn
							end
							local bo = bm:GetAttribute("EntityID")
								or bm:GetAttribute("NetworkId")
								or bm:GetAttribute("networkId")
								or bm:GetAttribute("NetworkID")
								or bm:GetAttribute("ID")
								or bm:GetAttribute("Id")
							if type(bo) == "number" and bo > 0 then
								RT.Caches.EntityIds[bm] = bo
								return bo
							elseif type(bo) == "string" then
								local bq = _tn(bo)
								if bq and bq > 0 then
									RT.Caches.EntityIds[bm] = bq
									return bq
								end
							end
							for _, bq in _pr(bm:GetAttributes()) do
								if _tf(bq) == "number" and bq > 1000 then
									RT.Caches.EntityIds[bm] = bq
									return bq
								end
							end
							local bq = bm:FindFirstChildWhichIsA("IntValue", _T)
								or bm:FindFirstChildWhichIsA("NumberValue", _T)
							if bq and type(bq.Value) == "number" and bq.Value > 1000 then
								RT.Caches.EntityIds[bm] = bq.Value
								return bq.Value
							end
							local br = _tn(bm.Name)
							if br and br > 0 then
								RT.Caches.EntityIds[bm] = br
								return br
							end
							return nil
						end
						function ba.sendSingle(bm)
							if type(aP.sendSinglePacket) == "function" then
								if aP.sendSinglePacket(bm) then
									return _T
								end
							end
							local bn = ba.getByteNetRemote()
							local bo = ba.getPacketId(bm)
							if bn and bo then
								local bq = buffer.create(2)
								buffer.writeu8(bq, 0, 0)
								buffer.writeu8(bq, 1, bo)
								a6("ByteNet:" .. bm, bn.FireServer, bn, bq)
								return _T
							end
							return _F
						end
						function ba.fireClientSwing()
							return ba.sendSingle("ClientSwing")
						end
						function ba.fireSwingToolPackedMultiHit(bm, bn)
							bn = bn or {}
							if type(bm) ~= "table" or #bm == 0 then
								return _F
							end
							local bo = _mc(_tn(bn.maxTargets) or 1, 1, 9)
							local bq = {}
							for _, id in _ip(bm) do
								local n = _mf(_tn(id) or 0)
								if n > 0 then
									_tin(bq, n)
									if #bq >= bo then
										break
									end
								end
							end
							if #bq == 0 then
								return _F
							end
							local br = ba.safeRequire("Packets")
							if
								type(br) == "table"
								and type(br.SwingTool) == "table"
								and type(br.SwingTool.send) == "function"
							then
								local ok = a6("Packet:SwingTool", br.SwingTool.send, bq)
								if ok then
									return _T
								end
							end
							local bs = ba.getByteNetRemote()
							local bt = ba.getPacketId("SwingTool")
							if bs and bt then
								local bu = #bq
								local bw = buffer.create(4 + bu * 4)
								buffer.writeu8(bw, 0, 0)
								buffer.writeu8(bw, 1, bt)
								buffer.writeu16(bw, 2, bu)
								for by, bz in _ip(bq) do
									buffer.writeu32(bw, 4 + (by - 1) * 4, bz)
								end
								a6("ByteNet:SwingToolMulti", bs.FireServer, bs, bw)
								return _T
							end
							return ba.fireClientSwing()
						end
						function ba.fireSwingToolSingle(bm, bn)
							bn = bn or {}
							if type(bm) ~= "table" or #bm == 0 then
								return _F
							end
							local bo = _mc(_tn(bn.maxPerPacket) or 1, 1, 9)
							local bq = ba.getByteNetRemote()
							local br = ba.getPacketId("SwingTool")
							if bq and br then
								local bs = 0
								for _, id in _ip(bm) do
									local n = _mf(_tn(id) or 0)
									if n > 0 then
										local bt = buffer.create(8)
										buffer.writeu8(bt, 0, 0)
										buffer.writeu8(bt, 1, br)
										buffer.writeu16(bt, 2, 1)
										buffer.writeu32(bt, 4, n)
										a6("ByteNet:SwingToolSingle", bq.FireServer, bq, bt)
										bs += 1
										if bs >= bo then
											break
										end
									end
								end
								return bs > 0
							end
							return ba.fireClientSwing()
						end
						function ba.firePickup(bm)
							local bn = _mf(_tn(bm) or 0)
							if bn <= 0 then
								return _F
							end
							local bo = ba.safeRequire("Packets")
							if
								type(bo) == "table"
								and type(bo.Pickup) == "table"
								and type(bo.Pickup.send) == "function"
							then
								local ok = a6("Packet:Pickup", bo.Pickup.send, bn)
								if ok then
									return _T
								end
							end
							local bq = ba.getByteNetRemote()
							local br = ba.getPacketId("Pickup")
							if bq and br then
								local bs = buffer.create(6)
								buffer.writeu8(bs, 0, 0)
								buffer.writeu8(bs, 1, br)
								buffer.writeu32(bs, 2, bn)
								a6("ByteNet:Pickup", bq.FireServer, bq, bs)
								return _T
							end
							return _F
						end
						function ba.fireInteractStructure(bm, bn)
							local bo = _mf(_tn(bm) or 0)
							local bq = _mf(_tn(bn) or 0)
							if bo <= 0 then
								return _F
							end
							local br = ba.safeRequire("Packets")
							if
								type(br) == "table"
								and type(br.InteractStructure) == "table"
								and type(br.InteractStructure.send) == "function"
							then
								local ok = a6(
									"Packet:InteractStructure",
									br.InteractStructure.send,
									{ entityID = bo, itemID = bq }
								)
								if ok then
									return _T
								end
							end
							local bs = ba.getByteNetRemote()
							local bt = ba.getPacketId("InteractStructure")
							if bs and bt then
								local bu = buffer.create(8)
								buffer.writeu8(bu, 0, 0)
								buffer.writeu8(bu, 1, bt)
								buffer.writeu32(bu, 2, bo)
								buffer.writeu16(bu, 6, _mx(0, bq))
								a6("ByteNet:InteractStructure", bs.FireServer, bs, bu)
								return _T
							end
							return _F
						end
						function ba.fireUseBagItem(bm, bn)
							local bo = ba.getItemId(bm)
							if not bo then
								if type(aP.sendUseBagItem) == "function" then
									return aP.sendUseBagItem(bm)
								end
								return _F
							end
							local bq = _mx(1, _mf(_tn(bn) or 1))
							local br = ba.getByteNetRemote()
							local bs = ba.getPacketId("UseBagItem")
							if br and bs then
								local bt = buffer.create(8)
								buffer.writeu8(bt, 0, 0)
								buffer.writeu8(bt, 1, bs)
								buffer.writeu32(bt, 2, bq)
								buffer.writeu16(bt, 6, bo)
								a6("ByteNet:UseBagItem", br.FireServer, br, bt)
								return _T
							end
							if type(aP.sendUseBagItem) == "function" then
								return aP.sendUseBagItem(bm)
							end
							return _F
						end
						function ba.fireEquipSlot(bm)
							local bn = _mf(_tn(bm) or 0)
							if bn <= 0 then
								return _F
							end
							local bo = ba.resolveAnyPacketId("EquipTool", "EquipItem", "SelectTool", "UseTool")
							local bq = ba.getByteNetRemote()
							if bq and bo then
								local br = buffer.create(4)
								buffer.writeu8(br, 0, 0)
								buffer.writeu8(br, 1, bo)
								buffer.writeu16(br, 2, bn)
								a6("ByteNet:EquipSlot", bq.FireServer, bq, br)
								return _T
							end
							return _F
						end
					end
					do
						local bk = {
							Resources = {
								names = { "Resources", "ResourceNodes", "Nodes" },
								cacheKey = "Resources",
								stampKey = "ResourceScanAt",
								ttl = 1.5,
							},
							Critters = {
								names = { "Critters", "Mobs", "Animals" },
								cacheKey = "Critters",
								stampKey = "CritterScanAt",
								ttl = 1.2,
							},
							Crops = { names = { "Crops", "Plants" }, cacheKey = "Crops", stampKey = "CropScanAt", ttl = 1.5 },
							Deployables = {
								names = { "Deployables", "Structures", "Buildings" },
								cacheKey = "Deployables",
								stampKey = "DeployableScanAt",
								ttl = 2.0,
							},
							Items = { names = { "Items" }, cacheKey = nil, stampKey = nil, ttl = 1.0 },
							DroppedItems = { names = { "DroppedItems", "Drops" }, cacheKey = nil, stampKey = nil, ttl = 1.0 },
						}
						local function bl(bm)
							local bn = RT.FolderWatchers[bm]
							if bn then
								if bn.added then
									_pc(bn.added.Disconnect, bn.added)
								end
								if bn.removed then
									_pc(bn.removed.Disconnect, bn.removed)
								end
								RT.FolderWatchers[bm] = nil
							end
						end
						local function bm(bn, bo, bq)
							bl(bn)
							if not bo then
								return
							end
							local br = bo.ChildAdded:Connect(function()
								if bq then
									RT.Caches[bq] = 0
								end
								if bn == "Deployables" then
									RT.Caches.PlantBoxScanAt = 0
								end
							end)
							local bs = bo.ChildRemoved:Connect(function()
								if bq then
									RT.Caches[bq] = 0
								end
								if bn == "Deployables" then
									RT.Caches.PlantBoxScanAt = 0
								end
							end)
							RT.FolderWatchers[bn] = { added = br, removed = bs }
							_tin(RT.ModuleConns, br)
							_tin(RT.ModuleConns, bs)
						end
						function bc.getFolder(bn)
							local bo = RT.Folders[bn]
							if bo and bo.Parent then
								return bo
							end
							local bq = bk[bn]
							if not bq or not a4 then
								return nil
							end
							local br = nil
							for _, nm in _ip(bq.names) do
								local bs = a4:FindFirstChild(nm)
								if bs then
									br = bs
									break
								end
							end
							if br ~= bo then
								RT.Folders[bn] = br
								if bq.stampKey then
									RT.Caches[bq.stampKey] = 0
								end
								bm(bn, br, bq.stampKey)
							end
							return br
						end
						function bc.getResourcesFolder()
							return bc.getFolder("Resources")
						end
						function bc.getCrittersFolder()
							return bc.getFolder("Critters")
						end
						function bc.getCropsFolder()
							return bc.getFolder("Crops")
						end
						function bc.getDeployablesFolder()
							return bc.getFolder("Deployables")
						end
						function bc.getItemsFolder()
							return bc.getFolder("Items")
						end
						function bc.getDroppedItemsFolder()
							return bc.getFolder("DroppedItems")
						end
						function bc.collectFolderEntries(bn)
							local bo = bk[bn]
							local bq = bc.getFolder(bn)
							if not bo or not bo.cacheKey then
								return bq and bq:GetChildren() or {}
							end
							local br = os.clock()
							local bs = RT.Caches[bo.stampKey] or 0
							local bt = RT.Caches[bo.cacheKey]
							if br - bs < bo.ttl and #bt > 0 then
								return bt
							end
							table.clear(bt)
							if bq then
								for _, bu in _ip(bq:GetChildren()) do
									if bu and bu.Parent then
										_tin(bt, bu)
									end
								end
							end
							RT.Caches[bo.stampKey] = br
							return bt
						end
						function bc.invalidateAll()
							RT.Caches.ResourceScanAt = 0
							RT.Caches.CritterScanAt = 0
							RT.Caches.CropScanAt = 0
							RT.Caches.DeployableScanAt = 0
							RT.Caches.PlantBoxScanAt = 0
						end
					end
					do
						local bk = {
							{
								category = "Boss",
								toolKind = "Pickaxe",
								priority = 100,
								flag = "AutoBossNodeEnabled",
								keywords = {
									"crystal guardian",
									"queen ant",
									"shelly spirit",
									"shelly",
									"banto",
									"god",
									"boss",
									"krampus",
								},
							},
							{
								category = "Holiday",
								toolKind = "Pickaxe",
								priority = 92,
								flag = "NodeTargetHoliday",
								keywords = {
									"present",
									"gift",
									"candy",
									"gingerbread",
									"ornament",
									"christmas",
									"holiday",
									"snow",
									"frost",
									"santa",
									"elf",
								},
							},
							{
								category = "Crystal",
								toolKind = "Pickaxe",
								priority = 90,
								flag = "NodeTargetCrystal",
								keywords = { "crystal meteor", "meteor core", "crystal lode", "crystal node", "crystal" },
							},
							{
								category = "Gold",
								toolKind = "Pickaxe",
								priority = 85,
								flag = "NodeTargetGold",
								keywords = { "gold node", "gold lode", "gold ore", "raw gold", "gold" },
							},
							{
								category = "Emerald",
								toolKind = "Pickaxe",
								priority = 80,
								flag = "NodeTargetEmerald",
								keywords = { "emerald node", "emerald lode", "emerald" },
							},
							{
								category = "Ice",
								toolKind = "Pickaxe",
								priority = 72,
								flag = "NodeTargetIce",
								keywords = { "ice node", "iceberg", "glacier", "frozen", "ice" },
							},
							{
								category = "Iron",
								toolKind = "Pickaxe",
								priority = 65,
								flag = "NodeTargetIron",
								keywords = { "iron node", "iron ore", "iron" },
							},
							{
								category = "Coal",
								toolKind = "Pickaxe",
								priority = 60,
								flag = "NodeTargetCoal",
								keywords = { "coal node", "coal" },
							},
							{
								category = "Trees",
								toolKind = "Axe",
								priority = 50,
								flag = "NodeTargetTrees",
								keywords = {
									"ancient tree",
									"pine",
									"spruce",
									"dead tree",
									"tree",
									"log",
									"palm",
									"oak",
									"wood",
								},
							},
							{
								category = "Bushes",
								toolKind = "Any",
								priority = 45,
								flag = "NodeTargetBushes",
								keywords = {
									"bush",
									"bloodfruit",
									"bluefruit",
									"berry",
									"lemon",
									"strawberry",
									"apple",
									"jelly",
								},
							},
							{
								category = "Stone",
								toolKind = "Pickaxe",
								priority = 30,
								flag = "NodeTargetStone",
								keywords = { "stone", "rock", "boulder", "sand mound", "sand" },
							},
						}
						local bl = {
							"plant box",
							"chest",
							"campfire",
							"coin press",
							"totem",
							"hut",
							"wall",
							"gate",
							"bridge",
							"bed",
							"ballista",
						}
						function bd.isExcludedStructureName(bm)
							for _, ex in _ip(bl) do
								if bm:find(ex, 1, _T) then
									return _T
								end
							end
							return _F
						end
						function bd.classifyNode(bm)
							if _tf(bm) ~= "Instance" then
								return nil
							end
							local bn = bm.Name or ""
							local bo = bn:lower()
							if bd.isExcludedStructureName(bo) then
								return nil
							end
							for _, bq in _ip(bk) do
								for _, kw in _ip(bq.keywords) do
									if bo:find(kw, 1, _T) then
										return {
											category = bq.category,
											toolKind = bq.toolKind,
											priority = bq.priority,
											flag = bq.flag,
											name = bn,
											lowerName = bo,
										}
									end
								end
							end
							if
								bm:GetAttribute("Health") ~= nil
								or bm:FindFirstChild("Health")
								or bm:FindFirstChild("Node")
							then
								return {
									category = "Other",
									toolKind = "Pickaxe",
									priority = 20,
									flag = "NodeTargetStone",
									name = bn,
									lowerName = bo,
								}
							end
							return nil
						end
						function bd.isNodeAlive(bm)
							if _tf(bm) ~= "Instance" or not bm.Parent then
								return _F
							end
							if a7("NodeSkipDepleted", _T) then
								local bn = bm:GetAttribute("Health")
								if type(bn) == "number" and bn <= 0 then
									return _F
								end
								local bo = bm:FindFirstChild("Health")
								if bo and (bo:IsA("NumberValue") or bo:IsA("IntValue")) and bo.Value <= 0 then
									return _F
								end
								local bq = a_.getNodePart(bm)
								if not bq or not bq.Parent then
									return _F
								end
								if bq.Size.Magnitude < 0.01 then
									return _F
								end
								if bq.Transparency >= 0.99 and not bm.Name:lower():find("ice", 1, _T) then
									return _F
								end
							end
							return _T
						end
						function bd.matchesCategory(bm, bn)
							if not bm then
								return _F
							end
							if bn then
								if type(bn) == "string" then
									return bm.category == bn
								elseif type(bn) == "table" then
									return bn[bm.category] == _T
								end
							end
							if bm.flag and not a7(bm.flag, _T) then
								return _F
							end
							return _T
						end
						function bd.matchesNameQuery(bm, bn)
							local bo = a_.splitTokens(bn or a7("NodeNameFilter", ""))
							if #bo == 0 then
								return _T
							end
							for _, bq in _ip(bo) do
								if bm.lowerName:find(bq, 1, _T) then
									return _T
								end
							end
							return _F
						end
						function bd.computeNodeScore(bm, bn, bo)
							if bo == "Nearest First" then
								return bm
							elseif bo == "Holiday > Gold > Crystal" then
								local bq = 0
								if bn.category == "Holiday" then
									bq = 80
								elseif bn.category == "Gold" then
									bq = 65
								elseif bn.category == "Crystal" then
									bq = 55
								elseif bn.category == "Boss" then
									bq = 90
								else
									bq = bn.priority * 0.4
								end
								return bm - bq
							else
								return bm - (bn.priority * 0.55)
							end
						end
						function bd.scanNodes(bm, bn)
							bn = bn or {}
							local bo = a_.getRoot()
							if not bo then
								return {}
							end
							local bq = bo.Position
							local br = _tn(bm) or _tn(a7("ResourceRange", 30)) or 30
							local bs = a7("NodeSkipUnderground", _T)
							local bt = bn.priorityMode or a7("NodePriorityMode", "Value Priority")
							local bu = bn.nameFilter
							local bw = bn.categoryOverride
							local by = {}
							local bz = {}
							local function bA(bB)
								if not bB or by[bB] or not bB.Parent then
									return
								end
								by[bB] = _T
								local bC = bd.classifyNode(bB)
								if not bC then
									return
								end
								if not bd.matchesCategory(bC, bw) then
									return
								end
								if not bd.matchesNameQuery(bC, bu) then
									return
								end
								if not bd.isNodeAlive(bB) then
									return
								end
								local bD = a_.getNodePart(bB)
								if not bD then
									return
								end
								local bE = bD.Position
								local bF = (bE - bq).Magnitude
								if bF > br then
									return
								end
								if bs and a_.isUnderground(bE, bq) then
									return
								end
								local bG = ba.getEntityId(bB)
								_tin(
									bz,
									{
										inst = bB,
										part = bD,
										pos = bE,
										cframe = bD.CFrame,
										dist = bF,
										info = bC,
										entityId = bG,
										score = bd.computeNodeScore(bF, bC, bt),
									}
								)
							end
							for _, bB in _ip(bc.collectFolderEntries("Resources")) do
								bA(bB)
							end
							if a4 then
								for _, bB in _ip(a4:GetChildren()) do
									if
										bB ~= RT.Folders.Resources
										and bB ~= RT.Folders.Critters
										and bB ~= RT.Folders.Crops
										and bB ~= RT.Folders.Deployables
									then
										bA(bB)
									end
								end
							end
							table.sort(bz, function(a, b)
								if _ma(a.score - b.score) > 0.01 then
									return a.score < b.score
								end
								return a.dist < b.dist
							end)
							return bz
						end
					end
					do
						local bk = {
							"God Pick",
							"Crystal Pick",
							"Emerald Pick",
							"Magnetite Pick",
							"Adurite Pick",
							"Steel Pick",
							"Iron Pick",
							"Stone Pick",
							"Wood Pick",
							"Rock",
						}
						local bl = {
							"God Axe",
							"Crystal Axe",
							"Emerald Axe",
							"Magnetite Axe",
							"Adurite Axe",
							"Steel Axe",
							"Iron Axe",
							"Stone Axe",
							"Wood Axe",
						}
						local bm = {
							"God Hoe",
							"Crystal Hoe",
							"Adurite Hoe",
							"Steel Hoe",
							"Iron Hoe",
							"Stone Hoe",
							"Wood Hoe",
						}
						function be.getPlayerToolsFolder()
							if not a4 or not a5 then
								return nil
							end
							local bn = a4:FindFirstChild("Players")
							local me = bn and bn:FindFirstChild(a5.Name)
							return me and me:FindFirstChild("Tools") or nil
						end
						function be.isToolEquipped(bn)
							if type(bn) ~= "string" or bn == "" then
								return _F
							end
							local bo = a_.getCharacter()
							if bo and bo:FindFirstChild(bn) then
								return _T
							end
							local bq = be.getPlayerToolsFolder()
							if bq and bq:FindFirstChild(bn) then
								return _T
							end
							return _F
						end
						function be.getEquippedToolName()
							local bn = a_.getCharacter()
							if bn then
								local t = bn:FindFirstChildOfClass("Tool")
								if t then
									return t.Name
								end
							end
							local bo = be.getPlayerToolsFolder()
							if bo then
								for _, ch in _ip(bo:GetChildren()) do
									return ch.Name
								end
							end
							return nil
						end
						function be.findToolSlotInGui(bn)
							if not a5 then
								return nil
							end
							local pg = a5:FindFirstChildOfClass("PlayerGui")
							if not pg then
								return nil
							end
							local bo = pg:FindFirstChild("MainGui")
							if not bo then
								return nil
							end
							local bq = bo:FindFirstChild("Hotbar", _T) or bo:FindFirstChild("Toolbar", _T)
							if not bq then
								return nil
							end
							for _, br in _ip(bq:GetDescendants()) do
								if br:IsA("TextLabel") and br.Text == bn then
									local bs = br.Parent
									if bs then
										local bt = _tn(bs.Name) or _tn(bs:GetAttribute("Slot"))
										if bt and bt > 0 then
											return bt
										end
									end
								end
							end
							return nil
						end
						function be.hasToolAvailable(bn)
							if be.isToolEquipped(bn) then
								return _T
							end
							local bp = a5 and a5:FindFirstChildOfClass("Backpack")
							if bp and bp:FindFirstChild(bn) then
								return _T
							end
							if be.findToolSlotInGui(bn) then
								return _T
							end
							return _F
						end
						function be.equipTool(bn)
							if type(bn) ~= "string" or bn == "" then
								return _F
							end
							if be.isToolEquipped(bn) then
								RT.Stats.LastEquipTool = bn
								return _T
							end
							local bo = os.clock()
							if bo - RT.Timing.LastEquipAt < 0.35 then
								return _F
							end
							RT.Timing.LastEquipAt = bo
							local bp = a5 and a5:FindFirstChildOfClass("Backpack")
							local bq = a_.getHumanoid()
							local br = bp and bp:FindFirstChild(bn)
							if br and br:IsA("Tool") and bq then
								local ok = _pc(bq.EquipTool, bq, br)
								if ok then
									RT.Stats.LastEquipTool = bn
									return _T
								end
							end
							local bs = be.findToolSlotInGui(bn)
							if bs and ba.fireEquipSlot(bs) then
								RT.Stats.LastEquipTool = bn
								return _T
							end
							if ba.fireUseBagItem(bn, 1) then
								RT.Stats.LastEquipTool = bn
								return _T
							end
							return _F
						end
						function be.pickBestTierTool(bn)
							for _, bo in _ip(bn) do
								if be.hasToolAvailable(bo) then
									return bo
								end
							end
							return nil
						end
						function be.ensureToolForCategory(bn, bo)
							if not a7("NodeAutoEquipTool", _T) then
								return _F
							end
							local bq = _ts(a7("FarmTool", "Auto") or "Auto")
							if bq ~= "" and bq ~= "Auto" then
								return be.equipTool(bq)
							end
							if
								bn == "Gold"
								or bn == "Crystal"
								or bn == "Emerald"
								or bn == "Ice"
								or bn == "Iron"
								or bn == "Coal"
								or bn == "Stone"
								or bn == "Holiday"
								or bn == "Boss"
							then
								local br = be.pickBestTierTool(bk)
								if br then
									return be.equipTool(br)
								end
							elseif bn == "Trees" or bo == "Axe" then
								local br = be.pickBestTierTool(bl)
								if br then
									return be.equipTool(br)
								end
								local bs = be.pickBestTierTool(bk)
								if bs then
									return be.equipTool(bs)
								end
							elseif bn == "Bushes" then
								local br = _ts(a7("GoldHoeType", "Wood Hoe") or "Wood Hoe")
								if be.hasToolAvailable(br) then
									return be.equipTool(br)
								end
								local bs = be.pickBestTierTool(bm)
								if bs then
									return be.equipTool(bs)
								end
							end
							return _F
						end
						function be.playLegitSwingAnim()
							if not a7("UseLegitSwingAnim", _F) then
								return
							end
							local bn = os.clock()
							if bn - RT.Timing.LastAnimAt < 0.35 then
								return
							end
							RT.Timing.LastAnimAt = bn
							local bo = a_.getCharacter()
							local bq = bo and bo:FindFirstChildOfClass("Tool")
							if bq then
								_pc(bq.Activate, bq)
							end
						end
						function be.dispatchNodeSwing(bn, bo)
							bo = bo or {}
							if type(bn) ~= "table" or #bn == 0 then
								return _F
							end
							local bq = a_.getRoot()
							if not bq then
								return _F
							end
							local br = bn[1]
							if br and br.info then
								be.ensureToolForCategory(br.info.category, br.info.toolKind)
								RT.Stats.LastTargetName = br.info.name or "Node"
							end
							if a7("FaceEnemyEnabled", _F) and br and br.pos then
								local bs = _vn(br.pos.X, bq.Position.Y, br.pos.Z)
								if (bs - bq.Position).Magnitude > 0.25 then
									bq.CFrame = _CF.lookAt(bq.Position, bs)
								end
							end
							local bs = _mc(_tn(bo.maxTargets) or _tn(a7("ResourceTargetCount", 3)) or 3, 1, 9)
							local bt = {}
							for _, bu in _ip(bn) do
								local bw = bu.entityId or ba.getEntityId(bu.inst)
								if bw and bw > 0 then
									_tin(bt, bw)
									if #bt >= bs then
										break
									end
								end
							end
							local bu = _ts(a7("ResourceAuraMode", "SwingHit") or "SwingHit")
							local bw = a7("ResourceSwingPackedMultiHit", _T)
							local by = _F
							if #bt > 0 then
								if bw then
									by = ba.fireSwingToolPackedMultiHit(bt, { maxTargets = bs })
								else
									by = ba.fireSwingToolSingle(bt, { maxPerPacket = bs })
								end
							end
							if bu == "SwingHit" then
								local bz = a_.getCharacter()
								local bA = bz and bz:FindFirstChildOfClass("Tool")
								if bA then
									_pc(bA.Activate, bA)
								end
								if ba.fireClientSwing() then
									by = _T
								end
							end
							be.playLegitSwingAnim()
							if by then
								RT.Stats.NodesSwung += 1
								if br and br.info then
									if br.info.category == "Gold" then
										RT.Stats.GoldSwung += 1
									elseif br.info.category == "Crystal" then
										RT.Stats.CrystalSwung += 1
									elseif br.info.category == "Holiday" then
										RT.Stats.HolidaySwung += 1
									end
								end
							end
							return by
						end
					end
					do
						local bk = "ASTERTween/GoldCircuit.json"
						local function bl()
							table.clear(RT.Circuit.NoclipParts)
							local bm = a_.getCharacter()
							if not bm then
								return
							end
							for _, d in _ip(bm:GetDescendants()) do
								if d:IsA("BasePart") then
									RT.Circuit.NoclipParts[d] = d.CanCollide
								end
							end
						end
						function bf.setCircuitNoclip(bm)
							if bm then
								if not RT.Circuit.NoclipActive then
									bl()
									RT.Circuit.NoclipActive = _T
								end
								local bn = a_.getCharacter()
								if bn then
									for _, d in _ip(bn:GetDescendants()) do
										if d:IsA("BasePart") then
											if RT.Circuit.NoclipParts[d] == nil then
												RT.Circuit.NoclipParts[d] = d.CanCollide
											end
											d.CanCollide = _F
										end
									end
								end
							elseif RT.Circuit.NoclipActive then
								for bn, bo in _pr(RT.Circuit.NoclipParts) do
									if _tf(bn) == "Instance" and bn.Parent and bn:IsA("BasePart") then
										bn.CanCollide = bo
									end
								end
								table.clear(RT.Circuit.NoclipParts)
								RT.Circuit.NoclipActive = _F
							end
						end
						function bf.clearCircuitPhysics()
							if RT.Circuit.BodyVelocity then
								_pc(RT.Circuit.BodyVelocity.Destroy, RT.Circuit.BodyVelocity)
								RT.Circuit.BodyVelocity = nil
							end
							if RT.Circuit.BodyGyro then
								_pc(RT.Circuit.BodyGyro.Destroy, RT.Circuit.BodyGyro)
								RT.Circuit.BodyGyro = nil
							end
							local bm = a_.getRoot()
							if bm then
								local bv = bm:FindFirstChild("CircuitBodyVelocity")
								if bv then
									_pc(bv.Destroy, bv)
								end
								local bg = bm:FindFirstChild("CircuitBodyGyro")
								if bg then
									_pc(bg.Destroy, bg)
								end
							end
						end
						function bf.loadCircuitWaypoints()
							local bm = a_.safeReadJSON(bk)
							local bn = {}
							if type(bm) == "table" then
								for _, pt in _ip(bm) do
									if type(pt) == "table" and _tn(pt.x) and _tn(pt.y) and _tn(pt.z) then
										_tin(bn, _vn(_tn(pt.x), _tn(pt.y), _tn(pt.z)))
									end
								end
							end
							RT.Circuit.Waypoints = bn
							RT.Circuit.WaypointIndex = 1
							return bn
						end
						function bf.saveCircuitWaypoints()
							local bm = {}
							for _, v in _ip(RT.Circuit.Waypoints) do
								_tin(bm, { x = v.X, y = v.Y, z = v.Z })
							end
							return a_.safeWriteJSON(bk, bm)
						end
						function bf.addCircuitWaypointHere()
							local bm = a_.getPos()
							if not bm then
								return _F
							end
							_tin(RT.Circuit.Waypoints, bm)
							bf.saveCircuitWaypoints()
							return _T
						end
						function bf.stopGoldCircuit()
							RT.Circuit.Active = _F
							RT.Circuit.CurrentTarget = nil
							bf.clearCircuitPhysics()
							bf.setCircuitNoclip(_F)
						end
						function bf.stepGoldCircuit(bm, dt)
							if not a7("GoldCircuitEnabled", _F) then
								if RT.Circuit.Active or RT.Circuit.NoclipActive then
									bf.stopGoldCircuit()
								end
								return
							end
							if not a_.isAlive() then
								bf.clearCircuitPhysics()
								return
							end
							RT.Circuit.Active = _T
							local bn = a_.getRoot()
							if not bn then
								return
							end
							if a7("GoldNoclip", _F) then
								bf.setCircuitNoclip(_T)
							elseif RT.Circuit.NoclipActive then
								bf.setCircuitNoclip(_F)
							end
							local bo = _tn(a7("TweenRange", 60)) or 60
							local bq = _mx(bo, 120)
							local br = bd.scanNodes(
								bq,
								{
									categoryOverride = { Gold = _T, Crystal = _T, Holiday = _T },
									priorityMode = "Holiday > Gold > Crystal",
								}
							)
							local bs = nil
							local bt = nil
							if #br > 0 then
								bt = br[1]
								bs = bt.pos + _vn(0, 2.5, 0)
								RT.Circuit.CurrentTarget = bt.inst
							elseif #RT.Circuit.Waypoints > 0 then
								if RT.Circuit.WaypointIndex > #RT.Circuit.Waypoints then
									RT.Circuit.WaypointIndex = 1
								end
								bs = RT.Circuit.Waypoints[RT.Circuit.WaypointIndex]
							end
							if not bs then
								bf.clearCircuitPhysics()
								return
							end
							local bu = bs - bn.Position
							local bw = bu.Magnitude
							local by = _mc(_tn(a7("GoldSpeed", 28)) or 28, 8, 120)
							if bw <= 7 then
								bf.clearCircuitPhysics()
								if bt then
									if
										bm - RT.Timing.LastGoldSwingAt >= (_tn(a7("ResourceSwingDelay", 0.16)) or 0.16)
									then
										RT.Timing.LastGoldSwingAt = bm
										be.dispatchNodeSwing(br, { maxTargets = a7("ResourceTargetCount", 3) })
									end
								elseif #RT.Circuit.Waypoints > 0 then
									if bm - RT.Circuit.LastArrivedAt >= 0.45 then
										RT.Circuit.LastArrivedAt = bm
										RT.Circuit.WaypointIndex = (RT.Circuit.WaypointIndex % #RT.Circuit.Waypoints)
											+ 1
									end
								end
								return
							end
							local bv = RT.Circuit.BodyVelocity
							if not bv or bv.Parent ~= bn then
								bf.clearCircuitPhysics()
								bv = _iw("BodyVelocity")
								bv.Name = "CircuitBodyVelocity"
								bv.MaxForce = _vn(1e5, 1e5, 1e5)
								bv.P = 1250
								bv.Parent = bn
								RT.Circuit.BodyVelocity = bv
								local bg = _iw("BodyGyro")
								bg.Name = "CircuitBodyGyro"
								bg.MaxTorque = _vn(1e5, 1e5, 1e5)
								bg.P = 9000
								bg.CFrame = bn.CFrame
								bg.Parent = bn
								RT.Circuit.BodyGyro = bg
							end
							local bz = bu.Unit
							bv.Velocity = bz * by
							if RT.Circuit.BodyGyro and RT.Circuit.BodyGyro.Parent == bn then
								local bA = _vn(bs.X, bn.Position.Y, bs.Z)
								if (bA - bn.Position).Magnitude > 0.3 then
									RT.Circuit.BodyGyro.CFrame = _CF.lookAt(bn.Position, bA)
								end
							end
						end
						function bf.stepNodeFarming(bm)
							if not a_.isAlive() then
								return
							end
							local bn = _mc(_tn(a7("ResourceSwingDelay", 0.16)) or 0.16, 0.05, 1.5)
							local bo = _tn(a7("ResourceRange", 30)) or 30
							local bq = _tn(a7("ResourceTargetCount", 3)) or 3
							if a7("AutoBossNodeEnabled", _F) then
								if bm - RT.Timing.LastBossSwingAt >= bn then
									local br = bd.scanNodes(
										_mx(bo, 36),
										{ categoryOverride = { Boss = _T, Crystal = _T }, priorityMode = "Value Priority" }
									)
									if #br > 0 and br[1].info.category == "Boss" then
										RT.Timing.LastBossSwingAt = bm
										if be.dispatchNodeSwing(br, { maxTargets = bq }) then
											RT.Stats.BossesHit += 1
										end
										return
									end
								end
							end
							if a7("GoldNodeAuraEnabled", _F) and bm - RT.Timing.LastGoldSwingAt >= bn then
								local br = bd.scanNodes(bo, { categoryOverride = { Gold = _T } })
								if #br > 0 then
									RT.Timing.LastGoldSwingAt = bm
									be.dispatchNodeSwing(br, { maxTargets = bq })
									return
								end
							end
							if a7("IceAuraEnabled", _F) and bm - RT.Timing.LastIceSwingAt >= bn then
								local br = bd.scanNodes(bo, { categoryOverride = { Ice = _T, Crystal = _T } })
								if #br > 0 then
									RT.Timing.LastIceSwingAt = bm
									be.dispatchNodeSwing(br, { maxTargets = bq })
									return
								end
							end
							if a7("ResourceAuraEnabled", _F) and bm - RT.Timing.LastNodeSwingAt >= bn then
								local br = bd.scanNodes(bo)
								if #br > 0 then
									RT.Timing.LastNodeSwingAt = bm
									be.dispatchNodeSwing(br, { maxTargets = bq })
								end
							end
						end
					end
					do
						local function bk(bl)
							if type(bl) ~= "string" then
								return _F
							end
							local bm = bl:lower()
							return bm == "plant box" or bm == "plantbox" or bm:find("plant box", 1, _T) ~= nil
						end
						function bh.getPlantBoxesCached()
							local bl = os.clock()
							if
								a7("CachePlantBoxes", _T)
								and bl - RT.Caches.PlantBoxScanAt < 1.5
								and #RT.Caches.PlantBoxes > 0
							then
								return RT.Caches.PlantBoxes
							end
							table.clear(RT.Caches.PlantBoxes)
							local bm = {}
							for _, bn in _ip(bc.collectFolderEntries("Deployables")) do
								if bn and bn.Parent and bk(bn.Name) and not bm[bn] then
									bm[bn] = _T
									_tin(RT.Caches.PlantBoxes, bn)
								end
							end
							if #RT.Caches.PlantBoxes == 0 and a4 then
								for _, bn in _ip(a4:GetChildren()) do
									if bn and bn.Parent and bk(bn.Name) and not bm[bn] then
										bm[bn] = _T
										_tin(RT.Caches.PlantBoxes, bn)
									end
								end
							end
							RT.Caches.PlantBoxScanAt = bl
							return RT.Caches.PlantBoxes
						end
						function bh.isPlantBoxEmpty(bl)
							if _tf(bl) ~= "Instance" or not bl.Parent then
								return _F
							end
							if bl:GetAttribute("HasPlant") == _T or bl:GetAttribute("Planted") == _T then
								return _F
							end
							for _, ch in _ip(bl:GetChildren()) do
								local bm = ch.Name:lower()
								if
									bm:find("crop")
									or bm:find("fruit")
									or bm:find("bush")
									or bm:find("plant")
									or bm:find("seed")
								then
									if not bm:find("box") then
										return _F
									end
								end
							end
							return _T
						end
						function bh.removeBodyVelocity(bl)
							local r = bl or a_.getRoot()
							if RT.PlantMove.BodyVelocity then
								_pc(RT.PlantMove.BodyVelocity.Destroy, RT.PlantMove.BodyVelocity)
								RT.PlantMove.BodyVelocity = nil
							end
							if RT.PlantMove.BodyGyro then
								_pc(RT.PlantMove.BodyGyro.Destroy, RT.PlantMove.BodyGyro)
								RT.PlantMove.BodyGyro = nil
							end
							if r then
								local bv = r:FindFirstChild("PlantBodyVelocity")
								if bv then
									_pc(bv.Destroy, bv)
								end
								local bg = r:FindFirstChild("PlantBodyGyro")
								if bg then
									_pc(bg.Destroy, bg)
								end
							end
						end
						function bh.removeAlign()
							if RT.PlantMove.AlignPosition then
								_pc(RT.PlantMove.AlignPosition.Destroy, RT.PlantMove.AlignPosition)
								RT.PlantMove.AlignPosition = nil
							end
							if RT.PlantMove.Attachment0 then
								_pc(RT.PlantMove.Attachment0.Destroy, RT.PlantMove.Attachment0)
								RT.PlantMove.Attachment0 = nil
							end
							if RT.PlantMove.Attachment1 then
								_pc(RT.PlantMove.Attachment1.Destroy, RT.PlantMove.Attachment1)
								RT.PlantMove.Attachment1 = nil
							end
							RT.PlantMove.IsTweening = _F
						end
						function bh.stopMovement()
							bh.removeBodyVelocity()
							bh.removeAlign()
							local bl = a_.getHumanoid()
							if bl and RT.PlantMove.SavedWalkSpeed ~= nil then
								if not a7("WalkSpeedEnabled", _F) then
									bl.WalkSpeed = RT.PlantMove.SavedWalkSpeed
								end
								RT.PlantMove.SavedWalkSpeed = nil
							end
						end
						function bh.moveToward(bl)
							local bm = a_.getRoot()
							local bn = a_.getHumanoid()
							if not bm or not bn or not bl then
								return
							end
							local bo = _mc(_tn(a7("PlantingTweenSpeed", 25)) or 25, 10, 90)
							if RT.PlantMove.SavedWalkSpeed == nil then
								RT.PlantMove.SavedWalkSpeed = bn.WalkSpeed
							end
							if not RT.PlantMove.AlignPosition or RT.PlantMove.AlignPosition.Parent ~= bm then
								bh.removeAlign()
								local a0 = _iw("Attachment")
								a0.Name = "PlantAlignAttachment0"
								a0.Parent = bm
								local a1 = _iw("Attachment")
								a1.Name = "PlantAlignAttachment1"
								a1.WorldPosition = bl
								a1.Parent = a4.Terrain
								local bq = _iw("AlignPosition")
								bq.Name = "PlantAlignPosition"
								bq.Attachment0 = a0
								bq.Attachment1 = a1
								bq.ForceLimitMode = Enum.ForceLimitMode.Magnitude
								bq.MaxForce = 80000
								bq.MaxVelocity = bo
								bq.Responsiveness = 35
								bq.Enabled = _T
								bq.Parent = bm
								RT.PlantMove.Attachment0 = a0
								RT.PlantMove.Attachment1 = a1
								RT.PlantMove.AlignPosition = bq
							end
							RT.PlantMove.Attachment1.WorldPosition = bl + _vn(0, 2.5, 0)
							RT.PlantMove.AlignPosition.MaxVelocity = bo
							RT.PlantMove.AlignPosition.Enabled = _T
							RT.PlantMove.IsTweening = _T
						end
						function bh.getMultiFruits()
							local bl = _ts(a7("MultiPlantFruits", "") or "")
							local bm = a_.splitTokens(bl)
							if #bm == 0 then
								return { _ts(a7("PlantFruit", "Bloodfruit") or "Bloodfruit") }
							end
							local bn = {}
							for _, bo in _ip(bm) do
								local bq = bo:gsub("(%a)([%w_']*)", function(a, b)
									return a:upper() .. b
								end)
								_tin(bn, bq)
							end
							return bn
						end
						function bh.stepPlantAndHarvest(bl)
							local bm = a7("TweenToBush", _F) or a7("TweenToBushAndBox", _F)
							local bn = a7("PlantEnabled", _F)
							local bo = a7("HarvestEnabled", _F)
							if not bm and not bn and not bo then
								if RT.PlantMove.IsTweening then
									bh.stopMovement()
								end
								return
							end
							if bl - RT.Timing.LastPlantExtendAt < 0.22 then
								return
							end
							RT.Timing.LastPlantExtendAt = bl
							local bq = a_.getRoot()
							if not bq then
								return
							end
							local br = _tn(a7("PlantRange", 30)) or 30
							local bs = _tn(a7("HarvestRange", 30)) or 30
							if bn then
								local bt = bh.getPlantBoxesCached()
								local bu = bh.getMultiFruits()
								local bw = 1
								for _, by in _ip(bt) do
									local bz = a_.getNodePart(by)
									if
										bz
										and (bz.Position - bq.Position).Magnitude <= br
										and bh.isPlantBoxEmpty(by)
									then
										if bm or a7("TweenToPlantBox", _F) then
											bh.moveToward(bz.Position)
										end
										local bA = ba.getEntityId(by)
										local bB = bu[bw]
										local bC = ba.getItemId(bB)
										if bA and bC then
											ba.fireInteractStructure(bA, bC)
										else
											a_.firePrompt(by)
											ba.fireUseBagItem(bB, 1)
										end
										bw = (bw % #bu) + 1
									end
								end
							end
							if bo then
								local bt = { bc.collectFolderEntries("Crops") }
								local bu = nil
								local bw = math.huge
								for _, by in _ip(bt) do
									for _, bz in _ip(by) do
										local bA = a_.getNodePart(bz)
										if bA then
											local d = (bA.Position - bq.Position).Magnitude
											if d <= bs then
												a_.firePrompt(bz)
												if bm and d < bw then
													bw = d
													bu = bA.Position
												end
											end
										end
									end
								end
								if bm and bu then
									bh.moveToward(bu)
								elseif RT.PlantMove.IsTweening and not bn then
									bh.stopMovement()
								end
							elseif RT.PlantMove.IsTweening and not bn then
								bh.stopMovement()
							end
						end
					end
					do
						local bk = {
							"coin",
							"gold",
							"crystal",
							"emerald",
							"essence",
							"present",
							"gift",
							"candy",
							"bloodfruit",
							"jelly",
						}
						function bi.isCoinOrPriorityDrop(bl)
							local bm = (bl.Name or ""):lower()
							for _, kw in _ip(bk) do
								if bm:find(kw, 1, _T) then
									return _T
								end
							end
							return _F
						end
						function bi.matchesPickupFilter(bl)
							local bm = a_.trim(_ts(a7("PickupFilterQuery", "") or ""))
							if bm == "" then
								return _T
							end
							local bn = (bl.Name or ""):lower()
							for _, bo in _ip(a_.splitTokens(bm)) do
								if bn:find(bo, 1, _T) then
									return _T
								end
							end
							return _F
						end
						function bi.collectNearbyDrops(bl)
							if not a7("AutoPickupEnabled", _F) then
								return
							end
							local bm = _mx(0.05, _tn(a7("PickupDelay", 0.15)) or 0.15)
							if bl - RT.Timing.LastDropCollectAt < bm then
								return
							end
							local bn = a_.getRoot()
							if not bn then
								return
							end
							RT.Timing.LastDropCollectAt = bl
							local bo = _tn(a7("PickupRange", 28)) or 28
							local bq = _mc(_tn(a7("PickupBatchSize", 6)) or 6, 1, 20)
							local br = a7("PickupCoinsPriority", _T)
							local bs = {}
							local bt = {}
							local function bu(bw)
								if not bw or bt[bw] or not bw.Parent then
									return
								end
								bt[bw] = _T
								local by = bw:FindFirstChild("Pickup") ~= nil
									or bw:FindFirstChildWhichIsA("ProximityPrompt", _T) ~= nil
									or bw:GetAttribute("EntityID") ~= nil
									or bw:GetAttribute("NetworkId") ~= nil
									or (bw.Parent == RT.Folders.Items or bw.Parent == RT.Folders.DroppedItems)
								if not by then
									return
								end
								if not bi.matchesPickupFilter(bw) then
									return
								end
								local bz = a_.getNodePart(bw)
								if not bz then
									return
								end
								local d = (bz.Position - bn.Position).Magnitude
								if d > bo then
									return
								end
								local bA = br and bi.isCoinOrPriorityDrop(bw)
								_tin(
									bs,
									{
										inst = bw,
										dist = d,
										priority = bA and 1 or 0,
										isCoin = (bw.Name or ""):lower():find("coin", 1, _T) ~= nil,
										entityId = ba.getEntityId(bw),
									}
								)
							end
							local bw = bc.getItemsFolder()
							if bw then
								for _, ch in _ip(bw:GetChildren()) do
									bu(ch)
								end
							end
							local by = bc.getDroppedItemsFolder()
							if by then
								for _, ch in _ip(by:GetChildren()) do
									bu(ch)
								end
							end
							if a4 then
								for _, ch in _ip(a4:GetChildren()) do
									if ch:FindFirstChild("Pickup") then
										bu(ch)
									end
								end
							end
							table.sort(bs, function(a, b)
								if a.priority ~= b.priority then
									return a.priority > b.priority
								end
								return a.dist < b.dist
							end)
							local bz = 0
							for _, bA in _ip(bs) do
								local ok = _F
								if bA.entityId then
									ok = ba.firePickup(bA.entityId)
								end
								if a_.firePrompt(bA.inst) then
									ok = _T
								end
								if ok then
									bz += 1
									RT.Stats.DropsCollected += 1
									if bA.isCoin then
										RT.Stats.CoinsCollected += 1
									end
									if bz >= bq then
										break
									end
								end
							end
						end
						function bi.isCoinPressModel(bl)
							if _tf(bl) ~= "Instance" or not bl:IsA("Model") then
								return _F
							end
							local bm = (bl.Name or ""):lower()
							return bm:find("coin press", 1, _T) ~= nil or bm:find("coinpress", 1, _T) ~= nil
						end
						function bi.stepCoinPress(bl)
							local bm = a7("AutoCoinPressNodes", _F) or a7("MultiCoinPresserEnabled", _F)
							if not bm then
								return
							end
							if bl - RT.Timing.LastCoinPressAt < 0.35 then
								return
							end
							local bn = a_.getRoot()
							if not bn then
								return
							end
							RT.Timing.LastCoinPressAt = bl
							local bo = _tn(a7("ResourceRange", 30)) or 30
							local bq = ba.getItemId("Gold") or ba.getItemId("Raw Gold") or 0
							local br = 0
							for _, bs in _ip(bc.collectFolderEntries("Deployables")) do
								if bi.isCoinPressModel(bs) then
									local bt = a_.getNodePart(bs)
									if bt and (bt.Position - bn.Position).Magnitude <= bo then
										local bu = ba.getEntityId(bs)
										if bu and bq > 0 then
											if ba.fireInteractStructure(bu, bq) then
												br += 1
											end
										end
										if a_.firePrompt(bs) then
											br += 1
										end
									end
								end
							end
							if br > 0 then
								RT.Stats.CoinPressesTriggered += br
							end
						end
						function bi.formatChestSlotLabel(bl, bm)
							local bn = "empty"
							if type(bm.items) == "table" and next(bm.items) ~= nil then
								local bo = {}
								for k, v in _pr(bm.items) do
									if type(k) == "number" then
										_tin(bo, _ts(v))
									elseif v then
										_tin(bo, _ts(k))
									end
								end
								table.sort(bo)
								if #bo > 0 then
									bn = _tcc(bo, ", ")
								end
							end
							local bo = bm.pos and "" or " (empty)"
							return "Chest" .. _ts(bl) .. " [" .. bn .. "]" .. bo
						end
						function bi.getChestSlotLabels()
							local bl = aU.ChestSlots or {}
							local bm = {}
							for bn, bo in _ip(bl) do
								bm[bn] = bi.formatChestSlotLabel(bn, bo)
							end
							if #bm == 0 then
								return { "(no chests)" }
							end
							return bm
						end
						function bi.addChestSlotHere(bl)
							local bm = a_.getPos()
							if not bm then
								return nil
							end
							aU.ChestSlots = aU.ChestSlots or {}
							local bn = {}
							for _, bo in _ip(a_.splitTokens(bl or "Gold, Raw Gold, Essence")) do
								bn[bo] = _T
							end
							_tin(aU.ChestSlots, { pos = bm, items = bn })
							return #aU.ChestSlots
						end
						function bi.restoreBigChests()
							for bl, bm in _pr(RT.BigChestCache) do
								if _tf(bl) == "Instance" and bl.Parent and bl:IsA("BasePart") then
									_pc(function()
										bl.Size = bm
										bl.CanCollide = _T
									end)
								end
							end
							table.clear(RT.BigChestCache)
						end
						function bi.stepAutoChestAndBigChests(bl)
							if a7("BigChests", _F) then
								if bl - RT.Timing.LastBigChestScanAt >= 0.35 then
									RT.Timing.LastBigChestScanAt = bl
									local bm = _mc(_tn(a7("ChestHitboxSize", 10)) or 10, 3, 25)
									for _, bn in _ip(bc.collectFolderEntries("Deployables")) do
										if bn and bn.Parent and (bn.Name or ""):lower():find("chest", 1, _T) then
											local bo = a_.getNodePart(bn)
											if bo and bo:IsA("BasePart") then
												if RT.BigChestCache[bo] == nil then
													RT.BigChestCache[bo] = bo.Size
												end
												bo.Size = _vn(bm, bm, bm)
												bo.CanCollide = _F
											end
										end
									end
								end
							elseif next(RT.BigChestCache) ~= nil then
								bi.restoreBigChests()
							end
							local bm = a7("TeleportGoldToChest", _F)
							local bn = a7("TeleportEssenceToChest", _F)
							if not bm and not bn then
								return
							end
							if bl - RT.Timing.LastChestTeleportAt < 0.45 then
								return
							end
							local bo = a_.getRoot()
							if not bo then
								return
							end
							RT.Timing.LastChestTeleportAt = bl
							local bq = _ts(a7("AutoChestSelectedChest", "Chest") or "Chest"):lower()
							local br = nil
							local bs = math.huge
							for _, bt in _ip(bc.collectFolderEntries("Deployables")) do
								local bu = (bt.Name or ""):lower()
								if bu:find("chest", 1, _T) and (bq == "" or bu:find(bq, 1, _T)) then
									local bw = a_.getNodePart(bt)
									if bw then
										local d = (bw.Position - bo.Position).Magnitude
										if d < bs then
											bs = d
											br = bt
										end
									end
								end
							end
							if not br or bs > 45 then
								return
							end
							local bt = ba.getEntityId(br)
							if not bt then
								return
							end
							if bm then
								local bu = ba.getItemId("Gold") or ba.getItemId("Raw Gold")
								if bu and ba.fireInteractStructure(bt, bu) then
									RT.Stats.ChestsFed += 1
								end
							end
							if bn then
								local bu = ba.getItemId("Essence")
								if bu and ba.fireInteractStructure(bt, bu) then
									RT.Stats.ChestsFed += 1
								end
							end
						end
					end
					do
						function bj.isCritterAlive(bk)
							if _tf(bk) ~= "Instance" or not bk.Parent then
								return _F
							end
							local bl = bk:FindFirstChildOfClass("Humanoid")
							if bl and bl.Health <= 0 then
								return _F
							end
							local bm = bk:GetAttribute("Health")
							if type(bm) == "number" and bm <= 0 then
								return _F
							end
							return a_.getNodePart(bk) ~= nil
						end
						function bj.getCritterName(bk)
							if _tf(bk) ~= "Instance" then
								return "Unknown"
							end
							local bl = bk:GetAttribute("Name") or bk:GetAttribute("CritterType")
							if type(bl) == "string" and bl ~= "" then
								return bl
							end
							return bk.Name
						end
						function bj.getCritterNameList(bk)
							local bl = {}
							local bm = {}
							if bk ~= _F then
								_tin(bl, "All")
								bm.All = _T
							end
							for _, cr in _ip(bc.collectFolderEntries("Critters")) do
								local nm = bj.getCritterName(cr)
								if nm ~= "" and not bm[nm] then
									bm[nm] = _T
									_tin(bl, nm)
								end
							end
							table.sort(bl, function(a, b)
								if a == "All" then
									return _T
								end
								if b == "All" then
									return _F
								end
								return a < b
							end)
							return bl
						end
						function bj.isCritterSaddled(bk)
							if _tf(bk) ~= "Instance" then
								return _F
							end
							return bk:GetAttribute("Saddled") == _T
								or bk:GetAttribute("HasSaddle") == _T
								or bk:GetAttribute("Mounted") == _T
						end
						function bj.stepCritterAndSaddle(bk)
							local bl = a7("CritterAuraEnabled", _F)
							local bm = a7("AutoSaddleEnabled", _F)
							if not bl and not bm then
								return
							end
							if not a_.isAlive() then
								return
							end
							local bn = a_.getRoot()
							if not bn then
								return
							end
							local bo = _tn(a7("PlayerReachRange", 18)) or 18
							local bq = _ts(a7("CritterFilterType", "All") or "All"):lower()
							local br = _mc(_tn(a7("CritterTargetCount", 3)) or 3, 1, 9)
							local bs = {}
							for _, cr in _ip(bc.collectFolderEntries("Critters")) do
								if bj.isCritterAlive(cr) then
									local bt = a_.getNodePart(cr)
									if bt then
										local d = (bt.Position - bn.Position).Magnitude
										local bu = bj.getCritterName(cr)
										local bw = (bq == "all" or bq == "" or bu:lower():find(bq, 1, _T) ~= nil)
										if bw then
											_tin(
												bs,
												{
													inst = cr,
													part = bt,
													pos = bt.Position,
													dist = d,
													entityId = ba.getEntityId(cr),
													info = {
														category = "Boss",
														toolKind = "Pickaxe",
														priority = 60,
														name = bu,
														lowerName = bu:lower(),
													},
												}
											)
										end
									end
								end
							end
							table.sort(bs, function(a, b)
								return a.dist < b.dist
							end)
							if bm and #bs > 0 then
								for _, bt in _ip(bs) do
									if bt.dist <= 22 and not bj.isCritterSaddled(bt.inst) then
										if be.hasToolAvailable("Saddle") then
											be.equipTool("Saddle")
											a_.firePrompt(bt.inst)
											break
										end
									end
								end
							end
							if bl and #bs > 0 and bk - RT.Timing.LastCritterSwingAt >= 0.16 then
								local bt = {}
								for _, bu in _ip(bs) do
									if bu.dist <= bo then
										_tin(bt, bu)
										if #bt >= br then
											break
										end
									end
								end
								if #bt > 0 then
									RT.Timing.LastCritterSwingAt = bk
									if be.dispatchNodeSwing(bt, { maxTargets = br }) then
										RT.Stats.CrittersHit += #bt
									end
								end
							end
						end
						function bj.updateRayParams()
							local bk = os.clock()
							if RT.PathFinder.rayParams and bk - RT.PathFinder.rayParamsAt < 2.0 then
								return RT.PathFinder.rayParams
							end
							local rp = _RP.new()
							rp.FilterType = Enum.RaycastFilterType.Exclude
							local bl = {}
							local bm = a_.getCharacter()
							if bm then
								_tin(bl, bm)
							end
							if RT.Folders.Critters then
								_tin(bl, RT.Folders.Critters)
							end
							rp.FilterDescendantsInstances = bl
							RT.PathFinder.rayParams = rp
							RT.PathFinder.rayParamsAt = bk
							return rp
						end
						function bj.getSurfaceY(x, z, bk)
							if not a4 then
								return nil
							end
							local rp = bj.updateRayParams()
							local bl = (bk or 0) + 220
							local bm = a4:Raycast(_vn(x, bl, z), _vn(0, -600, 0), rp)
							if bm then
								return bm.Position.Y
							end
							return nil
						end
						function bj.segmentBlocked(bk, bl)
							if not a4 or not bk or not bl then
								return _F
							end
							local bm = bl - bk
							local bn = bm.Magnitude
							if bn < 1 then
								return _F
							end
							local rp = bj.updateRayParams()
							local bo = a4:Raycast(bk + _vn(0, 2, 0), bm, rp)
							if bo and (bo.Position - bk).Magnitude < bn * 0.9 then
								return _T
							end
							return _F
						end
						function bj.reachPosBucket(bk)
							if not bk then
								return "0:0:0"
							end
							return _sf("%d:%d:%d", _mf(bk.X / 8), _mf(bk.Y / 8), _mf(bk.Z / 8))
						end
						function bj.getReachCache(bk, bl)
							local bm = RT.PathFinder.reachCache[bk]
							if not bm then
								return nil
							end
							if os.clock() - (bm.at or 0) > 2.0 then
								RT.PathFinder.reachCache[bk] = nil
								return nil
							end
							if bm.fromBucket and bm.fromBucket ~= bj.reachPosBucket(bl) then
								return nil
							end
							return bm.reachable
						end
						function bj.setReachCache(bk, bl, bm)
							if not bk then
								return
							end
							RT.PathFinder.reachCache[bk] =
								{ reachable = bm, at = os.clock(), fromBucket = bj.reachPosBucket(bl) }
						end
						function bj.matchesTargetQuery(bk, bl)
							if _tf(bk) ~= "Instance" or not bk.Parent then
								return _F
							end
							if type(bl) ~= "string" or bl == "" then
								return _F
							end
							local bm = bl:lower()
							local bn = (bk.Name or ""):lower()
							if bn == bm or bn:find(bm, 1, _T) then
								return _T
							end
							local bo = a_.trim(bm:gsub(" node", ""):gsub(" lode", ""))
							if bo ~= "" and bn:find(bo, 1, _T) then
								return _T
							end
							local bq = ba.getEntityId(bk)
							local br = ba.resolveNodeItemId(bl)
							if bq and br > 0 and bq == br then
								return _T
							end
							return _F
						end
						function bj.scanMapTargets(bk)
							local pf = RT.PathFinder
							local bl = os.clock()
							if pf.mapScanItemName == bk and bl - pf.mapScanAt < 2.5 and #pf.mapOreCache > 0 then
								return pf.mapOreCache
							end
							local bm = {}
							local bn = {}
							local bo = {}
							local bq = { bc.getResourcesFolder(), bc.getCrittersFolder() }
							for _, br in _ip(bq) do
								if br then
									for _, bs in _ip(br:GetChildren()) do
										if not bo[bs] and bj.matchesTargetQuery(bs, bk) and bd.isNodeAlive(bs) then
											bo[bs] = _T
											local cf = a_.getNodeCFrame(bs)
											if cf then
												local bt = { item = bs, pos = cf.Position, cframe = cf }
												_tin(bm, bt)
												_tin(bn, bt)
											end
										end
									end
								end
							end
							if #bm == 0 and a4 then
								for _, br in _ip(a4:GetChildren()) do
									if not bo[br] and bj.matchesTargetQuery(br, bk) and bd.isNodeAlive(br) then
										bo[br] = _T
										local cf = a_.getNodeCFrame(br)
										if cf then
											local bs = { item = br, pos = cf.Position, cframe = cf }
											_tin(bm, bs)
											_tin(bn, bs)
										end
									end
								end
							end
							pf.mapOreCache = bm
							pf.oreCFrameTable = bn
							pf.mapScanItemName = bk
							pf.mapScanAt = bl
							return bm
						end
						function bj.clearVisuals()
							if not a4 then
								return
							end
							local bk = a4:FindFirstChild("PathFinderDebug")
							if bk then
								_pc(bk.Destroy, bk)
							end
						end
						function bj.resetSelection(bk)
							if type(bk) == "string" and bk ~= "" then
								aU.PathFinderItem = bk
							end
							local pf = RT.PathFinder
							pf.cachedName = nil
							pf.cachedTarget = nil
							pf.activeOre = nil
							pf.cachedPos = nil
							pf.cachedCFrame = nil
							pf.cachedAt = 0
							pf.mapScanAt = 0
							pf.mapScanItemName = nil
							pf.routeScanFor = nil
							pf.computing = _F
							pf.pathFailCount = 0
							pf.walkTargetDist = nil
							pf.walkTargetSince = nil
							pf.plannedRoute = nil
							pf.plannedRouteJumps = nil
							pf.plannedRouteIndex = 1
							pf.plannedRouteFor = nil
							pf.routeTargetSince = nil
							pf.lastRouteIndex = nil
							pf.routeStuckDist = nil
							bj.clearVisuals()
						end
						function bj.moveToTargetUsingGoldLogic(bk, bl)
							if not bk then
								return
							end
							local bm = a_.getRoot()
							local bn = a_.getHumanoid()
							if not bm or not bn then
								return
							end
							local bo = (bm.Position - bk).Magnitude
							if bo <= 6 then
								return
							end
							local bq = _ts(a7("PathFinderMoveMode", "Smooth Walk") or "Smooth Walk")
							if bq == "Tween" and a2 then
								local br = _mc(_tn(a7("GoldSpeed", 28)) or 28, 12, 100)
								local bs = _mc(bo / br, 0.1, 4.0)
								local tw = a2:Create(
									bm,
									_tw(bs, Enum.EasingStyle.Linear),
									{ CFrame = _cf(bk + _vn(0, 2.5, 0)) }
								)
								_pc(tw.Play, tw)
								return
							end
							if bn.MoveDirection.Magnitude < 0.12 or (bl - RT.Timing.WalkMoveToAt) > 0.25 then
								RT.Timing.WalkMoveToAt = bl
								bn:ChangeState(Enum.HumanoidStateType.Running)
								bn:MoveTo(bk)
								if bj.segmentBlocked(bm.Position, bk) then
									bn.Jump = _T
								end
							end
						end
						function bj.stepPathFinder(bk)
							local pf = RT.PathFinder
							if not a7("PathFinderEnabled", _F) then
								if pf.active then
									pf.active = _F
									bj.clearVisuals()
								end
								return
							end
							if not a_.isAlive() then
								return
							end
							local bl = a_.getRoot()
							if not bl then
								return
							end
							pf.active = _T
							local bm = a_.trim(_ts(a7("PathFinderItem", "Gold Node") or "Gold Node"))
							if bm == "" then
								bm = "Gold Node"
							end
							if pf.cachedName ~= bm then
								bj.resetSelection(bm)
								pf.cachedName = bm
								pf.active = _T
							end
							local bn = bj.scanMapTargets(bm)
							local bo = nil
							local bq = math.huge
							for _, br in _ip(bn) do
								if br.item and br.item.Parent and bd.isNodeAlive(br.item) then
									local d = (br.pos - bl.Position).Magnitude
									local bs = bj.getReachCache(br.item, bl.Position)
									local bt = bs
									if bt == nil then
										bt = not (
											a7("NodeSkipUnderground", _T) and a_.isUnderground(br.pos, bl.Position)
										)
										bj.setReachCache(br.item, bl.Position, bt)
									end
									if bt and d < bq then
										bq = d
										bo = br
									end
								end
							end
							if not bo then
								pf.activeOre = nil
								pf.cachedPos = nil
								return
							end
							pf.activeOre = bo.item
							pf.cachedTarget = bo.item
							pf.cachedPos = bo.pos
							pf.cachedCFrame = bo.cframe
							pf.cachedAt = bk
							RT.Stats.LastTargetName = bo.item.Name
							local br = _tn(a7("ResourceRange", 30)) or 30
							if bq > _mn(br * 0.75, 16) then
								bj.moveToTargetUsingGoldLogic(bo.pos, bk)
							end
							if bq <= br then
								local bs = _mc(_tn(a7("ResourceSwingDelay", 0.16)) or 0.16, 0.05, 1.5)
								if bk - RT.Timing.LastNodeSwingAt >= bs then
									RT.Timing.LastNodeSwingAt = bk
									local bt = bd.classifyNode(bo.item)
										or {
											category = "Gold",
											toolKind = "Pickaxe",
											priority = 80,
											name = bo.item.Name,
											lowerName = bo.item.Name:lower(),
										}
									be.dispatchNodeSwing(
										{
											{
												inst = bo.item,
												part = a_.getNodePart(bo.item),
												pos = bo.pos,
												cframe = bo.cframe,
												dist = bq,
												info = bt,
												entityId = ba.getEntityId(bo.item),
											},
										},
										{ maxTargets = 1 }
									)
								end
							end
						end
					end
					do
						local function bk(bl)
							if not aQ or type(aQ.Options) ~= "table" then
								return _F
							end
							return aQ.Options[bl] == nil and (not aQ.Toggles or aQ.Toggles[bl] == nil)
						end
						local function bl(bm, bn, bo)
							if not bm or not bk(bn) then
								return nil
							end
							bo.Default = aU[bn] ~= nil and aU[bn] or (bo.Default or _F)
							local bq = bo.Callback
							bo.Callback = function(br)
								aU[bn] = br == _T
								if bq then
									bq(aU[bn])
								end
							end
							local el = bm:AddToggle(bn, bo)
							RT.AttachedFlags[bn] = el
							return el
						end
						local function bm(bn, bo, bq)
							if not bn or not bk(bo) then
								return nil
							end
							bq.Default = aU[bo] ~= nil and aU[bo] or bq.Default
							local br = bq.Callback
							bq.Callback = function(bs)
								local bt = _tn(bs) or bq.Default
								aU[bo] = bt
								if br then
									br(bt)
								end
							end
							local el = bn:AddSlider(bo, bq)
							RT.AttachedFlags[bo] = el
							return el
						end
						local function bn(bo, bq, br)
							if not bo or not bk(bq) then
								return nil
							end
							br.Default = aU[bq] ~= nil and aU[bq] or br.Default
							local bs = br.Callback
							br.Callback = function(bt)
								if bt ~= nil then
									aU[bq] = bt
								end
								if bs then
									bs(bt)
								end
							end
							local el = bo:AddDropdown(bq, br)
							RT.AttachedFlags[bq] = el
							return el
						end
						local function bo(bq, br, bs)
							if not bq or not bk(br) then
								return nil
							end
							bs.Default = aU[br] ~= nil and _ts(aU[br]) or (bs.Default or "")
							local bt = bs.Callback
							bs.Callback = function(bu)
								local s = _ts(bu or "")
								aU[br] = s
								if bt then
									bt(s)
								end
							end
							local el = bq:AddInput(br, bs)
							RT.AttachedFlags[br] = el
							return el
						end
						function UI.updateTelemetryLabels()
							if RT.Labels.Status then
								local bq = _sf(
									"Target: %s | Tool: %s | Nodes: %d (Gold %d / Crystal %d / Holiday %d)",
									_ts(RT.Stats.LastTargetName),
									_ts(RT.Stats.LastEquipTool),
									RT.Stats.NodesSwung,
									RT.Stats.GoldSwung,
									RT.Stats.CrystalSwung,
									RT.Stats.HolidaySwung
								)
								if type(RT.Labels.Status.SetText) == "function" then
									_pc(RT.Labels.Status.SetText, RT.Labels.Status, bq)
								end
							end
							if RT.Labels.Economy then
								local bq = _sf(
									"Drops: %d | Coins: %d | Chests Fed: %d | CoinPress: %d | Critters: %d",
									RT.Stats.DropsCollected,
									RT.Stats.CoinsCollected,
									RT.Stats.ChestsFed,
									RT.Stats.CoinPressesTriggered,
									RT.Stats.CrittersHit
								)
								if type(RT.Labels.Economy.SetText) == "function" then
									_pc(RT.Labels.Economy.SetText, RT.Labels.Economy, bq)
								end
							end
						end
						function UI.attachControls()
							if not aT or type(aT.AddGroupbox) ~= "function" then
								return
							end
							local bq = aT:AddGroupbox("Node Filters & Priority", "filter")
							bl(bq, "NodeTargetGold", { Text = "Target Gold Nodes", Default = _T })
							bl(bq, "NodeTargetCrystal", { Text = "Target Crystal Lodes", Default = _T })
							bl(bq, "NodeTargetEmerald", { Text = "Target Emerald Nodes", Default = _T })
							bl(bq, "NodeTargetIce", { Text = "Target Ice Nodes", Default = _T })
							bl(bq, "NodeTargetIron", { Text = "Target Iron Nodes", Default = _T })
							bl(bq, "NodeTargetCoal", { Text = "Target Coal Nodes", Default = _T })
							bl(bq, "NodeTargetTrees", { Text = "Target Trees & Logs", Default = _T })
							bl(bq, "NodeTargetBushes", { Text = "Target Bushes & Fruit", Default = _T })
							bl(bq, "NodeTargetHoliday", { Text = "Target Holiday / Presents", Default = _T })
							bl(bq, "NodeTargetStone", { Text = "Target Stone & Sand", Default = _F })
							bn(
								bq,
								"NodePriorityMode",
								{
									Text = "Priority Mode",
									Values = { "Value Priority", "Holiday > Gold > Crystal", "Nearest First" },
									Default = "Value Priority",
								}
							)
							bo(
								bq,
								"NodeNameFilter",
								{ Text = "Node Name Filter", Placeholder = "e.g. gold, crystal, present", Default = "" }
							)
							bl(bq, "NodeSkipUnderground", { Text = "Skip Underground Nodes", Default = _T })
							bl(bq, "NodeSkipDepleted", { Text = "Skip Depleted Nodes", Default = _T })
							local br = aT:AddGroupbox("Swing, Multi-Hit & Tool Equip", "pickaxe")
							bm(
								br,
								"ResourceTargetCount",
								{ Text = "Multi-Hit Targets", Default = 3, Min = 1, Max = 9, Decimals = 0 }
							)
							bl(
								br,
								"ResourceSwingPackedMultiHit",
								{
									Text = "Packed Multi-Hit Swing",
									Description = "Hits multiple nearby nodes in one SwingTool buffer",
									Default = _T,
								}
							)
							bm(
								br,
								"ResourceSwingDelay",
								{ Text = "Swing Delay (s)", Default = 0.16, Min = 0.05, Max = 0.80, Decimals = 2 }
							)
							bn(
								br,
								"ResourceAuraMode",
								{ Text = "Swing Packet Mode", Values = { "SwingHit", "NoSwingHit" }, Default = "SwingHit" }
							)
							bl(br, "NodeAutoEquipTool", { Text = "Auto-Equip Best Tool", Default = _T })
							bn(
								br,
								"FarmTool",
								{
									Text = "Tool Override",
									Values = {
										"Auto",
										"God Pick",
										"Crystal Pick",
										"Emerald Pick",
										"Magnetite Pick",
										"Adurite Pick",
										"God Axe",
										"Crystal Axe",
										"God Hoe",
										"Shovel",
									},
									Default = "Auto",
								}
							)
							bn(
								br,
								"GoldHoeType",
								{
									Text = "Bush / Gold Hoe",
									Values = {
										"Wood Hoe",
										"Stone Hoe",
										"Iron Hoe",
										"Steel Hoe",
										"Adurite Hoe",
										"Crystal Hoe",
										"God Hoe",
									},
									Default = "Wood Hoe",
								}
							)
							bl(br, "UseLegitSwingAnim", { Text = "Play Legit Tool Swing", Default = _F })
							local bs = aT:AddGroupbox("Drops, Coins & Chest Routing", "coins")
							bm(
								bs,
								"PickupBatchSize",
								{ Text = "Pickup Batch Size", Default = 6, Min = 1, Max = 20, Decimals = 0 }
							)
							bo(
								bs,
								"PickupFilterQuery",
								{ Text = "Pickup Filter", Placeholder = "e.g. coin, gold, crystal", Default = "" }
							)
							bl(bs, "PickupCoinsPriority", { Text = "Prioritize Coins & Ores", Default = _T })
							bl(bs, "AutoCoinPressNodes", { Text = "Auto Feed Coin Press", Default = _F })
							bl(bs, "TeleportGoldToChest", { Text = "Auto Deposit Gold to Chest", Default = _F })
							bl(bs, "TeleportEssenceToChest", { Text = "Auto Deposit Essence to Chest", Default = _F })
							bl(bs, "BigChests", { Text = "Expand Chest Hitboxes", Default = _F })
							bm(
								bs,
								"ChestHitboxSize",
								{ Text = "Chest Hitbox Size", Default = 10, Min = 4, Max = 25, Decimals = 0 }
							)
							bo(
								bs,
								"AutoChestSelectedChest",
								{ Text = "Target Chest Name", Placeholder = "Chest / Reinforced Chest", Default = "Chest" }
							)
							bl(bs, "TweenToBush", { Text = "Tween to Bush / Crop", Default = _F })
							bl(bs, "CachePlantBoxes", { Text = "Cache Plant Boxes", Default = _T })
							bo(
								bs,
								"MultiPlantFruits",
								{
									Text = "Multi-Plant Fruits",
									Placeholder = "Bloodfruit, Bluefruit, Jelly",
									Default = "Bloodfruit",
								}
							)
							local bt = aT:AddGroupbox("Critter, Boss & PathFinder Routing", "compass")
							bm(
								bt,
								"CritterTargetCount",
								{ Text = "Critter Multi-Hit", Default = 3, Min = 1, Max = 9, Decimals = 0 }
							)
							bo(
								bt,
								"CritterFilterType",
								{ Text = "Critter Filter", Placeholder = "All or specific critter", Default = "All" }
							)
							bl(
								bt,
								"AutoBossNodeEnabled",
								{
									Text = "Boss Node Priority",
									Description = "Prioritizes Crystal Guardian, Queen Ant, Shelly Spirit & Banto",
									Default = _F,
								}
							)
							bl(bt, "AutoSaddleEnabled", { Text = "Auto Saddle Nearby Critters", Default = _F })
							bl(bt, "PathFinderEnabled", {
								Text = "Node PathFinder",
								Default = _F,
								Callback = function(bu)
									if bu then
										bj.resetSelection(aU.PathFinderItem)
									else
										bj.clearVisuals()
									end
								end,
							})
							bo(bt, "PathFinderItem", {
								Text = "PathFinder Target",
								Placeholder = "Gold Node, Crystal Lode, Present",
								Default = "Gold Node",
								Callback = function(bu)
									bj.resetSelection(bu)
								end,
							})
							bn(
								bt,
								"PathFinderMoveMode",
								{ Text = "PathFinder Move Mode", Values = { "Smooth Walk", "Tween" }, Default = "Smooth Walk" }
							)
							bl(bt, "GoldCircuitEnabled", {
								Text = "Gold / Crystal Circuit",
								Default = _F,
								Callback = function(bu)
									if not bu then
										bf.stopGoldCircuit()
									end
								end,
							})
							bm(
								bt,
								"GoldSpeed",
								{ Text = "Circuit Speed", Default = 28, Min = 10, Max = 100, Decimals = 0 }
							)
							bl(bt, "GoldNoclip", { Text = "Circuit Noclip", Default = _F })
							bm(
								bt,
								"TweenRange",
								{ Text = "Circuit Scan Range", Default = 60, Min = 20, Max = 250, Decimals = 0 }
							)
							local bu = aT:AddGroupbox("Node Farm Telemetry & Actions", "activity")
							if type(bu.AddLabel) == "function" then
								RT.Labels.Status = bu:AddLabel("Target: Idle | Tool: None | Nodes: 0")
								RT.Labels.Economy = bu:AddLabel("Drops: 0 | Coins: 0 | Chests Fed: 0 | CoinPress: 0")
							end
							if type(bu.AddButton) == "function" then
								bu:AddButton({
									Text = "Scan Nearby Nodes",
									Callback = function()
										bc.invalidateAll()
										local bw = bd.scanNodes(a7("ResourceRange", 30))
										local by = bw[1] and bw[1].info and bw[1].info.name or "None"
										if aQ and type(aQ.Notify) == "function" then
											aQ:Notify({
												Title = "Node Scanner",
												Description = _sf("Found %d nodes in range (Top: %s)", #bw, by),
												Time = 3,
											})
										end
									end,
								})
								bu:AddButton({
									Text = "Add Circuit Waypoint Here",
									Callback = function()
										local ok = bf.addCircuitWaypointHere()
										if aQ and type(aQ.Notify) == "function" then
											aQ:Notify({
												Title = "Gold Circuit",
												Description = ok and ("Saved waypoint #" .. _ts(#RT.Circuit.Waypoints))
													or "No character root",
												Time = 2,
											})
										end
									end,
								})
								bu:AddButton({
									Text = "Add Pos as Chest Slot",
									Callback = function()
										local bw = bi.addChestSlotHere("Gold, Raw Gold, Crystal, Essence")
										if aQ and type(aQ.Notify) == "function" then
											aQ:Notify({
												Title = "Chest Slots",
												Description = bw and ("Added Chest" .. _ts(bw)) or "No character root",
												Time = 2,
											})
										end
									end,
								})
								bu:AddButton({
									Text = "Reset Farm Counters",
									Callback = function()
										for k, v in _pr(RT.Stats) do
											if type(v) == "number" then
												RT.Stats[k] = 0
											end
										end
										RT.Stats.LastTargetName = "Idle"
										UI.updateTelemetryLabels()
									end,
								})
							end
						end
						function a8.scanNodes(bq, br)
							return bd.scanNodes(bq, br)
						end
						function a8.getNearestNode(bq, br)
							local bs = bd.scanNodes(bq, br)
							return bs[1], bs[1] and bs[1].dist or math.huge
						end
						function a8.classifyNode(bq)
							return bd.classifyNode(bq)
						end
						function a8.equipBestToolForNode(bq)
							local br = bd.classifyNode(bq)
							if not br then
								return _F
							end
							return be.ensureToolForCategory(br.category, br.toolKind)
						end
						function a8.swingNodes(bq, br)
							return be.dispatchNodeSwing(bq, br)
						end
						function a8.collectDrops()
							bi.collectNearbyDrops(os.clock())
						end
						function a8.addChestSlot(bq)
							return bi.addChestSlotHere(bq)
						end
						function a8.getChestSlotLabels()
							return bi.getChestSlotLabels()
						end
						function a8.getCritterNames()
							return bj.getCritterNameList(_T)
						end
						function a8.setPathFinderTarget(bq)
							bj.resetSelection(bq)
						end
						function a8.startGoldCircuit()
							aU.GoldCircuitEnabled = _T
							if #RT.Circuit.Waypoints == 0 then
								bf.loadCircuitWaypoints()
							end
						end
						function a8.stopGoldCircuit()
							aU.GoldCircuitEnabled = _F
							bf.stopGoldCircuit()
						end
						function a8.getTelemetry()
							return {
								Stats = RT.Stats,
								PathFinderActive = RT.PathFinder.active,
								CircuitActive = RT.Circuit.Active,
								CircuitWaypoints = #RT.Circuit.Waypoints,
								ChestSlots = #(aU.ChestSlots or {}),
							}
						end
						function a8.stopAll()
							local bq = {
								"GoldNodeAuraEnabled",
								"IceAuraEnabled",
								"ResourceAuraEnabled",
								"AutoPickupEnabled",
								"PlantEnabled",
								"HarvestEnabled",
								"AutoBossNodeEnabled",
								"AutoCoinPressNodes",
								"TeleportGoldToChest",
								"TeleportEssenceToChest",
								"BigChests",
								"CritterAuraEnabled",
								"AutoSaddleEnabled",
								"PathFinderEnabled",
								"GoldCircuitEnabled",
								"TweenToBush",
								"TweenToBushAndBox",
							}
							for _, f in _ip(bq) do
								aU[f] = _F
							end
							bf.stopGoldCircuit()
							bh.stopMovement()
							bi.restoreBigChests()
							bj.clearVisuals()
							RT.PathFinder.active = _F
						end
						function a8.step(dt)
							if S.Unloaded or (aQ and aQ.Unloaded) then
								return
							end
							local bq = os.clock()
							a6("NodesExt:NodeFarming", bf.stepNodeFarming, bq)
							a6("NodesExt:GoldCircuit", bf.stepGoldCircuit, bq, dt)
							a6("NodesExt:PlantExtend", bh.stepPlantAndHarvest, bq)
							a6("NodesExt:Drops", bi.collectNearbyDrops, bq)
							a6("NodesExt:CoinPress", bi.stepCoinPress, bq)
							a6("NodesExt:Chests", bi.stepAutoChestAndBigChests, bq)
							a6("NodesExt:Critters", bj.stepCritterAndSaddle, bq)
							a6("NodesExt:PathFinder", bj.stepPathFinder, bq)
							if bq - RT.Timing.LastTelemetryAt >= 0.4 then
								RT.Timing.LastTelemetryAt = bq
								a_.pruneCooldowns()
								a6("NodesExt:Telemetry", UI.updateTelemetryLabels)
							end
						end
						ba.loadCachedPacketIds()
						bf.loadCircuitWaypoints()
						UI.attachControls()
						if a5 and a5.CharacterAdded then
							local bq = a5.CharacterAdded:Connect(function()
								RT.LastCharacter = a5.Character
								bf.clearCircuitPhysics()
								bh.stopMovement()
								table.clear(RT.Circuit.NoclipParts)
								RT.Circuit.NoclipActive = _F
								RT.PathFinder.rayParams = nil
								RT.PathFinder.rayParamsAt = 0
							end)
							_tin(RT.ModuleConns, bq)
						end
						_tin(S.StepHooks, { name = "Module02_NodesResourcesFarm", fn = a8.step })
						_tin(S.UnloadHooks, function()
							a8.stopAll()
							for _, bq in _ip(RT.ModuleConns) do
								if bq and bq.Disconnect then
									_pc(bq.Disconnect, bq)
								end
							end
							table.clear(RT.ModuleConns)
							table.clear(RT.FolderWatchers)
							table.clear(RT.Cooldowns)
						end)
					end
				end
			end)()
			if type(aO) == "function" then
				aO(aN)
			end
		end
		do
			local aO = (function()
				return function(aP)
					if type(aP) ~= "table" then
						return
					end
					local aQ = aP.Library
					local aR = aP.Tabs or {}
					local S = aP.S or {}
					local aS = aP.State or S.State or {}
					local aT = aP.safeCall or function(_, fn, ...)
						return _pc(fn, ...)
					end
					local aU = aP.getFlag or function(aV, aW)
						if aS[aV] ~= nil then
							return aS[aV]
						end
						return aW
					end
					local aV = aP.Players or game:GetService("Players")
					local aW = aP.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local aX = aP.RunService or game:GetService("RunService")
					local aY = aP.UserInputService or game:GetService("UserInputService")
					local aZ = aP.HttpService or game:GetService("HttpService")
					local a2 = aP.VirtualInputManager or game:GetService("VirtualInputManager")
					local a3 = game:GetService("TweenService")
					local a4 = game:GetService("Teams")
					local a5 = workspace
					local a6 = aP.LocalPlayer or (aV and aV.LocalPlayer) or nil
					local a7 = aR.PvPTab or aP.PvPTab
					local a8 = aR.NodesTab or aP.NodesTab
					local a9 = aR.AutoTab or aP.AutoTab
					local a_ = aR.BuildTab or aP.BuildTab
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					aP.PACKET_IDS = aP.PACKET_IDS or {}
					local ba = aP.PACKET_IDS
					local bc = aP.AutoBuildExt or {}
					aP.AutoBuildExt = bc
					bc.Version = "1.0.0"
					bc.Cleaned = _F
					local function bd(be)
						local g = _rg(_G, be)
						if g ~= nil then
							return g
						end
						local bf = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
						if type(bf) == "function" then
							local ok, bh = _pc(bf)
							if ok and type(bh) == "table" then
								local ev = _rg(bh, be)
								if ev ~= nil then
									return ev
								end
							end
						end
						return nil
					end
					local be = {
						fireproximityprompt = bd("fireproximityprompt"),
						fireclickdetector = bd("fireclickdetector"),
						firesignal = bd("firesignal"),
						getconnections = bd("getconnections"),
						isfile = bd("isfile"),
						readfile = bd("readfile"),
						writefile = bd("writefile"),
						delfile = bd("delfile"),
						isfolder = bd("isfolder"),
						makefolder = bd("makefolder"),
						listfiles = bd("listfiles"),
						setclipboard = bd("setclipboard"),
					}
					local function bf(bh, bi, bj)
						if aQ and type(aQ.Notify) == "function" then
							_pc(
								aQ.Notify,
								aQ,
								{ Title = _ts(bh or "Katalyst"), Description = _ts(bi or ""), Time = _tn(bj) or 4 }
							)
						end
					end
					local function bh(bi)
						if not aQ then
							return _T
						end
						local bj = aQ.Options
						local bk = aQ.Toggles
						if bj and bj[bi] ~= nil then
							return _T
						end
						if bk and bk[bi] ~= nil then
							return _T
						end
						return _F
					end
					local function bi(bj, bk, bl)
						if not bj or type(bj.AddToggle) ~= "function" then
							return nil
						end
						if bh(bk) then
							return nil
						end
						return bj:AddToggle(bk, bl)
					end
					local function bj(bk, bl, bm)
						if not bk or type(bk.AddSlider) ~= "function" then
							return nil
						end
						if bh(bl) then
							return nil
						end
						return bk:AddSlider(bl, bm)
					end
					local function bk(bl, bm, bn)
						if not bl or type(bl.AddDropdown) ~= "function" then
							return nil
						end
						if bh(bm) then
							return nil
						end
						return bl:AddDropdown(bm, bn)
					end
					local function bl(bm, bn, bo)
						if not bm then
							return nil
						end
						if bh(bn) then
							return nil
						end
						if type(bm.AddMultiDropdown) == "function" then
							return bm:AddMultiDropdown(bn, bo)
						elseif type(bm.AddDropdown) == "function" then
							local bq = {}
							for k, v in _pr(bo) do
								bq[k] = v
							end
							bq.Multi = _T
							return bm:AddDropdown(bn, bq)
						end
						return nil
					end
					local function bm(bn, bo, bq)
						if not bn or type(bn.AddInput) ~= "function" then
							return nil
						end
						if bh(bo) then
							return nil
						end
						return bn:AddInput(bo, bq)
					end
					local bn = {}
					local function bo(bq, br, bs)
						if not bq or type(bq.AddButton) ~= "function" then
							return nil
						end
						if bn[br] then
							return nil
						end
						bn[br] = _T
						return bq:AddButton(bs)
					end
					local function bq()
						return a6 and a6.Character or nil
					end
					local function br()
						local ch = bq()
						return ch and ch:FindFirstChildOfClass("Humanoid") or nil
					end
					local function bs()
						local ch = bq()
						if not ch then
							return nil
						end
						local bt = ch:FindFirstChild("HumanoidRootPart")
						if bt and bt:IsA("BasePart") then
							return bt
						end
						return ch.PrimaryPart
					end
					local function bt()
						local bu = br()
						return bu ~= nil and bu.Health > 0 and bs() ~= nil
					end
					local function bu(bw)
						if _tf(bw) == "Vector3" then
							return bw
						elseif _tf(bw) == "CFrame" then
							return bw.Position
						elseif _tf(bw) == "Instance" then
							if bw:IsA("BasePart") then
								return bw.Position
							elseif bw:IsA("Attachment") then
								return bw.WorldPosition
							elseif bw:IsA("Model") then
								local by = bw:FindFirstChild("HumanoidRootPart")
								if by and by:IsA("BasePart") then
									return by.Position
								end
								if bw.PrimaryPart then
									return bw.PrimaryPart.Position
								end
								local ok, bz = _pc(bw.GetPivot, bw)
								if ok and _tf(bz) == "CFrame" then
									return bz.Position
								end
								local bp = bw:FindFirstChildWhichIsA("BasePart", _T)
								if bp then
									return bp.Position
								end
							elseif bw:IsA("PVInstance") then
								local ok, by = _pc(bw.GetPivot, bw)
								if ok and _tf(by) == "CFrame" then
									return by.Position
								end
							end
						end
						return nil
					end
					local function bw(by)
						if _tf(by) ~= "Instance" then
							return nil
						end
						if by:IsA("BasePart") then
							return by
						end
						if by:IsA("Model") then
							return by.PrimaryPart
								or by:FindFirstChild("Hitbox")
								or by:FindFirstChild("default")
								or by:FindFirstChildWhichIsA("BasePart", _T)
						end
						return by:FindFirstChildWhichIsA("BasePart", _T)
					end
					local function by(bz)
						if _tf(bz) ~= "Instance" then
							return _F
						end
						local bA = bz:IsA("ProximityPrompt") and bz or bz:FindFirstChildWhichIsA("ProximityPrompt", _T)
						if not bA or not bA.Enabled then
							return _F
						end
						if type(be.fireproximityprompt) == "function" then
							local ok = _pc(be.fireproximityprompt, bA)
							return ok
						end
						local bB = _pc(function()
							bA:InputHoldBegin()
							bA:InputHoldEnd()
						end)
						return bB
					end
					local function bz(bA)
						if _tf(bA) ~= "Instance" then
							return _F
						end
						local bB = bA:IsA("ClickDetector") and bA or bA:FindFirstChildWhichIsA("ClickDetector", _T)
						if not bB then
							return _F
						end
						if type(be.fireclickdetector) == "function" then
							return _pc(be.fireclickdetector, bB)
						end
						return _F
					end
					local function bA(bB)
						if not bB then
							return _F
						end
						if type(be.firesignal) == "function" then
							return _pc(be.firesignal, bB)
						end
						if type(be.getconnections) == "function" then
							local ok, bC = _pc(be.getconnections, bB)
							if ok and type(bC) == "table" then
								for _, bD in _ip(bC) do
									if type(bD.Fire) == "function" then
										_pc(bD.Fire, bD)
									elseif type(bD.Function) == "function" then
										_pc(bD.Function)
									end
								end
								return _T
							end
						end
						return _F
					end
					local function bB()
						if type(be.isfolder) == "function" and type(be.makefolder) == "function" then
							_pc(function()
								if not be.isfolder("ASTER") then
									be.makefolder("ASTER")
								end
								if not be.isfolder("ASTER/Booga") then
									be.makefolder("ASTER/Booga")
								end
								if not be.isfolder("ASTER/Booga/blueprints") then
									be.makefolder("ASTER/Booga/blueprints")
								end
							end)
						end
					end
					local function bC(bD)
						if type(be.isfile) ~= "function" or type(be.readfile) ~= "function" then
							return nil
						end
						local bE, bF = _pc(be.isfile, bD)
						if not bE or not bF then
							return nil
						end
						local bG, bH = _pc(be.readfile, bD)
						if not bG or type(bH) ~= "string" or bH == "" then
							return nil
						end
						local bI, bJ = _pc(aZ.JSONDecode, aZ, bH)
						if bI and type(bJ) == "table" then
							return bJ
						end
						return nil
					end
					local function bD(bE, bF)
						if type(be.writefile) ~= "function" then
							return _F
						end
						bB()
						local bG, bH = _pc(aZ.JSONEncode, aZ, bF)
						if not bG or type(bH) ~= "string" then
							return _F
						end
						return _pc(be.writefile, bE, bH)
					end
					local bE = {
						AutoHealEnabled = _F,
						HealFruit = "Bloodfruit",
						HealThreshold = 65,
						SmartHealEnabled = _F,
						AutoHealType = "Normal",
						HealDoubleHitWindow = 0.25,
						HealCooldown = 0.14,
						WasteFruitsEnabled = _F,
						WasteFruit = "Bloodfruit",
						EatCapEnabled = _F,
						EatCapAmount = 100,
						AutoEatEnabled = _F,
						EatFruit = "Berry",
						EatThreshold = 60,
						AutoPickupEnabled = _F,
						PickupRange = 28,
						PickupDelay = 0.15,
						PickupBatchSize = 12,
						PickupLoopDelay = 0.12,
						CustomPickupFilter = "",
						GodLootPickUpEnabled = _F,
						ChestPickupEnabled = _F,
						TeleportGoldToChest = _F,
						TeleportEssenceToChest = _F,
						AutoChestEnabled = _F,
						AutoChestSelectedChest = "Chest",
						AutoDropEnabled = _F,
						DropItemName = "Leaves",
						DropAmount = "Infinite",
						PlantEnabled = _F,
						PlantFruit = "Bloodfruit",
						PlantRange = 30,
						PlantBoxRadius = 25,
						HarvestEnabled = _F,
						HarvestRange = 30,
						AutoReplant = _T,
						TweenToPlantBox = _F,
						TweenToBush = _F,
						TweenToBushAndBox = _F,
						CacheWalk = _F,
						CachePlantBoxes = _F,
						PlantingTweenSpeed = 25,
						FarmingTweenSpeed = 25,
						PlantMode = "MultiPlantBoxPlacement",
						AutoPlaceMaster = _F,
						MultiplyPlantBox = _F,
						SoloPatternPlantBoxes = _F,
						ShowPlantBoxPreview = _F,
						UseFpsAdaptiveScan = _T,
						CraftItemName = "",
						CraftItemID = nil,
						AutoCraftEnabled = _F,
						CraftDelay = 1.0,
						AutoCraftEquipEnabled = _F,
						SelectedCraftEquipItems = {},
						CraftEquipDelay = 0.45,
						AutoCraftPotionEnabled = _F,
						SelectedPotion = "Health Potion",
						PotionCraftItemID = nil,
						PotionRange = 20,
						AutoDrinkPotion = _F,
						DrinkPotionThreshold = 55,
						AutoCraftDependencies = _F,
						AutoFuelEnabled = _F,
						FuelType = "Log",
						AutoSmeltEnabled = _F,
						SmeltOreType = "Raw Gold",
						AutoCookEnabled = _F,
						CookFoodType = "Raw Meat",
						AutoCollectSmelt = _T,
						CampfireRange = 24,
						AutoSandEnabled = _F,
						SandFarmSpot = nil,
						SandFarmDigCount = 0,
						SandFarmAllowBreak = _F,
						SandFarmPhase = "dig",
						AutoRebirthEnabled = _F,
						RebirthLevel = 100,
						AutoSaddleEnabled = _F,
						SaddleRange = 80,
						MultiCoinPresserEnabled = _F,
						AutoSkipCrate = _F,
						AutoTribeCollect = _F,
						SelectedPlacementType = "Plant Box",
						PlacementAmountX = 3,
						PlacementAmountY = 1,
						PlacementAmountZ = 1,
						PlacementSpacingX = 5.1,
						PlacementSpacingZ = 5.1,
						PlacementOffsetX = 0,
						PlacementOffsetY = -2,
						PlacementOffsetZ = -6,
						FillLocations = _F,
						LockLocations = _F,
						StartPlacement = _F,
						TweenPlacement = _F,
						SelectPlacementLocations = _F,
						ShowPlacementPreview = _F,
						PreviewCenter = _F,
						QuickHutHutOption = "Big Ol' Hut",
						SelectedBlueprint = "Plant Box Farm 3x3",
						BlueprintRotation = 0,
						ChestSlots = {},
					}
					for k, v in _pr(bE) do
						if aS[k] == nil then
							aS[k] = v
						end
					end
					local bF = {}
					local bG = bC("ASTER/Booga/discovered_items.json") or {}
					local bH = _sm({}, { __mode = "k" })
					local bI = nil
					local bJ = nil
					local bK = nil
					local bL = nil
					local bM = nil
					local function bN(bO)
						if bF[bO] ~= nil then
							return bF[bO] or nil
						end
						local bP = aW and aW:FindFirstChild("Modules")
						local m = bP and bP:FindFirstChild(bO)
						if m and m:IsA("ModuleScript") then
							local ok, bQ = _pc(require, m)
							if ok and bQ ~= nil then
								bF[bO] = bQ
								return bQ
							end
						end
						bF[bO] = _F
						return nil
					end
					local function bO()
						if aP.getByteNetRemote then
							local r = aP.getByteNetRemote()
							if r then
								return r
							end
						end
						return aW and (aW:FindFirstChild("ByteNetReliable") or aW:FindFirstChild("ByteNetReliable", _T))
							or nil
					end
					local function bP(bQ)
						if type(bQ) ~= "string" or bQ == "" then
							return nil
						end
						if ba[bQ] then
							return ba[bQ]
						end
						if aP.getPacketId then
							local bR = aP.getPacketId(bQ)
							if type(bR) == "number" and bR > 0 then
								ba[bQ] = bR
								return bR
							end
						end
						local bR = bN("Packets")
						if type(bR) == "table" and type(bR[bQ]) == "table" then
							local bS = bR[bQ]
							for _, bT in _ip({ "id", "Id", "_id", "packetId", "packetID", "ID" }) do
								local bU = bS[bT]
								if type(bU) == "number" and bU > 0 then
									ba[bQ] = bU
									return bU
								end
							end
						end
						return nil
					end
					local function bQ(bR)
						bR = bR or {}
						if bR.loadCache then
							local bS = bC("ASTER/Booga/packet_ids.json")
							if type(bS) == "table" and type(bS.packets) == "table" then
								for k, v in _pr(bS.packets) do
									if type(k) == "string" and type(v) == "number" and v > 0 and not ba[k] then
										ba[k] = v
									end
								end
							end
						end
						local bS = bN("Packets")
						if type(bS) == "table" then
							for k, bT in _pr(bS) do
								if type(k) == "string" and type(bT) == "table" then
									for _, bU in _ip({ "id", "Id", "_id", "packetId", "packetID", "ID" }) do
										local bV = bT[bU]
										if type(bV) == "number" and bV > 0 then
											ba[k] = bV
											break
										end
									end
								end
							end
						end
						return ba
					end
					bQ({ loadCache = _T, silent = _T })
					local bR = {}
					local bS = {}
					local function bT()
						for _, bU in _ip({ "ItemIDS", "ItemData", "Items", "Recipes", "CraftData" }) do
							local bV = bN(bU)
							if type(bV) == "table" then
								for k, v in _pr(bV) do
									if type(k) == "string" and type(v) == "number" and v > 0 then
										bR[k] = v
										bS[v] = k
									elseif type(k) == "string" and type(v) == "table" then
										local bW = _tn(v.id or v.Id or v.ID or v.ItemID or v.itemId)
										if bW and bW > 0 then
											bR[k] = bW
											bS[bW] = k
										end
									elseif
										type(k) == "number"
										and type(v) == "table"
										and type(v.name or v.Name) == "string"
									then
										local nm = v.name or v.Name
										bR[nm] = k
										bS[k] = nm
									end
								end
							end
						end
						for k, v in _pr(bG) do
							if type(k) == "string" and type(v) == "number" and v > 0 and not bR[k] then
								bR[k] = v
								bS[v] = k
							end
						end
					end
					bT()
					local function bU(bV)
						if type(bV) ~= "string" or bV == "" then
							return nil
						end
						if bR[bV] then
							return bR[bV]
						end
						local bW = bV:lower():gsub("^%s*(.-)%s*$", "%1")
						for k, v in _pr(bR) do
							if k:lower() == bW then
								bR[bV] = v
								return v
							end
						end
						if aP.getItemIdByName then
							local id = aP.getItemIdByName(bV)
							if type(id) == "number" and id > 0 then
								bR[bV] = id
								bS[id] = bV
								return id
							end
						end
						local pg = a6 and a6:FindFirstChildOfClass("PlayerGui")
						if pg then
							for _, bX in _ip(pg:GetDescendants()) do
								local nm = bX.Name
								if nm:lower() == bW then
									local bY = bX:GetAttribute("ItemID")
										or bX:GetAttribute("itemID")
										or bX:GetAttribute("ID")
									local bZ = _tn(bY)
									if bZ and bZ > 0 then
										bR[bV] = bZ
										bS[bZ] = bV
										bG[bV] = bZ
										return bZ
									end
								end
							end
						end
						return nil
					end
					local function bV(...)
						for i = 1, _sl("#", ...) do
							local bW = _sl(i, ...)
							local bX = bP(bW)
							if bX then
								return bX, bW
							end
						end
						return nil, nil
					end
					local function bW(bX, bY, cf)
						local bZ = cf.Position
						local rx, ry, rz = cf:ToOrientation()
						buffer.writef32(bX, bY, bZ.X)
						buffer.writef32(bX, bY + 4, bZ.Y)
						buffer.writef32(bX, bY + 8, bZ.Z)
						buffer.writei16(bX, bY + 12, _mc(_mf(rx * 1000), -32767, 32767))
						buffer.writei16(bX, bY + 14, _mc(_mf(ry * 1000), -32767, 32767))
						buffer.writei16(bX, bY + 16, _mc(_mf(rz * 1000), -32767, 32767))
					end
					local function bX(bY)
						local bZ = bN("Packets")
						if type(bZ) == "table" and type(bZ[bY]) == "table" and type(bZ[bY].send) == "function" then
							local ok = aT("Packet:" .. bY, bZ[bY].send)
							if ok then
								return _T
							end
						end
						local b0 = bO()
						local b1 = bP(bY)
						if b0 and b1 then
							local b2 = buffer.create(2)
							buffer.writeu8(b2, 0, 0)
							buffer.writeu8(b2, 1, b1)
							aT("ByteNet:" .. bY, b0.FireServer, b0, b2)
							return _T
						end
						return _F
					end
					local function bY(bZ, b0)
						local b1 = type(bZ) == "number" and bZ or bU(_ts(bZ or ""))
						if not b1 or b1 <= 0 then
							return _F
						end
						local b2 = _mx(1, _mf(_tn(b0) or 1))
						local b3 = bO()
						local b4 = bP("UseBagItem")
						if b3 and b4 then
							local b5 = buffer.create(8)
							buffer.writeu8(b5, 0, 0)
							buffer.writeu8(b5, 1, b4)
							buffer.writeu32(b5, 2, b2)
							buffer.writeu16(b5, 6, b1)
							aT("ByteNet:UseBagItem", b3.FireServer, b3, b5)
							return _T
						end
						local b5 = bN("Packets")
						if
							type(b5) == "table"
							and type(b5.UseBagItem) == "table"
							and type(b5.UseBagItem.send) == "function"
						then
							aT("Packet:UseBagItem", b5.UseBagItem.send, { itemID = b1, amount = b2 })
							return _T
						end
						return _F
					end
					local function bZ(b0)
						local b1 = type(b0) == "number" and b0 or bU(_ts(b0 or ""))
						if not b1 or b1 <= 0 then
							return _F
						end
						local b2 = bO()
						local b3 = bP("CraftItem")
						if b2 and b3 then
							local b4 = buffer.create(4)
							buffer.writeu8(b4, 0, 0)
							buffer.writeu8(b4, 1, b3)
							buffer.writeu16(b4, 2, b1)
							aT("ByteNet:CraftItem", b2.FireServer, b2, b4)
							return _T
						end
						local b4 = bN("Packets")
						if
							type(b4) == "table"
							and type(b4.CraftItem) == "table"
							and type(b4.CraftItem.send) == "function"
						then
							aT("Packet:CraftItem", b4.CraftItem.send, b1)
							return _T
						end
						return _F
					end
					local function b0(b1)
						local b2 = type(b1) == "number" and b1 or bU(_ts(b1 or ""))
						local b3 = bO()
						local b4 = bV("CraftPotion", "CraftItem")
						if b3 and b4 and b2 and b2 > 0 then
							local b5 = buffer.create(4)
							buffer.writeu8(b5, 0, 0)
							buffer.writeu8(b5, 1, b4)
							buffer.writeu16(b5, 2, b2)
							aT("ByteNet:CraftPotion", b3.FireServer, b3, b5)
							return _T
						end
						local b5 = bN("Packets")
						if
							type(b5) == "table"
							and type(b5.CraftPotion) == "table"
							and type(b5.CraftPotion.send) == "function"
							and b2
						then
							aT("Packet:CraftPotion", b5.CraftPotion.send, b2)
							return _T
						end
						return _F
					end
					local function b1(b2, cf)
						if type(b2) ~= "string" or #b2 == 0 or _tf(cf) ~= "CFrame" then
							return _F
						end
						local b3 = bO()
						local b4 = bP("PlaceStructure")
						if b3 and b4 then
							local b5 = #b2
							local b6 = buffer.create(4 + b5 + 18)
							buffer.writeu8(b6, 0, 0)
							buffer.writeu8(b6, 1, b4)
							buffer.writeu16(b6, 2, b5)
							buffer.writestring(b6, 4, b2)
							bW(b6, 4 + b5, cf)
							aT("ByteNet:PlaceStructure", b3.FireServer, b3, b6)
							return _T
						end
						local b5 = bN("Packets")
						if
							type(b5) == "table"
							and type(b5.PlaceStructure) == "table"
							and type(b5.PlaceStructure.send) == "function"
						then
							aT("Packet:PlaceStructure", b5.PlaceStructure.send, { buildingName = b2, cframe = cf })
							return _T
						end
						return _F
					end
					local b2 = buffer.create(8)
					local function b3(b4, b5)
						local b6 = _tn(b4)
						local b7 = _tn(b5) or 0
						if not b6 or b6 <= 0 then
							return _F
						end
						local b8 = bO()
						local b9 = bP("InteractStructure")
						if b8 and b9 then
							buffer.writeu8(b2, 0, 0)
							buffer.writeu8(b2, 1, b9)
							buffer.writeu32(b2, 2, b6)
							buffer.writeu16(b2, 6, _mc(_mf(b7), 0, 65535))
							aT("ByteNet:InteractStructure", b8.FireServer, b8, b2)
							return _T
						end
						local b_ = bN("Packets")
						if
							type(b_) == "table"
							and type(b_.InteractStructure) == "table"
							and type(b_.InteractStructure.send) == "function"
						then
							aT("Packet:InteractStructure", b_.InteractStructure.send, { entityID = b6, itemID = b7 })
							return _T
						end
						return _F
					end
					local function b4(b5)
						local b6 = _tn(b5)
						if not b6 or b6 <= 0 then
							return _F
						end
						local b7 = bO()
						local b8 = bV("Pickup", "PickupItem")
						if b7 and b8 then
							local b9 = buffer.create(6)
							buffer.writeu8(b9, 0, 0)
							buffer.writeu8(b9, 1, b8)
							buffer.writeu32(b9, 2, b6)
							aT("ByteNet:Pickup", b7.FireServer, b7, b9)
							return _T
						end
						local b9 = bN("Packets")
						if
							type(b9) == "table"
							and type(b9.Pickup) == "table"
							and type(b9.Pickup.send) == "function"
						then
							aT("Packet:Pickup", b9.Pickup.send, b6)
							return _T
						end
						return _F
					end
					local function b5(b6, b7)
						local b8 = type(b6) == "number" and b6 or bU(_ts(b6 or ""))
						if not b8 or b8 <= 0 then
							return _F
						end
						local b9 = bO()
						local b_ = bV("DropBagItem", "DropItem")
						local ca = _mx(1, _mf(_tn(b7) or 1))
						if b9 and b_ then
							local cb = buffer.create(8)
							buffer.writeu8(cb, 0, 0)
							buffer.writeu8(cb, 1, b_)
							buffer.writeu32(cb, 2, ca)
							buffer.writeu16(cb, 6, b8)
							aT("ByteNet:DropBagItem", b9.FireServer, b9, cb)
							return _T
						end
						local cb = bN("Packets")
						local cc = type(cb) == "table" and (cb.DropBagItem or cb.DropItem)
						if type(cc) == "table" and type(cc.send) == "function" then
							aT("Packet:DropBagItem", cc.send, { itemID = b8, amount = ca })
							return _T
						end
						return _F
					end
					local function b6()
						if bI and bI.Parent then
							return bI
						end
						bI = a5:FindFirstChild("Deployables") or a5:FindFirstChild("Structures")
						return bI
					end
					local function b7()
						if bJ and bJ.Parent then
							return bJ
						end
						bJ = a5:FindFirstChild("Crops") or a5:FindFirstChild("Plants")
						return bJ
					end
					local function b8()
						if bK and bK.Parent then
							return bK
						end
						bK = a5:FindFirstChild("Resources")
						return bK
					end
					local function b9()
						if bL and bL.Parent then
							return bL
						end
						bL = a5:FindFirstChild("Items")
						return bL
					end
					local function b_()
						if bM and bM.Parent then
							return bM
						end
						bM = a5:FindFirstChild("Critters")
						return bM
					end
					local function ca(cb)
						if _tf(cb) ~= "Instance" or not cb.Parent then
							return nil
						end
						local cc = bH[cb]
						if cc then
							return cc
						end
						for _, ce in _ip({ "EntityID", "NetworkId", "networkId", "NetworkID", "ID", "Id", "Eid", "EntityId" }) do
							local ci = cb:GetAttribute(ce)
							local cj = _tn(ci)
							if cj and _mf(cj) > 0 then
								local id = _mf(cj)
								bH[cb] = id
								return id
							end
						end
						for _, ce in _ip({ "ID", "NetworkID", "EntityID", "Eid", "EntityId" }) do
							local ci = cb:FindFirstChild(ce, _T)
							if ci and (ci:IsA("IntValue") or ci:IsA("NumberValue")) then
								local cj = _tn(ci.Value)
								if cj and _mf(cj) > 0 then
									local id = _mf(cj)
									bH[cb] = id
									return id
								end
							end
						end
						return nil
					end
					local function cb(cc)
						if _tf(cc) ~= "Instance" then
							return 0
						end
						local ce = cc:FindFirstChild("QuantityImage")
						if ce then
							local ci = ce:FindFirstChild("QuantityText")
							if ci and ci:IsA("TextLabel") and ci.Text ~= "" then
								local cj = ci.Text:gsub("%D", "")
								local n = _tn(cj)
								if n then
									return n
								end
							end
						end
						local ci =
							_tn(cc:GetAttribute("Quantity") or cc:GetAttribute("Amount") or cc:GetAttribute("Count"))
						if ci then
							return ci
						end
						for _, cj in _ip(cc:GetDescendants()) do
							if
								cj:IsA("TextLabel")
								and (
									cj.Name:lower():find("quant")
									or cj.Name:lower():find("count")
									or cj.Name:lower():find("amt")
								)
							then
								local ck = cj.Text:gsub("%D", "")
								local n = _tn(ck)
								if n then
									return n
								end
							end
						end
						return 1
					end
					local function cc(ce)
						if type(ce) ~= "string" or ce == "" then
							return nil, 0
						end
						local pg = a6 and a6:FindFirstChildOfClass("PlayerGui")
						if not pg then
							return nil, 0
						end
						local ci = ce:lower()
						local cj = pg:FindFirstChild("MainGui") or pg:FindFirstChild("Inventory") or pg
						local ck = {}
						for _, cl in _ip({ "RightPanel", "Inventory", "Bag", "Lists", "ItemList", "Hotbar" }) do
							local cm = cj:FindFirstChild(cl, _T)
							if cm then
								_tin(ck, cm)
							end
						end
						if #ck == 0 then
							_tin(ck, pg)
						end
						for _, cl in _ip(ck) do
							for _, cm in _ip(cl:GetDescendants()) do
								if cm:IsA("GuiObject") then
									local cn = cm.Name:lower()
									local co = cm:GetAttribute("ItemName") or cm:GetAttribute("Name")
									local cq = (cn == ci) or (type(co) == "string" and co:lower() == ci)
									if not cq and cm:IsA("TextButton") and cm.Text:lower() == ci then
										cq = _T
									end
									if cq then
										local ct = cb(cm)
										return cm, ct
									end
								end
							end
						end
						return nil, 0
					end
					local function ce(ci)
						if type(ci) ~= "string" or ci == "" then
							return _F
						end
						local cj = ci:lower()
						local ch = bq()
						if ch then
							if ch:FindFirstChild(ci) then
								return _T
							end
							local ck = ch:FindFirstChild("Tools")
							if ck and ck:FindFirstChild(ci) then
								return _T
							end
							for _, cl in _ip(ch:GetChildren()) do
								if
									(cl:IsA("Tool") or cl:IsA("Model") or cl:IsA("Accessory"))
									and cl.Name:lower() == cj
								then
									return _T
								end
							end
						end
						local ck = a5:FindFirstChild("Players")
						if ck and a6 then
							local cl = ck:FindFirstChild(a6.Name)
							if cl then
								local cm = cl:FindFirstChild("Tools")
								if cm and cm:FindFirstChild(ci) then
									return _T
								end
							end
						end
						local bp = a6 and a6:FindFirstChildOfClass("Backpack")
						if bp and bp:FindFirstChild(ci) then
							return _T
						end
						return _F
					end
					local function ci(cj)
						local ck = cj or a6
						local cl = {}
						local ch = ck and ck.Character
						if ch then
							for _, cm in _ip(ch:GetChildren()) do
								local cn = cm:GetAttribute("ItemID")
									or cm:GetAttribute("itemID")
									or cm:GetAttribute("ID")
								local co = _tn(cn)
								if co then
									cl[co] = _T
								end
							end
						end
						return cl
					end
					bc.Exec = be
					bc.Notify = bf
					bc.HasControl = bh
					bc.EnsureToggle = bi
					bc.EnsureSlider = bj
					bc.EnsureDropdown = bk
					bc.EnsureMultiDropdown = bl
					bc.EnsureInput = bm
					bc.EnsureButton = bo
					bc.GetChar = bq
					bc.GetHum = br
					bc.GetRoot = bs
					bc.IsAlive = bt
					bc.PosOf = bu
					bc.PartOf = bw
					bc.SafeFirePrompt = by
					bc.SafeFireClick = bz
					bc.SafeFireSignal = bA
					bc.ReadJsonFile = bC
					bc.WriteJsonFile = bD
					bc.SyncPacketIDs = bQ
					bc.GetPacketId = bP
					bc.ResolvePacketId = bV
					bc.AutoDiscoverItemID = bU
					bc.CraftNameToID = bR
					bc.IdToCraftName = bS
					bc.SendUseBagItem = bY
					bc.SendCraftItem = bZ
					bc.SendCraftPotion = b0
					bc.SendPlaceStructure = b1
					bc.SendInteractStructure = b3
					bc.SendPickupPacket = b4
					bc.SendDropBagItem = b5
					bc.GetWorkspaceDeployables = b6
					bc.GetWorkspaceCrops = b7
					bc.GetWorkspaceResources = b8
					bc.GetWorkspaceItems = b9
					bc.GetWorkspaceCritters = b_
					bc.GetEntityId = ca
					bc.GetInventorySlotAndCount = cc
					bc.IsToolEquipped = ce
					bc.GetEquippedItemIds = ci
					do
						local cj = {}
						bc.Heal = cj
						local ck = {
							"Bloodfruit",
							"Jelly",
							"Coconut",
							"Bluefruit",
							"Apple",
							"Lemon",
							"Strawberry",
							"Berry",
							"Carrot",
							"Cloudberry",
							"Sunfruit",
							"Oddberry",
							"Prickly Pear",
						}
						local cl = {
							["Bloodfruit"] = { hp = 25, hunger = 10 },
							["Jelly"] = { hp = 35, hunger = 15 },
							["Coconut"] = { hp = 8, hunger = 18 },
							["Bluefruit"] = { hp = 12, hunger = 10 },
							["Berry"] = { hp = 4, hunger = 8 },
							["Carrot"] = { hp = 8, hunger = 15 },
							["Apple"] = { hp = 10, hunger = 14 },
							["Lemon"] = { hp = 7, hunger = 10 },
							["Strawberry"] = { hp = 9, hunger = 12 },
							["Cooked Meat"] = { hp = 18, hunger = 45 },
							["Cooked Fish"] = { hp = 16, hunger = 38 },
							["Bread"] = { hp = 15, hunger = 40 },
						}
						local cm = {}
						local cn = _F
						local co = 0
						local cq = 0
						local ct = 0
						local cu = nil
						local cv = 0
						local cw = 0
						local cz = nil
						local cA = nil
						local function cB()
							table.clear(cm)
						end
						local function cC(cD)
							if type(cD) ~= "string" or cD == "" then
								return nil
							end
							if cm[cD] ~= nil then
								return cm[cD] or nil
							end
							local id = bU(cD)
							cm[cD] = id or _F
							return id
						end
						local function cD()
							local cE = aU("HealFruit", "Bloodfruit")
							local cF, cG = cc(cE)
							if cF and cG > 0 and cC(cE) then
								return cE, cG
							end
							if cC(cE) and not cF then
								return cE, 1
							end
							for _, cH in _ip(ck) do
								if cH ~= cE then
									local cI, cJ = cc(cH)
									if cI and cJ > 0 and cC(cH) then
										return cH, cJ
									end
								end
							end
							return cE, 0
						end
						local function cE()
							local cF = aU("AutoHealType", "Normal")
							if cF == "SwingTool" then
								aS.AutoHealType = "SwingHeal AnimationOnly"
								return "SwingHeal AnimationOnly"
							end
							return cF
						end
						local function cF()
							local ch = bq()
							if not ch then
								return _F
							end
							for _, cG in _ip(ch:GetChildren()) do
								if cG:IsA("Tool") or cG:IsA("Model") then
									local nm = cG.Name:lower()
									if
										nm:find("rock")
										or nm:find("axe")
										or nm:find("pick")
										or nm:find("club")
										or nm:find("sword")
										or nm:find("hammer")
										or nm:find("hoe")
									then
										return _T
									end
								end
							end
							return _F
						end
						local function cG()
							local cH = os.clock()
							if cH - cw < 0.4 then
								return
							end
							cw = cH
							local ch = bq()
							if not ch then
								return
							end
							if ch ~= cz then
								cz = ch
								cA = nil
							end
							if not cA then
								local cI = ch:FindFirstChildOfClass("Humanoid")
								local cJ = cI
									and (cI:FindFirstChildOfClass("Animator") or cI:FindFirstChild("Animator"))
								if cJ then
									local cK = _iw("Animation")
									cK.AnimationId = "rbxassetid://10761451679"
									local ok, cL = _pc(cJ.LoadAnimation, cJ, cK)
									if ok and cL then
										cA = cL
									end
								end
							end
							if cA then
								_pc(cA.Play, cA)
							end
						end
						local function cH()
							local cI = a6 and (a6:GetAttribute("Hunger") or a6:GetAttribute("Food"))
							if type(cI) == "number" then
								return cI
							end
							local ch = bq()
							if ch then
								local cJ = ch:GetAttribute("Hunger") or ch:GetAttribute("Food")
								if type(cJ) == "number" then
									return cJ
								end
							end
							local pg = a6 and a6:FindFirstChildOfClass("PlayerGui")
							if pg then
								local cJ = pg:FindFirstChild("MainGui")
								local cK = cJ and (cJ:FindFirstChild("Stats") or cJ:FindFirstChild("BottomBar") or cJ)
								if cK then
									local cL = cK:FindFirstChild("Hunger", _T) or cK:FindFirstChild("FoodBar", _T)
									if cL then
										local cM = cL:FindFirstChild("Fill")
											or cL:FindFirstChild("Slider")
											or cL:FindFirstChildWhichIsA("Frame")
										if cM and cM:IsA("GuiObject") then
											return _mc(cM.Size.X.Scale * 100, 0, 100)
										end
									end
								end
							end
							return nil
						end
						local function cI(cJ, cK)
							local cL = cJ or aU("WasteFruit", "Bloodfruit")
							if not cC(cL) then
								return 0
							end
							local cM = _mx(0, _tn(cK) or 0)
							local cN, cO = cc(cL)
							if not cN or not cO or cO <= cM then
								return 0
							end
							local cP = cO - cM
							if cP > 20 then
								cP = 20
							end
							if cP >= 1 then
								if not aU("WasteFruitsEnabled", _F) and not aU("EatCapEnabled", _F) then
									return 0
								end
								for _ = 1, cP do
									bY(cL, 1)
								end
								return cP
							end
							return 0
						end
						local function cJ()
							if not aU("AutoHealEnabled", _F) then
								cn = _F
								return
							end
							cn = _T
							local cK = br()
							if not cK or cK.MaxHealth <= 0 or cK.Health <= 0 then
								cu = nil
								return
							end
							local hp = cK.Health
							local cL = cK.MaxHealth
							local cM = (hp / cL) * 100
							local cN = os.clock()
							if cu and hp < cu - 4 then
								cv = cN
							end
							cu = hp
							local cO = _tn(aU("HealThreshold", 65)) or 65
							if cM <= cO then
								local cP = aU("SmartHealEnabled", _F)
								local cQ = _tn(aU("HealDoubleHitWindow", 0.25)) or 0.25
								local cR = (cN - cv) <= cQ
								local cS = cP and (cR and 0.06 or 0.09) or (_tn(aU("HealCooldown", 0.14)) or 0.14)
								if cN - co >= cS then
									co = cN
									local cT = cD()
									if cT then
										bY(cT, 1)
										if cP and (cM <= 45 or cR) then
											bY(cT, 1)
										end
										if cE() == "SwingHeal AnimationOnly" and cF() then
											cG()
										end
									end
								end
							end
						end
						local function cK()
							if not aU("AutoEatEnabled", _F) then
								return
							end
							local cL = os.clock()
							if cL - cq < 1.25 then
								return
							end
							if not bt() then
								return
							end
							local cM = cH()
							local cN = _tn(aU("EatThreshold", 60)) or 60
							if type(cM) == "number" and cM <= cN then
								cq = cL
								local cO = aU("EatFruit", "Berry")
								local cP, cQ = cc(cO)
								if not cP or cQ <= 0 then
									for cR, _ in _pr(cl) do
										local cS, cT = cc(cR)
										if cS and cT > 0 then
											cO = cR
											break
										end
									end
								end
								bY(cO, 1)
							end
						end
						local function cL()
							if not aU("WasteFruitsEnabled", _F) and not aU("EatCapEnabled", _F) then
								return
							end
							local cM = os.clock()
							if cM - ct < 0.75 then
								return
							end
							ct = cM
							cI(aU("WasteFruit", "Bloodfruit"), aU("EatCapAmount", 100))
						end
						local function cM()
							aS.AutoHealEnabled = _T
							cn = _T
						end
						local function cN()
							aS.AutoHealEnabled = _F
							cn = _F
						end
						if a7 and type(a7.AddGroupbox) == "function" then
							local cO = a7:AddGroupbox("Smart Heal & Food Cap", "heart-pulse")
							bk(cO, "AutoHealType", {
								Text = "Heal Mode",
								Values = { "Normal", "SwingHeal AnimationOnly" },
								Default = "Normal",
								Callback = function(cP)
									if type(cP) == "string" then
										aS.AutoHealType = cP
									end
								end,
							})
							bj(cO, "HealDoubleHitWindow", {
								Text = "Smart Double-Hit Window (s)",
								Default = 0.25,
								Min = 0.05,
								Max = 1.0,
								Decimals = 2,
								Callback = function(cP)
									aS.HealDoubleHitWindow = _tn(cP) or 0.25
								end,
							})
							bi(cO, "WasteFruitsEnabled", {
								Text = "Waste Excess Fruits",
								Description = "Consumes selected fruit above cap for XP / space",
								Default = _F,
								Callback = function(cP)
									aS.WasteFruitsEnabled = cP
								end,
							})
							bk(cO, "WasteFruit", {
								Text = "Waste Fruit",
								Values = ck,
								Default = "Bloodfruit",
								Callback = function(cP)
									if type(cP) == "string" then
										aS.WasteFruit = cP
									end
								end,
							})
							bi(cO, "EatCapEnabled", {
								Text = "Eat Cap Enforcement",
								Default = _F,
								Callback = function(cP)
									aS.EatCapEnabled = cP
								end,
							})
							bj(cO, "EatCapAmount", {
								Text = "Fruit Keep Cap",
								Default = 100,
								Min = 0,
								Max = 500,
								Decimals = 0,
								Callback = function(cP)
									aS.EatCapAmount = _tn(cP) or 100
								end,
							})
						end
						cj.StartAutoHeal = cM
						cj.StopAutoHeal = cN
						cj.StepAutoHeal = cJ
						cj.StepAutoEat = cK
						cj.StepWasteFruits = cL
						cj.WasteExcessFruits = cI
						cj.InvalidateCache = cB
						cj.ReadHungerPercent = cH
						cj.IsRunning = function()
							return cn
						end
					end
					do
						local cj = {}
						bc.Pickup = cj
						local ck = {
							["God Halo"] = _T,
							["God Chestplate"] = _T,
							["God Legs"] = _T,
							["God Bag"] = _T,
							["God Axe"] = _T,
							["God Pick"] = _T,
							["God Rock"] = _T,
							["Void Shard"] = _T,
							["Crystal Chunk"] = _T,
							["Emerald"] = _T,
							["Pink Diamond"] = _T,
							["Magnetite"] = _T,
							["Gold"] = _T,
							["Raw Gold"] = _T,
							["Essence"] = _T,
						}
						local cl = "ASTER/Booga/chest_slots.json"
						local cm = 1
						local cn = {}
						local co = 0
						local cq = 0
						local ct = 0
						local cu = 0
						local cv = 0
						local cw = _F
						local function cz(s)
							return _ts(s or ""):match("^%s*(.-)%s*$") or ""
						end
						local function cA(cB)
							local cC = {}
							local cD = _ts(cB or "")
							for cE in cD:gmatch("[^,;]+") do
								local cF = cz(cE):lower()
								if cF ~= "" then
									cC[#cC + 1] = cF
								end
							end
							return cC
						end
						local function cB()
							local cC = bC(cl)
							if type(cC) == "table" and type(cC.ChestSlots) == "table" then
								local cD = {}
								for cE, cF in _ip(cC.ChestSlots) do
									if type(cF) == "table" then
										local p = nil
										if
											type(cF.pos) == "table"
											and _tn(cF.pos.X)
											and _tn(cF.pos.Y)
											and _tn(cF.pos.Z)
										then
											p = _vn(cF.pos.X, cF.pos.Y, cF.pos.Z)
										end
										local cG = {}
										if type(cF.items) == "table" then
											for k, v in _pr(cF.items) do
												if type(k) == "number" and type(v) == "string" and v ~= "" then
													cG[v] = _T
												elseif type(k) == "string" and v == _T and k ~= "" then
													cG[k] = _T
												end
											end
										end
										cD[cE] = { pos = p, items = cG }
									end
								end
								aS.ChestSlots = cD
							end
						end
						cB()
						local function cC(cD)
							local cE = {}
							for cF, cG in _ip(cD or {}) do
								local cH = { items = {} }
								if cG.pos and _tf(cG.pos) == "Vector3" then
									cH.pos = { X = cG.pos.X, Y = cG.pos.Y, Z = cG.pos.Z }
								end
								for cI, cJ in _pr(cG.items or {}) do
									if cJ and _ts(cI) ~= "" then
										_tin(cH.items, _ts(cI))
									end
								end
								table.sort(cH.items)
								cE[cF] = cH
							end
							return cE
						end
						local function cD()
							bD(cl, { ChestSlots = cC(aS.ChestSlots) })
						end
						local function cE()
							local cF = aS.ChestSlots or {}
							if cm >= 1 and cm <= #cF then
								return cF[cm]
							end
							if #cF > 0 then
								cm = 1
								return cF[1]
							end
							return nil
						end
						local function cF(cG)
							if not cG or type(cG.items) ~= "table" then
								return "none"
							end
							local cH = {}
							for k, v in _pr(cG.items) do
								if v then
									_tin(cH, _ts(k))
								end
							end
							if #cH == 0 then
								return "none"
							end
							table.sort(cH)
							return _tcc(cH, "+")
						end
						local function cG(cH, cI)
							if not cH or not cH.items or not cI then
								return _F
							end
							local cJ = _slw(cI.Name or "")
							if cJ == "" then
								return _F
							end
							for cK, cL in _pr(cH.items) do
								if cL then
									local cM = _ts(cK)
									if cM == "MSeesxusK" or cM:lower() == "essence" then
										if cJ:find("essence", 1, _T) then
											return _T
										end
									elseif cM ~= "" and _slw(cM) == cJ then
										return _T
									end
								end
							end
							return _F
						end
						local function cH(cI)
							if _tf(cI) ~= "Vector3" then
								return
							end
							aS.ChestSlots = aS.ChestSlots or {}
							local cJ = nil
							for cK, cL in _ip(aS.ChestSlots) do
								if cL.pos and (cL.pos - cI).Magnitude < 5 then
									cJ = cK
									break
								end
							end
							if cJ then
								_trm(aS.ChestSlots, cJ)
								cm = _mx(1, _mn(cm, #aS.ChestSlots))
							else
								_tin(aS.ChestSlots, { pos = cI, items = {} })
								cm = #aS.ChestSlots
							end
							cD()
						end
						local function cI()
							local cJ = {}
							for k, cK in _pr(cn) do
								if cK and cK > 0 then
									cJ[#cJ + 1] = _sf("%s (%d)", _ts(k), cK)
								end
							end
							if #cJ == 0 then
								return "Nothing yet"
							end
							table.sort(cJ)
							return _tcc(cJ, ", ")
						end
						local function cJ(cK)
							local cL = bs()
							local cM = b6()
							if not cL or not cM then
								return nil, math.huge
							end
							local cN = _tn(cK) or 60
							local cO = nil
							for _, cP in _ip(cM:GetChildren()) do
								local nm = cP.Name
								if (nm:find("Chest") or nm:find("Box")) and not nm:find("Plant Box") then
									local p = bu(cP)
									if p then
										local d = (p - cL.Position).Magnitude
										if d < cN then
											cN = d
											cO = cP
										end
									end
								end
							end
							return cO, cN
						end
						local function cK(cL, cM, cN)
							if not cL or not cL.Parent then
								return _F
							end
							local nm = cL.Name
							if cN then
								if ck[nm] then
									return _T
								end
								local cO = nm:lower()
								if
									cO:find("god", 1, _T)
									or cO:find("essence", 1, _T)
									or cO:find("gold", 1, _T)
									or cO:find("crystal", 1, _T)
									or cO:find("void", 1, _T)
								then
									return _T
								end
								return _F
							end
							if #cM > 0 then
								local cO = nm:lower()
								for _, cP in _ip(cM) do
									if cO:find(cP, 1, _T) then
										return _T
									end
								end
								return _F
							end
							return _T
						end
						local function cL(cM, cN)
							local cO = bs()
							if not cO then
								return {}
							end
							local cP = cO.Position
							local cQ = cM * cM
							local cR = _mx(1, _mf(_tn(cN) or 12))
							local cS = cA(aU("CustomPickupFilter", ""))
							local cT = aU("GodLootPickUpEnabled", _F)
							local cU = {}
							local cV = {}
							local function cW(cX)
								if #cV >= cR * 2 then
									return
								end
								if not cX or not cX.Parent then
									return
								end
								local cY = ca(cX)
								local cZ = cY or cX
								if cU[cZ] then
									return
								end
								local c0 = cX:FindFirstChild("Pickup") ~= nil
									or cX:FindFirstChildWhichIsA("ProximityPrompt", _T) ~= nil
									or cX:FindFirstChildWhichIsA("ClickDetector", _T) ~= nil
									or cX:GetAttribute("Pickupable") == _T
									or (bL and cX.Parent == bL)
								if not c0 then
									return
								end
								if not cK(cX, cS, cT) then
									return
								end
								local p = bu(cX)
								if not p then
									return
								end
								local c1 = p - cP
								local c2 = c1.X * c1.X + c1.Y * c1.Y + c1.Z * c1.Z
								if c2 <= cQ then
									cU[cZ] = _T
									_tin(cV, { item = cX, eid = cY, name = cX.Name, distSq = c2 })
								end
							end
							local cX = b9()
							if cX then
								for _, cY in _ip(cX:GetChildren()) do
									cW(cY)
								end
							end
							for _, cY in _ip(a5:GetChildren()) do
								if cY:FindFirstChild("Pickup") or cY:GetAttribute("Pickupable") == _T then
									cW(cY)
								end
							end
							table.sort(cV, function(a, b)
								return (a.distSq or 0) < (b.distSq or 0)
							end)
							if #cV > cR then
								for i = #cV, cR + 1, -1 do
									cV[i] = nil
								end
							end
							return cV
						end
						local function cM(cN)
							local cO = 0
							for _, cP in _ip(cN) do
								local cQ = cP.item
								if cQ and cQ.Parent then
									local ok = _F
									if cP.eid then
										ok = b4(cP.eid)
									end
									if not ok then
										local cR = cQ:FindFirstChildWhichIsA("ProximityPrompt", _T)
										if cR then
											ok = by(cR)
										else
											local cd = cQ:FindFirstChildWhichIsA("ClickDetector", _T)
											if cd then
												ok = bz(cd)
											end
										end
									end
									if ok then
										cO += 1
									end
								end
							end
							return cO
						end
						local function cN()
							if not aU("AutoPickupEnabled", _F) and not aU("ChestPickupEnabled", _F) then
								return
							end
							local cO = os.clock()
							local cP = _mx(0.05, _tn(aU("PickupDelay", aU("PickupLoopDelay", 0.15))) or 0.15)
							if cO - co < cP then
								return
							end
							if not bt() then
								return
							end
							co = cO
							local cQ = _tn(aU("PickupRange", 28)) or 28
							local cR = _tn(aU("PickupBatchSize", 12)) or 12
							local cS = cL(cQ, cR)
							if #cS > 0 then
								cM(cS)
							end
						end
						local function cO()
							local cP = aU("TeleportGoldToChest", _F)
							local cQ = aU("TeleportEssenceToChest", _F)
							if not cP and not cQ then
								return
							end
							local cR = os.clock()
							local cS = bs()
							if not cS then
								return
							end
							local cT = cJ(60)
							if not cT then
								local cU = cE()
								if cU and cU.pos then
									cT = {
										GetPivot = function()
											return _cf(cU.pos)
										end,
									}
								end
							end
							if not cT then
								return
							end
							local cU = _tf(cT) == "Instance" and bu(cT) or cT:GetPivot().Position
							if not cU then
								return
							end
							local cV = b9()
							if not cV then
								return
							end
							if cQ and cR - cu >= 0.45 then
								cu = cR
								for _, cW in _ip(cV:GetChildren()) do
									if cW.Name:lower():find("essence", 1, _T) then
										local p = bw(cW)
										if p and (p.Position - cS.Position).Magnitude <= 45 then
											p.CFrame = _cf(cU + _vn(0, 2, 0))
											cn["Essence"] = (cn["Essence"] or 0) + 1
										end
									end
								end
							end
							if cP and cR - cv >= 0.45 then
								cv = cR
								for _, cW in _ip(cV:GetChildren()) do
									local cX = cW.Name:lower()
									if cX:find("gold", 1, _T) then
										local p = bw(cW)
										if p and (p.Position - cS.Position).Magnitude <= 45 then
											p.CFrame = _cf(cU + _vn(0, 2, 0))
											cn[cW.Name] = (cn[cW.Name] or 0) + 1
										end
									end
								end
							end
						end
						local function cP()
							if not aU("AutoChestEnabled", _F) then
								cw = _F
								return
							end
							cw = _T
							local cQ = os.clock()
							if cQ - ct < 0.45 then
								return
							end
							ct = cQ
							local cR = bs()
							local cS = b6()
							if not cR or not cS then
								return
							end
							local cT = cz(aU("AutoChestSelectedChest", "")):lower()
							for _, cU in _ip(cS:GetChildren()) do
								local cV = cU.Name:lower()
								if cV:find("chest", 1, _T) and not cV:find("plant box", 1, _T) then
									if cT == "" or cT == "all" or cV:find(cT, 1, _T) then
										local p = bu(cU)
										if p and (p - cR.Position).Magnitude <= 28 then
											local cW = ca(cU)
											local cX = cE()
											if cW and cX and cX.items then
												for cY, on in _pr(cX.items) do
													if on then
														local cZ = bU(cY)
														if cZ then
															b3(cW, cZ)
														end
													end
												end
											end
											local cY = cU:FindFirstChildWhichIsA("ProximityPrompt", _T)
											if cY then
												by(cY)
											end
										end
									end
								end
							end
						end
						local function cQ()
							if not aU("AutoDropEnabled", _F) then
								return
							end
							local cR = os.clock()
							if cR - cq < 0.4 then
								return
							end
							cq = cR
							local cS = cz(aU("DropItemName", ""))
							if cS == "" then
								return
							end
							local cT = aU("DropAmount", "Infinite")
							local cU = 1
							if type(cT) == "number" and cT > 0 then
								cU = _mf(cT)
							end
							b5(cS, cU)
						end
						local function cR()
							aS.AutoPickupEnabled = _T
						end
						local function cS(cT)
							aS.AutoChestEnabled = cT == _T
							cw = cT == _T
						end
						if a8 and type(a8.AddGroupbox) == "function" then
							local cT = a8:AddGroupbox("Pickup Magnet & Drop", "magnet")
							bj(cT, "PickupBatchSize", {
								Text = "Pickup Batch",
								Default = 12,
								Min = 1,
								Max = 40,
								Decimals = 0,
								Callback = function(cU)
									aS.PickupBatchSize = _mf(_tn(cU) or 12)
								end,
							})
							bm(cT, "CustomPickupFilter", {
								Text = "Pickup Filter (comma list)",
								Placeholder = "e.g. Gold, Bloodfruit, Essence",
								Default = "",
								Callback = function(cU)
									aS.CustomPickupFilter = _ts(cU or "")
								end,
							})
							bi(cT, "GodLootPickUpEnabled", {
								Text = "God & Rare Loot Only",
								Default = _F,
								Callback = function(cU)
									aS.GodLootPickUpEnabled = cU
								end,
							})
							bm(cT, "DropItemName", {
								Text = "Drop Item Name",
								Placeholder = "e.g. Leaves, Wood",
								Default = "Leaves",
								Callback = function(cU)
									aS.DropItemName = _ts(cU or "")
								end,
							})
							bm(cT, "DropAmount", {
								Text = "Drop Amount (0 = Infinite)",
								Placeholder = "Infinite",
								Default = "Infinite",
								Callback = function(cU)
									local n = _tn(cU)
									if n and n > 0 then
										aS.DropAmount = _mf(n)
									else
										aS.DropAmount = "Infinite"
									end
								end,
							})
							bi(cT, "AutoDropEnabled", {
								Text = "Auto Drop Item",
								Default = _F,
								Callback = function(cU)
									aS.AutoDropEnabled = cU
								end,
							})
						end
						if a_ and type(a_.AddGroupbox) == "function" then
							local cT = a_:AddGroupbox("Chest Slots & Teleports", "archive")
							bk(cT, "AutoChestSelectedChest", {
								Text = "Chest Target Type",
								Values = { "Chest", "Reinforced Chest", "Big Chest", "All" },
								Default = "Chest",
								Callback = function(cU)
									if type(cU) == "string" then
										aS.AutoChestSelectedChest = cU
									end
								end,
							})
							bi(cT, "TeleportGoldToChest", {
								Text = "Teleport Gold to Chest",
								Default = _F,
								Callback = function(cU)
									aS.TeleportGoldToChest = cU
								end,
							})
							bi(cT, "TeleportEssenceToChest", {
								Text = "Teleport Essence to Chest",
								Default = _F,
								Callback = function(cU)
									aS.TeleportEssenceToChest = cU
								end,
							})
							bo(cT, "SaveChestSlotBtn", {
								Text = "Save / Toggle Chest Slot Here",
								Callback = function()
									local cU = bs()
									if cU then
										cH(cU.Position)
										bf("Chest Slots", _sf("Saved slots: %d", #(aS.ChestSlots or {})), 3)
									else
										bf("Chest Slots", "No character root found", 3)
									end
								end,
							})
							bo(cT, "TeleportNearestChestBtn", {
								Text = "Move to Nearest Chest",
								Callback = function()
									local cU = bs()
									local cV, cW = cJ(150)
									if cU and cV then
										local p = bu(cV)
										if p then
											cU.CFrame = _cf(p + _vn(0, 3.5, 0))
											bf("Chest", _sf("Moved to %s (%dm)", cV.Name, _mf(cW)), 3)
											return
										end
									end
									bf("Chest", "No chest found nearby", 3)
								end,
							})
						end
						cj.StartAutoPickup = cR
						cj.SetAutoChestLoop = cS
						cj.StepAutoPickup = cN
						cj.StepTeleportDropsToChest = cO
						cj.StepAutoChest = cP
						cj.StepAutoDrop = cQ
						cj.FindNearestChest = cJ
						cj.ToggleChestSlotAtPosition = cH
						cj.SerializeChestSlots = cC
						cj.GetChestTeleportStatsText = cI
						cj.ChestSlotSummaryText = cF
						cj.ChestSlotMatchesItem = cG
					end
					do
						local cj = {}
						bc.Farm = cj
						local ck = {}
						local cl = 0
						local cm = {}
						local cn = {}
						local co = nil
						local cq = 0
						local ct = nil
						local cu = nil
						local cv = _F
						local cw = 0
						local cz = 0
						local cA = 0
						local cB = 0
						local cC = 60
						local cD = 30
						local cE = { planted = 0, harvested = 0, broken = {} }
						local cF = {}
						local function cG(cH)
							if not cH then
								return _F
							end
							local nm = cH.Name
							return nm == "Plant Box" or nm == "PlantBox"
						end
						local function cH(cI)
							if not cI or not cI.Parent then
								return nil
							end
							if cI:IsA("BasePart") then
								return cI
							end
							if cI.PrimaryPart then
								return cI.PrimaryPart
							end
							return cI:FindFirstChild("Hitbox")
								or cI:FindFirstChild("Base")
								or cI:FindFirstChildWhichIsA("BasePart", _T)
						end
						local function cI()
							local cJ = os.clock()
							if cJ - cl < 0.75 and #ck > 0 then
								return ck
							end
							cl = cJ
							table.clear(ck)
							local cK = b6()
							if cK then
								for _, cL in _ip(cK:GetChildren()) do
									if cG(cL) then
										ck[#ck + 1] = cL
									end
								end
							end
							if #ck == 0 then
								for _, cL in _ip(a5:GetChildren()) do
									if cG(cL) then
										ck[#ck + 1] = cL
									end
								end
							end
							return ck
						end
						local function cJ(cK)
							if not cK or not cK.Parent then
								return _F
							end
							if cK:FindFirstChild("Seed") then
								return _F
							end
							if cK:GetAttribute("HasSeed") == _T or cK:GetAttribute("Planted") == _T then
								return _F
							end
							for _, cL in _ip(cK:GetChildren()) do
								if cL:IsA("Model") and cL.Name ~= "Box" then
									return _F
								end
							end
							return _T
						end
						local function cK(cL, cM)
							if not cL then
								return _F
							end
							local p = bu(cL)
							if not p then
								return _F
							end
							local r = _tn(cM) or 25
							local cN = r * r
							local cO = cI()
							for i = 1, #cO do
								local bx = cO[i]
								if bx and bx.Parent then
									local bp = cH(bx)
									if bp then
										local d = p - bp.Position
										if d.X * d.X + d.Y * d.Y + d.Z * d.Z <= cN then
											return _T
										end
									end
								end
							end
							return _F
						end
						local function cL()
							local cM = tick()
							if co and cM - cq < 15 then
								return co
							end
							local id = bR["Plant Box"] or bR.PlantBox or bR["Plant box"]
							if not id then
								id = bU("Plant Box") or bU("PlantBox")
							end
							local cN = _tn(id)
							if cN and cN > 0 then
								co = cN
								cq = cM
							end
							return co
						end
						local function cM(cN)
							if not cN then
								return nil
							end
							if cN:IsA("Model") then
								return cN
							end
							if cN:IsA("BasePart") and cN.Parent and cN.Parent:IsA("Model") then
								return cN.Parent
							end
							return nil
						end
						local function cN(cO)
							return bw(cO)
						end
						local function cO(cP)
							return ca(cP)
						end
						local function cP()
							local ok, cQ = _pc(function()
								return a5:GetRealPhysicsFPS()
							end)
							if ok and type(cQ) == "number" and cQ > 0 then
								return _mc(cQ, 10, 240)
							end
							return 60
						end
						local function cQ(cR)
							local t = _mc(((_tn(cR) or 60) - 28) / 32, 0, 1)
							local cS = t * t * (3 - 2 * t)
							local cT = _tn(aU("PlantRange", 30)) or 30
							return _mc(15 + (cT * 1.4) * cS, 12, 80), _mc(12 + 25 * cS, 10, 50)
						end
						local function cR(cS)
							if not cS then
								return
							end
							for _, cT in _ip(cS:GetChildren()) do
								if
									cT.Name == "_KH_PlantBV"
									or cT.Name == "_KH_PlantAlign"
									or cT.Name == "_KH_PlantAtt0"
									or cT.Name == "_KH_PlantAtt1"
								then
									_pc(cT.Destroy, cT)
								end
							end
						end
						local function cS(cT)
							local cU = _iw("Attachment")
							cU.Name = "_KH_PlantAtt0"
							cU.Parent = cT
							local cV = _iw("Attachment")
							cV.Name = "_KH_PlantAtt1"
							cV.Parent = a5.Terrain or a5
							local cW = _iw("AlignPosition")
							cW.Name = "_KH_PlantAlign"
							cW.Mode = Enum.PositionAlignmentMode.TwoAttachment
							cW.Attachment0 = cU
							cW.Attachment1 = cV
							cW.ForceLimitMode = Enum.ForceLimitMode.Magnitude
							cW.MaxForce = 1e6
							cW.Responsiveness = 45
							cW.MaxVelocity = _tn(aU("PlantingTweenSpeed", 25)) or 25
							cW.Enabled = _F
							cW.Parent = cT
							return cW, cV
						end
						local function cT(cU, cV)
							local cW = bs()
							local cX = br()
							if not cW or not cX or _tf(cU) ~= "Vector3" then
								return _F
							end
							if not ct or not ct.Parent or not cu or not cu.Parent then
								cR(cW)
								if cu and cu.Parent then
									_pc(cu.Destroy, cu)
								end
								ct, cu = cS(cW)
							end
							local cY = _tn(cV) or _tn(aU("PlantingTweenSpeed", aU("FarmingTweenSpeed", 25))) or 25
							ct.Enabled = _T
							cu.WorldPosition = cU
							ct.MaxVelocity = _mc(cY, 5, 120)
							_pc(cX.ChangeState, cX, Enum.HumanoidStateType.Physics)
							cv = _T
							return _T
						end
						local function cU()
							cv = _F
							if ct then
								_pc(function()
									ct.Enabled = _F
									ct:Destroy()
								end)
								ct = nil
							end
							if cu then
								_pc(cu.Destroy, cu)
								cu = nil
							end
							local cV = bs()
							if cV then
								cR(cV)
							end
							local cW = br()
							if cW and cW.Health > 0 then
								_pc(cW.ChangeState, cW, Enum.HumanoidStateType.Running)
							end
						end
						local function cV()
							return aU("TweenToPlantBox", _F)
								or aU("TweenToBush", _F)
								or aU("TweenToBushAndBox", _F)
								or aU("CacheWalk", _F)
						end
						local function cW(cX)
							local cY = cX or (bs() and bs().Position)
							if not cY then
								return nil, nil, math.huge
							end
							local cZ = cI()
							local c0, c1, c2 = nil, nil, math.huge
							for _, bx in _ip(cZ) do
								if bx and bx.Parent and cJ(bx) then
									local bp = cH(bx)
									if bp then
										local d = (bp.Position - cY).Magnitude
										if d < c2 then
											c2 = d
											c0 = bx
											c1 = bp.Position + _vn(0, 3.2, 0)
										end
									end
								end
							end
							return c0, c1, c2
						end
						local function cX(cY, cZ)
							local c0 = ca(cY)
							local c1 = bU(cZ)
							local c2 = os.clock()
							local c3 = c0 or cY
							if cm[c3] and c2 - cm[c3] < 0.8 then
								return _F
							end
							local c4 = _F
							if c0 and c1 then
								c4 = b3(c0, c1)
							end
							if not c4 then
								local c5 = cY:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if c5 then
									c4 = by(c5)
								end
							end
							if not c4 then
								c4 = bY(cZ, 1)
							end
							if c4 then
								cm[c3] = c2
								cE.planted += 1
							end
							return c4
						end
						local function cY(cZ)
							local c0 = cO(cZ)
							local c1 = os.clock()
							local c2 = c0 or cZ
							if cn[c2] and c1 - cn[c2] < 0.65 then
								return _F
							end
							local ok = _F
							if c0 then
								ok = b4(c0)
								if not ok then
									ok = b3(c0, 0)
								end
							end
							if not ok then
								local c3 = cZ:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if c3 then
									ok = by(c3)
								else
									local cd = cZ:FindFirstChildWhichIsA("ClickDetector", _T)
									if cd then
										ok = bz(cd)
									end
								end
							end
							if ok then
								cn[c2] = c1
								cE.harvested += 1
							end
							return ok
						end
						local function cZ()
							for _, p in _ip(cF) do
								if p and p.Parent then
									_pc(p.Destroy, p)
								end
							end
							table.clear(cF)
						end
						local function c0()
							if not aU("ShowPlantBoxPreview", _F) then
								cZ()
								return
							end
							local c1 = bs()
							if not c1 then
								cZ()
								return
							end
							cZ()
							local c2 = _mx(1, _mf(_tn(aU("PlacementAmountX", 3)) or 3))
							local sx = _tn(aU("PlacementSpacingX", 5.1)) or 5.1
							local sz = _tn(aU("PlacementSpacingZ", 5.1)) or 5.1
							for i = 1, c2 do
								local c3 = (i - ((c2 + 1) * 0.5)) * sx
								local cf = c1.CFrame * _cf(c3, -2, -sz)
								local c4 = _iw("Part")
								c4.Name = "_KH_PlantBoxPreview"
								c4.Anchored = _T
								c4.CanCollide = _F
								c4.CanQuery = _F
								c4.CanTouch = _F
								c4.Material = Enum.Material.Neon
								c4.Color = _cr(95, 235, 145)
								c4.Transparency = 0.6
								c4.Size = _vn(4.2, 1.2, 4.2)
								c4.CFrame = cf
								c4.Parent = a5
								cF[#cF + 1] = c4
							end
						end
						local function c1()
							local c2 = os.clock()
							if aU("UseFpsAdaptiveScan", _T) and c2 - cB >= 0.25 then
								cB = c2
								local c3 = cP()
								cC = cC * 0.8 + c3 * 0.2
								local r1 = cQ(cC)
								cD = cD * 0.7 + r1 * 0.3
							end
							local c3 = aU("PlantEnabled", _F)
							local c4 = aU("HarvestEnabled", _F)
							local c5 = aU("AutoPlaceMaster", _F)
							if not c3 and not c4 and not cV() then
								if cv then
									cU()
								end
							end
							local c6 = bs()
							if not c6 or not bt() then
								if cv then
									cU()
								end
								return
							end
							if c4 and c2 - cz >= 0.22 then
								cz = c2
								local c7 = _tn(aU("HarvestRange", 30)) or 30
								local c8 = _tn(aU("PlantBoxRadius", 25)) or 25
								local c9 = b7()
								local c_ = 0
								local function da(db)
									if not db then
										return
									end
									for _, dc in _ip(db:GetChildren()) do
										if c_ >= 30 then
											break
										end
										local dd = cM(dc)
										if dd then
											local de = dd.Name:lower()
											if
												de:find("bush", 1, _T)
												or de:find("fruit", 1, _T)
												or de:find("berry", 1, _T)
												or de:find("carrot", 1, _T)
												or de:find("lemon", 1, _T)
												or de:find("apple", 1, _T)
												or dd:FindFirstChildWhichIsA("ProximityPrompt", _T)
											then
												local cp = cN(dd)
												if cp and (cp.Position - c6.Position).Magnitude <= c7 then
													if
														not aU("TweenToBush", _F)
														or cK(cp, c8)
														or (cp.Position - c6.Position).Magnitude <= c7
													then
														c_ += 1
														if aU("TweenToBush", _F) or aU("TweenToBushAndBox", _F) then
															if (cp.Position - c6.Position).Magnitude > 8 then
																cT(cp.Position + _vn(0, 3, 0))
															end
														end
														cY(dd)
													end
												end
											end
										end
									end
								end
								da(c9)
								da(b8())
							end
							if c3 and c2 - cw >= 0.22 then
								cw = c2
								local c7 = aU("UseFpsAdaptiveScan", _T) and _mx(_tn(aU("PlantRange", 30)) or 30, cD)
									or (_tn(aU("PlantRange", 30)) or 30)
								local c8 = aU("PlantFruit", "Bloodfruit")
								local c9 = cI()
								local c_ = nil
								for _, bx in _ip(c9) do
									if bx and bx.Parent and cJ(bx) then
										local bp = cH(bx)
										if bp and (bp.Position - c6.Position).Magnitude <= c7 then
											if cV() and not c_ then
												c_ = bp.Position + _vn(0, 3.2, 0)
											end
											cX(bx, c8)
										end
									end
								end
								if
									c_ and (
										aU("TweenToPlantBox", _F)
										or aU("TweenToBushAndBox", _F)
										or aU("CacheWalk", _F)
									)
								then
									cT(c_)
								elseif cv and not aU("TweenToBush", _F) then
									cU()
								end
							end
							if c5 and c2 - cA >= 0.65 then
								cA = c2
								local c7 = aU("PlantMode", "MultiPlantBoxPlacement")
								if c7 == "MultiPlantBoxPlacement" or aU("MultiplyPlantBox", _F) then
									local c8 = _mx(1, _mf(_tn(aU("PlacementAmountX", 3)) or 3))
									local sx = _tn(aU("PlacementSpacingX", 5.1)) or 5.1
									local sz = _tn(aU("PlacementSpacingZ", 5.1)) or 5.1
									for i = 1, c8 do
										local ox = (i - ((c8 + 1) * 0.5)) * sx
										b1("Plant Box", c6.CFrame * _cf(ox, -2.5, -sz))
									end
								elseif c7 == "SinglePlantBoxPlacement" or aU("SoloPatternPlantBoxes", _F) then
									b1("Plant Box", c6.CFrame * _cf(0, -2.5, -4.5))
								end
							end
							c0()
						end
						local function c2()
							aS.PlantEnabled = _T
						end
						local function c3()
							aS.HarvestEnabled = _T
						end
						local function c4()
							aS.MultiplyPlantBox = _T
							aS.AutoPlaceMaster = _T
						end
						local function c5()
							aS.SoloPatternPlantBoxes = _T
							aS.AutoPlaceMaster = _T
						end
						if a8 and type(a8.AddGroupbox) == "function" then
							local c6 = a8:AddGroupbox("Plant Box & Tween Engine", "sprout")
							bj(c6, "PlantBoxRadius", {
								Text = "Plant Box Radius",
								Default = 25,
								Min = 10,
								Max = 60,
								Decimals = 0,
								Callback = function(c7)
									aS.PlantBoxRadius = _tn(c7) or 25
								end,
							})
							bi(c6, "TweenToBush", {
								Text = "Tween to Bushes",
								Default = _F,
								Callback = function(c7)
									aS.TweenToBush = c7
									if not cV() then
										cU()
									end
								end,
							})
							bi(c6, "TweenToBushAndBox", {
								Text = "Tween to Bush & Box",
								Default = _F,
								Callback = function(c7)
									aS.TweenToBushAndBox = c7
									if not cV() then
										cU()
									end
								end,
							})
							bi(c6, "CachePlantBoxes", {
								Text = "Cache Plant Boxes",
								Default = _F,
								Callback = function(c7)
									aS.CachePlantBoxes = c7
									if not c7 and not cV() then
										cU()
									end
								end,
							})
							bi(c6, "CacheWalk", {
								Text = "Cache Walk",
								Default = _F,
								Callback = function(c7)
									aS.CacheWalk = c7
									if not c7 and not cV() then
										cU()
									end
								end,
							})
							bk(c6, "PlantMode", {
								Text = "Auto PlantBox Mode",
								Values = { "MultiPlantBoxPlacement", "SinglePlantBoxPlacement" },
								Default = "MultiPlantBoxPlacement",
								Callback = function(c7)
									if type(c7) == "string" then
										aS.PlantMode = c7
									end
								end,
							})
							bi(c6, "AutoPlaceMaster", {
								Text = "Auto Place Master",
								Description = "Continuously places Plant Boxes in selected pattern",
								Default = _F,
								Callback = function(c7)
									aS.AutoPlaceMaster = c7
									aS.MultiplyPlantBox = c7 and aS.PlantMode == "MultiPlantBoxPlacement"
									aS.SoloPatternPlantBoxes = c7 and aS.PlantMode == "SinglePlantBoxPlacement"
								end,
							})
							bi(c6, "ShowPlantBoxPreview", {
								Text = "Show PlantBox Preview",
								Default = _F,
								Callback = function(c7)
									aS.ShowPlantBoxPreview = c7
									if not c7 then
										cZ()
									end
								end,
							})
						end
						cj.StartPlant = c2
						cj.StartHarvest = c3
						cj.StartMultiplyPlantBox = c4
						cj.StartSoloPatternPlantBoxes = c5
						cj.StepAutoPlantAndHarvest = c1
						cj.PlantStopMovement = cU
						cj.ClearPlantBoxPreview = cZ
						cj.GetPlantBoxModelsCached = cI
						cj.IsWithinPlantBoxRadius = cK
						cj.ResolvePlantBoxItemId = cL
						cj.GetSessionStats = function()
							return cE
						end
					end
					do
						local cj = {}
						bc.Craft = cj
						local ck = {
							["God Halo"] = { equip = _T, category = "Armor" },
							["God Chestplate"] = { equip = _T, category = "Armor" },
							["God Legs"] = { equip = _T, category = "Armor" },
							["God Bag"] = { equip = _T, category = "Bag" },
							["God Axe"] = { equip = _T, category = "Tool" },
							["God Pick"] = { equip = _T, category = "Tool" },
							["God Rock"] = { equip = _T, category = "Tool" },
							["Adurite Helmet"] = { equip = _T, category = "Armor" },
							["Adurite Chestplate"] = { equip = _T, category = "Armor" },
							["Adurite Greaves"] = { equip = _T, category = "Armor" },
							["Adurite Bag"] = { equip = _T, category = "Bag" },
							["Crystal Crown"] = { equip = _T, category = "Armor" },
							["Crystal Chestplate"] = { equip = _T, category = "Armor" },
							["Crystal Greaves"] = { equip = _T, category = "Armor" },
							["Crystal Bag"] = { equip = _T, category = "Bag" },
							["Magnetite Mask"] = { equip = _T, category = "Armor" },
							["Magnetite Chestplate"] = { equip = _T, category = "Armor" },
							["Magnetite Greaves"] = { equip = _T, category = "Armor" },
							["Magnetite Bag"] = { equip = _T, category = "Bag" },
							["Pink Diamond Bag"] = { equip = _T, category = "Bag" },
							["Emerald Bag"] = { equip = _T, category = "Bag" },
							["Void Bag"] = { equip = _T, category = "Bag" },
							["Void Halo"] = { equip = _T, category = "Armor" },
							["Void Chestplate"] = { equip = _T, category = "Armor" },
							["Void Greaves"] = { equip = _T, category = "Armor" },
						}
						local cl = {
							["Plant Box"] = { { name = "Wood", qty = 4 } },
							["Campfire"] = { { name = "Wood", qty = 3 }, { name = "Stone", qty = 2 } },
							["Stone Wall"] = { { name = "Stone", qty = 4 } },
							["Wood Wall"] = { { name = "Wood", qty = 4 } },
							["Chest"] = { { name = "Wood", qty = 6 } },
							["Reinforced Chest"] = { { name = "Wood", qty = 8 }, { name = "Iron Bar", qty = 2 } },
							["Stick"] = { { name = "Wood", qty = 1 } },
							["Steel Mix"] = { { name = "Iron", qty = 2 }, { name = "Coal", qty = 1 } },
							["Health Potion"] = { { name = "Bloodfruit", qty = 2 } },
							["Speed Potion"] = { { name = "Lemon", qty = 2 } },
							["Strength Potion"] = { { name = "Jelly", qty = 2 } },
						}
						local cm = {
							"Health Potion",
							"Speed Potion",
							"Strength Potion",
							"Haste Potion",
							"Jump Potion",
							"Regeneration Potion",
						}
						local cn = 0
						local co = 0
						local cq = 0
						local ct = 0
						local cu = _F
						local function cv(cw)
							local cz, cA = cc(cw)
							return cz ~= nil and (cA or 0) > 0
						end
						local function cw(cz)
							if type(cz) ~= "string" or cz == "" then
								return nil
							end
							local id = bR[cz] or bU(cz)
							if id then
								aS.CraftItemID = id
								bG[cz] = id
								bD("ASTER/Booga/discovered_items.json", bG)
							end
							return id
						end
						local function cz(cA)
							if type(cA) ~= "string" or cA == "" then
								return nil
							end
							local id = bR[cA] or bU(cA)
							if id then
								aS.PotionCraftItemID = id
							end
							return id
						end
						local function cA(cB, cC)
							local d = cC or 0
							if d > 3 or type(cB) ~= "string" or cB == "" then
								return _F
							end
							if aU("AutoCraftDependencies", _F) then
								local cD = cl[cB]
								if cD then
									for _, cE in _ip(cD) do
										local _, cF = cc(cE.name)
										if (cF or 0) < cE.qty and cl[cE.name] then
											cA(cE.name, d + 1)
										end
									end
								end
							end
							local id = cw(cB)
							if id then
								return bZ(id)
							end
							return bZ(cB)
						end
						local function cB(cC)
							local cD = cC or a6
							local ch = cD and cD.Character
							if not ch then
								return 0
							end
							local cE = 0
							for _, cF in _ip({ "God Halo", "God Chestplate", "God Legs" }) do
								if ch:FindFirstChild(cF) then
									cE += 1
								end
							end
							return cE
						end
						local function cC()
							if not aU("AutoCraftEnabled", _F) then
								return
							end
							local cD = os.clock()
							local cE = _mx(0.2, _tn(aU("CraftDelay", 1.0)) or 1.0)
							if cD - cn < cE then
								return
							end
							local cF = _ts(aU("CraftItemName", "")):match("^%s*(.-)%s*$") or ""
							if cF == "" then
								return
							end
							cn = cD
							cA(cF, 0)
						end
						local function cD()
							if not aU("AutoCraftEquipEnabled", _F) then
								cu = _F
								return
							end
							cu = _T
							local cE = os.clock()
							local cF = _mx(0.15, _tn(aU("CraftEquipDelay", 0.45)) or 0.45)
							if cE - co < cF then
								return
							end
							co = cE
							local cG = aU("SelectedCraftEquipItems", {})
							if type(cG) ~= "table" then
								return
							end
							for cH, cI in _pr(cG) do
								if not aU("AutoCraftEquipEnabled", _F) then
									break
								end
								if cI then
									local cJ = ck[cH]
									if cJ then
										local cK = cv(cH)
										local cL = ce(cH)
										if not cK and not cL then
											cA(cH, 0)
										elseif cJ.equip and not cL then
											bY(cH, 1)
										end
									end
								end
							end
						end
						local function cE()
							if aU("AutoCraftPotionEnabled", _F) then
								local cF = os.clock()
								if cF - cq >= 0.85 then
									cq = cF
									local cG = aU("SelectedPotion", "Health Potion")
									local cH = aS.PotionCraftItemID or cz(cG)
									if cH then
										b0(cH)
									else
										b0(cG)
									end
								end
							end
							if aU("AutoDrinkPotion", _F) then
								local cF = os.clock()
								if cF - ct >= 1.2 then
									local cG = br()
									if cG and cG.MaxHealth > 0 and cG.Health > 0 then
										local cH = (cG.Health / cG.MaxHealth) * 100
										local cI = _tn(aU("DrinkPotionThreshold", 55)) or 55
										if cH <= cI then
											ct = cF
											local cJ = aU("SelectedPotion", "Health Potion")
											bY(cJ, 1)
										end
									end
								end
							end
						end
						local function cF()
							aS.AutoCraftEnabled = _T
						end
						local function cG()
							aS.AutoCraftEquipEnabled = _T
							cu = _T
						end
						if a9 and type(a9.AddGroupbox) == "function" then
							local cH = a9:AddGroupbox("Auto Craft & Equip Sets", "shield-check")
							local cI = {}
							for k in _pr(ck) do
								_tin(cI, k)
							end
							table.sort(cI)
							bi(cH, "AutoCraftDependencies", {
								Text = "Craft Prerequisite Materials",
								Default = _F,
								Callback = function(cJ)
									aS.AutoCraftDependencies = cJ
								end,
							})
							bl(cH, "SelectedCraftEquipItems", {
								Text = "Armor / Tool Set Items",
								Values = cI,
								Default = {},
								Callback = function(cJ)
									if type(cJ) == "table" then
										aS.SelectedCraftEquipItems = cJ
									end
								end,
							})
							bi(cH, "AutoCraftEquipEnabled", {
								Text = "Auto Craft & Equip Selected",
								Description = "Crafts missing selected armor/tools and auto-equips them",
								Default = _F,
								Callback = function(cJ)
									aS.AutoCraftEquipEnabled = cJ
								end,
							})
							bj(cH, "CraftEquipDelay", {
								Text = "Craft-Equip Interval (s)",
								Default = 0.45,
								Min = 0.15,
								Max = 2.0,
								Decimals = 2,
								Callback = function(cJ)
									aS.CraftEquipDelay = _tn(cJ) or 0.45
								end,
							})
							bi(cH, "AutoDrinkPotion", {
								Text = "Auto Drink Selected Potion",
								Default = _F,
								Callback = function(cJ)
									aS.AutoDrinkPotion = cJ
								end,
							})
							bj(cH, "DrinkPotionThreshold", {
								Text = "Drink Potion HP (%)",
								Default = 55,
								Min = 10,
								Max = 95,
								Decimals = 0,
								Callback = function(cJ)
									aS.DrinkPotionThreshold = _tn(cJ) or 55
								end,
							})
							bo(cH, "CraftGodSetNowBtn", {
								Text = "Craft Full God Armor Once",
								Callback = function()
									for _, cJ in _ip({ "God Halo", "God Chestplate", "God Legs", "God Bag" }) do
										cA(cJ, 0)
									end
									bf("Auto Craft", "Sent God Armor craft packets", 3)
								end,
							})
						end
						cj.Catalog = ck
						cj.PotionList = cm
						cj.StartAutoCraft = cF
						cj.StartAutoCraftEquip = cG
						cj.StepAutoCraft = cC
						cj.StepAutoCraftEquip = cD
						cj.StepAutoCraftPotion = cE
						cj.CraftWithDependencies = cA
						cj.ResolveCraftTargetId = cw
						cj.ResolvePotionTargetId = cz
						cj.CountEquippedGodArmor = cB
						cj.IsCraftEquipRunning = function()
							return cu
						end
					end
					do
						local cj = {}
						bc.WorldAuto = cj
						local ck = "Big Saddle"
						local cl = "Banto Saddle"
						local cm = {
							["banto"] = _F,
							["shelly"] = _T,
							["mamoth"] = _T,
							["mammoth"] = _T,
							["elk"] = _T,
							["moose"] = _T,
							["boar"] = _F,
							["raptor"] = _T,
						}
						local cn = 0
						local co = 0
						local cq = 0
						local ct = 0
						local cu = 0
						local cv = 0
						local cw = 0
						local cz = 0
						local cA = nil
						local cB = _F
						local function cC()
							local cD = aW:FindFirstChild("Remotes") or aW:FindFirstChild("Events") or aW
							local cE = cD:FindFirstChild("RequestTribeData", _T)
								or aW:FindFirstChild("RequestTribeData", _T)
							return cE
						end
						local function cD(cE)
							if not cE or cE == a6 then
								return _T
							end
							local cF = a4 and a4:FindFirstChild("NoTribe")
							if a6 and a6.Team and a6.Team ~= cF and cE.Team == a6.Team then
								return _T
							end
							if type(cA) == "table" then
								local cG = cA.Members or cA.members
								if type(cG) == "table" then
									for _, cH in _pr(cG) do
										if
											cH == cE.Name
											or cH == cE.UserId
											or (type(cH) == "table" and (cH.Name == cE.Name or cH.UserId == cE.UserId))
										then
											return _T
										end
									end
								end
							end
							return _F
						end
						local function cE()
							local cF = cC()
							if cF and cF:IsA("RemoteFunction") then
								local ok, cG = _pc(cF.InvokeServer, cF)
								if ok and type(cG) == "table" then
									cA = cG
									return cG
								end
							end
							return cA
						end
						local function cF(cG, cH)
							local cI = bs()
							if not cI then
								return {}
							end
							local cJ = {}
							local cK = _tn(cH) or 24
							local function cL(cM)
								if not cM then
									return
								end
								for _, cN in _ip(cM:GetChildren()) do
									local cO = cN.Name:lower()
									for _, kw in _ip(cG) do
										if cO:find(kw, 1, _T) then
											local p = bu(cN)
											if p and (p - cI.Position).Magnitude <= cK then
												_tin(cJ, cN)
											end
											break
										end
									end
								end
							end
							cL(b6())
							cL(a5)
							return cJ
						end
						local function cG()
							local cH = os.clock()
							local cI = aU("AutoFuelEnabled", _F)
							local cJ = aU("AutoSmeltEnabled", _F)
							local cK = aU("AutoCookEnabled", _F)
							local cL = aU("AutoCollectSmelt", _T)
							if not cI and not cJ and not cK then
								return
							end
							local cM = _tn(aU("CampfireRange", 24)) or 24
							local cN = cF({ "campfire", "forge", "smelt", "furnace", "fire" }, cM)
							if #cN == 0 then
								return
							end
							if cI and cH - cn >= 0.9 then
								cn = cH
								local cO = bU(aU("FuelType", "Log"))
								for _, st in _ip(cN) do
									local cP = ca(st)
									if cP and cO then
										b3(cP, cO)
									end
									local cQ = st:FindFirstChildWhichIsA("ProximityPrompt", _T)
									if cQ then
										by(cQ)
									end
								end
							end
							if (cJ or cK) and cH - co >= 0.75 then
								co = cH
								local cO = cJ and bU(aU("SmeltOreType", "Raw Gold")) or nil
								local cP = cK and bU(aU("CookFoodType", "Raw Meat")) or nil
								for _, st in _ip(cN) do
									local cQ = ca(st)
									local cR = st.Name:lower()
									local cS = cR:find("forge", 1, _T)
										or cR:find("smelt", 1, _T)
										or cR:find("furnace", 1, _T)
									if cQ then
										if cJ and cO and (cS or cR:find("campfire", 1, _T)) then
											b3(cQ, cO)
										end
										if cK and cP and (cR:find("campfire", 1, _T) or cR:find("fire", 1, _T)) then
											b3(cQ, cP)
										end
									end
									if cL then
										for _, cT in _ip(st:GetChildren()) do
											local cU = cT.Name:lower()
											if
												cU:find("bar", 1, _T)
												or cU:find("cooked", 1, _T)
												or cU:find("glass", 1, _T)
												or cU:find("gold", 1, _T)
											then
												local cV = ca(cT)
												if cV then
													b4(cV)
												end
											end
										end
									end
								end
							end
						end
						local function cH(cI)
							if not cI or not cI.Parent then
								return _F
							end
							local nm = cI.Name
							return nm == "Sand Mound" or nm == "_MOUND" or nm:lower():find("sand", 1, _T) ~= nil
						end
						local function cI(cJ, cK)
							if not cJ or not cK then
								return _F
							end
							return _ma(cJ.X - cK.x) < 3 and _ma(cJ.Z - cK.z) < 3
						end
						local function cJ()
							aS.SandFarmSpot = nil
							aS.SandFarmDigCount = 0
							aS.SandFarmAllowBreak = _F
							aS.SandFarmPhase = "dig"
						end
						local function cK()
							if not aU("AutoSandEnabled", _F) then
								if aS.SandFarmSpot ~= nil or aS.SandFarmPhase ~= "dig" then
									cJ()
								end
								return
							end
							local cL = os.clock()
							if cL - cq < 0.22 then
								return
							end
							cq = cL
							local cM = bs()
							if not cM then
								return
							end
							local cN = _tn(aU("ResourceRange", 30)) or 30
							local cO = nil
							local cP = cN
							local function cQ(c)
								if not c then
									return
								end
								for _, cR in _ip(c:GetChildren()) do
									if cH(cR) then
										local p = bu(cR)
										if p then
											local d = (p - cM.Position).Magnitude
											if d <= cP then
												cP = d
												cO = cR
											end
										end
									end
								end
							end
							cQ(b8())
							cQ(a5)
							if cO then
								local mp = bu(cO)
								if mp then
									if not aS.SandFarmSpot then
										aS.SandFarmSpot = { x = mp.X, z = mp.Z }
										aS.SandFarmPhase = "dig"
										aS.SandFarmDigCount = 0
									end
									if aS.SandFarmPhase ~= "break" and cI(mp, aS.SandFarmSpot) then
										aS.SandFarmDigCount = (aS.SandFarmDigCount or 0) + 1
										if aS.SandFarmDigCount >= 6 then
											aS.SandFarmPhase = "break"
											aS.SandFarmAllowBreak = _T
										end
									else
										aS.SandFarmPhase = "dig"
									end
									if aP.swingAtTarget then
										aP.swingAtTarget(mp)
									else
										bX("ClientSwing")
									end
								end
							end
						end
						local function cL()
							if not aU("AutoRebirthEnabled", _F) then
								return
							end
							local cM = os.clock()
							if cM - ct < 2.0 then
								return
							end
							ct = cM
							if not a6 then
								return
							end
							local cN = _tn(aU("RebirthLevel", 100)) or 100
							local ls = a6:FindFirstChild("leaderstats")
							local cO = ls and (ls:FindFirstChild("Level") or ls:FindFirstChild("Lvl"))
							local cP = cO and _tn(cO.Value) or _tn(a6:GetAttribute("Level"))
							if cP and cP >= cN then
								bX("Rebirth")
							end
						end
						local function cM(cN)
							if not cN then
								return _F
							end
							local cO = cN.Name:lower()
							for k, cP in _pr(cm) do
								if cO:find(k, 1, _T) then
									return cP
								end
							end
							return _F
						end
						local function cN(cO)
							if not cO then
								return _T
							end
							if cO:GetAttribute("Saddled") == _T or cO:GetAttribute("HasSaddle") == _T then
								return _T
							end
							if cO:FindFirstChild("Saddle") then
								return _T
							end
							return _F
						end
						local function cO(cP)
							if cP and cP:IsA("Model") then
								return cM(cP) and ck or cl
							end
							return nil
						end
						local function cP(cQ)
							local cR = bs()
							local cS = b_()
							if not cR or not cS then
								return nil, nil, nil
							end
							local cT = _tn(cQ) or 80
							local cU, cV, cW = nil, nil, nil
							for _, cr in _ip(cS:GetChildren()) do
								if cr:IsA("Model") and not cN(cr) then
									local p = bw(cr)
									local cX = ca(cr)
									if p and cX then
										local d = (p.Position - cR.Position).Magnitude
										if d <= cT then
											cT = d
											cU = cr
											cV = p
											cW = cX
										end
									end
								end
							end
							return cU, cV, cW
						end
						local function cQ()
							if not aU("AutoSaddleEnabled", _F) then
								cB = _F
								return
							end
							cB = _T
							local cR = os.clock()
							if cR - cu < 0.5 then
								return
							end
							cu = cR
							local cS = _tn(aU("SaddleRange", 80)) or 80
							local cT, cU, cV = cP(cS)
							if cT and cU and cV then
								local cW = cO(cT)
								if cW then
									if not ce(cW) then
										bY(cW, 1)
									end
									local cX = bV("ApplySaddle", "SaddleCritter", "InteractStructure")
									if cX then
										b3(cV, bU(cW) or 0)
									end
									local cY = cT:FindFirstChildWhichIsA("ProximityPrompt", _T)
									if cY then
										by(cY)
									end
								end
							end
						end
						local function cR()
							local cS = os.clock()
							if aU("MultiCoinPresserEnabled", _F) and cS - cv >= 0.35 then
								cv = cS
								local cT = bs()
								local cU = b6()
								if cT and cU then
									for _, cV in _ip(cU:GetChildren()) do
										local cW = cV.Name:lower()
										if cW:find("coin press", 1, _T) or cW:find("coinpress", 1, _T) then
											local p = bu(cV)
											if p and (p - cT.Position).Magnitude <= 30 then
												local cX = ca(cV)
												local cY = bU("Gold") or bU("Gold Bar")
												if cX and cY then
													b3(cX, cY)
												end
												local cZ = cV:FindFirstChildWhichIsA("ProximityPrompt", _T)
												if cZ then
													by(cZ)
												end
											end
										end
									end
								end
							end
							if aU("AutoSkipCrate", _F) and cS - cw >= 0.25 then
								cw = cS
								local pg = a6 and a6:FindFirstChildOfClass("PlayerGui")
								if pg then
									for _, cT in _ip(pg:GetDescendants()) do
										if (cT:IsA("TextButton") or cT:IsA("ImageButton")) and cT.Visible then
											local cU = cT:IsA("TextButton") and cT.Text:lower() or ""
											local nm = cT.Name:lower()
											if cU:find("skip", 1, _T) or nm:find("skip", 1, _T) then
												_pc(bA, cT.MouseButton1Click)
												_pc(bA, cT.Activated)
												if a2 then
													local cx = cT.AbsolutePosition.X + cT.AbsoluteSize.X * 0.5
													local cy = cT.AbsolutePosition.Y + cT.AbsoluteSize.Y * 0.5
													_pc(a2.SendMouseButtonEvent, a2, cx, cy, 0, _T, game, 0)
													_pc(a2.SendMouseButtonEvent, a2, cx, cy, 0, _F, game, 0)
												end
											end
										end
									end
								end
							end
							if aU("AutoTribeCollect", _F) and cS - cz >= 2.5 then
								cz = cS
								cE()
								local cT = cF({ "totem", "tribe" }, 35)
								for _, cU in _ip(cT) do
									local cV = ca(cU)
									if cV then
										b3(cV, 0)
									end
									local cW = cU:FindFirstChildWhichIsA("ProximityPrompt", _T)
									if cW then
										by(cW)
									end
								end
							end
						end
						if a9 and type(a9.AddGroupbox) == "function" then
							local cS = a9:AddGroupbox("Forge, Smelting & Tribe", "flame")
							bk(cS, "SmeltOreType", {
								Text = "Smelt Ore / Material",
								Values = { "Raw Gold", "Raw Iron", "Raw Magnetite", "Raw Adurite", "Raw Emerald", "Sand" },
								Default = "Raw Gold",
								Callback = function(cT)
									if type(cT) == "string" then
										aS.SmeltOreType = cT
									end
								end,
							})
							bi(cS, "AutoSmeltEnabled", {
								Text = "Auto Smelt (Forge / Campfire)",
								Default = _F,
								Callback = function(cT)
									aS.AutoSmeltEnabled = cT
								end,
							})
							bk(cS, "CookFoodType", {
								Text = "Cook Food Type",
								Values = { "Raw Meat", "Raw Fish", "Raw Morsel" },
								Default = "Raw Meat",
								Callback = function(cT)
									if type(cT) == "string" then
										aS.CookFoodType = cT
									end
								end,
							})
							bi(cS, "AutoCookEnabled", {
								Text = "Auto Cook Meat",
								Default = _F,
								Callback = function(cT)
									aS.AutoCookEnabled = cT
								end,
							})
							bi(cS, "AutoCollectSmelt", {
								Text = "Auto Collect Bars & Cooked",
								Default = _T,
								Callback = function(cT)
									aS.AutoCollectSmelt = cT
								end,
							})
							bj(cS, "CampfireRange", {
								Text = "Station Range",
								Default = 24,
								Min = 8,
								Max = 60,
								Decimals = 0,
								Callback = function(cT)
									aS.CampfireRange = _tn(cT) or 24
								end,
							})
							bi(cS, "AutoSaddleEnabled", {
								Text = "Auto Saddle Critters",
								Default = _F,
								Callback = function(cT)
									aS.AutoSaddleEnabled = cT
								end,
							})
							bj(cS, "SaddleRange", {
								Text = "Saddle Scan Range",
								Default = 80,
								Min = 20,
								Max = 150,
								Decimals = 0,
								Callback = function(cT)
									aS.SaddleRange = _tn(cT) or 80
								end,
							})
							bi(cS, "AutoTribeCollect", {
								Text = "Auto Tribe Totem Collect",
								Default = _F,
								Callback = function(cT)
									aS.AutoTribeCollect = cT
								end,
							})
						end
						cj.StepCampfireAndForge = cG
						cj.StepAutoSand = cK
						cj.StepAutoRebirth = cL
						cj.StepAutoSaddle = cQ
						cj.StepCoinPressAndCrates = cR
						cj.IsAlly = cD
						cj.RefreshTribeData = cE
						cj.ResetSandFarmState = cJ
						cj.SelectSaddleForCritter = cO
						cj.FindNearestCritterForAutoSaddle = cP
						cj.IsSaddleActive = function()
							return cB
						end
					end
					do
						local cj = {}
						bc.Build = cj
						local ck = {
							["Crystal Gate"] = { Shift_X = 0, Shift_Z = 0, X_Offset = 0, Z_Offset = -8 },
							["Stone Gate"] = { Shift_X = 0, Shift_Z = 0, X_Offset = 0, Z_Offset = -8 },
							["Wood Gate"] = { Shift_X = 0, Shift_Z = 0, X_Offset = 0, Z_Offset = -8 },
							["Wood Wall"] = { Shift_X = 0, Shift_Z = 0, X_Offset = 0, Z_Offset = -6 },
							["Stone Wall"] = { Shift_X = 0, Shift_Z = 0, X_Offset = 0, Z_Offset = -6 },
							["Ice Wall"] = { Shift_X = 0, Shift_Z = 0, X_Offset = 0, Z_Offset = -6 },
							["Obsidian Wall"] = { Shift_X = 0, Shift_Z = 0, X_Offset = 0, Z_Offset = -6 },
							["Plant Box"] = { Shift_X = 0, Shift_Z = 0, X_Offset = 0, Z_Offset = -5.1 },
							["Chest"] = { Shift_X = 0, Shift_Z = 0, X_Offset = 0, Z_Offset = -5 },
							["Reinforced Chest"] = { Shift_X = 0, Shift_Z = 0, X_Offset = 0, Z_Offset = -5 },
							["Tribe Totem"] = { Shift_X = 0, Shift_Z = 0, X_Offset = 0, Z_Offset = -8 },
							["Ballista"] = { Shift_X = 0, Shift_Z = 0, X_Offset = 0, Z_Offset = -7 },
						}
						local cl = {
							Enabled = _F,
							ItemName = "Crystal Gate",
							StructureID = bU("Crystal Gate"),
							Shift_X = 0,
							Shift_Z = 0,
							X_Offset = 0,
							Z_Offset = -8,
							TargetPlayer = nil,
							Keybind = Enum.KeyCode.G,
						}
						local cm = {
							["Plant Box"] = { w = 4.5, d = 4.5 },
							["Wood Wall"] = { w = 6.0, d = 2.0 },
							["Stone Wall"] = { w = 6.0, d = 2.0 },
							["Ice Wall"] = { w = 6.0, d = 2.0 },
							["Obsidian Wall"] = { w = 6.0, d = 2.0 },
							["Crystal Gate"] = { w = 10.0, d = 3.0 },
							["Stone Gate"] = { w = 10.0, d = 3.0 },
							["Wood Gate"] = { w = 10.0, d = 3.0 },
							["Chest"] = { w = 4.0, d = 3.5 },
							["Reinforced Chest"] = { w = 4.2, d = 3.8 },
							["Campfire"] = { w = 4.0, d = 4.0 },
							["Big Ol' Hut"] = { w = 14.0, d = 14.0 },
							["Tribe Totem"] = { w = 6.0, d = 6.0 },
							["Ballista"] = { w = 5.5, d = 6.5 },
						}
						local cn = {
							["Plant Box Farm 3x3"] = {
								description = "3x3 tight Plant Box grid centered in front",
								items = (function()
									local t = {}
									for gx = -1, 1 do
										for gz = 0, 2 do
											t[#t + 1] = { name = "Plant Box", dx = gx * 5.1, dy = -2.2, dz = -6
												- gz * 5.1, yaw = 0 }
										end
									end
									return t
								end)(),
							},
							["Plant Box Farm 5x5"] = {
								description = "5x5 high-yield Plant Box array",
								items = (function()
									local t = {}
									for gx = -2, 2 do
										for gz = 0, 4 do
											t[#t + 1] = { name = "Plant Box", dx = gx * 5.1, dy = -2.2, dz = -6
												- gz * 5.1, yaw = 0 }
										end
									end
									return t
								end)(),
							},
							["Tribe Totem Bunker"] = {
								description = "Central Tribe Totem surrounded by 4 Stone Walls & Reinforced Chest",
								items = {
									{ name = "Tribe Totem", dx = 0, dy = -2.2, dz = -10, yaw = 0 },
									{ name = "Stone Wall", dx = 0, dy = -2.2, dz = -16, yaw = 0 },
									{ name = "Stone Wall", dx = 0, dy = -2.2, dz = -4, yaw = 180 },
									{ name = "Stone Wall", dx = -6, dy = -2.2, dz = -10, yaw = 90 },
									{ name = "Stone Wall", dx = 6, dy = -2.2, dz = -10, yaw = -90 },
									{ name = "Reinforced Chest", dx = 3.2, dy = -2.2, dz = -10, yaw = 0 },
								},
							},
							["Defensive Wall Ring"] = {
								description = "Octagonal Stone Wall defense perimeter around current position",
								items = (function()
									local t = {}
									local co = 12
									for i = 0, 7 do
										local cq = (i / 8) * math.pi * 2
										local dx = math.sin(cq) * co
										local dz = math.cos(cq) * co
										t[#t + 1] =
											{ name = "Stone Wall", dx = dx, dy = -2.2, dz = dz, yaw = math.deg(cq) }
									end
									return t
								end)(),
							},
							["Smelting & Coin Station"] = {
								description = "Dual Campfires, Coin Press, and 2 Storage Chests",
								items = {
									{ name = "Campfire", dx = -4, dy = -2.2, dz = -6, yaw = 0 },
									{ name = "Campfire", dx = 4, dy = -2.2, dz = -6, yaw = 0 },
									{ name = "Coin Press", dx = 0, dy = -2.2, dz = -6, yaw = 0 },
									{ name = "Chest", dx = -4, dy = -2.2, dz = -11, yaw = 0 },
									{ name = "Chest", dx = 4, dy = -2.2, dz = -11, yaw = 0 },
								},
							},
							["Crystal Gate Airlock"] = {
								description = "Double Crystal Gate pinch airlock with flanking Stone Walls",
								items = {
									{ name = "Crystal Gate", dx = 0, dy = -2.2, dz = -8, yaw = 0 },
									{ name = "Crystal Gate", dx = 0, dy = -2.2, dz = -16, yaw = 0 },
									{ name = "Stone Wall", dx = -7, dy = -2.2, dz = -12, yaw = 90 },
									{ name = "Stone Wall", dx = 7, dy = -2.2, dz = -12, yaw = -90 },
								},
							},
							["Quick Hut + Chests"] = {
								description = "Big Ol' Hut with interior Chests and Campfire",
								items = {
									{ name = "Big Ol' Hut", dx = 0, dy = -2.2, dz = 0, yaw = 0 },
									{ name = "Campfire", dx = 0, dy = -2.2, dz = -3, yaw = 0 },
									{ name = "Chest", dx = -3.5, dy = -2.2, dz = -2, yaw = 0 },
									{ name = "Chest", dx = 3.5, dy = -2.2, dz = -2, yaw = 0 },
								},
							},
						}
						local co = {}
						local cq = nil
						local ct = nil
						local cu = nil
						local cv = {}
						local cw = {}
						local cz = nil
						local cA = nil
						local cB = 0
						local cC = 0
						local cD = 0
						local cE = 0
						local cF = 1
						local cG = nil
						local cH = nil
						local function cI(cJ)
							local s = _ts(cJ or ""):match("^%s*(.-)%s*$") or ""
							if s == "" or s == "None" then
								return ""
							end
							return s
						end
						local function cJ(cK)
							if type(cK) == "table" then
								local cL = {}
								for k, v in _pr(cK) do
									if type(k) == "number" and type(v) == "string" then
										local n = cI(v)
										if n ~= "" then
											cL[#cL + 1] = n
										end
									elseif type(k) == "string" and v == _T then
										local n = cI(k)
										if n ~= "" then
											cL[#cL + 1] = n
										end
									end
								end
								return cL
							elseif type(cK) == "string" then
								local cL = {}
								for cM in cK:gmatch("[^,]+") do
									local n = cI(cM)
									if n ~= "" then
										cL[#cL + 1] = n
									end
								end
								return cL
							end
							return {}
						end
						local function cK()
							return cJ(aU("SelectedPlacementType", "Plant Box"))
						end
						local function cL()
							local cM = cK()
							return cM[1] or "Plant Box"
						end
						local function cM()
							return b6()
						end
						local function cN()
							local cO = {}
							local cP = {}
							local cQ = cM()
							if cQ then
								for _, cR in _ip(cQ:GetChildren()) do
									if not cP[cR.Name] then
										cP[cR.Name] = _T
										_tin(cO, cR.Name)
									end
								end
							end
							for k in _pr(cm) do
								if not cP[k] then
									cP[k] = _T
									_tin(cO, k)
								end
							end
							table.sort(cO)
							if #cO == 0 then
								return { "Plant Box", "Wood Wall", "Stone Wall", "Chest", "Campfire", "Big Ol' Hut" }
							end
							return cO
						end
						local function cO()
							local sx = _tn(aU("PlacementSpacingX", 5.1)) or 5.1
							local sz = _tn(aU("PlacementSpacingZ", 5.1)) or 5.1
							return _mx(1, sx), _mx(1, sz)
						end
						local function cP()
							local ax = _mx(1, _mf(_tn(aU("PlacementAmountX", 3)) or 3))
							local az = _mx(1, _mf(_tn(aU("PlacementAmountZ", 1)) or 1))
							return ax, az
						end
						local function cQ()
							local ox = _tn(aU("PlacementOffsetX", 0)) or 0
							local oy = _tn(aU("PlacementOffsetY", -2)) or -2
							local oz = _tn(aU("PlacementOffsetZ", -6)) or -6
							return ox, oy, oz
						end
						local function cR(cS)
							local r = cS or bs()
							if not r then
								return _cf()
							end
							local ox, oy, oz = cQ()
							return r.CFrame * _cf(ox, oy, oz)
						end
						local function cS(cT)
							if aU("PreviewCenter", _F) and cq then
								return cq
							end
							return cR(cT)
						end
						local function cT(cU, cV)
							local cf = cV or cS(cU)
							local sx, sz = cO()
							local ax, az = cP()
							local cW = cL()
							local cX = {}
							for iz = 1, az do
								for ix = 1, ax do
									local dx = (ix - ((ax + 1) * 0.5)) * sx
									local dz = -(iz - 1) * sz
									local cY = cf * _cf(dx, 0, dz)
									cX[#cX + 1] = {
										x = cY.Position.X,
										y = cY.Position.Y,
										z = cY.Position.Z,
										cframe = cY,
										structureName = cW,
									}
								end
							end
							return cX, cf
						end
						local function cU(cV, cW, cX, cY)
							local cZ = cm[cV] or { w = 5.0, d = 5.0 }
							local sx, sz = cO()
							local c0 = _mx(cZ.w, sx)
							local c1 = _mx(cZ.d, sz)
							local c2 = _mx(0, (cW.maxX - cW.minX))
							local c3 = _mx(0, (cW.maxZ - cW.minZ))
							local c4 = _mc(_mf(c2 / c0) + 1, 1, cX or 13)
							local c5 = _mc(_mf(c3 / c1) + 1, 1, cY or 13)
							return c0, c1, c4, c5
						end
						local function cV(cW, cX, cY, cZ, c0)
							if not cY or not cW then
								return _T
							end
							local c1 = cX or cW.structureName or cL()
							if c1 == "" then
								return _F
							end
							local c2, c3 = cU(c1, cY, cZ or 13, c0 or 13)
							return cW.x >= cY.minX - c2 * 0.5
								and cW.x <= cY.maxX + c2 * 0.5
								and cW.z >= cY.minZ - c3 * 0.5
								and cW.z <= cY.maxZ + c3 * 0.5
						end
						local function cW()
							for _, cX in _ip(cw) do
								if cX and cX.Parent then
									_pc(cX.Destroy, cX)
								end
							end
							table.clear(cw)
						end
						local function cX()
							cW()
							for cY, cZ in _ip(co) do
								local c0 = _iw("Part")
								c0.Name = "_KH_LocMarker_" .. _ts(cY)
								c0.Anchored = _T
								c0.CanCollide = _F
								c0.CanQuery = _F
								c0.CanTouch = _F
								c0.Material = Enum.Material.Neon
								c0.Color = _cr(90, 200, 255)
								c0.Transparency = 0.45
								c0.Size = _vn(2.2, 0.5, 2.2)
								c0.CFrame = cZ.cframe or _cf(cZ.x, cZ.y or 0, cZ.z)
								c0.Parent = a5
								cw[#cw + 1] = c0
							end
						end
						local function cY(cZ)
							table.clear(co)
							cW()
							if not cZ then
								cq = nil
								ct = nil
							end
						end
						local function cZ()
							if #co < 2 then
								bf("Placement Fill", "Pick at least 2 corner points first", 3)
								return _F
							end
							local c0, c1 = math.huge, -math.huge
							local c2, c3 = math.huge, -math.huge
							local c4 = 0
							for _, pt in _ip(co) do
								c0 = _mn(c0, pt.x)
								c1 = _mx(c1, pt.x)
								c2 = _mn(c2, pt.z)
								c3 = _mx(c3, pt.z)
								c4 += (pt.y or 0)
							end
							c4 = c4 / #co
							local c5 = { minX = c0, maxX = c1, minZ = c2, maxZ = c3 }
							local c6 = cL()
							local c7, c8, c9, c_ = cU(c6, c5, 13, 13)
							table.clear(co)
							for r = 0, c_ - 1 do
								for c = 0, c9 - 1 do
									local px = c0 + c * c7
									local pz = c2 + r * c8
									if px <= c1 + 0.5 and pz <= c3 + 0.5 then
										_tin(
											co,
											{ x = px, y = c4, z = pz, cframe = _cf(px, c4, pz), structureName = c6 }
										)
									end
								end
							end
							ct = c4
							cX()
							return #co > 0
						end
						local function c0()
							for _, p in _ip(cv) do
								if p and p.Parent then
									_pc(p.Destroy, p)
								end
							end
							table.clear(cv)
							if cu and cu.Parent then
								_pc(cu.Destroy, cu)
							end
							cu = nil
						end
						local function c1()
							return aU("ShowPlacementPreview", _F) == _T
						end
						local function c2()
							local c3 = bs()
							if aU("LockLocations", _F) and #co > 0 then
								local c4 = ct or (c3 and c3.Position.Y - 2) or 0
								return co, _cf(co[1].x, c4, co[1].z)
							end
							return cT(c3, cS(c3))
						end
						local function c3()
							if not c1() then
								c0()
								return
							end
							local c4 = bs()
							if not c4 then
								c0()
								return
							end
							c0()
							local c5 = _iw("Model")
							c5.Name = "PreviewPlacement"
							c5.Parent = a5
							cu = c5
							local c6 = c2()
							local c7 = cL()
							local c8 = cm[c7] or { w = 4.5, d = 4.5 }
							for c9, c_ in _ip(c6) do
								if c9 > 64 then
									break
								end
								local da = _iw("Part")
								da.Name = "PreviewCell_" .. _ts(c9)
								da.Anchored = _T
								da.CanCollide = _F
								da.CanQuery = _F
								da.CanTouch = _F
								da.Material = Enum.Material.ForceField
								da.Color = _cr(110, 225, 255)
								da.Transparency = 0.45
								da.Size = _vn(c8.w, 1.5, c8.d)
								da.CFrame = c_.cframe or _cf(c_.x, c_.y or (c4.Position.Y - 2), c_.z)
								da.Parent = c5
								cv[#cv + 1] = da
							end
						end
						local function c4()
							local c5 = a5.CurrentCamera
							local c6 = aY:GetMouseLocation()
							if not c5 then
								return nil
							end
							local c7 = c5:ViewportPointToRay(c6.X, c6.Y)
							local c8 = _RP.new()
							c8.FilterType = Enum.RaycastFilterType.Exclude
							local ch = bq()
							c8.FilterDescendantsInstances = ch and { ch, cu } or { cu }
							return a5:Raycast(c7.Origin, c7.Direction * 350, c8)
						end
						local function c5()
							if not aU("SelectPlacementLocations", _F) then
								return
							end
							local c6 = c4()
							if not c6 then
								return
							end
							local c7 = c6.Position
							for c8, c9 in _ip(co) do
								if (_vn(c9.x, c9.y or c7.Y, c9.z) - c7).Magnitude < 2.5 then
									_trm(co, c8)
									cX()
									c3()
									return
								end
							end
							_tin(co, { x = c7.X, y = c7.Y, z = c7.Z, cframe = _cf(c7), structureName = cL() })
							ct = c7.Y
							cX()
							c3()
						end
						local function c6()
							if cz then
								_pc(cz.Disconnect, cz)
								cz = nil
							end
							if aU("SelectPlacementLocations", _F) and a6 then
								local ok, c7 = _pc(a6.GetMouse, a6)
								if ok and c7 and c7.Button1Down then
									cz = c7.Button1Down:Connect(c5)
								end
							end
						end
						local function c7()
							if cG then
								_pc(function()
									cG.Enabled = _F
									cG:Destroy()
								end)
								cG = nil
							end
							if cH then
								_pc(cH.Destroy, cH)
								cH = nil
							end
							local c8 = br()
							if c8 and c8.Health > 0 then
								_pc(c8.ChangeState, c8, Enum.HumanoidStateType.Running)
							end
						end
						local function c8(c9)
							local c_ = bs()
							local da = br()
							if not c_ or not da then
								return
							end
							if not cG or not cG.Parent or not cH or not cH.Parent then
								local db = _iw("Attachment")
								db.Name = "_KH_BuildAtt0"
								db.Parent = c_
								local dc = _iw("Attachment")
								dc.Name = "_KH_BuildAtt1"
								dc.Parent = a5.Terrain or a5
								local dd = _iw("AlignPosition")
								dd.Name = "_KH_BuildAlign"
								dd.Mode = Enum.PositionAlignmentMode.TwoAttachment
								dd.Attachment0 = db
								dd.Attachment1 = dc
								dd.ForceLimitMode = Enum.ForceLimitMode.Magnitude
								dd.MaxForce = 1e6
								dd.Responsiveness = 50
								dd.MaxVelocity = 35
								dd.Parent = c_
								cG = dd
								cH = dc
							end
							cG.Enabled = _T
							cH.WorldPosition = c9
							_pc(da.ChangeState, da, Enum.HumanoidStateType.Physics)
						end
						local function c9(c_)
							local da = c_ and c_.Character and c_.Character:FindFirstChild("HumanoidRootPart")
							if not da then
								da = bs()
							end
							if not da then
								return _F
							end
							local db = cl.ItemName or "Crystal Gate"
							local dc = ck[db]
								or { Shift_X = cl.Shift_X, Shift_Z = cl.Shift_Z, X_Offset = cl.X_Offset, Z_Offset = cl.Z_Offset }
							local dd = da.CFrame
							local de = dd * _cf(-(dc.X_Offset or 0) - (dc.Shift_X or 0), -2, dc.Z_Offset or -8)
							local df = dd
								* _cf(
									(dc.X_Offset or 0) + (dc.Shift_X or 0),
									-2,
									-(dc.Z_Offset or -8) + (dc.Shift_Z or 0)
								)
							local dg = b1(db, de)
							local dh = b1(db, df)
							return dg or dh
						end
						local function c_()
							local da = bs()
							if not da then
								return _F
							end
							local db = aU("QuickHutHutOption", "Big Ol' Hut")
							return b1(db, da.CFrame * _cf(0, -2, 0))
						end
						local function da(db, dc)
							local bp = cn[db]
							local dd = bs()
							if not bp or not dd then
								return _F, 0
							end
							local de = _mr(_tn(dc) or 0)
							local df = _cf(dd.Position) * _ca(0, _sl(2, dd.CFrame:ToEulerAnglesYXZ()) + de, 0)
							local dg = 0
							for _, dh in _ip(bp.items or {}) do
								local di = df * _cf(dh.dx or 0, dh.dy or -2.2, dh.dz or 0) * _ca(0, _mr(dh.yaw or 0), 0)
								if b1(dh.name, di) then
									dg += 1
								end
							end
							return dg > 0, dg
						end
						local function db(dc, dd)
							local de = bs()
							local df = cM()
							if not de or not df or type(dc) ~= "string" or dc == "" then
								return _F
							end
							local r = _tn(dd) or 35
							local dg = {}
							local dh = de.CFrame:Inverse()
							for _, di in _ip(df:GetChildren()) do
								local p = bu(di)
								if p and (p - de.Position).Magnitude <= r then
									local ok, dj = _pc(di.GetPivot, di)
									local dk = (ok and _tf(dj) == "CFrame") and dj or _cf(p)
									local dl = dh * dk
									local _, dm = dl:ToEulerAnglesYXZ()
									_tin(
										dg,
										{
											name = di.Name,
											dx = _mf(dl.Position.X * 100) / 100,
											dy = _mf(dl.Position.Y * 100) / 100,
											dz = _mf(dl.Position.Z * 100) / 100,
											yaw = _mf(math.deg(dm) * 10) / 10,
										}
									)
								end
							end
							if #dg == 0 then
								return _F
							end
							cn[dc] = { description = _sf("Captured (%d structures)", #dg), items = dg }
							bD("ASTER/Booga/blueprints/" .. dc:gsub("[^%w_%- ]", "_") .. ".json", cn[dc])
							return _T
						end
						local function dc()
							local dd = cK()
							return #dd > 0
						end
						local function dd(dt)
							local de = os.clock()
							if c1() then
								cB += (dt or 0.016)
								if cB >= 0.12 then
									cB = 0
									c3()
								end
							elseif cu then
								c0()
								cB = 0
							end
							if aU("StartPlacement", _F) and de - cC >= 0.28 then
								cC = de
								local df = c2()
								local dg = cK()
								local dh = dg[1] or "Plant Box"
								for _, di in _ip(df) do
									local cf = di.cframe or _cf(di.x, di.y or 0, di.z)
									b1(di.structureName or dh, cf)
								end
							end
							if aU("TweenPlacement", _F) and de - cD >= 0.22 then
								cD = de
								local df = c2()
								if #df > 0 then
									if cF > #df then
										cF = 1
									end
									local dg = df[cF]
									local cf = dg.cframe or _cf(dg.x, dg.y or 0, dg.z)
									local dh = bs()
									if dh then
										local di = cf.Position + _vn(0, 4, 0)
										if (dh.Position - di).Magnitude > 10 then
											c8(di)
										else
											b1(dg.structureName or cL(), cf)
											cF += 1
										end
									end
								end
							elseif cG then
								c7()
							end
							if cl.Enabled and de - cE >= 0.35 then
								cE = de
								c9(cl.TargetPlayer)
							end
						end
						if not cA and aY and aY.InputBegan then
							cA = aY.InputBegan:Connect(function(de, gp)
								if gp then
									return
								end
								if cl.Keybind and de.KeyCode == cl.Keybind then
									cl.Enabled = not cl.Enabled
								end
							end)
							_tin(S.TempConnections, cA)
						end
						if a_ and type(a_.AddGroupbox) == "function" then
							local de = a_:AddGroupbox("Custom Placement & Preview", "grid")
							bj(de, "PlacementAmountZ", {
								Text = "Row Depth (Z)",
								Default = 1,
								Min = 1,
								Max = 8,
								Decimals = 0,
								Callback = function(df)
									aS.PlacementAmountZ = _mf(_tn(df) or 1)
								end,
							})
							bj(de, "PlacementOffsetX", {
								Text = "Anchor Offset X",
								Default = 0,
								Min = -25,
								Max = 25,
								Decimals = 1,
								Callback = function(df)
									aS.PlacementOffsetX = _tn(df) or 0
									c3()
								end,
							})
							bj(de, "PlacementOffsetZ", {
								Text = "Anchor Offset Z",
								Default = -6,
								Min = -25,
								Max = 25,
								Decimals = 1,
								Callback = function(df)
									aS.PlacementOffsetZ = _tn(df) or -6
									c3()
								end,
							})
							bi(de, "ShowPlacementPreview", {
								Text = "Show Placement Preview",
								Default = _F,
								Callback = function(df)
									aS.ShowPlacementPreview = df
									if not df then
										c0()
									else
										c3()
									end
								end,
							})
							bi(de, "PreviewCenter", {
								Text = "Lock Preview Anchor",
								Default = _F,
								Callback = function(df)
									aS.PreviewCenter = df
									if df then
										cq = cR(bs())
									else
										cq = nil
									end
								end,
							})
							bi(de, "SelectPlacementLocations", {
								Text = "Click Map to Pick Locations",
								Default = _F,
								Callback = function(df)
									aS.SelectPlacementLocations = df
									c6()
								end,
							})
							bi(de, "LockLocations", {
								Text = "Lock Custom Locations",
								Default = _F,
								Callback = function(df)
									aS.LockLocations = df
								end,
							})
							bo(de, "FillLocationsBtn", {
								Text = "Fill Rectangle Between Picked Points",
								Callback = function()
									cZ()
									c3()
								end,
							})
							bo(de, "ClearLocationsBtn", {
								Text = "Clear Picked Locations",
								Callback = function()
									cY(_F)
									c3()
								end,
							})
							bi(de, "StartPlacement", {
								Text = "Auto Place Grid",
								Default = _F,
								Callback = function(df)
									aS.StartPlacement = df
									if df and dc() then
										aS.TweenPlacement = _F
									end
								end,
							})
							bi(de, "TweenPlacement", {
								Text = "Tween & Place Grid",
								Default = _F,
								Callback = function(df)
									aS.TweenPlacement = df
									if df then
										aS.StartPlacement = _F
										cF = 1
									else
										c7()
									end
								end,
							})
							local df = a_:AddGroupbox("Pinch & Schematic Blueprints", "layers")
							local dg = {}
							for k in _pr(ck) do
								_tin(dg, k)
							end
							table.sort(dg)
							bk(df, "PinchStructure", {
								Text = "Pinch Structure",
								Values = dg,
								Default = "Crystal Gate",
								Callback = function(dh)
									if type(dh) == "string" then
										cl.ItemName = dh
										cl.StructureID = bU(dh)
										local di = ck[dh]
										if di then
											cl.Shift_X = di.Shift_X
											cl.Shift_Z = di.Shift_Z
											cl.X_Offset = di.X_Offset
											cl.Z_Offset = di.Z_Offset
										end
									end
								end,
							})
							bj(df, "PinchShiftX", {
								Text = "Pinch Shift X",
								Default = 0,
								Min = -15,
								Max = 15,
								Decimals = 1,
								Callback = function(dh)
									local n = _tn(dh) or 0
									cl.Shift_X = n
									if ck[cl.ItemName] then
										ck[cl.ItemName].Shift_X = n
									end
								end,
							})
							bj(df, "PinchShiftZ", {
								Text = "Pinch Shift Z",
								Default = 0,
								Min = -15,
								Max = 15,
								Decimals = 1,
								Callback = function(dh)
									local n = _tn(dh) or 0
									cl.Shift_Z = n
									if ck[cl.ItemName] then
										ck[cl.ItemName].Shift_Z = n
									end
								end,
							})
							bi(df, "PinchEnabled", {
								Text = "Auto Pinch Place (Hotkey G)",
								Default = _F,
								Callback = function(dh)
									cl.Enabled = dh
								end,
							})
							local dh = {}
							for k in _pr(cn) do
								_tin(dh, k)
							end
							table.sort(dh)
							bk(df, "SelectedBlueprint", {
								Text = "Schematic Blueprint",
								Values = dh,
								Default = "Plant Box Farm 3x3",
								Callback = function(di)
									if type(di) == "string" then
										aS.SelectedBlueprint = di
									end
								end,
							})
							bj(df, "BlueprintRotation", {
								Text = "Blueprint Rotation (deg)",
								Default = 0,
								Min = 0,
								Max = 270,
								Decimals = 0,
								Callback = function(di)
									aS.BlueprintRotation = _tn(di) or 0
								end,
							})
							bo(df, "BuildBlueprintBtn", {
								Text = "Build Selected Blueprint",
								Callback = function()
									local di = aU("SelectedBlueprint", "Plant Box Farm 3x3")
									local ok, dj = da(di, aU("BlueprintRotation", 0))
									bf(
										"Blueprint",
										ok and _sf("Placed %d structures for %s", dj, di) or "Failed to place blueprint",
										3
									)
								end,
							})
							bo(df, "CaptureBlueprintBtn", {
								Text = "Save Nearby Structures as Blueprint",
								Callback = function()
									local di = "Custom_" .. _ts(os.time())
									if db(di, 35) then
										bf("Blueprint", "Saved " .. di, 3)
									else
										bf("Blueprint", "No deployables within 35 studs", 3)
									end
								end,
							})
						end
						cj.GateConfigs = ck
						cj.ConfigPinch = cl
						cj.Blueprints = cn
						cj.StructureDimensions = cm
						cj.GetAvailableDeployableTypes = cN
						cj.GetResolvedPlacementTypeName = cL
						cj.GetResolvedPlacementTypeNames = cK
						cj.ComputeCustomPlacementAnchorCFrame = cR
						cj.BuildCustomPlacementCellsFromAnchor = cT
						cj.GetCustomPlacementFillMetrics = cU
						cj.IsCellWithinCustomBounds = cV
						cj.FillCustomPlacementLocations = cZ
						cj.ClearCustomPlacementLocations = cY
						cj.UpdateCustomPlacementPreview = c3
						cj.ClearCustomPlacementPreview = c0
						cj.PlacePinchAroundTarget = c9
						cj.PlaceQuickHutAtRoot = c_
						cj.BuildBlueprint = da
						cj.SaveCustomBlueprintFromNearby = db
						cj.StopPlacementTween = c7
						cj.StepPlacementSystems = dd
					end
					do
						_tin(S.StepHooks, {
							name = "AutoBuild_HealEat",
							fn = function()
								if bc.Cleaned or S.Unloaded then
									return
								end
								bc.Heal.StepAutoHeal()
								bc.Heal.StepAutoEat()
								bc.Heal.StepWasteFruits()
							end,
						})
						_tin(S.StepHooks, {
							name = "AutoBuild_PickupChestDrop",
							fn = function()
								if bc.Cleaned or S.Unloaded then
									return
								end
								bc.Pickup.StepAutoPickup()
								bc.Pickup.StepTeleportDropsToChest()
								bc.Pickup.StepAutoChest()
								bc.Pickup.StepAutoDrop()
							end,
						})
						_tin(S.StepHooks, {
							name = "AutoBuild_PlantHarvest",
							fn = function()
								if bc.Cleaned or S.Unloaded then
									return
								end
								bc.Farm.StepAutoPlantAndHarvest()
							end,
						})
						_tin(S.StepHooks, {
							name = "AutoBuild_CraftPotions",
							fn = function()
								if bc.Cleaned or S.Unloaded then
									return
								end
								bc.Craft.StepAutoCraft()
								bc.Craft.StepAutoCraftEquip()
								bc.Craft.StepAutoCraftPotion()
							end,
						})
						_tin(S.StepHooks, {
							name = "AutoBuild_ForgeSandRebirthSaddle",
							fn = function()
								if bc.Cleaned or S.Unloaded then
									return
								end
								bc.WorldAuto.StepCampfireAndForge()
								bc.WorldAuto.StepAutoSand()
								bc.WorldAuto.StepAutoRebirth()
								bc.WorldAuto.StepAutoSaddle()
								bc.WorldAuto.StepCoinPressAndCrates()
							end,
						})
						_tin(S.StepHooks, {
							name = "AutoBuild_PlacementBuild",
							fn = function(dt)
								if bc.Cleaned or S.Unloaded then
									return
								end
								bc.Build.StepPlacementSystems(dt)
							end,
						})
						_tin(S.UnloadHooks, function()
							bc.Cleaned = _T
							bc.Heal.StopAutoHeal()
							bc.Pickup.SetAutoChestLoop(_F)
							bc.Farm.PlantStopMovement()
							bc.Farm.ClearPlantBoxPreview()
							bc.Build.StopPlacementTween()
							bc.Build.ClearCustomPlacementPreview()
							bc.Build.ClearCustomPlacementLocations(_T)
							bc.WorldAuto.ResetSandFarmState()
							aS.SelectPlacementLocations = _F
							aS.StartPlacement = _F
							aS.TweenPlacement = _F
							bc.Build.ConfigPinch.Enabled = _F
							for _, cj in _ip(S.TempConnections or {}) do
								if
									_tf(cj) == "RBXScriptConnection"
									or (type(cj) == "table" and type(cj.Disconnect) == "function")
								then
									_pc(cj.Disconnect, cj)
								end
							end
							table.clear(S.TempConnections)
						end)
					end
				end
			end)()
			if type(aO) == "function" then
				aO(aN)
			end
		end
		do
			local aO = (function()
				return function(aP)
					if type(aP) ~= "table" then
						return
					end
					local aQ = aP.Library
					local aR = aP.Window
					local aS = aP.Tabs or {}
					local S = aP.S or {}
					local aT = aP.State or S.State or {}
					local aU = aP.Connections or S.Connections or {}
					local aV = aP.SavedOriginals or {}
					S.State = S.State or aT
					S.Connections = S.Connections or aU
					S.TempConnections = S.TempConnections or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					aP.VisualsExt = aP.VisualsExt or {}
					local aW = aP.VisualsExt
					local aX = aP.CLEAN_SLUG or "Booga_Booga_Christmas"
					local aY = aP.OVERWORLD_PLACE_ID or 11729688377
					local aZ = aP.VOID_PLACE_ID or 11879754496
					local a2 = 85016391652478
					local a3 = aS.ESPTab or aP.ESPTab
					local a4 = aS.WorldTab or aP.WorldTab
					local a5 = aS.UtilityTab or aP.UtilityTab
					local function a6(a7)
						if game and type(game.GetService) == "function" then
							local ok, a8 = _pc(game.GetService, game, a7)
							if ok and a8 then
								return a8
							end
						end
						return nil
					end
					local a7 = aP.Players or a6("Players")
					local a8 = aP.ReplicatedStorage or a6("ReplicatedStorage")
					local a9 = aP.RunService or a6("RunService")
					local a_ = aP.UserInputService or a6("UserInputService")
					local ba = aP.Lighting or a6("Lighting")
					local bc = aP.TeleportService or a6("TeleportService")
					local bd = aP.HttpService or a6("HttpService")
					local be = aP.VirtualUser or a6("VirtualUser")
					local bf = aP.VirtualInputManager or a6("VirtualInputManager")
					local bh = a6("TweenService")
					local bi = a6("GuiService")
					local bj = a6("Stats")
					local bk = a6("CoreGui")
					local bl = a6("StarterGui")
					local bm = aP.LocalPlayer or (a7 and a7.LocalPlayer)
					local function bn(bo)
						if type(aP.GENV) == "table" then
							local v = _rg(aP.GENV, bo)
							if v ~= nil then
								return v
							end
						end
						local bq = _rg(_G, bo)
						if bq ~= nil then
							return bq
						end
						local br = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
						if type(br) == "function" then
							local ok, bs = _pc(br)
							if ok and type(bs) == "table" then
								local bt = _rg(bs, bo)
								if bt ~= nil then
									return bt
								end
							end
						end
						return nil
					end
					local bo = aP.safeCall
						or function(bq, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, br, bs = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:" .. _ts(aX) .. ":M04:" .. _ts(bq) .. "] " .. _ts(br))
							end
							return ok, br, bs
						end
					local bq = aP.clearConnection
						or function(br)
							local bs = aU[br]
							if bs then
								if
									_tf(bs) == "RBXScriptConnection"
									or (type(bs) == "table" and type(bs.Disconnect) == "function")
								then
									_pc(function()
										bs:Disconnect()
									end)
								end
								aU[br] = nil
							end
						end
					local br = aP.getFlag
						or function(bs, bt)
							if type(aT) == "table" and aT[bs] ~= nil then
								return aT[bs]
							end
							if aQ and type(aQ.Flags) == "table" and aQ.Flags[bs] ~= nil then
								return aQ.Flags[bs]
							end
							if
								aQ
								and type(aQ.Options) == "table"
								and type(aQ.Options[bs]) == "table"
								and aQ.Options[bs].Value ~= nil
							then
								return aQ.Options[bs].Value
							end
							if
								aQ
								and type(aQ.Toggles) == "table"
								and type(aQ.Toggles[bs]) == "table"
								and aQ.Toggles[bs].Value ~= nil
							then
								return aQ.Toggles[bs].Value
							end
							return bt
						end
					local function bs(bt, bu)
						aT[bt] = bu
						if aQ and type(aQ.Flags) == "table" then
							aQ.Flags[bt] = bu
						end
					end
					local function bt(bu)
						if not aQ or type(aQ.Options) ~= "table" then
							return _F
						end
						return aQ.Options[bu] == nil and (not aQ.Toggles or aQ.Toggles[bu] == nil)
					end
					local function bu(bw, by, bz, bA)
						if aQ and type(aQ.Notify) == "function" then
							_pc(function()
								aQ:Notify({
									Title = _ts(bw or "Booga Booga"),
									Description = _ts(by or ""),
									Time = _tn(bz) or 3,
									Type = bA,
								})
							end)
						end
					end
					local function bw()
						if workspace ~= nil then
							return workspace
						end
						return a6("Workspace")
					end
					local function by()
						local ws = bw()
						if not ws or _tf(ws) ~= "Instance" then
							return nil
						end
						local ok, bz = _pc(function()
							return ws.Terrain
						end)
						if ok and _tf(bz) == "Instance" then
							return bz
						end
						return ws:FindFirstChildOfClass("Terrain")
					end
					local function bz()
						local ws = bw()
						if not ws or _tf(ws) ~= "Instance" then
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
					local function bA(bB)
						local p = bB or bm
						if not p or _tf(p) ~= "Instance" then
							return nil
						end
						local ok, bC = _pc(function()
							return p.Character
						end)
						if ok and _tf(bC) == "Instance" and bC.Parent then
							return bC
						end
						return nil
					end
					local function bB(bC)
						local bD = nil
						if _tf(bC) == "Instance" then
							if bC:IsA("Player") then
								bD = bA(bC)
							else
								bD = bC
							end
						else
							bD = bA(bm)
						end
						if not bD or _tf(bD) ~= "Instance" then
							return nil
						end
						return bD:FindFirstChildOfClass("Humanoid")
					end
					local function bC(bD)
						local bE = nil
						if _tf(bD) == "Instance" then
							if bD:IsA("Player") then
								bE = bA(bD)
							else
								bE = bD
							end
						else
							bE = bA(bm)
						end
						if not bE or _tf(bE) ~= "Instance" then
							return nil
						end
						return bE:FindFirstChild("HumanoidRootPart")
							or bE:FindFirstChild("Torso")
							or bE:FindFirstChild("UpperTorso")
							or bE.PrimaryPart
					end
					local function bD()
						if type(tick) == "function" then
							local ok, t = _pc(tick)
							if ok and type(t) == "number" then
								return t
							end
						end
						return os.clock()
					end
					local function bE(s)
						if type(s) ~= "string" then
							return ""
						end
						return (s:match("^%s*(.-)%s*$")) or ""
					end
					local function bF(bG)
						local n = _mx(0, _mf(_tn(bG) or 0))
						local h = _mf(n / 3600)
						local m = _mf((n % 3600) / 60)
						local s = n % 60
						if h > 0 then
							return _sf("%dh %02dm", h, m)
						elseif m > 0 then
							return _sf("%dm %02ds", m, s)
						end
						return _sf("%ds", s)
					end
					local function bG(bH, fn)
						for _, bI in _ip(S.StepHooks) do
							if type(bI) == "table" and bI.name == bH then
								bI.fn = fn
								return
							end
						end
						_tin(S.StepHooks, { name = bH, fn = fn })
					end
					local function bH(bI, fn)
						for _, bJ in _ip(S.RenderHooks) do
							if type(bJ) == "table" and bJ.name == bI then
								bJ.fn = fn
								return
							end
						end
						_tin(S.RenderHooks, { name = bI, fn = fn })
					end
					local function bI(fn)
						if type(fn) == "function" then
							_tin(S.UnloadHooks, fn)
						end
					end
					local M4 = {
						SessionStart = os.clock(),
						ModConns = {},
						StepAcc = {
							WorldScan = 0,
							StaffCheck = 0,
							NearbyCheck = 0,
							StatsTick = 0,
							HopTick = 0,
							IdleTick = 0,
							WebhookTick = 0,
						},
						Esp = {
							Drawings = {},
							Highlights = {},
							Billboards = {},
							CustomTargets = {},
							CachedWorldTargets = {},
							WhitelistSet = {},
							WhitelistRaw = nil,
							ItemTokens = {},
							ItemTokensRaw = nil,
							DrawingChecked = _F,
							DrawingAPI = nil,
							LastCleanupAt = 0,
						},
						World = {
							LightingSaved = nil,
							EffectsSaved = {},
							TerrainSaved = nil,
							WaterPad = nil,
							SavedFOV = nil,
							SavedMaxZoom = nil,
							FreeCamActive = _F,
							FreeCamCFrame = nil,
							FreeCamPrevWalkSpeed = nil,
							FreeCamCamType = nil,
							FreeCamCamSubject = nil,
							SpectatingPlayer = nil,
							HideMapToken = 0,
							PotatoToken = 0,
							HidePlayersSaved = {},
							RenderingDisabled = _F,
							FpsCapModified = _F,
						},
						Move = {
							FlyActive = _F,
							FlyBV = nil,
							FlyBG = nil,
							NoclipWorldSaved = {},
							LastSafeCFrame = nil,
							SavedVoidHeight = nil,
							GlideActive = _F,
							GlideToken = 0,
							SpinAngle = 0,
							FreezeApplied = _F,
							JumpPowerSaved = nil,
							JumpHeightSaved = nil,
							SavedSpot = nil,
							Landmarks = {},
							LandmarkNames = { "Spawn Island" },
						},
						Protect = {
							StaffAlerted = {},
							NearbyAlerted = {},
							AntiKickInstalled = _F,
							AntiKickWarned = _F,
							AutoRejoinInstalled = _F,
							AutoRejoinTriggered = _F,
							IdleHooksInstalled = _F,
							LastIdlePulse = os.clock(),
							ChattedConnected = _F,
							Deaths = 0,
							LastDiedChar = nil,
							WebhookQueue = {},
							WebhookDraining = _F,
							WebhookSentTimes = {},
							WebhookDisconnectSent = _F,
							LastWebhookStatus = "Idle",
						},
						Servers = {
							PublicList = {},
							BrowserLabels = { "Press Refresh Servers" },
							LabelToJob = {},
							HopTimerRemaining = 0,
							PreviousJobId = nil,
						},
						Labels = {},
					}
					local function bJ(bK)
						if bK then
							_tin(M4.ModConns, bK)
						end
						return bK
					end
					do
						local bK = {
							ESPChamsEnabled = _F,
							ESPBoxesEnabled = _T,
							ESPTracersEnabled = _F,
							ESP_ShowGodPlayer = _T,
							ESP_ShowGodArmor = _T,
							ESPWhitelist = "",
							ESPNearestOnly = _F,
							ESPTargetOnly = _F,
							ESPTargetPlayer = "",
							ESPOptionDistanceAll = 500,
							CritterESPEnabled = _F,
							WanderingTraderESPEnabled = _F,
							HolidayESPEnabled = _F,
							SelectedOres = { ["Gold"] = _T, ["Crystal Lode"] = _T, ["Meteor Core"] = _T },
							SelectedGodBosses = { ["Crystal Guardian"] = _T, ["Shelly Spirit"] = _T, ["Queen Ant"] = _T },
							SelectedCritters = {},
							GodPlayerESPColor = _cr(255, 200, 60),
							OreESPColor = _cr(255, 215, 60),
							GodBossESPColor = _cr(255, 75, 75),
							TotemESPColor = _cr(160, 120, 255),
							CritterESPColor = _cr(255, 165, 90),
							TraderESPColor = _cr(90, 220, 255),
							HolidayESPColor = _cr(255, 110, 175),
							ItemESPColor = _cr(110, 255, 140),
							ESPColors = {
								PlayerESP = _cr(80, 220, 255),
								GodPlayer = _cr(255, 200, 60),
								OreESP = _cr(255, 215, 60),
								GodBoss = _cr(255, 75, 75),
								TribeTotem = _cr(160, 120, 255),
								Critter = _cr(255, 165, 90),
								WanderingTrader = _cr(90, 220, 255),
								Holiday = _cr(255, 110, 175),
								ItemESP = _cr(110, 255, 140),
							},
							ESPOptionDistances = {
								["Show Names"] = 500,
								["Show Distance"] = 500,
								["GodPlayer Esp"] = 600,
								["GodArmor Pieces"] = 450,
								AllOptions = 500,
							},
							Fullbright = _F,
							NoFog = _F,
							NoAtmosphere = _F,
							ForceTime = _F,
							TimeOfDay = 12,
							CustomAmbient = _F,
							AmbientColor = _cr(170, 170, 185),
							ClearWaterEnabled = _F,
							WaterWalkEnabled = _F,
							CustomFOV = _F,
							CameraFOV = 85,
							UnlockMaxZoom = _F,
							SpectatePlayersEnabled = _F,
							SpectateTarget = "",
							Disable3DRendering = _F,
							FPSCapEnabled = _F,
							FPSCap = 120,
							HideOtherPlayers = _F,
							WalkAssistEnabled = _F,
							InfiniteJump = _F,
							JumpPowerEnabled = _F,
							JumpPower = 50,
							FreezeCharacter = _F,
							SpinCharacter = _F,
							SpinSpeed = 20,
							GoldNoclip = _F,
							AntiVoidEnabled = _F,
							VoidYThreshold = -80,
							TeleportPlayerPick = "",
							TeleportGlideSpeed = 85,
							LandmarkPick = "Spawn Island",
							AntiAFKEnabled = _T,
							IdlePulseInterval = 240,
							AntiKickEnabled = _F,
							AutoRejoinEnabled = _F,
							AutoBedRespawn = _F,
							NearbyAlertRange = 75,
							ChatCommandsEnabled = _F,
							WebhookEnabled = _F,
							WebhookURL = "",
							WebhookPingId = "",
							WebhookPingOnDisconnect = _F,
							WebhookOnDeath = _F,
							WebhookOnStaff = _F,
							WebhookTimerEnabled = _F,
							WebhookTimerInterval = 15,
							WebhookSelectItems = "",
							HopToMode = "Smallest",
							ServerMinPlayers = 0,
							ServerMaxPlayers = 40,
							ServerPick = "Press Refresh Servers",
							HopTimerEnabled = _F,
							HopTimerMinutes = 30,
							AutoSaveSpot = _T,
							ServerLinkInput = "",
						}
						for k, v in _pr(bK) do
							if aT[k] == nil then
								aT[k] = v
							end
						end
					end
					local bK = {}
					do
						local bL = { "God Halo", "God Chestplate", "God Legs", "God Greaves", "God Crown" }
						local bM = {
							"gold",
							"crystal",
							"emerald",
							"iron",
							"coal",
							"ice",
							"magnetite",
							"adurite",
							"void shard",
							"meteor core",
							"pink diamond",
							"spirit",
						}
						local bN = {
							"crystal guardian",
							"shelly spirit",
							"giant shelly",
							"shelly",
							"queen ant",
							"ant queen",
							"god",
							"guardian",
							"boss",
							"yeti",
						}
						local bO = {
							"present",
							"gift",
							"santa",
							"snowman",
							"candy",
							"ornament",
							"sleigh",
							"holiday",
							"christmas",
							"gingerbread",
							"reindeer",
							"festive",
							"nutcracker",
						}
						function bK.resolveAdorneePart(bP)
							if _tf(bP) ~= "Instance" then
								return nil
							end
							if bP:IsA("BasePart") then
								return bP
							end
							if bP:IsA("Model") then
								local bQ = bP.PrimaryPart
								if bQ and bQ:IsA("BasePart") then
									return bQ
								end
								local bR = bP:FindFirstChild("Crystal Guardian", _T)
								if bR and bR:IsA("BasePart") then
									return bR
								end
								local bS = bP:FindFirstChild("HumanoidRootPart") or bP:FindFirstChild("Hitbox")
								if bS and bS:IsA("BasePart") then
									return bS
								end
								return bP:FindFirstChildWhichIsA("BasePart", _T)
							end
							return bP:FindFirstChildWhichIsA("BasePart", _T)
						end
						function bK.resolveTargetCFrame(bP)
							if _tf(bP) ~= "Instance" then
								return nil
							end
							if bP:IsA("BasePart") then
								return bP.CFrame
							end
							local bQ = bP:FindFirstChild("Crystal Guardian", _T)
							if bQ and bQ:IsA("BasePart") then
								return bQ.CFrame
							end
							if bP:IsA("Model") then
								local ok, bR = _pc(bP.GetPivot, bP)
								if ok and _tf(bR) == "CFrame" then
									return bR
								end
							end
							local bR = bK.resolveAdorneePart(bP)
							if bR then
								return bR.CFrame
							end
							return nil
						end
						function bK.getSelectedSet(bP)
							local bQ = br(bP, nil)
							if type(bQ) ~= "table" then
								return nil
							end
							local bR = {}
							local bS = _F
							for k, v in _pr(bQ) do
								if type(k) == "string" and v == _T then
									bR[k:lower()] = _T
									bS = _T
								elseif type(k) == "number" and type(v) == "string" and v ~= "" then
									bR[v:lower()] = _T
									bS = _T
								end
							end
							if not bS then
								return nil
							end
							return bR
						end
						function bK.isGodPlayer(bP)
							if not bP or _tf(bP) ~= "Instance" then
								return _F, 0
							end
							local bQ = 0
							local bR = _F
							local bS = bP:FindFirstChildOfClass("Humanoid")
							if bS and bS.MaxHealth > 1000 then
								bR = _T
							end
							for _, bT in _ip(bL) do
								if bP:FindFirstChild(bT) then
									bQ += 1
									bR = _T
								end
							end
							return bR, bQ
						end
						function bK.isMeteorCore(bP)
							if _tf(bP) ~= "Instance" or not bP.Parent then
								return _F
							end
							local nm = bP.Name
							if nm == "Meteor Core" or nm == "Crystal Meteor Core" or nm == "Magnetite Meteor Core" then
								return _T
							end
							return nm:find("Meteor Core", 1, _T) ~= nil
						end
						function bK.normalizeDisplayName(bP)
							if bP == "Meteor Core" then
								return "Magnetite Meteor Core"
							end
							return _ts(bP or "Unknown")
						end
						function bK.matchesAnyKeyword(bP, bQ)
							for _, kw in _ip(bQ) do
								if bP:find(kw, 1, _T) then
									return _T
								end
							end
							return _F
						end
						function bK.isOreMatch(bP)
							if _tf(bP) ~= "Instance" then
								return _F
							end
							local nm = bP.Name:lower()
							local bQ = bK.getSelectedSet("SelectedOres")
							if bQ and not bQ["all"] and not bQ["alloptions"] then
								for bR in _pr(bQ) do
									if nm:find(bR, 1, _T) then
										return _T
									end
								end
								return _F
							end
							return bK.matchesAnyKeyword(nm, bM)
						end
						function bK.isGodBossMatch(bP)
							if _tf(bP) ~= "Instance" then
								return _F
							end
							local nm = bP.Name:lower()
							local bQ = bK.getSelectedSet("SelectedGodBosses")
							if bQ and not bQ["all"] and not bQ["alloptions"] then
								for bR in _pr(bQ) do
									if nm:find(bR, 1, _T) then
										return _T
									end
								end
								return _F
							end
							return bK.matchesAnyKeyword(nm, bN)
						end
						function bK.isTribeTotem(bP)
							if _tf(bP) ~= "Instance" then
								return _F
							end
							local nm = bP.Name:lower()
							return nm:find("totem", 1, _T) ~= nil
						end
						function bK.isWanderingTrader(bP)
							if _tf(bP) ~= "Instance" then
								return _F
							end
							local nm = bP.Name:lower()
							return nm:find("wandering trader", 1, _T) ~= nil or nm:find("trader", 1, _T) ~= nil
						end
						function bK.isHolidayTarget(bP)
							if _tf(bP) ~= "Instance" then
								return _F
							end
							local nm = bP.Name:lower()
							return bK.matchesAnyKeyword(nm, bO)
						end
						function bK.parseItemFilterTokens(bP)
							local bQ = _ts(bP or "")
							if M4.Esp.ItemTokensRaw == bQ then
								return M4.Esp.ItemTokens
							end
							local bR = {}
							for bS in string.gmatch(bQ, "([^,]+)") do
								local bT = bE(bS):lower()
								if bT ~= "" then
									_tin(bR, bT)
								end
							end
							M4.Esp.ItemTokensRaw = bQ
							M4.Esp.ItemTokens = bR
							return bR
						end
						function bK.matchesItemTokens(bP, bQ)
							if #bQ == 0 then
								return _T
							end
							local bR = _ts(bP or ""):lower()
							for _, bS in _ip(bQ) do
								if bR:find(bS, 1, _T) then
									return _T
								end
							end
							return _F
						end
						function bK.getPlayerNames(bP)
							local bQ = {}
							if not a7 then
								return bQ
							end
							for _, bR in _ip(a7:GetPlayers()) do
								if bP or bR ~= bm then
									_tin(bQ, bR.Name)
								end
							end
							table.sort(bQ)
							return bQ
						end
						function bK.findPlayerByName(bP)
							if not a7 or type(bP) ~= "string" or bP == "" then
								return nil
							end
							local bQ = a7:FindFirstChild(bP)
							if bQ and bQ:IsA("Player") then
								return bQ
							end
							local bR = bP:lower()
							for _, bS in _ip(a7:GetPlayers()) do
								if bS.Name:lower() == bR or (bS.DisplayName and bS.DisplayName:lower() == bR) then
									return bS
								end
							end
							return nil
						end
						function bK.scanWorldLandmarks()
							local ws = bw()
							local bP = {}
							local bQ = {}
							local function bR(bS, cf)
								if type(bS) == "string" and bS ~= "" and _tf(cf) == "CFrame" then
									if not bP[bS] then
										bP[bS] = cf
										_tin(bQ, bS)
									end
								end
							end
							if ws then
								local bS = ws:FindFirstChild("SpawnLocations") or ws:FindFirstChild("Spawns")
								if bS then
									for _, bT in _ip(bS:GetChildren()) do
										local cf = bK.resolveTargetCFrame(bT)
										if cf then
											bR("Spawn: " .. bT.Name, cf + _vn(0, 4, 0))
										end
									end
								end
								for _, bT in _ip(ws:GetChildren()) do
									if bT:IsA("SpawnLocation") then
										bR("Spawn Island (" .. bT.Name .. ")", bT.CFrame + _vn(0, 4, 0))
									elseif bT:IsA("Folder") or bT:IsA("Model") then
										local bU = bT.Name:lower()
										if
											bU:find("portal", 1, _T)
											or bU:find("void", 1, _T)
											or bU:find("island", 1, _T)
											or bU:find("ancient", 1, _T)
											or bU:find("santa", 1, _T)
											or bU:find("christmas", 1, _T)
											or bU:find("iceberg", 1, _T)
											or bU:find("volcano", 1, _T)
											or bU:find("crystal", 1, _T)
											or bU:find("trader", 1, _T)
										then
											local cf = bK.resolveTargetCFrame(bT)
											if cf then
												bR(bT.Name, cf + _vn(0, 5, 0))
											end
										end
									end
								end
							end
							if not bP["Spawn Island"] then
								local bS = nil
								for _, cf in _pr(bP) do
									bS = cf
									break
								end
								bR("Spawn Island", bS or _cf(0, 60, 0))
							end
							table.sort(bQ)
							M4.Move.Landmarks = bP
							M4.Move.LandmarkNames = bQ
							return bP, bQ
						end
					end
					local bL = {}
					do
						local function bM()
							if M4.Esp.DrawingChecked then
								return M4.Esp.DrawingAPI
							end
							M4.Esp.DrawingChecked = _T
							local bN = bn("Drawing")
							if type(bN) == "table" and type(bN.new) == "function" then
								M4.Esp.DrawingAPI = bN
							elseif type(bN) == "function" then
								M4.Esp.DrawingAPI = { new = bN }
							else
								M4.Esp.DrawingAPI = nil
							end
							return M4.Esp.DrawingAPI
						end
						local function bN(bO, bP)
							local bQ = bM()
							if not bQ then
								return nil
							end
							local ok, bR = _pc(function()
								local d = bQ.new(bO)
								if bP then
									for k, v in _pr(bP) do
										d[k] = v
									end
								end
								return d
							end)
							if ok and bR then
								return bR
							end
							return nil
						end
						local function bO(bP)
							if not bP then
								return
							end
							_pc(function()
								bP.Visible = _F
							end)
							_pc(function()
								if type(bP.Remove) == "function" then
									bP:Remove()
								elseif type(bP.Destroy) == "function" then
									bP:Destroy()
								end
							end)
						end
						local function bP(bQ)
							if type(bQ) ~= "table" then
								return
							end
							for _, bR in _pr(bQ) do
								bO(bR)
							end
						end
						local function bQ(bR)
							if type(bR) ~= "table" then
								return
							end
							for _, bS in _pr(bR) do
								if bS then
									_pc(function()
										bS.Visible = _F
									end)
								end
							end
						end
						function bL.calculateBox(bR, bS)
							local bT = bS or bz()
							if not bT or _tf(bR) ~= "Instance" then
								return nil
							end
							local cf, bU
							if bR:IsA("Model") then
								local ok, c, s = _pc(bR.GetBoundingBox, bR)
								if ok and _tf(c) == "CFrame" and _tf(s) == "Vector3" then
									cf, bU = c, s
								else
									local bV = bK.resolveAdorneePart(bR)
									if bV then
										cf, bU = bV.CFrame, _vn(4, 6, 4)
									end
								end
							elseif bR:IsA("BasePart") then
								cf, bU = bR.CFrame, bR.Size
							else
								local bV = bK.resolveAdorneePart(bR)
								if bV then
									cf, bU = bV.CFrame, bV.Size
								end
							end
							if not cf or not bU then
								return nil
							end
							local bV = bU * 0.5
							local bW, bX = math.huge, math.huge
							local bY, bZ = -math.huge, -math.huge
							local b0 = _F
							for sx = -1, 1, 2 do
								for sy = -1, 1, 2 do
									for sz = -1, 1, 2 do
										local b1 = cf * _vn(bV.X * sx, bV.Y * sy, bV.Z * sz)
										local b2, b3 = bT:WorldToViewportPoint(b1)
										if b2.Z > 0 then
											if b3 then
												b0 = _T
											end
											if b2.X < bW then
												bW = b2.X
											end
											if b2.Y < bX then
												bX = b2.Y
											end
											if b2.X > bY then
												bY = b2.X
											end
											if b2.Y > bZ then
												bZ = b2.Y
											end
										end
									end
								end
							end
							if not b0 or bW == math.huge or bY <= bW or bZ <= bX then
								return nil
							end
							return {
								x = bW,
								y = bX,
								w = _mc(bY - bW, 4, 2400),
								h = _mc(bZ - bX, 4, 2400),
								cx = (bW + bY) * 0.5,
								cy = (bX + bZ) * 0.5,
								distance = (bT.CFrame.Position - cf.Position).Magnitude,
								worldPos = cf.Position,
							}
						end
						local function bR(bS)
							local bT = M4.Esp.Drawings[bS]
							if bT then
								return bT
							end
							if not bM() then
								return nil
							end
							local bU = {
								rectOutline = bN(
									"Square",
									{ Visible = _F, Filled = _F, Thickness = 3, Color = _cn(0, 0, 0), Transparency = 0.75 }
								),
								rectMain = bN(
									"Square",
									{ Visible = _F, Filled = _F, Thickness = 1.5, Color = _cr(80, 220, 255), Transparency = 1 }
								),
								tracer = bN(
									"Line",
									{ Visible = _F, Thickness = 1.4, Color = _cr(80, 220, 255), Transparency = 0.85 }
								),
								hpBg = bN(
									"Line",
									{ Visible = _F, Thickness = 4, Color = _cn(0, 0, 0), Transparency = 0.8 }
								),
								hpFill = bN(
									"Line",
									{ Visible = _F, Thickness = 2, Color = _cr(80, 255, 110), Transparency = 1 }
								),
								label = bN(
									"Text",
									{ Visible = _F, Center = _T, Outline = _T, Size = 14, Color = _cn(1, 1, 1), Transparency = 1 }
								),
							}
							M4.Esp.Drawings[bS] = bU
							return bU
						end
						local function bS(bT)
							if M4.Esp.Drawings[bT] then
								bP(M4.Esp.Drawings[bT])
								M4.Esp.Drawings[bT] = nil
							end
							local bb = M4.Esp.Billboards[bT]
							if bb then
								M4.Esp.Billboards[bT] = nil
								_pc(function()
									if bb.Destroy then
										bb:Destroy()
									end
								end)
							end
							local hl = M4.Esp.Highlights[bT]
							if hl then
								M4.Esp.Highlights[bT] = nil
								_pc(function()
									if hl.Destroy then
										hl:Destroy()
									end
								end)
							end
						end
						function bL.clearAll()
							local bT = {}
							for k in _pr(M4.Esp.Drawings) do
								bT[k] = _T
							end
							for k in _pr(M4.Esp.Billboards) do
								bT[k] = _T
							end
							for k in _pr(M4.Esp.Highlights) do
								bT[k] = _T
							end
							for k in _pr(bT) do
								bS(k)
							end
							M4.Esp.CachedWorldTargets = {}
							M4.Esp.CustomTargets = {}
						end
						function bL.getESPOptionDistance(bT)
							local bU = aT.ESPOptionDistances
							if type(bU) == "table" then
								local bV = _tn(bU[bT])
								if bV then
									return bV
								end
								local bW = _tn(bU.AllOptions)
								if bW then
									return bW
								end
							end
							return _tn(br("ESPOptionDistanceAll", 500)) or 500
						end
						local function bT()
							local bU = _ts(br("ESPWhitelist", ""))
							if M4.Esp.WhitelistRaw == bU then
								return M4.Esp.WhitelistSet
							end
							local bV = {}
							for bW in string.gmatch(bU, "[^,]+") do
								local bX = bE(bW):lower()
								if bX ~= "" then
									bV[bX] = _T
								end
							end
							M4.Esp.WhitelistRaw = bU
							M4.Esp.WhitelistSet = bV
							return bV
						end
						local function bU(bV)
							if not bV or _tf(bV) ~= "Instance" then
								return
							end
							for _, bW in _ip({ "ESPHitboxVisual", "GodESPHitboxVisual", "PlayersHealthESP" }) do
								local bX = bV:FindFirstChild(bW, _T)
								if bX then
									_pc(bX.Destroy, bX)
								end
							end
						end
						local function bV(bW, bX, bY, bZ, b0)
							if _tf(bX) ~= "Instance" or not bX.Parent then
								return
							end
							local hl = M4.Esp.Highlights[bW]
							if not hl or not hl.Parent then
								if hl then
									_pc(hl.Destroy, hl)
								end
								local ok, b1 = _pc(function()
									local b2 = _iw("Highlight")
									b2.Name = "_KH_M04_HL"
									b2.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
									b2.Adornee = bX
									b2.Parent = bX
									return b2
								end)
								if not ok or not b1 then
									return
								end
								hl = b1
								M4.Esp.Highlights[bW] = hl
							end
							hl.Adornee = bX
							hl.FillColor = bY
							hl.OutlineColor = bY
							hl.FillTransparency = bZ or 0.55
							hl.OutlineTransparency = b0 or 0
							hl.Enabled = _T
						end
						local function bW(bX, bY, bZ, b0, b1, b2)
							if _tf(bY) ~= "Instance" or not bY.Parent then
								return
							end
							local bb = M4.Esp.Billboards[bX]
							if not bb or not bb.Parent then
								if bb then
									_pc(bb.Destroy, bb)
								end
								local ok, b3 = _pc(function()
									local b4 = _iw("BillboardGui")
									b4.Name = "_KH_M04_BB"
									b4.Adornee = bY
									b4.Size = _uo(220, 44)
									b4.StudsOffsetWorldSpace = _vn(0, 2.8, 0)
									b4.AlwaysOnTop = _T
									b4.MaxDistance = 1500
									b4.Parent = bY
									local b5 = _iw("TextLabel")
									b5.Name = "Info"
									b5.Size = _un(1, 0, 0, 24)
									b5.BackgroundTransparency = 1
									b5.Font = Enum.Font.GothamBold
									b5.TextSize = 13
									b5.TextStrokeTransparency = 0.25
									b5.Parent = b4
									local b6 = _iw("Frame")
									b6.Name = "BarBg"
									b6.AnchorPoint = _v2(0.5, 0)
									b6.Position = _un(0.5, 0, 0, 26)
									b6.Size = _uo(64, 5)
									b6.BackgroundColor3 = _cn(0.08, 0.08, 0.08)
									b6.BorderSizePixel = 0
									b6.Visible = _F
									b6.Parent = b4
									local b7 = _iw("Frame")
									b7.Name = "Fill"
									b7.Size = _us(1, 1)
									b7.BackgroundColor3 = _cr(80, 255, 110)
									b7.BorderSizePixel = 0
									b7.Parent = b6
									return b4
								end)
								if not ok or not b3 then
									return
								end
								bb = b3
								M4.Esp.Billboards[bX] = bb
							end
							bb.Adornee = bY
							bb.Enabled = _T
							local b3 = bb:FindFirstChild("Info")
							if b3 and b3:IsA("TextLabel") then
								b3.Text = bZ
								b3.TextColor3 = b0
							end
							local b4 = bb:FindFirstChild("BarBg")
							if b4 and b4:IsA("Frame") then
								if b2 and type(b1) == "number" then
									b4.Visible = _T
									local b5 = b4:FindFirstChild("Fill")
									if b5 and b5:IsA("Frame") then
										local b6 = _mc(b1, 0, 1)
										b5.Size = _us(b6, 1)
										b5.BackgroundColor3 = _cr(_mf(255 * (1 - b6)), _mf(255 * b6), 75)
									end
								else
									b4.Visible = _F
								end
							end
						end
						local function bX(bY, bZ, b0, b1, b2, b3, b4)
							local b5 = bR(bY)
							if not b5 then
								return _F
							end
							local b6 = bL.calculateBox(bZ, b0)
							if not b6 then
								bQ(b5)
								return _T
							end
							local b7 = br("ESPBoxesEnabled", _T)
							local b8 = br("ESPTracersEnabled", _F)
							if b5.rectOutline and b5.rectMain then
								b5.rectOutline.Visible = b7
								b5.rectMain.Visible = b7
								if b7 then
									b5.rectOutline.Position = _v2(b6.x, b6.y)
									b5.rectOutline.Size = _v2(b6.w, b6.h)
									b5.rectMain.Position = _v2(b6.x, b6.y)
									b5.rectMain.Size = _v2(b6.w, b6.h)
									b5.rectMain.Color = b2
								end
							end
							if b5.tracer then
								b5.tracer.Visible = b8
								if b8 then
									local vp = b0.ViewportSize
									b5.tracer.From = _v2(vp.X * 0.5, vp.Y)
									b5.tracer.To = _v2(b6.cx, b6.y + b6.h)
									b5.tracer.Color = b2
								end
							end
							if b5.hpBg and b5.hpFill then
								local b9 = b4 and type(b3) == "number"
								b5.hpBg.Visible = b9
								b5.hpFill.Visible = b9
								if b9 then
									local b_ = _mc(b3, 0, 1)
									local ca = b6.x - 6
									local cb = b6.y
									local cc = b6.y + b6.h
									local ce = cc - (b6.h * b_)
									b5.hpBg.From = _v2(ca, cb)
									b5.hpBg.To = _v2(ca, cc)
									b5.hpFill.From = _v2(ca, cc)
									b5.hpFill.To = _v2(ca, ce)
									b5.hpFill.Color = _cr(_mf(255 * (1 - b_)), _mf(255 * b_), 75)
								end
							end
							if b5.label then
								b5.label.Visible = b1 ~= ""
								if b1 ~= "" then
									b5.label.Position = _v2(b6.cx, b6.y - 16)
									b5.label.Text = b1
									b5.label.Color = b2
								end
							end
							return _T
						end
						function bL.addCustomTarget(bY, bZ)
							if _tf(bY) ~= "Instance" then
								return nil
							end
							bZ = type(bZ) == "table" and bZ or {}
							local b0 = bY.Name
							if type(bY.GetDebugId) == "function" then
								local b1, b2 = _pc(bY.GetDebugId, bY)
								if b1 and b2 ~= nil then
									b0 = _ts(b2)
								end
							end
							for b1, b2 in _pr(M4.Esp.CustomTargets) do
								if b2.inst == bY then
									b2.name = bZ.text or b2.name
									b2.color = bZ.color or b2.color
									b2.category = bZ.category or b2.category
									return b1
								end
							end
							local b1 = "CUSTOM_" .. b0 .. "_" .. _ts(_mf(os.clock() * 1000))
							M4.Esp.CustomTargets[b1] = {
								key = b1,
								inst = bY,
								name = bZ.text or bY.Name,
								color = bZ.color or _cr(255, 220, 80),
								category = bZ.category or "Custom",
							}
							return b1
						end
						function bL.removeCustomTarget(bY)
							if type(bY) == "string" then
								M4.Esp.CustomTargets[bY] = nil
								bS(bY)
								return
							end
							for k, bZ in _pr(M4.Esp.CustomTargets) do
								if bZ.inst == bY then
									M4.Esp.CustomTargets[k] = nil
									bS(k)
								end
							end
						end
						function bL.listActiveNames()
							local bY = {}
							for _, bZ in _ip(M4.Esp.CachedWorldTargets) do
								if bZ and not bZ.gone then
									_tin(bY, bZ.name)
								end
							end
							table.sort(bY)
							return bY
						end
						function bL.refreshWorldTargets()
							local ws = bw()
							if not ws then
								M4.Esp.CachedWorldTargets = {}
								return
							end
							local bY = br("OreESPEnabled", _F)
							local bZ = br("GodBossESPEnabled", _F)
							local b0 = br("TribeTotemESPEnabled", _F)
							local b1 = br("CritterESPEnabled", _F)
							local b2 = br("WanderingTraderESPEnabled", _F)
							local b3 = br("HolidayESPEnabled", _F)
							local b4 = br("ItemESPEnabled", _F)
							if not (bY or bZ or b0 or b1 or b2 or b3 or b4 or next(M4.Esp.CustomTargets) ~= nil) then
								M4.Esp.CachedWorldTargets = {}
								return
							end
							local b5 = {}
							local b6 = {}
							local b7 = bK.parseItemFilterTokens(br("ItemESPQuery", ""))
							local b8 = br("OreESPColor", _cr(255, 215, 60))
							local b9 = br("GodBossESPColor", _cr(255, 75, 75))
							local b_ = br("TotemESPColor", _cr(160, 120, 255))
							local ca = br("CritterESPColor", _cr(255, 165, 90))
							local cb = br("TraderESPColor", _cr(90, 220, 255))
							local cc = br("HolidayESPColor", _cr(255, 110, 175))
							local ce = br("ItemESPColor", _cr(110, 255, 140))
							local function ci(cj, ck, cl, cm, cn)
								if b6[ck] then
									return
								end
								local co = bK.resolveAdorneePart(ck)
								if not co then
									return
								end
								b6[ck] = _T
								local cq = ck.Name
								if type(ck.GetDebugId) == "function" then
									local ct, cu = _pc(ck.GetDebugId, ck)
									if ct and cu ~= nil then
										cq = _ts(cu)
									end
								end
								_tin(
									b5,
									{
										key = cj .. "_" .. cq,
										inst = ck,
										adornee = co,
										name = bK.normalizeDisplayName(cl or ck.Name),
										color = cm,
										category = cn,
										gone = _F,
									}
								)
							end
							local function cj(ck)
								if not ck or _tf(ck) ~= "Instance" then
									return
								end
								for _, cl in _ip(ck:GetChildren()) do
									if not b6[cl] then
										if bY and (bK.isOreMatch(cl) or bK.isMeteorCore(cl)) then
											ci("ORE", cl, cl.Name, b8, "Ore")
										elseif bZ and bK.isGodBossMatch(cl) then
											ci("BOSS", cl, cl.Name, b9, "Boss")
										elseif b0 and bK.isTribeTotem(cl) then
											ci("TOTEM", cl, cl.Name, b_, "Totem")
										elseif b2 and bK.isWanderingTrader(cl) then
											ci("TRADER", cl, cl.Name, cb, "Trader")
										elseif b3 and bK.isHolidayTarget(cl) then
											ci("HOLIDAY", cl, cl.Name, cc, "Holiday")
										elseif
											b4
											and (
												cl:FindFirstChild("Pickup")
												or ck.Name == "Items"
												or ck.Name == "DroppedItems"
											)
										then
											if bK.matchesItemTokens(cl.Name, b7) then
												ci("ITEM", cl, cl.Name, ce, "Item")
											end
										end
										local cm = cl:FindFirstChild("Breakaway")
										if bY and cm then
											for _, cn in _ip(cm:GetChildren()) do
												if cn:IsA("Model") and (bK.isOreMatch(cn) or bK.isMeteorCore(cn)) then
													ci("ORE", cn, cn.Name, b8, "Ore")
												end
											end
										end
									end
								end
							end
							cj(ws)
							for _, ck in _ip({
								"Resources",
								"OreNodes",
								"Nodes",
								"Deployables",
								"Buildings",
								"Events",
								"Holiday",
								"Christmas",
							}) do
								local cl = ws:FindFirstChild(ck)
								if cl then
									cj(cl)
								end
							end
							if b4 then
								for _, ck in _ip({ "Items", "DroppedItems" }) do
									local cl = ws:FindFirstChild(ck)
									if cl then
										cj(cl)
									end
								end
							end
							if b1 then
								local ck = ws:FindFirstChild("Critters")
								if ck then
									local cl = bK.getSelectedSet("SelectedCritters")
									for _, cr in _ip(ck:GetChildren()) do
										if not cl or cl["all"] or cl["alloptions"] or cl[cr.Name:lower()] then
											ci("CRITTER", cr, cr.Name, ca, "Critter")
										end
									end
								end
							end
							for ck, cl in _pr(M4.Esp.CustomTargets) do
								if cl.inst and cl.inst.Parent then
									local cm = bK.resolveAdorneePart(cl.inst)
									if cm then
										_tin(
											b5,
											{
												key = ck,
												inst = cl.inst,
												adornee = cm,
												name = cl.name,
												color = cl.color,
												category = cl.category,
												gone = _F,
											}
										)
									end
								else
									M4.Esp.CustomTargets[ck] = nil
								end
							end
							M4.Esp.CachedWorldTargets = b5
						end
						local function bY(bZ)
							if not a7 or not bZ then
								return nil
							end
							local b0 = nil
							local b1 = math.huge
							for _, b2 in _ip(a7:GetPlayers()) do
								if b2 ~= bm then
									local b3 = bC(b2)
									local b4 = bB(b2)
									if b3 and b4 and b4.Health > 0 then
										local d = (b3.Position - bZ.Position).Magnitude
										if d < b1 then
											b1 = d
											b0 = b2
										end
									end
								end
							end
							return b0
						end
						function bL.renderStep()
							local bZ = bz()
							local b0 = bC()
							local b1 = {}
							local b2 = br("PlayerESPEnabled", _F) or br("ESPChamsEnabled", _F)
							if b2 and a7 then
								local b3 = br("ShowLocalESP", _F)
								local b4 = br("ESP_ShowNames", _T)
								local b5 = br("ESP_ShowPlayersHealth", _T)
								local b6 = br("ESP_ShowDistance", _T)
								local b7 = br("ESP_ShowGodPlayer", _T)
								local b8 = br("ESP_ShowGodArmor", _T)
								local b9 = br("ESPChamsEnabled", _F) or br("PlayerESPEnabled", _F)
								local b_ = br("ESPNearestOnly", _F)
								local ca = br("ESPTargetOnly", _F)
								local cb = bE(_ts(br("ESPTargetPlayer", ""))):lower()
								local cc = bT()
								local ce = br("PlayerESPColor", _cr(80, 220, 255))
								local ci = br("GodPlayerESPColor", _cr(255, 200, 60))
								local cj = b_ and bY(b0) or nil
								local ck = bL.getESPOptionDistance("Show Names")
								local cl = bL.getESPOptionDistance("Show Distance")
								local cm = bL.getESPOptionDistance("GodPlayer Esp")
								local cn = bL.getESPOptionDistance("GodArmor Pieces")
								for _, co in _ip(a7:GetPlayers()) do
									local cq = "PLR_" .. _ts(co.UserId)
									local ct = _F
									if co == bm and not b3 then
										ct = _T
									elseif cc[co.Name:lower()] then
										ct = _T
									elseif b_ and cj and co ~= cj then
										ct = _T
									elseif ca and cb ~= "" and co.Name:lower() ~= cb then
										ct = _T
									end
									local cu = not ct and bA(co) or nil
									local cv = cu and cu:FindFirstChildOfClass("Humanoid") or nil
									local cw = cu and bC(cu) or nil
									local cz = cu and (cu:FindFirstChild("Head") or cw) or nil
									if not ct and cu and cv and cw and cz and cv.Health > 0 then
										b1[cq] = _T
										bU(cu)
										local cA = b0 and (cw.Position - b0.Position).Magnitude or 0
										local cB, cC = bK.isGodPlayer(cu)
										local cD = cB and b7 and cA <= cm
										local cE = cD and ci or ce
										local cF = {}
										if b4 and cA <= ck then
											local cG = (co.DisplayName ~= "" and co.DisplayName) or co.Name
											_tin(cF, cD and (cG .. " [GOD]") or cG)
										elseif cD then
											_tin(cF, "God")
										end
										if b5 then
											_tin(cF, _sf("[%d/%d]", _mf(cv.Health), _mf(_mx(1, cv.MaxHealth))))
										end
										if b6 and b0 and cA <= cl then
											_tin(cF, _sf("%dm", _mf(cA)))
										end
										if cD and b8 and cC > 0 and cA <= cn then
											_tin(cF, _sf("(%d/3 God)", cC))
										end
										local cG = _tcc(cF, " ")
										local cH = cv.MaxHealth > 0 and (cv.Health / cv.MaxHealth) or 1
										if b9 then
											bV(cq, cu, cE, 0.55, 0)
										else
											local hl = M4.Esp.Highlights[cq]
											if hl then
												_pc(hl.Destroy, hl)
												M4.Esp.Highlights[cq] = nil
											end
										end
										local cI = _F
										if bZ and (br("ESPBoxesEnabled", _T) or br("ESPTracersEnabled", _F)) then
											cI = bX(cq, cu, bZ, cG, cE, cH, b5)
										end
										if not cI then
											if M4.Esp.Drawings[cq] then
												bQ(M4.Esp.Drawings[cq])
											end
											if cG ~= "" or b5 then
												bW(cq, cz, cG, cE, cH, b5)
											end
										end
									end
								end
							end
							for _, b3 in _ip(M4.Esp.CachedWorldTargets) do
								if b3.inst and b3.inst.Parent and b3.adornee and b3.adornee.Parent then
									local b4 = b0 and (b3.adornee.Position - b0.Position).Magnitude or 0
									if b4 <= bL.getESPOptionDistance("AllOptions") then
										b1[b3.key] = _T
										local b5 = b0 and _sf("%s [%dm]", b3.name, _mf(b4)) or b3.name
										bV(b3.key, b3.inst, b3.color, 0.65, 0)
										local b6 = _F
										if bZ and br("ESPBoxesEnabled", _T) and bM() then
											b6 = bX(b3.key, b3.inst, bZ, b5, b3.color, nil, _F)
										end
										if not b6 then
											bW(b3.key, b3.adornee, b5, b3.color, nil, _F)
										end
									end
								end
							end
							for k in _pr(M4.Esp.Drawings) do
								if not b1[k] then
									bP(M4.Esp.Drawings[k])
									M4.Esp.Drawings[k] = nil
								end
							end
							for k, bb in _pr(M4.Esp.Billboards) do
								if not b1[k] then
									M4.Esp.Billboards[k] = nil
									_pc(function()
										if bb and bb.Destroy then
											bb:Destroy()
										end
									end)
								end
							end
							for k, hl in _pr(M4.Esp.Highlights) do
								if not b1[k] then
									M4.Esp.Highlights[k] = nil
									_pc(function()
										if hl and hl.Destroy then
											hl:Destroy()
										end
									end)
								end
							end
						end
					end
					local bM = {}
					do
						local function bN()
							if M4.World.LightingSaved or not ba then
								return
							end
							M4.World.LightingSaved = {
								Ambient = ba.Ambient,
								OutdoorAmbient = ba.OutdoorAmbient,
								Brightness = ba.Brightness,
								ClockTime = ba.ClockTime,
								FogStart = ba.FogStart,
								FogEnd = ba.FogEnd,
								GlobalShadows = ba.GlobalShadows,
								ColorShift_Bottom = ba.ColorShift_Bottom,
								ColorShift_Top = ba.ColorShift_Top,
							}
							for _, bO in _ip(ba:GetChildren()) do
								if bO:IsA("Atmosphere") then
									M4.World.EffectsSaved[bO] =
										{ kind = "Atmosphere", Density = bO.Density, Haze = bO.Haze, Glare = bO.Glare }
								elseif
									bO:IsA("PostEffect")
									or bO:IsA("BloomEffect")
									or bO:IsA("BlurEffect")
									or bO:IsA("ColorCorrectionEffect")
									or bO:IsA("SunRaysEffect")
									or bO:IsA("DepthOfFieldEffect")
								then
									M4.World.EffectsSaved[bO] = { kind = "PostEffect", Enabled = bO.Enabled }
								end
							end
						end
						function bM.restoreLighting(bO)
							local bP = M4.World.LightingSaved
							if not bP or not ba then
								return
							end
							local bQ = bO or "all"
							if bQ == "all" or bQ == "fb" then
								ba.Brightness = bP.Brightness
								ba.ColorShift_Bottom = bP.ColorShift_Bottom
								ba.ColorShift_Top = bP.ColorShift_Top
							end
							if bQ == "all" or bQ == "amb" or bQ == "fb" then
								ba.Ambient = bP.Ambient
								ba.OutdoorAmbient = bP.OutdoorAmbient
							end
							if bQ == "all" or bQ == "fog" then
								ba.FogStart = bP.FogStart
								ba.FogEnd = bP.FogEnd
							end
							if bQ == "all" or bQ == "time" then
								ba.ClockTime = bP.ClockTime
							end
							if bQ == "all" or bQ == "shadows" then
								ba.GlobalShadows = bP.GlobalShadows
							end
							if bQ == "all" or bQ == "atmos" then
								for bR, bS in _pr(M4.World.EffectsSaved) do
									if _tf(bR) == "Instance" and bR.Parent then
										if bS.kind == "Atmosphere" then
											bR.Density = bS.Density
											bR.Haze = bS.Haze
											bR.Glare = bS.Glare
										elseif bS.kind == "PostEffect" then
											bR.Enabled = bS.Enabled
										end
									end
								end
							end
							if bQ == "all" then
								M4.World.LightingSaved = nil
								table.clear(M4.World.EffectsSaved)
							end
						end
						function bM.applyLightingStep()
							if not ba then
								return
							end
							local fb = br("Fullbright", _F)
							local bO = br("NoFog", _F)
							local bP = br("NoAtmosphere", _F)
							local bQ = br("ForceTime", _F)
							local bR = br("CustomAmbient", _F)
							local bS = br("YBNoShadows", _F)
							if not (fb or bO or bP or bQ or bR or bS) then
								if M4.World.LightingSaved then
									bM.restoreLighting("all")
								end
								return
							end
							bN()
							if fb then
								ba.Brightness = 2.5
								ba.Ambient = _cr(200, 200, 200)
								ba.OutdoorAmbient = _cr(200, 200, 200)
								ba.ClockTime = 14
							end
							if bR then
								local bT = br("AmbientColor", _cr(170, 170, 185))
								if _tf(bT) == "Color3" then
									ba.Ambient = bT
									ba.OutdoorAmbient = bT
								end
							end
							if bQ and not fb then
								ba.ClockTime = _tn(br("TimeOfDay", 12)) or 12
							end
							if bO then
								ba.FogStart = 9e9
								ba.FogEnd = 9e9
							end
							if bS then
								ba.GlobalShadows = _F
							end
							if bP then
								for _, bT in _ip(ba:GetChildren()) do
									if bT:IsA("Atmosphere") then
										if not M4.World.EffectsSaved[bT] then
											M4.World.EffectsSaved[bT] = {
												kind = "Atmosphere",
												Density = bT.Density,
												Haze = bT.Haze,
												Glare = bT.Glare,
											}
										end
										bT.Density = 0
										bT.Haze = 0
										bT.Glare = 0
									elseif bT:IsA("PostEffect") then
										if not M4.World.EffectsSaved[bT] then
											M4.World.EffectsSaved[bT] = { kind = "PostEffect", Enabled = bT.Enabled }
										end
										bT.Enabled = _F
									end
								end
							end
						end
						function bM.applyClearWater(bO)
							local bP = by()
							if not bP then
								return
							end
							if bO then
								if not M4.World.TerrainSaved then
									M4.World.TerrainSaved = {
										WaterWaveSize = bP.WaterWaveSize,
										WaterWaveSpeed = bP.WaterWaveSpeed,
										WaterReflectance = bP.WaterReflectance,
										WaterTransparency = bP.WaterTransparency,
									}
								end
								bP.WaterWaveSize = 0
								bP.WaterWaveSpeed = 0
								bP.WaterReflectance = 0
								bP.WaterTransparency = 1
							elseif M4.World.TerrainSaved then
								bP.WaterWaveSize = M4.World.TerrainSaved.WaterWaveSize
								bP.WaterWaveSpeed = M4.World.TerrainSaved.WaterWaveSpeed
								bP.WaterReflectance = M4.World.TerrainSaved.WaterReflectance
								bP.WaterTransparency = M4.World.TerrainSaved.WaterTransparency
								M4.World.TerrainSaved = nil
							end
						end
						local function bO()
							if M4.World.WaterPad then
								_pc(function()
									M4.World.WaterPad:Destroy()
								end)
								M4.World.WaterPad = nil
							end
						end
						function bM.applyWaterWalkStep()
							if not br("WaterWalkEnabled", _F) then
								if M4.World.WaterPad then
									bO()
								end
								return
							end
							local ws = bw()
							local bP = by()
							local bQ = bC()
							if not ws or not bP or not bQ then
								bO()
								return
							end
							local bR = bQ.Position
							local bS = _F
							local bT = bR.Y - 3.1
							local bU = _vn(bR.X - 2, bR.Y - 10, bR.Z - 2)
							local bV = _vn(bR.X + 2, bR.Y + 2, bR.Z + 2)
							local bW, bX = _pc(function()
								local bY = Region3.new(bU, bV):ExpandToGrid(4)
								return bP:ReadVoxels(bY, 4)
							end)
							if bW and type(bX) == "table" and bX.Size then
								local sx, sy, sz = bX.Size.X, bX.Size.Y, bX.Size.Z
								for ix = 1, sx do
									for iy = sy, 1, -1 do
										for iz = 1, sz do
											if bX[ix][iy][iz] == Enum.Material.Water then
												bS = _T
												local bY = (_mf((bR.Y - 10) / 4) * 4) + (iy * 4)
												if bY > bT then
													bT = bY
												end
												break
											end
										end
									end
								end
							end
							if not bS then
								local bY = _RP.new()
								bY.FilterType = Enum.RaycastFilterType.Include
								bY.FilterDescendantsInstances = { bP }
								local bZ = ws:Raycast(bR, _vn(0, -14, 0), bY)
								if bZ and bZ.Material == Enum.Material.Water then
									bS = _T
									bT = bZ.Position.Y
								end
							end
							if bS then
								local bY = M4.World.WaterPad
								if not bY or not bY.Parent then
									bY = _iw("Part")
									bY.Name = "_KH_WaterWalkPad"
									bY.Anchored = _T
									bY.CanCollide = _T
									bY.Transparency = 1
									bY.Size = _vn(10, 1, 10)
									bY.Parent = ws
									M4.World.WaterPad = bY
								end
								bY.Position = _vn(bR.X, bT - 0.5, bR.Z)
							elseif M4.World.WaterPad then
								M4.World.WaterPad.Position = _vn(0, -9000, 0)
							end
						end
						function bM.setSpectate(bP)
							local bQ = bz()
							if not bQ then
								return _F
							end
							if not bP or bP == "" then
								M4.World.SpectatingPlayer = nil
								local bR = bB()
								if bR then
									bQ.CameraType = Enum.CameraType.Custom
									bQ.CameraSubject = bR
								end
								return _T
							end
							local bR = _tf(bP) == "Instance" and bP or bK.findPlayerByName(_ts(bP))
							if not bR then
								bu("Spectate", "Player not found: " .. _ts(bP), 2.5, "Error")
								return _F
							end
							local bS = bB(bR)
							if not bS then
								bu("Spectate", bR.Name .. " has no active character", 2.5, "Error")
								return _F
							end
							M4.World.SpectatingPlayer = bR
							bQ.CameraType = Enum.CameraType.Custom
							bQ.CameraSubject = bS
							bu("Spectate", "Spectating " .. bR.Name, 2, "Success")
							return _T
						end
						function bM.applyCameraStep(dt)
							local bP = bz()
							if not bP then
								return
							end
							if br("CustomFOV", _F) then
								if M4.World.SavedFOV == nil then
									M4.World.SavedFOV = bP.FieldOfView
								end
								bP.FieldOfView = _mc(_tn(br("CameraFOV", 85)) or 85, 30, 120)
							elseif M4.World.SavedFOV ~= nil then
								bP.FieldOfView = M4.World.SavedFOV
								M4.World.SavedFOV = nil
							end
							if bm then
								if br("UnlockMaxZoom", _F) then
									if M4.World.SavedMaxZoom == nil then
										M4.World.SavedMaxZoom = bm.CameraMaxZoomDistance
									end
									bm.CameraMaxZoomDistance = 2000
								elseif M4.World.SavedMaxZoom ~= nil then
									bm.CameraMaxZoomDistance = M4.World.SavedMaxZoom
									M4.World.SavedMaxZoom = nil
								end
							end
							if br("SpectatePlayersEnabled", _F) and M4.World.SpectatingPlayer then
								local bQ = bB(M4.World.SpectatingPlayer)
								if bQ and bP.CameraSubject ~= bQ then
									bP.CameraType = Enum.CameraType.Custom
									bP.CameraSubject = bQ
								end
							elseif M4.World.SpectatingPlayer and not br("SpectatePlayersEnabled", _F) then
								bM.setSpectate(nil)
							end
							local bQ = br("FreeCam", _F)
							if bQ and not M4.World.FreeCamActive then
								M4.World.FreeCamActive = _T
								M4.World.FreeCamCamType = bP.CameraType
								M4.World.FreeCamCamSubject = bP.CameraSubject
								M4.World.FreeCamCFrame = bP.CFrame
								local bR = bB()
								if bR then
									M4.World.FreeCamPrevWalkSpeed = bR.WalkSpeed
									bR.WalkSpeed = 0
								end
								bP.CameraType = Enum.CameraType.Scriptable
							elseif not bQ and M4.World.FreeCamActive then
								M4.World.FreeCamActive = _F
								M4.World.FreeCamCFrame = nil
								local bR = bB()
								bP.CameraType = M4.World.FreeCamCamType or Enum.CameraType.Custom
								if bR then
									bP.CameraSubject = bR
									if not br("WalkSpeedEnabled", _F) then
										bR.WalkSpeed = M4.World.FreeCamPrevWalkSpeed or 16
									end
								elseif M4.World.FreeCamCamSubject then
									bP.CameraSubject = M4.World.FreeCamCamSubject
								end
								M4.World.FreeCamPrevWalkSpeed = nil
							elseif bQ and M4.World.FreeCamActive and a_ then
								local cf = M4.World.FreeCamCFrame or bP.CFrame
								local bR = _V3.zero
								if a_:IsKeyDown(Enum.KeyCode.W) then
									bR += cf.LookVector
								end
								if a_:IsKeyDown(Enum.KeyCode.S) then
									bR -= cf.LookVector
								end
								if a_:IsKeyDown(Enum.KeyCode.D) then
									bR += cf.RightVector
								end
								if a_:IsKeyDown(Enum.KeyCode.A) then
									bR -= cf.RightVector
								end
								if a_:IsKeyDown(Enum.KeyCode.Space) then
									bR += _vn(0, 1, 0)
								end
								if a_:IsKeyDown(Enum.KeyCode.LeftControl) then
									bR -= _vn(0, 1, 0)
								end
								local bS = _tn(br("FreeCamSpeed", 60)) or 60
								if bR.Magnitude > 0 then
									cf = cf + bR.Unit * bS * (dt or 0.016)
								end
								M4.World.FreeCamCFrame = cf
								bP.CFrame = cf
							end
						end
						function bM.applyHideMap(bP)
							local ws = bw()
							if not ws then
								return
							end
							M4.World.HideMapToken += 1
							local bQ = M4.World.HideMapToken
							local bR = aP.MapHideCache or {}
							aP.MapHideCache = bR
							if bP then
								_tks(function()
									for bS, bT in _ip(ws:GetDescendants()) do
										if M4.World.HideMapToken ~= bQ or S.Unloaded then
											return
										end
										if bT:IsA("BasePart") and bT.Name ~= "Terrain" then
											local bU = a7 and a7:GetPlayerFromCharacter(bT.Parent)
											if not bU then
												if bR[bT] == nil then
													bR[bT] = bT.LocalTransparencyModifier
												end
												bT.LocalTransparencyModifier = 1
											end
										end
										if bS % 3500 == 0 then
											_tkw()
										end
									end
								end)
							else
								for bS, bT in _pr(bR) do
									if _tf(bS) == "Instance" and bS.Parent and bS:IsA("BasePart") then
										bS.LocalTransparencyModifier = bT
									end
								end
								table.clear(bR)
							end
						end
						function bM.applyPotatoMode(bP)
							local ws = bw()
							if not ws then
								return
							end
							M4.World.PotatoToken += 1
							local bQ = M4.World.PotatoToken
							local bR = aP.PotatoCache or {}
							aP.PotatoCache = bR
							if bP then
								_pc(function()
									if type(settings) == "function" then
										settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
									end
								end)
								_tks(function()
									for bS, bT in _ip(ws:GetDescendants()) do
										if M4.World.PotatoToken ~= bQ or S.Unloaded then
											return
										end
										if bT:IsA("BasePart") then
											if bR[bT] == nil then
												bR[bT] =
													{ kind = "part", Material = bT.Material, CastShadow = bT.CastShadow }
											end
											bT.Material = Enum.Material.SmoothPlastic
											bT.CastShadow = _F
										elseif
											bT:IsA("ParticleEmitter")
											or bT:IsA("Trail")
											or bT:IsA("Smoke")
											or bT:IsA("Fire")
											or bT:IsA("Sparkles")
										then
											if bR[bT] == nil then
												bR[bT] = { kind = "fx", Enabled = bT.Enabled }
											end
											bT.Enabled = _F
										end
										if bS % 3500 == 0 then
											_tkw()
										end
									end
								end)
							else
								for bS, bT in _pr(bR) do
									if _tf(bS) == "Instance" and bS.Parent and type(bT) == "table" then
										if bT.kind == "part" and bS:IsA("BasePart") then
											bS.Material = bT.Material
											bS.CastShadow = bT.CastShadow
										elseif bT.kind == "fx" then
											bS.Enabled = bT.Enabled
										end
									elseif _tf(bS) == "Instance" and bS.Parent then
										if bS:IsA("BasePart") and _tf(bT) == "EnumItem" then
											bS.Material = bT
										elseif
											(bS:IsA("ParticleEmitter") or bS:IsA("Trail") or bS:IsA("Smoke"))
											and type(bT) == "boolean"
										then
											bS.Enabled = bT
										end
									end
								end
								table.clear(bR)
							end
						end
						function bM.applyHideOtherPlayers(bP)
							if not a7 then
								return
							end
							if bP then
								for _, bQ in _ip(a7:GetPlayers()) do
									if bQ ~= bm then
										local ch = bA(bQ)
										if ch then
											for _, bR in _ip(ch:GetDescendants()) do
												if bR:IsA("BasePart") then
													if M4.World.HidePlayersSaved[bR] == nil then
														M4.World.HidePlayersSaved[bR] = bR.LocalTransparencyModifier
													end
													bR.LocalTransparencyModifier = 1
												elseif bR:IsA("Decal") then
													if M4.World.HidePlayersSaved[bR] == nil then
														M4.World.HidePlayersSaved[bR] = bR.Transparency
													end
													bR.Transparency = 1
												end
											end
										end
									end
								end
							else
								for bQ, bR in _pr(M4.World.HidePlayersSaved) do
									if _tf(bQ) == "Instance" and bQ.Parent then
										if bQ:IsA("BasePart") then
											bQ.LocalTransparencyModifier = bR
										elseif bQ:IsA("Decal") then
											bQ.Transparency = bR
										end
									end
								end
								table.clear(M4.World.HidePlayersSaved)
							end
						end
						function bM.set3DRendering(bP)
							M4.World.RenderingDisabled = bP == _T
							if a9 and type(a9.Set3dRenderingEnabled) == "function" then
								_pc(a9.Set3dRenderingEnabled, a9, not M4.World.RenderingDisabled)
							end
						end
						function bM.applyFPSCap(bP, bQ)
							local bR = bn("setfpscap")
							if type(bR) ~= "function" then
								return _F
							end
							if bP then
								M4.World.FpsCapModified = _T
								_pc(bR, _mc(_tn(bQ) or 60, 15, 360))
							elseif M4.World.FpsCapModified then
								M4.World.FpsCapModified = _F
								_pc(bR, 60)
							end
							return _T
						end
						function bM.installFreeCamWheel()
							if not a_ or not a_.InputChanged then
								return
							end
							bJ(a_.InputChanged:Connect(function(bP)
								if not br("FreeCam", _F) then
									return
								end
								if bP and bP.UserInputType == Enum.UserInputType.MouseWheel then
									local bQ = _tn(br("FreeCamSpeed", 60)) or 60
									local bR = (bP.Position and bP.Position.Z or 0) * 8
									local bS = _mc(bQ + bR, 10, 250)
									bs("FreeCamSpeed", bS)
									if
										aQ
										and aQ.Options
										and aQ.Options.FreeCamSpeed
										and type(aQ.Options.FreeCamSpeed.SetValue) == "function"
									then
										_pc(aQ.Options.FreeCamSpeed.SetValue, aQ.Options.FreeCamSpeed, bS, _T)
									end
								end
							end))
						end
					end
					local bN = {}
					do
						local function bO()
							for bP, bQ in _pr(M4.Move.NoclipWorldSaved) do
								if _tf(bP) == "Instance" and bP.Parent and bP:IsA("BasePart") then
									bP.CanCollide = bQ
								end
							end
							table.clear(M4.Move.NoclipWorldSaved)
						end
						local function bP(bQ)
							if not bQ or not bQ:IsA("BasePart") then
								return _F
							end
							local bR = bQ.Name:lower()
							return bR == "collisionbox" or bR == "collision" or bR == "redpart"
						end
						function bN.applyStep(dt)
							local bQ = bA()
							local bR = bB(bQ)
							local bS = bC(bQ)
							if not bQ or not bR or not bS then
								return
							end
							if br("WalkSpeedEnabled", _F) then
								local bT = _mc(_tn(br("WalkSpeed", 22)) or 22, 1, 250)
								if bR.WalkSpeed ~= bT then
									bR.WalkSpeed = bT
								end
							elseif br("WalkAssistEnabled", _F) and bR.Health > 0 then
								if bR.WalkSpeed < 16 and bR.MoveDirection.Magnitude > 0 then
									bS.CFrame = bS.CFrame + bR.MoveDirection * (16 - bR.WalkSpeed) * (dt or 0.016)
								end
							end
							if br("MaxSlopeEnabled", _F) then
								if bR.MaxSlopeAngle ~= 89 then
									bR.MaxSlopeAngle = 89
								end
							end
							if br("HipHeightEnabled", _F) then
								local hh = _tn(br("HipHeight", 2)) or 2
								if bR.HipHeight ~= hh then
									bR.HipHeight = hh
								end
							end
							if br("JumpPowerEnabled", _F) then
								local jp = _tn(br("JumpPower", 50)) or 50
								if M4.Move.JumpPowerSaved == nil then
									M4.Move.JumpPowerSaved = bR.JumpPower
									M4.Move.JumpHeightSaved = bR.JumpHeight
								end
								bR.UseJumpPower = _T
								bR.JumpPower = jp
							elseif M4.Move.JumpPowerSaved ~= nil then
								bR.JumpPower = M4.Move.JumpPowerSaved
								if M4.Move.JumpHeightSaved ~= nil then
									bR.JumpHeight = M4.Move.JumpHeightSaved
								end
								M4.Move.JumpPowerSaved = nil
								M4.Move.JumpHeightSaved = nil
							end
							if br("FreezeCharacter", _F) then
								if not bS.Anchored then
									bS.Anchored = _T
								end
								M4.Move.FreezeApplied = _T
							elseif M4.Move.FreezeApplied then
								M4.Move.FreezeApplied = _F
								bS.Anchored = _F
							end
							if br("SpinCharacter", _F) then
								local bT = _tn(br("SpinSpeed", 20)) or 20
								bS.CFrame = bS.CFrame * _ca(0, _mr(bT) * ((dt or 0.016) * 60), 0)
							end
							if br("GoldNoclip", _F) then
								for _, bT in _ip(bQ:GetDescendants()) do
									if bT:IsA("BasePart") and bT.CanCollide then
										if aP.NoclipCache and aP.NoclipCache[bT] == nil then
											aP.NoclipCache[bT] = _T
										end
										bT.CanCollide = _F
									end
								end
								local ws = bw()
								if ws then
									for _, bT in _ip(ws:GetDescendants()) do
										if bP(bT) and bT.CanCollide then
											if M4.Move.NoclipWorldSaved[bT] == nil then
												M4.Move.NoclipWorldSaved[bT] = _T
											end
											bT.CanCollide = _F
										end
									end
								end
							elseif next(M4.Move.NoclipWorldSaved) ~= nil then
								bO()
							end
							if br("AntiVoidEnabled", _F) then
								local ws = bw()
								if ws then
									if M4.Move.SavedVoidHeight == nil then
										M4.Move.SavedVoidHeight = ws.FallenPartsDestroyHeight
									end
									ws.FallenPartsDestroyHeight = -5000
								end
								if bR.FloorMaterial ~= Enum.Material.Air and bS.Position.Y > -20 then
									M4.Move.LastSafeCFrame = bS.CFrame
								end
								local bT = _tn(br("VoidYThreshold", -80)) or -80
								if bS.Position.Y < bT then
									local bU = M4.Move.LastSafeCFrame
										or M4.Move.Landmarks["Spawn Island"]
										or _cf(0, 80, 0)
									_pc(function()
										bS.AssemblyLinearVelocity = _V3.zero
										bS.AssemblyAngularVelocity = _V3.zero
										bS.CFrame = bU + _vn(0, 4, 0)
									end)
								end
							elseif M4.Move.SavedVoidHeight ~= nil then
								local ws = bw()
								if ws then
									ws.FallenPartsDestroyHeight = M4.Move.SavedVoidHeight
								end
								M4.Move.SavedVoidHeight = nil
							end
						end
						function bN.installInfiniteJump()
							if not a_ or not a_.JumpRequest then
								return
							end
							bJ(a_.JumpRequest:Connect(function()
								if not br("InfiniteJump", _F) then
									return
								end
								local bQ = bB()
								if bQ then
									bQ:ChangeState(Enum.HumanoidStateType.Jumping)
								end
							end))
						end
						function bN.cancelGlide()
							M4.Move.GlideToken += 1
							M4.Move.GlideActive = _F
						end
						function bN.teleportTo(bQ)
							local bR = bC()
							if not bR then
								return _F, "no root"
							end
							local cf = nil
							if _tf(bQ) == "CFrame" then
								cf = bQ
							elseif _tf(bQ) == "Vector3" then
								cf = _cf(bQ)
							elseif _tf(bQ) == "Instance" then
								cf = bK.resolveTargetCFrame(bQ)
							end
							if not cf then
								return _F, "invalid destination"
							end
							bN.cancelGlide()
							_pc(function()
								bR.AssemblyLinearVelocity = _V3.zero
								bR.AssemblyAngularVelocity = _V3.zero
								bR.CFrame = cf
							end)
							return _T
						end
						function bN.glideTo(bQ, bR)
							local bS = bC()
							if not bS then
								return _F, "no root"
							end
							local bT = nil
							if _tf(bQ) == "CFrame" then
								bT = bQ
							elseif _tf(bQ) == "Vector3" then
								bT = _cf(bQ)
							elseif _tf(bQ) == "Instance" then
								bT = bK.resolveTargetCFrame(bQ)
							end
							if not bT then
								return _F, "invalid destination"
							end
							bN.cancelGlide()
							M4.Move.GlideToken += 1
							local bU = M4.Move.GlideToken
							M4.Move.GlideActive = _T
							local bV = _mx(10, _tn(bR) or _tn(br("TeleportGlideSpeed", 85)) or 85)
							_tks(function()
								while M4.Move.GlideToken == bU and not S.Unloaded do
									local bW = bC()
									local bX = bA()
									if not bW or not bX then
										break
									end
									for _, p in _ip(bX:GetDescendants()) do
										if p:IsA("BasePart") then
											p.CanCollide = _F
										end
									end
									local bY = bT.Position - bW.Position
									local bZ = bY.Magnitude
									if bZ <= 3.5 then
										bW.AssemblyLinearVelocity = _V3.zero
										bW.CFrame = bT
										break
									end
									local b0 = a9 and a9.Heartbeat:Wait() or _tkw(0.016)
									local b1 = _mn(bZ, bV * (_tn(b0) or 0.016))
									bW.AssemblyLinearVelocity = _V3.zero
									bW.CFrame = _cf(bW.Position + bY.Unit * b1) * (bT - bT.Position)
								end
								if M4.Move.GlideToken == bU then
									M4.Move.GlideActive = _F
								end
							end)
							return _T
						end
						function bN.teleportToPlayer(bQ, bR)
							local bS = _tf(bQ) == "Instance" and bQ or bK.findPlayerByName(_ts(bQ or ""))
							if not bS then
								bu("Teleport", "Target player not found", 2.5, "Error")
								return _F
							end
							local bT = bC(bS)
							if not bT then
								bu("Teleport", bS.Name .. " has no active character", 2.5, "Error")
								return _F
							end
							local bU = bT.CFrame * _cf(0, 3, 2)
							if bR then
								return bN.glideTo(bU)
							end
							return bN.teleportTo(bU)
						end
						local function bQ()
							return "KatalystHub/BoogaBooga/rejoin_spot.json"
						end
						function bN.saveSpot(bR)
							local bS = bC()
							if not bS then
								if not bR then
									bu("Saved Spot", "No character root found", 2.5, "Error")
								end
								return _F
							end
							M4.Move.SavedSpot = bS.CFrame
							local bT = bn("writefile")
							local bU = bn("makefolder")
							if type(bT) == "function" and bd then
								_pc(function()
									if type(bU) == "function" then
										_pc(bU, "KatalystHub")
										_pc(bU, "KatalystHub/BoogaBooga")
									end
									local bV = bd:JSONEncode({
										place = game.PlaceId,
										at = os.time(),
										cf = { bS.CFrame:GetComponents() },
									})
									bT(bQ(), bV)
								end)
							end
							if not bR then
								bu("Saved Spot", "Saved current position", 2, "Success")
							end
							return _T
						end
						function bN.loadPersistedSpot()
							if M4.Move.SavedSpot then
								return M4.Move.SavedSpot
							end
							local bR = bn("isfile")
							local bS = bn("readfile")
							if type(bR) == "function" and type(bS) == "function" and bd then
								local bT, bU = _pc(bR, bQ())
								if bT and bU then
									local bV, bW = _pc(bS, bQ())
									if bV and type(bW) == "string" and bW ~= "" then
										local bX, bY = _pc(bd.JSONDecode, bd, bW)
										if
											bX
											and type(bY) == "table"
											and type(bY.cf) == "table"
											and #bY.cf >= 12
											and bY.place == game.PlaceId
										then
											local cf = _cf(table.unpack(bY.cf, 1, 12))
											M4.Move.SavedSpot = cf
											return cf
										end
									end
								end
							end
							return nil
						end
						function bN.teleportToSavedSpot(bR)
							local cf = bN.loadPersistedSpot()
							if not cf then
								bu("Saved Spot", "No saved spot available for this place", 2.5, "Error")
								return _F
							end
							if bR then
								return bN.glideTo(cf)
							end
							return bN.teleportTo(cf)
						end
						function bN.teleportToSpawnIsland()
							bK.scanWorldLandmarks()
							for bR, cf in _pr(M4.Move.Landmarks) do
								if bR:lower():find("spawn", 1, _T) then
									return bN.teleportTo(cf)
								end
							end
							return bN.teleportTo(_cf(0, 75, 0))
						end
						function bN.teleportToVoidPortal()
							bK.scanWorldLandmarks()
							for bR, cf in _pr(M4.Move.Landmarks) do
								local bS = bR:lower()
								if bS:find("void", 1, _T) or bS:find("portal", 1, _T) then
									return bN.teleportTo(cf)
								end
							end
							local ws = bw()
							if ws then
								for _, bR in _ip(ws:GetDescendants()) do
									local bS = bR.Name:lower()
									if bS:find("voidportal", 1, _T) or bS:find("void portal", 1, _T) then
										local cf = bK.resolveTargetCFrame(bR)
										if cf then
											return bN.teleportTo(cf + _vn(0, 5, 0))
										end
									end
								end
							end
							bu(
								"Void Portal",
								"No Void Portal found in workspace — use Server Hop (Void Servers)",
								3,
								"Error"
							)
							return _F
						end
						function bN.teleportToLandmark(bR, bS)
							if not next(M4.Move.Landmarks) then
								bK.scanWorldLandmarks()
							end
							local cf = M4.Move.Landmarks[bR]
							if not cf then
								bu("Landmarks", "Landmark not found: " .. _ts(bR), 2.5, "Error")
								return _F
							end
							if bS then
								return bN.glideTo(cf)
							end
							return bN.teleportTo(cf)
						end
					end
					local bO = {}
					do
						function bO.isValidWebhookUrl(bP)
							if type(bP) ~= "string" then
								return _F
							end
							local bQ = bE(bP)
							if bQ == "" then
								return _F
							end
							if bQ:match("^https?://") == nil then
								return _F
							end
							if bQ:match("discord%.com/api/webhooks/%d+/[%w%-_]+") then
								return _T
							end
							return bQ:match("^https?://[%w%.%-]+") ~= nil
						end
						function bO.formatPingMentions()
							local bP = _ts(br("WebhookPingId", ""))
							if bP == "" then
								return nil
							end
							local bQ = {}
							for bR in string.gmatch(bP, "([^,]+)") do
								local bS = bE(bR):gsub("^<@!?", ""):gsub(">$", "")
								if bS:match("^%d+$") then
									_tin(bQ, "<@" .. bS .. ">")
								end
							end
							if #bQ == 0 then
								return nil
							end
							return _tcc(bQ, " ")
						end
						function bO.resolveHttpRequest()
							for _, bP in _ip({ "http_request", "request" }) do
								local fn = bn(bP)
								if type(fn) == "function" then
									return fn
								end
							end
							local bP = bn("syn")
							if type(bP) == "table" and type(bP.request) == "function" then
								return bP.request
							end
							local bQ = bn("http")
							if type(bQ) == "table" and type(bQ.request) == "function" then
								return bQ.request
							end
							local bR = bn("fluxus")
							if type(bR) == "table" and type(bR.request) == "function" then
								return bR.request
							end
							return nil
						end
						function bO.buildEmbed(bP, bQ, bR, bS)
							local bT = bm and bm.Name or "Unknown"
							local bU = {
								title = _ts(bP or "Katalyst Notification"),
								description = _ts(bQ or ""),
								color = _tn(bR) or 5793266,
								footer = { text = "Katalyst · Booga Booga [Christmas!] · " .. bT },
							}
							if type(bS) == "table" and #bS > 0 then
								bU.fields = bS
							end
							return bU
						end
						local function bP()
							if M4.Protect.WebhookDraining then
								return
							end
							M4.Protect.WebhookDraining = _T
							_tks(function()
								while #M4.Protect.WebhookQueue > 0 and not S.Unloaded do
									local bQ = os.clock()
									local bR = {}
									for _, t in _ip(M4.Protect.WebhookSentTimes) do
										if bQ - t < 60 then
											_tin(bR, t)
										end
									end
									M4.Protect.WebhookSentTimes = bR
									if #bR >= 10 then
										_tkw(1.5)
										continue
									end
									local bS = _trm(M4.Protect.WebhookQueue, 1)
									local bT = bO.resolveHttpRequest()
									local bU = bE(_ts(br("WebhookURL", "")))
									if bT and bd and bO.isValidWebhookUrl(bU) then
										local ok, bV = _pc(
											bT,
											{
												Url = bU,
												Method = "POST",
												Headers = { ["Content-Type"] = "application/json" },
												Body = bd:JSONEncode(bS),
											}
										)
										if
											ok
											and (
												type(bV) ~= "table"
												or bV.StatusCode == nil
												or (bV.StatusCode >= 200 and bV.StatusCode < 300)
											)
										then
											_tin(M4.Protect.WebhookSentTimes, os.clock())
											M4.Protect.LastWebhookStatus = "Sent OK"
										else
											M4.Protect.LastWebhookStatus = "Send failed"
										end
									end
									_tkw(0.8)
								end
								M4.Protect.WebhookDraining = _F
							end)
						end
						function bO.sendWebhook(bQ, bR, bS, bT, bU, bV)
							if not bV and not br("WebhookEnabled", _F) then
								return _F, "Webhook disabled"
							end
							local bW = bE(_ts(br("WebhookURL", "")))
							if not bO.isValidWebhookUrl(bW) then
								M4.Protect.LastWebhookStatus = "Bad Webhook URL"
								return _F, "Invalid Webhook URL"
							end
							local bX = bO.resolveHttpRequest()
							if not bX or not bd then
								M4.Protect.LastWebhookStatus = "No HTTP API"
								return _F, "Executor has no HTTP request API"
							end
							if #M4.Protect.WebhookQueue >= 20 then
								return _F, "Webhook queue full"
							end
							local bY = bO.buildEmbed(bR, bS, bT, bU)
							local bZ = { username = "KatalystHub · Booga", embeds = { bY } }
							local b0 = bO.formatPingMentions()
							if b0 and (bV or bQ == "Disconnect" or bQ == "Staff") then
								bZ.content = b0
							end
							if bV then
								local ok, b1 = _pc(
									bX,
									{
										Url = bW,
										Method = "POST",
										Headers = { ["Content-Type"] = "application/json" },
										Body = bd:JSONEncode(bZ),
									}
								)
								if
									ok
									and (
										type(b1) ~= "table"
										or b1.StatusCode == nil
										or (b1.StatusCode >= 200 and b1.StatusCode < 300)
									)
								then
									M4.Protect.LastWebhookStatus = "Test sent OK"
									return _T
								end
								M4.Protect.LastWebhookStatus = "Test failed"
								return _F, "HTTP request failed"
							end
							_tin(M4.Protect.WebhookQueue, bZ)
							bP()
							return _T
						end
						function bO.inspectPlayerRisk(bQ)
							if not bQ or bQ == bm then
								return _F, nil
							end
							if aP.isPlayerStaff and aP.isPlayerStaff(bQ) then
								return _T, "Staff"
							end
							local bR, bS = _pc(bQ.GetRankInGroup, bQ, game.CreatorId)
							if bR and type(bS) == "number" and bS >= 100 then
								return _T, "Group Rank " .. _ts(bS)
							end
							if bQ:GetAttribute("IsAdmin") == _T or bQ:GetAttribute("Staff") == _T then
								return _T, "Staff Attribute"
							end
							return _F, nil
						end
						function bO.checkStaffStep()
							if not br("StaffDetectionsEnabled", _F) or not a7 then
								return
							end
							for _, bQ in _ip(a7:GetPlayers()) do
								if bQ ~= bm and not M4.Protect.StaffAlerted[bQ] then
									local bR, bS = bO.inspectPlayerRisk(bQ)
									if bR then
										M4.Protect.StaffAlerted[bQ] = _T
										local bT = _sf("%s is in server (%s)", bQ.Name, _ts(bS or "Staff"))
										bu("Staff Detected", bT, 6, "Error")
										if br("WebhookOnStaff", _F) then
											bO.sendWebhook("Staff", "Staff Detected", bT, 15158332, nil, _F)
										end
										if br("LeaveOnStaff", _F) and bm then
											local bU = ""
											local ws = bw()
											if ws then
												bU = _ts(ws:GetAttribute("privateServerId") or "")
											end
											bm:Kick(
												"\n\nKatalyst: Staff detected — left server."
													.. (bU ~= "" and ("\nVIP ID: " .. bU) or "")
											)
											return
										end
									end
								end
							end
						end
						function bO.checkNearbyAlertStep()
							if not br("YBNearbyAlert", _F) or not a7 then
								return
							end
							local bQ = bC()
							if not bQ then
								return
							end
							local bR = _tn(br("NearbyAlertRange", 75)) or 75
							local bS = os.clock()
							for _, bT in _ip(a7:GetPlayers()) do
								if bT ~= bm then
									local bU = bC(bT)
									if bU then
										local bV = (bU.Position - bQ.Position).Magnitude
										if bV <= bR and (bS - (M4.Protect.NearbyAlerted[bT] or 0)) > 12 then
											M4.Protect.NearbyAlerted[bT] = bS
											bu("Nearby Player", _sf("%s is %dm away", bT.Name, _mf(bV)), 3)
										end
									end
								end
							end
						end
						function bO.checkDeathAndRespawnStep()
							local bQ = bA()
							local bR = bB(bQ)
							if not bR then
								return
							end
							if bR.Health <= 0 then
								if M4.Protect.LastDiedChar ~= bQ then
									M4.Protect.LastDiedChar = bQ
									M4.Protect.Deaths += 1
									if br("WebhookOnDeath", _F) then
										local bS = bC(bQ)
										local bT = bS
												and _sf("%.0f, %.0f, %.0f", bS.Position.X, bS.Position.Y, bS.Position.Z)
											or "Unknown"
										bO.sendWebhook(
											"Death",
											"Character Died",
											"Death recorded in Booga Booga",
											10038562,
											{
												{ name = "Position", value = bT, inline = _T },
												{ name = "Session Deaths", value = _ts(M4.Protect.Deaths), inline = _T },
											},
											_F
										)
									end
								end
								if br("AutoBedRespawn", _F) and bm then
									local pg = bm:FindFirstChildOfClass("PlayerGui")
									if pg then
										local bS = bn("firesignal")
										for _, bT in _ip(pg:GetDescendants()) do
											if (bT:IsA("TextButton") or bT:IsA("ImageButton")) and bT.Visible then
												local bU = bT.Name:lower()
												local bV = bT:IsA("TextButton") and bT.Text:lower() or ""
												if bU:find("bed", 1, _T) or bV:find("bed", 1, _T) then
													if type(bS) == "function" then
														_pc(bS, bT.MouseButton1Click)
														_pc(bS, bT.Activated)
													elseif bf then
														local cx = bT.AbsolutePosition.X + bT.AbsoluteSize.X * 0.5
														local cy = bT.AbsolutePosition.Y + bT.AbsoluteSize.Y * 0.5
														_pc(bf.SendMouseButtonEvent, bf, cx, cy, 0, _T, game, 0)
														_pc(bf.SendMouseButtonEvent, bf, cx, cy, 0, _F, game, 0)
													end
													break
												end
											end
										end
									end
								elseif br("AutoRespawnEnabled", _F) and type(aP.sendSinglePacket) == "function" then
									aP.sendSinglePacket("SpawnCharacter")
								end
							end
						end
						function bO.pulseAntiAFK()
							M4.Protect.LastIdlePulse = os.clock()
							if be then
								_pc(function()
									be:CaptureController()
									be:ClickButton2(_v2())
								end)
							end
							if M4.Labels.IdleStatus and type(M4.Labels.IdleStatus.SetText) == "function" then
								M4.Labels.IdleStatus:SetText("Anti-AFK: Active (last pulse just now)")
							end
						end
						function bO.installIdleHooks()
							if M4.Protect.IdleHooksInstalled or not bm then
								return
							end
							M4.Protect.IdleHooksInstalled = _T
							local bQ = bn("getconnections")
							if type(bQ) == "function" and bm.Idled then
								_pc(function()
									for _, bR in _ip(bQ(bm.Idled)) do
										if type(bR.Disable) == "function" then
											_pc(bR.Disable, bR)
										end
									end
								end)
							end
							if bm.Idled then
								bJ(bm.Idled:Connect(function()
									if br("AntiAFKEnabled", _T) then
										bO.pulseAntiAFK()
									end
								end))
							end
						end
						function bO.installAntiKick()
							if M4.Protect.AntiKickInstalled then
								return _T
							end
							local bQ = bn("hookmetamethod")
							local bR = bn("getnamecallmethod")
							local bS = bn("newcclosure")
							local bT = bn("checkcaller")
							if type(bQ) ~= "function" or type(bR) ~= "function" then
								if not M4.Protect.AntiKickWarned then
									M4.Protect.AntiKickWarned = _T
									bu("Anti Kick", "Your executor does not expose hookmetamethod", 3, "Error")
								end
								return _F
							end
							local ok = _pc(function()
								local bU
								local bV = function(self, ...)
									local bW = bR()
									if br("AntiKickEnabled", _F) and self == bm and (bW == "Kick" or bW == "kick") then
										if type(bT) ~= "function" or not bT() then
											return nil
										end
									end
									return bU(self, ...)
								end
								if type(bS) == "function" then
									bV = bS(bV)
								end
								bU = bQ(game, "__namecall", bV)
							end)
							if ok then
								M4.Protect.AntiKickInstalled = _T
								return _T
							end
							return _F
						end
						local function bQ(bR)
							if br("WebhookOnDisconnect", _F) and not M4.Protect.WebhookDisconnectSent then
								M4.Protect.WebhookDisconnectSent = _T
								bO.sendWebhook(
									"Disconnect",
									"Disconnected / Kicked",
									_ts(bR or "Connection closed"),
									15105570,
									nil,
									_F
								)
							end
							if br("AutoRejoinEnabled", _F) and not M4.Protect.AutoRejoinTriggered and bc and bm then
								M4.Protect.AutoRejoinTriggered = _T
								_tkd(2, function()
									if S.Unloaded then
										return
									end
									_pc(bc.TeleportToPlaceInstance, bc, game.PlaceId, game.JobId, bm)
								end)
							end
						end
						function bO.installAutoRejoin()
							if M4.Protect.AutoRejoinInstalled then
								return
							end
							M4.Protect.AutoRejoinInstalled = _T
							if bi and bi.ErrorMessageChanged then
								bJ(bi.ErrorMessageChanged:Connect(function(bR)
									if type(bR) == "string" and bR ~= "" then
										bQ(bR)
									end
								end))
							end
							if bk then
								local bR = bk:FindFirstChild("RobloxPromptGui")
								local bS = bR and bR:FindFirstChild("promptOverlay")
								if bS then
									bJ(bS.ChildAdded:Connect(function(bT)
										if bT and bT.Name == "ErrorPrompt" then
											bQ("Roblox ErrorPrompt displayed")
										end
									end))
								end
							end
						end
						function bO.installChatCommands(bR)
							if M4.Protect.ChattedConnected then
								return
							end
							if bm and bm.Chatted then
								M4.Protect.ChattedConnected = _T
								bJ(bm.Chatted:Connect(function(bS)
									if not br("ChatCommandsEnabled", _F) or type(bS) ~= "string" then
										return
									end
									local bT = bE(bS):lower()
									if bT == "/spawn" then
										bN.teleportToSpawnIsland()
									elseif bT == "/void" then
										bN.teleportToVoidPortal()
									elseif bT == "/spot" then
										bN.teleportToSavedSpot(_F)
									elseif bT == "/savespot" then
										bN.saveSpot(_F)
									elseif bT == "/rejoin" and bR then
										bR.rejoinSameSpot()
									elseif bT == "/hop" and bR then
										bR.hopServer(
											br("HopToMode", "Smallest"),
											br("ServerHopMode", "OverWorld Servers")
										)
									end
								end))
							end
						end
					end
					local bP = {}
					do
						function bP.getTargetPlaceId(bQ)
							if bQ == "Void Servers" then
								return aZ
							elseif bQ == "Christmas Event" then
								return a2
							elseif bQ == "Current Place" then
								return game.PlaceId
							end
							return aY
						end
						function bP.fetchPublicServers(bQ, bR)
							if not bd then
								return {}, "HttpService unavailable"
							end
							local bS = bP.getTargetPlaceId(bR or br("ServerHopMode", "OverWorld Servers"))
							local bT = (bQ == "Desc") and "Desc" or "Asc"
							local bU = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								bS,
								bT
							)
							local ok, bV = _pc(game.HttpGet, game, bU)
							if not ok or type(bV) ~= "string" then
								return {}, "Failed to query Roblox servers API"
							end
							local bW, bX = _pc(bd.JSONDecode, bd, bV)
							if not bW or type(bX) ~= "table" or type(bX.data) ~= "table" then
								return {}, "Malformed server list response"
							end
							local bY = _tn(br("ServerMinPlayers", 0)) or 0
							local bZ = _tn(br("ServerMaxPlayers", 40)) or 40
							local b0 = {}
							local b1 = {}
							local b2 = {}
							for _, b3 in _ip(bX.data) do
								local b4 = _tn(b3.playing) or 0
								local b5 = _tn(b3.maxPlayers) or 100
								local b6 = _tn(b3.ping) or 999
								if b3.id and b3.id ~= game.JobId and b4 < b5 and b4 >= bY and b4 <= bZ then
									_tin(b0, b3)
								end
							end
							for b3, b4 in _ip(b0) do
								local b5 = _sf(
									"#%d  %d/%d players  %dms",
									b3,
									_tn(b4.playing) or 0,
									_tn(b4.maxPlayers) or 100,
									_mf(_tn(b4.ping) or 0)
								)
								_tin(b1, b5)
								b2[b5] = { id = _ts(b4.id), placeId = bS, srv = b4 }
							end
							if #b1 == 0 then
								b1 = { "No matching servers" }
							end
							M4.Servers.PublicList = b0
							M4.Servers.BrowserLabels = b1
							M4.Servers.LabelToJob = b2
							if
								aQ
								and aQ.Options
								and aQ.Options.ServerPick
								and type(aQ.Options.ServerPick.SetValues) == "function"
							then
								_pc(aQ.Options.ServerPick.SetValues, aQ.Options.ServerPick, b1)
							end
							return b0, nil
						end
						function bP.hopServer(bQ, bR)
							local bS = bR or br("ServerHopMode", "OverWorld Servers")
							local bT = bP.getTargetPlaceId(bS)
							local bU = (bQ == "Fullest") and "Desc" or "Asc"
							local bV, bW = bP.fetchPublicServers(bU, bS)
							if not bV or #bV == 0 then
								bu("Server Hop", bW or "No other servers found — teleporting to realm", 2.5, "Error")
								if bc and bm then
									_pc(bc.Teleport, bc, bT, bm)
								end
								return _F
							end
							local bX = bV[1]
							if bQ == "Lowest Ping" then
								local bY = math.huge
								for _, bZ in _ip(bV) do
									local p = _tn(bZ.ping) or 999
									if p < bY then
										bY = p
										bX = bZ
									end
								end
							elseif bQ == "Random" then
								bX = bV[math.random(1, #bV)]
							end
							if br("AutoSaveSpot", _T) then
								bN.saveSpot(_T)
							end
							M4.Servers.PreviousJobId = game.JobId
							if bc and bm and bX and bX.id then
								_pc(bc.TeleportToPlaceInstance, bc, bT, bX.id, bm)
								return _T
							end
							return _F
						end
						function bP.joinSelectedBrowserServer()
							local bQ = _ts(br("ServerPick", ""))
							local bR = M4.Servers.LabelToJob[bQ]
							if not bR or not bR.id then
								bu(
									"Server Browser",
									"Select a valid server first (click Refresh Servers)",
									2.5,
									"Error"
								)
								return _F
							end
							if br("AutoSaveSpot", _T) then
								bN.saveSpot(_T)
							end
							if bc and bm then
								_pc(bc.TeleportToPlaceInstance, bc, bR.placeId, bR.id, bm)
								return _T
							end
							return _F
						end
						function bP.rejoinSameSpot()
							bN.saveSpot(_T)
							if not bc or not bm then
								return _F
							end
							if a7 and #a7:GetPlayers() <= 1 then
								_pc(bc.Teleport, bc, game.PlaceId, bm)
							else
								_pc(bc.TeleportToPlaceInstance, bc, game.PlaceId, game.JobId, bm)
							end
							return _T
						end
						function bP.joinServerLink(bQ)
							local s = bE(_ts(bQ or ""))
							if s == "" then
								bu("Join Server", "Enter a Job ID or Roblox server link", 2.5, "Error")
								return _F
							end
							local bR, bS = s:match("placeId=(%d+).-gameInstanceId=([%w%-]+)")
							local bT = _tn(bR) or game.PlaceId
							local bU = bS or s:match("([%x]+%-[%x]+%-[%x]+%-[%x]+%-[%x]+)") or s
							if bc and bm then
								_pc(bc.TeleportToPlaceInstance, bc, bT, bU, bm)
								return _T
							end
							return _F
						end
						function bP.copyJobId()
							local bQ = bn("setclipboard") or bn("toclipboard")
							if type(bQ) ~= "function" then
								bu("Clipboard", "Executor has no clipboard API", 2.5, "Error")
								return _F
							end
							local ok = _pc(bQ, _ts(game.JobId))
							bu(
								"Clipboard",
								ok and "Copied Job ID" or "Couldn't copy Job ID",
								2,
								ok and "Success" or "Error"
							)
							return ok
						end
						function bP.copyServerLink()
							local bQ = bn("setclipboard") or bn("toclipboard")
							if type(bQ) ~= "function" then
								bu("Clipboard", "Executor has no clipboard API", 2.5, "Error")
								return _F
							end
							local bR = _sf(
								"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
								game.PlaceId,
								_ts(game.JobId)
							)
							local ok = _pc(bQ, bR)
							bu(
								"Clipboard",
								ok and "Server link copied" or "Couldn't copy link",
								2,
								ok and "Success" or "Error"
							)
							return ok
						end
						function bP.updateStatsTick(dt)
							if M4.Labels.ServerStats and type(M4.Labels.ServerStats.SetText) == "function" then
								local bQ = dt and dt > 0 and _mf(1 / dt) or 60
								local bR = 0
								if bj then
									local bS = bj:FindFirstChild("Network")
									local bT = bS and bS:FindFirstChild("ServerStatsItem")
									local bU = bT and bT:FindFirstChild("Data Ping")
									if bU and type(bU.GetValue) == "function" then
										local bV, bW = _pc(bU.GetValue, bU)
										if bV then
											bR = _mf(_tn(bW) or 0)
										end
									end
								end
								local bS = bj
										and _mf(_tn(_pc(function()
											return bj:GetTotalMemoryUsageMb()
										end) and bj:GetTotalMemoryUsageMb() or 0) or 0)
									or 0
								local bT = bF(os.clock() - M4.SessionStart)
								M4.Labels.ServerStats:SetText(
									_sf("FPS %d · Ping %dms · Mem %dMB · Up %s", bQ, bR, bS, bT)
								)
							end
						end
						function bP.stepHopTimer(dt)
							if not br("HopTimerEnabled", _F) then
								if M4.Labels.HopTimer and type(M4.Labels.HopTimer.SetText) == "function" then
									M4.Labels.HopTimer:SetText("Hop Timer: Off")
								end
								return
							end
							if M4.Servers.HopTimerRemaining <= 0 then
								M4.Servers.HopTimerRemaining = (_tn(br("HopTimerMinutes", 30)) or 30) * 60
							end
							M4.Servers.HopTimerRemaining = _mx(0, M4.Servers.HopTimerRemaining - (dt or 1))
							if M4.Labels.HopTimer and type(M4.Labels.HopTimer.SetText) == "function" then
								M4.Labels.HopTimer:SetText("Hop Timer: " .. bF(M4.Servers.HopTimerRemaining))
							end
							if M4.Servers.HopTimerRemaining <= 0 then
								M4.Servers.HopTimerRemaining = (_tn(br("HopTimerMinutes", 30)) or 30) * 60
								bP.hopServer(br("HopToMode", "Smallest"), br("ServerHopMode", "OverWorld Servers"))
							end
						end
					end
					do
						if a3 and type(a3.AddGroupbox) == "function" then
							local bQ = a3:AddGroupbox("ESP & Chams Filters", "sparkles")
							if bt("ESPChamsEnabled") then
								bQ:AddToggle("ESPChamsEnabled", {
									Text = "Player Chams (Highlight)",
									Default = aT.ESPChamsEnabled,
									Callback = function(v)
										aT.ESPChamsEnabled = v
									end,
								})
							end
							if bt("ESPBoxesEnabled") then
								bQ:AddToggle("ESPBoxesEnabled", {
									Text = "2D Drawing Boxes",
									Default = aT.ESPBoxesEnabled,
									Callback = function(v)
										aT.ESPBoxesEnabled = v
									end,
								})
							end
							if bt("ESPTracersEnabled") then
								bQ:AddToggle("ESPTracersEnabled", {
									Text = "Screen Tracers",
									Default = aT.ESPTracersEnabled,
									Callback = function(v)
										aT.ESPTracersEnabled = v
									end,
								})
							end
							if bt("ESP_ShowGodPlayer") then
								bQ:AddToggle("ESP_ShowGodPlayer", {
									Text = "Highlight God Players",
									Default = aT.ESP_ShowGodPlayer,
									Callback = function(v)
										aT.ESP_ShowGodPlayer = v
									end,
								})
							end
							if bt("ESP_ShowGodArmor") then
								bQ:AddToggle("ESP_ShowGodArmor", {
									Text = "Show God Armor Pieces",
									Default = aT.ESP_ShowGodArmor,
									Callback = function(v)
										aT.ESP_ShowGodArmor = v
									end,
								})
							end
							if bt("ESPWhitelist") then
								bQ:AddInput("ESPWhitelist", {
									Text = "ESP Whitelist",
									Default = aT.ESPWhitelist,
									Placeholder = "name1, name2",
									Description = "Comma-separated usernames to hide from ESP",
									Callback = function(v)
										aT.ESPWhitelist = _ts(v or "")
									end,
								})
							end
							if bt("ESPNearestOnly") then
								bQ:AddToggle("ESPNearestOnly", {
									Text = "Nearest Player Only",
									Default = aT.ESPNearestOnly,
									Callback = function(v)
										aT.ESPNearestOnly = v
									end,
								})
							end
							if bt("ESPTargetOnly") then
								bQ:AddToggle("ESPTargetOnly", {
									Text = "Target Player Only",
									Default = aT.ESPTargetOnly,
									Callback = function(v)
										aT.ESPTargetOnly = v
									end,
								})
							end
							if bt("ESPTargetPlayer") then
								bQ:AddDropdown("ESPTargetPlayer", {
									Text = "ESP Target Player",
									Values = bK.getPlayerNames(_F),
									Default = "",
									Callback = function(v)
										aT.ESPTargetPlayer = _ts(v or "")
									end,
								})
							end
							if bt("ESPOptionDistanceAll") then
								bQ:AddSlider("ESPOptionDistanceAll", {
									Text = "Max ESP Distance",
									Default = aT.ESPOptionDistanceAll,
									Min = 50,
									Max = 2500,
									Decimals = 0,
									Callback = function(v)
										local n = _tn(v) or 500
										aT.ESPOptionDistanceAll = n
										if type(aT.ESPOptionDistances) == "table" then
											aT.ESPOptionDistances.AllOptions = n
											for k in _pr(aT.ESPOptionDistances) do
												aT.ESPOptionDistances[k] = n
											end
										end
									end,
								})
							end
							a3:NextColumn()
							local bR = a3:AddGroupbox("Booga & Holiday ESP", "gift")
							if bt("CritterESPEnabled") then
								bR:AddToggle("CritterESPEnabled", {
									Text = "Critter ESP",
									Default = aT.CritterESPEnabled,
									Callback = function(v)
										aT.CritterESPEnabled = v
										bL.refreshWorldTargets()
									end,
								})
							end
							if bt("WanderingTraderESPEnabled") then
								bR:AddToggle("WanderingTraderESPEnabled", {
									Text = "Wandering Trader ESP",
									Default = aT.WanderingTraderESPEnabled,
									Callback = function(v)
										aT.WanderingTraderESPEnabled = v
										bL.refreshWorldTargets()
									end,
								})
							end
							if bt("HolidayESPEnabled") then
								bR:AddToggle("HolidayESPEnabled", {
									Text = "Holiday / Christmas ESP",
									Description = "Highlights Presents, Gifts, Santa, Snowmen & Event Chests",
									Default = aT.HolidayESPEnabled,
									Callback = function(v)
										aT.HolidayESPEnabled = v
										bL.refreshWorldTargets()
									end,
								})
							end
							if bt("SelectedOres") then
								bR:AddDropdown("SelectedOres", {
									Text = "Ore Filter",
									Multi = _T,
									Values = {
										"Gold",
										"Crystal Lode",
										"Meteor Core",
										"Emerald",
										"Iron",
										"Coal",
										"Ice",
										"Magnetite",
										"Adurite",
										"Void Shard",
									},
									Default = aT.SelectedOres,
									Callback = function(v)
										if type(v) == "table" then
											aT.SelectedOres = v
											bL.refreshWorldTargets()
										end
									end,
								})
							end
							if bt("SelectedGodBosses") then
								bR:AddDropdown("SelectedGodBosses", {
									Text = "Boss Filter",
									Multi = _T,
									Values = { "Crystal Guardian", "Shelly Spirit", "Queen Ant", "Giant Shelly", "Yeti" },
									Default = aT.SelectedGodBosses,
									Callback = function(v)
										if type(v) == "table" then
											aT.SelectedGodBosses = v
											bL.refreshWorldTargets()
										end
									end,
								})
							end
							if bt("GodPlayerESPColor") then
								bR:AddColorPicker("GodPlayerESPColor", {
									Text = "God Player Color",
									Default = aT.GodPlayerESPColor,
									Callback = function(c)
										if _tf(c) == "Color3" then
											aT.GodPlayerESPColor = c
										end
									end,
								})
							end
							if bt("OreESPColor") then
								bR:AddColorPicker("OreESPColor", {
									Text = "Ore ESP Color",
									Default = aT.OreESPColor,
									Callback = function(c)
										if _tf(c) == "Color3" then
											aT.OreESPColor = c
										end
									end,
								})
							end
							if bt("GodBossESPColor") then
								bR:AddColorPicker("GodBossESPColor", {
									Text = "Boss ESP Color",
									Default = aT.GodBossESPColor,
									Callback = function(c)
										if _tf(c) == "Color3" then
											aT.GodBossESPColor = c
										end
									end,
								})
							end
							if bt("TotemESPColor") then
								bR:AddColorPicker("TotemESPColor", {
									Text = "Totem ESP Color",
									Default = aT.TotemESPColor,
									Callback = function(c)
										if _tf(c) == "Color3" then
											aT.TotemESPColor = c
										end
									end,
								})
							end
							if bt("HolidayESPColor") then
								bR:AddColorPicker("HolidayESPColor", {
									Text = "Holiday ESP Color",
									Default = aT.HolidayESPColor,
									Callback = function(c)
										if _tf(c) == "Color3" then
											aT.HolidayESPColor = c
										end
									end,
								})
							end
							bR:AddButtonRow({
								Text = "Refresh ESP Targets",
								Func = function()
									bL.refreshWorldTargets()
									if
										aQ
										and aQ.Options
										and aQ.Options.ESPTargetPlayer
										and type(aQ.Options.ESPTargetPlayer.SetValues) == "function"
									then
										_pc(
											aQ.Options.ESPTargetPlayer.SetValues,
											aQ.Options.ESPTargetPlayer,
											bK.getPlayerNames(_F)
										)
									end
									bu(
										"ESP",
										"Refreshed " .. _ts(#M4.Esp.CachedWorldTargets) .. " world targets",
										2,
										"Success"
									)
								end,
							}, {
								Text = "Clear ESP Cache",
								Func = function()
									bL.clearAll()
									bu("ESP", "Cleared all ESP overlays", 2, "Success")
								end,
							})
						end
						if a4 and type(a4.AddGroupbox) == "function" then
							a4:NextColumn()
							local bQ = a4:AddGroupbox("Lighting, Water & Performance", "sparkles")
							if bt("Fullbright") then
								bQ:AddToggle("Fullbright", {
									Text = "Fullbright",
									Default = aT.Fullbright,
									Callback = function(v)
										aT.Fullbright = v
										bM.applyLightingStep()
									end,
								})
							end
							if bt("NoFog") then
								bQ:AddToggle("NoFog", {
									Text = "Remove Fog",
									Default = aT.NoFog,
									Callback = function(v)
										aT.NoFog = v
										bM.applyLightingStep()
									end,
								})
							end
							if bt("NoAtmosphere") then
								bQ:AddToggle("NoAtmosphere", {
									Text = "No Atmosphere / PostFX",
									Default = aT.NoAtmosphere,
									Callback = function(v)
										aT.NoAtmosphere = v
										bM.applyLightingStep()
									end,
								})
							end
							if bt("ForceTime") then
								bQ:AddToggle("ForceTime", {
									Text = "Override Time of Day",
									Default = aT.ForceTime,
									Callback = function(v)
										aT.ForceTime = v
										bM.applyLightingStep()
									end,
								})
							end
							if bt("TimeOfDay") then
								bQ:AddSlider("TimeOfDay", {
									Text = "Clock Time",
									Default = aT.TimeOfDay,
									Min = 0,
									Max = 24,
									Decimals = 1,
									Callback = function(v)
										aT.TimeOfDay = _tn(v) or 12
									end,
								})
							end
							if bt("CustomAmbient") then
								bQ:AddToggle("CustomAmbient", {
									Text = "Custom Ambient",
									Default = aT.CustomAmbient,
									Callback = function(v)
										aT.CustomAmbient = v
										bM.applyLightingStep()
									end,
								})
							end
							if bt("AmbientColor") then
								bQ:AddColorPicker("AmbientColor", {
									Text = "Ambient Color",
									Default = aT.AmbientColor,
									Callback = function(c)
										if _tf(c) == "Color3" then
											aT.AmbientColor = c
										end
									end,
								})
							end
							if bt("ClearWaterEnabled") then
								bQ:AddToggle("ClearWaterEnabled", {
									Text = "Clear Water / No Waves",
									Default = aT.ClearWaterEnabled,
									Callback = function(v)
										aT.ClearWaterEnabled = v
										bM.applyClearWater(v)
									end,
								})
							end
							if bt("WaterWalkEnabled") then
								bQ:AddToggle("WaterWalkEnabled", {
									Text = "Water Walk",
									Description = "Supports walking across rivers & oceans",
									Default = aT.WaterWalkEnabled,
									Callback = function(v)
										aT.WaterWalkEnabled = v
										bM.applyWaterWalkStep()
									end,
								})
							end
							if bt("CustomFOV") then
								bQ:AddToggle("CustomFOV", {
									Text = "Custom Camera FOV",
									Default = aT.CustomFOV,
									Callback = function(v)
										aT.CustomFOV = v
									end,
								})
							end
							if bt("CameraFOV") then
								bQ:AddSlider("CameraFOV", {
									Text = "Camera FOV",
									Default = aT.CameraFOV,
									Min = 40,
									Max = 120,
									Decimals = 0,
									Callback = function(v)
										aT.CameraFOV = _tn(v) or 85
									end,
								})
							end
							if bt("UnlockMaxZoom") then
								bQ:AddToggle("UnlockMaxZoom", {
									Text = "Unlock Camera Max Zoom",
									Default = aT.UnlockMaxZoom,
									Callback = function(v)
										aT.UnlockMaxZoom = v
									end,
								})
							end
							if bt("SpectateTarget") then
								bQ:AddDropdown("SpectateTarget", {
									Text = "Spectate Player",
									Values = bK.getPlayerNames(_F),
									Default = "",
									Callback = function(v)
										aT.SpectateTarget = _ts(v or "")
										if br("SpectatePlayersEnabled", _F) and aT.SpectateTarget ~= "" then
											bM.setSpectate(aT.SpectateTarget)
										end
									end,
								})
							end
							if bt("SpectatePlayersEnabled") then
								bQ:AddToggle("SpectatePlayersEnabled", {
									Text = "Spectate Selected Player",
									Default = aT.SpectatePlayersEnabled,
									Callback = function(v)
										aT.SpectatePlayersEnabled = v
										if v then
											bM.setSpectate(br("SpectateTarget", ""))
										else
											bM.setSpectate(nil)
										end
									end,
								})
							end
							if bt("HideOtherPlayers") then
								bQ:AddToggle("HideOtherPlayers", {
									Text = "Hide Other Players",
									Default = aT.HideOtherPlayers,
									Callback = function(v)
										aT.HideOtherPlayers = v
										bM.applyHideOtherPlayers(v)
									end,
								})
							end
							if bt("Disable3DRendering") then
								bQ:AddToggle("Disable3DRendering", {
									Text = "Disable 3D Rendering (AFK)",
									Default = aT.Disable3DRendering,
									Callback = function(v)
										aT.Disable3DRendering = v
										bM.set3DRendering(v)
									end,
								})
							end
							if bt("FPSCapEnabled") then
								bQ:AddToggle("FPSCapEnabled", {
									Text = "Custom FPS Cap",
									Default = aT.FPSCapEnabled,
									Callback = function(v)
										aT.FPSCapEnabled = v
										bM.applyFPSCap(v, br("FPSCap", 120))
									end,
								})
							end
							if bt("FPSCap") then
								bQ:AddSlider("FPSCap", {
									Text = "FPS Cap",
									Default = aT.FPSCap,
									Min = 15,
									Max = 360,
									Decimals = 0,
									Callback = function(v)
										aT.FPSCap = _tn(v) or 120
										if br("FPSCapEnabled", _F) then
											bM.applyFPSCap(_T, aT.FPSCap)
										end
									end,
								})
							end
							bQ:AddButton({
								Text = "Restore Lighting & Visuals",
								Func = function()
									aT.Fullbright = _F
									aT.NoFog = _F
									aT.NoAtmosphere = _F
									aT.ForceTime = _F
									aT.CustomAmbient = _F
									aT.ClearWaterEnabled = _F
									aT.WaterWalkEnabled = _F
									aT.Disable3DRendering = _F
									aT.HideOtherPlayers = _F
									bM.restoreLighting("all")
									bM.applyClearWater(_F)
									bM.set3DRendering(_F)
									bM.applyHideOtherPlayers(_F)
									bM.applyFPSCap(_F, 60)
									bu("World", "Restored lighting, water, and render settings", 2, "Success")
								end,
							})
						end
						if a5 and type(a5.AddGroupbox) == "function" then
							a5:NextColumn()
							local bQ = a5:AddGroupbox("Teleports, Void & Island Helpers", "compass")
							if bt("WalkAssistEnabled") then
								bQ:AddToggle("WalkAssistEnabled", {
									Text = "WalkSpeed Anti-Slow Assist",
									Description = "Compensates when game slows WalkSpeed below 16",
									Default = aT.WalkAssistEnabled,
									Callback = function(v)
										aT.WalkAssistEnabled = v
									end,
								})
							end
							if bt("InfiniteJump") then
								bQ:AddToggle("InfiniteJump", {
									Text = "Infinite Jump",
									Default = aT.InfiniteJump,
									Callback = function(v)
										aT.InfiniteJump = v
									end,
								})
							end
							if bt("JumpPowerEnabled") then
								bQ:AddToggle("JumpPowerEnabled", {
									Text = "Custom JumpPower",
									Default = aT.JumpPowerEnabled,
									Callback = function(v)
										aT.JumpPowerEnabled = v
									end,
								})
							end
							if bt("JumpPower") then
								bQ:AddSlider("JumpPower", {
									Text = "JumpPower",
									Default = aT.JumpPower,
									Min = 30,
									Max = 150,
									Decimals = 0,
									Callback = function(v)
										aT.JumpPower = _tn(v) or 50
									end,
								})
							end
							if bt("GoldNoclip") then
								bQ:AddToggle("GoldNoclip", {
									Text = "World & Gate Noclip",
									Default = aT.GoldNoclip,
									Callback = function(v)
										aT.GoldNoclip = v
									end,
								})
							end
							if bt("FreezeCharacter") then
								bQ:AddToggle("FreezeCharacter", {
									Text = "Freeze Character",
									Default = aT.FreezeCharacter,
									Callback = function(v)
										aT.FreezeCharacter = v
									end,
								})
							end
							if bt("SpinCharacter") then
								bQ:AddToggle("SpinCharacter", {
									Text = "Spin Character",
									Default = aT.SpinCharacter,
									Callback = function(v)
										aT.SpinCharacter = v
									end,
								})
							end
							if bt("SpinSpeed") then
								bQ:AddSlider("SpinSpeed", {
									Text = "Spin Speed",
									Default = aT.SpinSpeed,
									Min = 5,
									Max = 90,
									Decimals = 0,
									Callback = function(v)
										aT.SpinSpeed = _tn(v) or 20
									end,
								})
							end
							if bt("AntiVoidEnabled") then
								bQ:AddToggle("AntiVoidEnabled", {
									Text = "Anti-Void Recovery",
									Description = "Saves last safe ground spot and catches void falls",
									Default = aT.AntiVoidEnabled,
									Callback = function(v)
										aT.AntiVoidEnabled = v
									end,
								})
							end
							if bt("VoidYThreshold") then
								bQ:AddSlider("VoidYThreshold", {
									Text = "Void Recovery Y",
									Default = aT.VoidYThreshold,
									Min = -300,
									Max = 0,
									Decimals = 0,
									Callback = function(v)
										aT.VoidYThreshold = _tn(v) or -80
									end,
								})
							end
							if bt("TeleportPlayerPick") then
								bQ:AddDropdown("TeleportPlayerPick", {
									Text = "Teleport Player",
									Values = bK.getPlayerNames(_F),
									Default = "",
									Callback = function(v)
										aT.TeleportPlayerPick = _ts(v or "")
									end,
								})
							end
							if bt("TeleportGlideSpeed") then
								bQ:AddSlider("TeleportGlideSpeed", {
									Text = "Glide Speed",
									Default = aT.TeleportGlideSpeed,
									Min = 20,
									Max = 250,
									Decimals = 0,
									Callback = function(v)
										aT.TeleportGlideSpeed = _tn(v) or 85
									end,
								})
							end
							bQ:AddButtonRow({
								Text = "TP to Player",
								Func = function()
									bN.teleportToPlayer(br("TeleportPlayerPick", ""), _F)
								end,
							}, {
								Text = "Glide to Player",
								Func = function()
									bN.teleportToPlayer(br("TeleportPlayerPick", ""), _T)
								end,
							})
							bK.scanWorldLandmarks()
							if bt("LandmarkPick") then
								bQ:AddDropdown("LandmarkPick", {
									Text = "Island / Landmark",
									Values = M4.Move.LandmarkNames,
									Default = M4.Move.LandmarkNames[1] or "Spawn Island",
									Callback = function(v)
										aT.LandmarkPick = _ts(v or "Spawn Island")
									end,
								})
							end
							bQ:AddButtonRow({
								Text = "TP to Landmark",
								Func = function()
									bN.teleportToLandmark(br("LandmarkPick", "Spawn Island"), _F)
								end,
							}, {
								Text = "Cancel Glide",
								Func = function()
									bN.cancelGlide()
									bu("Movement", "Cancelled active glide", 2, "Success")
								end,
							})
							bQ:AddButtonRow({
								Text = "TP Spawn Island",
								Func = function()
									bN.teleportToSpawnIsland()
								end,
							}, {
								Text = "TP Void Portal",
								Func = function()
									bN.teleportToVoidPortal()
								end,
							})
							bQ:AddButtonRow({
								Text = "Save Current Spot",
								Func = function()
									bN.saveSpot(_F)
								end,
							}, {
								Text = "TP Saved Spot",
								Func = function()
									bN.teleportToSavedSpot(_F)
								end,
							})
							local bR = a5:AddGroupbox("Anti-AFK, Protections & Webhooks", "bell")
							M4.Labels.IdleStatus = bR:AddLabel("Anti-AFK: Ready")
							if bt("AntiAFKEnabled") then
								bR:AddToggle("AntiAFKEnabled", {
									Text = "Anti-AFK / Keep-Alive",
									Default = aT.AntiAFKEnabled,
									Callback = function(v)
										aT.AntiAFKEnabled = v
										if v then
											bO.installIdleHooks()
											bO.pulseAntiAFK()
										end
									end,
								})
							end
							if bt("IdlePulseInterval") then
								bR:AddSlider("IdlePulseInterval", {
									Text = "AFK Pulse Interval (s)",
									Default = aT.IdlePulseInterval,
									Min = 30,
									Max = 600,
									Decimals = 0,
									Callback = function(v)
										aT.IdlePulseInterval = _tn(v) or 240
									end,
								})
							end
							if bt("AntiKickEnabled") then
								bR:AddToggle("AntiKickEnabled", {
									Text = "Anti Client Kick",
									Default = aT.AntiKickEnabled,
									Callback = function(v)
										aT.AntiKickEnabled = v
										if v then
											bO.installAntiKick()
										end
									end,
								})
							end
							if bt("AutoRejoinEnabled") then
								bR:AddToggle("AutoRejoinEnabled", {
									Text = "Auto Rejoin on Disconnect",
									Default = aT.AutoRejoinEnabled,
									Callback = function(v)
										aT.AutoRejoinEnabled = v
										if v then
											bO.installAutoRejoin()
										end
									end,
								})
							end
							if bt("AutoBedRespawn") then
								bR:AddToggle("AutoBedRespawn", {
									Text = "Auto Bed Respawn",
									Default = aT.AutoBedRespawn,
									Callback = function(v)
										aT.AutoBedRespawn = v
									end,
								})
							end
							if bt("NearbyAlertRange") then
								bR:AddSlider("NearbyAlertRange", {
									Text = "Nearby Alert Range",
									Default = aT.NearbyAlertRange,
									Min = 20,
									Max = 300,
									Decimals = 0,
									Callback = function(v)
										aT.NearbyAlertRange = _tn(v) or 75
									end,
								})
							end
							if bt("ChatCommandsEnabled") then
								bR:AddToggle("ChatCommandsEnabled", {
									Text = "Chat Utility Commands",
									Description = "/spawn, /void, /spot, /savespot, /rejoin, /hop",
									Default = aT.ChatCommandsEnabled,
									Callback = function(v)
										aT.ChatCommandsEnabled = v
										if v then
											bO.installChatCommands(bP)
										end
									end,
								})
							end
							if bt("WebhookEnabled") then
								bR:AddToggle("WebhookEnabled", {
									Text = "Enable Discord Webhooks",
									Default = aT.WebhookEnabled,
									Callback = function(v)
										aT.WebhookEnabled = v
									end,
								})
							end
							if bt("WebhookURL") then
								bR:AddInput("WebhookURL", {
									Text = "Webhook URL",
									Default = aT.WebhookURL,
									Placeholder = "https://discord.com/api/webhooks/...",
									Callback = function(v)
										aT.WebhookURL = _ts(v or "")
									end,
								})
							end
							if bt("WebhookPingId") then
								bR:AddInput("WebhookPingId", {
									Text = "Discord Ping User IDs",
									Default = aT.WebhookPingId,
									Placeholder = "123456789012345678",
									Callback = function(v)
										aT.WebhookPingId = _ts(v or "")
									end,
								})
							end
							if bt("WebhookPingOnDisconnect") then
								bR:AddToggle("WebhookPingOnDisconnect", {
									Text = "Ping on Disconnect",
									Default = aT.WebhookPingOnDisconnect,
									Callback = function(v)
										aT.WebhookPingOnDisconnect = v
									end,
								})
							end
							if bt("WebhookOnDeath") then
								bR:AddToggle("WebhookOnDeath", {
									Text = "Webhook on Death",
									Default = aT.WebhookOnDeath,
									Callback = function(v)
										aT.WebhookOnDeath = v
									end,
								})
							end
							if bt("WebhookOnStaff") then
								bR:AddToggle("WebhookOnStaff", {
									Text = "Webhook on Staff",
									Default = aT.WebhookOnStaff,
									Callback = function(v)
										aT.WebhookOnStaff = v
									end,
								})
							end
							if bt("WebhookTimerEnabled") then
								bR:AddToggle("WebhookTimerEnabled", {
									Text = "Periodic Status Webhook",
									Default = aT.WebhookTimerEnabled,
									Callback = function(v)
										aT.WebhookTimerEnabled = v
									end,
								})
							end
							if bt("WebhookTimerInterval") then
								bR:AddSlider("WebhookTimerInterval", {
									Text = "Status Interval (min)",
									Default = aT.WebhookTimerInterval,
									Min = 1,
									Max = 120,
									Decimals = 0,
									Callback = function(v)
										aT.WebhookTimerInterval = _tn(v) or 15
									end,
								})
							end
							bR:AddButton({
								Text = "Test Webhook",
								Func = function()
									local ok, bS = bO.sendWebhook(
										"Test",
										"Katalyst Status (Working)",
										"Webhook verified for Booga Booga [Christmas!]",
										3447003,
										nil,
										_T
									)
									bu(
										"Webhook",
										ok and "Test webhook sent!" or _ts(bS or "Failed"),
										3,
										ok and "Success" or "Error"
									)
								end,
							})
							local bS = a5:AddGroupbox("Server Browser & Hop Timer", "globe")
							M4.Labels.ServerStats = bS:AddLabel("FPS -- · Ping --ms · Mem --MB · Up 0s")
							M4.Labels.HopTimer = bS:AddLabel("Hop Timer: Off")
							if bt("HopToMode") then
								bS:AddDropdown("HopToMode", {
									Text = "Smart Hop Strategy",
									Values = { "Smallest", "Fullest", "Lowest Ping", "Random" },
									Default = aT.HopToMode,
									Callback = function(v)
										aT.HopToMode = _ts(v or "Smallest")
									end,
								})
							end
							if bt("ServerMinPlayers") then
								bS:AddSlider("ServerMinPlayers", {
									Text = "Min Players",
									Default = aT.ServerMinPlayers,
									Min = 0,
									Max = 40,
									Decimals = 0,
									Callback = function(v)
										aT.ServerMinPlayers = _tn(v) or 0
									end,
								})
							end
							if bt("ServerMaxPlayers") then
								bS:AddSlider("ServerMaxPlayers", {
									Text = "Max Players",
									Default = aT.ServerMaxPlayers,
									Min = 1,
									Max = 100,
									Decimals = 0,
									Callback = function(v)
										aT.ServerMaxPlayers = _tn(v) or 40
									end,
								})
							end
							if bt("ServerPick") then
								bS:AddDropdown("ServerPick", {
									Text = "Public Servers",
									Values = M4.Servers.BrowserLabels,
									Default = "Press Refresh Servers",
									Callback = function(v)
										aT.ServerPick = _ts(v or "")
									end,
								})
							end
							bS:AddButtonRow({
								Text = "Refresh Servers",
								Func = function()
									_tks(function()
										local bT, bU = bP.fetchPublicServers(
											br("HopToMode", "Smallest") == "Fullest" and "Desc" or "Asc",
											br("ServerHopMode", "OverWorld Servers")
										)
										if bU then
											bu("Servers", bU, 3, "Error")
										else
											bu("Servers", _ts(#bT) .. " servers found", 2.5, "Success")
										end
									end)
								end,
							}, {
								Text = "Join Selected",
								Func = function()
									bP.joinSelectedBrowserServer()
								end,
							})
							bS:AddButtonRow({
								Text = "Smart Server Hop",
								Func = function()
									_tks(function()
										bP.hopServer(
											br("HopToMode", "Smallest"),
											br("ServerHopMode", "OverWorld Servers")
										)
									end)
								end,
							}, {
								Text = "Rejoin Same Spot",
								Func = function()
									bP.rejoinSameSpot()
								end,
							})
							if bt("HopTimerEnabled") then
								bS:AddToggle("HopTimerEnabled", {
									Text = "Auto Hop Timer",
									Default = aT.HopTimerEnabled,
									Callback = function(v)
										aT.HopTimerEnabled = v
										if v then
											M4.Servers.HopTimerRemaining = (_tn(br("HopTimerMinutes", 30)) or 30) * 60
										end
									end,
								})
							end
							if bt("HopTimerMinutes") then
								bS:AddSlider("HopTimerMinutes", {
									Text = "Hop Timer (min)",
									Default = aT.HopTimerMinutes,
									Min = 1,
									Max = 120,
									Decimals = 0,
									Callback = function(v)
										aT.HopTimerMinutes = _tn(v) or 30
										if br("HopTimerEnabled", _F) then
											M4.Servers.HopTimerRemaining = aT.HopTimerMinutes * 60
										end
									end,
								})
							end
							if bt("AutoSaveSpot") then
								bS:AddToggle("AutoSaveSpot", {
									Text = "Auto Save Spot on Hop",
									Default = aT.AutoSaveSpot,
									Callback = function(v)
										aT.AutoSaveSpot = v
									end,
								})
							end
							if bt("ServerLinkInput") then
								bS:AddInput("ServerLinkInput", {
									Text = "Server Link / Job ID",
									Default = aT.ServerLinkInput,
									Placeholder = "Paste Job ID or roblox server link",
									Callback = function(v)
										aT.ServerLinkInput = _ts(v or "")
									end,
								})
							end
							bS:AddButtonRow({
								Text = "Join Link / ID",
								Func = function()
									bP.joinServerLink(br("ServerLinkInput", ""))
								end,
							}, {
								Text = "Copy Job ID",
								Func = function()
									bP.copyJobId()
								end,
							})
							bS:AddButton({
								Text = "Copy Server Link",
								Func = function()
									bP.copyServerLink()
								end,
							})
						end
						if br("AntiAFKEnabled", _T) then
							bO.installIdleHooks()
						end
						if br("AutoRejoinEnabled", _F) then
							bO.installAutoRejoin()
						end
						if br("ChatCommandsEnabled", _F) then
							bO.installChatCommands(bP)
						end
						bM.installFreeCamWheel()
						bN.installInfiniteJump()
						if a7 then
							if a7.PlayerAdded then
								bJ(a7.PlayerAdded:Connect(function(bQ)
									if aQ and aQ.Options then
										local bR = bK.getPlayerNames(_F)
										for _, bS in _ip({ "ESPTargetPlayer", "SpectateTarget", "TeleportPlayerPick" }) do
											local bT = aQ.Options[bS]
											if bT and type(bT.SetValues) == "function" then
												_pc(bT.SetValues, bT, bR)
											end
										end
									end
									if br("StaffDetectionsEnabled", _F) then
										bO.checkStaffStep()
									end
								end))
							end
							if a7.PlayerRemoving then
								bJ(a7.PlayerRemoving:Connect(function(bQ)
									M4.Protect.StaffAlerted[bQ] = nil
									M4.Protect.NearbyAlerted[bQ] = nil
									if M4.World.SpectatingPlayer == bQ then
										bM.setSpectate(nil)
									end
								end))
							end
						end
						if bm and bm.CharacterAdded then
							bJ(bm.CharacterAdded:Connect(function(bQ)
								M4.Protect.LastDiedChar = nil
								task.defer(function()
									local bR = bQ and bQ:WaitForChild("Humanoid", 5)
									if bR and br("MaxSlopeEnabled", _F) then
										bR.MaxSlopeAngle = 89
									end
								end)
							end))
						end
						bG("Mod04_Step", function(dt)
							local bQ = _tn(dt) or 0.016
							M4.StepAcc.WorldScan += bQ
							M4.StepAcc.StaffCheck += bQ
							M4.StepAcc.NearbyCheck += bQ
							M4.StepAcc.StatsTick += bQ
							M4.StepAcc.HopTick += bQ
							M4.StepAcc.IdleTick += bQ
							M4.StepAcc.WebhookTick += bQ
							bN.applyStep(bQ)
							bM.applyWaterWalkStep()
							bM.applyLightingStep()
							bO.checkDeathAndRespawnStep()
							if M4.StepAcc.WorldScan >= 0.45 then
								M4.StepAcc.WorldScan = 0
								bL.refreshWorldTargets()
							end
							if M4.StepAcc.StaffCheck >= 2.0 then
								M4.StepAcc.StaffCheck = 0
								bO.checkStaffStep()
							end
							if M4.StepAcc.NearbyCheck >= 0.35 then
								M4.StepAcc.NearbyCheck = 0
								bO.checkNearbyAlertStep()
							end
							if M4.StepAcc.StatsTick >= 1.0 then
								M4.StepAcc.StatsTick = 0
								bP.updateStatsTick(bQ)
							end
							if M4.StepAcc.HopTick >= 1.0 then
								M4.StepAcc.HopTick = 0
								bP.stepHopTimer(1.0)
							end
							if M4.StepAcc.IdleTick >= 5.0 then
								M4.StepAcc.IdleTick = 0
								if br("AntiAFKEnabled", _T) then
									local bR = _tn(br("IdlePulseInterval", 240)) or 240
									if os.clock() - M4.Protect.LastIdlePulse >= bR then
										bO.pulseAntiAFK()
									end
								end
							end
							if M4.StepAcc.WebhookTick >= 60.0 then
								M4.StepAcc.WebhookTick = 0
								if br("WebhookEnabled", _F) and br("WebhookTimerEnabled", _F) then
									local bR = _mx(1, _tn(br("WebhookTimerInterval", 15)) or 15)
									if os.clock() - (M4.Protect.LastStatusWebhookAt or 0) >= bR * 60 then
										M4.Protect.LastStatusWebhookAt = os.clock()
										bO.sendWebhook(
											"Timer",
											"Booga Booga Status",
											"Session Uptime: " .. bF(os.clock() - M4.SessionStart),
											3447003,
											nil,
											_F
										)
									end
								end
							end
						end)
						bH("Mod04_Render", function(dt)
							bM.applyCameraStep(_tn(dt) or 0.016)
							bL.renderStep()
						end)
						bI(function()
							bN.cancelGlide()
							bL.clearAll()
							bM.restoreLighting("all")
							bM.applyClearWater(_F)
							bM.applyHideMap(_F)
							bM.applyPotatoMode(_F)
							bM.applyHideOtherPlayers(_F)
							bM.set3DRendering(_F)
							bM.applyFPSCap(_F, 60)
							bM.setSpectate(nil)
							if M4.World.WaterPad then
								_pc(function()
									M4.World.WaterPad:Destroy()
								end)
								M4.World.WaterPad = nil
							end
							local bQ = bz()
							if bQ then
								if M4.World.SavedFOV ~= nil then
									bQ.FieldOfView = M4.World.SavedFOV
									M4.World.SavedFOV = nil
								end
								if M4.World.FreeCamActive then
									bQ.CameraType = M4.World.FreeCamCamType or Enum.CameraType.Custom
									local bR = bB()
									if bR then
										bQ.CameraSubject = bR
									end
									M4.World.FreeCamActive = _F
								end
							end
							if bm and M4.World.SavedMaxZoom ~= nil then
								bm.CameraMaxZoomDistance = M4.World.SavedMaxZoom
								M4.World.SavedMaxZoom = nil
							end
							if M4.Move.SavedVoidHeight ~= nil then
								local ws = bw()
								if ws then
									ws.FallenPartsDestroyHeight = M4.Move.SavedVoidHeight
								end
								M4.Move.SavedVoidHeight = nil
							end
							for bR, bS in _pr(M4.Move.NoclipWorldSaved) do
								if _tf(bR) == "Instance" and bR.Parent and bR:IsA("BasePart") then
									bR.CanCollide = bS
								end
							end
							table.clear(M4.Move.NoclipWorldSaved)
							local bR = bC()
							if bR and M4.Move.FreezeApplied then
								bR.Anchored = _F
								M4.Move.FreezeApplied = _F
							end
							local bS = bB()
							if bS and M4.Move.JumpPowerSaved ~= nil then
								bS.JumpPower = M4.Move.JumpPowerSaved
								if M4.Move.JumpHeightSaved ~= nil then
									bS.JumpHeight = M4.Move.JumpHeightSaved
								end
								M4.Move.JumpPowerSaved = nil
								M4.Move.JumpHeightSaved = nil
							end
							for _, bT in _ip(M4.ModConns) do
								if
									bT
									and (
										_tf(bT) == "RBXScriptConnection"
										or (type(bT) == "table" and type(bT.Disconnect) == "function")
									)
								then
									_pc(function()
										bT:Disconnect()
									end)
								end
							end
							table.clear(M4.ModConns)
						end)
						aW.Helpers = bK
						aW.EspEngine = bL
						aW.WorldEngine = bM
						aW.MoveEngine = bN
						aW.ProtectEngine = bO
						aW.ServerEngine = bP
						aW.AddCustomESP = bL.addCustomTarget
						aW.RemoveCustomESP = bL.removeCustomTarget
						aW.ClearAllESP = bL.clearAll
						aW.RefreshESPTargets = bL.refreshWorldTargets
						aW.CalculateBox = bL.calculateBox
						aW.GetTrackedTargets = bL.listActiveNames
						aW.GetESPOptionDistance = bL.getESPOptionDistance
						aW.SetFullbright = function(bQ)
							aT.Fullbright = bQ == _T
							bM.applyLightingStep()
						end
						aW.SetNoFog = function(bQ)
							aT.NoFog = bQ == _T
							bM.applyLightingStep()
						end
						aW.SetClearWater = bM.applyClearWater
						aW.SetSpectate = bM.setSpectate
						aW.Set3DRendering = bM.set3DRendering
						aW.ApplyFPSCap = bM.applyFPSCap
						aW.RestoreVisuals = function()
							bM.restoreLighting("all")
							bM.applyClearWater(_F)
							bM.applyHideMap(_F)
							bM.applyPotatoMode(_F)
							bM.applyHideOtherPlayers(_F)
							bM.set3DRendering(_F)
							bM.applyFPSCap(_F, 60)
						end
						aW.TeleportTo = bN.teleportTo
						aW.GlideTo = bN.glideTo
						aW.CancelGlide = bN.cancelGlide
						aW.TeleportToPlayer = bN.teleportToPlayer
						aW.TeleportToSpawnIsland = bN.teleportToSpawnIsland
						aW.TeleportToVoidPortal = bN.teleportToVoidPortal
						aW.TeleportToLandmark = bN.teleportToLandmark
						aW.SaveSpot = bN.saveSpot
						aW.TeleportToSavedSpot = bN.teleportToSavedSpot
						aW.ScanWorldLandmarks = bK.scanWorldLandmarks
						aW.SendWebhook = bO.sendWebhook
						aW.PulseAntiAFK = bO.pulseAntiAFK
						aW.InstallAntiKick = bO.installAntiKick
						aW.FetchPublicServers = bP.fetchPublicServers
						aW.HopServer = bP.hopServer
						aW.JoinSelectedServer = bP.joinSelectedBrowserServer
						aW.RejoinSameSpot = bP.rejoinSameSpot
						aW.JoinServerLink = bP.joinServerLink
						aW.CopyJobId = bP.copyJobId
						aW.CopyServerLink = bP.copyServerLink
						function aW.getHudTopbarAndRubble()
							local pg = bm and bm:FindFirstChild("PlayerGui")
							local bQ = pg and pg:FindFirstChild("Topbar") or nil
							local bR = workspace and workspace:FindFirstChild("Rubble") or nil
							return bQ, bR
						end
					end
				end
			end)()
			if type(aO) == "function" then
				aO(aN)
			end
		end
		do
			local aO = (function()
				return function(aP)
					local aQ = aP.Library
					local aR = aP.Window
					local S = aP.S
					local aS = aP.safeCall
					local aT = aP.CLEAN_SLUG
					local aU = aP.RunService
						or (aP.Services and aP.Services.RunService)
						or _pc(function()
							return game:GetService("RunService")
						end) and game:GetService("RunService")
					local aV = {}
					if aU then
						_tin(
							aV,
							aU.Heartbeat:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, aW in _ip(S.StepHooks or {}) do
									if type(aW) == "function" then
										aS("StepHook_" .. _ts(i), aW, dt)
									elseif type(aW) == "table" and type(aW.fn) == "function" then
										aS(aW.name or ("StepHook_" .. _ts(i)), aW.fn, dt)
									end
								end
							end)
						)
						_tin(
							aV,
							aU.RenderStepped:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, aW in _ip(S.RenderHooks or {}) do
									if type(aW) == "function" then
										aS("RenderHook_" .. _ts(i), aW, dt)
									elseif type(aW) == "table" and type(aW.fn) == "function" then
										aS(aW.name or ("RenderHook_" .. _ts(i)), aW.fn, dt)
									end
								end
							end)
						)
					end
					aQ:OnUnload(function()
						S.Unloaded = _T
						for _, c in _ip(aV) do
							if c and c.Disconnect then
								_pc(function()
									c:Disconnect()
								end)
							end
						end
						table.clear(aV)
						for _, fn in _ip(S.UnloadHooks or {}) do
							if type(fn) == "function" then
								_pc(fn)
							end
						end
					end)
					aQ:CreateSettingsTab(aR)
					aQ:TryAutoload("KatalystHub_" .. aT)
				end
			end)()
			if type(aO) == "function" then
				aO(aN)
			end
		end
	end
end
