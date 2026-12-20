return function()
	return function(CTX)
		local e = game:GetService("Players")
		local f = game:GetService("ReplicatedStorage")
		local q = game:GetService("RunService")
		local u = game:GetService("TeleportService")
		local A = game:GetService("HttpService")
		local B = game:GetService("VirtualUser")
		local C = e.LocalPlayer
		local D = CTX.ZeroUI()
		local E = "Throw_a_Coin"
		local F = "-54.6961669921875, 0.7260000109672546, -163.96905517578"
		local G = {
			"Basic Coin",
			"Bronze Coin",
			"Silver Coin",
			"Gold Coin",
			"Emerald Coin",
			"Diamond Coin",
			"Ruby Coin",
			"Cosmic Coin",
		}
		local H = {
			SelectedThrowCoin = "Basic Coin",
			SelectedBuyCoin = "Basic Coin",
			OwnedCoins = { "Basic Coin" },
			AvailableCoins = G,
			AutoThrowSelected = _F,
			AutoThrowBest = _F,
			DoubleThrow = _F,
			LuckiestGuy = _F,
			SpoofStreak = _F,
			AutoSell = _F,
			AutoBuySelected = _F,
			AutoBuyAll = _F,
			AutoUpgradeLuck = _F,
			AutoUpgradeValue = _F,
			AntiAfk = _F,
			WalkSpeedEnabled = _F,
			WalkSpeed = 32,
			OrigMoreLuck = nil,
			OrigInsaneLuck = nil,
			OrigStreak = nil,
			OrigDoubleThrow = nil,
		}
		local I = {}
		local J = {}
		local function K(L, fn, ...)
			local ok, M = _pc(fn, ...)
			if not ok and not J[L] then
				J[L] = _T
				warn("[KatalystHub:" .. E .. "] " .. _ts(L) .. ": " .. _ts(M))
			end
			return ok, M
		end
		local function L(M)
			local N = I[M]
			if N then
				if _tf(N) == "RBXScriptConnection" or (type(N) == "table" and type(N.Disconnect) == "function") then
					_pc(function()
						N:Disconnect()
					end)
				end
				I[M] = nil
			end
		end
		local function M(N)
			local O = f:FindFirstChild(N, _T)
			if O then
				return O
			end
			for _, P in _ip(f:GetDescendants()) do
				if P.Name == N and (P:IsA("RemoteEvent") or P:IsA("RemoteFunction")) then
					return P
				end
			end
			return nil
		end
		local function N(O, ...)
			local P = M(O)
			if P and type(P.FireServer) == "function" then
				K("Remote:" .. O, P.FireServer, P, ...)
				return _T
			end
			return _F
		end
		local function O()
			local P = H.OwnedCoins[#H.OwnedCoins]
			if type(P) == "string" and #P > 0 then
				return P
			end
			return H.SelectedThrowCoin or "Basic Coin"
		end
		local function P()
			local Q = M("SyncCoins")
			if Q and Q.OnClientEvent and type(Q.OnClientEvent.Once) == "function" then
				Q.OnClientEvent:Once(function(R)
					if type(R) == "table" and #R > 0 then
						H.OwnedCoins = R
						H.AvailableCoins = R
						if D.Options.ThrowCoinSelect and D.Options.ThrowCoinSelect.SetValues then
							D.Options.ThrowCoinSelect:SetValues(R)
						end
						if D.Options.BuyCoinSelect and D.Options.BuyCoinSelect.SetValues then
							D.Options.BuyCoinSelect:SetValues(R)
						end
					end
				end)
			end
			N("SyncCoins")
		end
		local function Q(R)
			N("CoinLanded", 3, F, R)
			if H.DoubleThrow then
				N("CoinLanded", 3, F, R)
			end
		end
		local function R(T, U, fn)
			L(T)
			H[T] = _T
			_tks(function()
				while H[T] and not D.Unloaded do
					K("Loop:" .. T, fn)
					_tkw(U)
				end
			end)
		end
		local T = {}
		local U = D:CreateWindow({
			Title = "KATALYST",
			SubTitle = "THROW A COIN",
			ConfigFolder = "KatalystHub_Throw_a_Coin",
			Width = 720,
			Height = 480,
			Keybind = Enum.KeyCode.RightControl,
		})
		U:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"Clean Luau rewrite over shared KatalystUI module",
				"Auto Throw Selected & Best Coin via CoinLanded remote",
				"Luck Spoofing (MoreLuck / InsaneLuck / Streak=100)",
				"Auto Sell, Auto Buy Coin(s), and Luck/Value Upgrades",
			},
		})
		local V = U:AddCategory("Main")
		local W = V:AddTab("Farm", "coins")
		T.FarmTab = W
		local X = V:AddTab("Shop", "shopping-cart")
		T.ShopTab = X
		local Y = U:AddCategory("Misc")
		local Z = Y:AddTab("Utility", "settings")
		T.UtilityTab = Z
		do
			local aa = W:AddGroupbox("Coin Throw", "coins")
			aa:AddDropdown("ThrowCoinSelect", {
				Text = "Select Coin",
				Values = H.OwnedCoins,
				Default = "Basic Coin",
				Callback = function(ab)
					if type(ab) == "string" and #ab > 0 then
						H.SelectedThrowCoin = ab
					end
				end,
			})
			aa:AddToggle("AutoThrowSelected", {
				Text = "Auto Throw Selected",
				Description = "Throws the coin picked above over and over",
				Default = _F,
				Callback = function(ab)
					if ab then
						R("AutoThrowSelected", 0.15, function()
							Q(H.SelectedThrowCoin)
						end)
					else
						H.AutoThrowSelected = _F
						L("AutoThrowSelected")
					end
				end,
			})
			aa:AddToggle("AutoThrowBest", {
				Text = "Auto Throw Best Coin",
				Description = "Throws your luckiest coin over and over",
				Default = _F,
				Callback = function(ab)
					if ab then
						R("AutoThrowBest", 0.15, function()
							Q(O())
						end)
					else
						H.AutoThrowBest = _F
						L("AutoThrowBest")
					end
				end,
			})
			aa:AddToggle("DoubleThrow", {
				Text = "Double Throw",
				Description = "Enables double coin throw bonus per cycle",
				Default = _F,
				Callback = function(ab)
					H.DoubleThrow = ab
					if C then
						if ab then
							H.OrigDoubleThrow = C:GetAttribute("DoubleThrow")
							C:SetAttribute("DoubleThrow", _T)
						else
							C:SetAttribute("DoubleThrow", H.OrigDoubleThrow or _F)
						end
					end
				end,
			})
			aa:AddButton({
				Text = "Throw Coin Once",
				Description = "Fires a single CoinLanded throw for the selected coin",
				Callback = function()
					Q(H.SelectedThrowCoin)
				end,
			})
			aa:AddButton({
				Text = "Sync Owned Coins",
				Description = "Queries SyncCoins for unlocked coins",
				Callback = function()
					P()
				end,
			})
		end
		do
			local aa = W:AddGroupbox("Luck Spoofing", "sparkles")
			aa:AddToggle("LuckiestGuy", {
				Text = "Luckiest Guy",
				Description = "Gives you the More Luck and Insane Luck boosts",
				Default = _F,
				Callback = function(ab)
					H.LuckiestGuy = ab
					if C then
						if ab then
							H.OrigMoreLuck = C:GetAttribute("MoreLuck")
							H.OrigInsaneLuck = C:GetAttribute("InsaneLuck")
							C:SetAttribute("MoreLuck", _T)
							C:SetAttribute("InsaneLuck", _T)
						else
							C:SetAttribute("MoreLuck", H.OrigMoreLuck or _F)
							C:SetAttribute("InsaneLuck", H.OrigInsaneLuck or _F)
						end
					end
				end,
			})
			aa:AddToggle("SpoofStreak", {
				Text = "Spoof Streak",
				Description = "Sets your streak multiplier to 100",
				Default = _F,
				Callback = function(ab)
					H.SpoofStreak = ab
					if C then
						if ab then
							H.OrigStreak = C:GetAttribute("Streak")
							C:SetAttribute("Streak", 100)
						else
							C:SetAttribute("Streak", H.OrigStreak or 0)
						end
					end
				end,
			})
		end
		do
			local aa = X:AddGroupbox("Sell", "dollar-sign")
			aa:AddButton({
				Text = "Sell All",
				Description = "Sells everything you're holding",
				Callback = function()
					N("SellAll")
				end,
			})
			aa:AddToggle("AutoSell", {
				Text = "Auto Sell",
				Description = "Sells everything you're holding every second",
				Default = _F,
				Callback = function(ab)
					if ab then
						R("AutoSell", 1.0, function()
							N("SellAll")
						end)
					else
						H.AutoSell = _F
						L("AutoSell")
					end
				end,
			})
		end
		do
			local aa = X:AddGroupbox("Buy Coins", "coins")
			aa:AddDropdown("BuyCoinSelect", {
				Text = "Coin To Buy",
				Values = H.AvailableCoins,
				Default = "Basic Coin",
				Callback = function(ab)
					if type(ab) == "string" and #ab > 0 then
						H.SelectedBuyCoin = ab
					end
				end,
			})
			aa:AddButton({
				Text = "Buy Selected Coin",
				Description = "Buys the coin you pick, and Auto Buy Selected keeps buying it",
				Callback = function()
					N("BuyCoin", H.SelectedBuyCoin)
				end,
			})
			aa:AddToggle("AutoBuy", {
				Text = "Auto Buy Selected",
				Description = "Keeps buying the coin picked above",
				Default = _F,
				Callback = function(ab)
					if ab then
						R("AutoBuySelected", 1.0, function()
							N("BuyCoin", H.SelectedBuyCoin)
						end)
					else
						H.AutoBuySelected = _F
						L("AutoBuySelected")
					end
				end,
			})
			aa:AddToggle("AutoBuyAll", {
				Text = "Auto Buy All Coins",
				Description = "Buys every coin, one after another",
				Default = _F,
				Callback = function(ab)
					if ab then
						R("AutoBuyAll", 0.5, function()
							for _, ac in _ip(H.AvailableCoins) do
								if not H.AutoBuyAll or D.Unloaded then
									break
								end
								N("BuyCoin", ac)
								_tkw(0.1)
							end
						end)
					else
						H.AutoBuyAll = _F
						L("AutoBuyAll")
					end
				end,
			})
		end
		do
			local aa = X:AddGroupbox("Upgrades", "trending-up")
			aa:AddToggle("AutoLuck", {
				Text = "Auto Upgrade Luck",
				Description = "Keeps buying the Luck Multiplier",
				Default = _F,
				Callback = function(ab)
					if ab then
						R("AutoUpgradeLuck", 1.0, function()
							N("RequestUpgrade", "Luck Multiplier")
						end)
					else
						H.AutoUpgradeLuck = _F
						L("AutoUpgradeLuck")
					end
				end,
			})
			aa:AddToggle("AutoValue", {
				Text = "Auto Upgrade Value",
				Description = "Keeps buying the Value Multiplier",
				Default = _F,
				Callback = function(ab)
					if ab then
						R("AutoUpgradeValue", 1.0, function()
							N("RequestUpgrade", "Value Multiplier")
						end)
					else
						H.AutoUpgradeValue = _F
						L("AutoUpgradeValue")
					end
				end,
			})
		end
		do
			local aa = Z:AddGroupbox("Player & Server", "sliders")
			aa:AddToggle("WalkSpeedToggle", {
				Text = "Custom WalkSpeed",
				Default = _F,
				Callback = function(ab)
					H.WalkSpeedEnabled = ab
					L("WalkSpeedLoop")
					if ab then
						I.WalkSpeedLoop = q.Heartbeat:Connect(function()
							local ac = C and C.Character
							local ad = ac and ac:FindFirstChildOfClass("Humanoid")
							if ad then
								ad.WalkSpeed = H.WalkSpeed
							end
						end)
					else
						local ac = C and C.Character
						local ad = ac and ac:FindFirstChildOfClass("Humanoid")
						if ad then
							ad.WalkSpeed = 16
						end
					end
				end,
			})
			aa:AddSlider("WalkSpeedValue", {
				Text = "WalkSpeed",
				Default = 32,
				Min = 16,
				Max = 120,
				Rounding = 0,
				Callback = function(ab)
					H.WalkSpeed = _tn(ab) or 32
				end,
			})
			aa:AddToggle("AntiAfk", {
				Text = "Anti AFK",
				Default = _F,
				Callback = function(ab)
					H.AntiAfk = ab
					L("AntiAfk")
					if ab and C and C.Idled then
						I.AntiAfk = C.Idled:Connect(function()
							K("AntiAfk", function()
								B:CaptureController()
								B:ClickButton2(_v2(0, 0))
							end)
						end)
					end
				end,
			})
			aa:AddButton({
				Text = "Rejoin Server",
				Description = "Rejoins and puts you back here",
				Callback = function()
					K("Rejoin", function()
						u:TeleportToPlaceInstance(game.PlaceId, game.JobId, C)
					end)
				end,
			})
			aa:AddButton({
				Text = "Server Hop",
				Description = "Switches to an open public server",
				Callback = function()
					K("ServerHop", function()
						local ab = _sf(
							"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100",
							game.PlaceId
						)
						local ok, ac = _pc(game.HttpGet, game, ab)
						if ok and type(ac) == "string" then
							local ad = A:JSONDecode(ac)
							for _, ae in _ip((type(ad) == "table" and ad.data) or {}) do
								if ae.id ~= game.JobId and (ae.playing or 0) < (ae.maxPlayers or 100) then
									u:TeleportToPlaceInstance(game.PlaceId, ae.id, C)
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
			for k in _pr(H) do
				if type(H[k]) == "boolean" then
					H[k] = _F
				end
			end
			for aa in _pr(I) do
				L(aa)
			end
		end)
		local S =
			{ Unloaded = _F, Connections = I, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = H }
		local function aa(ab, ac)
			if type(H) == "table" and H[ab] ~= nil then
				return H[ab]
			end
			local ad = D and D.Flags or {}
			if ad[ab] ~= nil then
				return ad[ab]
			end
			local ae = D and D.Options and D.Options[ab]
			if type(ae) == "table" and ae.Value ~= nil then
				return ae.Value
			end
			return ac
		end
		local ab = {
			CLEAN_SLUG = E,
			Library = D,
			Window = U,
			Tabs = T,
			S = S,
			safeCall = K,
			getFlag = aa,
			Players = e,
			ReplicatedStorage = f,
			RunService = q,
			TeleportService = u,
			HttpService = A,
			VirtualUser = B,
			LocalPlayer = C,
			THROW_COORDS = F,
			DEFAULT_COINS = G,
			State = H,
			Connections = I,
			WarnedTags = J,
			clearConnection = L,
			findRemote = M,
			fireRemote = N,
			resolveBestCoin = O,
			syncCoins = P,
			throwCoin = Q,
			startWorkerLoop = R,
			MainCategory = V,
			FarmTab = W,
			ShopTab = X,
			MiscCategory = Y,
			UtilityTab = Z,
		}
		do
			local ac = (function()
				return function(ad)
					local ae = ad.Library
					local af = ad.Window
					local ag = ad.Tabs or {}
					local S = ad.S or {}
					local ah = ad.State or {}
					local ai = ad.Connections or {}
					local aj = ad.CLEAN_SLUG or "Throw_a_Coin"
					local ak = ad.THROW_COORDS or "-54.6961669921875, 0.7260000109672546, -163.96905517578"
					local al = ad.DEFAULT_COINS
						or {
							"Basic Coin",
							"Bronze Coin",
							"Silver Coin",
							"Gold Coin",
							"Emerald Coin",
							"Diamond Coin",
							"Ruby Coin",
							"Cosmic Coin",
						}
					local am = ad.safeCall
						or function(an, fn, ...)
							local ok, ao = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:" .. _ts(aj) .. "] " .. _ts(an) .. ": " .. _ts(ao))
							end
							return ok, ao
						end
					local an = ad.getFlag
						or function(ao, ap)
							if type(ah) == "table" and ah[ao] ~= nil then
								return ah[ao]
							end
							local aq = ae and ae.Flags or {}
							if aq[ao] ~= nil then
								return aq[ao]
							end
							local ar = ae and ae.Options or {}
							local as = ar[ao]
							if type(as) == "table" and as.Value ~= nil then
								return as.Value
							end
							return ap
						end
					local ao = ad.clearConnection
						or function(ap)
							local aq = ai[ap]
							if aq then
								if
									_tf(aq) == "RBXScriptConnection"
									or (type(aq) == "table" and type(aq.Disconnect) == "function")
								then
									_pc(function()
										aq:Disconnect()
									end)
								end
								ai[ap] = nil
							end
						end
					local ap = ad.Players or game:GetService("Players")
					local aq = ad.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local ar = ad.RunService or game:GetService("RunService")
					local as = ad.TeleportService or game:GetService("TeleportService")
					local at = ad.HttpService or game:GetService("HttpService")
					local au = ad.VirtualUser or game:GetService("VirtualUser")
					local av = ad.LocalPlayer or (ap and ap.LocalPlayer)
					local aw = ad.findRemote
					local ax = ad.fireRemote
					local ay = ad.resolveBestCoin
					local az = ad.syncCoins
					local aA = ad.throwCoin
					local aB = ad.startWorkerLoop
						or function(aC, aD, fn)
							ao(aC)
							ah[aC] = _T
							_tks(function()
								while ah[aC] and not (ae and ae.Unloaded) and not S.Unloaded do
									am("Loop:" .. _ts(aC), fn)
									_tkw(aD)
								end
							end)
						end
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					S.Hooks = S.Hooks or {}
					S.Remotes = S.Remotes or {}
					S.Data = S.Data or {}
					S.Framework = S.Framework or {}
					local aC = ad.HooksExt or {}
					local aD = ad.RemotesExt or {}
					local aE = ad.DataExt or {}
					local aF = ad.FrameworkExt or {}
					local aG = ad.Exec or {}
					ad.HooksExt = aC
					ad.Hooks = ad.Hooks or aC
					ad.RemotesExt = aD
					ad.Remotes = ad.Remotes or aD
					ad.DataExt = aE
					ad.FrameworkExt = aF
					ad.Exec = aG
					local aH
					local aI
					local aJ
					local aK
					local aL
					local aM
					local aN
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
					do
						aH = function()
							local gg = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(gg) == "function" then
								local ok, aY = _pc(gg)
								if ok and type(aY) == "table" then
									return aY
								end
							end
							return type(ad.genv) == "table" and ad.genv or nil
						end
						local aY = aH()
						aI = function(aZ)
							if type(aG) == "table" and _rg(aG, aZ) ~= nil then
								return _rg(aG, aZ)
							end
							if type(aY) == "table" then
								local gv = _rg(aY, aZ)
								if gv ~= nil then
									return gv
								end
							end
							if type(_G) == "table" then
								local g = _rg(_G, aZ)
								if g ~= nil then
									return g
								end
							end
							return nil
						end
						local function aZ(a0)
							if type(debug) == "table" then
								local dv = _rg(debug, a0)
								if dv ~= nil then
									return dv
								end
							end
							return aI(a0)
						end
						local a0 = {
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
						for _, a1 in _ip(a0) do
							if _rg(aG, a1) == nil then
								local a2 = aI(a1)
								if a2 ~= nil then
									aG[a1] = a2
								end
							end
						end
						if _rg(aG, "hookfunction") == nil then
							aG.hookfunction = _rg(aG, "replaceclosure") or _rg(aG, "detourfunction")
						end
						if _rg(aG, "cloneref") == nil then
							aG.cloneref = _rg(aG, "clonereference") or function(a1)
								return a1
							end
						end
						if _rg(aG, "newcclosure") == nil then
							aG.newcclosure = function(fn)
								return fn
							end
						end
						if _rg(aG, "checkcaller") == nil then
							aG.checkcaller = function()
								return _F
							end
						end
						if _rg(aG, "setthreadidentity") == nil then
							aG.setthreadidentity = _rg(aG, "setthreadcontext")
						end
						if _rg(aG, "queue_on_teleport") == nil then
							aG.queue_on_teleport = _rg(aG, "queueonteleport")
						end
						if _rg(aG, "setclipboard") == nil then
							aG.setclipboard = _rg(aG, "toclipboard")
						end
						if _rg(aG, "request") == nil then
							local a1 = _rg(_G, "syn") or (type(aY) == "table" and _rg(aY, "syn"))
							aG.request = (type(a1) == "table" and _rg(a1, "request")) or _rg(aG, "http_request")
						end
						if _rg(aG, "getconstants") == nil then
							aG.getconstants = aZ("getconstants")
						end
						if _rg(aG, "getupvalues") == nil then
							aG.getupvalues = aZ("getupvalues")
						end
						if _rg(aG, "getinfo") == nil then
							aG.getinfo = aZ("getinfo")
						end
						aJ = function(a1)
							if _tf(a1) ~= "Instance" then
								return a1
							end
							local fn = _rg(aG, "cloneref")
							if type(fn) == "function" then
								local ok, a2 = _pc(fn, a1)
								if ok and _tf(a2) == "Instance" then
									return a2
								end
							end
							return a1
						end
						aK = function(a1)
							if not game or type(game.GetService) ~= "function" then
								return nil
							end
							local ok, a2 = _pc(game.GetService, game, a1)
							if ok and a2 ~= nil then
								return aJ(a2)
							end
							return nil
						end
						aL = function()
							if type(os) == "table" and type(os.clock) == "function" then
								return os.clock()
							end
							return tick()
						end
						aM = function(a1, a2, a3)
							task.defer(function()
								_pc(function()
									if ae and type(ae.Notify) == "function" then
										ae:Notify({
											Title = "Throw a Coin",
											Description = _ts(a1 or ""),
											Duration = _tn(a2) or 3,
											Time = _tn(a2) or 3,
											Type = a3,
										})
									end
								end)
							end)
						end
						aN = function(a1, a2, a3)
							_pc(function()
								if ae and type(ae.Notify) == "function" then
									ae:Notify({
										Title = "Katalyst",
										Description = _ts(a1 or ""),
										Duration = _tn(a2) or 3,
										Time = _tn(a2) or 3,
										Type = a3,
									})
								end
							end)
						end
						aO = function(a1)
							if not ae or type(ae.Options) ~= "table" or type(a1) ~= "string" or a1 == "" then
								return _F
							end
							return ae.Options[a1] == nil and (not ae.Toggles or ae.Toggles[a1] == nil)
						end
						aP = function(a1)
							if a1 ~= nil then
								_tin(S.TempConnections, a1)
							end
							return a1
						end
						aQ = function(a1)
							local a2 = _rg(aG, "makefolder")
							local a3 = _rg(aG, "isfolder")
							if type(a2) ~= "function" then
								return _F
							end
							if type(a3) == "function" then
								local a4, a5 = _pc(a3, a1)
								if a4 and a5 then
									return _T
								end
							end
							local a4 = _pc(a2, a1)
							return a4
						end
						aR = function(a1)
							local a2 = _rg(aG, "readfile")
							local a3 = _rg(aG, "isfile")
							if type(a2) ~= "function" then
								return {}
							end
							if type(a3) == "function" then
								local a4, a5 = _pc(a3, a1)
								if not a4 or not a5 then
									return {}
								end
							end
							local a4, a5 = _pc(a2, a1)
							if not a4 or type(a5) ~= "string" or a5 == "" then
								return {}
							end
							if at and type(at.JSONDecode) == "function" then
								local a6, a7 = _pc(at.JSONDecode, at, a5)
								if a6 and type(a7) == "table" then
									return a7
								end
							end
							return {}
						end
						aS = function(a1, a2)
							local a3 = _rg(aG, "writefile")
							if type(a3) ~= "function" or not at then
								return _F
							end
							local a4, a5 = _pc(at.JSONEncode, at, a2 or {})
							if not a4 or type(a5) ~= "string" then
								return _F
							end
							local a6 = _pc(a3, a1, a5)
							return a6
						end
						aT = function(a1)
							local a2 = _rg(aG, "request") or _rg(aG, "http_request")
							if type(a2) ~= "function" then
								return _F, "no_request_api"
							end
							local ok, a3 = _pc(a2, a1)
							if not ok then
								return _F, _ts(a3)
							end
							return _T, a3
						end
						aU = function(a1)
							local a2 = _rg(aG, "setclipboard")
							if type(a2) ~= "function" then
								return _F, "setclipboard not supported."
							end
							local ok, a3 = _pc(a2, _ts(a1 or ""))
							if not ok then
								return _F, _ts(a3)
							end
							return _T, nil
						end
						aV = function(a1)
							local p = a1 or av
							if _tf(p) ~= "Instance" then
								return nil
							end
							local ok, a2 = _pc(function()
								return p.Character
							end)
							return ok and a2 or nil
						end
						aW = function(a1)
							local a2 = aV(a1)
							if _tf(a2) ~= "Instance" then
								return nil
							end
							return a2:FindFirstChild("HumanoidRootPart")
						end
						aX = function(a1)
							local a2 = aV(a1)
							if _tf(a2) ~= "Instance" then
								return nil
							end
							return a2:FindFirstChildOfClass("Humanoid")
						end
					end
					local aY = aK("TweenService")
					local aZ = aK("TextService")
					local a0 = aK("LogService")
					local a1 = aK("ScriptContext")
					local a2 = aK("UserInputService")
					local a3 = aK("Lighting")
					local a4 = aK("GuiService")
					local a5 = aK("CaptureService")
					local a6 = aK("Stats")
					local a7 = aK("TextChatService")
					local a8 = aK("MarketplaceService")
					S.Hooks.Originals = S.Hooks.Originals or {}
					S.Hooks.Installed = S.Hooks.Installed or {}
					S.Hooks.DisabledConnections = S.Hooks.DisabledConnections or {}
					S.Hooks.TrafficLog = S.Hooks.TrafficLog or {}
					S.Hooks.MaxTrafficLog = S.Hooks.MaxTrafficLog or 240
					S.Hooks.SessionStartedAt = S.Hooks.SessionStartedAt or aL()
					S.Hooks.LastThrowAt = S.Hooks.LastThrowAt or 0
					S.Hooks.LastSellAt = S.Hooks.LastSellAt or 0
					S.Hooks.LastBuyAt = S.Hooks.LastBuyAt or 0
					S.Hooks.LastUpgradeAt = S.Hooks.LastUpgradeAt or 0
					S.Hooks.LastSyncAt = S.Hooks.LastSyncAt or 0
					S.Hooks.LastThrowRejectedAt = S.Hooks.LastThrowRejectedAt or 0
					S.Remotes.Cache = S.Remotes.Cache or {}
					S.Remotes.Wrapped = S.Remotes.Wrapped or {}
					S.Remotes.Modules = S.Remotes.Modules or {}
					S.Remotes.ModuleLoaded = S.Remotes.ModuleLoaded or {}
					S.Remotes.Controllers = S.Remotes.Controllers or {}
					S.Data.ThrowCount = S.Data.ThrowCount or 0
					S.Data.ThrowsRejected = S.Data.ThrowsRejected or 0
					S.Data.SellCount = S.Data.SellCount or 0
					S.Data.BuyCount = S.Data.BuyCount or 0
					S.Data.UpgradeCount = S.Data.UpgradeCount or 0
					S.Data.SyncCount = S.Data.SyncCount or 0
					S.Data.DataLoadedAt = S.Data.DataLoadedAt or 0
					S.Data.LastSyncedCoins = S.Data.LastSyncedCoins or {}
					S.Data.CoinCatalog = S.Data.CoinCatalog or {}
					S.Data.UpgradeCatalog = S.Data.UpgradeCatalog or {}
					S.Framework.Folder = S.Framework.Folder or ("KatalystHub/" .. aj)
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
					S.Framework.ActiveGlides = S.Framework.ActiveGlides or {}
					S.Framework.HopBusy = _F
					S.Framework.LastHopAt = S.Framework.LastHopAt or 0
					S.Framework.LegacyAcks = S.Framework.LegacyAcks or {}
					S.Framework.SeenLegacyIds = S.Framework.SeenLegacyIds or {}
					S.Framework.KeybindCapturing = _F
					S.Framework.WeatherRun = S.Framework.WeatherRun or 0
					S.Framework.WeatherCfg = S.Framework.WeatherCfg or {
							Kind = "Off",
							Area = "Inside UI",
							Amount = 1,
							Size = 1,
						}
					aQ("KatalystHub")
					aQ(S.Framework.Folder)
					aQ("KatalystHub/assets")
					aQ("KatalystHub/assets/fonts")
					do
						local a9 = newproxy and newproxy(_F) or {}
						local a_ = {
							CoinLanded = {
								Name = "CoinLanded",
								Kind = "RemoteEvent",
								Direction = "ClientToServer",
								Args = { "throwCountOrTier", "coordsString", "coinName" },
							},
							SyncCoins = { Name = "SyncCoins", Kind = "RemoteEvent", Direction = "Bidirectional", Args = {} },
							SellAll = { Name = "SellAll", Kind = "RemoteEvent", Direction = "ClientToServer", Args = {} },
							BuyCoin = {
								Name = "BuyCoin",
								Kind = "RemoteEvent",
								Direction = "ClientToServer",
								Args = { "coinName" },
							},
							RequestUpgrade = {
								Name = "RequestUpgrade",
								Kind = "RemoteEvent",
								Direction = "ClientToServer",
								Args = { "upgradeName" },
							},
							ThrowRejected = {
								Name = "ThrowRejected",
								Kind = "RemoteEvent",
								Direction = "ServerToClient",
								Args = { "reason" },
							},
							DataLoaded = {
								Name = "DataLoaded",
								Kind = "RemoteEvent",
								Direction = "ServerToClient",
								Args = { "playerData" },
							},
							GetTutorialState = {
								Name = "GetTutorialState",
								Kind = "RemoteFunction",
								Direction = "ClientToServer",
								Args = {},
							},
						}
						local ba = {
							ProgressionModule = { "ProgressionModule", "Progression", "ProgressionConfig" },
							CoinsModule = { "Coins", "CoinConfig", "CoinData", "CoinsData" },
							UpgradesModule = { "Upgrades", "UpgradeConfig", "UpgradesConfig" },
							QuestContents = { "QuestContents", "Quests", "QuestConfig" },
						}
						local function bc(bd, be, bf)
							if _tf(bd) ~= "Instance" then
								return nil
							end
							local bh = bd:FindFirstChild(be, _T)
							if bh then
								if not bf or bh:IsA(bf) or bh:IsA("RemoteEvent") or bh:IsA("RemoteFunction") then
									return bh
								end
							end
							for _, bi in _ip({ "Events", "Remotes", "Network", "Functions", "Signals", "RE", "RF" }) do
								local bj = bd:FindFirstChild(bi)
								if bj then
									local bk = bj:FindFirstChild(be, _T)
									if
										bk
										and (
											bk:IsA("RemoteEvent")
											or bk:IsA("RemoteFunction")
											or bk:IsA("BindableEvent")
										)
									then
										return bk
									end
								end
							end
							return nil
						end
						local function bd(be, bf)
							if type(be) ~= "string" or be == "" then
								return nil
							end
							local bh = S.Remotes.Cache[be]
							if _tf(bh) == "Instance" and bh.Parent ~= nil then
								return bh
							end
							if
								type(bh) == "table" and (type(bh.Fire) == "function" or type(bh.Invoke) == "function")
							then
								return bh
							end
							if type(aw) == "function" then
								local bi, bj = _pc(aw, be)
								if bi and _tf(bj) == "Instance" and bj.Parent ~= nil then
									S.Remotes.Cache[be] = bj
									return bj
								end
							end
							if aq then
								local bi = bc(aq, be, bf)
								if bi then
									S.Remotes.Cache[be] = bi
									return bi
								end
								for _, bj in _ip(aq:GetDescendants()) do
									if
										bj.Name == be
										and (
											bj:IsA("RemoteEvent")
											or bj:IsA("RemoteFunction")
											or bj:IsA("BindableEvent")
										)
									then
										S.Remotes.Cache[be] = bj
										return bj
									end
								end
							end
							local bi = S.Remotes.Controllers.Events
							if type(bi) == "table" and bi[be] ~= nil then
								S.Remotes.Cache[be] = bi[be]
								return bi[be]
							end
							return nil
						end
						local function be(bf, bh)
							if type(bf) == "string" and type(bh) == "string" then
								local bi = bf .. "." .. bh
								local bj = S.Remotes.Cache[bi]
								if _tf(bj) == "Instance" and bj.Parent ~= nil then
									return bj
								end
								if aq then
									local bk = aq:FindFirstChild(bf, _T)
									if bk then
										local bl = bk:FindFirstChild(bh, _T)
										if bl then
											S.Remotes.Cache[bi] = bl
											return bl
										end
									end
								end
								return bd(bh)
							end
							return bd(bf)
						end
						local function bf(bh, ...)
							local bi = bd(bh)
							if not bi then
								if type(ax) == "function" then
									local bj, bk = _pc(ax, bh, ...)
									if bj and bk then
										return _T, nil
									end
								end
								return _F, "remote_missing"
							end
							local bj = table.pack(...)
							if _tf(bi) == "Instance" then
								if bi:IsA("RemoteEvent") then
									local ok, bk = am("Remote:" .. bh, function()
										bi:FireServer(table.unpack(bj, 1, bj.n))
									end)
									return ok, bk
								elseif bi:IsA("RemoteFunction") then
									local ok, bk = am("RemoteFn:" .. bh, function()
										return bi:InvokeServer(table.unpack(bj, 1, bj.n))
									end)
									return ok, bk
								elseif bi:IsA("BindableEvent") then
									local ok, bk = am("Bindable:" .. bh, function()
										bi:Fire(table.unpack(bj, 1, bj.n))
									end)
									return ok, bk
								end
							elseif type(bi) == "table" then
								if type(bi.FireServer) == "function" then
									local ok, bk = am("RemoteTbl:" .. bh, function()
										return bi:FireServer(table.unpack(bj, 1, bj.n))
									end)
									return ok, bk
								elseif type(bi.Fire) == "function" then
									local ok, bk = am("Sig:" .. bh, function()
										return bi:Fire(table.unpack(bj, 1, bj.n))
									end)
									return ok, bk
								end
							elseif type(bi) == "function" then
								local ok, bk = am("Fn:" .. bh, function()
									return bi(table.unpack(bj, 1, bj.n))
								end)
								return ok, bk
							end
							return _F, "unsupported_remote"
						end
						local function bh(bi, ...)
							local bj = bd(bi, "RemoteFunction")
							if not bj then
								return _F, nil
							end
							local bk = table.pack(...)
							if _tf(bj) == "Instance" and bj:IsA("RemoteFunction") then
								return am("Invoke:" .. bi, function()
									return bj:InvokeServer(table.unpack(bk, 1, bk.n))
								end)
							elseif type(bj) == "table" and type(bj.InvokeServer) == "function" then
								return am("InvokeTbl:" .. bi, function()
									return bj:InvokeServer(table.unpack(bk, 1, bk.n))
								end)
							elseif type(bj) == "table" and type(bj.Invoke) == "function" then
								return am("InvokeSig:" .. bi, function()
									return bj:Invoke(table.unpack(bk, 1, bk.n))
								end)
							end
							return bf(bi, table.unpack(bk, 1, bk.n))
						end
						local function bi()
							local bj = _rg(aG, "getthreadidentity")
							local bk = _rg(aG, "setthreadidentity")
							local bl = _rg(aG, "require") or _rg(_G, "require") or require
							local bm = 8
							if type(bj) == "function" then
								local bn, bo = _pc(bj)
								if bn and type(bo) == "number" then
									bm = bo
								end
							end
							local function bn(bo, ...)
								local bq = nil
								if type(bj) == "function" then
									local br, bs = _pc(bj)
									if br then
										bq = bs
									end
								end
								if type(bk) == "function" then
									_pc(bk, bm)
								end
								local br = table.pack(...)
								local bs, bt = _pc(bl, bo, table.unpack(br, 1, br.n))
								if type(bk) == "function" and bq ~= nil then
									_pc(bk, bq)
								end
								if bs then
									return bt
								end
								return nil
							end
							local function bo(fn, ...)
								if type(fn) ~= "function" then
									return nil
								end
								local bq = nil
								if type(bj) == "function" then
									local br, bs = _pc(bj)
									if br then
										bq = bs
									end
								end
								if type(bk) == "function" then
									_pc(bk, bm)
								end
								local br = table.pack(...)
								local bs, bt = _pc(fn, table.unpack(br, 1, br.n))
								if type(bk) == "function" and bq ~= nil then
									_pc(bk, bq)
								end
								if bs then
									return bt
								end
								return nil
							end
							return { identity = bm, require = bn, callback = bo }
						end
						local bj = bi()
						local function bk(bl, bm)
							if type(bl) == "string" and type(bm) == "function" then
								S.Remotes.Modules[bl] = bm
								S.Remotes.ModuleLoaded[bl] = nil
								return _T
							end
							return _F
						end
						local function bl(bm, bn)
							if type(bm) == "string" and bn ~= nil then
								S.Remotes.ModuleLoaded[bm] = bn
								return _T
							end
							return _F
						end
						local function bm(bn)
							if not aq then
								return nil
							end
							local bo = ba[bn] or { bn }
							local bq = {
								aq:FindFirstChild("Modules"),
								aq:FindFirstChild("Shared"),
								aq:FindFirstChild("Config"),
								aq:FindFirstChild("Configs"),
								aq:FindFirstChild("Data"),
								aq,
							}
							for _, br in _ip(bo) do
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
						local function bn(bo)
							local bq = S.Remotes.ModuleLoaded[bo]
							if bq ~= nil then
								if bq == a9 then
									return nil
								end
								return bq
							end
							local br = S.Remotes.Modules[bo]
							if type(br) == "function" then
								S.Remotes.ModuleLoaded[bo] = a9
								local ok, bs = _pc(br, bn, S.Remotes.ModuleLoaded, S.Remotes.Modules)
								if ok then
									S.Remotes.ModuleLoaded[bo] = bs ~= nil and bs or _F
									return bs
								end
								S.Remotes.ModuleLoaded[bo] = nil
								return nil
							end
							local bs = bm(bo)
							if bs then
								S.Remotes.ModuleLoaded[bo] = a9
								local bt = bj.require(bs)
								if bt ~= nil then
									S.Remotes.ModuleLoaded[bo] = bt
									return bt
								end
								S.Remotes.ModuleLoaded[bo] = nil
							end
							return nil
						end
						local function bo(bq)
							if _tf(bq) ~= "Instance" then
								return _F
							end
							local br = _rg(aG, "fireproximityprompt")
							if type(br) ~= "function" then
								return _F
							end
							local bs = bq:IsA("ProximityPrompt") and bq
								or bq:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not bs then
								return _F
							end
							local ok = _pc(br, bs)
							return ok
						end
						local function bq(br)
							if _tf(br) ~= "Instance" then
								return _F
							end
							local bs = _rg(aG, "fireclickdetector")
							if type(bs) ~= "function" then
								return _F
							end
							local bt = br:IsA("ClickDetector") and br or br:FindFirstChildWhichIsA("ClickDetector", _T)
							if not bt then
								return _F
							end
							local ok = _pc(bs, bt)
							return ok
						end
						local function br(bs)
							local bt = aW(av)
							if not bt or _tf(bs) ~= "Instance" then
								return _F
							end
							local bu = _rg(aG, "firetouchinterest")
							if type(bu) ~= "function" then
								return _F
							end
							local bw = bs:IsA("BasePart") and bs or bs:FindFirstChildWhichIsA("BasePart", _T)
							if not bw then
								return _F
							end
							local ok = _pc(bu, bt, bw, 0)
							_tkw()
							_pc(bu, bt, bw, 1)
							return ok
						end
						local function bs(bt)
							local bu
							if _tf(bt) == "Instance" then
								bu = bt
							elseif type(bt) == "function" then
								local bw, bx = _pc(bt)
								if bw then
									bu = bx
								end
							end
							if _tf(bu) ~= "Instance" then
								return _F
							end
							local bw = _rg(aG, "getconnections")
							if type(bw) ~= "function" then
								return _F
							end
							local bx, by = _pc(bw, bu.Activated)
							if not bx or type(by) ~= "table" then
								return _F
							end
							local bz = _F
							for _, bA in _ip(by) do
								if bA then
									local bB = _pc(function()
										if type(bA.Fire) == "function" then
											bA:Fire()
										elseif type(bA.Function) == "function" then
											bA.Function()
										end
									end)
									if bB then
										bz = _T
									end
								end
							end
							if bz then
								_tkw(0.25)
							end
							return bz
						end
						local function bt(bu, bw, bx)
							local by = (type(bu) == "string" and bu ~= "") and bu
								or ah.SelectedThrowCoin
								or "Basic Coin"
							local bz = (type(bw) == "string" and bw ~= "") and bw or ak
							local bA = _tn(bx) or 3
							local ok, bB = bf("CoinLanded", bA, bz, by)
							if ok then
								S.Data.ThrowCount = (S.Data.ThrowCount or 0) + 1
								S.Hooks.LastThrowAt = aL()
								if ah.DoubleThrow then
									local bC = bf("CoinLanded", bA, bz, by)
									if bC then
										S.Data.ThrowCount = (S.Data.ThrowCount or 0) + 1
									end
								end
							end
							return ok, bB
						end
						local function bu()
							local bw = nil
							if type(ay) == "function" then
								local bx, by = _pc(ay)
								if bx and type(by) == "string" and by ~= "" then
									bw = by
								end
							end
							if not bw and type(aE.GetBestOwnedCoin) == "function" then
								bw = aE.GetBestOwnedCoin()
							end
							return bt(bw or "Basic Coin")
						end
						local function bw(bx)
							local by = bd("SyncCoins")
							if not by then
								if type(az) == "function" then
									_pc(az)
									return _T
								end
								return _F, "SyncCoins_missing"
							end
							local bz = nil
							local bA = _F
							if _tf(by) == "Instance" and by:IsA("RemoteEvent") and by.OnClientEvent then
								by.OnClientEvent:Once(function(bB)
									if type(bB) == "table" and #bB > 0 then
										bz = bB
										ah.OwnedCoins = bB
										ah.AvailableCoins = bB
										S.Data.LastSyncedCoins = bB
										S.Data.SyncCount = (S.Data.SyncCount or 0) + 1
										S.Hooks.LastSyncAt = aL()
										if ae and ae.Options then
											if ae.Options.ThrowCoinSelect and ae.Options.ThrowCoinSelect.SetValues then
												_pc(
													ae.Options.ThrowCoinSelect.SetValues,
													ae.Options.ThrowCoinSelect,
													bB
												)
											end
											if ae.Options.BuyCoinSelect and ae.Options.BuyCoinSelect.SetValues then
												_pc(ae.Options.BuyCoinSelect.SetValues, ae.Options.BuyCoinSelect, bB)
											end
										end
									end
									bA = _T
								end)
							end
							local ok = bf("SyncCoins")
							if bx and ok then
								local bB = aL() + 1.0
								while not bA and aL() < bB and not S.Unloaded do
									_tkw(0.05)
								end
							end
							return ok, bz
						end
						local function bx()
							local ok, by = bf("SellAll")
							if ok then
								S.Data.SellCount = (S.Data.SellCount or 0) + 1
								S.Hooks.LastSellAt = aL()
							end
							return ok, by
						end
						local function by(bz)
							local bA = (type(bz) == "string" and bz ~= "") and bz or ah.SelectedBuyCoin or "Basic Coin"
							local ok, bB = bf("BuyCoin", bA)
							if ok then
								S.Data.BuyCount = (S.Data.BuyCount or 0) + 1
								S.Hooks.LastBuyAt = aL()
							end
							return ok, bB
						end
						local function bz(bA)
							local bB = ah.AvailableCoins or al
							local bC = _tn(bA) or 0.1
							local bD = 0
							for _, bE in _ip(bB) do
								if S.Unloaded or (ae and ae.Unloaded) then
									break
								end
								if by(bE) then
									bD += 1
								end
								_tkw(bC)
							end
							return bD > 0, bD
						end
						local function bA()
							if type(aE.GetBestAffordableCoin) ~= "function" then
								return _F, "reader_unavailable"
							end
							local bB = aE.GetBestAffordableCoin(_T)
							if type(bB) == "string" and bB ~= "" then
								return by(bB)
							end
							return _F, "no_affordable_upgrade_coin"
						end
						local function bB(bC)
							local bD = (type(bC) == "string" and bC ~= "") and bC or "Luck Multiplier"
							local ok, bE = bf("RequestUpgrade", bD)
							if ok then
								S.Data.UpgradeCount = (S.Data.UpgradeCount or 0) + 1
								S.Hooks.LastUpgradeAt = aL()
							end
							return ok, bE
						end
						local function bC()
							return bB("Luck Multiplier")
						end
						local function bD()
							return bB("Value Multiplier")
						end
						local function bE(bF)
							ah.LuckiestGuy = bF == _T
							if not av then
								return _F
							end
							if ah.LuckiestGuy then
								if ah.OrigMoreLuck == nil then
									ah.OrigMoreLuck = av:GetAttribute("MoreLuck")
								end
								if ah.OrigInsaneLuck == nil then
									ah.OrigInsaneLuck = av:GetAttribute("InsaneLuck")
								end
								_pc(av.SetAttribute, av, "MoreLuck", _T)
								_pc(av.SetAttribute, av, "InsaneLuck", _T)
							else
								_pc(av.SetAttribute, av, "MoreLuck", ah.OrigMoreLuck or _F)
								_pc(av.SetAttribute, av, "InsaneLuck", ah.OrigInsaneLuck or _F)
							end
							return _T
						end
						local function bF(bG)
							ah.DoubleThrow = bG == _T
							if not av then
								return _F
							end
							if ah.DoubleThrow then
								if ah.OrigDoubleThrow == nil then
									ah.OrigDoubleThrow = av:GetAttribute("DoubleThrow")
								end
								_pc(av.SetAttribute, av, "DoubleThrow", _T)
							else
								_pc(av.SetAttribute, av, "DoubleThrow", ah.OrigDoubleThrow or _F)
							end
							return _T
						end
						local function bG(bH, bI)
							ah.SpoofStreak = bH == _T
							if not av then
								return _F
							end
							local bJ = _tn(bI) or _tn(ah.SpoofStreakValue) or 100
							if ah.SpoofStreak then
								if ah.OrigStreak == nil then
									ah.OrigStreak = av:GetAttribute("Streak")
								end
								_pc(av.SetAttribute, av, "Streak", bJ)
							else
								_pc(av.SetAttribute, av, "Streak", ah.OrigStreak or 1)
							end
							return _T
						end
						aD.Catalog = a_
						aD.KnownModulePaths = ba
						aD.IdentityBridge = bj
						aD.ResolveRemote = bd
						aD.ResolveSignal = be
						aD.Fire = bf
						aD.Invoke = bh
						aD.RegisterModule = bk
						aD.RegisterModuleValue = bl
						aD.RequireModule = bn
						aD.FirePrompt = bo
						aD.FireClick = bq
						aD.FireTouch = br
						aD.TriggerButtonConnections = bs
						aD.ThrowCoin = bt
						aD.ThrowBestCoin = bu
						aD.SyncCoins = bw
						aD.SellAll = bx
						aD.BuyCoin = by
						aD.BuyAllCoins = bz
						aD.BuyBestAffordableCoin = bA
						aD.RequestUpgrade = bB
						aD.UpgradeLuck = bC
						aD.UpgradeValue = bD
						aD.SetLuckAttributes = bE
						aD.SetDoubleThrow = bF
						aD.SetStreakAttribute = bG
					end
					do
						local function a9(fn, a_, ...)
							if type(fn) ~= "function" then
								return _F, "invalid callback"
							end
							local ba = table.pack(...)
							local ok, bc = _xp(function()
								return fn(table.unpack(ba, 1, ba.n))
							end, function(bd)
								return _ts(bd)
							end)
							if not ok then
								local bd = _ts(bc)
								if not bd:find("zero script stopped", 1, _T) then
									if type(a_) == "function" then
										_pc(a_, bd)
									end
								end
							end
							return ok, bc
						end
						local function a_()
							local ba = _rg(aG, "getgc")
							if type(ba) ~= "function" then
								return 0
							end
							local ok, bc = _pc(ba, _T)
							if not ok or type(bc) ~= "table" then
								return 0
							end
							local bd = 0
							for _, be in _ip(bc) do
								if type(be) == "table" and be ~= ah and be ~= S and be ~= S.Hooks and be ~= S.Data then
									local bf, bh = _pc(rawget, be, "AutoThrowSelected")
									local bi, bj = _pc(rawget, be, "AutoSell")
									local bk, bl = _pc(rawget, be, "LuckiestGuy")
									if bf and bh ~= nil and bi and bj ~= nil and bk and bl ~= nil then
										for k, v in _pr(be) do
											if type(v) == "boolean" then
												_pc(rawset, be, k, _F)
											end
										end
										bd += 1
									end
								end
							end
							return bd
						end
						local function ba()
							local bc = _rg(aG, "getconnections")
							if type(bc) ~= "function" or not a1 then
								return 0
							end
							local bd = 0
							_pc(function()
								local be = a1.Error
								if not be then
									return
								end
								local bf = bc(be)
								if type(bf) ~= "table" then
									return
								end
								for _, bh in _ip(bf) do
									if bh then
										local bi = _pc(function()
											if type(bh.Disable) == "function" then
												bh:Disable()
											elseif type(bh.Disconnect) == "function" then
												bh:Disconnect()
											end
										end)
										if bi then
											bd += 1
											_tin(S.Hooks.DisabledConnections, bh)
										end
									end
								end
							end)
							return bd
						end
						local function bc()
							for _, bd in _ip(S.Hooks.DisabledConnections) do
								_pc(function()
									if bd and type(bd.Enable) == "function" then
										bd:Enable()
									end
								end)
							end
							table.clear(S.Hooks.DisabledConnections)
						end
						local function bd(be, bf)
							if S.Hooks.Installed.LogWatcher then
								return S.Hooks.LogConn
							end
							if not a0 or not a0.MessageOut then
								return nil
							end
							S.Hooks.Installed.LogWatcher = _T
							local bh = _ts(be or "Zero")
							local bi = a0.MessageOut:Connect(function(bj, bk)
								if S.Unloaded then
									return
								end
								if bk == Enum.MessageType.MessageError then
									local bl = _ts(bj or "")
									if bl:find(bh, 1, _T) and not bl:find("zero script stopped", 1, _T) then
										if type(bf) == "function" then
											_pc(bf, bl)
										end
									end
								end
							end)
							S.Hooks.LogConn = aP(bi)
							return bi
						end
						local function be()
							if S.Hooks.Installed.GuiServiceGuard then
								return _T
							end
							if not a4 then
								return _F
							end
							S.Hooks.Installed.GuiServiceGuard = _T
							_pc(function()
								if a4.ErrorMessageChanged then
									local bf = a4.ErrorMessageChanged:Connect(function()
										if S.Unloaded then
											return
										end
										local bh, bi = _pc(function()
											return a4:GetErrorCode()
										end)
										if bh and bi ~= nil and bi ~= Enum.ConnectionError.OK then
											S.Hooks.LastGuiErrorCode = _ts(bi)
										end
									end)
									S.Hooks.GuiErrorConn = aP(bf)
								end
								if a4.MenuOpened then
									local bf = a4.MenuOpened:Connect(function()
										if not S.Unloaded then
											S.Hooks.GameMenuOpen = _T
										end
									end)
									S.Hooks.GuiMenuOpenConn = aP(bf)
								end
								if a4.MenuClosed then
									local bf = a4.MenuClosed:Connect(function()
										if not S.Unloaded then
											S.Hooks.GameMenuOpen = _F
										end
									end)
									S.Hooks.GuiMenuCloseConn = aP(bf)
								end
							end)
							return _T
						end
						local function bf(bh)
							if type(bh) == "function" then
								S.Hooks.OnChattedCallback = bh
							end
							if S.Hooks.Installed.Chatted then
								return S.Hooks.ChattedConn
							end
							if not av then
								return nil
							end
							local bi, bj = _pc(function()
								return av.Chatted
							end)
							if not bi or not bj then
								return nil
							end
							S.Hooks.Installed.Chatted = _T
							local bk = bj:Connect(function(bl)
								if S.Unloaded then
									return
								end
								local bm = _ts(bl or "")
								S.Hooks.LastChattedAt = aL()
								S.Hooks.LastChattedMsg = bm
								if type(S.Hooks.OnChattedCallback) == "function" then
									am("ChattedCallback", S.Hooks.OnChattedCallback, bm)
								end
							end)
							S.Hooks.ChattedConn = aP(bk)
							return bk
						end
						local function bh(bi, bj, bk)
							local bl = S.Hooks.TrafficLog
							bl[#bl + 1] = { t = aL(), remote = _ts(bi), method = _ts(bj), argc = bk and bk.n or 0 }
							local bm = _tn(S.Hooks.MaxTrafficLog) or 240
							while #bl > bm do
								_trm(bl, 1)
							end
						end
						local function bi()
							return S.Hooks.TrafficLog
						end
						local function bj()
							if S.Hooks.Installed.Namecall or ah.HookInstalled then
								ah.HookInstalled = _T
								return _T
							end
							local bk = _rg(aG, "hookmetamethod")
							local bl = _rg(aG, "getnamecallmethod")
							local bm = _rg(aG, "newcclosure")
							local bn = _rg(aG, "checkcaller")
							if type(bk) ~= "function" or type(bl) ~= "function" then
								return _F
							end
							ah.HookInstalled = _T
							S.Hooks.Installed.Namecall = _T
							local ok = am("InstallNamecallHooks", function()
								local bo
								local bq = bm(function(self, ...)
									local br = _ts(bl() or "")
									local bs = an("AntiKick", _F)
									if bs and not S.Unloaded and not (ae and ae.Unloaded) then
										if self == av and not bn() and br:lower() == "kick" then
											local bt = _sl(1, ...)
											local bu = (bt ~= nil and _ts(bt) ~= "") and _ts(bt)
												or "Kicked (no reason given)"
											S.Hooks.LastBlockedKick = bu
											aN("Blocked a kick: " .. bu, 3, "Info")
											return nil
										end
									end
									if not S.Unloaded and _tf(self) == "Instance" then
										if
											(br == "FireServer" or br == "InvokeServer")
											and (self:IsA("RemoteEvent") or self:IsA("RemoteFunction"))
										then
											local bt = table.pack(...)
											bh(self.Name, br, bt)
											local bu = self.Name
											if bu == "CoinLanded" then
												S.Hooks.LastThrowAt = aL()
											elseif bu == "SellAll" then
												S.Hooks.LastSellAt = aL()
											elseif bu == "BuyCoin" then
												S.Hooks.LastBuyAt = aL()
											elseif bu == "RequestUpgrade" then
												S.Hooks.LastUpgradeAt = aL()
											elseif bu == "SyncCoins" then
												S.Hooks.LastSyncAt = aL()
											end
										end
									end
									return bo(self, ...)
								end)
								bo = bk(game, "__namecall", bq)
								S.Hooks.Originals.Namecall = bo
							end)
							return ok
						end
						local function bk()
							if S.Hooks.Installed.RequireHook then
								return _T
							end
							local bl = _rg(aG, "hookfunction")
							local bm = _rg(aG, "newcclosure")
							local bn = _rg(aG, "require") or _rg(_G, "require")
							if type(bl) ~= "function" or type(bn) ~= "function" then
								return _F
							end
							S.Hooks.Installed.RequireHook = _T
							local ok = am("InstallRequireHook", function()
								local bo
								bo = bl(
									bn,
									bm(function(bq, ...)
										local br = bo(bq, ...)
										if
											not S.Unloaded
											and _tf(bq) == "Instance"
											and bq:IsA("ModuleScript")
											and type(br) == "table"
										then
											local bs = bq.Name
											if
												aD.KnownModulePaths[bs]
												or bs:find("Coin")
												or bs:find("Progression")
												or bs:find("Upgrade")
												or bs:find("Quest")
											then
												S.Remotes.ModuleLoaded[bs] = br
											end
										end
										return br
									end)
								)
								S.Hooks.Originals.Require = bo
							end)
							return ok
						end
						local function bl()
							if S.Hooks.Installed.ClientRemotes then
								return _T
							end
							S.Hooks.Installed.ClientRemotes = _T
							local bm = aD.ResolveRemote("SyncCoins", "RemoteEvent")
							if _tf(bm) == "Instance" and bm:IsA("RemoteEvent") and bm.OnClientEvent then
								local bn = bm.OnClientEvent:Connect(function(bo)
									if S.Unloaded then
										return
									end
									if type(bo) == "table" and #bo > 0 then
										ah.OwnedCoins = bo
										ah.AvailableCoins = bo
										S.Data.LastSyncedCoins = bo
										S.Data.SyncCount = (S.Data.SyncCount or 0) + 1
										S.Hooks.LastSyncAt = aL()
									end
								end)
								S.Hooks.SyncCoinsConn = aP(bn)
							end
							local bn = aD.ResolveRemote("ThrowRejected", "RemoteEvent")
							if _tf(bn) == "Instance" and bn:IsA("RemoteEvent") and bn.OnClientEvent then
								local bo = bn.OnClientEvent:Connect(function(bq)
									if S.Unloaded then
										return
									end
									S.Data.ThrowsRejected = (S.Data.ThrowsRejected or 0) + 1
									S.Hooks.LastThrowRejectedAt = aL()
									S.Hooks.LastThrowRejectReason = _ts(bq or "rejected")
								end)
								S.Hooks.ThrowRejectedConn = aP(bo)
							end
							local bo = aD.ResolveRemote("DataLoaded", "RemoteEvent")
							if _tf(bo) == "Instance" and bo:IsA("RemoteEvent") and bo.OnClientEvent then
								local bq = bo.OnClientEvent:Connect(function(br)
									if S.Unloaded then
										return
									end
									S.Data.DataLoadedAt = aL()
									if type(br) == "table" then
										S.Data.LastDataPayload = br
									end
								end)
								S.Hooks.DataLoadedConn = aP(bq)
							end
							return _T
						end
						local function bm()
							local bn = { Modules = {}, CoinTables = {}, UpgradeTables = {} }
							local bo = _rg(aG, "getgc")
							if type(bo) ~= "function" then
								return bn
							end
							local ok, bq = _pc(bo, _T)
							if not ok or type(bq) ~= "table" then
								return bn
							end
							for _, br in _ip(bq) do
								if type(br) == "table" then
									local bs, bt = _pc(rawget, br, "Coins")
									if bs and type(bt) == "table" and next(bt) ~= nil then
										bn.Modules.ProgressionModule = br
										bn.CoinTables[#bn.CoinTables + 1] = bt
										S.Data.ProgressionModule = br
										aD.RegisterModuleValue("ProgressionModule", br)
									end
									local bu, bw = _pc(rawget, br, "Basic Coin")
									if
										bu
										and type(bw) == "table"
										and (_rg(bw, "Cost") ~= nil or _rg(bw, "Luck") ~= nil)
									then
										bn.CoinTables[#bn.CoinTables + 1] = br
										S.Data.CoinCatalog = br
										aD.RegisterModuleValue("CoinsModule", br)
									end
									local bx, by = _pc(rawget, br, "Luck Multiplier")
									local bz, bA = _pc(rawget, br, "Value Multiplier")
									if (bx and type(by) == "table") or (bz and type(bA) == "table") then
										bn.UpgradeTables[#bn.UpgradeTables + 1] = br
										S.Data.UpgradeCatalog = br
										aD.RegisterModuleValue("UpgradesModule", br)
									end
								end
							end
							return bn
						end
						local function bn()
							S.Unloaded = _T
							if type(ah) == "table" then
								for k, v in _pr(ah) do
									if type(v) == "boolean" then
										ah[k] = _F
									end
								end
							end
							for bo in _pr(ai) do
								ao(bo)
							end
							for _, bo in _ip(S.TempConnections) do
								_pc(function()
									if bo and type(bo.Disconnect) == "function" then
										bo:Disconnect()
									end
								end)
							end
							table.clear(S.TempConnections)
							bc()
							if type(aF.Toolkit) == "table" and type(aF.Toolkit.cleanup) == "function" then
								_pc(aF.Toolkit.cleanup)
							end
							if av then
								if ah.OrigMoreLuck ~= nil then
									_pc(av.SetAttribute, av, "MoreLuck", ah.OrigMoreLuck)
								end
								if ah.OrigInsaneLuck ~= nil then
									_pc(av.SetAttribute, av, "InsaneLuck", ah.OrigInsaneLuck)
								end
								if ah.OrigDoubleThrow ~= nil then
									_pc(av.SetAttribute, av, "DoubleThrow", ah.OrigDoubleThrow)
								end
								if ah.OrigStreak ~= nil then
									_pc(av.SetAttribute, av, "Streak", ah.OrigStreak)
								end
							end
							local bo = aX(av)
							if bo then
								_pc(function()
									bo.WalkSpeed = ah.OrigWalkSpeed or 16
									bo.NameDisplayDistance = 100
									bo.HealthDisplayDistance = 100
								end)
							end
							local bq = aV(av)
							if bq then
								local br = bq:FindFirstChild("Head")
								if br then
									local bs = br:FindFirstChild("title")
									if bs then
										_pc(function()
											bs.Enabled = _T
										end)
									end
								end
								local bs = bq:FindFirstChild("HeadScale")
								if bs and bs:IsA("NumberValue") and ah.BigHeadActive then
									_pc(function()
										bs.Value = 1
									end)
								end
							end
							ah.BigHeadActive = _F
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
							if S.Framework.WeatherLayer and _tf(S.Framework.WeatherLayer) == "Instance" then
								_pc(function()
									S.Framework.WeatherLayer:Destroy()
								end)
								S.Framework.WeatherLayer = nil
							end
							if S.Framework.TipGui and _tf(S.Framework.TipGui) == "Instance" then
								_pc(function()
									S.Framework.TipGui:Destroy()
								end)
								S.Framework.TipGui = nil
							end
						end
						aC.RunProtected = a9
						aC.CleanupPreviousScriptState = a_
						aC.DisableErrorConnections = ba
						aC.RestoreErrorConnections = bc
						aC.InstallLogWatcher = bd
						aC.InstallGuiServiceGuard = be
						aC.InstallChattedHook = bf
						aC.RecordRemoteTraffic = bh
						aC.GetTrafficLog = bi
						aC.InstallNamecallHooks = bj
						aC.InstallRequireHook = bk
						aC.InstallClientRemoteListeners = bl
						aC.ScanGCForThrowACoinSystems = bm
						aC.UnloadAllHooks = bn
					end
					do
						local function a9(a_)
							if type(a_) == "number" then
								return a_
							end
							local ba = _ts(a_ or ""):lower():gsub("[,%s%$]+", "")
							local bc, bd = ba:match("^([%-%d%.]+)([a-z]*)$")
							local n = _tn(bc)
							if not n then
								return 0
							end
							local be = {
								k = 1e3,
								m = 1e6,
								b = 1e9,
								t = 1e12,
								qa = 1e15,
								qi = 1e18,
								sx = 1e21,
								sp = 1e24,
								oc = 1e27,
								no = 1e30,
								dc = 1e33,
							}
							return n * (be[bd] or 1)
						end
						local function a_()
							if type(S.Data.ProgressionModule) == "table" then
								return S.Data.ProgressionModule
							end
							local ba = aD.RequireModule("ProgressionModule")
							if type(ba) == "table" then
								S.Data.ProgressionModule = ba
							end
							return ba
						end
						local function ba()
							if type(S.Data.CoinCatalog) == "table" and next(S.Data.CoinCatalog) ~= nil then
								return S.Data.CoinCatalog
							end
							local bc = aD.RequireModule("CoinsModule")
							if type(bc) == "table" then
								S.Data.CoinCatalog = bc
								return bc
							end
							local bd = a_()
							if type(bd) == "table" and type(bd.Coins) == "table" then
								S.Data.CoinCatalog = bd.Coins
								return bd.Coins
							end
							return nil
						end
						local function bc()
							if type(S.Data.UpgradeCatalog) == "table" and next(S.Data.UpgradeCatalog) ~= nil then
								return S.Data.UpgradeCatalog
							end
							local bd = aD.RequireModule("UpgradesModule")
							if type(bd) == "table" then
								S.Data.UpgradeCatalog = bd
								return bd
							end
							local be = a_()
							if type(be) == "table" and type(be.Upgrades) == "table" then
								S.Data.UpgradeCatalog = be.Upgrades
								return be.Upgrades
							end
							return nil
						end
						local function bd(be)
							local p = be or av
							if _tf(p) ~= "Instance" then
								return 0
							end
							local bf = p:FindFirstChild("leaderstats")
							if bf then
								for _, bh in _ip({ "Cash", "Money", "Coins", "Balance" }) do
									local bi = bf:FindFirstChild(bh)
									if bi then
										local bj, bk = _pc(function()
											return bi.Value
										end)
										if bj and bk ~= nil then
											return a9(bk)
										end
									end
								end
							end
							for _, bh in _ip({ "Cash", "Money", "Coins" }) do
								local bi = p:GetAttribute(bh)
								if bi ~= nil then
									local bj = a9(bi)
									if bj > 0 then
										return bj
									end
								end
							end
							return 0
						end
						local function be(bf)
							local p = bf or av
							local bh = {}
							if _tf(p) ~= "Instance" then
								return bh
							end
							local bi = p:FindFirstChild("leaderstats")
							if not bi then
								return bh
							end
							for _, bj in _ip(bi:GetChildren()) do
								if bj:IsA("ValueBase") then
									local bk, bl = _pc(function()
										return bj.Value
									end)
									if bk then
										bh[bj.Name] = bl
									end
								end
							end
							return bh
						end
						local function bf(bh)
							local p = bh or av
							local bi = {}
							if _tf(p) ~= "Instance" then
								return bi
							end
							local bj, bk = _pc(p.GetAttributes, p)
							if bj and type(bk) == "table" then
								for k, v in _pr(bk) do
									bi[k] = v
								end
							end
							return bi
						end
						local function bh()
							local bi = ba()
							local bj = {}
							if type(bi) == "table" then
								for bk, bl in _pr(bi) do
									if type(bk) == "string" and type(bl) == "table" then
										_tin(
											bj,
											{
												name = bk,
												cost = _tn(bl.Cost or bl.Price or bl.cost or bl.price) or 0,
												luck = _tn(bl.Luck or bl.luck or bl.Multiplier or bl.Value) or 0,
												order = _tn(bl.Order or bl.order or bl.Tier) or 0,
												raw = bl,
											}
										)
									end
								end
							end
							if #bj == 0 then
								for bk, bl in _ip(ah.AvailableCoins or al) do
									_tin(
										bj,
										{ name = bl, cost = bk == 1 and 0 or (100 * (bk ^ 2)), luck = bk, order = bk, raw = {} }
									)
								end
							end
							table.sort(bj, function(a, b)
								if a.luck ~= b.luck then
									return a.luck < b.luck
								end
								if a.cost ~= b.cost then
									return a.cost < b.cost
								end
								return a.order < b.order
							end)
							return bj
						end
						local function bi()
							local bj = {}
							for _, bk in _ip(ah.OwnedCoins or {}) do
								if type(bk) == "string" and bk ~= "" then
									bj[bk] = _T
								end
							end
							if av then
								local bk = av:FindFirstChild("Coins") or av:FindFirstChild("OwnedCoins")
								if bk then
									for _, ch in _ip(bk:GetChildren()) do
										if ch:IsA("BoolValue") then
											if ch.Value then
												bj[ch.Name] = _T
											end
										else
											bj[ch.Name] = _T
										end
									end
								end
							end
							return bj
						end
						local function bj()
							local bk = ah.OwnedCoins or {}
							local bl = bh()
							local bm = {}
							for bn, bo in _ip(bl) do
								bm[bo.name] = bo.luck > 0 and bo.luck or bn
							end
							local bn = nil
							local bo = -1
							for bq, br in _ip(bk) do
								if type(br) == "string" and br ~= "" then
									local bs = bm[br] or bq
									if bs >= bo then
										bo = bs
										bn = br
									end
								end
							end
							if bn then
								return bn
							end
							return ah.SelectedThrowCoin or "Basic Coin"
						end
						local function bk(bl)
							local bm = bd(av)
							local bn = bl and bi() or {}
							local bo = ba()
							local bq = nil
							local br = -1
							if type(bo) == "table" then
								for bs, bt in _pr(bo) do
									if type(bs) == "string" and type(bt) == "table" and not bn[bs] then
										local bu = _tn(bt.Cost or bt.Price or bt.cost or bt.price) or 0
										local bw = _tn(bt.Luck or bt.luck or bt.Multiplier or 0) or 0
										if bu > 0 and bu <= bm and br < bw then
											br = bw
											bq = bs
										end
									end
								end
							end
							return bq, br, bm
						end
						local function bl()
							local bm = bf(av)
							local bn = be(av)
							return {
								luckMultiplier = _tn(
									bm.LuckMultiplier or bm["Luck Multiplier"] or bn["Luck Multiplier"]
								) or 0,
								valueMultiplier = _tn(
									bm.ValueMultiplier or bm["Value Multiplier"] or bn["Value Multiplier"]
								) or 0,
								streak = _tn(bm.Streak) or 1,
								moreLuck = bm.MoreLuck == _T,
								insaneLuck = bm.InsaneLuck == _T,
								doubleThrow = bm.DoubleThrow == _T,
							}
						end
						local function bm(bn)
							local n = _mx(0, _mf(_tn(bn) or 0))
							if n < 60 then
								return _ts(n) .. "s"
							end
							if n < 3600 then
								return _sf("%dm %02ds", _mf(n / 60), n % 60)
							end
							return _sf("%dh %02dm", _mf(n / 3600), _mf((n % 3600) / 60))
						end
						local function bn(bo)
							local bq = _mx(0, _mf(aL() - (S.Hooks.SessionStartedAt or aL())))
							if bo then
								return bm(bq)
							end
							local br = _mf(bq / 3600)
							local bs = _mf((bq % 3600) / 60)
							local bt = bq % 60
							if br > 0 then
								return _sf("%dh %dm", br, bs)
							elseif bs > 0 then
								return _sf("%dm %ds", bs, bt)
							end
							return _sf("%ds up", bt)
						end
						local function bo()
							local bq = bl()
							return {
								uptime = bn(_T),
								cash = bd(av),
								bestCoin = bj(),
								ownedCount = #(ah.OwnedCoins or {}),
								throwCount = S.Data.ThrowCount or 0,
								throwsRejected = S.Data.ThrowsRejected or 0,
								sellCount = S.Data.SellCount or 0,
								buyCount = S.Data.BuyCount or 0,
								upgradeCount = S.Data.UpgradeCount or 0,
								streak = bq.streak,
								moreLuck = bq.moreLuck,
								insaneLuck = bq.insaneLuck,
								doubleThrow = bq.doubleThrow,
							}
						end
						local function bq(br)
							if _tf(br) ~= "Instance" or not br:IsA("ValueBase") then
								return nil
							end
							local ok, bs = _pc(function()
								return br.Value
							end)
							if not ok or bs == nil then
								return nil
							end
							if _tf(bs) == "Instance" then
								return bs:GetFullName()
							end
							return _ts(bs):sub(1, 60)
						end
						local function br(bs, bt, bu)
							if _tf(bs) ~= "Instance" or _tf(bt) ~= "Instance" or _tf(bu) ~= "Instance" then
								return nil
							end
							if bu == bs then
								return bt
							end
							local bw = {}
							local bx = bu
							while bx and bx ~= bs do
								_tin(bw, 1, bx)
								bx = bx.Parent
							end
							if bx ~= bs then
								return nil
							end
							local by = bt
							for _, bz in _ip(bw) do
								local bA = nil
								for _, bB in _ip(by:GetChildren()) do
									if bB.Name == bz.Name and bB.ClassName == bz.ClassName then
										bA = bB
										break
									end
								end
								if not bA then
									return nil
								end
								by = bA
							end
							return by
						end
						local function bs(bt)
							if _tf(bt) == "Instance" then
								return bt
							end
							local bu = game
							for bw in _ts(bt or ""):gmatch("[^%./\\]+") do
								if not bu then
									return nil
								end
								bu = bu:FindFirstChild(bw)
							end
							return bu
						end
						local function bt(bu, bw, bx)
							if type(bu) ~= "table" or not bw then
								return bu
							end
							table.sort(bu, function(a, b)
								local by = type(a) == "table" and a[bw] or nil
								local bz = type(b) == "table" and b[bw] or nil
								local bA = _tn(by)
								local bB = _tn(bz)
								local bC, bD
								if bA and bB then
									bC, bD = bA, bB
								else
									bC = _ts(by or "")
									bD = _ts(bz or "")
								end
								if bx then
									return bC > bD
								end
								return bC < bD
							end)
							return bu
						end
						local function bu(bw)
							if type(bw) ~= "table" then
								if bw ~= nil then
									return { [bw] = _T }
								end
								return {}
							end
							local bx = {}
							for k, v in _pr(bw) do
								if type(k) == "number" then
									if v ~= nil then
										bx[v] = _T
									end
								elseif v then
									bx[k] = _T
								end
							end
							return bx
						end
						local function bw(bx)
							local by = {}
							if type(bx) ~= "table" then
								return by
							end
							for _, bz in _pr(bx) do
								if type(bz) == "table" and not bz.gone and bz.name ~= nil then
									_tin(by, _ts(bz.name))
								end
							end
							table.sort(by)
							return by
						end
						aE.ParseSuffixNumber = a9
						aE.GetProgressionModule = a_
						aE.GetCoinsModule = ba
						aE.GetUpgradesModule = bc
						aE.GetLeaderstatCash = bd
						aE.GetLeaderstatsSnapshot = be
						aE.GetPlayerAttributesSnapshot = bf
						aE.GetCoinCatalog = bh
						aE.GetOwnedCoinsMap = bi
						aE.GetBestOwnedCoin = bj
						aE.GetBestAffordableCoin = bk
						aE.GetUpgradeLevels = bl
						aE.FormatDuration = bm
						aE.FormatUptime = bn
						aE.GetSessionTelemetry = bo
						aE.ReadValueBaseSafe = bq
						aE.ResolveRelativeInstancePath = br
						aE.ResolveInstanceByDotPath = bs
						aE.SortTableRows = bt
						aE.NormalizeSelectionSet = bu
						aE.CollectActiveSortedNames = bw
					end
					do
						local function a9()
							return S.Framework.Folder .. "/visited_" .. _ts(game.PlaceId) .. ".json"
						end
						local function a_()
							return S.Framework.Folder .. "/rejoin_spot.json"
						end
						local function ba()
							local bc = aR(a9())
							return type(bc) == "table" and bc or {}
						end
						local function bc(bd)
							return aS(a9(), bd or {})
						end
						local function bd(be, bf)
							local bh = (be == "Asc" or be == "Desc") and be or "Asc"
							local bi = _tn(bf) or 100
							local bj = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=%d",
								game.PlaceId,
								bh,
								bi
							)
							local bk, bl = _pc(game.HttpGet, game, bj)
							if not bk or type(bl) ~= "string" then
								local bm, bn = aT({ Url = bj, Method = "GET" })
								if bm and type(bn) == "table" and type(bn.Body) == "string" then
									bl = bn.Body
								else
									return {}
								end
							end
							if not at then
								return {}
							end
							local bm, bn = _pc(at.JSONDecode, at, bl)
							if not bm or type(bn) ~= "table" then
								return {}
							end
							local bo = {}
							for _, bq in _ip(bn.data or {}) do
								if type(bq) == "table" and bq.id and bq.id ~= game.JobId then
									local br = _tn(bq.playing) or 0
									local bs = _tn(bq.maxPlayers) or 0
									if bs > 0 and br < bs then
										_tin(bo, bq)
									end
								end
							end
							return bo
						end
						local function be(bf)
							local bh = _ts(bf or "")
							local bi = bh:match("gameInstanceId=([%x%-]+)")
							if not bi then
								bi = bh:match("^%s*(%x+%-%x+%-%x+%-%x+%-%x+)%s*$")
							end
							if not bi then
								return nil, nil, "That isn't a server link"
							end
							local bj = _tn(bh:match("placeId=(%d+)")) or _tn(bh:match("/games/(%d+)")) or game.PlaceId
							return bj, bi, nil
						end
						local function bf(bh, bi)
							if not as or not av then
								return _F, "TeleportService unavailable"
							end
							local ok, bj = _pc(as.TeleportToPlaceInstance, as, bh or game.PlaceId, bi, av)
							return ok, bj
						end
						local function bh(bi)
							if not as or not av then
								return _F, "TeleportService unavailable"
							end
							local ok, bj = _pc(as.Teleport, as, bi or game.PlaceId, av)
							return ok, bj
						end
						local function bi(bj)
							if S.Framework.HopBusy then
								return _F
							end
							local bk = aL()
							if bk - (S.Framework.LastHopAt or 0) < 5 then
								aN("Cooldown, skipping.", 2, "Info")
								return _F
							end
							S.Framework.LastHopAt = bk
							aN("Hopping servers", 2, "Info")
							local bl = _ts(bj or an("HopTo", ah.HopMode or "Random"))
							local bm = ba()
							local bn = (bl == "Smallest") and "Asc" or "Desc"
							local bo = bd(bn, 100)
							local bq = {}
							local br = os.time() - 900
							for _, bs in _ip(bo) do
								local bt = _tn(bm[bs.id]) or 0
								if bt < br then
									_tin(bq, bs)
								end
							end
							if #bq > 0 then
								bo = bq
							end
							local bs = game.JobId
							if #bo > 0 then
								if bl == "Smallest" then
									table.sort(bo, function(a, b)
										return (_tn(a.playing) or 0) < (_tn(b.playing) or 0)
									end)
								elseif bl == "Lowest Ping" then
									table.sort(bo, function(a, b)
										return (_tn(a.ping) or 9999) < (_tn(b.ping) or 9999)
									end)
								elseif bl == "Fullest" then
									table.sort(bo, function(a, b)
										return (_tn(a.playing) or 0) > (_tn(b.playing) or 0)
									end)
								else
									for i = #bo, 2, -1 do
										local j = math.random(1, i)
										bo[i], bo[j] = bo[j], bo[i]
									end
								end
								S.Framework.HopBusy = _T
								local bt
								local bu = nil
								if as and as.TeleportInitFailed then
									bt = as.TeleportInitFailed:Connect(function(_, bw, bx)
										bu = _ts(bx or bw or "TeleportInitFailed")
									end)
								end
								bm[bs] = os.time()
								local bw = _mn(5, #bo)
								local bx = _F
								for by = 1, bw do
									local bz = bo[by]
									bm[bz.id] = os.time()
									bc(bm)
									aN("Teleporting (" .. _ts(bz.playing or "?") .. " players)...", 3, "Info")
									bu = nil
									local bA, bB = bf(game.PlaceId, bz.id)
									if bA then
										local bC = 0
										while bC < 10 and game.JobId == bs and not bu and not S.Unloaded do
											_tkw(1)
											bC += 1
										end
										if game.JobId ~= bs then
											bx = _T
											break
										end
										local bD = bu or _ts(bB or "timeout")
										aN(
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
										aN(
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
								if bt then
									_pc(function()
										bt:Disconnect()
									end)
								end
								S.Framework.HopBusy = _F
								if bx then
									return _T
								end
								aN("All tries failed, hopping random...", 3, "Warning")
								bh(game.PlaceId)
								return _F
							end
							local bt = nil
							local bu = math.huge
							for id, ts in _pr(bm) do
								local bw = _tn(ts) or 0
								if id ~= bs and bw < bu then
									bu = bw
									bt = id
								end
							end
							if bt then
								bm[bs] = os.time()
								bm[bt] = os.time()
								bc(bm)
								aN("All recent visited, returning to oldest...", 3, "Info")
								local bw, bx = bf(game.PlaceId, bt)
								if bw then
									return _T
								end
								aN("Oldest failed (" .. _ts(bx) .. "), hopping random...", 3, "Warning")
							else
								aN("List empty, hopping random...", 3, "Info")
							end
							bm[bs] = os.time()
							bc(bm)
							bh(game.PlaceId)
							return _F
						end
						local function bj()
							local bk = aW(av)
							if not bk then
								return _F
							end
							local bl = { bk.CFrame:GetComponents() }
							return aS(a_(), { place = game.PlaceId, at = os.time(), cf = bl })
						end
						local function bk()
							local bl = aR(a_())
							if type(bl) ~= "table" or _tn(bl.place) ~= game.PlaceId then
								return _F
							end
							local bm = os.time() - (_tn(bl.at) or 0)
							if bm > 180 or type(bl.cf) ~= "table" or #bl.cf < 12 then
								return _F
							end
							local bn = _rg(aG, "delfile")
							if type(bn) == "function" then
								_pc(bn, a_())
							end
							_tks(function()
								local bo = aW(av)
								local bq = 0
								while not bo and bq < 10 and not S.Unloaded do
									_tkw(0.25)
									bq += 0.25
									bo = aW(av)
								end
								if bo then
									local cf = _cf(table.unpack(bl.cf, 1, 12))
									_pc(function()
										bo.CFrame = cf
									end)
								end
							end)
							return _T
						end
						local function bl()
							bj()
							local bm = aH()
							local bn = type(bm) == "table" and _rg(bm, "AUTOEXEC_CODE")
							local bo = _rg(aG, "queue_on_teleport")
							if type(bo) == "function" and type(bn) == "string" and bn ~= "" then
								_pc(bo, bn)
							end
							if game.PrivateServerId and game.PrivateServerId ~= "" then
								aN("Rejoin failed in private server: use menu to rejoin.", 4, "Warning")
								return _F
							end
							aN("Rejoining", 3, "Info")
							return bf(game.PlaceId, game.JobId)
						end
						local function bm()
							local ok = aU(game.JobId)
							if ae and type(ae.Notify) == "function" then
								_pc(
									ae.Notify,
									ae,
									{
										Title = "Server",
										Description = ok and "Job ID copied" or "Couldn't copy it",
										Type = ok and "Success" or "Error",
									}
								)
							end
							return ok
						end
						local function bn(bo)
							ah.HideName = bo == _T
							local bq = aV(av)
							if not bq then
								return _F
							end
							local br = bq:FindFirstChild("Head")
							if br then
								local bs = br:FindFirstChild("title")
								if bs then
									_pc(function()
										bs.Enabled = not ah.HideName
									end)
								end
							end
							local bs = aX(av)
							if bs then
								_pc(function()
									bs.NameDisplayDistance = ah.HideName and 0 or 100
									bs.HealthDisplayDistance = ah.HideName and 0 or 100
								end)
							end
							return _T
						end
						local function bo(bq)
							local on = bq ~= _F
							ah.BigHead = on
							local br = aV(av)
							if not br then
								return _F, "no character"
							end
							local bs = br:FindFirstChild("HeadScale")
							if bs and bs:IsA("NumberValue") then
								bs.Value = on and 3 or 1
								ah.BigHeadActive = on
								return _T, nil
							end
							return _F, "no head scale (R6 avatar)"
						end
						local function bq()
							if not an("Noclip", _F) then
								return _F
							end
							local br = aV(av)
							if not br then
								return _F
							end
							for _, bs in _ip(br:GetDescendants()) do
								if bs:IsA("BasePart") and bs.CanCollide then
									bs.CanCollide = _F
								end
							end
							return _T
						end
						local function br()
							if not an("WalkSpeedToggle", _F) then
								return _F
							end
							local bs = aX(av)
							if not bs then
								return _F
							end
							local bt = _tn(ah.WalkSpeed) or 32
							if bs.WalkSpeed ~= bt then
								bs.WalkSpeed = bt
							end
							return _T
						end
						local function bs(bt)
							if _tf(bt) ~= "Instance" or not bt:IsA("Player") then
								return _F
							end
							local bu = aW(bt)
							local bw = aW(av)
							if bu and bw then
								bw.CFrame = bu.CFrame * _cf(0, 0, 3)
								bw.AssemblyLinearVelocity = _V3.zero
								return _T
							end
							return _F
						end
						local function bt(bu, bw)
							if _tf(bu) ~= "Instance" then
								return nil
							end
							if _tf(bw) == "Instance" and bw:IsA("BasePart") then
								return bw.CFrame:PointToObjectSpace(bu.Position)
							end
							return bu.Position
						end
						local function bu(bw)
							ah.LowGfx = bw == _T
							if a3 then
								if ah.LowGfx then
									if ah.OrigGlobalShadows == nil then
										ah.OrigGlobalShadows = a3.GlobalShadows
									end
									a3.GlobalShadows = _F
								elseif ah.OrigGlobalShadows ~= nil then
									a3.GlobalShadows = ah.OrigGlobalShadows
									ah.OrigGlobalShadows = nil
								end
							end
							for _, bx in _ip(workspace:GetDescendants()) do
								if
									bx:IsA("ParticleEmitter")
									or bx:IsA("Trail")
									or bx:IsA("Beam")
									or bx:IsA("Sparkles")
								then
									_pc(function()
										bx.Enabled = not ah.LowGfx
									end)
								end
							end
						end
						local function bw(bx, by, bz, bA, bB, bC)
							local bD = _ts(bx or ""):gsub("%s+", "")
							if bD == "" or not bD:find("^https?://") then
								return _F, "invalid_webhook_url"
							end
							if not at then
								return _F, "no_http_service"
							end
							local bE = {
								title = _ts(by or "Throw a Coin"),
								description = _ts(bz or ""),
								color = _tn(bB) or 0x5865F2,
								footer = { text = "Katalyst • Throw a Coin" },
							}
							if type(bA) == "table" and #bA > 0 then
								bE.fields = bA
							end
							if type(bC) == "string" and bC ~= "" then
								bE.thumbnail = { url = bC }
							end
							local bF, bG = _pc(function()
								return DateTime.now():ToIsoDate()
							end)
							if bF and bG then
								bE.timestamp = bG
							end
							local bH = {
								username = "Katalyst",
								avatar_url = "https://cdn.discordapp.com/embed/avatars/0.png",
								embeds = { bE },
							}
							local bI, bJ = _pc(at.JSONEncode, at, bH)
							if not bI then
								return _F, "json_encode_failed"
							end
							local bK, bL = aT({
								Url = bD,
								Method = "POST",
								Headers = { ["Content-Type"] = "application/json" },
								Body = bJ,
							})
							if not bK then
								return _F, _ts(bL)
							end
							return _T, bL
						end
						local function bx()
							if not an("TCStatReports", _F) then
								return _F
							end
							local by = an("TCStatWebhookUrl", ah.TCStatWebhookUrl or "")
							if _ts(by) == "" then
								return _F
							end
							local bz = aE.GetSessionTelemetry()
							local bA = {
								{ name = "Uptime", value = _ts(bz.uptime), inline = _T },
								{ name = "Cash", value = _ts(bz.cash), inline = _T },
								{ name = "Best Coin", value = _ts(bz.bestCoin), inline = _T },
								{ name = "Throws", value = _ts(bz.throwCount), inline = _T },
								{ name = "Sells", value = _ts(bz.sellCount), inline = _T },
								{ name = "Buys / Upgrades", value = _ts(bz.buyCount) .. " / " .. _ts(bz.upgradeCount), inline = _T },
							}
							return bw(
								by,
								"Throw a Coin Session Report",
								_ts(av and av.Name or "Player"),
								bA,
								0x5865F2,
								nil
							)
						end
						aF.ReadVisitedServers = ba
						aF.WriteVisitedServers = bc
						aF.FetchPublicServers = bd
						aF.ParseServerLink = be
						aF.TeleportToInstanceSafe = bf
						aF.TeleportRandomSafe = bh
						aF.HopServer = bi
						aF.SaveRejoinSpot = bj
						aF.RestoreRejoinSpotIfPresent = bk
						aF.RejoinSameSpot = bl
						aF.CopyJobIdToClipboard = bm
						aF.SetHideName = bn
						aF.SetBigHead = bo
						aF.StepNoclip = bq
						aF.StepWalkSpeed = br
						aF.TeleportToPlayer = bs
						aF.GetRelativePoint = bt
						aF.ApplyLowGfx = bu
						aF.SendDiscordWebhook = bw
						aF.SendStatWebhook = bx
					end
					do
						local function a9(a_)
							local ba = _T
							local bc = {}
							local bd = {}
							local be = {}
							local bf = S.Framework.EspObjects
							local function bh(fn)
								return function(...)
									if not ba or S.Unloaded then
										return
									end
									local bi = table.pack(...)
									local ok, bj = _pc(fn, table.unpack(bi, 1, bi.n))
									if not ok and ba then
										local bk = _ts(bj)
										if not bk:find("zero script stopped", 1, _T) and type(a_) == "function" then
											_pc(a_, bk)
										end
									end
								end
							end
							local function bi(bj)
								if bj ~= nil then
									bc[#bc + 1] = bj
								end
								return bj
							end
							local bj = {}
							function bj.alive()
								return ba and not S.Unloaded
							end
							function bj.wait(bk)
								_tkw(bk)
								if ba and not S.Unloaded then
									return
								end
								error("zero script stopped", 2)
							end
							function bj.char()
								return aV(av)
							end
							function bj.root()
								return aW(av)
							end
							function bj.hum()
								return aX(av)
							end
							function bj.pos(bk)
								if _tf(bk) == "Vector3" then
									return bk
								elseif _tf(bk) == "CFrame" then
									return bk.Position
								elseif _tf(bk) == "Instance" then
									local bl = bk
									if bl:IsA("Player") then
										bl = bl.Character
									end
									if not bl then
										return nil
									end
									if bl:IsA("BasePart") then
										return bl.Position
									elseif bl:IsA("Model") then
										local bm, bn = _pc(bl.GetPivot, bl)
										if bm and _tf(bn) == "CFrame" then
											return bn.Position
										end
										return nil
									elseif bl:IsA("Attachment") then
										return bl.WorldPosition
									end
									local bp = bl:FindFirstChildWhichIsA("BasePart", _T)
									return bp and bp.Position or nil
								end
								return nil
							end
							function bj.find(bk, bl)
								local bm = bl or workspace
								if _tf(bm) ~= "Instance" then
									return {}
								end
								local bn = _ts(bk or ""):lower()
								local bo = {}
								for _, bq in _ip(bm:GetDescendants()) do
									if
										(bq:IsA("BasePart") or bq:IsA("Model"))
										and (bn == "" or bq.Name:lower():find(bn, 1, _T))
									then
										_tin(bo, bq)
									end
								end
								return bo
							end
							local function bk(bl)
								if type(bl) == "string" then
									return bj.find(bl)
								elseif _tf(bl) == "Instance" then
									return bl:GetChildren()
								elseif type(bl) == "table" then
									return bl
								end
								return {}
							end
							function bj.nearest(bl, bm)
								local bn = bj.root()
								if not bn then
									return nil
								end
								local bo = _tn(bm) or math.huge
								local bq = nil
								local br = bj.char()
								for _, bs in _ip(bk(bl)) do
									if _tf(bs) == "Instance" then
										local bt = br and (bs == br or bs:IsDescendantOf(br))
										if not bt then
											local bu = bs:FindFirstChildOfClass("Humanoid")
											local bw = bu and bu.Health <= 0
											if not bw then
												local p = bj.pos(bs)
												if p then
													local bx = (p - bn.Position).Magnitude
													if bx < bo then
														bo = bx
														bq = bs
													end
												end
											end
										end
									end
								end
								if bq then
									return bq, bo
								end
								return nil, nil
							end
							function bj.tp(bl, bm)
								local bn = bj.root()
								local p = bj.pos(bl)
								if not bn or not p then
									return _F
								end
								local bo = _tf(bm) == "Vector3" and bm or _vn(0, 3, 0)
								local bq = bn.CFrame.Rotation
								bn.CFrame = _cf(p + bo) * bq
								bn.AssemblyLinearVelocity = _V3.zero
								return _T
							end
							function bj.glide(bl, bm, bn)
								local bo = bj.root()
								local bq = bj.pos(bl)
								if not bo or not bq or not ar then
									return _F
								end
								local br = _mx(0.05, _tn(bm) or 0.5)
								local bs = bo.Position
								local bt = _tf(bn) == "Vector3" and bn or _vn(0, 3, 0)
								local bu = bq + bt
								local bw = os.clock()
								local bx = _F
								local by
								by = ar.RenderStepped:Connect(function()
									if not ba or S.Unloaded or not bo.Parent then
										if by then
											by:Disconnect()
										end
										bx = _T
										return
									end
									local bz = _mn((os.clock() - bw) / br, 1)
									local bA = bo.CFrame.Rotation
									bo.CFrame = _cf(bs:Lerp(bu, bz)) * bA
									bo.AssemblyLinearVelocity = _V3.zero
									if bz >= 1 then
										if by then
											by:Disconnect()
										end
										bx = _T
									end
								end)
								bi(by)
								while not bx and ba and not S.Unloaded do
									_tkw()
								end
								return _T
							end
							function bj.loop(fn, bl)
								local bm = bh(fn)
								_tks(function()
									while ba and not S.Unloaded do
										bm()
										_tkw(_mx(_tn(bl) or 0.1, 0))
									end
								end)
							end
							function bj.frame(fn)
								if not ar or not ar.RenderStepped then
									return nil
								end
								return bi(ar.RenderStepped:Connect(bh(fn)))
							end
							function bj.on(bl, fn)
								if not bl or type(bl.Connect) ~= "function" then
									return nil
								end
								return bi(bl:Connect(bh(fn)))
							end
							function bj.UNESP(bl)
								local bm = bf[bl]
								if bm then
									bf[bl] = nil
									if bm.c then
										_pc(function()
											bm.c:Disconnect()
										end)
									end
									if bm.h then
										_pc(function()
											bm.h:Destroy()
										end)
									end
									if bm.bb then
										_pc(function()
											bm.bb:Destroy()
										end)
									end
								end
							end
							bj.unesp = bj.UNESP
							function bj.esp(bl, bm, bn)
								local bo = bl
								if _tf(bl) == "Instance" and bl:IsA("Player") then
									bo = bl.Character
								end
								if _tf(bo) ~= "Instance" then
									return nil
								end
								bj.UNESP(bo)
								local bq = bn or (ae and ae.Theme and ae.Theme.Accent) or _cr(96, 165, 250)
								local hl = _iw("Highlight")
								hl.FillColor = bq
								hl.OutlineColor = bq
								hl.FillTransparency = 0.65
								hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
								hl.Adornee = bo
								hl.Parent = bo
								local bb = nil
								local br = bo:IsA("BasePart") and bo
									or bo:FindFirstChild("HumanoidRootPart")
									or bo:FindFirstChildWhichIsA("BasePart")
								if br then
									bb = _iw("BillboardGui")
									bb.Size = _uo(140, 24)
									bb.StudsOffset = _vn(0, 3, 0)
									bb.AlwaysOnTop = _T
									bb.Adornee = br
									bb.Parent = br
									local bs = _iw("TextLabel")
									bs.Size = _us(1, 1)
									bs.BackgroundTransparency = 1
									bs.Text = _ts(bm or bo.Name)
									bs.TextColor3 = bq
									bs.TextStrokeTransparency = 0.2
									bs.TextSize = 13
									bs.Font = Enum.Font.GothamBold
									bs.Parent = bb
								end
								local bs = bo.AncestryChanged:Connect(function(_, bt)
									if not bt then
										bj.UNESP(bo)
									end
								end)
								bf[bo] = { h = hl, bb = bb, c = bs }
								return bf[bo]
							end
							function bj.espAll(bl, bm)
								for _, bn in _ip(bk(bl)) do
									bj.esp(bn, bm)
								end
								if _tf(bl) == "Instance" then
									bj.on(bl.ChildAdded, function(bn)
										_tkw(0.1)
										if ba and bn.Parent then
											bj.esp(bn, bm)
										end
									end)
								end
							end
							function bj.espPlayers(bl)
								if not ap then
									return
								end
								local function bm(bn)
									if bn ~= av then
										if bn.Character then
											bj.esp(bn.Character, bl or bn.DisplayName or bn.Name)
										end
										bj.on(bn.CharacterAdded, function(bo)
											_tkw(0.1)
											if ba and bo and bo.Parent then
												bj.esp(bo, bl or bn.DisplayName or bn.Name)
											end
										end)
									end
								end
								for _, bn in _ip(ap:GetPlayers()) do
									bm(bn)
								end
								bj.on(ap.PlayerAdded, bm)
							end
							function bj.prompt(bl)
								return aD.FirePrompt(bl)
							end
							function bj.click(bl)
								return aD.FireClick(bl)
							end
							function bj.touch(bl)
								return aD.FireTouch(bl)
							end
							function bj.make(bl, bm)
								local bn = _iw(bl)
								local bo = nil
								if type(bm) == "table" then
									for k, v in _pr(bm) do
										if k == "Parent" then
											bo = v
										else
											_pc(function()
												bn[k] = v
											end)
										end
									end
								end
								bd[#bd + 1] = bn
								if bo then
									bn.Parent = bo
								end
								return bn
							end
							function bj.gui()
								local bl = _rg(aG, "gethui")
								if type(bl) == "function" then
									local ok, bm = _pc(bl)
									if ok and _tf(bm) == "Instance" then
										return bm
									end
								end
								return aK("CoreGui")
							end
							function bj.notify(bl, bm)
								aN(_ts(bl or ""), _tn(bm) or 4)
							end
							function bj.cleanup(fn)
								if type(fn) == "function" then
									be[#be + 1] = fn
								end
							end
							local function bl()
								ba = _F
								for _, bm in _ip(bc) do
									_pc(function()
										bm:Disconnect()
									end)
								end
								local bm = {}
								for k in _pr(bf) do
									bm[#bm + 1] = k
								end
								for _, k in _ip(bm) do
									bj.UNESP(k)
								end
								for _, bn in _ip(bd) do
									_pc(function()
										bn:Destroy()
									end)
								end
								for _, cb in _ip(be) do
									_pc(cb)
								end
								table.clear(bc)
								table.clear(bd)
								table.clear(be)
							end
							local function bm()
								return #bc == 0 and next(bf) == nil and #bd == 0 and #be == 0
							end
							return bj, bl, bm
						end
						local a_, ba, bc = a9(function(bd)
							aN("Script error: " .. _ts(bd), 4, "Error")
						end)
						aF.CreateToolkit = a9
						aF.Toolkit = a_
						aF.DestroyToolkit = ba
						aF.IsToolkitClean = bc
					end
					do
						local function a9(a_, ba)
							local bc = _iw(a_)
							if type(ba) == "table" then
								local bd = ba.Parent
								for k, v in _pr(ba) do
									if k ~= "Parent" and k ~= "Theme" then
										_pc(function()
											bc[k] = v
										end)
									end
								end
								if bd then
									bc.Parent = bd
								end
							end
							return bc
						end
						local function a_(ba, bc, bd, be)
							if not ba or not aY then
								return nil
							end
							local bf = _tw(_tn(bd) or 0.15, be or Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
							local ok, tw = _pc(aY.Create, aY, ba, bf, bc)
							if ok and tw then
								_pc(tw.Play, tw)
								return tw
							end
							return nil
						end
						local function ba(bc, bd)
							if type(bc) ~= "table" then
								return
							end
							if bc.Main then
								bc.Main.Visible = _F
							end
							if bc.Shadow then
								bc.Shadow.Visible = _F
							end
							if bc.Glow then
								bc.Glow.Visible = _F
							end
							if bc.Scale and bd then
								bc.Scale.Scale = bd
							end
						end
						local function bc(bd, be)
							if type(bd) ~= "table" or not bd.Main then
								return
							end
							local bf = (bd.ScaleTarget and _tn(bd.ScaleTarget.Scale)) or 1
							if be then
								bd.Main.Visible = _T
								if bd.Scale then
									bd.Scale.Scale = bf * 0.96
									a_(bd.Scale, { Scale = bf }, 0.16)
								end
								a_(bd.Main, { GroupTransparency = 0 }, 0.16)
							else
								if bd.Scale then
									a_(bd.Scale, { Scale = bf * 0.96 }, 0.14)
								end
								local tw = a_(bd.Main, { GroupTransparency = 1 }, 0.14)
								if tw and tw.Completed then
									tw.Completed:Once(function()
										if not bd.Visible and bd.Main then
											bd.Main.Visible = _F
										end
									end)
								else
									bd.Main.Visible = _F
								end
							end
						end
						local function bd(be, bf, bh)
							if _tf(be) == "Instance" then
								be.Visible = not bh
							end
							if _tf(bf) == "Instance" then
								a_(bf, { Rotation = bh and -90 or 0 }, 0.2, Enum.EasingStyle.Quint)
							end
						end
						local function be(bf, bh, bi, bj, bk)
							if type(bf) ~= "table" then
								return
							end
							bf.Value = bi
							if _tf(bj) == "Instance" and _tf(bi) == "Color3" then
								bj.BackgroundColor3 = bi
							end
							if ae and type(ae.Flags) == "table" and type(bh) == "string" then
								ae.Flags[bh] = bi
								ae.Changes = (_tn(ae.Changes) or 0) + 1
							end
							if type(bk) == "function" then
								_pc(bk, bi)
							end
							if type(bf.Callbacks) == "table" then
								for _, cb in _pr(bf.Callbacks) do
									if type(cb) == "function" then
										_pc(cb, bi)
									end
								end
							end
						end
						local function bf(bh)
							local bi = bh or ae
							local bj = bi and bi.Theme or {}
							local bk = bj.Accent or _cr(96, 165, 250)
							local bl = bj.Accent2 or bk
							local bm = bi and bi.Gradient or {}
							if bm.Shimmer then
								return ColorSequence.new({
									ColorSequenceKeypoint.new(0, bk),
									ColorSequenceKeypoint.new(0.5, bl),
									ColorSequenceKeypoint.new(1, bk),
								})
							end
							return ColorSequence.new(bk, bl)
						end
						local function bh(bi)
							local bj = bi or ae
							if type(bj) ~= "table" or type(bj.Gradient) ~= "table" then
								return
							end
							local bk = bj.Gradient.Accent
							for bl, bm in _pr(bj.Registry or {}) do
								if _tf(bl) == "Instance" and bl.Parent then
									for bn, bo in _pr(bm or {}) do
										if bo == "Accent" and type(bj.ApplyProp) == "function" then
											_pc(bj.ApplyProp, bl, bn, bk)
										end
									end
								end
							end
							for bl, bm in _pr(bj.AccentHand or {}) do
								if _tf(bl) == "Instance" and bl.Parent then
									if type(bj.ApplyProp) == "function" then
										_pc(bj.ApplyProp, bl, bm, bk)
									end
								else
									bj.AccentHand[bl] = nil
								end
							end
							for bl in _pr(bj.AccentWorn or {}) do
								if _tf(bl) ~= "Instance" or not bl.Parent then
									bj.AccentWorn[bl] = nil
								end
							end
							if type(bj.RunShimmer) == "function" then
								_pc(bj.RunShimmer, bj)
							end
						end
						local function bi(bj)
							local bk = bj or ae
							if type(bk) ~= "table" or bk.Unloaded then
								return
							end
							local bl = bk.Gradient
							if not (bl and bl.Accent and bl.Shimmer) then
								return
							end
							if bk.Window and bk.Window.Visible == _F then
								return
							end
							local bm = _v2((os.clock() * 0.57) % 2 - 0.5, 0)
							for _, bn in _pr(bk.AccentWorn or {}) do
								if _tf(bn) == "Instance" and bn.Enabled then
									bn.Offset = bm
								end
							end
						end
						local function bj(bk, bl, bm)
							if _tf(bk) == "Instance" and bk:IsA("ImageLabel") and bk.Image ~= "" then
								return bk
							end
							return a9(
								"TextLabel",
								{
									Size = _us(1, 1),
									BackgroundTransparency = 1,
									Text = "KATALYST",
									FontFace = (type(bm) == "table" and bm.Bold) or Font.fromEnum(Enum.Font.GothamBold),
									TextSize = 64,
									TextXAlignment = Enum.TextXAlignment.Center,
									TextColor3 = _cn(1, 1, 1),
									Parent = bl,
								}
							)
						end
						local function bk(bl, bm, bn)
							local bo = bn or ae
							local bq = bo and bo.Theme or {}
							if bm == "Hover" then
								return a_(bl, { BackgroundColor3 = bq.Hover, TextColor3 = bq.TextBright }, 0.1)
							elseif bm == "Dim" then
								return a_(bl, { Transparency = 0.6 }, 0.12)
							elseif bm == "CardHover" then
								return a_(bl, { BackgroundTransparency = 0.15 }, 0.1)
							elseif bm == "IconBright" then
								return a_(bl, { ImageColor3 = bq.TextBright }, 0.1)
							end
							return nil
						end
						local function bl(bm, bn)
							if S.Framework.TipGui and S.Framework.TipLabel then
								S.Framework.TipLabel.Text = _ts(bm or "")
								S.Framework.TipGui.Visible = bm ~= nil and bm ~= ""
							elseif bm ~= nil and bm ~= "" and bn then
								local bo = a9(
									"Frame",
									{
										Size = _un(),
										AutomaticSize = Enum.AutomaticSize.XY,
										Visible = _T,
										ZIndex = 9000,
										BackgroundColor3 = (ae and ae.Theme and ae.Theme.Panel) or _cr(24, 24, 28),
										Parent = bn,
									}
								)
								a9("UICorner", { CornerRadius = UDim.new(0, 6), Parent = bo })
								a9(
									"UIPadding",
									{
										PaddingLeft = UDim.new(0, 10),
										PaddingRight = UDim.new(0, 10),
										PaddingTop = UDim.new(0, 6),
										PaddingBottom = UDim.new(0, 6),
										Parent = bo,
									}
								)
								local bq = a9(
									"TextLabel",
									{
										Size = _un(),
										AutomaticSize = Enum.AutomaticSize.XY,
										BackgroundTransparency = 1,
										Text = _ts(bm),
										FontFace = Font.fromEnum(Enum.Font.GothamMedium),
										TextSize = 14,
										TextWrapped = _T,
										ZIndex = 9001,
										TextColor3 = (ae and ae.Theme and ae.Theme.TextBright) or _cn(1, 1, 1),
										Parent = bo,
									}
								)
								a9("UISizeConstraint", { MaxSize = _v2(260, math.huge), Parent = bq })
								S.Framework.TipGui = bo
								S.Framework.TipLabel = bq
							end
							if S.Framework.TipGui and S.Framework.TipGui.Visible and a2 then
								local bo, bq = _pc(a2.GetMouseLocation, a2)
								if bo and bq then
									S.Framework.TipGui.Position = _uo(bq.X + 16, bq.Y + 18)
								end
							end
						end
						local function bm(bn, bo, bq)
							if _tf(bn) ~= "Instance" or type(bo) ~= "string" or bo == "" then
								return
							end
							local br = 0
							aP(bn.MouseEnter:Connect(function()
								br += 1
								local bs = br
								_tkd(0.35, function()
									if br == bs and not S.Unloaded then
										bl(bo, bq)
									end
								end)
							end))
							aP(bn.MouseLeave:Connect(function()
								br += 1
								bl(nil, bq)
							end))
						end
						local function bn(bo, bq, br)
							if _tf(bo) ~= "Instance" or _tf(bq) ~= "Instance" or not a2 then
								return
							end
							local bs = _F
							local bt = _F
							local bu = _V2.zero
							local bw = bq.Position
							aP(bo.InputBegan:Connect(function(bx)
								if
									bx.UserInputType == Enum.UserInputType.MouseButton1
									or bx.UserInputType == Enum.UserInputType.Touch
								then
									bs = _T
									bt = _F
									bu = bx.Position
									bw = bq.Position
									local by
									local bz
									by = a2.InputChanged:Connect(function(bA)
										if not bs then
											return
										end
										if
											bA.UserInputType == Enum.UserInputType.MouseMovement
											or bA.UserInputType == Enum.UserInputType.Touch
										then
											local bB = bA.Position - bu
											if _ma(bB.X) + _ma(bB.Y) > 6 then
												bt = _T
											end
											if bt then
												bq.Position =
													_un(bw.X.Scale, bw.X.Offset + bB.X, bw.Y.Scale, bw.Y.Offset + bB.Y)
											end
										end
									end)
									bz = a2.InputEnded:Connect(function(bA)
										if
											bA.UserInputType == Enum.UserInputType.MouseButton1
											or bA.UserInputType == Enum.UserInputType.Touch
										then
											bs = _F
											if by then
												by:Disconnect()
											end
											if bz then
												bz:Disconnect()
											end
											if bt and type(br) == "function" then
												_pc(br, bq.Position)
											end
										end
									end)
								end
							end))
						end
						local function bo(bq, br, bs)
							local bt = _ts(bq or ""):lower()
							for _, bu in _ip(br or {}) do
								if type(bu) == "table" and _tf(bu[1]) == "Instance" then
									local bw = _ts(bu[2] or ""):lower()
									bu[1].Visible = (bt == "" or bw:find(bt, 1, _T) ~= nil)
								end
							end
							if _tf(bs) == "Instance" and bs:IsA("ScrollingFrame") then
								bs.CanvasPosition = _V2.zero
							end
						end
						local function bq(br, bs)
							if _tf(br) ~= "Instance" or not bs then
								return _F
							end
							local bt = br.AbsolutePosition
							local sz = br.AbsoluteSize
							return bs.X >= bt.X and bs.X <= (bt.X + sz.X) and bs.Y >= bt.Y and bs.Y <= (bt.Y + sz.Y)
						end
						local br = {
							Snow = { Count = { 32, 18 }, Color = _cr(235, 244, 255), Speed = 55 },
							Rain = { Count = { 48, 28 }, Color = _cr(160, 200, 255), Speed = 190 },
							Embers = { Count = { 26, 14 }, Color = _cr(255, 145, 70), Speed = -45 },
						}
						local function bs(bt, bu)
							local bw = S.Framework.WeatherCfg
							for k, v in _pr(bt or {}) do
								bw[k] = v
							end
							if S.Framework.WeatherLayer and _tf(S.Framework.WeatherLayer) == "Instance" then
								_pc(function()
									S.Framework.WeatherLayer:Destroy()
								end)
								S.Framework.WeatherLayer = nil
							end
							S.Framework.WeatherRun = (S.Framework.WeatherRun or 0) + 1
							local bx = S.Framework.WeatherRun
							local by = br[bw.Kind]
							if not by then
								return _F
							end
							local bz = bu or af
							local bA = bw.Area == "Inside UI"
							local bB = bz and (bA and (bz.Main or bz.Gui) or bz.Gui)
							if _tf(bB) ~= "Instance" then
								return _F
							end
							local bC = a9(
								"Frame",
								{
									Name = "_ZeroWeatherArea",
									Size = _us(1, 1),
									BackgroundTransparency = 1,
									ClipsDescendants = _T,
									ZIndex = 40,
									Parent = bB,
								}
							)
							S.Framework.WeatherLayer = bC
							local bD = _mx(1, _mf(by.Count[bA and 2 or 1] * (_tn(bw.Amount) or 1)))
							for _ = 1, bD do
								if S.Framework.WeatherRun ~= bx or not bC.Parent then
									break
								end
								local bE = a9(
									"Frame",
									{
										Size = _uo(4, bw.Kind == "Rain" and 12 or 4),
										Position = _us(math.random(), math.random()),
										BackgroundColor3 = by.Color,
										BackgroundTransparency = 0.45,
										BorderSizePixel = 0,
										ZIndex = 41,
										Parent = bC,
									}
								)
								if bw.Kind ~= "Rain" then
									a9("UICorner", { CornerRadius = UDim.new(1, 0), Parent = bE })
								end
							end
							return _T
						end
						local function bt(bu)
							local bw = bu or (ae and ae.CollapseFile) or "KatalystHub/sections.json"
							return aR(bw)
						end
						local function bu(bw, bx)
							if S.Unloaded or (ae and ae.Unloaded) or not bw then
								return _F
							end
							aQ("KatalystHub")
							aQ(S.Framework.Folder)
							local by = bx or (S.Framework.Folder .. "/layout.json")
							return aS(by, { cx = bw.X.Offset, cy = bw.Y.Offset })
						end
						local function bw(bx, by, bz)
							return a9(
								"Frame",
								{ Size = _un(1, 0, 0, _tn(by) or 8), BackgroundTransparency = 1, LayoutOrder = bz, Parent = bx }
							)
						end
						local function bx(by, bz, bA)
							if type(by) == "table" and type(by.BindKeybind) == "function" then
								return _pc(by.BindKeybind, by, bz, bA)
							end
							return _F
						end
						aF.CreateUIElement = a9
						aF.TweenInstance = a_
						aF.HideWindowOverlay = ba
						aF.AnimateWindowVisibility = bc
						aF.SetGroupboxCollapsed = bd
						aF.ApplyOptionValue = be
						aF.BuildAccentGradient = bf
						aF.SyncThemeGradientRegistry = bh
						aF.StepGradientShimmer = bi
						aF.EnsureWindowBannerText = bj
						aF.TweenElementState = bk
						aF.ShowTooltip = bl
						aF.BindHoverTooltip = bm
						aF.AttachUIDragHandle = bn
						aF.FilterSearchIndex = bo
						aF.IsPointInGuiObject = bq
						aF.ApplyWeatherOverlay = bs
						aF.ReadCollapseFile = bt
						aF.SaveWindowLayoutPosition = bu
						aF.AddSpacerFrame = bw
						aF.BindKeybindSafe = bx
					end
					do
						local function a9(a_)
							if type(a_) ~= "table" then
								return a_
							end
							if a_.__t == "Color3" then
								local r = _tn(a_.r or a_[1] or a_["1"]) or 0
								local g = _tn(a_.g or a_[2] or a_["2"]) or 0
								local b = _tn(a_.b or a_[3] or a_["3"] or a_.m) or 0
								return _cn(r, g, b)
							elseif a_.__t == "Enum" then
								local ba = a_.v or a_[1] or a_["1"]
								if type(ba) ~= "string" then
									return nil
								end
								local ok, bc = _pc(function()
									local bd = Enum
									for be, bf in _ip(ba:split(".")) do
										if be > 1 then
											bd = bd[bf]
										end
									end
									return bd
								end)
								if ok then
									return bc
								end
								return nil
							end
							return a_
						end
						local function a_(ba)
							if _tf(ba) == "Color3" then
								return { __t = "Color3", r = ba.R, g = ba.G, b = ba.B }
							elseif _tf(ba) == "EnumItem" then
								return { __t = "Enum", v = _ts(ba) }
							end
							return ba
						end
						local function ba(bc, bd, be)
							local bf = bc or ae
							if type(bf) ~= "table" or not at then
								return _F, "invalid_library"
							end
							local bh = { __version = 2, __theme = {} }
							for bi, bj in _pr(bf.Options or {}) do
								if type(bi) == "string" and bi:sub(1, 2) ~= "__" and type(bj) == "table" then
									if bj.Value ~= nil then
										local bk = a_(bj.Value)
										bh[bi] = bk
										if bj.With and type(bh[bi]) == "table" then
											bh[bi].with = _ts(bj.With)
										end
									elseif bj.Type == "Keybind" then
										bh[bi] = { __t = "None" }
									end
								end
							end
							for bi, bj in _pr(bf.Theme or {}) do
								bh.__theme[bi] = a_(bj)
							end
							if type(bd) == "string" and bd ~= "" then
								local bi = aR(bd)
								for k, v in _pr(bi) do
									if
										type(k) == "string"
										and k:sub(1, 2) ~= "__"
										and bh[k] == nil
										and not (bf.Options and bf.Options[k])
									then
										bh[k] = v
									end
								end
								local bj = bd:match("^(.*)[/\\]")
								if bj and bj ~= "" then
									aQ(bj)
								end
								local bk, bl = _pc(at.JSONEncode, at, bh)
								if not bk then
									return _F, "Couldn't save: " .. _ts(bl)
								end
								if be and be == bl then
									return _T
								end
								local bm = _rg(aG, "writefile")
								if type(bm) == "function" and _pc(bm, bd, bl) then
									if type(bf.OnDisk) == "table" then
										bf.OnDisk[bd] = bl
										bf.OnDisk[bj or ""] = _T
									end
									return _T
								end
								return _F, "Couldn't write the config file"
							end
							return _T, bh
						end
						local function bc(bd)
							if not ae or ae.Unloaded or S.Unloaded then
								return _F
							end
							if ae.Flags and ae.Flags._ZeroAutosave == _F then
								return _F
							end
							if not ae.LoadedConfig or ae.SelfSaving then
								return _F
							end
							local be = aL()
							local bf = _tn(ae.Changes) or 0
							if
								not bd
								and S.Framework.LastAutosaveChanges == bf
								and (be - (S.Framework.LastAutosaveAt or 0) < 60)
							then
								return _F
							end
							S.Framework.LastAutosaveChanges = bf
							S.Framework.LastAutosaveAt = be
							if type(ae.Autosave) == "function" then
								local ok, bh = _pc(ae.Autosave, ae, ae.LoadedConfig)
								return ok and bh == _T
							end
							return _F
						end
						local function bd(be)
							local bf = be or ae
							if type(bf) == "table" and type(bf.AutoloadHold) == "function" then
								local ok, bh = _pc(bf.AutoloadHold)
								return ok and bh == _T
							end
							return _F
						end
						local function be(bf, bh)
							local sA = _tn(bf) or 1337
							local sB = _tn(bh) or 7331
							local bi = 1
							local bj = 48271
							return function(bk, bl)
								local bm = bj * sA + sB
								local bn = (bm % bj) + bi
								bi += 1
								sA = bn
								sB = ((bm % 4859) * bj) % 5781
								local lo = _tn(bk) or 1
								local hi = _tn(bl) or 100
								local bo = _mx(1, hi - lo + 1)
								return lo + (bn % bo)
							end
						end
						local function bf(bh, bi)
							if _tf(bh) ~= "Instance" or not bh:IsA("TextLabel") then
								return
							end
							local t = bi or (ae and ae.Theme) or {}
							if bh.Text == "--" then
								bh.TextColor3 = t.SubText or t.TextBright or _cr(160, 160, 170)
							else
								bh.TextColor3 = t.TextBright or _cn(1, 1, 1)
							end
						end
						local function bh(bi)
							if _tf(bi) ~= "Instance" then
								return
							end
							local bj = 3
							_tks(function()
								while bi.Parent and not S.Unloaded do
									if not _ts(bi.Text):match("^%.+$") then
										break
									end
									bj = (bj % 3) + 1
									bi.Text = string.rep(".", bj)
									_tkw(0.35)
								end
							end)
						end
						local function bi(bj, bk, bl, bm, bn)
							local bo = type(bk) == "table" and bk[bj] or nil
							local bq = bo and bo[1] or nil
							if not bq and bj == "Custom" and type(bl) == "string" and bl ~= "" then
								bq = bl
							end
							local br = (type(bm) == "string" and bm ~= "" and bm)
								or (bo and bo[2])
								or "gemini-2.5-flash"
							local bs = (bq and type(bn) == "string" and bn ~= "" and bn) or nil
							return { url = bq, model = br, key = bs, used = {}, readyAt = 0 }
						end
						local function bj(bk)
							if type(bk) == "function" then
								_pc(bk)
							end
							if ae and type(ae.OpenAssistant) == "function" then
								return _pc(ae.OpenAssistant)
							end
							aN("This hub doesn't have the assistant", 3, "Error")
							return _F
						end
						local function bk(bl)
							if not at then
								return _F
							end
							local bm, bn = _pc(at.JSONEncode, at, bl or {})
							if not bm then
								return _F
							end
							local bo, bq = aT({
								Url = "",
								Method = "POST",
								Headers = { ["Content-Type"] = "application/json" },
								Body = bn,
							})
							if bo and type(bq) == "table" then
								return bq.StatusCode == 200 or bq.StatusCode == nil
							end
							return _F
						end
						local function bl()
							for id, bm in _pr(S.Framework.UserScripts) do
								if type(bm) == "table" and type(bm.stop) == "function" then
									_pc(bm.stop)
								end
								S.Framework.UserScripts[id] = nil
							end
						end
						local function bm(bn, bo, bq, br)
							local bs = _rg(aG, "loadstring")
							if type(bs) ~= "function" then
								if type(bq) == "function" then
									_pc(bq, "loadstring not supported")
								end
								return nil
							end
							S.Framework.ScriptSeq += 1
							local bt = S.Framework.ScriptSeq
							local bu = "ZeroScript" .. _ts(bt)
							local function bw(bx)
								return _ts(bx):gsub(bu .. ":(%d+):", "line %1:")
							end
							local bx, by, bz = _pc(bs, _ts(bo or ""), "=" .. bu)
							if not bx or type(by) ~= "function" then
								local bA = bw(bz or by or "compile failed")
								if type(bq) == "function" then
									_pc(bq, bA)
								end
								return nil
							end
							local bA, bB, bC = aF.CreateToolkit(function(bD)
								if type(bq) == "function" then
									_pc(bq, bw(bD))
								end
							end)
							local bD = { id = bt, name = _ts(bn or ("Script " .. os.date("%H.%M"))), alive = _T }
							bD.stop = function()
								if bD.alive then
									bD.alive = _F
									S.Framework.UserScripts[bt] = nil
									_pc(bB)
								end
							end
							local bE = _rg(aG, "getfenv")
							local bF = _rg(aG, "setfenv")
							if type(bE) == "function" and type(bF) == "function" then
								_pc(function()
									local bG = bE(by)
									bF(by, _sm({ Zero = bA }, { __index = bG, __newindex = bG }))
								end)
							else
								local bG = aH()
								if type(bG) == "table" then
									_pc(rawset, bG, "Zero", bA)
								end
							end
							S.Framework.UserScripts[bt] = bD
							_tks(function()
								local bG, bH = _xp(by, function(bI)
									return _ts(bI)
								end)
								if bG then
									if bD.alive and bC() then
										bD.stop()
										if type(br) == "function" then
											_pc(br)
										end
									end
									return
								end
								if _ts(bH):find("zero script stopped", 1, _T) then
									return
								end
								if bD.alive then
									bD.stop()
									if type(bq) == "function" then
										_pc(bq, bw(bH))
									end
								end
							end)
							return bD
						end
						local function bn()
							if not ae or type(ag) ~= "table" then
								return
							end
							local bo = ag.FarmTab
							if bo and type(bo.AddGroupbox) == "function" then
								local bq = aO("AutoThrowBestAffordable")
									or aO("SpoofStreakValue")
									or aO("AutoSyncCoins")
									or aO("ThrowInterval")
								if bq then
									local br = bo:AddGroupbox("Advanced Throw & Luck", "sparkles")
									if aO("AutoThrowBestAffordable") then
										br:AddToggle("AutoThrowBestAffordable", {
											Text = "Auto Throw Best (Catalog)",
											Description = "Throws your highest-luck unlocked coin using ProgressionModule ranking",
											Default = _F,
											Callback = function(bs)
												ah.AutoThrowBestAffordable = bs == _T
											end,
										})
									end
									if aO("ThrowInterval") then
										br:AddSlider("ThrowInterval", {
											Text = "Throw Delay",
											Description = "Delay in seconds for advanced throw loops",
											Default = 0.15,
											Min = 0.05,
											Max = 2.0,
											Decimals = 2,
											Suffix = " s",
											Callback = function(bs)
												ah.ThrowInterval = _tn(bs) or 0.15
											end,
										})
									end
									if aO("SpoofStreakValue") then
										br:AddSlider("SpoofStreakValue", {
											Text = "Streak Value",
											Description = "Target Streak attribute applied when Spoof Streak is enabled",
											Default = 100,
											Min = 1,
											Max = 1000,
											Decimals = 0,
											Callback = function(bs)
												local bt = _tn(bs) or 100
												ah.SpoofStreakValue = bt
												if ah.SpoofStreak then
													aD.SetStreakAttribute(_T, bt)
												end
											end,
										})
									end
									if aO("AutoSyncCoins") then
										br:AddToggle("AutoSyncCoins", {
											Text = "Auto Sync Coins",
											Description = "Periodically queries SyncCoins to refresh unlocked coin lists",
											Default = _F,
											Callback = function(bs)
												ah.AutoSyncCoins = bs == _T
												if bs then
													aD.SyncCoins(_F)
												end
											end,
										})
									end
								end
							end
							local bq = ag.ShopTab
							if bq and type(bq.AddGroupbox) == "function" then
								local br = aO("AutoBuyBestAffordable") or aO("BuyInterval") or aO("AutoSellAndBuyBest")
								if br then
									local bs = bq:AddGroupbox("Smart Progression", "trending-up")
									if aO("AutoBuyBestAffordable") then
										bs:AddToggle("AutoBuyBestAffordable", {
											Text = "Auto Buy Best Affordable",
											Description = "Checks Cash vs Coin catalog and buys the luckiest coin you can afford",
											Default = _F,
											Callback = function(bt)
												ah.AutoBuyBestAffordable = bt == _T
											end,
										})
									end
									if aO("AutoSellAndBuyBest") then
										bs:AddToggle("AutoSellAndBuyBest", {
											Text = "Smart Sell & Buy Cycle",
											Description = "Sells held coins before checking for higher-luck coin purchases",
											Default = _F,
											Callback = function(bt)
												ah.AutoSellAndBuyBest = bt == _T
											end,
										})
									end
									if aO("BuyInterval") then
										bs:AddSlider("BuyInterval", {
											Text = "Smart Shop Delay",
											Description = "Seconds between smart progression checks",
											Default = 1.5,
											Min = 0.5,
											Max = 10.0,
											Decimals = 1,
											Suffix = " s",
											Callback = function(bt)
												ah.BuyInterval = _tn(bt) or 1.5
											end,
										})
									end
									bs:AddButton({
										Text = "Buy Best Affordable Once",
										Description = "Buys the highest-luck unowned coin your current Cash affords",
										Func = function()
											local ok, bt = aD.BuyBestAffordableCoin()
											if ok then
												aM("Bought best affordable coin!", 2.5, "Success")
											else
												aM(
													"No affordable coin upgrade found (" .. _ts(bt or "none") .. ")",
													2.5,
													"Info"
												)
											end
										end,
									})
								end
							end
							local br = ag.UtilityTab
							if br and type(br.AddGroupbox) == "function" then
								local bs = aO("AntiKick") or aO("HopTo") or aO("TCHopTimer") or aO("TCHopWhenEmpty")
								if bs then
									local bt = br:AddGroupbox("Protection & Server Hop", "shield")
									if aO("AntiKick") then
										bt:AddToggle("AntiKick", {
											Text = "Anti Kick",
											Description = "Blocks kicks the game does on your side",
											Default = _F,
											Callback = function(bu)
												ah.AntiKick = bu == _T
												if ah.AntiKick then
													aC.InstallNamecallHooks()
												end
											end,
										})
									end
									if aO("HopTo") then
										bt:AddDropdown("HopTo", {
											Text = "Hop To",
											Description = "Which server a hop picks",
											Values = { "Random", "Smallest", "Fullest", "Lowest Ping" },
											Default = "Random",
											Multi = _F,
											Callback = function(bu)
												if type(bu) == "string" and bu ~= "" then
													ah.HopMode = bu
												end
											end,
										})
									end
									bt:AddButton({
										Text = "Smart Server Hop",
										Description = "Hops using the selected Hop To mode and avoids recent servers",
										Func = function()
											_tks(function()
												aF.HopServer()
											end)
										end,
									})
									bt:AddButton({
										Text = "Rejoin Same Spot",
										Description = "Rejoins and puts you back here",
										Func = function()
											aF.RejoinSameSpot()
										end,
									})
									bt:AddButton({
										Text = "Copy Job ID",
										Description = "Copies the current server Job ID to your clipboard",
										Func = function()
											aF.CopyJobIdToClipboard()
										end,
									})
									if aO("TCHopDelay") then
										bt:AddSlider("TCHopDelay", {
											Text = "Hop Timer (min)",
											Default = 15,
											Min = 1,
											Max = 120,
											Decimals = 0,
											Suffix = " m",
											Callback = function(bu)
												ah.TCHopDelay = _tn(bu) or 15
											end,
										})
									end
									if aO("TCHopTimer") then
										bt:AddToggle("TCHopTimer", {
											Text = "Server Hop Timer",
											Description = "Hops servers when the timer expires",
											Default = _F,
											Callback = function(bu)
												ah.TCHopTimer = bu == _T
												S.Framework.HopTimerStartedAt = aL()
											end,
										})
									end
									if aO("TCHopWhenEmpty") then
										bt:AddToggle("TCHopWhenEmpty", {
											Text = "Hop When Empty",
											Description = "Hops servers when nobody else is in the server",
											Default = _F,
											Callback = function(bu)
												ah.TCHopWhenEmpty = bu == _T
											end,
										})
									end
								end
								local bt = aO("Noclip")
									or aO("HideName")
									or aO("BigHead")
									or aO("LowGfx")
									or aO("TCStatReports")
								if bt then
									local bu = br:AddGroupbox("Character & Reports", "user-cog")
									if aO("Noclip") then
										bu:AddToggle("Noclip", {
											Text = "Noclip",
											Description = "Disables collisions on your character parts",
											Default = _F,
											Callback = function(bw)
												ah.Noclip = bw == _T
											end,
										})
									end
									if aO("HideName") then
										bu:AddToggle("HideName", {
											Text = "Hide Name",
											Description = "Hides overhead name and health tags locally",
											Default = _F,
											Callback = function(bw)
												aF.SetHideName(bw)
											end,
										})
									end
									if aO("BigHead") then
										bu:AddToggle("BigHead", {
											Text = "Big Head",
											Description = "Scales R15 HeadScale to 3x when available",
											Default = _F,
											Callback = function(bw)
												local bx, by = aF.SetBigHead(bw)
												if not bx and by then
													aN(_ts(by), 3, "Warning")
												end
											end,
										})
									end
									if aO("LowGfx") then
										bu:AddToggle("LowGfx", {
											Text = "Low GFX",
											Description = "Disables global shadows and particle effects to boost FPS",
											Default = _F,
											Callback = function(bw)
												aF.ApplyLowGfx(bw)
											end,
										})
									end
									if aO("TCStatReports") then
										bu:AddToggle("TCStatReports", {
											Text = "Stat Reports (Webhook)",
											Description = "Posts periodic Throw a Coin session stats to your webhook",
											Default = _F,
											Callback = function(bw)
												ah.TCStatReports = bw == _T
											end,
										})
									end
									if aO("TCStatWebhookUrl") then
										bu:AddInput("TCStatWebhookUrl", {
											Text = "Stat Webhook URL",
											Default = "",
											Placeholder = "https://discord.com/api/webhooks/...",
											Callback = function(bw)
												ah.TCStatWebhookUrl = _ts(bw or "")
											end,
										})
									end
								end
							end
						end
						aF.DeserializeConfigValue = a9
						aF.SerializeConfigValue = a_
						aF.SaveConfigV2 = ba
						aF.AutosaveConfigIfDirty = bc
						aF.ShouldHoldAutoload = bd
						aF.CreateDeterministicPRNG = be
						aF.UpdateStatusLabelColor = bf
						aF.RunTypingIndicator = bh
						aF.BuildAssistantConfig = bi
						aF.TriggerAssistantOpen = bj
						aF.PostZeroEvent = bk
						aF.StopAllUserScripts = bl
						aF.RunUserScript = bm
						aF.AttachMissingControls = bn
					end
					do
						am("CleanupPreviousScriptState", aC.CleanupPreviousScriptState)
						am("InstallNamecallHooks", aC.InstallNamecallHooks)
						am("InstallRequireHook", aC.InstallRequireHook)
						am("InstallLogWatcher", aC.InstallLogWatcher, "Zero", function(a9)
							S.Hooks.LastZeroLogError = a9
						end)
						am("InstallGuiServiceGuard", aC.InstallGuiServiceGuard)
						am("InstallChattedHook", aC.InstallChattedHook)
						am("InstallClientRemoteListeners", aC.InstallClientRemoteListeners)
						am("ScanGCForThrowACoinSystems", aC.ScanGCForThrowACoinSystems)
						am("RestoreRejoinSpotIfPresent", aF.RestoreRejoinSpotIfPresent)
						am("AttachMissingControls", aF.AttachMissingControls)
						ad.HopServer = aF.HopServer
						ad.RejoinSameSpot = aF.RejoinSameSpot
						ad.SendWebhook = aF.SendDiscordWebhook
						ad.Toolkit = aF.Toolkit
						ad.GetCash = aE.GetLeaderstatCash
						ad.SyncCoins = aD.SyncCoins
						ad.ThrowCoin = aD.ThrowCoin
						local a9 = 0
						local a_ = 0
						local ba = 0
						local bc = 0
						local bd = 0
						local be = 0
						local bf = 0
						_tin(S.StepHooks, {
							name = "ThrowACoin_AdvancedThrowAndShop",
							fn = function()
								if S.Unloaded then
									return
								end
								local bh = aL()
								if an("AutoThrowBestAffordable", _F) then
									local bi = _mx(0.05, _tn(an("ThrowInterval", ah.ThrowInterval or 0.15)) or 0.15)
									if bh - a9 >= bi then
										a9 = bh
										aD.ThrowBestCoin()
									end
								end
								if an("AutoBuyBestAffordable", _F) or an("AutoSellAndBuyBest", _F) then
									local bi = _mx(0.3, _tn(an("BuyInterval", ah.BuyInterval or 1.5)) or 1.5)
									if bh - a_ >= bi then
										a_ = bh
										if an("AutoSellAndBuyBest", _F) then
											aD.SellAll()
										end
										if an("AutoBuyBestAffordable", _F) or an("AutoSellAndBuyBest", _F) then
											aD.BuyBestAffordableCoin()
										end
									end
								end
								if an("AutoSyncCoins", _F) and (bh - ba >= 5.0) then
									ba = bh
									aD.SyncCoins(_F)
								end
							end,
						})
						_tin(S.StepHooks, {
							name = "ThrowACoin_AttributeAndCharacterEnforcer",
							fn = function()
								if S.Unloaded then
									return
								end
								aF.StepNoclip()
								aF.StepWalkSpeed()
								local bh = aL()
								if bh - bc < 0.5 then
									return
								end
								bc = bh
								if av then
									if ah.LuckiestGuy then
										if av:GetAttribute("MoreLuck") ~= _T then
											_pc(av.SetAttribute, av, "MoreLuck", _T)
										end
										if av:GetAttribute("InsaneLuck") ~= _T then
											_pc(av.SetAttribute, av, "InsaneLuck", _T)
										end
									end
									if ah.DoubleThrow and av:GetAttribute("DoubleThrow") ~= _T then
										_pc(av.SetAttribute, av, "DoubleThrow", _T)
									end
									if ah.SpoofStreak then
										local bi = _tn(an("SpoofStreakValue", ah.SpoofStreakValue or 100)) or 100
										if av:GetAttribute("Streak") ~= bi then
											_pc(av.SetAttribute, av, "Streak", bi)
										end
									end
								end
								if an("HideName", _F) then
									aF.SetHideName(_T)
								end
							end,
						})
						_tin(S.StepHooks, {
							name = "ThrowACoin_HopTimerAndStatReports",
							fn = function()
								if S.Unloaded then
									return
								end
								local bh = aL()
								if bh - bd >= 5.0 then
									bd = bh
									if an("TCHopTimer", _F) then
										local bi = _tn(an("TCHopDelay", ah.TCHopDelay or 15)) or 15
										local bj = S.Framework.HopTimerStartedAt or S.Hooks.SessionStartedAt or bh
										if bh - bj >= _mx(60, bi * 60) then
											S.Framework.HopTimerStartedAt = bh
											aF.HopServer()
										end
									end
									if an("TCHopWhenEmpty", _F) and ap then
										local bi = #ap:GetPlayers()
										if bi <= 1 then
											aF.HopServer()
										end
									end
								end
								if an("TCStatReports", _F) and (bh - be >= 300.0) then
									be = bh
									aF.SendStatWebhook()
								end
								if bh - bf >= 20.0 then
									bf = bh
									aF.AutosaveConfigIfDirty(_F)
								end
							end,
						})
						_tin(S.RenderHooks, {
							name = "ThrowACoin_ShimmerAndTooltipStep",
							fn = function()
								if S.Unloaded then
									return
								end
								aF.StepGradientShimmer(ae)
								if S.Framework.TipGui and S.Framework.TipGui.Visible and a2 then
									local bh, bi = _pc(a2.GetMouseLocation, a2)
									if bh and bi then
										S.Framework.TipGui.Position = _uo(bi.X + 16, bi.Y + 18)
									end
								end
							end,
						})
						_tin(S.UnloadHooks, function()
							aF.StopAllUserScripts()
							aC.UnloadAllHooks()
						end)
					end
				end
			end)()
			if type(ac) == "function" then
				ac(ab)
			end
		end
		do
			local ac = (function()
				return function(ad)
					if type(ad) ~= "table" then
						return
					end
					local ae = ad.Library
					local af = ad.Window
					local ag = ad.Tabs or {}
					local S = ad.S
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
					S.State = S.State or ad.State or {}
					ad.S = S
					local ah = ad.State or S.State
					ad.State = ah
					local ai = ad.Connections or S.Connections
					ad.Connections = ai
					local aj = ad.Labels or {}
					ad.Labels = aj
					local ak = ad.safeCall
						or function(al, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, am, an = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:Throw_a_Coin:Mod02] " .. _ts(al) .. ": " .. _ts(am))
							end
							return ok, am, an
						end
					local function al(am)
						if game and type(game.GetService) == "function" then
							local ok, an = _pc(game.GetService, game, am)
							if ok then
								return an
							end
						end
						return nil
					end
					local am = ad.Players or al("Players")
					local an = ad.ReplicatedStorage or al("ReplicatedStorage")
					local ao = ad.RunService or al("RunService")
					local ap = ad.HttpService or al("HttpService")
					local aq = al("TweenService")
					local ar = al("CollectionService")
					local as = ad.VirtualUser or al("VirtualUser")
					local at = workspace
					local au = ad.LocalPlayer or (am and am.LocalPlayer)
					local av = ad.THROW_COORDS or "-54.6961669921875, 0.7260000109672546, -163.96905517578"
					local aw = ad.DEFAULT_COINS
						or {
							"Basic Coin",
							"Bronze Coin",
							"Silver Coin",
							"Gold Coin",
							"Emerald Coin",
							"Diamond Coin",
							"Ruby Coin",
							"Cosmic Coin",
						}
					ad.FarmExt = ad.FarmExt or {}
					local ax = ad.FarmExt
					local ay = {}
					local RT = {}
					local az = {}
					local aA = {}
					local aB = {}
					local aC = {}
					local aD = {}
					local aE = {}
					local aF = {}
					local aG = {}
					local UI = {}
					local aH = {}
					do
						local aI = {
							SelectedThrowCoin = "Basic Coin",
							SelectedBuyCoin = "Basic Coin",
							OwnedCoins = { "Basic Coin" },
							AvailableCoins = aw,
							AutoThrowSelected = _F,
							AutoThrowBest = _F,
							DoubleThrow = _F,
							LuckiestGuy = _F,
							SpoofStreak = _F,
							AutoSell = _F,
							AutoBuySelected = _F,
							AutoBuyAll = _F,
							AutoUpgradeLuck = _F,
							AutoUpgradeValue = _F,
							AutoThrowCalibrated = _F,
							ThrowTargetCoinMode = "Best Luck",
							ThrowPowerMode = "Exact",
							ThrowPower = 3,
							ThrowPowerMin = 1,
							ThrowPowerMax = 10,
							ThrowInterval = 0.15,
							ThrowJitterMs = 15,
							MaxThrowsPerSec = 10,
							PauseOnThrowRejected = _T,
							ThrowRejectedCooldown = 1.5,
							NotifyOnThrowRejected = _T,
							TargetLandingZone = "Default Pad",
							AutoTargetBestRing = _F,
							CustomLandingCoords = av,
							CustomOffsetX = 0,
							CustomOffsetY = 0,
							CustomOffsetZ = 0,
							StayNearThrowPad = _F,
							ThrowPadReturnDist = 36,
							ThrowPadCooldown = 1.0,
							SpoofStreakValue = 100,
							MaintainAttributesOnRespawn = _T,
							AutoCollectDrops = _F,
							CollectMode = "Magnet",
							MagnetRadius = 85,
							MagnetPullSpeed = 70,
							AutoInteractPrompts = _F,
							CollectScanInterval = 0.35,
							AutoBuyBestCoin = _F,
							AutoSyncCoins = _T,
							SyncCoinsInterval = 18.0,
							AutoBuyInterval = 1.25,
							AutoRebirth = _F,
							RebirthMinCash = 0,
							RebirthCheckInterval = 3.0,
							AutoUnlockZones = _F,
							ZoneUnlockInterval = 2.5,
							AutoClaimRewards = _F,
							RewardClaimInterval = 4.0,
							AutoSellThreshold = 0,
							AutoSellInterval = 1.25,
							AutoUpgradeInterval = 1.25,
							NotifyOnBestCoinUpgrade = _T,
							TrackSessionStats = _T,
							SessionTimerEnabled = _F,
							WebhookFarmReports = _F,
							WebhookFarmUrl = "",
							WebhookFarmInterval = 300,
						}
						for k, v in _pr(aI) do
							if ah[k] == nil then
								if type(v) == "table" then
									local aJ = {}
									for ik, iv in _pr(v) do
										aJ[ik] = iv
									end
									ah[k] = aJ
								else
									ah[k] = v
								end
							end
						end
						RT.Conns = {}
						RT.RemoteCache = {}
						RT.CoinsData = {}
						RT.OwnedSet = {}
						RT.LandingZones = {}
						RT.ZoneByName = {}
						RT.DropCache = {}
						RT.CalibrationStats = {}
						RT.ThrowTimestamps = {}
						RT.UI = {}
						RT.RegisteredControls = {}
						RT.LastThrowAt = 0
						RT.ThrowRejectedUntil = 0
						RT.LastRejectionReason = ""
						RT.LastCoinScanAt = 0
						RT.LastSyncCoinsAt = 0
						RT.LastZoneScanAt = 0
						RT.LastDropScanAt = 0
						RT.LastDropActionAt = 0
						RT.LastBuyBestAt = 0
						RT.LastRebirthAt = 0
						RT.LastZoneUnlockAt = 0
						RT.LastRewardClaimAt = 0
						RT.LastPadReturnAt = 0
						RT.LastAttrWatchAt = 0
						RT.LastLabelUpdateAt = 0
						RT.LastWebhookAt = 0
						RT.SweepPowerCursor = ah.ThrowPowerMin or 1
						RT.Calibrating = _F
						RT.BestCalibratedPower = ah.ThrowPower or 3
						RT.SavedPadCFrame = nil
						RT.SessionStartAt = os.clock()
						RT.SessionThrows = 0
						RT.SessionRejects = 0
						RT.SessionStartCash = 0
						RT.SessionLastCash = 0
						RT.SessionCashGained = 0
						RT.SessionCollectedDrops = 0
						RT.SessionZonesUnlocked = 0
						RT.SessionRebirths = 0
						RT.SessionCoinsBought = 0
						RT.LastBestOwned = nil
						RT.LastBestAffordable = nil
					end
					do
						local function aI(aJ)
							local aK = _rg(_G, aJ)
							if aK ~= nil then
								return aK
							end
							local aL = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(aL) == "function" then
								local ok, aM = _pc(aL)
								if ok and type(aM) == "table" then
									aK = _rg(aM, aJ)
									if aK ~= nil then
										return aK
									end
								end
							end
							return nil
						end
						ay.resolveGlobal = aI
						function ay.getExecutorApis()
							local aJ = aI("syn")
							local aK = aI("request") or aI("http_request")
							if not aK and type(aJ) == "table" then
								aK = _rg(aJ, "request")
							end
							return {
								firetouchinterest = aI("firetouchinterest"),
								fireproximityprompt = aI("fireproximityprompt"),
								fireclickdetector = aI("fireclickdetector"),
								gethui = aI("gethui"),
								sethiddenproperty = aI("sethiddenproperty"),
								identifyexecutor = aI("identifyexecutor"),
								request = aK,
							}
						end
						function ay.now()
							return os.clock()
						end
						function ay.trim(aJ)
							if type(aJ) ~= "string" then
								return ""
							end
							local aK = _smt(aJ, "^%s*(.-)%s*$")
							return aK or ""
						end
						function ay.getFlag(aJ, aK)
							if type(ad.getFlag) == "function" then
								local v = ad.getFlag(aJ, nil)
								if v ~= nil then
									return v
								end
							end
							if type(ah) == "table" and ah[aJ] ~= nil then
								return ah[aJ]
							end
							local aL = ae and ae.Flags
							if type(aL) == "table" and aL[aJ] ~= nil then
								return aL[aJ]
							end
							local aM = ae and ae.Options and ae.Options[aJ]
							if type(aM) == "table" and aM.Value ~= nil then
								return aM.Value
							end
							return aK
						end
						function ay.controlMissing(aJ)
							if type(aJ) ~= "string" or #aJ == 0 then
								return _F
							end
							local aK = ae and ae.Options
							local aL = ae and ae.Toggles
							local aM = type(aK) == "table" and aK[aJ] ~= nil
							local aN = type(aL) == "table" and aL[aJ] ~= nil
							return (not aM) and not aN and (RT.RegisteredControls[aJ] == nil)
						end
						function ay.trackConn(aJ, aK)
							if not aJ then
								return aK
							end
							ay.disconnectConn(aJ)
							RT.Conns[aJ] = aK
							ai[aJ] = aK
							return aK
						end
						function ay.disconnectConn(aJ)
							local aK = RT.Conns[aJ] or ai[aJ]
							if aK then
								if
									_tf(aK) == "RBXScriptConnection"
									or (type(aK) == "table" and type(aK.Disconnect) == "function")
								then
									_pc(function()
										aK:Disconnect()
									end)
								end
							end
							RT.Conns[aJ] = nil
							ai[aJ] = nil
						end
						function ay.disconnectAll()
							local aJ = {}
							for k in _pr(RT.Conns) do
								_tin(aJ, k)
							end
							for _, k in _ip(aJ) do
								ay.disconnectConn(k)
							end
							table.clear(RT.Conns)
						end
						function ay.getCharacter()
							if not au then
								return nil
							end
							local aJ = au.Character
							if aJ and aJ.Parent then
								return aJ
							end
							return nil
						end
						function ay.getRoot()
							local aJ = ay.getCharacter()
							if not aJ then
								return nil
							end
							local aK = aJ:FindFirstChild("HumanoidRootPart")
							if aK and aK:IsA("BasePart") then
								return aK
							end
							local aL = aJ.PrimaryPart
							if aL and aL:IsA("BasePart") then
								return aL
							end
							return aJ:FindFirstChildWhichIsA("BasePart")
						end
						function ay.getHumanoid()
							local aJ = ay.getCharacter()
							if not aJ then
								return nil
							end
							return aJ:FindFirstChildOfClass("Humanoid")
						end
						function ay.resolveInstancePos(aJ)
							if _tf(aJ) == "Vector3" then
								return aJ
							end
							if _tf(aJ) == "CFrame" then
								return aJ.Position
							end
							if _tf(aJ) ~= "Instance" then
								return nil
							end
							if aJ:IsA("Player") then
								local ch = aJ.Character
								if not ch then
									return nil
								end
								aJ = ch
							end
							if aJ:IsA("BasePart") then
								return aJ.Position
							end
							if aJ:IsA("Attachment") then
								return aJ.WorldPosition
							end
							if aJ:IsA("Model") then
								local ok, aK = _pc(aJ.GetPivot, aJ)
								if ok and _tf(aK) == "CFrame" then
									return aK.Position
								end
								local aL = aJ.PrimaryPart or aJ:FindFirstChildWhichIsA("BasePart", _T)
								if aL then
									return aL.Position
								end
								return nil
							end
							local aK = aJ:FindFirstChildWhichIsA("BasePart", _T)
							if aK then
								return aK.Position
							end
							return nil
						end
						function ay.getInstancePath(aJ, aK)
							if _tf(aJ) ~= "Instance" then
								return ""
							end
							local aL = {}
							local aM = aJ
							while aM and aM ~= (aK or game) do
								_tin(aL, 1, aM.Name)
								aM = aM.Parent
							end
							return _tcc(aL, ".")
						end
						function ay.measureDistance(a, b)
							local pa = ay.resolveInstancePos(a)
							local pb = ay.resolveInstancePos(b)
							if pa and pb then
								return (pa - pb).Magnitude
							end
							return nil
						end
						function ay.formatDuration(aJ)
							local n = _mx(0, _mf(_tn(aJ) or 0))
							if n >= 3600 then
								return _sf("%dh %02dm", _mf(n / 3600), _mf((n % 3600) / 60))
							end
							if n >= 60 then
								return _sf("%dm %02ds", _mf(n / 60), n % 60)
							end
							return _ts(n) .. "s"
						end
						function ay.formatNumber(n)
							local aJ = _tn(n) or 0
							local aK = _ma(aJ)
							if aK >= 1e12 then
								return _sf("%.2fT", aJ / 1e12)
							elseif aK >= 1e9 then
								return _sf("%.2fB", aJ / 1e9)
							elseif aK >= 1e6 then
								return _sf("%.2fM", aJ / 1e6)
							elseif aK >= 1e3 then
								return _sf("%.2fK", aJ / 1e3)
							end
							if _mf(aJ) == aJ then
								return _ts(aJ)
							end
							return _sf("%.2f", aJ)
						end
						function ay.serializeValue(aJ)
							local t = _tf(aJ)
							if t == "Color3" then
								return { __t = "Color3", r = aJ.R, g = aJ.G, b = aJ.B }
							elseif t == "EnumItem" then
								return { __t = "Enum", v = _ts(aJ) }
							elseif t == "Vector3" then
								return { __t = "Vector3", x = aJ.X, y = aJ.Y, z = aJ.Z }
							end
							return aJ
						end
						function ay.tableDeepEqual(a, b)
							if a == b then
								return _T
							end
							if type(a) ~= "table" or type(b) ~= "table" or not ap then
								return _F
							end
							local aJ, j1 = _pc(ap.JSONEncode, ap, a)
							local aK, j2 = _pc(ap.JSONEncode, ap, b)
							return aJ and aK and j1 == j2
						end
						function ay.isPointInRect(aJ, pt)
							if _tf(aJ) ~= "Instance" or not aJ:IsA("GuiObject") then
								return _F
							end
							local aK = aJ.AbsolutePosition
							local sz = aJ.AbsoluteSize
							return pt.X >= aK.X and pt.X <= (aK.X + sz.X) and pt.Y >= aK.Y and pt.Y <= (aK.Y + sz.Y)
						end
						function ay.resolveNpcId(aJ)
							if _tf(aJ) ~= "Instance" then
								return nil
							end
							return aJ:GetAttribute("NPCID")
								or aJ:GetAttribute("npcId")
								or aJ:GetAttribute("NpcName")
								or aJ.Name
						end
						function ay.resolveEntityLabel(aJ)
							if not au then
								return _tf(aJ) == "Instance" and aJ.Name or _ts(aJ)
							end
							if aJ == au or aJ == au.Character then
								return "me"
							end
							if am and _tf(aJ) == "Instance" and am:GetPlayerFromCharacter(aJ) then
								return "a player"
							end
							return _tf(aJ) == "Instance" and aJ.Name or _ts(aJ)
						end
						function ay.parseCoords(aJ)
							if _tf(aJ) == "Vector3" then
								return aJ
							end
							if type(aJ) ~= "string" then
								return nil
							end
							local x, y, z = _smt(aJ, "^%s*([%-%.%d]+)%s*,%s*([%-%.%d]+)%s*,%s*([%-%.%d]+)%s*$")
							local nx, ny, nz = _tn(x), _tn(y), _tn(z)
							if nx and ny and nz then
								return _vn(nx, ny, nz)
							end
							return nil
						end
						function ay.formatCoords(aJ)
							if _tf(aJ) ~= "Vector3" then
								return av
							end
							return _ts(aJ.X) .. ", " .. _ts(aJ.Y) .. ", " .. _ts(aJ.Z)
						end
						function ay.getPlayerCash()
							if not au then
								return 0
							end
							local ls = au:FindFirstChild("leaderstats")
							if ls then
								for _, aJ in _ip({ "Cash", "Coins", "Money", "Gold", "Balance" }) do
									local aK = ls:FindFirstChild(aJ)
									if aK and (aK:IsA("NumberValue") or aK:IsA("IntValue")) then
										return _tn(aK.Value) or 0
									end
								end
								for _, aJ in _ip(ls:GetChildren()) do
									if aJ:IsA("NumberValue") or aJ:IsA("IntValue") then
										return _tn(aJ.Value) or 0
									end
								end
							end
							for _, aJ in _ip({ "Cash", "Coins", "Money" }) do
								local aK = au:GetAttribute(aJ)
								if type(aK) == "number" then
									return aK
								end
							end
							return 0
						end
						function ay.notify(aJ, aK, aL, aM)
							if ae and type(ae.Notify) == "function" then
								_pc(
									ae.Notify,
									ae,
									{
										Title = _ts(aJ or "Katalyst"),
										Description = _ts(aK or ""),
										Type = aL or "Info",
										Time = _tn(aM) or 3,
									}
								)
							end
						end
					end
					do
						function az.find(aI)
							if type(aI) ~= "string" or #aI == 0 then
								return nil
							end
							local aJ = RT.RemoteCache[aI]
							if _tf(aJ) == "Instance" and aJ.Parent then
								return aJ
							end
							if type(ad.findRemote) == "function" then
								local aK = ad.findRemote(aI)
								if aK then
									RT.RemoteCache[aI] = aK
									return aK
								end
							end
							if an then
								local aK = an:FindFirstChild(aI, _T)
								if aK and (aK:IsA("RemoteEvent") or aK:IsA("RemoteFunction")) then
									RT.RemoteCache[aI] = aK
									return aK
								end
								for _, aL in _ip(an:GetDescendants()) do
									if aL.Name == aI and (aL:IsA("RemoteEvent") or aL:IsA("RemoteFunction")) then
										RT.RemoteCache[aI] = aL
										return aL
									end
								end
							end
							return nil
						end
						function az.findAny(aI)
							if type(aI) ~= "table" then
								return nil
							end
							for _, aJ in _ip(aI) do
								local aK = az.find(aJ)
								if aK then
									return aK, aJ
								end
							end
							return nil, nil
						end
						function az.fire(aI, ...)
							local aJ = az.find(aI)
							if aJ and aJ:IsA("RemoteEvent") then
								return ak("RemoteFire:" .. aI, aJ.FireServer, aJ, ...)
							end
							if type(ad.fireRemote) == "function" then
								return ad.fireRemote(aI, ...)
							end
							return _F, "remote_missing"
						end
						function az.invoke(aI, ...)
							local aJ = az.find(aI)
							if aJ and aJ:IsA("RemoteFunction") then
								return ak("RemoteInvoke:" .. aI, aJ.InvokeServer, aJ, ...)
							end
							return _F, "remote_function_missing"
						end
						function az.bindClientEvents()
							local aI = az.find("ThrowRejected")
							if aI and aI:IsA("RemoteEvent") and aI.OnClientEvent then
								ay.trackConn(
									"ThrowRejectedListener",
									aI.OnClientEvent:Connect(function(aJ)
										RT.SessionRejects += 1
										RT.LastRejectionReason = _ts(aJ or "Cooldown / Server check")
										local aK = _tn(ay.getFlag("ThrowRejectedCooldown", 1.5)) or 1.5
										if ay.getFlag("PauseOnThrowRejected", _T) then
											RT.ThrowRejectedUntil = _mx(RT.ThrowRejectedUntil, ay.now() + aK)
										end
										if ay.getFlag("NotifyOnThrowRejected", _T) then
											ay.notify("Throw Rejected", RT.LastRejectionReason, "Warning", 3)
										end
									end)
								)
							end
						end
					end
					do
						local aI = {
							["Basic Coin"] = { Order = 1, Luck = 1, Cost = 0, Multiplier = 1 },
							["Bronze Coin"] = { Order = 2, Luck = 2, Cost = 100, Multiplier = 2 },
							["Silver Coin"] = { Order = 3, Luck = 4, Cost = 500, Multiplier = 5 },
							["Gold Coin"] = { Order = 4, Luck = 8, Cost = 2500, Multiplier = 12 },
							["Emerald Coin"] = { Order = 5, Luck = 15, Cost = 12000, Multiplier = 30 },
							["Diamond Coin"] = { Order = 6, Luck = 30, Cost = 60000, Multiplier = 75 },
							["Ruby Coin"] = { Order = 7, Luck = 60, Cost = 300000, Multiplier = 180 },
							["Cosmic Coin"] = { Order = 8, Luck = 120, Cost = 1500000, Multiplier = 450 },
						}
						local function aJ()
							for aK, aL in _pr(aI) do
								if not RT.CoinsData[aK] then
									RT.CoinsData[aK] = {
										Name = aK,
										Order = aL.Order,
										Luck = aL.Luck,
										Cost = aL.Cost,
										Multiplier = aL.Multiplier,
									}
								end
							end
							for aK, aL in _ip(ah.AvailableCoins or aw) do
								if type(aL) == "string" and not RT.CoinsData[aL] then
									RT.CoinsData[aL] =
										{ Name = aL, Order = aK, Luck = aK * 10, Cost = 0, Multiplier = aK }
								end
							end
							for _, aK in _ip(ah.OwnedCoins or {}) do
								if type(aK) == "string" and #aK > 0 then
									RT.OwnedSet[aK] = _T
								end
							end
						end
						aJ()
						function aA.scanCoinDataModules()
							RT.LastCoinScanAt = ay.now()
							aJ()
							if not an then
								return RT.CoinsData
							end
							local aK = _rg(_G, "require") or require
							if type(aK) ~= "function" then
								return RT.CoinsData
							end
							local aL = {}
							for _, aM in _ip(an:GetDescendants()) do
								if aM:IsA("ModuleScript") then
									local aN = _slw(aM.Name)
									if
										_sfi(aN, "coin", 1, _T)
										or _sfi(aN, "progression", 1, _T)
										or _sfi(aN, "shop", 1, _T)
										or _sfi(aN, "data", 1, _T)
										or _sfi(aN, "item", 1, _T)
									then
										_tin(aL, aM)
									end
								end
							end
							local aM = {}
							for _, aN in _ip(aL) do
								local ok, aO = _pc(aK, aN)
								if ok and type(aO) == "table" then
									local aP = nil
									if type(aO.Coins) == "table" then
										aP = aO.Coins
									elseif type(aO["Basic Coin"]) == "table" then
										aP = aO
									end
									if type(aP) == "table" then
										local aQ = 0
										for k, aR in _pr(aP) do
											if type(aR) == "table" then
												local aS = type(k) == "string" and k or aR.Name
												if type(aS) == "string" and #aS > 0 then
													aQ += 1
													local aT = RT.CoinsData[aS] or {}
													local aU = _tn(aR.Cost or aR.Price or aR.Value or aT.Cost) or 0
													local aV = _tn(aR.Luck or aR.LuckMultiplier or aT.Luck) or aQ
													local aW = _tn(aR.Multiplier or aR.CashMultiplier or aT.Multiplier)
														or 1
													local aX = _tn(aR.Order or aR.Index or aT.Order) or aQ
													RT.CoinsData[aS] =
														{ Name = aS, Cost = aU, Luck = aV, Multiplier = aW, Order = aX }
													_tin(aM, aS)
												end
											end
										end
									end
								end
							end
							if #aM > 0 then
								table.sort(aM, function(a, b)
									local da = RT.CoinsData[a]
									local db = RT.CoinsData[b]
									local la = (da and da.Luck) or 0
									local lb = (db and db.Luck) or 0
									if la ~= lb then
										return la < lb
									end
									return (da and da.Order or 0) < (db and db.Order or 0)
								end)
								ah.AvailableCoins = aM
								if
									ae
									and ae.Options
									and ae.Options.BuyCoinSelect
									and ae.Options.BuyCoinSelect.SetValues
								then
									_pc(ae.Options.BuyCoinSelect.SetValues, ae.Options.BuyCoinSelect, aM)
								end
							end
							return RT.CoinsData
						end
						function aA.syncCoins(aK)
							RT.LastSyncCoinsAt = ay.now()
							local aL = az.find("SyncCoins")
							local aM = _F
							if aL and aL:IsA("RemoteEvent") and aL.OnClientEvent then
								if type(aL.OnClientEvent.Once) == "function" then
									aL.OnClientEvent:Once(function(aN)
										aM = _T
										if type(aN) == "table" and #aN > 0 then
											ah.OwnedCoins = aN
											table.clear(RT.OwnedSet)
											for i, aO in _ip(aN) do
												if type(aO) == "string" and #aO > 0 then
													RT.OwnedSet[aO] = _T
													if not RT.CoinsData[aO] then
														RT.CoinsData[aO] = {
															Name = aO,
															Order = i,
															Luck = i * 10,
															Cost = 0,
															Multiplier = i,
														}
													end
												end
											end
											if ae and ae.Options then
												if
													ae.Options.ThrowCoinSelect and ae.Options.ThrowCoinSelect.SetValues
												then
													_pc(
														ae.Options.ThrowCoinSelect.SetValues,
														ae.Options.ThrowCoinSelect,
														aN
													)
												end
												if
													ae.Options.BuyCoinSelect
													and ae.Options.BuyCoinSelect.SetValues
													and #ah.AvailableCoins <= #aw
												then
													_pc(
														ae.Options.BuyCoinSelect.SetValues,
														ae.Options.BuyCoinSelect,
														aN
													)
												end
											end
										end
									end)
								end
								az.fire("SyncCoins")
							elseif aL and aL:IsA("RemoteFunction") then
								local ok, aN = az.invoke("SyncCoins")
								if ok and type(aN) == "table" and #aN > 0 then
									aM = _T
									ah.OwnedCoins = aN
									table.clear(RT.OwnedSet)
									for _, c in _ip(aN) do
										if type(c) == "string" then
											RT.OwnedSet[c] = _T
										end
									end
								end
							end
							if aK and not aM then
								local aN = ay.now() + 1.0
								while not aM and ay.now() < aN and not S.Unloaded do
									_tkw(0.05)
								end
							end
							return ah.OwnedCoins
						end
						function aA.resolveBestOwnedByLuck()
							local aK = ah.OwnedCoins
							if type(aK) ~= "table" or #aK == 0 then
								aA.syncCoins(_F)
								aK = ah.OwnedCoins
							end
							if next(RT.CoinsData) == nil then
								aA.scanCoinDataModules()
							end
							local aL = ah.SelectedThrowCoin or "Basic Coin"
							local aM = -1
							if type(aK) == "table" then
								for aN, aO in _ip(aK) do
									if type(aO) == "string" and #aO > 0 then
										local aP = RT.CoinsData[aO]
										local aQ = (aP and _tn(aP.Luck)) or aN
										if aQ > aM then
											aM = aQ
											aL = aO
										end
									end
								end
							end
							return aL, aM
						end
						function aA.resolveBestAffordableCoin(aK)
							if next(RT.CoinsData) == nil then
								aA.scanCoinDataModules()
							end
							local aL = ay.getPlayerCash()
							local aM = nil
							local aN = -1
							for aO, aP in _pr(RT.CoinsData) do
								if type(aP) == "table" then
									local aQ = _tn(aP.Cost) or 0
									local aR = _tn(aP.Luck) or 0
									if aQ > 0 and aQ <= aL then
										if not (aK and RT.OwnedSet[aO]) then
											if aR > aN then
												aN = aR
												aM = aO
											end
										end
									end
								end
							end
							return aM, aN, aL
						end
						function aA.buyCoin(aK)
							if type(aK) ~= "string" or #aK == 0 then
								return _F
							end
							local ok = az.fire("BuyCoin", aK)
							if ok then
								RT.SessionCoinsBought += 1
								RT.OwnedSet[aK] = _T
							end
							return ok
						end
						ad.resolveBestCoin = function()
							local aK = aA.resolveBestOwnedByLuck()
							return aK
						end
					end
					do
						local aI = {
							"ring",
							"zone",
							"target",
							"land",
							"pad",
							"multi",
							"bonus",
							"bullseye",
							"circle",
							"tier",
							"stage",
							"area",
						}
						local function aJ(aK)
							local aL = _slw(_ts(aK or ""))
							for _, kw in _ip(aI) do
								if _sfi(aL, kw, 1, _T) then
									return _T
								end
							end
							return _F
						end
						local function aK(aL)
							local aM = aL:GetAttribute("Multiplier")
								or aL:GetAttribute("ValueMultiplier")
								or aL:GetAttribute("Bonus")
								or aL:GetAttribute("Mult")
							if type(aM) == "number" then
								return aM
							end
							for _, aN in _ip(aL:GetDescendants()) do
								if aN:IsA("NumberValue") or aN:IsA("IntValue") then
									local ln = _slw(aN.Name)
									if
										_sfi(ln, "mult", 1, _T)
										or _sfi(ln, "bonus", 1, _T)
										or _sfi(ln, "val", 1, _T)
									then
										return _tn(aN.Value) or 1
									end
								elseif aN:IsA("TextLabel") and type(aN.Text) == "string" then
									local aO = _smt(aN.Text, "([%d%.]+)%s*[xX]") or _smt(aN.Text, "[xX]%s*([%d%.]+)")
									local aP = _tn(aO)
									if aP and aP > 0 then
										return aP
									end
								end
							end
							local aN = _smt(aL.Name, "([%d%.]+)%s*[xX]") or _smt(aL.Name, "[xX]%s*([%d%.]+)")
							return _tn(aN) or 1
						end
						local function aL(aM)
							local aN = aM:GetAttribute("Locked")
							if aN == _T then
								return _F
							end
							local aO = aM:GetAttribute("Unlocked")
							if aO == _F then
								return _F
							end
							local aP = aM:FindFirstChild("Locked") or aM:FindFirstChild("Lock")
							if aP and aP:IsA("BoolValue") and aP.Value == _T then
								return _F
							end
							return _T
						end
						function aB.scanLandingZones()
							RT.LastZoneScanAt = ay.now()
							local aM = {
								{
									Name = "Default Pad",
									Position = ay.parseCoords(av)
										or _vn(-54.6961669921875, 0.7260000109672546, -163.96905517578),
									Multiplier = 1,
									Unlocked = _T,
									Instance = nil,
								},
							}
							local aN = { ["Default Pad"] = aM[1] }
							if not at then
								RT.LandingZones = aM
								RT.ZoneByName = aN
								return aM
							end
							local aO = {}
							local aP = {}
							for _, aQ in _ip(at:GetChildren()) do
								if aJ(aQ.Name) or aQ:IsA("Folder") or aQ:IsA("Model") then
									if not (am and am:GetPlayerFromCharacter(aQ)) then
										_tin(aP, aQ)
									end
								end
							end
							for _, aQ in _ip(aP) do
								local aR = { aQ }
								for _, aS in _ip(aQ:GetDescendants()) do
									if aS:IsA("BasePart") or aS:IsA("Model") then
										_tin(aR, aS)
									end
								end
								for _, aS in _ip(aR) do
									if aJ(aS.Name) and not aO[aS] then
										aO[aS] = _T
										local aT = ay.resolveInstancePos(aS)
										if aT then
											local aU = aK(aS)
											local aV = aL(aS)
											local aW = aS.Name
											if aU > 1 then
												aW = _sf("%s (%.1fx)", aS.Name, aU)
											end
											if not aN[aW] then
												local aX = {
													Name = aW,
													RawName = aS.Name,
													Position = aT,
													Multiplier = aU,
													Unlocked = aV,
													Instance = aS,
													Cost = _tn(aS:GetAttribute("Cost") or aS:GetAttribute("Price"))
														or 0,
												}
												_tin(aM, aX)
												aN[aW] = aX
											end
										end
									end
									if #aM >= 40 then
										break
									end
								end
								if #aM >= 40 then
									break
								end
							end
							RT.LandingZones = aM
							RT.ZoneByName = aN
							local aQ = {}
							for _, z in _ip(aM) do
								_tin(aQ, z.Name)
							end
							if
								ae
								and ae.Options
								and ae.Options.TargetLandingZone
								and ae.Options.TargetLandingZone.SetValues
							then
								_pc(ae.Options.TargetLandingZone.SetValues, ae.Options.TargetLandingZone, aQ)
							end
							return aM
						end
						function aB.getBestUnlockedZone()
							if #RT.LandingZones == 0 then
								aB.scanLandingZones()
							end
							local aM = RT.LandingZones[1]
							local aN = aM and aM.Multiplier or 1
							for _, z in _ip(RT.LandingZones) do
								if z.Unlocked and (z.Multiplier or 1) > aN then
									aM = z
									aN = z.Multiplier or 1
								end
							end
							return aM
						end
						function aB.resolveTargetCoords()
							local ox = _tn(ay.getFlag("CustomOffsetX", 0)) or 0
							local oy = _tn(ay.getFlag("CustomOffsetY", 0)) or 0
							local oz = _tn(ay.getFlag("CustomOffsetZ", 0)) or 0
							local aM = _vn(ox, oy, oz)
							if ay.getFlag("AutoTargetBestRing", _F) then
								local aN = aB.getBestUnlockedZone()
								if aN and _tf(aN.Position) == "Vector3" then
									return ay.formatCoords(aN.Position + aM), aN
								end
							end
							local aN = _ts(ay.getFlag("TargetLandingZone", "Default Pad"))
							if aN == "Custom" then
								local aO = _ts(ay.getFlag("CustomLandingCoords", av))
								local aP = ay.parseCoords(aO)
								if aP then
									return ay.formatCoords(aP + aM), nil
								end
							end
							local aO = RT.ZoneByName[aN]
							if aO and _tf(aO.Position) == "Vector3" then
								return ay.formatCoords(aO.Position + aM), aO
							end
							local aP = ay.parseCoords(ay.getFlag("CustomLandingCoords", av))
							if aP then
								return ay.formatCoords(aP + aM), nil
							end
							return av, nil
						end
						function aB.teleportToZone(aM)
							local aN = ay.getRoot()
							if not aN then
								return _F, "no_root"
							end
							local aO = RT.ZoneByName[_ts(aM or ay.getFlag("TargetLandingZone", "Default Pad"))]
							local aP = (aO and aO.Position) or ay.parseCoords(av)
							if not aP then
								return _F, "no_target"
							end
							local aQ = aN.CFrame.Rotation
							aN.CFrame = _cf(aP + _vn(0, 3.5, 0)) * aQ
							aN.AssemblyLinearVelocity = _V3.zero
							return _T
						end
						function aB.saveCurrentAsPad()
							local aM = ay.getRoot()
							if not aM then
								return _F
							end
							RT.SavedPadCFrame = aM.CFrame
							local aN = ay.formatCoords(aM.Position)
							ah.CustomLandingCoords = aN
							if
								ae
								and ae.Options
								and ae.Options.CustomLandingCoords
								and ae.Options.CustomLandingCoords.SetValue
							then
								_pc(ae.Options.CustomLandingCoords.SetValue, ae.Options.CustomLandingCoords, aN)
							end
							return _T, aN
						end
						function aB.stepStayNearThrowPad()
							if not ay.getFlag("StayNearThrowPad", _F) then
								return
							end
							local aM = ay.now()
							local cd = _tn(ay.getFlag("ThrowPadCooldown", 1.0)) or 1.0
							if aM - RT.LastPadReturnAt < cd then
								return
							end
							local aN = ay.getRoot()
							if not aN then
								return
							end
							local aO = (RT.SavedPadCFrame and RT.SavedPadCFrame.Position) or ay.parseCoords(av)
							if not aO then
								return
							end
							local aP = _tn(ay.getFlag("ThrowPadReturnDist", 36)) or 36
							if (aN.Position - aO).Magnitude > aP then
								RT.LastPadReturnAt = aM
								aN.CFrame = RT.SavedPadCFrame or (_cf(aO + _vn(0, 3.5, 0)) * aN.CFrame.Rotation)
								aN.AssemblyLinearVelocity = _V3.zero
							end
						end
					end
					do
						function aC.recordCalibrationSample(aI, aJ)
							local aK = _mf(_tn(aI) or 3)
							local aL = RT.CalibrationStats[aK]
							if not aL then
								aL = { throws = 0, totalGain = 0, avgGain = 0 }
								RT.CalibrationStats[aK] = aL
							end
							_tkd(0.35, function()
								if S.Unloaded then
									return
								end
								local aM = ay.getPlayerCash()
								local aN = _mx(0, aM - aJ)
								aL.throws += 1
								aL.totalGain += aN
								aL.avgGain = aL.totalGain / _mx(1, aL.throws)
								local aO = RT.BestCalibratedPower
								local aP = (RT.CalibrationStats[aO] and RT.CalibrationStats[aO].avgGain) or -1
								for p, st in _pr(RT.CalibrationStats) do
									if st.throws >= 1 and st.avgGain > aP then
										aP = st.avgGain
										aO = p
									end
								end
								RT.BestCalibratedPower = aO
							end)
						end
						function aC.computeEffectivePower()
							local aI = _ts(ay.getFlag("ThrowPowerMode", "Exact"))
							local aJ = _mx(1, _mf(_tn(ay.getFlag("ThrowPowerMin", 1)) or 1))
							local aK = _mx(aJ, _mf(_tn(ay.getFlag("ThrowPowerMax", 10)) or 10))
							if aI == "Sweep" then
								local p = RT.SweepPowerCursor
								if p < aJ or p > aK then
									p = aJ
								end
								RT.SweepPowerCursor = (p >= aK) and aJ or (p + 1)
								return p
							elseif aI == "Auto-Calibrate" then
								local aL = _tn(RT.BestCalibratedPower)
								if aL and aL >= aJ and aL <= aK then
									return aL
								end
							end
							return _mc(_mf(_tn(ay.getFlag("ThrowPower", 3)) or 3), 1, 25)
						end
						function aC.resolveCoinToThrow()
							local aI = _ts(ay.getFlag("ThrowTargetCoinMode", "Best Luck"))
							if aI == "Selected" then
								local aJ = _ts(ay.getFlag("ThrowCoinSelect", ah.SelectedThrowCoin or "Basic Coin"))
								if #aJ > 0 then
									return aJ
								end
							end
							return aA.resolveBestOwnedByLuck()
						end
						function aC.canThrowNow()
							if S.Unloaded or (ae and ae.Unloaded) then
								return _F
							end
							local aI = ay.now()
							if aI < RT.ThrowRejectedUntil then
								return _F
							end
							local aJ = _mx(0.05, _tn(ay.getFlag("ThrowInterval", 0.15)) or 0.15)
							local aK = _mx(0, _tn(ay.getFlag("ThrowJitterMs", 15)) or 0)
							local aL = (aK > 0) and (math.random(0, aK) / 1000) or 0
							if aI - RT.LastThrowAt < (aJ + aL) then
								return _F
							end
							local aM = _mx(1, _mf(_tn(ay.getFlag("MaxThrowsPerSec", 10)) or 10))
							local aN = {}
							for _, ts in _ip(RT.ThrowTimestamps) do
								if aI - ts < 1.0 then
									_tin(aN, ts)
								end
							end
							RT.ThrowTimestamps = aN
							if #aN >= aM then
								return _F
							end
							return _T
						end
						function aC.executeThrow(aI, aJ, aK)
							local aL = aI or aC.resolveCoinToThrow()
							local aM = _tn(aJ) or aC.computeEffectivePower()
							local aN, aO = aB.resolveTargetCoords()
							if type(aK) == "string" and #aK > 0 then
								aN = aK
							end
							local aP = ay.getPlayerCash()
							local aQ = ay.now()
							RT.LastThrowAt = aQ
							_tin(RT.ThrowTimestamps, aQ)
							local ok = az.fire("CoinLanded", aM, aN, aL)
							if ok then
								RT.SessionThrows += 1
								if ay.getFlag("DoubleThrow", _F) then
									az.fire("CoinLanded", aM, aN, aL)
									RT.SessionThrows += 1
								end
								if ay.getFlag("TrackSessionStats", _T) then
									aC.recordCalibrationSample(aM, aP)
								end
							end
							return ok, aL, aM, aN, aO
						end
						function aC.runCalibrationSweep()
							if RT.Calibrating then
								return _F
							end
							RT.Calibrating = _T
							table.clear(RT.CalibrationStats)
							local aI = _mx(1, _mf(_tn(ay.getFlag("ThrowPowerMin", 1)) or 1))
							local aJ = _mx(aI, _mf(_tn(ay.getFlag("ThrowPowerMax", 10)) or 10))
							_tks(function()
								ay.notify("Throw Calibration", _sf("Testing powers %d to %d...", aI, aJ), "Info", 3)
								local aK = aC.resolveCoinToThrow()
								for p = aI, aJ do
									if S.Unloaded or (ae and ae.Unloaded) or not RT.Calibrating then
										break
									end
									aC.executeThrow(aK, p, nil)
									_tkw(0.25)
								end
								_tkw(0.45)
								RT.Calibrating = _F
								local aL = RT.BestCalibratedPower
								local aM = RT.CalibrationStats[aL]
								local aN = aM and aM.avgGain or 0
								ah.ThrowPower = aL
								if ae and ae.Options and ae.Options.ThrowPower and ae.Options.ThrowPower.SetValue then
									_pc(ae.Options.ThrowPower.SetValue, ae.Options.ThrowPower, aL)
								end
								ay.notify(
									"Calibration Complete",
									_sf("Optimal Power: %d (avg +%s cash/throw)", aL, ay.formatNumber(aN)),
									"Success",
									4
								)
							end)
							return _T
						end
						function aC.step(aI)
							local aJ = ay.getFlag("AutoThrowCalibrated", _F)
							if not aJ then
								return
							end
							if ay.getFlag("AutoThrowSelected", _F) or ay.getFlag("AutoThrowBest", _F) then
								return
							end
							if not aC.canThrowNow() then
								return
							end
							aC.executeThrow(nil, nil, nil)
						end
					end
					do
						function aD.backupOriginals()
							if not au then
								return
							end
							if ah.OrigMoreLuck == nil then
								ah.OrigMoreLuck = au:GetAttribute("MoreLuck")
							end
							if ah.OrigInsaneLuck == nil then
								ah.OrigInsaneLuck = au:GetAttribute("InsaneLuck")
							end
							if ah.OrigStreak == nil then
								ah.OrigStreak = au:GetAttribute("Streak")
							end
							if ah.OrigDoubleThrow == nil then
								ah.OrigDoubleThrow = au:GetAttribute("DoubleThrow")
							end
						end
						function aD.applyLuckSpoof(aI)
							if not au then
								return _F
							end
							aD.backupOriginals()
							ah.LuckiestGuy = aI and _T or _F
							if aI then
								au:SetAttribute("MoreLuck", _T)
								au:SetAttribute("InsaneLuck", _T)
							else
								au:SetAttribute("MoreLuck", ah.OrigMoreLuck or _F)
								au:SetAttribute("InsaneLuck", ah.OrigInsaneLuck or _F)
							end
							return _T
						end
						function aD.applyStreakSpoof(aI, aJ)
							if not au then
								return _F
							end
							aD.backupOriginals()
							ah.SpoofStreak = aI and _T or _F
							local aK = _mx(1, _mf(_tn(aJ or ay.getFlag("SpoofStreakValue", 100)) or 100))
							if aI then
								au:SetAttribute("Streak", aK)
							else
								au:SetAttribute("Streak", ah.OrigStreak or 1)
							end
							return _T
						end
						function aD.applyDoubleThrow(aI)
							if not au then
								return _F
							end
							aD.backupOriginals()
							ah.DoubleThrow = aI and _T or _F
							if aI then
								au:SetAttribute("DoubleThrow", _T)
							else
								au:SetAttribute("DoubleThrow", ah.OrigDoubleThrow or _F)
							end
							return _T
						end
						function aD.reapplyIfActive()
							if not au then
								return
							end
							if ay.getFlag("LuckiestGuy", _F) then
								if au:GetAttribute("MoreLuck") ~= _T then
									au:SetAttribute("MoreLuck", _T)
								end
								if au:GetAttribute("InsaneLuck") ~= _T then
									au:SetAttribute("InsaneLuck", _T)
								end
							end
							if ay.getFlag("SpoofStreak", _F) then
								local aI = _mx(1, _mf(_tn(ay.getFlag("SpoofStreakValue", 100)) or 100))
								if au:GetAttribute("Streak") ~= aI then
									au:SetAttribute("Streak", aI)
								end
							end
							if ay.getFlag("DoubleThrow", _F) then
								if au:GetAttribute("DoubleThrow") ~= _T then
									au:SetAttribute("DoubleThrow", _T)
								end
							end
						end
						function aD.restoreOriginals()
							if not au then
								return
							end
							if ah.OrigMoreLuck ~= nil then
								_pc(au.SetAttribute, au, "MoreLuck", ah.OrigMoreLuck)
							else
								_pc(au.SetAttribute, au, "MoreLuck", _F)
							end
							if ah.OrigInsaneLuck ~= nil then
								_pc(au.SetAttribute, au, "InsaneLuck", ah.OrigInsaneLuck)
							else
								_pc(au.SetAttribute, au, "InsaneLuck", _F)
							end
							if ah.OrigStreak ~= nil then
								_pc(au.SetAttribute, au, "Streak", ah.OrigStreak)
							else
								_pc(au.SetAttribute, au, "Streak", 0)
							end
							if ah.OrigDoubleThrow ~= nil then
								_pc(au.SetAttribute, au, "DoubleThrow", ah.OrigDoubleThrow)
							else
								_pc(au.SetAttribute, au, "DoubleThrow", _F)
							end
						end
						function aD.step(aI)
							if not ay.getFlag("MaintainAttributesOnRespawn", _T) then
								return
							end
							local aJ = ay.now()
							if aJ - RT.LastAttrWatchAt < 0.75 then
								return
							end
							RT.LastAttrWatchAt = aJ
							aD.reapplyIfActive()
						end
					end
					do
						local aI =
							{ "coin", "drop", "orb", "gem", "cash", "pickup", "collect", "chest", "token", "reward" }
						local function aJ(aK)
							local aL = _slw(aK.Name)
							for _, kw in _ip(aI) do
								if _sfi(aL, kw, 1, _T) then
									return _T
								end
							end
							if aK:GetAttribute("Collectible") == _T or aK:GetAttribute("CoinValue") ~= nil then
								return _T
							end
							return _F
						end
						function aE.scanWorkspaceDrops()
							RT.LastDropScanAt = ay.now()
							local aK = {}
							if not at then
								RT.DropCache = aK
								return aK
							end
							local aL = ay.getCharacter()
							for _, aM in _ip(at:GetDescendants()) do
								if aM:IsA("BasePart") and aM.Parent then
									if not (aL and aM:IsDescendantOf(aL)) then
										local aN = aM:FindFirstChildOfClass("TouchTransmitter") ~= nil
										local aO = aM:FindFirstChildOfClass("ProximityPrompt") ~= nil
										local aP = aM:FindFirstChildOfClass("ClickDetector") ~= nil
										if (aN or aO or aP or (not aM.Anchored and aJ(aM))) and aJ(aM) then
											_tin(aK, aM)
										end
									end
								elseif (aM:IsA("ProximityPrompt") or aM:IsA("ClickDetector")) and aM.Parent then
									if not (aL and aM:IsDescendantOf(aL)) and aJ(aM.Parent) then
										_tin(aK, aM.Parent)
									end
								end
								if #aK >= 60 then
									break
								end
							end
							RT.DropCache = aK
							return aK
						end
						function aE.interactPart(aK, aL, aM)
							if not (aK and aL and aL.Parent) then
								return _F
							end
							local aN = _F
							if type(aM.firetouchinterest) == "function" then
								_pc(aM.firetouchinterest, aK, aL, 0)
								_pc(aM.firetouchinterest, aK, aL, 1)
								aN = _T
							end
							if ay.getFlag("AutoInteractPrompts", _F) then
								local aO = aL:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if aO and type(aM.fireproximityprompt) == "function" then
									_pc(aM.fireproximityprompt, aO)
									aN = _T
								end
								local aP = aL:FindFirstChildWhichIsA("ClickDetector", _T)
								if aP and type(aM.fireclickdetector) == "function" then
									_pc(aM.fireclickdetector, aP)
									aN = _T
								end
							end
							return aN
						end
						function aE.collectOnce()
							local aK = ay.getRoot()
							if not aK then
								return 0
							end
							if
								#RT.DropCache == 0
								or (
									ay.now() - RT.LastDropScanAt >= (
										_tn(ay.getFlag("CollectScanInterval", 0.35)) or 0.35
									)
								)
							then
								aE.scanWorkspaceDrops()
							end
							local aL = ay.getExecutorApis()
							local aM = _ts(ay.getFlag("CollectMode", "Magnet"))
							local aN = _tn(ay.getFlag("MagnetRadius", 85)) or 85
							local aO = _tn(ay.getFlag("MagnetPullSpeed", 70)) or 70
							local aP = 0
							for _, aQ in _ip(RT.DropCache) do
								if _tf(aQ) == "Instance" and aQ:IsA("BasePart") and aQ.Parent then
									local aR = (aQ.Position - aK.Position).Magnitude
									if aR <= aN then
										if aM == "Magnet" then
											if not aQ.Anchored then
												local aS = (aK.Position - aQ.Position)
												if aS.Magnitude > 1.5 then
													aQ.CFrame = aQ.CFrame + aS.Unit * _mn(aS.Magnitude, aO * 0.08)
												end
											end
											if aE.interactPart(aK, aQ, aL) then
												aP += 1
											end
										elseif aM == "TouchInterest" then
											if aE.interactPart(aK, aQ, aL) then
												aP += 1
											end
										elseif aM == "Teleport" then
											local aS = aK.CFrame
											aK.CFrame = aQ.CFrame + _vn(0, 2, 0)
											aE.interactPart(aK, aQ, aL)
											aK.CFrame = aS
											aP += 1
										end
									end
								end
							end
							RT.SessionCollectedDrops += aP
							return aP
						end
						function aE.step(aK)
							if not ay.getFlag("AutoCollectDrops", _F) then
								return
							end
							local aL = ay.now()
							if aL - RT.LastDropActionAt < 0.15 then
								return
							end
							RT.LastDropActionAt = aL
							aE.collectOnce()
						end
						function aF.tryBuyBestAffordable()
							local aK, _, aL = aA.resolveBestAffordableCoin(_T)
							if not aK then
								return _F, nil, aL
							end
							if aK ~= RT.LastBestAffordable then
								RT.LastBestAffordable = aK
								if ay.getFlag("NotifyOnBestCoinUpgrade", _T) then
									ay.notify("New Affordable Coin", "Buying " .. aK, "Info", 3)
								end
							end
							local ok = aA.buyCoin(aK)
							return ok, aK, aL
						end
						function aF.tryRebirth()
							local aK = ay.getPlayerCash()
							local aL = _tn(ay.getFlag("RebirthMinCash", 0)) or 0
							if aL > 0 and aK < aL then
								return _F, "insufficient_cash"
							end
							local aM, aN =
								az.findAny({ "Rebirth", "RequestRebirth", "DoRebirth", "Prestige", "Ascend" })
							if aM and aN then
								local ok = az.fire(aN)
								if ok then
									RT.SessionRebirths += 1
								end
								return ok, aN
							end
							return _F, "no_rebirth_remote"
						end
						function aF.tryUnlockZones()
							local aK = ay.getPlayerCash()
							local aL = ay.getExecutorApis()
							local aM = ay.getRoot()
							local aN = _F
							local aO, aP =
								az.findAny({ "UnlockZone", "BuyZone", "UnlockArea", "PurchaseZone", "UnlockWorld" })
							for _, z in _ip(RT.LandingZones) do
								if not z.Unlocked and (z.Cost <= 0 or aK >= z.Cost) then
									if aO and aP then
										local ok = az.fire(aP, z.RawName or z.Name)
										if ok then
											RT.SessionZonesUnlocked += 1
											aN = _T
										end
									elseif z.Instance and aM then
										local aQ = z.Instance:FindFirstChildWhichIsA("ProximityPrompt", _T)
										if aQ and type(aL.fireproximityprompt) == "function" then
											_pc(aL.fireproximityprompt, aQ)
											RT.SessionZonesUnlocked += 1
											aN = _T
										elseif type(aL.firetouchinterest) == "function" then
											local aR = z.Instance:IsA("BasePart") and z.Instance
												or z.Instance:FindFirstChildWhichIsA("BasePart", _T)
											if aR then
												_pc(aL.firetouchinterest, aM, aR, 0)
												_pc(aL.firetouchinterest, aM, aR, 1)
												RT.SessionZonesUnlocked += 1
												aN = _T
											end
										end
									end
								end
							end
							return aN
						end
						function aF.tryClaimRewards()
							local aK, aL = az.findAny({
								"ClaimReward",
								"ClaimDaily",
								"ClaimGift",
								"ClaimChest",
								"RedeemReward",
								"ClaimAchievement",
							})
							if aK and aL then
								return az.fire(aL)
							end
							return _F
						end
						function aF.step(aK)
							local aL = ay.now()
							if ay.getFlag("AutoSyncCoins", _T) then
								local aM = _mx(5, _tn(ay.getFlag("SyncCoinsInterval", 18.0)) or 18.0)
								if aL - RT.LastSyncCoinsAt >= aM then
									aA.syncCoins(_F)
								end
							end
							if ay.getFlag("AutoBuyBestCoin", _F) then
								local aM = _mx(0.25, _tn(ay.getFlag("AutoBuyInterval", 1.25)) or 1.25)
								if aL - RT.LastBuyBestAt >= aM then
									RT.LastBuyBestAt = aL
									aF.tryBuyBestAffordable()
								end
							end
							if ay.getFlag("AutoRebirth", _F) then
								local aM = _mx(0.5, _tn(ay.getFlag("RebirthCheckInterval", 3.0)) or 3.0)
								if aL - RT.LastRebirthAt >= aM then
									RT.LastRebirthAt = aL
									aF.tryRebirth()
								end
							end
							if ay.getFlag("AutoUnlockZones", _F) then
								local aM = _mx(0.5, _tn(ay.getFlag("ZoneUnlockInterval", 2.5)) or 2.5)
								if aL - RT.LastZoneUnlockAt >= aM then
									RT.LastZoneUnlockAt = aL
									aF.tryUnlockZones()
								end
							end
							if ay.getFlag("AutoClaimRewards", _F) then
								local aM = _mx(1.0, _tn(ay.getFlag("RewardClaimInterval", 4.0)) or 4.0)
								if aL - RT.LastRewardClaimAt >= aM then
									RT.LastRewardClaimAt = aL
									aF.tryClaimRewards()
								end
							end
						end
					end
					do
						RT.SessionStartCash = ay.getPlayerCash()
						RT.SessionLastCash = RT.SessionStartCash
						function aG.refreshCashCounters()
							local aI = ay.getPlayerCash()
							if aI > RT.SessionLastCash then
								RT.SessionCashGained += (aI - RT.SessionLastCash)
							end
							RT.SessionLastCash = aI
							return aI
						end
						function aG.getSnapshot()
							local aI = _mx(1, ay.now() - RT.SessionStartAt)
							local aJ = aG.refreshCashCounters()
							local aK, aL = aA.resolveBestOwnedByLuck()
							local aM, aN = aA.resolveBestAffordableCoin(_T)
							local aO, aP = aB.resolveTargetCoords()
							local aQ = au and au:GetAttribute("Streak") or 0
							return {
								ElapsedSec = aI,
								ElapsedText = ay.formatDuration(aI),
								Throws = RT.SessionThrows,
								ThrowsPerMin = (RT.SessionThrows / aI) * 60,
								Rejects = RT.SessionRejects,
								Cash = aJ,
								CashGained = RT.SessionCashGained,
								CashPerHour = (RT.SessionCashGained / aI) * 3600,
								BestOwned = aK,
								BestOwnedLuck = aL,
								BestAffordable = aM or "None",
								BestAffordableLuck = aN,
								ActivePower = aC.computeEffectivePower(),
								TargetZone = (aP and aP.Name) or _ts(ay.getFlag("TargetLandingZone", "Default Pad")),
								TargetCoords = aO,
								Streak = _tn(aQ) or 0,
								CollectedDrops = RT.SessionCollectedDrops,
							}
						end
						function aG.reset()
							RT.SessionStartAt = ay.now()
							RT.SessionThrows = 0
							RT.SessionRejects = 0
							RT.SessionStartCash = ay.getPlayerCash()
							RT.SessionLastCash = RT.SessionStartCash
							RT.SessionCashGained = 0
							RT.SessionCollectedDrops = 0
							RT.SessionZonesUnlocked = 0
							RT.SessionRebirths = 0
							RT.SessionCoinsBought = 0
							table.clear(RT.CalibrationStats)
						end
						function aG.dispatchWebhookReport(aI)
							if not aI and not ay.getFlag("WebhookFarmReports", _F) then
								return _F
							end
							local aJ = ay.trim(_ts(ay.getFlag("WebhookFarmUrl", "")))
							if #aJ < 12 or not _smt(aJ, "^https?://") then
								return _F
							end
							local aK = ay.now()
							local aL = _mx(30, _tn(ay.getFlag("WebhookFarmInterval", 300)) or 300)
							if not aI and (aK - RT.LastWebhookAt < aL) then
								return _F
							end
							local aM = ay.getExecutorApis()
							if type(aM.request) ~= "function" or not ap then
								return _F
							end
							RT.LastWebhookAt = aK
							local aN = aG.getSnapshot()
							local aO = {
								username = "Katalyst — Throw a Coin",
								embeds = {
									{
										title = "Farm Telemetry Snapshot",
										color = 5793266,
										fields = {
											{ name = "Session Time", value = aN.ElapsedText, inline = _T },
											{
												name = "Throws",
												value = _sf("%d (%.1f/m)", aN.Throws, aN.ThrowsPerMin),
												inline = _T,
											},
											{
												name = "Cash Gained",
												value = _sf(
													"%s (%s/hr)",
													ay.formatNumber(aN.CashGained),
													ay.formatNumber(aN.CashPerHour)
												),
												inline = _T,
											},
											{ name = "Best Owned Coin", value = _ts(aN.BestOwned), inline = _T },
											{ name = "Best Affordable", value = _ts(aN.BestAffordable), inline = _T },
											{ name = "Target Zone", value = _ts(aN.TargetZone), inline = _T },
										},
									},
								},
							}
							local aP, aQ = _pc(ap.JSONEncode, ap, aO)
							if not aP then
								return _F
							end
							_tks(function()
								_pc(
									aM.request,
									{ Url = aJ, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = aQ }
								)
							end)
							return _T
						end
						function aG.updateLabels()
							local aI = ay.now()
							if aI - RT.LastLabelUpdateAt < 0.45 then
								return
							end
							RT.LastLabelUpdateAt = aI
							local aJ = aG.getSnapshot()
							if RT.UI.StatsTable and type(RT.UI.StatsTable.Set) == "function" then
								_pc(RT.UI.StatsTable.Set, RT.UI.StatsTable, "Session", aJ.ElapsedText)
								_pc(
									RT.UI.StatsTable.Set,
									RT.UI.StatsTable,
									"Throws",
									_sf("%d (%.0f/m)", aJ.Throws, aJ.ThrowsPerMin)
								)
								_pc(RT.UI.StatsTable.Set, RT.UI.StatsTable, "Cash/Hr", ay.formatNumber(aJ.CashPerHour))
								_pc(RT.UI.StatsTable.Set, RT.UI.StatsTable, "Best Owned", _ts(aJ.BestOwned))
								_pc(RT.UI.StatsTable.Set, RT.UI.StatsTable, "Next Buy", _ts(aJ.BestAffordable))
								_pc(RT.UI.StatsTable.Set, RT.UI.StatsTable, "Streak", _ts(aJ.Streak))
							end
							if RT.UI.SummaryLabel and type(RT.UI.SummaryLabel.SetText) == "function" then
								local aK = _sf(
									"Zone: %s | Power: %d | Drops: %d | Rejects: %d",
									_ts(aJ.TargetZone),
									_tn(aJ.ActivePower) or 3,
									_tn(aJ.CollectedDrops) or 0,
									_tn(aJ.Rejects) or 0
								)
								_pc(RT.UI.SummaryLabel.SetText, RT.UI.SummaryLabel, aK)
							end
						end
					end
					do
						local function aI(aJ, aK, aL)
							if not aJ or not ay.controlMissing(aK) then
								return nil
							end
							RT.RegisteredControls[aK] = _T
							return aJ:AddToggle(aK, aL)
						end
						local function aJ(aK, aL, aM)
							if not aK or not ay.controlMissing(aL) then
								return nil
							end
							RT.RegisteredControls[aL] = _T
							return aK:AddSlider(aL, aM)
						end
						local function aK(aL, aM, aN)
							if not aL or not ay.controlMissing(aM) then
								return nil
							end
							RT.RegisteredControls[aM] = _T
							return aL:AddDropdown(aM, aN)
						end
						local function aL(aM, aN, aO)
							if not aM or not ay.controlMissing(aN) then
								return nil
							end
							RT.RegisteredControls[aN] = _T
							return aM:AddInput(aN, aO)
						end
						local function aM()
							if not (ae and ae.Options) then
								return
							end
							local aN = ae.Options.DoubleThrow
							if type(aN) == "table" and type(aN.OnChanged) == "function" then
								aN:OnChanged(function(aO)
									ah.DoubleThrow = aO and _T or _F
								end)
							end
							local aO = ae.Options.LuckiestGuy
							if type(aO) == "table" and type(aO.OnChanged) == "function" then
								aO:OnChanged(function(aP)
									ah.LuckiestGuy = aP and _T or _F
								end)
							end
							local aP = ae.Options.SpoofStreak
							if type(aP) == "table" and type(aP.OnChanged) == "function" then
								aP:OnChanged(function(aQ)
									ah.SpoofStreak = aQ and _T or _F
									if aQ then
										aD.applyStreakSpoof(_T, ay.getFlag("SpoofStreakValue", 100))
									end
								end)
							end
						end
						function UI.buildExtensions()
							aM()
							local aN = ag.FarmTab or ad.FarmTab
							if not aN or type(aN.AddGroupbox) ~= "function" then
								return
							end
							do
								local aO = aN:AddGroupbox("Throw Calibration", "target")
								aI(aO, "AutoThrowCalibrated", {
									Text = "Auto Throw (Calibrated)",
									Description = "Runs precision throw loop with power calibration, jitter, and target zone coords",
									Default = ah.AutoThrowCalibrated,
									Callback = function(v)
										ah.AutoThrowCalibrated = v and _T or _F
									end,
								})
								aK(aO, "ThrowTargetCoinMode", {
									Text = "Calibrated Coin Mode",
									Values = { "Best Luck", "Selected" },
									Default = ah.ThrowTargetCoinMode,
									Callback = function(v)
										if type(v) == "string" then
											ah.ThrowTargetCoinMode = v
										end
									end,
								})
								aK(aO, "ThrowPowerMode", {
									Text = "Power Calibration Mode",
									Values = { "Exact", "Auto-Calibrate", "Sweep" },
									Default = ah.ThrowPowerMode,
									Callback = function(v)
										if type(v) == "string" then
											ah.ThrowPowerMode = v
										end
									end,
								})
								aJ(aO, "ThrowPower", {
									Text = "Throw Power",
									Min = 1,
									Max = 15,
									Default = ah.ThrowPower,
									Decimals = 0,
									Callback = function(v)
										ah.ThrowPower = _tn(v) or 3
									end,
								})
								aJ(aO, "ThrowInterval", {
									Text = "Throw Interval",
									Min = 0.05,
									Max = 2.0,
									Default = ah.ThrowInterval,
									Decimals = 2,
									Suffix = "s",
									Callback = function(v)
										ah.ThrowInterval = _tn(v) or 0.15
									end,
								})
								aJ(aO, "ThrowJitterMs", {
									Text = "Human Timing Jitter",
									Min = 0,
									Max = 250,
									Default = ah.ThrowJitterMs,
									Decimals = 0,
									Suffix = "ms",
									Callback = function(v)
										ah.ThrowJitterMs = _tn(v) or 15
									end,
								})
								aJ(aO, "MaxThrowsPerSec", {
									Text = "Max Throws / Sec",
									Min = 1,
									Max = 20,
									Default = ah.MaxThrowsPerSec,
									Decimals = 0,
									Callback = function(v)
										ah.MaxThrowsPerSec = _tn(v) or 10
									end,
								})
								aI(aO, "PauseOnThrowRejected", {
									Text = "Backoff On ThrowRejected",
									Description = "Pauses auto-throw briefly if the server emits ThrowRejected",
									Default = ah.PauseOnThrowRejected,
									Callback = function(v)
										ah.PauseOnThrowRejected = v and _T or _F
									end,
								})
								aI(aO, "StayNearThrowPad", {
									Text = "Anchor Near Throw Pad",
									Description = "Returns you to the saved throw pad if you drift too far",
									Default = ah.StayNearThrowPad,
									Callback = function(v)
										ah.StayNearThrowPad = v and _T or _F
									end,
								})
								aO:AddButtonRow({
									Text = "Calibrate Power",
									Func = function()
										aC.runCalibrationSweep()
									end,
								}, {
									Text = "Throw Calibrated",
									Func = function()
										aC.executeThrow(nil, nil, nil)
									end,
								})
							end
							do
								local aO = aN:AddGroupbox("Landing Rings & Zones", "compass")
								aB.scanLandingZones()
								local aP = {}
								for _, z in _ip(RT.LandingZones) do
									_tin(aP, z.Name)
								end
								aK(aO, "TargetLandingZone", {
									Text = "Target Landing Zone",
									Values = aP,
									Default = ah.TargetLandingZone,
									Callback = function(v)
										if type(v) == "string" then
											ah.TargetLandingZone = v
										end
									end,
								})
								aI(aO, "AutoTargetBestRing", {
									Text = "Auto Target Highest Ring",
									Description = "Automatically selects the highest-multiplier unlocked ring/pad",
									Default = ah.AutoTargetBestRing,
									Callback = function(v)
										ah.AutoTargetBestRing = v and _T or _F
									end,
								})
								aL(aO, "CustomLandingCoords", {
									Text = "Custom Landing Coords",
									Default = ah.CustomLandingCoords,
									Placeholder = av,
									EnterOnly = _T,
									Callback = function(v)
										local aQ = ay.trim(v)
										if ay.parseCoords(aQ) then
											ah.CustomLandingCoords = aQ
										end
									end,
								})
								aJ(aO, "CustomOffsetX", {
									Text = "Landing Offset X",
									Min = -25,
									Max = 25,
									Default = ah.CustomOffsetX,
									Decimals = 1,
									Callback = function(v)
										ah.CustomOffsetX = _tn(v) or 0
									end,
								})
								aJ(aO, "CustomOffsetY", {
									Text = "Landing Offset Y",
									Min = -10,
									Max = 25,
									Default = ah.CustomOffsetY,
									Decimals = 1,
									Callback = function(v)
										ah.CustomOffsetY = _tn(v) or 0
									end,
								})
								aJ(aO, "CustomOffsetZ", {
									Text = "Landing Offset Z",
									Min = -25,
									Max = 25,
									Default = ah.CustomOffsetZ,
									Decimals = 1,
									Callback = function(v)
										ah.CustomOffsetZ = _tn(v) or 0
									end,
								})
								aO:AddButtonRow({
									Text = "Scan Rings",
									Func = function()
										local aQ = aB.scanLandingZones()
										ay.notify("Landing Zones", _sf("Found %d target zone(s)", #aQ), "Info", 3)
									end,
								}, {
									Text = "TP To Zone",
									Func = function()
										aB.teleportToZone(ay.getFlag("TargetLandingZone", "Default Pad"))
									end,
								})
								aO:AddButton({
									Text = "Use Current Position As Target",
									Description = "Saves your current HumanoidRootPart position as Custom Landing Coords",
									Func = function()
										local ok, aQ = aB.saveCurrentAsPad()
										if ok then
											ay.notify("Target Saved", aQ, "Success", 3)
										end
									end,
								})
							end
							do
								local aO = aN:AddGroupbox("Auto-Collect & Magnet", "magnet")
								aI(aO, "AutoCollectDrops", {
									Text = "Auto Collect Coins / Drops",
									Description = "Pulls or collects dropped coins and reward pickups nearby",
									Default = ah.AutoCollectDrops,
									Callback = function(v)
										ah.AutoCollectDrops = v and _T or _F
									end,
								})
								aK(aO, "CollectMode", {
									Text = "Collection Mode",
									Values = { "Magnet", "TouchInterest", "Teleport" },
									Default = ah.CollectMode,
									Callback = function(v)
										if type(v) == "string" then
											ah.CollectMode = v
										end
									end,
								})
								aJ(aO, "MagnetRadius", {
									Text = "Magnet Radius",
									Min = 10,
									Max = 350,
									Default = ah.MagnetRadius,
									Decimals = 0,
									Suffix = "m",
									Callback = function(v)
										ah.MagnetRadius = _tn(v) or 85
									end,
								})
								aJ(aO, "MagnetPullSpeed", {
									Text = "Magnet Pull Speed",
									Min = 15,
									Max = 250,
									Default = ah.MagnetPullSpeed,
									Decimals = 0,
									Callback = function(v)
										ah.MagnetPullSpeed = _tn(v) or 70
									end,
								})
								aI(aO, "AutoInteractPrompts", {
									Text = "Auto Trigger Prompts / Clicks",
									Description = "Fires ProximityPrompts & ClickDetectors on nearby pickups",
									Default = ah.AutoInteractPrompts,
									Callback = function(v)
										ah.AutoInteractPrompts = v and _T or _F
									end,
								})
							end
							do
								local aO = aN:AddGroupbox("Progression & Multipliers", "trending-up")
								aI(aO, "AutoBuyBestCoin", {
									Text = "Auto Buy Best Affordable Coin",
									Description = "Buys the highest-Luck coin your Cash can afford",
									Default = ah.AutoBuyBestCoin,
									Callback = function(v)
										ah.AutoBuyBestCoin = v and _T or _F
									end,
								})
								aI(aO, "AutoSyncCoins", {
									Text = "Periodic SyncCoins",
									Description = "Periodically refreshes unlocked coins and catalog Luck values",
									Default = ah.AutoSyncCoins,
									Callback = function(v)
										ah.AutoSyncCoins = v and _T or _F
									end,
								})
								aI(aO, "MaintainAttributesOnRespawn", {
									Text = "Persist Spoofed Attributes",
									Description = "Re-applies MoreLuck, InsaneLuck, Streak & DoubleThrow on respawn/reset",
									Default = ah.MaintainAttributesOnRespawn,
									Callback = function(v)
										ah.MaintainAttributesOnRespawn = v and _T or _F
									end,
								})
								aJ(aO, "SpoofStreakValue", {
									Text = "Spoofed Streak Value",
									Min = 1,
									Max = 500,
									Default = ah.SpoofStreakValue,
									Decimals = 0,
									Callback = function(v)
										ah.SpoofStreakValue = _tn(v) or 100
										if ay.getFlag("SpoofStreak", _F) then
											aD.applyStreakSpoof(_T, ah.SpoofStreakValue)
										end
									end,
								})
								aI(aO, "AutoRebirth", {
									Text = "Auto Rebirth",
									Description = "Automatically triggers Rebirth when Cash meets threshold",
									Default = ah.AutoRebirth,
									Callback = function(v)
										ah.AutoRebirth = v and _T or _F
									end,
								})
								aL(aO, "RebirthMinCash", {
									Text = "Rebirth Min Cash (0 = Any)",
									Default = _ts(ah.RebirthMinCash),
									Placeholder = "0",
									EnterOnly = _T,
									Callback = function(v)
										ah.RebirthMinCash = _mx(0, _tn(v) or 0)
									end,
								})
								aI(aO, "AutoUnlockZones", {
									Text = "Auto Unlock Zones",
									Description = "Unlocks new landing zones/areas when affordable",
									Default = ah.AutoUnlockZones,
									Callback = function(v)
										ah.AutoUnlockZones = v and _T or _F
									end,
								})
								aI(aO, "AutoClaimRewards", {
									Text = "Auto Claim Rewards",
									Description = "Periodically claims daily/chest/achievement rewards",
									Default = ah.AutoClaimRewards,
									Callback = function(v)
										ah.AutoClaimRewards = v and _T or _F
									end,
								})
								aO:AddButtonRow({
									Text = "Buy Best Coin",
									Func = function()
										local ok, aP, aQ = aF.tryBuyBestAffordable()
										if ok and aP then
											ay.notify("Coin Purchased", "Bought " .. _ts(aP), "Success", 3)
										else
											ay.notify(
												"Buy Best Coin",
												_sf("No affordable upgrade (Cash: %s)", ay.formatNumber(aQ)),
												"Info",
												3
											)
										end
									end,
								}, {
									Text = "Sync Catalog",
									Func = function()
										aA.scanCoinDataModules()
										aA.syncCoins(_F)
										local aP = aA.resolveBestOwnedByLuck()
										ay.notify("Catalog Synced", "Best owned by Luck: " .. _ts(aP), "Success", 3)
									end,
								})
							end
							do
								local aO = aN:AddGroupbox("Farm Telemetry", "activity")
								if type(aO.AddTable) == "function" then
									RT.UI.StatsTable = aO:AddTable(
										"Live Farm Stats",
										{
											Columns = 3,
											Rows = {
												{ "Session", "0s" },
												{ "Throws", "0 (0/m)" },
												{ "Cash/Hr", "0" },
												{ "Best Owned", _ts(ah.SelectedThrowCoin or "Basic Coin") },
												{ "Next Buy", "None" },
												{ "Streak", "0" },
											},
										}
									)
								end
								if type(aO.AddLabel) == "function" then
									RT.UI.SummaryLabel =
										aO:AddLabel("Zone: Default Pad | Power: 3 | Drops: 0 | Rejects: 0")
								end
								aI(aO, "WebhookFarmReports", {
									Text = "Webhook Farm Reports",
									Description = "Posts periodic farm telemetry snapshots to your Discord webhook",
									Default = ah.WebhookFarmReports,
									Callback = function(v)
										ah.WebhookFarmReports = v and _T or _F
									end,
								})
								aL(aO, "WebhookFarmUrl", {
									Text = "Farm Webhook URL",
									Default = ah.WebhookFarmUrl,
									Placeholder = "https://discord.com/api/webhooks/...",
									EnterOnly = _T,
									Callback = function(v)
										ah.WebhookFarmUrl = ay.trim(v)
									end,
								})
								aO:AddButtonRow({
									Text = "Send Report",
									Func = function()
										if aG.dispatchWebhookReport(_T) then
											ay.notify("Webhook", "Farm report sent", "Success", 3)
										else
											ay.notify("Webhook", "Invalid webhook URL or HTTP unavailable", "Error", 3)
										end
									end,
								}, {
									Text = "Reset Stats",
									Func = function()
										aG.reset()
										ay.notify("Telemetry", "Session stats reset", "Info", 2)
									end,
								})
							end
						end
					end
					do
						ax.Util = ay
						ax.Remotes = az
						ax.Catalog = aA
						ax.Zones = aB
						ax.ThrowEngine = aC
						ax.LuckSys = aD
						ax.Collect = aE
						ax.Progression = aF
						ax.Telemetry = aG
						ax.throwOnce = function(aI, aJ, aK)
							return aC.executeThrow(aI, aJ, aK)
						end
						ax.throwBest = function(aI, aJ)
							local aK = aA.resolveBestOwnedByLuck()
							return aC.executeThrow(aK, aI, aJ)
						end
						ax.calibratePower = function()
							return aC.runCalibrationSweep()
						end
						ax.syncCoins = function(aI)
							return aA.syncCoins(aI)
						end
						ax.scanCoins = function()
							return aA.scanCoinDataModules()
						end
						ax.resolveBestOwnedCoin = function()
							return aA.resolveBestOwnedByLuck()
						end
						ax.resolveBestAffordableCoin = function(aI)
							return aA.resolveBestAffordableCoin(aI)
						end
						ax.scanLandingZones = function()
							return aB.scanLandingZones()
						end
						ax.getTargetCoords = function()
							return aB.resolveTargetCoords()
						end
						ax.teleportToZone = function(aI)
							return aB.teleportToZone(aI)
						end
						ax.applyLuckSpoof = function(aI)
							return aD.applyLuckSpoof(aI)
						end
						ax.applyStreakSpoof = function(aI, aJ)
							return aD.applyStreakSpoof(aI, aJ)
						end
						ax.applyDoubleThrow = function(aI)
							return aD.applyDoubleThrow(aI)
						end
						ax.collectDropsOnce = function()
							return aE.collectOnce()
						end
						ax.tryBuyBestAffordable = function()
							return aF.tryBuyBestAffordable()
						end
						ax.tryRebirth = function()
							return aF.tryRebirth()
						end
						ax.tryUnlockZones = function()
							return aF.tryUnlockZones()
						end
						ax.getTelemetry = function()
							return aG.getSnapshot()
						end
						ax.resetTelemetry = function()
							return aG.reset()
						end
						function aH.step(dt)
							if S.Unloaded or (ae and ae.Unloaded) or not au then
								return
							end
							local aI = ay.now()
							if aI - RT.LastCoinScanAt >= 20.0 then
								aA.scanCoinDataModules()
							end
							if aI - RT.LastZoneScanAt >= 12.0 then
								aB.scanLandingZones()
							end
							aB.stepStayNearThrowPad()
							aD.step(dt)
							aC.step(dt)
							aE.step(dt)
							aF.step(dt)
							aG.updateLabels()
							aG.dispatchWebhookReport(_F)
						end
						if au and au.CharacterAdded then
							ay.trackConn(
								"Mod02_CharacterAdded",
								au.CharacterAdded:Connect(function()
									table.clear(RT.DropCache)
									_tkd(0.8, function()
										if not S.Unloaded and ay.getFlag("MaintainAttributesOnRespawn", _T) then
											aD.reapplyIfActive()
										end
									end)
								end)
							)
						end
						aA.scanCoinDataModules()
						az.bindClientEvents()
						UI.buildExtensions()
						aB.scanLandingZones()
						if type(S.StepHooks) == "table" then
							_tin(S.StepHooks, {
								name = "Module02_AutoThrowCoinFarm",
								fn = function(dt)
									ak("Module02_Step", aH.step, dt)
								end,
							})
						end
						if type(S.UnloadHooks) == "table" then
							_tin(S.UnloadHooks, function()
								RT.Calibrating = _F
								ah.AutoThrowCalibrated = _F
								ah.AutoCollectDrops = _F
								ah.AutoBuyBestCoin = _F
								ah.AutoRebirth = _F
								ah.AutoUnlockZones = _F
								ah.AutoClaimRewards = _F
								ah.WebhookFarmReports = _F
								aD.restoreOriginals()
								ay.disconnectAll()
								table.clear(RT.DropCache)
								table.clear(RT.LandingZones)
								table.clear(RT.ZoneByName)
								table.clear(RT.CalibrationStats)
								table.clear(RT.RegisteredControls)
							end)
						end
					end
				end
			end)()
			if type(ac) == "function" then
				ac(ab)
			end
		end
		do
			local ac = (function()
				return function(ad)
					if type(ad) ~= "table" then
						return
					end
					local ae = ad.Library
					local af = ad.Window
					local ag = ad.Tabs or {}
					local ah = ag.ShopTab or ad.ShopTab
					local ai = ag.FarmTab or ad.FarmTab
					local aj = ag.UtilityTab or ad.UtilityTab
					local S = ad.S or {}
					local ak = ad.State or {}
					local al = ad.Players or game:GetService("Players")
					local am = ad.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local an = ad.RunService or game:GetService("RunService")
					local ao = ad.TeleportService or game:GetService("TeleportService")
					local ap = ad.HttpService or game:GetService("HttpService")
					local aq = game:GetService("TweenService")
					local ar = game:GetService("UserInputService")
					local as = game:GetService("TextService")
					local at = game:GetService("Stats")
					local au = game:GetService("MarketplaceService")
					local av = game:GetService("CoreGui")
					local aw = ad.LocalPlayer or (al and al.LocalPlayer)
					local ax = ad.CLEAN_SLUG or "Throw_a_Coin"
					local ay = ad.DEFAULT_COINS
						or {
							"Basic Coin",
							"Bronze Coin",
							"Silver Coin",
							"Gold Coin",
							"Emerald Coin",
							"Diamond Coin",
							"Ruby Coin",
							"Cosmic Coin",
						}
					local az = ad.safeCall
					if type(az) ~= "function" then
						az = function(aA, fn, ...)
							local ok, aB = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:" .. _ts(ax) .. "] " .. _ts(aA) .. ": " .. _ts(aB))
							end
							return ok, aB
						end
					end
					local aA = ad.getFlag
					if type(aA) ~= "function" then
						aA = function(aB, aC)
							if type(ak) == "table" and ak[aB] ~= nil then
								return ak[aB]
							end
							local aD = ae and ae.Flags or {}
							if aD[aB] ~= nil then
								return aD[aB]
							end
							local aE = ae and ae.Options and ae.Options[aB]
							if type(aE) == "table" and aE.Value ~= nil then
								return aE.Value
							end
							return aC
						end
					end
					local aB = {
						getgenv = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil,
						gethui = _rg(_G, "gethui"),
						request = _rg(_G, "request"),
						http_request = _rg(_G, "http_request"),
						syn = _rg(_G, "syn"),
						http = _rg(_G, "http"),
						setclipboard = _rg(_G, "setclipboard"),
						toclipboard = _rg(_G, "toclipboard"),
						readfile = _rg(_G, "readfile"),
						writefile = _rg(_G, "writefile"),
						makefolder = _rg(_G, "makefolder"),
						delfile = _rg(_G, "delfile"),
						isfile = _rg(_G, "isfile"),
						isfolder = _rg(_G, "isfolder"),
						listfiles = _rg(_G, "listfiles"),
						firetouchinterest = _rg(_G, "firetouchinterest"),
						fireproximityprompt = _rg(_G, "fireproximityprompt"),
						fireclickdetector = _rg(_G, "fireclickdetector"),
						hookmetamethod = _rg(_G, "hookmetamethod"),
						newcclosure = _rg(_G, "newcclosure"),
						checkcaller = _rg(_G, "checkcaller"),
						getnamecallmethod = _rg(_G, "getnamecallmethod"),
						getthreadidentity = _rg(_G, "getthreadidentity"),
						identifyexecutor = _rg(_G, "identifyexecutor"),
					}
					local function aC()
						if type(aB.getgenv) == "function" then
							local ok, aD = _pc(aB.getgenv)
							if ok and type(aD) == "table" then
								return aD
							end
						end
						return nil
					end
					local function aD()
						if type(aB.request) == "function" then
							return aB.request
						end
						if type(aB.http_request) == "function" then
							return aB.http_request
						end
						if type(aB.syn) == "table" and type(aB.syn.request) == "function" then
							return aB.syn.request
						end
						if type(aB.http) == "table" and type(aB.http.request) == "function" then
							return aB.http.request
						end
						return nil
					end
					local function aE(aF)
						local fn = aB.setclipboard or aB.toclipboard
						if type(fn) ~= "function" then
							return _F
						end
						local ok = _pc(fn, _ts(aF or ""))
						return ok
					end
					local function aF(aG)
						if not ae or type(ae.Options) ~= "table" then
							return _F
						end
						return ae.Options[aG] == nil and (not ae.Toggles or ae.Toggles[aG] == nil)
					end
					local function aG(aH, aI)
						if ae and ae.Options and ae.Options[aH] ~= nil then
							local aJ = ae.Options[aH]
							if type(aJ) == "table" and aJ.Value ~= nil then
								return aJ.Value
							end
						end
						if ae and ae.Toggles and ae.Toggles[aH] ~= nil then
							local aJ = ae.Toggles[aH]
							if type(aJ) == "table" and aJ.Value ~= nil then
								return aJ.Value
							end
						end
						if ae and ae.Flags and ae.Flags[aH] ~= nil then
							return ae.Flags[aH]
						end
						return aA(aH, aI)
					end
					local function aH(aI, aJ, aK, aL)
						if ae and type(ae.Notify) == "function" then
							_pc(function()
								ae:Notify({
									Title = _ts(aI or "Throw a Coin"),
									Description = _ts(aJ or ""),
									Time = _tn(aK) or 3,
									Duration = _tn(aK) or 3,
									Type = aL or "Info",
								})
							end)
						end
					end
					local aI = ad.ShopExt or {}
					ad.ShopExt = aI
					local aJ = aI.State
						or {
							Initialized = _T,
							SessionStart = os.clock(),
							LocalConnections = {},
							WarnedOnce = {},
							AutoSellInterval = 1.0,
							SellBurstCount = 1,
							LastSellTick = 0,
							TotalSellsFired = 0,
							AutoBuyBestAffordable = _F,
							AutoBuyInterval = 1.0,
							AutoBuyAllInterval = 0.5,
							AutoBuyAllPerCoinDelay = 0.1,
							LastBuyTick = 0,
							LastBuyAllTick = 0,
							LastBuyBestTick = 0,
							LastSyncTick = 0,
							TotalCoinBuysFired = 0,
							CoinMetadata = {},
							OwnedCoinSet = { ["Basic Coin"] = _T },
							DiscoveredUpgrades = { "Luck Multiplier", "Value Multiplier" },
							SelectedUpgrade = "Luck Multiplier",
							AutoUpgradeSelected = _F,
							AutoUpgradeAll = _F,
							UpgradeInterval = 1.0,
							UpgradeBurstCount = 1,
							LastUpgradeTick = 0,
							TotalUpgradesFired = 0,
							ThrowRejectedAlerts = _F,
							LastThrowRejectedAt = 0,
							ThrowRejectedCount = 0,
							ShopStatsRefreshInterval = 1.0,
							LastStatsTick = 0,
							LastCatalogTick = 0,
							Ragdoll = _F,
							RagdollLoopActive = _F,
							Freeze = _F,
							FreezeLoopActive = _F,
							Spin = _F,
							SpinLoopActive = _F,
							EspClones = {},
							EspTracked = {},
							PatternCfg = { Kind = "None", Strength = 35 },
							ServerCache = {},
							ServerLabels = {},
							FeedbackPanel = nil,
							RateLimits = {},
							ScriptsRunning = {},
						}
					aI.State = aJ
					local function aK(aL, aM)
						if not aJ.WarnedOnce[aL] then
							aJ.WarnedOnce[aL] = _T
							warn("[KatalystHub:" .. _ts(ax) .. ":ShopExt] " .. _ts(aM))
						end
					end
					local function aL(aM, aN, fn)
						if not aN or type(aN.Connect) ~= "function" then
							return nil
						end
						local aO = aJ.LocalConnections[aM]
						if aO and type(aO.Disconnect) == "function" then
							_pc(function()
								aO:Disconnect()
							end)
						end
						local ok, aP = _pc(function()
							return aN:Connect(fn)
						end)
						if ok and aP then
							aJ.LocalConnections[aM] = aP
							return aP
						end
						return nil
					end
					local function aM(aN)
						local aO = aJ.LocalConnections[aN]
						if aO then
							if
								_tf(aO) == "RBXScriptConnection" or (
									type(aO) == "table" and type(aO.Disconnect) == "function"
								)
							then
								_pc(function()
									aO:Disconnect()
								end)
							end
							aJ.LocalConnections[aN] = nil
						end
					end
					local aN = ad.findRemote
					if type(aN) ~= "function" then
						aN = function(aO)
							if not am then
								return nil
							end
							local aP = am:FindFirstChild(aO, _T)
							if aP then
								return aP
							end
							for _, aQ in _ip(am:GetDescendants()) do
								if aQ.Name == aO and (aQ:IsA("RemoteEvent") or aQ:IsA("RemoteFunction")) then
									return aQ
								end
							end
							return nil
						end
					end
					local aO = ad.fireRemote
					if type(aO) ~= "function" then
						aO = function(aP, ...)
							local aQ = aN(aP)
							if aQ and type(aQ.FireServer) == "function" then
								local ok = az("Remote:" .. _ts(aP), aQ.FireServer, aQ, ...)
								return ok
							end
							return _F
						end
					end
					local function aP(aQ, ...)
						local aR = aN(aQ)
						if aR and type(aR.InvokeServer) == "function" then
							local ok, aS = az("Invoke:" .. _ts(aQ), aR.InvokeServer, aR, ...)
							if ok then
								return _T, aS
							end
						end
						return _F, nil
					end
					local aQ = {}
					aI.Catalog = aQ
					do
						local aR = {
							{ 1e24, "Sp" },
							{ 1e21, "Sx" },
							{ 1e18, "Qi" },
							{ 1e15, "Qa" },
							{ 1e12, "T" },
							{ 1e9, "B" },
							{ 1e6, "M" },
							{ 1e3, "K" },
						}
						local aS =
							{ k = 1e3, m = 1e6, b = 1e9, t = 1e12, qa = 1e15, qi = 1e18, sx = 1e21, sp = 1e24, oc = 1e27, no = 1e30, dc = 1e33 }
						function aQ.formatNumber(aT)
							local n = _tn(aT) or 0
							if n < 0 then
								return "-" .. aQ.formatNumber(-n)
							end
							if n < 1000 then
								if n == _mf(n) then
									return _ts(_mf(n))
								end
								return (_sf("%.2f", n):gsub("0+$", ""):gsub("%.$", ""))
							end
							for _, aU in _ip(aR) do
								local aV, aW = aU[1], aU[2]
								if n >= aV then
									local aX = n / aV
									local aY = _sf("%.2f", aX):gsub("0+$", ""):gsub("%.$", "")
									return aY .. aW
								end
							end
							return _ts(_mf(n))
						end
						function aQ.parseNumber(aT)
							if type(aT) == "number" then
								return aT
							end
							local aU = _ts(aT or ""):lower():gsub("[%s,%$]", "")
							local aV, aW = aU:match("^([%d%.]+)([a-z]*)$")
							local n = _tn(aV)
							if not n then
								return nil
							end
							return n * (aS[aW] or 1)
						end
						local aT = {
							["Basic Coin"] = { tier = 1, price = 0, luck = 1.0 },
							["Bronze Coin"] = { tier = 2, price = 100, luck = 1.5 },
							["Silver Coin"] = { tier = 3, price = 500, luck = 2.0 },
							["Gold Coin"] = { tier = 4, price = 2500, luck = 3.0 },
							["Emerald Coin"] = { tier = 5, price = 15000, luck = 5.0 },
							["Diamond Coin"] = { tier = 6, price = 75000, luck = 8.0 },
							["Ruby Coin"] = { tier = 7, price = 350000, luck = 12.0 },
							["Cosmic Coin"] = { tier = 8, price = 1500000, luck = 20.0 },
						}
						function aQ.getPlayerCash()
							if not aw then
								return 0
							end
							local aU = aw:FindFirstChild("leaderstats")
							if aU then
								for _, aV in _ip({ "Cash", "Coins", "Money", "Gold", "Balance", "Currency" }) do
									local aW = aU:FindFirstChild(aV)
									if aW and (aW:IsA("NumberValue") or aW:IsA("IntValue")) then
										return _tn(aW.Value) or 0
									elseif aW and aW:IsA("StringValue") then
										local aX = aQ.parseNumber(aW.Value)
										if aX then
											return aX
										end
									end
								end
								for _, aV in _ip(aU:GetChildren()) do
									if aV:IsA("NumberValue") or aV:IsA("IntValue") then
										return _tn(aV.Value) or 0
									end
								end
							end
							for _, aV in _ip({ "Cash", "Money", "Coins", "Balance", "Gold" }) do
								local ok, aW = _pc(function()
									return aw:GetAttribute(aV)
								end)
								if ok and aW ~= nil then
									local aX = aQ.parseNumber(aW)
									if aX then
										return aX
									end
								end
							end
							return 0
						end
						function aQ.getPlayerStreak()
							if not aw then
								return 0
							end
							local ok, aU = _pc(function()
								return aw:GetAttribute("Streak")
							end)
							if ok and _tn(aU) then
								return _tn(aU)
							end
							local aV = aw:FindFirstChild("leaderstats")
							local aW = aV and aV:FindFirstChild("Streak")
							if aW and (aW:IsA("NumberValue") or aW:IsA("IntValue")) then
								return _tn(aW.Value) or 0
							end
							return 0
						end
						function aQ.scanCoinDefinitions()
							local aU = {}
							for aV, aW in _pr(aT) do
								aU[aV] =
									{ Name = aV, Tier = aW.tier, Price = aW.price, Luck = aW.luck, Source = "Default" }
							end
							if am then
								for _, aV in _ip(am:GetDescendants()) do
									local aW = aV.Name:lower()
									if
										(aV:IsA("Folder") or aV:IsA("Configuration") or aV:IsA("ValueBase"))
										and aW:find("coin", 1, _T)
									then
										local aX = aV.Name
										if
											aX:find("Coin")
											and not aW:find("remote", 1, _T)
											and not aW:find("event", 1, _T)
										then
											local aY = aU[aX]
												or { Name = aX, Tier = 0, Price = 0, Luck = 1.0, Source = "ReplicatedStorage" }
											local aZ, a0 = _pc(function()
												return aV:GetAttributes()
											end)
											if aZ and type(a0) == "table" then
												local p = aQ.parseNumber(a0.Price or a0.Cost or a0.Value)
												if p then
													aY.Price = p
												end
												local l = _tn(a0.Luck or a0.LuckMultiplier or a0.Multiplier)
												if l then
													aY.Luck = l
												end
												local t = _tn(a0.Tier or a0.Order or a0.Index)
												if t then
													aY.Tier = t
												end
											end
											for _, a1 in _ip(aV:GetChildren()) do
												local a2 = a1.Name:lower()
												if a1:IsA("NumberValue") or a1:IsA("IntValue") then
													if a2:find("price", 1, _T) or a2:find("cost", 1, _T) then
														aY.Price = _tn(a1.Value) or aY.Price
													elseif a2:find("luck", 1, _T) or a2:find("mult", 1, _T) then
														aY.Luck = _tn(a1.Value) or aY.Luck
													elseif a2:find("tier", 1, _T) or a2:find("order", 1, _T) then
														aY.Tier = _tn(a1.Value) or aY.Tier
													end
												end
											end
											aY.Source = aV:GetFullName()
											aU[aX] = aY
										end
									end
								end
							end
							aJ.CoinMetadata = aU
							return aU
						end
						function aQ.getOrderedCoins()
							local aU = (type(ak.AvailableCoins) == "table" and #ak.AvailableCoins > 0) and ak.AvailableCoins
								or ay
							local aV = aJ.CoinMetadata
							if not next(aV) then
								aV = aQ.scanCoinDefinitions()
							end
							local aW = {}
							local aX = {}
							for aY, aZ in _ip(aU) do
								if type(aZ) == "string" and #aZ > 0 and not aX[aZ] then
									aX[aZ] = _T
									local a0 = aV[aZ] or { Name = aZ, Tier = aY, Price = 0, Luck = aY, Source = "AvailableCoins" }
									if not a0.Tier or a0.Tier == 0 then
										a0.Tier = aY
									end
									_tin(aW, a0)
								end
							end
							for aY, aZ in _pr(aV) do
								if not aX[aY] then
									aX[aY] = _T
									_tin(aW, aZ)
								end
							end
							table.sort(aW, function(a, b)
								if (a.Tier or 0) ~= (b.Tier or 0) then
									return (a.Tier or 0) < (b.Tier or 0)
								end
								if (a.Luck or 0) ~= (b.Luck or 0) then
									return (a.Luck or 0) < (b.Luck or 0)
								end
								return _ts(a.Name) < _ts(b.Name)
							end)
							return aW
						end
						function aQ.refreshOwnedSet()
							local aU = {}
							if type(ak.OwnedCoins) == "table" then
								for _, aV in _ip(ak.OwnedCoins) do
									if type(aV) == "string" and #aV > 0 then
										aU[aV] = _T
									end
								end
							end
							if aw then
								local aV = aw:FindFirstChildOfClass("Backpack")
								if aV then
									for _, aW in _ip(aV:GetChildren()) do
										if aW:IsA("Tool") and aW.Name:lower():find("coin", 1, _T) then
											aU[aW.Name] = _T
										end
									end
								end
								local aW = aw.Character
								if aW then
									for _, aX in _ip(aW:GetChildren()) do
										if aX:IsA("Tool") and aX.Name:lower():find("coin", 1, _T) then
											aU[aX.Name] = _T
										end
									end
								end
							end
							aJ.OwnedCoinSet = aU
							return aU
						end
						function aQ.findBestAffordableCoin()
							local aU = aQ.getPlayerCash()
							local aV = aQ.refreshOwnedSet()
							local aW = aQ.getOrderedCoins()
							local aX = nil
							local aY = nil
							for i = #aW, 1, -1 do
								local aZ = aW[i]
								local a0 = _tn(aZ.Price) or 0
								if a0 <= aU or aU == 0 then
									if not aY then
										aY = aZ
									end
									if not aV[aZ.Name] then
										aX = aZ
										break
									end
								end
							end
							return aX or aY
						end
						function aQ.scanUpgrades()
							local aU = {}
							local aV = {}
							local function aW(aX)
								if type(aX) == "string" and #aX > 0 and not aV[aX] then
									aV[aX] = _T
									_tin(aU, aX)
								end
							end
							aW("Luck Multiplier")
							aW("Value Multiplier")
							if am then
								for _, aX in _ip(am:GetDescendants()) do
									if
										(aX:IsA("Folder") or aX:IsA("Configuration"))
										and aX.Name:lower():find("upgrade", 1, _T)
									then
										for _, aY in _ip(aX:GetChildren()) do
											if aY:IsA("Folder") or aY:IsA("Configuration") or aY:IsA("ValueBase") then
												aW(aY.Name)
											end
										end
									end
								end
							end
							if aw then
								local aX, aY = _pc(function()
									return aw:GetAttributes()
								end)
								if aX and type(aY) == "table" then
									for k in _pr(aY) do
										local aZ = _ts(k):lower()
										if aZ:find("multiplier", 1, _T) and not aZ:find("streak", 1, _T) then
											aW(_ts(k))
										end
									end
								end
							end
							aJ.DiscoveredUpgrades = aU
							if
								ae
								and ae.Options
								and ae.Options.ShopUpgradeSelect
								and ae.Options.ShopUpgradeSelect.SetValues
							then
								_pc(function()
									ae.Options.ShopUpgradeSelect:SetValues(aU)
								end)
							end
							return aU
						end
					end
					local aR = {}
					aI.Shop = aR
					do
						function aR.sellAll(aS)
							local aT = _mc(_mf(_tn(aS) or aJ.SellBurstCount or 1), 1, 10)
							local aU = _F
							for _ = 1, aT do
								if aO("SellAll") then
									aU = _T
									aJ.TotalSellsFired += 1
								end
							end
							return aU
						end
						function aR.buyCoin(aS)
							local aT = _ts(aS or ak.SelectedBuyCoin or "Basic Coin")
							if #aT == 0 then
								return _F
							end
							ak.SelectedBuyCoin = aT
							local aU = aO("BuyCoin", aT)
							if aU then
								aJ.TotalCoinBuysFired += 1
							end
							return aU
						end
						function aR.buyBestAffordable()
							local aS = aQ.findBestAffordableCoin()
							if not aS or not aS.Name then
								return _F, nil
							end
							local aT = aO("BuyCoin", aS.Name)
							if aT then
								aJ.TotalCoinBuysFired += 1
							end
							return aT, aS
						end
						function aR.buyAllCoins(aS)
							local aT = (type(ak.AvailableCoins) == "table" and #ak.AvailableCoins > 0) and ak.AvailableCoins
								or ay
							local aU = _mc(_tn(aS) or aJ.AutoBuyAllPerCoinDelay or 0.1, 0.02, 2.0)
							local aV = 0
							for _, aW in _ip(aT) do
								if S.Unloaded or (ae and ae.Unloaded) then
									break
								end
								if aO("BuyCoin", aW) then
									aV += 1
									aJ.TotalCoinBuysFired += 1
								end
								_tkw(aU)
							end
							return aV
						end
						function aR.requestUpgrade(aS, aT)
							local aU = _ts(aS or aJ.SelectedUpgrade or "Luck Multiplier")
							local aV = _mc(_mf(_tn(aT) or aJ.UpgradeBurstCount or 1), 1, 10)
							local aW = _F
							for _ = 1, aV do
								if aO("RequestUpgrade", aU) then
									aW = _T
									aJ.TotalUpgradesFired += 1
								end
							end
							return aW
						end
						function aR.requestAllUpgrades(aS)
							local aT = aJ.DiscoveredUpgrades or { "Luck Multiplier", "Value Multiplier" }
							local aU = _F
							for _, aV in _ip(aT) do
								if aR.requestUpgrade(aV, aS) then
									aU = _T
								end
							end
							return aU
						end
						function aR.syncCoinsAndCatalog()
							if type(ad.syncCoins) == "function" then
								az("SyncCoins", ad.syncCoins)
							else
								aO("SyncCoins")
							end
							aQ.scanCoinDefinitions()
							aQ.scanUpgrades()
							aQ.refreshOwnedSet()
							aR.refreshTables()
						end
						function aR.attachRemoteListeners()
							local aS = aN("SyncCoins")
							if aS and aS.OnClientEvent then
								aL("SyncCoinsEvent", aS.OnClientEvent, function(aT)
									if type(aT) == "table" and #aT > 0 then
										ak.OwnedCoins = aT
										ak.AvailableCoins = aT
										if ae and ae.Options then
											if ae.Options.ThrowCoinSelect and ae.Options.ThrowCoinSelect.SetValues then
												_pc(function()
													ae.Options.ThrowCoinSelect:SetValues(aT)
												end)
											end
											if ae.Options.BuyCoinSelect and ae.Options.BuyCoinSelect.SetValues then
												_pc(function()
													ae.Options.BuyCoinSelect:SetValues(aT)
												end)
											end
										end
										aQ.refreshOwnedSet()
										aR.refreshTables()
									end
								end)
							end
							local aT = aN("ThrowRejected")
							if aT and aT.OnClientEvent then
								aL("ThrowRejectedEvent", aT.OnClientEvent, function(aU)
									aJ.ThrowRejectedCount += 1
									aJ.LastThrowRejectedAt = os.clock()
									if aJ.ThrowRejectedAlerts then
										local aV = (type(aU) == "string" and #aU > 0) and aU
											or "Server rejected coin throw cooldown or state"
										aH("Throw Rejected", aV, 4, "Warning")
									end
								end)
							end
						end
						function aR.refreshTables()
							if not ae or type(ae.Options) ~= "table" then
								return
							end
							local aS = ae.Options.ShopStatsTable
							if type(aS) == "table" and type(aS.SetRows) == "function" then
								local aT = aQ.getPlayerCash()
								local aU = aQ.getPlayerStreak()
								local aV = 0
								for _ in _pr(aQ.refreshOwnedSet()) do
									aV += 1
								end
								local aW = aQ.findBestAffordableCoin()
								local aX = aw
									and _pc(function()
										return aw:GetAttribute("MoreLuck")
									end)
									and aw:GetAttribute("MoreLuck")
								local aY = aw
									and _pc(function()
										return aw:GetAttribute("InsaneLuck")
									end)
									and aw:GetAttribute("InsaneLuck")
								local aZ = aw
									and _pc(function()
										return aw:GetAttribute("DoubleThrow")
									end)
									and aw:GetAttribute("DoubleThrow")
								local a0 = {
									{ Metric = "Cash / Balance", Value = aQ.formatNumber(aT) },
									{ Metric = "Streak", Value = _ts(aU) },
									{ Metric = "Coins Owned", Value = _ts(aV) },
									{
										Metric = "Best Affordable",
										Value = aW and (aW.Name .. " (" .. aQ.formatNumber(aW.Price) .. ")") or "-",
									},
									{
										Metric = "Sells / Buys / Upgrades",
										Value = _sf(
											"%d / %d / %d",
											aJ.TotalSellsFired,
											aJ.TotalCoinBuysFired,
											aJ.TotalUpgradesFired
										),
									},
									{
										Metric = "Boosts (More/Insane/2x)",
										Value = _sf("%s / %s / %s", _ts(aX == _T), _ts(aY == _T), _ts(aZ == _T)),
									},
									{ Metric = "Throw Rejections", Value = _ts(aJ.ThrowRejectedCount) },
								}
								_pc(function()
									aS:SetRows(a0)
								end)
							end
							local aT = ae.Options.ShopCoinCatalogTable
							if type(aT) == "table" and type(aT.SetRows) == "function" then
								local aU = aQ.getPlayerCash()
								local aV = aQ.refreshOwnedSet()
								local aW = {}
								for _, aX in _ip(aQ.getOrderedCoins()) do
									local aY = _tn(aX.Price) or 0
									local aZ = aV[aX.Name] and "Owned" or (aY <= aU and "Affordable" or "Locked")
									_tin(
										aW,
										{ Coin = aX.Name, Luck = "x" .. _ts(aX.Luck or 1), Price = aQ.formatNumber(aY), Status = aZ }
									)
								end
								_pc(function()
									aT:SetRows(aW)
								end)
							end
						end
					end
					do
						if ah and type(ah.AddGroupbox) == "function" then
							local aS = nil
							local function aT()
								if not aS then
									aS = ah:AddGroupbox("Smart Shop & Upgrades", "shopping-bag")
								end
								return aS
							end
							if aF("AutoBuyBestAffordable") then
								aT():AddToggle("AutoBuyBestAffordable", {
									Text = "Auto Buy Best Coin",
									Description = "Buys the luckiest coin you can afford",
									Default = _F,
									Callback = function(aU)
										aJ.AutoBuyBestAffordable = aU == _T
										if aU then
											aR.buyBestAffordable()
										end
									end,
								})
							end
							if aF("ShopBuyBestOnce") and not aJ._AddedBuyBestBtn then
								aJ._AddedBuyBestBtn = _T
								aT():AddButton({
									Text = "Buy Best Affordable Coin",
									Description = "Scans your balance and buys the luckiest coin you can afford",
									Callback = function()
										local aU, aV = aR.buyBestAffordable()
										if aV then
											aH(
												"Coin Purchase",
												(aU and "Attempted buy: " or "Remote missing for ") .. _ts(aV.Name),
												3,
												aU and "Success" or "Warning"
											)
										else
											aH("Coin Purchase", "No affordable coin candidate resolved", 3, "Info")
										end
									end,
								})
							end
							if aF("ShopAutoBuyInterval") then
								aT():AddSlider("ShopAutoBuyInterval", {
									Text = "Buy / Upgrade Interval",
									Description = "Seconds between smart buy and upgrade ticks",
									Default = 1.0,
									Min = 0.2,
									Max = 5.0,
									Decimals = 1,
									Suffix = "s",
									Callback = function(aU)
										aJ.AutoBuyInterval = _mc(_tn(aU) or 1.0, 0.2, 5.0)
										aJ.UpgradeInterval = aJ.AutoBuyInterval
									end,
								})
							end
							if aF("ShopSellBurstCount") then
								aT():AddSlider("ShopSellBurstCount", {
									Text = "Sell Burst Count",
									Description = "How many SellAll calls to fire per Sell Now click",
									Default = 1,
									Min = 1,
									Max = 5,
									Decimals = 0,
									Callback = function(aU)
										aJ.SellBurstCount = _mc(_mf(_tn(aU) or 1), 1, 5)
									end,
								})
							end
							if aF("ShopUpgradeSelect") then
								aT():AddDropdown("ShopUpgradeSelect", {
									Text = "Upgrade Target",
									Values = aJ.DiscoveredUpgrades,
									Default = "Luck Multiplier",
									Callback = function(aU)
										if type(aU) == "string" and #aU > 0 then
											aJ.SelectedUpgrade = aU
										end
									end,
								})
							end
							if aF("AutoUpgradeSelected") then
								aT():AddToggle("AutoUpgradeSelected", {
									Text = "Auto Upgrade Selected",
									Description = "Repeatedly requests the selected upgrade above",
									Default = _F,
									Callback = function(aU)
										aJ.AutoUpgradeSelected = aU == _T
										if aU then
											aR.requestUpgrade(aJ.SelectedUpgrade, 1)
										end
									end,
								})
							end
							if aF("AutoUpgradeAll") then
								aT():AddToggle("AutoUpgradeAll", {
									Text = "Auto Upgrade All",
									Description = "Cycles through Luck Multiplier, Value Multiplier, and discovered upgrades",
									Default = _F,
									Callback = function(aU)
										aJ.AutoUpgradeAll = aU == _T
										if aU then
											aR.requestAllUpgrades(1)
										end
									end,
								})
							end
							if not aJ._AddedUpgradeButtons then
								aJ._AddedUpgradeButtons = _T
								aT():AddButtonRow({
									Text = "Upgrade Luck",
									Func = function()
										aR.requestUpgrade("Luck Multiplier", aJ.UpgradeBurstCount)
										aR.refreshTables()
									end,
								}, {
									Text = "Upgrade Value",
									Func = function()
										aR.requestUpgrade("Value Multiplier", aJ.UpgradeBurstCount)
										aR.refreshTables()
									end,
								})
							end
							if aF("ThrowRejectedAlerts") then
								aT():AddToggle("ThrowRejectedAlerts", {
									Text = "Throw Rejected Alerts",
									Description = "Shows a notification whenever ThrowRejected fires",
									Default = _F,
									Callback = function(aU)
										aJ.ThrowRejectedAlerts = aU == _T
									end,
								})
							end
							local aU = nil
							local function aV()
								if not aU then
									aU = ah:AddGroupbox("Coin Catalog & Stats", "bar-chart")
								end
								return aU
							end
							if not aJ._AddedCatalogButtons then
								aJ._AddedCatalogButtons = _T
								aV():AddButtonRow({
									Text = "Sync Catalog",
									Func = function()
										aR.syncCoinsAndCatalog()
										aH("Catalog Synced", "Refreshed owned coins and upgrade list", 3, "Success")
									end,
								}, {
									Text = "Burst Sell",
									Func = function()
										aR.sellAll(aJ.SellBurstCount)
										aR.refreshTables()
									end,
								})
							end
							if aF("ShopStatsTable") and type(aV().AddDataTable) == "function" then
								aV():AddDataTable(
									"ShopStatsTable",
									{
										Text = "Live Economy Telemetry",
										Columns = {
											{ Name = "Metric", Key = "Metric", Width = 0.52 },
											{ Name = "Value", Key = "Value", Width = 0.48, Align = "Right" },
										},
										Rows = {},
									}
								)
							end
							if aF("ShopCoinCatalogTable") and type(aV().AddDataTable) == "function" then
								aV():AddDataTable(
									"ShopCoinCatalogTable",
									{
										Text = "Coin Tiers",
										Columns = {
											{ Name = "Coin", Key = "Coin", Width = 0.38 },
											{ Name = "Luck", Key = "Luck", Width = 0.18 },
											{ Name = "Price", Key = "Price", Width = 0.22, Align = "Right" },
											{ Name = "Status", Key = "Status", Width = 0.22, Align = "Right" },
										},
										Rows = {},
									}
								)
							end
						end
					end
					local aS = {}
					aI.ControlResolver = aS
					do
						function aS.collectRegisteredMap()
							local aT = {}
							local aU = {}
							local aV = {}
							if af and type(af.Tabs) == "table" then
								for _, aW in _ip(af.Tabs) do
									if type(aW) == "table" and aW.Name then
										aT[aW.Name] = aW
										for _, gb in _ip(aW.Groupboxes or {}) do
											if type(gb) == "table" and gb.Name then
												local aX = aW.Name .. ">" .. gb.Name
												aU[aX] = gb
												for _, aY in _ip(gb.Entries or {}) do
													if type(aY) == "table" and aY.Text then
														aV[aX .. ">" .. _ts(aY.Text)] = aY
													end
												end
											end
										end
									end
								end
							end
							return { tabs = aT, cards = aU, controls = aV }
						end
						function aS.splitPath(aT)
							local aU = {}
							for aV in _ts(aT or ""):gmatch("[^>/]+") do
								local aW = aV:match("^%s*(.-)%s*$")
								if aW and #aW > 0 then
									_tin(aU, aW)
								end
							end
							return aU
						end
						function aS.resolveTab(aT)
							local aU = aS.collectRegisteredMap()
							local aV = aS.splitPath(aT)
							for i = #aV, 1, -1 do
								if aU.tabs[aV[i]] then
									return aU.tabs[aV[i]]
								end
							end
							return nil
						end
						function aS.resolveControlOrCard(aT)
							local aU = aS.collectRegisteredMap()
							local aV = aS.splitPath(aT)
							local aW = aV[#aV]
							if not aW then
								return nil
							end
							for i = #aV - 1, 1, -1 do
								local aX = aV[i] .. ">" .. aW
								if aU.controls[aX] then
									return aU.controls[aX]
								end
								if aU.cards[aX] then
									return aU.cards[aX]
								end
							end
							local aX = nil
							local aY = 0
							for _, aZ in _ip({ aU.controls, aU.cards }) do
								for k, v in _pr(aZ) do
									local a0 = k:match("([^>]+)$")
									if a0 == aW then
										aY += 1
										aX = v
									end
								end
								if aY > 0 then
									break
								end
							end
							if aY == 1 and aX then
								return aX
							end
							return nil
						end
						function aS.triggerControl(aT, aU)
							if ae and ae.Options and ae.Options[aT] then
								local aV = ae.Options[aT]
								if type(aV) == "table" and type(aV.SetValue) == "function" then
									_pc(aV.SetValue, aV, aU)
									return _T, aV
								end
							end
							local aV = aS.resolveControlOrCard(aT)
							if aV and type(aV) == "table" then
								if type(aV.SetValue) == "function" then
									_pc(aV.SetValue, aV, aU)
									return _T, aV
								end
							end
							return _F, nil
						end
					end
					local aT = {}
					aI.UIFramework = aT
					do
						local aU = {
							[Enum.KeyCode.LeftShift] = "LShift",
							[Enum.KeyCode.RightShift] = "RShift",
							[Enum.KeyCode.LeftControl] = "LCtrl",
							[Enum.KeyCode.RightControl] = "RCtrl",
							[Enum.KeyCode.LeftAlt] = "LAlt",
							[Enum.KeyCode.RightAlt] = "RAlt",
							[Enum.UserInputType.MouseButton1] = "MB1",
							[Enum.UserInputType.MouseButton2] = "MB2",
							[Enum.UserInputType.MouseButton3] = "MB3",
						}
						function aT.formatKeyName(aV, aW)
							local aX = aU[aV]
							if not aX then
								if _tf(aV) == "EnumItem" then
									aX = aV.Name or "None"
								else
									aX = "None"
								end
							end
							if aW and aV then
								local aY = aU[aW] or (_tf(aW) == "EnumItem" and aW.Name) or _ts(aW)
								return aY .. "+" .. aX
							end
							return aX
						end
						function aT.updateKeybindLabel(aV, aW)
							if not aV or type(aW) ~= "table" then
								return
							end
							if aW.Value then
								aV.Text = aT.formatKeyName(aW.Value, aW.With)
								aV.Visible = _T
							else
								aV.Text = "None"
								aV.Visible = _F
							end
						end
						function aT.setKeybindValue(aV, aW, aX, aY, aZ)
							if type(aV) ~= "table" then
								return
							end
							if not aY then
								aZ = nil
							end
							aV.Value = aY
							aV.With = aZ
							if ae then
								ae.Changes = (ae.Changes or 0) + 1
							end
							if aW then
								aW.Text = aT.formatKeyName(aY, aZ)
								aW.Visible = aY ~= nil
								_tkd(1.5, function()
									if aW and aW.Parent and not aV.Hovered then
										aW.Visible = aY ~= nil
									end
								end)
							end
							if type(aX) == "table" and type(aX.OnBind) == "function" then
								_pc(aX.OnBind, aY, aZ)
							end
						end
						function aT.beginKeybindCapture(aV, aW, aX)
							if type(aV) == "table" then
								aV[aW] = _T
							end
							if aX then
								aX.Text = "..."
							end
							if ae then
								ae.Binding = _T
							end
						end
						function aT.formatDropdownValue(aV, aW, aX)
							if type(aV) ~= "table" then
								return aX or "--"
							end
							if aW and type(aV.Value) == "table" then
								local aY = {}
								for k, v in _pr(aV.Value) do
									if v then
										_tin(aY, _ts(k))
									end
								end
								table.sort(aY)
								if #aY > 0 then
									return _tcc(aY, ", ")
								end
								return aX or "--"
							end
							if aV.Value ~= nil then
								return _ts(aV.Value)
							end
							return aX or "--"
						end
						function aT.normalizeDropdownOptions(aV)
							if type(aV) ~= "table" then
								return { Values = {}, Default = nil }
							end
							local aW = type(aV.Values) == "table" and aV.Values or {}
							local function aX(aY)
								if type(aY) ~= "number" then
									return aY
								end
								if aW[aY] ~= nil then
									return aW[aY]
								end
								return aY
							end
							if type(aV.Default) == "table" then
								local aY = {}
								for k, v in _pr(aV.Default) do
									if type(k) == "number" then
										aY[k] = aX(v)
									else
										aY[k] = v
									end
								end
								aV.Default = aY
							else
								aV.Default = aX(aV.Default)
							end
							return aV
						end
						function aT.setInputValue(aV, aW, aX, aY, aZ)
							local a0 = _ts(aZ or "")
							if aW then
								aW.Text = a0
							end
							if type(aV) == "table" then
								aV.Value = a0
							end
							if ae and type(ae.Flags) == "table" then
								if aX then
									ae.Flags[aX] = a0
								end
								ae.Changes = (ae.Changes or 0) + 1
							end
							if type(aY) == "table" and type(aY.Callback) == "function" then
								_pc(aY.Callback, a0)
							end
							if type(aV) == "table" and type(aV.Callbacks) == "table" then
								for _, cb in _ip(aV.Callbacks) do
									if type(cb) == "function" then
										_pc(cb, a0)
									end
								end
							end
						end
						function aT.registerEntry(aV, aW, aX)
							if type(aV) == "table" and type(aV.Entries) == "table" then
								_tin(aV.Entries, { Holder = aW, Text = aX })
							end
						end
						function aT.addDataTableRow(aV, aW)
							if type(aV) == "table" and type(aV.Rows) == "table" then
								_tin(aV.Rows, aW)
								if type(aV.Render) == "function" then
									_pc(aV.Render, aV)
								end
							end
						end
						function aT.refreshMountedDataTable(aV, aW)
							if aV and aV.Parent and type(aW) == "table" and type(aW.Render) == "function" then
								_pc(aW.Render, aW)
							end
						end
						function aT.createTextLabel(aV)
							local aW = type(aV) == "table" and table.clone(aV) or {}
							aW.BackgroundTransparency = 1
							aW.TextSize = aW.TextSize or 14
							aW.TextXAlignment = aW.TextXAlignment or Enum.TextXAlignment.Left
							local aX = _iw("TextLabel")
							for k, v in _pr(aW) do
								if k ~= "Parent" and k ~= "Theme" then
									_pc(function()
										aX[k] = v
									end)
								end
							end
							if ae and ae.Theme then
								local aY = (type(aW.Theme) == "table" and aW.Theme.TextColor3) or "Text"
								if ae.Theme[aY] then
									aX.TextColor3 = ae.Theme[aY]
								end
							end
							if aW.Parent then
								aX.Parent = aW.Parent
							end
							return aX
						end
						function aT.computeColumnWidths(aV)
							local aW = 0
							local aX = 0
							for _, aY in _ip(aV or {}) do
								if type(aY) == "table" and _tn(aY.Width) then
									aW += _tn(aY.Width)
								else
									aX += 1
								end
							end
							local aY = {}
							local aZ = (1 - aW) / _mx(aX, 1)
							for i, a0 in _ip(aV or {}) do
								aY[i] = (type(a0) == "table" and _tn(a0.Width)) or aZ
							end
							return aY
						end
						function aT.createSectionDivider(aV, aW)
							if not aV then
								return nil
							end
							local aX = _iw("Frame")
							aX.Size = _un(1, 0, 0, 16)
							aX.BackgroundTransparency = 1
							aX.Parent = aV
							local aY = aT.createTextLabel({
								AnchorPoint = _v2(0.5, 0.5),
								Position = _us(0.5, 0.5),
								Size = _uo(0, 14),
								AutomaticSize = Enum.AutomaticSize.X,
								Text = _ts(aW or ""),
								TextSize = 12,
								TextXAlignment = Enum.TextXAlignment.Center,
								Theme = { TextColor3 = "SubText" },
								Parent = aX,
							})
							return aX, aY
						end
						function aT.createActionButton(aV, aW, aX)
							if not aV then
								return nil
							end
							local aY = _iw("TextButton")
							aY.Size = _un(1, 0, 0, 28)
							aY.AutoButtonColor = _F
							aY.Text = _ts(aW or "Action")
							aY.TextSize = 13
							if ae and ae.Theme then
								aY.BackgroundColor3 = ae.Theme.Element or _cr(24, 24, 24)
								aY.TextColor3 = ae.Theme.TextBright or _cr(240, 240, 240)
							end
							local aZ = _iw("UICorner")
							aZ.CornerRadius = UDim.new(0, 8)
							aZ.Parent = aY
							aY.Parent = aV
							if type(aX) == "function" and aY.MouseButton1Click then
								aY.MouseButton1Click:Connect(function()
									_pc(aX)
								end)
							end
							return aY
						end
						function aT.applyHsvSelection(aV, aW, aX, aY, aZ, a0, a1)
							local h = _mc(_tn(aZ) or 0, 0, 1)
							local s = _mc(_tn(a0) or 1, 0, 1)
							local v = _mc(_tn(a1) or 1, 0, 1)
							if aV then
								aV.BackgroundColor3 = _C3.fromHSV(h, 1, 1)
							end
							if aW then
								aW.Position = _us(s, 1 - v)
							end
							if aX then
								aX.Position = _us(0.5, h)
							end
							if type(aY) == "table" and type(aY.SetValue) == "function" then
								_pc(aY.SetValue, aY, _C3.fromHSV(h, s, v))
							end
						end
						function aT.buildFavoriteMenuEntry(aV, aW, aX, aY)
							local aZ = _ts(aV or ""):match("^_ZeroFav(.+)$") or _ts(aV or "")
							if type(aW) == "table" and aW[aZ] then
								local a0 = type(aX) == "table" and aX[aZ] == _T
								return {
									Text = a0 and "Unfavorite" or "Favorite",
									Icon = "star",
									Callback = function()
										if type(aY) == "function" then
											_pc(aY, aZ, not a0)
										end
									end,
								}
							end
							return nil
						end
						function aT.refreshStatTable(aV, aW)
							if type(aV) ~= "table" or type(aW) ~= "table" or type(aW.Set) ~= "function" then
								return
							end
							for _, aX in _ip(aV) do
								if type(aX) == "table" and type(aX.Get) == "function" and aX.Label then
									local ok, aY = _pc(aX.Get)
									if ok then
										_pc(aW.Set, aW, aX.Label, aY)
									end
								end
							end
						end
						function aT.setTickerText(aV, aW, aX)
							if not aV then
								return
							end
							aV.Text = _ts(aW or "")
							if ae and ae.Theme then
								aV.TextColor3 = (aX and ae.Theme.Accent) or ae.Theme.SubText or _cr(140, 140, 140)
							end
						end
						function aT.animateTicker(aV, aW, aX, aY)
							if not aV or not aW then
								return
							end
							local aZ = _ts(aX or "")
							local a0 = #aZ * 7 + 2
							if as then
								local ok, a1 = _pc(function()
									local a2 = _iw("GetTextBoundsParams")
									a2.Text = aZ
									a2.Size = 12
									a2.Width = 10000
									return as:GetTextBoundsAsync(a2).X
								end)
								if ok and _tn(a1) then
									a0 = _tn(a1) + 2
								end
							end
							if aY and aq then
								local tw = aq:Create(
									aV,
									_tw(0.17, Enum.EasingStyle.Quint, Enum.EasingDirection.In),
									{ Position = _uo(0, -16) }
								)
								tw:Play()
								if tw.Completed and type(tw.Completed.Once) == "function" then
									tw.Completed:Once(function()
										aV.Text = aZ
										aV.Position = _uo(0, 16)
										aW.Size = _uo(a0, 16)
										local a1 = aq:Create(
											aV,
											_tw(0.17, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
											{ Position = _uo(0, 0) }
										)
										a1:Play()
									end)
									return
								end
							end
							aV.Text = aZ
							aW.Size = _uo(a0, 16)
						end
						function aT.buildDiagnosticFields(aV, aW, aX)
							local aY = (af and af.Config) or {}
							local aZ = game.Name
							local a0, a1 = _pc(function()
								return au:GetProductInfo(game.PlaceId)
							end)
							if a0 and type(a1) == "table" and a1.Name then
								aZ = _ts(a1.Name)
							end
							local a2 = "Unknown"
							if type(aB.identifyexecutor) == "function" then
								local a3, ex = _pc(aB.identifyexecutor)
								if a3 and type(ex) == "string" and #ex > 0 then
									a2 = ex
								end
							end
							local a3 = {
								{
									name = "Hub",
									value = _ts(aY.GameName or aY.Title or "Katalyst") .. " " .. _ts(aY.Version or ""),
									inline = _T,
								},
								{ name = "Executor", value = a2, inline = _T },
								{ name = "From", value = aw and (aw.Name .. " (" .. _ts(aw.UserId) .. ")") or "Unknown", inline = _T },
								{
									name = "Game",
									value = "[" .. aZ:gsub("[%[%]]", "") .. "](https://www.roblox.com/games/" .. _ts(
										game.PlaceId
									) .. ")",
									inline = _T,
								},
								{
									name = "Server",
									value = _ts(#al:GetPlayers()) .. "/" .. _ts(al.MaxPlayers or 0) .. " players",
									inline = _T,
								},
							}
							local a4 = _ts(aV or "")
							if a4:match("^%d+$") then
								_tin(a3, { name = "Discord", value = "<@" .. a4 .. ">\n" .. a4, inline = _T })
							end
							local a5 = aX and ("Premium, " .. _ts(aW or "Lifetime")) or "Free (no key)"
							_tin(a3, { name = "Key", value = a5, inline = _T })
							return a3
						end
						local aV = {
							bug = {
								icon = "bug",
								title = "Report a Bug",
								sub = "Write what broke, it goes straight to the Katalyst team",
								hint = "Describe what happened...",
							},
							suggest = {
								icon = "lightbulb",
								title = "Suggest a Feature",
								sub = "An idea for the hub, or a game to add",
								hint = "Share your suggestion...",
							},
						}
						function aT.openFeedbackPanel(aW, aX)
							local aY = aV[aW] or aV.bug
							local aZ = aJ.FeedbackPanel
							if not aZ then
								aZ = { drafts = {}, open = _F, kind = nil }
								aJ.FeedbackPanel = aZ
								local a0 = av
								if type(aB.gethui) == "function" then
									local a1, a2 = _pc(aB.gethui)
									if a1 and a2 then
										a0 = a2
									end
								end
								local a1 = _iw("ScreenGui")
								a1.Name = ap:GenerateGUID(_F)
								a1.IgnoreGuiInset = _T
								a1.DisplayOrder = 99997
								a1.ResetOnSpawn = _F
								_pc(function()
									a1.Parent = a0
								end)
								local a2 = _iw("CanvasGroup")
								a2.AnchorPoint = _v2(0.5, 0)
								a2.Size = _uo(300, 254)
								a2.GroupTransparency = 1
								a2.Visible = _F
								if ae and ae.Theme then
									a2.BackgroundColor3 = ae.Theme.Background or _cr(14, 14, 14)
								end
								a2.Parent = a1
								local a3 = _iw("UICorner")
								a3.CornerRadius = UDim.new(0, 10)
								a3.Parent = a2
								local a4 = _iw("UIScale")
								a4.Scale = (af and af.BaseScale) or 1
								a4.Parent = a2
								local a5 = aT.createTextLabel({
									Position = _uo(58, 13),
									Size = _un(1, -96, 0, 17),
									Text = aY.title,
									TextSize = 13,
									Parent = a2,
								})
								local a6 = aT.createTextLabel({
									Position = _uo(58, 31),
									Size = _un(1, -70, 0, 28),
									Text = aY.sub,
									TextSize = 11,
									TextWrapped = _T,
									Theme = { TextColor3 = "SubText" },
									Parent = a2,
								})
								local a7 = _iw("TextBox")
								a7.Position = _uo(12, 68)
								a7.Size = _un(1, -24, 0, 132)
								a7.MultiLine = _T
								a7.ClearTextOnFocus = _F
								a7.Text = ""
								a7.PlaceholderText = aY.hint
								a7.TextXAlignment = Enum.TextXAlignment.Left
								a7.TextYAlignment = Enum.TextYAlignment.Top
								a7.TextSize = 13
								a7.Parent = a2
								aZ.gui = a1
								aZ.panel = a2
								aZ.scale = a4
								aZ.title = a5
								aZ.sub = a6
								aZ.box = a7
							end
							if aZ.kind and aZ.kind ~= aW and aZ.box then
								aZ.drafts[aZ.kind] = aZ.box.Text
							end
							aZ.kind = aW or "bug"
							if aZ.box then
								aZ.box.Text = aZ.drafts[aZ.kind] or ""
								aZ.box.PlaceholderText = aY.hint
							end
							if aZ.title then
								aZ.title.Text = aY.title
							end
							if aZ.sub then
								aZ.sub.Text = aY.sub
							end
							if aZ.panel then
								aZ.panel.Position = aX or _un(0.5, 0, 0, 58)
								if not aZ.open then
									aZ.open = _T
									aZ.panel.Visible = _T
									local a0 = (af and af.BaseScale) or 1
									if aZ.scale then
										aZ.scale.Scale = a0 * 0.96
									end
									if aq then
										if aZ.scale then
											aq:Create(
												aZ.scale,
												_tw(0.16, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
												{ Scale = a0 }
											):Play()
										end
										aq:Create(
											aZ.panel,
											_tw(0.16, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
											{ GroupTransparency = 0 }
										):Play()
									else
										aZ.panel.GroupTransparency = 0
									end
								end
							end
							return aZ
						end
						function aT.closeFeedbackPanel()
							local aW = aJ.FeedbackPanel
							if not aW or not aW.open then
								return
							end
							aW.open = _F
							local aX = (af and af.BaseScale) or 1
							if aq and aW.panel then
								if aW.scale then
									aq:Create(
										aW.scale,
										_tw(0.14, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
										{ Scale = aX * 0.96 }
									):Play()
								end
								local tw = aq:Create(
									aW.panel,
									_tw(0.14, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
									{ GroupTransparency = 1 }
								)
								tw:Play()
								if tw.Completed and type(tw.Completed.Once) == "function" then
									tw.Completed:Once(function()
										if not aW.open and aW.panel then
											aW.panel.Visible = _F
										end
									end)
									return
								end
							end
							if aW.panel then
								aW.panel.Visible = _F
							end
						end
						function aT.notifyLegacyStatus(aW)
							if type(aW) == "table" and aW.ok then
								aH("Legacy", _ts(aW.message or "Request sent"), 4, "Info")
								return _T
							end
							local aX = (type(aW) == "table" and aW.error) or "Could not send."
							aH("Legacy", _ts(aX), 4, "Error")
							return _F
						end
						function aT.checkLegacyHttpAvailable()
							if aD() ~= nil then
								return _T
							end
							aH("Legacy", "Your executor has no HTTP support.", 5, "Error")
							return _F
						end
					end
					local aU = {}
					aI.ThemeTools = aU
					do
						function aU.parseHexColor(aV)
							local aW = _ts(aV or ""):gsub("#", "")
							local r = _tn(aW:sub(1, 2), 16) or 255
							local g = _tn(aW:sub(3, 4), 16) or 255
							local b = _tn(aW:sub(5, 6), 16) or 255
							return _cr(r, g, b)
						end
						function aU.serializeThemeColors(aV)
							local aW = {}
							if type(aV) ~= "table" then
								return aW
							end
							for k, v in _pr(aV) do
								if _tf(v) == "Color3" then
									aW[k] = { v.R, v.G, v.B }
								end
							end
							return aW
						end
						function aU.readUserThemes(aV)
							local aW = aV or (ae and ae.UserThemeFile)
							if type(aB.readfile) ~= "function" or type(aW) ~= "string" then
								return {}
							end
							local aX, aY = _pc(aB.readfile, aW)
							if not aX or type(aY) ~= "string" then
								return {}
							end
							local aZ, a0 = _pc(ap.JSONDecode, ap, aY)
							if aZ and type(a0) == "table" then
								return a0
							end
							return {}
						end
						function aU.loadUserThemes(aV, aW)
							local aX = aV or ae
							if type(aX) ~= "table" then
								return
							end
							aX.Presets = aX.Presets or {}
							aX.PresetNames = aX.PresetNames or {}
							local aY = aU.readUserThemes(aW or aX.UserThemeFile)
							for aZ, a0 in _pr(aY) do
								if type(a0) == "table" then
									local a1 = {}
									for a2, a3 in _pr(a0) do
										if type(a3) == "table" and #a3 >= 3 then
											a1[a2] = _cn(_tn(a3[1]) or 0, _tn(a3[2]) or 0, _tn(a3[3]) or 0)
										end
									end
									aX.Presets[aZ] = a1
									if not _tfd(aX.PresetNames, aZ) then
										_tin(aX.PresetNames, aZ)
									end
								end
							end
						end
						function aU.deleteUserTheme(aV, aW)
							local aX = aV or ae
							if type(aX) ~= "table" then
								return _F
							end
							local aY = aU.readUserThemes(aX.UserThemeFile)
							if aY[aW] then
								aY[aW] = nil
								if type(aB.writefile) == "function" and aX.UserThemeFile then
									_pc(aB.writefile, aX.UserThemeFile, ap:JSONEncode(aY))
								end
								if aX.Presets then
									aX.Presets[aW] = nil
								end
								if type(aX.PresetNames) == "table" then
									local aZ = _tfd(aX.PresetNames, aW)
									if aZ then
										_trm(aX.PresetNames, aZ)
									end
								end
								return _T
							end
							return _F
						end
						function aU.notifyThemeImport(ok)
							aH(
								"Theme",
								ok and "Theme loaded" or "That code didn't load",
								3,
								ok and "Success" or "Error"
							)
						end
						function aU.copyThemeCode(aV)
							local ok = aE(aV)
							aH("Theme", ok and "Code copied" or "Couldn't copy it", 3, ok and "Success" or "Error")
							return ok
						end
						function aU.buildFontWeights(aV)
							return {
								Regular = Font.new(aV, Enum.FontWeight.Regular),
								Medium = Font.new(aV, Enum.FontWeight.Medium),
								SemiBold = Font.new(aV, Enum.FontWeight.SemiBold),
								Bold = Font.new(aV, Enum.FontWeight.Bold),
							}
						end
						function aU.tween(aV, aW, aX, aY, aZ)
							if not aV or not aq then
								return nil
							end
							local a0 =
								_tw(_tn(aX) or 0.18, aY or Enum.EasingStyle.Quart, aZ or Enum.EasingDirection.Out)
							local tw = aq:Create(aV, a0, aW)
							tw:Play()
							return tw
						end
						function aU.popScale(aV, aW, aX)
							if not aV then
								return nil
							end
							local aY = aV:FindFirstChildOfClass("UIScale")
							if not aY then
								aY = _iw("UIScale")
								aY.Parent = aV
							end
							aY.Scale = _tn(aW) or 0.92
							return aU.tween(aY, { Scale = 1 }, _tn(aX) or 0.16)
						end
						function aU.applyWindowPattern(aV, aW, aX)
							local aY = aV or af
							local aZ = aJ.PatternCfg
							if aW then
								aZ.Kind = aW
							end
							if aX ~= nil then
								aZ.Strength = _mc(_tn(aX) or 35, 0, 100)
							end
							if not aY or not aY.Main then
								return nil
							end
							if aY.Pattern then
								_pc(function()
									aY.Pattern:Destroy()
								end)
								aY.Pattern = nil
							end
							if aZ.Kind == "None" then
								return nil
							end
							local a0 = _iw("Frame")
							a0.Name = "_ZeroPattern"
							a0.Size = _us(1, 1)
							a0.BackgroundTransparency = 1
							a0.ClipsDescendants = _T
							a0.ZIndex = 0
							a0.Parent = aY.Main
							aY.Pattern = a0
							local a1 = 1 - (aZ.Strength / 100) * 0.6
							local a2 = aY.Main.AbsoluteSize
							local w = _mx(_mf(a2.X), 1)
							local h = _mx(_mf(a2.Y), 1)
							if aZ.Kind == "Noise" then
								local a3 = _mn(_mf((w * h) / 900), 600)
								for _ = 1, a3 do
									local a4 = _iw("Frame")
									a4.Position = _uo(math.random(0, w), math.random(0, h))
									a4.Size = _uo(1, 1)
									a4.BorderSizePixel = 0
									a4.BackgroundTransparency = a1
									if ae and ae.Theme then
										a4.BackgroundColor3 = ae.Theme.Text or _cn(1, 1, 1)
									end
									a4.Parent = a0
								end
							elseif aZ.Kind == "Dots" then
								for x = 12, w, 24 do
									for y = 12, h, 24 do
										local a3 = _iw("Frame")
										a3.Position = _uo(x, y)
										a3.Size = _uo(2, 2)
										a3.BorderSizePixel = 0
										a3.BackgroundTransparency = a1
										if ae and ae.Theme then
											a3.BackgroundColor3 = ae.Theme.Divider or _cr(60, 60, 60)
										end
										local c = _iw("UICorner")
										c.CornerRadius = UDim.new(0, 1)
										c.Parent = a3
										a3.Parent = a0
									end
								end
							elseif aZ.Kind == "Grid" then
								for x = 0, w, 24 do
									local a3 = _iw("Frame")
									a3.Position = _uo(x, 0)
									a3.Size = _un(0, 1, 1, 0)
									a3.BorderSizePixel = 0
									a3.BackgroundTransparency = a1
									if ae and ae.Theme then
										a3.BackgroundColor3 = ae.Theme.Divider or _cr(60, 60, 60)
									end
									a3.Parent = a0
								end
								for y = 0, h, 24 do
									local a3 = _iw("Frame")
									a3.Position = _uo(0, y)
									a3.Size = _un(1, 0, 0, 1)
									a3.BorderSizePixel = 0
									a3.BackgroundTransparency = a1
									if ae and ae.Theme then
										a3.BackgroundColor3 = ae.Theme.Divider or _cr(60, 60, 60)
									end
									a3.Parent = a0
								end
							elseif aZ.Kind == "Diagonal" then
								for x = -h, w, 24 do
									local a3 = _iw("Frame")
									a3.AnchorPoint = _v2(0.5, 0.5)
									a3.Position = _uo(x + h / 2, h / 2)
									a3.Size = _uo(1, _mf(h * 1.5))
									a3.Rotation = 45
									a3.BorderSizePixel = 0
									a3.BackgroundTransparency = a1
									if ae and ae.Theme then
										a3.BackgroundColor3 = ae.Theme.Outline or _cr(60, 60, 60)
									end
									a3.Parent = a0
								end
							end
							return a0
						end
						function aU.startLogoShimmer(aV, aW)
							if not aV then
								return
							end
							local aX = _tn(aW) or 0
							_tks(function()
								while aV.Parent and not S.Unloaded and not (ae and ae.Unloaded) do
									aU.tween(
										aV,
										{ ImageTransparency = _mn(aX + 0.4, 0.95) },
										0.8,
										Enum.EasingStyle.Sine
									)
									_tkw(0.8)
									if not aV.Parent or S.Unloaded or (ae and ae.Unloaded) then
										break
									end
									aU.tween(aV, { ImageTransparency = aX }, 0.8, Enum.EasingStyle.Sine)
									_tkw(0.8)
								end
							end)
						end
						function aU.setDimBackdrop(aV, aW, aX)
							if not aV then
								return
							end
							local aY = aW and 0.6 or 1
							local aZ = aW and (_tn(aX) or 0.4) or 0.4
							aU.tween(aV, { BackgroundTransparency = aY }, aZ)
						end
					end
					local aV = {}
					aI.WindowTools = aV
					do
						function aV.getSortedColumnCards(aW, aX)
							local aY = {}
							if not aW then
								return aY
							end
							for _, aZ in _ip(aW:GetChildren()) do
								if aZ:IsA("Frame") and aZ ~= aX then
									_tin(aY, aZ)
								end
							end
							table.sort(aY, function(a, b)
								return a.LayoutOrder < b.LayoutOrder
							end)
							return aY
						end
						function aV.getAutoloadPath(aW, aX)
							local aY = _ts(aW or (ae and ae.Folder) or "KatalystHub")
							if aX and aw then
								return aY .. "/autoload_" .. _ts(aw.UserId) .. ".txt"
							end
							return aY .. "/autoload.txt"
						end
						function aV.resetCardLayout()
							local aW = (ae and ae.LayoutFile) or "KatalystHub/layout.json"
							if type(aB.delfile) == "function" then
								_pc(aB.delfile, aW)
							end
							aH("Menu", "Card layout reset. Reload to see it.", 4, "Info")
						end
						function aV.saveCollapseMap(aW, aX)
							local aY = {}
							for k, v in _pr(aW or {}) do
								aY[_ts(k)] = v
							end
							if type(aB.makefolder) == "function" then
								_pc(aB.makefolder, "KatalystHub")
							end
							if type(aB.writefile) == "function" and type(aX) == "string" then
								_pc(aB.writefile, aX, ap:JSONEncode(aY))
							end
						end
						function aV.followWindowScale(aW, aX)
							if not aW then
								return nil
							end
							local aY = (af and af.BaseScale) or 1
							local aZ = _iw("UIScale")
							aZ.Scale = aY
							aZ.Parent = aW
							if type(aX) == "table" then
								aX[aZ] = _T
							end
							return aZ
						end
						function aV.notifyThrowRejected(aW)
							aJ.ThrowRejectedCount += 1
							aJ.LastThrowRejectedAt = os.clock()
							aH("Throw Rejected", _ts(aW or "Your throw was rejected by the server"), 4, "Warning")
						end
						function aV.shouldDismissPopup(aW, aX, aY)
							local function aZ(a0, a1)
								if not a0 or not a1 then
									return _F
								end
								local p = a0.AbsolutePosition
								local s = a0.AbsoluteSize
								return a1.X >= p.X and a1.X <= p.X + s.X and a1.Y >= p.Y and a1.Y <= p.Y + s.Y
							end
							return not aZ(aW, aY) and not aZ(aX, aY)
						end
						function aV.showSplashBanner(aW, aX)
							local aY = aX or av
							if type(aB.gethui) == "function" then
								local ok, aZ = _pc(aB.gethui)
								if ok and aZ then
									aY = aZ
								end
							end
							local aZ = _iw("ScreenGui")
							aZ.Name = ap:GenerateGUID(_F)
							aZ.IgnoreGuiInset = _T
							aZ.DisplayOrder = 99999
							aZ.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
							aZ.ResetOnSpawn = _F
							_pc(function()
								aZ.Parent = aY
							end)
							local a0 = _iw("CanvasGroup")
							a0.AnchorPoint = _v2(0.5, 0.5)
							a0.Position = _us(0.5, 0.5)
							a0.Size = _uo(260, 78)
							if ae and ae.Theme then
								a0.BackgroundColor3 = ae.Theme.Panel or _cr(16, 16, 16)
							end
							a0.Parent = aZ
							local a1 = _iw("UICorner")
							a1.CornerRadius = UDim.new(0, 14)
							a1.Parent = a0
							local a2 = _iw("UIScale")
							a2.Scale = 0.92
							a2.Parent = a0
							aT.createTextLabel({
								Position = _uo(60, 13),
								Size = _un(1, -74, 0, 20),
								Text = _ts(aW or "Katalyst"),
								TextSize = 16,
								TextTruncate = Enum.TextTruncate.AtEnd,
								Theme = { TextColor3 = "TextBright" },
								Parent = a0,
							})
							_tkd(1.8, function()
								if aZ and aZ.Parent then
									aZ:Destroy()
								end
							end)
							return aZ
						end
					end
					local aW = {}
					aI.WorldTools = aW
					do
						function aW.getCharacter()
							return aw and aw.Character or nil
						end
						function aW.getRootPart()
							local aX = aW.getCharacter()
							if not aX then
								return nil
							end
							return aX:FindFirstChild("HumanoidRootPart") or aX.PrimaryPart
						end
						function aW.getHumanoid()
							local aX = aW.getCharacter()
							if not aX then
								return nil
							end
							return aX:FindFirstChildOfClass("Humanoid")
						end
						function aW.resolvePosition(aX)
							local aY = _ts(aX or "")
							local sx, sy, sz = aY:match("^%s*([%-%.%d]+)%s*,%s*([%-%.%d]+)%s*,%s*([%-%.%d]+)%s*$")
							if sx and sy and sz then
								local nx, ny, nz = _tn(sx), _tn(sy), _tn(sz)
								if nx and ny and nz then
									return _vn(nx, ny, nz)
								end
							end
							if _tf(aX) == "Vector3" then
								return aX
							elseif _tf(aX) == "CFrame" then
								return aX.Position
							elseif _tf(aX) == "Instance" then
								if aX:IsA("Player") then
									aX = aX.Character
									if not aX then
										return nil
									end
								end
								if aX:IsA("BasePart") then
									return aX.Position
								elseif aX:IsA("Model") then
									local ok, aZ = _pc(aX.GetPivot, aX)
									if ok and aZ and aZ.Position then
										return aZ.Position
									end
									return nil
								elseif aX:IsA("Attachment") then
									return aX.WorldPosition
								end
								local aZ = aX:FindFirstChildWhichIsA("BasePart", _T)
								if aZ then
									return aZ.Position
								end
							end
							return nil
						end
						function aW.findPlayerByQuery(aX)
							local aY = _ts(aX or ""):match("^%s*(.-)%s*$") or ""
							local aZ = aY:lower()
							if aZ == "" then
								return nil, "no name given"
							end
							if not al then
								return nil, "Players service unavailable"
							end
							local a0 = al:GetPlayers()
							for _, a1 in _ip(a0) do
								if a1 ~= aw then
									local n = _ts(a1.Name):lower()
									local d = _ts(a1.DisplayName):lower()
									if n == aZ or d == aZ then
										return a1, nil
									end
								end
							end
							for _, a1 in _ip(a0) do
								if a1 ~= aw then
									local n = _ts(a1.Name):lower()
									local d = _ts(a1.DisplayName):lower()
									if n:sub(1, #aZ) == aZ or d:sub(1, #aZ) == aZ then
										return a1, nil
									end
								end
							end
							return nil, "player not in this server"
						end
						function aW.teleportToPlayer(aX)
							local aY, aZ = aW.findPlayerByQuery(aX)
							if not aY then
								return _F, aZ
							end
							local a0 = aW.getRootPart()
							local a1 = aY.Character
							local a2 = a1
								and (a1:FindFirstChild("HumanoidRootPart") or a1:FindFirstChildWhichIsA("BasePart"))
							if not a0 or not a2 then
								return _F, "character not ready"
							end
							a0.CFrame = a2.CFrame + _vn(0, 3, 0)
							a0.AssemblyLinearVelocity = _V3.zero
							return _T, aY.Name
						end
						function aW.setCharacterScale(aX)
							local aY = _mc(_tn(aX) or 1, 0.3, 5)
							local aZ = aW.getHumanoid()
							if not aZ then
								return _F, "no character"
							end
							local a0 = _F
							for _, a1 in _ip({ "BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale" }) do
								local nv = aZ:FindFirstChild(a1)
								if nv and nv:IsA("NumberValue") then
									nv.Value = aY
									a0 = _T
								end
							end
							if not a0 then
								return _F, "no scale (R6 avatar)"
							end
							return _T, aY
						end
						function aW.shrinkCharacter()
							return aW.setCharacterScale(0.4)
						end
						function aW.setRagdoll(aX)
							local on = aX ~= _F
							aJ.Ragdoll = on
							local aY = aW.getHumanoid()
							if aY then
								aY.PlatformStand = on
							end
							if on and not aJ.RagdollLoopActive then
								aJ.RagdollLoopActive = _T
								_tks(function()
									while aJ.Ragdoll and not S.Unloaded and not (ae and ae.Unloaded) do
										local h = aW.getHumanoid()
										if h and not h.PlatformStand then
											h.PlatformStand = _T
										end
										_tkw(0.3)
									end
									aJ.RagdollLoopActive = _F
									local h = aW.getHumanoid()
									if h then
										h.PlatformStand = _F
									end
								end)
							end
						end
						function aW.setFreeze(aX)
							local on = aX ~= _F
							aJ.Freeze = on
							local aY = aW.getRootPart()
							if aY then
								aY.Anchored = on
							end
							if on and not aJ.FreezeLoopActive then
								aJ.FreezeLoopActive = _T
								_tks(function()
									while aJ.Freeze and not S.Unloaded and not (ae and ae.Unloaded) do
										local r = aW.getRootPart()
										if r and not r.Anchored then
											r.Anchored = _T
										end
										_tkw(0.4)
									end
									aJ.FreezeLoopActive = _F
									local r = aW.getRootPart()
									if r then
										r.Anchored = _F
									end
								end)
							end
						end
						function aW.flingSelf()
							local aX = aW.getRootPart()
							if not aX then
								return _F, "no character"
							end
							aX.AssemblyLinearVelocity = _vn(math.random(-80, 80), 320, math.random(-80, 80))
							return _T, nil
						end
						function aW.clonePartForEsp(aX, aY, aZ, a0)
							if _tf(aX) ~= "Instance" then
								return nil
							end
							if not (aX:IsA("BasePart") or aX:IsA("Accessory") or aX:IsA("Tool") or aX:IsA("Model")) then
								return nil
							end
							local a1 = aX.Parent
							if a1 and a1 ~= aY and (a1:IsA("Accessory") or a1:IsA("Tool")) then
								return nil
							end
							if type(a0) == "function" and a0(aX) then
								return nil
							end
							local a2 = aX.Archivable
							_pc(function()
								aX.Archivable = _T
							end)
							local ok, a3 = _pc(aX.Clone, aX)
							_pc(function()
								aX.Archivable = a2
							end)
							if not ok or not a3 then
								return nil
							end
							a3.Parent = aZ
							return a3
						end
						function aW.syncEspClones(aX, aY)
							if not aX or type(aY) ~= "table" then
								return
							end
							local aZ = aX.CFrame
							for _, a0 in _ip(aY) do
								local a1 = a0[1]
								local a2 = a0[2]
								local a3 = a0[3]
								if a1 and a1.Parent and a2 then
									if a3 then
										a2.Transparency = a1.Transparency
									else
										a2.CFrame = aZ:ToObjectSpace(a1.CFrame)
									end
								end
							end
						end
						function aW.fetchServerList(aX)
							local aY = (aX == "Asc" or aX == "Desc") and aX or "Desc"
							local aZ = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								aY
							)
							local a0, a1 = _pc(game.HttpGet, game, aZ)
							if not a0 or type(a1) ~= "string" then
								return {}, {}
							end
							local a2, a3 = _pc(ap.JSONDecode, ap, a1)
							if not a2 or type(a3) ~= "table" or type(a3.data) ~= "table" then
								return {}, {}
							end
							local a4 = {}
							local a5 = {}
							for a6, a7 in _ip(a3.data) do
								if a7.id ~= game.JobId and (a7.playing or 0) < (a7.maxPlayers or 100) then
									local a8 = a7.ping and (_ts(a7.ping) .. " ms") or ""
									local a9 = _sf(
										"#%d  %d/%d players  %s",
										a6,
										_tn(a7.playing) or 0,
										_tn(a7.maxPlayers) or 0,
										a8
									)
									_tin(a4, a9)
									a5[a9] = a7.id
								end
							end
							if #a4 == 0 then
								a4[1] = "No other servers"
							end
							aJ.ServerLabels = a4
							aJ.ServerCache = a5
							return a4, a5
						end
					end
					local aX = {}
					aI.AssistantTools = aX
					do
						function aX.getScriptFolder()
							if aJ._ZeroScriptFolder and aJ._ZeroScriptFolder.Parent then
								return aJ._ZeroScriptFolder
							end
							local aY = _iw("Folder")
							aY.Name = "ZeroScript"
							local aZ = av
							if type(aB.gethui) == "function" then
								local ok, a0 = _pc(aB.gethui)
								if ok and a0 then
									aZ = a0
								end
							end
							_pc(function()
								aY.Parent = aZ
							end)
							aJ._ZeroScriptFolder = aY
							return aY
						end
						function aX.parseScriptMetadata(aY)
							local aZ = _ts(aY or "")
							local a0 = aZ:match("^%s*%-%-%s*[Ff]eature:%s*([^\n]+)")
								or aZ:match("\n%s*%-%-%s*[Ff]eature:%s*([^\n]+)")
							local a1 = aZ:match("%-%-%s*[Aa]bout:%s*([^\n]+)")
							local a2 = a0 and a0:match("^%s*(.-)%s*$"):sub(1, 32) or nil
							local a3 = a1 and a1:match("^%s*(.-)%s*$"):sub(1, 120) or nil
							return a2, a3
						end
						function aX.setScriptButtonRunning(aY, aZ, a0)
							if not aY then
								return
							end
							local a1 = aY:FindFirstChildWhichIsA("TextLabel")
							local a2 = aY:FindFirstChildWhichIsA("ImageLabel")
							if a1 then
								a1.Text = aZ and "Stop" or "Run"
							end
							if a2 and type(a0) == "function" then
								a2.Image = a0(aZ and "square" or "play")
							end
						end
						function aX.saveScriptToWorkspace(aY, aZ, a0)
							local a1 = _ts(aY or "KatalystHub/" .. ax)
							local a2 = _ts(aZ or ""):gsub("[^%w_%-]", "_")
							if #a2 == 0 then
								a2 = os.date("%Y-%m-%d_%H-%M-%S")
							end
							local a3 = a1 .. "/scripts/" .. a2 .. ".lua"
							if type(aB.makefolder) == "function" then
								_pc(aB.makefolder, "KatalystHub")
								_pc(aB.makefolder, a1)
								_pc(aB.makefolder, a1 .. "/scripts")
							end
							if type(aB.writefile) ~= "function" then
								return _F, "Couldn't save it"
							end
							local ok = _pc(aB.writefile, a3, _ts(a0 or ""))
							if ok then
								return _T, "Saved it to your workspace: " .. a3
							end
							return _F, "Couldn't save it"
						end
						function aX.sanitizePlayerNames(aY)
							local aZ = _ts(aY or "")
							if not al then
								return aZ
							end
							for _, a0 in _ip(al:GetPlayers()) do
								for _, a1 in _ip({ a0.Name, a0.DisplayName }) do
									if type(a1) == "string" and #a1 >= 3 then
										local a2 = a1:gsub("[%-%^%$%(%)%%%.%[%]%*%+%?]", "%%%0")
										local a3 = (a0 == aw) and "me" or "a player"
										aZ = aZ:gsub(a2, a3)
									end
								end
							end
							return aZ
						end
						function aX.maskApiKey(aY)
							local s = _ts(aY or "")
							local aZ = utf8.len(s) or #s
							local a0 = _mc(_mf(aZ / 4), 2, 4)
							local a1 = s:sub(1, a0):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
							if aZ <= a0 then
								return a1
							end
							return a1 .. '<font transparency="0.6">' .. string.rep("•", _mn(aZ - a0, 6)) .. "</font>"
						end
						function aX.formatValueSummary(aY)
							local aZ = _tf(aY)
							if aZ == "Instance" then
								return aY:GetFullName()
							elseif aZ == "function" then
								return "a function"
							elseif aZ == "string" then
								return '"' .. aY:sub(1, 80) .. '"'
							end
							return _ts(aY):sub(1, 60)
						end
						function aX.dumpTableLines(aY, aZ, a0, a1, a2)
							aZ = _tn(aZ) or 0
							a0 = a0 or ""
							a1 = a1 or {}
							a2 = a2 or {}
							if type(aY) ~= "table" then
								_tin(a2, a0 .. aX.formatValueSummary(aY))
								return a2
							end
							if a1[aY] then
								_tin(a2, a0 .. "(the same table as above)")
								return a2
							end
							a1[aY] = _T
							local a3 = {}
							for k in _pr(aY) do
								_tin(a3, k)
							end
							table.sort(a3, function(a, b)
								return _ts(a) < _ts(b)
							end)
							for a4, k in _ip(a3) do
								if a4 > 40 then
									_tin(a2, a0 .. "(" .. _ts(#a3 - 40) .. " more)")
									break
								end
								local v = aY[k]
								if type(v) == "table" and aZ < 3 then
									_tin(a2, a0 .. _ts(k) .. ":")
									aX.dumpTableLines(v, aZ + 1, a0 .. "  ", a1, a2)
								else
									_tin(a2, a0 .. _ts(k) .. " = " .. aX.formatValueSummary(v))
								end
							end
							return a2
						end
						function aX.scanContainerModules(aY, aZ, a0)
							aZ = _tn(aZ) or 0
							a0 = a0 or {}
							if _tf(aY) ~= "Instance" then
								return a0
							end
							local a1 = aY:GetChildren()
							if #a1 > 80 then
								_tin(a0, aY:GetFullName() .. ": " .. _ts(#a1) .. " things inside")
								return a0
							end
							for _, a2 in _ip(a1) do
								if a2:IsA("ModuleScript") then
									_tin(a0, a2:GetFullName() .. " (module)")
								elseif (a2:IsA("Folder") or a2:IsA("Configuration")) and aZ < 3 then
									aX.scanContainerModules(a2, aZ + 1, a0)
								end
							end
							return a0
						end
						function aX.formatPlanExpiry(aY, aZ, a0)
							if aY ~= _T then
								return "Plan:", "Free"
							end
							local a1 = _tn(aZ)
							if not a1 or a1 == math.huge or a1 <= 0 then
								return "Expires:", "lifetime"
							end
							local a2 = _mx(0, a1 - os.time() - (_tn(a0) or 0))
							local a3 = _mf(a2 / 86400)
							if a3 >= 1 then
								return "Expires:", _ts(a3) .. (a3 == 1 and " day" or " days")
							end
							local a4 = _mx(1, _mf(a2 / 3600))
							return "Expires:", _ts(a4) .. (a4 == 1 and " hour" or " hours")
						end
						function aX.canUseRateBucket(aY, aZ)
							if type(aY) ~= "table" then
								return _F
							end
							local a0 = _tn(aZ) or os.clock()
							if aY.readyAt and a0 < aY.readyAt then
								return _F
							end
							aY.used = aY.used or {}
							for i = #aY.used, 1, -1 do
								if a0 - aY.used[i] >= 62 then
									_trm(aY.used, i)
								end
							end
							return #aY.used < (_tn(aY.perMinute) or 10)
						end
						function aX.decodeXorBytes(aY)
							if type(aY) ~= "table" then
								return ""
							end
							local aZ = table.create(#aY)
							for i = 1, #aY do
								aZ[i] = string.char(bit32.bxor(aY[i], (i * 29 + 7) % 256))
							end
							return _tcc(aZ)
						end
						function aX.mixSeed(aY)
							local aZ = _mf(_tn(aY) or 1)
							for _ = 1, 2 do
								local a = aZ % 9915 + 4
								local b = aZ % 4155 + 3
								local c = aZ % 9996 + 1
								if c % 2 == 0 then
									c *= 3
								end
								local d = aZ % 9999995 + 18176
								local a0 = aZ % 1000
								local a1 = _mf((aZ - a0) / 1000) % 1000
								local a2 = aZ % (a * b + 9999) + 18175
								aZ = (
									a0 * a1
									+ d
									+ aZ % (419824125 - d + a0)
									+ (a2 + a0 * b + a1) % 999999 * (d + a2 % c)
								) % 99999999999
							end
							return aZ
						end
					end
					do
						aR.attachRemoteListeners()
						aQ.scanCoinDefinitions()
						aQ.scanUpgrades()
						aR.refreshTables()
						local function aY(aZ)
							if S.Unloaded or (ae and ae.Unloaded) then
								return
							end
							local a0 = os.clock()
							local a1 = aG("AutoBuyBestAffordable", aJ.AutoBuyBestAffordable)
							if a1 and (a0 - aJ.LastBuyBestTick) >= aJ.AutoBuyInterval then
								aJ.LastBuyBestTick = a0
								aR.buyBestAffordable()
							end
							local a2 = aG("AutoUpgradeSelected", aJ.AutoUpgradeSelected)
							if a2 and (a0 - aJ.LastUpgradeTick) >= aJ.UpgradeInterval then
								aJ.LastUpgradeTick = a0
								local a3 = aG("ShopUpgradeSelect", aJ.SelectedUpgrade)
								aR.requestUpgrade(a3, aJ.UpgradeBurstCount)
							end
							local a3 = aG("AutoUpgradeAll", aJ.AutoUpgradeAll)
							if a3 and (a0 - aJ.LastUpgradeTick) >= aJ.UpgradeInterval then
								aJ.LastUpgradeTick = a0
								aR.requestAllUpgrades(aJ.UpgradeBurstCount)
							end
							if (a0 - aJ.LastStatsTick) >= aJ.ShopStatsRefreshInterval then
								aJ.LastStatsTick = a0
								aR.refreshTables()
							end
						end
						S.StepHooks = S.StepHooks or {}
						_tin(S.StepHooks, { name = "ShopUpgradesPets_Step", fn = aY })
						local function aZ()
							aJ.AutoBuyBestAffordable = _F
							aJ.AutoUpgradeSelected = _F
							aJ.AutoUpgradeAll = _F
							aJ.ThrowRejectedAlerts = _F
							aJ.Ragdoll = _F
							aJ.Freeze = _F
							aJ.Spin = _F
							for a0 in _pr(aJ.LocalConnections) do
								aM(a0)
							end
							local a0 = aW.getHumanoid()
							if a0 then
								_pc(function()
									a0.PlatformStand = _F
								end)
							end
							local a1 = aW.getRootPart()
							if a1 then
								_pc(function()
									a1.Anchored = _F
								end)
							end
							if aJ.FeedbackPanel and aJ.FeedbackPanel.gui then
								_pc(function()
									aJ.FeedbackPanel.gui:Destroy()
								end)
								aJ.FeedbackPanel = nil
							end
							if aJ._ZeroScriptFolder then
								_pc(function()
									aJ._ZeroScriptFolder:Destroy()
								end)
								aJ._ZeroScriptFolder = nil
							end
						end
						S.UnloadHooks = S.UnloadHooks or {}
						_tin(S.UnloadHooks, aZ)
					end
				end
			end)()
			if type(ac) == "function" then
				ac(ab)
			end
		end
		do
			local ac = (function()
				return function(ad)
					if type(ad) ~= "table" then
						return
					end
					local ae = ad.Library
					local af = ad.Window
					local ag = ad.Tabs or {}
					local S = ad.S or {}
					local ah = ad.State or S.State or {}
					local ai = ad.Connections or S.Connections or {}
					S.State = S.State or ah
					S.Connections = S.Connections or ai
					S.TempConnections = S.TempConnections or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					local aj = ad.CLEAN_SLUG or "Throw_a_Coin"
					local ak = ad.THROW_COORDS or "-54.6961669921875, 0.7260000109672546, -163.96905517578"
					local al = ad.DEFAULT_COINS
						or {
							"Basic Coin",
							"Bronze Coin",
							"Silver Coin",
							"Gold Coin",
							"Emerald Coin",
							"Diamond Coin",
							"Ruby Coin",
							"Cosmic Coin",
						}
					local am = ag.UtilityTab or ad.UtilityTab
					local an = ad.VisualsExt or {}
					ad.VisualsExt = an
					an.Version = "4.0.0"
					an._RegisteredButtons = an._RegisteredButtons or {}
					local ao = {}
					local ap = {}
					local aq = {}
					local ar = {}
					local as = {}
					local at = {}
					local au = {}
					local av = {}
					local M4 = {
						Unloaded = _F,
						FolderRoot = "KatalystHub",
						GameFolder = "KatalystHub/" .. _ts(aj),
						StartClock = os.clock(),
						StartUnix = os.time(),
						Conns = {},
						Labels = {},
						StepAcc = { WorldScan = 0, Lighting = 0, Perf = 0, Webhook = 0, Stats = 0, Streamer = 0, Idle = 0, HopTimer = 0 },
						Movement = {
							PressedKeys = {},
							FlyActive = _F,
							FlyVel = nil,
							FlyGyro = nil,
							NoclipSaved = {},
							AirWalkPart = nil,
							Freeze = _F,
							Spin = _F,
							SpinAngle = 0,
							Sit = _F,
							Ragdoll = _F,
							Invisible = _F,
							BigHead = _F,
							AvatarScale = 1,
							HeadTagText = "",
							HeadTagGui = nil,
							LastClickTpAt = 0,
							WalkSpeedHooked = _F,
						},
						Travel = {
							ActiveTween = nil,
							TweenStopFlag = _F,
							LastSafeCFrame = nil,
							LastPreTpCFrame = nil,
							LastVoidCheckAt = 0,
							AttachAngle = 0,
							SpectateActive = _F,
							SpectateTarget = nil,
							WorldLocations = {},
							WorldNames = {},
							Waypoints = {},
							WaypointNames = {},
						},
						ESP = {
							DrawingSupported = nil,
							GuiHolder = nil,
							Players = {},
							Coins = {},
							World = {},
							Custom = {},
							CustomAllRules = {},
							WhitelistSet = {},
							RainbowHue = 0,
							PlayerConns = {},
							LastWorldScanAt = 0,
						},
						World = {
							OrigLighting = nil,
							OrigAtmosphere = {},
							OrigCam = { FOV = nil, MaxZoom = nil, MinZoom = nil },
							Freecam = { Active = _F, CFrame = nil, Yaw = 0, Pitch = 0, AnchoredRoot = _F },
							PotatoSaved = { Applied = _F, Lighting = {}, Effects = {}, Parts = {}, Particles = {}, DescConn = nil },
							HiddenPlayersSaved = {},
							StreamerSaved = {},
							Disabled3D = _F,
							PerfFrames = 0,
							PerfWindow = 0,
							CurrentFPS = 60,
							CurrentPing = 0,
						},
						Utility = {
							AntiKickInstalled = _F,
							OrigNamecall = nil,
							BlockedKicks = 0,
							LastIdlePulseAt = 0,
							IdledConnBound = _F,
							AutoRejoinBound = _F,
							RejoinTriggered = _F,
							ChatGui = nil,
							ChatMain = nil,
							ChatScroll = nil,
							ChatStatus = nil,
							ChatLines = {},
							ChatHookedPlayers = {},
							ChatMinMaxOpen = _T,
							ChatDragging = _F,
							ChatDragStart = nil,
							ChatStartPos = nil,
						},
						Webhook = { LastSentAt = 0, LastPeriodicAt = 0, UsedTimestamps = {} },
						Server = {
							PublicServers = {},
							PublicLabels = { "-- Click Refresh Servers --" },
							PublicMap = {},
							RecentServers = {},
							RecentLabels = { "-- No Recent Servers --" },
							RecentMap = {},
							Visited = {},
							HopBusy = _F,
							HopTimerRemaining = 0,
							SelectedServerLabel = "",
							SelectedRecentLabel = "",
						},
					}
					S.State.Mod04 = M4
					an.Runtime = M4
					an.Util = ao
					an.Movement = ap
					an.Travel = aq
					an.ESP = ar
					an.World = as
					an.Utility = at
					an.Webhook = au
					an.Server = av
					local function aw(ax)
						for k, v in _pr(ax) do
							if ah[k] == nil then
								if type(v) == "table" then
									local ay = {}
									for ck, cv in _pr(v) do
										ay[ck] = cv
									end
									ah[k] = ay
								else
									ah[k] = v
								end
							end
						end
					end
					aw({
						FlyEnabled = _F,
						FlySpeed = 64,
						WalkSpeedEnabled = _F,
						WalkSpeed = 32,
						JumpPowerEnabled = _F,
						JumpPowerValue = 75,
						InfiniteJump = _F,
						NoclipEnabled = _F,
						AirWalkEnabled = _F,
						ClickTeleport = _F,
						FreezeChar = _F,
						SpinChar = _F,
						SpinSpeed = 12,
						SitChar = _F,
						RagdollChar = _F,
						InvisibleChar = _F,
						BigHeadChar = _F,
						AvatarScale = 1.0,
						HeadTagText = "",
						WorldLocationSelect = "Coin Throw Pad",
						GlideSpeed = 120,
						WaypointNameInput = "",
						WaypointSelect = "",
						TargetPlayerSelect = "",
						PlayerAttachEnabled = _F,
						PlayerAttachDistance = 4,
						PlayerSpectateEnabled = _F,
						VoidRecoveryEnabled = _T,
						VoidYThreshold = -120,
						PlayerESPEnabled = _F,
						CoinESPEnabled = _F,
						WorldESPEnabled = _F,
						ESPBoxes = _T,
						ESPTracers = _F,
						ESPTracerOrigin = "Bottom",
						ESPHealthBar = _T,
						ESPChams = _F,
						ESPShowName = _T,
						ESPShowDist = _T,
						ESPShowStats = _T,
						ESPShowLocalPlayer = _F,
						ESPRainbow = _F,
						StreamProofESP = _F,
						ESPMaxDistance = 2000,
						ESPFontSize = 13,
						ESPFillTrans = 0.72,
						ESPOutlineTrans = 0.15,
						PlayerESPColor = _cr(0, 210, 255),
						CoinESPColor = _cr(255, 205, 45),
						WorldESPColor = _cr(110, 255, 140),
						ESPWhitelistInput = "",
						ESPWhitelistColor = _cr(70, 255, 110),
						FullBright = _F,
						NoFog = _F,
						ForceTime = _F,
						ClockHour = 14,
						FOVChanger = _F,
						CameraFOV = 80,
						UnlockZoom = _F,
						MaxZoomDistance = 1200,
						FreecamEnabled = _F,
						FreecamSpeed = 80,
						FreecamSens = 0.35,
						GraphicsOptimizer = _F,
						RemoveParticles = _F,
						HidePlayers = _F,
						StreamerMode = _F,
						Disable3DRendering = _F,
						FPSCapEnabled = _F,
						FPSCapValue = 144,
						AntiAfk = _F,
						IdleKeepAlive = _F,
						IdleInterval = 240,
						AntiKick = _F,
						AutoRejoin = _F,
						SaveRejoinSpot = _F,
						QueueOnTeleport = _F,
						StatsTarget = "",
						AutoRefreshStats = _F,
						ChatLogger = _F,
						WebhookURL = "",
						WebhookEnabled = _F,
						WebhookPeriodicStats = _F,
						WebhookInterval = 180,
						WebhookKickAlert = _F,
						HopTo = "Random",
						ServerMinPlayers = 0,
						ServerMaxPlayers = 100,
						HopTimerEnabled = _F,
						HopTimerMinutes = 30,
						ServerLinkInput = "",
					})
					do
						local ax = nil
						do
							local gg = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(gg) == "function" then
								local ok, ay = _pc(gg)
								if ok and type(ay) == "table" then
									ax = ay
								end
							end
						end
						function ao.resolveExec(ay)
							if type(ay) ~= "string" then
								return nil
							end
							if type(ax) == "table" then
								local v = _rg(ax, ay)
								if v ~= nil then
									return v
								end
							end
							return _rg(_G, ay)
						end
						function ao.cloneref(ay)
							if _tf(ay) ~= "Instance" then
								return ay
							end
							local cr = ao.resolveExec("cloneref")
							if type(cr) == "function" then
								local ok, az = _pc(cr, ay)
								if ok and _tf(az) == "Instance" then
									return az
								end
							end
							return ay
						end
						function ao.getService(ay)
							if game and type(game.GetService) == "function" then
								local ok, az = _pc(game.GetService, game, ay)
								if ok and az then
									return ao.cloneref(az)
								end
							end
							return nil
						end
						ao.Services = {
							Players = ad.Players or ao.getService("Players"),
							ReplicatedStorage = ad.ReplicatedStorage or ao.getService("ReplicatedStorage"),
							RunService = ad.RunService or ao.getService("RunService"),
							TweenService = ad.TweenService or ao.getService("TweenService"),
							UserInputService = ad.UserInputService or ao.getService("UserInputService"),
							TeleportService = ad.TeleportService or ao.getService("TeleportService"),
							HttpService = ad.HttpService or ao.getService("HttpService"),
							Lighting = ad.Lighting or ao.getService("Lighting"),
							VirtualUser = ad.VirtualUser or ao.getService("VirtualUser"),
							VirtualInputManager = ad.VirtualInputManager or ao.getService("VirtualInputManager"),
							GuiService = ao.getService("GuiService"),
							Stats = ao.getService("Stats"),
							MarketplaceService = ao.getService("MarketplaceService"),
							TextChatService = ao.getService("TextChatService"),
							SoundService = ao.getService("SoundService"),
							CoreGui = ad.CoreGui or ao.getService("CoreGui"),
							ScriptContext = ao.getService("ScriptContext"),
						}
						local ay = ao.Services.Players
						local az = ad.LocalPlayer or (ay and ay.LocalPlayer)
						function ao.getLocalPlayer()
							if az and _tf(az) == "Instance" then
								return az
							end
							if ay and ay.LocalPlayer then
								az = ay.LocalPlayer
							end
							return az
						end
						function ao.getWorkspace()
							if workspace ~= nil and _tf(workspace) == "Instance" then
								return workspace
							end
							return ao.getService("Workspace")
						end
						function ao.getCamera()
							local ws = ao.getWorkspace()
							if ws and _tf(ws) == "Instance" then
								return ws.CurrentCamera
							end
							return nil
						end
						function ao.getCharacter(aA)
							local aB = aA or ao.getLocalPlayer()
							if not aB or _tf(aB) ~= "Instance" then
								return nil
							end
							if aB:IsA("Player") then
								return aB.Character
							elseif aB:IsA("Model") then
								return aB
							end
							return nil
						end
						function ao.getRoot(aA)
							local aB = nil
							if _tf(aA) == "Instance" then
								if aA:IsA("Player") then
									aB = aA.Character
								elseif aA:IsA("BasePart") then
									return aA
								else
									aB = aA
								end
							else
								aB = ao.getCharacter(ao.getLocalPlayer())
							end
							if not aB or _tf(aB) ~= "Instance" then
								return nil
							end
							return aB:FindFirstChild("HumanoidRootPart")
								or aB:FindFirstChild("Torso")
								or aB:FindFirstChild("UpperTorso")
								or (aB:IsA("Model") and aB.PrimaryPart)
								or aB:FindFirstChildWhichIsA("BasePart")
						end
						function ao.getHumanoid(aA)
							local aB = nil
							if _tf(aA) == "Instance" then
								if aA:IsA("Player") then
									aB = aA.Character
								else
									aB = aA
								end
							else
								aB = ao.getCharacter(ao.getLocalPlayer())
							end
							if not aB or _tf(aB) ~= "Instance" then
								return nil
							end
							return aB:FindFirstChildOfClass("Humanoid")
						end
						function ao.getGuiContainer()
							local gh = ao.resolveExec("gethui")
							if type(gh) == "function" then
								local ok, aA = _pc(gh)
								if ok and _tf(aA) == "Instance" then
									return aA
								end
							end
							if ao.Services.CoreGui then
								return ao.Services.CoreGui
							end
							local lp = ao.getLocalPlayer()
							if lp then
								return lp:FindFirstChildOfClass("PlayerGui")
							end
							return nil
						end
						function ao.isUnloaded()
							return M4.Unloaded == _T or S.Unloaded == _T or (ae and ae.Unloaded == _T)
						end
						function ao.safeCall(aA, fn, ...)
							if type(ad.safeCall) == "function" then
								return ad.safeCall("M04:" .. _ts(aA), fn, ...)
							end
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, aB, aC = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:" .. _ts(aj) .. ":M04:" .. _ts(aA) .. "] " .. _ts(aB))
							end
							return ok, aB, aC
						end
						function ao.notify(aA, aB, aC, aD)
							if ae and type(ae.Notify) == "function" then
								_pc(function()
									ae:Notify({
										Title = _ts(aA or "Throw a Coin"),
										Description = _ts(aB or ""),
										Time = _tn(aC) or 3,
										Duration = _tn(aC) or 3,
										Type = aD,
									})
								end)
							end
						end
						function ao.trim(aA)
							return (_ts(aA or ""):gsub("^%s*(.-)%s*$", "%1"))
						end
						function ao.formatDuration(aA)
							local s = _mx(0, _mf(_tn(aA) or 0))
							local h = _mf(s / 3600)
							local m = _mf((s % 3600) / 60)
							local aB = s % 60
							if h > 0 then
								return _sf("%dh %02dm %02ds", h, m, aB)
							end
							return _sf("%dm %02ds", m, aB)
						end
						function ao.formatCommas(aA)
							local n = _mf(_tn(aA) or 0)
							local aB = _ts(n)
							local k
							repeat
								aB, k = aB:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
							until k == 0
							return aB
						end
						function ao.parseVector3(aA)
							if _tf(aA) == "Vector3" then
								return aA
							end
							if _tf(aA) == "CFrame" then
								return aA.Position
							end
							if type(aA) ~= "string" then
								return nil
							end
							local aB = {}
							for n in string.gmatch(aA, "[-+]?%d*%.?%d+") do
								local aC = _tn(n)
								if aC then
									_tin(aB, aC)
								end
							end
							if #aB >= 3 then
								return _vn(aB[1], aB[2], aB[3])
							end
							return nil
						end
						function ao.resolvePos(aA)
							local aB = _tf(aA)
							if aB == "Vector3" then
								return aA
							elseif aB == "CFrame" then
								return aA.Position
							elseif aB == "Instance" then
								if aA:IsA("Player") then
									local aC = ao.getRoot(aA)
									if aC then
										return aC.Position
									end
									local aD = aA.Character
									if aD then
										aA = aD
									else
										return nil
									end
								end
								if aA:IsA("BasePart") then
									return aA.Position
								elseif aA:IsA("Model") then
									local ok, aC = _pc(aA.GetPivot, aA)
									if ok and _tf(aC) == "CFrame" then
										return aC.Position
									end
									local aD = aA:FindFirstChildWhichIsA("BasePart", _T)
									return aD and aD.Position or nil
								elseif aA:IsA("Attachment") then
									return aA.WorldPosition
								else
									local aC = aA:FindFirstChildWhichIsA("BasePart", _T)
									return aC and aC.Position or nil
								end
							elseif type(aA) == "string" then
								return ao.parseVector3(aA)
							end
							return nil
						end
						function ao.resolveCFrame(aA)
							local aB = _tf(aA)
							if aB == "CFrame" then
								return aA
							elseif aB == "Vector3" then
								return _cf(aA)
							elseif aB == "Instance" then
								if aA:IsA("Player") then
									local aC = ao.getRoot(aA)
									return aC and aC.CFrame or nil
								elseif aA:IsA("BasePart") then
									return aA.CFrame
								elseif aA:IsA("Model") then
									local ok, aC = _pc(aA.GetPivot, aA)
									if ok and _tf(aC) == "CFrame" then
										return aC
									end
									local aD = aA:FindFirstChildWhichIsA("BasePart", _T)
									return aD and aD.CFrame or nil
								elseif aA:IsA("Attachment") then
									return aA.WorldCFrame
								else
									local aC = aA:FindFirstChildWhichIsA("BasePart", _T)
									return aC and aC.CFrame or nil
								end
							elseif type(aA) == "string" then
								local v = ao.parseVector3(aA)
								return v and _cf(v) or nil
							end
							return nil
						end
						function ao.findInstancesByName(aA, aB)
							local ws = aB or ao.getWorkspace()
							if not ws or _tf(ws) ~= "Instance" then
								return {}
							end
							local aC = _slw(ao.trim(aA))
							if aC == "" then
								return {}
							end
							local aD = {}
							local ok, aE = _pc(ws.GetDescendants, ws)
							if not ok or type(aE) ~= "table" then
								return aD
							end
							for _, aF in _ip(aE) do
								if _sfi(_slw(aF.Name), aC, 1, _T) then
									_tin(aD, aF)
								end
							end
							return aD
						end
						function ao.findNearest(aA, aB)
							local aC = ao.getRoot(ao.getLocalPlayer())
							if not aC then
								return nil, nil
							end
							local aD = {}
							if type(aA) == "string" then
								aD = ao.findInstancesByName(aA)
							elseif _tf(aA) == "Instance" then
								aD = aA:GetChildren()
							elseif type(aA) == "table" then
								aD = aA
							end
							local aE = nil
							local aF = _tn(aB) or math.huge
							local aG = ao.getCharacter(ao.getLocalPlayer())
							for _, aH in _ip(aD) do
								if _tf(aH) == "Instance" then
									local aI = _F
									if aG and (aH == aG or aH:IsDescendantOf(aG)) then
										aI = _T
									end
									if not aI then
										local aJ = aH:FindFirstChildOfClass("Humanoid")
										if aJ and aJ.Health <= 0 then
											aI = _T
										end
									end
									if not aI then
										local p = ao.resolvePos(aH)
										if p then
											local aJ = (p - aC.Position).Magnitude
											if aJ < aF then
												aF = aJ
												aE = aH
											end
										end
									end
								end
							end
							if aE then
								return aE, aF
							end
							return nil, nil
						end
						function ao.triggerPrompt(aA)
							if _tf(aA) ~= "Instance" then
								return _F
							end
							local aB = aA:IsA("ProximityPrompt") and aA
								or aA:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not aB then
								return _F
							end
							local aC = ao.resolveExec("fireproximityprompt")
							if type(aC) == "function" then
								local ok = _pc(aC, aB)
								return ok
							end
							return _F
						end
						function ao.triggerClick(aA)
							if _tf(aA) ~= "Instance" then
								return _F
							end
							local cd = aA:IsA("ClickDetector") and aA or aA:FindFirstChildWhichIsA("ClickDetector", _T)
							if not cd then
								return _F
							end
							local aB = ao.resolveExec("fireclickdetector")
							if type(aB) == "function" then
								local ok = _pc(aB, cd)
								return ok
							end
							return _F
						end
						function ao.triggerTouch(aA)
							local aB = ao.getRoot(ao.getLocalPlayer())
							if not aB or _tf(aA) ~= "Instance" then
								return _F
							end
							local aC = aA:IsA("BasePart") and aA or aA:FindFirstChildWhichIsA("BasePart", _T)
							if not aC then
								return _F
							end
							local aD = ao.resolveExec("firetouchinterest")
							if type(aD) == "function" then
								_pc(aD, aB, aC, 0)
								_tkw()
								_pc(aD, aB, aC, 1)
								return _T
							end
							return _F
						end
						function ao.readFlag(aA, aB)
							if type(ah) == "table" and ah[aA] ~= nil then
								return ah[aA]
							end
							if ae then
								if ae.Flags and ae.Flags[aA] ~= nil then
									return ae.Flags[aA]
								end
								if ae.Options and type(ae.Options[aA]) == "table" and ae.Options[aA].Value ~= nil then
									return ae.Options[aA].Value
								end
								if ae.Toggles and type(ae.Toggles[aA]) == "table" and ae.Toggles[aA].Value ~= nil then
									return ae.Toggles[aA].Value
								end
							end
							return aB
						end
						function ao.isControlMissing(aA)
							if type(ae) ~= "table" then
								return _F
							end
							local aB = ae.Options
							local aC = ae.Toggles
							return (aB == nil or aB[aA] == nil) and (aC == nil or aC[aA] == nil)
						end
						function ao.canAddButton(aA)
							if an._RegisteredButtons[aA] then
								return _F
							end
							an._RegisteredButtons[aA] = _T
							return _T
						end
						function ao.trackConn(aA, aB)
							ao.clearConn(aA)
							if aB then
								M4.Conns[aA] = aB
								ai["M04_" .. _ts(aA)] = aB
							end
							return aB
						end
						function ao.clearConn(aA)
							local aB = M4.Conns[aA] or ai["M04_" .. _ts(aA)]
							if aB then
								if
									_tf(aB) == "RBXScriptConnection"
									or (type(aB) == "table" and type(aB.Disconnect) == "function")
								then
									_pc(function()
										aB:Disconnect()
									end)
								end
							end
							M4.Conns[aA] = nil
							ai["M04_" .. _ts(aA)] = nil
						end
						function ao.registerStepHook(aA, fn)
							for _, aB in _ip(S.StepHooks) do
								if type(aB) == "table" and aB.name == aA then
									aB.fn = fn
									return
								end
							end
							_tin(S.StepHooks, { name = aA, fn = fn })
						end
						function ao.registerRenderHook(aA, fn)
							for _, aB in _ip(S.RenderHooks) do
								if type(aB) == "table" and aB.name == aA then
									aB.fn = fn
									return
								end
							end
							_tin(S.RenderHooks, { name = aA, fn = fn })
						end
						function ao.registerUnloadHook(fn)
							if type(fn) == "function" then
								_tin(S.UnloadHooks, fn)
							end
						end
						function ao.ensureFolder()
							local mf = ao.resolveExec("makefolder")
							if type(mf) == "function" then
								_pc(mf, M4.FolderRoot)
								_pc(mf, M4.GameFolder)
							end
						end
						function ao.safeReadFile(aA)
							local rf = ao.resolveExec("readfile")
							if type(rf) ~= "function" then
								return nil
							end
							local aB = ao.resolveExec("isfile")
							if type(aB) == "function" then
								local aC, aD = _pc(aB, aA)
								if not aC or not aD then
									return nil
								end
							end
							local ok, aC = _pc(rf, aA)
							if ok and type(aC) == "string" then
								return aC
							end
							return nil
						end
						function ao.safeWriteFile(aA, aB)
							local wf = ao.resolveExec("writefile")
							if type(wf) ~= "function" then
								return _F
							end
							ao.ensureFolder()
							local ok = _pc(wf, aA, _ts(aB or ""))
							return ok
						end
						function ao.safeDeleteFile(aA)
							local df = ao.resolveExec("delfile")
							if type(df) ~= "function" then
								return _F
							end
							local ok = _pc(df, aA)
							return ok
						end
						function ao.safeClipboard(aA)
							local sc = ao.resolveExec("setclipboard") or ao.resolveExec("toclipboard")
							if type(sc) == "function" then
								local ok = _pc(sc, _ts(aA or ""))
								return ok
							end
							return _F
						end
						function ao.getHttpRequestFn()
							local fn = ao.resolveExec("request") or ao.resolveExec("http_request")
							if type(fn) == "function" then
								return fn
							end
							local aA = ao.resolveExec("syn")
							if type(aA) == "table" and type(aA.request) == "function" then
								return aA.request
							end
							local aB = ao.resolveExec("http")
							if type(aB) == "table" and type(aB.request) == "function" then
								return aB.request
							end
							return nil
						end
						function ao.httpGetSafe(aA)
							local aB = ao.getHttpRequestFn()
							if aB then
								local ok, aC = _pc(aB, { Url = aA, Method = "GET" })
								if
									ok
									and type(aC) == "table"
									and type(aC.Body) == "string"
									and (aC.StatusCode == nil or (aC.StatusCode >= 200 and aC.StatusCode < 300))
								then
									return _T, aC.Body
								end
							end
							if game and type(game.HttpGet) == "function" then
								local ok, aC = _pc(game.HttpGet, game, aA)
								if ok and type(aC) == "string" then
									return _T, aC
								end
							end
							return _F, nil
						end
						function ao.getCoinStatsSnapshot(aA)
							local aB = aA or ao.getLocalPlayer()
							local aC = {
								Cash = nil,
								Coins = nil,
								Streak = nil,
								MoreLuck = _F,
								InsaneLuck = _F,
								DoubleThrow = _F,
								OwnedCount = type(ah.OwnedCoins) == "table" and #ah.OwnedCoins or 0,
								Leaderstats = {},
							}
							if not aB or _tf(aB) ~= "Instance" then
								return aC
							end
							local aD, aE = _pc(aB.GetAttributes, aB)
							if aD and type(aE) == "table" then
								aC.Streak = aE.Streak
								aC.MoreLuck = aE.MoreLuck == _T
								aC.InsaneLuck = aE.InsaneLuck == _T
								aC.DoubleThrow = aE.DoubleThrow == _T
								if aE.Cash ~= nil then
									aC.Cash = aE.Cash
								end
								if aE.Coins ~= nil then
									aC.Coins = aE.Coins
								end
							end
							local ls = aB:FindFirstChild("leaderstats")
							if ls then
								for _, aF in _ip(ls:GetChildren()) do
									if aF:IsA("ValueBase") then
										aC.Leaderstats[aF.Name] = aF.Value
										local aG = _slw(aF.Name)
										if aC.Cash == nil and (_sfi(aG, "cash", 1, _T) or _sfi(aG, "money", 1, _T)) then
											aC.Cash = aF.Value
										elseif aC.Coins == nil and _sfi(aG, "coin", 1, _T) then
											aC.Coins = aF.Value
										elseif aC.Streak == nil and _sfi(aG, "streak", 1, _T) then
											aC.Streak = aF.Value
										end
									end
								end
							end
							return aC
						end
						function ao.findRemote(aA)
							if type(ad.findRemote) == "function" then
								local aB = ad.findRemote(aA)
								if aB then
									return aB
								end
							end
							local rs = ao.Services.ReplicatedStorage
							if not rs then
								return nil
							end
							local aB = rs:FindFirstChild(aA, _T)
							if aB and (aB:IsA("RemoteEvent") or aB:IsA("RemoteFunction")) then
								return aB
							end
							return nil
						end
					end
					do
						local ax = ao.Services.UserInputService
						if ax then
							ao.trackConn(
								"MoveKeyBegan",
								ax.InputBegan:Connect(function(ay, gp)
									if gp then
										return
									end
									if ay and ay.KeyCode then
										M4.Movement.PressedKeys[ay.KeyCode] = _T
									end
								end)
							)
							ao.trackConn(
								"MoveKeyEnded",
								ax.InputEnded:Connect(function(ay)
									if ay and ay.KeyCode then
										M4.Movement.PressedKeys[ay.KeyCode] = nil
									end
								end)
							)
						end
						function ap.cleanupFlyInstances()
							if M4.Movement.FlyVel then
								_pc(function()
									M4.Movement.FlyVel:Destroy()
								end)
								M4.Movement.FlyVel = nil
							end
							if M4.Movement.FlyGyro then
								_pc(function()
									M4.Movement.FlyGyro:Destroy()
								end)
								M4.Movement.FlyGyro = nil
							end
						end
						function ap.setFlyEnabled(ay)
							local az = ay == _T
							ah.FlyEnabled = az
							M4.Movement.FlyActive = az
							local aA = ao.getHumanoid()
							if not az then
								ap.cleanupFlyInstances()
								if aA then
									aA.PlatformStand = ah.RagdollChar == _T
								end
								return
							end
							local aB = ao.getRoot()
							if not aB then
								return
							end
							ap.cleanupFlyInstances()
							local bv = _iw("BodyVelocity")
							bv.Name = "ZeroFlyVel"
							bv.MaxForce = _vn(9e9, 9e9, 9e9)
							bv.Velocity = _V3.zero
							bv.Parent = aB
							local bg = _iw("BodyGyro")
							bg.Name = "ZeroFlyGyro"
							bg.MaxTorque = _vn(9e9, 9e9, 9e9)
							bg.P = 9e4
							bg.D = 500
							bg.CFrame = aB.CFrame
							bg.Parent = aB
							M4.Movement.FlyVel = bv
							M4.Movement.FlyGyro = bg
							if aA then
								aA.PlatformStand = _T
							end
						end
						function ap.stopFly()
							ap.setFlyEnabled(_F)
						end
						function ap.stepFlyRender()
							if not ah.FlyEnabled or M4.World.Freecam.Active then
								return
							end
							local ay = ao.getRoot()
							local az = ao.getHumanoid()
							local aA = ao.getCamera()
							if not ay or not aA then
								return
							end
							if not M4.Movement.FlyVel or M4.Movement.FlyVel.Parent ~= ay then
								ap.setFlyEnabled(_T)
							end
							local bv = M4.Movement.FlyVel
							local bg = M4.Movement.FlyGyro
							if not bv or not bg then
								return
							end
							if az then
								az.PlatformStand = _T
							end
							local aB = M4.Movement.PressedKeys
							local aC = _V3.zero
							if aB[Enum.KeyCode.W] then
								aC += aA.CFrame.LookVector
							end
							if aB[Enum.KeyCode.S] then
								aC -= aA.CFrame.LookVector
							end
							if aB[Enum.KeyCode.D] then
								aC += aA.CFrame.RightVector
							end
							if aB[Enum.KeyCode.A] then
								aC -= aA.CFrame.RightVector
							end
							if aB[Enum.KeyCode.Space] or aB[Enum.KeyCode.E] then
								aC += _vn(0, 1, 0)
							end
							if aB[Enum.KeyCode.LeftControl] or aB[Enum.KeyCode.Q] then
								aC -= _vn(0, 1, 0)
							end
							if aC.Magnitude > 0 then
								aC = aC.Unit
							end
							local aD = _mc(_tn(ao.readFlag("FlySpeed", ah.FlySpeed)) or 64, 8, 500)
							if aB[Enum.KeyCode.LeftShift] then
								aD = aD * 1.65
							end
							bv.Velocity = aC * aD
							bg.CFrame = aA.CFrame
						end
						function ap.setWalkSpeedEnabled(ay, az)
							ah.WalkSpeedEnabled = ay == _T
							if az ~= nil then
								ah.WalkSpeed = _mc(_tn(az) or 32, 0, 500)
							end
							local aA = ao.getHumanoid()
							if aA then
								if ah.WalkSpeedEnabled then
									aA.WalkSpeed = _mc(_tn(ah.WalkSpeed) or 32, 0, 500)
								else
									aA.WalkSpeed = 16
								end
							end
						end
						function ap.resetSpeed()
							ap.setWalkSpeedEnabled(_F, 16)
						end
						function ap.stepWalkSpeed()
							if not ao.readFlag("WalkSpeedEnabled", ah.WalkSpeedEnabled) then
								return
							end
							local ay = ao.getHumanoid()
							if ay then
								local az = _mc(_tn(ao.readFlag("WalkSpeed", ah.WalkSpeed)) or 32, 0, 500)
								if _ma(ay.WalkSpeed - az) > 0.05 then
									ay.WalkSpeed = az
								end
							end
						end
						function ap.setJumpPowerEnabled(ay, az)
							ah.JumpPowerEnabled = ay == _T
							if az ~= nil then
								ah.JumpPowerValue = _mc(_tn(az) or 75, 0, 500)
							end
							local aA = ao.getHumanoid()
							if aA then
								if ah.JumpPowerEnabled then
									aA.UseJumpPower = _T
									aA.JumpPower = _mc(_tn(ah.JumpPowerValue) or 75, 0, 500)
								else
									aA.JumpPower = 50
								end
							end
						end
						function ap.stepJumpPower()
							if not ah.JumpPowerEnabled then
								return
							end
							local ay = ao.getHumanoid()
							if ay then
								local az = _mc(_tn(ah.JumpPowerValue) or 75, 0, 500)
								if not ay.UseJumpPower then
									ay.UseJumpPower = _T
								end
								if _ma(ay.JumpPower - az) > 0.05 then
									ay.JumpPower = az
								end
							end
						end
						function ap.setInfiniteJumpEnabled(ay)
							ah.InfiniteJump = ay == _T
							ao.clearConn("InfJump")
							if not ah.InfiniteJump or not ax then
								return
							end
							ao.trackConn(
								"InfJump",
								ax.JumpRequest:Connect(function()
									if not ah.InfiniteJump or ao.isUnloaded() then
										return
									end
									local az = ao.getHumanoid()
									if az then
										az:ChangeState(Enum.HumanoidStateType.Jumping)
									end
								end)
							)
						end
						function ap.restoreNoclip()
							for ay, az in _pr(M4.Movement.NoclipSaved) do
								if _tf(ay) == "Instance" and ay.Parent and ay:IsA("BasePart") then
									_pc(function()
										ay.CanCollide = az
									end)
								end
							end
							table.clear(M4.Movement.NoclipSaved)
						end
						function ap.setNoclipEnabled(ay)
							ah.NoclipEnabled = ay == _T
							if not ah.NoclipEnabled then
								ap.restoreNoclip()
							end
						end
						function ap.stepNoclip()
							if not ah.NoclipEnabled then
								return
							end
							local ay = ao.getCharacter()
							if not ay then
								return
							end
							for _, az in _ip(ay:GetDescendants()) do
								if az:IsA("BasePart") then
									if M4.Movement.NoclipSaved[az] == nil then
										M4.Movement.NoclipSaved[az] = az.CanCollide
									end
									if az.CanCollide then
										az.CanCollide = _F
									end
								end
							end
						end
						function ap.destroyAirWalk()
							if M4.Movement.AirWalkPart then
								_pc(function()
									M4.Movement.AirWalkPart:Destroy()
								end)
								M4.Movement.AirWalkPart = nil
							end
						end
						function ap.setAirWalkEnabled(ay)
							ah.AirWalkEnabled = ay == _T
							if not ah.AirWalkEnabled then
								ap.destroyAirWalk()
							end
						end
						function ap.stepAirWalk()
							if not ah.AirWalkEnabled then
								return
							end
							local ay = ao.getRoot()
							local ws = ao.getWorkspace()
							if not ay or not ws then
								return
							end
							local az = M4.Movement.AirWalkPart
							if not az or not az.Parent then
								az = _iw("Part")
								az.Name = "ZeroAirWalkPad"
								az.Anchored = _T
								az.CanCollide = _T
								az.Transparency = 0.85
								az.Material = Enum.Material.ForceField
								az.Color = _cr(0, 200, 255)
								az.Size = _vn(8, 1, 8)
								az.Parent = ws
								M4.Movement.AirWalkPart = az
							end
							local aA = M4.Movement.PressedKeys
							local aB = -3.4
							if aA[Enum.KeyCode.LeftControl] then
								aB = -5.2
							elseif aA[Enum.KeyCode.Space] then
								aB = -2.4
							end
							az.CFrame = _cf(ay.Position.X, ay.Position.Y + aB, ay.Position.Z)
						end
						function ap.setFreezeEnabled(ay)
							local az = ay == _T
							ah.FreezeChar = az
							M4.Movement.Freeze = az
							local aA = ao.getRoot()
							if aA then
								aA.Anchored = az
							end
						end
						function ap.setSpinEnabled(ay, az)
							ah.SpinChar = ay == _T
							M4.Movement.Spin = ah.SpinChar
							if az ~= nil then
								ah.SpinSpeed = _mc(_tn(az) or 12, 1, 60)
							end
						end
						function ap.setSitEnabled(ay)
							local az = ay == _T
							ah.SitChar = az
							M4.Movement.Sit = az
							local aA = ao.getHumanoid()
							if aA then
								aA.Sit = az
							end
						end
						function ap.setRagdollEnabled(ay)
							local az = ay == _T
							ah.RagdollChar = az
							M4.Movement.Ragdoll = az
							local aA = ao.getHumanoid()
							if aA then
								aA.PlatformStand = az
							end
						end
						function ap.applyInvisibleCharacter(ay)
							local az = ay == _T
							ah.InvisibleChar = az
							M4.Movement.Invisible = az
							local aA = ao.getCharacter()
							if not aA then
								return _F, "no character"
							end
							for _, aB in _ip(aA:GetDescendants()) do
								if aB:IsA("BasePart") or aB:IsA("Decal") then
									if az then
										if aB:GetAttribute("ZeroOrigTrans") == nil then
											aB:SetAttribute("ZeroOrigTrans", aB.Transparency)
										end
										aB.Transparency = 1
									else
										local aC = aB:GetAttribute("ZeroOrigTrans")
										if aC ~= nil then
											aB.Transparency = aC
											aB:SetAttribute("ZeroOrigTrans", nil)
										end
									end
								end
							end
							return _T
						end
						function ap.applyBigHead(ay)
							local az = ay == _T
							ah.BigHeadChar = az
							M4.Movement.BigHead = az
							local aA = ao.getCharacter()
							if not aA then
								return _F, "no character"
							end
							local aB = ao.getHumanoid(aA)
							local hs = (aB and aB:FindFirstChild("HeadScale")) or aA:FindFirstChild("HeadScale")
							if hs and hs:IsA("NumberValue") then
								hs.Value = az and 3 or (_tn(ah.AvatarScale) or 1)
								return _T
							end
							local aC = aA:FindFirstChild("Head")
							if aC and aC:IsA("BasePart") then
								local aD = aC:FindFirstChildOfClass("SpecialMesh")
								if aD then
									aD.Scale = az and _vn(2.5, 2.5, 2.5) or _vn(1.25, 1.25, 1.25)
									return _T
								end
							end
							return _F, "no head scale (R6 avatar)"
						end
						function ap.applyCharScale(ay)
							local az = _mc(_tn(ay) or 1, 0.3, 5)
							ah.AvatarScale = az
							M4.Movement.AvatarScale = az
							local aA = ao.getCharacter()
							if not aA then
								return _F, "no character"
							end
							local aB = ao.getHumanoid(aA)
							local aC = _F
							for _, aD in _ip({ "BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale" }) do
								local nv = (aB and aB:FindFirstChild(aD)) or aA:FindFirstChild(aD)
								if nv and nv:IsA("NumberValue") then
									if aD == "HeadScale" and ah.BigHeadChar then
										nv.Value = 3
									else
										nv.Value = az
									end
									aC = _T
								end
							end
							if not aC then
								return _F, "no scale (R6 avatar)"
							end
							return _T
						end
						function ap.setHeadTag(ay)
							local az = ao.trim(ay)
							ah.HeadTagText = az
							M4.Movement.HeadTagText = az
							if M4.Movement.HeadTagGui then
								_pc(function()
									M4.Movement.HeadTagGui:Destroy()
								end)
								M4.Movement.HeadTagGui = nil
							end
							if az == "" then
								return
							end
							local aA = ao.getCharacter()
							local aB = aA and aA:FindFirstChild("Head")
							if not aB then
								return
							end
							local bb = _iw("BillboardGui")
							bb.Name = "ZeroCustomHeadTag"
							bb.Adornee = aB
							bb.Size = _uo(220, 40)
							bb.StudsOffsetWorldSpace = _vn(0, 2.6, 0)
							bb.AlwaysOnTop = _T
							bb.MaxDistance = 200
							bb.Parent = aB
							local aC = _iw("TextLabel")
							aC.Size = _us(1, 1)
							aC.BackgroundTransparency = 1
							aC.Text = az
							aC.Font = Enum.Font.GothamBold
							aC.TextSize = 15
							aC.TextColor3 = _cr(0, 220, 255)
							aC.TextStrokeTransparency = 0.25
							aC.Parent = bb
							M4.Movement.HeadTagGui = bb
						end
						function ap.flingSelf()
							local ay = ao.getRoot()
							if not ay then
								ao.notify("Movement", "No character found", 2, "Warning")
								return _F
							end
							ay.AssemblyLinearVelocity = _vn(math.random(-80, 80), 320, math.random(-80, 80))
							return _T
						end
						function ap.launchSelf()
							local ay = ao.getRoot()
							if not ay then
								ao.notify("Movement", "No character found", 2, "Warning")
								return _F
							end
							ay.AssemblyLinearVelocity = _vn(math.random(-30, 30), 1400, math.random(-30, 30))
							return _T
						end
						function ap.resetCharacter()
							local ay = ao.getHumanoid()
							if ay then
								ay.Health = 0
								return _T
							end
							local az = ao.getCharacter()
							if az then
								_pc(az.BreakJoints, az)
								return _T
							end
							return _F
						end
						function ap.handleClickTeleport(ay, gp)
							if gp or not ah.ClickTeleport or ao.isUnloaded() then
								return
							end
							if not ay or ay.UserInputType ~= Enum.UserInputType.MouseButton1 then
								return
							end
							if not ax then
								return
							end
							local az = ax:IsKeyDown(Enum.KeyCode.LeftControl) or ax:IsKeyDown(Enum.KeyCode.RightControl)
							if not az then
								return
							end
							local aA = os.clock()
							if aA - M4.Movement.LastClickTpAt < 0.12 then
								return
							end
							M4.Movement.LastClickTpAt = aA
							local aB = ao.getCamera()
							local ws = ao.getWorkspace()
							local aC = ao.getRoot()
							if not aB or not ws or not aC then
								return
							end
							local aD = ax:GetMouseLocation()
							local aE = aB:ViewportPointToRay(aD.X, aD.Y)
							local aF = _RP.new()
							aF.FilterType = Enum.RaycastFilterType.Exclude
							local aG = ao.getCharacter()
							aF.FilterDescendantsInstances = aG and { aG } or {}
							local aH = ws:Raycast(aE.Origin, aE.Direction * 2500, aF)
							if aH and aH.Position then
								aq.teleportToCFrame(_cf(aH.Position + _vn(0, 3.2, 0)) * aC.CFrame.Rotation)
							end
						end
						function ap.stepCharacterMods(dt)
							local ay = ao.getRoot()
							local az = ao.getHumanoid()
							if ah.FreezeChar and ay and not ay.Anchored then
								ay.Anchored = _T
							end
							if ah.SpinChar and ay and not ah.FreezeChar then
								local aA = _tn(dt) or 0.016
								local aB = _mc(_tn(ah.SpinSpeed) or 12, 1, 60)
								ay.CFrame = ay.CFrame * _ca(0, aB * aA * 3.5, 0)
							end
							if ah.SitChar and az and not az.Sit then
								az.Sit = _T
							end
							if ah.RagdollChar and az and not az.PlatformStand then
								az.PlatformStand = _T
							end
						end
						function ap.step(dt)
							ap.stepWalkSpeed()
							ap.stepJumpPower()
							ap.stepNoclip()
							ap.stepAirWalk()
							ap.stepCharacterMods(dt)
						end
						function ap.renderStep(ay)
							ap.stepFlyRender()
						end
					end
					do
						local ax = ao.Services.TweenService
						local ay = ao.Services.TeleportService
						local az = ao.Services.HttpService
						local aA = ao.Services.Players
						local aB = M4.GameFolder .. "/waypoints.json"
						local aC = M4.GameFolder .. "/rejoin_spot.json"
						function aq.getThrowPadCFrame()
							local aD = ao.parseVector3(ak)
								or _vn(-54.6961669921875, 0.7260000109672546, -163.96905517578)
							return _cf(aD + _vn(0, 3.5, 0))
						end
						function aq.discoverWorldLocations()
							local aD = { ["Coin Throw Pad"] = aq.getThrowPadCFrame() }
							local aE = { "Coin Throw Pad" }
							local ws = ao.getWorkspace()
							if ws then
								local aF = { ["Coin Throw Pad"] = _T }
								local aG = {
									"spawn",
									"shop",
									"sell",
									"upgrade",
									"coin",
									"throw",
									"pad",
									"bank",
									"vault",
									"chest",
									"portal",
									"leader",
									"npc",
									"merchant",
									"zone",
								}
								local ok, aH = _pc(ws.GetChildren, ws)
								if ok and type(aH) == "table" then
									for _, aI in _ip(aH) do
										if aI:IsA("SpawnLocation") and not aF["Spawn Location"] then
											aF["Spawn Location"] = _T
											aD["Spawn Location"] = aI.CFrame + _vn(0, 4, 0)
											_tin(aE, "Spawn Location")
										elseif aI:IsA("Model") or aI:IsA("Folder") or aI:IsA("BasePart") then
											local aJ = _slw(aI.Name)
											local aK = _F
											for _, aL in _ip(aG) do
												if _sfi(aJ, aL, 1, _T) then
													aK = _T
													break
												end
											end
											if aK then
												local cf = ao.resolveCFrame(aI)
												if cf and not aF[aI.Name] then
													aF[aI.Name] = _T
													aD[aI.Name] = cf + _vn(0, 4, 0)
													_tin(aE, aI.Name)
												end
											end
											if aI:IsA("Folder") then
												for _, aL in _ip(aI:GetChildren()) do
													local aM = ao.resolveCFrame(aL)
													local aN = aL:FindFirstChildWhichIsA("ProximityPrompt", _T) ~= nil
														or aL:FindFirstChildWhichIsA("ClickDetector", _T) ~= nil
													if aM and aN and not aF[aL.Name] then
														aF[aL.Name] = _T
														aD[aL.Name] = aM + _vn(0, 4, 0)
														_tin(aE, aL.Name)
													end
												end
											end
										end
									end
								end
							end
							M4.Travel.WorldLocations = aD
							M4.Travel.WorldNames = aE
							return aE
						end
						function aq.cancelTween()
							M4.Travel.TweenStopFlag = _T
							if M4.Travel.ActiveTween then
								_pc(function()
									M4.Travel.ActiveTween:Cancel()
								end)
								M4.Travel.ActiveTween = nil
							end
						end
						function aq.teleportToCFrame(aD)
							local cf = ao.resolveCFrame(aD)
							local aE = ao.getRoot()
							if not cf or not aE then
								return _F
							end
							aq.cancelTween()
							M4.Travel.LastPreTpCFrame = aE.CFrame
							aE.AssemblyLinearVelocity = _V3.zero
							aE.AssemblyAngularVelocity = _V3.zero
							aE.CFrame = cf
							return _T
						end
						function aq.glideToCFrame(aD, aE)
							local cf = ao.resolveCFrame(aD)
							local aF = ao.getRoot()
							if not cf or not aF then
								return _F
							end
							aq.cancelTween()
							M4.Travel.LastPreTpCFrame = aF.CFrame
							local aG = _mc(_tn(aE or ah.GlideSpeed) or 120, 20, 600)
							local aH = (cf.Position - aF.Position).Magnitude
							if aH < 4 or not ax then
								return aq.teleportToCFrame(cf)
							end
							local aI = _mc(aH / aG, 0.08, 25)
							M4.Travel.TweenStopFlag = _F
							local tw = ax:Create(aF, _tw(aI, Enum.EasingStyle.Linear), { CFrame = cf })
							M4.Travel.ActiveTween = tw
							tw:Play()
							_tks(function()
								local aJ = os.clock()
								while
									M4.Travel.ActiveTween == tw
									and not M4.Travel.TweenStopFlag
									and not ao.isUnloaded()
								do
									local aK = ao.getRoot()
									if aK then
										aK.AssemblyLinearVelocity = _V3.zero
									end
									if
										tw.PlaybackState == Enum.PlaybackState.Completed
										or tw.PlaybackState == Enum.PlaybackState.Cancelled
										or (os.clock() - aJ) > aI + 0.5
									then
										break
									end
									_tkw(0.05)
								end
								if M4.Travel.ActiveTween == tw then
									M4.Travel.ActiveTween = nil
								end
							end)
							return _T
						end
						function aq.teleportToLocation(aD, aE)
							if not M4.Travel.WorldLocations[aD] then
								aq.discoverWorldLocations()
							end
							local cf = M4.Travel.WorldLocations[aD]
							if not cf then
								local aF = ao.findInstancesByName(aD)
								if #aF > 0 then
									cf = ao.resolveCFrame(aF[1])
									if cf then
										cf = cf + _vn(0, 4, 0)
									end
								end
							end
							if not cf then
								ao.notify("Teleport", "Location not found: " .. _ts(aD), 2.5, "Warning")
								return _F
							end
							if aE then
								return aq.glideToCFrame(cf, ah.GlideSpeed)
							end
							return aq.teleportToCFrame(cf)
						end
						function aq.resetPosition()
							local cf = aq.getThrowPadCFrame()
							local ok = aq.teleportToCFrame(cf)
							if ok then
								ao.notify("Teleport", "Reset position to Coin Throw Pad", 2, "Info")
							end
							return ok
						end
						function aq.returnLastPosition()
							if not M4.Travel.LastPreTpCFrame then
								ao.notify("Teleport", "No previous position saved", 2, "Warning")
								return _F
							end
							return aq.teleportToCFrame(M4.Travel.LastPreTpCFrame)
						end
						function aq.loadWaypointsFromDisk()
							local aD = ao.safeReadFile(aB)
							if not aD or not az then
								return
							end
							local ok, aE = _pc(az.JSONDecode, az, aD)
							if ok and type(aE) == "table" then
								for aF, aG in _pr(aE) do
									if type(aF) == "string" and type(aG) == "table" and #aG >= 12 then
										local aH, cf = _pc(_CF.new, table.unpack(aG, 1, 12))
										if aH and _tf(cf) == "CFrame" then
											M4.Travel.Waypoints[aF] = cf
										end
									end
								end
							end
							aq.refreshWaypointNames()
						end
						function aq.saveWaypointsToDisk()
							if not az then
								return
							end
							local aD = {}
							for aE, cf in _pr(M4.Travel.Waypoints) do
								if _tf(cf) == "CFrame" then
									aD[aE] = { cf:GetComponents() }
								end
							end
							local ok, aE = _pc(az.JSONEncode, az, aD)
							if ok and type(aE) == "string" then
								ao.safeWriteFile(aB, aE)
							end
						end
						function aq.refreshWaypointNames()
							local aD = {}
							for aE in _pr(M4.Travel.Waypoints) do
								_tin(aD, aE)
							end
							table.sort(aD)
							M4.Travel.WaypointNames = aD
							if
								ae
								and ae.Options
								and ae.Options.WaypointSelect
								and ae.Options.WaypointSelect.SetValues
							then
								_pc(function()
									ae.Options.WaypointSelect:SetValues(#aD > 0 and aD or { "-- None --" })
								end)
							end
							return aD
						end
						function aq.saveWaypoint(aD)
							local aE = ao.getRoot()
							if not aE then
								ao.notify("Waypoints", "No character root found", 2, "Warning")
								return _F
							end
							local aF = ao.trim(aD)
							if aF == "" then
								aF = "Spot_" .. _ts(#M4.Travel.WaypointNames + 1)
							end
							M4.Travel.Waypoints[aF] = aE.CFrame
							aq.refreshWaypointNames()
							aq.saveWaypointsToDisk()
							ah.WaypointSelect = aF
							ao.notify("Waypoints", "Saved waypoint: " .. aF, 2.5, "Success")
							return _T
						end
						function aq.teleportToWaypoint(aD, aE)
							local cf = M4.Travel.Waypoints[_ts(aD or "")]
							if not cf then
								ao.notify("Waypoints", "Pick a saved waypoint first", 2, "Warning")
								return _F
							end
							if aE then
								return aq.glideToCFrame(cf, ah.GlideSpeed)
							end
							return aq.teleportToCFrame(cf)
						end
						function aq.deleteWaypoint(aD)
							local aE = _ts(aD or "")
							if not M4.Travel.Waypoints[aE] then
								return _F
							end
							M4.Travel.Waypoints[aE] = nil
							aq.refreshWaypointNames()
							aq.saveWaypointsToDisk()
							ao.notify("Waypoints", "Deleted waypoint: " .. aE, 2, "Info")
							return _T
						end
						function aq.getPlayerNames()
							local lp = ao.getLocalPlayer()
							local aD = {}
							if aA then
								for _, aE in _ip(aA:GetPlayers()) do
									if aE ~= lp then
										_tin(aD, aE.Name)
									end
								end
							end
							table.sort(aD)
							if #aD == 0 then
								aD = { "-- No Other Players --" }
							end
							return aD
						end
						function aq.resolvePlayer(aD)
							if _tf(aD) == "Instance" and aD:IsA("Player") then
								return aD
							end
							local aE = _slw(ao.trim(aD))
							if aE == "" or aE == "-- no other players --" or not aA then
								return nil
							end
							local lp = ao.getLocalPlayer()
							for _, aF in _ip(aA:GetPlayers()) do
								if aF ~= lp and (_slw(aF.Name) == aE or _slw(aF.DisplayName) == aE) then
									return aF
								end
							end
							for _, aF in _ip(aA:GetPlayers()) do
								if
									aF ~= lp and (
										_sfi(_slw(aF.Name), aE, 1, _T) or _sfi(_slw(aF.DisplayName), aE, 1, _T)
									)
								then
									return aF
								end
							end
							return nil
						end
						function aq.teleportToPlayer(aD, aE)
							local aF = aq.resolvePlayer(aD)
							if not aF then
								ao.notify("Teleport", "Player not in this server", 2.5, "Warning")
								return _F
							end
							local aG = ao.getRoot(aF)
							if not aG then
								ao.notify("Teleport", "Target player has no character", 2.5, "Warning")
								return _F
							end
							local aH = aG.CFrame * _cf(0, 0, 3.5)
							if aE then
								return aq.glideToCFrame(aH, ah.GlideSpeed)
							end
							return aq.teleportToCFrame(aH)
						end
						function aq.setAttachEnabled(aD, aE)
							ah.PlayerAttachEnabled = aD == _T
							if aE ~= nil then
								ah.TargetPlayerSelect = _ts(aE)
							end
						end
						function aq.stepAttach(dt)
							if not ah.PlayerAttachEnabled then
								return
							end
							local aD = aq.resolvePlayer(ah.TargetPlayerSelect)
							local aE = ao.getRoot()
							local aF = aD and ao.getRoot(aD)
							if not aE or not aF then
								return
							end
							local aG = _mc(_tn(ah.PlayerAttachDistance) or 4, 1, 25)
							M4.Travel.AttachAngle = (M4.Travel.AttachAngle + (_tn(dt) or 0.016) * 2.5) % (math.pi * 2)
							aE.AssemblyLinearVelocity = _V3.zero
							aE.CFrame = aF.CFrame * _cf(0, 0.5, aG)
						end
						function aq.setSpectate(aD, aE)
							local aF = aD == _T
							ah.PlayerSpectateEnabled = aF
							M4.Travel.SpectateActive = aF
							local aG = ao.getCamera()
							if not aG then
								return
							end
							if not aF then
								M4.Travel.SpectateTarget = nil
								local aH = ao.getHumanoid()
								if aH then
									aG.CameraSubject = aH
								end
								return
							end
							local aH = aq.resolvePlayer(aE or ah.TargetPlayerSelect)
							local aI = aH and ao.getHumanoid(aH)
							if aI then
								M4.Travel.SpectateTarget = aH
								aG.CameraSubject = aI
							else
								ah.PlayerSpectateEnabled = _F
								M4.Travel.SpectateActive = _F
								ao.notify("Spectate", "Target player not found", 2, "Warning")
							end
						end
						function aq.copyCurrentPosition()
							local aD = ao.getRoot()
							if not aD then
								ao.notify("Position", "No character found", 2, "Warning")
								return nil
							end
							local aE = aD.Position
							local aF = _sf("%.4f, %.4f, %.4f", aE.X, aE.Y, aE.Z)
							local aG = ao.safeClipboard(aF)
							ao.notify("Position", (aG and "Copied: " or "Pos: ") .. aF, 3, "Info")
							return aF
						end
						function aq.saveRejoinSpot()
							local aD = ao.getRoot()
							if not aD or not az then
								return _F
							end
							local aE = { place = game.PlaceId, at = os.time(), cf = { aD.CFrame:GetComponents() } }
							local ok, aF = _pc(az.JSONEncode, az, aE)
							if ok and type(aF) == "string" then
								return ao.safeWriteFile(aC, aF)
							end
							return _F
						end
						function aq.restoreRejoinSpotIfRecent()
							local aD = ao.safeReadFile(aC)
							if not aD or not az then
								return _F
							end
							local ok, aE = _pc(az.JSONDecode, az, aD)
							ao.safeDeleteFile(aC)
							if not ok or type(aE) ~= "table" then
								return _F
							end
							if _tn(aE.place) ~= game.PlaceId then
								return _F
							end
							local aF = os.time() - (_tn(aE.at) or 0)
							if aF > 300 or type(aE.cf) ~= "table" or #aE.cf < 12 then
								return _F
							end
							local aG, cf = _pc(_CF.new, table.unpack(aE.cf, 1, 12))
							if aG and _tf(cf) == "CFrame" then
								_tks(function()
									for _ = 1, 30 do
										if ao.getRoot() then
											break
										end
										_tkw(0.1)
									end
									aq.teleportToCFrame(cf)
								end)
								return _T
							end
							return _F
						end
						function aq.stepVoidRecovery()
							local aD = ao.getRoot()
							if not aD then
								return
							end
							local aE = _tn(ah.VoidYThreshold) or -120
							if aD.Position.Y >= aE then
								M4.Travel.LastSafeCFrame = aD.CFrame
							elseif ah.VoidRecoveryEnabled then
								local aF = M4.Travel.LastSafeCFrame or aq.getThrowPadCFrame()
								aq.teleportToCFrame(aF)
							end
						end
					end
					do
						local ax = ao.Services.Players
						function ar.hasDrawing()
							if M4.ESP.DrawingSupported ~= nil then
								return M4.ESP.DrawingSupported
							end
							local ay = ao.resolveExec("Drawing")
							local az = type(ay) == "table" and type(ay.new) == "function"
							M4.ESP.DrawingSupported = az
							return az
						end
						function ar.createDrawing(ay, az)
							if not ar.hasDrawing() then
								return nil
							end
							local aA = ao.resolveExec("Drawing")
							if type(aA) ~= "table" or type(aA.new) ~= "function" then
								return nil
							end
							local ok, aB = _pc(aA.new, ay)
							if not ok or not aB then
								return nil
							end
							if type(az) == "table" then
								for k, v in _pr(az) do
									_pc(function()
										aB[k] = v
									end)
								end
							end
							return aB
						end
						function ar.removeDrawing(ay)
							if not ay then
								return
							end
							_pc(function()
								ay.Visible = _F
							end)
							_pc(function()
								if type(ay.Remove) == "function" then
									ay:Remove()
								elseif type(ay.Destroy) == "function" then
									ay:Destroy()
								end
							end)
						end
						function ar.getGuiHolder()
							if M4.ESP.GuiHolder and M4.ESP.GuiHolder.Parent then
								return M4.ESP.GuiHolder
							end
							local ay = ao.getGuiContainer()
							if not ay then
								return nil
							end
							local az = ay:FindFirstChild("KatalystHub_ThrowACoin_ESP")
							if not az then
								az = _iw("Folder")
								az.Name = "KatalystHub_ThrowACoin_ESP"
								az.Parent = ay
							end
							M4.ESP.GuiHolder = az
							return az
						end
						function ar.calculateBox(ay)
							local az = ao.getCamera()
							if not az or _tf(ay) ~= "Instance" then
								return nil
							end
							local cf, aA
							if ay:IsA("Model") then
								local ok, aB, aC = _pc(ay.GetBoundingBox, ay)
								if ok and _tf(aB) == "CFrame" and _tf(aC) == "Vector3" then
									cf = aB
									aA = aC
								end
							elseif ay:IsA("BasePart") then
								cf = ay.CFrame
								aA = ay.Size
							end
							if not cf or not aA then
								return nil
							end
							local hx, hy, hz = aA.X * 0.5, aA.Y * 0.5, aA.Z * 0.5
							local aB, aC = math.huge, math.huge
							local aD, aE = -math.huge, -math.huge
							local aF = _F
							for ix = -1, 1, 2 do
								for iy = -1, 1, 2 do
									for iz = -1, 1, 2 do
										local aG = (cf * _cf(hx * ix, hy * iy, hz * iz)).Position
										local aH, aI = az:WorldToViewportPoint(aG)
										if aH.Z > 0 then
											if aI then
												aF = _T
											end
											if aH.X < aB then
												aB = aH.X
											end
											if aH.Y < aC then
												aC = aH.Y
											end
											if aH.X > aD then
												aD = aH.X
											end
											if aH.Y > aE then
												aE = aH.Y
											end
										end
									end
								end
							end
							if not aF or aB == math.huge then
								return nil
							end
							local aG = _mx(8, aD - aB)
							local aH = _mx(10, aE - aC)
							return {
								MinX = aB,
								MinY = aC,
								MaxX = aD,
								MaxY = aE,
								Width = aG,
								Height = aH,
								TopLeft = _v2(aB, aC),
								Size = _v2(aG, aH),
								BottomCenter = _v2(aB + aG * 0.5, aE),
								TopCenter = _v2(aB + aG * 0.5, aC),
							}
						end
						function ar.getTracerOrigin(ay)
							local vp = ay.ViewportSize
							local az = _ts(ah.ESPTracerOrigin or "Bottom")
							if az == "Center" then
								return _v2(vp.X * 0.5, vp.Y * 0.5)
							elseif az == "Top" then
								return _v2(vp.X * 0.5, 0)
							elseif az == "Mouse" and ao.Services.UserInputService then
								return ao.Services.UserInputService:GetMouseLocation()
							end
							return _v2(vp.X * 0.5, vp.Y)
						end
						function ar.parseWhitelist(ay)
							table.clear(M4.ESP.WhitelistSet)
							for az in string.gmatch(_ts(ay or ""), "[^,%s;]+") do
								M4.ESP.WhitelistSet[_slw(az)] = _T
							end
						end
						function ar.isPlayerWhitelisted(ay)
							if not ay or _tf(ay) ~= "Instance" then
								return _F
							end
							if M4.ESP.WhitelistSet[_slw(ay.Name)] or M4.ESP.WhitelistSet[_slw(ay.DisplayName)] then
								return _T
							end
							return _F
						end
						function ar.resolveColor(ay, az)
							if ah.ESPRainbow then
								return _C3.fromHSV(M4.ESP.RainbowHue, 0.9, 1)
							end
							if az and ar.isPlayerWhitelisted(az) then
								return ah.ESPWhitelistColor or _cr(70, 255, 110)
							end
							return ay or _cr(0, 210, 255)
						end
						function ar.destroyRecord(ay)
							if type(ay) ~= "table" then
								return
							end
							for _, az in _ip({
								"BoxOutline",
								"BoxRect",
								"HealthBg",
								"HealthBar",
								"Tracer",
								"NameText",
								"InfoText",
								"LabelText",
							}) do
								if ay[az] then
									ar.removeDrawing(ay[az])
									ay[az] = nil
								end
							end
							if ay.Highlight then
								_pc(function()
									ay.Highlight:Destroy()
								end)
								ay.Highlight = nil
							end
							if ay.Billboard then
								_pc(function()
									ay.Billboard:Destroy()
								end)
								ay.Billboard = nil
							end
						end
						function ar.clearBucket(ay)
							local az = M4.ESP[ay]
							if type(az) ~= "table" then
								return
							end
							for aA, aB in _pr(az) do
								ar.destroyRecord(aB)
								az[aA] = nil
							end
						end
						function ar.clearAll()
							ar.clearBucket("Players")
							ar.clearBucket("Coins")
							ar.clearBucket("World")
							ar.clearBucket("Custom")
							table.clear(M4.ESP.CustomAllRules)
						end
						function ar.ensureBillboardAndHighlight(ay, az, aA, aB, aC)
							local aD = ar.getGuiHolder()
							if not aD or not az or not az.Parent then
								return
							end
							if ah.ESPChams or ay.UseHighlight then
								if not ay.Highlight or ay.Highlight.Parent ~= aD then
									local hl = _iw("Highlight")
									hl.Name = "ZeroESPHighlight"
									hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
									hl.Parent = aD
									ay.Highlight = hl
								end
								ay.Highlight.Adornee = az
								ay.Highlight.FillColor = aC
								ay.Highlight.OutlineColor = _cn(1, 1, 1)
								ay.Highlight.FillTransparency = _tn(ah.ESPFillTrans) or 0.72
								ay.Highlight.OutlineTransparency = _tn(ah.ESPOutlineTrans) or 0.15
								ay.Highlight.Enabled = _T
							elseif ay.Highlight then
								ay.Highlight.Enabled = _F
							end
							local aE = not ah.StreamProofESP and (not ar.hasDrawing() or ay.ForceBillboard)
							if aE then
								if not ay.Billboard or ay.Billboard.Parent ~= aD then
									local bb = _iw("BillboardGui")
									bb.Name = "ZeroESPBillboard"
									bb.Size = _uo(200, 46)
									bb.StudsOffsetWorldSpace = _vn(0, 3.2, 0)
									bb.AlwaysOnTop = _T
									bb.MaxDistance = _tn(ah.ESPMaxDistance) or 2000
									bb.Parent = aD
									local aF = _iw("TextLabel")
									aF.Name = "Tag"
									aF.Size = _us(1, 1)
									aF.BackgroundTransparency = 1
									aF.Font = Enum.Font.GothamBold
									aF.TextStrokeTransparency = 0.25
									aF.TextYAlignment = Enum.TextYAlignment.Center
									aF.Parent = bb
									ay.Billboard = bb
									ay.BillboardLabel = aF
								end
								ay.Billboard.Adornee = az
								ay.Billboard.MaxDistance = _tn(ah.ESPMaxDistance) or 2000
								ay.Billboard.Enabled = _T
								if ay.BillboardLabel then
									ay.BillboardLabel.TextColor3 = aC
									ay.BillboardLabel.TextSize = _tn(ah.ESPFontSize) or 13
									ay.BillboardLabel.Text = (aB and aB ~= "") and (aA .. "\n" .. aB) or aA
								end
							elseif ay.Billboard then
								ay.Billboard.Enabled = _F
							end
						end
						function ar.hideDrawingEntry(ay)
							for _, az in _ip({
								"BoxOutline",
								"BoxRect",
								"HealthBg",
								"HealthBar",
								"Tracer",
								"NameText",
								"InfoText",
								"LabelText",
							}) do
								if ay[az] then
									_pc(function()
										ay[az].Visible = _F
									end)
								end
							end
							if ay.Highlight then
								_pc(function()
									ay.Highlight.Enabled = _F
								end)
							end
							if ay.Billboard then
								_pc(function()
									ay.Billboard.Enabled = _F
								end)
							end
						end
						function ar.renderPlayerEntry(ay, az, aA)
							local aB = _ts(ay.UserId)
							local aC = M4.ESP.Players[aB]
							local aD = ay.Character
							local aE = aD and ao.getRoot(aD)
							local aF = aD and ao.getHumanoid(aD)
							if not aD or not aE or (aF and aF.Health <= 0) then
								if aC then
									ar.hideDrawingEntry(aC)
								end
								return
							end
							local aG = _tn(ah.ESPMaxDistance) or 2000
							local aH = (aE.Position - aA).Magnitude
							if aH > aG then
								if aC then
									ar.hideDrawingEntry(aC)
								end
								return
							end
							if not aC then
								aC = { Player = ay }
								M4.ESP.Players[aB] = aC
							end
							local aI = ar.resolveColor(ah.PlayerESPColor, ay)
							local aJ = ah.ESPShowName and ay.DisplayName or ""
							local aK = {}
							if ah.ESPShowDist then
								_tin(aK, _sf("%dm", _mf(aH)))
							end
							if ah.ESPShowStats then
								local aL = ao.getCoinStatsSnapshot(ay)
								if aL.Streak ~= nil then
									_tin(aK, "Streak " .. _ts(aL.Streak))
								end
								if aL.Cash ~= nil then
									_tin(aK, "Cash " .. ao.formatCommas(aL.Cash))
								elseif aL.Coins ~= nil then
									_tin(aK, "Coins " .. ao.formatCommas(aL.Coins))
								end
							end
							local aL = _tcc(aK, " | ")
							if ah.StreamProofESP then
								if aC.Highlight then
									aC.Highlight.Enabled = _F
								end
								if aC.Billboard then
									aC.Billboard.Enabled = _F
								end
							else
								ar.ensureBillboardAndHighlight(aC, aD, aJ, aL, aI)
							end
							if not ar.hasDrawing() then
								return
							end
							local aM = ar.calculateBox(aD)
							if not aM then
								for _, aN in _ip({
									"BoxOutline",
									"BoxRect",
									"HealthBg",
									"HealthBar",
									"Tracer",
									"NameText",
									"InfoText",
								}) do
									if aC[aN] then
										aC[aN].Visible = _F
									end
								end
								return
							end
							if ah.ESPBoxes then
								aC.BoxOutline = aC.BoxOutline
									or ar.createDrawing("Square", { Thickness = 3, Filled = _F, Color = _cn(0, 0, 0) })
								aC.BoxRect = aC.BoxRect or ar.createDrawing("Square", { Thickness = 1.5, Filled = _F })
								if aC.BoxOutline and aC.BoxRect then
									aC.BoxOutline.Position = aM.TopLeft
									aC.BoxOutline.Size = aM.Size
									aC.BoxOutline.Visible = _T
									aC.BoxRect.Position = aM.TopLeft
									aC.BoxRect.Size = aM.Size
									aC.BoxRect.Color = aI
									aC.BoxRect.Visible = _T
								end
							else
								if aC.BoxOutline then
									aC.BoxOutline.Visible = _F
								end
								if aC.BoxRect then
									aC.BoxRect.Visible = _F
								end
							end
							if ah.ESPTracers then
								aC.Tracer = aC.Tracer or ar.createDrawing("Line", { Thickness = 1.4 })
								if aC.Tracer then
									aC.Tracer.From = ar.getTracerOrigin(az)
									aC.Tracer.To = aM.BottomCenter
									aC.Tracer.Color = aI
									aC.Tracer.Visible = _T
								end
							elseif aC.Tracer then
								aC.Tracer.Visible = _F
							end
							if ah.ESPHealthBar and aF then
								aC.HealthBg = aC.HealthBg
									or ar.createDrawing("Square", { Filled = _T, Color = _cn(0.08, 0.08, 0.08) })
								aC.HealthBar = aC.HealthBar or ar.createDrawing("Square", { Filled = _T })
								if aC.HealthBg and aC.HealthBar then
									local aN = _mc(aF.Health / _mx(1, aF.MaxHealth), 0, 1)
									local aO = _mx(2, aM.Height * aN)
									aC.HealthBg.Position = _v2(aM.MinX - 6, aM.MinY)
									aC.HealthBg.Size = _v2(3, aM.Height)
									aC.HealthBg.Visible = _T
									aC.HealthBar.Position = _v2(aM.MinX - 6, aM.MaxY - aO)
									aC.HealthBar.Size = _v2(3, aO)
									aC.HealthBar.Color = _cr(_mf(255 * (1 - aN)), _mf(255 * aN), 60)
									aC.HealthBar.Visible = _T
								end
							else
								if aC.HealthBg then
									aC.HealthBg.Visible = _F
								end
								if aC.HealthBar then
									aC.HealthBar.Visible = _F
								end
							end
							local aN = _tn(ah.ESPFontSize) or 13
							if ah.ESPShowName and aJ ~= "" then
								aC.NameText = aC.NameText or ar.createDrawing("Text", { Center = _T, Outline = _T })
								if aC.NameText then
									aC.NameText.Text = aJ
									aC.NameText.Size = aN
									aC.NameText.Color = aI
									aC.NameText.Position = _v2(aM.TopCenter.X, aM.MinY - aN - 3)
									aC.NameText.Visible = _T
								end
							elseif aC.NameText then
								aC.NameText.Visible = _F
							end
							if aL ~= "" then
								aC.InfoText = aC.InfoText or ar.createDrawing("Text", { Center = _T, Outline = _T })
								if aC.InfoText then
									aC.InfoText.Text = aL
									aC.InfoText.Size = _mx(11, aN - 1)
									aC.InfoText.Color = _cr(230, 235, 245)
									aC.InfoText.Position = _v2(aM.BottomCenter.X, aM.MaxY + 3)
									aC.InfoText.Visible = _T
								end
							elseif aC.InfoText then
								aC.InfoText.Visible = _F
							end
						end
						function ar.scanWorldTargets()
							local ws = ao.getWorkspace()
							if not ws then
								return
							end
							local ay = ao.getCharacter()
							if ah.CoinESPEnabled then
								local az = {}
								for _, aA in _ip(ws:GetDescendants()) do
									if
										(aA:IsA("Model") or aA:IsA("BasePart")) and not (ay and aA:IsDescendantOf(ay))
									then
										local aB = _slw(aA.Name)
										if _sfi(aB, "coin", 1, _T) and not (ax and ax:GetPlayerFromCharacter(aA)) then
											local p = ao.resolvePos(aA)
											if p then
												az[aA] = _T
												if not M4.ESP.Coins[aA] then
													M4.ESP.Coins[aA] =
														{ Target = aA, Label = aA.Name, UseHighlight = _T }
												end
											end
										end
									end
								end
								for aA, aB in _pr(M4.ESP.Coins) do
									if not az[aA] or not aA.Parent then
										ar.destroyRecord(aB)
										M4.ESP.Coins[aA] = nil
									end
								end
							elseif next(M4.ESP.Coins) ~= nil then
								ar.clearBucket("Coins")
							end
							if ah.WorldESPEnabled then
								local az = {}
								for _, aA in _ip(ws:GetDescendants()) do
									if
										(aA:IsA("ProximityPrompt") or aA:IsA("ClickDetector"))
										and not (ay and aA:IsDescendantOf(ay))
									then
										local aB = aA.Parent
										if aB and ao.resolvePos(aB) then
											az[aB] = aA
											if not M4.ESP.World[aB] then
												local aC = aB.Name
												if aA:IsA("ProximityPrompt") and aA.ObjectText ~= "" then
													aC = aA.ObjectText
												end
												M4.ESP.World[aB] = { Target = aB, Label = aC, UseHighlight = _T }
											end
										end
									end
								end
								for aA, aB in _pr(M4.ESP.World) do
									if not az[aA] or not aA.Parent then
										ar.destroyRecord(aB)
										M4.ESP.World[aA] = nil
									end
								end
							elseif next(M4.ESP.World) ~= nil then
								ar.clearBucket("World")
							end
							for _, az in _ip(M4.ESP.CustomAllRules) do
								for _, aA in _ip(ao.findInstancesByName(az.query)) do
									if not M4.ESP.Custom[aA] then
										ar.esp(aA, az.opts)
									end
								end
							end
						end
						function ar.renderLabelBucket(ay, az, aA, aB)
							local aC = _tn(ah.ESPMaxDistance) or 2000
							local aD = _tn(ah.ESPFontSize) or 13
							for aE, aF in _pr(ay) do
								if _tf(aE) ~= "Instance" or not aE.Parent then
									ar.destroyRecord(aF)
									ay[aE] = nil
								else
									local aG = ao.resolvePos(aE)
									if not aG then
										ar.hideDrawingEntry(aF)
									else
										local aH = (aG - aB).Magnitude
										if aH > aC then
											ar.hideDrawingEntry(aF)
										else
											local aI = ar.resolveColor(aF.Color or az)
											local aJ = _sf("%s [%dm]", _ts(aF.Label or aE.Name), _mf(aH))
											if not ah.StreamProofESP then
												ar.ensureBillboardAndHighlight(
													aF,
													aE,
													_ts(aF.Label or aE.Name),
													_sf("%dm", _mf(aH)),
													aI
												)
											else
												if aF.Highlight then
													aF.Highlight.Enabled = _F
												end
												if aF.Billboard then
													aF.Billboard.Enabled = _F
												end
											end
											if ar.hasDrawing() then
												local sp, aK = aA:WorldToViewportPoint(aG)
												if aK and sp.Z > 0 then
													aF.LabelText = aF.LabelText
														or ar.createDrawing("Text", { Center = _T, Outline = _T })
													if aF.LabelText then
														aF.LabelText.Text = aJ
														aF.LabelText.Size = aD
														aF.LabelText.Color = aI
														aF.LabelText.Position = _v2(sp.X, sp.Y)
														aF.LabelText.Visible = _T
													end
												elseif aF.LabelText then
													aF.LabelText.Visible = _F
												end
											end
										end
									end
								end
							end
						end
						function ar.esp(ay, az)
							if _tf(ay) ~= "Instance" then
								return _F
							end
							local aA = type(az) == "table" and az or {}
							local aB = M4.ESP.Custom[ay]
							if aB then
								ar.destroyRecord(aB)
							end
							M4.ESP.Custom[ay] = {
								Target = ay,
								Label = aA.text or aA.Text or ay.Name,
								Color = aA.color or aA.Color or ah.WorldESPColor,
								UseHighlight = _T,
								ForceBillboard = _T,
							}
							return _T
						end
						function ar.espAll(ay, az)
							local aA = type(az) == "table" and az or {}
							if type(ay) == "string" then
								_tin(M4.ESP.CustomAllRules, { query = ay, opts = aA })
								for _, aB in _ip(ao.findInstancesByName(ay)) do
									ar.esp(aB, aA)
								end
								return _T
							elseif _tf(ay) == "Instance" then
								for _, aB in _ip(ay:GetChildren()) do
									ar.esp(aB, aA)
								end
								return _T
							elseif type(ay) == "table" then
								for _, aB in _ip(ay) do
									if _tf(aB) == "Instance" then
										ar.esp(aB, aA)
									end
								end
								return _T
							end
							return _F
						end
						function ar.espPlayers(ay)
							ah.PlayerESPEnabled = _T
							if type(ay) == "table" and ay.color then
								ah.PlayerESPColor = ay.color
							end
						end
						function ar.unesp(ay)
							if ay == nil then
								ar.clearAll()
								return _T
							end
							local az = M4.ESP.Custom[ay]
							if az then
								ar.destroyRecord(az)
								M4.ESP.Custom[ay] = nil
								return _T
							end
							return _F
						end
						function ar.stepRender(dt)
							if ah.ESPRainbow then
								M4.ESP.RainbowHue = (M4.ESP.RainbowHue + (_tn(dt) or 0.016) * 0.25) % 1
							end
							local ay = ao.getCamera()
							local az = ao.getRoot()
							if not ay then
								return
							end
							local aA = az and az.Position or ay.CFrame.Position
							local lp = ao.getLocalPlayer()
							if ah.PlayerESPEnabled and ax then
								for _, aB in _ip(ax:GetPlayers()) do
									if aB ~= lp or ah.ESPShowLocalPlayer then
										ar.renderPlayerEntry(aB, ay, aA)
									else
										local aC = M4.ESP.Players[_ts(aB.UserId)]
										if aC then
											ar.hideDrawingEntry(aC)
										end
									end
								end
							elseif next(M4.ESP.Players) ~= nil then
								ar.clearBucket("Players")
							end
							if ah.CoinESPEnabled then
								ar.renderLabelBucket(M4.ESP.Coins, ah.CoinESPColor, ay, aA)
							end
							if ah.WorldESPEnabled then
								ar.renderLabelBucket(M4.ESP.World, ah.WorldESPColor, ay, aA)
							end
							if next(M4.ESP.Custom) ~= nil then
								ar.renderLabelBucket(M4.ESP.Custom, ah.WorldESPColor, ay, aA)
							end
						end
					end
					do
						local ax = ao.Services.Lighting
						local ay = ao.Services.RunService
						local az = ao.Services.UserInputService
						local aA = ao.Services.Stats
						function as.captureOrigLighting()
							if M4.World.OrigLighting or not ax then
								return
							end
							M4.World.OrigLighting = {
								Brightness = ax.Brightness,
								ClockTime = ax.ClockTime,
								FogEnd = ax.FogEnd,
								FogStart = ax.FogStart,
								GlobalShadows = ax.GlobalShadows,
								Ambient = ax.Ambient,
								OutdoorAmbient = ax.OutdoorAmbient,
								ColorShift_Top = ax.ColorShift_Top,
								ColorShift_Bottom = ax.ColorShift_Bottom,
							}
							for _, aB in _ip(ax:GetChildren()) do
								if aB:IsA("Atmosphere") then
									M4.World.OrigAtmosphere[aB] = { Density = aB.Density, Haze = aB.Haze }
								end
							end
						end
						function as.applyFullBright(aB)
							ah.FullBright = aB == _T
							if not ax then
								return
							end
							as.captureOrigLighting()
							if ah.FullBright then
								ax.Brightness = 2.5
								ax.GlobalShadows = _F
								ax.Ambient = _cr(200, 200, 200)
								ax.OutdoorAmbient = _cr(200, 200, 200)
							elseif M4.World.OrigLighting then
								local o = M4.World.OrigLighting
								ax.Brightness = o.Brightness
								ax.GlobalShadows = o.GlobalShadows
								ax.Ambient = o.Ambient
								ax.OutdoorAmbient = o.OutdoorAmbient
							end
						end
						function as.applyNoFog(aB)
							ah.NoFog = aB == _T
							if not ax then
								return
							end
							as.captureOrigLighting()
							if ah.NoFog then
								ax.FogStart = 1e6
								ax.FogEnd = 1e6
								for aC in _pr(M4.World.OrigAtmosphere) do
									if aC and aC.Parent then
										aC.Density = 0
										aC.Haze = 0
									end
								end
							elseif M4.World.OrigLighting then
								ax.FogStart = M4.World.OrigLighting.FogStart
								ax.FogEnd = M4.World.OrigLighting.FogEnd
								for aC, aD in _pr(M4.World.OrigAtmosphere) do
									if aC and aC.Parent then
										aC.Density = aD.Density
										aC.Haze = aD.Haze
									end
								end
							end
						end
						function as.setForceTime(aB, aC)
							ah.ForceTime = aB == _T
							if aC ~= nil then
								ah.ClockHour = _mc(_tn(aC) or 14, 0, 24)
							end
							if not ax then
								return
							end
							as.captureOrigLighting()
							if ah.ForceTime then
								ax.ClockTime = ah.ClockHour
							elseif M4.World.OrigLighting then
								ax.ClockTime = M4.World.OrigLighting.ClockTime
							end
						end
						function as.stepLightingGuards()
							if not ax then
								return
							end
							if ah.FullBright then
								ax.Brightness = 2.5
								ax.GlobalShadows = _F
								ax.Ambient = _cr(200, 200, 200)
								ax.OutdoorAmbient = _cr(200, 200, 200)
							end
							if ah.NoFog then
								ax.FogStart = 1e6
								ax.FogEnd = 1e6
							end
							if ah.ForceTime then
								ax.ClockTime = _mc(_tn(ah.ClockHour) or 14, 0, 24)
							end
						end
						function as.setFOVEnabled(aB, aC)
							ah.FOVChanger = aB == _T
							if aC ~= nil then
								ah.CameraFOV = _mc(_tn(aC) or 80, 30, 120)
							end
							local aD = ao.getCamera()
							if not aD then
								return
							end
							if M4.World.OrigCam.FOV == nil then
								M4.World.OrigCam.FOV = aD.FieldOfView
							end
							if ah.FOVChanger then
								aD.FieldOfView = ah.CameraFOV
							elseif M4.World.OrigCam.FOV then
								aD.FieldOfView = M4.World.OrigCam.FOV
							end
						end
						function as.setUnlockZoom(aB, aC)
							ah.UnlockZoom = aB == _T
							if aC ~= nil then
								ah.MaxZoomDistance = _mc(_tn(aC) or 1200, 128, 10000)
							end
							local lp = ao.getLocalPlayer()
							if not lp then
								return
							end
							if M4.World.OrigCam.MaxZoom == nil then
								M4.World.OrigCam.MaxZoom = lp.CameraMaxZoomDistance
								M4.World.OrigCam.MinZoom = lp.CameraMinZoomDistance
							end
							if ah.UnlockZoom then
								lp.CameraMaxZoomDistance = ah.MaxZoomDistance
							elseif M4.World.OrigCam.MaxZoom then
								lp.CameraMaxZoomDistance = M4.World.OrigCam.MaxZoom
							end
						end
						function as.setFreecamEnabled(aB)
							local aC = aB == _T
							ah.FreecamEnabled = aC
							local aD = ao.getCamera()
							local aE = ao.getRoot()
							if not aC then
								M4.World.Freecam.Active = _F
								if M4.World.Freecam.AnchoredRoot and aE and not ah.FreezeChar then
									aE.Anchored = _F
								end
								M4.World.Freecam.AnchoredRoot = _F
								if aD then
									aD.CameraType = Enum.CameraType.Custom
									local aF = ao.getHumanoid()
									if aF then
										aD.CameraSubject = aF
									end
								end
								return
							end
							if not aD then
								ah.FreecamEnabled = _F
								return
							end
							M4.World.Freecam.Active = _T
							M4.World.Freecam.CFrame = aD.CFrame
							local rx, ry = aD.CFrame:ToOrientation()
							M4.World.Freecam.Pitch = rx
							M4.World.Freecam.Yaw = ry
							if aE and not aE.Anchored then
								aE.Anchored = _T
								M4.World.Freecam.AnchoredRoot = _T
							end
							aD.CameraType = Enum.CameraType.Scriptable
						end
						function as.stepCameraRender(dt)
							local aB = ao.getCamera()
							if not aB then
								return
							end
							local aC = _tn(dt) or 0.016
							M4.World.PerfFrames += 1
							M4.World.PerfWindow += aC
							if M4.World.PerfWindow >= 0.5 then
								M4.World.CurrentFPS = _mf((M4.World.PerfFrames / M4.World.PerfWindow) + 0.5)
								M4.World.PerfFrames = 0
								M4.World.PerfWindow = 0
							end
							if ah.FOVChanger then
								local aD = _mc(_tn(ah.CameraFOV) or 80, 30, 120)
								if _ma(aB.FieldOfView - aD) > 0.05 then
									aB.FieldOfView = aD
								end
							end
							if M4.World.Freecam.Active and M4.World.Freecam.CFrame then
								aB.CameraType = Enum.CameraType.Scriptable
								if az and az:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
									local aD = az:GetMouseDelta()
									local aE = _mc(_tn(ah.FreecamSens) or 0.35, 0.05, 2) * 0.008
									M4.World.Freecam.Yaw -= aD.X * aE
									M4.World.Freecam.Pitch = _mc(M4.World.Freecam.Pitch - aD.Y * aE, -1.48, 1.48)
								end
								local aD = _CF.fromOrientation(M4.World.Freecam.Pitch, M4.World.Freecam.Yaw, 0)
								local aE = M4.Movement.PressedKeys
								local aF = _V3.zero
								if aE[Enum.KeyCode.W] then
									aF += aD.LookVector
								end
								if aE[Enum.KeyCode.S] then
									aF -= aD.LookVector
								end
								if aE[Enum.KeyCode.D] then
									aF += aD.RightVector
								end
								if aE[Enum.KeyCode.A] then
									aF -= aD.RightVector
								end
								if aE[Enum.KeyCode.E] or aE[Enum.KeyCode.Space] then
									aF += _vn(0, 1, 0)
								end
								if aE[Enum.KeyCode.Q] or aE[Enum.KeyCode.LeftControl] then
									aF -= _vn(0, 1, 0)
								end
								local aG = _mc(_tn(ah.FreecamSpeed) or 80, 10, 400)
								if aE[Enum.KeyCode.LeftShift] then
									aG = aG * 2
								end
								local aH = M4.World.Freecam.CFrame.Position
								if aF.Magnitude > 0 then
									aH = aH + aF.Unit * aG * aC
								end
								local aI = _cf(aH) * aD
								M4.World.Freecam.CFrame = aI
								aB.CFrame = aI
							end
						end
						function as.applyGraphicsOptimizer(aB)
							ah.GraphicsOptimizer = aB == _T
							local aC = M4.World.PotatoSaved
							local ws = ao.getWorkspace()
							if ah.GraphicsOptimizer then
								if ax then
									as.captureOrigLighting()
									ax.GlobalShadows = _F
									for _, aD in _ip(ax:GetChildren()) do
										if aD:IsA("PostEffect") then
											if aC.Effects[aD] == nil then
												aC.Effects[aD] = aD.Enabled
											end
											aD.Enabled = _F
										end
									end
								end
								if ws then
									local aD = ws:FindFirstChildOfClass("Terrain")
									if aD then
										_pc(function()
											aD.WaterWaveSize = 0
											aD.WaterWaveSpeed = 0
											aD.WaterReflectance = 0
										end)
									end
									for _, aE in _ip(ws:GetDescendants()) do
										if aE:IsA("BasePart") then
											if aC.Parts[aE] == nil then
												aC.Parts[aE] = {
													Material = aE.Material,
													Reflectance = aE.Reflectance,
													CastShadow = aE.CastShadow,
												}
											end
											aE.Material = Enum.Material.SmoothPlastic
											aE.Reflectance = 0
											aE.CastShadow = _F
										elseif
											aE:IsA("ParticleEmitter")
											or aE:IsA("Trail")
											or aE:IsA("Beam")
											or aE:IsA("Fire")
											or aE:IsA("Smoke")
											or aE:IsA("Sparkles")
										then
											if aC.Particles[aE] == nil then
												aC.Particles[aE] = aE.Enabled
											end
											aE.Enabled = _F
										end
									end
								end
								aC.Applied = _T
							elseif aC.Applied then
								if ax and M4.World.OrigLighting and not ah.FullBright then
									ax.GlobalShadows = M4.World.OrigLighting.GlobalShadows
								end
								for aD, aE in _pr(aC.Effects) do
									if aD and aD.Parent then
										_pc(function()
											aD.Enabled = aE
										end)
									end
								end
								for aD, aE in _pr(aC.Parts) do
									if aD and aD.Parent then
										_pc(function()
											aD.Material = aE.Material
											aD.Reflectance = aE.Reflectance
											aD.CastShadow = aE.CastShadow
										end)
									end
								end
								for pt, aD in _pr(aC.Particles) do
									if pt and pt.Parent then
										_pc(function()
											pt.Enabled = aD
										end)
									end
								end
								table.clear(aC.Effects)
								table.clear(aC.Parts)
								table.clear(aC.Particles)
								aC.Applied = _F
							end
						end
						function as.setHidePlayers(aB)
							ah.HidePlayers = aB == _T
							if not ah.HidePlayers then
								for aC, aD in _pr(M4.World.HiddenPlayersSaved) do
									if _tf(aC) == "Instance" and aC.Parent and aC:IsA("BasePart") then
										_pc(function()
											aC.LocalTransparencyModifier = aD
										end)
									end
								end
								table.clear(M4.World.HiddenPlayersSaved)
							end
						end
						function as.stepHidePlayers()
							if not ah.HidePlayers or not ao.Services.Players then
								return
							end
							local lp = ao.getLocalPlayer()
							for _, aB in _ip(ao.Services.Players:GetPlayers()) do
								if aB ~= lp and aB.Character then
									for _, aC in _ip(aB.Character:GetDescendants()) do
										if aC:IsA("BasePart") then
											if M4.World.HiddenPlayersSaved[aC] == nil then
												M4.World.HiddenPlayersSaved[aC] = aC.LocalTransparencyModifier
											end
											aC.LocalTransparencyModifier = 1
										end
									end
								end
							end
						end
						function as.restoreStreamerText()
							for aB, aC in _pr(M4.World.StreamerSaved) do
								if _tf(aB) == "Instance" and aB.Parent then
									_pc(function()
										aB.Text = aC
									end)
								end
							end
							table.clear(M4.World.StreamerSaved)
						end
						function as.setStreamerMode(aB)
							ah.StreamerMode = aB == _T
							if not ah.StreamerMode then
								as.restoreStreamerText()
							end
						end
						function as.stepStreamerMode()
							if not ah.StreamerMode then
								return
							end
							local lp = ao.getLocalPlayer()
							if not lp then
								return
							end
							local aB = lp.Name
							local aC = lp.DisplayName
							local aD = (aB:gsub("([%^%$%(%)%%%.%[%]%*%+%-%?])", "%%%1"))
							local aE = (aC ~= "" and (aC:gsub("([%^%$%(%)%%%.%[%]%*%+%-%?])", "%%%1")) or "")
							local pg = lp:FindFirstChildOfClass("PlayerGui")
							for _, aF in _ip({ pg, ao.Services.CoreGui }) do
								if aF then
									for _, aG in _ip(aF:GetDescendants()) do
										if aG:IsA("TextLabel") or aG:IsA("TextButton") then
											local aH = aG.Text
											if
												type(aH) == "string" and (
													_sfi(aH, aB, 1, _T) or (aC ~= "" and _sfi(aH, aC, 1, _T))
												)
											then
												if M4.World.StreamerSaved[aG] == nil then
													M4.World.StreamerSaved[aG] = aH
												end
												local aI = aH:gsub(aD, "ZeroUser")
												if aE ~= "" then
													aI = aI:gsub(aE, "ZeroUser")
												end
												aG.Text = aI
											end
										end
									end
								end
							end
						end
						function as.setDisable3DRendering(aB)
							ah.Disable3DRendering = aB == _T
							M4.World.Disabled3D = ah.Disable3DRendering
							if ay and type(ay.Set3dRenderingEnabled) == "function" then
								_pc(ay.Set3dRenderingEnabled, ay, not ah.Disable3DRendering)
							end
						end
						function as.setFPSCap(aB, aC)
							ah.FPSCapEnabled = aB == _T
							if aC ~= nil then
								ah.FPSCapValue = _mc(_tn(aC) or 144, 15, 360)
							end
							local aD = ao.resolveExec("setfpscap")
							if type(aD) == "function" then
								if ah.FPSCapEnabled then
									_pc(aD, ah.FPSCapValue)
								else
									_pc(aD, 60)
								end
							end
						end
						function as.getPerformanceSummary()
							local aB = 0
							if aA then
								local aC = aA:FindFirstChild("Network")
								local aD = aC and aC:FindFirstChild("ServerStatsItem")
								local aE = aD and aD:FindFirstChild("Data Ping")
								if aE and type(aE.GetValue) == "function" then
									local ok, aF = _pc(aE.GetValue, aE)
									if ok and type(aF) == "number" then
										aB = _mf(aF + 0.5)
									end
								end
							end
							local lp = ao.getLocalPlayer()
							if aB == 0 and lp and type(lp.GetNetworkPing) == "function" then
								local ok, aC = _pc(lp.GetNetworkPing, lp)
								if ok and type(aC) == "number" then
									aB = _mf(aC * 1000 + 0.5)
								end
							end
							M4.World.CurrentPing = aB
							local aC = aA and _mf(aA:GetTotalMemoryUsageMb() + 0.5) or 0
							local aD = ao.formatDuration(os.clock() - M4.StartClock)
							return _sf("FPS: %d | Ping: %d ms | Mem: %d MB | Up: %s", M4.World.CurrentFPS, aB, aC, aD)
						end
						function as.restoreAllVisuals()
							as.setFreecamEnabled(_F)
							as.setHidePlayers(_F)
							as.setStreamerMode(_F)
							as.setDisable3DRendering(_F)
							as.applyGraphicsOptimizer(_F)
							as.applyNoFog(_F)
							as.applyFullBright(_F)
							as.setForceTime(_F)
							as.setFOVEnabled(_F)
							as.setUnlockZoom(_F)
							as.setFPSCap(_F)
						end
					end
					do
						local ax = ao.Services.VirtualUser
						local ay = ao.Services.VirtualInputManager
						local az = ao.Services.GuiService
						local aA = ao.Services.HttpService
						local aB = ao.Services.Players
						local aC = ao.Services.ScriptContext
						local aD = ao.Services.TextChatService
						local aE = M4.GameFolder .. "/chat_logs.txt"
						function at.pulseIdleKeepAlive()
							M4.Utility.LastIdlePulseAt = os.clock()
							if ax then
								_pc(function()
									ax:CaptureController()
									ax:ClickButton2(_v2(0, 0))
								end)
							end
							if ay then
								_pc(function()
									ay:SendKeyEvent(_T, Enum.KeyCode.RightShift, _F, game)
									_tkw(0.02)
									ay:SendKeyEvent(_F, Enum.KeyCode.RightShift, _F, game)
								end)
							end
						end
						function at.setIdleKeepAlive(aF)
							ah.IdleKeepAlive = aF == _T
							local lp = ao.getLocalPlayer()
							if ah.IdleKeepAlive then
								if lp and lp.Idled and not M4.Utility.IdledConnBound then
									M4.Utility.IdledConnBound = _T
									ao.trackConn(
										"IdleKeepAlive",
										lp.Idled:Connect(function()
											if ah.IdleKeepAlive or ah.AntiAfk then
												at.pulseIdleKeepAlive()
											end
										end)
									)
								end
								at.pulseIdleKeepAlive()
							else
								ao.clearConn("IdleKeepAlive")
								M4.Utility.IdledConnBound = _F
							end
						end
						function at.stepIdleKeepAlive()
							if not ah.IdleKeepAlive then
								return
							end
							local aF = _mc(_tn(ah.IdleInterval) or 240, 20, 1200)
							if (os.clock() - M4.Utility.LastIdlePulseAt) >= aF then
								at.pulseIdleKeepAlive()
							end
						end
						function at.suppressErrorConnections()
							local aF = ao.resolveExec("getconnections")
							if type(aF) ~= "function" then
								return _F
							end
							if aC and aC.Error then
								local ok, aG = _pc(aF, aC.Error)
								if ok and type(aG) == "table" then
									for _, aH in _ip(aG) do
										_pc(function()
											if type(aH.Disable) == "function" then
												aH:Disable()
											end
										end)
									end
								end
							end
							return _T
						end
						function at.installAntiKick()
							if M4.Utility.AntiKickInstalled then
								return _T
							end
							local aF = ao.resolveExec("hookmetamethod")
							local aG = ao.resolveExec("newcclosure")
							local aH = ao.resolveExec("getnamecallmethod")
							local aI = ao.resolveExec("checkcaller")
							if type(aF) ~= "function" or type(aG) ~= "function" or type(aH) ~= "function" then
								ao.notify("Anti Kick", "Your executor can't block kicks", 3, "Warning")
								return _F
							end
							local lp = ao.getLocalPlayer()
							local aJ = nil
							local ok, aK = _pc(
								aF,
								game,
								"__namecall",
								aG(function(self, ...)
									if ah.AntiKick and self == lp then
										local aL = type(aI) == "function" and aI()
										if not aL then
											local aM = _ts(aH()):lower()
											if aM == "kick" then
												M4.Utility.BlockedKicks += 1
												task.defer(function()
													ao.notify(
														"Anti Kick",
														"Blocked a kick (" .. _ts(M4.Utility.BlockedKicks) .. ")",
														3,
														"Success"
													)
												end)
												return nil
											end
										end
									end
									return aJ(self, ...)
								end)
							)
							if ok then
								aJ = aK
								M4.Utility.OrigNamecall = aK
								M4.Utility.AntiKickInstalled = _T
								return _T
							end
							return _F
						end
						function at.bindAutoRejoinHooks()
							if M4.Utility.AutoRejoinBound then
								return
							end
							if not az or not az.ErrorMessageChanged then
								return
							end
							M4.Utility.AutoRejoinBound = _T
							ao.trackConn(
								"AutoRejoinErr",
								az.ErrorMessageChanged:Connect(function()
									if M4.Utility.RejoinTriggered then
										return
									end
									local aF, aG = _pc(function()
										return az:GetErrorCode()
									end)
									local aH, aI = _pc(function()
										return az:GetErrorMessage()
									end)
									local aJ = aH and _ts(aI or "") or "Disconnected"
									if aJ == "" then
										aJ = "Kicked (no reason given)"
									end
									if ah.WebhookEnabled and ah.WebhookKickAlert then
										au.send(
											"Kick / Disconnect Detected",
											aJ,
											0xFF4B4B,
											{
												{ name = "Error Code", value = aF and _ts(aG) or "Unknown", inline = _T },
												{ name = "Server", value = _ts(game.JobId), inline = _T },
											},
											_T
										)
									end
									if not ah.AutoRejoin then
										return
									end
									M4.Utility.RejoinTriggered = _T
									if ah.SaveRejoinSpot then
										aq.saveRejoinSpot()
									end
									if ah.QueueOnTeleport then
										av.setupQueueOnTeleport()
									end
									_tkd(1.2, function()
										local tp = ao.Services.TeleportService
										local lp = ao.getLocalPlayer()
										if tp and lp then
											local aK = _pc(tp.TeleportToPlaceInstance, tp, game.PlaceId, game.JobId, lp)
											if not aK then
												_pc(tp.Teleport, tp, game.PlaceId, lp)
											end
										end
									end)
								end)
							)
						end
						function at.getStatsTargetList()
							local aF = {}
							local lp = ao.getLocalPlayer()
							if lp then
								_tin(aF, lp.Name)
							end
							if aB then
								for _, aG in _ip(aB:GetPlayers()) do
									if aG ~= lp then
										_tin(aF, aG.Name)
									end
								end
							end
							return aF
						end
						function at.inspectPlayerStats(aF)
							local aG = ao.trim(aF or ah.StatsTarget)
							local aH = nil
							if aB then
								if aG == "" then
									aH = ao.getLocalPlayer()
								else
									for _, p in _ip(aB:GetPlayers()) do
										if _slw(p.Name) == _slw(aG) or _slw(p.DisplayName) == _slw(aG) then
											aH = p
											break
										end
									end
								end
							end
							if not aH then
								if M4.Labels.StatsSummary and M4.Labels.StatsSummary.SetText then
									_pc(function()
										M4.Labels.StatsSummary:SetText("Stats: player not found")
									end)
								end
								return "player not found"
							end
							local aI = ao.getHumanoid(aH)
							local aJ = aI and _sf(
								"HP %d/%d | WS %d",
								_mf(aI.Health),
								_mf(aI.MaxHealth),
								_mf(aI.WalkSpeed)
							) or "HP -/-"
							local aK = ao.getCoinStatsSnapshot(aH)
							local aL = { aH.DisplayName, aJ }
							if aK.Cash ~= nil then
								_tin(aL, "Cash " .. ao.formatCommas(aK.Cash))
							end
							if aK.Coins ~= nil then
								_tin(aL, "Coins " .. ao.formatCommas(aK.Coins))
							end
							if aK.Streak ~= nil then
								_tin(aL, "Streak " .. _ts(aK.Streak))
							end
							if aK.DoubleThrow then
								_tin(aL, "2xThrow")
							end
							if aK.MoreLuck or aK.InsaneLuck then
								_tin(aL, "Luck+")
							end
							local aM = _tcc(aL, " | ")
							if M4.Labels.StatsSummary and M4.Labels.StatsSummary.SetText then
								_pc(function()
									M4.Labels.StatsSummary:SetText(aM)
								end)
							end
							return aM
						end
						function at.appendChatLine(aF, aG)
							local aH = os.date("%H:%M:%S")
							local aI = _sf("[%s] %s: %s", _ts(aH), _ts(aF), _ts(aG))
							_tin(M4.Utility.ChatLines, aI)
							if #M4.Utility.ChatLines > 120 then
								_trm(M4.Utility.ChatLines, 1)
							end
							if M4.Utility.ChatScroll and M4.Utility.ChatScroll.Parent then
								local aJ = _iw("TextLabel")
								aJ.Size = _un(1, -8, 0, 18)
								aJ.AutomaticSize = Enum.AutomaticSize.Y
								aJ.BackgroundTransparency = 1
								aJ.TextWrapped = _T
								aJ.TextXAlignment = Enum.TextXAlignment.Left
								aJ.Font = Enum.Font.Code
								aJ.TextSize = 12
								aJ.TextColor3 = _cr(225, 232, 242)
								aJ.Text = aI
								aJ.Parent = M4.Utility.ChatScroll
								_pc(function()
									M4.Utility.ChatScroll.CanvasPosition = _v2(0, 999999)
								end)
							end
						end
						function at.bindChatListener(aF)
							if not aF or _tf(aF) ~= "Instance" or M4.Utility.ChatHookedPlayers[aF] then
								return
							end
							M4.Utility.ChatHookedPlayers[aF] = _T
							if aF.Chatted then
								_pc(function()
									local aG = aF.Chatted:Connect(function(aH)
										at.appendChatLine(aF.DisplayName or aF.Name, aH)
									end)
									ao.trackConn("Chat_" .. _ts(aF.UserId), aG)
								end)
							end
						end
						function at.bindTextChatService()
							if aD and aD.MessageReceived then
								ao.trackConn(
									"TextChatRecv",
									aD.MessageReceived:Connect(function(aF)
										if not aF or not aF.TextSource then
											return
										end
										local aG = aF.TextSource.Name or "Player"
										at.appendChatLine(aG, aF.Text or "")
									end)
								)
							end
						end
						function at.destroyChatGui()
							if M4.Utility.ChatGui then
								_pc(function()
									M4.Utility.ChatGui:Destroy()
								end)
								M4.Utility.ChatGui = nil
								M4.Utility.ChatMain = nil
								M4.Utility.ChatScroll = nil
							end
						end
						function at.setChatLoggerGui(aF)
							ah.ChatLogger = aF == _T
							if not ah.ChatLogger then
								at.destroyChatGui()
								return
							end
							if M4.Utility.ChatGui and M4.Utility.ChatGui.Parent then
								M4.Utility.ChatGui.Enabled = _T
								return
							end
							local aG = ao.getGuiContainer()
							if not aG then
								return
							end
							local aH = _iw("ScreenGui")
							aH.Name = "KatalystHub_ChatLogger"
							aH.ResetOnSpawn = _F
							aH.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
							aH.Parent = aG
							local aI = _iw("Frame")
							aI.Size = _uo(390, 220)
							aI.Position = _un(0, 24, 1, -250)
							aI.BackgroundColor3 = _cr(20, 22, 28)
							aI.BorderSizePixel = 0
							aI.Parent = aH
							local aJ = _iw("UICorner")
							aJ.CornerRadius = UDim.new(0, 8)
							aJ.Parent = aI
							local aK = _iw("TextLabel")
							aK.Size = _un(1, 0, 0, 28)
							aK.BackgroundColor3 = _cr(28, 31, 40)
							aK.BorderSizePixel = 0
							aK.Font = Enum.Font.GothamBold
							aK.TextSize = 13
							aK.TextColor3 = _cr(240, 244, 250)
							aK.Text = "  Katalyst — Chat Logger"
							aK.TextXAlignment = Enum.TextXAlignment.Left
							aK.Parent = aI
							local aL = _iw("ScrollingFrame")
							aL.Size = _un(1, -12, 1, -36)
							aL.Position = _uo(6, 32)
							aL.BackgroundTransparency = 1
							aL.ScrollBarThickness = 4
							aL.AutomaticCanvasSize = Enum.AutomaticSize.Y
							aL.CanvasSize = _un(0, 0, 0, 0)
							aL.Parent = aI
							local aM = _iw("UIListLayout")
							aM.Padding = UDim.new(0, 2)
							aM.SortOrder = Enum.SortOrder.LayoutOrder
							aM.Parent = aL
							M4.Utility.ChatGui = aH
							M4.Utility.ChatMain = aI
							M4.Utility.ChatScroll = aL
							for _, aN in _ip(M4.Utility.ChatLines) do
								local aO = _iw("TextLabel")
								aO.Size = _un(1, -8, 0, 18)
								aO.AutomaticSize = Enum.AutomaticSize.Y
								aO.BackgroundTransparency = 1
								aO.TextWrapped = _T
								aO.TextXAlignment = Enum.TextXAlignment.Left
								aO.Font = Enum.Font.Code
								aO.TextSize = 12
								aO.TextColor3 = _cr(225, 232, 242)
								aO.Text = aN
								aO.Parent = aL
							end
						end
						function at.saveChatLogs()
							if #M4.Utility.ChatLines == 0 then
								ao.notify("Chat Logger", "No chat lines recorded yet", 2, "Info")
								return _F
							end
							local ok = ao.safeWriteFile(aE, _tcc(M4.Utility.ChatLines, "\n"))
							ao.notify(
								"Chat Logger",
								ok and ("Saved " .. _ts(#M4.Utility.ChatLines) .. " lines to " .. aE)
									or "Executor cannot write files",
								3,
								ok and "Success" or "Error"
							)
							return ok
						end
						function au.isValidUrl(aF)
							local s = ao.trim(aF)
							if s == "" then
								return _F
							end
							return _smt(s, "^https://[%w%.%-]*discord%.com/api/webhooks/%d+/[%w%-%_]+") ~= nil
						end
						function au.send(aF, aG, aH, aI, aJ)
							if not aJ and not ah.WebhookEnabled then
								return _F, "Webhook disabled"
							end
							local aK = ao.trim(ah.WebhookURL)
							if not au.isValidUrl(aK) then
								return _F, "Invalid Discord webhook URL"
							end
							local aL = os.clock()
							if not aJ and (aL - M4.Webhook.LastSentAt) < 4 then
								return _F, "Cooldown active"
							end
							local aM = ao.getHttpRequestFn()
							if not aM then
								return _F, "Your executor has no HTTP support."
							end
							if not aA then
								return _F, "HttpService unavailable"
							end
							local lp = ao.getLocalPlayer()
							local aN =
								{
									username = "Katalyst • Throw a Coin",
									embeds = {
										{
											title = _ts(aF or "Katalyst Notification"),
											description = _ts(aG or ""),
											color = _tn(aH) or 0x00D2FF,
											fields = type(aI) == "table" and aI or {},
											footer = {
												text = _sf("%s | Place %d", lp and lp.Name or "Player", game.PlaceId),
											},
											timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"),
										},
									},
								}
							local aO, aP = _pc(aA.JSONEncode, aA, aN)
							if not aO or type(aP) ~= "string" then
								return _F, "JSONEncode failed"
							end
							M4.Webhook.LastSentAt = aL
							local aQ, aR = _pc(
								aM,
								{ Url = aK, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = aP }
							)
							if
								aQ
								and type(aR) == "table"
								and (aR.StatusCode == nil or (aR.StatusCode >= 200 and aR.StatusCode < 300))
							then
								return _T, nil
							end
							return _F, (type(aR) == "table" and _ts(aR.StatusCode)) or "Request failed"
						end
						function au.stepWatchers()
							if not ah.WebhookEnabled or not ah.WebhookPeriodicStats then
								return
							end
							local aF = _mc(_tn(ah.WebhookInterval) or 180, 30, 1800)
							local aG = os.clock()
							if (aG - M4.Webhook.LastPeriodicAt) < aF then
								return
							end
							M4.Webhook.LastPeriodicAt = aG
							local aH = ao.getCoinStatsSnapshot()
							au.send(
								"Periodic Throw a Coin Report",
								"Automated status update from Katalyst.",
								0xFFD147,
								{
									{ name = "Selected Coin", value = _ts(ah.SelectedThrowCoin or "Basic Coin"), inline = _T },
									{ name = "Streak", value = _ts(aH.Streak or 0), inline = _T },
									{ name = "Cash / Coins", value = ao.formatCommas(aH.Cash or aH.Coins or 0), inline = _T },
									{ name = "Server", value = av.getServerInfoSummary(), inline = _F },
								},
								_T
							)
						end
					end
					do
						local ax = ao.Services.HttpService
						local ay = ao.Services.TeleportService
						local az = ao.Services.Players
						local aA = M4.GameFolder .. "/recent_servers.json"
						function av.loadRecentServers()
							local aB = ao.safeReadFile(aA)
							if aB and ax then
								local ok, aC = _pc(ax.JSONDecode, ax, aB)
								if ok and type(aC) == "table" then
									M4.Server.RecentServers = aC
								end
							end
						end
						function av.saveRecentServers()
							if not ax then
								return
							end
							local ok, aB = _pc(ax.JSONEncode, ax, M4.Server.RecentServers)
							if ok and type(aB) == "string" then
								ao.safeWriteFile(aA, aB)
							end
						end
						function av.recordCurrentServer()
							if type(game.JobId) ~= "string" or game.JobId == "" then
								return
							end
							av.loadRecentServers()
							local aB = az and #az:GetPlayers() or 1
							local aC = az and az.MaxPlayers or 100
							local aD =
								{ { id = game.JobId, placeId = game.PlaceId, playing = aB, maxPlayers = aC, at = os.time() } }
							for _, aE in _ip(M4.Server.RecentServers) do
								if type(aE) == "table" and aE.id ~= game.JobId and #aD < 15 then
									_tin(aD, aE)
								end
							end
							M4.Server.RecentServers = aD
							av.saveRecentServers()
						end
						function av.getRecentServerLabels()
							local aB = {}
							table.clear(M4.Server.RecentMap)
							for aC, aD in _ip(M4.Server.RecentServers) do
								if type(aD) == "table" and type(aD.id) == "string" and aD.id ~= game.JobId then
									local aE = ao.formatDuration(_mx(0, os.time() - (_tn(aD.at) or os.time())))
									local aF = _sf(
										"#%d  %d/%d players  (%s ago)",
										aC,
										_tn(aD.playing) or 0,
										_tn(aD.maxPlayers) or 100,
										aE
									)
									_tin(aB, aF)
									M4.Server.RecentMap[aF] = aD
								end
							end
							if #aB == 0 then
								aB = { "-- No Recent Servers --" }
							end
							M4.Server.RecentLabels = aB
							return aB
						end
						function av.setupQueueOnTeleport(aB)
							local aC = ao.resolveExec("queue_on_teleport") or ao.resolveExec("queueonteleport")
							if type(aC) ~= "function" then
								local aD = ao.resolveExec("syn")
								if type(aD) == "table" and type(aD.queue_on_teleport) == "function" then
									aC = aD.queue_on_teleport
								end
							end
							if type(aC) ~= "function" then
								return _F
							end
							local aD = type(aB) == "string" and aB or "-- KatalystHub Throw_a_Coin rejoin marker"
							local ok = _pc(aC, aD)
							return ok
						end
						function av.fetchPublicServers(aB, aC)
							local aD = (_ts(aB or "Asc") == "Desc") and "Desc" or "Asc"
							local aE = _mc(_tn(aC) or 2, 1, 5)
							local aF = ""
							local aG = {}
							local aH = {}
							table.clear(M4.Server.PublicMap)
							for _ = 1, aE do
								local aI = _sf(
									"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100%s",
									game.PlaceId,
									aD,
									aF ~= "" and ("&cursor=" .. aF) or ""
								)
								local ok, aJ = ao.httpGetSafe(aI)
								if not ok or type(aJ) ~= "string" or not ax then
									break
								end
								local aK, aL = _pc(ax.JSONDecode, ax, aJ)
								if not aK or type(aL) ~= "table" or type(aL.data) ~= "table" then
									break
								end
								for _, aM in _ip(aL.data) do
									if type(aM) == "table" and type(aM.id) == "string" and aM.id ~= game.JobId then
										local aN = _tn(aM.playing) or 0
										local aO = _tn(aM.maxPlayers) or 100
										if aN < aO then
											_tin(aG, aM)
										end
									end
								end
								if type(aL.nextPageCursor) == "string" and aL.nextPageCursor ~= "" then
									aF = aL.nextPageCursor
								else
									break
								end
							end
							for aI, aJ in _ip(aG) do
								local aK = aJ.ping and (_ts(_mf(_tn(aJ.ping) or 0)) .. "ms") or "?ms"
								local aL = _sf(
									"#%d  %d/%d players  %s",
									aI,
									_tn(aJ.playing) or 0,
									_tn(aJ.maxPlayers) or 100,
									aK
								)
								_tin(aH, aL)
								M4.Server.PublicMap[aL] = aJ
							end
							if #aH == 0 then
								aH = { "-- No Servers Found --" }
							end
							M4.Server.PublicServers = aG
							M4.Server.PublicLabels = aH
							return aH, aG
						end
						function av.pickBestServer(aB)
							local aC = _ts(aB or ah.HopTo or "Random")
							local aD = (aC == "Fullest") and "Desc" or "Asc"
							local _, aE = av.fetchPublicServers(aD, 2)
							local aF = _tn(ah.ServerMinPlayers) or 0
							local aG = _tn(ah.ServerMaxPlayers) or 100
							local aH = {}
							for _, aI in _ip(aE) do
								local aJ = _tn(aI.playing) or 0
								local aK = _tn(aI.maxPlayers) or 100
								if aJ >= aF and aJ <= aG and aJ < aK and not M4.Server.Visited[aI.id] then
									_tin(aH, aI)
								end
							end
							if #aH == 0 then
								aH = aE
							end
							if #aH == 0 then
								return nil
							end
							if aC == "Smallest" then
								table.sort(aH, function(a, b)
									return (_tn(a.playing) or 0) < (_tn(b.playing) or 0)
								end)
								return aH[1]
							elseif aC == "Fullest" then
								table.sort(aH, function(a, b)
									return (_tn(a.playing) or 0) > (_tn(b.playing) or 0)
								end)
								return aH[1]
							elseif aC == "Lowest Ping" then
								table.sort(aH, function(a, b)
									return (_tn(a.ping) or 9999) < (_tn(b.ping) or 9999)
								end)
								return aH[1]
							end
							return aH[math.random(1, #aH)]
						end
						function av.teleportToInstance(aB, aC)
							local lp = ao.getLocalPlayer()
							if not ay or not lp then
								ao.notify("Server", "TeleportService unavailable", 2.5, "Error")
								return _F
							end
							if ah.SaveRejoinSpot then
								aq.saveRejoinSpot()
							end
							if ah.QueueOnTeleport then
								av.setupQueueOnTeleport()
							end
							M4.Server.Visited[_ts(aC)] = _T
							local ok = _pc(ay.TeleportToPlaceInstance, ay, _tn(aB) or game.PlaceId, _ts(aC), lp)
							if not ok then
								ao.notify("Server", "Couldn't join that server", 3, "Error")
							end
							return ok
						end
						function av.hopServer(aB)
							if M4.Server.HopBusy then
								return _F
							end
							M4.Server.HopBusy = _T
							ao.notify(
								"Server Hop",
								"Finding server (" .. _ts(aB or ah.HopTo or "Random") .. ")...",
								2.5,
								"Info"
							)
							_tks(function()
								local aC = av.pickBestServer(aB)
								M4.Server.HopBusy = _F
								if aC and aC.id then
									ao.notify(
										"Server Hop",
										_sf("Hopping to a server with %d players", _tn(aC.playing) or 0),
										3,
										"Success"
									)
									av.teleportToInstance(game.PlaceId, aC.id)
								else
									ao.notify("Server Hop", "No other server found", 3, "Warning")
								end
							end)
							return _T
						end
						function av.rejoinSameSpot()
							aq.saveRejoinSpot()
							ao.notify("Rejoin", "Rejoining same spot...", 3, "Info")
							return av.teleportToInstance(game.PlaceId, game.JobId)
						end
						function av.joinFromText(aB)
							local aC = ao.trim(aB)
							if aC == "" then
								ao.notify("Join Server", "Paste a server link or JobId first", 2.5, "Warning")
								return _F
							end
							local aD, aE = _smt(aC, "placeId=(%d+)[^%w%-]*gameInstanceId=([%w%-]+)")
							if aD and aE then
								return av.teleportToInstance(_tn(aD), aE)
							end
							local aF, aG = _smt(aC, "(%d+)/([%w%-]+)")
							if aF and aG then
								return av.teleportToInstance(_tn(aF), aG)
							end
							if _smt(aC, "^[%x%-]+$") and #aC >= 16 then
								return av.teleportToInstance(game.PlaceId, aC)
							end
							ao.notify("Join Server", "That isn't a server link", 3, "Error")
							return _F
						end
						function av.copyJobId()
							local aB = _ts(game.JobId or "")
							local ok = ao.safeClipboard(aB)
							ao.notify("Server", (ok and "Copied JobId: " or "JobId: ") .. aB, 3, "Info")
							return aB
						end
						function av.copyServerLink()
							local aB = _sf(
								"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
								game.PlaceId,
								_ts(game.JobId or "")
							)
							local ok = ao.safeClipboard(aB)
							ao.notify("Server", ok and "Server link copied" or aB, 3, "Info")
							return aB
						end
						function av.getServerInfoSummary()
							local aB = az and #az:GetPlayers() or 0
							local aC = az and az.MaxPlayers or 0
							local aD = _ts(game.JobId or ""):sub(1, 10)
							return _sf(
								"Place %d | Job %s... | %d/%d players | Up %s",
								game.PlaceId,
								aD,
								aB,
								aC,
								ao.formatDuration(os.clock() - M4.StartClock)
							)
						end
						function av.setHopTimer(aB, aC)
							ah.HopTimerEnabled = aB == _T
							if aC ~= nil then
								ah.HopTimerMinutes = _mc(_tn(aC) or 30, 1, 240)
							end
							if ah.HopTimerEnabled then
								M4.Server.HopTimerRemaining = ah.HopTimerMinutes * 60
							else
								M4.Server.HopTimerRemaining = 0
								if M4.Labels.HopTimer and M4.Labels.HopTimer.SetText then
									_pc(function()
										M4.Labels.HopTimer:SetText("Timer is off")
									end)
								end
							end
						end
						function av.stepHopTimer(dt)
							if not ah.HopTimerEnabled then
								return
							end
							M4.Server.HopTimerRemaining = _mx(0, M4.Server.HopTimerRemaining - (_tn(dt) or 1))
							local aB = _mf(M4.Server.HopTimerRemaining)
							local aC = _mf(aB / 60)
							local aD = aB % 60
							if M4.Labels.HopTimer and M4.Labels.HopTimer.SetText then
								_pc(function()
									M4.Labels.HopTimer:SetText(_sf("Hopping in %d:%02d", aC, aD))
								end)
							end
							if aB <= 0 then
								ah.HopTimerEnabled = _F
								ao.notify("Server Hop Timer", "Time's up, hopping servers", 3, "Info")
								av.hopServer(ah.HopTo)
							end
						end
					end
					do
						local ax = ao.Services.Players
						local ay = ao.Services.UserInputService
						local function az(aA, aB, aC)
							if aA and type(aA.AddToggle) == "function" and ao.isControlMissing(aB) then
								return aA:AddToggle(aB, aC)
							end
							return nil
						end
						local function aA(aB, aC, aD)
							if aB and type(aB.AddSlider) == "function" and ao.isControlMissing(aC) then
								return aB:AddSlider(aC, aD)
							end
							return nil
						end
						local function aB(aC, aD, aE)
							if aC and type(aC.AddDropdown) == "function" and ao.isControlMissing(aD) then
								return aC:AddDropdown(aD, aE)
							end
							return nil
						end
						local function aC(aD, aE, aF)
							if aD and type(aD.AddInput) == "function" and ao.isControlMissing(aE) then
								return aD:AddInput(aE, aF)
							end
							return nil
						end
						local function aD(aE, aF, aG)
							if aE and type(aE.AddColorPicker) == "function" and ao.isControlMissing(aF) then
								return aE:AddColorPicker(aF, aG)
							end
							return nil
						end
						local function aE(aF, aG, aH)
							if aF and type(aF.AddButton) == "function" and ao.canAddButton(aG) then
								local fn = aH.Callback or aH.Func
								aH.Callback = fn
								aH.Func = fn
								return aF:AddButton(aH)
							end
							return nil
						end
						aq.discoverWorldLocations()
						aq.loadWaypointsFromDisk()
						av.recordCurrentServer()
						av.getRecentServerLabels()
						if am and type(am.AddGroupbox) == "function" then
							local aF = am:AddGroupbox("Movement & Flight", "footprints")
							az(aF, "WalkSpeedToggle", {
								Text = "Custom WalkSpeed",
								Default = _F,
								Callback = function(v)
									ap.setWalkSpeedEnabled(v, ah.WalkSpeed)
								end,
							})
							aA(aF, "WalkSpeedValue", {
								Text = "WalkSpeed",
								Default = ah.WalkSpeed or 32,
								Min = 16,
								Max = 500,
								Rounding = 0,
								Callback = function(v)
									ah.WalkSpeed = _tn(v) or 32
									if ah.WalkSpeedEnabled then
										ap.setWalkSpeedEnabled(_T, ah.WalkSpeed)
									end
								end,
							})
							az(aF, "FlyEnabled", {
								Text = "Fly",
								Description = "Camera-relative flight (WASD + Space/Ctrl)",
								Default = _F,
								Callback = function(v)
									ap.setFlyEnabled(v)
								end,
							})
							aA(aF, "FlySpeed", {
								Text = "Fly Speed",
								Default = ah.FlySpeed or 64,
								Min = 16,
								Max = 300,
								Rounding = 0,
								Callback = function(v)
									ah.FlySpeed = _tn(v) or 64
								end,
							})
							az(aF, "JumpPowerEnabled", {
								Text = "Custom JumpPower",
								Default = _F,
								Callback = function(v)
									ap.setJumpPowerEnabled(v, ah.JumpPowerValue)
								end,
							})
							aA(aF, "JumpPowerValue", {
								Text = "JumpPower",
								Default = ah.JumpPowerValue or 75,
								Min = 50,
								Max = 300,
								Rounding = 0,
								Callback = function(v)
									ah.JumpPowerValue = _tn(v) or 75
									if ah.JumpPowerEnabled then
										ap.setJumpPowerEnabled(_T, ah.JumpPowerValue)
									end
								end,
							})
							az(aF, "InfiniteJump", {
								Text = "Infinite Jump",
								Default = _F,
								Callback = function(v)
									ap.setInfiniteJumpEnabled(v)
								end,
							})
							az(aF, "NoclipEnabled", {
								Text = "Noclip",
								Default = _F,
								Callback = function(v)
									ap.setNoclipEnabled(v)
								end,
							})
							az(aF, "AirWalkEnabled", {
								Text = "AirWalk Platform",
								Description = "Spawns an invisible platform beneath your feet",
								Default = _F,
								Callback = function(v)
									ap.setAirWalkEnabled(v)
								end,
							})
							az(aF, "ClickTeleport", {
								Text = "Ctrl + Click Teleport",
								Default = _F,
								Callback = function(v)
									ah.ClickTeleport = v == _T
								end,
							})
							local aG = am:AddGroupbox("Character & Avatar Mods", "user-cog")
							az(aG, "FreezeChar", {
								Text = "Freeze Character",
								Default = _F,
								Callback = function(v)
									ap.setFreezeEnabled(v)
								end,
							})
							az(aG, "SpinChar", {
								Text = "Spin Character",
								Default = _F,
								Callback = function(v)
									ap.setSpinEnabled(v, ah.SpinSpeed)
								end,
							})
							aA(aG, "SpinSpeed", {
								Text = "Spin Speed",
								Default = ah.SpinSpeed or 12,
								Min = 1,
								Max = 60,
								Rounding = 0,
								Callback = function(v)
									ah.SpinSpeed = _tn(v) or 12
								end,
							})
							az(aG, "SitChar", {
								Text = "Force Sit",
								Default = _F,
								Callback = function(v)
									ap.setSitEnabled(v)
								end,
							})
							az(aG, "RagdollChar", {
								Text = "Ragdoll (PlatformStand)",
								Default = _F,
								Callback = function(v)
									ap.setRagdollEnabled(v)
								end,
							})
							az(aG, "InvisibleChar", {
								Text = "Invisible (Client)",
								Default = _F,
								Callback = function(v)
									local ok, aH = ap.applyInvisibleCharacter(v)
									if not ok and aH then
										ao.notify("Character", aH, 2, "Warning")
									end
								end,
							})
							az(aG, "BigHeadChar", {
								Text = "Big Head",
								Default = _F,
								Callback = function(v)
									local ok, aH = ap.applyBigHead(v)
									if not ok and aH then
										ao.notify("Character", aH, 2, "Warning")
									end
								end,
							})
							aA(aG, "AvatarScale", {
								Text = "Avatar Scale",
								Default = ah.AvatarScale or 1.0,
								Min = 0.3,
								Max = 5.0,
								Rounding = 1,
								Callback = function(v)
									ap.applyCharScale(v)
								end,
							})
							aC(aG, "HeadTagText", {
								Text = "Head Tag Text",
								Default = "",
								Placeholder = "Tag text over head",
								Callback = function(v)
									ap.setHeadTag(v)
								end,
							})
							aE(aG, "FlingSelfBtn", {
								Text = "Fling Self",
								Callback = function()
									ap.flingSelf()
								end,
							})
							aE(aG, "LaunchSelfBtn", {
								Text = "Launch Skyward",
								Callback = function()
									ap.launchSelf()
								end,
							})
							aE(aG, "ResetCharBtn", {
								Text = "Reset Character",
								Callback = function()
									ap.resetCharacter()
								end,
							})
							local aH = am:AddGroupbox("World & Player Teleports", "map")
							aB(aH, "WorldLocationSelect", {
								Text = "World Location",
								Values = #M4.Travel.WorldNames > 0 and M4.Travel.WorldNames or { "Coin Throw Pad" },
								Default = "Coin Throw Pad",
								Callback = function(v)
									ah.WorldLocationSelect = _ts(v or "Coin Throw Pad")
								end,
							})
							aA(aH, "GlideSpeed", {
								Text = "Glide Speed",
								Default = ah.GlideSpeed or 120,
								Min = 30,
								Max = 400,
								Rounding = 0,
								Callback = function(v)
									ah.GlideSpeed = _tn(v) or 120
								end,
							})
							aE(aH, "TpLocationBtn", {
								Text = "Teleport to Location",
								Callback = function()
									aq.teleportToLocation(ah.WorldLocationSelect, _F)
								end,
							})
							aE(aH, "GlideLocationBtn", {
								Text = "Glide to Location",
								Callback = function()
									aq.teleportToLocation(ah.WorldLocationSelect, _T)
								end,
							})
							aE(aH, "TpThrowPadBtn", {
								Text = "Reset to Throw Pad",
								Callback = function()
									aq.resetPosition()
								end,
							})
							aE(aH, "RefreshLocsBtn", {
								Text = "Refresh Locations",
								Callback = function()
									local aI = aq.discoverWorldLocations()
									if
										ae
										and ae.Options
										and ae.Options.WorldLocationSelect
										and ae.Options.WorldLocationSelect.SetValues
									then
										ae.Options.WorldLocationSelect:SetValues(aI)
									end
									ao.notify("Locations", "Found " .. _ts(#aI) .. " locations", 2, "Info")
								end,
							})
							if type(aH.AddDivider) == "function" then
								aH:AddDivider()
							end
							aC(aH, "WaypointNameInput", {
								Text = "Waypoint Name",
								Default = "",
								Placeholder = "e.g. Secret Spot",
								Callback = function(v)
									ah.WaypointNameInput = _ts(v or "")
								end,
							})
							aB(aH, "WaypointSelect", {
								Text = "Saved Waypoints",
								Values = #M4.Travel.WaypointNames > 0 and M4.Travel.WaypointNames or { "-- None --" },
								Default = M4.Travel.WaypointNames[1] or "-- None --",
								Callback = function(v)
									ah.WaypointSelect = _ts(v or "")
								end,
							})
							aE(aH, "SaveWaypointBtn", {
								Text = "Save Current Waypoint",
								Callback = function()
									aq.saveWaypoint(ah.WaypointNameInput)
								end,
							})
							aE(aH, "TpWaypointBtn", {
								Text = "Teleport to Waypoint",
								Callback = function()
									aq.teleportToWaypoint(ah.WaypointSelect, _F)
								end,
							})
							aE(aH, "DeleteWaypointBtn", {
								Text = "Delete Waypoint",
								Callback = function()
									aq.deleteWaypoint(ah.WaypointSelect)
								end,
							})
							if type(aH.AddDivider) == "function" then
								aH:AddDivider()
							end
							aB(aH, "TargetPlayerSelect", {
								Text = "Target Player",
								Values = aq.getPlayerNames(),
								Default = aq.getPlayerNames()[1],
								Callback = function(v)
									ah.TargetPlayerSelect = _ts(v or "")
									if ah.PlayerSpectateEnabled then
										aq.setSpectate(_T, ah.TargetPlayerSelect)
									end
								end,
							})
							aE(aH, "TpPlayerBtn", {
								Text = "Teleport to Player",
								Callback = function()
									aq.teleportToPlayer(ah.TargetPlayerSelect, _F)
								end,
							})
							aE(aH, "GlidePlayerBtn", {
								Text = "Glide to Player",
								Callback = function()
									aq.teleportToPlayer(ah.TargetPlayerSelect, _T)
								end,
							})
							az(aH, "PlayerAttachEnabled", {
								Text = "Attach to Player",
								Default = _F,
								Callback = function(v)
									aq.setAttachEnabled(v, ah.TargetPlayerSelect)
								end,
							})
							az(aH, "PlayerSpectateEnabled", {
								Text = "Spectate Player",
								Default = _F,
								Callback = function(v)
									aq.setSpectate(v, ah.TargetPlayerSelect)
								end,
							})
							az(aH, "VoidRecoveryEnabled", {
								Text = "Void Anti-Fall Recovery",
								Default = _T,
								Callback = function(v)
									ah.VoidRecoveryEnabled = v == _T
								end,
							})
							aE(aH, "CopyPosBtn", {
								Text = "Copy Current Position",
								Callback = function()
									aq.copyCurrentPosition()
								end,
							})
							aE(aH, "ReturnLastPosBtn", {
								Text = "Return to Last Position",
								Callback = function()
									aq.returnLastPosition()
								end,
							})
							local aI = am:AddGroupbox("ESP & Overlays", "eye")
							az(aI, "PlayerESPEnabled", {
								Text = "Player ESP",
								Default = _F,
								Callback = function(v)
									ah.PlayerESPEnabled = v == _T
									if not ah.PlayerESPEnabled then
										ar.clearBucket("Players")
									end
								end,
							})
							aD(aI, "PlayerESPColor", {
								Text = "Player ESP Color",
								Default = ah.PlayerESPColor,
								Callback = function(c)
									ah.PlayerESPColor = c
								end,
							})
							az(aI, "CoinESPEnabled", {
								Text = "Coin / Drop ESP",
								Default = _F,
								Callback = function(v)
									ah.CoinESPEnabled = v == _T
									if not ah.CoinESPEnabled then
										ar.clearBucket("Coins")
									end
								end,
							})
							aD(aI, "CoinESPColor", {
								Text = "Coin ESP Color",
								Default = ah.CoinESPColor,
								Callback = function(c)
									ah.CoinESPColor = c
								end,
							})
							az(aI, "WorldESPEnabled", {
								Text = "Prompts / Stations ESP",
								Default = _F,
								Callback = function(v)
									ah.WorldESPEnabled = v == _T
									if not ah.WorldESPEnabled then
										ar.clearBucket("World")
									end
								end,
							})
							aD(aI, "WorldESPColor", {
								Text = "World ESP Color",
								Default = ah.WorldESPColor,
								Callback = function(c)
									ah.WorldESPColor = c
								end,
							})
							az(aI, "ESPBoxes", {
								Text = "2D Boxes",
								Default = _T,
								Callback = function(v)
									ah.ESPBoxes = v == _T
								end,
							})
							az(aI, "ESPTracers", {
								Text = "Tracers",
								Default = _F,
								Callback = function(v)
									ah.ESPTracers = v == _T
								end,
							})
							aB(aI, "ESPTracerOrigin", {
								Text = "Tracer Origin",
								Values = { "Bottom", "Center", "Top", "Mouse" },
								Default = "Bottom",
								Callback = function(v)
									ah.ESPTracerOrigin = _ts(v or "Bottom")
								end,
							})
							az(aI, "ESPHealthBar", {
								Text = "Health Bar",
								Default = _T,
								Callback = function(v)
									ah.ESPHealthBar = v == _T
								end,
							})
							az(aI, "ESPChams", {
								Text = "Highlight Chams",
								Default = _F,
								Callback = function(v)
									ah.ESPChams = v == _T
								end,
							})
							az(aI, "ESPShowName", {
								Text = "Show Names",
								Default = _T,
								Callback = function(v)
									ah.ESPShowName = v == _T
								end,
							})
							az(aI, "ESPShowDist", {
								Text = "Show Distance",
								Default = _T,
								Callback = function(v)
									ah.ESPShowDist = v == _T
								end,
							})
							az(aI, "ESPShowStats", {
								Text = "Show Coin/Streak Stats",
								Default = _T,
								Callback = function(v)
									ah.ESPShowStats = v == _T
								end,
							})
							az(aI, "ESPRainbow", {
								Text = "Rainbow ESP",
								Default = _F,
								Callback = function(v)
									ah.ESPRainbow = v == _T
								end,
							})
							az(aI, "StreamProofESP", {
								Text = "Stream-Proof (Drawing Only)",
								Default = _F,
								Callback = function(v)
									ah.StreamProofESP = v == _T
								end,
							})
							aA(aI, "ESPMaxDistance", {
								Text = "ESP Max Distance",
								Default = ah.ESPMaxDistance or 2000,
								Min = 100,
								Max = 5000,
								Rounding = 0,
								Callback = function(v)
									ah.ESPMaxDistance = _tn(v) or 2000
								end,
							})
							aA(aI, "ESPFontSize", {
								Text = "ESP Font Size",
								Default = ah.ESPFontSize or 13,
								Min = 10,
								Max = 22,
								Rounding = 0,
								Callback = function(v)
									ah.ESPFontSize = _tn(v) or 13
								end,
							})
							aC(aI, "ESPWhitelistInput", {
								Text = "Whitelist Players",
								Default = "",
								Placeholder = "Comma-separated names",
								Callback = function(v)
									ah.ESPWhitelistInput = _ts(v or "")
									ar.parseWhitelist(ah.ESPWhitelistInput)
								end,
							})
							aE(aI, "ClearEspBtn", {
								Text = "Clear All ESP",
								Callback = function()
									ar.clearAll()
									ao.notify("ESP", "Cleared all ESP overlays", 2, "Info")
								end,
							})
							local aJ = am:AddGroupbox("Camera, Lighting & Performance", "sun")
							M4.Labels.PerfInfo = type(aJ.AddLabel) == "function" and aJ:AddLabel("FPS: 60 | Ping: 0 ms")
								or nil
							az(aJ, "FullBright", {
								Text = "FullBright",
								Default = _F,
								Callback = function(v)
									as.applyFullBright(v)
								end,
							})
							az(aJ, "NoFog", {
								Text = "No Fog",
								Default = _F,
								Callback = function(v)
									as.applyNoFog(v)
								end,
							})
							az(aJ, "ForceTime", {
								Text = "Force ClockTime",
								Default = _F,
								Callback = function(v)
									as.setForceTime(v, ah.ClockHour)
								end,
							})
							aA(aJ, "ClockHour", {
								Text = "Clock Hour",
								Default = ah.ClockHour or 14,
								Min = 0,
								Max = 24,
								Rounding = 1,
								Callback = function(v)
									as.setForceTime(ah.ForceTime, v)
								end,
							})
							az(aJ, "FOVChanger", {
								Text = "FOV Changer",
								Default = _F,
								Callback = function(v)
									as.setFOVEnabled(v, ah.CameraFOV)
								end,
							})
							aA(aJ, "CameraFOV", {
								Text = "Camera FOV",
								Default = ah.CameraFOV or 80,
								Min = 30,
								Max = 120,
								Rounding = 0,
								Callback = function(v)
									as.setFOVEnabled(ah.FOVChanger, v)
								end,
							})
							az(aJ, "UnlockZoom", {
								Text = "Unlock Max Camera Zoom",
								Default = _F,
								Callback = function(v)
									as.setUnlockZoom(v, ah.MaxZoomDistance)
								end,
							})
							aA(aJ, "MaxZoomDistance", {
								Text = "Max Zoom Distance",
								Default = ah.MaxZoomDistance or 1200,
								Min = 128,
								Max = 5000,
								Rounding = 0,
								Callback = function(v)
									as.setUnlockZoom(ah.UnlockZoom, v)
								end,
							})
							az(aJ, "FreecamEnabled", {
								Text = "Freecam (Hold RMB to Look)",
								Default = _F,
								Callback = function(v)
									as.setFreecamEnabled(v)
								end,
							})
							aA(aJ, "FreecamSpeed", {
								Text = "Freecam Speed",
								Default = ah.FreecamSpeed or 80,
								Min = 10,
								Max = 300,
								Rounding = 0,
								Callback = function(v)
									ah.FreecamSpeed = _tn(v) or 80
								end,
							})
							az(aJ, "GraphicsOptimizer", {
								Text = "Potato / FPS Boost",
								Description = "Disables shadows, post effects, water waves & particles",
								Default = _F,
								Callback = function(v)
									as.applyGraphicsOptimizer(v)
								end,
							})
							az(aJ, "HidePlayers", {
								Text = "Hide Other Players",
								Default = _F,
								Callback = function(v)
									as.setHidePlayers(v)
								end,
							})
							az(aJ, "StreamerMode", {
								Text = "Streamer Mode (Hide Name)",
								Default = _F,
								Callback = function(v)
									as.setStreamerMode(v)
								end,
							})
							az(aJ, "Disable3DRendering", {
								Text = "Disable 3D Rendering (AFK)",
								Default = _F,
								Callback = function(v)
									as.setDisable3DRendering(v)
								end,
							})
							az(aJ, "FPSCapEnabled", {
								Text = "Custom FPS Cap",
								Default = _F,
								Callback = function(v)
									as.setFPSCap(v, ah.FPSCapValue)
								end,
							})
							aA(aJ, "FPSCapValue", {
								Text = "FPS Cap",
								Default = ah.FPSCapValue or 144,
								Min = 15,
								Max = 360,
								Rounding = 0,
								Callback = function(v)
									as.setFPSCap(ah.FPSCapEnabled, v)
								end,
							})
							aE(aJ, "RestoreVisualsBtn", {
								Text = "Restore Default Visuals",
								Callback = function()
									as.restoreAllVisuals()
									ao.notify(
										"Visuals",
										"Restored camera, lighting & performance settings",
										2.5,
										"Info"
									)
								end,
							})
							local aK = am:AddGroupbox("Protections, Alerts & Webhooks", "shield")
							az(aK, "AntiAfk", {
								Text = "Anti AFK",
								Default = _F,
								Callback = function(v)
									ah.AntiAfk = v == _T
									at.setIdleKeepAlive(ah.IdleKeepAlive or ah.AntiAfk)
								end,
							})
							az(aK, "IdleKeepAlive", {
								Text = "Periodic Idle Keep-Alive",
								Description = "Prevents 20-minute AFK disconnects using periodic VirtualUser pulses",
								Default = _F,
								Callback = function(v)
									at.setIdleKeepAlive(v)
								end,
							})
							aA(aK, "IdleInterval", {
								Text = "Keep-Alive Interval (s)",
								Default = ah.IdleInterval or 240,
								Min = 30,
								Max = 900,
								Rounding = 0,
								Callback = function(v)
									ah.IdleInterval = _tn(v) or 240
								end,
							})
							az(aK, "AntiKick", {
								Text = "Anti Kick",
								Description = "Blocks kicks the game does on your side",
								Default = _F,
								Callback = function(v)
									ah.AntiKick = v == _T
									if ah.AntiKick then
										at.installAntiKick()
									end
								end,
							})
							az(aK, "AutoRejoin", {
								Text = "Auto Rejoin on Kick",
								Default = _F,
								Callback = function(v)
									ah.AutoRejoin = v == _T
									if ah.AutoRejoin then
										at.bindAutoRejoinHooks()
									end
								end,
							})
							az(aK, "SaveRejoinSpot", {
								Text = "Save Spot on Hop/Rejoin",
								Default = _F,
								Callback = function(v)
									ah.SaveRejoinSpot = v == _T
								end,
							})
							az(aK, "QueueOnTeleport", {
								Text = "Queue Script on Teleport",
								Default = _F,
								Callback = function(v)
									ah.QueueOnTeleport = v == _T
								end,
							})
							aE(aK, "SuppressErrsBtn", {
								Text = "Suppress Error Log Hooks",
								Callback = function()
									local ok = at.suppressErrorConnections()
									ao.notify(
										"Protection",
										ok and "Disabled ScriptContext.Error connections"
											or "Executor lacks getconnections",
										2.5,
										"Info"
									)
								end,
							})
							if type(aK.AddDivider) == "function" then
								aK:AddDivider()
							end
							local aL = at.getStatsTargetList()
							aB(aK, "StatsTarget", {
								Text = "Inspect Player Stats",
								Values = aL,
								Default = aL[1],
								Callback = function(v)
									ah.StatsTarget = _ts(v or "")
									at.inspectPlayerStats(ah.StatsTarget)
								end,
							})
							M4.Labels.StatsSummary = type(aK.AddLabel) == "function" and aK:AddLabel("Stats: ready")
								or nil
							az(aK, "AutoRefreshStats", {
								Text = "Auto Refresh Stats",
								Default = _F,
								Callback = function(v)
									ah.AutoRefreshStats = v == _T
								end,
							})
							az(aK, "ChatLogger", {
								Text = "Chat Logger Window",
								Default = _F,
								Callback = function(v)
									at.setChatLoggerGui(v)
								end,
							})
							aE(aK, "SaveChatLogsBtn", {
								Text = "Save Chat Logs",
								Callback = function()
									at.saveChatLogs()
								end,
							})
							if type(aK.AddDivider) == "function" then
								aK:AddDivider()
							end
							aC(aK, "WebhookURL", {
								Text = "Discord Webhook URL",
								Default = "",
								Placeholder = "https://discord.com/api/webhooks/...",
								Callback = function(v)
									ah.WebhookURL = ao.trim(v)
								end,
							})
							az(aK, "WebhookEnabled", {
								Text = "Enable Webhooks",
								Default = _F,
								Callback = function(v)
									ah.WebhookEnabled = v == _T
								end,
							})
							az(aK, "WebhookPeriodicStats", {
								Text = "Periodic Coin/Streak Report",
								Default = _F,
								Callback = function(v)
									ah.WebhookPeriodicStats = v == _T
								end,
							})
							aA(aK, "WebhookInterval", {
								Text = "Webhook Interval (s)",
								Default = ah.WebhookInterval or 180,
								Min = 30,
								Max = 900,
								Rounding = 0,
								Callback = function(v)
									ah.WebhookInterval = _tn(v) or 180
								end,
							})
							az(aK, "WebhookKickAlert", {
								Text = "Webhook Kick / Disconnect Alert",
								Default = _F,
								Callback = function(v)
									ah.WebhookKickAlert = v == _T
								end,
							})
							aE(aK, "TestWebhookBtn", {
								Text = "Test Webhook",
								Callback = function()
									_tks(function()
										local ok, aM = au.send(
											"Webhook Test",
											"Katalyst — Throw a Coin connected successfully.",
											0x00D2FF,
											{ { name = "Server Info", value = av.getServerInfoSummary(), inline = _F } },
											_T
										)
										ao.notify(
											"Webhook",
											ok and "Test message sent" or ("Failed: " .. _ts(aM)),
											3,
											ok and "Success" or "Error"
										)
									end)
								end,
							})
							local aM = am:AddGroupbox("Server Browser & Hop Timer", "globe")
							M4.Labels.ServerInfo = type(aM.AddLabel) == "function"
									and aM:AddLabel(av.getServerInfoSummary())
								or nil
							aB(aM, "HopTo", {
								Text = "Hop To",
								Description = "Which server a hop picks",
								Values = { "Random", "Smallest", "Fullest", "Lowest Ping" },
								Default = "Random",
								Callback = function(v)
									ah.HopTo = _ts(v or "Random")
								end,
							})
							aA(aM, "ServerMinPlayers", {
								Text = "Min Players",
								Default = ah.ServerMinPlayers or 0,
								Min = 0,
								Max = 50,
								Rounding = 0,
								Callback = function(v)
									ah.ServerMinPlayers = _tn(v) or 0
								end,
							})
							aA(aM, "ServerMaxPlayers", {
								Text = "Max Players",
								Default = ah.ServerMaxPlayers or 100,
								Min = 1,
								Max = 100,
								Rounding = 0,
								Callback = function(v)
									ah.ServerMaxPlayers = _tn(v) or 100
								end,
							})
							aB(aM, "SelectedServer", {
								Text = "Public Servers",
								Description = "Other servers of this game",
								Values = M4.Server.PublicLabels,
								Default = M4.Server.PublicLabels[1],
								Callback = function(v)
									M4.Server.SelectedServerLabel = _ts(v or "")
								end,
							})
							aE(aM, "RefreshServersBtn", {
								Text = "Refresh Servers",
								Callback = function()
									_tks(function()
										local aN = (ah.HopTo == "Fullest") and "Desc" or "Asc"
										local aO = av.fetchPublicServers(aN, 2)
										if
											ae
											and ae.Options
											and ae.Options.SelectedServer
											and ae.Options.SelectedServer.SetValues
										then
											ae.Options.SelectedServer:SetValues(aO)
										end
										ao.notify(
											"Server Browser",
											_sf("%d servers found", #M4.Server.PublicServers),
											3,
											"Info"
										)
									end)
								end,
							})
							aE(aM, "JoinSelectedServerBtn", {
								Text = "Join Selected Server",
								Callback = function()
									local aN = M4.Server.PublicMap[M4.Server.SelectedServerLabel]
									if not aN or not aN.id then
										ao.notify("Server Browser", "Pick a server first", 2, "Warning")
										return
									end
									av.teleportToInstance(game.PlaceId, aN.id)
								end,
							})
							aE(aM, "SmartServerHopBtn", {
								Text = "Smart Server Hop",
								Callback = function()
									av.hopServer(ah.HopTo)
								end,
							})
							aE(aM, "RejoinSameSpotBtn", {
								Text = "Rejoin Same Spot",
								Description = "Rejoins and puts you back here",
								Callback = function()
									av.rejoinSameSpot()
								end,
							})
							if type(aM.AddDivider) == "function" then
								aM:AddDivider()
							end
							aB(aM, "RecentServerSelect", {
								Text = "Recent Servers",
								Description = "Servers of this game you were in",
								Values = M4.Server.RecentLabels,
								Default = M4.Server.RecentLabels[1],
								Callback = function(v)
									M4.Server.SelectedRecentLabel = _ts(v or "")
								end,
							})
							aE(aM, "JoinRecentServerBtn", {
								Text = "Join Recent Server",
								Description = "Hops back to the one you picked",
								Callback = function()
									local aN = M4.Server.RecentMap[M4.Server.SelectedRecentLabel]
									if not aN or not aN.id then
										ao.notify("Recent Servers", "Pick a server first", 2, "Warning")
										return
									end
									av.teleportToInstance(_tn(aN.placeId) or game.PlaceId, aN.id)
								end,
							})
							aC(aM, "ServerLinkInput", {
								Text = "Server Link or JobId",
								Default = "",
								Placeholder = "Paste a server link or ID",
								Callback = function(v)
									ah.ServerLinkInput = _ts(v or "")
								end,
							})
							aE(aM, "JoinServerLinkBtn", {
								Text = "Join Server Link",
								Description = "Joins the server you pasted",
								Callback = function()
									av.joinFromText(ah.ServerLinkInput)
								end,
							})
							aE(aM, "CopyJobIdBtn", {
								Text = "Copy Server JobId",
								Callback = function()
									av.copyJobId()
								end,
							})
							aE(aM, "CopyServerLinkBtn", {
								Text = "Copy Server Link",
								Description = "Copies the server invite",
								Callback = function()
									av.copyServerLink()
								end,
							})
							if type(aM.AddDivider) == "function" then
								aM:AddDivider()
							end
							az(aM, "HopTimerEnabled", {
								Text = "Server Hop Timer",
								Description = "Hops servers when the time's up",
								Default = _F,
								Callback = function(v)
									av.setHopTimer(v, ah.HopTimerMinutes)
								end,
							})
							aA(aM, "HopTimerMinutes", {
								Text = "Hop Timer (min)",
								Description = "How long before it hops",
								Default = ah.HopTimerMinutes or 30,
								Min = 1,
								Max = 240,
								Rounding = 0,
								Callback = function(v)
									ah.HopTimerMinutes = _tn(v) or 30
									if ah.HopTimerEnabled then
										av.setHopTimer(_T, ah.HopTimerMinutes)
									end
								end,
							})
							M4.Labels.HopTimer = type(aM.AddLabel) == "function" and aM:AddLabel("Timer is off") or nil
						end
						if ay then
							ao.trackConn(
								"ClickTpInput",
								ay.InputBegan:Connect(function(aF, gp)
									ap.handleClickTeleport(aF, gp)
								end)
							)
						end
						local lp = ao.getLocalPlayer()
						if lp and lp.CharacterAdded then
							ao.trackConn(
								"LocalCharAdded",
								lp.CharacterAdded:Connect(function()
									_tkw(0.25)
									if ao.isUnloaded() then
										return
									end
									if ah.WalkSpeedEnabled then
										ap.setWalkSpeedEnabled(_T, ah.WalkSpeed)
									end
									if ah.JumpPowerEnabled then
										ap.setJumpPowerEnabled(_T, ah.JumpPowerValue)
									end
									if ah.FlyEnabled then
										ap.setFlyEnabled(_T)
									end
									if ah.InvisibleChar then
										ap.applyInvisibleCharacter(_T)
									end
									if ah.BigHeadChar then
										ap.applyBigHead(_T)
									end
									if (_tn(ah.AvatarScale) or 1) ~= 1 then
										ap.applyCharScale(ah.AvatarScale)
									end
									if _ts(ah.HeadTagText or "") ~= "" then
										ap.setHeadTag(ah.HeadTagText)
									end
								end)
							)
						end
						if ax then
							for _, aF in _ip(ax:GetPlayers()) do
								at.bindChatListener(aF)
							end
							ao.trackConn(
								"PlayerAddedM04",
								ax.PlayerAdded:Connect(function(aF)
									at.bindChatListener(aF)
									if ae and ae.Options then
										if
											ae.Options.TargetPlayerSelect and ae.Options.TargetPlayerSelect.SetValues
										then
											_pc(function()
												ae.Options.TargetPlayerSelect:SetValues(aq.getPlayerNames())
											end)
										end
										if ae.Options.StatsTarget and ae.Options.StatsTarget.SetValues then
											_pc(function()
												ae.Options.StatsTarget:SetValues(at.getStatsTargetList())
											end)
										end
									end
								end)
							)
							ao.trackConn(
								"PlayerRemovingM04",
								ax.PlayerRemoving:Connect(function(aF)
									M4.Utility.ChatHookedPlayers[aF] = nil
									local aG = _ts(aF.UserId)
									if M4.ESP.Players[aG] then
										ar.destroyRecord(M4.ESP.Players[aG])
										M4.ESP.Players[aG] = nil
									end
									if M4.Travel.SpectateTarget == aF then
										aq.setSpectate(_F)
									end
									if ae and ae.Options then
										if
											ae.Options.TargetPlayerSelect and ae.Options.TargetPlayerSelect.SetValues
										then
											_pc(function()
												ae.Options.TargetPlayerSelect:SetValues(aq.getPlayerNames())
											end)
										end
										if ae.Options.StatsTarget and ae.Options.StatsTarget.SetValues then
											_pc(function()
												ae.Options.StatsTarget:SetValues(at.getStatsTargetList())
											end)
										end
									end
								end)
							)
						end
						at.bindTextChatService()
						if ao.readFlag("AutoRejoin", _F) then
							at.bindAutoRejoinHooks()
						end
						aq.restoreRejoinSpotIfRecent()
						ao.registerStepHook("Mod04_Step", function(dt)
							if ao.isUnloaded() then
								return
							end
							local aF = _tn(dt) or 0.016
							ap.step(aF)
							aq.stepAttach(aF)
							aq.stepVoidRecovery()
							M4.StepAcc.Lighting += aF
							if M4.StepAcc.Lighting >= 0.25 then
								M4.StepAcc.Lighting = 0
								as.stepLightingGuards()
							end
							M4.StepAcc.WorldScan += aF
							if M4.StepAcc.WorldScan >= 0.5 then
								M4.StepAcc.WorldScan = 0
								ar.scanWorldTargets()
								as.stepHidePlayers()
							end
							M4.StepAcc.Streamer += aF
							if M4.StepAcc.Streamer >= 0.75 then
								M4.StepAcc.Streamer = 0
								as.stepStreamerMode()
							end
							M4.StepAcc.Perf += aF
							if M4.StepAcc.Perf >= 1.0 then
								M4.StepAcc.Perf = 0
								if M4.Labels.PerfInfo and M4.Labels.PerfInfo.SetText then
									_pc(function()
										M4.Labels.PerfInfo:SetText(as.getPerformanceSummary())
									end)
								end
								if M4.Labels.ServerInfo and M4.Labels.ServerInfo.SetText then
									_pc(function()
										M4.Labels.ServerInfo:SetText(av.getServerInfoSummary())
									end)
								end
								if ah.AutoRefreshStats then
									at.inspectPlayerStats(ah.StatsTarget)
								end
								av.stepHopTimer(1.0)
								au.stepWatchers()
							end
							M4.StepAcc.Idle += aF
							if M4.StepAcc.Idle >= 5.0 then
								M4.StepAcc.Idle = 0
								at.stepIdleKeepAlive()
							end
						end)
						ao.registerRenderHook("Mod04_Render", function(dt)
							if ao.isUnloaded() then
								return
							end
							ap.renderStep(dt)
							as.stepCameraRender(dt)
							ar.stepRender(dt)
						end)
						ao.registerUnloadHook(function()
							M4.Unloaded = _T
							for aF in _pr(M4.Conns) do
								ao.clearConn(aF)
							end
							av.setHopTimer(_F)
							ap.stopFly()
							ap.setWalkSpeedEnabled(_F, 16)
							ap.setJumpPowerEnabled(_F, 50)
							ap.setInfiniteJumpEnabled(_F)
							ap.setNoclipEnabled(_F)
							ap.setAirWalkEnabled(_F)
							ap.setFreezeEnabled(_F)
							ap.setSpinEnabled(_F)
							ap.setSitEnabled(_F)
							ap.setRagdollEnabled(_F)
							ap.applyInvisibleCharacter(_F)
							ap.applyBigHead(_F)
							ap.applyCharScale(1.0)
							ap.setHeadTag("")
							aq.cancelTween()
							aq.setAttachEnabled(_F)
							aq.setSpectate(_F)
							ar.clearAll()
							if M4.ESP.GuiHolder then
								_pc(function()
									M4.ESP.GuiHolder:Destroy()
								end)
								M4.ESP.GuiHolder = nil
							end
							as.restoreAllVisuals()
							at.setIdleKeepAlive(_F)
							at.destroyChatGui()
						end)
						an.SetFlyEnabled = ap.setFlyEnabled
						an.StopFly = ap.stopFly
						an.SetWalkSpeedEnabled = ap.setWalkSpeedEnabled
						an.ResetSpeed = ap.resetSpeed
						an.SetJumpPowerEnabled = ap.setJumpPowerEnabled
						an.SetInfiniteJumpEnabled = ap.setInfiniteJumpEnabled
						an.SetNoclipEnabled = ap.setNoclipEnabled
						an.SetAirWalkEnabled = ap.setAirWalkEnabled
						an.SetFreezeEnabled = ap.setFreezeEnabled
						an.SetSpinEnabled = ap.setSpinEnabled
						an.SetSitEnabled = ap.setSitEnabled
						an.SetRagdollEnabled = ap.setRagdollEnabled
						an.ApplyInvisibleCharacter = ap.applyInvisibleCharacter
						an.ApplyBigHead = ap.applyBigHead
						an.ApplyCharScale = ap.applyCharScale
						an.SetHeadTag = ap.setHeadTag
						an.FlingSelf = ap.flingSelf
						an.LaunchSelf = ap.launchSelf
						an.ResetCharacter = ap.resetCharacter
						an.DiscoverWorldLocations = aq.discoverWorldLocations
						an.TeleportToCFrame = aq.teleportToCFrame
						an.GlideToCFrame = aq.glideToCFrame
						an.TeleportToLocation = aq.teleportToLocation
						an.TeleportToPlayer = aq.teleportToPlayer
						an.ResetPosition = aq.resetPosition
						an.ReturnLastPosition = aq.returnLastPosition
						an.SaveWaypoint = aq.saveWaypoint
						an.TeleportToWaypoint = aq.teleportToWaypoint
						an.DeleteWaypoint = aq.deleteWaypoint
						an.SetAttachEnabled = aq.setAttachEnabled
						an.SetSpectate = aq.setSpectate
						an.CopyPosition = aq.copyCurrentPosition
						an.SaveRejoinSpot = aq.saveRejoinSpot
						an.HasDrawing = ar.hasDrawing
						an.CalculateBox = ar.calculateBox
						an.esp = ar.esp
						an.espAll = ar.espAll
						an.espPlayers = ar.espPlayers
						an.unesp = ar.unesp
						an.ClearAllESP = ar.clearAll
						an.ApplyFullBright = as.applyFullBright
						an.ApplyNoFog = as.applyNoFog
						an.SetForceTime = as.setForceTime
						an.SetFOVEnabled = as.setFOVEnabled
						an.SetUnlockZoom = as.setUnlockZoom
						an.SetFreecamEnabled = as.setFreecamEnabled
						an.ApplyGraphicsOptimizer = as.applyGraphicsOptimizer
						an.SetHidePlayers = as.setHidePlayers
						an.SetStreamerMode = as.setStreamerMode
						an.SetDisable3DRendering = as.setDisable3DRendering
						an.SetFPSCap = as.setFPSCap
						an.GetPerformanceSummary = as.getPerformanceSummary
						an.RestoreVisuals = as.restoreAllVisuals
						an.SetIdleKeepAlive = at.setIdleKeepAlive
						an.PulseIdleKeepAlive = at.pulseIdleKeepAlive
						an.InstallAntiKick = at.installAntiKick
						an.SuppressErrorConnections = at.suppressErrorConnections
						an.BindAutoRejoinHooks = at.bindAutoRejoinHooks
						an.InspectStats = at.inspectPlayerStats
						an.SetChatLoggerGui = at.setChatLoggerGui
						an.SaveChatLogs = at.saveChatLogs
						an.SendWebhook = au.send
						an.FetchPublicServers = av.fetchPublicServers
						an.HopServer = av.hopServer
						an.RejoinSameSpot = av.rejoinSameSpot
						an.JoinFromText = av.joinFromText
						an.CopyJobId = av.copyJobId
						an.CopyServerLink = av.copyServerLink
						an.GetServerInfo = av.getServerInfoSummary
						an.SetHopTimer = av.setHopTimer
					end
				end
			end)()
			if type(ac) == "function" then
				ac(ab)
			end
		end
		do
			local ac = (function()
				return function(ad)
					local ae = ad.Library
					local af = ad.Window
					local S = ad.S
					local ag = ad.safeCall
					local ah = ad.CLEAN_SLUG
					local ai = ad.RunService
						or (ad.Services and ad.Services.RunService)
						or _pc(function()
							return game:GetService("RunService")
						end) and game:GetService("RunService")
					local aj = {}
					if ai then
						_tin(
							aj,
							ai.Heartbeat:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, ak in _ip(S.StepHooks or {}) do
									if type(ak) == "function" then
										ag("StepHook_" .. _ts(i), ak, dt)
									elseif type(ak) == "table" and type(ak.fn) == "function" then
										ag(ak.name or ("StepHook_" .. _ts(i)), ak.fn, dt)
									end
								end
							end)
						)
						_tin(
							aj,
							ai.RenderStepped:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, ak in _ip(S.RenderHooks or {}) do
									if type(ak) == "function" then
										ag("RenderHook_" .. _ts(i), ak, dt)
									elseif type(ak) == "table" and type(ak.fn) == "function" then
										ag(ak.name or ("RenderHook_" .. _ts(i)), ak.fn, dt)
									end
								end
							end)
						)
					end
					ae:OnUnload(function()
						S.Unloaded = _T
						for _, c in _ip(aj) do
							if c and c.Disconnect then
								_pc(function()
									c:Disconnect()
								end)
							end
						end
						table.clear(aj)
						for _, fn in _ip(S.UnloadHooks or {}) do
							if type(fn) == "function" then
								_pc(fn)
							end
						end
					end)
					ae:CreateSettingsTab(af)
					ae:TryAutoload("KatalystHub_" .. ah)
				end
			end)()
			if type(ac) == "function" then
				ac(ab)
			end
		end
	end
end
