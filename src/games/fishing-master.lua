return function()
	return function(CTX)
		local j = game:GetService("Players")
		local u = game:GetService("ReplicatedStorage")
		local w = game:GetService("RunService")
		local A = game:GetService("UserInputService")
		local B = game:GetService("TeleportService")
		local C = game:GetService("HttpService")
		local D = game:GetService("VirtualUser")
		local E = game:GetService("VirtualInputManager")
		local F = game:GetService("CoreGui")
		local G = j.LocalPlayer
		local H = CTX.ZeroUI()
		local I = "Fishing_Master"
		local J = {
			["Starter Island"] = "island_starter",
			["Desert Island"] = "island_desert",
			["Snow Island"] = "island_snow",
			["Fossil Island"] = "island_fossil",
		}
		local K =
			{ ["Fish Seller"] = "npc_fish_seller", ["Rod Shop"] = "npc_rod_shop", ["Skill Master"] = "npc_gacha_book" }
		local L = { "Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic", "Divine", "Huge" }
		local M = {
			AutoFish = _F,
			AimAtWater = _F,
			AutoReel = _F,
			AutoFirstPull = _F,
			SkipClick = _F,
			KeepRodOut = _F,
			AutoEquipBestRod = _F,
			AutoCounter = _F,
			CounterDelay = 0.05,
			AutoSkills = _F,
			FinisherOnly = _F,
			SkillInterval = 0.5,
			AutoSell = _F,
			SellEvery = 10,
			SellWhenFull = _F,
			SellAnywhere = _F,
			KeepRarities = { Legendary = _T, Mythic = _T, Divine = _T, Huge = _T },
			SavedSpot = nil,
			StayOnSpot = _F,
			SelectedIsland = "Starter Island",
			SelectedNPC = "Fish Seller",
			AutoBuyRod = _F,
			SelectedRod = "Starter Rod",
			AutoSkillRoll = _F,
			SkillRollAmount = "1x",
			SkillRollDelay = 0.5,
			AutoEquipBooks = _F,
			AutoAuraRoll = _F,
			AuraRollAmount = "1x",
			AutoEquipBestAura = _F,
			SelectedCrate = "Basic Crate",
			CrateAmount = 1,
			CrateDelay = 0.4,
			AutoChest = _F,
			AutoDaily = _F,
			AutoGifts = _F,
			RedeemCodeText = "",
			WalkSpeedEnabled = _F,
			WalkSpeed = 32,
			OrigWalkSpeed = nil,
			InfJump = _F,
			Noclip = _F,
			OrigCollide = {},
			AntiAfk = _F,
			AntiKick = _F,
			HookInstalled = _F,
			CatchAlerts = _F,
			WebhookURL = "",
			WebhookRarities = { Legendary = _T, Mythic = _T, Divine = _T, Huge = _T },
			PlayerESP = _F,
			ESPColor = _cr(0, 210, 255),
			HopMode = "Random",
			FishLanded = 0,
			FishSold = 0,
			CoinsEarned = 0,
			IsFightingFish = _F,
			LastSkillAt = 0,
			LastSellAt = 0,
		}
		local N = {}
		local O = {}
		local P = {}
		local Q = {}
		local function R(T, fn, ...)
			local ok, U = _pc(fn, ...)
			if not ok and not O[T] then
				O[T] = _T
				warn("[KatalystHub:" .. I .. "] " .. _ts(T) .. ": " .. _ts(U))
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
		local function U(V)
			local p = V or G
			return p and p.Character or nil
		end
		local function V(W)
			local X = U(W)
			return X and X:FindFirstChild("HumanoidRootPart") or nil
		end
		local function W(X)
			local Y = U(X)
			return Y and Y:FindFirstChildOfClass("Humanoid") or nil
		end
		local function X(Y)
			for _, Z in _ip(Y) do
				local aa = u
				for ab in string.gmatch(Z, "[^/]+") do
					if aa then
						aa = aa:FindFirstChild(ab)
					end
				end
				if aa and (aa:IsA("RemoteEvent") or aa:IsA("RemoteFunction")) then
					return aa
				end
			end
			for _, Z in _ip(Y) do
				local aa = Z:match("([^/]+)$")
				if aa then
					local ab = u:FindFirstChild(aa, _T)
					if ab and (ab:IsA("RemoteEvent") or ab:IsA("RemoteFunction")) then
						return ab
					end
				end
			end
			return nil
		end
		local function Y(Z, ...)
			local aa = X(Z)
			if not aa then
				return _F, nil
			end
			if aa:IsA("RemoteEvent") then
				local ok = R("Remote:" .. aa.Name, aa.FireServer, aa, ...)
				return ok, nil
			elseif aa:IsA("RemoteFunction") then
				local ab = { ... }
				return R("RemoteFn:" .. aa.Name, function()
					return aa:InvokeServer(table.unpack(ab))
				end)
			end
			return _F, nil
		end
		local function Z(aa, ab, fn)
			T(aa)
			M[aa] = _T
			_tks(function()
				while M[aa] and not H.Unloaded do
					R("Loop:" .. aa, fn)
					_tkw(ab)
				end
			end)
		end
		local function aa()
			if P.SessionStats then
				P.SessionStats:SetText(
					_sf("Fish Landed: %d | Sold: %d | Coins: %d", M.FishLanded, M.FishSold, M.CoinsEarned)
				)
			end
		end
		local function ab(ac, ad)
			R("KeyPress:" .. _ts(ac), function()
				E:SendKeyEvent(_T, ac, _F, game)
				_tkw(ad or 0.04)
				E:SendKeyEvent(_F, ac, _F, game)
			end)
		end
		local function ac()
			R("ClickCenter", function()
				local ad = workspace.CurrentCamera
				local x = ad and _mf(ad.ViewportSize.X * 0.5) or 400
				local y = ad and _mf(ad.ViewportSize.Y * 0.5) or 300
				E:SendMouseButtonEvent(x, y, 0, _T, game, 1)
				_tkw(0.02)
				E:SendMouseButtonEvent(x, y, 0, _F, game, 1)
			end)
		end
		local function ad()
			local ae = U(G)
			if not ae then
				return _F
			end
			for _, af in _ip(ae:GetChildren()) do
				if af:IsA("Tool") and (af.Name:lower():find("rod") or af:GetAttribute("RodId")) then
					return _T
				end
			end
			local bp = G and G:FindFirstChild("Backpack")
			local af = W(G)
			if bp and af then
				for _, ag in _ip(bp:GetChildren()) do
					if ag:IsA("Tool") and (ag.Name:lower():find("rod") or ag:GetAttribute("RodId")) then
						af:EquipTool(ag)
						return _T
					end
				end
			end
			return _F
		end
		local function ae()
			local af = V(G)
			if not af then
				return
			end
			local ag = _RP.new()
			ag.FilterType = Enum.RaycastFilterType.Include
			ag.FilterDescendantsInstances = { workspace.Terrain }
			local ah = nil
			for i = 0, 11 do
				local ai = _mr(i * 30)
				local aj = _vn(math.cos(ai), 0, math.sin(ai))
				local ak = af.Position + aj * 24 + _vn(0, 20, 0)
				local al = workspace:Raycast(ak, _vn(0, -60, 0), ag)
				if al and al.Material == Enum.Material.Water then
					ah = aj
					break
				end
			end
			if ah then
				af.CFrame = _CF.lookAt(af.Position, af.Position + ah)
			end
		end
		local function af()
			if not G then
				return "Idling"
			end
			local ag = G:GetAttribute("FishingState") or G:GetAttribute("State")
			if type(ag) == "string" then
				return ag
			end
			local ah = G:FindFirstChild("PlayerGui")
			if ah then
				if ah:FindFirstChild("FishQTEPrompt", _T) then
					return "Reeling"
				end
				if ah:FindFirstChild("FishCatchResult", _T) then
					return "Caught"
				end
			end
			return "Idling"
		end
		local function ag()
			local ah = G and G:FindFirstChild("PlayerGui")
			if not ah then
				return
			end
			local ai = ah:FindFirstChild("FishQTEPrompt", _T)
			if not ai or (ai:IsA("GuiObject") and not ai.Visible) then
				return
			end
			local aj = { QTE_A = Enum.KeyCode.A, QTE_D = Enum.KeyCode.D, QTE_W = Enum.KeyCode.W }
			for ak, kc in _pr(aj) do
				local al = ai:FindFirstChild(ak, _T)
				if al and al:IsA("GuiObject") and al.Visible then
					_tkd(M.CounterDelay, function()
						if M.AutoCounter and not H.Unloaded then
							ab(kc, 0.05)
						end
					end)
					break
				end
			end
		end
		local function ah(ai)
			if M.FinisherOnly and not ai then
				return
			end
			local aj = os.clock()
			if aj - M.LastSkillAt < M.SkillInterval then
				return
			end
			M.LastSkillAt = aj
			for ak = 1, 4 do
				Y({ "UseSkill", "Fishing/UseSkill", "SkillService/Use" }, ak)
			end
		end
		local function ai(aj)
			local ak = workspace:FindFirstChild("NPCs") or workspace
			for _, al in _ip(ak:GetDescendants()) do
				if
					al:IsA("Model") and (
						al.Name == aj
						or al:GetAttribute("NPCID") == aj
						or al:GetAttribute("npcId") == aj
					)
				then
					return al
				end
			end
			return nil
		end
		local function aj(ak)
			local al = V(G)
			if not al then
				return _F
			end
			local am = ai(ak)
			if am then
				local an = am.PrimaryPart
					or am:FindFirstChild("HumanoidRootPart")
					or am:FindFirstChildWhichIsA("BasePart")
				if an then
					al.CFrame = an.CFrame * _cf(0, 0, -4)
					return _T
				end
			end
			return _F
		end
		local function ak()
			local al = nil
			local am = V(G)
			if not M.SellAnywhere and am then
				al = am.CFrame
				aj("npc_fish_seller")
				_tkw(0.25)
			end
			local ok = Y({ "SellAll", "SellAllAnywhere", "FishSeller/SellAll" })
			if ok then
				M.FishSold += 1
				aa()
			end
			if al and M.StayOnSpot then
				local an = M.SavedSpot or al
				local ao = V(G)
				if ao then
					ao.CFrame = an
				end
			end
		end
		local function al(am, an, ao)
			if not M.CatchAlerts or #M.WebhookURL == 0 then
				return
			end
			if not M.WebhookRarities[an] and an ~= "Huge" then
				return
			end
			local aq = (syn and syn.request) or http_request or request
			if type(aq) ~= "function" then
				return
			end
			R("SendWebhook", function()
				aq({
					Url = M.WebhookURL,
					Method = "POST",
					Headers = { ["Content-Type"] = "application/json" },
					Body = C:JSONEncode({
						embeds = {
							{
								title = "Katalyst | Fishing Master Catch",
								description = _sf("**%s** (%s) — %s", _ts(am), _ts(an), _ts(ao)),
								color = 5814783,
							},
						},
					}),
				})
			end)
		end
		local function am()
			if M.HookInstalled then
				return
			end
			if
				type(hookmetamethod) ~= "function"
				or type(getnamecallmethod) ~= "function"
				or type(newcclosure) ~= "function"
			then
				return
			end
			M.HookInstalled = _T
			R("AntiKickHook", function()
				local an
				an = hookmetamethod(
					game,
					"__namecall",
					newcclosure(function(self, ...)
						if M.AntiKick and not H.Unloaded and self == G and getnamecallmethod() == "Kick" then
							H:Notify({ Title = "Anti Kick", Description = "Blocked a kick", Time = 3 })
							return nil
						end
						return an(self, ...)
					end)
				)
			end)
		end
		local function an()
			for ao, aq in _pr(Q) do
				if aq.Highlight and aq.Highlight.Parent then
					aq.Highlight:Destroy()
				end
				if aq.Billboard and aq.Billboard.Parent then
					aq.Billboard:Destroy()
				end
				Q[ao] = nil
			end
		end
		local function ao()
			if not M.PlayerESP then
				an()
				return
			end
			local aq = V(G)
			for _, ar in _ip(j:GetPlayers()) do
				if ar ~= G then
					local at = ar.Character
					local au = at and at:FindFirstChild("HumanoidRootPart")
					if at and au then
						local av = Q[ar]
						if not av or av.Character ~= at then
							if av then
								if av.Highlight then
									av.Highlight:Destroy()
								end
								if av.Billboard then
									av.Billboard:Destroy()
								end
							end
							local hl = _iw("Highlight")
							hl.Adornee = at
							hl.FillColor = M.ESPColor
							hl.OutlineColor = M.ESPColor
							hl.FillTransparency = 0.75
							hl.Parent = F
							local bb = _iw("BillboardGui")
							bb.Adornee = at:FindFirstChild("Head") or au
							bb.Size = _uo(160, 32)
							bb.StudsOffset = _vn(0, 2.6, 0)
							bb.AlwaysOnTop = _T
							bb.Parent = F
							local aw = _iw("TextLabel")
							aw.Size = _us(1, 1)
							aw.BackgroundTransparency = 1
							aw.TextColor3 = M.ESPColor
							aw.TextStrokeTransparency = 0.3
							aw.Font = Enum.Font.GothamBold
							aw.TextSize = 13
							aw.Parent = bb
							av = { Character = at, Highlight = hl, Billboard = bb, Label = aw }
							Q[ar] = av
						end
						local aw = aq and _mf((au.Position - aq.Position).Magnitude) or 0
						av.Highlight.FillColor = M.ESPColor
						av.Highlight.OutlineColor = M.ESPColor
						av.Label.TextColor3 = M.ESPColor
						av.Label.Text = _sf("%s (%dm)", ar.DisplayName, aw)
					end
				end
			end
		end
		local function aq()
			local ar = U(G)
			if ar then
				for _, p in _ip(ar:GetDescendants()) do
					if p:IsA("BasePart") and M.OrigCollide[p] ~= nil then
						p.CanCollide = M.OrigCollide[p]
					end
				end
			end
			table.clear(M.OrigCollide)
		end
		local ar = {}
		local at = H:CreateWindow({
			Title = "KATALYST",
			SubTitle = "FISHING MASTER",
			ConfigFolder = "KatalystHub_Fishing_Master",
			Width = 740,
			Height = 500,
			Keybind = Enum.KeyCode.RightControl,
		})
		at:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"Clean Luau rewrite over shared KatalystUI module",
				"Auto Fish, Aim At Water, Auto First Pull & Auto Reel",
				"QTE Auto Counter (A/D/W) & Skill Book Finisher timing",
				"Auto Sell, Island Sailing, Rod/Skill/Aura Gacha & Crate opener",
			},
		})
		local au = at:AddCategory("Main")
		local av = au:AddTab("Fishing", "anchor")
		ar.FishingTab = av
		local aw = au:AddTab("Selling & Spots", "coins")
		ar.SellingTab = aw
		local ax = at:AddCategory("Shop & Gacha")
		local ay = ax:AddTab("Rods & Books", "book-open")
		ar.RodsTab = ay
		local az = ax:AddTab("Auras & Crates", "gift")
		ar.GachaTab = az
		local aA = at:AddCategory("Misc")
		local aB = aA:AddTab("Player & Alerts", "settings")
		ar.MiscTab = aB
		do
			local aC = av:AddGroupbox("Auto Fish", "anchor")
			aC:AddToggle("AutoFish", {
				Text = "Auto Fish",
				Description = "Casts, fights and lands fish for you. Stand by the water with your rod out",
				Default = _F,
				Callback = function(aD)
					if aD then
						Z("AutoFish", 0.2, function()
							if M.AutoEquipBestRod then
								Y({ "Equipment/Equip", "EquipBestRod" }, "Rod")
							end
							if M.KeepRodOut then
								ad()
							end
							if M.AimAtWater then
								ae()
							end
							local st = af()
							M.IsFightingFish = (st == "Reeling")
							if st == "Idling" then
								ac()
							elseif st == "Reeling" then
								if M.AutoReel then
									ac()
								end
								if M.AutoCounter then
									ag()
								end
								if M.AutoSkills then
									ah(_F)
								end
							elseif st == "Caught" and M.SkipClick then
								ac()
								M.FishLanded += 1
								aa()
							end
						end)
					else
						M.AutoFish = _F
						M.IsFightingFish = _F
						T("AutoFish")
					end
				end,
			})
			aC:AddToggle("AimAtWater", {
				Text = "Aim At Water",
				Description = "Turns you toward open water when your cast would land on the island",
				Default = _F,
				Callback = function(aD)
					M.AimAtWater = aD
				end,
			})
			aC:AddToggle("AutoReel", {
				Text = "Auto Reel",
				Description = "Clicks for you during the fight as fast as the game counts clicks",
				Default = _F,
				Callback = function(aD)
					M.AutoReel = aD
				end,
			})
			aC:AddToggle("AutoFirstPull", {
				Text = "Auto First Pull",
				Description = "Hits the first pull bar at the top for the x10 hit",
				Default = _F,
				Callback = function(aD)
					M.AutoFirstPull = aD
					if G then
						G:SetAttribute("AutoFirstPull", aD)
					end
				end,
			})
			aC:AddToggle("SkipClick", {
				Text = "Skip Catch Popup",
				Description = "Clicks past the catch popup so you're casting again right away",
				Default = _F,
				Callback = function(aD)
					M.SkipClick = aD
				end,
			})
			aC:AddToggle("KeepRodOut", {
				Text = "Keep Rod Out",
				Description = "Pulls your rod back out if it gets put away",
				Default = _F,
				Callback = function(aD)
					M.KeepRodOut = aD
				end,
			})
			aC:AddToggle("AutoEquipBestRod", {
				Text = "Auto Equip Best Rod",
				Description = "Switches to the best rod you own",
				Default = _F,
				Callback = function(aD)
					M.AutoEquipBestRod = aD
				end,
			})
			P.SessionStats = aC:AddLabel("Fish Landed: 0 | Sold: 0 | Coins: 0")
		end
		do
			local aC = av:AddGroupbox("Fight Helpers", "zap")
			aC:AddToggle("AutoCounter", {
				Text = "Auto Counter",
				Description = "Hits A, D or W when the fish pulls left, right or up",
				Default = _F,
				Callback = function(aD)
					M.AutoCounter = aD
				end,
			})
			aC:AddSlider("CounterDelay", {
				Text = "Counter Delay",
				Description = "Seconds before the counter key is hit",
				Default = 0.05,
				Min = 0,
				Max = 0.5,
				Decimals = 2,
				Suffix = "s",
				Callback = function(aD)
					M.CounterDelay = _tn(aD) or 0.05
				end,
			})
			aC:AddToggle("AutoSkills", {
				Text = "Auto Skills",
				Description = "Uses your skill books during fights",
				Default = _F,
				Callback = function(aD)
					M.AutoSkills = aD
				end,
			})
			aC:AddToggle("FinisherOnly", {
				Text = "Finisher Only",
				Description = "Saves skills for the finisher, where clicks stop hurting the fish",
				Default = _F,
				Callback = function(aD)
					M.FinisherOnly = aD
				end,
			})
			aC:AddSlider("SkillInterval", {
				Text = "Skill Interval",
				Description = "Seconds between rounds of skills",
				Default = 0.5,
				Min = 0.1,
				Max = 5.0,
				Decimals = 1,
				Suffix = "s",
				Callback = function(aD)
					M.SkillInterval = _tn(aD) or 0.5
				end,
			})
		end
		do
			local aC = aw:AddGroupbox("Fish Seller", "dollar-sign")
			aC:AddToggle("AutoSell", {
				Text = "Auto Sell",
				Description = "Sells everything that isn't locked",
				Default = _F,
				Callback = function(aD)
					if aD then
						Z("AutoSell", 1.0, function()
							if M.IsFightingFish then
								return
							end
							local aE = os.clock()
							if aE - M.LastSellAt >= M.SellEvery then
								M.LastSellAt = aE
								ak()
							end
						end)
					else
						M.AutoSell = _F
						T("AutoSell")
					end
				end,
			})
			aC:AddSlider("SellEvery", {
				Text = "Sell Every (sec)",
				Default = 10,
				Min = 2,
				Max = 120,
				Rounding = 0,
				Suffix = "s",
				Callback = function(aD)
					M.SellEvery = _tn(aD) or 10
				end,
			})
			aC:AddToggle("SellWhenFull", {
				Text = "Sell When Full",
				Description = "Sells as soon as your bag fills up",
				Default = _F,
				Callback = function(aD)
					M.SellWhenFull = aD
				end,
			})
			aC:AddToggle("SellAnywhere", {
				Text = "Sell Anywhere",
				Description = "Sells directly without walking to the Fish Seller",
				Default = _F,
				Callback = function(aD)
					M.SellAnywhere = aD
				end,
			})
			aC:AddDropdown("KeepRarities", {
				Text = "Keep Rarities",
				Description = "Fish of these rarities get locked so they never sell",
				Values = L,
				Default = M.KeepRarities,
				Multi = _T,
				Callback = function(aD)
					if type(aD) == "table" then
						M.KeepRarities = aD
					end
				end,
			})
			aC:AddButton({
				Text = "Sell Now",
				Callback = function()
					ak()
				end,
			})
		end
		do
			local aC = aw:AddGroupbox("Fishing Spot & Islands", "compass")
			aC:AddButton({
				Text = "Save Spot",
				Description = "Saves where you're standing and the way you're facing",
				Callback = function()
					local aD = V(G)
					if aD then
						M.SavedSpot = aD.CFrame
						H:Notify({ Title = "Fishing Spot", Description = "Saved spot", Time = 3 })
					end
				end,
			})
			aC:AddButton({
				Text = "Go To Spot",
				Description = "Takes you back to your saved spot",
				Callback = function()
					local aD = V(G)
					if not M.SavedSpot then
						H:Notify({ Title = "Fishing Spot", Description = "Save a spot first", Time = 3 })
						return
					end
					if aD then
						aD.CFrame = M.SavedSpot
					end
				end,
			})
			aC:AddToggle("StayOnSpot", {
				Text = "Stay On Spot",
				Description = "Brings you back to your saved spot after selling or dying",
				Default = _F,
				Callback = function(aD)
					if aD then
						Z("StayOnSpot", 1.0, function()
							if M.SavedSpot and not M.IsFightingFish then
								local aE = V(G)
								if aE and (aE.Position - M.SavedSpot.Position).Magnitude > 18 then
									aE.CFrame = M.SavedSpot
								end
							end
						end)
					else
						M.StayOnSpot = _F
						T("StayOnSpot")
					end
				end,
			})
			aC:AddDropdown("SelectedIsland", {
				Text = "Island",
				Values = { "Starter Island", "Desert Island", "Snow Island", "Fossil Island" },
				Default = "Starter Island",
				Callback = function(aD)
					M.SelectedIsland = aD
				end,
			})
			aC:AddButton({
				Text = "Sail There",
				Description = "Goes to the ferry and sails you over. The island has to be unlocked",
				Callback = function()
					local id = J[M.SelectedIsland] or "island_starter"
					Y({ "Sail", "IslandService/Sail", "Ferry/Sail" }, id)
				end,
			})
			aC:AddDropdown("SelectedNPC", {
				Text = "NPC",
				Values = { "Fish Seller", "Rod Shop", "Skill Master" },
				Default = "Fish Seller",
				Callback = function(aD)
					M.SelectedNPC = aD
				end,
			})
			aC:AddButton({
				Text = "Go To NPC",
				Callback = function()
					local id = K[M.SelectedNPC] or "npc_fish_seller"
					if not aj(id) then
						H:Notify({ Title = "NPC Teleport", Description = "They aren't on this island", Time = 3 })
					end
				end,
			})
		end
		do
			local aC = ay:AddGroupbox("Rod Shop", "shopping-cart")
			aC:AddDropdown("SelectedRod", {
				Text = "Rod",
				Values = { "Starter Rod", "Wood Rod", "Iron Rod", "Golden Rod", "Crystal Rod", "Obsidian Rod", "Divine Rod" },
				Default = "Starter Rod",
				Callback = function(aD)
					M.SelectedRod = aD
				end,
			})
			aC:AddButton({
				Text = "Buy Selected Rod",
				Description = "Buys the rod picked above",
				Callback = function()
					Y({ "BuyRod", "PurchaseRod", "RodShop/Buy" }, M.SelectedRod)
				end,
			})
			aC:AddToggle("AutoBuyRod", {
				Text = "Auto Buy Rods",
				Description = "Every rod from the island shops, cheapest first",
				Default = _F,
				Callback = function(aD)
					if aD then
						Z("AutoBuyRod", 3.0, function()
							Y({ "BuyRod", "PurchaseRod" }, M.SelectedRod)
						end)
					else
						M.AutoBuyRod = _F
						T("AutoBuyRod")
					end
				end,
			})
			aC:AddButton({
				Text = "Equip Best Rod",
				Callback = function()
					Y({ "Equipment/Equip", "EquipBestRod" }, "Rod")
				end,
			})
		end
		do
			local aC = ay:AddGroupbox("Skill Master", "book-open")
			aC:AddDropdown("SkillRollAmount", {
				Text = "Roll Amount",
				Values = { "1x", "10x" },
				Default = "1x",
				Callback = function(aD)
					M.SkillRollAmount = aD
				end,
			})
			aC:AddSlider("SkillRollDelay", {
				Text = "Roll Delay",
				Description = "Seconds between rolls",
				Default = 0.5,
				Min = 0.1,
				Max = 5.0,
				Decimals = 1,
				Suffix = "s",
				Callback = function(aD)
					M.SkillRollDelay = _tn(aD) or 0.5
				end,
			})
			aC:AddToggle("AutoSkillRoll", {
				Text = "Auto Roll Skills",
				Description = "Rolls skill books with coins while you can pay",
				Default = _F,
				Callback = function(aD)
					if aD then
						Z("AutoSkillRoll", 0.1, function()
							local aE = M.SkillRollAmount == "10x" and 10 or 1
							Y({ "SkillGacha/Pull", "SkillRoll" }, "Coin", aE)
							_tkw(M.SkillRollDelay)
						end)
					else
						M.AutoSkillRoll = _F
						T("AutoSkillRoll")
					end
				end,
			})
			aC:AddButton({
				Text = "Roll Skills Once",
				Callback = function()
					local aD = M.SkillRollAmount == "10x" and 10 or 1
					Y({ "SkillGacha/Pull", "SkillRoll" }, "Coin", aD)
				end,
			})
			aC:AddButton({
				Text = "Check Skill Price",
				Callback = function()
					local ok, aD = Y({ "SkillGacha/GetQuote", "SkillQuote" }, M.SkillRollAmount == "10x" and 10 or 1)
					if ok and aD ~= nil then
						H:Notify({ Title = "Skill Master", Description = "Roll quote: " .. _ts(aD), Time = 4 })
					end
				end,
			})
			aC:AddToggle("AutoEquipBooks", {
				Text = "Auto Equip Books",
				Description = "Puts your best spare books into empty skill slots",
				Default = _F,
				Callback = function(aD)
					if aD then
						Z("AutoEquipBooks", 3.0, function()
							Y({ "EquipBook", "Equipment/Equip" }, "BestBooks")
						end)
					else
						M.AutoEquipBooks = _F
						T("AutoEquipBooks")
					end
				end,
			})
			aC:AddButton({
				Text = "Equip Best Books",
				Callback = function()
					Y({ "EquipBook", "Equipment/Equip" }, "BestBooks")
				end,
			})
		end
		do
			local aC = az:AddGroupbox("Aura Gacha & Crates", "sparkles")
			aC:AddDropdown("AuraRollAmount", {
				Text = "Aura Rolls",
				Values = { "1x", "10x" },
				Default = "1x",
				Callback = function(aD)
					M.AuraRollAmount = aD
				end,
			})
			aC:AddToggle("AutoAuraRoll", {
				Text = "Auto Roll Auras",
				Description = "Rolls auras while you have gems",
				Default = _F,
				Callback = function(aD)
					if aD then
						Z("AutoAuraRoll", 0.6, function()
							local aE = M.AuraRollAmount == "10x" and 10 or 1
							Y({ "AuraRoll", "AuraGacha/Pull" }, aE)
						end)
					else
						M.AutoAuraRoll = _F
						T("AutoAuraRoll")
					end
				end,
			})
			aC:AddButton({
				Text = "Roll Aura Once",
				Callback = function()
					local aD = M.AuraRollAmount == "10x" and 10 or 1
					Y({ "AuraRoll", "AuraGacha/Pull" }, aD)
				end,
			})
			aC:AddToggle("AutoEquipBestAura", {
				Text = "Auto Equip Best Aura",
				Description = "Wears the rarest aura you own",
				Default = _F,
				Callback = function(aD)
					if aD then
						Z("AutoEquipBestAura", 3.0, function()
							Y({ "AuraEquip", "Equipment/Equip" }, "BestAura")
						end)
					else
						M.AutoEquipBestAura = _F
						T("AutoEquipBestAura")
					end
				end,
			})
			aC:AddDivider()
			aC:AddInput("SelectedCrate", {
				Text = "Crate ID",
				Default = "Basic Crate",
				Callback = function(aD)
					if #aD > 0 then
						M.SelectedCrate = aD
					end
				end,
			})
			aC:AddSlider("CrateAmount", {
				Text = "Chests at Once",
				Default = 1,
				Min = 1,
				Max = 10,
				Rounding = 0,
				Callback = function(aD)
					M.CrateAmount = _tn(aD) or 1
				end,
			})
			aC:AddToggle("AutoChest", {
				Text = "Auto Open Chests",
				Description = "Keeps opening the chest and stops when you run out",
				Default = _F,
				Callback = function(aD)
					if aD then
						Z("AutoChest", 0.5, function()
							Y({ "CrateService/Open", "OpenChest" }, M.SelectedCrate, M.CrateAmount)
						end)
					else
						M.AutoChest = _F
						T("AutoChest")
					end
				end,
			})
			aC:AddButton({
				Text = "Open Once",
				Callback = function()
					Y({ "CrateService/Open", "OpenChest" }, M.SelectedCrate, M.CrateAmount)
				end,
			})
		end
		do
			local aC = az:AddGroupbox("Rewards & Codes", "gift")
			aC:AddToggle("AutoDaily", {
				Text = "Auto Daily Reward",
				Description = "Claims your daily reward whenever it's ready",
				Default = _F,
				Callback = function(aD)
					if aD then
						Z("AutoDaily", 10.0, function()
							Y({ "DailyReward/Claim", "Daily" })
						end)
					else
						M.AutoDaily = _F
						T("AutoDaily")
					end
				end,
			})
			aC:AddToggle("AutoGifts", {
				Text = "Auto Claim Gifts",
				Description = "Collects gifts other players send you",
				Default = _F,
				Callback = function(aD)
					if aD then
						Z("AutoGifts", 5.0, function()
							Y({ "GiftService/ClaimAll", "Gifts" })
						end)
					else
						M.AutoGifts = _F
						T("AutoGifts")
					end
				end,
			})
			aC:AddButton({
				Text = "Claim Group Reward",
				Callback = function()
					Y({ "GroupReward/Claim", "Group" })
				end,
			})
			aC:AddInput("RedeemCodeText", {
				Text = "Social Code",
				Default = "",
				Placeholder = "Type a code from the game's socials",
				Callback = function(aD)
					M.RedeemCodeText = _ts(aD or "")
				end,
			})
			aC:AddButton({
				Text = "Redeem Code",
				Callback = function()
					if #M.RedeemCodeText > 0 then
						Y({ "RedeemCode", "Redeem" }, M.RedeemCodeText)
					else
						H:Notify({ Title = "Redeem", Description = "Type a code first", Time = 3 })
					end
				end,
			})
		end
		do
			local aC = aB:AddGroupbox("Movement & Protection", "footprints")
			aC:AddToggle("WalkSpeedEnabled", {
				Text = "Walk Speed",
				Description = "Walk faster. Pauses while you're fighting a fish",
				Default = _F,
				Callback = function(aD)
					M.WalkSpeedEnabled = aD
					local aE = W(G)
					if aD and aE then
						if M.OrigWalkSpeed == nil then
							M.OrigWalkSpeed = aE.WalkSpeed
						end
					elseif not aD and aE and M.OrigWalkSpeed ~= nil then
						aE.WalkSpeed = M.OrigWalkSpeed
						M.OrigWalkSpeed = nil
					end
				end,
			})
			aC:AddSlider("WalkSpeed", {
				Text = "Walk Speed Value",
				Default = 32,
				Min = 16,
				Max = 120,
				Rounding = 0,
				Callback = function(aD)
					M.WalkSpeed = _tn(aD) or 32
				end,
			})
			aC:AddToggle("InfJump", {
				Text = "Infinite Jump",
				Description = "Jump again while you're in the air",
				Default = _F,
				Callback = function(aD)
					M.InfJump = aD
				end,
			})
			aC:AddToggle("Noclip", {
				Text = "Noclip",
				Description = "Walk through walls and rocks",
				Default = _F,
				Callback = function(aD)
					M.Noclip = aD
					if not aD then
						aq()
					end
				end,
			})
			aC:AddToggle("AntiAfk", {
				Text = "Anti AFK",
				Default = _F,
				Callback = function(aD)
					M.AntiAfk = aD
					T("AntiAfk")
					if aD and G and G.Idled then
						N.AntiAfk = G.Idled:Connect(function()
							R("AntiAfk", function()
								D:CaptureController()
								D:ClickButton2(_v2(0, 0))
							end)
						end)
					end
				end,
			})
			aC:AddToggle("AntiKick", {
				Text = "Anti Kick",
				Description = "Blocks kicks the game does on your side",
				Default = _F,
				Callback = function(aD)
					M.AntiKick = aD
					if aD then
						am()
					end
				end,
			})
		end
		do
			local aC = aB:AddGroupbox("Webhooks, ESP & Server", "bell")
			aC:AddToggle("CatchAlerts", {
				Text = "Catch Alerts (Webhook)",
				Description = "Posts your good catches to the webhook below",
				Default = _F,
				Callback = function(aD)
					M.CatchAlerts = aD
				end,
			})
			aC:AddInput("WebhookURL", {
				Text = "Webhook URL",
				Default = "",
				Placeholder = "https://discord.com/api/webhooks/...",
				Callback = function(aD)
					M.WebhookURL = _ts(aD or "")
				end,
			})
			aC:AddDropdown("WebhookRarities", {
				Text = "Webhook Rarities",
				Values = L,
				Default = M.WebhookRarities,
				Multi = _T,
				Callback = function(aD)
					if type(aD) == "table" then
						M.WebhookRarities = aD
					end
				end,
			})
			aC:AddButton({
				Text = "Send Test Webhook",
				Callback = function()
					local aD = M.CatchAlerts
					M.CatchAlerts = _T
					al("Test Leviathan", "Huge", "999.9 kg")
					M.CatchAlerts = aD
				end,
			})
			aC:AddToggle("PlayerESP", {
				Text = "Player ESP",
				Default = _F,
				Callback = function(aD)
					M.PlayerESP = aD
					if not aD then
						an()
					end
				end,
			})
			aC:AddColorPicker("ESPColor", {
				Text = "ESP Color",
				Default = M.ESPColor,
				Callback = function(c)
					M.ESPColor = c
				end,
			})
			aC:AddDropdown("HopMode", {
				Text = "Hop To",
				Values = { "Random", "Smallest", "Fullest", "Lowest Ping" },
				Default = "Random",
				Callback = function(aD)
					M.HopMode = aD
				end,
			})
			aC:AddButton({
				Text = "Rejoin Server",
				Callback = function()
					R("Rejoin", function()
						B:TeleportToPlaceInstance(game.PlaceId, game.JobId, G)
					end)
				end,
			})
			aC:AddButton({
				Text = "Server Hop",
				Callback = function()
					R("ServerHop", function()
						local aD = M.HopMode == "Smallest" and "Asc" or "Desc"
						local aE = _sf(
							"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
							game.PlaceId,
							aD
						)
						local ok, aF = _pc(game.HttpGet, game, aE)
						if ok and type(aF) == "string" then
							local aG = C:JSONDecode(aF)
							for _, aH in _ip((type(aG) == "table" and aG.data) or {}) do
								if aH.id ~= game.JobId and (aH.playing or 0) < (aH.maxPlayers or 100) then
									B:TeleportToPlaceInstance(game.PlaceId, aH.id, G)
									return
								end
							end
						end
						H:Notify({ Title = "Server Hop", Description = "No other open server found", Time = 4 })
					end)
				end,
			})
		end
		N.Heartbeat = w.Heartbeat:Connect(function()
			if H.Unloaded then
				return
			end
			local aC = W(G)
			if M.WalkSpeedEnabled and aC and not M.IsFightingFish then
				aC.WalkSpeed = M.WalkSpeed
			end
			if M.Noclip then
				local aD = U(G)
				if aD then
					for _, p in _ip(aD:GetDescendants()) do
						if p:IsA("BasePart") then
							if M.OrigCollide[p] == nil then
								M.OrigCollide[p] = p.CanCollide
							end
							p.CanCollide = _F
						end
					end
				end
			end
			R("PlayerESP", ao)
		end)
		N.InfJump = A.JumpRequest:Connect(function()
			if H.Unloaded or not M.InfJump then
				return
			end
			local aC = W(G)
			if aC then
				aC:ChangeState(Enum.HumanoidStateType.Jumping)
			end
		end)
		H:OnUnload(function()
			for k in _pr(M) do
				if type(M[k]) == "boolean" then
					M[k] = _F
				end
			end
			for aC in _pr(N) do
				T(aC)
			end
			an()
			aq()
			local aC = W(G)
			if aC and M.OrigWalkSpeed ~= nil then
				aC.WalkSpeed = M.OrigWalkSpeed
				M.OrigWalkSpeed = nil
			end
		end)
		local S =
			{ Unloaded = _F, Connections = N, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = M }
		local function aC(aD, aE)
			if type(M) == "table" and M[aD] ~= nil then
				return M[aD]
			end
			local aF = H and H.Flags or {}
			if aF[aD] ~= nil then
				return aF[aD]
			end
			local aG = H and H.Options and H.Options[aD]
			if type(aG) == "table" and aG.Value ~= nil then
				return aG.Value
			end
			return aE
		end
		local aD = {
			CLEAN_SLUG = I,
			Library = H,
			Window = at,
			Tabs = ar,
			S = S,
			safeCall = R,
			getFlag = aC,
			Players = j,
			ReplicatedStorage = u,
			RunService = w,
			UserInputService = A,
			TeleportService = B,
			HttpService = C,
			VirtualUser = D,
			VirtualInputManager = E,
			CoreGui = F,
			LocalPlayer = G,
			ISLANDS = J,
			NPCS = K,
			RARITIES = L,
			State = M,
			Connections = N,
			WarnedTags = O,
			Labels = P,
			ESPObjects = Q,
			clearConnection = T,
			getCharacter = U,
			getRoot = V,
			getHumanoid = W,
			findRemoteByPaths = X,
			fireCandidates = Y,
			startWorkerLoop = Z,
			updateStatsLabel = aa,
			pressKey = ab,
			clickCenter = ac,
			equipRodFromBackpack = ad,
			aimTowardOpenWater = ae,
			getFishingState = af,
			handleFishingQTE = ag,
			useRodSkills = ah,
			findNPCModel = ai,
			teleportToNPC = aj,
			performSell = ak,
			sendCatchWebhook = al,
			installAntiKick = am,
			clearPlayerESP = an,
			updatePlayerESP = ao,
			restoreNoclip = aq,
			MainCategory = au,
			FishingTab = av,
			SellingTab = aw,
			ShopCategory = ax,
			RodsTab = ay,
			GachaTab = az,
			MiscCategory = aA,
			MiscTab = aB,
		}
		do
			local aE = (function()
				return function(aF)
					local aG = aF.Library
					local aH = aF.Window
					local aI = aF.Tabs or {}
					local S = aF.S or {}
					local aJ = aF.State or {}
					local aK = aF.Connections or {}
					local aL = aF.Labels or {}
					local aM = aF.ESPObjects or {}
					local aN = aF.ISLANDS
						or {
							["Starter Island"] = "island_starter",
							["Desert Island"] = "island_desert",
							["Snow Island"] = "island_snow",
							["Fossil Island"] = "island_fossil",
						}
					local aO = aF.NPCS
						or {
							["Fish Seller"] = "npc_fish_seller",
							["Rod Shop"] = "npc_rod_shop",
							["Skill Master"] = "npc_gacha_book",
						}
					local aP = aF.RARITIES
						or { "Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic", "Divine", "Huge" }
					local aQ = aF.CLEAN_SLUG or "Fishing_Master"
					local aR = aF.safeCall
						or function(aS, fn, ...)
							local ok, aT = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:" .. _ts(aQ) .. "] " .. _ts(aS) .. ": " .. _ts(aT))
							end
							return ok, aT
						end
					local aS = aF.getFlag
						or function(aT, aU)
							if type(aJ) == "table" and aJ[aT] ~= nil then
								return aJ[aT]
							end
							local aV = aG and aG.Flags or {}
							if aV[aT] ~= nil then
								return aV[aT]
							end
							local aW = aG and aG.Options or {}
							local aX = aW[aT]
							if type(aX) == "table" and aX.Value ~= nil then
								return aX.Value
							end
							return aU
						end
					local aT = aF.clearConnection
						or function(aU)
							local aV = aK[aU]
							if aV then
								if
									_tf(aV) == "RBXScriptConnection"
									or (type(aV) == "table" and type(aV.Disconnect) == "function")
								then
									_pc(function()
										aV:Disconnect()
									end)
								end
								aK[aU] = nil
							end
						end
					local aU = aF.Players or game:GetService("Players")
					local aV = aF.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local aW = aF.RunService or game:GetService("RunService")
					local aX = aF.UserInputService or game:GetService("UserInputService")
					local aY = aF.TeleportService or game:GetService("TeleportService")
					local aZ = aF.HttpService or game:GetService("HttpService")
					local a0 = aF.VirtualUser or game:GetService("VirtualUser")
					local a1 = aF.VirtualInputManager or game:GetService("VirtualInputManager")
					local a2 = aF.CoreGui or game:GetService("CoreGui")
					local a3 = aF.LocalPlayer or (aU and aU.LocalPlayer)
					local a4 = aF.getCharacter or function(a5)
						local p = a5 or a3
						return p and p.Character or nil
					end
					local a5 = aF.getRoot
						or function(a6)
							local a7 = a4(a6)
							return a7 and a7:FindFirstChild("HumanoidRootPart") or nil
						end
					local a6 = aF.getHumanoid
						or function(a7)
							local a8 = a4(a7)
							return a8 and a8:FindFirstChildOfClass("Humanoid") or nil
						end
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					S.Hooks = S.Hooks or {}
					S.Remotes = S.Remotes or {}
					S.Data = S.Data or {}
					S.Framework = S.Framework or {}
					local a7 = aF.HooksExt or {}
					local a8 = aF.RemotesExt or {}
					local a9 = aF.DataExt or {}
					local a_ = aF.FrameworkExt or {}
					local ba = aF.Exec or {}
					aF.HooksExt = a7
					aF.Hooks = aF.Hooks or a7
					aF.RemotesExt = a8
					aF.Remotes = aF.Remotes or a8
					aF.DataExt = a9
					aF.FrameworkExt = a_
					aF.Exec = ba
					local bc
					local bd
					local be
					local bf
					local bh
					local bi
					local bj
					local bk
					local bl
					do
						bc = function()
							local gg = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(gg) == "function" then
								local ok, bm = _pc(gg)
								if ok and type(bm) == "table" then
									return bm
								end
							end
							return type(aF.genv) == "table" and aF.genv or nil
						end
						local bm = bc()
						bd = function(bn)
							if type(ba) == "table" and _rg(ba, bn) ~= nil then
								return _rg(ba, bn)
							end
							if type(bm) == "table" then
								local gv = _rg(bm, bn)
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
						local function bn(bo)
							if type(debug) == "table" then
								local dv = _rg(debug, bo)
								if dv ~= nil then
									return dv
								end
							end
							return bd(bo)
						end
						local bo = {
							"hookmetamethod",
							"hookfunction",
							"replaceclosure",
							"detourfunction",
							"getgc",
							"filtergc",
							"getconnections",
							"newcclosure",
							"checkcaller",
							"islclosure",
							"iscclosure",
							"getnamecallmethod",
							"getrawmetatable",
							"setreadonly",
							"isreadonly",
							"getnilinstances",
							"fireproximityprompt",
							"firetouchinterest",
							"fireclickdetector",
							"firesignal",
							"replicatesignal",
							"getthreadidentity",
							"setthreadidentity",
							"setthreadcontext",
							"getcallingscript",
							"getscriptclosure",
							"cloneref",
							"clonereference",
							"gethui",
							"request",
							"http_request",
							"queue_on_teleport",
							"queueonteleport",
							"setclipboard",
							"toclipboard",
							"setfpscap",
							"loadstring",
							"getfenv",
							"setfenv",
							"writefile",
							"readfile",
							"isfile",
							"delfile",
							"makefolder",
							"isfolder",
							"listfiles",
							"getcustomasset",
							"identifyexecutor",
							"getexecutorname",
						}
						for _, bq in _ip(bo) do
							if _rg(ba, bq) == nil then
								local br = bd(bq)
								if br ~= nil then
									ba[bq] = br
								end
							end
						end
						if _rg(ba, "hookfunction") == nil then
							ba.hookfunction = _rg(ba, "replaceclosure") or _rg(ba, "detourfunction")
						end
						if _rg(ba, "cloneref") == nil then
							ba.cloneref = _rg(ba, "clonereference") or function(bq)
								return bq
							end
						end
						if _rg(ba, "newcclosure") == nil then
							ba.newcclosure = function(fn)
								return fn
							end
						end
						if _rg(ba, "checkcaller") == nil then
							ba.checkcaller = function()
								return _F
							end
						end
						if _rg(ba, "setthreadidentity") == nil then
							ba.setthreadidentity = _rg(ba, "setthreadcontext")
						end
						if _rg(ba, "queue_on_teleport") == nil then
							ba.queue_on_teleport = _rg(ba, "queueonteleport")
						end
						if _rg(ba, "setclipboard") == nil then
							ba.setclipboard = _rg(ba, "toclipboard")
						end
						if _rg(ba, "request") == nil then
							local bq = _rg(_G, "syn") or (type(bm) == "table" and _rg(bm, "syn"))
							ba.request = (type(bq) == "table" and _rg(bq, "request")) or _rg(ba, "http_request")
						end
						if _rg(ba, "getconstants") == nil then
							ba.getconstants = bn("getconstants")
						end
						if _rg(ba, "getinfo") == nil then
							ba.getinfo = bn("getinfo")
						end
						be = function(bq)
							if _tf(bq) ~= "Instance" then
								return bq
							end
							local fn = _rg(ba, "cloneref")
							if type(fn) == "function" then
								local ok, br = _pc(fn, bq)
								if ok and _tf(br) == "Instance" then
									return br
								end
							end
							return bq
						end
						bf = function(bq)
							if not game or type(game.GetService) ~= "function" then
								return nil
							end
							local ok, br = _pc(game.GetService, game, bq)
							if ok and br ~= nil then
								return be(br)
							end
							return nil
						end
						bh = function()
							if type(os) == "table" and type(os.clock) == "function" then
								return os.clock()
							end
							return tick()
						end
						bi = function(bq, br)
							task.defer(function()
								_pc(function()
									if aG and type(aG.Notify) == "function" then
										aG:Notify({
											Title = "Fishing Masters",
											Description = _ts(bq or ""),
											Duration = _tn(br) or 3,
											Time = _tn(br) or 3,
										})
									end
								end)
							end)
						end
						bj = function(bq, br, bs)
							_pc(function()
								if aG and type(aG.Notify) == "function" then
									aG:Notify({
										Title = "Katalyst",
										Description = _ts(bq or ""),
										Duration = _tn(br) or 3,
										Time = _tn(br) or 3,
										Type = bs,
									})
								end
							end)
						end
						bk = function(bq)
							if not aG or type(bq) ~= "string" or bq == "" then
								return _F
							end
							local br = aG.Options
							local bs = aG.Toggles
							local bt = aG.Flags
							local bu = (type(br) ~= "table") or (br[bq] == nil)
							local bw = (type(bs) ~= "table") or (bs[bq] == nil)
							local bx = (type(bt) ~= "table") or (bt[bq] == nil)
							return bu and bw and bx
						end
						bl = function(bq)
							if bq ~= nil then
								_tin(S.TempConnections, bq)
							end
							return bq
						end
					end
					local bm = bf("TweenService")
					local bn = bf("TextService")
					local bo = bf("LogService")
					local bq = bf("ScriptContext")
					local br = bf("StarterPlayer")
					local bs = bf("GuiService")
					local bt = bf("CaptureService")
					local bu = bf("Stats")
					S.Hooks.Originals = S.Hooks.Originals or {}
					S.Hooks.Installed = S.Hooks.Installed or {}
					S.Hooks.DisabledConnections = S.Hooks.DisabledConnections or {}
					S.Hooks.TrafficLog = S.Hooks.TrafficLog or {}
					S.Hooks.MaxTrafficLog = S.Hooks.MaxTrafficLog or 200
					S.Hooks.FirstPullThreshold = S.Hooks.FirstPullThreshold or 0.84
					S.Hooks.PrevFirstPullProgress = S.Hooks.PrevFirstPullProgress or 0
					S.Hooks.FirstPullTriggered = S.Hooks.FirstPullTriggered or _F
					S.Hooks.LastWatchdogVal = S.Hooks.LastWatchdogVal or 0
					S.Hooks.BusyAction = _F
					S.Hooks.LastRodAttempt = S.Hooks.LastRodAttempt or {}
					S.Hooks.SessionStartedAt = S.Hooks.SessionStartedAt or bh()
					S.Remotes.Cache = S.Remotes.Cache or {}
					S.Remotes.Wrapped = S.Remotes.Wrapped or {}
					S.Remotes.Modules = S.Remotes.Modules or {}
					S.Remotes.ModuleLoaded = S.Remotes.ModuleLoaded or {}
					S.Remotes.Controllers = S.Remotes.Controllers or {}
					S.Framework.UserScripts = S.Framework.UserScripts or {}
					S.Framework.ScriptSeq = S.Framework.ScriptSeq or 0
					S.Framework.DebounceMap = S.Framework.DebounceMap or {}
					S.Framework.SeenAnnouncements = S.Framework.SeenAnnouncements or {}
					S.Framework.CachedImages = S.Framework.CachedImages or {}
					S.Framework.ImageLocks = S.Framework.ImageLocks or {}
					S.Framework.CustomFonts = S.Framework.CustomFonts or {}
					S.Framework.FontRegistry = S.Framework.FontRegistry or {}
					S.Framework.DimTargets = S.Framework.DimTargets or {}
					S.Framework.DimGui = S.Framework.DimGui or nil
					S.Framework.FreezeActive = _F
					S.Framework.WalkSpeedActive = _F
					S.Framework.NoclipActive = _F
					local bw = {
						Common = 1,
						Uncommon = 2,
						Rare = 3,
						Epic = 4,
						Legendary = 5,
						Mythic = 6,
						Divine = 7,
						Huge = 8,
						Secret = 9,
						Exotic = 10,
					}
					local bx = {
						{ id = "Starter Rod", name = "Starter Rod", price = 0, island = "island_starter", rarity = "Common" },
						{ id = "Wood Rod", name = "Wood Rod", price = 250, island = "island_starter", rarity = "Common" },
						{ id = "Iron Rod", name = "Iron Rod", price = 1500, island = "island_starter", rarity = "Uncommon" },
						{ id = "Golden Rod", name = "Golden Rod", price = 12000, island = "island_desert", rarity = "Rare" },
						{ id = "Crystal Rod", name = "Crystal Rod", price = 75000, island = "island_snow", rarity = "Epic" },
						{ id = "Obsidian Rod", name = "Obsidian Rod", price = 350000, island = "island_fossil", rarity = "Legendary" },
						{ id = "Divine Rod", name = "Divine Rod", price = 1500000, island = "island_fossil", rarity = "Mythic" },
					}
					local by = {
						SellAll = {
							"SellAll",
							"FishSeller/SellAll",
							"Remotes/SellAll",
							"Events/SellAll",
							"Networking/SellAll",
						},
						SellAnywhere = {
							"SellAnywhere",
							"SellAllAnywhere",
							"FishSeller/SellAnywhere",
							"FishSeller/SellAll",
						},
						BuyRod = { "BuyRod", "PurchaseRod", "RodShop/Buy", "Shop/BuyRod" },
						Equip = { "Equipment/Equip", "Equip", "EquipBestRod", "RodService/Equip" },
						EquipBook = { "EquipBook", "SkillService/EquipBook", "Equipment/EquipBook", "Equipment/Equip" },
						AuraEquip = { "AuraEquip", "Equipment/EquipAura", "Equipment/Equip" },
						AuraRoll = { "AuraRoll", "AuraGacha/Pull", "Gacha/AuraRoll" },
						SkillRoll = { "SkillGacha/Pull", "SkillRoll", "Gacha/SkillRoll" },
						SkillQuote = { "SkillGacha/GetQuote", "SkillQuote", "Gacha/SkillQuote" },
						OpenChest = { "CrateService/Open", "OpenChest", "Crate/Open", "Chest/Open" },
						Daily = { "DailyReward/Claim", "Daily", "Rewards/Daily" },
						Gifts = { "GiftService/ClaimAll", "Gifts", "Rewards/ClaimGifts" },
						Group = { "GroupReward/Claim", "Group", "Rewards/Group" },
						Redeem = { "RedeemCode", "Redeem", "CodeService/Redeem" },
						Sail = { "Sail", "IslandService/Sail", "Ferry/Sail", "Boat/Sail" },
						Spawn = { "Spawn", "Boat/Spawn", "Ferry/Spawn", "Fishing/Spawn" },
						UseSkill = { "UseSkill", "Fishing/UseSkill", "SkillService/Use", "Combat/UseSkill" },
						FirstPull = { "FirstPull", "Fishing/FirstPull", "FishingService/FirstPull", "Fishing/PullHit" },
						Cast = { "Cast", "Fishing/Cast", "FishingService/Cast", "Rod/Cast" },
						Reel = { "Reel", "Fishing/Reel", "FishingService/Reel", "Fishing/Click" },
						CounterQTE = { "CounterQTE", "Fishing/Counter", "Fishing/QTE", "QTE/Hit" },
					}
					do
						local bz = newproxy and newproxy(_F) or { __sentinel = "loading" }
						local bA = newproxy and newproxy(_F) or { __sentinel = "nil" }
						local function bB(bC)
							if _tf(bC) ~= "Instance" then
								return _F
							end
							return bC:IsA("RemoteEvent")
								or bC:IsA("RemoteFunction")
								or bC:IsA("UnreliableRemoteEvent")
								or bC:IsA("BindableEvent")
								or bC:IsA("BindableFunction")
						end
						local function bC(bD)
							if type(bD) == "string" then
								bD = { bD }
							end
							if type(bD) ~= "table" then
								return nil
							end
							local bE = { aV, workspace }
							if a3 then
								local bF = a3:FindFirstChild("PlayerGui")
								if bF then
									_tin(bE, bF)
								end
								local bG = a3:FindFirstChild("PlayerScripts")
								if bG then
									_tin(bE, bG)
								end
							end
							for _, bF in _ip(bD) do
								if type(bF) == "string" and bF ~= "" then
									for _, bG in _ip(bE) do
										if bG then
											local bH = bG
											for bI in string.gmatch(bF, "[^/]+") do
												if bH then
													bH = bH:FindFirstChild(bI)
												end
											end
											if bB(bH) then
												return bH
											end
										end
									end
								end
							end
							for _, bF in _ip(bD) do
								if type(bF) == "string" and bF ~= "" then
									local bG = bF:match("([^/]+)$")
									if bG then
										local bH = aV and aV:FindFirstChild(bG, _T)
										if bB(bH) then
											return bH
										end
									end
								end
							end
							return nil
						end
						local function bD(bE)
							if type(bE) == "string" then
								local bF = S.Remotes.Cache[bE]
								if _tf(bF) == "Instance" and bF.Parent then
									return bF
								end
								local bG = by[bE] or { bE }
								local bH = bC(bG)
								if bH then
									S.Remotes.Cache[bE] = bH
									return bH
								end
								if type(aF.findRemoteByPaths) == "function" then
									local bI = aF.findRemoteByPaths(bG)
									if bI then
										S.Remotes.Cache[bE] = bI
										return bI
									end
								end
								return nil
							elseif type(bE) == "table" then
								return bC(bE)
							end
							return nil
						end
						local function bE(bF, ...)
							if not bF or _tf(bF) ~= "Instance" then
								return _F, nil
							end
							local bG = table.pack(...)
							if bF:IsA("RemoteEvent") or bF:IsA("UnreliableRemoteEvent") then
								local ok, bH = _pc(function()
									bF:FireServer(table.unpack(bG, 1, bG.n))
								end)
								if not ok then
									return _F, bH
								end
								return _T, nil
							elseif bF:IsA("RemoteFunction") then
								local ok, bH = _pc(function()
									return table.pack(bF:InvokeServer(table.unpack(bG, 1, bG.n)))
								end)
								if not ok then
									return _F, bH
								end
								return _T, table.unpack(bH, 1, bH.n)
							elseif bF:IsA("BindableEvent") then
								local ok, bH = _pc(function()
									bF:Fire(table.unpack(bG, 1, bG.n))
								end)
								return ok, bH
							elseif bF:IsA("BindableFunction") then
								local ok, bH = _pc(function()
									return table.pack(bF:Invoke(table.unpack(bG, 1, bG.n)))
								end)
								if not ok then
									return _F, bH
								end
								return _T, table.unpack(bH, 1, bH.n)
							end
							return _F, nil
						end
						local function bF(bG, bH)
							if S.Remotes.Wrapped[bG] then
								return S.Remotes.Wrapped[bG]
							end
							if bH then
								by[bG] = bH
							end
							local bI = { Name = bG, Calls = 0, LastCallAt = 0 }
							function bI:Resolve()
								return bD(bG)
							end
							function bI:Fire(...)
								self.Calls += 1
								self.LastCallAt = bh()
								local bJ = bD(bG)
								if not bJ then
									return nil
								end
								local bK = table.pack(bE(bJ, ...))
								if not bK[1] then
									return nil
								end
								return table.unpack(bK, 2, bK.n)
							end
							function bI:FirePacked(...)
								self.Calls += 1
								self.LastCallAt = bh()
								local bJ = bD(bG)
								if not bJ then
									return _F, {}
								end
								local bK = table.pack(bE(bJ, ...))
								if not bK[1] then
									return _F, {}
								end
								local bL = {}
								if bK.n >= 2 then
									table.move(bK, 2, bK.n, 1, bL)
								end
								return _T, bL
							end
							function bI:TryFire(...)
								self.Calls += 1
								self.LastCallAt = bh()
								local bJ = bD(bG)
								if not bJ then
									return _F, nil
								end
								return bE(bJ, ...)
							end
							S.Remotes.Wrapped[bG] = bI
							return bI
						end
						local bG = {}
						for k, bH in _pr(by) do
							bG[k] = bF(k, bH)
						end
						local function bH(bI, bJ)
							if type(bI) == "string" and type(bJ) == "function" then
								S.Remotes.Modules[bI] = bJ
								S.Remotes.ModuleLoaded[bI] = nil
							end
						end
						local function bI(bJ, bK)
							local bL = S.Remotes.ModuleLoaded[bJ]
							if bL ~= nil then
								if bL == bz or bL == bA then
									return nil
								end
								return bL
							end
							local bM = S.Remotes.Modules[bJ]
							if not bM then
								if type(bK) == "function" then
									return bK(bJ)
								end
								local bN = type(bJ) == "string" and ('"' .. bJ .. '"') or _ts(bJ)
								error("Tried to require " .. bN .. ", but no such module has been registered")
							end
							S.Remotes.ModuleLoaded[bJ] = bz
							local ok, bN = _pc(bM, bI, S.Remotes.ModuleLoaded, bJ, S.Remotes.Modules)
							if not ok then
								S.Remotes.ModuleLoaded[bJ] = nil
								error(bN)
							end
							S.Remotes.ModuleLoaded[bJ] = bN ~= nil and bN or bA
							return bN
						end
						local function bJ(bK, bL, bM)
							local bN = bK or require
							local bO = _rg(ba, "setthreadidentity")
							local bP = _rg(ba, "getthreadidentity")
							local bQ = _tn(bM) or 5
							local bR = type(bL) == "function" and bL or function(v)
								return v
							end
							return {
								require = function(...)
									local bS = table.pack(...)
									local bT = {}
									local bU = _F
									local bV = type(bP) == "function" and _sl(2, _pc(bP)) or nil
									_tks(function()
										if type(bO) == "function" then
											_pc(bO, 2)
										end
										for i = 1, bS.n do
											local ok, bW = _pc(bN, bR(bS[i]))
											if ok then
												bT[i] = bW
											end
										end
										if type(bO) == "function" and type(bV) == "number" then
											_pc(bO, bV)
										end
										bU = _T
									end)
									local bW = bh()
									while not bU do
										if bh() - bW < bQ then
											_tkw()
										else
											break
										end
									end
									return table.unpack(bT, 1, bS.n)
								end,
								callback = function()
									return function(...)
										local bS = table.pack(...)
										return table.unpack(bS, 1, bS.n)
									end
								end,
							}
						end
						local function bK()
							if S.Remotes.KnitRef and type(S.Remotes.KnitRef) == "table" then
								return S.Remotes.KnitRef
							end
							local bL = bJ(require, nil, 3)
							local bM = {
								aV and aV:FindFirstChild("Packages") and aV.Packages:FindFirstChild("Knit"),
								aV and aV:FindFirstChild("Knit", _T),
								aV and aV:FindFirstChild("Client") and aV.Client:FindFirstChild("Knit"),
							}
							for _, bN in _ip(bM) do
								if bN and bN:IsA("ModuleScript") then
									local bO = bL.require(bN)
									if type(bO) == "table" and type(bO.GetController) == "function" then
										S.Remotes.KnitRef = bO
										return bO
									end
								end
							end
							return nil
						end
						local function bL(bM)
							if type(bM) ~= "string" or bM == "" then
								return nil
							end
							local bN = S.Remotes.Controllers[bM]
							if type(bN) == "table" then
								return bN
							end
							local bO = bK()
							if bO and type(bO.GetController) == "function" then
								local ok, bP = _pc(bO.GetController, bM)
								if ok and type(bP) == "table" then
									S.Remotes.Controllers[bM] = bP
									return bP
								end
								ok, bP = _pc(bO.GetController, bO, bM)
								if ok and type(bP) == "table" then
									S.Remotes.Controllers[bM] = bP
									return bP
								end
							end
							local bP = _rg(ba, "getgc")
							if type(bP) == "function" then
								local ok, bQ = _pc(bP, _T)
								if ok and type(bQ) == "table" then
									for _, bR in _ip(bQ) do
										if type(bR) == "table" then
											local bS, bT = _pc(rawget, bR, "Name")
											if bS and bT == bM then
												S.Remotes.Controllers[bM] = bR
												return bR
											end
										end
									end
								end
							end
							local bQ = aV and aV:FindFirstChild(bM, _T)
							if not bQ and a3 then
								local bR = a3:FindFirstChild("PlayerScripts")
								if bR then
									bQ = bR:FindFirstChild(bM, _T)
								end
							end
							if bQ and bQ:IsA("ModuleScript") then
								local bR = bJ(require, nil, 2)
								local bS = bR.require(bQ)
								if type(bS) == "table" then
									S.Remotes.Controllers[bM] = bS
									return bS
								end
							end
							return nil
						end
						local function bM(bN)
							if _tf(bN) ~= "Instance" then
								return _F
							end
							local bO = bN:IsA("ProximityPrompt") and bN
								or bN:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not bO then
								return _F
							end
							local bP = _rg(ba, "fireproximityprompt")
							if type(bP) == "function" then
								local ok = _pc(bP, bO)
								if ok then
									return _T
								end
							end
							return _F
						end
						local function bN(bO)
							local bP = a5(a3)
							if not bP or _tf(bO) ~= "Instance" then
								return _F
							end
							local bQ = bO:IsA("BasePart") and bO or bO:FindFirstChildWhichIsA("BasePart", _T)
							if not bQ then
								return _F
							end
							local bR = _rg(ba, "firetouchinterest")
							if type(bR) ~= "function" then
								return _F
							end
							local bS = _pc(bR, bP, bQ, 0)
							_tkw()
							local bT = _pc(bR, bP, bQ, 1)
							return bS and bT
						end
						local function bO(bP)
							if _tf(bP) ~= "Instance" then
								return _F
							end
							local cd = bP:IsA("ClickDetector") and bP or bP:FindFirstChildWhichIsA("ClickDetector", _T)
							if not cd then
								return _F
							end
							local bQ = _rg(ba, "fireclickdetector")
							if type(bQ) ~= "function" then
								return _F
							end
							return (_pc(bQ, cd))
						end
						local function bP(bQ)
							if _tf(bQ) ~= "Instance" or not bQ:IsA("ValueBase") then
								return nil
							end
							local ok, bR = _pc(function()
								return bQ.Value
							end)
							if not ok or bR == nil then
								return nil
							end
							if _tf(bR) == "Instance" then
								return bR:GetFullName()
							end
							return _ts(bR):sub(1, 80)
						end
						local function bQ(bR, bS)
							if _tf(bS) ~= "Instance" then
								return nil
							end
							local bT = {}
							for _, bU in _ip(bS:GetChildren()) do
								local v = bP(bU)
								if v ~= nil then
									bT[#bT + 1] = bU.Name .. "=" .. v
								end
							end
							if #bT > 0 then
								return _ts(bR) .. ": " .. _tcc(bT, ", ")
							end
							return nil
						end
						local function bR(bS, bT, bU)
							if _tf(bS) ~= "Instance" then
								return {}
							end
							local bV = {}
							local bW = 0
							local bX = _tn(bT) or 2400
							local bY = _tn(bU) or 3
							local function bZ(b0)
								if bW > bX then
									return _F
								end
								bW = bW + #b0 + 1
								bV[#bV + 1] = b0
								return _T
							end
							local function b0(b1, b2)
								local b3 = b1:GetChildren()
								if #b3 > 80 then
									return bZ(b1:GetFullName() .. ": " .. _ts(#b3) .. " things inside")
								end
								for _, b4 in _ip(b3) do
									if b4:IsA("ModuleScript") then
										if not bZ(b4:GetFullName() .. " (module)") then
											return _F
										end
									elseif b4:IsA("Folder") or b4:IsA("Configuration") then
										if b2 < bY then
											if not b0(b4, b2 + 1) then
												return _F
											end
										end
									end
								end
								return _T
							end
							b0(bS, 0)
							return bV
						end
						a8.RARITY_WEIGHTS = bw
						a8.ROD_SHOP_CATALOG = bx
						a8.REMOTE_CANDIDATES = by
						a8.Catalog = bG
						a8.FindRemoteByPaths = bC
						a8.ResolveRemote = bD
						a8.InvokeInstance = bE
						a8.WrapRemote = bF
						a8.RegisterModule = bH
						a8.Require = bI
						a8.CreateElevatedRequirer = bJ
						a8.GetController = bL
						a8.FireProximityPrompt = bM
						a8.FireTouchInterest = bN
						a8.FireClickDetector = bO
						a8.ReadValueBase = bP
						a8.SummarizeValueChildren = bQ
						a8.ScanInstanceTree = bR
					end
					do
						local function bz(fn, bA, ...)
							if type(fn) ~= "function" then
								return _F, "invalid callback"
							end
							local bB = table.pack(...)
							local ok, bC = _pc(function()
								return fn(table.unpack(bB, 1, bB.n))
							end)
							if not ok then
								local bD = _ts(bC)
								if not bD:find("zero script stopped", 1, _T) then
									if type(bA) == "function" then
										_pc(bA, bD)
									end
								end
							end
							return ok, bC
						end
						local function bA()
							local bB = _rg(ba, "getconnections")
							if type(bB) ~= "function" or not bq then
								return 0
							end
							local bC = 0
							_pc(function()
								local bD = bB(bq.Error)
								if type(bD) ~= "table" then
									return
								end
								for _, bE in _ip(bD) do
									if bE then
										local bF = _pc(function()
											if type(bE.Disable) == "function" then
												bE:Disable()
											elseif type(bE.Disconnect) == "function" then
												bE:Disconnect()
											end
										end)
										if bF then
											bC += 1
											_tin(S.Hooks.DisabledConnections, bE)
										end
									end
								end
							end)
							return bC
						end
						local function bB()
							for _, bC in _ip(S.Hooks.DisabledConnections) do
								_pc(function()
									if bC and type(bC.Enable) == "function" then
										bC:Enable()
									end
								end)
							end
							table.clear(S.Hooks.DisabledConnections)
						end
						local function bC(bD, bE)
							if S.Hooks.Installed.LogWatcher then
								return S.Hooks.LogConn
							end
							if not bo or not bo.MessageOut then
								return nil
							end
							S.Hooks.Installed.LogWatcher = _T
							local bF = _ts(bD or "Zero")
							local bG = bo.MessageOut:Connect(function(bH, bI)
								if S.Unloaded then
									return
								end
								if bI == Enum.MessageType.MessageError then
									local bJ = _ts(bH or "")
									if bJ:find(bF, 1, _T) and not bJ:find("zero script stopped", 1, _T) then
										if type(bE) == "function" then
											_pc(bE, bJ)
										end
									end
								end
							end)
							S.Hooks.LogConn = bl(bG)
							return bG
						end
						local function bD(bE, bF, bG)
							local bH = S.Hooks.TrafficLog
							bH[#bH + 1] = { t = bh(), remote = _ts(bE), method = _ts(bF), argc = bG and bG.n or 0 }
							local bI = _tn(S.Hooks.MaxTrafficLog) or 200
							while #bH > bI do
								_trm(bH, 1)
							end
						end
						local function bE()
							if S.Hooks.Installed.Namecall or aJ.HookInstalled then
								aJ.HookInstalled = _T
								return _T
							end
							local bF = _rg(ba, "hookmetamethod")
							local bG = _rg(ba, "getnamecallmethod")
							local bH = _rg(ba, "newcclosure")
							local bI = _rg(ba, "checkcaller")
							if type(bF) ~= "function" or type(bG) ~= "function" then
								return _F
							end
							aJ.HookInstalled = _T
							S.Hooks.Installed.Namecall = _T
							local ok = aR("InstallNamecallHooks", function()
								local bJ
								local bK = bH(function(self, ...)
									local bL = _ts(bG() or "")
									local bM = aS("AntiKick", _F)
									if bM and not S.Unloaded and not (aG and aG.Unloaded) then
										if self == a3 and not bI() and bL:lower() == "kick" then
											bj("Blocked a kick", 3, "Info")
											return nil
										end
									end
									if not S.Unloaded and _tf(self) == "Instance" then
										if
											(bL == "FireServer" or bL == "InvokeServer")
											and (self:IsA("RemoteEvent") or self:IsA("RemoteFunction"))
										then
											local bN = table.pack(...)
											bD(self.Name, bL, bN)
											local bO = self.Name:lower()
											if bO:find("sell") then
												aJ.LastSellAt = bh()
											elseif bO:find("cast") then
												S.Hooks.LastCastPacketAt = bh()
											elseif bO:find("firstpull") or bO:find("pullhit") then
												S.Hooks.FirstPullTriggered = _T
											end
										end
									end
									return bJ(self, ...)
								end)
								bJ = bF(game, "__namecall", bK)
								S.Hooks.Originals.Namecall = bJ
							end)
							return ok
						end
						local function bF()
							local bG = { Controllers = {}, Configs = {}, Remotes = {} }
							local bH = _rg(ba, "getgc")
							if type(bH) ~= "function" then
								return bG
							end
							local ok, bI = _pc(bH, _T)
							if not ok or type(bI) ~= "table" then
								return bG
							end
							for _, bJ in _ip(bI) do
								if type(bJ) == "table" then
									local bK, bL = _pc(rawget, bJ, "Name")
									if bK and type(bL) == "string" then
										if
											bL == "PlayerDataV2Controller"
											or bL:find("Fishing")
											or bL:find("Rod")
											or bL:find("Gacha")
										then
											bG.Controllers[bL] = bJ
											S.Remotes.Controllers[bL] = bJ
										end
									end
									local bM, bN = _pc(rawget, bJ, "Pull")
									if bM and type(bN) == "table" and _rg(bN, "CostGem") ~= nil then
										bG.Configs.AuraGachaConfig = bJ
										S.Data.AuraGachaConfig = bJ
									end
									local bO, bP = _pc(rawget, bJ, "GetById")
									if bO and type(bP) == "function" then
										local bQ, bR = _pc(rawget, bJ, "Starter Rod")
										if bQ and bR ~= nil then
											bG.Configs.Rod = bJ
											S.Data.RodModule = bJ
										end
									end
								end
							end
							return bG
						end
						local function bG(bH)
							if type(bH) == "table" then
								local bI = bH.name or bH.fishName or bH.Fish or bH.id or "Unknown Fish"
								local bJ = bH.rarity or bH.Rarity or "Common"
								local bK = bH.weight or bH.Weight or bH.kg or "?"
								if type(bK) == "number" then
									bK = _sf("%.2f kg", bK)
								end
								return _ts(bI), _ts(bJ), _ts(bK)
							elseif _tf(bH) == "Instance" then
								local bI = bH:FindFirstChild("FishName", _T) or bH:FindFirstChild("Title", _T)
								local bJ = bH:FindFirstChild("Rarity", _T)
								local bK = bH:FindFirstChild("Weight", _T)
								local bL = (bI and bI:IsA("TextLabel") and bI.Text) or "Caught Fish"
								local bM = (bJ and bJ:IsA("TextLabel") and bJ.Text) or "Common"
								local bN = (bK and bK:IsA("TextLabel") and bK.Text) or "1.0 kg"
								return bL, bM, bN
							end
							return nil, nil, nil
						end
						local function bH()
							if S.Hooks.Installed.CatchListeners then
								return _T
							end
							if not a3 then
								return _F
							end
							S.Hooks.Installed.CatchListeners = _T
							local bI = a3:FindFirstChild("PlayerGui")
							if bI then
								local bJ = bI.DescendantAdded:Connect(function(bK)
									if S.Unloaded then
										return
									end
									if bK and bK.Name == "FishCatchResult" then
										task.defer(function()
											if S.Unloaded or not bK.Parent then
												return
											end
											local bL, bM, bN = bG(bK)
											if bL then
												S.Hooks.LastCatch = { name = bL, rarity = bM, weight = bN, at = bh() }
												if
													type(aF.sendCatchWebhook) == "function" and aS("CatchAlerts", _F)
												then
													aF.sendCatchWebhook(bL, bM, bN)
												end
											end
										end)
									end
								end)
								S.Hooks.CatchGuiConn = bl(bJ)
							end
							return _T
						end
						local function bI()
							S.Unloaded = _T
							if type(aJ) == "table" then
								for k, v in _pr(aJ) do
									if type(v) == "boolean" then
										aJ[k] = _F
									end
								end
							end
							for bJ in _pr(aK) do
								aT(bJ)
							end
							for _, bJ in _ip(S.TempConnections) do
								_pc(function()
									if bJ and type(bJ.Disconnect) == "function" then
										bJ:Disconnect()
									end
								end)
							end
							table.clear(S.TempConnections)
							bB()
							if type(aF.clearPlayerESP) == "function" then
								_pc(aF.clearPlayerESP)
							end
							if type(aF.restoreNoclip) == "function" then
								_pc(aF.restoreNoclip)
							end
							local bJ = a6(a3)
							if bJ and aJ.OrigWalkSpeed ~= nil then
								_pc(function()
									bJ.WalkSpeed = aJ.OrigWalkSpeed
								end)
								aJ.OrigWalkSpeed = nil
							end
							local bK = a5(a3)
							if bK and S.Framework.FreezeActive then
								_pc(function()
									bK.Anchored = _F
								end)
							end
							S.Framework.FreezeActive = _F
							S.Framework.WalkSpeedActive = _F
							S.Framework.NoclipActive = _F
							if S.Framework.DimGui and S.Framework.DimGui.Parent then
								_pc(function()
									S.Framework.DimGui:Destroy()
								end)
								S.Framework.DimGui = nil
							end
						end
						a7.RunProtected = bz
						a7.DisableErrorConnections = bA
						a7.RestoreErrorConnections = bB
						a7.InstallLogWatcher = bC
						a7.RecordRemoteTraffic = bD
						a7.InstallNamecallHooks = bE
						a7.ScanGCForFishingSystems = bF
						a7.ExtractCatchDetails = bG
						a7.InstallCatchListeners = bH
						a7.UnloadAllHooks = bI
					end
					do
						local bz = a8.Catalog
						local function bA()
							local bB = a8.GetController("FishingPrimary") or a8.GetController("FishingController")
							if type(bB) == "table" and type(bB.GetState) == "function" then
								local ok, st = _pc(bB.GetState, bB)
								if ok and type(st) == "table" then
									if st.isFishing ~= nil then
										return st.isFishing == _T
									end
									if st.active ~= nil then
										return st.active == _T
									end
									if st.busy ~= nil then
										return st.busy == _T
									end
									if type(st.state) == "string" then
										return st.state ~= "Idling" and st.state ~= "Idle"
									end
								end
							end
							if a3 then
								local bC = a3:GetAttribute("FishingState") or a3:GetAttribute("State")
								if type(bC) == "string" and bC ~= "Idling" and bC ~= "Idle" then
									return _T
								end
							end
							return aJ.IsFightingFish == _T
						end
						local function bB()
							if not a3 then
								return "Idling"
							end
							local bC = a3:GetAttribute("FishingState") or a3:GetAttribute("State")
							if type(bC) == "string" and bC ~= "" then
								return bC
							end
							local bD = a8.GetController("FishingPrimary") or a8.GetController("FishingController")
							if type(bD) == "table" and type(bD.GetState) == "function" then
								local ok, st = _pc(bD.GetState, bD)
								if ok and type(st) == "table" and type(st.state) == "string" and st.state ~= "" then
									return st.state
								end
							end
							local bE = a3:FindFirstChild("PlayerGui")
							if bE then
								local bF = bE:FindFirstChild("FishQTEPrompt", _T)
								if bF and (not bF:IsA("GuiObject") or bF.Visible) then
									return "Reeling"
								end
								local bG = bE:FindFirstChild("FishCatchResult", _T)
								if bG and (not bG:IsA("GuiObject") or bG.Visible) then
									return "Caught"
								end
							end
							if type(aF.getFishingState) == "function" then
								return aF.getFishingState()
							end
							return "Idling"
						end
						local function bC()
							local bD = _F
							if bz.FirstPull then
								local ok = bz.FirstPull:TryFire()
								if ok then
									bD = _T
								end
							end
							if type(aF.clickCenter) == "function" then
								aF.clickCenter()
								bD = _T
							end
							S.Hooks.LastFirstPullAt = bh()
							return bD
						end
						local function bD(bE)
							if type(bE) ~= "number" then
								return _F
							end
							local bF = _tn(aS("FirstPullThreshold", S.Hooks.FirstPullThreshold)) or 0.84
							local bG = aS("AutoFish", _F)
							local bH = aS("AutoFirstPull", _F)
							local bI = _F
							if not S.Hooks.FirstPullTriggered then
								if bG or bH then
									if bE >= bF and S.Hooks.PrevFirstPullProgress < bE then
										S.Hooks.FirstPullTriggered = _T
										bI = _T
										_tks(bC)
									end
								end
							end
							if bE < 0.15 then
								S.Hooks.FirstPullTriggered = _F
							end
							S.Hooks.PrevFirstPullProgress = bE
							return bI
						end
						local function bE()
							if not a3 then
								return nil
							end
							local bF = a3:GetAttribute("FirstPullProgress") or a3:GetAttribute("PullProgress")
							if type(bF) == "number" then
								return bF
							end
							local bG = a3:FindFirstChild("PlayerGui")
							if not bG then
								return nil
							end
							local bH = bG:FindFirstChild("FirstPull", _T)
								or bG:FindFirstChild("PullBar", _T)
								or bG:FindFirstChild("FishFirstPull", _T)
							if not bH then
								return nil
							end
							if bH:IsA("GuiObject") and not bH.Visible then
								S.Hooks.FirstPullTriggered = _F
								S.Hooks.PrevFirstPullProgress = 0
								return nil
							end
							local bI = bH:FindFirstChild("Fill", _T)
								or bH:FindFirstChild("Bar", _T)
								or bH:FindFirstChild("Indicator", _T)
							if bI and bI:IsA("GuiObject") then
								local bJ = _mx(bI.Size.X.Scale, bI.Size.Y.Scale)
								if bJ <= 0 then
									bJ = _mx(bI.Position.X.Scale, 1 - bI.Position.Y.Scale)
								end
								return _mc(bJ, 0, 1)
							end
							return nil
						end
						local function bF(bG, bH)
							local bI = _tn(bH) or 0.01
							local bJ = aS("AutoFish", _F)
							if bJ and type(bG) == "number" then
								if bI <= bG and S.Hooks.LastWatchdogVal < bG then
									S.Hooks.LastWatchdogResetAt = bh()
								elseif S.Hooks.LastWatchdogResetAt and (bh() - S.Hooks.LastWatchdogResetAt > 45) then
									if S.Hooks.LastWatchdogVal == bG and bB() == "Idling" then
										aJ.AutoFish = _F
										if aG and aG.Toggles and aG.Toggles.AutoFish then
											_pc(function()
												aG.Toggles.AutoFish:SetValue(_F)
											end)
										end
									end
								end
							end
							if type(bG) == "number" then
								S.Hooks.LastWatchdogVal = bG
							end
						end
						local function bG(bH)
							aJ.AutoFish = bH == _T
							if not bH and aJ.IsFightingFish then
								aJ.IsFightingFish = _F
								if aG and aG.Toggles and aG.Toggles.AutoFish then
									_pc(function()
										aG.Toggles.AutoFish:SetValue(_F)
									end)
								end
							end
						end
						local function bH(bI)
							if not bI then
								return _F
							end
							if type(bI) == "table" and type(bI.Fire) == "function" then
								_pc(bI.Fire, bI, _T)
								_tkw()
								_pc(bI.Fire, bI, _F)
								return _T
							elseif _tf(bI) == "Instance" and bI:IsA("RemoteEvent") then
								_pc(bI.FireServer, bI, _T)
								_tkw()
								_pc(bI.FireServer, bI, _F)
								return _T
							end
							return _F
						end
						local function bI()
							if not bz.SellAnywhere then
								return nil
							end
							local ok, bJ = bz.SellAnywhere:FirePacked()
							if ok then
								aJ.FishSold = (aJ.FishSold or 0) + 1
								aJ.LastSellAt = bh()
								if type(aF.updateStatsLabel) == "function" then
									aF.updateStatsLabel()
								end
								return table.unpack(bJ, 1, #bJ)
							end
							return nil
						end
						local function bJ()
							if not bz.SellAll then
								return {}
							end
							local ok, bK = bz.SellAll:FirePacked()
							if ok then
								aJ.FishSold = (aJ.FishSold or 0) + 1
								aJ.LastSellAt = bh()
								if type(aF.updateStatsLabel) == "function" then
									aF.updateStatsLabel()
								end
							end
							return bK
						end
						local function bK(bL)
							local bM = bL or aS("SelectedRod", "Starter Rod")
							if not bz.BuyRod then
								return _F, nil
							end
							S.Hooks.LastRodAttempt[_ts(bM)] = bh()
							return bz.BuyRod:TryFire(bM)
						end
						local function bL(bM, bN)
							if not bz.Equip then
								return _F, nil
							end
							return bz.Equip:TryFire(bM or "Rod", bN)
						end
						local function bM(bN, bO)
							if not bz.EquipBook then
								return _F, nil
							end
							return bz.EquipBook:TryFire(bN, bO)
						end
						local function bN(bO)
							local bP = _tn(bO) or (aS("AuraRollAmount", "1x") == "10x" and 10 or 1)
							if not bz.AuraRoll then
								return _F, nil
							end
							return bz.AuraRoll:TryFire(bP)
						end
						local function bO(bP)
							local bQ = _tn(bP) or (aS("SkillRollAmount", "1x") == "10x" and 10 or 1)
							if not bz.SkillQuote then
								return _F, nil
							end
							return bz.SkillQuote:TryFire(bQ)
						end
						local function bP(bQ)
							local bR = _tn(bQ) or (aS("SkillRollAmount", "1x") == "10x" and 10 or 1)
							if not bz.SkillRoll then
								return _F, nil
							end
							return bz.SkillRoll:TryFire("Coin", bR)
						end
						local function bQ(bR, bS)
							local id = bR or aS("SelectedCrate", "Basic Crate")
							local bT = _tn(bS) or _tn(aS("CrateAmount", 1)) or 1
							if not bz.OpenChest then
								return _F, nil
							end
							return bz.OpenChest:TryFire(id, bT)
						end
						local function bR()
							if not bz.Daily then
								return _F, nil
							end
							return bz.Daily:TryFire()
						end
						local function bS()
							if not bz.Gifts then
								return _F, nil
							end
							return bz.Gifts:TryFire()
						end
						local function bT()
							if not bz.Group then
								bi("Group remote not found", 3)
								return _F, nil
							end
							local ok, bU = bz.Group:TryFire()
							local bV = "Tried to claim the group reward"
							if ok and type(bU) == "table" then
								if bU.ok or bU.claimed or bU.alreadyClaimed then
									bV = "Group reward claimed"
								elseif bU.reason then
									bV = "Group reward: " .. _ts(bU.reason)
								end
							end
							bi(bV, 3)
							return ok, bU
						end
						local function bU(bV)
							local bW = _ts(bV or aS("RedeemCodeText", "")):match("^%s*(.-)%s*$")
							if not bW or bW == "" then
								bi("Type a code first", 3)
								return _F, nil
							end
							if not bz.Redeem then
								bi(bW .. " didn't work", 4)
								return _F, nil
							end
							local ok, bX = bz.Redeem:TryFire(bW)
							local bY
							if ok and (bX == 0 or bX == 7 or bX == _T or (type(bX) == "table" and bX.ok)) then
								bY = "Redeemed " .. bW
							else
								bY = bW .. " didn't work"
							end
							bi(bY, 4)
							return ok, bX
						end
						local function bV()
							if not bz.Spawn then
								return _F, nil
							end
							return bz.Spawn:TryFire()
						end
						local function bW(bX)
							local bY = _ts(bX or aS("SelectedIsland", "Starter Island"))
							local bZ = aN[bY] or bY
							if not bZ or bZ == "" then
								return _F
							end
							if S.Hooks.BusyAction then
								bi("Finish this fish first", 3)
								return _F
							end
							local b0 = workspace:FindFirstChild("fast_travel", _T)
								or workspace:FindFirstChild("FerryPrompt", _T)
							if b0 then
								S.Hooks.BusyAction = _T
								a8.FireProximityPrompt(b0)
								S.Hooks.BusyAction = _F
							end
							local ok, b1 = bz.Sail:TryFire(bZ)
							if ok and (b1 == _T or b1 == 0 or b1 == nil or (type(b1) == "table" and b1.ok)) then
								bi("Sailing to " .. bY, 4)
								return _T
							end
							bi("Can't sail to " .. bY .. " yet, unlock it first", 4)
							return _F
						end
						a7.IsFishingBusy = bA
						a7.GetFishingState = bB
						a7.TriggerFirstPullHit = bC
						a7.HandleFirstPullProgress = bD
						a7.ProbeFirstPullUI = bE
						a7.CheckCastReelWatchdog = bF
						a7.SetAutoFishEnabled = bG
						a7.PulseSignal = bH
						a8.DispatchSellAnywhere = bI
						a8.DispatchSellAll = bJ
						a8.DispatchBuyRod = bK
						a8.DispatchEquip = bL
						a8.DispatchEquipBook = bM
						a8.DispatchAuraRoll = bN
						a8.DispatchSkillQuote = bO
						a8.DispatchSkillRoll = bP
						a8.DispatchOpenChest = bQ
						a8.DispatchDailyReward = bR
						a8.DispatchClaimGifts = bS
						a8.DispatchGroupReward = bT
						a8.DispatchRedeemCode = bU
						a8.DispatchSpawn = bV
						a8.DispatchSailToIsland = bW
					end
					do
						local function bz(bA)
							local s = _ts(bA or "")
							if s == "10x" then
								return 10
							end
							local bB = _tn(s:match("%d+"))
							return bB and bB > 0 and bB or 1
						end
						local function bA()
							local bB = a8.GetController("PlayerDataV2Controller")
							if type(bB) == "table" then
								if type(bB.GetState) == "function" then
									local ok, st = _pc(bB.GetState, bB)
									if ok and type(st) == "table" then
										return st
									end
								end
								if type(bB.GetData) == "function" then
									local ok, bC = _pc(bB.GetData, bB)
									if ok and type(bC) == "table" then
										return bC
									end
								end
								if type(bB.Data) == "table" then
									return bB.Data
								end
							end
							local bC = {
								Coin = 0,
								Gem = 0,
								Rods = {},
								RodEquip = nil,
								Books = {},
								BookSlots = {},
								Auras = {},
								AuraEquip = nil,
								Fish = {},
								UnlockedIslands = { island_starter = _T },
							}
							if a3 then
								local ls = a3:FindFirstChild("leaderstats")
								if ls then
									local bD = ls:FindFirstChild("Coins")
										or ls:FindFirstChild("Coin")
										or ls:FindFirstChild("Money")
									if bD and bD:IsA("ValueBase") then
										bC.Coin = _tn(bD.Value) or 0
									end
									local bE = ls:FindFirstChild("Gems") or ls:FindFirstChild("Gem")
									if bE and bE:IsA("ValueBase") then
										bC.Gem = _tn(bE.Value) or 0
									end
								end
								local bD = a3:GetAttribute("Coin") or a3:GetAttribute("Coins")
								if type(bD) == "number" then
									bC.Coin = bD
								end
								local bE = a3:GetAttribute("Gem") or a3:GetAttribute("Gems")
								if type(bE) == "number" then
									bC.Gem = bE
								end
								local bF = a3:GetAttribute("EquippedRod") or a3:GetAttribute("RodEquip")
								if type(bF) == "string" then
									bC.RodEquip = bF
								end
								local bG = a3:FindFirstChild("Inventory") or a3:FindFirstChild("FishInventory")
								if bG then
									for _, bH in _ip(bG:GetChildren()) do
										_tin(
											bC.Fish,
											{
												id = bH.Name,
												name = bH.Name,
												rarity = bH:GetAttribute("Rarity") or "Common",
												weight = bH:GetAttribute("Weight") or 0,
												locked = bH:GetAttribute("Locked") == _T,
											}
										)
									end
								end
							end
							return bC
						end
						local function bB()
							local bC = bA()
							return _tn(bC.Coin or bC.Coins or 0) or 0
						end
						local function bC()
							local bD = bA()
							return _tn(bD.Gem or bD.Gems or 0) or 0
						end
						local function bD()
							local bE = bA()
							return type(bE.Rods) == "table" and bE.Rods or {}
						end
						local function bE()
							local bF = bA()
							return bF.RodEquip
						end
						local function bF()
							local bG = bA()
							return type(bG.Books) == "table" and bG.Books or {}
						end
						local function bG()
							local bH = bA()
							return type(bH.BookSlots) == "table" and bH.BookSlots or {}
						end
						local function bH()
							local bI = bA()
							return type(bI.Auras) == "table" and bI.Auras or {}
						end
						local function bI()
							local bJ = bA()
							if type(bJ.Fish) == "table" then
								return bJ.Fish
							end
							if type(bJ.FishInventory) == "table" then
								return bJ.FishInventory
							end
							return {}
						end
						local function bJ()
							local bK = bI()
							local bL = 0
							for _ in _pr(bK) do
								bL += 1
							end
							local bM = bA()
							local bN = _tn(bM.BagCapacity or bM.MaxFish or bM.MaxInventory) or 50
							if a3 then
								local bO = a3:GetAttribute("BagCapacity") or a3:GetAttribute("MaxFish")
								if type(bO) == "number" and bO > 0 then
									bN = bO
								end
							end
							return bL, bN, bL >= bN
						end
						local function bK(bL, bM)
							if not bM or bM == "island_starter" then
								return _T
							end
							local d = bL or bA()
							local bN = d.UnlockedIslands or d.Islands
							if type(bN) == "table" then
								if bN[bM] == _T then
									return _T
								end
								for _, v in _ip(bN) do
									if v == bM then
										return _T
									end
								end
								return _F
							end
							return _T
						end
						local function bL(bM)
							local bN = 0
							local bO = nil
							for _, bP in _pr(bM or {}) do
								if type(bP) == "table" then
									local bQ = bw[bP.rarity or bP.Rarity] or 0
									if bQ > bN then
										bN = bQ
										bO = bP
									end
								end
							end
							return bO
						end
						local function bM(bN)
							local bO = nil
							if type(S.Data.RodModule) == "table" and type(S.Data.RodModule.GetById) == "function" then
								local ok, bP = _pc(S.Data.RodModule.GetById, bN)
								if ok and type(bP) == "table" then
									bO = bP
								end
							end
							local bP = nil
							for _, bQ in _ip(bx) do
								if bQ.id == bN or bQ.name == bN then
									bP = bQ
									break
								end
							end
							local bQ = (bO and (bO.rarity or bO.Rarity)) or (bP and bP.rarity) or "Common"
							local bR = bw[bQ] or 0
							local bS = (bP and bP.price) or (bO and _tn(bO.price)) or 0
							return bR * 1000000 + bS
						end
						local function bN()
							local bO = bA()
							local bP = _tn(bO.Coin or bO.Coins or 0) or 0
							local bQ = type(bO.Rods) == "table" and bO.Rods or {}
							local bR = bh()
							local bS = nil
							for _, bT in _ip(bx) do
								if bT.price > 0 and bT.price <= bP and not bQ[bT.id] then
									if bK(bO, bT.island) then
										local bU = S.Hooks.LastRodAttempt[bT.id] or -999
										if bR - bU > 120 then
											bS = bT
											break
										end
									end
								end
							end
							return bS
						end
						local function bO()
							local bP = bA()
							local bQ = type(bP.Rods) == "table" and bP.Rods or {}
							local bR = nil
							local bS = -1
							for bT, bU in _pr(bQ) do
								local id = type(bT) == "number" and _ts(bU) or bT
								if bU then
									local sc = bM(id)
									if sc > bS then
										bS = sc
										bR = id
									end
								end
							end
							if not bR then
								return _F
							end
							if bR == bP.RodEquip then
								return _F
							end
							local ok, bT = a8.DispatchEquip("Rod", bR)
							if ok and bT ~= _F then
								local bU = bR
								if
									type(S.Data.RodModule) == "table"
									and type(S.Data.RodModule.GetById) == "function"
								then
									local bV, bW = _pc(S.Data.RodModule.GetById, bR)
									if bV and type(bW) == "table" and bW.name then
										bU = bW.name
									end
								end
								bi("Switched to the " .. _ts(bU), 4)
								return _T
							end
							return _F
						end
						local function bP()
							local bQ = bA()
							local bR = type(bQ.BookSlots) == "table" and bQ.BookSlots or {}
							local bS = type(bQ.Books) == "table" and bQ.Books or {}
							local bT = {}
							local bU = {}
							for bV, bW in _pr(bR) do
								if bW and bW ~= "" and bW ~= _F then
									bT[bW] = _T
								else
									_tin(bU, bV)
								end
							end
							if #bU == 0 then
								return 0
							end
							local bV = {}
							for id, bW in _pr(bS) do
								local bX = type(bW) == "table" and (bW.id or id) or id
								if not bT[bX] then
									local bY = type(bW) == "table" and (bW.rarity or bW.Rarity) or "Common"
									_tin(bV, { id = bX, rarity = bY, weight = bw[bY] or 0 })
								end
							end
							table.sort(bV, function(a, b)
								return a.weight > b.weight
							end)
							local bW = 0
							for i, bX in _ip(bU) do
								local bY = bV[i]
								if not bY then
									break
								end
								local ok = a8.DispatchEquipBook(bX, bY.id)
								if ok then
									bW += 1
								end
							end
							return bW
						end
						local function bQ()
							_tks(function()
								local ok, bR = _pc(bP)
								if ok and type(bR) == "number" and bR > 0 then
									local bS = bR > 1 and " books" or " book"
									bi("Equipped " .. _ts(bR) .. bS, 3)
								else
									bi("No empty slots or spare books", 3)
								end
							end)
						end
						local function bR()
							local bS = bA()
							local bT = type(bS.Auras) == "table" and bS.Auras or {}
							local bU = bL(bT)
							if bU and bU.id and bU.id ~= bS.AuraEquip then
								return a8.DispatchEquip("Aura", bU.id)
							end
							return _F
						end
						local function bS(bT)
							local bU = _tn(bT) or 1
							local bV = S.Data.AuraGachaConfig
							if type(bV) ~= "table" then
								local bW = aV and aV:FindFirstChild("AuraGachaConfig", _T)
								if bW and bW:IsA("ModuleScript") then
									local bX = a8.CreateElevatedRequirer(require, nil, 2)
									bV = bX.require(bW)
									if type(bV) == "table" then
										S.Data.AuraGachaConfig = bV
									end
								end
							end
							local bW = (type(bV) == "table" and type(bV.Pull) == "table") and bV.Pull or {}
							local bX = _tn(bW.CostGem) or 10
							local bY = type(bW.MultiDiscounts) == "table" and bW.MultiDiscounts or {}
							local bZ = _tn(bY[bU]) or 1
							return bX * bU * bZ
						end
						local function bT(bU)
							local bV = _mx(0, _mf(bh() - (S.Hooks.SessionStartedAt or bh())))
							local bW = _mf(bV / 3600)
							local bX = _mf((bV % 3600) / 60)
							local bY = bV % 60
							if bU then
								if bW > 0 then
									return _sf("%dh %02dm", bW, bX)
								end
								return _sf("%dm %02ds", bX, bY)
							end
							if bW > 0 then
								return _ts(bW) .. "h " .. _ts(bX) .. "m up"
							elseif bX > 0 then
								return _ts(bX) .. "m up"
							end
							return _ts(bV) .. "s up"
						end
						local function bU()
							local bV = _mx(1 / 60, (bh() - (S.Hooks.SessionStartedAt or bh())) / 60)
							local bW = _tn(aJ.FishLanded) or 0
							local bX = _tn(aJ.FishSold) or 0
							local bY = _tn(aJ.CoinsEarned) or 0
							local bZ, b0, b1 = bJ()
							return {
								FishLanded = bW,
								FishSold = bX,
								CoinsEarned = bY,
								BagCount = bZ,
								BagCapacity = b0,
								BagFull = b1,
								FishPerMinute = _mf((bW / bV) * 10 + 0.5) / 10,
								CoinsPerMinute = _mf(bY / bV),
								Uptime = bT(_T),
							}
						end
						local function bV()
							if S.Hooks.BusyAction or a7.IsFishingBusy() then
								return
							end
							if a7.GetFishingState() ~= "Idling" then
								return
							end
							if aS("AutoBuyRod", _F) then
								local bW = bN()
								if bW then
									S.Hooks.BusyAction = _T
									_pc(a8.DispatchBuyRod, bW.id)
									S.Hooks.BusyAction = _F
								end
							end
							if aS("AutoEquipBestRod", _F) then
								_pc(bO)
							end
							if aS("AutoEquipBooks", _F) then
								_pc(bP)
							end
							if aS("AutoAuraRoll", _F) then
								local bW = bz(aS("AuraRollAmount", "1x"))
								local bX = bS(bW)
								if bC() >= bX then
									_pc(a8.DispatchAuraRoll, bW)
								end
							end
							if aS("AutoEquipBestAura", _F) then
								_pc(bR)
							end
						end
						a9.ParseRollAmount = bz
						a9.GetPlayerData = bA
						a9.GetCoins = bB
						a9.GetGems = bC
						a9.GetOwnedRods = bD
						a9.GetEquippedRod = bE
						a9.GetOwnedBooks = bF
						a9.GetBookSlots = bG
						a9.GetOwnedAuras = bH
						a9.GetFishInventory = bI
						a9.GetBagStats = bJ
						a9.IsIslandUnlocked = bK
						a9.PickBestByRarity = bL
						a9.ScoreRod = bM
						a9.FindNextAffordableRod = bN
						a9.EquipBestRod = bO
						a9.EquipBestBooks = bP
						a9.EquipBestBooksAction = bQ
						a9.EquipBestAura = bR
						a9.GetAuraRollCost = bS
						a9.FormatUptime = bT
						a9.GetSessionTelemetry = bU
						a9.BackgroundShopAndEquipStep = bV
					end
					do
						local function bz(bA)
							if _tf(bA) ~= "Instance" then
								return nil
							end
							if bA:IsA("BasePart") then
								return bA.Position
							elseif bA:IsA("Model") then
								local ok, bB = _pc(bA.GetPivot, bA)
								if ok and _tf(bB) == "CFrame" then
									return bB.Position
								end
								local bC = bA.PrimaryPart
									or bA:FindFirstChild("HumanoidRootPart")
									or bA:FindFirstChildWhichIsA("BasePart")
								if bC then
									return bC.Position
								end
							end
							return nil
						end
						local function bA(bB)
							if type(bB) ~= "string" or bB == "" then
								return nil
							end
							local bC = a5(a3)
							local bD = math.huge
							local bE = nil
							for _, bF in _ip(workspace:GetDescendants()) do
								if bF:IsA("Model") and bF.Name:sub(1, #bB) == bB then
									local bG = bz(bF)
									local bH = (bC and bG) and (bG - bC.Position).Magnitude or 0
									if bH < bD then
										bD = bH
										bE = bF
									end
								end
							end
							return bE, bD
						end
						local function bB(bC, bD)
							local bE = a5(a3)
							if not bE then
								return nil, nil
							end
							local bF = _tn(bD) or math.huge
							local bG = nil
							local bH = bF
							local bI = a4(a3)
							for _, bJ in _ip(bC or {}) do
								if _tf(bJ) == "Instance" then
									if not bI or (bJ ~= bI and not bJ:IsDescendantOf(bI)) then
										local bK = bJ:FindFirstChildOfClass("Humanoid")
										local bL = bK and bK.Health <= 0
										if not bL then
											local bM = bz(bJ)
											if bM then
												local bN = (bM - bE.Position).Magnitude
												if bN < bH then
													bH = bN
													bG = bJ
												end
											end
										end
									end
								end
							end
							if bG then
								return bG, bH
							end
							return nil, nil
						end
						local function bC(bD)
							local p1 = nil
							local p2 = nil
							for _, pt in _pr(bD or {}) do
								if not p1 then
									p1 = pt
								elseif not p2 then
									p2 = pt
									break
								end
							end
							if p1 and p2 then
								return (p1 - p2).Magnitude
							end
							return nil
						end
						local function bD(fn)
							if S.Hooks.BusyAction or a7.GetFishingState() ~= "Idling" then
								bi("Finish this fish first", 3)
								return _F
							end
							S.Hooks.BusyAction = _T
							local ok, bE = _pc(fn)
							S.Hooks.BusyAction = _F
							return ok, bE
						end
						local function bE()
							if not aJ.SavedSpot then
								bi("Save a spot first", 3)
								return _F
							end
							if S.Hooks.BusyAction or a7.GetFishingState() ~= "Idling" then
								bi("Finish this fish first", 3)
								return _F
							end
							local bF = a5(a3)
							if bF then
								bF.CFrame = aJ.SavedSpot
								return _T
							end
							return _F
						end
						local function bF()
							_tks(function()
								local bG = aS("SelectedNPC", "Fish Seller")
								local bH = aO[bG] or bG
								local bI = type(aF.findNPCModel) == "function" and aF.findNPCModel(bH) or nil
								if not bI then
									bi("They aren't on this island", 3)
									return
								end
								if S.Hooks.BusyAction or a7.GetFishingState() ~= "Idling" then
									bi("Finish this fish first", 3)
									return
								end
								S.Hooks.BusyAction = _T
								if type(aF.teleportToNPC) == "function" then
									aF.teleportToNPC(bH)
								end
								S.Hooks.BusyAction = _F
							end)
						end
						local function bG(bH)
							local o = type(bH) == "table" and bH or {}
							if o.on == _F then
								aJ.WalkSpeedEnabled = _F
								S.Framework.WalkSpeedActive = _F
								local bI = a6(a3)
								if bI then
									bI.WalkSpeed = aJ.OrigWalkSpeed or 16
								end
								aJ.OrigWalkSpeed = nil
								return
							end
							local bI = _mc(_tn(o.n or aJ.WalkSpeed) or 16, 0, 500)
							aJ.WalkSpeed = bI
							aJ.WalkSpeedEnabled = _T
							S.Framework.WalkSpeedActive = _T
							local bJ = a6(a3)
							if bJ then
								if aJ.OrigWalkSpeed == nil then
									aJ.OrigWalkSpeed = bJ.WalkSpeed
								end
								if a7.GetFishingState() == "Idling" then
									bJ.WalkSpeed = bI
								end
							end
						end
						local function bH()
							if not (aJ.WalkSpeedEnabled or S.Framework.WalkSpeedActive) then
								return
							end
							local bI = a6(a3)
							if bI and a7.GetFishingState() == "Idling" and not aJ.IsFightingFish then
								if aJ.OrigWalkSpeed == nil then
									aJ.OrigWalkSpeed = bI.WalkSpeed
								end
								local bJ = _tn(aS("WalkSpeed", aJ.WalkSpeed)) or 32
								if bI.WalkSpeed ~= bJ then
									bI.WalkSpeed = bJ
								end
							end
						end
						local function bI(bJ)
							aJ.Noclip = bJ == _T
							S.Framework.NoclipActive = bJ == _T
							if not aJ.Noclip and type(aF.restoreNoclip) == "function" then
								aF.restoreNoclip()
							end
						end
						local function bJ()
							if not (aJ.Noclip or S.Framework.NoclipActive) then
								return
							end
							local bK = a4(a3)
							if not bK then
								return
							end
							for _, bL in _ip(bK:GetDescendants()) do
								if bL:IsA("BasePart") and bL.CanCollide then
									if aJ.OrigCollide[bL] == nil then
										aJ.OrigCollide[bL] = _T
									end
									bL.CanCollide = _F
								end
							end
						end
						local function bK(bL)
							local on = bL == _T
							aJ.FreezeCharacter = on
							S.Framework.FreezeActive = on
							local bM = a5(a3)
							if bM then
								_pc(function()
									bM.Anchored = on
								end)
							end
						end
						local function bL()
							if not S.Framework.FreezeActive then
								return
							end
							local bM = a5(a3)
							if bM and not bM.Anchored then
								_pc(function()
									bM.Anchored = _T
								end)
							end
						end
						local function bM(bN, bO)
							local bP = a4(a3)
							if not bP then
								error("no character")
							end
							local bQ = bP:FindFirstChildOfClass("Humanoid")
							local hs = bQ and bQ:FindFirstChild("HeadScale") or bP:FindFirstChild("HeadScale")
							if hs and hs:IsA("NumberValue") then
								hs.Value = bN and (_tn(bO) or 2.5) or 1
								return _T
							end
							error("no head scale (R6 avatar)")
						end
						local function bN(bO)
							local bP = a5(a3)
							if not bP then
								error("no character")
							end
							if bO then
								bP.AssemblyLinearVelocity = _vn(math.random(-30, 30), 1400, math.random(-30, 30))
							else
								bP.AssemblyLinearVelocity = _vn(math.random(-80, 80), 320, math.random(-80, 80))
							end
						end
						local function bO()
							local bP = a4(a3)
							if bP then
								for _, bQ in _ip(bP:GetDescendants()) do
									if bQ:IsA("BasePart") then
										_pc(function()
											bQ.CanCollide = _T
										end)
									end
								end
								local bQ = bP:FindFirstChild("HumanoidRootPart")
								if bQ and bQ:IsA("BasePart") then
									_pc(function()
										bQ.AssemblyLinearVelocity = _V3.zero
										bQ.AssemblyAngularVelocity = _V3.zero
										bQ.Anchored = _F
									end)
								end
							end
							local bQ = workspace.CurrentCamera
							if bQ then
								_pc(function()
									bQ.CameraType = Enum.CameraType.Custom
									bQ.FieldOfView = 70
								end)
							end
							if aX then
								_pc(function()
									aX.MouseBehavior = Enum.MouseBehavior.Default
								end)
							end
							if a3 then
								_pc(function()
									a3.CameraMinViewDistance = 0.5
									a3.CameraMode = Enum.CameraMode.Classic
								end)
							end
							local bR = a6(a3)
							if bQ and bR then
								_pc(function()
									bQ.CameraSubject = bR
								end)
							end
						end
						local function bP(bQ)
							local bR = (bQ == "Asc" or bQ == "Desc") and bQ or "Desc"
							local bS = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								bR
							)
							local ok, bT = _pc(function()
								local bU = game:HttpGet(bS)
								return aZ:JSONDecode(bU)
							end)
							local bU = {}
							local bV = (ok and type(bT) == "table" and type(bT.data) == "table") and bT.data or {}
							for _, bW in _ip(bV) do
								if
									type(bW) == "table"
									and bW.id ~= game.JobId
									and bW.playing
									and bW.maxPlayers
									and bW.playing < bW.maxPlayers
								then
									bU[#bU + 1] = bW
								end
							end
							return bU
						end
						local function bQ(bR, bS)
							local bT = _tn(bR) or game.PlaceId
							local ok = _pc(function()
								aY:TeleportToPlaceInstance(bT, _ts(bS), a3)
							end)
							if not ok then
								bi("Couldn't join that server", 3)
							end
							return ok
						end
						local function bR(bS)
							local bT = _ts(bS or aS("HopMode", "Random"))
							local bU = bT == "Smallest" and "Asc" or "Desc"
							local bV = bP(bU)
							if #bV == 0 then
								bi("No other open server found", 4)
								local bW = _pc(function()
									aY:Teleport(game.PlaceId, a3)
								end)
								return bW
							end
							local bW = nil
							if bT == "Random" then
								bW = bV[math.random(1, #bV)]
							elseif bT == "Lowest Ping" then
								table.sort(bV, function(a, b)
									return (_tn(a.ping) or 9999) < (_tn(b.ping) or 9999)
								end)
								bW = bV[1]
							else
								bW = bV[1]
							end
							if bW and bW.id then
								return bQ(game.PlaceId, bW.id)
							end
							return _F
						end
						local function bS(bT)
							local s = _ts(bT or "")
							local bU = _tn(s:match("placeId=(%d+)"))
							local bV = s:match("gameInstanceId=([%x%-]+)")
							if bV then
								return bQ(bU or game.PlaceId, bV)
							end
							local bW = s:match("^%s*(%x+%-%x+%-%x+%-%x+%-%x+)%s*$")
							if bW then
								return bQ(bU or game.PlaceId, bW)
							end
							bi("That isn't a server link", 3)
							return _F
						end
						local function bT()
							local bU = _rg(ba, "setclipboard")
							local ok = type(bU) == "function" and _pc(bU, _ts(game.JobId))
							bj(ok and "Job ID copied" or "Couldn't copy it", 3, ok and "Success" or "Error")
							return ok
						end
						local bU = "KatalystHub/" .. aQ .. "/rejoin_spot.json"
						local function bV()
							local bW = _rg(ba, "writefile")
							local bX = _rg(ba, "makefolder")
							local bY = a5(a3)
							if bY and type(bW) == "function" then
								if type(bX) == "function" then
									_pc(bX, "KatalystHub")
									_pc(bX, "KatalystHub/" .. aQ)
								end
								_pc(
									bW,
									bU,
									aZ:JSONEncode({ place = game.PlaceId, at = os.time(), cf = {
										bY.CFrame:GetComponents(),
									} })
								)
							end
							bi("Rejoining", 3)
							return bQ(game.PlaceId, game.JobId)
						end
						local function bW()
							local bX = _rg(ba, "isfile")
							local bY = _rg(ba, "readfile")
							local bZ = _rg(ba, "delfile")
							if type(bY) ~= "function" then
								return _F
							end
							if type(bX) == "function" then
								local b0, b1 = _pc(bX, bU)
								if not b0 or not b1 then
									return _F
								end
							end
							local b0, b1 = _pc(bY, bU)
							if not b0 or type(b1) ~= "string" or b1 == "" then
								return _F
							end
							if type(bZ) == "function" then
								_pc(bZ, bU)
							end
							local b2, b3 = _pc(aZ.JSONDecode, aZ, b1)
							if not b2 or type(b3) ~= "table" then
								return _F
							end
							if _tn(b3.place) ~= game.PlaceId or type(b3.cf) ~= "table" or #b3.cf < 12 then
								return _F
							end
							if os.time() - (_tn(b3.at) or 0) > 300 then
								return _F
							end
							local cf = _cf(table.unpack(b3.cf, 1, 12))
							aJ.SavedSpot = cf
							_tks(function()
								for _ = 1, 20 do
									if S.Unloaded then
										return
									end
									local b4 = a5(a3)
									if b4 then
										b4.CFrame = cf
										bi("Returned to your rejoin spot", 3)
										return
									end
									_tkw(0.25)
								end
							end)
							return _T
						end
						local function bX(bY, bZ)
							S.Framework.HopTimerToken = (S.Framework.HopTimerToken or 0) + 1
							local b0 = S.Framework.HopTimerToken
							local b1 = _tn(bY)
							if not b1 or b1 <= 0 then
								if bZ and type(bZ.SetText) == "function" then
									bZ:SetText("Timer is off")
								end
								return
							end
							local b2 = bh() + b1 * 60
							_tks(function()
								while b0 == S.Framework.HopTimerToken and not S.Unloaded do
									local b3 = _mx(0, math.ceil(b2 - bh()))
									if bZ and type(bZ.SetText) == "function" then
										bZ:SetText(_sf("Hopping in %d:%02d", _mf(b3 / 60), b3 % 60))
									end
									if b3 <= 0 then
										if bZ and type(bZ.SetText) == "function" then
											bZ:SetText("Hopping")
										end
										bi("Time's up, hopping servers", 3)
										bR(aS("HopMode", "Random"))
										return
									end
									_tkw(1)
								end
							end)
						end
						a_.FindNearestModelByPrefix = bA
						a_.FindNearestEntity = bB
						a_.GetDistanceBetweenPoints = bC
						a_.SafeRunWhenIdling = bD
						a_.GoToSavedSpot = bE
						a_.GoToSelectedNPC = bF
						a_.SetWalkSpeed = bG
						a_.StepWalkSpeed = bH
						a_.SetNoclip = bI
						a_.StepNoclip = bJ
						a_.SetFreezeCharacter = bK
						a_.StepFreeze = bL
						a_.SetHeadScale = bM
						a_.ApplyVelocityImpulse = bN
						a_.ResetPhysicsAndCamera = bO
						a_.FetchPublicServers = bP
						a_.TeleportToPlaceInstance = bQ
						a_.HopServer = bR
						a_.ParseServerJoinInput = bS
						a_.CopyJobId = bT
						a_.RejoinSameSpot = bV
						a_.RestoreRejoinSpotIfPresent = bW
						a_.ScheduleServerHopTimer = bX
					end
					do
						local function bz(bA, bB)
							local bC = _iw(bA)
							if type(bB) == "table" then
								local bD = bB.Parent
								for k, v in _pr(bB) do
									if k ~= "Parent" and k ~= "Theme" then
										_pc(function()
											bC[k] = v
										end)
									end
								end
								if bD then
									bC.Parent = bD
								end
							end
							return bC
						end
						local function bA(bB, bC, bD, bE)
							if not bB or not bm then
								return nil
							end
							local bF = _tw(_tn(bD) or 0.15, bE or Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
							local ok, tw = _pc(bm.Create, bm, bB, bF, bC)
							if ok and tw then
								_pc(tw.Play, tw)
								return tw
							end
							return nil
						end
						local function bB(bC, bD, bE)
							if _tf(bC) ~= "Instance" then
								return nil
							end
							local bF = bC:FindFirstChildOfClass("UIScale")
							if not bF then
								bF = _iw("UIScale")
								bF.Parent = bC
							end
							bF.Scale = _tn(bD) or 0.92
							return bA(bF, { Scale = 1 }, bE or 0.2, Enum.EasingStyle.Quint)
						end
						local function bC(bD, bE, bF)
							if type(bD) == "number" then
								return "rbxassetid://" .. _ts(bD)
							end
							if type(bD) == "string" then
								if bD:find("rbxassetid://", 1, _T) then
									return bD
								end
								local bG = type(bE) == "table" and bE or {}
								local bH = type(bF) == "table" and bF or {}
								local bI = bG[bD]
								if bI then
									return "rbxassetid://" .. _ts(bI)
								end
								local bJ = bH[bD] and bG[bH[bD]]
								if bJ then
									return "rbxassetid://" .. _ts(bJ)
								end
							end
							return ""
						end
						local function bD(bE, bF)
							return bz("UICorner", { CornerRadius = UDim.new(0, _tn(bF) or 6), Parent = bE })
						end
						local function bE(bF, bG, bH, bI, bJ)
							local l = _tn(bG) or 0
							local r = _tn(bH) or l
							local t = _tn(bI) or l
							local b = _tn(bJ) or t
							return bz(
								"UIPadding",
								{
									PaddingLeft = UDim.new(0, l),
									PaddingRight = UDim.new(0, r),
									PaddingTop = UDim.new(0, t),
									PaddingBottom = UDim.new(0, b),
									Parent = bF,
								}
							)
						end
						local function bF(bG, bH, bI, bJ, bK)
							return bz(
								"UIListLayout",
								{
									Padding = UDim.new(0, _tn(bH) or 0),
									FillDirection = bI or Enum.FillDirection.Vertical,
									SortOrder = Enum.SortOrder.LayoutOrder,
									HorizontalAlignment = bJ or Enum.HorizontalAlignment.Left,
									VerticalAlignment = bK or Enum.VerticalAlignment.Top,
									Parent = bG,
								}
							)
						end
						local function bG(bH, bI, bJ)
							local p = type(bH) == "table" and bH or {}
							p.BackgroundTransparency = p.BackgroundTransparency ~= nil and p.BackgroundTransparency or 1
							if type(bI) == "table" and not p.FontFace then
								p.FontFace = bI.Medium
							end
							p.TextSize = p.TextSize or 14
							p.TextXAlignment = p.TextXAlignment or Enum.TextXAlignment.Left
							local bK = bz("TextLabel", p)
							if type(bI) == "table" and type(bJ) == "table" then
								for bL, bM in _pr(bI) do
									if bM == p.FontFace then
										bJ[bK] = bL
										break
									end
								end
							end
							return bK
						end
						local function bH()
							local bI = _rg(ba, "gethui")
							if type(bI) == "function" then
								local ok, bJ = _pc(bI)
								if ok and _tf(bJ) == "Instance" then
									return bJ
								end
							end
							return a2
						end
						local function bI(bJ)
							if _tf(bJ) ~= "Instance" then
								return _F
							end
							if a2 and (bJ == a2 or bJ:IsDescendantOf(a2)) then
								return _T
							end
							local bK = bH()
							if bK and bK ~= a2 and (bJ == bK or bJ:IsDescendantOf(bK)) then
								return _T
							end
							return _F
						end
						local function bJ(bK, bL, bM, bN)
							if not bn then
								return #_ts(bK or "") * (_tn(bM) or 14) * 0.55
							end
							local ok, bO = _pc(function()
								local bP = _iw("GetTextBoundsParams")
								bP.Text = _ts(bK or "")
								bP.Font = bL or Font.fromEnum(Enum.Font.GothamMedium)
								bP.Size = _tn(bM) or 14
								bP.Width = _tn(bN) or 2000
								return bn:GetTextBoundsAsync(bP)
							end)
							if ok and bO then
								return bO.X
							end
							return #_ts(bK or "") * (_tn(bM) or 14) * 0.55
						end
						local function bK(bL)
							local bM = Enum
							for bN, bO in _ip(bL or {}) do
								if bN > 1 and bM then
									bM = bM[bO]
								end
							end
							return bM
						end
						local function bL(bM, bN)
							if _tf(bM) ~= "Instance" or not bM:IsA("GuiObject") or not bN then
								return _F
							end
							local ap = bM.AbsolutePosition
							local as = bM.AbsoluteSize
							return bN.X >= ap.X and bN.X <= ap.X + as.X and bN.Y >= ap.Y and bN.Y <= ap.Y + as.Y
						end
						local function bM(bN, bO)
							if not aX then
								return
							end
							local bP
							local bQ
							bP = aX.InputChanged:Connect(function(bR)
								if
									bR.UserInputType == Enum.UserInputType.MouseMovement
									or bR.UserInputType == Enum.UserInputType.Touch
								then
									if type(bN) == "function" then
										bN(bR)
									end
								end
							end)
							bQ = aX.InputEnded:Connect(function(bR)
								if
									bR.UserInputType == Enum.UserInputType.MouseButton1
									or bR.UserInputType == Enum.UserInputType.Touch
								then
									if bP then
										bP:Disconnect()
									end
									if bQ then
										bQ:Disconnect()
									end
									if type(bO) == "function" then
										bO(bR)
									end
								end
							end)
							bl(bP)
							bl(bQ)
						end
						local function bN(bO, bP)
							if type(bO) ~= "table" or bO.Fixed or type(bO.Columns) ~= "table" then
								return
							end
							local bQ = bO.Columns[1]
							local bR = bO.Columns[2]
							if not bQ or not bR then
								return
							end
							local bS = {}
							local bT = type(bP) == "table" and bP or {}
							for _, gb in _ip(bO.Groupboxes or {}) do
								local bU = _ts(bO.Name) .. "::" .. _ts(gb.Name)
								if bT[bU] then
									return
								end
								if gb.Card and (gb.Card.Parent == bQ or gb.Card.Parent == bR) then
									bS[#bS + 1] = gb
								end
							end
							if #bS < 2 then
								return
							end
							local bU = {}
							for i, gb in _ip(bS) do
								bU[i] = gb.Card.AbsoluteSize.Y + 10
							end
							if #bS > 14 then
								local h1, h2 = 0, 0
								for i, gb in _ip(bS) do
									local bV
									if h1 <= h2 then
										bV = bQ
										h1 += bU[i]
									else
										bV = bR
										h2 += bU[i]
									end
									gb.Card.Parent = bV
									gb.HomeColumn = bV
								end
								return
							end
							local bV = math.huge
							local bW = 0
							local bX = (2 ^ #bS) - 1
							for bY = 0, bX, 2 do
								local s1, s2 = 0, 0
								for i = 1, #bS do
									if _mf(bY / (2 ^ (i - 1))) % 2 == 1 then
										s2 += bU[i]
									else
										s1 += bU[i]
									end
								end
								local bZ = _ma(s1 - s2)
								if bZ < bV then
									bV = bZ
									bW = bY
								end
							end
							for i, gb in _ip(bS) do
								local bY = (_mf(bW / (2 ^ (i - 1))) % 2 == 1) and bR or bQ
								gb.Card.Parent = bY
								gb.HomeColumn = bY
							end
						end
						local function bO(bP, x, y, bQ)
							if type(bP) ~= "table" or type(bP.Columns) ~= "table" then
								return nil, 1
							end
							local bR = bP.Columns[1]
							for _, bS in _ip(bP.Columns) do
								if x >= bS.AbsolutePosition.X and x <= bS.AbsolutePosition.X + bS.AbsoluteSize.X then
									bR = bS
									break
								end
							end
							local bS = 1
							if bR then
								local bT = {}
								for _, ch in _ip(bR:GetChildren()) do
									if ch:IsA("Frame") and ch ~= bQ then
										bT[#bT + 1] = ch
									end
								end
								table.sort(bT, function(a, b)
									return a.LayoutOrder < b.LayoutOrder
								end)
								for _, ch in _ip(bT) do
									if ch.AbsolutePosition.Y + (ch.AbsoluteSize.Y * 0.5) < y then
										bS += 1
									end
								end
							end
							return bR, bS
						end
						local function bP(bQ, bR, bS, bT)
							local va = bQ[bS]
							local vb = bR[bS]
							local na = _tn(va)
							local nb = _tn(vb)
							if not (na and nb) then
								na = _ts(va or "")
								nb = _ts(vb or "")
							end
							if bT then
								return na > nb
							end
							return na < nb
						end
						local function bQ(bR)
							if type(bR) ~= "table" then
								if bR ~= nil then
									return { [bR] = _T }
								end
								return {}
							end
							local bS = {}
							for k, v in _pr(bR) do
								if type(k) == "number" then
									if v ~= nil then
										bS[v] = _T
									end
								elseif v then
									bS[k] = _T
								end
							end
							return bS
						end
						local function bR(a, b)
							if a == b then
								return _T
							end
							if type(a) == "table" and type(b) == "table" then
								local bS, bT = _pc(aZ.JSONEncode, aZ, a)
								local bU, bV = _pc(aZ.JSONEncode, aZ, b)
								if bS and bU then
									return bT == bV
								end
							end
							return _F
						end
						local function bS(bT, bU)
							if type(bT) ~= "table" or type(bU) ~= "table" then
								return
							end
							bT.Presets = bT.Presets or {}
							bT.PresetNames = bT.PresetNames or {}
							for bV, bW in _pr(bU) do
								if type(bW) == "table" then
									local bX = {}
									for bY, bZ in _pr(bW) do
										if type(bZ) == "table" and #bZ >= 3 then
											bX[bY] = _cn(bZ[1], bZ[2], bZ[3])
										end
									end
									bT.Presets[bV] = bX
									if not _tfd(bT.PresetNames, bV) then
										_tin(bT.PresetNames, bV)
									end
								end
							end
						end
						local function bT(bU, bV)
							if type(bU) ~= "table" then
								return
							end
							local bW = bV
							if type(bV) == "string" then
								bU.ThemeName = bV
								bW = bU.Presets and bU.Presets[bV]
							end
							if type(bW) ~= "table" then
								return
							end
							bU.Theme = bU.Theme or {}
							for k, v in _pr(bW) do
								bU.Theme[k] = v
							end
							for bX, bY in _pr(bU.Registry or {}) do
								if _tf(bX) == "Instance" and bX.Parent then
									for bZ, b0 in _pr(bY) do
										if bU.Theme[b0] ~= nil then
											_pc(function()
												bX[bZ] = bU.Theme[b0]
											end)
										end
									end
								else
									bU.Registry[bX] = nil
								end
							end
							for _, bX in _pr(bU.Refreshers or {}) do
								if type(bX) == "function" then
									_pc(bX)
								end
							end
							if type(bU.ApplyGradients) == "function" then
								_pc(bU.ApplyGradients, bU)
							end
							if type(bU.ApplyGlow) == "function" then
								_pc(bU.ApplyGlow, bU)
							end
							if type(bU.OnThemeChanged) == "function" then
								_pc(bU.OnThemeChanged)
							end
						end
						local function bU(bV, bW)
							local bX = _rg(ba, "getcustomasset")
							if type(bX) == "function" then
								local ok, bY = _pc(bX, bV)
								if ok and bY then
									local bZ, b0 = _pc(Font.new, bY, bW or Enum.FontWeight.Regular)
									if bZ and b0 then
										return b0
									end
								end
							end
							return nil
						end
						local function bV(bW, bX, bY, bZ)
							while S.Framework.ImageLocks[bW] do
								_tkw()
							end
							if S.Framework.CachedImages[bW] == nil then
								S.Framework.ImageLocks[bW] = _T
								local ok, b0 = _pc(bZ, bX)
								S.Framework.CachedImages[bW] = (ok and b0) and b0 or bY or _F
								S.Framework.ImageLocks[bW] = _F
							end
							local b0 = S.Framework.CachedImages[bW]
							return b0 and b0 or nil
						end
						local function bW()
							if not bt then
								return "Screenshots don't work here"
							end
							local bX = {}
							local bY = { aG and aG.Gui, aH and aH.Gui }
							for _, bZ in _ip(bY) do
								if _tf(bZ) == "Instance" and bZ:IsA("LayerCollector") and bZ.Enabled then
									bZ.Enabled = _F
									bX[#bX + 1] = bZ
								end
							end
							local ok = _pc(function()
								bt:CaptureScreenshot(function()
									for _, bZ in _ip(bX) do
										if bZ and bZ.Parent then
											bZ.Enabled = _T
										end
									end
								end)
							end)
							_tkd(0.5, function()
								for _, bZ in _ip(bX) do
									if bZ and bZ.Parent then
										bZ.Enabled = _T
									end
								end
							end)
							return ok and nil or "Screenshots don't work here"
						end
						local function bX(bY, bZ, b0)
							local b1 = _rg(ba, "makefolder")
							local b2 = _rg(ba, "writefile")
							if type(b2) ~= "function" then
								return _F
							end
							if type(b1) == "function" then
								_pc(b1, "KatalystHub")
								if bY then
									_pc(b1, bY)
								end
							end
							local b3 = {}
							for k, v in _pr(b0 or {}) do
								b3[_ts(k)] = v
							end
							local ok = _pc(b2, bZ, aZ:JSONEncode(b3))
							return ok
						end
						local function bY(bZ, b0, b1)
							S.Framework.LayoutSaveSeq = (S.Framework.LayoutSaveSeq or 0) + 1
							local b2 = S.Framework.LayoutSaveSeq
							_tkd(0.8, function()
								if b2 == S.Framework.LayoutSaveSeq and not S.Unloaded and b1 then
									bX(bZ, b0, { cx = b1.X.Offset, cy = b1.Y.Offset })
								end
							end)
						end
						local function bZ(b0)
							local b1 = _rg(ba, "readfile")
							if type(b1) ~= "function" or type(b0) ~= "string" then
								return {}
							end
							local b2, b3 = _pc(b1, b0)
							if b2 and type(b3) == "string" and b3 ~= "" then
								local b4, b5 = _pc(aZ.JSONDecode, aZ, b3)
								if b4 and type(b5) == "table" then
									return b5
								end
							end
							return {}
						end
						local function b0(b1, b2)
							local b3 = _rg(ba, "readfile")
							if type(b1) ~= "table" or type(b1.AutoloadFile) ~= "function" or type(b3) ~= "function" then
								return nil, nil
							end
							for _, b4 in _ip({ _T, _F }) do
								local b5, b6 = _pc(b3, b1:AutoloadFile(b2, b4))
								if b5 and type(b6) == "string" then
									local b7 = b6:match("^%s*(.-)%s*$")
									if b7 and b7 ~= "" then
										return b7, b4
									end
								end
							end
							return nil, nil
						end
						local function b1(b2, b3)
							local b4 = _ts(b2 or "")
							if b4:sub(1, 2) == "__" then
								return _T
							end
							if type(b3) == "function" then
								return b3(b4) == _T
							end
							return _F
						end
						local function b2(b3)
							local s = _mx(0, _mf(_tn(b3) or 0))
							if s >= 3600 then
								return _sf("%dh %02dm", _mf(s / 3600), _mf((s % 3600) / 60))
							end
							if s >= 60 then
								return _ts(_mf(s / 60)) .. "m"
							end
							return _ts(s) .. "s"
						end
						local function b3(b4, b5, b6)
							if b4 ~= _T then
								return "Free"
							end
							local b7 = _tn(b5)
							if not b7 or b7 == math.huge or b7 <= 0 then
								return "Lifetime"
							end
							local b8 = _mx(0, b7 - os.time() - (_tn(b6) or 0))
							local b9 = _mf(b8 / 86400)
							if b9 >= 1 then
								return _ts(b9) .. (b9 == 1 and " day left" or " days left")
							end
							local b_ = _mx(1, _mf(b8 / 3600))
							return _ts(b_) .. (b_ == 1 and " hour left" or " hours left")
						end
						local function b4(b5, b6)
							if type(b5) ~= "table" then
								return _F
							end
							local t = _tn(b6) or bh()
							if t < (b5.readyAt or 0) then
								return _F
							end
							local b7 = b5.used or {}
							for i = #b7, 1, -1 do
								if t - b7[i] >= 62 then
									_trm(b7, i)
								end
							end
							return #b7 < (b5.perMinute or 10)
						end
						local function b5(b6, b7, b8, b9)
							local b_ = {}
							for _, ca in _ip(b6 or {}) do
								if type(ca) == "table" and ca.id then
									local id = ca.id
									local cb = _tn(ca.updated) or 0
									local cc = (type(b9) ~= "function") or b9(ca)
									if cc and not (b7[id] and b7[id] >= cb) then
										if ca.frequency ~= "once" or not (b8[id] and cb <= b8[id]) then
											b7[id] = cb
											b_[#b_ + 1] = ca
										end
									end
								end
							end
							return b_
						end
						local function b6(b7)
							local s = _ts(b7 or "")
							local b8 = s:match("^%s*%-%-%s*[Ff]eature:%s*([^\n]+)")
								or s:match("\n%s*%-%-%s*[Ff]eature:%s*([^\n]+)")
							local b9 = s:match("%-%-%s*[Aa]bout:%s*([^\n]+)")
							local b_ = function(v)
								return v and v:match("^%s*(.-)%s*$") or nil
							end
							b8 = b_(b8)
							b9 = b_(b9)
							if b8 then
								b8 = b8:sub(1, 32)
							end
							if b9 then
								b9 = b9:sub(1, 100)
							end
							return b8, b9
						end
						local function b7(b8, b9)
							local b_ = {}
							local ca = {}
							for cb, cc in _ts(b8 or ""):gmatch("%[%[%s*(%a+)%s*:?%s*(.-)%s*%]%]") do
								local ce = type(b9) == "table" and b9[cb:lower()]
								if type(ce) == "function" and #b_ < 3 then
									local ok, cg = _pc(ce, cc)
									local ci = cc ~= "" and (": " .. cc) or ""
									local cj = (ok and cg ~= nil) and _ts(cg) or "couldn't read that"
									b_[#b_ + 1] = "[[" .. cb:lower() .. ci .. "]]\n" .. cj
									ca[#ca + 1] = cc ~= "" and cc or "you"
								end
							end
							if #b_ > 0 then
								return _tcc(b_, "\n\n"), _tcc(ca, ", ")
							end
							return nil, nil
						end
						local function b8(b9, b_, ca)
							local cb = _rg(ba, "request")
							if type(cb) ~= "function" then
								bj("Your executor has no HTTP support.", 5, "Error")
								return
							end
							_tks(function()
								local ok, cc = _pc(
									cb,
									{
										Url = "" .. _ts(b9 or ""),
										Method = "POST",
										Headers = { ["Content-Type"] = "application/json" },
										Body = aZ:JSONEncode(b_ or {}),
									}
								)
								local ce = nil
								if ok and type(cc) == "table" and type(cc.Body) == "string" then
									local cg, ci = _pc(aZ.JSONDecode, aZ, cc.Body)
									if cg then
										ce = ci
									end
								end
								if type(ca) == "function" then
									ca(ce)
								end
							end)
						end
						local function b9(b_, ca)
							local cb = _rg(ba, "readfile")
							local cc = _rg(ba, "delfile")
							if type(cb) ~= "function" or type(ca) ~= "function" then
								return
							end
							_tks(function()
								_tkw(5)
								local ce = nil
								_pc(function()
									ce = aZ:JSONDecode(cb(b_))
								end)
								if type(ce) == "table" and #ce > 0 then
									local cg = _T
									for _, ci in _ip(ce) do
										local ok = _pc(ca, ci)
										if not ok then
											cg = _F
										end
									end
									if cg and type(cc) == "function" then
										_pc(cc, b_)
									end
								end
							end)
						end
						local function b_(ca, cb, cc, ce)
							local cg = _rg(ba, "loadstring")
							local ci = _rg(ba, "getfenv")
							local cj = _rg(ba, "setfenv")
							if type(cg) ~= "function" then
								if type(cb) == "function" then
									cb("loadstring unavailable")
								end
								return nil
							end
							S.Framework.ScriptSeq += 1
							local ck = "ZeroScript" .. _ts(S.Framework.ScriptSeq)
							local function cl(cm)
								return (_ts(cm):gsub(ck .. ":(%d+):", "line %1:"))
							end
							local cm, cn, co = _pc(cg, ca, "=" .. ck)
							if not cm or type(cn) ~= "function" then
								local cp = cl(co or cn)
								if type(cb) == "function" then
									cb(cp)
								end
								return nil
							end
							local cp = { alive = _T }
							local function cq()
								if cp.alive then
									cp.alive = _F
									S.Framework.UserScripts[cp] = nil
								end
							end
							cp.stop = cq
							if type(ci) == "function" and type(cj) == "function" then
								_pc(function()
									local cr = ci(cn)
									local cs = type(ce) == "table" and { Zero = ce } or {}
									cj(cn, _sm(cs, { __index = cr, __newindex = cr }))
								end)
							end
							S.Framework.UserScripts[cp] = _T
							_tks(function()
								local cr, cs = _xp(cn, function(e)
									return _ts(e)
								end)
								if not cr then
									local ct = _ts(cs)
									if not ct:find("zero script stopped", 1, _T) then
										cq()
										if type(cb) == "function" then
											task.defer(cb, cl(ct))
										end
									end
									return
								end
								if cp.alive then
									cq()
									if type(cc) == "function" then
										cc()
									end
								end
							end)
							return cp
						end
						local function ca()
							for cb in _pr(S.Framework.UserScripts) do
								if type(cb) == "table" and type(cb.stop) == "function" then
									_pc(cb.stop)
								end
							end
							table.clear(S.Framework.UserScripts)
						end
						local function cb(cc, ce, cg)
							if type(ce) ~= "function" then
								return
							end
							if _tf(cc) == "Instance" then
								for _, ci in _ip(cc:GetChildren()) do
									_pc(ce, ci, cg)
								end
								local ci = cc.ChildAdded:Connect(function(cj)
									if S.Unloaded then
										return
									end
									_tkw(0.1)
									_pc(ce, cj, cg)
								end)
								bl(ci)
							elseif type(cc) == "table" then
								for _, ci in _ip(cc) do
									_pc(ce, ci, cg)
								end
							end
						end
						local function cc(ce, cg)
							if _tf(ce) ~= "Instance" or not ce:IsA("BasePart") then
								return
							end
							local ci = ce.CFrame
							for _, cj in _ip(cg or {}) do
								if
									type(cj) == "table"
									and _tf(cj[1]) == "Instance"
									and cj[1].Parent
									and _tf(cj[2]) == "Instance"
								then
									if cj[2]:IsA("BasePart") and cj[1]:IsA("BasePart") then
										cj[2].CFrame = ci:ToObjectSpace(cj[1].CFrame)
									end
								end
							end
						end
						local ce = aI.FishingTab or aF.FishingTab
						local cg = aI.MiscTab or aF.MiscTab
						if type(ce) == "table" and type(ce.AddGroupbox) == "function" then
							local ci = bk("FirstPullThreshold")
							local cj = bk("TelemetrySummary")
							if ci or cj then
								local ck = ce:AddGroupbox("Timing & Telemetry", "activity")
								if ci and type(ck.AddSlider) == "function" then
									ck:AddSlider("FirstPullThreshold", {
										Text = "First Pull Threshold",
										Description = "Progress ratio (0.70 - 0.98) for the x10 first pull hit",
										Default = 0.84,
										Min = 0.70,
										Max = 0.98,
										Decimals = 2,
										Callback = function(cl)
											local cm = _tn(cl) or 0.84
											S.Hooks.FirstPullThreshold = cm
											aJ.FirstPullThreshold = cm
										end,
									})
								end
								if cj and type(ck.AddLabel) == "function" then
									aL.TelemetryExt = ck:AddLabel("Uptime: 0m 00s | Bag: 0/50")
								end
							end
						end
						if type(cg) == "table" and type(cg.AddGroupbox) == "function" then
							local ci = bk("FreezeCharacter")
							local cj = bk("DisableScriptErrors")
							local ck = bk("ServerJoinInput")
							local cl = bk("RejoinSameSpotBtn")
							if ci or cj or ck or cl then
								local cm = cg:AddGroupbox("Framework & Session Tools", "wrench")
								if ci and type(cm.AddToggle) == "function" then
									cm:AddToggle("FreezeCharacter", {
										Text = "Freeze Character",
										Description = "Anchors your character in place so waves or knocks cannot push you",
										Default = _F,
										Callback = function(cn)
											a_.SetFreezeCharacter(cn)
										end,
									})
								end
								if cj and type(cm.AddToggle) == "function" then
									cm:AddToggle("DisableScriptErrors", {
										Text = "Suppress Script Errors",
										Description = "Disables game ScriptContext.Error handlers",
										Default = _F,
										Callback = function(cn)
											aJ.DisableScriptErrors = cn == _T
											if cn then
												a7.DisableErrorConnections()
											else
												a7.RestoreErrorConnections()
											end
										end,
									})
								end
								if cl and type(cm.AddButton) == "function" then
									aJ.RejoinSameSpotBtn = _T
									cm:AddButton({
										Text = "Rejoin Same Spot",
										Description = "Rejoins and puts you back here",
										Callback = function()
											a_.RejoinSameSpot()
										end,
									})
									cm:AddButton({
										Text = "Copy Job ID",
										Callback = function()
											a_.CopyJobId()
										end,
									})
									cm:AddButton({
										Text = "Reset Physics & Camera",
										Callback = function()
											a_.ResetPhysicsAndCamera()
											bj("Physics & camera restored", 3, "Info")
										end,
									})
								end
								if ck and type(cm.AddInput) == "function" then
									cm:AddInput("ServerJoinInput", {
										Text = "Server Link / Job ID",
										Default = "",
										Placeholder = "Paste Roblox server link or Job ID",
										Callback = function(cn)
											aJ.ServerJoinInput = _ts(cn or "")
										end,
									})
									if type(cm.AddButton) == "function" then
										cm:AddButton({
											Text = "Join Server",
											Callback = function()
												a_.ParseServerJoinInput(aJ.ServerJoinInput)
											end,
										})
									end
								end
							end
						end
						a_.CreateUIElement = bz
						a_.Tween = bA
						a_.PlayScalePopIn = bB
						a_.ResolveIconAsset = bC
						a_.AddCorner = bD
						a_.AddPadding = bE
						a_.AddListLayout = bF
						a_.AddStyledTextLabel = bG
						a_.GetGuiParent = bH
						a_.IsHubGuiObject = bI
						a_.GetTextBoundsWidth = bJ
						a_.ResolveEnumPath = bK
						a_.HitTestGui = bL
						a_.StartDragTracker = bM
						a_.BalanceTwoColumns = bN
						a_.FindDropColumnAndOrder = bO
						a_.CompareTableRows = bP
						a_.NormalizeMultiSelection = bQ
						a_.DeepJsonEqual = bR
						a_.LoadThemePresets = bS
						a_.ApplyTheme = bT
						a_.LoadFontAsset = bU
						a_.LoadRemoteImageAsync = bV
						a_.CaptureCleanScreenshot = bW
						a_.SaveJsonState = bX
						a_.SaveWindowPositionDebounced = bY
						a_.LoadLayoutFile = bZ
						a_.ReadAutoloadFile = b0
						a_.FilterAutoloadFlag = b1
						a_.FormatDuration = b2
						a_.FormatTierRemaining = b3
						a_.CheckRateLimit = b4
						a_.FilterAnnouncements = b5
						a_.ParseScriptMeta = b6
						a_.EvaluateInlineTags = b7
						a_.PostLegacyApi = b8
						a_.FlushPendingEvents = b9
						a_.RunUserScript = b_
						a_.StopAllUserScripts = ca
						a_.AttachBatchESP = cb
						a_.UpdatePartOffsets = cc
					end
					do
						aR("InitNamecallHooks", a7.InstallNamecallHooks)
						aR("InitCatchListeners", a7.InstallCatchListeners)
						aR("InitGCScan", a7.ScanGCForFishingSystems)
						aR("RestoreRejoinSpot", a_.RestoreRejoinSpotIfPresent)
						aF.installAntiKick = a7.InstallNamecallHooks
						aF.rejoinSameSpot = a_.RejoinSameSpot
						aF.equipBestRod = a9.EquipBestRod
						aF.equipBestBooks = a9.EquipBestBooksAction
						local bz = 0
						local bA = 0
						local bB = 0
						_tin(S.StepHooks, {
							name = "FishingMaster_FirstPullTiming",
							fn = function()
								if S.Unloaded then
									return
								end
								if aS("AutoFirstPull", _F) or aS("AutoFish", _F) then
									local bC = a7.ProbeFirstPullUI()
									if type(bC) == "number" then
										a7.HandleFirstPullProgress(bC)
										a7.CheckCastReelWatchdog(bC, 0.01)
									end
								end
							end,
						})
						_tin(S.StepHooks, {
							name = "FishingMaster_MovementAndFreeze",
							fn = function()
								if S.Unloaded then
									return
								end
								a_.StepWalkSpeed()
								a_.StepNoclip()
								a_.StepFreeze()
							end,
						})
						_tin(S.StepHooks, {
							name = "FishingMaster_BackgroundShopEquip",
							fn = function()
								if S.Unloaded then
									return
								end
								local bC = bh()
								if bC - bz < 1.25 then
									return
								end
								bz = bC
								a9.BackgroundShopAndEquipStep()
							end,
						})
						_tin(S.StepHooks, {
							name = "FishingMaster_SellWhenFullAndTelemetry",
							fn = function()
								if S.Unloaded then
									return
								end
								local bC = bh()
								if bC - bB >= 1.5 then
									bB = bC
									if
										aS("SellWhenFull", _F)
										and not aJ.IsFightingFish
										and a7.GetFishingState() == "Idling"
									then
										local _, _, bD = a9.GetBagStats()
										if bD then
											if aS("SellAnywhere", _F) then
												a8.DispatchSellAnywhere()
											elseif type(aF.performSell) == "function" then
												aF.performSell()
											end
										end
									end
								end
								if bC - bA >= 1.0 then
									bA = bC
									if aL.TelemetryExt and type(aL.TelemetryExt.SetText) == "function" then
										local bD = a9.GetSessionTelemetry()
										aL.TelemetryExt:SetText(
											_sf(
												"Uptime: %s | Bag: %d/%d | %.1f fish/m",
												bD.Uptime,
												bD.BagCount,
												bD.BagCapacity,
												bD.FishPerMinute
											)
										)
									end
								end
							end,
						})
						_tin(S.UnloadHooks, function()
							a_.StopAllUserScripts()
							a7.UnloadAllHooks()
							a_.ResetPhysicsAndCamera()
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
					local S = aF.S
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
					S.Connections = S.Connections or {}
					S.TempConnections = S.TempConnections or {}
					S.State = S.State or aF.State or {}
					aF.S = S
					local aI = aF.State or S.State
					aF.State = aI
					local aJ = aF.Labels or {}
					aF.Labels = aJ
					local aK = aF.Connections or S.Connections
					aF.Connections = aK
					local aL = aF.safeCall
						or function(aM, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, aN, aO = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:Fishing_Master:Mod02] " .. _ts(aM) .. ": " .. _ts(aN))
							end
							return ok, aN, aO
						end
					local function aM(aN)
						if game and type(game.GetService) == "function" then
							local ok, aO = _pc(game.GetService, game, aN)
							if ok then
								return aO
							end
						end
						return nil
					end
					local aN = aF.Players or aM("Players")
					local aO = aF.ReplicatedStorage or aM("ReplicatedStorage")
					local aP = aF.RunService or aM("RunService")
					local aQ = aF.UserInputService or aM("UserInputService")
					local aR = aF.HttpService or aM("HttpService")
					local aS = aF.VirtualInputManager or aM("VirtualInputManager")
					local aT = aF.VirtualUser or aM("VirtualUser")
					local aU = aM("TweenService")
					local aV = aM("CollectionService")
					local aW = aM("SoundService")
					local aX = aM("Lighting")
					local aY = aF.LocalPlayer or (aN and aN.LocalPlayer)
					local aZ = aF.ISLANDS
						or {
							["Starter Island"] = "island_starter",
							["Desert Island"] = "island_desert",
							["Snow Island"] = "island_snow",
							["Fossil Island"] = "island_fossil",
						}
					local a0 = aF.NPCS
						or {
							["Fish Seller"] = "npc_fish_seller",
							["Rod Shop"] = "npc_rod_shop",
							["Skill Master"] = "npc_gacha_book",
						}
					local a1 = aF.RARITIES
						or { "Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic", "Divine", "Huge" }
					aF.FishExt = aF.FishExt or {}
					local a2 = aF.FishExt
					do
						local a3 = {
							CastMode = "Auto",
							CastPower = 0.96,
							CastChargeSec = 0.42,
							CastCooldownSec = 0.45,
							CastDistance = 28,
							WaterProbeStepDeg = 15,
							WaterMinClearance = 18,
							RequireSkillBook = _T,
							AutoBookBeforeCast = _T,
							BobberShakeDetect = _T,
							BobberShakeThreshold = 0.35,
							BobberSubmergeOffset = 0.45,
							BiteReactionDelay = 0.04,
							FirstPullMode = "Instant",
							FirstPullTargetRatio = 0.94,
							FirstPullWindowMin = 0.85,
							FirstPullWindowMax = 0.98,
							ReelMode = "Instant",
							ReelClickInterval = 0.045,
							ReelJitterMs = 12,
							ReelTrackGain = 0.85,
							ReelDeadzone = 0.03,
							CounterHumanize = _T,
							CounterReactionVariance = 0.02,
							SpotMode = "Saved Spot",
							SelectedPond = "Auto Nearest",
							AutoWalkToSpot = _F,
							SpotReturnThreshold = 18,
							SpotPersistRejoin = _T,
							WeatherPondPriority = _T,
							EventPondPriority = _T,
							EventPondScanRadius = 1400,
							AutoBaitSelect = _F,
							SelectedBait = "Auto Best",
							BaitPriorityMode = "Luck First",
							AutoLockKeepRarities = _T,
							CatchToastNotify = _T,
							NotifyHugeAlways = _T,
						}
						for k, v in _pr(a3) do
							if aI[k] == nil then
								aI[k] = v
							end
						end
					end
					a2.Runtime = a2.Runtime
						or {
							FishingState = "Idling",
							PreviousState = "Idling",
							StateEnteredAt = 0,
							LastIdleAt = 0,
							LastCastAt = 0,
							LastBiteAt = 0,
							LastCatchAt = 0,
							LastReelAt = 0,
							LastWaterWarnAt = 0,
							LastBookWarnAt = 0,
							LastBagWarnAt = 0,
							LastPondScanAt = 0,
							LastInventorySyncAt = 0,
							LastBaitCheckAt = 0,
							LastSpotReturnAt = 0,
							LastLockSweepAt = 0,
							LastLabelUpdateAt = 0,
							LastSellAttemptAt = 0,
							CastCharging = _F,
							CastChargeStartedAt = 0,
							FirstPullDone = _F,
							FirstPullCount = 0,
							FinisherReached = _F,
							PullBarValue = 0,
							LastPullBarValue = 0,
							PullBarDir = 1,
							LuckBarValue = 0,
							BobberInstance = nil,
							BobberRestY = nil,
							BobberPrevPos = nil,
							BobberBiteDetected = _F,
							BobberBiteAt = 0,
							BobberBiteReacted = _F,
							LastQTEKey = nil,
							LastQTEAt = 0,
							LastSkillSlotAt = 0,
							FishStallSamples = 0,
							LastFishProgress = nil,
							ActiveWeather = "Clear",
							ActivePonds = {},
							ActivePriorityPond = nil,
							KnownFishUIDs = {},
							KnownFishInitialized = _F,
							SessionCatches = {},
							RarityCounts = {},
							LastFishText = "None yet",
							HeldKeys = {},
							HeldMouse = _F,
							Connections = {},
							Controllers = {},
							Modules = {},
							ControllersResolved = _F,
							SignalsBound = _F,
							RegisteredControls = {},
							UI = {},
						}
					local RT = a2.Runtime
					local a3 = {}
					local a4 = {}
					local a5 = {}
					local a6 = {}
					local a7 = {}
					local a8 = {}
					local a9 = {}
					local a_ = {}
					local ba = {}
					local bc = {}
					local bd = {}
					local be = {}
					local bf = {}
					local bh = {}
					local bi = {}
					local UI = {}
					local bj = {}
					a2.Util = a3
					a2.Controllers = a4
					a2.Input = a5
					a2.Water = a6
					a2.StateWatch = a7
					a2.Cast = a8
					a2.Bobber = a9
					a2.Reel = a_
					a2.QTE = ba
					a2.Skills = bc
					a2.Spots = bd
					a2.Weather = be
					a2.Ponds = bf
					a2.Bait = bh
					a2.Telemetry = bi
					a2.UI = UI
					a2.Runner = bj
					do
						local bk = {}
						for bl, bm in _ip(a1) do
							bk[bm] = bl
							bk[_slw(bm)] = bl
						end
						function a3.now()
							return os.clock()
						end
						function a3.trim(bl)
							if type(bl) ~= "string" then
								return ""
							end
							return (bl:gsub("^%s*(.-)%s*$", "%1"))
						end
						function a3.getFlag(bl, bm)
							if aI[bl] ~= nil then
								return aI[bl]
							end
							if type(aF.getFlag) == "function" then
								local bn = aF.getFlag(bl, nil)
								if bn ~= nil then
									return bn
								end
							end
							if aG and type(aG.Flags) == "table" and aG.Flags[bl] ~= nil then
								return aG.Flags[bl]
							end
							if aG and type(aG.Options) == "table" and aG.Options[bl] ~= nil then
								local bn = aG.Options[bl]
								if type(bn) == "table" and bn.Value ~= nil then
									return bn.Value
								end
								return bn
							end
							if aG and type(aG.Toggles) == "table" and aG.Toggles[bl] ~= nil then
								local bn = aG.Toggles[bl]
								if type(bn) == "table" and bn.Value ~= nil then
									return bn.Value
								end
								return bn
							end
							return bm
						end
						function a3.setFlag(bl, bm)
							aI[bl] = bm
							if aG and type(aG.Options) == "table" and aG.Options[bl] ~= nil then
								local bn = aG.Options[bl]
								if type(bn) == "table" and type(bn.SetValue) == "function" and bn.Value ~= bm then
									_pc(bn.SetValue, bn, bm)
								end
							elseif aG and type(aG.Toggles) == "table" and aG.Toggles[bl] ~= nil then
								local bn = aG.Toggles[bl]
								if type(bn) == "table" and type(bn.SetValue) == "function" and bn.Value ~= bm then
									_pc(bn.SetValue, bn, bm)
								end
							end
						end
						function a3.flagAvailable(bl)
							if not aG or type(aG.Options) ~= "table" then
								return _F
							end
							return aG.Options[bl] == nil and (not aG.Toggles or aG.Toggles[bl] == nil)
						end
						function a3.notify(bl, bm, bn)
							if aG and type(aG.Notify) == "function" then
								_pc(
									aG.Notify,
									aG,
									{
										Title = _ts(bl or "Fishing Masters"),
										Description = _ts(bm or ""),
										Time = _tn(bn) or 3,
										Duration = _tn(bn) or 3,
									}
								)
							end
						end
						function a3.trackConn(bl, bm)
							local bn = RT.Connections[bl]
							if bn then
								_pc(function()
									bn:Disconnect()
								end)
								RT.Connections[bl] = nil
							end
							if bm then
								RT.Connections[bl] = bm
							end
							return bm
						end
						function a3.disconnectConn(bl)
							local bm = RT.Connections[bl]
							if bm then
								_pc(function()
									bm:Disconnect()
								end)
								RT.Connections[bl] = nil
							end
						end
						function a3.disconnectAll()
							for bl, bm in _pr(RT.Connections) do
								if bm then
									_pc(function()
										bm:Disconnect()
									end)
								end
								RT.Connections[bl] = nil
							end
						end
						function a3.getCharacter(bl)
							local bm = bl or aY
							if not bm then
								return nil
							end
							return bm.Character
						end
						function a3.getRoot(bl)
							local bm = a3.getCharacter(bl)
							if not bm then
								return nil
							end
							return bm:FindFirstChild("HumanoidRootPart")
						end
						function a3.getHumanoid(bl)
							local bm = a3.getCharacter(bl)
							if not bm then
								return nil
							end
							return bm:FindFirstChildOfClass("Humanoid")
						end
						function a3.getPlayerGui()
							if not aY then
								return nil
							end
							return aY:FindFirstChild("PlayerGui")
						end
						function a3.getBackpack()
							if not aY then
								return nil
							end
							return aY:FindFirstChild("Backpack")
						end
						function a3.getRarityRank(bl)
							if type(bl) == "number" then
								return bl
							end
							if type(bl) ~= "string" then
								return 1
							end
							return bk[bl] or bk[_slw(bl)] or 1
						end
						function a3.formatNumber(n)
							local bl = _tn(n) or 0
							local bm = _ts(_mf(bl + 0.5))
							local k
							while _T do
								bm, k = _sgs(bm, "^(-?%d+)(%d%d%d)", "%1,%2")
								if k == 0 then
									break
								end
							end
							return bm
						end
						function a3.findRemote(bl)
							if type(aF.findRemoteByPaths) == "function" then
								local bm = aF.findRemoteByPaths(bl)
								if bm then
									return bm
								end
							end
							if not aO then
								return nil
							end
							for _, bm in _ip(bl) do
								local bn = aO
								for bo in string.gmatch(bm, "[^/]+") do
									if bn then
										bn = bn:FindFirstChild(bo)
									end
								end
								if bn and (bn:IsA("RemoteEvent") or bn:IsA("RemoteFunction")) then
									return bn
								end
							end
							for _, bm in _ip(bl) do
								local bn = bm:match("([^/]+)$")
								if bn then
									local bo = aO:FindFirstChild(bn, _T)
									if bo and (bo:IsA("RemoteEvent") or bo:IsA("RemoteFunction")) then
										return bo
									end
								end
							end
							return nil
						end
						function a3.fireRemote(bl, ...)
							local bm = a3.findRemote(bl)
							if not bm then
								return _F, nil
							end
							if bm:IsA("RemoteEvent") then
								local ok = aL("Remote:" .. bm.Name, bm.FireServer, bm, ...)
								return ok, nil
							elseif bm:IsA("RemoteFunction") then
								local bn = { ... }
								return aL("RemoteFn:" .. bm.Name, function()
									return bm:InvokeServer(table.unpack(bn))
								end)
							end
							return _F, nil
						end
						local function bl(bm)
							if not bm or not bm:IsA("ModuleScript") then
								return nil
							end
							local ok, bn = _pc(require, bm)
							if ok and bn ~= nil then
								return bn
							end
							return nil
						end
						local function bm(bn, bo)
							if not bn then
								return nil
							end
							local bq = bn:FindFirstChild(bo, _T)
							if bq and bq:IsA("ModuleScript") then
								local br = bl(bq)
								if br ~= nil then
									return br
								end
							end
							return nil
						end
						function a4.resolve(bn)
							if RT.ControllersResolved and not bn then
								return RT.Controllers
							end
							RT.ControllersResolved = _T
							local bo = {
								"FishingController",
								"PlayerDataV2Controller",
								"IslandRegionController",
								"KeybindsController",
								"FishingPrimary",
								"FishingContext",
								"FishingQTEContext",
								"FishStorageRules",
								"RarityEnums",
								"RodShopConfig",
								"BaitConfig",
								"Fish",
								"Rod",
								"Skill",
							}
							local bq = nil
							if aO then
								for _, br in _ip({ "Knit", "Framework", "Controllers", "Shared", "Modules" }) do
									local bs = aO:FindFirstChild(br, _T)
									if bs and bs:IsA("ModuleScript") then
										local bt = bl(bs)
										if type(bt) == "table" and type(bt.GetController) == "function" then
											bq = bt
											break
										end
									end
								end
							end
							for _, br in _ip(bo) do
								if not RT.Controllers[br] then
									if bq and type(bq.GetController) == "function" then
										local ok, bs = _pc(bq.GetController, bq, br)
										if ok and bs ~= nil then
											RT.Controllers[br] = bs
										end
									end
									if not RT.Controllers[br] and aO then
										local bs = bm(aO, br)
										if bs ~= nil then
											RT.Controllers[br] = bs
										end
									end
								end
							end
							if aO then
								local br = aO:FindFirstChild("Modules") or aO:FindFirstChild("Shared")
								if br then
									for _, bs in _ip({
										"Fish",
										"Rod",
										"Skill",
										"Bait",
										"Baits",
										"RarityEnums",
										"FishStorageRules",
										"RodShopConfig",
										"BaitConfig",
									}) do
										if not RT.Modules[bs] then
											local bt = bm(br, bs)
											if bt ~= nil then
												RT.Modules[bs] = bt
											end
										end
									end
								end
							end
							return RT.Controllers
						end
						function a4.get(bn)
							if not RT.ControllersResolved then
								a4.resolve(_F)
							end
							return RT.Controllers[bn] or RT.Modules[bn]
						end
						function a4.getPlayerData()
							local bn = a4.get("PlayerDataV2Controller")
							if type(bn) == "table" then
								for _, bo in _ip({ "GetData", "Get", "GetPlayerData", "Read" }) do
									local fn = bn[bo]
									if type(fn) == "function" then
										local ok, bq = _pc(fn, bn)
										if ok and type(bq) == "table" then
											return bq
										end
									end
								end
								if type(bn.Data) == "table" then
									return bn.Data
								end
								if type(bn.PlayerData) == "table" then
									return bn.PlayerData
								end
							end
							return nil
						end
						function a4.getFishById(bn)
							if bn == nil then
								return nil
							end
							local bo = a4.get("Fish")
							if type(bo) == "table" then
								if type(bo.GetById) == "function" then
									local ok, bq = _pc(bo.GetById, bn)
									if ok and type(bq) == "table" then
										return bq
									end
									local br, bs = _pc(bo.GetById, bo, bn)
									if br and type(bs) == "table" then
										return bs
									end
								end
								if type(bo[bn]) == "table" then
									return bo[bn]
								end
							end
							return nil
						end
						function a4.getRodById(bn)
							if bn == nil then
								return nil
							end
							local bo = a4.get("Rod")
							if type(bo) == "table" then
								if type(bo.GetById) == "function" then
									local ok, bq = _pc(bo.GetById, bn)
									if ok and type(bq) == "table" then
										return bq
									end
									local br, bs = _pc(bo.GetById, bo, bn)
									if br and type(bs) == "table" then
										return bs
									end
								end
								if type(bo[bn]) == "table" then
									return bo[bn]
								end
							end
							return nil
						end
						function a4.getSkillById(bn)
							if bn == nil then
								return nil
							end
							local bo = a4.get("Skill")
							if type(bo) == "table" then
								if type(bo.GetById) == "function" then
									local ok, bq = _pc(bo.GetById, bn)
									if ok and type(bq) == "table" then
										return bq
									end
									local br, bs = _pc(bo.GetById, bo, bn)
									if br and type(bs) == "table" then
										return bs
									end
								end
								if type(bo[bn]) == "table" then
									return bo[bn]
								end
							end
							return nil
						end
						function a4.getBaitById(bn)
							if bn == nil then
								return nil
							end
							local bo = a4.get("BaitConfig") or a4.get("Baits") or a4.get("Bait")
							if type(bo) == "table" then
								if type(bo.GetById) == "function" then
									local ok, bq = _pc(bo.GetById, bn)
									if ok and type(bq) == "table" then
										return bq
									end
									local br, bs = _pc(bo.GetById, bo, bn)
									if br and type(bs) == "table" then
										return bs
									end
								end
								if type(bo[bn]) == "table" then
									return bo[bn]
								end
							end
							return nil
						end
					end
					do
						function a5.pulseControllerKey(bk, bl)
							local bm = a4.get("KeybindsController")
							if type(bm) == "table" and type(bm.Keys) == "table" then
								local bn = bm.Keys[bk]
								if type(bn) == "table" and type(bn.callback) == "function" then
									aL("KeybindCtrlDown:" .. _ts(bk), bn.callback, _T)
									if bl and bl > 0 then
										_tkw(bl)
									else
										_tkw()
									end
									aL("KeybindCtrlUp:" .. _ts(bk), bn.callback, _F)
									return _T
								end
							end
							return _F
						end
						function a5.setControllerKey(bk, bl)
							local bm = a4.get("KeybindsController")
							if type(bm) == "table" and type(bm.Keys) == "table" then
								local bn = bm.Keys[bk]
								if type(bn) == "table" and type(bn.callback) == "function" then
									aL("KeybindCtrlSet:" .. _ts(bk), bn.callback, bl and _T or _F)
									return _T
								end
							end
							return _F
						end
						function a5.getCenterCoords()
							local bk = workspace and workspace.CurrentCamera
							local x = bk and _mf(bk.ViewportSize.X * 0.5) or 400
							local y = bk and _mf(bk.ViewportSize.Y * 0.5) or 300
							return x, y
						end
						function a5.setMouseDown(bk)
							if not aS then
								return _F
							end
							local x, y = a5.getCenterCoords()
							local bl = bk and _T or _F
							RT.HeldMouse = bl
							local ok = aL("MouseButton", function()
								aS:SendMouseButtonEvent(x, y, 0, bl, game, 1)
							end)
							return ok
						end
						function a5.clickCenter(bk)
							if not aS then
								if type(aF.clickCenter) == "function" then
									aF.clickCenter()
									return _T
								end
								return _F
							end
							local x, y = a5.getCenterCoords()
							RT.HeldMouse = _T
							local ok = aL("ClickCenterDown", function()
								aS:SendMouseButtonEvent(x, y, 0, _T, game, 1)
							end)
							_tkw(bk or 0.02)
							RT.HeldMouse = _F
							aL("ClickCenterUp", function()
								aS:SendMouseButtonEvent(x, y, 0, _F, game, 1)
							end)
							return ok
						end
						function a5.setKeyDown(bk, bl)
							if not aS or not bk then
								return _F
							end
							local bm = bl and _T or _F
							RT.HeldKeys[bk] = bm and _T or nil
							return aL("KeySet:" .. _ts(bk), function()
								aS:SendKeyEvent(bm, bk, _F, game)
							end)
						end
						function a5.pressKey(bk, bl)
							if not aS or not bk then
								if type(aF.pressKey) == "function" then
									aF.pressKey(bk, bl)
									return _T
								end
								return _F
							end
							a5.setKeyDown(bk, _T)
							_tkw(bl or 0.04)
							a5.setKeyDown(bk, _F)
							return _T
						end
						function a5.releaseAllHeld()
							if RT.HeldMouse then
								a5.setMouseDown(_F)
							end
							local bk = {}
							for kc, bl in _pr(RT.HeldKeys) do
								if bl then
									_tin(bk, kc)
								end
							end
							for _, kc in _ip(bk) do
								a5.setKeyDown(kc, _F)
							end
							table.clear(RT.HeldKeys)
							a5.setControllerKey("cast", _F)
							a5.setControllerKey("reel", _F)
							a5.setControllerKey("pull", _F)
						end
						function a5.performCastPulse(bk)
							if a5.pulseControllerKey("cast", bk or 0.03) then
								return _T
							end
							return a5.clickCenter(bk or 0.03)
						end
						function a5.performReelPulse(bk)
							if a5.pulseControllerKey("reel", bk or 0.02) then
								return _T
							end
							return a5.clickCenter(bk or 0.02)
						end
						function a5.performFirstPullPulse()
							if a5.pulseControllerKey("pull", 0.02) then
								return _T
							end
							if a5.pulseControllerKey("reel", 0.02) then
								return _T
							end
							return a5.clickCenter(0.02)
						end
					end
					do
						local function bk()
							local bl = {}
							local bm = a3.getCharacter()
							if bm then
								_tin(bl, bm)
							end
							if RT.BobberInstance and RT.BobberInstance.Parent then
								_tin(bl, RT.BobberInstance)
							end
							return bl
						end
						function a6.getWaterY()
							local fp = a4.get("FishingPrimary")
							if type(fp) == "table" and type(fp.GetWaterY) == "function" then
								local ok, wy = _pc(fp.GetWaterY, fp)
								if ok and type(wy) == "number" then
									return wy
								end
								local bl, bm = _pc(fp.GetWaterY)
								if bl and type(bm) == "number" then
									return bm
								end
							end
							local bl = a3.getRoot()
							if bl and workspace and workspace.Terrain then
								local bm = _RP.new()
								bm.FilterType = Enum.RaycastFilterType.Include
								bm.FilterDescendantsInstances = { workspace.Terrain }
								for i = 0, 11 do
									local bn = _mr(i * 30)
									local bo = _vn(math.cos(bn), 0, math.sin(bn))
									local bq =
										workspace:Raycast(bl.Position + bo * 24 + _vn(0, 35, 0), _vn(0, -120, 0), bm)
									if bq and bq.Material == Enum.Material.Water then
										return bq.Position.Y
									end
								end
							end
							if bl then
								return bl.Position.Y - 3
							end
							return 0
						end
						function a6.raycastGroundY(x, z, bl)
							if not workspace then
								return nil
							end
							local bm = _RP.new()
							bm.FilterType = Enum.RaycastFilterType.Exclude
							bm.FilterDescendantsInstances = bk()
							local bn = workspace:Raycast(_vn(x, 500, z), _vn(0, -500, 0), bm)
							if bn then
								return bn.Position.Y + (_tn(bl) or 0)
							end
							return nil
						end
						function a6.isOpenWaterPoint(bl, bm, bn, bo)
							if not workspace or not bl or not bm then
								return _F
							end
							local wy = _tn(bo) or a6.getWaterY()
							local bq = bl + bm * bn
							local br = _RP.new()
							br.FilterType = Enum.RaycastFilterType.Exclude
							local bs = bk()
							if workspace.Terrain then
								_tin(bs, workspace.Terrain)
							end
							br.FilterDescendantsInstances = bs
							local bt = workspace:Raycast(_vn(bq.X, wy + 100, bq.Z), _vn(0, -100, 0), br)
							if bt ~= nil then
								return _F
							end
							if workspace.Terrain then
								local bu = _RP.new()
								bu.FilterType = Enum.RaycastFilterType.Include
								bu.FilterDescendantsInstances = { workspace.Terrain }
								local bw = workspace:Raycast(_vn(bq.X, wy + 40, bq.Z), _vn(0, -90, 0), bu)
								if bw then
									return bw.Material == Enum.Material.Water
								end
							end
							return _T
						end
						function a6.findBestOpenWaterDirection(bl, bm)
							if not bl then
								return nil, 0
							end
							local bn = a6.getWaterY()
							local bo = _mx(5, _tn(a3.getFlag("WaterProbeStepDeg", 15)) or 15)
							local bq = _tn(a3.getFlag("CastDistance", 28)) or 28
							local br = _vn(bm.X, 0, bm.Z)
							if br.Magnitude < 0.01 then
								br = _vn(0, 0, -1)
							else
								br = br.Unit
							end
							local bs = math.atan2(br.Z, br.X)
							local bt = _mf(360 / bo)
							local bu = nil
							local bw = -math.huge
							for bx = 0, bt - 1 do
								local by = (bx % 2 == 0) and (bx / 2) or -((bx + 1) / 2)
								local bz = bs + _mr(by * bo)
								local bA = _vn(math.cos(bz), 0, math.sin(bz))
								local bB = a6.isOpenWaterPoint(bl, bA, _mx(12, bq * 0.55), bn)
								local bC = a6.isOpenWaterPoint(bl, bA, bq, bn)
								local bD = a6.isOpenWaterPoint(bl, bA, bq + 10, bn)
								if bC or (bB and bD) then
									local bE = 0
									if bB then
										bE += 2
									end
									if bC then
										bE += 4
									end
									if bD then
										bE += 2
									end
									local bF = _mc(br:Dot(bA), -1, 1)
									bE += bF * 1.5
									if bE > bw then
										bw = bE
										bu = bA
									end
								end
							end
							return bu, bw
						end
						function a6.isAimingAtWater()
							local bl = a3.getRoot()
							if not bl then
								return _F
							end
							local bm = a6.getWaterY()
							local bn = _tn(a3.getFlag("CastDistance", 28)) or 28
							local bo = bl.CFrame.LookVector
							local bq = _vn(bo.X, 0, bo.Z)
							if bq.Magnitude < 0.01 then
								return _F
							end
							bq = bq.Unit
							return a6.isOpenWaterPoint(bl.Position, bq, bn, bm)
						end
						function a6.aimTowardOpenWater(bl)
							local bm = a3.getRoot()
							if not bm then
								return _F
							end
							if a6.isAimingAtWater() then
								return _T
							end
							local bn = a6.findBestOpenWaterDirection(bm.Position, bm.CFrame.LookVector)
							if bn then
								bm.CFrame = _CF.lookAt(bm.Position, bm.Position + bn)
								return _T
							end
							if bl then
								local bo = a3.now()
								if bo - RT.LastWaterWarnAt >= 6.0 then
									RT.LastWaterWarnAt = bo
									a3.notify(
										"Aim At Water",
										"No open water in front of you, move closer to the shore",
										3.5
									)
								end
							end
							return _F
						end
					end
					do
						local function bk(bl)
							if type(bl) ~= "string" then
								return "Idling"
							end
							local bm = _slw(bl)
							if bm == "idling" or bm == "idle" or bm == "none" then
								return "Idling"
							elseif bm == "casting" or bm == "cast" or bm == "charging" then
								return "Casting"
							elseif bm == "waiting" or bm == "bobber" or bm == "floating" then
								return "Waiting"
							elseif bm == "biting" or bm == "bite" or bm == "hooked" then
								return "Biting"
							elseif bm == "firstpull" or bm == "first_pull" then
								return "FirstPull"
							elseif bm == "reeling" or bm == "reel" or bm == "fighting" or bm == "minigame" then
								return "Reeling"
							elseif bm == "caught" or bm == "catch" or bm == "result" then
								return "Caught"
							end
							return bl
						end
						function a7.getFishingState()
							local fp = a4.get("FishingPrimary")
							if type(fp) == "table" and type(fp.GetState) == "function" then
								local ok, st = _pc(fp.GetState, fp)
								if ok and type(st) == "string" and #st > 0 then
									return bk(st)
								end
								local bl, bm = _pc(fp.GetState)
								if bl and type(bm) == "string" and #bm > 0 then
									return bk(bm)
								end
							end
							if aY then
								local bl = aY:GetAttribute("FishingState") or aY:GetAttribute("State")
								if type(bl) == "string" and #bl > 0 then
									return bk(bl)
								end
							end
							local bl = a3.getPlayerGui()
							if bl then
								local bm = bl:FindFirstChild("FishCatchResult", _T)
								if bm and (not bm:IsA("GuiObject") or bm.Visible) then
									return "Caught"
								end
								local bn = bl:FindFirstChild("FishQTEPrompt", _T)
								if bn and (not bn:IsA("GuiObject") or bn.Visible) then
									return "Reeling"
								end
							end
							return "Idling"
						end
						function a7.onStateTransition(bl)
							local st = bk(bl)
							local bm = a3.now()
							if st ~= RT.FishingState then
								RT.PreviousState = RT.FishingState
								RT.FishingState = st
								RT.StateEnteredAt = bm
							end
							if st == "Idling" then
								RT.LastIdleAt = bm
								RT.FinisherReached = _F
								RT.FirstPullDone = _F
								RT.FirstPullCount = 0
								RT.BobberBiteDetected = _F
								RT.BobberBiteReacted = _F
								RT.BobberRestY = nil
								RT.FishStallSamples = 0
								RT.LastFishProgress = nil
								aI.IsFightingFish = _F
							elseif st == "FirstPull" then
								RT.FirstPullDone = _F
								RT.FirstPullCount = 0
								RT.FinisherReached = _F
								aI.IsFightingFish = _T
							elseif st == "Caught" then
								RT.LastCatchAt = bm
								RT.FinisherReached = _F
								aI.IsFightingFish = _F
							elseif st == "Reeling" then
								aI.IsFightingFish = _T
								return
							elseif st == "Casting" or st == "Waiting" or st == "Biting" then
								RT.FinisherReached = _F
								aI.IsFightingFish = (st == "Biting")
							end
						end
						function a7.hasSkillBookEquipped()
							local bl = a4.getPlayerData()
							if type(bl) == "table" and type(bl.Rods) == "table" and bl.RodEquip ~= nil then
								local bm = bl.Rods[bl.RodEquip]
								local bn = bm and (bm.BookSlots or bm.SkillSlots or bm.skillSlots)
								if type(bn) == "table" then
									for _, bo in _pr(bn) do
										if bo ~= nil and bo ~= "" and bo ~= "None" then
											return _T
										end
									end
									return _F
								end
							end
							local bm = a3.getCharacter()
							if bm then
								for _, bn in _ip(bm:GetChildren()) do
									if bn:IsA("Tool") and (bn.Name:lower():find("rod") or bn:GetAttribute("RodId")) then
										local bo = bn:GetAttribute("BookSlot1") or bn:GetAttribute("SkillBook")
										if bo ~= nil and bo ~= "" and bo ~= "None" then
											return _T
										end
									end
								end
							end
							return _T
						end
						function a7.scoreRod(bl)
							local bm = a4.getRodById(bl)
							local bn = a4.get("RodShopConfig")
							local bo = type(bn) == "table" and bn[bl] or nil
							local bq = 0
							if type(bm) == "table" then
								bq = a3.getRarityRank(bm.rarity or bm.Rarity) * 1000000
							end
							local br = 0
							if type(bo) == "table" then
								br = _tn(bo.price or bo.Price) or 0
							elseif type(bm) == "table" then
								br = _tn(bm.price or bm.Price) or 0
							end
							return bq + br
						end
						function a7.equipBestRod()
							local bl = a4.getPlayerData()
							if type(bl) ~= "table" or type(bl.Rods) ~= "table" then
								return a3.fireRemote({ "Equipment/Equip", "EquipBestRod" }, "Rod")
							end
							local bm = nil
							local bn = -1
							for bo, bq in _pr(bl.Rods) do
								if bq then
									local sc = a7.scoreRod(bo)
									if sc > bn then
										bn = sc
										bm = bo
									end
								end
							end
							if not bm or bm == bl.RodEquip then
								return _F
							end
							if a7.getFishingState() ~= "Idling" then
								return _F
							end
							local ok = a3.fireRemote({ "Equipment/Equip", "EquipRod" }, "Rod", bm)
							if ok then
								local bo = a4.getRodById(bm)
								local bq = (type(bo) == "table" and (bo.name or bo.Name)) or _ts(bm)
								a3.notify("Auto Equip Best Rod", "Switched to the " .. _ts(bq), 3)
							end
							return ok
						end
						function a7.getEquippedRodTool()
							local bl = a3.getCharacter()
							if not bl then
								return nil
							end
							for _, bm in _ip(bl:GetChildren()) do
								if
									bm:IsA("Tool") and (bm.Name:lower():find("rod") or bm:GetAttribute("RodId") ~= nil)
								then
									return bm
								end
							end
							return nil
						end
						function a7.ensureRodOut()
							local bl = a7.getEquippedRodTool()
							if bl then
								return _T, bl
							end
							local bp = a3.getBackpack()
							local bm = a3.getHumanoid()
							if bp and bm then
								for _, bn in _ip(bp:GetChildren()) do
									if
										bn:IsA("Tool") and (
											bn.Name:lower():find("rod") or bn:GetAttribute("RodId") ~= nil
										)
									then
										_pc(bm.EquipTool, bm, bn)
										return _T, bn
									end
								end
							end
							return _F, nil
						end
						function a7.getBagCounts()
							local bl = a4.getPlayerData()
							local bm = 0
							local bn = nil
							if type(bl) == "table" then
								local bo = bl.Inventory
								local bq = bo and (bo.Fishes or bo.Fish)
								if type(bq) == "table" then
									for _ in _pr(bq) do
										bm += 1
									end
								end
								bn = _tn(bl.MaxFishStorage or bl.BagCapacity or bl.MaxStorage)
							end
							local bo = a4.get("FishStorageRules")
							if not bn and type(bo) == "table" then
								if type(bo.GetCapacity) == "function" and bl then
									local ok, bq = _pc(bo.GetCapacity, bl)
									if ok and _tn(bq) then
										bn = _tn(bq)
									end
								elseif _tn(bo.DefaultCapacity) then
									bn = _tn(bo.DefaultCapacity)
								end
							end
							if aY then
								local bq = _tn(aY:GetAttribute("BagCapacity") or aY:GetAttribute("MaxFish"))
								if bq then
									bn = bq
								end
							end
							local bq = (bn ~= nil and bn > 0 and bm >= bn)
							return bm, bn, bq
						end
						function a7.bindPrimarySignals()
							if RT.SignalsBound then
								return
							end
							RT.SignalsBound = _T
							local fp = a4.get("FishingPrimary")
							if type(fp) == "table" then
								if fp.StateChanged and type(fp.StateChanged.Connect) == "function" then
									a3.trackConn(
										"PrimaryStateChanged",
										fp.StateChanged:Connect(function(bl)
											a7.onStateTransition(bl)
										end)
									)
								end
								if fp.PullBarUpdated and type(fp.PullBarUpdated.Connect) == "function" then
									a3.trackConn(
										"PrimaryPullBarUpdated",
										fp.PullBarUpdated:Connect(function(bl, bm)
											local bn = _tn(bl)
											if bn then
												RT.LastPullBarValue = RT.PullBarValue
												RT.PullBarValue = bn
												if bm ~= nil then
													RT.PullBarDir = _tn(bm) or 1
												elseif bn >= RT.LastPullBarValue then
													RT.PullBarDir = 1
												else
													RT.PullBarDir = -1
												end
											end
										end)
									)
								end
								if fp.LuckBarUpdated and type(fp.LuckBarUpdated.Connect) == "function" then
									a3.trackConn(
										"PrimaryLuckBarUpdated",
										fp.LuckBarUpdated:Connect(function(bl)
											local bm = _tn(bl)
											if bm then
												RT.LuckBarValue = bm
											end
										end)
									)
								end
								if
									fp.OnFinisherGateReached
									and type(fp.OnFinisherGateReached.Connect) == "function"
								then
									a3.trackConn(
										"PrimaryFinisherGate",
										fp.OnFinisherGateReached:Connect(function()
											RT.FinisherReached = _T
										end)
									)
								end
							end
							if aY and type(aY.GetAttributeChangedSignal) == "function" then
								a3.trackConn(
									"AttrFishingState",
									aY:GetAttributeChangedSignal("FishingState"):Connect(function()
										local bl = aY:GetAttribute("FishingState")
										if type(bl) == "string" then
											a7.onStateTransition(bl)
										end
									end)
								)
							end
						end
					end
					do
						function a8.readChargeProgress()
							if RT.LuckBarValue and RT.LuckBarValue > 0 then
								return _mc(RT.LuckBarValue, 0, 1)
							end
							local bk = a3.getPlayerGui()
							if bk then
								for _, bl in _ip({ "CastBar", "PowerBar", "CastPower", "ChargeBar", "LuckBar" }) do
									local bm = bk:FindFirstChild(bl, _T)
									if bm and bm:IsA("GuiObject") and bm.Visible then
										local bn = bm:FindFirstChild("Fill", _T)
											or bm:FindFirstChild("Bar", _T)
											or bm:FindFirstChild("Indicator", _T)
										if bn and bn:IsA("GuiObject") then
											local sY = bn.Size.Y.Scale
											local sX = bn.Size.X.Scale
											if sY > 0 and sY <= 1 and sX >= 0.8 then
												return _mc(sY, 0, 1)
											elseif sX > 0 and sX <= 1 then
												return _mc(sX, 0, 1)
											end
										end
									end
								end
							end
							return nil
						end
						function a8.canCast()
							local bk = a3.getCharacter()
							local bl = a3.getRoot()
							local bm = a3.getHumanoid()
							if not bk or not bl or not bm or bm.Health <= 0 then
								return _F, "no_character"
							end
							local _, _, bn = a7.getBagCounts()
							if bn then
								if a3.getFlag("SellWhenFull", _F) then
									bi.handleBagFullAutoSell()
								else
									local bo = a3.now()
									if bo - RT.LastBagWarnAt >= 8.0 then
										RT.LastBagWarnAt = bo
										a3.notify(
											"Bag Full",
											"Your bag is full, sell your fish or turn on Auto Sell",
											4
										)
									end
								end
								return _F, "bag_full"
							end
							if a3.getFlag("RequireSkillBook", _T) and not a7.hasSkillBookEquipped() then
								if a3.getFlag("AutoBookBeforeCast", _T) or a3.getFlag("AutoEquipBooks", _F) then
									a3.fireRemote({ "EquipBook", "Equipment/Equip" }, "BestBooks")
								else
									local bo = a3.now()
									if bo - RT.LastBookWarnAt >= 8.0 then
										RT.LastBookWarnAt = bo
										a3.notify(
											"Skill Book Required",
											"You need a skill book on your rod to cast. Roll one or turn on Auto Equip Books",
											4
										)
									end
								end
								return _F, "no_book"
							end
							if a3.getFlag("AutoEquipBestRod", _F) then
								a7.equipBestRod()
							end
							if a3.getFlag("KeepRodOut", _F) then
								local bo = a7.ensureRodOut()
								if not bo then
									return _F, "no_rod"
								end
							elseif not a7.getEquippedRodTool() then
								a7.ensureRodOut()
							end
							if a3.getFlag("AimAtWater", _F) then
								if not a6.aimTowardOpenWater(_T) then
									return _F, "no_water"
								end
							end
							return _T, "ok"
						end
						function a8.executeCast()
							local bk = _ts(a3.getFlag("CastMode", "Auto"))
							if bk == "Manual" then
								return _F
							end
							local bl = a3.now()
							local bm = _mx(0.25, _tn(a3.getFlag("CastCooldownSec", 0.45)) or 0.45)
							if bl - RT.LastCastAt < bm then
								return _F
							end
							local bn = a8.canCast()
							if not bn then
								return _F
							end
							RT.LastCastAt = bl
							RT.FirstPullDone = _F
							RT.FirstPullCount = 0
							RT.BobberBiteDetected = _F
							RT.BobberBiteReacted = _F
							RT.BobberRestY = nil
							if bk == "Perfect" then
								local bo = _mc(_tn(a3.getFlag("CastPower", 0.96)) or 0.96, 0.5, 1.0)
								local bq = _mc(_tn(a3.getFlag("CastChargeSec", 0.42)) or 0.42, 0.1, 1.5)
								RT.CastCharging = _T
								RT.CastChargeStartedAt = bl
								local br = a5.setControllerKey("cast", _T)
								if not br then
									a5.setMouseDown(_T)
								end
								local bs = a3.now()
								while RT.CastCharging and not S.Unloaded and not (aG and aG.Unloaded) do
									local bt = a3.now() - bs
									local bu = a8.readChargeProgress()
									if bu ~= nil and bu >= bo then
										break
									end
									if bt >= bq then
										break
									end
									if a7.getFishingState() ~= "Idling" and a7.getFishingState() ~= "Casting" then
										break
									end
									_tkw(0.015)
								end
								RT.CastCharging = _F
								if br then
									a5.setControllerKey("cast", _F)
								else
									a5.setMouseDown(_F)
								end
								return _T
							end
							return a5.performCastPulse(0.03)
						end
						function a8.readFirstPullProgress()
							if RT.PullBarValue and RT.PullBarValue > 0 then
								return _mc(RT.PullBarValue, 0, 1)
							end
							local bk = a3.getPlayerGui()
							if bk then
								for _, bl in _ip({ "FirstPullBar", "PullBar", "FirstPullPrompt", "LuckBar" }) do
									local bm = bk:FindFirstChild(bl, _T)
									if bm and bm:IsA("GuiObject") and bm.Visible then
										local bn = bm:FindFirstChild("Indicator", _T)
											or bm:FindFirstChild("Marker", _T)
											or bm:FindFirstChild("Cursor", _T)
										if bn and bn:IsA("GuiObject") then
											return _mc(1 - bn.Position.Y.Scale, 0, 1)
										end
									end
								end
							end
							return nil
						end
						function a8.stepFirstPull()
							if not a3.getFlag("AutoFirstPull", _F) then
								return _F
							end
							if aY and aY:GetAttribute("AutoFirstPull") ~= _T then
								_pc(function()
									aY:SetAttribute("AutoFirstPull", _T)
								end)
							end
							if RT.FirstPullDone then
								return _F
							end
							local st = a7.getFishingState()
							if st ~= "FirstPull" and st ~= "Biting" then
								return _F
							end
							local bk = _ts(a3.getFlag("FirstPullMode", "Instant"))
							local bl = a8.readFirstPullProgress()
							if bk == "Instant" then
								local bm = _tn(a3.getFlag("FirstPullTargetRatio", 0.94)) or 0.94
								if bl == nil or bl >= bm then
									RT.FirstPullDone = _T
									RT.FirstPullCount += 1
									a5.performFirstPullPulse()
									return _T
								end
							else
								local bm = _tn(a3.getFlag("FirstPullWindowMin", 0.85)) or 0.85
								local bn = _tn(a3.getFlag("FirstPullWindowMax", 0.98)) or 0.98
								if bl == nil then
									if (a3.now() - RT.StateEnteredAt) >= 0.08 then
										RT.FirstPullDone = _T
										RT.FirstPullCount += 1
										a5.performFirstPullPulse()
										return _T
									end
								elseif bl >= bm and bl <= bn then
									RT.FirstPullDone = _T
									RT.FirstPullCount += 1
									a5.performFirstPullPulse()
									return _T
								end
							end
							return _F
						end
					end
					do
						local bk = { "bobber", "float", "lure", "hook", "bait", "sinker" }
						local function bl(bm)
							local bn = _slw(_ts(bm or ""))
							for _, kw in _ip(bk) do
								if bn:find(kw, 1, _T) then
									return _T
								end
							end
							return _F
						end
						local function bm(bn)
							if not bn then
								return nil
							end
							if bn:IsA("BasePart") then
								return bn
							end
							if bn:IsA("Model") then
								return bn.PrimaryPart or bn:FindFirstChildWhichIsA("BasePart")
							end
							return nil
						end
						function a9.reset()
							RT.BobberInstance = nil
							RT.BobberRestY = nil
							RT.BobberPrevPos = nil
							RT.BobberBiteDetected = _F
							RT.BobberBiteAt = 0
							RT.BobberBiteReacted = _F
						end
						function a9.findPlayerBobber()
							if RT.BobberInstance and RT.BobberInstance.Parent then
								local bp = bm(RT.BobberInstance)
								if bp then
									return RT.BobberInstance, bp
								end
							end
							local bn = aY and aY.UserId
							local bo = aY and aY.Name
							local bq = a7.getEquippedRodTool()
							if bq then
								for _, br in _ip(bq:GetDescendants()) do
									if bl(br.Name) then
										local bs = bm(br)
										if bs and bs.Anchored == _F then
											RT.BobberInstance = br
											return br, bs
										end
									end
								end
							end
							local br = {}
							if workspace then
								for _, bs in _ip({ "Bobbers", "FishingBobbers", "Debris", "Effects", "VFX", "Temp" }) do
									local f = workspace:FindFirstChild(bs)
									if f then
										_tin(br, f)
									end
								end
								_tin(br, workspace)
							end
							local bs = a3.getRoot()
							local bt = nil
							local bu = nil
							local bw = 140
							for _, bx in _ip(br) do
								for _, by in _ip(bx:GetChildren()) do
									if bl(by.Name) then
										local bz = by:GetAttribute("OwnerUserId")
											or by:GetAttribute("UserId")
											or by:GetAttribute("Owner")
										local bA = _F
										if bz ~= nil then
											bA = (bz == bn or bz == bo)
										elseif bo and by.Name:find(bo, 1, _T) then
											bA = _T
										end
										local bB = bm(by)
										if bB then
											if bA then
												RT.BobberInstance = by
												return by, bB
											elseif bs then
												local d = (bB.Position - bs.Position).Magnitude
												if d < bw then
													bw = d
													bt = by
													bu = bB
												end
											end
										end
									end
								end
								if bt then
									break
								end
							end
							RT.BobberInstance = bt
							return bt, bu
						end
						function a9.hasBiteIndicatorUI()
							local bn = a3.getPlayerGui()
							if not bn then
								return _F
							end
							for _, bo in _ip({ "BitePrompt", "BiteIndicator", "Exclamation", "HookPrompt", "BiteAlert" }) do
								local bq = bn:FindFirstChild(bo, _T)
								if bq and (not bq:IsA("GuiObject") or bq.Visible) then
									return _T
								end
							end
							return _F
						end
						function a9.sampleMotion(dt)
							if not a3.getFlag("BobberShakeDetect", _T) then
								return _F
							end
							local bn, bo = a9.findPlayerBobber()
							if not bn or not bo then
								return a9.hasBiteIndicatorUI()
							end
							local bq = bo.Position
							if RT.BobberRestY == nil then
								if (a3.now() - RT.LastCastAt) >= 0.45 then
									RT.BobberRestY = bq.Y
									RT.BobberPrevPos = bq
								end
								return _F
							end
							local br = RT.BobberRestY - bq.Y
							local bs = RT.BobberPrevPos and (bq - RT.BobberPrevPos) or _V3.zero
							RT.BobberPrevPos = bq
							local bt = bs.Magnitude / _mx(dt or 0.016, 0.008)
							local bu = _tn(a3.getFlag("BobberShakeThreshold", 0.35)) or 0.35
							local bw = _tn(a3.getFlag("BobberSubmergeOffset", 0.45)) or 0.45
							local bx = bn:GetAttribute("Biting")
								or bn:GetAttribute("HasBite")
								or bn:GetAttribute("Hooked")
							if bx == _T or br >= bw or bs.Magnitude >= bu or bt >= 6.5 then
								return _T
							end
							for _, by in _ip(bn:GetDescendants()) do
								if by:IsA("ParticleEmitter") and by.Enabled then
									local bz = _slw(by.Name)
									if
										bz:find("splash", 1, _T)
										or bz:find("bite", 1, _T)
										or bz:find("bubble", 1, _T)
									then
										return _T
									end
								elseif by:IsA("Sound") and by.IsPlaying then
									local bz = _slw(by.Name)
									if bz:find("splash", 1, _T) or bz:find("bite", 1, _T) or bz:find("hook", 1, _T) then
										return _T
									end
								end
							end
							return a9.hasBiteIndicatorUI()
						end
						function a9.step(dt)
							local st = a7.getFishingState()
							if st ~= "Waiting" and st ~= "Casting" and st ~= "Biting" then
								return _F
							end
							if st == "Biting" then
								if not RT.BobberBiteDetected then
									RT.BobberBiteDetected = _T
									RT.BobberBiteAt = a3.now()
								end
							elseif a9.sampleMotion(dt) then
								if not RT.BobberBiteDetected then
									RT.BobberBiteDetected = _T
									RT.BobberBiteAt = a3.now()
								end
							end
							if RT.BobberBiteDetected and not RT.BobberBiteReacted then
								local bn = _mx(0, _tn(a3.getFlag("BiteReactionDelay", 0.04)) or 0.04)
								if (a3.now() - RT.BobberBiteAt) >= bn then
									RT.BobberBiteReacted = _T
									RT.LastBiteAt = a3.now()
									a5.performFirstPullPulse()
									return _T
								end
							end
							return _F
						end
						function a_.inspectMinigameGui()
							local bn = a3.getPlayerGui()
							if not bn then
								return nil
							end
							local bo = {
								active = _F,
								fishPos = 0.5,
								barPos = 0.5,
								barSize = 0.25,
								tension = 0.0,
								progress = RT.PullBarValue or 0,
							}
							for _, bq in _ip({
								"FishingMinigame",
								"ReelGui",
								"ReelingUI",
								"FishReelBar",
								"FishQTEPrompt",
								"FishingUI",
							}) do
								local br = bn:FindFirstChild(bq, _T)
								if br and (not br:IsA("GuiObject") or br.Visible) then
									bo.active = _T
									local bs = br:FindFirstChild("Fish", _T)
										or br:FindFirstChild("FishMarker", _T)
										or br:FindFirstChild("Target", _T)
									local bt = br:FindFirstChild("CatchBar", _T)
										or br:FindFirstChild("PlayerBar", _T)
										or br:FindFirstChild("Bar", _T)
									local bu = br:FindFirstChild("Tension", _T) or br:FindFirstChild("TensionFill", _T)
									local bw = br:FindFirstChild("Progress", _T)
										or br:FindFirstChild("ProgressFill", _T)
										or br:FindFirstChild("HealthFill", _T)
									if bs and bs:IsA("GuiObject") then
										bo.fishPos = _mc(
											bs.Position.X.Scale > 0 and bs.Position.X.Scale or bs.Position.Y.Scale,
											0,
											1
										)
									end
									if bt and bt:IsA("GuiObject") then
										bo.barPos = _mc(
											bt.Position.X.Scale > 0 and bt.Position.X.Scale or bt.Position.Y.Scale,
											0,
											1
										)
										bo.barSize = _mc(_mx(bt.Size.X.Scale, bt.Size.Y.Scale), 0.05, 0.9)
									end
									if bu and bu:IsA("GuiObject") then
										bo.tension = _mc(_mx(bu.Size.X.Scale, bu.Size.Y.Scale), 0, 1)
									end
									if bw and bw:IsA("GuiObject") then
										bo.progress = _mc(_mx(bw.Size.X.Scale, bw.Size.Y.Scale), 0, 1)
									end
									break
								end
							end
							return bo
						end
						function a_.computeHumanizedInterval(bn)
							local bo = _mx(0.02, _tn(a3.getFlag("ReelClickInterval", 0.045)) or 0.045)
							local bq = _mx(0, _tn(a3.getFlag("ReelJitterMs", 12)) or 12)
							local br = ((math.random() * 2) - 1) * (bq / 1000)
							if bn and bn.active then
								if bn.tension >= 0.92 then
									return _mx(0.14, bo * 3.0)
								end
								local bs = _tn(a3.getFlag("ReelDeadzone", 0.03)) or 0.03
								local bt = _mc(_tn(a3.getFlag("ReelTrackGain", 0.85)) or 0.85, 0.2, 1.5)
								local bu = bn.fishPos - bn.barPos
								if _ma(bu) <= bs then
									return _mx(0.05, bo * 1.2 + br)
								elseif bu > 0 then
									return _mx(0.02, (bo / bt) + br * 0.5)
								else
									return _mx(0.09, bo * 2.2 + _ma(br))
								end
							end
							return _mx(0.02, bo + br)
						end
						function a_.step()
							if not a3.getFlag("AutoReel", _F) then
								return _F
							end
							local st = a7.getFishingState()
							if st ~= "Reeling" then
								return _F
							end
							local bn = a3.now()
							local bo = _ts(a3.getFlag("ReelMode", "Instant"))
							local bq = a_.inspectMinigameGui()
							if bq and bq.active then
								if RT.LastFishProgress ~= nil and _ma(bq.progress - RT.LastFishProgress) < 0.002 then
									RT.FishStallSamples += 1
									if RT.FishStallSamples >= 16 then
										RT.FinisherReached = _T
									end
								else
									RT.FishStallSamples = 0
								end
								RT.LastFishProgress = bq.progress
							end
							local br
							if bo == "Instant" then
								if bq and bq.active and bq.tension >= 0.96 then
									br = 0.12
								else
									br = _mx(0.02, _tn(a3.getFlag("ReelClickInterval", 0.045)) or 0.045)
								end
							else
								br = a_.computeHumanizedInterval(bq)
							end
							if bn - RT.LastReelAt < br then
								return _F
							end
							RT.LastReelAt = bn
							a5.performReelPulse(0.018)
							return _T
						end
					end
					do
						local bk = {
							QTE_A = Enum.KeyCode.A,
							QTE_D = Enum.KeyCode.D,
							QTE_W = Enum.KeyCode.W,
							Left = Enum.KeyCode.A,
							Right = Enum.KeyCode.D,
							Up = Enum.KeyCode.W,
						}
						function ba.scanAndRespond()
							if not a3.getFlag("AutoCounter", _F) then
								return _F
							end
							local bl = a3.getPlayerGui()
							if not bl then
								return _F
							end
							local bm = bl:FindFirstChild("FishQTEPrompt", _T)
							if not bm or (bm:IsA("GuiObject") and not bm.Visible) then
								RT.LastQTEKey = nil
								return _F
							end
							local bn = nil
							local bo = nil
							for bq, kc in _pr(bk) do
								local br = bm:FindFirstChild(bq, _T)
								if br and br:IsA("GuiObject") and br.Visible then
									bn = kc
									bo = bq
									break
								end
							end
							if not bn then
								local bq = a4.get("FishingQTEContext")
								if type(bq) == "table" then
									local br = bq.CurrentDirection or bq.Direction or bq.ActiveKey
									if type(br) == "string" then
										local kc = bk[br] or bk["QTE_" .. string.upper(br)]
										if kc then
											bn = kc
											bo = br
										end
									end
								end
							end
							if not bn then
								return _F
							end
							local bq = a3.now()
							if RT.LastQTEKey == bo and (bq - RT.LastQTEAt) < 0.25 then
								return _F
							end
							RT.LastQTEKey = bo
							RT.LastQTEAt = bq
							local br = _mx(0, _tn(a3.getFlag("CounterDelay", 0.05)) or 0.05)
							if a3.getFlag("CounterHumanize", _T) then
								local bs = _mx(0, _tn(a3.getFlag("CounterReactionVariance", 0.02)) or 0.02)
								br = _mx(0, br + ((math.random() * 2) - 1) * bs)
							end
							_tkd(br, function()
								if S.Unloaded or (aG and aG.Unloaded) then
									return
								end
								if not a3.getFlag("AutoCounter", _F) then
									return
								end
								a5.pressKey(bn, 0.05)
							end)
							return _T
						end
						function bc.isFinisherPhase()
							if RT.FinisherReached then
								return _T
							end
							if aY then
								if
									aY:GetAttribute("FinisherActive") == _T
									or aY:GetAttribute("FinisherGateReached") == _T
								then
									RT.FinisherReached = _T
									return _T
								end
							end
							local bl = a3.getPlayerGui()
							if bl then
								for _, bm in _ip({ "FinisherPrompt", "FinisherGate", "FinisherLabel" }) do
									local bn = bl:FindFirstChild(bm, _T)
									if bn and (not bn:IsA("GuiObject") or bn.Visible) then
										RT.FinisherReached = _T
										return _T
									end
								end
							end
							return _F
						end
						function bc.getEquippedSkillSlots()
							local bl = {}
							local bm = a4.getPlayerData()
							if type(bm) == "table" and type(bm.Rods) == "table" and bm.RodEquip ~= nil then
								local bn = bm.Rods[bm.RodEquip]
								local bo = bn and (bn.BookSlots or bn.SkillSlots or bn.skillSlots)
								if type(bo) == "table" then
									for bq, br in _ip({ "Slot1", "Slot2", "Slot3", "Slot4" }) do
										local bs = bo[br] or bo[bq]
										if bs ~= nil and bs ~= "" and bs ~= "None" then
											bl[br] = bs
										end
									end
								end
							end
							return bl
						end
						function bc.castSlots(bl)
							if not a3.getFlag("AutoSkills", _F) then
								return _F
							end
							local st = a7.getFishingState()
							if st ~= "Reeling" then
								return _F
							end
							local bm = a3.getFlag("FinisherOnly", _F)
							local bn = bl or bc.isFinisherPhase()
							if bm and not bn then
								return _F
							end
							local bo = a3.now()
							local bq = _mx(0.1, _tn(a3.getFlag("SkillInterval", 0.5)) or 0.5)
							if bo - (aI.LastSkillAt or 0) < bq then
								return _F
							end
							aI.LastSkillAt = bo
							local br = bc.getEquippedSkillSlots()
							local bs = next(br) ~= nil
							_tks(function()
								for bt, bu in _ip({ "Slot1", "Slot2", "Slot3", "Slot4" }) do
									if S.Unloaded or (aG and aG.Unloaded) then
										return
									end
									if a7.getFishingState() ~= "Reeling" then
										return
									end
									if aY and aY:GetAttribute("SkillLocked") then
										return
									end
									if not bs or br[bu] ~= nil then
										a3.fireRemote({ "UseSkill", "Fishing/UseSkill", "SkillService/Use" }, bt)
										if bt < 4 then
											_tkw(0.2)
										end
									end
								end
							end)
							return _T
						end
					end
					do
						local bk = "KatalystHub/Fishing_Master/rejoin_spot.json"
						local function bl(cf)
							local bm = { cf:GetComponents() }
							return bm
						end
						local function bm(t)
							if type(t) ~= "table" or #t < 12 then
								return nil
							end
							return _cf(table.unpack(t, 1, 12))
						end
						function bd.saveCurrentSpot()
							local bn = a3.getRoot()
							if not bn then
								return _F
							end
							aI.SavedSpot = bn.CFrame
							if a3.getFlag("SpotPersistRejoin", _T) and type(writefile) == "function" and aR then
								aL("SaveRejoinSpot", function()
									if type(isfolder) == "function" and type(makefolder) == "function" then
										if not isfolder("KatalystHub") then
											makefolder("KatalystHub")
										end
										if not isfolder("KatalystHub/Fishing_Master") then
											makefolder("KatalystHub/Fishing_Master")
										end
									end
									local bo = aR:JSONEncode({
										placeId = game.PlaceId,
										cframe = bl(bn.CFrame),
										savedAt = os.time(),
									})
									writefile(bk, bo)
								end)
							end
							a3.notify("Fishing Spot", "Saved spot", 3)
							return _T
						end
						function bd.loadPersistedSpot()
							if aI.SavedSpot ~= nil then
								return aI.SavedSpot
							end
							if type(readfile) ~= "function" or not aR then
								return nil
							end
							local ok, bn = _pc(readfile, bk)
							if not ok or type(bn) ~= "string" or #bn == 0 then
								return nil
							end
							local bo, bq = _pc(aR.JSONDecode, aR, bn)
							if bo and type(bq) == "table" and bq.placeId == game.PlaceId then
								local cf = bm(bq.cframe)
								if cf then
									aI.SavedSpot = cf
									return cf
								end
							end
							return nil
						end
						function bd.goToSavedSpot()
							if not aI.SavedSpot then
								bd.loadPersistedSpot()
							end
							if not aI.SavedSpot then
								a3.notify("Fishing Spot", "Save a spot first", 3)
								return _F
							end
							if a7.getFishingState() ~= "Idling" or aI.IsFightingFish then
								a3.notify("Fishing Spot", "Finish this fish first", 3)
								return _F
							end
							local bn = a3.getRoot()
							local bo = a3.getCharacter()
							if bn and bo then
								bo:PivotTo(aI.SavedSpot)
								bn.CFrame = aI.SavedSpot
								return _T
							end
							return _F
						end
						function bd.isIslandUnlocked(bn)
							if bn == "island_starter" then
								return _T
							end
							local bo = a4.getPlayerData()
							if type(bo) ~= "table" then
								return _T
							end
							local bq = bo.UnlockedIslands or bo.unlockedIslands or bo.Islands
							if type(bq) ~= "table" then
								return _T
							end
							if bq[bn] ~= nil then
								return bq[bn] == _T
							end
							return _tfd(bq, bn) ~= nil
						end
						function bd.getCurrentIslandId()
							local bn = a4.get("IslandRegionController")
							if type(bn) == "table" and type(bn.GetCurrentIslandId) == "function" then
								local ok, id = _pc(bn.GetCurrentIslandId, bn)
								if ok and type(id) == "string" then
									return id
								end
							end
							return nil
						end
						function bd.sailToIsland(bn)
							local bo = bn or a3.getFlag("SelectedIsland", "Starter Island")
							local id = aZ[bo] or "island_starter"
							if not bd.isIslandUnlocked(id) then
								a3.notify("Islands", "Can't sail to " .. _ts(bo) .. " yet, unlock it first", 4)
								return _F
							end
							if a7.getFishingState() ~= "Idling" then
								a3.notify("Islands", "Finish this fish first", 3)
								return _F
							end
							local ok, bq = a3.fireRemote({ "Sail", "IslandService/Sail", "Ferry/Sail" }, id)
							if ok and bq ~= _F then
								a3.notify("Islands", "Sailing to " .. _ts(bo), 3.5)
								return _T
							end
							a3.notify("Islands", "Can't sail to " .. _ts(bo) .. " yet, unlock it first", 4)
							return _F
						end
						function bd.resolveNPCId(bn)
							if not bn then
								return nil
							end
							return bn:GetAttribute("NPCID")
								or bn:GetAttribute("npcId")
								or bn:GetAttribute("NpcName")
								or bn.Name
						end
						function bd.findNPCModel(bn)
							if not workspace then
								return nil
							end
							local bo = workspace:FindFirstChild("NPCs") or workspace
							for _, bq in _ip(bo:GetDescendants()) do
								if bq:IsA("Model") then
									local br = bd.resolveNPCId(bq)
									if bq.Name == bn or br == bn then
										return bq
									end
								end
							end
							return nil
						end
						function bd.approachModel(bn, bo)
							local bq = a3.getRoot()
							if not bq or not bn then
								return _F
							end
							local br = nil
							if bn:IsA("BasePart") then
								br = bn
							elseif bn:IsA("Model") then
								br = bn.PrimaryPart
									or bn:FindFirstChild("HumanoidRootPart")
									or bn:FindFirstChildWhichIsA("BasePart")
							end
							if br then
								bq.CFrame = br.CFrame * _cf(0, 0, bo or -4)
								return _T
							end
							local bs = bn:GetPivot().Position
							local bt = _vn(bq.Position.X - bs.X, 0, bq.Position.Z - bs.Z)
							local bu = bt.Magnitude > 1 and bt.Unit or _V3.zAxis
							bq.CFrame = _CF.lookAt(bs + bu * _ma(bo or 4), bs)
							return _T
						end
						function bd.runAtNPC(bn, bo)
							local bq = a3.getRoot()
							local br = a3.getCharacter()
							if not bq or not br then
								return nil
							end
							local bs = bd.findNPCModel(bn)
							if not bs then
								return nil
							end
							local bt = bq.CFrame
							local bu = nil
							if bd.approachModel(bs, -4) then
								_tkw(0.15)
								if type(bo) == "function" then
									local ok, bw = _pc(bo, bs)
									if ok then
										bu = bw
									end
								end
							end
							local bw = aI.SavedSpot or bt
							local bx = a3.getCharacter()
							if bx and bw then
								bx:PivotTo(bw)
							end
							return bu
						end
						function bd.stepStayOnSpot()
							if not a3.getFlag("StayOnSpot", _F) then
								return
							end
							if not aI.SavedSpot or aI.IsFightingFish then
								return
							end
							if a7.getFishingState() ~= "Idling" then
								return
							end
							local bn = a3.now()
							if bn - RT.LastSpotReturnAt < 0.8 then
								return
							end
							local bo = a3.getRoot()
							if not bo then
								return
							end
							local bq = _mx(4, _tn(a3.getFlag("SpotReturnThreshold", 18)) or 18)
							if (bo.Position - aI.SavedSpot.Position).Magnitude > bq then
								RT.LastSpotReturnAt = bn
								local br = a3.getCharacter()
								if br then
									br:PivotTo(aI.SavedSpot)
								end
								bo.CFrame = aI.SavedSpot
							end
						end
						function be.detectActiveWeather()
							local bn = "Clear"
							if workspace then
								local bo = workspace:GetAttribute("Weather")
									or workspace:GetAttribute("CurrentWeather")
									or workspace:GetAttribute("ActiveWeather")
								if type(bo) == "string" and #bo > 0 then
									bn = bo
								end
								for _, bq in _ip({ "Weather", "ActiveWeather", "WeatherEffects" }) do
									local br = workspace:FindFirstChild(bq)
									if br then
										for _, bs in _ip(br:GetChildren()) do
											if bs:IsA("ValueBase") and _ts(bs.Value) ~= "" then
												bn = _ts(bs.Value)
												break
											elseif bs.Name ~= "" then
												bn = bs.Name
											end
										end
									end
								end
							end
							if bn == "Clear" and aO then
								local bo = aO:GetAttribute("Weather") or aO:GetAttribute("ActiveWeather")
								if type(bo) == "string" and #bo > 0 then
									bn = bo
								end
							end
							if bn == "Clear" and aX then
								if aX:FindFirstChild("Rain") or aX.FogEnd < 400 then
									bn = "Rainy"
								end
							end
							RT.ActiveWeather = bn
							return bn
						end
						local bn = {
							"event",
							"whirlpool",
							"meteor",
							"lucky",
							"mythic",
							"divine",
							"boss",
							"shark",
							"aurora",
							"blood",
							"golden",
							"abyss",
							"storm",
						}
						local bo = { "pond", "pool", "zone", "spot", "lagoon", "oasis", "crater", "spring", "well" }
						local function bq(br, bs)
							local bt = _slw(_ts(br or ""))
							for _, kw in _ip(bs) do
								if bt:find(kw, 1, _T) then
									return _T, kw
								end
							end
							return _F, nil
						end
						function bf.scanActivePonds()
							RT.LastPondScanAt = a3.now()
							local br = be.detectActiveWeather()
							local bs = _slw(br)
							local bt = {}
							if not workspace then
								RT.ActivePonds = bt
								return bt
							end
							local bu = a3.getRoot()
							local bw = bu and bu.Position or _V3.zero
							local bx = _tn(a3.getFlag("EventPondScanRadius", 1400)) or 1400
							local by = {}
							for _, bz in _ip({
								"FishingZones",
								"FishingPonds",
								"Ponds",
								"Events",
								"ActiveEvents",
								"Whirlpools",
								"Zones",
								"Map",
							}) do
								local c = workspace:FindFirstChild(bz)
								if c then
									_tin(by, c)
								end
							end
							local bz = {}
							local function bA(bB, bC)
								if bz[bB] then
									return
								end
								bz[bB] = _T
								local bD = nil
								local bE = 24
								if bB:IsA("BasePart") then
									bD = bB.Position
									bE = _mx(12, _mn(bB.Size.X, bB.Size.Z) * 0.5 + 8)
								elseif bB:IsA("Model") then
									local bF, cf, sz = _pc(bB.GetBoundingBox, bB)
									if bF and cf then
										bD = cf.Position
										bE = _mx(12, _mn(sz.X, sz.Z) * 0.5 + 8)
									else
										bD = bB:GetPivot().Position
									end
								else
									return
								end
								local bF = (bD - bw).Magnitude
								if bF > bx then
									return
								end
								local bG = bB:GetAttribute("IsEvent") == _T or bB:GetAttribute("Event") ~= nil or bC
								local bH = bq(bB.Name, bn)
								local bI = bq(bB.Name, bo)
								local bJ = bB:GetAttribute("ZoneId")
									or bB:GetAttribute("PondId")
									or bB:GetAttribute("FishingZone")
								local bK = bB:GetAttribute("Weather") or bB:GetAttribute("RequiredWeather")
								local bL = _F
								if type(bK) == "string" and #bK > 0 then
									bL = (_slw(bK) == bs)
								elseif br ~= "Clear" and _slw(bB.Name):find(bs, 1, _T) then
									bL = _T
								end
								if bG or bH or bI or bJ ~= nil or bL then
									local bM = _tn(bB:GetAttribute("LuckMultiplier") or bB:GetAttribute("RarityBoost"))
										or 1
									_tin(
										bt,
										{
											instance = bB,
											name = _ts(bJ or bB.Name),
											position = bD,
											radius = bE,
											distance = bF,
											isEvent = (bG or bH) and _T or _F,
											isWeather = bL,
											multiplier = bM,
										}
									)
								end
							end
							for _, bB in _ip(by) do
								local bC = (bB.Name == "Events" or bB.Name == "ActiveEvents" or bB.Name == "Whirlpools")
								for _, bD in _ip(bB:GetChildren()) do
									bA(bD, bC)
								end
							end
							table.sort(bt, function(a, b)
								if a.isEvent ~= b.isEvent then
									return a.isEvent
								end
								if a.isWeather ~= b.isWeather then
									return a.isWeather
								end
								if a.multiplier ~= b.multiplier then
									return a.multiplier > b.multiplier
								end
								return a.distance < b.distance
							end)
							RT.ActivePonds = bt
							return bt
						end
						function bf.selectPriorityPond()
							local br = RT.ActivePonds
							if #br == 0 then
								br = bf.scanActivePonds()
							end
							if #br == 0 then
								RT.ActivePriorityPond = nil
								return nil
							end
							local bs = a3.getFlag("EventPondPriority", _T)
							local bt = a3.getFlag("WeatherPondPriority", _T)
							local bu = _ts(a3.getFlag("SpotMode", "Saved Spot"))
							local bw = _ts(a3.getFlag("SelectedPond", "Auto Nearest"))
							if bw ~= "Auto Nearest" and bw ~= "" then
								for _, bx in _ip(br) do
									if bx.name == bw then
										RT.ActivePriorityPond = bx
										return bx
									end
								end
							end
							if bs or bu == "Event Pond" then
								for _, bx in _ip(br) do
									if bx.isEvent then
										RT.ActivePriorityPond = bx
										return bx
									end
								end
							end
							if bt or bu == "Weather Pond" then
								for _, bx in _ip(br) do
									if bx.isWeather then
										RT.ActivePriorityPond = bx
										return bx
									end
								end
							end
							RT.ActivePriorityPond = br[1]
							return br[1]
						end
						function bf.moveToPondCastPosition(br)
							if not br or not br.position then
								return _F
							end
							if a7.getFishingState() ~= "Idling" or aI.IsFightingFish then
								return _F
							end
							local bs = a3.getRoot()
							local bt = a3.getCharacter()
							if not bs or not bt then
								return _F
							end
							local bu = br.position
							local bw = _mc((br.radius or 20) + 6, 14, 48)
							local bx = a6.getWaterY()
							local by = nil
							for i = 0, 11 do
								local bz = _mr(i * 30)
								local bA = _vn(math.cos(bz), 0, math.sin(bz))
								local bB = bu + bA * bw
								local bC = a6.raycastGroundY(bB.X, bB.Z, 3.2)
								if bC and bC >= bx - 0.5 then
									local bD = _vn(bu.X - bB.X, 0, bu.Z - bB.Z)
									if bD.Magnitude > 0.1 then
										bD = bD.Unit
										if a6.isOpenWaterPoint(_vn(bB.X, bC, bB.Z), bD, _mn(20, bw), bx) then
											local bE = _vn(bB.X, bC, bB.Z)
											by = _CF.lookAt(bE, bE + bD)
											break
										end
									end
								end
							end
							if not by then
								local bz = _vn(bs.Position.X - bu.X, 0, bs.Position.Z - bu.Z)
								local bA = bz.Magnitude > 1 and bz.Unit or _V3.zAxis
								local bB = bu + bA * bw
								local gy = a6.raycastGroundY(bB.X, bB.Z, 3.2) or bs.Position.Y
								bB = _vn(bB.X, gy, bB.Z)
								by = _CF.lookAt(bB, _vn(bu.X, gy, bu.Z))
							end
							if (bs.Position - by.Position).Magnitude > 10 then
								bt:PivotTo(by)
								bs.CFrame = by
							else
								bs.CFrame = _CF.lookAt(bs.Position, _vn(bu.X, bs.Position.Y, bu.Z))
							end
							return _T
						end
						function bh.getOwnedBaits()
							local br = {}
							local bs = a4.getPlayerData()
							if type(bs) == "table" then
								local bt = bs.Inventory
								local bu = (bt and (bt.Baits or bt.Bait)) or bs.Baits or bs.Bait
								if type(bu) == "table" then
									for k, v in _pr(bu) do
										local bw = type(v) == "table" and (_tn(v.count or v.amount or v.Quantity) or 1)
											or _tn(v)
											or (v == _T and 1 or 0)
										local id = type(v) == "table" and (v.id or v.baitId or k) or k
										if bw > 0 then
											local bx = a4.getBaitById(id)
											_tin(
												br,
												{
													id = id,
													name = (type(bx) == "table" and (bx.name or bx.Name)) or _ts(id),
													quantity = bw,
													luck = (type(bx) == "table" and (_tn(
														bx.luck or bx.Luck or bx.LuckBonus
													) or 0)) or 0,
													speed = (type(bx) == "table" and (_tn(
														bx.speed or bx.Speed or bx.LureSpeed
													) or 0)) or 0,
													rarity = (type(bx) == "table" and a3.getRarityRank(
														bx.rarity or bx.Rarity
													)) or 1,
												}
											)
										end
									end
								end
							end
							return br
						end
						function bh.scoreBait(br, bs)
							if bs == "Speed First" then
								return br.speed * 10000 + br.luck * 100 + br.rarity * 10 + br.quantity * 0.01
							elseif bs == "Quantity First" then
								return br.quantity * 10000 + br.luck * 100 + br.speed * 10
							end
							return br.luck * 10000 + br.rarity * 1000 + br.speed * 100 + br.quantity * 0.01
						end
						function bh.ensureBestBaitEquipped()
							if not a3.getFlag("AutoBaitSelect", _F) then
								return _F
							end
							if a7.getFishingState() ~= "Idling" then
								return _F
							end
							local br = a3.now()
							if br - RT.LastBaitCheckAt < 3.0 then
								return _F
							end
							RT.LastBaitCheckAt = br
							local bs = bh.getOwnedBaits()
							if #bs == 0 then
								return _F
							end
							local bt = _ts(a3.getFlag("SelectedBait", "Auto Best"))
							local bu = nil
							if bt ~= "Auto Best" and bt ~= "" then
								for _, bw in _ip(bs) do
									if bw.id == bt or bw.name == bt then
										bu = bw
										break
									end
								end
							end
							if not bu then
								local bw = _ts(a3.getFlag("BaitPriorityMode", "Luck First"))
								table.sort(bs, function(a, b)
									return bh.scoreBait(a, bw) > bh.scoreBait(b, bw)
								end)
								bu = bs[1]
							end
							if not bu then
								return _F
							end
							local bw = a4.getPlayerData()
							local bx = type(bw) == "table" and (bw.BaitEquip or bw.EquippedBait) or nil
							if bx == bu.id then
								return _T
							end
							local ok =
								a3.fireRemote({ "Equipment/Equip", "EquipBait", "BaitService/Equip" }, "Bait", bu.id)
							return ok
						end
					end
					do
						function bi.lockKeepRarityFish()
							if not a3.getFlag("AutoLockKeepRarities", _T) then
								return 0
							end
							local bk = a4.getPlayerData()
							if type(bk) ~= "table" or type(bk.Inventory) ~= "table" then
								return 0
							end
							local bl = bk.Inventory.Fishes or bk.Inventory.Fish
							if type(bl) ~= "table" then
								return 0
							end
							local bm = a3.getFlag("KeepRarities", {})
							if type(bm) ~= "table" then
								bm = {}
							end
							local bn = 0
							for bo, bq in _pr(bl) do
								if type(bq) == "table" and not bq.locked then
									local br = bq.fishId or bq.id or bq.Id
									local bs = a4.getFishById(br)
									local bt = (type(bs) == "table" and (bs.rarity or bs.Rarity))
										or bq.rarity
										or "Common"
									local bu = bq.isHuge == _T or bq.IsHuge == _T or bt == "Huge"
									local bw = (bm[bt] == _T) or (bu and bm.Huge == _T)
									if bw then
										local bx = bq.uid or bq.Uid or bq.UID or bo
										local ok = a3.fireRemote(
											{ "Lock", "LockFish", "FishService/Lock", "Inventory/Lock" },
											bx
										)
										if ok then
											bn += 1
										end
									end
								end
							end
							return bn
						end
						function bi.shouldSendWebhook(bk, bl)
							if not a3.getFlag("CatchAlerts", _F) then
								return _F
							end
							local bm = _ts(a3.getFlag("WebhookURL", ""))
							if #bm == 0 then
								return _F
							end
							if bl and a3.getFlag("NotifyHugeAlways", _T) then
								return _T
							end
							local bn = a3.getFlag("WebhookRarities", {})
							if type(bn) == "table" and next(bn) ~= nil then
								return bn[bk] == _T or (bl and bn.Huge == _T)
							end
							return a3.getRarityRank(bk) >= a3.getRarityRank("Legendary") or bl
						end
						function bi.dispatchWebhook(bk, bl, bm, bn, bo)
							local bq = _ts(a3.getFlag("WebhookURL", ""))
							if #bq == 0 or not aR then
								return
							end
							local br = (syn and syn.request) or http_request or request
							if type(br) ~= "function" then
								return
							end
							local bs = bn and "HUGE " or ""
							local bt = (type(bo) == "string" and #bo > 0) and (" [" .. bo .. "]") or ""
							local bu = type(bm) == "number" and _sf("%.2f kg", bm) or _ts(bm or "0 kg")
							aL("FishExtWebhook", function()
								br({
									Url = bq,
									Method = "POST",
									Headers = { ["Content-Type"] = "application/json" },
									Body = aR:JSONEncode({
										embeds = {
											{
												title = "Katalyst | Fishing Master Catch",
												description = _sf(
													"**%s%s%s** (%s) — %s",
													bs,
													_ts(bk),
													bt,
													_ts(bl),
													bu
												),
												color = bn and 16766720 or 5814783,
											},
										},
									}),
								})
							end)
						end
						function bi.recordCatch(bk, bl, bm, bn)
							local bo = a4.getFishById(bk)
							local bq = (type(bo) == "table" and (bo.name or bo.Name)) or _ts(bk or "Fish")
							local br = (type(bo) == "table" and (bo.rarity or bo.Rarity)) or "Common"
							local bs = bm == _T or br == "Huge"
							local bt = _tn(bl) or 0
							aI.FishLanded = (_tn(aI.FishLanded) or 0) + 1
							RT.RarityCounts[br] = (RT.RarityCounts[br] or 0) + 1
							RT.LastFishText = _sf("%s%s (%s, %.1f kg)", bs and "HUGE " or "", _ts(bq), _ts(br), bt)
							_tin(
								RT.SessionCatches,
								{ name = bq, rarity = br, weight = bt, isHuge = bs, mutation = bn, at = os.time() }
							)
							if #RT.SessionCatches > 50 then
								_trm(RT.SessionCatches, 1)
							end
							if type(aF.updateStatsLabel) == "function" then
								aF.updateStatsLabel()
							end
							if a3.getFlag("CatchAlerts", _F) or a3.getFlag("CatchToastNotify", _T) then
								local bu = bs and "HUGE " or ""
								a3.notify("Fish Landed", _sf("%s%s (%s, %.1f kg)", bu, _ts(bq), _ts(br), bt), 4)
							end
							if bi.shouldSendWebhook(br, bs) then
								_tks(bi.dispatchWebhook, bq, br, bt, bs, bn)
							end
						end
						function bi.syncInventoryDiff()
							local bk = a3.now()
							if bk - RT.LastInventorySyncAt < 1.2 then
								return
							end
							RT.LastInventorySyncAt = bk
							local bl = a4.getPlayerData()
							if type(bl) ~= "table" or type(bl.Inventory) ~= "table" then
								return
							end
							local bm = bl.Inventory.Fishes or bl.Inventory.Fish
							if type(bm) ~= "table" then
								return
							end
							if not RT.KnownFishInitialized then
								RT.KnownFishInitialized = _T
								for bn, bo in _pr(bm) do
									if type(bo) == "table" then
										local bq = _ts(bo.uid or bo.Uid or bo.UID or bn)
										RT.KnownFishUIDs[bq] = _T
									end
								end
								return
							end
							local bn = _F
							for bo, bq in _pr(bm) do
								if type(bq) == "table" then
									local br = _ts(bq.uid or bq.Uid or bq.UID or bo)
									if not RT.KnownFishUIDs[br] then
										RT.KnownFishUIDs[br] = _T
										bn = _T
										local bs = bq.fishId or bq.id or bq.Id
										local bt = bq.weight or bq.Weight or 0
										local bu = bq.isHuge == _T or bq.IsHuge == _T
										local bw = bq.mutation or bq.Mutation
										bi.recordCatch(bs, bt, bu, bw)
									end
								end
							end
							if bn and a3.getFlag("AutoLockKeepRarities", _T) then
								bi.lockKeepRarityFish()
							end
						end
						function bi.handleCatchPopup()
							local st = a7.getFishingState()
							if st ~= "Caught" then
								return _F
							end
							if a3.getFlag("SkipClick", _F) then
								a5.clickCenter(0.02)
								return _T
							end
							return _F
						end
						function bi.handleBagFullAutoSell()
							local bk = a3.now()
							if bk - RT.LastSellAttemptAt < 4.0 then
								return _F
							end
							if a7.getFishingState() ~= "Idling" or aI.IsFightingFish then
								return _F
							end
							RT.LastSellAttemptAt = bk
							if a3.getFlag("AutoLockKeepRarities", _T) then
								bi.lockKeepRarityFish()
								_tkw(0.1)
							end
							if a3.getFlag("SellAnywhere", _F) then
								local ok = a3.fireRemote({ "SellAll", "SellAllAnywhere", "FishSeller/SellAll" })
								if ok then
									aI.FishSold = (_tn(aI.FishSold) or 0) + 1
									if type(aF.updateStatsLabel) == "function" then
										aF.updateStatsLabel()
									end
								end
								return ok
							end
							local bl = bd.runAtNPC("npc_fish_seller", function()
								local ok = a3.fireRemote({ "SellAll", "SellAllAnywhere", "FishSeller/SellAll" })
								if ok then
									aI.FishSold = (_tn(aI.FishSold) or 0) + 1
									if type(aF.updateStatsLabel) == "function" then
										aF.updateStatsLabel()
									end
								end
								return ok
							end)
							return bl == _T
						end
						function bi.getSummaryText()
							local bk, bl = a7.getBagCounts()
							local bm = bl and _sf("%d/%d", bk, bl) or _ts(bk)
							return _sf(
								"State: %s | Landed: %d | Sold: %d | Bag: %s",
								_ts(RT.FishingState),
								_tn(aI.FishLanded) or 0,
								_tn(aI.FishSold) or 0,
								bm
							)
						end
					end
					do
						local function bk(bl, bm)
							if not aG or type(aG.Options) ~= "table" then
								return
							end
							local bn = aG.Options[bl]
							if type(bn) == "table" and type(bn.OnChanged) == "function" then
								bn:OnChanged(function(bo)
									bm(bo)
								end)
							end
						end
						local function bl(bm, bn, bo)
							if not bm or not a3.flagAvailable(bn) then
								return nil
							end
							local bq = bm:AddToggle(bn, bo)
							RT.RegisteredControls[bn] = bq
							return bq
						end
						local function bm(bn, bo, bq)
							if not bn or not a3.flagAvailable(bo) then
								return nil
							end
							local br = bn:AddSlider(bo, bq)
							RT.RegisteredControls[bo] = br
							return br
						end
						local function bn(bo, bq, br)
							if not bo or not a3.flagAvailable(bq) then
								return nil
							end
							local bs = bo:AddDropdown(bq, br)
							RT.RegisteredControls[bq] = bs
							return bs
						end
						function UI.buildExtensions()
							local bo = aH.FishingTab or aF.FishingTab
							if not bo then
								return
							end
							local bq = bo:AddGroupbox("Cast & Bobber Engine", "crosshair")
							bn(bq, "CastMode", {
								Text = "Cast Mode",
								Description = "Auto taps cast, Perfect charges the bar, Manual waits for your cast",
								Values = { "Auto", "Perfect", "Manual" },
								Default = aI.CastMode or "Auto",
								Callback = function(br)
									aI.CastMode = _ts(br or "Auto")
								end,
							})
							bm(bq, "CastPower", {
								Text = "Perfect Cast Power",
								Default = aI.CastPower or 0.96,
								Min = 0.50,
								Max = 1.00,
								Decimals = 2,
								Callback = function(br)
									aI.CastPower = _tn(br) or 0.96
								end,
							})
							bm(bq, "CastChargeSec", {
								Text = "Cast Charge Time",
								Default = aI.CastChargeSec or 0.42,
								Min = 0.10,
								Max = 1.50,
								Decimals = 2,
								Suffix = "s",
								Callback = function(br)
									aI.CastChargeSec = _tn(br) or 0.42
								end,
							})
							bl(bq, "BobberShakeDetect", {
								Text = "Bobber Bite Detector",
								Description = "Watches bobber drop, shake and splash to react right on bite",
								Default = aI.BobberShakeDetect ~= _F,
								Callback = function(br)
									aI.BobberShakeDetect = br
								end,
							})
							bm(bq, "BiteReactionDelay", {
								Text = "Bite Reaction Delay",
								Default = aI.BiteReactionDelay or 0.04,
								Min = 0.00,
								Max = 0.35,
								Decimals = 2,
								Suffix = "s",
								Callback = function(br)
									aI.BiteReactionDelay = _tn(br) or 0.04
								end,
							})
							bn(bq, "FirstPullMode", {
								Text = "First Pull Mode",
								Values = { "Instant", "Humanized" },
								Default = aI.FirstPullMode or "Instant",
								Callback = function(br)
									aI.FirstPullMode = _ts(br or "Instant")
								end,
							})
							bn(bq, "ReelMode", {
								Text = "Reel Bar Mode",
								Description = "Instant clicks at max rate; Humanized tracks the minigame bar",
								Values = { "Instant", "Humanized" },
								Default = aI.ReelMode or "Instant",
								Callback = function(br)
									aI.ReelMode = _ts(br or "Instant")
								end,
							})
							bm(bq, "ReelClickInterval", {
								Text = "Reel Click Interval",
								Default = aI.ReelClickInterval or 0.045,
								Min = 0.02,
								Max = 0.25,
								Decimals = 3,
								Suffix = "s",
								Callback = function(br)
									aI.ReelClickInterval = _tn(br) or 0.045
								end,
							})
							bl(bq, "CounterHumanize", {
								Text = "Humanize QTE Delay",
								Default = aI.CounterHumanize ~= _F,
								Callback = function(br)
									aI.CounterHumanize = br
								end,
							})
							bl(bq, "AutoBookBeforeCast", {
								Text = "Auto Equip Book Before Cast",
								Description = "Equips your best spare skill book if your rod has empty book slots",
								Default = aI.AutoBookBeforeCast ~= _F,
								Callback = function(br)
									aI.AutoBookBeforeCast = br
								end,
							})
							bq:AddButton({
								Text = "Aim At Open Water Now",
								Callback = function()
									a6.aimTowardOpenWater(_T)
								end,
							})
							local br = bo:AddGroupbox("Zones, Ponds & Bait", "compass")
							bn(br, "SpotMode", {
								Text = "Fishing Spot Mode",
								Values = { "Saved Spot", "Nearest Water", "Event Pond", "Weather Pond" },
								Default = aI.SpotMode or "Saved Spot",
								Callback = function(bs)
									aI.SpotMode = _ts(bs or "Saved Spot")
								end,
							})
							bl(br, "EventPondPriority", {
								Text = "Prioritize Event Ponds",
								Description = "Moves to active whirlpool or event ponds when they spawn",
								Default = aI.EventPondPriority ~= _F,
								Callback = function(bs)
									aI.EventPondPriority = bs
								end,
							})
							bl(br, "WeatherPondPriority", {
								Text = "Prioritize Weather Ponds",
								Description = "Prefers ponds boosted by the current server weather",
								Default = aI.WeatherPondPriority ~= _F,
								Callback = function(bs)
									aI.WeatherPondPriority = bs
								end,
							})
							bl(br, "SpotPersistRejoin", {
								Text = "Persist Saved Spot",
								Description = "Saves your spot to disk so it loads back after a rejoin",
								Default = aI.SpotPersistRejoin ~= _F,
								Callback = function(bs)
									aI.SpotPersistRejoin = bs
								end,
							})
							bl(br, "AutoBaitSelect", {
								Text = "Auto Select Bait",
								Description = "Equips your best bait automatically between casts",
								Default = aI.AutoBaitSelect == _T,
								Callback = function(bs)
									aI.AutoBaitSelect = bs
								end,
							})
							bn(br, "BaitPriorityMode", {
								Text = "Bait Priority",
								Values = { "Luck First", "Speed First", "Quantity First" },
								Default = aI.BaitPriorityMode or "Luck First",
								Callback = function(bs)
									aI.BaitPriorityMode = _ts(bs or "Luck First")
								end,
							})
							br:AddButton({
								Text = "Scan & Move To Priority Pond",
								Callback = function()
									local bs = bf.scanActivePonds()
									local bt = bf.selectPriorityPond()
									if bt then
										bf.moveToPondCastPosition(bt)
										a3.notify(
											"Priority Pond",
											_sf("Moved to %s (%d active)", _ts(bt.name), #bs),
											3.5
										)
									else
										a3.notify(
											"Priority Pond",
											"No special ponds detected nearby (" .. _ts(RT.ActiveWeather) .. ")",
											3
										)
									end
								end,
							})
							RT.UI.PondLabel = br:AddLabel("Weather: Clear | Pond: None")
							local bs = bo:AddGroupbox("Catch Telemetry & Locks", "bar-chart-3")
							bl(bs, "AutoLockKeepRarities", {
								Text = "Auto Lock Kept Rarities",
								Description = "Automatically locks fish in Keep Rarities before selling",
								Default = aI.AutoLockKeepRarities ~= _F,
								Callback = function(bt)
									aI.AutoLockKeepRarities = bt
								end,
							})
							bl(bs, "CatchToastNotify", {
								Text = "Catch Toast Notifications",
								Description = "Shows name, rarity and weight when you land a fish",
								Default = aI.CatchToastNotify ~= _F,
								Callback = function(bt)
									aI.CatchToastNotify = bt
								end,
							})
							bs:AddButton({
								Text = "Lock Kept Rarities Now",
								Callback = function()
									local bt = bi.lockKeepRarityFish()
									a3.notify("Fish Lock", _sf("Locked %d matching fish", bt), 3)
								end,
							})
							RT.UI.StateLabel = bs:AddLabel("State: Idling | Landed: 0 | Sold: 0")
							RT.UI.LastCatchLabel = bs:AddLabel("Last Catch: None yet")
							bk("AutoFish", function(v)
								aI.AutoFish = v and _T or _F
								if not v then
									RT.CastCharging = _F
									a5.releaseAllHeld()
								end
							end)
							bk("AutoReel", function(v)
								aI.AutoReel = v and _T or _F
							end)
							bk("AutoFirstPull", function(v)
								aI.AutoFirstPull = v and _T or _F
							end)
							bk("AimAtWater", function(v)
								aI.AimAtWater = v and _T or _F
							end)
							bk("AutoCounter", function(v)
								aI.AutoCounter = v and _T or _F
							end)
							bk("AutoSkills", function(v)
								aI.AutoSkills = v and _T or _F
							end)
							bk("FinisherOnly", function(v)
								aI.FinisherOnly = v and _T or _F
							end)
							bk("StayOnSpot", function(v)
								aI.StayOnSpot = v and _T or _F
							end)
							bk("SellWhenFull", function(v)
								aI.SellWhenFull = v and _T or _F
							end)
						end
						aF.aimTowardOpenWater = function()
							return a6.aimTowardOpenWater(_F)
						end
						aF.getFishingState = function()
							return a7.getFishingState()
						end
						aF.handleFishingQTE = function()
							return ba.scanAndRespond()
						end
						aF.useRodSkills = function(bo)
							return bc.castSlots(bo)
						end
						aF.equipRodFromBackpack = function()
							return a7.ensureRodOut()
						end
						aF.findNPCModel = function(bo)
							return bd.findNPCModel(bo)
						end
						aF.teleportToNPC = function(bo)
							local bq = bd.findNPCModel(bo)
							return bd.approachModel(bq, -4)
						end
						aF.sendCatchWebhook = function(bo, bq, br)
							return bi.dispatchWebhook(bo, bq, br, bq == "Huge", nil)
						end
					end
					do
						function bj.updateLabels()
							local bk = a3.now()
							if bk - RT.LastLabelUpdateAt < 0.45 then
								return
							end
							RT.LastLabelUpdateAt = bk
							if RT.UI.StateLabel then
								_pc(RT.UI.StateLabel.SetText, RT.UI.StateLabel, bi.getSummaryText())
							end
							if RT.UI.LastCatchLabel then
								_pc(
									RT.UI.LastCatchLabel.SetText,
									RT.UI.LastCatchLabel,
									"Last Catch: " .. _ts(RT.LastFishText)
								)
							end
							if RT.UI.PondLabel then
								local bl = RT.ActivePriorityPond and RT.ActivePriorityPond.name or "None"
								_pc(
									RT.UI.PondLabel.SetText,
									RT.UI.PondLabel,
									_sf("Weather: %s | Pond: %s", _ts(RT.ActiveWeather), _ts(bl))
								)
							end
						end
						function bj.stepFishingFSM(dt)
							local bk = a7.getFishingState()
							a7.onStateTransition(bk)
							local bl = a3.getFlag("AutoFish", _F)
							local bm = _ts(a3.getFlag("SpotMode", "Saved Spot"))
							if bk == "FirstPull" or bk == "Biting" then
								a8.stepFirstPull()
							end
							if bk == "Waiting" or bk == "Biting" then
								if bl or a3.getFlag("AutoFirstPull", _F) then
									a9.step(dt)
								end
							end
							if bk == "Reeling" then
								if a3.getFlag("AutoCounter", _F) then
									ba.scanAndRespond()
								end
								if a3.getFlag("AutoSkills", _F) then
									bc.castSlots(_F)
								end
								if bl or a3.getFlag("AutoReel", _F) then
									a_.step()
								end
							end
							if not bl then
								return
							end
							if bk == "Caught" then
								bi.handleCatchPopup()
								return
							end
							if bk == "Idling" then
								if bm == "Event Pond" or bm == "Weather Pond" then
									local bn = bf.selectPriorityPond()
									if
										bn
										and (
											(bm == "Event Pond" and bn.isEvent)
											or (bm == "Weather Pond" and bn.isWeather)
											or a3.getFlag("EventPondPriority", _T)
										)
									then
										bf.moveToPondCastPosition(bn)
									end
								end
								bh.ensureBestBaitEquipped()
								a8.executeCast()
							end
						end
						function bj.step(dt)
							if S.Unloaded or (aG and aG.Unloaded) or not aY then
								return
							end
							local bk = a3.now()
							if bk - RT.LastPondScanAt >= 4.0 then
								bf.scanActivePonds()
								bf.selectPriorityPond()
							end
							if bk - RT.LastLockSweepAt >= 2.5 then
								RT.LastLockSweepAt = bk
								if a3.getFlag("AutoLockKeepRarities", _T) then
									bi.lockKeepRarityFish()
								end
								if a3.getFlag("SellWhenFull", _F) then
									local _, _, bl = a7.getBagCounts()
									if bl then
										bi.handleBagFullAutoSell()
									end
								end
							end
							bi.syncInventoryDiff()
							bd.stepStayOnSpot()
							bj.stepFishingFSM(dt)
							bj.updateLabels()
						end
						if aY and type(aY.CharacterAdded) == "userdata" then
							a3.trackConn(
								"CharacterAddedSpot",
								aY.CharacterAdded:Connect(function()
									a9.reset()
									RT.FishingState = "Idling"
									aI.IsFightingFish = _F
									if a3.getFlag("StayOnSpot", _F) and aI.SavedSpot then
										_tkd(0.6, function()
											if not S.Unloaded and a3.getFlag("StayOnSpot", _F) then
												bd.goToSavedSpot()
											end
										end)
									end
								end)
							)
						end
						UI.buildExtensions()
						a4.resolve(_F)
						a7.bindPrimarySignals()
						if a3.getFlag("SpotPersistRejoin", _T) then
							bd.loadPersistedSpot()
						end
						bf.scanActivePonds()
						if type(S.StepHooks) == "table" then
							_tin(S.StepHooks, {
								name = "Module02_AutoFishCastReelSpots",
								fn = function(dt)
									aL("Module02_Step", bj.step, dt)
								end,
							})
						end
						if type(S.UnloadHooks) == "table" then
							_tin(S.UnloadHooks, function()
								RT.CastCharging = _F
								aI.AutoFish = _F
								aI.IsFightingFish = _F
								a5.releaseAllHeld()
								a9.reset()
								a3.disconnectAll()
								table.clear(RT.RegisteredControls)
							end)
						end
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
					local aG = aF.Players or game:GetService("Players")
					local aH = aF.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local aI = aF.RunService or game:GetService("RunService")
					local aJ = aF.HttpService or game:GetService("HttpService")
					local aK = aF.TeleportService or game:GetService("TeleportService")
					local aL = aF.UserInputService or game:GetService("UserInputService")
					local aM = aF.VirtualInputManager or game:GetService("VirtualInputManager")
					local aN = aF.CollectionService
					if not aN then
						_pc(function()
							aN = game:GetService("CollectionService")
						end)
					end
					local aO = aF.TweenService
					if not aO then
						_pc(function()
							aO = game:GetService("TweenService")
						end)
					end
					local aP = aF.LocalPlayer or (aG and aG.LocalPlayer)
					local aQ = aF.Library
					local aR = aF.Window
					local aS = aF.Tabs or {}
					local S = aF.S
						or {
							State = {},
							Connections = {},
							TempConnections = {},
							StepHooks = {},
							RenderHooks = {},
							UnloadHooks = {},
							Unloaded = _F,
						}
					local aT = aF.State or S.State or {}
					local aU = aF.Connections or S.Connections or {}
					local aV = aF.Labels or {}
					local aW = aF.CLEAN_SLUG or "Fishing_Master"
					local aX = aS.SellingTab or aF.SellingTab
					local aY = aS.RodsTab or aF.RodsTab
					local aZ = aS.GachaTab or aF.GachaTab
					local a0 = aS.FishingTab or aF.FishingTab
					local a1 = aF.ShopProgExt or {}
					aF.ShopProgExt = a1
					a1.Version = "3.0.0-FishingMaster"
					a1.Data = a1.Data or {}
					a1.Tables = a1.Tables or {}
					a1.Selling = a1.Selling or {}
					a1.Rods = a1.Rods or {}
					a1.Gacha = a1.Gacha or {}
					a1.Navigation = a1.Navigation or {}
					a1.UI = a1.UI or {}
					a1.Runtime = a1.Runtime or {}
					local a2 = {}
					local a3 = {
						Unloaded = _F,
						IsSelling = _F,
						IsBuyingRod = _F,
						IsRollingSkill = _F,
						IsRollingAura = _F,
						IsOpeningCrate = _F,
						IsHatchingEgg = _F,
						IsSailing = _F,
						IsTeleporting = _F,
						IsEnchanting = _F,
						LastSellTick = 0,
						LastLockTick = 0,
						LastRodBuyTick = 0,
						LastRodEquipTick = 0,
						LastBookEquipTick = 0,
						LastSkillRollTick = 0,
						LastBaitTick = 0,
						LastEnchantTick = 0,
						LastTotemTick = 0,
						LastTotemUsedAt = 0,
						LastAuraRollTick = 0,
						LastAuraEquipTick = 0,
						LastCrateTick = 0,
						LastEggTick = 0,
						LastQuestTick = 0,
						LastRewardTick = 0,
						LastBestiaryTick = 0,
						LastSpotTick = 0,
						LastTelemetryTick = 0,
						LastKnownRod = nil,
						LastPullText = "None",
						RodFailAt = {},
						RedeemedSessionCodes = {},
						LocalFavorites = {},
						CachedPlayerData = nil,
						CachedPlayerDataAt = 0,
						CachedControllers = {},
						CachedConfigs = {},
						CachedModules = {},
						DiscoveredIslands = {},
						DiscoveredNPCs = {},
						DiscoveredFerry = nil,
						LastBestiarySummary = "0/0",
						LastQuestSummary = "0 active",
					}
					a1.Runtime = a3
					local a4 = aF.safeCall
						or function(a5, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, a6 = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:" .. _ts(aW) .. ":ShopProgExt] " .. _ts(a5) .. ": " .. _ts(a6))
							end
							return ok, a6
						end
					local a5 = aF.getFlag
						or function(a6, a7)
							if type(aT) == "table" and aT[a6] ~= nil then
								return aT[a6]
							end
							if aQ and aQ.Flags and aQ.Flags[a6] ~= nil then
								return aQ.Flags[a6]
							end
							local a8 = aQ and aQ.Options and aQ.Options[a6]
							if type(a8) == "table" and a8.Value ~= nil then
								return a8.Value
							end
							local a9 = aQ and aQ.Toggles and aQ.Toggles[a6]
							if type(a9) == "table" and a9.Value ~= nil then
								return a9.Value
							end
							return a7
						end
					do
						local a6 = {
							AutoLockRarities = _T,
							LockHugeFish = _T,
							MinKeepWeight = 0,
							FavoriteMutations = { Shiny = _T, Golden = _T, Mythical = _T },
							BagFullThreshold = 100,
							SellReturnToSpot = _T,
							PauseFishingOnSell = _T,
							RejoinSpotEnabled = _F,
							AutoReturnSpotOnRespawn = _T,
							SelectedIslandZone = "Dock",
							SelectedExtendedNPC = "Fish Seller",
							RodSortPriority = "Best Overall",
							AutoBuyUnlockedOnly = _T,
							RodBuyInterval = 3.0,
							AutoEquipBooksOnRodChange = _T,
							SkillRollMaxCoins = "0",
							SelectedBait = "Worm",
							BaitBuyAmount = 10,
							AutoBuyBait = _F,
							AutoEquipBestBait = _F,
							SelectedEnchant = "Lucky",
							AutoEnchantRod = _F,
							SelectedTotem = "Luck Totem",
							AutoUseTotem = _F,
							AuraRollDelay = 0.6,
							AuraGemReserve = "0",
							CrateDelay = 0.4,
							SelectedEgg = "Starter Egg",
							EggRollAmount = "1x",
							AutoHatchEggs = _F,
							AutoAcceptQuests = _F,
							AutoClaimQuests = _F,
							AutoTrackBestiary = _F,
							AutoClaimDailyInterval = 60,
							AutoRedeemKnownCodes = _F,
						}
						for a7, a8 in _pr(a6) do
							if aT[a7] == nil then
								if type(a8) == "table" then
									local a9 = {}
									for k2, v2 in _pr(a8) do
										a9[k2] = v2
									end
									aT[a7] = a9
								else
									aT[a7] = a8
								end
							end
						end
					end
					do
						local a6 = a1.Tables
						local a7 = aF.RARITIES
							or { "Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic", "Divine", "Huge" }
						a6.RARITIES = a7
						local a8 = {
							Common = 1,
							Uncommon = 2,
							Rare = 3,
							Epic = 4,
							Legendary = 5,
							Mythic = 6,
							Mythical = 6,
							Divine = 7,
							Huge = 8,
							Secret = 9,
							Exotic = 9,
						}
						for a9, a_ in _ip(a7) do
							if not a8[a_] then
								a8[a_] = a9
							end
						end
						a6.RARITY_RANK = a8
						a6.RARITY_ALIASES = {
							common = "Common",
							uncommon = "Uncommon",
							rare = "Rare",
							epic = "Epic",
							legendary = "Legendary",
							mythic = "Mythic",
							mythical = "Mythic",
							divine = "Divine",
							huge = "Huge",
							secret = "Secret",
							exotic = "Exotic",
						}
						a6.RARITY_COLORS = {
							Common = _cr(185, 190, 200),
							Uncommon = _cr(100, 215, 120),
							Rare = _cr(80, 165, 255),
							Epic = _cr(180, 95, 255),
							Legendary = _cr(255, 185, 55),
							Mythic = _cr(255, 85, 145),
							Mythical = _cr(255, 85, 145),
							Divine = _cr(115, 245, 255),
							Huge = _cr(255, 235, 95),
						}
						a6.MUTATIONS = {
							"Shiny",
							"Golden",
							"Giant",
							"Sparkling",
							"Mutated",
							"Abyssal",
							"Frozen",
							"Fossilized",
							"Mythical",
							"Lunar",
						}
					end
					do
						local a6 = a1.Tables
						local a7 = aF.ISLANDS or {}
						if a7["Starter Island"] == nil then
							a7["Starter Island"] = "island_starter"
						end
						if a7["Desert Island"] == nil then
							a7["Desert Island"] = "island_desert"
						end
						if a7["Snow Island"] == nil then
							a7["Snow Island"] = "island_snow"
						end
						if a7["Fossil Island"] == nil then
							a7["Fossil Island"] = "island_fossil"
						end
						a6.ISLANDS = a7
						a6.ISLAND_ORDER = { "Starter Island", "Desert Island", "Snow Island", "Fossil Island" }
						a6.ISLAND_COORDS = {
							["Starter Island"] = {
								id = "island_starter",
								displayName = "Starter Island",
								order = 1,
								alwaysUnlocked = _T,
								unlockCost = 0,
								requiredLevel = 1,
								center = _vn(0, 12, 0),
								dock = _cf(0, 12, 65),
								ferry = _cf(-18, 12, 82),
								spawn = _cf(0, 14, 0),
								waterSpot = _cf(12, 10, 95) * _ca(0, _mr(180), 0),
								fishSeller = _cf(-24, 14, 18),
								rodShop = _cf(26, 14, 16),
								skillMaster = _cf(0, 14, -26),
								totemShrine = _cf(-38, 16, -24),
								enchanter = _cf(38, 16, -24),
								questGiver = _cf(-12, 14, 34),
								eggPedestal = _cf(16, 14, 34),
								searchAliases = { "starter", "island_starter", "home", "harbor", "port", "begin" },
							},
							["Desert Island"] = {
								id = "island_desert",
								displayName = "Desert Island",
								order = 2,
								alwaysUnlocked = _F,
								unlockCost = 2500,
								requiredLevel = 5,
								center = _vn(850, 14, -420),
								dock = _cf(810, 12, -350),
								ferry = _cf(792, 12, -334),
								spawn = _cf(850, 15, -420),
								waterSpot = _cf(865, 10, -315) * _ca(0, _mr(180), 0),
								fishSeller = _cf(828, 15, -395),
								rodShop = _cf(876, 15, -398),
								skillMaster = _cf(852, 15, -455),
								totemShrine = _cf(812, 18, -460),
								enchanter = _cf(890, 18, -458),
								questGiver = _cf(836, 15, -372),
								eggPedestal = _cf(866, 15, -372),
								searchAliases = { "desert", "island_desert", "sand", "dune", "oasis" },
							},
							["Snow Island"] = {
								id = "island_snow",
								displayName = "Snow Island",
								order = 3,
								alwaysUnlocked = _F,
								unlockCost = 15000,
								requiredLevel = 15,
								center = _vn(-920, 18, -680),
								dock = _cf(-875, 12, -610),
								ferry = _cf(-858, 12, -592),
								spawn = _cf(-920, 19, -680),
								waterSpot = _cf(-902, 10, -575) * _ca(0, _mr(180), 0),
								fishSeller = _cf(-942, 19, -655),
								rodShop = _cf(-896, 19, -658),
								skillMaster = _cf(-920, 19, -715),
								totemShrine = _cf(-960, 22, -718),
								enchanter = _cf(-880, 22, -718),
								questGiver = _cf(-932, 19, -634),
								eggPedestal = _cf(-904, 19, -634),
								searchAliases = { "snow", "island_snow", "frost", "ice", "glacier", "winter" },
							},
							["Fossil Island"] = {
								id = "island_fossil",
								displayName = "Fossil Island",
								order = 4,
								alwaysUnlocked = _F,
								unlockCost = 75000,
								requiredLevel = 30,
								center = _vn(120, 20, -1450),
								dock = _cf(120, 12, -1365),
								ferry = _cf(102, 12, -1348),
								spawn = _cf(120, 21, -1450),
								waterSpot = _cf(135, 10, -1330) * _ca(0, _mr(180), 0),
								fishSeller = _cf(95, 21, -1425),
								rodShop = _cf(145, 21, -1425),
								skillMaster = _cf(120, 21, -1488),
								totemShrine = _cf(78, 24, -1492),
								enchanter = _cf(162, 24, -1492),
								questGiver = _cf(106, 21, -1398),
								eggPedestal = _cf(136, 21, -1398),
								searchAliases = { "fossil", "island_fossil", "bone", "ancient", "prehistoric", "dino" },
							},
						}
						local a8 = aF.NPCS or {}
						if a8["Fish Seller"] == nil then
							a8["Fish Seller"] = "npc_fish_seller"
						end
						if a8["Rod Shop"] == nil then
							a8["Rod Shop"] = "npc_rod_shop"
						end
						if a8["Skill Master"] == nil then
							a8["Skill Master"] = "npc_gacha_book"
						end
						a6.NPCS = a8
						a6.EXTENDED_NPCS = {
							["Fish Seller"] = "npc_fish_seller",
							["Rod Shop"] = "npc_rod_shop",
							["Skill Master"] = "npc_gacha_book",
							["Bait Shop"] = "npc_bait_shop",
							["Enchanter"] = "npc_enchanter",
							["Totem Shrine"] = "npc_totem_shrine",
							["Aura Gacha"] = "npc_aura_gacha",
							["Crate Shop"] = "npc_crate_shop",
							["Quest Giver"] = "npc_quest_giver",
							["Bestiary"] = "npc_bestiary",
							["Ferry Captain"] = "npc_ferry_captain",
						}
						a6.NPC_COORDS = {
							npc_fish_seller = {
								id = "npc_fish_seller",
								displayName = "Fish Seller",
								zoneKey = "fishSeller",
								aliases = { "npc_fish_seller", "fish seller", "fishseller", "seller", "merchant" },
								defaultOffset = _vn(0, 0, -4),
							},
							npc_rod_shop = {
								id = "npc_rod_shop",
								displayName = "Rod Shop",
								zoneKey = "rodShop",
								aliases = { "npc_rod_shop", "rod shop", "rodshop", "rods", "blacksmith" },
								defaultOffset = _vn(0, 0, -4),
							},
							npc_gacha_book = {
								id = "npc_gacha_book",
								displayName = "Skill Master",
								zoneKey = "skillMaster",
								aliases = { "npc_gacha_book", "skill master", "skillmaster", "book", "gacha_book" },
								defaultOffset = _vn(0, 0, -4),
							},
							npc_bait_shop = {
								id = "npc_bait_shop",
								displayName = "Bait Shop",
								zoneKey = "rodShop",
								aliases = { "npc_bait_shop", "bait shop", "baitshop", "bait", "tackle" },
								defaultOffset = _vn(3, 0, -4),
							},
							npc_enchanter = {
								id = "npc_enchanter",
								displayName = "Enchanter",
								zoneKey = "enchanter",
								aliases = { "npc_enchanter", "enchanter", "enchant", "altar", "mystic" },
								defaultOffset = _vn(0, 0, -4),
							},
							npc_totem_shrine = {
								id = "npc_totem_shrine",
								displayName = "Totem Shrine",
								zoneKey = "totemShrine",
								aliases = { "npc_totem_shrine", "totem", "shrine", "totem shrine" },
								defaultOffset = _vn(0, 0, -4),
							},
							npc_aura_gacha = {
								id = "npc_aura_gacha",
								displayName = "Aura Gacha",
								zoneKey = "skillMaster",
								aliases = { "npc_aura_gacha", "aura", "aura gacha", "aura master" },
								defaultOffset = _vn(-4, 0, -4),
							},
							npc_crate_shop = {
								id = "npc_crate_shop",
								displayName = "Crate Shop",
								zoneKey = "eggPedestal",
								aliases = { "npc_crate_shop", "crate", "chest", "crate shop", "crate merchant" },
								defaultOffset = _vn(0, 0, -4),
							},
							npc_quest_giver = {
								id = "npc_quest_giver",
								displayName = "Quest Giver",
								zoneKey = "questGiver",
								aliases = { "npc_quest_giver", "quest", "quests", "quest giver", "angler" },
								defaultOffset = _vn(0, 0, -4),
							},
							npc_bestiary = {
								id = "npc_bestiary",
								displayName = "Bestiary",
								zoneKey = "questGiver",
								aliases = { "npc_bestiary", "bestiary", "appraiser", "index", "fish index" },
								defaultOffset = _vn(4, 0, -4),
							},
							npc_ferry_captain = {
								id = "npc_ferry_captain",
								displayName = "Ferry Captain",
								zoneKey = "ferry",
								aliases = { "npc_ferry_captain", "ferry", "captain", "sailor", "boat", "fast_travel" },
								defaultOffset = _vn(0, 0, -5),
							},
						}
					end
					do
						local a6 = a1.Tables
						a6.ROD_CATALOG = {
							{
								id = "Starter Rod",
								name = "Starter Rod",
								price = 0,
								rarity = "Common",
								island = "island_starter",
								luck = 1.0,
								lureSpeed = 1.0,
								strength = 10,
								bookSlots = 1,
								order = 1,
							},
							{
								id = "Wood Rod",
								name = "Wood Rod",
								price = 250,
								rarity = "Common",
								island = "island_starter",
								luck = 1.15,
								lureSpeed = 1.05,
								strength = 25,
								bookSlots = 1,
								order = 2,
							},
							{
								id = "Iron Rod",
								name = "Iron Rod",
								price = 1500,
								rarity = "Uncommon",
								island = "island_starter",
								luck = 1.35,
								lureSpeed = 1.15,
								strength = 60,
								bookSlots = 2,
								order = 3,
							},
							{
								id = "Golden Rod",
								name = "Golden Rod",
								price = 8500,
								rarity = "Rare",
								island = "island_desert",
								luck = 1.75,
								lureSpeed = 1.3,
								strength = 140,
								bookSlots = 2,
								order = 4,
							},
							{
								id = "Crystal Rod",
								name = "Crystal Rod",
								price = 35000,
								rarity = "Epic",
								island = "island_snow",
								luck = 2.4,
								lureSpeed = 1.5,
								strength = 320,
								bookSlots = 3,
								order = 5,
							},
							{
								id = "Obsidian Rod",
								name = "Obsidian Rod",
								price = 150000,
								rarity = "Legendary",
								island = "island_fossil",
								luck = 3.5,
								lureSpeed = 1.8,
								strength = 800,
								bookSlots = 3,
								order = 6,
							},
							{
								id = "Divine Rod",
								name = "Divine Rod",
								price = 750000,
								rarity = "Divine",
								island = "island_fossil",
								luck = 5.0,
								lureSpeed = 2.2,
								strength = 2000,
								bookSlots = 4,
								order = 7,
							},
						}
						a6.BAIT_CATALOG = {
							{ id = "Worm", name = "Worm", price = 15, rarity = "Common", luckBonus = 0.05, lureBonus = 0.05, order = 1 },
							{ id = "Minnow", name = "Minnow", price = 45, rarity = "Common", luckBonus = 0.12, lureBonus = 0.10, order = 2 },
							{
								id = "Shrimp",
								name = "Shrimp",
								price = 120,
								rarity = "Uncommon",
								luckBonus = 0.25,
								lureBonus = 0.18,
								order = 3,
							},
							{ id = "Squid", name = "Squid", price = 320, rarity = "Rare", luckBonus = 0.45, lureBonus = 0.25, order = 4 },
							{
								id = "Glowing Grub",
								name = "Glowing Grub",
								price = 750,
								rarity = "Rare",
								luckBonus = 0.65,
								lureBonus = 0.35,
								order = 5,
							},
							{
								id = "Golden Worm",
								name = "Golden Worm",
								price = 1800,
								rarity = "Epic",
								luckBonus = 1.0,
								lureBonus = 0.45,
								order = 6,
							},
							{
								id = "Shark Bait",
								name = "Shark Bait",
								price = 4500,
								rarity = "Legendary",
								luckBonus = 1.5,
								lureBonus = 0.60,
								order = 7,
							},
							{
								id = "Mythic Lure",
								name = "Mythic Lure",
								price = 12000,
								rarity = "Mythic",
								luckBonus = 2.2,
								lureBonus = 0.80,
								order = 8,
							},
							{
								id = "Divine Bait",
								name = "Divine Bait",
								price = 35000,
								rarity = "Divine",
								luckBonus = 3.2,
								lureBonus = 1.0,
								order = 9,
							},
						}
						a6.ENCHANT_CATALOG = {
							"Lucky",
							"Swift",
							"Lure",
							"Resilient",
							"Greedy",
							"Abyssal",
							"Divine",
							"Control",
							"Hasty",
							"Blessed",
						}
						a6.TOTEM_CATALOG = {
							{
								id = "Luck Totem",
								name = "Luck Totem",
								duration = 300,
								aliases = { "LuckTotem", "Luck Totem", "totem_luck" },
							},
							{
								id = "Speed Totem",
								name = "Speed Totem",
								duration = 300,
								aliases = { "SpeedTotem", "Speed Totem", "totem_speed" },
							},
							{
								id = "Mutation Totem",
								name = "Mutation Totem",
								duration = 300,
								aliases = { "MutationTotem", "Mutation Totem", "totem_mutation" },
							},
							{
								id = "Aurora Totem",
								name = "Aurora Totem",
								duration = 360,
								aliases = { "AuroraTotem", "Aurora Totem", "totem_aurora" },
							},
							{
								id = "Tempest Totem",
								name = "Tempest Totem",
								duration = 300,
								aliases = { "TempestTotem", "Tempest Totem", "totem_tempest" },
							},
							{
								id = "Sundial Totem",
								name = "Sundial Totem",
								duration = 240,
								aliases = { "SundialTotem", "Sundial Totem", "totem_sundial" },
							},
							{
								id = "Fossil Totem",
								name = "Fossil Totem",
								duration = 300,
								aliases = { "FossilTotem", "Fossil Totem", "totem_fossil" },
							},
						}
						a6.CRATE_CATALOG = {
							{ id = "Basic Crate", name = "Basic Crate", currency = "Coin", price = 500 },
							{ id = "Rare Crate", name = "Rare Crate", currency = "Coin", price = 2500 },
							{ id = "Epic Crate", name = "Epic Crate", currency = "Coin", price = 10000 },
							{ id = "Legendary Crate", name = "Legendary Crate", currency = "Gem", price = 150 },
							{ id = "Mythic Crate", name = "Mythic Crate", currency = "Gem", price = 500 },
							{ id = "Divine Crate", name = "Divine Crate", currency = "Gem", price = 1500 },
						}
						a6.EGG_CATALOG = {
							{ id = "Starter Egg", name = "Starter Egg", island = "island_starter", price = 500, currency = "Coin" },
							{ id = "Desert Egg", name = "Desert Egg", island = "island_desert", price = 3500, currency = "Coin" },
							{ id = "Frost Egg", name = "Frost Egg", island = "island_snow", price = 18000, currency = "Coin" },
							{ id = "Fossil Egg", name = "Fossil Egg", island = "island_fossil", price = 85000, currency = "Coin" },
							{ id = "Abyssal Egg", name = "Abyssal Egg", island = "island_fossil", price = 250, currency = "Gem" },
							{ id = "Mythic Egg", name = "Mythic Egg", island = "island_fossil", price = 750, currency = "Gem" },
						}
						a6.KNOWN_PROMO_CODES = {
							"RELEASE",
							"FISHINGMASTER",
							"REMASTERED",
							"FISHING",
							"WELCOME",
							"STARTER",
							"LUCKY",
							"GEMS",
							"COINS",
							"UPDATE1",
							"FOSSIL",
							"DESERT",
							"SNOW",
						}
					end
					do
						local a6 = a1.Data
						local a7 = a1.Tables
						function a6.trim(a8)
							return (_ts(a8 or ""):gsub("^%s+", ""):gsub("%s+$", ""))
						end
						function a6.formatNumber(n)
							local a8 = _mf(_tn(n) or 0)
							local a9 = _ts(a8)
							local k
							while _T do
								a9, k = _sgs(a9, "^(-?%d+)(%d%d%d)", "%1,%2")
								if k == 0 then
									break
								end
							end
							return a9
						end
						function a6.normalizeRarity(a8)
							if type(a8) ~= "string" or a8 == "" then
								return "Common"
							end
							local a9 = a7.RARITY_ALIASES[a8:lower()]
							return a9 or a8
						end
						function a6.getRarityRank(a8)
							local a9 = a6.normalizeRarity(a8)
							return a7.RARITY_RANK[a9] or a7.RARITY_RANK[a8] or 0
						end
						function a6.getFullPath(a8)
							local a9 = {}
							local a_ = a8
							while a_ and a_ ~= game do
								_tin(a9, 1, a_.Name)
								a_ = a_.Parent
							end
							return _tcc(a9, ".")
						end
						function a6.inspectAttributes(a8, a9)
							local a_ = {}
							if _tf(a8) ~= "Instance" then
								return a_
							end
							local ok, ba = _pc(a8.GetAttributes, a8)
							if not ok or type(ba) ~= "table" then
								return a_
							end
							for k, v in _pr(ba) do
								a_[#a_ + 1] = _ts(k) .. "=" .. _ts(v):sub(1, 40)
							end
							table.sort(a_)
							local bc = a9 or 12
							while #a_ > bc do
								_trm(a_)
							end
							return a_
						end
						function a6.resolveInstancePath(a8)
							if _tf(a8) == "Instance" then
								return a8, a6.getFullPath(a8)
							end
							local a9 = a6.trim(a8)
							if a9 == "" then
								return nil, ""
							end
							local a_ = game
							local ba = _T
							for bc in string.gmatch(a9, "[^%./\\>]+") do
								if ba and (bc == "game" or bc == "DataModel") then
									ba = _F
								else
									ba = _F
									if a_ == game then
										local bd, be = _pc(game.FindService, game, bc)
										if bd and be then
											a_ = be
										else
											a_ = a_:FindFirstChild(bc)
										end
									elseif a_ then
										a_ = a_:FindFirstChild(bc)
									end
									if not a_ then
										return nil, a9
									end
								end
							end
							return a_, a9
						end
						function a6.inspectModuleScript(a8)
							local a9, a_ = a6.resolveInstancePath(a8)
							if not a9 or not a9:IsA("ModuleScript") then
								return "No module at " .. _ts(a_)
							end
							local ok, ba = _pc(require, a9)
							if not ok then
								return "That module wouldn't load: " .. _ts(ba):sub(1, 120)
							end
							if type(ba) ~= "table" then
								return a6.getFullPath(a9) .. " = " .. _ts(ba)
							end
							local bc = {}
							local bd = 160
							local function be(bf, bh, bi)
								if #bc >= bd then
									return _F
								end
								local bj = {}
								for k in _pr(bf) do
									bj[#bj + 1] = k
								end
								table.sort(bj, function(a, b)
									return _ts(a) < _ts(b)
								end)
								for _, k in _ip(bj) do
									if #bc >= bd then
										return _F
									end
									local v = bf[k]
									if type(v) == "table" and bh < 3 then
										bc[#bc + 1] = _sf("%s%s = {", bi, _ts(k))
										local bk = be(v, bh + 1, bi .. "  ")
										bc[#bc + 1] = _sf("%s}", bi)
										if not bk then
											return _F
										end
									else
										bc[#bc + 1] = _sf("%s%s = %s", bi, _ts(k), _ts(v):sub(1, 80))
									end
								end
								return _T
							end
							local bf = be(ba, 1, "")
							if not bf then
								bc[#bc + 1] = "(cut here)"
							end
							if #bc > 0 then
								return _tcc(bc, "\n")
							end
							return "It holds an empty table"
						end
						function a6.resolvePosition(a8)
							if _tf(a8) == "Vector3" then
								return a8
							end
							if _tf(a8) == "CFrame" then
								return a8.Position
							end
							if type(a8) == "string" then
								local sx, sy, sz = a8:match("^%s*([%-%.%d]+)%s*,%s*([%-%.%d]+)%s*,%s*([%-%.%d]+)%s*$")
								if sx and sy and sz then
									return _vn(_tn(sx), _tn(sy), _tn(sz))
								end
								local a9 = a6.resolveInstancePath(a8)
								if a9 then
									a8 = a9
								else
									return nil
								end
							end
							if _tf(a8) == "Instance" then
								if a8:IsA("BasePart") then
									return a8.Position
								end
								if a8:IsA("Model") then
									local ok, a9 = _pc(a8.GetPivot, a8)
									if ok and _tf(a9) == "CFrame" then
										return a9.Position
									end
									local a_ = a8.PrimaryPart
										or a8:FindFirstChild("HumanoidRootPart")
										or a8:FindFirstChildWhichIsA("BasePart", _T)
									if a_ then
										return a_.Position
									end
								end
								if a8:IsA("Attachment") then
									return a8.WorldPosition
								end
								local a9 = a8:FindFirstChildWhichIsA("BasePart", _T)
								if a9 then
									return a9.Position
								end
							end
							return nil
						end
						function a6.findModuleByNames(a8)
							if not aH then
								return nil
							end
							for _, a9 in _ip(a8) do
								if a3.CachedModules[a9] ~= nil then
									if a3.CachedModules[a9] ~= _F then
										return a3.CachedModules[a9]
									end
								else
									local a_ = aH:FindFirstChild(a9, _T)
									if a_ and a_:IsA("ModuleScript") then
										a3.CachedModules[a9] = a_
										return a_
									end
									a3.CachedModules[a9] = _F
								end
							end
							return nil
						end
						function a6.getConfigTable(a8, a9)
							if a3.CachedConfigs[a8] ~= nil then
								return a3.CachedConfigs[a8] or nil
							end
							local a_ = { a8 }
							if type(a9) == "table" then
								for _, c in _ip(a9) do
									a_[#a_ + 1] = c
								end
							end
							local ba = a6.findModuleByNames(a_)
							if ba then
								local ok, bc = _pc(require, ba)
								if ok and type(bc) == "table" then
									a3.CachedConfigs[a8] = bc
									return bc
								end
							end
							a3.CachedConfigs[a8] = _F
							return nil
						end
						function a6.getController(a8)
							if a3.CachedControllers[a8] ~= nil then
								return a3.CachedControllers[a8] or nil
							end
							local a9 = a6.findModuleByNames({ "Knit", "KnitClient" })
							if a9 then
								local a_, ba = _pc(require, a9)
								if a_ and type(ba) == "table" and type(ba.GetController) == "function" then
									local bc, bd = _pc(ba.GetController, ba, a8)
									if bc and type(bd) == "table" then
										a3.CachedControllers[a8] = bd
										return bd
									end
								end
							end
							local a_ = a6.findModuleByNames({ a8 })
							if a_ then
								local ba, bc = _pc(require, a_)
								if ba and type(bc) == "table" then
									a3.CachedControllers[a8] = bc
									return bc
								end
							end
							a3.CachedControllers[a8] = _F
							return nil
						end
						function a6.getPlayerData(a8)
							local a9 = os.clock()
							if not a8 and a3.CachedPlayerData and (a9 - a3.CachedPlayerDataAt) < 0.35 then
								return a3.CachedPlayerData
							end
							local a_ = nil
							local ba = a6.getController("PlayerDataV2Controller")
							if type(ba) == "table" then
								if type(ba.GetData) == "function" then
									local ok, d = _pc(ba.GetData, ba)
									if ok and type(d) == "table" then
										a_ = d
									end
								elseif type(ba.Get) == "function" then
									local ok, d = _pc(ba.Get, ba)
									if ok and type(d) == "table" then
										a_ = d
									end
								elseif type(ba.Data) == "table" then
									a_ = ba.Data
								end
							end
							if not a_ and type(getgenv) == "function" then
								local bc, bd = _pc(getgenv)
								if bc and type(bd) == "table" and type(bd._ZeroPlayerData) == "table" then
									a_ = bd._ZeroPlayerData
								end
							end
							if a_ then
								a3.CachedPlayerData = a_
								a3.CachedPlayerDataAt = a9
							end
							return a_
						end
						function a6.getLeaderstatValue(a8)
							if not aP then
								return nil
							end
							for _, a9 in _ip(a8) do
								local a_ = aP:GetAttribute(a9)
								if type(a_) == "number" then
									return a_
								end
							end
							local ls = aP:FindFirstChild("leaderstats")
							if ls then
								for _, a9 in _ip(a8) do
									local a_ = ls:FindFirstChild(a9)
									if a_ and (a_:IsA("IntValue") or a_:IsA("NumberValue")) then
										return a_.Value
									end
								end
							end
							return nil
						end
						function a6.getCoins()
							local a8 = a6.getPlayerData(_F)
							if type(a8) == "table" then
								local c = a8.Coin or a8.Coins or a8.Gold or a8.Cash
								if type(c) == "number" then
									return c
								end
							end
							return a6.getLeaderstatValue({ "Coin", "Coins", "Gold", "Cash", "Money" }) or 0
						end
						function a6.getGems()
							local a8 = a6.getPlayerData(_F)
							if type(a8) == "table" then
								local g = a8.Gem or a8.Gems or a8.Diamonds
								if type(g) == "number" then
									return g
								end
							end
							return a6.getLeaderstatValue({ "Gem", "Gems", "Diamonds" }) or 0
						end
						function a6.lookupItemInfo(a8, a9)
							if not a9 then
								return nil
							end
							local a_ =
								a6.getConfigTable("ItemRegistries", { "Configs", "Data", "SharedConfig", "Items" })
							if type(a_) == "table" then
								for _, ba in _ip(a8) do
									local bc = a_[ba]
									if type(bc) == "table" then
										if type(bc.GetById) == "function" then
											local ok, bd = _pc(bc.GetById, a9)
											if ok and type(bd) == "table" then
												return bd
											end
										elseif type(bc[a9]) == "table" then
											return bc[a9]
										end
									end
								end
							end
							for _, ba in _ip(a8) do
								local bc = a6.getConfigTable(ba, { ba .. "Config", ba .. "Data" })
								if type(bc) == "table" then
									if type(bc.GetById) == "function" then
										local ok, bd = _pc(bc.GetById, a9)
										if ok and type(bd) == "table" then
											return bd
										end
									elseif type(bc[a9]) == "table" then
										return bc[a9]
									end
								end
							end
							return nil
						end
						function a6.hydrateLiveConfigs()
							local a8 = a6.getConfigTable("RodShopConfig", { "RodsConfig", "RodShop", "Rods" })
							if type(a8) == "table" then
								local a9 = {}
								for _, r in _ip(a7.ROD_CATALOG) do
									a9[r.id] = r
								end
								for k, v in _pr(a8) do
									if type(v) == "table" and (v.id or type(k) == "string") then
										local id = v.id or k
										local a_ = a9[id]
										if a_ then
											a_.price = _tn(v.price or v.Price or a_.price) or a_.price
											a_.island = v.island or v.Island or a_.island
											a_.rarity = a6.normalizeRarity(v.rarity or v.Rarity or a_.rarity)
											a_.name = v.name or v.Name or a_.name
										else
											local ba = {
												id = id,
												name = v.name or v.Name or _ts(id),
												price = _tn(v.price or v.Price) or 0,
												rarity = a6.normalizeRarity(v.rarity or v.Rarity or "Common"),
												island = v.island or v.Island or "island_starter",
												luck = _tn(v.luck or v.Luck) or 1.0,
												lureSpeed = _tn(v.lureSpeed or v.LureSpeed) or 1.0,
												strength = _tn(v.strength or v.Strength) or 50,
												bookSlots = _tn(v.bookSlots or v.BookSlots) or 1,
												order = _tn(v.order or v.Order) or (#a7.ROD_CATALOG + 1),
											}
											a7.ROD_CATALOG[#a7.ROD_CATALOG + 1] = ba
											a9[id] = ba
										end
									end
								end
								table.sort(a7.ROD_CATALOG, function(a, b)
									if a.price ~= b.price then
										return (a.price or 0) < (b.price or 0)
									end
									return (a.order or 0) < (b.order or 0)
								end)
							end
							local a9 = a6.getConfigTable("CrateConfig", { "CratesConfig", "CrateShopConfig" })
							if type(a9) == "table" then
								local a_ = a9.CrateIds or a9.Crates or a9
								if type(a_) == "table" then
									local ba = {}
									for _, c in _ip(a7.CRATE_CATALOG) do
										ba[c.id] = c
									end
									for k, v in _pr(a_) do
										if type(v) == "table" and (v.id or type(k) == "string") then
											local bc = v.id or k
											if not ba[bc] then
												a7.CRATE_CATALOG[#a7.CRATE_CATALOG + 1] = {
													id = bc,
													name = v.name or v.Name or _ts(bc),
													currency = v.currency or "Coin",
													price = _tn(v.price or v.Price) or 0,
												}
											end
										elseif type(v) == "string" and not ba[v] then
											a7.CRATE_CATALOG[#a7.CRATE_CATALOG + 1] =
												{ id = v, name = v, currency = "Coin", price = 0 }
										end
									end
								end
							end
						end
					end
					do
						local UI = a1.UI
						local a6 = a1.Data
						function UI.notify(a7, a8, a9)
							if aQ and type(aQ.Notify) == "function" then
								_pc(
									aQ.Notify,
									aQ,
									{ Title = a7 or "Katalyst", Description = _ts(a8 or ""), Time = a9 or 4 }
								)
							end
						end
						function UI.hasControl(a7)
							if not aQ then
								return _T
							end
							local a8 = aQ.Options
							local a9 = aQ.Toggles
							if a8 and a8[a7] ~= nil then
								return _T
							end
							if a9 and a9[a7] ~= nil then
								return _T
							end
							return _F
						end
						function UI.addToggleSafe(a7, a8, a9)
							if not a7 or type(a7.AddToggle) ~= "function" then
								return nil
							end
							if UI.hasControl(a8) then
								return nil
							end
							return a7:AddToggle(a8, a9)
						end
						function UI.addSliderSafe(a7, a8, a9)
							if not a7 or type(a7.AddSlider) ~= "function" then
								return nil
							end
							if UI.hasControl(a8) then
								return nil
							end
							return a7:AddSlider(a8, a9)
						end
						function UI.addDropdownSafe(a7, a8, a9)
							if not a7 or type(a7.AddDropdown) ~= "function" then
								return nil
							end
							if UI.hasControl(a8) then
								return nil
							end
							return a7:AddDropdown(a8, a9)
						end
						function UI.addInputSafe(a7, a8, a9)
							if not a7 or type(a7.AddInput) ~= "function" then
								return nil
							end
							if UI.hasControl(a8) then
								return nil
							end
							return a7:AddInput(a8, a9)
						end
						function UI.addButtonSafe(a7, a8)
							if not a7 or type(a7.AddButton) ~= "function" then
								return nil
							end
							return a7:AddButton(a8)
						end
						function UI.addLabelSafe(a7, a8)
							if not a7 or type(a7.AddLabel) ~= "function" then
								return nil
							end
							return a7:AddLabel(a8)
						end
						function UI.setControlValueSafe(a7, a8)
							if not aQ then
								return
							end
							local a9 = (aQ.Options and aQ.Options[a7])
								or (aQ.Toggles and aQ.Toggles[a7])
								or (aQ.Flags and aQ.Flags[a7])
							if type(a9) == "table" and type(a9.SetValue) == "function" then
								_pc(a9.SetValue, a9, a8)
							elseif aQ.Flags then
								aQ.Flags[a7] = a8
							end
						end
						local a7 = aF.findRemoteByPaths
							or function(a8)
								if not aH then
									return nil
								end
								for _, a9 in _ip(a8) do
									local a_ = aH
									for ba in string.gmatch(a9, "[^/]+") do
										if a_ then
											a_ = a_:FindFirstChild(ba)
										end
									end
									if a_ and (a_:IsA("RemoteEvent") or a_:IsA("RemoteFunction")) then
										return a_
									end
								end
								for _, a9 in _ip(a8) do
									local a_ = a9:match("([^/]+)$")
									if a_ then
										local ba = aH:FindFirstChild(a_, _T)
										if ba and (ba:IsA("RemoteEvent") or ba:IsA("RemoteFunction")) then
											return ba
										end
									end
								end
								return nil
							end
						function a6.callRemoteCandidates(a8, ...)
							local a9 = a7(a8)
							if not a9 then
								return _F, nil, nil
							end
							local a_ = { ... }
							if a9:IsA("RemoteEvent") then
								local ok, ba = a4("Remote:" .. a9.Name, function()
									a9:FireServer(table.unpack(a_))
								end)
								return ok, nil, a9
							elseif a9:IsA("RemoteFunction") then
								local ok, ba = a4("RemoteFn:" .. a9.Name, function()
									return a9:InvokeServer(table.unpack(a_))
								end)
								return ok, ba, a9
							end
							return _F, nil, nil
						end
						function a6.triggerPrompt(a8)
							if _tf(a8) ~= "Instance" then
								return _F
							end
							local a9 = a8:IsA("ProximityPrompt") and a8
								or a8:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not a9 or type(fireproximityprompt) ~= "function" then
								return _F
							end
							local ok = _pc(fireproximityprompt, a9)
							return ok
						end
						function a6.triggerTouch(a8)
							local a9 = aF.getRoot and aF.getRoot(aP)
							if not a9 and aP and aP.Character then
								a9 = aP.Character:FindFirstChild("HumanoidRootPart")
							end
							if not a9 or _tf(a8) ~= "Instance" or type(firetouchinterest) ~= "function" then
								return _F
							end
							local a_ = a8:IsA("BasePart") and a8 or a8:FindFirstChildWhichIsA("BasePart", _T)
							if not a_ then
								return _F
							end
							_pc(firetouchinterest, a9, a_, 0)
							_tkw()
							_pc(firetouchinterest, a9, a_, 1)
							return _T
						end
						function a6.triggerClickDetector(a8)
							if _tf(a8) ~= "Instance" or type(fireclickdetector) ~= "function" then
								return _F
							end
							local cd = a8:IsA("ClickDetector") and a8 or a8:FindFirstChildWhichIsA("ClickDetector", _T)
							if not cd then
								return _F
							end
							local ok = _pc(fireclickdetector, cd)
							return ok
						end
						function a6.getSafeRoot()
							if aF.getRoot then
								local r = aF.getRoot(aP)
								if r then
									return r
								end
							end
							local a8 = aP and aP.Character
							if a8 then
								return a8:FindFirstChild("HumanoidRootPart") or a8.PrimaryPart
							end
							return nil
						end
						function a6.getSafeHumanoid()
							if aF.getHumanoid then
								local h = aF.getHumanoid(aP)
								if h then
									return h
								end
							end
							local a8 = aP and aP.Character
							if a8 then
								return a8:FindFirstChildOfClass("Humanoid")
							end
							return nil
						end
						function a6.getSafeFishingState()
							if aF.getFishingState then
								return aF.getFishingState()
							end
							if not aP then
								return "Idling"
							end
							local a8 = aP:GetAttribute("FishingState") or aP:GetAttribute("State")
							if type(a8) == "string" then
								return a8
							end
							return "Idling"
						end
					end
					do
						local a6 = a1.Selling
						local a7 = a1.Data
						local UI = a1.UI
						local a8 = a1.Navigation
						function a6.shouldKeepFish(a9, a_, ba, bc)
							local bd = a7.normalizeRarity(a9)
							local be = a5("KeepRarities", aT.KeepRarities)
							local bf = a5("LockHugeFish", _T)
							if a_ and bf then
								return _T
							end
							local bh = _tn(a5("MinKeepWeight", 0)) or 0
							if bh > 0 and (_tn(ba) or 0) >= bh then
								return _T
							end
							local bi = a5("FavoriteMutations", aT.FavoriteMutations)
							if type(bc) == "string" and bc ~= "" and type(bi) == "table" then
								if bi[bc] or bi[bc:lower()] then
									return _T
								end
							end
							if type(be) == "table" and next(be) ~= nil then
								if be[bd] or be[a9] then
									return _T
								end
								if bd == "Mythic" and (be.Mythical or be.Mythic) then
									return _T
								end
								if a_ and be.Huge then
									return _T
								end
								return _F
							end
							if a_ then
								return _T
							end
							return a7.getRarityRank(bd) >= a7.getRarityRank("Legendary")
						end
						function a6.getBagStats()
							local a9 = a7.getPlayerData(_F)
							local a_ = 0
							local ba = 0
							local bc = nil
							if type(a9) == "table" then
								local bd = (type(a9.Inventory) == "table" and a9.Inventory.Fishes) or a9.Fishes
								if type(bd) == "table" then
									for _, be in _pr(bd) do
										a_ += 1
										if
											type(be) == "table" and (
												be.locked
												or be.Locked
												or be.favorite
												or be.Favorite
											)
										then
											ba += 1
										end
									end
								end
								bc = _tn(a9.FishCapacity or a9.MaxFish or a9.BagCapacity or a9.StorageCap)
							end
							if not bc then
								local bd = a7.getConfigTable("FishStorageRules", { "StorageConfig", "BagConfig" })
								if type(bd) == "table" then
									bc = _tn(bd.DefaultCapacity or bd.MaxCapacity or bd.BaseCapacity)
								end
							end
							if a_ == 0 and aP then
								local bp = aP:FindFirstChild("Backpack")
								if bp then
									for _, bd in _ip(bp:GetChildren()) do
										if
											bd:IsA("Tool")
											and (
												bd:GetAttribute("FishId")
												or bd:GetAttribute("Rarity")
												or bd:GetAttribute("Weight")
											)
										then
											a_ += 1
											if bd:GetAttribute("Locked") or bd:GetAttribute("Favorite") then
												ba += 1
											end
										end
									end
								end
							end
							if not bc and aP then
								bc = _tn(aP:GetAttribute("BagCapacity") or aP:GetAttribute("MaxFish"))
							end
							return a_, bc, ba
						end
						function a6.isBagFull()
							local a9, a_ = a6.getBagStats()
							if not a_ or a_ <= 0 then
								return _F
							end
							local ba = _mc(_tn(a5("BagFullThreshold", 100)) or 100, 50, 100)
							return a9 >= _mf((a_ * ba) / 100)
						end
						local a9 = {
							"Lock",
							"FishStorage/Lock",
							"Inventory/Lock",
							"FishLock",
							"ToggleLock",
							"FavoriteFish",
							"Fish/Lock",
						}
						local a_ = { "SellAll", "FishSeller/SellAll", "Shop/SellAll", "SellFish/SellAll" }
						local ba = {
							"SellAllAnywhere",
							"SellAnywhere",
							"FishSeller/SellAnywhere",
							"FishSeller/SellAllAnywhere",
						}
						function a6.lockMatchingFish(bc)
							local bd = a7.getPlayerData(_T)
							local be = 0
							if type(bd) == "table" then
								local bf = (type(bd.Inventory) == "table" and bd.Inventory.Fishes) or bd.Fishes
								if type(bf) == "table" then
									for bh, bi in _pr(bf) do
										if type(bi) == "table" then
											local bj = bi.locked or bi.Locked or bi.favorite or bi.Favorite
											if not bj then
												local bk = bi.fishId or bi.FishId or bi.id or bh
												local bl = a7.lookupItemInfo({ "Fish", "Fishes", "FishConfig" }, bk)
												local bm = (bl and (bl.rarity or bl.Rarity))
													or bi.rarity
													or bi.Rarity
													or "Common"
												local bn = (bi.isHuge == _T)
													or (bi.IsHuge == _T)
													or (a7.normalizeRarity(bm) == "Huge")
												local bo = bi.weight or bi.Weight or 0
												local bq = bi.mutation or bi.Mutation or ""
												if a6.shouldKeepFish(bm, bn, bo, bq) then
													local br = bi.uid or bi.Uid or bi.id or bh
													local ok = a7.callRemoteCandidates(a9, br, _T)
													if not ok then
														ok = a7.callRemoteCandidates(a9, br)
													end
													if ok then
														a3.LocalFavorites[_ts(br)] = _T
														be += 1
													end
												end
											end
										end
									end
								end
							end
							if aP then
								local bp = aP:FindFirstChild("Backpack")
								if bp then
									for _, bf in _ip(bp:GetChildren()) do
										if
											bf:IsA("Tool") and (bf:GetAttribute("FishId") or bf:GetAttribute("Rarity"))
										then
											local bh = bf:GetAttribute("UID") or bf:GetAttribute("FishUID") or bf.Name
											local bi = bf:GetAttribute("Locked") or bf:GetAttribute("Favorite")
											if not bi then
												local bj = bf:GetAttribute("Rarity") or "Common"
												local bk = bf:GetAttribute("IsHuge")
													or (a7.normalizeRarity(bj) == "Huge")
												local bl = bf:GetAttribute("Weight") or 0
												local bm = bf:GetAttribute("Mutation") or ""
												if a6.shouldKeepFish(bj, bk, bl, bm) then
													local ok = a7.callRemoteCandidates(a9, bh, _T)
													if ok then
														a3.LocalFavorites[_ts(bh)] = _T
														be += 1
													end
												end
											end
										end
									end
								end
							end
							if not bc and be > 0 then
								UI.notify("Rarity Lock", _sf("Locked %d keep-worthy fish", be), 3)
							end
							return be
						end
						function a6.unlockNonKeepFish()
							local bc = a7.getPlayerData(_T)
							local bd = 0
							if type(bc) ~= "table" then
								UI.notify("Rarity Lock", "Player inventory data unavailable", 3)
								return 0
							end
							local be = (type(bc.Inventory) == "table" and bc.Inventory.Fishes) or bc.Fishes
							if type(be) ~= "table" then
								return 0
							end
							for bf, bh in _pr(be) do
								if type(bh) == "table" and (bh.locked or bh.Locked) then
									local bi = bh.fishId or bh.FishId or bh.id or bf
									local bj = a7.lookupItemInfo({ "Fish", "Fishes", "FishConfig" }, bi)
									local bk = (bj and (bj.rarity or bj.Rarity)) or bh.rarity or bh.Rarity or "Common"
									local bl = (bh.isHuge == _T) or (bh.IsHuge == _T)
									local bm = bh.weight or bh.Weight or 0
									local bn = bh.mutation or bh.Mutation or ""
									if not a6.shouldKeepFish(bk, bl, bm, bn) then
										local bo = bh.uid or bh.Uid or bh.id or bf
										local ok = a7.callRemoteCandidates(a9, bo, _F)
										if not ok then
											ok = a7.callRemoteCandidates(a9, bo)
										end
										if ok then
											a3.LocalFavorites[_ts(bo)] = nil
											bd += 1
										end
									end
								end
							end
							UI.notify("Rarity Lock", _sf("Unlocked %d non-keep fish", bd), 3)
							return bd
						end
						function a6.performSmartSell(bc)
							if a3.IsSelling then
								return _F
							end
							if not bc and a5("PauseFishingOnSell", _T) then
								if aT.IsFightingFish or a7.getSafeFishingState() ~= "Idling" then
									return _F
								end
							end
							a3.IsSelling = _T
							local bd = _pc(function()
								if a5("AutoLockRarities", _T) then
									a6.lockMatchingFish(_T)
									_tkw(0.08)
								end
								local be = (_sl(1, a6.getBagStats()))
								local bf = a7.getCoins()
								local bh = a5("SellAnywhere", _F)
								local bi = nil
								local bj = a7.getSafeRoot()
								if not bh and bj then
									bi = bj.CFrame
									if a8 and type(a8.teleportToNPCById) == "function" then
										a8.teleportToNPCById("npc_fish_seller")
									elseif aF.teleportToNPC then
										aF.teleportToNPC("npc_fish_seller")
									end
									_tkw(0.25)
									local bk = aF.findNPCModel and aF.findNPCModel("npc_fish_seller")
									if bk then
										a7.triggerPrompt(bk)
									end
								end
								local ok, bk
								if bh then
									ok, bk = a7.callRemoteCandidates(ba)
									if not ok then
										ok, bk = a7.callRemoteCandidates(a_)
									end
								else
									ok, bk = a7.callRemoteCandidates(a_)
									if not ok then
										ok, bk = a7.callRemoteCandidates(ba)
									end
								end
								_tkw(0.15)
								local bl = (_sl(1, a6.getBagStats()))
								local bm = a7.getCoins()
								local bn = 0
								local bo = 0
								if type(bk) == "table" then
									bn = _tn(bk.sold or bk.count or bk.FishSold) or 0
									bo = _tn(bk.coins or bk.earned or bk.CoinsEarned) or 0
								elseif type(bk) == "number" then
									bo = bk
								end
								if bn <= 0 and be > bl then
									bn = be - bl
								end
								if bo <= 0 and bm > bf then
									bo = bm - bf
								end
								if ok or bn > 0 or bo > 0 then
									aT.FishSold = (_tn(aT.FishSold) or 0) + (bn > 0 and bn or 1)
									aT.CoinsEarned = (_tn(aT.CoinsEarned) or 0) + bo
									if aF.updateStatsLabel then
										aF.updateStatsLabel()
									end
									if bn > 0 and bo > 0 then
										UI.notify(
											"Fish Seller",
											_sf("Sold %d fish for %s coins", bn, a7.formatNumber(bo)),
											3
										)
									end
								end
								if bi and (a5("SellReturnToSpot", _T) or a5("StayOnSpot", _F)) then
									local bq = aT.SavedSpot or bi
									local br = a7.getSafeRoot()
									if br and _tf(bq) == "CFrame" then
										br.CFrame = bq
										br.AssemblyLinearVelocity = _V3.zero
									end
								end
							end)
							a3.IsSelling = _F
							local be = os.clock()
							a3.LastSellTick = be
							aT.LastSellAt = be
							return bd
						end
						function a6.stepSelling()
							local bc = os.clock()
							if a5("AutoLockRarities", _T) and (bc - a3.LastLockTick) >= 2.5 then
								a3.LastLockTick = bc
								a6.lockMatchingFish(_T)
							end
							if not a5("AutoSell", _F) then
								return
							end
							if a3.IsSelling or a3.IsSailing or a3.IsTeleporting then
								return
							end
							if aT.IsFightingFish or a7.getSafeFishingState() ~= "Idling" then
								return
							end
							local bd = _F
							if a5("SellWhenFull", _F) and a6.isBagFull() then
								bd = _T
							else
								local be = _mx(2, _tn(a5("SellEvery", 10)) or 10)
								local bf = _mx(a3.LastSellTick, _tn(aT.LastSellAt) or 0)
								if (bc - bf) >= be then
									bd = _T
								end
							end
							if bd then
								a6.performSmartSell(_F)
							end
						end
						if aX then
							local bc = aX:AddGroupbox("Rarity Lock & Bag Rules", "lock")
							UI.addToggleSafe(bc, "AutoLockRarities", {
								Text = "Auto Lock Keep Rarities",
								Description = "Locks fish matching Keep Rarities before Auto Sell runs",
								Default = _T,
								Callback = function(v)
									aT.AutoLockRarities = v
								end,
							})
							UI.addToggleSafe(bc, "LockHugeFish", {
								Text = "Always Lock Huge Fish",
								Description = "Automatically locks any Huge catch regardless of Keep Rarities",
								Default = _T,
								Callback = function(v)
									aT.LockHugeFish = v
								end,
							})
							UI.addSliderSafe(bc, "MinKeepWeight", {
								Text = "Min Lock Weight (kg)",
								Description = "Auto-locks fish at or above this weight (0 = off)",
								Default = 0,
								Min = 0,
								Max = 5000,
								Rounding = 0,
								Suffix = " kg",
								Callback = function(v)
									aT.MinKeepWeight = _tn(v) or 0
								end,
							})
							UI.addDropdownSafe(bc, "FavoriteMutations", {
								Text = "Keep Mutations",
								Description = "Mutations that are locked and favorited automatically",
								Values = a1.Tables.MUTATIONS,
								Default = aT.FavoriteMutations,
								Multi = _T,
								Callback = function(bd)
									if type(bd) == "table" then
										aT.FavoriteMutations = bd
									end
								end,
							})
							UI.addSliderSafe(bc, "BagFullThreshold", {
								Text = "Bag Full Threshold (%)",
								Description = "Bag % that triggers Sell When Full",
								Default = 100,
								Min = 50,
								Max = 100,
								Rounding = 0,
								Suffix = "%",
								Callback = function(v)
									aT.BagFullThreshold = _tn(v) or 100
								end,
							})
							UI.addToggleSafe(bc, "SellReturnToSpot", {
								Text = "Return After Selling",
								Description = "Returns you to your spot right after visiting the Fish Seller",
								Default = _T,
								Callback = function(v)
									aT.SellReturnToSpot = v
								end,
							})
							UI.addToggleSafe(bc, "PauseFishingOnSell", {
								Text = "Only Sell When Idling",
								Description = "Waits until a fish fight finishes before walking to sell",
								Default = _T,
								Callback = function(v)
									aT.PauseFishingOnSell = v
								end,
							})
							UI.addButtonSafe(bc, {
								Text = "Lock Matching Fish Now",
								Callback = function()
									local n = a6.lockMatchingFish(_F)
									if n == 0 then
										UI.notify("Rarity Lock", "All matching fish are already locked", 3)
									end
								end,
							})
							UI.addButtonSafe(bc, {
								Text = "Unlock Non-Keep Fish",
								Callback = function()
									a6.unlockNonKeepFish()
								end,
							})
							UI.addButtonSafe(bc, {
								Text = "Smart Sell Now",
								Description = "Locks Keep Rarities then sells remaining fish",
								Callback = function()
									a6.performSmartSell(_T)
								end,
							})
							UI.addButtonSafe(bc, {
								Text = "Session Sell Summary",
								Callback = function()
									UI.notify(
										"Session Summary",
										_sf(
											"%d fish landed, %s coins from selling",
											_tn(aT.FishLanded) or 0,
											a7.formatNumber(aT.CoinsEarned or 0)
										),
										5
									)
								end,
							})
							aV.BagStatusLabel = UI.addLabelSafe(bc, "Bag: 0 / -- | Locked: 0")
						end
					end
					do
						local a6 = a1.Rods
						local a7 = a1.Data
						local UI = a1.UI
						local a8 = a1.Navigation
						local a9 = a1.Tables
						function a6.scoreRod(a_)
							local ba = a7.lookupItemInfo({ "Rod", "Rods", "RodShopConfig" }, a_)
							local bc = nil
							for _, r in _ip(a9.ROD_CATALOG) do
								if r.id == a_ or r.name == a_ then
									bc = r
									break
								end
							end
							local bd = (ba and (ba.rarity or ba.Rarity)) or (bc and bc.rarity) or "Common"
							local be = _tn((ba and (ba.price or ba.Price)) or (bc and bc.price)) or 0
							local bf = _tn((ba and (ba.luck or ba.Luck)) or (bc and bc.luck)) or 1
							local bh = _tn((ba and (ba.lureSpeed or ba.LureSpeed)) or (bc and bc.lureSpeed)) or 1
							local bi = a7.getRarityRank(bd)
							local bj = a5("RodSortPriority", "Best Overall")
							if bj == "Highest Rarity" then
								return bi * 1000000 + be
							elseif bj == "Highest Price" then
								return be * 100 + bi
							elseif bj == "Luck / Lure Speed" then
								return _mf((bf * 1000) + (bh * 500) + bi * 100)
							end
							return bi * 100000 + be + _mf(bf * 50)
						end
						function a6.getOwnedRodsMap()
							local a_ = a7.getPlayerData(_F)
							local ba = {}
							if type(a_) == "table" and type(a_.Rods) == "table" then
								for k, v in _pr(a_.Rods) do
									if type(v) == "table" then
										ba[v.id or k] = v
									elseif v == _T then
										ba[k] = { id = k }
									elseif type(v) == "string" then
										ba[v] = { id = v }
									end
								end
							end
							if aP then
								local bc = { aP:FindFirstChild("Backpack"), aP.Character }
								for _, bd in _ip(bc) do
									if bd then
										for _, be in _ip(bd:GetChildren()) do
											if
												be:IsA("Tool")
												and (be.Name:lower():find("rod") or be:GetAttribute("RodId"))
											then
												local bf = be:GetAttribute("RodId") or be.Name
												if not ba[bf] then
													ba[bf] = { id = bf }
												end
											end
										end
									end
								end
							end
							return ba
						end
						function a6.equipBestRod(a_)
							local ba = a7.getPlayerData(_T)
							local bc = a6.getOwnedRodsMap()
							local bd = (type(ba) == "table" and (ba.RodEquip or ba.EquippedRod)) or nil
							local be = nil
							local bf = -1
							for bh in _pr(bc) do
								local sc = a6.scoreRod(bh)
								if sc > bf then
									bf = sc
									be = bh
								end
							end
							if not be or be == bd then
								return _F, be
							end
							local ok, bh = a7.callRemoteCandidates(
								{ "Equipment/Equip", "EquipBestRod", "RodEquip", "EquipRod" },
								"Rod",
								be
							)
							if not ok then
								ok, bh = a7.callRemoteCandidates({ "EquipBestRod", "RodEquip", "EquipRod" }, be)
							end
							if ok or bh then
								local bi = a7.lookupItemInfo({ "Rod", "Rods" }, be)
								local bj = (bi and (bi.name or bi.Name)) or _ts(be)
								if not a_ then
									UI.notify("Rod Shop", "Switched to the " .. bj, 4)
								end
								if a5("AutoEquipBooksOnRodChange", _T) then
									_tkd(0.3, function()
										a6.equipBestBooks(_T)
									end)
								end
								return _T, be
							end
							return _F, be
						end
						function a6.findNextAffordableRod()
							local a_ = a7.getPlayerData(_T)
							local ba = a7.getCoins()
							local bc = a6.getOwnedRodsMap()
							local bd = a5("AutoBuyUnlockedOnly", _T)
							local be = os.clock()
							for _, bf in _ip(a9.ROD_CATALOG) do
								local bh = _tn(bf.price) or 0
								if bh > 0 and ba >= bh and not bc[bf.id] and not bc[bf.name] then
									local bi = _T
									if bd and a8 and type(a8.isIslandUnlocked) == "function" then
										bi = a8.isIslandUnlocked(bf.island, a_)
									end
									if bi then
										local bj = a3.RodFailAt[bf.id] or -999
										if (be - bj) > 120 then
											return bf
										end
									end
								end
							end
							return nil
						end
						function a6.buyRod(a_, ba)
							if a3.IsBuyingRod then
								return _F
							end
							local bc = nil
							if type(a_) == "table" then
								bc = a_
							else
								for _, r in _ip(a9.ROD_CATALOG) do
									if r.id == a_ or r.name == a_ then
										bc = r
										break
									end
								end
							end
							if not bc then
								bc = { id = _ts(a_), name = _ts(a_), price = 0, island = "island_starter" }
							end
							local bd = a6.getOwnedRodsMap()
							if bd[bc.id] or bd[bc.name] then
								if ba then
									UI.notify("Rod Shop", "You already own the " .. _ts(bc.name), 3)
								end
								return _F
							end
							local be = a7.getCoins()
							local bf = _tn(bc.price) or 0
							if bf > 0 and be < bf then
								if ba then
									UI.notify("Rod Shop", _sf("You need %s more coins", a7.formatNumber(bf - be)), 3)
								end
								return _F
							end
							if aT.IsFightingFish or a7.getSafeFishingState() ~= "Idling" then
								if ba then
									UI.notify("Rod Shop", "Finish this fish first", 3)
								end
								return _F
							end
							a3.IsBuyingRod = _T
							local bh = _F
							_pc(function()
								local ok, bi =
									a7.callRemoteCandidates({ "BuyRod", "PurchaseRod", "RodShop/Buy" }, bc.id)
								if ok and bi ~= _F then
									bh = _T
								else
									local bj = a7.getSafeRoot()
									local bk = bj and bj.CFrame or nil
									if a8 and type(a8.teleportToNPCById) == "function" then
										a8.teleportToNPCById("npc_rod_shop")
									elseif aF.teleportToNPC then
										aF.teleportToNPC("npc_rod_shop")
									end
									_tkw(0.25)
									local bl, bm =
										a7.callRemoteCandidates({ "BuyRod", "PurchaseRod", "RodShop/Buy" }, bc.id)
									if bl and bm ~= _F then
										bh = _T
									end
									if bk and a5("StayOnSpot", _F) then
										local bn = a7.getSafeRoot()
										if bn then
											bn.CFrame = aT.SavedSpot or bk
										end
									end
								end
							end)
							a3.IsBuyingRod = _F
							if bh then
								UI.notify("Rod Shop", "Bought the " .. _ts(bc.name), 4)
								if a5("AutoEquipBestRod", _F) then
									_tkd(0.2, function()
										a6.equipBestRod(_F)
									end)
								end
							else
								a3.RodFailAt[bc.id] = os.clock()
								if ba then
									UI.notify(
										"Rod Shop",
										"Couldn't buy the " .. _ts(bc.name) .. ", go to its island's rod shop",
										4
									)
								end
							end
							return bh
						end
						function a6.scoreSkill(a_)
							local ba = a7.lookupItemInfo({ "Skill", "Skills", "Book", "Books", "SkillBooks" }, a_)
							if type(ba) == "table" then
								local bc = a7.getRarityRank(ba.rarity or ba.Rarity or "Common")
								local bd = _tn(
									ba.power or ba.Power or ba.damage or ba.Damage or ba.basePower or ba.multiplier
								) or 0
								return bc * 1000 + bd
							end
							return 0
						end
						function a6.hasEquippedBook()
							local a_ = a7.getPlayerData(_F)
							if type(a_) ~= "table" or type(a_.Rods) ~= "table" then
								return _F, 0, 0
							end
							local ba = a_.Rods[a_.RodEquip]
							if type(ba) ~= "table" then
								return _F, 0, 0
							end
							local bc = ba.BookSlots or ba.bookSlots or {}
							local bd, be = 0, 0
							for _, v in _pr(bc) do
								be += 1
								if v ~= nil and v ~= "" and v ~= "None" then
									bd += 1
								end
							end
							return bd > 0, bd, be
						end
						function a6.equipBestBooks(a_)
							local ba = a7.getPlayerData(_T)
							if type(ba) ~= "table" then
								local ok, bc = a7.callRemoteCandidates({ "EquipBook", "Equipment/Equip" }, "BestBooks")
								if not a_ and ok and bc then
									UI.notify("Skill Master", "Equipped best skill books", 3)
								end
								return ok and 1 or 0
							end
							local bc = type(ba.Rods) == "table" and ba.Rods[ba.RodEquip]
							local bd = type(bc) == "table" and (bc.BookSlots or bc.bookSlots)
							if type(bd) ~= "table" then
								local ok = a7.callRemoteCandidates({ "EquipBook", "Equipment/Equip" }, "BestBooks")
								return ok and 1 or 0
							end
							local be = {}
							local bf = {}
							for bh, bi in _pr(bd) do
								if bi == nil or bi == "" or bi == "None" then
									be[#be + 1] = bh
								else
									bf[_ts(bi)] = _T
								end
							end
							table.sort(be, function(a, b)
								return _ts(a) < _ts(b)
							end)
							if #be == 0 then
								if not a_ then
									UI.notify("Skill Master", "No empty slots or spare books", 3)
								end
								return 0
							end
							local bh = (type(ba.Inventory) == "table" and (ba.Inventory.Skills or ba.Inventory.Books))
								or ba.Skills
								or ba.Books
								or {}
							local bi = {}
							for k, v in _pr(bh) do
								local bj = (type(v) == "table" and (v.skillId or v.id))
									or (type(v) == "string" and v)
									or k
								if bj and not bf[_ts(bj)] then
									bi[#bi + 1] = { id = bj, score = a6.scoreSkill(bj) }
								end
							end
							table.sort(bi, function(a, b)
								return a.score > b.score
							end)
							local bj = 0
							for i = 1, _mn(#be, #bi) do
								local bk = be[i]
								local bl = bi[i]
								local ok = a7.callRemoteCandidates(
									{ "EquipBook", "Equipment/Equip", "SkillService/Equip" },
									bk,
									bl.id
								)
								if ok then
									bj += 1
								end
							end
							if not a_ then
								if bj > 0 then
									local bk = bj > 1 and " books" or " book"
									UI.notify("Skill Master", "Equipped " .. _ts(bj) .. bk, 4)
								else
									UI.notify("Skill Master", "No empty slots or spare books", 4)
								end
							end
							return bj
						end
						function a6.parseRollAmount(a_)
							return _ts(a_) == "10x" and 10 or 1
						end
						function a6.getSkillQuote(a_)
							local n = a_ or a6.parseRollAmount(a5("SkillRollAmount", "1x"))
							local ok, ba = a7.callRemoteCandidates({ "SkillGacha/GetQuote", "SkillQuote" }, n)
							if ok and type(ba) == "table" then
								local bc = _tn(ba.coin_cost or ba.cost or ba.price) or 0
								local bd = a7.getCoins()
								if bc > 0 then
									UI.notify(
										"Skill Master",
										_sf(
											"Next %dx roll costs %s coins (you have %s)",
											n,
											a7.formatNumber(bc),
											a7.formatNumber(bd)
										),
										4
									)
								end
								return ba
							elseif ok and ba ~= nil then
								UI.notify("Skill Master", "Next roll costs " .. _ts(ba) .. " coins", 4)
								return ba
							end
							return nil
						end
						function a6.rollSkills(a_, ba)
							if a3.IsRollingSkill then
								return _F
							end
							local n = a_ or a6.parseRollAmount(a5("SkillRollAmount", "1x"))
							local bc = _tn(a5("SkillRollMaxCoins", "0")) or 0
							local bd = a7.getCoins()
							if bc > 0 and bd <= bc then
								if ba then
									UI.notify("Skill Master", "Coin reserve reached (" .. a7.formatNumber(bc) .. ")", 3)
								end
								return _F
							end
							a3.IsRollingSkill = _T
							local ok, be = a7.callRemoteCandidates({ "SkillGacha/Pull", "SkillRoll" }, "Coin", n)
							a3.IsRollingSkill = _F
							a3.LastSkillRollTick = os.clock()
							if ok and type(be) == "table" and be.ok == _F then
								if ba then
									UI.notify(
										"Skill Master",
										"The Skill Master won't roll: " .. _ts(be.reason or "insufficient coins"),
										4
									)
								end
								return _F
							end
							if a5("AutoEquipBooks", _F) then
								_tkd(0.25, function()
									a6.equipBestBooks(_T)
								end)
							end
							return ok
						end
						function a6.buyBait(a_, ba, bc)
							local bd = a_ or a5("SelectedBait", "Worm")
							local be = _mx(1, _mf(_tn(ba or a5("BaitBuyAmount", 10)) or 10))
							local ok, bf = a7.callRemoteCandidates(
								{ "BuyBait", "BaitShop/Buy", "PurchaseBait", "Shop/BuyBait" },
								bd,
								be
							)
							if not ok then
								ok, bf = a7.callRemoteCandidates({ "BuyItem", "Shop/Buy" }, "Bait", bd, be)
							end
							if not bc then
								if ok then
									UI.notify("Bait Shop", _sf("Purchased %dx %s", be, _ts(bd)), 3)
								else
									UI.notify("Bait Shop", "Couldn't purchase " .. _ts(bd), 3)
								end
							end
							return ok, bf
						end
						function a6.equipBestBait(a_)
							local ba = a7.getPlayerData(_T)
							if type(ba) ~= "table" then
								return _F
							end
							local bc = (type(ba.Inventory) == "table" and ba.Inventory.Baits) or ba.Baits or {}
							local bd = nil
							local be = -1
							for k, v in _pr(bc) do
								local bf = (type(v) == "table" and (v.amount or v.count or 1))
									or (type(v) == "number" and v)
									or 1
								if bf > 0 then
									local id = (type(v) == "table" and (v.id or v.name)) or k
									for _, b in _ip(a9.BAIT_CATALOG) do
										if b.id == id or b.name == id then
											local sc = a7.getRarityRank(b.rarity) * 10000 + b.price
											if sc > be then
												be = sc
												bd = b.id
											end
										end
									end
								end
							end
							if bd and bd ~= ba.BaitEquip then
								local ok = a7.callRemoteCandidates(
									{ "Equipment/Equip", "EquipBait", "Bait/Equip" },
									"Bait",
									bd
								)
								if ok and not a_ then
									UI.notify("Bait Shop", "Equipped " .. _ts(bd), 3)
								end
								return ok
							end
							return _F
						end
						function a6.getCurrentRodEnchant()
							local a_ = a7.getPlayerData(_F)
							if type(a_) == "table" and type(a_.Rods) == "table" then
								local ba = a_.Rods[a_.RodEquip]
								if type(ba) == "table" then
									return ba.Enchant or ba.enchant or ba.Enchantment or "None"
								end
							end
							if aP then
								local ba = aP.Character
								if ba then
									for _, bc in _ip(ba:GetChildren()) do
										if
											bc:IsA("Tool") and (bc.Name:lower():find("rod") or bc:GetAttribute("RodId"))
										then
											return bc:GetAttribute("Enchant")
												or bc:GetAttribute("Enchantment")
												or "None"
										end
									end
								end
							end
							return "None"
						end
						function a6.enchantRodOnce(a_)
							if a3.IsEnchanting then
								return _F
							end
							local ba = a5("SelectedEnchant", "Lucky")
							local bc = a6.getCurrentRodEnchant()
							if bc ~= "None" and _ts(bc):lower() == _ts(ba):lower() then
								if a_ then
									UI.notify("Enchanter", "Your rod already has " .. _ts(bc), 3)
								end
								return _T, bc
							end
							a3.IsEnchanting = _T
							local ok, bd = a7.callRemoteCandidates({
								"EnchantRod",
								"EnchantService/Roll",
								"Rod/Enchant",
								"Altar/Enchant",
							})
							if not ok then
								local be = a7.getSafeRoot()
								local bf = be and be.CFrame or nil
								if a8 and type(a8.teleportToNPCById) == "function" then
									a8.teleportToNPCById("npc_enchanter")
								end
								_tkw(0.2)
								local bh = aF.findNPCModel and aF.findNPCModel("npc_enchanter")
								if bh then
									a7.triggerPrompt(bh)
								end
								ok, bd = a7.callRemoteCandidates({ "EnchantRod", "EnchantService/Roll", "Rod/Enchant" })
								if bf and a5("StayOnSpot", _F) then
									local bi = a7.getSafeRoot()
									if bi then
										bi.CFrame = aT.SavedSpot or bf
									end
								end
							end
							a3.IsEnchanting = _F
							a3.LastEnchantTick = os.clock()
							local be = (type(bd) == "table" and (bd.enchant or bd.Enchant)) or a6.getCurrentRodEnchant()
							if a_ then
								UI.notify("Enchanter", "Rolled enchant: " .. _ts(be), 3)
							end
							return ok, be
						end
						function a6.useTotem(a_, ba)
							local bc = a_ or a5("SelectedTotem", "Luck Totem")
							local bd = _F
							if aP then
								local bp = aP:FindFirstChild("Backpack")
								local be = a7.getSafeHumanoid()
								local bf = aP.Character
								local bh = _ts(bc):lower()
								if bf then
									for _, bi in _ip(bf:GetChildren()) do
										if bi:IsA("Tool") and bi.Name:lower():find(bh:gsub(" totem", ""), 1, _T) then
											_pc(bi.Activate, bi)
											bd = _T
											break
										end
									end
								end
								if not bd and bp and be then
									for _, bi in _ip(bp:GetChildren()) do
										if bi:IsA("Tool") and bi.Name:lower():find(bh:gsub(" totem", ""), 1, _T) then
											_pc(be.EquipTool, be, bi)
											_tkw(0.1)
											_pc(bi.Activate, bi)
											bd = _T
											break
										end
									end
								end
							end
							if not bd then
								local ok = a7.callRemoteCandidates(
									{ "UseTotem", "TotemService/Use", "Totem/Activate", "ActivateTotem" },
									bc
								)
								bd = ok
							end
							if bd then
								a3.LastTotemUsedAt = os.clock()
								if not ba then
									UI.notify("Totem Shrine", "Activated " .. _ts(bc), 3)
								end
							elseif not ba then
								UI.notify("Totem Shrine", "Couldn't activate " .. _ts(bc), 3)
							end
							return bd
						end
						function a6.stepRodsAndMastery()
							local a_ = os.clock()
							local ba = a7.getPlayerData(_F)
							local bc = type(ba) == "table" and (ba.RodEquip or ba.EquippedRod) or nil
							if bc and bc ~= a3.LastKnownRod then
								a3.LastKnownRod = bc
								if a5("AutoEquipBooksOnRodChange", _T) then
									a6.equipBestBooks(_T)
								end
							end
							local bd = _mx(1.0, _tn(a5("RodBuyInterval", 3.0)) or 3.0)
							if a5("AutoBuyRod", _F) and (a_ - a3.LastRodBuyTick) >= bd then
								a3.LastRodBuyTick = a_
								local be = a6.findNextAffordableRod()
								if be then
									a6.buyRod(be, _F)
								end
							end
							if a5("AutoEquipBestRod", _F) and (a_ - a3.LastRodEquipTick) >= 3.0 then
								a3.LastRodEquipTick = a_
								a6.equipBestRod(_T)
							end
							local be = _mx(0.1, _tn(a5("SkillRollDelay", 0.5)) or 0.5)
							if a5("AutoSkillRoll", _F) and (a_ - a3.LastSkillRollTick) >= be then
								a6.rollSkills(nil, _F)
							end
							if a5("AutoEquipBooks", _F) and (a_ - a3.LastBookEquipTick) >= 3.0 then
								a3.LastBookEquipTick = a_
								a6.equipBestBooks(_T)
							end
							if (a_ - a3.LastBaitTick) >= 4.0 then
								a3.LastBaitTick = a_
								if a5("AutoBuyBait", _F) then
									local bf = a5("SelectedBait", "Worm")
									local bh = _tn(a5("BaitBuyAmount", 10)) or 10
									local bi = type(ba) == "table"
										and type(ba.Inventory) == "table"
										and ba.Inventory.Baits
									local bj = type(bi) == "table"
											and ((type(bi[bf]) == "table" and bi[bf].amount) or _tn(bi[bf]))
										or 0
									if bj < bh then
										a6.buyBait(bf, bh, _T)
									end
								end
								if a5("AutoEquipBestBait", _F) then
									a6.equipBestBait(_T)
								end
							end
							if a5("AutoEnchantRod", _F) and (a_ - a3.LastEnchantTick) >= 1.2 then
								local bf = _ts(a5("SelectedEnchant", "Lucky")):lower()
								local bh = _ts(a6.getCurrentRodEnchant()):lower()
								if bh ~= bf then
									a6.enchantRodOnce(_F)
								end
							end
							if a5("AutoUseTotem", _F) and (a_ - a3.LastTotemTick) >= 5.0 then
								a3.LastTotemTick = a_
								local bf = a5("SelectedTotem", "Luck Totem")
								local bh = 300
								for _, t in _ip(a9.TOTEM_CATALOG) do
									if t.name == bf or t.id == bf then
										bh = t.duration
										break
									end
								end
								if (a_ - a3.LastTotemUsedAt) >= bh then
									a6.useTotem(bf, _T)
								end
							end
						end
						if aY then
							local a_ = aY:AddGroupbox("Rod Progression & Mastery", "sliders")
							UI.addDropdownSafe(a_, "RodSortPriority", {
								Text = "Best Rod Priority",
								Description = "How Auto Equip Best Rod ranks rods you own",
								Values = { "Best Overall", "Highest Rarity", "Highest Price", "Luck / Lure Speed" },
								Default = "Best Overall",
								Callback = function(v)
									aT.RodSortPriority = v
								end,
							})
							UI.addToggleSafe(a_, "AutoBuyUnlockedOnly", {
								Text = "Unlocked Islands Only",
								Description = "Skips rods on islands you haven't unlocked yet",
								Default = _T,
								Callback = function(v)
									aT.AutoBuyUnlockedOnly = v
								end,
							})
							UI.addSliderSafe(a_, "RodBuyInterval", {
								Text = "Rod Scan Interval",
								Default = 3.0,
								Min = 1.0,
								Max = 15.0,
								Decimals = 1,
								Suffix = "s",
								Callback = function(v)
									aT.RodBuyInterval = _tn(v) or 3.0
								end,
							})
							UI.addToggleSafe(a_, "AutoEquipBooksOnRodChange", {
								Text = "Refill Books on Rod Swap",
								Description = "Automatically slots spare books whenever your equipped rod changes",
								Default = _T,
								Callback = function(v)
									aT.AutoEquipBooksOnRodChange = v
								end,
							})
							UI.addInputSafe(a_, "SkillRollMaxCoins", {
								Text = "Skill Roll Coin Reserve",
								Description = "Auto Roll Skills stops if coins drop to or below this amount",
								Default = "0",
								Placeholder = "0",
								Callback = function(v)
									aT.SkillRollMaxCoins = _ts(v or "0")
								end,
							})
							UI.addButtonSafe(a_, {
								Text = "Buy Next Affordable Rod",
								Callback = function()
									local ba = a6.findNextAffordableRod()
									if ba then
										a6.buyRod(ba, _T)
									else
										UI.notify("Rod Shop", "No new affordable unlocked rod available", 3)
									end
								end,
							})
							UI.addButtonSafe(a_, {
								Text = "Scan & Refresh Rod Config",
								Callback = function()
									a7.hydrateLiveConfigs()
									UI.notify("Rod Shop", _sf("Catalog has %d rods loaded", #a9.ROD_CATALOG), 3)
								end,
							})
							aV.RodStatusLabel = UI.addLabelSafe(a_, "Rod: -- | Book Slots: 0/0")
							local ba = aY:AddGroupbox("Bait, Enchanting & Totems", "sparkles")
							local bc = {}
							for _, b in _ip(a9.BAIT_CATALOG) do
								bc[#bc + 1] = b.name
							end
							UI.addDropdownSafe(ba, "SelectedBait", {
								Text = "Bait Type",
								Values = bc,
								Default = "Worm",
								Callback = function(v)
									aT.SelectedBait = v
								end,
							})
							UI.addSliderSafe(ba, "BaitBuyAmount", {
								Text = "Bait Buy Amount",
								Default = 10,
								Min = 1,
								Max = 50,
								Rounding = 0,
								Callback = function(v)
									aT.BaitBuyAmount = _tn(v) or 10
								end,
							})
							UI.addToggleSafe(ba, "AutoBuyBait", {
								Text = "Auto Buy Bait",
								Default = _F,
								Callback = function(v)
									aT.AutoBuyBait = v
								end,
							})
							UI.addToggleSafe(ba, "AutoEquipBestBait", {
								Text = "Auto Equip Best Bait",
								Default = _F,
								Callback = function(v)
									aT.AutoEquipBestBait = v
								end,
							})
							UI.addButtonSafe(ba, {
								Text = "Buy Selected Bait",
								Callback = function()
									a6.buyBait(nil, nil, _F)
								end,
							})
							UI.addDropdownSafe(ba, "SelectedEnchant", {
								Text = "Target Enchant",
								Values = a9.ENCHANT_CATALOG,
								Default = "Lucky",
								Callback = function(v)
									aT.SelectedEnchant = v
								end,
							})
							UI.addToggleSafe(ba, "AutoEnchantRod", {
								Text = "Auto Enchant Until Match",
								Description = "Rolls enchants until your rod hits the selected enchant",
								Default = _F,
								Callback = function(v)
									aT.AutoEnchantRod = v
								end,
							})
							UI.addButtonSafe(ba, {
								Text = "Enchant Rod Once",
								Callback = function()
									a6.enchantRodOnce(_T)
								end,
							})
							local bd = {}
							for _, t in _ip(a9.TOTEM_CATALOG) do
								bd[#bd + 1] = t.name
							end
							UI.addDropdownSafe(ba, "SelectedTotem", {
								Text = "Totem",
								Values = bd,
								Default = "Luck Totem",
								Callback = function(v)
									aT.SelectedTotem = v
								end,
							})
							UI.addToggleSafe(ba, "AutoUseTotem", {
								Text = "Auto Use Totem",
								Description = "Re-activates the selected totem when its timer ends",
								Default = _F,
								Callback = function(v)
									aT.AutoUseTotem = v
								end,
							})
							UI.addButtonSafe(ba, {
								Text = "Use Selected Totem",
								Callback = function()
									a6.useTotem(nil, _F)
								end,
							})
							aV.BaitEnchantStatusLabel = UI.addLabelSafe(ba, "Enchant: None | Totem: Idle")
						end
					end
					do
						local a6 = a1.Gacha
						local a7 = a1.Data
						local UI = a1.UI
						local a8 = a1.Tables
						function a6.getAuraRollCost(a9)
							local n = a9 or (_ts(a5("AuraRollAmount", "1x")) == "10x" and 10 or 1)
							local a_ = a7.getConfigTable("AuraGachaConfig", { "AuraConfig", "AuraGacha" })
							local ba = 10
							local bc = 1
							if type(a_) == "table" then
								ba = _tn(a_.CostGem or a_.GemCost or 10) or 10
								local bd = a_.RollDiscounts or a_.Discounts
								if type(bd) == "table" and bd[n] ~= nil then
									bc = _tn(bd[n]) or 1
								end
							end
							return _mf(ba * n * bc)
						end
						function a6.rollAuraOnce(a9, a_)
							if a3.IsRollingAura then
								return _F
							end
							local n = a9 or (_ts(a5("AuraRollAmount", "1x")) == "10x" and 10 or 1)
							local ba = a6.getAuraRollCost(n)
							local bc = a7.getGems()
							local bd = _tn(a5("AuraGemReserve", "0")) or 0
							if bc < ba or (bd > 0 and (bc - ba) < bd) then
								if a_ then
									UI.notify(
										"Aura Gacha",
										_sf(
											"Aura roll costs %s gems, you have %s",
											a7.formatNumber(ba),
											a7.formatNumber(bc)
										),
										4
									)
								end
								return _F
							end
							a3.IsRollingAura = _T
							local ok, be = a7.callRemoteCandidates({ "AuraRoll", "AuraGacha/Pull" }, n)
							a3.IsRollingAura = _F
							a3.LastAuraRollTick = os.clock()
							if not ok or (type(be) == "table" and be.ok == _F) then
								if a_ then
									local bf = type(be) == "table" and be.reason or "unavailable"
									UI.notify("Aura Gacha", "Aura roll failed: " .. _ts(bf), 4)
								end
								return _F
							end
							if a5("AutoEquipBestAura", _F) then
								_tkd(0.25, function()
									a6.equipBestAura(_T)
								end)
							end
							return _T, be
						end
						function a6.equipBestAura(a9)
							local a_ = a7.getPlayerData(_T)
							if type(a_) ~= "table" then
								local ok = a7.callRemoteCandidates({ "AuraEquip", "Equipment/Equip" }, "BestAura")
								return ok
							end
							local ba = (type(a_.Inventory) == "table" and a_.Inventory.Auras) or a_.Auras or {}
							local bc = nil
							local bd = 0
							for k, be in _pr(ba) do
								local bf = (type(be) == "table" and (be.auraId or be.id))
									or (type(be) == "string" and be)
									or k
								local bh = a7.lookupItemInfo({ "Aura", "Auras", "AuraGachaConfig" }, bf)
								local bi = bh and a7.getRarityRank(bh.rarity or bh.Rarity) or 0
								if bi > bd then
									bd = bi
									bc = bf
								end
							end
							if not bc or bc == a_.AuraEquip then
								return _F
							end
							local ok, be = a7.callRemoteCandidates({ "AuraEquip", "Equipment/Equip" }, "Aura", bc)
							if not ok then
								ok, be = a7.callRemoteCandidates({ "AuraEquip" }, bc)
							end
							if ok or be then
								local bf = a7.lookupItemInfo({ "Aura", "Auras" }, bc)
								local bh = (bf and (bf.name or bf.Name)) or _ts(bc)
								local bi = (bf and (bf.rarity or bf.Rarity)) or ""
								if not a9 then
									UI.notify("Aura Gacha", _sf("Best aura: %s %s", _ts(bi), _ts(bh)), 4)
								end
								return _T
							end
							return _F
						end
						function a6.pickBestCratePull(a9)
							local a_ = nil
							local ba = 0
							for _, bc in _ip(a9 or {}) do
								if type(bc) == "table" then
									local bd = a7.getRarityRank(bc.rarity or bc.Rarity or "Common")
									if bd > ba then
										ba = bd
										a_ = bc
									end
								end
							end
							return a_
						end
						function a6.openCrateOnce(a9, a_, ba)
							if a3.IsOpeningCrate then
								return _F
							end
							local bc = a9 or a5("SelectedCrate", "Basic Crate")
							local bd = _mx(1, _mf(_tn(a_ or a5("CrateAmount", 1)) or 1))
							a3.IsOpeningCrate = _T
							local ok, be = a7.callRemoteCandidates({ "CrateService/Open", "OpenChest" }, bc, bd)
							a3.IsOpeningCrate = _F
							a3.LastCrateTick = os.clock()
							if ok and type(be) == "table" then
								if be.ok then
									local bf = a6.pickBestCratePull(be.results)
									if bf then
										local bh = bf.rod_skin_id or bf.itemId or bf.id
										local bi =
											a7.lookupItemInfo({ "RodSkin", "RodSkins", "CrateDrops", "Skin" }, bh)
										local bj = (bi and (bi.name or bi.Name)) or _ts(bh)
										local bk = bf.is_new and " (new)" or ""
										local bl = _sf("Best pull: %s %s%s", _ts(bf.rarity or "Common"), _ts(bj), bk)
										a3.LastPullText = bl
										if ba then
											UI.notify("Crates", bl, 4)
										end
									end
									return _T
								else
									local bf = a7.getConfigTable("CrateConfig", { "CratesConfig" })
									local bh = type(bf) == "table" and bf.FailMessages or {}
									local bi = (type(bh) == "table" and bh[be.reason]) or "The chest didn't open"
									if not ba and a5("AutoChest", _F) then
										aT.AutoChest = _F
										UI.setControlValueSafe("AutoChest", _F)
									end
									UI.notify("Crates", _ts(bi), 4)
									return _F
								end
							elseif not ok and ba then
								UI.notify("Crates", "The chest didn't open", 4)
							end
							return ok
						end
						function a6.hatchEggOnce(a9, a_, ba)
							if a3.IsHatchingEgg then
								return _F
							end
							local bc = a9 or a5("SelectedEgg", "Starter Egg")
							local bd = _ts(a_ or a5("EggRollAmount", "1x"))
							local n = bd == "10x" and 10 or (bd == "3x" and 3 or 1)
							a3.IsHatchingEgg = _T
							local ok, be = a7.callRemoteCandidates(
								{ "EggService/Open", "HatchEgg", "OpenEgg", "PetGacha/Pull" },
								bc,
								n
							)
							a3.IsHatchingEgg = _F
							a3.LastEggTick = os.clock()
							if ok and type(be) == "table" and be.ok == _F then
								if ba then
									UI.notify(
										"Eggs",
										"Couldn't hatch " .. _ts(bc) .. ": " .. _ts(be.reason or "insufficient funds"),
										4
									)
								end
								return _F
							end
							if ba and ok then
								UI.notify("Eggs", _sf("Hatched %dx %s", n, _ts(bc)), 3)
							end
							return ok
						end
						function a6.scanQuests()
							local a9 = a7.getPlayerData(_F)
							local a_ = 0
							local ba = 0
							local bc = {}
							local bd = {}
							if type(a9) == "table" then
								local be = a9.Quests
									or a9.ActiveQuests
									or (type(a9.QuestData) == "table" and a9.QuestData.Active)
								if type(be) == "table" then
									for bf, q in _pr(be) do
										a_ += 1
										local id = (type(q) == "table" and (q.id or q.questId)) or bf
										local bh = type(q) == "table"
											and (
												q.completed
												or q.Completed
												or q.ready
												or (q.progress and q.goal and q.progress >= q.goal)
											)
										if bh then
											ba += 1
											bd[#bd + 1] = id
										end
									end
								end
							end
							local be = a7.getConfigTable("QuestContents", { "QuestConfig", "QuestsConfig", "Quests" })
							if type(be) == "table" then
								for k, q in _pr(be) do
									if type(q) == "table" then
										bc[#bc + 1] = q.id or k
									end
								end
							end
							a3.LastQuestSummary = _sf("%d active (%d ready)", a_, ba)
							return a_, ba, bd, bc
						end
						function a6.acceptAndClaimQuests(a9)
							local _, _, a_, ba = a6.scanQuests()
							local bc = 0
							local bd = 0
							for _, be in _ip(a_) do
								local ok = a7.callRemoteCandidates(
									{ "QuestService/Claim", "ClaimQuest", "CompleteQuest", "TurnInQuest" },
									be
								)
								if ok then
									bc += 1
								end
							end
							if bc == 0 then
								local be = a7.callRemoteCandidates({ "QuestService/ClaimAll", "ClaimAllQuests" })
								if be then
									bc += 1
								end
							end
							for i = 1, _mn(#ba, 8) do
								local ok = a7.callRemoteCandidates(
									{ "QuestService/Accept", "AcceptQuest", "StartQuest" },
									ba[i]
								)
								if ok then
									bd += 1
								end
							end
							if not a9 then
								UI.notify("Quests", _sf("Accepted %d | Claimed %d quests", bd, bc), 3)
							end
							return bd, bc
						end
						function a6.scanBestiaryProgress(a9)
							local a_ = a7.getPlayerData(_F)
							local ba = 0
							local bc = 0
							local bd = type(a_) == "table"
								and (a_.Bestiary or a_.FishIndex or a_.CaughtFish or a_.DiscoveredFish)
							if type(bd) == "table" then
								for _, v in _pr(bd) do
									if v then
										ba += 1
									end
								end
							end
							local be = a7.getConfigTable("Fish", { "FishConfig", "Fishes", "BestiaryConfig" })
							if type(be) == "table" then
								for _, v in _pr(be) do
									if type(v) == "table" then
										bc += 1
									end
								end
							end
							local bf = bc > 0 and _sf("%d/%d (%.1f%%)", ba, bc, (ba / bc) * 100)
								or _sf("%d discovered", ba)
							a3.LastBestiarySummary = bf
							if a9 then
								UI.notify("Bestiary", "Bestiary progress: " .. bf, 4)
							end
							return ba, bc, bf
						end
						function a6.claimDailyReward(a9)
							local ok, a_ = a7.callRemoteCandidates({ "DailyReward/Claim", "Daily" })
							if ok and (a_ == _T or (type(a_) == "table" and (a_.ok or a_.claimed))) then
								if not a9 then
									UI.notify("Rewards", "Daily reward claimed", 4)
								end
								return _T
							end
							return _F
						end
						function a6.claimAllGifts(a9)
							local ok, a_ = a7.callRemoteCandidates({ "GiftService/ClaimAll", "Gifts" })
							if ok and not a9 then
								UI.notify("Rewards", "Checked and claimed incoming gifts", 3)
							end
							return ok, a_
						end
						function a6.claimGroupReward(a9)
							local ok, a_ = a7.callRemoteCandidates({ "GroupReward/Claim", "Group" })
							local ba = "Tried to claim the group reward"
							if ok and type(a_) == "table" then
								if a_.ok or a_.claimed then
									ba = "Group reward claimed"
								elseif a_.reason then
									ba = "Group reward: " .. _ts(a_.reason)
								end
							end
							if not a9 then
								UI.notify("Rewards", ba, 4)
							end
							return ok, a_
						end
						function a6.redeemCode(a9, a_)
							local ba = a7.trim(a9)
							if ba == "" then
								if not a_ then
									UI.notify("Codes", "Type a code first", 3)
								end
								return _F
							end
							local ok, bc = a7.callRemoteCandidates({ "RedeemCode", "Redeem", "CodeService/Redeem" }, ba)
							local bd = ok and (
									bc == 0
									or bc == 7
									or bc == _T
									or (type(bc) == "table" and (bc.ok or bc.success))
								)
							if not a_ then
								if bd then
									UI.notify("Codes", "Redeemed code: " .. ba, 4)
								else
									UI.notify("Codes", ba .. " didn't work", 4)
								end
							end
							return bd
						end
						function a6.redeemAllKnownCodes()
							local a9 = 0
							for _, a_ in _ip(a8.KNOWN_PROMO_CODES) do
								if not a3.RedeemedSessionCodes[a_] then
									a3.RedeemedSessionCodes[a_] = _T
									if a6.redeemCode(a_, _T) then
										a9 += 1
									end
									_tkw(0.15)
								end
							end
							UI.notify("Codes", _sf("Swept %d known codes (%d accepted)", #a8.KNOWN_PROMO_CODES, a9), 4)
							return a9
						end
						function a6.stepGachaAndProgression()
							local a9 = os.clock()
							local a_ = _mx(0.2, _tn(a5("AuraRollDelay", 0.6)) or 0.6)
							if a5("AutoAuraRoll", _F) and (a9 - a3.LastAuraRollTick) >= a_ then
								a6.rollAuraOnce(nil, _F)
							end
							if a5("AutoEquipBestAura", _F) and (a9 - a3.LastAuraEquipTick) >= 3.0 then
								a3.LastAuraEquipTick = a9
								a6.equipBestAura(_T)
							end
							local ba = _mx(0.1, _tn(a5("CrateDelay", 0.4)) or 0.4)
							if a5("AutoChest", _F) and (a9 - a3.LastCrateTick) >= ba then
								a6.openCrateOnce(nil, nil, _F)
							end
							if a5("AutoHatchEggs", _F) and (a9 - a3.LastEggTick) >= 0.8 then
								a6.hatchEggOnce(nil, nil, _F)
							end
							if
								(a5("AutoAcceptQuests", _F) or a5("AutoClaimQuests", _F))
								and (a9 - a3.LastQuestTick) >= 8.0
							then
								a3.LastQuestTick = a9
								local _, _, bc, bd = a6.scanQuests()
								if a5("AutoClaimQuests", _F) then
									for _, be in _ip(bc) do
										a7.callRemoteCandidates(
											{ "QuestService/Claim", "ClaimQuest", "CompleteQuest" },
											be
										)
									end
								end
								if a5("AutoAcceptQuests", _F) then
									for i = 1, _mn(#bd, 4) do
										a7.callRemoteCandidates({ "QuestService/Accept", "AcceptQuest" }, bd[i])
									end
								end
							end
							if a5("AutoTrackBestiary", _F) and (a9 - a3.LastBestiaryTick) >= 12.0 then
								a3.LastBestiaryTick = a9
								a6.scanBestiaryProgress(_F)
							end
							local bc = _mx(10, _tn(a5("AutoClaimDailyInterval", 60)) or 60)
							if (a5("AutoDaily", _F) or a5("AutoGifts", _F)) and (a9 - a3.LastRewardTick) >= bc then
								a3.LastRewardTick = a9
								if a5("AutoDaily", _F) then
									a6.claimDailyReward(_T)
								end
								if a5("AutoGifts", _F) then
									a6.claimAllGifts(_T)
								end
							end
							if a5("AutoRedeemKnownCodes", _F) and not a3.RedeemedSessionCodes._SweptAll then
								a3.RedeemedSessionCodes._SweptAll = _T
								_tks(a6.redeemAllKnownCodes)
							end
						end
						if aZ then
							local a9 = aZ:AddGroupbox("Gacha, Crates & Eggs", "package")
							UI.addSliderSafe(a9, "AuraRollDelay", {
								Text = "Aura Roll Delay",
								Default = 0.6,
								Min = 0.2,
								Max = 5.0,
								Decimals = 1,
								Suffix = "s",
								Callback = function(v)
									aT.AuraRollDelay = _tn(v) or 0.6
								end,
							})
							UI.addInputSafe(a9, "AuraGemReserve", {
								Text = "Aura Gem Reserve",
								Description = "Stops Auto Roll Auras before dropping below this gem count",
								Default = "0",
								Placeholder = "0",
								Callback = function(v)
									aT.AuraGemReserve = _ts(v or "0")
								end,
							})
							UI.addSliderSafe(a9, "CrateDelay", {
								Text = "Chest Open Delay",
								Default = 0.4,
								Min = 0.1,
								Max = 3.0,
								Decimals = 1,
								Suffix = "s",
								Callback = function(v)
									aT.CrateDelay = _tn(v) or 0.4
								end,
							})
							local a_ = {}
							for _, e in _ip(a8.EGG_CATALOG) do
								a_[#a_ + 1] = e.name
							end
							UI.addDropdownSafe(a9, "SelectedEgg", {
								Text = "Egg",
								Values = a_,
								Default = "Starter Egg",
								Callback = function(v)
									aT.SelectedEgg = v
								end,
							})
							UI.addDropdownSafe(a9, "EggRollAmount", {
								Text = "Egg Hatch Amount",
								Values = { "1x", "3x", "10x" },
								Default = "1x",
								Callback = function(v)
									aT.EggRollAmount = v
								end,
							})
							UI.addToggleSafe(a9, "AutoHatchEggs", {
								Text = "Auto Hatch Eggs",
								Default = _F,
								Callback = function(v)
									aT.AutoHatchEggs = v
								end,
							})
							UI.addButtonSafe(a9, {
								Text = "Check Aura Roll Cost",
								Callback = function()
									local n = _ts(a5("AuraRollAmount", "1x")) == "10x" and 10 or 1
									local ba = a6.getAuraRollCost(n)
									local bc = a7.getGems()
									UI.notify(
										"Aura Gacha",
										_sf(
											"%dx Aura roll costs %s gems (you have %s)",
											n,
											a7.formatNumber(ba),
											a7.formatNumber(bc)
										),
										4
									)
								end,
							})
							UI.addButtonSafe(a9, {
								Text = "Hatch Egg Once",
								Callback = function()
									a6.hatchEggOnce(nil, nil, _T)
								end,
							})
							aV.GachaStatusLabel = UI.addLabelSafe(a9, "Gems: -- | Last Pull: None")
							local ba = aZ:AddGroupbox("Quests, Bestiary & Codes", "book-open")
							UI.addToggleSafe(ba, "AutoAcceptQuests", {
								Text = "Auto Accept Quests",
								Default = _F,
								Callback = function(v)
									aT.AutoAcceptQuests = v
								end,
							})
							UI.addToggleSafe(ba, "AutoClaimQuests", {
								Text = "Auto Claim Completed Quests",
								Default = _F,
								Callback = function(v)
									aT.AutoClaimQuests = v
								end,
							})
							UI.addToggleSafe(ba, "AutoTrackBestiary", {
								Text = "Auto Track Bestiary",
								Default = _F,
								Callback = function(v)
									aT.AutoTrackBestiary = v
								end,
							})
							UI.addSliderSafe(ba, "AutoClaimDailyInterval", {
								Text = "Daily/Gift Check Interval",
								Default = 60,
								Min = 10,
								Max = 300,
								Rounding = 0,
								Suffix = "s",
								Callback = function(v)
									aT.AutoClaimDailyInterval = _tn(v) or 60
								end,
							})
							UI.addToggleSafe(ba, "AutoRedeemKnownCodes", {
								Text = "Auto Redeem Known Codes",
								Default = _F,
								Callback = function(v)
									aT.AutoRedeemKnownCodes = v
								end,
							})
							UI.addButtonSafe(ba, {
								Text = "Accept & Claim Quests",
								Callback = function()
									a6.acceptAndClaimQuests(_F)
								end,
							})
							UI.addButtonSafe(ba, {
								Text = "Check Bestiary Progress",
								Callback = function()
									a6.scanBestiaryProgress(_T)
								end,
							})
							UI.addButtonSafe(ba, {
								Text = "Redeem All Known Codes",
								Callback = function()
									_tks(a6.redeemAllKnownCodes)
								end,
							})
							UI.addButtonSafe(ba, {
								Text = "Claim All Rewards Now",
								Callback = function()
									a6.claimDailyReward(_F)
									a6.claimAllGifts(_F)
									a6.claimGroupReward(_F)
								end,
							})
							aV.QuestBestiaryLabel = UI.addLabelSafe(ba, "Quests: 0 active | Bestiary: 0/0")
						end
					end
					do
						local a6 = a1.Navigation
						local a7 = a1.Data
						local UI = a1.UI
						local a8 = a1.Tables
						local a9 = "KatalystHub/" .. aW .. "/rejoin_spot.json"
						function a6.isIslandUnlocked(a_, ba)
							if not a_ or a_ == "" or a_ == "island_starter" then
								return _T
							end
							local bc = ba or a7.getPlayerData(_F)
							if type(bc) ~= "table" then
								return _T
							end
							local bd = bc.UnlockedIslands or bc.unlockedIslands or bc.Islands
							if type(bd) ~= "table" then
								return _T
							end
							if bd[a_] ~= nil then
								return bd[a_] ~= _F
							end
							return _tfd(bd, a_) ~= nil
						end
						function a6.getCurrentIslandId()
							local a_ = a7.getController("IslandRegionController")
							if type(a_) == "table" and type(a_.GetCurrentIslandId) == "function" then
								local ok, id = _pc(a_.GetCurrentIslandId, a_)
								if ok and type(id) == "string" and id ~= "" then
									return id
								end
							end
							if aP then
								local ba = aP:GetAttribute("CurrentIsland") or aP:GetAttribute("IslandId")
								if type(ba) == "string" and ba ~= "" then
									return ba
								end
							end
							local ba = a7.getSafeRoot()
							if ba then
								local bc = "island_starter"
								local bd = math.huge
								for _, be in _pr(a8.ISLAND_COORDS) do
									local bf = be.center or (be.spawn and be.spawn.Position)
									if _tf(bf) == "Vector3" then
										local d = (ba.Position - bf).Magnitude
										if d < bd then
											bd = d
											bc = be.id
										end
									end
								end
								return bc
							end
							return "island_starter"
						end
						function a6.getIslandDisplayName(a_)
							for ba, bc in _pr(a8.ISLAND_COORDS) do
								if bc.id == a_ or ba == a_ then
									return ba
								end
							end
							return _ts(a_ or "Starter Island")
						end
						function a6.scanWorkspaceLocations(a_)
							local ba = 0
							local bc = 0
							table.clear(a3.DiscoveredNPCs)
							table.clear(a3.DiscoveredIslands)
							a3.DiscoveredFerry = nil
							local bd = workspace:FindFirstChild("NPCs") or workspace
							for _, be in _ip(bd:GetDescendants()) do
								if be:IsA("Model") or be:IsA("BasePart") then
									local nm = be.Name:lower()
									local bf = _ts(
										be:GetAttribute("NPCID")
											or be:GetAttribute("npcId")
											or be:GetAttribute("NpcName")
											or ""
									):lower()
									for bh, bi in _pr(a8.NPC_COORDS) do
										local bj = (nm == bh:lower()) or (bf == bh:lower())
										if not bj then
											for _, bk in _ip(bi.aliases) do
												if nm:find(bk, 1, _T) or bf:find(bk, 1, _T) then
													bj = _T
													break
												end
											end
										end
										if bj then
											local bk = a7.resolvePosition(be)
											if bk then
												a3.DiscoveredNPCs[bh] = a3.DiscoveredNPCs[bh] or {}
												_tin(a3.DiscoveredNPCs[bh], { instance = be, cframe = _cf(bk) })
												ba += 1
												if bh == "npc_ferry_captain" and not a3.DiscoveredFerry then
													a3.DiscoveredFerry = be
												end
											end
											break
										end
									end
									if nm:find("fast_travel", 1, _T) or nm:find("ferry", 1, _T) then
										if not a3.DiscoveredFerry then
											a3.DiscoveredFerry = be
										end
									end
								end
							end
							local be = workspace:FindFirstChild("Islands")
								or workspace:FindFirstChild("Map")
								or workspace
							for _, bf in _ip(be:GetChildren()) do
								local nm = bf.Name:lower()
								for bh, bi in _pr(a8.ISLAND_COORDS) do
									local bj = (nm == bi.id:lower()) or (nm == bh:lower())
									if not bj then
										for _, bk in _ip(bi.searchAliases) do
											if nm:find(bk, 1, _T) then
												bj = _T
												break
											end
										end
									end
									if bj then
										local bk = a7.resolvePosition(bf)
										if bk then
											a3.DiscoveredIslands[bi.id] = { instance = bf, center = bk }
											bi.center = bk
											bc += 1
										end
										break
									end
								end
							end
							if not a_ then
								UI.notify("Navigator", _sf("Synced %d islands & %d NPC instances", bc, ba), 3)
							end
							return bc, ba
						end
						function a6.safeTeleportTo(a_, ba)
							local bc = a7.getSafeRoot()
							if not bc then
								return _F
							end
							local bd = a7.resolvePosition(a_)
							if not bd then
								return _F
							end
							if _tf(a_) == "CFrame" then
								if _tf(ba) == "Vector3" then
									bc.CFrame = a_ + ba
								else
									bc.CFrame = a_
								end
							else
								local be = _tf(ba) == "Vector3" and ba or _vn(0, 3, 0)
								local bf = bc.CFrame.Rotation
								bc.CFrame = _cf(bd + be) * bf
							end
							bc.AssemblyLinearVelocity = _V3.zero
							bc.AssemblyAngularVelocity = _V3.zero
							return _T
						end
						function a6.teleportToNPCById(a_, ba)
							local bc = a8.EXTENDED_NPCS[a_] or a8.NPCS[a_] or a_
							if ba and (aT.IsFightingFish or a7.getSafeFishingState() ~= "Idling") then
								UI.notify("NPC Teleport", "Finish this fish first", 3)
								return _F
							end
							local bd = a7.getSafeRoot()
							if not bd then
								return _F
							end
							local be = aF.findNPCModel and aF.findNPCModel(bc)
							if be then
								local bf = be.PrimaryPart
									or be:FindFirstChild("HumanoidRootPart")
									or be:FindFirstChildWhichIsA("BasePart")
								if bf then
									a3.IsTeleporting = _T
									bd.CFrame = bf.CFrame * _cf(0, 0, -4)
									bd.AssemblyLinearVelocity = _V3.zero
									a3.IsTeleporting = _F
									return _T
								end
							end
							local bf = a3.DiscoveredNPCs[bc]
							if type(bf) == "table" and #bf > 0 then
								local bh = bf[1]
								local bi = math.huge
								for _, bj in _ip(bf) do
									local d = (bd.Position - bj.cframe.Position).Magnitude
									if d < bi then
										bi = d
										bh = bj
									end
								end
								if bh then
									a3.IsTeleporting = _T
									a6.safeTeleportTo(bh.cframe, _vn(0, 2, -4))
									a3.IsTeleporting = _F
									return _T
								end
							end
							local bh = a6.getCurrentIslandId()
							local bi = nil
							for _, bj in _pr(a8.ISLAND_COORDS) do
								if bj.id == bh then
									bi = bj
									break
								end
							end
							local bj = a8.NPC_COORDS[bc]
							if bi and bj and bi[bj.zoneKey] then
								a3.IsTeleporting = _T
								local ok = a6.safeTeleportTo(bi[bj.zoneKey], bj.defaultOffset)
								a3.IsTeleporting = _F
								return ok
							end
							return _F
						end
						function a6.teleportToIslandZone(a_, ba)
							if aT.IsFightingFish or a7.getSafeFishingState() ~= "Idling" then
								UI.notify("Navigator", "Finish this fish first", 3)
								return _F
							end
							local bc = a8.ISLAND_COORDS[a_]
							if not bc then
								return _F
							end
							local bd = {
								Dock = bc.dock,
								Ferry = bc.ferry,
								Spawn = bc.spawn,
								["Water Spot"] = bc.waterSpot,
								["Fish Seller"] = bc.fishSeller,
								["Rod Shop"] = bc.rodShop,
								["Skill Master"] = bc.skillMaster,
								["Totem Shrine"] = bc.totemShrine,
								Enchanter = bc.enchanter,
								["Quest Giver"] = bc.questGiver,
								["Egg Pedestal"] = bc.eggPedestal,
							}
							local be = bd[ba] or bc.dock or bc.spawn
							if be then
								a3.IsTeleporting = _T
								local ok = a6.safeTeleportTo(be, _vn(0, 2, 0))
								a3.IsTeleporting = _F
								if ok then
									UI.notify("Navigator", _sf("Teleported to %s (%s)", a_, _ts(ba)), 3)
								end
								return ok
							end
							return _F
						end
						function a6.sailToIsland(a_)
							if a3.IsSailing then
								return _F
							end
							local ba = a_ or a5("SelectedIsland", "Starter Island")
							local bc = a8.ISLAND_COORDS[ba]
							local bd = (bc and bc.id) or a8.ISLANDS[ba] or "island_starter"
							if not a6.isIslandUnlocked(bd) then
								UI.notify("Sailing", "Can't sail to " .. _ts(ba) .. " yet, unlock it first", 4)
								return _F
							end
							a3.IsSailing = _T
							local be = _F
							_pc(function()
								if a3.DiscoveredFerry then
									a6.safeTeleportTo(a3.DiscoveredFerry, _vn(0, 3, -4))
									_tkw(0.2)
									a7.triggerPrompt(a3.DiscoveredFerry)
								end
								local ok, bf = a7.callRemoteCandidates(
									{ "Sail", "IslandService/Sail", "Ferry/Sail", "FastTravel/Sail" },
									bd
								)
								if ok and bf ~= 0 and bf ~= _F then
									be = _T
								end
							end)
							a3.IsSailing = _F
							if be then
								UI.notify("Sailing", "Sailing to " .. _ts(ba), 4)
							else
								UI.notify("Sailing", "Can't sail to " .. _ts(ba) .. " yet, unlock it first", 4)
							end
							return be
						end
						function a6.saveRejoinSpot(cf)
							local a_ = cf or aT.SavedSpot
							if not a_ then
								local ba = a7.getSafeRoot()
								if ba then
									a_ = ba.CFrame
									aT.SavedSpot = a_
								end
							end
							if _tf(a_) ~= "CFrame" then
								return _F
							end
							if type(writefile) ~= "function" then
								return _F
							end
							_pc(function()
								if type(makefolder) == "function" then
									_pc(makefolder, "KatalystHub")
									_pc(makefolder, "KatalystHub/" .. aW)
								end
								local ba = { a_:GetComponents() }
								local bc = aJ:JSONEncode({ placeId = game.PlaceId, cframe = ba, savedAt = os.time() })
								writefile(a9, bc)
							end)
							return _T
						end
						function a6.loadRejoinSpot(a_)
							if type(isfile) ~= "function" or type(readfile) ~= "function" then
								return nil
							end
							if not isfile(a9) then
								return nil
							end
							local ok, ba = _pc(readfile, a9)
							if not ok or type(ba) ~= "string" then
								return nil
							end
							local bc, bd = _pc(aJ.JSONDecode, aJ, ba)
							if not bc or type(bd) ~= "table" or type(bd.cframe) ~= "table" or #bd.cframe < 12 then
								return nil
							end
							local cf = _cf(table.unpack(bd.cframe, 1, 12))
							aT.SavedSpot = cf
							if a_ then
								a6.safeTeleportTo(cf, _V3.zero)
							end
							return cf
						end
						function a6.stepNavigation()
							local a_ = os.clock()
							if (a_ - a3.LastSpotTick) >= 1.0 then
								a3.LastSpotTick = a_
								if
									a5("StayOnSpot", _F)
									and aT.SavedSpot
									and not aT.IsFightingFish
									and not a3.IsSelling
									and not a3.IsSailing
								then
									local ba = a7.getSafeRoot()
									if ba and (ba.Position - aT.SavedSpot.Position).Magnitude > 18 then
										a6.safeTeleportTo(aT.SavedSpot, _V3.zero)
									end
								end
							end
							if (a_ - a3.LastTelemetryTick) >= 1.5 then
								a3.LastTelemetryTick = a_
								local ba, bc, bd = a1.Selling.getBagStats()
								local be = bc and _ts(bc) or "--"
								if aV.BagStatusLabel and type(aV.BagStatusLabel.SetText) == "function" then
									aV.BagStatusLabel:SetText(_sf("Bag: %d / %s | Locked: %d", ba, be, bd))
								end
								local bf = a7.getPlayerData(_F)
								local bh = (type(bf) == "table" and (bf.RodEquip or bf.EquippedRod)) or "--"
								local _, bi, bj = a1.Rods.hasEquippedBook()
								if aV.RodStatusLabel and type(aV.RodStatusLabel.SetText) == "function" then
									aV.RodStatusLabel:SetText(_sf("Rod: %s | Book Slots: %d/%d", _ts(bh), bi, bj))
								end
								if
									aV.BaitEnchantStatusLabel
									and type(aV.BaitEnchantStatusLabel.SetText) == "function"
								then
									local bk = a1.Rods.getCurrentRodEnchant()
									local bl =
										_mx(0, _mf((a3.LastTotemUsedAt > 0 and (300 - (a_ - a3.LastTotemUsedAt))) or 0))
									local bm = bl > 0 and (_ts(bl) .. "s") or "Idle"
									aV.BaitEnchantStatusLabel:SetText(_sf("Enchant: %s | Totem: %s", _ts(bk), bm))
								end
								if aV.GachaStatusLabel and type(aV.GachaStatusLabel.SetText) == "function" then
									aV.GachaStatusLabel:SetText(
										_sf("Gems: %s | %s", a7.formatNumber(a7.getGems()), _ts(a3.LastPullText))
									)
								end
								if aV.QuestBestiaryLabel and type(aV.QuestBestiaryLabel.SetText) == "function" then
									aV.QuestBestiaryLabel:SetText(
										_sf("Quests: %s | Bestiary: %s", a3.LastQuestSummary, a3.LastBestiarySummary)
									)
								end
								if aV.LocationStatusLabel and type(aV.LocationStatusLabel.SetText) == "function" then
									local bk = a6.getCurrentIslandId()
									local bl = a6.getIslandDisplayName(bk)
									local bm = a7.getSafeRoot()
									local bn = bm
											and _sf(
												"%d, %d, %d",
												_mf(bm.Position.X),
												_mf(bm.Position.Y),
												_mf(bm.Position.Z)
											)
										or "0, 0, 0"
									aV.LocationStatusLabel:SetText(_sf("Island: %s | Pos: (%s)", bl, bn))
								end
							end
						end
						if aX then
							local a_ = aX:AddGroupbox("Island & NPC Navigator", "map")
							UI.addDropdownSafe(a_, "SelectedIslandZone", {
								Text = "Island Zone",
								Values = {
									"Dock",
									"Ferry",
									"Spawn",
									"Water Spot",
									"Fish Seller",
									"Rod Shop",
									"Skill Master",
									"Totem Shrine",
									"Enchanter",
									"Quest Giver",
									"Egg Pedestal",
								},
								Default = "Dock",
								Callback = function(v)
									aT.SelectedIslandZone = v
								end,
							})
							local ba = {}
							for bc in _pr(a8.EXTENDED_NPCS) do
								ba[#ba + 1] = bc
							end
							table.sort(ba)
							UI.addDropdownSafe(a_, "SelectedExtendedNPC", {
								Text = "Extended NPC",
								Values = ba,
								Default = "Fish Seller",
								Callback = function(v)
									aT.SelectedExtendedNPC = v
								end,
							})
							UI.addToggleSafe(a_, "RejoinSpotEnabled", {
								Text = "Persist Spot Across Rejoins",
								Description = "Saves your spot to disk and restores it when rejoining",
								Default = _F,
								Callback = function(v)
									aT.RejoinSpotEnabled = v
									if v then
										a6.saveRejoinSpot()
									end
								end,
							})
							UI.addToggleSafe(a_, "AutoReturnSpotOnRespawn", {
								Text = "Return to Spot on Respawn",
								Default = _T,
								Callback = function(v)
									aT.AutoReturnSpotOnRespawn = v
								end,
							})
							UI.addButtonSafe(a_, {
								Text = "Teleport to Island Zone",
								Callback = function()
									local bc = a5("SelectedIsland", "Starter Island")
									local bd = a5("SelectedIslandZone", "Dock")
									a6.teleportToIslandZone(bc, bd)
								end,
							})
							UI.addButtonSafe(a_, {
								Text = "Go To Extended NPC",
								Callback = function()
									local bc = a5("SelectedExtendedNPC", "Fish Seller")
									if not a6.teleportToNPCById(bc, _T) then
										UI.notify("NPC Teleport", "They aren't on this island", 3)
									end
								end,
							})
							UI.addButtonSafe(a_, {
								Text = "Safe Sail (Unlock Check)",
								Callback = function()
									a6.sailToIsland(a5("SelectedIsland", "Starter Island"))
								end,
							})
							UI.addButtonSafe(a_, {
								Text = "Refresh Island & NPC Coords",
								Callback = function()
									a6.scanWorkspaceLocations(_F)
								end,
							})
							UI.addButtonSafe(a_, {
								Text = "Save & Rejoin Same Spot",
								Callback = function()
									a6.saveRejoinSpot()
									if aK and aP then
										_pc(aK.TeleportToPlaceInstance, aK, game.PlaceId, game.JobId, aP)
									end
								end,
							})
							aV.LocationStatusLabel = UI.addLabelSafe(a_, "Island: Starter Island | Pos: (0, 0, 0)")
						end
					end
					do
						a1.Data.hydrateLiveConfigs()
						a1.Navigation.scanWorkspaceLocations(_T)
						if a5("RejoinSpotEnabled", _F) then
							_tkd(0.5, function()
								a1.Navigation.loadRejoinSpot(_T)
							end)
						end
						if aP then
							a2.CharAdded = aP.CharacterAdded:Connect(function()
								if a3.Unloaded or S.Unloaded then
									return
								end
								_tkw(0.6)
								if a5("AutoReturnSpotOnRespawn", _T) and aT.SavedSpot then
									a1.Navigation.safeTeleportTo(aT.SavedSpot, _V3.zero)
								end
							end)
						end
						S.StepHooks = S.StepHooks or {}
						_tin(S.StepHooks, {
							name = "ShopProgExt_SellingAndLock",
							fn = function()
								if a3.Unloaded or S.Unloaded or (aQ and aQ.Unloaded) then
									return
								end
								a1.Selling.stepSelling()
							end,
						})
						_tin(S.StepHooks, {
							name = "ShopProgExt_RodsBaitEnchantTotem",
							fn = function()
								if a3.Unloaded or S.Unloaded or (aQ and aQ.Unloaded) then
									return
								end
								a1.Rods.stepRodsAndMastery()
							end,
						})
						_tin(S.StepHooks, {
							name = "ShopProgExt_GachaQuestsBestiary",
							fn = function()
								if a3.Unloaded or S.Unloaded or (aQ and aQ.Unloaded) then
									return
								end
								a1.Gacha.stepGachaAndProgression()
							end,
						})
						_tin(S.StepHooks, {
							name = "ShopProgExt_NavigationAndTelemetry",
							fn = function()
								if a3.Unloaded or S.Unloaded or (aQ and aQ.Unloaded) then
									return
								end
								a1.Navigation.stepNavigation()
							end,
						})
						S.UnloadHooks = S.UnloadHooks or {}
						_tin(S.UnloadHooks, function()
							a3.Unloaded = _T
							a3.IsSelling = _F
							a3.IsBuyingRod = _F
							a3.IsRollingSkill = _F
							a3.IsRollingAura = _F
							a3.IsOpeningCrate = _F
							a3.IsHatchingEgg = _F
							a3.IsSailing = _F
							a3.IsTeleporting = _F
							a3.IsEnchanting = _F
							for k, a6 in _pr(a2) do
								if a6 and _tf(a6) == "RBXScriptConnection" then
									_pc(function()
										a6:Disconnect()
									end)
								end
								a2[k] = nil
							end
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
					local S = aF.S or {}
					local aJ = aF.State or {}
					local aK = aF.Connections or {}
					local aL = aF.Labels or {}
					local aM = aF.ESPObjects or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.State = S.State or aJ
					S.Connections = S.Connections or aK
					local function aN(aO)
						if game and type(game.GetService) == "function" then
							local ok, aP = _pc(game.GetService, game, aO)
							if ok and aP then
								return aP
							end
						end
						return nil
					end
					local aO = aF.Players or aN("Players")
					local aP = aF.ReplicatedStorage or aN("ReplicatedStorage")
					local aQ = aF.RunService or aN("RunService")
					local aR = aN("TweenService")
					local aS = aF.UserInputService or aN("UserInputService")
					local aT = aF.TeleportService or aN("TeleportService")
					local aU = aF.HttpService or aN("HttpService")
					local aV = aN("Lighting")
					local aW = aF.VirtualUser or aN("VirtualUser")
					local aX = aF.VirtualInputManager or aN("VirtualInputManager")
					local aY = aN("GuiService")
					local aZ = aN("Stats")
					local a0 = aF.CoreGui or aN("CoreGui")
					local a1 = aN("ScriptContext")
					local a2 = aF.LocalPlayer or (aO and aO.LocalPlayer)
					local a3 = aF.CLEAN_SLUG or "Fishing_Master"
					local a4 = aF.ISLANDS
						or {
							["Starter Island"] = "island_starter",
							["Desert Island"] = "island_desert",
							["Snow Island"] = "island_snow",
							["Fossil Island"] = "island_fossil",
						}
					local a5 = aF.NPCS
						or {
							["Fish Seller"] = "npc_fish_seller",
							["Rod Shop"] = "npc_rod_shop",
							["Skill Master"] = "npc_gacha_book",
						}
					local a6 = aF.RARITIES
						or { "Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic", "Divine", "Huge" }
					local a7 = aF.safeCall
						or function(a8, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, a9, a_ = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:" .. _ts(a3) .. ":M04:" .. _ts(a8) .. "] " .. _ts(a9))
							end
							return ok, a9, a_
						end
					local a8 = aF.clearConnection
						or function(a9)
							local a_ = aK[a9]
							if
								a_
								and (
									_tf(a_) == "RBXScriptConnection"
									or (type(a_) == "table" and type(a_.Disconnect) == "function")
								)
							then
								_pc(function()
									a_:Disconnect()
								end)
							end
							aK[a9] = nil
						end
					local a9 = aF.getFlag
						or function(a_, ba)
							if type(aJ) == "table" and aJ[a_] ~= nil then
								return aJ[a_]
							end
							if aG and aG.Flags and aG.Flags[a_] ~= nil then
								return aG.Flags[a_]
							end
							if
								aG
								and aG.Options
								and type(aG.Options[a_]) == "table"
								and aG.Options[a_].Value ~= nil
							then
								return aG.Options[a_].Value
							end
							if
								aG
								and aG.Toggles
								and type(aG.Toggles[a_]) == "table"
								and aG.Toggles[a_].Value ~= nil
							then
								return aG.Toggles[a_].Value
							end
							return ba
						end
					local function a_(ba)
						if not aG then
							return _F
						end
						local bc = aG.Options
						local bd = aG.Toggles
						return (bc == nil or bc[ba] == nil) and (bd == nil or bd[ba] == nil)
					end
					local function ba(bc, bd, be, bf)
						if aG and type(aG.Notify) == "function" then
							_pc(function()
								aG:Notify({
									Title = _ts(bc or "Fishing Masters"),
									Description = _ts(bd or ""),
									Time = _tn(be) or 3,
									Duration = _tn(be) or 3,
									Type = bf,
								})
							end)
						end
					end
					local function bc()
						if workspace ~= nil then
							return workspace
						end
						return aN("Workspace")
					end
					local function bd()
						local ws = bc()
						return ws and ws.CurrentCamera or nil
					end
					local function be(bf)
						local p = bf or a2
						if not p then
							return nil
						end
						return p.Character
					end
					local function bf(bh)
						local bi = nil
						if _tf(bh) == "Instance" then
							if bh:IsA("Player") then
								bi = bh.Character
							else
								bi = bh
							end
						else
							bi = be(a2)
						end
						if not bi or _tf(bi) ~= "Instance" then
							return nil
						end
						return bi:FindFirstChild("HumanoidRootPart")
							or bi:FindFirstChild("Torso")
							or bi:FindFirstChild("UpperTorso")
							or bi.PrimaryPart
					end
					local function bh(bi)
						local bj = nil
						if _tf(bi) == "Instance" then
							if bi:IsA("Player") then
								bj = bi.Character
							else
								bj = bi
							end
						else
							bj = be(a2)
						end
						if not bj or _tf(bj) ~= "Instance" then
							return nil
						end
						return bj:FindFirstChildOfClass("Humanoid")
					end
					local bi = aF.findRemoteByPaths
						or function(bj)
							if not aP or type(bj) ~= "table" then
								return nil
							end
							for _, bk in _ip(bj) do
								local bl = aP
								for bm in string.gmatch(bk, "[^/]+") do
									if bl then
										bl = bl:FindFirstChild(bm)
									end
								end
								if bl and (bl:IsA("RemoteEvent") or bl:IsA("RemoteFunction")) then
									return bl
								end
							end
							for _, bk in _ip(bj) do
								local bl = bk:match("([^/]+)$")
								if bl then
									local bm = aP:FindFirstChild(bl, _T)
									if bm and (bm:IsA("RemoteEvent") or bm:IsA("RemoteFunction")) then
										return bm
									end
								end
							end
							return nil
						end
					local bj = aF.fireCandidates
						or function(bk, ...)
							local bl = bi(bk)
							if not bl then
								return _F, nil
							end
							if bl:IsA("RemoteEvent") then
								local ok = a7("Remote:" .. bl.Name, bl.FireServer, bl, ...)
								return ok, nil
							elseif bl:IsA("RemoteFunction") then
								local bm = { ... }
								return a7("RemoteFn:" .. bl.Name, function()
									return bl:InvokeServer(table.unpack(bm))
								end)
							end
							return _F, nil
						end
					local function bk(bl, fn)
						for _, bm in _ip(S.StepHooks) do
							if type(bm) == "table" and bm.name == bl then
								bm.fn = fn
								return
							end
						end
						_tin(S.StepHooks, { name = bl, fn = fn })
					end
					local function bl(bm, fn)
						for _, bn in _ip(S.RenderHooks) do
							if type(bn) == "table" and bn.name == bm then
								bn.fn = fn
								return
							end
						end
						_tin(S.RenderHooks, { name = bm, fn = fn })
					end
					local function bm(fn)
						if type(fn) == "function" then
							_tin(S.UnloadHooks, fn)
						end
					end
					aF.VisualsExt = aF.VisualsExt or {}
					local bn = aF.VisualsExt
					do
						local bo = {
							PlayerESPBox = _T,
							PlayerESPTracers = _F,
							PlayerESPName = _T,
							PlayerESPDistance = _T,
							PlayerESPHealth = _T,
							ShowLocalPlayerESP = _F,
							RareFishSpotESP = _F,
							RareFishSpotESPColor = _cr(255, 195, 65),
							ChestESP = _F,
							ChestESPColor = _cr(255, 225, 90),
							BoatESP = _F,
							BoatESPColor = _cr(115, 215, 255),
							NpcESP = _F,
							NpcESPColor = _cr(125, 255, 180),
							EspMaxDistance = 3000,
							EspTextSize = 13,
							EspFont = "GothamBold",
							StreamProofESP = _F,
							WalkSpeedDuringFight = _F,
							Fly = _F,
							FlySpeed = 85,
							InfJumpPower = 52,
							WalkOnWater = _F,
							WaterPlatformYOffset = -0.25,
							FreezeChar = _F,
							SitChar = _F,
							SpinChar = _F,
							SpinSpeed = 24,
							RagdollChar = _F,
							InvisibleChar = _F,
							BigHead = _F,
							CharScale = 1.0,
							SelectedBoatTP = "",
							FullBright = _F,
							NoFog = _F,
							ForceTime = _F,
							ForceHour = 14,
							FOVChanger = _F,
							FOVValue = 75,
							InfZoom = _F,
							Freecam = _F,
							FreecamSpeed = 80,
							GraphicsOptimizer = _F,
							HidePlayers = _F,
							Disable3DRendering = _F,
							IdleKeepAlive = _F,
							IdleInterval = 240,
							AutoRejoinDisconnect = _F,
							WebhookRareFishSpot = _F,
							WebhookChestAlert = _F,
							WebhookServerHop = _F,
							ServerBrowserOrder = "Smallest",
							ServerMinPlayers = 0,
							ServerMaxPlayers = 100,
							ServerLinkInput = "",
							HopTimerEnabled = _F,
							HopTimerMinutes = 30,
						}
						for k, v in _pr(bo) do
							if aJ[k] == nil then
								aJ[k] = v
							end
						end
					end
					local M4 = {
						Conns = {},
						Labels = {},
						HudGui = nil,
						HudHolder = nil,
						PlayerHud = {},
						WorldESP = { RareFishSpots = {}, TreasureChests = {}, Boats = {}, NPCs = {}, Custom = {} },
						WorldEspConns = {},
						Movement = {
							FlyBV = nil,
							FlyBG = nil,
							WaterPart = nil,
							ActiveTween = nil,
							OrigWalkSpeed = nil,
							LastSafeCF = nil,
							SpinAngle = 0,
							BoatMap = {},
						},
						LightingSaved = nil,
						AtmosphereSaved = {},
						EffectsSaved = {},
						TerrainSaved = nil,
						SavedFOV = nil,
						SavedMaxZoom = nil,
						Freecam = { Active = _F, CF = nil, Yaw = 0, Pitch = 0, SavedType = nil },
						HiddenParts = {},
						InvisibleSaved = {},
						AntiKickInstalled = _F,
						AutoRejoinInstalled = _F,
						IdleLastPulseAt = 0,
						WebhookCooldowns = {},
						SeenCatchSig = "",
						SeenRareSpots = {},
						SeenChests = {},
						PublicServers = {},
						ServerLabelMap = {},
						SelectedServerLabel = nil,
						RecentServers = {},
						RecentLabelMap = {},
						SelectedRecentLabel = nil,
						HopTimer = { Generation = 0, Active = _F, Deadline = 0 },
						StepAcc = { WorldEsp = 0, Status = 0, Webhook = 0, Idle = 0 },
					}
					S.State.Mod04 = M4
					bn.ESPObjects = {
						Players = aM,
						RareFishSpots = M4.WorldESP.RareFishSpots,
						TreasureChests = M4.WorldESP.TreasureChests,
						Boats = M4.WorldESP.Boats,
						NPCs = M4.WorldESP.NPCs,
						Custom = M4.WorldESP.Custom,
					}
					do
						local bo = {}
						for bq, id in _pr(a4) do
							bo[id] = bq
						end
						local bq = {}
						for br, id in _pr(a5) do
							bq[id] = br
						end
						local br = {
							Common = _cr(205, 210, 220),
							Uncommon = _cr(115, 225, 130),
							Rare = _cr(80, 175, 255),
							Epic = _cr(185, 105, 255),
							Legendary = _cr(255, 195, 60),
							Mythic = _cr(255, 85, 125),
							Divine = _cr(135, 245, 255),
							Huge = _cr(255, 125, 50),
						}
						local bs = {
							["Starter Island"] = { "starter", "island_starter", "spawn", "dock" },
							["Desert Island"] = { "desert", "island_desert", "sand", "pyramid", "oasis" },
							["Snow Island"] = { "snow", "island_snow", "frost", "ice", "winter", "glacier" },
							["Fossil Island"] = { "fossil", "island_fossil", "bone", "jurassic", "prehistoric" },
						}
						local bt = {
							"rare",
							"mythic",
							"divine",
							"legendary",
							"huge",
							"whirlpool",
							"hotspot",
							"fishspot",
							"fish_spot",
							"fishing_spot",
							"school",
							"abyss",
							"meteor",
							"shiny",
							"mutated",
							"golden",
							"leviathan",
							"bossfish",
							"event",
						}
						local bu = { "chest", "treasure", "sunken", "crate", "coffer", "stash", "loot" }
						local bw = {
							"boat",
							"ship",
							"sailboat",
							"yacht",
							"ferry",
							"raft",
							"skiff",
							"vessel",
							"sloop",
							"galleon",
							"catamaran",
							"jetski",
						}
						local function bx(by)
							if _tf(by) ~= "Instance" or not by.Parent then
								return nil
							end
							if by:IsA("BasePart") then
								return by
							end
							if by:IsA("Model") then
								return by.PrimaryPart
									or by:FindFirstChild("HumanoidRootPart")
									or by:FindFirstChild("VehicleSeat")
									or by:FindFirstChildWhichIsA("VehicleSeat", _T)
									or by:FindFirstChild("Seat")
									or by:FindFirstChildWhichIsA("BasePart", _T)
							end
							return by:FindFirstChildWhichIsA("BasePart", _T)
						end
						local function by(bz)
							if _tf(bz) == "Vector3" then
								return bz
							elseif _tf(bz) == "CFrame" then
								return bz.Position
							elseif _tf(bz) == "Instance" and bz.Parent then
								if bz:IsA("BasePart") then
									return bz.Position
								elseif bz:IsA("Attachment") then
									return bz.WorldPosition
								elseif bz:IsA("Model") then
									local bA = bx(bz)
									if bA then
										return bA.Position
									end
									local ok, cf = _pc(bz.GetPivot, bz)
									if ok and _tf(cf) == "CFrame" then
										return cf.Position
									end
								else
									local bA = bz:FindFirstChildWhichIsA("BasePart", _T)
									if bA then
										return bA.Position
									end
								end
							end
							return nil
						end
						local function bz(bA)
							if _tf(bA) == "CFrame" then
								return bA
							elseif _tf(bA) == "Vector3" then
								return _cf(bA)
							elseif _tf(bA) == "Instance" and bA.Parent then
								if bA:IsA("BasePart") then
									return bA.CFrame
								elseif bA:IsA("Model") then
									local ok, cf = _pc(bA.GetPivot, bA)
									if ok and _tf(cf) == "CFrame" then
										return cf
									end
									local bB = bx(bA)
									if bB then
										return bB.CFrame
									end
								else
									local bB = bA:FindFirstChildWhichIsA("BasePart", _T)
									if bB then
										return bB.CFrame
									end
								end
							end
							return nil
						end
						local function bA()
							if type(aF.getFishingState) == "function" then
								local ok, st = _pc(aF.getFishingState)
								if ok and type(st) == "string" then
									return st
								end
							end
							if a2 then
								local bB = a2:GetAttribute("FishingState") or a2:GetAttribute("State")
								if type(bB) == "string" then
									return bB
								end
							end
							return "Idling"
						end
						local function bB(bC)
							local ws = bc()
							if not ws then
								return 0, _F
							end
							local bD = bC
							if not bD then
								local bE = bf(a2)
								bD = bE and bE.Position or _vn(0, 20, 0)
							end
							local bE = ws.Terrain
							if bE then
								local bF = _RP.new()
								bF.FilterType = Enum.RaycastFilterType.Include
								bF.FilterDescendantsInstances = { bE }
								local bG = _vn(bD.X, _mx(bD.Y + 120, 250), bD.Z)
								local bH = ws:Raycast(bG, _vn(0, -600, 0), bF)
								if bH and bH.Material == Enum.Material.Water then
									return bH.Position.Y, _T
								end
							end
							local bF = ws:FindFirstChild("Water")
								or ws:FindFirstChild("Ocean")
								or ws:FindFirstChild("Sea")
							if bF and bF:IsA("BasePart") then
								return bF.Position.Y + (bF.Size.Y * 0.5), _T
							end
							local bG = ws:GetAttribute("WaterY") or (a2 and a2:GetAttribute("WaterY"))
							if _tn(bG) then
								return _tn(bG), _T
							end
							return 0, _F
						end
						local function bC(bD)
							local _, bE = bB(bD)
							return bE
						end
						local function bD()
							if a2 then
								local bE = a2:GetAttribute("CurrentIslandId")
									or a2:GetAttribute("CurrentIsland")
									or a2:GetAttribute("IslandId")
								if type(bE) == "string" and #bE > 0 then
									return bE
								end
							end
							local ws = bc()
							local bE = bf(a2)
							if ws and bE then
								local bF = ws:FindFirstChild("Islands") or ws:FindFirstChild("Map") or ws
								local bG, bH = "island_starter", math.huge
								for _, bI in _ip(bF:GetChildren()) do
									local bJ = bI.Name:lower()
									for bK, id in _pr(a4) do
										local bL = bs[bK] or {}
										local bM = bJ == id:lower() or bJ == bK:lower()
										if not bM then
											for _, h in _ip(bL) do
												if bJ:find(h, 1, _T) then
													bM = _T
													break
												end
											end
										end
										if bM then
											local p = by(bI)
											if p then
												local d = (p - bE.Position).Magnitude
												if d < bH then
													bH = d
													bG = id
												end
											end
										end
									end
								end
								if bH < math.huge then
									return bG
								end
							end
							return "island_starter"
						end
						local function bE(bF)
							local bG = a4[bF] or bF
							if not bG or bG == "island_starter" then
								return _T
							end
							if a2 then
								local bH = a2:GetAttribute("UnlockedIslands")
								if type(bH) == "string" then
									if bH:lower():find(_ts(bG):lower(), 1, _T) then
										return _T
									end
								end
								local bI = a2:FindFirstChild("Data") or a2:FindFirstChild("PlayerData")
								local bJ = bI and (bI:FindFirstChild("UnlockedIslands") or bI:FindFirstChild("Islands"))
								if bJ then
									if bJ:FindFirstChild(bG) then
										return _T
									end
									for _, ch in _ip(bJ:GetChildren()) do
										if ch:IsA("ValueBase") and _ts(ch.Value) == bG then
											return _T
										end
									end
								end
							end
							return _T
						end
						local function bF(bG)
							if not aO or _tf(bG) ~= "Instance" then
								return _F
							end
							for _, bH in _ip(aO:GetPlayers()) do
								if bH.Character and (bG == bH.Character or bG:IsDescendantOf(bH.Character)) then
									return _T
								end
							end
							return _F
						end
						local function bG(bH, bI)
							local bJ = _ts(bH or ""):lower()
							for _, kw in _ip(bI) do
								if bJ:find(kw, 1, _T) then
									return _T
								end
							end
							return _F
						end
						local function bH(bI)
							if type(bI) ~= "string" then
								return aJ.RareFishSpotESPColor or _cr(255, 195, 65)
							end
							for k, bJ in _pr(br) do
								if bI:lower():find(k:lower(), 1, _T) then
									return bJ
								end
							end
							return aJ.RareFishSpotESPColor or _cr(255, 195, 65)
						end
						local function bI()
							local bJ = {}
							local ws = bc()
							if not ws then
								return bJ
							end
							local bK = {}
							local bL = {
								"FishSpots",
								"FishingSpots",
								"RareSpots",
								"Spots",
								"Whirlpools",
								"FishSchools",
								"Events",
								"ActiveEvents",
							}
							local bM = {}
							for _, bN in _ip(bL) do
								local f = ws:FindFirstChild(bN)
								if f then
									_tin(bM, f)
								end
							end
							if #bM == 0 then
								bM = { ws }
							else
								_tin(bM, ws)
							end
							for bN, bO in _ip(bM) do
								local bP = (bN < #bM or #bM == 1) and bO:GetDescendants() or bO:GetChildren()
								for _, bQ in _ip(bP) do
									if not bK[bQ] and (bQ:IsA("Model") or bQ:IsA("BasePart")) and not bF(bQ) then
										local bR = bQ:GetAttribute("Rarity") or bQ:GetAttribute("SpotRarity")
										local bS = bQ:GetAttribute("FishSpot")
											or bQ:GetAttribute("RareSpot")
											or bQ:GetAttribute("SpotType")
										local bT = (bR ~= nil or bS ~= nil or bG(bQ.Name, bt))
										if bT then
											local bU = bQ.Name:lower()
											if not (bU == "terrain" or bU == "baseplate" or bU == "water") then
												local bV = bx(bQ)
												if bV then
													bK[bQ] = _T
													local bW = type(bR) == "string" and bR
														or (type(bS) == "string" and bS or "Rare Spot")
													_tin(
														bJ,
														{ instance = bQ, part = bV, name = bQ.Name, rarity = bW, color = bH(
															bW
														) }
													)
												end
											end
										end
									end
								end
							end
							return bJ
						end
						local function bJ()
							local bK = {}
							local ws = bc()
							if not ws then
								return bK
							end
							local bL = {}
							local bM = {}
							for _, bN in _ip({
								"Chests",
								"TreasureChests",
								"Treasures",
								"SunkenChests",
								"Crates",
								"Loot",
								"Interactables",
							}) do
								local f = ws:FindFirstChild(bN)
								if f then
									_tin(bM, f)
								end
							end
							_tin(bM, ws)
							for _, bN in _ip(bM) do
								for _, bO in _ip(bN:GetDescendants()) do
									local bP = nil
									if bO:IsA("ProximityPrompt") and bO.Parent and not bF(bO.Parent) then
										if bG(bO.Parent.Name, bu) or bG(bO.ObjectText, bu) then
											bP = bO.Parent
										end
									elseif (bO:IsA("Model") or bO:IsA("BasePart")) and not bF(bO) then
										if
											bG(bO.Name, bu)
											or bO:GetAttribute("ChestId") ~= nil
											or bO:GetAttribute("Treasure") ~= nil
										then
											bP = bO
										end
									end
									if bP and not bL[bP] then
										local bQ = bx(bP)
										if bQ then
											bL[bP] = _T
											local bR = bP:GetAttribute("Opened") == _T
												or bP:GetAttribute("Claimed") == _T
											if not bR then
												local bS = bP:GetAttribute("Rarity")
													or bP:GetAttribute("Tier")
													or bP:GetAttribute("CrateId")
												_tin(
													bK,
													{
														instance = bP,
														part = bQ,
														name = bP.Name,
														tier = bS and _ts(bS) or nil,
														color = bH(bS) or aJ.ChestESPColor,
													}
												)
											end
										end
									end
								end
							end
							return bK
						end
						local function bK()
							local bL = {}
							local ws = bc()
							if not ws then
								return bL
							end
							local bM = {}
							for _, bN in _ip({ "Boats", "Ships", "Vessels", "Vehicles" }) do
								local bO = ws:FindFirstChild(bN)
								if bO then
									for _, bP in _ip(bO:GetChildren()) do
										if (bP:IsA("Model") or bP:IsA("BasePart")) and not bM[bP] then
											local bQ = bx(bP)
											if bQ then
												bM[bP] = _T
												_tin(
													bL,
													{
														instance = bP,
														part = bQ,
														name = bP.Name,
														owner = bP:GetAttribute("Owner")
															or bP:GetAttribute("OwnerName"),
													}
												)
											end
										end
									end
								end
							end
							for _, bN in _ip(ws:GetDescendants()) do
								if bN:IsA("VehicleSeat") and not bF(bN) then
									local bO = bN:FindFirstAncestorOfClass("Model") or bN
									if bO and not bM[bO] and (bO ~= ws) then
										local bP = bx(bO) or bN
										bM[bO] = _T
										_tin(
											bL,
											{
												instance = bO,
												part = bP,
												seat = bN,
												name = bO.Name,
												owner = bO:GetAttribute("Owner") or bO:GetAttribute("OwnerName"),
											}
										)
									end
								elseif bN:IsA("Model") and not bM[bN] and not bF(bN) and bG(bN.Name, bw) then
									local bO = bx(bN)
									if bO then
										bM[bN] = _T
										_tin(
											bL,
											{
												instance = bN,
												part = bO,
												seat = bN:FindFirstChildWhichIsA("VehicleSeat", _T)
													or bN:FindFirstChildWhichIsA("Seat", _T),
												name = bN.Name,
												owner = bN:GetAttribute("Owner") or bN:GetAttribute("OwnerName"),
											}
										)
									end
								end
							end
							return bL
						end
						local function bL()
							local bM = {}
							local ws = bc()
							if not ws then
								return bM
							end
							local bN = {}
							local bO = ws:FindFirstChild("NPCs") or ws:FindFirstChild("Npcs")
							local bP = bO or ws
							for _, bQ in _ip(bP:GetDescendants()) do
								if bQ:IsA("Model") and not bN[bQ] and not bF(bQ) then
									local bR = bQ:GetAttribute("NPCID")
										or bQ:GetAttribute("npcId")
										or bQ:GetAttribute("NpcId")
									local bS = bQ:GetAttribute("NpcName") or bQ:GetAttribute("DisplayName")
									local bT = bQ:FindFirstChildWhichIsA("ProximityPrompt", _T) ~= nil
									local bU = bQ:FindFirstChildOfClass("Humanoid") ~= nil
									local bV = (bR ~= nil) or (bq[bQ.Name] ~= nil) or (bO ~= nil and (bU or bT))
									if bV then
										local bW = bx(bQ)
										if bW then
											bN[bQ] = _T
											local bX = (type(bS) == "string" and #bS > 0 and bS)
												or bq[_ts(bR or "")]
												or bq[bQ.Name]
												or bQ.Name
											_tin(bM, { instance = bQ, part = bW, id = _ts(bR or bQ.Name), name = bX })
										end
									end
								end
							end
							return bM
						end
						local function bM(bN)
							local ws = bc()
							if not ws then
								return nil
							end
							local bO = a4[bN] or bN
							local bP = bo[bO] or _ts(bN)
							local bQ = bs[bP] or { _ts(bP):lower(), _ts(bO):lower() }
							local bR = {
								ws:FindFirstChild("Islands"),
								ws:FindFirstChild("Spawns"),
								ws:FindFirstChild("Locations"),
								ws:FindFirstChild("Map"),
								ws,
							}
							for _, bS in _ip(bR) do
								if bS then
									for _, bT in _ip(bS:GetChildren()) do
										local bU = bT.Name:lower()
										local bV =
											_ts(bT:GetAttribute("IslandId") or bT:GetAttribute("islandId") or ""):lower()
										local bW = (bV == _ts(bO):lower())
											or (bU == _ts(bO):lower())
											or (bU == bP:lower())
										if not bW then
											for _, h in _ip(bQ) do
												if bU:find(h, 1, _T) then
													bW = _T
													break
												end
											end
										end
										if bW then
											local bX = bT:FindFirstChild("Spawn")
												or bT:FindFirstChild("SpawnLocation")
												or bT:FindFirstChild("Dock")
												or bT:FindFirstChild("FerrySpawn")
												or bT:FindFirstChild("TeleportPoint")
											local cf = bz(bX or bT)
											if cf then
												return cf + _vn(0, 5, 0)
											end
										end
									end
								end
							end
							return nil
						end
						bn.ISLAND_DISPLAY_BY_ID = bo
						bn.NPC_DISPLAY_BY_ID = bq
						bn.RARITY_COLORS = br
						bn.getRarityColor = bH
						bn.resolveWorldPart = bx
						bn.resolveWorldPosition = by
						bn.resolveWorldCFrame = bz
						bn.getFishingStateSafe = bA
						bn.getWaterYAt = bB
						bn.isPointOverWater = bC
						bn.getCurrentIslandId = bD
						bn.isIslandUnlocked = bE
						bn.collectRareFishSpots = bI
						bn.collectTreasureChests = bJ
						bn.collectBoatModels = bK
						bn.collectNPCModels = bL
						bn.resolveIslandTarget = bM
					end
					do
						local function bo()
							return type(Drawing) == "table" and type(Drawing.new) == "function"
						end
						local function bq(br, bs)
							if not bo() then
								return nil
							end
							local ok, bt = _pc(Drawing.new, br)
							if not ok or not bt then
								return nil
							end
							if type(bs) == "table" then
								for k, v in _pr(bs) do
									_pc(function()
										bt[k] = v
									end)
								end
							end
							return bt
						end
						local function br(bs)
							if not bs then
								return
							end
							if type(bs.Remove) == "function" then
								_pc(bs.Remove, bs)
							elseif type(bs.Destroy) == "function" then
								_pc(bs.Destroy, bs)
							end
						end
						local function bs()
							if type(gethui) == "function" then
								local ok, ui = _pc(gethui)
								if ok and ui then
									return ui
								end
							end
							if a0 then
								local bt = _pc(function()
									local bu = _iw("Folder")
									bu.Parent = a0
									bu:Destroy()
								end)
								if bt then
									return a0
								end
							end
							if a2 then
								return a2:FindFirstChildOfClass("PlayerGui")
							end
							return nil
						end
						local function bt(bu)
							local bw = {
								GothamBold = Enum.Font.GothamBold,
								Gotham = Enum.Font.Gotham,
								Arial = Enum.Font.Arial,
								Code = Enum.Font.Code,
								RobotoMono = Enum.Font.RobotoMono,
								SourceSansBold = Enum.Font.SourceSansBold,
								Ubuntu = Enum.Font.Ubuntu,
							}
							return bw[_ts(bu)] or Enum.Font.GothamBold
						end
						local function bu(bw)
							if not bw then
								return nil
							end
							for _, bx in _ip(bw:GetChildren()) do
								if bx:IsA("Tool") then
									return bx.Name
								end
							end
							return nil
						end
						local function bw()
							if M4.HudGui and M4.HudGui.Parent then
								return M4.HudHolder
							end
							if a9("StreamProofESP", _F) then
								return nil
							end
							local bx = bs()
							if not bx then
								return nil
							end
							local by = _iw("ScreenGui")
							by.Name = "ZeroFishingMaster_ESP_HUD"
							by.IgnoreGuiInset = _T
							by.ResetOnSpawn = _F
							by.DisplayOrder = 9990
							by.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
							by.Parent = bx
							local bz = _iw("Frame")
							bz.Name = "Holder"
							bz.BackgroundTransparency = 1
							bz.Size = _us(1, 1)
							bz.Parent = by
							M4.HudGui = by
							M4.HudHolder = bz
							return bz
						end
						local function bx(by)
							if type(by) ~= "table" then
								return
							end
							if by.Highlight then
								_pc(function()
									by.Highlight:Destroy()
								end)
								by.Highlight = nil
							end
							if by.Billboard then
								_pc(function()
									by.Billboard:Destroy()
								end)
								by.Billboard = nil
							end
							if by.DrawLabel then
								br(by.DrawLabel)
								by.DrawLabel = nil
							end
							if by.DrawSquare then
								br(by.DrawSquare)
								by.DrawSquare = nil
							end
						end
						local function by(bz, bA, bB, bC, bD)
							local bE = a9("StreamProofESP", _F)
							local bF = {
								Target = bz,
								Part = bA,
								Tag = bD or "World",
								Color = bC or _cr(0, 210, 255),
								Text = bB or (bz and bz.Name or ""),
							}
							if not bE then
								local bG = bs()
								if bG then
									local hl = _iw("Highlight")
									hl.Name = "KH_HL_" .. _ts(bF.Tag)
									hl.Adornee = bz
									hl.FillColor = bF.Color
									hl.OutlineColor = bF.Color
									hl.FillTransparency = 0.72
									hl.OutlineTransparency = 0.1
									hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
									hl.Parent = bG
									bF.Highlight = hl
									local bb = _iw("BillboardGui")
									bb.Name = "KH_BB_" .. _ts(bF.Tag)
									bb.Adornee = bA
									bb.Size = _uo(190, 38)
									bb.StudsOffset = _vn(0, 2.8, 0)
									bb.AlwaysOnTop = _T
									bb.MaxDistance = _tn(a9("EspMaxDistance", 3000)) or 3000
									bb.Parent = bG
									local bH = _iw("TextLabel")
									bH.Name = "Label"
									bH.Size = _us(1, 1)
									bH.BackgroundTransparency = 1
									bH.TextColor3 = bF.Color
									bH.TextStrokeTransparency = 0.2
									bH.Font = bt(a9("EspFont", "GothamBold"))
									bH.TextSize = _tn(a9("EspTextSize", 13)) or 13
									bH.Text = bF.Text
									bH.Parent = bb
									local bI = _iw("UIStroke")
									bI.Thickness = 1
									bI.Transparency = 0.25
									bI.Color = _cn(0, 0, 0)
									bI.Parent = bH
									bF.Billboard = bb
									bF.Label = bH
								end
							end
							if bo() then
								bF.DrawLabel = bq(
									"Text",
									{
										Visible = _F,
										Center = _T,
										Outline = _T,
										Size = _tn(a9("EspTextSize", 13)) or 13,
										Color = bF.Color,
										Text = bF.Text,
									}
								)
							end
							return bF
						end
						local function bz(bA, bB, bC, bD, bE, bF, bG)
							local bH = bA[bB]
							local bI = a9("StreamProofESP", _F)
							if
								bH
								and (
									bH.Target ~= bC
									or bH.Part ~= bD
									or (bI and bH.Billboard ~= nil)
									or (not bI and bH.Billboard == nil)
								)
							then
								bx(bH)
								bH = nil
								bA[bB] = nil
							end
							if not bH then
								bH = by(bC, bD, bE, bF, bG)
								bA[bB] = bH
							else
								bH.Color = bF or bH.Color
								bH.Text = bE or bH.Text
								if bH.Highlight and bH.Highlight.Parent then
									bH.Highlight.FillColor = bH.Color
									bH.Highlight.OutlineColor = bH.Color
								end
								if bH.Label and bH.Label.Parent then
									bH.Label.TextColor3 = bH.Color
									bH.Label.Text = bH.Text
									bH.Label.Font = bt(a9("EspFont", "GothamBold"))
									bH.Label.TextSize = _tn(a9("EspTextSize", 13)) or 13
								end
								if bH.Billboard and bH.Billboard.Parent then
									bH.Billboard.MaxDistance = _tn(a9("EspMaxDistance", 3000)) or 3000
								end
								if bH.DrawLabel then
									_pc(function()
										bH.DrawLabel.Color = bH.Color
										bH.DrawLabel.Text = bH.Text
										bH.DrawLabel.Size = _tn(a9("EspTextSize", 13)) or 13
									end)
								end
							end
							return bH
						end
						local function bA(bB)
							local bC = M4.WorldESP[bB]
							if type(bC) ~= "table" then
								return
							end
							for k, bD in _pr(bC) do
								bx(bD)
								bC[k] = nil
							end
						end
						local function bB(bC)
							if not bC then
								return
							end
							if bC.BoxFrame then
								bC.BoxFrame.Visible = _F
							end
							if bC.DrawBox then
								_pc(function()
									bC.DrawBox.Visible = _F
								end)
							end
							if bC.DrawTracer then
								_pc(function()
									bC.DrawTracer.Visible = _F
								end)
							end
							if bC.DrawHealthBg then
								_pc(function()
									bC.DrawHealthBg.Visible = _F
								end)
							end
							if bC.DrawHealthFill then
								_pc(function()
									bC.DrawHealthFill.Visible = _F
								end)
							end
							if bC.DrawName then
								_pc(function()
									bC.DrawName.Visible = _F
								end)
							end
						end
						local function bC(bD)
							local bE = M4.PlayerHud[bD]
							if not bE then
								return
							end
							if bE.BoxFrame then
								_pc(function()
									bE.BoxFrame:Destroy()
								end)
							end
							br(bE.DrawBox)
							br(bE.DrawTracer)
							br(bE.DrawHealthBg)
							br(bE.DrawHealthFill)
							br(bE.DrawName)
							M4.PlayerHud[bD] = nil
						end
						local function bD(bE)
							if M4.PlayerHud[bE] then
								return M4.PlayerHud[bE]
							end
							local bF = bw()
							local bG = aJ.ESPColor or _cr(0, 210, 255)
							local bH = { Player = bE }
							if bF then
								local bI = _iw("Frame")
								bI.Name = "PlrBox_" .. bE.Name
								bI.BackgroundTransparency = 1
								bI.BorderSizePixel = 0
								bI.Visible = _F
								bI.Parent = bF
								local bJ = _iw("UIStroke")
								bJ.Thickness = 2
								bJ.Color = _cn(0, 0, 0)
								bJ.Transparency = 0.25
								bJ.Parent = bI
								local bK = _iw("Frame")
								bK.Size = _us(1, 1)
								bK.BackgroundColor3 = bG
								bK.BackgroundTransparency = 0.9
								bK.BorderSizePixel = 0
								bK.Parent = bI
								local bL = _iw("UIStroke")
								bL.Thickness = 1
								bL.Color = bG
								bL.Parent = bK
								local bM = _iw("TextLabel")
								bM.Size = _un(1, 30, 0, 14)
								bM.Position = _un(0, -15, 0, -16)
								bM.BackgroundTransparency = 1
								bM.Font = bt(a9("EspFont", "GothamBold"))
								bM.TextSize = 12
								bM.TextColor3 = bG
								bM.TextStrokeTransparency = 0.25
								bM.Text = bE.DisplayName or bE.Name
								bM.Parent = bI
								local bN = _iw("TextLabel")
								bN.Size = _un(1, 40, 0, 14)
								bN.Position = _un(0, -20, 1, 2)
								bN.BackgroundTransparency = 1
								bN.Font = bt(a9("EspFont", "GothamBold"))
								bN.TextSize = 11
								bN.TextColor3 = _cr(220, 232, 245)
								bN.TextStrokeTransparency = 0.3
								bN.Text = ""
								bN.Parent = bI
								local bO = _iw("Frame")
								bO.AnchorPoint = _v2(1, 0)
								bO.Position = _un(0, -4, 0, 0)
								bO.Size = _un(0, 3, 1, 0)
								bO.BackgroundColor3 = _cr(16, 16, 20)
								bO.BorderSizePixel = 0
								bO.Parent = bI
								local bP = _iw("Frame")
								bP.AnchorPoint = _v2(0, 1)
								bP.Position = _us(0, 1)
								bP.Size = _us(1, 1)
								bP.BackgroundColor3 = _cr(85, 240, 120)
								bP.BorderSizePixel = 0
								bP.Parent = bO
								bH.BoxFrame = bI
								bH.InnerFrame = bK
								bH.InnerStroke = bL
								bH.NameLabel = bM
								bH.InfoLabel = bN
								bH.HealthBg = bO
								bH.HealthFill = bP
							end
							if bo() then
								bH.DrawBox = bq("Square", { Visible = _F, Thickness = 1.4, Filled = _F, Color = bG })
								bH.DrawTracer =
									bq("Line", { Visible = _F, Thickness = 1.3, Transparency = 0.85, Color = bG })
								bH.DrawHealthBg = bq("Square", { Visible = _F, Filled = _T, Color = _cr(16, 16, 20) })
								bH.DrawHealthFill =
									bq("Square", { Visible = _F, Filled = _T, Color = _cr(85, 240, 120) })
								bH.DrawName = bq(
									"Text",
									{
										Visible = _F,
										Center = _T,
										Outline = _T,
										Size = _tn(a9("EspTextSize", 13)) or 13,
										Color = bG,
										Text = bE.DisplayName or bE.Name,
									}
								)
							end
							M4.PlayerHud[bE] = bH
							return bH
						end
						local function bE(bF, bG, bH, bI, bJ)
							if not a9("PlayerESP", _F) or a9("StreamProofESP", _F) then
								return
							end
							local bK = aM[bF]
							if not bK or bK.Character ~= bG then
								if bK then
									if bK.Highlight and bK.Highlight.Parent then
										_pc(function()
											bK.Highlight:Destroy()
										end)
									end
									if bK.Billboard and bK.Billboard.Parent then
										_pc(function()
											bK.Billboard:Destroy()
										end)
									end
								end
								local bL = bs() or a0
								if not bL then
									return
								end
								local hl = _iw("Highlight")
								hl.Adornee = bG
								hl.FillColor = bJ
								hl.OutlineColor = bJ
								hl.FillTransparency = 0.75
								hl.Parent = bL
								local bb = _iw("BillboardGui")
								bb.Adornee = bG:FindFirstChild("Head") or bH
								bb.Size = _uo(180, 34)
								bb.StudsOffset = _vn(0, 2.6, 0)
								bb.AlwaysOnTop = _T
								bb.MaxDistance = _tn(a9("EspMaxDistance", 3000)) or 3000
								bb.Parent = bL
								local bM = _iw("TextLabel")
								bM.Size = _us(1, 1)
								bM.BackgroundTransparency = 1
								bM.TextColor3 = bJ
								bM.TextStrokeTransparency = 0.3
								bM.Font = bt(a9("EspFont", "GothamBold"))
								bM.TextSize = _tn(a9("EspTextSize", 13)) or 13
								bM.Parent = bb
								bK = { Character = bG, Highlight = hl, Billboard = bb, Label = bM }
								aM[bF] = bK
							end
							if bK.Highlight and bK.Highlight.Parent then
								bK.Highlight.FillColor = bJ
								bK.Highlight.OutlineColor = bJ
							end
							if bK.Label and bK.Label.Parent then
								bK.Label.TextColor3 = bJ
								bK.Label.Font = bt(a9("EspFont", "GothamBold"))
								bK.Label.TextSize = _tn(a9("EspTextSize", 13)) or 13
								local bL = bu(bG)
								local bM = bL and (" [" .. bL .. "]") or ""
								bK.Label.Text = _sf("%s (%dm)%s", bF.DisplayName or bF.Name, _mf(bI), bM)
							end
						end
						local function bF()
							local bG = a9("PlayerESP", _F)
							if not bG then
								for bH in _pr(M4.PlayerHud) do
									bC(bH)
								end
								return
							end
							local bH = bd()
							if not bH or not aO then
								return
							end
							local bI = bf(a2)
							local vp = bH.ViewportSize
							local bJ = _v2(vp.X * 0.5, vp.Y)
							local bK = _tn(a9("EspMaxDistance", 3000)) or 3000
							local bL = aJ.ESPColor or _cr(0, 210, 255)
							local bM = a9("ShowLocalPlayerESP", _F)
							local bN = a9("StreamProofESP", _F)
							local bO = a9("PlayerESPBox", _T)
							local bP = a9("PlayerESPTracers", _F)
							local bQ = a9("PlayerESPName", _T)
							local bR = a9("PlayerESPDistance", _T)
							local bS = a9("PlayerESPHealth", _T)
							if bN and M4.HudGui then
								_pc(function()
									M4.HudGui:Destroy()
								end)
								M4.HudGui = nil
								M4.HudHolder = nil
								for bT in _pr(M4.PlayerHud) do
									bC(bT)
								end
							end
							local bT = {}
							for _, bU in _ip(aO:GetPlayers()) do
								if bU ~= a2 or bM then
									bT[bU] = _T
									local bV = bD(bU)
									local bW = bU.Character
									local bX = bW and (bW:FindFirstChild("HumanoidRootPart") or bW.PrimaryPart)
									local bY = bW and bW:FindFirstChildOfClass("Humanoid")
									if not bW or not bX or not bY or bY.Health <= 0 then
										bB(bV)
									else
										local bZ = bI and (bX.Position - bI.Position).Magnitude
											or (bX.Position - bH.CFrame.Position).Magnitude
										if bZ > bK then
											bB(bV)
										else
											if bU == a2 and bM then
												bE(bU, bW, bX, bZ, bL)
											elseif not bN and aM[bU] and aM[bU].Label then
												local b0 = bu(bW)
												if b0 then
													aM[bU].Label.Text =
														_sf("%s (%dm) [%s]", bU.DisplayName or bU.Name, _mf(bZ), b0)
												end
											end
											local b0, b1 = bH:WorldToViewportPoint(bX.Position + _vn(0, 3.0, 0))
											local b2, b3 = bH:WorldToViewportPoint(bX.Position - _vn(0, 3.3, 0))
											if (not b1 and not b3) or b0.Z <= 0 or b2.Z <= 0 then
												bB(bV)
											else
												local b4 = _mc(_ma(b2.Y - b0.Y), 16, 420)
												local b5 = _mc(b4 * 0.62, 12, 280)
												local b6 = b0.X - b5 * 0.5
												local b7 = _mn(b0.Y, b2.Y)
												local b8 = bY.MaxHealth > 0 and _mc(bY.Health / bY.MaxHealth, 0, 1) or 1
												local b9 = _cr(_mf(255 * (1 - b8)), _mf(235 * b8 + 20), 75)
												local b_ = {}
												if bR then
													_tin(b_, _sf("%dm", _mf(bZ)))
												end
												if bS then
													_tin(b_, _sf("%d/%d", _mf(bY.Health), _mf(bY.MaxHealth)))
												end
												local ca = bu(bW)
												if ca then
													_tin(b_, ca)
												end
												local cb = _tcc(b_, " | ")
												local cc = (bV.BoxFrame ~= nil and not bN)
												if bV.BoxFrame then
													bV.BoxFrame.Visible = cc and bO
													if bV.BoxFrame.Visible then
														bV.BoxFrame.Position = _uo(b6, b7)
														bV.BoxFrame.Size = _uo(b5, b4)
														if bV.InnerStroke then
															bV.InnerStroke.Color = bL
														end
														if bV.InnerFrame then
															bV.InnerFrame.BackgroundColor3 = bL
														end
														if bV.NameLabel then
															bV.NameLabel.Visible = bQ
															bV.NameLabel.Text = bU.DisplayName or bU.Name
															bV.NameLabel.TextColor3 = bL
															bV.NameLabel.Font = bt(a9("EspFont", "GothamBold"))
														end
														if bV.InfoLabel then
															bV.InfoLabel.Visible = #cb > 0
															bV.InfoLabel.Text = cb
															bV.InfoLabel.Font = bt(a9("EspFont", "GothamBold"))
														end
														if bV.HealthBg and bV.HealthFill then
															bV.HealthBg.Visible = bS
															bV.HealthFill.Size = _us(1, b8)
															bV.HealthFill.BackgroundColor3 = b9
														end
													end
												end
												if bV.DrawBox then
													_pc(function()
														bV.DrawBox.Visible = bO and (bN or not cc)
														if bV.DrawBox.Visible then
															bV.DrawBox.Position = _v2(b6, b7)
															bV.DrawBox.Size = _v2(b5, b4)
															bV.DrawBox.Color = bL
														end
													end)
												end
												if bV.DrawHealthBg and bV.DrawHealthFill then
													_pc(function()
														local ce = bS and bO and (bN or not cc)
														bV.DrawHealthBg.Visible = ce
														bV.DrawHealthFill.Visible = ce
														if ce then
															bV.DrawHealthBg.Position = _v2(b6 - 5, b7)
															bV.DrawHealthBg.Size = _v2(3, b4)
															local cg = _mx(1, b4 * b8)
															bV.DrawHealthFill.Position = _v2(b6 - 5, b7 + (b4 - cg))
															bV.DrawHealthFill.Size = _v2(3, cg)
															bV.DrawHealthFill.Color = b9
														end
													end)
												end
												if bV.DrawName then
													_pc(function()
														bV.DrawName.Visible = (bQ or #cb > 0)
															and (bN or not cc or not bO)
														if bV.DrawName.Visible then
															local ce = bQ and (bU.DisplayName or bU.Name) or ""
															local cg = (#ce > 0 and #cb > 0) and (ce .. " [" .. cb .. "]")
																or (ce .. cb)
															bV.DrawName.Text = cg
															bV.DrawName.Position = _v2(b0.X, b7 - 16)
															bV.DrawName.Color = bL
															bV.DrawName.Size = _tn(a9("EspTextSize", 13)) or 13
														end
													end)
												end
												if bV.DrawTracer then
													_pc(function()
														bV.DrawTracer.Visible = bP
														if bP then
															bV.DrawTracer.From = bJ
															bV.DrawTracer.To = _v2(b0.X, b7 + b4)
															bV.DrawTracer.Color = bL
														end
													end)
												end
											end
										end
									end
								end
							end
							for bU in _pr(M4.PlayerHud) do
								if not bU.Parent or not bT[bU] then
									bC(bU)
								end
							end
						end
						local function bG()
							if not bo() then
								return
							end
							local bH = bd()
							local bI = a9("StreamProofESP", _F)
							for _, bJ in _ip({ "RareFishSpots", "TreasureChests", "Boats", "NPCs", "Custom" }) do
								local bK = M4.WorldESP[bJ]
								for _, bL in _pr(bK) do
									if bL.DrawLabel then
										local bM = _F
										if bI and bH and bL.Part and bL.Part.Parent then
											local bN, bO = bH:WorldToViewportPoint(bL.Part.Position + _vn(0, 2.5, 0))
											if bO and bN.Z > 0 then
												bM = _T
												_pc(function()
													bL.DrawLabel.Position = _v2(bN.X, bN.Y)
													bL.DrawLabel.Text = bL.Text
													bL.DrawLabel.Color = bL.Color
													bL.DrawLabel.Visible = _T
												end)
											end
										end
										if not bM then
											_pc(function()
												bL.DrawLabel.Visible = _F
											end)
										end
									end
								end
							end
						end
						local function bH()
							local bI = bf(a2)
							local bJ = _tn(a9("EspMaxDistance", 3000)) or 3000
							if a9("RareFishSpotESP", _F) then
								local bK = {}
								for _, bL in _ip(bn.collectRareFishSpots()) do
									local bM = bI and _mf((bL.part.Position - bI.Position).Magnitude) or 0
									if bM <= bJ then
										local bN = bL.instance
										bK[bN] = _T
										local bO = _sf("[%s] %s (%dm)", _ts(bL.rarity), bL.name, bM)
										local bP = bL.color or aJ.RareFishSpotESPColor
										bz(M4.WorldESP.RareFishSpots, bN, bL.instance, bL.part, bO, bP, "RareFish")
									end
								end
								for k, bL in _pr(M4.WorldESP.RareFishSpots) do
									if not bK[k] or not k.Parent then
										bx(bL)
										M4.WorldESP.RareFishSpots[k] = nil
									end
								end
							else
								bA("RareFishSpots")
							end
							if a9("ChestESP", _F) then
								local bK = {}
								for _, bL in _ip(bn.collectTreasureChests()) do
									local bM = bI and _mf((bL.part.Position - bI.Position).Magnitude) or 0
									if bM <= bJ then
										local bN = bL.instance
										bK[bN] = _T
										local bO = bL.tier and ("[" .. bL.tier .. "] ") or "[CHEST] "
										local bP = _sf("%s%s (%dm)", bO, bL.name, bM)
										local bQ = aJ.ChestESPColor or bL.color
										bz(M4.WorldESP.TreasureChests, bN, bL.instance, bL.part, bP, bQ, "Chest")
									end
								end
								for k, bL in _pr(M4.WorldESP.TreasureChests) do
									if not bK[k] or not k.Parent then
										bx(bL)
										M4.WorldESP.TreasureChests[k] = nil
									end
								end
							else
								bA("TreasureChests")
							end
							if a9("BoatESP", _F) then
								local bK = {}
								for _, bL in _ip(bn.collectBoatModels()) do
									local bM = bI and _mf((bL.part.Position - bI.Position).Magnitude) or 0
									if bM <= bJ then
										local bN = bL.instance
										bK[bN] = _T
										local bO = bL.owner and (" (" .. _ts(bL.owner) .. ")") or ""
										local bP = _sf("[BOAT] %s%s (%dm)", bL.name, bO, bM)
										local bQ = aJ.BoatESPColor or _cr(115, 215, 255)
										bz(M4.WorldESP.Boats, bN, bL.instance, bL.part, bP, bQ, "Boat")
									end
								end
								for k, bL in _pr(M4.WorldESP.Boats) do
									if not bK[k] or not k.Parent then
										bx(bL)
										M4.WorldESP.Boats[k] = nil
									end
								end
							else
								bA("Boats")
							end
							if a9("NpcESP", _F) then
								local bK = {}
								for _, bL in _ip(bn.collectNPCModels()) do
									local bM = bI and _mf((bL.part.Position - bI.Position).Magnitude) or 0
									if bM <= bJ then
										local bN = bL.instance
										bK[bN] = _T
										local bO = _sf("[NPC] %s (%dm)", bL.name, bM)
										local bP = aJ.NpcESPColor or _cr(125, 255, 180)
										bz(M4.WorldESP.NPCs, bN, bL.instance, bL.part, bO, bP, "NPC")
									end
								end
								for k, bL in _pr(M4.WorldESP.NPCs) do
									if not bK[k] or not k.Parent then
										bx(bL)
										M4.WorldESP.NPCs[k] = nil
									end
								end
							else
								bA("NpcESP")
								bA("NPCs")
							end
							for k, bK in _pr(M4.WorldESP.Custom) do
								if not k or _tf(k) ~= "Instance" or not k.Parent then
									bx(bK)
									M4.WorldESP.Custom[k] = nil
								else
									local bL = bK.Part and bK.Part.Parent and bK.Part.Position
										or bn.resolveWorldPosition(k)
									local bM = (bI and bL) and _mf((bL - bI.Position).Magnitude) or nil
									local bN = bK.CustomTextFn and bK.CustomTextFn(k) or bK.BaseText or k.Name
									local bO = bM and _sf("%s  %dm", _ts(bN), bM) or _ts(bN)
									bK.Text = bO
									if bK.Label and bK.Label.Parent then
										bK.Label.Text = bO
									end
								end
							end
						end
						local function bI(bJ, bK)
							if _tf(bJ) ~= "Instance" or not bJ.Parent then
								return nil
							end
							bK = type(bK) == "table" and bK or {}
							local bL = bn.resolveWorldPart(bJ)
							if not bL then
								return nil
							end
							local bM = _tf(bK.color) == "Color3" and bK.color or _cr(255, 120, 80)
							local bN = type(bK.text) == "string" and bK.text or bJ.Name
							local bO = bz(M4.WorldESP.Custom, bJ, bJ, bL, bN, bM, "Custom")
							bO.BaseText = bN
							if type(bK.text) == "function" then
								bO.CustomTextFn = bK.text
							end
							return bO
						end
						local function bJ(bK)
							local bL = M4.WorldESP.Custom[bK]
							if bL then
								bx(bL)
								M4.WorldESP.Custom[bK] = nil
							end
						end
						local function bK()
							for bL in _pr(M4.PlayerHud) do
								bC(bL)
							end
							if M4.HudGui then
								_pc(function()
									M4.HudGui:Destroy()
								end)
								M4.HudGui = nil
								M4.HudHolder = nil
							end
							if type(aF.clearPlayerESP) == "function" then
								_pc(aF.clearPlayerESP)
							end
							for _, bL in _ip({ "RareFishSpots", "TreasureChests", "Boats", "NPCs", "Custom" }) do
								bA(bL)
							end
							for _, bL in _ip(M4.WorldEspConns) do
								if bL and type(bL.Disconnect) == "function" then
									_pc(bL.Disconnect, bL)
								end
							end
							table.clear(M4.WorldEspConns)
						end
						local function bL(bM, bN)
							local ws = bc()
							local bO = nil
							if _tf(bM) == "Instance" then
								bO = bM
							elseif type(bM) == "string" and ws then
								bO = ws:FindFirstChild(bM, _T)
							end
							if not bO then
								return 0
							end
							local bP = 0
							for _, bQ in _ip(bO:GetChildren()) do
								if bI(bQ, bN) then
									bP += 1
								end
							end
							local bQ = bO.ChildAdded:Connect(function(bR)
								_tkw(0.1)
								if not S.Unloaded and bR and bR.Parent then
									bI(bR, bN)
								end
							end)
							_tin(M4.WorldEspConns, bQ)
							return bP
						end
						local function bM(bN)
							bN = type(bN) == "table" and bN or {}
							if _tf(bN.color) == "Color3" then
								aJ.ESPColor = bN.color
							end
							aJ.PlayerESP = _T
							if
								aG
								and aG.Toggles
								and aG.Toggles.PlayerESP
								and type(aG.Toggles.PlayerESP.SetValue) == "function"
							then
								_pc(aG.Toggles.PlayerESP.SetValue, aG.Toggles.PlayerESP, _T)
							end
						end
						bn.hasDrawing = bo
						bn.createDrawingSafe = bq
						bn.removeDrawingSafe = br
						bn.clearCategoryESP = bA
						bn.clearAllEspOverlays = bK
						bn.esp = bI
						bn.espAll = bL
						bn.espPlayers = bM
						bn.unesp = bJ
						bn._renderPlayerOverlay = bF
						bn._renderWorldDrawingLabels = bG
						bn._stepWorldESP = bH
					end
					do
						local function bo()
							if M4.Movement.FlyBV then
								_pc(function()
									M4.Movement.FlyBV:Destroy()
								end)
								M4.Movement.FlyBV = nil
							end
							if M4.Movement.FlyBG then
								_pc(function()
									M4.Movement.FlyBG:Destroy()
								end)
								M4.Movement.FlyBG = nil
							end
							local bq = bh(a2)
							if bq and not a9("RagdollChar", _F) then
								bq.PlatformStand = _F
							end
						end
						local function bq(br)
							aJ.Fly = br and _T or _F
							if not aJ.Fly then
								bo()
							end
						end
						local function br()
							if not a9("Fly", _F) then
								if M4.Movement.FlyBV or M4.Movement.FlyBG then
									bo()
								end
								return
							end
							local bs = bf(a2)
							local bt = bh(a2)
							local bu = bd()
							if not bs or not bt or not bu then
								return
							end
							if not M4.Movement.FlyBV or M4.Movement.FlyBV.Parent ~= bs then
								bo()
								local bv = _iw("BodyVelocity")
								bv.Name = "ZeroFishingFlyBV"
								bv.MaxForce = _vn(1e5, 1e5, 1e5)
								bv.Velocity = _V3.zero
								bv.Parent = bs
								M4.Movement.FlyBV = bv
							end
							if not M4.Movement.FlyBG or M4.Movement.FlyBG.Parent ~= bs then
								local bg = _iw("BodyGyro")
								bg.Name = "ZeroFishingFlyBG"
								bg.MaxTorque = _vn(1e5, 1e5, 1e5)
								bg.P = 9000
								bg.CFrame = bu.CFrame
								bg.Parent = bs
								M4.Movement.FlyBG = bg
							end
							bt.PlatformStand = _T
							local bw = _V3.zero
							if aS then
								if aS:IsKeyDown(Enum.KeyCode.W) then
									bw += bu.CFrame.LookVector
								end
								if aS:IsKeyDown(Enum.KeyCode.S) then
									bw -= bu.CFrame.LookVector
								end
								if aS:IsKeyDown(Enum.KeyCode.D) then
									bw += bu.CFrame.RightVector
								end
								if aS:IsKeyDown(Enum.KeyCode.A) then
									bw -= bu.CFrame.RightVector
								end
								if aS:IsKeyDown(Enum.KeyCode.Space) or aS:IsKeyDown(Enum.KeyCode.E) then
									bw += _vn(0, 1, 0)
								end
								if aS:IsKeyDown(Enum.KeyCode.LeftShift) or aS:IsKeyDown(Enum.KeyCode.Q) then
									bw -= _vn(0, 1, 0)
								end
							end
							local bx = _mc(_tn(a9("FlySpeed", 85)) or 85, 10, 400)
							M4.Movement.FlyBV.Velocity = bw.Magnitude > 0 and (bw.Unit * bx) or _V3.zero
							M4.Movement.FlyBG.CFrame = bu.CFrame
						end
						local function bs()
							if M4.Movement.WaterPart then
								_pc(function()
									M4.Movement.WaterPart:Destroy()
								end)
								M4.Movement.WaterPart = nil
							end
						end
						local function bt(bu)
							aJ.WalkOnWater = bu and _T or _F
							if not aJ.WalkOnWater then
								bs()
							end
						end
						local function bu()
							if not a9("WalkOnWater", _F) or a9("Fly", _F) then
								if M4.Movement.WaterPart then
									bs()
								end
								return
							end
							local ws = bc()
							local bw = bf(a2)
							if not ws or not bw then
								return
							end
							local bx, by = bn.getWaterYAt(bw.Position)
							if not by then
								if M4.Movement.WaterPart then
									M4.Movement.WaterPart.CanCollide = _F
								end
								return
							end
							local bz = _tn(a9("WaterPlatformYOffset", -0.25)) or -0.25
							local bA = M4.Movement.WaterPart
							if not bA or not bA.Parent then
								bA = _iw("Part")
								bA.Name = "ZeroFishing_WaterFloor"
								bA.Anchored = _T
								bA.CanCollide = _T
								bA.Transparency = 1
								bA.Size = _vn(28, 1, 28)
								bA.Parent = ws
								M4.Movement.WaterPart = bA
							end
							bA.CanCollide = bw.Position.Y >= (bx - 2.5)
							bA.CFrame = _cf(bw.Position.X, bx + bz, bw.Position.Z)
						end
						local function bw(bx, by)
							aJ.WalkSpeedEnabled = bx and _T or _F
							if by ~= nil then
								aJ.WalkSpeed = _mc(_tn(by) or 32, 0, 500)
							end
							local bz = bh(a2)
							if aJ.WalkSpeedEnabled and bz then
								if aJ.OrigWalkSpeed == nil then
									aJ.OrigWalkSpeed = bz.WalkSpeed
								end
								if
									a9("WalkSpeedDuringFight", _F)
									or (not aJ.IsFightingFish and bn.getFishingStateSafe() ~= "Reeling")
								then
									bz.WalkSpeed = aJ.WalkSpeed
								end
							elseif not aJ.WalkSpeedEnabled and bz then
								bz.WalkSpeed = aJ.OrigWalkSpeed or 16
								aJ.OrigWalkSpeed = nil
							end
						end
						local function bx()
							if not a9("WalkSpeedEnabled", _F) then
								return
							end
							local by = bh(a2)
							if not by then
								return
							end
							if aJ.OrigWalkSpeed == nil then
								aJ.OrigWalkSpeed = by.WalkSpeed
							end
							local bz = aJ.IsFightingFish or (bn.getFishingStateSafe() == "Reeling")
							if bz and not a9("WalkSpeedDuringFight", _F) then
								if by.WalkSpeed ~= (aJ.OrigWalkSpeed or 16) then
									by.WalkSpeed = aJ.OrigWalkSpeed or 16
								end
								return
							end
							local bA = _mc(_tn(a9("WalkSpeed", 32)) or 32, 0, 500)
							if by.WalkSpeed ~= bA then
								by.WalkSpeed = bA
							end
						end
						local function by(bz)
							aJ.Noclip = bz and _T or _F
							if not aJ.Noclip and type(aF.restoreNoclip) == "function" then
								_pc(aF.restoreNoclip)
							elseif not aJ.Noclip then
								local bA = be(a2)
								if bA and type(aJ.OrigCollide) == "table" then
									for _, p in _ip(bA:GetDescendants()) do
										if p:IsA("BasePart") and aJ.OrigCollide[p] ~= nil then
											p.CanCollide = aJ.OrigCollide[p]
										end
									end
									table.clear(aJ.OrigCollide)
								end
							end
						end
						local function bz()
							a8("Mod04_InfJump")
							if aS then
								aK.Mod04_InfJump = aS.JumpRequest:Connect(function()
									if S.Unloaded or not a9("InfJump", _F) then
										return
									end
									local bA = bh(a2)
									local bB = bf(a2)
									if bA then
										bA:ChangeState(Enum.HumanoidStateType.Jumping)
									end
									local bC = _tn(a9("InfJumpPower", 52)) or 52
									if bB and bC > 0 then
										local bD = bB.AssemblyLinearVelocity
										if bD.Y < bC then
											bB.AssemblyLinearVelocity = _vn(bD.X, bC, bD.Z)
										end
									end
								end)
							end
						end
						local function bA(bB)
							aJ.InvisibleChar = bB and _T or _F
							local bC = be(a2)
							if not bC then
								return
							end
							for _, bD in _ip(bC:GetDescendants()) do
								if bD:IsA("BasePart") or bD:IsA("Decal") then
									if aJ.InvisibleChar then
										if M4.InvisibleSaved[bD] == nil then
											M4.InvisibleSaved[bD] = bD.Transparency
										end
										bD.Transparency = 1
									elseif M4.InvisibleSaved[bD] ~= nil then
										bD.Transparency = M4.InvisibleSaved[bD]
										M4.InvisibleSaved[bD] = nil
									end
								end
							end
						end
						local function bB(bC)
							aJ.BigHead = bC and _T or _F
							local bD = bh(a2)
							if not bD then
								return
							end
							local hs = bD:FindFirstChild("HeadScale")
							if hs and hs:IsA("NumberValue") then
								hs.Value = aJ.BigHead and 3.5 or (_tn(a9("CharScale", 1.0)) or 1.0)
							end
						end
						local function bC(bD)
							local sc = _mc(_tn(bD) or 1.0, 0.3, 4.0)
							aJ.CharScale = sc
							local bE = bh(a2)
							if not bE then
								return _F
							end
							local bF = _F
							for _, bG in _ip({ "BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale" }) do
								local nv = bE:FindFirstChild(bG)
								if nv and nv:IsA("NumberValue") then
									if bG == "HeadScale" and a9("BigHead", _F) then
										nv.Value = _mx(sc, 3.5)
									else
										nv.Value = sc
									end
									bF = _T
								end
							end
							return bF
						end
						local function bD(dt)
							local bE = bf(a2)
							local bF = bh(a2)
							if bE then
								if a9("FreezeChar", _F) then
									if not bE.Anchored then
										bE.Anchored = _T
									end
								elseif bE.Anchored and not a9("Freecam", _F) then
									bE.Anchored = _F
								end
								if a9("SpinChar", _F) then
									local bG = _tn(a9("SpinSpeed", 24)) or 24
									M4.Movement.SpinAngle = (M4.Movement.SpinAngle + bG * (_tn(dt) or 0.016))
										% (math.pi * 2)
									bE.CFrame = _cf(bE.Position) * _ca(0, M4.Movement.SpinAngle, 0)
								end
							end
							if bF then
								if a9("SitChar", _F) and not bF.Sit then
									bF.Sit = _T
								end
								if a9("RagdollChar", _F) then
									if not bF.PlatformStand then
										bF.PlatformStand = _T
									end
								elseif not a9("Fly", _F) and bF.PlatformStand then
									bF.PlatformStand = _F
								end
							end
						end
						local function bE()
							if M4.Movement.ActiveTween then
								_pc(function()
									M4.Movement.ActiveTween:Cancel()
								end)
								M4.Movement.ActiveTween = nil
							end
						end
						local function bF(bG, bH)
							local bI = bf(a2)
							local cf = bn.resolveWorldCFrame(bG)
							if not bI or not cf then
								return _F
							end
							bE()
							local bJ = (cf.Position - bI.Position).Magnitude
							if bJ <= 12 or not aR then
								bI.CFrame = cf
								return _T
							end
							local bK = _mc(_tn(bH) or 140, 20, 600)
							local bL = _mc(bJ / bK, 0.1, 15)
							local bM = _tw(bL, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
							local ok, tw = _pc(aR.Create, aR, bI, bM, { CFrame = cf })
							if ok and tw then
								M4.Movement.ActiveTween = tw
								tw:Play()
								return _T
							end
							bI.CFrame = cf
							return _T
						end
						local function bG(bH, bI)
							local cf = bn.resolveWorldCFrame(bH)
							local bJ = bf(a2)
							if not cf or not bJ then
								return _F
							end
							if bI then
								return bF(cf, 160)
							end
							bE()
							bJ.AssemblyLinearVelocity = _V3.zero
							bJ.CFrame = cf
							return _T
						end
						local function bH(bI)
							local bJ = bI or a9("SelectedIsland", "Starter Island")
							local cf = bn.resolveIslandTarget(bJ)
							if not cf then
								ba("Island Teleport", "Couldn't locate " .. _ts(bJ) .. " in Workspace", 3, "Warning")
								return _F
							end
							local ok = bG(cf, _F)
							if ok then
								ba("Island Teleport", "Teleported to " .. _ts(bJ), 3, "Success")
							end
							return ok
						end
						local function bI(bJ)
							local bK = bJ or a9("SelectedIsland", "Starter Island")
							local id = a4[bK] or "island_starter"
							if not bn.isIslandUnlocked(id) then
								ba("Sail", "Can't sail to " .. _ts(bK) .. " yet, unlock it first", 4, "Warning")
								return _F
							end
							local ok, bL = bj({ "Sail", "IslandService/Sail", "Ferry/Sail" }, id)
							if ok and bL ~= _F then
								ba("Sail", "Sailing to " .. _ts(bK), 3, "Success")
								return _T
							end
							return bH(bK)
						end
						local function bJ()
							table.clear(M4.Movement.BoatMap)
							local bK = bf(a2)
							local bL = {}
							for bM, b in _ip(bn.collectBoatModels()) do
								local bN = bK and _mf((b.part.Position - bK.Position).Magnitude) or 0
								local bO = b.owner and (" [" .. _ts(b.owner) .. "]") or ""
								local bP = _sf("#%d %s%s (%dm)", bM, b.name, bO, bN)
								_tin(bL, bP)
								M4.Movement.BoatMap[bP] = b
							end
							if #bL == 0 then
								_tin(bL, "No boats in server")
							end
							return bL
						end
						local function bK(bL, bM)
							local bN = bL and M4.Movement.BoatMap[bL]
							if not bN then
								local bO = bn.collectBoatModels()
								local bP = bf(a2)
								local bQ, bR = nil, math.huge
								for _, b in _ip(bO) do
									if not bL or #_ts(bL) == 0 or b.name:lower():find(_ts(bL):lower(), 1, _T) then
										local d = bP and (b.part.Position - bP.Position).Magnitude or 0
										if d < bR then
											bR = d
											bQ = b
										end
									end
								end
								bN = bQ
							end
							if not bN or not bN.part or not bN.part.Parent then
								ba("Boat Teleport", "No boat found", 3, "Warning")
								return _F
							end
							local bO = bN.seat
								or bN.instance:FindFirstChildWhichIsA("VehicleSeat", _T)
								or bN.instance:FindFirstChildWhichIsA("Seat", _T)
							local bP = (bO and bO.CFrame or bN.part.CFrame) * _cf(0, 4, 0)
							local ok = bG(bP, _F)
							if ok and bM and bO then
								local bQ = bh(a2)
								if bQ then
									_pc(function()
										bO:Sit(bQ)
									end)
								end
							end
							ba("Boat Teleport", "Teleported to " .. _ts(bN.name), 2.5, "Success")
							return ok
						end
						local function bL()
							local bM = bf(a2)
							local bN = bn.collectRareFishSpots()
							if #bN == 0 then
								ba("Rare Spot TP", "No active rare fish spots found", 3, "Warning")
								return _F
							end
							local bO, bP = nil, math.huge
							for _, sp in _ip(bN) do
								local d = bM and (sp.part.Position - bM.Position).Magnitude or 0
								if d < bP then
									bP = d
									bO = sp
								end
							end
							if bO then
								local ok = bG(bO.part.CFrame * _cf(0, 5, 0), _F)
								if ok then
									ba(
										"Rare Spot TP",
										_sf("Teleported to %s (%s)", bO.name, _ts(bO.rarity)),
										3,
										"Success"
									)
								end
								return ok
							end
							return _F
						end
						local function bM()
							local bN = bf(a2)
							local bO = bn.collectTreasureChests()
							if #bO == 0 then
								ba("Chest TP", "No unclaimed treasure chests found", 3, "Warning")
								return _F
							end
							local bP, bQ = nil, math.huge
							for _, ch in _ip(bO) do
								local d = bN and (ch.part.Position - bN.Position).Magnitude or 0
								if d < bQ then
									bQ = d
									bP = ch
								end
							end
							if bP then
								local ok = bG(bP.part.CFrame * _cf(0, 4, -2), _F)
								if ok then
									ba("Chest TP", "Teleported to " .. _ts(bP.name), 3, "Success")
								end
								return ok
							end
							return _F
						end
						local function bN()
							return "KatalystHub_" .. a3 .. "/rejoin_spot.json"
						end
						local function bO()
							local bP = bf(a2)
							if not bP then
								return _F
							end
							aJ.SavedSpot = bP.CFrame
							if type(writefile) == "function" and aU then
								_pc(function()
									if type(makefolder) == "function" then
										_pc(makefolder, "KatalystHub_" .. a3)
									end
									local bQ =
										{ place = game.PlaceId, at = os.time(), cf = { bP.CFrame:GetComponents() } }
									writefile(bN(), aU:JSONEncode(bQ))
								end)
							end
							return _T
						end
						local function bP()
							local bQ = bN()
							if type(isfile) ~= "function" or type(readfile) ~= "function" or not aU then
								return _F
							end
							if not isfile(bQ) then
								return _F
							end
							local bR, bS = _pc(readfile, bQ)
							if not bR or type(bS) ~= "string" then
								return _F
							end
							local bT, bU = _pc(aU.JSONDecode, aU, bS)
							if not bT or type(bU) ~= "table" or type(bU.cf) ~= "table" or #bU.cf < 12 then
								return _F
							end
							if _tn(bU.place) ~= game.PlaceId then
								return _F
							end
							if bU.at and (os.time() - _tn(bU.at)) > 600 then
								if type(delfile) == "function" then
									_pc(delfile, bQ)
								end
								return _F
							end
							local cf = _cf(table.unpack(bU.cf, 1, 12))
							aJ.SavedSpot = cf
							if type(delfile) == "function" then
								_pc(delfile, bQ)
							end
							task.defer(function()
								for _ = 1, 20 do
									local r = bf(a2)
									if r then
										r.CFrame = cf
										ba("Rejoin Spot", "Returned to your saved spot", 3, "Success")
										break
									end
									_tkw(0.25)
								end
							end)
							return _T
						end
						bn.setFlyEnabled = bq
						bn.cleanupFlyInstances = bo
						bn.setWalkOnWaterEnabled = bt
						bn.destroyWaterPlatform = bs
						bn.setWalkSpeedEnabled = bw
						bn.setNoclipEnabled = by
						bn.applyInvisibleCharacter = bA
						bn.applyBigHead = bB
						bn.applyCharScale = bC
						bn.stopActiveTween = bE
						bn.glideToCFrame = bF
						bn.teleportToCFrame = bG
						bn.teleportToIslandDirect = bH
						bn.sailToIsland = bI
						bn.getBoatDropdownValues = bJ
						bn.teleportToBoat = bK
						bn.teleportToNearestRareSpot = bL
						bn.teleportToNearestChest = bM
						bn.saveRejoinSpotToDisk = bO
						bn.loadRejoinSpotFromDisk = bP
						bn._stepFlyRender = br
						bn._stepWalkOnWater = bu
						bn._stepWalkSpeed = bx
						bn._stepCharacterMods = bD
						bz()
						a7("RestoreRejoinSpot", bP)
					end
					do
						local function bo()
							if M4.LightingSaved or not aV then
								return
							end
							M4.LightingSaved = {
								Brightness = aV.Brightness,
								FogStart = aV.FogStart,
								FogEnd = aV.FogEnd,
								FogColor = aV.FogColor,
								GlobalShadows = aV.GlobalShadows,
								ClockTime = aV.ClockTime,
								Ambient = aV.Ambient,
								OutdoorAmbient = aV.OutdoorAmbient,
								ExposureCompensation = aV.ExposureCompensation,
							}
						end
						local function bq()
							if
								a9("FullBright", _F)
								or a9("NoFog", _F)
								or a9("ForceTime", _F)
								or a9("GraphicsOptimizer", _F)
							then
								return
							end
							if not M4.LightingSaved or not aV then
								return
							end
							_pc(function()
								aV.Brightness = M4.LightingSaved.Brightness
								aV.FogStart = M4.LightingSaved.FogStart
								aV.FogEnd = M4.LightingSaved.FogEnd
								aV.FogColor = M4.LightingSaved.FogColor
								aV.GlobalShadows = M4.LightingSaved.GlobalShadows
								aV.ClockTime = M4.LightingSaved.ClockTime
								aV.Ambient = M4.LightingSaved.Ambient
								aV.OutdoorAmbient = M4.LightingSaved.OutdoorAmbient
								aV.ExposureCompensation = M4.LightingSaved.ExposureCompensation
							end)
							M4.LightingSaved = nil
						end
						local function br(bs)
							aJ.FullBright = bs and _T or _F
							if not aV then
								return
							end
							if aJ.FullBright then
								bo()
								_pc(function()
									aV.Brightness = 2.2
									aV.GlobalShadows = _F
									aV.Ambient = _cr(205, 205, 205)
									aV.OutdoorAmbient = _cr(205, 205, 205)
								end)
							else
								if M4.LightingSaved then
									_pc(function()
										aV.Brightness = M4.LightingSaved.Brightness
										if not a9("GraphicsOptimizer", _F) then
											aV.GlobalShadows = M4.LightingSaved.GlobalShadows
										end
										aV.Ambient = M4.LightingSaved.Ambient
										aV.OutdoorAmbient = M4.LightingSaved.OutdoorAmbient
									end)
								end
								bq()
							end
						end
						local function bs(bt)
							aJ.NoFog = bt and _T or _F
							if not aV then
								return
							end
							if aJ.NoFog then
								bo()
								_pc(function()
									aV.FogStart = 1e6
									aV.FogEnd = 1e6
								end)
								for _, bu in _ip(aV:GetChildren()) do
									if bu:IsA("Atmosphere") then
										if not M4.AtmosphereSaved[bu] then
											M4.AtmosphereSaved[bu] =
												{ Density = bu.Density, Haze = bu.Haze, Glare = bu.Glare }
										end
										_pc(function()
											bu.Density = 0
											bu.Haze = 0
											bu.Glare = 0
										end)
									end
								end
							else
								if M4.LightingSaved then
									_pc(function()
										aV.FogStart = M4.LightingSaved.FogStart
										aV.FogEnd = M4.LightingSaved.FogEnd
									end)
								end
								for bu, bw in _pr(M4.AtmosphereSaved) do
									if bu and bu.Parent then
										_pc(function()
											bu.Density = bw.Density
											bu.Haze = bw.Haze
											bu.Glare = bw.Glare
										end)
									end
								end
								table.clear(M4.AtmosphereSaved)
								bq()
							end
						end
						local function bt(bu, bw)
							aJ.ForceTime = bu and _T or _F
							if bw ~= nil then
								aJ.ForceHour = _mc(_tn(bw) or 14, 0, 24)
							end
							if aJ.ForceTime and aV then
								bo()
								_pc(function()
									aV.ClockTime = aJ.ForceHour
								end)
							else
								if aV and M4.LightingSaved then
									_pc(function()
										aV.ClockTime = M4.LightingSaved.ClockTime
									end)
								end
								bq()
							end
						end
						local function bu(bw)
							aJ.GraphicsOptimizer = bw and _T or _F
							local ws = bc()
							if aJ.GraphicsOptimizer then
								bo()
								if aV then
									_pc(function()
										aV.GlobalShadows = _F
									end)
									for _, bx in _ip(aV:GetChildren()) do
										if
											bx:IsA("BlurEffect")
											or bx:IsA("BloomEffect")
											or bx:IsA("SunRaysEffect")
											or bx:IsA("DepthOfFieldEffect")
											or bx:IsA("ColorCorrectionEffect")
										then
											if M4.EffectsSaved[bx] == nil then
												M4.EffectsSaved[bx] = bx.Enabled
											end
											_pc(function()
												bx.Enabled = _F
											end)
										end
									end
								end
								if ws then
									local bx = ws.Terrain
									if bx and not M4.TerrainSaved then
										_pc(function()
											M4.TerrainSaved = {
												WaterReflectance = bx.WaterReflectance,
												WaterWaveSize = bx.WaterWaveSize,
												WaterWaveSpeed = bx.WaterWaveSpeed,
												Decoration = bx.Decoration,
											}
											bx.WaterReflectance = 0
											bx.WaterWaveSize = 0
											bx.WaterWaveSpeed = 0
										end)
									end
									for _, by in _ip(ws:GetDescendants()) do
										if by:IsA("ParticleEmitter") or by:IsA("Trail") or by:IsA("Beam") then
											if M4.EffectsSaved[by] == nil then
												M4.EffectsSaved[by] = by.Enabled
											end
											_pc(function()
												by.Enabled = _F
											end)
										end
									end
								end
							else
								for bx, by in _pr(M4.EffectsSaved) do
									if bx and bx.Parent then
										_pc(function()
											bx.Enabled = by
										end)
									end
								end
								table.clear(M4.EffectsSaved)
								if ws and ws.Terrain and M4.TerrainSaved then
									local bx = ws.Terrain
									_pc(function()
										bx.WaterReflectance = M4.TerrainSaved.WaterReflectance
										bx.WaterWaveSize = M4.TerrainSaved.WaterWaveSize
										bx.WaterWaveSpeed = M4.TerrainSaved.WaterWaveSpeed
									end)
									M4.TerrainSaved = nil
								end
								if aV and M4.LightingSaved and not a9("FullBright", _F) then
									_pc(function()
										aV.GlobalShadows = M4.LightingSaved.GlobalShadows
									end)
								end
								bq()
							end
						end
						local function bw()
							if not aV then
								return
							end
							if a9("ForceTime", _F) then
								bo()
								local h = _mc(_tn(a9("ForceHour", 14)) or 14, 0, 24)
								if _ma(aV.ClockTime - h) > 0.05 then
									aV.ClockTime = h
								end
							end
							if a9("FullBright", _F) then
								bo()
								if aV.Brightness < 2.0 then
									aV.Brightness = 2.2
								end
								if aV.GlobalShadows then
									aV.GlobalShadows = _F
								end
							end
							if a9("NoFog", _F) then
								bo()
								if aV.FogEnd < 9e5 then
									aV.FogEnd = 1e6
								end
							end
						end
						local function bx(by, bz)
							aJ.FOVChanger = by and _T or _F
							if bz ~= nil then
								aJ.FOVValue = _mc(_tn(bz) or 75, 30, 120)
							end
							local bA = bd()
							if not bA then
								return
							end
							if aJ.FOVChanger then
								if M4.SavedFOV == nil then
									M4.SavedFOV = bA.FieldOfView
								end
								bA.FieldOfView = aJ.FOVValue
							else
								bA.FieldOfView = M4.SavedFOV or 70
								M4.SavedFOV = nil
							end
						end
						local function by(bz)
							aJ.InfZoom = bz and _T or _F
							if not a2 then
								return
							end
							if aJ.InfZoom then
								if M4.SavedMaxZoom == nil then
									M4.SavedMaxZoom = a2.CameraMaxZoomDistance
								end
								a2.CameraMaxZoomDistance = 1e5
							elseif M4.SavedMaxZoom ~= nil then
								a2.CameraMaxZoomDistance = M4.SavedMaxZoom
								M4.SavedMaxZoom = nil
							end
						end
						local function bz(bA)
							aJ.Freecam = bA and _T or _F
							local bB = bd()
							local bC = bf(a2)
							if aJ.Freecam then
								if not bB then
									aJ.Freecam = _F
									return
								end
								M4.Freecam.Active = _T
								M4.Freecam.SavedType = bB.CameraType
								M4.Freecam.CF = bB.CFrame
								local rx, ry = bB.CFrame:ToEulerAnglesYXZ()
								M4.Freecam.Pitch = rx
								M4.Freecam.Yaw = ry
								bB.CameraType = Enum.CameraType.Scriptable
								if bC then
									bC.Anchored = _T
								end
							else
								M4.Freecam.Active = _F
								if bB then
									bB.CameraType = M4.Freecam.SavedType or Enum.CameraType.Custom
								end
								M4.Freecam.SavedType = nil
								M4.Freecam.CF = nil
								if bC and not a9("FreezeChar", _F) then
									bC.Anchored = _F
								end
							end
						end
						local function bA(dt)
							local bB = bd()
							if not bB then
								return
							end
							if a9("FOVChanger", _F) then
								if M4.SavedFOV == nil then
									M4.SavedFOV = bB.FieldOfView
								end
								bB.FieldOfView = _mc(_tn(a9("FOVValue", 75)) or 75, 30, 120)
							end
							if a9("Freecam", _F) and M4.Freecam.Active then
								bB.CameraType = Enum.CameraType.Scriptable
								if aS and aS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
									local bC = aS:GetMouseDelta()
									M4.Freecam.Yaw -= bC.X * 0.004
									M4.Freecam.Pitch = _mc(M4.Freecam.Pitch - bC.Y * 0.004, -1.5, 1.5)
								end
								local bC = _CF.fromEulerAnglesYXZ(M4.Freecam.Pitch, M4.Freecam.Yaw, 0)
								local bD = (M4.Freecam.CF and M4.Freecam.CF.Position) or bB.CFrame.Position
								local bE = _V3.zero
								if aS then
									if aS:IsKeyDown(Enum.KeyCode.W) then
										bE += bC.LookVector
									end
									if aS:IsKeyDown(Enum.KeyCode.S) then
										bE -= bC.LookVector
									end
									if aS:IsKeyDown(Enum.KeyCode.D) then
										bE += bC.RightVector
									end
									if aS:IsKeyDown(Enum.KeyCode.A) then
										bE -= bC.RightVector
									end
									if aS:IsKeyDown(Enum.KeyCode.E) or aS:IsKeyDown(Enum.KeyCode.Space) then
										bE += _vn(0, 1, 0)
									end
									if aS:IsKeyDown(Enum.KeyCode.Q) or aS:IsKeyDown(Enum.KeyCode.LeftShift) then
										bE -= _vn(0, 1, 0)
									end
								end
								local bF = _mc(_tn(a9("FreecamSpeed", 80)) or 80, 10, 400)
								local bG = _mc(_tn(dt) or 0.016, 0.001, 0.1)
								local bH = bD + (bE.Magnitude > 0 and (bE.Unit * bF * bG) or _V3.zero)
								local bI = _cf(bH) * bC
								M4.Freecam.CF = bI
								bB.CFrame = bI
							end
						end
						local function bB(bC)
							aJ.HidePlayers = bC and _T or _F
							if aJ.HidePlayers then
								if aO then
									for _, bD in _ip(aO:GetPlayers()) do
										if bD ~= a2 and bD.Character then
											for _, bE in _ip(bD.Character:GetDescendants()) do
												if bE:IsA("BasePart") or bE:IsA("Decal") then
													if M4.HiddenParts[bE] == nil then
														M4.HiddenParts[bE] = bE.LocalTransparencyModifier
													end
													bE.LocalTransparencyModifier = 1
												end
											end
										end
									end
								end
							else
								for bD, bE in _pr(M4.HiddenParts) do
									if bD and bD.Parent then
										_pc(function()
											bD.LocalTransparencyModifier = bE
										end)
									end
								end
								table.clear(M4.HiddenParts)
							end
						end
						local function bC()
							if not a9("HidePlayers", _F) or not aO then
								return
							end
							for _, bD in _ip(aO:GetPlayers()) do
								if bD ~= a2 and bD.Character then
									for _, bE in _ip(bD.Character:GetDescendants()) do
										if
											(bE:IsA("BasePart") or bE:IsA("Decal"))
											and bE.LocalTransparencyModifier < 1
										then
											if M4.HiddenParts[bE] == nil then
												M4.HiddenParts[bE] = bE.LocalTransparencyModifier
											end
											bE.LocalTransparencyModifier = 1
										end
									end
								end
							end
						end
						local function bD(bE)
							aJ.Disable3DRendering = bE and _T or _F
							if aQ then
								_pc(function()
									aQ:Set3dRenderingEnabled(not aJ.Disable3DRendering)
								end)
							end
						end
						bn.applyFullBright = br
						bn.applyNoFog = bs
						bn.setForceTimeEnabled = bt
						bn.applyGraphicsOptimizer = bu
						bn.setFOVEnabled = bx
						bn.setInfZoomEnabled = by
						bn.setFreecamEnabled = bz
						bn.setHidePlayersEnabled = bB
						bn.setDisable3DRendering = bD
						bn._stepLightingGuards = bw
						bn._stepCameraRender = bA
						bn._stepHidePlayers = bC
					end
					do
						local function bo()
							if S.Unloaded then
								return
							end
							a7("IdleKeepAlive", function()
								if aW then
									aW:CaptureController()
									aW:ClickButton2(_v2(0, 0))
								end
							end)
							M4.IdleLastPulseAt = os.clock()
						end
						local function bq(br)
							aJ.IdleKeepAlive = br and _T or _F
							a8("Mod04_IdleKeepAlive")
							if aJ.IdleKeepAlive then
								M4.IdleLastPulseAt = os.clock()
								if a2 and a2.Idled then
									aK.Mod04_IdleKeepAlive = a2.Idled:Connect(function()
										if S.Unloaded or not a9("IdleKeepAlive", _F) then
											return
										end
										bo()
									end)
								end
							end
						end
						local function br()
							if not a9("IdleKeepAlive", _F) then
								return
							end
							local bs = _mc(_tn(a9("IdleInterval", 240)) or 240, 30, 900)
							if (os.clock() - M4.IdleLastPulseAt) >= bs then
								bo()
							end
						end
						local function bs()
							if type(getconnections) ~= "function" or not a1 then
								return
							end
							_pc(function()
								for _, bt in _ip(getconnections(a1.Error)) do
									if bt and type(bt.Disable) == "function" then
										_pc(bt.Disable, bt)
									end
								end
							end)
						end
						local function bt(bu)
							aJ.AntiKick = bu and _T or _F
							if not aJ.AntiKick then
								return
							end
							if type(aF.installAntiKick) == "function" then
								_pc(aF.installAntiKick)
							end
							if not M4.AntiKickInstalled and not aJ.HookInstalled then
								if
									type(hookmetamethod) == "function"
									and type(getnamecallmethod) == "function"
									and type(newcclosure) == "function"
								then
									local ok = _pc(function()
										local bw
										bw = hookmetamethod(
											game,
											"__namecall",
											newcclosure(function(self, ...)
												if
													aJ.AntiKick
													and not S.Unloaded
													and self == a2
													and _ts(getnamecallmethod()):lower() == "kick"
												then
													ba("Anti Kick", "Blocked a kick", 3, "Warning")
													return nil
												end
												return bw(self, ...)
											end)
										)
									end)
									if ok then
										M4.AntiKickInstalled = _T
										aJ.HookInstalled = _T
									end
								end
							end
						end
						local function bu(bw)
							aJ.AutoRejoinDisconnect = bw and _T or _F
							if aJ.AutoRejoinDisconnect and not M4.AutoRejoinInstalled and aY then
								M4.AutoRejoinInstalled = _T
								aK.Mod04_AutoRejoin = aY.ErrorMessageChanged:Connect(function()
									if S.Unloaded or not a9("AutoRejoinDisconnect", _F) then
										return
									end
									_tkd(2.0, function()
										if not S.Unloaded and a9("AutoRejoinDisconnect", _F) and aT and a2 then
											_pc(aT.TeleportToPlaceInstance, aT, game.PlaceId, game.JobId, a2)
										end
									end)
								end)
							end
						end
						bn.pulseIdleKeepAlive = bo
						bn.setIdleKeepAliveEnabled = bq
						bn.disableErrorConnections = bs
						bn.installAntiKickExtended = bt
						bn.setAutoRejoinDisconnect = bu
						bn._stepIdleKeepAlive = br
					end
					do
						local function bo()
							local bq = {
								type(request) == "function" and request or nil,
								type(http_request) == "function" and http_request or nil,
								(type(syn) == "table" and type(syn.request) == "function") and syn.request or nil,
								(type(http) == "table" and type(http.request) == "function") and http.request or nil,
							}
							for _, fn in _ip(bq) do
								if fn then
									return fn
								end
							end
							return nil
						end
						local function bq(br)
							local fn = bo()
							if fn then
								local ok, bs = _pc(fn, br)
								if ok and type(bs) == "table" then
									return _T, bs
								end
							end
							if br and br.Method == "GET" and type(game.HttpGet) == "function" then
								local ok, bs = _pc(game.HttpGet, game, br.Url)
								if ok and type(bs) == "string" then
									return _T, { StatusCode = 200, Body = bs }
								end
							end
							return _F, nil
						end
						local function br()
							local bs = _ts(a9("WebhookURL", aJ.WebhookURL or "")):gsub("^%s*(.-)%s*$", "%1")
							if #bs == 0 or not bs:match("^https?://") then
								return nil
							end
							return bs
						end
						local function bs(bt, bu, bw, bx, by)
							local bz = br()
							if not bz or not aU then
								return _F
							end
							local bA = os.clock()
							if bt ~= "Test" and (bA - (M4.WebhookCooldowns[bt] or 0)) < 3 then
								return _F
							end
							M4.WebhookCooldowns[bt] = bA
							local bB = bn.ISLAND_DISPLAY_BY_ID[bn.getCurrentIslandId()] or "Unknown"
							local bC = {
								username = "Katalyst — Fishing Masters",
								embeds = {
									{
										title = _ts(bu or "Katalyst | Fishing Masters"),
										description = _ts(bw or ""),
										color = _tn(bx) or 5814783,
										fields = by,
										footer = {
											text = _sf(
												"%s | %s | JobId: %s",
												a2 and a2.Name or "Player",
												bB,
												_ts(game.JobId)
											),
										},
									},
								},
							}
							local bD, bE = _pc(aU.JSONEncode, aU, bC)
							if not bD or type(bE) ~= "string" then
								return _F
							end
							_tks(function()
								bq({ Url = bz, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = bE })
							end)
							return _T
						end
						local function bt(bu, bw, bx)
							if not a9("CatchAlerts", _F) then
								return _F
							end
							local by = a9("WebhookRarities", aJ.WebhookRarities) or {}
							if type(by) == "table" and next(by) ~= nil then
								if not by[bw] and bw ~= "Huge" then
									return _F
								end
							end
							local bz = bn.getRarityColor and bn.RARITY_COLORS[bw]
							local bA = 5814783
							if _tf(bz) == "Color3" then
								bA = _mf(bz.R * 255) * 65536 + _mf(bz.G * 255) * 256 + _mf(bz.B * 255)
							end
							return bs(
								"Catch",
								"Fishing Masters | Catch Alert",
								_sf("**%s** (%s) — %s", _ts(bu), _ts(bw), _ts(bx)),
								bA,
								{
									{ name = "Fish", value = _ts(bu), inline = _T },
									{ name = "Rarity", value = _ts(bw), inline = _T },
									{ name = "Weight", value = _ts(bx), inline = _T },
								}
							)
						end
						local function bu()
							local bw = br()
							if not bw then
								return
							end
							if a9("WebhookRareFishSpot", _F) then
								for _, sp in _ip(bn.collectRareFishSpots()) do
									if not M4.SeenRareSpots[sp.instance] then
										M4.SeenRareSpots[sp.instance] = _T
										bs(
											"RareSpot",
											"Rare Fish Spot Detected",
											_sf("**%s** (%s) spawned in this server", sp.name, _ts(sp.rarity)),
											16760576
										)
										break
									end
								end
								for bx in _pr(M4.SeenRareSpots) do
									if not bx.Parent then
										M4.SeenRareSpots[bx] = nil
									end
								end
							end
							if a9("WebhookChestAlert", _F) then
								for _, ch in _ip(bn.collectTreasureChests()) do
									if not M4.SeenChests[ch.instance] then
										M4.SeenChests[ch.instance] = _T
										bs(
											"Chest",
											"Treasure Chest Detected",
											_sf("**%s** (%s) found in this server", ch.name, _ts(ch.tier or "Standard")),
											16766720
										)
										break
									end
								end
								for bx in _pr(M4.SeenChests) do
									if not bx.Parent then
										M4.SeenChests[bx] = nil
									end
								end
							end
							if a9("CatchAlerts", _F) and a2 then
								local bx = a2:FindFirstChild("PlayerGui")
								local by = bx and bx:FindFirstChild("FishCatchResult", _T)
								if by and (not by:IsA("GuiObject") or by.Visible) then
									local bz = by:FindFirstChild("FishName", _T) or by:FindFirstChild("Title", _T)
									local bA = by:FindFirstChild("Rarity", _T)
									local bB = by:FindFirstChild("Weight", _T)
									local bC = (bz and bz:IsA("TextLabel")) and bz.Text or nil
									local bD = (bA and bA:IsA("TextLabel")) and bA.Text or "Rare"
									local bE = (bB and bB:IsA("TextLabel")) and bB.Text or "?"
									if bC and #bC > 0 then
										local bF = bC .. "|" .. bD .. "|" .. bE
										if bF ~= M4.SeenCatchSig then
											M4.SeenCatchSig = bF
											bt(bC, bD, bE)
										end
									end
								end
							end
						end
						bn.httpRequestSafe = bq
						bn.sendEventWebhook = bs
						bn.sendCatchWebhook = bt
						bn._stepWebhookWatchers = bu
					end
					do
						local function bo()
							return "KatalystHub_" .. a3 .. "/servers.json"
						end
						local function bq()
							table.clear(M4.RecentServers)
							table.clear(M4.RecentLabelMap)
							local br = bo()
							if type(isfile) == "function" and type(readfile) == "function" and aU and isfile(br) then
								local bs, bt = _pc(readfile, br)
								if bs and type(bt) == "string" then
									local bu, bw = _pc(aU.JSONDecode, aU, bt)
									if bu and type(bw) == "table" then
										for _, bx in _ip(bw) do
											if type(bx) == "table" and type(bx.id) == "string" and #bx.id > 4 then
												_tin(M4.RecentServers, bx)
											end
										end
									end
								end
							end
							return M4.RecentServers
						end
						local function br()
							local bs = bo()
							bq()
							local bt = _ts(game.JobId or "")
							if #bt == 0 then
								return
							end
							local bu = { { id = bt, placeId = game.PlaceId, at = os.time(), players = aO
									and #aO:GetPlayers()
								or 0 } }
							for _, bw in _ip(M4.RecentServers) do
								if bw.id ~= bt and #bu < 12 then
									_tin(bu, bw)
								end
							end
							M4.RecentServers = bu
							if type(writefile) == "function" and aU then
								_pc(function()
									if type(makefolder) == "function" then
										_pc(makefolder, "KatalystHub_" .. a3)
									end
									writefile(bs, aU:JSONEncode(bu))
								end)
							end
						end
						local function bs()
							bq()
							table.clear(M4.RecentLabelMap)
							local bt = {}
							for bu, bw in _ip(M4.RecentServers) do
								local bx = (bw.id == _ts(game.JobId)) and " (current)" or ""
								local by = bw.id:sub(1, 8)
								local bz = _sf("#%d  %s...  %d plrs%s", bu, by, _tn(bw.players) or 0, bx)
								_tin(bt, bz)
								M4.RecentLabelMap[bz] = bw
							end
							if #bt == 0 then
								_tin(bt, "No recent servers")
							end
							return bt
						end
						local function bt(bu)
							local bw = (bu == "Fullest" or bu == "Desc") and "Desc" or "Asc"
							local bx = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								bw
							)
							local ok, by = bn.httpRequestSafe({ Url = bx, Method = "GET" })
							if not ok or not by or type(by.Body) ~= "string" or not aU then
								return {}
							end
							local bz, bA = _pc(aU.JSONDecode, aU, by.Body)
							if not bz or type(bA) ~= "table" or type(bA.data) ~= "table" then
								return {}
							end
							local bB = {}
							for _, bC in _ip(bA.data) do
								if
									type(bC) == "table"
									and bC.id ~= game.JobId
									and bC.playing
									and bC.maxPlayers
									and bC.playing < bC.maxPlayers
								then
									_tin(bB, bC)
								end
							end
							M4.PublicServers = bB
							return bB
						end
						local function bu(bw)
							local bx = bt(bw or a9("ServerBrowserOrder", "Smallest"))
							table.clear(M4.ServerLabelMap)
							local by = {}
							local bz = _tn(a9("ServerMinPlayers", 0)) or 0
							local bA = _tn(a9("ServerMaxPlayers", 100)) or 100
							for bB, bC in _ip(bx) do
								local p = _tn(bC.playing) or 0
								local m = _tn(bC.maxPlayers) or 100
								if p >= bz and p <= bA then
									local bD = bC.ping and (_ts(bC.ping) .. " ms") or "? ms"
									local bE = _sf("#%d  %d/%d players  %s", bB, p, m, bD)
									_tin(by, bE)
									M4.ServerLabelMap[bE] = bC.id
								end
							end
							if #by == 0 then
								_tin(by, "No other servers")
							end
							return by
						end
						local function bw(bx)
							local by = _ts(bx or a9("HopMode", aJ.HopMode or "Random"))
							local bz = (by == "Smallest") and "Asc" or "Desc"
							local bA = bt(bz)
							if #bA == 0 then
								ba("Server Hop", "No other server found, rejoining", 3, "Warning")
								if aT and a2 then
									_pc(aT.Teleport, aT, game.PlaceId, a2)
								end
								return _F
							end
							local bB = bA[1]
							if by == "Random" then
								bB = bA[math.random(1, #bA)]
							elseif by == "Lowest Ping" then
								local bC = math.huge
								for _, bD in _ip(bA) do
									local p = _tn(bD.ping) or math.huge
									if p < bC then
										bC = p
										bB = bD
									end
								end
							end
							if bB and bB.id and aT and a2 then
								if a9("WebhookServerHop", _F) and bn.sendEventWebhook then
									bn.sendEventWebhook(
										"ServerHop",
										"Server Hopping",
										_sf(
											"Mode: %s | Target players: %d/%d",
											by,
											_tn(bB.playing) or 0,
											_tn(bB.maxPlayers) or 0
										),
										3447003
									)
								end
								ba(
									"Server Hop",
									_sf("Hopping to a server with %d players", _tn(bB.playing) or 0),
									3,
									"Success"
								)
								local ok = _pc(aT.TeleportToPlaceInstance, aT, game.PlaceId, bB.id, a2)
								if not ok then
									ba("Server Hop", "Couldn't join that server", 3, "Error")
								end
								return ok
							end
							return _F
						end
						local function bx(by)
							local bz = _ts(by or a9("ServerLinkInput", "")):gsub("^%s*(.-)%s*$", "%1")
							local bA = _tn(bz:match("placeId=(%d+)")) or game.PlaceId
							local bB = bz:match("gameInstanceId=([%x%-]+)")
								or bz:match("^%s*(%x+%-%x+%-%x+%-%x+%-%x+)%s*$")
							if not bB or #bB < 8 then
								ba("Join Server", "That isn't a server link", 3, "Warning")
								return _F
							end
							if aT and a2 then
								ba("Join Server", "Joining " .. bB:sub(1, 8) .. "...", 2, "Info")
								local ok = _pc(aT.TeleportToPlaceInstance, aT, bA, bB, a2)
								if not ok then
									ba("Join Server", "Couldn't join that server", 3, "Error")
								end
								return ok
							end
							return _F
						end
						local function by()
							bn.saveRejoinSpotToDisk()
							ba("Rejoin", "Rejoining", 3, "Info")
							if aT and a2 then
								local ok = _pc(aT.TeleportToPlaceInstance, aT, game.PlaceId, game.JobId, a2)
								if not ok then
									_pc(aT.Teleport, aT, game.PlaceId, a2)
								end
								return _T
							end
							return _F
						end
						local function bz()
							if type(setclipboard) ~= "function" then
								ba("Server", "Couldn't copy it", 3, "Error")
								return _F
							end
							local ok = _pc(setclipboard, _ts(game.JobId))
							ba("Server", ok and "Job ID copied" or "Couldn't copy it", 3, ok and "Success" or "Error")
							return ok
						end
						local function bA()
							if type(setclipboard) ~= "function" then
								ba("Server", "Couldn't copy it", 3, "Error")
								return _F
							end
							local bB = _sf(
								"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
								game.PlaceId,
								_ts(game.JobId)
							)
							local ok = _pc(setclipboard, bB)
							ba(
								"Server",
								ok and "Server link copied" or "Couldn't copy it",
								3,
								ok and "Success" or "Error"
							)
							return ok
						end
						local function bB(bC, bD)
							aJ.HopTimerEnabled = bC and _T or _F
							if bD ~= nil then
								aJ.HopTimerMinutes = _mc(_tn(bD) or 30, 1, 240)
							end
							M4.HopTimer.Generation += 1
							if aJ.HopTimerEnabled then
								local bE = M4.HopTimer.Generation
								M4.HopTimer.Active = _T
								M4.HopTimer.Deadline = os.clock() + (aJ.HopTimerMinutes * 60)
								_tks(function()
									while
										not S.Unloaded
										and M4.HopTimer.Active
										and M4.HopTimer.Generation == bE
										and aJ.HopTimerEnabled
									do
										local bF = _mx(0, math.ceil(M4.HopTimer.Deadline - os.clock()))
										if M4.Labels.HopTimer and M4.Labels.HopTimer.SetText then
											local bG = _mf(bF / 60)
											local bH = bF % 60
											M4.Labels.HopTimer:SetText(_sf("Hopping in %d:%02d", bG, bH))
										end
										if bF <= 0 then
											if M4.Labels.HopTimer and M4.Labels.HopTimer.SetText then
												M4.Labels.HopTimer:SetText("Hopping")
											end
											ba("Hop Timer", "Time's up, hopping servers", 3, "Info")
											bw(a9("HopMode", aJ.HopMode))
											break
										end
										_tkw(1)
									end
								end)
							else
								M4.HopTimer.Active = _F
								if M4.Labels.HopTimer and M4.Labels.HopTimer.SetText then
									M4.Labels.HopTimer:SetText("Timer is off")
								end
							end
						end
						local function bC()
							if not M4.Labels.ServerInfo or not M4.Labels.ServerInfo.SetText then
								return
							end
							local bD = 0
							if aZ then
								_pc(function()
									local bE = aZ:FindFirstChild("Network")
									local bF = bE and bE:FindFirstChild("ServerStatsItem")
									local dp = bF and bF:FindFirstChild("Data Ping")
									if dp and type(dp.GetValue) == "function" then
										bD = _mf(dp:GetValue())
									end
								end)
							end
							local bE = aO and #aO:GetPlayers() or 0
							local bF = bn.ISLAND_DISPLAY_BY_ID[bn.getCurrentIslandId()] or "Unknown"
							local bG = _ts(game.JobId or ""):sub(1, 8)
							M4.Labels.ServerInfo:SetText(
								_sf("Players: %d | Ping: %d ms | %s | Job: %s", bE, bD, bF, bG)
							)
						end
						bn.fetchPublicServers = bt
						bn.getPublicServerDropdownValues = bu
						bn.getRecentServerDropdownValues = bs
						bn.hopServer = bw
						bn.joinByLinkOrJobId = bx
						bn.rejoinSameSpot = by
						bn.copyJobId = bz
						bn.copyServerLink = bA
						bn.setHopTimerEnabled = bB
						bn._stepServerStatusLabel = bC
						a7("RecordServer", br)
					end
					do
						local function bo(bq, br, bs)
							if not bq or type(bq.AddToggle) ~= "function" or not a_(br) then
								return nil
							end
							return bq:AddToggle(br, bs)
						end
						local function bq(br, bs, bt)
							if not br or type(br.AddSlider) ~= "function" or not a_(bs) then
								return nil
							end
							return br:AddSlider(bs, bt)
						end
						local function br(bs, bt, bu)
							if not bs or type(bs.AddDropdown) ~= "function" or not a_(bt) then
								return nil
							end
							return bs:AddDropdown(bt, bu)
						end
						local function bs(bt, bu, bw)
							if not bt or type(bt.AddInput) ~= "function" or not a_(bu) then
								return nil
							end
							return bt:AddInput(bu, bw)
						end
						local function bt(bu, bw, bx)
							if not bu or type(bu.AddColorPicker) ~= "function" or not a_(bw) then
								return nil
							end
							return bu:AddColorPicker(bw, bx)
						end
						local bu = aI.MiscTab
						if bu and type(bu.AddGroupbox) == "function" then
							local bw = bu:AddGroupbox("Movement & Teleports", "navigation")
							bo(bw, "WalkSpeedDuringFight", {
								Text = "Keep Speed During Fight",
								Description = "Keeps your Walk Speed active even while reeling a fish",
								Default = _F,
								Callback = function(v)
									aJ.WalkSpeedDuringFight = v
								end,
							})
							bo(bw, "Fly", {
								Text = "Fly",
								Description = "Fly freely with WASD + Space / LeftShift",
								Default = _F,
								Callback = function(v)
									bn.setFlyEnabled(v)
								end,
							})
							bq(bw, "FlySpeed", {
								Text = "Fly Speed",
								Default = 85,
								Min = 15,
								Max = 300,
								Rounding = 0,
								Callback = function(v)
									aJ.FlySpeed = _tn(v) or 85
								end,
							})
							bq(bw, "InfJumpPower", {
								Text = "Infinite Jump Power",
								Default = 52,
								Min = 20,
								Max = 200,
								Rounding = 0,
								Callback = function(v)
									aJ.InfJumpPower = _tn(v) or 52
								end,
							})
							bo(bw, "WalkOnWater", {
								Text = "Walk On Water",
								Description = "Places an invisible platform under your feet over open water",
								Default = _F,
								Callback = function(v)
									bn.setWalkOnWaterEnabled(v)
								end,
							})
							bq(bw, "WaterPlatformYOffset", {
								Text = "Water Floor Offset",
								Default = -0.25,
								Min = -2.0,
								Max = 2.0,
								Decimals = 2,
								Callback = function(v)
									aJ.WaterPlatformYOffset = _tn(v) or -0.25
								end,
							})
							bo(bw, "FreezeChar", {
								Text = "Freeze Character",
								Default = _F,
								Callback = function(v)
									aJ.FreezeChar = v
								end,
							})
							bo(bw, "SitChar", {
								Text = "Force Sit",
								Default = _F,
								Callback = function(v)
									aJ.SitChar = v
								end,
							})
							bo(bw, "SpinChar", {
								Text = "Spin Character",
								Default = _F,
								Callback = function(v)
									aJ.SpinChar = v
								end,
							})
							bq(bw, "SpinSpeed", {
								Text = "Spin Speed",
								Default = 24,
								Min = 2,
								Max = 80,
								Rounding = 0,
								Callback = function(v)
									aJ.SpinSpeed = _tn(v) or 24
								end,
							})
							bo(bw, "InvisibleChar", {
								Text = "Client Invisible",
								Default = _F,
								Callback = function(v)
									bn.applyInvisibleCharacter(v)
								end,
							})
							bo(bw, "BigHead", {
								Text = "Big Head",
								Default = _F,
								Callback = function(v)
									bn.applyBigHead(v)
								end,
							})
							bq(bw, "CharScale", {
								Text = "Avatar Scale",
								Default = 1.0,
								Min = 0.3,
								Max = 3.0,
								Decimals = 2,
								Callback = function(v)
									bn.applyCharScale(v)
								end,
							})
							bw:AddDivider()
							br(bw, "SelectedBoatTP", {
								Text = "Boat Target",
								Values = bn.getBoatDropdownValues(),
								Default = "",
								Callback = function(v)
									aJ.SelectedBoatTP = _ts(v or "")
								end,
							})
							bw:AddButton({
								Text = "Refresh Boats",
								Callback = function()
									local bx = bn.getBoatDropdownValues()
									if
										aG
										and aG.Options
										and aG.Options.SelectedBoatTP
										and aG.Options.SelectedBoatTP.SetValues
									then
										aG.Options.SelectedBoatTP:SetValues(bx)
									end
									ba("Boats", "Refreshed boat list", 2, "Info")
								end,
							})
							bw:AddButton({
								Text = "TP To Boat",
								Callback = function()
									bn.teleportToBoat(aJ.SelectedBoatTP, _F)
								end,
							})
							bw:AddButton({
								Text = "Sit Nearest Boat",
								Callback = function()
									bn.teleportToBoat("", _T)
								end,
							})
							bw:AddButton({
								Text = "TP To Selected Island",
								Description = "Teleports directly to the island selected in Selling & Spots",
								Callback = function()
									bn.teleportToIslandDirect(aJ.SelectedIsland)
								end,
							})
							bw:AddButton({
								Text = "Rejoin Same Spot",
								Description = "Rejoins and puts you back here",
								Callback = function()
									bn.rejoinSameSpot()
								end,
							})
							local bx = bu:AddGroupbox("ESP Overlays", "eye")
							bo(bx, "PlayerESPBox", {
								Text = "Player 2D Boxes",
								Default = _T,
								Callback = function(v)
									aJ.PlayerESPBox = v
								end,
							})
							bo(bx, "PlayerESPTracers", {
								Text = "Player Tracers",
								Default = _F,
								Callback = function(v)
									aJ.PlayerESPTracers = v
								end,
							})
							bo(bx, "PlayerESPName", {
								Text = "Show Player Names",
								Default = _T,
								Callback = function(v)
									aJ.PlayerESPName = v
								end,
							})
							bo(bx, "PlayerESPDistance", {
								Text = "Show Player Distance",
								Default = _T,
								Callback = function(v)
									aJ.PlayerESPDistance = v
								end,
							})
							bo(bx, "PlayerESPHealth", {
								Text = "Show Player Health",
								Default = _T,
								Callback = function(v)
									aJ.PlayerESPHealth = v
								end,
							})
							bo(bx, "ShowLocalPlayerESP", {
								Text = "Include Local Player",
								Default = _F,
								Callback = function(v)
									aJ.ShowLocalPlayerESP = v
								end,
							})
							bx:AddDivider()
							bo(bx, "RareFishSpotESP", {
								Text = "Rare Fish Spot ESP",
								Description = "Highlights rare, mythic, divine & event fishing spots",
								Default = _F,
								Callback = function(v)
									aJ.RareFishSpotESP = v
									if not v then
										bn.clearCategoryESP("RareFishSpots")
									end
								end,
							})
							bt(bx, "RareFishSpotESPColor", {
								Text = "Rare Spot Color",
								Default = aJ.RareFishSpotESPColor,
								Callback = function(c)
									aJ.RareFishSpotESPColor = c
								end,
							})
							bo(bx, "ChestESP", {
								Text = "Treasure Chest ESP",
								Description = "Highlights unclaimed treasure chests and sunken crates",
								Default = _F,
								Callback = function(v)
									aJ.ChestESP = v
									if not v then
										bn.clearCategoryESP("TreasureChests")
									end
								end,
							})
							bt(bx, "ChestESPColor", {
								Text = "Chest Color",
								Default = aJ.ChestESPColor,
								Callback = function(c)
									aJ.ChestESPColor = c
								end,
							})
							bo(bx, "BoatESP", {
								Text = "Boat ESP",
								Description = "Highlights boats and shows owner & distance",
								Default = _F,
								Callback = function(v)
									aJ.BoatESP = v
									if not v then
										bn.clearCategoryESP("Boats")
									end
								end,
							})
							bt(bx, "BoatESPColor", {
								Text = "Boat Color",
								Default = aJ.BoatESPColor,
								Callback = function(c)
									aJ.BoatESPColor = c
								end,
							})
							bo(bx, "NpcESP", {
								Text = "NPC ESP",
								Description = "Highlights Fish Seller, Rod Shop, Skill Master & island NPCs",
								Default = _F,
								Callback = function(v)
									aJ.NpcESP = v
									if not v then
										bn.clearCategoryESP("NPCs")
									end
								end,
							})
							bt(bx, "NpcESPColor", {
								Text = "NPC Color",
								Default = aJ.NpcESPColor,
								Callback = function(c)
									aJ.NpcESPColor = c
								end,
							})
							bq(bx, "EspMaxDistance", {
								Text = "ESP Max Distance",
								Default = 3000,
								Min = 200,
								Max = 10000,
								Rounding = 0,
								Suffix = "m",
								Callback = function(v)
									aJ.EspMaxDistance = _tn(v) or 3000
								end,
							})
							bq(bx, "EspTextSize", {
								Text = "ESP Text Size",
								Default = 13,
								Min = 10,
								Max = 22,
								Rounding = 0,
								Callback = function(v)
									aJ.EspTextSize = _tn(v) or 13
								end,
							})
							br(bx, "EspFont", {
								Text = "ESP Font",
								Values = { "GothamBold", "Gotham", "Arial", "Code", "RobotoMono", "SourceSansBold", "Ubuntu" },
								Default = "GothamBold",
								Callback = function(v)
									aJ.EspFont = _ts(v or "GothamBold")
								end,
							})
							bo(bx, "StreamProofESP", {
								Text = "Stream-Proof ESP (Drawing Only)",
								Description = "Hides Roblox BillboardGui/Highlight overlays and uses Drawing API",
								Default = _F,
								Callback = function(v)
									aJ.StreamProofESP = v
								end,
							})
							bx:AddButton({
								Text = "TP Nearest Rare Spot",
								Callback = function()
									bn.teleportToNearestRareSpot()
								end,
							})
							bx:AddButton({
								Text = "TP Nearest Chest",
								Callback = function()
									bn.teleportToNearestChest()
								end,
							})
							bx:AddButton({
								Text = "Clear All ESP",
								Callback = function()
									bn.clearAllEspOverlays()
									ba("ESP", "Cleared all ESP overlays", 2, "Info")
								end,
							})
							local by = bu:AddGroupbox("Visuals & Optimizer", "sun")
							bo(by, "FullBright", {
								Text = "Fullbright",
								Default = _F,
								Callback = function(v)
									bn.applyFullBright(v)
								end,
							})
							bo(by, "NoFog", {
								Text = "No Fog",
								Default = _F,
								Callback = function(v)
									bn.applyNoFog(v)
								end,
							})
							bo(by, "ForceTime", {
								Text = "Force ClockTime",
								Default = _F,
								Callback = function(v)
									bn.setForceTimeEnabled(v, aJ.ForceHour)
								end,
							})
							bq(by, "ForceHour", {
								Text = "Clock Hour",
								Default = 14,
								Min = 0,
								Max = 24,
								Decimals = 1,
								Callback = function(v)
									bn.setForceTimeEnabled(aJ.ForceTime, v)
								end,
							})
							bo(by, "FOVChanger", {
								Text = "FOV Changer",
								Default = _F,
								Callback = function(v)
									bn.setFOVEnabled(v, aJ.FOVValue)
								end,
							})
							bq(by, "FOVValue", {
								Text = "Camera FOV",
								Default = 75,
								Min = 30,
								Max = 120,
								Rounding = 0,
								Callback = function(v)
									bn.setFOVEnabled(aJ.FOVChanger, v)
								end,
							})
							bo(by, "InfZoom", {
								Text = "Infinite Camera Zoom",
								Default = _F,
								Callback = function(v)
									bn.setInfZoomEnabled(v)
								end,
							})
							bo(by, "Freecam", {
								Text = "Freecam (Hold RMB to Look)",
								Default = _F,
								Callback = function(v)
									bn.setFreecamEnabled(v)
								end,
							})
							bq(by, "FreecamSpeed", {
								Text = "Freecam Speed",
								Default = 80,
								Min = 15,
								Max = 300,
								Rounding = 0,
								Callback = function(v)
									aJ.FreecamSpeed = _tn(v) or 80
								end,
							})
							bo(by, "GraphicsOptimizer", {
								Text = "Graphics Optimizer (FPS Boost)",
								Description = "Disables shadows, post effects, water waves and particles",
								Default = _F,
								Callback = function(v)
									bn.applyGraphicsOptimizer(v)
								end,
							})
							bo(by, "HidePlayers", {
								Text = "Hide Other Players",
								Default = _F,
								Callback = function(v)
									bn.setHidePlayersEnabled(v)
								end,
							})
							bo(by, "Disable3DRendering", {
								Text = "Disable 3D Rendering (AFK)",
								Default = _F,
								Callback = function(v)
									bn.setDisable3DRendering(v)
								end,
							})
							local bz = bu:AddGroupbox("Idle Keep-Alive & Alerts", "shield")
							bo(bz, "IdleKeepAlive", {
								Text = "Idle Keep-Alive",
								Description = "Prevents 20-minute AFK disconnects using periodic VirtualUser pulses",
								Default = _F,
								Callback = function(v)
									bn.setIdleKeepAliveEnabled(v)
								end,
							})
							bq(bz, "IdleInterval", {
								Text = "Keep-Alive Interval",
								Default = 240,
								Min = 30,
								Max = 900,
								Rounding = 0,
								Suffix = "s",
								Callback = function(v)
									aJ.IdleInterval = _tn(v) or 240
								end,
							})
							bo(bz, "AutoRejoinDisconnect", {
								Text = "Auto Rejoin On Disconnect",
								Default = _F,
								Callback = function(v)
									bn.setAutoRejoinDisconnect(v)
								end,
							})
							bo(bz, "WebhookRareFishSpot", {
								Text = "Webhook Rare Fish Spots",
								Default = _F,
								Callback = function(v)
									aJ.WebhookRareFishSpot = v
								end,
							})
							bo(bz, "WebhookChestAlert", {
								Text = "Webhook Treasure Chests",
								Default = _F,
								Callback = function(v)
									aJ.WebhookChestAlert = v
								end,
							})
							bo(bz, "WebhookServerHop", {
								Text = "Webhook Server Hops",
								Default = _F,
								Callback = function(v)
									aJ.WebhookServerHop = v
								end,
							})
							bz:AddButton({
								Text = "Suppress Error Log Hooks",
								Callback = function()
									bn.disableErrorConnections()
									ba("Protection", "Disabled ScriptContext.Error log listeners", 3, "Info")
								end,
							})
							local bA = bu:AddGroupbox("Server Browser & Hop Timer", "server")
							M4.Labels.ServerInfo = bA:AddLabel("Players: - | Ping: - ms")
							br(bA, "ServerBrowserOrder", {
								Text = "Browser Order",
								Values = { "Smallest", "Fullest" },
								Default = "Smallest",
								Callback = function(v)
									aJ.ServerBrowserOrder = _ts(v or "Smallest")
								end,
							})
							bq(bA, "ServerMinPlayers", {
								Text = "Min Players",
								Default = 0,
								Min = 0,
								Max = 50,
								Rounding = 0,
								Callback = function(v)
									aJ.ServerMinPlayers = _tn(v) or 0
								end,
							})
							bq(bA, "ServerMaxPlayers", {
								Text = "Max Players",
								Default = 100,
								Min = 1,
								Max = 100,
								Rounding = 0,
								Callback = function(v)
									aJ.ServerMaxPlayers = _tn(v) or 100
								end,
							})
							br(bA, "ServerBrowserList", {
								Text = "Servers",
								Description = "Other servers of this game",
								Values = { "Click Refresh Servers" },
								Default = "Click Refresh Servers",
								Callback = function(v)
									M4.SelectedServerLabel = v
								end,
							})
							bA:AddButton({
								Text = "Refresh Servers",
								Callback = function()
									_tks(function()
										local bB = bn.getPublicServerDropdownValues(aJ.ServerBrowserOrder)
										if
											aG
											and aG.Options
											and aG.Options.ServerBrowserList
											and aG.Options.ServerBrowserList.SetValues
										then
											aG.Options.ServerBrowserList:SetValues(bB)
										end
										ba("Server Browser", _sf("%d servers found", #M4.PublicServers), 3, "Info")
									end)
								end,
							})
							bA:AddButton({
								Text = "Join Selected Server",
								Callback = function()
									local bB = M4.ServerLabelMap[M4.SelectedServerLabel]
									if not bB then
										ba("Server Browser", "Pick a server first", 2, "Warning")
										return
									end
									if aT and a2 then
										local ok = _pc(aT.TeleportToPlaceInstance, aT, game.PlaceId, bB, a2)
										if not ok then
											ba("Server Browser", "That server's gone", 3, "Error")
										end
									end
								end,
							})
							bA:AddDivider()
							br(bA, "RecentServersList", {
								Text = "Recent Servers",
								Description = "Servers of this game you were in",
								Values = bn.getRecentServerDropdownValues(),
								Default = "",
								Callback = function(v)
									M4.SelectedRecentLabel = v
								end,
							})
							bA:AddButton({
								Text = "Join Recent Server",
								Description = "Hops back to the one you picked",
								Callback = function()
									local bB = M4.RecentLabelMap[M4.SelectedRecentLabel]
									if not bB or not bB.id then
										ba("Recent Servers", "Pick a server first", 2, "Warning")
										return
									end
									if aT and a2 then
										local ok = _pc(
											aT.TeleportToPlaceInstance,
											aT,
											_tn(bB.placeId) or game.PlaceId,
											bB.id,
											a2
										)
										if not ok then
											ba("Recent Servers", "That server's gone", 3, "Error")
										end
									end
								end,
							})
							bs(bA, "ServerLinkInput", {
								Text = "Server Link / Job ID",
								Default = "",
								Placeholder = "Paste a server link or ID",
								Callback = function(v)
									aJ.ServerLinkInput = _ts(v or "")
								end,
							})
							bA:AddButton({
								Text = "Join Server",
								Description = "Joins the server you pasted",
								Callback = function()
									bn.joinByLinkOrJobId(aJ.ServerLinkInput)
								end,
							})
							bA:AddButton({
								Text = "Copy Job ID",
								Callback = function()
									bn.copyJobId()
								end,
							})
							bA:AddButton({
								Text = "Copy Server Link",
								Description = "Copies the server invite",
								Callback = function()
									bn.copyServerLink()
								end,
							})
							bA:AddDivider()
							bo(bA, "HopTimerEnabled", {
								Text = "Server Hop Timer",
								Description = "Hops servers when the time's up",
								Default = _F,
								Callback = function(v)
									bn.setHopTimerEnabled(v, aJ.HopTimerMinutes)
								end,
							})
							bq(bA, "HopTimerMinutes", {
								Text = "Hop Timer (min)",
								Description = "How long before it hops",
								Default = 30,
								Min = 1,
								Max = 240,
								Rounding = 0,
								Suffix = "m",
								Callback = function(v)
									aJ.HopTimerMinutes = _tn(v) or 30
									if aJ.HopTimerEnabled then
										bn.setHopTimerEnabled(_T, aJ.HopTimerMinutes)
									end
								end,
							})
							M4.Labels.HopTimer = bA:AddLabel("Timer is off")
						end
						bl("Mod04_Render", function(dt)
							bn._renderPlayerOverlay()
							bn._renderWorldDrawingLabels()
							bn._stepCameraRender(dt)
							bn._stepFlyRender()
						end)
						bk("Mod04_Step", function(dt)
							local bw = _tn(dt) or 0.016
							bn._stepWalkSpeed()
							bn._stepWalkOnWater()
							bn._stepCharacterMods(bw)
							bn._stepLightingGuards()
							M4.StepAcc.WorldEsp += bw
							if M4.StepAcc.WorldEsp >= 0.45 then
								M4.StepAcc.WorldEsp = 0
								bn._stepWorldESP()
								bn._stepHidePlayers()
							end
							M4.StepAcc.Webhook += bw
							if M4.StepAcc.Webhook >= 1.0 then
								M4.StepAcc.Webhook = 0
								bn._stepWebhookWatchers()
							end
							M4.StepAcc.Status += bw
							if M4.StepAcc.Status >= 2.0 then
								M4.StepAcc.Status = 0
								bn._stepServerStatusLabel()
							end
							M4.StepAcc.Idle += bw
							if M4.StepAcc.Idle >= 5.0 then
								M4.StepAcc.Idle = 0
								bn._stepIdleKeepAlive()
							end
						end)
						bm(function()
							bn.setHopTimerEnabled(_F)
							bn.setFlyEnabled(_F)
							bn.cleanupFlyInstances()
							bn.setWalkOnWaterEnabled(_F)
							bn.destroyWaterPlatform()
							bn.setWalkSpeedEnabled(_F)
							bn.setNoclipEnabled(_F)
							bn.stopActiveTween()
							bn.applyInvisibleCharacter(_F)
							bn.applyBigHead(_F)
							bn.applyCharScale(1.0)
							aJ.FreezeChar = _F
							aJ.SitChar = _F
							aJ.SpinChar = _F
							aJ.RagdollChar = _F
							local bw = bf(a2)
							if bw and bw.Anchored then
								bw.Anchored = _F
							end
							local bx = bh(a2)
							if bx then
								bx.PlatformStand = _F
							end
							bn.setFreecamEnabled(_F)
							bn.setHidePlayersEnabled(_F)
							bn.setDisable3DRendering(_F)
							bn.applyGraphicsOptimizer(_F)
							bn.applyNoFog(_F)
							bn.applyFullBright(_F)
							bn.setForceTimeEnabled(_F)
							bn.setFOVEnabled(_F)
							bn.setInfZoomEnabled(_F)
							bn.setIdleKeepAliveEnabled(_F)
							bn.setAutoRejoinDisconnect(_F)
							bn.clearAllEspOverlays()
							a8("Mod04_InfJump")
							a8("Mod04_IdleKeepAlive")
							a8("Mod04_AutoRejoin")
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
