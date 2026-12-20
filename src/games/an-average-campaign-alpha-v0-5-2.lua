return function()
	return function(CTX)
		local e = game:GetService("Players")
		local j = game:GetService("ReplicatedStorage")
		local l = game:GetService("RunService")
		local r = game:GetService("TeleportService")
		local x = game:GetService("HttpService")
		local y = game:GetService("VirtualUser")
		local z = e.LocalPlayer
		local A = CTX.ZeroUI()
		local B = "An_Average_Campaign_Alpha_v0_5_2"
		local C = { "Brawler", "Priest", "Bard", "Ranger", "Mage" }
		local D = { "STR", "DEX", "CON", "INT", "WIS", "CHA" }
		local E = {
			Autoplay = _F,
			AutoplayMode = "Ability > End Turn",
			SmartFocus = _T,
			AutoReady = _F,
			AutoReplay = _F,
			AutoScene = _F,
			AutoEncounter = _F,
			EncounterPriority = "First Option",
			AvoidFights = _F,
			AvoidFightsHP = 35,
			AutoParty = _F,
			AutoStart = _F,
			PartySize = 1,
			FriendsOnly = _F,
			StashCraft = _F,
			GameSpeed = "1x",
			AutoInvest = _F,
			InvestStats = { STR = _T },
			AutoEquipBest = _F,
			AutoCraft = _F,
			AutoStashGold = _F,
			AutoStashItems = _F,
			AchGoal = "None",
			ShowGoalOnStart = _F,
			WalkSpeedEnabled = _F,
			WalkSpeed = 24,
			ESPPlayers = _F,
			ESPAll = _F,
			AntiAFK = _F,
			AntiKick = _F,
		}
		local F = {}
		local G = {}
		local H = {}
		local I = nil
		local function J(K, fn, ...)
			local ok, L = _pc(fn, ...)
			if not ok and not G[K] then
				G[K] = _T
				warn("[KatalystHub:" .. B .. "] " .. _ts(K) .. ": " .. _ts(L))
			end
			return ok, L
		end
		local function K(L)
			local M = F[L]
			if M then
				if _tf(M) == "RBXScriptConnection" or (type(M) == "table" and type(M.Disconnect) == "function") then
					_pc(function()
						M:Disconnect()
					end)
				end
				F[L] = nil
			end
		end
		local function L(M)
			local N = j:FindFirstChild("Remotes")
			if N then
				local O = N:FindFirstChild(M)
				if O then
					return O
				end
			end
			local O = j:FindFirstChild(M, _T)
			if O and (O:IsA("RemoteEvent") or O:IsA("RemoteFunction")) then
				return O
			end
			return nil
		end
		local function M(N, ...)
			local O = L(N)
			if O and O:IsA("RemoteEvent") then
				J("Remote:" .. N, O.FireServer, O, ...)
				return _T
			end
			return _F
		end
		local function N(O, P, fn)
			K(O)
			E[O] = _T
			_tks(function()
				while E[O] and not A.Unloaded do
					J("Loop:" .. O, fn)
					_tkw(P)
				end
			end)
		end
		local function O(P)
			if not P or not P:IsA("GuiButton") or not P.Visible then
				return _F
			end
			if type(firesignal) == "function" then
				local ok = _pc(firesignal, P.MouseButton1Click)
				if ok then
					return _T
				end
			end
			if type(replicatesignal) == "function" then
				local ok = _pc(replicatesignal, P.MouseButton1Click)
				if ok then
					return _T
				end
			end
			return _F
		end
		local function P(Q)
			local n = _tn(_smt(_ts(Q or "1x"), "(%d+)"))
			return n or 1
		end
		local function Q()
			return z and z.Character
		end
		local function R()
			local c = Q()
			return c and c:FindFirstChildOfClass("Humanoid")
		end
		local function T()
			local h = R()
			if h and h.MaxHealth > 0 then
				return (h.Health / h.MaxHealth) * 100
			end
			return 100
		end
		local function U()
			if not z then
				return
			end
			local V = z:GetAttribute("StatPoints")
			if type(V) ~= "number" or V <= 0 then
				return
			end
			local W = {}
			for X, Y in _pr(E.InvestStats) do
				if Y then
					_tin(W, X)
				end
			end
			if #W == 0 then
				return
			end
			local X = _mf(V / #W)
			local Y = V - X * #W
			local Z = {}
			for aa, ab in _ip(W) do
				Z[ab] = X + (aa <= Y and 1 or 0)
			end
			M("InvestStat", Z)
		end
		local function V()
			if not z then
				return
			end
			local W = z:FindFirstChild("PlayerInventory")
			if not W then
				return
			end
			local X = {}
			for _, Y in _ip(W:GetChildren()) do
				local Z = Y:GetAttribute("Slot") or Y:GetAttribute("Type") or "Weapon"
				local aa = (_tn(Y:GetAttribute("STR")) or 0)
					+ (_tn(Y:GetAttribute("Damage")) or 0)
					+ (_tn(Y:GetAttribute("Defense")) or 0)
					+ (_tn(Y:GetAttribute("Value")) or 0)
				local ab = X[Z]
				if not ab or aa > ab.score then
					X[Z] = { item = Y, score = aa }
				end
			end
			for _, Y in _pr(X) do
				M("EquipItem", Y.item.Name)
			end
		end
		local function W()
			local pg = z and z:FindFirstChild("PlayerGui")
			if not pg then
				return
			end
			local X = pg:FindFirstChild("TurnScrollingFrame", _T)
			if X then
				local Y = {}
				for _, Z in _ip(X:GetDescendants()) do
					if Z:IsA("GuiButton") and Z.Visible then
						_tin(Y, Z)
					end
				end
				if E.AutoplayMode == "End Turn" then
					for _, b in _ip(Y) do
						if _sfi(_slw(b.Name .. b.Text), "end", 1, _T) then
							O(b)
							return
						end
					end
				elseif E.AutoplayMode == "Ability > Focus" then
					local Z = _F
					for _, b in _ip(Y) do
						if not E.SmartFocus and _sfi(_slw(b.Name .. b.Text), "focus", 1, _T) then
							Z = O(b) or Z
						elseif
							_sfi(_slw(b.Name .. b.Text), "ability", 1, _T) or _sfi(
								_slw(b.Name .. b.Text),
								"strike",
								1,
								_T
							)
						then
							O(b)
						end
					end
					if not Z and not E.SmartFocus then
						for _, b in _ip(Y) do
							if _sfi(_slw(b.Name .. b.Text), "focus", 1, _T) then
								O(b)
								break
							end
						end
					end
				else
					for _, b in _ip(Y) do
						if not _sfi(_slw(b.Name .. b.Text), "end", 1, _T) then
							O(b)
						end
					end
					for _, b in _ip(Y) do
						if _sfi(_slw(b.Name .. b.Text), "end", 1, _T) then
							O(b)
							break
						end
					end
				end
			end
		end
		local function X()
			for id, Y in _pr(H) do
				_pc(function()
					if Y and Y.Destroy then
						Y:Destroy()
					end
				end)
				H[id] = nil
			end
		end
		local function Y()
			X()
			if not E.ESPPlayers and not E.ESPAll then
				return
			end
			for _, Z in _ip(e:GetPlayers()) do
				if Z ~= z and Z.Character then
					local hl = _iw("Highlight")
					hl.Name = "_KH_AAC_PLR"
					hl.FillColor = _cr(0, 210, 255)
					hl.FillTransparency = 0.65
					hl.Adornee = Z.Character
					hl.Parent = Z.Character
					H["P_" .. _ts(Z.UserId)] = hl
				end
			end
			if E.ESPAll then
				local Z = workspace:FindFirstChild("Enemies")
				if Z then
					for aa, m in _ip(Z:GetChildren()) do
						if m:IsA("Model") then
							local hl = _iw("Highlight")
							hl.Name = "_KH_AAC_MOB"
							hl.FillColor = _cr(255, 95, 85)
							hl.FillTransparency = 0.65
							hl.Adornee = m
							hl.Parent = m
							H["M_" .. _ts(aa)] = hl
						end
					end
				end
			end
		end
		local function Z()
			local aa = {}
			local pg = z and z:FindFirstChild("PlayerGui")
			local ab = pg and pg:FindFirstChild("AchievementsScrollingFrame", _T)
			if ab then
				for _, ac in _ip(ab:GetChildren()) do
					if ac:IsA("Frame") or ac:IsA("GuiButton") then
						if not ac:GetAttribute("Completed") then
							_tin(aa, ac.Name)
						end
					end
				end
			end
			if #aa == 0 then
				_tin(aa, "None")
			end
			return aa
		end
		local aa = {}
		local ab = A:CreateWindow({
			Title = "KATALYST",
			SubTitle = "AN AVERAGE CAMPAIGN",
			ConfigFolder = "KatalystHub_" .. B,
			Width = 720,
			Height = 480,
			Keybind = Enum.KeyCode.RightControl,
		})
		ab:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"Clean Luau rewrite over shared KatalystUI module",
				"Autoplay (Ability > End Turn / Ability > Focus / End Turn) & Smart Focus",
				"Auto Ready, Auto Replay, Auto Scene Vote, Auto Encounter Vote",
				"Auto Party, Auto Invest Stats, Auto Equip Best, Auto Craft & Stash",
			},
		})
		local ac = ab:AddCategory("Campaign")
		local ad = ac:AddTab("Autoplay & Vote", "swords")
		aa.AutoplayTab = ad
		local ae = ac:AddTab("Party & Achievements", "users")
		aa.PartyTab = ae
		local af = ab:AddCategory("Character")
		local ag = af:AddTab("Stats & Gear", "backpack")
		aa.BuildTab = ag
		local ah = af:AddTab("Utility & Server", "server")
		aa.MiscTab = ah
		do
			local ai = ad:AddGroupbox("Combat Autoplay", "swords")
			ai:AddToggle("Autoplay", {
				Text = "Autoplay",
				Description = "Auto combat every turn",
				Default = _F,
				Callback = function(aj)
					if aj then
						N("Autoplay", 0.5, W)
					else
						E.Autoplay = _F
						K("Autoplay")
					end
				end,
			})
			ai:AddDropdown("AutoplayMode", {
				Text = "Autoplay Mode",
				Description = "What to do on your turn",
				Values = { "Ability > End Turn", "Ability > Focus", "End Turn" },
				Default = "Ability > End Turn",
				Callback = function(v)
					E.AutoplayMode = v
				end,
			})
			ai:AddToggle("SmartFocus", {
				Text = "Smart Focus",
				Description = "In Ability > Focus mode, skips focus when enemies act after you",
				Default = _T,
				Callback = function(v)
					E.SmartFocus = v
				end,
			})
			ai:AddToggle("AutoReady", {
				Text = "Auto Ready",
				Description = "Readies up at start screens and rest stops",
				Default = _F,
				Callback = function(aj)
					if aj then
						N("AutoReady", 0.8, function()
							local pg = z and z:FindFirstChild("PlayerGui")
							local ak = pg and pg:FindFirstChild("ReadyButton", _T)
							if ak then
								O(ak)
							end
							M("Ready")
						end)
					else
						E.AutoReady = _F
						K("AutoReady")
					end
				end,
			})
			ai:AddToggle("AutoReplay", {
				Text = "Auto Replay",
				Description = "Automatically hits Replay on Game Over screen",
				Default = _F,
				Callback = function(aj)
					if aj then
						N("AutoReplay", 1.2, function()
							local pg = z and z:FindFirstChild("PlayerGui")
							if pg then
								for _, ak in _ip(pg:GetChildren()) do
									local al = ak:FindFirstChild("Frame")
									if
										al
										and al.Visible
										and (
											_sfi(_slw(ak.Name), "gameover", 1, _T) or _sfi(
												_slw(ak.Name),
												"replay",
												1,
												_T
											)
										)
									then
										M("ReplayEvent")
										return
									end
								end
							end
						end)
					else
						E.AutoReplay = _F
						K("AutoReplay")
					end
				end,
			})
		end
		do
			local ai = ad:AddGroupbox("Scenes & Encounters", "vote")
			ai:AddToggle("AutoScene", {
				Text = "Auto Scene Vote",
				Description = "Picks first option at scene/story choices",
				Default = _F,
				Callback = function(aj)
					if aj then
						N("AutoScene", 0.7, function()
							local pg = z and z:FindFirstChild("PlayerGui")
							local ak = pg and (pg:FindFirstChild("sCENEgui") or pg:FindFirstChild("SceneClient"))
							if ak and ak.Enabled ~= _F then
								M("SceneEvent", 1)
							end
						end)
					else
						E.AutoScene = _F
						K("AutoScene")
					end
				end,
			})
			ai:AddToggle("AutoEncounter", {
				Text = "Auto Encounter Vote",
				Description = "Votes at encounter screens",
				Default = _F,
				Callback = function(aj)
					if aj then
						N("AutoEncounter", 0.8, function()
							local pg = z and z:FindFirstChild("PlayerGui")
							local ak = pg and pg:FindFirstChild("EncounterGUI")
							if ak and ak.Enabled ~= _F then
								if E.AvoidFights and T() < E.AvoidFightsHP then
									M("VotingEvent", "Short Rest")
									return
								end
								M("VotingEvent", E.EncounterPriority)
							end
						end)
					else
						E.AutoEncounter = _F
						K("AutoEncounter")
					end
				end,
			})
			ai:AddDropdown("EncounterPriority", {
				Text = "Encounter Priority",
				Description = "What to vote for at encounter screens",
				Values = { "First Option", "Short Rest", "Scavenge", "Rest" },
				Default = "First Option",
				Callback = function(v)
					E.EncounterPriority = v
				end,
			})
			ai:AddToggle("AvoidFights", {
				Text = "Avoid Fights When Hurt",
				Description = "Vote Short Rest when HP % is below threshold",
				Default = _F,
				Callback = function(v)
					E.AvoidFights = v
				end,
			})
			ai:AddSlider("AvoidFightsHP", {
				Text = "HP Threshold",
				Default = 35,
				Min = 10,
				Max = 90,
				Decimals = 0,
				Suffix = "%",
				Callback = function(v)
					E.AvoidFightsHP = _tn(v) or 35
				end,
			})
		end
		do
			local ai = ae:AddGroupbox("Party Settings", "users")
			ai:AddToggle("AutoParty", {
				Text = "Auto Party",
				Description = "Creates a party with your settings when not in one",
				Default = _F,
				Callback = function(aj)
					if aj then
						N("AutoParty", 1.5, function()
							if z and not z:GetAttribute("inParty") then
								M(
									"CreateParty",
									{
										PartySize = E.PartySize,
										FriendsOnly = E.FriendsOnly,
										StashCraft = E.StashCraft,
										GameSpeed = P(E.GameSpeed),
									}
								)
							end
						end)
					else
						E.AutoParty = _F
						K("AutoParty")
					end
				end,
			})
			ai:AddToggle("AutoStart", {
				Text = "Auto Start",
				Description = "Starts the run as soon as the party is created",
				Default = _F,
				Callback = function(aj)
					if aj then
						N("AutoStart", 1.5, function()
							if z and z:GetAttribute("inParty") then
								M("StartGame")
							end
						end)
					else
						E.AutoStart = _F
						K("AutoStart")
					end
				end,
			})
			ai:AddSlider("PartySize", {
				Text = "Party Size",
				Description = "Max players allowed in your party",
				Default = 1,
				Min = 1,
				Max = 6,
				Decimals = 0,
				Callback = function(v)
					E.PartySize = _tn(v) or 1
				end,
			})
			ai:AddToggle("FriendsOnly", {
				Text = "Friends Only",
				Default = _F,
				Callback = function(v)
					E.FriendsOnly = v
				end,
			})
			ai:AddToggle("StashCraft", {
				Text = "Stash Crafting",
				Description = "Enable stash crafting for the run",
				Default = _F,
				Callback = function(v)
					E.StashCraft = v
				end,
			})
			ai:AddDropdown("GameSpeed", {
				Text = "Game Speed",
				Description = "Campaign speed multiplier",
				Values = { "1x", "2x", "3x" },
				Default = "1x",
				Callback = function(v)
					E.GameSpeed = v
				end,
			})
			ai:AddButton({
				Text = "Start Game",
				Func = function()
					M("StartGame")
				end,
			})
			ai:AddButton({
				Text = "Leave Party",
				Func = function()
					M("LeaveParty")
				end,
			})
		end
		do
			local ai = ae:AddGroupbox("Modifiers & Achievements", "trophy")
			I = ai:AddLabel("Goal: None")
			ai:AddDropdown("AchGoal", {
				Text = "Achievement Goal",
				Description = "Pick your next achievement target",
				Values = Z(),
				Default = "None",
				Callback = function(v)
					E.AchGoal = v
					if I then
						I:SetText("Goal: " .. _ts(v))
					end
				end,
			})
			ai:AddButton({
				Text = "Refresh Achievements",
				Description = "Reloads the goals you haven't unlocked yet",
				Func = function()
					local aj = Z()
					if A.Options.AchGoal then
						A.Options.AchGoal:SetValues(aj)
					end
					A:Notify({ Title = "Achievements", Description = _sf("Loaded %d incomplete goal(s)", #aj), Time = 3 })
				end,
			})
			ai:AddButton({
				Text = "Clean Run",
				Description = "All modifiers off for cleanest unlocks",
				Func = function()
					M("SetModifiers", {})
					A:Notify({ Title = "Modifiers", Description = "Cleared all modifiers", Time = 2 })
				end,
			})
			ai:AddButton({
				Text = "Safe Modifiers",
				Description = "Enables safe modifiers that keep achievements enabled",
				Func = function()
					local aj = j:FindFirstChild("Dictionaries")
					local ak = aj and aj:FindFirstChild("GameModifiers")
					if ak then
						M("SetModifiers", { SafeMax = _T })
					end
					A:Notify({ Title = "Modifiers", Description = "Applied safe achievement modifiers", Time = 2 })
				end,
			})
		end
		do
			local ai = ag:AddGroupbox("Stats, Gear & Stash", "backpack")
			ai:AddDropdown("InvestStats", {
				Text = "Stats To Invest",
				Description = "Pick one or more stats to spread points across",
				Values = D,
				Default = { STR = _T },
				Multi = _T,
				Callback = function(v)
					if type(v) == "table" then
						E.InvestStats = v
					end
				end,
			})
			ai:AddToggle("AutoInvest", {
				Text = "Auto Invest Stats",
				Default = _F,
				Callback = function(aj)
					if aj then
						N("AutoInvest", 1.5, U)
					else
						E.AutoInvest = _F
						K("AutoInvest")
					end
				end,
			})
			ai:AddToggle("AutoEquipBest", {
				Text = "Auto Equip Best",
				Description = "Equips the highest stat total item per slot from inventory",
				Default = _F,
				Callback = function(aj)
					if aj then
						N("AutoEquipBest", 2.0, V)
					else
						E.AutoEquipBest = _F
						K("AutoEquipBest")
					end
				end,
			})
			ai:AddToggle("AutoCraft", {
				Text = "Auto Craft",
				Description = "Crafts every available recipe at rest stops",
				Default = _F,
				Callback = function(aj)
					if aj then
						N("AutoCraft", 1.5, function()
							local pg = z and z:FindFirstChild("PlayerGui")
							local ak = pg and pg:FindFirstChild("CraftingScrollingFrame", _T)
							if ak then
								for _, b in _ip(ak:GetDescendants()) do
									if b:IsA("GuiButton") and b.Visible then
										O(b)
									end
								end
							end
						end)
					else
						E.AutoCraft = _F
						K("AutoCraft")
					end
				end,
			})
			ai:AddToggle("AutoStashGold", {
				Text = "Auto Stash Gold",
				Default = _F,
				Callback = function(aj)
					if aj then
						N("AutoStashGold", 2.0, function()
							M("StashGold")
						end)
					else
						E.AutoStashGold = _F
						K("AutoStashGold")
					end
				end,
			})
			ai:AddToggle("AutoStashItems", {
				Text = "Auto Stash Items",
				Default = _F,
				Callback = function(aj)
					if aj then
						N("AutoStashItems", 2.0, function()
							M("StashItems")
						end)
					else
						E.AutoStashItems = _F
						K("AutoStashItems")
					end
				end,
			})
			ai:AddButton({
				Text = "Randomize Character",
				Description = "Rolls a random face, colors and markings",
				Func = function()
					M("RandomizeCharacter")
				end,
			})
			ai:AddButton({
				Text = "Randomize Class",
				Func = function()
					local aj = C[math.random(1, #C)]
					M("SelectClass", aj)
					A:Notify({ Title = "Class", Description = "Selected " .. aj, Time = 2 })
				end,
			})
		end
		do
			local ai = ah:AddGroupbox("Player, ESP & Server", "server")
			ai:AddToggle("WalkSpeedToggle", {
				Text = "Custom WalkSpeed",
				Default = _F,
				Callback = function(aj)
					E.WalkSpeedEnabled = aj
					K("WalkSpeed")
					if aj then
						F.WalkSpeed = l.Heartbeat:Connect(function()
							local ak = R()
							if ak then
								ak.WalkSpeed = E.WalkSpeed
							end
						end)
					else
						local ak = R()
						if ak then
							ak.WalkSpeed = 16
						end
					end
				end,
			})
			ai:AddSlider("WalkSpeed", {
				Text = "WalkSpeed",
				Default = 24,
				Min = 16,
				Max = 100,
				Decimals = 0,
				Callback = function(v)
					E.WalkSpeed = _tn(v) or 24
				end,
			})
			ai:AddToggle("ESPPlayers", {
				Text = "Player ESP",
				Default = _F,
				Callback = function(v)
					E.ESPPlayers = v
					if v or E.ESPAll then
						N("ESPLoop", 0.8, Y)
					else
						E.ESPLoop = _F
						K("ESPLoop")
						X()
					end
				end,
			})
			ai:AddToggle("ESPAll", {
				Text = "Enemy ESP",
				Default = _F,
				Callback = function(v)
					E.ESPAll = v
					if v or E.ESPPlayers then
						N("ESPLoop", 0.8, Y)
					else
						E.ESPLoop = _F
						K("ESPLoop")
						X()
					end
				end,
			})
			ai:AddToggle("AntiAFK", {
				Text = "Anti AFK",
				Default = _F,
				Callback = function(aj)
					E.AntiAFK = aj
					K("AntiAFK")
					if aj and z and z.Idled then
						F.AntiAFK = z.Idled:Connect(function()
							J("AntiAFK", function()
								y:CaptureController()
								y:ClickButton2(_v2(0, 0))
							end)
						end)
					end
				end,
			})
			ai:AddButton({
				Text = "Rejoin Server",
				Func = function()
					J("Rejoin", function()
						r:TeleportToPlaceInstance(game.PlaceId, game.JobId, z)
					end)
				end,
			})
			ai:AddButton({
				Text = "Server Hop",
				Func = function()
					J("ServerHop", function()
						local aj = _sf(
							"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&excludeFullGames=true&limit=100",
							game.PlaceId
						)
						local ok, ak = _pc(game.HttpGet, game, aj)
						if ok and type(ak) == "string" then
							local al = x:JSONDecode(ak)
							for _, am in _ip((type(al) == "table" and al.data) or {}) do
								if am.id ~= game.JobId and (am.playing or 0) < (am.maxPlayers or 100) then
									r:TeleportToPlaceInstance(game.PlaceId, am.id, z)
									return
								end
							end
						end
						A:Notify({ Title = "Server Hop", Description = "No available server found", Time = 3 })
					end)
				end,
			})
		end
		A:OnUnload(function()
			for k in _pr(E) do
				if type(E[k]) == "boolean" then
					E[k] = _F
				end
			end
			for ai in _pr(F) do
				K(ai)
			end
			X()
			local ai = R()
			if ai then
				ai.WalkSpeed = 16
			end
		end)
		local S =
			{ Unloaded = _F, Connections = F, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = E }
		local function ai(aj, ak)
			if type(E) == "table" and E[aj] ~= nil then
				return E[aj]
			end
			local al = A and A.Flags or {}
			if al[aj] ~= nil then
				return al[aj]
			end
			local am = A and A.Options and A.Options[aj]
			if type(am) == "table" and am.Value ~= nil then
				return am.Value
			end
			return ak
		end
		local aj = {
			CLEAN_SLUG = B,
			Library = A,
			Window = ab,
			Tabs = aa,
			S = S,
			safeCall = J,
			getFlag = ai,
			Players = e,
			ReplicatedStorage = j,
			RunService = l,
			TeleportService = r,
			HttpService = x,
			VirtualUser = y,
			LocalPlayer = z,
			CLASSES = C,
			STAT_NAMES = D,
			State = E,
			Connections = F,
			WarnedTags = G,
			ESPObjects = H,
			GoalLabel = I,
			clearConnection = K,
			findRemote = L,
			fireRemote = M,
			startWorkerLoop = N,
			clickGuiButton = O,
			parseGameSpeed = P,
			getCharacter = Q,
			getHumanoid = R,
			getMyHPPercent = T,
			investStatPoints = U,
			equipBestItems = V,
			runAutoplayStep = W,
			clearESP = X,
			refreshESP = Y,
			getIncompleteAchievements = Z,
			CampaignCategory = ac,
			AutoplayTab = ad,
			PartyTab = ae,
			CharacterCategory = af,
			BuildTab = ag,
			MiscTab = ah,
		}
		do
			local ak = (function()
				return function(al)
					local am = al.Library
					local an = al.Window
					local ao = al.Tabs or {}
					local S = al.S or {}
					local ap = al.State or {}
					local aq = al.Connections or {}
					local ar = al.ESPObjects or {}
					local as = al.Helpers or {}
					local at = al.CLASSES or { "Brawler", "Priest", "Bard", "Ranger", "Mage" }
					local au = al.STAT_NAMES or { "STR", "DEX", "CON", "INT", "WIS", "CHA" }
					local av = al.CLEAN_SLUG or "An_Average_Campaign_Alpha_v0_5_2"
					local aw = al.safeCall
						or function(ax, fn, ...)
							local ok, ay = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:" .. _ts(av) .. "] " .. _ts(ax) .. ": " .. _ts(ay))
							end
							return ok, ay
						end
					local ax = al.getFlag
					local ay = al.clearConnection
					local az = al.parseGameSpeed
					local aA = al.Players
					local aB = al.ReplicatedStorage
					local aC = al.RunService
					local aD = al.TeleportService
					local aE = al.HttpService
					local aF = al.VirtualUser
					local aG = al.LocalPlayer
					local aH = al.HooksExt or {}
					local aI = al.RemotesExt or {}
					local aJ = al.CampaignExt or {}
					local aK = al.Zero or {}
					al.HooksExt = aH
					al.Hooks = al.Hooks or aH
					al.RemotesExt = aI
					al.CampaignExt = aJ
					al.Zero = aK
					al.Helpers = as
					local function aL()
						local gg = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
						if type(gg) == "function" then
							local ok, aM = _pc(gg)
							if ok and type(aM) == "table" then
								return aM
							end
						end
						return al.genv
					end
					local aM = aL()
					local function aN(aO)
						if type(al.Exec) == "table" and _rg(al.Exec, aO) ~= nil then
							return _rg(al.Exec, aO)
						end
						if type(aM) == "table" then
							local gv = _rg(aM, aO)
							if gv ~= nil then
								return gv
							end
						end
						if type(_G) == "table" then
							local g = _rg(_G, aO)
							if g ~= nil then
								return g
							end
						end
						return nil
					end
					local function aO(aP)
						if type(debug) == "table" then
							local dv = _rg(debug, aP)
							if dv ~= nil then
								return dv
							end
						end
						return aN(aP)
					end
					local aP = {
						hookmetamethod = aN("hookmetamethod"),
						hookfunction = aN("hookfunction") or aN("replaceclosure") or aN("detourfunction"),
						getgc = aN("getgc") or aN("get_gc_objects"),
						filtergc = aN("filtergc"),
						getconnections = aN("getconnections") or aN("get_signal_cons"),
						newcclosure = aN("newcclosure") or aN("newlclosure") or function(fn)
							return fn
						end,
						checkcaller = aN("checkcaller") or function()
							return _F
						end,
						islclosure = aN("islclosure") or aN("is_l_closure") or function()
							return _T
						end,
						iscclosure = aN("iscclosure") or aN("is_c_closure") or function()
							return _F
						end,
						getnamecallmethod = aN("getnamecallmethod") or aN("get_namecall_method"),
						getrawmetatable = aN("getrawmetatable") or aO("getmetatable"),
						setreadonly = aN("setreadonly") or aN("set_readonly"),
						isreadonly = aN("isreadonly") or aN("is_readonly"),
						getnilinstances = aN("getnilinstances"),
						fireproximityprompt = aN("fireproximityprompt"),
						firetouchinterest = aN("firetouchinterest"),
						fireclickdetector = aN("fireclickdetector"),
						firesignal = aN("firesignal"),
						replicatesignal = aN("replicatesignal"),
						getthreadidentity = aN("getthreadidentity") or aN("getidentity"),
						setthreadidentity = aN("setthreadidentity") or aN("set_thread_identity") or aN(
							"setthreadcontext"
						),
						getcallingscript = aN("getcallingscript"),
						getscriptclosure = aN("getscriptclosure") or aN("getscriptfunction"),
						cloneref = aN("cloneref") or aN("clonereference") or function(aQ)
							return aQ
						end,
						gethui = aN("gethui") or aN("get_hidden_gui"),
						request = aN("request") or aN("http_request"),
						queue_on_teleport = aN("queue_on_teleport") or aN("queueonteleport"),
						setclipboard = aN("setclipboard") or aN("toclipboard"),
						setfpscap = aN("setfpscap"),
						loadstring = aN("loadstring"),
						writefile = aN("writefile"),
						readfile = aN("readfile"),
						isfile = aN("isfile"),
						delfile = aN("delfile"),
						makefolder = aN("makefolder"),
						isfolder = aN("isfolder"),
						listfiles = aN("listfiles"),
						getcustomasset = aN("getcustomasset"),
						getconstants = aO("getconstants"),
						getupvalues = aO("getupvalues"),
						getupvalue = aO("getupvalue"),
						setupvalue = aO("setupvalue"),
						getinfo = aO("getinfo"),
						identifyexecutor = aN("identifyexecutor") or aN("getexecutorname"),
					}
					local function aQ(aR)
						if _tf(aR) ~= "Instance" then
							return aR
						end
						local ok, aS = _pc(aP.cloneref, aR)
						if ok and _tf(aS) == "Instance" then
							return aS
						end
						return aR
					end
					local aR = {}
					local function aS(aT)
						if aR[aT] ~= nil then
							return aR[aT]
						end
						if not game or type(game.GetService) ~= "function" then
							return nil
						end
						local ok, aU = _pc(game.GetService, game, aT)
						if ok and aU ~= nil then
							local aV = aQ(aU)
							aR[aT] = aV
							return aV
						end
						return nil
					end
					local aT = aS("CoreGui")
					local aU = aS("StarterGui")
					local aV = aS("TweenService")
					local aW = aS("UserInputService")
					local aX = aS("ProximityPromptService")
					local aY = aS("CollectionService")
					local aZ = aS("PathfindingService")
					local a0 = aS("GuiService")
					local a1 = aS("MarketplaceService")
					local a2 = aS("Stats")
					local a3 = aS("Debris")
					local a4 = aS("TextChatService")
					local function a5()
						if type(os) == "table" and type(os.clock) == "function" then
							return os.clock()
						end
						return tick()
					end
					local function a6(a7, a8, a9, a_)
						if am and type(am.Notify) == "function" then
							local ok = _pc(
								am.Notify,
								am,
								{ Title = _ts(a7 or "Katalyst"), Description = _ts(a8 or ""), Time = _tn(a9) or 3, Type = a_ }
							)
							if ok then
								return
							end
							_pc(am.Notify, am, _ts(a8 or a7 or ""), _tn(a9) or 3)
						end
					end
					S.Hooks = S.Hooks or {}
					local a7 = S.Hooks
					a7.Originals = a7.Originals or {}
					a7.Installed = a7.Installed or {}
					a7.DisabledConnections = a7.DisabledConnections or {}
					a7.BypassLogs = a7.BypassLogs or {}
					a7.BanRemotes = a7.BanRemotes or {}
					a7.ModuleConns = a7.ModuleConns or {}
					a7.PatchedGCTables = a7.PatchedGCTables or {}
					a7.PatchedClosures = a7.PatchedClosures or {}
					a7.ZeroTracked = a7.ZeroTracked
						or { Instances = {}, Connections = {}, Cleanups = {}, LoopTokens = {}, ESP = {}, ActiveLoopId = 0 }
					a7.CampaignESP = a7.CampaignESP or {}
					a7.StartNotifiedRunId = a7.StartNotifiedRunId or nil
					a7.LastAutoReadyAt = a7.LastAutoReadyAt or 0
					a7.LastChestInteractAt = a7.LastChestInteractAt or 0
					a7.LastDoorInteractAt = a7.LastDoorInteractAt or 0
					a7.LastKickNotifyAt = a7.LastKickNotifyAt or 0
					S.Remotes = S.Remotes
						or {
							Cache = {},
							Catalog = {},
							LastSent = {},
							LastReplies = {},
							TrafficLog = {},
							MaxTrafficEntries = 200,
							FolderWatcher = nil,
							Listeners = {},
						}
					S.Movement = S.Movement
						or {
							ActiveToken = 0,
							GlideActive = _F,
							NoclipActive = _F,
							CachedChar = nil,
							CachedParts = {},
							SavedCanCollide = {},
							LastScanAt = 0,
						}
					S.Modules = S.Modules or { Registry = {}, Loaded = {}, SharedHelpers = {} }
					local function a8(a9, a_)
						if not a_ then
							return nil
						end
						local ba = a7.ModuleConns[a9]
						if ba then
							_pc(function()
								ba:Disconnect()
							end)
						end
						a7.ModuleConns[a9] = a_
						return a_
					end
					local function a9(a_)
						local ba = a7.ModuleConns[a_]
						if ba then
							_pc(function()
								ba:Disconnect()
							end)
							a7.ModuleConns[a_] = nil
						end
					end
					local function a_(ba)
						if not ba then
							return
						end
						if
							_tf(ba) == "RBXScriptConnection" or (
								type(ba) == "table" and type(ba.Disconnect) == "function"
							)
						then
							_pc(function()
								ba:Disconnect()
							end)
						end
					end
					local function ba(bc)
						_tin(a7.BypassLogs, _sf("[%.2f] %s", a5(), _ts(bc)))
						if #a7.BypassLogs > 250 then
							_trm(a7.BypassLogs, 1)
						end
					end
					local function bc(bd)
						if not am or type(bd) ~= "string" or bd == "" then
							return _F
						end
						local be = (type(am.Options) ~= "table") or (am.Options[bd] == nil)
						local bf = (not am.Toggles) or (am.Toggles[bd] == nil)
						return be and bf
					end
					local function bd(be, bf)
						if type(ax) == "function" then
							local ok, bh = _pc(ax, be, bf)
							if ok and bh ~= nil then
								return bh
							end
						end
						if am then
							if type(am.Toggles) == "table" and am.Toggles[be] ~= nil then
								local t = am.Toggles[be]
								if type(t) == "table" and t.Value ~= nil then
									return t.Value
								end
								return t
							end
							if type(am.Options) == "table" and am.Options[be] ~= nil then
								local o = am.Options[be]
								if type(o) == "table" and o.Value ~= nil then
									return o.Value
								end
								return o
							end
						end
						if ap[be] ~= nil then
							return ap[be]
						end
						return bf
					end
					local function be(bf, bh)
						if not am or type(bh) ~= "function" then
							return _F
						end
						local bi = nil
						if type(am.Toggles) == "table" and am.Toggles[bf] ~= nil then
							bi = am.Toggles[bf]
						elseif type(am.Options) == "table" and am.Options[bf] ~= nil then
							bi = am.Options[bf]
						end
						if type(bi) ~= "table" then
							return _F
						end
						if type(bi.OnChanged) == "function" then
							local ok = _pc(bi.OnChanged, bi, function(bj)
								aw("FlagChange:" .. _ts(bf), bh, bj)
							end)
							if ok then
								return _T
							end
						end
						if type(bi.Callback) == "function" then
							local bj = bi.Callback
							bi.Callback = function(bk, ...)
								local bl = bj(bk, ...)
								aw("FlagChange:" .. _ts(bf), bh, bk)
								return bl
							end
							return _T
						end
						return _F
					end
					local bf = {
						{ name = "writefile", fn = aP.writefile },
						{ name = "readfile", fn = aP.readfile },
						{ name = "isfile", fn = aP.isfile },
						{ name = "makefolder", fn = aP.makefolder },
						{ name = "delfile", fn = aP.delfile },
						{ name = "listfiles", fn = aP.listfiles },
						{ name = "getcustomasset", fn = aP.getcustomasset },
						{ name = "loadstring", fn = aP.loadstring },
						{ name = "hookmetamethod", fn = aP.hookmetamethod },
						{ name = "getnamecallmethod", fn = aP.getnamecallmethod },
						{ name = "newcclosure", fn = aP.newcclosure },
						{ name = "checkcaller", fn = aP.checkcaller },
						{ name = "getconnections", fn = aP.getconnections },
						{ name = "cloneref", fn = aP.cloneref },
						{ name = "gethui", fn = aP.gethui },
						{ name = "setclipboard", fn = aP.setclipboard },
						{ name = "setfpscap", fn = aP.setfpscap },
						{ name = "request", fn = aP.request },
					}
					function aH.getCompatibilityReport()
						local bh =
							{ executor = "Unknown", supported = {}, missing = {}, supportedCount = 0, totalCount = #bf }
						if type(aP.identifyexecutor) == "function" then
							local bi, bj, bk = _pc(aP.identifyexecutor)
							if bi and bj then
								bh.executor = _ts(bj) .. (bk and (" " .. _ts(bk)) or "")
							end
						end
						for _, bi in _ip(bf) do
							if type(bi.fn) == "function" then
								bh.supported[bi.name] = _T
								bh.supportedCount += 1
							else
								bh.supported[bi.name] = _F
								_tin(bh.missing, bi.name)
							end
						end
						return bh
					end
					aH.Exec = aP
					aH.resolveExec = aN
					aH.clonerefSafe = aQ
					aH.getServiceSafe = aS
					aH.nowTime = a5
					aH.notifySafe = a6
					aH.trackModConn = a8
					aH.clearModConn = a9
					aH.safeDisconnect = a_
					aH.logBypass = ba
					aH.canAddFlag = bc
					aH.resolveFlagValue = bd
					aH.hookFlagChange = be
					local bh
					local bi
					local bj
					local bk
					local bl
					local bm
					local bn
					local bo
					local bq
					local br
					do
						bh = function(bs, bt)
							if _tf(bs) ~= "Instance" or not bs.Parent then
								return _F
							end
							local bu = bs:IsA("ProximityPrompt") and bs
								or bs:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not bu or not bu.Parent then
								return _F
							end
							local bw, bx = _pc(function()
								return bu.Enabled
							end)
							if bw and not bx then
								return _F
							end
							local by = bu.HoldDuration
							if bt ~= _F then
								_pc(function()
									bu.HoldDuration = 0
								end)
							end
							local bz = _F
							if type(aP.fireproximityprompt) == "function" then
								local bA = _pc(aP.fireproximityprompt, bu, 0)
								if bA then
									bz = _T
								else
									local bB = _pc(aP.fireproximityprompt, bu)
									if bB then
										bz = _T
									end
								end
							end
							if not bz then
								local bA = _pc(function()
									bu:InputHoldBegin()
									_tkw(0.05)
									bu:InputHoldEnd()
								end)
								if bA then
									bz = _T
								end
							end
							if bt ~= _F then
								_tkd(0.06, function()
									if bu and bu.Parent then
										_pc(function()
											bu.HoldDuration = by
										end)
									end
								end)
							end
							return bz
						end
						bi = function(bs, bt)
							if _tf(bs) ~= "Instance" or not bs.Parent then
								return _F
							end
							local bu = bs:IsA("ClickDetector") and bs or bs:FindFirstChildWhichIsA("ClickDetector", _T)
							if not bu or not bu.Parent then
								return _F
							end
							if type(aP.fireclickdetector) == "function" then
								local bw = _pc(aP.fireclickdetector, bu, _tn(bt) or 0)
								if bw then
									return _T
								end
								local bx = _pc(aP.fireclickdetector, bu)
								if bx then
									return _T
								end
							end
							if type(aP.getconnections) == "function" then
								local bw = _pc(function()
									for _, bx in _ip(aP.getconnections(bu.MouseClick)) do
										if bx and type(bx.Fire) == "function" then
											bx:Fire(aG)
										elseif bx and type(bx.Function) == "function" then
											_tks(bx.Function, aG)
										end
									end
								end)
								if bw then
									return _T
								end
							end
							return _F
						end
						bj = function(bs, bt)
							local bu = bt
							if not bu then
								local bw = aG and aG.Character
								bu = bw
									and (
										bw:FindFirstChild("HumanoidRootPart")
										or bw.PrimaryPart
										or bw:FindFirstChildWhichIsA("BasePart")
									)
							end
							if _tf(bu) ~= "Instance" or _tf(bs) ~= "Instance" then
								return _F
							end
							local bw = bs:IsA("BasePart") and bs or bs:FindFirstChildWhichIsA("BasePart", _T)
							if not bw or not bw.Parent or not bu.Parent then
								return _F
							end
							if type(aP.firetouchinterest) ~= "function" then
								return _F
							end
							local bx = _pc(function()
								aP.firetouchinterest(bu, bw, 0)
								_tkw()
								aP.firetouchinterest(bu, bw, 1)
							end)
							return bx == _T
						end
						bk = function(bs, ...)
							if not bs then
								return _F
							end
							local bt = table.pack(...)
							if type(aP.firesignal) == "function" then
								local ok = _pc(function()
									aP.firesignal(bs, table.unpack(bt, 1, bt.n))
								end)
								if ok then
									return _T
								end
							end
							if type(aP.replicatesignal) == "function" then
								local bu = _pc(function()
									aP.replicatesignal(bs, table.unpack(bt, 1, bt.n))
								end)
								if bu then
									return _T
								end
							end
							if type(aP.getconnections) == "function" then
								local bu = _pc(function()
									for _, bw in _ip(aP.getconnections(bs)) do
										if bw and type(bw.Fire) == "function" then
											bw:Fire(table.unpack(bt, 1, bt.n))
										elseif bw and type(bw.Function) == "function" then
											_tks(bw.Function, table.unpack(bt, 1, bt.n))
										end
									end
								end)
								if bu then
									return _T
								end
							end
							return _F
						end
						bl = function(bs)
							if _tf(bs) ~= "Instance" or not bs:IsA("GuiButton") then
								return _F
							end
							local bt, bu = _pc(function()
								return bs.Visible
							end)
							if bt and not bu then
								return _F
							end
							if bk(bs.MouseButton1Click) then
								return _T
							end
							if bk(bs.Activated) then
								return _T
							end
							return _F
						end
						function aH.createModuleLoader(bs)
							local bt = {}
							local bu = {}
							local bw = {}
							local bx = {}
							local by = {}
							local function bz(bA)
								local bB = bt[bA]
								if bB ~= nil then
									if bB == bu or bB == bw then
										return nil
									end
									return bB
								end
								local bC = bx[bA]
								if not bC then
									if type(bs) == "function" then
										return bs(bA)
									end
									local bD = type(bA) == "string" and ('"' .. bA .. '"') or _ts(bA)
									error("Tried to require " .. bD .. ", but no such module has been registered")
								end
								bt[bA] = bu
								local bD = bC(bz, bt, by, bx)
								if bD ~= nil then
									bt[bA] = bD
								else
									bt[bA] = bw
								end
								return bD
							end
							return bz, bt, by, bx
						end
						local bs, bt, bu, bw = aH.createModuleLoader(nil)
						S.Modules.Loaded = bt
						S.Modules.SharedHelpers = bu
						S.Modules.Registry = bw
						bm = function(bx, fn)
							if type(bx) == "string" and type(fn) == "function" then
								bw[bx] = fn
								bt[bx] = nil
								return _T
							end
							return _F
						end
						bn = function(bx)
							return bs(bx)
						end
						function aH.createAsyncRequireBridge(bx)
							local by = 8
							if type(aP.getthreadidentity) == "function" then
								local bz, bA = _pc(aP.getthreadidentity)
								if bz and type(bA) == "number" then
									by = bA
								end
							end
							local bz = type(bx) == "function" and bx or require
							return {
								require = function(...)
									local bA = table.pack(...)
									local bB = {}
									local bC = _F
									local bD = nil
									_tks(function()
										if type(aP.setthreadidentity) == "function" then
											_pc(aP.setthreadidentity, by)
										end
										local bE = table.pack(_pc(bz, table.unpack(bA, 1, bA.n)))
										if bE[1] then
											for i = 2, bE.n do
												bB[i - 1] = bE[i]
											end
											bB.n = bE.n - 1
										else
											bD = bE[2]
										end
										bC = _T
									end)
									local t0 = a5()
									while not bC and (a5() - t0) < 12 do
										_tkw()
									end
									if bD ~= nil then
										return nil, bD
									end
									if not bC then
										return nil, "require_timeout"
									end
									return table.unpack(bB, 1, bB.n or 0)
								end,
							}
						end
						bo = function(bx)
							if _tf(bx) ~= "Instance" or not bx:IsA("ModuleScript") then
								return nil
							end
							local by, bz = _pc(require, bx)
							if by then
								return bz
							end
							local bA = aH.createAsyncRequireBridge(require)
							local bB = bA.require(bx)
							return bB
						end
						bq = function(bx)
							local by = {}
							if type(aP.getgc) ~= "function" or type(aP.getconstants) ~= "function" then
								return by
							end
							local bz, gc = _pc(aP.getgc, _F)
							if not bz or type(gc) ~= "table" then
								return by
							end
							for _, bA in _ip(gc) do
								if type(bA) == "function" and aP.islclosure(bA) then
									local bB, bC = _pc(aP.getconstants, bA)
									if bB and type(bC) == "table" then
										local bD = _T
										for _, bE in _ip(bx) do
											if not _tfd(bC, bE) then
												bD = _F
												break
											end
										end
										if bD then
											_tin(by, { fn = bA, constants = bC })
										end
									end
								end
							end
							return by
						end
						br = function(bx)
							local by = {}
							if type(aP.getgc) ~= "function" then
								return by
							end
							local bz, gc = _pc(aP.getgc, _T)
							if not bz or type(gc) ~= "table" then
								return by
							end
							for _, bA in _ip(gc) do
								if type(bA) == "table" then
									local bB = _T
									for _, k in _ip(bx) do
										if _rg(bA, k) == nil then
											bB = _F
											break
										end
									end
									if bB then
										_tin(by, bA)
									end
								end
							end
							return by
						end
						aH.firePrompt = bh
						aH.fireClick = bi
						aH.fireTouch = bj
						aH.fireSignal = bk
						aH.clickGuiButton = bl
						aH.registerModule = bm
						aH.requireModule = bn
						aH.safeRequire = bo
						aH.scanGCFunctionsByConstants = bq
						aH.scanGCTablesByKeys = br
					end
					local bs
					local bt
					local bu
					local bw
					local bx
					local by
					do
						local function bz(bA, bB, bC, bD, bE)
							local bF = S.Remotes.TrafficLog
							_tin(bF, { t = a5(), dir = bA, name = _ts(bB), method = _ts(bC), args = bD, reply = bE })
							local bG = _tn(S.Remotes.MaxTrafficEntries) or 200
							while #bF > bG do
								_trm(bF, 1)
							end
						end
						bs = function()
							if not aB then
								return nil
							end
							return aB:FindFirstChild("Remotes")
								or aB:FindFirstChild("Events")
								or aB:FindFirstChild("Network")
						end
						bt = function(bA, bB)
							if type(bA) ~= "string" or bA == "" then
								return nil
							end
							local bC = S.Remotes.Cache[bA]
							if _tf(bC) == "Instance" and bC.Parent then
								return bC
							end
							S.Remotes.Cache[bA] = nil
							local bD = bs()
							if bD then
								local bE = bD:FindFirstChild(bA)
								if
									bE
									and (
										bE:IsA("RemoteEvent")
										or bE:IsA("RemoteFunction")
										or bE:IsA("UnreliableRemoteEvent")
										or bE:IsA("BindableEvent")
										or bE:IsA("BindableFunction")
									)
								then
									S.Remotes.Cache[bA] = bE
									return bE
								end
							end
							if aB then
								local bE = aB:FindFirstChild(bA, _T)
								if
									bE
									and (
										bE:IsA("RemoteEvent")
										or bE:IsA("RemoteFunction")
										or bE:IsA("UnreliableRemoteEvent")
									)
								then
									S.Remotes.Cache[bA] = bE
									return bE
								end
							end
							if type(bB) == "number" and bB > 0 and bD then
								local bE, bF = _pc(bD.WaitForChild, bD, bA, bB)
								if bE and _tf(bF) == "Instance" then
									S.Remotes.Cache[bA] = bF
									return bF
								end
							end
							return nil
						end
						by = function()
							local bA = {}
							if not aB then
								return bA
							end
							local bB = {}
							local bC = bs()
							if bC then
								_tin(bB, bC)
							end
							_tin(bB, aB)
							for _, bD in _ip(bB) do
								for _, bE in _ip(bD:GetDescendants()) do
									if
										bE:IsA("RemoteEvent")
										or bE:IsA("RemoteFunction")
										or bE:IsA("UnreliableRemoteEvent")
									then
										if not bA[bE.Name] then
											bA[bE.Name] = bE
											S.Remotes.Cache[bE.Name] = bE
										end
									end
								end
							end
							S.Remotes.Catalog = bA
							if bC and not S.Remotes.FolderWatcher then
								S.Remotes.FolderWatcher = a8(
									"RemoteFolderWatcher",
									bC.ChildAdded:Connect(function(bD)
										if
											bD:IsA("RemoteEvent")
											or bD:IsA("RemoteFunction")
											or bD:IsA("UnreliableRemoteEvent")
										then
											S.Remotes.Cache[bD.Name] = bD
											S.Remotes.Catalog[bD.Name] = bD
										end
									end)
								)
							end
							return bA
						end
						bu = function(bA, ...)
							local bB = bt(bA)
							if not bB then
								return _F, "remote_missing"
							end
							local bC = table.pack(...)
							if bB:IsA("RemoteEvent") or bB:IsA("UnreliableRemoteEvent") then
								S.Remotes.LastSent[bA] = { t = a5(), args = bC }
								if ap.RemoteSpyEnabled then
									bz("OUT", bA, "FireServer", bC, nil)
								end
								local ok, bD = aw("Remote:" .. bA, bB.FireServer, bB, table.unpack(bC, 1, bC.n))
								return ok, bD
							elseif bB:IsA("BindableEvent") then
								local ok, bD = aw("Bindable:" .. bA, bB.Fire, bB, table.unpack(bC, 1, bC.n))
								return ok, bD
							end
							return _F, "wrong_remote_class"
						end
						bw = function(bA, ...)
							local bB = bt(bA)
							if not bB then
								return _F, nil
							end
							local bC = table.pack(...)
							if bB:IsA("RemoteFunction") then
								S.Remotes.LastSent[bA] = { t = a5(), args = bC }
								local ok, bD = aw("Invoke:" .. bA, bB.InvokeServer, bB, table.unpack(bC, 1, bC.n))
								if ok then
									S.Remotes.LastReplies[bA] = { t = a5(), value = bD }
								end
								if ap.RemoteSpyEnabled then
									bz("INVOKE", bA, "InvokeServer", bC, bD)
								end
								return ok, bD
							elseif bB:IsA("BindableFunction") then
								local ok, bD = aw("BindableInvoke:" .. bA, bB.Invoke, bB, table.unpack(bC, 1, bC.n))
								return ok, bD
							end
							return _F, nil
						end
						bx = function(bA, fn)
							if type(bA) ~= "string" or type(fn) ~= "function" then
								return nil
							end
							local bB = bt(bA)
							if not bB or not bB:IsA("RemoteEvent") then
								return nil
							end
							local bC = "Listen_" .. bA .. "_" .. _ts(#(S.Remotes.Listeners[bA] or {}) + 1)
							local bD = a8(
								bC,
								bB.OnClientEvent:Connect(function(...)
									if ap.RemoteSpyEnabled then
										bz("IN", bA, "OnClientEvent", table.pack(...), nil)
									end
									aw("RemoteListen:" .. bA, fn, ...)
								end)
							)
							S.Remotes.Listeners[bA] = S.Remotes.Listeners[bA] or {}
							_tin(S.Remotes.Listeners[bA], bD)
							return bD
						end
						aI.getRemotesFolder = bs
						aI.resolve = bt
						aI.send = bu
						aI.invoke = bw
						aI.listen = bx
						aI.scanAll = by
						aI.recordTraffic = bz
						aI.KnownNames = {
							"Ready",
							"ReplayEvent",
							"SceneEvent",
							"VotingEvent",
							"CreateParty",
							"StartGame",
							"LeaveParty",
							"SetModifiers",
							"InvestStat",
							"EquipItem",
							"StashGold",
							"StashItems",
							"RandomizeCharacter",
							"SelectClass",
							"GetAchievements",
							"RandClass",
						}
						function aI.Ready()
							return bu("Ready")
						end
						function aI.Replay()
							return bu("ReplayEvent")
						end
						function aI.SceneVote(bA)
							local bB = _tn(bA) or 1
							return bu("SceneEvent", bB)
						end
						function aI.EncounterVote(bA)
							local bB = bA or bd("EncounterPriority", "First Option")
							return bu("VotingEvent", bB)
						end
						function aI.CreateParty(bA)
							local bB = type(bA) == "table" and bA or {}
							local bC = bB.GameSpeed or bd("GameSpeed", "1x")
							local bD = type(bC) == "number" and bC
								or (type(az) == "function" and az(bC))
								or _tn(_smt(_ts(bC or "1x"), "(%d+)"))
								or 1
							local bE = {
								PartySize = _tn(bB.PartySize or bd("PartySize", 1)) or 1,
								FriendsOnly = (bB.FriendsOnly ~= nil and bB.FriendsOnly or bd("FriendsOnly", _F)) == _T,
								StashCraft = (bB.StashCraft ~= nil and bB.StashCraft or bd("StashCraft", _F)) == _T,
								GameSpeed = bD,
							}
							return bu("CreateParty", bE)
						end
						function aI.StartGame()
							return bu("StartGame")
						end
						function aI.LeaveParty()
							return bu("LeaveParty")
						end
						function aI.SetModifiers(bA)
							local bB = type(bA) == "table" and bA or {}
							return bu("SetModifiers", bB)
						end
						function aI.InvestStat(bA)
							if not aG then
								return _F, "no_local_player"
							end
							local bB = aG:GetAttribute("StatPoints")
							if type(bB) ~= "number" or bB <= 0 then
								return _F, "no_stat_points"
							end
							local bC = type(bA) == "table" and bA or bd("InvestStats", {})
							if type(bC) ~= "table" then
								return _F, "invalid_stats_map"
							end
							local bD = {}
							for bE, bF in _pr(bC) do
								if bF then
									_tin(bD, bE)
								end
							end
							if #bD == 0 then
								return _F, "no_stats_selected"
							end
							table.sort(bD)
							local bE = _mf(bB / #bD)
							local bF = bB - bE * #bD
							local bG = {}
							for bH, bI in _ip(bD) do
								bG[bI] = bE + (bH <= bF and 1 or 0)
							end
							return bu("InvestStat", bG)
						end
						function aI.EquipItem(bA)
							if type(bA) ~= "string" or bA == "" then
								return _F, "invalid_item"
							end
							return bu("EquipItem", bA)
						end
						function aI.StashGold(bA)
							if bA ~= nil then
								return bu("StashGold", bA)
							end
							return bu("StashGold")
						end
						function aI.StashItems(bA)
							if bA ~= nil then
								return bu("StashItems", bA)
							end
							return bu("StashItems")
						end
						function aI.RandomizeCharacter()
							return bu("RandomizeCharacter")
						end
						function aI.SelectClass(bA)
							local bB = bA
							if type(bB) ~= "string" or bB == "" then
								bB = at[math.random(1, #at)]
							end
							return bu("SelectClass", bB)
						end
						function aI.GetAchievements()
							local ok, bA = bw("GetAchievements")
							if ok then
								return bA
							end
							return nil
						end
					end
					do
						local bz = {
							"anticheat",
							"anti_cheat",
							"exploit",
							"detect",
							"ban",
							"kick",
							"punish",
							"flag",
							"report",
							"suspicious",
							"cheatlog",
							"aclog",
						}
						local function bA(bB)
							if _tf(bB) ~= "Instance" then
								return _F
							end
							if
								not (
									bB:IsA("RemoteEvent")
									or bB:IsA("RemoteFunction")
									or bB:IsA("UnreliableRemoteEvent")
								)
							then
								return _F
							end
							local bC = _slw(bB.Name)
							for _, bD in _ip(bz) do
								if _sfi(bC, bD, 1, _T) then
									return _T
								end
							end
							return _F
						end
						function aH.scanBanRemotes()
							a7.BanRemotes = {}
							if not aB then
								return a7.BanRemotes
							end
							local bB = 0
							for _, bC in _ip(aB:GetDescendants()) do
								if bA(bC) then
									a7.BanRemotes[bC] = bC.Name
									bB += 1
								end
							end
							ba("scanBanRemotes found " .. _ts(bB) .. " candidate(s)")
							return a7.BanRemotes
						end
						function aH.disableKickConnections()
							if type(aP.getconnections) ~= "function" then
								return 0
							end
							local bB = 0
							local bC = {}
							if aG then
								_tin(bC, { label = "LocalPlayer.AncestryChanged", sig = aG.AncestryChanged })
							end
							local sc = aS("ScriptContext")
							if sc then
								_pc(function()
									_tin(bC, { label = "ScriptContext.Error", sig = sc.Error })
								end)
							end
							local bD = a0
							if bD then
								_pc(function()
									_tin(bC, { label = "GuiService.ErrorMessageChanged", sig = bD.ErrorMessageChanged })
								end)
							end
							for _, bE in _ip(bC) do
								local bF, bG = _pc(aP.getconnections, bE.sig)
								if bF and type(bG) == "table" then
									for _, bH in _ip(bG) do
										local fn = bH and bH.Function
										local bI = _F
										if type(fn) == "function" and type(aP.getconstants) == "function" then
											local bJ, bK = _pc(aP.getconstants, fn)
											if bJ and type(bK) == "table" then
												for _, c in _ip(bK) do
													if type(c) == "string" then
														local lc = _slw(c)
														if
															lc == "kick"
															or lc:find("anticheat", 1, _T)
															or lc:find("tamper", 1, _T)
														then
															bI = _T
															break
														end
													end
												end
											end
										end
										if bI and bH and type(bH.Disable) == "function" then
											local bJ = _pc(bH.Disable, bH)
											if bJ then
												_tin(a7.DisabledConnections, bH)
												bB += 1
												ba("Disabled connection on " .. bE.label)
											end
										end
									end
								end
							end
							return bB
						end
						local function bB(bC)
							ba("Blocked a kick: " .. _ts(bC or "Kicked (no reason given)"))
							local bD = a5()
							if (bD - (a7.LastKickNotifyAt or 0)) > 2.0 then
								a7.LastKickNotifyAt = bD
								a6("Anti Kick", "Blocked a kick (" .. _ts(bC or "no reason given") .. ")", 3)
							end
						end
						function aH.installNamecallHook()
							if a7.Installed.Namecall then
								return _T
							end
							if type(aP.getnamecallmethod) ~= "function" then
								return _F, "getnamecallmethod_missing"
							end
							local function bC(bD)
								return aP.newcclosure(function(self, ...)
									local bE = _ts(aP.getnamecallmethod())
									local bF = _slw(bE)
									local bG = aP.checkcaller()
									if ap.AntiKick and not S.Unloaded and not bG then
										if self == aG and bF == "kick" then
											local bH = _sl(1, ...)
											bB(bH)
											return nil
										end
										if (bE == "FireServer" or bE == "InvokeServer") and a7.BanRemotes[self] then
											ba("Blocked suspicious ban/kick remote: " .. _ts(a7.BanRemotes[self]))
											if bE == "InvokeServer" then
												return nil
											end
											return nil
										end
									end
									if ap.RemoteSpyEnabled and not S.Unloaded and _tf(self) == "Instance" then
										if bE == "FireServer" or bE == "InvokeServer" then
											aI.recordTraffic("OUT_HOOK", self.Name, bE, table.pack(...), nil)
										end
									end
									return bD(self, ...)
								end)
							end
							if type(aP.hookmetamethod) == "function" then
								local bD
								local bE = _pc(function()
									bD = aP.hookmetamethod(
										game,
										"__namecall",
										bC(function(...)
											return bD(...)
										end)
									)
								end)
								if bE and type(bD) == "function" then
									a7.Originals.NamecallHook = bD
									a7.Installed.Namecall = _T
									ba("Installed __namecall hook via hookmetamethod")
									return _T
								end
							end
							if type(aP.getrawmetatable) == "function" and type(aP.setreadonly) == "function" then
								local bD, mt = _pc(aP.getrawmetatable, game)
								if bD and type(mt) == "table" and type(mt.__namecall) == "function" then
									local bE = mt.__namecall
									local bF = bC(bE)
									local bG = _pc(function()
										aP.setreadonly(mt, _F)
										mt.__namecall = bF
										aP.setreadonly(mt, _T)
									end)
									if bG then
										a7.Originals.NamecallRaw = bE
										a7.Installed.Namecall = _T
										ba("Installed __namecall hook via rawmetatable")
										return _T
									end
								end
							end
							return _F, "namecall_hook_unavailable"
						end
						function aH.installKickHook()
							if a7.Installed.KickFunc then
								return _T
							end
							if type(aP.hookfunction) ~= "function" or not aG then
								return _F, "hookfunction_unavailable"
							end
							local bC = aG.Kick
							if type(bC) ~= "function" then
								return _F, "kick_not_function"
							end
							local bD
							local bE = _pc(function()
								bD = aP.hookfunction(
									bC,
									aP.newcclosure(function(self, bF, ...)
										if ap.AntiKick and not S.Unloaded and self == aG and not aP.checkcaller() then
											bB(bF)
											return nil
										end
										return bD(self, bF, ...)
									end)
								)
							end)
							if bE and type(bD) == "function" then
								a7.Originals.KickFunc = bD
								a7.Installed.KickFunc = _T
								ba("Installed LocalPlayer.Kick hookfunction")
								return _T
							end
							return _F, "kick_hook_failed"
						end
						function aH.installIndexHook()
							if a7.Installed.Index then
								return _T
							end
							if type(aP.hookmetamethod) ~= "function" then
								return _F, "hookmetamethod_unavailable"
							end
							local bC
							local bD = _pc(function()
								bC = aP.hookmetamethod(
									game,
									"__index",
									aP.newcclosure(function(self, bE, ...)
										if
											ap.SpoofWalkSpeed
											and ap.WalkSpeedEnabled
											and not S.Unloaded
											and not aP.checkcaller()
										then
											if
												bE == "WalkSpeed"
												and _tf(self) == "Instance"
												and self:IsA("Humanoid")
											then
												local bF = aG and aG.Character
												if bF and self:IsDescendantOf(bF) then
													return 16
												end
											end
										end
										return bC(self, bE, ...)
									end)
								)
							end)
							if bD and type(bC) == "function" then
								a7.Originals.IndexHook = bC
								a7.Installed.Index = _T
								ba("Installed __index WalkSpeed spoof hook")
								return _T
							end
							return _F, "index_hook_failed"
						end
						function aH.installRequireHook(bC)
							if a7.Installed.RequireHook then
								return _T
							end
							if type(aP.hookfunction) ~= "function" or type(require) ~= "function" then
								return _F, "hookfunction_unavailable"
							end
							local bD
							local bE = _pc(function()
								bD = aP.hookfunction(
									require,
									aP.newcclosure(function(bF, ...)
										local bG = table.pack(bD(bF, ...))
										if type(bC) == "function" and not S.Unloaded then
											_pc(bC, bF, bG[1])
										end
										return table.unpack(bG, 1, bG.n)
									end)
								)
							end)
							if bE and type(bD) == "function" then
								a7.Originals.RequireFunc = bD
								a7.Installed.RequireHook = _T
								ba("Installed require hookfunction")
								return _T
							end
							return _F, "require_hook_failed"
						end
						function aH.scanCampaignGCState()
							local bC = { turnControllers = {}, modifierTables = {}, kickClosures = {} }
							local bD = bq({ "TurnScrollingFrame" })
							for _, bE in _ip(bD) do
								_tin(bC.turnControllers, bE)
							end
							local bE = br({ "PrestigeGain", "CealtGain" })
							for _, bF in _ip(bE) do
								_tin(bC.modifierTables, bF)
							end
							local bF = bq({ "Kick" })
							for _, bG in _ip(bF) do
								_tin(bC.kickClosures, bG)
							end
							a7.LastGCScan = bC
							ba(
								_sf(
									"GC scan: %d turn closures, %d modifier tables, %d kick closures",
									#bC.turnControllers,
									#bC.modifierTables,
									#bC.kickClosures
								)
							)
							return bC
						end
						function aH.installAntiKickAll()
							aH.scanBanRemotes()
							aH.disableKickConnections()
							local bC = aH.installNamecallHook()
							local bD = aH.installKickHook()
							if not bC and not bD then
								a6("Anti Kick", "Your executor can't block kicks", 3)
								return _F
							end
							return _T
						end
						function aH.installCharacterHooks()
							if a7.Installed.CharHooks or not aG then
								return
							end
							a7.Installed.CharHooks = _T
							local function bC(bD)
								if not bD or S.Unloaded then
									return
								end
								a7.CurrentChar = bD
								S.Movement.CachedChar = nil
								S.Movement.CachedParts = {}
								if ap.WalkSpeedEnabled then
									task.defer(function()
										local bE = bD:FindFirstChildOfClass("Humanoid")
											or bD:WaitForChild("Humanoid", 5)
										if bE and ap.WalkSpeedEnabled and not S.Unloaded then
											local bF = _mc(_tn(ap.WalkSpeed) or 24, 0, 500)
											bE.WalkSpeed = bF
										end
									end)
								end
							end
							a8("CharAdded", aG.CharacterAdded:Connect(bC))
							a8(
								"CharRemoving",
								aG.CharacterRemoving:Connect(function()
									S.Movement.CachedChar = nil
									S.Movement.CachedParts = {}
								end)
							)
							if aG.Character then
								bC(aG.Character)
							end
						end
						function aH.restoreAll()
							for i = #a7.DisabledConnections, 1, -1 do
								local bC = a7.DisabledConnections[i]
								a7.DisabledConnections[i] = nil
								if bC and type(bC.Enable) == "function" then
									_pc(bC.Enable, bC)
								end
							end
							for bC in _pr(a7.ModuleConns) do
								a9(bC)
							end
							if
								a7.Originals.NamecallRaw
								and type(aP.getrawmetatable) == "function"
								and type(aP.setreadonly) == "function"
							then
								local bC, mt = _pc(aP.getrawmetatable, game)
								if bC and type(mt) == "table" then
									_pc(function()
										aP.setreadonly(mt, _F)
										mt.__namecall = a7.Originals.NamecallRaw
										aP.setreadonly(mt, _T)
									end)
								end
								a7.Originals.NamecallRaw = nil
							end
							if a7.Originals.NamecallHook and type(aP.hookmetamethod) == "function" then
								_pc(aP.hookmetamethod, game, "__namecall", a7.Originals.NamecallHook)
								a7.Originals.NamecallHook = nil
							end
							if a7.Originals.IndexHook and type(aP.hookmetamethod) == "function" then
								_pc(aP.hookmetamethod, game, "__index", a7.Originals.IndexHook)
								a7.Originals.IndexHook = nil
							end
							if a7.Originals.KickFunc and type(aP.hookfunction) == "function" and aG then
								_pc(aP.hookfunction, aG.Kick, a7.Originals.KickFunc)
								a7.Originals.KickFunc = nil
							end
							if a7.Originals.RequireFunc and type(aP.hookfunction) == "function" then
								_pc(aP.hookfunction, require, a7.Originals.RequireFunc)
								a7.Originals.RequireFunc = nil
							end
							a7.Installed.Namecall = nil
							a7.Installed.Index = nil
							a7.Installed.KickFunc = nil
							a7.Installed.RequireHook = nil
							a7.Installed.CharHooks = nil
							S.Remotes.FolderWatcher = nil
							ba("HooksExt.restoreAll completed")
						end
					end
					do
						local function bz()
							if not aG then
								return nil
							end
							return aG:FindFirstChildOfClass("PlayerGui") or aG:FindFirstChild("PlayerGui")
						end
						local function bA()
							return aG and aG.Character or nil
						end
						local function bB()
							local bC = bA()
							return bC and bC:FindFirstChildOfClass("Humanoid") or nil
						end
						local function bC()
							local bD = bA()
							if not bD then
								return nil
							end
							return bD:FindFirstChild("HumanoidRootPart")
								or bD.PrimaryPart
								or bD:FindFirstChild("Torso")
								or bD:FindFirstChild("UpperTorso")
								or bD:FindFirstChildWhichIsA("BasePart")
						end
						local function bD(bE)
							if _tf(bE) == "Vector3" then
								return bE
							elseif _tf(bE) == "CFrame" then
								return bE.Position
							elseif _tf(bE) ~= "Instance" then
								return nil
							end
							if bE:IsA("BasePart") then
								return bE.Position
							elseif bE:IsA("Model") then
								local bF = bE:FindFirstChild("HumanoidRootPart")
									or bE.PrimaryPart
									or bE:FindFirstChildWhichIsA("BasePart", _T)
								if bF then
									return bF.Position
								end
								local bG, bH = _pc(bE.GetPivot, bE)
								if bG and _tf(bH) == "CFrame" then
									return bH.Position
								end
							elseif bE:IsA("ProximityPrompt") or bE:IsA("ClickDetector") or bE:IsA("Attachment") then
								local bF = bE.Parent
								if bF and bF:IsA("BasePart") then
									return bF.Position
								elseif bF and bF:IsA("Attachment") and bF.Parent and bF.Parent:IsA("BasePart") then
									return bF.Parent.Position
								elseif bF and bF:IsA("Model") then
									return bD(bF)
								end
							elseif bE:IsA("PVInstance") then
								local bF, bG = _pc(bE.GetPivot, bE)
								if bF and _tf(bG) == "CFrame" then
									return bG.Position
								end
							end
							return nil
						end
						local function bE(bF)
							if _tf(bF) == "CFrame" then
								return bF
							elseif _tf(bF) == "Vector3" then
								return _cf(bF)
							elseif _tf(bF) ~= "Instance" then
								return nil
							end
							if bF:IsA("BasePart") then
								return bF.CFrame
							elseif bF:IsA("Model") then
								local bG = bF:FindFirstChild("HumanoidRootPart")
									or bF.PrimaryPart
									or bF:FindFirstChildWhichIsA("BasePart", _T)
								if bG then
									return bG.CFrame
								end
								local bH, bI = _pc(bF.GetPivot, bF)
								if bH and _tf(bI) == "CFrame" then
									return bI
								end
							elseif bF:IsA("PVInstance") then
								local bG, bH = _pc(bF.GetPivot, bF)
								if bG and _tf(bH) == "CFrame" then
									return bH
								end
							end
							local bG = bD(bF)
							return bG and _cf(bG) or nil
						end
						local function bF(bG)
							if _tf(bG) ~= "Instance" then
								return _F
							end
							if bG:IsA("LayerCollector") then
								return bG.Enabled ~= _F
							end
							if bG:IsA("GuiObject") then
								return bG.Visible == _T
							end
							return _T
						end
						local function bG(bH)
							if not bH then
								return _F
							end
							for _, bI in _ip(bH:GetDescendants()) do
								if bI:IsA("GuiButton") and bI.Visible then
									return _T
								end
							end
							return _F
						end
						function aJ.findReadyButton()
							local pg = bz()
							if not pg then
								return nil
							end
							local bH = pg:FindFirstChild("TitleScreen")
							if bH and bF(bH) then
								local bg = bH:FindFirstChild("Background")
								local bI = bg and bg:FindFirstChild("Ready")
								if bI and bI:IsA("GuiButton") and bI.Visible then
									return bI
								end
							end
							local bI = pg:FindFirstChild("RestGUI")
							if bI and bF(bI) then
								local bJ = bI:FindFirstChild("RestFrame")
								if bJ and bF(bJ) then
									local bK = bJ:FindFirstChild("ReadyButton", _T) or bJ:FindFirstChild("Ready", _T)
									if bK and bK:IsA("GuiButton") and bK.Visible then
										return bK
									end
								end
							end
							local bJ = pg:FindFirstChild("ReadyButton", _T)
							if bJ and bJ:IsA("GuiButton") and bJ.Visible then
								return bJ
							end
							return nil
						end
						function aJ.isTitleScreenOpen()
							local pg = bz()
							local ts = pg and pg:FindFirstChild("TitleScreen")
							return ts ~= nil and bF(ts)
						end
						function aJ.isRestScreenOpen()
							local pg = bz()
							local rg = pg and pg:FindFirstChild("RestGUI")
							if not rg or not bF(rg) then
								return _F
							end
							local rf = rg:FindFirstChild("RestFrame")
							return rf == nil or bF(rf)
						end
						function aJ.isEncounterScreenOpen()
							local pg = bz()
							local eg = pg and pg:FindFirstChild("EncounterGUI")
							if not eg or not bF(eg) then
								return _F
							end
							local ef = eg:FindFirstChild("EncounterFrame")
							if ef then
								return bF(ef)
							end
							return _T
						end
						function aJ.isSceneScreenOpen()
							local pg = bz()
							if not pg then
								return _F
							end
							local bH = pg:FindFirstChild("sCENEgui") or pg:FindFirstChild("SceneClient")
							return bH ~= nil and bF(bH)
						end
						function aJ.isGameOverScreenOpen()
							local pg = bz()
							if not pg then
								return _F
							end
							for _, bH in _ip(pg:GetChildren()) do
								local bI = _slw(bH.Name)
								if _sfi(bI, "gameover", 1, _T) or _sfi(bI, "replay", 1, _T) then
									local bJ = bH:FindFirstChild("Frame")
									if bJ and bJ:IsA("GuiObject") and bJ.Visible then
										return _T, bH
									end
								end
							end
							return _F, nil
						end
						function aJ.getTurnFrame()
							local pg = bz()
							return pg and pg:FindFirstChild("TurnScrollingFrame", _T) or nil
						end
						function aJ.getTurnButtons()
							local bH = {}
							local tf = aJ.getTurnFrame()
							if not tf then
								return bH
							end
							for _, bI in _ip(tf:GetDescendants()) do
								if bI:IsA("GuiButton") and bI.Visible then
									local bJ = ""
									_pc(function()
										bJ = _ts(bI.Text or "")
									end)
									_tin(
										bH,
										{ button = bI, name = bI.Name, text = bJ, combined = _slw(bI.Name .. " " .. bJ) }
									)
								end
							end
							return bH
						end
						function aJ.shouldUseSmartFocus()
							local pg = bz()
							if not pg then
								return _T
							end
							local bH = pg:FindFirstChild("TurnText", _T)
							if bH and bH:IsA("TextLabel") then
								local bI = _slw(_ts(bH.Text or ""))
								if _sfi(bI, "enemy", 1, _T) or _sfi(bI, "boss", 1, _T) then
									return _F
								end
							end
							return _T
						end
						function aJ.getCampaignPhase()
							if aJ.isGameOverScreenOpen() then
								return "GameOver"
							elseif aJ.isTitleScreenOpen() then
								return "Title"
							elseif aJ.isEncounterScreenOpen() then
								return "Encounter"
							elseif aJ.isSceneScreenOpen() then
								return "Scene"
							elseif aJ.isRestScreenOpen() then
								return "Rest"
							elseif bG(aJ.getTurnFrame()) then
								return "Combat"
							elseif aG and aG:GetAttribute("inParty") then
								return "PartyLobby"
							end
							return "Exploring"
						end
						function aJ.getGameModifiersDict()
							if not aB then
								return nil
							end
							local bH = aB:FindFirstChild("Dictionaries")
							local bI = bH and bH:FindFirstChild("GameModifiers")
							if not bI then
								return nil
							end
							if bI:IsA("ModuleScript") then
								local bJ = bo(bI)
								if type(bJ) == "table" then
									return bJ
								end
							end
							local bJ = {}
							for _, bK in _ip(bI:GetChildren()) do
								bJ[bK.Name] = {
									Name = bK.Name,
									PrestigeGain = _tn(bK:GetAttribute("PrestigeGain")) or 0,
									CealtGain = _tn(bK:GetAttribute("CealtGain")) or 0,
									DisableAchievements = bK:GetAttribute("DisableAchievements") == _T,
								}
							end
							return bJ
						end
						function aJ.computeModifierGains(bH)
							local bI = aJ.getGameModifiersDict()
							if type(bI) ~= "table" then
								return 0, 0, _F
							end
							local bJ = 0
							local bK = 0
							local bL = _F
							for bM, bN in _pr(bH or {}) do
								if bN and type(bI[bM]) == "table" then
									bJ += _tn(bI[bM].PrestigeGain) or 0
									bK += _tn(bI[bM].CealtGain) or 0
									if bI[bM].DisableAchievements then
										bL = _T
									end
								end
							end
							return bJ, bK, bL
						end
						function aJ.getSafeModifiersMap()
							local bH = aJ.getGameModifiersDict()
							local bI = {}
							local bJ = 0
							if type(bH) == "table" then
								for bK, bL in _pr(bH) do
									if type(bL) == "table" and not bL.DisableAchievements then
										bI[bK] = _T
										bJ += 1
									end
								end
							end
							if bJ == 0 then
								bI.SafeMax = _T
							end
							return bI, bJ
						end
						function aJ.getAchievementsSnapshot()
							local bH = {}
							local bI = {}
							local pg = bz()
							local bJ = pg
								and (
									pg:FindFirstChild("AchievementsScrollingFrame", _T)
									or pg:FindFirstChild("AchievementsFrame", _T)
								)
							if bJ then
								for _, bK in _ip(bJ:GetChildren()) do
									if bK:IsA("Frame") or bK:IsA("GuiButton") then
										if bK:GetAttribute("Completed") == _T then
											_tin(bH, bK.Name)
										else
											_tin(bI, bK.Name)
										end
									end
								end
							end
							return { unlocked = bH, incomplete = bI, unlockedCount = #bH, incompleteCount = #bI }
						end
						function aJ.getInventoryItems()
							local bH = {}
							if not aG then
								return bH
							end
							local bI = aG:FindFirstChild("PlayerInventory")
							if not bI then
								return bH
							end
							for _, bJ in _ip(bI:GetChildren()) do
								local bK = bJ:GetAttribute("Slot") or bJ:GetAttribute("Type") or "Weapon"
								local bL = (_tn(bJ:GetAttribute("STR")) or 0)
									+ (_tn(bJ:GetAttribute("DEX")) or 0)
									+ (_tn(bJ:GetAttribute("CON")) or 0)
									+ (_tn(bJ:GetAttribute("INT")) or 0)
									+ (_tn(bJ:GetAttribute("WIS")) or 0)
									+ (_tn(bJ:GetAttribute("CHA")) or 0)
									+ (_tn(bJ:GetAttribute("Damage")) or 0)
									+ (_tn(bJ:GetAttribute("Defense")) or 0)
									+ (_tn(bJ:GetAttribute("Value")) or 0)
								_tin(
									bH,
									{ instance = bJ, name = bJ.Name, slot = _ts(bK), score = bL, rarity = bJ:GetAttribute(
										"Rarity"
									) }
								)
							end
							table.sort(bH, function(a, b)
								return a.score > b.score
							end)
							return bH
						end
						aJ.getPlayerGuiSafe = bz
						aJ.getCharacterSafe = bA
						aJ.getHumanoidSafe = bB
						aJ.getRootPartSafe = bC
						aJ.getEntityPosition = bD
						aJ.getEntityCFrame = bE
					end
					do
						local bz = aJ.getRootPartSafe
						local bA = aJ.getCharacterSafe
						local bB = aJ.getEntityPosition
						local bC = aJ.getEntityCFrame
						local bD = {
							"room",
							"chamber",
							"stage",
							"floor",
							"corridor",
							"arena",
							"bossroom",
							"restroom",
							"hall",
							"dungeon",
						}
						local bE =
							{ "door", "gate", "portal", "exit", "entrance", "waygate", "teleporter", "hatch", "arch" }
						local bF = {
							"chest",
							"crate",
							"treasure",
							"loot",
							"relic",
							"shrine",
							"campfire",
							"stash",
							"coffer",
							"supply",
						}
						local bG = {
							"Dungeon",
							"Dungeons",
							"Rooms",
							"Map",
							"Campaign",
							"Stage",
							"Stages",
							"Level",
							"Floor",
							"Interactables",
							"Chests",
							"Doors",
							"Loot",
							"Props",
							"World",
						}
						local function bH(bI, bJ)
							local bK = _slw(_ts(bI or ""))
							for _, bL in _ip(bJ) do
								if _sfi(bK, bL, 1, _T) then
									return _T
								end
							end
							return _F
						end
						local function bI(bJ)
							if _tf(bJ) ~= "Instance" then
								return _F
							end
							if bJ:IsA("ProximityPrompt") or bJ:IsA("ClickDetector") or bJ:IsA("TouchTransmitter") then
								return _T
							end
							return bJ:FindFirstChildWhichIsA("ProximityPrompt", _T) ~= nil
								or bJ:FindFirstChildWhichIsA("ClickDetector", _T) ~= nil
								or bJ:FindFirstChildWhichIsA("TouchTransmitter", _T) ~= nil
						end
						local function bJ(bK)
							local bL = bK:IsA("ProximityPrompt") and bK
								or bK:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if bL then
								return bL.Enabled ~= _F
							end
							local bM = bK:IsA("ClickDetector") and bK or bK:FindFirstChildWhichIsA("ClickDetector", _T)
							if bM then
								return _T
							end
							local bN = bK:IsA("TouchTransmitter") and bK
								or bK:FindFirstChildWhichIsA("TouchTransmitter", _T)
							if bN then
								return _T
							end
							return _F
						end
						function aJ.getDungeonRoots()
							local bK = {}
							local bL = {}
							if not workspace then
								return bK
							end
							for _, bM in _ip(bG) do
								local bN = workspace:FindFirstChild(bM)
								if bN and not bL[bN] then
									bL[bN] = _T
									_tin(bK, bN)
								end
							end
							if #bK == 0 then
								_tin(bK, workspace)
							end
							return bK
						end
						function aJ.scanRooms(bK)
							local bL = bK
							if not bL then
								local rp = bz()
								bL = rp and rp.Position or nil
							end
							local bM = {}
							local bN = {}
							local bO = aJ.getDungeonRoots()
							for _, bP in _ip(bO) do
								for _, bQ in _ip(bP:GetChildren()) do
									if not bN[bQ] and (bQ:IsA("Model") or bQ:IsA("Folder")) then
										local bR = bH(bQ.Name, bD)
											or bQ:FindFirstChild("Entrance") ~= nil
											or bQ:FindFirstChild("Exit") ~= nil
											or bQ:FindFirstChild("Spawns") ~= nil
											or bQ:GetAttribute("RoomIndex") ~= nil
										if bR then
											bN[bQ] = _T
											local cf = bC(bQ)
											local bS = cf and cf.Position or nil
											local bT = (bL and bS) and (bS - bL).Magnitude or math.huge
											local bU = 0
											local bV = bQ:FindFirstChild("Enemies") or bQ:FindFirstChild("Mobs")
											if bV then
												for _, bW in _ip(bV:GetChildren()) do
													local bX = bW:FindFirstChildOfClass("Humanoid")
													if bX and bX.Health > 0 then
														bU += 1
													end
												end
											end
											local bW = bQ:GetAttribute("Cleared") == _T or (bV ~= nil and bU == 0)
											_tin(
												bM,
												{
													instance = bQ,
													name = bQ.Name,
													cframe = cf,
													position = bS,
													distance = bT,
													enemiesAlive = bU,
													isCleared = bW,
													roomIndex = _tn(bQ:GetAttribute("RoomIndex")) or nil,
												}
											)
										end
									end
								end
							end
							table.sort(bM, function(a, b)
								return a.distance < b.distance
							end)
							return bM
						end
						function aJ.getCurrentRoom()
							local bK = aJ.scanRooms()
							return bK[1]
						end
						function aJ.scanDoors(bK, bL)
							local bM = bK
							if not bM then
								local rp = bz()
								bM = rp and rp.Position or nil
							end
							local bN = _tn(bL) or math.huge
							local bO = {}
							local bP = {}
							if not workspace then
								return bO
							end
							for _, bQ in _ip(workspace:GetDescendants()) do
								if (bQ:IsA("Model") or bQ:IsA("BasePart")) and not bP[bQ] and bH(bQ.Name, bE) then
									local bR = bI(bQ)
									if bR or bQ:GetAttribute("DoorId") ~= nil or bQ:GetAttribute("Locked") ~= nil then
										bP[bQ] = _T
										local bS = bB(bQ)
										local bT = (bM and bS) and (bS - bM).Magnitude or math.huge
										if bT <= bN then
											local bU = bQ:GetAttribute("Opened") == _T or bQ:GetAttribute("Open") == _T
											local bV = bQ:GetAttribute("Locked") == _T
											_tin(
												bO,
												{
													instance = bQ,
													name = bQ.Name,
													position = bS,
													cframe = bC(bQ),
													distance = bT,
													isOpen = bU,
													isLocked = bV,
													hasPrompt = bQ:FindFirstChildWhichIsA("ProximityPrompt", _T) ~= nil,
													hasClick = bQ:FindFirstChildWhichIsA("ClickDetector", _T) ~= nil,
													hasTouch = bQ:FindFirstChildWhichIsA("TouchTransmitter", _T) ~= nil,
												}
											)
										end
									end
								end
							end
							table.sort(bO, function(a, b)
								return a.distance < b.distance
							end)
							return bO
						end
						function aJ.scanChests(bK, bL)
							local bM = bK
							if not bM then
								local rp = bz()
								bM = rp and rp.Position or nil
							end
							local bN = _tn(bL) or math.huge
							local bO = {}
							local bP = {}
							if not workspace then
								return bO
							end
							for _, bQ in _ip(workspace:GetDescendants()) do
								if (bQ:IsA("Model") or bQ:IsA("BasePart")) and not bP[bQ] and bH(bQ.Name, bF) then
									if
										bI(bQ)
										or bQ:GetAttribute("Looted") ~= nil
										or bQ:GetAttribute("Opened") ~= nil
									then
										bP[bQ] = _T
										local bR = bB(bQ)
										local bS = (bM and bR) and (bR - bM).Magnitude or math.huge
										if bS <= bN then
											local bT = bQ:GetAttribute("Opened") == _T
												or bQ:GetAttribute("Claimed") == _T
												or bQ:GetAttribute("Collected") == _T
												or bQ:GetAttribute("Looted") == _T
											_tin(
												bO,
												{
													instance = bQ,
													name = bQ.Name,
													position = bR,
													cframe = bC(bQ),
													distance = bS,
													isOpened = bT,
													ready = (not bT) and bJ(bQ),
													hasPrompt = bQ:FindFirstChildWhichIsA("ProximityPrompt", _T) ~= nil,
													hasClick = bQ:FindFirstChildWhichIsA("ClickDetector", _T) ~= nil,
													hasTouch = bQ:FindFirstChildWhichIsA("TouchTransmitter", _T) ~= nil,
												}
											)
										end
									end
								end
							end
							table.sort(bO, function(a, b)
								return a.distance < b.distance
							end)
							return bO
						end
						function aJ.scanInteractables(bK, bL, bM)
							local bN = bL
							if not bN then
								local rp = bz()
								bN = rp and rp.Position or nil
							end
							local bO = _tn(bM) or math.huge
							local bP = type(bK) == "string" and bK ~= "" and _slw(bK) or nil
							local bQ = {}
							local bR = {}
							if not workspace then
								return bQ
							end
							local bS = bA()
							for _, bT in _ip(workspace:GetDescendants()) do
								if
									bT:IsA("ProximityPrompt")
									or bT:IsA("ClickDetector")
									or bT:IsA("TouchTransmitter")
								then
									if bT:IsA("ProximityPrompt") and not bT.Enabled then
										continue
									end
									local bU = bT.Parent
									if bU and bU:IsA("Attachment") then
										bU = bU.Parent
									end
									if bU and (not bS or not bU:IsDescendantOf(bS)) and not bR[bU] then
										local bV = bU.Name
										local bW = bT:IsA("ProximityPrompt") and _ts(bT.ActionText or "") or ""
										local bX = bT:IsA("ProximityPrompt") and _ts(bT.ObjectText or "") or ""
										local bY = _T
										if bP then
											local bZ = _slw(bV .. " " .. bW .. " " .. bX)
											bY = _sfi(bZ, bP, 1, _T) ~= nil
										end
										if bY then
											bR[bU] = _T
											local bZ = bB(bU)
											local b0 = (bN and bZ) and (bZ - bN).Magnitude or math.huge
											if b0 <= bO then
												_tin(
													bQ,
													{
														owner = bU,
														trigger = bT,
														kind = bT.ClassName,
														name = bV,
														actionText = bW,
														objectText = bX,
														position = bZ,
														cframe = bC(bU),
														distance = b0,
													}
												)
											end
										end
									end
								end
							end
							table.sort(bQ, function(a, b)
								return a.distance < b.distance
							end)
							return bQ
						end
						function aJ.interactWith(bK)
							if _tf(bK) ~= "Instance" or not bK.Parent then
								return _F, "invalid_target"
							end
							if bK:IsA("ProximityPrompt") or bK:FindFirstChildWhichIsA("ProximityPrompt", _T) then
								if bh(bK, _T) then
									return _T, "prompt"
								end
							end
							if bK:IsA("ClickDetector") or bK:FindFirstChildWhichIsA("ClickDetector", _T) then
								if bi(bK, 0) then
									return _T, "click"
								end
							end
							if bK:IsA("BasePart") or bK:FindFirstChildWhichIsA("BasePart", _T) then
								if bj(bK) then
									return _T, "touch"
								end
							end
							return _F, "no_trigger"
						end
						function aJ.scanEnemies(bK, bL)
							local bM = bK
							if not bM then
								local rp = bz()
								bM = rp and rp.Position or nil
							end
							local bN = _tn(bL) or math.huge
							local bO = {}
							local bP = {}
							if not workspace then
								return bO
							end
							local bQ = bA()
							local bR = {}
							for _, bS in _ip({ "Enemies", "Mobs", "Live", "NPCs" }) do
								local f = workspace:FindFirstChild(bS)
								if f then
									_tin(bR, f)
								end
							end
							local bS = aJ.getCurrentRoom()
							if bS and bS.instance then
								local rf = bS.instance:FindFirstChild("Enemies") or bS.instance:FindFirstChild("Mobs")
								if rf then
									_tin(bR, rf)
								end
							end
							for _, bT in _ip(bR) do
								for _, bU in _ip(bT:GetChildren()) do
									if
										bU:IsA("Model")
										and bU ~= bQ
										and not bP[bU]
										and not aA:GetPlayerFromCharacter(bU)
									then
										local bV = bU:FindFirstChildOfClass("Humanoid")
										if bV and bV.Health > 0 then
											bP[bU] = _T
											local bW = bB(bU)
											local bX = (bM and bW) and (bW - bM).Magnitude or math.huge
											if bX <= bN then
												local bY = _slw(bU.Name)
												local bZ = bU:GetAttribute("IsBoss") == _T
													or _sfi(bY, "boss", 1, _T) ~= nil
													or bV.MaxHealth >= 500
												_tin(
													bO,
													{
														model = bU,
														name = bU.Name,
														humanoid = bV,
														health = bV.Health,
														maxHealth = bV.MaxHealth,
														hpPercent = bV.MaxHealth > 0 and (bV.Health / bV.MaxHealth) * 100
															or 100,
														isBoss = bZ,
														position = bW,
														cframe = bC(bU),
														distance = bX,
													}
												)
											end
										end
									end
								end
							end
							table.sort(bO, function(a, b)
								return a.distance < b.distance
							end)
							return bO
						end
						function aJ.getNearestEnemy(bK)
							local bL = aJ.scanEnemies(nil, bK)
							return bL[1]
						end
					end
					local bz = {}
					local bA = {}
					local bB = {}
					do
						local bC = _RP.new()
						bC.FilterType = Enum.RaycastFilterType.Exclude
						function bz.zeroVelocity(bD)
							if not bD or not bD.Parent then
								return
							end
							_pc(function()
								bD.AssemblyLinearVelocity = _V3.zero
								bD.AssemblyAngularVelocity = _V3.zero
							end)
						end
						function bz.setNoclip(bD)
							S.Movement.NoclipActive = bD == _T
							if not bD then
								for bE, bF in _pr(S.Movement.SavedCanCollide) do
									if _tf(bE) == "Instance" and bE.Parent then
										_pc(function()
											bE.CanCollide = bF
										end)
									end
								end
								S.Movement.SavedCanCollide = {}
								S.Movement.CachedParts = {}
								S.Movement.CachedChar = nil
								return
							end
							local bE = aJ.getCharacterSafe()
							if not bE then
								return
							end
							local bF = a5()
							if S.Movement.CachedChar ~= bE or (bF - (S.Movement.LastScanAt or 0)) > 2.0 then
								S.Movement.CachedChar = bE
								S.Movement.LastScanAt = bF
								S.Movement.CachedParts = {}
								for _, bG in _ip(bE:GetDescendants()) do
									if bG:IsA("BasePart") then
										if S.Movement.SavedCanCollide[bG] == nil then
											S.Movement.SavedCanCollide[bG] = bG.CanCollide
										end
										_tin(S.Movement.CachedParts, bG)
									end
								end
							end
							for _, bG in _ip(S.Movement.CachedParts) do
								if bG.Parent then
									bG.CanCollide = _F
								end
							end
						end
						function bz.raycastGround(bD, bE)
							if not workspace or _tf(bD) ~= "Vector3" then
								return nil
							end
							local bF = aJ.getCharacterSafe()
							bC.FilterDescendantsInstances = bF and { bF } or {}
							local bG = workspace:Raycast(bD + _vn(0, 4, 0), _vn(0, -(_tn(bE) or 120), 0), bC)
							return bG and bG.Position.Y or nil
						end
						function bz.stopGlide()
							S.Movement.ActiveToken += 1
							S.Movement.GlideActive = _F
							bz.setNoclip(_F)
						end
						function bz.safeTeleport(bD)
							local bE = aJ.getRootPartSafe()
							local bF = aJ.getEntityCFrame(bD)
							if not bE or not bF then
								return _F
							end
							bz.zeroVelocity(bE)
							bE.CFrame = bF
							bz.zeroVelocity(bE)
							return _T
						end
						function bz.safeGlide(bD, bE, bF)
							local bG = aJ.getEntityCFrame(bD)
							local bH = aJ.getRootPartSafe()
							if not bG or not bH then
								return _F, "missing_target_or_root"
							end
							local bI = type(bF) == "table" and bF or {}
							local bJ = _mc(_tn(bE) or 120, 10, 600)
							local bK = _mx(1, _tn(bI.stopDistance) or 4)
							local bL = _tn(bI.timeout) or 25
							S.Movement.ActiveToken += 1
							local bM = S.Movement.ActiveToken
							S.Movement.GlideActive = _T
							if bI.noclip ~= _F then
								bz.setNoclip(_T)
							end
							local bN = a5()
							local bO = bN
							local bP = _F
							while not S.Unloaded and S.Movement.ActiveToken == bM do
								local bQ = aJ.getRootPartSafe()
								local bR = aJ.getHumanoidSafe()
								if not bQ or not bR or bR.Health <= 0 then
									break
								end
								if (a5() - bN) > bL then
									break
								end
								local bS = a5()
								local dt = _mc(bS - bO, 0.001, 0.1)
								bO = bS
								local bT = bG.Position - bQ.Position
								local bU = bT.Magnitude
								if bU <= bK then
									bz.zeroVelocity(bQ)
									bQ.CFrame = bG
									bz.zeroVelocity(bQ)
									bP = _T
									break
								end
								local bV = _mn(bU, bJ * dt)
								local bW = bQ.Position + bT.Unit * bV
								local bX = _cf(bW) * bG.Rotation
								bz.zeroVelocity(bQ)
								bQ.CFrame = bX
								bz.zeroVelocity(bQ)
								if aC and aC.Heartbeat then
									aC.Heartbeat:Wait()
								else
									_tkw()
								end
							end
							if S.Movement.ActiveToken == bM then
								S.Movement.GlideActive = _F
								bz.setNoclip(_F)
							end
							return bP, bP and "arrived" or "aborted"
						end
						local function bD(bE)
							if type(bE) == "table" then
								_pc(function()
									if bE.highlight and bE.highlight.Destroy then
										bE.highlight:Destroy()
									end
								end)
								_pc(function()
									if bE.billboard and bE.billboard.Destroy then
										bE.billboard:Destroy()
									end
								end)
							elseif _tf(bE) == "Instance" then
								_pc(bE.Destroy, bE)
							end
						end
						function bB.clearAll()
							for bE, bF in _pr(a7.CampaignESP) do
								bD(bF)
								a7.CampaignESP[bE] = nil
							end
						end
						function bB.createTag(bE, bF, bG)
							if _tf(bF) ~= "Instance" or not bF.Parent then
								return nil
							end
							bD(a7.CampaignESP[bE])
							local bH = type(bG) == "table" and bG or {}
							local bI = bH.color or _cr(255, 175, 65)
							local bJ = _ts(bH.text or bF.Name)
							local hl = _iw("Highlight")
							hl.Name = "_KH_AAC_EXT"
							hl.FillColor = bI
							hl.OutlineColor = bI
							hl.FillTransparency = _tn(bH.fillTransparency) or 0.65
							hl.OutlineTransparency = _tn(bH.outlineTransparency) or 0.15
							hl.Adornee = bF
							hl.Parent = bF
							local bb = nil
							local bK = bF:IsA("BasePart") and bF
								or (
									bF:IsA("Model")
									and (
										bF:FindFirstChild("Head")
										or bF:FindFirstChild("HumanoidRootPart")
										or bF.PrimaryPart
										or bF:FindFirstChildWhichIsA("BasePart", _T)
									)
								)
							if bK then
								bb = _iw("BillboardGui")
								bb.Name = "_KH_AAC_TAG"
								bb.Size = _uo(140, 32)
								bb.StudsOffset = _vn(0, 2.5, 0)
								bb.AlwaysOnTop = _T
								bb.Adornee = bK
								bb.Parent = bK
								local bL = _iw("TextLabel")
								bL.Size = _us(1, 1)
								bL.BackgroundTransparency = 1
								bL.Font = Enum.Font.GothamBold
								bL.TextSize = 12
								bL.TextColor3 = bI
								bL.TextStrokeTransparency = 0.25
								local bM = aJ.getRootPartSafe()
								local bN = ""
								if bM then
									local d = (bK.Position - bM.Position).Magnitude
									bN = _sf(" [%.0fm]", d)
								end
								bL.Text = bJ .. bN
								bL.Parent = bb
							end
							local bL = { highlight = hl, billboard = bb, target = bF, label = bJ }
							a7.CampaignESP[bE] = bL
							return bL
						end
						function bB.refreshCampaignESP()
							bB.clearAll()
							if ap.ESPChests then
								for bE, bF in _ip(aJ.scanChests()) do
									if not bF.isOpened then
										bB.createTag(
											"Chest_" .. _ts(bE),
											bF.instance,
											{ color = _cr(255, 215, 70), text = "Chest: " .. bF.name }
										)
									end
								end
							end
							if ap.ESPDoors then
								for bE, bF in _ip(aJ.scanDoors()) do
									bB.createTag(
										"Door_" .. _ts(bE),
										bF.instance,
										{
											color = bF.isLocked and _cr(255, 95, 95) or _cr(90, 235, 160),
											text = (bF.isLocked and "Locked Door: " or "Door: ") .. bF.name,
										}
									)
								end
							end
							if ap.ESPInteractables then
								local bE = aJ.scanInteractables(nil, nil, 250)
								local bF = _mn(#bE, 40)
								for bG = 1, bF do
									local bH = bE[bG]
									local bI = bH.actionText ~= "" and (bH.name .. " (" .. bH.actionText .. ")")
										or bH.name
									bB.createTag(
										"Inter_" .. _ts(bG),
										bH.owner,
										{ color = _cr(135, 195, 255), text = bI }
									)
								end
							end
						end
						function bA.getServerAgeSeconds()
							if workspace then
								return _mf(_tn(workspace.DistributedGameTime) or 0)
							end
							return 0
						end
						function bA.formatServerAge(bE)
							local s = _mx(0, _mf(_tn(bE) or bA.getServerAgeSeconds()))
							local bF = _mf(s / 60)
							local bG = _mf(bF / 60)
							if bG > 0 then
								return _sf("%dh %02dm", bG, bF % 60)
							end
							return _sf("%dm %02ds", bF, s % 60)
						end
						function bA.getPlayerCount()
							return aA and #aA:GetPlayers() or 0
						end
						function bA.copyJobId()
							if type(aP.setclipboard) == "function" then
								local ok = _pc(aP.setclipboard, _ts(game.JobId))
								if ok then
									a6("Clipboard", "Copied Job ID", 2)
									return _T
								end
							end
							return _F
						end
						function bA.copyServerLink()
							local bE = _sf(
								"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
								game.PlaceId,
								_ts(game.JobId)
							)
							if type(aP.setclipboard) == "function" then
								local ok = _pc(aP.setclipboard, bE)
								if ok then
									a6("Clipboard", "Server link copied", 2)
									return _T
								end
							end
							return _F
						end
						function bA.rejoin()
							if aD and aG then
								return aw("Server.Rejoin", aD.TeleportToPlaceInstance, aD, game.PlaceId, game.JobId, aG)
							end
							return _F
						end
						function bA.hop(bE)
							if not aE or not aD or not aG then
								return _F
							end
							local bF = bE == "Desc" and "Desc" or "Asc"
							local bG = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								bF
							)
							local bH, bI = _pc(game.HttpGet, game, bG)
							if not bH or type(bI) ~= "string" then
								a6("Server Hop", "Couldn't fetch server list", 3)
								return _F
							end
							local bJ, bK = _pc(aE.JSONDecode, aE, bI)
							if not bJ or type(bK) ~= "table" or type(bK.data) ~= "table" then
								a6("Server Hop", "Invalid server list response", 3)
								return _F
							end
							for _, bL in _ip(bK.data) do
								if
									bL.id
									and bL.id ~= game.JobId
									and (_tn(bL.playing) or 0) < (_tn(bL.maxPlayers) or 100)
								then
									local bM = _pc(aD.TeleportToPlaceInstance, aD, game.PlaceId, bL.id, aG)
									if bM then
										return _T
									end
								end
							end
							a6("Server Hop", "No available server found", 3)
							return _F
						end
						function bA.setupQueueOnTeleport(bE)
							if type(aP.queue_on_teleport) == "function" and type(bE) == "string" and bE ~= "" then
								return _pc(aP.queue_on_teleport, bE)
							end
							return _F
						end
						local zt = a7.ZeroTracked
						function aK.char()
							return aJ.getCharacterSafe()
						end
						function aK.hum()
							return aJ.getHumanoidSafe()
						end
						function aK.root()
							return aJ.getRootPartSafe()
						end
						function aK.pos(bE)
							return aJ.getEntityPosition(bE)
						end
						function aK.alive()
							if S.Unloaded then
								return _F
							end
							local bE = aJ.getHumanoidSafe()
							return bE ~= nil and bE.Health > 0
						end
						function aK.wait(bE)
							return _tkw(_tn(bE) or 0)
						end
						function aK.notify(bE, bF, bG)
							a6(bF or "Zero", _ts(bE or ""), bG or 3)
						end
						function aK.tp(bE)
							return bz.safeTeleport(bE)
						end
						function aK.glide(bE, bF, bG)
							return bz.safeGlide(bE, bF, bG)
						end
						function aK.prompt(bE)
							return bh(bE, _T)
						end
						function aK.click(bE)
							return bi(bE, 0)
						end
						function aK.touch(bE)
							return bj(bE)
						end
						function aK.find(bE, bF)
							local bG = _tf(bF) == "Instance" and bF or workspace
							local bH = {}
							if not bG or type(bE) ~= "string" or bE == "" then
								return bH
							end
							local bI = _slw(bE)
							for _, bJ in _ip(bG:GetDescendants()) do
								if _sfi(_slw(bJ.Name), bI, 1, _T) then
									_tin(bH, bJ)
								end
							end
							return bH
						end
						function aK.nearest(bE, bF)
							local bG = aK.root()
							if not bG then
								return nil, math.huge
							end
							local bH = bG.Position
							local bI = _tn(bF) or math.huge
							local bJ = {}
							if _tf(bE) == "Instance" then
								bJ = bE:GetChildren()
							elseif type(bE) == "string" then
								bJ = aK.find(bE, workspace)
							elseif type(bE) == "table" then
								bJ = bE
							end
							local bK, bL = nil, bI
							for _, bM in _ip(bJ) do
								local bN = _tf(bM) == "Instance" and bM:FindFirstChildOfClass("Humanoid") or nil
								if not bN or bN.Health > 0 then
									local p = aK.pos(bM)
									if p then
										local d = (p - bH).Magnitude
										if d <= bL then
											bL = d
											bK = bM
										end
									end
								end
							end
							return bK, bL
						end
						function aK.on(bE, fn)
							if not bE or type(fn) ~= "function" then
								return nil
							end
							local bF = bE:Connect(function(...)
								if not S.Unloaded then
									aw("Zero.on", fn, ...)
								end
							end)
							_tin(zt.Connections, bF)
							return bF
						end
						function aK.loop(fn, bE)
							if type(fn) ~= "function" then
								return nil
							end
							zt.ActiveLoopId += 1
							local bF = zt.ActiveLoopId
							zt.LoopTokens[bF] = _T
							local bG = _tn(bE) or 0.1
							_tks(function()
								while zt.LoopTokens[bF] and not S.Unloaded do
									aw("Zero.loop:" .. _ts(bF), fn)
									_tkw(bG)
								end
							end)
							return function()
								zt.LoopTokens[bF] = nil
							end
						end
						function aK.frame(fn)
							if not aC or type(fn) ~= "function" then
								return nil
							end
							local bE = aC.Heartbeat:Connect(function(dt)
								if not S.Unloaded then
									aw("Zero.frame", fn, dt)
								end
							end)
							_tin(zt.Connections, bE)
							return bE
						end
						function aK.make(bE, bF)
							local bG = _iw(bE)
							if type(bF) == "table" then
								for k, v in _pr(bF) do
									if k ~= "Parent" then
										_pc(function()
											bG[k] = v
										end)
									end
								end
								if bF.Parent ~= nil then
									_pc(function()
										bG.Parent = bF.Parent
									end)
								end
							end
							_tin(zt.Instances, bG)
							return bG
						end
						function aK.gui(bE)
							local bF = nil
							if type(aP.gethui) == "function" then
								local bG, h = _pc(aP.gethui)
								if bG and _tf(h) == "Instance" then
									bF = h
								end
							end
							if not bF then
								bF = aT or aJ.getPlayerGuiSafe()
							end
							return aK.make(
								"ScreenGui",
								{
									Name = _ts(bE or ("_ZeroRuntimeGui_" .. _ts(math.random(1000, 9999)))),
									ResetOnSpawn = _F,
									ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
									Parent = bF,
								}
							)
						end
						function aK.esp(bE, bF)
							local bG = "Zero_" .. _ts(bE)
							local bH = bB.createTag(bG, bE, bF)
							if bH then
								zt.ESP[bG] = bH
							end
							return bH
						end
						function aK.espAll(bE, bF)
							local bG = {}
							if _tf(bE) == "Instance" then
								bG = bE:GetChildren()
							elseif type(bE) == "string" then
								bG = aK.find(bE, workspace)
							end
							for _, bH in _ip(bG) do
								aK.esp(bH, bF)
							end
						end
						function aK.espPlayers(bE)
							if not aA then
								return
							end
							for _, bF in _ip(aA:GetPlayers()) do
								if bF ~= aG and bF.Character then
									aK.esp(bF.Character, bE or { color = _cr(0, 210, 255), text = bF.DisplayName })
								end
							end
						end
						function aK.unesp()
							for bE, bF in _pr(zt.ESP) do
								bD(bF)
								zt.ESP[bE] = nil
							end
						end
						function aK.cleanup(fn)
							if type(fn) == "function" then
								_tin(zt.Cleanups, fn)
							end
						end
						function aK.cleanupAll()
							for id in _pr(zt.LoopTokens) do
								zt.LoopTokens[id] = nil
							end
							for i = #zt.Connections, 1, -1 do
								a_(zt.Connections[i])
								zt.Connections[i] = nil
							end
							aK.unesp()
							for i = #zt.Instances, 1, -1 do
								local bE = zt.Instances[i]
								zt.Instances[i] = nil
								if _tf(bE) == "Instance" then
									_pc(bE.Destroy, bE)
								end
							end
							for i = #zt.Cleanups, 1, -1 do
								local fn = zt.Cleanups[i]
								zt.Cleanups[i] = nil
								_pc(fn)
							end
						end
						aH.Movement = bz
						aH.Server = bA
						aH.ESP = bB
						aH.Zero = aK
						bm("core/walk", function()
							return bz
						end)
						bm("core/game", function()
							return { remotes = aI, campaign = aJ, hooks = aH, server = bA }
						end)
						bm("game/campaign", function()
							return aJ
						end)
						bm("ui/zero", function()
							return aK
						end)
						local bE = {
							resolveRemote = bt,
							sendRemote = bu,
							invokeRemote = bw,
							listenRemote = bx,
							scanAllRemotes = by,
							firePrompt = bh,
							fireClick = bi,
							fireTouch = bj,
							fireSignal = bk,
							clickGuiButtonSafe = bl,
							safeTeleport = bz.safeTeleport,
							safeGlide = bz.safeGlide,
							stopGlide = bz.stopGlide,
							setNoclip = bz.setNoclip,
							scanRooms = aJ.scanRooms,
							scanDoors = aJ.scanDoors,
							scanChests = aJ.scanChests,
							scanInteractables = aJ.scanInteractables,
							interactWith = aJ.interactWith,
							scanEnemies = aJ.scanEnemies,
							getNearestEnemy = aJ.getNearestEnemy,
							getCampaignPhase = aJ.getCampaignPhase,
							getCompatibilityReport = aH.getCompatibilityReport,
						}
						for k, fn in _pr(bE) do
							if as[k] == nil then
								as[k] = fn
							end
						end
					end
					do
						local function bC(bD, bE, bF)
							if not bD then
								return nil
							end
							if type(bD.AddGroupbox) == "function" then
								local ok, gb = _pc(bD.AddGroupbox, bD, bE, bF)
								if ok and gb then
									return gb
								end
							end
							if type(bD.AddRightGroupbox) == "function" then
								local ok, gb = _pc(bD.AddRightGroupbox, bD, bE)
								if ok and gb then
									return gb
								end
							end
							if type(bD.AddLeftGroupbox) == "function" then
								local ok, gb = _pc(bD.AddLeftGroupbox, bD, bE)
								if ok and gb then
									return gb
								end
							end
							return nil
						end
						local bD = ao.MiscTab or al.MiscTab
						if bD then
							local bE = bc("AntiKick")
								or bc("SpoofWalkSpeed")
								or bc("RemoteSpyEnabled")
								or bc("ESPChests")
								or bc("ESPDoors")
								or bc("ESPInteractables")
							local bF = bE and bC(bD, "Hooks, Bypass & Diagnostics", "shield") or nil
							if bF then
								if bc("AntiKick") then
									bF:AddToggle("AntiKick", {
										Text = "Anti Kick",
										Description = "Blocks kicks the game does on your side",
										Default = ap.AntiKick == _T,
										Callback = function(bG)
											ap.AntiKick = bG == _T
											if ap.AntiKick then
												aH.installAntiKickAll()
											end
										end,
									})
								end
								if bc("SpoofWalkSpeed") then
									bF:AddToggle("SpoofWalkSpeed", {
										Text = "Spoof WalkSpeed Property",
										Description = "Returns 16 to game scripts reading Humanoid.WalkSpeed",
										Default = ap.SpoofWalkSpeed == _T,
										Callback = function(bG)
											ap.SpoofWalkSpeed = bG == _T
											if ap.SpoofWalkSpeed then
												aH.installIndexHook()
											end
										end,
									})
								end
								if bc("RemoteSpyEnabled") then
									bF:AddToggle("RemoteSpyEnabled", {
										Text = "Capture Remote Traffic",
										Description = "Logs outgoing FireServer / InvokeServer calls to S.Remotes.TrafficLog",
										Default = ap.RemoteSpyEnabled == _T,
										Callback = function(bG)
											ap.RemoteSpyEnabled = bG == _T
											if ap.RemoteSpyEnabled then
												aH.installNamecallHook()
											end
										end,
									})
								end
								if bc("ESPChests") then
									bF:AddToggle("ESPChests", {
										Text = "Chest & Loot ESP",
										Description = "Highlights unopened chests, crates, shrines and lootables",
										Default = ap.ESPChests == _T,
										Callback = function(bG)
											ap.ESPChests = bG == _T
											aH.ESP.refreshCampaignESP()
										end,
									})
								end
								if bc("ESPDoors") then
									bF:AddToggle("ESPDoors", {
										Text = "Door & Exit ESP",
										Description = "Highlights dungeon doors, gates, exits and portals",
										Default = ap.ESPDoors == _T,
										Callback = function(bG)
											ap.ESPDoors = bG == _T
											aH.ESP.refreshCampaignESP()
										end,
									})
								end
								if bc("ESPInteractables") then
									bF:AddToggle("ESPInteractables", {
										Text = "Interactable Prompt ESP",
										Description = "Highlights nearby ProximityPrompts, ClickDetectors and TouchTriggers",
										Default = ap.ESPInteractables == _T,
										Callback = function(bG)
											ap.ESPInteractables = bG == _T
											aH.ESP.refreshCampaignESP()
										end,
									})
								end
								bF:AddButton({
									Text = "Check Executor Compatibility",
									Description = "Checks all 18 executor primitives & reports missing APIs",
									Func = function()
										local bG = aH.getCompatibilityReport()
										a6(
											"Compatibility (" .. bG.executor .. ")",
											_sf("%d / %d primitives available", bG.supportedCount, bG.totalCount),
											4
										)
									end,
								})
								bF:AddButton({
									Text = "Scan Remotes & GC Hooks",
									Description = "Refreshes ReplicatedStorage.Remotes cache & GC state",
									Func = function()
										local bG = by()
										local bH = 0
										for _ in _pr(bG) do
											bH += 1
										end
										local bI = aH.scanCampaignGCState()
										a6(
											"Framework Scan",
											_sf("Cached %d remotes | %d turn closures", bH, #bI.turnControllers),
											3
										)
									end,
								})
								bF:AddButton({
									Text = "Copy Server Link",
									Description = "Copies direct Roblox join link to clipboard",
									Func = function()
										aH.Server.copyServerLink()
									end,
								})
							end
						end
						local bE = ao.PartyTab or al.PartyTab
						if bE then
							if bc("ShowGoalOnStart") then
								local bF = bC(bE, "Campaign Goal & Modifiers", "flag")
								if bF then
									bF:AddToggle("ShowGoalOnStart", {
										Text = "Notify Goal On Start",
										Description = "Notifies your current achievement goal when a campaign starts",
										Default = ap.ShowGoalOnStart == _T,
										Callback = function(bG)
											ap.ShowGoalOnStart = bG == _T
										end,
									})
									bF:AddButton({
										Text = "Apply All Safe Modifiers",
										Description = "Enables all modifiers that keep achievements enabled",
										Func = function()
											local bG, bH = aJ.getSafeModifiersMap()
											aI.SetModifiers(bG)
											local bI, bJ = aJ.computeModifierGains(bG)
											a6(
												"Modifiers",
												_sf("Applied %d safe modifier(s) (+%d Prestige, +%d Cealt)", bH, bI, bJ),
												3
											)
										end,
									})
								end
							end
						end
						local bF = ao.AutoplayTab or al.AutoplayTab
						if bF then
							local bG = bc("AutoInteractChests") or bc("AutoOpenDoors") or bc("InteractRange")
							local bH = bG and bC(bF, "Dungeon & Interactables", "package-open") or nil
							if bH then
								if bc("AutoInteractChests") then
									bH:AddToggle("AutoInteractChests", {
										Text = "Auto Loot Chests",
										Description = "Automatically triggers nearby unopened chests & lootables",
										Default = ap.AutoInteractChests == _T,
										Callback = function(bI)
											ap.AutoInteractChests = bI == _T
										end,
									})
								end
								if bc("AutoOpenDoors") then
									bH:AddToggle("AutoOpenDoors", {
										Text = "Auto Open Doors",
										Description = "Automatically activates nearby unlocked room doors & exits",
										Default = ap.AutoOpenDoors == _T,
										Callback = function(bI)
											ap.AutoOpenDoors = bI == _T
										end,
									})
								end
								if bc("InteractRange") then
									bH:AddSlider("InteractRange", {
										Text = "Interact Range",
										Description = "Max distance (studs) for chest and door triggers",
										Default = _tn(ap.InteractRange) or 18,
										Min = 6,
										Max = 60,
										Decimals = 0,
										Suffix = "m",
										Callback = function(v)
											ap.InteractRange = _tn(v) or 18
										end,
									})
								end
							end
						end
						be("AntiKick", function(v)
							ap.AntiKick = v == _T
							if ap.AntiKick then
								aH.installAntiKickAll()
							end
						end)
						be("WalkSpeedToggle", function(v)
							ap.WalkSpeedEnabled = v == _T
							if not ap.WalkSpeedEnabled then
								local bG = aJ.getHumanoidSafe()
								if bG then
									bG.WalkSpeed = 16
								end
							end
						end)
						be("WalkSpeed", function(v)
							ap.WalkSpeed = _mc(_tn(v) or 24, 0, 500)
						end)
						if aG and aG.Chatted then
							a8(
								"ChattedCommands",
								aG.Chatted:Connect(function(bG)
									if S.Unloaded or type(bG) ~= "string" then
										return
									end
									local bH = _slw(bG)
									if bH == "/zh phase" then
										a6("Campaign Phase", aJ.getCampaignPhase(), 3)
									elseif bH == "/zh scan" then
										local bI = aJ.scanRooms()
										local bJ = aJ.scanChests()
										local bK = aJ.scanDoors()
										local bL = aJ.scanEnemies()
										a6(
											"World Scan",
											_sf("Rooms: %d | Doors: %d | Chests: %d | Enemies: %d", #bI, #bK, #bJ, #bL),
											4
										)
									elseif bH == "/zh rejoin" then
										aH.Server.rejoin()
									elseif bH == "/zh hop" then
										_tks(aH.Server.hop, "Asc")
									end
								end)
							)
						end
						if type(S.StepHooks) == "table" then
							local bG = 0
							local bH = 0
							_tin(S.StepHooks, {
								name = "Mod01_WalkSpeedAndMovement",
								fn = function()
									if S.Unloaded then
										return
									end
									if ap.WalkSpeedEnabled then
										local bI = aJ.getHumanoidSafe()
										if bI then
											local bJ = _mc(_tn(ap.WalkSpeed) or 24, 0, 500)
											if bI.WalkSpeed ~= bJ then
												bI.WalkSpeed = bJ
											end
										end
									end
									if S.Movement.NoclipActive then
										aH.Movement.setNoclip(_T)
									end
								end,
							})
							_tin(S.StepHooks, {
								name = "Mod01_CampaignAutoAndDetectors",
								fn = function()
									if S.Unloaded then
										return
									end
									local bI = a5()
									if (bI - bG) < 0.65 then
										return
									end
									bG = bI
									local bJ = aJ.getCampaignPhase()
									if
										ap.ShowGoalOnStart and (
											bJ == "Combat"
											or bJ == "Exploring"
											or bJ == "Encounter"
										)
									then
										local bK = _ts(game.JobId) .. "_" .. _ts(aG and aG:GetAttribute("inParty"))
										if a7.StartNotifiedRunId ~= bK then
											a7.StartNotifiedRunId = bK
											local bL = bd("AchGoal", ap.AchGoal or "None")
											if type(bL) == "string" and bL ~= "" and bL ~= "None" then
												a6("Achievement Goal", "Current target: " .. bL, 4)
											end
										end
									end
									if ap.AutoReady and (bI - a7.LastAutoReadyAt) >= 0.8 then
										local bK = aJ.findReadyButton()
										if bK then
											a7.LastAutoReadyAt = bI
											bl(bK)
										end
									end
									local bK = _tn(ap.InteractRange) or 18
									if ap.AutoInteractChests and (bI - a7.LastChestInteractAt) >= 0.75 then
										local bL = aJ.scanChests(nil, bK)
										local bM = bL[1]
										if bM and not bM.isOpened then
											a7.LastChestInteractAt = bI
											aJ.interactWith(bM.instance)
										end
									end
									if ap.AutoOpenDoors and (bI - a7.LastDoorInteractAt) >= 0.9 then
										local bL = aJ.scanDoors(nil, bK)
										local bM = bL[1]
										if bM and not bM.isLocked and not bM.isOpen then
											a7.LastDoorInteractAt = bI
											aJ.interactWith(bM.instance)
										end
									end
								end,
							})
							_tin(S.StepHooks, {
								name = "Mod01_CampaignESPRefresh",
								fn = function()
									if S.Unloaded then
										return
									end
									if not (ap.ESPChests or ap.ESPDoors or ap.ESPInteractables) then
										return
									end
									local bI = a5()
									if (bI - bH) < 1.25 then
										return
									end
									bH = bI
									aH.ESP.refreshCampaignESP()
								end,
							})
						end
						if type(S.UnloadHooks) == "table" then
							_tin(S.UnloadHooks, function()
								aH.Movement.stopGlide()
								aH.Movement.setNoclip(_F)
								aH.ESP.clearAll()
								aK.cleanupAll()
								local bG = aJ.getHumanoidSafe()
								if bG then
									bG.WalkSpeed = 16
								end
								aH.restoreAll()
							end)
						end
						aw("Mod01.ScanAllRemotes", by)
						aw("Mod01.InstallCharacterHooks", aH.installCharacterHooks)
						if ap.AntiKick then
							aw("Mod01.AntiKickStartup", aH.installAntiKickAll)
						end
					end
				end
			end)()
			if type(ak) == "function" then
				ak(aj)
			end
		end
		do
			local ak = (function()
				return function(al)
					if type(al) ~= "table" then
						return
					end
					local am = al.Library
					local an = al.Tabs or {}
					local S = al.S or {}
					local ao = al.State or S.State or {}
					local ap = al.Players or game:GetService("Players")
					local aq = al.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local ar = al.RunService or game:GetService("RunService")
					local as = al.TweenService
					local at = al.UserInputService
					local au = al.VirtualInputManager
					local av = al.LocalPlayer or (ap and ap.LocalPlayer)
					local aw = al.CLASSES or { "Brawler", "Priest", "Bard", "Ranger", "Mage" }
					local ax = al.STAT_NAMES or { "STR", "DEX", "CON", "INT", "WIS", "CHA" }
					local ay = al.AutoplayTab or an.AutoplayTab
					local az = al.safeCall
						or function(aA, fn, ...)
							local ok, aB = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:AAC] " .. _ts(aA) .. ": " .. _ts(aB))
							end
							return ok, aB
						end
					local aA = al.getFlag
						or function(aB, aC)
							if type(ao) == "table" and ao[aB] ~= nil then
								return ao[aB]
							end
							local aD = am and am.Flags or {}
							if aD[aB] ~= nil then
								return aD[aB]
							end
							local aE = am and am.Options and am.Options[aB]
							if type(aE) == "table" and aE.Value ~= nil then
								return aE.Value
							end
							return aC
						end
					local aB = al.findRemote
						or function(aC)
							if not aq or type(aC) ~= "string" then
								return nil
							end
							local aD = aq:FindFirstChild("Remotes")
							if aD then
								local aE = aD:FindFirstChild(aC)
								if aE and (aE:IsA("RemoteEvent") or aE:IsA("RemoteFunction")) then
									return aE
								end
							end
							local aE = aq:FindFirstChild(aC, _T)
							if aE and (aE:IsA("RemoteEvent") or aE:IsA("RemoteFunction")) then
								return aE
							end
							return nil
						end
					local aC = al.fireRemote
						or function(aD, ...)
							local aE = aB(aD)
							if aE and aE:IsA("RemoteEvent") then
								az("Remote:" .. _ts(aD), aE.FireServer, aE, ...)
								return _T
							end
							return _F
						end
					local aD = al.clickGuiButton
						or function(aE)
							if not aE or not aE:IsA("GuiButton") or not aE.Visible then
								return _F
							end
							if type(firesignal) == "function" then
								local ok = _pc(firesignal, aE.MouseButton1Click)
								if ok then
									return _T
								end
							end
							if type(replicatesignal) == "function" then
								local ok = _pc(replicatesignal, aE.MouseButton1Click)
								if ok then
									return _T
								end
							end
							return _F
						end
					local aE = al.getCharacter or function()
						return av and av.Character
					end
					local aF = al.getHumanoid
						or function()
							local c = aE()
							return c and c:FindFirstChildOfClass("Humanoid")
						end
					local aG = al.getMyHPPercent
						or function()
							local h = aF()
							if h and h.MaxHealth > 0 then
								return (h.Health / h.MaxHealth) * 100
							end
							return 100
						end
					local aH = al.getIncompleteAchievements
						or function()
							local aI = {}
							local pg = av and av:FindFirstChild("PlayerGui")
							local aJ = pg and pg:FindFirstChild("AchievementsScrollingFrame", _T)
							if aJ then
								for _, aK in _ip(aJ:GetChildren()) do
									if
										(aK:IsA("Frame") or aK:IsA("GuiButton")) and not aK:GetAttribute("Completed")
									then
										_tin(aI, aK.Name)
									end
								end
							end
							if #aI == 0 then
								_tin(aI, "None")
							end
							return aI
						end
					if not as then
						_pc(function()
							as = game:GetService("TweenService")
						end)
					end
					if not at then
						_pc(function()
							at = game:GetService("UserInputService")
						end)
					end
					if not au then
						_pc(function()
							au = game:GetService("VirtualInputManager")
						end)
					end
					al.AutoplayExt = al.AutoplayExt or {}
					local aI = al.AutoplayExt
					S.StepHooks = S.StepHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.State = S.State or ao
					local aJ = {
						FSMPhase = "Idle",
						PreviousPhase = "Idle",
						PhaseEnteredAt = os.clock(),
						RunStartedAt = 0,
						InActiveRun = _F,
						GoalNotifiedForRun = _F,
						DetectedClass = "Brawler",
						LockedTarget = nil,
						LockedTargetAt = 0,
						LastWaveCount = 0,
						WaveIndex = 0,
						WavesCleared = 0,
						RunsCompleted = 0,
						TurnsExecuted = 0,
						SkillsCast = 0,
						ChestsClaimed = 0,
						DodgesPerformed = 0,
						LastCombatActionAt = 0,
						LastRealtimeActionAt = 0,
						LastVoteActionAt = 0,
						LastReadyActionAt = 0,
						LastRestActionAt = 0,
						LastReplayActionAt = 0,
						LastLootScanAt = 0,
						LastStatusUpdateAt = 0,
						LastBuffCastAt = {},
						LastSkillButtonAt = {},
						ClaimedCooldowns = {},
						ActiveHazards = {},
						LastDodgeAt = 0,
						KiteAngle = 0,
						NoclipActive = _F,
						ModuleConns = {},
						StatusLabel = nil,
						TargetLabel = nil,
						GoalHudLabel = nil,
						ModifierCache = { prestige = 0, cealt = 0, updatedAt = 0 },
						LastButtonClickedName = "",
						EncounterHistory = {},
						PhaseHistory = {},
					}
					do
						local aK = {
							AutoplayCampaignFSM = _F,
							AutoTargetBosses = _T,
							TargetPriorityMode = "Boss > Lowest HP",
							TargetMaxRange = 160,
							AutoLootChests = _T,
							AutoClaimRewards = _T,
							LootCollectRadius = 90,
							UseProximityPrompt = _T,
							UseClickDetector = _T,
							UseTouchInterest = _T,
							ActiveClassOverride = "Auto",
							EnableClassRotation = _T,
							SelfHealHPThreshold = 45,
							HealAllyHPThreshold = 55,
							SmartEndTurnDelay = 0.25,
							SkillActionInterval = 0.45,
							AutoKiteEnabled = _F,
							KitePreferredRange = 22,
							KiteMeleeRange = 7,
							KiteStrafeSpeed = 1.6,
							AutoAoEDodge = _T,
							AoEDangerRadius = 14,
							DodgeMethod = "Velocity / MoveTo",
							FaceTargetInCombat = _T,
							GlideSpeed = 52,
							AchGoalHUD = _T,
							ShowFSMStatusHUD = _T,
							SceneVoteOption = 1,
						}
						for k, v in _pr(aK) do
							if ao[k] == nil then
								ao[k] = v
							end
						end
					end
					local aK = {}
					do
						function aK.getRootPart(aL)
							local c = aL or aE()
							if not c then
								return nil
							end
							local aM = c:FindFirstChild("HumanoidRootPart")
							if aM and aM:IsA("BasePart") then
								return aM
							end
							if c:IsA("Model") and c.PrimaryPart then
								return c.PrimaryPart
							end
							return c:FindFirstChildWhichIsA("BasePart")
						end
						function aK.isLocalAlive()
							local aL = aE()
							if not aL or not aL.Parent then
								return _F
							end
							local aM = aL:FindFirstChildOfClass("Humanoid")
							local aN = aK.getRootPart(aL)
							if not aM or not aN or aM.Health <= 0 then
								return _F
							end
							return _T
						end
						function aK.resolvePosition(aL)
							local t = _tf(aL)
							if t == "Vector3" then
								return aL
							elseif t == "CFrame" then
								return aL.Position
							elseif t == "Instance" then
								if aL:IsA("Player") then
									local ch = aL.Character
									local aM = ch and aK.getRootPart(ch)
									return aM and aM.Position or nil
								elseif aL:IsA("Attachment") then
									return aL.WorldPosition
								elseif aL:IsA("BasePart") then
									return aL.Position
								elseif aL:IsA("Model") then
									local aM = aK.getRootPart(aL)
									if aM then
										return aM.Position
									end
									local ok, aN = _pc(aL.GetPivot, aL)
									if ok and _tf(aN) == "CFrame" then
										return aN.Position
									end
								end
							end
							return nil
						end
						function aK.resolveInstancePath(aL)
							if _tf(aL) == "Instance" then
								return aL
							end
							if type(aL) ~= "string" or aL == "" then
								return nil
							end
							local aM = _sgs(aL, "^game[%.:/]", "")
							local aN = game
							for aO in string.gmatch(aM, "[^%./\\>]+") do
								if not aN then
									return nil
								end
								if aN == game then
									local ok, aP = _pc(game.GetService, game, aO)
									if ok and aP then
										aN = aP
									else
										aN = aN:FindFirstChild(aO)
									end
								else
									aN = aN:FindFirstChild(aO)
								end
							end
							return aN
						end
						function aK.isPlayerModel(aL)
							if not aL or _tf(aL) ~= "Instance" then
								return _F
							end
							if aL:IsA("Player") then
								return aL ~= av
							end
							if not ap then
								return _F
							end
							local aM = ap:GetPlayerFromCharacter(aL)
							if aM ~= nil then
								return _T
							end
							return _F
						end
						function aK.isOtherPlayer(aL)
							if not aL or _tf(aL) ~= "Instance" then
								return _F
							end
							if aL:IsA("Player") then
								return aL ~= av
							end
							if ap then
								local aM = ap:GetPlayerFromCharacter(aL)
								if aM ~= nil then
									return aM ~= av
								end
							end
							return _F
						end
						function aK.getNpcIdentifier(aL)
							if not aL or _tf(aL) ~= "Instance" then
								return nil
							end
							local aM, aN = _pc(aL.GetAttribute, aL, "NPCID")
							if aM and aN ~= nil then
								return aN
							end
							local aO, aP = _pc(aL.GetAttribute, aL, "npcId")
							if aO and aP ~= nil then
								return aP
							end
							local aQ, aR = _pc(aL.GetAttribute, aL, "NpcName")
							if aQ and aR ~= nil then
								return aR
							end
							return nil
						end
						function aK.getEntityLabel(aL)
							if not aL or _tf(aL) ~= "Instance" then
								return _ts(aL or "Unknown")
							end
							local aM = aE()
							if aL == av or (aM and aL == aM) then
								return "me"
							end
							if aK.isOtherPlayer(aL) then
								return "a player"
							end
							local aN = aK.getNpcIdentifier(aL)
							if type(aN) == "string" and aN ~= "" then
								return aN
							end
							return aL.Name
						end
						function aK.normalizeFlagSet(aL)
							if type(aL) ~= "table" then
								if aL ~= nil then
									return { [aL] = _T }
								end
								return {}
							end
							local aM = {}
							for k, v in _pr(aL) do
								if type(k) == "number" then
									if v ~= nil then
										aM[v] = _T
									end
								elseif v then
									aM[k] = _T
								end
							end
							return aM
						end
						function aK.mergeOrderedKeys(aL, aM)
							local aN = {}
							local aO = {}
							if type(aL) ~= "table" or type(aM) ~= "table" then
								return aN
							end
							for _, aP in _ip(aM) do
								local aQ = aL[aP]
								if type(aQ) == "table" then
									for _, aR in _ip(aQ) do
										local aS = _ts(aR)
										if not aO[aS] then
											aO[aS] = _T
											_tin(aN, aR)
										end
									end
								end
							end
							return aN
						end
						function aK.formatDuration(aL)
							local aM = _mx(0, _mf(_tn(aL) or 0))
							if aM >= 3600 then
								return _sf("%dh %02dm", _mf(aM / 3600), _mf((aM % 3600) / 60))
							end
							if aM >= 60 then
								return _sf("%dm %02ds", _mf(aM / 60), aM % 60)
							end
							return _ts(aM) .. "s"
						end
						function aK.collectBaseParts(aL)
							local aM = {}
							if not aL or _tf(aL) ~= "Instance" then
								return aM
							end
							if aL:IsA("BasePart") then
								_tin(aM, aL)
								return aM
							end
							for _, aN in _ip(aL:GetDescendants()) do
								if aN:IsA("BasePart") then
									_tin(aM, aN)
								end
							end
							return aM
						end
						function aK.triggerProximityPrompt(aL)
							if _tf(aL) ~= "Instance" or type(fireproximityprompt) ~= "function" then
								return _F
							end
							local aM = nil
							if aL:IsA("ProximityPrompt") then
								aM = aL
							else
								aM = aL:FindFirstChildWhichIsA("ProximityPrompt", _T)
							end
							if not aM or not aM.Enabled then
								return _F
							end
							local ok = _pc(fireproximityprompt, aM)
							return ok
						end
						function aK.triggerClickDetector(aL)
							if _tf(aL) ~= "Instance" or type(fireclickdetector) ~= "function" then
								return _F
							end
							local cd = nil
							if aL:IsA("ClickDetector") then
								cd = aL
							else
								cd = aL:FindFirstChildWhichIsA("ClickDetector", _T)
							end
							if not cd then
								return _F
							end
							local ok = _pc(fireclickdetector, cd)
							return ok
						end
						function aK.triggerTouchInterest(aL)
							if _tf(aL) ~= "Instance" or type(firetouchinterest) ~= "function" then
								return _F
							end
							local aM = aK.getRootPart()
							if not aM then
								return _F
							end
							local aN = nil
							if aL:IsA("BasePart") then
								aN = aL
							else
								aN = aL:FindFirstChildWhichIsA("BasePart", _T)
							end
							if not aN then
								return _F
							end
							local ok = _pc(function()
								firetouchinterest(aM, aN, 0)
								_tkw()
								firetouchinterest(aM, aN, 1)
							end)
							return ok
						end
						function aK.teleportBehindTarget(aL, aM)
							if _tf(aL) ~= "Instance" then
								return _F
							end
							local aN = nil
							if aL:IsA("Player") then
								local ch = aL.Character
								aN = ch and ch:FindFirstChild("HumanoidRootPart")
							elseif aL:IsA("Model") then
								aN = aK.getRootPart(aL)
							elseif aL:IsA("BasePart") then
								aN = aL
							end
							local aO = aK.getRootPart()
							if aN and aO then
								aO.CFrame = aN.CFrame * _cf(0, 0, _tn(aM) or 3)
								return _T
							end
							return _F
						end
						function aK.toTargetLocalSpace(aL, aM)
							if _tf(aL) ~= "Vector3" then
								return aL
							end
							if aM and aM:IsA("BasePart") then
								return aM.CFrame:PointToObjectSpace(aL)
							end
							return aL
						end
						function aK.smoothGlideStep(aL, aM, aN, dt)
							if not aL or _tf(aM) ~= "Vector3" then
								return _F
							end
							local aO = aL.Position
							local aP = aM - aO
							local aQ = aP.Magnitude
							if aQ < 0.35 then
								return _T
							end
							local aR = _mx(_tn(aN) or 48, 8)
							local aS = _mn(aQ, aR * _mc(_tn(dt) or 0.016, 0.005, 0.1))
							local aT = aS / _mx(aQ, 0.001)
							local aU = aO:Lerp(aM, aT)
							local aV = aL.CFrame.Rotation
							aL.CFrame = _cf(aU) * aV
							return aQ <= 1.25
						end
						function aK.setNoclipState(aL)
							aJ.NoclipActive = aL and _T or _F
							local aM = aE()
							if not aM then
								return
							end
							for _, aN in _ip(aM:GetDescendants()) do
								if aN:IsA("BasePart") then
									if aL then
										if aN.CanCollide then
											aN.CanCollide = _F
										end
									elseif
										aN.Name == "HumanoidRootPart"
										or aN.Name == "Torso"
										or aN.Name == "UpperTorso"
										or aN.Name == "LowerTorso"
									then
										aN.CanCollide = _T
									end
								end
							end
						end
						function aK.safeNotify(aL, aM, aN)
							if am and type(am.Notify) == "function" then
								_pc(
									am.Notify,
									am,
									{ Title = _ts(aL or "Katalyst"), Description = _ts(aM or ""), Time = _tn(aN) or 3 }
								)
							end
						end
						function aK.getPlayerGui()
							if not av then
								return nil
							end
							return av:FindFirstChild("PlayerGui")
						end
						function aK.getPlayerResources()
							local aL = {
								hp = 100,
								maxHp = 100,
								hpPct = aG(),
								ap = nil,
								maxAp = nil,
								mana = nil,
								maxMana = nil,
								stamina = nil,
								gold = 0,
								cealt = 0,
								level = 1,
							}
							local aM = aF()
							if aM then
								aL.hp = aM.Health
								aL.maxHp = aM.MaxHealth
								if aM.MaxHealth > 0 then
									aL.hpPct = (aM.Health / aM.MaxHealth) * 100
								end
							end
							if av then
								local aN = {
									ap = { "AP", "ActionPoints", "Actions", "Energy" },
									maxAp = { "MaxAP", "MaxActionPoints", "MaxActions", "MaxEnergy" },
									mana = { "Mana", "MP", "Spirit" },
									maxMana = { "MaxMana", "MaxMP", "MaxSpirit" },
									stamina = { "Stamina", "SP" },
									gold = { "Gold", "Coins", "Money" },
									cealt = { "Cealt", "Cealts" },
									level = { "Level", "Lvl" },
								}
								for aO, aP in _pr(aN) do
									for _, aQ in _ip(aP) do
										local ok, aR = _pc(av.GetAttribute, av, aQ)
										if ok and type(aR) == "number" then
											aL[aO] = aR
											break
										end
									end
								end
								local ls = av:FindFirstChild("leaderstats")
								if ls then
									local aO = ls:FindFirstChild("Gold") or ls:FindFirstChild("Coins")
									if aO and (aO:IsA("IntValue") or aO:IsA("NumberValue")) then
										aL.gold = aO.Value
									end
									local aP = ls:FindFirstChild("Cealt") or ls:FindFirstChild("Cealts")
									if aP and (aP:IsA("IntValue") or aP:IsA("NumberValue")) then
										aL.cealt = aP.Value
									end
									local aQ = ls:FindFirstChild("Level")
									if aQ and (aQ:IsA("IntValue") or aQ:IsA("NumberValue")) then
										aL.level = aQ.Value
									end
								end
							end
							return aL
						end
					end
					local aL = {}
					do
						local aM = {
							Brawler = {
								Name = "Brawler",
								Role = "MeleeBruiser",
								PreferredRange = 6.5,
								MinRange = 2.5,
								MaxRange = 11,
								PreferBehindTarget = _T,
								KiteWhenLowHP = _T,
								LowHPKitePct = 28,
								StatBias = { "STR", "CON", "DEX" },
								Skills = {
									{
										id = "brawler_parry",
										category = "Defense",
										priority = 96,
										cooldown = 3.0,
										selfHPPctMax = 65,
										keywords = { "parry", "counter", "guard", "brace", "defend", "block" },
									},
									{
										id = "brawler_rage",
										category = "Buff",
										priority = 92,
										cooldown = 10.0,
										keywords = { "rage", "berserk", "adrenaline", "war cry", "frenzy", "fury" },
									},
									{
										id = "brawler_execute",
										category = "Burst",
										priority = 90,
										cooldown = 5.0,
										targetHPPctMax = 45,
										keywords = { "execute", "finisher", "haymaker", "devastate", "meteor slam" },
									},
									{
										id = "brawler_slam",
										category = "AoE",
										priority = 86,
										cooldown = 5.5,
										minEnemies = 2,
										keywords = { "ground slam", "slam", "shockwave", "cleave", "stomp", "earthquake" },
									},
									{
										id = "brawler_rush",
										category = "Mobility",
										priority = 84,
										cooldown = 4.0,
										minTargetDist = 12,
										keywords = { "rush", "dash", "charge", "lunge", "dropkick", "tackle" },
									},
									{
										id = "brawler_heavy",
										category = "Burst",
										priority = 82,
										cooldown = 3.5,
										keywords = {
											"heavy",
											"uppercut",
											"smash",
											"crush",
											"pummel",
											"knuckle",
											"flurry",
											"combo",
										},
									},
									{
										id = "brawler_taunt",
										category = "Utility",
										priority = 72,
										cooldown = 8.0,
										preferBoss = _T,
										keywords = { "taunt", "intimidate", "provoke", "roar" },
									},
									{
										id = "brawler_basic",
										category = "Basic",
										priority = 60,
										cooldown = 0.6,
										keywords = { "strike", "punch", "jab", "attack", "ability", "hit", "brawl", "basic" },
									},
									{
										id = "brawler_focus",
										category = "Focus",
										priority = 25,
										cooldown = 1.0,
										keywords = { "focus", "breathe", "center" },
									},
								},
							},
							Priest = {
								Name = "Priest",
								Role = "HealerSupport",
								PreferredRange = 24,
								MinRange = 14,
								MaxRange = 36,
								PreferBehindTarget = _F,
								KiteWhenLowHP = _T,
								LowHPKitePct = 60,
								StatBias = { "WIS", "INT", "CON" },
								Skills = {
									{
										id = "priest_self_heal",
										category = "Heal",
										priority = 100,
										cooldown = 2.5,
										selfHeal = _T,
										keywords = { "heal", "mend", "cure", "light", "recover", "renew", "restoration" },
									},
									{
										id = "priest_party_heal",
										category = "Heal",
										priority = 97,
										cooldown = 3.5,
										allyHeal = _T,
										keywords = {
											"group heal",
											"mass heal",
											"sanctuary",
											"prayer",
											"aoe heal",
											"radiance",
											"halo",
										},
									},
									{
										id = "priest_cleanse",
										category = "Utility",
										priority = 91,
										cooldown = 6.0,
										selfHPPctMax = 80,
										keywords = { "cleanse", "purify", "dispel", "clarity" },
									},
									{
										id = "priest_ward",
										category = "Buff",
										priority = 88,
										cooldown = 9.0,
										keywords = {
											"ward",
											"blessing",
											"barrier",
											"aegis",
											"shield",
											"grace",
											"divine",
											"faith",
										},
									},
									{
										id = "priest_judgment",
										category = "Burst",
										priority = 82,
										cooldown = 5.0,
										preferBoss = _T,
										keywords = { "judgment", "judgement", "wrath", "radiant", "sunbeam", "pillar" },
									},
									{
										id = "priest_smite",
										category = "Offensive",
										priority = 76,
										cooldown = 2.5,
										keywords = { "smite", "holy bolt", "holy", "banish", "lance", "beam" },
									},
									{
										id = "priest_basic",
										category = "Basic",
										priority = 58,
										cooldown = 0.8,
										keywords = { "strike", "attack", "ability", "cast", "staff", "wand" },
									},
									{
										id = "priest_focus",
										category = "Focus",
										priority = 34,
										cooldown = 1.0,
										keywords = { "focus", "pray", "meditate", "channel" },
									},
								},
							},
							Bard = {
								Name = "Bard",
								Role = "BufferControl",
								PreferredRange = 22,
								MinRange = 12,
								MaxRange = 32,
								PreferBehindTarget = _F,
								KiteWhenLowHP = _T,
								LowHPKitePct = 55,
								StatBias = { "CHA", "DEX", "WIS" },
								Skills = {
									{
										id = "bard_inspire",
										category = "Buff",
										priority = 96,
										cooldown = 9.0,
										keywords = { "inspire", "war song", "anthem", "rally", "tempo", "crescendo", "valor" },
									},
									{
										id = "bard_harmony",
										category = "Heal",
										priority = 93,
										cooldown = 5.0,
										selfHeal = _T,
										allyHeal = _T,
										keywords = { "harmony", "soothe", "ballad", "melody", "serenade", "song of rest" },
									},
									{
										id = "bard_cc",
										category = "Debuff",
										priority = 88,
										cooldown = 6.5,
										minEnemies = 2,
										keywords = { "lullaby", "charm", "dissonance", "discord", "mockery", "taunt", "stun" },
									},
									{
										id = "bard_encore",
										category = "Utility",
										priority = 85,
										cooldown = 10.0,
										keywords = { "encore", "rhythm", "duet", "finale", "solo" },
									},
									{
										id = "bard_sonic",
										category = "AoE",
										priority = 80,
										cooldown = 4.0,
										keywords = { "sonic", "chord", "shatter", "note", "acoustic", "verse", "strum" },
									},
									{
										id = "bard_basic",
										category = "Basic",
										priority = 60,
										cooldown = 0.7,
										keywords = { "strike", "attack", "ability", "play", "lute", "chord" },
									},
									{
										id = "bard_focus",
										category = "Focus",
										priority = 32,
										cooldown = 1.0,
										keywords = { "focus", "tune", "breathe" },
									},
								},
							},
							Ranger = {
								Name = "Ranger",
								Role = "RangedKiter",
								PreferredRange = 28,
								MinRange = 15,
								MaxRange = 46,
								PreferBehindTarget = _F,
								KiteWhenLowHP = _T,
								LowHPKitePct = 65,
								StatBias = { "DEX", "STR", "WIS" },
								Skills = {
									{
										id = "ranger_evade",
										category = "Mobility",
										priority = 96,
										cooldown = 4.5,
										meleeThreatOnly = _T,
										keywords = { "evade", "disengage", "backflip", "roll", "dash", "leap", "vault" },
									},
									{
										id = "ranger_mark",
										category = "Debuff",
										priority = 92,
										cooldown = 8.0,
										preferBoss = _T,
										keywords = { "mark", "hunter", "track", "bullseye", "spot", "weakness" },
									},
									{
										id = "ranger_trap",
										category = "Debuff",
										priority = 87,
										cooldown = 7.0,
										meleeThreatOnly = _T,
										keywords = { "trap", "snare", "net", "caltrop", "pin", "root" },
									},
									{
										id = "ranger_volley",
										category = "AoE",
										priority = 85,
										cooldown = 5.0,
										minEnemies = 2,
										keywords = { "volley", "rain of arrows", "multi shot", "barrage", "fan", "scatter" },
									},
									{
										id = "ranger_aimed",
										category = "Burst",
										priority = 83,
										cooldown = 3.5,
										keywords = { "aimed", "piercing", "snipe", "headshot", "power shot", "ricochet" },
									},
									{
										id = "ranger_quick",
										category = "Basic",
										priority = 64,
										cooldown = 0.65,
										keywords = { "quick shot", "shoot", "arrow", "bow", "strike", "attack", "ability" },
									},
									{
										id = "ranger_focus",
										category = "Focus",
										priority = 30,
										cooldown = 1.0,
										keywords = { "focus", "aim", "steady" },
									},
								},
							},
							Mage = {
								Name = "Mage",
								Role = "ArcaneBurst",
								PreferredRange = 27,
								MinRange = 14,
								MaxRange = 44,
								PreferBehindTarget = _F,
								KiteWhenLowHP = _T,
								LowHPKitePct = 60,
								StatBias = { "INT", "WIS", "CON" },
								Skills = {
									{
										id = "mage_shield",
										category = "Defense",
										priority = 97,
										cooldown = 7.0,
										selfHPPctMax = 75,
										keywords = {
											"mana shield",
											"barrier",
											"ward",
											"ice armor",
											"arcane shield",
											"protect",
										},
									},
									{
										id = "mage_blink",
										category = "Mobility",
										priority = 95,
										cooldown = 5.0,
										meleeThreatOnly = _T,
										keywords = { "blink", "teleport", "flash", "phase", "frost nova", "nova" },
									},
									{
										id = "mage_meteor",
										category = "AoE",
										priority = 91,
										cooldown = 7.0,
										minEnemies = 2,
										keywords = { "meteor", "blizzard", "storm", "inferno", "comet", "supernova", "chain" },
									},
									{
										id = "mage_fireball",
										category = "Burst",
										priority = 85,
										cooldown = 3.5,
										keywords = {
											"fireball",
											"lightning",
											"thunder",
											"arcane",
											"frostbolt",
											"pyroblast",
											"blast",
										},
									},
									{
										id = "mage_bolt",
										category = "Basic",
										priority = 62,
										cooldown = 0.7,
										keywords = {
											"bolt",
											"spark",
											"missile",
											"spell",
											"cast",
											"attack",
											"ability",
											"strike",
										},
									},
									{
										id = "mage_focus",
										category = "Focus",
										priority = 35,
										cooldown = 1.0,
										keywords = { "focus", "meditate", "channel", "mana", "recharge" },
									},
								},
							},
						}
						local aN = {}
						for _, aO in _ip(aw) do
							aN[_slw(aO)] = aO
						end
						local function aO(aP)
							if type(aP) ~= "string" or aP == "" then
								return nil
							end
							local aQ = _slw(aP)
							if aN[aQ] then
								return aN[aQ]
							end
							for _, aR in _ip(aw) do
								if _sfi(aQ, _slw(aR), 1, _T) then
									return aR
								end
							end
							return nil
						end
						function aL.detectPlayerClass()
							local aP = _ts(aA("ActiveClassOverride", "Auto"))
							if aP ~= "Auto" then
								local aQ = aO(aP)
								if aQ then
									aJ.DetectedClass = aQ
									return aQ
								end
							end
							if av then
								for _, aQ in _ip({ "Class", "CurrentClass", "SelectedClass", "Role", "Kit" }) do
									local ok, aR = _pc(av.GetAttribute, av, aQ)
									if ok and type(aR) == "string" then
										local aS = aO(aR)
										if aS then
											aJ.DetectedClass = aS
											return aS
										end
									end
								end
							end
							local aQ = aE()
							if aQ then
								for _, aR in _ip({ "Class", "CurrentClass", "SelectedClass", "Role" }) do
									local ok, aS = _pc(aQ.GetAttribute, aQ, aR)
									if ok and type(aS) == "string" then
										local aT = aO(aS)
										if aT then
											aJ.DetectedClass = aT
											return aT
										end
									end
								end
								for _, aR in _ip(aQ:GetChildren()) do
									if aR:IsA("Tool") then
										local n = _slw(aR.Name)
										if _sfi(n, "bow", 1, _T) or _sfi(n, "quiver", 1, _T) then
											aJ.DetectedClass = "Ranger"
											return "Ranger"
										elseif
											_sfi(n, "lute", 1, _T)
											or _sfi(n, "harp", 1, _T)
											or _sfi(n, "flute", 1, _T)
										then
											aJ.DetectedClass = "Bard"
											return "Bard"
										elseif
											_sfi(n, "staff", 1, _T)
											or _sfi(n, "tome", 1, _T)
											or _sfi(n, "wand", 1, _T)
										then
											aJ.DetectedClass = "Mage"
											return "Mage"
										elseif
											_sfi(n, "mace", 1, _T)
											or _sfi(n, "holy", 1, _T)
											or _sfi(n, "censer", 1, _T)
										then
											aJ.DetectedClass = "Priest"
											return "Priest"
										elseif
											_sfi(n, "gauntlet", 1, _T)
											or _sfi(n, "knuckle", 1, _T)
											or _sfi(n, "fist", 1, _T)
										then
											aJ.DetectedClass = "Brawler"
											return "Brawler"
										end
									end
								end
							end
							local pg = aK.getPlayerGui()
							if pg then
								for _, aR in _ip({ "ClassLabel", "ClassText", "ClassName", "CurrentClass" }) do
									local aS = pg:FindFirstChild(aR, _T)
									if aS and (aS:IsA("TextLabel") or aS:IsA("TextButton")) then
										local aT = aO(aS.Text)
										if aT then
											aJ.DetectedClass = aT
											return aT
										end
									end
								end
								local aR = pg:FindFirstChild("TurnScrollingFrame", _T)
								if aR then
									for _, aS in _ip(aR:GetDescendants()) do
										if aS:IsA("GuiButton") and aS.Visible then
											local aT = _slw(aS.Name .. " " .. _ts(aS.Text))
											if
												_sfi(aT, "smite", 1, _T)
												or _sfi(aT, "heal", 1, _T)
												or _sfi(aT, "sanctuary", 1, _T)
											then
												aJ.DetectedClass = "Priest"
												return "Priest"
											elseif
												_sfi(aT, "volley", 1, _T)
												or _sfi(aT, "arrow", 1, _T)
												or _sfi(aT, "aimed", 1, _T)
											then
												aJ.DetectedClass = "Ranger"
												return "Ranger"
											elseif
												_sfi(aT, "fireball", 1, _T)
												or _sfi(aT, "arcane", 1, _T)
												or _sfi(aT, "meteor", 1, _T)
											then
												aJ.DetectedClass = "Mage"
												return "Mage"
											elseif
												_sfi(aT, "inspire", 1, _T)
												or _sfi(aT, "chord", 1, _T)
												or _sfi(aT, "ballad", 1, _T)
											then
												aJ.DetectedClass = "Bard"
												return "Bard"
											elseif
												_sfi(aT, "uppercut", 1, _T)
												or _sfi(aT, "haymaker", 1, _T)
												or _sfi(aT, "brawl", 1, _T)
											then
												aJ.DetectedClass = "Brawler"
												return "Brawler"
											end
										end
									end
								end
							end
							return aJ.DetectedClass or "Brawler"
						end
						function aL.getClassProfile(aP)
							local aQ = aO(aP) or aL.detectPlayerClass()
							return aM[aQ] or aM.Brawler
						end
						function aL.getAllProfiles()
							return aM
						end
						function aL.computePartyHealthSnapshot()
							local aP =
								{ lowestHP = aG(), lowestPlayer = av, avgHP = aG(), injuredCount = 0, partyCount = 1 }
							local aQ = _tn(aA("SelfHealHPThreshold", 45)) or 45
							local aR = _tn(aA("HealAllyHPThreshold", 55)) or 55
							if aP.lowestHP <= aQ then
								aP.injuredCount = 1
							end
							if not ap then
								return aP
							end
							local aS = aP.lowestHP
							for _, aT in _ip(ap:GetPlayers()) do
								if aT ~= av and aT.Character then
									local aU = aT.Character:FindFirstChildOfClass("Humanoid")
									if aU and aU.MaxHealth > 0 and aU.Health > 0 then
										local aV = (aU.Health / aU.MaxHealth) * 100
										aP.partyCount += 1
										aS += aV
										if aV < aP.lowestHP then
											aP.lowestHP = aV
											aP.lowestPlayer = aT
										end
										if aV <= aR then
											aP.injuredCount += 1
										end
									end
								end
							end
							aP.avgHP = aS / _mx(aP.partyCount, 1)
							return aP
						end
					end
					local aM = {}
					do
						local aN = {
							"Enemies",
							"Mobs",
							"Bosses",
							"WorldBosses",
							"DungeonEnemies",
							"WaveEnemies",
							"NPCs",
							"Entities",
						}
						local aO = {
							"boss",
							"king",
							"queen",
							"lord",
							"overlord",
							"dragon",
							"warden",
							"titan",
							"colossus",
							"archmage",
							"lich",
							"champion",
							"commander",
							"general",
							"guardian",
							"emperor",
						}
						local aP = {
							"archer",
							"ranger",
							"mage",
							"wizard",
							"warlock",
							"sorcerer",
							"necromancer",
							"sniper",
							"crossbow",
							"gunner",
							"caster",
							"shaman",
							"priest",
							"cultist",
						}
						local function aQ(aR, aS)
							local aT = _slw(_ts(aR or ""))
							for _, kw in _ip(aS) do
								if _sfi(aT, kw, 1, _T) then
									return _T
								end
							end
							return _F
						end
						function aM.classifyEnemyModel(aR, aS)
							if not aR or not aR:IsA("Model") or not aR.Parent then
								return nil
							end
							local aT = aE()
							if aT and aR == aT then
								return nil
							end
							if aK.isPlayerModel(aR) then
								return nil
							end
							local aU = aR:FindFirstChildOfClass("Humanoid")
							local aV = aK.getRootPart(aR)
							if not aV then
								return nil
							end
							local hp = aU and aU.Health
								or _tn(aR:GetAttribute("Health"))
								or _tn(aR:GetAttribute("HP"))
								or 100
							local aW = aU and aU.MaxHealth
								or _tn(aR:GetAttribute("MaxHealth"))
								or _tn(aR:GetAttribute("MaxHP"))
								or _mx(hp, 100)
							if hp <= 0 then
								return nil
							end
							local aX = aS and (aV.Position - aS).Magnitude or 0
							local aY = aW > 0 and (hp / aW) * 100 or 100
							local aZ = aK.getNpcIdentifier(aR)
							local a0 = aR:GetAttribute("IsBoss") == _T or aR:GetAttribute("Boss") == _T
							local a1 = _slw(_ts(aR:GetAttribute("Tier") or aR:GetAttribute("Rarity") or ""))
							local a2 = _slw(aR.Parent and aR.Parent.Name or "")
							local a3 = a0
								or _sfi(a2, "boss", 1, _T) ~= nil
								or _sfi(a1, "boss", 1, _T) ~= nil
								or aQ(aR.Name, aO)
								or (aW >= 1200)
							local a4 = not a3
								and (aR:GetAttribute("Elite") == _T or _sfi(a1, "elite", 1, _T) ~= nil or aW >= 450)
							local a5 = aR:GetAttribute("Ranged") == _T or aQ(aR.Name, aP)
							local a6 = (a3 and 500 or 0) + (a4 and 180 or 0) + (a5 and 65 or 40) + _mx(0, 120 - aX)
							return {
								model = aR,
								humanoid = aU,
								root = aV,
								position = aV.Position,
								name = aK.getEntityLabel(aR),
								rawName = aR.Name,
								npcId = aZ,
								hp = hp,
								maxHp = aW,
								hpPct = aY,
								distance = aX,
								isBoss = a3,
								isElite = a4,
								isRanged = a5,
								threatScore = a6,
							}
						end
						function aM.scanActiveTargets(aR)
							local aS = _tn(aR) or _tn(aA("TargetMaxRange", 160)) or 160
							local aT = aK.getRootPart()
							local aU = aT and aT.Position or nil
							local aV = {}
							local aW = {}
							local function aX(m)
								if aW[m] then
									return
								end
								aW[m] = _T
								local aY = aM.classifyEnemyModel(m, aU)
								if aY and (not aU or aY.distance <= aS) then
									_tin(aV, aY)
								end
							end
							for _, aY in _ip(aN) do
								local aZ = workspace:FindFirstChild(aY)
								if aZ then
									for _, a0 in _ip(aZ:GetChildren()) do
										if a0:IsA("Model") then
											aX(a0)
										elseif a0:IsA("Folder") then
											for _, a1 in _ip(a0:GetChildren()) do
												if a1:IsA("Model") then
													aX(a1)
												end
											end
										end
									end
								end
							end
							if #aV == 0 then
								for _, aY in _ip(workspace:GetChildren()) do
									if aY:IsA("Model") and aY:FindFirstChildOfClass("Humanoid") then
										local aZ = aK.getNpcIdentifier(aY)
										if
											aZ ~= nil
											or aY:GetAttribute("Enemy") == _T
											or aY:GetAttribute("Hostile") == _T
											or aQ(aY.Name, aO)
										then
											aX(aY)
										end
									end
								end
							end
							local aY = 0
							local aZ = 0
							local a0 = (_tn(aA("KiteMeleeRange", 7)) or 7) + 4
							for _, a1 in _ip(aV) do
								if a1.isBoss then
									aZ += 1
								end
								if a1.distance <= a0 then
									aY += 1
								end
							end
							if aJ.LastWaveCount == 0 and #aV > 0 then
								aJ.WaveIndex += 1
							elseif aJ.LastWaveCount > 0 and #aV == 0 then
								aJ.WavesCleared += 1
							end
							aJ.LastWaveCount = #aV
							return aV,
								{
									total = #aV,
									bossCount = aZ,
									meleeThreatCount = aY,
									waveIndex = aJ.WaveIndex,
									wavesCleared = aJ.WavesCleared,
								}
						end
						function aM.selectBestTarget(aR, aS)
							if type(aR) ~= "table" or #aR == 0 then
								aJ.LockedTarget = nil
								return nil
							end
							local aT = _ts(aS or aA("TargetPriorityMode", "Boss > Lowest HP"))
							local aU = aA("AutoTargetBosses", _T)
							local aV = aJ.LockedTarget
							local aW = nil
							local aX = -math.huge
							for _, aY in _ip(aR) do
								local aZ = 0
								if aU and aY.isBoss and _sfi(aT, "Boss", 1, _T) then
									aZ += 10000
								elseif aU and aY.isBoss then
									aZ += 400
								end
								if aY.isElite then
									aZ += 150
								end
								if aT == "Boss > Lowest HP" or aT == "Lowest HP" then
									aZ += (100 - aY.hpPct) * 6 - aY.distance * 0.65
								elseif aT == "Boss > Nearest" or aT == "Nearest" then
									aZ += _mx(0, 400 - aY.distance * 2.5)
								elseif aT == "Highest Threat" then
									aZ += aY.threatScore
								else
									aZ += (100 - aY.hpPct) * 4 - aY.distance
								end
								if aV and aY.model == aV then
									aZ += 45
								end
								if aZ > aX then
									aX = aZ
									aW = aY
								end
							end
							if aW then
								if aJ.LockedTarget ~= aW.model then
									aJ.LockedTarget = aW.model
									aJ.LockedTargetAt = os.clock()
								end
							else
								aJ.LockedTarget = nil
							end
							return aW
						end
					end
					local aN = {}
					do
						local aO = {
							"Effects",
							"Telegraphs",
							"Projectiles",
							"AOE",
							"AoE",
							"Hazards",
							"VFX",
							"AttackEffects",
							"Warnings",
						}
						local aP = {
							"telegraph",
							"warning",
							"aoe",
							"danger",
							"hazard",
							"meteor",
							"slam",
							"blast",
							"shockwave",
							"explosion",
							"fireball",
							"arrow",
							"projectile",
							"slash",
							"zone",
							"circle",
							"indicator",
							"beam",
						}
						local function aQ(aR)
							if _tf(aR) ~= "Color3" then
								return _F
							end
							return aR.R >= 0.72 and aR.G <= 0.38 and aR.B <= 0.38
						end
						local function aR(aS)
							local aT = _slw(_ts(aS or ""))
							for _, kw in _ip(aP) do
								if _sfi(aT, kw, 1, _T) then
									return _T
								end
							end
							return _F
						end
						local function aS(aT, aU)
							if not aT or not aT.Parent then
								return nil
							end
							if aT:IsA("BasePart") then
								if aT.Transparency >= 0.96 and not aR(aT.Name) then
									return nil
								end
								local aV = aT:GetAttribute("Danger") == _T
									or aT:GetAttribute("Hostile") == _T
									or aT:GetAttribute("Damage") ~= nil
								if
									aV
									or aR(aT.Name)
									or (aQ(aT.Color) and aT.Size.Magnitude >= 4 and not aT.CanCollide)
								then
									local aW = _mx(aT.Size.X, aT.Size.Z) * 0.5
									if aW < 2 then
										aW = aU
									end
									return {
										inst = aT,
										pos = aT.Position,
										radius = _mc(aW, 3, 45),
										velocity = aT.AssemblyLinearVelocity,
									}
								end
							elseif aT:IsA("Model") then
								local p = aT.PrimaryPart or aT:FindFirstChildWhichIsA("BasePart")
								if p and (aR(aT.Name) or aT:GetAttribute("Danger") == _T) then
									local ok, _, sz = _pc(aT.GetBoundingBox, aT)
									local aV = (ok and _tf(sz) == "Vector3") and (_mx(sz.X, sz.Z) * 0.5) or aU
									return {
										inst = aT,
										pos = p.Position,
										radius = _mc(aV, 3, 45),
										velocity = p.AssemblyLinearVelocity,
									}
								end
							end
							return nil
						end
						function aN.scanAoEHazards()
							local aT = _tn(aA("AoEDangerRadius", 14)) or 14
							local aU = {}
							local aV = aK.getRootPart()
							local aW = aV and aV.Position or nil
							for _, aX in _ip(aO) do
								local aY = workspace:FindFirstChild(aX)
								if aY then
									for _, aZ in _ip(aY:GetChildren()) do
										local hz = aS(aZ, aT)
										if hz and (not aW or (hz.pos - aW).Magnitude <= 90) then
											_tin(aU, hz)
										end
									end
								end
							end
							local aX = workspace:FindFirstChild("Enemies")
							if aX then
								for _, aY in _ip(aX:GetChildren()) do
									for _, aZ in _ip(aY:GetDescendants()) do
										if
											aZ:IsA("BasePart")
											and (
												aR(aZ.Name)
												or (aQ(aZ.Color) and not aZ.CanCollide and aZ.Size.Magnitude >= 5)
											)
										then
											local hz = aS(aZ, aT)
											if hz and (not aW or (hz.pos - aW).Magnitude <= 80) then
												_tin(aU, hz)
											end
										end
									end
								end
							end
							aJ.ActiveHazards = aU
							return aU
						end
						function aN.isPointThreatened(aT, aU, aV)
							if _tf(aT) ~= "Vector3" or type(aU) ~= "table" then
								return _F, 0
							end
							local aW = _tn(aV) or 2.5
							local aX = 0
							for _, hz in _ip(aU) do
								local aY = hz.pos
								if hz.velocity and hz.velocity.Magnitude > 5 then
									aY = aY + hz.velocity * 0.2
								end
								local aZ = _vn(aT.X - aY.X, 0, aT.Z - aY.Z)
								local a0 = aZ.Magnitude
								local a1 = hz.radius + aW
								if a0 < a1 then
									local a2 = a1 - a0
									if a2 > aX then
										aX = a2
									end
								end
							end
							return aX > 0, aX
						end
						function aN.computeDesiredPosition(aT, aU, aV, aW, dt)
							local aX = aA("AutoAoEDodge", _T)
							local aY = aA("AutoKiteEnabled", _F)
							local aZ = _tn(aA("AoEDangerRadius", 14)) or 14
							local a0 = _tn(aA("KitePreferredRange", aV.PreferredRange or 20)) or 20
							local a1 = _tn(aA("KiteMeleeRange", 7)) or 7
							local a2 = _tn(aA("KiteStrafeSpeed", 1.6)) or 1.6
							if aX and type(aW) == "table" and #aW > 0 then
								local a3, _ = aN.isPointThreatened(aT, aW, 2.5)
								if a3 then
									local a4 = nil
									local a5 = math.huge
									local a6 = aU and aU.position or aT
									for a7 = 0, 11 do
										local a8 = (a7 / 12) * math.pi * 2
										local a9 = aT + _vn(math.cos(a8), 0, math.sin(a8)) * (aZ + 3)
										local a_, ba = aN.isPointThreatened(a9, aW, 2.5)
										local bc = (_vn(a9.X, a6.Y, a9.Z) - a6).Magnitude
										local bd = _ma(bc - a0) * 0.35
										local be = (a_ and (1000 + ba * 40) or 0) + bd
										if be < a5 then
											a5 = be
											a4 = _vn(a9.X, aT.Y, a9.Z)
										end
									end
									if a4 then
										return a4, _T
									end
								end
							end
							if not aY or not aU or not aU.position then
								return nil, _F
							end
							local a3 = aU.position
							local a4 = _vn(aT.X - a3.X, 0, aT.Z - a3.Z)
							local a5 = a4.Magnitude
							local a6 = (aV.Role == "MeleeBruiser") and (aG() > (aV.LowHPKitePct or 28))
							if a6 then
								if a5 > a1 + 1.5 then
									local a7 = a5 > 0.1 and a4.Unit or _vn(0, 0, 1)
									local a8 = _vn(a3.X, aT.Y, a3.Z) + a7 * _mx(a1 - 1, 2.5)
									if not aX or not aN.isPointThreatened(a8, aW, 2.0) then
										return a8, _F
									end
								end
								return nil, _F
							end
							aJ.KiteAngle = (aJ.KiteAngle + a2 * (_tn(dt) or 0.016)) % (math.pi * 2)
							local a7 = _mx(a0, a1 + 6)
							local a8 = a5 > 0.1 and math.atan2(a4.Z, a4.X) or 0
							local a9 = a8 + math.sin(aJ.KiteAngle) * 0.55
							if a5 < a1 + 3 then
								a9 = a8
								a7 = a0 + 4
							end
							local a_ = _vn(a3.X + math.cos(a9) * a7, aT.Y, a3.Z + math.sin(a9) * a7)
							if aX and aN.isPointThreatened(a_, aW, 2.0) then
								for ba = 1, 6 do
									local bc = a9 + ba * (math.pi / 6)
									local bd = _vn(a3.X + math.cos(bc) * a7, aT.Y, a3.Z + math.sin(bc) * a7)
									if not aN.isPointThreatened(bd, aW, 2.0) then
										a_ = bd
										break
									end
								end
							end
							if (a_ - aT).Magnitude < 1.8 then
								return nil, _F
							end
							return a_, _F
						end
						function aN.applyMovement(aT, aU, aV, dt)
							local aW = aF()
							local aX = aK.getRootPart()
							if not aW or not aX then
								return
							end
							if aA("FaceTargetInCombat", _T) and aU and aU.position then
								local aY = _vn(aU.position.X, aX.Position.Y, aU.position.Z)
								if (aY - aX.Position).Magnitude > 0.5 then
									aX.CFrame = _CF.lookAt(aX.Position, aY)
								end
							end
							if not aT then
								return
							end
							local aY = _ts(aA("DodgeMethod", "Velocity / MoveTo"))
							if aY == "CFrame Glide" then
								local aZ = _tn(aA("GlideSpeed", 52)) or 52
								aK.smoothGlideStep(aX, aT, aV and (aZ * 1.35) or aZ, dt)
							elseif aY == "Instant Step" and aV then
								local aZ = aX.CFrame.Rotation
								aX.CFrame = _cf(aT) * aZ
							else
								_pc(aW.MoveTo, aW, aT)
							end
							if aV and os.clock() - aJ.LastDodgeAt > 0.65 then
								aJ.LastDodgeAt = os.clock()
								aJ.DodgesPerformed += 1
							end
						end
					end
					local aO = {}
					do
						local aP = {
							"CastSkill",
							"UseAbility",
							"CombatAction",
							"AbilityEvent",
							"AttackEvent",
							"UseSkill",
							"SkillEvent",
						}
						local function aQ(aR)
							local aS = { _ts(aR.Name or ""), _ts(aR.Text or "") }
							for _, aT in _ip({ "SkillName", "AbilityName", "Tooltip", "Description", "Category", "Type" }) do
								local ok, aU = _pc(aR.GetAttribute, aR, aT)
								if ok and type(aU) == "string" and aU ~= "" then
									_tin(aS, aU)
								end
							end
							for _, ch in _ip(aR:GetChildren()) do
								if ch:IsA("TextLabel") and type(ch.Text) == "string" and ch.Text ~= "" then
									_tin(aS, ch.Text)
								end
							end
							return _slw(_tcc(aS, " "))
						end
						local function aR(aS)
							if not aS or not aS:IsA("GuiButton") or not aS.Visible then
								return _F
							end
							if aS.Active == _F then
								return _F
							end
							local aT, aU = _pc(aS.GetAttribute, aS, "OnCooldown")
							if aT and aU == _T then
								return _F
							end
							local aV, aW = _pc(aS.GetAttribute, aS, "Disabled")
							if aV and aW == _T then
								return _F
							end
							local aX = nil
							local aY, aZ = _pc(aS.GetAttribute, aS, "Cooldown")
							if aY and type(aZ) == "number" then
								aX = aZ
							end
							if aX and aX > 0 then
								return _F
							end
							if
								aS.BackgroundTransparency
								and aS.BackgroundTransparency >= 0.92
								and aS.TextTransparency
								and aS.TextTransparency >= 0.8
							then
								return _F
							end
							return _T
						end
						function aO.parseTurnState(pg)
							local aS =
								{ hasTurnFrame = _F, isPlayerTurn = _F, isEnemyActingNext = _F, turnText = "", buttons = {} }
							if not pg then
								return aS
							end
							local aT = pg:FindFirstChild("TurnScrollingFrame", _T)
							if aT then
								aS.hasTurnFrame = _T
								for _, aU in _ip(aT:GetDescendants()) do
									if aR(aU) then
										_tin(aS.buttons, aU)
									end
								end
								aS.isPlayerTurn = #aS.buttons > 0
							end
							local aU = pg:FindFirstChild("TurnText", _T)
							if aU and (aU:IsA("TextLabel") or aU:IsA("TextButton")) then
								local aV = _ts(aU.Text or "")
								aS.turnText = aV
								local aW = _slw(aV)
								if
									_sfi(aW, "enemy", 1, _T)
									and (_sfi(aW, "next", 1, _T) or _sfi(aW, "after", 1, _T) or _sfi(aW, "soon", 1, _T))
								then
									aS.isEnemyActingNext = _T
								end
								if _sfi(aW, "your turn", 1, _T) then
									aS.isPlayerTurn = _T
								end
							end
							return aS
						end
						function aO.scoreButton(aS, aT, aU, aV, aW, aX)
							local aY = aQ(aS)
							local aZ = _ts(aA("AutoplayMode", "Ability > End Turn"))
							local a0 = aA("SmartFocus", _T)
							local a1 = _tn(aA("SelfHealHPThreshold", 45)) or 45
							local a2 = _tn(aA("HealAllyHPThreshold", 55)) or 55
							local a3 = aG()
							local a4 = _sfi(aY, "end turn", 1, _T) ~= nil
								or _sfi(aY, "end", 1, _T) ~= nil
									and not _sfi(aY, "defend", 1, _T)
									and not _sfi(aY, "mend", 1, _T)
							local a5 = _sfi(aY, "focus", 1, _T) ~= nil
							if aZ == "End Turn" then
								return a4 and 1000 or -100, "EndTurn"
							elseif aZ == "Focus Only" then
								if a5 then
									return 950, "Focus"
								elseif a4 then
									return 100, "EndTurn"
								end
								return -50, "Skip"
							end
							local a6 = aJ.LastSkillButtonAt[aS.Name] or 0
							if os.clock() - a6 < 0.35 then
								return -10, "Cooldown"
							end
							if a4 then
								if aZ == "Ability > End Turn" then
									return 5, "EndTurn"
								end
								return 1, "EndTurn"
							end
							if a5 then
								if aZ == "Ability > Focus" then
									if a0 and (aX.isEnemyActingNext or a3 <= a1) then
										return -20, "SmartFocusSkip"
									end
									return 18, "Focus"
								end
								return 6, "Focus"
							end
							local a7 = 35
							local a8 = "Ability"
							local a9 = aV and aV.total or 1
							local a_ = aV and aV.meleeThreatCount or 0
							local ba = aU and aU.distance or 10
							local bc = aU and aU.hpPct or 100
							local bd = aU and aU.isBoss or _F
							if aA("EnableClassRotation", _T) and aT and type(aT.Skills) == "table" then
								for _, be in _ip(aT.Skills) do
									local bf = _F
									for _, kw in _ip(be.keywords) do
										if _sfi(aY, kw, 1, _T) then
											bf = _T
											break
										end
									end
									if bf then
										local bh = be.priority
										local bi = os.clock()
										local bj = aJ.LastBuffCastAt[be.id] or 0
										if be.category == "Buff" and bi - bj < (be.cooldown or 8) then
											bh -= 45
										end
										if be.selfHeal and a3 > a1 then
											bh -= 50
										elseif be.selfHeal and a3 <= a1 then
											bh += 45
										end
										if be.allyHeal and aW and aW.lowestHP > a2 then
											bh -= 48
										elseif be.allyHeal and aW and aW.injuredCount > 0 then
											bh += 35 + aW.injuredCount * 10
										end
										if be.selfHPPctMax and a3 > be.selfHPPctMax then
											bh -= 40
										end
										if be.targetHPPctMax and bc > be.targetHPPctMax then
											bh -= 35
										elseif be.targetHPPctMax and bc <= be.targetHPPctMax then
											bh += 25
										end
										if be.minEnemies and a9 < be.minEnemies then
											bh -= 22
										elseif be.minEnemies and a9 >= be.minEnemies then
											bh += 18
										end
										if be.meleeThreatOnly and a_ == 0 then
											bh -= 42
										elseif be.meleeThreatOnly and a_ > 0 then
											bh += 28
										end
										if be.minTargetDist and ba < be.minTargetDist then
											bh -= 30
										end
										if be.preferBoss and bd then
											bh += 20
										end
										if bh > a7 then
											a7 = bh
											a8 = be.category
										end
									end
								end
							end
							if _sfi(aY, "ability", 1, _T) or _sfi(aY, "strike", 1, _T) or _sfi(aY, "attack", 1, _T) then
								a7 = _mx(a7, 55)
							end
							return a7, a8
						end
						function aO.executeTurnCombatStep(pg, aS, aT, aU)
							local aV = _tn(aA("SkillActionInterval", 0.45)) or 0.45
							if os.clock() - aJ.LastCombatActionAt < aV then
								return _F
							end
							local aW = aO.parseTurnState(pg)
							if not aW.hasTurnFrame or #aW.buttons == 0 then
								return _F
							end
							local aX = aL.computePartyHealthSnapshot()
							local aY = {}
							for _, aZ in _ip(aW.buttons) do
								local sc, a0 = aO.scoreButton(aZ, aU, aS, aT, aX, aW)
								if sc > 0 then
									_tin(aY, { button = aZ, score = sc, category = a0 })
								end
							end
							if #aY == 0 then
								return _F
							end
							table.sort(aY, function(a, b)
								return a.score > b.score
							end)
							local aZ = aY[1]
							if aZ and aZ.button then
								if aZ.category == "EndTurn" then
									local a0 = _tn(aA("SmartEndTurnDelay", 0.25)) or 0.25
									if os.clock() - aJ.LastCombatActionAt < aV + a0 then
										return _F
									end
								end
								local a0 = aD(aZ.button)
								if a0 then
									aJ.LastCombatActionAt = os.clock()
									aJ.LastSkillButtonAt[aZ.button.Name] = os.clock()
									aJ.LastBuffCastAt[aZ.category] = os.clock()
									aJ.LastButtonClickedName = aZ.button.Name
									aJ.TurnsExecuted += 1
									if aZ.category ~= "EndTurn" then
										aJ.SkillsCast += 1
									end
									return _T
								end
							end
							if aS and aS.model then
								for _, a0 in _ip(aP) do
									if aB(a0) then
										aC(a0, aS.model)
										aJ.LastCombatActionAt = os.clock()
										aJ.SkillsCast += 1
										return _T
									end
								end
							end
							return _F
						end
						function aO.executeRealtimeCombatStep(aS, aT)
							if not aS or not aS.model then
								return _F
							end
							if os.clock() - aJ.LastRealtimeActionAt < 0.35 then
								return _F
							end
							local aU = aE()
							if not aU then
								return _F
							end
							local aV = (aT and aT.MaxRange or 30) + 6
							if aS.distance > aV then
								return _F
							end
							local aW = aU:FindFirstChildOfClass("Tool")
							if not aW and av then
								local bp = av:FindFirstChild("Backpack")
								if bp then
									local aX = bp:FindFirstChildOfClass("Tool")
									local aY = aF()
									if aX and aY then
										_pc(aY.EquipTool, aY, aX)
										aW = aX
									end
								end
							end
							if aW then
								_pc(aW.Activate, aW)
								aJ.LastRealtimeActionAt = os.clock()
								aJ.SkillsCast += 1
								return _T
							end
							return _F
						end
					end
					local aP = {}
					do
						local aQ = { "Chests", "Loot", "Drops", "Rewards", "Pickups", "Items", "Coins", "Treasures" }
						local aR = {
							"chest",
							"loot",
							"drop",
							"reward",
							"treasure",
							"pouch",
							"coin",
							"gold",
							"cealt",
							"crate",
							"orb",
							"relic",
							"cache",
						}
						local aS = { "Loot", "Reward", "Chest", "Victory", "CardSelection", "Draft", "Drops" }
						local aT = { "claim", "collect", "take", "accept", "open", "grab", "confirm" }
						local function aU(aV, aW)
							local aX = _slw(_ts(aV or ""))
							for _, kw in _ip(aW) do
								if _sfi(aX, kw, 1, _T) then
									return _T
								end
							end
							return _F
						end
						function aP.scanWorldLoot(aV)
							local aW = _tn(aV) or _tn(aA("LootCollectRadius", 90)) or 90
							local aX = aK.getRootPart()
							local aY = aX and aX.Position or nil
							if not aY then
								return {}
							end
							local aZ = os.clock()
							local a0 = {}
							local a1 = {}
							local function a2(a3)
								if not a3 or not a3.Parent or a1[a3] then
									return
								end
								a1[a3] = _T
								local a4 = aJ.ClaimedCooldowns[a3]
								if a4 and aZ - a4 < 4.0 then
									return
								end
								if aK.isPlayerModel(a3) then
									return
								end
								local a5 = aK.resolvePosition(a3)
								if not a5 then
									return
								end
								local a6 = (a5 - aY).Magnitude
								if a6 > aW then
									return
								end
								local a7 = a3:IsA("ProximityPrompt") and a3
									or a3:FindFirstChildWhichIsA("ProximityPrompt", _T)
								local cd = a3:IsA("ClickDetector") and a3
									or a3:FindFirstChildWhichIsA("ClickDetector", _T)
								local a8 = a3:FindFirstChildWhichIsA("TouchTransmitter", _T)
								if a7 or cd or a8 or aU(a3.Name, aR) then
									_tin(
										a0,
										{ instance = a3, position = a5, distance = a6, prompt = a7, clickDetector = cd, touch = a8 }
									)
								end
							end
							for _, a3 in _ip(aQ) do
								local a4 = workspace:FindFirstChild(a3)
								if a4 then
									for _, a5 in _ip(a4:GetChildren()) do
										a2(a5)
									end
								end
							end
							for _, a3 in _ip(workspace:GetChildren()) do
								if (a3:IsA("Model") or a3:IsA("BasePart")) and aU(a3.Name, aR) then
									a2(a3)
								end
							end
							table.sort(a0, function(a, b)
								return a.distance < b.distance
							end)
							return a0
						end
						function aP.claimWorldEntry(aV)
							if not aV or not aV.instance or not aV.instance.Parent then
								return _F
							end
							local aW = _F
							if aA("UseProximityPrompt", _T) and aV.prompt then
								aW = aK.triggerProximityPrompt(aV.prompt) or aW
							end
							if aA("UseClickDetector", _T) and aV.clickDetector then
								aW = aK.triggerClickDetector(aV.clickDetector) or aW
							end
							if
								aA("UseTouchInterest", _T)
								and (aV.touch or aV.instance:IsA("BasePart") or aV.instance:IsA("Model"))
							then
								aW = aK.triggerTouchInterest(aV.instance) or aW
							end
							for _, aX in _ip({ "OpenChest", "ClaimLoot", "ClaimReward", "CollectDrop", "PickupLoot" }) do
								if aB(aX) then
									aC(aX, aV.instance)
									aW = _T
								end
							end
							if aW then
								aJ.ClaimedCooldowns[aV.instance] = os.clock()
								aJ.ChestsClaimed += 1
							end
							return aW
						end
						function aP.claimGuiRewards(pg)
							if not pg or not aA("AutoClaimRewards", _T) then
								return _F
							end
							local aV = _F
							for _, aW in _ip(pg:GetChildren()) do
								if aW:IsA("ScreenGui") and aW.Enabled ~= _F and aU(aW.Name, aS) then
									for _, aX in _ip(aW:GetDescendants()) do
										if aX:IsA("GuiButton") and aX.Visible and aX.Active ~= _F then
											local aY = aX.Name .. " " .. _ts(aX.Text)
											if aU(aY, aT) then
												if aD(aX) then
													aV = _T
													aJ.ChestsClaimed += 1
												end
											end
										end
									end
								end
							end
							return aV
						end
						function aP.stepLootAndRewards(pg)
							if os.clock() - aJ.LastLootScanAt < 0.85 then
								return _F
							end
							aJ.LastLootScanAt = os.clock()
							local aV = _F
							if aA("AutoClaimRewards", _T) then
								aV = aP.claimGuiRewards(pg) or aV
							end
							if aA("AutoLootChests", _T) then
								local aW = aP.scanWorldLoot()
								if #aW > 0 then
									local aX = aW[1]
									local aY = aK.getRootPart()
									if aY and aX.distance > 12 and aX.distance <= 60 then
										local aZ = aF()
										if aZ then
											_pc(aZ.MoveTo, aZ, aX.position)
										end
									end
									if aP.claimWorldEntry(aX) then
										aV = _T
									end
								end
							end
							return aV
						end
					end
					local aQ = {}
					do
						function aQ.computeModifierGains()
							local aR = os.clock()
							if aR - aJ.ModifierCache.updatedAt < 4.0 then
								return aJ.ModifierCache.prestige, aJ.ModifierCache.cealt
							end
							local aS = 0
							local aT = 0
							local aU = aq and aq:FindFirstChild("Dictionaries")
							local aV = aU and aU:FindFirstChild("GameModifiers")
							local aW = aA("SelectedModifiers", nil)
							if aV then
								for _, aX in _ip(aV:GetChildren()) do
									local aY = (type(aW) == "table" and aW[aX.Name] == _T)
										or (aX:GetAttribute("Enabled") == _T)
									if aY then
										aS += _tn(aX:GetAttribute("PrestigeGain")) or 0
										aT += _tn(aX:GetAttribute("CealtGain")) or 0
									end
								end
							end
							aJ.ModifierCache.prestige = aS
							aJ.ModifierCache.cealt = aT
							aJ.ModifierCache.updatedAt = aR
							return aS, aT
						end
						function aQ.notifyGoalOnRunStart()
							if aJ.GoalNotifiedForRun then
								return
							end
							if av and av:GetAttribute("DisableAchievements") then
								return
							end
							if not aA("AchGoalHUD", _T) and not aA("ShowGoalOnStart", _F) then
								return
							end
							local aR = _ts(aA("AchGoal", "None"))
							if aR == "" or aR == "None" then
								return
							end
							aJ.GoalNotifiedForRun = _T
							local aS, aT = aQ.computeModifierGains()
							local aU = ""
							if aS > 0 or aT > 0 then
								aU = _sf(" (Prestige +%d%% | Cealt +%d%%)", aS, aT)
							end
							aK.safeNotify("Achievement Goal", "Active Goal: " .. aR .. aU, 5)
						end
						function aQ.updateStatusHUD(aR, aS)
							if os.clock() - aJ.LastStatusUpdateAt < 0.4 then
								return
							end
							aJ.LastStatusUpdateAt = os.clock()
							local aT = _ts(aA("AchGoal", "None"))
							local aU, aV = aQ.computeModifierGains()
							local aW = aK.getPlayerResources()
							if al.GoalLabel and type(al.GoalLabel.SetText) == "function" then
								local aX = ""
								if aV > 0 or aU > 0 then
									aX = _sf("  |  Cealt: +%d%%  |  Prestige: +%d%%", aV, aU)
								end
								_pc(al.GoalLabel.SetText, al.GoalLabel, "Goal: " .. aT .. aX)
							end
							if aJ.GoalHudLabel and type(aJ.GoalHudLabel.SetText) == "function" then
								_pc(
									aJ.GoalHudLabel.SetText,
									aJ.GoalHudLabel,
									_sf("Goal: %s | Prestige +%d%% | Cealt +%d%%", aT, aU, aV)
								)
							end
							if aJ.StatusLabel and type(aJ.StatusLabel.SetText) == "function" then
								local aX = aJ.RunStartedAt > 0 and aK.formatDuration(os.clock() - aJ.RunStartedAt)
									or "0s"
								_pc(
									aJ.StatusLabel.SetText,
									aJ.StatusLabel,
									_sf(
										"FSM: %s | Class: %s | HP: %d%% | Wave: %d | Turns: %d | Loot: %d | %s",
										_ts(aJ.FSMPhase),
										_ts(aJ.DetectedClass),
										_mf(aW.hpPct + 0.5),
										aS and aS.waveIndex or aJ.WaveIndex,
										aJ.TurnsExecuted,
										aJ.ChestsClaimed,
										aX
									)
								)
							end
							if aJ.TargetLabel and type(aJ.TargetLabel.SetText) == "function" then
								if aR then
									local aX = aR.isBoss and "[BOSS] " or (aR.isElite and "[ELITE] " or "")
									_pc(
										aJ.TargetLabel.SetText,
										aJ.TargetLabel,
										_sf(
											"Target: %s%s (%d%% HP, %.1f studs) | Enemies: %d",
											aX,
											_ts(aR.name),
											_mf(aR.hpPct + 0.5),
											aR.distance,
											aS and aS.total or 1
										)
									)
								else
									_pc(aJ.TargetLabel.SetText, aJ.TargetLabel, "Target: None | Active Enemies: 0")
								end
							end
						end
					end
					local aR = {}
					do
						local function aS(aT)
							return aT ~= nil and aT.Enabled ~= _F
						end
						local function aT(aU)
							if not aU then
								return _F
							end
							if aU:IsA("ScreenGui") and aU.Enabled == _F then
								return _F
							end
							local aV = aU:FindFirstChild("Frame")
							if aV and aV:IsA("GuiObject") then
								return aV.Visible
							end
							return _T
						end
						function aR.detectPhase(pg, aU)
							if not pg then
								return "Idle"
							end
							for _, aV in _ip(pg:GetChildren()) do
								if aV:IsA("ScreenGui") then
									local aW = _slw(aV.Name)
									if (_sfi(aW, "gameover", 1, _T) or _sfi(aW, "replay", 1, _T)) and aT(aV) then
										return "GameOver"
									end
								end
							end
							local aV = pg:FindFirstChild("TitleScreen")
							if aV and aS(aV) then
								local bg = aV:FindFirstChild("Background")
								local aW = bg and bg:FindFirstChild("Ready")
								if aW and aW.Visible then
									return "ReadyCheck"
								end
							end
							local aW = pg:FindFirstChild("ReadyButton", _T)
							if aW and aW:IsA("GuiButton") and aW.Visible then
								return "ReadyCheck"
							end
							local aX = pg:FindFirstChild("RestGUI")
							if aX and aS(aX) then
								local aY = aX:FindFirstChild("RestFrame")
								if aY and aY.Visible then
									return "RestStop"
								end
							end
							local aY = pg:FindFirstChild("sCENEgui") or pg:FindFirstChild("SceneClient")
							if aY and aS(aY) then
								local aZ = aY:FindFirstChildWhichIsA("Frame", _T)
								if not aZ or aZ.Visible then
									return "SceneVote"
								end
							end
							local aZ = pg:FindFirstChild("EncounterGUI")
							if aZ and aS(aZ) then
								local a0 = aZ:FindFirstChild("EncounterFrame", _T)
								if not a0 or a0.Visible then
									return "EncounterVote"
								end
							end
							local a0 = pg:FindFirstChild("TurnScrollingFrame", _T)
							if a0 and a0.Visible then
								return "Combat"
							end
							if aU and aU.total > 0 then
								return "Combat"
							end
							for _, a1 in _ip(pg:GetChildren()) do
								if a1:IsA("ScreenGui") and a1.Enabled ~= _F then
									local a2 = _slw(a1.Name)
									if
										_sfi(a2, "loot", 1, _T)
										or _sfi(a2, "reward", 1, _T)
										or _sfi(a2, "chest", 1, _T)
									then
										return "LootClaim"
									end
								end
							end
							if av and av:GetAttribute("inParty") then
								return "Lobby"
							end
							return "Idle"
						end
						function aR.handleReadyPhase(pg)
							if os.clock() - aJ.LastReadyActionAt < 0.75 then
								return
							end
							local aU = _F
							if pg then
								local aV = pg:FindFirstChild("TitleScreen")
								local bg = aV and aV:FindFirstChild("Background")
								local aW = bg and bg:FindFirstChild("Ready")
								if aW and aW:IsA("GuiButton") and aW.Visible then
									aU = aD(aW) or aU
								end
								local aX = pg:FindFirstChild("ReadyButton", _T)
								if aX and aX:IsA("GuiButton") and aX.Visible then
									aU = aD(aX) or aU
								end
							end
							aC("Ready")
							aJ.LastReadyActionAt = os.clock()
							if not aJ.InActiveRun then
								aJ.InActiveRun = _T
								aJ.RunStartedAt = os.clock()
								aJ.GoalNotifiedForRun = _F
								aQ.notifyGoalOnRunStart()
							end
							return aU
						end
						function aR.handleSceneVotePhase(pg)
							if os.clock() - aJ.LastVoteActionAt < 0.7 then
								return
							end
							local aU = _mx(1, _mf(_tn(aA("SceneVoteOption", 1)) or 1))
							local aV = pg and (pg:FindFirstChild("sCENEgui") or pg:FindFirstChild("SceneClient"))
							if aV and aV.Enabled ~= _F then
								local aW = {}
								for _, aX in _ip(aV:GetDescendants()) do
									if aX:IsA("GuiButton") and aX.Visible and aX.Active ~= _F then
										_tin(aW, aX)
									end
								end
								if aW[aU] then
									aD(aW[aU])
								elseif aW[1] then
									aD(aW[1])
								end
								aC("SceneEvent", aU)
								aJ.LastVoteActionAt = os.clock()
							end
						end
						function aR.handleEncounterVotePhase(pg)
							if os.clock() - aJ.LastVoteActionAt < 0.75 then
								return
							end
							local aU = pg and pg:FindFirstChild("EncounterGUI")
							if not aU or aU.Enabled == _F then
								return
							end
							local aV = _ts(aA("EncounterPriority", "First Option"))
							if aA("AvoidFights", _F) and aG() < (_tn(aA("AvoidFightsHP", 35)) or 35) then
								aV = "Short Rest"
							end
							local aW = _slw(aV)
							local aX = _F
							for _, aY in _ip(aU:GetDescendants()) do
								if aY:IsA("GuiButton") and aY.Visible and aY.Active ~= _F then
									local aZ = _slw(aY.Name .. " " .. _ts(aY.Text))
									if aV ~= "First Option" and _sfi(aZ, aW, 1, _T) then
										aX = aD(aY)
										if aX then
											break
										end
									end
								end
							end
							if not aX and aV == "First Option" then
								for _, aY in _ip(aU:GetDescendants()) do
									if aY:IsA("GuiButton") and aY.Visible and aY.Active ~= _F then
										aD(aY)
										break
									end
								end
							end
							aC("VotingEvent", aV)
							_tin(aJ.EncounterHistory, { choice = aV, ts = os.clock() })
							if #aJ.EncounterHistory > 30 then
								_trm(aJ.EncounterHistory, 1)
							end
							aJ.LastVoteActionAt = os.clock()
						end
						function aR.handleRestStopPhase(pg)
							if os.clock() - aJ.LastRestActionAt < 1.0 then
								return
							end
							aJ.LastRestActionAt = os.clock()
							if aA("AutoCraft", _F) and pg then
								local aU = pg:FindFirstChild("CraftingScrollingFrame", _T)
								if aU then
									for _, b in _ip(aU:GetDescendants()) do
										if b:IsA("GuiButton") and b.Visible and b.Active ~= _F then
											aD(b)
										end
									end
								end
							end
							if aA("AutoReady", _F) or aA("AutoplayCampaignFSM", _F) then
								local aU = pg and pg:FindFirstChild("RestGUI")
								local aV = aU and aU:FindFirstChild("RestFrame")
								if aV then
									for _, b in _ip(aV:GetDescendants()) do
										if
											b:IsA("GuiButton")
											and b.Visible
											and _sfi(_slw(b.Name .. " " .. _ts(b.Text)), "ready", 1, _T)
										then
											aD(b)
										end
									end
								end
								aC("Ready")
							end
						end
						function aR.handleGameOverPhase(pg)
							if os.clock() - aJ.LastReplayActionAt < 1.2 then
								return
							end
							aJ.LastReplayActionAt = os.clock()
							aJ.RunsCompleted += 1
							aJ.InActiveRun = _F
							aJ.GoalNotifiedForRun = _F
							if pg then
								for _, aU in _ip(pg:GetChildren()) do
									local aV = _slw(aU.Name)
									if _sfi(aV, "gameover", 1, _T) or _sfi(aV, "replay", 1, _T) then
										for _, b in _ip(aU:GetDescendants()) do
											if
												b:IsA("GuiButton")
												and b.Visible
												and _sfi(_slw(b.Name .. " " .. _ts(b.Text)), "replay", 1, _T)
											then
												aD(b)
											end
										end
									end
								end
							end
							aC("ReplayEvent")
						end
						function aR.step(dt)
							if S.Unloaded then
								return
							end
							local aU = aA("AutoplayCampaignFSM", _F)
							local aV = aA("Autoplay", _F)
							local aW = aA("AutoReady", _F)
							local aX = aA("AutoReplay", _F)
							local aY = aA("AutoScene", _F)
							local aZ = aA("AutoEncounter", _F)
							local a0 = aA("AutoLootChests", _T)
							local a1 = aA("AutoAoEDodge", _T)
							local a2 = aA("AutoKiteEnabled", _F)
							local a3 = aU or aV or aW or aX or aY or aZ or a0 or a1 or a2
							if not a3 then
								aJ.FSMPhase = "Idle"
								aQ.updateStatusHUD(nil, { total = 0, waveIndex = aJ.WaveIndex })
								return
							end
							local pg = aK.getPlayerGui()
							local a4 = aL.detectPlayerClass()
							local a5 = aL.getClassProfile(a4)
							local a6, a7 = aM.scanActiveTargets()
							local a8 = aM.selectBestTarget(a6)
							local a9 = (a1 or a2) and aN.scanAoEHazards() or {}
							local a_ = aR.detectPhase(pg, a7)
							if a_ ~= aJ.FSMPhase then
								aJ.PreviousPhase = aJ.FSMPhase
								aJ.FSMPhase = a_
								aJ.PhaseEnteredAt = os.clock()
								_tin(aJ.PhaseHistory, { phase = a_, ts = os.clock() })
								if #aJ.PhaseHistory > 40 then
									_trm(aJ.PhaseHistory, 1)
								end
								if a_ == "Combat" and not aJ.InActiveRun then
									aJ.InActiveRun = _T
									aJ.RunStartedAt = os.clock()
									aQ.notifyGoalOnRunStart()
								end
							end
							if aK.isLocalAlive() and (a1 or a2) then
								local ba = aK.getRootPart()
								if ba then
									local bc, bd = aN.computeDesiredPosition(ba.Position, a8, a5, a9, dt)
									aN.applyMovement(bc, a8, bd, dt)
								end
							end
							if a_ == "GameOver" then
								if aU or aX then
									aR.handleGameOverPhase(pg)
								end
							elseif a_ == "ReadyCheck" then
								if aU or aW then
									aR.handleReadyPhase(pg)
								end
							elseif a_ == "RestStop" then
								if aU or aW then
									aR.handleRestStopPhase(pg)
								end
							elseif a_ == "SceneVote" then
								if aU or aY then
									aR.handleSceneVotePhase(pg)
								end
							elseif a_ == "EncounterVote" then
								if aU or aZ then
									aR.handleEncounterVotePhase(pg)
								end
							elseif a_ == "Combat" then
								if aU or aV then
									local ba = aO.executeTurnCombatStep(pg, a8, a7, a5)
									if not ba and a8 then
										aO.executeRealtimeCombatStep(a8, a5)
									end
								end
							elseif a_ == "LootClaim" then
								aP.stepLootAndRewards(pg)
							end
							if (aU or a0) and (a_ == "Idle" or a_ == "Lobby" or a_ == "Combat" or a_ == "RestStop") then
								aP.stepLootAndRewards(pg)
							end
							aQ.updateStatusHUD(a8, a7)
						end
					end
					do
						local aS = am and am.Options or {}
						local aT = am and am.Toggles or nil
						local function aU(aV)
							return aS[aV] == nil and (not aT or aT[aV] == nil)
						end
						local function aV(aW, aX, aY)
							if aW and aU(aX) then
								return aW:AddToggle(aX, aY)
							end
							return nil
						end
						local function aW(aX, aY, aZ)
							if aX and aU(aY) then
								return aX:AddDropdown(aY, aZ)
							end
							return nil
						end
						local function aX(aY, aZ, a0)
							if aY and aU(aZ) then
								return aY:AddSlider(aZ, a0)
							end
							return nil
						end
						if ay and type(ay.AddGroupbox) == "function" then
							if aU("AutoplayCampaignFSM") or aU("AutoTargetBosses") or aU("AutoLootChests") then
								local aY = ay:AddGroupbox("Dungeon FSM & Targeting", "compass")
								aV(aY, "AutoplayCampaignFSM", {
									Text = "Full Campaign FSM",
									Description = "Runs end-to-end dungeon state machine (Ready, Vote, Combat, Loot, Replay)",
									Default = _F,
									Callback = function(v)
										ao.AutoplayCampaignFSM = v
									end,
								})
								aV(aY, "AutoTargetBosses", {
									Text = "Prioritize Bosses",
									Description = "Locks onto Boss and Elite targets over trash mobs",
									Default = _T,
									Callback = function(v)
										ao.AutoTargetBosses = v
									end,
								})
								aW(aY, "TargetPriorityMode", {
									Text = "Target Priority",
									Values = {
										"Boss > Lowest HP",
										"Boss > Nearest",
										"Lowest HP",
										"Highest Threat",
										"Nearest",
									},
									Default = "Boss > Lowest HP",
									Callback = function(v)
										ao.TargetPriorityMode = v
									end,
								})
								aX(aY, "TargetMaxRange", {
									Text = "Target Scan Range",
									Default = 160,
									Min = 40,
									Max = 400,
									Decimals = 0,
									Suffix = " studs",
									Callback = function(v)
										ao.TargetMaxRange = _tn(v) or 160
									end,
								})
								aV(aY, "AutoLootChests", {
									Text = "Auto Loot & Chests",
									Description = "Automatically collects nearby chests, drops, and prompts",
									Default = _T,
									Callback = function(v)
										ao.AutoLootChests = v
									end,
								})
								aV(aY, "AutoClaimRewards", {
									Text = "Auto Claim Reward UI",
									Description = "Clicks Claim/Collect buttons on post-wave reward screens",
									Default = _T,
									Callback = function(v)
										ao.AutoClaimRewards = v
									end,
								})
								aX(aY, "LootCollectRadius", {
									Text = "Loot Collect Radius",
									Default = 90,
									Min = 15,
									Max = 250,
									Decimals = 0,
									Suffix = " studs",
									Callback = function(v)
										ao.LootCollectRadius = _tn(v) or 90
									end,
								})
							end
							if aU("ActiveClassOverride") or aU("EnableClassRotation") then
								local aY = ay:AddGroupbox("Class Rotation & Skills", "sparkles")
								local aZ = { "Auto" }
								for _, a0 in _ip(aw) do
									_tin(aZ, a0)
								end
								aW(aY, "ActiveClassOverride", {
									Text = "Combat Class Profile",
									Description = "Auto-detects your class or forces a specific skill rotation",
									Values = aZ,
									Default = "Auto",
									Callback = function(v)
										ao.ActiveClassOverride = v
									end,
								})
								aV(aY, "EnableClassRotation", {
									Text = "Smart Class Rotation",
									Description = "Scores skills by class role, buffs, AoE count, and HP thresholds",
									Default = _T,
									Callback = function(v)
										ao.EnableClassRotation = v
									end,
								})
								aX(aY, "SelfHealHPThreshold", {
									Text = "Self Heal Threshold",
									Default = 45,
									Min = 10,
									Max = 90,
									Decimals = 0,
									Suffix = "%",
									Callback = function(v)
										ao.SelfHealHPThreshold = _tn(v) or 45
									end,
								})
								aX(aY, "HealAllyHPThreshold", {
									Text = "Ally Heal Threshold",
									Default = 55,
									Min = 15,
									Max = 95,
									Decimals = 0,
									Suffix = "%",
									Callback = function(v)
										ao.HealAllyHPThreshold = _tn(v) or 55
									end,
								})
								aX(aY, "SkillActionInterval", {
									Text = "Skill Cast Interval",
									Default = 0.45,
									Min = 0.15,
									Max = 1.5,
									Decimals = 2,
									Suffix = "s",
									Callback = function(v)
										ao.SkillActionInterval = _tn(v) or 0.45
									end,
								})
							end
							if aU("AutoKiteEnabled") or aU("AutoAoEDodge") then
								local aY = ay:AddGroupbox("Kiting & AoE Dodge", "wind")
								aV(aY, "AutoAoEDodge", {
									Text = "Auto AoE Dodge",
									Description = "Detects ground telegraphs & projectiles and sidesteps out",
									Default = _T,
									Callback = function(v)
										ao.AutoAoEDodge = v
									end,
								})
								aV(aY, "AutoKiteEnabled", {
									Text = "Auto Kite Positioning",
									Description = "Maintains ideal class distance during real-time combat",
									Default = _F,
									Callback = function(v)
										ao.AutoKiteEnabled = v
									end,
								})
								aW(aY, "DodgeMethod", {
									Text = "Dodge / Kite Method",
									Values = { "Velocity / MoveTo", "CFrame Glide", "Instant Step" },
									Default = "Velocity / MoveTo",
									Callback = function(v)
										ao.DodgeMethod = v
									end,
								})
								aX(aY, "AoEDangerRadius", {
									Text = "AoE Safety Margin",
									Default = 14,
									Min = 6,
									Max = 35,
									Decimals = 0,
									Suffix = " studs",
									Callback = function(v)
										ao.AoEDangerRadius = _tn(v) or 14
									end,
								})
								aX(aY, "KitePreferredRange", {
									Text = "Preferred Kite Range",
									Default = 22,
									Min = 8,
									Max = 50,
									Decimals = 0,
									Suffix = " studs",
									Callback = function(v)
										ao.KitePreferredRange = _tn(v) or 22
									end,
								})
								aX(aY, "KiteMeleeRange", {
									Text = "Melee Threat Range",
									Default = 7,
									Min = 3,
									Max = 18,
									Decimals = 0,
									Suffix = " studs",
									Callback = function(v)
										ao.KiteMeleeRange = _tn(v) or 7
									end,
								})
								aV(aY, "FaceTargetInCombat", {
									Text = "Face Locked Target",
									Default = _T,
									Callback = function(v)
										ao.FaceTargetInCombat = v
									end,
								})
								aX(aY, "GlideSpeed", {
									Text = "Glide Speed",
									Default = 52,
									Min = 20,
									Max = 120,
									Decimals = 0,
									Callback = function(v)
										ao.GlideSpeed = _tn(v) or 52
									end,
								})
							end
							if aU("AchGoalHUD") or aU("ShowFSMStatusHUD") then
								local aY = ay:AddGroupbox("Status & Goal Tracker", "activity")
								aJ.StatusLabel = aY:AddLabel("FSM: Idle | Class: Brawler | HP: 100%")
								aJ.TargetLabel = aY:AddLabel("Target: None | Active Enemies: 0")
								aJ.GoalHudLabel = aY:AddLabel("Goal: None | Prestige +0% | Cealt +0%")
								aV(aY, "AchGoalHUD", {
									Text = "Notify Goal on Run Start",
									Description = "Shows active achievement goal and modifier bonuses when a run begins",
									Default = _T,
									Callback = function(v)
										ao.AchGoalHUD = v
									end,
								})
								aV(aY, "ShowFSMStatusHUD", {
									Text = "Live FSM Telemetry",
									Default = _T,
									Callback = function(v)
										ao.ShowFSMStatusHUD = v
									end,
								})
								aY:AddButton({
									Text = "Refresh Goals & Targets",
									Func = function()
										local aZ = aH()
										if
											am
											and am.Options
											and am.Options.AchGoal
											and type(am.Options.AchGoal.SetValues) == "function"
										then
											_pc(am.Options.AchGoal.SetValues, am.Options.AchGoal, aZ)
										end
										local a0, a1 = aM.scanActiveTargets()
										local a2 = aM.selectBestTarget(a0)
										aQ.updateStatusHUD(a2, a1)
										aK.safeNotify(
											"Status Updated",
											_sf("%d goal(s) | %d active target(s)", #aZ, a1.total),
											2.5
										)
									end,
								})
							end
						end
						if aS.AutoplayMode and type(aS.AutoplayMode.OnChanged) == "function" then
							aS.AutoplayMode:OnChanged(function(aY)
								ao.AutoplayMode = aY
							end)
						end
						if aS.SmartFocus and type(aS.SmartFocus.OnChanged) == "function" then
							aS.SmartFocus:OnChanged(function(aY)
								ao.SmartFocus = aY
							end)
						end
						if aS.AchGoal and type(aS.AchGoal.OnChanged) == "function" then
							aS.AchGoal:OnChanged(function(aY)
								ao.AchGoal = aY
								aJ.GoalNotifiedForRun = _F
								aQ.updateStatusHUD(nil, { total = 0, waveIndex = aJ.WaveIndex })
							end)
						end
					end
					do
						aI.State = aJ
						aI.Helpers = aK
						aI.ClassEngine = aL
						aI.TargetEngine = aM
						aI.DodgeKite = aN
						aI.CombatEngine = aO
						aI.LootEngine = aP
						aI.GoalTracker = aQ
						aI.CampaignFSM = aR
						function aI.getFSMState()
							return {
								phase = aJ.FSMPhase,
								previousPhase = aJ.PreviousPhase,
								inActiveRun = aJ.InActiveRun,
								detectedClass = aJ.DetectedClass,
								waveIndex = aJ.WaveIndex,
								wavesCleared = aJ.WavesCleared,
								turnsExecuted = aJ.TurnsExecuted,
								skillsCast = aJ.SkillsCast,
								chestsClaimed = aJ.ChestsClaimed,
								dodgesPerformed = aJ.DodgesPerformed,
								runsCompleted = aJ.RunsCompleted,
							}
						end
						function aI.getCurrentClass()
							return aL.detectPlayerClass()
						end
						function aI.getClassProfile(aS)
							return aL.getClassProfile(aS)
						end
						function aI.getLockedTarget()
							return aJ.LockedTarget
						end
						function aI.scanTargets(aS)
							return aM.scanActiveTargets(aS)
						end
						function aI.scanAoEHazards()
							return aN.scanAoEHazards()
						end
						function aI.computeKitePosition(aS, aT, aU, aV, dt)
							return aN.computeDesiredPosition(aS, aT, aU, aV, dt)
						end
						function aI.claimNearbyLoot(aS)
							local pg = aK.getPlayerGui()
							local aT = aP.scanWorldLoot(aS)
							local aU = 0
							for _, aV in _ip(aT) do
								if aP.claimWorldEntry(aV) then
									aU += 1
								end
							end
							if pg then
								aP.claimGuiRewards(pg)
							end
							return aU
						end
						function aI.updateStatusGoal()
							local aS, aT = aM.scanActiveTargets()
							local aU = aM.selectBestTarget(aS)
							aQ.updateStatusHUD(aU, aT)
						end
						function aI.computeModifierGains()
							return aQ.computeModifierGains()
						end
						function aI.step(dt)
							aR.step(dt)
						end
						function aI.stop()
							ao.AutoplayCampaignFSM = _F
							ao.Autoplay = _F
							ao.AutoKiteEnabled = _F
							aJ.FSMPhase = "Idle"
							aJ.LockedTarget = nil
							if aJ.NoclipActive then
								aK.setNoclipState(_F)
							end
						end
					end
					do
						_tin(S.StepHooks, {
							name = "Module02_AutoplayDungeonFSM",
							fn = function(dt)
								if S.Unloaded then
									return
								end
								aR.step(dt)
							end,
						})
						if av and av.CharacterAdded then
							local aS = av.CharacterAdded:Connect(function()
								aJ.LockedTarget = nil
								aJ.ActiveHazards = {}
								aJ.NoclipActive = _F
							end)
							_tin(aJ.ModuleConns, aS)
						end
						_tin(S.UnloadHooks, function()
							aI.stop()
							for _, aS in _ip(aJ.ModuleConns) do
								if aS and aS.Disconnect then
									_pc(aS.Disconnect, aS)
								end
							end
							table.clear(aJ.ModuleConns)
							table.clear(aJ.ClaimedCooldowns)
							table.clear(aJ.LastSkillButtonAt)
							table.clear(aJ.LastBuffCastAt)
							table.clear(aJ.ActiveHazards)
							table.clear(aJ.EncounterHistory)
							table.clear(aJ.PhaseHistory)
						end)
					end
				end
			end)()
			if type(ak) == "function" then
				ak(aj)
			end
		end
		do
			local ak = (function()
				return function(al)
					if type(al) ~= "table" then
						return
					end
					local am = al.Library
					local an = al.Window
					local ao = al.Tabs or {}
					local S = al.S
						or { State = {}, Connections = {}, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {} }
					local ap = al.State or S.State or {}
					local aq = al.CLEAN_SLUG or "An_Average_Campaign_Alpha_v0_5_2"
					local ar = al.CLASSES or { "Brawler", "Priest", "Bard", "Ranger", "Mage" }
					local as = al.STAT_NAMES or { "STR", "DEX", "CON", "INT", "WIS", "CHA" }
					local function at(au, av)
						if au ~= nil then
							return au
						end
						if game and type(game.GetService) == "function" then
							local ok, aw = _pc(game.GetService, game, av)
							if ok and aw ~= nil then
								return aw
							end
						end
						return nil
					end
					local au = at(al.Players, "Players")
					local av = at(al.ReplicatedStorage, "ReplicatedStorage")
					local aw = at(al.RunService, "RunService")
					local ax = at(al.HttpService, "HttpService")
					local ay = at(al.TeleportService, "TeleportService")
					local az = at(al.TweenService, "TweenService")
					local aA = at(al.UserInputService, "UserInputService")
					local aB = at(al.GuiService, "GuiService")
					local aC = at(al.CollectionService, "CollectionService")
					local aD = al.LocalPlayer or (au and au.LocalPlayer) or nil
					local aE = al.safeCall
						or function(aF, fn, ...)
							if type(fn) ~= "function" then
								return _F, "invalid callback for " .. _ts(aF)
							end
							local ok, aG = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:" .. _ts(aq) .. "] " .. _ts(aF) .. ": " .. _ts(aG))
							end
							return ok, aG
						end
					local aF = al.getFlag
						or function(aG, aH)
							if type(ap) == "table" and ap[aG] ~= nil then
								return ap[aG]
							end
							local aI = am and am.Flags or {}
							if aI[aG] ~= nil then
								return aI[aG]
							end
							local aJ = am and am.Options and am.Options[aG]
							if type(aJ) == "table" and aJ.Value ~= nil then
								return aJ.Value
							end
							return aH
						end
					local aG = al.BuildExt or {}
					al.BuildExt = aG
					S.State = S.State or ap
					S.Connections = S.Connections or {}
					S.TempConnections = S.TempConnections or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					aG.Utils = aG.Utils or {}
					aG.Remotes = aG.Remotes or {}
					aG.LiftedBridge = aG.LiftedBridge or {}
					aG.Party = aG.Party or {}
					aG.Companions = aG.Companions or {}
					aG.Achievements = aG.Achievements or {}
					aG.BuildPlanner = aG.BuildPlanner or {}
					aG.Stats = aG.Stats or {}
					aG.Gear = aG.Gear or {}
					aG.Potions = aG.Potions or {}
					aG.Crafting = aG.Crafting or {}
					aG.Stash = aG.Stash or {}
					aG.ShrineShop = aG.ShrineShop or {}
					aG.Customizer = aG.Customizer or {}
					aG.Diagnostics = aG.Diagnostics or {}
					local aH = {
						Conns = {},
						HooksInstalled = _F,
						LastStepAt = 0,
						LastPartyAt = 0,
						LastStartAt = 0,
						LastCompanionAt = 0,
						LastHealAt = 0,
						LastStatInvestAt = 0,
						LastEquipAt = 0,
						LastPotionAt = 0,
						LastCraftAt = 0,
						LastStashGoldAt = 0,
						LastStashItemsAt = 0,
						LastShrineAt = 0,
						LastShopAt = 0,
						LastPerkAt = 0,
						LastRelicAt = 0,
						LastGoalNotifyRunId = nil,
						LastKnownInParty = _F,
						LastKnownClass = nil,
						LastEquipSnapshot = {},
						LastModifierSummary = { prestige = 0, cealt = 0, safeCount = 0, totalCount = 0 },
						LastCompanionSnapshot = {},
						FrozenModels = {},
						ActiveLoopModes = { freeze = _F, sit = _F, ragdoll = _F, speed = nil },
						SavedRejoinSpot = nil,
					}
					aG.Runtime = aH
					local function aI(aJ, aK, aL, aM)
						if am and type(am.Notify) == "function" then
							aE(
								"Notify",
								am.Notify,
								am,
								{ Title = _ts(aJ or "Katalyst"), Description = _ts(aK or ""), Time = _tn(aL) or 3, Type = aM }
							)
						end
					end
					local function aJ(aK, aL)
						ap[aK] = aL
						if am and am.Flags then
							am.Flags[aK] = aL
						end
						if am and am.Options and am.Options[aK] then
							local aM = am.Options[aK]
							if type(aM) == "table" and type(aM.SetValue) == "function" and aM.Value ~= aL then
								_pc(aM.SetValue, aM, aL)
							end
						end
					end
					local function aK()
						return os.clock()
					end
					do
						local aL = aG.Utils
						local aM = aG.Remotes
						local aN = aG.LiftedBridge
						local function aO(aP)
							if type(aP) ~= "string" then
								return ""
							end
							local aQ = _smt(aP, "^%s*(.-)%s*$")
							return aQ or ""
						end
						aL.trimString = aO
						local function aP(aQ)
							local aR = {}
							if type(aQ) ~= "string" then
								return aR
							end
							for aS in string.gmatch(aQ, "[^,;]+") do
								local aT = _slw(aO(aS))
								if #aT > 0 then
									_tin(aR, aT)
								end
							end
							return aR
						end
						aL.splitCsvKeywords = aP
						local function aQ(aR, aS)
							if type(aR) ~= "string" or type(aS) ~= "table" or #aS == 0 then
								return _F
							end
							local aT = _slw(aR)
							for _, kw in _ip(aS) do
								if #kw > 0 and _sfi(aT, kw, 1, _T) then
									return _T
								end
							end
							return _F
						end
						aL.matchesAnyKeyword = aQ
						local function aR()
							if not aD then
								return nil
							end
							local aS = aD.Character
							if _tf(aS) == "Instance" and aS.Parent ~= nil then
								return aS
							end
							return nil
						end
						aL.getCharacter = aR
						local function aS()
							local aT = aR()
							if not aT then
								return nil
							end
							local aU = aT:FindFirstChild("HumanoidRootPart")
							if aU and aU:IsA("BasePart") then
								return aU
							end
							local aV = aT.PrimaryPart
							if aV and aV:IsA("BasePart") then
								return aV
							end
							return aT:FindFirstChildWhichIsA("BasePart")
						end
						aL.getRootPart = aS
						local function aT()
							local aU = aR()
							if not aU then
								return nil
							end
							return aU:FindFirstChildOfClass("Humanoid")
						end
						aL.getHumanoid = aT
						local function aU()
							if not aD then
								return nil
							end
							return aD:FindFirstChild("PlayerGui")
						end
						aL.getPlayerGui = aU
						local function aV()
							local aW = aT()
							if aW and aW.MaxHealth and aW.MaxHealth > 0 then
								local aX = (aW.Health / aW.MaxHealth) * 100
								return aW.Health, aW.MaxHealth, _mc(aX, 0, 100)
							end
							if aD then
								local aX = _tn(aD:GetAttribute("HP")) or _tn(aD:GetAttribute("Health"))
								local aY = _tn(aD:GetAttribute("MaxHP")) or _tn(aD:GetAttribute("MaxHealth"))
								if aX and aY and aY > 0 then
									return aX, aY, _mc((aX / aY) * 100, 0, 100)
								end
							end
							return 100, 100, 100
						end
						aL.getHPInfo = aV
						local function aW()
							if type(al.getMyHPPercent) == "function" then
								local ok, aX = _pc(al.getMyHPPercent)
								if ok and type(aX) == "number" then
									return aX
								end
							end
							local _, _, aX = aV()
							return aX
						end
						aL.getMyHPPercent = aW
						local function aX(aY)
							if _tf(aY) == "Vector3" then
								return aY
							end
							if _tf(aY) == "CFrame" then
								return aY.Position
							end
							if _tf(aY) ~= "Instance" then
								return nil
							end
							if aY:IsA("BasePart") then
								return aY.Position
							end
							if aY:IsA("Model") then
								local aZ = aY:FindFirstChild("HumanoidRootPart")
								if aZ and aZ:IsA("BasePart") then
									return aZ.Position
								end
								if aY.PrimaryPart then
									return aY.PrimaryPart.Position
								end
								local ok, a0 = _pc(aY.GetPivot, aY)
								if ok and _tf(a0) == "CFrame" then
									return a0.Position
								end
							end
							local aZ = aY:FindFirstChildWhichIsA("BasePart", _T)
							if aZ then
								return aZ.Position
							end
							return nil
						end
						aL.getInstancePosition = aX
						local function aY(aZ)
							local a0 = {}
							local a1 = aZ
							while a1 and a1 ~= game do
								local a2 = _ts(a1.Name)
								_tin(a0, 1, a2)
								a1 = a1.Parent
							end
							return _tcc(a0, ".")
						end
						aN.getInstanceHierarchyPath = aY
						local function aZ(a0, a1)
							local a2 = aS()
							if not a2 or _tf(a0) ~= "Instance" then
								return nil, nil
							end
							local a3 = _tn(a1) or math.huge
							local a4 = nil
							local a5 = a2.Position
							for _, a6 in _ip(a0:GetChildren()) do
								if _tf(a6) == "Instance" then
									local a7 = aX(a6)
									if a7 then
										local a8 = (a7 - a5).Magnitude
										if a8 < a3 then
											a3 = a8
											a4 = a6
										end
									end
								end
							end
							if a4 then
								return a4, a3
							end
							return nil, nil
						end
						aN.getNearestChild = aZ
						local function a0(a1, a2)
							local a3 = aS()
							local a4 = aX(a1)
							if not a3 or not a4 then
								return _F
							end
							local a5 = _tf(a2) == "Vector3" and a2 or _vn(0, 3, 0)
							local a6 = a3.CFrame.Rotation
							a3.CFrame = _cf(a4 + a5) * a6
							a3.AssemblyLinearVelocity = _V3.zero
							return _T
						end
						aN.teleportToTarget = a0
						local function a1(a2)
							if type(a2) ~= "string" or #a2 == 0 then
								return nil
							end
							if type(al.findRemote) == "function" then
								local ok, a3 = _pc(al.findRemote, a2)
								if ok and _tf(a3) == "Instance" then
									return a3
								end
							end
							if not av then
								return nil
							end
							local a3 = av:FindFirstChild("Remotes")
							if a3 then
								local a4 = a3:FindFirstChild(a2)
								if a4 and (a4:IsA("RemoteEvent") or a4:IsA("RemoteFunction")) then
									return a4
								end
							end
							local a4 = av:FindFirstChild(a2, _T)
							if a4 and (a4:IsA("RemoteEvent") or a4:IsA("RemoteFunction")) then
								return a4
							end
							return nil
						end
						aM.find = a1
						local function a2(a3)
							if type(a3) ~= "table" then
								return nil, nil
							end
							for _, a4 in _ip(a3) do
								local a5 = a1(a4)
								if a5 then
									return a5, a4
								end
							end
							return nil, nil
						end
						aM.findFirst = a2
						local function a3(a4, ...)
							local a5 = a1(a4)
							if a5 and a5:IsA("RemoteEvent") then
								local ok, a6 = aE("RemoteEvent:" .. _ts(a4), a5.FireServer, a5, ...)
								return ok, a6
							end
							return _F, "remote not found or not RemoteEvent"
						end
						aM.fire = a3
						local function a4(a5, ...)
							local a6 = a1(a5)
							if a6 and a6:IsA("RemoteFunction") then
								return aE("RemoteFunction:" .. _ts(a5), a6.InvokeServer, a6, ...)
							end
							return _F, "remote not found or not RemoteFunction"
						end
						aM.invoke = a4
						local function a5(a6, ...)
							local a7, a8 = a2(a6)
							if not a7 then
								return _F, nil
							end
							if a7:IsA("RemoteEvent") then
								local ok = aE("RemoteEvent:" .. _ts(a8), a7.FireServer, a7, ...)
								return ok, a8
							elseif a7:IsA("RemoteFunction") then
								local ok, a9 = aE("RemoteFunction:" .. _ts(a8), a7.InvokeServer, a7, ...)
								return ok, a8, a9
							end
							return _F, nil
						end
						aM.fireAny = a5
						local function a6(a7)
							if _tf(a7) ~= "Instance" or not a7:IsA("GuiButton") then
								return _F
							end
							if not a7.Visible then
								return _F
							end
							if type(al.clickGuiButton) == "function" then
								local ok, a8 = _pc(al.clickGuiButton, a7)
								if ok and a8 then
									return _T
								end
							end
							if type(firesignal) == "function" then
								local a8 = _pc(firesignal, a7.MouseButton1Click)
								if a8 then
									return _T
								end
								local a9 = _pc(firesignal, a7.Activated)
								if a9 then
									return _T
								end
							end
							if type(replicatesignal) == "function" then
								local a8 = _pc(replicatesignal, a7.MouseButton1Click)
								if a8 then
									return _T
								end
							end
							return _F
						end
						aL.clickGuiButton = a6
						local function a7(a8)
							if _tf(a8) ~= "Instance" then
								return _F
							end
							local a9 = a8:IsA("ProximityPrompt") and a8
								or a8:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not a9 or not a9.Enabled then
								return _F
							end
							if type(fireproximityprompt) == "function" then
								local ok = _pc(fireproximityprompt, a9)
								if ok then
									return _T
								end
							end
							return _F
						end
						aN.fireProximityPrompt = a7
						local function a8(a9)
							local a_ = aS()
							if not a_ or _tf(a9) ~= "Instance" then
								return _F
							end
							local ba = a9:IsA("BasePart") and a9 or a9:FindFirstChildWhichIsA("BasePart", _T)
							if not ba or type(firetouchinterest) ~= "function" then
								return _F
							end
							local bc = _pc(firetouchinterest, a_, ba, 0)
							_tkw()
							local bd = _pc(firetouchinterest, a_, ba, 1)
							return bc or bd
						end
						aN.fireTouch = a8
						local function a9(a_)
							if _tf(a_) ~= "Instance" then
								return _F
							end
							local cd = a_:IsA("ClickDetector") and a_ or a_:FindFirstChildWhichIsA("ClickDetector", _T)
							if not cd or type(fireclickdetector) ~= "function" then
								return _F
							end
							local ok = _pc(fireclickdetector, cd)
							return ok
						end
						aN.fireClickDetector = a9
						local function a_(a, b)
							if a == b then
								return _T
							end
							if type(a) ~= "table" or type(b) ~= "table" or not ax then
								return _F
							end
							local ba, bc = _pc(ax.JSONEncode, ax, a)
							local bd, be = _pc(ax.JSONEncode, ax, b)
							if ba and bd then
								return bc == be
							end
							return _F
						end
						aN.deepEqualJson = a_
						local function ba(bc, bd)
							local be = bd or "None"
							if type(bc) == "table" then
								local bf = {}
								for k, v in _pr(bc) do
									if v == _T then
										_tin(bf, _ts(k))
									end
								end
								table.sort(bf)
								if #bf > 0 then
									return _tcc(bf, ", ")
								end
								return be
							elseif bc ~= nil then
								local bf = _ts(bc)
								if #bf > 0 then
									return bf
								end
							end
							return be
						end
						aN.formatMultiValue = ba
						local function bc(bd, be)
							local bf = _mx(0, _mf(_tn(bd) or 0))
							local bh = _mf(bf / 3600)
							local bi = _mf((bf % 3600) / 60)
							local bj = bf % 60
							if be then
								if bh > 0 then
									return _sf("%dh %02dm", bh, bi)
								end
								return _sf("%dm %02ds", bi, bj)
							end
							if bh > 0 then
								return _sf("%dh %dm up", bh, bi)
							elseif bi > 0 then
								return _sf("%dm up", bi)
							end
							return _sf("%ds up", bf)
						end
						aN.formatDurationText = bc
						local function bd(v, be)
							if type(v) == "number" then
								return v
							end
							if type(v) == "string" then
								local bf = _sgs(v, "[^%d%.%-]", "")
								local n = _tn(bf)
								if n ~= nil then
									return n
								end
							end
							return be
						end
						aL.parseNumber = bd
						local function be(bf)
							if _tf(bf) ~= "Instance" then
								return _F
							end
							local bh = {}
							if bf:IsA("BasePart") then
								_tin(bh, bf)
							end
							for _, bi in _ip(bf:GetDescendants()) do
								if bi:IsA("BasePart") then
									_tin(bh, bi)
								end
							end
							for _, bi in _ip(bh) do
								bi.Anchored = _T
								bi.CanCollide = _F
							end
							aH.FrozenModels[bf] = _T
							return #bh > 0
						end
						aN.freezeModelParts = be
						local function bf(bh)
							local bi = aR()
							if not bi then
								return _F, "no character"
							end
							local bj = _mc(_tn(bh) or 1, 0.25, 5)
							local bk = 0
							for _, bl in _ip({ "BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale" }) do
								local nv = bi:FindFirstChild(bl)
								if nv and nv:IsA("NumberValue") then
									nv.Value = bj
									bk += 1
								end
							end
							if bk == 0 then
								return _F, "no scale (R6 avatar)"
							end
							return _T, bk
						end
						aN.setCharacterScale = bf
						local function bh(bi)
							local bj = aR()
							if not bj then
								return _F, "no character"
							end
							local bk = bj:FindFirstChild("HeadScale")
							if bk and bk:IsA("NumberValue") then
								bk.Value = bi and 3 or 1
								return _T
							end
							return _F, "no head scale (R6 avatar)"
						end
						aN.setBigHeadScale = bh
						local function bi()
							local bj = aS()
							local bk = aT()
							if aH.ActiveLoopModes.freeze and bj then
								bj.Anchored = _T
							end
							if aH.ActiveLoopModes.sit and bk then
								bk.Sit = _T
							end
							if aH.ActiveLoopModes.ragdoll and bk then
								bk.PlatformStand = _T
							end
							if aH.ActiveLoopModes.speed and bk then
								bk.WalkSpeed = aH.ActiveLoopModes.speed
							end
						end
						aN.applyCharacterPoseStates = bi
						local function bj()
							local bk = aS()
							if not bk then
								return nil
							end
							local bl = { place = game.PlaceId, job = game.JobId, at = os.time(), cf = {
								bk.CFrame:GetComponents(),
							} }
							aH.SavedRejoinSpot = bl
							if type(writefile) == "function" and ax then
								local ok, bm = _pc(ax.JSONEncode, ax, bl)
								if ok and type(bm) == "string" then
									if type(makefolder) == "function" then
										_pc(makefolder, "KatalystHub_" .. _ts(aq))
									end
									_pc(writefile, "KatalystHub_" .. _ts(aq) .. "/rejoin_spot.json", bm)
								end
							end
							return bl
						end
						aN.captureRejoinSpot = bj
						local function bk()
							local pg = aU()
							if not pg then
								return { inTitle = _F, inRest = _F, readyBtn = nil }
							end
							local bl = pg:FindFirstChild("ReadyButton", _T)
							local bm = pg:FindFirstChild("TitleScreen")
							local bn = nil
							if bm then
								local bg = bm:FindFirstChild("Background")
								if bg then
									bn = bg:FindFirstChild("Ready")
								end
							end
							local bo = pg:FindFirstChild("RestGUI")
							local bq = bo and bo:FindFirstChild("RestFrame") or nil
							return {
								inTitle = bm ~= nil and bm.Enabled ~= _F,
								titleReady = bn,
								inRest = bo ~= nil and bo.Enabled ~= _F and bq ~= nil and bq.Visible,
								restFrame = bq,
								readyBtn = bl,
							}
						end
						aN.getReadyScreenState = bk
					end
					do
						local aL = aG.Party
						local aM = aG.Achievements
						local aN = aG.Remotes
						local aO = aG.Utils
						local aP = aG.LiftedBridge
						local aQ = {
							"DoubleEnemies",
							"StrongerEnemies",
							"FasterEnemies",
							"HarderBosses",
							"LessGold",
							"NoStartingGold",
							"ExpensiveShops",
							"FewerDrops",
							"ReducedHealing",
							"Fragile",
							"NoRevives",
							"TimedTurns",
							"EliteEncounters",
							"ChaosEvents",
						}
						local function aR()
							local aS = _F
							local aT = nil
							local aU = nil
							local aV = _F
							if aD then
								aS = aD:GetAttribute("inParty") == _T
								aT = aD:GetAttribute("PartyId") or aD:GetAttribute("Party")
								aU = aD:GetAttribute("readyAt")
								aV = aD:GetAttribute("DataLoaded") == _T
							end
							local aW = _ts(aF("GameSpeed", ap.GameSpeed or "1x"))
							local aX = _tn(_smt(aW, "(%d+)")) or 1
							return {
								inParty = aS,
								partyId = aT,
								readyAt = aU,
								dataLoaded = aV,
								partySize = _tn(aF("PartySize", ap.PartySize or 1)) or 1,
								friendsOnly = aF("FriendsOnly", ap.FriendsOnly == _T) == _T,
								stashCraft = aF("StashCraft", ap.StashCraft == _T) == _T,
								gameSpeed = aX,
							}
						end
						aL.getState = aR
						local function aS()
							local st = aR()
							return {
								PartySize = _mc(_mf(st.partySize), 1, 6),
								FriendsOnly = st.friendsOnly,
								StashCraft = st.stashCraft,
								GameSpeed = st.gameSpeed,
							}
						end
						aL.buildPayload = aS
						function aL.createParty()
							local st = aR()
							if st.inParty then
								return _F, "already in party"
							end
							return aN.fire("CreateParty", aS())
						end
						function aL.startGame()
							local st = aR()
							if not st.inParty then
								return _F, "not in party"
							end
							return aN.fire("StartGame")
						end
						function aL.leaveParty()
							return aN.fire("LeaveParty")
						end
						function aL.readyUp()
							local aT = aP.getReadyScreenState()
							local aU = _F
							if aT.readyBtn and aT.readyBtn:IsA("GuiButton") then
								aU = aO.clickGuiButton(aT.readyBtn)
							end
							if aT.titleReady and aT.titleReady:IsA("GuiButton") then
								aU = aO.clickGuiButton(aT.titleReady) or aU
							end
							local aV = aN.fire("Ready")
							return aU or aV
						end
						function aL.acceptPartyInvites()
							local pg = aO.getPlayerGui()
							if not pg then
								return _F
							end
							local aT = _F
							for _, aU in _ip(pg:GetDescendants()) do
								if aU:IsA("GuiButton") and aU.Visible then
									local aV = _slw(_ts(aU.Name) .. " " .. _ts(aU.Text))
									if
										_sfi(aV, "accept", 1, _T) and (
											_sfi(aV, "party", 1, _T) or _sfi(aV, "invite", 1, _T)
										)
									then
										if aO.clickGuiButton(aU) then
											aT = _T
										end
									end
								end
							end
							if not aT then
								local aU = pg:FindFirstChild("PartyInvite", _T) or pg:FindFirstChild("InviteFrame", _T)
								if aU and aU.Visible then
									for _, aV in _ip(aU:GetDescendants()) do
										if aV:IsA("GuiButton") and aV.Visible then
											local aW = _slw(_ts(aV.Name) .. " " .. _ts(aV.Text))
											if
												_sfi(aW, "accept", 1, _T)
												or _sfi(aW, "join", 1, _T)
												or _sfi(aW, "yes", 1, _T)
											then
												if aO.clickGuiButton(aV) then
													aT = _T
													break
												end
											end
										end
									end
								end
							end
							return aT
						end
						local function aT()
							local aU = {}
							if not av then
								return aU
							end
							local aV = av:FindFirstChild("Dictionaries")
							local aW = aV and aV:FindFirstChild("GameModifiers")
							if not aW then
								return aU
							end
							if aW:IsA("ModuleScript") then
								local ok, aX = _pc(require, aW)
								if ok and type(aX) == "table" then
									for aY, aZ in _pr(aX) do
										if type(aZ) == "table" then
											aU[_ts(aY)] = {
												id = _ts(aY),
												disableAchievements = aZ.DisableAchievements == _T,
												prestigeGain = _tn(aZ.PrestigeGain) or 0,
												cealtGain = _tn(aZ.CealtGain) or 0,
												raw = aZ,
											}
										end
									end
									return aU
								end
							end
							for _, aX in _ip(aW:GetChildren()) do
								local id = _ts(aX.Name)
								local aY = aX:GetAttribute("DisableAchievements") == _T
								local aZ = _tn(aX:GetAttribute("PrestigeGain")) or 0
								local a0 = _tn(aX:GetAttribute("CealtGain")) or 0
								if aX:IsA("ModuleScript") then
									local ok, a1 = _pc(require, aX)
									if ok and type(a1) == "table" then
										aY = a1.DisableAchievements == _T or aY
										aZ = _tn(a1.PrestigeGain) or aZ
										a0 = _tn(a1.CealtGain) or a0
									end
								end
								aU[id] = { id = id, disableAchievements = aY, prestigeGain = aZ, cealtGain = a0 }
							end
							return aU
						end
						aL.getModifierCatalog = aT
						function aL.computeModifierGains(aU)
							local aV = aT()
							local aW = 0
							local aX = 0
							local aY = 0
							local aZ = 0
							if type(aU) == "table" then
								for a0, a1 in _pr(aU) do
									if a1 then
										aZ += 1
										local a2 = aV[a0]
										if a2 then
											aW += _tn(a2.prestigeGain) or 0
											aX += _tn(a2.cealtGain) or 0
											if not a2.disableAchievements then
												aY += 1
											end
										end
									end
								end
							end
							aH.LastModifierSummary = { prestige = aW, cealt = aX, safeCount = aY, totalCount = aZ }
							return aW, aX, aY, aZ
						end
						function aL.buildSafeMaxModifierPayload()
							local aU = aT()
							local aV = {}
							local aW = 0
							for aX, aY in _pr(aU) do
								if not aY.disableAchievements then
									aV[aX] = _T
									aW += 1
								end
							end
							if aW == 0 then
								for _, aX in _ip(aQ) do
									aV[aX] = _T
								end
								aV.SafeMax = _T
							end
							return aV
						end
						function aL.applyCleanModifiers()
							local ok = aN.fire("SetModifiers", {})
							local pg = aO.getPlayerGui()
							if pg then
								for _, aU in _ip(pg:GetDescendants()) do
									if aU:IsA("GuiObject") and _sfi(_ts(aU.Name), "^Mod_") then
										local aV = aU:IsA("GuiButton") and aU or aU:FindFirstChildWhichIsA("GuiButton")
										if aV and aV:GetAttribute("Enabled") == _T then
											aO.clickGuiButton(aV)
										end
									end
								end
							end
							aL.computeModifierGains({})
							aI("Modifiers", "PresetClean applied (0 modifiers, achievements enabled)", 2.5)
							return ok
						end
						function aL.applySafeMaxModifiers()
							local aU = aL.buildSafeMaxModifierPayload()
							local ok = aN.fire("SetModifiers", aU)
							if not ok then
								aN.fire("SetModifiers", { SafeMax = _T })
							end
							local aV, aW, aX = aL.computeModifierGains(aU)
							aI(
								"Modifiers",
								_sf("PresetSafeMax: %d safe mods | Prestige: +%s | Cealt: +%s", aX, _ts(aV), _ts(aW)),
								3.5
							)
							return ok, aV, aW
						end
						function aM.getIncompleteList()
							local aU = {}
							local aV = {}
							local pg = aO.getPlayerGui()
							local aW = pg
								and (
									pg:FindFirstChild("AchievementsScrollingFrame", _T)
									or pg:FindFirstChild("AchievementsFrame", _T)
								)
							if aW then
								for _, aX in _ip(aW:GetChildren()) do
									if aX:IsA("Frame") or aX:IsA("GuiButton") then
										if not aX:GetAttribute("Completed") and not aV[aX.Name] then
											aV[aX.Name] = _T
											_tin(aU, aX.Name)
										end
									end
								end
							end
							if #aU == 0 then
								local ok, aX = aN.invoke("GetAchievements")
								if ok and type(aX) == "table" then
									for k, v in _pr(aX) do
										if type(v) == "table" and not v.Completed and not aV[_ts(k)] then
											aV[_ts(k)] = _T
											_tin(aU, _ts(v.Name or k))
										elseif v == _F and not aV[_ts(k)] then
											aV[_ts(k)] = _T
											_tin(aU, _ts(k))
										end
									end
								end
							end
							table.sort(aU)
							if #aU == 0 then
								_tin(aU, "None")
							end
							return aU
						end
						function aM.refreshDropdown()
							local aU = aM.getIncompleteList()
							if
								am
								and am.Options
								and am.Options.AchGoal
								and type(am.Options.AchGoal.SetValues) == "function"
							then
								_pc(am.Options.AchGoal.SetValues, am.Options.AchGoal, aU)
							end
							return aU
						end
						function aM.updateGoalDisplay(aU)
							local aV = _ts(aU or aF("AchGoal", ap.AchGoal or "None"))
							ap.AchGoal = aV
							if al.GoalLabel and type(al.GoalLabel.SetText) == "function" then
								_pc(al.GoalLabel.SetText, al.GoalLabel, "Goal: " .. aV)
							end
							local pg = aO.getPlayerGui()
							local aW = pg and pg:FindFirstChild("AchGoalHUD", _T)
							if aW and (aW:IsA("TextLabel") or aW:IsA("TextButton")) then
								aW.Text = "Goal: " .. aV
							end
							return aV
						end
						function aM.checkGoalOnRunStart()
							local aU = aF("ShowGoalOnStart", ap.ShowGoalOnStart == _T)
							if not aU then
								return _F
							end
							local st = aR()
							local aV = _ts(aF("AchGoal", ap.AchGoal or "None"))
							if st.inParty and not aH.LastKnownInParty then
								if aV ~= "" and aV ~= "None" then
									aI("Achievement Goal", "Current target: " .. aV, 4)
								end
								aM.updateGoalDisplay(aV)
							end
							aH.LastKnownInParty = st.inParty
							return _T
						end
						function aL.stepManager(aU)
							local st = aR()
							if aF("AutoAcceptParty", _F) and aU - aH.LastPartyAt >= 1.2 then
								aH.LastPartyAt = aU
								aL.acceptPartyInvites()
							end
							if aF("AutoRejoinParty", _F) and not st.inParty and aU - aH.LastPartyAt >= 2.5 then
								aH.LastPartyAt = aU
								aL.createParty()
							end
							if aF("AutoStart", ap.AutoStart == _T) and st.inParty and aU - aH.LastStartAt >= 1.8 then
								aH.LastStartAt = aU
								local aV = aP.getReadyScreenState()
								if aV.inTitle then
									aL.startGame()
								end
							end
							aM.checkGoalOnRunStart()
						end
					end
					do
						local aL = aG.Companions
						local aM = aG.Utils
						local aN = aG.Remotes
						local aO = { "Allies", "Companions", "Summons", "Party", "FriendlyNPCs", "Units", "Followers" }
						local aP = {
							"summon",
							"conjure",
							"familiar",
							"companion",
							"totem",
							"turret",
							"golem",
							"spirit",
							"skeleton",
							"ally",
						}
						local aQ = {
							"heal",
							"mend",
							"cure",
							"regen",
							"restore",
							"blessing",
							"hymn",
							"song",
							"sanctuary",
							"revive",
						}
						local function aR(aS)
							if _tf(aS) ~= "Instance" or not aS:IsA("Model") then
								return _F
							end
							local aT = aM.getCharacter()
							if aS == aT then
								return _F
							end
							if au and au:GetPlayerFromCharacter(aS) then
								local aU = au:GetPlayerFromCharacter(aS)
								if aU and aU ~= aD then
									return _T
								end
								return _F
							end
							local aU = aS:GetAttribute("Owner")
								or aS:GetAttribute("Summoner")
								or aS:GetAttribute("OwnerId")
							if aD and (aU == aD.Name or aU == aD.UserId) then
								return _T
							end
							if
								aS:GetAttribute("IsAlly") == _T
								or aS:GetAttribute("Friendly") == _T
								or aS:GetAttribute("IsCompanion") == _T
							then
								return _T
							end
							local aV = aS.Parent and _slw(_ts(aS.Parent.Name)) or ""
							if _sfi(aV, "ally", 1, _T) or _sfi(aV, "companion", 1, _T) or _sfi(aV, "summon", 1, _T) then
								return _T
							end
							return _F
						end
						aL.isFriendlyModel = aR
						function aL.scanAllies()
							local aS = {}
							local aT = {}
							local aU = aM.getRootPart()
							local aV = aU and aU.Position or nil
							local function aW(m, aX)
								if aT[m] then
									return
								end
								local aY = m:FindFirstChildOfClass("Humanoid")
								if not aY or aY.Health <= 0 then
									return
								end
								aT[m] = _T
								local aZ = aM.getInstancePosition(m)
								local a0 = (aV and aZ) and (aZ - aV).Magnitude or 0
								local a1 = aY.MaxHealth > 0 and aY.MaxHealth or 100
								_tin(
									aS,
									{
										model = m,
										name = _ts(m:GetAttribute("NpcName") or m.Name),
										kind = aX,
										humanoid = aY,
										hp = aY.Health,
										maxHp = a1,
										hpPercent = _mc((aY.Health / a1) * 100, 0, 100),
										distance = a0,
										isSummon = (
											m:GetAttribute("Owner") ~= nil
											or m:GetAttribute("Summoner") ~= nil
											or aX == "Summons"
										),
									}
								)
							end
							for _, aX in _ip(aO) do
								local aY = workspace:FindFirstChild(aX)
								if aY then
									for _, aZ in _ip(aY:GetChildren()) do
										if aZ:IsA("Model") then
											aW(aZ, aX)
										end
									end
								end
							end
							if au then
								for _, aX in _ip(au:GetPlayers()) do
									if aX ~= aD and aX.Character then
										aW(aX.Character, "PlayerAlly")
									end
								end
							end
							for _, aX in _ip(workspace:GetChildren()) do
								if aX:IsA("Model") and not aT[aX] and aR(aX) then
									aW(aX, "WorldAlly")
								end
							end
							table.sort(aS, function(a, b)
								return a.hpPercent < b.hpPercent
							end)
							aH.LastCompanionSnapshot = aS
							return aS
						end
						function aL.getSummonCount()
							local aS = 0
							for _, aT in _ip(aL.scanAllies()) do
								if aT.isSummon then
									aS += 1
								end
							end
							return aS
						end
						function aL.getLowestHPAlly(aS)
							local aT = _tn(aS) or 100
							local aU = aL.scanAllies()
							for _, aV in _ip(aU) do
								if aV.hpPercent <= aT then
									return aV
								end
							end
							return nil
						end
						local function aS(aT, aU)
							local pg = aM.getPlayerGui()
							if pg then
								local aV = pg:FindFirstChild("TurnScrollingFrame", _T)
								local aW = {}
								if aV then
									_tin(aW, aV)
								end
								local aX = pg:FindFirstChild("AbilityFrame", _T)
									or pg:FindFirstChild("SkillsFrame", _T)
									or pg:FindFirstChild("Hotbar", _T)
								if aX then
									_tin(aW, aX)
								end
								for _, aY in _ip(aW) do
									for _, aZ in _ip(aY:GetDescendants()) do
										if aZ:IsA("GuiButton") and aZ.Visible then
											local a0 = _ts(aZ.Name) .. " " .. _ts(aZ.Text)
											if aM.matchesAnyKeyword(a0, aT) then
												if aM.clickGuiButton(aZ) then
													return _T, aZ.Name
												end
											end
										end
									end
								end
							end
							local aV = aM.getCharacter()
							local aW = aD and aD:FindFirstChild("Backpack")
							for _, aX in _ip({ aV, aW }) do
								if aX then
									for _, aY in _ip(aX:GetChildren()) do
										if aY:IsA("Tool") and aM.matchesAnyKeyword(aY.Name, aT) then
											local aZ = aM.getHumanoid()
											if aZ and aY.Parent == aW then
												_pc(aZ.EquipTool, aZ, aY)
											end
											_pc(aY.Activate, aY)
											return _T, aY.Name
										end
									end
								end
							end
							local aX = aD and aD:FindFirstChild("PlayerInventory")
							if aX then
								for _, aY in _ip(aX:GetChildren()) do
									if aM.matchesAnyKeyword(aY.Name, aT) then
										local ok, aZ = aN.fireAny(
											{ "UseAbility", "CastSkill", "UseSkill", "SummonUnit", "UseItem" },
											aY.Name,
											aU
										)
										if ok then
											return _T, aZ
										end
									end
								end
							end
							return _F, nil
						end
						aL.triggerSkillByKeywords = aS
						function aL.summonMissingAllies()
							local aT = _mx(1, _mf(_tn(aF("TargetSummonCount", 1)) or 1))
							local aU = aL.getSummonCount()
							if aU >= aT then
								return _F, aU
							end
							local aV, aW = aS(aP, nil)
							if not aV then
								local ok = aN.fireAny({ "SummonCompanion", "SummonAlly", "Summon", "CallCompanion" })
								if ok then
									return _T, aU
								end
							end
							return aV, aW
						end
						function aL.healLowAllies()
							local aT = _tn(aF("CompanionHealHP", 65)) or 65
							local aU = aL.getLowestHPAlly(aT)
							if not aU then
								return _F, nil
							end
							local aV, aW = aS(aQ, aU.model)
							if not aV then
								local ok = aN.fireAny({ "HealAlly", "CastHeal", "SupportAlly", "UseAbility" }, aU.model)
								if ok then
									return _T, aU.name
								end
							end
							return aV, aW or aU.name
						end
						function aL.getSummaryText()
							local aT = aL.scanAllies()
							if #aT == 0 then
								return "Allies: 0 active"
							end
							local aU = aT[1]
							return _sf("Allies: %d active | Lowest: %s (%.0f%%)", #aT, aU.name, aU.hpPercent)
						end
						function aL.step(aT)
							if aF("AutoSummonCompanions", _F) and aT - aH.LastCompanionAt >= 2.2 then
								aH.LastCompanionAt = aT
								aL.summonMissingAllies()
							end
							if aF("AutoHealCompanions", _F) and aT - aH.LastHealAt >= 1.4 then
								aH.LastHealAt = aT
								aL.healLowAllies()
							end
						end
					end
					do
						local aL = aG.BuildPlanner
						local aM = aG.Utils
						local aN = aG.Remotes
						local aO = {
							Brawler = {
								statWeights = { STR = 4.0, CON = 2.6, DEX = 1.8, INT = 0.2, WIS = 0.4, CHA = 0.3 },
								gearWeights = {
									STR = 4.0,
									Damage = 3.5,
									Defense = 2.2,
									CON = 2.4,
									Health = 1.8,
									MaxHealth = 1.8,
									Crit = 1.6,
									DEX = 1.4,
									Value = 0.25,
								},
								perkKeywords = {
									"brawler",
									"fist",
									"melee",
									"punch",
									"strike",
									"fury",
									"rage",
									"crit",
									"strength",
									"physical",
									"armor",
									"vitality",
									"berserk",
									"titan",
								},
								relicKeywords = {
									"gauntlet",
									"knuckle",
									"war",
									"blood",
									"fury",
									"iron",
									"titan",
									"strength",
									"ruby",
									"crimson",
								},
							},
							Priest = {
								statWeights = { WIS = 4.0, CON = 2.5, CHA = 2.0, INT = 1.4, STR = 0.2, DEX = 0.4 },
								gearWeights = {
									WIS = 4.0,
									Healing = 3.8,
									Defense = 2.4,
									CON = 2.2,
									Health = 2.0,
									MaxHealth = 2.0,
									CHA = 1.6,
									INT = 1.2,
									Value = 0.25,
								},
								perkKeywords = {
									"heal",
									"priest",
									"holy",
									"light",
									"grace",
									"blessing",
									"sanctuary",
									"revive",
									"wisdom",
									"support",
									"regen",
									"shield",
									"divine",
								},
								relicKeywords = {
									"chalice",
									"halo",
									"ankh",
									"saint",
									"holy",
									"sacred",
									"grace",
									"wisdom",
									"pearl",
									"sun",
								},
							},
							Bard = {
								statWeights = { CHA = 4.0, WIS = 2.4, DEX = 2.0, CON = 1.6, INT = 1.0, STR = 0.2 },
								gearWeights = {
									CHA = 4.0,
									Charm = 3.6,
									Speed = 2.5,
									WIS = 2.2,
									DEX = 1.8,
									Defense = 1.5,
									Health = 1.4,
									Value = 0.25,
								},
								perkKeywords = {
									"bard",
									"song",
									"charm",
									"melody",
									"tempo",
									"inspire",
									"buff",
									"haste",
									"luck",
									"charisma",
									"harmony",
									"crit",
									"ally",
								},
								relicKeywords = {
									"lute",
									"flute",
									"harp",
									"charm",
									"melody",
									"star",
									"silver",
									"crown",
									"song",
									"feather",
								},
							},
							Ranger = {
								statWeights = { DEX = 4.0, STR = 2.4, CON = 1.8, WIS = 0.8, CHA = 0.5, INT = 0.3 },
								gearWeights = {
									DEX = 4.0,
									Damage = 3.4,
									Crit = 3.0,
									Speed = 2.4,
									STR = 2.0,
									Defense = 1.4,
									Health = 1.3,
									Value = 0.25,
								},
								perkKeywords = {
									"ranger",
									"bow",
									"arrow",
									"pierce",
									"crit",
									"agile",
									"dexterity",
									"mark",
									"snipe",
									"hunter",
									"evade",
									"dodge",
									"swift",
								},
								relicKeywords = {
									"quiver",
									"bow",
									"hawk",
									"eagle",
									"wind",
									"shadow",
									"fang",
									"emerald",
									"compass",
								},
							},
							Mage = {
								statWeights = { INT = 4.0, WIS = 2.6, CON = 1.8, CHA = 0.8, DEX = 0.5, STR = 0.1 },
								gearWeights = {
									INT = 4.0,
									Magic = 3.8,
									Damage = 3.0,
									WIS = 2.4,
									Health = 1.5,
									Defense = 1.5,
									Crit = 1.8,
									Value = 0.25,
								},
								perkKeywords = {
									"mage",
									"arcane",
									"mana",
									"spell",
									"fire",
									"frost",
									"lightning",
									"intellect",
									"wisdom",
									"blast",
									"cast",
									"focus",
									"ritual",
								},
								relicKeywords = {
									"tome",
									"staff",
									"wand",
									"orb",
									"arcane",
									"sapphire",
									"ether",
									"crystal",
									"grimoire",
								},
							},
						}
						aL.ClassProfiles = aO
						function aL.detectActiveClass()
							local aP = aM.getCharacter()
							local aQ = {}
							if aD then
								_tin(aQ, aD:GetAttribute("Class"))
								_tin(aQ, aD:GetAttribute("CurrentClass"))
								_tin(aQ, aD:GetAttribute("SelectedClass"))
							end
							if aP then
								_tin(aQ, aP:GetAttribute("Class"))
								_tin(aQ, aP:GetAttribute("CurrentClass"))
							end
							local aR = aD and aD:FindFirstChild("leaderstats")
							if aR then
								local aS = aR:FindFirstChild("Class")
								if aS and aS:IsA("ValueBase") then
									_tin(aQ, aS.Value)
								end
							end
							for _, aS in _ip(aQ) do
								if type(aS) == "string" and #aS > 0 then
									for _, aT in _ip(ar) do
										if _slw(aS) == _slw(aT) then
											aH.LastKnownClass = aT
											return aT
										end
									end
								end
							end
							local aS = _ts(aF("BuildPreset", "Auto (Match Class)"))
							if aO[aS] then
								return aS
							end
							local aT = _ts(aF("SelectedClass", ar[1]))
							if aO[aT] then
								return aT
							end
							return aH.LastKnownClass or "Brawler"
						end
						function aL.getActiveProfile()
							local aP = _ts(aF("BuildPreset", "Auto (Match Class)"))
							if aP == "Custom (Manual)" then
								return nil, "Custom (Manual)"
							end
							if aO[aP] then
								return aO[aP], aP
							end
							local aQ = aL.detectActiveClass()
							return aO[aQ] or aO.Brawler, aQ
						end
						function aL.selectClass(aP)
							local aQ = _ts(aP or aF("SelectedClass", "Brawler"))
							local aR = _F
							for _, aS in _ip(ar) do
								if _slw(aS) == _slw(aQ) then
									aQ = aS
									aR = _T
									break
								end
							end
							if not aR then
								aQ = ar[1] or "Brawler"
							end
							local ok = aN.fire("SelectClass", aQ)
							if not ok then
								aN.fireAny({ "ChooseClass", "SetClass", "PickClass" }, aQ)
							end
							aH.LastKnownClass = aQ
							return ok, aQ
						end
						function aL.randomizeClass()
							local aP = ar[math.random(1, #ar)]
							local ok = aN.fire("SelectClass", aP)
							if not ok then
								aN.fire("RandClass")
							end
							aH.LastKnownClass = aP
							aI("Class", "Selected " .. _ts(aP), 2)
							return aP
						end
						local function aP(aQ, aR, aS, aT)
							if type(aQ) ~= "string" or #aQ == 0 then
								return 0
							end
							local aU = _slw(aQ)
							if aM.matchesAnyKeyword(aU, aT) then
								return -1000
							end
							local aV = 0
							for aW, kw in _ip(aR) do
								if _sfi(aU, kw, 1, _T) then
									aV += _mx(25, 80 - (aW * 5))
								end
							end
							for _, kw in _ip(aS) do
								if _sfi(aU, kw, 1, _T) then
									aV += 18
								end
							end
							if _sfi(aU, "legendary", 1, _T) or _sfi(aU, "mythic", 1, _T) then
								aV += 14
							elseif _sfi(aU, "epic", 1, _T) or _sfi(aU, "rare", 1, _T) then
								aV += 8
							end
							return aV
						end
						aL.scoreCardText = aP
						local function aQ(aR)
							local pg = aM.getPlayerGui()
							if not pg then
								return {}
							end
							local aS = {}
							for _, aT in _ip(pg:GetChildren()) do
								if aT:IsA("ScreenGui") and aT.Enabled ~= _F then
									local aU = _slw(aT.Name)
									local aV = aM.matchesAnyKeyword(aU, aR)
									for _, aW in _ip(aT:GetDescendants()) do
										if aW:IsA("GuiButton") and aW.Visible then
											local aX = aW.Parent and _slw(aW.Parent.Name) or ""
											if
												aV
												or aM.matchesAnyKeyword(aX, aR)
												or aM.matchesAnyKeyword(aW.Name, aR)
											then
												local aY = { aW.Name, aW.Text }
												for _, aZ in _ip(aW:GetDescendants()) do
													if
														aZ:IsA("TextLabel")
														and type(aZ.Text) == "string"
														and #aZ.Text > 0
													then
														_tin(aY, aZ.Text)
													end
												end
												_tin(
													aS,
													{
														button = aW,
														text = _tcc(aY, " "),
														optionId = aW:GetAttribute("Id")
															or aW:GetAttribute("Option")
															or aW.Name,
													}
												)
											end
										end
									end
								end
							end
							return aS
						end
						function aL.pickBestPerkOrUpgrade()
							local aR = aL.getActiveProfile()
							local aS = aM.splitCsvKeywords(aF("PerkPriorityKeywords", ""))
							local aT = aM.splitCsvKeywords(aF("PerkBlacklistKeywords", "curse,self harm,skip"))
							local aU = aR and aR.perkKeywords or {}
							local aV = aQ({
								"perk",
								"upgrade",
								"talent",
								"card",
								"levelup",
								"abilitychoice",
								"skillchoice",
								"blessing",
							})
							if #aV == 0 then
								return _F, nil
							end
							local aW = nil
							local aX = -math.huge
							for _, aY in _ip(aV) do
								local sc = aP(aY.text, aS, aU, aT)
								if sc > aX then
									aX = sc
									aW = aY
								end
							end
							if aW and aX > -500 then
								local aY = aM.clickGuiButton(aW.button)
								if not aY then
									aN.fireAny(
										{ "SelectPerk", "PickPerk", "SelectUpgrade", "ChooseUpgrade", "PickCard" },
										aW.optionId
									)
								end
								return _T, aW.optionId
							end
							return _F, nil
						end
						function aL.pickBestRelic()
							local aR = aL.getActiveProfile()
							local aS = aM.splitCsvKeywords(aF("RelicPriorityKeywords", ""))
							local aT = aM.splitCsvKeywords(aF("PerkBlacklistKeywords", "curse"))
							local aU = aR and aR.relicKeywords or {}
							local aV = aQ({ "relic", "artifact", "treasure", "boon", "reward" })
							if #aV == 0 then
								return _F, nil
							end
							local aW = nil
							local aX = -math.huge
							for _, aY in _ip(aV) do
								local sc = aP(aY.text, aS, aU, aT)
								if sc > aX then
									aX = sc
									aW = aY
								end
							end
							if aW and aX > -500 then
								local aY = aM.clickGuiButton(aW.button)
								if not aY then
									aN.fireAny({ "SelectRelic", "PickRelic", "ChooseRelic", "ClaimRelic" }, aW.optionId)
								end
								return _T, aW.optionId
							end
							return _F, nil
						end
						function aL.step(aR)
							if aF("AutoSelectClass", _F) then
								local aS = _ts(aF("SelectedClass", "Brawler"))
								local pg = aM.getPlayerGui()
								local aT = pg
									and (
										pg:FindFirstChild("ClassSelection", _T)
										or pg:FindFirstChild("ClassSelect", _T)
										or pg:FindFirstChild("ClassFrame", _T)
									)
								if aT and (not aT:IsA("GuiObject") or aT.Visible) then
									if aH.LastKnownClass ~= aS then
										aL.selectClass(aS)
									end
								end
							end
							if aF("AutoPickPerks", _F) and aR - aH.LastPerkAt >= 0.9 then
								aH.LastPerkAt = aR
								aL.pickBestPerkOrUpgrade()
							end
							if aF("AutoPickRelics", _F) and aR - aH.LastRelicAt >= 0.9 then
								aH.LastRelicAt = aR
								aL.pickBestRelic()
							end
						end
					end
					do
						local aL = aG.Stats
						local aM = aG.BuildPlanner
						local aN = aG.Remotes
						function aL.getAvailablePoints()
							if not aD then
								return 0
							end
							local aO = aD:GetAttribute("StatPoints")
							if type(aO) == "number" then
								return aO
							end
							local aP = aD.Character
							if aP then
								local aQ = aP:GetAttribute("StatPoints")
								if type(aQ) == "number" then
									return aQ
								end
							end
							local aQ = aD:FindFirstChild("leaderstats") or aD:FindFirstChild("Stats")
							if aQ then
								local aR = aQ:FindFirstChild("StatPoints") or aQ:FindFirstChild("Points")
								if aR and aR:IsA("ValueBase") and type(aR.Value) == "number" then
									return aR.Value
								end
							end
							return 0
						end
						function aL.getCurrentStats()
							local aO = {}
							for _, aP in _ip(as) do
								local aQ = nil
								if aD then
									aQ = aD:GetAttribute(aP) or aD:GetAttribute("Stat_" .. aP)
								end
								if aQ == nil and aD and aD.Character then
									aQ = aD.Character:GetAttribute(aP)
								end
								if aQ == nil and aD then
									local aR = aD:FindFirstChild("Stats") or aD:FindFirstChild("PlayerStats")
									if aR then
										local aS = aR:FindFirstChild(aP)
										if aS and aS:IsA("ValueBase") then
											aQ = aS.Value
										end
									end
								end
								aO[aP] = _tn(aQ) or 0
							end
							return aO
						end
						function aL.buildWeightedAllocation(aO)
							local aP = _mf(_tn(aO) or 0)
							if aP <= 0 then
								return {}
							end
							local aQ = aM.getActiveProfile()
							if not aQ or type(aQ.statWeights) ~= "table" then
								return aL.buildEvenAllocation(aP)
							end
							local aR = aL.getCurrentStats()
							local aS = _tn(aF("StatSoftCap", 100)) or 100
							local aT = {}
							local aU = 0
							for _, aV in _ip(as) do
								local w = _tn(aQ.statWeights[aV]) or 0
								if w > 0 and (aR[aV] or 0) < aS then
									aT[aV] = w
									aU += w
								end
							end
							if aU <= 0 then
								return aL.buildEvenAllocation(aP)
							end
							local aV = {}
							local aW = 0
							local aX = as[1]
							local aY = -1
							for _, aZ in _ip(as) do
								local w = aT[aZ]
								if w and w > 0 then
									if w > aY then
										aY = w
										aX = aZ
									end
									local a0 = _mf((aP * w) / aU)
									if a0 > 0 then
										aV[aZ] = a0
										aW += a0
									end
								end
							end
							local aZ = aP - aW
							if aZ > 0 and aX then
								aV[aX] = (aV[aX] or 0) + aZ
							end
							return aV
						end
						function aL.buildEvenAllocation(aO)
							local aP = _mf(_tn(aO) or 0)
							if aP <= 0 then
								return {}
							end
							local aQ = aF("InvestStats", ap.InvestStats or { STR = _T })
							if type(aQ) ~= "table" then
								aQ = { STR = _T }
							end
							local aR = {}
							for aS, aT in _pr(aQ) do
								if aT then
									_tin(aR, aS)
								end
							end
							table.sort(aR)
							if #aR == 0 then
								return {}
							end
							local aS = _mf(aP / #aR)
							local aT = aP - aS * #aR
							local aU = {}
							for aV, aW in _ip(aR) do
								local aX = aS + (aV <= aT and 1 or 0)
								if aX > 0 then
									aU[aW] = aX
								end
							end
							return aU
						end
						function aL.investNow()
							local aO = aL.getAvailablePoints()
							if aO <= 0 then
								return _F, nil
							end
							local aP = _ts(aF("StatAllocMode", "Even Split"))
							local aQ
							if aP == "Class Weights" then
								aQ = aL.buildWeightedAllocation(aO)
							else
								aQ = aL.buildEvenAllocation(aO)
							end
							local aR = _F
							for _, aS in _pr(aQ) do
								if type(aS) == "number" and aS > 0 then
									aR = _T
									break
								end
							end
							if not aR then
								return _F, nil
							end
							local ok = aN.fire("InvestStat", aQ)
							return ok, aQ
						end
						function aL.formatStatSummary()
							local aO = aL.getCurrentStats()
							local aP = aL.getAvailablePoints()
							local aQ = {}
							for _, aR in _ip(as) do
								_tin(aQ, aR .. ":" .. _ts(aO[aR] or 0))
							end
							return _sf("Points=%d | %s", aP, _tcc(aQ, " "))
						end
						function aL.step(aO)
							if aF("AutoInvest", ap.AutoInvest == _T) and aO - aH.LastStatInvestAt >= 1.5 then
								aH.LastStatInvestAt = aO
								aL.investNow()
							end
						end
					end
					do
						local aL = aG.Gear
						local aM = aG.BuildPlanner
						local aN = aG.Utils
						local aO = aG.Remotes
						local aP =
							{ common = 0, uncommon = 5, rare = 12, epic = 25, legendary = 45, mythic = 75, relic = 60 }
						local aQ = {
							STR = 1.0,
							DEX = 1.0,
							CON = 1.0,
							INT = 1.0,
							WIS = 1.0,
							CHA = 1.0,
							Damage = 1.0,
							Defense = 1.0,
							Health = 0.5,
							MaxHealth = 0.5,
							Healing = 1.0,
							Magic = 1.0,
							Crit = 1.2,
							Speed = 0.8,
							Charm = 1.0,
							Value = 0.2,
						}
						function aL.scoreItem(aR)
							if _tf(aR) ~= "Instance" then
								return -1
							end
							local aS = _ts(aF("GearScoreMode", "Class Weighted"))
							local aT = aQ
							if aS == "Class Weighted" then
								local aU = aM.getActiveProfile()
								if aU and type(aU.gearWeights) == "table" then
									aT = aU.gearWeights
								end
							end
							local aU = 0
							for aV, aW in _pr(aT) do
								local aX = _tn(aR:GetAttribute(aV))
								if aX then
									aU += aX * aW
								end
							end
							if aU == 0 then
								aU = (_tn(aR:GetAttribute("STR")) or 0)
									+ (_tn(aR:GetAttribute("Damage")) or 0)
									+ (_tn(aR:GetAttribute("Defense")) or 0)
									+ (_tn(aR:GetAttribute("Value")) or 0)
							end
							local aV = aR:GetAttribute("Rarity") or aR:GetAttribute("Tier")
							if type(aV) == "string" then
								aU += aP[_slw(aV)] or 0
							elseif type(aV) == "number" then
								aU += aV * 8
							end
							return aU
						end
						function aL.getItemSlot(aR)
							if _tf(aR) ~= "Instance" then
								return "Weapon"
							end
							local aS = aR:GetAttribute("Slot")
								or aR:GetAttribute("EquipSlot")
								or aR:GetAttribute("Type")
								or aR:GetAttribute("Category")
							if type(aS) == "string" and #aS > 0 then
								return aS
							end
							local aT = _slw(aR.Name)
							if _sfi(aT, "ring", 1, _T) or _sfi(aT, "amulet", 1, _T) or _sfi(aT, "charm", 1, _T) then
								return "Accessory"
							elseif
								_sfi(aT, "armor", 1, _T)
								or _sfi(aT, "robe", 1, _T)
								or _sfi(aT, "plate", 1, _T)
								or _sfi(aT, "cloak", 1, _T)
							then
								return "Armor"
							elseif _sfi(aT, "helm", 1, _T) or _sfi(aT, "hat", 1, _T) or _sfi(aT, "hood", 1, _T) then
								return "Helmet"
							end
							return "Weapon"
						end
						function aL.isConsumableOrNonEquippable(aR)
							if _tf(aR) ~= "Instance" then
								return _T
							end
							local aS = _slw(_ts(aR:GetAttribute("Type") or aR:GetAttribute("Category") or ""))
							if
								aS == "potion"
								or aS == "consumable"
								or aS == "material"
								or aS == "ingredient"
								or aS == "currency"
							then
								return _T
							end
							if aR:GetAttribute("Equippable") == _F then
								return _T
							end
							return _F
						end
						function aL.scanInventory()
							if not aD then
								return {}
							end
							local aR = {}
							local aS = aD:FindFirstChild("PlayerInventory")
							if aS then
								for _, aT in _ip(aS:GetChildren()) do
									_tin(aR, aT)
								end
							end
							local aT = aD:FindFirstChild("Backpack")
							if aT then
								for _, aU in _ip(aT:GetChildren()) do
									if aU:IsA("Tool") or aU:GetAttribute("Slot") ~= nil then
										_tin(aR, aU)
									end
								end
							end
							return aR
						end
						function aL.equipBestPerSlot()
							local aR = aL.scanInventory()
							if #aR == 0 then
								return 0, {}
							end
							local aS = aN.splitCsvKeywords(aF("LockedItems", ""))
							local aT = {}
							for _, aU in _ip(aR) do
								if not aL.isConsumableOrNonEquippable(aU) and not aN.matchesAnyKeyword(aU.Name, aS) then
									local aV = aL.getItemSlot(aU)
									local sc = aL.scoreItem(aU)
									local aW = aT[aV]
									if not aW or sc > aW.score then
										aT[aV] = { item = aU, score = sc, name = aU.Name }
									end
								end
							end
							local aU = 0
							local aV = {}
							for aW, aX in _pr(aT) do
								local aY = aH.LastEquipSnapshot[aW]
								if aY ~= aX.name or not aX.item:GetAttribute("Equipped") then
									local ok = aO.fire("EquipItem", aX.name)
									if not ok then
										aO.fireAny({ "Equip", "EquipGear", "ChangeEquipment" }, aX.name, aW)
									end
									aH.LastEquipSnapshot[aW] = aX.name
									aU += 1
									_tin(aV, aW .. "=" .. aX.name)
								end
							end
							return aU, aV
						end
						function aL.step(aR)
							if aF("AutoEquipBest", ap.AutoEquipBest == _T) and aR - aH.LastEquipAt >= 2.0 then
								aH.LastEquipAt = aR
								aL.equipBestPerSlot()
							end
						end
					end
					do
						local aL = aG.Potions
						local aM = aG.Utils
						local aN = aG.Remotes
						local aO = {
							"health potion",
							"healing potion",
							"potion",
							"elixir",
							"flask",
							"tonic",
							"bandage",
							"salve",
							"medkit",
							"apple",
							"bread",
							"ration",
							"heal",
						}
						local aP =
							{ "strength", "fury", "haste", "mana", "focus", "shield", "ironskin", "crit", "elixir" }
						local function aQ(aR)
							if _tf(aR) ~= "Instance" then
								return _F
							end
							local tp = _slw(_ts(aR:GetAttribute("Type") or aR:GetAttribute("Category") or ""))
							if tp == "potion" or tp == "consumable" or tp == "food" then
								return _T
							end
							return aM.matchesAnyKeyword(aR.Name, aO)
						end
						aL.isPotionItem = aQ
						function aL.findConsumables(aR)
							local aS = {}
							if not aD then
								return aS
							end
							local aT = {
								aD:FindFirstChild("PlayerInventory"),
								aD:FindFirstChild("Backpack"),
								aM.getCharacter(),
							}
							for _, aU in _ip(aT) do
								if aU then
									for _, aV in _ip(aU:GetChildren()) do
										if aQ(aV) and (not aR or #aR == 0 or aM.matchesAnyKeyword(aV.Name, aR)) then
											local aW = _tn(aV:GetAttribute("Heal"))
												or _tn(aV:GetAttribute("HealAmount"))
												or _tn(aV:GetAttribute("Power"))
												or 0
											_tin(
												aS,
												{ instance = aV, name = aV.Name, healScore = aW, inBackpack = aV:IsA(
													"Tool"
												) }
											)
										end
									end
								end
							end
							table.sort(aS, function(a, b)
								return a.healScore > b.healScore
							end)
							return aS
						end
						function aL.useConsumableEntry(aR)
							if not aR or not aR.instance then
								return _F
							end
							local aS = aR.instance
							if aS:IsA("Tool") then
								local aT = aM.getHumanoid()
								local aU = aM.getCharacter()
								if aT and aU then
									if aS.Parent ~= aU then
										_pc(aT.EquipTool, aT, aS)
									end
									_pc(aS.Activate, aS)
									return _T
								end
							end
							local ok = aN.fireAny(
								{ "UseItem", "ConsumeItem", "UsePotion", "DrinkPotion", "EquipItem" },
								aS.Name
							)
							if ok then
								return _T
							end
							local pg = aM.getPlayerGui()
							if pg then
								local aT = pg:FindFirstChild("InventoryScrollingFrame", _T)
								if aT then
									for _, aU in _ip(aT:GetDescendants()) do
										if
											aU:IsA("GuiButton")
											and aU.Visible
											and _sfi(_slw(aU.Name .. " " .. aU.Text), _slw(aS.Name), 1, _T)
										then
											if aM.clickGuiButton(aU) then
												return _T
											end
										end
									end
								end
							end
							return _F
						end
						function aL.autoUseHealingPotion()
							local aR = _tn(aF("AutoPotionHP", 45)) or 45
							local aS = aM.getMyHPPercent()
							if aS > aR then
								return _F, nil
							end
							local aT = aL.findConsumables(aO)
							if #aT == 0 then
								return _F, nil
							end
							local aU = aL.useConsumableEntry(aT[1])
							return aU, aT[1].name
						end
						function aL.useBuffPotions()
							local aR = aL.findConsumables(aP)
							local aS = 0
							for _, aT in _ip(aR) do
								if
									not aM.matchesAnyKeyword(aT.name, { "health potion", "healing potion", "bandage" })
								then
									if aL.useConsumableEntry(aT) then
										aS += 1
										break
									end
								end
							end
							return aS
						end
						function aL.step(aR)
							if aF("AutoUsePotions", _F) and aR - aH.LastPotionAt >= 1.5 then
								aH.LastPotionAt = aR
								aL.autoUseHealingPotion()
							end
						end
					end
					do
						local aL = aG.Crafting
						local aM = aG.Stash
						local aN = aG.ShrineShop
						local aO = aG.Potions
						local aP = aG.Gear
						local aQ = aG.Utils
						local aR = aG.Remotes
						local aS = aG.LiftedBridge
						function aL.craftAvailable()
							local pg = aQ.getPlayerGui()
							if not pg then
								return 0
							end
							local aT = aQ.splitCsvKeywords(aF("AutoCraftFilter", ""))
							local aU = pg:FindFirstChild("CraftingScrollingFrame", _T)
								or pg:FindFirstChild("CraftingFrame", _T)
							local aV = 0
							if aU then
								for _, aW in _ip(aU:GetDescendants()) do
									if aW:IsA("GuiButton") and aW.Visible then
										local aX = _ts(aW.Name) .. " " .. _ts(aW.Text)
										if #aT == 0 or aQ.matchesAnyKeyword(aX, aT) then
											if aQ.clickGuiButton(aW) then
												aV += 1
											end
										end
									end
								end
							end
							if aV == 0 and #aT > 0 then
								for _, kw in _ip(aT) do
									if aR.fireAny({ "CraftItem", "CraftRecipe", "Craft" }, kw) then
										aV += 1
									end
								end
							end
							return aV
						end
						function aM.getGoldAmount()
							if not aD then
								return 0
							end
							local aT = _tn(aD:GetAttribute("Gold"))
							if aT then
								return aT
							end
							local aU = aD:FindFirstChild("leaderstats")
							if aU then
								local g = aU:FindFirstChild("Gold")
								if g and g:IsA("ValueBase") then
									return _tn(g.Value) or 0
								end
							end
							return 0
						end
						function aM.stashGoldNow()
							local aT = _mx(0, _tn(aF("MinGoldReserve", 0)) or 0)
							local aU = aM.getGoldAmount()
							if aT > 0 and aU <= aT then
								return _F, 0
							end
							local aV = aT > 0 and _mf(aU - aT) or nil
							local ok = _F
							if aV and aV > 0 then
								ok = aR.fire("StashGold", aV)
								if not ok then
									ok = aR.fire("StashGold")
								end
							else
								ok = aR.fire("StashGold")
							end
							return ok, aV or aU
						end
						function aM.stashItemsNow()
							local aT = aF("KeepPotionsOutOfStash", _T) == _T
							local aU = aQ.splitCsvKeywords(aF("LockedItems", ""))
							if not aT and #aU == 0 then
								local ok = aR.fire("StashItems")
								return ok, "all"
							end
							local aV = aP.scanInventory()
							local aW = 0
							for _, aX in _ip(aV) do
								local aY = _F
								if aX:GetAttribute("Equipped") == _T then
									aY = _T
								elseif aT and aO.isPotionItem(aX) then
									aY = _T
								elseif aQ.matchesAnyKeyword(aX.Name, aU) then
									aY = _T
								end
								if not aY then
									local ok = aR.fire("StashItem", aX.Name)
									if ok then
										aW += 1
									end
								end
							end
							if aW == 0 and not aT then
								local ok = aR.fire("StashItems")
								return ok, "bulk"
							end
							return aW > 0, aW
						end
						local aT = { "shrine", "altar", "fountain", "statue", "sanctuary", "healshrine", "blessing" }
						local aU = {
							"shop",
							"merchant",
							"vendor",
							"blacksmith",
							"forge",
							"peddler",
							"trader",
							"store",
							"apothecary",
						}
						local function aV(aW, aX)
							local aY = aQ.getRootPart()
							if not aY then
								return nil, math.huge
							end
							local aZ = aY.Position
							local a0 = nil
							local a1 = _tn(aX) or 500
							local a2 = {
								workspace:FindFirstChild("NPCs"),
								workspace:FindFirstChild("Interactables"),
								workspace:FindFirstChild("Shrines"),
								workspace:FindFirstChild("Shops"),
								workspace:FindFirstChild("Map"),
								workspace,
							}
							for _, a3 in _ip(a2) do
								if a3 then
									for _, a4 in _ip(a3:GetChildren()) do
										if _tf(a4) == "Instance" then
											local a5 =
												_ts(a4:GetAttribute("NpcName") or a4:GetAttribute("NPCID") or a4.Name)
											if aQ.matchesAnyKeyword(a5, aW) then
												local a6 = aQ.getInstancePosition(a4)
												if a6 then
													local d = (a6 - aZ).Magnitude
													if d < a1 then
														a1 = d
														a0 = a4
													end
												end
											end
										end
									end
								end
							end
							return a0, a1
						end
						aN.findNearestWorldInteractable = aV
						function aN.interactNearestShrine(aW)
							local aX, aY = aV(aT, 600)
							if not aX then
								return _F, "no shrine found"
							end
							if aW and aY > 14 then
								aS.teleportToTarget(aX, _vn(0, 3, 4))
								_tkw(0.08)
							end
							local ok = aS.fireProximityPrompt(aX) or aS.fireClickDetector(aX) or aS.fireTouch(aX)
							if not ok then
								ok = aR.fireAny(
									{ "UseShrine", "InteractShrine", "ActivateShrine", "PrayShrine", "InteractNPC" },
									aX:GetAttribute("NPCID") or aX.Name
								)
							end
							local pg = aQ.getPlayerGui()
							if pg then
								for _, aZ in _ip(pg:GetDescendants()) do
									if aZ:IsA("GuiButton") and aZ.Visible then
										local a0 = _slw(_ts(aZ.Name) .. " " .. _ts(aZ.Text))
										if
											_sfi(a0, "heal", 1, _T)
											or _sfi(a0, "pray", 1, _T)
											or _sfi(a0, "offer", 1, _T)
											or _sfi(a0, "rest", 1, _T)
										then
											local a1 = aZ.Parent and _slw(aZ.Parent.Name) or ""
											if _sfi(a1, "shrine", 1, _T) or _sfi(a1, "altar", 1, _T) then
												aQ.clickGuiButton(aZ)
												ok = _T
												break
											end
										end
									end
								end
							end
							return ok, aX.Name
						end
						function aN.interactNearestShop(aW)
							local aX, aY = aV(aU, 600)
							if not aX then
								return _F, "no shop found"
							end
							if aW and aY > 14 then
								aS.teleportToTarget(aX, _vn(0, 3, 4))
								_tkw(0.08)
							end
							local ok = aS.fireProximityPrompt(aX) or aS.fireClickDetector(aX) or aS.fireTouch(aX)
							if not ok then
								ok = aR.fireAny(
									{ "OpenShop", "InteractShop", "TalkNPC", "InteractNPC" },
									aX:GetAttribute("NPCID") or aX.Name
								)
							end
							return ok, aX.Name
						end
						function aN.autoBuyOpenShop()
							local aW = _mx(0, _tn(aF("MinGoldReserve", 0)) or 0)
							local aX = aM.getGoldAmount()
							if aX <= aW then
								return 0
							end
							local aY = aQ.splitCsvKeywords(aF("ShopBuyKeywords", "potion,elixir,relic,upgrade"))
							if #aY == 0 then
								return 0
							end
							local pg = aQ.getPlayerGui()
							if not pg then
								return 0
							end
							local aZ = 0
							for _, a0 in _ip(pg:GetChildren()) do
								if a0:IsA("ScreenGui") and a0.Enabled ~= _F and aQ.matchesAnyKeyword(a0.Name, aU) then
									for _, a1 in _ip(a0:GetDescendants()) do
										if a1:IsA("GuiButton") and a1.Visible then
											local a2 = _ts(a1.Name) .. " " .. _ts(a1.Text)
											local a3 = _tn(a1:GetAttribute("Price") or a1:GetAttribute("Cost")) or 0
											if aQ.matchesAnyKeyword(a2, aY) and (aX - a3) >= aW then
												if aQ.clickGuiButton(a1) then
													aZ += 1
													aX -= a3
												end
											end
										end
									end
								end
							end
							return aZ
						end
						function aL.step(aW)
							if aF("AutoCraft", ap.AutoCraft == _T) and aW - aH.LastCraftAt >= 1.5 then
								aH.LastCraftAt = aW
								aL.craftAvailable()
							end
							if aF("AutoStashGold", ap.AutoStashGold == _T) and aW - aH.LastStashGoldAt >= 2.0 then
								aH.LastStashGoldAt = aW
								aM.stashGoldNow()
							end
							if aF("AutoStashItems", ap.AutoStashItems == _T) and aW - aH.LastStashItemsAt >= 2.2 then
								aH.LastStashItemsAt = aW
								aM.stashItemsNow()
							end
							if aF("AutoShrineHeal", _F) and aW - aH.LastShrineAt >= 2.5 then
								local aX = _tn(aF("ShrineHealHP", 50)) or 50
								if aQ.getMyHPPercent() <= aX then
									aH.LastShrineAt = aW
									aN.interactNearestShrine(aF("ShrineTeleport", _F))
								end
							end
							if aF("AutoShopBuy", _F) and aW - aH.LastShopAt >= 2.0 then
								aH.LastShopAt = aW
								aN.autoBuyOpenShop()
							end
						end
					end
					do
						local aL = aG.Customizer
						local aM = aG.Remotes
						local aN = aG.Utils
						local aO = {
							"HairColors",
							"HairColor",
							"SkinColors",
							"SkinColor",
							"Eyes",
							"EyesOffset",
							"Eyebrows",
							"MouthOffset",
							"Face",
							"Markings",
						}
						function aL.inspectDictionaries()
							local aP = {}
							if not av then
								return aP
							end
							local aQ = av:FindFirstChild("Dictionaries") or av:FindFirstChild("Customization")
							if not aQ then
								return aP
							end
							for _, aR in _ip(aO) do
								local aS = aQ:FindFirstChild(aR, _T)
								if aS then
									if aS:IsA("ModuleScript") then
										local ok, aT = _pc(require, aS)
										if ok and type(aT) == "table" then
											aP[aR] = #aT
										end
									else
										aP[aR] = #aS:GetChildren()
									end
								end
							end
							return aP
						end
						function aL.randomizeCharacter()
							local ok = aM.fire("RandomizeCharacter")
							if not ok then
								aM.fireAny(
									{ "RandomizeAppearance", "RerollAppearance", "CustomizeCharacter" },
									{ Random = _T, Face = _T, HairColor = _T, SkinColor = _T, Eyes = _T, Eyebrows = _T, Markings = _T }
								)
							end
							local pg = aN.getPlayerGui()
							if pg then
								for _, aP in _ip(pg:GetDescendants()) do
									if aP:IsA("GuiButton") and aP.Visible then
										local aQ = _slw(_ts(aP.Name) .. " " .. _ts(aP.Text))
										if
											_sfi(aQ, "randomize", 1, _T)
											and (
												_sfi(aQ, "char", 1, _T)
												or _sfi(aQ, "appear", 1, _T)
												or _sfi(aQ, "face", 1, _T)
											)
										then
											aN.clickGuiButton(aP)
											ok = _T
											break
										end
									end
								end
							end
							return ok
						end
						function aL.randomizeLocalOffsets()
							local aP = aN.getCharacter()
							if not aP then
								return _F
							end
							aP:SetAttribute("EyesOffset", math.random(-5, 5))
							aP:SetAttribute("MouthOffset", math.random(-5, 5))
							return _T
						end
					end
					do
						local aL = aG.Party
						local aM = aG.Companions
						local aN = aG.Achievements
						local aO = aG.BuildPlanner
						local aP = aG.Stats
						local aQ = aG.Gear
						local aR = aG.Potions
						local aS = aG.Crafting
						local aT = aG.Stash
						local aU = aG.ShrineShop
						local aV = aG.Customizer
						local aW = aG.Diagnostics
						function aW.getReport()
							local aX = aL.getState()
							local _, aY = aO.getActiveProfile()
							return {
								inParty = aX.inParty,
								partySize = aX.partySize,
								gameSpeed = aX.gameSpeed,
								activeClass = aO.detectActiveClass(),
								buildProfile = aY,
								statSummary = aP.formatStatSummary(),
								allySummary = aM.getSummaryText(),
								gold = aT.getGoldAmount(),
								appearanceDicts = aV.inspectDictionaries(),
							}
						end
						function aW.printSummary()
							local aX = aW.getReport()
							local aY = _sf(
								"Class=%s (%s) | %s | Gold=%d | %s",
								_ts(aX.activeClass),
								_ts(aX.buildProfile),
								_ts(aX.statSummary),
								_tn(aX.gold) or 0,
								_ts(aX.allySummary)
							)
							aI("Build Summary", aY, 4)
							return aX
						end
						local function aX(aY)
							if not am then
								return _F
							end
							return am.Options[aY] == nil and (not am.Toggles or am.Toggles[aY] == nil)
						end
						local function aY(aZ, a0, a1)
							if not aZ or type(aZ.AddToggle) ~= "function" or not aX(a0) then
								return nil
							end
							if ap[a0] == nil and a1.Default ~= nil then
								ap[a0] = a1.Default
							end
							local a2 = a1.Callback
							a1.Callback = function(v)
								ap[a0] = v
								if type(a2) == "function" then
									a2(v)
								end
							end
							return aZ:AddToggle(a0, a1)
						end
						local function aZ(a0, a1, a2)
							if not a0 or type(a0.AddDropdown) ~= "function" or not aX(a1) then
								return nil
							end
							if ap[a1] == nil and a2.Default ~= nil then
								ap[a1] = a2.Default
							end
							local a3 = a2.Callback
							a2.Callback = function(v)
								ap[a1] = v
								if type(a3) == "function" then
									a3(v)
								end
							end
							return a0:AddDropdown(a1, a2)
						end
						local function a0(a1, a2, a3)
							if not a1 or type(a1.AddSlider) ~= "function" or not aX(a2) then
								return nil
							end
							if ap[a2] == nil and a3.Default ~= nil then
								ap[a2] = a3.Default
							end
							local a4 = a3.Callback
							a3.Callback = function(v)
								ap[a2] = _tn(v) or a3.Default
								if type(a4) == "function" then
									a4(ap[a2])
								end
							end
							return a1:AddSlider(a2, a3)
						end
						local function a1(a2, a3, a4)
							if not a2 or type(a2.AddInput) ~= "function" or not aX(a3) then
								return nil
							end
							if ap[a3] == nil and a4.Default ~= nil then
								ap[a3] = a4.Default
							end
							local a5 = a4.Callback
							a4.Callback = function(v)
								ap[a3] = _ts(v or "")
								if type(a5) == "function" then
									a5(ap[a3])
								end
							end
							return a2:AddInput(a3, a4)
						end
						local a2 = ao.PartyTab or al.PartyTab
						local a3 = ao.BuildTab or al.BuildTab
						if a2 and type(a2.AddGroupbox) == "function" then
							local a4 = a2:AddGroupbox("Party, Companions & Goals", "users")
							local a5 = a4:AddLabel("Allies: 0 active")
							local a6 = a4:AddLabel("Modifiers: Prestige +0 | Cealt +0")
							aY(a4, "ShowGoalOnStart", {
								Text = "Show Goal on Run Start",
								Description = "Notifies your current achievement goal when a campaign starts",
								Default = ap.ShowGoalOnStart == _T,
								Callback = function(v)
									aN.updateGoalDisplay(ap.AchGoal)
									if v then
										aI(
											"Achievement Goal",
											"Goal notifications enabled: " .. _ts(ap.AchGoal or "None"),
											2
										)
									end
								end,
							})
							aY(a4, "AutoAcceptParty", {
								Text = "Auto Accept Party Invites",
								Description = "Accepts incoming party invite popups automatically",
								Default = _F,
								Callback = function(v)
									if v then
										aL.acceptPartyInvites()
									end
								end,
							})
							aY(a4, "AutoRejoinParty", {
								Text = "Auto Recreate Party",
								Description = "Recreates your configured party whenever you are solo",
								Default = _F,
								Callback = function(v)
									if v then
										aL.createParty()
									end
								end,
							})
							aY(a4, "AutoSummonCompanions", {
								Text = "Auto Summon Companions",
								Description = "Deploys missing summons and familiars when available",
								Default = _F,
								Callback = function(v)
									if v then
										aM.summonMissingAllies()
									end
								end,
							})
							a0(a4, "TargetSummonCount", {
								Text = "Target Summons",
								Description = "Desired active companion/summon count",
								Default = 1,
								Min = 1,
								Max = 5,
								Decimals = 0,
								Callback = function(v)
									ap.TargetSummonCount = _tn(v) or 1
								end,
							})
							aY(a4, "AutoHealCompanions", {
								Text = "Auto Heal Party & Allies",
								Description = "Casts healing/support skills when allies drop below threshold",
								Default = _F,
								Callback = function(v)
									if v then
										aM.healLowAllies()
									end
								end,
							})
							a0(a4, "CompanionHealHP", {
								Text = "Ally Heal Threshold",
								Default = 65,
								Min = 15,
								Max = 95,
								Decimals = 0,
								Suffix = "%",
								Callback = function(v)
									ap.CompanionHealHP = _tn(v) or 65
								end,
							})
							if not S.State._Mod03PartyBtnsAdded then
								S.State._Mod03PartyBtnsAdded = _T
								a4:AddButton({
									Text = "Apply Safe Max (14 Mods)",
									Description = "Enables all modifiers that keep achievements enabled and shows Prestige/Cealt gains",
									Func = function()
										local _, a7, a8 = aL.applySafeMaxModifiers()
										a6:SetText(_sf("Modifiers: Prestige +%s | Cealt +%s", _ts(a7), _ts(a8)))
									end,
								})
								a4:AddButton({
									Text = "Clear Modifiers (Clean Run)",
									Description = "Turns all modifiers off for cleanest unlocks",
									Func = function()
										aL.applyCleanModifiers()
										a6:SetText("Modifiers: Prestige +0 | Cealt +0")
									end,
								})
								a4:AddButton({
									Text = "Refresh Allies & Achievements",
									Description = "Scans active party companions and updates achievement goal list",
									Func = function()
										a5:SetText(aM.getSummaryText())
										local a7 = aN.refreshDropdown()
										aI(
											"Party & Goals",
											_sf("%s | %d incomplete goals", aM.getSummaryText(), #a7),
											3
										)
									end,
								})
							end
							aG.AllyStatusLabel = a5
							aG.ModGainLabel = a6
						end
						if a3 and type(a3.AddGroupbox) == "function" then
							local a4 = a3:AddGroupbox("Auto-Build, Class & Perks", "sparkles")
							local a5 = a4:AddLabel("Stats: Points=0")
							local a6 = { "Auto (Match Class)", "Custom (Manual)" }
							for _, a7 in _ip(ar) do
								_tin(a6, a7)
							end
							aZ(a4, "BuildPreset", {
								Text = "Build Profile",
								Description = "Selects stat, gear, perk, and relic weighting profile",
								Values = a6,
								Default = "Auto (Match Class)",
								Callback = function(v)
									ap.BuildPreset = v
									a5:SetText(aP.formatStatSummary())
								end,
							})
							aZ(a4, "SelectedClass", {
								Text = "Target Class",
								Description = "Class used by Auto Select Class",
								Values = ar,
								Default = ar[1] or "Brawler",
								Callback = function(v)
									ap.SelectedClass = v
								end,
							})
							aY(a4, "AutoSelectClass", {
								Text = "Auto Select Class",
								Description = "Automatically picks Target Class when class selection opens",
								Default = _F,
								Callback = function(v)
									if v then
										aO.selectClass(aF("SelectedClass", ar[1]))
									end
								end,
							})
							aZ(a4, "StatAllocMode", {
								Text = "Stat Allocation Mode",
								Description = "Even Split spreads across checked InvestStats; Class Weights uses Build Profile",
								Values = { "Even Split", "Class Weights" },
								Default = "Even Split",
								Callback = function(v)
									ap.StatAllocMode = v
								end,
							})
							a0(a4, "StatSoftCap", {
								Text = "Weighted Stat Cap",
								Description = "Max stat value targeted in Class Weights mode",
								Default = 100,
								Min = 10,
								Max = 250,
								Decimals = 0,
								Callback = function(v)
									ap.StatSoftCap = _tn(v) or 100
								end,
							})
							aZ(a4, "GearScoreMode", {
								Text = "Gear Scoring Mode",
								Values = { "Class Weighted", "Flat Total" },
								Default = "Class Weighted",
								Callback = function(v)
									ap.GearScoreMode = v
								end,
							})
							aY(a4, "AutoPickPerks", {
								Text = "Auto Pick Perks & Upgrades",
								Description = "Automatically selects highest-scoring perk/upgrade options",
								Default = _F,
								Callback = function(v)
									if v then
										aO.pickBestPerkOrUpgrade()
									end
								end,
							})
							aY(a4, "AutoPickRelics", {
								Text = "Auto Pick Relics",
								Description = "Automatically selects highest-scoring relic rewards",
								Default = _F,
								Callback = function(v)
									if v then
										aO.pickBestRelic()
									end
								end,
							})
							a1(a4, "PerkPriorityKeywords", {
								Text = "Perk Priority Keywords",
								Description = "Comma-separated keywords prioritized during perk selection",
								Default = "",
								Placeholder = "e.g. crit, healing, haste",
								Callback = function(v)
									ap.PerkPriorityKeywords = v
								end,
							})
							a1(a4, "RelicPriorityKeywords", {
								Text = "Relic Priority Keywords",
								Description = "Comma-separated keywords prioritized during relic selection",
								Default = "",
								Placeholder = "e.g. chalice, orb, gauntlet",
								Callback = function(v)
									ap.RelicPriorityKeywords = v
								end,
							})
							a1(a4, "PerkBlacklistKeywords", {
								Text = "Perk/Relic Blacklist",
								Description = "Comma-separated keywords to avoid when picking rewards",
								Default = "curse,self harm,skip",
								Placeholder = "curse,skip",
								Callback = function(v)
									ap.PerkBlacklistKeywords = v
								end,
							})
							aY(a4, "AutoUsePotions", {
								Text = "Auto Use Healing Potions",
								Description = "Automatically drinks/activates healing consumables when hurt",
								Default = _F,
								Callback = function(v)
									if v then
										aR.autoUseHealingPotion()
									end
								end,
							})
							a0(a4, "AutoPotionHP", {
								Text = "Potion HP Threshold",
								Default = 45,
								Min = 10,
								Max = 90,
								Decimals = 0,
								Suffix = "%",
								Callback = function(v)
									ap.AutoPotionHP = _tn(v) or 45
								end,
							})
							a1(a4, "LockedItems", {
								Text = "Protected / Locked Items",
								Description = "Comma-separated item names skipped by Auto Equip & Auto Stash",
								Default = "",
								Placeholder = "e.g. Lucky Charm, Torch",
								Callback = function(v)
									ap.LockedItems = v
								end,
							})
							if not S.State._Mod03BuildBtnsAdded then
								S.State._Mod03BuildBtnsAdded = _T
								a4:AddButton({
									Text = "Invest Points Now",
									Func = function()
										local ok, a7 = aP.investNow()
										a5:SetText(aP.formatStatSummary())
										if ok and a7 then
											aI("Stats", "Invested points successfully", 2)
										else
											aI("Stats", "No stat points available or no stats picked", 2)
										end
									end,
								})
								a4:AddButton({
									Text = "Equip Best Gear Now",
									Func = function()
										local a7, a8 = aQ.equipBestPerSlot()
										aI(
											"Gear",
											a7 > 0 and ("Equipped: " .. _tcc(a8, ", ")) or "Already wearing best gear",
											2.5
										)
									end,
								})
								a4:AddButton({
									Text = "Use Buff Potions",
									Func = function()
										local a7 = aR.useBuffPotions()
										aI(
											"Potions",
											a7 > 0 and "Activated buff consumable" or "No buff consumable found",
											2
										)
									end,
								})
								a4:AddButton({
									Text = "Randomize Appearance",
									Func = function()
										aV.randomizeCharacter()
										aV.randomizeLocalOffsets()
										aI("Customizer", "Rolled new character appearance", 2)
									end,
								})
								a4:AddButton({
									Text = "Print Build Summary",
									Func = function()
										aW.printSummary()
									end,
								})
							end
							local a7 = a3:AddGroupbox("Shrines, Shops & Stash Rules", "shopping-bag")
							aY(a7, "AutoShrineHeal", {
								Text = "Auto Shrine Heal",
								Description = "Interacts with nearby healing shrines when HP falls below threshold",
								Default = _F,
								Callback = function(v)
									if v then
										aU.interactNearestShrine(aF("ShrineTeleport", _F))
									end
								end,
							})
							aY(a7, "ShrineTeleport", {
								Text = "Teleport to Shrine/Shop",
								Description = "Glides/teleports to the nearest shrine or shop if out of interaction range",
								Default = _F,
								Callback = function(v)
									ap.ShrineTeleport = v
								end,
							})
							a0(a7, "ShrineHealHP", {
								Text = "Shrine HP Threshold",
								Default = 50,
								Min = 15,
								Max = 95,
								Decimals = 0,
								Suffix = "%",
								Callback = function(v)
									ap.ShrineHealHP = _tn(v) or 50
								end,
							})
							aY(a7, "AutoShopBuy", {
								Text = "Auto Buy Open Shop",
								Description = "Purchases matching items while keeping your minimum gold reserve",
								Default = _F,
								Callback = function(v)
									if v then
										aU.autoBuyOpenShop()
									end
								end,
							})
							a1(a7, "ShopBuyKeywords", {
								Text = "Shop Buy Keywords",
								Default = "potion,elixir,relic,upgrade",
								Placeholder = "potion,elixir,relic",
								Callback = function(v)
									ap.ShopBuyKeywords = v
								end,
							})
							a0(a7, "MinGoldReserve", {
								Text = "Min Gold Reserve",
								Description = "Minimum gold kept on character during Auto Stash & Auto Shop",
								Default = 0,
								Min = 0,
								Max = 5000,
								Decimals = 0,
								Callback = function(v)
									ap.MinGoldReserve = _tn(v) or 0
								end,
							})
							aY(a7, "KeepPotionsOutOfStash", {
								Text = "Keep Potions Out of Stash",
								Description = "Prevents Auto Stash Items from storing consumables",
								Default = _T,
								Callback = function(v)
									ap.KeepPotionsOutOfStash = v
								end,
							})
							a1(a7, "AutoCraftFilter", {
								Text = "Craft Recipe Filter",
								Description = "Optional comma-separated recipe keywords (blank = craft all)",
								Default = "",
								Placeholder = "e.g. potion,iron,ring",
								Callback = function(v)
									ap.AutoCraftFilter = v
								end,
							})
							if not S.State._Mod03ShrineBtnsAdded then
								S.State._Mod03ShrineBtnsAdded = _T
								a7:AddButton({
									Text = "Interact Nearest Shrine",
									Func = function()
										local ok, a8 = aU.interactNearestShrine(aF("ShrineTeleport", _F))
										aI("Shrine", ok and ("Interacted with " .. _ts(a8)) or _ts(a8), 2.5)
									end,
								})
								a7:AddButton({
									Text = "Interact Nearest Shop",
									Func = function()
										local ok, a8 = aU.interactNearestShop(aF("ShrineTeleport", _F))
										aI("Shop", ok and ("Interacted with " .. _ts(a8)) or _ts(a8), 2.5)
									end,
								})
								a7:AddButton({
									Text = "Craft Available Recipes",
									Func = function()
										local a8 = aS.craftAvailable()
										aI("Crafting", _sf("Triggered %d recipe(s)", a8), 2)
									end,
								})
								a7:AddButton({
									Text = "Stash Gold & Items Now",
									Func = function()
										local a8, a9 = aT.stashGoldNow()
										local a_ = aT.stashItemsNow()
										aI("Stash", _sf("Gold=%s (%s) | Items=%s", _ts(a8), _ts(a9), _ts(a_)), 2.5)
									end,
								})
							end
							aG.BuildStatusLabel = a5
						end
						if not aH.HooksInstalled then
							aH.HooksInstalled = _T
							local function a4()
								if S.Unloaded or (am and am.Unloaded) then
									return
								end
								local a5 = aK()
								if a5 - aH.LastStepAt < 0.25 then
									return
								end
								aH.LastStepAt = a5
								aG.LiftedBridge.applyCharacterPoseStates()
								aL.stepManager(a5)
								aM.step(a5)
								aO.step(a5)
								aP.step(a5)
								aQ.step(a5)
								aR.step(a5)
								aS.step(a5)
								if aG.BuildStatusLabel and _mf(a5 * 2) % 6 == 0 then
									_pc(aG.BuildStatusLabel.SetText, aG.BuildStatusLabel, aP.formatStatSummary())
								end
								if aG.AllyStatusLabel and _mf(a5 * 2) % 8 == 0 then
									_pc(aG.AllyStatusLabel.SetText, aG.AllyStatusLabel, aM.getSummaryText())
								end
							end
							_tin(S.StepHooks, { name = "Mod03PartyBuildsStatsGear", fn = a4 })
							_tin(S.UnloadHooks, function()
								aH.ActiveLoopModes.freeze = _F
								aH.ActiveLoopModes.sit = _F
								aH.ActiveLoopModes.ragdoll = _F
								aH.ActiveLoopModes.speed = nil
								local a5 = aG.Utils.getRootPart()
								if a5 then
									_pc(function()
										a5.Anchored = _F
									end)
								end
								local a6 = aG.Utils.getHumanoid()
								if a6 then
									_pc(function()
										a6.Sit = _F
										a6.PlatformStand = _F
										a6.WalkSpeed = 16
									end)
								end
								for _, a7 in _ip(aH.Conns) do
									if a7 and type(a7.Disconnect) == "function" then
										_pc(a7.Disconnect, a7)
									end
								end
								table.clear(aH.Conns)
								table.clear(aH.LastEquipSnapshot)
								table.clear(aH.LastCompanionSnapshot)
								table.clear(aH.FrozenModels)
							end)
						end
					end
				end
			end)()
			if type(ak) == "function" then
				ak(aj)
			end
		end
		do
			local ak = (function()
				return function(al)
					if type(al) ~= "table" then
						return
					end
					local am = al.Library
					local an = al.Window
					local ao = al.Tabs or {}
					local S = al.S or {}
					local ap = al.State or S.State or {}
					local aq = al.Connections or S.Connections or {}
					local ar = al.ESPObjects or {}
					S.State = S.State or ap
					S.Connections = S.Connections or aq
					S.TempConnections = S.TempConnections or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					al.VisualsExt = al.VisualsExt or {}
					local as = al.VisualsExt
					local at = al.CLEAN_SLUG or "An_Average_Campaign_Alpha_v0_5_2"
					local au = ao.MiscTab or al.MiscTab
					local function av(aw)
						if game and type(game.GetService) == "function" then
							local ok, ax = _pc(game.GetService, game, aw)
							if ok and ax then
								return ax
							end
						end
						return nil
					end
					local aw = al.Players or av("Players")
					local ax = al.ReplicatedStorage or av("ReplicatedStorage")
					local ay = al.RunService or av("RunService")
					local az = al.TeleportService or av("TeleportService")
					local aA = al.HttpService or av("HttpService")
					local aB = al.VirtualUser or av("VirtualUser")
					local aC = av("Lighting")
					local aD = av("UserInputService")
					local aE = av("TweenService")
					local aF = av("GuiService")
					local aG = av("CoreGui")
					local aH = av("Stats")
					local aI = av("MarketplaceService")
					local aJ = av("VirtualInputManager")
					local aK = av("CaptureService")
					local aL = al.LocalPlayer or (aw and aw.LocalPlayer)
					local aM = al.safeCall
						or function(aN, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, aO, aP = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:" .. _ts(at) .. ":M04:" .. _ts(aN) .. "] " .. _ts(aO))
							end
							return ok, aO, aP
						end
					local aN = al.clearConnection
						or function(aO)
							local aP = aq[aO]
							if aP then
								if
									_tf(aP) == "RBXScriptConnection"
									or (type(aP) == "table" and type(aP.Disconnect) == "function")
								then
									_pc(function()
										aP:Disconnect()
									end)
								end
								aq[aO] = nil
							end
						end
					local aO = al.getFlag
						or function(aP, aQ)
							if type(ap) == "table" and ap[aP] ~= nil then
								return ap[aP]
							end
							if am and am.Flags and am.Flags[aP] ~= nil then
								return am.Flags[aP]
							end
							if am and am.Options and am.Options[aP] and am.Options[aP].Value ~= nil then
								return am.Options[aP].Value
							end
							return aQ
						end
					local function aP(aQ, aR, aS, aT)
						if am and type(am.Notify) == "function" then
							_pc(function()
								am:Notify({
									Title = _ts(aQ or "Katalyst"),
									Description = _ts(aR or ""),
									Time = _tn(aS) or 3,
									Type = aT,
								})
							end)
						end
					end
					local function aQ(aR)
						if not am or not am.Options then
							return _F
						end
						return am.Options[aR] == nil and (not am.Toggles or am.Toggles[aR] == nil)
					end
					local function aR()
						if workspace ~= nil then
							return workspace
						end
						return av("Workspace")
					end
					local function aS()
						local ws = aR()
						if ws and _tf(ws) == "Instance" then
							return ws.CurrentCamera
						end
						return nil
					end
					local function aT()
						if type(getgenv) == "function" then
							local ok, aU = _pc(getgenv)
							if ok and type(aU) == "table" then
								return aU
							end
						end
						return _G
					end
					local aU = aT()
					local function aV()
						if type(tick) == "function" then
							local ok, t = _pc(tick)
							if ok and type(t) == "number" then
								return t
							end
						end
						return os.clock()
					end
					local function aW(s)
						if type(s) ~= "string" then
							return ""
						end
						return (s:match("^%s*(.-)%s*$")) or ""
					end
					local function aX(aY, fn)
						for _, aZ in _ip(S.StepHooks) do
							if type(aZ) == "table" and aZ.name == aY then
								aZ.fn = fn
								return
							end
						end
						_tin(S.StepHooks, { name = aY, fn = fn })
					end
					local function aY(aZ, fn)
						for _, a0 in _ip(S.RenderHooks) do
							if type(a0) == "table" and a0.name == aZ then
								a0.fn = fn
								return
							end
						end
						_tin(S.RenderHooks, { name = aZ, fn = fn })
					end
					local function aZ(fn)
						if type(fn) == "function" then
							_tin(S.UnloadHooks, fn)
						end
					end
					local M4 = {
						SessionStart = os.clock(),
						ModConns = {},
						TempConns = {},
						StepAcc = { Scan08 = 0, Slow10 = 0, IdleCheck = 0, HopTick = 0 },
						Esp = {
							Highlights = {},
							Billboards = {},
							Drawings = {},
							CustomTargets = {},
							CachedTargets = {},
							LastScanAt = 0,
							DirtyScan = _T,
							DrawingChecked = _F,
							DrawingAvailable = _F,
							HudScreenGui = nil,
							HudHolder = nil,
						},
						Move = {
							NoclipSaved = {},
							FlyActive = _F,
							FlyVel = nil,
							FlyGyro = nil,
							GlideActive = _F,
							GlideToken = 0,
							SpinAngle = 0,
							LastSafeCFrame = nil,
							SavedSpot = nil,
							Spectating = _F,
							SavedCameraSubject = nil,
							SavedJumpPower = nil,
							SavedJumpHeight = nil,
							SavedUseJumpPower = nil,
							JumpResetApplied = _F,
						},
						Visuals = {
							LightingSaved = nil,
							AtmosphereSaved = {},
							EffectsSaved = {},
							PartSaved = {},
							ParticleSaved = {},
							HiddenPlayers = {},
							SavedFOV = nil,
							SavedMaxZoom = nil,
							RenderingDisabled = _F,
							LastPotatoScan = 0,
						},
						Protect = {
							AntiKickInstalled = _F,
							LastKickNotify = 0,
							LastIdlePulse = os.clock(),
							LastIdledEvent = 0,
							LegacyAlerted = {},
							StaffAlerted = {},
							AutoRejoinTriggered = _F,
						},
						Webhook = {
							RateUsed = {},
							RateReadyAt = 0,
							PerMinute = 5,
							LastSentAt = 0,
							KnownBosses = {},
							LastGameOverVisible = _F,
							LastVictoryVisible = _F,
							LastStatPoints = nil,
							LastAchCount = nil,
						},
						Servers = {
							BrowserList = {},
							BrowserMap = {},
							BrowserLabels = { "Press Refresh Servers" },
							RecentServers = {},
							HopTimerRemaining = 0,
							HopTimerLastActive = _F,
							RejoinSpotApplied = _F,
							GameName = "An Average Campaign",
						},
						Labels = {},
					}
					S.State.Mod04 = M4
					local function a0(a1, a2)
						if not a1 then
							return nil
						end
						if a2 then
							aN(a2)
							aq[a2] = a1
						end
						_tin(M4.ModConns, a1)
						return a1
					end
					local a1 = {
						ESPAllies = _F,
						ESPBosses = _F,
						ESPChests = _F,
						ESPExits = _F,
						ESPBoxes = _F,
						ESPTracers = _F,
						ESPDistance = _T,
						ESPHealthBars = _T,
						ESPBillboard = _F,
						ESPHighlightAlwaysOnTop = _T,
						ESPShowLocal = _F,
						ESPMaxDistance = 1200,
						ESPColorPlayer = _cr(0, 210, 255),
						ESPColorAlly = _cr(95, 240, 145),
						ESPColorEnemy = _cr(255, 95, 85),
						ESPColorBoss = _cr(255, 65, 195),
						ESPColorChest = _cr(255, 210, 70),
						ESPColorExit = _cr(130, 190, 255),
						WalkSpeedLock = _F,
						CFrameSpeedEnabled = _F,
						CFrameSpeed = 32,
						FlyEnabled = _F,
						FlySpeed = 60,
						NoclipEnabled = _F,
						InfiniteJump = _F,
						JumpPowerEnabled = _F,
						JumpPower = 75,
						NoFallDamage = _F,
						FreezeCharacter = _F,
						SitCharacter = _F,
						SpinCharacter = _F,
						SpinSpeed = 12,
						ClickTeleport = _F,
						GlideSpeed = 95,
						TargetPlayer = "",
						PlayerTPMode = "Behind",
						SpectateTarget = _F,
						Fullbright = _F,
						NoFog = _F,
						ForceTime = _F,
						ForceHour = 14,
						CustomFOV = _F,
						CameraFOV = 85,
						UnlockMaxZoom = _F,
						FPSBoost = _F,
						UltraPotato = _F,
						FPSCapEnabled = _F,
						FPSCap = 60,
						Disable3DRendering = _F,
						HideOtherPlayers = _F,
						IdleKeepAlive = _F,
						IdlePulseInterval = 240,
						AntiKick = ap.AntiKick == _T,
						AutoRejoinDisconnect = _F,
						LegacyPlayerAlert = _T,
						StaffAlert = _F,
						WebhookEnabled = _F,
						WebhookUrl = "",
						WebhookUsername = "Katalyst · AAC",
						WebhookMention = "",
						WebhookIntervalSeconds = 5,
						WebhookOnRunEnd = _T,
						WebhookOnBoss = _T,
						WebhookOnAchievement = _T,
						WebhookOnLoot = _F,
						WebhookOnDisconnect = _T,
						HopToMode = "Smallest",
						ServerMinPlayers = 0,
						ServerMaxPlayers = 100,
						ServerPick = "",
						ServerLinkInput = "",
						HopTimerEnabled = _F,
						HopTimerMinutes = 30,
						AutoSaveSpot = _T,
						RejoinSameSpotEnabled = _F,
					}
					for k, v in _pr(a1) do
						if ap[k] == nil then
							ap[k] = v
						end
					end
					local a2 = {}
					do
						local a3 = {
							"boss",
							"miniboss",
							"mini_boss",
							"elite",
							"overlord",
							"warden",
							"guardian",
							"dragon",
							"wyvern",
							"hydra",
							"lich",
							"necromancer",
							"demon",
							"lord",
							"king",
							"queen",
							"emperor",
							"titan",
							"colossus",
							"chief",
							"captain",
							"champion",
							"ancient",
						}
						local a4 = {
							"chest",
							"loot",
							"treasure",
							"coffer",
							"crate",
							"relic",
							"artifact",
							"stash",
							"supply",
							"drop",
							"reward",
							"orb",
							"bag",
							"pouch",
						}
						local a5 = {
							"exit",
							"portal",
							"gate",
							"door",
							"stair",
							"nextroom",
							"next_room",
							"nextstage",
							"next_stage",
							"teleporter",
							"waypoint",
							"campfire",
							"bonfire",
							"rest",
							"merchant",
							"shop",
							"anvil",
							"forge",
							"altar",
							"shrine",
							"leave",
						}
						local a6 =
							{ "ally", "companion", "summon", "pet", "mercenary", "follower", "friendly", "npc_ally" }
						local function a7(a8, a9)
							local a_ = _slw(_ts(a8 or ""))
							for _, kw in _ip(a9) do
								if _sfi(a_, kw, 1, _T) then
									return _T
								end
							end
							return _F
						end
						function a2.getChar(a8)
							local p = a8 or aL
							if not p or _tf(p) ~= "Instance" then
								return nil
							end
							return p.Character
						end
						function a2.getHum(a8)
							local c = a8 or a2.getChar()
							if not c or _tf(c) ~= "Instance" then
								return nil
							end
							return c:FindFirstChildOfClass("Humanoid")
						end
						function a2.getRoot(a8)
							local c = a8 or a2.getChar()
							if not c or _tf(c) ~= "Instance" then
								return nil
							end
							return c:FindFirstChild("HumanoidRootPart")
								or c:FindFirstChild("Torso")
								or c:FindFirstChild("UpperTorso")
								or c:FindFirstChildWhichIsA("BasePart")
						end
						function a2.resolvePosition(a8)
							if not a8 then
								return nil
							end
							local t = _tf(a8)
							if t == "Vector3" then
								return a8
							elseif t == "CFrame" then
								return a8.Position
							elseif t == "table" then
								if _tn(a8[1]) then
									return _vn(_tn(a8[1]) or 0, _tn(a8[2]) or 0, _tn(a8[3]) or 0)
								end
								if _tn(a8.X) then
									return _vn(_tn(a8.X) or 0, _tn(a8.Y) or 0, _tn(a8.Z) or 0)
								end
								if a8.pos then
									return a2.resolvePosition(a8.pos)
								end
								if a8.Position then
									return a2.resolvePosition(a8.Position)
								end
								return nil
							elseif t == "Instance" then
								if a8:IsA("Player") then
									return a2.resolvePosition(a8.Character)
								elseif a8:IsA("BasePart") then
									return a8.Position
								elseif a8:IsA("CFrameValue") then
									return a8.Value.Position
								elseif a8:IsA("Vector3Value") then
									return a8.Value
								elseif a8:IsA("Attachment") then
									return a8.WorldPosition
								elseif a8:IsA("ProximityPrompt") and a8.Parent then
									return a2.resolvePosition(a8.Parent)
								elseif a8:IsA("ClickDetector") and a8.Parent then
									return a2.resolvePosition(a8.Parent)
								elseif a8:IsA("Model") then
									local a9 = a8.PrimaryPart
										or a8:FindFirstChild("HumanoidRootPart")
										or a8:FindFirstChild("Head")
										or a8:FindFirstChildWhichIsA("BasePart", _T)
									if a9 then
										return a9.Position
									end
									local ok, a_ = _pc(a8.GetPivot, a8)
									if ok and _tf(a_) == "CFrame" then
										return a_.Position
									end
								else
									local bp = a8:FindFirstChildWhichIsA("BasePart", _T)
									if bp then
										return bp.Position
									end
								end
							end
							return nil
						end
						function a2.resolveAdorneePart(a8)
							if _tf(a8) ~= "Instance" then
								return nil
							end
							if a8:IsA("Player") then
								a8 = a8.Character
								if not a8 then
									return nil
								end
							end
							if a8:IsA("BasePart") then
								return a8
							elseif a8:IsA("Tool") then
								return a8:FindFirstChild("Handle") or a8:FindFirstChildWhichIsA("BasePart", _T)
							elseif a8:IsA("Model") then
								return a8.PrimaryPart
									or a8:FindFirstChild("HumanoidRootPart")
									or a8:FindFirstChild("Head")
									or a8:FindFirstChild("Torso")
									or a8:FindFirstChild("UpperTorso")
									or a8:FindFirstChildWhichIsA("BasePart", _T)
							elseif (a8:IsA("ProximityPrompt") or a8:IsA("ClickDetector")) and a8.Parent then
								return a2.resolveAdorneePart(a8.Parent)
							end
							return a8:FindFirstChildWhichIsA("BasePart", _T)
						end
						function a2.resolveInstancePath(a8)
							if _tf(a8) == "Instance" then
								return a8
							end
							local a9 = game
							for a_ in _ts(a8 or ""):gmatch("[^%./\\>]+") do
								if not a9 then
									break
								end
								a9 = a9:FindFirstChild(a_)
							end
							return a9
						end
						function a2.getRelativePath(a8, a9)
							local a_ = {}
							local ba = a8
							while ba and ba ~= a9 do
								_tin(a_, 1, ba.Name .. ":" .. ba.ClassName)
								ba = ba.Parent
							end
							return _tcc(a_, "/")
						end
						function a2.getFullPath(a8)
							local a9 = {}
							local a_ = a8
							while a_ and a_ ~= game do
								_tin(a9, 1, a_.Name)
								a_ = a_.Parent
							end
							return _tcc(a9, ".")
						end
						function a2.getSortedAttributes(a8, a9)
							if _tf(a8) ~= "Instance" then
								return {}
							end
							local a_ = {}
							local ok, ba = _pc(a8.GetAttributes, a8)
							if ok and type(ba) == "table" then
								for k, v in _pr(ba) do
									local bc = _ts(v)
									if #bc > 40 then
										bc = _ssb(bc, 1, 40)
									end
									_tin(a_, _ts(k) .. "=" .. bc)
								end
							end
							table.sort(a_)
							local bc = _tn(a9) or 12
							while #a_ > bc do
								_trm(a_)
							end
							return a_
						end
						function a2.isProtectedGui(a8)
							if _tf(a8) ~= "Instance" or not aG then
								return _F
							end
							return a8 == aG or a8:IsDescendantOf(aG)
						end
						function a2.isOtherPlayer(a8)
							if _tf(a8) ~= "Instance" or not aw then
								return _F
							end
							if a8:IsA("Player") then
								return a8 ~= aL
							end
							local a9 = aw:GetPlayerFromCharacter(a8)
							return a9 ~= nil and a9 ~= aL
						end
						function a2.findPlayerByQuery(a8)
							if not aw then
								return nil
							end
							local q = _slw(aW(_ts(a8 or "")))
							if q == "" then
								return nil
							end
							for _, a9 in _ip(aw:GetPlayers()) do
								if a9 ~= aL then
									if _slw(a9.Name) == q or _slw(a9.DisplayName) == q then
										return a9
									end
								end
							end
							for _, a9 in _ip(aw:GetPlayers()) do
								if a9 ~= aL then
									if _sfi(_slw(a9.Name), q, 1, _T) or _sfi(_slw(a9.DisplayName), q, 1, _T) then
										return a9
									end
								end
							end
							return nil
						end
						function a2.getHealthInfo(a8)
							if _tf(a8) ~= "Instance" then
								return nil, nil
							end
							local a9 = a8
							if a8:IsA("Player") then
								a9 = a8.Character
							end
							if not a9 or _tf(a9) ~= "Instance" then
								return nil, nil
							end
							local a_ = a9:FindFirstChildOfClass("Humanoid")
							if a_ and a_.MaxHealth > 0 then
								return a_.Health, a_.MaxHealth
							end
							local hp = _tn(a9:GetAttribute("Health") or a9:GetAttribute("HP"))
							local ba = _tn(a9:GetAttribute("MaxHealth") or a9:GetAttribute("MaxHP"))
							if hp and ba and ba > 0 then
								return hp, ba
							end
							return nil, nil
						end
						function a2.isPartyAlly(a8)
							if _tf(a8) ~= "Instance" then
								return _F
							end
							local a9 = a8:IsA("Player") and a8 or (aw and aw:GetPlayerFromCharacter(a8))
							if a9 then
								if a9 == aL then
									return _F
								end
								if aL then
									local a_ = aL:GetAttribute("PartyId") or aL:GetAttribute("Party")
									local ba = a9:GetAttribute("PartyId") or a9:GetAttribute("Party")
									if a_ ~= nil and ba ~= nil and a_ == ba then
										return _T
									end
									if aL:GetAttribute("inParty") and a9:GetAttribute("inParty") then
										if aL.Team == nil or a9.Team == nil or aL.Team == a9.Team then
											return _T
										end
									end
								end
							end
							if
								a8:GetAttribute("Ally") == _T
								or a8:GetAttribute("IsAlly") == _T
								or a8:GetAttribute("Friendly") == _T
							then
								return _T
							end
							return a7(a8.Name, a6)
						end
						function a2.isBossModel(a8)
							if _tf(a8) ~= "Instance" then
								return _F
							end
							if
								a8:GetAttribute("Boss") == _T
								or a8:GetAttribute("IsBoss") == _T
								or a8:GetAttribute("Elite") == _T
							then
								return _T
							end
							local a9 = a8:GetAttribute("Tier") or a8:GetAttribute("Rarity")
							if type(a9) == "string" and (_slw(a9) == "boss" or _slw(a9) == "elite") then
								return _T
							end
							if a7(a8.Name, a3) then
								return _T
							end
							local _, a_ = a2.getHealthInfo(a8)
							if a_ and a_ >= 500 then
								return _T
							end
							return _F
						end
						function a2.isChestCandidate(a8)
							if _tf(a8) ~= "Instance" then
								return _F
							end
							if not (a8:IsA("Model") or a8:IsA("BasePart")) then
								return _F
							end
							if aw and aw:GetPlayerFromCharacter(a8) then
								return _F
							end
							if a8:GetAttribute("Chest") == _T or a8:GetAttribute("Loot") == _T then
								return _T
							end
							if a7(a8.Name, a4) then
								return _T
							end
							return _F
						end
						function a2.isExitCandidate(a8)
							if _tf(a8) ~= "Instance" then
								return _F
							end
							if not (a8:IsA("Model") or a8:IsA("BasePart")) then
								return _F
							end
							if aw and aw:GetPlayerFromCharacter(a8) then
								return _F
							end
							if
								a8:GetAttribute("Exit") == _T
								or a8:GetAttribute("Portal") == _T
								or a8:GetAttribute("DungeonExit") == _T
							then
								return _T
							end
							if a7(a8.Name, a5) then
								return _T
							end
							return _F
						end
						function a2.formatDurationShort(a8)
							local s = _mx(0, _mf(_tn(a8) or 0))
							if s >= 3600 then
								return _sf("%dh %02dm", _mf(s / 3600), _mf((s % 3600) / 60))
							elseif s >= 60 then
								return _sf("%dm %02ds", _mf(s / 60), s % 60)
							end
							return _ts(s) .. "s"
						end
						function a2.formatUptimeCompact(a8)
							local s = _mx(0, _mf(_tn(a8) or 0))
							local h = _mf(s / 3600)
							local m = _mf((s % 3600) / 60)
							if h > 0 then
								return _sf("%dh %02dm", h, m)
							elseif m > 0 then
								return _ts(m) .. "m"
							end
							return _ts(s) .. "s"
						end
						function a2.getPlayerNames()
							local a8 = {}
							if aw then
								for _, a9 in _ip(aw:GetPlayers()) do
									if a9 ~= aL then
										_tin(a8, a9.Name)
									end
								end
							end
							table.sort(a8)
							if #a8 == 0 then
								_tin(a8, "None")
							end
							return a8
						end
					end
					local a3 = {}
					do
						local function a4()
							if M4.Esp.DrawingChecked then
								return M4.Esp.DrawingAvailable
							end
							M4.Esp.DrawingChecked = _T
							local ok, fn = _pc(function()
								if type(Drawing) == "table" and type(Drawing.new) == "function" then
									return Drawing.new
								elseif type(Drawing) == "function" then
									return Drawing
								end
								return nil
							end)
							M4.Esp.DrawingAvailable = ok and fn ~= nil
							return M4.Esp.DrawingAvailable
						end
						local function a5(a6, a7)
							if not a4() then
								return nil
							end
							local ok, a8 = _pc(function()
								local d = Drawing.new(a6)
								if a7 then
									for k, v in _pr(a7) do
										d[k] = v
									end
								end
								return d
							end)
							if ok and a8 then
								return a8
							end
							return nil
						end
						local function a6(a7)
							if not a7 then
								return
							end
							_pc(function()
								a7.Visible = _F
							end)
							_pc(function()
								if type(a7.Remove) == "function" then
									a7:Remove()
								elseif type(a7.Destroy) == "function" then
									a7:Destroy()
								end
							end)
						end
						local function a7(a8)
							if type(a8) ~= "table" then
								return
							end
							for _, a9 in _pr(a8) do
								if type(a9) == "table" and not a9.Remove and not a9.Destroy then
									a7(a9)
								else
									a6(a9)
								end
							end
						end
						function a3.calculateBox(a8, a9)
							local a_ = a9 or aS()
							if not a_ or _tf(a8) ~= "Instance" then
								return nil
							end
							local cf, ba
							if a8:IsA("Model") then
								local ok, c, s = _pc(a8.GetBoundingBox, a8)
								if ok and _tf(c) == "CFrame" and _tf(s) == "Vector3" then
									cf, ba = c, s
								else
									local bc = a2.resolveAdorneePart(a8)
									if bc then
										cf, ba = bc.CFrame, _vn(4, 6, 4)
									end
								end
							elseif a8:IsA("BasePart") then
								cf, ba = a8.CFrame, a8.Size
							else
								local bc = a2.resolveAdorneePart(a8)
								if bc then
									cf, ba = bc.CFrame, bc.Size
								end
							end
							if not cf or not ba then
								return nil
							end
							local bc = ba * 0.5
							local bd, be = math.huge, math.huge
							local bf, bh = -math.huge, -math.huge
							local bi = _F
							for sx = -1, 1, 2 do
								for sy = -1, 1, 2 do
									for sz = -1, 1, 2 do
										local bj = cf * _vn(bc.X * sx, bc.Y * sy, bc.Z * sz)
										local bk, bl = a_:WorldToViewportPoint(bj)
										if bk.Z > 0 then
											if bl then
												bi = _T
											end
											if bk.X < bd then
												bd = bk.X
											end
											if bk.Y < be then
												be = bk.Y
											end
											if bk.X > bf then
												bf = bk.X
											end
											if bk.Y > bh then
												bh = bk.Y
											end
										end
									end
								end
							end
							if not bi or bd == math.huge or bf <= bd or bh <= be then
								return nil
							end
							local bj = (a_.CFrame.Position - cf.Position).Magnitude
							return {
								x = bd,
								y = be,
								w = _mc(bf - bd, 4, 2400),
								h = _mc(bh - be, 4, 2400),
								cx = (bd + bf) * 0.5,
								cy = (be + bh) * 0.5,
								distance = bj,
								worldPos = cf.Position,
							}
						end
						local function a8(a9)
							local a_ = M4.Esp.Drawings[a9]
							if a_ then
								return a_
							end
							if not a4() then
								return nil
							end
							local ba = {
								boxOutline = a5(
									"Square",
									{ Visible = _F, Filled = _F, Thickness = 3, Color = _cn(0, 0, 0), Transparency = 0.75 }
								),
								boxMain = a5(
									"Square",
									{ Visible = _F, Filled = _F, Thickness = 1.4, Color = _cr(0, 210, 255), Transparency = 1 }
								),
								tracer = a5(
									"Line",
									{ Visible = _F, Thickness = 1.3, Color = _cr(0, 210, 255), Transparency = 0.85 }
								),
								hpBg = a5(
									"Line",
									{ Visible = _F, Thickness = 4, Color = _cn(0, 0, 0), Transparency = 0.8 }
								),
								hpFill = a5(
									"Line",
									{ Visible = _F, Thickness = 2, Color = _cr(80, 255, 110), Transparency = 1 }
								),
								label = a5(
									"Text",
									{ Visible = _F, Center = _T, Outline = _T, Size = 14, Color = _cn(1, 1, 1), Transparency = 1 }
								),
							}
							M4.Esp.Drawings[a9] = ba
							return ba
						end
						local function a9(a_)
							if type(a_) ~= "table" then
								return
							end
							for _, ba in _pr(a_) do
								if ba then
									_pc(function()
										ba.Visible = _F
									end)
								end
							end
						end
						local function a_(ba)
							if M4.Esp.Drawings[ba] then
								a7(M4.Esp.Drawings[ba])
								M4.Esp.Drawings[ba] = nil
							end
							if M4.Esp.Billboards[ba] then
								local bb = M4.Esp.Billboards[ba]
								M4.Esp.Billboards[ba] = nil
								_pc(function()
									if bb and bb.Destroy then
										bb:Destroy()
									end
								end)
							end
							if M4.Esp.Highlights[ba] then
								local hl = M4.Esp.Highlights[ba]
								M4.Esp.Highlights[ba] = nil
								_pc(function()
									if hl and hl.Destroy then
										hl:Destroy()
									end
								end)
							end
							if ar[ba] then
								local bc = ar[ba]
								ar[ba] = nil
								_pc(function()
									if bc and bc.Destroy then
										bc:Destroy()
									end
								end)
							end
						end
						function a3.clearAll()
							local ba = {}
							for k in _pr(M4.Esp.Drawings) do
								ba[k] = _T
							end
							for k in _pr(M4.Esp.Billboards) do
								ba[k] = _T
							end
							for k in _pr(M4.Esp.Highlights) do
								ba[k] = _T
							end
							for k in _pr(ar) do
								ba[k] = _T
							end
							for k in _pr(ba) do
								a_(k)
							end
							M4.Esp.CachedTargets = {}
							M4.Esp.CustomTargets = {}
						end
						function a3.addCustomTarget(ba, bc)
							if _tf(ba) ~= "Instance" then
								return nil
							end
							bc = type(bc) == "table" and bc or {}
							local bd = ba.Name
							if type(ba.GetDebugId) == "function" then
								local be, bf = _pc(ba.GetDebugId, ba)
								if be and bf ~= nil then
									bd = _ts(bf)
								end
							end
							local be = "CUSTOM_" .. _ts(bd) .. "_" .. _ts(os.clock())
							for bf, bh in _pr(M4.Esp.CustomTargets) do
								if bh.inst == ba then
									bh.color = bc.color or bh.color
									bh.text = bc.text or bh.text
									bh.category = bc.category or bh.category
									return bf
								end
							end
							M4.Esp.CustomTargets[be] = {
								key = be,
								inst = ba,
								name = bc.text or ba.Name,
								color = bc.color or _cr(255, 220, 80),
								category = bc.category or "Custom",
								gone = _F,
							}
							M4.Esp.DirtyScan = _T
							return be
						end
						function a3.removeCustomTarget(ba)
							if type(ba) == "string" then
								M4.Esp.CustomTargets[ba] = nil
								a_(ba)
								return _T
							end
							if _tf(ba) == "Instance" then
								for k, bc in _pr(M4.Esp.CustomTargets) do
									if bc.inst == ba then
										M4.Esp.CustomTargets[k] = nil
										a_(k)
									end
								end
								return _T
							end
							return _F
						end
						local function ba(bc, bd, be)
							if _tf(bd) ~= "Instance" or not bd.Parent then
								return
							end
							local hl = M4.Esp.Highlights[bc]
							local bf = aO("ESPHighlightAlwaysOnTop", _T)
							if hl and hl.Parent then
								hl.FillColor = be
								hl.OutlineColor = be
								hl.Adornee = bd
								hl.DepthMode = bf and Enum.HighlightDepthMode.AlwaysOnTop
									or Enum.HighlightDepthMode.Occluded
								return
							end
							local bh = _iw("Highlight")
							bh.Name = "_KH_AAC_EXT"
							bh.FillColor = be
							bh.OutlineColor = be
							bh.FillTransparency = 0.65
							bh.OutlineTransparency = 0.15
							bh.DepthMode = bf and Enum.HighlightDepthMode.AlwaysOnTop
								or Enum.HighlightDepthMode.Occluded
							bh.Adornee = bd
							bh.Parent = bd
							M4.Esp.Highlights[bc] = bh
							ar[bc] = bh
						end
						local function bc(bd, be, bf, bh)
							local bi = a2.resolveAdorneePart(be)
							if not bi or not bi.Parent then
								return
							end
							local bb = M4.Esp.Billboards[bd]
							if bb and bb.Parent then
								bb.Adornee = bi
								local bj = bb:FindFirstChild("Tag")
								if bj and bj:IsA("TextLabel") then
									bj.Text = bf
									bj.TextColor3 = bh
								end
								return
							end
							local bj = _iw("BillboardGui")
							bj.Name = "_KH_AAC_BB"
							bj.Adornee = bi
							bj.Size = _uo(180, 38)
							bj.StudsOffset = _vn(0, 3.2, 0)
							bj.AlwaysOnTop = _T
							bj.MaxDistance = _tn(aO("ESPMaxDistance", 1200)) or 1200
							local bk = _iw("TextLabel")
							bk.Name = "Tag"
							bk.Size = _us(1, 1)
							bk.BackgroundTransparency = 1
							bk.Text = bf
							bk.TextColor3 = bh
							bk.TextStrokeTransparency = 0.25
							bk.TextStrokeColor3 = _cn(0, 0, 0)
							bk.Font = Enum.Font.GothamBold
							bk.TextSize = 13
							bk.Parent = bj
							bj.Parent = bi
							M4.Esp.Billboards[bd] = bj
						end
						local function bd()
							local ws = aR()
							if not ws then
								return {}
							end
							local be = {}
							local bf = {}
							local bh = aO("ESPPlayers", _F)
							local bi = aO("ESPAllies", _F)
							local bj = aO("ESPAll", _F)
							local bk = aO("ESPBosses", _F)
							local bl = aO("ESPChests", _F)
							local bm = aO("ESPExits", _F)
							local bn = aO("ESPShowLocal", _F)
							if (bh or bi) and aw then
								for _, bo in _ip(aw:GetPlayers()) do
									if (bo ~= aL or bn) and bo.Character and bo.Character.Parent then
										local bq = a2.isPartyAlly(bo)
										if (bq and bi) or ((not bq) and bh) or (bq and bh) then
											local br = bq and "Ally" or "Player"
											local bs = bq and aO("ESPColorAlly", _cr(95, 240, 145))
												or aO("ESPColorPlayer", _cr(0, 210, 255))
											local bt = "AACPLAYER_" .. _ts(bo.UserId)
											bf[bo.Character] = _T
											_tin(
												be,
												{
													key = bt,
													inst = bo.Character,
													player = bo,
													name = bo.DisplayName ~= "" and bo.DisplayName or bo.Name,
													category = br,
													color = bs,
													useExtHighlight = bq,
												}
											)
										end
									end
								end
							end
							if bj or bk or bi then
								local bo = { "Enemies", "Mobs", "Entities", "Living", "Bosses", "Allies", "Companions" }
								for _, bq in _ip(bo) do
									local br = ws:FindFirstChild(bq)
									if br then
										for bs, bt in _ip(br:GetChildren()) do
											if bt:IsA("Model") and not bf[bt] and not (aL and bt == aL.Character) then
												local bu = bq == "Allies" or bq == "Companions" or a2.isPartyAlly(bt)
												local bw = (not bu) and a2.isBossModel(bt)
												if bu and bi then
													bf[bt] = _T
													_tin(
														be,
														{
															key = "EXT_ALLY_" .. bq .. "_" .. _ts(bs) .. "_" .. bt.Name,
															inst = bt,
															name = bt.Name,
															category = "Ally",
															color = aO("ESPColorAlly", _cr(95, 240, 145)),
															useExtHighlight = _T,
														}
													)
												elseif bw and (bk or bj) then
													bf[bt] = _T
													_tin(
														be,
														{
															key = "EXT_BOSS_" .. bq .. "_" .. _ts(bs) .. "_" .. bt.Name,
															inst = bt,
															name = "[BOSS] " .. bt.Name,
															category = "Boss",
															color = aO("ESPColorBoss", _cr(255, 65, 195)),
															useExtHighlight = bk,
														}
													)
												elseif (not bu) and bj then
													bf[bt] = _T
													_tin(
														be,
														{
															key = "EXT_MOB_" .. bq .. "_" .. _ts(bs) .. "_" .. bt.Name,
															inst = bt,
															name = bt.Name,
															category = "Enemy",
															color = aO("ESPColorEnemy", _cr(255, 95, 85)),
															useExtHighlight = bq ~= "Enemies",
														}
													)
												end
											end
										end
									end
								end
							end
							if bl or bm then
								local bo = {}
								for _, bq in _ip({
									"Chests",
									"Loot",
									"Drops",
									"Treasures",
									"Items",
									"Exits",
									"Portals",
									"Doors",
									"Dungeon",
									"Rooms",
									"Stages",
									"Waypoints",
									"Interactables",
									"Map",
									"Props",
								}) do
									local f = ws:FindFirstChild(bq)
									if f then
										_tin(bo, f)
									end
								end
								if #bo == 0 then
									_tin(bo, ws)
								end
								local bq = 0
								for _, br in _ip(bo) do
									local bs = br == ws and ws:GetChildren() or br:GetDescendants()
									for _, bt in _ip(bs) do
										bq += 1
										if bq > 2500 then
											break
										end
										if not bf[bt] and (bt:IsA("Model") or bt:IsA("BasePart")) then
											if bl and a2.isChestCandidate(bt) then
												bf[bt] = _T
												_tin(
													be,
													{
														key = "EXT_CHEST_" .. bt.Name .. "_" .. _ts(bq),
														inst = bt,
														name = "[Chest] " .. bt.Name,
														category = "Chest",
														color = aO("ESPColorChest", _cr(255, 210, 70)),
														useExtHighlight = _T,
													}
												)
											elseif bm and a2.isExitCandidate(bt) then
												bf[bt] = _T
												_tin(
													be,
													{
														key = "EXT_EXIT_" .. bt.Name .. "_" .. _ts(bq),
														inst = bt,
														name = "[Exit/Portal] " .. bt.Name,
														category = "Exit",
														color = aO("ESPColorExit", _cr(130, 190, 255)),
														useExtHighlight = _T,
													}
												)
											end
										end
									end
								end
							end
							for bo, bq in _pr(M4.Esp.CustomTargets) do
								if bq.inst and bq.inst.Parent and not bq.gone then
									_tin(
										be,
										{
											key = bo,
											inst = bq.inst,
											name = bq.name,
											category = bq.category or "Custom",
											color = bq.color or _cr(255, 220, 80),
											useExtHighlight = _T,
										}
									)
								else
									bq.gone = _T
									M4.Esp.CustomTargets[bo] = nil
								end
							end
							return be
						end
						function a3.refreshTargets()
							local be = aO("ESPPlayers", _F)
								or aO("ESPAll", _F)
								or aO("ESPAllies", _F)
								or aO("ESPBosses", _F)
								or aO("ESPChests", _F)
								or aO("ESPExits", _F)
								or next(M4.Esp.CustomTargets) ~= nil
							if not be then
								if
									#M4.Esp.CachedTargets > 0
									or next(M4.Esp.Drawings) ~= nil
									or next(M4.Esp.Billboards) ~= nil
									or next(M4.Esp.Highlights) ~= nil
								then
									a3.clearAll()
								end
								return
							end
							local bf = bd()
							local bh = {}
							local bi = aO("ESPBillboard", _F)
							local bj = a2.getRoot()
							local bk = bj and bj.Position or nil
							for _, bl in _ip(bf) do
								bh[bl.key] = _T
								if bl.useExtHighlight then
									ba(bl.key, bl.inst, bl.color)
								end
								if bi then
									local bm = bl.name
									if aO("ESPDistance", _T) and bk then
										local bn = a2.resolvePosition(bl.inst)
										if bn then
											bm = bm .. _sf(" [%dm]", _mf((bn - bk).Magnitude))
										end
									end
									if aO("ESPHealthBars", _T) then
										local hp, bn = a2.getHealthInfo(bl.inst)
										if hp and bn then
											bm = bm .. _sf(" (%d/%d)", _mf(hp), _mf(bn))
										end
									end
									bc(bl.key, bl.inst, bm, bl.color)
								elseif M4.Esp.Billboards[bl.key] then
									local bb = M4.Esp.Billboards[bl.key]
									M4.Esp.Billboards[bl.key] = nil
									_pc(function()
										if bb and bb.Destroy then
											bb:Destroy()
										end
									end)
								end
							end
							for k in _pr(M4.Esp.Highlights) do
								if not bh[k] then
									a_(k)
								end
							end
							for k in _pr(M4.Esp.Billboards) do
								if not bh[k] then
									a_(k)
								end
							end
							for k in _pr(M4.Esp.Drawings) do
								if not bh[k] then
									a_(k)
								end
							end
							M4.Esp.CachedTargets = bf
						end
						function a3.renderStep()
							local be = M4.Esp.CachedTargets
							if not be or #be == 0 then
								return
							end
							local bf = aS()
							if not bf then
								return
							end
							local bh = aO("ESPBoxes", _F)
							local bi = aO("ESPTracers", _F)
							local bj = aO("ESPDistance", _T)
							local bk = aO("ESPHealthBars", _T)
							local bl = (bh or bi or bj or bk) and a4()
							if not bl then
								for _, bm in _pr(M4.Esp.Drawings) do
									a9(bm)
								end
								return
							end
							local bm = _tn(aO("ESPMaxDistance", 1200)) or 1200
							local vp = bf.ViewportSize
							local bn = _v2(vp.X * 0.5, vp.Y - 12)
							local bo = a2.getRoot()
							local bq = bo and bo.Position or bf.CFrame.Position
							for _, br in _ip(be) do
								local bs = a8(br.key)
								if bs then
									if not br.inst or not br.inst.Parent then
										a9(bs)
									else
										local b = a3.calculateBox(br.inst, bf)
										local bt = b and b.worldPos and (b.worldPos - bq).Magnitude
											or (b and b.distance or math.huge)
										if not b or bt > bm then
											a9(bs)
										else
											if bh and bs.boxOutline and bs.boxMain then
												bs.boxOutline.Position = _v2(b.x, b.y)
												bs.boxOutline.Size = _v2(b.w, b.h)
												bs.boxOutline.Visible = _T
												bs.boxMain.Position = _v2(b.x, b.y)
												bs.boxMain.Size = _v2(b.w, b.h)
												bs.boxMain.Color = br.color
												bs.boxMain.Visible = _T
											else
												if bs.boxOutline then
													bs.boxOutline.Visible = _F
												end
												if bs.boxMain then
													bs.boxMain.Visible = _F
												end
											end
											if bi and bs.tracer then
												bs.tracer.From = bn
												bs.tracer.To = _v2(b.cx, b.y + b.h)
												bs.tracer.Color = br.color
												bs.tracer.Visible = _T
											elseif bs.tracer then
												bs.tracer.Visible = _F
											end
											local hp, bu = a2.getHealthInfo(br.inst)
											if bk and hp and bu and bu > 0 and bs.hpBg and bs.hpFill then
												local bw = _mc(hp / bu, 0, 1)
												local bx = b.x - 5
												local by = b.y + b.h
												local bz = b.y
												bs.hpBg.From = _v2(bx, by)
												bs.hpBg.To = _v2(bx, bz)
												bs.hpBg.Visible = _T
												bs.hpFill.From = _v2(bx, by)
												bs.hpFill.To = _v2(bx, by - (b.h * bw))
												bs.hpFill.Color = _cr(_mf(255 * (1 - bw)), _mf(255 * bw), 70)
												bs.hpFill.Visible = _T
											else
												if bs.hpBg then
													bs.hpBg.Visible = _F
												end
												if bs.hpFill then
													bs.hpFill.Visible = _F
												end
											end
											if bs.label then
												local bw = br.name
												if bj then
													bw = bw .. _sf(" [%dm]", _mf(bt))
												end
												if hp and bu and bu > 0 then
													bw = bw .. _sf(" | %d/%d", _mf(hp), _mf(bu))
												end
												bs.label.Text = bw
												bs.label.Position = _v2(b.cx, b.y - 16)
												bs.label.Color = br.color
												bs.label.Visible = _T
											end
										end
									end
								end
							end
						end
						function a3.listActiveNames()
							local be = {}
							for _, bf in _ip(M4.Esp.CachedTargets) do
								if bf and bf.inst and bf.inst.Parent then
									_tin(be, _ts(bf.name))
								end
							end
							table.sort(be)
							return be
						end
						aX("Mod04_EspScan", function(dt)
							M4.StepAcc.Scan08 = M4.StepAcc.Scan08 + (dt or 0.016)
							if M4.Esp.DirtyScan or M4.StepAcc.Scan08 >= 0.75 then
								M4.StepAcc.Scan08 = 0
								M4.Esp.DirtyScan = _F
								a3.refreshTargets()
							end
						end)
						aY("Mod04_EspRender", function()
							a3.renderStep()
						end)
						local ws = aR()
						if ws then
							a0(ws.DescendantAdded:Connect(function(be)
								if be:IsA("Model") or be:IsA("ProximityPrompt") then
									M4.Esp.DirtyScan = _T
								end
							end))
							a0(ws.DescendantRemoving:Connect(function(be)
								if be:IsA("Model") then
									M4.Esp.DirtyScan = _T
								end
							end))
						end
						aZ(function()
							a3.clearAll()
						end)
					end
					local a4 = {}
					do
						local function a5()
							for a6, a7 in _pr(M4.Move.NoclipSaved) do
								if a6 and _tf(a6) == "Instance" and a6.Parent and a6:IsA("BasePart") then
									_pc(function()
										a6.CanCollide = a7
									end)
								end
							end
							table.clear(M4.Move.NoclipSaved)
						end
						local function a6()
							if M4.Move.FlyVel then
								_pc(function()
									M4.Move.FlyVel:Destroy()
								end)
								M4.Move.FlyVel = nil
							end
							if M4.Move.FlyGyro then
								_pc(function()
									M4.Move.FlyGyro:Destroy()
								end)
								M4.Move.FlyGyro = nil
							end
							if M4.Move.FlyActive then
								M4.Move.FlyActive = _F
								local a7 = a2.getHum()
								if a7 then
									_pc(function()
										a7.PlatformStand = _F
									end)
								end
							end
						end
						function a4.teleportTo(a7, a8)
							local a9 = a2.getRoot()
							local a_ = a2.resolvePosition(a7)
							if not a9 or not a_ then
								return _F
							end
							if aL and type(aL.RequestStreamAroundAsync) == "function" then
								_pc(aL.RequestStreamAroundAsync, aL, a_)
							end
							local ba = _tf(a8) == "Vector3" and a8 or _vn(0, 3, 0)
							local bc = a9.CFrame.Rotation
							a9.CFrame = _cf(a_ + ba) * bc
							a9.AssemblyLinearVelocity = _V3.zero
							a9.AssemblyAngularVelocity = _V3.zero
							return _T
						end
						function a4.glideTo(a7, a8)
							local a9 = a2.getRoot()
							local a_ = a2.resolvePosition(a7)
							if not a9 or not a_ then
								return _F
							end
							M4.Move.GlideToken = M4.Move.GlideToken + 1
							local ba = M4.Move.GlideToken
							M4.Move.GlideActive = _T
							local bc = _mc(_tn(a8) or _tn(aO("GlideSpeed", 95)) or 95, 10, 500)
							_tks(function()
								while
									M4.Move.GlideActive
									and M4.Move.GlideToken == ba
									and not S.Unloaded
									and not (am and am.Unloaded)
								do
									local bd = a2.getRoot()
									local be = a2.resolvePosition(a7) or a_
									if not bd then
										break
									end
									local bf = be + _vn(0, 3, 0) - bd.Position
									local bh = bf.Magnitude
									if bh <= 3.5 then
										bd.CFrame = _cf(be + _vn(0, 3, 0)) * bd.CFrame.Rotation
										bd.AssemblyLinearVelocity = _V3.zero
										break
									end
									local dt = ay and ay.Heartbeat:Wait() or _tkw(0.016)
									local bi = _mn(bh, bc * _mc(dt or 0.016, 0.005, 0.1))
									local bj = bd.Position + bf.Unit * bi
									bd.CFrame = bd.CFrame:Lerp(_cf(bj) * bd.CFrame.Rotation, _mn((dt or 0.016) * 14, 1))
									bd.AssemblyLinearVelocity = _V3.zero
								end
								if M4.Move.GlideToken == ba then
									M4.Move.GlideActive = _F
								end
							end)
							return _T
						end
						function a4.cancelGlide()
							M4.Move.GlideToken = M4.Move.GlideToken + 1
							M4.Move.GlideActive = _F
						end
						function a4.findNearestTarget(a7)
							local a8 = a2.getRoot()
							if not a8 then
								return nil
							end
							local ws = aR()
							if not ws then
								return nil
							end
							local a9, a_ = nil, math.huge
							local ba = a8.Position
							if a7 == "Enemy" or a7 == "Boss" then
								for _, bc in _ip({ "Enemies", "Mobs", "Entities", "Living", "Bosses" }) do
									local f = ws:FindFirstChild(bc)
									if f then
										for _, m in _ip(f:GetChildren()) do
											if m:IsA("Model") then
												local hp = a2.getHealthInfo(m)
												if hp == nil or hp > 0 then
													local bd = (a7 == "Enemy") or a2.isBossModel(m)
													if bd then
														local p = a2.resolvePosition(m)
														if p then
															local d = (p - ba).Magnitude
															if d < a_ then
																a9, a_ = m, d
															end
														end
													end
												end
											end
										end
									end
								end
							elseif a7 == "Chest" or a7 == "Exit" then
								local bc = a7 == "Chest"
										and { "Chests", "Loot", "Drops", "Treasures", "Items", "Interactables", "Map", "Props" }
									or {
										"Exits",
										"Portals",
										"Doors",
										"Dungeon",
										"Rooms",
										"Stages",
										"Waypoints",
										"Interactables",
										"Map",
									}
								local bd = {}
								for _, fn in _ip(bc) do
									local f = ws:FindFirstChild(fn)
									if f then
										_tin(bd, f)
									end
								end
								if #bd == 0 then
									_tin(bd, ws)
								end
								for _, c in _ip(bd) do
									local be = c == ws and ws:GetChildren() or c:GetDescendants()
									for _, bf in _ip(be) do
										local bh = (a7 == "Chest" and a2.isChestCandidate(bf))
											or (a7 == "Exit" and a2.isExitCandidate(bf))
										if bh then
											local p = a2.resolvePosition(bf)
											if p then
												local d = (p - ba).Magnitude
												if d < a_ then
													a9, a_ = bf, d
												end
											end
										end
									end
								end
							end
							return a9, a_
						end
						function a4.teleportToPlayer(a7, a8)
							local a9 = aW(_ts(a7 or aO("TargetPlayer", "")))
							if a9 == "" or a9 == "None" then
								aP("Teleport", "Pick a player first.", 2, "Error")
								return _F
							end
							local a_ = a2.findPlayerByQuery(a9)
							if not a_ or not a_.Character then
								aP("Teleport", "Player not found or has no character.", 2, "Error")
								return _F
							end
							local ba = a2.getRoot(a_.Character)
							if not ba then
								return _F
							end
							local bc = aO("PlayerTPMode", "Behind")
							local bd = ba.CFrame
							if bc == "Behind" then
								bd = ba.CFrame * _cf(0, 1, 4)
							elseif bc == "Above" then
								bd = ba.CFrame * _cf(0, 8, 0)
							elseif bc == "Front" then
								bd = ba.CFrame * _cf(0, 1, -4)
							end
							if a8 then
								return a4.glideTo(bd.Position)
							end
							return a4.teleportTo(bd.Position, _V3.zero)
						end
						function a4.setSpectate(a7)
							local a8 = aS()
							if not a8 then
								return
							end
							if not a7 then
								if M4.Move.Spectating then
									M4.Move.Spectating = _F
									local a9 = a2.getHum()
									a8.CameraSubject = a9 or M4.Move.SavedCameraSubject
									M4.Move.SavedCameraSubject = nil
								end
								return
							end
							local a9 = aW(_ts(aO("TargetPlayer", "")))
							local a_ = a2.findPlayerByQuery(a9)
							if not a_ or not a_.Character then
								aP("Spectate", "Pick a valid player first.", 2, "Error")
								return
							end
							local ba = a2.getHum(a_.Character)
							if not ba then
								return
							end
							if not M4.Move.Spectating then
								M4.Move.SavedCameraSubject = a8.CameraSubject
							end
							M4.Move.Spectating = _T
							a8.CameraSubject = ba
						end
						if aD and aD.JumpRequest then
							a0(aD.JumpRequest:Connect(function()
								if S.Unloaded or not aO("InfiniteJump", _F) then
									return
								end
								local a7 = a2.getHum()
								if a7 then
									_pc(function()
										a7:ChangeState(Enum.HumanoidStateType.Jumping)
									end)
								end
							end))
						end
						if aD and aD.InputBegan then
							a0(aD.InputBegan:Connect(function(a7, a8)
								if a8 or S.Unloaded or not aO("ClickTeleport", _F) then
									return
								end
								if a7.UserInputType ~= Enum.UserInputType.MouseButton1 then
									return
								end
								local a9 = aD:IsKeyDown(Enum.KeyCode.LeftControl)
									or aD:IsKeyDown(Enum.KeyCode.RightControl)
								if not a9 then
									return
								end
								local a_ = aS()
								local ws = aR()
								local ba = a2.getRoot()
								if not a_ or not ws or not ba then
									return
								end
								local bc = aD:GetMouseLocation()
								local bd = a_:ViewportPointToRay(bc.X, bc.Y)
								local be = _RP.new()
								be.FilterType = Enum.RaycastFilterType.Exclude
								local bf = a2.getChar()
								be.FilterDescendantsInstances = bf and { bf } or {}
								local bh = ws:Raycast(bd.Origin, bd.Direction * 1500, be)
								if bh and bh.Position then
									a4.teleportTo(bh.Position, _vn(0, 3, 0))
								end
							end))
						end
						aX("Mod04_Movement", function(dt)
							local a7 = a2.getChar()
							local a8 = a2.getHum(a7)
							local a9 = a2.getRoot(a7)
							if not a7 or not a8 or not a9 then
								a6()
								return
							end
							if a8.FloorMaterial ~= Enum.Material.Air and a9.Position.Y > -200 then
								M4.Move.LastSafeCFrame = a9.CFrame
							end
							if aO("WalkSpeedLock", _F) or aO("WalkSpeedToggle", _F) then
								local a_ = _tn(aO("WalkSpeed", 24)) or 24
								if a8.WalkSpeed ~= a_ then
									a8.WalkSpeed = a_
								end
							end
							if aO("CFrameSpeedEnabled", _F) and not aO("FlyEnabled", _F) then
								local a_ = a8.MoveDirection
								if a_.Magnitude > 0.05 then
									local ba = _tn(aO("CFrameSpeed", 32)) or 32
									local bc = _mc(dt or 0.016, 0.001, 0.08)
									a9.CFrame = a9.CFrame + (a_.Unit * ba * bc)
								end
							end
							if aO("JumpPowerEnabled", _F) then
								if M4.Move.SavedJumpPower == nil then
									M4.Move.SavedJumpPower = a8.JumpPower
									M4.Move.SavedJumpHeight = a8.JumpHeight
									M4.Move.SavedUseJumpPower = a8.UseJumpPower
								end
								local jp = _tn(aO("JumpPower", 75)) or 75
								a8.UseJumpPower = _T
								if a8.JumpPower ~= jp then
									a8.JumpPower = jp
								end
								M4.Move.JumpResetApplied = _F
							elseif not M4.Move.JumpResetApplied and M4.Move.SavedJumpPower ~= nil then
								M4.Move.JumpResetApplied = _T
								a8.UseJumpPower = M4.Move.SavedUseJumpPower ~= _F
								a8.JumpPower = M4.Move.SavedJumpPower or 50
								if M4.Move.SavedJumpHeight then
									a8.JumpHeight = M4.Move.SavedJumpHeight
								end
							end
							if aO("FlyEnabled", _F) then
								local a_ = aS()
								if a_ then
									if not M4.Move.FlyVel or M4.Move.FlyVel.Parent ~= a9 then
										a6()
										local bv = _iw("BodyVelocity")
										bv.Name = "_KH_AAC_FlyVel"
										bv.MaxForce = _vn(9e9, 9e9, 9e9)
										bv.Velocity = _V3.zero
										bv.Parent = a9
										M4.Move.FlyVel = bv
										local bg = _iw("BodyGyro")
										bg.Name = "_KH_AAC_FlyGyro"
										bg.MaxTorque = _vn(9e9, 9e9, 9e9)
										bg.P = 9e4
										bg.CFrame = a_.CFrame
										bg.Parent = a9
										M4.Move.FlyGyro = bg
										M4.Move.FlyActive = _T
									end
									a8.PlatformStand = _T
									local ba = _V3.zero
									if aD then
										if aD:IsKeyDown(Enum.KeyCode.W) then
											ba = ba + a_.CFrame.LookVector
										end
										if aD:IsKeyDown(Enum.KeyCode.S) then
											ba = ba - a_.CFrame.LookVector
										end
										if aD:IsKeyDown(Enum.KeyCode.D) then
											ba = ba + a_.CFrame.RightVector
										end
										if aD:IsKeyDown(Enum.KeyCode.A) then
											ba = ba - a_.CFrame.RightVector
										end
										if aD:IsKeyDown(Enum.KeyCode.Space) or aD:IsKeyDown(Enum.KeyCode.E) then
											ba = ba + _vn(0, 1, 0)
										end
										if aD:IsKeyDown(Enum.KeyCode.LeftControl) or aD:IsKeyDown(Enum.KeyCode.Q) then
											ba = ba - _vn(0, 1, 0)
										end
									end
									local bc = _tn(aO("FlySpeed", 60)) or 60
									if aD and aD:IsKeyDown(Enum.KeyCode.LeftShift) then
										bc = bc * 1.6
									end
									if ba.Magnitude > 0.01 then
										M4.Move.FlyVel.Velocity = ba.Unit * bc
									else
										M4.Move.FlyVel.Velocity = _V3.zero
									end
									M4.Move.FlyGyro.CFrame = a_.CFrame
								end
							else
								a6()
							end
							if aO("NoclipEnabled", _F) or aO("FlyEnabled", _F) or M4.Move.GlideActive then
								for _, a_ in _ip(a7:GetDescendants()) do
									if a_:IsA("BasePart") then
										if M4.Move.NoclipSaved[a_] == nil then
											M4.Move.NoclipSaved[a_] = a_.CanCollide
										end
										if a_.CanCollide then
											a_.CanCollide = _F
										end
									end
								end
							elseif next(M4.Move.NoclipSaved) ~= nil then
								a5()
							end
							if aO("FreezeCharacter", _F) then
								if not a9.Anchored then
									a9.Anchored = _T
								end
							elseif a9.Anchored and not M4.Move.GlideActive then
								a9.Anchored = _F
							end
							if aO("SitCharacter", _F) then
								if not a8.Sit then
									a8.Sit = _T
								end
							end
							if aO("SpinCharacter", _F) then
								local a_ = _tn(aO("SpinSpeed", 12)) or 12
								M4.Move.SpinAngle = (M4.Move.SpinAngle + a_ * (dt or 0.016)) % (math.pi * 2)
								a9.CFrame = _cf(a9.Position) * _ca(0, M4.Move.SpinAngle, 0)
							end
							if aO("NoFallDamage", _F) then
								local a_ = a9.AssemblyLinearVelocity
								if a_.Y < -55 and a8:GetState() == Enum.HumanoidStateType.Freefall then
									a9.AssemblyLinearVelocity = _vn(a_.X, -35, a_.Z)
								end
								local ws = aR()
								local ba = ws and ws.FallenPartsDestroyHeight or -500
								if a9.Position.Y < ba + 25 and M4.Move.LastSafeCFrame then
									a9.CFrame = M4.Move.LastSafeCFrame + _vn(0, 4, 0)
									a9.AssemblyLinearVelocity = _V3.zero
								end
							end
							if aO("SpectateTarget", _F) and M4.Move.Spectating then
								local a_ = aS()
								if a_ and (not a_.CameraSubject or not a_.CameraSubject.Parent) then
									a4.setSpectate(_T)
								end
							end
						end)
						aZ(function()
							a4.cancelGlide()
							a6()
							a5()
							a4.setSpectate(_F)
							local a7 = a2.getChar()
							local a8 = a2.getHum(a7)
							local a9 = a2.getRoot(a7)
							if a9 then
								_pc(function()
									a9.Anchored = _F
								end)
							end
							if a8 then
								_pc(function()
									a8.WalkSpeed = 16
									a8.Sit = _F
									a8.PlatformStand = _F
									if M4.Move.SavedJumpPower ~= nil then
										a8.UseJumpPower = M4.Move.SavedUseJumpPower ~= _F
										a8.JumpPower = M4.Move.SavedJumpPower
									else
										a8.JumpPower = 50
									end
								end)
							end
						end)
					end
					local a5 = {}
					do
						local function a6()
							if M4.Visuals.LightingSaved or not aC then
								return
							end
							M4.Visuals.LightingSaved = {
								Brightness = aC.Brightness,
								ClockTime = aC.ClockTime,
								FogEnd = aC.FogEnd,
								FogStart = aC.FogStart,
								GlobalShadows = aC.GlobalShadows,
								Ambient = aC.Ambient,
								OutdoorAmbient = aC.OutdoorAmbient,
								ColorShift_Top = aC.ColorShift_Top,
								ColorShift_Bottom = aC.ColorShift_Bottom,
								ExposureCompensation = aC.ExposureCompensation,
							}
							for _, a7 in _ip(aC:GetDescendants()) do
								if a7:IsA("Atmosphere") then
									M4.Visuals.AtmosphereSaved[a7] =
										{ Density = a7.Density, Offset = a7.Offset, Glare = a7.Glare, Haze = a7.Haze }
								elseif
									a7:IsA("BlurEffect")
									or a7:IsA("DepthOfFieldEffect")
									or a7:IsA("SunRaysEffect")
									or a7:IsA("BloomEffect")
								then
									M4.Visuals.EffectsSaved[a7] = a7.Enabled
								end
							end
						end
						function a5.restoreLighting()
							if not aC or not M4.Visuals.LightingSaved then
								return
							end
							local s = M4.Visuals.LightingSaved
							_pc(function()
								aC.Brightness = s.Brightness
								aC.ClockTime = s.ClockTime
								aC.FogEnd = s.FogEnd
								aC.FogStart = s.FogStart
								aC.GlobalShadows = s.GlobalShadows
								aC.Ambient = s.Ambient
								aC.OutdoorAmbient = s.OutdoorAmbient
								aC.ColorShift_Top = s.ColorShift_Top
								aC.ColorShift_Bottom = s.ColorShift_Bottom
								aC.ExposureCompensation = s.ExposureCompensation
							end)
							for a7, a8 in _pr(M4.Visuals.AtmosphereSaved) do
								if a7 and a7.Parent then
									_pc(function()
										a7.Density = a8.Density
										a7.Offset = a8.Offset
										a7.Glare = a8.Glare
										a7.Haze = a8.Haze
									end)
								end
							end
							for a7, a8 in _pr(M4.Visuals.EffectsSaved) do
								if a7 and a7.Parent then
									_pc(function()
										a7.Enabled = a8
									end)
								end
							end
						end
						function a5.applyLightingStep()
							if not aC then
								return
							end
							local fb = aO("Fullbright", _F)
							local nf = aO("NoFog", _F)
							local ft = aO("ForceTime", _F)
							if not fb and not nf and not ft then
								if M4.Visuals.LightingSaved then
									a5.restoreLighting()
									M4.Visuals.LightingSaved = nil
									table.clear(M4.Visuals.AtmosphereSaved)
									table.clear(M4.Visuals.EffectsSaved)
								end
								return
							end
							a6()
							if fb then
								aC.Brightness = 2
								aC.GlobalShadows = _F
								aC.Ambient = _cr(178, 178, 178)
								aC.OutdoorAmbient = _cr(178, 178, 178)
								aC.ColorShift_Top = _cn(0, 0, 0)
								aC.ColorShift_Bottom = _cn(0, 0, 0)
								aC.ExposureCompensation = 0.25
								if not ft then
									aC.ClockTime = 14
								end
							end
							if nf or fb then
								aC.FogEnd = 100000
								aC.FogStart = 100000
								for a7 in _pr(M4.Visuals.AtmosphereSaved) do
									if a7 and a7.Parent then
										a7.Density = 0
										a7.Haze = 0
										a7.Glare = 0
									end
								end
								for a7 in _pr(M4.Visuals.EffectsSaved) do
									if a7 and a7.Parent and (a7:IsA("BlurEffect") or a7:IsA("DepthOfFieldEffect")) then
										a7.Enabled = _F
									end
								end
							end
							if ft then
								aC.ClockTime = _tn(aO("ForceHour", 14)) or 14
							end
						end
						function a5.restoreFPSBoost()
							for a7, a8 in _pr(M4.Visuals.ParticleSaved) do
								if a7 and a7.Parent then
									_pc(function()
										a7.Enabled = a8
									end)
								end
							end
							table.clear(M4.Visuals.ParticleSaved)
							for a7, a8 in _pr(M4.Visuals.PartSaved) do
								if a7 and a7.Parent then
									_pc(function()
										a7.CastShadow = a8.CastShadow
										if a8.Material then
											a7.Material = a8.Material
										end
										if a8.Reflectance ~= nil then
											a7.Reflectance = a8.Reflectance
										end
									end)
								end
							end
							table.clear(M4.Visuals.PartSaved)
						end
						function a5.applyFPSBoost(a7)
							local ws = aR()
							if not ws then
								return
							end
							if aC then
								a6()
								aC.GlobalShadows = _F
							end
							local a8 = ws:FindFirstChildOfClass("Terrain")
							if a8 then
								_pc(function()
									a8.WaterWaveSize = 0
									a8.WaterWaveSpeed = 0
									a8.WaterReflectance = 0
									a8.WaterTransparency = 0
								end)
							end
							local a9 = a2.getChar()
							for _, a_ in _ip(ws:GetDescendants()) do
								if not (a9 and a_:IsDescendantOf(a9)) then
									if
										a_:IsA("ParticleEmitter")
										or a_:IsA("Trail")
										or a_:IsA("Beam")
										or a_:IsA("Smoke")
										or a_:IsA("Fire")
										or a_:IsA("Sparkles")
									then
										if M4.Visuals.ParticleSaved[a_] == nil then
											M4.Visuals.ParticleSaved[a_] = a_.Enabled
										end
										a_.Enabled = _F
									elseif a7 and a_:IsA("BasePart") then
										if M4.Visuals.PartSaved[a_] == nil then
											M4.Visuals.PartSaved[a_] = {
												CastShadow = a_.CastShadow,
												Material = a_.Material,
												Reflectance = a_.Reflectance,
											}
										end
										a_.CastShadow = _F
										a_.Material = Enum.Material.SmoothPlastic
										a_.Reflectance = 0
									end
								end
							end
						end
						function a5.applyFPSCap(a7, a8)
							if type(setfpscap) == "function" then
								_pc(setfpscap, a7 and (_tn(a8) or 60) or 240)
							end
						end
						function a5.set3DRendering(a7)
							if not ay or type(ay.Set3dRenderingEnabled) ~= "function" then
								return
							end
							M4.Visuals.RenderingDisabled = a7 == _T
							_pc(ay.Set3dRenderingEnabled, ay, not M4.Visuals.RenderingDisabled)
						end
						function a5.applyHidePlayers(a7)
							if not aw then
								return
							end
							if not a7 then
								for a8, a9 in _pr(M4.Visuals.HiddenPlayers) do
									if a8 and a8.Parent then
										_pc(function()
											a8.LocalTransparencyModifier = a9
										end)
									end
								end
								table.clear(M4.Visuals.HiddenPlayers)
								return
							end
							for _, a8 in _ip(aw:GetPlayers()) do
								if a8 ~= aL and a8.Character then
									for _, a9 in _ip(a8.Character:GetDescendants()) do
										if a9:IsA("BasePart") or a9:IsA("Decal") then
											if M4.Visuals.HiddenPlayers[a9] == nil then
												M4.Visuals.HiddenPlayers[a9] = a9.LocalTransparencyModifier
											end
											a9.LocalTransparencyModifier = 1
										end
									end
								end
							end
						end
						function a5.applyCameraStep()
							local a7 = aS()
							if a7 then
								if aO("CustomFOV", _F) then
									if M4.Visuals.SavedFOV == nil then
										M4.Visuals.SavedFOV = a7.FieldOfView
									end
									local a8 = _tn(aO("CameraFOV", 85)) or 85
									if a7.FieldOfView ~= a8 then
										a7.FieldOfView = a8
									end
								elseif M4.Visuals.SavedFOV ~= nil then
									a7.FieldOfView = M4.Visuals.SavedFOV
									M4.Visuals.SavedFOV = nil
								end
							end
							if aL then
								if aO("UnlockMaxZoom", _F) then
									if M4.Visuals.SavedMaxZoom == nil then
										M4.Visuals.SavedMaxZoom = aL.CameraMaxZoomDistance
									end
									if aL.CameraMaxZoomDistance < 400 then
										aL.CameraMaxZoomDistance = 1000
									end
								elseif M4.Visuals.SavedMaxZoom ~= nil then
									aL.CameraMaxZoomDistance = M4.Visuals.SavedMaxZoom
									M4.Visuals.SavedMaxZoom = nil
								end
							end
						end
						aX("Mod04_Visuals", function()
							a5.applyLightingStep()
							a5.applyCameraStep()
							if aO("HideOtherPlayers", _F) then
								a5.applyHidePlayers(_T)
							end
							if aO("FPSBoost", _F) or aO("UltraPotato", _F) then
								local a7 = os.clock()
								if a7 - M4.Visuals.LastPotatoScan >= 3.0 then
									M4.Visuals.LastPotatoScan = a7
									a5.applyFPSBoost(aO("UltraPotato", _F))
								end
							end
						end)
						aZ(function()
							a5.restoreLighting()
							a5.restoreFPSBoost()
							a5.applyHidePlayers(_F)
							if M4.Visuals.RenderingDisabled then
								a5.set3DRendering(_F)
							end
							local a7 = aS()
							if a7 and M4.Visuals.SavedFOV ~= nil then
								_pc(function()
									a7.FieldOfView = M4.Visuals.SavedFOV
								end)
							end
							if aL and M4.Visuals.SavedMaxZoom ~= nil then
								_pc(function()
									aL.CameraMaxZoomDistance = M4.Visuals.SavedMaxZoom
								end)
							end
						end)
					end
					local a6 = {}
					do
						local function a7()
							if type(request) == "function" then
								return request
							end
							if type(http_request) == "function" then
								return http_request
							end
							if type(syn) == "table" and type(syn.request) == "function" then
								return syn.request
							end
							if type(http) == "table" and type(http.request) == "function" then
								return http.request
							end
							return nil
						end
						function a6.getRequestFn()
							return a7()
						end
						local function a8()
							local a9 = os.clock()
							if a9 < M4.Webhook.RateReadyAt then
								return _F
							end
							local a_ = M4.Webhook.RateUsed
							for i = #a_, 1, -1 do
								if a9 - a_[i] >= 62 then
									_trm(a_, i)
								end
							end
							if #a_ >= M4.Webhook.PerMinute then
								return _F
							end
							_tin(a_, a9)
							return _T
						end
						function a6.isValidWebhookUrl(a9)
							local u = aW(_ts(a9 or ""))
							if u == "" then
								return _F
							end
							return _smt(u, "^https?://[%w%.%-_]+/.+") ~= nil
						end
						function a6.sendWebhook(a9, a_, ba, bc, bd, be)
							if not be and not aO("WebhookEnabled", _F) then
								return _F, "Webhook disabled"
							end
							local bf = aW(_ts(aO("WebhookUrl", "")))
							if not a6.isValidWebhookUrl(bf) then
								return _F, "Invalid webhook URL"
							end
							local bh = a7()
							if not bh then
								return _F, "Executor has no HTTP request support"
							end
							if not aA then
								return _F, "HttpService unavailable"
							end
							local bi = _tn(aO("WebhookIntervalSeconds", 5)) or 5
							local bj = os.clock()
							if not be and (bj - M4.Webhook.LastSentAt) < bi then
								return _F, "Cooldown active"
							end
							if not a8() then
								return _F, "Rate limit reached"
							end
							M4.Webhook.LastSentAt = bj
							local bk = aW(_ts(aO("WebhookMention", "")))
							local bl = aW(_ts(aO("WebhookUsername", "Katalyst · AAC")))
							if bl == "" then
								bl = "Katalyst · AAC"
							end
							local bm = {
								{
									name = "Player",
									value = aL and (aL.Name .. " (" .. _ts(aL.UserId) .. ")") or "Unknown",
									inline = _T,
								},
								{
									name = "Place / Job",
									value = _ts(game.PlaceId) .. " / `" .. _ssb(_ts(game.JobId), 1, 12) .. "...`",
									inline = _T,
								},
								{ name = "Event", value = _ts(a9 or "Update"), inline = _T },
							}
							if type(bd) == "table" then
								for _, f in _ip(bd) do
									if type(f) == "table" and f.name and f.value then
										_tin(bm, { name = _ts(f.name), value = _ts(f.value), inline = f.inline == _T })
									end
								end
							end
							local bn = {
								username = bl,
								content = bk ~= "" and bk or nil,
								embeds = {
									{
										title = _ts(a_ or "An Average Campaign"),
										description = _ts(ba or ""),
										color = _tn(bc) or 3447003,
										fields = bm,
										footer = { text = "Katalyst · " .. _ts(at) },
										timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"),
									},
								},
							}
							local bo, bq = _pc(aA.JSONEncode, aA, bn)
							if not bo or type(bq) ~= "string" then
								return _F, "JSON encode failed"
							end
							_tks(function()
								local br, bs = _pc(
									bh,
									{ Url = bf, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = bq }
								)
								if br and type(bs) == "table" and bs.StatusCode == 429 then
									M4.Webhook.RateReadyAt = os.clock() + 15
								end
							end)
							return _T
						end
						function a6.pulseAntiAFK()
							M4.Protect.LastIdlePulse = os.clock()
							if aB then
								_pc(function()
									aB:CaptureController()
									aB:ClickButton2(_v2(0, 0))
								end)
							end
							if aJ then
								_pc(function()
									aJ:SendMouseMoveEvent(1, 1, game)
								end)
							end
						end
						function a6.installIdleHooks()
							if not aL or not aL.Idled then
								return
							end
							if type(getconnections) == "function" then
								_pc(function()
									for _, a9 in _ip(getconnections(aL.Idled)) do
										if a9 and type(a9.Disable) == "function" then
											a9:Disable()
										end
									end
								end)
							end
							a0(
								aL.Idled:Connect(function()
									M4.Protect.LastIdledEvent = os.clock()
									if aO("IdleKeepAlive", _F) or aO("AntiAFK", _F) then
										a6.pulseAntiAFK()
									end
								end),
								"Mod04_Idled"
							)
						end
						function a6.installAntiKick()
							if M4.Protect.AntiKickInstalled then
								return _T
							end
							if type(getconnections) == "function" and aL then
								_pc(function()
									for _, a9 in _ip(getconnections(aL.Kick)) do
										if a9 and type(a9.Disable) == "function" then
											a9:Disable()
										end
									end
								end)
							end
							if type(hookmetamethod) ~= "function" or type(getnamecallmethod) ~= "function" then
								return _F
							end
							local a9 = _pc(function()
								local a_
								local ba = type(newcclosure) == "function" and newcclosure
									or function(fn)
										return fn
									end
								a_ = hookmetamethod(
									game,
									"__namecall",
									ba(function(self, ...)
										if aO("AntiKick", _F) and not S.Unloaded then
											local bc = type(checkcaller) == "function" and checkcaller() or _F
											if not bc and self == aL then
												local bd = _slw(_ts(getnamecallmethod() or ""))
												if bd == "kick" then
													local be = os.clock()
													if be - M4.Protect.LastKickNotify > 2 then
														M4.Protect.LastKickNotify = be
														aP("Anti Kick", "Blocked a kick attempt", 3, "Success")
													end
													return nil
												end
											end
										end
										return a_(self, ...)
									end)
								)
							end)
							M4.Protect.AntiKickInstalled = a9
							return a9
						end
						function a6.inspectPlayerRisk(a9)
							if not a9 or a9 == aL then
								return
							end
							local a_ = _ts(a9.UserId)
							if not M4.Protect.LegacyAlerted[a_] and aO("LegacyPlayerAlert", _T) then
								local ba = a9:GetAttribute("Legacy") == _T
									or a9:GetAttribute("IsLegacy") == _T
									or a9:GetAttribute("Developer") == _T
									or a9.UserId == game.CreatorId
								if ba then
									M4.Protect.LegacyAlerted[a_] = _T
									aP("Legacy Watch", "A Legacy player is in your game: " .. a9.Name, 5, "Info")
								end
							end
							if not M4.Protect.StaffAlerted[a_] and aO("StaffAlert", _F) then
								_tks(function()
									local ba = _F
									local bc = ""
									if game.CreatorType == Enum.CreatorType.Group and game.CreatorId > 0 then
										local bd, be = _pc(a9.GetRankInGroup, a9, game.CreatorId)
										if bd and type(be) == "number" and be >= 100 then
											ba = _T
											bc = "Group Rank " .. _ts(be)
										end
									elseif a9.UserId == game.CreatorId then
										ba = _T
										bc = "Game Creator"
									end
									if ba and not M4.Protect.StaffAlerted[a_] then
										M4.Protect.StaffAlerted[a_] = _T
										aP("Staff Alert", a9.Name .. " (" .. bc .. ") is in your server!", 6, "Error")
									end
								end)
							end
						end
						function a6.takeCleanScreenshot()
							if not aK or type(aK.CaptureScreenshot) ~= "function" then
								aP("Screenshot", "Screenshots are not supported on this client", 3, "Error")
								return _F
							end
							local a9 = {}
							if an and an.Gui and an.Gui.Enabled then
								an.Gui.Enabled = _F
								_tin(a9, an.Gui)
							end
							if am and am.WatermarkGui and am.WatermarkGui.Enabled then
								am.WatermarkGui.Enabled = _F
								_tin(a9, am.WatermarkGui)
							end
							_tkd(0.1, function()
								local a_ = _pc(function()
									aK:CaptureScreenshot(function(ba)
										for _, g in _ip(a9) do
											if g and g.Parent then
												g.Enabled = _T
											end
										end
										if ba and type(aK.PromptSaveCapturesToGallery) == "function" then
											_pc(aK.PromptSaveCapturesToGallery, aK, { ba })
										end
										aP("Screenshot", "Captured clean screenshot", 3, "Success")
									end)
								end)
								if not a_ then
									for _, g in _ip(a9) do
										if g and g.Parent then
											g.Enabled = _T
										end
									end
								end
							end)
							return _T
						end
						local function a9()
							if not aL then
								return
							end
							local a_ = aL:FindFirstChild("PlayerInventory")
							if not a_ then
								return
							end
							a0(
								a_.ChildAdded:Connect(function(ba)
									if S.Unloaded or not aO("WebhookEnabled", _F) or not aO("WebhookOnLoot", _F) then
										return
									end
									local bc = _ts(ba:GetAttribute("Rarity") or ba:GetAttribute("Tier") or "")
									local bd = _slw(bc)
									if
										bd == "rare"
										or bd == "epic"
										or bd == "legendary"
										or bd == "mythic"
										or bd == "unique"
										or bc == ""
									then
										a6.sendWebhook(
											"Loot Acquired",
											"New Inventory Item: " .. ba.Name,
											"Added to PlayerInventory.",
											15844367,
											{
												{ name = "Item", value = ba.Name, inline = _T },
												{ name = "Rarity", value = bc ~= "" and bc or "Standard", inline = _T },
											}
										)
									end
								end),
								"Mod04_LootWebhook"
							)
						end
						local function a_()
							if not aL then
								return
							end
							local pg = aL:FindFirstChild("PlayerGui")
							if not pg then
								return
							end
							local ba = _F
							local bc = _F
							for _, bd in _ip(pg:GetChildren()) do
								local be = bd:FindFirstChild("Frame")
								if be and be.Visible then
									local bf = _slw(bd.Name)
									if _sfi(bf, "gameover", 1, _T) or _sfi(bf, "defeat", 1, _T) then
										ba = _T
									elseif _sfi(bf, "victory", 1, _T) or _sfi(bf, "win", 1, _T) then
										bc = _T
									end
								end
							end
							if aO("WebhookEnabled", _F) and aO("WebhookOnRunEnd", _T) then
								if ba and not M4.Webhook.LastGameOverVisible then
									a6.sendWebhook(
										"Run Ended",
										"Campaign Defeat / Game Over",
										"Your party reached Game Over.",
										15158332
									)
								elseif bc and not M4.Webhook.LastVictoryVisible then
									a6.sendWebhook(
										"Run Victory",
										"Campaign Completed!",
										"Your party cleared the campaign.",
										3066993
									)
								end
							end
							M4.Webhook.LastGameOverVisible = ba
							M4.Webhook.LastVictoryVisible = bc
							if aO("WebhookEnabled", _F) and aO("WebhookOnAchievement", _T) then
								local bd = pg:FindFirstChild("AchievementsScrollingFrame", _T)
								if bd then
									local be = 0
									for _, bf in _ip(bd:GetChildren()) do
										if
											(bf:IsA("Frame") or bf:IsA("GuiButton")) and bf:GetAttribute("Completed")
										then
											be += 1
										end
									end
									if M4.Webhook.LastAchCount ~= nil and be > M4.Webhook.LastAchCount then
										a6.sendWebhook(
											"Achievement",
											"Achievement Unlocked!",
											_sf(
												"Completed achievements increased from %d to %d.",
												M4.Webhook.LastAchCount,
												be
											),
											10181046
										)
									end
									M4.Webhook.LastAchCount = be
								end
							end
							if aO("WebhookEnabled", _F) and aO("WebhookOnBoss", _T) then
								local ws = aR()
								local bd = ws and ws:FindFirstChild("Enemies")
								if bd then
									local be = {}
									for _, m in _ip(bd:GetChildren()) do
										if m:IsA("Model") and a2.isBossModel(m) then
											be[m] = m.Name
											if not M4.Webhook.KnownBosses[m] then
												M4.Webhook.KnownBosses[m] = m.Name
												local _, bf = a2.getHealthInfo(m)
												a6.sendWebhook(
													"Boss Encounter",
													"Boss Spawned: " .. m.Name,
													"A boss enemy entered the encounter.",
													15105570,
													{ { name = "Max HP", value = _ts(bf or "Unknown"), inline = _T } }
												)
											end
										end
									end
									for bf, bh in _pr(M4.Webhook.KnownBosses) do
										if not be[bf] then
											M4.Webhook.KnownBosses[bf] = nil
											a6.sendWebhook(
												"Boss Cleared",
												"Boss Defeated / Left: " .. _ts(bh),
												"Boss is no longer active in Enemies.",
												3066993
											)
										end
									end
								end
							end
						end
						if aF and aF.ErrorMessageChanged then
							a0(
								aF.ErrorMessageChanged:Connect(function()
									if S.Unloaded then
										return
									end
									local ba, bc = _pc(aF.GetErrorMessage, aF)
									if not ba or type(bc) ~= "string" or aW(bc) == "" then
										return
									end
									if aO("WebhookEnabled", _F) and aO("WebhookOnDisconnect", _T) then
										a6.sendWebhook("Disconnect / Error", "Client Error Prompt", bc, 15158332)
									end
									if
										aO("AutoRejoinDisconnect", _F)
										and not M4.Protect.AutoRejoinTriggered
										and az
										and aL
									then
										M4.Protect.AutoRejoinTriggered = _T
										_tkd(1.5, function()
											_pc(az.TeleportToPlaceInstance, az, game.PlaceId, game.JobId, aL)
										end)
									end
								end),
								"Mod04_ErrorWatch"
							)
						end
						if aw then
							for _, ba in _ip(aw:GetPlayers()) do
								a6.inspectPlayerRisk(ba)
							end
							a0(
								aw.PlayerAdded:Connect(function(ba)
									a6.inspectPlayerRisk(ba)
								end),
								"Mod04.PlayerWatch"
							)
						end
						a6.installIdleHooks()
						a9()
						aX("Mod04.ProtectAndWebhook", function(dt)
							M4.StepAcc.IdleCheck = M4.StepAcc.IdleCheck + (dt or 0.016)
							if M4.StepAcc.IdleCheck >= 1.0 then
								M4.StepAcc.IdleCheck = 0
								if aO("AntiKick", _F) and not M4.Protect.AntiKickInstalled then
									a6.installAntiKick()
								end
								if aO("IdleKeepAlive", _F) then
									local ba = _tn(aO("IdlePulseInterval", 240)) or 240
									if os.clock() - M4.Protect.LastIdlePulse >= ba then
										a6.pulseAntiAFK()
									end
								end
								if M4.Labels.IdleStatus then
									local ba = aO("IdleKeepAlive", _F) and "Keep-Alive ON"
										or (aO("AntiAFK", _F) and "Anti-AFK ON" or "Standby")
									local bc = _mf(os.clock() - M4.Protect.LastIdlePulse)
									M4.Labels.IdleStatus:SetText(_sf("Status: %s · Last Pulse %ds ago", ba, bc))
								end
								a_()
							end
						end)
					end
					local a7 = {}
					do
						local a8 = "KatalystHub"
						local a9 = "KatalystHub/servers.json"
						local a_ = "KatalystHub/rejoin_spot.json"
						local ba = "https://github.com/everylunchroo/katalyst-archive"
						local function bc(bd)
							if type(isfile) ~= "function" or type(readfile) ~= "function" or not aA then
								return nil
							end
							local be, bf = _pc(isfile, bd)
							if not be or not bf then
								return nil
							end
							local bh, bi = _pc(readfile, bd)
							if not bh or type(bi) ~= "string" or bi == "" then
								return nil
							end
							local bj, bk = _pc(aA.JSONDecode, aA, bi)
							if bj and type(bk) == "table" then
								return bk
							end
							return nil
						end
						local function bd(be, bf)
							if type(writefile) ~= "function" or not aA then
								return _F
							end
							if type(makefolder) == "function" then
								_pc(makefolder, a8)
							end
							local bh, bi = _pc(aA.JSONEncode, aA, bf)
							if not bh or type(bi) ~= "string" then
								return _F
							end
							local bj = _pc(writefile, be, bi)
							return bj
						end
						local function be(bf, bh, bi)
							if type(setclipboard) ~= "function" then
								aP(bh or "Clipboard", "Your executor does not support setclipboard", 3, "Error")
								return _F
							end
							local ok = _pc(setclipboard, _ts(bf))
							aP(
								bh or "Clipboard",
								ok and (bi or "Copied it") or "Couldn't copy it",
								2.5,
								ok and "Success" or "Error"
							)
							return ok
						end
						function a7.copyJobId()
							return be(game.JobId, "Server", "Job ID copied")
						end
						function a7.copyServerLink()
							local bf = _sf(
								"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
								game.PlaceId,
								_ts(game.JobId)
							)
							return be(bf, "Server", "Server link copied")
						end
						function a7.copyDiscordInvite()
							return be(ba, "Discord", "Discord invite copied")
						end
						function a7.refreshGameName()
							if not aI then
								return M4.Servers.GameName
							end
							local ok, bf = _pc(aI.GetProductInfo, aI, game.PlaceId)
							if ok and type(bf) == "table" and bf.Name then
								M4.Servers.GameName = _ts(bf.Name)
							end
							return M4.Servers.GameName
						end
						function a7.saveSpotToDisk()
							local bf = a2.getRoot()
							if not bf then
								return _F
							end
							local bh = bf.Position
							local _, bi = bf.CFrame:ToEulerAnglesYXZ()
							local bj = {
								placeId = game.PlaceId,
								jobId = _ts(game.JobId),
								x = bh.X,
								y = bh.Y,
								z = bh.Z,
								yaw = bi,
								savedAt = os.time(),
							}
							M4.Move.SavedSpot = bf.CFrame
							return bd(a_, bj)
						end
						function a7.loadAndRestoreSpotFromDisk()
							if M4.Servers.RejoinSpotApplied then
								return _F
							end
							local bf = bc(a_)
							if type(bf) ~= "table" then
								return _F
							end
							if _tn(bf.placeId) ~= game.PlaceId then
								return _F
							end
							local bh = os.time() - (_tn(bf.savedAt) or 0)
							if bh < 0 or bh > 180 then
								return _F
							end
							if type(delfile) == "function" then
								_pc(delfile, a_)
							end
							M4.Servers.RejoinSpotApplied = _T
							local bi = _cf(_tn(bf.x) or 0, (_tn(bf.y) or 0) + 2, _tn(bf.z) or 0)
								* _ca(0, _tn(bf.yaw) or 0, 0)
							_tks(function()
								for _ = 1, 20 do
									if S.Unloaded then
										return
									end
									local bj = a2.getRoot()
									if bj then
										bj.CFrame = bi
										bj.AssemblyLinearVelocity = _V3.zero
										aP("Server", "Restored saved spot after rejoin", 3, "Success")
										return
									end
									_tkw(0.25)
								end
							end)
							return _T
						end
						function a7.recordCurrentServer()
							local bf = bc(a9)
							if type(bf) ~= "table" then
								bf = {}
							end
							local bh = {
								{
									placeId = game.PlaceId,
									jobId = _ts(game.JobId),
									players = aw and #aw:GetPlayers() or 1,
									savedAt = os.time(),
								},
							}
							for _, bi in _ip(bf) do
								if type(bi) == "table" and bi.jobId and bi.jobId ~= _ts(game.JobId) and #bh < 10 then
									_tin(bh, bi)
								end
							end
							M4.Servers.RecentServers = bh
							bd(a9, bh)
						end
						function a7.teleportToInstance(bf, bh)
							if not az or not aL then
								aP("Server", "TeleportService unavailable", 3, "Error")
								return _F
							end
							a7.recordCurrentServer()
							if aO("AutoSaveSpot", _T) then
								a7.saveSpotToDisk()
							end
							local ok = _pc(az.TeleportToPlaceInstance, az, _tn(bf) or game.PlaceId, _ts(bh), aL)
							if not ok then
								aP("Server", "Couldn't join that server", 3, "Error")
							end
							return ok
						end
						function a7.rejoinSameSpot()
							a7.saveSpotToDisk()
							aP("Server", "Rejoining this server at current spot...", 3, "Info")
							return a7.teleportToInstance(game.PlaceId, game.JobId)
						end
						function a7.rejoinPreviousServer()
							local bf = bc(a9) or M4.Servers.RecentServers
							if type(bf) ~= "table" then
								aP("Server", "No recent servers recorded yet", 3, "Error")
								return _F
							end
							for _, bh in _ip(bf) do
								if type(bh) == "table" and bh.jobId and bh.jobId ~= _ts(game.JobId) then
									aP("Server", "Joining previous server...", 3, "Info")
									return a7.teleportToInstance(bh.placeId or game.PlaceId, bh.jobId)
								end
							end
							aP("Server", "No previous server found in history", 3, "Error")
							return _F
						end
						function a7.joinServerLink(bf)
							local s = aW(_ts(bf or aO("ServerLinkInput", "")))
							if s == "" then
								aP("Server", "Paste a server link or Job ID first", 2.5, "Error")
								return _F
							end
							local bh = _smt(s, "gameInstanceId=([%x%-]+)")
							if not bh then
								bh = _smt(
									s,
									"(%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x)"
								)
							end
							if not bh then
								aP("Server", "That isn't a server link", 3, "Error")
								return _F
							end
							local bi = _tn(_smt(s, "placeId=(%d+)")) or game.PlaceId
							return a7.teleportToInstance(bi, bh)
						end
						function a7.fetchPublicServers(bf)
							if not aA then
								return {}, "HttpService unavailable"
							end
							local bh = (bf == "Desc") and "Desc" or "Asc"
							local bi = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								bh
							)
							local bj = nil
							local bk, bl = _pc(game.HttpGet, game, bi)
							if bk and type(bl) == "string" then
								bj = bl
							else
								local bm = a6.getRequestFn()
								if bm then
									local bn, bo = _pc(bm, { Url = bi, Method = "GET" })
									if bn and type(bo) == "table" and type(bo.Body) == "string" then
										bj = bo.Body
									end
								end
							end
							if type(bj) ~= "string" or bj == "" then
								return {}, "Failed to fetch server list"
							end
							local bm, bn = _pc(aA.JSONDecode, aA, bj)
							if not bm or type(bn) ~= "table" or type(bn.data) ~= "table" then
								return {}, "Invalid server list response"
							end
							local bo = _tn(aO("ServerMinPlayers", 0)) or 0
							local bq = _tn(aO("ServerMaxPlayers", 100)) or 100
							local br = {}
							local bs = {}
							local bt = {}
							for _, bu in _ip(bn.data) do
								if type(bu) == "table" and bu.id and bu.id ~= _ts(game.JobId) then
									local bw = _tn(bu.playing) or 0
									local bx = _tn(bu.maxPlayers) or 100
									if bw < bx and bw >= bo and bw <= bq then
										_tin(br, bu)
									end
								end
							end
							for bu, bw in _ip(br) do
								local bx = bw.ping and (_ts(_mf(_tn(bw.ping) or 0)) .. " ms") or ""
								local by =
									_sf("#%d  %d/%d players  %s", bu, _tn(bw.playing) or 0, _tn(bw.maxPlayers) or 0, bx)
								_tin(bs, by)
								bt[by] = bw.id
							end
							if #bs == 0 then
								bs = { "No other servers" }
							end
							M4.Servers.BrowserList = br
							M4.Servers.BrowserLabels = bs
							M4.Servers.BrowserMap = bt
							if
								am
								and am.Options
								and am.Options.ServerPick
								and type(am.Options.ServerPick.SetValues) == "function"
							then
								_pc(am.Options.ServerPick.SetValues, am.Options.ServerPick, bs)
							end
							return br, nil
						end
						function a7.hopServer(bf)
							local bh = _ts(bf or aO("HopToMode", "Smallest"))
							local bi = bh == "Fullest" and "Desc" or "Asc"
							local bj, bk = a7.fetchPublicServers(bi)
							if not bj or #bj == 0 then
								aP("Server Hop", bk or "No other server found", 3, "Error")
								return _F
							end
							local bl = nil
							if bh == "Lowest Ping" then
								table.sort(bj, function(a, b)
									return (_tn(a.ping) or 9999) < (_tn(b.ping) or 9999)
								end)
								bl = bj[1]
							elseif bh == "Fullest" then
								table.sort(bj, function(a, b)
									return (_tn(a.playing) or 0) > (_tn(b.playing) or 0)
								end)
								bl = bj[1]
							elseif bh == "Random" then
								bl = bj[math.random(1, #bj)]
							else
								table.sort(bj, function(a, b)
									return (_tn(a.playing) or 0) < (_tn(b.playing) or 0)
								end)
								bl = bj[1]
							end
							if bl and bl.id then
								aP(
									"Server Hop",
									_sf("Hopping to a server with %d players", _tn(bl.playing) or 0),
									3,
									"Info"
								)
								return a7.teleportToInstance(game.PlaceId, bl.id)
							end
							aP("Server Hop", "No other server found", 3, "Error")
							return _F
						end
						function a7.joinSelectedBrowserServer()
							local bf = am and am.Options and am.Options.ServerPick and am.Options.ServerPick.Value
								or aO("ServerPick", "")
							local bh = M4.Servers.BrowserMap[_ts(bf or "")]
							if not bh then
								aP("Server", "Pick a server first", 2, "Error")
								return _F
							end
							aP("Server", "Joining selected server...", 2, "Info")
							return a7.teleportToInstance(game.PlaceId, bh)
						end
						if az and az.TeleportInitFailed then
							a0(
								az.TeleportInitFailed:Connect(function(_, bf, bh)
									if S.Unloaded then
										return
									end
									aP(
										"Teleport Failed",
										_ts(bf and bf.Name or "Error") .. ": " .. _ts(bh or ""),
										4,
										"Error"
									)
								end),
								"Mod04_TeleportFailed"
							)
						end
						if type(isfile) == "function" then
							local bf, bh = _pc(isfile, a_)
							if bf and bh then
								a7.loadAndRestoreSpotFromDisk()
							end
						end
						local bf = 0
						local bh = 0
						local bi = 60
						aX("Mod04_ServerAndTimer", function(dt)
							local bj = dt or 0.016
							bf += 1
							bh += bj
							if bh >= 0.5 then
								bi = _mf((bf / bh) + 0.5)
								bf = 0
								bh = 0
							end
							M4.StepAcc.HopTick = M4.StepAcc.HopTick + bj
							if M4.StepAcc.HopTick >= 1.0 then
								M4.StepAcc.HopTick = 0
								local bk = aO("HopTimerEnabled", _F)
								if bk then
									if not M4.Servers.HopTimerLastActive or M4.Servers.HopTimerRemaining <= 0 then
										M4.Servers.HopTimerRemaining = (_tn(aO("HopTimerMinutes", 30)) or 30) * 60
									end
									M4.Servers.HopTimerLastActive = _T
									M4.Servers.HopTimerRemaining = _mx(0, M4.Servers.HopTimerRemaining - 1)
									if M4.Labels.HopTimer then
										local bl = _mf(M4.Servers.HopTimerRemaining / 60)
										local bm = M4.Servers.HopTimerRemaining % 60
										M4.Labels.HopTimer:SetText(_sf("Hopping in %d:%02d", bl, bm))
									end
									if M4.Servers.HopTimerRemaining <= 0 then
										M4.Servers.HopTimerRemaining = (_tn(aO("HopTimerMinutes", 30)) or 30) * 60
										aP("Hop Timer", "Time's up, hopping servers", 3, "Info")
										_tks(function()
											a7.hopServer(aO("HopToMode", "Smallest"))
										end)
									end
								else
									M4.Servers.HopTimerLastActive = _F
									if M4.Labels.HopTimer then
										M4.Labels.HopTimer:SetText("Hop Timer: Off")
									end
								end
								if M4.Labels.ServerStats then
									local bl = aw and #aw:GetPlayers() or 0
									local bm = aw and aw.MaxPlayers or 0
									local bn = 0
									if aL and type(aL.GetNetworkPing) == "function" then
										local bo, p = _pc(aL.GetNetworkPing, aL)
										if bo and type(p) == "number" then
											bn = _mf(p * 1000)
										end
									end
									local bo = 0
									if aH and type(aH.GetTotalMemoryUsageMb) == "function" then
										local bq, m = _pc(aH.GetTotalMemoryUsageMb, aH)
										if bq and type(m) == "number" then
											bo = _mf(m)
										end
									end
									local ws = aR()
									local bq = ws and ws.DistributedGameTime or 0
									local br = os.clock() - M4.SessionStart
									M4.Labels.ServerStats:SetText(
										_sf(
											"FPS %d · Ping %dms · Mem %dMB · %d/%d Plrs · Age %s · Up %s",
											bi,
											bn,
											bo,
											bl,
											bm,
											a2.formatUptimeCompact(bq),
											a2.formatDurationShort(br)
										)
									)
								end
							end
						end)
					end
					do
						if am and am.Options then
							local a8 = am.Options.ESPPlayers
							if a8 and type(a8.OnChanged) == "function" then
								a8:OnChanged(function(v)
									ap.ESPPlayers = v
									M4.Esp.DirtyScan = _T
									a3.refreshTargets()
								end)
							end
							local a9 = am.Options.ESPAll
							if a9 and type(a9.OnChanged) == "function" then
								a9:OnChanged(function(v)
									ap.ESPAll = v
									M4.Esp.DirtyScan = _T
									a3.refreshTargets()
								end)
							end
							local a_ = am.Options.AntiAFK
							if a_ and type(a_.OnChanged) == "function" then
								a_:OnChanged(function(v)
									ap.AntiAFK = v
									if v then
										a6.pulseAntiAFK()
									end
								end)
							end
						end
						if au and type(au.AddGroupbox) == "function" then
							do
								local a8 = au:AddGroupbox("ESP & Overlays", "eye")
								if aQ("ESPAllies") then
									a8:AddToggle("ESPAllies", {
										Text = "Ally / Party ESP",
										Description = "Highlights party members and friendly allies",
										Default = ap.ESPAllies,
										Callback = function(v)
											ap.ESPAllies = v
											M4.Esp.DirtyScan = _T
											a3.refreshTargets()
										end,
									})
								end
								if aQ("ESPBosses") then
									a8:AddToggle("ESPBosses", {
										Text = "Boss & Elite ESP",
										Description = "Highlights boss and elite encounters",
										Default = ap.ESPBosses,
										Callback = function(v)
											ap.ESPBosses = v
											M4.Esp.DirtyScan = _T
											a3.refreshTargets()
										end,
									})
								end
								if aQ("ESPChests") then
									a8:AddToggle("ESPChests", {
										Text = "Chest & Loot ESP",
										Description = "Highlights chests, drops, shrines, and relics",
										Default = ap.ESPChests,
										Callback = function(v)
											ap.ESPChests = v
											M4.Esp.DirtyScan = _T
											a3.refreshTargets()
										end,
									})
								end
								if aQ("ESPExits") then
									a8:AddToggle("ESPExits", {
										Text = "Dungeon Exit & Portal ESP",
										Description = "Highlights exits, portals, doors, and rest campfires",
										Default = ap.ESPExits,
										Callback = function(v)
											ap.ESPExits = v
											M4.Esp.DirtyScan = _T
											a3.refreshTargets()
										end,
									})
								end
								if aQ("ESPBoxes") then
									a8:AddToggle("ESPBoxes", {
										Text = "2D Drawing Boxes",
										Description = "Projects 2D bounding boxes via Drawing API",
										Default = ap.ESPBoxes,
										Callback = function(v)
											ap.ESPBoxes = v
										end,
									})
								end
								if aQ("ESPTracers") then
									a8:AddToggle("ESPTracers", {
										Text = "Tracers",
										Description = "Draws screen tracers to tracked targets",
										Default = ap.ESPTracers,
										Callback = function(v)
											ap.ESPTracers = v
										end,
									})
								end
								if aQ("ESPDistance") then
									a8:AddToggle("ESPDistance", {
										Text = "Show Distance",
										Default = ap.ESPDistance,
										Callback = function(v)
											ap.ESPDistance = v
											M4.Esp.DirtyScan = _T
										end,
									})
								end
								if aQ("ESPHealthBars") then
									a8:AddToggle("ESPHealthBars", {
										Text = "Show Health Bars",
										Default = ap.ESPHealthBars,
										Callback = function(v)
											ap.ESPHealthBars = v
											M4.Esp.DirtyScan = _T
										end,
									})
								end
								if aQ("ESPBillboard") then
									a8:AddToggle("ESPBillboard", {
										Text = "Billboard Nameplates",
										Description = "Attaches 3D BillboardGui labels to targets",
										Default = ap.ESPBillboard,
										Callback = function(v)
											ap.ESPBillboard = v
											M4.Esp.DirtyScan = _T
											a3.refreshTargets()
										end,
									})
								end
								if aQ("ESPHighlightAlwaysOnTop") then
									a8:AddToggle("ESPHighlightAlwaysOnTop", {
										Text = "Chams Always On Top",
										Default = ap.ESPHighlightAlwaysOnTop,
										Callback = function(v)
											ap.ESPHighlightAlwaysOnTop = v
											a3.refreshTargets()
										end,
									})
								end
								if aQ("ESPShowLocal") then
									a8:AddToggle("ESPShowLocal", {
										Text = "Include Self in ESP",
										Default = ap.ESPShowLocal,
										Callback = function(v)
											ap.ESPShowLocal = v
											M4.Esp.DirtyScan = _T
											a3.refreshTargets()
										end,
									})
								end
								if aQ("ESPMaxDistance") then
									a8:AddSlider("ESPMaxDistance", {
										Text = "Max ESP Distance",
										Default = ap.ESPMaxDistance,
										Min = 100,
										Max = 4000,
										Decimals = 0,
										Suffix = "m",
										Callback = function(v)
											ap.ESPMaxDistance = _tn(v) or 1200
										end,
									})
								end
								local a9 = {
									{ flag = "ESPColorPlayer", text = "Player Color" },
									{ flag = "ESPColorAlly", text = "Ally Color" },
									{ flag = "ESPColorEnemy", text = "Enemy Color" },
									{ flag = "ESPColorBoss", text = "Boss Color" },
									{ flag = "ESPColorChest", text = "Chest Color" },
									{ flag = "ESPColorExit", text = "Exit / Portal Color" },
								}
								for _, a_ in _ip(a9) do
									if aQ(a_.flag) then
										a8:AddColorPicker(a_.flag, {
											Text = a_.text,
											Default = ap[a_.flag],
											Callback = function(c)
												ap[a_.flag] = c
												M4.Esp.DirtyScan = _T
												a3.refreshTargets()
											end,
										})
									end
								end
								a8:AddButtonRow({
									Text = "Refresh ESP",
									Func = function()
										M4.Esp.DirtyScan = _T
										a3.refreshTargets()
										aP("ESP", _sf("Tracking %d target(s)", #M4.Esp.CachedTargets), 2, "Info")
									end,
								}, {
									Text = "Clear All ESP",
									Func = function()
										ap.ESPPlayers = _F
										ap.ESPAll = _F
										ap.ESPAllies = _F
										ap.ESPBosses = _F
										ap.ESPChests = _F
										ap.ESPExits = _F
										a3.clearAll()
										if type(al.clearESP) == "function" then
											_pc(al.clearESP)
										end
										aP("ESP", "Cleared all ESP overlays", 2, "Info")
									end,
								})
							end
							do
								local a8 = au:AddGroupbox("Movement & Teleports", "wind")
								if aQ("WalkSpeedLock") then
									a8:AddToggle("WalkSpeedLock", {
										Text = "Lock WalkSpeed",
										Description = "Re-applies custom WalkSpeed every Heartbeat",
										Default = ap.WalkSpeedLock,
										Callback = function(v)
											ap.WalkSpeedLock = v
										end,
									})
								end
								if aQ("CFrameSpeedEnabled") then
									a8:AddToggle("CFrameSpeedEnabled", {
										Text = "CFrame Speed",
										Description = "Smooth directional CFrame speed boost",
										Default = ap.CFrameSpeedEnabled,
										Callback = function(v)
											ap.CFrameSpeedEnabled = v
										end,
									})
								end
								if aQ("CFrameSpeed") then
									a8:AddSlider("CFrameSpeed", {
										Text = "CFrame Speed Value",
										Default = ap.CFrameSpeed,
										Min = 5,
										Max = 150,
										Decimals = 0,
										Callback = function(v)
											ap.CFrameSpeed = _tn(v) or 32
										end,
									})
								end
								if aQ("FlyEnabled") then
									a8:AddToggle("FlyEnabled", {
										Text = "Fly",
										Description = "WASD + Space/E up + Ctrl/Q down + Shift boost",
										Default = ap.FlyEnabled,
										Callback = function(v)
											ap.FlyEnabled = v
										end,
									})
								end
								if aQ("FlySpeed") then
									a8:AddSlider("FlySpeed", {
										Text = "Fly Speed",
										Default = ap.FlySpeed,
										Min = 15,
										Max = 250,
										Decimals = 0,
										Callback = function(v)
											ap.FlySpeed = _tn(v) or 60
										end,
									})
								end
								if aQ("NoclipEnabled") then
									a8:AddToggle("NoclipEnabled", {
										Text = "Noclip",
										Description = "Disables character collision while active",
										Default = ap.NoclipEnabled,
										Callback = function(v)
											ap.NoclipEnabled = v
										end,
									})
								end
								if aQ("InfiniteJump") then
									a8:AddToggle("InfiniteJump", {
										Text = "Infinite Jump",
										Default = ap.InfiniteJump,
										Callback = function(v)
											ap.InfiniteJump = v
										end,
									})
								end
								if aQ("JumpPowerEnabled") then
									a8:AddToggle("JumpPowerEnabled", {
										Text = "Custom JumpPower",
										Default = ap.JumpPowerEnabled,
										Callback = function(v)
											ap.JumpPowerEnabled = v
										end,
									})
								end
								if aQ("JumpPower") then
									a8:AddSlider("JumpPower", {
										Text = "JumpPower",
										Default = ap.JumpPower,
										Min = 50,
										Max = 250,
										Decimals = 0,
										Callback = function(v)
											ap.JumpPower = _tn(v) or 75
										end,
									})
								end
								if aQ("NoFallDamage") then
									a8:AddToggle("NoFallDamage", {
										Text = "No Fall / Void Rescue",
										Description = "Clamps fall velocity and rescues from void",
										Default = ap.NoFallDamage,
										Callback = function(v)
											ap.NoFallDamage = v
										end,
									})
								end
								if aQ("FreezeCharacter") then
									a8:AddToggle("FreezeCharacter", {
										Text = "Freeze Character",
										Default = ap.FreezeCharacter,
										Callback = function(v)
											ap.FreezeCharacter = v
										end,
									})
								end
								if aQ("SitCharacter") then
									a8:AddToggle("SitCharacter", {
										Text = "Force Sit",
										Default = ap.SitCharacter,
										Callback = function(v)
											ap.SitCharacter = v
										end,
									})
								end
								if aQ("SpinCharacter") then
									a8:AddToggle("SpinCharacter", {
										Text = "Spin Character",
										Default = ap.SpinCharacter,
										Callback = function(v)
											ap.SpinCharacter = v
										end,
									})
								end
								if aQ("SpinSpeed") then
									a8:AddSlider("SpinSpeed", {
										Text = "Spin Speed",
										Default = ap.SpinSpeed,
										Min = 1,
										Max = 45,
										Decimals = 0,
										Callback = function(v)
											ap.SpinSpeed = _tn(v) or 12
										end,
									})
								end
								if aQ("ClickTeleport") then
									a8:AddToggle("ClickTeleport", {
										Text = "Ctrl + Click Teleport",
										Default = ap.ClickTeleport,
										Callback = function(v)
											ap.ClickTeleport = v
										end,
									})
								end
								if aQ("GlideSpeed") then
									a8:AddSlider("GlideSpeed", {
										Text = "Glide Speed",
										Default = ap.GlideSpeed,
										Min = 20,
										Max = 300,
										Decimals = 0,
										Callback = function(v)
											ap.GlideSpeed = _tn(v) or 95
										end,
									})
								end
								a8:AddDivider()
								if aQ("TargetPlayer") then
									a8:AddDropdown("TargetPlayer", {
										Text = "Target Player",
										Values = a2.getPlayerNames(),
										Default = "None",
										Callback = function(v)
											ap.TargetPlayer = v
											if aO("SpectateTarget", _F) then
												a4.setSpectate(_T)
											end
										end,
									})
								end
								if aQ("PlayerTPMode") then
									a8:AddDropdown("PlayerTPMode", {
										Text = "Player TP Offset",
										Values = { "Behind", "Above", "Front", "Exact" },
										Default = ap.PlayerTPMode,
										Callback = function(v)
											ap.PlayerTPMode = v
										end,
									})
								end
								if aQ("SpectateTarget") then
									a8:AddToggle("SpectateTarget", {
										Text = "Spectate Target Player",
										Default = ap.SpectateTarget,
										Callback = function(v)
											ap.SpectateTarget = v
											a4.setSpectate(v)
										end,
									})
								end
								a8:AddButtonRow({
									Text = "Refresh Players",
									Func = function()
										local a9 = a2.getPlayerNames()
										if am and am.Options and am.Options.TargetPlayer then
											am.Options.TargetPlayer:SetValues(a9)
										end
										aP("Players", "Refreshed player list (" .. _ts(#a9) .. ")", 2, "Info")
									end,
								}, {
									Text = "TP to Player",
									Func = function()
										a4.teleportToPlayer(aO("TargetPlayer", ""), _F)
									end,
								})
								a8:AddButtonRow({
									Text = "Glide to Player",
									Func = function()
										a4.teleportToPlayer(aO("TargetPlayer", ""), _T)
									end,
								}, {
									Text = "TP Dungeon Exit",
									Func = function()
										local a9 = a4.findNearestTarget("Exit")
										if a9 and a4.teleportTo(a9) then
											aP("Teleport", "Teleported to " .. a9.Name, 2, "Success")
										else
											aP("Teleport", "No dungeon exit / portal found", 2, "Error")
										end
									end,
								})
								a8:AddButtonRow({
									Text = "TP Nearest Chest",
									Func = function()
										local a9 = a4.findNearestTarget("Chest")
										if a9 and a4.teleportTo(a9) then
											aP("Teleport", "Teleported to " .. a9.Name, 2, "Success")
										else
											aP("Teleport", "No chest / loot found nearby", 2, "Error")
										end
									end,
								}, {
									Text = "TP Nearest Boss",
									Func = function()
										local a9 = a4.findNearestTarget("Boss")
										if a9 and a4.teleportTo(a9, _vn(0, 4, 6)) then
											aP("Teleport", "Teleported to " .. a9.Name, 2, "Success")
										else
											aP("Teleport", "No active boss found", 2, "Error")
										end
									end,
								})
								a8:AddButtonRow({
									Text = "TP Nearest Enemy",
									Func = function()
										local a9 = a4.findNearestTarget("Enemy")
										if a9 and a4.teleportTo(a9, _vn(0, 3, 5)) then
											aP("Teleport", "Teleported to " .. a9.Name, 2, "Success")
										else
											aP("Teleport", "No enemy found", 2, "Error")
										end
									end,
								}, {
									Text = "Reset Speed",
									Func = function()
										ap.WalkSpeedEnabled = _F
										ap.WalkSpeedLock = _F
										ap.CFrameSpeedEnabled = _F
										a4.cancelGlide()
										local a9 = a2.getHum()
										if a9 then
											a9.WalkSpeed = 16
										end
										aP("Movement", "Reset WalkSpeed to 16", 2, "Info")
									end,
								})
								a8:AddButtonRow({
									Text = "Save Spot",
									Func = function()
										if a7.saveSpotToDisk() then
											aP("Waypoint", "Saved current position", 2, "Success")
										else
											aP("Waypoint", "You don't have a character right now", 2, "Error")
										end
									end,
								}, {
									Text = "Return to Spot",
									Func = function()
										if
											M4.Move.SavedSpot and a4.teleportTo(M4.Move.SavedSpot.Position, _V3.zero)
										then
											aP("Waypoint", "Returned to saved spot", 2, "Success")
										else
											aP("Waypoint", "Save a spot first", 2, "Error")
										end
									end,
								})
							end
							do
								local a8 = au:AddGroupbox("Visuals, Lighting & FPS", "sun")
								if aQ("Fullbright") then
									a8:AddToggle("Fullbright", {
										Text = "Fullbright",
										Description = "Maxes ambient lighting and disables shadows",
										Default = ap.Fullbright,
										Callback = function(v)
											ap.Fullbright = v
											a5.applyLightingStep()
										end,
									})
								end
								if aQ("NoFog") then
									a8:AddToggle("NoFog", {
										Text = "No Fog & Clear Atmosphere",
										Default = ap.NoFog,
										Callback = function(v)
											ap.NoFog = v
											a5.applyLightingStep()
										end,
									})
								end
								if aQ("ForceTime") then
									a8:AddToggle("ForceTime", {
										Text = "Force Time of Day",
										Default = ap.ForceTime,
										Callback = function(v)
											ap.ForceTime = v
											a5.applyLightingStep()
										end,
									})
								end
								if aQ("ForceHour") then
									a8:AddSlider("ForceHour", {
										Text = "Clock Hour",
										Default = ap.ForceHour,
										Min = 0,
										Max = 24,
										Decimals = 1,
										Callback = function(v)
											ap.ForceHour = _tn(v) or 14
										end,
									})
								end
								if aQ("CustomFOV") then
									a8:AddToggle("CustomFOV", {
										Text = "Custom Camera FOV",
										Default = ap.CustomFOV,
										Callback = function(v)
											ap.CustomFOV = v
											a5.applyCameraStep()
										end,
									})
								end
								if aQ("CameraFOV") then
									a8:AddSlider("CameraFOV", {
										Text = "Camera FOV",
										Default = ap.CameraFOV,
										Min = 50,
										Max = 120,
										Decimals = 0,
										Callback = function(v)
											ap.CameraFOV = _tn(v) or 85
										end,
									})
								end
								if aQ("UnlockMaxZoom") then
									a8:AddToggle("UnlockMaxZoom", {
										Text = "Unlock Camera Zoom",
										Default = ap.UnlockMaxZoom,
										Callback = function(v)
											ap.UnlockMaxZoom = v
											a5.applyCameraStep()
										end,
									})
								end
								if aQ("FPSBoost") then
									a8:AddToggle("FPSBoost", {
										Text = "FPS Boost",
										Description = "Disables shadows, particles, and water waves",
										Default = ap.FPSBoost,
										Callback = function(v)
											ap.FPSBoost = v
											if v then
												a5.applyFPSBoost(aO("UltraPotato", _F))
											elseif not aO("UltraPotato", _F) then
												a5.restoreFPSBoost()
											end
										end,
									})
								end
								if aQ("UltraPotato") then
									a8:AddToggle("UltraPotato", {
										Text = "Ultra Low Graphics",
										Description = "Flattens world materials to SmoothPlastic",
										Default = ap.UltraPotato,
										Callback = function(v)
											ap.UltraPotato = v
											if v then
												a5.applyFPSBoost(_T)
											else
												a5.restoreFPSBoost()
												if aO("FPSBoost", _F) then
													a5.applyFPSBoost(_F)
												end
											end
										end,
									})
								end
								if aQ("FPSCapEnabled") then
									a8:AddToggle("FPSCapEnabled", {
										Text = "Custom FPS Cap",
										Default = ap.FPSCapEnabled,
										Callback = function(v)
											ap.FPSCapEnabled = v
											a5.applyFPSCap(v, aO("FPSCap", 60))
										end,
									})
								end
								if aQ("FPSCap") then
									a8:AddSlider("FPSCap", {
										Text = "FPS Cap",
										Default = ap.FPSCap,
										Min = 15,
										Max = 360,
										Decimals = 0,
										Callback = function(v)
											ap.FPSCap = _tn(v) or 60
											if aO("FPSCapEnabled", _F) then
												a5.applyFPSCap(_T, ap.FPSCap)
											end
										end,
									})
								end
								if aQ("Disable3DRendering") then
									a8:AddToggle("Disable3DRendering", {
										Text = "Disable 3D Rendering (AFK)",
										Description = "Saves GPU during long AFK autoplay runs",
										Default = ap.Disable3DRendering,
										Callback = function(v)
											ap.Disable3DRendering = v
											a5.set3DRendering(v)
										end,
									})
								end
								if aQ("HideOtherPlayers") then
									a8:AddToggle("HideOtherPlayers", {
										Text = "Hide Other Players",
										Default = ap.HideOtherPlayers,
										Callback = function(v)
											ap.HideOtherPlayers = v
											a5.applyHidePlayers(v)
										end,
									})
								end
								a8:AddButton({
									Text = "Restore Lighting & Visuals",
									Func = function()
										ap.Fullbright = _F
										ap.NoFog = _F
										ap.ForceTime = _F
										ap.FPSBoost = _F
										ap.UltraPotato = _F
										ap.Disable3DRendering = _F
										ap.HideOtherPlayers = _F
										a5.restoreLighting()
										a5.restoreFPSBoost()
										a5.set3DRendering(_F)
										a5.applyHidePlayers(_F)
										aP("Visuals", "Restored original lighting and graphics", 2, "Success")
									end,
								})
							end
							au:NextColumn()
							do
								local a8 = au:AddGroupbox("Protections & Keep-Alive", "shield")
								M4.Labels.IdleStatus = a8:AddLabel("Status: Standby")
								if aQ("AntiKick") then
									a8:AddToggle("AntiKick", {
										Text = "Anti Kick",
										Description = "Blocks client-side LocalPlayer:Kick calls",
										Default = ap.AntiKick,
										Callback = function(v)
											ap.AntiKick = v
											if v then
												local ok = a6.installAntiKick()
												if not ok then
													aP("Anti Kick", "Your executor can't block kicks", 3, "Error")
												end
											end
										end,
									})
								end
								if aQ("IdleKeepAlive") then
									a8:AddToggle("IdleKeepAlive", {
										Text = "Idle Keep-Alive",
										Description = "Disables Idled disconnects and pulses periodic input",
										Default = ap.IdleKeepAlive,
										Callback = function(v)
											ap.IdleKeepAlive = v
											if v then
												a6.installIdleHooks()
												a6.pulseAntiAFK()
											end
										end,
									})
								end
								if aQ("IdlePulseInterval") then
									a8:AddSlider("IdlePulseInterval", {
										Text = "Keep-Alive Pulse Interval",
										Default = ap.IdlePulseInterval,
										Min = 30,
										Max = 600,
										Decimals = 0,
										Suffix = "s",
										Callback = function(v)
											ap.IdlePulseInterval = _tn(v) or 240
										end,
									})
								end
								if aQ("AutoRejoinDisconnect") then
									a8:AddToggle("AutoRejoinDisconnect", {
										Text = "Auto Rejoin on Disconnect",
										Default = ap.AutoRejoinDisconnect,
										Callback = function(v)
											ap.AutoRejoinDisconnect = v
										end,
									})
								end
								if aQ("LegacyPlayerAlert") then
									a8:AddToggle("LegacyPlayerAlert", {
										Text = "Legacy Player Alert",
										Default = ap.LegacyPlayerAlert,
										Callback = function(v)
											ap.LegacyPlayerAlert = v
										end,
									})
								end
								if aQ("StaffAlert") then
									a8:AddToggle("StaffAlert", {
										Text = "Staff / Creator Alert",
										Default = ap.StaffAlert,
										Callback = function(v)
											ap.StaffAlert = v
											if v and aw then
												for _, a9 in _ip(aw:GetPlayers()) do
													a6.inspectPlayerRisk(a9)
												end
											end
										end,
									})
								end
							end
							do
								local a8 = au:AddGroupbox("Webhooks & Captures", "bell")
								if aQ("WebhookEnabled") then
									a8:AddToggle("WebhookEnabled", {
										Text = "Enable Discord Webhooks",
										Description = "Sends notifications only on selected events",
										Default = ap.WebhookEnabled,
										Callback = function(v)
											ap.WebhookEnabled = v
										end,
									})
								end
								if aQ("WebhookUrl") then
									a8:AddInput("WebhookUrl", {
										Text = "Webhook URL",
										Default = ap.WebhookUrl,
										PlaceholderText = "https://discord.com/api/webhooks/...",
										Callback = function(v)
											ap.WebhookUrl = _ts(v or "")
										end,
									})
								end
								if aQ("WebhookUsername") then
									a8:AddInput("WebhookUsername", {
										Text = "Webhook Display Name",
										Default = ap.WebhookUsername,
										PlaceholderText = "Katalyst · AAC",
										Callback = function(v)
											ap.WebhookUsername = _ts(v or "Katalyst · AAC")
										end,
									})
								end
								if aQ("WebhookMention") then
									a8:AddInput("WebhookMention", {
										Text = "Ping / Mention (Optional)",
										Default = ap.WebhookMention,
										PlaceholderText = "<@userid> or @here",
										Callback = function(v)
											ap.WebhookMention = _ts(v or "")
										end,
									})
								end
								if aQ("WebhookIntervalSeconds") then
									a8:AddSlider("WebhookIntervalSeconds", {
										Text = "Webhook Cooldown",
										Default = ap.WebhookIntervalSeconds,
										Min = 2,
										Max = 60,
										Decimals = 0,
										Suffix = "s",
										Callback = function(v)
											ap.WebhookIntervalSeconds = _tn(v) or 5
										end,
									})
								end
								if aQ("WebhookOnRunEnd") then
									a8:AddToggle("WebhookOnRunEnd", {
										Text = "Notify on Run End / Victory",
										Default = ap.WebhookOnRunEnd,
										Callback = function(v)
											ap.WebhookOnRunEnd = v
										end,
									})
								end
								if aQ("WebhookOnBoss") then
									a8:AddToggle("WebhookOnBoss", {
										Text = "Notify on Boss Spawn / Clear",
										Default = ap.WebhookOnBoss,
										Callback = function(v)
											ap.WebhookOnBoss = v
										end,
									})
								end
								if aQ("WebhookOnAchievement") then
									a8:AddToggle("WebhookOnAchievement", {
										Text = "Notify on Achievement Unlock",
										Default = ap.WebhookOnAchievement,
										Callback = function(v)
											ap.WebhookOnAchievement = v
										end,
									})
								end
								if aQ("WebhookOnLoot") then
									a8:AddToggle("WebhookOnLoot", {
										Text = "Notify on Inventory Loot",
										Default = ap.WebhookOnLoot,
										Callback = function(v)
											ap.WebhookOnLoot = v
										end,
									})
								end
								if aQ("WebhookOnDisconnect") then
									a8:AddToggle("WebhookOnDisconnect", {
										Text = "Notify on Disconnect / Kick",
										Default = ap.WebhookOnDisconnect,
										Callback = function(v)
											ap.WebhookOnDisconnect = v
										end,
									})
								end
								a8:AddButtonRow({
									Text = "Test Webhook",
									Func = function()
										local ok, a9 = a6.sendWebhook(
											"Test",
											"Katalyst Webhook Test",
											"Webhook connection verified for An Average Campaign.",
											5793266,
											nil,
											_T
										)
										if ok then
											aP("Webhook", "Sent test webhook payload", 3, "Success")
										else
											aP("Webhook", _ts(a9 or "Failed to send webhook"), 3, "Error")
										end
									end,
								}, {
									Text = "Clean Screenshot",
									Func = function()
										a6.takeCleanScreenshot()
									end,
								})
							end
							do
								local a8 = au:AddGroupbox("Server Browser & Info", "globe")
								M4.Labels.ServerStats = a8:AddLabel("FPS -- · Ping --ms · Mem --MB")
								M4.Labels.HopTimer = a8:AddLabel("Hop Timer: Off")
								if aQ("HopToMode") then
									a8:AddDropdown("HopToMode", {
										Text = "Hop To",
										Description = "Which server Smart Server Hop picks",
										Values = { "Smallest", "Fullest", "Lowest Ping", "Random" },
										Default = ap.HopToMode,
										Callback = function(v)
											ap.HopToMode = v
										end,
									})
								end
								if aQ("ServerMinPlayers") then
									a8:AddSlider("ServerMinPlayers", {
										Text = "Min Server Players",
										Default = ap.ServerMinPlayers,
										Min = 0,
										Max = 50,
										Decimals = 0,
										Callback = function(v)
											ap.ServerMinPlayers = _tn(v) or 0
										end,
									})
								end
								if aQ("ServerMaxPlayers") then
									a8:AddSlider("ServerMaxPlayers", {
										Text = "Max Server Players",
										Default = ap.ServerMaxPlayers,
										Min = 1,
										Max = 100,
										Decimals = 0,
										Callback = function(v)
											ap.ServerMaxPlayers = _tn(v) or 100
										end,
									})
								end
								if aQ("ServerPick") then
									a8:AddDropdown("ServerPick", {
										Text = "Public Servers",
										Values = M4.Servers.BrowserLabels,
										Default = "Press Refresh Servers",
										Callback = function(v)
											ap.ServerPick = v
										end,
									})
								end
								a8:AddButtonRow({
									Text = "Refresh Servers",
									Func = function()
										_tks(function()
											local a9, a_ = a7.fetchPublicServers(
												aO("HopToMode", "Smallest") == "Fullest" and "Desc" or "Asc"
											)
											if a_ then
												aP("Servers", a_, 3, "Error")
											else
												aP("Servers", _ts(#a9) .. " servers found", 2.5, "Success")
											end
										end)
									end,
								}, {
									Text = "Join Selected",
									Func = function()
										a7.joinSelectedBrowserServer()
									end,
								})
								a8:AddButtonRow({
									Text = "Smart Server Hop",
									Func = function()
										_tks(function()
											a7.hopServer(aO("HopToMode", "Smallest"))
										end)
									end,
								}, {
									Text = "Rejoin Same Spot",
									Func = function()
										a7.rejoinSameSpot()
									end,
								})
								if aQ("HopTimerEnabled") then
									a8:AddToggle("HopTimerEnabled", {
										Text = "Server Hop Timer",
										Description = "Hops servers automatically when the countdown ends",
										Default = ap.HopTimerEnabled,
										Callback = function(v)
											ap.HopTimerEnabled = v
											if v then
												M4.Servers.HopTimerRemaining = (_tn(aO("HopTimerMinutes", 30)) or 30)
													* 60
											end
										end,
									})
								end
								if aQ("HopTimerMinutes") then
									a8:AddSlider("HopTimerMinutes", {
										Text = "Hop Timer Minutes",
										Default = ap.HopTimerMinutes,
										Min = 1,
										Max = 120,
										Decimals = 0,
										Suffix = "m",
										Callback = function(v)
											ap.HopTimerMinutes = _tn(v) or 30
											if aO("HopTimerEnabled", _F) then
												M4.Servers.HopTimerRemaining = ap.HopTimerMinutes * 60
											end
										end,
									})
								end
								if aQ("AutoSaveSpot") then
									a8:AddToggle("AutoSaveSpot", {
										Text = "Auto Save Spot on Hop/Rejoin",
										Default = ap.AutoSaveSpot,
										Callback = function(v)
											ap.AutoSaveSpot = v
										end,
									})
								end
								if aQ("ServerLinkInput") then
									a8:AddInput("ServerLinkInput", {
										Text = "Server Link / Job ID",
										Default = ap.ServerLinkInput,
										PlaceholderText = "Paste roblox server link or Job ID",
										Callback = function(v)
											ap.ServerLinkInput = _ts(v or "")
										end,
									})
								end
								a8:AddButtonRow({
									Text = "Join Link / ID",
									Func = function()
										a7.joinServerLink(aO("ServerLinkInput", ""))
									end,
								}, {
									Text = "Previous Server",
									Func = function()
										a7.rejoinPreviousServer()
									end,
								})
								a8:AddButtonRow({
									Text = "Copy Job ID",
									Func = function()
										a7.copyJobId()
									end,
								}, {
									Text = "Copy Server Link",
									Func = function()
										a7.copyServerLink()
									end,
								})
								a8:AddButtonRow({
									Text = "Copy Discord",
									Func = function()
										a7.copyDiscordInvite()
									end,
								}, {
									Text = "Unload Katalyst",
									Func = function()
										if am and type(am.Unload) == "function" then
											am:Unload()
										end
									end,
								})
							end
						end
						as.Helpers = a2
						as.EspEngine = a3
						as.MoveEngine = a4
						as.VisualEngine = a5
						as.ProtectEngine = a6
						as.ServerEngine = a7
						as.AddCustomESP = a3.addCustomTarget
						as.RemoveCustomESP = a3.removeCustomTarget
						as.ClearAllESP = a3.clearAll
						as.RefreshESPTargets = a3.refreshTargets
						as.CalculateBox = a3.calculateBox
						as.GetTrackedTargets = a3.listActiveNames
						as.TeleportTo = a4.teleportTo
						as.GlideTo = a4.glideTo
						as.CancelGlide = a4.cancelGlide
						as.TeleportToPlayer = a4.teleportToPlayer
						as.FindNearestTarget = a4.findNearestTarget
						as.SetSpectate = a4.setSpectate
						as.SetFullbright = function(a8)
							ap.Fullbright = a8 == _T
							a5.applyLightingStep()
						end
						as.SetNoFog = function(a8)
							ap.NoFog = a8 == _T
							a5.applyLightingStep()
						end
						as.ApplyFPSBoost = a5.applyFPSBoost
						as.RestoreVisuals = function()
							a5.restoreLighting()
							a5.restoreFPSBoost()
							a5.applyHidePlayers(_F)
							a5.set3DRendering(_F)
						end
						as.SendWebhook = a6.sendWebhook
						as.InstallAntiKick = a6.installAntiKick
						as.PulseAntiAFK = a6.pulseAntiAFK
						as.TakeCleanScreenshot = a6.takeCleanScreenshot
						as.FetchPublicServers = a7.fetchPublicServers
						as.HopServer = a7.hopServer
						as.RejoinSameSpot = a7.rejoinSameSpot
						as.JoinServerLink = a7.joinServerLink
						as.CopyJobId = a7.copyJobId
						as.CopyServerLink = a7.copyServerLink
						local a8 = ao.MiscTab
						if
							a8
							and am
							and am.Options
							and am.Options.HomeWelcomeLabel == nil
							and (not am.Toggles or am.Toggles.HomeWelcomeLabel == nil)
							and type(a8.AddGroupbox) == "function"
						then
							local a9 = a8:AddGroupbox("Welcome", "home")
							if a9 and type(a9.AddLabel) == "function" then
								a9:AddLabel("HomeWelcomeLabel", { Text = "Welcome to Katalyst" })
							end
						end
						aZ(function()
							for _, a9 in _ip(M4.ModConns) do
								if
									a9
									and (
										_tf(a9) == "RBXScriptConnection"
										or (type(a9) == "table" and type(a9.Disconnect) == "function")
									)
								then
									_pc(function()
										a9:Disconnect()
									end)
								end
							end
							table.clear(M4.ModConns)
						end)
					end
				end
			end)()
			if type(ak) == "function" then
				ak(aj)
			end
		end
		do
			local ak = (function()
				return function(al)
					local am = al.Library
					local an = al.Window
					local S = al.S
					local ao = al.safeCall
					local ap = al.CLEAN_SLUG
					local aq = al.RunService
						or (al.Services and al.Services.RunService)
						or _pc(function()
							return game:GetService("RunService")
						end) and game:GetService("RunService")
					local ar = {}
					if aq then
						_tin(
							ar,
							aq.Heartbeat:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, as in _ip(S.StepHooks or {}) do
									if type(as) == "function" then
										ao("StepHook_" .. _ts(i), as, dt)
									elseif type(as) == "table" and type(as.fn) == "function" then
										ao(as.name or ("StepHook_" .. _ts(i)), as.fn, dt)
									end
								end
							end)
						)
						_tin(
							ar,
							aq.RenderStepped:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, as in _ip(S.RenderHooks or {}) do
									if type(as) == "function" then
										ao("RenderHook_" .. _ts(i), as, dt)
									elseif type(as) == "table" and type(as.fn) == "function" then
										ao(as.name or ("RenderHook_" .. _ts(i)), as.fn, dt)
									end
								end
							end)
						)
					end
					am:OnUnload(function()
						S.Unloaded = _T
						for _, c in _ip(ar) do
							if c and c.Disconnect then
								_pc(function()
									c:Disconnect()
								end)
							end
						end
						table.clear(ar)
						for _, fn in _ip(S.UnloadHooks or {}) do
							if type(fn) == "function" then
								_pc(fn)
							end
						end
					end)
					am:CreateSettingsTab(an)
					am:TryAutoload("KatalystHub_" .. ap)
				end
			end)()
			if type(ak) == "function" then
				ak(aj)
			end
		end
	end
end
