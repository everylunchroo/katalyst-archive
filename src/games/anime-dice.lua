return function()
	return function(CTX)
		local e = game:GetService("Players")
		local o = game:GetService("ReplicatedStorage")
		local w = game:GetService("RunService")
		local x = game:GetService("Lighting")
		local y = game:GetService("UserInputService")
		local z = game:GetService("TeleportService")
		local A = game:GetService("HttpService")
		local B = game:GetService("VirtualUser")
		local C = e.LocalPlayer
		local D = CTX.ZeroUI()
		local E = "Anime_Dice"
		local F = {
			ADAutoRoll = _F,
			ADAutoHideRolls = _F,
			ADAutoCollectMoney = _F,
			ADCollectDelay = 1.0,
			ADAutoUpgrades = _F,
			ADAutoRebirth = _F,
			AutoClaimQuests = _F,
			SellThreshold = "1t",
			ADApplyThresholdToGame = _F,
			ADAutoLevelUp = _F,
			MaxUnitLevel = 100,
			ADTargetTraits = {},
			ADTraitPlacedUnitsOnly = _F,
			AutoTraitReroll = _F,
			ADGradePlacedUnitsOnly = _F,
			AutoGradeReroll = _F,
			SelectedTower = "Infinity Tower",
			AutoTowers = _F,
			SmartTower = _F,
			ADEquipBestTowerTeam = _T,
			TowerExitFloor = 50,
			ADTowerWebhookUrl = "",
			AutoTrade = _F,
			ADRequirePartnerOffer = _T,
			ADAutoReadyAccept = _F,
			TradeChatMsg = "",
			AutoTradeChat = _F,
			ADTradeWebhookUrl = "",
			ADAntiAfk = _F,
			WalkSpeedEnabled = _F,
			ADWalkspeedValue = 32,
			FlyEnabled = _F,
			ADFlySpeed = 60,
			Noclip = _F,
			FPSBoost = _F,
			HopMode = "Random",
		}
		local G = {}
		local H = {}
		local I = {}
		local function J(K, fn, ...)
			local ok, L = _pc(fn, ...)
			if not ok and not H[K] then
				H[K] = _T
				warn("[KatalystHub:" .. E .. "] " .. _ts(K) .. ": " .. _ts(L))
			end
			return ok, L
		end
		local function K(L)
			local M = G[L]
			if M then
				if _tf(M) == "RBXScriptConnection" or (type(M) == "table" and type(M.Disconnect) == "function") then
					_pc(function()
						M:Disconnect()
					end)
				end
				G[L] = nil
			end
		end
		local function L()
			return C and C.Character or nil
		end
		local function M()
			local N = L()
			return N and N:FindFirstChild("HumanoidRootPart") or nil
		end
		local function N()
			local O = L()
			return O and O:FindFirstChildOfClass("Humanoid") or nil
		end
		local function O(P, Q)
			if not P then
				return nil
			end
			local R = P:FindFirstChild(Q, _T)
			if
				R
				and (
					R:IsA("RemoteEvent")
					or R:IsA("RemoteFunction")
					or R:IsA("UnreliableRemoteEvent")
					or R:IsA("BindableEvent")
					or R:IsA("BindableFunction")
				)
			then
				return R
			end
			for _, T in _ip({ "RE", "RF", "Events", "Functions", "Signals" }) do
				local U = P:FindFirstChild(T)
				local V = U and U:FindFirstChild(Q)
				if V then
					return V
				end
			end
			if R and not R:IsA("Folder") and not R:IsA("ModuleScript") then
				return R
			end
			return nil
		end
		local function P(Q, R)
			local T = Q .. "." .. R
			if I[T] and I[T].Parent then
				return I[T]
			end
			local U = o:FindFirstChild("Packages")
			if U then
				for _, V in _ip(U:GetDescendants()) do
					if V.Name == Q then
						local W = O(V, R)
						if W then
							I[T] = W
							return W
						end
					end
				end
			end
			for _, V in _ip({ "Remotes", "Events", "Functions", "Network", "Services", "Shared" }) do
				local W = o:FindFirstChild(V)
				if W then
					for _, X in _ip(W:GetDescendants()) do
						if X.Name == Q then
							local Y = O(X, R)
							if Y then
								I[T] = Y
								return Y
							end
						end
					end
				end
			end
			for _, V in _ip(o:GetDescendants()) do
				if V.Name == Q then
					local W = O(V, R)
					if W then
						I[T] = W
						return W
					end
				end
			end
			return nil
		end
		local function Q(R, T, ...)
			local U = P(R, T)
			if not U then
				return _F
			end
			if U:IsA("RemoteEvent") then
				J("Rem:" .. R .. "." .. T, U.FireServer, U, ...)
				return _T
			elseif U:IsA("RemoteFunction") then
				local V = { ... }
				local ok, W = J("RemFn:" .. R .. "." .. T, function()
					return U:InvokeServer(table.unpack(V))
				end)
				return ok, W
			elseif type(U.Fire) == "function" then
				J("Sig:" .. R .. "." .. T, U.Fire, U, ...)
				return _T
			end
			return _F
		end
		local function R(T)
			local U = _ts(T or ""):lower():gsub("%s+", "")
			local V, W = U:match("^([%d%.]+)([a-z]*)$")
			local n = _tn(V)
			if not n then
				return 0
			end
			local X = { k = 1e3, m = 1e6, b = 1e9, t = 1e12, qa = 1e15, qi = 1e18 }
			return n * (X[W] or 1)
		end
		local function T()
			local U = workspace:FindFirstChild("Plots")
			local V = U and U:FindFirstChild("Claimed") or U
			if not V or not C then
				return nil
			end
			for _, W in _ip(V:GetChildren()) do
				local X = W:GetAttribute("Owner") or W:GetAttribute("UserId")
				if W.Name == C.Name or X == C.Name or X == C.UserId then
					return W
				end
			end
			return nil
		end
		local function U(V, W, fn)
			K(V)
			F[V] = _T
			_tks(function()
				while F[V] and not D.Unloaded do
					J("Loop:" .. V, fn)
					_tkw(W)
				end
			end)
		end
		local function V(W)
			Q("SettingsService", "SetSetting", "Performance", W)
			local lb = workspace:FindFirstChild("Leaderboards")
			if lb then
				for _, X in _ip(lb:GetDescendants()) do
					if X:IsA("BasePart") then
						X.LocalTransparencyModifier = W and 1 or 0
					elseif X:IsA("SurfaceGui") or X:IsA("BillboardGui") then
						X.Enabled = not W
					end
				end
			end
			x.GlobalShadows = not W
		end
		local W = {}
		local X = D:CreateWindow({
			Title = "KATALYST",
			SubTitle = "ANIME DICE",
			ConfigFolder = "KatalystHub_Anime_Dice",
			Width = 740,
			Height = 500,
			Keybind = Enum.KeyCode.RightControl,
		})
		X:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"Clean Luau rewrite over shared KatalystUI module",
				"Auto Roll, Auto Collect Money, Auto Upgrades, Rebirth & Quest Claim",
				"Smart Sell Threshold, Auto Level Up, Trait & Grade Rerollers",
				"Smart Tower Runner, Auto Trade, FPS Boost & Server Browser",
			},
		})
		local Y = X:AddCategory("Main")
		local Z = Y:AddTab("Roll & Plot", "dices")
		W.FarmTab = Z
		local aa = Y:AddTab("Units & Rerolls", "sparkles")
		W.UnitsTab = aa
		local ab = Y:AddTab("Towers", "castle")
		W.TowerTab = ab
		local ac = X:AddCategory("Misc")
		local ad = ac:AddTab("Trade", "repeat")
		W.TradeTab = ad
		local ae = ac:AddTab("Player & Server", "settings")
		W.UtilityTab = ae
		do
			local af = Z:AddGroupbox("Dice & Farm", "dices")
			af:AddToggle("ADAutoRoll", {
				Text = "Auto Roll",
				Description = "Enables RollService auto roll",
				Default = _F,
				Callback = function(ag)
					F.ADAutoRoll = ag
					Q("RollService", "SetAutoRoll", ag)
				end,
			})
			af:AddToggle("ADAutoHideRolls", {
				Text = "Hide Roll Animations",
				Description = "Hides roll overlay frames for faster rolling",
				Default = _F,
				Callback = function(ag)
					F.ADAutoHideRolls = ag
					local ah = C and C:FindFirstChild("PlayerGui")
					if ah then
						local ai = ah:FindFirstChild("RollGui") or ah:FindFirstChild("ProductDisplay")
						if ai and ai:IsA("ScreenGui") then
							ai.Enabled = not ag
						end
					end
				end,
			})
			af:AddToggle("ADAutoCollectMoney", {
				Text = "Auto Collect Money",
				Description = "Collects generated cash from placed units on your plot",
				Default = _F,
				Callback = function(ag)
					F.ADAutoCollectMoney = ag == _T
					K("ADAutoCollectMoney")
				end,
			})
			af:AddSlider("ADCollectDelay", {
				Text = "Collect Delay (s)",
				Default = 1.0,
				Min = 0.2,
				Max = 10,
				Decimals = 1,
				Suffix = " s",
				Callback = function(ag)
					F.ADCollectDelay = _tn(ag) or 1.0
				end,
			})
			af:AddToggle("ADAutoUpgrades", {
				Text = "Auto Buy Upgrades",
				Default = _F,
				Callback = function(ag)
					F.ADAutoUpgrades = ag == _T
					K("ADAutoUpgrades")
				end,
			})
			af:AddToggle("ADAutoRebirth", {
				Text = "Auto Rebirth",
				Description = "Rebirths when you can afford it",
				Default = _F,
				Callback = function(ag)
					F.ADAutoRebirth = ag == _T
					K("ADAutoRebirth")
				end,
			})
			af:AddToggle("AutoClaimQuests", {
				Text = "Auto Claim Quests",
				Description = "Claims finished daily and weekly quests",
				Default = _F,
				Callback = function(ag)
					F.AutoClaimQuests = ag == _T
					K("AutoClaimQuests")
				end,
			})
		end
		do
			local af = aa:AddGroupbox("Sell, Equip & Level", "coins")
			af:AddInput("SellThreshold", {
				Text = "Sell Threshold",
				Description = "e.g. 1t — units below this income get sold",
				Default = "1t",
				Placeholder = "e.g. 1t",
				Callback = function(ag)
					F.SellThreshold = ag
				end,
			})
			af:AddButton({
				Text = "Apply Threshold To Game Auto-Sell",
				Callback = function()
					local ag = R(F.SellThreshold)
					Q("SellService", "UpdateAutoSell", ag)
					D:Notify({ Title = "Auto Sell", Description = "Threshold set: " .. _ts(F.SellThreshold), Time = 2 })
				end,
			})
			af:AddButton({
				Text = "Sell Now (Below Threshold)",
				Callback = function()
					local ag = R(F.SellThreshold)
					Q("SellService", "SellInventory", ag)
					D:Notify({ Title = "Sell", Description = "Requested inventory sell", Time = 2 })
				end,
			})
			af:AddButton({
				Text = "Equip Best Units",
				Description = "Runs the game's EquipBest once",
				Callback = function()
					Q("UnitService", "EquipBest")
					Q("PlotService", "EquipBest")
				end,
			})
			af:AddSlider("MaxUnitLevel", {
				Text = "Max Unit Level",
				Default = 100,
				Min = 1,
				Max = 500,
				Decimals = 0,
				Callback = function(ag)
					F.MaxUnitLevel = _tn(ag) or 100
				end,
			})
			af:AddToggle("ADAutoLevelUp", {
				Text = "Auto Level Up Units",
				Default = _F,
				Callback = function(ag)
					F.ADAutoLevelUp = ag == _T
					K("ADAutoLevelUp")
				end,
			})
		end
		do
			local af = aa:AddGroupbox("Trait & Grade Reroll", "wand")
			af:AddDropdown("ADTargetTraits", {
				Text = "Target Traits",
				Description = "Traits you want to hit",
				Values = { "Mythical", "Divine", "Prodigy", "Fortune", "Giant", "Golden" },
				Default = {},
				Multi = _T,
				Callback = function(ag)
					if type(ag) == "table" then
						F.ADTargetTraits = ag
					end
				end,
			})
			af:AddToggle("ADTraitPlacedUnitsOnly", {
				Text = "Trait: Placed Units Only",
				Default = _F,
				Callback = function(ag)
					F.ADTraitPlacedUnitsOnly = ag
				end,
			})
			af:AddToggle("AutoTraitReroll", {
				Text = "Auto Reroll Traits",
				Default = _F,
				Callback = function(ag)
					F.AutoTraitReroll = ag == _T
					K("AutoTraitReroll")
				end,
			})
			af:AddToggle("ADGradePlacedUnitsOnly", {
				Text = "Grade: Placed Units Only",
				Default = _F,
				Callback = function(ag)
					F.ADGradePlacedUnitsOnly = ag
				end,
			})
			af:AddToggle("AutoGradeReroll", {
				Text = "Auto Reroll Grades",
				Default = _F,
				Callback = function(ag)
					F.AutoGradeReroll = ag == _T
					K("AutoGradeReroll")
				end,
			})
		end
		do
			local af = ab:AddGroupbox("Auto Towers", "castle")
			af:AddDropdown("SelectedTower", {
				Text = "Tower",
				Values = { "Infinity Tower", "Pirate Tower", "Dragon Tower" },
				Default = "Infinity Tower",
				Callback = function(ag)
					F.SelectedTower = ag
				end,
			})
			af:AddSlider("TowerExitFloor", {
				Text = "Exit Floor",
				Description = "Floor to leave the tower on",
				Default = 50,
				Min = 1,
				Max = 500,
				Decimals = 0,
				Callback = function(ag)
					F.TowerExitFloor = _tn(ag) or 50
				end,
			})
			af:AddToggle("ADEquipBestTowerTeam", {
				Text = "Equip Best Tower Team",
				Description = "Equips your best team before a tower",
				Default = _T,
				Callback = function(ag)
					F.ADEquipBestTowerTeam = ag
				end,
			})
			af:AddToggle("SmartTower", {
				Text = "Smart Tower (Auto Pick)",
				Default = _F,
				Callback = function(ag)
					F.SmartTower = ag
				end,
			})
			af:AddToggle("AutoTowers", {
				Text = "Auto Towers",
				Description = "Enters and runs towers automatically",
				Default = _F,
				Callback = function(ag)
					F.AutoTowers = ag == _T
					K("AutoTowers")
					if not ag then
						Q("Towers", "CancelTower")
					end
				end,
			})
			af:AddButton({
				Text = "Cancel Tower Run",
				Callback = function()
					Q("Towers", "CancelTower")
				end,
			})
		end
		do
			local af = ad:AddGroupbox("Auto Trade", "repeat")
			af:AddToggle("ADRequirePartnerOffer", {
				Text = "Require Partner Offer",
				Default = _T,
				Callback = function(ag)
					F.ADRequirePartnerOffer = ag
				end,
			})
			af:AddToggle("ADAutoReadyAccept", {
				Text = "Auto Ready + Accept",
				Default = _F,
				Callback = function(ag)
					F.ADAutoReadyAccept = ag
					if ag then
						U("ADAutoReadyAccept", 1.0, function()
							Q("TradeService", "TradeEvent", "Ready")
							Q("TradeService", "TradeEvent", "Accept")
						end)
					else
						K("ADAutoReadyAccept")
					end
				end,
			})
			af:AddToggle("AutoTrade", {
				Text = "Enable Trade Requests",
				Default = _F,
				Callback = function(ag)
					F.AutoTrade = ag
					Q("TradeService", "SetTradeRequestsEnabled", ag)
				end,
			})
			af:AddButton({
				Text = "Stop + Cancel Trade",
				Description = "Stops and cancels the trade",
				Callback = function()
					F.AutoTrade = _F
					F.ADAutoReadyAccept = _F
					K("ADAutoReadyAccept")
					Q("TradeService", "CancelTrade")
				end,
			})
			af:AddInput("TradeChatMsg", {
				Text = "Trade Chat Message",
				Description = "Words to spam in trade chat",
				Default = "",
				Placeholder = "LF upgrades...",
				Callback = function(ag)
					F.TradeChatMsg = ag
				end,
			})
		end
		do
			local af = ae:AddGroupbox("Player & Performance", "sliders")
			af:AddToggle("WalkSpeedToggle", {
				Text = "Custom WalkSpeed",
				Default = _F,
				Callback = function(ag)
					F.WalkSpeedEnabled = ag
					K("WalkSpeedLoop")
					if ag then
						G.WalkSpeedLoop = w.Heartbeat:Connect(function()
							local ah = N()
							if ah then
								ah.WalkSpeed = F.ADWalkspeedValue
							end
						end)
					else
						local ah = N()
						if ah then
							ah.WalkSpeed = 16
						end
					end
				end,
			})
			af:AddSlider("ADWalkspeedValue", {
				Text = "WalkSpeed",
				Default = 32,
				Min = 16,
				Max = 140,
				Decimals = 0,
				Callback = function(ag)
					F.ADWalkspeedValue = _tn(ag) or 32
				end,
			})
			af:AddToggle("FlyEnabled", {
				Text = "Fly (WASD + Space/Shift)",
				Default = _F,
				Callback = function(ag)
					F.FlyEnabled = ag
					K("FlyLoop")
					local ah = N()
					if ah then
						ah.PlatformStand = ag
					end
					if ag then
						G.FlyLoop = w.RenderStepped:Connect(function(dt)
							local ai = M()
							local aj = workspace.CurrentCamera
							if not ai or not aj then
								return
							end
							local ak = _V3.zero
							if y:IsKeyDown(Enum.KeyCode.W) then
								ak = ak + aj.CFrame.LookVector
							end
							if y:IsKeyDown(Enum.KeyCode.S) then
								ak = ak - aj.CFrame.LookVector
							end
							if y:IsKeyDown(Enum.KeyCode.A) then
								ak = ak - aj.CFrame.RightVector
							end
							if y:IsKeyDown(Enum.KeyCode.D) then
								ak = ak + aj.CFrame.RightVector
							end
							if y:IsKeyDown(Enum.KeyCode.Space) then
								ak = ak + _vn(0, 1, 0)
							end
							if y:IsKeyDown(Enum.KeyCode.LeftShift) then
								ak = ak - _vn(0, 1, 0)
							end
							if ak.Magnitude > 0 then
								ai.CFrame = ai.CFrame + ak.Unit * F.ADFlySpeed * dt
							end
							ai.AssemblyLinearVelocity = _V3.zero
						end)
					end
				end,
			})
			af:AddSlider("ADFlySpeed", {
				Text = "Fly Speed",
				Default = 60,
				Min = 15,
				Max = 200,
				Decimals = 0,
				Callback = function(ag)
					F.ADFlySpeed = _tn(ag) or 60
				end,
			})
			af:AddToggle("Noclip", {
				Text = "Noclip",
				Description = "Walk through walls",
				Default = _F,
				Callback = function(ag)
					F.Noclip = ag
					K("Noclip")
					if ag then
						G.Noclip = w.Stepped:Connect(function()
							local ah = L()
							if ah then
								for _, ai in _ip(ah:GetDescendants()) do
									if ai:IsA("BasePart") then
										ai.CanCollide = _F
									end
								end
							end
						end)
					end
				end,
			})
			af:AddToggle("FPSBoost", {
				Text = "FPS Boost",
				Description = "Hides leaderboards/shadows and enables game performance mode",
				Default = _F,
				Callback = function(ag)
					F.FPSBoost = ag
					V(ag)
				end,
			})
			af:AddToggle("ADAntiAfk", {
				Text = "Anti-AFK",
				Default = _F,
				Callback = function(ag)
					F.ADAntiAfk = ag
					K("ADAntiAfk")
					if ag and C and C.Idled then
						G.ADAntiAfk = C.Idled:Connect(function()
							J("AntiAfk", function()
								B:CaptureController()
								B:ClickButton2(_v2(0, 0))
							end)
						end)
					end
				end,
			})
			af:AddButton({
				Text = "Rejoin Same Spot",
				Callback = function()
					J("Rejoin", function()
						z:TeleportToPlaceInstance(game.PlaceId, game.JobId, C)
					end)
				end,
			})
			af:AddDropdown("HopTo", {
				Text = "Hop To",
				Values = { "Random", "Smallest", "Lowest Ping" },
				Default = "Random",
				Callback = function(ag)
					F.HopMode = ag
				end,
			})
			af:AddButton({
				Text = "Server Hop",
				Callback = function()
					J("ServerHop", function()
						local ag = F.HopMode == "Smallest" and "Asc" or "Desc"
						local ah = _sf(
							"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
							game.PlaceId,
							ag
						)
						local ok, ai = _pc(game.HttpGet, game, ah)
						if ok and type(ai) == "string" then
							local aj = A:JSONDecode(ai)
							for _, ak in _ip((type(aj) == "table" and aj.data) or {}) do
								if ak.id ~= game.JobId and (ak.playing or 0) < (ak.maxPlayers or 100) then
									z:TeleportToPlaceInstance(game.PlaceId, ak.id, C)
									return
								end
							end
						end
						D:Notify({ Title = "Server Hop", Description = "No other open server found", Time = 4 })
					end)
				end,
			})
		end
		D:OnUnload(function()
			for k in _pr(F) do
				if type(F[k]) == "boolean" then
					F[k] = _F
				end
			end
			for af in _pr(G) do
				K(af)
			end
			V(_F)
			local af = N()
			if af then
				af.WalkSpeed = 16
				af.PlatformStand = _F
			end
		end)
		local S =
			{ Unloaded = _F, Connections = G, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = F }
		local function af(ag, ah)
			if type(F) == "table" and F[ag] ~= nil then
				return F[ag]
			end
			local ai = D and D.Flags or {}
			if ai[ag] ~= nil then
				return ai[ag]
			end
			local aj = D and D.Options and D.Options[ag]
			if type(aj) == "table" and aj.Value ~= nil then
				return aj.Value
			end
			return ah
		end
		local ag = {
			CLEAN_SLUG = E,
			Library = D,
			Window = X,
			Tabs = W,
			S = S,
			safeCall = J,
			getFlag = af,
			Players = e,
			ReplicatedStorage = o,
			RunService = w,
			Lighting = x,
			UserInputService = y,
			TeleportService = z,
			HttpService = A,
			VirtualUser = B,
			LocalPlayer = C,
			State = F,
			Connections = G,
			WarnedTags = H,
			CommCache = I,
			clearConnection = K,
			getCharacter = L,
			getRoot = M,
			getHumanoid = N,
			getServiceSignal = P,
			fireService = Q,
			parseSuffixNumber = R,
			findMyPlot = T,
			startWorkerLoop = U,
			applyFPSBoost = V,
			MainCategory = Y,
			FarmTab = Z,
			UnitsTab = aa,
			TowerTab = ab,
			MiscCategory = ac,
			TradeTab = ad,
			UtilityTab = ae,
		}
		do
			local ah = (function()
				return function(ai)
					local aj = ai.Library
					local ak = ai.Window
					local al = ai.Tabs or {}
					local S = ai.S or {}
					local am = ai.State or {}
					local an = ai.Connections or {}
					local ao = ai.Labels or {}
					local ap = ai.CLEAN_SLUG or "Anime_Dice"
					local aq = ai.safeCall
						or function(ar, fn, ...)
							local ok, as = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:" .. _ts(ap) .. "] " .. _ts(ar) .. ": " .. _ts(as))
							end
							return ok, as
						end
					local ar = ai.getFlag
						or function(as, at)
							if type(am) == "table" and am[as] ~= nil then
								return am[as]
							end
							local au = aj and aj.Flags or {}
							if au[as] ~= nil then
								return au[as]
							end
							local av = aj and aj.Options or {}
							local aw = av[as]
							if type(aw) == "table" and aw.Value ~= nil then
								return aw.Value
							end
							return at
						end
					local as = ai.clearConnection
						or function(at)
							local au = an[at]
							if au then
								if
									_tf(au) == "RBXScriptConnection"
									or (type(au) == "table" and type(au.Disconnect) == "function")
								then
									_pc(function()
										au:Disconnect()
									end)
								end
								an[at] = nil
							end
						end
					local at = ai.parseSuffixNumber
						or function(au)
							local av = _ts(au or ""):lower():gsub("%s+", "")
							local aw, ax = av:match("^([%d%.]+)([a-z]*)$")
							local n = _tn(aw)
							if not n then
								return 0
							end
							local ay = { k = 1e3, m = 1e6, b = 1e9, t = 1e12, qa = 1e15, qi = 1e18 }
							return n * (ay[ax] or 1)
						end
					local au = ai.Players or game:GetService("Players")
					local av = ai.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local aw = ai.RunService or game:GetService("RunService")
					local ax = ai.Lighting or game:GetService("Lighting")
					local ay = ai.UserInputService or game:GetService("UserInputService")
					local az = ai.TeleportService or game:GetService("TeleportService")
					local aA = ai.HttpService or game:GetService("HttpService")
					local aB = ai.VirtualUser or game:GetService("VirtualUser")
					local aC = ai.LocalPlayer or (au and au.LocalPlayer)
					local aD = ai.getCharacter or function(aE)
						local p = aE or aC
						return p and p.Character or nil
					end
					local aE = ai.getRoot
						or function(aF)
							local aG = aD(aF)
							return aG and aG:FindFirstChild("HumanoidRootPart") or nil
						end
					local aF = ai.getHumanoid
						or function(aG)
							local aH = aD(aG)
							return aH and aH:FindFirstChildOfClass("Humanoid") or nil
						end
					local aG = ai.findMyPlot
						or function()
							local aH = workspace:FindFirstChild("Plots")
							local aI = aH and aH:FindFirstChild("Claimed") or aH
							if not aI or not aC then
								return nil
							end
							for _, aJ in _ip(aI:GetChildren()) do
								local aK = aJ:GetAttribute("Owner") or aJ:GetAttribute("UserId")
								if aJ.Name == aC.Name or aK == aC.Name or aK == aC.UserId then
									return aJ
								end
							end
							return nil
						end
					local aH = ai.startWorkerLoop
						or function(aI, aJ, fn)
							as(aI)
							am[aI] = _T
							_tks(function()
								while am[aI] and not (aj and aj.Unloaded) and not S.Unloaded do
									aq("Loop:" .. _ts(aI), fn)
									_tkw(aJ)
								end
							end)
						end
					local aI = ai.applyFPSBoost
						or function(aJ)
							local lb = workspace:FindFirstChild("Leaderboards")
							if lb then
								for _, aK in _ip(lb:GetDescendants()) do
									if aK:IsA("BasePart") then
										aK.LocalTransparencyModifier = aJ and 1 or 0
									elseif aK:IsA("SurfaceGui") or aK:IsA("BillboardGui") then
										aK.Enabled = not aJ
									end
								end
							end
							if ax then
								ax.GlobalShadows = not aJ
							end
						end
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					S.Hooks = S.Hooks or {}
					S.Remotes = S.Remotes or {}
					S.Data = S.Data or {}
					S.Framework = S.Framework or {}
					local aJ = ai.HooksExt or {}
					local aK = ai.RemotesExt or {}
					local aL = ai.DataExt or {}
					local aM = ai.FrameworkExt or {}
					local aN = ai.Exec or {}
					ai.HooksExt = aJ
					ai.Hooks = ai.Hooks or aJ
					ai.RemotesExt = aK
					ai.Remotes = ai.Remotes or aK
					ai.DataExt = aL
					ai.FrameworkExt = aM
					ai.Exec = aN
					local aO
					local aP
					local aQ
					local aR
					local aS
					local aT
					local aU
					local aV
					local aW
					local aX
					local aY
					local aZ
					local a0
					local a1
					do
						aO = function()
							local gg = (type(getgenv) == "function" and getgenv)
								or (type(_G) == "table" and _rg(_G, "getgenv"))
							if type(gg) == "function" then
								local ok, a2 = _pc(gg)
								if ok and type(a2) == "table" then
									return a2
								end
							end
							return type(ai.genv) == "table" and ai.genv or nil
						end
						local a2 = aO()
						aP = function(a3)
							if type(aN) == "table" and _rg(aN, a3) ~= nil then
								return _rg(aN, a3)
							end
							if type(a2) == "table" then
								local gv = _rg(a2, a3)
								if gv ~= nil then
									return gv
								end
							end
							if type(getfenv) == "function" then
								local a4, a5 = _pc(getfenv, 0)
								if a4 and type(a5) == "table" then
									local fv = _rg(a5, a3)
									if fv ~= nil then
										return fv
									end
								end
							end
							if type(_G) == "table" then
								local g = _rg(_G, a3)
								if g ~= nil then
									return g
								end
							end
							return nil
						end
						local function a3(a4)
							if type(debug) == "table" then
								local dv = _rg(debug, a4)
								if dv ~= nil then
									return dv
								end
							end
							return aP(a4)
						end
						local a4 = {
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
						for _, a5 in _ip(a4) do
							if _rg(aN, a5) == nil then
								local a6 = aP(a5)
								if a6 ~= nil then
									aN[a5] = a6
								end
							end
						end
						if _rg(aN, "hookfunction") == nil then
							aN.hookfunction = _rg(aN, "replaceclosure") or _rg(aN, "detourfunction")
						end
						if _rg(aN, "cloneref") == nil then
							aN.cloneref = _rg(aN, "clonereference") or function(a5)
								return a5
							end
						end
						if _rg(aN, "newcclosure") == nil then
							aN.newcclosure = function(fn)
								return fn
							end
						end
						if _rg(aN, "checkcaller") == nil then
							aN.checkcaller = function()
								return _F
							end
						end
						if _rg(aN, "setthreadidentity") == nil then
							aN.setthreadidentity = _rg(aN, "setthreadcontext")
						end
						if _rg(aN, "queue_on_teleport") == nil then
							aN.queue_on_teleport = _rg(aN, "queueonteleport")
						end
						if _rg(aN, "setclipboard") == nil then
							aN.setclipboard = _rg(aN, "toclipboard")
						end
						if _rg(aN, "request") == nil then
							local a5 = _rg(_G, "syn") or (type(a2) == "table" and _rg(a2, "syn"))
							aN.request = (type(a5) == "table" and _rg(a5, "request")) or _rg(aN, "http_request")
						end
						if _rg(aN, "getconstants") == nil then
							aN.getconstants = a3("getconstants")
						end
						if _rg(aN, "getupvalues") == nil then
							aN.getupvalues = a3("getupvalues")
						end
						if _rg(aN, "getinfo") == nil then
							aN.getinfo = a3("getinfo")
						end
						aQ = function(a5)
							if _tf(a5) ~= "Instance" then
								return a5
							end
							local fn = _rg(aN, "cloneref")
							if type(fn) == "function" then
								local ok, a6 = _pc(fn, a5)
								if ok and _tf(a6) == "Instance" then
									return a6
								end
							end
							return a5
						end
						aR = function(a5)
							if not game or type(game.GetService) ~= "function" then
								return nil
							end
							local ok, a6 = _pc(game.GetService, game, a5)
							if ok and a6 ~= nil then
								return aQ(a6)
							end
							return nil
						end
						aS = function()
							if type(os) == "table" and type(os.clock) == "function" then
								return os.clock()
							end
							return tick()
						end
						aT = function(a5, a6, a7)
							task.defer(function()
								_pc(function()
									if aj and type(aj.Notify) == "function" then
										aj:Notify({
											Title = "Anime Dice",
											Description = _ts(a5 or ""),
											Duration = _tn(a6) or 3,
											Time = _tn(a6) or 3,
											Type = a7,
										})
									end
								end)
							end)
						end
						aU = function(a5, a6, a7)
							_pc(function()
								if aj and type(aj.Notify) == "function" then
									aj:Notify({
										Title = "Katalyst",
										Description = _ts(a5 or ""),
										Duration = _tn(a6) or 3,
										Time = _tn(a6) or 3,
										Type = a7,
									})
								end
							end)
						end
						aV = function(a5)
							if not aj or type(a5) ~= "string" or a5 == "" then
								return _F
							end
							local a6 = aj.Options
							local a7 = aj.Toggles
							local a8 = (a6 == nil) or (type(a6) == "table" and a6[a5] == nil)
							local a9 = (not a7) or (type(a7) == "table" and a7[a5] == nil)
							return a8 and a9
						end
						aW = function(a5)
							if a5 ~= nil then
								_tin(S.TempConnections, a5)
							end
							return a5
						end
						aX = function(a5)
							local a6 = _rg(aN, "makefolder")
							local a7 = _rg(aN, "isfolder")
							if type(a6) ~= "function" then
								return _F
							end
							if type(a7) == "function" then
								local a8, a9 = _pc(a7, a5)
								if a8 and a9 then
									return _T
								end
							end
							local a8 = _pc(a6, a5)
							return a8
						end
						aY = function(a5)
							local a6 = _rg(aN, "readfile")
							local a7 = _rg(aN, "isfile")
							if type(a6) ~= "function" then
								return {}
							end
							if type(a7) == "function" then
								local a8, a9 = _pc(a7, a5)
								if not a8 or not a9 then
									return {}
								end
							end
							local a8, a9 = _pc(a6, a5)
							if not a8 or type(a9) ~= "string" or a9 == "" then
								return {}
							end
							if aA and type(aA.JSONDecode) == "function" then
								local a_, ba = _pc(aA.JSONDecode, aA, a9)
								if a_ and type(ba) == "table" then
									return ba
								end
							end
							return {}
						end
						aZ = function(a5, a6)
							local a7 = _rg(aN, "writefile")
							if type(a7) ~= "function" or not aA then
								return _F
							end
							local a8, a9 = _pc(aA.JSONEncode, aA, a6 or {})
							if not a8 or type(a9) ~= "string" then
								return _F
							end
							local a_ = _pc(a7, a5, a9)
							return a_
						end
						a0 = function(a5)
							local a6 = _rg(aN, "request") or _rg(aN, "http_request")
							if type(a6) ~= "function" then
								return _F, "no_request_api"
							end
							local ok, a7 = _pc(a6, a5)
							if not ok then
								return _F, _ts(a7)
							end
							return _T, a7
						end
						a1 = function(a5)
							local a6 = _rg(aN, "setclipboard")
							if type(a6) ~= "function" then
								return _F, "setclipboard not supported."
							end
							local ok, a7 = _pc(a6, _ts(a5 or ""))
							if not ok then
								return _F, _ts(a7)
							end
							return _T, nil
						end
					end
					local a2 = aR("TweenService")
					local a3 = aR("TextService")
					local a4 = aR("LogService")
					local a5 = aR("ScriptContext")
					local a6 = aR("StarterPlayer")
					local a7 = aR("GuiService")
					local a8 = aR("CaptureService")
					local a9 = aR("Stats")
					local a_ = aR("TextChatService")
					local ba = aR("MarketplaceService")
					S.Hooks.Originals = S.Hooks.Originals or {}
					S.Hooks.Installed = S.Hooks.Installed or {}
					S.Hooks.DisabledConnections = S.Hooks.DisabledConnections or {}
					S.Hooks.TrafficLog = S.Hooks.TrafficLog or {}
					S.Hooks.MaxTrafficLog = S.Hooks.MaxTrafficLog or 240
					S.Hooks.SessionStartedAt = S.Hooks.SessionStartedAt or aS()
					S.Hooks.LastRollAt = S.Hooks.LastRollAt or 0
					S.Hooks.LastSellAt = S.Hooks.LastSellAt or 0
					S.Hooks.LastTowerStepAt = S.Hooks.LastTowerStepAt or 0
					S.Hooks.LastTradePacketAt = S.Hooks.LastTradePacketAt or 0
					S.Remotes.Cache = S.Remotes.Cache or {}
					S.Remotes.Wrapped = S.Remotes.Wrapped or {}
					S.Remotes.Modules = S.Remotes.Modules or {}
					S.Remotes.ModuleLoaded = S.Remotes.ModuleLoaded or {}
					S.Remotes.Controllers = S.Remotes.Controllers or {}
					S.Data.TowerWins = S.Data.TowerWins or 0
					S.Data.TowerFloor = S.Data.TowerFloor or 0
					S.Data.TowerSteps = S.Data.TowerSteps or 0
					S.Data.TowerGems = S.Data.TowerGems or 0
					S.Data.TowerTraits = S.Data.TowerTraits or 0
					S.Data.TowerRewards = S.Data.TowerRewards or {}
					S.Data.TradesOpened = S.Data.TradesOpened or 0
					S.Data.TradeSentCount = S.Data.TradeSentCount or 0
					S.Data.ActiveTradePartner = S.Data.ActiveTradePartner or ""
					S.Data.ProtectedTraits = S.Data.ProtectedTraits or { Mythical = _T, Divine = _T, Prodigy = _T }
					S.Data.ProtectedGrades = S.Data.ProtectedGrades or { S = _T, SS = _T, SSS = _T }
					S.Framework.Folder = S.Framework.Folder or ("KatalystHub/" .. ap)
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
					S.Framework.EspObjects = S.Framework.EspObjects or {}
					S.Framework.HopBusy = _F
					S.Framework.LastHopAt = S.Framework.LastHopAt or 0
					S.Framework.LastSmartSellAt = S.Framework.LastSmartSellAt or 0
					S.Framework.LastSmartSellErrAt = S.Framework.LastSmartSellErrAt or 0
					S.Framework.LegacyAcks = S.Framework.LegacyAcks or {}
					S.Framework.SeenLegacyIds = S.Framework.SeenLegacyIds or {}
					S.Framework.TradeBusy = _F
					S.Framework.TowerBusy = _F
					S.Framework.KeybindCapturing = _F
					aX("KatalystHub")
					aX(S.Framework.Folder)
					aX("KatalystHub/assets")
					aX("KatalystHub/assets/fonts")
					do
						local bc = newproxy and newproxy(_F) or {}
						local bd = {
							RollService = { Service = "RollService", Methods = { "SetAutoRoll", "Roll", "HiddenRoll" } },
							PlotService = {
								Service = "PlotService",
								Methods = { "CollectAll", "EquipBest", "LevelUpAll", "Place", "Remove" },
							},
							UpgradeService = { Service = "UpgradeService", Methods = { "BuyUpgrade" } },
							RebirthService = { Service = "RebirthService", Methods = { "Rebirth" } },
							QuestService = { Service = "QuestService", Methods = { "Claim" } },
							SellService = { Service = "SellService", Methods = { "UpdateAutoSell", "SellInventory" } },
							UnitService = { Service = "UnitService", Methods = { "EquipBest", "LevelUp", "LockUnit" } },
							TraitService = { Service = "TraitService", Methods = { "Reroll" } },
							GradeService = { Service = "GradeService", Methods = { "Reroll" } },
							Towers = { Service = "Towers", Methods = { "PlayTower", "CancelTower", "CompleteTowerFloor" } },
							TradeService = {
								Service = "TradeService",
								Methods = {
									"SetTradeRequestsEnabled",
									"TradeEvent",
									"CancelTrade",
									"RequestTrade",
									"AdvanceTrade",
								},
							},
							DiceShopService = { Service = "DiceShopService", Methods = { "BuyDice", "EquipDice" } },
							BoostService = { Service = "BoostService", Methods = { "UsePotion", "UseBoost", "Activate" } },
							SettingsService = { Service = "SettingsService", Methods = { "SetSetting" } },
							MonetizationService = { Service = "MonetizationService", Methods = { "RedeemCode" } },
						}
						local be = {
							DC = { "DataClient", "DC" },
							DiceMod = { "Dice", "DiceMod", "DiceConfig" },
							TowersMod = { "Towers", "TowersMod", "TowerConfig" },
							UnitUtil = { "UnitUtil" },
							TraitsMod = { "Traits", "TraitsMod", "TraitConfig" },
							GradesMod = { "Grades", "GradesMod", "GradeConfig" },
							EntryRegistry = { "EntryRegistry" },
							MonetConfig = { "MonetConfig", "MonetizationConfig" },
							BoostConfig = { "BoostConfig" },
							PlotConfig = { "PlotConfig" },
							QuestConfig = { "QuestConfig", "QuestContents" },
							TradeConfig = { "TradeConfig" },
							UnitController = { "UnitController" },
						}
						local function bf(bg, bh)
							if not bg then
								return nil
							end
							local bi = bg:FindFirstChild(bh, _T)
							if
								bi
								and (
									bi:IsA("RemoteEvent")
									or bi:IsA("RemoteFunction")
									or bi:IsA("UnreliableRemoteEvent")
									or bi:IsA("BindableEvent")
									or bi:IsA("BindableFunction")
								)
							then
								return bi
							end
							for _, bj in _ip({ "RE", "RF", "Events", "Functions", "Signals" }) do
								local bk = bg:FindFirstChild(bj)
								if bk then
									local bl = bk:FindFirstChild(bh)
									if bl then
										return bl
									end
								end
							end
							if bi and not bi:IsA("Folder") and not bi:IsA("ModuleScript") then
								return bi
							end
							return nil
						end
						local function bg(bh, bi, bj)
							if _tf(bh) ~= "Instance" then
								return nil
							end
							for _, bk in _ip(bh:GetDescendants()) do
								if bk.Name == bi then
									local bl = bf(bk, bj)
									if bl then
										return bl
									end
								end
							end
							return nil
						end
						local function bh(bi, bj)
							if type(bi) ~= "string" or type(bj) ~= "string" then
								return nil
							end
							local bk = bi .. "." .. bj
							local bl = S.Remotes.Cache[bk]
							if _tf(bl) == "Instance" and bl.Parent ~= nil then
								return bl
							end
							if
								type(bl) == "table" and (type(bl.Fire) == "function" or type(bl.Invoke) == "function")
							then
								return bl
							end
							if type(ai.getServiceSignal) == "function" then
								local bm, bn = _pc(ai.getServiceSignal, bi, bj)
								if bm and bn ~= nil then
									S.Remotes.Cache[bk] = bn
									return bn
								end
							end
							if av then
								for _, bm in _ip({
									"Packages",
									"Remotes",
									"Events",
									"Network",
									"Services",
									"Shared",
									"Modules",
								}) do
									local bn = av:FindFirstChild(bm)
									if bn then
										local bo = bg(bn, bi, bj)
										if bo then
											S.Remotes.Cache[bk] = bo
											return bo
										end
									end
								end
								local bm = bg(av, bi, bj)
								if bm then
									S.Remotes.Cache[bk] = bm
									return bm
								end
							end
							local bm = S.Remotes.Controllers[bi]
							if type(bm) == "table" then
								local bn = bm[bj]
								if bn ~= nil then
									S.Remotes.Cache[bk] = bn
									return bn
								end
							end
							return nil
						end
						local function bi()
							if
								S.Remotes.BuyUpgrade
								and (_tf(S.Remotes.BuyUpgrade) ~= "Instance" or S.Remotes.BuyUpgrade.Parent)
							then
								return S.Remotes.BuyUpgrade
							end
							local ok, bj = _pc(bh, "UpgradeService", "BuyUpgrade")
							if ok and bj then
								S.Remotes.BuyUpgrade = bj
								return bj
							end
							return nil
						end
						local function bj(bk, bl, ...)
							local bm = bh(bk, bl)
							if not bm then
								return _F, "remote_missing"
							end
							if _tf(bm) == "Instance" then
								if bm:IsA("RemoteEvent") then
									local bn = table.pack(...)
									local ok, bo = aq("Rem:" .. bk .. "." .. bl, function()
										bm:FireServer(table.unpack(bn, 1, bn.n))
									end)
									return ok, bo
								elseif bm:IsA("RemoteFunction") then
									local bn = table.pack(...)
									local ok, bo = aq("RemFn:" .. bk .. "." .. bl, function()
										return bm:InvokeServer(table.unpack(bn, 1, bn.n))
									end)
									return ok, bo
								elseif bm:IsA("BindableEvent") then
									local bn = table.pack(...)
									local ok, bo = aq("Bind:" .. bk .. "." .. bl, function()
										bm:Fire(table.unpack(bn, 1, bn.n))
									end)
									return ok, bo
								end
							elseif type(bm) == "table" then
								if type(bm.Fire) == "function" then
									local bn = table.pack(...)
									local ok, bo = aq("Sig:" .. bk .. "." .. bl, function()
										return bm:Fire(table.unpack(bn, 1, bn.n))
									end)
									return ok, bo
								elseif type(bm.Invoke) == "function" then
									local bn = table.pack(...)
									local ok, bo = aq("SigInv:" .. bk .. "." .. bl, function()
										return bm:Invoke(table.unpack(bn, 1, bn.n))
									end)
									return ok, bo
								end
							elseif type(bm) == "function" then
								local bn = table.pack(...)
								local ok, bo = aq("Fn:" .. bk .. "." .. bl, function()
									return bm(table.unpack(bn, 1, bn.n))
								end)
								return ok, bo
							end
							return _F, "unsupported_signal"
						end
						local function bk(bl, bm, ...)
							local bn = bh(bl, bm)
							if not bn then
								return _F, nil
							end
							local bo = table.pack(...)
							if _tf(bn) == "Instance" and bn:IsA("RemoteFunction") then
								return aq("Invoke:" .. bl .. "." .. bm, function()
									return bn:InvokeServer(table.unpack(bo, 1, bo.n))
								end)
							elseif type(bn) == "table" and type(bn.Invoke) == "function" then
								return aq("InvokeTbl:" .. bl .. "." .. bm, function()
									return bn:Invoke(table.unpack(bo, 1, bo.n))
								end)
							elseif _tf(bn) == "Instance" and bn:IsA("RemoteEvent") then
								local ok = aq("FireInv:" .. bl .. "." .. bm, function()
									bn:FireServer(table.unpack(bo, 1, bo.n))
								end)
								return ok, nil
							end
							return bj(bl, bm, table.unpack(bo, 1, bo.n))
						end
						local function bl(bm, bn)
							if type(bm) == "string" and type(bn) == "function" then
								S.Remotes.Modules[bm] = bn
								S.Remotes.ModuleLoaded[bm] = nil
								return _T
							end
							return _F
						end
						local function bm(bn, bo)
							if type(bn) == "string" and bo ~= nil then
								S.Remotes.ModuleLoaded[bn] = bo
								return _T
							end
							return _F
						end
						local function bn(bo)
							if not av then
								return nil
							end
							local bp = be[bo] or { bo }
							local bq = {
								av:FindFirstChild("Modules"),
								av:FindFirstChild("Shared"),
								av:FindFirstChild("Config"),
								av:FindFirstChild("Configs"),
								av:FindFirstChild("Controllers"),
								av:FindFirstChild("Client"),
								av,
							}
							for _, br in _ip(bp) do
								for _, bs in _ip(bq) do
									if _tf(bs) == "Instance" then
										local bt = bs:FindFirstChild(br, _T)
										if bt and bt:IsA("ModuleScript") then
											return bt
										end
									end
								end
							end
							return nil
						end
						local function bo(bp)
							local bq = S.Remotes.ModuleLoaded[bp]
							if bq ~= nil then
								if bq == bc then
									return nil
								end
								return bq
							end
							local br = S.Remotes.Modules[bp]
							if type(br) == "function" then
								S.Remotes.ModuleLoaded[bp] = bc
								local ok, bs = _pc(br, bo, S.Remotes.ModuleLoaded, S.Remotes.Modules)
								if ok then
									S.Remotes.ModuleLoaded[bp] = bs ~= nil and bs or _F
									return bs
								end
								S.Remotes.ModuleLoaded[bp] = nil
								return nil
							end
							local bs = bn(bp)
							if bs then
								S.Remotes.ModuleLoaded[bp] = bc
								local bt = _rg(aN, "require") or _rg(_G, "require") or require
								local ok, bu = _pc(bt, bs)
								if ok and bu ~= nil then
									S.Remotes.ModuleLoaded[bp] = bu
									return bu
								end
								S.Remotes.ModuleLoaded[bp] = nil
							end
							return nil
						end
						local function bp(bq)
							local br = aE(aC)
							if not br or _tf(bq) ~= "Instance" then
								return _F
							end
							local bs = _rg(aN, "firetouchinterest")
							if type(bs) ~= "function" then
								return _F
							end
							local bt = bq:IsA("BasePart") and bq or bq:FindFirstChildWhichIsA("BasePart", _T)
							if not bt then
								return _F
							end
							local ok = _pc(bs, br, bt, 0)
							_tkw()
							_pc(bs, br, bt, 1)
							return ok
						end
						local function bq(br)
							if _tf(br) ~= "Instance" then
								return _F
							end
							local bs = _rg(aN, "fireproximityprompt")
							if type(bs) ~= "function" then
								return _F
							end
							local bt = br:IsA("ProximityPrompt") and br
								or br:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not bt then
								return _F
							end
							local ok = _pc(bs, bt)
							return ok
						end
						local function br(bs)
							if _tf(bs) ~= "Instance" then
								return _F
							end
							local bt = _rg(aN, "fireclickdetector")
							if type(bt) ~= "function" then
								return _F
							end
							local bu = bs:IsA("ClickDetector") and bs or bs:FindFirstChildWhichIsA("ClickDetector", _T)
							if not bu then
								return _F
							end
							local ok = _pc(bt, bu)
							return ok
						end
						local function bs(bt)
							local bu
							if _tf(bt) == "Instance" then
								bu = bt
							elseif type(bt) == "function" then
								local bv, bw = _pc(bt)
								if bv then
									bu = bw
								end
							end
							if _tf(bu) ~= "Instance" then
								return _F
							end
							local bv = _rg(aN, "getconnections")
							if type(bv) ~= "function" then
								return _F
							end
							local bw, bx = _pc(bv, bu.Activated)
							if not bw or type(bx) ~= "table" then
								return _F
							end
							local by = _F
							for _, bz in _ip(bx) do
								if bz then
									local bA = _pc(function()
										if type(bz.Fire) == "function" then
											bz:Fire()
										elseif type(bz.Function) == "function" then
											bz.Function()
										end
									end)
									if bA then
										by = _T
									end
								end
							end
							if by then
								_tkw(0.7)
							end
							return by
						end
						local function bt(bu)
							return bj("RollService", "SetAutoRoll", bu == _T)
						end
						local function bu()
							local bv = aG()
							if bv then
								for _, bw in _ip(bv:GetDescendants()) do
									if bw:IsA("TouchTransmitter") and bw.Parent and bw.Parent:IsA("BasePart") then
										bp(bw.Parent)
									end
								end
							end
							return bj("PlotService", "CollectAll")
						end
						local function bv(bw)
							local bx = bi()
							if bx then
								if _tf(bx) == "Instance" and bx:IsA("RemoteEvent") then
									local ok = aq("BuyUpgrade", bx.FireServer, bx, bw)
									return ok
								elseif _tf(bx) == "Instance" and bx:IsA("RemoteFunction") then
									return aq("BuyUpgradeFn", bx.InvokeServer, bx, bw)
								elseif type(bx) == "table" and type(bx.Fire) == "function" then
									return aq("BuyUpgradeSig", bx.Fire, bx, bw)
								end
							end
							return bj("UpgradeService", "BuyUpgrade", bw)
						end
						local function bw()
							return bj("RebirthService", "Rebirth")
						end
						local function bx()
							return bj("QuestService", "Claim")
						end
						local function by(bz)
							local bA = type(bz) == "number" and bz or at(bz)
							return bj("SellService", "UpdateAutoSell", bA)
						end
						local function bz(bA)
							local bB = type(bA) == "number" and bA or at(bA)
							return bj("SellService", "SellInventory", bB)
						end
						local function bA()
							local bB = bj("UnitService", "EquipBest")
							local bC = bj("PlotService", "EquipBest")
							return bB or bC
						end
						local function bB(bC)
							return bj("PlotService", "LevelUpAll", _tn(bC) or 100)
						end
						local function bC(bD, bE, bF)
							if bF ~= nil then
								return bj("TraitService", "Reroll", bD, bE == _T, bF)
							end
							return bj("TraitService", "Reroll", bD, bE == _T)
						end
						local function bD(bE, bF)
							if bF ~= nil then
								return bj("GradeService", "Reroll", bE == _T, bF)
							end
							return bj("GradeService", "Reroll", bE == _T)
						end
						local function bE(bF)
							return bj("Towers", "PlayTower", _ts(bF or ar("SelectedTower", "Infinity Tower")))
						end
						local function bF()
							return bj("Towers", "CancelTower")
						end
						local function bG(bH)
							if bH ~= nil then
								return bj("Towers", "CompleteTowerFloor", bH)
							end
							return bj("Towers", "CompleteTowerFloor")
						end
						local function bH(bI)
							return bj("TradeService", "SetTradeRequestsEnabled", bI == _T)
						end
						local function bI(bJ, bK)
							if bK ~= nil then
								return bj("TradeService", "TradeEvent", bJ, bK)
							end
							return bj("TradeService", "TradeEvent", bJ)
						end
						local function bJ()
							return bj("TradeService", "CancelTrade")
						end
						local function bK(bL)
							return bj("TradeService", "RequestTrade", bL)
						end
						local function bL(bM)
							if bM ~= nil then
								return bj("TradeService", "AdvanceTrade", bM)
							end
							return bj("TradeService", "AdvanceTrade")
						end
						local function bM(bN)
							return bj("DiceShopService", "BuyDice", bN)
						end
						local function bN(bO)
							return bj("DiceShopService", "EquipDice", bO)
						end
						local function bO(bP)
							local bQ, bR = bj("MonetizationService", "RedeemCode", bP)
							if bQ then
								return bQ, bR
							end
							return bj("CodeService", "RedeemCode", bP)
						end
						local function bP(bQ)
							local bR = bj("BoostService", "UsePotion", bQ)
							if bR then
								return _T
							end
							local bS = bj("BoostService", "UseBoost", bQ)
							if bS then
								return _T
							end
							return bj("InventoryService", "UsePotion", bQ)
						end
						local function bQ(bR, bS)
							return bj("SettingsService", "SetSetting", bR, bS)
						end
						aK.Catalog = bd
						aK.KnownModulePaths = be
						aK.ResolveSignal = bh
						aK.GetBuyUpgradeSignal = bi
						aK.Fire = bj
						aK.Invoke = bk
						aK.RegisterModule = bl
						aK.RegisterModuleValue = bm
						aK.RequireModule = bo
						aK.FireTouch = bp
						aK.FirePrompt = bq
						aK.FireClick = br
						aK.TriggerButtonConnections = bs
						aK.SetAutoRoll = bt
						aK.CollectAllMoney = bu
						aK.BuyUpgrade = bv
						aK.Rebirth = bw
						aK.ClaimQuests = bx
						aK.UpdateAutoSell = by
						aK.SellInventory = bz
						aK.EquipBestUnits = bA
						aK.LevelUpAll = bB
						aK.TraitReroll = bC
						aK.GradeReroll = bD
						aK.PlayTower = bE
						aK.CancelTower = bF
						aK.CompleteTowerFloor = bG
						aK.SetTradeRequestsEnabled = bH
						aK.TradeEvent = bI
						aK.CancelTrade = bJ
						aK.RequestTrade = bK
						aK.AdvanceTrade = bL
						aK.BuyDice = bM
						aK.EquipDice = bN
						aK.RedeemCode = bO
						aK.UsePotion = bP
						aK.SetGameSetting = bQ
					end
					do
						local function bc(fn, bd, ...)
							if type(fn) ~= "function" then
								return _F, "invalid callback"
							end
							local be = table.pack(...)
							local ok, bf = _xp(function()
								return fn(table.unpack(be, 1, be.n))
							end, function(bg)
								return _ts(bg)
							end)
							if not ok then
								local bg = _ts(bf)
								if not bg:find("zero script stopped", 1, _T) then
									if type(bd) == "function" then
										_pc(bd, bg)
									end
								end
							end
							return ok, bf
						end
						local function bd()
							local be = _rg(aN, "getgc")
							if type(be) ~= "function" then
								return 0
							end
							local ok, bf = _pc(be, _T)
							if not ok or type(bf) ~= "table" then
								return 0
							end
							local bg = 0
							for _, bh in _ip(bf) do
								if type(bh) == "table" and bh ~= am and bh ~= S and bh ~= S.Hooks and bh ~= S.Data then
									local bi, bj = _pc(rawget, bh, "reexec")
									local bk, bl = _pc(rawget, bh, "sellThreshold")
									local bm, bn = _pc(rawget, bh, "autoRoll")
									if bi and bj ~= nil and bk and bl ~= nil and bm and bn ~= nil then
										for k, v in _pr(bh) do
											if type(v) == "boolean" then
												_pc(rawset, bh, k, _F)
											end
										end
										bg += 1
									end
								end
							end
							return bg
						end
						local function be()
							local bf = _rg(aN, "getconnections")
							if type(bf) ~= "function" or not a5 then
								return 0
							end
							local bg = 0
							_pc(function()
								local bh = a5.Error
								if not bh then
									return
								end
								local bi = bf(bh)
								if type(bi) ~= "table" then
									return
								end
								for _, bj in _ip(bi) do
									if bj then
										local bk = _pc(function()
											if type(bj.Disable) == "function" then
												bj:Disable()
											elseif type(bj.Disconnect) == "function" then
												bj:Disconnect()
											end
										end)
										if bk then
											bg += 1
											_tin(S.Hooks.DisabledConnections, bj)
										end
									end
								end
							end)
							return bg
						end
						local function bf()
							for _, bg in _ip(S.Hooks.DisabledConnections) do
								_pc(function()
									if bg and type(bg.Enable) == "function" then
										bg:Enable()
									end
								end)
							end
							table.clear(S.Hooks.DisabledConnections)
						end
						local function bg(bh, bi)
							if S.Hooks.Installed.LogWatcher then
								return S.Hooks.LogConn
							end
							if not a4 or not a4.MessageOut then
								return nil
							end
							S.Hooks.Installed.LogWatcher = _T
							local bj = _ts(bh or "Zero")
							local bk = a4.MessageOut:Connect(function(bl, bm)
								if S.Unloaded then
									return
								end
								if bm == Enum.MessageType.MessageError then
									local bn = _ts(bl or "")
									if bn:find(bj, 1, _T) and not bn:find("zero script stopped", 1, _T) then
										if type(bi) == "function" then
											_pc(bi, bn)
										end
									end
								end
							end)
							S.Hooks.LogConn = aW(bk)
							return bk
						end
						local function bh()
							if S.Hooks.Installed.GuiServiceGuard then
								return _T
							end
							if not a7 then
								return _F
							end
							S.Hooks.Installed.GuiServiceGuard = _T
							_pc(function()
								if a7.ErrorMessageChanged then
									local bi = a7.ErrorMessageChanged:Connect(function()
										if S.Unloaded then
											return
										end
										local bj, bk = _pc(function()
											return a7:GetErrorCode()
										end)
										if bj and bk ~= nil and bk ~= Enum.ConnectionError.OK then
											S.Hooks.LastGuiErrorCode = _ts(bk)
										end
									end)
									S.Hooks.GuiErrorConn = aW(bi)
								end
							end)
							return _T
						end
						local function bi(bj)
							if type(bj) == "function" then
								S.Hooks.OnChattedCallback = bj
							end
							if S.Hooks.Installed.Chatted then
								return S.Hooks.ChattedConn
							end
							if not aC or not aC.Chatted then
								return nil
							end
							S.Hooks.Installed.Chatted = _T
							local bk = aC.Chatted:Connect(function(bl)
								if S.Unloaded then
									return
								end
								S.Hooks.LastChattedAt = aS()
								S.Hooks.LastChattedMsg = _ts(bl or "")
								if type(S.Hooks.OnChattedCallback) == "function" then
									aq("ChattedCallback", S.Hooks.OnChattedCallback, bl)
								end
							end)
							S.Hooks.ChattedConn = aW(bk)
							return bk
						end
						local function bj(bk, bl, bm)
							local bn = S.Hooks.TrafficLog
							bn[#bn + 1] = { t = aS(), remote = _ts(bk), method = _ts(bl), argc = bm and bm.n or 0 }
							local bo = _tn(S.Hooks.MaxTrafficLog) or 240
							while #bn > bo do
								_trm(bn, 1)
							end
						end
						local function bk()
							return S.Hooks.TrafficLog
						end
						local function bl()
							if S.Hooks.Installed.Namecall or am.HookInstalled then
								am.HookInstalled = _T
								return _T
							end
							local bm = _rg(aN, "hookmetamethod")
							local bn = _rg(aN, "getnamecallmethod")
							local bo = _rg(aN, "newcclosure")
							local bp = _rg(aN, "checkcaller")
							if type(bm) ~= "function" or type(bn) ~= "function" then
								return _F
							end
							am.HookInstalled = _T
							S.Hooks.Installed.Namecall = _T
							local ok = aq("InstallNamecallHooks", function()
								local bq
								local br = bo(function(self, ...)
									local bs = _ts(bn() or "")
									local bt = ar("AntiKick", _F)
									if bt and not S.Unloaded and not (aj and aj.Unloaded) then
										if self == aC and not bp() and bs:lower() == "kick" then
											local bu = _sl(1, ...)
											local bv = (bu ~= nil and _ts(bu) ~= "") and _ts(bu)
												or "Kicked (no reason given)"
											S.Hooks.LastBlockedKick = bv
											aU("Blocked a kick: " .. bv, 3, "Info")
											return nil
										end
									end
									if not S.Unloaded and _tf(self) == "Instance" then
										if
											(bs == "FireServer" or bs == "InvokeServer")
											and (self:IsA("RemoteEvent") or self:IsA("RemoteFunction"))
										then
											local bu = table.pack(...)
											bj(self.Name, bs, bu)
											local bv = self.Name:lower()
											if bv:find("roll") then
												S.Hooks.LastRollAt = aS()
											elseif bv:find("sell") then
												S.Hooks.LastSellAt = aS()
											elseif bv:find("tower") then
												S.Hooks.LastTowerStepAt = aS()
											elseif bv:find("trade") then
												S.Hooks.LastTradePacketAt = aS()
											end
										end
									end
									return bq(self, ...)
								end)
								bq = bm(game, "__namecall", br)
								S.Hooks.Originals.Namecall = bq
							end)
							return ok
						end
						local function bm()
							if S.Hooks.Installed.RequireHook then
								return _T
							end
							local bn = _rg(aN, "hookfunction")
							local bo = _rg(aN, "newcclosure")
							local bp = _rg(aN, "require") or _rg(_G, "require")
							if type(bn) ~= "function" or type(bp) ~= "function" then
								return _F
							end
							S.Hooks.Installed.RequireHook = _T
							local ok = aq("InstallRequireHook", function()
								local bq
								bq = bn(
									bp,
									bo(function(br, ...)
										local bs = bq(br, ...)
										if
											not S.Unloaded
											and _tf(br) == "Instance"
											and br:IsA("ModuleScript")
											and type(bs) == "table"
										then
											local bt = br.Name
											if
												aK.KnownModulePaths[bt]
												or bt:find("Mod")
												or bt:find("Config")
												or bt:find("Util")
											then
												S.Remotes.ModuleLoaded[bt] = bs
											end
										end
										return bs
									end)
								)
								S.Hooks.Originals.Require = bq
							end)
							return ok
						end
						local function bn()
							local bo = { Controllers = {}, Modules = {}, Configs = {} }
							local bp = _rg(aN, "getgc")
							if type(bp) ~= "function" then
								return bo
							end
							local ok, bq = _pc(bp, _T)
							if not ok or type(bq) ~= "table" then
								return bo
							end
							for _, br in _ip(bq) do
								if type(br) == "table" then
									local bs, bt = _pc(rawget, br, "Name")
									if bs and type(bt) == "string" then
										if bt == "UnitController" or bt:find("Service") or bt:find("Controller") then
											bo.Controllers[bt] = br
											S.Remotes.Controllers[bt] = br
										end
									end
									local bu, bv = _pc(rawget, br, "OwnedDice")
									local bw, bx = _pc(rawget, br, "RedeemedCodes")
									if bu and type(bv) == "function" and bw and type(bx) == "function" then
										bo.Modules.DC = br
										S.Data.DC = br
										aK.RegisterModuleValue("DC", br)
									end
									local by, bz = _pc(rawget, br, "GetLevelPrice")
									if by and type(bz) == "function" then
										bo.Modules.UnitUtil = br
										S.Data.UnitUtil = br
										aK.RegisterModuleValue("UnitUtil", br)
									end
									local bA, bB = _pc(rawget, br, "getEntryConfig")
									if bA and type(bB) == "function" then
										bo.Modules.EntryRegistry = br
										S.Data.EntryRegistry = br
										aK.RegisterModuleValue("EntryRegistry", br)
									end
									local bC, bD = _pc(rawget, br, "GetAll")
									local bE, bF = _pc(rawget, br, "Get")
									if bC and type(bD) == "function" and bE and type(bF) == "function" then
										local bG, bH = _pc(bD)
										if bG and type(bH) == "table" then
											if _rg(bH, "Infinity Tower") ~= nil then
												bo.Modules.TowersMod = br
												S.Data.TowersMod = br
												aK.RegisterModuleValue("TowersMod", br)
											elseif _rg(bH, "Basic Dice") ~= nil or _rg(bH, "Starter Dice") ~= nil then
												bo.Modules.DiceMod = br
												S.Data.DiceMod = br
												aK.RegisterModuleValue("DiceMod", br)
											end
										end
									end
									local bG, bH = _pc(rawget, br, "Codes")
									if bG and type(bH) == "table" and next(bH) ~= nil then
										local bI = _sl(2, next(bH))
										if type(bI) == "table" or type(bI) == "string" then
											bo.Configs.MonetConfig = br
											S.Data.MonetConfig = br
											aK.RegisterModuleValue("MonetConfig", br)
										end
									end
								end
							end
							return bo
						end
						local function bo()
							if S.Hooks.Installed.GuiListeners then
								return _T
							end
							if not aC then
								return _F
							end
							S.Hooks.Installed.GuiListeners = _T
							local bp = aC:FindFirstChild("PlayerGui")
							if not bp then
								return _F
							end
							local bq = bp.DescendantAdded:Connect(function(br)
								if S.Unloaded or _tf(br) ~= "Instance" then
									return
								end
								if br:IsA("ScreenGui") and (br.Name == "RollGui" or br.Name == "ProductDisplay") then
									if ar("ADAutoHideRolls", _F) then
										_pc(function()
											br.Enabled = _F
										end)
									end
								elseif br:IsA("TextLabel") and br.Name == "PlayerName" then
									task.defer(function()
										if S.Unloaded or not br.Parent then
											return
										end
										local bs = _ts(br.Text or "")
										if bs ~= "" and bs ~= aC.Name and bs ~= aC.DisplayName then
											S.Data.ActiveTradePartner = bs
										end
									end)
								end
							end)
							S.Hooks.GuiListenerConn = aW(bq)
							return _T
						end
						local function bp()
							S.Unloaded = _T
							if type(am) == "table" then
								for k, v in _pr(am) do
									if type(v) == "boolean" then
										am[k] = _F
									end
								end
							end
							for bq in _pr(an) do
								as(bq)
							end
							for _, bq in _ip(S.TempConnections) do
								_pc(function()
									if bq and type(bq.Disconnect) == "function" then
										bq:Disconnect()
									end
								end)
							end
							table.clear(S.TempConnections)
							bf()
							if type(aM.Toolkit) == "table" and type(aM.Toolkit.cleanup) == "function" then
								_pc(aM.Toolkit.cleanup)
							end
							local bq = aF(aC)
							if bq then
								_pc(function()
									bq.WalkSpeed = am.OrigWalkSpeed or 16
									bq.PlatformStand = _F
								end)
								am.OrigWalkSpeed = nil
							end
							local br = aE(aC)
							if br and S.Framework.FreezeActive then
								_pc(function()
									br.Anchored = _F
								end)
							end
							S.Framework.FreezeActive = _F
							if
								S.Framework.DimGui
								and _tf(S.Framework.DimGui) == "Instance"
								and S.Framework.DimGui.Parent
							then
								_pc(function()
									S.Framework.DimGui:Destroy()
								end)
								S.Framework.DimGui = nil
							end
						end
						aJ.RunProtected = bc
						aJ.CleanupPreviousScriptState = bd
						aJ.DisableErrorConnections = be
						aJ.RestoreErrorConnections = bf
						aJ.InstallLogWatcher = bg
						aJ.InstallGuiServiceGuard = bh
						aJ.InstallChattedHook = bi
						aJ.RecordRemoteTraffic = bj
						aJ.GetTrafficLog = bk
						aJ.InstallNamecallHooks = bl
						aJ.InstallRequireHook = bm
						aJ.ScanGCForAnimeDiceSystems = bn
						aJ.InstallRollAndTowerListeners = bo
						aJ.UnloadAllHooks = bp
					end
					do
						local function bc()
							if type(S.Data.DC) == "table" then
								return S.Data.DC
							end
							local dc = aK.RequireModule("DC")
							if type(dc) == "table" then
								S.Data.DC = dc
							end
							return dc
						end
						local function bd()
							if type(S.Data.DiceMod) == "table" then
								return S.Data.DiceMod
							end
							local be = aK.RequireModule("DiceMod")
							if type(be) == "table" then
								S.Data.DiceMod = be
							end
							return be
						end
						local function be()
							if type(S.Data.TowersMod) == "table" then
								return S.Data.TowersMod
							end
							local bf = aK.RequireModule("TowersMod")
							if type(bf) == "table" then
								S.Data.TowersMod = bf
							end
							return bf
						end
						local function bf()
							if type(S.Data.UnitUtil) == "table" then
								return S.Data.UnitUtil
							end
							local bg = aK.RequireModule("UnitUtil")
							if type(bg) == "table" then
								S.Data.UnitUtil = bg
							end
							return bg
						end
						local function bg()
							if type(S.Data.EntryRegistry) == "table" then
								return S.Data.EntryRegistry
							end
							local bh = aK.RequireModule("EntryRegistry")
							if type(bh) == "table" then
								S.Data.EntryRegistry = bh
							end
							return bh
						end
						local function bh(bi)
							local p = bi or aC
							if _tf(p) ~= "Instance" then
								return 0
							end
							local bj = p:FindFirstChild("leaderstats")
							if not bj then
								return 0
							end
							local bk = bj:FindFirstChild("Rolls")
							if bk then
								local bl, bm = _pc(function()
									return bk.Value
								end)
								if bl then
									return _tn(bm) or at(bm)
								end
							end
							return 0
						end
						local function bi(bj)
							if not aC then
								return 0
							end
							local bk = aC:FindFirstChild("leaderstats")
							if bk then
								for _, bl in _ip(bj) do
									local bm = bk:FindFirstChild(bl)
									if bm then
										local bn, bo = _pc(function()
											return bm.Value
										end)
										if bn then
											if type(bo) == "number" then
												return bo
											end
											local bp = at(bo)
											if bp > 0 then
												return bp
											end
										end
									end
								end
							end
							for _, bl in _ip(bj) do
								local bm = aC:GetAttribute(bl)
								if type(bm) == "number" then
									return bm
								elseif type(bm) == "string" then
									local bn = at(bm)
									if bn > 0 then
										return bn
									end
								end
							end
							local dc = bc()
							if type(dc) == "table" then
								for _, bl in _ip(bj) do
									local fn = dc[bl]
									if type(fn) == "function" then
										local bm, bn = _pc(fn)
										if bm and type(bn) == "number" then
											return bn
										end
									end
								end
							end
							return 0
						end
						local function bj()
							local bk = bi({ "Money", "Cash", "Coins", "Yen" })
							local bl = bi({ "Gems", "Gem", "Diamonds" })
							local bm = bi({ "Rebirths", "Rebirth" })
							local bn = bi({ "Trait Reroll", "TraitRerolls", "Rerolls" })
							return { money = bk, gems = bl, rebirths = bm, traitRerolls = bn, rolls = bh(aC) }
						end
						local function bk(bl)
							local bm = bg()
							if type(bm) == "table" and type(bm.getEntryConfig) == "function" then
								local ok, bn = _pc(bm.getEntryConfig, bl)
								if ok and type(bn) == "table" then
									return bn
								end
							end
							return nil
						end
						local function bl(bm)
							if type(bm) ~= "table" then
								return 0
							end
							local id = bm.id or bm.name or bm.unitId
							local bn = bk(id)
							if not bn or bn.kind ~= "Unit" then
								return 0
							end
							local bo = bf()
							if type(bo) == "table" then
								local fn = bo.GetUnitIncome or bo.GetIncome or bo.GetMoneyPerSecond or bo.GetValue
								if type(fn) == "function" then
									local bp, bq = _pc(fn, bm.name or id, bm)
									if bp and _tn(bq) then
										return _tn(bq)
									end
								end
							end
							return _tn(bm.moneyPerSec or bm.income or bm.value or bn.moneyPerSec or bn.value or 0) or 0
						end
						local function bm(bn, bo, bp)
							local bq = bf()
							if type(bq) ~= "table" or type(bq.GetLevelPrice) ~= "function" then
								return nil
							end
							local ok, br = _pc(bq.GetLevelPrice, bn, { level = _tn(bo) or 1, mutation = bp })
							if ok then
								return _tn(br)
							end
							return nil
						end
						local function bn(bo)
							local bp = bk(bo)
							return type(bp) == "table" and bp.kind == "Boost"
						end
						local function bo(bp, bq, br)
							if type(bp) ~= "table" or type(br) ~= "table" then
								return _F
							end
							local bs = 0
							if bq ~= nil and type(bp[bq]) == "table" then
								bs = _tn(bp[bq].order) or 0
							end
							for k, bt in _pr(br) do
								if bt then
									local bu = bp[k]
									if type(bu) == "table" and bu.order and bs < (_tn(bu.order) or 0) then
										return _T
									end
								end
							end
							return _F
						end
						local function bp(bq)
							local br = {}
							if type(bq) ~= "table" then
								return br
							end
							for k in _pr(bq) do
								_tin(br, _ts(k))
							end
							table.sort(br)
							return br
						end
						local function bq(br, bs)
							local bt = {}
							if type(br) ~= "table" then
								return bt
							end
							for k, v in _pr(br) do
								local bu = (type(k) == "number") and v or k
								local bv = (type(k) == "number") or (v == _T)
								if bv and bu ~= nil then
									local bw = (type(bs) == "table" and bs[bu]) or bu
									_tin(bt, bw)
								end
							end
							return bt
						end
						local function br()
							local bs = be()
							local bt = {}
							if type(bs) ~= "table" or type(bs.GetAll) ~= "function" then
								return bt
							end
							local bu, bv = _pc(bs.GetAll)
							if not bu or type(bv) ~= "table" then
								return bt
							end
							for bw, bx in _pr(bv) do
								if bw ~= "Infinity Tower" then
									local by = bx
									if type(bs.Get) == "function" then
										local bz, bA = _pc(bs.Get, bw)
										if bz and type(bA) == "table" then
											by = bA
										end
									end
									if type(by) == "table" and by.order then
										_tin(bt, { name = bw, ref = by, order = _tn(by.order) or 0 })
									end
								end
							end
							table.sort(bt, function(a, b)
								return a.order < b.order
							end)
							return bt
						end
						local function bs(bt)
							local bu = {}
							if type(bt) ~= "table" then
								return bu
							end
							local bv = bt.drops or {}
							for _, bw in _ip(bv) do
								if type(bw) == "table" and _tn(bw.minFloor) then
									_tin(bu, _tn(bw.minFloor))
								end
							end
							table.sort(bu)
							return bu
						end
						local function bt(bu)
							if type(bu) ~= "table" then
								return
							end
							for k, bv in _pr(bu) do
								local bw = _tn(bv) or 0
								S.Data.TowerRewards[k] = (S.Data.TowerRewards[k] or 0) + bw
								if k == "Gems" then
									S.Data.TowerGems = (S.Data.TowerGems or 0) + bw
								elseif k == "Trait Reroll" then
									S.Data.TowerTraits = (S.Data.TowerTraits or 0) + bw
								end
							end
						end
						local function bu()
							local dc = bc()
							if type(dc) == "table" and type(dc.RedeemedCodes) == "function" then
								local ok, bv = _pc(dc.RedeemedCodes)
								if ok and type(bv) == "table" then
									return bv
								end
							end
							return {}
						end
						local function bv()
							local bw = aK.RequireModule("MonetConfig")
							local bx = bu()
							local by = {}
							if type(bw) == "table" and type(bw.Codes) == "table" then
								for bz, bA in _pr(bw.Codes) do
									local bB = type(bA) == "table" and (bA.code or bz) or bz
									if type(bB) == "string" and bB ~= "" and bx[bB] ~= _T then
										_tin(by, bB)
									end
								end
							end
							table.sort(by)
							return by
						end
						local function bw()
							local dc = bc()
							local bx = bd()
							local by = {}
							local bz = nil
							if type(dc) == "table" then
								if type(dc.OwnedDice) == "function" then
									local bA, bB = _pc(dc.OwnedDice)
									if bA and type(bB) == "table" then
										by = bB
									end
								end
								if type(dc.Dice) == "function" then
									local bA, bB = _pc(dc.Dice)
									if bA then
										bz = bB
									end
								end
							end
							local bA = {}
							if type(bx) == "table" and type(bx.GetAll) == "function" then
								local bB, bC = _pc(bx.GetAll)
								if bB and type(bC) == "table" then
									bA = bC
								end
							end
							return { owned = by, equipped = bz, catalog = bA }
						end
						local function bx()
							if not aC then
								return { isOpen = _F, partner = "" }
							end
							local by = aC:FindFirstChild("PlayerGui")
							if not by then
								return { isOpen = _F, partner = "" }
							end
							local bz = by:FindFirstChild("TradeGui") or by:FindFirstChild("Trade")
							local bA = _F
							local bB = ""
							if bz then
								if bz:IsA("ScreenGui") then
									bA = bz.Enabled
								elseif bz:IsA("GuiObject") then
									bA = bz.Visible
								end
								if bA then
									for _, bC in _ip(bz:GetDescendants()) do
										if bC:IsA("TextLabel") and bC.Name == "PlayerName" then
											local bD = _ts(bC.Text or "")
											if bD ~= "" and bD ~= aC.Name and bD ~= aC.DisplayName then
												bB = bD
												break
											end
										end
									end
								end
							end
							if bB == "" and S.Data.ActiveTradePartner ~= "" and bA then
								bB = S.Data.ActiveTradePartner
							end
							return { isOpen = bA, partner = bB }
						end
						local function by()
							local st = bx()
							return st.isOpen == _T
						end
						local function bz(bA)
							local bB = _mx(0, _mf(aS() - (S.Hooks.SessionStartedAt or aS())))
							local bC = _mf(bB / 3600)
							local bD = _mf((bB % 3600) / 60)
							local bE = bB % 60
							if bA then
								if bC > 0 then
									return _sf("%dh %02dm", bC, bD)
								end
								return _sf("%dm %02ds", bD, bE)
							end
							if bC > 0 then
								return _sf("%dh %dm", bC, bD)
							elseif bD > 0 then
								return _sf("%dm %ds", bD, bE)
							end
							return _sf("%ds up", bE)
						end
						local function bA()
							local bB = bj()
							return {
								uptime = bz(_T),
								rolls = bB.rolls,
								money = bB.money,
								gems = bB.gems,
								rebirths = bB.rebirths,
								towerWins = S.Data.TowerWins or 0,
								towerFloor = S.Data.TowerFloor or 0,
								towerGems = S.Data.TowerGems or 0,
								towerTraits = S.Data.TowerTraits or 0,
								tradesOpened = S.Data.TradesOpened or 0,
							}
						end
						aL.GetDCModule = bc
						aL.GetDiceModule = bd
						aL.GetTowersModule = be
						aL.GetUnitUtilModule = bf
						aL.GetEntryRegistryModule = bg
						aL.GetLeaderstatRolls = bh
						aL.GetMoneyAndGems = bj
						aL.GetEntryConfig = bk
						aL.GetEntryUnitValue = bl
						aL.GetUnitLevelPrice = bm
						aL.IsBoostEntry = bn
						aL.HasHigherOrderInSelection = bo
						aL.BuildSortedKeyList = bp
						aL.ResolveTargetMap = bq
						aL.GetTowerList = br
						aL.GetTowerDropFloors = bs
						aL.AccumulateTowerRewards = bt
						aL.GetRedeemedCodesMap = bu
						aL.GetUnredeemedCodes = bv
						aL.GetOwnedDiceInfo = bw
						aL.GetTradeGuiState = bx
						aL.IsTradeOpen = by
						aL.FormatUptime = bz
						aL.GetSessionTelemetry = bA
					end
					do
						local function bc()
							return S.Framework.Folder .. "/visited_" .. _ts(game.PlaceId) .. ".json"
						end
						local function bd()
							return S.Framework.Folder .. "/rejoin_spot.json"
						end
						local function be()
							local bf = aY(bc())
							return type(bf) == "table" and bf or {}
						end
						local function bf(bg)
							return aZ(bc(), bg or {})
						end
						local function bg(bh, bi)
							local bj = (bh == "Asc" or bh == "Desc") and bh or "Asc"
							local bk = _tn(bi) or 100
							local bl = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=%d",
								game.PlaceId,
								bj,
								bk
							)
							local bm, bn = _pc(game.HttpGet, game, bl)
							if not bm or type(bn) ~= "string" then
								local bo, bp = a0({ Url = bl, Method = "GET" })
								if bo and type(bp) == "table" and type(bp.Body) == "string" then
									bn = bp.Body
								else
									return {}
								end
							end
							if not aA then
								return {}
							end
							local bo, bp = _pc(aA.JSONDecode, aA, bn)
							if not bo or type(bp) ~= "table" then
								return {}
							end
							local bq = {}
							for _, br in _ip(bp.data or {}) do
								if type(br) == "table" and br.id and br.id ~= game.JobId then
									local bs = _tn(br.playing) or 0
									local bt = _tn(br.maxPlayers) or 0
									if bt > 0 and bs < bt then
										_tin(bq, br)
									end
								end
							end
							return bq
						end
						local function bh(bi)
							local bj = _ts(bi or "")
							local bk = bj:match("gameInstanceId=([%x%-]+)")
							if not bk then
								bk = bj:match("^%s*(%x+%-%x+%-%x+%-%x+%-%x+)%s*$")
							end
							if not bk then
								return nil, nil, "That isn't a server link"
							end
							local bl = _tn(bj:match("placeId=(%d+)")) or _tn(bj:match("/games/(%d+)")) or game.PlaceId
							return bl, bk, nil
						end
						local function bi(bj, bk)
							if not az or not aC then
								return _F, "TeleportService unavailable"
							end
							local ok, bl = _pc(az.TeleportToPlaceInstance, az, bj or game.PlaceId, bk, aC)
							return ok, bl
						end
						local function bj(bk)
							if not az or not aC then
								return _F, "TeleportService unavailable"
							end
							local ok, bl = _pc(az.Teleport, az, bk or game.PlaceId, aC)
							return ok, bl
						end
						local function bk(bl)
							if S.Framework.HopBusy then
								return _F
							end
							local bm = aS()
							if bm - (S.Framework.LastHopAt or 0) < 5 then
								aU("Cooldown, skipping.", 2, "Info")
								return _F
							end
							S.Framework.LastHopAt = bm
							if aL.IsTradeOpen() then
								aU("Trade open, hop cancelled.", 3, "Warning")
								return _F
							end
							aU("Hopping servers", 2, "Info")
							local bn = _ts(bl or ar("HopTo", am.HopMode or "Random"))
							local bo = be()
							local bp = (bn == "Smallest") and "Asc" or "Desc"
							local bq = bg(bp, 100)
							local br = {}
							local bs = os.time() - 900
							for _, bt in _ip(bq) do
								local bu = _tn(bo[bt.id]) or 0
								if bu < bs then
									_tin(br, bt)
								end
							end
							if #br > 0 then
								bq = br
							end
							local bt = game.JobId
							if #bq > 0 then
								if bn == "Smallest" then
									table.sort(bq, function(a, b)
										return (_tn(a.playing) or 0) < (_tn(b.playing) or 0)
									end)
								elseif bn == "Lowest Ping" then
									table.sort(bq, function(a, b)
										return (_tn(a.ping) or 9999) < (_tn(b.ping) or 9999)
									end)
								elseif bn == "Fullest" then
									table.sort(bq, function(a, b)
										return (_tn(a.playing) or 0) > (_tn(b.playing) or 0)
									end)
								else
									for i = #bq, 2, -1 do
										local j = math.random(1, i)
										bq[i], bq[j] = bq[j], bq[i]
									end
								end
								S.Framework.HopBusy = _T
								local bu
								local bv = nil
								if az and az.TeleportInitFailed then
									bu = az.TeleportInitFailed:Connect(function(_, bw, bx)
										bv = _ts(bx or bw or "TeleportInitFailed")
									end)
								end
								bo[bt] = os.time()
								local bw = _mn(5, #bq)
								local bx = _F
								for by = 1, bw do
									if aL.IsTradeOpen() then
										aU("Trade open, hop cancelled.", 3, "Warning")
										break
									end
									local bz = bq[by]
									bo[bz.id] = os.time()
									bf(bo)
									aU("Teleporting (" .. _ts(bz.playing or "?") .. " players)...", 3, "Info")
									bv = nil
									local bA, bB = bi(game.PlaceId, bz.id)
									if bA then
										local bC = 0
										while bC < 10 and game.JobId == bt and not bv and not S.Unloaded do
											_tkw(1)
											bC += 1
										end
										if game.JobId ~= bt then
											bx = _T
											break
										end
										local bD = bv or _ts(bB or "timeout")
										aU(
											"Attempt "
												.. _ts(by)
												.. "/"
												.. _ts(bw)
												.. " failed ("
												.. bD
												.. "), trying next...",
											3,
											"Warning"
										)
									else
										aU(
											"Attempt "
												.. _ts(by)
												.. "/"
												.. _ts(bw)
												.. " failed ("
												.. _ts(bB)
												.. "), trying next...",
											3,
											"Warning"
										)
									end
								end
								if bu then
									_pc(function()
										bu:Disconnect()
									end)
								end
								S.Framework.HopBusy = _F
								if bx or aL.IsTradeOpen() then
									return bx
								end
								aU("All tries failed, hopping random...", 3, "Warning")
								bj(game.PlaceId)
								return _F
							end
							local bu = nil
							local bv = math.huge
							for id, ts in _pr(bo) do
								local bw = _tn(ts) or 0
								if id ~= bt and bw < bv then
									bv = bw
									bu = id
								end
							end
							if bu then
								bo[bt] = os.time()
								bo[bu] = os.time()
								bf(bo)
								aU("All recent visited, returning to oldest...", 3, "Info")
								local bw, bx = bi(game.PlaceId, bu)
								if bw then
									return _T
								end
								aU("Oldest failed (" .. _ts(bx) .. "), hopping random...", 3, "Warning")
							else
								aU("List empty, hopping random...", 3, "Info")
							end
							bo[bt] = os.time()
							bf(bo)
							bj(game.PlaceId)
							return _F
						end
						local function bl()
							local bm = aE(aC)
							if not bm then
								return _F
							end
							local bn = { bm.CFrame:GetComponents() }
							return aZ(bd(), { place = game.PlaceId, at = os.time(), cf = bn })
						end
						local function bm()
							local bn = aY(bd())
							if type(bn) ~= "table" or _tn(bn.place) ~= game.PlaceId then
								return _F
							end
							local bo = os.time() - (_tn(bn.at) or 0)
							if bo > 180 or type(bn.cf) ~= "table" or #bn.cf < 12 then
								return _F
							end
							local bp = _rg(aN, "delfile")
							if type(bp) == "function" then
								_pc(bp, bd())
							end
							_tks(function()
								local bq = aE(aC)
								local br = 0
								while not bq and br < 10 and not S.Unloaded do
									_tkw(0.25)
									br += 0.25
									bq = aE(aC)
								end
								if bq then
									local cf = _cf(table.unpack(bn.cf, 1, 12))
									_pc(function()
										bq.CFrame = cf
									end)
								end
							end)
							return _T
						end
						local function bn()
							bl()
							local bo = aO()
							local bp = type(bo) == "table" and _rg(bo, "AUTOEXEC_CODE")
							local bq = _rg(aN, "queue_on_teleport")
							if type(bq) == "function" and type(bp) == "string" and bp ~= "" then
								_pc(bq, bp)
							end
							if game.PrivateServerId and game.PrivateServerId ~= "" then
								aU("Rejoin failed in private server: use menu to rejoin.", 4, "Warning")
								return _F
							end
							aU("Rejoining this server", 2, "Info")
							return bi(game.PlaceId, game.JobId)
						end
						local function bo(bp)
							if type(bp) == "number" then
								return "https://thumbnails.roblox.com/v1/assets?assetIds="
									.. _ts(bp)
									.. "&size=150x150&format=Png&isCircular=false"
							end
							if type(bp) == "string" and bp ~= "" then
								local bq = bp:match("(%d+)")
								if bq then
									return "https://www.roblox.com/asset-thumbnail/image?assetId="
										.. bq
										.. "&width=150&height=150&format=png"
								end
								if bp:find("^https?://") then
									return bp
								end
							end
							return nil
						end
						local function bp(bq, br, bs, bt, bu, bv)
							local bw = _ts(bq or ""):gsub("%s+", "")
							if bw == "" or not bw:find("^https?://") then
								return _F, "invalid_webhook_url"
							end
							if not aA then
								return _F, "no_http_service"
							end
							local bx = {
								title = _ts(br or "Anime Dice"),
								description = _ts(bs or ""),
								color = _tn(bu) or 0x5865F2,
								footer = { text = "Katalyst • Anime Dice" },
							}
							if type(bt) == "table" and #bt > 0 then
								bx.fields = bt
							end
							if type(bv) == "string" and bv ~= "" then
								bx.thumbnail = { url = bv }
							end
							local by, bz = _pc(function()
								return DateTime.now():ToIsoDate()
							end)
							if by and bz then
								bx.timestamp = bz
							end
							local bA = {
								username = "Katalyst",
								avatar_url = "https://cdn.discordapp.com/embed/avatars/0.png",
								embeds = { bx },
							}
							local bB, bC = _pc(aA.JSONEncode, aA, bA)
							if not bB then
								return _F, "json_encode_failed"
							end
							local bD, bE = a0({
								Url = bw,
								Method = "POST",
								Headers = { ["Content-Type"] = "application/json" },
								Body = bC,
							})
							if not bD then
								return _F, _ts(bE)
							end
							return _T, bE
						end
						local function bq(br, bs, bt, bu)
							if not ar("ADTowerAlerts", _T) then
								return _F
							end
							local bv = ar("ADTowerWebhookUrl", am.ADTowerWebhookUrl or "")
							if _ts(bv) == "" then
								return _F
							end
							local bw = nil
							local bx = aL.GetTowersModule()
							if type(bx) == "table" and type(bx.Get) == "function" then
								local by, bz = _pc(bx.Get, br)
								if by and type(bz) == "table" and bz.image then
									bw = bo(bz.image)
								end
							end
							local by = {
								{ name = "Tower", value = _ts(br or "Unknown"), inline = _T },
								{ name = "Floor", value = _ts(bt or S.Data.TowerFloor or 0), inline = _T },
								{ name = "Total Wins", value = _ts(S.Data.TowerWins or 0), inline = _T },
							}
							if bu and bu ~= "" then
								_tin(by, { name = "Rewards", value = _ts(bu), inline = _F })
							end
							return bp(bv, _ts(bs or "Tower Update") .. " - " .. _ts(br or ""), "", by, 0x3BA55C, bw)
						end
						local function br(bs, bt, bu)
							if not ar("ADRollAlerts", _F) then
								return _F
							end
							local bv = ar("ADRollWebhookUrl", "")
							if _ts(bv) == "" then
								return _F
							end
							local bw = {
								{ name = "Unit", value = _ts(bs or "Unknown"), inline = _T },
								{ name = "Rarity", value = _ts(bt or "?"), inline = _T },
								{ name = "Chance", value = "1 in " .. _ts(bu or "?"), inline = _T },
							}
							return bp(
								bv,
								"Rare Roll Alert",
								_ts(aC and aC.Name or "Player") .. " rolled a rare unit!",
								bw,
								0xFAA61A,
								nil
							)
						end
						local function bs(bt, bu, bv)
							if not ar("ADTradeAlerts", _F) then
								return _F
							end
							local bw = ar("ADTradeWebhookUrl", am.ADTradeWebhookUrl or "")
							if _ts(bw) == "" then
								return _F
							end
							local bx = {
								{ name = "Partner", value = _ts(bt or "Unknown"), inline = _T },
								{ name = "Status", value = _ts(bu or "Updated"), inline = _T },
							}
							if bv and bv ~= "" then
								_tin(bx, { name = "Details", value = _ts(bv), inline = _F })
							end
							return bp(bw, "Trade " .. _ts(bu or "Alert"), "", bx, 0x57F287, nil)
						end
						local function bt()
							if not ar("ADStatReports", _F) then
								return _F
							end
							local bu = ar("ADStatWebhookUrl", "")
							if _ts(bu) == "" then
								return _F
							end
							local bv = aL.GetSessionTelemetry()
							local bw = {
								{ name = "Uptime", value = _ts(bv.uptime), inline = _T },
								{ name = "Rolls", value = _ts(bv.rolls), inline = _T },
								{ name = "Tower Wins", value = _ts(bv.towerWins), inline = _T },
								{ name = "Tower Gems", value = _ts(bv.towerGems), inline = _T },
								{ name = "Tower Traits", value = _ts(bv.towerTraits), inline = _T },
								{ name = "Trades Opened", value = _ts(bv.tradesOpened), inline = _T },
							}
							return bp(bu, "Session Stat Report", _ts(aC and aC.Name or "Player"), bw, 0x5865F2, nil)
						end
						local function bu(bv)
							local bw = _ts(bv or ar("TradeChatMsg", am.TradeChatMsg or ""))
							if bw:gsub("%s", "") == "" then
								return _F, "empty"
							end
							if not a_ then
								return _F, "TextChatService missing"
							end
							local bx = a_:FindFirstChild("TextChannels")
							if not bx then
								return _F, "Trade chat: channel missing."
							end
							local by = bx:FindFirstChild("RBXGeneral") or bx:FindFirstChildOfClass("TextChannel")
							if not by or type(by.SendAsync) ~= "function" then
								return _F, "Trade chat: channel missing."
							end
							local ok, bz = _pc(by.SendAsync, by, bw)
							if not ok then
								return _F, "Trade chat failed: " .. _ts(bz)
							end
							return _T, nil
						end
						local function bv(bw)
							local bx = workspace:FindFirstChild("Map")
							if bx then
								for _, by in _ip(bx:GetDescendants()) do
									if
										by:IsA("ParticleEmitter")
										or by:IsA("Trail")
										or by:IsA("Beam")
										or by:IsA("PointLight")
										or by:IsA("Sparkles")
									then
										_pc(function()
											by.Enabled = not bw
										end)
									elseif by:IsA("Decal") or by:IsA("Texture") then
										_pc(function()
											by.Transparency = bw and 1 or 0
										end)
									end
								end
							end
							local by = workspace:FindFirstChild("Plots")
							local bz = by and by:FindFirstChild("Claimed") or by
							if bz and aC then
								for _, bA in _ip(bz:GetChildren()) do
									if bA:IsA("Model") and bA.Name ~= aC.Name then
										for _, bB in _ip(bA:GetDescendants()) do
											if bB:IsA("BasePart") then
												_pc(function()
													bB.LocalTransparencyModifier = bw and 1 or 0
												end)
											elseif bB:IsA("BillboardGui") or bB:IsA("SurfaceGui") then
												_pc(function()
													bB.Enabled = not bw
												end)
											end
										end
									end
								end
							end
							if type(aI) == "function" then
								_pc(aI, bw)
							end
						end
						local bw = {}
						bw.alive = _T
						function bw.char(bx)
							return aD(bx)
						end
						function bw.root(bx)
							return aE(bx)
						end
						function bw.hum(bx)
							return aF(bx)
						end
						function bw.pos(bx)
							if _tf(bx) == "CFrame" then
								return bx.Position
							elseif _tf(bx) == "Vector3" then
								return bx
							elseif _tf(bx) == "Instance" then
								if bx:IsA("BasePart") then
									return bx.Position
								elseif bx:IsA("Model") then
									local ok, by = _pc(bx.GetPivot, bx)
									if ok and _tf(by) == "CFrame" then
										return by.Position
									end
								elseif bx:IsA("Player") then
									local r = aE(bx)
									return r and r.Position or nil
								end
							end
							return nil
						end
						function bw.wait(bx)
							local t = _tn(bx) or 0.1
							local by = aS() + t
							while bw.alive and not S.Unloaded and aS() < by do
								_tkw(_mn(0.1, by - aS()))
							end
							return bw.alive and not S.Unloaded
						end
						function bw.tp(bx)
							local by = aE(aC)
							if not by then
								return _F
							end
							if _tf(bx) == "CFrame" then
								by.CFrame = bx
								return _T
							elseif _tf(bx) == "Vector3" then
								by.CFrame = _cf(bx)
								return _T
							elseif _tf(bx) == "Instance" then
								local p = bw.pos(bx)
								if p then
									by.CFrame = _cf(p)
									return _T
								end
							end
							return _F
						end
						function bw.find(bx, by)
							local bz = aE(aC)
							if not bz then
								return nil, math.huge
							end
							local bA = _tn(by) or math.huge
							local bB = _ts(bx or ""):lower()
							local bC = nil
							local bD = bA
							for _, bE in _ip(workspace:GetDescendants()) do
								if bE:IsA("BasePart") or bE:IsA("Model") then
									if bB == "" or bE.Name:lower():find(bB, 1, _T) then
										local p = bw.pos(bE)
										if p then
											local d = (p - bz.Position).Magnitude
											if d < bD then
												bD = d
												bC = bE
											end
										end
									end
								end
							end
							return bC, bD
						end
						function bw.nearest(bx, by)
							return bw.find(bx, by)
						end
						function bw.loop(bx, fn)
							local by = _T
							_tks(function()
								while by and bw.alive and not S.Unloaded do
									local ok, bz = _pc(fn)
									if not ok and _ts(bz):find("zero script stopped", 1, _T) then
										break
									end
									_tkw(_tn(bx) or 0.1)
								end
							end)
							return function()
								by = _F
							end
						end
						function bw.frame(fn)
							if not aw or not aw.RenderStepped then
								return nil
							end
							local bx = aw.RenderStepped:Connect(function(dt)
								if not bw.alive or S.Unloaded then
									return
								end
								_pc(fn, dt)
							end)
							return aW(bx)
						end
						function bw.on(bx, fn)
							if not bx or type(bx.Connect) ~= "function" then
								return nil
							end
							local by = bx:Connect(function(...)
								if not bw.alive or S.Unloaded then
									return
								end
								_pc(fn, ...)
							end)
							return aW(by)
						end
						function bw.unesp(bx)
							local by = S.Framework.EspObjects[bx]
							if by then
								S.Framework.EspObjects[bx] = nil
								if by.c then
									_pc(function()
										by.c:Disconnect()
									end)
								end
								if by.h then
									_pc(function()
										by.h:Destroy()
									end)
								end
								if by.bb then
									_pc(function()
										by.bb:Destroy()
									end)
								end
							end
						end
						function bw.esp(bx, by, bz)
							local bA = bx
							if _tf(bx) == "Instance" and bx:IsA("Player") then
								bA = bx.Character
							end
							if _tf(bA) ~= "Instance" then
								return nil
							end
							bw.unesp(bA)
							local bB = bz or (aj and aj.Theme and aj.Theme.Accent) or _cr(96, 165, 250)
							local hl = _iw("Highlight")
							hl.FillColor = bB
							hl.OutlineColor = bB
							hl.FillTransparency = 0.65
							hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
							hl.Adornee = bA
							hl.Parent = bA
							local bb = nil
							local bC = bA:IsA("BasePart") and bA
								or bA:FindFirstChild("HumanoidRootPart")
								or bA:FindFirstChildWhichIsA("BasePart")
							if bC then
								bb = _iw("BillboardGui")
								bb.Size = _uo(140, 24)
								bb.StudsOffset = _vn(0, 3, 0)
								bb.AlwaysOnTop = _T
								bb.Adornee = bC
								bb.Parent = bC
								local bD = _iw("TextLabel")
								bD.Size = _us(1, 1)
								bD.BackgroundTransparency = 1
								bD.Text = _ts(by or bA.Name)
								bD.TextColor3 = bB
								bD.TextStrokeTransparency = 0.2
								bD.TextSize = 13
								bD.Font = Enum.Font.GothamBold
								bD.Parent = bb
							end
							local bD = bA.AncestryChanged:Connect(function(_, bE)
								if not bE then
									bw.unesp(bA)
								end
							end)
							S.Framework.EspObjects[bA] = { h = hl, bb = bb, c = bD }
							return S.Framework.EspObjects[bA]
						end
						function bw.espPlayers(bx)
							if not au then
								return
							end
							for _, p in _ip(au:GetPlayers()) do
								if p ~= aC and p.Character then
									bw.esp(p, p.DisplayName or p.Name, bx)
								end
							end
						end
						function bw.espAll(bx, by)
							for _, t in _ip(bx or {}) do
								bw.esp(t, _tf(t) == "Instance" and t.Name or nil, by)
							end
						end
						function bw.prompt(bx)
							return aK.FirePrompt(bx)
						end
						function bw.click(bx)
							return aK.FireClick(bx)
						end
						function bw.make(bx, by)
							local bz = _iw(bx)
							local bA = nil
							if type(by) == "table" then
								for k, v in _pr(by) do
									if k == "Parent" then
										bA = v
									else
										_pc(function()
											bz[k] = v
										end)
									end
								end
							end
							if bA then
								bz.Parent = bA
							end
							return bz
						end
						function bw.gui()
							local bx = _rg(aN, "gethui")
							if type(bx) == "function" then
								local ok, by = _pc(bx)
								if ok and _tf(by) == "Instance" then
									return by
								end
							end
							return aR("CoreGui")
						end
						function bw.notify(bx, by)
							aU(bx, by or 3)
						end
						function bw.cleanup()
							bw.alive = _F
							local bx = {}
							for k in _pr(S.Framework.EspObjects) do
								_tin(bx, k)
							end
							for _, k in _ip(bx) do
								bw.unesp(k)
							end
						end
						aM.Toolkit = bw
						aM.ReadVisitedServers = be
						aM.WriteVisitedServers = bf
						aM.FetchPublicServers = bg
						aM.ParseServerLink = bh
						aM.HopServer = bk
						aM.SaveRejoinSpot = bl
						aM.RestoreRejoinSpotIfPresent = bm
						aM.RejoinSameSpot = bn
						aM.ResolveAssetUrl = bo
						aM.SendDiscordWebhook = bp
						aM.SendTowerWebhook = bq
						aM.SendRollWebhook = br
						aM.SendTradeWebhook = bs
						aM.SendStatWebhook = bt
						aM.SendTradeChatMessage = bu
						aM.ApplyMapAndOtherPlotFPSBoost = bv
					end
					do
						local function bc(bd, be)
							local bf = _iw(bd)
							if type(be) == "table" then
								local bg = be.Parent
								for k, v in _pr(be) do
									if k ~= "Parent" and k ~= "Theme" then
										_pc(function()
											bf[k] = v
										end)
									end
								end
								if bg then
									bf.Parent = bg
								end
							end
							return bf
						end
						local function bd(be, bf, bg, bh)
							if not be or not a2 then
								return nil
							end
							local bi = _tw(_tn(bg) or 0.15, bh or Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
							local ok, tw = _pc(a2.Create, a2, be, bi, bf)
							if ok and tw then
								_pc(tw.Play, tw)
								return tw
							end
							return nil
						end
						local function be(bf, bg, bh)
							if type(bf) == "number" then
								return "rbxassetid://" .. _ts(bf)
							end
							if type(bf) == "string" then
								if bf:find("rbxassetid://", 1, _T) then
									return bf
								end
								local bi = type(bg) == "table" and bg or {}
								local bj = type(bh) == "table" and bh or {}
								local bk = bi[bf]
								if bk then
									return "rbxassetid://" .. _ts(bk)
								end
								local bl = bj[bf] and bi[bj[bf]]
								if bl then
									return "rbxassetid://" .. _ts(bl)
								end
							end
							return ""
						end
						local function bf(bg, bh)
							return bc("UICorner", { CornerRadius = UDim.new(0, _tn(bh) or 6), Parent = bg })
						end
						local function bg(bh, bi, bj, bk, bl)
							local l = _tn(bi) or 0
							local r = _tn(bj) or l
							local t = _tn(bk) or l
							local b = _tn(bl) or t
							return bc(
								"UIPadding",
								{
									PaddingLeft = UDim.new(0, l),
									PaddingRight = UDim.new(0, r),
									PaddingTop = UDim.new(0, t),
									PaddingBottom = UDim.new(0, b),
									Parent = bh,
								}
							)
						end
						local function bh(bi, bj, bk, bl, bm)
							return bc(
								"UIListLayout",
								{
									Padding = UDim.new(0, _tn(bj) or 0),
									FillDirection = bk or Enum.FillDirection.Vertical,
									SortOrder = Enum.SortOrder.LayoutOrder,
									HorizontalAlignment = bl or Enum.HorizontalAlignment.Left,
									VerticalAlignment = bm or Enum.VerticalAlignment.Top,
									Parent = bi,
								}
							)
						end
						local function bi()
							local bj = _rg(aN, "gethui")
							if type(bj) == "function" then
								local ok, bk = _pc(bj)
								if ok and _tf(bk) == "Instance" then
									return bk
								end
							end
							return aR("CoreGui")
						end
						local function bj(bk, bl, bm, bn)
							local bo = _ts(bk or "")
							local sz = _tn(bm) or 14
							if not a3 then
								return #bo * sz * 0.55
							end
							local ok, bp = _pc(function()
								local bq = _iw("GetTextBoundsParams")
								bq.Text = bo
								bq.Font = bl or Font.fromEnum(Enum.Font.GothamMedium)
								bq.Size = sz
								bq.Width = _tn(bn) or 10000
								local br = a3:GetTextBoundsAsync(bq)
								return br.X
							end)
							if ok and type(bp) == "number" then
								return bp
							end
							return #bo * sz * 0.55
						end
						local function bk(bl, bm, bn)
							if _tf(bl) ~= "Instance" or _tf(bm) ~= "Instance" or _tf(bn) ~= "Instance" then
								return
							end
							local bo = bl.AbsoluteWindowSize.Y
							local bp = bl.AbsoluteCanvasSize.Y
							local bq = bl.Visible and (bp > bo + 1)
							bm.Visible = bq
							if bq then
								local br = _mc(bo / _mx(bp, 1), 0.08, 1)
								bn.Size = _us(1, br)
								local bs = _mx(bp - bo, 1)
								local bt = (bl.CanvasPosition.Y / bs) * (1 - br)
								bn.Position = _us(0, _mc(bt, 0, 1 - br))
							end
						end
						local function bl(bm)
							if type(bm) ~= "table" or type(bm.Rows) ~= "table" then
								return
							end
							local bn = bm.Collapsed == _T
							for _, bo in _ip(bm.Rows) do
								if _tf(bo) == "Instance" then
									bo.Visible = not bn
								end
							end
						end
						local function bm(bn, bo)
							if _tf(bn) == "Instance" then
								bn.Size = _un(1, 0, 0, 0)
								bn.AutomaticSize = Enum.AutomaticSize.Y
							end
							if _tf(bo) == "Instance" then
								local bp = bo.Size.X.Scale
								local bq = bo.Size.X.Offset
								bo.Size = _un(bp, bq, 0, 0)
								bo.AutomaticSize = Enum.AutomaticSize.Y
							end
						end
						local function bn(bo, bp)
							if type(bo) ~= "table" or bo.Fixed or type(bo.Columns) ~= "table" then
								return
							end
							local bq = bo.Columns[1]
							local br = bo.Columns[2]
							if _tf(bq) ~= "Instance" or _tf(br) ~= "Instance" then
								return
							end
							local bs = type(bp) == "table" and bp or {}
							local bt = {}
							for _, gb in _ip(bo.Groupboxes or {}) do
								if bs[_ts(bo.Name) .. "::" .. _ts(gb.Name)] then
									return
								end
								if gb.Card and (gb.Card.Parent == bq or gb.Card.Parent == br) then
									_tin(bt, gb)
								end
							end
							if #bt < 2 then
								return
							end
							local bu = {}
							for i, gb in _ip(bt) do
								bu[i] = (gb.Card.AbsoluteSize and gb.Card.AbsoluteSize.Y or 100) + 10
							end
							if #bt <= 12 then
								local bv = math.huge
								local bw = 0
								local bx = (2 ^ #bt) - 1
								for by = 0, bx do
									local h1 = 0
									local h2 = 0
									for bz = 1, #bt do
										if _mf(by / (2 ^ (bz - 1))) % 2 == 1 then
											h2 += bu[bz]
										else
											h1 += bu[bz]
										end
									end
									local bz = _ma(h2 - h1)
									if bz < bv then
										bv = bz
										bw = by
									end
								end
								for by, gb in _ip(bt) do
									local bz = _mf(bw / (2 ^ (by - 1))) % 2 == 1
									local bA = bz and br or bq
									gb.Card.Parent = bA
									gb.HomeColumn = bA
								end
							else
								local h1 = 0
								local h2 = 0
								for bv, gb in _ip(bt) do
									if h2 < h1 then
										gb.Card.Parent = br
										h2 += bu[bv]
									else
										gb.Card.Parent = bq
										h1 += bu[bv]
									end
									gb.HomeColumn = gb.Card.Parent
								end
							end
						end
						local function bo(bp)
							local bq = bp or aj
							if type(bq) ~= "table" or type(bq.Glows) ~= "table" then
								return
							end
							local br = bq.Theme and bq.Theme.Accent
							local bs = bq.Glow and bq.Glow.Element
							for bt, bu in _pr(bq.Glows) do
								if _tf(bt) == "Instance" and bt.Parent then
									if br then
										bt.Color = br
									end
									bt.Enabled = (type(bu) == "table" and bu.lit == _T) and (bs == _T)
								else
									bq.Glows[bt] = nil
								end
							end
						end
						local function bp(bq, br)
							local bs = bq or aj
							if type(bs) ~= "table" or type(bs.Theme) ~= "table" or type(br) ~= "table" then
								return
							end
							for k, v in _pr(br) do
								bs.Theme[k] = v
							end
							if type(bs.ApplyTheme) == "function" then
								_pc(bs.ApplyTheme, bs, bs.Theme)
							end
							bo(bs)
						end
						local function bq(br)
							local bs = br or (aj and aj.UserThemeFile) or "KatalystHub/themes.json"
							return aY(bs)
						end
						local function br(bs, bt)
							local bu = _ts(bs or "")
							if bu == "" then
								return _F
							end
							if S.Framework.CustomFonts[bu] then
								return _T, S.Framework.CustomFonts[bu]
							end
							local bv = _rg(aN, "getcustomasset")
							local bw = _rg(aN, "writefile")
							local bx = _rg(aN, "isfile")
							if type(bv) ~= "function" or type(bw) ~= "function" then
								return _F, "no_custom_asset_api"
							end
							local by = "KatalystHub/assets/fonts/" .. bu:gsub("[^%w_%-]", "_") .. ".ttf"
							local bz = _T
							if type(bx) == "function" then
								local bA, ex = _pc(bx, by)
								if bA and ex then
									bz = _F
								end
							end
							if bz and type(bt) == "string" and bt ~= "" then
								local bA, bB = _pc(game.HttpGet, game, bt)
								if not bA or type(bB) ~= "string" or bB == "" then
									return _F, "download_failed"
								end
								_pc(bw, by, bB)
							end
							local bA, bB = _pc(bv, by)
							if not bA or type(bB) ~= "string" or bB == "" then
								return _F, "getcustomasset_failed"
							end
							local bC, bD = _pc(function()
								return Font.new(bB, Enum.FontWeight.Regular, Enum.FontStyle.Normal)
							end)
							if not bC or not bD then
								return _F, "font_new_failed"
							end
							S.Framework.CustomFonts[bu] = bD
							for bE, bF in _pr(S.Framework.FontRegistry) do
								if _tf(bE) == "Instance" and bE.Parent then
									_pc(function()
										bE.FontFace = bD
									end)
								else
									S.Framework.FontRegistry[bE] = nil
								end
							end
							return _T, bD
						end
						local function bs(bt, bu, bv)
							if type(bt) == "table" and type(bt.BindKeybind) == "function" then
								return _pc(bt.BindKeybind, bt, bu, bv)
							end
							return _F
						end
						local function bt(bu, bv, bw, bx)
							if type(bu) ~= "table" then
								return 0
							end
							local by = {}
							for _, v in _ip(bw or {}) do
								by[v] = _T
							end
							local bz = aL.BuildSortedKeyList(bv)
							if type(bu.Refresh) == "function" then
								_pc(bu.Refresh, bu, bz)
							end
							local bA = {}
							for k, bB in _pr(bv or {}) do
								if by[bB] or by[k] then
									_tin(bA, k)
								end
							end
							if #bA > 0 and type(bu.Set) == "function" then
								_pc(bu.Set, bu, bA)
							end
							return #bz
						end
						local function bu(bv, bw, bx, by)
							if _tf(bv) ~= "Instance" or type(bw) ~= "string" or bw == "" then
								return
							end
							aW(bv.MouseEnter:Connect(function()
								if type(bx) == "function" then
									_pc(bx, bw, bv)
								end
							end))
							aW(bv.MouseLeave:Connect(function()
								if type(by) == "function" then
									_pc(by, bv)
								end
							end))
						end
						local function bv(bw)
							local bx = _tcc(bw or {}, "\n")
							local ok, by = a1(bx)
							if ok then
								aU(_ts(#(bw or {})) .. " lines copied.", 2, "Info")
								return _T
							end
							aU(_ts(by or "Copy failed."), 3, "Warning")
							return _F
						end
						local function bw(bx, by)
							local sA = _tn(bx) or 1337
							local sB = _tn(by) or 7331
							local bz = 1
							local bA = 48271
							return function(bB, bC)
								local bD = bA * sA + sB
								local bE = (bD % bA) + bz
								bz += 1
								sA = bE
								sB = ((bD % 4859) * bA) % 5781
								local lo = _tn(bB) or 1
								local hi = _tn(bC) or 100
								local bF = _mx(1, hi - lo + 1)
								return lo + (bE % bF)
							end
						end
						local function bx(by)
							local bz = _ts(by or "")
							if not au then
								return bz
							end
							for _, p in _ip(au:GetPlayers()) do
								for _, nm in _ip({ p.Name, p.DisplayName }) do
									if type(nm) == "string" and #nm >= 3 then
										local bA = nm:gsub("([%(%)%.%%%+%-%*%?%[%]%^%$])", "%%%1")
										local bB = (p == aC) and "me" or "a player"
										bz = bz:gsub(bA, bB)
									end
								end
							end
							return bz
						end
						local function by(bz, bA)
							if type(bz) ~= "string" or type(bA) ~= "table" then
								return nil, nil
							end
							local bB = {}
							local bC = {}
							for bD, bE in bz:gmatch("%[%[%s*(%a+)%s*:?%s*(.-)%s*%]%]") do
								local bF = bA[bD:lower()]
								if type(bF) == "function" and #bB < 3 then
									local ok, bG = _pc(bF, bE)
									local bH = (bE ~= "") and (": " .. bE) or ""
									local bI = ok and _ts(bG or "couldn't read that") or "couldn't read that"
									_tin(bB, "[[" .. bD:lower() .. bH .. "]]\n" .. bI)
									_tin(bC, (bE ~= "") and bE or "you")
								end
							end
							if #bB == 0 then
								return nil, nil
							end
							return _tcc(bB, "\n\n"), _tcc(bC, ", ")
						end
						local function bz(bA)
							if not aA then
								return _F
							end
							local bB, bC = _pc(aA.JSONEncode, aA, bA or {})
							if not bB then
								return _F
							end
							local bD, bE = a0({
								Url = "",
								Method = "POST",
								Headers = { ["Content-Type"] = "application/json" },
								Body = bC,
							})
							if bD and type(bE) == "table" then
								return bE.StatusCode == 200 or bE.StatusCode == nil
							end
							return _F
						end
						local function bA(bB, bC, bD)
							if not aA then
								if type(bD) == "function" then
									_pc(bD, nil)
								end
								return nil
							end
							local bE, bF = _pc(aA.JSONEncode, aA, bC or {})
							if not bE then
								if type(bD) == "function" then
									_pc(bD, nil)
								end
								return nil
							end
							local bG, bH = a0({
								Url = "" .. _ts(bB or ""),
								Method = "POST",
								Headers = { ["Content-Type"] = "application/json" },
								Body = bF,
							})
							local bI = nil
							if bG and type(bH) == "table" and type(bH.Body) == "string" then
								local bJ, bK = _pc(aA.JSONDecode, aA, bH.Body)
								if bJ then
									bI = bK
								end
							end
							if type(bD) == "function" then
								_pc(bD, bI)
							end
							return bI
						end
						local function bB(bC, bD)
							if type(bC) ~= "table" or type(bD) ~= "table" then
								return S.Framework.LegacyAcks
							end
							for _, bE in _ip(bC) do
								if type(bE) == "table" and bE.id and not S.Framework.SeenLegacyIds[bE.id] then
									S.Framework.SeenLegacyIds[bE.id] = _T
									local bF = bD[bE.action]
									if type(bF) == "function" then
										local ok, bG = _pc(bF, bE.args or {})
										_tin(
											S.Framework.LegacyAcks,
											{ id = bE.id, ok = ok, detail = (not ok) and _ts(bG):sub(1, 200) or nil }
										)
									else
										_tin(S.Framework.LegacyAcks, { id = bE.id, ok = _F, detail = "unsupported" })
									end
								end
							end
							return S.Framework.LegacyAcks
						end
						local function bC()
							local bD = _rg(aN, "setthreadidentity")
							local bE = _rg(aN, "getthreadidentity")
							local bF = type(bE) == "function" and _sl(2, _pc(bE)) or nil
							return {
								require = aK.RequireModule,
								toolkit = aM.Toolkit,
								remotes = aK,
								data = aL,
								restoreIdentity = function()
									if type(bD) == "function" and bF ~= nil then
										_pc(bD, bF)
									end
								end,
							}
						end
						local function bD()
							for id, bE in _pr(S.Framework.UserScripts) do
								if type(bE) == "table" and type(bE.stop) == "function" then
									_pc(bE.stop)
								end
								S.Framework.UserScripts[id] = nil
							end
						end
						local function bE(bF, bG)
							local bH = _rg(aN, "loadstring")
							if type(bH) ~= "function" then
								return _F, "loadstring not supported"
							end
							local fn, bI = bH(_ts(bG or ""))
							if type(fn) ~= "function" then
								return _F, _ts(bI or "compile failed")
							end
							S.Framework.ScriptSeq += 1
							local bJ = S.Framework.ScriptSeq
							local bK = bC()
							local bL = {
								id = bJ,
								name = _ts(bF or ("Script " .. os.date("%H.%M"))),
								alive = _T,
								stop = function()
									S.Framework.UserScripts[bJ] = nil
								end,
							}
							S.Framework.UserScripts[bJ] = bL
							_tks(function()
								aJ.RunProtected(function()
									fn(bK)
								end, function(bM)
									aU("Script error: " .. _ts(bM), 4, "Error")
								end)
							end)
							return _T, bL
						end
						local function bF()
							if not aj or type(al) ~= "table" then
								return
							end
							local bG = al.FarmTab
							if bG and type(bG.AddGroupbox) == "function" then
								if aV("ADAutoBuyBestDice") or aV("ADAutoPotion") or aV("ADAutoRedeemCodes") then
									local bH = bG:AddGroupbox("Dice, Potions & Codes", "sparkles")
									if aV("ADAutoBuyBestDice") then
										bH:AddToggle("ADAutoBuyBestDice", {
											Text = "Auto Buy & Equip Best Dice",
											Description = "Buys and equips stronger dice automatically when affordable",
											Default = _F,
											Callback = function(bI)
												am.ADAutoBuyBestDice = bI
											end,
										})
									end
									if aV("ADAutoPotion") then
										bH:AddToggle("ADAutoPotion", {
											Text = "Auto Use Potions",
											Description = "Automatically activates boost potions from your inventory",
											Default = _F,
											Callback = function(bI)
												am.ADAutoPotion = bI
											end,
										})
									end
									if aV("ADAutoRedeemCodes") then
										bH:AddToggle("ADAutoRedeemCodes", {
											Text = "Auto Redeem Codes",
											Description = "Redeems unredeemed Anime Dice promo codes automatically",
											Default = _F,
											Callback = function(bI)
												am.ADAutoRedeemCodes = bI
											end,
										})
									end
									if aV("ADRollAlerts") then
										bH:AddToggle("ADRollAlerts", {
											Text = "Roll Webhook Alerts",
											Description = "Sends Discord alerts for rare dice rolls",
											Default = _F,
											Callback = function(bI)
												am.ADRollAlerts = bI
											end,
										})
									end
									if aV("ADRollWebhookUrl") then
										bH:AddInput("ADRollWebhookUrl", {
											Text = "Roll Webhook URL",
											Default = "",
											Placeholder = "https://discord.com/api/webhooks/...",
											Callback = function(bI)
												am.ADRollWebhookUrl = _ts(bI or "")
											end,
										})
									end
								end
							end
							local bH = al.UnitsTab
							if bH and type(bH.AddGroupbox) == "function" then
								if aV("ADAutoInstantSell") or aV("ADTargetGrades") or aV("ADGradeAllUnits") then
									local bI = bH:AddGroupbox("Smart Sell & Grade Options", "sliders")
									if aV("ADAutoInstantSell") then
										bI:AddToggle("ADAutoInstantSell", {
											Text = "Smart Auto-Sell",
											Description = "Periodically sells inventory units below Sell Threshold",
											Default = _F,
											Callback = function(bJ)
												am.ADAutoInstantSell = bJ
											end,
										})
									end
									if aV("ADTargetGrades") then
										bI:AddDropdown("ADTargetGrades", {
											Text = "Target Grades",
											Description = "Grades to keep when auto-rerolling",
											Values = { "S+", "SS", "SSS", "Z", "Godly" },
											Default = {},
											Multi = _T,
											Callback = function(bJ)
												if type(bJ) == "table" then
													am.ADTargetGrades = bJ
												end
											end,
										})
									end
									if aV("ADGradeAllUnits") then
										bI:AddToggle("ADGradeAllUnits", {
											Text = "Grade: All Units",
											Description = "Grades every unit, not just placed",
											Default = _F,
											Callback = function(bJ)
												am.ADGradeAllUnits = bJ
												if bJ and am.ADGradePlacedUnitsOnly then
													am.ADGradePlacedUnitsOnly = _F
												end
											end,
										})
									end
									if aV("ADGradeGemsReserve") then
										bI:AddInput("ADGradeGemsReserve", {
											Text = "Grade: Gems Reserve",
											Description = "Gems to keep back before grade rerolling",
											Default = "0",
											Placeholder = "e.g. 5000",
											Callback = function(bJ)
												am.ADGradeGemsReserve = _tn(bJ) or at(bJ)
											end,
										})
									end
								end
							end
							local bI = al.TowerTab
							if bI and type(bI.AddGroupbox) == "function" then
								if aV("ADTowerAlerts") or aV("ADTowerWebhookUrl") then
									local bJ = bI:AddGroupbox("Tower Webhooks", "bell")
									if aV("ADTowerAlerts") then
										bJ:AddToggle("ADTowerAlerts", {
											Text = "Tower Alerts",
											Description = "Posts tower clears and exits to your Discord webhook",
											Default = _F,
											Callback = function(bK)
												am.ADTowerAlerts = bK
											end,
										})
									end
									if aV("ADTowerWebhookUrl") then
										bJ:AddInput("ADTowerWebhookUrl", {
											Text = "Tower Webhook URL",
											Default = am.ADTowerWebhookUrl or "",
											Placeholder = "Your tower webhook link",
											Callback = function(bK)
												am.ADTowerWebhookUrl = _ts(bK or "")
											end,
										})
									end
								end
							end
							local bJ = al.TradeTab
							if bJ and type(bJ.AddGroupbox) == "function" then
								if aV("AutoTradeChat") or aV("ADTradeAlerts") or aV("ADTradeWebhookUrl") then
									local bK = bJ:AddGroupbox("Trade Chat & Webhooks", "message-square")
									if aV("AutoTradeChat") then
										bK:AddToggle("AutoTradeChat", {
											Text = "Auto Trade Chat",
											Description = "Periodically sends Trade Chat Message in TextChatService",
											Default = _F,
											Callback = function(bL)
												am.AutoTradeChat = bL
											end,
										})
									end
									if aV("ADTradeAlerts") then
										bK:AddToggle("ADTradeAlerts", {
											Text = "Trade Alerts",
											Description = "Sends Discord alerts when a trade opens or completes",
											Default = _F,
											Callback = function(bL)
												am.ADTradeAlerts = bL
											end,
										})
									end
									if aV("ADTradeWebhookUrl") then
										bK:AddInput("ADTradeWebhookUrl", {
											Text = "Trade Webhook URL",
											Default = am.ADTradeWebhookUrl or "",
											Placeholder = "Your trade webhook link",
											Callback = function(bL)
												am.ADTradeWebhookUrl = _ts(bL or "")
											end,
										})
									end
								end
							end
							local bK = al.UtilityTab
							if bK and type(bK.AddGroupbox) == "function" then
								if
									aV("AntiKick")
									or aV("ADHopTimer")
									or aV("ADHopWhenEmpty")
									or aV("ADStatReports")
								then
									local bL = bK:AddGroupbox("Protection, Hop Timer & Reports", "shield")
									if aV("AntiKick") then
										bL:AddToggle("AntiKick", {
											Text = "Anti Kick",
											Description = "Blocks kicks the game does on your side",
											Default = _F,
											Callback = function(bM)
												am.AntiKick = bM
												if bM then
													aJ.InstallNamecallHooks()
												end
											end,
										})
									end
									if aV("ADHopDelay") then
										bL:AddSlider("ADHopDelay", {
											Text = "Hop Timer (min)",
											Default = 15,
											Min = 1,
											Max = 120,
											Decimals = 0,
											Suffix = " m",
											Callback = function(bM)
												am.ADHopDelay = _tn(bM) or 15
											end,
										})
									end
									if aV("ADHopTimer") then
										bL:AddToggle("ADHopTimer", {
											Text = "Server Hop Timer",
											Description = "Hops servers when the time's up",
											Default = _F,
											Callback = function(bM)
												am.ADHopTimer = bM
												S.Framework.HopTimerStartedAt = aS()
											end,
										})
									end
									if aV("ADHopWhenEmpty") then
										bL:AddToggle("ADHopWhenEmpty", {
											Text = "Hop When Empty",
											Description = "Hops servers when nobody's around",
											Default = _F,
											Callback = function(bM)
												am.ADHopWhenEmpty = bM
											end,
										})
									end
									if aV("ADStatReports") then
										bL:AddToggle("ADStatReports", {
											Text = "Stat Reports (Webhook)",
											Description = "Posts periodic session stats to your stat webhook",
											Default = _F,
											Callback = function(bM)
												am.ADStatReports = bM
											end,
										})
									end
									if aV("ADStatWebhookUrl") then
										bL:AddInput("ADStatWebhookUrl", {
											Text = "Stat Webhook URL",
											Default = "",
											Placeholder = "Your stat webhook link",
											Callback = function(bM)
												am.ADStatWebhookUrl = _ts(bM or "")
											end,
										})
									end
								end
							end
						end
						aM.CreateUIElement = bc
						aM.TweenInstance = bd
						aM.ResolveIconAsset = be
						aM.AddCorner = bf
						aM.AddPadding = bg
						aM.AddListLayout = bh
						aM.GetGuiParent = bi
						aM.GetTextBoundsWidth = bj
						aM.UpdateScrollbarThumb = bk
						aM.SyncCollapsedCard = bl
						aM.RelayoutAutoSize = bm
						aM.BalanceTwoColumnCards = bn
						aM.SyncAllGlows = bo
						aM.ApplyThemeProperties = bp
						aM.ReadUserThemesFile = bq
						aM.LoadCustomFont = br
						aM.BindKeybindSafe = bs
						aM.RefreshDropdownPreserving = bt
						aM.BindHoverTooltip = bu
						aM.CopyLogLines = bv
						aM.CreateDeterministicPRNG = bw
						aM.AnonymizePlayerNames = bx
						aM.EvaluateInlineTags = by
						aM.PostZeroEvent = bz
						aM.PostLegacyApi = bA
						aM.ProcessLegacyCommands = bB
						aM.RunUserScript = bE
						aM.StopAllUserScripts = bD
						aM.AttachMissingControls = bF
					end
					do
						aq("CleanupPreviousScriptState", aJ.CleanupPreviousScriptState)
						aq("InstallNamecallHooks", aJ.InstallNamecallHooks)
						aq("InstallLogWatcher", aJ.InstallLogWatcher, "Zero", function(bc)
							S.Hooks.LastZeroLogError = bc
						end)
						aq("InstallGuiServiceGuard", aJ.InstallGuiServiceGuard)
						aq("InstallChattedHook", aJ.InstallChattedHook)
						aq("ScanGCForAnimeDiceSystems", aJ.ScanGCForAnimeDiceSystems)
						aq("InstallRollAndTowerListeners", aJ.InstallRollAndTowerListeners)
						aq("RestoreRejoinSpotIfPresent", aM.RestoreRejoinSpotIfPresent)
						aq("AttachMissingControls", aM.AttachMissingControls)
						ai.HopServer = aM.HopServer
						ai.RejoinSameSpot = aM.RejoinSameSpot
						ai.SendWebhook = aM.SendDiscordWebhook
						ai.Toolkit = aM.Toolkit
						local bc = 0
						local bd = 0
						local be = 0
						local bf = 0
						local bg = 0
						local bh = 0
						local bi = _F
						local bj = ""
						_tin(S.StepHooks, {
							name = "AnimeDice_HideRollsEnforcer",
							fn = function()
								if S.Unloaded then
									return
								end
								local bk = aS()
								if bk - bc < 3.0 then
									return
								end
								bc = bk
								if ar("ADAutoHideRolls", _F) and aC then
									local bl = aC:FindFirstChild("PlayerGui")
									if bl then
										for _, bm in _ip({ "RollGui", "ProductDisplay" }) do
											local bn = bl:FindFirstChild(bm)
											if bn and bn:IsA("ScreenGui") and bn.Enabled then
												bn.Enabled = _F
											end
										end
									end
								end
							end,
						})
						_tin(S.StepHooks, {
							name = "AnimeDice_TradeChatAndWebhook",
							fn = function()
								if S.Unloaded then
									return
								end
								local bk = aS()
								if bk - bd < 1.5 then
									return
								end
								bd = bk
								local bl = aL.GetTradeGuiState()
								if bl.isOpen and not bi then
									bi = _T
									bj = bl.partner
									S.Data.TradesOpened = (S.Data.TradesOpened or 0) + 1
									aM.SendTradeWebhook(bl.partner, "Opened", "Trade OPEN with " .. _ts(bl.partner))
								elseif not bl.isOpen and bi then
									bi = _F
									aM.SendTradeWebhook(bj, "Closed", "Trade ended with " .. _ts(bj))
									bj = ""
								end
								if ar("AutoTradeChat", _F) then
									local bm = 12
									if bk - (S.Framework.LastTradeChatSentAt or 0) >= bm then
										S.Framework.LastTradeChatSentAt = bk
										aM.SendTradeChatMessage()
									end
								end
							end,
						})
						_tin(S.StepHooks, {
							name = "AnimeDice_SmartSellDicePotionsCodes",
							fn = function()
								if S.Unloaded then
									return
								end
								local bk = aS()
								if ar("ADAutoInstantSell", _F) and (bk - be >= 60.0) then
									be = bk
									local bl = ar("SellThreshold", am.SellThreshold or "1t")
									local bm, bn = aK.SellInventory(bl)
									if not bm and (bk - (S.Framework.LastSmartSellErrAt or 0) >= 60.0) then
										S.Framework.LastSmartSellErrAt = bk
										aT("Smart sell note: " .. _ts(bn), 2.5, "Warning")
									end
								end
								local bl = workspace and workspace:FindFirstChild("Ojnjwfgp")
								if bl then
									aK.LegacyTarget = bl
								end
								if bk - bf < 8.0 then
									return
								end
								bf = bk
								if ar("ADAutoRedeemCodes", _F) then
									local bm = aL.GetUnredeemedCodes()
									if #bm > 0 then
										local bn = bm[1]
										local bo = aK.RedeemCode(bn)
										if bo then
											aT("Code redeemed: " .. _ts(bn), 3, "Info")
										end
									end
								end
								if ar("ADAutoBuyBestDice", _F) then
									local bm = aL.GetOwnedDiceInfo()
									local bn = aL.GetMoneyAndGems()
									local bo = nil
									local bp = -1
									for bq, br in _pr(bm.catalog or {}) do
										if type(br) == "table" then
											local bs = _tn(br.price or br.cost) or 0
											if
												bs > bp
												and bs <= (bn.money or 0)
												and not (bm.owned and bm.owned[bq])
											then
												bp = bs
												bo = bq
											end
										end
									end
									if bo then
										if aK.BuyDice(bo) then
											aK.EquipDice(bo)
											aT("Dice bought: " .. _ts(bo), 3, "Info")
										end
									end
								end
							end,
						})
						_tin(S.StepHooks, {
							name = "AnimeDice_HopTimerAndStatReports",
							fn = function()
								if S.Unloaded then
									return
								end
								local bk = aS()
								if bk - bg >= 5.0 then
									bg = bk
									if ar("ADHopTimer", _F) then
										local bl = _tn(ar("ADHopDelay", am.ADHopDelay or 15)) or 15
										local bm = S.Framework.HopTimerStartedAt or S.Hooks.SessionStartedAt or bk
										if bk - bm >= _mx(60, bl * 60) then
											S.Framework.HopTimerStartedAt = bk
											aM.HopServer()
										end
									end
									if ar("ADHopWhenEmpty", _F) and au then
										local bl = #au:GetPlayers()
										if bl <= 1 then
											aM.HopServer()
										end
									end
								end
								if ar("ADStatReports", _F) and (bk - bh >= 300.0) then
									bh = bk
									aM.SendStatWebhook()
								end
							end,
						})
						_tin(S.UnloadHooks, function()
							aM.StopAllUserScripts()
							aJ.UnloadAllHooks()
						end)
					end
				end
			end)()
			if type(ah) == "function" then
				ah(ag)
			end
		end
		do
			local ah = (function()
				return function(ai)
					if type(ai) ~= "table" then
						return
					end
					local aj = ai.Library
					local ak = ai.Window
					local al = ai.Tabs or {}
					local S = ai.S or { StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, Unloaded = _F }
					local am = ai.State or {}
					local an = ai.Connections or {}
					local ao = ai.Players or game:GetService("Players")
					local ap = ai.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local aq = ai.RunService or game:GetService("RunService")
					local ar = ai.HttpService or game:GetService("HttpService")
					local as = workspace
					local at = ai.LocalPlayer or (ao and ao.LocalPlayer)
					local au = ai.safeCall
						or function(_, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							return _pc(fn, ...)
						end
					local av = ai.getFlag
						or function(aw, ax)
							if type(am) == "table" and am[aw] ~= nil then
								return am[aw]
							end
							local ay = aj and aj.Flags or {}
							if ay[aw] ~= nil then
								return ay[aw]
							end
							local az = aj and aj.Options and aj.Options[aw]
							if type(az) == "table" and az.Value ~= nil then
								return az.Value
							end
							return ax
						end
					ai.FarmExt = ai.FarmExt or {}
					local aw = ai.FarmExt
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					do
						local ax = {
							ADAutoRoll = _F,
							ADAutoHideRolls = _F,
							ADAutoBuyBestDice = _F,
							ADAutoEquipBestDice = _F,
							ADDiceCheck = 2.0,
							ADManualRollInterval = 0.35,
							ADAutoCollectMoney = _F,
							ADCollectDelay = 1.0,
							ADAutoPlaceBest = _F,
							ADPlaceCheck = 3.0,
							ADReplaceWorstWhenFull = _T,
							ADAutoUpgrades = _F,
							ADUpgradeCategories = { "Luck", "Roll Speed", "Unit Storage", "Fortune", "Money" },
							ADUpgradeDelay = 4.0,
							ADAutoRebirth = _F,
							ADRebirthDelay = 5.0,
							AutoClaimQuests = _F,
							ADAutoClaimQuests = _F,
							ADAutoPotion = _F,
							ADUseBestPotion = _T,
							ADPotionExtend = _T,
							__ADPotions = {},
							ADPotionCheck = 5.0,
							ADAutoRedeemCodes = _F,
							ADRedeemRetry = 300,
							ADRollAlerts = _F,
							ADRollWebhookUrl = "",
							ADRollMinChance = "1000",
							ADStatReports = _F,
							ADStatWebhookUrl = "",
							ADStatReportInterval = 300,
							ADStatFields = {
								"Money",
								"Gems",
								"Rolls",
								"Rebirths",
								"Luck",
								"Active Potions",
								"Collected Money",
							},
						}
						for ay, az in _pr(ax) do
							if am[ay] == nil then
								if type(az) == "table" then
									local aA = {}
									for i, aB in _ip(az) do
										aA[i] = aB
									end
									am[ay] = aA
								else
									am[ay] = az
								end
							end
						end
					end
					aw.Runtime = aw.Runtime
						or {
							RollFSM = {
								phase = "IDLE",
								status = "Idle",
								lastSyncAt = 0,
								lastManualRollAt = 0,
								lastHideCheckAt = 0,
								lastObservedRolls = 0,
								lastRollName = "",
								lastRollChance = 0,
								lastAutoRollState = nil,
								lastHideState = nil,
								hiddenConns = {},
								hiddenOriginals = {},
							},
							DiceFSM = {
								phase = "IDLE",
								status = "Idle",
								busy = _F,
								lastCheckAt = 0,
								lastCatalogAt = 0,
								equippedDice = "",
								currentLuck = 1,
								ownedDice = {},
								catalog = {},
								lastBoughtDice = "",
								lastEquippedDice = "",
								boughtCount = 0,
								equipCount = 0,
							},
							CollectFSM = {
								phase = "IDLE",
								status = "Idle",
								busy = _F,
								lastCollectAt = 0,
								lastSlotScanAt = 0,
								collectCount = 0,
								collectedMoney = 0,
								lastCurrencyMoney = nil,
								slotBalances = {},
								myPlot = nil,
							},
							PlaceFSM = {
								phase = "IDLE",
								status = "Idle",
								busy = _F,
								lastPlaceAt = 0,
								placedCount = 0,
								swappedCount = 0,
								occupiedSlots = 0,
								maxSlots = 0,
								lastError = "",
								cooldownUntil = 0,
							},
							UpgradeFSM = {
								phase = "IDLE",
								status = "Idle",
								busy = _F,
								lastCheckAt = 0,
								upgradedCount = 0,
								lastBoughtName = "",
								rejectedAt = {},
								catalog = {},
								lastCatalogAt = 0,
							},
							RebirthFSM = {
								phase = "IDLE",
								status = "Idle",
								busy = _F,
								lastCheckAt = 0,
								rebirthedCount = 0,
								currentRebirths = 0,
								nextRequirement = 0,
								canRebirth = _F,
							},
							QuestFSM = {
								phase = "IDLE",
								status = "Idle",
								busy = _F,
								lastCheckAt = 0,
								claimedCount = 0,
								lastClaimedName = "",
								pendingClaimable = 0,
							},
							PotionFSM = {
								phase = "IDLE",
								status = "Idle",
								busy = _F,
								lastCheckAt = 0,
								lastRefreshAt = 0,
								usedCount = 0,
								activeCount = 0,
								activeMap = {},
								catalog = {},
								displayToId = {},
								idToDisplay = {},
								selectedIds = {},
							},
							CodeFSM = {
								phase = "IDLE",
								status = "Idle",
								busy = _F,
								lastCheckAt = 0,
								redeemedCount = 0,
								totalCodes = 0,
								redeemedMap = {},
								lastRedeemedCode = "",
							},
							WebhookFSM = {
								phase = "IDLE",
								status = "Idle",
								busy = _F,
								lastStatPostAt = 0,
								rollPostsSent = 0,
								statPostsSent = 0,
								lastRollPostedKey = "",
								lastRollPostAt = 0,
								lastError = "",
							},
							GrowthStats = {
								sessionStartedAt = os.clock(),
								startMoney = nil,
								startGems = nil,
								startRolls = nil,
								startRebirths = nil,
								moneyCollected = 0,
								diceBought = 0,
								unitsPlaced = 0,
								unitsSwapped = 0,
								upgradesBought = 0,
								rebirthsDone = 0,
								questsClaimed = 0,
								potionsUsed = 0,
								codesRedeemed = 0,
							},
							ModuleCache = {},
							RemoteCache = {},
							TempConns = {},
							StatusLabels = {},
							RegisteredControls = {},
							LastLabelUpdateAt = 0,
						}
					local RT = aw.Runtime
					local ax = {}
					aw.Helpers = ax
					do
						local ay =
							{ k = 1e3, m = 1e6, b = 1e9, t = 1e12, qa = 1e15, qi = 1e18, sx = 1e21, sp = 1e24, oc = 1e27, no = 1e30, dc = 1e33 }
						local az = {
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
						function ax.ResolveExecGlobal(aA)
							if type(aA) ~= "string" or aA == "" then
								return nil
							end
							local aB = (type(getgenv) == "function" and getgenv)
								or (type(_G) == "table" and _rg(_G, "getgenv"))
							if type(aB) == "function" then
								local ok, aC = _pc(aB)
								if ok and type(aC) == "table" then
									local v = _rg(aC, aA)
									if v ~= nil then
										return v
									end
								end
							end
							if type(getfenv) == "function" then
								local aC, aD = _pc(getfenv, 0)
								if aC and type(aD) == "table" then
									local fv = _rg(aD, aA)
									if fv ~= nil then
										return fv
									end
								end
							end
							if type(_G) == "table" then
								local aC = _rg(_G, aA)
								if aC ~= nil then
									return aC
								end
							end
							return nil
						end
						function ax.TrackConn(aA)
							if aA ~= nil then
								_tin(RT.TempConns, aA)
							end
							return aA
						end
						function ax.DisconnectConn(aA)
							if aA == nil then
								return
							end
							if
								_tf(aA) == "RBXScriptConnection" or (
									type(aA) == "table" and type(aA.Disconnect) == "function"
								)
							then
								_pc(function()
									aA:Disconnect()
								end)
							end
						end
						function ax.Notify(aA, aB, aC, aD)
							if aj and type(aj.Notify) == "function" then
								_pc(function()
									aj:Notify({
										Title = _ts(aA or "Anime Dice"),
										Description = _ts(aB or ""),
										Type = aC or "Info",
										Time = _tn(aD) or 3,
									})
								end)
							end
						end
						function ax.Trim(aA)
							return _ts(aA or ""):match("^%s*(.-)%s*$") or ""
						end
						function ax.ParseNumber(aA)
							if type(aA) == "number" then
								if aA ~= aA then
									return 0
								end
								return aA
							end
							local aB = _ts(aA or ""):lower():gsub(",", ""):gsub("%s+", "")
							if aB == "" then
								return 0
							end
							local aC = aB:match("^1in(.+)$")
							if aC then
								aB = aC
							end
							if type(ai.parseSuffixNumber) == "function" then
								local aD = ai.parseSuffixNumber(aB)
								if type(aD) == "number" and aD > 0 then
									return aD
								end
							end
							local aD, aE = aB:match("^([%d%.]+)([a-z]*)$")
							local n = _tn(aD)
							if not n then
								return _tn(aB) or 0
							end
							local aF = ay[aE] or 1
							return n * aF
						end
						function ax.FormatNumber(aA)
							local n = _tn(aA) or 0
							if n < 0 then
								return "-" .. ax.FormatNumber(-n)
							end
							if n < 1000 then
								if _mf(n) == n then
									return _ts(n)
								end
								return _sf("%.2f", n)
							end
							for _, aB in _ip(az) do
								local aC = aB[1]
								local aD = aB[2]
								if n >= aC then
									local aE = n / aC
									if aE >= 100 then
										return _sf("%.0f%s", aE, aD)
									elseif aE >= 10 then
										return _sf("%.1f%s", aE, aD)
									else
										return _sf("%.2f%s", aE, aD)
									end
								end
							end
							return _ts(_mf(n))
						end
						function ax.FormatDuration(aA)
							local s = _mx(0, _mf(_tn(aA) or 0))
							local h = _mf(s / 3600)
							local m = _mf((s % 3600) / 60)
							local aB = s % 60
							if h > 0 then
								return _sf("%dh %dm %ds", h, m, aB)
							elseif m > 0 then
								return _sf("%dm %ds", m, aB)
							else
								return _sf("%ds", aB)
							end
						end
						function ax.GetCharacter()
							if type(ai.getCharacter) == "function" then
								local ch = ai.getCharacter()
								if ch then
									return ch
								end
							end
							if not at then
								return nil
							end
							return at.Character
						end
						function ax.GetRoot()
							if type(ai.getRoot) == "function" then
								local r = ai.getRoot()
								if r then
									return r
								end
							end
							local ch = ax.GetCharacter()
							return ch and ch:FindFirstChild("HumanoidRootPart") or nil
						end
						function ax.GetPlayerGui()
							if not at then
								return nil
							end
							return at:FindFirstChild("PlayerGui")
						end
						function ax.SafeRequire(aA)
							if _tf(aA) ~= "Instance" or not aA:IsA("ModuleScript") then
								return nil
							end
							local aB = RT.ModuleCache[aA]
							if aB ~= nil then
								if aB == _F then
									return nil
								end
								return aB
							end
							local aC = ax.ResolveExecGlobal("require") or require
							if type(aC) ~= "function" then
								RT.ModuleCache[aA] = _F
								return nil
							end
							local ok, aD = _pc(aC, aA)
							if ok and aD ~= nil then
								RT.ModuleCache[aA] = aD
								return aD
							end
							RT.ModuleCache[aA] = _F
							return nil
						end
						function ax.FindModule(aA, aB)
							if type(RT.ModuleCache[aA]) == "table" or type(RT.ModuleCache[aA]) == "function" then
								return RT.ModuleCache[aA]
							end
							if not ap then
								return nil
							end
							if type(aB) == "table" and #aB > 0 then
								local aC = ap
								for _, aD in _ip(aB) do
									aC = aC and aC:FindFirstChild(aD)
									if not aC then
										break
									end
								end
								if aC and aC:IsA("ModuleScript") then
									local aD = ax.SafeRequire(aC)
									if aD ~= nil then
										RT.ModuleCache[aA] = aD
										return aD
									end
								end
							end
							local aC = ap:FindFirstChild(aA, _T)
							if aC and aC:IsA("ModuleScript") then
								local aD = ax.SafeRequire(aC)
								if aD ~= nil then
									RT.ModuleCache[aA] = aD
									return aD
								end
							end
							return nil
						end
						function ax.GetDataController()
							local dc =
								ax.FindModule("DataController", { "Framework", "Features", "Ilyl", "DataController" })
							if dc then
								return dc
							end
							return ax.FindModule("DataController")
						end
						function ax.GetUnitController()
							local uc = ax.FindModule(
								"UnitController",
								{ "Framework", "Features", "Inventory", "Kinds", "Unit", "UnitController" }
							)
							if uc then
								return uc
							end
							return ax.FindModule("UnitController")
						end
						function ax.GetUnitUtil()
							return ax.FindModule(
								"UnitUtil",
								{ "Framework", "Features", "Inventory", "Kinds", "Unit", "UnitUtil" }
							) or ax.FindModule("UnitUtil")
						end
						function ax.GetDiceMod()
							return ax.FindModule("DiceMod", { "Framework", "Features", "Dice", "DiceMod" })
								or ax.FindModule("DiceMod")
								or ax.FindModule("DiceConfig")
						end
						function ax.GetBoostConfig()
							return ax.FindModule(
								"BoostConfig",
								{ "Framework", "Features", "Inventory", "Kinds", "Boost", "BoostConfig" }
							) or ax.FindModule("BoostConfig")
						end
						function ax.GetEntryRegistry()
							return ax.FindModule(
								"EntryRegistry",
								{ "Framework", "Features", "Inventory", "EntryRegistry" }
							) or ax.FindModule("EntryRegistry")
						end
						function ax.GetBuffCtrl()
							return ax.FindModule("BuffCtrl", { "Framework", "Features", "Buffs", "BuffCtrl" })
								or ax.FindModule("BuffCtrl")
								or ax.FindModule("BuffController")
						end
						function ax.GetQuestConfig()
							return ax.FindModule("QuestConfig", { "Framework", "Features", "Quests", "QuestConfig" })
								or ax.FindModule("QuestConfig")
						end
						function ax.GetMonetConfig()
							return ax.FindModule(
								"MonetConfig",
								{ "Framework", "Features", "Monetization", "MonetConfig" }
							) or ax.FindModule("MonetConfig") or ax.FindModule("MonetizationConfig")
						end
						function ax.GetPlotConfig()
							return ax.FindModule("PlotConfig", { "Framework", "Features", "Wkhs", "PlotConfig" })
								or ax.FindModule("PlotConfig")
						end
						function ax.GetRebirthModule()
							return ax.FindModule("Rebirths", { "Framework", "Features", "Rebirth", "Rebirths" })
								or ax.FindModule("Rebirths")
								or ax.FindModule("RebirthConfig")
						end
						function ax.GetUpgradesModule()
							return ax.FindModule("Upgrades", { "Framework", "Features", "Upgrades", "Upgrades" })
								or ax.FindModule("Upgrades")
								or ax.FindModule("UpgradeConfig")
						end
						function ax.CallController(aA, aB, ...)
							if type(aA) ~= "table" then
								return nil
							end
							local fn = aA[aB]
							if type(fn) ~= "function" then
								return nil
							end
							local aC = { ... }
							local ok, aD = _pc(function()
								return fn(table.unpack(aC))
							end)
							if ok and aD ~= nil then
								return aD
							end
							local aE, aF = _pc(function()
								return fn(aA, table.unpack(aC))
							end)
							if aE and aF ~= nil then
								return aF
							end
							return nil
						end
						function ax.FindRemote(aA, aB)
							local aC = _ts(aA) .. "." .. _ts(aB)
							local aD = RT.RemoteCache[aC]
							if aD and _tf(aD) == "Instance" and aD.Parent then
								return aD
							end
							if type(ai.getServiceSignal) == "function" then
								local ok, aE = _pc(ai.getServiceSignal, aA, aB)
								if ok and aE then
									RT.RemoteCache[aC] = aE
									return aE
								end
							end
							if not ap then
								return nil
							end
							local function aE(aF)
								if not aF then
									return nil
								end
								for _, aG in _ip(aF:GetDescendants()) do
									if aG.Name == aA then
										local aH = aG:FindFirstChild(aB, _T)
										if
											aH
											and (
												aH:IsA("RemoteEvent")
												or aH:IsA("RemoteFunction")
												or aH:IsA("UnreliableRemoteEvent")
												or aH:IsA("BindableEvent")
												or aH:IsA("BindableFunction")
											)
										then
											return aH
										end
										for _, aI in _ip({ "RF", "RE", "Events", "Functions" }) do
											local aJ = aG:FindFirstChild(aI)
											local t = aJ and aJ:FindFirstChild(aB)
											if t then
												return t
											end
										end
										if aH and not aH:IsA("Folder") and not aH:IsA("ModuleScript") then
											return aH
										end
									end
								end
								return nil
							end
							for _, aF in _ip({ "Packages", "Remotes", "Events", "Network", "Services", "Shared" }) do
								local aG = aE(ap:FindFirstChild(aF))
								if aG then
									RT.RemoteCache[aC] = aG
									return aG
								end
							end
							local aF = aE(ap)
							if aF then
								RT.RemoteCache[aC] = aF
								return aF
							end
							return nil
						end
						function ax.InvokeRemote(aA, aB, ...)
							local aC = { ... }
							local aD = ax.FindRemote(aA, aB)
							if aD then
								if _tf(aD) == "Instance" then
									if aD:IsA("RemoteEvent") then
										local ok, aE = _pc(function()
											aD:FireServer(table.unpack(aC))
										end)
										return ok, aE
									elseif aD:IsA("RemoteFunction") then
										local ok, aE = _pc(function()
											return aD:InvokeServer(table.unpack(aC))
										end)
										return ok, aE
									elseif aD:IsA("BindableEvent") then
										local ok, aE = _pc(function()
											aD:Fire(table.unpack(aC))
										end)
										return ok, aE
									elseif aD:IsA("BindableFunction") then
										local ok, aE = _pc(function()
											return aD:Invoke(table.unpack(aC))
										end)
										return ok, aE
									end
								elseif type(aD) == "table" and type(aD.Fire) == "function" then
									local ok, aE = _pc(function()
										return aD:Fire(table.unpack(aC))
									end)
									return ok, aE
								end
							end
							if type(ai.fireService) == "function" then
								local ok, aE = _pc(ai.fireService, aA, aB, table.unpack(aC))
								return ok, aE
							end
							return _F, "remote missing"
						end
						function ax.FireTouch(aA)
							if _tf(aA) ~= "Instance" or not aA:IsA("BasePart") then
								return _F
							end
							local aB = ax.GetRoot()
							if not aB then
								return _F
							end
							local aC = ax.ResolveExecGlobal("firetouchinterest")
							if type(aC) ~= "function" then
								return _F
							end
							local aD = _pc(aC, aB, aA, 0)
							local aE = _pc(aC, aB, aA, 1)
							return aD or aE
						end
						function ax.FirePrompt(aA)
							if _tf(aA) ~= "Instance" then
								return _F
							end
							local aB = aA:IsA("ProximityPrompt") and aA
								or aA:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not aB then
								return _F
							end
							local aC = ax.ResolveExecGlobal("fireproximityprompt")
							if type(aC) ~= "function" then
								return _F
							end
							local ok = _pc(aC, aB)
							return ok
						end
						function ax.FireGuiButton(aA)
							if _tf(aA) ~= "Instance" then
								return _F
							end
							local aB = ax.ResolveExecGlobal("getconnections")
							if type(aB) ~= "function" then
								return _F
							end
							local aC = _F
							for _, aD in _ip({ "Activated", "MouseButton1Click" }) do
								local aE, aF = _pc(function()
									return aA[aD]
								end)
								if aE and aF then
									local aG, aH = _pc(aB, aF)
									if aG and type(aH) == "table" then
										for _, aI in _ip(aH) do
											if type(aI) == "table" or _tf(aI) == "userdata" then
												local aJ = _pc(function()
													if type(aI.Fire) == "function" then
														aI:Fire()
													elseif type(aI.Function) == "function" then
														aI.Function()
													end
												end)
												if aJ then
													aC = _T
												end
											end
										end
									end
								end
							end
							return aC
						end
						function ax.ReadLeaderstat(aA)
							if not at then
								return nil
							end
							local ls = at:FindFirstChild("leaderstats")
							if ls then
								for _, n in _ip(aA) do
									local aB = ls:FindFirstChild(n)
									if
										aB and (aB:IsA("IntValue") or aB:IsA("NumberValue") or aB:IsA("StringValue"))
									then
										return ax.ParseNumber(aB.Value)
									end
								end
							end
							for _, n in _ip(aA) do
								local aB = at:GetAttribute(n)
								if aB ~= nil then
									return ax.ParseNumber(aB)
								end
							end
							return nil
						end
						function ax.ReadMoney()
							local dc = ax.GetDataController()
							if dc then
								for _, aA in _ip({ "Money", "GetMoney", "Cash", "GetCash" }) do
									local aB = ax.CallController(dc, aA)
									if aB ~= nil then
										return ax.ParseNumber(aB)
									end
								end
							end
							local aA = ax.ReadLeaderstat({ "Money", "Cash", "Yen", "Coins" })
							if aA ~= nil then
								return aA
							end
							return 0
						end
						function ax.ReadGems()
							local dc = ax.GetDataController()
							if dc then
								for _, aA in _ip({ "Gems", "GetGems", "Diamonds" }) do
									local aB = ax.CallController(dc, aA)
									if aB ~= nil then
										return ax.ParseNumber(aB)
									end
								end
							end
							local aA = ax.ReadLeaderstat({ "Gems", "Diamonds", "Gem" })
							if aA ~= nil then
								return aA
							end
							return 0
						end
						function ax.ReadRolls()
							local dc = ax.GetDataController()
							if dc then
								for _, aA in _ip({ "Rolls", "GetRolls", "TotalRolls" }) do
									local aB = ax.CallController(dc, aA)
									if aB ~= nil then
										return ax.ParseNumber(aB)
									end
								end
							end
							local aA = ax.ReadLeaderstat({ "Rolls", "TotalRolls" })
							if aA ~= nil then
								return aA
							end
							return 0
						end
						function ax.ReadRebirths()
							local dc = ax.GetDataController()
							if dc then
								for _, aA in _ip({ "Rebirths", "GetRebirths", "Rebirth" }) do
									local aB = ax.CallController(dc, aA)
									if aB ~= nil then
										return ax.ParseNumber(aB)
									end
								end
							end
							local aA = ax.ReadLeaderstat({ "Rebirths", "Rebirth" })
							if aA ~= nil then
								return aA
							end
							return 0
						end
						function ax.ReadLuck()
							local aA = 1
							local dc = ax.GetDataController()
							local aB = ax.GetDiceMod()
							if dc and type(aB) == "table" then
								local aC = ax.CallController(dc, "Dice") or ax.CallController(dc, "GetDice")
								local aD = ax.CallController(aB, "GetAll") or aB
								if type(aC) == "string" and type(aD) == "table" and type(aD[aC]) == "table" then
									aA = _tn(aD[aC].luck) or 1
								end
							end
							local aC = ax.GetBuffCtrl()
							if aC then
								local aD = ax.CallController(aC, "GetBuff", "Luck")
								if _tn(aD) and _tn(aD) > 0 then
									aA = aA + _tn(aD)
								end
							end
							return aA
						end
						function ax.CaptureSessionBaselines()
							local gs = RT.GrowthStats
							if gs.startMoney == nil then
								gs.startMoney = ax.ReadMoney()
							end
							if gs.startGems == nil then
								gs.startGems = ax.ReadGems()
							end
							if gs.startRolls == nil then
								gs.startRolls = ax.ReadRolls()
							end
							if gs.startRebirths == nil then
								gs.startRebirths = ax.ReadRebirths()
							end
						end
					end
					local ay = {}
					aw.Plot = ay
					do
						local function az(aA)
							if _tf(aA) ~= "Instance" or not at then
								return _F
							end
							local aB = at.Name
							local aC = at.UserId
							if aA.Name == aB or aA.Name == _ts(aC) then
								return _T
							end
							for _, aD in _ip({ "Owner", "OwnerId", "UserId", "Player", "OwnerName" }) do
								local aE = aA:GetAttribute(aD)
								if aE ~= nil and (aE == aB or aE == aC or _ts(aE) == aB or _ts(aE) == _ts(aC)) then
									return _T
								end
							end
							for _, aD in _ip({ "Owner", "Player", "OwnerValue", "UserId" }) do
								local aE = aA:FindFirstChild(aD)
								if aE and (aE:IsA("StringValue") or aE:IsA("IntValue") or aE:IsA("ObjectValue")) then
									local v = aE.Value
									if v == at or v == aB or v == aC or _ts(v) == aB then
										return _T
									end
								end
							end
							return _F
						end
						function ay.FindMyPlot()
							local aA = RT.CollectFSM.myPlot
							if aA and _tf(aA) == "Instance" and aA.Parent and az(aA) then
								return aA
							end
							if type(ai.findMyPlot) == "function" then
								local ok, p = _pc(ai.findMyPlot)
								if ok and _tf(p) == "Instance" and p.Parent then
									RT.CollectFSM.myPlot = p
									return p
								end
							end
							local aB = as:FindFirstChild("Plots")
							if not aB then
								return nil
							end
							local aC = aB:FindFirstChild("Claimed")
							local aD = aC and { aC, aB } or { aB }
							for _, aE in _ip(aD) do
								for _, aF in _ip(aE:GetChildren()) do
									if az(aF) then
										RT.CollectFSM.myPlot = aF
										return aF
									end
								end
							end
							local aE = ax.GetRoot()
							if aE then
								local aF = nil
								local aG = 85
								for _, aH in _ip(aD) do
									for _, aI in _ip(aH:GetChildren()) do
										if aI:IsA("Model") or aI:IsA("Folder") then
											local aJ = aI:FindFirstChildWhichIsA("BasePart", _T)
											if aJ then
												local d = (aJ.Position - aE.Position).Magnitude
												if d < aG then
													aG = d
													aF = aI
												end
											end
										end
									end
								end
								if aF then
									RT.CollectFSM.myPlot = aF
									return aF
								end
							end
							return nil
						end
						function ay.GetMaxSlots()
							local aA = ax.GetPlotConfig()
							local dc = ax.GetDataController()
							if aA then
								local aB = ax.CallController(aA, "GetMaxSlots")
								if _tn(aB) and _tn(aB) > 0 then
									return _mf(_tn(aB))
								end
							end
							if dc then
								local aB = ax.CallController(dc, "MaxSlots") or ax.CallController(dc, "GetMaxSlots")
								if _tn(aB) and _tn(aB) > 0 then
									return _mf(_tn(aB))
								end
							end
							local aB = ay.FindMyPlot()
							if aB then
								local aC = aB:FindFirstChild("Slots")
									or aB:FindFirstChild("Pads")
									or aB:FindFirstChild("Units")
								if aC then
									local aD = #aC:GetChildren()
									if aD > 0 then
										return aD
									end
								end
							end
							return 12
						end
						local function aA(aB)
							if _tf(aB) ~= "Instance" then
								return 0
							end
							for _, aC in _ip({ "Balance", "balance", "Money", "Cash", "StoredMoney", "Pending" }) do
								local aD = aB:GetAttribute(aC)
								if aD ~= nil then
									local n = ax.ParseNumber(aD)
									if n > 0 then
										return n
									end
								end
							end
							for _, aC in _ip(aB:GetDescendants()) do
								if aC:IsA("NumberValue") or aC:IsA("IntValue") or aC:IsA("StringValue") then
									local aD = aC.Name:lower()
									if
										aD:find("balance")
										or aD:find("money")
										or aD:find("cash")
										or aD:find("stored")
									then
										local n = ax.ParseNumber(aC.Value)
										if n > 0 then
											return n
										end
									end
								elseif aC:IsA("TextLabel") then
									local aD = _ts(aC.Text or "")
									if aD:find("%$") or aD:lower():find("collect") then
										local aE = aD:gsub("[^%d%.%a]", "")
										local n = ax.ParseNumber(aE)
										if n > 0 then
											return n
										end
									end
								end
							end
							return 0
						end
						function ay.GetPlotState()
							local aB = {}
							local aC = {}
							local aD = ay.FindMyPlot()
							local dc = ax.GetDataController()
							local aE = dc
								and (
									ax.CallController(dc, "Plot")
									or ax.CallController(dc, "GetPlot")
									or ax.CallController(dc, "PlacedUnits")
								)
							if type(aE) == "table" then
								for k, aF in _pr(aE) do
									local aG = _ts(k)
									local aH = 0
									local aI = 0
									local aJ = nil
									local aK = nil
									if type(aF) == "table" then
										aH = ax.ParseNumber(aF.balance or aF.Balance or aF.money or aF.Money or 0)
										aI = ax.ParseNumber(aF.income or aF.Income or aF.cps or 0)
										aJ = aF.uid or aF.id or aF.unitId or aF.UnitId
										aK = aF.name or aF.Name or aF.unitName
									end
									local aL = {
										slotKey = aG,
										slotIndex = _tn(k) or 0,
										balance = aH,
										income = aI,
										unitId = aJ,
										unitName = aK,
										occupied = (aJ ~= nil or (type(aK) == "string" and aK ~= "")),
										instance = nil,
									}
									aC[aG] = aL
									_tin(aB, aL)
								end
							end
							if aD then
								local aF = aD:FindFirstChild("Slots") or aD:FindFirstChild("Pads") or aD
								for _, aG in _ip(aF:GetChildren()) do
									local aH = aG.Name:match("(%d+)") or aG.Name
									local aI = aC[aH] or aC[aG.Name]
									local aJ = aA(aG)
									local aK = aG:GetAttribute("Unit")
										or aG:GetAttribute("UnitName")
										or aG:GetAttribute("Occupied")
									local aL = ax.ParseNumber(aG:GetAttribute("Income") or aG:GetAttribute("CPS") or 0)
									if aI then
										aI.instance = aG
										if aJ > aI.balance then
											aI.balance = aJ
										end
										if aL > aI.income then
											aI.income = aL
										end
										if not aI.occupied and aK ~= nil and aK ~= _F and aK ~= "" then
											aI.occupied = _T
											aI.unitName = _ts(aK)
										end
									else
										local aM = _tn(aH)
										if
											aM
											or aG:FindFirstChildWhichIsA("TouchTransmitter", _T)
											or aG:FindFirstChildWhichIsA("ProximityPrompt", _T)
										then
											local aN = {
												slotKey = aH,
												slotIndex = aM or (#aB + 1),
												balance = aJ,
												income = aL,
												unitId = aG:GetAttribute("UnitId") or aG:GetAttribute("Uid"),
												unitName = aK and _ts(aK) or nil,
												occupied = (aK ~= nil and aK ~= _F and aK ~= ""),
												instance = aG,
											}
											aC[aH] = aN
											_tin(aB, aN)
										end
									end
								end
							end
							table.sort(aB, function(a, b)
								return (_tn(a.slotIndex) or 0) < (_tn(b.slotIndex) or 0)
							end)
							return aB, aC
						end
						function ay.GetOwnedUnits()
							local aB = {}
							local dc = ax.GetDataController()
							local uc = ax.GetUnitController()
							local aC = nil
							if dc then
								aC = ax.CallController(dc, "Units")
									or ax.CallController(dc, "GetUnits")
									or ax.CallController(dc, "Inventory")
							end
							if type(aC) ~= "table" and uc then
								aC = ax.CallController(uc, "GetAll") or ax.CallController(uc, "GetOwned")
							end
							if type(aC) ~= "table" then
								return aB
							end
							for aD, aE in _pr(aC) do
								if type(aE) == "table" then
									local aF = aE.name or aE.Name or aE.unit or aE.id or _ts(aD)
									local aG = _tn(aE.level or aE.Level or 1) or 1
									local aH = ax.ParseNumber(aE.income or aE.Income or aE.moneyPerSec or aE.cps or 0)
									if aH <= 0 and uc then
										local aI = ax.CallController(uc, "GetIncome", aE)
											or ax.CallController(uc, "GetUnitIncome", aF, aE)
										if aI ~= nil then
											aH = ax.ParseNumber(aI)
										end
									end
									if aH <= 0 then
										local aI = ax.ParseNumber(aE.chance or aE.rarity or 0)
										aH = aI > 0 and aI or aG
									end
									_tin(
										aB,
										{
											uid = aE.uid or aE.id or aD,
											name = _ts(aF),
											level = aG,
											income = aH,
											placed = (aE.placed == _T or aE.slot ~= nil or aE.Slot ~= nil),
											slot = aE.slot or aE.Slot,
											locked = (aE.locked == _T or aE.Locked == _T),
											raw = aE,
										}
									)
								end
							end
							table.sort(aB, function(a, b)
								if a.income ~= b.income then
									return a.income > b.income
								end
								return a.level > b.level
							end)
							return aB
						end
						function ay.CollectAllMoney(aB)
							local aC = RT.CollectFSM
							if aC.busy then
								return _F
							end
							if not aB and not av("ADAutoCollectMoney", _F) then
								return _F
							end
							aC.busy = _T
							aC.phase = "COLLECTING"
							aC.status = "Scanning plot..."
							local aD = 0
							local aE = _F
							local aF = _pc(function()
								local aG = ax.ReadMoney()
								if aC.lastCurrencyMoney == nil then
									aC.lastCurrencyMoney = aG
								end
								local aH = ay.FindMyPlot()
								local aI, aJ = ay.GetPlotState()
								aC.slotBalances = aJ
								local aK = 0
								for _, aL in _ip(aI) do
									if not aB and not av("ADAutoCollectMoney", _F) then
										break
									end
									if S.Unloaded then
										break
									end
									if aL.balance > 0 then
										aK = aK + aL.balance
										if aL.slotKey ~= "" then
											ax.InvokeRemote(
												"PlotService",
												"InteractSlot",
												aL.slotIndex > 0 and aL.slotIndex or aL.slotKey
											)
											ax.InvokeRemote(
												"PlotService",
												"Collect",
												aL.slotIndex > 0 and aL.slotIndex or aL.slotKey
											)
										end
									end
									if aL.instance then
										for _, aM in _ip(aL.instance:GetDescendants()) do
											if
												aM:IsA("TouchTransmitter")
												and aM.Parent
												and aM.Parent:IsA("BasePart")
											then
												if ax.FireTouch(aM.Parent) then
													aE = _T
												end
											elseif aM:IsA("ProximityPrompt") then
												ax.FirePrompt(aM)
											end
										end
									end
								end
								if aH then
									for _, aL in _ip(aH:GetDescendants()) do
										if aL:IsA("TouchTransmitter") and aL.Parent and aL.Parent:IsA("BasePart") then
											if ax.FireTouch(aL.Parent) then
												aE = _T
											end
										end
									end
								end
								ax.InvokeRemote("PlotService", "CollectAll")
								local aL = ax.ReadMoney()
								aD = _mx(0, aL - aG)
								if aD <= 0 and aK > 0 then
									aD = aK
								end
								aC.lastCurrencyMoney = aL
								if aD > 0 then
									aC.collectedMoney = aC.collectedMoney + aD
									RT.GrowthStats.moneyCollected = RT.GrowthStats.moneyCollected + aD
								end
								aC.collectCount = aC.collectCount + 1
								aC.lastCollectAt = os.clock()
								aC.status = _sf(
									"Collected %s (pads=%s)",
									ax.FormatNumber(aC.collectedMoney),
									aE and "yes" or "remote"
								)
							end)
							aC.phase = "READY"
							aC.busy = _F
							return aF, aD
						end
						function ay.PlaceBestUnits(aB)
							local aC = RT.PlaceFSM
							if aC.busy then
								return _F
							end
							if not aB and not av("ADAutoPlaceBest", _F) then
								return _F
							end
							if not aB and os.clock() < aC.cooldownUntil then
								return _F
							end
							aC.busy = _T
							aC.phase = "PLACING"
							aC.status = "Evaluating units..."
							local aD = _F
							local aE = _pc(function()
								local aF = ay.GetOwnedUnits()
								local aG = ay.GetPlotState()
								local aH = ay.GetMaxSlots()
								aC.maxSlots = aH
								local aI = 0
								local aJ = {}
								local aK = {}
								for _, aL in _ip(aG) do
									if aL.occupied then
										aI = aI + 1
										_tin(aK, aL)
									else
										_tin(aJ, aL)
									end
								end
								aC.occupiedSlots = aI
								local aL = {}
								for _, u in _ip(aF) do
									if not u.placed then
										_tin(aL, u)
									end
								end
								local aM = _F
								if #aL > 0 and #aJ > 0 then
									local aN = _mn(#aL, #aJ)
									for i = 1, aN do
										local u = aL[i]
										local s = aJ[i]
										local aO = s.slotIndex > 0 and s.slotIndex or s.slotKey
										local ok, aP = ax.InvokeRemote("PlotService", "PlaceUnit", u.uid, aO)
										if not ok then
											ok, aP = ax.InvokeRemote("PlotService", "InteractSlot", aO, u.uid)
										end
										if ok and aP ~= _F then
											aC.placedCount = aC.placedCount + 1
											RT.GrowthStats.unitsPlaced = RT.GrowthStats.unitsPlaced + 1
											aC.status = "Placed: " .. _ts(u.name)
											aD = _T
										elseif aP == _F or (type(aP) == "string" and aP:lower():find("refus")) then
											aC.lastError = "Place FAILED (server refused): " .. _ts(aP)
											aC.cooldownUntil = os.clock() + 10
											aM = _T
											break
										end
									end
								end
								if not aM and av("ADReplaceWorstWhenFull", _T) and #aL > 0 and #aK > 0 then
									table.sort(aK, function(a, b)
										return (a.income or 0) < (b.income or 0)
									end)
									local aN = aK[1]
									local aO = aL[1]
									if aN and aO and aO.income > (aN.income or 0) * 1.01 then
										local aP = aN.slotIndex > 0 and aN.slotIndex or aN.slotKey
										ax.InvokeRemote("PlotService", "RemoveUnit", aP)
										local aQ, aR = ax.InvokeRemote("PlotService", "PlaceUnit", aO.uid, aP)
										if aQ and aR ~= _F then
											aC.swappedCount = aC.swappedCount + 1
											RT.GrowthStats.unitsSwapped = RT.GrowthStats.unitsSwapped + 1
											aC.status = "Swapped slot " .. _ts(aP) .. " -> " .. _ts(aO.name)
											aD = _T
										end
									end
								end
								if not aD and not aM and #aG == 0 then
									local aN = ax.InvokeRemote("PlotService", "PlaceBest")
									if not aN then
										ax.InvokeRemote("UnitService", "EquipBest")
										ax.InvokeRemote("PlotService", "EquipBest")
									end
									aC.status = "Requested EquipBest"
								elseif not aD and not aM then
									aC.status = _sf("Optimal (%d/%d slots)", aI, aH)
								end
							end)
							aC.lastPlaceAt = os.clock()
							aC.phase = "READY"
							aC.busy = _F
							return aE and aD or _F
						end
					end
					local az = {}
					aw.DiceRoll = az
					do
						function az.RefreshDiceCatalog()
							local aA = RT.DiceFSM
							local dc = ax.GetDataController()
							local aB = ax.GetDiceMod()
							if dc then
								local eq = ax.CallController(dc, "Dice") or ax.CallController(dc, "GetDice")
								if type(eq) == "string" and eq ~= "" then
									aA.equippedDice = eq
								end
								local aC = ax.CallController(dc, "OwnedDice") or ax.CallController(dc, "GetOwnedDice")
								if type(aC) == "table" then
									aA.ownedDice = aC
								end
							end
							local aC = {}
							if type(aB) == "table" then
								local aD = ax.CallController(aB, "GetAll") or aB
								if type(aD) == "table" then
									for aE, aF in _pr(aD) do
										if type(aF) == "table" and type(aE) == "string" then
											local aG = _tn(aF.luck or aF.Luck) or 1
											local aH = ax.ParseNumber(aF.price or aF.Price or aF.cost or aF.Cost or 0)
											_tin(
												aC,
												{ name = aE, luck = aG, price = aH, order = _tn(aF.order or aF.Order)
													or aG, raw = aF }
											)
											if aE == aA.equippedDice then
												aA.currentLuck = aG
											end
										end
									end
								end
							end
							table.sort(aC, function(a, b)
								if a.luck ~= b.luck then
									return a.luck > b.luck
								end
								return a.price > b.price
							end)
							aA.catalog = aC
							aA.lastCatalogAt = os.clock()
							return aC
						end
						function az.GetBestOwnedDice()
							local aA = RT.DiceFSM
							local aB = nil
							local aC = -1
							local aD = {}
							for _, d in _ip(aA.catalog) do
								aD[d.name] = d
							end
							for k, v in _pr(aA.ownedDice) do
								local aE = (type(k) == "string" and (v == _T or (type(v) == "number" and v > 0))) and k
									or (type(v) == "string" and v)
									or nil
								if aE then
									local aF = aD[aE]
									local aG = aF and aF.luck or 0
									if aG > aC then
										aC = aG
										aB = aE
									end
								end
							end
							return aB, aC
						end
						function az.GetBestAffordableDice()
							local aA = RT.DiceFSM
							local aB = ax.ReadMoney()
							local _, aC = az.GetBestOwnedDice()
							local aD = {}
							for k, v in _pr(aA.ownedDice) do
								if type(k) == "string" and v then
									aD[k] = _T
								elseif type(v) == "string" then
									aD[v] = _T
								end
							end
							for _, aE in _ip(aA.catalog) do
								if not aD[aE.name] and aE.price > 0 and aE.price <= aB and aE.luck > aC then
									return aE
								end
							end
							return nil
						end
						function az.StepDiceShop(aA)
							local aB = RT.DiceFSM
							if aB.busy then
								return _F
							end
							local aC = aA or av("ADAutoBuyBestDice", _F)
							local aD = aA or av("ADAutoEquipBestDice", _F)
							if not aC and not aD then
								return _F
							end
							aB.busy = _T
							aB.phase = "CHECKING"
							az.RefreshDiceCatalog()
							local aE = ax.ReadMoney()
							if aC then
								local aF = az.GetBestAffordableDice()
								if aF then
									local ok, aG = ax.InvokeRemote("DiceShopService", "BuyDice", aF.name)
									if ok and aG ~= _F then
										aB.ownedDice[aF.name] = _T
										aB.lastBoughtDice = aF.name
										aB.boughtCount = aB.boughtCount + 1
										RT.GrowthStats.diceBought = RT.GrowthStats.diceBought + 1
										aB.status = "Dice bought: " .. aF.name
										ax.Notify(
											"Dice Shop",
											"Dice bought: " .. aF.name .. " (luck " .. _ts(aF.luck) .. ")",
											"Success",
											2.5
										)
									end
								end
							end
							if aD then
								local aF, aG = az.GetBestOwnedDice()
								if aF and aF ~= aB.equippedDice then
									local ok, aH = ax.InvokeRemote("DiceShopService", "EquipDice", aF)
									if ok and aH ~= _F then
										aB.equippedDice = aF
										aB.currentLuck = aG
										aB.lastEquippedDice = aF
										aB.equipCount = aB.equipCount + 1
										aB.status = "Equipped: " .. aF .. " (luck " .. _ts(aG) .. ")"
									end
								elseif aB.equippedDice ~= "" then
									aB.status = _sf(
										"Equipped %s (luck %s | %s)",
										aB.equippedDice,
										_ts(aB.currentLuck),
										ax.FormatNumber(aE)
									)
								end
							end
							aB.lastCheckAt = os.clock()
							aB.phase = "READY"
							aB.busy = _F
							return _T
						end
						local function aA()
							local rf = RT.RollFSM
							for _, aB in _ip(rf.hiddenConns) do
								ax.DisconnectConn(aB)
							end
							table.clear(rf.hiddenConns)
						end
						local function aB(aC)
							if _tf(aC) ~= "Instance" then
								return
							end
							local rf = RT.RollFSM
							if aC:IsA("ScreenGui") then
								if rf.hiddenOriginals[aC] == nil then
									rf.hiddenOriginals[aC] = aC.Enabled
								end
								if aC.Enabled then
									aC.Enabled = _F
								end
								_tin(
									rf.hiddenConns,
									aC:GetPropertyChangedSignal("Enabled"):Connect(function()
										if av("ADAutoHideRolls", _F) and not S.Unloaded and aC.Enabled then
											aC.Enabled = _F
										end
									end)
								)
							elseif aC:IsA("GuiObject") then
								if rf.hiddenOriginals[aC] == nil then
									rf.hiddenOriginals[aC] = aC.Visible
								end
								if aC.Visible then
									aC.Visible = _F
								end
								_tin(
									rf.hiddenConns,
									aC:GetPropertyChangedSignal("Visible"):Connect(function()
										if av("ADAutoHideRolls", _F) and not S.Unloaded and aC.Visible then
											aC.Visible = _F
										end
									end)
								)
							end
						end
						function az.RestoreRollGuis()
							aA()
							local rf = RT.RollFSM
							for aC, aD in _pr(rf.hiddenOriginals) do
								if _tf(aC) == "Instance" and aC.Parent then
									_pc(function()
										if aC:IsA("ScreenGui") then
											aC.Enabled = (aD ~= _F)
										elseif aC:IsA("GuiObject") then
											aC.Visible = (aD ~= _F)
										end
									end)
								end
							end
							table.clear(rf.hiddenOriginals)
						end
						function az.ApplyHideRollAnimations(aC)
							local rf = RT.RollFSM
							if rf.lastHideState ~= aC then
								rf.lastHideState = aC
								ax.InvokeRemote("SettingsService", "SetSetting", "HiddenRoll", aC)
								ax.InvokeRemote("RollService", "SetHiddenRoll", aC)
							end
							if not aC then
								az.RestoreRollGuis()
								return
							end
							aA()
							local aD = ax.GetPlayerGui()
							if not aD then
								return
							end
							local aE = aD:FindFirstChild("UIRefs")
							local aF = aE and aE:FindFirstChild("Root")
							local aG = aF and aF:FindFirstChild("Rolling")
							if aG then
								for _, aH in _ip({ "Frame", "DarkBackground" }) do
									local aI = aG:FindFirstChild(aH)
									if aI then
										aB(aI)
									end
								end
							end
							local aH = aD:FindFirstChild("Root")
							if aH then
								local aI = aH:FindFirstChild("Rolling")
								if aI then
									for _, aJ in _ip({ "Frame", "DarkBackground" }) do
										local aK = aI:FindFirstChild(aJ)
										if aK then
											aB(aK)
										end
									end
								end
								local aJ = aH:FindFirstChild("HUD")
								if aJ and not aJ:FindFirstChild("ProductDisplay") then
									local aK = ax.ResolveExecGlobal("getnilinstances")
									if type(aK) == "function" then
										local aL, aM = _pc(aK)
										if aL and type(aM) == "table" then
											for _, aN in _ip(aM) do
												if
													_tf(aN) == "Instance"
													and aN.Name == "ProductDisplay"
													and aN:IsA("GuiObject")
												then
													_pc(function()
														aN.Parent = aJ
													end)
													break
												end
											end
										end
									end
								end
							end
							for _, aI in _ip({ "RollGui", "ProductDisplay" }) do
								local g = aD:FindFirstChild(aI)
								if g then
									aB(g)
								end
							end
						end
						function az.StepRollAutomation(aC)
							local rf = RT.RollFSM
							local aD = av("ADAutoRoll", _F)
							local aE = av("ADAutoHideRolls", _F)
							if rf.lastAutoRollState ~= aD then
								rf.lastAutoRollState = aD
								ax.InvokeRemote("RollService", "SetAutoRoll", aD)
							end
							if aD then
								rf.phase = "ROLLING"
								if aC - rf.lastSyncAt >= 4.0 then
									rf.lastSyncAt = aC
									ax.InvokeRemote("RollService", "SetAutoRoll", _T)
								end
								local aF = _mx(0.15, _tn(av("ADManualRollInterval", 0.35)) or 0.35)
								if aC - rf.lastManualRollAt >= aF then
									rf.lastManualRollAt = aC
									ax.InvokeRemote("RollService", "Roll")
								end
								rf.status = "Auto Rolling"
							else
								rf.phase = "IDLE"
								rf.status = "Idle"
							end
							if aE then
								if rf.lastHideState ~= _T or (aC - rf.lastHideCheckAt >= 3.0) then
									rf.lastHideCheckAt = aC
									az.ApplyHideRollAnimations(_T)
								end
							elseif rf.lastHideState == _T then
								az.ApplyHideRollAnimations(_F)
							end
							local aF = ax.ReadRolls()
							if aF > rf.lastObservedRolls then
								local aG = rf.lastObservedRolls
								rf.lastObservedRolls = aF
								if aG > 0 then
									rf.rollCount = (rf.rollCount or 0) + (aF - aG)
								end
							end
						end
					end
					local aA = {}
					aw.Progression = aA
					do
						local aB = {
							"Luck",
							"Roll Speed",
							"Unit Storage",
							"Fortune",
							"Money",
							"Sell",
							"Health",
							"Walkspeed",
							"Income",
						}
						aA.Categories = aB
						local function aC(aD)
							local s = _ts(aD or "")
							for _, aE in _ip(aB) do
								if s:sub(1, #aE):lower() == aE:lower() then
									return aE
								end
							end
							return s
						end
						function aA.GetUpgradeCatalog()
							local aD = RT.UpgradeFSM
							if (os.clock() - aD.lastCatalogAt) < 15 and #aD.catalog > 0 then
								return aD.catalog
							end
							local aE = {}
							local aF = {}
							local aG = ax.GetUpgradesModule()
							local aH = type(aG) == "table" and (aG.Upgrades or ax.CallController(aG, "GetAll") or aG)
								or nil
							if type(aH) == "table" then
								for k, v in _pr(aH) do
									if type(k) == "string" and not aF[k] and type(v) == "table" and v.price ~= nil then
										aF[k] = _T
										_tin(
											aE,
											{ name = k, category = aC(v.category or k), price = ax.ParseNumber(v.price) }
										)
									end
								end
							end
							if #aE == 0 then
								for _, aI in _ip({ "Luck", "Roll Speed", "Unit Storage", "Fortune", "Money" }) do
									_tin(aE, { name = aI, category = aI, price = 0 })
								end
							end
							table.sort(aE, function(a, b)
								return a.price < b.price
							end)
							aD.catalog = aE
							aD.lastCatalogAt = os.clock()
							return aE
						end
						local function aD()
							local aE = av("ADUpgradeCategories", am.ADUpgradeCategories)
							local aF = {}
							local aG = _F
							if type(aE) == "table" then
								for k, v in _pr(aE) do
									if type(k) == "number" and type(v) == "string" then
										aF[v:lower()] = _T
										aG = _T
									elseif type(k) == "string" and v == _T then
										aF[k:lower()] = _T
										aG = _T
									end
								end
							end
							return aF, aG
						end
						function aA.StepUpgrades(aE)
							local aF = RT.UpgradeFSM
							if aF.busy then
								return _F
							end
							if not aE and not av("ADAutoUpgrades", _F) then
								return _F
							end
							aF.busy = _T
							aF.phase = "UPGRADING"
							local aG = _F
							local aH = _pc(function()
								local aI = aA.GetUpgradeCatalog()
								local aJ, aK = aD()
								local aL = ax.ReadMoney()
								local aM = os.clock()
								for _, aN in _ip(aI) do
									if not aE and not av("ADAutoUpgrades", _F) then
										break
									end
									if S.Unloaded then
										break
									end
									local aO = aN.category:lower()
									local aP = aN.name:lower()
									local aQ = (not aK) or aJ[aO] or aJ[aP]
									local aR = aF.rejectedAt[aN.name] or 0
									if aQ and aM >= aR and (aN.price <= 0 or aN.price <= aL) then
										local ok, aS = ax.InvokeRemote("UpgradeService", "BuyUpgrade", aN.name)
										if ok and aS ~= _F and type(aS) ~= "string" then
											aF.upgradedCount = aF.upgradedCount + 1
											aF.lastBoughtName = aN.name
											RT.GrowthStats.upgradesBought = RT.GrowthStats.upgradesBought + 1
											aF.status = "Upgrade: " .. aN.name
											aG = _T
											if aN.price > 0 then
												aL = _mx(0, aL - aN.price)
											end
										elseif
											type(aS) == "string"
											and (
												aS:lower():find("reject")
												or aS:lower():find("max")
												or aS:lower():find("afford")
											)
										then
											aF.rejectedAt[aN.name] = aM + 20
											aF.status = "Upgrade rejected by server: " .. aN.name
										end
									end
								end
								if not aG then
									aF.status = "Checked upgrades (" .. _ts(aF.upgradedCount) .. " bought)"
								end
							end)
							aF.lastCheckAt = os.clock()
							aF.phase = "READY"
							aF.busy = _F
							return aH and aG or _F
						end
						function aA.GetRebirthInfo()
							local aE = ax.ReadRebirths()
							local aF = 0
							local aG = ax.GetRebirthModule()
							if type(aG) == "table" then
								local aH = ax.CallController(aG, "GetNext", aE)
									or ax.CallController(aG, "Get", aE + 1)
									or aG[aE + 1]
								if type(aH) == "table" then
									aF = ax.ParseNumber(
										aH.price or aH.Price or aH.cost or aH.Cost or aH.money or aH.Money or 0
									)
								end
							end
							local aH = ax.ReadMoney()
							local aI = (aF <= 0) or (aH >= aF)
							RT.RebirthFSM.currentRebirths = aE
							RT.RebirthFSM.nextRequirement = aF
							RT.RebirthFSM.canRebirth = aI
							return aE, aF, aI
						end
						function aA.StepRebirth(aE)
							local aF = RT.RebirthFSM
							if aF.busy then
								return _F
							end
							if not aE and not av("ADAutoRebirth", _F) then
								return _F
							end
							aF.busy = _T
							aF.phase = "CHECKING"
							local aG = _F
							local aH = _pc(function()
								local aI, aJ, aK = aA.GetRebirthInfo()
								if aK then
									local ok, aL = ax.InvokeRemote("RebirthService", "Rebirth")
									if ok and aL ~= _F then
										local aM = ax.ReadRebirths()
										if aM > aI or aL == _T then
											aF.rebirthedCount = aF.rebirthedCount + 1
											RT.GrowthStats.rebirthsDone = RT.GrowthStats.rebirthsDone + 1
											aF.status = "Rebirth done."
											ax.Notify(
												"Rebirth",
												"Rebirth done. Total: " .. _ts(_mx(aM, aI + 1)),
												"Success",
												3
											)
											aG = _T
											if av("ADAutoEquipBestDice", _F) then
												task.defer(function()
													az.StepDiceShop(_T)
												end)
											end
											if av("ADAutoPlaceBest", _F) then
												task.defer(function()
													ay.PlaceBestUnits(_T)
												end)
											end
										end
									end
								end
								if not aG then
									aF.status = aJ > 0 and ("Next rebirth: " .. ax.FormatNumber(aJ))
										or ("Rebirths: " .. _ts(aI))
								end
							end)
							aF.lastCheckAt = os.clock()
							aF.phase = "READY"
							aF.busy = _F
							return aH and aG or _F
						end
					end
					local aB = {}
					aw.BoostsAndQuests = aB
					do
						function aB.GetQuestList()
							local aC = {}
							local qc = ax.GetQuestConfig()
							local dc = ax.GetDataController()
							local aD = dc and (ax.CallController(dc, "Quests") or ax.CallController(dc, "GetQuests"))
							if type(qc) == "table" and type(qc.Periods) == "table" then
								for aE, aF in _pr(qc.Periods) do
									local aG = type(aF) == "table" and (aF.quests or aF.Quests or aF) or nil
									if type(aG) == "table" then
										for aH, aI in _pr(aG) do
											if type(aI) == "table" then
												local aJ = 0
												local aK = _F
												if type(aD) == "table" then
													local aL = aD[aE]
													local aM = (type(aL) == "table" and aL[aH]) or aD[aH]
													if type(aM) == "table" then
														aJ = _tn(aM.progress or aM.Progress or aM.value or 0) or 0
														aK = (aM.claimed == _T or aM.Claimed == _T)
													end
												end
												local aL = _tn(
													aI.goal or aI.Goal or aI.target or aI.Target or aI.amount or 0
												) or 0
												_tin(
													aC,
													{
														period = _ts(aE),
														id = aH,
														name = _ts(aI.name or aI.title or aH),
														progress = aJ,
														goal = aL,
														claimed = aK,
														ready = (not aK) and aL > 0 and aJ >= aL,
													}
												)
											end
										end
									end
								end
							end
							return aC
						end
						function aB.StepQuests(aC)
							local aD = RT.QuestFSM
							if aD.busy then
								return _F
							end
							local aE = aC or av("AutoClaimQuests", _F) or av("ADAutoClaimQuests", _F)
							if not aE then
								return _F
							end
							aD.busy = _T
							aD.phase = "CLAIMING"
							local aF = aB.GetQuestList()
							local aG = 0
							local aH = _F
							for _, q in _ip(aF) do
								if q.ready then
									aG = aG + 1
									local ok, aI = ax.InvokeRemote("QuestService", "Claim", q.period, q.id)
									if not ok then
										ok, aI = ax.InvokeRemote("QuestService", "Claim", q.id)
									end
									if ok and aI ~= _F then
										aD.claimedCount = aD.claimedCount + 1
										aD.lastClaimedName = q.name
										RT.GrowthStats.questsClaimed = RT.GrowthStats.questsClaimed + 1
										aD.status = "Quest claimed: " .. q.name
										aH = _T
									end
								end
							end
							local aI, aJ = ax.InvokeRemote("QuestService", "Claim")
							if aI and aJ == _T and not aH then
								aD.claimedCount = aD.claimedCount + 1
								RT.GrowthStats.questsClaimed = RT.GrowthStats.questsClaimed + 1
								aD.status = "Quest claimed"
								aH = _T
							elseif not aH then
								aD.status = _sf("Checked (%d claimed)", aD.claimedCount)
							end
							aD.pendingClaimable = aG
							aD.lastCheckAt = os.clock()
							aD.phase = "READY"
							aD.busy = _F
							return aH
						end
						function aB.RefreshPotionCatalog()
							local aC = RT.PotionFSM
							local aD = ax.GetBoostConfig()
							local aE = ax.GetEntryRegistry()
							local dc = ax.GetDataController()
							local aF = {}
							if dc then
								local aG = ax.CallController(dc, "Inventory")
									or ax.CallController(dc, "Boosts")
									or ax.CallController(dc, "GetBoosts")
								if type(aG) == "table" then
									for k, v in _pr(aG) do
										if type(v) == "number" then
											aF[_ts(k)] = v
										elseif type(v) == "table" then
											local aH = _tn(v.amount or v.Amount or v.count or v.Count or 1) or 0
											aF[_ts(v.id or k)] = aH
										end
									end
								end
							end
							local aG = {}
							local aH = {}
							local aI = {}
							local aJ = {}
							if type(aD) == "table" and type(aD.entries) == "table" then
								for id, aK in _pr(aD.entries) do
									if type(aK) == "table" then
										local aL = _ts(id)
										aJ[aL] = _T
										local aM = aE and ax.CallController(aE, "getEntryConfig", id) or nil
										local aN = _ts((aM and aM.name) or aK.name or aK.Name or aL)
										local aO = _ts(aK.kind or aK.buffType or aK.type or aN)
										local aP = _tn(aK.tier or aK.multiplier or aK.mult or aK.power or 1) or 1
										local aQ = aF[aL] or 0
										local aR = aQ > 0 and _sf("%s (%d owned)", aN, aQ) or aN
										aH[aR] = aL
										aI[aL] = aR
										_tin(
											aG,
											{
												id = aL,
												name = aN,
												display = aR,
												kind = aO,
												tier = aP,
												owned = aQ,
												duration = _tn(aK.duration or aK.Duration or 300) or 300,
											}
										)
									end
								end
							end
							if #aG == 0 and type(aF) == "table" then
								for aK, aL in _pr(aF) do
									if not aJ[aK] then
										local aM = aE and ax.CallController(aE, "getEntryConfig", aK) or nil
										if not aM or aM.kind == "Boost" then
											local aN = _ts((aM and aM.name) or aK)
											local aO = aL > 0 and _sf("%s (%d owned)", aN, aL) or aN
											aH[aO] = aK
											aI[aK] = aO
											_tin(
												aG,
												{ id = aK, name = aN, display = aO, kind = aN, tier = 1, owned = aL, duration = 300 }
											)
										end
									end
								end
							end
							table.sort(aG, function(a, b)
								if a.kind ~= b.kind then
									return a.kind < b.kind
								end
								if a.tier ~= b.tier then
									return a.tier > b.tier
								end
								return a.name < b.name
							end)
							aC.catalog = aG
							aC.displayToId = aH
							aC.idToDisplay = aI
							aC.lastRefreshAt = os.clock()
							local aK = {}
							for _, aL in _ip(aG) do
								_tin(aK, aL.display)
							end
							if #aK == 0 then
								aK = { "(potion list failed to load)" }
							end
							local aL = aj and aj.Options and aj.Options.__ADPotions
							if aL and type(aL.Refresh) == "function" then
								_pc(function()
									aL:Refresh(aK)
								end)
							elseif aL and type(aL.SetValues) == "function" then
								_pc(function()
									aL:SetValues(aK)
								end)
							end
							return aG, aK
						end
						function aB.GetActivePotions()
							local aC = RT.PotionFSM
							local aD = {}
							local aE = 0
							local aF = ax.GetBuffCtrl()
							local dc = ax.GetDataController()
							if type(aF) == "table" then
								local aG = ax.CallController(aF, "GetActive")
									or ax.CallController(aF, "GetAll")
									or ax.CallController(aF, "GetBuffs")
								if type(aG) == "table" then
									for k, v in _pr(aG) do
										if type(v) == "table" then
											local aH = _tn(v.remaining or v.timeLeft or v.duration or 0) or 0
											if aH > 0 or v.active == _T then
												aD[_ts(k)] = aH
												aE = aE + 1
											end
										elseif type(v) == "number" and v > 0 then
											aD[_ts(k)] = v
											aE = aE + 1
										elseif v == _T then
											aD[_ts(k)] = 60
											aE = aE + 1
										end
									end
								end
							end
							if aE == 0 and dc then
								local aG = ax.CallController(dc, "ActiveBoosts")
									or ax.CallController(dc, "GetActiveBoosts")
								if type(aG) == "table" then
									for k, v in _pr(aG) do
										local aH = type(v) == "table" and (_tn(v.remaining or v.endTime or 0) or 0)
											or (_tn(v) or 0)
										if aH > 0 then
											aD[_ts(k)] = aH
											aE = aE + 1
										end
									end
								end
							end
							aC.activeMap = aD
							aC.activeCount = aE
							return aE, aD
						end
						function aB.StepPotions(aC)
							local aD = RT.PotionFSM
							if aD.busy then
								return _F
							end
							if not aC and not av("ADAutoPotion", _F) then
								return _F
							end
							aD.busy = _T
							aD.phase = "CHECKING"
							if (os.clock() - aD.lastRefreshAt) >= 20 or #aD.catalog == 0 then
								aB.RefreshPotionCatalog()
							end
							local aE, aF = aB.GetActivePotions()
							local aG = av("ADUseBestPotion", _T)
							local aH = av("ADPotionExtend", _T)
							local aI = _tn(av("ADPotionCheck", 5)) or 5
							local aJ = av("__ADPotions", am.__ADPotions)
							local aK = {}
							local aL = _F
							if type(aJ) == "table" then
								for k, v in _pr(aJ) do
									local aM = (type(k) == "number" and type(v) == "string" and v)
										or (type(k) == "string" and v == _T and k)
										or nil
									if aM and aM ~= "(potion list failed to load)" then
										local id = aD.displayToId[aM] or aM
										aK[id] = _T
										aL = _T
									end
								end
							end
							local aM = {}
							if aG then
								local aN = {}
								for _, aO in _ip(aD.catalog) do
									if (not aL or aK[aO.id]) and (aO.owned > 0 or #aD.catalog > 0) then
										local aP = aN[aO.kind]
										if not aP or aO.tier > aP.tier then
											aN[aO.kind] = aO
										end
									end
								end
								for _, aO in _pr(aN) do
									_tin(aM, aO)
								end
							elseif aL then
								for _, aN in _ip(aD.catalog) do
									if aK[aN.id] then
										_tin(aM, aN)
									end
								end
							end
							local aN = _F
							for _, aO in _ip(aM) do
								if not aC and not av("ADAutoPotion", _F) then
									break
								end
								if S.Unloaded then
									break
								end
								local aP = aF[aO.id] or aF[aO.name] or aF[aO.kind] or 0
								local aQ = (aP <= 0) or (aH and aP <= (aI + 5))
								if aQ then
									local ok, aR = ax.InvokeRemote("BoostService", "UseBoost", aO.id)
									if not ok then
										ok, aR = ax.InvokeRemote("BoostService", "UsePotion", aO.id)
									end
									if not ok then
										ok, aR = ax.InvokeRemote("BoostService", "Activate", aO.id, 1)
									end
									if ok and aR ~= _F then
										aD.usedCount = aD.usedCount + 1
										RT.GrowthStats.potionsUsed = RT.GrowthStats.potionsUsed + 1
										aD.status = "Potion used: " .. aO.name
										aN = _T
									end
								end
							end
							if not aN then
								aD.status = "Active Potions: " .. _ts(aE)
							end
							aD.lastCheckAt = os.clock()
							aD.phase = "READY"
							aD.busy = _F
							return aN
						end
						function aB.RefreshRedeemedCodes()
							local aC = RT.CodeFSM
							local dc = ax.GetDataController()
							local aD = {}
							if dc then
								local aE = ax.CallController(dc, "RedeemedCodes")
									or ax.CallController(dc, "GetRedeemedCodes")
								if type(aE) == "table" then
									for k, v in _pr(aE) do
										if v == _T and type(k) == "string" then
											aD[k] = _T
										elseif type(v) == "string" then
											aD[v] = _T
										end
									end
								end
							end
							aC.redeemedMap = aD
							return aD
						end
						function aB.GetCodeList()
							local aC = {}
							local aD = {}
							local aE = ax.GetMonetConfig()
							local aF = type(aE) == "table" and (aE.Codes or aE.codes) or nil
							if type(aF) == "table" then
								for k, v in _pr(aF) do
									local aG = (type(k) == "string" and k ~= "" and k)
										or (type(v) == "string" and v ~= "" and v)
										or nil
									if aG and not aD[aG] then
										aD[aG] = _T
										_tin(aC, aG)
									end
								end
							end
							RT.CodeFSM.totalCodes = #aC
							return aC
						end
						function aB.RedeemAllCodes(aC)
							local aD = RT.CodeFSM
							if aD.busy then
								return 0
							end
							aD.busy = _T
							aD.phase = "REDEEMING"
							local aE = aB.GetCodeList()
							local aF = aB.RefreshRedeemedCodes()
							local aG = 0
							for _, aH in _ip(aE) do
								if S.Unloaded then
									break
								end
								if not aF[aH] then
									local ok, aI = ax.InvokeRemote("MonetizationService", "RedeemCode", aH)
									if ok and aI ~= _F then
										aG = aG + 1
										aD.redeemedCount = aD.redeemedCount + 1
										aD.lastRedeemedCode = aH
										RT.GrowthStats.codesRedeemed = RT.GrowthStats.codesRedeemed + 1
										aF[aH] = _T
										aD.status = "Code redeemed: " .. aH
									end
								end
							end
							if aC then
								if aG > 0 then
									ax.Notify("Codes", _ts(aG) .. " new redeemed.", "Success", 3)
								else
									ax.Notify("Codes", "All codes already redeemed.", "Info", 2.5)
								end
							end
							if aG == 0 then
								aD.status = _sf("All codes checked (%d/%d)", aD.redeemedCount, #aE)
							end
							aD.lastCheckAt = os.clock()
							aD.phase = "READY"
							aD.busy = _F
							return aG
						end
					end
					local aC = {}
					aw.Webhooks = aC
					do
						function aC.PostDiscord(aD, aE)
							if type(aD) ~= "string" then
								return _F, "invalid url"
							end
							local aF = ax.Trim(aD)
							if not aF:match("^https?://") then
								return _F, "invalid webhook URL"
							end
							local aG, aH = _pc(function()
								return ar:JSONEncode(aE)
							end)
							if not aG or type(aH) ~= "string" then
								return _F, "json encode failed"
							end
							local aI = ax.ResolveExecGlobal("request") or ax.ResolveExecGlobal("http_request")
							if not aI then
								local aJ = ax.ResolveExecGlobal("syn")
								if type(aJ) == "table" and type(aJ.request) == "function" then
									aI = aJ.request
								end
							end
							if type(aI) ~= "function" then
								return _F, "executor has no HTTP request API"
							end
							local ok, aJ = _pc(
								aI,
								{ Url = aF, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = aH }
							)
							if not ok then
								return _F, _ts(aJ)
							end
							local aK = type(aJ) == "table" and _tn(aJ.StatusCode or aJ.Status) or 200
							if aK and aK >= 200 and aK < 300 then
								return _T, aK
							end
							return _F, "HTTP " .. _ts(aK)
						end
						function aC.BuildStatFields()
							local aD = av("ADStatFields", am.ADStatFields)
							local aE = {}
							if type(aD) == "table" then
								for k, v in _pr(aD) do
									if type(k) == "number" and type(v) == "string" then
										aE[v] = _T
									elseif type(k) == "string" and v == _T then
										aE[k] = _T
									end
								end
							end
							if next(aE) == nil then
								aE = {
									Money = _T,
									Gems = _T,
									Rolls = _T,
									Rebirths = _T,
									Luck = _T,
									["Active Potions"] = _T,
									["Collected Money"] = _T,
								}
							end
							local gs = RT.GrowthStats
							local aF = aB.GetActivePotions()
							local aG = {}
							local function aH(aI, aJ)
								if aE[aI] then
									_tin(aG, { name = aI, value = _ts(aJ), inline = _T })
								end
							end
							aH("Money", ax.FormatNumber(ax.ReadMoney()))
							aH("Gems", ax.FormatNumber(ax.ReadGems()))
							aH("Rolls", ax.FormatNumber(ax.ReadRolls()))
							aH("Rebirths", _ts(ax.ReadRebirths()))
							aH("Luck", _sf("%.2fx", ax.ReadLuck()))
							aH("Active Potions", _ts(aF))
							aH("Collected Money", ax.FormatNumber(gs.moneyCollected))
							aH("Upgrades Bought", _ts(gs.upgradesBought))
							aH("Quests Claimed", _ts(gs.questsClaimed))
							aH("Potions Used", _ts(gs.potionsUsed))
							aH("Session Uptime", ax.FormatDuration(os.clock() - gs.sessionStartedAt))
							return aG
						end
						function aC.SendStatReport(aD)
							local aE = RT.WebhookFSM
							if aE.busy then
								return _F
							end
							local aF = ax.Trim(av("ADStatWebhookUrl", ""))
							if aF == "" then
								if aD then
									ax.Notify("Stat Reports", "Set a stat webhook URL first.", "Error", 3)
								end
								return _F
							end
							aE.busy = _T
							local aG = at and at.Name or "Player"
							local aH = {
								username = "Katalyst — Anime Dice",
								embeds = {
									{
										title = aD and "Anime Dice Test Stat Report" or "Anime Dice Stat Report",
										description = "Player: **" .. aG .. "**",
										color = 5793266,
										fields = aC.BuildStatFields(),
										timestamp = DateTime.now():ToIsoDate(),
									},
								},
							}
							local ok, aI = aC.PostDiscord(aF, aH)
							aE.lastStatPostAt = os.clock()
							if ok then
								aE.statPostsSent = aE.statPostsSent + 1
								aE.status = "Stat post sent (#" .. _ts(aE.statPostsSent) .. ")"
								if aD then
									ax.Notify("Stat Reports", "Test stat report sent.", "Success", 2.5)
								end
							else
								aE.lastError = _ts(aI)
								aE.status = "Webhook error: " .. _ts(aI)
								if aD then
									ax.Notify("Stat Reports", "Failed: " .. _ts(aI), "Error", 3)
								end
							end
							aE.busy = _F
							return ok
						end
						function aC.SendRollAlert(aD, aE)
							if not av("ADRollAlerts", _F) then
								return _F
							end
							local aF = ax.Trim(av("ADRollWebhookUrl", ""))
							if aF == "" then
								return _F
							end
							local aG = ax.ParseNumber(av("ADRollMinChance", "1000"))
							local aH = ax.ParseNumber(aE)
							if aG > 0 and aH < aG then
								return _F
							end
							local aI = RT.WebhookFSM
							local aJ = _ts(aD) .. ":" .. _ts(aH)
							if aJ == aI.lastRollPostedKey and (os.clock() - aI.lastRollPostAt) < 2 then
								return _F
							end
							aI.lastRollPostedKey = aJ
							aI.lastRollPostAt = os.clock()
							local aK = at and at.Name or "Player"
							local aL = {
								username = "Katalyst — Anime Dice",
								embeds = {
									{
										title = _ts(aD) .. " rolled!",
										description = _sf(
											"**%s** rolled **%s** (1 in %s)",
											aK,
											_ts(aD),
											ax.FormatNumber(aH)
										),
										color = 15844367,
										timestamp = DateTime.now():ToIsoDate(),
									},
								},
							}
							_tks(function()
								local ok = aC.PostDiscord(aF, aL)
								if ok then
									aI.rollPostsSent = aI.rollPostsSent + 1
								end
							end)
							return _T
						end
						function aC.ResetGrowthStats()
							local gs = RT.GrowthStats
							gs.sessionStartedAt = os.clock()
							gs.startMoney = ax.ReadMoney()
							gs.startGems = ax.ReadGems()
							gs.startRolls = ax.ReadRolls()
							gs.startRebirths = ax.ReadRebirths()
							gs.moneyCollected = 0
							gs.diceBought = 0
							gs.unitsPlaced = 0
							gs.unitsSwapped = 0
							gs.upgradesBought = 0
							gs.rebirthsDone = 0
							gs.questsClaimed = 0
							gs.potionsUsed = 0
							gs.codesRedeemed = 0
							RT.CollectFSM.collectedMoney = 0
							ax.Notify("Growth Stats", "Growth stats reset.", "Info", 2)
						end
						function aC.HookRollFeed()
							local aD = ax.GetPlayerGui()
							if not aD then
								return
							end
							local aE = aD:FindFirstChild("RollGui") or aD:FindFirstChild("ProductDisplay")
							if not aE then
								return
							end
							for _, aF in _ip(aE:GetDescendants()) do
								if aF:IsA("TextLabel") and aF.Name:lower():find("chance") then
									ax.TrackConn(aF:GetPropertyChangedSignal("Text"):Connect(function()
										if S.Unloaded or not av("ADRollAlerts", _F) then
											return
										end
										local aG = ax.ParseNumber(aF.Text)
										if aG > 0 then
											local aH = aF.Parent
											local aI = aH
												and (
													aH:FindFirstChild("UnitName")
													or aH:FindFirstChild("Title")
													or aH:FindFirstChild("NameLabel")
												)
											local aJ = (aI and aI:IsA("TextLabel") and aI.Text ~= "") and aI.Text
												or "Rare Unit"
											RT.RollFSM.lastRollName = aJ
											RT.RollFSM.lastRollChance = aG
											aC.SendRollAlert(aJ, aG)
										end
									end))
									break
								end
							end
						end
					end
					do
						local aD = al.FarmTab or ai.FarmTab
						local function aE(aF)
							if not aj then
								return _F
							end
							local aG = aj.Options and aj.Options[aF] ~= nil
							local aH = aj.Toggles and aj.Toggles[aF] ~= nil
							return (not aG) and not aH
						end
						local function aF(aG, aH, aI)
							if not aG or not aE(aH) then
								return nil
							end
							local aJ = aG:AddToggle(aH, aI)
							RT.RegisteredControls[aH] = aJ
							return aJ
						end
						local function aG(aH, aI, aJ)
							if not aH or not aE(aI) then
								return nil
							end
							local aK = aH:AddSlider(aI, aJ)
							RT.RegisteredControls[aI] = aK
							return aK
						end
						local function aH(aI, aJ, aK)
							if not aI or not aE(aJ) then
								return nil
							end
							local aL = aI:AddDropdown(aJ, aK)
							RT.RegisteredControls[aJ] = aL
							return aL
						end
						local function aI(aJ, aK, aL)
							if not aJ or not aE(aK) then
								return nil
							end
							local aM = aJ:AddInput(aK, aL)
							RT.RegisteredControls[aK] = aM
							return aM
						end
						if aD and type(aD.AddGroupbox) == "function" then
							local aJ = aD:AddGroupbox("Dice Shop & Auto Roll", "dice-5")
							aF(aJ, "ADAutoBuyBestDice", {
								Text = "Auto Buy Best Dice",
								Description = "Buys the best dice you can afford",
								Default = _F,
								Callback = function(aK)
									am.ADAutoBuyBestDice = aK
									if aK then
										_tks(function()
											az.StepDiceShop(_T)
										end)
									end
								end,
							})
							aF(aJ, "ADAutoEquipBestDice", {
								Text = "Auto Equip Best Dice",
								Description = "Equips your highest-luck owned dice automatically",
								Default = _F,
								Callback = function(aK)
									am.ADAutoEquipBestDice = aK
									if aK then
										_tks(function()
											az.StepDiceShop(_T)
										end)
									end
								end,
							})
							aG(aJ, "ADDiceCheck", {
								Text = "Dice Check",
								Description = "How often it checks dice",
								Default = 2.0,
								Min = 0.5,
								Max = 30,
								Decimals = 1,
								Suffix = " s",
								Callback = function(aK)
									am.ADDiceCheck = _tn(aK) or 2.0
								end,
							})
							aG(aJ, "ADManualRollInterval", {
								Text = "Roll Pulse Delay",
								Description = "Interval for direct RollService fallback pulses",
								Default = 0.35,
								Min = 0.15,
								Max = 3.0,
								Decimals = 2,
								Suffix = " s",
								Callback = function(aK)
									am.ADManualRollInterval = _tn(aK) or 0.35
								end,
							})
							aJ:AddButton({
								Text = "Buy & Equip Best Dice Now",
								Description = "Runs a one-shot best dice check",
								Callback = function()
									_tks(function()
										az.StepDiceShop(_T)
									end)
								end,
							})
							RT.StatusLabels.Dice = aJ:AddLabel("Dice: Ready")
							local aK = aD:AddGroupbox("Plot Placement & Collection", "package")
							aF(aK, "ADAutoPlaceBest", {
								Text = "Auto Place Best",
								Description = "Places highest-income units on open plot slots",
								Default = _F,
								Callback = function(aL)
									am.ADAutoPlaceBest = aL
									if aL then
										_tks(function()
											ay.PlaceBestUnits(_T)
										end)
									end
								end,
							})
							aF(aK, "ADReplaceWorstWhenFull", {
								Text = "Replace Worst When Full",
								Description = "Swaps weakest placed unit when a stronger unit is owned",
								Default = _T,
								Callback = function(aL)
									am.ADReplaceWorstWhenFull = aL
								end,
							})
							aG(aK, "ADPlaceCheck", {
								Text = "Place Check",
								Description = "How often it places",
								Default = 3.0,
								Min = 0.5,
								Max = 30,
								Decimals = 1,
								Suffix = " s",
								Callback = function(aL)
									am.ADPlaceCheck = _tn(aL) or 3.0
								end,
							})
							aK:AddButton({
								Text = "Place Best Units",
								Description = "Places best unplaced units onto your plot now",
								Callback = function()
									_tks(function()
										ay.PlaceBestUnits(_T)
									end)
								end,
							})
							aK:AddButton({
								Text = "Collect All Money Now",
								Description = "Collects all cash from your plot slots immediately",
								Callback = function()
									_tks(function()
										ay.CollectAllMoney(_T)
									end)
								end,
							})
							RT.StatusLabels.Collect = aK:AddLabel("Total collected: 0")
							local aL = aD:AddGroupbox("Upgrades, Rebirth & Quests", "trending-up")
							aH(aL, "ADUpgradeCategories", {
								Text = "Upgrades",
								Description = "Which upgrades to buy",
								Values = aA.Categories,
								Default = am.ADUpgradeCategories,
								Multi = _T,
								Callback = function(aM)
									if type(aM) == "table" then
										am.ADUpgradeCategories = aM
									end
								end,
							})
							aG(aL, "ADUpgradeDelay", {
								Text = "Upgrade Delay",
								Description = "How often it upgrades",
								Default = 4.0,
								Min = 0.5,
								Max = 30,
								Decimals = 1,
								Suffix = " s",
								Callback = function(aM)
									am.ADUpgradeDelay = _tn(aM) or 4.0
								end,
							})
							aG(aL, "ADRebirthDelay", {
								Text = "Rebirth Check",
								Description = "How often it checks rebirth",
								Default = 5.0,
								Min = 1.0,
								Max = 60,
								Decimals = 1,
								Suffix = " s",
								Callback = function(aM)
									am.ADRebirthDelay = _tn(aM) or 5.0
								end,
							})
							aL:AddButton({
								Text = "Buy Affordable Upgrades",
								Description = "Buys affordable selected upgrades once",
								Callback = function()
									_tks(function()
										aA.StepUpgrades(_T)
									end)
								end,
							})
							aL:AddButton({
								Text = "Claim All Quests Now",
								Description = "Claims finished daily and weekly quests once",
								Callback = function()
									_tks(function()
										aB.StepQuests(_T)
									end)
								end,
							})
							local aM = aD:AddGroupbox("Potions & Buffs", "flask-round")
							aF(aM, "ADAutoPotion", {
								Text = "Auto Potion",
								Description = "Tops potions back up before they run out",
								Default = _F,
								Callback = function(aN)
									am.ADAutoPotion = aN
									if aN then
										_tks(function()
											aB.StepPotions(_T)
										end)
									end
								end,
							})
							aF(aM, "ADUseBestPotion", {
								Text = "Use Best Potion",
								Description = "Uses the best potion of each kind",
								Default = _T,
								Callback = function(aN)
									am.ADUseBestPotion = aN
								end,
							})
							aF(aM, "ADPotionExtend", {
								Text = "Extend While Active",
								Description = "Tops potions back up before they expire",
								Default = _T,
								Callback = function(aN)
									am.ADPotionExtend = aN
								end,
							})
							aH(aM, "__ADPotions", {
								Text = "Potions",
								Description = "Which potions to use",
								Values = { "(potion list failed to load)" },
								Default = {},
								Multi = _T,
								Callback = function(aN)
									if type(aN) == "table" then
										am.__ADPotions = aN
									end
								end,
							})
							aG(aM, "ADPotionCheck", {
								Text = "Potion Check",
								Description = "How often it checks potions",
								Default = 5.0,
								Min = 1.0,
								Max = 60,
								Decimals = 1,
								Suffix = " s",
								Callback = function(aN)
									am.ADPotionCheck = _tn(aN) or 5.0
								end,
							})
							aM:AddButton({
								Text = "Refresh Potions List",
								Description = "Reloads BoostConfig potions and counts",
								Callback = function()
									_tks(function()
										aB.RefreshPotionCatalog()
										ax.Notify("Potions", "Potion list refreshed.", "Info", 2)
									end)
								end,
							})
							aM:AddButton({
								Text = "Use Selected Potions Now",
								Description = "Activates selected/best potions once",
								Callback = function()
									_tks(function()
										aB.StepPotions(_T)
									end)
								end,
							})
							RT.StatusLabels.Potions = aM:AddLabel("Active Potions: 0")
							local aN = aD:AddGroupbox("Codes & Growth Stats", "gift")
							aF(aN, "ADAutoRedeemCodes", {
								Text = "Auto Redeem Codes",
								Description = "Redeems unredeemed MonetConfig codes automatically",
								Default = _F,
								Callback = function(aO)
									am.ADAutoRedeemCodes = aO
									if aO then
										_tks(function()
											aB.RedeemAllCodes(_F)
										end)
									end
								end,
							})
							aG(aN, "ADRedeemRetry", {
								Text = "Redeem Retry",
								Description = "How often it retries codes",
								Default = 300,
								Min = 60,
								Max = 900,
								Decimals = 0,
								Suffix = " s",
								Callback = function(aO)
									am.ADRedeemRetry = _tn(aO) or 300
								end,
							})
							aN:AddButton({
								Text = "Redeem All Codes Now",
								Description = "Redeems every code right now",
								Callback = function()
									_tks(function()
										aB.RedeemAllCodes(_T)
									end)
								end,
							})
							aN:AddButton({
								Text = "Reset Growth Stats",
								Description = "Clears your growth stats",
								Callback = function()
									aC.ResetGrowthStats()
								end,
							})
							RT.StatusLabels.Growth = aN:AddLabel("Rolls: 0 | Money: 0")
							local aO = aD:AddGroupbox("Roll Alerts & Stat Reports", "bell")
							aF(aO, "ADRollAlerts", {
								Text = "Roll Alerts",
								Description = "Posts rare rolls to your Discord webhook",
								Default = _F,
								Callback = function(aP)
									am.ADRollAlerts = aP
								end,
							})
							aI(aO, "ADRollWebhookUrl", {
								Text = "Roll Webhook URL",
								Description = "Your roll webhook link",
								Default = "",
								Placeholder = "https://discord.com/api/webhooks/...",
								Callback = function(aP)
									am.ADRollWebhookUrl = _ts(aP or "")
								end,
							})
							aI(aO, "ADRollMinChance", {
								Text = "Roll Min Chance",
								Description = "Only post rolls rarer than this (e.g. 1 in 10k or 10000)",
								Default = "1000",
								Placeholder = "1000",
								Callback = function(aP)
									am.ADRollMinChance = _ts(aP or "1000")
								end,
							})
							aF(aO, "ADStatReports", {
								Text = "Stat Reports",
								Description = "Posts your stats on a timer",
								Default = _F,
								Callback = function(aP)
									am.ADStatReports = aP
								end,
							})
							aI(aO, "ADStatWebhookUrl", {
								Text = "Stat Webhook URL",
								Description = "Your stat webhook link",
								Default = "",
								Placeholder = "https://discord.com/api/webhooks/...",
								Callback = function(aP)
									am.ADStatWebhookUrl = _ts(aP or "")
								end,
							})
							aG(aO, "ADStatReportInterval", {
								Text = "Stat Report Interval",
								Description = "Seconds between stat posts",
								Default = 300,
								Min = 30,
								Max = 1800,
								Decimals = 0,
								Suffix = " s",
								Callback = function(aP)
									am.ADStatReportInterval = _tn(aP) or 300
								end,
							})
							aH(aO, "ADStatFields", {
								Text = "Stat Fields",
								Description = "What the stat post includes",
								Values = {
									"Money",
									"Gems",
									"Rolls",
									"Rebirths",
									"Luck",
									"Active Potions",
									"Collected Money",
									"Upgrades Bought",
									"Quests Claimed",
									"Potions Used",
									"Session Uptime",
								},
								Default = am.ADStatFields,
								Multi = _T,
								Callback = function(aP)
									if type(aP) == "table" then
										am.ADStatFields = aP
									end
								end,
							})
							aO:AddButton({
								Text = "Send Test Stats",
								Description = "Sends one test stat post",
								Callback = function()
									_tks(function()
										aC.SendStatReport(_T)
									end)
								end,
							})
						end
					end
					do
						aw.CollectAllMoney = ay.CollectAllMoney
						aw.PlaceBestUnits = ay.PlaceBestUnits
						aw.FindMyPlot = ay.FindMyPlot
						aw.StepDiceShop = az.StepDiceShop
						aw.RefreshDiceCatalog = az.RefreshDiceCatalog
						aw.ApplyHideRollAnimations = az.ApplyHideRollAnimations
						aw.StepUpgrades = aA.StepUpgrades
						aw.StepRebirth = aA.StepRebirth
						aw.StepQuests = aB.StepQuests
						aw.StepPotions = aB.StepPotions
						aw.RefreshPotionCatalog = aB.RefreshPotionCatalog
						aw.RedeemAllCodes = aB.RedeemAllCodes
						aw.SendStatReport = aC.SendStatReport
						aw.SendRollAlert = aC.SendRollAlert
						aw.ResetGrowthStats = aC.ResetGrowthStats
						function aw.GetStatusSummary()
							return {
								roll = RT.RollFSM.status,
								dice = RT.DiceFSM.status,
								collect = RT.CollectFSM.status,
								place = RT.PlaceFSM.status,
								upgrades = RT.UpgradeFSM.status,
								rebirth = RT.RebirthFSM.status,
								quests = RT.QuestFSM.status,
								potions = RT.PotionFSM.status,
								codes = RT.CodeFSM.status,
								webhooks = RT.WebhookFSM.status,
								growth = RT.GrowthStats,
							}
						end
						local function aD(aE)
							if (aE - RT.LastLabelUpdateAt) < 1.2 then
								return
							end
							RT.LastLabelUpdateAt = aE
							local aF = RT.StatusLabels
							if aF.Dice and aF.Dice.SetText then
								_pc(function()
									local eq = RT.DiceFSM.equippedDice ~= "" and RT.DiceFSM.equippedDice or "Unknown"
									aF.Dice:SetText(_sf("Dice: %s (Luck %sx)", eq, _ts(RT.DiceFSM.currentLuck)))
								end)
							end
							if aF.Collect and aF.Collect.SetText then
								_pc(function()
									aF.Collect:SetText(
										"Total collected: " .. ax.FormatNumber(RT.CollectFSM.collectedMoney)
									)
								end)
							end
							if aF.Potions and aF.Potions.SetText then
								_pc(function()
									local aG = aB.GetActivePotions()
									aF.Potions:SetText("Active Potions: " .. _ts(aG))
								end)
							end
							if aF.Growth and aF.Growth.SetText then
								_pc(function()
									aF.Growth:SetText(
										_sf(
											"Rolls: %s | Money: %s",
											ax.FormatNumber(ax.ReadRolls()),
											ax.FormatNumber(ax.ReadMoney())
										)
									)
								end)
							end
						end
						local function aE()
							if S.Unloaded then
								return
							end
							local aF = os.clock()
							ax.CaptureSessionBaselines()
							az.StepRollAutomation(aF)
							local aG = _mx(0.5, _tn(av("ADDiceCheck", 2.0)) or 2.0)
							if
								(av("ADAutoBuyBestDice", _F) or av("ADAutoEquipBestDice", _F))
								and not RT.DiceFSM.busy
								and (aF - RT.DiceFSM.lastCheckAt) >= aG
							then
								_tks(function()
									az.StepDiceShop(_F)
								end)
							end
							local aH = _mx(0.25, _tn(av("ADCollectDelay", 1.0)) or 1.0)
							if
								av("ADAutoCollectMoney", _F)
								and not RT.CollectFSM.busy
								and (aF - RT.CollectFSM.lastCollectAt) >= aH
							then
								_tks(function()
									ay.CollectAllMoney(_F)
								end)
							end
							local aI = _mx(0.5, _tn(av("ADPlaceCheck", 3.0)) or 3.0)
							if
								av("ADAutoPlaceBest", _F)
								and not RT.PlaceFSM.busy
								and (aF - RT.PlaceFSM.lastPlaceAt) >= aI
							then
								_tks(function()
									ay.PlaceBestUnits(_F)
								end)
							end
							local aJ = _mx(0.5, _tn(av("ADUpgradeDelay", 4.0)) or 4.0)
							if
								av("ADAutoUpgrades", _F)
								and not RT.UpgradeFSM.busy
								and (aF - RT.UpgradeFSM.lastCheckAt) >= aJ
							then
								_tks(function()
									aA.StepUpgrades(_F)
								end)
							end
							local aK = _mx(1.0, _tn(av("ADRebirthDelay", 5.0)) or 5.0)
							if
								av("ADAutoRebirth", _F)
								and not RT.RebirthFSM.busy
								and (aF - RT.RebirthFSM.lastCheckAt) >= aK
							then
								_tks(function()
									aA.StepRebirth(_F)
								end)
							end
							if
								(av("AutoClaimQuests", _F) or av("ADAutoClaimQuests", _F))
								and not RT.QuestFSM.busy
								and (aF - RT.QuestFSM.lastCheckAt) >= 10.0
							then
								_tks(function()
									aB.StepQuests(_F)
								end)
							end
							local aL = _mx(1.0, _tn(av("ADPotionCheck", 5.0)) or 5.0)
							if
								av("ADAutoPotion", _F)
								and not RT.PotionFSM.busy
								and (aF - RT.PotionFSM.lastCheckAt) >= aL
							then
								_tks(function()
									aB.StepPotions(_F)
								end)
							end
							local aM = _mx(60, _tn(av("ADRedeemRetry", 300)) or 300)
							if
								av("ADAutoRedeemCodes", _F)
								and not RT.CodeFSM.busy
								and (aF - RT.CodeFSM.lastCheckAt) >= aM
							then
								_tks(function()
									aB.RedeemAllCodes(_F)
								end)
							end
							local aN = _mx(30, _tn(av("ADStatReportInterval", 300)) or 300)
							if
								av("ADStatReports", _F)
								and not RT.WebhookFSM.busy
								and (aF - RT.WebhookFSM.lastStatPostAt) >= aN
							then
								_tks(function()
									aC.SendStatReport(_F)
								end)
							end
							aD(aF)
						end
						task.defer(function()
							if S.Unloaded then
								return
							end
							au("FarmExt_Warmup", function()
								ax.CaptureSessionBaselines()
								az.RefreshDiceCatalog()
								aB.RefreshPotionCatalog()
								aC.HookRollFeed()
							end)
						end)
						_tin(S.StepHooks, {
							name = "Module02_AutofarmDiceRolls",
							fn = function()
								au("Module02_Step", aE)
							end,
						})
						_tin(S.UnloadHooks, function()
							local aF = {
								"ADAutoRoll",
								"ADAutoHideRolls",
								"ADAutoBuyBestDice",
								"ADAutoEquipBestDice",
								"ADAutoCollectMoney",
								"ADAutoPlaceBest",
								"ADAutoUpgrades",
								"ADAutoRebirth",
								"AutoClaimQuests",
								"ADAutoClaimQuests",
								"ADAutoPotion",
								"ADAutoRedeemCodes",
								"ADRollAlerts",
								"ADStatReports",
							}
							for _, f in _ip(aF) do
								am[f] = _F
							end
							az.RestoreRollGuis()
							for _, aG in _ip(RT.TempConns) do
								ax.DisconnectConn(aG)
							end
							table.clear(RT.TempConns)
							RT.DiceFSM.busy = _F
							RT.CollectFSM.busy = _F
							RT.PlaceFSM.busy = _F
							RT.UpgradeFSM.busy = _F
							RT.RebirthFSM.busy = _F
							RT.QuestFSM.busy = _F
							RT.PotionFSM.busy = _F
							RT.CodeFSM.busy = _F
							RT.WebhookFSM.busy = _F
						end)
					end
				end
			end)()
			if type(ah) == "function" then
				ah(ag)
			end
		end
		do
			local ah = (function()
				return function(ai)
					if type(ai) ~= "table" then
						return
					end
					local aj = ai.Library
					local ak = ai.Tabs or {}
					local al = ak.UnitsTab or ai.UnitsTab
					local am = ak.TowerTab or ai.TowerTab
					local S = ai.S or {}
					local an = ai.State or {}
					local ao = ai.safeCall
					local ap = ai.getFlag
					local aq = ai.Players or game:GetService("Players")
					local ar = ai.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local as = ai.HttpService or game:GetService("HttpService")
					local at = ai.LocalPlayer or (aq and aq.LocalPlayer)
					local au = ai.getCharacter
					local av = ai.getRoot
					local aw = ai.getServiceSignal
					local ax = ai.fireService
					local ay = ai.parseSuffixNumber
					local az = ai.findMyPlot
					if type(ao) ~= "function" then
						ao = function(aA, fn, ...)
							local ok, aB = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:UnitsTower] " .. _ts(aA) .. ": " .. _ts(aB))
							end
							return ok, aB
						end
					end
					if type(ap) ~= "function" then
						ap = function(aA, aB)
							if type(an) == "table" and an[aA] ~= nil then
								return an[aA]
							end
							local aC = aj and aj.Flags or {}
							if aC[aA] ~= nil then
								return aC[aA]
							end
							local aD = aj and aj.Toggles and aj.Toggles[aA]
							if type(aD) == "table" and aD.Value ~= nil then
								return aD.Value
							end
							local aE = aj and aj.Options and aj.Options[aA]
							if type(aE) == "table" and aE.Value ~= nil then
								return aE.Value
							end
							return aB
						end
					end
					if type(ay) ~= "function" then
						ay = function(aA)
							local aB = _ts(aA or ""):lower():gsub("[%s,%$]", "")
							local aC, aD = aB:match("^([%d%.]+)([a-z]*)$")
							local n = _tn(aC)
							if not n then
								return 0
							end
							local aE =
								{ k = 1e3, m = 1e6, b = 1e9, t = 1e12, qa = 1e15, qi = 1e18, sx = 1e21, sp = 1e24 }
							return n * (aE[aD] or 1)
						end
					end
					local function aA(aB)
						local gg = (type(getgenv) == "function" and getgenv)
							or (type(_G) == "table" and _rg(_G, "getgenv"))
						if type(gg) == "function" then
							local aC, aD = _pc(gg)
							if aC and type(aD) == "table" then
								local aE = _rg(aD, aB)
								if aE ~= nil then
									return aE
								end
							end
						end
						if type(getfenv) == "function" then
							local aC, aD = _pc(getfenv, 0)
							if aC and type(aD) == "table" then
								local aE = _rg(aD, aB)
								if aE ~= nil then
									return aE
								end
							end
						end
						return type(_G) == "table" and _rg(_G, aB) or nil
					end
					local aB = {
						getgenv = (type(getgenv) == "function" and getgenv)
							or (type(_G) == "table" and _rg(_G, "getgenv"))
							or nil,
						request = aA("request") or aA("http_request"),
						syn = aA("syn"),
						firetouchinterest = aA("firetouchinterest"),
						fireproximityprompt = aA("fireproximityprompt"),
					}
					local function aC()
						if type(aB.request) == "function" then
							return aB.request
						end
						if type(aB.syn) == "table" and type(aB.syn.request) == "function" then
							return aB.syn.request
						end
						local aD = aA("request") or aA("http_request")
						if type(aD) == "function" then
							return aD
						end
						local aE = aA("http")
						if type(aE) == "table" and type(aE.request) == "function" then
							return aE.request
						end
						return nil
					end
					local function aD()
						local gg = aB.getgenv
							or (type(getgenv) == "function" and getgenv)
							or (type(_G) == "table" and _rg(_G, "getgenv"))
						if type(gg) == "function" then
							local ok, aE = _pc(gg)
							if ok and type(aE) == "table" then
								return aE
							end
						end
						return nil
					end
					local function aE(aF)
						if not aj or type(aj.Options) ~= "table" then
							return _F
						end
						return aj.Options[aF] == nil and (not aj.Toggles or aj.Toggles[aF] == nil)
					end
					local function aF(aG, aH)
						if aj and aj.Options and aj.Options[aG] ~= nil then
							local aI = aj.Options[aG]
							if type(aI) == "table" and aI.Value ~= nil then
								return aI.Value
							end
						end
						if aj and aj.Toggles and aj.Toggles[aG] ~= nil then
							local aI = aj.Toggles[aG]
							if type(aI) == "table" and aI.Value ~= nil then
								return aI.Value
							end
						end
						if aj and aj.Flags and aj.Flags[aG] ~= nil then
							return aj.Flags[aG]
						end
						return ap(aG, aH)
					end
					local function aG(aH, aI, aJ, aK)
						if aj and type(aj.Notify) == "function" then
							_pc(function()
								aj:Notify({
									Title = _ts(aH or "Anime Dice"),
									Description = _ts(aI or ""),
									Time = _tn(aJ) or 3,
									Type = aK or "Info",
								})
							end)
						end
					end
					local aH = ai.UnitsTowerExt or {}
					ai.UnitsTowerExt = aH
					local aI = {
						Initialized = _T,
						SessionStart = os.clock(),
						SellThresholdNum = ay(aF("SellThreshold", "1t")),
						SellSync = _F,
						AutoInstantSell = _F,
						SmartSell = _F,
						KeepTopN = 10,
						SellCheckDelay = 5.0,
						TotalSold = 0,
						LastAutoSellSync = 0,
						LastSellTick = 0,
						LastSmartSellErr = 0,
						SellBusy = _F,
						AutoPlaceBest = _F,
						ReplaceWorstWhenFull = _T,
						PlaceCheckDelay = 5.0,
						CategoryFilter = "All",
						LastPlaceTick = 0,
						PlaceBusy = _F,
						LastPlaceSummary = "Idle",
						AutoLevelUp = _F,
						SmartLevel = _F,
						MaxUnitLevel = _tn(aF("MaxUnitLevel", 100)) or 100,
						LevelDelay = 3.0,
						LastLevelTick = 0,
						LastLevelErr = 0,
						LevelBusy = _F,
						TotalLeveled = 0,
						TargetTraits = {},
						TraitUnits = {},
						ProtectedTraits = {},
						TraitPlacedOnly = _F,
						TraitAllUnits = _F,
						TraitRerollReserve = 0,
						TraitDelay = 0.5,
						AutoTraitReroll = _F,
						LastTraitTick = 0,
						TraitBusy = _F,
						TraitSkipWarned = {},
						TargetGrades = {},
						GradeUnits = {},
						ProtectedGrades = {},
						GradePlacedOnly = _F,
						GradeAllUnits = _F,
						GradeGemsReserve = 0,
						GradeDelay = 0.5,
						AutoGradeReroll = _F,
						LastGradeTick = 0,
						GradeBusy = _F,
						GradeSkipWarned = {},
						AutoBuyBestDice = _F,
						DiceCheckDelay = 10.0,
						LastDiceTick = 0,
						DiceBusy = _F,
						AutoPotion = _F,
						PotionBest = _T,
						SelectedPotions = {},
						PotionCheckDelay = 10.0,
						LastPotionTick = 0,
						PotionBusy = _F,
						SelectedTower = _ts(aF("SelectedTower", "Infinity Tower")),
						TowerExitFloor = _tn(aF("TowerExitFloor", 50)) or 50,
						ExitAtFloor = _F,
						EquipBestTowerTeam = aF("ADEquipBestTowerTeam", _T) ~= _F,
						SmartTower = _F,
						AutoTowers = _F,
						TowerDelay = 1.0,
						LastTowerTick = 0,
						TowerBusy = _F,
						TowerInRun = _F,
						TowerRunTower = "",
						TowerRunStart = 0,
						TowerCurrentFloor = 0,
						TowerFailCount = 0,
						TowerSteps = 0,
						TowerFloorsCleared = 0,
						TowerWins = {},
						TowerTotalWins = 0,
						TowerGems = 0,
						TowerTraits = 0,
						TowerRewards = {},
						TowerRunRewards = {},
						SmartCapOrder = nil,
						SmartCapExpiresAt = 0,
						TowerAlerts = _F,
						TowerWebhookUrl = _ts(aF("ADTowerWebhookUrl", "")),
						TowerHookFields = { ["Tower"] = _T, ["Floors"] = _T, ["Tower Clears"] = _T, ["Run Drops"] = _T },
						InventorySearchQuery = "",
						WarnedOnce = {},
						LocalConnections = {},
						Labels = {},
					}
					aH.State = aI
					local function aJ(aK, aL)
						if not aI.WarnedOnce[aK] then
							aI.WarnedOnce[aK] = _T
							warn("[KatalystHub:Anime_Dice:UnitsTower] " .. _ts(aL))
						end
					end
					local aK = {}
					aH.Data = aK
					local aL = {}
					local aM = {}
					local aN = {
						TraitDisplayToKey = {},
						TraitKeyToDisplay = {},
						GradeDisplayToKey = {},
						GradeKeyToDisplay = {},
						TraitUnitLabelToId = {},
						GradeUnitLabelToId = {},
						PotionDisplayToKey = {},
						TowerOrder = {},
						TowerAliasMap = {},
					}
					aH.Catalogs = aN
					do
						local aO = {
							{ 1e24, "sp" },
							{ 1e21, "sx" },
							{ 1e18, "qi" },
							{ 1e15, "qa" },
							{ 1e12, "t" },
							{ 1e9, "b" },
							{ 1e6, "m" },
							{ 1e3, "k" },
						}
						function aK.formatNumber(aP)
							local n = _tn(aP) or 0
							if n < 0 then
								return "-" .. aK.formatNumber(-n)
							end
							if n < 1000 then
								if n == _mf(n) then
									return _ts(_mf(n))
								end
								return _sf("%.2f", n):gsub("0+$", ""):gsub("%.$", "")
							end
							for _, aQ in _ip(aO) do
								local aR, aS = aQ[1], aQ[2]
								if n >= aR then
									local aT = n / aR
									local aU = _sf("%.2f", aT):gsub("0+$", ""):gsub("%.$", "")
									return aU .. aS
								end
							end
							return _ts(_mf(n))
						end
						function aK.parseNumber(aP)
							if type(aP) == "number" then
								return aP
							end
							local s = _ts(aP or "")
							local aQ = _tn(s)
							if aQ then
								return aQ
							end
							local aR = s:lower():gsub("[%s,%$%+]", "")
							local aS = ay(aR)
							if aS and aS > 0 then
								return aS
							end
							local aT = aR:match("([%d%.]+)")
							return _tn(aT) or 0
						end
						function aK.formatDuration(aP)
							local n = _mx(0, _mf(_tn(aP) or 0))
							if n < 60 then
								return _ts(n) .. "s"
							end
							if n < 3600 then
								return _sf("%dm %02ds", _mf(n / 60), n % 60)
							end
							return _sf("%dh %02dm", _mf(n / 3600), _mf((n % 3600) / 60))
						end
						function aK.safeRequire(aP)
							if _tf(aP) ~= "Instance" or not aP:IsA("ModuleScript") then
								return nil
							end
							if aL[aP] ~= nil then
								if aL[aP] == _F then
									return nil
								end
								return aL[aP]
							end
							local ok, aQ = _pc(require, aP)
							if ok and aQ ~= nil then
								aL[aP] = aQ
								return aQ
							end
							aL[aP] = _F
							return nil
						end
						local function aP(aQ, aR, aS, aT)
							if not aQ or aS > aT then
								return nil
							end
							local aU, aV = _pc(function()
								return aQ:GetChildren()
							end)
							if not aU or type(aV) ~= "table" then
								return nil
							end
							for _, aW in _ip(aV) do
								if aW:IsA("ModuleScript") and aR[aW.Name:lower()] then
									local aX = aK.safeRequire(aW)
									if aX ~= nil then
										return aX, aW
									end
								end
							end
							if aS < aT then
								for _, aW in _ip(aV) do
									if
										aW:IsA("Folder")
										or aW:IsA("Configuration")
										or aW:IsA("Model")
										or aW:IsA("ModuleScript")
									then
										local aX, aY = aP(aW, aR, aS + 1, aT)
										if aX ~= nil then
											return aX, aY
										end
									end
								end
							end
							return nil
						end
						function aK.findGameModule(aQ, aR)
							if aL[aQ] ~= nil then
								if aL[aQ] == _F then
									return nil
								end
								return aL[aQ]
							end
							if not ar then
								return nil
							end
							local aS = {}
							for _, aT in _ip(aR) do
								aS[_ts(aT):lower()] = _T
							end
							local aT = {
								ar:FindFirstChild("Modules"),
								ar:FindFirstChild("Shared"),
								ar:FindFirstChild("Controllers"),
								ar:FindFirstChild("Configs"),
								ar:FindFirstChild("Config"),
								ar:FindFirstChild("Data"),
								ar:FindFirstChild("Client"),
								ar,
							}
							for _, aU in _ip(aT) do
								if aU then
									local aV = aP(aU, aS, 0, 3)
									if aV ~= nil then
										aL[aQ] = aV
										return aV
									end
								end
							end
							if at then
								local ps = at:FindFirstChild("PlayerScripts")
								if ps then
									local aU = aP(ps, aS, 0, 4)
									if aU ~= nil then
										aL[aQ] = aU
										return aU
									end
								end
							end
							return nil
						end
						function aK.getDataController()
							return aK.findGameModule(
								"key:DataController",
								{ "DataController", "ClientData", "PlayerDataController" }
							)
						end
						function aK.getUnitUtil()
							return aK.findGameModule(
								"key:UnitUtil",
								{ "UnitUtil", "UnitUtils", "UnitHelper", "UnitsConfig", "UnitConfig" }
							)
						end
						function aK.getTraitsMod()
							return aK.findGameModule(
								"key:TraitsMod",
								{ "TraitsMod", "Traits", "TraitConfig", "TraitsConfig" }
							)
						end
						function aK.getGradesMod()
							return aK.findGameModule(
								"key:GradesMod",
								{ "GradesMod", "Grades", "GradeConfig", "GradesConfig" }
							)
						end
						function aK.getTowersMod()
							return aK.findGameModule(
								"key:TowersMod",
								{ "TowersMod", "Towers", "TowerConfig", "TowersConfig" }
							)
						end
						function aK.getPlotConfig()
							return aK.findGameModule("key:PlotConfig", { "PlotConfig", "PlotsConfig", "PlotUtil" })
						end
						function aK.getBoostConfig()
							return aK.findGameModule(
								"key:BoostConfig",
								{ "BoostConfig", "BoostsConfig", "PotionConfig", "PotionsConfig" }
							)
						end
						function aK.getDiceMod()
							return aK.findGameModule("key:DiceMod", { "DiceMod", "Dice", "DiceConfig", "DicesConfig" })
						end
						function aK.getBuffCtrl()
							return aK.findGameModule(
								"key:BuffCtrl",
								{ "BuffCtrl", "BuffController", "BuffsController" }
							)
						end
						function aK.getUnitController()
							return aK.findGameModule("key:UnitController", { "UnitController", "UnitsController" })
						end
						function aK.resolveRemote(aQ, aR)
							local aS = type(aR) == "table" and aR or { aR }
							for _, aT in _ip(aS) do
								local aU = _ts(aQ) .. ":" .. _ts(aT)
								local aV = aM[aU]
								if aV and _tf(aV) == "Instance" and aV.Parent then
									return aV, aT
								end
								if type(aw) == "function" then
									local aW = aw(aQ, aT)
									if aW then
										aM[aU] = aW
										return aW, aT
									end
								end
								if ar then
									local aW = {
										ar:FindFirstChild("Packages"),
										ar:FindFirstChild("Remotes"),
										ar:FindFirstChild("Events"),
										ar:FindFirstChild("Functions"),
										ar:FindFirstChild("Services"),
										ar:FindFirstChild("Network"),
										ar,
									}
									for _, aX in _ip(aW) do
										if aX then
											for _, aY in _ip(aX:GetDescendants()) do
												if aY.Name == aQ then
													local aZ = aY:FindFirstChild(aT, _T)
													if
														aZ
														and (
															aZ:IsA("RemoteEvent")
															or aZ:IsA("RemoteFunction")
															or aZ:IsA("UnreliableRemoteEvent")
															or aZ:IsA("BindableEvent")
															or aZ:IsA("BindableFunction")
														)
													then
														aM[aU] = aZ
														return aZ, aT
													end
													for _, a0 in _ip({ "RE", "RF", "Events", "Functions" }) do
														local a1 = aY:FindFirstChild(a0)
														local a2 = a1 and a1:FindFirstChild(aT)
														if a2 then
															aM[aU] = a2
															return a2, aT
														end
													end
												end
											end
										end
									end
									local aX = ar:FindFirstChild(aT, _T)
									if aX and aX.Parent and aX.Parent.Name:lower():find(aQ:lower(), 1, _T) then
										aM[aU] = aX
										return aX, aT
									end
								end
							end
							return nil, nil
						end
						function aK.callRemote(aQ, aR, ...)
							local aS, aT = aK.resolveRemote(aQ, aR)
							if not aS then
								return _F, "remote_missing", nil
							end
							local aU = table.pack(...)
							if aS:IsA("RemoteEvent") then
								local ok, aV = _pc(function()
									aS:FireServer(table.unpack(aU, 1, aU.n))
								end)
								return ok, ok and _T or aV, aT
							elseif aS:IsA("RemoteFunction") then
								local ok, aV = _pc(function()
									return aS:InvokeServer(table.unpack(aU, 1, aU.n))
								end)
								return ok, aV, aT
							elseif aS:IsA("BindableEvent") then
								local ok, aV = _pc(function()
									aS:Fire(table.unpack(aU, 1, aU.n))
								end)
								return ok, ok and _T or aV, aT
							elseif aS:IsA("BindableFunction") then
								local ok, aV = _pc(function()
									return aS:Invoke(table.unpack(aU, 1, aU.n))
								end)
								return ok, aV, aT
							elseif type(aS.Fire) == "function" then
								local ok, aV = _pc(function()
									aS:Fire(table.unpack(aU, 1, aU.n))
								end)
								return ok, ok and _T or aV, aT
							end
							return _F, "unsupported_remote", aT
						end
						function aK.callDC(aQ, aR, ...)
							local dc = aK.getDataController()
							if type(dc) ~= "table" then
								return aR
							end
							local aS = type(aQ) == "table" and aQ or { aQ }
							local aT = table.pack(...)
							for _, aU in _ip(aS) do
								local fn = dc[aU]
								if type(fn) == "function" then
									local ok, aV = _pc(fn, table.unpack(aT, 1, aT.n))
									if not ok then
										ok, aV = _pc(fn, dc, table.unpack(aT, 1, aT.n))
									end
									if ok and aV ~= nil then
										return aV
									end
								elseif dc.Data and type(dc.Data) == "table" and dc.Data[aU] ~= nil then
									return dc.Data[aU]
								end
							end
							return aR
						end
						function aK.getInventory()
							local aQ = aK.callDC({ "Inventory", "GetInventory", "Items" }, nil)
							if type(aQ) == "table" then
								return aQ
							end
							return {}
						end
						function aK.getInventoryItemCount(aQ)
							local aR = 0
							local aS = _ts(aQ or ""):lower()
							for _, aT in _pr(aK.getInventory()) do
								if type(aT) == "table" then
									local aU = _ts(aT.name or aT.Name or aT.id or ""):lower()
									if aU == aS then
										aR = aR + (_tn(aT.amount or aT.Amount or aT.count or 1) or 0)
									end
								end
							end
							if aR == 0 and at then
								local aT = at:GetAttribute(aQ) or at:GetAttribute(aQ:gsub("%s+", ""))
								if _tn(aT) then
									aR = _tn(aT)
								end
							end
							return aR
						end
						function aK.getPlayerMoney()
							local aQ = aK.callDC({ "Money", "GetMoney", "Cash" }, nil)
							if aQ ~= nil then
								return aK.parseNumber(aQ)
							end
							if at then
								local ls = at:FindFirstChild("leaderstats")
								local aR = ls and (ls:FindFirstChild("Money") or ls:FindFirstChild("Cash"))
								if aR and aR.Value ~= nil then
									return aK.parseNumber(aR.Value)
								end
								local aS = at:GetAttribute("Money") or at:GetAttribute("Cash")
								if aS ~= nil then
									return aK.parseNumber(aS)
								end
							end
							return 0
						end
						function aK.getPlayerGems()
							local aQ = aK.callDC({ "Gems", "GetGems" }, nil)
							if aQ ~= nil then
								return aK.parseNumber(aQ)
							end
							local aR = aK.getInventoryItemCount("Gems")
							if aR > 0 then
								return aR
							end
							if at then
								local ls = at:FindFirstChild("leaderstats")
								local aS = ls and ls:FindFirstChild("Gems")
								if aS and aS.Value ~= nil then
									return aK.parseNumber(aS.Value)
								end
								local aT = at:GetAttribute("Gems")
								if aT ~= nil then
									return aK.parseNumber(aT)
								end
							end
							return 0
						end
						function aK.getPlayerRebirths()
							local aQ = aK.callDC({ "Rebirths", "GetRebirths", "Rebirth" }, nil)
							if aQ ~= nil then
								return _mf(aK.parseNumber(aQ))
							end
							if at then
								local ls = at:FindFirstChild("leaderstats")
								local aR = ls and (ls:FindFirstChild("Rebirths") or ls:FindFirstChild("Rebirth"))
								if aR and aR.Value ~= nil then
									return _mf(aK.parseNumber(aR.Value))
								end
								local aS = at:GetAttribute("Rebirths")
								if aS ~= nil then
									return _mf(aK.parseNumber(aS))
								end
							end
							return 0
						end
						function aK.getUpgrades()
							local aQ = aK.callDC({ "Upgrades", "GetUpgrades" }, {})
							return type(aQ) == "table" and aQ or {}
						end
						function aK.getOwnedDice()
							local aQ = aK.callDC({ "OwnedDice", "GetOwnedDice", "Dice" }, {})
							return type(aQ) == "table" and aQ or {}
						end
						function aK.getTowerTeam()
							local aQ = aK.callDC({ "TowerTeam", "GetTowerTeam" }, {})
							return type(aQ) == "table" and aQ or {}
						end
						function aK.getActiveTowerFloor()
							local aQ = aK.callDC({ "TowerFloor", "GetTowerFloor", "CurrentTowerFloor" }, nil)
							if _tn(aQ) then
								return _tn(aQ)
							end
							if at then
								local aR = at:GetAttribute("TowerFloor") or at:GetAttribute("CurrentFloor")
								if _tn(aR) then
									return _tn(aR)
								end
							end
							return 0
						end
						function aK.getActiveTowerName()
							local aQ = aK.callDC({ "ActiveTower", "CurrentTower", "GetActiveTower" }, nil)
							if type(aQ) == "string" and aQ ~= "" then
								return aQ
							elseif type(aQ) == "table" and type(aQ.tower or aQ.name) == "string" then
								return aQ.tower or aQ.name
							end
							if at then
								local aR = at:GetAttribute("ActiveTower") or at:GetAttribute("CurrentTower")
								if type(aR) == "string" and aR ~= "" then
									return aR
								end
							end
							return nil
						end
						function aK.getEntryConfig(aQ)
							if not aQ then
								return nil
							end
							local aR = aK.getUnitUtil()
							if type(aR) == "table" then
								for _, aS in _ip({ "getEntryConfig", "GetEntryConfig", "GetUnitConfig", "GetConfig", "Get" }) do
									local fn = aR[aS]
									if type(fn) == "function" then
										local ok, aT = _pc(fn, aQ)
										if not ok then
											ok, aT = _pc(fn, aR, aQ)
										end
										if ok and type(aT) == "table" then
											return aT
										end
									end
								end
								if type(aR[aQ]) == "table" then
									return aR[aQ]
								end
							end
							return nil
						end
						function aK.isUnitEntry(aQ)
							if type(aQ) ~= "table" then
								return _F
							end
							local aR = aQ.name or aQ.Name or aQ.unitId
							if not aR then
								return _F
							end
							local aS = aK.getEntryConfig(aR)
							if type(aS) == "table" and aS.kind ~= nil then
								return aS.kind == "Unit"
							end
							if aQ.kind ~= nil then
								return aQ.kind == "Unit"
							end
							local aT = aQ.attributes or aQ.Attributes
							if
								type(aT) == "table"
								and (
									aT.lvl ~= nil
									or aT.level ~= nil
									or aT.trait ~= nil
									or aT.grade ~= nil
									or aT.income ~= nil
								)
							then
								return _T
							end
							return aQ.lvl ~= nil or aQ.level ~= nil or aQ.trait ~= nil or aQ.grade ~= nil
						end
						function aK.getBuffMultiplier(aQ, aR)
							local aS = aK.getBuffCtrl()
							if type(aS) == "table" and type(aS.GetBuff) == "function" then
								local ok, aT = _pc(aS.GetBuff, aQ)
								if not ok then
									ok, aT = _pc(aS.GetBuff, aS, aQ)
								end
								if ok and _tn(aT) then
									return _tn(aT)
								end
							end
							return aR or 1
						end
						function aK.getUnitAttributes(aQ)
							if type(aQ) ~= "table" then
								return {}
							end
							local aR = aQ.attributes or aQ.Attributes
							if type(aR) == "table" then
								return aR
							end
							return aQ
						end
						function aK.getUnitLevelPrice(aQ, aR)
							local aS = aK.getUnitUtil()
							if type(aS) == "table" and type(aS.GetLevelPrice) == "function" then
								local ok, aT = _pc(aS.GetLevelPrice, aQ, aR or {})
								if not ok then
									ok, aT = _pc(aS.GetLevelPrice, aS, aQ, aR or {})
								end
								if ok and _tn(aT) then
									return _tn(aT)
								end
							end
							local aT = _tn((aR and (aR.lvl or aR.level)) or 1) or 1
							return _mf(100 * (1.28 ^ _mx(0, aT - 1)))
						end
						function aK.getTraitMultiplier(aQ)
							if not aQ or aQ == "" then
								return 1
							end
							local aR = aK.getTraitsMod()
							if type(aR) == "table" and type(aR[aQ]) == "table" then
								local t = aR[aQ]
								return _tn(t.incomeMultiplier or t.moneyMult or t.mult or 1) or 1
							end
							return 1
						end
						function aK.getGradeMultiplier(aQ)
							if not aQ or aQ == "" then
								return 1
							end
							local aR = aK.getGradesMod()
							if type(aR) == "table" and type(aR[aQ]) == "table" then
								local g = aR[aQ]
								return _tn(g.incomeMultiplier or g.moneyMult or g.mult or 1) or 1
							end
							return 1
						end
						function aK.getUnitIncome(aQ)
							if type(aQ) ~= "table" then
								return 0
							end
							local aR = aK.getUnitAttributes(aQ)
							local aS = aK.getUnitUtil()
							if type(aS) == "table" then
								for _, aT in _ip({ "GetIncome", "GetUnitIncome", "CalculateIncome", "GetMoneyPerSec" }) do
									local fn = aS[aT]
									if type(fn) == "function" then
										local ok, aU = _pc(fn, aQ.name or aQ.Name, aR)
										if not ok then
											ok, aU = _pc(fn, aS, aQ.name or aQ.Name, aR)
										end
										if ok and _tn(aU) then
											return _tn(aU)
										end
									end
								end
							end
							local aT = _tn(aR.income or aR.money or aQ.income)
							if aT and aT > 0 then
								return aT
							end
							local aU = aK.getEntryConfig(aQ.name or aQ.Name)
							local aV = _tn(aU and (aU.income or aU.money or aU.baseIncome or aU.cps)) or 0
							if aV <= 0 and aU and _tn(aU.rarity or aU.chance) then
								aV = _mq(_tn(aU.rarity or aU.chance) or 1)
							end
							local aW = _tn(aR.lvl or aR.level or aQ.lvl or 1) or 1
							local aX = aK.getTraitMultiplier(aR.trait or aQ.trait)
							local aY = aK.getGradeMultiplier(aR.grade or aQ.grade)
							return aV * (1 + (aW - 1) * 0.15) * aX * aY
						end
						function aK.getUnitRarityChance(aQ)
							if type(aQ) ~= "table" then
								return 0
							end
							local aR = aK.getEntryConfig(aQ.name or aQ.Name)
							if type(aR) == "table" then
								local c = _tn(aR.chance or aR.rarity or aR.oneIn or aR.weight)
								if c and c > 0 then
									return c
								end
							end
							return _tn(aQ.chance or aQ.rarity or 0) or 0
						end
						function aK.getPlacedUnitEntries()
							local aQ = {}
							local aR = {}
							local aS = aK.callDC({ "Plot", "GetPlot", "PlacedUnits", "GetPlacedUnits" }, nil)
							if type(aS) == "table" then
								for aT, aU in _pr(aS) do
									if type(aU) == "table" then
										local aV = _ts(aU.id or aU.uuid or aU.unitId or aU.uid or "")
										if aK.isUnitEntry(aU) or aU.unitName or aU.name then
											local aW = table.clone(aU)
											aW._slot = aU.slot or aT
											if aV ~= "" then
												aR[aV] = _T
											end
											_tin(aQ, aW)
										end
									elseif type(aU) == "string" and aU ~= "" then
										aR[aU] = _T
									end
								end
							end
							for aT, aU in _pr(aK.getInventory()) do
								if type(aU) == "table" and aK.isUnitEntry(aU) then
									local aV = _ts(aU.id or aU.uuid or aU.uid or aT)
									local aW = aK.getUnitAttributes(aU)
									local aX = aR[aV]
										or aU.placed == _T
										or aW.placed == _T
										or aU.slot ~= nil
										or aW.slot ~= nil
									if aX then
										local aY = _F
										for _, aZ in _ip(aQ) do
											if _ts(aZ.id or aZ.uuid or aZ.uid or "") == aV then
												aY = _T
												break
											end
										end
										if not aY then
											local aZ = table.clone(aU)
											aZ._invKey = aT
											_tin(aQ, aZ)
										end
									end
								end
							end
							return aQ
						end
						function aK.getAllOwnedUnits()
							local aQ = {}
							for aR, aS in _pr(aK.getInventory()) do
								if type(aS) == "table" and aK.isUnitEntry(aS) then
									local aT = table.clone(aS)
									aT._invKey = aR
									aT._uid = _ts(aS.id or aS.uuid or aS.uid or aR)
									_tin(aQ, aT)
								end
							end
							return aQ
						end
						function aK.isUnitProtectedFlagged(aQ)
							if type(aQ) ~= "table" then
								return _F
							end
							local aR = aK.getUnitAttributes(aQ)
							return aQ.locked == _T or aR.locked == _T or aQ.favorited == _T or aR.favorited == _T
						end
						function aK.getMaxPlotSlots()
							local aQ = aK.getPlotConfig()
							local aR = aK.getUnitUtil()
							local aS = aK.getPlayerRebirths()
							for _, aT in _ip({ aQ, aR }) do
								if type(aT) == "table" and type(aT.GetMaxSlots) == "function" then
									local ok, aU = _pc(aT.GetMaxSlots, aS)
									if not ok then
										ok, aU = _pc(aT.GetMaxSlots, aT, aS)
									end
									if ok and _tn(aU) and _tn(aU) > 0 then
										return _mf(_tn(aU))
									end
								end
							end
							local aT = type(az) == "function" and az() or nil
							if aT then
								local aU = aT:FindFirstChild("Slots") or aT:FindFirstChild("UnitSlots")
								if aU then
									local aV = 0
									for _, aW in _ip(aU:GetChildren()) do
										local aX = aW:GetAttribute("RebirthReq") or aW:GetAttribute("Rebirths")
										if not aX or aS >= (_tn(aX) or 0) then
											aV = aV + 1
										end
									end
									if aV > 0 then
										return aV
									end
								end
							end
							return 6
						end
						function aK.getImageAssetUrl(aQ, aR)
							local s = _ts(aQ or ""):match("^%s*(.-)%s*$")
							if s == "" then
								return nil
							end
							local aS = s:match("^(%d+)$") or s:match("rbxassetid://(%d+)")
							if aS then
								if aR then
									return "rbxthumb://type=Asset&id=" .. aS .. "&w=150&h=150"
								end
								return "rbxassetid://" .. aS
							end
							if s:match("^https?://") then
								return s
							end
							return nil
						end
					end
					local aO = {}
					aH.CatalogBuilders = aO
					do
						local aP = { "Mythical", "Divine", "Prodigy", "Fortune", "Giant", "Golden" }
						local aQ = { "SSS", "SS", "S", "A", "B", "C" }
						local aR = { "Infinity Tower", "Pirate Tower", "Dragon Tower", "Hidden Leaf Tower" }
						local function aS(aT)
							if type(aT) ~= "table" then
								return "trait"
							end
							local aU = {}
							if _tn(aT.incomeMultiplier) and _tn(aT.incomeMultiplier) ~= 1 then
								_tin(aU, _sf("x%s inc", aK.formatNumber(aT.incomeMultiplier)))
							end
							if _tn(aT.luck) and _tn(aT.luck) ~= 0 then
								_tin(aU, _sf("+%s%% luck", aK.formatNumber(aT.luck)))
							end
							if _tn(aT.damageMultiplier) and _tn(aT.damageMultiplier) ~= 1 then
								_tin(aU, _sf("x%s dmg", aK.formatNumber(aT.damageMultiplier)))
							end
							if _tn(aT.chance) and _tn(aT.chance) > 0 then
								_tin(aU, _sf("%s%%", aK.formatNumber(aT.chance)))
							end
							if #aU == 0 then
								return "order " .. _ts(aT.order or "?")
							end
							return _tcc(aU, ", ")
						end
						function aO.buildTraitValues()
							local aT = aK.getTraitsMod()
							local aU = {}
							table.clear(aN.TraitDisplayToKey)
							table.clear(aN.TraitKeyToDisplay)
							if type(aT) == "table" then
								for aV, aW in _pr(aT) do
									if type(aW) == "table" and aW.order ~= nil then
										_tin(aU, { name = _ts(aV), order = _tn(aW.order) or 999, ref = aW })
									end
								end
							end
							if #aU > 0 then
								table.sort(aU, function(a, b)
									if a.order ~= b.order then
										return a.order < b.order
									end
									return a.name < b.name
								end)
								local aV = {}
								for _, aW in _ip(aU) do
									local aX = aW.name .. " (" .. aS(aW.ref) .. ")"
									aN.TraitDisplayToKey[aX] = aW.name
									aN.TraitDisplayToKey[aW.name] = aW.name
									aN.TraitKeyToDisplay[aW.name] = aX
									_tin(aV, aX)
								end
								return aV
							end
							for _, aV in _ip(aP) do
								aN.TraitDisplayToKey[aV] = aV
								aN.TraitKeyToDisplay[aV] = aV
							end
							return table.clone(aP)
						end
						function aO.buildGradeValues()
							local aT = aK.getGradesMod()
							local aU = {}
							table.clear(aN.GradeDisplayToKey)
							table.clear(aN.GradeKeyToDisplay)
							if type(aT) == "table" then
								for aV, aW in _pr(aT) do
									if type(aW) == "table" and aW.order ~= nil then
										_tin(
											aU,
											{
												name = _ts(aV),
												order = _tn(aW.order) or 999,
												mult = aW.incomeMultiplier or aW.mult or 1,
											}
										)
									end
								end
							end
							if #aU > 0 then
								table.sort(aU, function(a, b)
									if a.order ~= b.order then
										return a.order < b.order
									end
									return a.name < b.name
								end)
								local aV = {}
								for _, aW in _ip(aU) do
									local aX = aW.name .. " (x" .. _ts(aW.mult) .. ")"
									aN.GradeDisplayToKey[aX] = aW.name
									aN.GradeDisplayToKey[aW.name] = aW.name
									aN.GradeKeyToDisplay[aW.name] = aX
									_tin(aV, aX)
								end
								return aV
							end
							for _, aV in _ip(aQ) do
								aN.GradeDisplayToKey[aV] = aV
								aN.GradeKeyToDisplay[aV] = aV
							end
							return table.clone(aQ)
						end
						function aO.buildTowerValues()
							local aT = aK.getTowersMod()
							local aU = {}
							table.clear(aN.TowerOrder)
							table.clear(aN.TowerAliasMap)
							if type(aT) == "table" and type(aT.GetAll) == "function" then
								local ok, aV = _pc(aT.GetAll)
								if not ok then
									ok, aV = _pc(aT.GetAll, aT)
								end
								if ok and type(aV) == "table" then
									for k, aW in _pr(aV) do
										local aX = type(k) == "string" and k
											or (type(aW) == "table" and _ts(aW.name or aW.Name or ""))
											or ""
										if aX ~= "" then
											local aY = type(aW) == "table" and aW or nil
											if not aY and type(aT.Get) == "function" then
												local aZ, a0 = _pc(aT.Get, aX)
												if aZ and type(a0) == "table" then
													aY = a0
												end
											end
											local aZ = _tn(aY and aY.order) or 99
											aN.TowerOrder[aX] = aZ
											aN.TowerAliasMap[aX] = aX
											_tin(aU, { name = aX, order = aZ })
										end
									end
								end
							end
							if #aU > 0 then
								table.sort(aU, function(a, b)
									if a.order ~= b.order then
										return a.order < b.order
									end
									return a.name < b.name
								end)
								local aV = {}
								for _, aW in _ip(aU) do
									_tin(aV, aW.name)
								end
								return aV
							end
							for i, aV in _ip(aR) do
								aN.TowerOrder[aV] = i
								aN.TowerAliasMap[aV] = aV
							end
							return table.clone(aR)
						end
						function aO.buildPotionValues()
							local aT = aK.getBoostConfig()
							local aU = {}
							local aV = {}
							table.clear(aN.PotionDisplayToKey)
							local aW = type(aT) == "table" and (aT.entries or aT.Boosts or aT) or nil
							if type(aW) == "table" then
								for k, v in _pr(aW) do
									if type(v) == "table" then
										local aX = _ts(v.name or v.Name or k)
										if not aV[aX] then
											aV[aX] = _T
											local aY = v.multiplier or v.mult or v.boost
											local aZ = aY and (aX .. " (x" .. _ts(aY) .. ")") or aX
											aN.PotionDisplayToKey[aZ] = aX
											aN.PotionDisplayToKey[aX] = aX
											_tin(aU, aZ)
										end
									end
								end
							end
							for _, aX in _pr(aK.getInventory()) do
								if type(aX) == "table" and not aK.isUnitEntry(aX) then
									local nm = _ts(aX.name or aX.Name or "")
									if nm:lower():find("potion", 1, _T) or nm:lower():find("boost", 1, _T) then
										if not aV[nm] then
											aV[nm] = _T
											aN.PotionDisplayToKey[nm] = nm
											_tin(aU, nm)
										end
									end
								end
							end
							table.sort(aU)
							if #aU == 0 then
								return { "(potion list failed to load)" }
							end
							return aU
						end
						function aO.normalizeMultiSelection(aT, aU)
							local aV = {}
							local aW = {}
							if type(aT) == "string" then
								local aX = (aU and aU[aT]) or aT
								aV[aX] = _T
								_tin(aW, aX)
								return aV, aW
							end
							if type(aT) ~= "table" then
								return aV, aW
							end
							for k, v in _pr(aT) do
								local aX = nil
								if type(k) == "number" and type(v) == "string" then
									aX = v
								elseif type(k) == "string" and v then
									aX = k
								end
								if aX then
									local aY = (aU and aU[aX]) or aX
									if not aV[aY] then
										aV[aY] = _T
										_tin(aW, aY)
									end
								end
							end
							table.sort(aW)
							return aV, aW
						end
						function aO.buildUnitLabels(aT)
							local aU = aK.getAllOwnedUnits()
							table.clear(aT)
							local aV = {}
							local aW = {}
							for _, u in _ip(aU) do
								local aX = aK.getUnitAttributes(u)
								local aY = _ts(u.name or u.Name or "Unit")
								local aZ = _tn(aX.lvl or aX.level or u.lvl or 1) or 1
								local a0 = _ts(aX.trait or u.trait or "None")
								local a1 = _ts(aX.grade or u.grade or "None")
								local a2 = aK.getUnitIncome(u)
								local a3 = _ts(u._uid or u.id or u.uuid or aY)
								local a4 = a3:sub(1, 6)
								aW[a4] = (aW[a4] or 0) + 1
								if aW[a4] > 1 then
									a4 = a4 .. "_" .. _ts(aW[a4])
								end
								local a5 = (u.placed == _T or aX.placed == _T or u.slot ~= nil or aX.slot ~= nil) and " [P]"
									or ""
								local a6 =
									_sf("%s%s | Lv.%d | %s/%s | %s/s #%s", aY, a5, aZ, a0, a1, aK.formatNumber(a2), a4)
								_tin(aV, { label = a6, uid = a3, income = a2 })
							end
							table.sort(aV, function(a, b)
								if a.income ~= b.income then
									return a.income > b.income
								end
								return a.label < b.label
							end)
							local aX = {}
							for _, aY in _ip(aV) do
								aT[aY.label] = aY.uid
								aT[aY.uid] = aY.uid
								_tin(aX, aY.label)
							end
							if #aX == 0 then
								return { "(no units found)" }
							end
							return aX
						end
						function aO.refreshUnitLists(aT)
							local aU = aO.buildUnitLabels(aN.TraitUnitLabelToId)
							local aV = aO.buildUnitLabels(aN.GradeUnitLabelToId)
							local aW = aj and aj.Options and aj.Options["__ADTraitUnits"]
							if aW and type(aW.SetValues) == "function" then
								aW:SetValues(aU)
							end
							local aX = aj and aj.Options and aj.Options["__ADGradeUnits"]
							if aX and type(aX.SetValues) == "function" then
								aX:SetValues(aV)
							end
							local aY = aj and aj.Options and aj.Options["ADTargetTraits"]
							if aY and type(aY.SetValues) == "function" then
								local aZ = aO.buildTraitValues()
								if #aZ > 0 then
									aY:SetValues(aZ)
								end
							end
							local aZ = aj and aj.Options and aj.Options["ADTargetGrades"]
							if aZ and type(aZ.SetValues) == "function" then
								local a0 = aO.buildGradeValues()
								if #a0 > 0 then
									aZ:SetValues(a0)
								end
							end
							if aT then
								aG("Reroll", "Unit lists refreshed.", 2.5, "Info")
							end
						end
					end
					local aP = {}
					aH.Sell = aP
					do
						local function aQ(aR)
							local aS = aI.Labels.SellStatus
							if aS and type(aS.SetText) == "function" then
								_pc(aS.SetText, aS, aR)
							end
						end
						function aP.setThreshold(aR, aS)
							local aT = _ts(aR or ""):gsub("%s+", "")
							if aT == "" or aT == "0" then
								aI.SellThresholdNum = 0
								an.SellThreshold = "0"
								aQ("Threshold: off | Sold: " .. _ts(aI.TotalSold))
								if not aS then
									aG("Auto Sell", "Threshold off.", 2, "Info")
								end
								if aI.SellSync then
									aP.syncGameAutoSell(_T, _T)
								end
								return 0
							end
							local aU = aK.parseNumber(aT)
							if aU > 0 then
								aI.SellThresholdNum = aU
								an.SellThreshold = aT
								local aV = aK.formatNumber(aU) .. " (" .. aT .. ")"
								aQ("Threshold: " .. aV .. " | Sold: " .. _ts(aI.TotalSold))
								if not aS then
									aG("Auto Sell", "Threshold: " .. aV, 2.5, "Info")
								end
								if aI.SellSync then
									aP.syncGameAutoSell(_T, _T)
								end
								return aU
							end
							if not aS then
								aG("Auto Sell", "Not understood, e.g. 1t", 2.5, "Warning")
							end
							return aI.SellThresholdNum
						end
						function aP.syncGameAutoSell(aR, aS)
							aI.SellSync = aR and _T or _F
							an.ADApplyThresholdToGame = aI.SellSync
							local aT = aK.resolveRemote("SellService", { "UpdateAutoSell", "SetAutoSell" })
							if aI.SellSync then
								if aI.SellThresholdNum <= 0 then
									if not aS then
										aG("Auto Sell", "Set a threshold first (e.g. 1t).", 2.5, "Warning")
									end
									return _F
								end
								if aT then
									aK.callRemote(
										"SellService",
										{ "UpdateAutoSell", "SetAutoSell" },
										aI.SellThresholdNum
									)
									aI.LastAutoSellSync = os.clock()
									if not aS then
										aG(
											"Auto Sell",
											"Game auto-sell synced: " .. aK.formatNumber(aI.SellThresholdNum),
											2,
											"Success"
										)
									end
									return _T
								end
								return _F
							else
								if aT then
									aK.callRemote("SellService", { "UpdateAutoSell", "SetAutoSell" }, 0)
								end
								if not aS then
									aG("Auto Sell", "Game auto-sell off.", 2, "Info")
								end
								return _T
							end
						end
						function aP.computeSmartSellThreshold()
							local aR = aK.getAllOwnedUnits()
							local aS = _mx(1, _mf(_tn(aI.KeepTopN) or 10))
							if #aR <= aS then
								return 0, nil
							end
							table.sort(aR, function(a, b)
								local aT = aK.getUnitIncome(a)
								local aU = aK.getUnitIncome(b)
								if aT ~= aU then
									return aT > aU
								end
								return aK.getUnitRarityChance(a) > aK.getUnitRarityChance(b)
							end)
							local aT = aR[aS]
							if not aT then
								return 0, nil
							end
							local aU = aK.getUnitRarityChance(aT)
							local aV = aK.getUnitIncome(aT)
							if aV > 0 then
								return aV, aU
							end
							return aU, aU
						end
						function aP.sellNow(aR)
							if aI.SellBusy then
								return 0
							end
							aI.SellBusy = _T
							local aS, aT = _pc(function()
								local aU = aI.SellThresholdNum
								if aI.SmartSell then
									local aV, aW = aP.computeSmartSellThreshold()
									if aV > 0 then
										aU = _mx(aU, aV)
										if aW and aW > 0 and aR then
											aG("Auto Sell", "Smart sell: keep 1 in " .. aK.formatNumber(aW), 2, "Info")
										end
									end
								end
								if aU <= 0 then
									if aR then
										aG("Sell", "Set a threshold first (e.g. 1t).", 2.5, "Warning")
									end
									return 0
								end
								local aV = aK.resolveRemote("SellService", { "SellInventory", "SellUnits", "Sell" })
								if not aV then
									if aR then
										aG("Sell", "SellService remote missing.", 2.5, "Error")
									end
									return 0
								end
								local ok, aW =
									aK.callRemote("SellService", { "SellInventory", "SellUnits", "Sell" }, aU)
								if ok and _tn(aW) and _tn(aW) > 0 then
									local aX = _mf(_tn(aW))
									aI.TotalSold = aI.TotalSold + aX
									aQ("Threshold: " .. aK.formatNumber(aU) .. " | Sold: " .. _ts(aI.TotalSold))
									aG("Sell", _ts(aX) .. " units sold.", 2.5, "Success")
									return aX
								end
								local aX = {}
								local aY = {}
								for _, p in _ip(aK.getPlacedUnitEntries()) do
									local aZ = _ts(p.id or p.uuid or p.uid or "")
									if aZ ~= "" then
										aY[aZ] = _T
									end
								end
								for _, u in _ip(aK.getAllOwnedUnits()) do
									local aZ = _ts(u._uid or "")
									if aZ ~= "" and not aY[aZ] and not aK.isUnitProtectedFlagged(u) then
										local a0 = aK.getUnitIncome(u)
										if a0 > 0 and a0 < aU then
											_tin(aX, aZ)
										end
									end
								end
								if #aX > 0 then
									local aZ, a0 =
										aK.callRemote("SellService", { "SellUnits", "SellInventory", "Sell" }, aX)
									if aZ then
										local a1 = _tn(a0) or #aX
										if a1 > 0 then
											aI.TotalSold = aI.TotalSold + a1
											aQ("Threshold: " .. aK.formatNumber(aU) .. " | Sold: " .. _ts(aI.TotalSold))
											aG("Sell", _ts(a1) .. " units sold.", 2.5, "Success")
											return a1
										end
									end
								end
								if aR then
									aG("Sell", "No eligible units below threshold.", 2, "Info")
								end
								return 0
							end)
							aI.SellBusy = _F
							if not aS then
								if os.clock() - aI.LastSmartSellErr > 60 then
									aI.LastSmartSellErr = os.clock()
									aG("Sell", "Smart sell skipped: " .. _ts(aT), 2.5, "Warning")
								end
								return 0
							end
							return aT or 0
						end
						function aP.filterInventory(aR)
							aI.InventorySearchQuery = _ts(aR or "")
							local q = aI.InventorySearchQuery:lower():gsub("^%s+", ""):gsub("%s+$", "")
							local aS = aK.getAllOwnedUnits()
							local aT = {}
							for _, u in _ip(aS) do
								local aU = aK.getUnitAttributes(u)
								local aV = _ts(u.name or u.Name or "Unit")
								local aW = _ts(aU.trait or u.trait or "")
								local aX = _ts(aU.grade or u.grade or "")
								local aY = (aV .. " " .. aW .. " " .. aX):lower()
								if q == "" or aY:find(q, 1, _T) then
									_tin(
										aT,
										{
											name = aV,
											trait = aW ~= "" and aW or "None",
											grade = aX ~= "" and aX or "None",
											lvl = _tn(aU.lvl or u.lvl or 1) or 1,
											income = aK.getUnitIncome(u),
										}
									)
								end
							end
							table.sort(aT, function(a, b)
								return a.income > b.income
							end)
							local aU = {}
							for i = 1, _mn(3, #aT) do
								local m = aT[i]
								_tin(
									aU,
									_sf(
										"%s Lv.%d (%s/%s, %s/s)",
										m.name,
										m.lvl,
										m.trait,
										m.grade,
										aK.formatNumber(m.income)
									)
								)
							end
							local aV = _ts(#aT) .. " units listed."
							if #aU > 0 then
								aV = aV .. " Top: " .. _tcc(aU, " | ")
							end
							local aW = aI.Labels.InventorySummary
							if aW and type(aW.SetText) == "function" then
								_pc(aW.SetText, aW, aV)
							end
							return aT
						end
					end
					local aQ = {}
					aH.PlaceLevel = aQ
					do
						local function aR(aS)
							aI.LastPlaceSummary = aS
							local aT = aI.Labels.PlaceStatus
							if aT and type(aT.SetText) == "function" then
								_pc(aT.SetText, aT, aS)
							end
						end
						local function aS()
							local aT = aK.getMaxPlotSlots()
							local aU = {}
							local aV = type(az) == "function" and az() or nil
							local aW = aK.callDC({ "Plot", "GetPlot", "PlacedUnits" }, nil)
							for i = 1, aT do
								local aX = _ts(i)
								local aY = nil
								if type(aW) == "table" then
									local aZ = aW[i] or aW[aX] or aW["Slot" .. aX]
									if type(aZ) == "table" and (aZ.name or aZ.Name or aZ.id or aZ.unitId) then
										aY = aZ
									end
								end
								local aZ = nil
								if aV then
									local a0 = aV:FindFirstChild("Slots") or aV:FindFirstChild("UnitSlots") or aV
									aZ = a0:FindFirstChild("Slot" .. aX) or a0:FindFirstChild(aX)
								end
								_tin(
									aU,
									{ index = i, key = aX, instance = aZ, occupied = aY, income = aY
											and aK.getUnitIncome(aY)
										or 0 }
								)
							end
							return aU
						end
						function aQ.runPlaceBest(aT)
							if aI.PlaceBusy then
								return _F
							end
							aI.PlaceBusy = _T
							local aU, aV = _pc(function()
								local aW = aK.getAllOwnedUnits()
								if #aW == 0 then
									aR("Placed: 0 (no units in inventory)")
									if aT then
										aG("Place Best", "No units in inventory.", 2, "Info")
									end
									return
								end
								local aX = {}
								if aI.CategoryFilter == "Best Per Category" then
									local aY = {}
									for _, u in _ip(aW) do
										local nm = _ts(u.name or u.Name or "Unit")
										local aZ = aK.getUnitIncome(u)
										local a0 = aY[nm]
										if not a0 or aZ > a0._calcIncome then
											u._calcIncome = aZ
											aY[nm] = u
										end
									end
									for _, u in _pr(aY) do
										_tin(aX, u)
									end
								else
									for _, u in _ip(aW) do
										u._calcIncome = aK.getUnitIncome(u)
										u._calcChance = aK.getUnitRarityChance(u)
										_tin(aX, u)
									end
								end
								table.sort(aX, function(a, b)
									if aI.CategoryFilter == "Highest Rarity" then
										if a._calcChance ~= b._calcChance then
											return (a._calcChance or 0) > (b._calcChance or 0)
										end
									end
									return (a._calcIncome or 0) > (b._calcIncome or 0)
								end)
								local aY = aS()
								local aZ = {}
								for _, s in _ip(aY) do
									if s.occupied then
										local a0 = _ts(s.occupied.id or s.occupied.uuid or s.occupied.uid or "")
										if a0 ~= "" then
											aZ[a0] = _T
										end
									end
								end
								local a0 = aK.resolveRemote("PlotService", { "InteractSlot", "PlaceUnit", "EquipSlot" })
								if not a0 then
									local a1 = aK.callRemote("UnitService", { "EquipBest" })
									if not a1 then
										a1 = aK.callRemote("PlotService", { "EquipBest" })
									end
									if a1 then
										aR("Placed: EquipBest invoked")
										if aT then
											aG("Place Best", "EquipBest executed.", 2, "Success")
										end
									elseif aT then
										aG("Place Best", "Place error: PlotService remote missing.", 2.5, "Error")
									end
									return
								end
								local a1 = 0
								local a2 = 0
								for _, a3 in _ip(aX) do
									local a4 = _ts(a3._uid or "")
									if a4 ~= "" and not aZ[a4] then
										local a5 = nil
										for _, s in _ip(aY) do
											if not s.occupied then
												a5 = s
												break
											end
										end
										if not a5 and aI.ReplaceWorstWhenFull then
											local a6 = nil
											for _, s in _ip(aY) do
												if s.occupied and (not a6 or s.income < a6.income) then
													a6 = s
												end
											end
											if a6 and (a3._calcIncome or 0) > a6.income then
												a5 = a6
											end
										end
										if not a5 then
											break
										end
										local a6 = a5.occupied ~= nil
										local a7, a8 = aK.callRemote(
											"PlotService",
											{ "InteractSlot", "PlaceUnit", "EquipSlot" },
											a5.index,
											a4
										)
										if not a7 or a8 == _F then
											if aT then
												aG(
													"Place Best",
													"Place FAILED (server refused): " .. _ts(a8),
													2.5,
													"Warning"
												)
											end
											break
										end
										aZ[a4] = _T
										a5.occupied = a3
										a5.income = a3._calcIncome or 0
										if a6 then
											a2 = a2 + 1
											aR("Swapped slot " .. _ts(a5.index) .. ": " .. _ts(a3.name or a3.Name))
										else
											a1 = a1 + 1
											aR("Placed: " .. _ts(a3.name or a3.Name) .. " -> slot " .. _ts(a5.index))
										end
										_tkw(0.1)
									end
								end
								if a1 == 0 and a2 == 0 then
									aR("Place Best: already best")
									if aT then
										aG("Place Best", "Plot is already best.", 2, "Info")
									end
								elseif aT then
									aG("Place Best", _sf("Placed %d, swapped %d.", a1, a2), 2.5, "Success")
								end
							end)
							aI.PlaceBusy = _F
							if not aU and aT then
								aG("Place Best", "Place error: " .. _ts(aV), 2.5, "Error")
							end
							return aU
						end
						function aQ.runLevelPass(aT)
							if aI.LevelBusy then
								return 0
							end
							aI.LevelBusy = _T
							local aU = 0
							local aV, aW = _pc(function()
								local aX = _mx(1, _mf(_tn(aI.MaxUnitLevel) or 100))
								local aY = aK.getPlacedUnitEntries()
								local aZ = #aY > 0 and aY or aK.getAllOwnedUnits()
								if #aZ == 0 then
									return
								end
								if aI.SmartLevel then
									for _, u in _ip(aZ) do
										local a0 = aK.getUnitAttributes(u)
										local a1 = _mx(1, aK.getUnitLevelPrice(u.name or u.Name, a0))
										local a2 = _mx(0.01, aK.getUnitIncome(u))
										u._roi = a2 / a1
									end
									table.sort(aZ, function(a, b)
										return (a._roi or 0) > (b._roi or 0)
									end)
								end
								local a0 = aK.resolveRemote("PlotService", { "LevelUp", "UpgradeUnit", "LevelUpSlot" })
								if not a0 then
									local a1 = aK.callRemote("PlotService", { "LevelUpAll" }, aX)
									if a1 then
										aU = aU + 1
									end
									return
								end
								local a1 = aK.getPlayerMoney()
								local a2 = 0
								for _, u in _ip(aZ) do
									if S.Unloaded or (aj and aj.Unloaded) then
										break
									end
									if not aT and not aI.AutoLevelUp and not aI.SmartLevel then
										break
									end
									local a3 = aK.getUnitAttributes(u)
									local a4 = _tn(a3.lvl or a3.level or u.lvl or 1) or 1
									local a5 = _ts(u.name or u.Name or "Unit")
									local a6 = u._slot or u.slot or u.id or u.uuid or u._uid
									if a4 < aX and a6 ~= nil then
										local a7 = _mn(aX - a4, 10)
										for _ = 1, a7 do
											local a8 = aK.getUnitLevelPrice(a5, a3)
											if a1 > 0 and a8 > a1 then
												break
											end
											local a9, a_ = aK.callRemote(
												"PlotService",
												{ "LevelUp", "UpgradeUnit", "LevelUpSlot" },
												a6
											)
											if not a9 or a_ == _F then
												local ba = _ts(a_ or "")
												if ba:lower():find("cap", 1, _T) or ba:lower():find("max", 1, _T) then
													aJ(
														"smart_level_cap_" .. a5,
														"Smart level cap: " .. a5 .. " (" .. ba .. ")"
													)
												end
												break
											end
											aU = aU + 1
											aI.TotalLeveled = aI.TotalLeveled + 1
											a2 = a2 + 1
											a4 = a4 + 1
											a3.lvl = a4
											a1 = _mx(0, a1 - a8)
											if a2 >= 25 then
												break
											end
											_tkw(0.08)
										end
									end
									if a2 >= 25 then
										break
									end
								end
							end)
							aI.LevelBusy = _F
							if not aV then
								if os.clock() - aI.LastLevelErr > 60 then
									aI.LastLevelErr = os.clock()
									warn("[KatalystHub:Anime_Dice] Smart level error: " .. _ts(aW))
								end
							end
							return aU
						end
					end
					local aR = {}
					aH.Reroll = aR
					do
						local function aS(aT)
							local aU = aI.Labels.TraitStatus
							if aU and type(aU.SetText) == "function" then
								_pc(aU.SetText, aU, aT)
							end
						end
						local function aT(aU)
							local aV = aI.Labels.GradeStatus
							if aV and type(aV.SetText) == "function" then
								_pc(aV.SetText, aV, aU)
							end
						end
						local function aU(aV, aW, aX, aY)
							local aZ = aK.getAllOwnedUnits()
							local a0 = {}
							for _, u in _ip(aZ) do
								a0[u._uid] = u
							end
							if aW then
								local a1 = aK.getPlacedUnitEntries()
								local a2 = {}
								for _, p in _ip(a1) do
									local a3 = _ts(p.id or p.uuid or p.uid or p._uid or "")
									_tin(a2, a0[a3] or p)
								end
								return a2, _F
							end
							if aV then
								return aZ, _F
							end
							local _, a1 = aO.normalizeMultiSelection(aX, aY)
							local a2 = {}
							local a3 = _F
							for _, a4 in _ip(a1) do
								if a0[a4] then
									_tin(a2, a0[a4])
								elseif a4 ~= "(no units found)" then
									a3 = _T
								end
							end
							return a2, a3
						end
						function aR.stepTraitReroll(aV)
							if aI.TraitBusy then
								return
							end
							aI.TraitBusy = _T
							local aW, aX = _pc(function()
								local aY = aK.getTraitsMod()
								if type(aY) ~= "table" then
									aS("Trait: Traits module not loaded.")
									if aV then
										aG("Trait", "Traits module not loaded.", 2.5, "Warning")
									end
									return
								end
								local aZ, a0 = aO.normalizeMultiSelection(aI.TargetTraits, aN.TraitDisplayToKey)
								if #a0 == 0 then
									aS("Trait: no target traits selected.")
									if aV then
										aG("Trait", "Select target traits first.", 2.5, "Warning")
									end
									return
								end
								local a1 = aK.resolveRemote("TraitService", { "Reroll", "RollTrait", "RerollTrait" })
								if not a1 then
									aS("Trait: Roll remote missing.")
									if aV then
										aG("Trait", "Trait: Roll remote missing.", 2.5, "Error")
									end
									return
								end
								local a2, a3 =
									aU(aI.TraitAllUnits, aI.TraitPlacedOnly, aI.TraitUnits, aN.TraitUnitLabelToId)
								if a3 then
									aS("Trait: dropped missing copies from selection.")
									aO.refreshUnitLists(_F)
								end
								if #a2 == 0 then
									aS("Trait: no units selected - pick Trait Units or enable All Units.")
									if aV then
										aG(
											"Trait",
											"No units selected - pick Trait Units or enable All Units.",
											2.5,
											"Warning"
										)
									end
									return
								end
								local a4 = aK.getInventoryItemCount("Trait Reroll")
								local a5 = _mx(0, _mf(_tn(aI.TraitRerollReserve) or 0))
								if a4 <= a5 then
									aS("Trait: waiting for Trait Reroll (reserve " .. _ts(a5) .. ")")
									return
								end
								local a6 = aO.normalizeMultiSelection(aI.ProtectedTraits, aN.TraitDisplayToKey)
								local a7 = _F
								local a8 = _T
								for _, u in _ip(a2) do
									local a9 = aK.getUnitAttributes(u)
									local a_ = _ts(a9.trait or u.trait or "")
									local ba = _ts(u.name or u.Name or "Unit")
									local bc = u._uid or u.id or u.uuid
									if aZ[a_] then
									elseif a6[a_] and (aI.TraitAllUnits or aI.TraitPlacedOnly) then
										a8 = _F
										aS("Kept protected trait (not rolled): " .. ba .. " [" .. a_ .. "]")
									else
										a8 = _F
										if a6[a_] and not aI.TraitAllUnits and not aI.TraitPlacedOnly then
											aJ(
												"force_trait_" .. _ts(bc),
												"Trait FORCE-rolled past protected: " .. ba .. " [" .. a_ .. "]"
											)
										end
										local bd, be = aK.callRemote(
											"TraitService",
											{ "Reroll", "RollTrait", "RerollTrait" },
											bc,
											a0
										)
										if bd then
											a7 = _T
											local bf = type(be) == "table" and (be.trait or be.Trait or be[1]) or be
											if type(bf) == "string" and bf ~= "" then
												aS("Trait rolled: " .. ba .. " -> " .. bf)
											else
												aS("Trait rolled: " .. ba)
											end
										elseif
											_ts(be):lower():find("skip", 1, _T) and not aI.TraitSkipWarned[_ts(bc)]
										then
											aI.TraitSkipWarned[_ts(bc)] = _T
											aS("Trait skip-confirmed (game skip list): " .. ba)
										end
										break
									end
								end
								if a8 and not a7 then
									aS("Trait: all selected units already at target trait.")
									if aI.AutoTraitReroll then
										aI.AutoTraitReroll = _F
										local a9 = aj and aj.Options and aj.Options["AutoTraitReroll"]
										if a9 and type(a9.SetValue) == "function" then
											_pc(a9.SetValue, a9, _F)
										end
									end
									aG("Trait", "All selected units already have a target trait!", 3, "Success")
								end
							end)
							aI.TraitBusy = _F
							if not aW then
								warn("[KatalystHub:Anime_Dice] Trait reroll error: " .. _ts(aX))
							end
						end
						function aR.stepGradeReroll(aV)
							if aI.GradeBusy then
								return
							end
							aI.GradeBusy = _T
							local aW, aX = _pc(function()
								local aY = aK.getGradesMod()
								if type(aY) ~= "table" then
									aT("Grade: Grades module not loaded.")
									if aV then
										aG("Grade", "Grades module not loaded.", 2.5, "Warning")
									end
									return
								end
								local aZ, a0 = aO.normalizeMultiSelection(aI.TargetGrades, aN.GradeDisplayToKey)
								if #a0 == 0 then
									aT("Grade: no target grades selected.")
									if aV then
										aG("Grade", "Select target grades first.", 2.5, "Warning")
									end
									return
								end
								local a1 = aK.resolveRemote("GradeService", { "Reroll", "RollGrade", "RerollGrade" })
								if not a1 then
									aT("Grade: Roll remote missing.")
									if aV then
										aG("Grade", "Grade: Roll remote missing.", 2.5, "Error")
									end
									return
								end
								local a2, a3 =
									aU(aI.GradeAllUnits, aI.GradePlacedOnly, aI.GradeUnits, aN.GradeUnitLabelToId)
								if a3 then
									aT("Grade: dropped missing copies from selection.")
									aO.refreshUnitLists(_F)
								end
								if #a2 == 0 then
									aT("Grade: no units selected - pick Grade Units or enable All Units.")
									if aV then
										aG(
											"Grade",
											"No units selected - pick Grade Units or enable All Units.",
											2.5,
											"Warning"
										)
									end
									return
								end
								local a4 = aK.getPlayerGems()
								local a5 = _mx(0, _mf(_tn(aI.GradeGemsReserve) or 0))
								if a4 <= a5 then
									aT("Grade: waiting for Gems (reserve " .. _ts(a5) .. ")")
									return
								end
								local a6 = aO.normalizeMultiSelection(aI.ProtectedGrades, aN.GradeDisplayToKey)
								local a7 = _F
								local a8 = _T
								for _, u in _ip(a2) do
									local a9 = aK.getUnitAttributes(u)
									local a_ = _ts(a9.grade or u.grade or "")
									local ba = _ts(u.name or u.Name or "Unit")
									local bc = u._uid or u.id or u.uuid
									if aZ[a_] then
									elseif a6[a_] and (aI.GradeAllUnits or aI.GradePlacedOnly) then
										a8 = _F
										aT("Kept protected grade (not rolled): " .. ba .. " [" .. a_ .. "]")
									else
										a8 = _F
										if a6[a_] and not aI.GradeAllUnits and not aI.GradePlacedOnly then
											aJ(
												"force_grade_" .. _ts(bc),
												"Grade FORCE-rolled past protected: " .. ba .. " [" .. a_ .. "]"
											)
										end
										local bd, be = aK.callRemote(
											"GradeService",
											{ "Reroll", "RollGrade", "RerollGrade" },
											bc,
											a0
										)
										if bd then
											a7 = _T
											local bf = type(be) == "table" and (be.grade or be.Grade or be[1]) or be
											if type(bf) == "string" and bf ~= "" then
												aT("Grade rolled: " .. ba .. " -> " .. bf)
											else
												aT("Grade rolled: " .. ba)
											end
										elseif
											_ts(be):lower():find("skip", 1, _T) and not aI.GradeSkipWarned[_ts(bc)]
										then
											aI.GradeSkipWarned[_ts(bc)] = _T
											aT("Grade skip-confirmed (game skip list): " .. ba)
										end
										break
									end
								end
								if a8 and not a7 then
									aT("Grade: all selected units already at target grade.")
									if aI.AutoGradeReroll then
										aI.AutoGradeReroll = _F
										local a9 = aj and aj.Options and aj.Options["AutoGradeReroll"]
										if a9 and type(a9.SetValue) == "function" then
											_pc(a9.SetValue, a9, _F)
										end
									end
									aG("Grade", "All selected units already have a target grade!", 3, "Success")
								end
							end)
							aI.GradeBusy = _F
							if not aW then
								warn("[KatalystHub:Anime_Dice] Grade reroll error: " .. _ts(aX))
							end
						end
					end
					local aS = {}
					aH.Supply = aS
					do
						function aS.stepDiceShop()
							if aI.DiceBusy then
								return
							end
							aI.DiceBusy = _T
							_pc(function()
								local aT = aK.getDiceMod()
								if type(aT) ~= "table" then
									return
								end
								local aU = aK.getOwnedDice()
								local aV = {}
								for k, v in _pr(aU) do
									if v == _T then
										aV[_ts(k)] = _T
									elseif type(v) == "string" then
										aV[v] = _T
									elseif type(v) == "table" and (v.name or v.Name) then
										aV[_ts(v.name or v.Name)] = _T
									end
								end
								local aW = aK.getPlayerMoney()
								local aX = nil
								local aY = nil
								local aZ = type(aT.GetAll) == "function" and aT.GetAll() or aT
								if type(aZ) == "table" then
									for k, a0 in _pr(aZ) do
										if type(a0) == "table" then
											local a1 = _ts(a0.name or a0.Name or k)
											local a2 = _tn(a0.order or a0.tier or a0.luck or 0) or 0
											local a3 = aK.parseNumber(a0.price or a0.cost or 0)
											if aV[a1] then
												if not aY or a2 > aY.order then
													aY = { name = a1, order = a2 }
												end
											elseif a3 > 0 and aW >= a3 then
												if not aX or a2 > aX.order then
													aX = { name = a1, order = a2, price = a3 }
												end
											end
										end
									end
								end
								if aX then
									local a0 = aK.callRemote("DiceShopService", { "BuyDice" }, aX.name)
									if a0 then
										aG("Dice", "Dice bought: " .. aX.name, 2.5, "Success")
										aK.callRemote("DiceShopService", { "EquipDice" }, aX.name)
										return
									end
								end
								if aY then
									aK.callRemote("DiceShopService", { "EquipDice" }, aY.name)
								end
							end)
							aI.DiceBusy = _F
						end
						function aS.stepPotions()
							if aI.PotionBusy then
								return
							end
							aI.PotionBusy = _T
							_pc(function()
								local aT = aK.getBoostConfig()
								local aU = type(aT) == "table" and (aT.entries or aT) or nil
								if type(aU) ~= "table" then
									return
								end
								local aV = aK.callDC({ "Boosts", "ActiveBoosts", "GetBoosts" }, {})
								local aW = 0
								local aX = {}
								if type(aV) == "table" then
									for k, v in _pr(aV) do
										if type(v) == "table" then
											local aY = _tn(v.expiresAt or v.remaining or v.timeLeft or 1) or 0
											if aY > 0 then
												aW = aW + 1
												aX[_ts(v.name or v.category or k)] = _T
											end
										elseif _tn(v) and _tn(v) > 0 then
											aW = aW + 1
											aX[_ts(k)] = _T
										end
									end
								end
								local aY = aI.Labels.PotionStatus
								if aY and type(aY.SetText) == "function" then
									_pc(aY.SetText, aY, "Active Potions: " .. _ts(aW))
								end
								local aZ, a0 = aO.normalizeMultiSelection(aI.SelectedPotions, aN.PotionDisplayToKey)
								if aI.PotionBest then
									local a1 = {}
									for _, a2 in _pr(aK.getInventory()) do
										if type(a2) == "table" and not aK.isUnitEntry(a2) then
											local a3 = _ts(a2.name or a2.Name or "")
											local a4 = _tn(a2.amount or a2.count or 1) or 0
											local a5 = aU[a3]
											if a4 > 0 and type(a5) == "table" then
												local a6 = _ts(a5.category or a5.kind or a5.stat or a3)
												if #a0 == 0 or aZ[a3] then
													local a7 = _tn(a5.multiplier or a5.mult or 1) or 1
													if not a1[a6] or a7 > a1[a6].mult then
														a1[a6] = { name = a3, cat = a6, mult = a7 }
													end
												end
											end
										end
									end
									for _, a2 in _pr(a1) do
										if not aX[a2.name] and not aX[a2.cat] then
											local a3 = aK.callRemote(
												"BoostService",
												{ "UseBoost", "UsePotion", "ActivateBoost" },
												a2.name
											)
											if a3 then
												aG("Potions", "Potion used: " .. a2.name, 2, "Info")
											end
										end
									end
								else
									for _, a1 in _ip(a0) do
										if not aX[a1] and aK.getInventoryItemCount(a1) > 0 then
											local a2 = aK.callRemote(
												"BoostService",
												{ "UseBoost", "UsePotion", "ActivateBoost" },
												a1
											)
											if a2 then
												aG("Potions", "Potion used: " .. a1, 2, "Info")
											end
										end
									end
								end
							end)
							aI.PotionBusy = _F
						end
					end
					local aT = {}
					aH.Tower = aT
					do
						local function aU()
							local aV = aI.Labels.TowerStatus
							if aV and type(aV.SetText) == "function" then
								local aW = aI.TowerInRun
										and ("Running: " .. aI.TowerRunTower .. " (Floor " .. _ts(aI.TowerCurrentFloor) .. ")")
									or ("Idle | Selected: " .. _ts(aI.SelectedTower))
								_pc(aV.SetText, aV, aW)
							end
							local aW = aI.Labels.TowerFloor
							if aW and type(aW.SetText) == "function" then
								_pc(aW.SetText, aW, "Tower Floor: " .. _ts(aI.TowerCurrentFloor))
							end
							local aX = aI.Labels.TowerWins
							if aX and type(aX.SetText) == "function" then
								_pc(aX.SetText, aX, "Tower Wins: " .. _ts(aI.TowerTotalWins))
							end
							local aY = aI.Labels.TowerGems
							if aY and type(aY.SetText) == "function" then
								_pc(aY.SetText, aY, "Tower Gems: " .. aK.formatNumber(aI.TowerGems))
							end
							local aZ = aI.Labels.TowerTraits
							if aZ and type(aZ.SetText) == "function" then
								_pc(aZ.SetText, aZ, "Tower Traits: " .. aK.formatNumber(aI.TowerTraits))
							end
							local a0 = aI.Labels.TowerSteps
							if a0 and type(a0.SetText) == "function" then
								_pc(a0.SetText, a0, "Tower Steps: " .. _ts(aI.TowerSteps))
							end
						end
						function aT.recordTowerRewards(aV)
							if type(aV) ~= "table" then
								return
							end
							for k, v in _pr(aV) do
								local n = _tn(v) or 0
								if n > 0 then
									local aW = _ts(k)
									aI.TowerRewards[aW] = (aI.TowerRewards[aW] or 0) + n
									aI.TowerRunRewards[aW] = (aI.TowerRunRewards[aW] or 0) + n
									if aW == "Gems" then
										aI.TowerGems = aI.TowerGems + n
									elseif aW == "Trait Reroll" or aW == "TraitReroll" then
										aI.TowerTraits = aI.TowerTraits + n
									end
								end
							end
						end
						function aT.computeTowerTeamStats(aV, aW)
							local aX = _tn(aV) or aK.getBuffMultiplier("Damage", 1)
							local aY = _tn(aW) or aK.getBuffMultiplier("Health", 1)
							local aZ = {}
							local a0 = aK.getTowerTeam()
							local a1 = {}
							for _, u in _ip(aK.getAllOwnedUnits()) do
								a1[u._uid] = u
							end
							for _, a2 in _pr(a0) do
								local a3 = type(a2) == "table" and a2 or a1[_ts(a2)]
								if type(a3) == "table" then
									local a4 = aK.getUnitAttributes(a3)
									local a5 = aK.getEntryConfig(a3.name or a3.Name)
									local hp = _tn(a4.hp or a4.health or (a5 and (a5.hp or a5.health))) or 0
									local a6 = _tn(a4.dmg or a4.damage or (a5 and (a5.dmg or a5.damage))) or 0
									if hp > 0 and a6 > 0 then
										_tin(aZ, { h = hp * aY, d = a6 * aX })
									end
								end
							end
							return aZ
						end
						function aT.countUnlockedDrops(aV, aW)
							if type(aV) ~= "table" or type(aV.drops) ~= "table" then
								return 0
							end
							local aX = 0
							for _, aY in _ip(aV.drops) do
								if type(aY) == "table" and _tn(aY.minFloor) and _tn(aY.minFloor) <= aW then
									aX = aX + 1
								end
							end
							return aX
						end
						function aT.pickBestTower()
							local aV = aK.getTowersMod()
							if type(aV) ~= "table" or type(aV.GetAll) ~= "function" then
								return aI.SelectedTower
							end
							local aW, aX = _pc(aV.GetAll)
							if not aW then
								aW, aX = _pc(aV.GetAll, aV)
							end
							if not aW or type(aX) ~= "table" then
								return aI.SelectedTower
							end
							local aY = aT.computeTowerTeamStats()
							local aZ = 0
							for _, u in _ip(aY) do
								aZ = aZ + u.d + u.h * 0.25
							end
							if aI.SmartCapExpiresAt > 0 and os.clock() > aI.SmartCapExpiresAt then
								aI.SmartCapOrder = nil
								aI.SmartCapExpiresAt = 0
							end
							local a0 = {}
							for k, a1 in _pr(aX) do
								local a2 = type(k) == "string" and k
									or (type(a1) == "table" and _ts(a1.name or a1.Name or ""))
									or ""
								if a2 ~= "" and a2 ~= "Infinity Tower" then
									local a3 = type(a1) == "table" and a1 or nil
									if not a3 and type(aV.Get) == "function" then
										local a4, a5 = _pc(aV.Get, a2)
										if a4 and type(a5) == "table" then
											a3 = a5
										end
									end
									if type(a3) == "table" and a3.order then
										local a4 = _tn(a3.order) or 1
										if not aI.SmartCapOrder or a4 <= aI.SmartCapOrder then
											_tin(a0, { name = a2, order = a4, ref = a3 })
										end
									end
								end
							end
							if #a0 == 0 then
								return aI.SelectedTower
							end
							table.sort(a0, function(a, b)
								return a.order > b.order
							end)
							local a1 = a0[1].name
							if aZ <= 0 then
								a1 = a0[#a0].name
							end
							aI.SelectedTower = a1
							an.SelectedTower = a1
							local a2 = aj and aj.Options and aj.Options["SelectedTower"]
							if a2 and a2.Value ~= a1 and type(a2.SetValue) == "function" then
								_pc(a2.SetValue, a2, a1, _T)
							end
							return a1
						end
						function aT.sendWebhook(aV, aW, aX)
							local aY = _ts(aI.TowerWebhookUrl or ""):gsub("^%s+", ""):gsub("%s+$", "")
							if aY == "" or not aY:match("^https?://") then
								return _F, "no_url"
							end
							local aZ = aC()
							if not aZ or not as then
								return _F, "no_http"
							end
							local a0 = {}
							local a1 = aO.normalizeMultiSelection(aI.TowerHookFields)
							if a1["Tower"] then
								_tin(
									a0,
									{
										name = "Tower",
										value = _ts(aI.TowerRunTower ~= "" and aI.TowerRunTower or aI.SelectedTower),
										inline = _T,
									}
								)
							end
							if a1["Floors"] then
								_tin(a0, { name = "Floors", value = _ts(aI.TowerCurrentFloor), inline = _T })
							end
							if a1["Tower Clears"] then
								_tin(a0, { name = "Tower Clears", value = _ts(aI.TowerTotalWins), inline = _T })
							end
							if a1["Tower Gems"] then
								_tin(a0, { name = "Tower Gems", value = aK.formatNumber(aI.TowerGems), inline = _T })
							end
							if a1["Tower Traits"] then
								_tin(
									a0,
									{ name = "Tower Traits", value = aK.formatNumber(aI.TowerTraits), inline = _T }
								)
							end
							if a1["Run Drops"] then
								local a2 = {}
								for k, v in _pr(aI.TowerRunRewards) do
									_tin(a2, _ts(k) .. ": " .. aK.formatNumber(v))
								end
								_tin(
									a0,
									{ name = "Run Drops", value = #a2 > 0 and _tcc(a2, "\n") or "None", inline = _F }
								)
							end
							if a1["Session"] then
								_tin(
									a0,
									{ name = "Session", value = aK.formatDuration(os.clock() - aI.SessionStart), inline = _T }
								)
							end
							local a2 = {
								title = _ts(aV or "Tower Update"),
								description = _ts(aW or ""),
								color = aX and 5763719 or 15844367,
								fields = a0,
								footer = { text = "Katalyst • Anime Dice" },
							}
							local a3 = aK.getTowersMod()
							if type(a3) == "table" and type(a3.Get) == "function" then
								local a4, a5 =
									_pc(a3.Get, aI.TowerRunTower ~= "" and aI.TowerRunTower or aI.SelectedTower)
								if a4 and type(a5) == "table" and a5.image then
									local a6 = aK.getImageAssetUrl(a5.image, _T)
									if a6 then
										a2.thumbnail = { url = a6 }
									end
								end
							end
							local a4, a5 = _pc(
								as.JSONEncode,
								as,
								{ content = (aI.TowerAlerts and aX) and "@everyone Tower clear!" or nil, embeds = { a2 } }
							)
							if not a4 then
								return _F, "encode_error"
							end
							local a6, a7 = _pc(
								aZ,
								{ Url = aY, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = a5 }
							)
							return a6, a7
						end
						function aT.cancelTower()
							aK.callRemote("Towers", { "CancelTower", "LeaveTower", "ExitTower" })
							aI.TowerInRun = _F
							aI.TowerFailCount = 0
							aU()
						end
						function aT.resetStats()
							table.clear(aI.TowerWins)
							aI.TowerTotalWins = 0
							aI.TowerFloorsCleared = 0
							aI.TowerCurrentFloor = 0
							aI.TowerSteps = 0
							aI.TowerGems = 0
							aI.TowerTraits = 0
							table.clear(aI.TowerRewards)
							table.clear(aI.TowerRunRewards)
							aU()
							aG("Tower", "Tower stats reset.", 2, "Info")
						end
						function aT.stepTowerRunner()
							if aI.TowerBusy then
								return
							end
							aI.TowerBusy = _T
							local aV, aW = _pc(function()
								local aX = aK.resolveRemote("Towers", { "PlayTower", "StartTower" })
								if not aX then
									aG("Tower", "Tower remote missing.", 2.5, "Warning")
									return
								end
								local aY = aK.getActiveTowerName()
								local aZ = aK.getActiveTowerFloor()
								if not aI.TowerInRun and (aY or aZ > 0) then
									aI.TowerInRun = _T
									aI.TowerRunTower = aY or aI.SelectedTower
									aI.TowerCurrentFloor = aZ
									aI.TowerRunStart = os.clock()
									table.clear(aI.TowerRunRewards)
									aG("Tower", "Found an active tower run, continuing it...", 2.5, "Info")
								end
								if not aI.TowerInRun then
									if aI.EquipBestTowerTeam then
										aK.callRemote("UnitService", { "EquipBest", "EquipBestTowerTeam" })
									end
									local a0 = aI.SmartTower and aT.pickBestTower() or aI.SelectedTower
									local a1, a2 = aK.callRemote("Towers", { "PlayTower", "StartTower" }, a0)
									if a1 and a2 ~= _F then
										aI.TowerInRun = _T
										aI.TowerRunTower = a0
										aI.TowerCurrentFloor = aK.getActiveTowerFloor()
										aI.TowerRunStart = os.clock()
										aI.TowerFailCount = 0
										table.clear(aI.TowerRunRewards)
									else
										aI.TowerFailCount = aI.TowerFailCount + 1
										if aI.TowerFailCount >= 8 then
											aI.TowerFailCount = 0
											aG("Tower", "Tower failed to start: " .. _ts(a2), 3, "Warning")
										end
									end
									aU()
									return
								end
								if aI.ExitAtFloor and aI.TowerCurrentFloor >= aI.TowerExitFloor then
									local a0 = aI.TowerRunTower
									local a1 = aI.TowerCurrentFloor
									aT.cancelTower()
									aG("Tower", "Tower exit floor reached (" .. _ts(a1) .. ")", 2.5, "Info")
									aT.sendWebhook("Tower Exited - " .. a0, "Exited at floor " .. _ts(a1), _F)
									return
								end
								local a0, a1 = aK.callRemote(
									"Towers",
									{ "CompleteTowerFloor", "NextFloor", "StepTower" },
									aI.TowerRunTower
								)
								if a0 and a1 ~= _F then
									aI.TowerFailCount = 0
									aI.TowerSteps = aI.TowerSteps + 1
									aI.TowerFloorsCleared = aI.TowerFloorsCleared + 1
									local a2 = aK.getActiveTowerFloor()
									if a2 > 0 then
										aI.TowerCurrentFloor = a2
									else
										aI.TowerCurrentFloor = aI.TowerCurrentFloor + 1
									end
									if type(a1) == "table" then
										if type(a1.rewards or a1.drops) == "table" then
											aT.recordTowerRewards(a1.rewards or a1.drops)
										end
										if a1.completed == _T or a1.cleared == _T or a1.win == _T then
											aI.TowerTotalWins = aI.TowerTotalWins + 1
											aI.TowerWins[aI.TowerRunTower] = (aI.TowerWins[aI.TowerRunTower] or 0) + 1
											aI.TowerInRun = _F
											aG("Tower", "Tower WIN counted (" .. aI.TowerRunTower .. ")", 3, "Success")
											aT.sendWebhook(
												"Tower Cleared - " .. aI.TowerRunTower,
												"Cleared in " .. aK.formatDuration(os.clock() - aI.TowerRunStart),
												_T
											)
										elseif a1.wiped == _T or a1.failed == _T or a1.dead == _T then
											local a3 = aI.TowerCurrentFloor
											local a4 = aN.TowerOrder[aI.TowerRunTower]
											if aI.SmartTower and a4 and a4 > 1 then
												aI.SmartCapOrder = a4 - 1
												aI.SmartCapExpiresAt = os.clock() + 300
											end
											aI.TowerInRun = _F
											aG("Tower", "Tower wiped at floor " .. _ts(a3), 3, "Warning")
											aT.sendWebhook(
												"Tower Ended - " .. aI.TowerRunTower,
												"Wiped at floor " .. _ts(a3),
												_F
											)
										end
									end
								else
									aI.TowerFailCount = aI.TowerFailCount + 1
									local a2 = aK.getActiveTowerName()
									if not a2 and aI.TowerFailCount >= 3 then
										aI.TowerInRun = _F
										aI.TowerFailCount = 0
									elseif aI.TowerFailCount >= 8 then
										aI.TowerFailCount = 0
										aT.cancelTower()
										aG("Tower", "Tower step failed 8 times, restarting loop.", 3, "Warning")
									end
								end
								aU()
							end)
							aI.TowerBusy = _F
							if not aV then
								warn("[KatalystHub:Anime_Dice] Tower step error: " .. _ts(aW))
							end
						end
					end
					do
						local function aU(aV, aW)
							local aX = (aj and aj.Options and aj.Options[aV]) or (aj and aj.Toggles and aj.Toggles[aV])
							if type(aX) == "table" and type(aX.OnChanged) == "function" then
								aX:OnChanged(aW)
							end
						end
						local function aV(aW, aX, aY)
							if not aW or not aE(aX) then
								return nil
							end
							return aW:AddToggle(aX, aY)
						end
						local function aW(aX, aY, aZ)
							if not aX or not aE(aY) then
								return nil
							end
							return aX:AddSlider(aY, aZ)
						end
						local function aX(aY, aZ, a0)
							if not aY or not aE(aZ) then
								return nil
							end
							return aY:AddDropdown(aZ, a0)
						end
						local function aY(aZ, a0, a1)
							if not aZ or not aE(a0) then
								return nil
							end
							return aZ:AddInput(a0, a1)
						end
						aU("SellThreshold", function(aZ)
							aP.setThreshold(aZ, _F)
						end)
						aU("MaxUnitLevel", function(aZ)
							aI.MaxUnitLevel = _tn(aZ) or 100
							an.MaxUnitLevel = aI.MaxUnitLevel
						end)
						aU("ADAutoLevelUp", function(aZ)
							aI.AutoLevelUp = aZ and _T or _F
							an.ADAutoLevelUp = aI.AutoLevelUp
							if aj and aj.Flags then
								aj.Flags.ADAutoLevelUp = aI.AutoLevelUp
							end
						end)
						aU("ADTargetTraits", function(aZ)
							if type(aZ) == "table" then
								aI.TargetTraits = aZ
								an.ADTargetTraits = aZ
							end
						end)
						aU("ADTraitPlacedUnitsOnly", function(aZ)
							aI.TraitPlacedOnly = aZ and _T or _F
							an.ADTraitPlacedUnitsOnly = aI.TraitPlacedOnly
							if aI.TraitPlacedOnly and aI.TraitAllUnits then
								aI.TraitAllUnits = _F
								local a0 = aj and aj.Options and aj.Options["ADTraitAllUnits"]
								if a0 and type(a0.SetValue) == "function" then
									_pc(a0.SetValue, a0, _F)
								end
							end
						end)
						aU("AutoTraitReroll", function(aZ)
							aI.AutoTraitReroll = aZ and _T or _F
							an.AutoTraitReroll = aI.AutoTraitReroll
							if aj and aj.Flags then
								aj.Flags.AutoTraitReroll = aI.AutoTraitReroll
							end
						end)
						aU("ADGradePlacedUnitsOnly", function(aZ)
							aI.GradePlacedOnly = aZ and _T or _F
							an.ADGradePlacedUnitsOnly = aI.GradePlacedOnly
							if aI.GradePlacedOnly and aI.GradeAllUnits then
								aI.GradeAllUnits = _F
								local a0 = aj and aj.Options and aj.Options["ADGradeAllUnits"]
								if a0 and type(a0.SetValue) == "function" then
									_pc(a0.SetValue, a0, _F)
								end
							end
						end)
						aU("AutoGradeReroll", function(aZ)
							aI.AutoGradeReroll = aZ and _T or _F
							an.AutoGradeReroll = aI.AutoGradeReroll
							if aj and aj.Flags then
								aj.Flags.AutoGradeReroll = aI.AutoGradeReroll
							end
						end)
						local aZ = aj and aj.Options and aj.Options["ADTargetTraits"]
						if aZ and type(aZ.SetValues) == "function" then
							local a0 = aO.buildTraitValues()
							if #a0 > 0 then
								_pc(aZ.SetValues, aZ, a0)
							end
						end
						if al then
							local a0 = al:AddGroupbox("Smart Sell & Inventory", "coins")
							aV(a0, "ADApplyThresholdToGame", {
								Text = "Sync Threshold To Game Auto-Sell",
								Description = "Pushes your sell line into the game periodically",
								Default = _F,
								Callback = function(a1)
									aP.syncGameAutoSell(a1, _F)
								end,
							})
							aV(a0, "ADAutoInstantSell", {
								Text = "Auto Sell (Timer)",
								Description = "Sells below the line on a timer",
								Default = _F,
								Callback = function(a1)
									aI.AutoInstantSell = a1 and _T or _F
								end,
							})
							aV(a0, "ADSmartSellThreshold", {
								Text = "Smart Sell (Keep Top N)",
								Description = "Keeps your best N units and sells weaker drops",
								Default = _F,
								Callback = function(a1)
									aI.SmartSell = a1 and _T or _F
								end,
							})
							aW(a0, "ADKeepTopN", {
								Text = "Keep Top N",
								Description = "Keeps your best N units",
								Default = 10,
								Min = 1,
								Max = 50,
								Decimals = 0,
								Callback = function(a1)
									aI.KeepTopN = _tn(a1) or 10
								end,
							})
							aW(a0, "ADSellCheck", {
								Text = "Sell Check (s)",
								Default = 5.0,
								Min = 1.0,
								Max = 60.0,
								Decimals = 1,
								Suffix = " s",
								Callback = function(a1)
									aI.SellCheckDelay = _tn(a1) or 5.0
								end,
							})
							aY(a0, "ADInventorySearch", {
								Text = "Filter Inventory",
								Default = "",
								Placeholder = "Name, trait, or grade...",
								Callback = function(a1)
									aP.filterInventory(a1)
								end,
							})
							aI.Labels.SellStatus =
								a0:AddLabel("Threshold: " .. _ts(an.SellThreshold or "1t") .. " | Sold: 0")
							aI.Labels.InventorySummary = a0:AddLabel("0 units listed.")
							local a1 = al:AddGroupbox("Placement & Smart Level", "layers")
							aV(a1, "ADAutoPlaceBest", {
								Text = "Auto Place Best",
								Description = "Places your highest-income units onto unlocked plot slots",
								Default = _F,
								Callback = function(a2)
									aI.AutoPlaceBest = a2 and _T or _F
								end,
							})
							aV(a1, "ADReplaceWorstWhenFull", {
								Text = "Replace Worst When Full",
								Description = "Swaps out weaker placed units when slots are full",
								Default = _T,
								Callback = function(a2)
									aI.ReplaceWorstWhenFull = a2 and _T or _F
								end,
							})
							aX(a1, "ADCategoryFilter", {
								Text = "Placement Priority",
								Values = { "All", "Best Per Category", "Highest Income", "Highest Rarity" },
								Default = "All",
								Callback = function(a2)
									aI.CategoryFilter = _ts(a2 or "All")
								end,
							})
							aW(a1, "ADPlaceCheck", {
								Text = "Place Check (s)",
								Description = "How often it places",
								Default = 5.0,
								Min = 1.0,
								Max = 60.0,
								Decimals = 1,
								Suffix = " s",
								Callback = function(a2)
									aI.PlaceCheckDelay = _tn(a2) or 5.0
								end,
							})
							a1:AddButton({
								Text = "Place Best Units Now",
								Func = function()
									_tks(function()
										aQ.runPlaceBest(_T)
									end)
								end,
							})
							aV(a1, "ADSmartLevel", {
								Text = "Smart Level (Best ROI)",
								Description = "Levels placed units by income-per-cost up to Max Unit Level",
								Default = _F,
								Callback = function(a2)
									aI.SmartLevel = a2 and _T or _F
									if aI.SmartLevel then
										_tks(function()
											aQ.runLevelPass(_T)
										end)
									end
								end,
							})
							aW(a1, "ADLevelDelay", {
								Text = "Level Delay (s)",
								Description = "How often it levels",
								Default = 3.0,
								Min = 0.5,
								Max = 30.0,
								Decimals = 1,
								Suffix = " s",
								Callback = function(a2)
									aI.LevelDelay = _tn(a2) or 3.0
								end,
							})
							a1:AddButton({
								Text = "Level Up Placed Units Once",
								Func = function()
									_tks(function()
										local a2 = aQ.runLevelPass(_T)
										aG("Level Up", "Upgraded " .. _ts(a2) .. " levels.", 2, "Info")
									end)
								end,
							})
							aI.Labels.PlaceStatus = a1:AddLabel("Placement: Idle")
							local a2 = al:AddGroupbox("Reroll Filters, Reserves & Grades", "sparkles")
							aV(a2, "ADTraitAllUnits", {
								Text = "Trait: All Units",
								Description = "Traits every unit, not just placed",
								Default = _F,
								Callback = function(a3)
									aI.TraitAllUnits = a3 and _T or _F
									if aI.TraitAllUnits and aI.TraitPlacedOnly then
										aI.TraitPlacedOnly = _F
										an.ADTraitPlacedUnitsOnly = _F
										local a4 = aj and aj.Options and aj.Options["ADTraitPlacedUnitsOnly"]
										if a4 and type(a4.SetValue) == "function" then
											_pc(a4.SetValue, a4, _F)
										end
									end
								end,
							})
							aX(a2, "__ADTraitUnits", {
								Text = "Trait Units",
								Description = "Units to trait",
								Values = aO.buildUnitLabels(aN.TraitUnitLabelToId),
								Default = {},
								Multi = _T,
								Callback = function(a3)
									if type(a3) == "table" then
										aI.TraitUnits = a3
									end
								end,
							})
							aX(a2, "ADProtectedTraits", {
								Text = "Protected Traits",
								Description = "Traits not rolled past when All/Placed mode is on",
								Values = aO.buildTraitValues(),
								Default = {},
								Multi = _T,
								Callback = function(a3)
									if type(a3) == "table" then
										aI.ProtectedTraits = a3
									end
								end,
							})
							aY(a2, "ADTraitRerollReserve", {
								Text = "Trait Reroll Reserve",
								Description = "Rerolls to keep back",
								Default = "0",
								Placeholder = "0",
								Callback = function(a3)
									aI.TraitRerollReserve = _mx(0, _mf(aK.parseNumber(a3)))
								end,
							})
							aW(a2, "ADTraitDelay", {
								Text = "Trait Delay (s)",
								Default = 0.5,
								Min = 0.1,
								Max = 5.0,
								Decimals = 2,
								Suffix = " s",
								Callback = function(a3)
									aI.TraitDelay = _tn(a3) or 0.5
								end,
							})
							a2:AddButton({
								Text = "Refresh Trait Units",
								Func = function()
									aO.refreshUnitLists(_T)
								end,
							})
							aI.Labels.TraitStatus = a2:AddLabel("Trait: Idle")
							a2:AddDivider()
							aX(a2, "ADTargetGrades", {
								Text = "Target Grades",
								Description = "Grades you want to hit",
								Values = aO.buildGradeValues(),
								Default = {},
								Multi = _T,
								Callback = function(a3)
									if type(a3) == "table" then
										aI.TargetGrades = a3
									end
								end,
							})
							aV(a2, "ADGradeAllUnits", {
								Text = "Grade: All Units",
								Description = "Grades every unit, not just placed",
								Default = _F,
								Callback = function(a3)
									aI.GradeAllUnits = a3 and _T or _F
									if aI.GradeAllUnits and aI.GradePlacedOnly then
										aI.GradePlacedOnly = _F
										an.ADGradePlacedUnitsOnly = _F
										local a4 = aj and aj.Options and aj.Options["ADGradePlacedUnitsOnly"]
										if a4 and type(a4.SetValue) == "function" then
											_pc(a4.SetValue, a4, _F)
										end
									end
								end,
							})
							aX(a2, "__ADGradeUnits", {
								Text = "Grade Units",
								Description = "Units to grade",
								Values = aO.buildUnitLabels(aN.GradeUnitLabelToId),
								Default = {},
								Multi = _T,
								Callback = function(a3)
									if type(a3) == "table" then
										aI.GradeUnits = a3
									end
								end,
							})
							aY(a2, "ADGradeGemsReserve", {
								Text = "Grade: Gems Reserve",
								Description = "Gems to keep back",
								Default = "0",
								Placeholder = "0",
								Callback = function(a3)
									aI.GradeGemsReserve = _mx(0, _mf(aK.parseNumber(a3)))
								end,
							})
							aW(a2, "ADGradeDelay", {
								Text = "Grade Delay (s)",
								Default = 0.5,
								Min = 0.1,
								Max = 5.0,
								Decimals = 2,
								Suffix = " s",
								Callback = function(a3)
									aI.GradeDelay = _tn(a3) or 0.5
								end,
							})
							a2:AddButton({
								Text = "Refresh Grade Units",
								Func = function()
									aO.refreshUnitLists(_T)
								end,
							})
							aI.Labels.GradeStatus = a2:AddLabel("Grade: Idle")
							local a3 = al:AddGroupbox("Dice & Potions", "flask-round")
							aV(a3, "ADAutoBuyBestDice", {
								Text = "Auto Buy & Equip Best Dice",
								Description = "Buys the best dice you can afford",
								Default = _F,
								Callback = function(a4)
									aI.AutoBuyBestDice = a4 and _T or _F
								end,
							})
							aW(a3, "ADDiceCheck", {
								Text = "Dice Check (s)",
								Description = "How often it checks dice",
								Default = 10.0,
								Min = 1.0,
								Max = 60.0,
								Decimals = 1,
								Suffix = " s",
								Callback = function(a4)
									aI.DiceCheckDelay = _tn(a4) or 10.0
								end,
							})
							aV(a3, "ADAutoPotion", {
								Text = "Auto Potion",
								Description = "Tops potions back up before they run out",
								Default = _F,
								Callback = function(a4)
									aI.AutoPotion = a4 and _T or _F
								end,
							})
							aV(a3, "ADPotionBest", {
								Text = "Use Best Potion Per Kind",
								Description = "Uses the best potion of each kind",
								Default = _T,
								Callback = function(a4)
									aI.PotionBest = a4 and _T or _F
								end,
							})
							aX(a3, "__ADPotions", {
								Text = "Potions",
								Description = "Which potions to use",
								Values = aO.buildPotionValues(),
								Default = {},
								Multi = _T,
								Callback = function(a4)
									if type(a4) == "table" then
										aI.SelectedPotions = a4
									end
								end,
							})
							aW(a3, "ADPotionCheck", {
								Text = "Potion Check (s)",
								Default = 10.0,
								Min = 1.0,
								Max = 60.0,
								Decimals = 1,
								Suffix = " s",
								Callback = function(a4)
									aI.PotionCheckDelay = _tn(a4) or 10.0
								end,
							})
							aI.Labels.PotionStatus = a3:AddLabel("Active Potions: 0")
						end
						local a0 = aj and aj.Options and aj.Options["SelectedTower"]
						if a0 and type(a0.SetValues) == "function" then
							local a1 = aO.buildTowerValues()
							if #a1 > 0 then
								_pc(a0.SetValues, a0, a1)
							end
						end
						aU("SelectedTower", function(a1)
							aI.SelectedTower = _ts(a1 or "Infinity Tower")
							an.SelectedTower = aI.SelectedTower
						end)
						aU("TowerExitFloor", function(a1)
							aI.TowerExitFloor = _tn(a1) or 50
							an.TowerExitFloor = aI.TowerExitFloor
						end)
						aU("ADEquipBestTowerTeam", function(a1)
							aI.EquipBestTowerTeam = a1 and _T or _F
							an.ADEquipBestTowerTeam = aI.EquipBestTowerTeam
						end)
						aU("SmartTower", function(a1)
							aI.SmartTower = a1 and _T or _F
							an.SmartTower = aI.SmartTower
							if aI.SmartTower then
								_tks(function()
									aT.pickBestTower()
								end)
							end
						end)
						aU("AutoTowers", function(a1)
							aI.AutoTowers = a1 and _T or _F
							an.AutoTowers = aI.AutoTowers
							if aj and aj.Flags then
								aj.Flags.AutoTowers = aI.AutoTowers
							end
							if not aI.AutoTowers then
								aT.cancelTower()
							end
						end)
						if am then
							local a1 = am:AddGroupbox("Tower Runner Controls & Stats", "bar-chart-2")
							aV(a1, "ADExitAtFloor", {
								Text = "Exit At Floor",
								Description = "Leaves the tower at the configured Exit Floor",
								Default = _F,
								Callback = function(a2)
									aI.ExitAtFloor = a2 and _T or _F
								end,
							})
							aW(a1, "ADTowerDelay", {
								Text = "Tower Step Delay (s)",
								Default = 1.0,
								Min = 0.2,
								Max = 10.0,
								Decimals = 1,
								Suffix = " s",
								Callback = function(a2)
									aI.TowerDelay = _tn(a2) or 1.0
								end,
							})
							a1:AddButton({
								Text = "Pick Best Tower Now",
								Func = function()
									_tks(function()
										local a2 = aT.pickBestTower()
										aG("Smart Tower", "Smart tower: " .. _ts(a2), 2.5, "Info")
									end)
								end,
							})
							a1:AddButton({
								Text = "Reset Tower Stats",
								Func = function()
									aT.resetStats()
								end,
							})
							aI.Labels.TowerStatus = a1:AddLabel("Idle")
							aI.Labels.TowerFloor = a1:AddLabel("Tower Floor: 0")
							aI.Labels.TowerWins = a1:AddLabel("Tower Wins: 0")
							aI.Labels.TowerGems = a1:AddLabel("Tower Gems: 0")
							aI.Labels.TowerTraits = a1:AddLabel("Tower Traits: 0")
							aI.Labels.TowerSteps = a1:AddLabel("Tower Steps: 0")
							local a2 = am:AddGroupbox("Tower Webhook & Alerts", "bell")
							aV(a2, "ADTowerAlerts", {
								Text = "Tower Alerts",
								Description = "Pings you on tower wins",
								Default = _F,
								Callback = function(a3)
									aI.TowerAlerts = a3 and _T or _F
								end,
							})
							aY(a2, "ADTowerWebhookUrl", {
								Text = "Tower Webhook URL",
								Description = "Your tower webhook link",
								Default = _ts(an.ADTowerWebhookUrl or ""),
								Placeholder = "https://discord.com/api/webhooks/...",
								Callback = function(a3)
									aI.TowerWebhookUrl = _ts(a3 or "")
									an.ADTowerWebhookUrl = aI.TowerWebhookUrl
								end,
							})
							aX(a2, "ADTowerFields", {
								Text = "Tower Fields",
								Description = "What the tower post includes",
								Values = {
									"Tower",
									"Floors",
									"Tower Clears",
									"Tower Gems",
									"Tower Traits",
									"Run Drops",
									"Session",
								},
								Default = { ["Tower"] = _T, ["Floors"] = _T, ["Tower Clears"] = _T, ["Run Drops"] = _T },
								Multi = _T,
								Callback = function(a3)
									if type(a3) == "table" then
										aI.TowerHookFields = a3
									end
								end,
							})
							a2:AddButton({
								Text = "Test Tower Webhook",
								Func = function()
									_tks(function()
										local ok, a3 = aT.sendWebhook(
											"Tower Webhook Test",
											"Test notification from Katalyst (Anime Dice).",
											_T
										)
										if ok then
											aG("Webhook", "Test sent.", 2.5, "Success")
										elseif a3 == "no_url" then
											aG("Webhook", "Set a tower webhook URL first.", 2.5, "Warning")
										elseif a3 == "no_http" then
											aG("Webhook", "Your executor can't send web requests.", 2.5, "Error")
										else
											aG("Webhook", "Send failed: " .. _ts(a3), 2.5, "Error")
										end
									end)
								end,
							})
						end
						_tkd(6, function()
							if not S.Unloaded and not (aj and aj.Unloaded) then
								aO.refreshUnitLists(_F)
							end
						end)
						if type(S.StepHooks) == "table" then
							_tin(S.StepHooks, {
								name = "UnitsTowerStep",
								fn = function()
									if S.Unloaded or (aj and aj.Unloaded) then
										return
									end
									local a1 = os.clock()
									if
										aI.SellSync
										and aI.SellThresholdNum > 0
										and (a1 - aI.LastAutoSellSync) >= 120
									then
										aI.LastAutoSellSync = a1
										_tks(function()
											aP.syncGameAutoSell(_T, _T)
										end)
									end
									if
										aI.AutoInstantSell
										and not aI.SellBusy
										and (a1 - aI.LastSellTick) >= _mx(1, aI.SellCheckDelay)
									then
										aI.LastSellTick = a1
										_tks(function()
											aP.sellNow(_F)
										end)
									end
									if
										aI.AutoPlaceBest
										and not aI.PlaceBusy
										and (a1 - aI.LastPlaceTick) >= _mx(1, aI.PlaceCheckDelay)
									then
										aI.LastPlaceTick = a1
										_tks(function()
											aQ.runPlaceBest(_F)
										end)
									end
									if
										(aI.AutoLevelUp or aI.SmartLevel)
										and not aI.LevelBusy
										and (a1 - aI.LastLevelTick) >= _mx(0.5, aI.LevelDelay)
									then
										aI.LastLevelTick = a1
										_tks(function()
											aQ.runLevelPass(_F)
										end)
									end
									if
										aI.AutoTraitReroll
										and not aI.TraitBusy
										and (a1 - aI.LastTraitTick) >= _mx(0.1, aI.TraitDelay)
									then
										aI.LastTraitTick = a1
										_tks(function()
											aR.stepTraitReroll(_F)
										end)
									end
									if
										aI.AutoGradeReroll
										and not aI.GradeBusy
										and (a1 - aI.LastGradeTick) >= _mx(0.1, aI.GradeDelay)
									then
										aI.LastGradeTick = a1
										_tks(function()
											aR.stepGradeReroll(_F)
										end)
									end
									if
										aI.AutoBuyBestDice
										and not aI.DiceBusy
										and (a1 - aI.LastDiceTick) >= _mx(1, aI.DiceCheckDelay)
									then
										aI.LastDiceTick = a1
										_tks(function()
											aS.stepDiceShop()
										end)
									end
									if
										aI.AutoPotion
										and not aI.PotionBusy
										and (a1 - aI.LastPotionTick) >= _mx(1, aI.PotionCheckDelay)
									then
										aI.LastPotionTick = a1
										_tks(function()
											aS.stepPotions()
										end)
									end
									if
										aI.AutoTowers
										and not aI.TowerBusy
										and (a1 - aI.LastTowerTick) >= _mx(0.2, aI.TowerDelay)
									then
										aI.LastTowerTick = a1
										_tks(function()
											aT.stepTowerRunner()
										end)
									end
								end,
							})
						end
						if type(S.UnloadHooks) == "table" then
							_tin(S.UnloadHooks, function()
								aI.AutoInstantSell = _F
								aI.SellSync = _F
								aI.SmartSell = _F
								aI.AutoPlaceBest = _F
								aI.AutoLevelUp = _F
								aI.SmartLevel = _F
								aI.AutoTraitReroll = _F
								aI.AutoGradeReroll = _F
								aI.AutoBuyBestDice = _F
								aI.AutoPotion = _F
								aI.SmartTower = _F
								if aI.AutoTowers or aI.TowerInRun then
									aI.AutoTowers = _F
									_pc(aT.cancelTower)
								end
								for _, a1 in _ip(aI.LocalConnections) do
									if a1 and type(a1.Disconnect) == "function" then
										_pc(function()
											a1:Disconnect()
										end)
									end
								end
								table.clear(aI.LocalConnections)
								local a1 = aD()
								if a1 and a1.ADH_UnitsTowerExt == aH then
									a1.ADH_UnitsTowerExt = nil
								end
							end)
						end
						local a1 = aD()
						if a1 then
							a1.ADH_UnitsTowerExt = aH
						end
					end
				end
			end)()
			if type(ah) == "function" then
				ah(ag)
			end
		end
		do
			local ah = (function()
				return function(ai)
					if type(ai) ~= "table" then
						return
					end
					local aj = ai.Library
					local ak = ai.Window
					local al = ai.Tabs or {}
					local S = ai.S or {}
					local am = ai.State or S.State or {}
					local an = ai.Connections or S.Connections or {}
					local ao = ai.CommCache or {}
					S.State = S.State or am
					S.Connections = S.Connections or an
					S.TempConnections = S.TempConnections or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					local ap = ai.CLEAN_SLUG or "Anime_Dice"
					local aq = al.TradeTab or ai.TradeTab
					local ar = al.UtilityTab or ai.UtilityTab
					local as = ai.MiscExt or {}
					ai.MiscExt = as
					as.Version = "4.0.0"
					local function at(au)
						if game and type(game.GetService) == "function" then
							local ok, av = _pc(game.GetService, game, au)
							if ok and av then
								return av
							end
						end
						return nil
					end
					local au = ai.Players or at("Players")
					local av = ai.ReplicatedStorage or at("ReplicatedStorage")
					local aw = ai.RunService or at("RunService")
					local ax = ai.Lighting or at("Lighting")
					local ay = ai.UserInputService or at("UserInputService")
					local az = ai.TeleportService or at("TeleportService")
					local aA = ai.HttpService or at("HttpService")
					local aB = ai.VirtualUser or at("VirtualUser")
					local aC = at("TweenService")
					local aD = at("GuiService")
					local aE = at("Stats")
					local aF = at("MarketplaceService")
					local aG = at("TextChatService")
					local aH = at("StarterGui")
					local aI = at("CoreGui")
					local aJ = ai.LocalPlayer or (au and au.LocalPlayer)
					local function aK()
						if workspace ~= nil then
							return workspace
						end
						return at("Workspace")
					end
					local function aL()
						local ws = aK()
						if ws and _tf(ws) == "Instance" then
							return ws.CurrentCamera
						end
						return nil
					end
					local function aM(aN)
						local aO = (type(getgenv) == "function" and getgenv)
							or (type(_G) == "table" and _rg(_G, "getgenv"))
						if type(aO) == "function" then
							local ok, aP = _pc(aO)
							if ok and type(aP) == "table" then
								local aQ = _rg(aP, aN)
								if aQ ~= nil then
									return aQ
								end
							end
						end
						if type(getfenv) == "function" then
							local aP, aQ = _pc(getfenv, 0)
							if aP and type(aQ) == "table" then
								local aR = _rg(aQ, aN)
								if aR ~= nil then
									return aR
								end
							end
						end
						return type(_G) == "table" and _rg(_G, aN) or nil
					end
					local function aN()
						local aO = (type(getgenv) == "function" and getgenv)
							or (type(_G) == "table" and _rg(_G, "getgenv"))
						if type(aO) == "function" then
							local ok, aP = _pc(aO)
							if ok and type(aP) == "table" then
								return aP
							end
						end
						return _G
					end
					local aO = ai.safeCall
						or function(aP, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, aQ, aR = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:" .. _ts(ap) .. ":M04:" .. _ts(aP) .. "] " .. _ts(aQ))
							end
							return ok, aQ, aR
						end
					local aP = ai.clearConnection
						or function(aQ)
							local aR = an[aQ]
							if aR then
								if
									_tf(aR) == "RBXScriptConnection"
									or (type(aR) == "table" and type(aR.Disconnect) == "function")
								then
									_pc(function()
										aR:Disconnect()
									end)
								end
								an[aQ] = nil
							end
						end
					local aQ = ai.getFlag
						or function(aR, aS)
							if type(am) == "table" and am[aR] ~= nil then
								return am[aR]
							end
							if aj and aj.Flags and aj.Flags[aR] ~= nil then
								return aj.Flags[aR]
							end
							if aj and aj.Options and aj.Options[aR] ~= nil then
								local aT = aj.Options[aR]
								if type(aT) == "table" and aT.Value ~= nil then
									return aT.Value
								end
							end
							if aj and aj.Toggles and aj.Toggles[aR] ~= nil then
								local aT = aj.Toggles[aR]
								if type(aT) == "table" and aT.Value ~= nil then
									return aT.Value
								end
							end
							return aS
						end
					local function aR(aS, aT, aU, aV)
						if aj and type(aj.Notify) == "function" then
							_pc(function()
								aj:Notify({
									Title = _ts(aS or "Katalyst"),
									Description = _ts(aT or ""),
									Time = _tn(aU) or 3,
									Type = aV,
								})
							end)
						end
					end
					local function aS(aT)
						if not ai.Library or not ai.Library.Options then
							return _F
						end
						return ai.Library.Options[aT] == nil
							and (not ai.Library.Toggles or ai.Library.Toggles[aT] == nil)
					end
					local M4 = {
						ModConns = {},
						NamedConns = {},
						FolderRoot = "KatalystHub",
						GameFolder = "KatalystHub/" .. _ts(ap),
						Trade = {
							Open = _F,
							Partner = nil,
							StartedAt = 0,
							Offers = { own = nil, other = nil },
							RequestsSent = 0,
							TradesOpened = 0,
							TradesCompleted = 0,
							LastRequestAt = 0,
							LastChatAt = 0,
							LastReadyAt = 0,
							LastHopCheckAt = 0,
							RequestedPlayers = {},
							Hooked = _F,
							LastEvent = nil,
						},
						ESP = { Folder = nil, PlayerRecords = {}, PlotRecords = {}, PlayerConns = {}, LastScanAt = 0 },
						Movement = {
							PressedKeys = {},
							NoclipSaved = {},
							Freeze = _F,
							Spin = _F,
							SpinAngle = 0,
							Sit = _F,
							Ragdoll = _F,
							Invisible = _F,
							BigHead = _F,
							AvatarScale = 1,
							HeadTag = "",
							HeadTagGui = nil,
							DecalId = "",
							ActiveGlide = nil,
							InputBeganConn = nil,
							InputEndedConn = nil,
							JumpConn = nil,
						},
						Server = {
							BrowserList = {},
							BrowserLabels = { "No other servers" },
							BrowserMap = {},
							Visited = {},
							LastHopAt = 0,
							Hopping = _F,
							HopTimerRemaining = 0,
							LastTimerTick = 0,
							HeartbeatActive = _F,
						},
						Codes = { Redeemed = {}, LastAutoAt = 0, Running = _F },
						Webhooks = { LastSentAt = 0, LastStatReportAt = 0 },
						Protect = {
							AntiKickInstalled = _F,
							OrigNamecall = nil,
							BlockedKicks = 0,
							LastAfkPulseAt = 0,
							IdledHooked = _F,
							ChattedHooked = _F,
							GuiErrorHooked = _F,
						},
						Perf = {
							ExtendedFpsActive = _F,
							SavedLighting = {},
							SavedTerrain = {},
							SavedInstances = {},
							DescendantConn = nil,
							Frames = 0,
							FrameWindow = 0,
							CurrentFPS = 60,
							CurrentPing = 0,
							LastPingAt = 0,
							LastLabelAt = 0,
						},
					}
					S.State.Mod04 = M4
					local function aT(aU)
						for k, v in _pr(aU) do
							if am[k] == nil then
								if type(v) == "table" then
									local aV = {}
									for ck, cv in _pr(v) do
										aV[ck] = cv
									end
									am[k] = aV
								else
									am[k] = v
								end
							end
						end
					end
					aT({
						ADTradeMinMoney = "",
						ADTradeMinMoneyValue = 0,
						ADTradeMinItems = 1,
						AutoTradeChat = _F,
						ADTradeHop = _F,
						ADTradeWebhookEnabled = _F,
						ADTradeWebhookUrl = "",
						ADPlayerESP = _F,
						ADPlotESP = _F,
						ADESPShowDistance = _T,
						ADESPMaxDistance = 800,
						ADESPColor = _cr(255, 122, 48),
						ADJumpPowerToggle = _F,
						ADJumpPowerValue = 50,
						ADInfiniteJump = _F,
						ADTPPlayerQuery = "",
						ADFreezePlayer = _F,
						ADSpinPlayer = _F,
						ADSpinSpeed = 8,
						ADSitPlayer = _F,
						ADRagdollPlayer = _F,
						ADInvisiblePlayer = _F,
						ADBigHeadPlayer = _F,
						ADAvatarScale = 1,
						ADHeadTagText = "",
						ADDecalAsset = "",
						ADServerPick = "",
						ADHopTimer = _F,
						ADHopDelay = 30,
						ADAutoSaveSpot = _T,
						ADAutoReconnect = _F,
						ADServerLinkInput = "",
						ADAutoRedeemCodes = _F,
						ADCodesDelay = 300,
						ADManualCode = "",
						AntiKick = _F,
						ADRollAlerts = _F,
						ADStatReports = _F,
						ADStatReportDelay = 300,
						ADTowerWebhookUrl = "",
					})
					local function aU(aV, aW)
						if not aV then
							return nil
						end
						if aW then
							local aX = M4.NamedConns[aW]
							if aX and aX ~= aV then
								_pc(function()
									aX:Disconnect()
								end)
							end
							M4.NamedConns[aW] = aV
						end
						_tin(M4.ModConns, aV)
						_tin(S.TempConnections, aV)
						return aV
					end
					local function aV(aW)
						local aX = M4.NamedConns[aW]
						if aX then
							_pc(function()
								aX:Disconnect()
							end)
							M4.NamedConns[aW] = nil
						end
					end
					local function aW(aX, fn)
						_tin(S.StepHooks, { name = aX, fn = fn })
					end
					local function aX(aY, fn)
						_tin(S.RenderHooks, { name = aY, fn = fn })
					end
					local function aY(fn)
						_tin(S.UnloadHooks, fn)
					end
					local aZ = {}
					local a0 = {}
					local a1 = {}
					local a2 = {}
					local a3 = {}
					local a4 = {}
					local a5 = {}
					local a6 = {}
					local a7 = {}
					do
						local a8 =
							{ k = 1e3, m = 1e6, b = 1e9, t = 1e12, qa = 1e15, qi = 1e18, sx = 1e21, sp = 1e24, oc = 1e27, no = 1e30, dc = 1e33 }
						local a9 = {
							{ 1e33, "Dc" },
							{ 1e30, "No" },
							{ 1e27, "Oc" },
							{ 1e24, "Sp" },
							{ 1e21, "Sx" },
							{ 1e18, "Qi" },
							{ 1e15, "Qa" },
							{ 1e12, "T" },
							{ 1e9, "B" },
							{ 1e6, "M" },
							{ 1e3, "K" },
						}
						function aZ.parseSuffixNumber(a_)
							if type(ai.parseSuffixNumber) == "function" then
								local v = ai.parseSuffixNumber(a_)
								if type(v) == "number" and v > 0 then
									return v
								end
							end
							local ba = _ts(a_ or ""):lower():gsub("%s+", ""):gsub(",", "")
							local bc, bd = ba:match("^([%d%.]+)([a-z]*)$")
							local n = _tn(bc)
							if not n then
								return 0
							end
							return n * (a8[bd] or 1)
						end
						function aZ.formatSuffixNumber(a_)
							local n = _tn(a_) or 0
							if n < 0 then
								return "-" .. aZ.formatSuffixNumber(-n)
							end
							for _, ba in _ip(a9) do
								if n >= ba[1] then
									return _sf("%.2f%s", n / ba[1], ba[2]):gsub("%.00([A-Za-z]+)$", "%1")
								end
							end
							return _ts(_mf(n))
						end
						function aZ.getCharacter(a_)
							local ba = a_ or aJ
							if not ba then
								return nil
							end
							local ok, ch = _pc(function()
								return ba.Character
							end)
							if ok and _tf(ch) == "Instance" then
								return ch
							end
							return nil
						end
						function aZ.getRoot(a_)
							local ch = aZ.getCharacter(a_)
							if not ch then
								return nil
							end
							local ba = ch:FindFirstChild("HumanoidRootPart")
							if ba and ba:IsA("BasePart") then
								return ba
							end
							local bc = ch:IsA("Model") and ch.PrimaryPart or nil
							if bc and bc:IsA("BasePart") then
								return bc
							end
							return ch:FindFirstChildWhichIsA("BasePart")
						end
						function aZ.getHumanoid(a_)
							local ch = aZ.getCharacter(a_)
							if not ch then
								return nil
							end
							return ch:FindFirstChildOfClass("Humanoid")
						end
						function aZ.findMyPlot()
							if type(ai.findMyPlot) == "function" then
								local ok, p = _pc(ai.findMyPlot)
								if ok and p then
									return p
								end
							end
							local ws = aK()
							if not ws or not aJ then
								return nil
							end
							local a_ = ws:FindFirstChild("Plots")
							local ba = (a_ and a_:FindFirstChild("Claimed")) or a_
							if not ba then
								return nil
							end
							for _, bc in _ip(ba:GetChildren()) do
								local bd = bc:GetAttribute("Owner") or bc:GetAttribute("UserId")
								if bc.Name == aJ.Name or bd == aJ.Name or bd == aJ.UserId then
									return bc
								end
							end
							return nil
						end
						function aZ.getServiceSignal(a_, ba)
							if type(ai.getServiceSignal) == "function" then
								local ok, bc = _pc(ai.getServiceSignal, a_, ba)
								if ok and bc then
									return bc
								end
							end
							local bc = _ts(a_) .. "." .. _ts(ba)
							if ao[bc] and ao[bc].Parent then
								return ao[bc]
							end
							if not av then
								return nil
							end
							local bd = av:FindFirstChild(a_, _T)
							if bd then
								local be = bd:FindFirstChild(ba, _T)
								if be then
									ao[bc] = be
									return be
								end
							end
							local be = av:FindFirstChild("Packages")
							if be then
								local bf = be:FindFirstChild(a_, _T)
								local bg = bf and bf:FindFirstChild(ba, _T)
								if bg then
									ao[bc] = bg
									return bg
								end
							end
							return nil
						end
						function aZ.fireService(a_, ba, ...)
							if type(ai.fireService) == "function" then
								local ok, r1, r2 = _pc(ai.fireService, a_, ba, ...)
								if ok and r1 ~= nil then
									return r1, r2
								end
							end
							local bc = aZ.getServiceSignal(a_, ba)
							if not bc then
								return _F
							end
							if bc:IsA("RemoteEvent") then
								local bd = table.pack(...)
								local ok = aO("Rem:" .. a_ .. "." .. ba, function()
									bc:FireServer(table.unpack(bd, 1, bd.n))
								end)
								return ok
							elseif bc:IsA("RemoteFunction") then
								local bd = table.pack(...)
								local ok, be = aO("RemFn:" .. a_ .. "." .. ba, function()
									return bc:InvokeServer(table.unpack(bd, 1, bd.n))
								end)
								return ok, be
							elseif type(bc.Fire) == "function" then
								local bd = table.pack(...)
								local ok = aO("Sig:" .. a_ .. "." .. ba, function()
									bc:Fire(table.unpack(bd, 1, bd.n))
								end)
								return ok
							end
							return _F
						end
						function aZ.requireModuleSafe(a_)
							if not a_ or not a_:IsA("ModuleScript") then
								return nil
							end
							local ok, ba = _pc(require, a_)
							if ok then
								return ba
							end
							return nil
						end
						function aZ.getDataController()
							if not av then
								return nil
							end
							local a_ = { "DataController", "ReplicaController", "PlayerData", "Data" }
							for _, ba in _ip(a_) do
								local bc = av:FindFirstChild(ba, _T)
								if bc and bc:IsA("ModuleScript") then
									local bd = aZ.requireModuleSafe(bc)
									if type(bd) == "table" then
										return bd
									end
								end
							end
							return nil
						end
						function aZ.getPlayerMoney(a_)
							if not a_ then
								return 0
							end
							local ba = { "Money", "Cash", "Coins", "Yen", "Gold", "Balance" }
							for _, a in _ip(ba) do
								local v = a_:GetAttribute(a)
								if type(v) == "number" then
									return v
								elseif type(v) == "string" then
									local bc = aZ.parseSuffixNumber(v)
									if bc > 0 then
										return bc
									end
								end
							end
							local ls = a_:FindFirstChild("leaderstats")
							if ls then
								for _, a in _ip(ba) do
									local bc = ls:FindFirstChild(a)
									if bc and (bc:IsA("NumberValue") or bc:IsA("IntValue")) then
										return _tn(bc.Value) or 0
									elseif bc and bc:IsA("StringValue") then
										return aZ.parseSuffixNumber(bc.Value)
									end
								end
								for _, bc in _ip(ls:GetChildren()) do
									local bd = bc.Name:lower()
									if bd:find("money") or bd:find("cash") or bd:find("coin") or bd:find("yen") then
										if bc:IsA("NumberValue") or bc:IsA("IntValue") then
											return _tn(bc.Value) or 0
										elseif bc:IsA("StringValue") then
											return aZ.parseSuffixNumber(bc.Value)
										end
									end
								end
							end
							return 0
						end
						function aZ.getPlayerRolls(a_)
							if not a_ then
								return 0
							end
							local ba = { "Rolls", "TotalRolls", "DiceRolls" }
							for _, a in _ip(ba) do
								local v = a_:GetAttribute(a)
								if type(v) == "number" then
									return v
								end
							end
							local ls = a_:FindFirstChild("leaderstats")
							if ls then
								for _, a in _ip(ba) do
									local bc = ls:FindFirstChild(a)
									if bc and (bc:IsA("NumberValue") or bc:IsA("IntValue")) then
										return _tn(bc.Value) or 0
									end
								end
							end
							return 1000
						end
						function aZ.resolveTargetPlayer(a_, ba)
							if not au then
								return nil, "Players service unavailable"
							end
							local bc = _ts(a_ or ""):match("^%s*(.-)%s*$") or ""
							local bd = bc:lower()
							if bd == "" then
								return nil, "no name given"
							end
							local be = au:GetPlayers()
							for _, bf in _ip(be) do
								if ba or bf ~= aJ then
									if bf.Name:lower() == bd or bf.DisplayName:lower() == bd then
										return bf, nil
									end
								end
							end
							for _, bf in _ip(be) do
								if ba or bf ~= aJ then
									if
										bf.Name:lower():sub(1, #bd) == bd or bf.DisplayName:lower():sub(1, #bd) == bd
									then
										return bf, nil
									end
								end
							end
							return nil, "player not in this server"
						end
						function aZ.ensureFolders()
							local a_ = aM("makefolder")
							if type(a_) ~= "function" then
								return _F
							end
							_pc(a_, M4.FolderRoot)
							_pc(a_, M4.GameFolder)
							return _T
						end
						function aZ.safeReadJson(a_)
							local ba = aM("isfile")
							local bc = aM("readfile")
							if type(bc) ~= "function" or not aA then
								return nil
							end
							if type(ba) == "function" then
								local bd, be = _pc(ba, a_)
								if not bd or not be then
									return nil
								end
							end
							local bd, be = _pc(bc, a_)
							if not bd or type(be) ~= "string" or be == "" then
								return nil
							end
							local bf, bg = _pc(aA.JSONDecode, aA, be)
							if bf and type(bg) == "table" then
								return bg
							end
							return nil
						end
						function aZ.safeWriteJson(a_, ba)
							local bc = aM("writefile")
							if type(bc) ~= "function" or not aA then
								return _F
							end
							aZ.ensureFolders()
							local bd, be = _pc(aA.JSONEncode, aA, ba)
							if not bd or type(be) ~= "string" then
								return _F
							end
							local bf = _pc(bc, a_, be)
							return bf
						end
						function aZ.safeDeleteFile(a_)
							local ba = aM("delfile")
							if type(ba) == "function" then
								_pc(ba, a_)
							end
						end
						function aZ.copyToClipboard(a_, ba, bc)
							local bd = aM("setclipboard") or aM("toclipboard")
							if type(bd) ~= "function" then
								aR(ba or "Clipboard", "setclipboard not supported.", 3, "Error")
								return _F
							end
							local ok = _pc(bd, _ts(a_ or ""))
							if ok then
								aR(ba or "Clipboard", bc or "Copied to clipboard", 2, "Success")
							else
								aR(ba or "Clipboard", "Couldn't copy it", 3, "Error")
							end
							return ok
						end
						function aZ.getRequestFn()
							local a_ = aM("syn")
							if type(a_) == "table" and type(a_.request) == "function" then
								return a_.request
							end
							local ba = aM("http")
							if type(ba) == "table" and type(ba.request) == "function" then
								return ba.request
							end
							local bc = aM("fluxus")
							if type(bc) == "table" and type(bc.request) == "function" then
								return bc.request
							end
							local bd = aM("request") or aM("http_request")
							if type(bd) == "function" then
								return bd
							end
							return nil
						end
					end
					do
						local function a8(a9)
							if type(a9) ~= "string" then
								return _F
							end
							local a_ = a9:match("^%s*(.-)%s*$") or ""
							if a_ == "" then
								return _F
							end
							if a_:match("^https://discord%.com/api/webhooks/%d+/.+") then
								return _T
							end
							if a_:match("^https://discordapp%.com/api/webhooks/%d+/.+") then
								return _T
							end
							if a_:match("^https://[a-z]+%.discord%.com/api/webhooks/%d+/.+") then
								return _T
							end
							return _F
						end
						function a0.isValidUrl(a9)
							return a8(a9)
						end
						function a0.maskName(a9)
							local a_ = _ts(a9 or "Player")
							if #a_ <= 2 then
								return a_
							end
							return a_:sub(1, 2) .. string.rep("*", #a_ - 2)
						end
						function a0.buildEmbed(a9, a_, ba, bc)
							local bd = aJ and (aJ.DisplayName .. " (@" .. aJ.Name .. ")") or "Player"
							local be = {
								title = _ts(a9 or "Katalyst — Anime Dice"),
								description = _ts(a_ or ""),
								color = _tn(ba) or 16742960,
								timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"),
								footer = { text = "Katalyst • Anime Dice • " .. bd },
							}
							if type(bc) == "table" and #bc > 0 then
								be.fields = bc
							end
							return be
						end
						function a0.send(a9, a_, ba)
							local bc = _ts(a9 or ""):match("^%s*(.-)%s*$") or ""
							if not a8(bc) then
								return _F, "Invalid Discord webhook URL"
							end
							local bd = aZ.getRequestFn()
							if not bd then
								return _F, "Your executor can't send web requests"
							end
							if not aA then
								return _F, "HttpService unavailable"
							end
							local be = os.clock()
							if be - M4.Webhooks.LastSentAt < 1.2 then
								return _F, "Rate-limited"
							end
							M4.Webhooks.LastSentAt = be
							local bf = type(a_) == "table" and a_ or { content = _ts(a_ or "") }
							if not bf.username then
								bf.username = "Katalyst | Anime Dice"
							end
							local bg, bh = _pc(aA.JSONEncode, aA, bf)
							if not bg or type(bh) ~= "string" then
								return _F, "JSON encode failed"
							end
							local bi, bj = aO(
								ba or "WebhookSend",
								bd,
								{ Url = bc, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = bh }
							)
							if not bi then
								return _F, _ts(bj)
							end
							if type(bj) == "table" and bj.StatusCode ~= nil then
								local bk = _tn(bj.StatusCode) or 0
								if bk < 200 or bk >= 300 then
									return _F, "HTTP " .. _ts(bk)
								end
							end
							return _T, nil
						end
						function a0.sendTradeEvent(a9, a_, ba, bc)
							if not aQ("ADTradeWebhookEnabled", _F) then
								return _F
							end
							local bd = _ts(aQ("ADTradeWebhookUrl", "") or "")
							if not a8(bd) then
								return _F
							end
							local be = {
								{ name = "Partner", value = _ts(a_ or "?"), inline = _T },
								{
									name = "Opened / Completed",
									value = _sf("%d / %d", M4.Trade.TradesOpened, M4.Trade.TradesCompleted),
									inline = _T,
								},
								{ name = "Server Job", value = _ts(game.JobId):sub(1, 12), inline = _T },
							}
							local bf = a0.buildEmbed(a9, ba, bc or 5763719, be)
							_tks(function()
								a0.send(bd, { embeds = { bf } }, "TradeWebhook")
							end)
							return _T
						end
						function a0.sendTowerEvent(a9, a_, ba, bc)
							local bd = _ts(aQ("ADTowerWebhookUrl", "") or "")
							if not a8(bd) then
								return _F
							end
							local be = {}
							if type(bc) == "table" then
								for k, v in _pr(bc) do
									_tin(be, _ts(k) .. ": " .. _ts(v))
								end
							end
							local bf = ba and ("Tower Cleared - " .. _ts(a9 or "Tower"))
								or ("Tower Report - " .. _ts(a9 or "Tower"))
							local bg = "Floor reached: " .. _ts(a_ or "?")
							if #be > 0 then
								bg = bg .. "\nRewards: " .. _tcc(be, ", ")
							end
							local bh = a0.buildEmbed(bf, bg, ba and 5763719 or 16753920)
							_tks(function()
								a0.send(bd, { embeds = { bh } }, "TowerWebhook")
							end)
							return _T
						end
						function a0.sendRollAlert(a9, a_, ba)
							if not aQ("ADRollAlerts", _F) then
								return _F
							end
							local bc = _ts(aQ("ADTradeWebhookUrl", "") or "")
							if not a8(bc) then
								bc = _ts(aQ("ADTowerWebhookUrl", "") or "")
							end
							if not a8(bc) then
								return _F
							end
							local bd = {
								{ name = "Unit", value = _ts(a9 or "Unknown"), inline = _T },
								{ name = "Rarity", value = _ts(a_ or "Rare"), inline = _T },
								{ name = "Odds", value = _ts(ba or "1 in ?"), inline = _T },
							}
							local be = a0.buildEmbed("Roll Alert", "Rolled " .. _ts(a9 or "Unit"), 10181046, bd)
							_tks(function()
								a0.send(bc, { embeds = { be } }, "RollWebhook")
							end)
							return _T
						end
						function a0.sendStatReport()
							local a9 = _ts(aQ("ADTradeWebhookUrl", "") or "")
							if not a8(a9) then
								a9 = _ts(aQ("ADTowerWebhookUrl", "") or "")
							end
							if not a8(a9) then
								return _F, "No valid webhook URL configured"
							end
							local a_ = aZ.formatSuffixNumber(aZ.getPlayerMoney(aJ))
							local ba = aj and aj.Started and _mf(os.clock() - aj.Started) or 0
							local bc = {
								{ name = "Money", value = a_, inline = _T },
								{
									name = "FPS / Ping",
									value = _sf("%d fps / %d ms", _mf(M4.Perf.CurrentFPS), _mf(M4.Perf.CurrentPing)),
									inline = _T,
								},
								{
									name = "Trades",
									value = _sf(
										"%d req / %d open / %d done",
										M4.Trade.RequestsSent,
										M4.Trade.TradesOpened,
										M4.Trade.TradesCompleted
									),
									inline = _T,
								},
								{ name = "Session Uptime", value = _sf("%dm %02ds", _mf(ba / 60), ba % 60), inline = _T },
							}
							local bd = a0.buildEmbed("Anime Dice Stat Report", "Periodic session update", 3447003, bc)
							return a0.send(a9, { embeds = { bd } }, "StatReport")
						end
						function a0.step()
							if S.Unloaded then
								return
							end
							if not aQ("ADStatReports", _F) then
								return
							end
							local a9 = _mx(30, _tn(aQ("ADStatReportDelay", 300)) or 300)
							local a_ = os.clock()
							if a_ - M4.Webhooks.LastStatReportAt >= a9 then
								M4.Webhooks.LastStatReportAt = a_
								_tks(function()
									a0.sendStatReport()
								end)
							end
						end
					end
					do
						local a8 = 45
						local a9 = 30
						local function a_()
							local ba = aj and aj.Options and aj.Options.ADTradeStatsLabel
							if ba and type(ba.SetText) == "function" then
								_pc(
									ba.SetText,
									ba,
									_sf(
										"Requests Sent: %d | Opened: %d | Status: %s",
										M4.Trade.RequestsSent,
										M4.Trade.TradesOpened,
										M4.Trade.Open and ("In Trade (" .. _ts(M4.Trade.Partner or "?") .. ")")
											or "Idle"
									)
								)
							end
						end
						local function ba(bc)
							if type(bc) == "table" then
								local p = bc.partner or bc.Partner or bc.otherPlayer or bc.OtherPlayer or bc[1]
								if _tf(p) == "Instance" and p:IsA("Player") then
									return p.Name
								elseif type(p) == "string" and p ~= "" then
									return p
								elseif type(p) == "table" and p.Name then
									return _ts(p.Name)
								end
							elseif _tf(bc) == "Instance" and bc:IsA("Player") then
								return bc.Name
							elseif type(bc) == "string" and bc ~= "" then
								return bc
							end
							return nil
						end
						local function bc(bd)
							if type(bd) ~= "table" then
								return
							end
							local be = bd.other or bd.Other or bd.partnerOffer or bd.PartnerOffer or bd.TargetOffer
							if type(be) == "table" then
								local bf = 0
								for _ in _pr(be) do
									bf += 1
								end
								M4.Trade.Offers.other = bf
							elseif type(be) == "number" then
								M4.Trade.Offers.other = be
							end
							local bf = bd.own or bd.Own or bd.selfOffer or bd.SelfOffer
							if type(bf) == "table" then
								local bg = 0
								for _ in _pr(bf) do
									bg += 1
								end
								M4.Trade.Offers.own = bg
							end
						end
						function a1.isTradeGuiOpen()
							if not aJ then
								return _F
							end
							local bd = aJ:FindFirstChild("PlayerGui")
							if not bd then
								return _F
							end
							for _, be in _ip(bd:GetChildren()) do
								local bf = be.Name:lower()
								if bf:find("trade") and be:IsA("ScreenGui") and be.Enabled then
									local bg = be:FindFirstChild("Main")
										or be:FindFirstChild("TradeFrame")
										or be:FindFirstChildWhichIsA("Frame")
									if bg and bg.Visible then
										return _T
									end
								end
							end
							return _F
						end
						function a1.isTradeOpen()
							if M4.Trade.Open then
								return _T
							end
							return a1.isTradeGuiOpen()
						end
						function a1.sendTradeChat()
							local bd = _ts(aQ("TradeChatMsg", "") or "")
							if bd:gsub("%s+", "") == "" then
								return _F
							end
							local be = _F
							if aG then
								local bf = aG:FindFirstChild("TextChannels")
								if bf then
									local bg = bf:FindFirstChild("RBXGeneral")
										or bf:FindFirstChildWhichIsA("TextChannel")
									if bg and type(bg.SendAsync) == "function" then
										local ok = _pc(bg.SendAsync, bg, bd)
										if ok then
											be = _T
										end
									end
								end
							end
							if not be and av then
								local bf = av:FindFirstChild("DefaultChatSystemChatEvents")
								local bg = bf and bf:FindFirstChild("SayMessageRequest")
								if bg and bg:IsA("RemoteEvent") then
									local ok = _pc(bg.FireServer, bg, bd, "All")
									if ok then
										be = _T
									end
								end
							end
							if not be then
								aR("Trade", "Trade chat: channel missing.", 3, "Warning")
								return _F
							end
							M4.Trade.LastChatAt = os.clock()
							return _T
						end
						function a1.setMinMoneyThreshold(bd)
							local be = _ts(bd or "")
							am.ADTradeMinMoney = be
							if be:gsub("%s+", "") == "" then
								am.ADTradeMinMoneyValue = 0
								aR("Trade", "Min money off.", 2, "Info")
								return 0
							end
							local bf = aZ.parseSuffixNumber(be)
							if bf and bf > 0 then
								am.ADTradeMinMoneyValue = bf
								aR("Trade", "Min money: " .. aZ.formatSuffixNumber(bf), 2, "Success")
								return bf
							end
							aR("Trade", "Not understood, e.g. 1b", 3, "Error")
							return am.ADTradeMinMoneyValue or 0
						end
						function a1.getCandidates()
							local bd = {}
							if not au then
								return bd
							end
							local be = _tn(am.ADTradeMinMoneyValue) or 0
							for _, bf in _ip(au:GetPlayers()) do
								if bf ~= aJ then
									local bg = aZ.getPlayerMoney(bf)
									local bh = aZ.getPlayerRolls(bf)
									if (be <= 0 or bg >= be) and bh >= 1000 then
										_tin(bd, { player = bf, money = bg, rolls = bh })
									end
								end
							end
							table.sort(bd, function(a, b)
								return a.money > b.money
							end)
							return bd
						end
						function a1.hookTradeEvents()
							if M4.Trade.Hooked then
								return _T
							end
							local bd = aZ.getServiceSignal("TradeService", "TradeEvent")
							if not bd then
								return _F
							end
							if bd:IsA("RemoteEvent") then
								aU(
									bd.OnClientEvent:Connect(function(be, bf)
										if S.Unloaded then
											return
										end
										local ev = _ts(be or "")
										M4.Trade.LastEvent = { name = ev, time = os.clock(), data = bf }
										local bg = ba(bf)
										if bg then
											M4.Trade.Partner = bg
										end
										bc(bf)
										if ev == "Started" then
											M4.Trade.Open = _T
											M4.Trade.StartedAt = os.clock()
											if not M4.Trade.Offers then
												M4.Trade.Offers = { own = nil, other = nil }
											else
												M4.Trade.Offers.own = nil
												M4.Trade.Offers.other = nil
											end
											M4.Trade.TradesOpened += 1
											local bh = _ts(M4.Trade.Partner or "?")
											aR("Trade", bh .. " - trade opened.", 3, "Info")
											a0.sendTradeEvent(
												"Trade Opened",
												bh,
												"Trade OPEN with " .. bh .. ".",
												3447003
											)
											if aQ("AutoTradeChat", _F) then
												_tks(function()
													_tkw(0.35)
													a1.sendTradeChat()
												end)
											end
											a_()
										elseif ev == "Ended" or ev == "Completed" or ev == "Cancelled" then
											local bh = M4.Trade.Open
											M4.Trade.Open = _F
											M4.Trade.StartedAt = 0
											if ev == "Completed" or ev == "Ended" then
												M4.Trade.TradesCompleted += 1
											end
											if bh then
												local bi = _ts(M4.Trade.Partner or "?")
												aR("Trade", "Trade ended (" .. ev .. ") with " .. bi .. ".", 3, "Info")
												a0.sendTradeEvent(
													"Trade " .. ev,
													bi,
													"Trade ended (" .. ev .. ") with " .. bi .. ".",
													5763719
												)
											end
											M4.Trade.Partner = nil
											a_()
										elseif ev == "RequestExpired" or ev == "RequestClosed" then
											M4.Trade.Open = _F
											M4.Trade.StartedAt = 0
											a_()
										end
									end),
									"Mod04_TradeEvent"
								)
								M4.Trade.Hooked = _T
								return _T
							end
							return _F
						end
						function a1.requestTrade(bd)
							if not bd then
								return _F
							end
							if a1.isTradeOpen() then
								aR("Trade", "Trade: already in a trade, not requesting " .. _ts(bd.Name), 2, "Warning")
								return _F
							end
							local ok = aZ.fireService("TradeService", "RequestTrade", bd)
							if ok then
								M4.Trade.RequestsSent += 1
								M4.Trade.LastRequestAt = os.clock()
								M4.Trade.RequestedPlayers[bd.UserId] = os.clock()
								a_()
							end
							return ok
						end
						function a1.stopAndCancel()
							am.AutoTrade = _F
							am.ADAutoReadyAccept = _F
							am.AutoTradeChat = _F
							if type(ai.clearConnection) == "function" then
								ai.clearConnection("ADAutoReadyAccept")
							end
							M4.Trade.Open = _F
							M4.Trade.StartedAt = 0
							aZ.fireService("TradeService", "SetTradeRequestsEnabled", _F)
							aZ.fireService("TradeService", "CancelTrade")
							a_()
							aR("Trade", "Auto Trade stopped.", 3, "Info")
						end
						function a1.step()
							if S.Unloaded then
								return
							end
							if not M4.Trade.Hooked then
								a1.hookTradeEvents()
							end
							local bd = os.clock()
							local be = a1.isTradeOpen()
							if be and M4.Trade.StartedAt > 0 and (bd - M4.Trade.StartedAt) >= a8 then
								local bf = _ts(M4.Trade.Partner or "?")
								M4.Trade.Open = _F
								M4.Trade.StartedAt = 0
								aZ.fireService("TradeService", "CancelTrade")
								aR("Trade", "Trade timed out (45s), cancelled: " .. bf, 3, "Warning")
								a0.sendTradeEvent(
									"Trade Timed Out",
									bf,
									"Trade timed out (45s), cancelled: " .. bf,
									15158332
								)
								a_()
								return
							end
							if be and aQ("ADAutoReadyAccept", _F) then
								if bd - M4.Trade.LastReadyAt >= 1.0 then
									M4.Trade.LastReadyAt = bd
									local bf = aQ("ADRequirePartnerOffer", _T)
									local bg = _mx(1, _tn(aQ("ADTradeMinItems", 1)) or 1)
									local bh = _tn(M4.Trade.Offers and M4.Trade.Offers.other) or 0
									local bi = (not bf) or (bh >= bg) or (M4.Trade.Offers.other == nil and not bf)
									if bi then
										aZ.fireService("TradeService", "TradeEvent", "Ready")
										aZ.fireService("TradeService", "TradeEvent", "Accept")
									end
								end
							end
							if be and aQ("AutoTradeChat", _F) then
								if bd - M4.Trade.LastChatAt >= 8.0 then
									a1.sendTradeChat()
								end
							end
							if aQ("AutoTrade", _F) and not be then
								if bd - M4.Trade.LastRequestAt >= 3.5 then
									local bf = a1.getCandidates()
									local bg = nil
									for _, bh in _ip(bf) do
										local bi = M4.Trade.RequestedPlayers[bh.player.UserId] or 0
										if bd - bi >= a9 then
											bg = bh.player
											break
										end
									end
									if bg then
										a1.requestTrade(bg)
									elseif aQ("ADTradeHop", _F) and (bd - M4.Trade.LastHopCheckAt >= 10.0) then
										M4.Trade.LastHopCheckAt = bd
										local bh = aM("queue_on_teleport") or aM("queueonteleport")
										local bi = aM("AUTOEXEC_CODE")
										if type(bh) ~= "function" and (type(bi) ~= "string" or bi == "") then
											aR(
												"Trade",
												"Trade: set AUTOEXEC_CODE or hopping strands you.",
												4,
												"Warning"
											)
										else
											_tks(function()
												a4.hopServer(aQ("HopTo", "Random"))
											end)
										end
									end
								end
							end
						end
					end
					do
						local function a8()
							if M4.ESP.Folder and M4.ESP.Folder.Parent then
								return M4.ESP.Folder
							end
							local a9 = aI
							if not a9 and aJ then
								a9 = aJ:FindFirstChild("PlayerGui")
							end
							if not a9 then
								return nil
							end
							local a_ = a9:FindFirstChild("KatalystHub_AnimeDice_ESP")
							if a_ then
								a_:Destroy()
							end
							local ba = _iw("Folder")
							ba.Name = "KatalystHub_AnimeDice_ESP"
							ba.Parent = a9
							M4.ESP.Folder = ba
							return ba
						end
						local function a9(a_)
							if not a_ then
								return
							end
							if a_.Highlight then
								_pc(function()
									a_.Highlight:Destroy()
								end)
							end
							if a_.Billboard then
								_pc(function()
									a_.Billboard:Destroy()
								end)
							end
						end
						local function a_(ba, bc, bd, be)
							local bf = a8()
							if not bf or not ba then
								return nil
							end
							local bg = _tf(be) == "Color3" and be or _cr(255, 122, 48)
							local hl = _iw("Highlight")
							hl.Name = "KH_Highlight"
							hl.Adornee = bc or ba
							hl.FillColor = bg
							hl.OutlineColor = _cn(1, 1, 1)
							hl.FillTransparency = 0.72
							hl.OutlineTransparency = 0.15
							hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
							hl.Parent = bf
							local bb = _iw("BillboardGui")
							bb.Name = "KH_Tag"
							bb.Adornee = ba
							bb.Size = _uo(180, 44)
							bb.StudsOffset = _vn(0, 3.2, 0)
							bb.AlwaysOnTop = _T
							bb.MaxDistance = 2000
							bb.Parent = bf
							local bh = _iw("TextLabel")
							bh.Name = "Title"
							bh.Size = _un(1, 0, 0, 20)
							bh.BackgroundTransparency = 1
							bh.Font = Enum.Font.GothamBold
							bh.TextSize = 13
							bh.TextColor3 = bg
							bh.TextStrokeTransparency = 0.25
							bh.Text = _ts(bd or "")
							bh.Parent = bb
							local bi = _iw("TextLabel")
							bi.Name = "Sub"
							bi.Position = _uo(0, 20)
							bi.Size = _un(1, 0, 0, 18)
							bi.BackgroundTransparency = 1
							bi.Font = Enum.Font.GothamMedium
							bi.TextSize = 11
							bi.TextColor3 = _cr(235, 235, 235)
							bi.TextStrokeTransparency = 0.3
							bi.Text = ""
							bi.Parent = bb
							return { Highlight = hl, Billboard = bb, TitleLabel = bh, SubLabel = bi, Part = ba, Model = bc }
						end
						function a2.unespTarget(ba)
							local bc = M4.ESP.PlayerRecords[ba]
							if bc then
								a9(bc)
								M4.ESP.PlayerRecords[ba] = nil
							end
							local bd = M4.ESP.PlotRecords[ba]
							if bd then
								a9(bd)
								M4.ESP.PlotRecords[ba] = nil
							end
						end
						function a2.espPlayer(ba)
							if not ba or ba == aJ then
								return nil
							end
							if not aQ("ADPlayerESP", _F) then
								return nil
							end
							local ch = aZ.getCharacter(ba)
							if not ch then
								return nil
							end
							local bc = ch:FindFirstChild("Head") or aZ.getRoot(ba)
							if not bc or not bc:IsA("BasePart") then
								return nil
							end
							a2.unespTarget(ba)
							local bd = aQ("ADESPColor", _cr(255, 122, 48))
							local be = a_(bc, ch, ba.DisplayName, bd)
							if be then
								be.Player = ba
								M4.ESP.PlayerRecords[ba] = be
							end
							return be
						end
						function a2.hookPlayer(ba)
							if not ba or ba == aJ or M4.ESP.PlayerConns[ba] then
								return
							end
							if ba.CharacterAdded then
								local bc = aU(
									ba.CharacterAdded:Connect(function()
										_tkw(0.3)
										if not S.Unloaded and aQ("ADPlayerESP", _F) then
											a2.espPlayer(ba)
										end
									end),
									"ESP_Player_" .. _ts(ba.UserId)
								)
								M4.ESP.PlayerConns[ba] = bc
							end
							if aQ("ADPlayerESP", _F) and aZ.getCharacter(ba) then
								a2.espPlayer(ba)
							end
						end
						function a2.refreshPlayers()
							if not au then
								return
							end
							if not aQ("ADPlayerESP", _F) then
								for k, ba in _pr(M4.ESP.PlayerRecords) do
									a9(ba)
									M4.ESP.PlayerRecords[k] = nil
								end
								return
							end
							for _, ba in _ip(au:GetPlayers()) do
								if ba ~= aJ then
									a2.hookPlayer(ba)
									local bc = M4.ESP.PlayerRecords[ba]
									if not bc or not bc.Part or not bc.Part.Parent then
										a2.espPlayer(ba)
									end
								end
							end
						end
						function a2.refreshPlots()
							if not aQ("ADPlotESP", _F) then
								for k, ba in _pr(M4.ESP.PlotRecords) do
									a9(ba)
									M4.ESP.PlotRecords[k] = nil
								end
								return
							end
							local ws = aK()
							local ba = ws and ws:FindFirstChild("Plots")
							local bc = (ba and ba:FindFirstChild("Claimed")) or ba
							if not bc then
								return
							end
							local bd = aZ.findMyPlot()
							local be = {}
							for _, bf in _ip(bc:GetChildren()) do
								be[bf] = _T
								local bg = M4.ESP.PlotRecords[bf]
								if not bg or not bg.Part or not bg.Part.Parent then
									local bh = bf:FindFirstChildWhichIsA("BasePart", _T)
									if bh then
										local bi = bf:GetAttribute("Owner") or bf.Name
										local bj = (bf == bd)
										local bk = bj and _cr(80, 220, 120) or _cr(90, 175, 255)
										local bl = bj and "Your Plot" or ("Plot: " .. _ts(bi))
										M4.ESP.PlotRecords[bf] = a_(bh, bf, bl, bk)
									end
								end
							end
							for bf, bg in _pr(M4.ESP.PlotRecords) do
								if not be[bf] or not bf.Parent then
									a9(bg)
									M4.ESP.PlotRecords[bf] = nil
								end
							end
						end
						function a2.clearAll()
							for k, ba in _pr(M4.ESP.PlayerRecords) do
								a9(ba)
								M4.ESP.PlayerRecords[k] = nil
							end
							for k, ba in _pr(M4.ESP.PlotRecords) do
								a9(ba)
								M4.ESP.PlotRecords[k] = nil
							end
							if M4.ESP.Folder then
								_pc(function()
									M4.ESP.Folder:Destroy()
								end)
								M4.ESP.Folder = nil
							end
						end
						function a2.step()
							if S.Unloaded then
								return
							end
							local ba = aQ("ADPlayerESP", _F)
							local bc = aQ("ADPlotESP", _F)
							if not ba and not bc then
								return
							end
							local bd = os.clock()
							if bd - M4.ESP.LastScanAt >= 1.5 then
								M4.ESP.LastScanAt = bd
								if ba then
									a2.refreshPlayers()
								end
								if bc then
									a2.refreshPlots()
								end
							end
							local be = aZ.getRoot()
							local bf = aQ("ADESPShowDistance", _T)
							local bg = _tn(aQ("ADESPMaxDistance", 800)) or 800
							local bh = aQ("ADESPColor", _cr(255, 122, 48))
							for bi, bj in _pr(M4.ESP.PlayerRecords) do
								if not bj.Part or not bj.Part.Parent or not bi.Parent then
									a9(bj)
									M4.ESP.PlayerRecords[bi] = nil
								else
									local bk = be and (be.Position - bj.Part.Position).Magnitude or 0
									local bl = bk <= bg
									bj.Highlight.Enabled = bl
									bj.Billboard.Enabled = bl
									if _tf(bh) == "Color3" then
										bj.Highlight.FillColor = bh
										bj.TitleLabel.TextColor3 = bh
									end
									if bl then
										local bm = aZ.getPlayerMoney(bi)
										local bn = bm > 0 and (" | $" .. aZ.formatSuffixNumber(bm)) or ""
										if bf and be then
											bj.SubLabel.Text = _sf("[%d m]%s", _mf(bk), bn)
										else
											bj.SubLabel.Text = bm > 0 and ("$" .. aZ.formatSuffixNumber(bm)) or ""
										end
									end
								end
							end
							for bi, bj in _pr(M4.ESP.PlotRecords) do
								if not bj.Part or not bj.Part.Parent or not bi.Parent then
									a9(bj)
									M4.ESP.PlotRecords[bi] = nil
								else
									local bk = be and (be.Position - bj.Part.Position).Magnitude or 0
									local bl = bk <= bg
									bj.Highlight.Enabled = bl
									bj.Billboard.Enabled = bl
									if bl and bf and be then
										bj.SubLabel.Text = _sf("[%d m]", _mf(bk))
									else
										bj.SubLabel.Text = ""
									end
								end
							end
						end
						if au then
							if au.PlayerAdded then
								aU(
									au.PlayerAdded:Connect(function(ba)
										if not S.Unloaded then
											a2.hookPlayer(ba)
										end
									end),
									"ESP_PlayerAdded"
								)
							end
							if au.PlayerRemoving then
								aU(
									au.PlayerRemoving:Connect(function(ba)
										a2.unespTarget(ba)
										aV("ESP_Player_" .. _ts(ba.UserId))
										M4.ESP.PlayerConns[ba] = nil
									end),
									"ESP_PlayerRemoving"
								)
							end
						end
					end
					do
						function a3.applyWalkSpeed(a8, a9)
							am.WalkSpeedEnabled = a8 == _T
							if a9 ~= nil then
								am.ADWalkspeedValue = _mc(_tn(a9) or 32, 0, 500)
							end
							local a_ = aZ.getHumanoid()
							if a_ then
								a_.WalkSpeed = am.WalkSpeedEnabled and (_tn(am.ADWalkspeedValue) or 32) or 16
							end
						end
						function a3.applyJumpPower(a8, a9)
							am.ADJumpPowerToggle = a8 == _T
							if a9 ~= nil then
								am.ADJumpPowerValue = _mc(_tn(a9) or 50, 0, 500)
							end
							local a_ = aZ.getHumanoid()
							if a_ then
								local ba = am.ADJumpPowerToggle and (_tn(am.ADJumpPowerValue) or 50) or 50
								_pc(function()
									a_.UseJumpPower = _T
								end)
								a_.JumpPower = ba
							end
						end
						function a3.setNoclip(a8)
							am.Noclip = a8 == _T
							if not am.Noclip then
								for a9, a_ in _pr(M4.Movement.NoclipSaved) do
									if a9 and a9.Parent and a9:IsA("BasePart") then
										a9.CanCollide = a_
									end
								end
								table.clear(M4.Movement.NoclipSaved)
							end
						end
						function a3.setFreeze(a8)
							M4.Movement.Freeze = a8 == _T
							am.ADFreezePlayer = M4.Movement.Freeze
							local a9 = aZ.getRoot()
							if a9 then
								a9.Anchored = M4.Movement.Freeze
							end
						end
						function a3.setSpin(a8, a9)
							M4.Movement.Spin = a8 == _T
							am.ADSpinPlayer = M4.Movement.Spin
							if a9 ~= nil then
								am.ADSpinSpeed = _mc(_tn(a9) or 8, 1, 60)
							end
						end
						function a3.setSit(a8)
							M4.Movement.Sit = a8 == _T
							am.ADSitPlayer = M4.Movement.Sit
							local a9 = aZ.getHumanoid()
							if a9 then
								a9.Sit = M4.Movement.Sit
							end
						end
						function a3.setRagdoll(a8)
							M4.Movement.Ragdoll = a8 == _T
							am.ADRagdollPlayer = M4.Movement.Ragdoll
							local a9 = aZ.getHumanoid()
							if a9 then
								a9.PlatformStand = M4.Movement.Ragdoll
							end
						end
						function a3.fling()
							local a8 = aZ.getRoot()
							if not a8 then
								aR("Character", "No character found", 2, "Error")
								return _F
							end
							a8.AssemblyLinearVelocity = _vn(math.random(-80, 80), 320, math.random(-80, 80))
							return _T
						end
						function a3.launch()
							local a8 = aZ.getRoot()
							if not a8 then
								aR("Character", "No character found", 2, "Error")
								return _F
							end
							a8.AssemblyLinearVelocity = _vn(math.random(-30, 30), 1400, math.random(-30, 30))
							return _T
						end
						function a3.setAvatarSize(a8)
							local a9 = _mc(_tn(a8) or 1, 0.3, 5)
							M4.Movement.AvatarScale = a9
							am.ADAvatarScale = a9
							local a_ = aZ.getHumanoid()
							if not a_ then
								aR("Character", "No character found", 2, "Error")
								return _F
							end
							local ba = _F
							for _, bc in _ip({ "BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale" }) do
								local nv = a_:FindFirstChild(bc)
								if nv and nv:IsA("NumberValue") then
									nv.Value = a9
									ba = _T
								end
							end
							if not ba then
								aR("Character", "no scale (R6 avatar)", 3, "Warning")
							end
							return ba
						end
						function a3.setBigHead(a8)
							M4.Movement.BigHead = a8 == _T
							am.ADBigHeadPlayer = M4.Movement.BigHead
							local a9 = aZ.getHumanoid()
							if not a9 then
								aR("Character", "No character found", 2, "Error")
								return _F
							end
							local a_ = a9:FindFirstChild("HeadScale")
							if a_ and a_:IsA("NumberValue") then
								a_.Value = M4.Movement.BigHead and 3 or 1
								return _T
							end
							aR("Character", "no head scale (R6 avatar)", 3, "Warning")
							return _F
						end
						function a3.setInvisible(a8)
							local a9 = a8 == _T
							M4.Movement.Invisible = a9
							am.ADInvisiblePlayer = a9
							local ch = aZ.getCharacter()
							if not ch then
								return _F
							end
							for _, a_ in _ip(ch:GetDescendants()) do
								if a_:IsA("BasePart") or a_:IsA("Decal") then
									if a9 then
										if a_:GetAttribute("_ztrans") == nil then
											a_:SetAttribute("_ztrans", a_.Transparency)
										end
										a_.Transparency = 1
									else
										local ba = a_:GetAttribute("_ztrans")
										if ba ~= nil then
											a_.Transparency = ba
											a_:SetAttribute("_ztrans", nil)
										end
									end
								end
							end
							return _T
						end
						function a3.setHeadTag(a8)
							local a9 = _ts(a8 or ""):match("^%s*(.-)%s*$") or ""
							M4.Movement.HeadTag = a9
							am.ADHeadTagText = a9
							if M4.Movement.HeadTagGui then
								_pc(function()
									M4.Movement.HeadTagGui:Destroy()
								end)
								M4.Movement.HeadTagGui = nil
							end
							if a9 == "" then
								return _T
							end
							local ch = aZ.getCharacter()
							local a_ = ch and ch:FindFirstChild("Head")
							if not a_ or not a_:IsA("BasePart") then
								return _F
							end
							local bb = _iw("BillboardGui")
							bb.Name = "KatalystHub_HeadTag"
							bb.Adornee = a_
							bb.Size = _uo(220, 34)
							bb.StudsOffset = _vn(0, 2.4, 0)
							bb.AlwaysOnTop = _T
							bb.Parent = a_
							local ba = _iw("TextLabel")
							ba.Size = _us(1, 1)
							ba.BackgroundTransparency = 1
							ba.Font = Enum.Font.GothamBold
							ba.TextSize = 14
							ba.TextColor3 = _cr(255, 210, 90)
							ba.TextStrokeTransparency = 0.2
							ba.Text = a9
							ba.Parent = bb
							M4.Movement.HeadTagGui = bb
							return _T
						end
						function a3.teleportToCFrame(a8)
							local a9 = aZ.getRoot()
							if not a9 or _tf(a8) ~= "CFrame" then
								return _F
							end
							a9.AssemblyLinearVelocity = _V3.zero
							a9.CFrame = a8
							return _T
						end
						function a3.cancelGlide()
							if M4.Movement.ActiveGlide then
								M4.Movement.ActiveGlide = nil
							end
						end
						function a3.glideToPosition(a8, a9)
							local a_ = aZ.getRoot()
							if not a_ then
								return _F
							end
							local ba = _tf(a8) == "CFrame" and a8.Position or a8
							if _tf(ba) ~= "Vector3" then
								return _F
							end
							local bc = _mx(20, _tn(a9) or 120)
							local bd = (ba - a_.Position).Magnitude
							local be = _mx(0.05, bd / bc)
							M4.Movement.ActiveGlide =
								{ startPos = a_.Position, targetPos = ba, startedAt = os.clock(), duration = be }
							return _T
						end
						function a3.teleportToPlayer(a8)
							local a9, a_ = aZ.resolveTargetPlayer(a8, _F)
							if not a9 then
								aR("Teleport", a_ or "player not in this server", 3, "Error")
								return _F
							end
							local ba = aZ.getRoot(a9)
							local bc = aZ.getRoot()
							if not ba or not bc then
								aR("Teleport", "Target character not loaded", 3, "Error")
								return _F
							end
							bc.AssemblyLinearVelocity = _V3.zero
							bc.CFrame = ba.CFrame * _cf(0, 3, 2)
							aR("Teleport", "Teleported to " .. a9.DisplayName, 2, "Success")
							return _T
						end
						function a3.step(dt)
							if S.Unloaded then
								return
							end
							local a8 = aZ.getCharacter()
							local a9 = a8 and a8:FindFirstChildOfClass("Humanoid")
							local a_ = a8 and a8:FindFirstChild("HumanoidRootPart")
							if a9 and aQ("WalkSpeedToggle", _F) then
								local ba = _mc(_tn(aQ("ADWalkspeedValue", 32)) or 32, 0, 500)
								if a9.WalkSpeed ~= ba then
									a9.WalkSpeed = ba
								end
							end
							if a9 and aQ("ADJumpPowerToggle", _F) then
								local ba = _mc(_tn(aQ("ADJumpPowerValue", 50)) or 50, 0, 500)
								if a9.JumpPower ~= ba then
									_pc(function()
										a9.UseJumpPower = _T
									end)
									a9.JumpPower = ba
								end
							end
							if a8 and aQ("Noclip", _F) then
								for _, ba in _ip(a8:GetDescendants()) do
									if ba:IsA("BasePart") then
										if M4.Movement.NoclipSaved[ba] == nil then
											M4.Movement.NoclipSaved[ba] = ba.CanCollide
										end
										if ba.CanCollide then
											ba.CanCollide = _F
										end
									end
								end
							elseif next(M4.Movement.NoclipSaved) ~= nil then
								a3.setNoclip(_F)
							end
							if a_ and M4.Movement.Freeze then
								a_.Anchored = _T
							end
							if a9 and M4.Movement.Sit then
								a9.Sit = _T
							end
							if a9 and M4.Movement.Ragdoll then
								a9.PlatformStand = _T
							end
							if a_ and M4.Movement.Spin then
								local ba = _tn(aQ("ADSpinSpeed", 8)) or 8
								M4.Movement.SpinAngle = (M4.Movement.SpinAngle + dt * ba) % (math.pi * 2)
								a_.CFrame = _cf(a_.Position) * _ca(0, M4.Movement.SpinAngle, 0)
							end
							local ba = M4.Movement.ActiveGlide
							if ba and a_ and a_.Parent then
								local bc = os.clock() - ba.startedAt
								local bd = _mn(bc / _mx(ba.duration, 0.01), 1)
								local be = a_.CFrame.Rotation
								a_.CFrame = _cf(ba.startPos:Lerp(ba.targetPos, bd)) * be
								a_.AssemblyLinearVelocity = _V3.zero
								if bd >= 1 then
									M4.Movement.ActiveGlide = nil
								end
							end
						end
						function a3.renderStep(dt)
							if S.Unloaded then
								return
							end
							if not aQ("FlyEnabled", _F) then
								return
							end
							if ay and ay:GetFocusedTextBox() then
								return
							end
							local a8 = aZ.getRoot()
							local a9 = aL()
							if not a8 or not a9 or not ay then
								return
							end
							local a_ = _V3.zero
							if ay:IsKeyDown(Enum.KeyCode.W) then
								a_ = a_ + a9.CFrame.LookVector
							end
							if ay:IsKeyDown(Enum.KeyCode.S) then
								a_ = a_ - a9.CFrame.LookVector
							end
							if ay:IsKeyDown(Enum.KeyCode.A) then
								a_ = a_ - a9.CFrame.RightVector
							end
							if ay:IsKeyDown(Enum.KeyCode.D) then
								a_ = a_ + a9.CFrame.RightVector
							end
							if ay:IsKeyDown(Enum.KeyCode.Space) or ay:IsKeyDown(Enum.KeyCode.E) then
								a_ = a_ + _vn(0, 1, 0)
							end
							if ay:IsKeyDown(Enum.KeyCode.LeftShift) or ay:IsKeyDown(Enum.KeyCode.Q) then
								a_ = a_ - _vn(0, 1, 0)
							end
							local ba = _tn(aQ("ADFlySpeed", 60)) or 60
							if a_.Magnitude > 0 then
								a8.CFrame = a8.CFrame + a_.Unit * ba * dt
							end
							a8.AssemblyLinearVelocity = _V3.zero
						end
						if ay then
							if ay.JumpRequest then
								M4.Movement.JumpConn = aU(
									ay.JumpRequest:Connect(function()
										if S.Unloaded then
											return
										end
										if not aQ("ADInfiniteJump", _F) then
											return
										end
										if ay:GetFocusedTextBox() then
											return
										end
										local a8 = aZ.getHumanoid()
										if a8 then
											a8:ChangeState(Enum.HumanoidStateType.Jumping)
										end
									end),
									"Move_InfJump"
								)
							end
							if ay.InputBegan then
								M4.Movement.InputBeganConn = aU(
									ay.InputBegan:Connect(function(a8, a9)
										if a9 or S.Unloaded then
											return
										end
										if aQ("FlyEnabled", _F) and not ay:GetFocusedTextBox() then
											M4.Movement.PressedKeys[a8.KeyCode] = _T
										end
									end),
									"Move_InputBegan"
								)
							end
							if ay.InputEnded then
								M4.Movement.InputEndedConn = aU(
									ay.InputEnded:Connect(function(a8)
										M4.Movement.PressedKeys[a8.KeyCode] = nil
									end),
									"Move_InputEnded"
								)
							end
						end
						if aJ and aJ.CharacterAdded then
							aU(
								aJ.CharacterAdded:Connect(function()
									_tkw(0.25)
									if S.Unloaded then
										return
									end
									if aQ("WalkSpeedToggle", _F) then
										a3.applyWalkSpeed(_T, aQ("ADWalkspeedValue", 32))
									end
									if aQ("ADJumpPowerToggle", _F) then
										a3.applyJumpPower(_T, aQ("ADJumpPowerValue", 50))
									end
									if M4.Movement.Freeze then
										a3.setFreeze(_T)
									end
									if M4.Movement.Invisible then
										a3.setInvisible(_T)
									end
									if M4.Movement.HeadTag ~= "" then
										a3.setHeadTag(M4.Movement.HeadTag)
									end
									if M4.Movement.AvatarScale ~= 1 then
										a3.setAvatarSize(M4.Movement.AvatarScale)
									end
									if M4.Movement.BigHead then
										a3.setBigHead(_T)
									end
								end),
								"Move_CharacterAdded"
							)
						end
					end
					do
						local a8 = M4.GameFolder .. "/visited_" .. _ts(game.PlaceId) .. ".json"
						local a9 = M4.GameFolder .. "/rejoin_spot.json"
						local a_ = "https://github.com/everylunchroo/katalyst-archive"
						local function ba()
							local bc = aZ.safeReadJson(a8)
							local bd = os.time()
							local be = {}
							if type(bc) == "table" then
								for id, ts in _pr(bc) do
									local bf = _tn(ts) or 0
									if type(id) == "string" and (bd - bf) < 1800 then
										be[id] = bf
									end
								end
							end
							M4.Server.Visited = be
							return be
						end
						local function bc()
							aZ.safeWriteJson(a8, M4.Server.Visited)
						end
						local function bd(be)
							local bf = aj and aj.Options and aj.Options.ADHopTimerLabel
							if bf and type(bf.SetText) == "function" then
								_pc(bf.SetText, bf, _ts(be))
							end
						end
						local function be(bf)
							if game and type(game.HttpGet) == "function" then
								local ok, bg = _pc(game.HttpGet, game, bf)
								if ok and type(bg) == "string" and bg ~= "" then
									return bg
								end
							end
							local bg = aZ.getRequestFn()
							if bg then
								local bh, bi = _pc(bg, { Url = bf, Method = "GET" })
								if bh and type(bi) == "table" and type(bi.Body) == "string" and bi.Body ~= "" then
									return bi.Body
								end
							end
							return nil
						end
						function a4.saveSpot()
							local bf = aZ.getRoot()
							if not bf then
								return _F
							end
							local bg = { bf.CFrame:GetComponents() }
							return aZ.safeWriteJson(a9, { place = game.PlaceId, at = os.time(), cf = bg })
						end
						function a4.restoreSavedSpotIfRecent()
							local bf = aZ.safeReadJson(a9)
							if type(bf) ~= "table" then
								return _F
							end
							if _tn(bf.place) ~= game.PlaceId then
								return _F
							end
							local bg = os.time() - (_tn(bf.at) or 0)
							if bg < 0 or bg > 180 then
								aZ.safeDeleteFile(a9)
								return _F
							end
							local cf = bf.cf
							if type(cf) ~= "table" or #cf ~= 12 then
								aZ.safeDeleteFile(a9)
								return _F
							end
							aZ.safeDeleteFile(a9)
							local bh = _cf(table.unpack(cf, 1, 12))
							_tks(function()
								local bi = os.clock() + 12
								while os.clock() < bi and not S.Unloaded do
									local bj = aZ.getRoot()
									if bj then
										_tkw(0.35)
										a3.teleportToCFrame(bh)
										aR("Server", "Restored previous spot", 2, "Success")
										return
									end
									_tkw(0.25)
								end
							end)
							return _T
						end
						function a4.queueAutoExec()
							local bf = aM("queue_on_teleport") or aM("queueonteleport")
							local bg = aM("AUTOEXEC_CODE")
							if type(bf) == "function" and type(bg) == "string" and bg ~= "" then
								_pc(bf, bg)
								return _T
							end
							return _F
						end
						function a4.teleportToInstance(bf, bg)
							if not az or not aJ then
								aR("Server", "TeleportService unavailable", 3, "Error")
								return _F
							end
							if aQ("ADAutoSaveSpot", _T) then
								a4.saveSpot()
							end
							a4.queueAutoExec()
							local ok, bh = _pc(function()
								az:TeleportToPlaceInstance(_tn(bf) or game.PlaceId, _ts(bg), aJ)
							end)
							if not ok then
								aR("Server", "Teleport failed: " .. _ts(bh), 3, "Error")
							end
							return ok
						end
						function a4.fetchPublicServers(bf, bg)
							if not aA then
								return {}, "HttpService unavailable"
							end
							local bh = (bf == "Desc") and "Desc" or "Asc"
							local bi = _mc(_tn(bg) or 2, 1, 4)
							local bj = ""
							local bk = {}
							for _ = 1, bi do
								local bl = _sf(
									"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100%s",
									game.PlaceId,
									bh,
									bj ~= "" and ("&cursor=" .. _ts(bj)) or ""
								)
								local bm = be(bl)
								if not bm then
									break
								end
								local bn, bo = _pc(aA.JSONDecode, aA, bm)
								if not bn or type(bo) ~= "table" or type(bo.data) ~= "table" then
									break
								end
								for _, bp in _ip(bo.data) do
									if type(bp) == "table" and type(bp.id) == "string" and bp.id ~= _ts(game.JobId) then
										local bq = _tn(bp.playing) or 0
										local br = _tn(bp.maxPlayers) or 100
										if bq < br then
											_tin(bk, bp)
										end
									end
								end
								if type(bo.nextPageCursor) == "string" and bo.nextPageCursor ~= "" then
									bj = bo.nextPageCursor
								else
									break
								end
							end
							local bl = {}
							local bm = {}
							for bn, bo in _ip(bk) do
								local bp = bo.ping and (_ts(_mf(_tn(bo.ping) or 0)) .. " ms") or ""
								local bq =
									_sf("#%d  %d/%d players  %s", bn, _tn(bo.playing) or 0, _tn(bo.maxPlayers) or 0, bp)
								_tin(bl, bq)
								bm[bq] = bo.id
							end
							if #bl == 0 then
								bl = { "No other servers" }
							end
							M4.Server.BrowserList = bk
							M4.Server.BrowserLabels = bl
							M4.Server.BrowserMap = bm
							local bn = aj and aj.Options and aj.Options.ADServerPick
							if bn and type(bn.SetValues) == "function" then
								_pc(bn.SetValues, bn, bl)
							end
							return bk, nil
						end
						function a4.joinSelectedServer()
							local bf = _ts(aQ("ADServerPick", "") or "")
							local bg = M4.Server.BrowserMap[bf]
							if not bg then
								aR("Server", "Pick a server first", 2, "Warning")
								return _F
							end
							aR("Server", "Joining", 2, "Info")
							local ok = a4.teleportToInstance(game.PlaceId, bg)
							if not ok then
								aR("Server", "That server's gone", 3, "Error")
							end
							return ok
						end
						function a4.hopServer(bf)
							if M4.Server.Hopping then
								return _F
							end
							local bg = os.clock()
							if bg - M4.Server.LastHopAt < 5 then
								aR("Server Hop", "Cooldown, skipping.", 2, "Info")
								return _F
							end
							if a1.isTradeOpen() then
								aR("Server Hop", "Trade open, hop cancelled.", 3, "Warning")
								return _F
							end
							M4.Server.LastHopAt = bg
							M4.Server.Hopping = _T
							aR("Server Hop", "Searching for server...", 2, "Info")
							local bh = _ts(bf or aQ("HopTo", "Random"))
							local bi = (bh == "Fullest") and "Desc" or "Asc"
							local bj, bk = a4.fetchPublicServers(bi, 2)
							if not bj or #bj == 0 then
								M4.Server.Hopping = _F
								aR("Server Hop", bk or "No other servers", 3, "Error")
								return _F
							end
							local bl = ba()
							local bm = {}
							for _, bn in _ip(bj) do
								if not bl[bn.id] then
									_tin(bm, bn)
								end
							end
							local bn = (#bm > 0) and bm or bj
							if bh == "Smallest" then
								table.sort(bn, function(a, b)
									return (_tn(a.playing) or 0) < (_tn(b.playing) or 0)
								end)
							elseif bh == "Fullest" then
								table.sort(bn, function(a, b)
									return (_tn(a.playing) or 0) > (_tn(b.playing) or 0)
								end)
							elseif bh == "Lowest Ping" then
								table.sort(bn, function(a, b)
									return (_tn(a.ping) or 9999) < (_tn(b.ping) or 9999)
								end)
							else
								for i = #bn, 2, -1 do
									local j = math.random(1, i)
									bn[i], bn[j] = bn[j], bn[i]
								end
							end
							local bo = _mn(5, #bn)
							bl[_ts(game.JobId)] = os.time()
							for bp = 1, bo do
								if a1.isTradeOpen() then
									M4.Server.Hopping = _F
									aR("Server Hop", "Trade open, hop cancelled.", 3, "Warning")
									return _F
								end
								local bq = bn[bp]
								bl[bq.id] = os.time()
								bc()
								aR("Server Hop", "Teleporting (" .. _ts(bq.playing or 0) .. " players)...", 3, "Info")
								local ok = a4.teleportToInstance(game.PlaceId, bq.id)
								if ok then
									local br = os.clock()
									while os.clock() - br < 8 and not S.Unloaded do
										if _ts(game.JobId) ~= bq.id then
											_tkw(0.5)
										else
											break
										end
									end
									M4.Server.Hopping = _F
									return _T
								else
									aR("Server Hop", _sf("Attempt %d/%d failed, trying next...", bp, bo), 2, "Warning")
								end
							end
							M4.Server.Hopping = _F
							aR("Server Hop", "No other server found", 3, "Error")
							return _F
						end
						function a4.rejoinSameSpot()
							a4.saveSpot()
							aR("Server", "Rejoining same spot...", 2, "Info")
							return a4.teleportToInstance(game.PlaceId, game.JobId)
						end
						function a4.joinServerLink(bf)
							local bg = _ts(bf or "")
							local bh = bg:match("gameInstanceId=([%x%-]+)")
							if not bh then
								bh = bg:match("^%s*(%x+%-%x+%-%x+%-%x+%-%x+)%s*$")
							end
							if not bh then
								aR("Server", "That isn't a server link", 3, "Error")
								return _F
							end
							local bi = _tn(bg:match("placeId=(%d+)")) or game.PlaceId
							return a4.teleportToInstance(bi, bh)
						end
						function a4.copyJobId()
							return aZ.copyToClipboard(game.JobId, "Server", "Job ID copied")
						end
						function a4.copyServerLink()
							local bf = _sf(
								"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
								game.PlaceId,
								_ts(game.JobId)
							)
							return aZ.copyToClipboard(bf, "Server", "Server link copied")
						end
						function a4.copyDiscordInvite()
							return aZ.copyToClipboard(a_, "Discord", "Copied " .. a_)
						end
						function a4.step()
							if S.Unloaded then
								return
							end
							local bf = aN()
							local bg = os.clock()
							if bg - (M4.Server.LastTimerTick or 0) >= 2 then
								_pc(function()
									bf.ADH_Heartbeat = { t = bg, job = game.JobId }
								end)
								M4.Server.HeartbeatActive = _T
							end
							if aQ("ADHopTimer", _F) then
								if M4.Server.HopTimerRemaining <= 0 then
									M4.Server.HopTimerRemaining = (_tn(aQ("ADHopDelay", 30)) or 30) * 60
									M4.Server.LastTimerTick = bg
								end
								if bg - M4.Server.LastTimerTick >= 1 then
									local bh = bg - M4.Server.LastTimerTick
									M4.Server.LastTimerTick = bg
									M4.Server.HopTimerRemaining = _mx(0, M4.Server.HopTimerRemaining - bh)
									local bi = _mf(M4.Server.HopTimerRemaining)
									bd(_sf("Hopping in %dm %02ds", _mf(bi / 60), bi % 60))
									if bi <= 0 then
										M4.Server.HopTimerRemaining = (_tn(aQ("ADHopDelay", 30)) or 30) * 60
										_tks(function()
											a4.hopServer(aQ("HopTo", "Random"))
										end)
									end
								end
							else
								if M4.Server.HopTimerRemaining ~= 0 then
									M4.Server.HopTimerRemaining = 0
									bd("Timer is off")
								end
							end
						end
						if az and az.TeleportInitFailed then
							aU(
								az.TeleportInitFailed:Connect(function(_, bf, bg)
									if S.Unloaded then
										return
									end
									M4.Server.Hopping = _F
									aR(
										"Teleport Failed",
										_ts(bf and bf.Name or "Error") .. ": " .. _ts(bg or ""),
										4,
										"Error"
									)
								end),
								"Server_TeleportFailed"
							)
						end
						a4.restoreSavedSpotIfRecent()
					end
					do
						function a5.syncRedeemedCodes()
							local dc = aZ.getDataController()
							if dc and type(dc.RedeemedCodes) == "function" then
								local ok, a8 = _pc(dc.RedeemedCodes)
								if ok and type(a8) == "table" then
									for k, v in _pr(a8) do
										if v == _T then
											M4.Codes.Redeemed[_ts(k)] = _T
										elseif type(v) == "string" then
											M4.Codes.Redeemed[v] = _T
										end
									end
								end
							end
						end
						function a5.discoverCodes()
							local a8 = {}
							local a9 = {}
							if av then
								for _, a_ in _ip({ "MonetConfig", "Codes", "CodeContents", "CodesConfig" }) do
									local ba = av:FindFirstChild(a_, _T)
									if ba and ba:IsA("ModuleScript") then
										local bc = aZ.requireModuleSafe(ba)
										if type(bc) == "table" then
											local bd = type(bc.Codes) == "table" and bc.Codes or bc
											for k, v in _pr(bd) do
												local be = type(k) == "string" and k
													or (type(v) == "string" and v or nil)
												if be and be ~= "" and not a9[be] then
													a9[be] = _T
													_tin(a8, be)
												end
											end
										end
									end
								end
							end
							if not a9["30KCCU"] then
								_tin(a8, "30KCCU")
							end
							return a8
						end
						function a5.redeemSingle(a8)
							local a9 = _ts(a8 or ""):match("^%s*(.-)%s*$") or ""
							if a9 == "" then
								return _F
							end
							local ok = _F
							for _, a_ in _ip({ "CodeService", "CodesService", "Codes" }) do
								for _, ba in _ip({ "Redeem", "RedeemCode", "ClaimCode" }) do
									if aZ.getServiceSignal(a_, ba) then
										local bc = aZ.fireService(a_, ba, a9)
										if bc then
											ok = _T
											M4.Codes.Redeemed[a9] = _T
											break
										end
									end
								end
								if ok then
									break
								end
							end
							return ok
						end
						function a5.redeemAll(a8)
							if M4.Codes.Running then
								return 0
							end
							M4.Codes.Running = _T
							a5.syncRedeemedCodes()
							local a9 = a5.discoverCodes()
							local a_ = {}
							for _, ba in _ip(a9) do
								if not M4.Codes.Redeemed[ba] then
									_tin(a_, ba)
								end
							end
							if #a_ == 0 then
								M4.Codes.Running = _F
								if not a8 then
									aR("Codes", "All codes already redeemed.", 3, "Info")
								end
								return 0
							end
							local ba = 0
							for _, bc in _ip(a_) do
								if S.Unloaded then
									break
								end
								if a5.redeemSingle(bc) then
									ba += 1
								end
								_tkw(0.35)
							end
							M4.Codes.Running = _F
							if not a8 then
								aR("Codes", _sf("Attempted %d code(s).", ba), 3, "Success")
							end
							return ba
						end
						function a5.step()
							if S.Unloaded or not aQ("ADAutoRedeemCodes", _F) then
								return
							end
							local a8 = _mx(60, _tn(aQ("ADCodesDelay", 300)) or 300)
							local a9 = os.clock()
							if a9 - M4.Codes.LastAutoAt >= a8 then
								M4.Codes.LastAutoAt = a9
								_tks(function()
									a5.redeemAll(_T)
								end)
							end
						end
						function a6.pulseAntiAFK()
							if not aB then
								return _F
							end
							return aO("AntiAfkPulse", function()
								aB:CaptureController()
								aB:ClickButton2(_v2(0, 0))
							end)
						end
						function a6.installAntiKick(a8)
							am.AntiKick = a8 == _T
							if not am.AntiKick then
								if M4.Protect.AntiKickInstalled and M4.Protect.OrigNamecall then
									local a9 = aM("hookmetamethod")
									if type(a9) == "function" then
										_pc(a9, game, "__namecall", M4.Protect.OrigNamecall)
									end
									M4.Protect.AntiKickInstalled = _F
								end
								return _T
							end
							if M4.Protect.AntiKickInstalled then
								return _T
							end
							local a9 = aM("hookmetamethod")
							local a_ = aM("getnamecallmethod")
							local ba = aM("checkcaller")
							if type(a9) ~= "function" or type(a_) ~= "function" then
								am.AntiKick = _F
								aR("Anti Kick", "Your executor can't block kicks", 3, "Error")
								return _F
							end
							local bc = nil
							local bd, be = _pc(a9, game, "__namecall", function(self, ...)
								if am.AntiKick and not S.Unloaded and self == aJ then
									local bf = type(ba) == "function" and ba()
									if not bf then
										local m = _ts(a_()):lower()
										if m == "kick" then
											M4.Protect.BlockedKicks += 1
											return nil
										end
									end
								end
								return bc(self, ...)
							end)
							if bd and type(be) == "function" then
								bc = be
								M4.Protect.OrigNamecall = be
								M4.Protect.AntiKickInstalled = _T
								aR("Anti Kick", "Local kick hook active", 2, "Success")
								return _T
							end
							am.AntiKick = _F
							aR("Anti Kick", "Your executor can't block kicks", 3, "Error")
							return _F
						end
						function a6.restoreChat()
							if aH then
								_pc(aH.SetCoreGuiEnabled, aH, Enum.CoreGuiType.Chat, _T)
							end
							if aG then
								local a8 = aG:FindFirstChildOfClass("ChatWindowConfiguration")
								if a8 then
									a8.Enabled = _T
								end
								local a9 = aG:FindFirstChildOfClass("ChatInputBarConfiguration")
								if a9 then
									a9.Enabled = _T
								end
							end
							aR("Chat", "Chat visibility restored", 2, "Info")
						end
						if aJ and aJ.Idled and not M4.Protect.IdledHooked then
							M4.Protect.IdledHooked = _T
							aU(
								aJ.Idled:Connect(function()
									if S.Unloaded or not aQ("ADAntiAfk", _F) then
										return
									end
									a6.pulseAntiAFK()
								end),
								"Protect_Idled"
							)
						end
						if aJ and aJ.Chatted and not M4.Protect.ChattedHooked then
							M4.Protect.ChattedHooked = _T
							aU(
								aJ.Chatted:Connect(function(a8)
									if S.Unloaded then
										return
									end
									if type(a8) == "string" and a8:lower() == "/zh_rejoin" then
										_tks(a4.rejoinSameSpot)
									end
								end),
								"Protect_Chatted"
							)
						end
						if aD and aD.ErrorMessageChanged and not M4.Protect.GuiErrorHooked then
							M4.Protect.GuiErrorHooked = _T
							aU(
								aD.ErrorMessageChanged:Connect(function(a8)
									if S.Unloaded then
										return
									end
									if type(a8) == "string" and a8 ~= "" then
										warn("[KatalystHub:" .. _ts(ap) .. "] GuiService error: " .. a8)
										if aQ("ADAutoReconnect", _F) then
											_tkd(2.5, function()
												if not S.Unloaded then
													a4.hopServer(aQ("HopTo", "Random"))
												end
											end)
										end
									end
								end),
								"Protect_GuiError"
							)
						end
						local function a8(a9)
							if not a9 or not a9.Parent then
								return
							end
							if
								a9:IsA("ParticleEmitter")
								or a9:IsA("Trail")
								or a9:IsA("Beam")
								or a9:IsA("Sparkles")
								or a9:IsA("Smoke")
								or a9:IsA("Fire")
							then
								if M4.Perf.SavedInstances[a9] == nil then
									M4.Perf.SavedInstances[a9] = { prop = "Enabled", val = a9.Enabled }
								end
								a9.Enabled = _F
							elseif a9:IsA("PointLight") or a9:IsA("SpotLight") or a9:IsA("SurfaceLight") then
								if M4.Perf.SavedInstances[a9] == nil then
									M4.Perf.SavedInstances[a9] = { prop = "Enabled", val = a9.Enabled }
								end
								a9.Enabled = _F
							elseif a9:IsA("BasePart") then
								if M4.Perf.SavedInstances[a9] == nil then
									M4.Perf.SavedInstances[a9] =
										{ prop = "LocalTransparencyModifier", val = a9.LocalTransparencyModifier }
								end
								a9.LocalTransparencyModifier = 1
							elseif a9:IsA("SurfaceGui") or a9:IsA("BillboardGui") then
								if M4.Perf.SavedInstances[a9] == nil then
									M4.Perf.SavedInstances[a9] = { prop = "Enabled", val = a9.Enabled }
								end
								a9.Enabled = _F
							end
						end
						local a9 = { ["Palm Tree"] = _T, ["Mountain"] = _T, ["Rock 1"] = _T, ["Grass"] = _T }
						function a7.applyExtendedFPSBoost(a_)
							local ba = a_ == _T
							am.FPSBoost = ba
							M4.Perf.ExtendedFpsActive = ba
							if type(ai.applyFPSBoost) == "function" then
								_pc(ai.applyFPSBoost, ba)
							else
								aZ.fireService("SettingsService", "SetSetting", "Performance", ba)
							end
							local ws = aK()
							if ba then
								if ax then
									if M4.Perf.SavedLighting.GlobalShadows == nil then
										M4.Perf.SavedLighting.GlobalShadows = ax.GlobalShadows
									end
									ax.GlobalShadows = _F
									for _, bc in _ip(ax:GetDescendants()) do
										if
											bc:IsA("BloomEffect")
											or bc:IsA("BlurEffect")
											or bc:IsA("SunRaysEffect")
											or bc:IsA("DepthOfFieldEffect")
											or bc:IsA("ColorCorrectionEffect")
										then
											if M4.Perf.SavedInstances[bc] == nil then
												M4.Perf.SavedInstances[bc] = { prop = "Enabled", val = bc.Enabled }
											end
											bc.Enabled = _F
										end
									end
								end
								if ws then
									local bc = ws:FindFirstChildOfClass("Terrain")
									if bc then
										if M4.Perf.SavedTerrain.WaterWaveSpeed == nil then
											M4.Perf.SavedTerrain.WaterWaveSpeed = bc.WaterWaveSpeed
											M4.Perf.SavedTerrain.WaterWaveSize = bc.WaterWaveSize
											M4.Perf.SavedTerrain.WaterReflectance = bc.WaterReflectance
										end
										bc.WaterWaveSpeed = 0
										bc.WaterWaveSize = 0
										bc.WaterReflectance = 0
									end
									local lb = ws:FindFirstChild("Leaderboards")
									if lb then
										for _, d in _ip(lb:GetDescendants()) do
											a8(d)
										end
									end
									local bd = aZ.findMyPlot()
									local be = ws:FindFirstChild("Plots")
									local bf = (be and be:FindFirstChild("Claimed")) or be
									if bf then
										for _, bg in _ip(bf:GetChildren()) do
											if bg ~= bd then
												for _, d in _ip(bg:GetDescendants()) do
													a8(d)
												end
											end
										end
									end
									for _, bg in _ip(ws:GetDescendants()) do
										if (bg:IsA("Model") or bg:IsA("MeshPart")) and a9[bg.Name] then
											if bg:IsA("BasePart") then
												a8(bg)
											else
												for _, d in _ip(bg:GetDescendants()) do
													a8(d)
												end
											end
										elseif
											bg:IsA("ParticleEmitter")
											or bg:IsA("Trail")
											or bg:IsA("Beam")
											or bg:IsA("Sparkles")
										then
											a8(bg)
										end
									end
									aV("Perf_DescendantAdded")
									if ws.DescendantAdded then
										M4.Perf.DescendantConn = aU(
											ws.DescendantAdded:Connect(function(bg)
												if S.Unloaded or not M4.Perf.ExtendedFpsActive then
													return
												end
												if
													bg:IsA("ParticleEmitter")
													or bg:IsA("Trail")
													or bg:IsA("Beam")
													or bg:IsA("Sparkles")
													or bg:IsA("PointLight")
												then
													a8(bg)
												end
											end),
											"Perf_DescendantAdded"
										)
									end
								end
								aR(
									"FPS Boost",
									"FPS Boost ON: leaderboards/statues/tower/other bases hidden + shadows/particles/textures off.",
									3,
									"Success"
								)
							else
								aV("Perf_DescendantAdded")
								M4.Perf.DescendantConn = nil
								for bc, bd in _pr(M4.Perf.SavedInstances) do
									if bc and bc.Parent then
										_pc(function()
											bc[bd.prop] = bd.val
										end)
									end
								end
								table.clear(M4.Perf.SavedInstances)
								if ax and M4.Perf.SavedLighting.GlobalShadows ~= nil then
									ax.GlobalShadows = M4.Perf.SavedLighting.GlobalShadows
									table.clear(M4.Perf.SavedLighting)
								end
								if ws then
									local bc = ws:FindFirstChildOfClass("Terrain")
									if bc and M4.Perf.SavedTerrain.WaterWaveSpeed ~= nil then
										bc.WaterWaveSpeed = M4.Perf.SavedTerrain.WaterWaveSpeed
										bc.WaterWaveSize = M4.Perf.SavedTerrain.WaterWaveSize
										bc.WaterReflectance = M4.Perf.SavedTerrain.WaterReflectance
										table.clear(M4.Perf.SavedTerrain)
									end
								end
							end
						end
						function a7.renderStep(dt)
							if S.Unloaded then
								return
							end
							M4.Perf.Frames += 1
							M4.Perf.FrameWindow += dt
							if M4.Perf.FrameWindow >= 0.5 then
								M4.Perf.CurrentFPS = _mf(M4.Perf.Frames / M4.Perf.FrameWindow + 0.5)
								M4.Perf.Frames = 0
								M4.Perf.FrameWindow = 0
							end
						end
						function a7.step()
							if S.Unloaded then
								return
							end
							local a_ = os.clock()
							if aQ("ADAntiAfk", _F) and (a_ - M4.Protect.LastAfkPulseAt >= 115) then
								M4.Protect.LastAfkPulseAt = a_
								a6.pulseAntiAFK()
							end
							if a_ - M4.Perf.LastPingAt >= 2 then
								M4.Perf.LastPingAt = a_
								if aE then
									local ba, bc = _pc(function()
										return aE.Network.ServerStatsItem["Data Ping"]:GetValue()
									end)
									if ba and type(bc) == "number" then
										M4.Perf.CurrentPing = _mf(bc)
									end
								end
							end
							if a_ - M4.Perf.LastLabelAt >= 1 then
								M4.Perf.LastLabelAt = a_
								local ba = aj and aj.Options and aj.Options.ADPerfLabel
								if ba and type(ba.SetText) == "function" then
									_pc(
										ba.SetText,
										ba,
										_sf(
											"FPS: %d | Ping: %d ms | Blocked Kicks: %d",
											M4.Perf.CurrentFPS,
											M4.Perf.CurrentPing,
											M4.Protect.BlockedKicks
										)
									)
								end
							end
						end
					end
					do
						if aq and type(aq.AddGroupbox) == "function" then
							local a8 = aq:AddGroupbox("Trade Filters & Chat", "filter")
							if a8 then
								if aS("ADTradeMinMoney") then
									a8:AddInput("ADTradeMinMoney", {
										Text = "Min Partner Money",
										Description = "Only request players at or above this money (e.g. 1b)",
										Default = am.ADTradeMinMoney,
										Placeholder = "e.g. 1b",
										Callback = function(a9)
											a1.setMinMoneyThreshold(a9)
										end,
									})
								end
								if aS("ADTradeMinItems") then
									a8:AddSlider("ADTradeMinItems", {
										Text = "Min Partner Items",
										Default = am.ADTradeMinItems,
										Min = 1,
										Max = 12,
										Decimals = 0,
										Callback = function(a9)
											am.ADTradeMinItems = _mf(_tn(a9) or 1)
										end,
									})
								end
								if aS("AutoTradeChat") then
									a8:AddToggle("AutoTradeChat", {
										Text = "Auto Send Trade Chat",
										Description = "Automatically sends your Trade Chat Message when a trade opens",
										Default = am.AutoTradeChat,
										Callback = function(a9)
											am.AutoTradeChat = a9 == _T
										end,
									})
								end
								if aS("ADTradeHop") then
									a8:AddToggle("ADTradeHop", {
										Text = "Hop When No Targets",
										Description = "Server hops when all eligible trade targets are on cooldown",
										Default = am.ADTradeHop,
										Callback = function(a9)
											am.ADTradeHop = a9 == _T
										end,
									})
								end
								a8:AddButtonRow({
									Text = "Send Trade Chat",
									Func = function()
										a1.sendTradeChat()
									end,
								}, {
									Text = "Scan Candidates",
									Func = function()
										local a9 = a1.getCandidates()
										aR("Trade", _sf("Found %d eligible trade candidate(s)", #a9), 3, "Info")
									end,
								})
								a8:AddButton({
									Text = "Emergency Stop Trade",
									Func = function()
										a1.stopAndCancel()
									end,
								})
							end
							local a9 = aq:AddGroupbox("Trade Webhook & Stats", "bell")
							if a9 then
								if aS("ADTradeWebhookUrl") then
									a9:AddInput("ADTradeWebhookUrl", {
										Text = "Trade Webhook URL",
										Description = "Discord webhook for trade open/close/timeout events",
										Default = am.ADTradeWebhookUrl,
										Placeholder = "https://discord.com/api/webhooks/...",
										Callback = function(a_)
											am.ADTradeWebhookUrl = _ts(a_ or "")
										end,
									})
								end
								if aS("ADTradeWebhookEnabled") then
									a9:AddToggle("ADTradeWebhookEnabled", {
										Text = "Enable Trade Webhooks",
										Default = am.ADTradeWebhookEnabled,
										Callback = function(a_)
											am.ADTradeWebhookEnabled = a_ == _T
										end,
									})
								end
								if aS("ADTradeStatsLabel") then
									a9:AddLabel(
										"ADTradeStatsLabel",
										{ Text = "Requests Sent: 0 | Opened: 0 | Status: Idle" }
									)
								end
								a9:AddButton({
									Text = "Test Trade Webhook",
									Func = function()
										local a_ = _ts(aQ("ADTradeWebhookUrl", "") or "")
										local ba = a0.buildEmbed(
											"Webhook Test",
											"Anime Dice Trade Webhook is connected.",
											5763719
										)
										_tks(function()
											local ok, bc = a0.send(a_, { embeds = { ba } }, "TestTradeWebhook")
											if ok then
												aR("Webhook", "Test message sent!", 2, "Success")
											else
												aR("Webhook", bc or "Send failed", 3, "Error")
											end
										end)
									end,
								})
							end
						end
						if ar and type(ar.AddGroupbox) == "function" then
							local a8 = ar:AddGroupbox("ESP & Overlays", "eye")
							if a8 then
								if aS("ADPlayerESP") then
									a8:AddToggle("ADPlayerESP", {
										Text = "Player ESP",
										Description = "Highlights players with name, distance, and money",
										Default = am.ADPlayerESP,
										Callback = function(a9)
											am.ADPlayerESP = a9 == _T
											a2.refreshPlayers()
										end,
									})
								end
								if aS("ADPlotESP") then
									a8:AddToggle("ADPlotESP", {
										Text = "Plot ESP",
										Description = "Highlights claimed plots and owners",
										Default = am.ADPlotESP,
										Callback = function(a9)
											am.ADPlotESP = a9 == _T
											a2.refreshPlots()
										end,
									})
								end
								if aS("ADESPShowDistance") then
									a8:AddToggle("ADESPShowDistance", {
										Text = "Show Distance",
										Default = am.ADESPShowDistance,
										Callback = function(a9)
											am.ADESPShowDistance = a9 == _T
										end,
									})
								end
								if aS("ADESPMaxDistance") then
									a8:AddSlider("ADESPMaxDistance", {
										Text = "ESP Max Distance",
										Default = am.ADESPMaxDistance,
										Min = 100,
										Max = 2500,
										Decimals = 0,
										Suffix = " m",
										Callback = function(a9)
											am.ADESPMaxDistance = _tn(a9) or 800
										end,
									})
								end
							end
							local a9 = ar:AddGroupbox("Extra Movement & Character", "user")
							if a9 then
								if aS("ADJumpPowerToggle") then
									a9:AddToggle("ADJumpPowerToggle", {
										Text = "Custom JumpPower",
										Default = am.ADJumpPowerToggle,
										Callback = function(a_)
											a3.applyJumpPower(a_, aQ("ADJumpPowerValue", 50))
										end,
									})
								end
								if aS("ADJumpPowerValue") then
									a9:AddSlider("ADJumpPowerValue", {
										Text = "JumpPower",
										Default = am.ADJumpPowerValue,
										Min = 20,
										Max = 250,
										Decimals = 0,
										Callback = function(a_)
											am.ADJumpPowerValue = _tn(a_) or 50
											if aQ("ADJumpPowerToggle", _F) then
												a3.applyJumpPower(_T, am.ADJumpPowerValue)
											end
										end,
									})
								end
								if aS("ADInfiniteJump") then
									a9:AddToggle("ADInfiniteJump", {
										Text = "Infinite Jump",
										Default = am.ADInfiniteJump,
										Callback = function(a_)
											am.ADInfiniteJump = a_ == _T
										end,
									})
								end
								if aS("ADTPPlayerQuery") then
									a9:AddInput("ADTPPlayerQuery", {
										Text = "Player Name / Prefix",
										Default = am.ADTPPlayerQuery,
										Placeholder = "Username or DisplayName...",
										Callback = function(a_)
											am.ADTPPlayerQuery = _ts(a_ or "")
										end,
									})
								end
								a9:AddButton({
									Text = "Teleport To Player",
									Func = function()
										a3.teleportToPlayer(aQ("ADTPPlayerQuery", ""))
									end,
								})
								if aS("ADFreezePlayer") then
									a9:AddToggle("ADFreezePlayer", {
										Text = "Freeze Character",
										Default = am.ADFreezePlayer,
										Callback = function(a_)
											a3.setFreeze(a_)
										end,
									})
								end
								if aS("ADSpinPlayer") then
									a9:AddToggle("ADSpinPlayer", {
										Text = "Spin Character",
										Default = am.ADSpinPlayer,
										Callback = function(a_)
											a3.setSpin(a_, aQ("ADSpinSpeed", 8))
										end,
									})
								end
								if aS("ADSitPlayer") then
									a9:AddToggle("ADSitPlayer", {
										Text = "Force Sit",
										Default = am.ADSitPlayer,
										Callback = function(a_)
											a3.setSit(a_)
										end,
									})
								end
								if aS("ADRagdollPlayer") then
									a9:AddToggle("ADRagdollPlayer", {
										Text = "Ragdoll (PlatformStand)",
										Default = am.ADRagdollPlayer,
										Callback = function(a_)
											a3.setRagdoll(a_)
										end,
									})
								end
								if aS("ADInvisiblePlayer") then
									a9:AddToggle("ADInvisiblePlayer", {
										Text = "Local Invisible",
										Default = am.ADInvisiblePlayer,
										Callback = function(a_)
											a3.setInvisible(a_)
										end,
									})
								end
								if aS("ADBigHeadPlayer") then
									a9:AddToggle("ADBigHeadPlayer", {
										Text = "Big Head (R15)",
										Default = am.ADBigHeadPlayer,
										Callback = function(a_)
											a3.setBigHead(a_)
										end,
									})
								end
								if aS("ADAvatarScale") then
									a9:AddSlider("ADAvatarScale", {
										Text = "Avatar Scale (R15)",
										Default = am.ADAvatarScale,
										Min = 0.3,
										Max = 5,
										Decimals = 1,
										Callback = function(a_)
											am.ADAvatarScale = _tn(a_) or 1
										end,
									})
								end
								if aS("ADHeadTagText") then
									a9:AddInput("ADHeadTagText", {
										Text = "Head Tag",
										Description = "Tag text over head",
										Default = am.ADHeadTagText,
										Placeholder = "Leave blank to clear",
										Callback = function(a_)
											a3.setHeadTag(a_)
										end,
									})
								end
								a9:AddButtonRow({
									Text = "Apply Scale",
									Func = function()
										a3.setAvatarSize(aQ("ADAvatarScale", 1))
									end,
								}, {
									Text = "Launch Up",
									Func = function()
										a3.launch()
									end,
								})
							end
							local a_ = ar:AddGroupbox("Server Browser & Links", "server")
							if a_ then
								if aS("ADServerPick") then
									a_:AddDropdown("ADServerPick", {
										Text = "Public Servers",
										Values = M4.Server.BrowserLabels,
										Default = "No other servers",
										Callback = function(ba)
											am.ADServerPick = _ts(ba or "")
										end,
									})
								end
								a_:AddButtonRow({
									Text = "Refresh List (show counts)",
									Func = function()
										_tks(function()
											local ba = a4.fetchPublicServers("Desc", 2)
											aR("Server Browser", _sf("Loaded %d server(s)", #ba), 2, "Info")
										end)
									end,
								}, {
									Text = "Join Server",
									Func = function()
										a4.joinSelectedServer()
									end,
								})
								if aS("ADHopTimer") then
									a_:AddToggle("ADHopTimer", {
										Text = "Auto Hop Timer",
										Description = "Hops servers when the time's up",
										Default = am.ADHopTimer,
										Callback = function(ba)
											am.ADHopTimer = ba == _T
											if ba then
												M4.Server.HopTimerRemaining = (_tn(aQ("ADHopDelay", 30)) or 30) * 60
												M4.Server.LastTimerTick = os.clock()
											end
										end,
									})
								end
								if aS("ADHopDelay") then
									a_:AddSlider("ADHopDelay", {
										Text = "Hop Timer (min)",
										Default = am.ADHopDelay,
										Min = 1,
										Max = 120,
										Decimals = 0,
										Suffix = " m",
										Callback = function(ba)
											am.ADHopDelay = _tn(ba) or 30
											if aQ("ADHopTimer", _F) then
												M4.Server.HopTimerRemaining = am.ADHopDelay * 60
											end
										end,
									})
								end
								if aS("ADHopTimerLabel") then
									a_:AddLabel("ADHopTimerLabel", { Text = "Timer is off" })
								end
								if aS("ADAutoSaveSpot") then
									a_:AddToggle("ADAutoSaveSpot", {
										Text = "Save Spot on Rejoin/Hop",
										Default = am.ADAutoSaveSpot,
										Callback = function(ba)
											am.ADAutoSaveSpot = ba == _T
										end,
									})
								end
								if aS("ADAutoReconnect") then
									a_:AddToggle("ADAutoReconnect", {
										Text = "Auto Hop on Disconnect Error",
										Default = am.ADAutoReconnect,
										Callback = function(ba)
											am.ADAutoReconnect = ba == _T
										end,
									})
								end
								if aS("ADServerLinkInput") then
									a_:AddInput("ADServerLinkInput", {
										Text = "Server Link / Job ID",
										Default = am.ADServerLinkInput,
										Placeholder = "Paste roblox link or Job ID",
										Callback = function(ba)
											am.ADServerLinkInput = _ts(ba or "")
										end,
									})
								end
								a_:AddButtonRow({
									Text = "Join Link / ID",
									Func = function()
										a4.joinServerLink(aQ("ADServerLinkInput", ""))
									end,
								}, {
									Text = "Copy Job ID",
									Func = function()
										a4.copyJobId()
									end,
								})
								a_:AddButtonRow({
									Text = "Copy Server Link",
									Func = function()
										a4.copyServerLink()
									end,
								}, {
									Text = "Copy Discord",
									Func = function()
										a4.copyDiscordInvite()
									end,
								})
							end
							local ba = ar:AddGroupbox("Codes, Protection & Telemetry", "shield")
							if ba then
								if aS("ADAutoRedeemCodes") then
									ba:AddToggle("ADAutoRedeemCodes", {
										Text = "Auto Redeem Codes",
										Default = am.ADAutoRedeemCodes,
										Callback = function(bc)
											am.ADAutoRedeemCodes = bc == _T
											if bc then
												M4.Codes.LastAutoAt = os.clock()
												_tks(function()
													a5.redeemAll(_F)
												end)
											end
										end,
									})
								end
								if aS("ADCodesDelay") then
									ba:AddSlider("ADCodesDelay", {
										Text = "Code Check Delay (s)",
										Default = am.ADCodesDelay,
										Min = 60,
										Max = 900,
										Decimals = 0,
										Suffix = " s",
										Callback = function(bc)
											am.ADCodesDelay = _mx(60, _tn(bc) or 300)
										end,
									})
								end
								if aS("ADManualCode") then
									ba:AddInput("ADManualCode", {
										Text = "Redeem Single Code",
										Default = am.ADManualCode,
										Placeholder = "Enter code...",
										Callback = function(bc)
											am.ADManualCode = _ts(bc or "")
										end,
									})
								end
								ba:AddButtonRow({
									Text = "Redeem Code",
									Func = function()
										local c = aQ("ADManualCode", "")
										if a5.redeemSingle(c) then
											aR("Codes", "Submitted code: " .. _ts(c), 2, "Success")
										else
											aR("Codes", "Code remote unavailable or blank", 3, "Warning")
										end
									end,
								}, {
									Text = "Redeem All Codes",
									Func = function()
										_tks(function()
											a5.redeemAll(_F)
										end)
									end,
								})
								if aS("AntiKick") then
									ba:AddToggle("AntiKick", {
										Text = "Anti Kick",
										Description = "Blocks kicks the game does on your side",
										Default = am.AntiKick,
										Callback = function(bc)
											a6.installAntiKick(bc)
										end,
									})
								end
								if aS("ADRollAlerts") then
									ba:AddToggle("ADRollAlerts", {
										Text = "Roll Alerts Webhook",
										Default = am.ADRollAlerts,
										Callback = function(bc)
											am.ADRollAlerts = bc == _T
										end,
									})
								end
								if aS("ADStatReports") then
									ba:AddToggle("ADStatReports", {
										Text = "Periodic Stat Reports",
										Default = am.ADStatReports,
										Callback = function(bc)
											am.ADStatReports = bc == _T
											if bc then
												M4.Webhooks.LastStatReportAt = os.clock()
											end
										end,
									})
								end
								if aS("ADStatReportDelay") then
									ba:AddSlider("ADStatReportDelay", {
										Text = "Stat Report Delay (s)",
										Description = "Seconds between stat posts",
										Default = am.ADStatReportDelay,
										Min = 30,
										Max = 1800,
										Decimals = 0,
										Suffix = " s",
										Callback = function(bc)
											am.ADStatReportDelay = _mx(30, _tn(bc) or 300)
										end,
									})
								end
								if aS("ADTowerWebhookUrl") then
									ba:AddInput("ADTowerWebhookUrl", {
										Text = "Tower / Fallback Webhook",
										Description = "Your tower webhook link",
										Default = am.ADTowerWebhookUrl,
										Placeholder = "https://discord.com/api/webhooks/...",
										Callback = function(bc)
											am.ADTowerWebhookUrl = _ts(bc or "")
										end,
									})
								end
								if aS("ADPerfLabel") then
									ba:AddLabel("ADPerfLabel", { Text = "FPS: 60 | Ping: 0 ms | Blocked Kicks: 0" })
								end
								ba:AddButtonRow({
									Text = "Extended FPS Boost",
									Func = function()
										a7.applyExtendedFPSBoost(not M4.Perf.ExtendedFpsActive)
									end,
								}, {
									Text = "Open / Restore Chat",
									Func = function()
										a6.restoreChat()
									end,
								})
								ba:AddButton({
									Text = "Unload Katalyst",
									Func = function()
										if aj and type(aj.Unload) == "function" then
											aj:Unload()
										end
									end,
								})
							end
						end
					end
					do
						as.Helpers = aZ
						as.Trade = a1
						as.ESP = a2
						as.Movement = a3
						as.Server = a4
						as.Codes = a5
						as.Webhooks = a0
						as.Protect = a6
						as.Perf = a7
						as.IsTradeOpen = a1.isTradeOpen
						as.SendTradeChat = a1.sendTradeChat
						as.StopAndCancelTrade = a1.stopAndCancel
						as.SetTradeMinMoney = a1.setMinMoneyThreshold
						as.EspPlayer = a2.espPlayer
						as.UnespTarget = a2.unespTarget
						as.ClearAllESP = a2.clearAll
						as.TeleportToPlayer = a3.teleportToPlayer
						as.GlideToPosition = a3.glideToPosition
						as.CancelGlide = a3.cancelGlide
						as.SetFreeze = a3.setFreeze
						as.SetInvisible = a3.setInvisible
						as.SetHeadTag = a3.setHeadTag
						as.FetchPublicServers = a4.fetchPublicServers
						as.HopServer = a4.hopServer
						as.RejoinSameSpot = a4.rejoinSameSpot
						as.JoinServerLink = a4.joinServerLink
						as.CopyJobId = a4.copyJobId
						as.CopyServerLink = a4.copyServerLink
						as.RedeemCode = a5.redeemSingle
						as.RedeemAllCodes = a5.redeemAll
						as.SendWebhook = a0.send
						as.SendTradeWebhook = a0.sendTradeEvent
						as.SendTowerWebhook = a0.sendTowerEvent
						as.SendRollAlert = a0.sendRollAlert
						as.ApplyExtendedFPSBoost = a7.applyExtendedFPSBoost
						as.InstallAntiKick = a6.installAntiKick
						as.PulseAntiAFK = a6.pulseAntiAFK
						aW("Mod04_Trade", a1.step)
						aW("Mod04_ESP", a2.step)
						aW("Mod04_Movement", a3.step)
						aW("Mod04_Server", a4.step)
						aW("Mod04_Codes", a5.step)
						aW("Mod04_Webhook", a0.step)
						aW("Mod04_Perf", a7.step)
						aX("Mod04_Fly", a3.renderStep)
						aX("Mod04_FPSCounter", a7.renderStep)
						aY(function()
							S.Unloaded = _T
							for _, a8 in _ip(M4.ModConns) do
								if
									a8
									and (
										_tf(a8) == "RBXScriptConnection"
										or (type(a8) == "table" and type(a8.Disconnect) == "function")
									)
								then
									_pc(function()
										a8:Disconnect()
									end)
								end
							end
							table.clear(M4.ModConns)
							table.clear(M4.NamedConns)
							_pc(a2.clearAll)
							_pc(a3.cancelGlide)
							_pc(a3.setNoclip, _F)
							_pc(a3.setFreeze, _F)
							_pc(a3.setSpin, _F)
							_pc(a3.setSit, _F)
							_pc(a3.setRagdoll, _F)
							_pc(a3.setInvisible, _F)
							_pc(a3.setHeadTag, "")
							_pc(a3.applyWalkSpeed, _F, 16)
							_pc(a3.applyJumpPower, _F, 50)
							_pc(a7.applyExtendedFPSBoost, _F)
							_pc(a6.installAntiKick, _F)
							local a8 = aN()
							_pc(function()
								a8.ADH_Heartbeat = nil
							end)
						end)
					end
				end
			end)()
			if type(ah) == "function" then
				ah(ag)
			end
		end
		do
			local ah = (function()
				return function(ai)
					local aj = ai.Library
					local ak = ai.Window
					local S = ai.S
					local al = ai.safeCall
					local am = ai.CLEAN_SLUG
					local an = ai.RunService
						or (ai.Services and ai.Services.RunService)
						or _pc(function()
							return game:GetService("RunService")
						end) and game:GetService("RunService")
					local ao = {}
					if an then
						_tin(
							ao,
							an.Heartbeat:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, ap in _ip(S.StepHooks or {}) do
									if type(ap) == "function" then
										al("StepHook_" .. _ts(i), ap, dt)
									elseif type(ap) == "table" and type(ap.fn) == "function" then
										al(ap.name or ("StepHook_" .. _ts(i)), ap.fn, dt)
									end
								end
							end)
						)
						_tin(
							ao,
							an.RenderStepped:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, ap in _ip(S.RenderHooks or {}) do
									if type(ap) == "function" then
										al("RenderHook_" .. _ts(i), ap, dt)
									elseif type(ap) == "table" and type(ap.fn) == "function" then
										al(ap.name or ("RenderHook_" .. _ts(i)), ap.fn, dt)
									end
								end
							end)
						)
					end
					aj:OnUnload(function()
						S.Unloaded = _T
						for _, c in _ip(ao) do
							if c and c.Disconnect then
								_pc(function()
									c:Disconnect()
								end)
							end
						end
						table.clear(ao)
						for _, fn in _ip(S.UnloadHooks or {}) do
							if type(fn) == "function" then
								_pc(fn)
							end
						end
					end)
					aj:CreateSettingsTab(ak)
					aj:TryAutoload("KatalystHub_" .. am)
				end
			end)()
			if type(ah) == "function" then
				ah(ag)
			end
		end
	end
end
