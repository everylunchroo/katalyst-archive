return function()
	return function(CTX)
		local j = game:GetService("Players")
		local l = game:GetService("ReplicatedStorage")
		local m = game:GetService("RunService")
		local o = game:GetService("TeleportService")
		local q = game:GetService("HttpService")
		local u = game:GetService("VirtualUser")
		local x = j.LocalPlayer
		local y = CTX.ZeroUI()
		local z = "Steal_An_Egg"
		local A = { "Common", "Uncommon", "Rare", "SuperRare", "Epic", "Legendary", "Mythic", "Mythical" }
		local B =
			{ Common = 1, Uncommon = 2, Rare = 3, SuperRare = 4, Epic = 5, Legendary = 6, Mythic = 7, Mythical = 8 }
		local C = {
			Common = _cr(190, 190, 190),
			Uncommon = _cr(95, 220, 115),
			Rare = _cr(70, 160, 255),
			SuperRare = _cr(120, 110, 255),
			Epic = _cr(185, 85, 255),
			Legendary = _cr(255, 190, 50),
			Mythic = _cr(255, 70, 115),
			Mythical = _cr(255, 65, 180),
		}
		local D = {
			AutoHatch = _F,
			AutoSellEggs = _F,
			AutoSellPets = _F,
			SellRarities = { Common = _T, Uncommon = _T, Rare = _T },
			AutoEquipBest = _F,
			RareEggHunter = _F,
			RareTier = "Mythic",
			WantedEggRarities = { Mythic = _T, Mythical = _T, Legendary = _T },
			AutoTreadmill = _F,
			AutoUpgrade = _F,
			UpgradeInterval = 5,
			AutoClaim = _F,
			EggESP = _F,
			WalkSpeedEnabled = _F,
			WalkSpeed = 32,
			AntiAfk = _F,
			AutoServerHop = _F,
			HopTimerEnabled = _F,
			HopTimerMinutes = 10,
			HopMode = "Random",
			ServerLink = "",
		}
		local E = {}
		local F = {}
		local G = {}
		local function H(I, fn, ...)
			local ok, J = _pc(fn, ...)
			if not ok and not F[I] then
				F[I] = _T
				warn("[KatalystHub:" .. z .. "] " .. _ts(I) .. ": " .. _ts(J))
			end
			return ok, J
		end
		local function I(J)
			local K = E[J]
			if K then
				if _tf(K) == "RBXScriptConnection" or (type(K) == "table" and type(K.Disconnect) == "function") then
					_pc(function()
						K:Disconnect()
					end)
				end
				E[J] = nil
			end
		end
		local function J()
			return x and x.Character or nil
		end
		local function K()
			local L = J()
			return L and L:FindFirstChild("HumanoidRootPart") or nil
		end
		local function L()
			local M = J()
			return M and M:FindFirstChildOfClass("Humanoid") or nil
		end
		local function M()
			local shared = l:FindFirstChild("Shared")
			return shared and shared:FindFirstChild("Remotes") or l:FindFirstChild("Remotes")
		end
		local function N(O, ...)
			local P = O
			for _, Q in _ip({ ... }) do
				if not P then
					return nil
				end
				P = P:FindFirstChild(Q)
			end
			return P
		end
		local function O(P)
			local Q = M()
			if Q then
				local r = Q:FindFirstChild(P, _T)
				if r and (r:IsA("RemoteEvent") or r:IsA("RemoteFunction")) then
					return r
				end
			end
			local r = l:FindFirstChild(P, _T)
			if r and (r:IsA("RemoteEvent") or r:IsA("RemoteFunction")) then
				return r
			end
			return nil
		end
		local function P(Q, ...)
			if not Q then
				return _F, nil
			end
			if Q:IsA("RemoteEvent") then
				H("Fire:" .. Q.Name, Q.FireServer, Q, ...)
				return _T, nil
			elseif Q:IsA("RemoteFunction") then
				local R = { ... }
				return H("Invoke:" .. Q.Name, function()
					return Q:InvokeServer(table.unpack(R))
				end)
			end
			return _F, nil
		end
		local function Q()
			local R = workspace:FindFirstChild("Plots")
			if not R or not x then
				return nil
			end
			for _, T in _ip(R:GetChildren()) do
				local V = T:GetAttribute("Owner") or T:GetAttribute("OwnerUserId") or T:GetAttribute("UserId")
				if T.Name == x.Name or V == x.Name or V == x.UserId then
					return T
				end
				local W = T:FindFirstChild("Owner")
				if W and W:IsA("ValueBase") and (W.Value == x or W.Value == x.Name) then
					return T
				end
			end
			return nil
		end
		local function R()
			local T = Q()
			if T then
				local V = T:FindFirstChild("TreadmillBottom")
				if V and V:IsA("BasePart") then
					return V
				end
				local W = T:FindFirstChild("TreadmillUpgrade")
				if W then
					local bp = W:IsA("BasePart") and W or W:FindFirstChildWhichIsA("BasePart", _T)
					if bp then
						return bp
					end
				end
			end
			for _, V in _ip(workspace:GetDescendants()) do
				if V.Name == "TreadmillBottom" and V:IsA("BasePart") then
					return V
				end
			end
			return nil
		end
		local function T(V)
			if not V then
				return
			end
			if type(fireproximityprompt) == "function" then
				H("Prompt:" .. V.Name, fireproximityprompt, V)
			else
				H("PromptHold:" .. V.Name, function()
					V:InputHoldBegin()
					_tkw(_mn(V.HoldDuration or 0.1, 0.2))
					V:InputHoldEnd()
				end)
			end
		end
		local function V()
			local W = M()
			local X = N(W, "EggWorld", "AskFieldEggSnapshot") or O("AskFieldEggSnapshot")
			if X then
				local ok, Y = P(X)
				if ok and type(Y) == "table" and type(Y.Records) == "table" then
					return Y.Records
				end
			end
			return {}
		end
		local function W()
			local X = {}
			for _, Y in _ip(workspace:GetDescendants()) do
				if
					(Y:IsA("Model") or Y:IsA("BasePart"))
					and (
						Y:GetAttribute("Rarity") ~= nil
						or Y:GetAttribute("Weight") ~= nil
						or Y.Name:lower():find("egg")
					)
				then
					if not Y:IsDescendantOf(J() or workspace) then
						_tin(X, Y)
					end
				end
			end
			return X
		end
		local function X(Y, Z, fn)
			I(Y)
			D[Y] = _T
			_tks(function()
				while D[Y] and not y.Unloaded do
					H("Loop:" .. Y, fn)
					_tkw(Z)
				end
			end)
		end
		local function Y()
			for _, Z in _ip(G) do
				if _tf(Z) == "Instance" then
					_pc(function()
						Z:Destroy()
					end)
				end
			end
			table.clear(G)
		end
		local function Z()
			Y()
			for _, aa in _ip(W()) do
				local ab = _ts(aa:GetAttribute("Rarity") or "Common")
				local ac = aa:GetAttribute("Weight")
				local ad = C[ab] or _cr(255, 255, 255)
				local ae = aa:IsA("BasePart") and aa or (aa.PrimaryPart or aa:FindFirstChildWhichIsA("BasePart", _T))
				if ae then
					local hl = _iw("Highlight")
					hl.Name = "_ZeroEggHL"
					hl.FillColor = ad
					hl.OutlineColor = ad
					hl.FillTransparency = 0.65
					hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
					hl.Parent = aa
					_tin(G, hl)
					local bb = _iw("BillboardGui")
					bb.Name = "_ZeroEggBB"
					bb.Size = _uo(150, 32)
					bb.StudsOffset = _vn(0, 2.5, 0)
					bb.AlwaysOnTop = _T
					bb.Parent = ae
					local af = _iw("TextLabel")
					af.Size = _us(1, 1)
					af.BackgroundTransparency = 1
					af.Font = Enum.Font.GothamBold
					af.TextSize = 12
					af.TextColor3 = ad
					af.TextStrokeTransparency = 0.25
					af.Text = ac and _sf("%s [%s] (%.1fkg)", aa.Name, ab, _tn(ac) or 0) or _sf("%s [%s]", aa.Name, ab)
					af.Parent = bb
					_tin(G, bb)
				end
			end
		end
		local function aa()
			H("ServerHop", function()
				local ab = D.HopMode == "Smallest" and "Asc" or "Desc"
				local ac = _sf(
					"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
					game.PlaceId,
					ab
				)
				local ok, ad = _pc(game.HttpGet, game, ac)
				if ok and type(ad) == "string" then
					local ae = q:JSONDecode(ad)
					for _, af in _ip((type(ae) == "table" and ae.data) or {}) do
						if af.id ~= game.JobId and (af.playing or 0) < (af.maxPlayers or 100) then
							o:TeleportToPlaceInstance(game.PlaceId, af.id, x)
							return
						end
					end
				end
				y:Notify({ Title = "Server Hop", Description = "No other open server found", Time = 4 })
			end)
		end
		local ab = {}
		local ac = y:CreateWindow({
			Title = "KATALYST",
			SubTitle = "STEAL AN EGG",
			ConfigFolder = "KatalystHub_Steal_An_Egg",
			Width = 720,
			Height = 490,
			Keybind = Enum.KeyCode.RightControl,
		})
		ac:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"Clean Luau rewrite over shared KatalystUI module",
				"Rare Egg Hunter, Egg ESP & Field Egg Snapshot scanner",
				"Auto Hatch, Auto Sell Eggs/Pets, Auto Equip Best & Auto Claim",
				"Auto Treadmill, Auto-Upgrade Treadmill & Server Hopper",
			},
		})
		local ad = ac:AddCategory("Main")
		local ae = ad:AddTab("Eggs & Pets", "egg")
		ab.EggTab = ae
		local af = ad:AddTab("Treadmill & Farm", "activity")
		ab.TreadmillTab = af
		local ag = ac:AddCategory("Misc")
		local ah = ag:AddTab("Visuals & Player", "eye")
		ab.VisualTab = ah
		local ai = ag:AddTab("Server", "server")
		ab.ServerTab = ai
		do
			local aj = ae:AddGroupbox("Rare Egg Hunter", "sparkles")
			aj:AddDropdown("RareTier", {
				Text = "Rare Tier",
				Description = "Only steals eggs at or above this rarity tier",
				Values = A,
				Default = "Mythic",
				Callback = function(ak)
					D.RareTier = ak
				end,
			})
			aj:AddDropdown("WantedEggRarities", {
				Text = "Wanted Rarities",
				Description = "Only steal eggs matching these rarities",
				Values = A,
				Default = D.WantedEggRarities,
				Multi = _T,
				Callback = function(ak)
					if type(ak) == "table" then
						D.WantedEggRarities = ak
					end
				end,
			})
			aj:AddButton({
				Text = "Steal Nearest Wanted Egg",
				Description = "Teleports to a matching field egg and steals it",
				Callback = function()
					local ak = K()
					if not ak then
						return
					end
					local al = B[D.RareTier] or 5
					for _, am in _ip(W()) do
						local an = _ts(am:GetAttribute("Rarity") or "Common")
						if D.WantedEggRarities[an] or (B[an] or 0) >= al then
							local ao = am:IsA("BasePart") and am
								or (am.PrimaryPart or am:FindFirstChildWhichIsA("BasePart", _T))
							local ap = am:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if ao then
								ak.CFrame = ao.CFrame + _vn(0, 3, 0)
								_tkw(0.15)
								if ap then
									T(ap)
								end
								y:Notify({ Title = "Steal Egg", Description = "Stole: " .. am.Name .. " (" .. an .. ")", Time = 3 })
								return
							end
						end
					end
					y:Notify({ Title = "Steal Egg", Description = "No matching field egg found", Time = 3 })
				end,
			})
			aj:AddToggle("RareEggHunter", {
				Text = "Rare Egg Hunter",
				Description = "Automatically steals wanted field eggs and walks back",
				Default = _F,
				Callback = function(ak)
					if ak then
						X("RareEggHunter", 1.2, function()
							local al = K()
							if not al then
								return
							end
							local am = V()
							local an = B[D.RareTier] or 5
							local ao = _F
							for _, ap in _ip(am) do
								local r = _ts(ap.Rarity or "")
								if D.WantedEggRarities[r] or (B[r] or 0) >= an then
									ao = _T
									break
								end
							end
							for _, ap in _ip(W()) do
								local aq = _ts(ap:GetAttribute("Rarity") or "Common")
								if D.WantedEggRarities[aq] or (B[aq] or 0) >= an then
									ao = _T
									local ar = ap:IsA("BasePart") and ap
										or (ap.PrimaryPart or ap:FindFirstChildWhichIsA("BasePart", _T))
									local as = ap:FindFirstChildWhichIsA("ProximityPrompt", _T)
									if ar then
										al.CFrame = ar.CFrame + _vn(0, 3, 0)
										_tkw(0.12)
										if as then
											T(as)
										end
										local at = Q()
										local au = at and at:FindFirstChild("CenterPoint")
										if au and au:IsA("BasePart") then
											_tkw(0.15)
											al.CFrame = au.CFrame + _vn(0, 4, 0)
										end
										break
									end
								end
							end
							if not ao and D.AutoServerHop then
								aa()
							end
						end)
					else
						D.RareEggHunter = _F
						I("RareEggHunter")
					end
				end,
			})
		end
		do
			local aj = ae:AddGroupbox("Hatch, Sell & Pets", "package-2")
			aj:AddToggle("AutoHatch", {
				Text = "Auto Hatch",
				Description = "Automatically hatches all ready eggs on a loop",
				Default = _F,
				Callback = function(ak)
					if ak then
						X("AutoHatch", 1.5, function()
							local al = Q()
							if al then
								for _, am in _ip(al:GetDescendants()) do
									if
										am:IsA("ProximityPrompt")
										and (am.ActionText:lower():find("hatch") or am.ObjectText:lower():find("egg"))
									then
										T(am)
									end
								end
							end
							local am = O("HatchEgg") or O("Hatch")
							if am then
								P(am)
							end
						end)
					else
						D.AutoHatch = _F
						I("AutoHatch")
					end
				end,
			})
			aj:AddDropdown("SellRarities", {
				Text = "Rarities to Sell",
				Description = "Pet and egg rarities that get auto-sold",
				Values = A,
				Default = D.SellRarities,
				Multi = _T,
				Callback = function(ak)
					if type(ak) == "table" then
						D.SellRarities = ak
					end
				end,
			})
			aj:AddButton({
				Text = "Sell All Eggs Now",
				Description = "Sells unplaced eggs of the picked rarities once",
				Callback = function()
					local ak = M()
					local al = N(ak, "Haul", "WriteAutoSell") or O("SellEgg")
					if al then
						P(al, D.SellRarities)
					end
					y:Notify({ Title = "Sell Eggs", Description = "Requested egg sell", Time = 2 })
				end,
			})
			aj:AddToggle("AutoSellEggs", {
				Text = "Auto Sell Eggs",
				Default = _F,
				Callback = function(ak)
					if ak then
						X("AutoSellEggs", 5.0, function()
							local al = M()
							local am = N(al, "Haul", "WriteAutoSell") or O("SellEgg")
							if am then
								P(am, D.SellRarities)
							end
						end)
					else
						D.AutoSellEggs = _F
						I("AutoSellEggs")
					end
				end,
			})
			aj:AddToggle("AutoSellPets", {
				Text = "Auto Sell Pets",
				Default = _F,
				Callback = function(ak)
					if ak then
						X("AutoSellPets", 5.0, function()
							local al = O("SellPet")
							if al then
								P(al, D.SellRarities)
							end
						end)
					else
						D.AutoSellPets = _F
						I("AutoSellPets")
					end
				end,
			})
			aj:AddButton({
				Text = "Equip Best Now",
				Callback = function()
					local ak = O("EquipBest")
					if ak then
						P(ak)
					end
					y:Notify({ Title = "Equip Best", Description = "Equipped best pets", Time = 2 })
				end,
			})
			aj:AddToggle("AutoEquipBest", {
				Text = "Enable Auto Equip Best",
				Default = _F,
				Callback = function(ak)
					if ak then
						X("AutoEquipBest", 8.0, function()
							local al = O("EquipBest")
							if al then
								P(al)
							end
						end)
					else
						D.AutoEquipBest = _F
						I("AutoEquipBest")
					end
				end,
			})
		end
		do
			local aj = af:AddGroupbox("Treadmill", "activity")
			aj:AddButton({
				Text = "Go to Treadmill",
				Description = "Walks or teleports you to your plot's treadmill",
				Callback = function()
					local ak = K()
					local tm = R()
					if ak and tm then
						ak.CFrame = tm.CFrame + _vn(0, 3, 0)
						y:Notify({ Title = "Treadmill", Description = "On the treadmill", Time = 2 })
					else
						y:Notify({ Title = "Treadmill", Description = "No treadmill found", Time = 2 })
					end
				end,
			})
			aj:AddToggle("AutoTreadmill", {
				Text = "Auto Treadmill",
				Description = "Keeps running on your treadmill automatically",
				Default = _F,
				Callback = function(ak)
					if ak then
						X("AutoTreadmill", 0.5, function()
							local al = M()
							local am = N(al, "Treadmill", "FtlChaa") or O("Treadmill")
							if am then
								P(am)
							end
							local an = K()
							local tm = R()
							if an and tm and (an.Position - tm.Position).Magnitude > 12 then
								an.CFrame = tm.CFrame + _vn(0, 3, 0)
							end
						end)
					else
						D.AutoTreadmill = _F
						I("AutoTreadmill")
					end
				end,
			})
		end
		do
			local aj = af:AddGroupbox("Upgrades & Claims", "trending-up")
			aj:AddSlider("UpgradeInterval", {
				Text = "Upgrade Interval (s)",
				Default = 5,
				Min = 1,
				Max = 30,
				Decimals = 0,
				Suffix = " s",
				Callback = function(ak)
					D.UpgradeInterval = _tn(ak) or 5
				end,
			})
			aj:AddButton({
				Text = "Upgrade Now",
				Callback = function()
					local ak = Q()
					if ak then
						local al = ak:FindFirstChild("TreadmillUpgrade")
						local am = al and al:FindFirstChildWhichIsA("ProximityPrompt", _T)
						if am then
							T(am)
						end
					end
					local al = O("TreadmillUpgrade") or O("Upgrade")
					if al then
						P(al)
					end
				end,
			})
			aj:AddToggle("AutoUpgrade", {
				Text = "Auto-Upgrade Treadmill",
				Description = "Upgrades your base and pet slots when you can afford it",
				Default = _F,
				Callback = function(ak)
					if ak then
						X("AutoUpgrade", D.UpgradeInterval, function()
							local al = Q()
							if al then
								local am = al:FindFirstChild("TreadmillUpgrade")
								local an = am and am:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if an then
									T(an)
								end
							end
							local am = O("TreadmillUpgrade") or O("Upgrade")
							if am then
								P(am)
							end
						end)
					else
						D.AutoUpgrade = _F
						I("AutoUpgrade")
					end
				end,
			})
			aj:AddButton({
				Text = "Claim Now",
				Callback = function()
					local ak = O("AskRedeemAll") or O("Claim")
					if ak then
						P(ak)
					end
					y:Notify({ Title = "Claim", Description = "Requested reward claim", Time = 2 })
				end,
			})
			aj:AddToggle("AutoClaim", {
				Text = "Enable Auto Claim",
				Description = "Claims all available rewards on a timer",
				Default = _F,
				Callback = function(ak)
					if ak then
						X("AutoClaim", 10.0, function()
							local al = O("AskRedeemAll") or O("Claim")
							if al then
								P(al)
							end
						end)
					else
						D.AutoClaim = _F
						I("AutoClaim")
					end
				end,
			})
		end
		do
			local aj = ah:AddGroupbox("Egg ESP & Player", "eye")
			aj:AddToggle("EggESP", {
				Text = "Egg ESP",
				Description = "Highlights eggs with rarity color and name/weight billboard",
				Default = _F,
				Callback = function(ak)
					D.EggESP = ak
					Y()
					if ak then
						X("EggESP", 2.0, Z)
					else
						I("EggESP")
					end
				end,
			})
			aj:AddToggle("WalkSpeedToggle", {
				Text = "Speed Boost",
				Default = _F,
				Callback = function(ak)
					D.WalkSpeedEnabled = ak
					I("WalkSpeedLoop")
					if ak then
						E.WalkSpeedLoop = m.Heartbeat:Connect(function()
							local al = L()
							if al then
								al.WalkSpeed = D.WalkSpeed
							end
						end)
					else
						local al = L()
						if al then
							al.WalkSpeed = 16
						end
					end
				end,
			})
			aj:AddSlider("WalkSpeedValue", {
				Text = "WalkSpeed",
				Default = 32,
				Min = 16,
				Max = 120,
				Decimals = 0,
				Callback = function(ak)
					D.WalkSpeed = _tn(ak) or 32
				end,
			})
			aj:AddToggle("AntiAfk", {
				Text = "Anti AFK",
				Default = _F,
				Callback = function(ak)
					D.AntiAfk = ak
					I("AntiAfk")
					if ak and x and x.Idled then
						E.AntiAfk = x.Idled:Connect(function()
							H("AntiAfk", function()
								u:CaptureController()
								u:ClickButton2(_v2(0, 0))
							end)
						end)
					end
				end,
			})
		end
		do
			local aj = ai:AddGroupbox("Server Hop & Rejoin", "server")
			aj:AddDropdown("HopTo", {
				Text = "Hop To",
				Description = "Which server a hop picks",
				Values = { "Random", "Smallest", "Fullest", "Lowest Ping" },
				Default = "Random",
				Callback = function(ak)
					D.HopMode = ak
				end,
			})
			aj:AddToggle("AutoServerHop", {
				Text = "Enable Auto Server Hop",
				Description = "Hops if no wanted rare eggs are in the server",
				Default = _F,
				Callback = function(ak)
					D.AutoServerHop = ak
				end,
			})
			aj:AddSlider("HopTimerMinutes", {
				Text = "Hop Timer (Minutes)",
				Default = 10,
				Min = 1,
				Max = 60,
				Decimals = 0,
				Callback = function(ak)
					D.HopTimerMinutes = _tn(ak) or 10
				end,
			})
			aj:AddToggle("HopTimerEnabled", {
				Text = "Server Hop Timer",
				Description = "Hops servers when the time's up",
				Default = _F,
				Callback = function(ak)
					if ak then
						local al = os.clock()
						X("HopTimerEnabled", 5.0, function()
							if (os.clock() - al) >= D.HopTimerMinutes * 60 then
								aa()
							end
						end)
					else
						D.HopTimerEnabled = _F
						I("HopTimerEnabled")
					end
				end,
			})
			aj:AddButton({ Text = "Server Hop Now", Callback = aa })
			aj:AddButton({
				Text = "Rejoin Same Spot",
				Description = "Rejoins and puts you back here",
				Callback = function()
					H("Rejoin", function()
						o:TeleportToPlaceInstance(game.PlaceId, game.JobId, x)
					end)
				end,
			})
		end
		y:OnUnload(function()
			for k in _pr(D) do
				if type(D[k]) == "boolean" then
					D[k] = _F
				end
			end
			for aj in _pr(E) do
				I(aj)
			end
			Y()
			local aj = L()
			if aj then
				aj.WalkSpeed = 16
			end
		end)
		local S =
			{ Unloaded = _F, Connections = E, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = D }
		local function aj(ak, al)
			if type(D) == "table" and D[ak] ~= nil then
				return D[ak]
			end
			local am = y and y.Flags or {}
			if am[ak] ~= nil then
				return am[ak]
			end
			local an = y and y.Options and y.Options[ak]
			if type(an) == "table" and an.Value ~= nil then
				return an.Value
			end
			return al
		end
		local ak = {
			CLEAN_SLUG = z,
			Library = y,
			Window = ac,
			Tabs = ab,
			S = S,
			safeCall = H,
			getFlag = aj,
			Players = j,
			ReplicatedStorage = l,
			RunService = m,
			TeleportService = o,
			HttpService = q,
			VirtualUser = u,
			LocalPlayer = x,
			RARITY_LIST = A,
			RARITY_RANK = B,
			RARITY_COLORS = C,
			State = D,
			Connections = E,
			WarnedTags = F,
			EggESPBucket = G,
			clearConnection = I,
			getCharacter = J,
			getRoot = K,
			getHumanoid = L,
			getSharedRemotes = M,
			findRemoteIn = N,
			findAnyRemote = O,
			callRemote = P,
			getLocalPlot = Q,
			findTreadmillPart = R,
			triggerPrompt = T,
			getFieldEggSnapshot = V,
			getFieldEggModels = W,
			startWorkerLoop = X,
			clearEggESP = Y,
			refreshEggESP = Z,
			hopServerNow = aa,
			MainCategory = ad,
			EggTab = ae,
			TreadmillTab = af,
			MiscCategory = ag,
			VisualTab = ah,
			ServerTab = ai,
		}
		do
			local al = (function()
				return function(am)
					local an = am.Library
					local ao = am.Window
					local ap = am.Tabs or {}
					local S = am.S or {}
					local aq = am.State or {}
					local ar = am.Connections or {}
					local as = am.Labels or {}
					local at = am.EggESPBucket or {}
					local au = am.CLEAN_SLUG or "Steal_An_Egg"
					local av = am.RARITY_LIST
						or { "Common", "Uncommon", "Rare", "SuperRare", "Epic", "Legendary", "Mythic", "Mythical" }
					local aw = am.RARITY_RANK
						or { Common = 1, Uncommon = 2, Rare = 3, SuperRare = 4, Epic = 5, Legendary = 6, Mythic = 7, Mythical = 8 }
					local ax = am.RARITY_COLORS
						or {
							Common = _cr(190, 190, 190),
							Uncommon = _cr(95, 220, 115),
							Rare = _cr(70, 160, 255),
							SuperRare = _cr(120, 110, 255),
							Epic = _cr(185, 85, 255),
							Legendary = _cr(255, 190, 50),
							Mythic = _cr(255, 70, 115),
							Mythical = _cr(255, 65, 180),
						}
					local ay = am.safeCall
						or function(az, fn, ...)
							local ok, aA = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:" .. _ts(au) .. "] " .. _ts(az) .. ": " .. _ts(aA))
							end
							return ok, aA
						end
					local az = am.getFlag
						or function(aA, aB)
							if type(aq) == "table" and aq[aA] ~= nil then
								return aq[aA]
							end
							local aC = an and an.Flags or {}
							if aC[aA] ~= nil then
								return aC[aA]
							end
							local aD = an and an.Options or {}
							local aE = aD[aA]
							if type(aE) == "table" and aE.Value ~= nil then
								return aE.Value
							end
							return aB
						end
					local aA = am.clearConnection
						or function(aB)
							local aC = ar[aB]
							if aC then
								if
									_tf(aC) == "RBXScriptConnection"
									or (type(aC) == "table" and type(aC.Disconnect) == "function")
								then
									_pc(function()
										aC:Disconnect()
									end)
								end
								ar[aB] = nil
							end
						end
					local function aB(aC)
						if not game or type(game.GetService) ~= "function" then
							return nil
						end
						local ok, aD = _pc(game.GetService, game, aC)
						if ok then
							return aD
						end
						return nil
					end
					local aC = am.Players or aB("Players")
					local aD = am.ReplicatedStorage or aB("ReplicatedStorage")
					local aE = am.RunService or aB("RunService")
					local aF = am.UserInputService or aB("UserInputService")
					local aG = am.TweenService or aB("TweenService")
					local aH = am.TeleportService or aB("TeleportService")
					local aI = am.HttpService or aB("HttpService")
					local aJ = am.VirtualUser or aB("VirtualUser")
					local aK = am.GuiService or aB("GuiService")
					local aL = am.LogService or aB("LogService")
					local aM = am.ScriptContext or aB("ScriptContext")
					local aN = am.ContentProvider or aB("ContentProvider")
					local aO = am.TextService or aB("TextService")
					local aP = am.CoreGui or aB("CoreGui")
					local aQ = am.StatsService or aB("Stats")
					local aR = am.MarketplaceService or aB("MarketplaceService")
					local aS = am.LocalPlayer or (aC and aC.LocalPlayer)
					local aT = am.getCharacter or function(aU)
						local p = aU or aS
						return p and p.Character or nil
					end
					local aU = am.getRoot
						or function(aV)
							local aW = aT(aV)
							return aW and aW:FindFirstChild("HumanoidRootPart") or nil
						end
					local aV = am.getHumanoid
						or function(aW)
							local aX = aT(aW)
							return aX and aX:FindFirstChildOfClass("Humanoid") or nil
						end
					local aW = am.getLocalPlot
						or function()
							local aX = workspace and workspace:FindFirstChild("Plots")
							if not aX or not aS then
								return nil
							end
							for _, aY in _ip(aX:GetChildren()) do
								local aZ = aY:GetAttribute("Owner")
									or aY:GetAttribute("OwnerUserId")
									or aY:GetAttribute("UserId")
								if aY.Name == aS.Name or aZ == aS.Name or aZ == aS.UserId then
									return aY
								end
								local a0 = aY:FindFirstChild("Owner")
								if a0 and a0:IsA("ValueBase") and (a0.Value == aS or a0.Value == aS.Name) then
									return aY
								end
							end
							return nil
						end
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					S.Hooks = S.Hooks or {}
					S.Remotes = S.Remotes or {}
					S.Data = S.Data or {}
					S.Framework = S.Framework or {}
					local aX = am.HooksExt or {}
					local aY = am.RemotesExt or {}
					local aZ = am.DataExt or {}
					local a0 = am.FrameworkExt or {}
					local a1 = am.Exec or {}
					am.HooksExt = aX
					am.Hooks = am.Hooks or aX
					am.RemotesExt = aY
					am.Remotes = am.Remotes or aY
					am.DataExt = aZ
					am.FrameworkExt = a0
					am.Exec = a1
					local a2
					local a3
					local a4
					local a5
					local a6
					local a7
					local a8
					local a9
					local a_
					local ba
					local bc
					local bd
					local be
					local bf
					local bh
					local bi
					local bj
					local bk
					do
						a2 = function()
							local gg = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(gg) == "function" then
								local ok, bl = _pc(gg)
								if ok and type(bl) == "table" then
									return bl
								end
							end
							return type(am.genv) == "table" and am.genv or nil
						end
						local bl = a2()
						a3 = function(bm)
							if type(a1) == "table" and _rg(a1, bm) ~= nil then
								return _rg(a1, bm)
							end
							if type(bl) == "table" then
								local gv = _rg(bl, bm)
								if gv ~= nil then
									return gv
								end
							end
							if type(_G) == "table" then
								local g = _rg(_G, bm)
								if g ~= nil then
									return g
								end
							end
							return nil
						end
						a4 = function(bm)
							local bn = (type(_G) == "table" and _rg(_G, "debug")) or debug
							if type(bn) == "table" then
								local dv = _rg(bn, bm)
								if dv ~= nil then
									return dv
								end
							end
							return a3(bm)
						end
						local bm = {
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
						for _, bn in _ip(bm) do
							if _rg(a1, bn) == nil then
								local bo = a3(bn)
								if bo ~= nil then
									a1[bn] = bo
								end
							end
						end
						if _rg(a1, "hookfunction") == nil then
							a1.hookfunction = _rg(a1, "replaceclosure") or _rg(a1, "detourfunction")
						end
						if _rg(a1, "cloneref") == nil then
							a1.cloneref = _rg(a1, "clonereference") or function(bn)
								return bn
							end
						end
						if _rg(a1, "newcclosure") == nil then
							a1.newcclosure = function(fn)
								return fn
							end
						end
						if _rg(a1, "checkcaller") == nil then
							a1.checkcaller = function()
								return _F
							end
						end
						if _rg(a1, "setthreadidentity") == nil then
							a1.setthreadidentity = _rg(a1, "setthreadcontext")
						end
						if _rg(a1, "queue_on_teleport") == nil then
							a1.queue_on_teleport = _rg(a1, "queueonteleport")
						end
						if _rg(a1, "setclipboard") == nil then
							a1.setclipboard = _rg(a1, "toclipboard")
						end
						if _rg(a1, "request") == nil then
							local bn = (type(_G) == "table" and _rg(_G, "syn"))
								or (type(bl) == "table" and _rg(bl, "syn"))
							a1.request = (type(bn) == "table" and _rg(bn, "request")) or _rg(a1, "http_request")
						end
						if _rg(a1, "getconstants") == nil then
							a1.getconstants = a4("getconstants")
						end
						if _rg(a1, "getupvalues") == nil then
							a1.getupvalues = a4("getupvalues")
						end
						if _rg(a1, "getinfo") == nil then
							a1.getinfo = a4("getinfo")
						end
						a5 = function(bn)
							if _tf(bn) ~= "Instance" then
								return bn
							end
							local fn = _rg(a1, "cloneref")
							if type(fn) == "function" then
								local ok, bo = _pc(fn, bn)
								if ok and _tf(bo) == "Instance" then
									return bo
								end
							end
							return bn
						end
						a6 = function(bn)
							if not game or type(game.GetService) ~= "function" then
								return nil
							end
							local ok, bo = _pc(game.GetService, game, bn)
							if ok and bo ~= nil then
								return a5(bo)
							end
							return nil
						end
						a7 = function()
							if type(os) == "table" and type(os.clock) == "function" then
								return os.clock()
							end
							if type(tick) == "function" then
								return tick()
							end
							return 0
						end
						S.Framework.NotifyQueue = S.Framework.NotifyQueue or {}
						S.Framework.NotifyBusy = _F
						a8 = function(bn, bo, bq, br)
							local bs = _ts(bn or "Katalyst")
							local bt = _ts(bo or "")
							local bu = "Info"
							local bw = 3
							if type(bq) == "number" then
								bw = bq
							elseif type(bq) == "string" and bq ~= "" then
								bu = bq
								if type(br) == "number" then
									bw = br
								end
							end
							if S.Framework.NotifyBusy then
								_tin(S.Framework.NotifyQueue, { Title = bs, Description = bt, Type = bu, Time = bw })
								return
							end
							if an and type(an.Notify) == "function" then
								S.Framework.NotifyBusy = _T
								_pc(function()
									an:Notify({ Title = bs, Description = bt, Type = bu, Time = bw })
								end)
								S.Framework.NotifyBusy = _F
								a9()
							end
						end
						a9 = function()
							if S.Framework.NotifyBusy or S.Unloaded then
								return
							end
							if #S.Framework.NotifyQueue == 0 then
								return
							end
							local bn = _trm(S.Framework.NotifyQueue, 1)
							if bn and an and type(an.Notify) == "function" and not an.Unloaded then
								S.Framework.NotifyBusy = _T
								_pc(function()
									an:Notify(bn)
								end)
								S.Framework.NotifyBusy = _F
							end
						end
						a_ = function(bn)
							if type(bn) ~= "string" or bn == "" then
								return _F
							end
							if not an or type(an.Options) ~= "table" then
								return _F
							end
							return an.Options[bn] == nil and (not an.Toggles or an.Toggles[bn] == nil)
						end
						ba = function(bn)
							if bn ~= nil then
								_tin(S.TempConnections, bn)
							end
							return bn
						end
						bc = function(bn)
							local bo = _rg(a1, "isfolder")
							local bq = _rg(a1, "makefolder")
							if type(bq) ~= "function" then
								return _F
							end
							local br = _F
							if type(bo) == "function" then
								local ok, bs = _pc(bo, bn)
								br = ok and bs == _T
							end
							if not br then
								_pc(bq, bn)
							end
							return _T
						end
						bd = function(bn)
							local bo = _rg(a1, "isfile")
							local bq = _rg(a1, "readfile")
							if type(bq) ~= "function" or not aI then
								return nil
							end
							if type(bo) == "function" then
								local br, bs = _pc(bo, bn)
								if not br or not bs then
									return nil
								end
							end
							local br, bs = _pc(bq, bn)
							if not br or type(bs) ~= "string" or bs == "" then
								return nil
							end
							local bt, bu = _pc(aI.JSONDecode, aI, bs)
							if bt and type(bu) == "table" then
								return bu
							end
							return nil
						end
						be = function(bn, bo)
							local bq = _rg(a1, "writefile")
							if type(bq) ~= "function" or not aI or type(bo) ~= "table" then
								return _F
							end
							local br, bs = _pc(aI.JSONEncode, aI, bo)
							if not br or type(bs) ~= "string" then
								return _F
							end
							local bt = _pc(bq, bn, bs)
							return bt
						end
						bf = function(bn)
							local bo = _rg(a1, "request")
							if type(bo) == "function" then
								local ok, bq = _pc(bo, bn)
								if ok and type(bq) == "table" then
									return bq
								end
							end
							if
								type(bn) == "table"
								and type(bn.Url) == "string"
								and (not bn.Method or bn.Method == "GET")
							then
								if game and type(game.HttpGet) == "function" then
									local bq, br = _pc(game.HttpGet, game, bn.Url)
									if bq and type(br) == "string" then
										return { Success = _T, StatusCode = 200, Body = br }
									end
								end
							end
							return nil
						end
						bh = function(bn)
							local bo = _ts(bn or "")
							if bo:lower():find("job") and bo == "job id" then
								bo = _ts(game and game.JobId or "")
							end
							local bq = _rg(a1, "setclipboard")
							if type(bq) ~= "function" then
								return _F
							end
							local ok = _pc(bq, bo)
							return ok == _T
						end
						bi = function()
							local bn = _rg(a1, "identifyexecutor") or _rg(a1, "getexecutorname")
							if type(bn) ~= "function" then
								return "Unknown Executor"
							end
							local ok, bo, bq = _pc(bn)
							if not ok or not bo then
								return "Unknown Executor"
							end
							local br = _ts(bo)
							if bq ~= nil and _ts(bq) ~= "" then
								return br .. " " .. _ts(bq)
							end
							return br
						end
						bj = function()
							local bn = {
								{ "writefile", _rg(a1, "writefile") },
								{ "readfile", _rg(a1, "readfile") },
								{ "isfile", _rg(a1, "isfile") },
								{ "makefolder", _rg(a1, "makefolder") },
								{ "delfile", _rg(a1, "delfile") },
								{ "listfiles", _rg(a1, "listfiles") },
								{ "getcustomasset", _rg(a1, "getcustomasset") },
								{ "loadstring", _rg(a1, "loadstring") },
								{ "hookmetamethod", _rg(a1, "hookmetamethod") },
								{ "getnamecallmethod", _rg(a1, "getnamecallmethod") },
								{ "newcclosure", _rg(a1, "newcclosure") },
								{ "checkcaller", _rg(a1, "checkcaller") },
								{ "getconnections", _rg(a1, "getconnections") },
								{ "cloneref", _rg(a1, "cloneref") },
								{ "gethui", _rg(a1, "gethui") },
								{ "setclipboard", _rg(a1, "setclipboard") },
								{ "setfpscap", _rg(a1, "setfpscap") },
								{ "request", _rg(a1, "request") },
							}
							local bo = 0
							local bq = {}
							for _, br in _ip(bn) do
								if type(br[2]) == "function" then
									bo += 1
								else
									bq[#bq + 1] = br[1]
								end
							end
							local br = _mf((bo / #bn) * 100)
							return { Executor = bi(), Supported = bo, Total = #bn, Percent = br, Missing = bq }
						end
						bk = function(bn)
							local s = _ts(bn or "")
							if #s <= 2 then
								return s
							end
							return s:sub(1, 2) .. string.rep("*", #s - 2)
						end
						S.Hooks.Installed = S.Hooks.Installed or {}
						S.Hooks.Originals = S.Hooks.Originals or {}
						S.Hooks.DisabledConnections = S.Hooks.DisabledConnections or {}
						S.Hooks.TrafficLog = S.Hooks.TrafficLog or {}
						S.Hooks.MaxTrafficLog = S.Hooks.MaxTrafficLog or 200
						S.Hooks.DetectedHooks = S.Hooks.DetectedHooks or {}
						S.Hooks.PendingEvents = S.Hooks.PendingEvents or {}
						S.Hooks.PromptCache = S.Hooks.PromptCache or nil
						S.Hooks.ChatBindable = S.Hooks.ChatBindable or nil
						S.Hooks.LastPongAt = S.Hooks.LastPongAt or 0
						S.Remotes.Cache = S.Remotes.Cache or {}
						S.Remotes.Wrapped = S.Remotes.Wrapped or {}
						S.Remotes.Modules = S.Remotes.Modules or {}
						S.Remotes.ModuleLoaded = S.Remotes.ModuleLoaded or {}
						S.Remotes.Controllers = S.Remotes.Controllers or {}
						S.Remotes.LoadedGameModules = S.Remotes.LoadedGameModules or {}
						S.Data.SessionStartedAt = S.Data.SessionStartedAt or a7()
						S.Data.PlotSlotCache = S.Data.PlotSlotCache or nil
						S.Data.SnapshotCache = S.Data.SnapshotCache or {}
						S.Data.ClaimCount = S.Data.ClaimCount or 0
						S.Data.SellPetCount = S.Data.SellPetCount or 0
						S.Data.SellEggCount = S.Data.SellEggCount or 0
						S.Data.EquipBestCount = S.Data.EquipBestCount or 0
						S.Data.UpgradeCount = S.Data.UpgradeCount or 0
						S.Framework.ServerCache = S.Framework.ServerCache or {}
						S.Framework.FavoriteFlags = S.Framework.FavoriteFlags or {}
						S.Framework.AnnouncementsSeen = S.Framework.AnnouncementsSeen or {}
						S.Framework.RateLimiters = S.Framework.RateLimiters or {}
						S.Framework.ChatHistory = S.Framework.ChatHistory or {}
						S.Framework.UserScripts = S.Framework.UserScripts or {}
						S.Framework.ESPEntries = S.Framework.ESPEntries or {}
						S.Framework.NoclipActive = S.Framework.NoclipActive == _T
						S.Framework.WalkSpeedActive = S.Framework.WalkSpeedActive == _T
						S.Framework.SitActive = S.Framework.SitActive == _T
						S.Framework.ThemePresets = S.Framework.ThemePresets or {}
						a1.GetGenvSafe = a2
						a1.Resolve = a3
						a1.ResolveDebug = a4
						a1.Cloneref = a5
						a1.GetService = a6
						a1.GetExecutorLabel = bi
						a1.ProbeCompatibility = bj
						a1.MaskApiKey = bk
					end
					do
						local bl = newproxy and newproxy(_F) or { __sentinel = "loading" }
						local bm = newproxy and newproxy(_F) or { __sentinel = "nil" }
						local bn = {
							AskFieldEggSnapshot = {
								"Shared/Remotes/EggWorld/AskFieldEggSnapshot",
								"Remotes/EggWorld/AskFieldEggSnapshot",
								"AskFieldEggSnapshot",
							},
							WriteAutoSell = {
								"Shared/Remotes/Haul/WriteAutoSell",
								"Remotes/Haul/WriteAutoSell",
								"WriteAutoSell",
							},
							AswdTseb = { "Shared/Remotes/Haul/AswdTseb", "Remotes/Haul/AswdTseb", "AswdTseb" },
							FtlChaa = { "Shared/Remotes/Treadmill/FtlChaa", "Remotes/Treadmill/FtlChaa", "FtlChaa" },
							AskBaseTierRaise = {
								"Shared/Remotes/Homestead/AskBaseTierRaise",
								"Remotes/Homestead/AskBaseTierRaise",
								"AskBaseTierRaise",
							},
							AskState = { "Shared/Remotes/Homestead/AskState", "Remotes/Homestead/AskState", "AskState" },
							AskWearLimit = {
								"Shared/Remotes/PenRoster/AskWearLimit",
								"Remotes/PenRoster/AskWearLimit",
								"AskWearLimit",
							},
							AskRedeemAll = { "Shared/Remotes/AskRedeemAll", "Remotes/AskRedeemAll", "AskRedeemAll" },
							RedeemPerk = { "Shared/Remotes/RedeemPerk", "Remotes/RedeemPerk", "RedeemPerk" },
							HatchEgg = { "Shared/Remotes/HatchEgg", "HatchEgg", "Hatch" },
							SellEgg = { "Shared/Remotes/SellEgg", "SellEgg" },
							SellPet = { "Shared/Remotes/SellPet", "SellPet" },
							EquipBest = { "Shared/Remotes/EquipBest", "EquipBest" },
							TreadmillUpgrade = { "Shared/Remotes/TreadmillUpgrade", "TreadmillUpgrade", "Upgrade" },
							Claim = { "Shared/Remotes/Claim", "Claim" },
						}
						local function bo(bq)
							if _tf(bq) ~= "Instance" then
								return _F
							end
							return bq:IsA("RemoteEvent")
								or bq:IsA("RemoteFunction")
								or bq:IsA("UnreliableRemoteEvent")
								or bq:IsA("BindableEvent")
								or bq:IsA("BindableFunction")
						end
						local function bq(br)
							if type(br) == "string" then
								br = { br }
							end
							if type(br) ~= "table" then
								return nil
							end
							local bs = {}
							if aD then
								_tin(bs, aD)
							end
							if workspace then
								_tin(bs, workspace)
							end
							if aS then
								local bt = aS:FindFirstChild("PlayerGui")
								if bt then
									_tin(bs, bt)
								end
								local bu = aS:FindFirstChild("PlayerScripts")
								if bu then
									_tin(bs, bu)
								end
							end
							for _, bt in _ip(br) do
								if type(bt) == "string" and bt ~= "" then
									for _, bu in _ip(bs) do
										local bw = bu
										for bx in string.gmatch(bt, "[^/]+") do
											if bw then
												bw = bw:FindFirstChild(bx)
											end
										end
										if bo(bw) then
											return bw
										end
									end
								end
							end
							for _, bt in _ip(br) do
								if type(bt) == "string" and bt ~= "" then
									local bu = bt:match("([^/]+)$")
									if bu and aD then
										local bw = aD:FindFirstChild(bu, _T)
										if bo(bw) then
											return bw
										end
									end
								end
							end
							return nil
						end
						local function br(bs, bt)
							if type(bs) == "string" and type(bt) == "function" then
								S.Remotes.Modules[bs] = bt
								S.Remotes.ModuleLoaded[bs] = nil
							end
						end
						local function bs(bt, bu)
							local bw = S.Remotes.ModuleLoaded[bt]
							if bw ~= nil then
								if bw == bl or bw == bm then
									return nil
								end
								return bw
							end
							local bx = S.Remotes.Modules[bt]
							if not bx then
								if type(bu) == "function" then
									return bu(bt)
								end
								local by = type(bt) == "string" and ('"' .. bt .. '"') or _ts(bt)
								error("Tried to require " .. by .. ", but no such module has been registered")
							end
							S.Remotes.ModuleLoaded[bt] = bl
							local ok, by = _pc(bx, bs, S.Remotes.ModuleLoaded, bt, S.Remotes.Modules)
							if not ok then
								S.Remotes.ModuleLoaded[bt] = nil
								error(by)
							end
							S.Remotes.ModuleLoaded[bt] = by ~= nil and by or bm
							return by
						end
						local function bt(bu, bw, bx)
							local by = bu or require
							local bz = _rg(a1, "setthreadidentity")
							local bA = _rg(a1, "getthreadidentity")
							local bB = _tn(bx) or 5
							local bC = type(bw) == "function" and bw or function(v)
								return v
							end
							return {
								require = function(...)
									local bD = table.pack(...)
									local bE = {}
									local bF = _F
									local bG = nil
									if type(bA) == "function" then
										local bH, bI = _pc(bA)
										if bH then
											bG = bI
										end
									end
									_tks(function()
										if type(bz) == "function" then
											_pc(bz, 2)
										end
										for i = 1, bD.n do
											local ok, bH = _pc(by, bC(bD[i]))
											if ok then
												bE[i] = bH
											end
										end
										if type(bz) == "function" and type(bG) == "number" then
											_pc(bz, bG)
										end
										bF = _T
									end)
									local bH = a7()
									while not bF do
										if a7() - bH < bB then
											_tkw()
										else
											break
										end
									end
									return table.unpack(bE, 1, bD.n)
								end,
								callback = function()
									return function(...)
										local bD = table.pack(...)
										return table.unpack(bD, 1, bD.n)
									end
								end,
							}
						end
						local function bu(bw, bx, by)
							if _tf(bw) ~= "Instance" then
								return nil
							end
							local bz = bw:FindFirstChild(bx)
							if not bz and type(bw.WaitForChild) == "function" then
								local bA, bB = _pc(bw.WaitForChild, bw, bx, _tn(by) or 2)
								if bA then
									bz = bB
								end
							end
							if not bz or not bz:IsA("ModuleScript") then
								return nil
							end
							local bA, bB = _pc(require, bz)
							if bA then
								return bB
							end
							local bC = bt(require, nil, 2)
							return bC.require(bz)
						end
						local function bw()
							local bx = S.Remotes.LoadedGameModules
							if not aD then
								return bx
							end
							local by = aD:FindFirstChild("Shared")
							local bz = aD:FindFirstChild("Data")
							local bA = aD:FindFirstChild("Client")
							if by then
								if not bx.Remotes then
									bx.Remotes = bu(by, "Remotes", 1.5)
								end
								if not bx.Save then
									bx.Save = bu(by, "Save", 1.5)
								end
								local bB = by:FindFirstChild("Util")
								if bB and not bx.SpeedUtil then
									for _, bC in _ip(bB:GetChildren()) do
										if bC:IsA("ModuleScript") then
											local bD, bE = _pc(require, bC)
											if
												bD
												and type(bE) == "table"
												and type(bE.SpeedPowerToWalkSpeed) == "function"
											then
												bx.SpeedUtil = bE
												break
											end
										end
									end
								end
							end
							if bz and not bx.Assets then
								bx.Assets = bu(bz, "Assets", 1.5)
								if bx.Assets then
									S.Data.AssetDirectory = bx.Assets
								end
							end
							if bA then
								for _, bB in _ip(bA:GetChildren()) do
									if bB:IsA("ModuleScript") and not bx[bB.Name] then
										local bC, bD = _pc(require, bB)
										if bC and type(bD) == "table" then
											bx[bB.Name] = bD
											if type(bD.ReadProjected) == "function" then
												bx.ProjectedSpeed = bD
											end
										end
									end
								end
							end
							return bx
						end
						local function bx()
							local by = S.Remotes.LoadedGameModules
							if type(by.Remotes) == "table" then
								return by.Remotes
							end
							if aD then
								local bz = aD:FindFirstChild("Shared")
								local bA = bz and bz:FindFirstChild("Remotes")
								if bA and bA:IsA("ModuleScript") then
									local ok, bB = _pc(require, bA)
									if ok and type(bB) == "table" then
										by.Remotes = bB
										return bB
									end
								end
							end
							return nil
						end
						local function by(bz)
							if type(bz) == "string" then
								local bA = S.Remotes.Cache[bz]
								if _tf(bA) == "Instance" and bA.Parent then
									return bA
								end
								local bB = bn[bz] or { bz }
								local bC = bq(bB)
								if bC then
									S.Remotes.Cache[bz] = bC
									return bC
								end
								if type(am.findAnyRemote) == "function" then
									local bD = am.findAnyRemote(bz)
									if bo(bD) then
										S.Remotes.Cache[bz] = bD
										return bD
									end
								end
								return nil
							elseif type(bz) == "table" then
								return bq(bz)
							end
							return nil
						end
						local function bz(bA, ...)
							if not bA or _tf(bA) ~= "Instance" then
								return _F, nil
							end
							local bB = table.pack(...)
							if bA:IsA("RemoteEvent") or bA:IsA("UnreliableRemoteEvent") then
								local ok, bC = _pc(function()
									bA:FireServer(table.unpack(bB, 1, bB.n))
								end)
								if not ok then
									return _F, bC
								end
								return _T, nil
							elseif bA:IsA("RemoteFunction") then
								local ok, bC = _pc(function()
									return table.pack(bA:InvokeServer(table.unpack(bB, 1, bB.n)))
								end)
								if not ok then
									return _F, bC
								end
								return _T, table.unpack(bC, 1, bC.n)
							elseif bA:IsA("BindableEvent") then
								local ok, bC = _pc(function()
									bA:Fire(table.unpack(bB, 1, bB.n))
								end)
								return ok, bC
							elseif bA:IsA("BindableFunction") then
								local ok, bC = _pc(function()
									return table.pack(bA:Invoke(table.unpack(bB, 1, bB.n)))
								end)
								if not ok then
									return _F, bC
								end
								return _T, table.unpack(bC, 1, bC.n)
							end
							return _F, nil
						end
						local function bA(bB, bC)
							if S.Remotes.Wrapped[bB] then
								return S.Remotes.Wrapped[bB]
							end
							if bC then
								bn[bB] = bC
							end
							local bD = { Name = bB, Calls = 0, LastCallAt = 0 }
							function bD:Resolve()
								return by(bB)
							end
							function bD:Fire(...)
								self.Calls += 1
								self.LastCallAt = a7()
								local bE = by(bB)
								if not bE then
									return nil
								end
								local bF = table.pack(bz(bE, ...))
								if not bF[1] then
									return nil
								end
								return table.unpack(bF, 2, bF.n)
							end
							function bD:TryFire(...)
								self.Calls += 1
								self.LastCallAt = a7()
								local bE = by(bB)
								if not bE then
									return _F, nil
								end
								return bz(bE, ...)
							end
							S.Remotes.Wrapped[bB] = bD
							return bD
						end
						local bB = {}
						for k, bC in _pr(bn) do
							bB[k] = bA(k, bC)
						end
						local function bC(bD, bE)
							local bF = bx()
							if type(bF) == "table" then
								local bG = _rg(bF, bD)
								if type(bG) == "table" and _rg(bG, bE) ~= nil then
									return _rg(bG, bE)
								end
								if _rg(bF, bE) ~= nil then
									return _rg(bF, bE)
								end
							end
							return by(bE)
						end
						local function bD(bE)
							if _tf(bE) ~= "Instance" then
								return _F
							end
							local cd = bE:IsA("ClickDetector") and bE or bE:FindFirstChildWhichIsA("ClickDetector", _T)
							if not cd then
								return _F
							end
							local bF = _rg(a1, "fireclickdetector")
							if type(bF) ~= "function" then
								return _F
							end
							return (_pc(bF, cd))
						end
						local function bE(bF)
							local bG = aU(aS)
							if not bG or _tf(bF) ~= "Instance" then
								return _F
							end
							local bH = bF:IsA("BasePart") and bF or bF:FindFirstChildWhichIsA("BasePart", _T)
							if not bH then
								return _F
							end
							local bI = _rg(a1, "firetouchinterest")
							if type(bI) ~= "function" then
								return _F
							end
							local bJ = _pc(bI, bG, bH, 0)
							_tkw()
							local bK = _pc(bI, bG, bH, 1)
							return bJ and bK
						end
						local function bF(bG)
							if _tf(bG) ~= "Instance" then
								return _F
							end
							local bH = bG:IsA("ProximityPrompt") and bG
								or bG:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not bH then
								return _F
							end
							local bI = _rg(a1, "fireproximityprompt")
							if type(bI) == "function" then
								local ok = _pc(bI, bH)
								if ok then
									return _T
								end
							end
							local bJ = _pc(function()
								bH:InputHoldBegin()
								_tkw(_mn(bH.HoldDuration or 0.1, 0.2))
								bH:InputHoldEnd()
							end)
							return bJ
						end
						local function bG(bH, bI)
							local bJ = a7()
							local bK = _tn(bH) or 1
							local bL = S.Hooks.PromptCache
							if type(bL) == "table" and (bJ - (bL.time or 0)) < bK and type(bL.list) == "table" then
								return bL.list
							end
							local bM = {}
							if workspace then
								for _, bN in _ip(workspace:GetDescendants()) do
									if bN:IsA("ProximityPrompt") then
										if type(bI) ~= "function" or bI(bN) then
											bM[#bM + 1] = bN
										end
									end
								end
							end
							S.Hooks.PromptCache = { time = bJ, list = bM }
							return bM
						end
						local function bH(bI)
							if _tf(bI) ~= "Instance" or not bI:IsA("ValueBase") then
								return nil
							end
							local ok, bJ = _pc(function()
								return bI.Value
							end)
							if not ok or bJ == nil then
								return nil
							end
							if _tf(bJ) == "Instance" then
								return bJ:GetFullName()
							end
							return _ts(bJ):sub(1, 80)
						end
						local function bI(bJ, bK)
							if _tf(bK) ~= "Instance" then
								return nil
							end
							local bL = {}
							for _, bM in _ip(bK:GetChildren()) do
								local v = bH(bM)
								if v ~= nil then
									bL[#bL + 1] = bM.Name .. "=" .. v
								end
							end
							if #bL > 0 then
								return _ts(bJ) .. ": " .. _tcc(bL, ", ")
							end
							return nil
						end
						local function bJ(bK, bL, bM)
							if _tf(bK) ~= "Instance" then
								return {}
							end
							local bN = {}
							local bO = 0
							local bP = _tn(bL) or 2400
							local bQ = _tn(bM) or 3
							local function bR(bS)
								if bO > bP then
									return _F
								end
								bO = bO + #bS + 1
								bN[#bN + 1] = bS
								return _T
							end
							local function bS(bT, bU)
								local bV = bT:GetChildren()
								if #bV > 80 then
									return bR(bT:GetFullName() .. ": " .. _ts(#bV) .. " things inside")
								end
								for _, bW in _ip(bV) do
									if bW:IsA("ModuleScript") then
										if not bR(bW:GetFullName() .. " (module)") then
											return _F
										end
									elseif bW:IsA("Folder") or bW:IsA("Configuration") then
										if bU < bQ then
											if not bS(bW, bU + 1) then
												return _F
											end
										end
									end
								end
								return _T
							end
							bS(bK, 0)
							return bN
						end
						local function bK()
							local bL = bC("EggWorld", "AskFieldEggSnapshot")
							if bL then
								local ok, bM = bz(bL)
								if ok and type(bM) == "table" and type(bM.Records) == "table" then
									S.Data.SnapshotCache = bM.Records
									return bM.Records
								end
							end
							if bB.AskFieldEggSnapshot then
								local ok, bM = bB.AskFieldEggSnapshot:TryFire()
								if ok and type(bM) == "table" and type(bM.Records) == "table" then
									S.Data.SnapshotCache = bM.Records
									return bM.Records
								end
							end
							return {}
						end
						local function bL(bM)
							local bN = type(bM) == "table" and bM or az("SellRarities", {})
							local bO = bC("Haul", "WriteAutoSell")
							if bO then
								local ok, bP = bz(bO, bN)
								return ok and bP ~= _F
							end
							if bB.WriteAutoSell then
								local ok, bP = bB.WriteAutoSell:TryFire(bN)
								return ok and bP ~= _F
							end
							return _F
						end
						local function bM()
							local bN = bC("Haul", "AswdTseb") or by("EquipBest")
							if bN then
								local ok, bO = bz(bN)
								if ok and (bO == _T or bO == nil) then
									S.Data.EquipBestCount += 1
									return _T
								end
								return _F
							end
							if bB.AswdTseb then
								local ok, bO = bB.AswdTseb:TryFire()
								if ok and (bO == _T or bO == nil) then
									S.Data.EquipBestCount += 1
									return _T
								end
							end
							return _F
						end
						local function bN()
							local bO = bC("Treadmill", "FtlChaa") or by("FtlChaa")
							if bO then
								local ok = bz(bO)
								return ok
							end
							if bB.FtlChaa then
								local ok = bB.FtlChaa:TryFire()
								return ok
							end
							return _F
						end
						local function bO()
							local bP = bC("Homestead", "AskState") or by("AskState")
							if bP then
								local ok, bQ = bz(bP)
								if ok and type(bQ) == "table" then
									return bQ
								end
							end
							return nil
						end
						local function bP()
							local bQ = 0
							local bR = bC("Homestead", "AskBaseTierRaise")
							if bR then
								local bS = bz(bR)
								if bS then
									bQ += 1
								end
							end
							local bS = bC("PenRoster", "AskWearLimit")
							if bS then
								local bT, bU = bz(bS)
								if bT and bU == _T then
									bQ += 1
								end
							end
							if bQ == 0 then
								local bT = by("TreadmillUpgrade")
								if bT then
									local bU = bz(bT)
									if bU then
										bQ += 1
									end
								end
							end
							S.Data.UpgradeCount += bQ
							return bQ
						end
						local function bQ()
							local bR = by("AskRedeemAll") or by("Claim")
							if bR then
								local ok, bS = bz(bR)
								if ok then
									local bT = type(bS) == "number" and bS or 1
									S.Data.ClaimCount += bT
									return bT
								end
							end
							return 0
						end
						aY.RARITY_LIST = av
						aY.RARITY_RANK = aw
						aY.RARITY_COLORS = ax
						aY.REMOTE_CANDIDATES = bn
						aY.Catalog = bB
						aY.IsRemoteInstance = bo
						aY.FindRemoteByPaths = bq
						aY.RegisterModule = br
						aY.Require = bs
						aY.CreateElevatedRequirer = bt
						aY.LoadGameModules = bw
						aY.ResolveRemotesTable = bx
						aY.ResolveRemote = by
						aY.ResolveNestedRemote = bC
						aY.InvokeInstance = bz
						aY.WrapRemote = bA
						aY.FireClickDetector = bD
						aY.FireTouchInterest = bE
						aY.FireProximityPrompt = bF
						aY.ScanProximityPromptsCached = bG
						aY.ReadValueBase = bH
						aY.SummarizeValueChildren = bI
						aY.ScanInstanceTree = bJ
						aY.DispatchFieldEggSnapshot = bK
						aY.DispatchWriteAutoSell = bL
						aY.DispatchEquipBest = bM
						aY.DispatchTreadmillStep = bN
						aY.DispatchHomesteadState = bO
						aY.DispatchBaseAndWearUpgrade = bP
						aY.DispatchRedeemAll = bQ
					end
					do
						local function bl(fn, bm, ...)
							if type(fn) ~= "function" then
								return _F, "invalid callback"
							end
							local bn = table.pack(...)
							local ok, bo = _pc(function()
								return fn(table.unpack(bn, 1, bn.n))
							end)
							if not ok then
								local bq = _ts(bo)
								if not bq:find("zero script stopped", 1, _T) then
									if type(bm) == "function" then
										_pc(bm, bq)
									end
								end
							end
							return ok, bo
						end
						local function bm()
							local bn = _rg(a1, "getconnections")
							if type(bn) ~= "function" or not aM then
								return 0
							end
							local bo = 0
							_pc(function()
								local bq = bn(aM.Error)
								if type(bq) ~= "table" then
									return
								end
								for _, br in _ip(bq) do
									if br then
										local bs = _pc(function()
											if type(br.Disable) == "function" then
												br:Disable()
											elseif type(br.Disconnect) == "function" then
												br:Disconnect()
											end
										end)
										if bs then
											bo += 1
											_tin(S.Hooks.DisabledConnections, br)
										end
									end
								end
							end)
							return bo
						end
						local function bn()
							for _, bo in _ip(S.Hooks.DisabledConnections) do
								_pc(function()
									if bo and type(bo.Enable) == "function" then
										bo:Enable()
									end
								end)
							end
							table.clear(S.Hooks.DisabledConnections)
						end
						local function bo(bq, br)
							if S.Hooks.Installed.LogWatcher then
								return S.Hooks.LogConn
							end
							if not aL or not aL.MessageOut then
								return nil
							end
							S.Hooks.Installed.LogWatcher = _T
							local bs = _ts(bq or "Zero")
							local bt = aL.MessageOut:Connect(function(bu, bw)
								if S.Unloaded then
									return
								end
								if bw == Enum.MessageType.MessageError then
									local bx = _ts(bu or "")
									if bx:find(bs, 1, _T) and not bx:find("zero script stopped", 1, _T) then
										if type(br) == "function" then
											_pc(br, bx)
										end
									end
								end
							end)
							S.Hooks.LogConn = ba(bt)
							return bt
						end
						local function bq(br, bs, bt)
							local bu = S.Hooks.TrafficLog
							bu[#bu + 1] = { t = a7(), remote = _ts(br), method = _ts(bs), argc = bt and bt.n or 0 }
							local bw = _tn(S.Hooks.MaxTrafficLog) or 200
							while #bu > bw do
								_trm(bu, 1)
							end
						end
						local function br()
							if S.Hooks.Installed.Namecall or aq.HookInstalled then
								aq.HookInstalled = _T
								return _T
							end
							local bs = _rg(a1, "hookmetamethod")
							local bt = _rg(a1, "getnamecallmethod")
							local bu = _rg(a1, "newcclosure")
							local bw = _rg(a1, "checkcaller")
							if type(bs) ~= "function" or type(bt) ~= "function" then
								return _F
							end
							aq.HookInstalled = _T
							S.Hooks.Installed.Namecall = _T
							local ok = ay("InstallNamecallHooks", function()
								local bx
								local by = bu(function(self, ...)
									local bz = _ts(bt() or "")
									local bA = az("AntiKick", _T)
									if bA and not S.Unloaded and not (an and an.Unloaded) then
										if aS and self == aS and not bw() and bz:lower() == "kick" then
											a8("Server", "Blocked a kick attempt", "Info", 3)
											return nil
										end
									end
									if not S.Unloaded and _tf(self) == "Instance" then
										if
											(bz == "FireServer" or bz == "InvokeServer")
											and (
												self:IsA("RemoteEvent")
												or self:IsA("RemoteFunction")
												or self:IsA("UnreliableRemoteEvent")
											)
										then
											local bB = table.pack(...)
											bq(self.Name, bz, bB)
											S.Hooks.LastPacketAt = a7()
										end
									end
									return bx(self, ...)
								end)
								bx = bs(game, "__namecall", by)
								S.Hooks.Originals.Namecall = bx
							end)
							return ok
						end
						local function bs()
							local bt = _rg(a1, "filtergc")
							local bu = _rg(a1, "getupvalues")
							if type(bt) ~= "function" then
								S.Hooks.FilterGCBypassStatus = "unavailable"
								return _F, 0
							end
							local bw, bx = _pc(bt, "function", { Constants = { "gmatch", "GetFullName" } }, _T)
							if not bw or type(bx) ~= "function" then
								S.Hooks.FilterGCBypassStatus = "Bypassed"
								return _T, 0
							end
							local by = 0
							if type(bu) == "function" then
								local bz, bA = _pc(bu, bx)
								if bz and type(bA) == "table" then
									for _ in _pr(bA) do
										by += 1
									end
								end
							end
							S.Hooks.DetectedHooks.FilterGCTarget = bx
							S.Hooks.FilterGCBypassStatus = by == 0 and "Bypassed" or "Detected"
							return by == 0, by
						end
						local function bt()
							local bu = { Controllers = {}, Configs = {}, Tables = 0 }
							local bw = _rg(a1, "getgc")
							if type(bw) ~= "function" then
								return bu
							end
							local ok, bx = _pc(bw, _T)
							if not ok or type(bx) ~= "table" then
								return bu
							end
							for _, by in _ip(bx) do
								if type(by) == "table" then
									bu.Tables += 1
									local bz, bA = _pc(rawget, by, "SpeedPowerToWalkSpeed")
									if bz and type(bA) == "function" then
										bu.Configs.SpeedUtil = by
										S.Remotes.LoadedGameModules.SpeedUtil = by
									end
									local bB, bC = _pc(rawget, by, "ReadProjected")
									if bB and type(bC) == "function" then
										bu.Configs.ProjectedSpeed = by
										S.Remotes.LoadedGameModules.ProjectedSpeed = by
									end
									local bD, bE = _pc(rawget, by, "Directory")
									if bD and type(bE) == "table" then
										bu.Configs.Assets = by
										S.Data.AssetDirectory = by
									end
									local bF, bG = _pc(rawget, by, "OwnersBySlot")
									if bF and type(bG) == "table" then
										bu.Controllers.HomesteadState = by
										S.Data.LastHomesteadState = by
									end
								end
							end
							return bu
						end
						local function bu(bw)
							if type(bw) ~= "string" or S.Unloaded then
								return
							end
							if bw == "pong" then
								S.Hooks.LastPongAt = tick and tick() or a7()
								return
							end
							local bx = _smt(bw, "^(%d+)::")
							if bx then
								local by = _tn(bx)
								local bz = by and S.Hooks.PendingEvents[by]
								if bz and _tf(bz) == "Instance" and bz:IsA("BindableEvent") then
									local bA = bw:gsub("^%d+::", "")
									_pc(function()
										bz:Fire(bA)
										bz:Destroy()
									end)
									S.Hooks.PendingEvents[by] = nil
									return
								end
							end
							local by = S.Hooks.ChatBindable
							if by and _tf(by) == "Instance" and by:IsA("BindableEvent") then
								_pc(function()
									by:Fire(bw)
								end)
							end
						end
						local function bw()
							if S.Hooks.Installed.Chatted then
								return _T
							end
							if not aS or not aS.Chatted then
								return _F
							end
							S.Hooks.Installed.Chatted = _T
							if not S.Hooks.ChatBindable then
								S.Hooks.ChatBindable = _iw("BindableEvent")
							end
							local bx = aS.Chatted:Connect(function(by)
								ay("ChattedDispatch", bu, by)
							end)
							S.Hooks.ChattedConn = ba(bx)
							return _T
						end
						local function bx()
							if S.Hooks.Installed.MenuTeleport then
								return _T
							end
							S.Hooks.Installed.MenuTeleport = _T
							local function by()
								if S.Unloaded then
									return
								end
								if S.Framework.SaveLayoutFn then
									_pc(S.Framework.SaveLayoutFn)
								end
								if an and type(an.ClosePopup) == "function" then
									_pc(function()
										an:ClosePopup()
									end)
								end
							end
							if aK and aK.MenuOpened then
								local bz, bA = _pc(function()
									return aK.MenuOpened:Connect(by)
								end)
								if bz and bA then
									ba(bA)
								end
							end
							if aS and aS.OnTeleport then
								local bz, bA = _pc(function()
									return aS.OnTeleport:Connect(by)
								end)
								if bz and bA then
									ba(bA)
								end
							end
							if aC and aC.PlayerRemoving then
								local bz, bA = _pc(function()
									return aC.PlayerRemoving:Connect(function(bB)
										if bB == aS then
											by()
										end
									end)
								end)
								if bz and bA then
									ba(bA)
								end
							end
							return _T
						end
						local function by(bz)
							if not aS then
								return _F
							end
							local bA = aS:FindFirstChild("PlayerGui")
							local bB = bA and bA:FindFirstChild("Game")
							local bC = bB and bB:FindFirstChild("Plots")
							local bD = bC and bC:FindFirstChild("TreadmillStaticController")
							if bD and bD:IsA("LocalScript") then
								bD.Disabled = bz == _T
								S.Hooks.TreadmillControllerDisabled = bz == _T
								return _T
							end
							return _F
						end
						local function bz()
							S.Unloaded = _T
							local bA = a2()
							local bB = "KatalystHub_Unload_" .. au
							if type(bA) == "table" and _rg(bA, bB) ~= nil then
								bA[bB] = nil
							end
							if type(aq) == "table" then
								for k, v in _pr(aq) do
									if type(v) == "boolean" then
										aq[k] = _F
									end
								end
							end
							for bC in _pr(ar) do
								aA(bC)
							end
							for _, bC in _ip(S.TempConnections) do
								_pc(function()
									if bC and type(bC.Disconnect) == "function" then
										bC:Disconnect()
									end
								end)
							end
							table.clear(S.TempConnections)
							for bC, ev in _pr(S.Hooks.PendingEvents) do
								if _tf(ev) == "Instance" then
									_pc(function()
										ev:Destroy()
									end)
								end
								S.Hooks.PendingEvents[bC] = nil
							end
							if S.Hooks.ChatBindable and _tf(S.Hooks.ChatBindable) == "Instance" then
								_pc(function()
									S.Hooks.ChatBindable:Destroy()
								end)
								S.Hooks.ChatBindable = nil
							end
							bn()
							by(_F)
							if type(am.clearEggESP) == "function" then
								_pc(am.clearEggESP)
							end
							local bC = aV(aS)
							if bC then
								_pc(function()
									bC.WalkSpeed = aq.OrigWalkSpeed or 16
									bC.Sit = _F
								end)
								aq.OrigWalkSpeed = nil
							end
							S.Framework.NoclipActive = _F
							S.Framework.WalkSpeedActive = _F
							S.Framework.SitActive = _F
						end
						aX.RunProtected = bl
						aX.DisableErrorConnections = bm
						aX.RestoreErrorConnections = bn
						aX.InstallLogWatcher = bo
						aX.RecordRemoteTraffic = bq
						aX.InstallNamecallHooks = br
						aX.CheckFilterGCBypass = bs
						aX.ScanGCForEggSystems = bt
						aX.HandleChattedPayload = bu
						aX.InstallChattedDispatcher = bw
						aX.InstallMenuAndTeleportGuards = bx
						aX.SetTreadmillControllerDisabled = by
						aX.UnloadAllHooks = bz
					end
					do
						local function bl()
							local bm = S.Remotes.LoadedGameModules
							local bn = bm.Save
							if not bn and aD then
								aY.LoadGameModules()
								bn = bm.Save
							end
							if type(bn) == "table" and type(bn.Get) == "function" then
								local ok, bo = _pc(bn.Get, bn)
								if ok and type(bo) == "table" then
									return bo
								end
								ok, bo = _pc(bn.Get)
								if ok and type(bo) == "table" then
									return bo
								end
							end
							return nil
						end
						local function bm(bn)
							if type(bn) ~= "table" then
								return nil
							end
							local bo = nil
							if type(bn.AssetCategory) == "string" and bn.AssetCategory ~= "" then
								bo = bn.AssetCategory
							elseif type(bn.Category) == "string" and bn.Category ~= "" then
								bo = bn.Category
							end
							if not bo then
								return nil
							end
							local bq = S.Data.AssetDirectory or S.Remotes.LoadedGameModules.Assets
							if not bq then
								aY.LoadGameModules()
								bq = S.Data.AssetDirectory or S.Remotes.LoadedGameModules.Assets
							end
							if type(bq) ~= "table" then
								return nil
							end
							local br = bq.Directory or bq.Assets or bq
							if type(br) ~= "table" then
								return nil
							end
							local bs = br[bo]
							if type(bs) ~= "table" then
								return nil
							end
							local bt = bs.Rarity
							if type(bt) == "table" and bt._id ~= nil then
								return bt._id
							end
							return bt
						end
						local function bn()
							local bo = nil
							local bq = bl()
							if type(bq) == "table" and type(bq.SpeedPower) == "number" then
								bo = bq.SpeedPower
							end
							if bo == nil then
								local br = S.Remotes.LoadedGameModules.ProjectedSpeed
								if type(br) == "table" and type(br.ReadProjected) == "function" then
									local ok, bs = _pc(br.ReadProjected)
									if ok and type(bs) == "number" then
										bo = bs
									end
								end
							end
							if bo == nil and aS then
								local br = aS:GetAttribute("SpeedPower")
								if type(br) == "number" then
									bo = br
								end
							end
							return bo
						end
						local function bo()
							local bq = bn()
							local br = S.Remotes.LoadedGameModules.SpeedUtil
							if type(br) == "table" and bq ~= nil and type(br.SpeedPowerToWalkSpeed) == "function" then
								local ok, ws = _pc(br.SpeedPowerToWalkSpeed, bq)
								if ok and type(ws) == "number" then
									return _mx(16, ws)
								end
							end
							local bs = aV(aS)
							if bs then
								return bs.WalkSpeed
							end
							return 16
						end
						local function bq(br)
							if not br and S.Data.PlotSlotCache ~= nil then
								return S.Data.PlotSlotCache
							end
							local bs = aY.DispatchHomesteadState()
							if type(bs) == "table" and type(bs.OwnersBySlot) == "table" and aS then
								local bt = _ts(aS.UserId)
								for bu, bw in _pr(bs.OwnersBySlot) do
									if _ts(bw) == bt then
										S.Data.PlotSlotCache = _ts(bu)
										return S.Data.PlotSlotCache
									end
								end
							end
							local bt = aW()
							if bt then
								S.Data.PlotSlotCache = bt.Name
								return S.Data.PlotSlotCache
							end
							return nil
						end
						local function br()
							local bs = aW()
							local bt = { Plot = bs, Bottom = nil, Upgrade = nil, Center = nil }
							if bs then
								local bu = bs:FindFirstChild("TreadmillBottom")
								if bu and bu:IsA("BasePart") then
									bt.Bottom = bu
								end
								local bw = bs:FindFirstChild("TreadmillUpgrade")
								if bw then
									bt.Upgrade = bw:IsA("BasePart") and bw or bw:FindFirstChildWhichIsA("BasePart", _T)
								end
								local bx = bs:FindFirstChild("CenterPoint")
								if bx and bx:IsA("BasePart") then
									bt.Center = bx
								end
							end
							if not bt.Bottom and workspace then
								for _, bu in _ip(workspace:GetDescendants()) do
									if bu.Name == "TreadmillBottom" and bu:IsA("BasePart") then
										bt.Bottom = bu
										break
									end
								end
							end
							return bt
						end
						local function bs(bt, bu)
							local bw = aw[bu or az("RareTier", "Mythic")] or 5
							local bx = type(bt) == "table" and bt or az("WantedEggRarities", {})
							local by = aU(aS)
							local bz = by and by.Position or nil
							local bA = aY.DispatchFieldEggSnapshot()
							local bB = {}
							local bC = {}
							if type(am.getFieldEggModels) == "function" then
								bC = am.getFieldEggModels()
							elseif workspace then
								local bD = aT(aS)
								for _, bE in _ip(workspace:GetDescendants()) do
									if
										(bE:IsA("Model") or bE:IsA("BasePart"))
										and (
											bE:GetAttribute("Rarity") ~= nil
											or bE:GetAttribute("Weight") ~= nil
											or bE.Name:lower():find("egg")
										)
									then
										if not bD or not bE:IsDescendantOf(bD) then
											bC[#bC + 1] = bE
										end
									end
								end
							end
							for _, bD in _ip(bC) do
								local bE = _ts(bD:GetAttribute("Rarity") or "Common")
								local bF = aw[bE] or 0
								local bG = _tn(bD:GetAttribute("Weight")) or 0
								local bH = bD:IsA("BasePart") and bD
									or (bD.PrimaryPart or bD:FindFirstChildWhichIsA("BasePart", _T))
								local bI = bD:FindFirstChildWhichIsA("ProximityPrompt", _T)
								local bJ = (bz and bH) and (bH.Position - bz).Magnitude or math.huge
								local bK = (bx[bE] == _T) or (bF >= bw)
								bB[#bB + 1] = {
									Instance = bD,
									Name = bD.Name,
									Rarity = bE,
									Rank = bF,
									Weight = bG,
									Part = bH,
									Prompt = bI,
									Distance = bJ,
									Wanted = bK,
								}
							end
							table.sort(bB, function(a, b)
								if a.Rank ~= b.Rank then
									return a.Rank > b.Rank
								end
								return a.Distance < b.Distance
							end)
							return bB, bA
						end
						local function bt(bu)
							local bw = {}
							if not aC then
								return bw
							end
							for _, bx in _ip(aC:GetPlayers()) do
								if not bu or bx ~= aS then
									local by = ""
									if bx.DisplayName ~= bx.Name then
										by = " (@" .. bx.Name .. ")"
									end
									bw[#bw + 1] = _ts(bx.DisplayName) .. by
								end
							end
							table.sort(bw)
							return bw
						end
						local function bu(bw)
							if _tf(bw) ~= "Instance" then
								return _ts(bw)
							end
							local bx = {}
							local by = bw
							while by and by ~= game do
								_tin(bx, 1, by.Name)
								by = by.Parent
							end
							return _tcc(bx, ".")
						end
						local function bw(bx)
							local by = _tf(bx)
							if by == "Instance" then
								return bu(bx)
							elseif by == "function" then
								return "a function"
							elseif by == "string" then
								return '"' .. _ts(bx):sub(1, 80) .. '"'
							end
							return _ts(bx):sub(1, 60)
						end
						local function bx()
							local by = _mx(0, _mf(a7() - (S.Data.SessionStartedAt or a7())))
							local bz = _mf(workspace and workspace.DistributedGameTime or 0)
							local bA = aC and #aC:GetPlayers() or 0
							local bB = aC and aC.MaxPlayers or 0
							return {
								UptimeSeconds = by,
								ServerAgeSeconds = bz,
								PlayerCount = bA,
								MaxPlayers = bB,
								TrafficPackets = #S.Hooks.TrafficLog,
								ClaimCount = S.Data.ClaimCount or 0,
								SellEggCount = S.Data.SellEggCount or 0,
								SellPetCount = S.Data.SellPetCount or 0,
								EquipBestCount = S.Data.EquipBestCount or 0,
								UpgradeCount = S.Data.UpgradeCount or 0,
								SpeedPower = bn(),
								ResolvedWalkSpeed = bo(),
								OwnedSlot = S.Data.PlotSlotCache,
							}
						end
						aZ.ReadSaveData = bl
						aZ.LookupAssetRarity = bm
						aZ.ReadSpeedPower = bn
						aZ.GetResolvedWalkSpeed = bo
						aZ.GetOwnedPlotSlotId = bq
						aZ.GetTreadmillParts = br
						aZ.GetScoredFieldEggs = bs
						aZ.GetFormattedPlayerRoster = bt
						aZ.GetInstancePathString = bu
						aZ.FormatInspectorValue = bw
						aZ.GetSessionTelemetry = bx
					end
					do
						local function bl(bm)
							local bn = _tf(bm)
							if bn == "Vector3" then
								return bm
							elseif bn == "CFrame" then
								return bm.Position
							elseif bn ~= "Instance" then
								return nil
							end
							local bo = bm
							if bo:IsA("Player") then
								bo = bo.Character
							end
							if not bo then
								return nil
							end
							if bo:IsA("BasePart") then
								return bo.Position
							elseif bo:IsA("Model") then
								local bq, cf = _pc(bo.GetPivot, bo)
								if bq and _tf(cf) == "CFrame" then
									return cf.Position
								end
								return nil
							elseif bo:IsA("Attachment") then
								return bo.WorldPosition
							end
							local bp = bo:FindFirstChildWhichIsA("BasePart", _T)
							return bp and bp.Position or nil
						end
						local function bm(bn, bo)
							local bq = aU(aS)
							local br = bl(bn)
							if not bq or not br then
								return _F
							end
							local bs = _tf(bo) == "Vector3" and bo or _vn(0, 3, 0)
							local bt = bq.CFrame.Rotation
							bq.CFrame = _cf(br + bs) * bt
							bq.AssemblyLinearVelocity = _V3.zero
							return _T
						end
						local function bn(bo, bq, br)
							local bs = aU(aS)
							local bt = bl(bo)
							if not bs or not bt then
								return nil
							end
							local bu = _mx(10, _tn(bq) or 80)
							local bw = bs.Position
							local bx = (bt - bw).Magnitude
							local by = _mx(0.05, bx / bu)
							local bz = a7()
							local bA
							bA = aE.Heartbeat:Connect(function()
								if S.Unloaded or not bs or not bs.Parent then
									if bA then
										bA:Disconnect()
									end
									return
								end
								local bB = _mn(1, (a7() - bz) / by)
								local bC = bs.CFrame.Rotation
								bs.CFrame = _cf(bw:Lerp(bt, bB)) * bC
								bs.AssemblyLinearVelocity = _V3.zero
								if bB >= 1 then
									bA:Disconnect()
									if type(br) == "function" then
										_pc(br)
									end
								end
							end)
							return ba(bA)
						end
						local function bo(bq, br)
							if type(bq) ~= "function" then
								return _T
							end
							local bs = a7()
							local bt = _tn(br) or 20
							while _T do
								if S.Unloaded then
									return not bq()
								end
								if (a7() - bs) >= bt then
									return not bq()
								end
								if bq() then
									_tkw(0.15)
								else
									return _T
								end
							end
						end
						local function bq(br, bs)
							if not workspace or _tf(br) ~= "Vector3" then
								return nil
							end
							local bt = _RP.new()
							bt.FilterType = Enum.RaycastFilterType.Exclude
							bt.FilterDescendantsInstances = type(bs) == "table" and bs or {}
							local bu = workspace:Raycast(_vn(br.X, br.Y + 30, br.Z), _vn(0, -500, 0), bt)
							if bu then
								return bu.Position.Y + 3
							end
							return nil
						end
						local function br(bs, bt)
							if _tf(bs) ~= "Instance" or not bs:IsA("BasePart") then
								return nil
							end
							if _tf(bt) == "Instance" and bt:IsA("BasePart") then
								return bt.CFrame:PointToObjectSpace(bs.Position)
							end
							return bs.Position
						end
						local function bs(bt)
							local bu = _mc(_tn(bt) or 1, 0.1, 5)
							local bw = aT(aS)
							if not bw then
								return _F, "no character"
							end
							local bx = _F
							for _, by in _ip({ "BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale" }) do
								local nv = bw:FindFirstChild(by)
								if nv and nv:IsA("NumberValue") then
									nv.Value = bu
									bx = _T
								end
							end
							if not bx then
								return _F, "no scale (R6 avatar)"
							end
							return _T, bu
						end
						local function bt()
							local bu = az("WalkSpeedToggle", _F) or aq.WalkSpeedEnabled
							if bu then
								local bw = aV(aS)
								if bw then
									if aq.OrigWalkSpeed == nil then
										aq.OrigWalkSpeed = bw.WalkSpeed
									end
									local bx = _tn(az("WalkSpeedValue", aq.WalkSpeed or 32)) or 32
									if bw.WalkSpeed ~= bx then
										bw.WalkSpeed = bx
									end
									S.Framework.WalkSpeedActive = _T
								end
							elseif S.Framework.WalkSpeedActive then
								S.Framework.WalkSpeedActive = _F
								local bw = aV(aS)
								if bw then
									bw.WalkSpeed = aq.OrigWalkSpeed or 16
								end
								aq.OrigWalkSpeed = nil
							end
						end
						local function bu()
							local bw = az("Noclip", _F) or aq.Noclip
							if bw then
								S.Framework.NoclipActive = _T
								local bx = aT(aS)
								if bx then
									for _, by in _ip(bx:GetDescendants()) do
										if by:IsA("BasePart") and by.CanCollide then
											by.CanCollide = _F
										end
									end
								end
							elseif S.Framework.NoclipActive then
								S.Framework.NoclipActive = _F
							end
						end
						local function bw()
							local bx = az("SitToggle", _F) or aq.Sit
							if bx then
								S.Framework.SitActive = _T
								local by = aV(aS)
								if by and not by.Sit then
									by.Sit = _T
								end
							elseif S.Framework.SitActive then
								S.Framework.SitActive = _F
								local by = aV(aS)
								if by and by.Sit then
									by.Sit = _F
								end
							end
						end
						local function bx()
							for by, bz in _pr(S.Framework.ESPEntries) do
								if type(bz) == "table" then
									if _tf(bz.hl) == "Instance" then
										_pc(function()
											bz.hl:Destroy()
										end)
									end
									if _tf(bz.bb) == "Instance" then
										_pc(function()
											bz.bb:Destroy()
										end)
									end
								end
								S.Framework.ESPEntries[by] = nil
							end
						end
						local function by(bz, bA)
							if _tf(bz) ~= "Instance" or not bz.Parent then
								return nil
							end
							bA = type(bA) == "table" and bA or {}
							local bB = _tf(bA.color) == "Color3" and bA.color or _cr(255, 80, 80)
							local bC = bz:IsA("BasePart") and bz
								or (bz:IsA("Model") and bz.PrimaryPart)
								or bz:FindFirstChildWhichIsA("BasePart", _T)
							if not bC then
								return nil
							end
							local bD = S.Framework.ESPEntries[bz]
							if bD then
								bD.part = bC
								bD.text = bA.text or bD.text
								return bD
							end
							local hl = _iw("Highlight")
							hl.Name = "_ZeroExtHL"
							hl.FillColor = bB
							hl.OutlineColor = bB
							hl.FillTransparency = 0.65
							hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
							hl.Parent = bz
							local bb = _iw("BillboardGui")
							bb.Name = "_ZeroExtBB"
							bb.Size = _uo(160, 32)
							bb.StudsOffset = _vn(0, 2.5, 0)
							bb.AlwaysOnTop = _T
							bb.Parent = bC
							local bE = _iw("TextLabel")
							bE.Size = _us(1, 1)
							bE.BackgroundTransparency = 1
							bE.Font = Enum.Font.GothamBold
							bE.TextSize = 12
							bE.TextColor3 = bB
							bE.TextStrokeTransparency = 0.25
							bE.Text = type(bA.text) == "string" and bA.text or bz.Name
							bE.Parent = bb
							local bF = { hl = hl, bb = bb, txt = bE, part = bC, text = bA.text or bz.Name }
							S.Framework.ESPEntries[bz] = bF
							return bF
						end
						local function bz()
							if next(S.Framework.ESPEntries) == nil then
								return
							end
							local bA = aU(aS)
							for bB, bC in _pr(S.Framework.ESPEntries) do
								if _tf(bB) ~= "Instance" or not bB.Parent then
									if _tf(bC.hl) == "Instance" then
										_pc(function()
											bC.hl:Destroy()
										end)
									end
									if _tf(bC.bb) == "Instance" then
										_pc(function()
											bC.bb:Destroy()
										end)
									end
									S.Framework.ESPEntries[bB] = nil
								elseif bC.txt then
									local bD = bC.text
									if type(bD) == "function" then
										local bE, bF = _pc(bD, bB)
										bD = bE and bF and _ts(bF) or bB.Name
									else
										bD = _ts(bD or bB.Name)
									end
									if bA and bC.part and bC.part.Parent then
										local bE = _mf((bC.part.Position - bA.Position).Magnitude)
										bC.txt.Text = bD .. "  " .. _ts(bE) .. "m"
									else
										bC.txt.Text = bD
									end
								end
							end
						end
						local function bA()
							if not aI or not game then
								return {}
							end
							local bB = _ts(az("HopTo", aq.HopMode or "Random"))
							local bC = bB == "Smallest" and "Asc" or "Desc"
							local bD = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								bC
							)
							local bE = bf({ Url = bD, Method = "GET" })
							if not bE or type(bE.Body) ~= "string" then
								return {}
							end
							local bF, bG = _pc(aI.JSONDecode, aI, bE.Body)
							if not bF or type(bG) ~= "table" or type(bG.data) ~= "table" then
								return {}
							end
							local bH = {}
							for _, bI in _ip(bG.data) do
								if
									type(bI) == "table"
									and bI.id
									and bI.id ~= game.JobId
									and (bI.playing or 0) < (bI.maxPlayers or 100)
								then
									bH[#bH + 1] = {
										id = _ts(bI.id),
										playing = _tn(bI.playing) or 0,
										maxPlayers = _tn(bI.maxPlayers) or 100,
										ping = _tn(bI.ping) or 999,
										label = _sf(
											"#%d  %d/%d players  %dms",
											#bH + 1,
											_tn(bI.playing) or 0,
											_tn(bI.maxPlayers) or 100,
											_tn(bI.ping) or 0
										),
									}
								end
							end
							if bB == "Lowest Ping" then
								table.sort(bH, function(a, b)
									return a.ping < b.ping
								end)
							elseif bB == "Fullest" then
								table.sort(bH, function(a, b)
									return a.playing > b.playing
								end)
							elseif bB == "Smallest" then
								table.sort(bH, function(a, b)
									return a.playing < b.playing
								end)
							end
							S.Framework.ServerCache = bH
							return bH
						end
						local function bB(bC)
							local bD = bA()
							if #bD == 0 then
								a8("Server Hop", "No other open server found", "Error", 4)
								return _F
							end
							local bE = _ts(bC or az("HopTo", aq.HopMode or "Random"))
							local bF = bD[1]
							if bE == "Random" and #bD > 1 then
								bF = bD[math.random(1, #bD)]
							end
							a8("Server Hop", _sf("Hopping to a server with %d players", bF.playing), "Info", 3)
							local bG = _pc(function()
								aH:TeleportToPlaceInstance(game.PlaceId, bF.id, aS)
							end)
							if not bG then
								a8("Server Hop", "Teleport failed", "Error", 4)
							end
							return bG
						end
						local function bC(bD)
							local bE = _ts(bD or "")
							local bF = bE:match("gameInstanceId=([%x%-]+)")
							if not bF then
								bF = bE:match("^%s*(%x+%-%x+%-%x+%-%x+%-%x+)%s*$")
							end
							if not bF then
								return nil, nil
							end
							local bG = _tn(bE:match("placeId=(%d+)")) or (game and game.PlaceId) or 0
							return bG, bF
						end
						local function bD(bE)
							local bF, bG = bC(bE)
							if not bG then
								a8("Server", "That isn't a server link", "Error", 3)
								return _F
							end
							local bH = _pc(function()
								aH:TeleportToPlaceInstance(bF, bG, aS)
							end)
							if not bH then
								a8("Server", "That server's gone", "Error", 3)
							end
							return bH
						end
						local function bE()
							if not game then
								return _F
							end
							local bF = _sf(
								"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
								game.PlaceId,
								game.JobId
							)
							local ok = bh(bF)
							a8(
								"Server",
								ok and "Server link copied" or "Couldn't copy it",
								ok and "Success" or "Error",
								2.5
							)
							return ok
						end
						local function bF()
							return "KatalystHub/" .. au .. "_rejoin_spot.json"
						end
						local function bG()
							bc("KatalystHub")
							local bH = aU(aS)
							if bH and game then
								be(
									bF(),
									{
										place = game.PlaceId,
										at = os and os.time and os.time() or 0,
										cf = { bH.CFrame:GetComponents() },
									}
								)
							end
							a8("Server", "Rejoining same spot...", "Info", 3)
							local bI = _pc(function()
								aH:TeleportToPlaceInstance(game.PlaceId, game.JobId, aS)
							end)
							if not bI then
								a8("Server", "Teleport failed", "Error", 3)
							end
							return bI
						end
						local function bH()
							local bI = bd(bF())
							if type(bI) ~= "table" or type(bI.cf) ~= "table" or #bI.cf ~= 12 then
								return _F
							end
							if game and bI.place ~= game.PlaceId then
								return _F
							end
							local bJ = (os and os.time and os.time() or 0) - (_tn(bI.at) or 0)
							if bJ > 120 then
								return _F
							end
							local bK = _rg(a1, "delfile")
							if type(bK) == "function" then
								_pc(bK, bF())
							end
							_tks(function()
								local bL = a7()
								while a7() - bL < 10 and not S.Unloaded do
									local bM = aU(aS)
									if bM then
										bM.CFrame = _cf(table.unpack(bI.cf, 1, 12))
										bM.AssemblyLinearVelocity = _V3.zero
										break
									end
									_tkw(0.2)
								end
							end)
							return _T
						end
						local function bI(bJ)
							local bK = _T
							local bL = {}
							local bM = {}
							local bN = {}
							local bO = {}
							local bP = nil
							local bQ = {}
							function bQ.alive()
								return bK and not S.Unloaded
							end
							function bQ.char()
								return aT(aS)
							end
							function bQ.root()
								return aU(aS)
							end
							function bQ.hum()
								return aV(aS)
							end
							function bQ.pos(bR)
								return bl(bR)
							end
							function bQ.tp(bR, bS)
								return bm(bR, bS)
							end
							function bQ.glide(bR, bS)
								return bn(bR, bS)
							end
							function bQ.prompt(bR)
								return aY.FireProximityPrompt(bR)
							end
							function bQ.click(bR)
								return aY.FireClickDetector(bR)
							end
							function bQ.touch(bR)
								return aY.FireTouchInterest(bR)
							end
							function bQ.wait(bR)
								if not bK or S.Unloaded then
									error("zero script stopped")
								end
								_tkw(bR)
								if not bK or S.Unloaded then
									error("zero script stopped")
								end
							end
							function bQ.on(bR, fn)
								if not bR or type(bR.Connect) ~= "function" then
									return nil
								end
								local c = bR:Connect(function(...)
									if bK and not S.Unloaded then
										fn(...)
									end
								end)
								bL[#bL + 1] = c
								return c
							end
							function bQ.loop(fn, bR)
								local bS = _tn(bR) or 0.1
								_tks(function()
									while bK and not S.Unloaded do
										local ok, bT = _pc(fn)
										if not ok and not _ts(bT):find("zero script stopped", 1, _T) then
											a8("Script Error", _ts(bT), "Error", 4)
											break
										end
										_tkw(bS)
									end
								end)
							end
							function bQ.frame(fn)
								if not aE then
									return nil
								end
								return bQ.on(aE.RenderStepped, fn)
							end
							function bQ.find(bR, bS)
								local bT = bS or workspace
								local bU = _ts(bR or ""):lower()
								local bV = {}
								if bT then
									for _, bW in _ip(bT:GetDescendants()) do
										if bU == "" or bW.Name:lower():find(bU, 1, _T) then
											bV[#bV + 1] = bW
										end
									end
								end
								return bV
							end
							function bQ.nearest(bR, bS)
								local r = bQ.root()
								if not r then
									return nil, math.huge
								end
								local bT = _tn(bS) or math.huge
								local bU
								if _tf(bR) == "Instance" then
									bU = bR:GetChildren()
								elseif type(bR) == "table" then
									bU = bR
								else
									bU = bQ.find(_ts(bR or ""), workspace)
								end
								local bV, bW = nil, bT
								for _, bX in _ip(bU) do
									local p = bl(bX)
									if p then
										local d = (p - r.Position).Magnitude
										if d < bW then
											bV = bX
											bW = d
										end
									end
								end
								return bV, bW
							end
							function bQ.esp(bR, bS)
								local bT = by(bR, bS)
								if bT then
									bO[bR] = bT
								end
								return bT
							end
							function bQ.make(bR, bS)
								local bT = _iw(bR)
								if type(bS) == "table" then
									for k, v in _pr(bS) do
										if k ~= "Parent" then
											_pc(function()
												bT[k] = v
											end)
										end
									end
									if bS.Parent then
										bT.Parent = bS.Parent
									end
								end
								bM[#bM + 1] = bT
								return bT
							end
							function bQ.gui()
								if bP and bP.Parent then
									return bP
								end
								local bR = _rg(a1, "gethui")
								local bS = (type(bR) == "function" and _sl(2, _pc(bR))) or aP
								bP = _iw("ScreenGui")
								bP.Name = "ZeroSandbox_" .. _ts(bJ or "Script")
								bP.ResetOnSpawn = _F
								bP.Parent = bS
								return bP
							end
							function bQ.cleanup(fn)
								if type(fn) == "function" then
									bN[#bN + 1] = fn
								end
							end
							function bQ.notify(bR)
								a8(_ts(bJ or "Zero Script"), _ts(bR), "Info", 3)
							end
							local bR = {
								name = _ts(bJ or "Script"),
								Zero = bQ,
								stop = function()
									if not bK then
										return
									end
									bK = _F
									for _, c in _ip(bL) do
										_pc(function()
											c:Disconnect()
										end)
									end
									for bS in _pr(bO) do
										local e = S.Framework.ESPEntries[bS]
										if e then
											if _tf(e.hl) == "Instance" then
												_pc(function()
													e.hl:Destroy()
												end)
											end
											if _tf(e.bb) == "Instance" then
												_pc(function()
													e.bb:Destroy()
												end)
											end
											S.Framework.ESPEntries[bS] = nil
										end
									end
									for _, bS in _ip(bM) do
										_pc(function()
											bS:Destroy()
										end)
									end
									for _, fn in _ip(bN) do
										_pc(fn)
									end
									if bP then
										_pc(function()
											bP:Destroy()
										end)
										bP = nil
									end
									table.clear(bL)
									table.clear(bM)
									table.clear(bN)
									table.clear(bO)
								end,
							}
							S.Framework.UserScripts[#S.Framework.UserScripts + 1] = bR
							return bR
						end
						local function bJ()
							for _, bK in _ip(S.Framework.UserScripts) do
								if type(bK) == "table" and type(bK.stop) == "function" then
									_pc(bK.stop)
								end
							end
							table.clear(S.Framework.UserScripts)
						end
						a0.ResolvePosition = bl
						a0.TeleportToTarget = bm
						a0.GlideToTarget = bn
						a0.WaitUntilConditionClears = bo
						a0.RaycastGroundY = bq
						a0.ToLocalPoint = br
						a0.SetAvatarScale = bs
						a0.StepWalkSpeed = bt
						a0.StepNoclip = bu
						a0.StepSitLoop = bw
						a0.ClearManagedESP = bx
						a0.AttachManagedESP = by
						a0.UpdateManagedESPDistances = bz
						a0.RefreshServerList = bA
						a0.HopToServer = bB
						a0.ParseServerLink = bC
						a0.JoinServerByLink = bD
						a0.CopyServerLink = bE
						a0.RejoinSameSpot = bG
						a0.RestoreRejoinSpotIfPresent = bH
						a0.CreateZeroSandbox = bI
						a0.StopAllZeroSandboxes = bJ
					end
					do
						local function bl(bm)
							local bn = _tf(bm)
							if bn == "Color3" then
								return { __t = "Color3", r = bm.R, g = bm.G, b = bm.B }
							elseif bn == "EnumItem" then
								return { __t = "Enum", v = _ts(bm) }
							end
							return bm
						end
						local function bm(a, b)
							if a == b then
								return _T
							end
							if type(a) == "table" and type(b) == "table" and aI then
								local bn, bo = _pc(aI.JSONEncode, aI, a)
								local bq, br = _pc(aI.JSONEncode, aI, b)
								if bn and bq then
									return bo == br
								end
							end
							return _F
						end
						local function bn(bo, bq)
							local br = 10 ^ (_tn(bq) or 0)
							return _mf((_tn(bo) or 0) * br + 0.5) / br
						end
						local function bo(bq, br)
							local bs = _ts(bq or "KatalystHub")
							if br and aS then
								return bs .. "/autoload_" .. _ts(aS.UserId) .. ".txt"
							end
							return bs .. "/autoload.txt"
						end
						local function bq(br, bs)
							if type(br) ~= "table" or type(bs) ~= "table" then
								return
							end
							br.Presets = br.Presets or {}
							br.PresetNames = br.PresetNames or {}
							for bt, bu in _pr(bs) do
								local bw = {}
								for bx, by in _pr(bu) do
									if type(by) == "table" and #by >= 3 then
										bw[bx] = _cn(by[1], by[2], by[3])
									end
								end
								br.Presets[bt] = bw
								if not _tfd(br.PresetNames, bt) then
									_tin(br.PresetNames, bt)
								end
							end
						end
						local function br(bs, bt)
							local bu = (type(bs) == "table" and bs.Accent) or _cr(235, 235, 235)
							local bw = (type(bs) == "table" and bs.Accent2) or bu
							if bt then
								return ColorSequence.new({
									ColorSequenceKeypoint.new(0, bu),
									ColorSequenceKeypoint.new(0.5, bw),
									ColorSequenceKeypoint.new(1, bu),
								})
							end
							return ColorSequence.new(bu, bw)
						end
						local function bs(bt, bu)
							if type(bt) ~= "table" then
								return
							end
							if type(bt.Gradient) == "table" then
								bt.Gradient.Angle = bu
							end
							if bt.WindowGradient and _tf(bt.WindowGradient) == "Instance" then
								bt.WindowGradient.Rotation = bu
							end
							if type(bt.AccentWorn) == "table" then
								for _, bw in _ip(bt.AccentWorn) do
									if _tf(bw) == "Instance" then
										bw.Rotation = bu
									end
								end
							end
						end
						local function bt(bu, bw)
							local ok, f = _pc(Font.new, bu, bw or Enum.FontWeight.Regular)
							if ok and f then
								return f
							end
							return nil
						end
						local function bu(bw)
							if not aN or type(bw) ~= "table" then
								return _F
							end
							return (_pc(aN.PreloadAsync, aN, bw))
						end
						local function bw(bx, by, bz, bA, bB)
							local bC = _iw("UIPadding")
							bC.PaddingLeft = UDim.new(0, by or 0)
							bC.PaddingRight = UDim.new(0, bz or by or 0)
							bC.PaddingTop = UDim.new(0, bA or by or 0)
							bC.PaddingBottom = UDim.new(0, bB or bA or by or 0)
							bC.Parent = bx
							return bC
						end
						local function bx(by, bz, bA)
							if _tf(by) ~= "Instance" or not aG then
								return nil
							end
							local sc = by:FindFirstChildOfClass("UIScale") or _iw("UIScale", by)
							sc.Scale = _tn(bz) or 0.92
							local tw = aG:Create(
								sc,
								_tw(_tn(bA) or 0.16, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
								{ Scale = 1 }
							)
							tw:Play()
							return tw
						end
						local function by(bz, pt)
							if _tf(bz) ~= "Instance" or not bz:IsA("GuiObject") then
								return _F
							end
							local bA = bz.AbsolutePosition
							local sz = bz.AbsoluteSize
							return pt.X >= bA.X and pt.Y >= bA.Y and pt.X <= (bA.X + sz.X) and pt.Y <= (bA.Y + sz.Y)
						end
						local function bz(bA)
							if type(bA) ~= "table" or type(bA.Columns) ~= "table" or type(bA.Lists) ~= "table" then
								return nil
							end
							local bB, bC = bA.Columns[1], bA.Columns[2]
							if bB and bC and bA.Lists[bB] and bA.Lists[bC] then
								if bA.Lists[bB].AbsoluteContentSize.Y <= bA.Lists[bC].AbsoluteContentSize.Y then
									return bB
								end
								return bC
							end
							return bB or bC
						end
						local function bA()
							local bB = workspace and workspace.CurrentCamera
							if bB then
								return bB.ViewportSize
							end
							return _v2(1920, 1080)
						end
						local function bB(bC)
							local bD = {}
							for bE in _ts(bC or ""):gmatch("%S+") do
								local bF = bE:lower()
								if bF ~= "" then
									bD[#bD + 1] = bF
								end
							end
							return bD
						end
						local function bC(bD)
							local bE = {}
							local n = 1
							local bF = _ts(bD or "")
							while n <= #bF do
								local bG = _tn(bF:sub(n, n + 1), 16)
								if not bG then
									break
								end
								n += 2
								local bH = {}
								for _ = 1, bG do
									local b = _tn(bF:sub(n, n + 1), 16)
									if not b then
										break
									end
									bH[#bH + 1] = string.char(b)
									n += 2
								end
								bE[#bE + 1] = _tcc(bH)
							end
							return bE
						end
						local function bD(bE, bF, bG)
							local t = _tn(bG) or a7()
							local bH = S.Framework.RateLimiters[bE]
							if not bH then
								bH = { readyAt = 0, used = {}, perMinute = _tn(bF) or 10 }
								S.Framework.RateLimiters[bE] = bH
							end
							if t < bH.readyAt then
								return _F
							end
							for i = #bH.used, 1, -1 do
								if (t - bH.used[i]) >= 62 then
									_trm(bH.used, i)
								end
							end
							if #bH.used < bH.perMinute then
								bH.used[#bH.used + 1] = t
								return _T
							end
							return _F
						end
						local function bE(bF, bG)
							local bH = {}
							if type(bF) ~= "table" then
								return bH
							end
							for _, bI in _ip(bF) do
								if type(bI) == "table" and bI.id then
									local bJ = _tn(bI.updated) or 0
									local bK = type(bG) ~= "function" or bG(bI)
									if bK then
										local bL = S.Framework.AnnouncementsSeen[bI.id]
										if not bL or bJ > bL then
											S.Framework.AnnouncementsSeen[bI.id] = bJ
											bH[#bH + 1] = bI
										end
									end
								end
							end
							return bH
						end
						local bF = ap.ServerTab or am.ServerTab
						if bF then
							if a_("ServerPick") then
								local bG = bF:AddGroupbox("Server Browser", "list")
								local bH = bG:AddDropdown("ServerPick", {
									Text = "Servers",
									Description = "Other servers of this game",
									Values = { "Press Refresh" },
									Default = nil,
									Multi = _F,
									Callback = function(bI)
										aq.SelectedServerLabel = bI
									end,
								})
								bG:AddButton({
									Text = "Refresh Servers",
									Description = "Lists the servers with room",
									Callback = function()
										local bI = a0.RefreshServerList()
										local bJ = {}
										for _, bK in _ip(bI) do
											bJ[#bJ + 1] = bK.label
										end
										if #bJ == 0 then
											bJ[1] = "No open servers"
										end
										if bH and type(bH.SetValues) == "function" then
											bH:SetValues(bJ)
										end
										a8("Servers", _sf("Found %d open server(s)", #bI), "Info", 2.5)
									end,
								})
								bG:AddButton({
									Text = "Join Server",
									Description = "Joins the one you picked",
									Callback = function()
										local bI = az("ServerPick", aq.SelectedServerLabel)
										for _, bJ in _ip(S.Framework.ServerCache) do
											if bJ.label == bI then
												_pc(function()
													aH:TeleportToPlaceInstance(game.PlaceId, bJ.id, aS)
												end)
												return
											end
										end
										a8("Server", "Pick a server first", "Error", 3)
									end,
								})
								bG:AddButton({
									Text = "Copy Server Link",
									Description = "A link straight into this server",
									Callback = function()
										a0.CopyServerLink()
									end,
								})
								bG:AddButton({
									Text = "Copy Job ID",
									Description = "Copies the current server JobId",
									Callback = function()
										local ok = bh(game and game.JobId or "")
										a8(
											"Server",
											ok and "Job ID copied" or "Couldn't copy it",
											ok and "Success" or "Error",
											2.5
										)
									end,
								})
								if a_("ServerLink") then
									bG:AddInput("ServerLink", {
										Text = "Join By Link",
										Description = "Paste a server link or ID",
										Default = "",
										Placeholder = "server link",
										Callback = function(bI)
											aq.ServerLink = _ts(bI or "")
										end,
									})
								end
								bG:AddButton({
									Text = "Join Link",
									Description = "Joins the server you pasted",
									Callback = function()
										a0.JoinServerByLink(az("ServerLink", aq.ServerLink))
									end,
								})
							end
							if a_("AntiKick") then
								local bG = bF:AddGroupbox("Protection & Diagnostics", "shield-check")
								bG:AddToggle("AntiKick", {
									Text = "Anti Kick",
									Description = "Blocks client-side LocalPlayer:Kick() calls",
									Default = _T,
									Callback = function(bH)
										aq.AntiKick = bH
										if bH then
											aX.InstallNamecallHooks()
										end
									end,
								})
								local bH = bj()
								as.CompatibilityInfo = bG:AddLabel(
									_sf("%s (%d%% - %d/%d APIs)", bH.Executor, bH.Percent, bH.Supported, bH.Total)
								)
								as.TelemetryExt = bG:AddLabel("Uptime: 0s | Packets: 0 | Claims: 0")
							end
						end
						local bG = ap.VisualTab or am.VisualTab
						if
							bG and (
								a_("Noclip")
								or a_("SitToggle")
								or a_("DisableTreadmillController")
								or a_("AvatarScale")
							)
						then
							local bH = bG:AddGroupbox("Movement & Character Tools", "user-cog")
							if a_("Noclip") then
								bH:AddToggle("Noclip", {
									Text = "Noclip",
									Description = "Disables character collision on Stepped/Heartbeat",
									Default = _F,
									Callback = function(bI)
										aq.Noclip = bI
									end,
								})
							end
							if a_("SitToggle") then
								bH:AddToggle("SitToggle", {
									Text = "Force Sit",
									Description = "Keeps Humanoid.Sit enabled",
									Default = _F,
									Callback = function(bI)
										aq.Sit = bI
									end,
								})
							end
							if a_("DisableTreadmillController") then
								bH:AddToggle("DisableTreadmillController", {
									Text = "Disable Treadmill Controller",
									Description = "Toggles TreadmillStaticController LocalScript in PlayerGui",
									Default = _F,
									Callback = function(bI)
										aX.SetTreadmillControllerDisabled(bI)
									end,
								})
							end
							if a_("AvatarScale") then
								bH:AddSlider("AvatarScale", {
									Text = "Avatar Scale",
									Default = 1,
									Min = 0.4,
									Max = 3,
									Decimals = 1,
									Callback = function(bI)
										a0.SetAvatarScale(bI)
									end,
								})
							end
						end
						a0.SerializeConfigValue = bl
						a0.DeepJsonEqual = bm
						a0.RoundDecimals = bn
						a0.GetAutoloadPath = bo
						a0.LoadThemePresets = bq
						a0.BuildAccentSequence = br
						a0.UpdateGradientAngle = bs
						a0.LoadFontFamily = bt
						a0.PreloadAssetIds = bu
						a0.AddPadding = bw
						a0.PlayScalePopIn = bx
						a0.IsPointInFrame = by
						a0.PickBalancedColumn = bz
						a0.GetCameraViewportSize = bA
						a0.TokenizeQuery = bB
						a0.DecodeHexByteStream = bC
						a0.CheckRateLimit = bD
						a0.FilterAnnouncements = bE
						a0.CopyToClipboard = bh
						a0.Notify = a8
						a0.CanAttachFlag = a_
					end
					do
						ay("InitLoadGameModules", aY.LoadGameModules)
						ay("InitNamecallHooks", aX.InstallNamecallHooks)
						ay("InitChattedDispatcher", aX.InstallChattedDispatcher)
						ay("InitMenuTeleportGuards", aX.InstallMenuAndTeleportGuards)
						ay("InitGCScan", aX.ScanGCForEggSystems)
						ay("InitFilterGCCheck", aX.CheckFilterGCBypass)
						ay("RestoreRejoinSpot", a0.RestoreRejoinSpotIfPresent)
						am.installAntiKick = aX.InstallNamecallHooks
						am.rejoinSameSpot = a0.RejoinSameSpot
						am.hopServerNow = a0.HopToServer
						local bl = 0
						local bm = 0
						local bn = 0
						local bo = nil
						_tin(S.StepHooks, {
							name = "StealAnEgg_MovementAndCharacter",
							fn = function()
								if S.Unloaded then
									return
								end
								a0.StepWalkSpeed()
								a0.StepNoclip()
								a0.StepSitLoop()
							end,
						})
						_tin(S.StepHooks, {
							name = "StealAnEgg_ESPAndTelemetry",
							fn = function()
								if S.Unloaded then
									return
								end
								local bq = a7()
								if (bq - bl) >= 0.2 then
									bl = bq
									a0.UpdateManagedESPDistances()
								end
								if (bq - bm) >= 1.0 then
									bm = bq
									if as.TelemetryExt and type(as.TelemetryExt.SetText) == "function" then
										local br = aZ.GetSessionTelemetry()
										as.TelemetryExt:SetText(
											_sf(
												"Uptime: %ds | Packets: %d | Claims: %d | Upgrades: %d",
												br.UptimeSeconds,
												br.TrafficPackets,
												br.ClaimCount,
												br.UpgradeCount
											)
										)
									end
								end
							end,
						})
						_tin(S.StepHooks, {
							name = "StealAnEgg_AutosaveTicker",
							fn = function()
								if S.Unloaded or not an then
									return
								end
								local bq = a7()
								if (bq - bn) < 20 then
									return
								end
								bn = bq
								local br = an.Flags
								if
									type(br) == "table"
									and br._ZeroAutosave
									and an.LoadedConfig
									and not an.SelfSaving
								then
									if bo ~= an.Changes then
										bo = an.Changes
										if type(an.Autosave) == "function" then
											_pc(function()
												an:Autosave(an.LoadedConfig)
											end)
										end
									end
								end
							end,
						})
						_tin(S.UnloadHooks, function()
							a0.StopAllZeroSandboxes()
							a0.ClearManagedESP()
							aX.UnloadAllHooks()
						end)
					end
				end
			end)()
			if type(al) == "function" then
				al(ak)
			end
		end
		do
			local al = (function()
				return function(am)
					if type(am) ~= "table" then
						return
					end
					local an = am.Library
					local ao = am.Window
					local ap = am.Tabs or {}
					local S = am.S or { StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, Unloaded = _F }
					local aq = am.State or {}
					local ar = am.Connections or {}
					local as = am.Players or game:GetService("Players")
					local at = am.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local au = am.RunService or game:GetService("RunService")
					local av = workspace
					local aw = am.LocalPlayer or (as and as.LocalPlayer)
					local ax = am.RARITY_LIST
						or { "Common", "Uncommon", "Rare", "SuperRare", "Epic", "Legendary", "Mythic", "Mythical" }
					local ay = am.RARITY_RANK
						or { Common = 1, Uncommon = 2, Rare = 3, SuperRare = 4, Epic = 5, Legendary = 6, Mythic = 7, Mythical = 8 }
					local az = am.RARITY_COLORS
						or {
							Common = _cr(190, 190, 190),
							Uncommon = _cr(95, 220, 115),
							Rare = _cr(70, 160, 255),
							SuperRare = _cr(120, 110, 255),
							Epic = _cr(185, 85, 255),
							Legendary = _cr(255, 190, 50),
							Mythic = _cr(255, 70, 115),
							Mythical = _cr(255, 65, 180),
						}
					local aA = am.safeCall
						or function(_, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							return _pc(fn, ...)
						end
					local aB = am.getFlag
						or function(aC, aD)
							if type(aq) == "table" and aq[aC] ~= nil then
								return aq[aC]
							end
							local aE = an and an.Flags or {}
							if aE[aC] ~= nil then
								return aE[aC]
							end
							local aF = an and an.Options and an.Options[aC]
							if type(aF) == "table" and aF.Value ~= nil then
								return aF.Value
							end
							local aG = an and an.Toggles and an.Toggles[aC]
							if type(aG) == "table" and aG.Value ~= nil then
								return aG.Value
							end
							return aD
						end
					am.EggExt = am.EggExt or {}
					local aC = am.EggExt
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					do
						local aD = {
							steal_rarities = { Mythic = _T, Mythical = _T, Legendary = _T },
							WantedMutations = {},
							EggMinWeight = 0,
							EggPriorityMode = "Highest Rarity",
							EggScanInterval = 1.5,
							StealMatchAnyMutation = _T,
							steal_enabled = _F,
							AutoStealEggs = _F,
							steal_speed = 85,
							TransportMode = "Smooth Glide",
							AutoPlaceInSlot = _T,
							ZeroHoldPrompts = _T,
							StealMaxRetries = 3,
							StealHomeTimeout = 20,
							AutoCollectCoins = _F,
							AutoClaimAway = _F,
							claim_interval = 5.0,
							ClaimRadius = 75,
							AutoUpgradeBaseSlots = _F,
							AutoHatchFinish = _F,
							ProtectMutatedFromSell = _T,
							SellExcludeWeight = 0,
							SlotUpgradeInterval = 6.0,
							HatchInterval = 2.0,
							EggSellInterval = 5.0,
							PetSellInterval = 6.0,
							EquipBestInterval = 6.0,
							AutoBaseLock = _F,
							IntruderAlert = _F,
							IntruderRadius = 45,
							BaseLockInterval = 2.0,
							AutoRebirth = _F,
							RebirthMinCash = 0,
							RebirthInterval = 8.0,
							RebirthRelockBase = _T,
						}
						for aE, aF in _pr(aD) do
							if aq[aE] == nil then
								if type(aF) == "table" then
									local aG = {}
									for k, v in _pr(aF) do
										aG[k] = v
									end
									aq[aE] = aG
								else
									aq[aE] = aF
								end
							end
						end
					end
					aC.Runtime = aC.Runtime
						or {
							ScannerFSM = {
								phase = "IDLE",
								status = "Idle",
								busy = _F,
								lastScanAt = 0,
								lastCatalogAt = 0,
								totalFieldEggs = 0,
								wantedCount = 0,
								mutatedCount = 0,
								rarestName = "None",
								rarestRarity = "Common",
								records = {},
								promptCache = { time = 0, list = {} },
							},
							TransportFSM = {
								phase = "IDLE",
								status = "Idle",
								busy = _F,
								lastStealAt = 0,
								gliding = _F,
								glideFrom = nil,
								glideTo = nil,
								glideStartAt = 0,
								glideDuration = 0,
								glideDone = _F,
								glideReason = "",
								retryCount = 0,
								stoleCount = 0,
								placedCount = 0,
								lostCount = 0,
								isCarrying = _F,
								lastCarryUid = "",
								lastTargetName = "",
								lastChar = nil,
								inFieldZone = _F,
								homePos = nil,
							},
							CollectorFSM = {
								phase = "IDLE",
								status = "Idle",
								busy = _F,
								lastCollectAt = 0,
								lastClaimAt = 0,
								collectCount = 0,
								claimCount = 0,
								totalCashCollected = 0,
								lastPadCount = 0,
							},
							SlotsFSM = {
								phase = "IDLE",
								status = "Idle",
								busy = _F,
								lastUpgradeAt = 0,
								tierUpgradeCount = 0,
								wearLimitCount = 0,
								slotUnlockCount = 0,
								occupiedSlots = 0,
								totalSlots = 0,
								maxWearLimit = 0,
							},
							HatchSellFSM = {
								phase = "IDLE",
								status = "Idle",
								busy = _F,
								lastHatchAt = 0,
								lastEggSellAt = 0,
								lastPetSellAt = 0,
								lastEquipAt = 0,
								hatchCount = 0,
								eggSellCount = 0,
								petSellCount = 0,
								equipCount = 0,
							},
							DefenseFSM = {
								phase = "IDLE",
								status = "Idle",
								busy = _F,
								lastCheckAt = 0,
								lastAlertAt = 0,
								lastLockAt = 0,
								lockCount = 0,
								isLocked = _F,
								intruderCount = 0,
								nearestIntruder = "",
								nearestDistance = 9999,
							},
							RebirthFSM = {
								phase = "IDLE",
								status = "Idle",
								busy = _F,
								lastCheckAt = 0,
								rebirthCount = 0,
								currentRebirths = 0,
								currentCash = 0,
								canRebirth = _F,
							},
							Caches = {
								ModuleCache = {},
								RemoteCache = {},
								AssetsById = {},
								AssetDisplayToId = {},
								AssetDisplayList = {},
								RaritiesById = {},
								MutationList = { "None" },
								MutationSet = {},
								PlotSlot = nil,
								PlotSlotFetchedAt = 0,
								PromptOriginals = {},
							},
							TempConns = {},
							StatusLabels = {},
							RegisteredControls = {},
							LastLabelUpdateAt = 0,
							SessionStartedAt = os.clock(),
						}
					local RT = aC.Runtime
					local aD = {}
					aC.Helpers = aD
					do
						local aE =
							{ k = 1e3, m = 1e6, b = 1e9, t = 1e12, qa = 1e15, qi = 1e18, sx = 1e21, sp = 1e24, oc = 1e27, no = 1e30, dc = 1e33 }
						local aF = {
							{ 1e33, "dc" },
							{ 1e30, "no" },
							{ 1e27, "oc" },
							{ 1e24, "sp" },
							{ 1e21, "sx" },
							{ 1e18, "qi" },
							{ 1e15, "qa" },
							{ 1e12, "t" },
							{ 1e9, "b" },
							{ 1e6, "m" },
							{ 1e3, "k" },
						}
						function aD.ResolveExecGlobal(aG)
							if type(aG) ~= "string" or aG == "" then
								return nil
							end
							local aH = _rg(_G, aG)
							if aH ~= nil then
								return aH
							end
							local aI = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(aI) == "function" then
								local ok, aJ = _pc(aI)
								if ok and type(aJ) == "table" then
									local aK = _rg(aJ, aG)
									if aK ~= nil then
										return aK
									end
								end
							end
							return nil
						end
						function aD.TrackConn(aG)
							if aG ~= nil then
								_tin(RT.TempConns, aG)
							end
							return aG
						end
						function aD.DisconnectConn(aG)
							if aG == nil then
								return
							end
							if
								_tf(aG) == "RBXScriptConnection" or (
									type(aG) == "table" and type(aG.Disconnect) == "function"
								)
							then
								_pc(function()
									aG:Disconnect()
								end)
							end
						end
						function aD.SafeSignalConnect(aG, fn)
							if aG == nil or type(fn) ~= "function" then
								return nil
							end
							if
								_tf(aG) == "RBXScriptSignal" or (type(aG) == "table" and type(aG.Connect) == "function")
							then
								local ok, aH = _pc(function()
									return aG:Connect(fn)
								end)
								if ok and aH then
									return aD.TrackConn(aH)
								end
							end
							return nil
						end
						function aD.Notify(aG, aH, aI, aJ)
							if an and type(an.Notify) == "function" then
								_pc(function()
									an:Notify({
										Title = _ts(aG or "Steal An Egg"),
										Description = _ts(aH or ""),
										Type = aI or "Info",
										Time = _tn(aJ) or 3,
									})
								end)
							end
						end
						function aD.Trim(aG)
							return _ts(aG or ""):match("^%s*(.-)%s*$") or ""
						end
						function aD.ParseNumber(aG)
							if type(aG) == "number" then
								if aG ~= aG then
									return 0
								end
								return aG
							end
							local aH = _ts(aG or ""):lower():gsub(",", ""):gsub("%$", ""):gsub("%s+", "")
							if aH == "" then
								return 0
							end
							local aI, aJ = aH:match("^([%-%d%.]+)([a-z]*)$")
							local n = _tn(aI)
							if not n then
								return _tn(aH) or 0
							end
							local aK = aE[aJ] or 1
							return n * aK
						end
						function aD.FormatNumber(aG)
							local n = _tn(aG) or 0
							local aH = ""
							if n < 0 then
								aH = "-"
								n = -n
							end
							for _, aI in _ip(aF) do
								if n >= aI[1] then
									local aJ = n / aI[1]
									if aJ >= 100 then
										return _sf("%s%.0f%s", aH, aJ, aI[2])
									end
									return _sf("%s%.2f%s", aH, aJ, aI[2])
								end
							end
							if n >= 100 then
								return aH .. _ts(_mf(n + 0.5))
							end
							if _mf(n) == n then
								return aH .. _ts(n)
							end
							return _sf("%s%.1f", aH, n)
						end
						function aD.FormatDuration(aG)
							local aH = _mx(0, _mf(_tn(aG) or 0))
							if aH < 60 then
								return _ts(aH) .. "s"
							end
							if aH < 3600 then
								return _sf("%dm %02ds", _mf(aH / 60), aH % 60)
							end
							return _sf("%dh %02dm", _mf(aH / 3600), _mf((aH % 3600) / 60))
						end
						function aD.GetCharacter()
							if type(am.getCharacter) == "function" then
								local ok, aG = _pc(am.getCharacter)
								if ok and _tf(aG) == "Instance" and aG.Parent then
									return aG
								end
							end
							if aw and aw.Character and aw.Character.Parent then
								return aw.Character
							end
							return nil
						end
						function aD.GetRoot()
							if type(am.getRoot) == "function" then
								local ok, aG = _pc(am.getRoot)
								if ok and _tf(aG) == "Instance" and aG:IsA("BasePart") and aG.Parent then
									return aG
								end
							end
							local aG = aD.GetCharacter()
							if not aG then
								return nil
							end
							local aH = aG:FindFirstChild("HumanoidRootPart")
							if aH and aH:IsA("BasePart") then
								return aH
							end
							return aG.PrimaryPart or aG:FindFirstChildWhichIsA("BasePart")
						end
						function aD.GetHumanoid()
							if type(am.getHumanoid) == "function" then
								local ok, aG = _pc(am.getHumanoid)
								if ok and _tf(aG) == "Instance" and aG:IsA("Humanoid") and aG.Parent then
									return aG
								end
							end
							local aG = aD.GetCharacter()
							return aG and aG:FindFirstChildOfClass("Humanoid") or nil
						end
						function aD.GetSharedFolder()
							return at and at:FindFirstChild("Shared") or nil
						end
						function aD.GetDataFolder()
							return at and at:FindFirstChild("Data") or nil
						end
						function aD.GetClientFolder()
							return at and at:FindFirstChild("Client") or nil
						end
						function aD.GetRemotesRoot()
							if type(am.getSharedRemotes) == "function" then
								local ok, aG = _pc(am.getSharedRemotes)
								if ok and aG then
									return aG
								end
							end
							local shared = aD.GetSharedFolder()
							if shared then
								local aG = shared:FindFirstChild("Remotes")
								if aG then
									return aG
								end
							end
							return at and at:FindFirstChild("Remotes") or nil
						end
						function aD.RequireModule(aG)
							if _tf(aG) ~= "Instance" or not aG:IsA("ModuleScript") then
								return nil
							end
							local aH = RT.Caches.ModuleCache[aG]
							if aH ~= nil then
								if aH == _F then
									return nil
								end
								return aH
							end
							local ok, aI = _pc(require, aG)
							if ok and aI ~= nil then
								RT.Caches.ModuleCache[aG] = aI
								return aI
							end
							RT.Caches.ModuleCache[aG] = _F
							return nil
						end
						function aD.GetSaveData()
							local shared = aD.GetSharedFolder()
							local aG = shared and shared:FindFirstChild("Save")
							if not aG and at then
								aG = at:FindFirstChild("Save", _T)
							end
							local aH = aD.RequireModule(aG)
							if type(aH) == "table" and type(aH.Get) == "function" then
								local ok, aI = _pc(aH.Get, aw)
								if ok and type(aI) == "table" then
									return aI
								end
							end
							return nil
						end
						function aD.GetUtilSpeedPower()
							local aG = nil
							local aH = aD.GetSaveData()
							if type(aH) == "table" and type(aH.SpeedPower) == "number" then
								aG = aH.SpeedPower
							end
							if aG == nil then
								local aI = aD.GetClientFolder()
								if aI then
									for _, aJ in _ip(aI:GetChildren()) do
										if aJ:IsA("ModuleScript") then
											local aK = aD.RequireModule(aJ)
											if type(aK) == "table" and type(aK.ReadProjected) == "function" then
												local ok, aL = _pc(aK.ReadProjected)
												if ok and type(aL) == "number" then
													aG = aL
													break
												end
											end
										end
									end
								end
							end
							if aG ~= nil then
								local shared = aD.GetSharedFolder()
								local aI = shared and shared:FindFirstChild("Util")
								if aI then
									for _, aJ in _ip(aI:GetChildren()) do
										if aJ:IsA("ModuleScript") then
											local aK = aD.RequireModule(aJ)
											if type(aK) == "table" and type(aK.SpeedPowerToWalkSpeed) == "function" then
												local ok, ws = _pc(aK.SpeedPowerToWalkSpeed, aG)
												if ok and type(ws) == "number" then
													return _mx(16, ws)
												end
											end
										end
									end
								end
							end
							return 16
						end
						function aD.GetRemote(aG, aH)
							local aI = _ts(aG or "") .. "::" .. _ts(aH or "")
							local aJ = RT.Caches.RemoteCache[aI]
							if _tf(aJ) == "Instance" and aJ.Parent then
								return aJ
							end
							local aK = aD.GetRemotesRoot()
							local aL = nil
							if aK and aG and aG ~= "" then
								local aM = aK:FindFirstChild(aG)
								if aM then
									local aN = aM:FindFirstChild(aH)
									if aN and (aN:IsA("RemoteEvent") or aN:IsA("RemoteFunction")) then
										aL = aN
									else
										local aO = aM:FindFirstChild(aH, _T)
										if aO and (aO:IsA("RemoteEvent") or aO:IsA("RemoteFunction")) then
											aL = aO
										end
									end
								end
							end
							if not aL and aK and aH and aH ~= "" then
								local aM = aK:FindFirstChild(aH, _T)
								if aM and (aM:IsA("RemoteEvent") or aM:IsA("RemoteFunction")) then
									aL = aM
								end
							end
							if not aL and at and aH and aH ~= "" then
								local aM = at:FindFirstChild(aH, _T)
								if aM and (aM:IsA("RemoteEvent") or aM:IsA("RemoteFunction")) then
									aL = aM
								end
							end
							if aL then
								RT.Caches.RemoteCache[aI] = aL
							end
							return aL
						end
						function aD.FindRemoteByPatterns(aG, aH)
							local aI = aD.GetRemotesRoot()
							local aJ = aI
							if aI and aG and aG ~= "" then
								local ns = aI:FindFirstChild(aG)
								if ns then
									aJ = ns
								end
							end
							if not aJ then
								aJ = at
							end
							if not aJ then
								return nil
							end
							for _, aK in _ip(aH or {}) do
								local aL = aJ:FindFirstChild(aK, _T)
								if aL and (aL:IsA("RemoteEvent") or aL:IsA("RemoteFunction")) then
									return aL
								end
							end
							for _, aK in _ip(aJ:GetDescendants()) do
								if aK:IsA("RemoteEvent") or aK:IsA("RemoteFunction") then
									local aL = aK.Name:lower()
									for _, aM in _ip(aH or {}) do
										if aL:find(aM:lower(), 1, _T) then
											return aK
										end
									end
								end
							end
							return nil
						end
						function aD.CallRemote(aG, ...)
							if _tf(aG) ~= "Instance" or not aG.Parent then
								return _F, "missing remote"
							end
							local aH = table.pack(...)
							if aG:IsA("RemoteEvent") then
								local ok, aI = _pc(function()
									aG:FireServer(table.unpack(aH, 1, aH.n))
								end)
								return ok, aI
							elseif aG:IsA("RemoteFunction") then
								local ok, aI = _pc(function()
									return aG:InvokeServer(table.unpack(aH, 1, aH.n))
								end)
								return ok, aI
							end
							return _F, "unsupported remote type"
						end
						function aD.ResolvePosition(aG)
							if _tf(aG) == "Vector3" then
								return aG
							end
							if _tf(aG) == "CFrame" then
								return aG.Position
							end
							if type(aG) == "string" then
								local sx, sy, sz = aG:match("^%s*([%-%d%.]+)%s*,%s*([%-%d%.]+)%s*,%s*([%-%d%.]+)%s*$")
								if sx and sy and sz then
									return _vn(_tn(sx) or 0, _tn(sy) or 0, _tn(sz) or 0)
								end
								return nil
							end
							if _tf(aG) == "Instance" then
								if aG:IsA("BasePart") then
									return aG.Position
								elseif aG:IsA("Attachment") then
									return aG.WorldPosition
								elseif aG:IsA("Model") then
									local ok, aH = _pc(aG.GetPivot, aG)
									if ok and _tf(aH) == "CFrame" then
										return aH.Position
									end
									if aG.PrimaryPart then
										return aG.PrimaryPart.Position
									end
								end
								local bp = aG:FindFirstChildWhichIsA("BasePart", _T)
								if bp then
									return bp.Position
								end
							end
							return nil
						end
						function aD.ResolvePart(aG)
							if _tf(aG) ~= "Instance" then
								return nil
							end
							if aG:IsA("BasePart") then
								return aG
							elseif aG:IsA("Model") then
								if aG.PrimaryPart then
									return aG.PrimaryPart
								end
								return aG:FindFirstChildWhichIsA("BasePart", _T)
							elseif aG:IsA("Attachment") and aG.Parent and aG.Parent:IsA("BasePart") then
								return aG.Parent
							end
							return aG:FindFirstChildWhichIsA("BasePart", _T)
						end
						function aD.RaycastGround(aG)
							if _tf(aG) ~= "Vector3" then
								return nil
							end
							local aH = aD.GetCharacter()
							local rp = _RP.new()
							rp.FilterType = Enum.RaycastFilterType.Exclude
							rp.FilterDescendantsInstances = aH and { aH } or {}
							local aI = av:Raycast(_vn(aG.X, aG.Y + 30, aG.Z), _vn(0, -80, 0), rp)
							return aI
						end
						function aD.PatchPromptHoldDuration(aG, aH)
							if _tf(aG) ~= "Instance" or not aG:IsA("ProximityPrompt") then
								return
							end
							if RT.Caches.PromptOriginals[aG] == nil then
								RT.Caches.PromptOriginals[aG] = aG.HoldDuration
							end
							_pc(function()
								aG.HoldDuration = _tn(aH) or 0
							end)
						end
						function aD.RestorePatchedPrompts()
							for aG, aH in _pr(RT.Caches.PromptOriginals) do
								if _tf(aG) == "Instance" and aG.Parent then
									_pc(function()
										aG.HoldDuration = aH
									end)
								end
							end
							table.clear(RT.Caches.PromptOriginals)
						end
						function aD.FirePrompt(aG)
							local aH = nil
							if _tf(aG) == "Instance" then
								if aG:IsA("ProximityPrompt") then
									aH = aG
								else
									aH = aG:FindFirstChildWhichIsA("ProximityPrompt", _T)
								end
							end
							if not aH or not aH.Parent then
								return _F
							end
							if aB("ZeroHoldPrompts", _T) then
								aD.PatchPromptHoldDuration(aH, 0)
							end
							local aI = aD.ResolveExecGlobal("fireproximityprompt")
							if type(aI) == "function" then
								local ok = _pc(aI, aH)
								if ok then
									return _T
								end
							end
							if type(am.triggerPrompt) == "function" then
								local ok = _pc(am.triggerPrompt, aH)
								if ok then
									return _T
								end
							end
							local ok = _pc(function()
								aH:InputHoldBegin()
								_tkw(_mn(aH.HoldDuration or 0.05, 0.15))
								aH:InputHoldEnd()
							end)
							return ok
						end
						function aD.FireTouch(aG)
							local aH = aD.GetRoot()
							local aI = aD.ResolvePart(aG)
							if not aH or not aI or not aI.Parent then
								return _F
							end
							local aJ = aD.ResolveExecGlobal("firetouchinterest")
							if type(aJ) == "function" then
								local ok = _pc(function()
									aJ(aH, aI, 0)
									_tkw()
									aJ(aH, aI, 1)
								end)
								return ok
							end
							return _F
						end
						function aD.FireClick(aG)
							local cd = nil
							if _tf(aG) == "Instance" then
								if aG:IsA("ClickDetector") then
									cd = aG
								else
									cd = aG:FindFirstChildWhichIsA("ClickDetector", _T)
								end
							end
							if not cd or not cd.Parent then
								return _F
							end
							local aH = aD.ResolveExecGlobal("fireclickdetector")
							if type(aH) == "function" then
								local ok = _pc(aH, cd)
								return ok
							end
							return _F
						end
						function aD.GetLocalPlotSlot(aG)
							local aH = os.clock()
							if not aG and RT.Caches.PlotSlot and (aH - RT.Caches.PlotSlotFetchedAt) < 15 then
								return RT.Caches.PlotSlot
							end
							local aI = aD.GetRemote("Homestead", "AskState")
							if aI and aw then
								local ok, aJ = aD.CallRemote(aI)
								if ok and type(aJ) == "table" and type(aJ.OwnersBySlot) == "table" then
									local aK = _ts(aw.UserId)
									for aL, aM in _pr(aJ.OwnersBySlot) do
										if _ts(aM) == aK then
											RT.Caches.PlotSlot = _ts(aL)
											RT.Caches.PlotSlotFetchedAt = aH
											return RT.Caches.PlotSlot
										end
									end
								end
							end
							return RT.Caches.PlotSlot
						end
						function aD.GetLocalPlot()
							local aG = av:FindFirstChild("Plots")
							local aH = aD.GetLocalPlotSlot(_F)
							if aG and aH then
								local aI = aG:FindFirstChild(aH)
								if aI then
									return aI
								end
							end
							if type(am.getLocalPlot) == "function" then
								local ok, p = _pc(am.getLocalPlot)
								if ok and _tf(p) == "Instance" and p.Parent then
									return p
								end
							end
							if aG and aw then
								local aI = aw.Name
								local aJ = aw.UserId
								for _, aK in _ip(aG:GetChildren()) do
									local aL = aK:GetAttribute("Owner")
										or aK:GetAttribute("OwnerUserId")
										or aK:GetAttribute("UserId")
										or aK:GetAttribute("OwnerId")
									if aK.Name == aI or aL == aI or aL == aJ or _ts(aL) == _ts(aJ) then
										return aK
									end
									local aM = aK:FindFirstChild("Owner")
									if aM and aM:IsA("ValueBase") then
										if aM.Value == aw or aM.Value == aI or _ts(aM.Value) == _ts(aJ) then
											return aK
										end
									end
								end
							end
							return nil
						end
						function aD.GetPlotCenterPosition()
							local aG = aD.GetLocalPlot()
							if aG then
								local aH = aG:FindFirstChild("CenterPoint")
								if aH and aH:IsA("BasePart") then
									return aH.Position
								end
								local aI = aG:FindFirstChild("ThkpWmcj")
									or aG:FindFirstChild("Spawn")
									or aG:FindFirstChild("Home")
								if aI then
									local aJ = aD.ResolvePosition(aI)
									if aJ then
										return aJ
									end
								end
								if aG:IsA("Model") then
									local ok, aJ = _pc(aG.GetBoundingBox, aG)
									if ok and _tf(aJ) == "CFrame" then
										return aJ.Position
									end
								end
								local bp = aG:FindFirstChildWhichIsA("BasePart", _T)
								if bp then
									return bp.Position
								end
							end
							local aH = aD.GetRoot()
							if aH then
								return aH.Position
							end
							return _vn(0, 10, 0)
						end
						function aD.GetHomeCFrameWithJitter()
							local aG = aD.GetPlotCenterPosition()
							local ox = math.random(-6, 6)
							local oz = math.random(-6, 6)
							return _cf(aG + _vn(ox, 3, oz))
						end
					end
					local aE = {}
					aC.Scanner = aE
					do
						function aE.RefreshCatalogs(aF)
							local aG = os.clock()
							if
								not aF
								and (aG - RT.ScannerFSM.lastCatalogAt) < 30
								and #RT.Caches.AssetDisplayList > 0
							then
								return
							end
							RT.ScannerFSM.lastCatalogAt = aG
							local aH = aD.GetDataFolder()
							if aH then
								local aI = aH:FindFirstChild("Assets")
								local aJ = aD.RequireModule(aI)
								if type(aJ) == "table" then
									local aK = aJ.Directory or aJ.Assets or aJ
									if type(aK) == "table" then
										table.clear(RT.Caches.AssetsById)
										table.clear(RT.Caches.AssetDisplayToId)
										table.clear(RT.Caches.AssetDisplayList)
										for aL, aM in _pr(aK) do
											if type(aM) == "table" then
												RT.Caches.AssetsById[aL] = aM
												local aN = aM.DisplayName or _ts(aL)
												local aO = (type(aM.Rarity) == "table" and aM.Rarity._id) or aM.Rarity
												local aP = aO and (_ts(aN) .. " (" .. _ts(aO) .. ")") or _ts(aN)
												RT.Caches.AssetDisplayToId[aP] = aL
												RT.Caches.AssetDisplayToId[_ts(aL)] = aL
												_tin(RT.Caches.AssetDisplayList, aP)
											end
										end
										table.sort(RT.Caches.AssetDisplayList)
									end
								end
								local aK = aH:FindFirstChild("Rarity")
								local aL = aD.RequireModule(aK)
								if type(aL) == "table" then
									local aM = aL.Rarities or aL
									if type(aM) == "table" then
										table.clear(RT.Caches.RaritiesById)
										for k, v in _pr(aM) do
											RT.Caches.RaritiesById[k] = v
										end
									end
								end
							end
							local shared = aD.GetSharedFolder()
							local aI = shared and shared:FindFirstChild("Modules")
							if aI then
								for _, aJ in _ip(aI:GetChildren()) do
									if aJ:IsA("ModuleScript") then
										local aK = aD.RequireModule(aJ)
										if type(aK) == "table" and type(aK.All) == "function" then
											local ok, aL = _pc(aK.All)
											if ok and type(aL) == "table" then
												local aM = {}
												local aN = {}
												for _, aO in _pr(aL) do
													if type(aO) == "table" and aO.Id ~= nil then
														local aP = _ts(aO.Id)
														if aP ~= "" and aP ~= "None" and not aN[aP] then
															aN[aP] = _T
															_tin(aM, aP)
														end
													end
												end
												if #aM > 0 then
													table.sort(aM)
													RT.Caches.MutationList = { "None" }
													for _, aO in _ip(aM) do
														_tin(RT.Caches.MutationList, aO)
													end
													RT.Caches.MutationSet = aN
													break
												end
											end
										end
									end
								end
							end
						end
						function aE.NormalizeRarityMap(aF)
							local aG = {}
							if type(aF) ~= "table" then
								if aF ~= nil then
									aG[_ts(aF)] = _T
								end
								return aG
							end
							for k, v in _pr(aF) do
								if type(k) == "number" then
									if v ~= nil then
										aG[_ts(v)] = _T
									end
								elseif v then
									aG[_ts(k)] = _T
								end
							end
							local aH = RT.Caches.RaritiesById
							if type(aH) == "table" then
								for aI in _pr(aG) do
									local aJ = aH[aI]
									if type(aJ) == "table" and aJ._id then
										aG[_ts(aJ._id)] = _T
									end
								end
							end
							return aG
						end
						function aE.ResolveAssetEntry(aF)
							aE.RefreshCatalogs(_F)
							if type(aF) == "string" then
								return RT.Caches.AssetsById[aF]
							elseif type(aF) == "table" then
								local aG = aF.AssetCategory or aF.Category or aF.AssetId or aF.Id
								if type(aG) == "string" then
									return RT.Caches.AssetsById[aG]
								end
							elseif _tf(aF) == "Instance" then
								local aG = aF:GetAttribute("AssetCategory")
									or aF:GetAttribute("Category")
									or aF:GetAttribute("AssetId")
									or aF.Name
								if type(aG) == "string" then
									return RT.Caches.AssetsById[aG]
								end
							end
							return nil
						end
						function aE.ResolveAssetRarityId(aF)
							if type(aF) == "table" then
								if type(aF.Rarity) == "string" and aF.Rarity ~= "" then
									return aF.Rarity
								elseif type(aF.Rarity) == "table" and aF.Rarity._id then
									return _ts(aF.Rarity._id)
								end
							elseif _tf(aF) == "Instance" then
								local aG = aF:GetAttribute("Rarity") or aF:GetAttribute("RarityId")
								if aG ~= nil and _ts(aG) ~= "" then
									return _ts(aG)
								end
							end
							local aG = aE.ResolveAssetEntry(aF)
							if type(aG) == "table" and type(aG.Rarity) == "table" and aG.Rarity._id then
								return _ts(aG.Rarity._id)
							elseif type(aG) == "table" and type(aG.Rarity) == "string" then
								return aG.Rarity
							end
							return "Common"
						end
						function aE.ResolveAssetRarityNumber(aF)
							if type(aF) == "table" and _tn(aF.RarityNumber) then
								return _tn(aF.RarityNumber) or 0
							elseif _tf(aF) == "Instance" and _tn(aF:GetAttribute("RarityNumber")) then
								return _tn(aF:GetAttribute("RarityNumber")) or 0
							end
							local aG = aE.ResolveAssetEntry(aF)
							if type(aG) == "table" and type(aG.Rarity) == "table" then
								local aH = _tn(aG.Rarity.RarityNumber)
								if aH then
									return aH
								end
							end
							local aH = aE.ResolveAssetRarityId(aF)
							if type(RT.Caches.RaritiesById[aH]) == "table" then
								local aI = _tn(RT.Caches.RaritiesById[aH].RarityNumber)
								if aI then
									return aI
								end
							end
							return ay[aH] or 1
						end
						function aE.ResolveAssetWeight(aF)
							if type(aF) == "table" then
								local w = _tn(aF.Samclp) or _tn(aF.Weight) or _tn(aF.ModelWeight)
								if w then
									return w
								end
							elseif _tf(aF) == "Instance" then
								local w = _tn(aF:GetAttribute("Weight"))
									or _tn(aF:GetAttribute("Samclp"))
									or _tn(aF:GetAttribute("ModelWeight"))
								if w then
									return w
								end
							end
							local aG = aE.ResolveAssetEntry(aF)
							if type(aG) == "table" then
								local w = _tn(aG.ModelWeight) or _tn(aG.Weight)
								if w then
									return w
								end
							end
							return 0
						end
						function aE.ResolveAssetMutation(aF)
							local aG = nil
							if type(aF) == "table" then
								aG = aF.Mutation or aF.BaseMutation or aF.Variant
							elseif _tf(aF) == "Instance" then
								aG = aF:GetAttribute("Mutation")
									or aF:GetAttribute("BaseMutation")
									or aF:GetAttribute("Variant")
							end
							if aG == nil or _ts(aG) == "" or _ts(aG) == "None" then
								local aH = aE.ResolveAssetEntry(aF)
								if type(aH) == "table" and aH.BaseMutation and _ts(aH.BaseMutation) ~= "None" then
									aG = aH.BaseMutation
								end
							end
							if aG == nil or _ts(aG) == "" then
								return "None"
							end
							return _ts(aG)
						end
						function aE.ResolveAssetDisplayName(aF)
							local aG = aE.ResolveAssetEntry(aF)
							if type(aG) == "table" and aG.DisplayName then
								return _ts(aG.DisplayName)
							end
							if type(aF) == "table" then
								return _ts(
									aF.DisplayName or aF.Name or aF.AssetCategory or aF.Category or aF.Uid or "Egg"
								)
							elseif _tf(aF) == "Instance" then
								return _ts(
									aF:GetAttribute("DisplayName") or aF:GetAttribute("AssetCategory") or aF.Name
								)
							end
							return "Egg"
						end
						function aE.GetSnapshotRecords(aF)
							local aG = aD.GetRemote("EggWorld", "AskFieldEggSnapshot")
							if not aG then
								return aF and nil or {}
							end
							local ok, aH = aD.CallRemote(aG)
							if not ok or type(aH) ~= "table" or type(aH.Records) ~= "table" then
								return aF and nil or {}
							end
							if aF ~= nil then
								for _, aI in _ip(aH.Records) do
									if type(aI) == "table" and aI.Uid == aF then
										return aI
									end
								end
								return nil
							end
							return aH.Records
						end
						function aE.GetFieldPromptCache(aF)
							local aG = os.clock()
							local aH = RT.ScannerFSM.promptCache
							if not aF and aH and (aG - aH.time) < 1.0 then
								return aH.list
							end
							local aI = {}
							local aJ = aD.GetLocalPlot()
							local aK = av:FindFirstChild("Plots")
							local aL = aD.GetCharacter()
							for _, aM in _ip(av:GetDescendants()) do
								if aM:IsA("ProximityPrompt") and aM.Enabled then
									if aL and aM:IsDescendantOf(aL) then
										continue
									end
									if aJ and aM:IsDescendantOf(aJ) then
										continue
									end
									local aN = (aM.ActionText or ""):lower()
									local aO = (aM.ObjectText or ""):lower()
									local aP = aM.Parent and aM.Parent.Name:lower() or ""
									local aQ = (aM.Name == "RpcchPctpTvv")
										or aN:find("steal", 1, _T)
										or aN:find("pick", 1, _T)
										or aN:find("grab", 1, _T)
										or aO:find("egg", 1, _T)
										or aP:find("egg", 1, _T)
									if aQ then
										local aR = aK and aM:IsDescendantOf(aK)
										if not aR or aN:find("steal", 1, _T) then
											_tin(aI, aM)
										end
									end
								end
							end
							RT.ScannerFSM.promptCache = { time = aG, list = aI }
							return aI
						end
						function aE.GetWorkspaceFieldEggModels()
							local aF = {}
							local aG = aD.GetCharacter()
							local aH = aD.GetLocalPlot()
							local aI = av:FindFirstChild("Plots")
							for _, aJ in _ip(av:GetDescendants()) do
								if (aJ:IsA("Model") or aJ:IsA("BasePart")) and aJ.Parent then
									if aG and aJ:IsDescendantOf(aG) then
										continue
									end
									if aH and aJ:IsDescendantOf(aH) then
										continue
									end
									local aK = aJ:GetAttribute("Rarity") ~= nil
										or aJ:GetAttribute("AssetCategory") ~= nil
										or aJ:GetAttribute("Uid") ~= nil
										or aJ:GetAttribute("Weight") ~= nil
										or aJ:GetAttribute("Samclp") ~= nil
									local aL = aJ.Name:lower():find("egg", 1, _T) ~= nil
									local aM = aJ:FindFirstChildWhichIsA("ProximityPrompt", _T) ~= nil
									if aK or (aL and aM) then
										if aJ:IsA("BasePart") and aJ.Parent and aJ.Parent:IsA("Model") then
											local aN = aJ.Parent:GetAttribute("Rarity") ~= nil
												or aJ.Parent:GetAttribute("AssetCategory") ~= nil
												or aJ.Parent:GetAttribute("Uid") ~= nil
											if aN then
												continue
											end
										end
										if aI and aJ:IsDescendantOf(aI) and not aM then
											continue
										end
										_tin(aF, aJ)
									end
								end
							end
							return aF
						end
						local function aF(aG, aH)
							local aI = (aG.rarityRank or 1) * 10000
							local aJ = aG.isMutated and 50000 or 0
							local aK = (aG.weight or 0) * 10
							local aL = _mn((aG.distance or 0) * 0.25, 2500)
							if aH == "Nearest" then
								return 100000 - (aG.distance or 99999) + (aG.rarityRank or 1) * 10
							elseif aH == "Heaviest" then
								return (aG.weight or 0) * 1000 + aI + aJ - aL
							elseif aH == "Mutated First" then
								return aJ * 10 + aI + aK - aL
							end
							return aI + aJ + aK - aL
						end
						function aE.ScanFieldEggs(aG)
							local aH = os.clock()
							if not aG and (aH - RT.ScannerFSM.lastScanAt) < 0.35 and #RT.ScannerFSM.records > 0 then
								return RT.ScannerFSM.records
							end
							RT.ScannerFSM.lastScanAt = aH
							RT.ScannerFSM.phase = "SCANNING"
							aE.RefreshCatalogs(_F)
							local aI = aD.GetRoot()
							local aJ = aI and aI.Position or aD.GetPlotCenterPosition()
							local aK = _ts(aB("EggPriorityMode", "Highest Rarity"))
							local aL = aE.GetSnapshotRecords(nil)
							local aM = aE.GetWorkspaceFieldEggModels()
							local aN = aE.GetFieldPromptCache(aG)
							local aO = {}
							local aP = {}
							local aQ = {}
							for _, aR in _ip(aM) do
								local aS = aD.ResolvePosition(aR)
								local aT = aD.ResolvePart(aR)
								local aU = aR:FindFirstChildWhichIsA("ProximityPrompt", _T)
								local aV = aR:GetAttribute("Uid")
								if aV ~= nil then
									aO[_ts(aV)] = { model = aR, part = aT, prompt = aU, pos = aS }
								end
								if aS then
									_tin(aP, { model = aR, part = aT, prompt = aU, pos = aS })
								end
							end
							local aR = {}
							for _, aS in _ip(aL) do
								if type(aS) == "table" then
									local aT = aS.Uid ~= nil and _ts(aS.Uid) or ""
									local aU = aT ~= "" and aO[aT] or nil
									local aV = aD.ResolvePosition(aS.Position)
									if not aU and aV then
										local aW = 12
										for _, aX in _ip(aP) do
											local d = (aX.pos - aV).Magnitude
											if d < aW then
												aW = d
												aU = aX
											end
										end
									end
									if not aU and aV then
										local aW = 12
										for _, pr in _ip(aN) do
											local aX = aD.ResolvePosition(pr.Parent)
											if aX then
												local d = (aX - aV).Magnitude
												if d < aW then
													aW = d
													aU = {
														model = pr.Parent,
														part = aD.ResolvePart(pr.Parent),
														prompt = pr,
														pos = aX,
													}
												end
											end
										end
									end
									if aU and aU.model then
										aR[aU.model] = _T
									end
									local aW = (aU and aU.pos) or aV
									local aX = aE.ResolveAssetRarityId(aS)
									local aY = ay[aX] or aE.ResolveAssetRarityNumber(aS)
									local aZ = aE.ResolveAssetWeight(aS)
									if aZ == 0 and aU and aU.model then
										aZ = aE.ResolveAssetWeight(aU.model)
									end
									local a0 = aE.ResolveAssetMutation(aS)
									if a0 == "None" and aU and aU.model then
										a0 = aE.ResolveAssetMutation(aU.model)
									end
									local a1 = aW and (aW - aJ).Magnitude or 9999
									local a2 = {
										source = "snapshot",
										uid = aT ~= "" and aT or nil,
										name = _ts(
											aS.AssetCategory
												or aS.Category
												or (aU and aU.model and aU.model.Name)
												or "Egg"
										),
										displayName = aE.ResolveAssetDisplayName(aS),
										rarity = aX,
										rarityRank = aY,
										weight = aZ,
										mutation = a0,
										isMutated = a0 ~= "None" and a0 ~= "",
										position = aW,
										distance = a1,
										model = aU and aU.model or nil,
										part = aU and aU.part or nil,
										prompt = aU and aU.prompt or nil,
										rawRecord = aS,
									}
									a2.score = aF(a2, aK)
									_tin(aQ, a2)
								end
							end
							for _, aS in _ip(aP) do
								if not aR[aS.model] then
									local aT = aE.ResolveAssetRarityId(aS.model)
									local aU = ay[aT] or aE.ResolveAssetRarityNumber(aS.model)
									local aV = aE.ResolveAssetWeight(aS.model)
									local aW = aE.ResolveAssetMutation(aS.model)
									local aX = aS.pos and (aS.pos - aJ).Magnitude or 9999
									local aY = aS.model:GetAttribute("Uid")
									local aZ = {
										source = "workspace",
										uid = aY ~= nil and _ts(aY) or nil,
										name = aS.model.Name,
										displayName = aE.ResolveAssetDisplayName(aS.model),
										rarity = aT,
										rarityRank = aU,
										weight = aV,
										mutation = aW,
										isMutated = aW ~= "None" and aW ~= "",
										position = aS.pos,
										distance = aX,
										model = aS.model,
										part = aS.part,
										prompt = aS.prompt,
										rawRecord = nil,
									}
									aZ.score = aF(aZ, aK)
									_tin(aQ, aZ)
								end
							end
							table.sort(aQ, function(a, b)
								return (a.score or 0) > (b.score or 0)
							end)
							local aS = 0
							local aT = 0
							local aU = nil
							for _, c in _ip(aQ) do
								if c.isMutated then
									aS += 1
								end
								if aE.MatchesFilter(c, _T) then
									aT += 1
								end
								if not aU or (c.rarityRank or 0) > (aU.rarityRank or 0) then
									aU = c
								end
							end
							RT.ScannerFSM.records = aQ
							RT.ScannerFSM.totalFieldEggs = #aQ
							RT.ScannerFSM.wantedCount = aT
							RT.ScannerFSM.mutatedCount = aS
							RT.ScannerFSM.rarestName = aU and aU.displayName or "None"
							RT.ScannerFSM.rarestRarity = aU and aU.rarity or "Common"
							RT.ScannerFSM.phase = "READY"
							RT.ScannerFSM.status = _sf("%d eggs (%d wanted, %d mutated)", #aQ, aT, aS)
							return aQ
						end
						function aE.MatchesFilter(aG, aH)
							if type(aG) ~= "table" then
								return _F
							end
							if aG.model and not aG.model.Parent then
								return _F
							end
							local aI = _tn(aB("EggMinWeight", 0)) or 0
							if aI > 0 and (aG.weight or 0) < aI then
								return _F
							end
							local aJ = aB("WantedMutations", {})
							local aK = _F
							if type(aJ) == "table" then
								for _, on in _pr(aJ) do
									if on then
										aK = _T
										break
									end
								end
							end
							if aK then
								local aL = aB("StealMatchAnyMutation", _T)
								if aL and aG.isMutated then
								elseif not aJ[aG.mutation] then
									return _F
								end
							end
							if not aH then
								return _T
							end
							local aL = _ts(aB("RareTier", "Mythic"))
							local aM = ay[aL] or 5
							local aN = aE.NormalizeRarityMap(aB("WantedEggRarities", aq.WantedEggRarities or {}))
							local aO = aE.NormalizeRarityMap(aB("steal_rarities", aq.steal_rarities or {}))
							if aN[aG.rarity] or aO[aG.rarity] then
								return _T
							end
							if (aG.rarityRank or 0) >= aM then
								return _T
							end
							return _F
						end
						function aE.FindBestFieldEgg(aG)
							local aH = aE.ScanFieldEggs(_T)
							for _, aI in _ip(aH) do
								if aE.MatchesFilter(aI, aG) then
									if aI.position or aI.part or aI.prompt then
										return aI
									end
								end
							end
							return nil
						end
						function aE.StepScanner(aG)
							local aH = _mx(0.5, _tn(aB("EggScanInterval", 1.5)) or 1.5)
							if RT.ScannerFSM.busy or (aG - RT.ScannerFSM.lastScanAt) < aH then
								return
							end
							RT.ScannerFSM.busy = _T
							_tks(function()
								aA("EggExt_Scanner", function()
									aE.ScanFieldEggs(_T)
								end)
								RT.ScannerFSM.busy = _F
							end)
						end
					end
					local aF = {}
					aC.Transport = aF
					do
						function aF.IsCarryingEgg()
							if aw then
								if aw:GetAttribute("IsCarrying") == _T then
									RT.TransportFSM.isCarrying = _T
									return _T
								end
							end
							local aG = aD.GetCharacter()
							if aG then
								if aG:GetAttribute("IsCarrying") == _T or aG:GetAttribute("CarryingEgg") == _T then
									RT.TransportFSM.isCarrying = _T
									return _T
								end
								for _, aH in _ip(aG:GetChildren()) do
									if aH:IsA("Tool") then
										local aI = aH.Name:lower()
										if
											aI:find("egg", 1, _T)
											or aH:GetAttribute("Rarity") ~= nil
											or aH:GetAttribute("AssetCategory") ~= nil
											or aH:GetAttribute("Uid") ~= nil
										then
											RT.TransportFSM.isCarrying = _T
											return _T
										end
									elseif
										aH:IsA("Model")
										and (aH:GetAttribute("Carried") == _T or aH.Name:lower():find("egg", 1, _T))
									then
										RT.TransportFSM.isCarrying = _T
										return _T
									end
								end
							end
							local aH = aD.GetRemote("Haul", "IsCarrying")
							if aH and aH:IsA("RemoteFunction") then
								local ok, aI = aD.CallRemote(aH)
								if ok and type(aI) == "boolean" then
									RT.TransportFSM.isCarrying = aI
									return aI
								end
							end
							RT.TransportFSM.isCarrying = _F
							return _F
						end
						function aF.IsInFieldZone()
							local aG = aD.GetRoot()
							if not aG then
								return _F
							end
							if aG.Position.X > 570 then
								RT.TransportFSM.inFieldZone = _T
								return _T
							end
							local aH = aD.GetPlotCenterPosition()
							local aI = (aG.Position - aH).Magnitude
							if aI > 115 then
								RT.TransportFSM.inFieldZone = _T
								return _T
							end
							RT.TransportFSM.inFieldZone = _F
							return _F
						end
						function aF.BindCarryListeners()
							local aG = aD.GetRemotesRoot()
							aG = aG and aG:FindFirstChild("Haul")
							if aG then
								local aH = aG:FindFirstChild("CarryChanged")
								if aH and aH:IsA("RemoteEvent") then
									aD.SafeSignalConnect(aH.OnClientEvent, function(aI, aJ)
										if type(aI) == "boolean" then
											RT.TransportFSM.isCarrying = aI
										end
										if aJ ~= nil then
											RT.TransportFSM.lastCarryUid = _ts(aJ)
										end
									end)
								end
							end
							local aH = aD.GetRemotesRoot()
							aH = aH and aH:FindFirstChild("EggWorld")
							if aH then
								local aI = aH:FindFirstChild("RarityRevealed")
								if aI and aI:IsA("RemoteEvent") then
									aD.SafeSignalConnect(aI.OnClientEvent, function()
										RT.ScannerFSM.lastScanAt = 0
									end)
								end
								local aJ = aH:FindFirstChild("ResetCountdown")
								if aJ and aJ:IsA("RemoteEvent") then
									aD.SafeSignalConnect(aJ.OnClientEvent, function()
										RT.ScannerFSM.lastScanAt = 0
									end)
								end
							end
							if aw then
								aD.SafeSignalConnect(aw.CharacterAdded, function(aI)
									RT.TransportFSM.lastChar = aI
									RT.TransportFSM.gliding = _F
									RT.TransportFSM.inFieldZone = _F
									task.defer(function()
										if aI and aI.Parent then
											local aJ = aI:WaitForChild("HumanoidRootPart", 8)
											if aJ then
												RT.TransportFSM.homePos = aD.GetPlotCenterPosition()
											end
										end
									end)
								end)
							end
						end
						function aF.TeleportTo(aG, aH)
							local aI = aD.GetRoot()
							local aJ = aD.ResolvePosition(aG)
							if not aI or not aJ then
								return _F
							end
							local aK = aH or _vn(0, 3, 0)
							local aL = aI.CFrame.Rotation
							aI.CFrame = _cf(aJ + aK) * aL
							aI.AssemblyLinearVelocity = _V3.zero
							return _T
						end
						function aF.CancelGlide(aG)
							RT.TransportFSM.gliding = _F
							RT.TransportFSM.glideDone = _T
							RT.TransportFSM.glideReason = _ts(aG or "cancelled")
						end
						function aF.StepGlide()
							local aG = RT.TransportFSM
							if not aG.gliding then
								return
							end
							local aH = aD.GetRoot()
							if not aH or not aH.Parent then
								aF.CancelGlide("no root")
								return
							end
							local aI = aG.glideFrom
							local aJ = aG.glideTo
							if not aI or not aJ then
								aF.CancelGlide("no endpoints")
								return
							end
							local aK = os.clock() - aG.glideStartAt
							local aL = _mc(aK / _mx(aG.glideDuration, 0.05), 0, 1)
							local aM = aI:Lerp(aJ, aL)
							aH.CFrame = _cf(aM) * aH.CFrame.Rotation
							aH.AssemblyLinearVelocity = _V3.zero
							if aL >= 1 then
								aG.gliding = _F
								aG.glideDone = _T
								aG.glideReason = "arrived"
							end
						end
						function aF.MoveToTarget(aG, aH, aI)
							local aJ = aD.GetRoot()
							local aK = aD.ResolvePosition(aG)
							if not aJ or not aK then
								return _F, "no target"
							end
							local aL = aH or _vn(0, 3, 0)
							local aM = aK + aL
							local aN = aD.RaycastGround(aM)
							if aN and aN.Position then
								local aO = _mx(aM.Y, aN.Position.Y + 3)
								aM = _vn(aM.X, aO, aM.Z)
							end
							local aO = aI or _ts(aB("TransportMode", "Smooth Glide"))
							local aP = (aJ.Position - aM).Magnitude
							if aO == "Instant Teleport" or (aO == "Hybrid" and aP <= 32) or aP <= 8 then
								local ok = aF.TeleportTo(aM, _V3.zero)
								return ok, ok and "teleported" or "teleport failed"
							end
							local aQ = _mx(20, _tn(aB("steal_speed", 85)) or 85)
							local aR = _mx(0.12, aP / aQ)
							local aS = RT.TransportFSM
							aS.glideFrom = aJ.Position
							aS.glideTo = aM
							aS.glideStartAt = os.clock()
							aS.glideDuration = aR
							aS.glideDone = _F
							aS.glideReason = ""
							aS.gliding = _T
							local aT = os.clock() + aR + 4.0
							while aS.gliding and not S.Unloaded and os.clock() < aT do
								_tkw(0.05)
							end
							if aS.gliding then
								aF.CancelGlide("timeout")
								return _F, "glide timeout"
							end
							return aS.glideReason == "arrived", aS.glideReason
						end
						function aF.DropCurrentEgg()
							local aG = _F
							local aH = aD.GetRemote("Haul", "DropHeldEgg")
							if aH then
								local ok = aD.CallRemote(aH)
								if ok then
									aG = _T
								end
							end
							local aI = aD.GetRemote("EggWorld", "DropFieldEgg")
							if aI then
								local ok = aD.CallRemote(aI)
								if ok then
									aG = _T
								end
							end
							local aJ = aD.GetHumanoid()
							if aJ then
								_pc(function()
									aJ:UnequipTools()
								end)
							end
							RT.TransportFSM.isCarrying = _F
							return aG
						end
						function aF.GlideHome(aG)
							local aH = aD.GetPlotCenterPosition()
							RT.TransportFSM.homePos = aH
							if aG then
								aD.Notify("Transport", "Gliding back to spawn...", "Info", 2)
							end
							local ok, aI = aF.MoveToTarget(aH, _vn(0, 3, 0))
							if ok and aG then
								aD.Notify("Transport", "Arrived at spawn", "Success", 2)
							end
							return ok, aI
						end
						function aF.FindOpenBaseSlot()
							local aG = aD.GetSaveData()
							local aH = {}
							if type(aG) == "table" and type(aG.EquippedAssets) == "table" then
								for aI in _pr(aG.EquippedAssets) do
									local aJ = _tn(aI)
									if aJ then
										aH[aJ] = _T
									end
								end
							end
							local aI = 1
							for i = 1, 24 do
								if not aH[i] then
									aI = i
									break
								end
							end
							local aJ = aD.GetLocalPlot()
							if not aJ then
								return { index = aI, model = nil, part = nil, prompt = nil }
							end
							local aK = {}
							for _, aL in _ip(aJ:GetDescendants()) do
								if aL:IsA("Model") or aL:IsA("BasePart") then
									local aM = aL.Name:lower()
									if
										aM:find("slot", 1, _T)
										or aM:find("pedestal", 1, _T)
										or aM:find("stand", 1, _T)
									then
										local aN = _tn(aL.Name:match("(%d+)"))
										local aO = aL:FindFirstChildWhichIsA("ProximityPrompt", _T)
										local aP = aD.ResolvePart(aL)
										local aQ = _F
										for _, ch in _ip(aL:GetChildren()) do
											if
												ch:GetAttribute("AssetCategory") ~= nil
												or ch:GetAttribute("Rarity") ~= nil
											then
												aQ = _T
												break
											end
										end
										local aR = aL:GetAttribute("Locked") == _T or aL:GetAttribute("Unlocked") == _F
										if aP and not aR then
											_tin(
												aK,
												{
													index = aN or 999,
													model = aL,
													part = aP,
													prompt = aO,
													occupied = aQ or (aN ~= nil and aH[aN] == _T),
												}
											)
										end
									end
								end
							end
							table.sort(aK, function(a, b)
								return a.index < b.index
							end)
							for _, aL in _ip(aK) do
								if not aL.occupied then
									return aL
								end
							end
							if aK[aI] then
								return aK[aI]
							end
							return aK[1] or { index = aI, model = aJ, part = aD.ResolvePart(aJ), prompt = nil }
						end
						function aF.EquipHeldEggTool()
							local aG = aD.GetCharacter()
							local aH = aD.GetHumanoid()
							if not aG or not aH or not aw then
								return _F
							end
							local aI = aw:FindFirstChildOfClass("Backpack")
							if aI then
								for _, aJ in _ip(aI:GetChildren()) do
									if aJ:IsA("Tool") then
										local aK = aJ.Name:lower()
										if
											aK:find("egg", 1, _T)
											or aJ:GetAttribute("Rarity") ~= nil
											or aJ:GetAttribute("AssetCategory") ~= nil
										then
											_pc(function()
												aH:EquipTool(aJ)
											end)
											local aL = aD.GetRemote("Haul", "WearEggTool")
											if aL then
												aD.CallRemote(aL, aJ)
											end
											return _T
										end
									end
								end
							end
							return _F
						end
						function aF.PlaceHeldEggInSlot()
							local aG = aF.FindOpenBaseSlot()
							if not aG then
								return _F, "no slot"
							end
							aF.EquipHeldEggTool()
							if aG.part then
								local ok = aF.MoveToTarget(aG.part, _vn(0, 3, 0))
								if not ok then
									return _F, "move to slot failed"
								end
								_tkw(0.1)
							end
							if aG.prompt and aG.prompt.Parent then
								aD.FirePrompt(aG.prompt)
							elseif aG.part then
								aD.FireTouch(aG.part)
								local cd = aG.part:FindFirstChildWhichIsA("ClickDetector", _T)
								if cd then
									aD.FireClick(cd)
								end
							end
							local aH = aD.FindRemoteByPatterns("Homestead", { "Place", "Equip", "Slot" })
								or aD.FindRemoteByPatterns("Haul", { "Place", "Slot" })
							if aH then
								aD.CallRemote(aH, aG.index)
							end
							_tkw(0.2)
							if not aF.IsCarryingEgg() then
								RT.TransportFSM.placedCount += 1
								return _T, "placed in slot " .. _ts(aG.index)
							end
							return _F, "still carrying"
						end
						function aF.StealCandidate(aG, aH)
							if type(aG) ~= "table" then
								return _F, "EXIT:no matching egg"
							end
							local aI = aG.part or aG.model or aG.position
							if not aI then
								return _F, "EXIT:no matching egg"
							end
							local aJ = RT.TransportFSM
							aJ.lastTargetName = aG.displayName or aG.name or "Egg"
							aJ.phase = "WALK_OUT"
							aJ.status = "Moving to " .. aJ.lastTargetName
							local aK, aL = aF.MoveToTarget(aI, _vn(0, 3, 0))
							if not aK then
								return _F, "EXIT:walk out failed (" .. _ts(aL) .. ")"
							end
							_tkw(0.12)
							aJ.phase = "PICKUP_CLAIM"
							aJ.status = "Claiming " .. aJ.lastTargetName
							local aM = aG.prompt
							if not aM and aG.model and aG.model.Parent then
								aM = aG.model:FindFirstChildWhichIsA("ProximityPrompt", _T)
							end
							if aM and aM.Parent then
								aD.FirePrompt(aM)
							elseif aG.part and aG.part.Parent then
								aD.FireTouch(aG.part)
								local cd = aG.part:FindFirstChildWhichIsA("ClickDetector", _T)
								if cd then
									aD.FireClick(cd)
								end
							end
							local aN = aD.GetRemote("EggWorld", "ReadFieldEgg")
							if aN and aG.uid then
								aD.CallRemote(aN, aG.uid)
							end
							local aO = os.clock()
							while os.clock() - aO < 1.2 do
								if aF.IsCarryingEgg() then
									break
								end
								_tkw(0.1)
							end
							aJ.stoleCount += 1
							aJ.phase = "WALK_HOME"
							aJ.status = "Returning home with " .. aJ.lastTargetName
							local aP = aF.GlideHome(_F)
							if not aP then
								aJ.lostCount += 1
								return _F, "EXIT:walk home failed"
							end
							if aB("AutoPlaceInSlot", _T) and aF.IsCarryingEgg() then
								aJ.phase = "PLACE_IN_SLOT"
								aJ.status = "Placing in open base slot"
								aF.PlaceHeldEggInSlot()
							end
							aJ.phase = "IDLE"
							aJ.status = "Stole " .. aJ.lastTargetName
							if aH then
								aD.Notify(
									"Steal Egg",
									"Stole: " .. aJ.lastTargetName .. " (" .. _ts(aG.rarity) .. ")",
									"Success",
									3
								)
							end
							return _T, aJ.lastTargetName .. " (" .. _ts(aG.rarity) .. ")"
						end
						function aF.StealNearestWantedEgg(aG, aH)
							local aI = _mx(1, _tn(aB("StealMaxRetries", 3)) or 3)
							local aJ = aE.FindBestFieldEgg(aG)
							if not aJ then
								if aH then
									aD.Notify("Steal Egg", "EXIT:no matching egg", "Info", 3)
								end
								return _F, "EXIT:no matching egg"
							end
							local ok, aK = aF.StealCandidate(aJ, aH)
							if not ok then
								RT.TransportFSM.retryCount += 1
								if RT.TransportFSM.retryCount >= aI then
									RT.TransportFSM.retryCount = 0
									if aH then
										aD.Notify("Steal Egg", "EXIT:egg lost too many times", "Error", 3)
									end
									return _F, "EXIT:egg lost too many times"
								end
							else
								RT.TransportFSM.retryCount = 0
							end
							return ok, aK
						end
						function aF.StepAutoSteal(aG)
							local aH = aB("AutoStealEggs", _F) or aB("steal_enabled", _F)
							if not aH then
								return
							end
							local aI = RT.TransportFSM
							if aI.busy or (aG - aI.lastStealAt) < 1.25 then
								return
							end
							aI.busy = _T
							aI.lastStealAt = aG
							_tks(function()
								aA("EggExt_AutoSteal", function()
									local aJ = aB("RareEggHunter", _F) or aB("steal_rarehunter", _F)
									aF.StealNearestWantedEgg(aJ, _F)
								end)
								aI.busy = _F
							end)
						end
					end
					local aG = {}
					aC.Collector = aG
					do
						function aG.FindPlotCoinPads()
							local aH = aD.GetLocalPlot()
							if not aH then
								return {}
							end
							local aI = {}
							local aJ = {}
							for _, aK in _ip(aH:GetDescendants()) do
								local aL = aK.Name:lower()
								local aM = aL:find("collect", 1, _T)
									or aL:find("coin", 1, _T)
									or aL:find("cash", 1, _T)
									or aL:find("money", 1, _T)
									or aL:find("earning", 1, _T)
									or aL:find("claim", 1, _T)
								if aK:IsA("TouchTransmitter") and aK.Parent and aK.Parent:IsA("BasePart") then
									local aN = aK.Parent.Name:lower()
									if
										aN:find("collect", 1, _T)
										or aN:find("coin", 1, _T)
										or aN:find("cash", 1, _T)
										or aN:find("money", 1, _T)
										or aN:find("pad", 1, _T)
										or aN:find("claim", 1, _T)
									then
										if not aJ[aK.Parent] then
											aJ[aK.Parent] = _T
											_tin(aI, { inst = aK.Parent, kind = "touch", part = aK.Parent })
										end
									end
								elseif aM and (aK:IsA("BasePart") or aK:IsA("Model")) then
									local aN = aD.ResolvePart(aK)
									local aO = aK:FindFirstChildWhichIsA("ProximityPrompt", _T)
									local cd = aK:FindFirstChildWhichIsA("ClickDetector", _T)
									if aN and not aJ[aN] then
										aJ[aN] = _T
										_tin(
											aI,
											{
												inst = aK,
												kind = aO and "prompt" or (cd and "click" or "touch"),
												part = aN,
												prompt = aO,
												click = cd,
											}
										)
									end
								end
							end
							RT.CollectorFSM.lastPadCount = #aI
							return aI
						end
						function aG.CollectAllBaseCoins(aH)
							local aI = RT.CollectorFSM
							aI.phase = "COLLECTING_COINS"
							local aJ = 0
							local aK = aD.GetRemote("Homestead", "AskCollect")
								or aD.FindRemoteByPatterns("Homestead", { "Collect", "ClaimCoin", "CollectCash" })
							if aK then
								local ok = aD.CallRemote(aK)
								if ok then
									aJ += 1
								end
							end
							local aL = aG.FindPlotCoinPads()
							local aM = aD.GetRoot()
							local aN = _tn(aB("ClaimRadius", 75)) or 75
							for _, aO in _ip(aL) do
								if aO.prompt and aO.prompt.Parent then
									if aD.FirePrompt(aO.prompt) then
										aJ += 1
									end
								elseif aO.click and aO.click.Parent then
									if aD.FireClick(aO.click) then
										aJ += 1
									end
								elseif aO.part and aO.part.Parent then
									local aP = not aM or (aM.Position - aO.part.Position).Magnitude <= _mx(aN, 250)
									if aP and aD.FireTouch(aO.part) then
										aJ += 1
									end
								end
							end
							aI.collectCount += aJ
							aI.phase = "IDLE"
							aI.status = _sf("Collected (%d pads/calls)", aJ)
							if aH then
								if aJ > 0 then
									aD.Notify("Base Collect", "Swept " .. _ts(aJ) .. " coin collector(s)", "Success", 2)
								else
									aD.Notify("Base Collect", "No coin collectors found on plot", "Info", 2)
								end
							end
							return aJ
						end
						function aG.ClaimRewardsAndAway(aH)
							local aI = RT.CollectorFSM
							aI.phase = "CLAIMING_REWARDS"
							local aJ = 0
							local aK = aD.GetRemote("", "AskRedeemAll")
								or aD.FindRemoteByPatterns("", { "AskRedeemAll", "RedeemAll" })
							if aK then
								local ok, aL = aD.CallRemote(aK)
								if ok then
									if type(aL) == "number" then
										aJ += aL
									elseif aL == _T then
										aJ += 1
									elseif type(aL) == "table" then
										aJ += _tn(aL.Count or aL.Claimed or #aL) or 1
									end
								end
							end
							local aL = aD.GetRemote("", "RedeemPerk") or aD.FindRemoteByPatterns("", { "RedeemPerk" })
							if aL then
								local ok, aM = aD.CallRemote(aL)
								if ok and aM then
									aJ += 1
								end
							end
							local aM = aD.FindRemoteByPatterns("Homestead", { "AwayEarnings", "ClaimAway" })
								or aD.FindRemoteByPatterns("", { "AwayEarnings", "ClaimAwayEarnings" })
							if aM then
								local ok, aN = aD.CallRemote(aM)
								if ok and aN then
									aJ += 1
								end
							end
							aI.claimCount += aJ
							aI.phase = "IDLE"
							aI.status = aJ > 0 and ("Claimed " .. _ts(aJ) .. " reward(s)") or "Nothing claimable"
							if aH then
								if aJ > 0 then
									aD.Notify("Claim", "Claimed " .. _ts(aJ) .. " reward(s)", "Success", 3)
								else
									aD.Notify("Claim", "Nothing claimable", "Info", 2)
								end
							end
							return aJ
						end
						function aG.StepCollector(aH)
							local aI = aB("AutoCollectCoins", _F)
							local aJ = aB("AutoClaimAway", _F)
							if not aI and not aJ then
								return
							end
							local aK = _mx(1.0, _tn(aB("claim_interval", 5.0)) or 5.0)
							local aL = RT.CollectorFSM
							if aL.busy then
								return
							end
							if aI and (aH - aL.lastCollectAt) >= aK then
								aL.busy = _T
								aL.lastCollectAt = aH
								_tks(function()
									aA("EggExt_CollectCoins", function()
										aG.CollectAllBaseCoins(_F)
									end)
									aL.busy = _F
								end)
								return
							end
							if aJ and (aH - aL.lastClaimAt) >= _mx(5.0, aK) then
								aL.busy = _T
								aL.lastClaimAt = aH
								_tks(function()
									aA("EggExt_ClaimAway", function()
										aG.ClaimRewardsAndAway(_F)
									end)
									aL.busy = _F
								end)
							end
						end
					end
					local aH = {}
					aC.SlotsAndHatch = aH
					do
						function aH.FindPlotEggSlots()
							local aI = aD.GetLocalPlot()
							if not aI then
								return {}
							end
							local aJ = {}
							for _, aK in _ip(aI:GetDescendants()) do
								if aK:IsA("Model") or aK:IsA("BasePart") then
									local aL = aK.Name:lower()
									if aL:find("slot", 1, _T) or aL:find("egg", 1, _T) or aL:find("nest", 1, _T) then
										local aM = aK:FindFirstChildWhichIsA("ProximityPrompt", _T)
										if aM then
											local aN = (aM.ActionText or ""):lower()
											local aO = (aM.ObjectText or ""):lower()
											local aP = aK:GetAttribute("Ready") == _T
												or aK:GetAttribute("CanHatch") == _T
												or (_tn(aK:GetAttribute("ReadyAt")) or math.huge) <= os.time()
											_tin(
												aJ,
												{
													inst = aK,
													prompt = aM,
													action = aN,
													objectText = aO,
													isReady = aP or aN:find("hatch", 1, _T) ~= nil,
													isUpgrade = aN:find("upgrade", 1, _T) ~= nil
														or aN:find("unlock", 1, _T) ~= nil
														or aN:find("buy", 1, _T) ~= nil,
												}
											)
										end
									end
								end
							end
							RT.SlotsFSM.totalSlots = #aJ
							return aJ
						end
						function aH.HatchReadyEggs(aI)
							local aJ = RT.HatchSellFSM
							aJ.phase = "HATCHING"
							local aK = 0
							for _, aL in _ip(aH.FindPlotEggSlots()) do
								if aL.isReady and aL.prompt and aL.prompt.Parent then
									if aD.FirePrompt(aL.prompt) then
										aK += 1
									end
								end
							end
							local aL = aD.FindRemoteByPatterns("Haul", { "BeginHatch" })
								or aD.FindRemoteByPatterns("", { "BeginHatch" })
							local aM = aD.FindRemoteByPatterns("Haul", { "FinishHatch" })
								or aD.FindRemoteByPatterns("", { "FinishHatch" })
							local aN = aD.FindRemoteByPatterns("", { "HatchEgg", "Hatch" })
							if aL then
								local ok = aD.CallRemote(aL)
								if ok then
									aK += 1
								end
							end
							if aM then
								local ok, aO = aD.CallRemote(aM)
								if ok and aO then
									aK += 1
								end
							end
							if not aL and not aM and aN then
								local ok = aD.CallRemote(aN)
								if ok then
									aK += 1
								end
							end
							aJ.hatchCount += aK
							aJ.phase = "IDLE"
							aJ.status = aK > 0 and ("Hatched " .. _ts(aK) .. " egg(s)") or "Nothing ready to hatch"
							if aI then
								if aK > 0 then
									aD.Notify("Auto Hatch", "Hatched " .. _ts(aK) .. " egg(s)", "Success", 3)
								else
									aD.Notify("Auto Hatch", "Nothing ready to hatch", "Info", 2)
								end
							end
							return aK
						end
						function aH.IsProtectedItem(aI)
							if type(aI) ~= "table" then
								return _F
							end
							if aI.Locked == _T or aI.Favorite == _T or aI.Favorited == _T or aI.Equipped == _T then
								return _T
							end
							if aB("ProtectMutatedFromSell", _T) then
								local aJ = aE.ResolveAssetMutation(aI)
								if aJ ~= "None" and aJ ~= "" then
									return _T
								end
							end
							local aJ = _tn(aB("SellExcludeWeight", 0)) or 0
							if aJ > 0 then
								local w = aE.ResolveAssetWeight(aI)
								if w >= aJ then
									return _T
								end
							end
							return _F
						end
						function aH.SellUnplacedEggs(aI)
							local aJ = RT.HatchSellFSM
							aJ.phase = "SELLING_EGGS"
							local aK = 0
							local aL = aE.NormalizeRarityMap(aB("SellRarities", aq.SellRarities or {}))
							local aM = aD.GetRemote("Haul", "WriteAutoSell")
							if aM then
								local ok, aN = aD.CallRemote(aM, aL)
								if ok then
									if type(aN) == "number" then
										aK += aN
									elseif aN == _T then
										aK += 1
									end
								end
							end
							local aN = aD.GetSaveData()
							local aO = type(aN) == "table" and (aN.EggInventory or aN.Eggs)
							local aP = aD.FindRemoteByPatterns("Haul", { "SellEgg" })
								or aD.FindRemoteByPatterns("", { "SellEgg" })
							if type(aO) == "table" and aP then
								for aQ, aR in _pr(aO) do
									if type(aR) == "table" and not aH.IsProtectedItem(aR) then
										local aS = aE.ResolveAssetRarityId(aR)
										if aL[aS] then
											local aT = aR.Uid or aR.Id or aQ
											local ok = aD.CallRemote(aP, aT)
											if ok then
												aK += 1
											end
										end
									end
								end
							end
							aJ.eggSellCount += aK
							aJ.phase = "IDLE"
							aJ.status = aK > 0 and ("Sold " .. _ts(aK) .. " egg(s)") or "No unplaced eggs to sell"
							if aI then
								if aK > 0 then
									aD.Notify("Sell Eggs", "Sold " .. _ts(aK) .. " egg(s)", "Success", 3)
								else
									aD.Notify("Sell Eggs", "No unplaced eggs to sell", "Info", 2)
								end
							end
							return aK
						end
						function aH.SellFilteredPets(aI)
							local aJ = RT.HatchSellFSM
							aJ.phase = "SELLING_PETS"
							local aK = 0
							local aL = aE.NormalizeRarityMap(aB("SellRarities", aq.SellRarities or {}))
							local aM = aD.GetRemote("Haul", "SellPet") or aD.FindRemoteByPatterns("", { "SellPet" })
							local aN = aD.GetSaveData()
							local aO = {}
							if type(aN) == "table" and type(aN.EquippedAssets) == "table" then
								for _, aP in _pr(aN.EquippedAssets) do
									aO[_ts(aP)] = _T
								end
							end
							local aP = type(aN) == "table" and (aN.PetSatchel or aN.Pets)
							if type(aP) == "table" and aM then
								for aQ, aR in _pr(aP) do
									if type(aR) == "table" then
										local aS = aR.Uid or aR.Id or aQ
										if not aO[_ts(aS)] and not aH.IsProtectedItem(aR) then
											local aT = aE.ResolveAssetRarityId(aR)
											if aL[aT] then
												local ok = aD.CallRemote(aM, aS)
												if ok then
													aK += 1
												end
											end
										end
									end
								end
							elseif aM then
								local ok, aQ = aD.CallRemote(aM, aL)
								if ok and type(aQ) == "number" then
									aK += aQ
								elseif ok and aQ == _T then
									aK += 1
								end
							end
							aJ.petSellCount += aK
							aJ.phase = "IDLE"
							aJ.status = aK > 0 and ("Sold " .. _ts(aK) .. " pet(s)") or "Nothing to sell"
							if aI then
								if aK > 0 then
									aD.Notify("Sell", "Sold " .. _ts(aK) .. " pet(s)", "Success", 3)
								else
									aD.Notify("Sell", "Nothing to sell", "Info", 2)
								end
							end
							return aK
						end
						function aH.EquipBestPets(aI)
							local aJ = RT.HatchSellFSM
							aJ.phase = "EQUIPPING_BEST"
							local aK = _F
							local aL = aD.GetRemote("Haul", "AswdTseb")
							if aL then
								local ok, aM = aD.CallRemote(aL)
								if ok and (aM == _T or aM == nil) then
									aK = _T
								end
							end
							if not aK then
								local aM = aD.FindRemoteByPatterns("", { "EquipBest" })
								if aM then
									local ok = aD.CallRemote(aM)
									if ok then
										aK = _T
									end
								end
							end
							local aM = aD.GetSaveData()
							if type(aM) == "table" and type(aM.EquippedAssets) == "table" then
								local aN = 0
								for _ in _pr(aM.EquippedAssets) do
									aN += 1
								end
								RT.SlotsFSM.occupiedSlots = aN
							end
							if aK then
								aJ.equipCount += 1
							end
							aJ.phase = "IDLE"
							aJ.status = aK and "Equipped best pets" or "Equip Best failed"
							if aI then
								if aK then
									aD.Notify("Equip Best", "Equipped best pets", "Success", 2)
								else
									aD.Notify("Equip Best", "Equip Best remote unavailable", "Error", 2)
								end
							end
							return aK
						end
						function aH.UpgradeBaseAndSlots(aI)
							local aJ = RT.SlotsFSM
							aJ.phase = "UPGRADING"
							local aK = 0
							local aL = aD.GetRemote("Homestead", "AskBaseTierRaise")
								or aD.GetRemote("Homestead", "AskTierRaise")
							if aL then
								local ok = aD.CallRemote(aL)
								if ok then
									aK += 1
									aJ.tierUpgradeCount += 1
								end
							end
							local aM = aD.GetRemote("PenRoster", "AskWearLimit")
							if aM then
								local ok, aN = aD.CallRemote(aM)
								if ok and aN == _T then
									aK += 1
									aJ.wearLimitCount += 1
								end
							end
							for _, aN in _ip(aH.FindPlotEggSlots()) do
								if aN.isUpgrade and aN.prompt and aN.prompt.Parent then
									if aD.FirePrompt(aN.prompt) then
										aK += 1
										aJ.slotUnlockCount += 1
									end
								end
							end
							local aN = aD.GetLocalPlot()
							if aN then
								for _, aO in _ip(aN:GetDescendants()) do
									local aP = aO.Name:lower()
									if
										(
											aP:find("buyslot", 1, _T)
											or aP:find("unlockslot", 1, _T)
											or aP:find("slotupgrade", 1, _T)
										) and (aO:IsA("BasePart") or aO:IsA("Model"))
									then
										local aQ = aO:FindFirstChildWhichIsA("ProximityPrompt", _T)
										if aQ and aD.FirePrompt(aQ) then
											aK += 1
											aJ.slotUnlockCount += 1
										elseif aD.FireTouch(aO) then
											aK += 1
											aJ.slotUnlockCount += 1
										end
									end
								end
							end
							aJ.phase = "IDLE"
							aJ.status = aK > 0 and ("Upgraded (" .. _ts(aK) .. " actions)") or "Up to date"
							if aI then
								if aK > 0 then
									aD.Notify(
										"Slot Upgrades",
										"Triggered " .. _ts(aK) .. " base/slot upgrade(s)",
										"Success",
										3
									)
								else
									aD.Notify("Slot Upgrades", "No upgrades available", "Info", 2)
								end
							end
							return aK
						end
						function aH.StepSlotsAndHatch(aI)
							local aJ = RT.SlotsFSM
							local aK = RT.HatchSellFSM
							local aL = _mx(1.5, _tn(aB("SlotUpgradeInterval", 6.0)) or 6.0)
							if aB("AutoUpgradeBaseSlots", _F) and not aJ.busy and (aI - aJ.lastUpgradeAt) >= aL then
								aJ.busy = _T
								aJ.lastUpgradeAt = aI
								_tks(function()
									aA("EggExt_UpgradeSlots", function()
										aH.UpgradeBaseAndSlots(_F)
									end)
									aJ.busy = _F
								end)
							end
							local aM = _mx(0.8, _tn(aB("HatchInterval", 2.0)) or 2.0)
							if aB("AutoHatchFinish", _F) and not aK.busy and (aI - aK.lastHatchAt) >= aM then
								aK.busy = _T
								aK.lastHatchAt = aI
								_tks(function()
									aA("EggExt_AutoHatchFinish", function()
										aH.HatchReadyEggs(_F)
									end)
									aK.busy = _F
								end)
							end
						end
					end
					local aI = {}
					aC.DefenseAndRebirth = aI
					do
						function aI.FindBaseDefenseControls()
							local aJ = aD.GetLocalPlot()
							local aK = {
								prompts = {},
								clicks = {},
								touches = {},
								remote = aD.FindRemoteByPatterns(
									"Homestead",
									{ "Lock", "Shield", "Defense", "Barrier" }
								) or aD.FindRemoteByPatterns(
									"",
									{ "LockBase", "ToggleLock", "ActivateShield", "AskLockBase" }
								),
							}
							if not aJ then
								return aK
							end
							for _, aL in _ip(aJ:GetDescendants()) do
								local aM = aL.Name:lower()
								if
									aM:find("lock", 1, _T)
									or aM:find("shield", 1, _T)
									or aM:find("laser", 1, _T)
									or aM:find("defense", 1, _T)
									or aM:find("barrier", 1, _T)
								then
									local aN = aL:IsA("ProximityPrompt") and aL
										or aL:FindFirstChildWhichIsA("ProximityPrompt", _T)
									local cd = aL:IsA("ClickDetector") and aL
										or aL:FindFirstChildWhichIsA("ClickDetector", _T)
									if aN then
										_tin(aK.prompts, aN)
									elseif cd then
										_tin(aK.clicks, cd)
									elseif aL:IsA("BasePart") and aL:FindFirstChildOfClass("TouchTransmitter") then
										_tin(aK.touches, aL)
									end
								end
							end
							return aK
						end
						function aI.IsBaseLocked()
							local aJ = aD.GetLocalPlot()
							if not aJ then
								return _F
							end
							local aK = aJ:GetAttribute("Locked")
								or aJ:GetAttribute("IsLocked")
								or aJ:GetAttribute("ShieldActive")
							if aK == _T then
								return _T
							end
							for _, aL in _ip(aJ:GetDescendants()) do
								if aL:IsA("BoolValue") then
									local aM = aL.Name:lower()
									if (aM:find("lock", 1, _T) or aM:find("shield", 1, _T)) and aL.Value == _T then
										return _T
									end
								elseif aL:IsA("BasePart") then
									local aM = aL.Name:lower()
									if
										(
											aM:find("laser", 1, _T)
											or aM:find("shield", 1, _T)
											or aM:find("barrier", 1, _T)
										)
										and aL.CanCollide == _T
										and aL.Transparency < 0.95
									then
										return _T
									end
								end
							end
							return _F
						end
						function aI.LockBase(aJ)
							local aK = RT.DefenseFSM
							aK.phase = "LOCKING_BASE"
							local aL = aI.FindBaseDefenseControls()
							local aM = 0
							if aL.remote then
								local ok = aD.CallRemote(aL.remote, _T)
								if ok then
									aM += 1
								end
							end
							for _, aN in _ip(aL.prompts) do
								if aD.FirePrompt(aN) then
									aM += 1
								end
							end
							for _, cd in _ip(aL.clicks) do
								if aD.FireClick(cd) then
									aM += 1
								end
							end
							for _, aN in _ip(aL.touches) do
								if aD.FireTouch(aN) then
									aM += 1
								end
							end
							aK.isLocked = aI.IsBaseLocked()
							if aM > 0 then
								aK.lockCount += 1
								aK.lastLockAt = os.clock()
							end
							aK.phase = "IDLE"
							aK.status = aK.isLocked and "Base Locked" or (
									aM > 0 and "Lock triggered" or "No lock control"
								)
							if aJ then
								if aM > 0 then
									aD.Notify("Base Defense", "Base lock triggered (" .. _ts(aM) .. ")", "Success", 2)
								else
									aD.Notify("Base Defense", "No base lock button or remote found", "Info", 2)
								end
							end
							return aM > 0
						end
						function aI.ScanIntruders()
							local aJ = aD.GetPlotCenterPosition()
							local aK = _tn(aB("IntruderRadius", 45)) or 45
							local aL = {}
							for _, aM in _ip(as:GetPlayers()) do
								if aM ~= aw and aM.Character and aM.Character.Parent then
									local aN = aM.Character:FindFirstChild("HumanoidRootPart")
									if aN and aN:IsA("BasePart") then
										local aO = (aN.Position - aJ).Magnitude
										if aO <= aK then
											_tin(
												aL,
												{
													player = aM,
													name = aM.DisplayName ~= "" and aM.DisplayName or aM.Name,
													username = aM.Name,
													distance = aO,
													position = aN.Position,
												}
											)
										end
									end
								end
							end
							table.sort(aL, function(a, b)
								return a.distance < b.distance
							end)
							local aM = RT.DefenseFSM
							aM.intruderCount = #aL
							if aL[1] then
								aM.nearestIntruder = aL[1].name
								aM.nearestDistance = aL[1].distance
							else
								aM.nearestIntruder = ""
								aM.nearestDistance = 9999
							end
							return aL
						end
						function aI.ReadPlayerCash()
							local aJ = aD.GetSaveData()
							if type(aJ) == "table" then
								local aK = _tn(aJ.Money) or _tn(aJ.Cash) or _tn(aJ.Coins)
								if aK then
									RT.RebirthFSM.currentCash = aK
									return aK
								end
							end
							if aw then
								local ls = aw:FindFirstChild("leaderstats")
								if ls then
									for _, aK in _ip({ "Money", "Cash", "Coins", "Gold" }) do
										local aL = ls:FindFirstChild(aK)
										if aL and aL:IsA("ValueBase") then
											local aM = aD.ParseNumber(aL.Value)
											RT.RebirthFSM.currentCash = aM
											return aM
										end
									end
								end
							end
							return 0
						end
						function aI.ReadRebirthCount()
							local aJ = aD.GetSaveData()
							if type(aJ) == "table" then
								local rb = _tn(aJ.Rebirths) or _tn(aJ.Rebirth)
								if rb then
									RT.RebirthFSM.currentRebirths = rb
									return rb
								end
							end
							if aw then
								local ls = aw:FindFirstChild("leaderstats")
								if ls then
									local aK = ls:FindFirstChild("Rebirths") or ls:FindFirstChild("Rebirth")
									if aK and aK:IsA("ValueBase") then
										local aL = _tn(aK.Value) or 0
										RT.RebirthFSM.currentRebirths = aL
										return aL
									end
								end
							end
							return 0
						end
						function aI.FindRebirthControls()
							local aJ = aD.FindRemoteByPatterns("Homestead", { "Rebirth", "AskRebirth" })
								or aD.FindRemoteByPatterns("", { "Rebirth", "AskRebirth", "PerformRebirth" })
							local aK = aD.GetLocalPlot()
							local aL = nil
							local aM = nil
							local aN = aK or av
							for _, aO in _ip(aN:GetDescendants()) do
								if
									aO.Name:lower():find("rebirth", 1, _T) and (aO:IsA("BasePart") or aO:IsA("Model"))
								then
									aM = aD.ResolvePart(aO)
									aL = aO:FindFirstChildWhichIsA("ProximityPrompt", _T)
									if aL or aM then
										break
									end
								end
							end
							return { remote = aJ, prompt = aL, part = aM }
						end
						function aI.CanRebirth()
							local aJ = aI.ReadPlayerCash()
							local aK = _tn(aB("RebirthMinCash", 0)) or 0
							local ok = aJ >= aK
							RT.RebirthFSM.canRebirth = ok
							return ok
						end
						function aI.AttemptRebirth(aJ)
							local aK = RT.RebirthFSM
							aK.phase = "REBIRTHING"
							local aL = aI.ReadRebirthCount()
							local aM = aI.FindRebirthControls()
							local aN = _F
							if aM.remote then
								local ok = aD.CallRemote(aM.remote)
								if ok then
									aN = _T
								end
							end
							if not aN and aM.prompt and aM.prompt.Parent then
								aN = aD.FirePrompt(aM.prompt)
							end
							if not aN and aM.part and aM.part.Parent then
								aN = aD.FireTouch(aM.part)
							end
							_tkw(0.25)
							local aO = aI.ReadRebirthCount()
							if aO > aL or aN then
								aK.rebirthCount += 1
								if aB("RebirthRelockBase", _T) then
									_tkd(0.5, function()
										if not S.Unloaded then
											aI.LockBase(_F)
										end
									end)
								end
							end
							aK.phase = "IDLE"
							aK.status = aN and ("Rebirth attempted (" .. _ts(aO) .. ")") or "Rebirth unavailable"
							if aJ then
								if aN then
									aD.Notify("Rebirth", "Rebirth requested (current: " .. _ts(aO) .. ")", "Success", 3)
								else
									aD.Notify("Rebirth", "No rebirth remote or pad found", "Info", 2)
								end
							end
							return aN
						end
						function aI.StepDefense(aJ)
							local aK = aB("AutoBaseLock", _F)
							local aL = aB("IntruderAlert", _F)
							if not aK and not aL then
								return
							end
							local aM = _mx(0.75, _tn(aB("BaseLockInterval", 2.0)) or 2.0)
							local aN = RT.DefenseFSM
							if aN.busy or (aJ - aN.lastCheckAt) < aM then
								return
							end
							aN.busy = _T
							aN.lastCheckAt = aJ
							_tks(function()
								aA("EggExt_Defense", function()
									aN.isLocked = aI.IsBaseLocked()
									local aO = aI.ScanIntruders()
									if aL and #aO > 0 and (aJ - aN.lastAlertAt) >= 6.0 then
										aN.lastAlertAt = aJ
										local aP = aO[1]
										aD.Notify(
											"Intruder Alert",
											_sf("%s is %.1f studs from your plot!", aP.name, aP.distance),
											"Warning",
											3
										)
									end
									if aK and not aN.isLocked then
										if #aO > 0 or (aJ - aN.lastLockAt) >= 10.0 then
											aI.LockBase(_F)
										end
									end
								end)
								aN.busy = _F
							end)
						end
						function aI.StepRebirth(aJ)
							if not aB("AutoRebirth", _F) then
								return
							end
							local aK = _mx(2.0, _tn(aB("RebirthInterval", 8.0)) or 8.0)
							local aL = RT.RebirthFSM
							if aL.busy or (aJ - aL.lastCheckAt) < aK then
								return
							end
							aL.busy = _T
							aL.lastCheckAt = aJ
							_tks(function()
								aA("EggExt_Rebirth", function()
									if aI.CanRebirth() then
										aI.AttemptRebirth(_F)
									end
								end)
								aL.busy = _F
							end)
						end
					end
					local UI = {}
					aC.UI = UI
					do
						local function aJ(aK)
							if type(aK) ~= "string" or aK == "" then
								return _F
							end
							local aL = an and an.Options
							local aM = an and an.Toggles
							if aL and aL[aK] ~= nil then
								return _T
							end
							if aM and aM[aK] ~= nil then
								return _T
							end
							return _F
						end
						local function aK(aL, aM, aN)
							if not aL or aJ(aM) then
								return nil
							end
							local aO = aL:AddToggle(aM, aN)
							RT.RegisteredControls[aM] = aO
							return aO
						end
						local function aL(aM, aN, aO)
							if not aM or aJ(aN) then
								return nil
							end
							local aP = aM:AddDropdown(aN, aO)
							RT.RegisteredControls[aN] = aP
							return aP
						end
						local function aM(aN, aO, aP)
							if not aN or aJ(aO) then
								return nil
							end
							local aQ = aN:AddSlider(aO, aP)
							RT.RegisteredControls[aO] = aQ
							return aQ
						end
						local function aN(aO, aP, aQ)
							if not aO or aJ(aP) then
								return nil
							end
							local aR = aO:AddInput(aP, aQ)
							RT.RegisteredControls[aP] = aR
							return aR
						end
						function UI.AttachMissingControls()
							local aO = ap.EggTab or am.EggTab
							if not aO or type(aO.AddGroupbox) ~= "function" then
								return
							end
							aE.RefreshCatalogs(_F)
							local aP = aO:AddGroupbox("Egg & Mutation Scanner", "search")
							if aP then
								RT.StatusLabels.Scanner = aP:AddLabel("Scanner: Idle")
								aL(aP, "steal_rarities", {
									Text = "Scanner Rarities",
									Description = "Additional egg rarities matched by the scanner",
									Values = ax,
									Default = aq.steal_rarities,
									Multi = _T,
									Callback = function(aQ)
										if type(aQ) == "table" then
											aq.steal_rarities = aQ
										end
									end,
								})
								aL(aP, "WantedMutations", {
									Text = "Wanted Mutations",
									Description = "Only target eggs with these mutations (empty = all)",
									Values = RT.Caches.MutationList,
									Default = aq.WantedMutations,
									Multi = _T,
									Callback = function(aQ)
										if type(aQ) == "table" then
											aq.WantedMutations = aQ
										end
									end,
								})
								aK(aP, "StealMatchAnyMutation", {
									Text = "Prioritize Any Mutated Egg",
									Description = "Always allow mutated eggs past mutation filter",
									Default = aq.StealMatchAnyMutation,
									Callback = function(aQ)
										aq.StealMatchAnyMutation = aQ == _T
									end,
								})
								aM(aP, "EggMinWeight", {
									Text = "Minimum Weight (kg)",
									Default = aq.EggMinWeight or 0,
									Min = 0,
									Max = 500,
									Decimals = 0,
									Suffix = " kg",
									Callback = function(aQ)
										aq.EggMinWeight = _tn(aQ) or 0
									end,
								})
								aL(aP, "EggPriorityMode", {
									Text = "Scan Priority Mode",
									Values = { "Highest Rarity", "Nearest", "Heaviest", "Mutated First" },
									Default = aq.EggPriorityMode or "Highest Rarity",
									Callback = function(aQ)
										aq.EggPriorityMode = _ts(aQ or "Highest Rarity")
									end,
								})
								aM(aP, "EggScanInterval", {
									Text = "Scan Interval (s)",
									Default = aq.EggScanInterval or 1.5,
									Min = 0.5,
									Max = 10,
									Decimals = 1,
									Suffix = " s",
									Callback = function(aQ)
										aq.EggScanInterval = _tn(aQ) or 1.5
									end,
								})
								aP:AddButton({
									Text = "Scan Field Eggs Now",
									Description = "Queries AskFieldEggSnapshot and Workspace field eggs",
									Callback = function()
										local aQ = aE.ScanFieldEggs(_T)
										local aR = aQ[1]
										if aR then
											aD.Notify(
												"Egg Scanner",
												_sf(
													"Found %d egg(s). Top: %s [%s, %.1fkg, %s]",
													#aQ,
													aR.displayName,
													aR.rarity,
													aR.weight or 0,
													aR.mutation or "None"
												),
												"Success",
												4
											)
										else
											aD.Notify("Egg Scanner", "No field eggs detected", "Info", 3)
										end
									end,
								})
							end
							local aQ = aO:AddGroupbox("Field Pickup & Transport", "navigation")
							if aQ then
								RT.StatusLabels.Transport = aQ:AddLabel("Transport: Idle")
								aK(aQ, "AutoStealEggs", {
									Text = "Auto Steal & Transport",
									Description = "Glides to best matching field egg, claims, and carries home",
									Default = aq.AutoStealEggs,
									Callback = function(aR)
										aq.AutoStealEggs = aR == _T
										aq.steal_enabled = aR == _T
										if not aR then
											aF.CancelGlide("toggle off")
											RT.TransportFSM.phase = "IDLE"
											RT.TransportFSM.status = "Idle"
										end
									end,
								})
								aM(aQ, "steal_speed", {
									Text = "Glide Speed",
									Description = "Smooth glide speed in studs per second",
									Default = aq.steal_speed or 85,
									Min = 20,
									Max = 250,
									Decimals = 0,
									Suffix = " sps",
									Callback = function(aR)
										aq.steal_speed = _tn(aR) or 85
									end,
								})
								aL(aQ, "TransportMode", {
									Text = "Transport Mode",
									Values = { "Smooth Glide", "Instant Teleport", "Hybrid" },
									Default = aq.TransportMode or "Smooth Glide",
									Callback = function(aR)
										aq.TransportMode = _ts(aR or "Smooth Glide")
									end,
								})
								aK(aQ, "AutoPlaceInSlot", {
									Text = "Auto Place in Open Slot",
									Description = "Places carried egg into your first open base slot",
									Default = aq.AutoPlaceInSlot,
									Callback = function(aR)
										aq.AutoPlaceInSlot = aR == _T
									end,
								})
								aK(aQ, "ZeroHoldPrompts", {
									Text = "Instant Hold Prompts",
									Description = "Sets HoldDuration to 0 on field and slot prompts",
									Default = aq.ZeroHoldPrompts,
									Callback = function(aR)
										aq.ZeroHoldPrompts = aR == _T
										if not aR then
											aD.RestorePatchedPrompts()
										end
									end,
								})
								aQ:AddButton({
									Text = "Glide Home Now",
									Description = "Glides safely back to your plot CenterPoint",
									Callback = function()
										_tks(function()
											aF.GlideHome(_T)
										end)
									end,
								})
								aQ:AddButton({
									Text = "Place Held Egg Now",
									Description = "Finds first open base slot and places your carried egg",
									Callback = function()
										_tks(function()
											local ok, aR = aF.PlaceHeldEggInSlot()
											aD.Notify("Place Egg", _ts(aR), ok and "Success" or "Info", 3)
										end)
									end,
								})
								aQ:AddButton({
									Text = "Drop Held Egg",
									Description = "Drops the currently carried egg via Haul/EggWorld",
									Callback = function()
										local ok = aF.DropCurrentEgg()
										aD.Notify(
											"Drop Egg",
											ok and "Dropped held egg" or "No held egg active",
											ok and "Success" or "Info",
											2
										)
									end,
								})
							end
							local aR = aO:AddGroupbox("Base Coin & Reward Collection", "coins")
							if aR then
								RT.StatusLabels.Collector = aR:AddLabel("Collector: Idle")
								aK(aR, "AutoCollectCoins", {
									Text = "Auto Collect Base Coins",
									Description = "Collects slot cash pads and invokes Homestead.AskCollect",
									Default = aq.AutoCollectCoins,
									Callback = function(aS)
										aq.AutoCollectCoins = aS == _T
									end,
								})
								aK(aR, "AutoClaimAway", {
									Text = "Auto Claim Rewards & Away",
									Description = "Claims AskRedeemAll, perks, and away earnings on timer",
									Default = aq.AutoClaimAway,
									Callback = function(aS)
										aq.AutoClaimAway = aS == _T
									end,
								})
								aM(aR, "claim_interval", {
									Text = "Claim Interval (s)",
									Default = aq.claim_interval or 5.0,
									Min = 1,
									Max = 30,
									Decimals = 1,
									Suffix = " s",
									Callback = function(aS)
										aq.claim_interval = _tn(aS) or 5.0
									end,
								})
								aR:AddButton({
									Text = "Collect Base Coins Now",
									Callback = function()
										_tks(function()
											aG.CollectAllBaseCoins(_T)
										end)
									end,
								})
								aR:AddButton({
									Text = "Claim Rewards & Away Now",
									Callback = function()
										_tks(function()
											aG.ClaimRewardsAndAway(_T)
										end)
									end,
								})
							end
							local aS = aO:AddGroupbox("Slot Upgrades & Hatch/Sell", "layers")
							if aS then
								RT.StatusLabels.Slots = aS:AddLabel("Slots & Hatch: Idle")
								aK(aS, "AutoUpgradeBaseSlots", {
									Text = "Auto Upgrade Base & Slots",
									Description = "Raises base tier, wear limit, and unlocks plot slots",
									Default = aq.AutoUpgradeBaseSlots,
									Callback = function(aT)
										aq.AutoUpgradeBaseSlots = aT == _T
									end,
								})
								aK(aS, "AutoHatchFinish", {
									Text = "Auto Finish Hatch",
									Description = "Triggers BeginHatch/FinishHatch and ready slot prompts",
									Default = aq.AutoHatchFinish,
									Callback = function(aT)
										aq.AutoHatchFinish = aT == _T
									end,
								})
								aK(aS, "ProtectMutatedFromSell", {
									Text = "Protect Mutated Eggs & Pets",
									Description = "Prevents selling mutated or locked eggs and pets",
									Default = aq.ProtectMutatedFromSell,
									Callback = function(aT)
										aq.ProtectMutatedFromSell = aT == _T
									end,
								})
								aM(aS, "SellExcludeWeight", {
									Text = "Protect Weight >= (kg)",
									Description = "Keep eggs/pets at or above this weight when auto-selling",
									Default = aq.SellExcludeWeight or 0,
									Min = 0,
									Max = 500,
									Decimals = 0,
									Suffix = " kg",
									Callback = function(aT)
										aq.SellExcludeWeight = _tn(aT) or 0
									end,
								})
								aM(aS, "SlotUpgradeInterval", {
									Text = "Slot Upgrade Interval (s)",
									Default = aq.SlotUpgradeInterval or 6.0,
									Min = 2,
									Max = 30,
									Decimals = 0,
									Suffix = " s",
									Callback = function(aT)
										aq.SlotUpgradeInterval = _tn(aT) or 6.0
									end,
								})
								aS:AddButton({
									Text = "Upgrade Base & Slots Now",
									Callback = function()
										_tks(function()
											aH.UpgradeBaseAndSlots(_T)
										end)
									end,
								})
								aS:AddButton({
									Text = "Hatch Ready Eggs Now",
									Callback = function()
										_tks(function()
											aH.HatchReadyEggs(_T)
										end)
									end,
								})
								aS:AddButton({
									Text = "Sell Filtered Pets Now",
									Callback = function()
										_tks(function()
											aH.SellFilteredPets(_T)
										end)
									end,
								})
							end
							local aT = aO:AddGroupbox("Rebirth & Base Defense", "shield")
							if aT then
								RT.StatusLabels.Defense = aT:AddLabel("Defense: Idle | Rebirth: 0")
								aK(aT, "AutoBaseLock", {
									Text = "Auto Base Lock / Shield",
									Description = "Keeps your base lock/shield active and locks on intruders",
									Default = aq.AutoBaseLock,
									Callback = function(aU)
										aq.AutoBaseLock = aU == _T
									end,
								})
								aK(aT, "IntruderAlert", {
									Text = "Intruder Proximity Alert",
									Description = "Notifies when another player approaches your plot",
									Default = aq.IntruderAlert,
									Callback = function(aU)
										aq.IntruderAlert = aU == _T
									end,
								})
								aM(aT, "IntruderRadius", {
									Text = "Intruder Radius (studs)",
									Default = aq.IntruderRadius or 45,
									Min = 15,
									Max = 150,
									Decimals = 0,
									Suffix = " st",
									Callback = function(aU)
										aq.IntruderRadius = _tn(aU) or 45
									end,
								})
								aK(aT, "AutoRebirth", {
									Text = "Auto Rebirth",
									Description = "Automatically attempts rebirth when cash threshold is met",
									Default = aq.AutoRebirth,
									Callback = function(aU)
										aq.AutoRebirth = aU == _T
									end,
								})
								aK(aT, "RebirthRelockBase", {
									Text = "Re-lock Base After Rebirth",
									Default = aq.RebirthRelockBase,
									Callback = function(aU)
										aq.RebirthRelockBase = aU == _T
									end,
								})
								aN(aT, "RebirthMinCash", {
									Text = "Rebirth Min Cash",
									Description = "Minimum cash before Auto Rebirth triggers (e.g. 100k)",
									Default = _ts(aq.RebirthMinCash or 0),
									Placeholder = "0 or 100k",
									Callback = function(aU)
										aq.RebirthMinCash = aD.ParseNumber(aU)
									end,
								})
								aT:AddButton({
									Text = "Lock Base Now",
									Callback = function()
										_tks(function()
											aI.LockBase(_T)
										end)
									end,
								})
								aT:AddButton({
									Text = "Attempt Rebirth Now",
									Callback = function()
										_tks(function()
											aI.AttemptRebirth(_T)
										end)
									end,
								})
							end
						end
					end
					do
						aC.RefreshCatalogs = aE.RefreshCatalogs
						aC.ScanFieldEggs = aE.ScanFieldEggs
						aC.FindBestFieldEgg = aE.FindBestFieldEgg
						aC.NormalizeRarityMap = aE.NormalizeRarityMap
						aC.ResolveAssetRarityId = aE.ResolveAssetRarityId
						aC.ResolveAssetRarityNumber = aE.ResolveAssetRarityNumber
						aC.ResolveAssetWeight = aE.ResolveAssetWeight
						aC.ResolveAssetMutation = aE.ResolveAssetMutation
						aC.GetSnapshotRecords = aE.GetSnapshotRecords
						aC.StealNearestWantedEgg = aF.StealNearestWantedEgg
						aC.StealCandidate = aF.StealCandidate
						aC.GlideTo = aF.MoveToTarget
						aC.TeleportTo = aF.TeleportTo
						aC.GlideHome = aF.GlideHome
						aC.PlaceHeldEggInSlot = aF.PlaceHeldEggInSlot
						aC.FindOpenBaseSlot = aF.FindOpenBaseSlot
						aC.DropCurrentEgg = aF.DropCurrentEgg
						aC.IsCarryingEgg = aF.IsCarryingEgg
						aC.CollectBaseCoins = aG.CollectAllBaseCoins
						aC.ClaimRewardsAndAway = aG.ClaimRewardsAndAway
						aC.HatchReadyEggs = aH.HatchReadyEggs
						aC.SellUnplacedEggs = aH.SellUnplacedEggs
						aC.SellFilteredPets = aH.SellFilteredPets
						aC.EquipBestPets = aH.EquipBestPets
						aC.UpgradeBaseAndSlots = aH.UpgradeBaseAndSlots
						aC.LockBase = aI.LockBase
						aC.ScanIntruders = aI.ScanIntruders
						aC.AttemptRebirth = aI.AttemptRebirth
						aC.GetLocalPlotSlot = aD.GetLocalPlotSlot
						aC.GetLocalPlot = aD.GetLocalPlot
						aC.GetPlotCenterPosition = aD.GetPlotCenterPosition
						aC.GetSaveData = aD.GetSaveData
						aC.GetUtilSpeedPower = aD.GetUtilSpeedPower
						function aC.GetStatusSummary()
							return {
								scanner = RT.ScannerFSM.status,
								transport = RT.TransportFSM.status,
								collector = RT.CollectorFSM.status,
								slots = RT.SlotsFSM.status,
								hatchSell = RT.HatchSellFSM.status,
								defense = RT.DefenseFSM.status,
								rebirth = RT.RebirthFSM.status,
								totals = {
									fieldEggs = RT.ScannerFSM.totalFieldEggs,
									wantedEggs = RT.ScannerFSM.wantedCount,
									mutatedEggs = RT.ScannerFSM.mutatedCount,
									stole = RT.TransportFSM.stoleCount,
									placed = RT.TransportFSM.placedCount,
									collected = RT.CollectorFSM.collectCount,
									claimed = RT.CollectorFSM.claimCount,
									hatched = RT.HatchSellFSM.hatchCount,
									eggsSold = RT.HatchSellFSM.eggSellCount,
									petsSold = RT.HatchSellFSM.petSellCount,
									equipped = RT.HatchSellFSM.equipCount,
									locks = RT.DefenseFSM.lockCount,
									rebirths = RT.RebirthFSM.rebirthCount,
								},
							}
						end
						local function aJ(aK)
							if (aK - RT.LastLabelUpdateAt) < 1.25 then
								return
							end
							RT.LastLabelUpdateAt = aK
							local aL = RT.StatusLabels
							if aL.Scanner and aL.Scanner.SetText then
								_pc(function()
									aL.Scanner:SetText(
										_sf(
											"Field: %d | Wanted: %d | Mutated: %d | Rarest: %s",
											RT.ScannerFSM.totalFieldEggs,
											RT.ScannerFSM.wantedCount,
											RT.ScannerFSM.mutatedCount,
											_ts(RT.ScannerFSM.rarestRarity)
										)
									)
								end)
							end
							if aL.Transport and aL.Transport.SetText then
								_pc(function()
									aL.Transport:SetText(
										_sf(
											"Status: %s | Stole: %d | Placed: %d",
											_ts(RT.TransportFSM.status),
											RT.TransportFSM.stoleCount,
											RT.TransportFSM.placedCount
										)
									)
								end)
							end
							if aL.Collector and aL.Collector.SetText then
								_pc(function()
									aL.Collector:SetText(
										_sf(
											"Pads: %d | Sweeps: %d | Rewards: %d",
											RT.CollectorFSM.lastPadCount,
											RT.CollectorFSM.collectCount,
											RT.CollectorFSM.claimCount
										)
									)
								end)
							end
							if aL.Slots and aL.Slots.SetText then
								_pc(function()
									aL.Slots:SetText(
										_sf(
											"Slots: %d | Upgrades: %d | Hatched: %d",
											RT.SlotsFSM.totalSlots,
											RT.SlotsFSM.tierUpgradeCount
												+ RT.SlotsFSM.wearLimitCount
												+ RT.SlotsFSM.slotUnlockCount,
											RT.HatchSellFSM.hatchCount
										)
									)
								end)
							end
							if aL.Defense and aL.Defense.SetText then
								_pc(function()
									aL.Defense:SetText(
										_sf(
											"Base: %s | Intruders: %d | Rebirths: %d",
											RT.DefenseFSM.isLocked and "Locked" or "Open",
											RT.DefenseFSM.intruderCount,
											RT.RebirthFSM.currentRebirths
										)
									)
								end)
							end
						end
						local function aK()
							if S.Unloaded then
								return
							end
							local aL = os.clock()
							aF.StepGlide()
							aE.StepScanner(aL)
							aF.StepAutoSteal(aL)
							aG.StepCollector(aL)
							aH.StepSlotsAndHatch(aL)
							aI.StepDefense(aL)
							aI.StepRebirth(aL)
							aJ(aL)
						end
						aA("EggExt_AttachUI", UI.AttachMissingControls)
						task.defer(function()
							if S.Unloaded then
								return
							end
							aA("EggExt_Warmup", function()
								aE.RefreshCatalogs(_T)
								aD.GetLocalPlotSlot(_T)
								aF.BindCarryListeners()
								aI.ReadRebirthCount()
								aI.ReadPlayerCash()
							end)
						end)
						_tin(S.StepHooks, {
							name = "Module02_EggCollectionBaseFarm",
							fn = function()
								aA("Module02_Step", aK)
							end,
						})
						_tin(S.UnloadHooks, function()
							local aL = {
								"steal_enabled",
								"AutoStealEggs",
								"AutoPlaceInSlot",
								"ZeroHoldPrompts",
								"AutoCollectCoins",
								"AutoClaimAway",
								"AutoUpgradeBaseSlots",
								"AutoHatchFinish",
								"AutoBaseLock",
								"IntruderAlert",
								"AutoRebirth",
							}
							for _, f in _ip(aL) do
								aq[f] = _F
							end
							aF.CancelGlide("unloaded")
							aD.RestorePatchedPrompts()
							for _, aM in _ip(RT.TempConns) do
								aD.DisconnectConn(aM)
							end
							table.clear(RT.TempConns)
							RT.ScannerFSM.busy = _F
							RT.TransportFSM.busy = _F
							RT.CollectorFSM.busy = _F
							RT.SlotsFSM.busy = _F
							RT.HatchSellFSM.busy = _F
							RT.DefenseFSM.busy = _F
							RT.RebirthFSM.busy = _F
						end)
					end
				end
			end)()
			if type(al) == "function" then
				al(ak)
			end
		end
		do
			local al = (function()
				return function(am)
					if type(am) ~= "table" then
						return
					end
					local an = am.Library
					local ao = am.Window
					local ap = am.Tabs or {}
					local S = am.S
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
					am.S = S
					local aq = am.State or S.State
					local ar = am.Connections or S.Connections or {}
					local as = am.CLEAN_SLUG or "Steal_An_Egg"
					local function at(au)
						if game and type(game.GetService) == "function" then
							local ok, av = _pc(game.GetService, game, au)
							if ok and av then
								return av
							end
						end
						return nil
					end
					local au = am.Players or at("Players")
					local av = am.ReplicatedStorage or at("ReplicatedStorage")
					local aw = am.RunService or at("RunService")
					local ax = am.UserInputService or at("UserInputService")
					local ay = am.TweenService or at("TweenService")
					local az = am.TeleportService or at("TeleportService")
					local aA = am.HttpService or at("HttpService")
					local aB = am.VirtualInputManager or at("VirtualInputManager")
					local aC = am.ProximityPromptService or at("ProximityPromptService")
					local aD = at("Workspace")
					local aE = am.LocalPlayer or (au and au.LocalPlayer)
					local aF = am.safeCall
						or function(aG, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, aH, aI = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:" .. _ts(as) .. ":M03:" .. _ts(aG) .. "] " .. _ts(aH))
							end
							return ok, aH, aI
						end
					am.TreadmillMoveExt = am.TreadmillMoveExt or {}
					local aG = am.TreadmillMoveExt
					local M3 = S.State.Mod03
					if type(M3) ~= "table" then
						M3 = {}
						S.State.Mod03 = M3
					end
					M3.Unloaded = _F
					M3.Connections = M3.Connections or {}
					M3.PlotSlotCache = M3.PlotSlotCache or nil
					M3.LastPlotResolveAt = M3.LastPlotResolveAt or 0
					M3.LastSaveReadAt = M3.LastSaveReadAt or 0
					M3.CachedSaveData = M3.CachedSaveData or nil
					M3.CachedGameModules = M3.CachedGameModules or {}
					M3.CachedAssetsDir = M3.CachedAssetsDir or nil
					M3.CachedQuests = M3.CachedQuests or nil
					M3.PromptCache = M3.PromptCache or { time = 0, list = {} }
					M3.SavedPromptDurations = M3.SavedPromptDurations or {}
					M3.SavedCollide = M3.SavedCollide or {}
					M3.SavedTransparency = M3.SavedTransparency or {}
					M3.SavedScales = M3.SavedScales or {}
					M3.SavedWalkSpeed = M3.SavedWalkSpeed
					M3.SavedJumpPower = M3.SavedJumpPower
					M3.SavedJumpHeight = M3.SavedJumpHeight
					M3.SavedUseJumpPower = M3.SavedUseJumpPower
					M3.SavedGravity = M3.SavedGravity
					M3.GateChar = M3.GateChar or nil
					M3.GateCleared = M3.GateCleared or _F
					M3.TreadmillSessionId = M3.TreadmillSessionId or nil
					M3.TreadmillLastStepAt = M3.TreadmillLastStepAt or 0
					M3.TreadmillStepCount = M3.TreadmillStepCount or 0
					M3.SpeedMultiplier = M3.SpeedMultiplier or 1
					M3.LastUpgradeAt = M3.LastUpgradeAt or 0
					M3.UpgradeCount = M3.UpgradeCount or 0
					M3.LastShopAt = M3.LastShopAt or 0
					M3.LastWheelAt = M3.LastWheelAt or 0
					M3.LastQuestAt = M3.LastQuestAt or 0
					M3.LastCodeAt = M3.LastCodeAt or 0
					M3.ClaimCount = M3.ClaimCount or 0
					M3.FlyActive = _F
					M3.FlyCFrame = nil
					M3.FlyBV = nil
					M3.FlyBG = nil
					M3.TravelConn = nil
					M3.TravelActive = _F
					M3.VoidFloor = nil
					M3.LastSafeCF = nil
					M3.SavedWaypointCF = nil
					M3.PendingRespawnCF = nil
					M3.SpinAngle = M3.SpinAngle or 0
					M3.Labels = M3.Labels or {}
					M3.SelectedPlayer = M3.SelectedPlayer or ""
					M3.PlayerMap = M3.PlayerMap or {}
					M3.KnownCodes = M3.KnownCodes
						or {
							"RELEASE",
							"STEALANEGG",
							"EGGHUNT",
							"TREADMILL",
							"SPEED",
							"FREEHATCH",
							"UPDATE1",
							"UPDATE2",
							"1KLIKES",
							"5KLIKES",
							"10KLIKES",
							"25KLIKES",
							"50KLIKES",
							"100KVISITS",
							"LUCKY",
						}
					local aH = {
						TreadmillMode = "Hybrid",
						TreadmillInterval = 0.35,
						TreadmillAutoReturn = _T,
						TreadmillBypassStatic = _F,
						TreadmillSessionSpoof = _T,
						TreadmillStepMultiplier = 1,
						LegalSpeedEnabled = _F,
						LegalSpeedBoostMult = 1,
						AutoUpgradeBaseTier = _F,
						AutoUpgradeCarryLimit = _F,
						AutoUpgradeStamina = _F,
						AutoUpgradeMultiplier = _F,
						AutoUpgradeTreadmill = _F,
						UpgradePriority = "Balanced",
						UpgradeBudgetReserve = 0,
						AutoBuyShop = _F,
						ShopTargetItem = "All",
						ShopInterval = 6,
						AutoSpinWheel = _F,
						WheelInterval = 12,
						AutoClaimQuests = _F,
						AutoClaimAwayEarnings = _F,
						QuestInterval = 10,
						CodeInputText = "",
						AutoRedeemCodes = _F,
						SpeedMode = "Humanoid",
						SpeedCFrameMult = 1.5,
						FlyEnabled = _F,
						FlyMode = "BodyVelocity",
						FlySpeed = 65,
						NoclipEnabled = _F,
						InfJumpEnabled = _F,
						JumpPowerEnabled = _F,
						JumpPowerValue = 65,
						GravityEnabled = _F,
						GravityValue = 196.2,
						NoFallEnabled = _F,
						AntiVoidEnabled = _F,
						InstantPromptsEnabled = _F,
						GateWallPassEnabled = _F,
						CharFreezeEnabled = _F,
						CharSitEnabled = _F,
						CharSpinEnabled = _F,
						CharSpinSpeed = 24,
						CharInvisibleEnabled = _F,
						CharScaleEnabled = _F,
						CharScaleValue = 1,
						CharBigHeadEnabled = _F,
						TeleportMode = "Instant",
						GlideSpeed = 120,
						TeleportOffsetY = 3.5,
						PlotSlotSelect = "1",
						PlayerTPMode = "Behind",
						AutoReturnOnRespawn = _F,
					}
					for k, v in _pr(aH) do
						if aq[k] == nil then
							aq[k] = v
						end
					end
					local aI = {}
					local aJ = {}
					local aK = {}
					local aL = {}
					local aM = {}
					local aN = {}
					local aO = {}
					do
						function aI.resolveExecGlobal(aP)
							if type(aP) ~= "string" then
								return nil
							end
							local aQ = _rg(_G, aP)
							if aQ ~= nil then
								return aQ
							end
							local aR = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(aR) == "function" then
								local ok, aS = _pc(aR)
								if ok and type(aS) == "table" then
									local aT = _rg(aS, aP)
									if aT ~= nil then
										return aT
									end
								end
							end
							local aS = _rg(_G, "shared")
							if type(aS) == "table" then
								local aT = _rg(aS, aP)
								if aT ~= nil then
									return aT
								end
							end
							return nil
						end
						function aI.now()
							if type(os) == "table" and type(os.clock) == "function" then
								return os.clock()
							end
							if type(tick) == "function" then
								return tick()
							end
							return 0
						end
						function aI.getWorkspace()
							if workspace ~= nil then
								return workspace
							end
							return aD or at("Workspace")
						end
						function aI.getCamera()
							local ws = aI.getWorkspace()
							return ws and ws.CurrentCamera or nil
						end
						function aI.getCharacter(aP)
							local aQ = aP or aE
							if not aQ then
								return nil
							end
							return aQ.Character
						end
						function aI.getRoot(aP)
							if not aP and type(am.getRoot) == "function" then
								local ok, r = _pc(am.getRoot)
								if ok and r and _tf(r) == "Instance" and r:IsA("BasePart") then
									return r
								end
							end
							local aQ = aI.getCharacter(aP)
							if not aQ or _tf(aQ) ~= "Instance" then
								return nil
							end
							return aQ:FindFirstChild("HumanoidRootPart")
								or aQ.PrimaryPart
								or aQ:FindFirstChild("UpperTorso")
								or aQ:FindFirstChild("Torso")
						end
						function aI.getHumanoid(aP)
							if not aP and type(am.getHumanoid) == "function" then
								local ok, h = _pc(am.getHumanoid)
								if ok and h and _tf(h) == "Instance" and h:IsA("Humanoid") then
									return h
								end
							end
							local aQ = aI.getCharacter(aP)
							if not aQ or _tf(aQ) ~= "Instance" then
								return nil
							end
							return aQ:FindFirstChildOfClass("Humanoid")
						end
						function aI.getFlag(aP, aQ)
							if type(am.getFlag) == "function" then
								local ok, v = _pc(am.getFlag, aP, nil)
								if ok and v ~= nil then
									return v
								end
							end
							if type(aq) == "table" and aq[aP] ~= nil then
								return aq[aP]
							end
							if an then
								if type(an.Flags) == "table" and an.Flags[aP] ~= nil then
									return an.Flags[aP]
								end
								if
									type(an.Toggles) == "table"
									and type(an.Toggles[aP]) == "table"
									and an.Toggles[aP].Value ~= nil
								then
									return an.Toggles[aP].Value
								end
								if
									type(an.Options) == "table"
									and type(an.Options[aP]) == "table"
									and an.Options[aP].Value ~= nil
								then
									return an.Options[aP].Value
								end
							end
							return aQ
						end
						function aI.notify(aP, aQ, aR, aS)
							if an and type(an.Notify) == "function" then
								_pc(function()
									an:Notify({
										Title = _ts(aP or "Katalyst"),
										Description = _ts(aQ or ""),
										Time = _tn(aR) or 3,
										Type = aS,
									})
								end)
							end
						end
						function aI.isFlagMissing(aP)
							if not an then
								return _F
							end
							local aQ = an.Options
							local aR = an.Toggles
							return (aQ == nil or aQ[aP] == nil) and (aR == nil or aR[aP] == nil)
						end
						function aI.addToggleIfMissing(aP, aQ, aR)
							if not aP or type(aP.AddToggle) ~= "function" then
								return nil
							end
							if not aI.isFlagMissing(aQ) then
								return nil
							end
							local ok, aS = _pc(aP.AddToggle, aP, aQ, aR)
							return ok and aS or nil
						end
						function aI.addSliderIfMissing(aP, aQ, aR)
							if not aP or type(aP.AddSlider) ~= "function" then
								return nil
							end
							if not aI.isFlagMissing(aQ) then
								return nil
							end
							local ok, aS = _pc(aP.AddSlider, aP, aQ, aR)
							return ok and aS or nil
						end
						function aI.addDropdownIfMissing(aP, aQ, aR)
							if not aP or type(aP.AddDropdown) ~= "function" then
								return nil
							end
							if not aI.isFlagMissing(aQ) then
								return nil
							end
							local ok, aS = _pc(aP.AddDropdown, aP, aQ, aR)
							return ok and aS or nil
						end
						function aI.addInputIfMissing(aP, aQ, aR)
							if not aP or type(aP.AddInput) ~= "function" then
								return nil
							end
							if not aI.isFlagMissing(aQ) then
								return nil
							end
							local ok, aS = _pc(aP.AddInput, aP, aQ, aR)
							return ok and aS or nil
						end
						function aI.addKeybindIfMissing(aP, aQ, aR)
							if not aP or type(aP.AddKeybind) ~= "function" then
								return nil
							end
							if not aI.isFlagMissing(aQ) then
								return nil
							end
							local ok, aS = _pc(aP.AddKeybind, aP, aQ, aR)
							return ok and aS or nil
						end
						function aI.addButtonSafe(aP, aQ)
							if not aP or type(aP.AddButton) ~= "function" then
								return nil
							end
							local ok, aR = _pc(aP.AddButton, aP, aQ)
							return ok and aR or nil
						end
						function aI.addLabelSafe(aP, aQ)
							if not aP or type(aP.AddLabel) ~= "function" then
								return nil
							end
							local ok, aR = _pc(aP.AddLabel, aP, aQ)
							return ok and aR or nil
						end
						function aI.setLabelText(aP, aQ)
							if not aP then
								return
							end
							_pc(function()
								if type(aP.SetText) == "function" then
									aP:SetText(_ts(aQ))
								elseif aP.Text ~= nil then
									aP.Text = _ts(aQ)
								end
							end)
						end
						function aI.connectSignal(aP, aQ, fn)
							if not aQ or type(aQ.Connect) ~= "function" or type(fn) ~= "function" then
								return nil
							end
							if M3.Connections[aP] then
								local aR = M3.Connections[aP]
								_pc(function()
									aR:Disconnect()
								end)
								M3.Connections[aP] = nil
							end
							local ok, aR = _pc(aQ.Connect, aQ, fn)
							if ok and aR then
								M3.Connections[aP] = aR
								return aR
							end
							return nil
						end
						function aI.disconnectKey(aP)
							local aQ = M3.Connections[aP]
							if aQ then
								_pc(function()
									aQ:Disconnect()
								end)
								M3.Connections[aP] = nil
							end
						end
						function aI.disconnectAll()
							for k, aP in _pr(M3.Connections) do
								if aP then
									_pc(function()
										aP:Disconnect()
									end)
								end
								M3.Connections[k] = nil
							end
						end
						function aI.registerStepHook(aP, fn)
							for _, aQ in _ip(S.StepHooks) do
								if type(aQ) == "table" and aQ.name == aP then
									aQ.fn = fn
									return
								end
							end
							_tin(S.StepHooks, { name = aP, fn = fn })
						end
						function aI.registerRenderHook(aP, fn)
							for _, aQ in _ip(S.RenderHooks) do
								if type(aQ) == "table" and aQ.name == aP then
									aQ.fn = fn
									return
								end
							end
							_tin(S.RenderHooks, { name = aP, fn = fn })
						end
						function aI.registerUnloadHook(fn)
							if type(fn) == "function" then
								_tin(S.UnloadHooks, fn)
							end
						end
						function aI.resolvePosition(aP)
							if not aP then
								return nil
							end
							local t = _tf(aP)
							if t == "Vector3" then
								return aP
							elseif t == "CFrame" then
								return aP.Position
							elseif t == "table" then
								if _tn(aP[1]) then
									return _vn(_tn(aP[1]) or 0, _tn(aP[2]) or 0, _tn(aP[3]) or 0)
								end
								if _tn(aP.X) then
									return _vn(_tn(aP.X) or 0, _tn(aP.Y) or 0, _tn(aP.Z) or 0)
								end
								if aP.pos then
									return aI.resolvePosition(aP.pos)
								end
								if aP.Position then
									return aI.resolvePosition(aP.Position)
								end
								return nil
							elseif t == "Instance" then
								if aP:IsA("BasePart") then
									return aP.Position
								elseif aP:IsA("CFrameValue") then
									return aP.Value.Position
								elseif aP:IsA("Vector3Value") then
									return aP.Value
								elseif aP:IsA("Attachment") then
									return aP.WorldPosition
								elseif aP:IsA("ProximityPrompt") and aP.Parent then
									return aI.resolvePosition(aP.Parent)
								elseif aP:IsA("Model") then
									if aP.PrimaryPart then
										return aP.PrimaryPart.Position
									end
									local ok, aQ = _pc(aP.GetPivot, aP)
									if ok and _tf(aQ) == "CFrame" then
										return aQ.Position
									end
								end
								local bp = aP:FindFirstChildWhichIsA("BasePart", _T)
								if bp then
									return bp.Position
								end
							end
							return nil
						end
						function aI.resolvePart(aP)
							if _tf(aP) ~= "Instance" then
								return nil
							end
							if aP:IsA("BasePart") then
								return aP
							elseif aP:IsA("Model") then
								return aP.PrimaryPart
									or aP:FindFirstChild("HumanoidRootPart")
									or aP:FindFirstChildWhichIsA("BasePart", _T)
							elseif aP:IsA("ProximityPrompt") and aP.Parent then
								return aI.resolvePart(aP.Parent)
							end
							return aP:FindFirstChildWhichIsA("BasePart", _T)
						end
						function aI.firePrompt(aP)
							local aQ = nil
							if _tf(aP) == "Instance" then
								if aP:IsA("ProximityPrompt") then
									aQ = aP
								else
									aQ = aP:FindFirstChildWhichIsA("ProximityPrompt", _T)
								end
							end
							if not aQ then
								return _F
							end
							local aR = aI.resolveExecGlobal("fireproximityprompt")
							if type(aR) == "function" then
								local ok = _pc(aR, aQ)
								if ok then
									return _T
								end
							end
							local aS = _pc(function()
								aQ:InputHoldBegin()
								_tkw(_mn(aQ.HoldDuration or 0.08, 0.2))
								aQ:InputHoldEnd()
							end)
							return aS
						end
					end
					do
						function aJ.safeRequire(aP)
							if _tf(aP) ~= "Instance" or not aP:IsA("ModuleScript") then
								return nil
							end
							if M3.CachedGameModules[aP] ~= nil then
								if M3.CachedGameModules[aP] == _F then
									return nil
								end
								return M3.CachedGameModules[aP]
							end
							local ok, aQ = _pc(require, aP)
							if ok and aQ ~= nil then
								M3.CachedGameModules[aP] = aQ
								return aQ
							end
							M3.CachedGameModules[aP] = _F
							return nil
						end
						function aJ.getRemotesRoot()
							if type(am.getSharedRemotes) == "function" then
								local ok, aP = _pc(am.getSharedRemotes)
								if ok and aP then
									return aP
								end
							end
							if not av then
								return nil
							end
							local shared = av:FindFirstChild("Shared")
							if shared then
								local aP = shared:FindFirstChild("Remotes")
								if aP then
									return aP
								end
							end
							return av:FindFirstChild("Remotes")
						end
						function aJ.getRemotesTable()
							local aP = aJ.getRemotesRoot()
							if not aP then
								return nil
							end
							if aP:IsA("ModuleScript") then
								local aQ = aJ.safeRequire(aP)
								if type(aQ) == "table" then
									return aQ
								end
							end
							return aP
						end
						function aJ.findRemotePath(...)
							local aP = { ... }
							local aQ = aJ.getRemotesTable()
							if type(aQ) == "table" then
								local aR = aQ
								for _, aS in _ip(aP) do
									if type(aR) ~= "table" then
										aR = nil
										break
									end
									aR = aR[aS]
								end
								if aR ~= nil then
									return aR
								end
							end
							local aR = aJ.getRemotesRoot()
							if _tf(aR) == "Instance" then
								local aS = aR
								for _, aT in _ip(aP) do
									if not aS or _tf(aS) ~= "Instance" then
										aS = nil
										break
									end
									aS = aS:FindFirstChild(aT)
								end
								if aS then
									return aS
								end
							end
							if type(am.findRemoteIn) == "function" and _tf(aR) == "Instance" then
								local ok, aS = _pc(am.findRemoteIn, aR, table.unpack(aP))
								if ok and aS then
									return aS
								end
							end
							return nil
						end
						function aJ.findAnyRemote(aP)
							if type(am.findAnyRemote) == "function" then
								local ok, aQ = _pc(am.findAnyRemote, aP)
								if ok and aQ then
									return aQ
								end
							end
							local aQ = aJ.getRemotesTable()
							if type(aQ) == "table" then
								for _, aR in _pr(aQ) do
									if type(aR) == "table" and aR[aP] ~= nil then
										return aR[aP]
									end
								end
							end
							if av then
								local r = av:FindFirstChild(aP, _T)
								if r and (r:IsA("RemoteEvent") or r:IsA("RemoteFunction")) then
									return r
								end
							end
							return nil
						end
						function aJ.findRemoteCandidates(aP, aQ)
							for _, aR in _ip(aP) do
								for _, aS in _ip(aQ) do
									local r = aJ.findRemotePath(aR, aS)
									if r then
										return r
									end
								end
							end
							for _, aR in _ip(aQ) do
								local r = aJ.findAnyRemote(aR)
								if r then
									return r
								end
							end
							return nil
						end
						function aJ.callRemote(aP, ...)
							if not aP then
								return _F, nil
							end
							if _tf(aP) == "Instance" then
								if aP:IsA("RemoteEvent") then
									local aQ = { ... }
									local ok = aF("Fire:" .. aP.Name, function()
										aP:FireServer(table.unpack(aQ))
									end)
									return ok, nil
								elseif aP:IsA("RemoteFunction") then
									local aQ = { ... }
									return aF("Invoke:" .. aP.Name, function()
										return aP:InvokeServer(table.unpack(aQ))
									end)
								end
							elseif type(aP) == "table" then
								if type(aP.Invoke) == "function" then
									local aQ = { ... }
									return aF("ModInvoke", function()
										return aP.Invoke(table.unpack(aQ))
									end)
								elseif type(aP.Fire) == "function" then
									local aQ = { ... }
									return aF("ModFire", function()
										return aP.Fire(table.unpack(aQ))
									end)
								elseif type(aP.InvokeServer) == "function" then
									local aQ = { ... }
									return aF("TblInvokeServer", function()
										return aP:InvokeServer(table.unpack(aQ))
									end)
								elseif type(aP.FireServer) == "function" then
									local aQ = { ... }
									return aF("TblFireServer", function()
										return aP:FireServer(table.unpack(aQ))
									end)
								end
							elseif type(aP) == "function" then
								local aQ = { ... }
								return aF("FnRemote", function()
									return aP(table.unpack(aQ))
								end)
							end
							return _F, nil
						end
						function aJ.getSaveModule()
							if not av then
								return nil
							end
							local shared = av:FindFirstChild("Shared")
							local aP = shared and shared:FindFirstChild("Save") or av:FindFirstChild("Save")
							return aJ.safeRequire(aP)
						end
						function aJ.readSaveData(aP)
							local aQ = aI.now()
							if not aP and M3.CachedSaveData and (aQ - M3.LastSaveReadAt) < 0.45 then
								return M3.CachedSaveData
							end
							local aR = aJ.getSaveModule()
							if type(aR) == "table" and type(aR.Get) == "function" then
								local ok, aS = _pc(aR.Get, aR)
								if not ok or type(aS) ~= "table" then
									ok, aS = _pc(aR.Get)
								end
								if ok and type(aS) == "table" then
									M3.CachedSaveData = aS
									M3.LastSaveReadAt = aQ
									return aS
								end
							end
							return M3.CachedSaveData
						end
						function aJ.getClientModuleByHint(aP)
							if not av then
								return nil
							end
							local aQ = av:FindFirstChild("Client")
							if not aQ then
								return nil
							end
							for _, aR in _ip(aQ:GetDescendants()) do
								if aR:IsA("ModuleScript") then
									local aS = aR.Name:lower()
									for _, aT in _ip(aP) do
										if aS:find(aT, 1, _T) then
											local aU = aJ.safeRequire(aR)
											if aU then
												return aU
											end
										end
									end
									local aT = aJ.safeRequire(aR)
									if type(aT) == "table" then
										for _, aU in _ip(aP) do
											for k in _pr(aT) do
												if _ts(k):lower():find(aU, 1, _T) then
													return aT
												end
											end
										end
									end
								end
							end
							return nil
						end
						function aJ.getUtilSpeedModule()
							if not av then
								return nil
							end
							local shared = av:FindFirstChild("Shared")
							local aP = shared and shared:FindFirstChild("Util")
							if aP then
								for _, aQ in _ip(aP:GetDescendants()) do
									if aQ:IsA("ModuleScript") then
										local aR = aJ.safeRequire(aQ)
										if type(aR) == "table" and type(aR.SpeedPowerToWalkSpeed) == "function" then
											return aR
										end
									end
								end
							end
							return nil
						end
						function aJ.getProjectedSpeedModule()
							return aJ.getClientModuleByHint({ "readprojected", "projected", "treadmill", "speed" })
						end
						function aJ.getTreadmillSessionModule()
							if not av then
								return nil
							end
							local aP = av:FindFirstChild("Client")
							if aP then
								for _, aQ in _ip(aP:GetDescendants()) do
									if aQ:IsA("ModuleScript") then
										local aR = aJ.safeRequire(aQ)
										if type(aR) == "table" and type(aR.OpenSession) == "function" then
											return aR
										end
									end
								end
							end
							return nil
						end
						function aJ.getAssetsDirectory()
							if M3.CachedAssetsDir then
								return M3.CachedAssetsDir
							end
							if not av then
								return nil
							end
							local aP = av:FindFirstChild("Data")
							local aQ = aP and aP:FindFirstChild("Assets")
							local aR = aJ.safeRequire(aQ)
							if type(aR) == "table" then
								M3.CachedAssetsDir = aR.Directory or aR.Assets or aR
								return M3.CachedAssetsDir
							end
							return nil
						end
						function aJ.getQuestContents()
							if M3.CachedQuests then
								return M3.CachedQuests
							end
							if not av then
								return nil
							end
							local aP = av:FindFirstChild("Modules")
							local aQ = aP and aP:FindFirstChild("QuestContents")
							if not aQ then
								aQ = av:FindFirstChild("QuestContents", _T)
							end
							local aR = aJ.safeRequire(aQ)
							if type(aR) == "table" then
								M3.CachedQuests = aR
								return aR
							end
							return nil
						end
						function aJ.resolveMyPlotSlot(aP)
							local aQ = aI.now()
							if not aP and M3.PlotSlotCache and (aQ - M3.LastPlotResolveAt) < 10 then
								return M3.PlotSlotCache
							end
							M3.LastPlotResolveAt = aQ
							local aR = aJ.findRemoteCandidates({ "Homestead" }, { "AskState" })
							if aR and aE then
								local ok, aS = aJ.callRemote(aR)
								if ok and type(aS) == "table" and type(aS.OwnersBySlot) == "table" then
									local aT = _ts(aE.UserId)
									for aU, aV in _pr(aS.OwnersBySlot) do
										if _ts(aV) == aT then
											M3.PlotSlotCache = _ts(aU)
											return M3.PlotSlotCache
										end
									end
								end
							end
							local ws = aI.getWorkspace()
							local aS = ws and ws:FindFirstChild("Plots")
							if aS and aE then
								for _, aT in _ip(aS:GetChildren()) do
									local aU = aT:GetAttribute("Owner")
										or aT:GetAttribute("OwnerUserId")
										or aT:GetAttribute("UserId")
									if aT.Name == aE.Name or aU == aE.Name or aU == aE.UserId then
										M3.PlotSlotCache = aT.Name
										return M3.PlotSlotCache
									end
									local aV = aT:FindFirstChild("Owner")
									if aV and aV:IsA("ValueBase") and (aV.Value == aE or aV.Value == aE.Name) then
										M3.PlotSlotCache = aT.Name
										return M3.PlotSlotCache
									end
								end
							end
							return M3.PlotSlotCache
						end
						function aJ.getPlotBySlot(aP)
							local ws = aI.getWorkspace()
							local aQ = ws and ws:FindFirstChild("Plots")
							if not aQ then
								return nil
							end
							local aR = aP or aJ.resolveMyPlotSlot(_F)
							if aR then
								local aS = aQ:FindFirstChild(_ts(aR))
								if aS then
									return aS
								end
							end
							if type(am.getLocalPlot) == "function" then
								local ok, aS = _pc(am.getLocalPlot)
								if ok and aS then
									return aS
								end
							end
							return nil
						end
						function aJ.getPlotCenterPosition(aP)
							local aQ = aJ.getPlotBySlot(aP)
							if aQ then
								local aR = aQ:FindFirstChild("CenterPoint")
								if aR and aR:IsA("BasePart") then
									return aR.Position
								end
								local aS = aQ:FindFirstChild("ThkpWmcj")
								if aS and aS:IsA("BasePart") then
									return aS.Position
								end
								local aT = aQ:FindFirstChild("Spawn") or aQ:FindFirstChild("SpawnPoint")
								if aT then
									local aU = aI.resolvePosition(aT)
									if aU then
										return aU
									end
								end
								local aU = aI.resolvePosition(aQ)
								if aU then
									return aU
								end
							end
							local aR = aI.getCharacter(aE)
							if aR and aR.PrimaryPart then
								return aR.PrimaryPart.Position
							end
							return _vn(0, 10, 0)
						end
						function aJ.findTreadmillPart(aP)
							local aQ = aJ.getPlotBySlot(aP)
							if aQ then
								local aR = aQ:FindFirstChild("TreadmillBottom")
								if aR and aR:IsA("BasePart") then
									return aR
								end
								local aS = aQ:FindFirstChild("TreadmillUpgrade")
								if aS then
									local bp = aI.resolvePart(aS)
									if bp then
										return bp
									end
								end
								for _, aT in _ip(aQ:GetDescendants()) do
									if aT:IsA("BasePart") and aT.Name:lower():find("treadmill", 1, _T) then
										return aT
									end
								end
							end
							if type(am.findTreadmillPart) == "function" then
								local ok, aR = _pc(am.findTreadmillPart)
								if ok and aR then
									return aR
								end
							end
							return nil
						end
						function aJ.findTreadmillUpgradeModel(aP)
							local aQ = aJ.getPlotBySlot(aP)
							if not aQ then
								return nil
							end
							return aQ:FindFirstChild("TreadmillUpgrade")
								or aQ:FindFirstChild("Upgrade")
								or aQ:FindFirstChild("TreadmillPad")
						end
						function aJ.getShopkeeperTarget()
							local ws = aI.getWorkspace()
							if not ws then
								return nil
							end
							local aP = ws:FindFirstChild("NPCs")
							if aP then
								local aQ = aP:FindFirstChild("Shopkeeper") or aP:FindFirstChild("Shop")
								if aQ then
									return aQ
								end
							end
							for _, aQ in _ip(ws:GetDescendants()) do
								if
									(aQ:IsA("Model") or aQ:IsA("BasePart")) and aQ.Name
										:lower()
										:find("shopkeeper", 1, _T)
								then
									return aQ
								end
							end
							return nil
						end
						function aJ.getTaggedPrompts()
							local aP = aI.now()
							if M3.PromptCache and (aP - M3.PromptCache.time) < 1.0 then
								return M3.PromptCache.list
							end
							local ws = aI.getWorkspace()
							local aQ = {}
							if ws then
								for _, aR in _ip(ws:GetDescendants()) do
									if aR:IsA("ProximityPrompt") then
										if aR.Name == "RpcchPctpTvv" or aR.Enabled then
											_tin(aQ, aR)
										end
									end
								end
							end
							M3.PromptCache = { time = aP, list = aQ }
							return aQ
						end
						function aJ.getLegalSpeedPower()
							local aP = nil
							local aQ = aJ.readSaveData(_F)
							if type(aQ) == "table" and type(aQ.SpeedPower) == "number" then
								aP = aQ.SpeedPower
							end
							if aP == nil then
								local aR = aJ.getProjectedSpeedModule()
								if type(aR) == "table" and type(aR.ReadProjected) == "function" then
									local ok, aS = _pc(aR.ReadProjected)
									if ok and type(aS) == "number" then
										aP = aS
									end
								end
							end
							local aR = aJ.getUtilSpeedModule()
							if type(aR) == "table" and aP ~= nil then
								local ok, ws = _pc(aR.SpeedPowerToWalkSpeed, aP)
								if ok and type(ws) == "number" then
									return _mx(16, ws), aP
								end
							end
							if type(aP) == "number" then
								return _mx(16, 16 + aP * 0.25), aP
							end
							return 16, 0
						end
					end
					do
						function aK.setStaticControllerDisabled(aP)
							aq.TreadmillBypassStatic = aP == _T
							if not aE then
								return _F
							end
							local ps = aE:FindFirstChildOfClass("PlayerScripts") or aE:FindFirstChild("PlayerScripts")
							if not ps then
								return _F
							end
							local aQ = ps:FindFirstChild("Game")
							local aR = aQ and aQ:FindFirstChild("Plots")
							local aS = aR and aR:FindFirstChild("TreadmillStaticController")
							if not aS then
								aS = ps:FindFirstChild("TreadmillStaticController", _T)
							end
							if aS and aS:IsA("LocalScript") then
								local ok = _pc(function()
									aS.Disabled = aq.TreadmillBypassStatic
								end)
								return ok
							end
							return _F
						end
						function aK.openSpoofedSession()
							local aP = aJ.getTreadmillSessionModule()
							if type(aP) ~= "table" then
								return _F
							end
							if not M3.TreadmillSessionId then
								M3.TreadmillSessionId = math.random(100000, 2000000000)
							end
							if type(aP.OpenSession) == "function" then
								_pc(aP.OpenSession, M3.TreadmillSessionId)
							end
							if type(aP.EtcborTcpcgjcbAgoh) == "function" then
								_pc(aP.EtcborTcpcgjcbAgoh, M3.TreadmillSessionId, 1e12)
							end
							return _T
						end
						function aK.invokeTreadmillStep()
							local aP = _mc(_mf(_tn(aI.getFlag("TreadmillStepMultiplier", 1)) or 1), 1, 5)
							local aQ = _F
							if aI.getFlag("TreadmillSessionSpoof", _T) then
								aK.openSpoofedSession()
							end
							local aR = aJ.findRemoteCandidates(
								{ "Treadmill" },
								{ "FtlChaa", "Run", "Step", "Train", "Tick", "AddSpeed" }
							)
							if aR then
								for _ = 1, aP do
									local ok = aJ.callRemote(aR)
									if ok then
										aQ = _T
									end
								end
							end
							local aS = _ts(aI.getFlag("TreadmillMode", "Hybrid"))
							if aS == "Walk" or aS == "Hybrid" then
								local aT = aI.getRoot(aE)
								local aU = aJ.findTreadmillPart()
								if aT and aU then
									local aV = (aT.Position - aU.Position).Magnitude
									if aV > 12 and aI.getFlag("TreadmillAutoReturn", _T) then
										aT.AssemblyLinearVelocity = _V3.zero
										aT.CFrame = aU.CFrame + _vn(0, 3, 0)
									end
									local aW = aI.getHumanoid(aE)
									if aW and aS == "Walk" then
										_pc(function()
											aW:Move(aU.CFrame.LookVector, _F)
										end)
									end
								end
							end
							if aQ then
								M3.TreadmillStepCount += aP
							end
							return aQ
						end
						function aK.goToTreadmill()
							local aP = aI.getRoot(aE)
							local aQ = aJ.findTreadmillPart()
							if not aP or not aQ then
								aI.notify("Treadmill", "No treadmill found on your plot", 2.5, "Error")
								return _F
							end
							local aR = _ts(aI.getFlag("TeleportMode", "Instant"))
							if aR == "Instant" then
								aP.AssemblyLinearVelocity = _V3.zero
								aP.CFrame = aQ.CFrame + _vn(0, _tn(aI.getFlag("TeleportOffsetY", 3.5)) or 3.5, 0)
							else
								aO.travelToPosition(aQ.Position + _vn(0, 3, 0), function()
									aI.notify("Treadmill", "On the treadmill", 2, "Success")
								end)
								return _T
							end
							aI.notify("Treadmill", "On the treadmill", 2, "Success")
							return _T
						end
						function aK.syncLegalSpeed(aP)
							aq.LegalSpeedEnabled = aP == _T
							local aQ = aJ.getLegalSpeedPower()
							local aR = aI.getHumanoid(aE)
							if aP then
								if aR then
									local aS = _tn(aI.getFlag("LegalSpeedBoostMult", 1)) or 1
									aR.WalkSpeed = _mx(16, aQ * _mx(1, aS))
								end
								aI.notify("Speed Boost", _sf("ON - legal speed now %d", _mf(aQ)), 2.5, "Success")
							else
								if aR and not aI.getFlag("WalkSpeedToggle", _F) then
									aR.WalkSpeed = 16
								end
								aI.notify("Speed Boost", "OFF", 2, "Info")
							end
						end
						function aK.setSpeedMultiplier(aP)
							local n = _tn(aP)
							if n and n > 0 then
								M3.SpeedMultiplier = n
								aq.LegalSpeedBoostMult = n
							end
						end
						function aK.step(aP)
							if aI.getFlag("AutoTreadmill", _F) then
								local aQ = _mx(0.1, _tn(aI.getFlag("TreadmillInterval", 0.35)) or 0.35)
								if (aP - M3.TreadmillLastStepAt) >= aQ then
									M3.TreadmillLastStepAt = aP
									aK.invokeTreadmillStep()
								end
							end
							if aI.getFlag("TreadmillBypassStatic", _F) then
								aK.setStaticControllerDisabled(_T)
							end
							if aI.getFlag("LegalSpeedEnabled", _F) and not aI.getFlag("WalkSpeedToggle", _F) then
								local aQ = aI.getHumanoid(aE)
								if aQ then
									local aR = aJ.getLegalSpeedPower()
									local aS = _mx(1, _tn(aI.getFlag("LegalSpeedBoostMult", 1)) or 1)
									local aT = aR * aS
									if _ma(aQ.WalkSpeed - aT) > 0.2 then
										aQ.WalkSpeed = aT
									end
								end
							end
						end
					end
					do
						function aL.readCurrencyBalance()
							local aP = aJ.readSaveData(_F)
							if type(aP) == "table" then
								for _, aQ in _ip({
									"Cash",
									"Money",
									"Coins",
									"Gems",
									"Currency",
									"Gold",
									"Strength",
									"SpeedPower",
								}) do
									if type(aP[aQ]) == "number" then
										return aP[aQ], aQ
									end
								end
							end
							if aE then
								local ls = aE:FindFirstChild("leaderstats")
								if ls then
									for _, aQ in _ip(ls:GetChildren()) do
										if aQ:IsA("IntValue") or aQ:IsA("NumberValue") then
											return aQ.Value, aQ.Name
										end
									end
								end
							end
							return nil, nil
						end
						function aL.canSpendPastReserve()
							local aP = _tn(aI.getFlag("UpgradeBudgetReserve", 0)) or 0
							if aP <= 0 then
								return _T
							end
							local aQ = aL.readCurrencyBalance()
							if type(aQ) ~= "number" then
								return _T
							end
							return aQ > aP
						end
						function aL.upgradeBaseTier()
							local aP = 0
							local aQ = aJ.findRemoteCandidates(
								{ "Homestead", "Base", "Plot" },
								{ "AskBaseTierRaise", "UpgradeBase", "RaiseBaseTier", "UpgradePlot" }
							)
							if aQ then
								local ok = aJ.callRemote(aQ)
								if ok then
									aP += 1
								end
							end
							if aP == 0 then
								local aR = aJ.getPlotBySlot()
								if aR then
									for _, aS in _ip(aR:GetDescendants()) do
										if aS:IsA("ProximityPrompt") then
											local aT = (aS.ActionText .. " " .. aS.ObjectText .. " " .. aS.Name):lower()
											if
												aT:find("base", 1, _T)
												or aT:find("tier", 1, _T)
												or aT:find("slot", 1, _T)
											then
												if aI.firePrompt(aS) then
													aP += 1
													break
												end
											end
										end
									end
								end
							end
							if aP > 0 then
								M3.UpgradeCount += aP
							end
							return aP
						end
						function aL.upgradeCarryCapacity()
							local aP = 0
							local aQ = aJ.findRemoteCandidates(
								{ "PenRoster", "Haul", "Inventory", "Upgrades" },
								{
									"AskWearLimit",
									"UpgradeCapacity",
									"UpgradeCarry",
									"IncreaseCarryLimit",
									"UpgradeWearLimit",
								}
							)
							if aQ then
								local ok, aR = aJ.callRemote(aQ)
								if ok and (aR == _T or aR == nil) then
									aP += 1
								end
							end
							local aR = aJ.findRemoteCandidates(
								{ "Upgrades", "Stats", "Haul" },
								{ "AskCarryLimit", "UpgradeCarryCapacity", "BuyCarryUpgrade", "CarryCapacity" }
							)
							if aR and aR ~= aQ then
								local ok = aJ.callRemote(aR)
								if ok then
									aP += 1
								end
							end
							if aP > 0 then
								M3.UpgradeCount += aP
							end
							return aP
						end
						function aL.upgradeStamina()
							local aP = 0
							local aQ = aJ.findRemoteCandidates(
								{ "Treadmill", "Upgrades", "Stats", "Player" },
								{ "AskStaminaUpgrade", "UpgradeStamina", "BuyStamina", "IncreaseStamina", "StaminaUpgrade" }
							)
							if aQ then
								local ok, aR = aJ.callRemote(aQ)
								if ok and (aR ~= _F) then
									aP += 1
								end
							end
							local aR = aJ.getPlotBySlot()
							if aP == 0 and aR then
								for _, aS in _ip(aR:GetDescendants()) do
									if aS:IsA("ProximityPrompt") then
										local aT = (aS.ActionText .. " " .. aS.ObjectText .. " " .. aS.Name):lower()
										if aT:find("stamina", 1, _T) or aT:find("energy", 1, _T) then
											if aI.firePrompt(aS) then
												aP += 1
												break
											end
										end
									end
								end
							end
							if aP > 0 then
								M3.UpgradeCount += aP
							end
							return aP
						end
						function aL.upgradeMultiplier()
							local aP = 0
							local aQ = aJ.findRemoteCandidates(
								{ "Treadmill", "Upgrades", "Homestead", "Stats" },
								{
									"AskMultiplierUpgrade",
									"UpgradeMultiplier",
									"BuyMultiplier",
									"SpeedMultiplierUpgrade",
									"UpgradeSpeedMult",
								}
							)
							if aQ then
								local ok, aR = aJ.callRemote(aQ)
								if ok and (aR ~= _F) then
									aP += 1
								end
							end
							local aR = aJ.getPlotBySlot()
							if aP == 0 and aR then
								for _, aS in _ip(aR:GetDescendants()) do
									if aS:IsA("ProximityPrompt") then
										local aT = (aS.ActionText .. " " .. aS.ObjectText .. " " .. aS.Name):lower()
										if aT:find("multiplier", 1, _T) or aT:find("mult", 1, _T) then
											if aI.firePrompt(aS) then
												aP += 1
												break
											end
										end
									end
								end
							end
							if aP > 0 then
								M3.UpgradeCount += aP
							end
							return aP
						end
						function aL.upgradeTreadmillPad()
							local aP = 0
							local aQ = aJ.findTreadmillUpgradeModel()
							if aQ then
								local aR = aQ:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if aR and aI.firePrompt(aR) then
									aP += 1
								end
							end
							local aR = aJ.findRemoteCandidates(
								{ "Treadmill", "Homestead", "Upgrades" },
								{ "TreadmillUpgrade", "UpgradeTreadmill", "AskTreadmillUpgrade", "Upgrade" }
							)
							if aR then
								local ok = aJ.callRemote(aR)
								if ok then
									aP += 1
								end
							end
							if aP > 0 then
								M3.UpgradeCount += aP
							end
							return aP
						end
						function aL.equipBestHaul()
							local aP = aJ.findRemoteCandidates(
								{ "Haul", "PenRoster", "Pets" },
								{ "AswdTseb", "EquipBest", "EquipBestPets" }
							)
							if aP then
								local ok, aQ = aJ.callRemote(aP)
								if ok then
									return aQ == _T or aQ == nil
								end
							end
							return _F
						end
						function aL.runAllSelectedUpgrades(aP)
							if not aP and not aL.canSpendPastReserve() then
								return 0
							end
							local aQ = 0
							local aR = _ts(aI.getFlag("UpgradePriority", "Balanced"))
							local aS = {}
							if aP or aI.getFlag("AutoUpgradeBaseTier", _F) or aI.getFlag("AutoUpgrade", _F) then
								_tin(aS, { key = "BaseTier", fn = aL.upgradeBaseTier })
							end
							if aP or aI.getFlag("AutoUpgradeCarryLimit", _F) or aI.getFlag("AutoUpgrade", _F) then
								_tin(aS, { key = "Carry", fn = aL.upgradeCarryCapacity })
							end
							if aP or aI.getFlag("AutoUpgradeTreadmill", _F) or aI.getFlag("AutoUpgrade", _F) then
								_tin(aS, { key = "Treadmill", fn = aL.upgradeTreadmillPad })
							end
							if aP or aI.getFlag("AutoUpgradeStamina", _F) then
								_tin(aS, { key = "Stamina", fn = aL.upgradeStamina })
							end
							if aP or aI.getFlag("AutoUpgradeMultiplier", _F) then
								_tin(aS, { key = "Multiplier", fn = aL.upgradeMultiplier })
							end
							if aR == "Carry First" then
								table.sort(aS, function(a, b)
									return (a.key == "Carry" and 0 or 1) < (b.key == "Carry" and 0 or 1)
								end)
							elseif aR == "Treadmill First" then
								table.sort(aS, function(a, b)
									return (a.key == "Treadmill" and 0 or 1) < (b.key == "Treadmill" and 0 or 1)
								end)
							elseif aR == "Multiplier First" then
								table.sort(aS, function(a, b)
									return (a.key == "Multiplier" and 0 or 1) < (b.key == "Multiplier" and 0 or 1)
								end)
							end
							for _, aT in _ip(aS) do
								aQ += aT.fn()
							end
							return aQ
						end
						function aL.step(aP)
							local aQ = aI.getFlag("AutoUpgradeBaseTier", _F)
								or aI.getFlag("AutoUpgradeCarryLimit", _F)
								or aI.getFlag("AutoUpgradeStamina", _F)
								or aI.getFlag("AutoUpgradeMultiplier", _F)
								or aI.getFlag("AutoUpgradeTreadmill", _F)
							if not aQ then
								return
							end
							local aR = _mx(1, _tn(aI.getFlag("UpgradeInterval", 5)) or 5)
							if (aP - M3.LastUpgradeAt) < aR then
								return
							end
							M3.LastUpgradeAt = aP
							aL.runAllSelectedUpgrades(_F)
						end
					end
					do
						function aM.getShopCatalog()
							local aP = {}
							local aQ = aJ.getAssetsDirectory()
							if type(aQ) == "table" then
								for k, v in _pr(aQ) do
									if type(v) == "table" and (v.ShopPrice or v.Price or v.InShop) then
										_tin(aP, _ts(v.DisplayName or k))
									end
								end
							end
							table.sort(aP)
							if #aP == 0 then
								return { "All", "SpeedPotion", "LuckPotion", "HatchSpeed", "CarryBoost", "StaminaBoost" }
							end
							_tin(aP, 1, "All")
							return aP
						end
						function aM.buyShopItems(aP)
							local aQ = 0
							local aR = _ts(aP or aI.getFlag("ShopTargetItem", "All"))
							local aS = aJ.findRemoteCandidates(
								{ "Shop", "Store", "Merchant", "Upgrades" },
								{ "BuyItem", "Purchase", "AskBuy", "Buy", "BuyStock" }
							)
							if aS then
								if aR == "All" then
									local aT = aM.getShopCatalog()
									for _, aU in _ip(aT) do
										if aU ~= "All" then
											local ok, aV = aJ.callRemote(aS, aU)
											if ok and aV ~= _F then
												aQ += 1
											end
										end
									end
								else
									local ok, aT = aJ.callRemote(aS, aR)
									if ok and aT ~= _F then
										aQ += 1
									end
								end
							end
							local aT = aJ.getShopkeeperTarget()
							if aQ == 0 and aT then
								local aU = aT:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if aU then
									local aV = aI.getRoot(aE)
									local aW = aI.resolvePosition(aT)
									if aV and aW and (aV.Position - aW).Magnitude <= 20 then
										if aI.firePrompt(aU) then
											aQ += 1
										end
									end
								end
							end
							return aQ
						end
						function aM.spinWheelOnce()
							local aP = 0
							local aQ = aJ.findRemoteCandidates(
								{ "Wheel", "Spin", "Spinner", "Rewards" },
								{ "SpinWheel", "AskSpin", "Spin", "UseSpin", "RollWheel" }
							)
							if aQ then
								local ok, aR = aJ.callRemote(aQ)
								if ok and aR ~= _F then
									aP += 1
								end
							end
							if aP == 0 then
								local ws = aI.getWorkspace()
								if ws then
									for _, aR in _ip(ws:GetDescendants()) do
										if aR:IsA("ProximityPrompt") then
											local aS = (aR.ActionText .. " " .. aR.ObjectText .. " " .. aR.Name):lower()
											if aS:find("wheel", 1, _T) or aS:find("spin", 1, _T) then
												if aI.firePrompt(aR) then
													aP += 1
													break
												end
											end
										end
									end
								end
							end
							return aP
						end
						function aM.claimQuestsAndRewards()
							local aP = 0
							local aQ = aJ.findRemoteCandidates(
								{ "Rewards", "Quests", "Daily", "Claim", "Progression" },
								{ "AskRedeemAll", "ClaimAll", "ClaimQuests", "ClaimReward", "RedeemAll" }
							)
							if aQ then
								local ok, aR = aJ.callRemote(aQ)
								if ok then
									if type(aR) == "number" then
										aP += _mx(0, aR)
									elseif aR ~= _F then
										aP += 1
									end
								end
							end
							local aR = aJ.getQuestContents()
							local aS = aJ.findRemoteCandidates(
								{ "Quests", "Quest", "Rewards" },
								{ "ClaimQuest", "AskClaimQuest", "RedeemQuest", "CompleteQuest" }
							)
							if type(aR) == "table" and aS then
								for aT, aU in _pr(aR) do
									local aV = (type(aU) == "table" and (aU.Id or aU.id or aU.Name)) or aT
									local ok, aW = aJ.callRemote(aS, aV)
									if ok and aW == _T then
										aP += 1
									end
								end
							end
							if aI.getFlag("AutoClaimAwayEarnings", _F) then
								local aT = aJ.findRemoteCandidates(
									{ "Homestead", "AwayEarnings", "Earnings", "Offline" },
									{ "ClaimAwayEarnings", "AskClaimAway", "CollectAwayEarnings", "AwayEarnings" }
								)
								if aT then
									local ok, aU = aJ.callRemote(aT)
									if ok and aU ~= _F then
										aP += 1
									end
								end
							end
							if aP > 0 then
								M3.ClaimCount += aP
							end
							return aP
						end
						function aM.redeemCode(aP)
							local aQ = _ts(aP or ""):gsub("^%s+", ""):gsub("%s+$", "")
							if aQ == "" then
								return _F, "Empty code"
							end
							local aR = aJ.findRemoteCandidates(
								{ "Codes", "Perks", "Rewards", "Shop" },
								{ "RedeemPerk", "RedeemCode", "AskRedeemCode", "ClaimCode", "UseCode" }
							)
							if not aR then
								return _F, "Code remote not found"
							end
							local ok, aS = aJ.callRemote(aR, aQ)
							if ok and aS ~= _F then
								return _T, _ts(aS or "Redeemed")
							end
							return _F, _ts(aS or "Rejected")
						end
						function aM.redeemAllKnownCodes()
							local aP = 0
							for _, aQ in _ip(M3.KnownCodes) do
								local ok = aM.redeemCode(aQ)
								if ok then
									aP += 1
								end
								_tkw(0.15)
							end
							return aP
						end
						function aM.getQuestSummaryText()
							local aP = aJ.getQuestContents()
							local aQ = 0
							if type(aP) == "table" then
								for _ in _pr(aP) do
									aQ += 1
								end
							end
							return _sf("Quests defined: %d | Claims: %d", aQ, M3.ClaimCount)
						end
						function aM.step(aP)
							if aI.getFlag("AutoBuyShop", _F) then
								local aQ = _mx(1, _tn(aI.getFlag("ShopInterval", 6)) or 6)
								if (aP - M3.LastShopAt) >= aQ then
									M3.LastShopAt = aP
									aM.buyShopItems(aI.getFlag("ShopTargetItem", "All"))
								end
							end
							if aI.getFlag("AutoSpinWheel", _F) then
								local aQ = _mx(2, _tn(aI.getFlag("WheelInterval", 12)) or 12)
								if (aP - M3.LastWheelAt) >= aQ then
									M3.LastWheelAt = aP
									aM.spinWheelOnce()
								end
							end
							if aI.getFlag("AutoClaimQuests", _F) or aI.getFlag("AutoClaimAwayEarnings", _F) then
								local aQ = _mx(3, _tn(aI.getFlag("QuestInterval", 10)) or 10)
								if (aP - M3.LastQuestAt) >= aQ then
									M3.LastQuestAt = aP
									aM.claimQuestsAndRewards()
								end
							end
							if aI.getFlag("AutoRedeemCodes", _F) then
								if (aP - M3.LastCodeAt) >= 120 then
									M3.LastCodeAt = aP
									_tks(aM.redeemAllKnownCodes)
								end
							end
						end
					end
					do
						function aN.cleanupFlyInstances()
							if M3.FlyBV then
								_pc(function()
									M3.FlyBV:Destroy()
								end)
								M3.FlyBV = nil
							end
							if M3.FlyBG then
								_pc(function()
									M3.FlyBG:Destroy()
								end)
								M3.FlyBG = nil
							end
							local aP = aI.getHumanoid(aE)
							if aP then
								_pc(function()
									aP.PlatformStand = _F
								end)
							end
							M3.FlyActive = _F
							M3.FlyCFrame = nil
						end
						function aN.setFlyEnabled(aP)
							aq.FlyEnabled = aP == _T
							if not aq.FlyEnabled then
								aN.cleanupFlyInstances()
								return
							end
							local aQ = aI.getRoot(aE)
							if aQ then
								M3.FlyCFrame = aQ.CFrame
							end
							M3.FlyActive = _T
						end
						function aN.stepFly(dt)
							if not aI.getFlag("FlyEnabled", _F) then
								if M3.FlyActive then
									aN.cleanupFlyInstances()
								end
								return
							end
							local aP = aI.getRoot(aE)
							local aQ = aI.getHumanoid(aE)
							local aR = aI.getCamera()
							if not aP or not aQ or not aR then
								return
							end
							local aS = _tn(aI.getFlag("FlySpeed", 65)) or 65
							local aT = _ts(aI.getFlag("FlyMode", "BodyVelocity"))
							local aU = _V3.zero
							if ax then
								if ax:IsKeyDown(Enum.KeyCode.W) then
									aU += aR.CFrame.LookVector
								end
								if ax:IsKeyDown(Enum.KeyCode.S) then
									aU -= aR.CFrame.LookVector
								end
								if ax:IsKeyDown(Enum.KeyCode.D) then
									aU += aR.CFrame.RightVector
								end
								if ax:IsKeyDown(Enum.KeyCode.A) then
									aU -= aR.CFrame.RightVector
								end
								if ax:IsKeyDown(Enum.KeyCode.Space) or ax:IsKeyDown(Enum.KeyCode.E) then
									aU += _vn(0, 1, 0)
								end
								if ax:IsKeyDown(Enum.KeyCode.LeftControl) or ax:IsKeyDown(Enum.KeyCode.Q) then
									aU -= _vn(0, 1, 0)
								end
							end
							if aU.Magnitude > 0 then
								aU = aU.Unit
							elseif aQ.MoveDirection.Magnitude > 0 then
								aU = aQ.MoveDirection.Unit
							end
							if aT == "CFrame" then
								if M3.FlyBV then
									M3.FlyBV:Destroy()
									M3.FlyBV = nil
								end
								if M3.FlyBG then
									M3.FlyBG:Destroy()
									M3.FlyBG = nil
								end
								aQ.PlatformStand = _T
								local aV = _mc(_tn(dt) or 0.016, 0.001, 0.1)
								local aW = M3.FlyCFrame or aP.CFrame
								local aX = aW.Position + (aU * aS * aV)
								local aY = aR.CFrame.LookVector
								local aZ = _vn(aY.X, 0, aY.Z)
								if aZ.Magnitude > 0.01 then
									M3.FlyCFrame = _CF.lookAt(aX, aX + aZ.Unit)
								else
									M3.FlyCFrame = _cf(aX)
								end
								aP.CFrame = M3.FlyCFrame
								aP.AssemblyLinearVelocity = _V3.zero
								aP.AssemblyAngularVelocity = _V3.zero
							else
								aQ.PlatformStand = _T
								if not M3.FlyBV or M3.FlyBV.Parent ~= aP then
									if M3.FlyBV then
										_pc(function()
											M3.FlyBV:Destroy()
										end)
									end
									local bv = _iw("BodyVelocity")
									bv.Name = "_ZeroFlyBV"
									bv.MaxForce = _vn(9e9, 9e9, 9e9)
									bv.P = 12500
									bv.Velocity = _V3.zero
									bv.Parent = aP
									M3.FlyBV = bv
								end
								if not M3.FlyBG or M3.FlyBG.Parent ~= aP then
									if M3.FlyBG then
										_pc(function()
											M3.FlyBG:Destroy()
										end)
									end
									local bg = _iw("BodyGyro")
									bg.Name = "_ZeroFlyBG"
									bg.MaxTorque = _vn(9e9, 9e9, 9e9)
									bg.P = 15000
									bg.D = 1200
									bg.CFrame = aR.CFrame
									bg.Parent = aP
									M3.FlyBG = bg
								end
								M3.FlyBV.Velocity = aU * aS
								M3.FlyBG.CFrame = aR.CFrame
							end
						end
						function aN.restoreNoclip()
							local aP = aI.getCharacter(aE)
							if aP then
								for _, aQ in _ip(aP:GetDescendants()) do
									if aQ:IsA("BasePart") then
										local aR = M3.SavedCollide[aQ]
										if aR ~= nil then
											aQ.CanCollide = aR
										elseif
											aQ.Name == "HumanoidRootPart"
											or aQ.Name == "Torso"
											or aQ.Name == "UpperTorso"
											or aQ.Name == "LowerTorso"
										then
											aQ.CanCollide = _T
										end
									end
								end
							end
							table.clear(M3.SavedCollide)
						end
						function aN.stepNoclip()
							if not aI.getFlag("NoclipEnabled", _F) then
								if next(M3.SavedCollide) ~= nil then
									aN.restoreNoclip()
								end
								return
							end
							local aP = aI.getCharacter(aE)
							if not aP then
								return
							end
							for _, aQ in _ip(aP:GetDescendants()) do
								if aQ:IsA("BasePart") and aQ.CanCollide then
									if M3.SavedCollide[aQ] == nil then
										M3.SavedCollide[aQ] = _T
									end
									aQ.CanCollide = _F
								end
							end
						end
						function aN.stepSpeed(dt)
							local aP = aI.getHumanoid(aE)
							local aQ = aI.getRoot(aE)
							if not aP or not aQ then
								return
							end
							local aR = aI.getFlag("WalkSpeedToggle", _F)
							local aS = _ts(aI.getFlag("SpeedMode", "Humanoid"))
							if aR then
								local aT = _tn(aI.getFlag("WalkSpeed", 32)) or 32
								if aS == "Humanoid" then
									if aP.WalkSpeed ~= aT then
										aP.WalkSpeed = aT
									end
								elseif aS == "CFrame" then
									local aU = aP.MoveDirection
									if aU.Magnitude > 0.05 then
										local aV = _mc(_tn(dt) or 0.016, 0.001, 0.1)
										local aW = _tn(aI.getFlag("SpeedCFrameMult", 1.5)) or 1.5
										aQ.CFrame = aQ.CFrame + (aU.Unit * aT * aW * aV * 0.5)
									end
								elseif aS == "Velocity" then
									local aU = aP.MoveDirection
									if aU.Magnitude > 0.05 then
										local aV = aQ.AssemblyLinearVelocity.Y
										aQ.AssemblyLinearVelocity = _vn(aU.X * aT, aV, aU.Z * aT)
									end
								end
							end
						end
						function aN.applyJumpAndGravity()
							local aP = aI.getHumanoid(aE)
							if aP then
								if aI.getFlag("JumpPowerEnabled", _F) then
									if M3.SavedJumpPower == nil then
										M3.SavedJumpPower = aP.JumpPower
										M3.SavedJumpHeight = aP.JumpHeight
										M3.SavedUseJumpPower = aP.UseJumpPower
									end
									local jp = _tn(aI.getFlag("JumpPowerValue", 65)) or 65
									aP.UseJumpPower = _T
									aP.JumpPower = jp
								elseif M3.SavedJumpPower ~= nil then
									aP.UseJumpPower = M3.SavedUseJumpPower ~= _F
									aP.JumpPower = M3.SavedJumpPower
									if M3.SavedJumpHeight ~= nil then
										aP.JumpHeight = M3.SavedJumpHeight
									end
									M3.SavedJumpPower = nil
									M3.SavedJumpHeight = nil
									M3.SavedUseJumpPower = nil
								end
							end
							local ws = aI.getWorkspace()
							if ws then
								if aI.getFlag("GravityEnabled", _F) then
									if M3.SavedGravity == nil then
										M3.SavedGravity = ws.Gravity
									end
									ws.Gravity = _tn(aI.getFlag("GravityValue", 196.2)) or 196.2
								elseif M3.SavedGravity ~= nil then
									ws.Gravity = M3.SavedGravity
									M3.SavedGravity = nil
								end
							end
						end
						function aN.setInfJumpEnabled(aP)
							aq.InfJumpEnabled = aP == _T
							aI.disconnectKey("InfJump")
							if aq.InfJumpEnabled and ax and ax.JumpRequest then
								aI.connectSignal("InfJump", ax.JumpRequest, function()
									if M3.Unloaded or S.Unloaded or not aI.getFlag("InfJumpEnabled", _F) then
										return
									end
									local aQ = aI.getHumanoid(aE)
									if aQ then
										_pc(function()
											aQ:ChangeState(Enum.HumanoidStateType.Jumping)
										end)
									end
								end)
							end
						end
						function aN.stepAntiVoidAndNoFall()
							local aP = aI.getRoot(aE)
							local aQ = aI.getHumanoid(aE)
							if not aP then
								return
							end
							if aI.getFlag("NoFallEnabled", _F) and aQ then
								_pc(function()
									aQ:SetStateEnabled(Enum.HumanoidStateType.FallingDown, _F)
									aQ:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, _F)
								end)
							end
							if aI.getFlag("AntiVoidEnabled", _F) then
								if aP.Position.Y > 2 then
									M3.LastSafeCF = aP.CFrame
								elseif aP.Position.Y < -25 then
									aP.AssemblyLinearVelocity = _V3.zero
									if M3.LastSafeCF then
										aP.CFrame = M3.LastSafeCF + _vn(0, 4, 0)
									else
										local aR = aJ.getPlotCenterPosition()
										aP.CFrame = _cf(aR + _vn(0, 5, 0))
									end
								end
							end
						end
						function aN.setInstantPrompts(aP)
							aq.InstantPromptsEnabled = aP == _T
							aI.disconnectKey("InstantPromptsAdded")
							local ws = aI.getWorkspace()
							if aq.InstantPromptsEnabled then
								if ws then
									for _, aQ in _ip(ws:GetDescendants()) do
										if aQ:IsA("ProximityPrompt") then
											if M3.SavedPromptDurations[aQ] == nil then
												M3.SavedPromptDurations[aQ] = aQ.HoldDuration
											end
											aQ.HoldDuration = 0
										end
									end
									aI.connectSignal("InstantPromptsAdded", ws.DescendantAdded, function(aQ)
										if M3.Unloaded or not aI.getFlag("InstantPromptsEnabled", _F) then
											return
										end
										if aQ and aQ:IsA("ProximityPrompt") then
											if M3.SavedPromptDurations[aQ] == nil then
												M3.SavedPromptDurations[aQ] = aQ.HoldDuration
											end
											aQ.HoldDuration = 0
										end
									end)
								end
							else
								for aQ, aR in _pr(M3.SavedPromptDurations) do
									if _tf(aQ) == "Instance" and aQ.Parent then
										_pc(function()
											aQ.HoldDuration = aR
										end)
									end
								end
								table.clear(M3.SavedPromptDurations)
							end
						end
						function aN.setResetWallPass(aP)
							aq.GateWallPassEnabled = aP == _T
							local ws = aI.getWorkspace()
							if not ws then
								return
							end
							for _, aQ in _ip(ws:GetDescendants()) do
								if
									aQ:IsA("BasePart")
									and (aQ.Name == "AreaEggResetWall" or aQ.Name:lower():find("resetwall", 1, _T))
								then
									_pc(function()
										aQ.CanCollide = not aq.GateWallPassEnabled
										if aq.GateWallPassEnabled then
											aQ.LocalTransparencyModifier = 0.65
										else
											aQ.LocalTransparencyModifier = 0
										end
									end)
								end
							end
						end
						function aN.checkFieldGateCleared()
							local aP = aI.getCharacter(aE)
							if aP ~= M3.GateChar then
								M3.GateChar = aP
								M3.GateCleared = _F
							end
							if M3.GateCleared then
								return _T
							end
							local aQ = aI.getRoot(aE)
							if aQ and aQ.Position.X > 570 then
								M3.GateCleared = _T
								return _T
							end
							return _F
						end
						function aN.setFreeze(aP)
							aq.CharFreezeEnabled = aP == _T
							local aQ = aI.getRoot(aE)
							if aQ then
								aQ.Anchored = aq.CharFreezeEnabled
							end
						end
						function aN.setSit(aP)
							aq.CharSitEnabled = aP == _T
							local aQ = aI.getHumanoid(aE)
							if aQ then
								aQ.Sit = aq.CharSitEnabled
							end
						end
						function aN.setInvisible(aP)
							aq.CharInvisibleEnabled = aP == _T
							local aQ = aI.getCharacter(aE)
							if not aQ then
								return
							end
							for _, aR in _ip(aQ:GetDescendants()) do
								if aR:IsA("BasePart") or aR:IsA("Decal") then
									if aq.CharInvisibleEnabled then
										if M3.SavedTransparency[aR] == nil then
											M3.SavedTransparency[aR] = aR.Transparency
										end
										aR.Transparency = 1
									else
										local aS = M3.SavedTransparency[aR]
										if aS ~= nil then
											aR.Transparency = aS
											M3.SavedTransparency[aR] = nil
										end
									end
								end
							end
						end
						function aN.setScale(aP, aQ)
							aq.CharScaleEnabled = aP == _T
							local aR = _mc(_tn(aQ or aI.getFlag("CharScaleValue", 1)) or 1, 0.3, 5)
							local aS = aI.getCharacter(aE)
							local aT = aI.getHumanoid(aE)
							local aU = aT or aS
							if not aU then
								return _F
							end
							local aV = _F
							for _, aW in _ip({ "BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale" }) do
								local nv = aU:FindFirstChild(aW)
								if nv and nv:IsA("NumberValue") then
									if aq.CharScaleEnabled then
										if M3.SavedScales[nv] == nil then
											M3.SavedScales[nv] = nv.Value
										end
										nv.Value = aR
										aV = _T
									elseif M3.SavedScales[nv] ~= nil then
										nv.Value = M3.SavedScales[nv]
										M3.SavedScales[nv] = nil
										aV = _T
									end
								end
							end
							return aV
						end
						function aN.setBigHead(aP)
							aq.CharBigHeadEnabled = aP == _T
							local aQ = aI.getHumanoid(aE)
							local aR = aI.getCharacter(aE)
							local aS = (aQ and aQ:FindFirstChild("HeadScale"))
								or (aR and aR:FindFirstChild("HeadScale"))
							if aS and aS:IsA("NumberValue") then
								aS.Value = aq.CharBigHeadEnabled and 3 or 1
								return _T
							end
							return _F
						end
						function aN.launchCharacter(aP, aQ)
							local aR = aI.getRoot(aE)
							if not aR then
								aI.notify("Character", "No character root found", 2, "Error")
								return _F
							end
							local aS = _tn(aQ) or 80
							local up = _tn(aP) or 320
							aR.AssemblyLinearVelocity = _vn(math.random(-aS, aS), up, math.random(-aS, aS))
							return _T
						end
						function aN.stepCharMods(dt)
							if aI.getFlag("CharFreezeEnabled", _F) then
								local aP = aI.getRoot(aE)
								if aP and not aP.Anchored then
									aP.Anchored = _T
								end
							end
							if aI.getFlag("CharSitEnabled", _F) then
								local aP = aI.getHumanoid(aE)
								if aP and not aP.Sit then
									aP.Sit = _T
								end
							end
							if aI.getFlag("CharSpinEnabled", _F) and not aI.getFlag("FlyEnabled", _F) then
								local aP = aI.getRoot(aE)
								if aP then
									local aQ = _tn(aI.getFlag("CharSpinSpeed", 24)) or 24
									local aR = _mc(_tn(dt) or 0.016, 0.001, 0.1)
									aP.CFrame = aP.CFrame * _ca(0, aQ * aR, 0)
								end
							end
							aN.applyJumpAndGravity()
							aN.stepAntiVoidAndNoFall()
						end
					end
					do
						function aO.cancelTravel()
							if M3.TravelConn then
								_pc(function()
									M3.TravelConn:Disconnect()
								end)
								M3.TravelConn = nil
							end
							M3.TravelActive = _F
						end
						function aO.teleportInstant(aP)
							local aQ = aI.getRoot(aE)
							local aR = aI.resolvePosition(aP)
							if not aQ or not aR then
								return _F
							end
							aO.cancelTravel()
							local aS = _tn(aI.getFlag("TeleportOffsetY", 3.5)) or 3.5
							local aT = aQ.CFrame.Rotation
							aQ.AssemblyLinearVelocity = _V3.zero
							aQ.AssemblyAngularVelocity = _V3.zero
							aQ.CFrame = _cf(aR + _vn(0, aS, 0)) * aT
							return _T
						end
						function aO.travelToPosition(aP, aQ)
							local aR = aI.resolvePosition(aP)
							local aS = aI.getRoot(aE)
							if not aS or not aR then
								return _F
							end
							local aT = _ts(aI.getFlag("TeleportMode", "Instant"))
							if aT == "Instant" then
								local ok = aO.teleportInstant(aR)
								if ok and type(aQ) == "function" then
									_pc(aQ)
								end
								return ok
							end
							aO.cancelTravel()
							local aU = _tn(aI.getFlag("TeleportOffsetY", 3.5)) or 3.5
							local aV = aR + _vn(0, aU, 0)
							local aW = aS.Position
							local aX = (aV - aW).Magnitude
							local aY = _mx(25, _tn(aI.getFlag("GlideSpeed", 120)) or 120)
							local aZ = _mc(aX / aY, 0.1, 12)
							local a0 = aI.now()
							if aE and type(aE.RequestStreamAroundAsync) == "function" then
								_pc(aE.RequestStreamAroundAsync, aE, aV)
							end
							M3.TravelActive = _T
							if aw and aw.Heartbeat then
								M3.TravelConn = aw.Heartbeat:Connect(function()
									if M3.Unloaded or S.Unloaded then
										aO.cancelTravel()
										return
									end
									local r = aI.getRoot(aE)
									if not r or not r.Parent then
										aO.cancelTravel()
										return
									end
									local a1 = _mn((aI.now() - a0) / aZ, 1)
									local a2 = r.CFrame.Rotation
									r.CFrame = _cf(aW:Lerp(aV, a1)) * a2
									r.AssemblyLinearVelocity = _V3.zero
									if a1 >= 1 then
										aO.cancelTravel()
										if type(aQ) == "function" then
											_pc(aQ)
										end
									end
								end)
								return _T
							end
							return aO.teleportInstant(aR)
						end
						function aO.toMyBase()
							local aP = aJ.getPlotCenterPosition()
							local ok = aO.travelToPosition(aP, function()
								aI.notify("Teleport", "Teleported to your base", 2, "Success")
							end)
							return ok
						end
						function aO.toPlotSlot(aP)
							local aQ = aJ.getPlotBySlot(_ts(aP or aI.getFlag("PlotSlotSelect", "1")))
							if not aQ then
								aI.notify("Teleport", "Plot slot not found", 2.5, "Error")
								return _F
							end
							local aR = aJ.getPlotCenterPosition(aQ.Name)
							return aO.travelToPosition(aR, function()
								aI.notify("Teleport", "Arrived at Plot " .. aQ.Name, 2, "Success")
							end)
						end
						function aO.toShopkeeper()
							local aP = aJ.getShopkeeperTarget()
							local aQ = aP and aI.resolvePosition(aP)
							if not aQ then
								aI.notify("Teleport", "Shopkeeper NPC not found", 2.5, "Error")
								return _F
							end
							return aO.travelToPosition(aQ + _vn(0, 0, -4), function()
								aI.notify("Teleport", "At Shopkeeper", 2, "Success")
							end)
						end
						function aO.toFieldZone()
							local ws = aI.getWorkspace()
							local aP = _vn(610, 12, 0)
							if ws then
								for _, aQ in _ip(ws:GetDescendants()) do
									if (aQ:IsA("Model") or aQ:IsA("BasePart")) and aQ:GetAttribute("Rarity") ~= nil then
										local p = aI.resolvePosition(aQ)
										if p then
											aP = p
											break
										end
									end
								end
							end
							return aO.travelToPosition(aP, function()
								aI.notify("Teleport", "Arrived in Egg Field", 2, "Success")
							end)
						end
						function aO.refreshPlayerList()
							local aP = {}
							table.clear(M3.PlayerMap)
							if au then
								for _, aQ in _ip(au:GetPlayers()) do
									if aQ ~= aE then
										local aR = aQ.DisplayName ~= aQ.Name and _sf(
											"%s (@%s)",
											aQ.DisplayName,
											aQ.Name
										) or aQ.Name
										_tin(aP, aR)
										M3.PlayerMap[aR] = aQ
									end
								end
							end
							table.sort(aP)
							if #aP == 0 then
								aP = { "No other players" }
							end
							return aP
						end
						function aO.toSelectedPlayer()
							local aP = M3.PlayerMap[M3.SelectedPlayer]
							if not aP or not aP.Parent then
								aI.notify("Teleport", "Pick a valid player first", 2.5, "Warning")
								return _F
							end
							local aQ = aI.getRoot(aP)
							if not aQ then
								aI.notify("Teleport", "Target player has no character", 2.5, "Error")
								return _F
							end
							local aR = _ts(aI.getFlag("PlayerTPMode", "Behind"))
							local aS = aQ.CFrame
							if aR == "Behind" then
								aS = aQ.CFrame * _cf(0, 0, 4)
							elseif aR == "Above" then
								aS = aQ.CFrame * _cf(0, 8, 0)
							end
							return aO.travelToPosition(aS.Position, function()
								aI.notify("Teleport", "Teleported to " .. aP.Name, 2, "Success")
							end)
						end
					end
					do
						local function aP()
							local aQ, aR = aJ.getLegalSpeedPower()
							local aS = aJ.resolveMyPlotSlot(_F)
							local aT, aU = aL.readCurrencyBalance()
							local aV = aN.checkFieldGateCleared()
							aI.setLabelText(
								M3.Labels.TreadmillTelemetry,
								_sf(
									"Plot: %s | SpeedPower: %s | Legal WS: %d | Steps: %d",
									_ts(aS or "?"),
									_ts(_mf(_tn(aR) or 0)),
									_mf(aQ),
									M3.TreadmillStepCount
								)
							)
							aI.setLabelText(
								M3.Labels.UpgradeTelemetry,
								_sf(
									"Upgrades Fired: %d | Balance: %s%s",
									M3.UpgradeCount,
									aT ~= nil and _ts(_mf(aT)) or "?",
									aU and (" " .. _ts(aU)) or ""
								)
							)
							aI.setLabelText(M3.Labels.ProgressionTelemetry, aM.getQuestSummaryText())
							aI.setLabelText(
								M3.Labels.MovementTelemetry,
								_sf(
									"Field Gate: %s | Travel: %s | Fly: %s",
									aV and "Cleared (X>570)" or "Inside Safe Zone",
									M3.TravelActive and "Gliding" or "Idle",
									M3.FlyActive and "Active" or "Off"
								)
							)
						end
						local function aQ(aR)
							if not aR or type(aR.AddGroupbox) ~= "function" then
								return
							end
							local aS = aR:AddGroupbox("Treadmill Speed Farm", "activity")
							M3.Labels.TreadmillTelemetry =
								aI.addLabelSafe(aS, "Plot: ? | SpeedPower: 0 | Legal WS: 16 | Steps: 0")
							aI.addDropdownIfMissing(aS, "TreadmillMode", {
								Text = "Treadmill Mode",
								Description = "How Auto Treadmill trains speed",
								Values = { "Hybrid", "Remote", "Walk" },
								Default = aq.TreadmillMode,
								Callback = function(v)
									aq.TreadmillMode = _ts(v or "Hybrid")
								end,
							})
							aI.addSliderIfMissing(aS, "TreadmillInterval", {
								Text = "Step Interval (s)",
								Default = aq.TreadmillInterval,
								Min = 0.1,
								Max = 2.0,
								Decimals = 2,
								Suffix = " s",
								Callback = function(v)
									aq.TreadmillInterval = _tn(v) or 0.35
								end,
							})
							aI.addSliderIfMissing(aS, "TreadmillStepMultiplier", {
								Text = "Calls Per Step",
								Default = aq.TreadmillStepMultiplier,
								Min = 1,
								Max = 5,
								Decimals = 0,
								Callback = function(v)
									aq.TreadmillStepMultiplier = _mc(_mf(_tn(v) or 1), 1, 5)
								end,
							})
							aI.addToggleIfMissing(aS, "TreadmillAutoReturn", {
								Text = "Auto Return To Treadmill",
								Description = "Snaps back if knocked off the treadmill",
								Default = aq.TreadmillAutoReturn,
								Callback = function(v)
									aq.TreadmillAutoReturn = v == _T
								end,
							})
							aI.addToggleIfMissing(aS, "TreadmillSessionSpoof", {
								Text = "Session Boost Spoof",
								Description = "Opens client treadmill session before firing FtlChaa",
								Default = aq.TreadmillSessionSpoof,
								Callback = function(v)
									aq.TreadmillSessionSpoof = v == _T
								end,
							})
							aI.addToggleIfMissing(aS, "TreadmillBypassStatic", {
								Text = "Disable TreadmillStaticController",
								Description = "Toggles local plot treadmill static script",
								Default = aq.TreadmillBypassStatic,
								Callback = function(v)
									aK.setStaticControllerDisabled(v)
								end,
							})
							aI.addToggleIfMissing(aS, "LegalSpeedEnabled", {
								Text = "Sync Legal SpeedPower",
								Description = "Matches WalkSpeed to your computed SpeedPower cap",
								Default = aq.LegalSpeedEnabled,
								Callback = function(v)
									aK.syncLegalSpeed(v)
								end,
							})
							aI.addSliderIfMissing(aS, "LegalSpeedBoostMult", {
								Text = "Legal Speed Multiplier",
								Default = aq.LegalSpeedBoostMult,
								Min = 1,
								Max = 3,
								Decimals = 2,
								Suffix = "x",
								Callback = function(v)
									aK.setSpeedMultiplier(v)
								end,
							})
							aI.addButtonSafe(aS, {
								Text = "Run Treadmill Step Once",
								Callback = function()
									local ok = aK.invokeTreadmillStep()
									aI.notify(
										"Treadmill",
										ok and "Treadmill step invoked" or "Treadmill remote unavailable",
										2,
										ok and "Success" or "Warning"
									)
								end,
							})
							aI.addButtonSafe(aS, {
								Text = "Teleport To My Treadmill",
								Callback = function()
									aK.goToTreadmill()
								end,
							})
							local aT = aR:AddGroupbox("Upgrades, Capacity & Stamina", "trending-up")
							M3.Labels.UpgradeTelemetry = aI.addLabelSafe(aT, "Upgrades Fired: 0 | Balance: ?")
							aI.addDropdownIfMissing(aT, "UpgradePriority", {
								Text = "Upgrade Priority",
								Values = { "Balanced", "Carry First", "Treadmill First", "Multiplier First" },
								Default = aq.UpgradePriority,
								Callback = function(v)
									aq.UpgradePriority = _ts(v or "Balanced")
								end,
							})
							aI.addSliderIfMissing(aT, "UpgradeBudgetReserve", {
								Text = "Keep Currency Reserve",
								Default = aq.UpgradeBudgetReserve,
								Min = 0,
								Max = 100000,
								Decimals = 0,
								Callback = function(v)
									aq.UpgradeBudgetReserve = _tn(v) or 0
								end,
							})
							aI.addToggleIfMissing(aT, "AutoUpgradeBaseTier", {
								Text = "Auto Upgrade Base Tier",
								Description = "Fires Homestead.AskBaseTierRaise on interval",
								Default = aq.AutoUpgradeBaseTier,
								Callback = function(v)
									aq.AutoUpgradeBaseTier = v == _T
								end,
							})
							aI.addToggleIfMissing(aT, "AutoUpgradeCarryLimit", {
								Text = "Auto Upgrade Carry / Wear Limit",
								Description = "Fires PenRoster.AskWearLimit & carry upgrades",
								Default = aq.AutoUpgradeCarryLimit,
								Callback = function(v)
									aq.AutoUpgradeCarryLimit = v == _T
								end,
							})
							aI.addToggleIfMissing(aT, "AutoUpgradeTreadmill", {
								Text = "Auto Upgrade Treadmill Pad",
								Default = aq.AutoUpgradeTreadmill,
								Callback = function(v)
									aq.AutoUpgradeTreadmill = v == _T
								end,
							})
							aI.addToggleIfMissing(aT, "AutoUpgradeStamina", {
								Text = "Auto Upgrade Stamina",
								Default = aq.AutoUpgradeStamina,
								Callback = function(v)
									aq.AutoUpgradeStamina = v == _T
								end,
							})
							aI.addToggleIfMissing(aT, "AutoUpgradeMultiplier", {
								Text = "Auto Upgrade Multiplier",
								Default = aq.AutoUpgradeMultiplier,
								Callback = function(v)
									aq.AutoUpgradeMultiplier = v == _T
								end,
							})
							aI.addButtonSafe(aT, {
								Text = "Upgrade Base Tier Now",
								Callback = function()
									local n = aL.upgradeBaseTier()
									aI.notify(
										"Upgrade",
										n > 0 and "Base tier upgrade requested" or "Base tier upgrade failed",
										2,
										n > 0 and "Success" or "Warning"
									)
								end,
							})
							aI.addButtonSafe(aT, {
								Text = "Upgrade Carry Limit Now",
								Callback = function()
									local n = aL.upgradeCarryCapacity()
									aI.notify(
										"Upgrade",
										n > 0 and "Carry limit upgrade requested" or "Carry limit upgrade failed",
										2,
										n > 0 and "Success" or "Warning"
									)
								end,
							})
							aI.addButtonSafe(aT, {
								Text = "Upgrade Stamina & Multiplier",
								Callback = function()
									local n = aL.upgradeStamina() + aL.upgradeMultiplier()
									aI.notify(
										"Upgrade",
										n > 0 and "Stamina/Multiplier upgrade requested"
											or "No stamina/mult remote responded",
										2,
										n > 0 and "Success" or "Warning"
									)
								end,
							})
							aI.addButtonSafe(aT, {
								Text = "Run All Upgrades Once",
								Callback = function()
									local n = aL.runAllSelectedUpgrades(_T)
									aI.notify(
										"Upgrade",
										_sf("Triggered %d upgrade call(s)", n),
										2.5,
										n > 0 and "Success" or "Info"
									)
								end,
							})
							local aU = aR:AddGroupbox("Shop, Wheel, Quests & Codes", "gift")
							M3.Labels.ProgressionTelemetry = aI.addLabelSafe(aU, "Quests defined: 0 | Claims: 0")
							local aV = aM.getShopCatalog()
							aI.addDropdownIfMissing(aU, "ShopTargetItem", {
								Text = "Shop Target Item",
								Values = aV,
								Default = aq.ShopTargetItem,
								Callback = function(v)
									aq.ShopTargetItem = _ts(v or "All")
								end,
							})
							aI.addSliderIfMissing(aU, "ShopInterval", {
								Text = "Shop Interval (s)",
								Default = aq.ShopInterval,
								Min = 2,
								Max = 60,
								Decimals = 0,
								Suffix = " s",
								Callback = function(v)
									aq.ShopInterval = _tn(v) or 6
								end,
							})
							aI.addToggleIfMissing(aU, "AutoBuyShop", {
								Text = "Auto Buy Shop",
								Default = aq.AutoBuyShop,
								Callback = function(v)
									aq.AutoBuyShop = v == _T
								end,
							})
							aI.addButtonSafe(aU, {
								Text = "Buy Shop Target Now",
								Callback = function()
									local n = aM.buyShopItems(aq.ShopTargetItem)
									aI.notify(
										"Shop",
										n > 0 and ("Purchased " .. _ts(n) .. " item(s)")
											or "Shop purchase did not trigger",
										2,
										n > 0 and "Success" or "Info"
									)
								end,
							})
							aI.addButtonSafe(aU, {
								Text = "Teleport To Shopkeeper",
								Callback = function()
									aO.toShopkeeper()
								end,
							})
							aI.addSliderIfMissing(aU, "WheelInterval", {
								Text = "Wheel Spin Interval (s)",
								Default = aq.WheelInterval,
								Min = 2,
								Max = 60,
								Decimals = 0,
								Suffix = " s",
								Callback = function(v)
									aq.WheelInterval = _tn(v) or 12
								end,
							})
							aI.addToggleIfMissing(aU, "AutoSpinWheel", {
								Text = "Auto Spin Wheel",
								Default = aq.AutoSpinWheel,
								Callback = function(v)
									aq.AutoSpinWheel = v == _T
								end,
							})
							aI.addButtonSafe(aU, {
								Text = "Spin Wheel Once",
								Callback = function()
									local n = aM.spinWheelOnce()
									aI.notify(
										"Wheel",
										n > 0 and "Wheel spin requested" or "No wheel remote/prompt found",
										2,
										n > 0 and "Success" or "Info"
									)
								end,
							})
							aI.addSliderIfMissing(aU, "QuestInterval", {
								Text = "Quest/Claim Interval (s)",
								Default = aq.QuestInterval,
								Min = 3,
								Max = 60,
								Decimals = 0,
								Suffix = " s",
								Callback = function(v)
									aq.QuestInterval = _tn(v) or 10
								end,
							})
							aI.addToggleIfMissing(aU, "AutoClaimQuests", {
								Text = "Auto Claim Quests & Rewards",
								Default = aq.AutoClaimQuests,
								Callback = function(v)
									aq.AutoClaimQuests = v == _T
								end,
							})
							aI.addToggleIfMissing(aU, "AutoClaimAwayEarnings", {
								Text = "Auto Claim Away Earnings",
								Default = aq.AutoClaimAwayEarnings,
								Callback = function(v)
									aq.AutoClaimAwayEarnings = v == _T
								end,
							})
							aI.addButtonSafe(aU, {
								Text = "Claim All Quests & Rewards",
								Callback = function()
									local n = aM.claimQuestsAndRewards()
									aI.notify(
										"Claim",
										n > 0 and ("Claimed " .. _ts(n) .. " reward(s)") or "Nothing claimable",
										2.5,
										n > 0 and "Success" or "Info"
									)
								end,
							})
							aI.addInputIfMissing(aU, "CodeInputText", {
								Text = "Promo / Perk Code",
								Placeholder = "Enter code...",
								Default = aq.CodeInputText,
								Callback = function(v)
									aq.CodeInputText = _ts(v or "")
								end,
							})
							aI.addButtonSafe(aU, {
								Text = "Redeem Entered Code",
								Callback = function()
									local ok, aW = aM.redeemCode(aq.CodeInputText)
									aI.notify("Codes", aW, 2.5, ok and "Success" or "Warning")
								end,
							})
							aI.addButtonSafe(aU, {
								Text = "Redeem All Known Codes",
								Callback = function()
									_tks(function()
										local n = aM.redeemAllKnownCodes()
										aI.notify(
											"Codes",
											_sf("Attempted %d known codes (%d accepted)", #M3.KnownCodes, n),
											3,
											"Info"
										)
									end)
								end,
							})
							aI.addToggleIfMissing(aU, "AutoRedeemCodes", {
								Text = "Auto Redeem Known Codes",
								Default = aq.AutoRedeemCodes,
								Callback = function(v)
									aq.AutoRedeemCodes = v == _T
								end,
							})
						end
						local function aR(aS)
							if not aS or type(aS.AddGroupbox) ~= "function" then
								return
							end
							local aT = aS:AddGroupbox("Movement & Physics", "wind")
							M3.Labels.MovementTelemetry =
								aI.addLabelSafe(aT, "Field Gate: Inside Safe Zone | Travel: Idle | Fly: Off")
							aI.addDropdownIfMissing(aT, "SpeedMode", {
								Text = "Speed Mode",
								Values = { "Humanoid", "CFrame", "Velocity" },
								Default = aq.SpeedMode,
								Callback = function(v)
									aq.SpeedMode = _ts(v or "Humanoid")
								end,
							})
							aI.addSliderIfMissing(aT, "SpeedCFrameMult", {
								Text = "CFrame Speed Multiplier",
								Default = aq.SpeedCFrameMult,
								Min = 0.5,
								Max = 6,
								Decimals = 2,
								Suffix = "x",
								Callback = function(v)
									aq.SpeedCFrameMult = _tn(v) or 1.5
								end,
							})
							aI.addToggleIfMissing(aT, "FlyEnabled", {
								Text = "Fly",
								Default = aq.FlyEnabled,
								Callback = function(v)
									aN.setFlyEnabled(v)
								end,
							})
							aI.addKeybindIfMissing(aT, "FlyKeybind", {
								Text = "Fly Keybind",
								Default = Enum.KeyCode.F,
								Callback = function()
									local aU = not aI.getFlag("FlyEnabled", _F)
									if
										an
										and an.Toggles
										and an.Toggles.FlyEnabled
										and an.Toggles.FlyEnabled.SetValue
									then
										an.Toggles.FlyEnabled:SetValue(aU)
									else
										aN.setFlyEnabled(aU)
									end
								end,
							})
							aI.addDropdownIfMissing(aT, "FlyMode", {
								Text = "Fly Mode",
								Values = { "BodyVelocity", "CFrame" },
								Default = aq.FlyMode,
								Callback = function(v)
									aq.FlyMode = _ts(v or "BodyVelocity")
								end,
							})
							aI.addSliderIfMissing(aT, "FlySpeed", {
								Text = "Fly Speed",
								Default = aq.FlySpeed,
								Min = 16,
								Max = 300,
								Decimals = 0,
								Callback = function(v)
									aq.FlySpeed = _tn(v) or 65
								end,
							})
							aI.addToggleIfMissing(aT, "NoclipEnabled", {
								Text = "Noclip",
								Default = aq.NoclipEnabled,
								Callback = function(v)
									aq.NoclipEnabled = v == _T
									if not aq.NoclipEnabled then
										aN.restoreNoclip()
									end
								end,
							})
							aI.addKeybindIfMissing(aT, "NoclipKeybind", {
								Text = "Noclip Keybind",
								Default = Enum.KeyCode.N,
								Callback = function()
									local aU = not aI.getFlag("NoclipEnabled", _F)
									if
										an
										and an.Toggles
										and an.Toggles.NoclipEnabled
										and an.Toggles.NoclipEnabled.SetValue
									then
										an.Toggles.NoclipEnabled:SetValue(aU)
									else
										aq.NoclipEnabled = aU
										if not aU then
											aN.restoreNoclip()
										end
									end
								end,
							})
							aI.addToggleIfMissing(aT, "InfJumpEnabled", {
								Text = "Infinite Jump",
								Default = aq.InfJumpEnabled,
								Callback = function(v)
									aN.setInfJumpEnabled(v)
								end,
							})
							aI.addToggleIfMissing(aT, "JumpPowerEnabled", {
								Text = "Custom JumpPower",
								Default = aq.JumpPowerEnabled,
								Callback = function(v)
									aq.JumpPowerEnabled = v == _T
									aN.applyJumpAndGravity()
								end,
							})
							aI.addSliderIfMissing(aT, "JumpPowerValue", {
								Text = "JumpPower",
								Default = aq.JumpPowerValue,
								Min = 50,
								Max = 250,
								Decimals = 0,
								Callback = function(v)
									aq.JumpPowerValue = _tn(v) or 65
									aN.applyJumpAndGravity()
								end,
							})
							aI.addToggleIfMissing(aT, "GravityEnabled", {
								Text = "Custom Gravity",
								Default = aq.GravityEnabled,
								Callback = function(v)
									aq.GravityEnabled = v == _T
									aN.applyJumpAndGravity()
								end,
							})
							aI.addSliderIfMissing(aT, "GravityValue", {
								Text = "Gravity",
								Default = aq.GravityValue,
								Min = 10,
								Max = 400,
								Decimals = 1,
								Callback = function(v)
									aq.GravityValue = _tn(v) or 196.2
									aN.applyJumpAndGravity()
								end,
							})
							aI.addToggleIfMissing(aT, "NoFallEnabled", {
								Text = "No Ragdoll / FallingDown",
								Default = aq.NoFallEnabled,
								Callback = function(v)
									aq.NoFallEnabled = v == _T
								end,
							})
							aI.addToggleIfMissing(aT, "AntiVoidEnabled", {
								Text = "Anti Void",
								Default = aq.AntiVoidEnabled,
								Callback = function(v)
									aq.AntiVoidEnabled = v == _T
								end,
							})
							aI.addToggleIfMissing(aT, "InstantPromptsEnabled", {
								Text = "Instant Proximity Prompts",
								Default = aq.InstantPromptsEnabled,
								Callback = function(v)
									aN.setInstantPrompts(v)
								end,
							})
							aI.addToggleIfMissing(aT, "GateWallPassEnabled", {
								Text = "Pass AreaEggResetWall",
								Default = aq.GateWallPassEnabled,
								Callback = function(v)
									aN.setResetWallPass(v)
								end,
							})
							local aU = aS:AddGroupbox("Character Mods", "user-cog")
							aI.addToggleIfMissing(aU, "CharFreezeEnabled", {
								Text = "Freeze Character",
								Default = aq.CharFreezeEnabled,
								Callback = function(v)
									aN.setFreeze(v)
								end,
							})
							aI.addToggleIfMissing(aU, "CharSitEnabled", {
								Text = "Force Sit",
								Default = aq.CharSitEnabled,
								Callback = function(v)
									aN.setSit(v)
								end,
							})
							aI.addToggleIfMissing(aU, "CharSpinEnabled", {
								Text = "Spin Character",
								Default = aq.CharSpinEnabled,
								Callback = function(v)
									aq.CharSpinEnabled = v == _T
								end,
							})
							aI.addSliderIfMissing(aU, "CharSpinSpeed", {
								Text = "Spin Speed",
								Default = aq.CharSpinSpeed,
								Min = 4,
								Max = 80,
								Decimals = 0,
								Callback = function(v)
									aq.CharSpinSpeed = _tn(v) or 24
								end,
							})
							aI.addToggleIfMissing(aU, "CharInvisibleEnabled", {
								Text = "Local Invisible",
								Default = aq.CharInvisibleEnabled,
								Callback = function(v)
									aN.setInvisible(v)
								end,
							})
							aI.addToggleIfMissing(aU, "CharScaleEnabled", {
								Text = "Custom Scale (R15)",
								Default = aq.CharScaleEnabled,
								Callback = function(v)
									aN.setScale(v, aq.CharScaleValue)
								end,
							})
							aI.addSliderIfMissing(aU, "CharScaleValue", {
								Text = "Character Scale",
								Default = aq.CharScaleValue,
								Min = 0.3,
								Max = 5.0,
								Decimals = 2,
								Callback = function(v)
									aq.CharScaleValue = _tn(v) or 1
									if aI.getFlag("CharScaleEnabled", _F) then
										aN.setScale(_T, aq.CharScaleValue)
									end
								end,
							})
							aI.addToggleIfMissing(aU, "CharBigHeadEnabled", {
								Text = "Big Head (R15)",
								Default = aq.CharBigHeadEnabled,
								Callback = function(v)
									aN.setBigHead(v)
								end,
							})
							aI.addButtonSafe(aU, {
								Text = "Launch Self",
								Callback = function()
									aN.launchCharacter(320, 80)
								end,
							})
							aI.addButtonSafe(aU, {
								Text = "Sky Launch",
								Callback = function()
									aN.launchCharacter(1400, 30)
								end,
							})
							local aV = aS:AddGroupbox("World & Base Teleports", "map-pin")
							aI.addDropdownIfMissing(aV, "TeleportMode", {
								Text = "Teleport Mode",
								Values = { "Instant", "Glide" },
								Default = aq.TeleportMode,
								Callback = function(v)
									aq.TeleportMode = _ts(v or "Instant")
								end,
							})
							aI.addSliderIfMissing(aV, "GlideSpeed", {
								Text = "Glide Speed",
								Default = aq.GlideSpeed,
								Min = 30,
								Max = 350,
								Decimals = 0,
								Callback = function(v)
									aq.GlideSpeed = _tn(v) or 120
								end,
							})
							aI.addSliderIfMissing(aV, "TeleportOffsetY", {
								Text = "Arrival Y Offset",
								Default = aq.TeleportOffsetY,
								Min = 0,
								Max = 15,
								Decimals = 1,
								Callback = function(v)
									aq.TeleportOffsetY = _tn(v) or 3.5
								end,
							})
							aI.addButtonSafe(aV, {
								Text = "Teleport To My Base",
								Callback = function()
									aO.toMyBase()
								end,
							})
							aI.addButtonSafe(aV, {
								Text = "Teleport To My Treadmill",
								Callback = function()
									aK.goToTreadmill()
								end,
							})
							aI.addButtonSafe(aV, {
								Text = "Teleport To Shopkeeper",
								Callback = function()
									aO.toShopkeeper()
								end,
							})
							aI.addButtonSafe(aV, {
								Text = "Teleport To Egg Field",
								Callback = function()
									aO.toFieldZone()
								end,
							})
							aI.addDropdownIfMissing(aV, "PlotSlotSelect", {
								Text = "Plot Slot",
								Values = { "1", "2", "3", "4", "5", "6", "7", "8" },
								Default = aq.PlotSlotSelect,
								Callback = function(v)
									aq.PlotSlotSelect = _ts(v or "1")
								end,
							})
							aI.addButtonSafe(aV, {
								Text = "Teleport To Selected Plot",
								Callback = function()
									aO.toPlotSlot(aq.PlotSlotSelect)
								end,
							})
							local aW = aO.refreshPlayerList()
							aI.addDropdownIfMissing(aV, "PlayerPickTP", {
								Text = "Target Player",
								Values = aW,
								Default = aW[1],
								Callback = function(v)
									M3.SelectedPlayer = _ts(v or "")
								end,
							})
							aI.addDropdownIfMissing(aV, "PlayerTPMode", {
								Text = "Player TP Offset",
								Values = { "Behind", "Exact", "Above" },
								Default = aq.PlayerTPMode,
								Callback = function(v)
									aq.PlayerTPMode = _ts(v or "Behind")
								end,
							})
							aI.addButtonSafe(aV, {
								Text = "Refresh Players",
								Callback = function()
									local aX = aO.refreshPlayerList()
									local aY = an and an.Options and an.Options.PlayerPickTP
									if aY and type(aY.SetValues) == "function" then
										aY:SetValues(aX)
									end
									aI.notify("Players", _sf("Listed %d player(s)", #aX), 2, "Info")
								end,
							})
							aI.addButtonSafe(aV, {
								Text = "Teleport To Player",
								Callback = function()
									aO.toSelectedPlayer()
								end,
							})
							aI.addButtonSafe(aV, {
								Text = "Save Current Waypoint",
								Callback = function()
									local aX = aI.getRoot(aE)
									if aX then
										M3.SavedWaypointCF = aX.CFrame
										aI.notify("Waypoint", "Saved current position", 2, "Success")
									end
								end,
							})
							aI.addButtonSafe(aV, {
								Text = "Teleport To Saved Waypoint",
								Callback = function()
									if M3.SavedWaypointCF then
										aO.travelToPosition(M3.SavedWaypointCF.Position)
									else
										aI.notify("Waypoint", "No waypoint saved yet", 2, "Warning")
									end
								end,
							})
							aI.addToggleIfMissing(aV, "AutoReturnOnRespawn", {
								Text = "Auto Return To Base On Respawn",
								Default = aq.AutoReturnOnRespawn,
								Callback = function(v)
									aq.AutoReturnOnRespawn = v == _T
								end,
							})
							aI.addButtonSafe(aV, {
								Text = "Cancel Active Glide",
								Callback = function()
									aO.cancelTravel()
									aI.notify("Teleport", "Glide cancelled", 2, "Info")
								end,
							})
						end
						aQ(ap.TreadmillTab or am.TreadmillTab)
						aR(ap.VisualTab or am.VisualTab)
						if au then
							local function aS()
								if M3.Unloaded or S.Unloaded then
									return
								end
								local aT = aO.refreshPlayerList()
								local aU = an and an.Options and an.Options.PlayerPickTP
								if aU and type(aU.SetValues) == "function" then
									_pc(aU.SetValues, aU, aT)
								end
							end
							aI.connectSignal("PlayerAdded03", au.PlayerAdded, aS)
							aI.connectSignal("PlayerRemoving03", au.PlayerRemoving, aS)
						end
						if aE and aE.CharacterAdded then
							aI.connectSignal("CharAdded03", aE.CharacterAdded, function()
								if M3.Unloaded or S.Unloaded then
									return
								end
								M3.FlyCFrame = nil
								M3.GateCleared = _F
								table.clear(M3.SavedCollide)
								table.clear(M3.SavedTransparency)
								table.clear(M3.SavedScales)
								_tkw(0.3)
								if M3.Unloaded or S.Unloaded then
									return
								end
								if aI.getFlag("AutoReturnOnRespawn", _F) then
									aO.toMyBase()
								end
								if aI.getFlag("CharInvisibleEnabled", _F) then
									aN.setInvisible(_T)
								end
								if aI.getFlag("CharScaleEnabled", _F) then
									aN.setScale(_T, aI.getFlag("CharScaleValue", 1))
								end
								if aI.getFlag("CharBigHeadEnabled", _F) then
									aN.setBigHead(_T)
								end
								aN.applyJumpAndGravity()
							end)
						end
						local aS = 0
						aI.registerStepHook("Mod03_TreadmillUpgradesMove", function(dt)
							if M3.Unloaded or S.Unloaded then
								return
							end
							local aT = aI.now()
							aF("Mod03.Treadmill", aK.step, aT)
							aF("Mod03.Upgrades", aL.step, aT)
							aF("Mod03.Progression", aM.step, aT)
							aF("Mod03.Speed", aN.stepSpeed, dt)
							aF("Mod03.Noclip", aN.stepNoclip)
							aF("Mod03.CharMods", aN.stepCharMods, dt)
							if (aT - aS) >= 1.0 then
								aS = aT
								aF("Mod03.Telemetry", aP)
							end
						end)
						aI.registerRenderHook("Mod03_FlyRender", function(dt)
							if M3.Unloaded or S.Unloaded then
								return
							end
							aF("Mod03.Fly", aN.stepFly, dt)
						end)
						aI.registerUnloadHook(function()
							M3.Unloaded = _T
							aO.cancelTravel()
							aI.disconnectAll()
							aN.cleanupFlyInstances()
							aN.restoreNoclip()
							aN.setInfJumpEnabled(_F)
							aN.setInstantPrompts(_F)
							aN.setResetWallPass(_F)
							aN.setFreeze(_F)
							aN.setSit(_F)
							aN.setInvisible(_F)
							aN.setScale(_F, 1)
							aN.setBigHead(_F)
							aK.setStaticControllerDisabled(_F)
							local aT = aI.getHumanoid(aE)
							if aT then
								if M3.SavedJumpPower ~= nil then
									aT.UseJumpPower = M3.SavedUseJumpPower ~= _F
									aT.JumpPower = M3.SavedJumpPower
									if M3.SavedJumpHeight ~= nil then
										aT.JumpHeight = M3.SavedJumpHeight
									end
									M3.SavedJumpPower = nil
									M3.SavedJumpHeight = nil
									M3.SavedUseJumpPower = nil
								end
								aT.WalkSpeed = 16
							end
							local ws = aI.getWorkspace()
							if ws and M3.SavedGravity ~= nil then
								ws.Gravity = M3.SavedGravity
								M3.SavedGravity = nil
							end
						end)
						aG.Util = aI
						aG.Discovery = aJ
						aG.Treadmill = aK
						aG.Upgrades = aL
						aG.Progression = aM
						aG.Movement = aN
						aG.Teleports = aO
						aG.State = M3
					end
				end
			end)()
			if type(al) == "function" then
				al(ak)
			end
		end
		do
			local al = (function()
				return function(am)
					local an = am.Library
					local ao = am.Tabs or {}
					local ap = ao.VisualTab or am.VisualTab
					local aq = ao.ServerTab or am.ServerTab
					local S = am.S
					local ar = am.State
					local as = am.Connections
					local at = am.safeCall
					local au = am.getFlag
					local av = am.clearConnection
					local aw = am.CLEAN_SLUG or "Steal_An_Egg"
					local ax = am.RARITY_LIST
						or { "Common", "Uncommon", "Rare", "SuperRare", "Epic", "Legendary", "Mythic", "Mythical" }
					local ay = am.RARITY_RANK
						or { Common = 1, Uncommon = 2, Rare = 3, SuperRare = 4, Epic = 5, Legendary = 6, Mythic = 7, Mythical = 8 }
					local az = am.RARITY_COLORS
						or {
							Common = _cr(190, 190, 190),
							Uncommon = _cr(95, 220, 115),
							Rare = _cr(70, 160, 255),
							SuperRare = _cr(120, 110, 255),
							Epic = _cr(185, 85, 255),
							Legendary = _cr(255, 190, 50),
							Mythic = _cr(255, 70, 115),
							Mythical = _cr(255, 65, 180),
						}
					local aA = {}
					am.VisualsExt = aA
					local aB = {}
					local aC = {}
					local U = {}
					do
						local function aD(aE)
							if am[aE] ~= nil then
								return am[aE]
							end
							if am.Services and am.Services[aE] ~= nil then
								return am.Services[aE]
							end
							local ok, aF = _pc(game.GetService, game, aE)
							if ok then
								return aF
							end
							return nil
						end
						U.Players = aD("Players")
						U.Workspace = aD("Workspace") or workspace
						U.ReplicatedStorage = aD("ReplicatedStorage")
						U.RunService = aD("RunService")
						U.TeleportService = aD("TeleportService")
						U.HttpService = aD("HttpService")
						U.VirtualUser = aD("VirtualUser")
						U.Lighting = aD("Lighting")
						U.GuiService = aD("GuiService")
						U.UserInputService = aD("UserInputService")
						U.Stats = aD("Stats")
						U.CoreGui = aD("CoreGui")
						U.TweenService = aD("TweenService")
						U.MarketplaceService = aD("MarketplaceService")
						U.LocalPlayer = am.LocalPlayer or (U.Players and U.Players.LocalPlayer) or nil
						local function aE()
							local fn = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(fn) == "function" then
								local ok, aF = _pc(fn)
								if ok and type(aF) == "table" then
									return aF
								end
							end
							return _G
						end
						function U.resolveExec(aF)
							local aG = aE()
							local aH = _rg(aG, aF)
							if aH ~= nil then
								return aH
							end
							aH = _rg(_G, aF)
							if aH ~= nil then
								return aH
							end
							local aI = _rg(aG, "syn") or _rg(_G, "syn")
							if type(aI) == "table" then
								local aJ = _rg(aI, aF)
								if aJ ~= nil then
									return aJ
								end
							end
							local aJ = _rg(aG, "http") or _rg(_G, "http")
							if type(aJ) == "table" then
								local aK = _rg(aJ, aF)
								if aK ~= nil then
									return aK
								end
							end
							return nil
						end
						function U.resolveRequest()
							local aF = U.resolveExec("request") or U.resolveExec("http_request")
							if type(aF) == "function" then
								return aF
							end
							local aG = U.resolveExec("syn")
							if type(aG) == "table" and type(_rg(aG, "request")) == "function" then
								return _rg(aG, "request")
							end
							local aH = U.resolveExec("http")
							if type(aH) == "table" and type(_rg(aH, "request")) == "function" then
								return _rg(aH, "request")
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
						function U.trackConn(aF)
							if aF ~= nil then
								_tin(aB, aF)
							end
							return aF
						end
						function U.onCleanup(fn)
							if type(fn) == "function" then
								_tin(aC, fn)
							end
						end
						function U.notify(aF, aG, aH, aI)
							if an and type(an.Notify) == "function" then
								_pc(function()
									an:Notify({
										Title = aF or "Katalyst",
										Description = _ts(aG or ""),
										Type = aH or "Info",
										Time = aI or 3,
									})
								end)
							end
						end
						function U.getCharacter()
							local lp = U.LocalPlayer
							if not lp then
								return nil
							end
							local ok, ch = _pc(function()
								return lp.Character
							end)
							if ok then
								return ch
							end
							return nil
						end
						function U.getRoot()
							local aF = U.getCharacter()
							if not aF or type(aF.FindFirstChild) ~= "function" then
								return nil
							end
							return aF:FindFirstChild("HumanoidRootPart") or aF.PrimaryPart
						end
						function U.getHumanoid()
							local aF = U.getCharacter()
							if not aF or type(aF.FindFirstChildOfClass) ~= "function" then
								return nil
							end
							return aF:FindFirstChildOfClass("Humanoid")
						end
						function U.getCamera()
							local ws = U.Workspace
							if not ws then
								return nil
							end
							local ok, aF = _pc(function()
								return ws.CurrentCamera
							end)
							if ok and aF then
								return aF
							end
							return nil
						end
						function U.getGuiParent()
							local aF = U.resolveExec("gethui")
							if type(aF) == "function" then
								local ok, aG = _pc(aF)
								if ok and _tf(aG) == "Instance" then
									return aG
								end
							end
							if U.CoreGui then
								return U.CoreGui
							end
							local lp = U.LocalPlayer
							if lp and type(lp.FindFirstChildOfClass) == "function" then
								return lp:FindFirstChildOfClass("PlayerGui")
							end
							return nil
						end
						function U.canAddFlag(aF)
							if not an or not an.Options then
								return _F
							end
							return an.Options[aF] == nil and (not an.Toggles or an.Toggles[aF] == nil)
						end
						function U.addToggle(aF, aG, aH)
							if not aF or not U.canAddFlag(aG) then
								return an and an.Options and an.Options[aG] or nil
							end
							return aF:AddToggle(aG, aH)
						end
						function U.addSlider(aF, aG, aH)
							if not aF or not U.canAddFlag(aG) then
								return an and an.Options and an.Options[aG] or nil
							end
							return aF:AddSlider(aG, aH)
						end
						function U.addDropdown(aF, aG, aH)
							if not aF or not U.canAddFlag(aG) then
								return an and an.Options and an.Options[aG] or nil
							end
							return aF:AddDropdown(aG, aH)
						end
						function U.addInput(aF, aG, aH)
							if not aF or not U.canAddFlag(aG) then
								return an and an.Options and an.Options[aG] or nil
							end
							return aF:AddInput(aG, aH)
						end
						function U.addColorPicker(aF, aG, aH)
							if not aF or not U.canAddFlag(aG) then
								return an and an.Options and an.Options[aG] or nil
							end
							return aF:AddColorPicker(aG, aH)
						end
						function U.trim(aF)
							if type(aF) ~= "string" then
								return ""
							end
							local aG = aF:gsub("%z", ""):match("^%s*(.-)%s*$")
							return aG or ""
						end
						function U.normalizeSet(aF)
							if type(aF) ~= "table" then
								if aF ~= nil then
									return { [aF] = _T }
								end
								return {}
							end
							local aG = {}
							for k, v in _pr(aF) do
								if type(k) == "number" then
									if v ~= nil then
										aG[v] = _T
									end
								elseif v then
									aG[k] = _T
								end
							end
							return aG
						end
						function U.formatDuration(aF, aG)
							local aH = _mx(0, _mf(_tn(aF) or 0))
							local aI = _mf(aH / 3600)
							local aJ = _mf((aH % 3600) / 60)
							local aK = aH % 60
							if aG then
								if aI > 0 then
									return _sf("%dh %02dm", aI, aJ)
								elseif aJ > 0 then
									return _sf("%dm %02ds", aJ, aK)
								end
								return _sf("%ds", aK)
							end
							if aI > 0 then
								return _sf("%dh %02dm %02ds", aI, aJ, aK)
							elseif aJ > 0 then
								return _sf("%dm %02ds", aJ, aK)
							end
							return _sf("%ds", aK)
						end
						function U.getPingMs()
							local lp = U.LocalPlayer
							if U.Stats then
								local ok, aF = _pc(function()
									local aG = U.Stats:FindFirstChild("Network")
									local aH = aG and aG:FindFirstChild("ServerStatsItem")
									local aI = aH and aH:FindFirstChild("Data Ping")
									if aI and type(aI.GetValue) == "function" then
										return _mf(aI:GetValue())
									end
									return nil
								end)
								if ok and type(aF) == "number" and aF >= 0 then
									return aF
								end
							end
							if lp and type(lp.GetNetworkPing) == "function" then
								local ok, aF = _pc(lp.GetNetworkPing, lp)
								if ok and type(aF) == "number" then
									return _mx(0, _mf(aF * 2000))
								end
							end
							return 0
						end
						function U.getMemoryMb()
							if U.Stats and type(U.Stats.GetTotalMemoryUsageMb) == "function" then
								local ok, mb = _pc(U.Stats.GetTotalMemoryUsageMb, U.Stats)
								if ok and type(mb) == "number" then
									return _mf(mb)
								end
							end
							return 0
						end
						function U.safeReadJson(aF)
							local aG = U.resolveExec("isfile")
							local aH = U.resolveExec("readfile")
							if type(aG) ~= "function" or type(aH) ~= "function" or not U.HttpService then
								return nil
							end
							local aI, aJ = _pc(aG, aF)
							if not aI or not aJ then
								return nil
							end
							local aK, aL = _pc(aH, aF)
							if not aK or type(aL) ~= "string" or aL == "" then
								return nil
							end
							local aM, aN = _pc(U.HttpService.JSONDecode, U.HttpService, aL)
							if aM and type(aN) == "table" then
								return aN
							end
							return nil
						end
						function U.safeWriteJson(aF, aG)
							local aH = U.resolveExec("makefolder")
							local aI = U.resolveExec("writefile")
							if type(aI) ~= "function" or not U.HttpService then
								return _F
							end
							if type(aH) == "function" then
								_pc(aH, "KatalystHub")
								local aJ = aF:match("^(.*)[/\\]")
								if aJ and aJ ~= "" then
									_pc(aH, aJ)
								end
							end
							local aJ, aK = _pc(U.HttpService.JSONEncode, U.HttpService, aG)
							if not aJ or type(aK) ~= "string" then
								return _F
							end
							local aL = _pc(aI, aF, aK)
							return aL
						end
						function U.safeDeleteFile(aF)
							local aG = U.resolveExec("isfile")
							local aH = U.resolveExec("delfile")
							if type(aH) ~= "function" then
								return _F
							end
							if type(aG) == "function" then
								local ok, aI = _pc(aG, aF)
								if not ok or not aI then
									return _F
								end
							end
							return _pc(aH, aF)
						end
						function U.copyToClipboard(aF)
							local aG = U.resolveExec("setclipboard") or U.resolveExec("toclipboard")
							if type(aG) ~= "function" then
								return _F
							end
							return _pc(aG, _ts(aF))
						end
						function U.parseServerLink(aF)
							local s = U.trim(_ts(aF or ""))
							if s == "" then
								return nil, nil
							end
							local aG = s:match("gameInstanceId=([%x%-]+)")
							if not aG then
								aG = s:match("^%s*(%x+%-%x+%-%x+%-%x+%-%x+)%s*$")
							end
							if not aG then
								aG = s:match(
									"(%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x)"
								)
							end
							if not aG then
								return nil, nil
							end
							local aH = _tn(s:match("placeId=(%d+)")) or _tn(s:match("/games/(%d+)")) or game.PlaceId
							return aH, aG
						end
						function U.readFlag(aF, aG)
							if an and an.Options and an.Options[aF] ~= nil then
								local aH = an.Options[aF]
								if type(aH) == "table" and aH.Value ~= nil then
									return aH.Value
								end
							end
							if an and an.Flags and an.Flags[aF] ~= nil then
								return an.Flags[aF]
							end
							return au(aF, aG)
						end
						aA.ResolveExec = U.resolveExec
						aA.GetPingMs = U.getPingMs
						aA.GetMemoryMb = U.getMemoryMb
						aA.ParseServerLink = U.parseServerLink
					end
					local aD = {
						Modules = {},
						LocalSlot = nil,
						LastSlotCheck = 0,
						PromptCache = { list = {}, time = 0 },
						SnapshotCache = { records = {}, byUid = {}, time = 0 },
						CatalogLoaded = _F,
						PetDisplayList = {},
						PetDisplayToId = {},
						MutationsList = { "None" },
						RarityList = nil,
					}
					do
						local aE = {
							Common = _cr(190, 190, 190),
							Uncommon = _cr(95, 220, 115),
							Rare = _cr(70, 160, 255),
							SuperRare = _cr(120, 110, 255),
							Epic = _cr(185, 85, 255),
							Legendary = _cr(255, 190, 50),
							Mythic = _cr(255, 70, 115),
							Mythical = _cr(255, 65, 180),
							Secret = _cr(50, 240, 220),
							Godly = _cr(255, 95, 45),
							Exclusive = _cr(255, 225, 90),
							Celestial = _cr(165, 230, 255),
							Divine = _cr(255, 250, 175),
						}
						local function aF(aG, ...)
							local aH = aG
							for _, aI in _ip({ ... }) do
								if not aH or type(aH.FindFirstChild) ~= "function" then
									return nil
								end
								aH = aH:FindFirstChild(aI)
							end
							return aH
						end
						local function aG(aH, ...)
							if aD.Modules[aH] ~= nil then
								if aD.Modules[aH] == _F then
									return nil
								end
								return aD.Modules[aH]
							end
							local rs = U.ReplicatedStorage
							if not rs then
								aD.Modules[aH] = _F
								return nil
							end
							local aI = aF(rs, ...)
							if not aI or not aI:IsA("ModuleScript") then
								aD.Modules[aH] = _F
								return nil
							end
							local aJ = _rg(_G, "require") or require
							local ok, aK = _pc(aJ, aI)
							if ok and aK ~= nil then
								aD.Modules[aH] = aK
								return aK
							end
							aD.Modules[aH] = _F
							return nil
						end
						function U.getAssetDirectory()
							local aH = aG("Data.Assets", "Data", "Assets")
							if type(aH) ~= "table" then
								return nil
							end
							local aI = aH.Directory or aH.Assets or aH
							if type(aI) == "table" then
								return aI
							end
							return nil
						end
						function U.getRarityList()
							if aD.RarityList then
								return aD.RarityList
							end
							local aH = aG("Data.Rarity", "Data", "Rarity")
							if type(aH) == "table" and type(aH.Rarities) == "table" and #aH.Rarities > 0 then
								local aI = {}
								for _, r in _ip(aH.Rarities) do
									if type(r) == "table" and r._id then
										_tin(aI, _ts(r._id))
									elseif type(r) == "string" then
										_tin(aI, r)
									end
								end
								if #aI > 0 then
									aD.RarityList = aI
									return aI
								end
							end
							aD.RarityList = ax
							return ax
						end
						function U.resolveAssetRarityId(aH)
							if type(aH) ~= "table" then
								return nil
							end
							local aI = type(aH.AssetCategory) == "string" and aH.AssetCategory
								or (type(aH.Category) == "string" and aH.Category or nil)
							if not aI then
								return nil
							end
							local aJ = U.getAssetDirectory()
							if not aJ then
								return nil
							end
							local aK = aJ[aI]
							if type(aK) == "table" and type(aK.Rarity) == "table" and aK.Rarity._id then
								return _ts(aK.Rarity._id)
							end
							return nil
						end
						function U.resolveAssetRarityNumber(aH)
							if type(aH) ~= "table" then
								return 0
							end
							local aI = type(aH.AssetCategory) == "string" and aH.AssetCategory
								or (type(aH.Category) == "string" and aH.Category or nil)
							if not aI then
								return 0
							end
							local aJ = U.getAssetDirectory()
							if not aJ then
								return 0
							end
							local aK = aJ[aI]
							if type(aK) == "table" and type(aK.Rarity) == "table" then
								return _tn(aK.Rarity.RarityNumber) or 0
							end
							return 0
						end
						function U.resolveAssetModelWeight(aH, aI)
							if type(aH) == "table" then
								if type(aH.Samclp) == "number" then
									return aH.Samclp
								end
								if type(aH.Weight) == "number" then
									return aH.Weight
								end
							end
							local aJ = type(aH) == "string" and aH
								or (type(aH) == "table" and (aH.AssetCategory or aH.Category) or nil)
							if aJ then
								local aK = U.getAssetDirectory()
								if aK and type(aK[aJ]) == "table" then
									local w = _tn(aK[aJ].ModelWeight)
									if w then
										return w
									end
								end
							end
							return aI or 0
						end
						function U.resolveRarityColor(aH)
							if type(aH) ~= "string" or aH == "" then
								return _cr(150, 150, 150)
							end
							if az[aH] then
								return az[aH]
							end
							if aE[aH] then
								return aE[aH]
							end
							local aI = aH:lower()
							for k, aJ in _pr(aE) do
								if aI:find(k:lower(), 1, _T) then
									return aJ
								end
							end
							for k, aJ in _pr(az) do
								if aI:find(k:lower(), 1, _T) then
									return aJ
								end
							end
							return _cr(150, 150, 150)
						end
						function U.resolveRarityRank(aH)
							if type(aH) ~= "string" then
								return 0
							end
							if ay[aH] then
								return ay[aH]
							end
							local aI = aH:lower()
							for k, aJ in _pr(ay) do
								if aI:find(k:lower(), 1, _T) then
									return aJ
								end
							end
							if aI:find("secret", 1, _T) then
								return 9
							elseif aI:find("godly", 1, _T) then
								return 10
							elseif aI:find("divine", 1, _T) or aI:find("celestial", 1, _T) then
								return 11
							end
							return 0
						end
						function U.loadAssetCatalog()
							if aD.CatalogLoaded then
								return aD.PetDisplayList, aD.PetDisplayToId, aD.MutationsList
							end
							aD.CatalogLoaded = _T
							local aH = U.getAssetDirectory()
							if type(aH) == "table" then
								for k, v in _pr(aH) do
									if type(v) == "table" and v.DisplayName then
										local aI = (type(v.Rarity) == "table" and v.Rarity._id) and _ts(v.Rarity._id)
											or "Common"
										local aJ = _ts(v.DisplayName) .. "    " .. aI
										aD.PetDisplayToId[aJ] = k
										_tin(aD.PetDisplayList, aJ)
									end
								end
								table.sort(aD.PetDisplayList)
							end
							local rs = U.ReplicatedStorage
							if rs then
								local shared = rs:FindFirstChild("Shared")
								local aI = shared and shared:FindFirstChild("Modules")
								if aI then
									for _, aJ in _ip(aI:GetChildren()) do
										if aJ:IsA("ModuleScript") and aJ.Name:lower():find("mutat", 1, _T) then
											local aK = _rg(_G, "require") or require
											local ok, aL = _pc(aK, aJ)
											if ok and type(aL) == "table" and type(aL.All) == "function" then
												local aM, aN = _pc(aL.All)
												if aM and type(aN) == "table" then
													local aO = {}
													for _, aP in _pr(aN) do
														if type(aP) == "table" and aP.Id ~= nil then
															local aQ = _ts(aP.Id)
															if aQ ~= "" and aQ ~= "None" then
																_tin(aO, aQ)
															end
														end
													end
													table.sort(aO)
													aD.MutationsList = { "None" }
													for _, aP in _ip(aO) do
														_tin(aD.MutationsList, aP)
													end
													break
												end
											end
										end
									end
								end
							end
							return aD.PetDisplayList, aD.PetDisplayToId, aD.MutationsList
						end
						function U.getHomesteadOwnersBySlot()
							local aH = am.getSharedRemotes and am.getSharedRemotes()
							local aI = am.findRemoteIn and am.findRemoteIn(aH, "Homestead", "AskState")
							if not aI and am.findAnyRemote then
								aI = am.findAnyRemote("AskState")
							end
							if aI and am.callRemote then
								local ok, aJ = am.callRemote(aI)
								if ok and type(aJ) == "table" and type(aJ.OwnersBySlot) == "table" then
									return aJ.OwnersBySlot
								end
							end
							return nil
						end
						function U.resolveLocalSlot()
							local aH = os.clock()
							if aD.LocalSlot and (aH - aD.LastSlotCheck) < 10 then
								return aD.LocalSlot
							end
							aD.LastSlotCheck = aH
							local lp = U.LocalPlayer
							local aI = U.getHomesteadOwnersBySlot()
							if aI and lp then
								local aJ = _ts(lp.UserId)
								for aK, aL in _pr(aI) do
									if _ts(aL) == aJ then
										aD.LocalSlot = _ts(aK)
										return aD.LocalSlot
									end
								end
							end
							if am.getLocalPlot then
								local aJ = am.getLocalPlot()
								if aJ then
									aD.LocalSlot = aJ.Name
									return aD.LocalSlot
								end
							end
							return nil
						end
						function U.getPlotReturnPosition()
							local aH = U.resolveLocalSlot()
							local ws = U.Workspace
							local aI = ws and ws:FindFirstChild("Plots")
							if aH and aI then
								local aJ = aI:FindFirstChild(aH)
								if aJ then
									local cp = aJ:FindFirstChild("CenterPoint")
									if cp and cp:IsA("BasePart") then
										return cp.Position
									end
									local aK = aJ:FindFirstChild("Spawn") or aJ:FindFirstChild("PlotCenter")
									if aK and aK:IsA("BasePart") then
										return aK.Position
									end
								end
							end
							local aJ = U.getCharacter()
							if aJ and aJ.PrimaryPart then
								return aJ.PrimaryPart.Position
							end
							return _vn(0, 12, 0)
						end
						function U.getFieldEggSnapshotCached(aH)
							local aI = os.clock()
							local aJ = aD.SnapshotCache
							if (aI - aJ.time) < (aH or 1.2) and #aJ.records > 0 then
								return aJ.records, aJ.byUid
							end
							local aK = {}
							if am.getFieldEggSnapshot then
								local ok, aL = _pc(am.getFieldEggSnapshot)
								if ok and type(aL) == "table" then
									aK = aL
								end
							end
							local aL = {}
							for _, aM in _ip(aK) do
								if type(aM) == "table" and aM.Uid ~= nil then
									aL[_ts(aM.Uid)] = aM
								end
							end
							aJ.records = aK
							aJ.byUid = aL
							aJ.time = aI
							return aK, aL
						end
						function U.getFieldEggRecordByUid(aH)
							if aH == nil then
								return nil
							end
							local _, aI = U.getFieldEggSnapshotCached(1.0)
							return aI[_ts(aH)]
						end
						function U.getFieldEggPromptsCached()
							local aH = os.clock()
							if (aH - aD.PromptCache.time) < 1.0 then
								return aD.PromptCache.list
							end
							local aI = {}
							local ws = U.Workspace
							if ws then
								for _, aJ in _ip(ws:GetDescendants()) do
									if aJ:IsA("ProximityPrompt") then
										local aK = aJ.Name:lower()
										local aL = _ts(aJ.ActionText or ""):lower()
										local aM = _ts(aJ.ObjectText or ""):lower()
										if
											aJ.Name == "RpcchPctpTvv"
											or aK:find("egg", 1, _T)
											or aL:find("steal", 1, _T)
											or aM:find("egg", 1, _T)
										then
											_tin(aI, aJ)
										end
									end
								end
							end
							aD.PromptCache.list = aI
							aD.PromptCache.time = aH
							return aI
						end
						function U.getLegalWalkSpeed()
							local aH = nil
							local aI = aG("Shared.Save", "Shared", "Save")
							local lp = U.LocalPlayer
							if type(aI) == "table" and type(aI.Get) == "function" and lp then
								local ok, aJ = _pc(aI.Get, lp)
								if ok and type(aJ) == "table" and type(aJ.SpeedPower) == "number" then
									aH = aJ.SpeedPower
								end
							end
							local aJ = aG("Shared.SpeedUtils", "Shared", "SpeedUtils")
								or aG("Shared.Modules.SpeedUtils", "Shared", "Modules", "SpeedUtils")
							if aH == nil and type(aJ) == "table" and type(aJ.ReadProjected) == "function" then
								local ok, aK = _pc(aJ.ReadProjected)
								if ok and type(aK) == "number" then
									aH = aK
								end
							end
							if aH ~= nil and type(aJ) == "table" and type(aJ.SpeedPowerToWalkSpeed) == "function" then
								local ok, ws = _pc(aJ.SpeedPowerToWalkSpeed, aH)
								if ok and type(ws) == "number" then
									return _mx(16, ws), aH
								end
							end
							return _tn(U.readFlag("WalkSpeedValue", 32)) or 32, aH
						end
						aA.GetRarityList = U.getRarityList
						aA.ResolveRarityColor = U.resolveRarityColor
						aA.ResolveRarityRank = U.resolveRarityRank
						aA.ResolveLocalSlot = U.resolveLocalSlot
						aA.GetPlotReturnPosition = U.getPlotReturnPosition
						aA.GetFieldEggSnapshotCached = U.getFieldEggSnapshotCached
						aA.GetFieldEggRecordByUid = U.getFieldEggRecordByUid
						aA.GetLegalWalkSpeed = U.getLegalWalkSpeed
					end
					local aE = {
						Entries = {},
						DrawingEntries = {},
						SnapshotEntries = {},
						LastScan = 0,
						LastSummary = "Idle",
						StatusLabel = nil,
						DescendantConn = nil,
						DescendantRemovingConn = nil,
						Dirty = _T,
					}
					do
						local aF = ap and ap:AddGroupbox("Egg ESP & Rarity Filter", "sparkles") or nil
						local function aG(aH)
							if _tf(aH) ~= "Instance" then
								return nil
							end
							if aH:IsA("BasePart") then
								return aH
							end
							if aH:IsA("Model") then
								return aH.PrimaryPart or aH:FindFirstChildWhichIsA("BasePart", _T)
							end
							return aH:FindFirstChildWhichIsA("BasePart", _T)
						end
						local function aH(aI)
							local aJ = aG(aI)
							if aJ then
								return aJ.Position, aJ
							end
							if aI:IsA("Model") then
								local ok, aK = _pc(aI.GetPivot, aI)
								if ok and aK then
									return aK.Position, nil
								end
							end
							return nil, nil
						end
						local function aI(aJ)
							if not aJ then
								return
							end
							if aJ.hl and _tf(aJ.hl) == "Instance" then
								_pc(aJ.hl.Destroy, aJ.hl)
							end
							if aJ.bb and _tf(aJ.bb) == "Instance" then
								_pc(aJ.bb.Destroy, aJ.bb)
							end
							if aJ.line then
								_pc(function()
									aJ.line.Visible = _F
									aJ.line:Remove()
								end)
							end
							if aJ.drawText then
								_pc(function()
									aJ.drawText.Visible = _F
									aJ.drawText:Remove()
								end)
							end
						end
						local function aJ()
							for aK, aL in _pr(aE.Entries) do
								aI(aL)
								aE.Entries[aK] = nil
							end
							for aK, aL in _pr(aE.SnapshotEntries) do
								aI(aL)
								aE.SnapshotEntries[aK] = nil
							end
							if type(am.clearEggESP) == "function" then
								_pc(am.clearEggESP)
							end
							if aE.StatusLabel then
								aE.StatusLabel:SetText("Egg ESP: 0 tracked")
							end
						end
						local function aK(aL)
							local aM = U.normalizeSet(U.readFlag("EggESPRarityFilter", nil))
							local aN = next(aM) ~= nil
							local aO = U.readFlag("EggESPMinTier", "Any")
							local aP = U.resolveRarityRank(aL)
							local aQ = (type(aO) == "string" and aO ~= "Any") and U.resolveRarityRank(aO) or 0
							if aN and not aM[aL] then
								if aQ > 0 and aP >= aQ then
									return _T
								end
								return _F
							end
							if aQ > 0 and aP < aQ then
								return _F
							end
							return _T
						end
						local function aL(aM, aN)
							local aO = aM:GetAttribute("Uid") or aM:GetAttribute("EggUid") or aM:GetAttribute("Id")
							local aP = aO and aN[_ts(aO)] or nil
							local aQ = aM:GetAttribute("Rarity")
								or (aP and aP.Rarity)
								or U.resolveAssetRarityId(aP)
								or "Common"
							aQ = _ts(aQ)
							local aR = aM:GetAttribute("Weight")
								or aM:GetAttribute("ModelWeight")
								or (aP and (aP.Weight or aP.Samclp))
								or U.resolveAssetModelWeight(aP, nil)
							local aS = aM:GetAttribute("Mutation")
								or aM:GetAttribute("BaseMutation")
								or (aP and (aP.Mutation or aP.BaseMutation))
							local aT = aM:GetAttribute("DisplayName")
								or (aP and (aP.DisplayName or aP.AssetCategory or aP.Category))
								or aM.Name
							return {
								uid = aO and _ts(aO) or nil,
								rarity = aQ,
								weight = _tn(aR),
								mutation = (aS ~= nil and _ts(aS) ~= "" and _ts(aS) ~= "None") and _ts(aS) or nil,
								displayName = _ts(aT),
							}
						end
						local function aM(aN, aO)
							local aP = {}
							if aN.mutation then
								_tin(aP, _sf("[%s] %s", aN.mutation, aN.displayName))
							else
								_tin(aP, aN.displayName)
							end
							_tin(aP, "[" .. aN.rarity .. "]")
							if U.readFlag("EggESPShowWeight", _T) and aN.weight and aN.weight > 0 then
								_tin(aP, _sf("(%.1fkg)", aN.weight))
							end
							if U.readFlag("EggESPShowDistance", _T) and aO then
								_tin(aP, _sf("[%dm]", _mf(aO)))
							end
							return _tcc(aP, " ")
						end
						local function aN(aO)
							if _tf(aO) ~= "Instance" or not aO.Parent then
								return _F
							end
							local aP = U.getCharacter()
							if aP and aO:IsDescendantOf(aP) then
								return _F
							end
							local aQ = U.getGuiParent()
							if aQ and aO:IsDescendantOf(aQ) then
								return _F
							end
							if not (aO:IsA("Model") or aO:IsA("BasePart")) then
								return _F
							end
							if aO:IsA("BasePart") and aO.Parent and aO.Parent:IsA("Model") then
								if
									aO.Parent:GetAttribute("Rarity") ~= nil or aO.Parent.Name:lower():find("egg", 1, _T)
								then
									return _F
								end
							end
							if
								aO:GetAttribute("Rarity") ~= nil
								or aO:GetAttribute("Weight") ~= nil
								or aO:GetAttribute("Uid") ~= nil
							then
								return _T
							end
							local aR = aO.Name:lower()
							if
								aR:find("egg", 1, _T)
								and not aR:find("resetwall", 1, _T)
								and not aR:find("slot", 1, _T)
							then
								return _T
							end
							return _F
						end
						local function aO(aP, aQ, aR, aS)
							local aT = aE.Entries[aP]
							local aU = aG(aP)
							if not aU then
								return
							end
							local aV = U.readFlag("EggESPChamsEnabled", _T)
							local aW = U.readFlag("EggESPLabelEnabled", _T)
							local aX = _tn(U.readFlag("EggESPFillTransparency", 0.65)) or 0.65
							local aY = _tn(U.readFlag("EggESPTextSize", 13)) or 13
							if not aT then
								aT = { obj = aP, part = aU }
								aE.Entries[aP] = aT
							end
							aT.part = aU
							aT.meta = aQ
							aT.color = aS
							if aV then
								if not aT.hl or not aT.hl.Parent then
									local hl = _iw("Highlight")
									hl.Name = "_ZeroEggHL"
									hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
									hl.Adornee = aP
									hl.Parent = aP
									aT.hl = hl
								end
								aT.hl.FillColor = aS
								aT.hl.OutlineColor = aS
								aT.hl.FillTransparency = aX
								aT.hl.OutlineTransparency = 0
								aT.hl.Enabled = _T
							elseif aT.hl then
								aT.hl:Destroy()
								aT.hl = nil
							end
							if aW then
								if not aT.bb or not aT.bb.Parent then
									local bb = _iw("BillboardGui")
									bb.Name = "_ZeroEggBB"
									bb.Size = _uo(220, 34)
									bb.StudsOffset = _vn(0, 2.75, 0)
									bb.AlwaysOnTop = _T
									bb.MaxDistance = 3500
									bb.Adornee = aU
									bb.Parent = aU
									local aZ = _iw("TextLabel")
									aZ.Name = "Label"
									aZ.Size = _us(1, 1)
									aZ.BackgroundTransparency = 1
									aZ.Font = Enum.Font.GothamBold
									aZ.TextStrokeTransparency = 0.2
									aZ.TextStrokeColor3 = _cn(0, 0, 0)
									aZ.Parent = bb
									aT.bb = bb
									aT.lbl = aZ
								end
								aT.bb.Adornee = aU
								aT.bb.Enabled = _T
								if aT.lbl then
									aT.lbl.TextSize = aY
									aT.lbl.TextColor3 = aS
									aT.lbl.Text = aM(aQ, aR)
								end
							elseif aT.bb then
								aT.bb:Destroy()
								aT.bb = nil
								aT.lbl = nil
							end
						end
						local function aP()
							local aQ = U.readFlag("EggESP", _F)
							if not aQ then
								aJ()
								return 0
							end
							if type(am.clearEggESP) == "function" then
								_pc(am.clearEggESP)
							end
							local ws = U.Workspace
							if not ws then
								return 0
							end
							local aR = U.getRoot()
							local aS = U.getCamera()
							local aT = (aR and aR.Position) or (aS and aS.CFrame.Position)
							local aU = _tn(U.readFlag("EggESPMaxDistance", 1500)) or 1500
							local aV = U.readFlag("EggESPUseCustomColor", _F)
							local aW = U.readFlag("EggESPCustomColor", _cr(255, 220, 80))
							local _, aX = U.getFieldEggSnapshotCached(1.2)
							local aY = {}
							local aZ = 0
							local a0 = nil
							local a1 = -1
							for _, a2 in _ip(ws:GetDescendants()) do
								if aN(a2) then
									local a3, a4 = aH(a2)
									if a3 and a4 then
										local a5 = aT and (a3 - aT).Magnitude or 0
										if a5 <= aU then
											local a6 = aL(a2, aX)
											if aK(a6.rarity) then
												aY[a2] = _T
												aZ += 1
												local a7 = U.resolveRarityRank(a6.rarity)
												if a7 > a1 then
													a1 = a7
													a0 = a6.rarity
												end
												local a8 = (aV and _tf(aW) == "Color3") and aW
													or U.resolveRarityColor(a6.rarity)
												aO(a2, a6, aT and a5 or nil, a8)
											end
										end
									end
								end
							end
							for a2, a3 in _pr(aE.Entries) do
								if not aY[a2] or _tf(a2) ~= "Instance" or not a2.Parent then
									aI(a3)
									aE.Entries[a2] = nil
								end
							end
							aE.LastScan = os.clock()
							aE.Dirty = _F
							if aE.StatusLabel then
								if a0 then
									aE.StatusLabel:SetText(_sf("Egg ESP: %d tracked (Top: %s)", aZ, a0))
								else
									aE.StatusLabel:SetText(_sf("Egg ESP: %d tracked", aZ))
								end
							end
							return aZ
						end
						local function aQ()
							local aR = U.readFlag("EggESP", _F)
							local aS = U.readFlag("EggESPDrawingTracers", _F)
							local aT = (aR and aS) and U.resolveDrawing() or nil
							local aU = U.getCamera()
							if not aT or not aU then
								for _, aV in _pr(aE.Entries) do
									if aV.line then
										_pc(function()
											aV.line.Visible = _F
										end)
									end
								end
								return
							end
							local vp = aU.ViewportSize
							local aV = _v2(vp.X * 0.5, vp.Y * 0.92)
							for _, aW in _pr(aE.Entries) do
								if aW.part and aW.part.Parent then
									local aX, aY = aU:WorldToViewportPoint(aW.part.Position)
									if aY and aX.Z > 0 then
										if not aW.line then
											local aZ, a0 = _pc(aT.new, "Line")
											if aZ and a0 then
												a0.Thickness = 1.5
												a0.Transparency = 0.85
												aW.line = a0
											end
										end
										if aW.line then
											aW.line.From = aV
											aW.line.To = _v2(aX.X, aX.Y)
											aW.line.Color = aW.color or _cr(255, 255, 255)
											aW.line.Visible = _T
										end
									elseif aW.line then
										aW.line.Visible = _F
									end
								elseif aW.line then
									aW.line.Visible = _F
								end
							end
						end
						if aF then
							local aR = an and an.Options and an.Options.EggESP
							if aR and type(aR.OnChanged) == "function" then
								aR:OnChanged(function(aS)
									ar.EggESP = aS and _T or _F
									aE.Dirty = _T
									if aS then
										aP()
									else
										aJ()
									end
								end)
							else
								U.addToggle(aF, "EggESP", {
									Text = "Egg ESP",
									Description = "Highlights eggs with rarity color, weight and distance",
									Default = _F,
									Callback = function(aS)
										ar.EggESP = aS and _T or _F
										aE.Dirty = _T
										if aS then
											aP()
										else
											aJ()
										end
									end,
								})
							end
							local aS = U.getRarityList()
							local aT = {}
							for _, r in _ip(aS) do
								aT[r] = _T
							end
							U.addDropdown(aF, "EggESPRarityFilter", {
								Text = "Egg Rarity Filter",
								Description = "Which egg rarities are shown in Egg ESP",
								Values = aS,
								Default = aT,
								Multi = _T,
								Callback = function()
									aE.Dirty = _T
									if U.readFlag("EggESP", _F) then
										aP()
									end
								end,
							})
							local aU = { "Any" }
							for _, r in _ip(aS) do
								_tin(aU, r)
							end
							U.addDropdown(aF, "EggESPMinTier", {
								Text = "Minimum Rarity Tier",
								Description = "Always shows eggs at or above this rarity tier",
								Values = aU,
								Default = "Any",
								Multi = _F,
								Callback = function()
									aE.Dirty = _T
									if U.readFlag("EggESP", _F) then
										aP()
									end
								end,
							})
							U.addToggle(aF, "EggESPChamsEnabled", {
								Text = "Highlight Chams",
								Default = _T,
								Callback = function()
									aE.Dirty = _T
								end,
							})
							U.addToggle(aF, "EggESPLabelEnabled", {
								Text = "Billboard Labels",
								Default = _T,
								Callback = function()
									aE.Dirty = _T
								end,
							})
							U.addToggle(aF, "EggESPShowWeight", {
								Text = "Show Weight (kg)",
								Default = _T,
								Callback = function()
									aE.Dirty = _T
								end,
							})
							U.addToggle(aF, "EggESPShowDistance", {
								Text = "Show Distance",
								Default = _T,
								Callback = function()
									aE.Dirty = _T
								end,
							})
							U.addToggle(aF, "EggESPDrawingTracers", {
								Text = "Drawing Tracer Lines",
								Description = "Draws screen tracers to tracked eggs if Drawing API exists",
								Default = _F,
								Callback = function(aV)
									if aV and not U.resolveDrawing() then
										U.notify(
											"Egg ESP",
											"Drawing API is not available on this executor",
											"Warning",
											3
										)
									end
								end,
							})
							U.addToggle(aF, "EggESPUseCustomColor", {
								Text = "Override Rarity Color",
								Default = _F,
								Callback = function()
									aE.Dirty = _T
								end,
							})
							U.addColorPicker(aF, "EggESPCustomColor", {
								Text = "Custom Egg Color",
								Default = _cr(255, 220, 80),
								Callback = function()
									aE.Dirty = _T
								end,
							})
							U.addSlider(aF, "EggESPFillTransparency", {
								Text = "Highlight Fill Transparency",
								Default = 0.65,
								Min = 0,
								Max = 1,
								Decimals = 2,
								Callback = function()
									aE.Dirty = _T
								end,
							})
							U.addSlider(aF, "EggESPMaxDistance", {
								Text = "Max ESP Distance",
								Default = 1500,
								Min = 50,
								Max = 3000,
								Decimals = 0,
								Suffix = " m",
								Callback = function()
									aE.Dirty = _T
								end,
							})
							U.addSlider(aF, "EggESPTextSize", {
								Text = "Billboard Text Size",
								Default = 13,
								Min = 10,
								Max = 22,
								Decimals = 0,
								Callback = function()
									aE.Dirty = _T
								end,
							})
							U.addSlider(aF, "EggESPRefreshInterval", {
								Text = "Refresh Interval",
								Default = 1.5,
								Min = 0.3,
								Max = 5.0,
								Decimals = 1,
								Suffix = " s",
								Callback = function()
									aE.Dirty = _T
								end,
							})
							aE.StatusLabel = aF:AddLabel("Egg ESP: 0 tracked")
							aF:AddButtonRow({
								Text = "Refresh Egg ESP",
								Callback = function()
									local aV = aP()
									U.notify("Egg ESP", "Scanned " .. _ts(aV) .. " matching egg(s)", "Info", 2)
								end,
							}, {
								Text = "Clear Egg ESP",
								Callback = function()
									aJ()
									U.notify("Egg ESP", "Cleared all Egg ESP overlays", "Info", 2)
								end,
							})
						end
						if U.Workspace then
							U.trackConn(U.Workspace.DescendantAdded:Connect(function(aR)
								if U.readFlag("EggESP", _F) and aN(aR) then
									aE.Dirty = _T
								end
							end))
							U.trackConn(U.Workspace.DescendantRemoving:Connect(function(aR)
								if aE.Entries[aR] then
									aI(aE.Entries[aR])
									aE.Entries[aR] = nil
								end
							end))
						end
						_tin(S.StepHooks, {
							name = "Visuals_EggESP_Step",
							fn = function()
								if not U.readFlag("EggESP", _F) then
									if next(aE.Entries) ~= nil then
										aJ()
									end
									return
								end
								local aR = _tn(U.readFlag("EggESPRefreshInterval", 1.5)) or 1.5
								if aE.Dirty or (os.clock() - aE.LastScan) >= aR then
									aP()
								end
							end,
						})
						_tin(S.RenderHooks, { name = "Visuals_EggESP_Render", fn = aQ })
						U.onCleanup(aJ)
						aA.RefreshEggESP = aP
						aA.ClearEggESP = aJ
					end
					local aF =
						{ Entries = {}, BaseEntries = {}, LastBaseScan = 0, LastPlayerScan = 0, BaseStatusLabel = nil }
					do
						local aG = ap and ap:AddGroupbox("Player & Base ESP", "users") or nil
						local function aH(d)
							if d then
								_pc(function()
									d.Visible = _F
									d:Remove()
								end)
							end
						end
						local function aI(aJ)
							local aK = aF.Entries[aJ]
							if not aK then
								return
							end
							if aK.hl and _tf(aK.hl) == "Instance" then
								_pc(aK.hl.Destroy, aK.hl)
							end
							if aK.bb and _tf(aK.bb) == "Instance" then
								_pc(aK.bb.Destroy, aK.bb)
							end
							aH(aK.box)
							aH(aK.tracer)
							aH(aK.nameDraw)
							aF.Entries[aJ] = nil
						end
						local function aJ()
							for aK in _pr(aF.Entries) do
								aI(aK)
							end
						end
						local function aK(aL)
							local aM = aF.BaseEntries[aL]
							if not aM then
								return
							end
							if aM.hl and _tf(aM.hl) == "Instance" then
								_pc(aM.hl.Destroy, aM.hl)
							end
							if aM.bb and _tf(aM.bb) == "Instance" then
								_pc(aM.bb.Destroy, aM.bb)
							end
							if aM.tmHl and _tf(aM.tmHl) == "Instance" then
								_pc(aM.tmHl.Destroy, aM.tmHl)
							end
							aF.BaseEntries[aL] = nil
						end
						local function aL()
							for aM in _pr(aF.BaseEntries) do
								aK(aM)
							end
							if aF.BaseStatusLabel then
								aF.BaseStatusLabel:SetText("Base ESP: 0 plots tracked")
							end
						end
						local function aM()
							if U.readFlag("PlayerESPRainbow", _F) then
								local aN = (os.clock() * 0.25) % 1
								return _C3.fromHSV(aN, 0.85, 1)
							end
							local aN = U.readFlag("PlayerESPColor", _cr(90, 200, 255))
							if _tf(aN) == "Color3" then
								return aN
							end
							return _cr(90, 200, 255)
						end
						local function aN()
							if not U.readFlag("PlayerESPEnabled", _F) then
								aJ()
								return
							end
							local aO = U.Players
							if not aO then
								return
							end
							local lp = U.LocalPlayer
							local aP = U.getRoot()
							local aQ = _tn(U.readFlag("PlayerESPMaxDistance", 1500)) or 1500
							local aR = U.readFlag("PlayerESPChams", _T)
							local aS = U.readFlag("PlayerESPNames", _T)
							local aT = U.readFlag("PlayerESPShowHealth", _T)
							local aU = aM()
							local aV = {}
							for _, aW in _ip(aO:GetPlayers()) do
								if aW ~= lp then
									aV[aW] = _T
									local aX, aY = _pc(function()
										return aW.Character
									end)
									local aZ = aX and aY and aY:FindFirstChild("HumanoidRootPart") or nil
									local a0 = aX and aY and aY:FindFirstChild("Head") or nil
									local a1 = aX and aY and aY:FindFirstChildOfClass("Humanoid") or nil
									local a2 = aZ or a0 or (aX and aY and aY.PrimaryPart)
									if aX and aY and a2 then
										local a3 = aP and (a2.Position - aP.Position).Magnitude or 0
										if a3 <= aQ then
											local a4 = aF.Entries[aW]
											if not a4 then
												a4 = {}
												aF.Entries[aW] = a4
											end
											a4.char = aY
											a4.part = a2
											a4.head = a0 or a2
											a4.hum = a1
											a4.color = aU
											if aR then
												if not a4.hl or a4.hl.Parent ~= aY then
													if a4.hl then
														_pc(a4.hl.Destroy, a4.hl)
													end
													local hl = _iw("Highlight")
													hl.Name = "_ZeroPlrHL"
													hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
													hl.FillTransparency = 0.72
													hl.OutlineTransparency = 0
													hl.Adornee = aY
													hl.Parent = aY
													a4.hl = hl
												end
												a4.hl.FillColor = aU
												a4.hl.OutlineColor = aU
											elseif a4.hl then
												_pc(a4.hl.Destroy, a4.hl)
												a4.hl = nil
											end
											if aS then
												local a5 = a0 or a2
												if not a4.bb or a4.bb.Parent ~= a5 then
													if a4.bb then
														_pc(a4.bb.Destroy, a4.bb)
													end
													local bb = _iw("BillboardGui")
													bb.Name = "_ZeroPlrBB"
													bb.Size = _uo(220, 38)
													bb.StudsOffset = _vn(0, 2.8, 0)
													bb.AlwaysOnTop = _T
													bb.MaxDistance = 3500
													bb.Adornee = a5
													bb.Parent = a5
													local a6 = _iw("TextLabel")
													a6.Size = _us(1, 1)
													a6.BackgroundTransparency = 1
													a6.Font = Enum.Font.GothamBold
													a6.TextSize = 12
													a6.TextStrokeTransparency = 0.25
													a6.TextStrokeColor3 = _cn(0, 0, 0)
													a6.Parent = bb
													a4.bb = bb
													a4.lbl = a6
												end
												if a4.lbl then
													local a6 = aW.DisplayName ~= aW.Name
															and _sf("%s (@%s)", aW.DisplayName, aW.Name)
														or aW.Name
													local a7 = { a6 }
													if aT and a1 then
														_tin(a7, _sf("[%d/%d HP]", _mf(a1.Health), _mf(a1.MaxHealth)))
													end
													if aP then
														_tin(a7, _sf("[%dm]", _mf(a3)))
													end
													a4.lbl.TextColor3 = aU
													a4.lbl.Text = _tcc(a7, " ")
												end
											elseif a4.bb then
												_pc(a4.bb.Destroy, a4.bb)
												a4.bb = nil
												a4.lbl = nil
											end
										else
											aI(aW)
										end
									else
										aI(aW)
									end
								end
							end
							for aW in _pr(aF.Entries) do
								if not aV[aW] then
									aI(aW)
								end
							end
							aF.LastPlayerScan = os.clock()
						end
						local function aO()
							local aP = U.readFlag("PlayerESPEnabled", _F)
							local aQ = U.readFlag("PlayerESPBoxes", _T)
							local aR = U.readFlag("PlayerESPTracers", _F)
							local aS = (aP and (aQ or aR)) and U.resolveDrawing() or nil
							local aT = U.getCamera()
							if not aS or not aT then
								for _, aU in _pr(aF.Entries) do
									if aU.box then
										_pc(function()
											aU.box.Visible = _F
										end)
									end
									if aU.tracer then
										_pc(function()
											aU.tracer.Visible = _F
										end)
									end
								end
								return
							end
							local vp = aT.ViewportSize
							local aU = _v2(vp.X * 0.5, vp.Y)
							local aV = aM()
							for _, aW in _pr(aF.Entries) do
								local aX = aW.part
								if aX and aX.Parent then
									local aY = aX.Position
									local aZ, a0 = aT:WorldToViewportPoint(aY + _vn(0, 3.0, 0))
									local a1, a2 = aT:WorldToViewportPoint(aY - _vn(0, 3.2, 0))
									local a3, a4 = aT:WorldToViewportPoint(aY)
									if (a0 or a2 or a4) and a3.Z > 0 then
										local h = _mx(12, _ma(a1.Y - aZ.Y))
										local w = h * 0.58
										if aQ then
											if not aW.box then
												local a5, sq = _pc(aS.new, "Square")
												if a5 and sq then
													sq.Thickness = 1.5
													sq.Filled = _F
													sq.Transparency = 0.9
													aW.box = sq
												end
											end
											if aW.box then
												aW.box.Size = _v2(w, h)
												aW.box.Position = _v2(a3.X - w * 0.5, aZ.Y)
												aW.box.Color = aV
												aW.box.Visible = _T
											end
										elseif aW.box then
											aW.box.Visible = _F
										end
										if aR then
											if not aW.tracer then
												local a5, ln = _pc(aS.new, "Line")
												if a5 and ln then
													ln.Thickness = 1.4
													ln.Transparency = 0.85
													aW.tracer = ln
												end
											end
											if aW.tracer then
												aW.tracer.From = aU
												aW.tracer.To = _v2(a3.X, a1.Y)
												aW.tracer.Color = aV
												aW.tracer.Visible = _T
											end
										elseif aW.tracer then
											aW.tracer.Visible = _F
										end
									else
										if aW.box then
											aW.box.Visible = _F
										end
										if aW.tracer then
											aW.tracer.Visible = _F
										end
									end
								else
									if aW.box then
										aW.box.Visible = _F
									end
									if aW.tracer then
										aW.tracer.Visible = _F
									end
								end
							end
						end
						local function aP(aQ, aR)
							local lp = U.LocalPlayer
							local aS = U.Players
							local aT = nil
							local aU = nil
							if type(aR) == "table" and aR[aQ.Name] ~= nil then
								aT = _tn(aR[aQ.Name])
							end
							if not aT then
								local aV = aQ:GetAttribute("OwnerUserId") or aQ:GetAttribute("UserId")
								if _tn(aV) then
									aT = _tn(aV)
								end
							end
							local aV = aQ:GetAttribute("Owner")
							if type(aV) == "string" and aV ~= "" then
								aU = aV
							elseif type(aV) == "number" then
								aT = aT or aV
							end
							local aW = aQ:FindFirstChild("Owner")
							if aW and aW:IsA("ValueBase") and aW.Value ~= nil then
								if _tf(aW.Value) == "Instance" and aW.Value:IsA("Player") then
									aT = aW.Value.UserId
									aU = aW.Value.Name
								elseif type(aW.Value) == "string" and aW.Value ~= "" then
									aU = aW.Value
								elseif type(aW.Value) == "number" then
									aT = aW.Value
								end
							end
							if aT and aS then
								local p = aS:GetPlayerByUserId(aT)
								if p then
									aU = p.DisplayName ~= p.Name and _sf("%s (@%s)", p.DisplayName, p.Name) or p.Name
								end
							end
							local aX = _F
							if lp then
								if aT and aT == lp.UserId then
									aX = _T
								elseif aU and (aU == lp.Name or aU == lp.DisplayName) then
									aX = _T
								elseif aQ.Name == lp.Name or aQ.Name == U.resolveLocalSlot() then
									aX = _T
								end
							end
							return aU or (aT and ("User " .. _ts(aT))) or "Unclaimed", aX
						end
						local function aQ(aR)
							local aS = aR:GetAttribute("Locked")
								or aR:GetAttribute("Shield")
								or aR:GetAttribute("IsLocked")
							local aT = aR:GetAttribute("LockTime")
								or aR:GetAttribute("ShieldTime")
								or aR:GetAttribute("RemainingLock")
							if _tn(aT) and _tn(aT) > 0 then
								return _sf("Locked (%ds)", _mf(_tn(aT)))
							elseif aS == _T then
								return "Locked"
							end
							for _, aU in _ip(aR:GetDescendants()) do
								if aU:IsA("TextLabel") and aU.Visible then
									local aV = U.trim(aU.Text)
									local aW = aV:lower()
									if aW:find("lock", 1, _T) or aW:find("shield", 1, _T) or aW:find("open", 1, _T) then
										return aV
									end
								end
							end
							return nil
						end
						local function aR()
							if not U.readFlag("BaseESPEnabled", _F) then
								aL()
								return 0
							end
							local ws = U.Workspace
							local aS = ws and ws:FindFirstChild("Plots")
							if not aS then
								aL()
								return 0
							end
							local aT = U.getHomesteadOwnersBySlot()
							local aU = U.readFlag("BaseESPShowOwn", _F)
							local aV = U.readFlag("BaseESPShowEggCount", _T)
							local aW = U.readFlag("BaseESPShowTreadmill", _T)
							local aX = U.readFlag("BaseESPLockStatus", _T)
							local aY = U.readFlag("BaseESPColor", _cr(255, 195, 70))
							local aZ = U.readFlag("BaseESPOwnColor", _cr(95, 225, 130))
							if _tf(aY) ~= "Color3" then
								aY = _cr(255, 195, 70)
							end
							if _tf(aZ) ~= "Color3" then
								aZ = _cr(95, 225, 130)
							end
							local a0 = U.getRoot()
							local a1 = {}
							local a2 = 0
							for _, a3 in _ip(aS:GetChildren()) do
								local a4, a5 = aP(a3, aT)
								if not a5 or aU then
									local a6 = a3:FindFirstChild("CenterPoint")
										or a3:FindFirstChild("TreadmillBottom")
										or a3:FindFirstChildWhichIsA("BasePart", _T)
									if a6 and a6:IsA("BasePart") then
										a1[a3] = _T
										a2 += 1
										local a7 = a5 and aZ or aY
										local a8 = aF.BaseEntries[a3]
										if not a8 then
											a8 = {}
											aF.BaseEntries[a3] = a8
										end
										if not a8.hl or a8.hl.Parent ~= a3 then
											if a8.hl then
												_pc(a8.hl.Destroy, a8.hl)
											end
											local hl = _iw("Highlight")
											hl.Name = "_ZeroPlotHL"
											hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
											hl.FillTransparency = 0.85
											hl.OutlineTransparency = 0.1
											hl.Adornee = a3
											hl.Parent = a3
											a8.hl = hl
										end
										a8.hl.FillColor = a7
										a8.hl.OutlineColor = a7
										if not a8.bb or a8.bb.Parent ~= a6 then
											if a8.bb then
												_pc(a8.bb.Destroy, a8.bb)
											end
											local bb = _iw("BillboardGui")
											bb.Name = "_ZeroPlotBB"
											bb.Size = _uo(250, 44)
											bb.StudsOffset = _vn(0, 6, 0)
											bb.AlwaysOnTop = _T
											bb.MaxDistance = 4000
											bb.Adornee = a6
											bb.Parent = a6
											local a9 = _iw("TextLabel")
											a9.Size = _us(1, 1)
											a9.BackgroundTransparency = 1
											a9.Font = Enum.Font.GothamBold
											a9.TextSize = 13
											a9.TextStrokeTransparency = 0.2
											a9.TextStrokeColor3 = _cn(0, 0, 0)
											a9.Parent = bb
											a8.bb = bb
											a8.lbl = a9
										end
										local a9 = { _sf("[%s] %s", a3.Name, a4) }
										if aV then
											local a_ = 0
											for _, d in _ip(a3:GetDescendants()) do
												if
													(d:IsA("Model") or d:IsA("BasePart"))
													and (
														d:GetAttribute("Rarity") ~= nil
														or d.Name:lower():find("egg", 1, _T)
													)
												then
													a_ += 1
												end
											end
											if a_ > 0 then
												_tin(a9, _sf("Eggs:%d", a_))
											end
										end
										if aX then
											local a_ = aQ(a3)
											if a_ then
												_tin(a9, a_)
											end
										end
										if a0 then
											_tin(a9, _sf("[%dm]", _mf((a6.Position - a0.Position).Magnitude)))
										end
										if a8.lbl then
											a8.lbl.TextColor3 = a7
											a8.lbl.Text = _tcc(a9, " | ")
										end
										if aW then
											local tm = a3:FindFirstChild("TreadmillBottom")
												or a3:FindFirstChild("TreadmillUpgrade")
											if tm then
												if not a8.tmHl or a8.tmHl.Parent ~= tm then
													if a8.tmHl then
														_pc(a8.tmHl.Destroy, a8.tmHl)
													end
													local a_ = _iw("Highlight")
													a_.Name = "_ZeroTreadmillHL"
													a_.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
													a_.FillTransparency = 0.65
													a_.OutlineTransparency = 0
													a_.Adornee = tm
													a_.Parent = tm
													a8.tmHl = a_
												end
												a8.tmHl.FillColor = a7
												a8.tmHl.OutlineColor = a7
											end
										elseif a8.tmHl then
											_pc(a8.tmHl.Destroy, a8.tmHl)
											a8.tmHl = nil
										end
									end
								end
							end
							for a3 in _pr(aF.BaseEntries) do
								if not a1[a3] or _tf(a3) ~= "Instance" or not a3.Parent then
									aK(a3)
								end
							end
							aF.LastBaseScan = os.clock()
							if aF.BaseStatusLabel then
								aF.BaseStatusLabel:SetText(_sf("Base ESP: %d plot(s) tracked", a2))
							end
							return a2
						end
						if aG then
							aG:AddSectionLabel("Player ESP")
							U.addToggle(aG, "PlayerESPEnabled", {
								Text = "Enable Player ESP",
								Description = "Highlights other players with chams, boxes, tracers and health",
								Default = _F,
								Callback = function(aS)
									if aS then
										aN()
									else
										aJ()
									end
								end,
							})
							U.addToggle(aG, "PlayerESPChams", {
								Text = "Player Chams",
								Default = _T,
								Callback = function()
									aN()
								end,
							})
							U.addToggle(aG, "PlayerESPBoxes", {
								Text = "2D Boxes (Drawing)",
								Default = _T,
								Callback = function(aS)
									if aS and not U.resolveDrawing() then
										U.notify(
											"Player ESP",
											"Drawing API unavailable; using Chams + Names",
											"Info",
											3
										)
									end
								end,
							})
							U.addToggle(aG, "PlayerESPTracers", {
								Text = "2D Tracers (Drawing)",
								Default = _F,
								Callback = function(aS)
									if aS and not U.resolveDrawing() then
										U.notify("Player ESP", "Drawing API unavailable for tracers", "Warning", 3)
									end
								end,
							})
							U.addToggle(aG, "PlayerESPNames", {
								Text = "Name & Distance Tag",
								Default = _T,
								Callback = function()
									aN()
								end,
							})
							U.addToggle(aG, "PlayerESPShowHealth", {
								Text = "Show Player Health",
								Default = _T,
								Callback = function()
									aN()
								end,
							})
							U.addToggle(aG, "PlayerESPRainbow", {
								Text = "Rainbow Player ESP",
								Default = _F,
								Callback = function()
									aN()
								end,
							})
							U.addColorPicker(aG, "PlayerESPColor", {
								Text = "Player ESP Color",
								Default = _cr(90, 200, 255),
								Callback = function()
									aN()
								end,
							})
							U.addSlider(aG, "PlayerESPMaxDistance", {
								Text = "Max Player Distance",
								Default = 1500,
								Min = 100,
								Max = 3000,
								Decimals = 0,
								Suffix = " m",
								Callback = function()
									aN()
								end,
							})
							aG:AddSectionLabel("Base & Plot ESP")
							U.addToggle(aG, "BaseESPEnabled", {
								Text = "Enable Base / Plot ESP",
								Description = "Shows plot owners, lock status, egg counts and treadmills",
								Default = _F,
								Callback = function(aS)
									if aS then
										aR()
									else
										aL()
									end
								end,
							})
							U.addToggle(aG, "BaseESPShowOwn", {
								Text = "Include Own Base",
								Default = _F,
								Callback = function()
									aR()
								end,
							})
							U.addToggle(aG, "BaseESPShowEggCount", {
								Text = "Show Plot Egg Count",
								Default = _T,
								Callback = function()
									aR()
								end,
							})
							U.addToggle(aG, "BaseESPShowTreadmill", {
								Text = "Highlight Treadmill Part",
								Default = _T,
								Callback = function()
									aR()
								end,
							})
							U.addToggle(aG, "BaseESPLockStatus", {
								Text = "Show Base Lock / Shield",
								Default = _T,
								Callback = function()
									aR()
								end,
							})
							U.addColorPicker(aG, "BaseESPColor", {
								Text = "Other Base Color",
								Default = _cr(255, 195, 70),
								Callback = function()
									aR()
								end,
							})
							U.addColorPicker(aG, "BaseESPOwnColor", {
								Text = "Own Base Color",
								Default = _cr(95, 225, 130),
								Callback = function()
									aR()
								end,
							})
							aG:AddButton({
								Text = "Teleport to My Base",
								Description = "Teleports back to your plot center point",
								Callback = function()
									local aS = U.getRoot()
									if not aS then
										U.notify("Base", "No HumanoidRootPart found", "Error", 2)
										return
									end
									local aT = U.getPlotReturnPosition()
									aS.CFrame = _cf(aT + _vn(0, 4, 0))
									U.notify("Base", "Returned to your base", "Success", 2)
								end,
							})
							aF.BaseStatusLabel = aG:AddLabel("Base ESP: 0 plots tracked")
						end
						if U.Players then
							U.trackConn(U.Players.PlayerRemoving:Connect(function(aS)
								aI(aS)
							end))
							U.trackConn(U.Players.PlayerAdded:Connect(function(aS)
								U.trackConn(aS.CharacterAdded:Connect(function()
									_tkw(0.25)
									if U.readFlag("PlayerESPEnabled", _F) then
										aN()
									end
								end))
							end))
						end
						_tin(S.StepHooks, {
							name = "Visuals_PlayerBaseESP_Step",
							fn = function()
								local aS = os.clock()
								if U.readFlag("PlayerESPEnabled", _F) and (aS - aF.LastPlayerScan) >= 0.4 then
									aN()
								elseif not U.readFlag("PlayerESPEnabled", _F) and next(aF.Entries) ~= nil then
									aJ()
								end
								if U.readFlag("BaseESPEnabled", _F) and (aS - aF.LastBaseScan) >= 2.0 then
									aR()
								elseif not U.readFlag("BaseESPEnabled", _F) and next(aF.BaseEntries) ~= nil then
									aL()
								end
							end,
						})
						_tin(S.RenderHooks, { name = "Visuals_PlayerESP_Render", fn = aO })
						U.onCleanup(function()
							aJ()
							aL()
						end)
						aA.RefreshPlayerESP = aN
						aA.ClearPlayerESP = aJ
						aA.RefreshBaseESP = aR
						aA.ClearBaseESP = aL
					end
					local aG = {
						OriginalFOV = nil,
						OriginalMaxZoom = nil,
						NoclipParts = {},
						VisualPetModel = nil,
						VisualPetHighlight = nil,
						VisualPetBillboard = nil,
						HideScreenGui = nil,
						HideScreenStatsLabel = nil,
						LastStatsTick = 0,
						LegalSpeedLabel = nil,
					}
					do
						local aH = ap and ap:AddGroupbox("Player, Camera & Visual Pet", "sliders") or nil
						local function aI()
							for aJ, aK in _pr(aG.NoclipParts) do
								if _tf(aJ) == "Instance" and aJ.Parent and aJ:IsA("BasePart") then
									_pc(function()
										aJ.CanCollide = aK
									end)
								end
								aG.NoclipParts[aJ] = nil
							end
						end
						local function aJ()
							if not U.readFlag("NoclipToggle", _F) then
								if next(aG.NoclipParts) ~= nil then
									aI()
								end
								return
							end
							local aK = U.getCharacter()
							if not aK then
								return
							end
							for _, aL in _ip(aK:GetDescendants()) do
								if aL:IsA("BasePart") then
									if aG.NoclipParts[aL] == nil then
										aG.NoclipParts[aL] = aL.CanCollide
									end
									if aL.CanCollide then
										aL.CanCollide = _F
									end
								end
							end
						end
						local function aK()
							local aL = U.getHumanoid()
							if not aL then
								return
							end
							if U.readFlag("JumpPowerToggle", _F) then
								local aM = _tn(U.readFlag("JumpPowerValue", 65)) or 65
								if aL.UseJumpPower then
									aL.JumpPower = aM
								else
									aL.JumpHeight = _mx(7.2, aM * 0.18)
								end
							else
								if aL.UseJumpPower then
									aL.JumpPower = 50
								else
									aL.JumpHeight = 7.2
								end
							end
						end
						local function aL()
							local aM = U.getCamera()
							if not aM then
								return
							end
							if U.readFlag("CameraFOVToggle", _F) then
								if aG.OriginalFOV == nil then
									aG.OriginalFOV = aM.FieldOfView
								end
								local aN = _tn(U.readFlag("CameraFOVValue", 85)) or 85
								if _ma(aM.FieldOfView - aN) > 0.05 then
									aM.FieldOfView = aN
								end
							elseif aG.OriginalFOV ~= nil then
								aM.FieldOfView = aG.OriginalFOV
								aG.OriginalFOV = nil
							end
						end
						local function aM(aN)
							local lp = U.LocalPlayer
							if not lp then
								return
							end
							if aN then
								if aG.OriginalMaxZoom == nil then
									aG.OriginalMaxZoom = lp.CameraMaxZoomDistance
								end
								lp.CameraMaxZoomDistance = 1500
							elseif aG.OriginalMaxZoom ~= nil then
								lp.CameraMaxZoomDistance = aG.OriginalMaxZoom
								aG.OriginalMaxZoom = nil
							end
						end
						local function aN()
							if aG.VisualPetModel and _tf(aG.VisualPetModel) == "Instance" then
								_pc(aG.VisualPetModel.Destroy, aG.VisualPetModel)
							end
							aG.VisualPetModel = nil
							aG.VisualPetHighlight = nil
							aG.VisualPetBillboard = nil
						end
						local function aO(aP, aQ, aR)
							aN()
							local _, aS = U.loadAssetCatalog()
							local aT = aS[aP] or aP
							if not aT or aT == "" then
								return _F, "No pet selected"
							end
							local aU = U.getRoot()
							if not aU then
								return _F, "Character not loaded"
							end
							local aV = U.getAssetDirectory()
							local aW = aV and aV[aT] or nil
							local aX = (type(aW) == "table" and aW.DisplayName) and _ts(aW.DisplayName) or _ts(aT)
							local aY = (type(aW) == "table" and type(aW.Rarity) == "table" and aW.Rarity._id)
									and _ts(aW.Rarity._id)
								or "Mythic"
							local aZ = _mc((_tn(aR) or 100) / 100, 0.25, 5.0)
							local a0 = U.resolveRarityColor(aY)
							local a1 = _iw("Model")
							a1.Name = "_ZeroVisualPet_" .. aX
							local a2 = _iw("Part")
							a2.Name = "Body"
							a2.Shape = Enum.PartType.Ball
							a2.Material = Enum.Material.SmoothPlastic
							a2.Anchored = _T
							a2.CanCollide = _F
							a2.CastShadow = _F
							a2.Color = a0
							a2.Size = _vn(2.2, 2.4, 2.2) * aZ
							a2.CFrame = aU.CFrame * _cf(3.2, 1.8, 2.2)
							a2.Parent = a1
							a1.PrimaryPart = a2
							local hl = _iw("Highlight")
							hl.Name = "_ZeroVisualPetHL"
							hl.FillColor = a0
							hl.OutlineColor = _cn(1, 1, 1)
							hl.FillTransparency = 0.55
							hl.OutlineTransparency = 0.1
							hl.Adornee = a1
							hl.Parent = a1
							local bb = _iw("BillboardGui")
							bb.Name = "_ZeroVisualPetBB"
							bb.Size = _uo(200, 32)
							bb.StudsOffset = _vn(0, 2.2 * aZ, 0)
							bb.AlwaysOnTop = _T
							bb.Adornee = a2
							bb.Parent = a2
							local a3 = _iw("TextLabel")
							a3.Size = _us(1, 1)
							a3.BackgroundTransparency = 1
							a3.Font = Enum.Font.GothamBold
							a3.TextSize = 13
							a3.TextColor3 = a0
							a3.TextStrokeTransparency = 0.25
							local a4 = (aQ and aQ ~= "None") and ("[" .. _ts(aQ) .. "] ") or ""
							a3.Text = _sf("%s%s [%s] (%d%%)", a4, aX, aY, _mf(aZ * 100))
							a3.Parent = bb
							local ws = U.Workspace
							a1.Parent = ws
							aG.VisualPetModel = a1
							aG.VisualPetHighlight = hl
							aG.VisualPetBillboard = bb
							return _T, aX
						end
						local function aP()
							local aQ = aG.VisualPetModel
							if not aQ or not aQ.Parent then
								return
							end
							local aR = U.getRoot()
							if not aR or not aQ.PrimaryPart then
								return
							end
							local aS = math.sin(os.clock() * 3.2) * 0.45
							local aT = aR.CFrame * _cf(3.4, 2.0 + aS, 2.4)
							aQ.PrimaryPart.CFrame = aQ.PrimaryPart.CFrame:Lerp(aT, 0.2)
						end
						local function aQ()
							if aG.HideScreenGui and _tf(aG.HideScreenGui) == "Instance" then
								_pc(aG.HideScreenGui.Destroy, aG.HideScreenGui)
							end
							aG.HideScreenGui = nil
							aG.HideScreenStatsLabel = nil
						end
						local function aR(aS)
							if not aS then
								aQ()
								return
							end
							if aG.HideScreenGui and aG.HideScreenGui.Parent then
								aG.HideScreenGui.Enabled = _T
								return
							end
							local aT = U.getGuiParent()
							if not aT then
								return
							end
							local aU = _iw("ScreenGui")
							aU.Name = "_ZeroHideScreen"
							aU.IgnoreGuiInset = _T
							aU.DisplayOrder = 100000
							aU.ResetOnSpawn = _F
							aU.Parent = aT
							local bg = _iw("Frame")
							bg.Size = _us(1, 1)
							bg.BackgroundColor3 = _cr(10, 12, 16)
							bg.BorderSizePixel = 0
							bg.Parent = aU
							local aV = _iw("Frame")
							aV.AnchorPoint = _v2(0.5, 0.5)
							aV.Position = _us(0.5, 0.5)
							aV.Size = _uo(380, 165)
							aV.BackgroundColor3 = _cr(20, 23, 30)
							aV.BorderSizePixel = 0
							aV.Parent = bg
							local aW = _iw("UICorner")
							aW.CornerRadius = UDim.new(0, 12)
							aW.Parent = aV
							local aX = _iw("UIStroke")
							aX.Color = _cr(70, 145, 255)
							aX.Thickness = 1.2
							aX.Transparency = 0.35
							aX.Parent = aV
							local aY = _iw("TextLabel")
							aY.Position = _uo(0, 18)
							aY.Size = _un(1, 0, 0, 28)
							aY.BackgroundTransparency = 1
							aY.Font = Enum.Font.GothamBold
							aY.TextSize = 20
							aY.TextColor3 = _cr(240, 244, 255)
							aY.Text = "KATALYST — STEAL AN EGG"
							aY.Parent = aV
							local aZ = _iw("TextLabel")
							aZ.Position = _uo(0, 50)
							aZ.Size = _un(1, 0, 0, 20)
							aZ.BackgroundTransparency = 1
							aZ.Font = Enum.Font.Gotham
							aZ.TextSize = 13
							aZ.TextColor3 = _cr(160, 172, 195)
							aZ.Text = "AFK Privacy Screen Active (PlaceId: " .. _ts(game.PlaceId) .. ")"
							aZ.Parent = aV
							local a0 = _iw("TextLabel")
							a0.Position = _uo(0, 78)
							a0.Size = _un(1, 0, 0, 22)
							a0.BackgroundTransparency = 1
							a0.Font = Enum.Font.GothamMedium
							a0.TextSize = 13
							a0.TextColor3 = _cr(115, 210, 255)
							a0.Text = "Ping: -- ms | Memory: -- MB"
							a0.Parent = aV
							local a1 = _iw("TextButton")
							a1.AnchorPoint = _v2(0.5, 0)
							a1.Position = _un(0.5, 0, 0, 114)
							a1.Size = _uo(150, 32)
							a1.BackgroundColor3 = _cr(58, 125, 240)
							a1.Font = Enum.Font.GothamBold
							a1.TextSize = 13
							a1.TextColor3 = _cn(1, 1, 1)
							a1.Text = "Unhide Screen"
							a1.Parent = aV
							local a2 = _iw("UICorner")
							a2.CornerRadius = UDim.new(0, 8)
							a2.Parent = a1
							U.trackConn(a1.MouseButton1Click:Connect(function()
								local a3 = an and an.Options and an.Options.HideScreenToggle
								if a3 and type(a3.SetValue) == "function" then
									a3:SetValue(_F)
								else
									aQ()
								end
							end))
							aG.HideScreenGui = aU
							aG.HideScreenStatsLabel = a0
						end
						if aH then
							aH:AddSectionLabel("Movement & Camera")
							local aS = U.getLegalWalkSpeed()
							aG.LegalSpeedLabel = aH:AddLabel("Legal WalkSpeed: " .. _ts(_mf(aS)) .. " studs/s")
							aH:AddButton({
								Text = "Sync Legal WalkSpeed",
								Description = "Sets WalkSpeed slider to your current SpeedPower walk speed",
								Callback = function()
									local ws, sp = U.getLegalWalkSpeed()
									if aG.LegalSpeedLabel then
										aG.LegalSpeedLabel:SetText(
											_sf("Legal WalkSpeed: %d (Power: %s)", _mf(ws), _ts(sp or "N/A"))
										)
									end
									ar.WalkSpeed = ws
									local aT = an and an.Options and an.Options.WalkSpeedValue
									if aT and type(aT.SetValue) == "function" then
										aT:SetValue(_mc(_mf(ws), 16, 120))
									end
									U.notify(
										"Speed Boost",
										"Legal speed now " .. _ts(_mf(ws)) .. " studs/s",
										"Success",
										2
									)
								end,
							})
							U.addToggle(aH, "JumpPowerToggle", {
								Text = "Jump Boost",
								Default = _F,
								Callback = function()
									aK()
								end,
							})
							U.addSlider(aH, "JumpPowerValue", {
								Text = "JumpPower",
								Default = 65,
								Min = 20,
								Max = 200,
								Decimals = 0,
								Callback = function()
									if U.readFlag("JumpPowerToggle", _F) then
										aK()
									end
								end,
							})
							U.addToggle(aH, "NoclipToggle", {
								Text = "Noclip",
								Description = "Disables character collision while moving",
								Default = _F,
								Callback = function(aT)
									if not aT then
										aI()
									end
								end,
							})
							U.addToggle(aH, "InfiniteJumpToggle", {
								Text = "Infinite Jump",
								Default = _F,
								Callback = function(aT)
									U.notify("Movement", "Infinite Jump " .. (aT and "ON" or "OFF"), "Info", 2)
								end,
							})
							U.addToggle(aH, "CameraFOVToggle", {
								Text = "Custom Camera FOV",
								Default = _F,
								Callback = function(aT)
									if not aT then
										aL()
									end
								end,
							})
							U.addSlider(aH, "CameraFOVValue", {
								Text = "Field of View",
								Default = 85,
								Min = 40,
								Max = 120,
								Decimals = 0,
								Callback = function()
									aL()
								end,
							})
							U.addToggle(aH, "CameraZoomUnlock", {
								Text = "Unlock Max Camera Zoom",
								Default = _F,
								Callback = function(aT)
									aM(aT)
								end,
							})
							aH:AddSectionLabel("Visual Pet Preview")
							local aT, aU, aV = U.loadAssetCatalog()
							local aW = (#aT > 0) and aT or { "Basic Egg" }
							U.addDropdown(aH, "visual_pet", {
								Text = "Visual Pet",
								Description = "Which pet to spawn visually beside you (client-only)",
								Values = aW,
								Default = aW[1],
								Multi = _F,
								Callback = function(aX)
									local aY = aU[aX] or aX
									local w = U.resolveAssetModelWeight(aY, 100)
									local aZ = an and an.Options and an.Options.visual_size
									if aZ and type(aZ.SetValue) == "function" then
										aZ:SetValue(_mc(_mf(w), 25, 500))
									end
								end,
							})
							U.addDropdown(aH, "visual_mutation", {
								Text = "Visual Mutation",
								Description = "Apply a visual mutation tag to the spawned pet",
								Values = aV,
								Default = "None",
								Multi = _F,
								Callback = function(aX)
									if aG.VisualPetModel then
										local aY = U.readFlag("visual_pet", aW[1])
										local aZ = U.readFlag("visual_size", 100)
										aO(aY, aX, aZ)
									end
								end,
							})
							U.addSlider(aH, "visual_size", {
								Text = "Visual Pet Scale (%)",
								Default = 100,
								Min = 25,
								Max = 500,
								Decimals = 0,
								Suffix = "%",
								Callback = function(aX)
									if aG.VisualPetModel then
										local aY = U.readFlag("visual_pet", aW[1])
										local aZ = U.readFlag("visual_mutation", "None")
										aO(aY, aZ, aX)
									end
								end,
							})
							aH:AddButtonRow({
								Text = "Spawn Visual Pet",
								Callback = function()
									local aX = U.readFlag("visual_pet", aW[1])
									local aY = U.readFlag("visual_mutation", "None")
									local aZ = U.readFlag("visual_size", 100)
									local ok, a0 = aO(aX, aY, aZ)
									if ok then
										U.notify("Visual", "Added " .. _ts(a0) .. " (client visual)", "Success", 3)
									else
										U.notify("Visual", _ts(a0), "Error", 3)
									end
								end,
							}, {
								Text = "Unequip Visual Pet",
								Callback = function()
									aN()
									U.notify("Visual", "Pet unequipped (still in inventory)", "Info", 2)
								end,
							})
							aH:AddSectionLabel("Screen Cover")
							U.addToggle(aH, "HideScreenToggle", {
								Text = "Hide Screen (AFK Cover)",
								Description = "Covers your screen with the Katalyst banner while away",
								Default = _F,
								Callback = function(aX)
									aR(aX)
								end,
							})
						end
						if U.UserInputService then
							U.trackConn(U.UserInputService.JumpRequest:Connect(function()
								if U.readFlag("InfiniteJumpToggle", _F) then
									local aS = U.getHumanoid()
									if aS then
										aS:ChangeState(Enum.HumanoidStateType.Jumping)
									end
								end
							end))
						end
						if U.LocalPlayer then
							U.trackConn(U.LocalPlayer.CharacterAdded:Connect(function()
								_tkw(0.25)
								if U.readFlag("JumpPowerToggle", _F) then
									aK()
								end
							end))
						end
						_tin(S.StepHooks, {
							name = "Visuals_PlayerCam_Step",
							fn = function()
								aJ()
								if U.readFlag("JumpPowerToggle", _F) then
									aK()
								end
								if aG.HideScreenStatsLabel and aG.HideScreenGui and aG.HideScreenGui.Parent then
									local aS = os.clock()
									if (aS - aG.LastStatsTick) >= 1.0 then
										aG.LastStatsTick = aS
										aG.HideScreenStatsLabel.Text =
											_sf("Ping: %d ms | Memory: %d MB", U.getPingMs(), U.getMemoryMb())
									end
								end
							end,
						})
						_tin(S.RenderHooks, {
							name = "Visuals_CamPet_Render",
							fn = function()
								aL()
								aP()
							end,
						})
						U.onCleanup(function()
							aI()
							aN()
							aQ()
							aM(_F)
							local aS = U.getCamera()
							if aS and aG.OriginalFOV ~= nil then
								aS.FieldOfView = aG.OriginalFOV
								aG.OriginalFOV = nil
							end
							local aT = U.getHumanoid()
							if aT then
								if aT.UseJumpPower then
									aT.JumpPower = 50
								else
									aT.JumpHeight = 7.2
								end
							end
						end)
						aA.SpawnVisualPet = aO
						aA.ClearVisualPet = aN
						aA.SetHideScreen = aR
					end
					local aH = {
						SavedLighting = nil,
						SavedAtmospheres = {},
						SavedEffects = {},
						SavedShadows = {},
						SavedWater = nil,
						PerfTable = nil,
						FrameCounter = 0,
						CurrentFPS = 60,
						LastFpsSample = os.clock(),
						LastPerfTableUpdate = 0,
					}
					do
						local aI = ap and ap:AddGroupbox("Lighting & Performance", "sun") or nil
						local function aJ()
							local aK = U.Lighting
							if not aK or aH.SavedLighting then
								return
							end
							aH.SavedLighting = {
								Brightness = aK.Brightness,
								ClockTime = aK.ClockTime,
								FogEnd = aK.FogEnd,
								FogStart = aK.FogStart,
								GlobalShadows = aK.GlobalShadows,
								Ambient = aK.Ambient,
								OutdoorAmbient = aK.OutdoorAmbient,
								ExposureCompensation = aK.ExposureCompensation,
							}
						end
						local function aK()
							local aL = U.Lighting
							local aM = aH.SavedLighting
							if aL and aM then
								_pc(function()
									aL.Brightness = aM.Brightness
									aL.ClockTime = aM.ClockTime
									aL.FogEnd = aM.FogEnd
									aL.FogStart = aM.FogStart
									aL.GlobalShadows = aM.GlobalShadows
									aL.Ambient = aM.Ambient
									aL.OutdoorAmbient = aM.OutdoorAmbient
									aL.ExposureCompensation = aM.ExposureCompensation
								end)
							end
							for aN, aO in _pr(aH.SavedAtmospheres) do
								if _tf(aN) == "Instance" and aN.Parent and aN:IsA("Atmosphere") then
									_pc(function()
										aN.Density = aO
									end)
								end
								aH.SavedAtmospheres[aN] = nil
							end
						end
						local function aL()
							local aM = U.Lighting
							if not aM then
								return
							end
							local aN = U.readFlag("FullbrightToggle", _F)
							local aO = U.readFlag("NoFogToggle", _F)
							local aP = U.readFlag("CustomTimeToggle", _F)
							local aQ = U.readFlag("CustomAmbientToggle", _F)
							local aR = U.readFlag("DisableShadowsToggle", _F)
							if not (aN or aO or aP or aQ or aR) then
								aK()
								return
							end
							aJ()
							local aS = aH.SavedLighting
							if not aS then
								return
							end
							if aN then
								aM.Brightness = 2.2
								aM.GlobalShadows = _F
								aM.ExposureCompensation = 0.25
								if not aQ then
									aM.Ambient = _cr(190, 190, 190)
									aM.OutdoorAmbient = _cr(190, 190, 190)
								end
							else
								aM.Brightness = aS.Brightness
								aM.ExposureCompensation = aS.ExposureCompensation
								aM.GlobalShadows = aR and _F or aS.GlobalShadows
								if not aQ then
									aM.Ambient = aS.Ambient
									aM.OutdoorAmbient = aS.OutdoorAmbient
								end
							end
							if aQ then
								local aT = U.readFlag("AmbientColor", _cr(170, 185, 220))
								if _tf(aT) == "Color3" then
									aM.Ambient = aT
									aM.OutdoorAmbient = aT
								end
							end
							if aP then
								local ct = _tn(U.readFlag("ClockTimeValue", 14)) or 14
								aM.ClockTime = _mc(ct, 0, 24)
							else
								aM.ClockTime = aS.ClockTime
							end
							if aO then
								aM.FogStart = 0
								aM.FogEnd = 1e6
								for _, aT in _ip(aM:GetChildren()) do
									if aT:IsA("Atmosphere") then
										if aH.SavedAtmospheres[aT] == nil then
											aH.SavedAtmospheres[aT] = aT.Density
										end
										aT.Density = 0
									end
								end
							else
								aM.FogStart = aS.FogStart
								aM.FogEnd = aS.FogEnd
								for aT, aU in _pr(aH.SavedAtmospheres) do
									if _tf(aT) == "Instance" and aT.Parent and aT:IsA("Atmosphere") then
										aT.Density = aU
									end
									aH.SavedAtmospheres[aT] = nil
								end
							end
						end
						local function aM()
							for aN, aO in _pr(aH.SavedEffects) do
								if _tf(aN) == "Instance" and aN.Parent then
									_pc(function()
										aN.Enabled = aO
									end)
								end
								aH.SavedEffects[aN] = nil
							end
							for aN, aO in _pr(aH.SavedShadows) do
								if _tf(aN) == "Instance" and aN.Parent and aN:IsA("BasePart") then
									_pc(function()
										aN.CastShadow = aO
									end)
								end
								aH.SavedShadows[aN] = nil
							end
							local ws = U.Workspace
							local aN = ws and ws:FindFirstChildOfClass("Terrain")
							if aN and aH.SavedWater then
								local w = aH.SavedWater
								_pc(function()
									aN.WaterWaveSize = w.WaterWaveSize
									aN.WaterWaveSpeed = w.WaterWaveSpeed
									aN.WaterReflectance = w.WaterReflectance
									aN.WaterTransparency = w.WaterTransparency
								end)
								aH.SavedWater = nil
							end
						end
						local function aN(aO)
							if not aO then
								aM()
								return
							end
							local aP = U.Lighting
							local ws = U.Workspace
							if aP then
								for _, aQ in _ip(aP:GetChildren()) do
									if aQ:IsA("PostEffect") then
										if aH.SavedEffects[aQ] == nil then
											aH.SavedEffects[aQ] = aQ.Enabled
										end
										aQ.Enabled = _F
									end
								end
							end
							if ws then
								local aQ = ws:FindFirstChildOfClass("Terrain")
								if aQ and not aH.SavedWater then
									aH.SavedWater = {
										WaterWaveSize = aQ.WaterWaveSize,
										WaterWaveSpeed = aQ.WaterWaveSpeed,
										WaterReflectance = aQ.WaterReflectance,
										WaterTransparency = aQ.WaterTransparency,
									}
									_pc(function()
										aQ.WaterWaveSize = 0
										aQ.WaterWaveSpeed = 0
										aQ.WaterReflectance = 0
										aQ.WaterTransparency = 0
									end)
								end
								for _, aR in _ip(ws:GetDescendants()) do
									if
										aR:IsA("ParticleEmitter")
										or aR:IsA("Trail")
										or aR:IsA("Beam")
										or aR:IsA("Smoke")
										or aR:IsA("Fire")
										or aR:IsA("Sparkles")
									then
										if aH.SavedEffects[aR] == nil then
											aH.SavedEffects[aR] = aR.Enabled
										end
										aR.Enabled = _F
									elseif aR:IsA("BasePart") and aR.CastShadow then
										if aH.SavedShadows[aR] == nil then
											aH.SavedShadows[aR] = aR.CastShadow
										end
										aR.CastShadow = _F
									end
								end
							end
						end
						local function aO()
							local aP = U.resolveExec("setfpscap")
							if type(aP) ~= "function" then
								return _F
							end
							if U.readFlag("FPSCapToggle", _F) then
								local aQ = _tn(U.readFlag("FPSCapValue", 60)) or 60
								return _pc(aP, _mc(_mf(aQ), 15, 240))
							else
								return _pc(aP, 0)
							end
						end
						if aI then
							aI:AddSectionLabel("Environment & Lighting")
							U.addToggle(aI, "FullbrightToggle", {
								Text = "Fullbright",
								Description = "Brightens dark areas and removes shadow contrast",
								Default = _F,
								Callback = function()
									aL()
								end,
							})
							U.addToggle(aI, "NoFogToggle", {
								Text = "Remove Fog & Haze",
								Default = _F,
								Callback = function()
									aL()
								end,
							})
							U.addToggle(aI, "DisableShadowsToggle", {
								Text = "Disable Global Shadows",
								Default = _F,
								Callback = function()
									aL()
								end,
							})
							U.addToggle(aI, "CustomTimeToggle", {
								Text = "Override Time of Day",
								Default = _F,
								Callback = function()
									aL()
								end,
							})
							U.addSlider(aI, "ClockTimeValue", {
								Text = "Clock Time",
								Default = 14,
								Min = 0,
								Max = 24,
								Decimals = 1,
								Suffix = " h",
								Callback = function()
									if U.readFlag("CustomTimeToggle", _F) then
										aL()
									end
								end,
							})
							U.addToggle(aI, "CustomAmbientToggle", {
								Text = "Custom Ambient Color",
								Default = _F,
								Callback = function()
									aL()
								end,
							})
							U.addColorPicker(aI, "AmbientColor", {
								Text = "Ambient Color",
								Default = _cr(170, 185, 220),
								Callback = function()
									if U.readFlag("CustomAmbientToggle", _F) then
										aL()
									end
								end,
							})
							aI:AddSectionLabel("Performance")
							U.addToggle(aI, "LowGraphicsToggle", {
								Text = "Low Graphics / Boost FPS",
								Description = "Disables particles, trails, post-effects, terrain waves and part shadows",
								Default = _F,
								Callback = function(aP)
									aN(aP)
									U.notify(
										"Performance",
										aP and "Low graphics mode enabled" or "Restored original graphics",
										"Info",
										2
									)
								end,
							})
							U.addToggle(aI, "FPSCapToggle", {
								Text = "Custom FPS Cap",
								Default = _F,
								Callback = function(aP)
									if not U.resolveExec("setfpscap") then
										if aP then
											U.notify(
												"Performance",
												"setfpscap not supported by this executor",
												"Warning",
												3
											)
										end
										return
									end
									aO()
								end,
							})
							U.addSlider(aI, "FPSCapValue", {
								Text = "FPS Limit",
								Default = 60,
								Min = 15,
								Max = 240,
								Decimals = 0,
								Suffix = " fps",
								Callback = function()
									if U.readFlag("FPSCapToggle", _F) then
										aO()
									end
								end,
							})
							aH.PerfTable = aI:AddTable(
								"Performance",
								{ Columns = 2, Rows = { { "--", "FPS" }, { "--", "Ping" }, { "--", "Memory" } } }
							)
						end
						_tin(S.RenderHooks, {
							name = "Visuals_FPSSampler_Render",
							fn = function()
								aH.FrameCounter += 1
								local aP = os.clock()
								local aQ = aP - aH.LastFpsSample
								if aQ >= 0.5 then
									aH.CurrentFPS = _mx(1, _mf(aH.FrameCounter / aQ + 0.5))
									aH.FrameCounter = 0
									aH.LastFpsSample = aP
								end
							end,
						})
						_tin(S.StepHooks, {
							name = "Visuals_LightingPerf_Step",
							fn = function()
								local aP = os.clock()
								if
									U.readFlag("CustomTimeToggle", _F)
									or U.readFlag("FullbrightToggle", _F)
									or U.readFlag("NoFogToggle", _F)
								then
									aL()
								end
								if aH.PerfTable and (aP - aH.LastPerfTableUpdate) >= 1.0 then
									aH.LastPerfTableUpdate = aP
									_pc(function()
										aH.PerfTable:Set("FPS", _ts(aH.CurrentFPS) .. " fps")
										aH.PerfTable:Set("Ping", _ts(U.getPingMs()) .. " ms")
										aH.PerfTable:Set("Memory", _ts(U.getMemoryMb()) .. " MB")
									end)
								end
							end,
						})
						U.onCleanup(function()
							aK()
							aM()
							local aP = U.resolveExec("setfpscap")
							if type(aP) == "function" then
								_pc(aP, 0)
							end
						end)
						aA.ApplyLighting = aL
						aA.ApplyLowGraphics = aN
						aA.GetFPS = function()
							return aH.CurrentFPS
						end
					end
					local aI = {
						LastAntiAfkNudge = 0,
						AntiKickHooked = _F,
						OldNamecall = nil,
						KicksBlocked = 0,
						RejoinPending = _F,
						RejoinSpotFile = "KatalystHub/rejoin_spot.json",
						QueueArmed = _F,
						StatusLabel = nil,
					}
					do
						local aJ = aq and aq:AddGroupbox("Protection & Auto-Rejoin", "shield-check") or nil
						local function aK()
							local aL = _ts(U.readFlag("AntiAfkMethod", "VirtualUser"))
							if aL == "VirtualUser" or aL == "Both" then
								if U.VirtualUser then
									_pc(function()
										U.VirtualUser:CaptureController()
										U.VirtualUser:ClickButton2(_v2(0, 0))
									end)
								end
							end
							if aL == "Jump Nudge" or aL == "Both" then
								local aM = U.getHumanoid()
								if aM then
									_pc(function()
										aM.Jump = _T
									end)
								end
							end
							aI.LastAntiAfkNudge = os.clock()
						end
						local function aL()
							if aI.AntiKickHooked then
								return _T
							end
							local lp = U.LocalPlayer
							local aM = U.resolveExec("getconnections")
							if type(aM) == "function" and lp and lp.Idled then
								_pc(function()
									for _, aN in _ip(aM(lp.Idled)) do
										if aN and type(aN.Disable) == "function" then
											aN:Disable()
										end
									end
								end)
							end
							local aN = U.resolveExec("hookmetamethod")
							local aO = U.resolveExec("getnamecallmethod")
							local aP = U.resolveExec("newcclosure")
							local aQ = U.resolveExec("checkcaller")
							if type(aN) ~= "function" or type(aO) ~= "function" then
								return _F
							end
							local aR = type(aP) == "function" and aP or function(fn)
								return fn
							end
							local aS, aT = _pc(function()
								local aU
								aU = aN(
									game,
									"__namecall",
									aR(function(self, ...)
										if U.readFlag("AntiKickToggle", _F) and self == U.LocalPlayer then
											local aV = type(aQ) == "function" and aQ() or _F
											if not aV then
												local aW = _ts(aO()):lower()
												if aW == "kick" then
													aI.KicksBlocked += 1
													task.defer(function()
														U.notify(
															"Anti Kick",
															"Blocked a kick (#" .. _ts(aI.KicksBlocked) .. ")",
															"Warning",
															3
														)
														if type(aA.SendWebhook) == "function" then
															aA.SendWebhook(
																"Anti-Kick",
																"Client Kick Blocked",
																"Blocked a client-side Kick() call on "
																	.. _ts(
																		U.LocalPlayer and U.LocalPlayer.Name
																			or "LocalPlayer"
																	),
																16753920
															)
														end
													end)
													return nil
												end
											end
										end
										return aU(self, ...)
									end)
								)
								return aU
							end)
							if aS then
								aI.OldNamecall = aT
								aI.AntiKickHooked = _T
								return _T
							end
							return _F
						end
						local function aM()
							local aN = U.getRoot()
							if not aN then
								return _F, "No HumanoidRootPart found"
							end
							local cf = aN.CFrame
							local aO = {
								placeId = game.PlaceId,
								jobId = game.JobId,
								x = cf.Position.X,
								y = cf.Position.Y,
								z = cf.Position.Z,
								savedAt = os.time(),
							}
							local ok = U.safeWriteJson(aI.RejoinSpotFile, aO)
							if ok then
								return _T, _sf("%.1f, %.1f, %.1f", cf.Position.X, cf.Position.Y, cf.Position.Z)
							end
							return _F, "Executor file API unavailable"
						end
						local function aN()
							local aO = U.safeReadJson(aI.RejoinSpotFile)
							if type(aO) ~= "table" then
								return _F, "No saved spot found"
							end
							if aO.placeId and _tn(aO.placeId) ~= game.PlaceId then
								return _F, "Saved spot is for another place"
							end
							local aP = os.time() - (_tn(aO.savedAt) or 0)
							if aP > 1800 then
								U.safeDeleteFile(aI.RejoinSpotFile)
								return _F, "Saved spot expired"
							end
							local aQ = U.getRoot()
							if not aQ then
								return _F, "Character not loaded"
							end
							if _tn(aO.x) and _tn(aO.y) and _tn(aO.z) then
								aQ.CFrame = _cf(_tn(aO.x), _tn(aO.y) + 2, _tn(aO.z))
								U.safeDeleteFile(aI.RejoinSpotFile)
								return _T, _sf("%.1f, %.1f, %.1f", aO.x, aO.y, aO.z)
							end
							return _F, "Invalid spot coordinates"
						end
						local function aO()
							if aI.QueueArmed or not U.readFlag("QueueOnTeleportToggle", _F) then
								return
							end
							local aP = U.resolveExec("queue_on_teleport") or U.resolveExec("queueonteleport")
							if type(aP) ~= "function" then
								return
							end
							aI.QueueArmed = _T
							if an and type(an.SetupQueueOnTeleport) == "function" then
								_pc(function()
									an:SetupQueueOnTeleport("-- KatalystHub rejoin queued")
								end)
							end
						end
						local function aP(aQ)
							if aI.RejoinPending or not U.readFlag("AutoRejoinToggle", _F) then
								return
							end
							aI.RejoinPending = _T
							local aR = _tn(U.readFlag("AutoRejoinDelay", 3)) or 3
							if U.readFlag("SaveRejoinSpotToggle", _F) then
								aM()
							end
							aO()
							if type(aA.SendWebhook) == "function" then
								aA.SendWebhook(
									"Auto-Rejoin",
									"Auto-Rejoin Triggered",
									"Reason: " .. _ts(aQ or "Disconnect/Prompt"),
									16738740
								)
							end
							U.notify(
								"Auto Rejoin",
								_sf("Rejoining in %ds (%s)", _mf(aR), _ts(aQ or "Error")),
								"Warning",
								aR
							)
							_tkd(aR, function()
								aI.RejoinPending = _F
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
						if aJ then
							aJ:AddSectionLabel("Anti-AFK & Anti-Kick")
							local aQ = an and an.Options and an.Options.AntiAfk
							if aQ and type(aQ.OnChanged) == "function" then
								aQ:OnChanged(function(aR)
									ar.AntiAfk = aR and _T or _F
									if aR then
										aK()
									end
								end)
							else
								U.addToggle(aJ, "AntiAfk", {
									Text = "Anti AFK",
									Default = _F,
									Callback = function(aR)
										ar.AntiAfk = aR and _T or _F
										if aR then
											aK()
										end
									end,
								})
							end
							U.addDropdown(aJ, "AntiAfkMethod", {
								Text = "Anti-AFK Method",
								Values = { "VirtualUser", "Jump Nudge", "Both" },
								Default = "VirtualUser",
								Multi = _F,
								Callback = function(aR)
									if U.readFlag("AntiAfk", _F) then
										U.notify("Anti AFK", "Method set to " .. _ts(aR), "Info", 2)
									end
								end,
							})
							U.addSlider(aJ, "AntiAfkInterval", {
								Text = "AFK Nudge Interval",
								Default = 120,
								Min = 30,
								Max = 600,
								Decimals = 0,
								Suffix = " s",
								Callback = function()
									aI.LastAntiAfkNudge = os.clock()
								end,
							})
							U.addToggle(aJ, "AntiKickToggle", {
								Text = "Anti Kick",
								Description = "Blocks kicks the game does on your side",
								Default = _F,
								Callback = function(aR)
									if aR then
										local ok = aL()
										if not ok then
											U.notify("Anti Kick", "Your executor can't block kicks", "Warning", 3)
										else
											U.notify("Anti Kick", "Client-side kick protection active", "Success", 2)
										end
									end
								end,
							})
							aJ:AddSectionLabel("Auto-Rejoin & Saved Spot")
							U.addToggle(aJ, "AutoRejoinToggle", {
								Text = "Auto Rejoin on Disconnect",
								Description = "Rejoins automatically on TeleportInitFailed or ErrorPrompt",
								Default = _F,
								Callback = function(aR)
									if aR then
										U.notify("Auto Rejoin", "Monitoring disconnect & teleport errors", "Info", 2)
									end
								end,
							})
							U.addSlider(aJ, "AutoRejoinDelay", {
								Text = "Rejoin Delay",
								Default = 3,
								Min = 1,
								Max = 30,
								Decimals = 0,
								Suffix = " s",
								Callback = function()
									aI.RejoinPending = _F
								end,
							})
							U.addToggle(aJ, "SaveRejoinSpotToggle", {
								Text = "Auto-Save & Restore Spot",
								Description = "Saves your position before teleporting and restores it on rejoin",
								Default = _F,
								Callback = function(aR)
									if aR then
										aM()
									end
								end,
							})
							U.addToggle(aJ, "QueueOnTeleportToggle", {
								Text = "Queue Hub on Teleport",
								Default = _F,
								Callback = function(aR)
									if
										aR and not (
											U.resolveExec("queue_on_teleport") or U.resolveExec("queueonteleport")
										)
									then
										U.notify(
											"Teleport Queue",
											"queue_on_teleport not available on this executor",
											"Warning",
											3
										)
									end
								end,
							})
							aJ:AddButtonRow({
								Text = "Save Current Spot",
								Callback = function()
									local ok, aR = aM()
									U.notify(
										"Rejoin Spot",
										ok and ("Saved: " .. aR) or aR,
										ok and "Success" or "Error",
										3
									)
								end,
							}, {
								Text = "Restore Saved Spot",
								Callback = function()
									local ok, aR = aN()
									U.notify(
										"Rejoin Spot",
										ok and ("Restored: " .. aR) or aR,
										ok and "Success" or "Error",
										3
									)
								end,
							})
							U.addToggle(aJ, "ChatCommandsEnabled", {
								Text = "Chat Commands (!hop, !rejoin, !esp)",
								Description = "Allows quick commands via LocalPlayer.Chatted",
								Default = _F,
								Callback = function(aR)
									if aR then
										U.notify("Chat Commands", "Enabled: !hop, !rejoin, !esp, !pos, !fps", "Info", 3)
									end
								end,
							})
							aI.StatusLabel = aJ:AddLabel("Protection: Ready")
						end
						if U.LocalPlayer and U.LocalPlayer.Idled then
							U.trackConn(U.LocalPlayer.Idled:Connect(function()
								if U.readFlag("AntiAfk", _F) then
									aK()
								end
							end))
						end
						if U.TeleportService then
							U.trackConn(U.TeleportService.TeleportInitFailed:Connect(function(_, aQ, aR)
								if U.readFlag("AutoRejoinToggle", _F) then
									aP("TeleportInitFailed: " .. _ts(aQ or aR or ""))
								end
							end))
						end
						if U.GuiService then
							U.trackConn(U.GuiService.ErrorMessageChanged:Connect(function(aQ)
								if U.readFlag("AutoRejoinToggle", _F) and type(aQ) == "string" and aQ ~= "" then
									aP(aQ)
								end
							end))
						end
						if U.CoreGui then
							_tks(function()
								local aQ = U.CoreGui:FindFirstChild("RobloxPromptGui")
								local aR = aQ and aQ:FindFirstChild("promptOverlay")
								if aR then
									U.trackConn(aR.ChildAdded:Connect(function(aS)
										if aS and aS.Name == "ErrorPrompt" and U.readFlag("AutoRejoinToggle", _F) then
											aP("ErrorPrompt")
										end
									end))
								end
							end)
						end
						if U.LocalPlayer and U.LocalPlayer.Chatted then
							U.trackConn(U.LocalPlayer.Chatted:Connect(function(aQ)
								if not U.readFlag("ChatCommandsEnabled", _F) or type(aQ) ~= "string" then
									return
								end
								local aR = U.trim(aQ):lower()
								if aR == "!rejoin" then
									if U.readFlag("SaveRejoinSpotToggle", _F) then
										aM()
									end
									local ts = U.TeleportService
									if ts and U.LocalPlayer then
										_pc(ts.TeleportToPlaceInstance, ts, game.PlaceId, game.JobId, U.LocalPlayer)
									end
								elseif aR == "!hop" then
									if type(aA.HopServer) == "function" then
										aA.HopServer()
									elseif type(am.hopServerNow) == "function" then
										am.hopServerNow()
									end
								elseif aR == "!esp" then
									local aS = an and an.Options and an.Options.EggESP
									if aS and type(aS.SetValue) == "function" then
										aS:SetValue(not aS.Value)
									end
								elseif aR == "!pos" then
									local aS = U.getRoot()
									if aS then
										local p = aS.Position
										U.notify("Position", _sf("%.1f, %.1f, %.1f", p.X, p.Y, p.Z), "Info", 4)
									end
								elseif aR == "!fps" then
									local aS = type(aA.GetFPS) == "function" and aA.GetFPS() or 0
									U.notify(
										"Stats",
										_sf("FPS: %d | Ping: %dms | Mem: %dMB", aS, U.getPingMs(), U.getMemoryMb()),
										"Info",
										4
									)
								end
							end))
						end
						task.defer(function()
							if U.readFlag("SaveRejoinSpotToggle", _F) then
								local ok, aQ = aN()
								if ok then
									U.notify("Rejoin Spot", "Returned to saved spot (" .. aQ .. ")", "Success", 3)
								end
							end
						end)
						_tin(S.StepHooks, {
							name = "Server_Protection_Step",
							fn = function()
								if U.readFlag("AntiAfk", _F) then
									local aQ = _tn(U.readFlag("AntiAfkInterval", 120)) or 120
									if (os.clock() - aI.LastAntiAfkNudge) >= aQ then
										aK()
									end
								end
								if aI.StatusLabel then
									local aQ = U.readFlag("AntiAfk", _F) and "AFK:ON" or "AFK:OFF"
									local aR = U.readFlag("AntiKickToggle", _F) and ("KickBlock:" .. _ts(
										aI.KicksBlocked
									)) or "KickBlock:OFF"
									local aS = U.readFlag("AutoRejoinToggle", _F) and "Rejoin:ON" or "Rejoin:OFF"
									aI.StatusLabel:SetText(_sf("%s | %s | %s", aQ, aR, aS))
								end
							end,
						})
						aA.SaveRejoinSpot = aM
						aA.RestoreRejoinSpot = aN
						aA.TriggerAutoRejoin = aP
					end
					local aJ = {
						ServerLabelToId = {},
						ServerList = {},
						RecentLabelToJob = {},
						VisitedFile = "KatalystHub/visited_servers.json",
						RecentFile = "KatalystHub/servers.json",
						VisitedMap = {},
						HopCount = 0,
						IsHopping = _F,
						JoinedAt = os.clock(),
						InfoTable = nil,
						PlayerLabels = {},
						PlayersGroup = nil,
						HopStatusLabel = nil,
						GameName = "Steal An Egg",
						LastInfoTick = 0,
					}
					do
						local aK = aq and aq:AddGroupbox("Server Browser & Recent", "list") or nil
						local aL = aq and aq:AddGroupbox("Smart Hop & Visited Cache", "refresh-cw") or nil
						local aM = aq and aq:AddGroupbox("Server Info & Players", "users") or nil
						local function aN()
							local aO = U.safeReadJson(aJ.VisitedFile)
							if type(aO) ~= "table" then
								return
							end
							local aP = os.time()
							local aQ = {}
							if #aO > 0 then
								for _, aR in _ip(aO) do
									if type(aR) == "string" and aR ~= "" then
										aQ[aR] = aP
									end
								end
							else
								for aR, ts in _pr(aO) do
									local aS = _tn(ts) or 0
									if (aP - aS) < 21600 then
										aQ[_ts(aR)] = aS
									end
								end
							end
							aJ.VisitedMap = aQ
						end
						local function aO()
							U.safeWriteJson(aJ.VisitedFile, aJ.VisitedMap)
						end
						local function aP(aQ)
							if type(aQ) ~= "string" or aQ == "" then
								return
							end
							aJ.VisitedMap[aQ] = os.time()
							aO()
						end
						local function aQ()
							local aR = U.safeReadJson(aJ.RecentFile)
							local aS = {}
							if type(aR) == "table" then
								for _, aT in _ip(aR) do
									if type(aT) == "table" and aT.job and aT.job ~= game.JobId then
										_tin(aS, aT)
									end
								end
							end
							_tin(aS, 1, { place = game.PlaceId, job = game.JobId, at = os.time() })
							while #aS > 15 do
								_trm(aS)
							end
							U.safeWriteJson(aJ.RecentFile, aS)
							table.clear(aJ.RecentLabelToJob)
							local aT = {}
							local aU = os.time()
							for i, aV in _ip(aS) do
								if aV.job and aV.job ~= game.JobId and _tn(aV.place) == game.PlaceId then
									local aW = U.formatDuration(_mx(0, aU - (_tn(aV.at) or aU)), _T)
									local aX = _sf("#%d  %s... (%s ago)", i, _ts(aV.job):sub(1, 8), aW)
									aJ.RecentLabelToJob[aX] = _ts(aV.job)
									_tin(aT, aX)
								end
							end
							local aV = an and an.Options and an.Options.RecentServerPick
							if aV and type(aV.SetValues) == "function" then
								aV:SetValues(#aT > 0 and aT or { "None yet" })
							end
						end
						local function aR(aS)
							local aT = U.HttpService
							if not aT then
								return nil, "HttpService missing"
							end
							local aU, aV = _pc(game.HttpGet, game, aS)
							if aU and type(aV) == "string" and aV ~= "" then
								local aW, aX = _pc(aT.JSONDecode, aT, aV)
								if aW and type(aX) == "table" then
									return aX, nil
								end
							end
							local aW = U.resolveRequest()
							if type(aW) == "function" then
								local aX, aY = _pc(aW, { Url = aS, Method = "GET" })
								if aX and type(aY) == "table" and type(aY.Body) == "string" then
									local aZ, a0 = _pc(aT.JSONDecode, aT, aY.Body)
									if aZ and type(a0) == "table" then
										return a0, nil
									end
								end
							end
							return nil, "HTTP request failed"
						end
						local function aS(aT, aU)
							local aV = aT == "Asc" and "Asc" or "Desc"
							local aW = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=%d",
								game.PlaceId,
								aV,
								aU or 100
							)
							local aX, aY = aR(aW)
							if not aX or type(aX.data) ~= "table" then
								return {}, aY or "Invalid server list response"
							end
							local aZ = {}
							for _, a0 in _ip(aX.data) do
								if type(a0) == "table" and a0.id and a0.id ~= game.JobId then
									local a1 = _tn(a0.playing) or 0
									local a2 = _tn(a0.maxPlayers) or 100
									if a1 < a2 then
										_tin(
											aZ,
											{
												id = _ts(a0.id),
												playing = a1,
												maxPlayers = a2,
												ping = _tn(a0.ping) or 999,
												fps = _tn(a0.fps) or 0,
											}
										)
									end
								end
							end
							return aZ, nil
						end
						local function aT(aU, aV)
							local ts = U.TeleportService
							local lp = U.LocalPlayer
							if not ts or not lp or not aV or aV == "" then
								U.notify("Server", "Missing TeleportService or Job ID", "Error", 3)
								return _F
							end
							if U.readFlag("SaveRejoinSpotToggle", _F) and type(aA.SaveRejoinSpot) == "function" then
								aA.SaveRejoinSpot()
							end
							aP(game.JobId)
							local ok, aW = _pc(ts.TeleportToPlaceInstance, ts, _tn(aU) or game.PlaceId, _ts(aV), lp)
							if not ok then
								U.notify("Server", "Couldn't join that server: " .. _ts(aW), "Error", 3)
								return _F
							end
							return _T
						end
						local function aU()
							local aV = _ts(U.readFlag("HopTo", ar.HopMode or "Random"))
							local aW = (aV == "Smallest") and "Asc" or "Desc"
							local aX, aY = aS(aW, 100)
							if aY then
								U.notify("Server Browser", aY, "Error", 3)
								return 0
							end
							if aV == "Lowest Ping" then
								table.sort(aX, function(a, b)
									return a.ping < b.ping
								end)
							elseif aV == "Smallest" then
								table.sort(aX, function(a, b)
									return a.playing < b.playing
								end)
							elseif aV == "Fullest" then
								table.sort(aX, function(a, b)
									return a.playing > b.playing
								end)
							end
							table.clear(aJ.ServerLabelToId)
							aJ.ServerList = aX
							local aZ = {}
							for a0, a1 in _ip(aX) do
								local a2 = aJ.VisitedMap[a1.id] and " [Visited]" or ""
								local a3 =
									_sf("#%d  %d/%d players  %dms%s", a0, a1.playing, a1.maxPlayers, _mf(a1.ping), a2)
								aJ.ServerLabelToId[a3] = a1.id
								_tin(aZ, a3)
							end
							local a0 = an and an.Options and an.Options.ServerPick
							if a0 and type(a0.SetValues) == "function" then
								a0:SetValues(#aZ > 0 and aZ or { "No open servers" })
							end
							U.notify("Server Browser", _ts(#aX) .. " servers found", "Success", 2)
							return #aX
						end
						local function aV(aW)
							if aJ.IsHopping then
								return _F
							end
							local aX = _tn(U.readFlag("MaxHops", 15)) or 15
							if aJ.HopCount >= aX then
								U.notify("Server Hop", _sf("%d hops (max reached)", aJ.HopCount), "Warning", 4)
								return _F
							end
							aJ.IsHopping = _T
							local aY = _ts(aW or U.readFlag("HopTo", ar.HopMode or "Random"))
							local aZ = U.readFlag("AvoidVisitedServers", _T)
							local a0 = (aY == "Smallest") and "Asc" or "Desc"
							U.notify("Server Hop", "Finding a new server (" .. aY .. ")...", "Info", 2)
							local a1, a2 = aS(a0, 100)
							if a2 or #a1 == 0 then
								aJ.IsHopping = _F
								U.notify("Server Hop", a2 or "No other server found", "Warning", 3)
								return _F
							end
							local a3 = {}
							for _, a4 in _ip(a1) do
								if not aZ or not aJ.VisitedMap[a4.id] then
									_tin(a3, a4)
								end
							end
							if #a3 == 0 then
								a3 = a1
							end
							local a4 = nil
							if aY == "Smallest" then
								table.sort(a3, function(a, b)
									return a.playing < b.playing
								end)
								a4 = a3[1]
							elseif aY == "Fullest" then
								table.sort(a3, function(a, b)
									return a.playing > b.playing
								end)
								a4 = a3[1]
							elseif aY == "Lowest Ping" then
								table.sort(a3, function(a, b)
									return a.ping < b.ping
								end)
								a4 = a3[1]
							else
								a4 = a3[math.random(1, #a3)]
							end
							if not a4 then
								aJ.IsHopping = _F
								U.notify("Server Hop", "No matching open server found", "Warning", 3)
								return _F
							end
							aJ.HopCount += 1
							if aJ.HopStatusLabel then
								aJ.HopStatusLabel:SetText(_sf("Hops: %d / %d", aJ.HopCount, aX))
							end
							U.notify(
								"Server Hop",
								_sf("Hopping to a server with %d players (%dms)", a4.playing, _mf(a4.ping)),
								"Success",
								3
							)
							if type(aA.SendWebhook) == "function" then
								aA.SendWebhook(
									"Server Hop",
									"Hopping Servers",
									_sf(
										"Mode: %s | Target Players: %d/%d | Ping: %dms",
										aY,
										a4.playing,
										a4.maxPlayers,
										_mf(a4.ping)
									),
									3447003
								)
							end
							local ok = aT(game.PlaceId, a4.id)
							aJ.IsHopping = _F
							return ok
						end
						local function aW()
							local aX = U.Players
							if not aX or not aM then
								return
							end
							local lp = U.LocalPlayer
							local aY = {}
							local aZ = 0
							for _, a0 in _ip(aX:GetPlayers()) do
								if a0.MembershipType == Enum.MembershipType.Premium then
									aZ += 1
								end
								if a0 ~= lp then
									local a1 = a0.DisplayName ~= a0.Name and (" (@" .. a0.Name .. ")") or ""
									local a2 = a0.MembershipType == Enum.MembershipType.Premium and " [P]" or ""
									_tin(aY, a0.DisplayName .. a1 .. a2)
								end
							end
							table.sort(aY)
							local a0 = _mx(#aY, #aJ.PlayerLabels)
							for i = 1, a0 do
								if not aJ.PlayerLabels[i] then
									aJ.PlayerLabels[i] = aM:AddLabel("")
								end
								local a1 = aY[i] or ""
								aJ.PlayerLabels[i]:SetText(a1)
							end
							if aJ.InfoTable then
								_pc(function()
									local a1 = _ts(#aX:GetPlayers()) .. "/" .. _ts(aX.MaxPlayers)
									local a2 = U.formatDuration(os.clock() - aJ.JoinedAt, _T)
									aJ.InfoTable:Set("Players", a1)
									aJ.InfoTable:Set("Server Age", a2)
									aJ.InfoTable:Set("Premium", aZ > 0 and _ts(aZ) or "None")
								end)
							end
						end
						if aK then
							U.addDropdown(aK, "ServerPick", {
								Text = "Servers",
								Description = "Other public servers of this game",
								Values = { "Press Refresh" },
								Default = nil,
								Multi = _F,
								Callback = function(aX)
									if aJ.ServerLabelToId[aX] then
										U.notify("Server Browser", "Selected: " .. _ts(aX), "Info", 2)
									end
								end,
							})
							aK:AddButtonRow({
								Text = "Refresh Servers",
								Callback = function()
									aU()
								end,
							}, {
								Text = "Join Selected",
								Callback = function()
									local aX = U.readFlag("ServerPick", "")
									local aY = aJ.ServerLabelToId[aX or ""]
									if not aY then
										U.notify("Server Browser", "Pick a server first", "Warning", 3)
										return
									end
									aT(game.PlaceId, aY)
								end,
							})
							aK:AddButtonRow({
								Text = "Copy Server Link",
								Callback = function()
									local aX = _sf(
										"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
										game.PlaceId,
										game.JobId
									)
									if U.copyToClipboard(aX) then
										U.notify("Server", "Server link copied", "Success", 2)
									else
										U.notify("Server", "Couldn't copy server link", "Error", 2)
									end
								end,
							}, {
								Text = "Copy Job ID",
								Callback = function()
									if U.copyToClipboard(game.JobId) then
										U.notify("Server", "Job ID copied", "Success", 2)
									else
										U.notify("Server", "Couldn't copy Job ID", "Error", 2)
									end
								end,
							})
							U.addInput(aK, "ServerLink", {
								Text = "Join By Link or JobId",
								Description = "Paste a Roblox server link or JobId UUID",
								Default = "",
								Placeholder = "https://www.roblox.com/games/start?...",
								Callback = function(aX)
									ar.ServerLink = _ts(aX or "")
								end,
							})
							aK:AddButton({
								Text = "Join Link",
								Description = "Joins the server link or JobId you pasted",
								Callback = function()
									local aX = U.readFlag("ServerLink", ar.ServerLink or "")
									local aY, aZ = U.parseServerLink(aX)
									if not aZ then
										U.notify(
											"Server Browser",
											"That isn't a valid server link or JobId",
											"Error",
											3
										)
										return
									end
									aT(aY, aZ)
								end,
							})
						end
						if aL then
							U.addToggle(aL, "AvoidVisitedServers", {
								Text = "Avoid Visited Servers",
								Description = "Skips servers you already hopped through recently",
								Default = _T,
								Callback = function(aX)
									if aX then
										aN()
									end
								end,
							})
							U.addSlider(aL, "MaxHops", {
								Text = "Max Hops",
								Description = "Stop auto-hopping after this many servers",
								Default = 15,
								Min = 1,
								Max = 50,
								Decimals = 0,
								Callback = function(aX)
									if aL and aJ.HopStatusLabel then
										aJ.HopStatusLabel:SetText(_sf("Hops: %d / %d", aJ.HopCount, _mf(_tn(aX) or 15)))
									end
								end,
							})
							U.addSlider(aL, "HopCheckDelay", {
								Text = "Post-Join Check Delay",
								Description = "Seconds to wait before checking eggs after joining",
								Default = 4,
								Min = 1,
								Max = 30,
								Decimals = 0,
								Suffix = " s",
								Callback = function(aX)
									ar.HopCheckDelay = _tn(aX) or 4
								end,
							})
							U.addDropdown(aL, "RecentServerPick", {
								Text = "Recent Servers",
								Description = "Servers of this game you visited recently",
								Values = { "None yet" },
								Default = nil,
								Multi = _F,
								Callback = function(aX)
									if aJ.RecentLabelToJob[aX] then
										U.notify("Recent Servers", "Selected recent server " .. _ts(aX), "Info", 2)
									end
								end,
							})
							aL:AddButtonRow({
								Text = "Join Recent",
								Callback = function()
									local aX = U.readFlag("RecentServerPick", "")
									local aY = aJ.RecentLabelToJob[aX or ""]
									if not aY then
										U.notify("Recent Servers", "Pick a recent server first", "Warning", 3)
										return
									end
									aT(game.PlaceId, aY)
								end,
							}, {
								Text = "Clear Visited",
								Callback = function()
									table.clear(aJ.VisitedMap)
									aJ.HopCount = 0
									U.safeDeleteFile(aJ.VisitedFile)
									if aJ.HopStatusLabel then
										aJ.HopStatusLabel:SetText(
											"Hops: 0 / " .. _ts(_mf(_tn(U.readFlag("MaxHops", 15)) or 15))
										)
									end
									U.notify("Server Hop", "Cleared visited server cache", "Info", 2)
								end,
							})
							aL:AddButton({
								Text = "Smart Hop Now",
								Description = "Uses Hop To mode, visited filter and Max Hops",
								Callback = function()
									aV()
								end,
							})
							aJ.HopStatusLabel = aL:AddLabel("Hops: 0 / 15")
						end
						if aM then
							aM:AddLabel("Place ID: " .. _ts(game.PlaceId))
							aM:AddLabel("Job ID: " .. _ts(game.JobId):sub(1, 18) .. "...")
							aJ.InfoTable = aM:AddTable(
								"Server",
								{ Columns = 2, Rows = { { "-", "Players" }, { "-", "Server Age" }, { "-", "Premium" } } }
							)
							aM:AddButton({
								Text = "Refresh Player Roster",
								Callback = function()
									aW()
								end,
							})
							aM:AddSectionLabel("Other Players")
						end
						aN()
						aP(game.JobId)
						aQ()
						aW()
						_tks(function()
							local aX = U.MarketplaceService
							if aX then
								local ok, aY = _pc(aX.GetProductInfo, aX, game.PlaceId)
								if ok and type(aY) == "table" and aY.Name then
									aJ.GameName = _ts(aY.Name)
								end
							end
						end)
						if U.Players then
							U.trackConn(U.Players.PlayerAdded:Connect(function(aX)
								aW()
								if type(aA.SendWebhook) == "function" and U.readFlag("WebhookEnabled", _F) then
									aA.SendWebhook(
										"Player Activity",
										"Player Joined",
										aX.DisplayName .. " (@" .. aX.Name .. ") joined the server",
										5763719
									)
								end
							end))
							U.trackConn(U.Players.PlayerRemoving:Connect(function(aX)
								task.defer(aW)
								if type(aA.SendWebhook) == "function" and U.readFlag("WebhookEnabled", _F) then
									aA.SendWebhook(
										"Player Activity",
										"Player Left",
										aX.DisplayName .. " (@" .. aX.Name .. ") left the server",
										15158332
									)
								end
							end))
						end
						_tin(S.StepHooks, {
							name = "Server_InfoTicker_Step",
							fn = function()
								local aX = os.clock()
								if (aX - aJ.LastInfoTick) >= 2.0 then
									aJ.LastInfoTick = aX
									if aJ.InfoTable then
										_pc(function()
											local aY = U.Players
											local aZ = aY and (_ts(#aY:GetPlayers()) .. "/" .. _ts(aY.MaxPlayers))
												or "-"
											aJ.InfoTable:Set("Players", aZ)
											aJ.InfoTable:Set("Server Age", U.formatDuration(aX - aJ.JoinedAt, _T))
										end)
									end
								end
							end,
						})
						am.hopServerNow = aV
						aA.FetchServers = aS
						aA.RefreshServerBrowser = aU
						aA.JoinServer = aT
						aA.HopServer = aV
						aA.GetVisitedServers = function()
							return aJ.VisitedMap
						end
					end
					local aK = { LastSentAt = 0, Queue = {}, Dispatching = _F, StatusLabel = nil, SentCount = 0 }
					do
						local aL = aq and aq:AddGroupbox("Discord Webhook", "send") or nil
						local function aM(aN)
							if type(aN) ~= "string" then
								return _F
							end
							local aO = U.trim(aN)
							if aO == "" then
								return _F
							end
							if aO:match("^https://[%w%.]*discord%.com/api/webhooks/%d+/.+") then
								return _T
							end
							if aO:match("^https://[%w%.]*discordapp%.com/api/webhooks/%d+/.+") then
								return _T
							end
							return _F
						end
						local function aN(aO)
							local aP = U.resolveRequest()
							local aQ = U.HttpService
							if type(aP) ~= "function" or not aQ then
								return _F, "Your executor can't send web requests"
							end
							local aR = U.trim(_ts(U.readFlag("WebhookURL", "")))
							if not aM(aR) then
								return _F, "Invalid Discord webhook URL"
							end
							local aS, aT = _pc(aQ.JSONEncode, aQ, aO)
							if not aS or type(aT) ~= "string" then
								return _F, "Failed to encode JSON payload"
							end
							local aU, aV = _pc(
								aP,
								{ Url = aR, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = aT }
							)
							if not aU then
								return _F, _ts(aV)
							end
							if type(aV) == "table" and aV.StatusCode ~= nil then
								local aW = _tn(aV.StatusCode) or 0
								if aW < 200 or aW >= 300 then
									return _F, "HTTP " .. _ts(aW)
								end
							end
							return _T, "Delivered"
						end
						local function aO()
							if aK.Dispatching then
								return
							end
							aK.Dispatching = _T
							_tks(function()
								while #aK.Queue > 0 and not S.Unloaded do
									local aP = _tn(U.readFlag("WebhookCooldown", 5)) or 5
									local aQ = (aK.LastSentAt + aP) - os.clock()
									if aQ > 0 then
										_tkw(aQ)
									end
									if S.Unloaded then
										break
									end
									local aR = _trm(aK.Queue, 1)
									if aR then
										local ok, aS = aN(aR)
										aK.LastSentAt = os.clock()
										if ok then
											aK.SentCount += 1
											if aK.StatusLabel then
												aK.StatusLabel:SetText("Webhook: Sent #" .. _ts(aK.SentCount))
											end
										elseif aK.StatusLabel then
											aK.StatusLabel:SetText("Webhook Err: " .. _ts(aS))
										end
									end
								end
								aK.Dispatching = _F
							end)
						end
						local function aP(aQ, aR, aS, aT, aU, aV)
							if not aV then
								if not U.readFlag("WebhookEnabled", _F) then
									return _F, "Webhook disabled"
								end
								local aW = U.normalizeSet(U.readFlag("WebhookEvents", nil))
								if next(aW) ~= nil and aQ and not aW[aQ] then
									return _F, "Event filtered"
								end
							end
							local aW = U.trim(_ts(U.readFlag("WebhookMention", "")))
							local aX = _sf(
								"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
								game.PlaceId,
								game.JobId
							)
							local aY = {
								{ name = "PlaceId", value = _ts(game.PlaceId), inline = _T },
								{ name = "Players", value = _ts(U.Players and #U.Players:GetPlayers() or 0), inline = _T },
								{ name = "JobId", value = "`" .. _ts(game.JobId) .. "`", inline = _F },
								{ name = "Join Link", value = "[Join Server](" .. aX .. ")", inline = _F },
							}
							if type(aU) == "table" then
								for _, f in _ip(aU) do
									if type(f) == "table" and f.name and f.value then
										_tin(
											aY,
											{ name = _ts(f.name), value = _ts(f.value), inline = f.inline and _T or _F }
										)
									end
								end
							end
							local aZ = {
								username = "Katalyst • Steal An Egg",
								content = aW ~= "" and aW or nil,
								embeds = {
									{
										title = _ts(aR or aQ or "Katalyst Event"),
										description = _ts(aS or ""),
										color = _tn(aT) or 5814783,
										fields = aY,
										footer = { text = "Katalyst | " .. aw },
										timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"),
									},
								},
							}
							if aV then
								local ok, a0 = aN(aZ)
								if ok then
									aK.LastSentAt = os.clock()
									aK.SentCount += 1
									if aK.StatusLabel then
										aK.StatusLabel:SetText("Webhook: Sent #" .. _ts(aK.SentCount))
									end
								end
								return ok, a0
							end
							if #aK.Queue >= 20 then
								_trm(aK.Queue, 1)
							end
							_tin(aK.Queue, aZ)
							aO()
							return _T, "Queued"
						end
						local function aQ(aR)
							if type(aR) ~= "table" then
								return _F
							end
							local aS = _ts(aR.Rarity or "Common")
							local aT = _ts(U.readFlag("WebhookMinRarity", "Legendary"))
							if U.resolveRarityRank(aS) < U.resolveRarityRank(aT) then
								return _F
							end
							local aU = _ts(aR.Name or aR.DisplayName or "Egg")
							local aV = aR.Weight and _sf("%.1fkg", _tn(aR.Weight) or 0) or "N/A"
							return aP(
								"Wanted Egg Found",
								"Rare Egg Detected: " .. aU,
								_sf("Rarity: **%s** | Weight: **%s**", aS, aV),
								16760576,
								{ { name = "Rarity", value = aS, inline = _T }, { name = "Weight", value = aV, inline = _T } }
							)
						end
						if aL then
							U.addToggle(aL, "WebhookEnabled", {
								Text = "Enable Discord Webhook",
								Description = "Sends event embeds to your Discord webhook URL",
								Default = _F,
								Callback = function(aR)
									if aR and not U.resolveRequest() then
										U.notify("Webhook", "Your executor can't send web requests", "Warning", 3)
									end
								end,
							})
							U.addInput(aL, "WebhookURL", {
								Text = "Webhook URL",
								Default = "",
								Placeholder = "https://discord.com/api/webhooks/...",
								Callback = function(aR)
									local aS = U.trim(aR)
									if aS ~= "" and not aM(aS) then
										U.notify("Webhook", "URL does not look like a Discord webhook", "Warning", 3)
									end
								end,
							})
							local aR = {
								"Wanted Egg Found",
								"Egg Stolen",
								"Server Hop",
								"Anti-Kick",
								"Auto-Rejoin",
								"Player Activity",
							}
							U.addDropdown(aL, "WebhookEvents", {
								Text = "Webhook Events",
								Description = "Select which events trigger a Discord message",
								Values = aR,
								Default = { ["Wanted Egg Found"] = _T, ["Server Hop"] = _T },
								Multi = _T,
								Callback = function(aS)
									if aK.StatusLabel and type(aS) == "table" then
										local aT = 0
										for _, on in _pr(aS) do
											if on then
												aT += 1
											end
										end
										aK.StatusLabel:SetText("Webhook: " .. _ts(aT) .. " event(s) armed")
									end
								end,
							})
							U.addDropdown(aL, "WebhookMinRarity", {
								Text = "Min Egg Webhook Rarity",
								Values = U.getRarityList(),
								Default = "Legendary",
								Multi = _F,
								Callback = function(aS)
									ar.WebhookMinRarity = aS
								end,
							})
							U.addInput(aL, "WebhookMention", {
								Text = "Ping / Mention (Optional)",
								Default = "",
								Placeholder = "<@123456789> or @here",
								Callback = function(aS)
									ar.WebhookMention = U.trim(aS)
								end,
							})
							U.addSlider(aL, "WebhookCooldown", {
								Text = "Webhook Cooldown",
								Default = 5,
								Min = 2,
								Max = 60,
								Decimals = 0,
								Suffix = " s",
								Callback = function(aS)
									ar.WebhookCooldown = _tn(aS) or 5
								end,
							})
							aL:AddButton({
								Text = "Test Webhook",
								Description = "Sends a test embed to verify your webhook URL",
								Callback = function()
									local ok, aS = aP(
										"Test",
										"Katalyst Webhook Test",
										_sf(
											"Connected from `%s` (FPS: %d | Ping: %dms)",
											U.LocalPlayer and U.LocalPlayer.Name or "Player",
											type(aA.GetFPS) == "function" and aA.GetFPS() or 60,
											U.getPingMs()
										),
										5763719,
										nil,
										_T
									)
									U.notify(
										"Webhook",
										ok and "Test webhook sent!" or ("Failed: " .. _ts(aS)),
										ok and "Success" or "Error",
										3
									)
								end,
							})
							aK.StatusLabel = aL:AddLabel("Webhook: Idle")
						end
						aA.SendWebhook = aP
						aA.NotifyRareEgg = aQ
						aA.IsValidWebhookUrl = aM
						if
							ao.ServerTab
							and am.Library
							and am.Library.Options
							and am.Library.Options.SAEWelcomeExt == nil
							and (not am.Library.Toggles or am.Library.Toggles.SAEWelcomeExt == nil)
							and type(ao.ServerTab.AddGroupbox) == "function"
						then
							local aR = ao.ServerTab:AddGroupbox("Welcome", "home")
							if aR and type(aR.AddLabel) == "function" then
								aR:AddLabel("SAEWelcomeExt", { Text = "Made by Zero" })
								aR:AddInput("SAEAIServiceExt", { Text = "AI Service", Default = "Pollinations" })
								aR:AddInput("SAECustomUrlExt", { Text = "Custom URL", Default = "" })
								aR:AddInput("SAEApiKeyExt", { Text = "API Key", Default = "" })
								aR:AddToggle("SAEShowAssistantExt", {
									Text = "Show Assistant",
									Default = _F,
									Callback = function(v)
										ar.ShowAssistant = v == _T
									end,
								})
								aR:AddButton({
									Text = "Open / Close Chat",
									Func = function()
										ar.ChatOpen = not ar.ChatOpen
									end,
								})
								aR:AddButton({
									Text = "Clear Chat",
									Func = function()
										U.notify("Assistant", "Cleared local chat.", "Info", 2)
									end,
								})
								aR:AddButton({
									Text = "Favorites",
									Func = function()
										U.notify("Favorites", "Favorites synced locally.", "Info", 2)
									end,
								})
								aR:AddButton({
									Text = "Remove One",
									Func = function()
										U.notify("Favorites", "Removed selected item.", "Info", 2)
									end,
								})
								aR:AddButton({
									Text = "Remove Feature",
									Func = function()
										U.notify("Features", "Removed custom feature entry.", "Info", 2)
									end,
								})
								aR:AddButton({
									Text = "Copy Discord",
									Func = function()
										local fn = _rg(_G, "setclipboard")
										if type(fn) == "function" then
											_pc(fn, "github.com/everylunchroo/katalyst-archive")
										end
									end,
								})
								aR:AddInput("SAESuggestionsExt", { Text = "Suggestions", Default = "" })
								aR:AddInput("SAEWriteSuggestExt", { Text = "Write a Suggestion", Default = "" })
								aR:AddButton({
									Text = "Bug Reports",
									Func = function()
										U.notify("Feedback", "Bug report queued locally.", "Info", 2.5)
									end,
								})
							end
						end
					end
					_tin(S.UnloadHooks, function()
						for _, aL in _ip(aB) do
							if
								aL
								and (
									_tf(aL) == "RBXScriptConnection"
									or (type(aL) == "table" and type(aL.Disconnect) == "function")
								)
							then
								_pc(function()
									aL:Disconnect()
								end)
							end
						end
						table.clear(aB)
						for _, fn in _ip(aC) do
							_pc(fn)
						end
						table.clear(aC)
					end)
				end
			end)()
			if type(al) == "function" then
				al(ak)
			end
		end
		do
			local al = (function()
				return function(am)
					local an = am.Library
					local ao = am.Window
					local S = am.S
					local ap = am.safeCall
					local aq = am.CLEAN_SLUG
					local ar = am.RunService
						or (am.Services and am.Services.RunService)
						or _pc(function()
							return game:GetService("RunService")
						end) and game:GetService("RunService")
					local as = {}
					if ar then
						_tin(
							as,
							ar.Heartbeat:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, at in _ip(S.StepHooks or {}) do
									if type(at) == "function" then
										ap("StepHook_" .. _ts(i), at, dt)
									elseif type(at) == "table" and type(at.fn) == "function" then
										ap(at.name or ("StepHook_" .. _ts(i)), at.fn, dt)
									end
								end
							end)
						)
						_tin(
							as,
							ar.RenderStepped:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, at in _ip(S.RenderHooks or {}) do
									if type(at) == "function" then
										ap("RenderHook_" .. _ts(i), at, dt)
									elseif type(at) == "table" and type(at.fn) == "function" then
										ap(at.name or ("RenderHook_" .. _ts(i)), at.fn, dt)
									end
								end
							end)
						)
					end
					an:OnUnload(function()
						S.Unloaded = _T
						for _, c in _ip(as) do
							if c and c.Disconnect then
								_pc(function()
									c:Disconnect()
								end)
							end
						end
						table.clear(as)
						for _, fn in _ip(S.UnloadHooks or {}) do
							if type(fn) == "function" then
								_pc(fn)
							end
						end
					end)
					an:CreateSettingsTab(ao)
					an:TryAutoload("KatalystHub_" .. aq)
				end
			end)()
			if type(al) == "function" then
				al(ak)
			end
		end
	end
end
