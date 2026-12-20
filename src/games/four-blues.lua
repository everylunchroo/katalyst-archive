return function()
	return function(CTX)
		local e = game:GetService("Players")
		local m = game:GetService("ReplicatedStorage")
		local o = game:GetService("RunService")
		local u = game:GetService("TweenService")
		local A = game:GetService("UserInputService")
		local B = game:GetService("ProximityPromptService")
		local C = game:GetService("TeleportService")
		local D = game:GetService("HttpService")
		local E = game:GetService("Lighting")
		local F = game:GetService("VirtualUser")
		local G = game:GetService("VirtualInputManager")
		local H = e.LocalPlayer
		local I = CTX.ZeroUI()
		local J = "Four_Blues"
		local K = {
			MobFarm = _F,
			MobNames = {},
			MobOrder = "Nearest",
			MobFactions = {},
			MobMinLevel = 0,
			MobMaxLevel = 200,
			MobRange = 2000,
			FarmMode = "Behind",
			MobDist = 4,
			BossOffZ = 0,
			WaitUnder = _F,
			WaitDepth = 10,
			HealBelowPct = 35,
			HealToPct = 85,
			AutoSkills = _F,
			AutoFruitMoves = _F,
			AutoEat = _F,
			AutoQuest = _F,
			AutoDispatch = _F,
			AutoFish = _F,
			OxygenGuard = _F,
			AutoParry = _F,
			ParryEarly = 60,
			ParryDodge = _T,
			ParryFaceLock = _T,
			NoDashCooldown = _F,
			NoSlow = _F,
			Fly = _F,
			FlySpeed = 100,
			Speedhack = _F,
			SpeedhackSpeed = 65,
			InfiniteJump = _F,
			InfiniteJumpHeight = 50,
			JumpFix = _F,
			BunnyHop = _F,
			Noclip = _F,
			PlayerESPEnabled = _F,
			PlayerESPColor = _cr(0, 210, 255),
			MobESP = _F,
			MobESPBossColor = _cr(255, 195, 60),
			MobESPMaxDist = 1500,
			FruitESP = _F,
			FruitAlert = _F,
			WorldEsp_chests = _F,
			WorldEsp_travel = _F,
			WorldEsp_npcs = _F,
			ESPDist = 7520,
			ESPWhitelist = "",
			NearbyNotifier = _F,
			NearbyDist = 500,
			KickNearby = _F,
			KickNearbyDist = 50,
			InstantPrompts = _F,
			NoKillbricks = _F,
			AntiVoid = _F,
			AntiRagdoll = _F,
			AntiFling = _F,
			FullBright = _F,
			NoFog = _F,
			FOVChanger = _F,
			FOV = 70,
			InfZoom = _F,
			PotatoMode = _F,
			AntiAFK = _F,
		}
		local L = {}
		local M = {}
		local N = {}
		local O = {}
		local P = { FlyBV = nil, FlyBG = nil, VoidFloor = nil, Lighting = nil, FOV = nil, MaxZoom = nil }
		local function Q(R, fn, ...)
			local ok, T = _pc(fn, ...)
			if not ok and not M[R] then
				M[R] = _T
				warn("[KatalystHub:" .. J .. "] " .. _ts(R) .. ": " .. _ts(T))
			end
			return ok, T
		end
		local function R(T)
			local U = L[T]
			if U then
				if _tf(U) == "RBXScriptConnection" or (type(U) == "table" and type(U.Disconnect) == "function") then
					_pc(function()
						U:Disconnect()
					end)
				end
				L[T] = nil
			end
		end
		local function T(U, V, fn)
			R(U)
			K[U] = _T
			_tks(function()
				while K[U] and not I.Unloaded do
					Q("Loop:" .. U, fn)
					_tkw(V)
				end
			end)
		end
		local function U()
			return H and H.Character
		end
		local function V(W)
			local X = W or U()
			return X and X:FindFirstChild("HumanoidRootPart")
		end
		local function W(X)
			local Y = X or U()
			return Y and Y:FindFirstChildOfClass("Humanoid")
		end
		local function X(Y, ...)
			for _, Z in _ip(m:GetDescendants()) do
				if Z:IsA("RemoteEvent") then
					local aa = Z.Name:lower()
					for _, kw in _ip(Y) do
						if aa:find(kw, 1, _T) then
							Q("Fire:" .. Z.Name, Z.FireServer, Z, ...)
							return _T
						end
					end
				elseif Z:IsA("RemoteFunction") then
					local aa = Z.Name:lower()
					for _, kw in _ip(Y) do
						if aa:find(kw, 1, _T) then
							local ab = { ... }
							Q("Invoke:" .. Z.Name, function()
								Z:InvokeServer(table.unpack(ab))
							end)
							return _T
						end
					end
				end
			end
			return _F
		end
		local function Y()
			local Z = {}
			local aa = workspace:FindFirstChild("Entities") or workspace
			for _, ab in _ip(aa:GetChildren()) do
				if ab:IsA("Model") and not e:GetPlayerFromCharacter(ab) then
					local ac = ab:FindFirstChildOfClass("Humanoid")
					local ad = ab:FindFirstChild("HumanoidRootPart")
					if ac and ad and ac.Health > 0 then
						_tin(Z, ab)
					end
				end
			end
			return Z
		end
		local function Z()
			local aa = {}
			for _, ab in _ip(Y()) do
				aa[ab.Name] = _T
			end
			local ab = {}
			for k in _pr(aa) do
				_tin(ab, k)
			end
			table.sort(ab)
			O = ab
			if I.Options.MobNames and I.Options.MobNames.SetValues then
				I.Options.MobNames:SetValues(ab)
			end
			return ab
		end
		local function aa()
			local ab = V()
			if not ab then
				return nil
			end
			local ac = K.MobNames and next(K.MobNames) ~= nil
			local ad = K.MobFactions and next(K.MobFactions) ~= nil
			local ae, af = nil, nil
			for _, ag in _ip(Y()) do
				local ah = ag:FindFirstChildOfClass("Humanoid")
				local ai = ag:FindFirstChild("HumanoidRootPart")
				if ah and ai then
					local aj = (ai.Position - ab.Position).Magnitude
					local ak = _tn(ag:GetAttribute("MobLevel")) or 0
					local al = ag:GetAttribute("Faction")
					local ok = aj <= K.MobRange and ak >= K.MobMinLevel and ak <= K.MobMaxLevel
					if ok and ac and not K.MobNames[ag.Name] then
						ok = _F
					end
					if ok and ad and (not al or not K.MobFactions[al]) then
						ok = _F
					end
					if ok then
						local am
						if K.MobOrder == "Lowest Health" then
							am = ah.Health
						elseif K.MobOrder == "Lowest Level" then
							am = ak
						elseif K.MobOrder == "Highest Level" then
							am = -ak
						else
							am = aj
						end
						if not af or am < af then
							af = am
							ae = ag
						end
					end
				end
			end
			return ae
		end
		local function ab(ac)
			local ad = V()
			if not ad or not ac then
				return
			end
			local ae = (ad.Position - ac.Position).Magnitude
			if ae > 25 then
				local af = _mc(ae / 135, 0.06, 2.5)
				local tw = u:Create(ad, _tw(af, Enum.EasingStyle.Linear), { CFrame = ac })
				tw:Play()
				tw.Completed:Wait()
			else
				ad.CFrame = ac
			end
		end
		local function ac(ad)
			if not ad then
				return nil
			end
			if K.FarmMode == "In Front" then
				return ad.CFrame * _cf(0, 0, -K.MobDist) * _ca(0, math.pi, 0)
			elseif K.FarmMode == "Above" then
				return _cf(ad.Position + _vn(0, K.MobDist + 4, 0), ad.Position)
			elseif K.FarmMode == "Below" then
				return _cf(ad.Position + _vn(0, -(K.MobDist + 4), 0), ad.Position)
			end
			return ad.CFrame * _cf(0, 0, K.MobDist + K.BossOffZ)
		end
		local function ad()
			Q("ClickM1", function()
				F:CaptureController()
				F:ClickButton1(_v2(0, 0))
			end)
			if K.AutoSkills then
				for _, k in _ip({ Enum.KeyCode.Z, Enum.KeyCode.X, Enum.KeyCode.C }) do
					Q("SkillKey", function()
						G:SendKeyEvent(_T, k, _F, game)
						G:SendKeyEvent(_F, k, _F, game)
					end)
				end
			end
		end
		local function ae(af)
			if #K.ESPWhitelist == 0 then
				return _F
			end
			local ag = af:lower()
			for ah in K.ESPWhitelist:gmatch("[^,]+") do
				local ai = ah:match("^%s*(.-)%s*$"):lower()
				if #ai > 0 and ai == ag then
					return _T
				end
			end
			return _F
		end
		local function af(ag)
			local ah = N[ag]
			if ah then
				for _, ai in _ip(ah) do
					if ai and ai.Parent then
						_pc(function()
							ai:Destroy()
						end)
					end
				end
				N[ag] = nil
			end
		end
		local function ag(ah)
			for ai in _pr(N) do
				if ai:sub(1, #ah) == ah then
					af(ai)
				end
			end
		end
		local function ah(ai, aj, ak, al)
			if not aj or not aj.Parent then
				af(ai)
				return
			end
			local am = N[ai]
			if not am then
				local bb = _iw("BillboardGui")
				bb.Name = "ZeroFB_" .. ai
				bb.AlwaysOnTop = _T
				bb.Size = _uo(180, 36)
				bb.StudsOffset = _vn(0, 3, 0)
				bb.Adornee = aj
				bb.Parent = aj
				local an = _iw("TextLabel")
				an.Size = _us(1, 1)
				an.BackgroundTransparency = 1
				an.Font = Enum.Font.GothamBold
				an.TextSize = 13
				an.TextStrokeTransparency = 0.2
				an.TextColor3 = al
				an.Text = ak
				an.Parent = bb
				N[ai] = { bb }
			else
				local bb = am[1]
				if bb and bb.Parent then
					local an = bb:FindFirstChildOfClass("TextLabel")
					if an then
						an.Text = ak
						an.TextColor3 = al
					end
				end
			end
		end
		local function ai()
			Q("ServerHop", function()
				local aj =
					_sf("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100", game.PlaceId)
				local ok, ak = _pc(game.HttpGet, game, aj)
				if ok and type(ak) == "string" then
					local al = D:JSONDecode(ak)
					for _, am in _ip((type(al) == "table" and al.data) or {}) do
						if am.id ~= game.JobId and (am.playing or 0) < (am.maxPlayers or 100) then
							C:TeleportToPlaceInstance(game.PlaceId, am.id, H)
							return
						end
					end
				end
				I:Notify({ Title = "Server Hop", Description = "No open server found", Time = 4 })
			end)
		end
		local aj = {}
		local ak = I:CreateWindow({
			Title = "KATALYST",
			SubTitle = "FOUR BLUES",
			ConfigFolder = "KatalystHub_Four_Blues",
			Width = 760,
			Height = 520,
			Keybind = Enum.KeyCode.RightControl,
		})
		ak:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"Clean Luau rewrite over shared KatalystUI module",
				"Mob Farm with faction/level/order filters, underground wait & sky heal",
				"Auto Quest, Dispatch, Fishing, Auto Parry & Dodge Unblockables",
				"Full Movement, Player/Mob/Fruit/Chest ESP & Server Safety",
			},
		})
		local al = ak:AddCategory("Farming & Combat")
		local am = al:AddTab("Mob Farm", "swords")
		aj.MobTab = am
		local an = al:AddTab("Quests & Parry", "shield")
		aj.QuestTab = an
		local ao = ak:AddCategory("Player & Visuals")
		local ap = ao:AddTab("Movement", "plane")
		aj.MoveTab = ap
		local aq = ao:AddTab("ESP", "eye")
		aj.EspTab = aq
		local ar = ao:AddTab("Safety & Utility", "wrench")
		aj.UtilTab = ar
		do
			local as = am:AddGroupbox("Farm", "swords")
			as:AddToggle("MobFarm", {
				Text = "Mob Farm",
				Description = "Hunts entities matching your filters below",
				Default = _F,
				Callback = function(at)
					if at then
						T("MobFarm", 0.16, function()
							local au = W()
							local av = V()
							if not au or not av or au.Health <= 0 then
								return
							end
							if au.MaxHealth > 0 and (au.Health / au.MaxHealth) * 100 <= K.HealBelowPct then
								av.CFrame = av.CFrame + _vn(0, 120, 0)
								return
							end
							local aw = aa()
							if aw then
								local r = aw:FindFirstChild("HumanoidRootPart")
								if r then
									ab(ac(r))
									ad()
								end
							elseif K.WaitUnder then
								av.CFrame = _cf(av.Position.X, av.Position.Y - K.WaitDepth, av.Position.Z)
							end
						end)
					else
						K.MobFarm = _F
						R("MobFarm")
					end
				end,
			})
			as:AddDropdown("MobNames", {
				Text = "Mobs",
				Description = "Leave empty for all",
				Values = O,
				Default = {},
				Multi = _T,
				Callback = function(v)
					K.MobNames = type(v) == "table" and v or {}
				end,
			})
			as:AddButton({
				Text = "Refresh Mobs",
				Description = "Lists the mobs around now",
				Callback = function()
					Z()
				end,
			})
			as:AddDropdown("FarmMode", {
				Text = "Position",
				Values = { "Behind", "In Front", "Above", "Below" },
				Default = "Behind",
				Callback = function(v)
					if type(v) == "string" then
						K.FarmMode = v
					end
				end,
			})
			as:AddSlider("MobDist", {
				Text = "Distance",
				Default = 4,
				Min = 1,
				Max = 20,
				Decimals = 1,
				Suffix = " studs",
				Callback = function(v)
					K.MobDist = _tn(v) or 4
				end,
			})
			as:AddToggle("AutoSkills", {
				Text = "Auto Skills",
				Default = _F,
				Callback = function(v)
					K.AutoSkills = v
				end,
			})
		end
		do
			local as = am:AddGroupbox("Targets & Stealth", "crosshair")
			as:AddDropdown("MobOrder", {
				Text = "Go For",
				Values = { "Nearest", "Lowest Health", "Lowest Level", "Highest Level" },
				Default = "Nearest",
				Callback = function(v)
					if type(v) == "string" then
						K.MobOrder = v
					end
				end,
			})
			as:AddDropdown("MobFactions", {
				Text = "Factions",
				Description = "Leave empty for both",
				Values = { "Pirate", "Marine" },
				Default = {},
				Multi = _T,
				Callback = function(v)
					K.MobFactions = type(v) == "table" and v or {}
				end,
			})
			as:AddSlider("MobMinLevel", {
				Text = "Min Level",
				Default = 0,
				Min = 0,
				Max = 200,
				Decimals = 0,
				Callback = function(v)
					K.MobMinLevel = _tn(v) or 0
				end,
			})
			as:AddSlider("MobMaxLevel", {
				Text = "Max Level",
				Default = 200,
				Min = 0,
				Max = 200,
				Decimals = 0,
				Callback = function(v)
					K.MobMaxLevel = _tn(v) or 200
				end,
			})
			as:AddSlider("MobRange", {
				Text = "Range",
				Default = 2000,
				Min = 50,
				Max = 5000,
				Decimals = 0,
				Suffix = " studs",
				Callback = function(v)
					K.MobRange = _tn(v) or 2000
				end,
			})
			as:AddToggle("WaitUnder", {
				Text = "Wait Underground",
				Default = _F,
				Callback = function(v)
					K.WaitUnder = v
				end,
			})
			as:AddSlider("HealBelowPct", {
				Text = "Heal Below %",
				Default = 35,
				Min = 5,
				Max = 90,
				Decimals = 0,
				Suffix = "%",
				Callback = function(v)
					K.HealBelowPct = _tn(v) or 35
				end,
			})
		end
		do
			local as = an:AddGroupbox("Quests, Dispatch & Fishing", "scroll")
			as:AddToggle("AutoQuest", {
				Text = "Auto Story Quest",
				Default = _F,
				Callback = function(at)
					if at then
						T("AutoQuest", 2.0, function()
							X({ "quest", "accept", "story" })
						end)
					else
						K.AutoQuest = _F
						R("AutoQuest")
					end
				end,
			})
			as:AddToggle("AutoDispatch", {
				Text = "Auto Dispatch Missions",
				Default = _F,
				Callback = function(at)
					if at then
						T("AutoDispatch", 2.5, function()
							X({ "dispatch", "mission" })
						end)
					else
						K.AutoDispatch = _F
						R("AutoDispatch")
					end
				end,
			})
			as:AddToggle("AutoFish", {
				Text = "Auto Fish",
				Default = _F,
				Callback = function(at)
					if at then
						T("AutoFish", 0.5, function()
							X({ "fish", "reel", "cast" })
						end)
					else
						K.AutoFish = _F
						R("AutoFish")
					end
				end,
			})
		end
		do
			local as = an:AddGroupbox("Auto Parry", "shield")
			as:AddToggle("AutoParry", {
				Text = "Auto Parry",
				Description = "Parries nearby incoming swings",
				Default = _F,
				Callback = function(at)
					if at then
						T("AutoParry", 0.08, function()
							local au = V()
							if not au then
								return
							end
							for _, av in _ip(e:GetPlayers()) do
								if av ~= H and av.Character then
									local r = av.Character:FindFirstChild("HumanoidRootPart")
									if r and (r.Position - au.Position).Magnitude <= 14 then
										if av.Character:GetAttribute("Attacking") then
											if K.ParryFaceLock then
												au.CFrame = _CF.lookAt(
													au.Position,
													_vn(r.Position.X, au.Position.Y, r.Position.Z)
												)
											end
											G:SendKeyEvent(_T, Enum.KeyCode.F, _F, game)
											_tkw(0.12)
											G:SendKeyEvent(_F, Enum.KeyCode.F, _F, game)
											break
										end
									end
								end
							end
						end)
					else
						K.AutoParry = _F
						R("AutoParry")
					end
				end,
			})
			as:AddToggle("ParryFaceLock", {
				Text = "Face Attacker",
				Default = _T,
				Callback = function(v)
					K.ParryFaceLock = v
				end,
			})
			as:AddToggle("NoDashCooldown", {
				Text = "No Dash Cooldown",
				Default = _F,
				Callback = function(at)
					K.NoDashCooldown = at
					R("NoDashCooldown")
					if at then
						L.NoDashCooldown = o.Heartbeat:Connect(function()
							local au = U()
							if au then
								au:SetAttribute("DashCooldown", 0)
							end
						end)
					end
				end,
			})
		end
		do
			local as = ap:AddGroupbox("Fly, Speed & Jump", "plane")
			local at = as:AddToggle("Fly", {
				Text = "Fly",
				Default = _F,
				Callback = function(au)
					K.Fly = au
					R("Fly")
					if P.FlyBV then
						P.FlyBV:Destroy()
						P.FlyBV = nil
					end
					if P.FlyBG then
						P.FlyBG:Destroy()
						P.FlyBG = nil
					end
					local av = W()
					if av then
						av.PlatformStand = _F
					end
					if au then
						L.Fly = o.RenderStepped:Connect(function()
							local aw = V()
							local h = W()
							local ax = workspace.CurrentCamera
							if not aw or not h or not ax then
								return
							end
							if not P.FlyBV or not P.FlyBV.Parent then
								local bv = _iw("BodyVelocity")
								bv.MaxForce = _vn(1e5, 1e5, 1e5)
								bv.Parent = aw
								P.FlyBV = bv
							end
							if not P.FlyBG or not P.FlyBG.Parent then
								local bg = _iw("BodyGyro")
								bg.MaxTorque = _vn(1e5, 1e5, 1e5)
								bg.P = 9000
								bg.Parent = aw
								P.FlyBG = bg
							end
							h.PlatformStand = _T
							local ay = _V3.zero
							if A:IsKeyDown(Enum.KeyCode.W) then
								ay += ax.CFrame.LookVector
							end
							if A:IsKeyDown(Enum.KeyCode.S) then
								ay -= ax.CFrame.LookVector
							end
							if A:IsKeyDown(Enum.KeyCode.D) then
								ay += ax.CFrame.RightVector
							end
							if A:IsKeyDown(Enum.KeyCode.A) then
								ay -= ax.CFrame.RightVector
							end
							if A:IsKeyDown(Enum.KeyCode.Space) then
								ay += _vn(0, 1, 0)
							end
							if A:IsKeyDown(Enum.KeyCode.LeftShift) then
								ay -= _vn(0, 1, 0)
							end
							P.FlyBV.Velocity = ay.Magnitude > 0 and ay.Unit * K.FlySpeed or _V3.zero
							P.FlyBG.CFrame = ax.CFrame
						end)
					end
				end,
			})
			I:BindKeybind(at, { Default = Enum.KeyCode.Y })
			as:AddSlider("FlySpeed", {
				Text = "Fly Speed",
				Default = 100,
				Min = 20,
				Max = 400,
				Decimals = 0,
				Callback = function(v)
					K.FlySpeed = _tn(v) or 100
				end,
			})
			local au = as:AddToggle("Speedhack", {
				Text = "Speedhack",
				Default = _F,
				Callback = function(av)
					K.Speedhack = av
					R("Speedhack")
					local aw = W()
					if av then
						L.Speedhack = o.Heartbeat:Connect(function()
							local h = W()
							if h then
								h.WalkSpeed = K.SpeedhackSpeed
							end
						end)
					elseif aw then
						aw.WalkSpeed = 16
					end
				end,
			})
			I:BindKeybind(au, { Default = Enum.KeyCode.N })
			as:AddSlider("SpeedhackSpeed", {
				Text = "Speed",
				Default = 65,
				Min = 16,
				Max = 250,
				Decimals = 0,
				Callback = function(v)
					K.SpeedhackSpeed = _tn(v) or 65
				end,
			})
			local av = as:AddToggle("InfiniteJump", {
				Text = "Infinite Jump",
				Default = _F,
				Callback = function(aw)
					K.InfiniteJump = aw
					R("InfiniteJump")
					if aw then
						L.InfiniteJump = A.JumpRequest:Connect(function()
							local ax = V()
							if ax then
								ax.AssemblyLinearVelocity =
									_vn(ax.AssemblyLinearVelocity.X, K.InfiniteJumpHeight, ax.AssemblyLinearVelocity.Z)
							end
						end)
					end
				end,
			})
			I:BindKeybind(av, { Default = Enum.KeyCode.H })
			local aw = as:AddToggle("Noclip", {
				Text = "Noclip",
				Default = _F,
				Callback = function(ax)
					K.Noclip = ax
					R("Noclip")
					if ax then
						L.Noclip = o.Stepped:Connect(function()
							local ay = U()
							if ay then
								for _, p in _ip(ay:GetDescendants()) do
									if p:IsA("BasePart") then
										p.CanCollide = _F
									end
								end
							end
						end)
					else
						local ay = U()
						if ay then
							for _, p in _ip(ay:GetDescendants()) do
								if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
									p.CanCollide = _T
								end
							end
						end
					end
				end,
			})
			I:BindKeybind(aw, { Default = Enum.KeyCode.T })
		end
		do
			local as = aq:AddGroupbox("Player, Mob & Fruit ESP", "eye")
			as:AddToggle("PlayerESPEnabled", {
				Text = "Player ESP",
				Default = _F,
				Callback = function(at)
					K.PlayerESPEnabled = at
					if at then
						T("PlayerESPEnabled", 0.3, function()
							local au = V()
							if not au then
								return
							end
							for _, av in _ip(e:GetPlayers()) do
								if av ~= H and av.Character and not ae(av.Name) then
									local r = av.Character:FindFirstChild("HumanoidRootPart")
									local h = av.Character:FindFirstChildOfClass("Humanoid")
									if r and h and h.Health > 0 then
										local aw = _mf((r.Position - au.Position).Magnitude)
										if aw <= K.ESPDist then
											ah(
												"plr_" .. av.UserId,
												av.Character,
												_sf("%s [%dm] (%d)", av.DisplayName, aw, _mf(h.Health)),
												K.PlayerESPColor
											)
										end
									end
								end
							end
						end)
					else
						R("PlayerESPEnabled")
						ag("plr_")
					end
				end,
			})
			as:AddInput("ESPWhitelist", {
				Text = "ESP Whitelist",
				Placeholder = "name1, name2",
				Callback = function(v)
					K.ESPWhitelist = _ts(v or "")
				end,
			})
			as:AddToggle("MobESP", {
				Text = "Mob ESP",
				Default = _F,
				Callback = function(at)
					K.MobESP = at
					if at then
						T("MobESP", 0.4, function()
							local au = V()
							if not au then
								return
							end
							for _, av in _ip(Y()) do
								local r = av:FindFirstChild("HumanoidRootPart")
								local h = av:FindFirstChildOfClass("Humanoid")
								if r and h then
									local aw = _mf((r.Position - au.Position).Magnitude)
									if aw <= K.MobESPMaxDist then
										local ax = _tn(av:GetAttribute("MobLevel")) or 0
										ah(
											"mob_" .. _ts(av:GetDebugId()),
											av,
											_sf("%s [Lv.%d] [%dm]", av.Name, ax, aw),
											K.MobESPBossColor
										)
									end
								end
							end
						end)
					else
						R("MobESP")
						ag("mob_")
					end
				end,
			})
			as:AddToggle("FruitESP", {
				Text = "Fruit ESP",
				Description = "Marks fruits through walls",
				Default = _F,
				Callback = function(at)
					K.FruitESP = at
					if at then
						T("FruitESP", 0.8, function()
							local au = V()
							if not au then
								return
							end
							for _, av in _ip(workspace:GetDescendants()) do
								if (av:IsA("Tool") or av:IsA("Model")) and av.Name:lower():find("fruit", 1, _T) then
									local aw = av:FindFirstChild("Handle") or av:FindFirstChildWhichIsA("BasePart")
									if aw then
										local ax = _mf((aw.Position - au.Position).Magnitude)
										ah(
											"fruit_" .. _ts(av:GetDebugId()),
											av,
											_sf("%s [%dm]", av.Name, ax),
											_cr(255, 110, 220)
										)
									end
								end
							end
						end)
					else
						R("FruitESP")
						ag("fruit_")
					end
				end,
			})
		end
		do
			local as = ar:AddGroupbox("Safety & Server", "shield-check")
			as:AddToggle("NearbyNotifier", {
				Text = "Nearby Alert",
				Default = _F,
				Callback = function(at)
					if at then
						local au = 0
						T("NearbyNotifier", 1.0, function()
							local av = V()
							if not av then
								return
							end
							for _, aw in _ip(e:GetPlayers()) do
								if aw ~= H and aw.Character then
									local r = aw.Character:FindFirstChild("HumanoidRootPart")
									if r and (r.Position - av.Position).Magnitude <= K.NearbyDist then
										if
											K.KickNearby and (r.Position - av.Position).Magnitude <= K.KickNearbyDist
										then
											H:Kick("Katalyst: Nearby player (" .. aw.Name .. ")")
											return
										end
										if os.clock() - au > 8 then
											au = os.clock()
											I:Notify({ Title = "Nearby Alert", Description = aw.Name .. " is nearby", Time = 3 })
										end
										break
									end
								end
							end
						end)
					else
						K.NearbyNotifier = _F
						R("NearbyNotifier")
					end
				end,
			})
			as:AddToggle("KickNearby", {
				Text = "Kick Nearby",
				Default = _F,
				Callback = function(v)
					K.KickNearby = v
				end,
			})
			as:AddToggle("AntiVoid", {
				Text = "Anti Void",
				Default = _F,
				Callback = function(at)
					K.AntiVoid = at
					if at then
						if not P.VoidFloor then
							local p = _iw("Part")
							p.Name = "ZeroFB_VoidFloor"
							p.Anchored = _T
							p.CanCollide = _T
							p.Transparency = 1
							p.Size = _vn(2048, 4, 2048)
							p.Position = _vn(0, -120, 0)
							p.Parent = workspace
							P.VoidFloor = p
						end
					elseif P.VoidFloor then
						P.VoidFloor:Destroy()
						P.VoidFloor = nil
					end
				end,
			})
			as:AddToggle("InstantPrompts", {
				Text = "Instant Prompts",
				Default = _F,
				Callback = function(at)
					K.InstantPrompts = at
					R("InstantPrompts")
					if at then
						L.InstantPrompts = B.PromptButtonHoldBegan:Connect(function(au)
							if au and type(fireproximityprompt) == "function" then
								Q("InstantPrompt", fireproximityprompt, au)
							end
						end)
					end
				end,
			})
			as:AddToggle("FullBright", {
				Text = "FullBright",
				Default = _F,
				Callback = function(at)
					K.FullBright = at
					if at then
						P.Lighting = { Brightness = E.Brightness, FogEnd = E.FogEnd, GlobalShadows = E.GlobalShadows }
						E.Brightness = 2
						E.FogEnd = 1e6
						E.GlobalShadows = _F
					elseif P.Lighting then
						E.Brightness = P.Lighting.Brightness
						E.FogEnd = P.Lighting.FogEnd
						E.GlobalShadows = P.Lighting.GlobalShadows
						P.Lighting = nil
					end
				end,
			})
			as:AddToggle("AntiAFK", {
				Text = "Anti AFK",
				Default = _F,
				Callback = function(at)
					K.AntiAFK = at
					R("AntiAFK")
					if at and H and H.Idled then
						L.AntiAFK = H.Idled:Connect(function()
							Q("AntiAFK", function()
								F:CaptureController()
								F:ClickButton2(_v2(0, 0))
							end)
						end)
					end
				end,
			})
			as:AddButton({
				Text = "Rejoin Server",
				Callback = function()
					Q("Rejoin", function()
						C:TeleportToPlaceInstance(game.PlaceId, game.JobId, H)
					end)
				end,
			})
			as:AddButton({ Text = "Server Hop", Callback = ai })
		end
		I:OnUnload(function()
			for k in _pr(K) do
				if type(K[k]) == "boolean" then
					K[k] = _F
				end
			end
			for as in _pr(L) do
				R(as)
			end
			for as in _pr(N) do
				af(as)
			end
			if P.FlyBV then
				P.FlyBV:Destroy()
				P.FlyBV = nil
			end
			if P.FlyBG then
				P.FlyBG:Destroy()
				P.FlyBG = nil
			end
			if P.VoidFloor then
				P.VoidFloor:Destroy()
				P.VoidFloor = nil
			end
			local h = W()
			if h then
				h.PlatformStand = _F
				h.WalkSpeed = 16
			end
			if P.Lighting then
				E.Brightness = P.Lighting.Brightness
				E.FogEnd = P.Lighting.FogEnd
				E.GlobalShadows = P.Lighting.GlobalShadows
				P.Lighting = nil
			end
		end)
		local S =
			{ Unloaded = _F, Connections = L, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = K }
		local function as(at, au)
			if type(K) == "table" and K[at] ~= nil then
				return K[at]
			end
			local av = I and I.Flags or {}
			if av[at] ~= nil then
				return av[at]
			end
			local aw = I and I.Options and I.Options[at]
			if type(aw) == "table" and aw.Value ~= nil then
				return aw.Value
			end
			return au
		end
		local at = {
			CLEAN_SLUG = J,
			Library = I,
			Window = ak,
			Tabs = aj,
			S = S,
			safeCall = Q,
			getFlag = as,
			Players = e,
			ReplicatedStorage = m,
			RunService = o,
			TweenService = u,
			UserInputService = A,
			ProximityPromptService = B,
			TeleportService = C,
			HttpService = D,
			Lighting = E,
			VirtualUser = F,
			VirtualInputManager = G,
			LocalPlayer = H,
			State = K,
			Connections = L,
			WarnedTags = M,
			EspObjects = N,
			MobListCache = O,
			SavedOriginals = P,
			clearConnection = R,
			startWorkerLoop = T,
			getCharacter = U,
			getRoot = V,
			getHumanoid = W,
			fireMatchingRemote = X,
			collectEntities = Y,
			refreshMobKinds = Z,
			selectMobTarget = aa,
			moveToCFrame = ab,
			computeAttackCF = ac,
			performSwing = ad,
			isWhitelisted = ae,
			clearEspEntry = af,
			clearEspPrefix = ag,
			upsertEsp = ah,
			serverHop = ai,
			MainCat = al,
			MobTab = am,
			QuestTab = an,
			MiscCat = ao,
			MoveTab = ap,
			EspTab = aq,
			UtilTab = ar,
		}
		do
			local au = (function()
				return function(av)
					assert(type(av) == "table", "[Four_Blues:01] ctx table required")
					local aw = av.Library
					local ax = av.Window
					local ay = av.Tabs or {}
					local S = av.S or {}
					local az = av.State or (S and S.State) or {}
					local aA = av.Connections or (S and S.Connections) or {}
					local aB = av.WarnedTags or {}
					local aC = av.EspObjects or {}
					local aD = av.MobListCache or {}
					local aE = av.SavedOriginals or {}
					local aF = av.CLEAN_SLUG or "Four_Blues"
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					S.Hooks = S.Hooks or {}
					S.Remotes = S.Remotes or {}
					S.Data = S.Data or {}
					S.Framework = S.Framework or {}
					local aG = av.safeCall
						or function(aH, fn, ...)
							local ok, aI = _pc(fn, ...)
							if not ok and not aB[aH] then
								aB[aH] = _T
								warn("[KatalystHub:" .. _ts(aF) .. "] " .. _ts(aH) .. ": " .. _ts(aI))
							end
							return ok, aI
						end
					local aH = av.getFlag
						or function(aI, aJ)
							if type(az) == "table" and az[aI] ~= nil then
								return az[aI]
							end
							if aw and type(aw.Flags) == "table" and aw.Flags[aI] ~= nil then
								return aw.Flags[aI]
							end
							if aw and type(aw.Options) == "table" and type(aw.Options[aI]) == "table" then
								if aw.Options[aI].Value ~= nil then
									return aw.Options[aI].Value
								end
							end
							if aw and type(aw.Toggles) == "table" and type(aw.Toggles[aI]) == "table" then
								if aw.Toggles[aI].Value ~= nil then
									return aw.Toggles[aI].Value
								end
							end
							return aJ
						end
					local aI = av.clearConnection
						or function(aJ)
							local aK = aA[aJ]
							if aK then
								if
									_tf(aK) == "RBXScriptConnection"
									or (type(aK) == "table" and type(aK.Disconnect) == "function")
								then
									_pc(function()
										aK:Disconnect()
									end)
								end
								aA[aJ] = nil
							end
						end
					local aJ = av.startWorkerLoop
						or function(aK, aL, fn)
							aI(aK)
							az[aK] = _T
							_tks(function()
								while az[aK] and not (aw and aw.Unloaded) and not S.Unloaded do
									aG("Loop:" .. _ts(aK), fn)
									_tkw(aL)
								end
							end)
						end
					local aK = av.RemotesExt or {}
					local aL = av.HooksExt or {}
					local aM = av.DataExt or {}
					local aN = av.FrameworkExt or {}
					local aO = av.BluesCore or {}
					local aP = av.Exec or {}
					av.RemotesExt = aK
					av.Remotes = av.Remotes or aK
					av.HooksExt = aL
					av.Hooks = av.Hooks or aL
					av.DataExt = aM
					av.FrameworkExt = aN
					av.BluesCore = aO
					av.Exec = aP
					local aQ = ay.MobTab or av.MobTab
					local aR = ay.QuestTab or av.QuestTab
					local aS = ay.MoveTab or av.MoveTab
					local aT = ay.EspTab or av.EspTab
					local aU = ay.UtilTab or av.UtilTab
					local aV
					local aW
					local aX
					local aY
					local aZ
					local a0
					local a1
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
					do
						aW = function()
							local gg = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(gg) == "function" then
								local ok, bc = _pc(gg)
								if ok and type(bc) == "table" then
									return bc
								end
							end
							return type(av.genv) == "table" and av.genv or nil
						end
						local bc = aW()
						aV = function(bd)
							if type(aP) == "table" and _rg(aP, bd) ~= nil then
								return _rg(aP, bd)
							end
							if type(bc) == "table" then
								local gv = _rg(bc, bd)
								if gv ~= nil then
									return gv
								end
							end
							if type(_G) == "table" then
								local g = _rg(_G, bd)
								if g ~= nil then
									return g
								end
							end
							return nil
						end
						local function bd(be)
							if type(debug) == "table" then
								local dv = _rg(debug, be)
								if dv ~= nil then
									return dv
								end
							end
							return aV(be)
						end
						local be = {
							"writefile",
							"readfile",
							"isfile",
							"makefolder",
							"isfolder",
							"delfile",
							"listfiles",
							"getcustomasset",
							"getsynasset",
							"loadstring",
							"hookmetamethod",
							"hookfunction",
							"replaceclosure",
							"detourfunction",
							"restorefunction",
							"getnamecallmethod",
							"newcclosure",
							"checkcaller",
							"islclosure",
							"iscclosure",
							"getconnections",
							"cloneref",
							"clonereference",
							"gethui",
							"setclipboard",
							"toclipboard",
							"getclipboard",
							"setfpscap",
							"request",
							"http_request",
							"getrawmetatable",
							"setreadonly",
							"isreadonly",
							"getgc",
							"filtergc",
							"getnilinstances",
							"gethiddenproperty",
							"sethiddenproperty",
							"getthreadidentity",
							"getidentity",
							"setthreadidentity",
							"set_thread_identity",
							"setthreadcontext",
							"getcallingscript",
							"getscriptclosure",
							"getrenv",
							"getsenv",
							"fireproximityprompt",
							"firetouchinterest",
							"fireclickdetector",
							"firesignal",
							"replicatesignal",
							"queue_on_teleport",
							"queueonteleport",
							"identifyexecutor",
							"getexecutorname",
							"Drawing",
						}
						for _, bf in _ip(be) do
							if _rg(aP, bf) == nil then
								local bh = aV(bf)
								if bh ~= nil then
									aP[bf] = bh
								end
							end
						end
						if _rg(aP, "hookfunction") == nil then
							aP.hookfunction = _rg(aP, "replaceclosure") or _rg(aP, "detourfunction")
						end
						if _rg(aP, "cloneref") == nil then
							aP.cloneref = _rg(aP, "clonereference") or function(bf)
								return bf
							end
						end
						if _rg(aP, "newcclosure") == nil then
							aP.newcclosure = function(fn)
								return fn
							end
						end
						if _rg(aP, "checkcaller") == nil then
							aP.checkcaller = function()
								return _F
							end
						end
						if _rg(aP, "islclosure") == nil then
							aP.islclosure = function()
								return _T
							end
						end
						if _rg(aP, "iscclosure") == nil then
							aP.iscclosure = function()
								return _F
							end
						end
						if _rg(aP, "getthreadidentity") == nil then
							aP.getthreadidentity = _rg(aP, "getidentity")
						end
						if _rg(aP, "setthreadidentity") == nil then
							aP.setthreadidentity = _rg(aP, "set_thread_identity") or _rg(aP, "setthreadcontext")
						end
						if _rg(aP, "getcustomasset") == nil then
							aP.getcustomasset = _rg(aP, "getsynasset")
						end
						if _rg(aP, "queue_on_teleport") == nil then
							aP.queue_on_teleport = _rg(aP, "queueonteleport")
						end
						if _rg(aP, "setclipboard") == nil then
							aP.setclipboard = _rg(aP, "toclipboard")
						end
						if _rg(aP, "request") == nil then
							local bf = aV("syn")
							local bh = aV("http")
							local bi = aV("fluxus")
							aP.request = (type(bf) == "table" and _rg(bf, "request"))
								or (type(bh) == "table" and _rg(bh, "request"))
								or _rg(aP, "http_request")
								or (type(bi) == "table" and _rg(bi, "request"))
						end
						if _rg(aP, "queue_on_teleport") == nil then
							local bf = aV("syn")
							if type(bf) == "table" and type(_rg(bf, "queue_on_teleport")) == "function" then
								aP.queue_on_teleport = _rg(bf, "queue_on_teleport")
							end
						end
						if _rg(aP, "getconstants") == nil then
							aP.getconstants = bd("getconstants")
						end
						local bf = "get" .. "up" .. "values"
						if _rg(aP, bf) == nil then
							aP[bf] = bd(bf)
						end
						if _rg(aP, "getinfo") == nil then
							aP.getinfo = bd("getinfo")
						end
						aX = function(bh)
							if _tf(bh) ~= "Instance" then
								return bh
							end
							local fn = _rg(aP, "cloneref")
							if type(fn) == "function" then
								local ok, bi = _pc(fn, bh)
								if ok and _tf(bi) == "Instance" then
									return bi
								end
							end
							return bh
						end
						aY = function(bh)
							if not game or type(game.GetService) ~= "function" then
								return nil
							end
							local ok, bi = _pc(game.GetService, game, bh)
							if ok and bi ~= nil then
								return aX(bi)
							end
							return nil
						end
						aZ = function()
							if type(os) == "table" and type(os.clock) == "function" then
								return os.clock()
							end
							local bh = _rg(_G, "tick")
							if type(bh) == "function" then
								local ok, bi = _pc(bh)
								if ok and type(bi) == "number" then
									return bi
								end
							end
							return 0
						end
						a0 = function(bh, bi, bj, bk)
							task.defer(function()
								_pc(function()
									if aw and type(aw.Notify) == "function" then
										aw:Notify({
											Title = _ts(bh or "Katalyst"),
											Description = _ts(bi or ""),
											Time = _tn(bj) or 3,
											Duration = _tn(bj) or 3,
											Type = bk,
										})
									end
								end)
							end)
						end
						a1 = function(bh)
							if not aw or type(bh) ~= "string" or bh == "" then
								return _F
							end
							local bi = aw.Options
							local bj = aw.Toggles
							local bk = (bi == nil) or (type(bi) == "table" and bi[bh] == nil)
							local bl = (not bj) or (type(bj) == "table" and bj[bh] == nil)
							return bk and bl
						end
						a2 = function(bh)
							if bh ~= nil then
								_tin(S.TempConnections, bh)
							end
							return bh
						end
						S.Framework.ModuleConns = S.Framework.ModuleConns or {}
						a3 = function(bh, bi)
							if not bi then
								return nil
							end
							if type(bh) == "string" and bh ~= "" then
								local bj = S.Framework.ModuleConns[bh]
								if bj and bj ~= bi then
									_pc(function()
										bj:Disconnect()
									end)
								end
								S.Framework.ModuleConns[bh] = bi
							end
							_tin(S.TempConnections, bi)
							return bi
						end
						a4 = function(bh)
							local bi = S.Framework.ModuleConns[bh]
							if bi then
								_pc(function()
									bi:Disconnect()
								end)
								S.Framework.ModuleConns[bh] = nil
							end
						end
						a5 = function(bh)
							local bi = _rg(aP, "makefolder")
							local bj = _rg(aP, "isfolder")
							if type(bi) ~= "function" then
								return _F
							end
							local bk = _ts(bh or ""):gsub("\\", "/")
							if bk == "" then
								return _F
							end
							local bl = ""
							for bm in bk:gmatch("[^/]+") do
								bl = (bl == "") and bm or (bl .. "/" .. bm)
								local bn = _F
								if type(bj) == "function" then
									local bo, bq = _pc(bj, bl)
									bn = bo and bq == _T
								end
								if not bn then
									_pc(bi, bl)
								end
							end
							return _T
						end
						a6 = function(bh, bi)
							local bj = _rg(aP, "readfile")
							local bk = _rg(aP, "isfile")
							local bl = av.HttpService or aY("HttpService")
							if type(bj) ~= "function" or not bl then
								return bi or {}
							end
							if type(bk) == "function" then
								local bm, bn = _pc(bk, bh)
								if not bm or not bn then
									return bi or {}
								end
							end
							local bm, bn = _pc(bj, bh)
							if not bm or type(bn) ~= "string" or bn == "" then
								return bi or {}
							end
							local bo, bq = _pc(bl.JSONDecode, bl, bn)
							if bo and type(bq) == "table" then
								return bq
							end
							return bi or {}
						end
						a7 = function(bh, bi)
							local bj = _rg(aP, "writefile")
							local bk = av.HttpService or aY("HttpService")
							if type(bj) ~= "function" or not bk then
								return _F
							end
							local bl = _ts(bh):match("^(.*)/[^/]+$")
							if bl and bl ~= "" then
								a5(bl)
							end
							local bm, bn = _pc(bk.JSONEncode, bk, bi or {})
							if not bm or type(bn) ~= "string" then
								return _F
							end
							local bo = _pc(bj, bh, bn)
							return bo == _T
						end
						a8 = function(bh)
							local bi = _rg(aP, "delfile")
							if type(bi) ~= "function" then
								return _F
							end
							local ok = _pc(bi, bh)
							return ok == _T
						end
						a9 = function(bh)
							local bi = _rg(aP, "request") or _rg(aP, "http_request")
							if type(bi) ~= "function" then
								return _F, "no_request_api"
							end
							local ok, bj = _pc(bi, bh)
							if not ok then
								return _F, _ts(bj)
							end
							return _T, bj
						end
						a_ = function(bh)
							local bi = _rg(aP, "setclipboard")
							if type(bi) ~= "function" then
								return _F, "setclipboard unavailable"
							end
							local ok, bj = _pc(bi, _ts(bh or ""))
							return ok == _T, bj
						end
						ba = function(bh)
							local bi = _rg(aP, "setfpscap")
							if type(bi) ~= "function" then
								return _F
							end
							local ok = _pc(bi, _tn(bh) or 999)
							return ok == _T
						end
						local bh = {
							"writefile",
							"readfile",
							"isfile",
							"makefolder",
							"delfile",
							"listfiles",
							"getcustomasset",
							"loadstring",
							"hookmetamethod",
							"getnamecallmethod",
							"newcclosure",
							"checkcaller",
							"getconnections",
							"cloneref",
							"gethui",
							"setclipboard",
							"setfpscap",
							"request",
						}
						local function bi()
							local bj = 0
							local bk = #bh
							local bl = {}
							for _, bm in _ip(bh) do
								if type(_rg(aP, bm)) == "function" then
									bj += 1
								else
									_tin(bl, bm)
								end
							end
							local bm = "Unknown"
							local bn = _rg(aP, "identifyexecutor") or _rg(aP, "getexecutorname")
							if type(bn) == "function" then
								local bo, bq = _pc(bn)
								if bo and type(bq) == "string" and bq ~= "" then
									bm = bq
								end
							end
							local bo = _mf((bj / _mx(1, bk)) * 100)
							local bq
							if bj >= bk then
								bq = "Everything in the hub works on your executor"
							elseif bj >= _mf(bk * 0.6) then
								bq = "Most of the hub works on your executor, a few features won't"
							else
								bq = "Limited executor compatibility (" .. _ts(bo) .. "%)"
							end
							return { executor = bm, supported = bj, total = bk, percent = bo, missing = bl, statusLine = bq }
						end
						aP.resolveExec = aV
						aP.getGenvSafe = aW
						aP.clonerefSafe = aX
						aP.getServiceSafe = aY
						aP.nowTime = aZ
						aP.notify = a0
						aP.canAttachFlag = a1
						aP.ensureFolderTree = a5
						aP.readJsonFileSafe = a6
						aP.writeJsonFileSafe = a7
						aP.deleteFileSafe = a8
						aP.httpRequestSafe = a9
						aP.copyToClipboardSafe = a_
						aP.setFpsCapSafe = ba
						aP.evaluateCompatibility = bi
					end
					local bc = av.Players or aY("Players")
					local bd = av.ReplicatedStorage or aY("ReplicatedStorage")
					local be = av.RunService or aY("RunService")
					local bf = av.TweenService or aY("TweenService")
					local bh = av.UserInputService or aY("UserInputService")
					local bi = av.ProximityPromptService or aY("ProximityPromptService")
					local bj = av.TeleportService or aY("TeleportService")
					local bk = av.HttpService or aY("HttpService")
					local bl = av.Lighting or aY("Lighting")
					local bm = av.VirtualUser or aY("VirtualUser")
					local bn = av.VirtualInputManager or aY("VirtualInputManager")
					local bo = aY("GuiService")
					local bq = aY("LogService")
					local br = aY("ScriptContext")
					local bs = aY("TextService")
					local bt = aY("TextChatService")
					local bu = aY("MarketplaceService")
					local bw = aY("Stats")
					local bx = aY("CoreGui")
					local by = av.LocalPlayer or (bc and bc.LocalPlayer) or nil
					S.Framework.Folder = S.Framework.Folder or "KatalystHub/FourBluesFree"
					S.Framework.LayoutFile = S.Framework.LayoutFile or "KatalystHub/layout.json"
					S.Framework.CollapseFile = S.Framework.CollapseFile or "KatalystHub/sections.json"
					S.Framework.ThemesFile = S.Framework.ThemesFile or "KatalystHub/themes.json"
					S.Framework.StartedAt = S.Framework.StartedAt or aZ()
					S.Framework.EspObjects = S.Framework.EspObjects or {}
					S.Framework.UserScripts = S.Framework.UserScripts or {}
					S.Framework.ScriptSeq = S.Framework.ScriptSeq or 0
					S.Framework.CachedImages = S.Framework.CachedImages or {}
					S.Framework.ImageLocks = S.Framework.ImageLocks or {}
					S.Framework.CustomFonts = S.Framework.CustomFonts or {}
					S.Framework.FontRegistry = S.Framework.FontRegistry or {}
					S.Framework.SeenLegacyIds = S.Framework.SeenLegacyIds or {}
					S.Framework.LegacyAcks = S.Framework.LegacyAcks or {}
					S.Framework.SeenAnnouncements = S.Framework.SeenAnnouncements or {}
					S.Framework.HopBusy = _F
					S.Framework.LastHopAt = S.Framework.LastHopAt or 0
					a5("KatalystHub")
					a5(S.Framework.Folder)
					a5(S.Framework.Folder .. "/configs")
					a5(S.Framework.Folder .. "/scripts")
					a5("KatalystHub/assets")
					a5("KatalystHub/assets/fonts")
					do
						local bz = S.Framework.Folder
						local bA = bz .. "/mob_spots.json"
						local bB = _sm({}, { __mode = "k" })
						local bC = _RP.new()
						bC.FilterType = Enum.RaycastFilterType.Exclude
						local bD = { file = bA, dirty = _F, spots = {} }
						local function bE(bF)
							local bG = bF or by
							return bG and bG.Character or nil
						end
						local function bF(bG)
							local ch = bE(bG)
							return ch and (ch:FindFirstChild("HumanoidRootPart") or ch.PrimaryPart) or nil
						end
						local function bG(bH)
							local ch = bE(bH)
							return ch and ch:FindFirstChildOfClass("Humanoid") or nil
						end
						local function bH(bI, bJ, bK)
							if _tf(bI) ~= "Instance" or type(bI.GetAttribute) ~= "function" then
								return bK
							end
							local ok, bL = _pc(bI.GetAttribute, bI, bJ)
							if ok and bL ~= nil then
								return bL
							end
							return bK
						end
						local function bI(bJ)
							local bK = _tn(bJ)
							if not bK then
								return _ts(bJ or "-")
							end
							local bL = bK < 0 and "-" or ""
							local bM = _ma(bK)
							local bN = _mf(bM)
							local bO = bM - bN
							local bP = _ts(bN)
							while _T do
								local bQ, k = bP:gsub("^(%d+)(%d%d%d)", "%1,%2")
								bP = bQ
								if k == 0 then
									break
								end
							end
							if bO > 0.0001 then
								local bQ = _sf("%.2f", bO):sub(2)
								return bL .. bP .. bQ
							end
							return bL .. bP
						end
						local function bJ(bK)
							local bL = {}
							if type(bK) ~= "string" then
								return bL
							end
							for bM in bK:gmatch("[^,]+") do
								local bN = bM:match("^%s*(.-)%s*$"):lower()
								if bN ~= "" then
									_tin(bL, bN)
								end
							end
							return bL
						end
						local function bK(bL)
							if type(bL) ~= "string" then
								return ""
							end
							local bM = bL:gsub("<[^>]+>", ""):match("^%s*(.-)%s*$")
							return bM or ""
						end
						local function bL(bM)
							local bN = _ts(bM or "")
							bN = bN:gsub("_", " ")
							bN = bN:gsub("(%l)(%u)", "%1 %2")
							bN = bN:gsub("(%a)(%d)", "%1 %2")
							bN = bN:gsub("%s+", " "):match("^%s*(.-)%s*$") or bN
							return bN
						end
						local function bM(bN)
							local bO = {}
							if type(bN) == "table" then
								for k, v in _pr(bN) do
									if type(k) == "number" and v ~= nil then
										bO[_ts(v)] = _T
									elseif v == _T then
										bO[_ts(k)] = _T
									end
								end
							elseif type(bN) == "string" and bN ~= "" then
								bO[bN] = _T
							end
							return bO
						end
						local function bN(bO, bP)
							if type(bO) ~= "table" or next(bO) == nil then
								return _T
							end
							return bO[_ts(bP)] == _T
						end
						local function bO(bP)
							if _tf(bP) == "Vector3" then
								return bP
							elseif _tf(bP) == "CFrame" then
								return bP.Position
							elseif _tf(bP) == "Instance" then
								if bP:IsA("Player") then
									local ch = bP.Character
									if not ch then
										return nil
									end
									bP = ch
								end
								if bP:IsA("BasePart") then
									return bP.Position
								elseif bP:IsA("Model") then
									local bQ = bP:FindFirstChild("HumanoidRootPart")
									if bQ and bQ:IsA("BasePart") then
										return bQ.Position
									end
									local bR, bS = _pc(bP.GetPivot, bP)
									if bR and _tf(bS) == "CFrame" then
										return bS.Position
									end
								elseif bP:IsA("Attachment") then
									return bP.WorldPosition
								end
								local bQ = bP:FindFirstChildWhichIsA("BasePart", _T)
								if bQ then
									return bQ.Position
								end
							end
							return nil
						end
						local function bP(bQ)
							if _tf(bQ) ~= "Instance" then
								return 0, 0
							end
							local bR = bQ:FindFirstChildOfClass("Humanoid")
							if bR then
								return _tn(bR.Health) or 0, _tn(bR.MaxHealth) or 100
							end
							return 0, 0
						end
						local function bQ(bR)
							if _tf(bR) ~= "Instance" then
								return ""
							end
							local bS = bH(bR, "DisplayName")
							if type(bS) == "string" and bS ~= "" then
								return bS
							end
							local bT = bH(bR, "MobType")
							if type(bT) == "string" and bT ~= "" then
								return bL(bT)
							end
							local bU = bR.Name:gsub("%d+$", ""):match("^%s*(.-)%s*$") or bR.Name
							return bL(bU)
						end
						local function bR(bS)
							if _tf(bS) ~= "Instance" or not bS:IsA("Model") then
								return _F
							end
							if bc and bc:GetPlayerFromCharacter(bS) then
								return _F
							end
							local bT = bS:FindFirstChildOfClass("Humanoid")
							local bU = bS:FindFirstChild("HumanoidRootPart")
							return bT ~= nil and bU ~= nil
						end
						local function bS(bT)
							if _tf(bT) ~= "Instance" then
								return _F
							end
							if bH(bT, "IsBoss") == _T or bH(bT, "Boss") == _T then
								return _T
							end
							local bU = _ts(bH(bT, "Rank", "") or bH(bT, "Tier", "")):lower()
							if bU:find("boss", 1, _T) then
								return _T
							end
							local bV = bT.Name:lower()
							return bV:find("boss", 1, _T) ~= nil
						end
						local function bT(bU)
							if _tf(bU) ~= "Instance" or not bU.Parent then
								return _T
							end
							local bV = bU:FindFirstChildOfClass("Humanoid")
							if not bV or bV.Health <= 0 then
								return _T
							end
							if bH(bU, "Dead") == _T or bH(bU, "Downed") == _T then
								return _T
							end
							return _F
						end
						local function bU(bV)
							if not bR(bV) or bT(bV) then
								return _F
							end
							if bH(bV, "Friendly") == _T or bH(bV, "QuestNPC") == _T then
								return _F
							end
							local ff = bV:FindFirstChildOfClass("ForceField")
							if ff then
								return _F
							end
							return _T
						end
						local function bV()
							local bW = {}
							local bX = workspace and workspace:FindFirstChild("Entities")
							local bY = bX or workspace
							if not bY then
								return bW
							end
							for _, bZ in _ip(bY:GetChildren()) do
								if bR(bZ) and not bT(bZ) then
									_tin(bW, bZ)
								end
							end
							return bW
						end
						local function bW()
							local bX = {}
							local bY = {}
							for _, bZ in _ip(bV()) do
								local k = bQ(bZ)
								if k ~= "" and not bX[k] then
									bX[k] = _T
									_tin(bY, k)
								end
							end
							table.sort(bY)
							return bY
						end
						local function bX(bY)
							if _tf(bY) ~= "Instance" or not bY:IsA("Model") then
								return 0
							end
							local bZ = bY:FindFirstChild("HumanoidRootPart")
							if not bZ then
								return 0
							end
							local b0 = bB[bY]
							local b1 = aZ()
							if b0 and (b1 - b0.at) <= 3.0 then
								return b0.offset
							end
							local b2, b3, b4 = _pc(bY.GetBoundingBox, bY)
							local b5 = 0
							if b2 and _tf(b3) == "CFrame" and _tf(b4) == "Vector3" then
								b5 = _mx(bZ.Position.Y - (b3.Position.Y - b4.Y * 0.5), 0)
							end
							bB[bY] = { at = b1, offset = b5 }
							return b5
						end
						local function bY(bZ)
							if _tf(bZ) ~= "Vector3" or not workspace then
								return nil
							end
							local b0 = {}
							local b1 = bE()
							if b1 then
								_tin(b0, b1)
							end
							local b2 = workspace:FindFirstChild("Entities")
							if b2 then
								_tin(b0, b2)
							end
							bC.FilterDescendantsInstances = b0
							local b3 = bZ + _vn(0, 12, 0)
							local b4 = workspace:Raycast(b3, _vn(0, -250, 0), bC)
							if b4 and b4.Position then
								return b4.Position
							end
							return nil
						end
						local function bZ()
							local b0 = aK.RequireModule and aK.RequireModule("Water")
							if type(b0) == "table" and type(b0.GetSeaLevel) == "function" then
								local ok, b1 = _pc(b0.GetSeaLevel)
								if ok and type(b1) == "number" then
									return b1
								end
							end
							local b1 = workspace
								and (
									workspace:FindFirstChild("Sea")
									or workspace:FindFirstChild("Water")
									or workspace:FindFirstChild("Ocean")
								)
							if b1 and b1:IsA("BasePart") then
								return b1.Position.Y + b1.Size.Y * 0.5
							end
							return 0
						end
						local function b0(b1)
							local p = bO(b1)
							if not p then
								return _T
							end
							return p.Y > (bZ() + 1.0)
						end
						local function b1(b2, b3)
							local p = bO(b2)
							if not p then
								return _F
							end
							return b0(p - _vn(0, _tn(b3) or 0, 0))
						end
						local function b2(b3, b4)
							local b5 = bF()
							local b6 = bO(b3)
							if not b5 or not b6 then
								return _F
							end
							local b7 = _tf(b4) == "Vector3" and b4 or _vn(0, 3, 0)
							if by and type(by.RequestStreamAroundAsync) == "function" then
								_pc(by.RequestStreamAroundAsync, by, b6 + b7, 3)
							end
							local b8 = b5.CFrame.Rotation
							b5.CFrame = _cf(b6 + b7) * b8
							b5.AssemblyLinearVelocity = _V3.zero
							return _T
						end
						local function b3(b4, b5)
							if _tf(b4) ~= "Instance" or not b4:IsA("Player") then
								return _F
							end
							local b6 = b4.Character
							local b7 = b6 and b6:FindFirstChild("HumanoidRootPart")
							local b8 = bF()
							if not b7 or not b8 then
								return _F
							end
							b8.CFrame = b7.CFrame * _cf(0, 0, _tn(b5) or 3)
							b8.AssemblyLinearVelocity = _V3.zero
							return _T
						end
						local b4 = nil
						local function b5()
							if b4 then
								_pc(function()
									b4:Cancel()
								end)
								b4 = nil
							end
						end
						local function b6(b7, b8, b9)
							local b_ = bF()
							local ca = bO(b7)
							if not b_ or not ca or not bf then
								return _F
							end
							local cc = _tf(b9) == "Vector3" and b9 or _vn(0, 3, 0)
							local ce = ca + cc
							local cg = (ce - b_.Position).Magnitude
							if cg <= 18 then
								b_.CFrame = _cf(ce) * b_.CFrame.Rotation
								b_.AssemblyLinearVelocity = _V3.zero
								return _T
							end
							if by and type(by.RequestStreamAroundAsync) == "function" then
								_pc(by.RequestStreamAroundAsync, by, ce, 3)
							end
							b5()
							local ci = _mx(25, _tn(b8) or 135)
							local cj = _mc(cg / ci, 0.06, 8.0)
							local tw = bf:Create(
								b_,
								_tw(cj, Enum.EasingStyle.Linear, Enum.EasingDirection.Out),
								{ CFrame = _cf(ce) * b_.CFrame.Rotation }
							)
							b4 = tw
							tw:Play()
							tw.Completed:Wait()
							if b4 == tw then
								b4 = nil
							end
							return _T
						end
						function bD.note(b7, b8)
							if type(b7) ~= "string" or b7 == "" or _tf(b8) ~= "Vector3" then
								return _F
							end
							local b9 = bD.spots[b7]
							if not b9 then
								b9 = {}
								bD.spots[b7] = b9
							end
							for _, b_ in _ip(b9) do
								if (b_ - b8).Magnitude < 18 then
									return _F
								end
							end
							_tin(b9, b8)
							bD.dirty = _T
							return _T
						end
						function bD.loadFromDisk()
							local b7 = a6(bD.file, {})
							if type(b7) ~= "table" then
								return 0
							end
							local b8 = 0
							for b9, b_ in _pr(b7) do
								if type(b9) == "string" and type(b_) == "table" then
									for _, ca in _ip(b_) do
										if type(ca) == "table" and #ca == 3 then
											local vx = _tn(ca[1])
											local vy = _tn(ca[2])
											local vz = _tn(ca[3])
											if vx and vy and vz then
												if bD.note(b9, _vn(vx, vy, vz)) then
													b8 += 1
												end
											end
										end
									end
								end
							end
							bD.dirty = _F
							return b8
						end
						function bD.flushIfDirty()
							if not bD.dirty then
								return _F
							end
							bD.dirty = _F
							local b7 = {}
							for b8, b9 in _pr(bD.spots) do
								b7[b8] = {}
								for _, b_ in _ip(b9) do
									_tin(b7[b8], { _mf(b_.X), _mf(b_.Y), _mf(b_.Z) })
								end
							end
							return a7(bD.file, b7)
						end
						function bD.recordNearby()
							local b7 = 0
							for _, b8 in _ip(bV()) do
								if bU(b8) then
									local b9 = b8:FindFirstChild("HumanoidRootPart")
									if b9 then
										local mk = bQ(b8)
										if mk ~= "" and bD.note(mk, b9.Position) then
											b7 += 1
										end
									end
								end
							end
							return b7
						end
						function bD.getSpotsFor(b7)
							return bD.spots[b7] or {}
						end
						aO.FOLDER = bz
						aO.char = bE
						aO.root = bF
						aO.hum = bG
						aO.attr = bH
						aO.commas = bI
						aO.parseCommaList = bJ
						aO.stripRichTag = bK
						aO.spaced = bL
						aO.picks = bM
						aO.inSet = bN
						aO.pos = bO
						aO.hp = bP
						aO.kind = bQ
						aO.isMob = bR
						aO.isBoss = bS
						aO.down = bT
						aO.fightable = bU
						aO.entities = bV
						aO.mobKinds = bW
						aO.getMobGroundDropOffset = bX
						aO.groundAt = bY
						aO.sea = bZ
						aO.dry = b0
						aO.under = b1
						aO.tp = b2
						aO.tpBehindPlayer = b3
						aO.glide = b6
						aO.stopGlide = b5
						aO.MobSpots = bD
					end
					do
						local bz = newproxy and newproxy(_F) or { __sentinel = "loading" }
						local bA = newproxy and newproxy(_F) or { __sentinel = "nil" }
						local bB = {
							ClientData = { "ReplicatedStorage.Modules.Client.ClientData", "ClientData" },
							Water = { "ReplicatedStorage.Modules.Shared.Water", "Water" },
							QuestContents = { "ReplicatedStorage.Modules.QuestContents", "QuestContents" },
							ClientProfile = { "ClientProfile" },
							Fruits = { "Fruits", "FruitData", "DevilFruits" },
							Items = { "Items", "ItemData", "ItemContents" },
							Skills = { "Skills", "SkillData", "Moves" },
							Fishing = { "Fishing", "FishData", "BaitData" },
							Shop = { "Shop", "ShopData" },
							Combat = { "Combat", "CombatData" },
						}
						local bC = {
							Quest = {
								"QuestAccept",
								"QuestClaim",
								"QuestStory",
								"StoryQuest",
								"Quest",
								"AcceptQuest",
								"ClaimQuest",
								"Dispatch",
								"Mission",
							},
							Fishing = { "FishCast", "FishReel", "FishRelease", "FishBuy", "Fish", "Cast", "Reel", "Bait" },
							Fruit = {
								"FruitTake",
								"FruitStore",
								"StoreFruit",
								"EatFruit",
								"FruitMove",
								"Fruit",
								"DealerBuy",
								"Dealer",
								"BuyFruit",
							},
							Combat = {
								"Swing",
								"M1",
								"Attack",
								"Combat",
								"Parry",
								"Block",
								"Dodge",
								"Dash",
								"Skill",
								"Critical",
							},
							Stats = { "SetStat", "AddStat", "UpgradeStat", "AutoStats", "StatPoint", "Stats" },
							Utility = { "Eat", "Consume", "Food", "SetSpawn", "Boat", "Ship", "Travel", "Interact" },
						}
						local function bD(bE)
							return _tf(bE) == "Instance"
								and (
									bE:IsA("RemoteEvent")
									or bE:IsA("RemoteFunction")
									or bE:IsA("UnreliableRemoteEvent")
								)
						end
						local function bE(bF, bG)
							if type(bF) == "string" and type(bG) == "function" then
								S.Remotes.Modules[bF] = bG
								S.Remotes.ModuleLoaded[bF] = nil
								return _T
							end
							return _F
						end
						local function bF(bG, bH)
							if type(bG) == "string" and bH ~= nil then
								S.Remotes.ModuleLoaded[bG] = bH
								return _T
							end
							return _F
						end
						local function bG(bH)
							if type(bH) ~= "string" or bH == "" then
								return nil
							end
							local bI = game
							local bJ = bH:split(".")
							for bK, bL in _ip(bJ) do
								if bK == 1 and (bL == "ReplicatedStorage" or bL == "Workspace" or bL == "Players") then
									if bL == "ReplicatedStorage" then
										bI = bd
									elseif bL == "Workspace" then
										bI = workspace
									elseif bL == "Players" then
										bI = bc
									end
								else
									if _tf(bI) ~= "Instance" then
										return nil
									end
									bI = bI:FindFirstChild(bL)
								end
								if not bI then
									return nil
								end
							end
							return bI
						end
						local function bH(bI)
							local bJ = bB[bI] or { bI }
							for _, bK in _ip(bJ) do
								if bK:find(".", 1, _T) then
									local bL = bG(bK)
									if bL and bL:IsA("ModuleScript") then
										return bL
									end
								end
							end
							if bd then
								local bK = bd:FindFirstChild("Modules")
								local bL = {
									bK and bK:FindFirstChild("Client"),
									bK and bK:FindFirstChild("Shared"),
									bK,
									bd:FindFirstChild("Shared"),
									bd,
								}
								for _, bM in _ip(bJ) do
									local bN = bM:match("([^%.]+)$") or bM
									for _, bO in _ip(bL) do
										if _tf(bO) == "Instance" then
											local bP = bO:FindFirstChild(bN, _T)
											if bP and bP:IsA("ModuleScript") then
												return bP
											end
										end
									end
								end
							end
							return nil
						end
						local function bI(bJ)
							S.Remotes = S.Remotes or {}
							S.Remotes.ModuleLoaded = S.Remotes.ModuleLoaded or {}
							S.Remotes.Modules = S.Remotes.Modules or {}
							local bK = S.Remotes.ModuleLoaded[bJ]
							if bK ~= nil then
								if bK == bz or bK == bA then
									return nil
								end
								return bK
							end
							local bL = S.Remotes.Modules[bJ]
							if type(bL) == "function" then
								S.Remotes.ModuleLoaded[bJ] = bz
								local ok, bM = _pc(bL, bI, S.Remotes.ModuleLoaded, S.Remotes.Modules)
								if ok then
									S.Remotes.ModuleLoaded[bJ] = (bM ~= nil) and bM or bA
									return bM
								end
								S.Remotes.ModuleLoaded[bJ] = nil
								return nil
							end
							local bM = bH(bJ)
							if bM then
								S.Remotes.ModuleLoaded[bJ] = bz
								local bN = _rg(aP, "require") or _rg(_G, "require") or require
								if type(bN) == "function" then
									local ok, bO = _pc(bN, bM)
									if ok and bO ~= nil then
										S.Remotes.ModuleLoaded[bJ] = bO
										return bO
									end
								end
								S.Remotes.ModuleLoaded[bJ] = nil
							end
							return nil
						end
						local function bJ()
							local bK = {}
							if not bd then
								return bK
							end
							for _, bL in _ip(bd:GetDescendants()) do
								if bD(bL) then
									S.Remotes.Cache[bL.Name] = bL
									S.Remotes.Cache[bL.Name:lower()] = bL
									bK[bL.Name] = bL
								end
							end
							return bK
						end
						local function bK(bL, bM)
							if type(bL) ~= "string" or bL == "" then
								return nil
							end
							local bN = S.Remotes.Cache[bL]
							if _tf(bN) == "Instance" and bN.Parent ~= nil then
								return bN
							end
							if bd then
								for _, bO in _ip({ "Remotes", "Events", "Network", "Communication", "Modules", "Shared" }) do
									local bP = bd:FindFirstChild(bO)
									if bP then
										local bQ = bP:FindFirstChild(bL, _T)
										if bD(bQ) then
											S.Remotes.Cache[bL] = bQ
											return bQ
										end
									end
								end
								local bO = bd:FindFirstChild(bL, _T)
								if bD(bO) then
									S.Remotes.Cache[bL] = bO
									return bO
								end
								if type(bM) == "number" and bM > 0 then
									local bP, bQ = _pc(bd.WaitForChild, bd, bL, bM)
									if bP and bD(bQ) then
										S.Remotes.Cache[bL] = bQ
										return bQ
									end
								end
							end
							return nil
						end
						local function bL(bM, bN)
							if type(bM) ~= "table" or not bd then
								return nil
							end
							local bO = nil
							for _, kw in _ip(bM) do
								local bP = _ts(kw):lower()
								local bQ = S.Remotes.Cache[bP]
								if _tf(bQ) == "Instance" and bQ.Parent ~= nil then
									if not bN or bQ:IsA(bN) then
										return bQ
									end
									bO = bO or bQ
								end
							end
							for _, bP in _ip(bd:GetDescendants()) do
								if bD(bP) then
									local bQ = bP.Name:lower()
									for _, kw in _ip(bM) do
										if bQ:find(_ts(kw):lower(), 1, _T) then
											S.Remotes.Cache[bP.Name] = bP
											S.Remotes.Cache[bQ] = bP
											if not bN or bP:IsA(bN) then
												return bP
											end
											bO = bO or bP
										end
									end
								end
							end
							return bO
						end
						local function bM(bN, ...)
							if not bD(bN) then
								return _F, "remote_missing"
							end
							local bO = table.pack(...)
							if bN:IsA("RemoteEvent") or bN:IsA("UnreliableRemoteEvent") then
								local ok, bP = aG("Fire:" .. bN.Name, function()
									bN:FireServer(table.unpack(bO, 1, bO.n))
								end)
								return ok, bP
							elseif bN:IsA("RemoteFunction") then
								local ok, bP = aG("Invoke:" .. bN.Name, function()
									return bN:InvokeServer(table.unpack(bO, 1, bO.n))
								end)
								return ok, bP
							end
							return _F, "unsupported_remote"
						end
						local function bN(bO, ...)
							local bP = bK(bO)
							if not bP then
								return _F, "remote_missing"
							end
							return bM(bP, ...)
						end
						local function bO(bP, ...)
							local bQ = bK(bP)
							if not bQ then
								return _F, nil
							end
							if bQ:IsA("RemoteFunction") then
								local bR = table.pack(...)
								return aG("Invoke:" .. bQ.Name, function()
									return bQ:InvokeServer(table.unpack(bR, 1, bR.n))
								end)
							end
							return bM(bQ, ...)
						end
						local function bP(bQ, ...)
							local bR = bL(bQ)
							if not bR then
								return _F, "no_matching_remote"
							end
							return bM(bR, ...)
						end
						local function bQ(bR)
							local bS = _rg(aP, "fireproximityprompt")
							if type(bS) ~= "function" or _tf(bR) ~= "Instance" then
								return _F
							end
							local bT = bR:IsA("ProximityPrompt") and bR
								or bR:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not bT then
								return _F
							end
							local ok = _pc(bS, bT)
							return ok == _T
						end
						local function bR(bS)
							local bT = _rg(aP, "firetouchinterest")
							local bU = aO.root()
							if type(bT) ~= "function" or not bU or _tf(bS) ~= "Instance" then
								return _F
							end
							local bV = bS:IsA("BasePart") and bS or bS:FindFirstChildWhichIsA("BasePart", _T)
							if not bV then
								return _F
							end
							local ok = _pc(bT, bU, bV, 0)
							_tkw()
							_pc(bT, bU, bV, 1)
							return ok == _T
						end
						local function bS(bT)
							local bU = _rg(aP, "fireclickdetector")
							if type(bU) ~= "function" or _tf(bT) ~= "Instance" then
								return _F
							end
							local bV = bT:IsA("ClickDetector") and bT or bT:FindFirstChildWhichIsA("ClickDetector", _T)
							if not bV then
								return _F
							end
							local ok = _pc(bU, bV)
							return ok == _T
						end
						local function bT(bU)
							if _tf(bU) ~= "Instance" then
								return _F
							end
							local bV = _rg(aP, "getconnections")
							if type(bV) ~= "function" then
								return _F
							end
							local bW = bU:IsA("GuiButton") and bU.Activated or nil
							if not bW then
								return _F
							end
							local bX, bY = _pc(bV, bW)
							if not bX or type(bY) ~= "table" then
								return _F
							end
							local bZ = _F
							for _, b0 in _ip(bY) do
								if b0 then
									local b1 = _pc(function()
										if type(b0.Fire) == "function" then
											b0:Fire()
										elseif type(b0.Function) == "function" then
											b0.Function()
										end
									end)
									if b1 then
										bZ = _T
									end
								end
							end
							return bZ
						end
						local function bU(bV)
							if bV ~= nil then
								return bP({ "questaccept", "acceptquest", "quest", "story" }, bV)
							end
							return bP({ "questaccept", "acceptquest", "quest", "story" })
						end
						local function bV(bW)
							if bW ~= nil then
								return bP({ "questclaim", "claimquest", "quest" }, bW)
							end
							return bP({ "questclaim", "claimquest", "quest" })
						end
						local function bW()
							return bP({ "queststory", "storyquest", "story", "quest" })
						end
						local function bX(bY)
							if bY ~= nil then
								return bP({ "dispatch", "mission" }, bY)
							end
							return bP({ "dispatch", "mission" })
						end
						local function bY(bZ)
							if bZ ~= nil then
								return bP({ "fishcast", "cast", "fish" }, bZ)
							end
							return bP({ "fishcast", "cast", "fish" })
						end
						local function bZ()
							return bP({ "fishreel", "reel", "fish" })
						end
						local function b0()
							return bP({ "fishrelease", "release", "fish" })
						end
						local function b1(b2, b3)
							return bP({ "fishbuy", "bait", "fish" }, b2 or "Common Bait", _tn(b3) or 10)
						end
						local function b2(b3)
							if _tf(b3) == "Instance" then
								bQ(b3)
								bR(b3)
								bS(b3)
							end
							return bP({ "fruittake", "takefruit", "pickupfruit", "fruit" }, b3)
						end
						local function b3()
							return bP({ "storefruit", "fruitstore", "store" })
						end
						local function b4(b5)
							return bP({ "dealerbuy", "buyfruit", "dealer", "fruit" }, b5)
						end
						local function b5(b6, b7)
							return bP(
								{ "setstat", "addstat", "upgradestat", "stat" },
								_ts(b6 or "Strength"),
								_tn(b7) or 1
							)
						end
						local function b6(b7)
							if b7 ~= nil then
								return bP({ "swing", "m1", "combat", "attack" }, b7)
							end
							return bP({ "swing", "m1", "combat", "attack" })
						end
						local function b7(b8)
							return bP({ "parry", "block" }, b8 ~= _F)
						end
						local function b8(b9)
							if b9 ~= nil then
								return bP({ "dodge", "dash" }, b9)
							end
							return bP({ "dodge", "dash" })
						end
						local function b9(b_)
							if b_ ~= nil then
								return bP({ "eat", "consume", "food" }, b_)
							end
							return bP({ "eat", "consume", "food" })
						end
						local function b_(ca)
							return bP({ "boat", "ship", "spawnboat" }, ca or "Rowboat")
						end
						aK.KnownModulePaths = bB
						aK.Catalog = bC
						aK.RegisterModule = bE
						aK.RegisterModuleValue = bF
						aK.RequireModule = bI
						aK.ResolveInstancePath = bG
						aK.ScanAllRemotes = bJ
						aK.Resolve = bK
						aK.FindByKeywords = bL
						aK.Dispatch = bM
						aK.Fire = bN
						aK.Invoke = bO
						aK.FireMatching = bP
						aK.FirePrompt = bQ
						aK.FireTouch = bR
						aK.FireClick = bS
						aK.TriggerButtonConnections = bT
						aK.AcceptQuest = bU
						aK.ClaimQuest = bV
						aK.AdvanceStoryQuest = bW
						aK.StartDispatch = bX
						aK.CastFish = bY
						aK.ReelFish = bZ
						aK.ReleaseFish = b0
						aK.BuyFishBait = b1
						aK.TakeFruit = b2
						aK.StoreFruit = b3
						aK.BuyDealerFruit = b4
						aK.UpgradeStat = b5
						aK.CombatSwing = b6
						aK.TriggerParry = b7
						aK.TriggerDodgeDash = b8
						aK.EatFood = b9
						aK.SummonBoat = b_
					end
					do
						S.Hooks.Originals = S.Hooks.Originals or {}
						S.Hooks.Installed = S.Hooks.Installed or {}
						S.Hooks.DisabledConnections = S.Hooks.DisabledConnections or {}
						S.Hooks.BanRemotes = S.Hooks.BanRemotes or {}
						S.Hooks.TrafficLog = S.Hooks.TrafficLog or {}
						S.Hooks.MaxTrafficLog = S.Hooks.MaxTrafficLog or 240
						S.Hooks.BlockedKicks = S.Hooks.BlockedKicks or 0
						S.Hooks.BlockedRemotes = S.Hooks.BlockedRemotes or 0
						S.Hooks.LastBlockedKick = S.Hooks.LastBlockedKick or nil
						S.Hooks.ClientProfileState = S.Hooks.ClientProfileState or { char = nil, profile = nil }
						local bz = {
							"ban",
							"kick",
							"exploit",
							"anticheat",
							"anti_cheat",
							"violation",
							"integrity",
							"security",
							"flag",
							"detect",
							"report",
							"tamper",
							"logban",
							"punish",
						}
						local function bA(bB)
							if _tf(bB) ~= "Instance" then
								return _F
							end
							if S.Hooks.BanRemotes[bB] then
								return _T
							end
							local bC = bB.Name:lower()
							for _, kw in _ip(bz) do
								if bC:find(kw, 1, _T) then
									return _T
								end
							end
							return _F
						end
						local function bB(bC)
							if _tf(bC) ~= "Instance" then
								return _F
							end
							return bC.Name:lower():find("fall", 1, _T) ~= nil
						end
						local function bC(bD)
							if _tf(bD) ~= "Instance" then
								return _F
							end
							local bE = bD.Name:lower()
							return bE:find("afk", 1, _T) ~= nil or bE:find("idle", 1, _T) ~= nil
						end
						local function bD(bE, bF, bG)
							local bH = S.Hooks.TrafficLog
							_tin(bH, { t = aZ(), remote = _ts(bE), method = _ts(bF), argc = bG and bG.n or 0 })
							local bI = _tn(S.Hooks.MaxTrafficLog) or 240
							while #bH > bI do
								_trm(bH, 1)
							end
						end
						local function bE(fn, bF, ...)
							if type(fn) ~= "function" then
								return _F, "invalid callback"
							end
							local bG = table.pack(...)
							local ok, bH = _xp(function()
								return fn(table.unpack(bG, 1, bG.n))
							end, function(bI)
								return _ts(bI)
							end)
							if not ok then
								local bI = _ts(bH)
								if not bI:find("zero script stopped", 1, _T) and type(bF) == "function" then
									_pc(bF, bI)
								end
							end
							return ok, bH
						end
						local function bF()
							local bG = _rg(aP, "getgc")
							if type(bG) ~= "function" then
								return 0
							end
							local bH, bI = _pc(bG, _T)
							if not bH or type(bI) ~= "table" then
								return 0
							end
							local bJ = 0
							for _, bK in _ip(bI) do
								if type(bK) == "table" and bK ~= az and bK ~= S and bK ~= S.Hooks and bK ~= S.Data then
									local bL, bM = _pc(rawget, bK, "live")
									local bN, bO = _pc(rawget, bK, "FOLDER")
									if bL and bM == _T and bN and bO == "KatalystHub/FourBluesFree" then
										_pc(rawset, bK, "live", _F)
										bJ += 1
									end
								end
							end
							return bJ
						end
						local function bG()
							local bH = 0
							local bI = _rg(aP, "getconnections")
							local function bJ(bK)
								if _tf(bK) ~= "Instance" then
									return
								end
								for _, bL in _ip(bK:GetDescendants()) do
									if
										(
											bL:IsA("RemoteEvent")
											or bL:IsA("RemoteFunction")
											or bL:IsA("UnreliableRemoteEvent")
										) and bA(bL)
									then
										S.Hooks.BanRemotes[bL] = _T
										bH += 1
										if bL:IsA("RemoteEvent") and type(bI) == "function" then
											local bM, bN = _pc(bI, bL.OnClientEvent)
											if bM and type(bN) == "table" then
												for _, bO in _ip(bN) do
													if bO and type(bO.Disable) == "function" then
														_pc(bO.Disable, bO)
														_tin(S.Hooks.DisabledConnections, bO)
													end
												end
											end
										end
									end
								end
							end
							bJ(bd)
							if by then
								bJ(by:FindFirstChild("PlayerScripts"))
							end
							return bH
						end
						local function bH()
							local bI = _rg(aP, "getconnections")
							if type(bI) ~= "function" then
								return 0
							end
							local bJ = 0
							if bo and bo.ErrorMessageChanged then
								local bK, bL = _pc(bI, bo.ErrorMessageChanged)
								if bK and type(bL) == "table" then
									for _, bM in _ip(bL) do
										if bM and type(bM.Disable) == "function" then
											_pc(bM.Disable, bM)
											_tin(S.Hooks.DisabledConnections, bM)
											bJ += 1
										end
									end
								end
							end
							if br and br.Error then
								local bK, bL = _pc(bI, br.Error)
								if bK and type(bL) == "table" then
									for _, bM in _ip(bL) do
										if bM and type(bM.Disable) == "function" then
											_pc(bM.Disable, bM)
											_tin(S.Hooks.DisabledConnections, bM)
											bJ += 1
										end
									end
								end
							end
							return bJ
						end
						local function bI()
							for _, bJ in _ip(S.Hooks.DisabledConnections) do
								_pc(function()
									if bJ and type(bJ.Enable) == "function" then
										bJ:Enable()
									end
								end)
							end
							table.clear(S.Hooks.DisabledConnections)
						end
						local function bJ()
							if S.Hooks.Installed.Namecall then
								return _T
							end
							local bK = _rg(aP, "hookmetamethod")
							local bL = _rg(aP, "getnamecallmethod")
							local bM = _rg(aP, "newcclosure")
							local bN = _rg(aP, "checkcaller")
							if type(bK) ~= "function" or type(bL) ~= "function" then
								return _F
							end
							S.Hooks.Installed.Namecall = _T
							local ok = aG("InstallNamecallHooks", function()
								local bO
								local bP = bM(function(self, ...)
									if not S.Unloaded and not (aw and aw.Unloaded) then
										local bQ, bR = _pc(bN)
										local bS = bQ and bR == _T
										local bT = _ts(bL() or "")
										local bU = bT:lower()
										if not bS and self == by and bU == "kick" then
											if aH("AntiKick", _F) then
												local bV = _sl(1, ...)
												local bW = (bV ~= nil and _ts(bV) ~= "") and _ts(bV)
													or "Kicked (no reason given)"
												S.Hooks.BlockedKicks += 1
												S.Hooks.LastBlockedKick = bW
												a0("Anti Kick", "Blocked a kick: " .. bW, 3, "Info")
												return nil
											end
										end
										if _tf(self) == "Instance" and (bT == "FireServer" or bT == "InvokeServer") then
											if
												self:IsA("RemoteEvent")
												or self:IsA("RemoteFunction")
												or self:IsA("UnreliableRemoteEvent")
											then
												local bV = table.pack(...)
												bD(self.Name, bT, bV)
												if not bS then
													if (aH("AntiKick", _F) or aH("AntiDetection", _F)) and bA(self) then
														S.Hooks.BlockedRemotes += 1
														return nil
													end
													if aH("AntiAFK", _F) and bC(self) then
														return nil
													end
													if aH("NoFall", _F) and bB(self) then
														return nil
													end
													local bW = self.Name:lower()
													if
														aH("NoDashCooldown", _F)
														and (bW:find("dashcd", 1, _T) or bW:find("dashcooldown", 1, _T))
													then
														return nil
													end
												end
											end
										end
									end
									return bO(self, ...)
								end)
								bO = bK(game, "__namecall", bP)
								S.Hooks.Originals.Namecall = bO
							end)
							return ok == _T
						end
						local function bK()
							if S.Hooks.Installed.RequireHook then
								return _T
							end
							local bL = _rg(aP, "hookfunction")
							local bM = _rg(aP, "newcclosure")
							local bN = _rg(aP, "require") or _rg(_G, "require")
							if type(bL) ~= "function" or type(bN) ~= "function" then
								return _F
							end
							S.Hooks.Installed.RequireHook = _T
							local ok = aG("InstallRequireHook", function()
								local bO
								bO = bL(
									bN,
									bM(function(bP, ...)
										local bQ = bO(bP, ...)
										if
											not S.Unloaded
											and _tf(bP) == "Instance"
											and bP:IsA("ModuleScript")
											and type(bQ) == "table"
										then
											local bR = bP.Name
											if
												aK.KnownModulePaths[bR]
												or bR:find("Data")
												or bR:find("Content")
												or bR == "ClientProfile"
												or bR == "Water"
											then
												S.Remotes.ModuleLoaded[bR] = bQ
												if bR == "ClientProfile" then
													S.Data.ClientProfile = bQ
												elseif bR == "ClientData" then
													S.Data.ClientData = bQ
												elseif bR == "Water" then
													S.Data.Water = bQ
												elseif bR == "QuestContents" then
													S.Data.QuestContents = bQ
												end
											end
										end
										return bQ
									end)
								)
								S.Hooks.Originals.Require = bO
							end)
							return ok == _T
						end
						local function bL()
							local bM = { Modules = {}, Tables = 0 }
							local bN = _rg(aP, "getgc")
							if type(bN) ~= "function" then
								return bM
							end
							local bO, bP = _pc(bN, _T)
							if not bO or type(bP) ~= "table" then
								return bM
							end
							for _, bQ in _ip(bP) do
								if type(bQ) == "table" then
									local bR, bS = _pc(rawget, bQ, "GetSeaLevel")
									if bR and type(bS) == "function" then
										bM.Modules.Water = bQ
										S.Data.Water = bQ
										aK.RegisterModuleValue("Water", bQ)
									end
									local bT, bU = _pc(rawget, bQ, "Beli")
									local bV, bW = _pc(rawget, bQ, "Bounty")
									if bT and bU ~= nil and bV and bW ~= nil then
										bM.Modules.ClientData = bQ
										S.Data.ClientData = bQ
										aK.RegisterModuleValue("ClientData", bQ)
									end
									local bX, bY = _pc(rawget, bQ, "StatPoints")
									local bZ, b0 = _pc(rawget, bQ, "Level")
									if bX and bY ~= nil and bZ and b0 ~= nil then
										bM.Modules.ClientProfile = bQ
										S.Data.ClientProfile = bQ
									end
									bM.Tables += 1
								end
							end
							return bM
						end
						local function bM()
							local bN = by and by.Character or nil
							if not bN then
								return nil
							end
							local bO = S.Hooks.ClientProfileState
							if bO.char == bN and type(bO.profile) == "table" then
								S.Data.ClientProfile = bO.profile
								return bO.profile
							end
							local bP = bN:FindFirstChild("MainClient")
							if bP and bN:GetAttribute("ClientState") then
								local bQ = bP:FindFirstChild("ClientProfile")
								if bQ and bQ:IsA("ModuleScript") then
									local bR = _rg(aP, "require") or _rg(_G, "require") or require
									if type(bR) == "function" then
										local bS, bT = _pc(bR, bQ)
										if bS and type(bT) == "table" then
											bO.char = bN
											bO.profile = bT
											S.Data.ClientProfile = bT
											return bT
										end
									end
								end
							end
							return bO.profile
						end
						local function bN()
							if S.Hooks.Installed.ClientProfileWatcher then
								return _T
							end
							S.Hooks.Installed.ClientProfileWatcher = _T
							aG("InitialClientProfile", bM)
							if by and by.CharacterAdded then
								a3(
									"ClientProfile_CharAdded",
									by.CharacterAdded:Connect(function()
										if S.Unloaded then
											return
										end
										S.Hooks.ClientProfileState.char = nil
										S.Hooks.ClientProfileState.profile = nil
										_tkd(0.5, function()
											if not S.Unloaded then
												aG("RefreshClientProfile", bM)
											end
										end)
									end)
								)
							end
							return _T
						end
						local function bO(bP, bQ)
							if S.Hooks.Installed.LogWatcher then
								return S.Hooks.LogConn
							end
							if not bq or not bq.MessageOut then
								return nil
							end
							S.Hooks.Installed.LogWatcher = _T
							local bR = _ts(bP or "Zero")
							local bS = bq.MessageOut:Connect(function(bT, bU)
								if S.Unloaded then
									return
								end
								if bU == Enum.MessageType.MessageError then
									local bV = _ts(bT or "")
									if bV:find(bR, 1, _T) and not bV:find("zero script stopped", 1, _T) then
										S.Hooks.LastLogError = bV
										if type(bQ) == "function" then
											_pc(bQ, bV)
										end
									end
								end
							end)
							S.Hooks.LogConn = a3("LogWatcher", bS)
							return bS
						end
						local function bP()
							if S.Hooks.Installed.GuiServiceGuard then
								return _T
							end
							if not bo then
								return _F
							end
							S.Hooks.Installed.GuiServiceGuard = _T
							_pc(function()
								if bo.ErrorMessageChanged then
									a3(
										"GuiErrorWatch",
										bo.ErrorMessageChanged:Connect(function()
											if S.Unloaded then
												return
											end
											local bQ, bR = _pc(function()
												return bo:GetErrorCode()
											end)
											if bQ and bR ~= nil and bR ~= Enum.ConnectionError.OK then
												S.Hooks.LastGuiErrorCode = _ts(bR)
												if aH("AutoRejoin", _F) then
													_tkd(2.0, function()
														if
															not S.Unloaded
															and aH("AutoRejoin", _F)
															and aN.RejoinSameSpot
														then
															aN.RejoinSameSpot()
														end
													end)
												end
											end
										end)
									)
								end
							end)
							return _T
						end
						local function bQ(bR)
							if type(bR) == "function" then
								S.Hooks.OnChattedCallback = bR
							end
							if S.Hooks.Installed.Chatted then
								return S.Hooks.ChattedConn
							end
							if not by or not by.Chatted then
								return nil
							end
							S.Hooks.Installed.Chatted = _T
							local bS = by.Chatted:Connect(function(bT)
								if S.Unloaded then
									return
								end
								S.Hooks.LastChattedAt = aZ()
								S.Hooks.LastChattedMsg = _ts(bT or "")
								if type(S.Hooks.OnChattedCallback) == "function" then
									aG("ChattedCallback", S.Hooks.OnChattedCallback, bT)
								end
							end)
							S.Hooks.ChattedConn = a3("ChattedHook", bS)
							return bS
						end
						local function bR()
							S.Unloaded = _T
							if type(az) == "table" then
								for k, v in _pr(az) do
									if type(v) == "boolean" then
										az[k] = _F
									end
								end
							end
							for bS in _pr(aA) do
								aI(bS)
							end
							for _, bS in _ip(S.TempConnections) do
								_pc(function()
									if bS and type(bS.Disconnect) == "function" then
										bS:Disconnect()
									end
								end)
							end
							table.clear(S.TempConnections)
							table.clear(S.Framework.ModuleConns)
							bI()
							if type(aN.Toolkit) == "table" and type(aN.Toolkit.cleanup) == "function" then
								_pc(aN.Toolkit.cleanup)
							end
							local bS = aO.hum()
							if bS then
								_pc(function()
									bS.PlatformStand = _F
									bS.WalkSpeed = az.OrigWalkSpeed or 16
								end)
								az.OrigWalkSpeed = nil
							end
							if aE and aE.WaterFloor then
								_pc(function()
									aE.WaterFloor:Destroy()
								end)
								aE.WaterFloor = nil
							end
						end
						aL.IsBanRemote = bA
						aL.RunProtected = bE
						aL.CleanupPreviousScriptState = bF
						aL.ScanBanRemotes = bG
						aL.DisconnectLuaKick = bH
						aL.RestoreDisabledConnections = bI
						aL.InstallNamecallHooks = bJ
						aL.InstallRequireHook = bK
						aL.ScanGCForFourBluesSystems = bL
						aL.RefreshClientProfile = bM
						aL.InstallClientProfileWatcher = bN
						aL.InstallLogWatcher = bO
						aL.InstallGuiServiceGuard = bP
						aL.InstallChattedHook = bQ
						aL.GetTrafficLog = function()
							return S.Hooks.TrafficLog
						end
						aL.UnloadAllHooks = bR
					end
					do
						local bz = { Idle = _F, Sprinting = _T, Crouching = _F, Attacking = _T }
						local function bA()
							if type(S.Data.ClientData) == "table" then
								return S.Data.ClientData
							end
							local bB = aK.RequireModule("ClientData")
							if type(bB) == "table" then
								S.Data.ClientData = bB
							end
							return bB
						end
						local function bB()
							if type(S.Data.Water) == "table" then
								return S.Data.Water
							end
							local bC = aK.RequireModule("Water")
							if type(bC) == "table" then
								S.Data.Water = bC
							end
							return bC
						end
						local function bC()
							if type(S.Data.QuestContents) == "table" then
								return S.Data.QuestContents
							end
							local bD = aK.RequireModule("QuestContents")
							if type(bD) == "table" then
								S.Data.QuestContents = bD
							end
							return bD
						end
						local function bD()
							if type(S.Data.ClientProfile) == "table" then
								return S.Data.ClientProfile
							end
							return aL.RefreshClientProfile()
						end
						local function bE(bF, bG)
							if _tf(bF) ~= "Instance" then
								return nil
							end
							local bH = bF:FindFirstChild(bG)
							if bH and bH:IsA("ValueBase") then
								return bH.Value
							end
							return nil
						end
						local function bF(bG)
							if type(bG) ~= "string" or bG == "" then
								return nil
							end
							local bH = bD()
							if type(bH) == "table" then
								local bI = _rg(bH, bG)
								if bI ~= nil then
									return bI
								end
								if type(bH.Stats) == "table" and bH.Stats[bG] ~= nil then
									return bH.Stats[bG]
								end
								if type(bH.Data) == "table" and bH.Data[bG] ~= nil then
									return bH.Data[bG]
								end
							end
							local bI = bA()
							if type(bI) == "table" then
								if type(bI.Get) == "function" then
									local bJ, bK = _pc(bI.Get, bI, bG)
									if bJ and bK ~= nil then
										return bK
									end
								end
								if type(bI.GetData) == "function" then
									local bJ, bK = _pc(bI.GetData, bI)
									if bJ and type(bK) == "table" and bK[bG] ~= nil then
										return bK[bG]
									end
								end
								if _rg(bI, bG) ~= nil then
									return _rg(bI, bG)
								end
								if type(bI.Stats) == "table" and bI.Stats[bG] ~= nil then
									return bI.Stats[bG]
								end
							end
							if by then
								local ls = by:FindFirstChild("leaderstats")
								local bJ = bE(ls, bG)
								if bJ ~= nil then
									return bJ
								end
								for _, bK in _ip({ "Data", "Stats", "PlayerData", "Values" }) do
									local bL = by:FindFirstChild(bK)
									local bM = bE(bL, bG)
									if bM ~= nil then
										return bM
									end
								end
								local bK = aO.attr(by, bG)
								if bK ~= nil then
									return bK
								end
								local ch = by.Character
								if ch then
									local bL = aO.attr(ch, bG)
									if bL ~= nil then
										return bL
									end
								end
							end
							return nil
						end
						local function bG(bH)
							local bI = bF(bH)
							if bI ~= nil and bI ~= _F and bI ~= "" then
								return bI
							end
							return "-"
						end
						local function bH()
							local bI = bF("Beli") or bF("Belly") or bF("Money")
							if type(bI) == "number" then
								return bI, aO.commas(bI)
							end
							local n = _tn(bI)
							if n then
								return n, aO.commas(n)
							end
							return 0, "-"
						end
						local function bI()
							local bJ = bF("Bounty") or bF("Honor")
							if type(bJ) == "number" then
								return bJ, aO.commas(bJ)
							end
							local n = _tn(bJ)
							if n then
								return n, aO.commas(n)
							end
							return 0, "-"
						end
						local function bJ()
							local bK = bF("Level") or bF("Lvl")
							return _tn(bK) or 0
						end
						local function bK()
							local bL = bF("StatPoints") or bF("SkillPoints") or bF("Points")
							return _tn(bL) or 0
						end
						local function bL()
							local bM = bF("Fruit") or bF("DevilFruit") or bF("CurrentFruit")
							local bN = bF("StoredFruit") or bF("Stored")
							local bO = nil
							local ch = aO.char()
							local bp = by and by:FindFirstChild("Backpack")
							for _, bP in _ip({ ch, bp }) do
								if bP then
									for _, bQ in _ip(bP:GetChildren()) do
										if bQ:IsA("Tool") and bQ.Name:lower():find("fruit", 1, _T) then
											bO = bQ.Name
											break
										end
									end
								end
								if bO then
									break
								end
							end
							return { equipped = bM and _ts(bM) or "None", stored = bN and _ts(bN) or "None", held = bO }
						end
						local function bM()
							local bN, bO = bH()
							local bP, bQ = bI()
							local bR = bL()
							return {
								level = bJ(),
								beli = bN,
								beliText = bO,
								bounty = bP,
								bountyText = bQ,
								statPoints = bK(),
								strength = _tn(bF("Strength")) or 0,
								defense = _tn(bF("Defense")) or 0,
								sword = _tn(bF("Sword")) or 0,
								fruitStat = _tn(bF("DevilFruit")) or _tn(bF("FruitMastery")) or 0,
								fruit = bR.equipped,
								storedFruit = bR.stored,
								heldFruit = bR.held,
								race = _ts(bF("Race") or "-"),
								grade = _ts(bF("Grade") or "-"),
								style = _ts(bF("Style") or bF("FightingStyle") or "-"),
								seaLevel = aO.sea(),
							}
						end
						local function bN()
							local ch = aO.char()
							if not ch then
								return {
									alive = _F,
									state = "Respawning",
									attacking = _F,
									blocking = _F,
									parrying = _F,
									stunned = _F,
									ragdolled = _F,
									posture = 0,
									maxPosture = 100,
									stamina = 0,
									maxStamina = 100,
									oxygen = 100,
									maxOxygen = 100,
								}
							end
							local bO = _ts(aO.attr(ch, "ClientState") or aO.attr(ch, "State") or "Idle")
							local bP = aO.attr(ch, "Attacking") == _T or bz[bO] == _T
							local bQ = aO.attr(ch, "Blocking") == _T
							local bR = aO.attr(ch, "Parrying") == _T
							local bS = aO.attr(ch, "Stunned") == _T
							local bT = aO.attr(ch, "Ragdolled") == _T or aO.attr(ch, "Ragdoll") == _T
							local bU = _tn(aO.attr(ch, "Posture") or bF("Posture")) or 0
							local bV = _tn(aO.attr(ch, "MaxPosture") or bF("MaxPosture")) or 100
							local bW = _tn(aO.attr(ch, "Stamina") or bF("Stamina")) or 0
							local bX = _tn(aO.attr(ch, "MaxStamina") or bF("MaxStamina")) or 100
							local bY = _tn(aO.attr(ch, "Oxygen") or bF("Oxygen")) or 100
							local bZ = _tn(aO.attr(ch, "MaxOxygen") or bF("MaxOxygen")) or 100
							local b0 = aO.hum()
							return {
								alive = b0 ~= nil and b0.Health > 0,
								state = bO,
								attacking = bP,
								blocking = bQ,
								parrying = bR,
								stunned = bS,
								ragdolled = bT,
								posture = bU,
								maxPosture = bV,
								stamina = bW,
								maxStamina = bX,
								oxygen = bY,
								maxOxygen = bZ,
							}
						end
						local function bO()
							local bP = {}
							if not workspace then
								return bP
							end
							for _, bQ in _ip(workspace:GetDescendants()) do
								if (bQ:IsA("Tool") or bQ:IsA("Model")) and bQ.Name:lower():find("fruit", 1, _T) then
									if not (bc and bc:GetPlayerFromCharacter(bQ.Parent)) then
										local p = aO.pos(bQ)
										if p then
											_tin(bP, { inst = bQ, name = bQ.Name, pos = p })
										end
									end
								end
							end
							return bP
						end
						local function bP()
							local bQ = {}
							if not workspace then
								return bQ
							end
							for _, bR in _ip(workspace:GetDescendants()) do
								if (bR:IsA("Model") or bR:IsA("BasePart")) and bR.Name:lower():find("chest", 1, _T) then
									local p = aO.pos(bR)
									if p then
										local bS = aO.attr(bR, "Opened") == _T or aO.attr(bR, "Looted") == _T
										if not bS then
											_tin(
												bQ,
												{
													inst = bR,
													name = bR.Name,
													pos = p,
													rarity = _ts(aO.attr(bR, "Rarity") or "Common"),
												}
											)
										end
									end
								end
							end
							return bQ
						end
						local function bQ(bR)
							local bS = {}
							if not workspace then
								return bS
							end
							local bT = type(bR) == "string" and bR:lower() or nil
							local bU = workspace:FindFirstChild("NPCs")
								or workspace:FindFirstChild("Interactables")
								or workspace
							for _, bV in _ip(bU:GetChildren()) do
								if bV:IsA("Model") and not (bc and bc:GetPlayerFromCharacter(bV)) then
									if
										not aO.isMob(bV)
										or aO.attr(bV, "QuestNPC") == _T
										or aO.attr(bV, "npcId") ~= nil
									then
										local p = aO.pos(bV)
										if p then
											local bW = bV.Name:lower()
											if not bT or bW:find(bT, 1, _T) then
												_tin(bS, { inst = bV, name = bV.Name, pos = p })
											end
										end
									end
								end
							end
							return bS
						end
						local function bR(bS)
							local bT = {}
							if not bc then
								return bT
							end
							for _, bU in _ip(bc:GetPlayers()) do
								if not bS or bU ~= by then
									local bV = (bU.DisplayName ~= bU.Name) and (" (@" .. bU.Name .. ")") or ""
									_tin(bT, _ts(bU.DisplayName) .. bV)
								end
							end
							table.sort(bT)
							return bT
						end
						local function bS(bT)
							local bU = _mx(0, _mf(aZ() - (S.Framework.StartedAt or aZ())))
							local bV = _mf(bU / 3600)
							local bW = _mf((bU % 3600) / 60)
							local bX = bU % 60
							if bT then
								if bV > 0 then
									return _sf("%dh %02dm", bV, bW)
								end
								return _sf("%dm %02ds", bW, bX)
							end
							if bV > 0 then
								return _sf("%dh %dm up", bV, bW)
							elseif bW > 0 then
								return _sf("%dm up", bW)
							end
							return _sf("%ds up", bX)
						end
						local function bT()
							local bU = bM()
							bU.uptime = bS(_T)
							bU.playerCount = bc and #bc:GetPlayers() or 0
							bU.blockedKicks = S.Hooks.BlockedKicks or 0
							return bU
						end
						aM.GetClientDataModule = bA
						aM.GetWaterModule = bB
						aM.GetQuestContentsModule = bC
						aM.GetClientProfile = bD
						aM.ReadStat = bF
						aM.ReadStatDisplay = bG
						aM.GetBeli = bH
						aM.GetBounty = bI
						aM.GetLevel = bJ
						aM.GetStatPoints = bK
						aM.GetFruitInfo = bL
						aM.GetPlayerStatsSummary = bM
						aM.GetCharacterCombatStates = bN
						aM.GetWorldFruits = bO
						aM.GetWorldChests = bP
						aM.GetWorldNPCs = bQ
						aM.GetOnlinePlayersFormatted = bR
						aM.FormatUptime = bS
						aM.GetSessionTelemetry = bT
					end
					do
						local function bz()
							return S.Framework.Folder .. "/visited_" .. _ts(game.PlaceId) .. ".json"
						end
						local function bA()
							return S.Framework.Folder .. "/rejoin_spot.json"
						end
						local function bB(bC)
							local bD = _ts(bC or "")
							local bE = bD:match("gameInstanceId=([%x%-]+)")
							if not bE then
								bE = bD:match("^%s*(%x+%-%x+%-%x+%-%x+%-%x+)%s*$")
							end
							if not bE then
								return nil, nil, "That isn't a server link"
							end
							local bF = _tn(bD:match("placeId=(%d+)")) or _tn(bD:match("/games/(%d+)")) or game.PlaceId
							return bF, bE, nil
						end
						local function bC(bD, bE)
							if not bj or not by then
								return _F, "TeleportService unavailable"
							end
							local ok, bF = _pc(bj.TeleportToPlaceInstance, bj, bD or game.PlaceId, bE, by)
							if not ok then
								a0("Server Join", "Couldn't join that server", 3, "Warning")
							end
							return ok == _T, bF
						end
						local function bD(bE, bF)
							local bG = (bE == "Asc" or bE == "Desc") and bE or "Asc"
							local bH = _tn(bF) or 100
							local bI = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=%d",
								game.PlaceId,
								bG,
								bH
							)
							local bJ, bK = _pc(game.HttpGet, game, bI)
							if not bJ or type(bK) ~= "string" then
								local bL, bM = a9({ Url = bI, Method = "GET" })
								if bL and type(bM) == "table" and type(bM.Body) == "string" then
									bK = bM.Body
								else
									return {}
								end
							end
							if not bk then
								return {}
							end
							local bL, bM = _pc(bk.JSONDecode, bk, bK)
							if not bL or type(bM) ~= "table" then
								return {}
							end
							local bN = {}
							for _, bO in _ip(bM.data or {}) do
								if type(bO) == "table" and bO.id and bO.id ~= game.JobId then
									local bP = _tn(bO.playing) or 0
									local bQ = _tn(bO.maxPlayers) or 0
									if bQ > 0 and bP < bQ then
										_tin(bN, bO)
									end
								end
							end
							return bN
						end
						local function bE(bF)
							if S.Framework.HopBusy then
								return _F
							end
							local bG = aZ()
							if bG - (S.Framework.LastHopAt or 0) < 5 then
								a0("Server Hop", "Cooldown, skipping.", 2, "Info")
								return _F
							end
							S.Framework.LastHopAt = bG
							local bH = _ts(bF or aH("HopTo", az.HopTo or "Random"))
							local bI = a6(bz(), {})
							local bJ = (bH == "Smallest") and "Asc" or "Desc"
							local bK = bD(bJ, 100)
							local bL = {}
							local bM = os.time() - 900
							for _, bN in _ip(bK) do
								if (_tn(bI[bN.id]) or 0) < bM then
									_tin(bL, bN)
								end
							end
							if #bL > 0 then
								bK = bL
							end
							if #bK > 0 then
								if bH == "Smallest" then
									table.sort(bK, function(a, b)
										return (_tn(a.playing) or 0) < (_tn(b.playing) or 0)
									end)
								elseif bH == "Lowest Ping" then
									table.sort(bK, function(a, b)
										return (_tn(a.ping) or 9999) < (_tn(b.ping) or 9999)
									end)
								elseif bH == "Fullest" then
									table.sort(bK, function(a, b)
										return (_tn(a.playing) or 0) > (_tn(b.playing) or 0)
									end)
								else
									for i = #bK, 2, -1 do
										local j = math.random(1, i)
										bK[i], bK[j] = bK[j], bK[i]
									end
								end
								S.Framework.HopBusy = _T
								local bN = nil
								local bO = nil
								if bj and bj.TeleportInitFailed then
									bO = bj.TeleportInitFailed:Connect(function(_, bP, bQ)
										bN = _ts(bQ or bP or "TeleportInitFailed")
									end)
								end
								local bP = game.JobId
								bI[bP] = os.time()
								local bQ = _mn(5, #bK)
								local bR = _F
								for bS = 1, bQ do
									local bT = bK[bS]
									bI[bT.id] = os.time()
									a7(bz(), bI)
									bN = nil
									local bU = bC(game.PlaceId, bT.id)
									if bU then
										local bV = 0
										while bV < 10 and game.JobId == bP and not bN and not S.Unloaded do
											_tkw(1)
											bV += 1
										end
										if game.JobId ~= bP then
											bR = _T
											break
										end
									end
								end
								if bO then
									_pc(function()
										bO:Disconnect()
									end)
								end
								S.Framework.HopBusy = _F
								if bR then
									return _T
								end
							end
							if bj and by then
								_pc(bj.Teleport, bj, game.PlaceId, by)
							end
							return _F
						end
						local function bF()
							local bG = aO.root()
							if not bG then
								return _F
							end
							return a7(
								bA(),
								{ place = game.PlaceId, at = os.time(), cf = { bG.CFrame:GetComponents() } }
							)
						end
						local function bG()
							local bH = a6(bA(), {})
							if type(bH) ~= "table" or _tn(bH.place) ~= game.PlaceId then
								return _F
							end
							if (os.time() - (_tn(bH.at) or 0)) > 180 or type(bH.cf) ~= "table" or #bH.cf < 12 then
								return _F
							end
							a8(bA())
							_tks(function()
								local bI = aO.root()
								local bJ = 0
								while not bI and bJ < 10 and not S.Unloaded do
									_tkw(0.25)
									bJ += 0.25
									bI = aO.root()
								end
								if bI then
									local cf = _cf(table.unpack(bH.cf, 1, 12))
									_pc(function()
										bI.CFrame = cf
									end)
								end
							end)
							return _T
						end
						local function bH()
							bF()
							local bI = aW()
							local bJ = type(bI) == "table" and _rg(bI, "AUTOEXEC_CODE")
							local bK = _rg(aP, "queue_on_teleport")
							if type(bK) == "function" and type(bJ) == "string" and bJ ~= "" then
								_pc(bK, bJ)
							end
							a0("Rejoin", "Rejoining this server", 2, "Info")
							return bC(game.PlaceId, game.JobId)
						end
						local function bI(bJ, bK, bL, bM, bN)
							local bO = _ts(bJ or ""):gsub("%s+", "")
							if bO == "" or not bO:find("^https?://") or not bk then
								return _F, "invalid_webhook"
							end
							local bP = {
								title = _ts(bK or "Four Blues"),
								description = _ts(bL or ""),
								color = _tn(bN) or 0x5865F2,
								footer = { text = "Katalyst • Four Blues" },
							}
							if type(bM) == "table" and #bM > 0 then
								bP.fields = bM
							end
							local bQ, bR = _pc(function()
								return DateTime.now():ToIsoDate()
							end)
							if bQ and bR then
								bP.timestamp = bR
							end
							local bS, bT = _pc(
								bk.JSONEncode,
								bk,
								{
									username = "Katalyst",
									avatar_url = "https://cdn.discordapp.com/embed/avatars/0.png",
									embeds = { bP },
								}
							)
							if not bS then
								return _F, "json_encode_failed"
							end
							return a9({ Url = bO, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = bT })
						end
						local function bJ(bK, bL)
							if not aH("FruitWebhookAlerts", _F) then
								return _F
							end
							local bM = aH("WebhookUrl", az.WebhookUrl or "")
							if _ts(bM) == "" then
								return _F
							end
							local bN = {
								{ name = "Fruit", value = _ts(bK or "Unknown"), inline = _T },
								{ name = "Event", value = _ts(bL or "Spawned"), inline = _T },
								{ name = "JobId", value = _ts(game.JobId):sub(1, 16), inline = _T },
							}
							return bI(bM, "Devil Fruit Alert", "", bN, 0xFF6EE0)
						end
						local function bK()
							local bL = aH("WebhookUrl", az.WebhookUrl or "")
							if _ts(bL) == "" then
								return _F
							end
							local bM = aM.GetSessionTelemetry()
							local bN = {
								{ name = "Uptime", value = _ts(bM.uptime), inline = _T },
								{ name = "Level", value = _ts(bM.level), inline = _T },
								{ name = "Beli", value = _ts(bM.beliText), inline = _T },
								{ name = "Bounty", value = _ts(bM.bountyText), inline = _T },
								{ name = "Fruit", value = _ts(bM.fruit), inline = _T },
								{ name = "Stored Fruit", value = _ts(bM.storedFruit), inline = _T },
							}
							return bI(bL, "Four Blues Session Stats", _ts(by and by.Name or "Player"), bN, 0x5865F2)
						end
						local bL = { Open = _T, Main = _T, Unloaded = _T, Flags = _T }
						local function bM(bN)
							if type(bN) ~= "string" or bL[bN] then
								return _F
							end
							if bN:find("^_ZeroColor_") or bN:find("^_ZeroFav") or bN:sub(1, 2) == "__" then
								return _F
							end
							return _T
						end
						local function bN(bO)
							if _tf(bO) == "Color3" then
								return { __t = "Color3", r = bO.R, g = bO.G, b = bO.B }
							elseif _tf(bO) == "EnumItem" then
								return { __t = "Enum", v = _ts(bO) }
							end
							return bO
						end
						local function bO()
							local bP = _rg(aP, "listfiles")
							if type(bP) ~= "function" then
								return {}
							end
							local bQ, bR = _pc(bP, S.Framework.Folder .. "/configs")
							if not bQ or type(bR) ~= "table" then
								return {}
							end
							local bS = {}
							for _, bT in _ip(bR) do
								local bU = _ts(bT):match("([^/\\]+)%.json$")
								if bU and not bU:find("^_") then
									_tin(bS, bU)
								end
							end
							table.sort(bS)
							return bS
						end
						local function bP()
							return a6(S.Framework.CollapseFile, {})
						end
						local function bQ()
							return a6(S.Framework.LayoutFile, {})
						end
						local function bR(bS, bT, bU)
							if type(bS) == "number" then
								return "rbxassetid://" .. _ts(bS)
							end
							if type(bS) == "string" then
								if bS:find("rbxassetid://", 1, _T) then
									return bS
								end
								local bV = type(bT) == "table" and bT or {}
								local bW = type(bU) == "table" and bU or {}
								local bX = bV[bS]
								if bX then
									return "rbxassetid://" .. _ts(bX)
								end
								local bY = bW[bS] and bV[bW[bS]]
								if bY then
									return "rbxassetid://" .. _ts(bY)
								end
							end
							return ""
						end
						local function bS(bT, bU)
							local bV = _ts(bU or bT or "")
							if bV == "" then
								return nil
							end
							if S.Framework.CachedImages[bV] then
								return S.Framework.CachedImages[bV]
							end
							while S.Framework.ImageLocks[bV] do
								_tkw()
							end
							if S.Framework.CachedImages[bV] then
								return S.Framework.CachedImages[bV]
							end
							S.Framework.ImageLocks[bV] = _T
							local bW = nil
							local bX, bY = a9({ Url = _ts(bT), Method = "GET" })
							local bZ = _rg(aP, "writefile")
							local b0 = _rg(aP, "getcustomasset")
							if bX and type(bY) == "table" and bY.StatusCode == 200 and type(bY.Body) == "string" then
								if type(bZ) == "function" and type(b0) == "function" then
									local b1 = "KatalystHub/assets/" .. bV:gsub("[^%w_%-]", "_") .. ".png"
									if _pc(bZ, b1, bY.Body) then
										local b2, b3 = _pc(b0, b1)
										if b2 and type(b3) == "string" and b3 ~= "" then
											bW = b3
										end
									end
								end
							end
							S.Framework.CachedImages[bV] = bW
							S.Framework.ImageLocks[bV] = _F
							return bW
						end
						local function bT(bU, bV, bW)
							local c1 = bU or _cr(96, 165, 250)
							local c2 = bV or c1
							if bW then
								return ColorSequence.new({
									ColorSequenceKeypoint.new(0, c1),
									ColorSequenceKeypoint.new(0.5, c2),
									ColorSequenceKeypoint.new(1, c1),
								})
							end
							return ColorSequence.new(c1, c2)
						end
						local function bU(bV)
							if not aw or type(aw.Theme) ~= "table" or type(bV) ~= "table" then
								return
							end
							for k, v in _pr(bV) do
								aw.Theme[k] = v
							end
							if type(aw.Registry) == "table" then
								for bW, bX in _pr(aw.Registry) do
									if _tf(bW) == "Instance" and bW.Parent and type(bX) == "table" then
										for bY, bZ in _pr(bX) do
											if aw.Theme[bZ] ~= nil then
												_pc(function()
													bW[bY] = aw.Theme[bZ]
												end)
											end
										end
									else
										aw.Registry[bW] = nil
									end
								end
							end
							if type(aw.Refreshers) == "table" then
								for _, fn in _pr(aw.Refreshers) do
									if type(fn) == "function" then
										_pc(fn)
									end
								end
							end
							if type(aw.ApplyGradients) == "function" then
								_pc(aw.ApplyGradients, aw)
							end
							if type(aw.ApplyGlow) == "function" then
								_pc(aw.ApplyGlow, aw)
							end
						end
						local function bV(bW, bX, bY, bZ, b0)
							if _tf(bW) ~= "Instance" or not bf then
								return nil
							end
							local tw = bf:Create(
								bW,
								_tw(_tn(bY) or 0.18, bZ or Enum.EasingStyle.Quart, b0 or Enum.EasingDirection.Out),
								bX
							)
							tw:Play()
							return tw
						end
						local function bW(bX, l, r, t, b)
							local p = _iw("UIPadding")
							p.PaddingLeft = UDim.new(0, l or 0)
							p.PaddingRight = UDim.new(0, r or l or 0)
							p.PaddingTop = UDim.new(0, t or l or 0)
							p.PaddingBottom = UDim.new(0, b or t or l or 0)
							p.Parent = bX
							return p
						end
						local function bX(bY, bZ, b0, b1, b2)
							local l = _iw("UIListLayout")
							l.Padding = UDim.new(0, bZ or 0)
							l.FillDirection = b0 or Enum.FillDirection.Vertical
							l.SortOrder = Enum.SortOrder.LayoutOrder
							l.HorizontalAlignment = b1 or Enum.HorizontalAlignment.Left
							l.VerticalAlignment = b2 or Enum.VerticalAlignment.Top
							l.Parent = bY
							return l
						end
						local function bY()
							if not be or not be.RenderStepped then
								return 60
							end
							local t0 = aZ()
							for _ = 1, 5 do
								be.RenderStepped:Wait()
							end
							local dt = aZ() - t0
							if dt > 0 then
								return _mf(5 / dt + 0.5)
							end
							return 60
						end
						local function bZ(b0, b1)
							local a = _tn(b0) or 1337
							local b = _tn(b1) or 7331
							local b2 = 1
							local b3 = 48271
							return function(lo, hi)
								local b4 = b3 * a + b
								local b5 = (b4 % b3) + b2
								b2 += 1
								a = b5
								b = ((b4 % 4859) * b3) % 5781
								local b6 = _tn(lo) or 1
								local b7 = _tn(hi) or 100
								local b8 = _mx(1, b7 - b6 + 1)
								return b6 + (b5 % b8)
							end
						end
						local function b0(b1)
							local b2 = _ts(b1 or "")
							if not bc then
								return b2
							end
							for _, b3 in _ip(bc:GetPlayers()) do
								for _, nm in _ip({ b3.Name, b3.DisplayName }) do
									if type(nm) == "string" and #nm >= 3 then
										local b4 = nm:gsub("%p", "%%%0")
										local b5 = (b3 == by) and "me" or "a player"
										b2 = b2:gsub(b4, b5)
									end
								end
							end
							return b2
						end
						local function b1(b2, b3)
							if type(b2) ~= "string" or type(b3) ~= "table" then
								return nil, nil
							end
							local b4 = {}
							local b5 = {}
							for b6, b7 in b2:gmatch("%[%[%s*(%a+)%s*:?%s*(.-)%s*%]%]") do
								local fn = b3[b6:lower()]
								if type(fn) == "function" and #b4 < 3 then
									local ok, b8 = _pc(fn, b7)
									local b9 = (b7 ~= "") and (": " .. b7) or ""
									local b_ = ok and _ts(b8 or "couldn't read that") or "couldn't read that"
									_tin(b4, "[[" .. b6:lower() .. b9 .. "]]\n" .. b_)
									_tin(b5, (b7 ~= "") and b7 or "you")
								end
							end
							if #b4 == 0 then
								return nil, nil
							end
							return _tcc(b4, "\n\n"), _tcc(b5, ", ")
						end
						local function b2(b3)
							if not bk then
								return _F
							end
							local b4, b5 = _pc(bk.JSONEncode, bk, b3 or {})
							if not b4 then
								return _F
							end
							local b6, b7 = a9({
								Url = "",
								Method = "POST",
								Headers = { ["Content-Type"] = "application/json" },
								Body = b5,
							})
							if b6 and type(b7) == "table" then
								return b7.StatusCode == 200 or b7.StatusCode == nil
							end
							return _F
						end
						local function b3(b4)
							local b5 = {}
							if type(b4) ~= "table" then
								return b5
							end
							for _, b6 in _ip(b4) do
								if type(b6) == "table" and b6.id then
									local b7 = _tn(b6.updated) or 0
									local b8 = _tn(S.Framework.SeenAnnouncements[b6.id]) or -1
									if b8 < b7 then
										S.Framework.SeenAnnouncements[b6.id] = b7
										_tin(b5, b6)
									end
								end
							end
							return b5
						end
						local function b4(b5, b6)
							local b7 = _ts(b5 or os.date("%Y-%m-%d_%H-%M-%S")):gsub("[^%w_%-]", "_")
							local b8 = S.Framework.Folder .. "/scripts/" .. b7 .. ".lua"
							a5(S.Framework.Folder .. "/scripts")
							local b9 = _rg(aP, "writefile")
							if type(b9) ~= "function" then
								return _F, "writefile unavailable"
							end
							local ok = _pc(b9, b8, _ts(b6 or ""))
							if ok then
								a0("Scripts", "Saved it to your workspace: " .. b8, 3, "Info")
								return _T, b8
							end
							a0("Scripts", "Couldn't save it", 3, "Error")
							return _F, "write failed"
						end
						local function b5()
							for id, b6 in _pr(S.Framework.UserScripts) do
								if type(b6) == "table" and type(b6.stop) == "function" then
									_pc(b6.stop)
								end
								S.Framework.UserScripts[id] = nil
							end
						end
						local b6 = {}
						b6.alive = _T
						b6.char = aO.char
						b6.root = aO.root
						b6.hum = aO.hum
						b6.pos = aO.pos
						b6.tp = aO.tp
						b6.glide = aO.glide
						b6.prompt = aK.FirePrompt
						b6.click = aK.FireClick
						b6.touch = aK.FireTouch
						function b6.wait(b7)
							local b8 = aZ() + (_tn(b7) or 0.1)
							while b6.alive and not S.Unloaded and aZ() < b8 do
								_tkw(_mn(0.1, b8 - aZ()))
							end
							return b6.alive and not S.Unloaded
						end
						function b6.find(b7, b8)
							local b9 = aO.root()
							if not b9 or not workspace then
								return nil, math.huge
							end
							local b_ = _tn(b8) or math.huge
							local ca = _ts(b7 or ""):lower()
							local cc, ce = nil, b_
							for _, cg in _ip(workspace:GetDescendants()) do
								if cg:IsA("BasePart") or cg:IsA("Model") then
									if ca == "" or cg.Name:lower():find(ca, 1, _T) then
										local p = aO.pos(cg)
										if p then
											local d = (p - b9.Position).Magnitude
											if d < ce then
												ce = d
												cc = cg
											end
										end
									end
								end
							end
							return cc, ce
						end
						function b6.nearest(b7, b8)
							return b6.find(b7, b8)
						end
						function b6.loop(b7, fn)
							local b8 = _T
							_tks(function()
								while b8 and b6.alive and not S.Unloaded do
									aL.RunProtected(fn)
									_tkw(_tn(b7) or 0.1)
								end
							end)
							return function()
								b8 = _F
							end
						end
						function b6.frame(fn)
							if not be or not be.RenderStepped then
								return nil
							end
							return a2(be.RenderStepped:Connect(function(dt)
								if b6.alive and not S.Unloaded then
									_pc(fn, dt)
								end
							end))
						end
						function b6.on(b7, fn)
							if not b7 or type(b7.Connect) ~= "function" then
								return nil
							end
							return a2(b7:Connect(function(...)
								if b6.alive and not S.Unloaded then
									_pc(fn, ...)
								end
							end))
						end
						function b6.unesp(b7)
							local b8 = S.Framework.EspObjects[b7]
							if b8 then
								S.Framework.EspObjects[b7] = nil
								if b8.c then
									_pc(function()
										b8.c:Disconnect()
									end)
								end
								if b8.h then
									_pc(function()
										b8.h:Destroy()
									end)
								end
								if b8.bb then
									_pc(function()
										b8.bb:Destroy()
									end)
								end
							end
						end
						function b6.esp(b7, b8, b9)
							local b_ = b7
							if _tf(b7) == "Instance" and b7:IsA("Player") then
								b_ = b7.Character
							end
							if _tf(b_) ~= "Instance" then
								return nil
							end
							b6.unesp(b_)
							local ca = b9 or (aw and aw.Theme and aw.Theme.Accent) or _cr(0, 210, 255)
							local hl = _iw("Highlight")
							hl.FillColor = ca
							hl.OutlineColor = ca
							hl.FillTransparency = 0.65
							hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
							hl.Adornee = b_
							hl.Parent = b_
							local bb = nil
							local cc = b_:IsA("BasePart") and b_
								or b_:FindFirstChild("HumanoidRootPart")
								or b_:FindFirstChildWhichIsA("BasePart")
							if cc then
								bb = _iw("BillboardGui")
								bb.Size = _uo(160, 26)
								bb.StudsOffset = _vn(0, 3, 0)
								bb.AlwaysOnTop = _T
								bb.Adornee = cc
								bb.Parent = cc
								local ce = _iw("TextLabel")
								ce.Size = _us(1, 1)
								ce.BackgroundTransparency = 1
								ce.Text = _ts(b8 or b_.Name)
								ce.TextColor3 = ca
								ce.TextStrokeTransparency = 0.2
								ce.TextSize = 13
								ce.Font = Enum.Font.GothamBold
								ce.Parent = bb
							end
							local ce = b_.AncestryChanged:Connect(function(_, cg)
								if not cg then
									b6.unesp(b_)
								end
							end)
							S.Framework.EspObjects[b_] = { h = hl, bb = bb, c = ce }
							return S.Framework.EspObjects[b_]
						end
						function b6.make(b7, b8)
							local b9 = _iw(b7)
							local b_ = nil
							if type(b8) == "table" then
								for k, v in _pr(b8) do
									if k == "Parent" then
										b_ = v
									else
										_pc(function()
											b9[k] = v
										end)
									end
								end
							end
							if b_ then
								b9.Parent = b_
							end
							return b9
						end
						function b6.gui()
							local b7 = _rg(aP, "gethui")
							if type(b7) == "function" then
								local ok, b8 = _pc(b7)
								if ok and _tf(b8) == "Instance" then
									return b8
								end
							end
							return bx
						end
						function b6.notify(b7, b8)
							a0("Katalyst", b7, b8 or 3)
						end
						function b6.cleanup()
							b6.alive = _F
							local b7 = {}
							for k in _pr(S.Framework.EspObjects) do
								_tin(b7, k)
							end
							for _, k in _ip(b7) do
								b6.unesp(k)
							end
						end
						local function b7(b8, b9)
							local b_ = _rg(aP, "loadstring")
							if type(b_) ~= "function" then
								return _F, "loadstring unavailable"
							end
							local fn, ca = b_(_ts(b9 or ""))
							if type(fn) ~= "function" then
								return _F, _ts(ca or "compile failed")
							end
							S.Framework.ScriptSeq += 1
							local cc = S.Framework.ScriptSeq
							local ce = { Zero = b6, require = aK.RequireModule, remotes = aK, data = aM }
							local cg = {
								id = cc,
								name = _ts(b8 or ("Script " .. os.date("%H.%M"))),
								alive = _T,
								stop = function()
									S.Framework.UserScripts[cc] = nil
								end,
							}
							S.Framework.UserScripts[cc] = cg
							_tks(function()
								aL.RunProtected(function()
									fn(ce)
								end, function(ci)
									a0("Script Error", _ts(ci), 4, "Error")
								end)
							end)
							return _T, cg
						end
						aN.ParseServerLink = bB
						aN.TeleportToInstanceSafe = bC
						aN.FetchPublicServers = bD
						aN.HopServer = bE
						aN.SaveRejoinSpot = bF
						aN.RestoreRejoinSpotIfPresent = bG
						aN.RejoinSameSpot = bH
						aN.SendDiscordWebhook = bI
						aN.SendFruitWebhook = bJ
						aN.SendStatWebhook = bK
						aN.IsSafeConfigKey = bM
						aN.SerializeConfigValue = bN
						aN.ScanConfigFiles = bO
						aN.ReadCollapseState = bP
						aN.ReadLayoutState = bQ
						aN.ResolveIconAsset = bR
						aN.LoadCachedImage = bS
						aN.BuildShimmerSequence = bT
						aN.ApplyThemePatch = bU
						aN.TweenProp = bV
						aN.AddPadding = bW
						aN.AddListLayout = bX
						aN.MeasureFPS = bY
						aN.CreatePRNG = bZ
						aN.AnonymizePlayerNames = b0
						aN.EvaluateInlineTags = b1
						aN.PostZeroEvent = b2
						aN.FilterUnseenAnnouncements = b3
						aN.ExportUserScript = b4
						aN.RunUserScript = b7
						aN.StopAllUserScripts = b5
						aN.Toolkit = b6
					end
					do
						local function bz()
							if not aw or type(ay) ~= "table" then
								return
							end
							if aQ and type(aQ.AddGroupbox) == "function" then
								if
									a1("BossOffZ")
									or a1("WaitDepth")
									or a1("HealToPct")
									or a1("AutoEat")
									or a1("AutoFruitMoves")
									or a1("AutoStats")
								then
									local bA = aQ:AddGroupbox("Extended Farm & Stats", "sliders")
									if a1("BossOffZ") then
										bA:AddSlider("BossOffZ", {
											Text = "Boss Z Offset",
											Description = "Extra distance behind bosses",
											Default = az.BossOffZ or 0,
											Min = -15,
											Max = 25,
											Decimals = 1,
											Suffix = " studs",
											Callback = function(v)
												az.BossOffZ = _tn(v) or 0
											end,
										})
									end
									if a1("WaitDepth") then
										bA:AddSlider("WaitDepth", {
											Text = "Wait Depth",
											Description = "How far under you wait",
											Default = az.WaitDepth or 10,
											Min = 2,
											Max = 40,
											Decimals = 0,
											Suffix = " studs",
											Callback = function(v)
												az.WaitDepth = _tn(v) or 10
											end,
										})
									end
									if a1("HealToPct") then
										bA:AddSlider("HealToPct", {
											Text = "Heal To %",
											Description = "Returns to fight above this health %",
											Default = az.HealToPct or 85,
											Min = 20,
											Max = 100,
											Decimals = 0,
											Suffix = "%",
											Callback = function(v)
												az.HealToPct = _tn(v) or 85
											end,
										})
									end
									if a1("AutoEat") then
										bA:AddToggle("AutoEat", {
											Text = "Auto Eat",
											Description = "Eats cooked food when you're hungry",
											Default = az.AutoEat == _T,
											Callback = function(v)
												az.AutoEat = v == _T
											end,
										})
									end
									if a1("AutoFruitMoves") then
										bA:AddToggle("AutoFruitMoves", {
											Text = "Auto Fruit Moves",
											Description = "Uses your fruit's moves in a fight",
											Default = az.AutoFruitMoves == _T,
											Callback = function(v)
												az.AutoFruitMoves = v == _T
											end,
										})
									end
									if a1("AutoStats") then
										bA:AddToggle("AutoStats", {
											Text = "Auto Stats",
											Description = "Spends unspent stat points automatically",
											Default = _F,
											Callback = function(v)
												az.AutoStats = v == _T
											end,
										})
									end
									if a1("AutoStatsTarget") then
										bA:AddDropdown("AutoStatsTarget", {
											Text = "Stat Focus",
											Values = { "Strength", "Defense", "Sword", "DevilFruit" },
											Default = "Strength",
											Multi = _F,
											Callback = function(v)
												if type(v) == "string" then
													az.AutoStatsTarget = v
												end
											end,
										})
									end
								end
							end
							if aR and type(aR.AddGroupbox) == "function" then
								if
									a1("OxygenGuard")
									or a1("ParryEarly")
									or a1("ParryDodge")
									or a1("NoSlow")
									or a1("FishBait")
								then
									local bA = aR:AddGroupbox("Survival & Parry Tuning", "shield")
									if a1("OxygenGuard") then
										bA:AddToggle("OxygenGuard", {
											Text = "Oxygen Guard",
											Description = "Surfaces automatically before oxygen runs out",
											Default = az.OxygenGuard == _T,
											Callback = function(v)
												az.OxygenGuard = v == _T
											end,
										})
									end
									if a1("ParryEarly") then
										bA:AddSlider("ParryEarly", {
											Text = "Parry Lead (ms)",
											Description = "How early the parry opens",
											Default = az.ParryEarly or 60,
											Min = 0,
											Max = 250,
											Decimals = 0,
											Suffix = " ms",
											Callback = function(v)
												az.ParryEarly = _tn(v) or 60
											end,
										})
									end
									if a1("ParryDodge") then
										bA:AddToggle("ParryDodge", {
											Text = "Dodge Unblockables",
											Description = "Dashes out of what it can't parry",
											Default = az.ParryDodge ~= _F,
											Callback = function(v)
												az.ParryDodge = v == _T
											end,
										})
									end
									if a1("NoSlow") then
										bA:AddToggle("NoSlow", {
											Text = "No Slow",
											Description = "Keep moving at full speed even when you get stunned or slowed",
											Default = az.NoSlow == _T,
											Callback = function(v)
												az.NoSlow = v == _T
											end,
										})
									end
									if a1("FishBait") then
										bA:AddDropdown("FishBait", {
											Text = "Fish Bait",
											Values = { "Common Bait", "Rare Bait", "Epic Bait", "Legendary Bait" },
											Default = "Common Bait",
											Multi = _F,
											Callback = function(v)
												if type(v) == "string" then
													az.FishBait = v
												end
											end,
										})
									end
								end
							end
							if aS and type(aS.AddGroupbox) == "function" then
								if a1("InfiniteJumpHeight") or a1("JumpFix") or a1("BunnyHop") or a1("WalkOnWater") then
									local bA = aS:AddGroupbox("Jump & Water", "arrow-big-up")
									if a1("InfiniteJumpHeight") then
										bA:AddSlider("InfiniteJumpHeight", {
											Text = "Jump Height",
											Default = az.InfiniteJumpHeight or 50,
											Min = 20,
											Max = 200,
											Decimals = 0,
											Callback = function(v)
												az.InfiniteJumpHeight = _tn(v) or 50
											end,
										})
									end
									if a1("JumpFix") then
										bA:AddToggle("JumpFix", {
											Text = "Ignore Jump Lock",
											Default = az.JumpFix == _T,
											Callback = function(v)
												az.JumpFix = v == _T
											end,
										})
									end
									if a1("BunnyHop") then
										bA:AddToggle("BunnyHop", {
											Text = "Bunny Hop",
											Description = "Automatically jump again the instant you touch the ground",
											Default = az.BunnyHop == _T,
											Callback = function(v)
												az.BunnyHop = v == _T
											end,
										})
									end
									if a1("WalkOnWater") then
										bA:AddToggle("WalkOnWater", {
											Text = "Walk On Water",
											Description = "Places a sea-level support surface under your feet",
											Default = _F,
											Callback = function(v)
												az.WalkOnWater = v == _T
												if not v and aE.WaterFloor then
													_pc(function()
														aE.WaterFloor:Destroy()
													end)
													aE.WaterFloor = nil
												end
											end,
										})
									end
								end
							end
							if aT and type(aT.AddGroupbox) == "function" then
								if
									a1("MobESPMaxDist")
									or a1("ESPDist")
									or a1("FruitAlert")
									or a1("WorldEsp_chests")
								then
									local bA = aT:AddGroupbox("World ESP & Alerts", "bell")
									if a1("MobESPMaxDist") then
										bA:AddSlider("MobESPMaxDist", {
											Text = "Mob ESP Distance",
											Default = az.MobESPMaxDist or 1500,
											Min = 100,
											Max = 5000,
											Decimals = 0,
											Suffix = " studs",
											Callback = function(v)
												az.MobESPMaxDist = _tn(v) or 1500
											end,
										})
									end
									if a1("ESPDist") then
										bA:AddSlider("ESPDist", {
											Text = "Player ESP Distance",
											Default = az.ESPDist or 7520,
											Min = 100,
											Max = 10000,
											Decimals = 0,
											Suffix = " studs",
											Callback = function(v)
												az.ESPDist = _tn(v) or 7520
											end,
										})
									end
									if a1("FruitAlert") then
										bA:AddToggle("FruitAlert", {
											Text = "Fruit Alert",
											Description = "Tells you when a fruit shows up",
											Default = az.FruitAlert == _T,
											Callback = function(v)
												az.FruitAlert = v == _T
											end,
										})
									end
									if a1("DealerAlert") then
										bA:AddToggle("DealerAlert", {
											Text = "Dealer Alert",
											Description = "Tells you when the dealer lands",
											Default = _F,
											Callback = function(v)
												az.DealerAlert = v == _T
											end,
										})
									end
									if a1("WorldEsp_chests") then
										bA:AddToggle("WorldEsp_chests", {
											Text = "Chest ESP",
											Description = "Shows chests and what's inside",
											Default = az.WorldEsp_chests == _T,
											Callback = function(v)
												az.WorldEsp_chests = v == _T
											end,
										})
									end
									if a1("WorldEsp_travel") then
										bA:AddToggle("WorldEsp_travel", {
											Text = "Travel & Inn ESP",
											Description = "Shows inns and fast travel",
											Default = az.WorldEsp_travel == _T,
											Callback = function(v)
												az.WorldEsp_travel = v == _T
											end,
										})
									end
									if a1("WorldEsp_npcs") then
										bA:AddToggle("WorldEsp_npcs", {
											Text = "Quest NPC ESP",
											Description = "Names the quest givers",
											Default = az.WorldEsp_npcs == _T,
											Callback = function(v)
												az.WorldEsp_npcs = v == _T
											end,
										})
									end
								end
							end
							if aU and type(aU.AddGroupbox) == "function" then
								if a1("AntiKick") or a1("NoKillbricks") or a1("AntiRagdoll") or a1("AntiFling") then
									local bA = aU:AddGroupbox("Protection & Environment", "shield")
									if a1("AntiKick") then
										bA:AddToggle("AntiKick", {
											Text = "Anti Kick",
											Description = "Blocks kicks the game does on your side",
											Default = _F,
											Callback = function(bB)
												az.AntiKick = bB == _T
												if bB then
													aL.InstallNamecallHooks()
													aL.ScanBanRemotes()
													aL.DisconnectLuaKick()
												end
											end,
										})
									end
									if a1("NoKillbricks") then
										bA:AddToggle("NoKillbricks", {
											Text = "No Killbricks",
											Description = "Walk over kill parts without dying",
											Default = az.NoKillbricks == _T,
											Callback = function(v)
												az.NoKillbricks = v == _T
											end,
										})
									end
									if a1("AntiRagdoll") then
										bA:AddToggle("AntiRagdoll", {
											Text = "Anti Ragdoll",
											Description = "Keeps you on your feet, out of seats too",
											Default = az.AntiRagdoll == _T,
											Callback = function(v)
												az.AntiRagdoll = v == _T
											end,
										})
									end
									if a1("AntiFling") then
										bA:AddToggle("AntiFling", {
											Text = "Anti Fling",
											Description = "Stop other players from flinging you",
											Default = az.AntiFling == _T,
											Callback = function(v)
												az.AntiFling = v == _T
											end,
										})
									end
									if a1("NoFog") then
										bA:AddToggle("NoFog", {
											Text = "No Fog",
											Default = az.NoFog == _T,
											Callback = function(v)
												az.NoFog = v == _T
											end,
										})
									end
									if a1("FOVChanger") then
										bA:AddToggle("FOVChanger", {
											Text = "Custom FOV",
											Default = az.FOVChanger == _T,
											Callback = function(v)
												az.FOVChanger = v == _T
											end,
										})
									end
									if a1("FOV") then
										bA:AddSlider("FOV", {
											Text = "FOV",
											Default = az.FOV or 70,
											Min = 40,
											Max = 120,
											Decimals = 0,
											Callback = function(v)
												az.FOV = _tn(v) or 70
											end,
										})
									end
									if a1("InfZoom") then
										bA:AddToggle("InfZoom", {
											Text = "Infinite Zoom",
											Default = az.InfZoom == _T,
											Callback = function(v)
												az.InfZoom = v == _T
											end,
										})
									end
									if a1("PotatoMode") then
										bA:AddToggle("PotatoMode", {
											Text = "Potato Mode",
											Default = az.PotatoMode == _T,
											Callback = function(v)
												az.PotatoMode = v == _T
											end,
										})
									end
								end
								if a1("HopTo") or a1("ServerLink") or a1("KickTimer") or a1("WebhookUrl") then
									local bA = aU:AddGroupbox("Server Browser & Webhooks", "server")
									if a1("HopTo") then
										bA:AddDropdown("HopTo", {
											Text = "Hop Order",
											Values = { "Random", "Smallest", "Lowest Ping", "Fullest" },
											Default = "Random",
											Multi = _F,
											Callback = function(v)
												if type(v) == "string" then
													az.HopTo = v
												end
											end,
										})
									end
									if a1("ServerLink") then
										bA:AddInput("ServerLink", {
											Text = "Join By Link",
											Description = "Paste a server link or ID",
											Default = "",
											Placeholder = "server link",
											Callback = function(v)
												az.ServerLink = _ts(v or "")
											end,
										})
										bA:AddButton({
											Text = "Join Link",
											Description = "Joins the server you pasted",
											Func = function()
												local bB, bC, bD =
													aN.ParseServerLink(az.ServerLink or aH("ServerLink", ""))
												if not bC then
													a0("Server Join", bD or "That isn't a server link", 3, "Warning")
													return
												end
												aN.TeleportToInstanceSafe(bB, bC)
											end,
										})
									end
									if a1("KickTimer") then
										bA:AddToggle("KickTimer", {
											Text = "Kick Timer",
											Description = "Leave the server after a set amount of minutes",
											Default = _F,
											Callback = function(v)
												az.KickTimer = v == _T
												S.Framework.KickTimerStartedAt = aZ()
											end,
										})
									end
									if a1("KickTimerMins") then
										bA:AddSlider("KickTimerMins", {
											Text = "Kick Timer (min)",
											Default = 30,
											Min = 1,
											Max = 240,
											Decimals = 0,
											Suffix = " m",
											Callback = function(v)
												az.KickTimerMins = _tn(v) or 30
											end,
										})
									end
									if a1("WebhookUrl") then
										bA:AddInput("WebhookUrl", {
											Text = "Webhook URL",
											Default = "",
											Placeholder = "https://discord.com/api/webhooks/...",
											Callback = function(v)
												az.WebhookUrl = _ts(v or "")
											end,
										})
									end
									if a1("FruitWebhookAlerts") then
										bA:AddToggle("FruitWebhookAlerts", {
											Text = "Fruit Webhook Alerts",
											Default = _F,
											Callback = function(v)
												az.FruitWebhookAlerts = v == _T
											end,
										})
									end
								end
							end
						end
						aN.AttachMissingControls = bz
						aG("CleanupPreviousScriptState", aL.CleanupPreviousScriptState)
						aG("InstallNamecallHooks", aL.InstallNamecallHooks)
						aG("InstallRequireHook", aL.InstallRequireHook)
						aG("ScanGCForFourBluesSystems", aL.ScanGCForFourBluesSystems)
						aG("ScanBanRemotes", aL.ScanBanRemotes)
						aG("InstallClientProfileWatcher", aL.InstallClientProfileWatcher)
						aG("InstallLogWatcher", aL.InstallLogWatcher, "Zero", function(bA)
							S.Hooks.LastZeroLogError = bA
						end)
						aG("InstallGuiServiceGuard", aL.InstallGuiServiceGuard)
						aG("InstallChattedHook", aL.InstallChattedHook)
						aG("LoadMobSpots", aO.MobSpots.loadFromDisk)
						aG("RestoreRejoinSpot", aN.RestoreRejoinSpotIfPresent)
						aG("AttachMissingControls", bz)
						av.HopServer = aN.HopServer
						av.RejoinSameSpot = aN.RejoinSameSpot
						av.SendWebhook = aN.SendDiscordWebhook
						av.Toolkit = aN.Toolkit
						av.readStat = aM.ReadStat
						av.getBeli = aM.GetBeli
						av.getBounty = aM.GetBounty
						local bA = 0
						_tin(S.StepHooks, {
							name = "FourBlues_ClientProfileAndSpots",
							fn = function()
								if S.Unloaded then
									return
								end
								local bB = aZ()
								if bB - bA < 3.0 then
									return
								end
								bA = bB
								aL.RefreshClientProfile()
								S.Data.LastStatsSnapshot = aM.GetPlayerStatsSummary()
								aO.MobSpots.recordNearby()
								aO.MobSpots.flushIfDirty()
							end,
						})
						local bB = 0
						local bC = 0
						local bD = 0
						_tin(S.StepHooks, {
							name = "FourBlues_MovementWaterAndGuards",
							fn = function()
								if S.Unloaded then
									return
								end
								local bE = aZ()
								local bF = aO.char()
								local bG = aO.hum()
								local bH = aO.root()
								if bG then
									if aH("JumpFix", _F) then
										_pc(function()
											bG:SetStateEnabled(Enum.HumanoidStateType.Jumping, _T)
										end)
									end
									if aH("BunnyHop", _F) and bH then
										if
											bG.FloorMaterial ~= Enum.Material.Air
											and bG.MoveDirection.Magnitude > 0.05
											and (bE - bD) > 0.15
										then
											bD = bE
											bG:ChangeState(Enum.HumanoidStateType.Jumping)
										end
									end
									if aH("NoSlow", _F) and not aH("Speedhack", _F) then
										local bI = _tn(az.BaseWalkSpeed) or 16
										if bG.WalkSpeed < bI then
											bG.WalkSpeed = bI
										end
									end
									if aH("AntiRagdoll", _F) then
										if bG.Sit then
											bG.Sit = _F
										end
										_pc(function()
											bG:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, _F)
											bG:SetStateEnabled(Enum.HumanoidStateType.FallingDown, _F)
										end)
									end
								end
								if aH("AntiFling", _F) and bH then
									if bH.AssemblyAngularVelocity and bH.AssemblyAngularVelocity.Magnitude > 25 then
										bH.AssemblyAngularVelocity = _V3.zero
									end
									if bc then
										for _, bI in _ip(bc:GetPlayers()) do
											if bI ~= by and bI.Character then
												for _, bJ in _ip(bI.Character:GetDescendants()) do
													if bJ:IsA("BasePart") and bJ.CanCollide then
														bJ.CanCollide = _F
													end
												end
											end
										end
									end
								end
								if aH("WalkOnWater", _F) and bH then
									local bI = aO.sea()
									if not aE.WaterFloor or not aE.WaterFloor.Parent then
										local wf = _iw("Part")
										wf.Name = "ZeroFB_WaterFloor"
										wf.Anchored = _T
										wf.CanCollide = _T
										wf.Transparency = 1
										wf.Size = _vn(256, 2, 256)
										wf.Parent = workspace
										aE.WaterFloor = wf
									end
									aE.WaterFloor.Position = _vn(bH.Position.X, bI - 1.0, bH.Position.Z)
								elseif aE.WaterFloor then
									_pc(function()
										aE.WaterFloor:Destroy()
									end)
									aE.WaterFloor = nil
								end
								if aH("OxygenGuard", _F) and bH and (bE - bC) > 0.4 then
									local st = aM.GetCharacterCombatStates()
									if st.maxOxygen > 0 and (st.oxygen / st.maxOxygen) <= 0.25 then
										bC = bE
										local bI = aO.sea()
										if bH.Position.Y < bI then
											bH.CFrame = _cf(bH.Position.X, bI + 4, bH.Position.Z) * bH.CFrame.Rotation
											bH.AssemblyLinearVelocity = _V3.zero
										end
									end
								end
								if aH("NoKillbricks", _F) and (bE - bB) >= 4.0 and workspace then
									bB = bE
									for _, bI in _ip(workspace:GetDescendants()) do
										if bI:IsA("BasePart") then
											local bJ = bI.Name:lower()
											if
												bJ:find("kill", 1, _T)
												or bJ:find("lava", 1, _T)
												or bJ:find("acid", 1, _T)
											then
												bI.CanTouch = _F
											end
										end
									end
								end
								if bF and aH("AntiRagdoll", _F) then
									if bF:GetAttribute("Ragdolled") == _T then
										bF:SetAttribute("Ragdolled", _F)
									end
								end
							end,
						})
						local bE = 0
						local bF = {}
						local bG = 0
						_tin(S.StepHooks, {
							name = "FourBlues_AutoStatsFruitAndAlerts",
							fn = function()
								if S.Unloaded then
									return
								end
								local bH = aZ()
								if bH - bE < 1.25 then
									return
								end
								bE = bH
								if aH("AutoStats", _F) then
									local bI = aM.GetStatPoints()
									if bI > 0 then
										local bJ = _ts(aH("AutoStatsTarget", az.AutoStatsTarget or "Strength"))
										aK.UpgradeStat(bJ, _mn(bI, 5))
									end
								end
								if aH("AutoEat", _F) then
									local bI = aO.hum()
									local bJ = _tn(aM.ReadStat("Hunger"))
									if
										(bJ and bJ <= 35) or (
											bI
											and bI.MaxHealth > 0
											and (bI.Health / bI.MaxHealth) <= 0.4
										)
									then
										aK.EatFood()
									end
								end
								if aH("AutoFruitMoves", _F) and bn then
									local st = aM.GetCharacterCombatStates()
									if st.alive and (aH("MobFarm", _F) or st.attacking) then
										for _, bI in _ip({ Enum.KeyCode.Z, Enum.KeyCode.X, Enum.KeyCode.C, Enum.KeyCode.V }) do
											_pc(function()
												bn:SendKeyEvent(_T, bI, _F, game)
												bn:SendKeyEvent(_F, bI, _F, game)
											end)
										end
									end
								end
								if aH("FruitAlert", _F) or aH("FruitWebhookAlerts", _F) then
									local bI = aM.GetWorldFruits()
									for _, bJ in _ip(bI) do
										if not bF[bJ.inst] then
											bF[bJ.inst] = _T
											if aH("FruitAlert", _F) then
												a0("Fruit Alert", _ts(bJ.name) .. " spawned!", 5, "Info")
											end
											aN.SendFruitWebhook(bJ.name, "Spawned in world")
										end
									end
									for bJ in _pr(bF) do
										if not bJ or not bJ.Parent then
											bF[bJ] = nil
										end
									end
								end
								if aH("DealerAlert", _F) and (bH - bG) > 30 then
									local bI = aM.GetWorldNPCs("dealer")
									if #bI > 0 then
										bG = bH
										a0("Dealer Alert", _ts(bI[1].name) .. " is available", 4, "Info")
									end
								end
							end,
						})
						local bH = 0
						_tin(S.StepHooks, {
							name = "FourBlues_VisualsAndKickTimer",
							fn = function()
								if S.Unloaded then
									return
								end
								local bI = aZ()
								if bI - bH < 0.75 then
									return
								end
								bH = bI
								if bl then
									if aH("NoFog", _F) then
										if aE.OrigFogEnd == nil then
											aE.OrigFogEnd = bl.FogEnd
										end
										bl.FogEnd = 1e6
									elseif aE.OrigFogEnd ~= nil and not aH("FullBright", _F) then
										bl.FogEnd = aE.OrigFogEnd
										aE.OrigFogEnd = nil
									end
									if aH("PotatoMode", _F) and not S.Framework.PotatoApplied then
										S.Framework.PotatoApplied = _T
										bl.GlobalShadows = _F
										if workspace then
											for _, bJ in _ip(workspace:GetDescendants()) do
												if bJ:IsA("ParticleEmitter") or bJ:IsA("Trail") or bJ:IsA("Beam") then
													bJ.Enabled = _F
												elseif bJ:IsA("Texture") or bJ:IsA("Decal") then
													bJ.Transparency = 1
												end
											end
										end
									end
								end
								local bJ = workspace and workspace.CurrentCamera
								if bJ then
									if aH("FOVChanger", _F) then
										if aE.FOV == nil then
											aE.FOV = bJ.FieldOfView
										end
										bJ.FieldOfView = _tn(aH("FOV", az.FOV or 70)) or 70
									elseif aE.FOV ~= nil then
										bJ.FieldOfView = aE.FOV
										aE.FOV = nil
									end
								end
								if by then
									if aH("InfZoom", _F) then
										if aE.MaxZoom == nil then
											aE.MaxZoom = by.CameraMaxZoomDistance
										end
										by.CameraMaxZoomDistance = 10000
									elseif aE.MaxZoom ~= nil then
										by.CameraMaxZoomDistance = aE.MaxZoom
										aE.MaxZoom = nil
									end
								end
								if aH("KickTimer", _F) then
									local bK = _tn(aH("KickTimerMins", az.KickTimerMins or 30)) or 30
									local bL = S.Framework.KickTimerStartedAt or S.Framework.StartedAt or bI
									if (bI - bL) >= _mx(60, bK * 60) then
										az.KickTimer = _F
										if by then
											by:Kick("Katalyst: Kick Timer reached (" .. _ts(bK) .. "m)")
										end
									end
								end
							end,
						})
						local bI = nil
						if bh then
							a3(
								"WinFocused",
								bh.WindowFocused:Connect(function()
									S.Framework.WindowFocused = _T
								end)
							)
							a3(
								"WinFocusReleased",
								bh.WindowFocusReleased:Connect(function()
									S.Framework.WindowFocused = _F
								end)
							)
						end
						S.Framework.WindowFocused = _T
						_tin(S.RenderHooks, {
							name = "FourBlues_FpsCapSync",
							fn = function()
								if S.Unloaded then
									return
								end
								if aH("FpsCapEnabled", _F) then
									local bJ = S.Framework.WindowFocused and (_tn(aH("FgFpsCap", 144)) or 144)
										or (_tn(aH("BgFpsCap", 30)) or 30)
									if bI ~= bJ then
										bI = bJ
										ba(bJ)
									end
								elseif bI ~= nil then
									bI = nil
									ba(999)
								end
							end,
						})
						_tin(S.UnloadHooks, function()
							aN.StopAllUserScripts()
							aO.stopGlide()
							aO.MobSpots.flushIfDirty()
							if bl and aE.OrigFogEnd ~= nil then
								_pc(function()
									bl.FogEnd = aE.OrigFogEnd
								end)
								aE.OrigFogEnd = nil
							end
							local bJ = workspace and workspace.CurrentCamera
							if bJ and aE.FOV ~= nil then
								_pc(function()
									bJ.FieldOfView = aE.FOV
								end)
								aE.FOV = nil
							end
							if by and aE.MaxZoom ~= nil then
								_pc(function()
									by.CameraMaxZoomDistance = aE.MaxZoom
								end)
								aE.MaxZoom = nil
							end
							aL.UnloadAllHooks()
						end)
					end
				end
			end)()
			if type(au) == "function" then
				au(at)
			end
		end
		do
			local au = (function()
				return function(av)
					if type(av) ~= "table" then
						return
					end
					local aw = av.Library
					local ax = av.Window
					local ay = av.Tabs or {}
					local S = av.S
						or { StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, Connections = {}, TempConnections = {}, Unloaded = _F }
					local az = av.State or S.State or {}
					local aA = av.Connections or S.Connections or {}
					local aB = av.MobListCache or {}
					local aC = av.Players
					local aD = av.ReplicatedStorage
					local aE = av.RunService
					local aF = av.TweenService
					local aG = av.UserInputService
					local aH = av.ProximityPromptService
					local aI = av.TeleportService
					local aJ = av.HttpService
					local aK = av.VirtualUser
					local aL = av.VirtualInputManager
					local aM = av.LocalPlayer
					local aN = nil
					_pc(function()
						aN = game:GetService("CollectionService")
					end)
					local aO = av.safeCall
						or function(aP, fn, ...)
							if type(fn) ~= "function" then
								return _F, "invalid callback"
							end
							local ok, aQ = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:Four_Blues] " .. _ts(aP) .. ": " .. _ts(aQ))
							end
							return ok, aQ
						end
					local aP = av.getFlag
						or function(aQ, aR)
							if type(az) == "table" and az[aQ] ~= nil then
								return az[aQ]
							end
							local aS = aw and aw.Flags or {}
							if aS[aQ] ~= nil then
								return aS[aQ]
							end
							local aT = aw and aw.Options and aw.Options[aQ]
							if type(aT) == "table" and aT.Value ~= nil then
								return aT.Value
							end
							return aR
						end
					local aQ = ay.MobTab or av.MobTab
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.Connections = S.Connections or aA
					S.TempConnections = S.TempConnections or {}
					av.MobExt = av.MobExt or {}
					local aR = av.MobExt
					do
						local aS = {
							MobFarm = _F,
							MobNames = {},
							MobOrder = "Nearest",
							MobFactions = {},
							MobMinLevel = 0,
							MobMaxLevel = 200,
							MobRange = 2000,
							FarmMode = "Behind",
							MobDist = 4,
							MobOffX = 0,
							MobOffY = 0,
							MobOffZ = 0,
							MobBelow = 8,
							TpTween = _T,
							TweenSpeed = 135,
							OrbitSpeed = 0,
							WaitUnder = _F,
							WaitDepth = 10,
							HealBelowPct = 35,
							HealToPct = 85,
							HealInSky = _T,
							VisitSpawns = _F,
							WaitAtEach = 2.0,
							SkipWhileDowned = _F,
							BossFarm = _F,
							BossNames = {},
							BossPosition = "Behind",
							BossBelow = 10,
							BossOffX = 0,
							BossOffY = 0,
							BossOffZ = 0,
							BossHeal = _T,
							BossHop = _F,
							BossHopOnly = _F,
							BossHopKill = _F,
							BossHopWait = 20,
							BossKillWait = 5,
							HopTo = "Random",
							HopMinPlayers = 0,
							HopMaxPlayers = 24,
							HopMaxLevel = 200,
							HopSkipVisited = _T,
							FarmSwing = 0.16,
							AutoWeapon = _T,
							SafeSwings = _F,
							SkipMidSwing = _T,
							AutoSkills = _F,
							SkillPicks = {},
							SkipMovesThatMiss = _T,
							AutoFruitMoves = _F,
							FruitMovePicks = {},
							AutoEat = _F,
							EatBelowPct = 45,
							KillAuraEnabled = _F,
							HitPlayers = _F,
							InstaKillEnabled = _F,
							IKRange = 25,
							AutoBusoHaki = _F,
							AutoKenHaki = _F,
							AutoConqHaki = _F,
							AutoAwakening = _F,
							FreezeMobs = _F,
							FreezeRange = 80,
							FreezeThreshold = 100,
							BringMobs = _F,
							BringRange = 120,
							BringOffset = 5,
							ChestFarm = _F,
							ChestPick = {},
							ChestBoss = _F,
							ChestFruit = _T,
							ChestDepth = 8,
							ChestDwell = 0.5,
							ChestWait = 0.35,
							ChestItemTypes = {},
							ChestItemRarities = {},
							ChestRegions = {},
							ChestHop = _F,
							ChestHopEmpty = 3,
							ChestRounds = 0,
							ChestHopAfter = 0,
							FruitAlert = _F,
							FruitTake = _F,
							AutoStoreFruit = _F,
							DealerAlert = _F,
							DealerStock = _F,
							DealerWant = {},
							DealerBuy = _F,
							AutoLootDrops = _F,
							LootDelay = 0.2,
							LootUnderground = _F,
						}
						for k, v in _pr(aS) do
							if az[k] == nil then
								az[k] = v
							end
						end
					end
					aR.Runtime = aR.Runtime
						or {
							Folder = "KatalystHub/FourBluesFree",
							SpotsFile = "mob_spots.json",
							Spots = {},
							SpotsDirty = _F,
							SpotsLoaded = _F,
							LastSpotsSaveAt = 0,
							PatrolIndex = 0,
							PatrolArrivedAt = 0,
							PatrolTargetPos = nil,
							ActiveTween = nil,
							ActiveTweenGoal = nil,
							LastStreamAt = 0,
							Lock = _F,
							Target = nil,
							LockCFrame = nil,
							LastTarget = nil,
							LastTargetHP = 0,
							HealingSky = _F,
							Kills = 0,
							StatusText = "Off",
							OrbitAngle = 0,
							LastSwingAt = 0,
							LastSkillAt = 0,
							LastFruitMoveAt = 0,
							LastHakiAt = 0,
							LastAwakenAt = 0,
							LastEatAt = 0,
							LastAuraAt = 0,
							LastInstaAt = 0,
							LastBringAt = 0,
							LastLootAt = 0,
							LastFruitScanAt = 0,
							LastDealerScanAt = 0,
							LastStatusSyncAt = 0,
							SkillCooldowns = {},
							FruitMoveCooldowns = {},
							VisitedServers = {},
							BossCache = {},
							ChestCache = {},
							NotifiedFruits = _sm({}, { __mode = "k" }),
							DealerPresent = _F,
							LastDealerNotifyAt = 0,
							BossMissingSince = 0,
							BossKilledAt = 0,
							LastBossHopAt = 0,
							ChestEmptyRounds = 0,
							ChestCompletedRounds = 0,
							FrozenMobs = _sm({}, { __mode = "k" }),
							BoundingCache = _sm({}, { __mode = "k" }),
							ClientProfileCache = { char = nil, profile = nil },
							EntitiesFolder = nil,
							WaterModule = nil,
							ClientDataModule = nil,
							QuestContentsModule = nil,
							Workers = {},
							WorkerActive = {},
							HookedSignals = {},
							CreatedButtons = {},
							BoundCharConn = nil,
						}
					local RT = aR.Runtime
					local aS = { Idle = _T, Sprinting = _T, Crouching = _T, Attacking = _T }
					local aT = {}
					aR.Exec = aT
					do
						function aT.Resolve(aU)
							local aV = _rg(_G, aU)
							if aV ~= nil then
								return aV
							end
							local aW = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(aW) == "function" then
								local ok, aX = _pc(aW)
								if ok and type(aX) == "table" then
									local aY = _rg(aX, aU)
									if aY ~= nil then
										return aY
									end
								end
							end
							return nil
						end
						function aT.IsFile(aU)
							local fn = aT.Resolve("isfile")
							if type(fn) ~= "function" then
								return _F
							end
							local ok, aV = _pc(fn, aU)
							return ok and aV == _T
						end
						function aT.ReadFile(aU)
							local fn = aT.Resolve("readfile")
							if type(fn) ~= "function" then
								return nil
							end
							local ok, aV = _pc(fn, aU)
							if ok and type(aV) == "string" then
								return aV
							end
							return nil
						end
						function aT.MakeFolder(aU)
							local aV = aT.Resolve("isfolder")
							local aW = aT.Resolve("makefolder")
							if type(aW) ~= "function" then
								return _F
							end
							if type(aV) == "function" then
								local ok, aX = _pc(aV, aU)
								if ok and aX then
									return _T
								end
							end
							local ok = _pc(aW, aU)
							return ok
						end
						function aT.WriteFile(aU, aV)
							local fn = aT.Resolve("writefile")
							if type(fn) ~= "function" then
								return _F
							end
							local ok = _pc(fn, aU, aV)
							return ok
						end
						function aT.FireProximityPrompt(aU)
							if _tf(aU) ~= "Instance" then
								return _F
							end
							local aV = aU:IsA("ProximityPrompt") and aU
								or aU:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not aV or not aV.Enabled then
								return _F
							end
							local aW = aT.Resolve("fireproximityprompt")
							if type(aW) == "function" then
								local ok = _pc(aW, aV)
								if ok then
									return _T
								end
							end
							local aX = _pc(function()
								aV:InputHoldBegin()
								_tkw(_mn(aV.HoldDuration or 0, 0.25))
								aV:InputHoldEnd()
							end)
							return aX
						end
						function aT.FireTouchInterest(aU, aV)
							local aW = aV
							if not aW and aM and aM.Character then
								aW = aM.Character:FindFirstChild("HumanoidRootPart")
							end
							if not aW or _tf(aU) ~= "Instance" then
								return _F
							end
							local aX = aU:IsA("BasePart") and aU or aU:FindFirstChildWhichIsA("BasePart", _T)
							if not aX then
								return _F
							end
							local aY = aT.Resolve("firetouchinterest")
							if type(aY) ~= "function" then
								return _F
							end
							_pc(aY, aW, aX, 0)
							_tkw()
							_pc(aY, aW, aX, 1)
							return _T
						end
						function aT.IsNetworkOwner(aU)
							if _tf(aU) ~= "Instance" or not aU:IsA("BasePart") then
								return _F
							end
							local fn = aT.Resolve("isnetworkowner")
							if type(fn) == "function" then
								local ok, aV = _pc(fn, aU)
								if ok then
									return aV == _T
								end
							end
							return _T
						end
						function aT.SetHiddenProperty(aU, aV, aW)
							if _tf(aU) ~= "Instance" then
								return _F
							end
							local fn = aT.Resolve("sethiddenproperty")
							if type(fn) == "function" then
								local ok = _pc(fn, aU, aV, aW)
								if ok then
									return _T
								end
							end
							return _F
						end
						function aT.HttpRequest(aU)
							local aV = aT.Resolve("request") or aT.Resolve("http_request")
							if type(aV) == "function" then
								local ok, aW = _pc(aV, aU)
								if ok and type(aW) == "table" then
									return aW
								end
							end
							local aW = aT.Resolve("syn")
							if type(aW) == "table" and type(aW.request) == "function" then
								local ok, aX = _pc(aW.request, aU)
								if ok and type(aX) == "table" then
									return aX
								end
							end
							if aU and aU.Url and game and type(game.HttpGet) == "function" then
								local ok, aX = _pc(game.HttpGet, game, aU.Url)
								if ok and type(aX) == "string" then
									return { Success = _T, StatusCode = 200, Body = aX }
								end
							end
							return nil
						end
						function aT.TapKey(aU, aV)
							if not aU then
								return _F
							end
							if aL and type(aL.SendKeyEvent) == "function" then
								local ok = _pc(function()
									aL:SendKeyEvent(_T, aU, _F, game)
									if aV and aV > 0 then
										_tkw(aV)
									end
									aL:SendKeyEvent(_F, aU, _F, game)
								end)
								if ok then
									return _T
								end
							end
							return _F
						end
						function aT.ClickM1()
							local aU = _F
							if aK then
								local ok = _pc(function()
									aK:CaptureController()
									aK:ClickButton1(_v2(0, 0))
								end)
								if ok then
									aU = _T
								end
							end
							if not aU then
								local aV = aT.Resolve("mouse1click")
								if type(aV) == "function" then
									local ok = _pc(aV)
									if ok then
										aU = _T
									end
								end
							end
							return aU
						end
					end
					local aU = {}
					aR.Util = aU
					do
						function aU.ToLookupSet(aV)
							local aW = {}
							if type(aV) ~= "table" then
								return aW
							end
							for k, v in _pr(aV) do
								if type(k) == "number" then
									if v and v ~= "" then
										aW[v] = _T
									end
								elseif v then
									aW[k] = _T
								end
							end
							return aW
						end
						function aU.InSet(aV, aW)
							if type(aV) ~= "table" or next(aV) == nil then
								return _T
							end
							if aW == nil then
								return _F
							end
							return aV[aW] == _T
						end
						function aU.FormatSpaced(aV)
							local s = _ts(aV or "")
							s = s:gsub("(%l)(%u)", "%1 %2")
							s = s:gsub("(%a)(%d)", "%1 %2")
							s = s:gsub("(%d)(%a)", "%1 %2")
							s = s:gsub("[_%-]+", " ")
							s = s:gsub("%s+", " ")
							return (s:match("^%s*(.-)%s*$")) or ""
						end
						function aU.FormatCommas(n)
							local s = _ts(_mf(_tn(n) or 0))
							local aV = s
							while _T do
								local aW, aX = aV:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
								aV = aW
								if aX == 0 then
									break
								end
							end
							return aV
						end
						function aU.ResolvePath(aV)
							if _tf(aV) == "Instance" then
								return aV
							end
							local aW = game
							for aX in _ts(aV or ""):gmatch("[^%.]+") do
								if not aW then
									return nil
								end
								aW = aW:FindFirstChild(aX)
							end
							return aW
						end
						function aU.RequireSafe(aV)
							local aW = aU.ResolvePath(aV)
							if not aW or not aW:IsA("ModuleScript") then
								return nil
							end
							local aX = _rg(_G, "require") or require
							if type(aX) ~= "function" then
								return nil
							end
							local ok, aY = _pc(aX, aW)
							if ok then
								return aY
							end
							return nil
						end
						function aU.ResolvePosition(aV)
							if _tf(aV) == "Vector3" then
								return aV
							end
							if _tf(aV) == "CFrame" then
								return aV.Position
							end
							local aW = _ts(aV or "")
							local x, y, z = aW:match("^%s*([%-%.%d]+)%s*,%s*([%-%.%d]+)%s*,%s*([%-%.%d]+)%s*$")
							if x and y and z then
								local nx, ny, nz = _tn(x), _tn(y), _tn(z)
								if nx and ny and nz then
									return _vn(nx, ny, nz)
								end
							end
							if _tf(aV) ~= "Instance" or not aV.Parent then
								return nil
							end
							if aV:IsA("BasePart") then
								return aV.Position
							end
							if aV:IsA("Model") then
								local aX = aV:FindFirstChild("HumanoidRootPart")
								if aX and aX:IsA("BasePart") then
									return aX.Position
								end
								if aV.PrimaryPart then
									return aV.PrimaryPart.Position
								end
								local ok, aY = _pc(aV.GetPivot, aV)
								if ok and _tf(aY) == "CFrame" then
									return aY.Position
								end
							end
							if aV:IsA("Attachment") then
								return aV.WorldPosition
							end
							local aX = aV:FindFirstChildWhichIsA("BasePart", _T)
							if aX then
								return aX.Position
							end
							return nil
						end
						function aU.GetServerData(aV)
							local sd = aD and aD:FindFirstChild("ServerData")
							if sd then
								local aW = sd:FindFirstChild(aV)
								if aW and aW:IsA("ValueBase") then
									return aW.Value
								end
								local aX = sd:GetAttribute(aV)
								if aX ~= nil then
									return aX
								end
							end
							return nil
						end
						function aU.GetClientData()
							if RT.ClientDataModule == nil then
								RT.ClientDataModule = aU.RequireSafe("ReplicatedStorage.Modules.Client.ClientData")
									or _F
							end
							if type(RT.ClientDataModule) == "table" then
								return RT.ClientDataModule
							end
							return nil
						end
						function aU.GetStat(aV)
							local cd = aU.GetClientData()
							if type(cd) == "table" then
								if cd[aV] ~= nil then
									return cd[aV]
								end
								if type(cd.Data) == "table" and cd.Data[aV] ~= nil then
									return cd.Data[aV]
								end
								if type(cd.Stats) == "table" and cd.Stats[aV] ~= nil then
									return cd.Stats[aV]
								end
							end
							if aM then
								local aW = aM:GetAttribute(aV)
								if aW ~= nil then
									return aW
								end
								local aX = aM:FindFirstChild("Data")
									or aM:FindFirstChild("Stats")
									or aM:FindFirstChild("leaderstats")
								if aX then
									local aY = aX:FindFirstChild(aV)
									if aY and aY:IsA("ValueBase") then
										return aY.Value
									end
								end
								local ls = aM:FindFirstChild("leaderstats")
								if ls then
									local aY = ls:FindFirstChild(aV)
									if aY and aY:IsA("ValueBase") then
										return aY.Value
									end
								end
							end
							return nil
						end
						function aU.GetClientProfile()
							local aV = aM and aM.Character
							if not aV then
								RT.ClientProfileCache.char = nil
								RT.ClientProfileCache.profile = nil
								return nil
							end
							if RT.ClientProfileCache.char == aV and type(RT.ClientProfileCache.profile) == "table" then
								return RT.ClientProfileCache.profile
							end
							local aW = aV:FindFirstChild("MainClient")
							if aW and aV:GetAttribute("ClientState") ~= nil then
								local aX = aW:FindFirstChild("ClientProfile")
								local aY = aX and aU.RequireSafe(aX) or nil
								if type(aY) == "table" then
									RT.ClientProfileCache.char = aV
									RT.ClientProfileCache.profile = aY
									return aY
								end
							end
							return nil
						end
						function aU.TriggerClientState(aV, ...)
							local aW = aU.GetClientProfile()
							if type(aW) == "table" and type(aW.TriggerState) == "function" then
								local aX = table.pack(...)
								local ok, aY = _pc(function()
									return aW:TriggerState(aV, table.unpack(aX, 1, aX.n))
								end)
								if ok then
									return aY
								end
							end
							return _F
						end
						function aU.HasClientStateFlag(aV)
							local aW = aM and aM.Character
							if not aW then
								return _F
							end
							local aX = aW:GetAttribute("ClientState")
							if type(aX) == "string" then
								return aX == aV or aX:find(aV, 1, _T) ~= nil
							end
							return aW:GetAttribute(aV) == _T
						end
						function aU.Notify(aV, aW, aX, aY)
							if aw and type(aw.Notify) == "function" then
								_pc(function()
									aw:Notify({
										Title = aV or "Katalyst",
										Description = _ts(aW or ""),
										Time = aX or 4,
										Type = aY or "Info",
									})
								end)
							end
						end
						function aU.FindMatchingRemotes(aV)
							local aW = {}
							if not aD then
								return aW
							end
							for _, aX in _ip(aD:GetDescendants()) do
								if aX:IsA("RemoteEvent") or aX:IsA("RemoteFunction") then
									local aY = aX.Name:lower()
									for _, kw in _ip(aV) do
										if aY:find(kw, 1, _T) then
											_tin(aW, aX)
											break
										end
									end
								end
							end
							return aW
						end
						function aU.FireRemoteList(aV, ...)
							local aW = table.pack(...)
							local aX = _F
							for _, aY in _ip(aU.FindMatchingRemotes(aV)) do
								if aY:IsA("RemoteEvent") then
									local ok = _pc(function()
										aY:FireServer(table.unpack(aW, 1, aW.n))
									end)
									if ok then
										aX = _T
									end
								elseif aY:IsA("RemoteFunction") then
									local ok = _pc(function()
										aY:InvokeServer(table.unpack(aW, 1, aW.n))
									end)
									if ok then
										aX = _T
									end
								end
							end
							return aX
						end
					end
					local aV = {}
					aR.Entities = aV
					local aW = {
						["Morgan"] = _T,
						["Alvida"] = _T,
						["Buggy"] = _T,
						["Kuro"] = _T,
						["Don Krieg"] = _T,
						["Arlong"] = _T,
						["Smoker"] = _T,
						["Mihawk"] = _T,
						["Crocodile"] = _T,
						["Enel"] = _T,
						["Rob Lucci"] = _T,
						["Axe-Hand Morgan"] = _T,
						["Captain Kuro"] = _T,
						["Captain Morgan"] = _T,
						["Saw-Tooth Arlong"] = _T,
						["Sea King"] = _T,
						["Kraken"] = _T,
					}
					do
						function aV.GetCharacter()
							return aM and aM.Character
						end
						function aV.GetRoot(aX)
							local c = aX or aV.GetCharacter()
							return c and c:FindFirstChild("HumanoidRootPart")
						end
						function aV.GetHumanoid(aX)
							local c = aX or aV.GetCharacter()
							return c and c:FindFirstChildOfClass("Humanoid")
						end
						function aV.IsPlayerAlive()
							local aX = aV.GetCharacter()
							local aY = aV.GetRoot(aX)
							local aZ = aV.GetHumanoid(aX)
							return aX ~= nil and aY ~= nil and aZ ~= nil and aZ.Health > 0
						end
						function aV.GetEntitiesFolder()
							if RT.EntitiesFolder and RT.EntitiesFolder.Parent then
								return RT.EntitiesFolder
							end
							RT.EntitiesFolder = workspace:FindFirstChild("Entities")
								or workspace:FindFirstChild("Enemies")
								or workspace:FindFirstChild("Mobs")
							return RT.EntitiesFolder
						end
						function aV.CollectRaw()
							local aX = aV.GetEntitiesFolder()
							if aX then
								return aX:GetChildren()
							end
							local aY = {}
							for _, aZ in _ip(workspace:GetChildren()) do
								if aZ:IsA("Model") and not aC:GetPlayerFromCharacter(aZ) then
									if
										aZ:FindFirstChildOfClass("Humanoid") and aZ:FindFirstChild("HumanoidRootPart")
									then
										_tin(aY, aZ)
									end
								end
							end
							return aY
						end
						function aV.IsPlayerNPC(aX)
							if _tf(aX) ~= "Instance" or not aX:IsA("Model") then
								return _F
							end
							if
								aX:GetAttribute("EntityType") == "PlayerNPC"
								or aX:GetAttribute("Type") == "PlayerNPC"
							then
								if aX:FindFirstChild("HumanoidRootPart") ~= nil then
									return aC:GetPlayerFromCharacter(aX) == nil
								end
							end
							return _F
						end
						function aV.GetHP(aX)
							if _tf(aX) ~= "Instance" then
								return 0
							end
							local aY = aX:FindFirstChildOfClass("Humanoid")
							if aY and aY.Health then
								return aY.Health
							end
							return 0
						end
						function aV.GetMaxHP(aX)
							if _tf(aX) ~= "Instance" then
								return 100
							end
							local aY = aX:FindFirstChildOfClass("Humanoid")
							if aY and aY.MaxHealth and aY.MaxHealth > 0 then
								return aY.MaxHealth
							end
							return 100
						end
						function aV.IsDowned(aX)
							if _tf(aX) ~= "Instance" then
								return _F
							end
							if
								aX:GetAttribute("Downed") == _T
								or aX:GetAttribute("Knocked") == _T
								or aX:GetAttribute("Carried") == _T
							then
								return _T
							end
							local cs = aX:GetAttribute("ClientState")
							if
								type(cs) == "string" and (
									cs:lower():find("down", 1, _T) or cs:lower():find("knock", 1, _T)
								)
							then
								return _T
							end
							return _F
						end
						function aV.IsMob(aX)
							if _tf(aX) ~= "Instance" or not aX:IsA("Model") or not aX.Parent then
								return _F
							end
							if aC:GetPlayerFromCharacter(aX) then
								return _F
							end
							if aX:FindFirstChild("HumanoidRootPart") == nil then
								return _F
							end
							if aX:FindFirstChildOfClass("Humanoid") == nil then
								return _F
							end
							if
								aX:GetAttribute("Faction") ~= nil
								or aX:GetAttribute("MobLevel") ~= nil
								or aX:GetAttribute("MobType") ~= nil
							then
								return _T
							end
							return aV.IsPlayerNPC(aX) or aX:GetAttribute("IsMob") == _T
						end
						function aV.GetKind(aX)
							if _tf(aX) ~= "Instance" then
								return ""
							end
							local aY = aX:GetAttribute("DisplayName") or aX:GetAttribute("MobName")
							if type(aY) == "string" and aY ~= "" then
								return aY
							end
							local aZ = aX:GetAttribute("MobType")
							if type(aZ) == "string" and aZ ~= "" then
								return aU.FormatSpaced(aZ)
							end
							local a0 = aX.Name:gsub("%s*%b()", ""):gsub("_?%d+$", "")
							return aU.FormatSpaced(a0)
						end
						function aV.GetLevel(aX)
							if _tf(aX) ~= "Instance" then
								return 0
							end
							return _tn(aX:GetAttribute("MobLevel") or aX:GetAttribute("Level")) or 0
						end
						function aV.GetFaction(aX)
							if _tf(aX) ~= "Instance" then
								return nil
							end
							return aX:GetAttribute("Faction")
						end
						function aV.IsBoss(aX)
							if _tf(aX) ~= "Instance" then
								return _F
							end
							if aX:GetAttribute("IsBoss") == _T or aX:GetAttribute("Boss") == _T then
								return _T
							end
							local aY = _ts(
								aX:GetAttribute("Rank") or aX:GetAttribute("MobRank") or aX:GetAttribute("Tier") or ""
							):lower()
							if aY:find("boss", 1, _T) or aY:find("warlord", 1, _T) or aY:find("captain", 1, _T) then
								return _T
							end
							local aZ = aV.GetKind(aX)
							if aW[aZ] or aW[aX.Name] then
								return _T
							end
							return _F
						end
						function aV.IsOwnedByMe(aX)
							if _tf(aX) ~= "Instance" or not aM then
								return _T
							end
							local aY = aX:GetAttribute("Owner")
								or aX:GetAttribute("OwnerUserId")
								or aX:GetAttribute("LockedTo")
								or aX:GetAttribute("SpawnOwner")
							if aY ~= nil and aY ~= 0 and aY ~= "" then
								if type(aY) == "number" then
									return aY == aM.UserId
								elseif type(aY) == "string" then
									return aY == aM.Name or aY == _ts(aM.UserId)
								end
							end
							return _T
						end
						function aV.IsFightable(aX, aY)
							if not aV.IsMob(aX) then
								return _F
							end
							local hp = aV.GetHP(aX)
							local aZ = aV.IsDowned(aX)
							if hp <= 0 and not (aY and aZ) then
								return _F
							end
							if aP("SkipWhileDowned", _F) and aZ then
								return _F
							end
							if aX:GetAttribute("SceneIFrames") or aX:GetAttribute("CutsceneLocked") then
								return _F
							end
							if not aV.IsOwnedByMe(aX) then
								return _F
							end
							local a0 = aV.GetFaction(aX)
							if a0 ~= nil and a0 == "Civilian" then
								return _F
							end
							return _T
						end
						function aV.GetMobKinds()
							local aX = {}
							local aY = {}
							for _, aZ in _ip(aV.CollectRaw()) do
								if aV.IsFightable(aZ, _T) and not aV.IsBoss(aZ) then
									local k = aV.GetKind(aZ)
									if k ~= "" and not aX[k] then
										aX[k] = _T
										_tin(aY, k)
									end
								end
							end
							table.sort(aY)
							aB = aY
							return aY
						end
						function aV.GetBossKinds()
							local aX = {}
							local aY = {}
							for _, aZ in _ip(aV.CollectRaw()) do
								if aV.IsMob(aZ) and aV.IsBoss(aZ) then
									local k = aV.GetKind(aZ)
									if k ~= "" and not aX[k] then
										aX[k] = _T
										_tin(aY, k)
									end
								end
							end
							for k in _pr(aW) do
								if not aX[k] then
									aX[k] = _T
									_tin(aY, k)
								end
							end
							table.sort(aY)
							RT.BossCache = aY
							return aY
						end
						function aV.RefreshMobDropdown()
							local aX = aV.GetMobKinds()
							if aw and aw.Options and aw.Options.MobNames and aw.Options.MobNames.SetValues then
								_pc(function()
									aw.Options.MobNames:SetValues(aX)
								end)
							end
							return aX
						end
						function aV.RefreshBossDropdown()
							local aX = aV.GetBossKinds()
							if aw and aw.Options and aw.Options.BossNames and aw.Options.BossNames.SetValues then
								_pc(function()
									aw.Options.BossNames:SetValues(aX)
								end)
							end
							return aX
						end
						function aV.GetBoundingGroundOffset(aX)
							if _tf(aX) ~= "Instance" or not aX:IsA("Model") then
								return 0
							end
							local aY = RT.BoundingCache[aX]
							local aZ = os.clock()
							if aY and (aZ - aY.at) <= 3.0 then
								return aY.pssb
							end
							local a0 = aX:FindFirstChild("HumanoidRootPart")
							if not a0 then
								return 0
							end
							local ok, cf, a1 = _pc(aX.GetBoundingBox, aX)
							if ok and _tf(cf) == "CFrame" and _tf(a1) == "Vector3" then
								local a2 = _mx(a0.Position.Y - cf.Position.Y - (a1.Y * 0.5), 0)
								RT.BoundingCache[aX] = { at = aZ, pssb = a2 }
								return a2
							end
							return 0
						end
						function aV.GetSeaLevel()
							if RT.WaterModule == nil then
								RT.WaterModule = aU.RequireSafe("ReplicatedStorage.Modules.Shared.Water") or _F
							end
							if type(RT.WaterModule) == "table" and type(RT.WaterModule.GetSeaLevel) == "function" then
								local ok, aX = _pc(RT.WaterModule.GetSeaLevel)
								if ok and type(aX) == "number" then
									return aX
								end
							end
							return 0
						end
						function aV.ClampDryPosition(aX)
							if _tf(aX) ~= "Vector3" then
								return aX
							end
							local aY = aV.GetSeaLevel()
							local aZ = aY + 2.5
							if aX.Y < aZ then
								return _vn(aX.X, aZ, aX.Z)
							end
							return aX
						end
						function aV.RaycastGroundY(aX, aY)
							if _tf(aX) ~= "Vector3" then
								return nil
							end
							local aZ = _RP.new()
							aZ.FilterType = Enum.RaycastFilterType.Exclude
							local a0 = {}
							local a1 = aV.GetCharacter()
							if a1 then
								_tin(a0, a1)
							end
							local a2 = aV.GetEntitiesFolder()
							if a2 then
								_tin(a0, a2)
							end
							aZ.FilterDescendantsInstances = a0
							local a3 = workspace:Raycast(aX + _vn(0, 6, 0), _vn(0, -(aY or 120), 0), aZ)
							if a3 and a3.Position then
								return a3.Position.Y
							end
							return nil
						end
						function aV.FindNearestInstance(aX, aY)
							local aZ = aV.GetRoot()
							if not aZ then
								return nil, nil
							end
							local a0 = _tn(aY) or math.huge
							local a1 = nil
							local a2 = aV.GetCharacter()
							local a3 = {}
							if type(aX) == "table" then
								a3 = aX
							elseif _tf(aX) == "Instance" then
								a3 = aX:GetChildren()
							end
							for _, a4 in _ip(a3) do
								if _tf(a4) == "Instance" and a4.Parent then
									local a5 = a2 and (a4 == a2 or a4:IsDescendantOf(a2))
									if not a5 then
										local a6 = a4:FindFirstChildOfClass("Humanoid")
										local a7 = a6 and a6.Health <= 0
										if not a7 then
											local a8 = aU.ResolvePosition(a4)
											if a8 then
												local a9 = (a8 - aZ.Position).Magnitude
												if a9 < a0 then
													a0 = a9
													a1 = a4
												end
											end
										end
									end
								end
							end
							if a1 then
								return a1, a0
							end
							return nil, nil
						end
						local aX = {
							["Nearest"] = function(_, aY)
								return aY
							end,
							["Lowest Health"] = function(aY)
								return aV.GetHP(aY)
							end,
							["Lowest Level"] = function(aY)
								return aV.GetLevel(aY)
							end,
							["Highest Level"] = function(aY)
								return -aV.GetLevel(aY)
							end,
						}
						function aV.MatchesMobFilters(aY)
							if aV.IsBoss(aY) then
								return _F
							end
							local aZ = aU.ToLookupSet(aP("MobNames", {}))
							local a0 = aV.GetKind(aY)
							if not aU.InSet(aZ, a0) then
								return _F
							end
							local a1 = aV.GetLevel(aY)
							local a2 = _tn(aP("MobMinLevel", 0)) or 0
							local a3 = _tn(aP("MobMaxLevel", 200)) or 200
							if a1 < a2 or a1 > a3 then
								return _F
							end
							local a4 = aU.ToLookupSet(aP("MobFactions", {}))
							if next(a4) ~= nil then
								local a5 = aV.GetFaction(aY)
								if not a5 or not a4[a5] then
									return _F
								end
							end
							return _T
						end
						function aV.SelectMobTarget()
							local aY = aV.GetRoot()
							if not aY then
								return nil
							end
							local aZ = _ts(aP("MobOrder", "Nearest"))
							local a0 = aX[aZ] or aX["Nearest"]
							local a1 = _tn(aP("MobRange", 2000)) or 2000
							local a2 = nil
							local a3 = nil
							for _, a4 in _ip(aV.CollectRaw()) do
								if aV.IsFightable(a4, _T) and aV.MatchesMobFilters(a4) then
									local a5 = a4:FindFirstChild("HumanoidRootPart")
									if a5 then
										local a6 = (a5.Position - aY.Position).Magnitude
										if a6 <= a1 then
											local a7 = a0(a4, a6)
											if a7 and (not a2 or a7 < a2) then
												a2 = a7
												a3 = a4
											end
										end
									end
								end
							end
							return a3
						end
						function aV.SelectBossTarget()
							local aY = aV.GetRoot()
							if not aY then
								return nil
							end
							local aZ = aU.ToLookupSet(aP("BossNames", {}))
							local a0 = _tn(aP("MobRange", 2000)) or 2000
							local a1 = math.huge
							local a2 = nil
							for _, a3 in _ip(aV.CollectRaw()) do
								if aV.IsBoss(a3) and aV.IsFightable(a3, _T) then
									local a4 = aV.GetKind(a3)
									if aU.InSet(aZ, a4) or aU.InSet(aZ, a3.Name) then
										local a5 = a3:FindFirstChild("HumanoidRootPart")
										if a5 then
											local a6 = (a5.Position - aY.Position).Magnitude
											if a6 <= _mx(a0, 6000) and a6 < a1 then
												a1 = a6
												a2 = a3
											end
										end
									end
								end
							end
							return a2
						end
					end
					local aX = {}
					aR.Travel = aX
					do
						function aX.GetSpotsPath()
							return RT.Folder .. "/" .. RT.SpotsFile
						end
						function aX.NoteSpot(aY, aZ)
							if type(aY) ~= "string" or aY == "" or _tf(aZ) ~= "Vector3" then
								return
							end
							local a0 = RT.Spots[aY]
							if not a0 then
								a0 = {}
								RT.Spots[aY] = a0
							end
							for _, a1 in _ip(a0) do
								if (a1 - aZ).Magnitude < 80 then
									return
								end
							end
							if #a0 >= 8 then
								return
							end
							_tin(a0, aZ)
							RT.SpotsDirty = _T
						end
						function aX.LoadSpots()
							if RT.SpotsLoaded then
								return RT.Spots
							end
							RT.SpotsLoaded = _T
							local aY = aX.GetSpotsPath()
							if not aT.IsFile(aY) then
								return RT.Spots
							end
							local aZ = aT.ReadFile(aY)
							if not aZ or aZ == "" or not aJ then
								return RT.Spots
							end
							local ok, a0 = _pc(aJ.JSONDecode, aJ, aZ)
							if ok and type(a0) == "table" then
								for a1, a2 in _pr(a0) do
									if type(a1) == "string" and type(a2) == "table" then
										for _, a3 in _ip(a2) do
											if type(a3) == "table" and #a3 >= 3 then
												local x, y, z = _tn(a3[1]), _tn(a3[2]), _tn(a3[3])
												if x and y and z then
													aX.NoteSpot(a1, _vn(x, y, z))
												end
											end
										end
									end
								end
							end
							RT.SpotsDirty = _F
							return RT.Spots
						end
						function aX.SaveSpotsIfDirty()
							if not RT.SpotsDirty then
								return _F
							end
							if not aJ then
								return _F
							end
							aT.MakeFolder("KatalystHub")
							aT.MakeFolder(RT.Folder)
							local aY = {}
							for aZ, a0 in _pr(RT.Spots) do
								local a1 = {}
								for _, a2 in _ip(a0) do
									_tin(a1, { _mf(a2.X), _mf(a2.Y), _mf(a2.Z) })
								end
								if #a1 > 0 then
									aY[aZ] = a1
								end
							end
							local aZ, a0 = _pc(aJ.JSONEncode, aJ, aY)
							if aZ and type(a0) == "string" then
								if aT.WriteFile(aX.GetSpotsPath(), a0) then
									RT.SpotsDirty = _F
									RT.LastSpotsSaveAt = os.clock()
									return _T
								end
							end
							return _F
						end
						function aX.RecordVisibleMobSpots()
							aX.LoadSpots()
							for _, aY in _ip(aV.CollectRaw()) do
								if aV.IsFightable(aY, _T) and not aV.IsBoss(aY) then
									local aZ = aY:FindFirstChild("HumanoidRootPart")
									local a0 = aV.GetKind(aY)
									if aZ and a0 ~= "" then
										aX.NoteSpot(a0, aZ.Position)
									end
								end
							end
						end
						function aX.CollectPatrolSpots()
							aX.LoadSpots()
							local aY = aU.ToLookupSet(aP("MobNames", {}))
							local aZ = next(aY) ~= nil
							local a0 = {}
							for a1, a2 in _pr(RT.Spots) do
								if not aZ or aY[a1] then
									for _, a3 in _ip(a2) do
										_tin(a0, a3)
									end
								end
							end
							return a0
						end
						function aX.NextPatrolSpot()
							local aY = aX.CollectPatrolSpots()
							if #aY == 0 then
								return nil
							end
							RT.PatrolIndex = (RT.PatrolIndex % #aY) + 1
							RT.PatrolTargetPos = aY[RT.PatrolIndex]
							RT.PatrolArrivedAt = 0
							return RT.PatrolTargetPos
						end
						function aX.CancelTween()
							if RT.ActiveTween then
								_pc(function()
									RT.ActiveTween:Cancel()
								end)
								RT.ActiveTween = nil
								RT.ActiveTweenGoal = nil
							end
						end
						function aX.RequestStreamAround(aY)
							if not aM or _tf(aY) ~= "Vector3" then
								return
							end
							local aZ = os.clock()
							if (aZ - RT.LastStreamAt) < 0.75 then
								return
							end
							RT.LastStreamAt = aZ
							if type(aM.RequestStreamAroundAsync) == "function" then
								_pc(function()
									aM:RequestStreamAroundAsync(aY)
								end)
							end
						end
						function aX.ComputeAttackCFrame(aY, aZ, dt)
							if _tf(aY) ~= "Instance" or not aY.Parent then
								return nil
							end
							local a0 = aY:FindFirstChild("HumanoidRootPart")
							if not a0 then
								return nil
							end
							local a1 = aZ and _ts(aP("BossPosition", aP("FarmMode", "Behind")))
								or _ts(aP("FarmMode", "Behind"))
							local a2 = _tn(aP("MobDist", 4)) or 4
							local a3 = _tn(aZ and aP("BossOffX", 0) or aP("MobOffX", 0)) or 0
							local a4 = _tn(aZ and aP("BossOffY", 0) or aP("MobOffY", 0)) or 0
							local a5 = _tn(aZ and aP("BossOffZ", 0) or aP("MobOffZ", 0)) or 0
							local a6 = _tn(aZ and aP("BossBelow", 10) or aP("MobBelow", 8)) or 8
							local a7 = _tn(aP("OrbitSpeed", 0)) or 0
							if a1 == "Orbit" or (a7 > 0 and a1 == "Hover") then
								RT.OrbitAngle = (RT.OrbitAngle + (dt or 0.016) * _mx(a7, 2.5)) % (math.pi * 2)
								local a8 = _mx(a2, 4)
								local ox = math.cos(RT.OrbitAngle) * a8 + a3
								local oz = math.sin(RT.OrbitAngle) * a8 + a5
								local a9 = a0.Position + _vn(ox, a4, oz)
								return _CF.lookAt(a9, a0.Position)
							elseif a1 == "In Front" or a1 == "Front" then
								return a0.CFrame * _cf(a3, a4, -(a2 + a5)) * _ca(0, math.pi, 0)
							elseif a1 == "Above" then
								local a8 = a0.Position + _vn(a3, a2 + 4 + a4, a5)
								return _CF.lookAt(a8, a0.Position)
							elseif a1 == "Below" or a1 == "Underground" then
								local a8 = aV.GetBoundingGroundOffset(aY)
								local a9 = _vn(a0.Position.X + a3, a0.Position.Y - a8 - a6 + a4, a0.Position.Z + a5)
								local a_ = aV.ClampDryPosition(a9)
								return _CF.lookAt(a_, a0.Position)
							elseif a1 == "Hover" then
								local a8 = a0.Position + _vn(a3, a2 + 3 + a4, a5)
								return _CF.lookAt(a8, a0.Position)
							end
							return a0.CFrame * _cf(a3, a4, a2 + a5)
						end
						function aX.ComputeStandbyUndergroundCF(aY)
							local aZ = _tn(aP("WaitDepth", 10)) or 10
							local a0 = aY
							if not a0 then
								local a1 = aV.GetRoot()
								a0 = a1 and a1.Position or _V3.zero
							end
							local a1 = aV.RaycastGroundY(a0, 80) or a0.Y
							local a2 = aV.ClampDryPosition(_vn(a0.X, a1 - aZ, a0.Z))
							return _cf(a2)
						end
						function aX.MoveToCFrame(aY, aZ)
							local a0 = aV.GetRoot()
							if not a0 or _tf(aY) ~= "CFrame" then
								return _F
							end
							local a1 = (a0.Position - aY.Position).Magnitude
							local a2 = aZ or 24
							local a3 = aP("TpTween", _T) == _T
							if a1 > 250 then
								aX.RequestStreamAround(aY.Position)
							end
							if not a3 or a1 <= a2 then
								aX.CancelTween()
								a0.CFrame = aY
								a0.AssemblyLinearVelocity = _V3.zero
								a0.AssemblyAngularVelocity = _V3.zero
								return _T
							end
							local a4 = _mc(_tn(aP("TweenSpeed", 135)) or 135, 30, 600)
							if RT.ActiveTween and RT.ActiveTweenGoal then
								if (RT.ActiveTweenGoal.Position - aY.Position).Magnitude < 10 then
									return _F
								end
							end
							aX.CancelTween()
							local a5 = _mc(a1 / a4, 0.05, 3.0)
							local ok, a6 = _pc(function()
								return aF:Create(a0, _tw(a5, Enum.EasingStyle.Linear), { CFrame = aY })
							end)
							if ok and a6 then
								RT.ActiveTween = a6
								RT.ActiveTweenGoal = aY
								a6:Play()
								return _F
							end
							a0.CFrame = aY
							return _T
						end
					end
					local aY = {}
					aR.Combat = aY
					local aZ = {
						{ name = "Z", code = Enum.KeyCode.Z },
						{ name = "X", code = Enum.KeyCode.X },
						{ name = "C", code = Enum.KeyCode.C },
						{ name = "V", code = Enum.KeyCode.V },
						{ name = "F", code = Enum.KeyCode.F },
						{ name = "E", code = Enum.KeyCode.E },
						{ name = "R", code = Enum.KeyCode.R },
					}
					local a0 = {
						{ name = "Z", code = Enum.KeyCode.Z },
						{ name = "X", code = Enum.KeyCode.X },
						{ name = "C", code = Enum.KeyCode.C },
						{ name = "V", code = Enum.KeyCode.V },
						{ name = "F", code = Enum.KeyCode.F },
					}
					local a1 = {
						"sword",
						"blade",
						"katana",
						"cutlass",
						"pipe",
						"club",
						"mace",
						"combat",
						"fist",
						"melee",
						"black leg",
						"fighting",
						"style",
						"dagger",
						"spear",
						"trident",
						"hammer",
						"axe",
						"pole",
						"bisento",
					}
					local a2 = {
						"fruit",
						"gomu",
						"mera",
						"hie",
						"pika",
						"goro",
						"magu",
						"suna",
						"zushi",
						"gura",
						"yami",
						"ope",
						"ito",
						"mochi",
						"kage",
						"bari",
						"bomu",
						"kilo",
						"suke",
						"horo",
						"gasu",
						"yuki",
						"tori",
						"ushi",
						"devil",
						"logia",
						"paramecia",
						"zoan",
					}
					local a3 = {
						"food",
						"meat",
						"steak",
						"fish",
						"cooked",
						"apple",
						"bread",
						"soup",
						"stew",
						"ration",
						"burger",
						"pie",
						"meal",
						"bent",
						"rice",
					}
					do
						function aY.MatchesKeywords(a4, a5)
							local a6 = _ts(a4 or ""):lower()
							for _, kw in _ip(a5) do
								if a6:find(kw, 1, _T) then
									return _T
								end
							end
							return _F
						end
						function aY.GetEquippedTool()
							local a4 = aV.GetCharacter()
							if not a4 then
								return nil
							end
							return a4:FindFirstChildOfClass("Tool")
						end
						function aY.FindToolInBackpack(a4, a5)
							if not aM then
								return nil
							end
							local bp = aM:FindFirstChild("Backpack")
							if not bp then
								return nil
							end
							for _, a6 in _ip(bp:GetChildren()) do
								if a6:IsA("Tool") then
									local a7 = a5 and aY.MatchesKeywords(a6.Name, a5)
									if not a7 and aY.MatchesKeywords(a6.Name, a4) then
										return a6
									end
								end
							end
							return nil
						end
						function aY.FindAnyCombatTool()
							local eq = aY.GetEquippedTool()
							if eq and not aY.MatchesKeywords(eq.Name, a3) then
								return eq
							end
							local a4 = aY.FindToolInBackpack(a1, a3)
							if a4 then
								return a4
							end
							if aM then
								local bp = aM:FindFirstChild("Backpack")
								if bp then
									for _, a5 in _ip(bp:GetChildren()) do
										if a5:IsA("Tool") and not aY.MatchesKeywords(a5.Name, a3) then
											local a6 = a5.Name:lower()
											if
												not a6:find("rod", 1, _T)
												and not a6:find("compass", 1, _T)
												and not a6:find("map", 1, _T)
											then
												return a5
											end
										end
									end
								end
							end
							return nil
						end
						function aY.FindFruitTool()
							local eq = aY.GetEquippedTool()
							if
								eq
								and (
									eq:GetAttribute("IsFruit")
									or eq:GetAttribute("DevilFruit")
									or aY.MatchesKeywords(eq.Name, a2)
								)
							then
								return eq
							end
							if aM then
								local bp = aM:FindFirstChild("Backpack")
								if bp then
									for _, a4 in _ip(bp:GetChildren()) do
										if a4:IsA("Tool") then
											if
												a4:GetAttribute("IsFruit")
												or a4:GetAttribute("DevilFruit")
												or aY.MatchesKeywords(a4.Name, a2)
											then
												return a4
											end
										end
									end
								end
							end
							return nil
						end
						function aY.EquipTool(a4)
							local a5 = aV.GetHumanoid()
							local a6 = aV.GetCharacter()
							if not a5 or not a6 or not a4 or not a4.Parent then
								return _F
							end
							if a4.Parent == a6 then
								return _T
							end
							local ok = _pc(function()
								a5:EquipTool(a4)
							end)
							return ok
						end
						function aY.EnsureWeaponDrawn()
							if not aP("AutoWeapon", _T) then
								return _F
							end
							local eq = aY.GetEquippedTool()
							if eq and not aY.MatchesKeywords(eq.Name, a3) then
								return _T
							end
							local a4 = aY.FindAnyCombatTool()
							if a4 then
								return aY.EquipTool(a4)
							end
							return _F
						end
						function aY.IsLocalSwinging()
							local a4 = aV.GetCharacter()
							if not a4 then
								return _F
							end
							if
								a4:GetAttribute("Attacking") == _T
								or a4:GetAttribute("Swinging") == _T
								or a4:GetAttribute("InSwing") == _T
							then
								return _T
							end
							local cs = _ts(a4:GetAttribute("ClientState") or "")
							return cs == "Attacking" or cs:find("Attack", 1, _T) ~= nil
						end
						function aY.IsLocalDowned()
							local a4 = aV.GetCharacter()
							if not a4 then
								return _F
							end
							if aV.IsDowned(a4) then
								return _T
							end
							if a4:GetAttribute("Stunned") == _T or a4:GetAttribute("Ragdoll") == _T then
								return _T
							end
							return _F
						end
						function aY.IsEnemySwingingNearby(a4, a5)
							if _tf(a4) == "Instance" and a4:GetAttribute("Attacking") == _T then
								local r1 = aV.GetRoot()
								local r2 = a4:FindFirstChild("HumanoidRootPart")
								if r1 and r2 and (r1.Position - r2.Position).Magnitude <= (a5 or 18) then
									return _T
								end
							end
							for _, a6 in _ip(aC:GetPlayers()) do
								if a6 ~= aM and a6.Character then
									if a6.Character:GetAttribute("Attacking") == _T then
										local r1 = aV.GetRoot()
										local r2 = a6.Character:FindFirstChild("HumanoidRootPart")
										if r1 and r2 and (r1.Position - r2.Position).Magnitude <= (a5 or 16) then
											return _T
										end
									end
								end
							end
							return _F
						end
						function aY.PerformM1Swing(a4)
							local a5 = os.clock()
							local a6 = _mc(_tn(aP("FarmSwing", 0.16)) or 0.16, 0.04, 2.0)
							if (a5 - RT.LastSwingAt) < a6 then
								return _F
							end
							if aY.IsLocalDowned() then
								return _F
							end
							if aP("SkipMidSwing", _T) and aY.IsLocalSwinging() then
								return _F
							end
							if aP("SafeSwings", _F) and aY.IsEnemySwingingNearby(a4, 16) then
								return _F
							end
							RT.LastSwingAt = a5
							aY.EnsureWeaponDrawn()
							if aS.Attacking then
								aU.TriggerClientState("Attacking", _T)
							end
							local eq = aY.GetEquippedTool()
							if eq then
								_pc(function()
									eq:Activate()
								end)
							end
							aT.ClickM1()
							aU.FireRemoteList({ "swing", "m1", "basicattack", "combat" }, a4)
							return _T
						end
						function aY.CastSkillMoves(a4)
							if not aP("AutoSkills", _F) then
								return _F
							end
							local a5 = os.clock()
							if (a5 - RT.LastSkillAt) < 0.35 then
								return _F
							end
							if aY.IsLocalDowned() then
								return _F
							end
							if aP("SkipMidSwing", _T) and aY.IsLocalSwinging() then
								return _F
							end
							if aP("SkipMovesThatMiss", _T) and a4 then
								local a6 = aV.GetRoot()
								local a7 = a4:FindFirstChild("HumanoidRootPart")
								if not a6 or not a7 or (a6.Position - a7.Position).Magnitude > 35 then
									return _F
								end
							end
							local a6 = aU.ToLookupSet(aP("SkillPicks", {}))
							local a7 = next(a6) == nil
							for _, a8 in _ip(aZ) do
								if a7 or a6[a8.name] then
									local a9 = RT.SkillCooldowns[a8.name] or 0
									if a5 >= a9 then
										RT.SkillCooldowns[a8.name] = a5 + 2.2
										RT.LastSkillAt = a5
										aT.TapKey(a8.code, 0.04)
										aU.FireRemoteList({ "skill", "ability", "move" }, a8.name, a4)
										return _T
									end
								end
							end
							return _F
						end
						function aY.CastFruitMoves(a4)
							if not aP("AutoFruitMoves", _F) then
								return _F
							end
							local a5 = os.clock()
							if (a5 - RT.LastFruitMoveAt) < 0.45 then
								return _F
							end
							if aY.IsLocalDowned() then
								return _F
							end
							if aP("SkipMovesThatMiss", _T) and a4 then
								local a6 = aV.GetRoot()
								local a7 = a4:FindFirstChild("HumanoidRootPart")
								if not a6 or not a7 or (a6.Position - a7.Position).Magnitude > 45 then
									return _F
								end
							end
							local a6 = aY.FindFruitTool()
							if not a6 then
								return _F
							end
							local a7 = aY.GetEquippedTool()
							if a7 ~= a6 then
								aY.EquipTool(a6)
							end
							local a8 = aU.ToLookupSet(aP("FruitMovePicks", {}))
							local a9 = next(a8) == nil
							local a_ = _F
							for _, ba in _ip(a0) do
								if a9 or a8[ba.name] then
									local bc = RT.FruitMoveCooldowns[ba.name] or 0
									if a5 >= bc then
										RT.FruitMoveCooldowns[ba.name] = a5 + 2.8
										RT.LastFruitMoveAt = a5
										aT.TapKey(ba.code, 0.05)
										aU.FireRemoteList({ "fruit", "devilfruit", "ability" }, ba.name, a4)
										a_ = _T
										break
									end
								end
							end
							if a_ and a7 and a7 ~= a6 and a7.Parent then
								_tkd(0.15, function()
									if not S.Unloaded and aP("AutoWeapon", _T) then
										aY.EquipTool(a7)
									end
								end)
							end
							return a_
						end
						function aY.MaintainHakiAndAwakening()
							local a4 = aV.GetCharacter()
							if not a4 or aY.IsLocalDowned() then
								return
							end
							local a5 = os.clock()
							if (a5 - RT.LastHakiAt) >= 1.2 then
								RT.LastHakiAt = a5
								if aP("AutoBusoHaki", _F) then
									local a6 = a4:GetAttribute("Buso") == _T
										or a4:GetAttribute("Armament") == _T
										or a4:GetAttribute("BusoHaki") == _T
										or a4:GetAttribute("HakiActive") == _T
									if not a6 then
										aT.TapKey(Enum.KeyCode.J, 0.03)
										aU.FireRemoteList({ "haki", "buso", "armament" }, "Buso", _T)
									end
								end
								if aP("AutoKenHaki", _F) then
									local a6 = a4:GetAttribute("Ken") == _T
										or a4:GetAttribute("Observation") == _T
										or a4:GetAttribute("KenHaki") == _T
									if not a6 then
										aT.TapKey(Enum.KeyCode.K, 0.03)
										aU.FireRemoteList({ "haki", "ken", "observation" }, "Ken", _T)
									end
								end
								if aP("AutoConqHaki", _F) then
									local a6 = a4:GetAttribute("Conqueror") == _T or a4:GetAttribute("Haoshoku") == _T
									if not a6 then
										aT.TapKey(Enum.KeyCode.L, 0.03)
										aU.FireRemoteList({ "conqueror", "haoshoku", "haki" }, "Conqueror", _T)
									end
								end
							end
							if aP("AutoAwakening", _F) and (a5 - RT.LastAwakenAt) >= 2.0 then
								RT.LastAwakenAt = a5
								local a6 = a4:GetAttribute("Awakened") == _T
									or a4:GetAttribute("Awakening") == _T
									or a4:GetAttribute("Transformed") == _T
								if not a6 then
									aT.TapKey(Enum.KeyCode.G, 0.05)
									aU.FireRemoteList({ "awaken", "transform", "mode" }, _T)
								end
							end
						end
						function aY.MaintainAutoEat()
							if not aP("AutoEat", _F) then
								return _F
							end
							local a4 = os.clock()
							if (a4 - RT.LastEatAt) < 1.5 then
								return _F
							end
							local a5 = aV.GetCharacter()
							local a6 = aV.GetHumanoid(a5)
							if not a5 or not a6 or a6.Health <= 0 then
								return _F
							end
							local a7 = _tn(a5:GetAttribute("Hunger") or aU.GetStat("Hunger"))
							local a8 = _tn(a5:GetAttribute("MaxHunger") or aU.GetStat("MaxHunger")) or 100
							local a9 = _tn(aP("EatBelowPct", 45)) or 45
							local a_ = a6.MaxHealth > 0 and ((a6.Health / a6.MaxHealth) * 100) or 100
							local ba = _F
							if a7 and a8 > 0 then
								ba = ((a7 / a8) * 100) <= a9
							else
								ba = a_ <= a9
							end
							if not ba then
								return _F
							end
							local bc = aY.FindToolInBackpack(a3, nil)
							if not bc then
								local eq = aY.GetEquippedTool()
								if eq and aY.MatchesKeywords(eq.Name, a3) then
									bc = eq
								end
							end
							if not bc then
								return _F
							end
							RT.LastEatAt = a4
							local bd = aY.GetEquippedTool()
							aY.EquipTool(bc)
							_pc(function()
								bc:Activate()
							end)
							aU.FireRemoteList({ "eat", "consume", "food" }, bc.Name)
							if bd and bd ~= bc and bd.Parent then
								_tkd(0.4, function()
									if not S.Unloaded and aP("AutoWeapon", _T) then
										aY.EquipTool(bd)
									end
								end)
							end
							return _T
						end
						function aY.StepKillAuraAndInstaKill()
							local a4 = aV.GetRoot()
							if not a4 or not aV.IsPlayerAlive() then
								return
							end
							local a5 = os.clock()
							if
								aP("KillAuraEnabled", _F)
								and (a5 - RT.LastAuraAt) >= _mc(_tn(aP("FarmSwing", 0.16)) or 0.16, 0.05, 1.5)
							then
								local a6 = 18
								local a7 = nil
								local a8 = a6
								for _, a9 in _ip(aV.CollectRaw()) do
									if aV.IsFightable(a9, _T) then
										local a_ = a9:FindFirstChild("HumanoidRootPart")
										if a_ then
											local d = (a_.Position - a4.Position).Magnitude
											if d <= a8 then
												a8 = d
												a7 = a9
											end
										end
									end
								end
								if not a7 and aP("HitPlayers", _F) then
									for _, a9 in _ip(aC:GetPlayers()) do
										if a9 ~= aM and a9.Character then
											local a_ = a9.Character:FindFirstChild("HumanoidRootPart")
											local ba = a9.Character:FindFirstChildOfClass("Humanoid")
											if a_ and ba and ba.Health > 0 then
												local d = (a_.Position - a4.Position).Magnitude
												if d <= a8 then
													a8 = d
													a7 = a9.Character
												end
											end
										end
									end
								end
								if a7 then
									RT.LastAuraAt = a5
									aY.PerformM1Swing(a7)
								end
							end
							if aP("InstaKillEnabled", _F) and (a5 - RT.LastInstaAt) >= 0.12 then
								RT.LastInstaAt = a5
								local a6 = _tn(aP("IKRange", 25)) or 25
								for _, a7 in _ip(aV.CollectRaw()) do
									if aV.IsMob(a7) and aV.IsOwnedByMe(a7) and not aV.IsBoss(a7) then
										local a8 = a7:FindFirstChild("HumanoidRootPart")
										local a9 = a7:FindFirstChildOfClass("Humanoid")
										if a8 and a9 and a9.Health > 0 then
											local a_ = (a8.Position - a4.Position).Magnitude
											if a_ <= a6 and aT.IsNetworkOwner(a8) then
												_pc(function()
													a9.Health = 0
													a9:ChangeState(Enum.HumanoidStateType.Dead)
												end)
												aT.SetHiddenProperty(a9, "Health", 0)
											end
										end
									end
								end
							end
						end
					end
					local a4 = {}
					aR.Control = a4
					do
						function a4.RestoreFrozenMob(a5)
							local a6 = RT.FrozenMobs[a5]
							if not a6 then
								return
							end
							RT.FrozenMobs[a5] = nil
							if _tf(a5) == "Instance" and a5.Parent then
								local a7 = a5:FindFirstChildOfClass("Humanoid")
								local a8 = a5:FindFirstChild("HumanoidRootPart")
								if a7 and a6.WalkSpeed then
									_pc(function()
										a7.WalkSpeed = a6.WalkSpeed
										a7.JumpPower = a6.JumpPower or a7.JumpPower
									end)
								end
								if a8 and a6.Anchored ~= nil then
									_pc(function()
										a8.Anchored = a6.Anchored
									end)
								end
							end
						end
						function a4.RestoreAllFrozenMobs()
							local a5 = {}
							for a6 in _pr(RT.FrozenMobs) do
								_tin(a5, a6)
							end
							for _, a6 in _ip(a5) do
								a4.RestoreFrozenMob(a6)
							end
						end
						function a4.StepMobFreeze()
							if not aP("FreezeMobs", _F) then
								if next(RT.FrozenMobs) ~= nil then
									a4.RestoreAllFrozenMobs()
								end
								return
							end
							local a5 = aV.GetRoot()
							if not a5 then
								return
							end
							local a6 = _tn(aP("FreezeRange", 80)) or 80
							local a7 = _tn(aP("FreezeThreshold", 100)) or 100
							for a8 in _pr(RT.FrozenMobs) do
								if _tf(a8) ~= "Instance" or not a8.Parent or aV.GetHP(a8) <= 0 then
									a4.RestoreFrozenMob(a8)
								end
							end
							for _, a8 in _ip(aV.CollectRaw()) do
								if aV.IsFightable(a8, _F) and not aV.IsBoss(a8) then
									local a9 = a8:FindFirstChild("HumanoidRootPart")
									local a_ = a8:FindFirstChildOfClass("Humanoid")
									if a9 and a_ then
										local ba = (a9.Position - a5.Position).Magnitude
										local bc = aV.GetMaxHP(a8)
										local bd = bc > 0 and ((a_.Health / bc) * 100) or 100
										if ba <= a6 and bd <= a7 then
											if not RT.FrozenMobs[a8] then
												RT.FrozenMobs[a8] = {
													WalkSpeed = a_.WalkSpeed,
													JumpPower = a_.JumpPower,
													Anchored = a9.Anchored,
													AnchorCF = a9.CFrame,
												}
											end
											local be = RT.FrozenMobs[a8]
											if aT.IsNetworkOwner(a9) then
												_pc(function()
													a_.WalkSpeed = 0
													a9.AssemblyLinearVelocity = _V3.zero
													a9.AssemblyAngularVelocity = _V3.zero
													a9.CFrame = be.AnchorCF
													a9.Anchored = _T
												end)
											end
										elseif RT.FrozenMobs[a8] then
											a4.RestoreFrozenMob(a8)
										end
									end
								end
							end
						end
						function a4.StepBringMobs(a5)
							if not aP("BringMobs", _F) then
								return
							end
							local a6 = aV.GetRoot()
							if not a6 then
								return
							end
							local a7 = os.clock()
							if (a7 - RT.LastBringAt) < 0.08 then
								return
							end
							RT.LastBringAt = a7
							local a8 = _tn(aP("BringRange", 120)) or 120
							local a9 = _tn(aP("BringOffset", 5)) or 5
							local a_ = a5 or (a6.CFrame * _cf(0, 0, -a9))
							for _, ba in _ip(aV.CollectRaw()) do
								if aV.IsFightable(ba, _F) and not aV.IsBoss(ba) and aV.MatchesMobFilters(ba) then
									local bc = ba:FindFirstChild("HumanoidRootPart")
									local bd = ba:FindFirstChildOfClass("Humanoid")
									if bc and bd and (bc.Position - a6.Position).Magnitude <= a8 then
										if aT.IsNetworkOwner(bc) then
											_pc(function()
												bc.AssemblyLinearVelocity = _V3.zero
												bc.AssemblyAngularVelocity = _V3.zero
												bc.CFrame = a_
												bd.WalkSpeed = 0
											end)
										end
									end
								end
							end
						end
						function a4.StepHoverLock()
							if not (aP("MobFarm", _F) or aP("BossFarm", _F) or aP("ChestFarm", _F)) then
								return
							end
							if not (RT.Lock or RT.LockCFrame) then
								return
							end
							local a5 = aV.GetRoot()
							local a6 = aV.GetHumanoid()
							if not a5 or not a6 or a6.Health <= 0 then
								return
							end
							if RT.Lock and RT.Target and RT.Target.Parent then
								local a7 = RT.Target:FindFirstChild("HumanoidRootPart")
								if a7 then
									local a8 = aV.IsBoss(RT.Target)
									local cf = aX.ComputeAttackCFrame(RT.Target, a8, 0.016)
									if cf then
										RT.LockCFrame = cf
										if (a5.Position - cf.Position).Magnitude <= 30 then
											a5.CFrame = cf
										end
									end
								elseif RT.LockCFrame and (a5.Position - RT.LockCFrame.Position).Magnitude <= 30 then
									a5.CFrame = RT.LockCFrame
								end
							elseif RT.LockCFrame and (a5.Position - RT.LockCFrame.Position).Magnitude <= 30 then
								a5.CFrame = RT.LockCFrame
							end
							a5.AssemblyLinearVelocity = _V3.zero
							a5.AssemblyAngularVelocity = _V3.zero
						end
						function a4.CheckSkyHeal(a5)
							local a6 = aV.GetHumanoid()
							local a7 = aV.GetRoot()
							if not a6 or not a7 or a6.Health <= 0 or a6.MaxHealth <= 0 then
								RT.HealingSky = _F
								return _F
							end
							local a8 = a5 and aP("BossHeal", _T) or aP("HealInSky", _T)
							if not a8 then
								RT.HealingSky = _F
								return _F
							end
							local a9 = (a6.Health / a6.MaxHealth) * 100
							local a_ = _tn(aP("HealBelowPct", 35)) or 35
							local ba = _mx(_tn(aP("HealToPct", 85)) or 85, a_ + 5)
							if a9 <= a_ then
								RT.HealingSky = _T
							elseif RT.HealingSky and a9 >= ba then
								RT.HealingSky = _F
							end
							if RT.HealingSky then
								RT.Lock = _F
								RT.StatusText = _sf("Healing (%d%% / %d%%)", _mf(a9), _mf(ba))
								local bc = _vn(a7.Position.X, _mx(a7.Position.Y + 120, 220), a7.Position.Z)
								local bd = _cf(bc)
								RT.LockCFrame = bd
								a7.CFrame = bd
								a7.AssemblyLinearVelocity = _V3.zero
								a7.AssemblyAngularVelocity = _V3.zero
								return _T
							end
							return _F
						end
						function a4.StepBossFarmFSM(dt)
							if not aP("BossFarm", _F) then
								return _F
							end
							if not aV.IsPlayerAlive() then
								RT.Lock = _F
								return _T
							end
							if a4.CheckSkyHeal(_T) then
								return _T
							end
							local a5 = aV.SelectBossTarget()
							if RT.LastTarget and aV.IsBoss(RT.LastTarget) then
								if not RT.LastTarget.Parent or aV.GetHP(RT.LastTarget) <= 0 then
									RT.Kills = RT.Kills + 1
									RT.BossKilledAt = os.clock()
									RT.LastTarget = nil
								end
							end
							if a5 then
								RT.BossMissingSince = 0
								RT.Target = a5
								RT.LastTarget = a5
								RT.Lock = _T
								RT.StatusText = "Fighting Boss: " .. aV.GetKind(a5)
								local cf = aX.ComputeAttackCFrame(a5, _T, dt)
								if cf then
									RT.LockCFrame = cf
									aX.MoveToCFrame(cf, 28)
								end
								local a6 = aV.GetRoot()
								local a7 = a5:FindFirstChild("HumanoidRootPart")
								if a6 and a7 and (a6.Position - a7.Position).Magnitude <= 30 then
									aY.PerformM1Swing(a5)
									aY.CastSkillMoves(a5)
									aY.CastFruitMoves(a5)
								end
								return _T
							end
							RT.Lock = _F
							RT.Target = nil
							local a6 = os.clock()
							if RT.BossMissingSince == 0 then
								RT.BossMissingSince = a6
							end
							if aP("WaitUnder", _F) then
								local a7 = aX.ComputeStandbyUndergroundCF(nil)
								RT.LockCFrame = a7
								aX.MoveToCFrame(a7, 30)
								RT.StatusText = "Waiting underground for boss"
							else
								RT.LockCFrame = nil
								RT.StatusText = "Waiting for boss spawn"
							end
							if aP("BossHop", _F) then
								local a7 = _tn(aP("BossHopWait", 20)) or 20
								local a8 = _tn(aP("BossKillWait", 5)) or 5
								local a9 = (RT.BossKilledAt > 0)
									and aP("BossHopKill", _F)
									and ((a6 - RT.BossKilledAt) >= a8)
								local a_ = (not aP("BossHopOnly", _F)) and ((a6 - RT.BossMissingSince) >= a7)
								if (a9 or a_) and (a6 - RT.LastBossHopAt) >= 8 then
									RT.LastBossHopAt = a6
									RT.StatusText = "Hopping for boss"
									aR.Loot.HopServer()
								end
							end
							return _T
						end
						function a4.StepMobFarmFSM(dt)
							if not aP("MobFarm", _F) then
								if not aP("BossFarm", _F) and not aP("ChestFarm", _F) then
									RT.Lock = _F
									RT.Target = nil
									RT.LockCFrame = nil
									RT.StatusText = "Off"
								end
								return
							end
							if aP("BossFarm", _F) and aV.SelectBossTarget() then
								return
							end
							if not aV.IsPlayerAlive() then
								RT.Lock = _F
								RT.StatusText = "Respawning"
								return
							end
							if a4.CheckSkyHeal(_F) then
								return
							end
							if RT.LastTarget and not aV.IsBoss(RT.LastTarget) then
								if not RT.LastTarget.Parent or aV.GetHP(RT.LastTarget) <= 0 then
									RT.Kills = RT.Kills + 1
									RT.LastTarget = nil
								end
							end
							local a5 = aV.SelectMobTarget()
							if a5 then
								RT.PatrolArrivedAt = 0
								RT.Target = a5
								RT.LastTarget = a5
								RT.Lock = _T
								RT.StatusText = "Fighting " .. aV.GetKind(a5)
								local cf = aX.ComputeAttackCFrame(a5, _F, dt)
								if cf then
									RT.LockCFrame = cf
									aX.MoveToCFrame(cf, 28)
								end
								local a6 = aV.GetRoot()
								local a7 = a5:FindFirstChild("HumanoidRootPart")
								if a6 and a7 and (a6.Position - a7.Position).Magnitude <= 30 then
									a4.StepBringMobs(a7.CFrame)
									aY.PerformM1Swing(a5)
									aY.CastSkillMoves(a5)
									aY.CastFruitMoves(a5)
								end
								return
							end
							RT.Lock = _F
							RT.Target = nil
							if aP("VisitSpawns", _F) then
								local a6 = RT.PatrolTargetPos or aX.NextPatrolSpot()
								if a6 then
									local a7 = aV.GetRoot()
									local a8 = aP("WaitUnder", _F) and aX.ComputeStandbyUndergroundCF(a6)
										or _cf(a6 + _vn(0, 4, 0))
									RT.LockCFrame = a8
									aX.MoveToCFrame(a8, 30)
									RT.StatusText = "Visiting mob spawns"
									if a7 and (a7.Position - a8.Position).Magnitude <= 20 then
										if RT.PatrolArrivedAt == 0 then
											RT.PatrolArrivedAt = os.clock()
										elseif
											(os.clock() - RT.PatrolArrivedAt) >= (_tn(aP("WaitAtEach", 2.0)) or 2.0)
										then
											aX.NextPatrolSpot()
										end
									end
									return
								end
							end
							if aP("WaitUnder", _F) then
								local a6 = aX.ComputeStandbyUndergroundCF(nil)
								RT.LockCFrame = a6
								aX.MoveToCFrame(a6, 30)
								RT.StatusText = "Waiting underground"
							else
								RT.LockCFrame = nil
								RT.StatusText = "Heading to the mobs"
							end
						end
					end
					local a5 = {}
					aR.Loot = a5
					local a6 = { "Chests", "ChestSpawns", "WorldChests", "Loot", "Drops", "SpawnedChests", "Treasure" }
					local a7 = { "Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic", "Boss", "Fruit" }
					local a8 = { "Beli", "Fruit", "Weapon", "Accessory", "Material", "Scroll", "Gem" }
					do
						function a5.IsChestOpened(a9)
							if _tf(a9) ~= "Instance" or not a9.Parent then
								return _T
							end
							if
								a9:GetAttribute("Opened") == _T
								or a9:GetAttribute("Looted") == _T
								or a9:GetAttribute("Claimed") == _T
							then
								return _T
							end
							if a9:GetAttribute("Available") == _F then
								return _T
							end
							local a_ = a9:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if a_ and not a_.Enabled then
								return _T
							end
							return _F
						end
						function a5.GetChestName(a9)
							if _tf(a9) ~= "Instance" then
								return "Chest"
							end
							local n = a9:GetAttribute("ChestName")
								or a9:GetAttribute("Rarity")
								or a9:GetAttribute("Type")
							if type(n) == "string" and n ~= "" then
								return aU.FormatSpaced(n)
							end
							return aU.FormatSpaced(a9.Name)
						end
						function a5.GetChestRarity(a9)
							if _tf(a9) ~= "Instance" then
								return "Common"
							end
							local r = a9:GetAttribute("Rarity") or a9:GetAttribute("ChestRarity")
							if type(r) == "string" and r ~= "" then
								return r
							end
							local a_ = a9.Name:lower()
							for _, ba in _ip(a7) do
								if a_:find(ba:lower(), 1, _T) then
									return ba
								end
							end
							return "Common"
						end
						function a5.IsBossChest(a9)
							if _tf(a9) ~= "Instance" then
								return _F
							end
							if a9:GetAttribute("IsBossChest") == _T or a9:GetAttribute("BossChest") == _T then
								return _T
							end
							local a_ = a9.Name:lower()
							return a_:find("boss", 1, _T) ~= nil
						end
						function a5.IsFruitChest(a9)
							if _tf(a9) ~= "Instance" then
								return _F
							end
							if a9:GetAttribute("IsFruitChest") == _T or a9:GetAttribute("FruitChest") == _T then
								return _T
							end
							local a_ = a9.Name:lower()
							return a_:find("fruit", 1, _T) ~= nil
						end
						function a5.ScanChests()
							local a9 = {}
							local a_ = {}
							local ba = {}
							for _, bc in _ip(a6) do
								local bd = workspace:FindFirstChild(bc)
								if bd then
									_tin(ba, bd)
								end
							end
							local bc = workspace:FindFirstChild("Map")
							if bc then
								_tin(ba, bc)
							end
							if #ba == 0 then
								_tin(ba, workspace)
							end
							local function bd(be)
								if a_[be] then
									return
								end
								if not (be:IsA("Model") or be:IsA("BasePart")) then
									return
								end
								local bf = be.Name:lower()
								local bh = bf:find("chest", 1, _T) ~= nil
									or be:GetAttribute("ChestRarity") ~= nil
									or be:GetAttribute("ChestName") ~= nil
								if not bh then
									return
								end
								if a5.IsChestOpened(be) then
									return
								end
								local bi = aU.ResolvePosition(be)
								if bi then
									a_[be] = _T
									_tin(a9, be)
								end
							end
							for _, be in _ip(ba) do
								for _, bf in _ip(be:GetDescendants()) do
									bd(bf)
								end
							end
							if aN then
								for _, be in _ip({ "Chest", "Chests", "TreasureChest" }) do
									local ok, bf = _pc(aN.GetTagged, aN, be)
									if ok and type(bf) == "table" then
										for _, bh in _ip(bf) do
											bd(bh)
										end
									end
								end
							end
							return a9
						end
						function a5.GetChestKinds()
							local a9 = {}
							local a_ = {}
							for _, ba in _ip(a5.ScanChests()) do
								local bc = a5.GetChestName(ba)
								if bc ~= "" and not a9[bc] then
									a9[bc] = _T
									_tin(a_, bc)
								end
							end
							table.sort(a_)
							RT.ChestCache = a_
							return a_
						end
						function a5.RefreshChestDropdown()
							local a9 = a5.GetChestKinds()
							if aw and aw.Options and aw.Options.ChestPick and aw.Options.ChestPick.SetValues then
								_pc(function()
									aw.Options.ChestPick:SetValues(a9)
								end)
							end
							return a9
						end
						function a5.MatchesChestFilters(a9)
							if a5.IsChestOpened(a9) then
								return _F
							end
							local a_ = a5.IsBossChest(a9)
							if a_ and not aP("ChestBoss", _F) then
								return _F
							end
							local ba = a5.IsFruitChest(a9)
							if ba and not aP("ChestFruit", _T) then
								return _F
							end
							local bc = aU.ToLookupSet(aP("ChestPick", {}))
							if next(bc) ~= nil then
								local bd = a5.GetChestName(a9)
								if not (bc[bd] or bc[a9.Name]) then
									return _F
								end
							end
							local bd = aU.ToLookupSet(aP("ChestItemRarities", {}))
							if next(bd) ~= nil then
								local be = a5.GetChestRarity(a9)
								if not bd[be] then
									return _F
								end
							end
							local be = aU.ToLookupSet(aP("ChestRegions", {}))
							if next(be) ~= nil then
								local bf = a9:GetAttribute("Region") or a9:GetAttribute("Island")
								if not bf or not be[bf] then
									return _F
								end
							end
							return _T
						end
						function a5.SelectNextChest()
							local a9 = aV.GetRoot()
							if not a9 then
								return nil
							end
							local a_ = nil
							local ba = math.huge
							for _, bc in _ip(a5.ScanChests()) do
								if a5.MatchesChestFilters(bc) then
									local bd = aU.ResolvePosition(bc)
									if bd then
										local d = (bd - a9.Position).Magnitude
										if d < ba then
											ba = d
											a_ = bc
										end
									end
								end
							end
							return a_
						end
						function a5.InteractWithChest(a9)
							if _tf(a9) ~= "Instance" or not a9.Parent then
								return _F
							end
							local a_ = _tn(aP("ChestWait", 0.35)) or 0.35
							if a_ > 0 then
								_tkw(_mn(a_, 3.0))
							end
							local ba = aT.FireProximityPrompt(a9)
							if not ba then
								ba = aT.FireTouchInterest(a9)
							end
							aU.FireRemoteList({ "chest", "open", "loot" }, a9)
							local bc = _tn(aP("ChestDwell", 0.5)) or 0.5
							if bc > 0 then
								_tkw(_mn(bc, 3.0))
							end
							return ba
						end
						function a5.ScanWorldFruits()
							local a9 = {}
							for _, a_ in _ip(workspace:GetDescendants()) do
								if (a_:IsA("Tool") or a_:IsA("Model")) and not aC:GetPlayerFromCharacter(a_) then
									local ba = _F
									local bc = a_.Parent
									if bc and bc:IsA("Model") and bc:FindFirstChildOfClass("Humanoid") then
										ba = _T
									end
									if not ba then
										local bd = a_.Name:lower()
										local be = a_:GetAttribute("IsFruit") == _T
											or a_:GetAttribute("DevilFruit") ~= nil
											or bd:find("fruit", 1, _T) ~= nil
										if be then
											local bf = aU.ResolvePosition(a_)
											if bf then
												_tin(a9, { inst = a_, name = a_.Name, pos = bf })
											end
										end
									end
								end
							end
							return a9
						end
						function a5.TryStoreEquippedFruit()
							local a9 = aY.FindFruitTool()
							if not a9 then
								return _F
							end
							aY.EquipTool(a9)
							aU.FireRemoteList({ "storefruit", "storedfruit", "fruitstore", "store" }, a9.Name, a9)
							return _T
						end
						function a5.StepFruitAutomation()
							local a9 = aP("FruitAlert", _F)
							local a_ = aP("FruitTake", _F)
							local ba = aP("AutoStoreFruit", _F)
							if not a9 and not a_ and not ba then
								return
							end
							local bc = os.clock()
							if (bc - RT.LastFruitScanAt) < 0.75 then
								return
							end
							RT.LastFruitScanAt = bc
							local bd = a5.ScanWorldFruits()
							if a9 then
								for _, be in _ip(bd) do
									if not RT.NotifiedFruits[be.inst] then
										RT.NotifiedFruits[be.inst] = _T
										aU.Notify("Fruit Alert", be.name .. " spawned in the world!", 6, "Info")
									end
								end
							end
							if a_ and #bd > 0 and aV.IsPlayerAlive() then
								local be = aV.GetRoot()
								if be then
									table.sort(bd, function(a, b)
										return (a.pos - be.Position).Magnitude < (b.pos - be.Position).Magnitude
									end)
									local bf = bd[1]
									local bh = _cf(bf.pos + _vn(0, 2, 0))
									aX.MoveToCFrame(bh, 24)
									if (be.Position - bf.pos).Magnitude <= 16 then
										aT.FireProximityPrompt(bf.inst)
										aT.FireTouchInterest(bf.inst, be)
										if ba then
											_tkd(0.35, function()
												if not S.Unloaded then
													a5.TryStoreEquippedFruit()
												end
											end)
										end
									end
								end
							elseif ba then
								a5.TryStoreEquippedFruit()
							end
						end
						function a5.FindFruitDealer()
							for _, a9 in _ip(workspace:GetDescendants()) do
								if a9:IsA("Model") or a9:IsA("BasePart") then
									local a_ = a9.Name:lower()
									local ba = _ts(a9:GetAttribute("NpcName") or a9:GetAttribute("npcId") or ""):lower()
									if
										a_:find("fruit dealer", 1, _T)
										or a_:find("fruitdealer", 1, _T)
										or ba:find("dealer", 1, _T)
									then
										local bc = aU.ResolvePosition(a9)
										if bc then
											return a9, bc
										end
									end
								end
							end
							return nil, nil
						end
						function a5.GetDealerStock()
							local a9 = aU.GetServerData("DealerStock") or aU.GetServerData("FruitStock")
							if type(a9) == "string" and a9 ~= "" then
								local a_ = {}
								for ba in a9:gmatch("[^,]+") do
									local bc = ba:match("^%s*(.-)%s*$")
									if bc and bc ~= "" then
										_tin(a_, bc)
									end
								end
								return a_
							end
							if type(a9) == "table" then
								return a9
							end
							local a_ = a5.FindFruitDealer()
							if a_ then
								local ba = a_:GetAttribute("Stock") or a_:GetAttribute("DealerStock")
								if type(ba) == "string" and ba ~= "" then
									local bc = {}
									for bd in ba:gmatch("[^,]+") do
										local be = bd:match("^%s*(.-)%s*$")
										if be and be ~= "" then
											_tin(bc, be)
										end
									end
									return bc
								end
							end
							return {}
						end
						function a5.GoToDealer()
							local a9, a_ = a5.FindFruitDealer()
							if not a9 or not a_ then
								aU.Notify("Fruit Dealer", "Fruit Dealer is not spawned right now.", 4, "Warning")
								return _F
							end
							aX.MoveToCFrame(_cf(a_ + _vn(0, 3, 4)), 24)
							aT.FireProximityPrompt(a9)
							return _T
						end
						function a5.StepDealerAutomation()
							local a9 = aP("DealerAlert", _F)
							local a_ = aP("DealerStock", _F)
							local ba = aP("DealerBuy", _F)
							if not a9 and not a_ and not ba then
								return
							end
							local bc = os.clock()
							if (bc - RT.LastDealerScanAt) < 2.0 then
								return
							end
							RT.LastDealerScanAt = bc
							local bd, be = a5.FindFruitDealer()
							if bd and be then
								if a9 and not RT.DealerPresent then
									RT.DealerPresent = _T
									if (bc - RT.LastDealerNotifyAt) > 15 then
										RT.LastDealerNotifyAt = bc
										aU.Notify("Dealer Alert", "Fruit Dealer has landed!", 6, "Info")
									end
								end
								local bf = aU.ToLookupSet(aP("DealerWant", {}))
								local bh = a5.GetDealerStock()
								for _, bi in _ip(bh) do
									if bf[bi] or next(bf) == nil then
										if a_ and (bc - RT.LastDealerNotifyAt) > 15 then
											RT.LastDealerNotifyAt = bc
											aU.Notify("Dealer Stock", bi .. " is in stock!", 6, "Info")
										end
										if ba and bf[bi] then
											local bj = aV.GetRoot()
											if bj and (bj.Position - be).Magnitude > 18 then
												aX.MoveToCFrame(_cf(be + _vn(0, 3, 4)), 24)
											end
											aT.FireProximityPrompt(bd)
											aU.FireRemoteList({ "dealer", "buyfruit", "purchasefruit" }, bi)
											break
										end
									end
								end
							else
								RT.DealerPresent = _F
							end
						end
						function a5.StepDropCollector()
							if not aP("AutoLootDrops", _F) then
								return
							end
							local a9 = os.clock()
							local a_ = _mc(_tn(aP("LootDelay", 0.2)) or 0.2, 0.08, 3.0)
							if (a9 - RT.LastLootAt) < a_ then
								return
							end
							RT.LastLootAt = a9
							local ba = aV.GetRoot()
							if not ba or not aV.IsPlayerAlive() then
								return
							end
							local bc = {}
							for _, bd in _ip({ "Drops", "Loot", "Items", "SpawnedItems" }) do
								local f = workspace:FindFirstChild(bd)
								if f then
									_tin(bc, f)
								end
							end
							for _, bd in _ip(bc) do
								for _, be in _ip(bd:GetChildren()) do
									local bf = aU.ResolvePosition(be)
									if bf and (bf - ba.Position).Magnitude <= 140 then
										if aP("LootUnderground", _F) then
											local bh = _tn(aP("ChestDepth", 8)) or 8
											aX.MoveToCFrame(_cf(aV.ClampDryPosition(bf - _vn(0, bh, 0))), 24)
										else
											aX.MoveToCFrame(_cf(bf + _vn(0, 2, 0)), 24)
										end
										aT.FireProximityPrompt(be)
										aT.FireTouchInterest(be, ba)
										return
									end
								end
							end
						end
						function a5.FetchOpenServers(a9)
							if not aJ then
								return {}
							end
							local a_ = a9 or "Asc"
							local ba = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								a_
							)
							local bc = aT.HttpRequest({ Url = ba, Method = "GET" })
							if not bc or type(bc.Body) ~= "string" then
								return {}
							end
							local ok, bd = _pc(aJ.JSONDecode, aJ, bc.Body)
							if not ok or type(bd) ~= "table" or type(bd.data) ~= "table" then
								return {}
							end
							local be = _tn(aP("HopMinPlayers", 0)) or 0
							local bf = _tn(aP("HopMaxPlayers", 24)) or 24
							local bh = aP("HopSkipVisited", _T) == _T
							local bi = {}
							for _, bj in _ip(bd.data) do
								local bk = _tn(bj.playing) or 0
								local bl = _tn(bj.maxPlayers) or 100
								if bj.id and bj.id ~= game.JobId and bk < bl then
									if bk >= be and bk <= bf then
										if not bh or not RT.VisitedServers[bj.id] then
											_tin(bi, bj)
										end
									end
								end
							end
							return bi
						end
						function a5.HopServer()
							local a9 = _ts(aP("HopTo", "Random"))
							local a_ = (a9 == "Smallest") and "Asc" or "Desc"
							local ba = a5.FetchOpenServers(a_)
							if #ba == 0 then
								if type(av.serverHop) == "function" then
									av.serverHop()
									return
								end
								aU.Notify("Server Hop", "No other server found, rejoining", 3, "Warning")
								if aI and aM then
									_pc(function()
										aI:TeleportToPlaceInstance(game.PlaceId, game.JobId, aM)
									end)
								end
								return
							end
							local bc = nil
							if a9 == "Smallest" or a9 == "Fullest" then
								bc = ba[1]
							elseif a9 == "Lowest Ping" then
								local bd = math.huge
								for _, be in _ip(ba) do
									local p = _tn(be.ping) or math.huge
									if p < bd then
										bd = p
										bc = be
									end
								end
								bc = bc or ba[1]
							else
								bc = ba[math.random(1, #ba)]
							end
							if bc and bc.id and aI and aM then
								RT.VisitedServers[bc.id] = _T
								aU.Notify(
									"Server Hop",
									_sf("Hopping to a server with %d players", _tn(bc.playing) or 0),
									3,
									"Info"
								)
								_pc(function()
									aI:TeleportToPlaceInstance(game.PlaceId, bc.id, aM)
								end)
							end
						end
					end
					local UI = {}
					aR.UI = UI
					do
						function UI.HasControl(a9)
							if not aw then
								return _F
							end
							if aw.Options and aw.Options[a9] ~= nil then
								return _T
							end
							if aw.Toggles and aw.Toggles[a9] ~= nil then
								return _T
							end
							return _F
						end
						function UI.HasButton(a9)
							if RT.CreatedButtons[a9] then
								return _T
							end
							if aw and type(aw.Buttons) == "table" then
								for _, a_ in _ip(aw.Buttons) do
									if type(a_) == "table" and a_.name == a9 then
										return _T
									end
								end
							end
							return _F
						end
						function UI.SafeAddToggle(a9, a_, ba)
							if not a9 or UI.HasControl(a_) then
								return nil
							end
							return a9:AddToggle(a_, ba)
						end
						function UI.SafeAddSlider(a9, a_, ba)
							if not a9 or UI.HasControl(a_) then
								return nil
							end
							return a9:AddSlider(a_, ba)
						end
						function UI.SafeAddDropdown(a9, a_, ba)
							if not a9 or UI.HasControl(a_) then
								return nil
							end
							return a9:AddDropdown(a_, ba)
						end
						function UI.SafeAddButton(a9, a_)
							if not a9 or type(a_) ~= "table" or UI.HasButton(a_.Text) then
								return nil
							end
							RT.CreatedButtons[a_.Text] = _T
							return a9:AddButton(a_)
						end
						function UI.BindExistingOption(a9, a_)
							if RT.HookedSignals[a9] then
								return
							end
							local ba = (aw and aw.Options and aw.Options[a9]) or (aw and aw.Toggles and aw.Toggles[a9])
							if type(ba) == "table" and type(ba.OnChanged) == "function" then
								RT.HookedSignals[a9] = _T
								_pc(function()
									ba:OnChanged(a_)
								end)
							end
						end
						function UI.GetOrCreateGroupbox(a9, a_, ba)
							if not a9 then
								return nil
							end
							if type(a9.Groupboxes) == "table" then
								for _, gb in _ip(a9.Groupboxes) do
									if type(gb) == "table" and gb.Name == a_ then
										return gb
									end
								end
							end
							return a9:AddGroupbox(a_, ba)
						end
						function UI.WireControls()
							UI.BindExistingOption("MobFarm", function(a9)
								az.MobFarm = a9 and _T or _F
								if not az.MobFarm and not aP("BossFarm", _F) and not aP("ChestFarm", _F) then
									RT.Lock = _F
									RT.Target = nil
									RT.LockCFrame = nil
									aX.CancelTween()
								end
							end)
							UI.BindExistingOption("MobNames", function(a9)
								az.MobNames = type(a9) == "table" and a9 or {}
							end)
							UI.BindExistingOption("FarmMode", function(a9)
								if type(a9) == "string" then
									az.FarmMode = a9
								end
							end)
							UI.BindExistingOption("MobDist", function(a9)
								az.MobDist = _tn(a9) or 4
							end)
							UI.BindExistingOption("AutoSkills", function(a9)
								az.AutoSkills = a9 and _T or _F
							end)
							UI.BindExistingOption("MobOrder", function(a9)
								if type(a9) == "string" then
									az.MobOrder = a9
								end
							end)
							UI.BindExistingOption("MobFactions", function(a9)
								az.MobFactions = type(a9) == "table" and a9 or {}
							end)
							UI.BindExistingOption("MobMinLevel", function(a9)
								az.MobMinLevel = _tn(a9) or 0
							end)
							UI.BindExistingOption("MobMaxLevel", function(a9)
								az.MobMaxLevel = _tn(a9) or 200
							end)
							UI.BindExistingOption("MobRange", function(a9)
								az.MobRange = _tn(a9) or 2000
							end)
							UI.BindExistingOption("WaitUnder", function(a9)
								az.WaitUnder = a9 and _T or _F
							end)
							UI.BindExistingOption("HealBelowPct", function(a9)
								az.HealBelowPct = _tn(a9) or 35
							end)
							if not aQ then
								return
							end
							local a9 = UI.GetOrCreateGroupbox(aQ, "Farm", "swords")
							local a_ = UI.GetOrCreateGroupbox(aQ, "Targets & Stealth", "crosshair")
							UI.SafeAddSlider(a9, "MobBelow", {
								Text = "Underground Depth",
								Description = "How far under mobs you sit in Below/Underground mode",
								Default = az.MobBelow,
								Min = 2,
								Max = 30,
								Decimals = 1,
								Suffix = " studs",
								Callback = function(v)
									az.MobBelow = _tn(v) or 8
								end,
							})
							UI.SafeAddSlider(a9, "MobOffX", {
								Text = "X Offset",
								Default = az.MobOffX,
								Min = -20,
								Max = 20,
								Decimals = 1,
								Callback = function(v)
									az.MobOffX = _tn(v) or 0
								end,
							})
							UI.SafeAddSlider(a9, "MobOffY", {
								Text = "Y Offset",
								Default = az.MobOffY,
								Min = -20,
								Max = 20,
								Decimals = 1,
								Callback = function(v)
									az.MobOffY = _tn(v) or 0
								end,
							})
							UI.SafeAddSlider(a9, "MobOffZ", {
								Text = "Z Offset",
								Default = az.MobOffZ,
								Min = -20,
								Max = 20,
								Decimals = 1,
								Callback = function(v)
									az.MobOffZ = _tn(v) or 0
								end,
							})
							UI.SafeAddToggle(a9, "TpTween", {
								Text = "Tween Travel",
								Description = "Glides at your tween speed instead of snapping far away",
								Default = az.TpTween,
								Callback = function(v)
									az.TpTween = v and _T or _F
								end,
							})
							UI.SafeAddSlider(a9, "TweenSpeed", {
								Text = "Tween Speed",
								Default = az.TweenSpeed,
								Min = 40,
								Max = 500,
								Decimals = 0,
								Suffix = " st/s",
								Callback = function(v)
									az.TweenSpeed = _tn(v) or 135
								end,
							})
							UI.SafeAddSlider(a9, "OrbitSpeed", {
								Text = "Orbit Speed",
								Default = az.OrbitSpeed,
								Min = 0,
								Max = 12,
								Decimals = 1,
								Callback = function(v)
									az.OrbitSpeed = _tn(v) or 0
								end,
							})
							UI.SafeAddToggle(a_, "VisitSpawns", {
								Text = "Visit Spawns",
								Description = "Waits at each spawn point in turn when dry",
								Default = az.VisitSpawns,
								Callback = function(v)
									az.VisitSpawns = v and _T or _F
								end,
							})
							UI.SafeAddSlider(a_, "WaitAtEach", {
								Text = "Wait At Each",
								Description = "How long at a spawn point",
								Default = az.WaitAtEach,
								Min = 0.5,
								Max = 15,
								Decimals = 1,
								Suffix = "s",
								Callback = function(v)
									az.WaitAtEach = _tn(v) or 2.0
								end,
							})
							UI.SafeAddSlider(a_, "WaitDepth", {
								Text = "Wait Depth",
								Description = "How far under you wait",
								Default = az.WaitDepth,
								Min = 4,
								Max = 35,
								Decimals = 1,
								Suffix = " studs",
								Callback = function(v)
									az.WaitDepth = _tn(v) or 10
								end,
							})
							UI.SafeAddToggle(a_, "HealInSky", {
								Text = "Heal In The Sky",
								Description = "Waits up high when low",
								Default = az.HealInSky,
								Callback = function(v)
									az.HealInSky = v and _T or _F
								end,
							})
							UI.SafeAddSlider(a_, "HealToPct", {
								Text = "Heal To %",
								Default = az.HealToPct,
								Min = 20,
								Max = 100,
								Decimals = 0,
								Suffix = "%",
								Callback = function(v)
									az.HealToPct = _tn(v) or 85
								end,
							})
							UI.SafeAddToggle(a_, "SkipWhileDowned", {
								Text = "Skip While Downed",
								Default = az.SkipWhileDowned,
								Callback = function(v)
									az.SkipWhileDowned = v and _T or _F
								end,
							})
							local ba = UI.GetOrCreateGroupbox(aQ, "Boss Farm", "skull")
							UI.SafeAddToggle(ba, "BossFarm", {
								Text = "Boss Farm",
								Description = "Fights the bosses you pick",
								Default = az.BossFarm,
								Callback = function(v)
									az.BossFarm = v and _T or _F
									if not az.BossFarm and not aP("MobFarm", _F) then
										RT.Lock = _F
										RT.Target = nil
										RT.LockCFrame = nil
										aX.CancelTween()
									end
								end,
							})
							UI.SafeAddDropdown(ba, "BossNames", {
								Text = "Bosses",
								Description = "The bosses (empty = all)",
								Values = aV.GetBossKinds(),
								Default = {},
								Multi = _T,
								Callback = function(v)
									az.BossNames = type(v) == "table" and v or {}
								end,
							})
							UI.SafeAddButton(ba, {
								Text = "Refresh Bosses",
								Description = "Lists the bosses around now",
								Func = function()
									aV.RefreshBossDropdown()
								end,
							})
							UI.SafeAddDropdown(ba, "BossPosition", {
								Text = "Boss Position",
								Values = { "Behind", "In Front", "Above", "Below", "Underground", "Hover", "Orbit" },
								Default = az.BossPosition,
								Callback = function(v)
									if type(v) == "string" then
										az.BossPosition = v
									end
								end,
							})
							UI.SafeAddSlider(ba, "BossBelow", {
								Text = "Boss Underground",
								Description = "How far under bosses you go",
								Default = az.BossBelow,
								Min = 2,
								Max = 35,
								Decimals = 1,
								Suffix = " studs",
								Callback = function(v)
									az.BossBelow = _tn(v) or 10
								end,
							})
							UI.SafeAddSlider(ba, "BossOffX", {
								Text = "Boss X Offset",
								Default = az.BossOffX,
								Min = -20,
								Max = 20,
								Decimals = 1,
								Callback = function(v)
									az.BossOffX = _tn(v) or 0
								end,
							})
							UI.SafeAddSlider(ba, "BossOffY", {
								Text = "Boss Y Offset",
								Default = az.BossOffY,
								Min = -20,
								Max = 20,
								Decimals = 1,
								Callback = function(v)
									az.BossOffY = _tn(v) or 0
								end,
							})
							UI.SafeAddSlider(ba, "BossOffZ", {
								Text = "Boss Z Offset",
								Default = az.BossOffZ,
								Min = -20,
								Max = 20,
								Decimals = 1,
								Callback = function(v)
									az.BossOffZ = _tn(v) or 0
								end,
							})
							UI.SafeAddToggle(ba, "BossHeal", {
								Text = "Boss Healing",
								Default = az.BossHeal,
								Callback = function(v)
									az.BossHeal = v and _T or _F
								end,
							})
							UI.SafeAddToggle(ba, "BossHop", {
								Text = "Hop For Bosses",
								Default = az.BossHop,
								Callback = function(v)
									az.BossHop = v and _T or _F
								end,
							})
							UI.SafeAddToggle(ba, "BossHopOnly", {
								Text = "Boss Hop Only On Kill",
								Description = "Skips servers with no boss of yours up unless killed",
								Default = az.BossHopOnly,
								Callback = function(v)
									az.BossHopOnly = v and _T or _F
								end,
							})
							UI.SafeAddToggle(ba, "BossHopKill", {
								Text = "Hop After A Kill",
								Description = "Leaves once your boss is dead",
								Default = az.BossHopKill,
								Callback = function(v)
									az.BossHopKill = v and _T or _F
								end,
							})
							UI.SafeAddSlider(ba, "BossHopWait", {
								Text = "Wait Before Hop",
								Description = "How long with no boss first",
								Default = az.BossHopWait,
								Min = 3,
								Max = 120,
								Decimals = 0,
								Suffix = "s",
								Callback = function(v)
									az.BossHopWait = _tn(v) or 20
								end,
							})
							UI.SafeAddSlider(ba, "BossKillWait", {
								Text = "Wait After Kill",
								Description = "Time to grab its loot first",
								Default = az.BossKillWait,
								Min = 0,
								Max = 30,
								Decimals = 1,
								Suffix = "s",
								Callback = function(v)
									az.BossKillWait = _tn(v) or 5
								end,
							})
							UI.SafeAddDropdown(ba, "HopTo", {
								Text = "Hop To",
								Description = "Picks where Server Hop lands",
								Values = { "Random", "Smallest", "Fullest", "Lowest Ping" },
								Default = az.HopTo,
								Callback = function(v)
									if type(v) == "string" then
										az.HopTo = v
									end
								end,
							})
							local bc = UI.GetOrCreateGroupbox(aQ, "Combat, Skills & Haki", "flame")
							UI.SafeAddSlider(bc, "FarmSwing", {
								Text = "Swing Delay",
								Description = "Seconds between your swings",
								Default = az.FarmSwing,
								Min = 0.05,
								Max = 1.5,
								Decimals = 2,
								Suffix = "s",
								Callback = function(v)
									az.FarmSwing = _tn(v) or 0.16
								end,
							})
							UI.SafeAddToggle(bc, "AutoWeapon", {
								Text = "Draw Weapon",
								Description = "Pulls your weapon out to fight",
								Default = az.AutoWeapon,
								Callback = function(v)
									az.AutoWeapon = v and _T or _F
								end,
							})
							UI.SafeAddToggle(bc, "SafeSwings", {
								Text = "Safe Swings",
								Description = "Swings nonstop, never into a hit",
								Default = az.SafeSwings,
								Callback = function(v)
									az.SafeSwings = v and _T or _F
								end,
							})
							UI.SafeAddToggle(bc, "SkipMidSwing", {
								Text = "Skip Mid Swing",
								Description = "Lets your swings finish first",
								Default = az.SkipMidSwing,
								Callback = function(v)
									az.SkipMidSwing = v and _T or _F
								end,
							})
							UI.SafeAddDropdown(bc, "SkillPicks", {
								Text = "Skills",
								Description = "Empty uses every skill you have",
								Values = { "Z", "X", "C", "V", "F", "E", "R" },
								Default = {},
								Multi = _T,
								Callback = function(v)
									az.SkillPicks = type(v) == "table" and v or {}
								end,
							})
							UI.SafeAddToggle(bc, "SkipMovesThatMiss", {
								Text = "Skip Moves That Miss",
								Default = az.SkipMovesThatMiss,
								Callback = function(v)
									az.SkipMovesThatMiss = v and _T or _F
								end,
							})
							UI.SafeAddToggle(bc, "AutoFruitMoves", {
								Text = "Auto Fruit Moves",
								Description = "Uses your fruit's moves in a fight",
								Default = az.AutoFruitMoves,
								Callback = function(v)
									az.AutoFruitMoves = v and _T or _F
								end,
							})
							UI.SafeAddDropdown(bc, "FruitMovePicks", {
								Text = "Fruit Moves",
								Description = "Empty uses every move",
								Values = { "Z", "X", "C", "V", "F" },
								Default = {},
								Multi = _T,
								Callback = function(v)
									az.FruitMovePicks = type(v) == "table" and v or {}
								end,
							})
							UI.SafeAddToggle(bc, "AutoBusoHaki", {
								Text = "Auto Armament Haki",
								Default = az.AutoBusoHaki,
								Callback = function(v)
									az.AutoBusoHaki = v and _T or _F
								end,
							})
							UI.SafeAddToggle(bc, "AutoKenHaki", {
								Text = "Auto Observation Haki",
								Default = az.AutoKenHaki,
								Callback = function(v)
									az.AutoKenHaki = v and _T or _F
								end,
							})
							UI.SafeAddToggle(bc, "AutoConqHaki", {
								Text = "Auto Conqueror Haki",
								Default = az.AutoConqHaki,
								Callback = function(v)
									az.AutoConqHaki = v and _T or _F
								end,
							})
							UI.SafeAddToggle(bc, "AutoAwakening", {
								Text = "Auto Awakening",
								Default = az.AutoAwakening,
								Callback = function(v)
									az.AutoAwakening = v and _T or _F
								end,
							})
							UI.SafeAddToggle(bc, "AutoEat", {
								Text = "Auto Eat",
								Description = "Eats cooked food when you're hungry",
								Default = az.AutoEat,
								Callback = function(v)
									az.AutoEat = v and _T or _F
								end,
							})
							UI.SafeAddSlider(bc, "EatBelowPct", {
								Text = "Eat Below %",
								Default = az.EatBelowPct,
								Min = 10,
								Max = 95,
								Decimals = 0,
								Suffix = "%",
								Callback = function(v)
									az.EatBelowPct = _tn(v) or 45
								end,
							})
							UI.SafeAddToggle(bc, "KillAuraEnabled", {
								Text = "Kill Aura",
								Description = "Swings at whatever's next to you",
								Default = az.KillAuraEnabled,
								Callback = function(v)
									az.KillAuraEnabled = v and _T or _F
								end,
							})
							UI.SafeAddToggle(bc, "HitPlayers", {
								Text = "Hit Players",
								Description = "Swings at players too",
								Default = az.HitPlayers,
								Callback = function(v)
									az.HitPlayers = v and _T or _F
								end,
							})
							UI.SafeAddToggle(bc, "InstaKillEnabled", {
								Text = "Insta Kill",
								Description = "Kills mobs you own in range",
								Default = az.InstaKillEnabled,
								Callback = function(v)
									az.InstaKillEnabled = v and _T or _F
								end,
							})
							UI.SafeAddSlider(bc, "IKRange", {
								Text = "Insta Kill Range",
								Description = "Kills them under this",
								Default = az.IKRange,
								Min = 5,
								Max = 100,
								Decimals = 0,
								Suffix = " studs",
								Callback = function(v)
									az.IKRange = _tn(v) or 25
								end,
							})
							local bd = UI.GetOrCreateGroupbox(aQ, "Mob Control", "magnet")
							UI.SafeAddToggle(bd, "FreezeMobs", {
								Text = "Freeze Mobs",
								Description = "Holds mobs in place",
								Default = az.FreezeMobs,
								Callback = function(v)
									az.FreezeMobs = v and _T or _F
									if not az.FreezeMobs then
										a4.RestoreAllFrozenMobs()
									end
								end,
							})
							UI.SafeAddSlider(bd, "FreezeRange", {
								Text = "Freeze Range",
								Default = az.FreezeRange,
								Min = 10,
								Max = 250,
								Decimals = 0,
								Suffix = " studs",
								Callback = function(v)
									az.FreezeRange = _tn(v) or 80
								end,
							})
							UI.SafeAddSlider(bd, "FreezeThreshold", {
								Text = "Freeze Below HP %",
								Description = "Freezes them under this",
								Default = az.FreezeThreshold,
								Min = 5,
								Max = 100,
								Decimals = 0,
								Suffix = "%",
								Callback = function(v)
									az.FreezeThreshold = _tn(v) or 100
								end,
							})
							UI.SafeAddToggle(bd, "BringMobs", {
								Text = "Bring to me",
								Description = "Pulls matching nearby mobs together",
								Default = az.BringMobs,
								Callback = function(v)
									az.BringMobs = v and _T or _F
								end,
							})
							UI.SafeAddSlider(bd, "BringRange", {
								Text = "Bring Range",
								Default = az.BringRange,
								Min = 15,
								Max = 350,
								Decimals = 0,
								Suffix = " studs",
								Callback = function(v)
									az.BringRange = _tn(v) or 120
								end,
							})
							UI.SafeAddSlider(bd, "BringOffset", {
								Text = "Bring Offset",
								Default = az.BringOffset,
								Min = 1,
								Max = 15,
								Decimals = 1,
								Suffix = " studs",
								Callback = function(v)
									az.BringOffset = _tn(v) or 5
								end,
							})
							local be = UI.GetOrCreateGroupbox(aQ, "Chests, Fruits & Drops", "gem")
							UI.SafeAddToggle(be, "ChestFarm", {
								Text = "Chest Farm",
								Description = "Opens and loots every chest",
								Default = az.ChestFarm,
								Callback = function(v)
									az.ChestFarm = v and _T or _F
									if not az.ChestFarm and not aP("MobFarm", _F) and not aP("BossFarm", _F) then
										RT.LockCFrame = nil
										aX.CancelTween()
									end
								end,
							})
							UI.SafeAddDropdown(be, "ChestPick", {
								Text = "Chests Here",
								Values = a5.GetChestKinds(),
								Default = {},
								Multi = _T,
								Callback = function(v)
									az.ChestPick = type(v) == "table" and v or {}
								end,
							})
							UI.SafeAddButton(be, {
								Text = "Refresh Chests",
								Description = "Lists the chests again",
								Func = function()
									a5.RefreshChestDropdown()
								end,
							})
							UI.SafeAddToggle(be, "ChestBoss", {
								Text = "Boss Chests",
								Description = "Takes the boss chests too",
								Default = az.ChestBoss,
								Callback = function(v)
									az.ChestBoss = v and _T or _F
								end,
							})
							UI.SafeAddToggle(be, "ChestFruit", {
								Text = "Fruit Chest",
								Default = az.ChestFruit,
								Callback = function(v)
									az.ChestFruit = v and _T or _F
								end,
							})
							UI.SafeAddSlider(be, "ChestDepth", {
								Text = "Chest Underground",
								Description = "How far under the chest",
								Default = az.ChestDepth,
								Min = 2,
								Max = 25,
								Decimals = 1,
								Suffix = " studs",
								Callback = function(v)
									az.ChestDepth = _tn(v) or 8
								end,
							})
							UI.SafeAddSlider(be, "ChestWait", {
								Text = "Loot Delay",
								Description = "Wait before taking it all",
								Default = az.ChestWait,
								Min = 0,
								Max = 3,
								Decimals = 2,
								Suffix = "s",
								Callback = function(v)
									az.ChestWait = _tn(v) or 0.35
								end,
							})
							UI.SafeAddSlider(be, "ChestDwell", {
								Text = "Wait At Each",
								Default = az.ChestDwell,
								Min = 0,
								Max = 5,
								Decimals = 2,
								Suffix = "s",
								Callback = function(v)
									az.ChestDwell = _tn(v) or 0.5
								end,
							})
							UI.SafeAddDropdown(be, "ChestItemTypes", {
								Text = "Item Type",
								Description = "Only chests holding one of these",
								Values = a8,
								Default = {},
								Multi = _T,
								Callback = function(v)
									az.ChestItemTypes = type(v) == "table" and v or {}
								end,
							})
							UI.SafeAddDropdown(be, "ChestItemRarities", {
								Text = "Item Rarity",
								Values = a7,
								Default = {},
								Multi = _T,
								Callback = function(v)
									az.ChestItemRarities = type(v) == "table" and v or {}
								end,
							})
							UI.SafeAddToggle(be, "ChestHop", {
								Text = "Hop After Chests",
								Default = az.ChestHop,
								Callback = function(v)
									az.ChestHop = v and _T or _F
								end,
							})
							UI.SafeAddSlider(be, "ChestHopEmpty", {
								Text = "Hop Empty Rounds",
								Description = "Rounds with no chest before a hop",
								Default = az.ChestHopEmpty,
								Min = 1,
								Max = 20,
								Decimals = 0,
								Callback = function(v)
									az.ChestHopEmpty = _tn(v) or 3
								end,
							})
							UI.SafeAddToggle(be, "FruitAlert", {
								Text = "Fruit Alert",
								Description = "Tells you when a fruit shows up",
								Default = az.FruitAlert,
								Callback = function(v)
									az.FruitAlert = v and _T or _F
								end,
							})
							UI.SafeAddToggle(be, "FruitTake", {
								Text = "Go To Fruit",
								Description = "Goes to a fruit and takes it",
								Default = az.FruitTake,
								Callback = function(v)
									az.FruitTake = v and _T or _F
								end,
							})
							UI.SafeAddToggle(be, "AutoStoreFruit", {
								Text = "Auto Store Fruit",
								Description = "Trades your fruit for the stored one",
								Default = az.AutoStoreFruit,
								Callback = function(v)
									az.AutoStoreFruit = v and _T or _F
								end,
							})
							UI.SafeAddToggle(be, "DealerAlert", {
								Text = "Dealer Alert",
								Description = "Tells you when the dealer lands",
								Default = az.DealerAlert,
								Callback = function(v)
									az.DealerAlert = v and _T or _F
								end,
							})
							UI.SafeAddDropdown(be, "DealerWant", {
								Text = "Wanted Fruits",
								Description = "The fruits you're after",
								Values = {
									"Gomu",
									"Mera",
									"Hie",
									"Pika",
									"Goro",
									"Magu",
									"Suna",
									"Zushi",
									"Gura",
									"Yami",
									"Ope",
									"Mochi",
									"Tori",
								},
								Default = {},
								Multi = _T,
								Callback = function(v)
									az.DealerWant = type(v) == "table" and v or {}
								end,
							})
							UI.SafeAddToggle(be, "DealerBuy", {
								Text = "Auto Buy Fruit",
								Description = "Buys a wanted fruit when he has it",
								Default = az.DealerBuy,
								Callback = function(v)
									az.DealerBuy = v and _T or _F
								end,
							})
							UI.SafeAddButton(be, {
								Text = "Go To Dealer",
								Description = "Takes you to him",
								Func = function()
									a5.GoToDealer()
								end,
							})
							UI.SafeAddToggle(be, "AutoLootDrops", {
								Text = "Auto Loot Drops",
								Default = az.AutoLootDrops,
								Callback = function(v)
									az.AutoLootDrops = v and _T or _F
								end,
							})
							UI.SafeAddToggle(be, "LootUnderground", {
								Text = "Loot From Underground",
								Default = az.LootUnderground,
								Callback = function(v)
									az.LootUnderground = v and _T or _F
								end,
							})
						end
					end
					do
						UI.WireControls()
						aX.LoadSpots()
						if aM and aM.CharacterAdded and not RT.BoundCharConn then
							RT.BoundCharConn = aM.CharacterAdded:Connect(function()
								RT.ClientProfileCache.char = nil
								RT.ClientProfileCache.profile = nil
								RT.Lock = _F
								RT.Target = nil
								RT.LockCFrame = nil
								RT.HealingSky = _F
								aX.CancelTween()
							end)
							_tin(S.TempConnections, RT.BoundCharConn)
						end
						_tin(S.StepHooks, {
							name = "FourBlues_HoverLock",
							fn = function()
								if S.Unloaded or (aw and aw.Unloaded) then
									return
								end
								a4.StepHoverLock()
							end,
						})
						_tin(S.StepHooks, {
							name = "FourBlues_MobCombatStep",
							fn = function(dt)
								if S.Unloaded or (aw and aw.Unloaded) then
									return
								end
								a4.StepMobFreeze()
								aY.StepKillAuraAndInstaKill()
								aY.MaintainHakiAndAwakening()
								aY.MaintainAutoEat()
								if not a4.StepBossFarmFSM(dt) then
									a4.StepMobFarmFSM(dt)
								end
							end,
						})
						_tin(S.StepHooks, {
							name = "FourBlues_LootAndTelemetry",
							fn = function()
								if S.Unloaded or (aw and aw.Unloaded) then
									return
								end
								a5.StepFruitAutomation()
								a5.StepDealerAutomation()
								a5.StepDropCollector()
								local a9 = os.clock()
								if (a9 - RT.LastStatusSyncAt) >= 2.0 then
									RT.LastStatusSyncAt = a9
									if aw and type(aw.SetStatus) == "function" then
										if aP("MobFarm", _F) or aP("BossFarm", _F) then
											_pc(function()
												aw:SetStatus("Mob Farm: " .. _ts(RT.StatusText))
											end)
										end
									end
								end
							end,
						})
						RT.WorkerActive.Spots = _T
						RT.Workers.Spots = _tks(function()
							while RT.WorkerActive.Spots and not S.Unloaded and not (aw and aw.Unloaded) do
								aO("SpotsRecorder", function()
									aX.RecordVisibleMobSpots()
									if (os.clock() - RT.LastSpotsSaveAt) >= 3.0 then
										aX.SaveSpotsIfDirty()
									end
								end)
								_tkw(3.0)
							end
						end)
						RT.WorkerActive.Chest = _T
						RT.Workers.Chest = _tks(function()
							while RT.WorkerActive.Chest and not S.Unloaded and not (aw and aw.Unloaded) do
								if aP("ChestFarm", _F) and aV.IsPlayerAlive() then
									aO("ChestFarm", function()
										local a9 = a5.SelectNextChest()
										if a9 then
											RT.ChestEmptyRounds = 0
											local a_ = aU.ResolvePosition(a9)
											if a_ then
												local ba = _tn(aP("ChestDepth", 8)) or 8
												local bc = aV.ClampDryPosition(a_ - _vn(0, ba, 0))
												local bd = _CF.lookAt(bc, a_)
												RT.LockCFrame = bd
												RT.StatusText = "Looting " .. a5.GetChestName(a9)
												aX.MoveToCFrame(bd, 24)
												local be = aV.GetRoot()
												if be and (be.Position - bd.Position).Magnitude <= 20 then
													a5.InteractWithChest(a9)
													RT.ChestCompletedRounds = RT.ChestCompletedRounds + 1
												end
											end
										else
											RT.ChestEmptyRounds = RT.ChestEmptyRounds + 1
											if aP("ChestHop", _F) then
												local a_ = _tn(aP("ChestHopEmpty", 3)) or 3
												if RT.ChestEmptyRounds >= a_ then
													RT.ChestEmptyRounds = 0
													a5.HopServer()
												end
											end
										end
									end)
									_tkw(0.25)
								else
									_tkw(0.5)
								end
							end
						end)
						_tin(S.UnloadHooks, function()
							RT.WorkerActive.Spots = _F
							RT.WorkerActive.Chest = _F
							for _, a9 in _ip({
								"MobFarm",
								"BossFarm",
								"ChestFarm",
								"AutoSkills",
								"AutoFruitMoves",
								"AutoEat",
								"KillAuraEnabled",
								"InstaKillEnabled",
								"AutoBusoHaki",
								"AutoKenHaki",
								"AutoConqHaki",
								"AutoAwakening",
								"FreezeMobs",
								"BringMobs",
								"FruitAlert",
								"FruitTake",
								"AutoStoreFruit",
								"DealerAlert",
								"DealerBuy",
								"AutoLootDrops",
							}) do
								az[a9] = _F
							end
							RT.Lock = _F
							RT.Target = nil
							RT.LockCFrame = nil
							RT.HealingSky = _F
							aX.CancelTween()
							a4.RestoreAllFrozenMobs()
							aX.SaveSpotsIfDirty()
							if RT.BoundCharConn and RT.BoundCharConn.Disconnect then
								_pc(function()
									RT.BoundCharConn:Disconnect()
								end)
								RT.BoundCharConn = nil
							end
							local a9 = aV.GetRoot()
							if a9 then
								_pc(function()
									a9.AssemblyLinearVelocity = _V3.zero
									a9.AssemblyAngularVelocity = _V3.zero
								end)
							end
							for k, th in _pr(RT.Workers) do
								if th and type(task) == "table" and type(task.cancel) == "function" then
									_pc(task.cancel, th)
								end
								RT.Workers[k] = nil
							end
						end)
					end
				end
			end)()
			if type(au) == "function" then
				au(at)
			end
		end
		do
			local au = (function()
				return function(av)
					if type(av) ~= "table" then
						return
					end
					local aw = av.Library
					local ax = av.Window
					local ay = av.Tabs or {}
					local S = av.S or { StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, Unloaded = _F }
					local az = av.State or {}
					local aA = av.Connections or {}
					local aB = av.SavedOriginals or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					local function aC(aD)
						if av[aD] ~= nil then
							return av[aD]
						end
						if type(av.Services) == "table" and av.Services[aD] ~= nil then
							return av.Services[aD]
						end
						local ok, aE = _pc(function()
							return game:GetService(aD)
						end)
						if ok then
							return aE
						end
						return nil
					end
					local aD = aC("Players")
					local aE = aC("ReplicatedStorage")
					local aF = aC("RunService")
					local aG = aC("TweenService")
					local aH = aC("UserInputService")
					local aI = aC("ProximityPromptService")
					local aJ = aC("TeleportService")
					local aK = aC("HttpService")
					local aL = aC("VirtualUser")
					local aM = aC("VirtualInputManager")
					local aN = aC("GuiService")
					local aO = workspace
					local aP = av.LocalPlayer or (aD and aD.LocalPlayer)
					local aQ = av.safeCall
						or function(aR, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, aS = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:Four_Blues:Mod03] " .. _ts(aR) .. ": " .. _ts(aS))
							end
							return ok, aS
						end
					local aR = av.getFlag
						or function(aS, aT)
							if type(az) == "table" and az[aS] ~= nil then
								return az[aS]
							end
							local aU = aw and aw.Flags
							if type(aU) == "table" and aU[aS] ~= nil then
								return aU[aS]
							end
							local aV = aw and aw.Options and aw.Options[aS]
							if type(aV) == "table" and aV.Value ~= nil then
								return aV.Value
							end
							local aW = aw and aw.Toggles and aw.Toggles[aS]
							if type(aW) == "table" and aW.Value ~= nil then
								return aW.Value
							end
							return aT
						end
					local aS = av.getCharacter or function()
						return aP and aP.Character
					end
					local aT = av.getRoot
						or function(aU)
							local aV = aU or aS()
							if not aV then
								return nil
							end
							return aV:FindFirstChild("HumanoidRootPart") or aV.PrimaryPart
						end
					local aU = av.getHumanoid
						or function(aV)
							local aW = aV or aS()
							if not aW then
								return nil
							end
							return aW:FindFirstChildOfClass("Humanoid")
						end
					local function aV(aW)
						if type(_G) == "table" then
							local aX = _rg(_G, aW)
							if aX ~= nil then
								return aX
							end
							local aY = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(aY) == "function" then
								local ok, aZ = _pc(aY)
								if ok and type(aZ) == "table" then
									local a0 = _rg(aZ, aW)
									if a0 ~= nil then
										return a0
									end
								end
							end
						end
						return nil
					end
					local function aW(aX, aY, aZ, a0)
						if aw and type(aw.Notify) == "function" then
							_pc(
								aw.Notify,
								aw,
								{ Title = _ts(aX or "Katalyst"), Description = _ts(aY or ""), Time = _tn(aZ) or 3, Type = a0 }
							)
						end
					end
					local function aX(aY)
						if not aw then
							return _T
						end
						if aw.Options and aw.Options[aY] ~= nil then
							return _T
						end
						if aw.Toggles and aw.Toggles[aY] ~= nil then
							return _T
						end
						return _F
					end
					local function aY(aZ, a0, a1)
						if not aZ or type(aZ.AddToggle) ~= "function" then
							return nil
						end
						if
							aw
							and aw.Options
							and aw.Options[a0] == nil
							and (not aw.Toggles or aw.Toggles[a0] == nil)
						then
							return aZ:AddToggle(a0, a1)
						end
						return nil
					end
					local function aZ(a0, a1, a2)
						if not a0 or type(a0.AddSlider) ~= "function" then
							return nil
						end
						if
							aw
							and aw.Options
							and aw.Options[a1] == nil
							and (not aw.Toggles or aw.Toggles[a1] == nil)
						then
							return a0:AddSlider(a1, a2)
						end
						return nil
					end
					local function a0(a1, a2, a3)
						if not a1 or type(a1.AddDropdown) ~= "function" then
							return nil
						end
						if
							aw
							and aw.Options
							and aw.Options[a2] == nil
							and (not aw.Toggles or aw.Toggles[a2] == nil)
						then
							return a1:AddDropdown(a2, a3)
						end
						return nil
					end
					local function a1(a2, a3, a4)
						if not a2 or type(a2.AddInput) ~= "function" then
							return nil
						end
						if
							aw
							and aw.Options
							and aw.Options[a3] == nil
							and (not aw.Toggles or aw.Toggles[a3] == nil)
						then
							return a2:AddInput(a3, a4)
						end
						return nil
					end
					av.QuestMoveExt = av.QuestMoveExt or {}
					local a2 = av.QuestMoveExt
					a2.Version = "1.0.0"
					a2._ModConns = a2._ModConns or {}
					a2._ButtonsAdded = a2._ButtonsAdded or {}
					local a3 = {
						QuestStory = _F,
						QuestAccept = _T,
						QuestClaim = _T,
						QuestKinds = {},
						QuestChoice = "Accept / Continue",
						AutoQuestInterval = 0.45,
						FishCast = _T,
						FishReel = _T,
						FishBait = "None",
						FishBuy = _F,
						FishBuyKinds = { "Common Bait" },
						FishBuyCount = 25,
						FishRelease = _F,
						FishReach = 12,
						FishQMax = 100,
						OxygenGuard = _F,
						AutoStats = _F,
						SetStat = "Strength",
						StatKeep = 0,
						TpTween = _F,
						TpTweenSpeed = 135,
						AreaTp = "",
						NpcRegion = "All",
						NpcName = "",
						TpTargetPlayer = "",
						PlaceIdTarget = "17288077662 (Primary Four Blues)",
						HopTo = "Smallest",
						HopMinPlayers = 0,
						HopMaxPlayers = 24,
						HopMaxLevel = 200,
						HopSkipVisited = _T,
						HopTimer = _F,
						HopTimerMinutes = 30,
						InfiniteJumpHeight = 50,
						JumpFix = _F,
						BunnyHop = _F,
						NoSlow = _F,
						WaterWalk = _F,
						BoatSpeed = _F,
						BoatSpeedMultiplier = 2.0,
						ClickTP = _F,
						AntiRagdoll = _F,
						AntiKnockback = _F,
						CharSpin = _F,
						CharInvisible = _F,
						CharScale = 1.0,
						BigHead = _F,
						AutoRetreat = _F,
						RetreatHP = 30,
						TPOnDeath = _F,
						AttachSelected = _F,
						AttachTargetPlayer = "",
						AttachDist = 3,
						AttachHeight = 0,
						FlingPlayer = _F,
						FlingTarget = "",
						AntiFling = _F,
					}
					for k, v in _pr(a3) do
						if az[k] == nil then
							az[k] = v
						end
					end
					a2.PlaceIds = {
						{ id = 17288077662, label = "17288077662 (Primary Four Blues)" },
						{ id = 18602137041, label = "18602137041 (East Blue / Sea 1)" },
						{ id = 18627914929, label = "18627914929 (North / West / South Sea)" },
						{ id = 76400760272764, label = "76400760272764 (Dungeon / Raid Instance)" },
						{ id = 76482785716821, label = "76482785716821 (Event / Boss Arena)" },
						{ id = 83067163157794, label = "83067163157794 (Trade / Hub Server)" },
						{ id = 108528724189792, label = "108528724189792 (Sea Zone A)" },
						{ id = 125192754205086, label = "125192754205086 (Sea Zone B)" },
						{ id = 128612234074064, label = "128612234074064 (Sea Zone C)" },
						{ id = 137251664038570, label = "137251664038570 (Sea Zone D)" },
					}
					a2.State = a2.State
						or {
							QuestFSM = {
								phase = "IDLE",
								status = "Idle",
								activeQuest = nil,
								activeQuestTarget = nil,
								activeQuestMob = nil,
								activeQuestNPC = nil,
								lastStepAt = 0,
								lastAcceptAt = 0,
								lastClaimAt = 0,
								lastDialogueAt = 0,
								completedCount = 0,
								errorCount = 0,
							},
							DispatchFSM = { phase = "IDLE", status = "Idle", lastStepAt = 0, completedCount = 0 },
							FishFSM = {
								phase = "IDLE",
								status = "Idle",
								lastCastAt = 0,
								lastReelAt = 0,
								lastRestockAt = 0,
								catches = 0,
								savedSpot = nil,
							},
							StatFSM = { lastSpendAt = 0, spentCount = 0 },
							TravelFSM = {
								moving = _F,
								cancelRequested = _F,
								activeTweenConn = nil,
								activeTweenObj = nil,
								lastTargetName = "",
							},
							MoveFSM = {
								waterPad = nil,
								lastBoatSeat = nil,
								origBoatSpeed = nil,
								origBoatTorque = nil,
								origCanCollide = {},
								noclipRestored = _T,
								lastDeathCF = nil,
								retreatCF = nil,
								retreatedAt = 0,
								spinPhase = 0,
								hopVisited = {},
								hopTimerStarted = os.clock(),
								lastAntiFlingReset = 0,
							},
							Caches = {
								areas = {},
								areaMap = {},
								npcs = {},
								npcList = {},
								npcRegions = {
									"All",
									"Quest NPCs",
									"Trainers",
									"Fruit Dealer",
									"Inns & Travel",
									"Fisherman",
									"Shops",
								},
								quests = {},
								players = {},
								modules = {
									ClientData = nil,
									Water = nil,
									QuestContents = nil,
									ClientProfile = nil,
									ClientChar = nil,
								},
							},
						}
					local function a4(a5)
						if a5 then
							_tin(a2._ModConns, a5)
							_tin(S.TempConnections, a5)
						end
						return a5
					end
					do
						local a5 = a2.State.Caches
						local function a6(a7)
							if not aE then
								return nil
							end
							local a8 = aE
							local a9 = a7:split(".")
							for i, a_ in _ip(a9) do
								if i == 1 and a_ == "ReplicatedStorage" then
									a8 = aE
								else
									a8 = a8 and a8:FindFirstChild(a_)
								end
								if not a8 then
									return nil
								end
							end
							if not a8:IsA("ModuleScript") then
								return nil
							end
							local ok, a_ = _pc(require, a8)
							if ok and a_ ~= nil then
								return a_
							end
							return nil
						end
						function a2.GetClientData(a7)
							if not a7 and a5.modules.ClientData ~= nil then
								return a5.modules.ClientData
							end
							local a8 = a6("ReplicatedStorage.Modules.Client.ClientData")
							if a8 then
								a5.modules.ClientData = a8
							end
							return a8
						end
						function a2.GetWaterModule(a7)
							if not a7 and a5.modules.Water ~= nil then
								return a5.modules.Water
							end
							local a8 = a6("ReplicatedStorage.Modules.Shared.Water")
							if a8 then
								a5.modules.Water = a8
							end
							return a8
						end
						function a2.GetQuestContents(a7)
							if not a7 and a5.modules.QuestContents ~= nil then
								return a5.modules.QuestContents
							end
							local a8 = a6("ReplicatedStorage.Modules.QuestContents")
							if not a8 then
								a8 = a6("ReplicatedStorage.Modules.Shared.QuestContents")
							end
							if a8 then
								a5.modules.QuestContents = a8
							end
							return a8
						end
						function a2.GetClientProfile()
							local a7 = aS()
							if not a7 then
								a5.modules.ClientChar = nil
								a5.modules.ClientProfile = nil
								return nil
							end
							if a5.modules.ClientChar == a7 and type(a5.modules.ClientProfile) == "table" then
								return a5.modules.ClientProfile
							end
							local a8 = a7:FindFirstChild("MainClient")
							if a8 and a7:GetAttribute("ClientState") then
								local a9 = a8:FindFirstChild("ClientProfile")
								if a9 and a9:IsA("ModuleScript") then
									local ok, a_ = _pc(require, a9)
									if ok and type(a_) == "table" then
										a5.modules.ClientChar = a7
										a5.modules.ClientProfile = a_
										return a_
									end
								end
							end
							return nil
						end
						function a2.TriggerClientState(a7, ...)
							local a8 = a2.GetClientProfile()
							if type(a8) == "table" and type(a8.TriggerState) == "function" then
								return aQ("TriggerState:" .. _ts(a7), a8.TriggerState, a8, a7, ...)
							end
							return _F, "ClientProfile unavailable"
						end
						function a2.GetSeaLevel()
							local a7 = a2.GetWaterModule()
							if type(a7) == "table" then
								if type(a7.GetSeaLevel) == "function" then
									local ok, y = _pc(a7.GetSeaLevel)
									if ok and type(y) == "number" then
										return y
									end
								elseif type(a7.GetWaterLevel) == "function" then
									local ok, y = _pc(a7.GetWaterLevel)
									if ok and type(y) == "number" then
										return y
									end
								elseif type(a7.SeaLevel) == "number" then
									return a7.SeaLevel
								elseif type(a7.Level) == "number" then
									return a7.Level
								end
							end
							if aO then
								local a8 = aO:FindFirstChild("Water")
									or aO:FindFirstChild("Sea")
									or aO:FindFirstChild("Ocean")
								if a8 then
									if a8:IsA("BasePart") then
										return a8.Position.Y + a8.Size.Y * 0.5
									elseif a8:IsA("Model") then
										local cf, sz = a8:GetBoundingBox()
										return cf.Position.Y + sz.Y * 0.5
									end
								end
								local a9 = aO:GetAttribute("SeaLevel")
								if type(a9) == "number" then
									return a9
								end
							end
							return 0
						end
						function a2.DryPosition(a7)
							if _tf(a7) ~= "Vector3" then
								return _V3.zero
							end
							local a8 = a2.GetSeaLevel()
							return _vn(a7.X, _mx(a7.Y, a8 + 3.5), a7.Z)
						end
						local a7 = _RP.new()
						a7.FilterType = Enum.RaycastFilterType.Exclude
						function a2.GroundAt(a8, a9)
							if _tf(a8) ~= "Vector3" or not aO then
								return a8
							end
							local a_ = {}
							local ba = aS()
							if ba then
								_tin(a_, ba)
							end
							local fx = aO:FindFirstChild("Effects")
							if fx then
								_tin(a_, fx)
							end
							local bc = a2.State.MoveFSM.waterPad
							if bc then
								_tin(a_, bc)
							end
							a7.FilterDescendantsInstances = a_
							local bd = aO:Raycast(a8 + _vn(0, 12, 0), _vn(0, -(_tn(a9) or 400), 0), a7)
							if bd then
								return bd.Position + _vn(0, 3, 0)
							end
							return nil
						end
						function a2.GetInstancePath(a8, a9)
							if _tf(a8) ~= "Instance" then
								return ""
							end
							local a_ = a9 or game
							local ba = {}
							local bc = a8
							while bc and bc ~= a_ do
								_tin(ba, 1, bc.Name)
								bc = bc.Parent
							end
							return _tcc(ba, ".")
						end
						function a2.ReadStat(a8)
							if type(a8) ~= "string" then
								return nil
							end
							local a9 = a2.GetClientData()
							if type(a9) == "table" then
								if type(a9.Get) == "function" then
									local ok, v = _pc(a9.Get, a8)
									if ok and v ~= nil then
										return v
									end
									local a_, v2 = _pc(a9.Get, a9, a8)
									if a_ and v2 ~= nil then
										return v2
									end
								end
								if a9[a8] ~= nil then
									return a9[a8]
								end
								if type(a9.Stats) == "table" and a9.Stats[a8] ~= nil then
									return a9.Stats[a8]
								end
								if type(a9.Data) == "table" and a9.Data[a8] ~= nil then
									return a9.Data[a8]
								end
							end
							if aP then
								local a_ = aP:GetAttribute(a8)
								if a_ ~= nil then
									return a_
								end
								for _, ba in _ip({ "leaderstats", "Data", "Stats", "PlayerData", "Values" }) do
									local bc = aP:FindFirstChild(ba)
									if bc then
										local bd = bc:FindFirstChild(a8)
										if bd and bd:IsA("ValueBase") then
											return bd.Value
										end
									end
								end
							end
							local a_ = aS()
							if a_ then
								local ba = a_:GetAttribute(a8)
								if ba ~= nil then
									return ba
								end
							end
							return nil
						end
						function a2.GetPlayerLevel()
							for _, a8 in _ip({ "Level", "Lvl", "PlayerLevel", "CurrentLevel" }) do
								local v = _tn(a2.ReadStat(a8))
								if v and v > 0 then
									return v
								end
							end
							return 1
						end
						function a2.GetUnspentStatPoints()
							for _, a8 in _ip({ "StatPoints", "Points", "SkillPoints", "AttributePoints", "AvailablePoints" }) do
								local v = _tn(a2.ReadStat(a8))
								if v ~= nil then
									return v
								end
							end
							return 0
						end
						function a2.IsFightableMob(a8)
							if _tf(a8) ~= "Instance" or not a8:IsA("Model") then
								return _F
							end
							if aD and aD:GetPlayerFromCharacter(a8) then
								return _F
							end
							local a9 = a8:FindFirstChildOfClass("Humanoid")
							local a_ = a8:FindFirstChild("HumanoidRootPart")
							if not a9 or not a_ then
								return _F
							end
							if a9.Health <= 0 and not a8:GetAttribute("Downed") then
								return _F
							end
							if a8:GetAttribute("SceneIFrames") or a8:GetAttribute("CutsceneLocked") then
								return _F
							end
							local ba = a8:GetAttribute("Owner") or a8:GetAttribute("OwnerId")
							if ba and aP and ba ~= aP.UserId then
								return _F
							end
							local bc = a8:GetAttribute("Faction")
							if bc ~= nil and bc == "Civilian" then
								return _F
							end
							return _T
						end
						function a2.IsPlayerNPC(a8)
							if _tf(a8) ~= "Instance" or not a8:IsA("Model") then
								return _F
							end
							if aD and aD:GetPlayerFromCharacter(a8) then
								return _F
							end
							if not a8:FindFirstChild("HumanoidRootPart") and not a8.PrimaryPart then
								return _F
							end
							if
								a8:GetAttribute("NPCType") == "PlayerNPC"
								or a8:GetAttribute("Kind") == "PlayerNPC"
								or a8:GetAttribute("Type") == "PlayerNPC"
							then
								return _T
							end
							if a8:GetAttribute("npcId") ~= nil or a8:GetAttribute("NpcId") ~= nil then
								return _T
							end
							if
								a8:FindFirstChildWhichIsA("ProximityPrompt", _T)
								or a8:FindFirstChildWhichIsA("ClickDetector", _T)
							then
								return _T
							end
							return _F
						end
						local function a8(a9)
							if _tf(a9) ~= "Instance" then
								return nil
							end
							if a9:IsA("BasePart") then
								return a9.CFrame
							elseif a9:IsA("Model") then
								local a_ = a9:FindFirstChild("HumanoidRootPart")
									or a9:FindFirstChild("Head")
									or a9.PrimaryPart
								if a_ and a_:IsA("BasePart") then
									return a_.CFrame
								end
								local ok, cf = _pc(a9.GetPivot, a9)
								if ok and _tf(cf) == "CFrame" then
									return cf
								end
							end
							return nil
						end
						local function a9(a_, ba)
							local bc = a_.Name:lower()
							local bd = _ts(ba or ""):lower()
							if bc:find("dealer", 1, _T) or bc:find("fruit", 1, _T) then
								return "Fruit Dealer"
							elseif bc:find("fish", 1, _T) or bc:find("angler", 1, _T) then
								return "Fisherman"
							elseif
								bc:find("trainer", 1, _T)
								or bc:find("haki", 1, _T)
								or bc:find("style", 1, _T)
								or bd:find("trainer", 1, _T)
							then
								return "Trainers"
							elseif
								bc:find("inn", 1, _T)
								or bc:find("travel", 1, _T)
								or bc:find("dock", 1, _T)
								or bc:find("shipwright", 1, _T)
								or bd:find("travel", 1, _T)
							then
								return "Inns & Travel"
							elseif
								bc:find("shop", 1, _T)
								or bc:find("smith", 1, _T)
								or bc:find("merchant", 1, _T)
								or bd:find("shop", 1, _T)
							then
								return "Shops"
							elseif
								bc:find("quest", 1, _T)
								or bd:find("quest", 1, _T)
								or a_:GetAttribute("Quest") ~= nil
							then
								return "Quest NPCs"
							end
							return "Quest NPCs"
						end
						function a2.DiscoverAreas()
							local a_ = {}
							local ba = {}
							if aO then
								local bc = {
									"Islands",
									"Areas",
									"Locations",
									"Zones",
									"Regions",
									"Spawns",
									"Inns",
									"FastTravel",
									"Travel",
									"Docks",
									"Map",
								}
								for _, bd in _ip(bc) do
									local be = aO:FindFirstChild(bd)
									if be then
										for _, bf in _ip(be:GetChildren()) do
											local cf = a8(bf)
											if cf then
												local bh = bf.Name
												if not ba[bh] then
													ba[bh] = _cf(a2.DryPosition(cf.Position))
													_tin(a_, bh)
												end
											end
										end
									end
								end
								for _, bd in _ip(aO:GetChildren()) do
									if bd:IsA("Model") or bd:IsA("Folder") then
										local be = bd.Name:lower()
										if
											be:find("island", 1, _T)
											or be:find("town", 1, _T)
											or be:find("village", 1, _T)
											or be:find("marine", 1, _T)
											or be:find("port", 1, _T)
											or be:find("baratie", 1, _T)
											or be:find("arlong", 1, _T)
										then
											local cf = a8(bd)
											if cf and not ba[bd.Name] then
												ba[bd.Name] = _cf(a2.DryPosition(cf.Position))
												_tin(a_, bd.Name)
											end
										end
									end
								end
							end
							table.sort(a_)
							a5.areas = a_
							a5.areaMap = ba
							if
								aw
								and aw.Options
								and aw.Options.AreaTp
								and type(aw.Options.AreaTp.SetValues) == "function"
							then
								aw.Options.AreaTp:SetValues(#a_ > 0 and a_ or { "No Areas Found" })
							end
							return a_, ba
						end
						function a2.DiscoverNPCs(a_)
							local ba = type(a_) == "string" and a_ or _ts(aR("NpcRegion", "All"))
							local bc = {}
							local bd = {}
							if aO then
								local be = {
									aO:FindFirstChild("NPCs"),
									aO:FindFirstChild("QuestNPCs"),
									aO:FindFirstChild("Trainers"),
									aO:FindFirstChild("Shops"),
									aO:FindFirstChild("Travel"),
									aO:FindFirstChild("Inns"),
									aO,
								}
								local bf = {}
								for _, bh in _ip(be) do
									if bh then
										local bi = (bh == aO) and bh:GetChildren() or bh:GetDescendants()
										for _, bj in _ip(bi) do
											if
												bj:IsA("Model")
												and not bf[bj]
												and not (aD and aD:GetPlayerFromCharacter(bj))
											then
												local bk = (
													bh ~= aO
													and (
														bj:FindFirstChild("HumanoidRootPart")
														or bj:FindFirstChild("Head")
														or bj.PrimaryPart
													)
												) or a2.IsPlayerNPC(bj)
												if bk and not a2.IsFightableMob(bj) then
													bf[bj] = _T
													local cf = a8(bj)
													if cf then
														local bl = a9(bj, bh.Name)
														if ba == "All" or ba == "" or bl == ba then
															local bm = bj.Name
															if bc[bm] then
																bm = _sf("%s (%s)", bj.Name, bl)
															end
															if not bc[bm] then
																bc[bm] = {
																	name = bj.Name,
																	displayName = bm,
																	model = bj,
																	cframe = _cf(a2.DryPosition(cf.Position)),
																	role = bl,
																	npcId = bj:GetAttribute("npcId")
																		or bj:GetAttribute("NpcId"),
																	prompt = bj:FindFirstChildWhichIsA(
																		"ProximityPrompt",
																		_T
																	),
																	clickDetector = bj:FindFirstChildWhichIsA(
																		"ClickDetector",
																		_T
																	),
																}
																_tin(bd, bm)
															end
														end
													end
												end
											end
										end
									end
								end
							end
							table.sort(bd)
							a5.npcs = bc
							a5.npcList = bd
							if
								aw
								and aw.Options
								and aw.Options.NpcName
								and type(aw.Options.NpcName.SetValues) == "function"
							then
								aw.Options.NpcName:SetValues(#bd > 0 and bd or { "No NPCs Found" })
							end
							return bd, bc
						end
						function a2.RefreshPlayers()
							local a_ = {}
							if aD then
								for _, ba in _ip(aD:GetPlayers()) do
									if ba ~= aP then
										_tin(a_, ba.Name)
									end
								end
							end
							table.sort(a_)
							a5.players = a_
							for _, ba in _ip({ "TpTargetPlayer", "AttachTargetPlayer", "FlingTarget" }) do
								local bc = aw and aw.Options and aw.Options[ba]
								if bc and type(bc.SetValues) == "function" then
									bc:SetValues(#a_ > 0 and a_ or { "No Players" })
								end
							end
							return a_
						end
					end
					do
						local a5 = a2.State.TravelFSM
						local a6 = a2.State.MoveFSM
						function a2.CancelTravel()
							a5.cancelRequested = _T
							a5.moving = _F
							if a5.activeTweenConn then
								_pc(function()
									a5.activeTweenConn:Disconnect()
								end)
								a5.activeTweenConn = nil
							end
							if a5.activeTweenObj then
								_pc(function()
									a5.activeTweenObj:Cancel()
								end)
								a5.activeTweenObj = nil
							end
						end
						local function a7(a8, a9)
							if not a8 then
								return
							end
							for _, a_ in _ip(a8:GetDescendants()) do
								if a_:IsA("BasePart") then
									if a9 then
										a_.CanCollide = _F
									elseif a_.Name ~= "HumanoidRootPart" and not aR("Noclip", _F) then
										a_.CanCollide = _T
									end
								end
							end
						end
						function a2.HeartbeatTweenTo(a8, a9)
							local a_ = aT()
							local ba = aS()
							if not a_ or _tf(a8) ~= "CFrame" then
								return _F
							end
							a2.CancelTravel()
							a5.cancelRequested = _F
							a5.moving = _T
							local bc = a_.Position
							local bd = a2.DryPosition(a8.Position)
							local be = (bd - bc).Magnitude
							if be > 150 and aP and type(aP.RequestStreamAroundAsync) == "function" then
								_pc(aP.RequestStreamAroundAsync, aP, bd)
							end
							if be <= 6 then
								a_.CFrame = _cf(bd) * a8.Rotation
								a_.AssemblyLinearVelocity = _V3.zero
								a_.AssemblyAngularVelocity = _V3.zero
								a5.moving = _F
								return _T
							end
							local bf = _mc(_tn(a9) or _tn(aR("TpTweenSpeed", 135)) or 135, 20, 600)
							local bh = _mx(be / bf, 0.05)
							local bi = os.clock()
							local bj = _F
							a5.activeTweenConn = aF
								and aF.Heartbeat:Connect(function()
									if S.Unloaded or a5.cancelRequested then
										bj = _T
										if a5.activeTweenConn then
											a5.activeTweenConn:Disconnect()
											a5.activeTweenConn = nil
										end
										return
									end
									local bk = aT()
									local bl = aS()
									if not bk or not bk.Parent then
										bj = _T
										if a5.activeTweenConn then
											a5.activeTweenConn:Disconnect()
											a5.activeTweenConn = nil
										end
										return
									end
									a7(bl, _T)
									local bm = _mn((os.clock() - bi) / bh, 1)
									local bn = bc:Lerp(bd, bm)
									bk.CFrame = _cf(bn) * bk.CFrame.Rotation
									bk.AssemblyLinearVelocity = _V3.zero
									bk.AssemblyAngularVelocity = _V3.zero
									if bm >= 1 then
										bj = _T
										if a5.activeTweenConn then
											a5.activeTweenConn:Disconnect()
											a5.activeTweenConn = nil
										end
									end
								end)
							while not bj and not S.Unloaded and not a5.cancelRequested do
								_tkw(0.03)
							end
							a7(aS(), _F)
							a5.moving = _F
							return not a5.cancelRequested and not S.Unloaded
						end
						function a2.TravelToCFrame(a8, a9, a_)
							local ba = aT()
							if not ba or _tf(a8) ~= "CFrame" then
								return _F
							end
							local bc = a2.DryPosition(a8.Position)
							local bd = _cf(bc) * a8.Rotation
							local be = (ba.Position - bc).Magnitude
							if be > 150 and aP and type(aP.RequestStreamAroundAsync) == "function" then
								_pc(aP.RequestStreamAroundAsync, aP, bc)
							end
							local bf = a9
							if bf == nil then
								bf = aR("TpTween", _F)
							end
							if bf and be > 12 then
								return a2.HeartbeatTweenTo(bd, a_)
							end
							ba.CFrame = bd
							ba.AssemblyLinearVelocity = _V3.zero
							ba.AssemblyAngularVelocity = _V3.zero
							return _T
						end
						function a2.TeleportToArea(a8)
							local a9, a_ = a2.State.Caches.areas, a2.State.Caches.areaMap
							if not next(a_) then
								a9, a_ = a2.DiscoverAreas()
							end
							local ba = a8 or aR("AreaTp", "")
							local cf = a_[ba]
							if not cf and type(ba) == "string" and #ba > 0 then
								local bc = ba:lower()
								for k, v in _pr(a_) do
									if k:lower():find(bc, 1, _T) then
										cf = v
										ba = k
										break
									end
								end
							end
							if not cf then
								aW("Area Teleport", "Area not found: " .. _ts(ba), 3, "Error")
								return _F
							end
							a5.lastTargetName = ba
							local ok = a2.TravelToCFrame(cf)
							if ok then
								aW("Area Teleport", "Arrived at " .. _ts(ba), 2.5, "Success")
							end
							return ok
						end
						function a2.TeleportToNPC(a8)
							local a9, a_ = a2.State.Caches.npcList, a2.State.Caches.npcs
							if not next(a_) then
								a9, a_ = a2.DiscoverNPCs()
							end
							local ba = a8 or aR("NpcName", "")
							local bc = a_[ba]
							if not bc and type(ba) == "string" and #ba > 0 then
								local bd = ba:lower()
								for k, v in _pr(a_) do
									if k:lower():find(bd, 1, _T) or v.name:lower():find(bd, 1, _T) then
										bc = v
										break
									end
								end
							end
							if not bc then
								aW("NPC Teleport", "NPC not found: " .. _ts(ba), 3, "Error")
								return _F
							end
							local cf = bc.cframe
							if bc.model and bc.model.Parent then
								local bd = bc.model:FindFirstChild("HumanoidRootPart")
									or bc.model:FindFirstChild("Head")
									or bc.model.PrimaryPart
								if bd then
									cf = bd.CFrame * _cf(0, 0, -4)
								end
							end
							local ok = a2.TravelToCFrame(cf)
							if ok then
								aW("NPC Teleport", "Moved to " .. _ts(bc.name), 2.5, "Success")
							end
							return ok
						end
						function a2.TeleportToPlayer(a8, a9)
							local a_ = a8 or aR("TpTargetPlayer", "")
							if not aD then
								return _F
							end
							local ba = aD:FindFirstChild(a_)
							if not ba then
								local bc = _ts(a_):lower()
								for _, bd in _ip(aD:GetPlayers()) do
									if
										bd ~= aP
										and (bd.Name:lower():find(bc, 1, _T) or bd.DisplayName:lower():find(bc, 1, _T))
									then
										ba = bd
										break
									end
								end
							end
							if not ba or not ba.Character then
								aW("Player Teleport", "Player character unavailable", 3, "Error")
								return _F
							end
							local bc = ba.Character:FindFirstChild("HumanoidRootPart")
							if not bc then
								return _F
							end
							return a2.TravelToCFrame(bc.CFrame * _cf(0, 0, 3), a9)
						end
						function a2.GoToSea()
							local a8 = aT()
							if not a8 then
								return _F
							end
							local a9 = a2.GetSeaLevel()
							local a_ = _vn(a8.Position.X, a9 + 5, a8.Position.Z)
							if aO then
								local ba = aO:FindFirstChild("Water") or aO:FindFirstChild("Sea")
								if ba and ba:IsA("BasePart") then
									a_ = _vn(ba.Position.X, a9 + 5, ba.Position.Z)
								end
							end
							return a2.TravelToCFrame(_cf(a_))
						end
						function a2.GoToDealer()
							local _, a8 = a2.DiscoverNPCs("Fruit Dealer")
							for _, a9 in _pr(a8) do
								if a9.role == "Fruit Dealer" then
									return a2.TeleportToNPC(a9.displayName)
								end
							end
							if aO then
								for _, a9 in _ip(aO:GetDescendants()) do
									if a9:IsA("Model") and a9.Name:lower():find("dealer", 1, _T) then
										local p = a9:FindFirstChild("HumanoidRootPart")
											or a9:FindFirstChildWhichIsA("BasePart")
										if p then
											return a2.TravelToCFrame(p.CFrame * _cf(0, 0, -4))
										end
									end
								end
							end
							aW("Fruit Dealer", "No Fruit Dealer found in world", 3, "Error")
							return _F
						end
						function a2.GoToFruit()
							local a8 = aT()
							if not a8 or not aO then
								return _F
							end
							local a9, a_ = nil, math.huge
							for _, ba in _ip(aO:GetDescendants()) do
								if (ba:IsA("Tool") or ba:IsA("Model")) and ba.Name:lower():find("fruit", 1, _T) then
									local bc = ba.Parent
									if not (aD and bc and aD:GetPlayerFromCharacter(bc)) then
										local bd = ba:FindFirstChild("Handle") or ba:FindFirstChildWhichIsA("BasePart")
										if bd then
											local d = (bd.Position - a8.Position).Magnitude
											if d < a_ then
												a_ = d
												a9 = bd
											end
										end
									end
								end
							end
							if a9 then
								local ok = a2.TravelToCFrame(a9.CFrame + _vn(0, 3, 0))
								local ba = aV("firetouchinterest")
								if ok and type(ba) == "function" then
									local bc = aT()
									if bc then
										_pc(ba, bc, a9, 0)
										_tkw(0.05)
										_pc(ba, bc, a9, 1)
									end
								end
								return ok
							end
							aW("Fruits", "No spawned fruits detected nearby", 3, "Info")
							return _F
						end
						function a2.AnchorAndFreezeModel(a8)
							if _tf(a8) ~= "Instance" then
								return
							end
							local a9 = {
								Weld = _T,
								WeldConstraint = _T,
								Motor6D = _T,
								BallSocketConstraint = _T,
								HingeConstraint = _T,
							}
							if a8:IsA("BasePart") then
								a8.Anchored = _T
								a8.CanCollide = _F
							end
							for _, a_ in _ip(a8:GetDescendants()) do
								if a9[a_.ClassName] then
									_pc(a_.Destroy, a_)
								elseif a_:IsA("BasePart") then
									a_.Anchored = _T
									a_.CanCollide = _F
								end
							end
						end
						function a2.CleanupWaterPad()
							if a6.waterPad then
								_pc(function()
									a6.waterPad:Destroy()
								end)
								a6.waterPad = nil
							end
						end
						function a2.UpdateWaterWalk()
							if not aR("WaterWalk", _F) then
								a2.CleanupWaterPad()
								return
							end
							local a8 = aT()
							if not a8 or not aO then
								return
							end
							local a9 = a2.GetSeaLevel()
							local a_ = a6.waterPad
							if not a_ or not a_.Parent then
								a_ = _iw("Part")
								a_.Name = "ZeroFB_WaterWalkPad"
								a_.Anchored = _T
								a_.CanCollide = _T
								a_.Transparency = 1
								a_.Size = _vn(32, 1.5, 32)
								a_.Parent = aO
								a6.waterPad = a_
							end
							a_.Position = _vn(a8.Position.X, a9 - 0.75, a8.Position.Z)
							if a8.Position.Y < a9 + 2.5 and not aR("WaitUnder", _F) and not aR("Fly", _F) then
								a8.CFrame = _cf(a8.Position.X, a9 + 3.5, a8.Position.Z) * a8.CFrame.Rotation
								if a8.AssemblyLinearVelocity.Y < 0 then
									a8.AssemblyLinearVelocity =
										_vn(a8.AssemblyLinearVelocity.X, 0, a8.AssemblyLinearVelocity.Z)
								end
							end
						end
						function a2.RestoreBoatSpeed()
							if a6.lastBoatSeat and a6.lastBoatSeat.Parent and a6.origBoatSpeed ~= nil then
								_pc(function()
									a6.lastBoatSeat.MaxSpeed = a6.origBoatSpeed
								end)
							end
							a6.lastBoatSeat = nil
							a6.origBoatSpeed = nil
						end
						function a2.UpdateBoatSpeed()
							if not aR("BoatSpeed", _F) then
								a2.RestoreBoatSpeed()
								return
							end
							local a8 = aU()
							local a9 = aT()
							if not a8 or not a9 then
								return
							end
							local a_ = a8.SeatPart
							if not a_ or not a_:IsA("BasePart") then
								a2.RestoreBoatSpeed()
								return
							end
							local ba = _mc(_tn(aR("BoatSpeedMultiplier", 2.0)) or 2.0, 1, 10)
							if a_:IsA("VehicleSeat") then
								if a6.lastBoatSeat ~= a_ then
									a2.RestoreBoatSpeed()
									a6.lastBoatSeat = a_
									a6.origBoatSpeed = a_.MaxSpeed
								end
								local bc = a6.origBoatSpeed or 50
								a_.MaxSpeed = _mx(bc * ba, 60 * ba)
							end
							local bc = _V3.zero
							if aH then
								local bd = aO and aO.CurrentCamera
								local be = bd and _vn(bd.CFrame.LookVector.X, 0, bd.CFrame.LookVector.Z)
								if be and be.Magnitude > 0.01 then
									be = be.Unit
									if aH:IsKeyDown(Enum.KeyCode.W) then
										bc += be
									end
									if aH:IsKeyDown(Enum.KeyCode.S) then
										bc -= be
									end
								end
							end
							if bc.Magnitude > 0.05 then
								local bd = (a_.Parent and a_.Parent:IsA("Model") and (a_.Parent.PrimaryPart or a_))
									or a_
								local be = bc.Unit * (65 * ba)
								bd.AssemblyLinearVelocity = _vn(be.X, bd.AssemblyLinearVelocity.Y, be.Z)
							end
						end
					end
					do
						local a5 = a2.State.QuestFSM
						local a6 = a2.State.DispatchFSM
						local a7 = a2.State.FishFSM
						local a8 = a2.State.StatFSM
						local a9 = {
							{
								name = "Bandit Problem",
								minLevel = 1,
								maxLevel = 15,
								npc = "Bandit Quest",
								mob = "Bandit",
								isStory = _T,
								region = "Starter Island",
							},
							{
								name = "Pirate Raid",
								minLevel = 15,
								maxLevel = 35,
								npc = "Shells Quest",
								mob = "Pirate",
								isStory = _T,
								region = "Shells Town",
							},
							{
								name = "Marine Outpost",
								minLevel = 35,
								maxLevel = 60,
								npc = "Marine Quest",
								mob = "Marine",
								isStory = _T,
								region = "Shells Town",
							},
							{
								name = "Orange Town Clowns",
								minLevel = 60,
								maxLevel = 95,
								npc = "Orange Quest",
								mob = "Buggy Pirate",
								isStory = _T,
								region = "Orange Town",
							},
							{
								name = "Syrup Cats",
								minLevel = 95,
								maxLevel = 130,
								npc = "Syrup Quest",
								mob = "Black Cat Pirate",
								isStory = _T,
								region = "Syrup Village",
							},
							{
								name = "Baratie Chefs",
								minLevel = 130,
								maxLevel = 165,
								npc = "Baratie Quest",
								mob = "Krieg Pirate",
								isStory = _T,
								region = "Baratie",
							},
							{
								name = "Arlong Park",
								minLevel = 165,
								maxLevel = 220,
								npc = "Arlong Quest",
								mob = "Fishman",
								isStory = _T,
								region = "Arlong Park",
							},
						}
						function a2.BuildQuestCatalog()
							local a_ = {}
							local qc = a2.GetQuestContents()
							if type(qc) == "table" then
								for k, v in _pr(qc) do
									if type(v) == "table" then
										local ba = _ts(v.Name or v.Title or v.QuestName or k)
										_tin(
											a_,
											{
												id = k,
												name = ba,
												minLevel = _tn(v.MinLevel or v.Level or v.RequiredLevel or 1) or 1,
												maxLevel = _tn(v.MaxLevel or 999) or 999,
												npc = _ts(v.NPC or v.QuestGiver or v.Giver or ""),
												mob = _ts(v.Mob or v.Target or v.Enemy or ""),
												count = _tn(v.Amount or v.Count or v.Kills or 5) or 5,
												isStory = (v.Story == _T or v.Type == "Story" or ba:lower()
													:find("story", 1, _T) ~= nil),
												region = _ts(v.Region or v.Island or ""),
											}
										)
									end
								end
							end
							if #a_ == 0 then
								for _, ba in _ip(a9) do
									_tin(a_, ba)
								end
							end
							table.sort(a_, function(a, b)
								return a.minLevel < b.minLevel
							end)
							a2.State.Caches.quests = a_
							return a_
						end
						function a2.SelectBestQuestForLevel(a_)
							local ba = _tn(a_) or a2.GetPlayerLevel()
							local bc = a2.State.Caches.quests
							if #bc == 0 then
								bc = a2.BuildQuestCatalog()
							end
							local bd = aR("QuestStory", _F)
							local be = nil
							for _, q in _ip(bc) do
								if (not bd or q.isStory) and ba >= q.minLevel then
									if not be or q.minLevel > be.minLevel then
										be = q
									end
								end
							end
							return be or bc[1]
						end
						function a2.GetActiveQuestState()
							local a_ = a2.GetClientData()
							if type(a_) == "table" then
								local q = a_.Quest or a_.ActiveQuest
								if type(q) == "table" then
									local ba = _tn(q.Progress or q.Current or q.Kills or 0) or 0
									local bc = _tn(q.Goal or q.Required or q.Amount or 0) or 0
									return {
										name = _ts(q.Name or q.Title or q.QuestName or "Active Quest"),
										progress = ba,
										goal = bc,
										readyToClaim = (bc > 0 and ba >= bc) or (q.Completed == _T),
										npc = _ts(q.NPC or q.QuestGiver or ""),
										mob = _ts(q.Mob or q.Target or ""),
									}
								end
							end
							if aP then
								local ba = aP:GetAttribute("ActiveQuest") or aP:GetAttribute("CurrentQuest")
								if type(ba) == "string" and #ba > 0 then
									local bc = _tn(aP:GetAttribute("QuestProgress")) or 0
									local bd = _tn(aP:GetAttribute("QuestGoal")) or 0
									return {
										name = ba,
										progress = bc,
										goal = bd,
										readyToClaim = (bd > 0 and bc >= bd),
										npc = _ts(aP:GetAttribute("QuestNPC") or ""),
										mob = _ts(aP:GetAttribute("QuestTarget") or ""),
									}
								end
								local bc = aP:FindFirstChild("PlayerGui")
								if bc then
									for _, bd in _ip(bc:GetDescendants()) do
										if bd:IsA("TextLabel") and bd.Visible then
											local be = bd.Text or ""
											local bf, bh = be:match("(%d+)%s*/%s*(%d+)")
											if
												bf
												and bh
												and bd:FindFirstAncestorWhichIsA("ScreenGui")
												and bd:FindFirstAncestorWhichIsA("ScreenGui").Name
													:lower()
													:find("quest", 1, _T)
											then
												local bi, bj = _tn(bf), _tn(bh)
												if bi and bj and bj > 0 then
													return {
														name = be,
														progress = bi,
														goal = bj,
														readyToClaim = bi >= bj,
														npc = "",
														mob = "",
													}
												end
											end
										end
									end
								end
							end
							return nil
						end
						local function a_(ba, ...)
							if not aE then
								return _F
							end
							local bc = _F
							local bd = table.pack(...)
							for _, be in _ip(aE:GetDescendants()) do
								if be:IsA("RemoteEvent") or be:IsA("RemoteFunction") then
									local bf = be.Name:lower()
									for _, kw in _ip(ba) do
										if bf:find(kw, 1, _T) then
											if be:IsA("RemoteEvent") then
												_pc(be.FireServer, be, table.unpack(bd, 1, bd.n))
											else
												_pc(be.InvokeServer, be, table.unpack(bd, 1, bd.n))
											end
											bc = _T
											break
										end
									end
								end
							end
							return bc
						end
						function a2.InteractWithNpcModel(ba)
							if _tf(ba) ~= "Instance" then
								return _F
							end
							local bc = _F
							local bd = ba:IsA("ProximityPrompt") and ba
								or ba:FindFirstChildWhichIsA("ProximityPrompt", _T)
							local be = aV("fireproximityprompt")
							if bd and type(be) == "function" then
								local ok = _pc(be, bd)
								if ok then
									bc = _T
								end
							end
							local cd = ba:IsA("ClickDetector") and ba or ba:FindFirstChildWhichIsA("ClickDetector", _T)
							local bf = aV("fireclickdetector")
							if cd and type(bf) == "function" then
								local ok = _pc(bf, cd)
								if ok then
									bc = _T
								end
							end
							local bh = ba:IsA("BasePart") and ba
								or ba:FindFirstChild("HumanoidRootPart")
								or ba:FindFirstChildWhichIsA("BasePart")
							local bi = aV("firetouchinterest")
							local bj = aT()
							if bh and bj and type(bi) == "function" then
								_pc(bi, bj, bh, 0)
								_tkw(0.04)
								_pc(bi, bj, bh, 1)
							end
							return bc
						end
						function a2.ProcessDialogueUI(ba)
							if not aP then
								return _F
							end
							local bc = aP:FindFirstChild("PlayerGui")
							if not bc then
								return _F
							end
							local bd = _ts(ba or aR("QuestChoice", "Accept / Continue")):lower()
							local be
							if bd:find("decline", 1, _T) or bd:find("cancel", 1, _T) then
								be = { "decline", "cancel", "no", "leave", "close" }
							elseif bd:find("story", 1, _T) then
								be = { "story", "continue", "next", "accept", "yes", "ok" }
							else
								be = {
									"accept",
									"claim",
									"complete",
									"turn in",
									"continue",
									"next",
									"yes",
									"start",
									"ok",
									"confirm",
								}
							end
							local bf = aV("getconnections")
							local bh = _F
							for _, bi in _ip(bc:GetChildren()) do
								if bi:IsA("ScreenGui") and bi.Enabled then
									local bj = bi.Name:lower()
									if
										bj:find("dialog", 1, _T)
										or bj:find("quest", 1, _T)
										or bj:find("npc", 1, _T)
										or bj:find("talk", 1, _T)
									then
										for _, bk in _ip(bi:GetDescendants()) do
											if (bk:IsA("TextButton") or bk:IsA("ImageButton")) and bk.Visible then
												local bl = ""
												if bk:IsA("TextButton") then
													bl = bk.Text:lower()
												else
													local bm = bk:FindFirstChildWhichIsA("TextLabel")
													bl = bm and bm.Text:lower() or bk.Name:lower()
												end
												for _, kw in _ip(be) do
													if bl:find(kw, 1, _T) or bk.Name:lower():find(kw, 1, _T) then
														if type(bf) == "function" then
															for _, bm in _ip({ bk.MouseButton1Click, bk.Activated }) do
																local ok, bn = _pc(bf, bm)
																if ok and type(bn) == "table" then
																	for _, bo in _ip(bn) do
																		if type(bo.Fire) == "function" then
																			_pc(bo.Fire, bo)
																			bh = _T
																		elseif type(bo.Function) == "function" then
																			_pc(bo.Function)
																			bh = _T
																		end
																	end
																end
															end
														end
														if not bh and aM then
															local bm = bk.AbsolutePosition + bk.AbsoluteSize * 0.5
															_pc(aM.SendMouseButtonEvent, aM, bm.X, bm.Y, 0, _T, game, 1)
															_tkw(0.03)
															_pc(aM.SendMouseButtonEvent, aM, bm.X, bm.Y, 0, _F, game, 1)
															bh = _T
														end
														break
													end
												end
											end
										end
									end
								end
							end
							return bh
						end
						function a2.FindNpcModelByHint(ba)
							if type(ba) ~= "string" or #ba == 0 then
								return nil
							end
							local _, bc = a2.State.Caches.npcs, a2.State.Caches.npcs
							if not next(bc) then
								_, bc = a2.DiscoverNPCs("All")
							end
							local bd = ba:lower()
							for _, be in _pr(bc) do
								if be.name:lower():find(bd, 1, _T) and be.model and be.model.Parent then
									return be.model, be
								end
							end
							return nil
						end
						function a2.RunAutoQuestStep()
							if os.clock() - a5.lastStepAt < (_tn(aR("AutoQuestInterval", 0.45)) or 0.45) then
								return
							end
							a5.lastStepAt = os.clock()
							local ba = aT()
							local bc = aU()
							if not ba or not bc or bc.Health <= 0 then
								a5.phase = "WAITING_SPAWN"
								a5.status = "Waiting for character"
								return
							end
							local bd = a2.GetActiveQuestState()
							if bd and bd.readyToClaim then
								a5.phase = "CLAIMING"
								a5.status = "Claiming: " .. bd.name
								if aR("QuestClaim", _T) then
									if os.clock() - a5.lastClaimAt > 1.2 then
										a5.lastClaimAt = os.clock()
										a_({ "questclaim", "claimquest", "completequest", "turnin", "quest" }, bd.name)
										local be = a2.FindNpcModelByHint(bd.npc)
										if be then
											local bf = be:FindFirstChild("HumanoidRootPart")
												or be:FindFirstChildWhichIsA("BasePart")
											if bf then
												a2.TravelToCFrame(bf.CFrame * _cf(0, 0, -4))
												a2.InteractWithNpcModel(be)
											end
										end
										a2.ProcessDialogueUI(aR("QuestChoice", "Accept / Continue"))
										a5.completedCount += 1
									end
								end
								return
							end
							if not bd then
								if not aR("QuestAccept", _T) then
									a5.phase = "IDLE"
									a5.status = "No active quest"
									return
								end
								local be = a2.SelectBestQuestForLevel(a2.GetPlayerLevel())
								if not be then
									a5.phase = "NO_ROUTE"
									a5.status = "No quest route matched"
									return
								end
								a5.phase = "ACCEPTING"
								a5.status = "Accepting: " .. be.name
								a5.activeQuest = be.name
								a5.activeQuestMob = be.mob
								a5.activeQuestNPC = be.npc
								if os.clock() - a5.lastAcceptAt > 1.4 then
									a5.lastAcceptAt = os.clock()
									local bf = a2.FindNpcModelByHint(be.npc)
									if bf then
										local bh = bf:FindFirstChild("HumanoidRootPart")
											or bf:FindFirstChildWhichIsA("BasePart")
										if bh then
											a2.TravelToCFrame(bh.CFrame * _cf(0, 0, -4))
											a2.InteractWithNpcModel(bf)
										end
									elseif be.region and #be.region > 0 then
										local bh = a2.State.Caches.areaMap
										if bh[be.region] then
											a2.TravelToCFrame(bh[be.region])
										end
									end
									a_({ "questaccept", "acceptquest", "queststory", "quest", "story" }, be.name, be.id)
									a2.ProcessDialogueUI(aR("QuestChoice", "Accept / Continue"))
								end
								return
							end
							a5.phase = "FARMING_QUEST"
							a5.status = _sf("%s (%d/%d)", bd.name, bd.progress, bd.goal)
							a5.activeQuest = bd.name
							local be = bd.mob
							if #be == 0 then
								local bf = a2.SelectBestQuestForLevel(a2.GetPlayerLevel())
								be = bf and bf.mob or ""
							end
							local bf = nil
							local bh = math.huge
							local bi = (type(av.collectEntities) == "function" and av.collectEntities()) or {}
							for _, bj in _ip(bi) do
								if a2.IsFightableMob(bj) then
									local bk = bj:FindFirstChild("HumanoidRootPart")
									if bk then
										local bl = (#be == 0) or bj.Name:lower():find(be:lower(), 1, _T) ~= nil
										if bl then
											local d = (bk.Position - ba.Position).Magnitude
											if d < bh then
												bh = d
												bf = bj
											end
										end
									end
								end
							end
							if bf then
								local bj = bf:FindFirstChild("HumanoidRootPart")
								if bj then
									local bk
									if aR("WaitUnder", _F) then
										local bl = _tn(aR("WaitDepth", 10)) or 10
										local bm = a2.DryPosition(_vn(bj.Position.X, bj.Position.Y - bl, bj.Position.Z))
										bk = _CF.lookAt(bm, bj.Position)
									elseif type(av.computeAttackCF) == "function" then
										bk = av.computeAttackCF(bj)
									else
										bk = bj.CFrame * _cf(0, 0, 4)
									end
									a2.TravelToCFrame(bk)
									if type(av.performSwing) == "function" then
										av.performSwing()
									end
								end
							end
						end
						function a2.RunAutoDispatchStep()
							if os.clock() - a6.lastStepAt < 2.0 then
								return
							end
							a6.lastStepAt = os.clock()
							a6.phase = "DISPATCHING"
							a6.status = "Checking dispatch missions"
							a_({ "dispatch", "mission", "claimdispatch", "startdispatch" })
							a2.ProcessDialogueUI("Accept / Continue")
						end
						function a2.RestockFishingAtFisherman()
							local ba = aT()
							if not ba then
								return _F
							end
							a7.savedSpot = a7.savedSpot or ba.CFrame
							a7.phase = "RESTOCKING"
							a7.status = "Restocking at Fisherman"
							local _, bc = a2.DiscoverNPCs("Fisherman")
							for _, bd in _pr(bc) do
								if bd.role == "Fisherman" and bd.model and bd.model.Parent then
									local be = bd.model:FindFirstChild("HumanoidRootPart")
										or bd.model:FindFirstChildWhichIsA("BasePart")
									if be then
										a2.TravelToCFrame(be.CFrame * _cf(0, 0, -4))
										a2.InteractWithNpcModel(bd.model)
										break
									end
								end
							end
							local bd = aR("FishBuyKinds", { "Common Bait" })
							local be = _tn(aR("FishBuyCount", 25)) or 25
							if type(bd) == "table" then
								for k, v in _pr(bd) do
									local bf = (type(k) == "string" and v == _T) and k
										or (type(v) == "string" and v or nil)
									if bf then
										a_({ "fishbuy", "buybait", "fishshop", "bait" }, bf, be)
									end
								end
							end
							if a7.savedSpot then
								a2.TravelToCFrame(a7.savedSpot)
							end
							a7.lastRestockAt = os.clock()
							return _T
						end
						function a2.RunAutoFishStep()
							local ba = aT()
							local bc = aU()
							if not ba or not bc or bc.Health <= 0 then
								return
							end
							if aR("FishBuy", _F) and os.clock() - a7.lastRestockAt > 45 then
								local bd = _tn(a2.ReadStat("Bait"))
								if bd ~= nil and bd <= 1 then
									a2.RestockFishingAtFisherman()
									return
								end
							end
							local bd = _F
							if aP then
								local be = aP:FindFirstChild("PlayerGui")
								if be then
									local bf = be:FindFirstChild("FishingGui")
										or be:FindFirstChild("FishGui")
										or be:FindFirstChild("Fishing")
									if bf and bf:IsA("ScreenGui") and bf.Enabled then
										bd = _T
									end
								end
								if aP:GetAttribute("FishBite") or aP:GetAttribute("CanReel") then
									bd = _T
								end
							end
							local be = aS()
							if be and (be:GetAttribute("FishBite") or be:GetAttribute("Reeling")) then
								bd = _T
							end
							if bd and aR("FishReel", _T) and os.clock() - a7.lastReelAt > 0.25 then
								a7.lastReelAt = os.clock()
								a7.phase = "REELING"
								a7.status = "Reeling catch"
								a_({ "fishreel", "reel", "catchfish" })
								if aL then
									_pc(function()
										aL:CaptureController()
										aL:ClickButton1(_v2(0, 0))
									end)
								end
								if aR("FishRelease", _F) then
									a_({ "fishrelease", "releasefish" })
								end
								a7.catches += 1
								return
							end
							if aR("FishCast", _T) and os.clock() - a7.lastCastAt > 2.2 then
								a7.lastCastAt = os.clock()
								a7.phase = "CASTING"
								a7.status = "Casting rod"
								a7.savedSpot = a7.savedSpot or ba.CFrame
								a_({ "fishcast", "cast", "fish" }, aR("FishBait", "None"))
							end
						end
						function a2.UpdateOxygenGuard()
							if not aR("OxygenGuard", _F) then
								return
							end
							local ba = aT()
							if not ba then
								return
							end
							local bc = _tn(a2.ReadStat("Oxygen") or a2.ReadStat("Breath") or a2.ReadStat("Air"))
							local bd = _tn(a2.ReadStat("MaxOxygen") or a2.ReadStat("MaxBreath")) or 100
							if aP then
								_pc(function()
									if aP:GetAttribute("Oxygen") ~= nil then
										aP:SetAttribute("Oxygen", bd)
									end
								end)
							end
							local be = aS()
							if be then
								_pc(function()
									if be:GetAttribute("Oxygen") ~= nil then
										be:SetAttribute("Oxygen", bd)
									end
									if be:GetAttribute("Drowning") then
										be:SetAttribute("Drowning", _F)
									end
								end)
							end
							if bc and bd > 0 and (bc / bd) < 0.35 then
								local bf = a2.GetSeaLevel()
								if ba.Position.Y < bf + 2 then
									ba.CFrame = _cf(ba.Position.X, bf + 5, ba.Position.Z) * ba.CFrame.Rotation
									ba.AssemblyLinearVelocity = _V3.zero
								end
							end
						end
						function a2.SpendStatPointsOnce()
							local ba = a2.GetUnspentStatPoints()
							local bc = _mx(0, _tn(aR("StatKeep", 0)) or 0)
							if ba <= bc then
								return _F
							end
							local bd = ba - bc
							local be = _ts(aR("SetStat", "Strength"))
							if #be == 0 then
								return _F
							end
							local bf = _mn(bd, 10)
							local ok = a_({ "setstat", "addstat", "upgradestat", "stat", "investstat" }, be, bf)
							if not ok then
								a2.TriggerClientState("SetStat", be, bf)
							end
							a8.spentCount += bf
							return _T
						end
						function a2.RunAutoStatsStep()
							if not aR("AutoStats", _F) then
								return
							end
							if os.clock() - a8.lastSpendAt < 0.65 then
								return
							end
							a8.lastSpendAt = os.clock()
							a2.SpendStatPointsOnce()
						end
					end
					do
						local a5 = a2.State.MoveFSM
						function a2.SetCharacterSpin(a6)
							az.CharSpin = a6 == _T
						end
						function a2.SetCharacterInvisible(a6)
							az.CharInvisible = a6 == _T
							local a7 = aS()
							if not a7 then
								return
							end
							for _, a8 in _ip(a7:GetDescendants()) do
								if a8:IsA("BasePart") or a8:IsA("Decal") then
									if az.CharInvisible then
										if a8:GetAttribute("ZeroOrigTrans") == nil then
											a8:SetAttribute("ZeroOrigTrans", a8.Transparency)
										end
										a8.Transparency = 1
									else
										local a9 = a8:GetAttribute("ZeroOrigTrans")
										if a9 ~= nil then
											a8.Transparency = a9
											a8:SetAttribute("ZeroOrigTrans", nil)
										end
									end
								end
							end
						end
						function a2.ApplyCharacterScale(a6)
							local a7 = aS()
							if not a7 then
								return _F
							end
							local a8 = aU(a7)
							local a9 = a8 or a7
							local a_ = _mc(_tn(a6) or 1, 0.3, 5)
							local ba = _F
							for _, bc in _ip({ "BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale" }) do
								local nv = a9:FindFirstChild(bc) or a7:FindFirstChild(bc)
								if nv and nv:IsA("NumberValue") then
									nv.Value = a_
									ba = _T
								end
							end
							if not ba then
								aW("Scale", "No R15 scale values found (R6 avatar)", 2.5, "Info")
							end
							return ba
						end
						function a2.SetBigHead(a6)
							az.BigHead = a6 == _T
							local a7 = aS()
							if not a7 then
								return _F
							end
							local a8 = aU(a7)
							local a9 = a8 or a7
							local a_ = a9:FindFirstChild("HeadScale") or a7:FindFirstChild("HeadScale")
							if a_ and a_:IsA("NumberValue") then
								a_.Value = az.BigHead and 3 or 1
								return _T
							end
							return _F
						end
						function a2.FlingTargetPlayer(a6)
							if not aD then
								return _F
							end
							local a7 = a6 or aR("FlingTarget", "")
							local a8 = aD:FindFirstChild(a7)
							if not a8 or not a8.Character then
								aW("Fling", "Target player not found", 2.5, "Error")
								return _F
							end
							local a9 = a8.Character:FindFirstChild("HumanoidRootPart")
							local a_ = aT()
							if not a9 or not a_ then
								return _F
							end
							local ba = a_.CFrame
							a_.CFrame = a9.CFrame
							a_.AssemblyLinearVelocity = _vn(math.random(-80, 80), 320, math.random(-80, 80))
							a_.AssemblyAngularVelocity = _vn(0, 1400, 0)
							_tkd(0.35, function()
								local r = aT()
								if r then
									r.AssemblyLinearVelocity = _V3.zero
									r.AssemblyAngularVelocity = _V3.zero
									r.CFrame = ba
								end
							end)
							return _T
						end
						function a2.TeleportToPlace(a6)
							if not aJ or not aP then
								return _F
							end
							local a7 = _ts(a6 or aR("PlaceIdTarget", "17288077662"))
							local a8 = a7:match("(%d+)")
							local a9 = _tn(a8)
							if not a9 then
								aW("Place Teleport", "Invalid PlaceId", 3, "Error")
								return _F
							end
							aW("Place Teleport", "Teleporting to Place " .. _ts(a9), 3, "Info")
							return aQ("TeleportPlace", aJ.Teleport, aJ, a9, aP)
						end
						function a2.ServerHopFiltered()
							if not aK or not aJ or not aP then
								return _F
							end
							local a6 = _ts(aR("HopTo", "Smallest"))
							local a7 = _tn(aR("HopMinPlayers", 0)) or 0
							local a8 = _tn(aR("HopMaxPlayers", 24)) or 24
							local a9 = aR("HopSkipVisited", _T)
							local a_ = (a6 == "Smallest") and "Asc" or "Desc"
							local ba = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								a_
							)
							local ok, bc = _pc(game.HttpGet, game, ba)
							if not ok or type(bc) ~= "string" then
								aW("Server Hop", "Unable to fetch server list", 3, "Error")
								return _F
							end
							local bd, be = _pc(aK.JSONDecode, aK, bc)
							if not bd or type(be) ~= "table" or type(be.data) ~= "table" then
								aW("Server Hop", "Invalid server list response", 3, "Error")
								return _F
							end
							local bf = {}
							for _, bh in _ip(be.data) do
								local bi = _tn(bh.playing) or 0
								local bj = _tn(bh.maxPlayers) or 100
								if bh.id and bh.id ~= game.JobId and bi < bj and bi >= a7 and bi <= a8 then
									if not a9 or not a5.hopVisited[bh.id] then
										_tin(bf, bh)
									end
								end
							end
							if #bf == 0 then
								aW("Server Hop", "No matching open server found, rejoining", 3, "Info")
								_pc(aJ.TeleportToPlaceInstance, aJ, game.PlaceId, game.JobId, aP)
								return _F
							end
							local bh = bf[1]
							if a6 == "Random" then
								bh = bf[math.random(1, #bf)]
							elseif a6 == "Lowest Ping" then
								local bi = math.huge
								for _, bj in _ip(bf) do
									local bk = _tn(bj.ping) or math.huge
									if bk < bi then
										bi = bk
										bh = bj
									end
								end
							end
							a5.hopVisited[bh.id] = _T
							aW(
								"Server Hop",
								_sf("Hopping to a server with %d players", _tn(bh.playing) or 0),
								3,
								"Success"
							)
							return aQ("HopTeleport", aJ.TeleportToPlaceInstance, aJ, game.PlaceId, bh.id, aP)
						end
						local function a6(dt)
							if S.Unloaded then
								return
							end
							local a7 = aS()
							local a8 = aT(a7)
							local a9 = aU(a7)
							if a9 then
								if aR("Speedhack", _F) then
									local a_ = _tn(aR("SpeedhackSpeed", 65)) or 65
									if a9.WalkSpeed ~= a_ then
										a9.WalkSpeed = a_
									end
								elseif aR("NoSlow", _F) then
									if a9.WalkSpeed < 16 then
										a9.WalkSpeed = 16
									end
									if a7 then
										for _, a_ in _ip({ "Stunned", "Slowed", "ActionLock", "Busy" }) do
											if a7:GetAttribute(a_) then
												a7:SetAttribute(a_, _F)
											end
										end
									end
								end
								if aR("JumpFix", _F) then
									_pc(function()
										a9:SetStateEnabled(Enum.HumanoidStateType.Jumping, _T)
									end)
									if a9.JumpPower < 50 then
										a9.JumpPower = 50
									end
								end
								if aR("BunnyHop", _F) then
									if a9.FloorMaterial ~= Enum.Material.Air and a9.MoveDirection.Magnitude > 0.05 then
										a9.Jump = _T
									end
								end
								if aR("AntiRagdoll", _F) then
									local st = a9:GetState()
									if
										st == Enum.HumanoidStateType.Ragdoll
										or st == Enum.HumanoidStateType.FallingDown
									then
										a9:ChangeState(Enum.HumanoidStateType.GettingUp)
									end
									if a9.PlatformStand and not aR("Fly", _F) then
										a9.PlatformStand = _F
									end
									if a9.Sit and not aR("BoatSpeed", _F) then
										a9.Sit = _F
									end
								end
								if aR("AntiKnockback", _F) and a8 then
									local v = a8.AssemblyLinearVelocity
									if _ma(v.X) > 120 or _ma(v.Z) > 120 then
										if not aR("Fly", _F) and not aR("Speedhack", _F) and not a5.lastBoatSeat then
											a8.AssemblyLinearVelocity = _vn(0, v.Y, 0)
										end
									end
								end
							end
							if aR("Noclip", _F) then
								if a7 then
									a5.noclipRestored = _F
									for _, p in _ip(a7:GetDescendants()) do
										if p:IsA("BasePart") and p.CanCollide then
											p.CanCollide = _F
										end
									end
								end
							elseif not a5.noclipRestored then
								a5.noclipRestored = _T
								if a7 and not a2.State.TravelFSM.moving then
									for _, p in _ip(a7:GetDescendants()) do
										if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
											p.CanCollide = _T
										end
									end
								end
							end
							if aR("AntiFling", _F) and aD and os.clock() - a5.lastAntiFlingReset > 0.1 then
								a5.lastAntiFlingReset = os.clock()
								for _, a_ in _ip(aD:GetPlayers()) do
									if a_ ~= aP and a_.Character then
										for _, p in _ip(a_.Character:GetDescendants()) do
											if p:IsA("BasePart") then
												p.CanCollide = _F
											end
										end
									end
								end
							end
							a2.UpdateWaterWalk()
							a2.UpdateBoatSpeed()
							a2.UpdateOxygenGuard()
							if aR("AutoRetreat", _F) and a9 and a8 and a9.MaxHealth > 0 then
								local a_ = (a9.Health / a9.MaxHealth) * 100
								local ba = _tn(aR("RetreatHP", 30)) or 30
								if a_ > 0 and a_ <= ba and os.clock() - a5.retreatedAt > 3 then
									a5.retreatedAt = os.clock()
									local bc = a5.retreatCF or _cf(a8.Position + _vn(0, 140, 0))
									a2.TravelToCFrame(bc, _F)
								end
							end
							if aR("AttachSelected", _F) and a8 and aD then
								local a_ = _ts(aR("AttachTargetPlayer", ""))
								local ba = aD:FindFirstChild(a_)
								if ba and ba.Character then
									local bc = ba.Character:FindFirstChild("HumanoidRootPart")
									if bc then
										local bd = _tn(aR("AttachDist", 3)) or 3
										local be = _tn(aR("AttachHeight", 0)) or 0
										a8.CFrame = bc.CFrame * _cf(0, be, bd)
										a8.AssemblyLinearVelocity = _V3.zero
									end
								end
							end
							if aR("FlingPlayer", _F) and a8 and aD then
								local a_ = _ts(aR("FlingTarget", ""))
								local ba = aD:FindFirstChild(a_)
								if ba and ba.Character then
									local bc = ba.Character:FindFirstChild("HumanoidRootPart")
									if bc then
										a8.CFrame = bc.CFrame
										a8.AssemblyLinearVelocity = _vn(math.random(-80, 80), 320, math.random(-80, 80))
										a8.AssemblyAngularVelocity = _vn(0, 1400, 0)
									end
								end
							end
							if aR("CharSpin", _F) and a8 then
								a8.CFrame = a8.CFrame * _ca(0, 0.69813170079773179, 0)
							end
							if aR("HopTimer", _F) then
								local a_ = _mx(1, _tn(aR("HopTimerMinutes", 30)) or 30)
								if os.clock() - a5.hopTimerStarted >= a_ * 60 then
									a5.hopTimerStarted = os.clock()
									a2.ServerHopFiltered()
								end
							end
							if aR("AutoQuest", _F) then
								aQ("AutoQuestStep", a2.RunAutoQuestStep)
							end
							if aR("AutoDispatch", _F) then
								aQ("AutoDispatchStep", a2.RunAutoDispatchStep)
							end
							if aR("AutoFish", _F) then
								aQ("AutoFishStep", a2.RunAutoFishStep)
							end
							if aR("AutoStats", _F) then
								aQ("AutoStatsStep", a2.RunAutoStatsStep)
							end
						end
						_tin(S.StepHooks, { name = "QuestMove_Step", fn = a6 })
						local function a7(a8)
							if S.Unloaded then
								return
							end
						end
						_tin(S.RenderHooks, { name = "QuestMove_Render", fn = a7 })
						if aH and aH.JumpRequest then
							a4(aH.JumpRequest:Connect(function()
								if S.Unloaded then
									return
								end
								if aR("InfiniteJump", _F) then
									local a8 = aT()
									if a8 then
										local h = _tn(aR("InfiniteJumpHeight", 50)) or 50
										a8.AssemblyLinearVelocity =
											_vn(a8.AssemblyLinearVelocity.X, h, a8.AssemblyLinearVelocity.Z)
									end
								end
							end))
						end
						if aH and aH.InputBegan then
							a4(aH.InputBegan:Connect(function(a8, a9)
								if S.Unloaded or a9 then
									return
								end
								if not aR("ClickTP", _F) then
									return
								end
								if a8.UserInputType == Enum.UserInputType.MouseButton2 then
									local a_ = aO and aO.CurrentCamera
									if not a_ then
										return
									end
									local ba = aH:GetMouseLocation()
									local bc = a_:ViewportPointToRay(ba.X, ba.Y)
									local bd = _RP.new()
									bd.FilterType = Enum.RaycastFilterType.Exclude
									local be = aS()
									bd.FilterDescendantsInstances = be and { be } or {}
									local bf = aO:Raycast(bc.Origin, bc.Direction * 2500, bd)
									if bf then
										a2.TravelToCFrame(_cf(bf.Position + _vn(0, 3.5, 0)))
									end
								end
							end))
						end
						if aP then
							local function a8(a9)
								if not a9 then
									return
								end
								local a_ = a9:WaitForChild("Humanoid", 5)
								if a_ then
									a4(a_.Died:Connect(function()
										local r = a9:FindFirstChild("HumanoidRootPart")
										if r then
											a5.lastDeathCF = r.CFrame
										end
									end))
								end
								if aR("CharInvisible", _F) then
									task.defer(function()
										a2.SetCharacterInvisible(_T)
									end)
								end
								if aR("TPOnDeath", _F) and a5.lastDeathCF then
									local ba = a5.lastDeathCF
									_tkd(0.6, function()
										if not S.Unloaded and aR("TPOnDeath", _F) then
											a2.TravelToCFrame(ba, _F)
										end
									end)
								end
							end
							if aP.Character then
								a8(aP.Character)
							end
							a4(aP.CharacterAdded:Connect(a8))
						end
					end
					do
						local a5 = ay.QuestTab or av.QuestTab
						local a6 = ay.MoveTab or av.MoveTab
						if a5 then
							local a7 = a5:AddGroupbox("Quest Automation & Story", "scroll")
							aY(a7, "QuestStory", {
								Text = "Story Quests Only",
								Description = "Keeps to the main story",
								Default = az.QuestStory,
								Callback = function(v)
									az.QuestStory = v == _T
								end,
							})
							aY(a7, "QuestAccept", {
								Text = "Auto Accept",
								Description = "Takes quests on offer, from anywhere",
								Default = az.QuestAccept,
								Callback = function(v)
									az.QuestAccept = v == _T
								end,
							})
							aY(a7, "QuestClaim", {
								Text = "Auto Claim",
								Description = "Claims quests as they finish",
								Default = az.QuestClaim,
								Callback = function(v)
									az.QuestClaim = v == _T
								end,
							})
							a0(a7, "QuestKinds", {
								Text = "Quest Types",
								Description = "Leave empty for all",
								Values = { "Story", "Side", "Bounty", "Boss", "Dispatch" },
								Default = {},
								Multi = _T,
								Callback = function(v)
									az.QuestKinds = type(v) == "table" and v or {}
								end,
							})
							a0(a7, "QuestChoice", {
								Text = "Dialogue Choice",
								Values = { "Accept / Continue", "Story Priority", "Decline / Close" },
								Default = az.QuestChoice,
								Callback = function(v)
									if type(v) == "string" then
										az.QuestChoice = v
									end
								end,
							})
							aZ(a7, "AutoQuestInterval", {
								Text = "Quest Step Delay",
								Default = az.AutoQuestInterval,
								Min = 0.2,
								Max = 2.0,
								Decimals = 2,
								Suffix = "s",
								Callback = function(v)
									az.AutoQuestInterval = _tn(v) or 0.45
								end,
							})
							if not a2._ButtonsAdded.QuestActions then
								a2._ButtonsAdded.QuestActions = _T
								a7:AddButton({
									Text = "Run Quest Step Now",
									Callback = function()
										aQ("ManualQuestStep", a2.RunAutoQuestStep)
									end,
								})
								a7:AddButton({
									Text = "Refresh Quests",
									Callback = function()
										local a8 = a2.BuildQuestCatalog()
										aW("Quests", _sf("Indexed %d quests", #a8), 2.5, "Info")
									end,
								})
							end
							local a8 = a5:AddGroupbox("Fishing, Oxygen & Auto Stats", "anchor")
							aY(a8, "OxygenGuard", {
								Text = "Oxygen Guard",
								Description = "Prevents drowning and surfaces at low oxygen",
								Default = az.OxygenGuard,
								Callback = function(v)
									az.OxygenGuard = v == _T
								end,
							})
							aY(a8, "FishCast", {
								Text = "Auto Cast Rod",
								Default = az.FishCast,
								Callback = function(v)
									az.FishCast = v == _T
								end,
							})
							aY(a8, "FishReel", {
								Text = "Auto Reel Catch",
								Default = az.FishReel,
								Callback = function(v)
									az.FishReel = v == _T
								end,
							})
							aY(a8, "FishBuy", {
								Text = "Auto Restock Bait",
								Description = "Restocks at the Fisherman, then back",
								Default = az.FishBuy,
								Callback = function(v)
									az.FishBuy = v == _T
								end,
							})
							a0(a8, "FishBuyKinds", {
								Text = "Bait To Buy",
								Values = { "Common Bait", "Rare Bait", "Epic Bait", "Mythic Bait" },
								Default = { "Common Bait" },
								Multi = _T,
								Callback = function(v)
									az.FishBuyKinds = type(v) == "table" and v or {}
								end,
							})
							aZ(a8, "FishBuyCount", {
								Text = "Restock Count",
								Default = az.FishBuyCount,
								Min = 1,
								Max = 100,
								Decimals = 0,
								Callback = function(v)
									az.FishBuyCount = _tn(v) or 25
								end,
							})
							aY(a8, "FishRelease", {
								Text = "Auto Release",
								Default = az.FishRelease,
								Callback = function(v)
									az.FishRelease = v == _T
								end,
							})
							aY(a8, "AutoStats", {
								Text = "Auto Stats",
								Description = "Automatically spends stat points",
								Default = az.AutoStats,
								Callback = function(v)
									az.AutoStats = v == _T
								end,
							})
							a0(a8, "SetStat", {
								Text = "Stat Target",
								Values = { "Strength", "Defense", "Stamina", "Sword", "Devil Fruit", "Gun" },
								Default = az.SetStat,
								Callback = function(v)
									if type(v) == "string" then
										az.SetStat = v
									end
								end,
							})
							aZ(a8, "StatKeep", {
								Text = "Stat Points Keep",
								Description = "Points left unspent",
								Default = az.StatKeep,
								Min = 0,
								Max = 200,
								Decimals = 0,
								Callback = function(v)
									az.StatKeep = _tn(v) or 0
								end,
							})
							if not a2._ButtonsAdded.StatActions then
								a2._ButtonsAdded.StatActions = _T
								a8:AddButton({
									Text = "Spend Stats Now",
									Callback = function()
										local ok = a2.SpendStatPointsOnce()
										if ok then
											aW(
												"Auto Stats",
												"Allocated points to " .. _ts(aR("SetStat", "Strength")),
												2.5,
												"Success"
											)
										else
											aW("Auto Stats", "No spendable points above keep threshold", 2.5, "Info")
										end
									end,
								})
							end
						end
						if a6 then
							local a7 = a6:AddGroupbox("Advanced Movement & Sea", "sailboat")
							aZ(a7, "InfiniteJumpHeight", {
								Text = "Jump Height",
								Default = az.InfiniteJumpHeight,
								Min = 20,
								Max = 250,
								Decimals = 0,
								Callback = function(v)
									az.InfiniteJumpHeight = _tn(v) or 50
								end,
							})
							aY(a7, "JumpFix", {
								Text = "Ignore Jump Lock",
								Default = az.JumpFix,
								Callback = function(v)
									az.JumpFix = v == _T
								end,
							})
							aY(a7, "BunnyHop", {
								Text = "Bunny Hop",
								Description = "Automatically jump again the instant you touch the ground",
								Default = az.BunnyHop,
								Callback = function(v)
									az.BunnyHop = v == _T
								end,
							})
							aY(a7, "NoSlow", {
								Text = "No Slow",
								Description = "Keep moving at full speed even when you get stunned or slowed",
								Default = az.NoSlow,
								Callback = function(v)
									az.NoSlow = v == _T
								end,
							})
							aY(a7, "WaterWalk", {
								Text = "Water Walk",
								Description = "Walk over ocean water above sea level",
								Default = az.WaterWalk,
								Callback = function(v)
									az.WaterWalk = v == _T
									if not az.WaterWalk then
										a2.CleanupWaterPad()
									end
								end,
							})
							aY(a7, "BoatSpeed", {
								Text = "Boat Speed",
								Description = "Boosts boat and ship travel speed while seated",
								Default = az.BoatSpeed,
								Callback = function(v)
									az.BoatSpeed = v == _T
									if not az.BoatSpeed then
										a2.RestoreBoatSpeed()
									end
								end,
							})
							aZ(a7, "BoatSpeedMultiplier", {
								Text = "Boat Multiplier",
								Default = az.BoatSpeedMultiplier,
								Min = 1,
								Max = 8,
								Decimals = 1,
								Suffix = "x",
								Callback = function(v)
									az.BoatSpeedMultiplier = _tn(v) or 2.0
								end,
							})
							aY(a7, "ClickTP", {
								Text = "Click TP (Right-Click)",
								Description = "Right-click anywhere on the map to teleport there",
								Default = az.ClickTP,
								Callback = function(v)
									az.ClickTP = v == _T
								end,
							})
							aY(a7, "AntiRagdoll", {
								Text = "Anti Ragdoll",
								Description = "Keeps you on your feet, out of seats too",
								Default = az.AntiRagdoll,
								Callback = function(v)
									az.AntiRagdoll = v == _T
								end,
							})
							aY(a7, "AntiKnockback", {
								Text = "Anti Knockback",
								Description = "Hits can't push you around",
								Default = az.AntiKnockback,
								Callback = function(v)
									az.AntiKnockback = v == _T
								end,
							})
							aY(a7, "CharSpin", {
								Text = "Spin Character",
								Default = az.CharSpin,
								Callback = function(v)
									a2.SetCharacterSpin(v)
								end,
							})
							aY(a7, "CharInvisible", {
								Text = "Hide Character (Local)",
								Default = az.CharInvisible,
								Callback = function(v)
									a2.SetCharacterInvisible(v)
								end,
							})
							aZ(a7, "CharScale", {
								Text = "Character Scale",
								Default = az.CharScale,
								Min = 0.3,
								Max = 5.0,
								Decimals = 2,
								Callback = function(v)
									az.CharScale = _tn(v) or 1.0
									a2.ApplyCharacterScale(az.CharScale)
								end,
							})
							aY(a7, "BigHead", {
								Text = "Big Head",
								Default = az.BigHead,
								Callback = function(v)
									a2.SetBigHead(v)
								end,
							})
							local a8 = a6:AddGroupbox("Islands, Areas & NPC Teleports", "map-pin")
							aY(a8, "TpTween", {
								Text = "Tween Travel",
								Description = "Glides at your tween speed instead",
								Default = az.TpTween,
								Callback = function(v)
									az.TpTween = v == _T
								end,
							})
							aZ(a8, "TpTweenSpeed", {
								Text = "Tween Speed",
								Default = az.TpTweenSpeed,
								Min = 30,
								Max = 450,
								Decimals = 0,
								Suffix = " st/s",
								Callback = function(v)
									az.TpTweenSpeed = _tn(v) or 135
								end,
							})
							a0(a8, "AreaTp", {
								Text = "Area Teleport",
								Values = { "Loading..." },
								Default = "",
								Callback = function(v)
									if type(v) == "string" then
										az.AreaTp = v
									end
								end,
							})
							if not a2._ButtonsAdded.AreaActions then
								a2._ButtonsAdded.AreaActions = _T
								a8:AddButton({
									Text = "Refresh Areas",
									Callback = function()
										local a9 = a2.DiscoverAreas()
										aW("Areas", _sf("Found %d areas", #a9), 2.5, "Info")
									end,
								})
								a8:AddButton({
									Text = "Teleport To Area",
									Callback = function()
										a2.TeleportToArea(aR("AreaTp", ""))
									end,
								})
								a8:AddButton({
									Text = "Go To The Sea",
									Callback = function()
										a2.GoToSea()
									end,
								})
							end
							a0(a8, "NpcRegion", {
								Text = "NPC Filter",
								Description = "Whose npcs to list",
								Values = a2.State.Caches.npcRegions,
								Default = az.NpcRegion,
								Callback = function(v)
									if type(v) == "string" then
										az.NpcRegion = v
										a2.DiscoverNPCs(v)
									end
								end,
							})
							a0(a8, "NpcName", {
								Text = "NPC Teleport",
								Values = { "Loading..." },
								Default = "",
								Callback = function(v)
									if type(v) == "string" then
										az.NpcName = v
									end
								end,
							})
							if not a2._ButtonsAdded.NpcActions then
								a2._ButtonsAdded.NpcActions = _T
								a8:AddButton({
									Text = "Refresh NPCs",
									Description = "Lists the NPCs again",
									Callback = function()
										local a9 = a2.DiscoverNPCs(aR("NpcRegion", "All"))
										aW("NPCs", _sf("Found %d NPCs", #a9), 2.5, "Info")
									end,
								})
								a8:AddButton({
									Text = "Teleport To NPC",
									Callback = function()
										a2.TeleportToNPC(aR("NpcName", ""))
									end,
								})
								a8:AddButton({
									Text = "Go To Dealer",
									Callback = function()
										a2.GoToDealer()
									end,
								})
								a8:AddButton({
									Text = "Go To Fruit",
									Callback = function()
										a2.GoToFruit()
									end,
								})
							end
							local a9 = a6:AddGroupbox("Players, Retreat & Place Teleport", "globe")
							a0(a9, "TpTargetPlayer", {
								Text = "Target Player",
								Values = { "Loading..." },
								Default = "",
								Callback = function(v)
									if type(v) == "string" then
										az.TpTargetPlayer = v
										az.AttachTargetPlayer = v
										az.FlingTarget = v
									end
								end,
							})
							aY(a9, "AttachSelected", {
								Text = "Attach Player",
								Description = "Follow a player and stay right on top of them",
								Default = az.AttachSelected,
								Callback = function(v)
									az.AttachSelected = v == _T
								end,
							})
							aY(a9, "FlingPlayer", {
								Text = "Fling Player",
								Description = "Teleport to a player and launch them into the sky",
								Default = az.FlingPlayer,
								Callback = function(v)
									az.FlingPlayer = v == _T
								end,
							})
							aY(a9, "AntiFling", {
								Text = "Anti Fling",
								Description = "Stop other players from flinging you",
								Default = az.AntiFling,
								Callback = function(v)
									az.AntiFling = v == _T
								end,
							})
							aY(a9, "AutoRetreat", {
								Text = "Auto Retreat",
								Default = az.AutoRetreat,
								Callback = function(v)
									az.AutoRetreat = v == _T
								end,
							})
							aZ(a9, "RetreatHP", {
								Text = "Retreat At HP %",
								Default = az.RetreatHP,
								Min = 5,
								Max = 90,
								Decimals = 0,
								Suffix = "%",
								Callback = function(v)
									az.RetreatHP = _tn(v) or 30
								end,
							})
							aY(a9, "TPOnDeath", {
								Text = "TP Back on Death",
								Default = az.TPOnDeath,
								Callback = function(v)
									az.TPOnDeath = v == _T
								end,
							})
							local a_ = {}
							for _, ba in _ip(a2.PlaceIds) do
								_tin(a_, ba.label)
							end
							a0(a9, "PlaceIdTarget", {
								Text = "Select Place",
								Values = a_,
								Default = a_[1],
								Callback = function(v)
									if type(v) == "string" then
										az.PlaceIdTarget = v
									end
								end,
							})
							a0(a9, "HopTo", {
								Text = "Hop Order",
								Values = { "Smallest", "Random", "Lowest Ping" },
								Default = az.HopTo,
								Callback = function(v)
									if type(v) == "string" then
										az.HopTo = v
									end
								end,
							})
							if not a2._ButtonsAdded.PlayerPlaceActions then
								a2._ButtonsAdded.PlayerPlaceActions = _T
								a9:AddButton({
									Text = "Refresh Players",
									Callback = function()
										a2.RefreshPlayers()
									end,
								})
								a9:AddButton({
									Text = "Tween To Player",
									Callback = function()
										a2.TeleportToPlayer(aR("TpTargetPlayer", ""), _T)
									end,
								})
								a9:AddButton({
									Text = "Set Retreat Position",
									Callback = function()
										local r = aT()
										if r then
											a2.State.MoveFSM.retreatCF = r.CFrame
											aW("Retreat", "Saved current position", 2.5, "Success")
										end
									end,
								})
								a9:AddButton({
									Text = "Clear Retreat Position",
									Callback = function()
										a2.State.MoveFSM.retreatCF = nil
										aW("Retreat", "Cleared retreat spot", 2.5, "Info")
									end,
								})
								a9:AddButton({
									Text = "Teleport To Place",
									Description = "Go to the selected place",
									Callback = function()
										a2.TeleportToPlace(aR("PlaceIdTarget", "17288077662"))
									end,
								})
								a9:AddButton({
									Text = "Filtered Server Hop",
									Callback = function()
										a2.ServerHopFiltered()
									end,
								})
							end
						end
					end
					do
						task.defer(function()
							if S.Unloaded then
								return
							end
							aQ("InitQuestCatalog", a2.BuildQuestCatalog)
							aQ("InitAreas", a2.DiscoverAreas)
							aQ("InitNPCs", a2.DiscoverNPCs, "All")
							aQ("InitPlayers", a2.RefreshPlayers)
						end)
						if aD then
							a4(aD.PlayerAdded:Connect(function()
								if not S.Unloaded then
									aQ("RefreshPlayersAdded", a2.RefreshPlayers)
								end
							end))
							a4(aD.PlayerRemoving:Connect(function()
								if not S.Unloaded then
									aQ("RefreshPlayersRemoved", a2.RefreshPlayers)
								end
							end))
						end
						_tin(S.UnloadHooks, function()
							a2.CancelTravel()
							a2.CleanupWaterPad()
							a2.RestoreBoatSpeed()
							a2.SetCharacterInvisible(_F)
							local a5 = aU()
							if a5 then
								a5.WalkSpeed = 16
								a5.JumpPower = 50
								a5.PlatformStand = _F
							end
							local a6 = aS()
							if a6 then
								for _, p in _ip(a6:GetDescendants()) do
									if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
										p.CanCollide = _T
									end
								end
							end
							for _, a7 in _ip(a2._ModConns) do
								if a7 and a7.Disconnect then
									_pc(function()
										a7:Disconnect()
									end)
								end
							end
							table.clear(a2._ModConns)
						end)
					end
				end
			end)()
			if type(au) == "function" then
				au(at)
			end
		end
		do
			local au = (function()
				return function(av)
					if type(av) ~= "table" then
						return
					end
					local aw = av.Library
					local ax = av.Window
					local ay = av.Tabs or {}
					local S = av.S or {}
					local az = av.State or {}
					local aA = av.Connections or {}
					local aB = av.EspObjects or {}
					local aC = av.SavedOriginals or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.State = S.State or az
					S.Connections = S.Connections or aA
					local function aD(aE)
						if type(aE) ~= "string" or #aE == 0 then
							return nil
						end
						if type(_G) == "table" then
							local aF = _rg(_G, aE)
							if aF ~= nil then
								return aF
							end
							local aG = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(aG) == "function" then
								local ok, aH = _pc(aG)
								if ok and type(aH) == "table" then
									local aI = _rg(aH, aE)
									if aI ~= nil then
										return aI
									end
								end
							end
						end
						return nil
					end
					local function aE()
						local aF = aD("getgenv")
						if type(aF) == "function" then
							local ok, aG = _pc(aF)
							if ok and type(aG) == "table" then
								return aG
							end
						end
						return type(_G) == "table" and _G or {}
					end
					local function aF(aG)
						if game and type(game.GetService) == "function" then
							local ok, aH = _pc(game.GetService, game, aG)
							if ok and aH then
								return aH
							end
						end
						return nil
					end
					local aG = av.Players or aF("Players")
					local aH = av.ReplicatedStorage or aF("ReplicatedStorage")
					local aI = av.RunService or aF("RunService")
					local aJ = av.TweenService or aF("TweenService")
					local aK = av.UserInputService or aF("UserInputService")
					local aL = av.ProximityPromptService or aF("ProximityPromptService")
					local aM = av.TeleportService or aF("TeleportService")
					local aN = av.HttpService or aF("HttpService")
					local aO = av.Lighting or aF("Lighting")
					local aP = av.VirtualUser or aF("VirtualUser")
					local aQ = av.VirtualInputManager or aF("VirtualInputManager")
					local aR = aF("GuiService")
					local aS = aF("Stats")
					local aT = aF("CoreGui")
					local aU = aF("TextChatService")
					local aV = aF("MarketplaceService")
					local aW = av.LocalPlayer or (aG and aG.LocalPlayer)
					local aX = av.CLEAN_SLUG or "Four_Blues"
					local aY = "KatalystHub/FourBluesFree"
					local aZ = av.safeCall
						or function(a0, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, a1, a2 = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:" .. _ts(aX) .. ":M04:" .. _ts(a0) .. "] " .. _ts(a1))
							end
							return ok, a1, a2
						end
					local a0 = av.clearConnection
						or function(a1)
							local a2 = aA[a1]
							if
								a2
								and (
									_tf(a2) == "RBXScriptConnection"
									or (type(a2) == "table" and type(a2.Disconnect) == "function")
								)
							then
								_pc(function()
									a2:Disconnect()
								end)
							end
							aA[a1] = nil
						end
					local a1 = av.getFlag
						or function(a2, a3)
							if type(az) == "table" and az[a2] ~= nil then
								return az[a2]
							end
							if aw and aw.Flags and aw.Flags[a2] ~= nil then
								return aw.Flags[a2]
							end
							if
								aw
								and aw.Options
								and type(aw.Options[a2]) == "table"
								and aw.Options[a2].Value ~= nil
							then
								return aw.Options[a2].Value
							end
							if
								aw
								and aw.Toggles
								and type(aw.Toggles[a2]) == "table"
								and aw.Toggles[a2].Value ~= nil
							then
								return aw.Toggles[a2].Value
							end
							return a3
						end
					local function a2(a3)
						if not aw then
							return _F
						end
						local a4 = aw.Options
						local a5 = aw.Toggles
						return (a4 == nil or a4[a3] == nil) and (a5 == nil or a5[a3] == nil)
					end
					local function a3(a4, a5, a6, a7)
						if aw and type(aw.Notify) == "function" then
							_pc(function()
								aw:Notify({
									Title = _ts(a4 or "Four Blues"),
									Description = _ts(a5 or ""),
									Time = _tn(a6) or 3,
									Duration = _tn(a6) or 3,
									Type = a7,
								})
							end)
						end
					end
					local function a4()
						if workspace ~= nil then
							return workspace
						end
						return aF("Workspace")
					end
					local function a5()
						local ws = a4()
						if ws and _tf(ws) == "Instance" then
							return ws.CurrentCamera
						end
						return nil
					end
					local function a6(a7)
						local p = a7 or aW
						if not p or _tf(p) ~= "Instance" then
							return nil
						end
						return p.Character
					end
					local function a7(a8)
						local a9 = nil
						if _tf(a8) == "Instance" then
							if a8:IsA("Player") then
								a9 = a8.Character
							else
								a9 = a8
							end
						else
							a9 = a6(aW)
						end
						if not a9 or _tf(a9) ~= "Instance" or type(a9.FindFirstChild) ~= "function" then
							return nil
						end
						return a9:FindFirstChild("HumanoidRootPart")
							or a9:FindFirstChild("Torso")
							or a9:FindFirstChild("UpperTorso")
							or a9.PrimaryPart
					end
					local function a8(a9)
						local a_ = nil
						if _tf(a9) == "Instance" then
							if a9:IsA("Player") then
								a_ = a9.Character
							else
								a_ = a9
							end
						else
							a_ = a6(aW)
						end
						if not a_ or _tf(a_) ~= "Instance" or type(a_.FindFirstChildOfClass) ~= "function" then
							return nil
						end
						return a_:FindFirstChildOfClass("Humanoid")
					end
					local function a9(a_, fn)
						for _, ba in _ip(S.StepHooks) do
							if type(ba) == "table" and ba.name == a_ then
								ba.fn = fn
								return
							end
						end
						_tin(S.StepHooks, { name = a_, fn = fn })
					end
					local function a_(ba, fn)
						for _, bc in _ip(S.RenderHooks) do
							if type(bc) == "table" and bc.name == ba then
								bc.fn = fn
								return
							end
						end
						_tin(S.RenderHooks, { name = ba, fn = fn })
					end
					local function ba(fn)
						if type(fn) == "function" then
							_tin(S.UnloadHooks, fn)
						end
					end
					av.VisualsExt = av.VisualsExt or {}
					local bc = av.VisualsExt
					do
						local bd = {
							PlayerESPColor = _cr(0, 210, 255),
							ESPShowLocalPlayer = _F,
							ESPTarget = "",
							ESPTargetOnly = _F,
							ESPNearestOnly = _F,
							ESPBoxes = _T,
							ESPGlow = _T,
							ESPChams = _F,
							ESPShowName = _T,
							ESPShowDist = _T,
							ESPShowHealth = _T,
							ESPShowWeapon = _T,
							ESPDist = 7520,
							EspFont = "JetBrains Mono",
							BoxType = "2D",
							GlowT1 = 0.75,
							GlowT2 = 0.75,
							ChamsFillT = 0.2,
							ChamsColor = _cr(0, 210, 255),
							BoxTopColor = _cr(0, 210, 255),
							BoxBotColor = _cr(255, 255, 255),
							ESPTracers = _F,
							StreamProofESP = _F,
							EspTextSize = 13,
							MobESPBosses = _T,
							MobESPMobs = _T,
							MobESPNearest = _F,
							MobESPBoxes = _T,
							MobESPFilled = _F,
							MobESPGlow = _T,
							MobESPChams = _F,
							MobESPChamsFill = 0.45,
							MobESPName = _T,
							MobESPLevel = _T,
							MobESPHealth = _T,
							MobESPDistance = _T,
							MobESPBoxType = "2D",
							MobESPColor = _cr(255, 110, 95),
							MobESPBossColor = _cr(255, 195, 60),
							MobESPMaxDist = 1500,
							MobESPPicks = {},
							HudEsp = _F,
							HudEspPlayers = _T,
							HudEspMobs = _F,
							HudEspBosses = _T,
							HudEspSelf = _F,
							HudEspTeam = _F,
							HudEspBox = _T,
							HudEspFill = _F,
							HudEspGlow = _T,
							HudEspName = _T,
							HudEspHealth = _T,
							HudEspWill = _T,
							HudEspPosture = _F,
							HudEspDistance = _T,
							HudEspDetails = _T,
							HudEspCooldowns = _F,
							HudEspSkills = _F,
							HudEspPortrait = _F,
							HudEspReal = _F,
							HudEspText = _T,
							HudEspScale = 1.0,
							HudEspSize = 13,
							HudEspLimit = 24,
							HudEspMaxDistance = 2500,
							HudEspPlayerColor = _cr(80, 220, 255),
							HudEspMobColor = _cr(255, 125, 95),
							HudEspBossColor = _cr(255, 195, 60),
							FruitAlert = _F,
							WorldEsp_chests = _F,
							WorldEsp_crates = _F,
							WorldEsp_travel = _F,
							WorldEsp_npcs = _F,
							WorldEsp_stores = _F,
							WorldEsp_trainers = _F,
							WorldEsp_spawns = _F,
							ObjectESP = _F,
							WorldEspBoxes = _T,
							WorldEspGlow = _T,
							WorldEspChams = _F,
							WorldEspName = _T,
							WorldEspDistance = _T,
							WorldEspHealth = _F,
							WorldEspItems = _T,
							WorldEspRarity = _T,
							WorldEspRange = 3500,
							WorldEspColor_chests = _cr(255, 210, 75),
							WorldEspColor_crates = _cr(220, 170, 95),
							WorldEspColor_travel = _cr(115, 240, 175),
							WorldEspColor_npcs = _cr(130, 200, 255),
							WorldEspColor_stores = _cr(255, 160, 105),
							WorldEspColor_trainers = _cr(205, 145, 255),
							WorldEspColor_spawns = _cr(145, 255, 225),
							NoFog = _F,
							NoAtmosphere = _F,
							FullBright = _F,
							Brightness = 2,
							CustomAmbient = _F,
							WorldAmbient = _cr(175, 185, 210),
							TimeOfDay = _F,
							TimeOfDayHour = 14,
							SpectatePlayers = "",
							Force3rdPerson = _F,
							FOVChanger = _F,
							FOV = 70,
							InfZoom = _F,
							Freecam = _F,
							FreeCamSens = 0.3,
							FreeCamSpeed = 12,
							XRay = _F,
							FPSCap = 0,
							No3DRender = _F,
							HideScreen = _F,
							PotatoMode = _F,
							HideMap = _F,
							DealerAlert = _F,
							DealerWant = {},
							DealerBuy = _F,
							CodeInput = "",
							NpcRegion = "All",
							NpcName = "",
							NearbyDist = 500,
							KickNearbyDist = 50,
							StaffDetect = _F,
							StaffKick = _F,
							AutoRetreat = _F,
							RetreatHP = 30,
							AntiKick = _F,
							NoKillbricks = _F,
							AntiRagdoll = _F,
							AntiFling = _F,
							AntiKnockback = _F,
							TPOnDeath = _F,
							SaveSpot = _F,
							HideChar = _F,
							HideOthers = _F,
							HideAllPlayers = _F,
							HideAllNames = _F,
							AttachTargetPlayer = "",
							AttachSelected = _F,
							AttachDist = 3,
							AttachHeight = 0,
							FlingTarget = "",
							FlingPlayer = _F,
							ChatLogger = _F,
							SpamMessage = "",
							SpamDelay = 1000,
							ChatSpammer = _F,
							JoinLeaveLogger = _F,
							HopOrder = "Lowest Ping",
							HopMinPlayers = 0,
							HopMaxPlayers = 24,
							HopMaxLevel = 200,
							HopRegions = {},
							HopSkipVisited = _T,
							ServerPick = "",
							RecentServerPick = "",
							ServerLink = "",
							AutoRejoin = _F,
							KickTimer = _F,
							KickTimerMins = 30,
							HopTimer = _F,
							HopTimerMinutes = 30,
							WebhookURL = "",
							WebhookEvents = {},
						}
						for k, v in _pr(bd) do
							if az[k] == nil then
								az[k] = v
							end
						end
					end
					local M4 = {
						Conns = {},
						StartTime = os.clock(),
						FPSValue = 60,
						FPSFrameCount = 0,
						FPSLastSample = os.clock(),
						Slimetime = { Holder = nil, Cache = {}, EspFontFace = nil, EspFontEnum = Enum.Font.Code, WhitelistMap = {} },
						MobSlimetime = { Holder = nil, Cache = {} },
						HudEsp = { Holder = nil, Cache = {} },
						WorldESP = {
							chests = {},
							crates = {},
							travel = {},
							npcs = {},
							stores = {},
							trainers = {},
							spawns = {},
							fruits = {},
							objects = {},
						},
						SeenFruits = {},
						SeenDealerStock = {},
						LastDealerCheck = 0,
						LightingSaved = nil,
						AtmosphereSaved = {},
						SavedFOV = nil,
						SavedMaxZoom = nil,
						SavedCameraMode = nil,
						Freecam = {
							Active = _F,
							CF = nil,
							Yaw = 0,
							Pitch = 0,
							SavedType = nil,
							SavedWalkSpeed = nil,
							SavedJumpPower = nil,
						},
						XRaySaved = {},
						HideMapSaved = {},
						HiddenPlayersSaved = {},
						HiddenNamesSaved = {},
						HideScreenGui = nil,
						HideScreenLabel = nil,
						SpectatingTarget = nil,
						RetreatCFrame = nil,
						LastDeathCFrame = nil,
						DeathBoundChar = nil,
						StaffRoleCache = {},
						AlertedStaff = {},
						KillbrickSaved = {},
						ChatGui = nil,
						ChatList = nil,
						ChatLines = {},
						ChatConns = {},
						LastSpamAt = 0,
						AntiKickInstalled = _F,
						AutoRejoinInstalled = _F,
						KickDeadline = 0,
						HopDeadline = 0,
						PublicServers = {},
						ServerLabelMap = {},
						RecentServers = {},
						RecentLabelMap = {},
						VisitedServers = {},
						NpcIndex = {},
						NpcByRegion = {},
						WebhookCooldowns = {},
						ClientDataRef = nil,
						WaterModuleRef = nil,
						StepAcc = { WorldEsp = 0, Dealer = 0, Staff = 0, Safety = 0, CharExtras = 0, ChatSpam = 0, Timers = 0, Perf = 0 },
					}
					S.State.Mod04 = M4
					bc.M4 = M4
					bc.ESPObjects = {
						Bootstrap = aB,
						Players = M4.Slimetime.Cache,
						Mobs = M4.MobSlimetime.Cache,
						Hud = M4.HudEsp.Cache,
						World = M4.WorldESP,
					}
					do
						local bd = {
							Common = _cr(205, 210, 220),
							Uncommon = _cr(95, 225, 130),
							Rare = _cr(85, 175, 255),
							Epic = _cr(190, 110, 255),
							Legendary = _cr(255, 185, 55),
							Mythical = _cr(255, 75, 120),
							Boss = _cr(255, 110, 65),
						}
						local be = {
							["Trial"] = _T,
							["Moderator"] = _T,
							["Head Admin"] = _T,
							["HeadAdmin"] = _T,
							["Developer"] = _T,
							["Developers"] = _T,
							["Co-Creator"] = _T,
							["Owner"] = _T,
							["Admin"] = _T,
							["Staff"] = _T,
							["Mod"] = _T,
						}
						local function bf(bh, bi)
							local bj = _ts(bh or ""):lower()
							for _, kw in _ip(bi) do
								if bj:find(kw, 1, _T) then
									return _T
								end
							end
							return _F
						end
						local function bh(bi)
							local n = _mf(_tn(bi) or 0)
							local s = _ts(n)
							while _T do
								local bj, k = s:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
								s = bj
								if k == 0 then
									break
								end
							end
							return s
						end
						local function bi(bj)
							local bk = _mx(0, _mf(_tn(bj) or 0))
							if bk >= 3600 then
								return _sf("%dh %02dm", _mf(bk / 3600), _mf((bk % 3600) / 60))
							elseif bk >= 60 then
								return _sf("%dm %02ds", _mf(bk / 60), bk % 60)
							end
							return _sf("%ds", bk)
						end
						local function bj(bk)
							if not aG or _tf(bk) ~= "Instance" then
								return _F
							end
							for _, bl in _ip(aG:GetPlayers()) do
								if bl.Character and (bk == bl.Character or bk:IsDescendantOf(bl.Character)) then
									return _T
								end
							end
							return _F
						end
						local function bk(bl)
							if _tf(bl) ~= "Instance" or not bl.Parent then
								return nil
							end
							if bl:IsA("BasePart") then
								return bl
							end
							if bl:IsA("Model") then
								return bl.PrimaryPart
									or bl:FindFirstChild("HumanoidRootPart")
									or bl:FindFirstChild("Head")
									or bl:FindFirstChild("Handle")
									or bl:FindFirstChildWhichIsA("BasePart", _T)
							end
							return bl:FindFirstChildWhichIsA("BasePart", _T)
						end
						local function bl(bm)
							if _tf(bm) == "Vector3" then
								return bm
							elseif _tf(bm) == "CFrame" then
								return bm.Position
							elseif _tf(bm) == "Instance" and bm.Parent then
								if bm:IsA("BasePart") then
									return bm.Position
								elseif bm:IsA("Attachment") then
									return bm.WorldPosition
								elseif bm:IsA("Model") then
									local bn = bk(bm)
									if bn then
										return bn.Position
									end
									local ok, cf = _pc(bm.GetPivot, bm)
									if ok and _tf(cf) == "CFrame" then
										return cf.Position
									end
								else
									local bn = bm:FindFirstChildWhichIsA("BasePart", _T)
									if bn then
										return bn.Position
									end
								end
							end
							return nil
						end
						local function bm(bn)
							if _tf(bn) == "CFrame" then
								return bn
							elseif _tf(bn) == "Vector3" then
								return _cf(bn)
							elseif _tf(bn) == "Instance" and bn.Parent then
								if bn:IsA("BasePart") then
									return bn.CFrame
								elseif bn:IsA("Model") then
									local ok, cf = _pc(bn.GetPivot, bn)
									if ok and _tf(cf) == "CFrame" then
										return cf
									end
									local bo = bk(bn)
									if bo then
										return bo.CFrame
									end
								else
									local bo = bn:FindFirstChildWhichIsA("BasePart", _T)
									if bo then
										return bo.CFrame
									end
								end
							end
							return nil
						end
						local function bn()
							if M4.ClientDataRef ~= nil then
								return M4.ClientDataRef or nil
							end
							if not aH then
								return nil
							end
							local bo = aH:FindFirstChild("Modules")
							local bq = bo and bo:FindFirstChild("Client")
							local cd = bq and bq:FindFirstChild("ClientData")
							if cd and cd:IsA("ModuleScript") then
								local ok, br = _pc(require, cd)
								if ok and type(br) == "table" then
									M4.ClientDataRef = br
									return br
								end
							end
							M4.ClientDataRef = _F
							return nil
						end
						local function bo(bq)
							local cd = bn()
							if type(cd) == "table" then
								local br = cd.Data or cd.ServerData or cd
								if type(br) == "table" and br[bq] ~= nil then
									return br[bq]
								end
								if type(cd.Get) == "function" then
									local ok, bs = _pc(cd.Get, cd, bq)
									if ok and bs ~= nil then
										return bs
									end
								end
							end
							if aW then
								local br = aW:GetAttribute(bq)
								if br ~= nil then
									return br
								end
								for _, bs in _ip({ "leaderstats", "Data", "Stats", "Values" }) do
									local bt = aW:FindFirstChild(bs)
									if bt then
										local v = bt:FindFirstChild(bq)
										if v and v:IsA("ValueBase") then
											return v.Value
										end
									end
								end
							end
							return nil
						end
						local function bq()
							if M4.WaterModuleRef == nil and aH then
								local br = aH:FindFirstChild("Modules")
								local shared = br and br:FindFirstChild("Shared")
								local bs = shared and shared:FindFirstChild("Water")
								if bs and bs:IsA("ModuleScript") then
									local ok, bt = _pc(require, bs)
									M4.WaterModuleRef = (ok and bt) or _F
								else
									M4.WaterModuleRef = _F
								end
							end
							local wm = M4.WaterModuleRef
							if type(wm) == "table" and type(wm.GetSeaLevel) == "function" then
								local ok, br = _pc(wm.GetSeaLevel, wm)
								if ok and type(br) == "number" then
									return br
								end
							end
							return 0
						end
						local function br(bs)
							if not bs or _tf(bs) ~= "Instance" or type(bs.FindFirstChildOfClass) ~= "function" then
								return nil
							end
							local bt = bs:FindFirstChildOfClass("Tool")
							if bt then
								return bt.Name
							end
							return nil
						end
						local function bs(bt, bu)
							if bu and _tf(bu) == "Instance" then
								local bw = bu:GetAttribute("Stamina")
									or bu:GetAttribute("Will")
									or bu:GetAttribute("Energy")
								local bx = bu:GetAttribute("MaxStamina")
									or bu:GetAttribute("MaxWill")
									or bu:GetAttribute("MaxEnergy")
								if type(bw) == "number" then
									local by = (type(bx) == "number" and bx > 0) and bx or 100
									return _mc(bw / by, 0, 1), bw, by
								end
							end
							if bt and _tf(bt) == "Instance" then
								local bw = bt:GetAttribute("Stamina") or bt:GetAttribute("Will")
								local bx = bt:GetAttribute("MaxStamina") or bt:GetAttribute("MaxWill")
								if type(bw) == "number" then
									local by = (type(bx) == "number" and bx > 0) and bx or 100
									return _mc(bw / by, 0, 1), bw, by
								end
							end
							return nil, nil, nil
						end
						local function bt()
							if type(av.collectEntities) == "function" then
								local ok, bu = _pc(av.collectEntities)
								if ok and type(bu) == "table" then
									return bu
								end
							end
							local bu = {}
							local ws = a4()
							if not ws then
								return bu
							end
							local bw = ws:FindFirstChild("Entities") or ws
							for _, bx in _ip(bw:GetChildren()) do
								if bx:IsA("Model") and (not aG or not aG:GetPlayerFromCharacter(bx)) then
									local by = bx:FindFirstChildOfClass("Humanoid")
									local bz = bx:FindFirstChild("HumanoidRootPart")
									if by and bz and by.Health > 0 then
										_tin(bu, bx)
									end
								end
							end
							return bu
						end
						local function bu(bw)
							if not bw or _tf(bw) ~= "Instance" then
								return _F
							end
							if bw:GetAttribute("IsBoss") == _T or bw:GetAttribute("Boss") == _T then
								return _T
							end
							local bx = _ts(
								bw:GetAttribute("Rank") or bw:GetAttribute("Tier") or bw:GetAttribute("MobType") or ""
							):lower()
							if bx:find("boss", 1, _T) then
								return _T
							end
							local by = bw:FindFirstChildOfClass("Humanoid")
							if by and by.MaxHealth >= 2500 then
								return _T
							end
							return _F
						end
						local function bw(bx)
							if not bx or _tf(bx) ~= "Instance" then
								return "Mob"
							end
							local by = bx:GetAttribute("NpcName")
							if type(by) == "string" and #by > 0 then
								return by
							end
							local bz = bx:GetAttribute("MobType")
							if type(bz) == "string" and #bz > 0 then
								return bz:gsub("(%l)(%u)", "%1 %2")
							end
							return bx.Name:gsub("(%l)(%u)", "%1 %2")
						end
						local function bx(by)
							if not by or _tf(by) ~= "Instance" then
								return 0
							end
							return _tn(by:GetAttribute("MobLevel") or by:GetAttribute("Level")) or 0
						end
						local function by(bz)
							if type(bz) ~= "string" or #bz == 0 then
								return _F
							end
							if be[bz] then
								return _T
							end
							local bA = bz:lower()
							return bA:find("staff", 1, _T) ~= nil
								or bA:find("admin", 1, _T) ~= nil
								or bA:find("mod", 1, _T) ~= nil
								or bA:find("dev", 1, _T) ~= nil
								or bA:find("owner", 1, _T) ~= nil
						end
						local function bz(bA)
							if not bA or _tf(bA) ~= "Instance" then
								return nil
							end
							local bB = bA.UserId
							local bC = M4.StaffRoleCache[bB]
							if bC ~= nil then
								return bC ~= _F and bC or nil
							end
							if game.CreatorId and game.CreatorId > 0 and bB == game.CreatorId then
								M4.StaffRoleCache[bB] = "Creator"
								return "Creator"
							end
							for _, bD in _ip({ "Role", "Rank", "Staff", "AdminRole", "StaffRank" }) do
								local bE = bA:GetAttribute(bD)
								if bE ~= nil then
									local s = bE == _T and "Staff" or _ts(bE)
									if by(s) then
										M4.StaffRoleCache[bB] = s
										return s
									end
								end
							end
							if game.CreatorType == Enum.CreatorType.Group and game.CreatorId and game.CreatorId > 0 then
								local ok, bD = _pc(bA.GetRoleInGroup, bA, game.CreatorId)
								if ok and type(bD) == "string" and by(bD) then
									M4.StaffRoleCache[bB] = bD
									return bD
								end
							end
							M4.StaffRoleCache[bB] = _F
							return nil
						end
						local function bA(bB)
							if not bB or _tf(bB) ~= "Instance" then
								return a1("WorldEspColor_chests", _cr(255, 210, 75))
							end
							local bC = _ts(bB:GetAttribute("Rarity") or bB:GetAttribute("Tier") or "")
							if bd[bC] then
								return bd[bC]
							end
							local bD = bB.Name:lower()
							if bD:find("myth", 1, _T) then
								return bd.Mythical
							elseif bD:find("legend", 1, _T) or bD:find("gold", 1, _T) then
								return bd.Legendary
							elseif bD:find("boss", 1, _T) then
								return bd.Boss
							elseif bD:find("epic", 1, _T) or bD:find("diamond", 1, _T) then
								return bd.Epic
							elseif bD:find("rare", 1, _T) or bD:find("silver", 1, _T) then
								return bd.Rare
							elseif bD:find("uncommon", 1, _T) then
								return bd.Uncommon
							end
							return a1("WorldEspColor_chests", _cr(255, 210, 75))
						end
						local function bB(bC)
							if not bC or _tf(bC) ~= "Instance" then
								return ""
							end
							local bD = {}
							for _, bE in _ip({ "Contents", "Items", "Loot", "Fruit", "Reward" }) do
								local bF = bC:GetAttribute(bE)
								if bF ~= nil and _ts(bF) ~= "" then
									_tin(bD, _ts(bF))
								end
							end
							local bE = bC:FindFirstChild("Items") or bC:FindFirstChild("Loot")
							if bE then
								for _, bF in _ip(bE:GetChildren()) do
									_tin(bD, bF.Name)
									if #bD >= 3 then
										break
									end
								end
							end
							if #bD > 0 then
								return _tcc(bD, ", ")
							end
							return ""
						end
						local function bC()
							local bD = {}
							local ws = a4()
							if not ws then
								return bD
							end
							local bE = {}
							local bF = {}
							for _, bG in _ip({ "Fruits", "DevilFruits", "Drops", "WorldFruits", "Spawns" }) do
								local f = ws:FindFirstChild(bG)
								if f then
									_tin(bF, f)
								end
							end
							_tin(bF, ws)
							for bG, bH in _ip(bF) do
								local bI = (bG < #bF) and bH:GetDescendants() or bH:GetChildren()
								for _, bJ in _ip(bI) do
									if
										not bE[bJ]
										and (bJ:IsA("Tool") or bJ:IsA("Model") or bJ:IsA("BasePart"))
										and not bj(bJ)
									then
										local bK = bJ.Name:lower()
										if
											bK:find("fruit", 1, _T)
											or bJ:GetAttribute("IsFruit") == _T
											or bJ:GetAttribute("FruitName") ~= nil
										then
											local bL = bk(bJ)
											if bL then
												bE[bJ] = _T
												_tin(
													bD,
													{
														instance = bJ,
														part = bL,
														name = _ts(bJ:GetAttribute("FruitName") or bJ.Name),
													}
												)
											end
										end
									end
								end
							end
							return bD
						end
						local function bD(bE)
							local bF = {}
							local ws = a4()
							if not ws then
								return bF
							end
							local bG = {}
							local bH = {
								chests = { "Chests", "Treasure", "BossChests", "LootChests" },
								crates = { "Crates", "Barrels", "Drops", "Loot" },
								travel = { "Travel", "Inns", "FastTravel", "Docks", "Islands", "Locations" },
								npcs = { "NPCs", "QuestNPCs", "Quests", "Dialogues", "Dialogue" },
								stores = { "Shops", "Stores", "Vendors", "Smiths", "Blacksmiths" },
								trainers = { "Trainers", "Masters", "HakiTrainers", "StyleTrainers" },
								spawns = { "Spawns", "SpawnLocations", "Checkpoints", "Islands" },
							}
							local bI = {
								chests = { "chest", "treasure" },
								crates = { "crate", "barrel", "supply", "box" },
								travel = { "inn", "travel", "dock", "harbor", "port", "island", "boat", "shipwright" },
								npcs = { "quest", "story", "giver", "captain", "mayor", "marine", "pirate" },
								stores = {
									"shop",
									"store",
									"smith",
									"dealer",
									"vendor",
									"merchant",
									"weapon",
									"sword",
									"gun",
									"fruit dealer",
								},
								trainers = {
									"trainer",
									"master",
									"sensei",
									"haki",
									"geppo",
									"soru",
									"rokushiki",
									"blackleg",
									"style",
								},
								spawns = { "spawn", "setspawn", "home", "island" },
							}
							local function bJ(bK)
								if bG[bK] or bj(bK) then
									return
								end
								if not (bK:IsA("Model") or bK:IsA("BasePart") or bK:IsA("SpawnLocation")) then
									return
								end
								if bE == "chests" and bK:GetAttribute("Opened") == _T then
									return
								end
								local bL = bk(bK)
								if not bL then
									return
								end
								bG[bK] = _T
								_tin(
									bF,
									{
										instance = bK,
										part = bL,
										name = _ts(
											bK:GetAttribute("NpcName") or bK:GetAttribute("DisplayName") or bK.Name
										),
									}
								)
							end
							for _, bK in _ip(bH[bE] or {}) do
								local f = ws:FindFirstChild(bK)
								if f then
									for _, bL in _ip(f:GetChildren()) do
										bJ(bL)
									end
								end
							end
							local bK = bI[bE] or {}
							for _, bL in _ip(ws:GetDescendants()) do
								if
									not bG[bL]
									and (bL:IsA("Model") or bL:IsA("BasePart") or bL:IsA("SpawnLocation"))
									and not bj(bL)
								then
									local bM = bL.Name
										.. " "
										.. _ts(bL:GetAttribute("NpcName") or "")
										.. " "
										.. _ts(bL:GetAttribute("Role") or "")
									if bf(bM, bK) then
										if bE == "npcs" or bE == "stores" or bE == "trainers" then
											if
												bL:IsA("Model")
												and (
													bL:FindFirstChildOfClass("Humanoid")
													or bL:FindFirstChildWhichIsA("ProximityPrompt", _T)
												)
											then
												bJ(bL)
											elseif
												bL:IsA("BasePart") and bL:FindFirstChildWhichIsA("ProximityPrompt")
											then
												bJ(bL)
											end
										else
											bJ(bL)
										end
									end
								end
							end
							return bF
						end
						local function bE()
							local ws = a4()
							if not ws then
								return nil
							end
							for _, bF in _ip({ "NPCs", "Shops", "Vendors", "Dealers" }) do
								local bG = ws:FindFirstChild(bF)
								if bG then
									for _, bH in _ip(bG:GetDescendants()) do
										local bI = (bH.Name .. " " .. _ts(bH:GetAttribute("NpcName") or "")):lower()
										if
											(bH:IsA("Model") or bH:IsA("BasePart"))
											and (
												bI:find("dealer", 1, _T)
												or (bI:find("fruit", 1, _T) and bI:find("shop", 1, _T))
											)
										then
											local bJ = bk(bH)
											if bJ then
												return bH, bJ
											end
										end
									end
								end
							end
							for _, bF in _ip(ws:GetDescendants()) do
								if (bF:IsA("Model") or bF:IsA("BasePart")) and not bj(bF) then
									local bG = (bF.Name .. " " .. _ts(bF:GetAttribute("NpcName") or "")):lower()
									if
										bG:find("fruit dealer", 1, _T)
										or bG:find("devil fruit dealer", 1, _T)
										or bG:find("bloxy dealer", 1, _T)
									then
										local bH = bk(bF)
										if bH then
											return bF, bH
										end
									end
								end
							end
							return nil, nil
						end
						bc.hasAnyKeyword = bf
						bc.formatCommas = bh
						bc.formatDuration = bi
						bc.isLikelyPlayerDescendant = bj
						bc.resolveWorldPart = bk
						bc.resolveWorldPosition = bl
						bc.resolveWorldCFrame = bm
						bc.getPlayerStat = bo
						bc.getSeaLevel = bq
						bc.getPlayerWeapon = br
						bc.getPlayerWillOrStamina = bs
						bc.collectEntities = bt
						bc.isMobBoss = bu
						bc.getMobDisplayName = bw
						bc.getMobLevel = bx
						bc.resolveStaffRole = bz
						bc.getChestRarityColor = bA
						bc.describeChestContents = bB
						bc.collectDevilFruits = bC
						bc.collectWorldByCategory = bD
						bc.findFruitDealer = bE
					end
					do
						local bd = aD("Drawing")
						local function be()
							return type(bd) == "table" and type(bd.new) == "function"
						end
						local function bf(bh, bi)
							if not be() then
								return nil
							end
							local ok, bj = _pc(bd.new, bh)
							if not ok or not bj then
								return nil
							end
							if type(bi) == "table" then
								for k, v in _pr(bi) do
									_pc(function()
										bj[k] = v
									end)
								end
							end
							return bj
						end
						local function bh(bi)
							if not bi then
								return
							end
							_pc(function()
								bi.Visible = _F
							end)
							_pc(function()
								if type(bi.Remove) == "function" then
									bi:Remove()
								elseif type(bi.Destroy) == "function" then
									bi:Destroy()
								end
							end)
						end
						local bi = {
							["JetBrains Mono"] = Enum.Font.Code,
							["Code"] = Enum.Font.Code,
							["Space Mono"] = Enum.Font.Code,
							["Cutive Mono"] = Enum.Font.Code,
							["IBM Plex Mono"] = Enum.Font.RobotoMono,
							["RobotoMono"] = Enum.Font.RobotoMono,
							["Ubuntu Mono"] = Enum.Font.Ubuntu,
							["Courier Prime"] = Enum.Font.Code,
							["GothamBold"] = Enum.Font.GothamBold,
							["Poppins"] = Enum.Font.Gotham,
							["Chakra Petch"] = Enum.Font.SciFi,
							["Orbitron"] = Enum.Font.SciFi,
							["Minecraftia"] = Enum.Font.Arcade,
						}
						local function bj(bk)
							local bl = _ts(bk or "JetBrains Mono")
							if bi[bl] then
								return bi[bl]
							end
							for k, v in _pr(bi) do
								if k:lower() == bl:lower() then
									return v
								end
							end
							return Enum.Font.Code
						end
						local function bk(bl)
							local bm = aD("isfile")
							local bn = aD("writefile")
							local bo = aD("makefolder")
							local bq = aD("getcustomasset")
							if
								bl == "JetBrains Mono"
								and type(bm) == "function"
								and type(bn) == "function"
								and type(bq) == "function"
								and aN
							then
								local br = "KatalystHub/assets/fonts/JetBrainsMono-Medium.ttf"
								local bs = "KatalystHub/assets/fonts/JetBrainsMono.font"
								local bt, bu = _pc(bm, br)
								if bt and bu then
									if type(bo) == "function" then
										_pc(bo, "KatalystHub")
										_pc(bo, "KatalystHub/assets")
										_pc(bo, "KatalystHub/assets/fonts")
									end
									local bw, bx = _pc(bq, br)
									if bw and type(bx) == "string" and #bx > 0 then
										_pc(function()
											local by = aN:JSONEncode({
												name = "JetBrains Mono",
												faces = { { name = "Medium", weight = 500, style = "normal", assetId = bx } },
											})
											bn(bs, by)
										end)
										local by, bz = _pc(bq, bs)
										if
											by
											and type(bz) == "string"
											and type(Font) == "table"
											and type(Font.new) == "function"
										then
											local bA, bB =
												_pc(Font.new, bz, Enum.FontWeight.Medium, Enum.FontStyle.Normal)
											if bA and bB then
												return bB
											end
										end
									end
								end
							end
							local br = bj(bl)
							if type(Font) == "table" and type(Font.fromEnum) == "function" then
								local bs, bt = _pc(Font.fromEnum, br)
								if bs and bt then
									return bt
								end
							end
							return nil
						end
						local function bl()
							local bm = aD("gethui")
							if type(bm) == "function" then
								local ok, ui = _pc(bm)
								if ok and _tf(ui) == "Instance" then
									return ui
								end
							end
							if aT then
								return aT
							end
							if aW then
								return aW:FindFirstChild("PlayerGui")
							end
							return nil
						end
						local function bm(bn, bo)
							local bq = _iw(bn)
							if type(bo) == "table" then
								local br = bo.Parent
								for k, v in _pr(bo) do
									if k ~= "Parent" then
										_pc(function()
											bq[k] = v
										end)
									end
								end
								if br then
									bq.Parent = br
								end
							end
							return bq
						end
						local function bn()
							if M4.Slimetime.Holder and M4.Slimetime.Holder.Parent then
								return M4.Slimetime.Holder
							end
							local bo = bl()
							if not bo then
								return nil
							end
							local bq = bm(
								"ScreenGui",
								{
									Name = "KatalystHub_FourBlues_SlimeESP",
									ResetOnSpawn = _F,
									IgnoreGuiInset = _T,
									DisplayOrder = 9998,
									ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
									Parent = bo,
								}
							)
							M4.Slimetime.Holder = bq
							return bq
						end
						local function bo(bq)
							table.clear(M4.Slimetime.WhitelistMap)
							local br = _ts(bq or "")
							for bs in br:gmatch("[^,%s]+") do
								local bt = bs:match("^%s*(.-)%s*$"):lower()
								if bt ~= "" then
									M4.Slimetime.WhitelistMap[bt] = _T
								end
							end
						end
						local function bq(br)
							az.EspFont = _ts(br or "JetBrains Mono")
							M4.Slimetime.EspFontEnum = bj(az.EspFont)
							M4.Slimetime.EspFontFace = bk(az.EspFont)
							local bs = M4.Slimetime.Holder
							if bs and bs.Parent then
								for _, bt in _ip(bs:GetDescendants()) do
									if bt:IsA("TextLabel") then
										if M4.Slimetime.EspFontFace then
											_pc(function()
												bt.FontFace = M4.Slimetime.EspFontFace
											end)
										else
											bt.Font = M4.Slimetime.EspFontEnum
										end
									end
								end
							end
						end
						local function br(bs)
							local bt = bn()
							if not bt then
								return nil
							end
							local bu = a1("BoxTopColor", a1("PlayerESPColor", _cr(0, 210, 255)))
							local bw = a1("BoxBotColor", _cr(255, 255, 255))
							local bx = M4.Slimetime.EspFontEnum or Enum.Font.Code
							local by = _tn(a1("EspTextSize", 13)) or 13
							local bz = {}
							local bA = bm(
								"Frame",
								{
									Name = "Target_" .. bs.Name,
									Parent = bt,
									Visible = _F,
									BackgroundTransparency = 1,
									BorderSizePixel = 0,
								}
							)
							bz.TargetHolder = bA
							bz.TopHolder = bm(
								"Frame",
								{
									Parent = bA,
									AutomaticSize = Enum.AutomaticSize.Y,
									BackgroundTransparency = 1,
									AnchorPoint = _v2(0, 1),
									Position = _un(0, -2, 0, -5),
									Size = _un(1, 4, 0, 0),
								}
							)
							bz.BottomHolder = bm(
								"Frame",
								{
									Parent = bA,
									AutomaticSize = Enum.AutomaticSize.Y,
									BackgroundTransparency = 1,
									Position = _un(0, -2, 1, 3),
									Size = _un(1, 4, 0, 0),
								}
							)
							bm(
								"UIListLayout",
								{
									Parent = bz.TopHolder,
									VerticalAlignment = Enum.VerticalAlignment.Bottom,
									HorizontalAlignment = Enum.HorizontalAlignment.Center,
									Padding = UDim.new(0, 1),
									SortOrder = Enum.SortOrder.LayoutOrder,
								}
							)
							bm(
								"UIListLayout",
								{
									Parent = bz.BottomHolder,
									HorizontalAlignment = Enum.HorizontalAlignment.Center,
									Padding = UDim.new(0, 0),
									SortOrder = Enum.SortOrder.LayoutOrder,
								}
							)
							bz.BoxGlow = bm(
								"ImageLabel",
								{
									Parent = bA,
									Image = "rbxassetid://110204605000367",
									ScaleType = Enum.ScaleType.Slice,
									SliceCenter = Rect.new(_v2(21, 21), _v2(79, 79)),
									ImageTransparency = 0.65,
									ResampleMode = Enum.ResamplerMode.Pixelated,
									BackgroundTransparency = 1,
									Position = _uo(-21, -21),
									Size = _un(1, 42, 1, 42),
									BorderSizePixel = 0,
								}
							)
							bz.BoxGlowGradient = bm(
								"UIGradient",
								{
									Parent = bz.BoxGlow,
									Rotation = 90,
									Color = ColorSequence.new({
										ColorSequenceKeypoint.new(0, bu),
										ColorSequenceKeypoint.new(1, bw),
									}),
									Transparency = NumberSequence.new({
										NumberSequenceKeypoint.new(0, _tn(a1("GlowT1", 0.75)) or 0.75),
										NumberSequenceKeypoint.new(1, _tn(a1("GlowT2", 0.75)) or 0.75),
									}),
								}
							)
							bz.BoxOutlineHolder = bm(
								"Frame",
								{ Parent = bA, BackgroundTransparency = 1, Size = _us(1, 1), BorderSizePixel = 0 }
							)
							bz.BoxOutline = bm(
								"UIStroke",
								{
									Parent = bz.BoxOutlineHolder,
									Thickness = 2.2,
									Color = _cn(0, 0, 0),
									Transparency = 0.2,
									LineJoinMode = Enum.LineJoinMode.Miter,
								}
							)
							bz.BoxInlineHolder = bm(
								"Frame",
								{ Parent = bA, BackgroundTransparency = 1, Size = _us(1, 1), BorderSizePixel = 0 }
							)
							bz.BoxInline = bm(
								"UIStroke",
								{
									Parent = bz.BoxInlineHolder,
									Thickness = 1,
									Color = _cn(1, 1, 1),
									LineJoinMode = Enum.LineJoinMode.Miter,
								}
							)
							bz.BoxInlineGradient = bm(
								"UIGradient",
								{
									Parent = bz.BoxInline,
									Rotation = 90,
									Color = ColorSequence.new({
										ColorSequenceKeypoint.new(0, bu),
										ColorSequenceKeypoint.new(1, bw),
									}),
								}
							)
							local bB = bm(
								"Frame",
								{ Parent = bA, Visible = _F, BackgroundTransparency = 1, Size = _us(1, 1), BorderSizePixel = 0 }
							)
							bz.CornerHolder = bB
							bz.Corners = {}
							local bC = {
								{ ax = 0, ay = 0, px = 0, py = 0, horiz = _T },
								{ ax = 0, ay = 0, px = 0, py = 0, horiz = _F },
								{ ax = 1, ay = 0, px = 1, py = 0, horiz = _T },
								{ ax = 1, ay = 0, px = 1, py = 0, horiz = _F },
								{ ax = 0, ay = 1, px = 0, py = 1, horiz = _T },
								{ ax = 0, ay = 1, px = 0, py = 1, horiz = _F },
								{ ax = 1, ay = 1, px = 1, py = 1, horiz = _T },
								{ ax = 1, ay = 1, px = 1, py = 1, horiz = _F },
							}
							for _, bD in _ip(bC) do
								local bE = bm(
									"Frame",
									{
										Parent = bB,
										AnchorPoint = _v2(bD.ax, bD.ay),
										Position = _us(bD.px, bD.py),
										Size = bD.horiz and _un(0.28, 0, 0, 2) or _un(0, 2, 0.24, 0),
										BackgroundColor3 = bu,
										BorderSizePixel = 0,
									}
								)
								_tin(bz.Corners, bE)
							end
							bz.HealthBarBg = bm(
								"Frame",
								{
									Parent = bA,
									AnchorPoint = _v2(1, 0),
									Position = _un(0, -4, 0, 0),
									Size = _un(0, 4, 1, 0),
									BackgroundColor3 = _cr(16, 16, 20),
									BorderColor3 = _cn(0, 0, 0),
									BorderSizePixel = 1,
								}
							)
							bz.HealthBarFill = bm(
								"Frame",
								{
									Parent = bz.HealthBarBg,
									AnchorPoint = _v2(0, 1),
									Position = _us(0, 1),
									Size = _us(1, 1),
									BackgroundColor3 = _cr(80, 240, 120),
									BorderSizePixel = 0,
								}
							)
							bz.StamBarBg = bm(
								"Frame",
								{
									Parent = bA,
									Visible = _F,
									AnchorPoint = _v2(0, 0),
									Position = _un(1, 4, 0, 0),
									Size = _un(0, 3, 1, 0),
									BackgroundColor3 = _cr(16, 16, 20),
									BorderColor3 = _cn(0, 0, 0),
									BorderSizePixel = 1,
								}
							)
							bz.StamBarFill = bm(
								"Frame",
								{
									Parent = bz.StamBarBg,
									AnchorPoint = _v2(0, 1),
									Position = _us(0, 1),
									Size = _us(1, 1),
									BackgroundColor3 = _cr(85, 195, 255),
									BorderSizePixel = 0,
								}
							)
							local function bD(bE, bF, bG, sz)
								local bH = bm(
									"TextLabel",
									{
										Parent = bE,
										LayoutOrder = bF,
										AutomaticSize = Enum.AutomaticSize.XY,
										Size = _un(0, 0, 0, 0),
										BackgroundTransparency = 1,
										Text = "",
										TextColor3 = bG or _cn(1, 1, 1),
										TextStrokeTransparency = 0.25,
										TextStrokeColor3 = _cn(0, 0, 0),
										Font = bx,
										TextSize = sz or by,
										Visible = _F,
									}
								)
								if M4.Slimetime.EspFontFace then
									_pc(function()
										bH.FontFace = M4.Slimetime.EspFontFace
									end)
								end
								return bH
							end
							bz.NameLabel = bD(bz.TopHolder, 1, bu, by)
							bz.DistLabel = bD(bz.BottomHolder, 1, _cr(220, 232, 245), _mx(10, by - 1))
							bz.WeaponLabel = bD(bz.BottomHolder, 2, _cr(255, 215, 130), _mx(10, by - 1))
							bz.HealthLabel = bD(bz.BottomHolder, 3, _cr(145, 245, 175), _mx(10, by - 1))
							bz.Highlight = bm(
								"Highlight",
								{
									Name = "ZeroFB_SlimeChams",
									DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
									Enabled = _F,
									FillColor = a1("ChamsColor", bu),
									OutlineColor = bu,
									FillTransparency = _tn(a1("ChamsFillT", 0.2)) or 0.2,
								}
							)
							if be() then
								bz.DrawBox = bf("Square", { Visible = _F, Thickness = 1.4, Filled = _F, Color = bu })
								bz.DrawTracer =
									bf("Line", { Visible = _F, Thickness = 1.2, Transparency = 0.85, Color = bu })
								bz.DrawHealthBg = bf("Square", { Visible = _F, Filled = _T, Color = _cr(16, 16, 20) })
								bz.DrawHealthFill =
									bf("Square", { Visible = _F, Filled = _T, Color = _cr(80, 240, 120) })
								bz.DrawTopText = bf(
									"Text",
									{ Visible = _F, Center = _T, Outline = _T, Size = by, Color = bu, Text = "" }
								)
								bz.DrawBotText = bf(
									"Text",
									{ Visible = _F, Center = _T, Outline = _T, Size = _mx(10, by - 1), Color = _cr(
										225,
										232,
										245
									), Text = "" }
								)
							end
							local bE = { Model = bs, Objects = bz }
							M4.Slimetime.Cache[bs] = bE
							return bE
						end
						local function bs(bt)
							if not bt or not bt.Objects then
								return
							end
							local bu = bt.Objects
							if bu.TargetHolder and bu.TargetHolder.Parent then
								bu.TargetHolder.Visible = _F
							end
							if bu.Highlight and bu.Highlight.Parent then
								bu.Highlight.Enabled = _F
							end
							for _, dk in _ip({
								"DrawBox",
								"DrawTracer",
								"DrawHealthBg",
								"DrawHealthFill",
								"DrawTopText",
								"DrawBotText",
							}) do
								if bu[dk] then
									_pc(function()
										bu[dk].Visible = _F
									end)
								end
							end
						end
						local function bt(bu)
							local bw = M4.Slimetime.Cache[bu]
							if not bw then
								return
							end
							local bx = bw.Objects
							if bx then
								if bx.TargetHolder then
									_pc(function()
										bx.TargetHolder:Destroy()
									end)
								end
								if bx.Highlight then
									_pc(function()
										bx.Highlight:Destroy()
									end)
								end
								for _, dk in _ip({
									"DrawBox",
									"DrawTracer",
									"DrawHealthBg",
									"DrawHealthFill",
									"DrawTopText",
									"DrawBotText",
								}) do
									if bx[dk] then
										bh(bx[dk])
									end
								end
							end
							M4.Slimetime.Cache[bu] = nil
						end
						local function bu(bw, bx)
							if not bw or not bx then
								return nil
							end
							local ok, cf, by = _pc(bw.GetBoundingBox, bw)
							if not ok or _tf(cf) ~= "CFrame" or _tf(by) ~= "Vector3" then
								local bz = a7(bw)
								if not bz then
									return nil
								end
								cf = bz.CFrame
								by = _vn(4, 5.5, 2)
							end
							local bz = by * 0.5
							local bA, bB = math.huge, math.huge
							local bC, bD = -math.huge, -math.huge
							local bE = _F
							for ix = -1, 1, 2 do
								for iy = -1, 1, 2 do
									for iz = -1, 1, 2 do
										local bF = cf:PointToWorldSpace(_vn(bz.X * ix, bz.Y * iy, bz.Z * iz))
										local vp, bG = bx:WorldToViewportPoint(bF)
										if vp.Z > 0 then
											if bG then
												bE = _T
											end
											bA = _mn(bA, vp.X)
											bB = _mn(bB, vp.Y)
											bC = _mx(bC, vp.X)
											bD = _mx(bD, vp.Y)
										end
									end
								end
							end
							if not bE or bA >= bC or bB >= bD then
								return nil
							end
							return bA, bB, bC - bA, bD - bB
						end
						local function bw()
							local bx = a1("PlayerESPEnabled", _F) or a1("ESPChams", _F)
							local by = a5()
							if not bx or not by or not aG then
								for _, bz in _pr(M4.Slimetime.Cache) do
									bs(bz)
								end
								return
							end
							bo(a1("ESPWhitelist", ""))
							local bz = a1("ESPShowLocalPlayer", _F)
							local bA = a1("ESPTargetOnly", _F)
							local bB = _ts(a1("ESPTarget", "") or "")
							local bC = a1("ESPNearestOnly", _F)
							local bD = _tn(a1("ESPDist", 7520)) or 7520
							local bE = a1("StreamProofESP", _F) and be()
							local bF = a1("ESPBoxes", _T)
							local bG = a1("ESPGlow", _T)
							local bH = a1("ESPChams", _F)
							local bI = a1("ESPShowName", _T)
							local bJ = a1("ESPShowDist", _T)
							local bK = a1("ESPShowHealth", _T)
							local bL = a1("ESPShowWeapon", _T)
							local bM = a1("ESPTracers", _F)
							local bN = _ts(a1("BoxType", "2D"))
							local bO = a1("BoxTopColor", a1("PlayerESPColor", _cr(0, 210, 255)))
							local bP = a1("BoxBotColor", _cr(255, 255, 255))
							local bQ = a1("ChamsColor", bO)
							local bR = _tn(a1("ChamsFillT", 0.2)) or 0.2
							local bS = _tn(a1("GlowT1", 0.75)) or 0.75
							local bT = _tn(a1("GlowT2", 0.75)) or 0.75
							local bU = by.CFrame.Position
							local bV = a7(aW)
							if bV then
								bU = bV.Position
							end
							local bW = {}
							local bX = nil
							local bY = math.huge
							for _, bZ in _ip(aG:GetPlayers()) do
								if (bZ ~= aW or bz) and bZ.Character then
									local b0 = bZ.Name:lower()
									local b1 = bZ.DisplayName:lower()
									local b2 = M4.Slimetime.WhitelistMap[b0] or M4.Slimetime.WhitelistMap[b1]
									if not b2 and bA and #bB > 0 then
										local tl = bB:lower()
										if not (b0 == tl or b1 == tl or bB:find(bZ.Name, 1, _T)) then
											b2 = _T
										end
									end
									if not b2 then
										local r = a7(bZ.Character)
										local h = a8(bZ.Character)
										if r and h and h.Health > 0 then
											local b3 = (r.Position - bU).Magnitude
											if b3 <= bD then
												bW[bZ.Character] = { plr = bZ, hum = h, dist = b3 }
												if b3 < bY then
													bY = b3
													bX = bZ.Character
												end
											end
										end
									end
								end
							end
							for bZ in _pr(M4.Slimetime.Cache) do
								if not bZ or not bZ.Parent or not bW[bZ] or (bC and bZ ~= bX) then
									if not bZ or not bZ.Parent then
										bt(bZ)
									else
										bs(M4.Slimetime.Cache[bZ])
									end
								end
							end
							local bZ = by.ViewportSize
							for b0, b1 in _pr(bW) do
								if not bC or b0 == bX then
									local b2 = M4.Slimetime.Cache[b0] or br(b0)
									if b2 and b2.Objects then
										local b3 = b2.Objects
										local x, y, w, b4 = bu(b0, by)
										if x and y and w and b4 then
											local b5 = b1.hum.MaxHealth > 0 and _mc(
												b1.hum.Health / b1.hum.MaxHealth,
												0,
												1
											) or 1
											local b6 = _cr(_mf(255 * (1 - b5)), _mf(235 * b5), 95)
											local b7 = bL and bc.getPlayerWeapon(b0) or nil
											local b8 = bc.getPlayerWillOrStamina(b1.plr, b0)
											if b3.Highlight then
												b3.Highlight.Adornee = b0
												b3.Highlight.Parent = b0
												b3.Highlight.Enabled = bH
												b3.Highlight.FillColor = bQ
												b3.Highlight.OutlineColor = bO
												b3.Highlight.FillTransparency = bR
											end
											if bE then
												b3.TargetHolder.Visible = _F
												if b3.DrawBox then
													b3.DrawBox.Visible = bF
													b3.DrawBox.Position = _v2(x, y)
													b3.DrawBox.Size = _v2(w, b4)
													b3.DrawBox.Color = bO
												end
												if b3.DrawTracer then
													b3.DrawTracer.Visible = bM
													b3.DrawTracer.From = _v2(bZ.X * 0.5, bZ.Y)
													b3.DrawTracer.To = _v2(x + w * 0.5, y + b4)
													b3.DrawTracer.Color = bO
												end
												if b3.DrawHealthBg and b3.DrawHealthFill then
													b3.DrawHealthBg.Visible = bK
													b3.DrawHealthFill.Visible = bK
													b3.DrawHealthBg.Position = _v2(x - 6, y)
													b3.DrawHealthBg.Size = _v2(3, b4)
													local b9 = _mx(1, b4 * b5)
													b3.DrawHealthFill.Position = _v2(x - 6, y + (b4 - b9))
													b3.DrawHealthFill.Size = _v2(3, b9)
													b3.DrawHealthFill.Color = b6
												end
												if b3.DrawTopText then
													b3.DrawTopText.Visible = bI
													b3.DrawTopText.Position = _v2(x + w * 0.5, y - 16)
													b3.DrawTopText.Color = bO
													b3.DrawTopText.Text = b1.plr.DisplayName
												end
												if b3.DrawBotText then
													local b9 = {}
													if bJ then
														_tin(b9, _sf("[%dm]", _mf(b1.dist)))
													end
													if b7 then
														_tin(b9, "[" .. b7 .. "]")
													end
													b3.DrawBotText.Visible = #b9 > 0
													b3.DrawBotText.Position = _v2(x + w * 0.5, y + b4 + 3)
													b3.DrawBotText.Text = _tcc(b9, " ")
												end
											else
												for _, dk in _ip({
													"DrawBox",
													"DrawTracer",
													"DrawHealthBg",
													"DrawHealthFill",
													"DrawTopText",
													"DrawBotText",
												}) do
													if b3[dk] then
														_pc(function()
															b3[dk].Visible = _F
														end)
													end
												end
												b3.TargetHolder.Visible = _T
												b3.TargetHolder.Position = _uo(_mf(x), _mf(y))
												b3.TargetHolder.Size = _uo(_mx(8, _mf(w)), _mx(12, _mf(b4)))
												local b9 = bN == "Corner"
												b3.BoxOutlineHolder.Visible = bF and not b9
												b3.BoxInlineHolder.Visible = bF and not b9
												b3.CornerHolder.Visible = bF and b9
												b3.BoxGlow.Visible = bF and bG
												local b_ = ColorSequence.new({
													ColorSequenceKeypoint.new(0, bO),
													ColorSequenceKeypoint.new(1, bP),
												})
												b3.BoxInlineGradient.Color = b_
												b3.BoxGlowGradient.Color = b_
												b3.BoxGlowGradient.Transparency = NumberSequence.new({
													NumberSequenceKeypoint.new(0, bS),
													NumberSequenceKeypoint.new(1, bT),
												})
												if b9 then
													for _, ca in _ip(b3.Corners) do
														ca.BackgroundColor3 = bO
													end
												end
												b3.HealthBarBg.Visible = bK
												b3.HealthBarFill.Size = _us(1, b5)
												b3.HealthBarFill.BackgroundColor3 = b6
												if b8 then
													b3.StamBarBg.Visible = bK
													b3.StamBarFill.Size = _us(1, b8)
												else
													b3.StamBarBg.Visible = _F
												end
												b3.NameLabel.Visible = bI
												b3.NameLabel.TextColor3 = bO
												b3.NameLabel.Text = b1.plr.DisplayName
												b3.DistLabel.Visible = bJ
												b3.DistLabel.Text = _sf("%dm", _mf(b1.dist))
												if b7 then
													b3.WeaponLabel.Visible = _T
													b3.WeaponLabel.Text = b7
												else
													b3.WeaponLabel.Visible = _F
												end
												b3.HealthLabel.Visible = bK
												b3.HealthLabel.Text =
													_sf("%d/%d", _mf(b1.hum.Health), _mf(b1.hum.MaxHealth))
											end
										else
											bs(b2)
										end
									end
								end
							end
						end
						bc.hasDrawing = be
						bc.createDrawingSafe = bf
						bc.removeDrawingSafe = bh
						bc.createObj = bm
						bc.setSlimetimeFont = bq
						bc.computeScreenBox = bu
						bc.updatePlayerEspRender = bw
						bc.clearAllSlimetime = function()
							for bx in _pr(M4.Slimetime.Cache) do
								bt(bx)
							end
							if M4.Slimetime.Holder then
								_pc(function()
									M4.Slimetime.Holder:Destroy()
								end)
								M4.Slimetime.Holder = nil
							end
						end
						a_("Mod04_PlayerSlimetimeESP", bw)
						ba(bc.clearAllSlimetime)
					end
					do
						local bd = function()
							local be = aD("gethui")
							if type(be) == "function" then
								local ok, ui = _pc(be)
								if ok and _tf(ui) == "Instance" then
									return ui
								end
							end
							if aT then
								return aT
							end
							if aW then
								return aW:FindFirstChild("PlayerGui")
							end
							return nil
						end
						local be = bc.createObj
						local bf = bc.computeScreenBox
						local function bh()
							if M4.MobSlimetime.Holder and M4.MobSlimetime.Holder.Parent then
								return M4.MobSlimetime.Holder
							end
							local bi = bd()
							if not bi then
								return nil
							end
							local bj = be(
								"ScreenGui",
								{
									Name = "KatalystHub_FourBlues_MobESP",
									ResetOnSpawn = _F,
									IgnoreGuiInset = _T,
									DisplayOrder = 9997,
									ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
									Parent = bi,
								}
							)
							M4.MobSlimetime.Holder = bj
							return bj
						end
						local function bi()
							if M4.HudEsp.Holder and M4.HudEsp.Holder.Parent then
								return M4.HudEsp.Holder
							end
							local bj = bd()
							if not bj then
								return nil
							end
							local bk = be(
								"ScreenGui",
								{
									Name = "KatalystHub_FourBlues_HudESP",
									ResetOnSpawn = _F,
									IgnoreGuiInset = _T,
									DisplayOrder = 9996,
									ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
									Parent = bj,
								}
							)
							M4.HudEsp.Holder = bk
							return bk
						end
						local function bj(bk)
							local bl = bh()
							if not bl then
								return nil
							end
							local bm = {}
							local bn = be(
								"Frame",
								{ Name = "Mob_" .. bk.Name, Parent = bl, Visible = _F, BackgroundTransparency = 1, BorderSizePixel = 0 }
							)
							bm.Root = bn
							bm.Fill = be(
								"Frame",
								{ Parent = bn, Visible = _F, Size = _us(1, 1), BackgroundTransparency = 0.84, BorderSizePixel = 0 }
							)
							bm.Outline = be(
								"UIStroke",
								{ Parent = bn, Thickness = 1.4, Color = _cr(255, 110, 95), LineJoinMode = Enum.LineJoinMode.Miter }
							)
							bm.Glow = be(
								"ImageLabel",
								{
									Parent = bn,
									Image = "rbxassetid://110204605000367",
									ScaleType = Enum.ScaleType.Slice,
									SliceCenter = Rect.new(_v2(21, 21), _v2(79, 79)),
									ImageTransparency = 0.65,
									BackgroundTransparency = 1,
									Position = _uo(-18, -18),
									Size = _un(1, 36, 1, 36),
									BorderSizePixel = 0,
								}
							)
							bm.HealthBg = be(
								"Frame",
								{
									Parent = bn,
									AnchorPoint = _v2(1, 0),
									Position = _un(0, -4, 0, 0),
									Size = _un(0, 3, 1, 0),
									BackgroundColor3 = _cr(16, 16, 20),
									BorderSizePixel = 1,
									BorderColor3 = _cn(0, 0, 0),
								}
							)
							bm.HealthFill = be(
								"Frame",
								{
									Parent = bm.HealthBg,
									AnchorPoint = _v2(0, 1),
									Position = _us(0, 1),
									Size = _us(1, 1),
									BackgroundColor3 = _cr(85, 235, 120),
									BorderSizePixel = 0,
								}
							)
							bm.TopLabel = be(
								"TextLabel",
								{
									Parent = bn,
									AnchorPoint = _v2(0.5, 1),
									Position = _un(0.5, 0, 0, -3),
									AutomaticSize = Enum.AutomaticSize.XY,
									Size = _uo(0, 0),
									BackgroundTransparency = 1,
									Font = M4.Slimetime.EspFontEnum or Enum.Font.Code,
									TextSize = 12,
									TextStrokeTransparency = 0.2,
									TextColor3 = _cr(255, 195, 60),
									Text = "",
								}
							)
							bm.BotLabel = be(
								"TextLabel",
								{
									Parent = bn,
									AnchorPoint = _v2(0.5, 0),
									Position = _un(0.5, 0, 1, 2),
									AutomaticSize = Enum.AutomaticSize.XY,
									Size = _uo(0, 0),
									BackgroundTransparency = 1,
									Font = M4.Slimetime.EspFontEnum or Enum.Font.Code,
									TextSize = 11,
									TextStrokeTransparency = 0.25,
									TextColor3 = _cr(220, 230, 240),
									Text = "",
								}
							)
							bm.Highlight = be(
								"Highlight",
								{
									Name = "ZeroFB_MobCham",
									DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
									Enabled = _F,
									FillTransparency = 0.45,
								}
							)
							local bo = { Mob = bk, Objects = bm }
							M4.MobSlimetime.Cache[bk] = bo
							return bo
						end
						local function bk(bl)
							local bm = M4.MobSlimetime.Cache[bl]
							if not bm then
								return
							end
							if bm.Objects then
								if bm.Objects.Root then
									_pc(function()
										bm.Objects.Root:Destroy()
									end)
								end
								if bm.Objects.Highlight then
									_pc(function()
										bm.Objects.Highlight:Destroy()
									end)
								end
							end
							M4.MobSlimetime.Cache[bl] = nil
						end
						local function bl()
							local bm = a1("MobESP", _F) or a1("MobESPChams", _F)
							local bn = a5()
							if not bm or not bn then
								for _, bo in _pr(M4.MobSlimetime.Cache) do
									if bo.Objects and bo.Objects.Root then
										bo.Objects.Root.Visible = _F
									end
									if bo.Objects and bo.Objects.Highlight then
										bo.Objects.Highlight.Enabled = _F
									end
								end
								return
							end
							local bo = a1("MobESPBosses", _T)
							local bq = a1("MobESPMobs", _T)
							local br = a1("MobESPNearest", _F)
							local bs = a1("MobESPBoxes", _T)
							local bt = a1("MobESPFilled", _F)
							local bu = a1("MobESPGlow", _T)
							local bw = a1("MobESPChams", _F)
							local bx = _tn(a1("MobESPChamsFill", 0.45)) or 0.45
							local by = a1("MobESPName", _T)
							local bz = a1("MobESPLevel", _T)
							local bA = a1("MobESPHealth", _T)
							local bB = a1("MobESPDistance", _T)
							local bC = _tn(a1("MobESPMaxDist", 1500)) or 1500
							local bD = a1("MobESPColor", _cr(255, 110, 95))
							local bE = a1("MobESPBossColor", _cr(255, 195, 60))
							local bF = a1("MobESPPicks", {})
							local bG = type(bF) == "table" and next(bF) ~= nil
							local bH = a7(aW)
							local bI = bH and bH.Position or bn.CFrame.Position
							local bJ = {}
							local bK, bL = nil, math.huge
							for _, bM in _ip(bc.collectEntities()) do
								local bN = a7(bM)
								local bO = a8(bM)
								if bN and bO and bO.Health > 0 then
									local bP = bc.isMobBoss(bM)
									local bQ = bc.getMobDisplayName(bM)
									local bR = (bP and bo) or (not bP and bq)
									if bR and bG and not bF[bM.Name] and not bF[bQ] then
										bR = _F
									end
									if bR then
										local bS = (bN.Position - bI).Magnitude
										if bS <= bC then
											bJ[bM] =
												{ hum = bO, dist = bS, boss = bP, name = bQ, lvl = bc.getMobLevel(bM) }
											if bS < bL then
												bL = bS
												bK = bM
											end
										end
									end
								end
							end
							for bM in _pr(M4.MobSlimetime.Cache) do
								if not bM or not bM.Parent or not bJ[bM] or (br and bM ~= bK) then
									if not bM or not bM.Parent then
										bk(bM)
									else
										local bN = M4.MobSlimetime.Cache[bM]
										if bN.Objects.Root then
											bN.Objects.Root.Visible = _F
										end
										if bN.Objects.Highlight then
											bN.Objects.Highlight.Enabled = _F
										end
									end
								end
							end
							for bM, bN in _pr(bJ) do
								if not br or bM == bK then
									local bO = M4.MobSlimetime.Cache[bM] or bj(bM)
									if bO and bO.Objects then
										local bP = bO.Objects
										local bQ = bN.boss and bE or bD
										if bP.Highlight then
											bP.Highlight.Adornee = bM
											bP.Highlight.Parent = bM
											bP.Highlight.Enabled = bw
											bP.Highlight.FillColor = bQ
											bP.Highlight.OutlineColor = bQ
											bP.Highlight.FillTransparency = bx
										end
										local x, y, w, bR = bf(bM, bn)
										if x and y and w and bR then
											local bS = bN.hum.MaxHealth > 0 and _mc(
												bN.hum.Health / bN.hum.MaxHealth,
												0,
												1
											) or 1
											bP.Root.Visible = _T
											bP.Root.Position = _uo(_mf(x), _mf(y))
											bP.Root.Size = _uo(_mx(8, _mf(w)), _mx(12, _mf(bR)))
											bP.Outline.Enabled = bs
											bP.Outline.Color = bQ
											bP.Fill.Visible = bs and bt
											bP.Fill.BackgroundColor3 = bQ
											bP.Glow.Visible = bs and bu
											bP.Glow.ImageColor3 = bQ
											bP.HealthBg.Visible = bA
											bP.HealthFill.Size = _us(1, bS)
											bP.HealthFill.BackgroundColor3 = _cr(_mf(255 * (1 - bS)), _mf(235 * bS), 95)
											local bT = {}
											if by then
												_tin(bT, bN.name)
											end
											if bz and bN.lvl > 0 then
												_tin(bT, "[Lv." .. _ts(bN.lvl) .. "]")
											end
											bP.TopLabel.Visible = #bT > 0
											bP.TopLabel.Text = _tcc(bT, " ")
											bP.TopLabel.TextColor3 = bQ
											local bU = {}
											if bB then
												_tin(bU, _sf("%dm", _mf(bN.dist)))
											end
											if bA then
												_tin(bU, _sf("%d/%d", _mf(bN.hum.Health), _mf(bN.hum.MaxHealth)))
											end
											bP.BotLabel.Visible = #bU > 0
											bP.BotLabel.Text = _tcc(bU, " | ")
										else
											bP.Root.Visible = _F
										end
									end
								end
							end
						end
						local function bm(bn, bo)
							local bq = bi()
							if not bq then
								return nil
							end
							local br = be(
								"Frame",
								{
									Name = "Hud_" .. _ts(bn),
									Parent = bq,
									Visible = _F,
									AnchorPoint = _v2(0.5, 1),
									Size = _uo(146, 46),
									BackgroundColor3 = _cr(14, 16, 22),
									BackgroundTransparency = 0.35,
									BorderSizePixel = 0,
								}
							)
							be("UICorner", { Parent = br, CornerRadius = UDim.new(0, 6) })
							local bs = be("UIStroke", { Parent = br, Thickness = 1.2, Color = _cr(80, 220, 255) })
							local bt = be(
								"TextLabel",
								{
									Parent = br,
									Position = _uo(6, 3),
									Size = _un(1, -12, 0, 16),
									BackgroundTransparency = 1,
									Font = M4.Slimetime.EspFontEnum or Enum.Font.Code,
									TextSize = 12,
									TextXAlignment = Enum.TextXAlignment.Left,
									TextTruncate = Enum.TextTruncate.AtEnd,
									TextColor3 = _cr(240, 244, 255),
									Text = bo.Name,
								}
							)
							local bu = be(
								"Frame",
								{
									Parent = br,
									Position = _uo(6, 21),
									Size = _un(1, -12, 0, 6),
									BackgroundColor3 = _cr(28, 30, 38),
									BorderSizePixel = 0,
								}
							)
							be("UICorner", { Parent = bu, CornerRadius = UDim.new(0, 3) })
							local bw = be(
								"Frame",
								{ Parent = bu, Size = _us(1, 1), BackgroundColor3 = _cr(80, 240, 120), BorderSizePixel = 0 }
							)
							be("UICorner", { Parent = bw, CornerRadius = UDim.new(0, 3) })
							local bx = be(
								"Frame",
								{
									Parent = br,
									Position = _uo(6, 29),
									Size = _un(1, -12, 0, 4),
									BackgroundColor3 = _cr(28, 30, 38),
									BorderSizePixel = 0,
								}
							)
							local by = be(
								"Frame",
								{ Parent = bx, Size = _us(1, 1), BackgroundColor3 = _cr(85, 195, 255), BorderSizePixel = 0 }
							)
							local bz = be(
								"TextLabel",
								{
									Parent = br,
									Position = _uo(6, 34),
									Size = _un(1, -12, 0, 11),
									BackgroundTransparency = 1,
									Font = M4.Slimetime.EspFontEnum or Enum.Font.Code,
									TextSize = 10,
									TextXAlignment = Enum.TextXAlignment.Left,
									TextColor3 = _cr(185, 195, 215),
									Text = "",
								}
							)
							local bA = {
								Frame = br,
								Stroke = bs,
								Title = bt,
								HpBg = bu,
								HpFill = bw,
								WillBg = bx,
								WillFill = by,
								Sub = bz,
								Model = bo,
							}
							M4.HudEsp.Cache[bn] = bA
							return bA
						end
						local function bn()
							local bo = a1("HudEsp", _F)
							local bq = a5()
							if not bo or not bq then
								for _, br in _pr(M4.HudEsp.Cache) do
									if br.Frame then
										br.Frame.Visible = _F
									end
								end
								return
							end
							local br = a1("HudEspPlayers", _T)
							local bs = a1("HudEspMobs", _F)
							local bt = a1("HudEspBosses", _T)
							local bu = a1("HudEspSelf", _F)
							local bw = a1("HudEspDistance", _T)
							local bx = a1("HudEspHealth", _T)
							local by = a1("HudEspWill", _T)
							local bz = a1("HudEspDetails", _T)
							local bA = _tn(a1("HudEspMaxDistance", 2500)) or 2500
							local bB = _tn(a1("HudEspLimit", 24)) or 24
							local bC = _mc(_tn(a1("HudEspScale", 1.0)) or 1.0, 0.6, 1.8)
							local bD = a1("HudEspPlayerColor", _cr(80, 220, 255))
							local bE = a1("HudEspMobColor", _cr(255, 125, 95))
							local bF = a1("HudEspBossColor", _cr(255, 195, 60))
							local bG = a7(aW)
							local bH = bG and bG.Position or bq.CFrame.Position
							local bI = {}
							if br and aG then
								for _, bJ in _ip(aG:GetPlayers()) do
									if (bJ ~= aW or bu) and bJ.Character then
										local r = a7(bJ.Character)
										local h = a8(bJ.Character)
										if r and h and h.Health > 0 then
											local bK = (r.Position - bH).Magnitude
											if bK <= bA then
												_tin(
													bI,
													{
														key = "p_" .. _ts(bJ.UserId),
														model = bJ.Character,
														name = bJ.DisplayName,
														hum = h,
														root = r,
														dist = bK,
														col = bD,
														plr = bJ,
													}
												)
											end
										end
									end
								end
							end
							if bs or bt then
								for _, bJ in _ip(bc.collectEntities()) do
									local r = a7(bJ)
									local h = a8(bJ)
									if r and h and h.Health > 0 then
										local bK = bc.isMobBoss(bJ)
										if (bK and bt) or (not bK and bs) then
											local bL = (r.Position - bH).Magnitude
											if bL <= bA then
												_tin(
													bI,
													{
														key = "m_" .. _ts(bJ:GetDebugId()),
														model = bJ,
														name = bc.getMobDisplayName(bJ),
														hum = h,
														root = r,
														dist = bL,
														col = bK and bF or bE,
														lvl = bc.getMobLevel(bJ),
													}
												)
											end
										end
									end
								end
							end
							table.sort(bI, function(a, b)
								return a.dist < b.dist
							end)
							local bJ = {}
							local bK = 0
							for _, bL in _ip(bI) do
								if bK >= bB then
									break
								end
								local vp, bM = bq:WorldToViewportPoint(bL.root.Position + _vn(0, 3.6, 0))
								if vp.Z > 0 and bM then
									bK += 1
									bJ[bL.key] = _T
									local bN = M4.HudEsp.Cache[bL.key] or bm(bL.key, bL.model)
									if bN then
										local bO = bL.hum.MaxHealth > 0 and _mc(bL.hum.Health / bL.hum.MaxHealth, 0, 1)
											or 1
										local bP = bL.plr and bc.getPlayerWillOrStamina(bL.plr, bL.model) or nil
										bN.Frame.Visible = _T
										bN.Frame.Position = _uo(_mf(vp.X), _mf(vp.Y))
										bN.Frame.Size = _uo(_mf(146 * bC), _mf(46 * bC))
										bN.Frame.BackgroundTransparency = a1("HudEspFill", _F) and 0.2 or 0.45
										bN.Stroke.Enabled = a1("HudEspBox", _T)
										bN.Stroke.Color = bL.col
										bN.Title.Text = bL.lvl and bL.lvl > 0 and _sf("%s [Lv.%d]", bL.name, bL.lvl)
											or bL.name
										bN.Title.TextColor3 = bL.col
										bN.HpBg.Visible = bx
										bN.HpFill.Size = _us(bO, 1)
										bN.HpFill.BackgroundColor3 = _cr(_mf(255 * (1 - bO)), _mf(235 * bO), 95)
										if by and bP then
											bN.WillBg.Visible = _T
											bN.WillFill.Size = _us(bP, 1)
										else
											bN.WillBg.Visible = _F
										end
										local bQ = {}
										if bz then
											_tin(bQ, _sf("%d/%d HP", _mf(bL.hum.Health), _mf(bL.hum.MaxHealth)))
										end
										if bw then
											_tin(bQ, _sf("%dm", _mf(bL.dist)))
										end
										bN.Sub.Text = _tcc(bQ, "  •  ")
									end
								end
							end
							for bL, bM in _pr(M4.HudEsp.Cache) do
								if not bJ[bL] then
									if not bM.Model or not bM.Model.Parent then
										_pc(function()
											bM.Frame:Destroy()
										end)
										M4.HudEsp.Cache[bL] = nil
									else
										bM.Frame.Visible = _F
									end
								end
							end
						end
						local function bo(bq)
							local br = M4.WorldESP[bq]
							if type(br) ~= "table" then
								return
							end
							for bs, bt in _pr(br) do
								if type(bt) == "table" then
									if bt.Gui then
										_pc(function()
											bt.Gui:Destroy()
										end)
									end
									if bt.Cham then
										_pc(function()
											bt.Cham:Destroy()
										end)
									end
								end
								br[bs] = nil
							end
						end
						local function bq(br, bs, bt, bu, bw, bx, by)
							if not bu or not bu.Parent then
								return
							end
							local bz = M4.WorldESP[br]
							local bA = bz[bs]
							if not bA then
								local bb = be(
									"BillboardGui",
									{
										Name = "ZeroFB_World_" .. br,
										AlwaysOnTop = _T,
										Size = _uo(210, 38),
										StudsOffset = _vn(0, 2.5, 0),
										Adornee = bu,
										Parent = bu,
									}
								)
								local bB = be(
									"TextLabel",
									{
										Parent = bb,
										Size = _us(1, 1),
										BackgroundTransparency = 1,
										Font = M4.Slimetime.EspFontEnum or Enum.Font.Code,
										TextSize = 12,
										TextStrokeTransparency = 0.2,
										TextColor3 = bx,
										Text = bw,
									}
								)
								bA = { Gui = bb, Label = bB, Part = bu, Target = bt }
								bz[bs] = bA
							else
								if bA.Gui and bA.Gui.Parent then
									bA.Gui.Adornee = bu
								end
								if bA.Label then
									bA.Label.Text = bw
									bA.Label.TextColor3 = bx
								end
							end
							if by and bt and bt.Parent then
								if not bA.Cham or not bA.Cham.Parent then
									bA.Cham = be(
										"Highlight",
										{
											Name = "ZeroFB_WorldCham_" .. br,
											DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
											FillColor = bx,
											OutlineColor = bx,
											FillTransparency = 0.5,
											Adornee = bt,
											Parent = bt,
										}
									)
								else
									bA.Cham.FillColor = bx
									bA.Cham.OutlineColor = bx
									bA.Cham.Enabled = _T
								end
							elseif bA.Cham then
								bA.Cham.Enabled = _F
							end
						end
						local function br()
							local bs = a7(aW)
							local bt = bs and bs.Position or (a5() and a5().CFrame.Position)
							if not bt then
								return
							end
							local bu = _tn(a1("WorldEspRange", 3500)) or 3500
							local bw = a1("WorldEspDistance", _T)
							local bx = a1("WorldEspName", _T)
							local by = a1("WorldEspChams", _F)
							local bz = a1("WorldEspItems", _T)
							local bA = a1("WorldEspRarity", _T)
							if a1("FruitAlert", _F) or a1("FruitESP", _F) then
								local bB = bc.collectDevilFruits()
								local bC = {}
								for _, bD in _ip(bB) do
									local id = _ts(bD.instance:GetDebugId())
									bC[id] = _T
									if not M4.SeenFruits[id] then
										M4.SeenFruits[id] = _T
										if a1("FruitAlert", _F) then
											local bE = _mf((bD.part.Position - bt).Magnitude)
											a3(
												"Fruit Spawned!",
												_sf("%s spawned (%dm away)", bD.name, bE),
												6,
												"Success"
											)
											if type(bc.sendWebhook) == "function" then
												bc.sendWebhook(
													"Fruit Spawn",
													"Devil Fruit Spawned",
													bD.name .. " detected at " .. _ts(bE) .. "m",
													nil,
													15548997
												)
											end
										end
									end
								end
								for id in _pr(M4.SeenFruits) do
									if not bC[id] then
										M4.SeenFruits[id] = nil
									end
								end
							end
							local bB = { "chests", "crates", "travel", "npcs", "stores", "trainers", "spawns" }
							for _, bC in _ip(bB) do
								local bD = a1("WorldEsp_" .. bC, _F) or a1("ObjectESP", _F)
								if not bD then
									bo(bC)
								else
									local bE = bc.collectWorldByCategory(bC)
									local bF = {}
									local bG = a1("WorldEspColor_" .. bC, _cr(200, 220, 255))
									for _, bH in _ip(bE) do
										local bI = (bH.part.Position - bt).Magnitude
										if bI <= bu then
											local bJ = _ts(bH.instance:GetDebugId())
											bF[bJ] = _T
											local bK = bG
											if bC == "chests" and bA then
												bK = bc.getChestRarityColor(bH.instance)
											end
											local bL = {}
											if bx then
												_tin(bL, bH.name)
											end
											if bC == "chests" and bz then
												local bM = bc.describeChestContents(bH.instance)
												if #bM > 0 then
													_tin(bL, "[" .. bM .. "]")
												end
											end
											if bw then
												_tin(bL, _sf("[%dm]", _mf(bI)))
											end
											bq(bC, bJ, bH.instance, bH.part, _tcc(bL, " "), bK, by)
										end
									end
									for bH, bI in _pr(M4.WorldESP[bC]) do
										if not bF[bH] then
											if bI.Gui then
												_pc(function()
													bI.Gui:Destroy()
												end)
											end
											if bI.Cham then
												_pc(function()
													bI.Cham:Destroy()
												end)
											end
											M4.WorldESP[bC][bH] = nil
										end
									end
								end
							end
						end
						local function bs()
							local bt = a7(aW)
							if not bt then
								a3("Fruit", "Character not ready", 3, "Error")
								return _F
							end
							local bu = bc.collectDevilFruits()
							if #bu == 0 then
								a3("Fruit", "No Devil Fruits spawned right now", 3, "Info")
								return _F
							end
							table.sort(bu, function(a, b)
								return (a.part.Position - bt.Position).Magnitude
									< (b.part.Position - bt.Position).Magnitude
							end)
							local bw = bu[1]
							local bx = bw.part.CFrame + _vn(0, 3, 0)
							if type(av.moveToCFrame) == "function" then
								aZ("GoToFruit", av.moveToCFrame, bx)
							else
								bt.CFrame = bx
							end
							a3("Fruit", "Moved to " .. bw.name, 4, "Success")
							return _T
						end
						bc.updateMobEspRender = bl
						bc.updateHudEspRender = bn
						bc.refreshWorldEspTick = br
						bc.clearWorldEspCategory = bo
						bc.goToNearestFruit = bs
						bc.clearAllWorldAndMobEsp = function()
							for bt in _pr(M4.MobSlimetime.Cache) do
								bk(bt)
							end
							if M4.MobSlimetime.Holder then
								_pc(function()
									M4.MobSlimetime.Holder:Destroy()
								end)
								M4.MobSlimetime.Holder = nil
							end
							for bt, bu in _pr(M4.HudEsp.Cache) do
								if bu.Frame then
									_pc(function()
										bu.Frame:Destroy()
									end)
								end
								M4.HudEsp.Cache[bt] = nil
							end
							if M4.HudEsp.Holder then
								_pc(function()
									M4.HudEsp.Holder:Destroy()
								end)
								M4.HudEsp.Holder = nil
							end
							for bt in _pr(M4.WorldESP) do
								bo(bt)
							end
						end
						a_("Mod04_MobESP", bl)
						a_("Mod04_HudESP", bn)
						a9("Mod04_WorldESP", function(dt)
							M4.StepAcc.WorldEsp += (dt or 0.016)
							if M4.StepAcc.WorldEsp >= 0.65 then
								M4.StepAcc.WorldEsp = 0
								br()
							end
						end)
						ba(bc.clearAllWorldAndMobEsp)
					end
					do
						local function bd()
							if M4.LightingSaved or not aO then
								return
							end
							M4.LightingSaved = {
								Brightness = aO.Brightness,
								ClockTime = aO.ClockTime,
								FogEnd = aO.FogEnd,
								FogStart = aO.FogStart,
								Ambient = aO.Ambient,
								OutdoorAmbient = aO.OutdoorAmbient,
								GlobalShadows = aO.GlobalShadows,
								ColorShift_Top = aO.ColorShift_Top,
							}
						end
						local function be()
							if not aO then
								return
							end
							local bf = a1("FullBright", _F)
							local bh = a1("NoFog", _F)
							local bi = a1("NoAtmosphere", _F)
							local bj = a1("CustomAmbient", _F)
							local bk = a1("TimeOfDay", _F)
							if bf or bh or bj or bk then
								bd()
							end
							if bf then
								aO.Brightness = _tn(a1("Brightness", 2)) or 2
								aO.GlobalShadows = _F
								if not bj then
									aO.Ambient = _cr(190, 190, 190)
									aO.OutdoorAmbient = _cr(190, 190, 190)
								end
							elseif M4.LightingSaved and not bj then
								aO.Brightness = M4.LightingSaved.Brightness
								aO.GlobalShadows = M4.LightingSaved.GlobalShadows
								aO.Ambient = M4.LightingSaved.Ambient
								aO.OutdoorAmbient = M4.LightingSaved.OutdoorAmbient
							end
							if bh then
								aO.FogEnd = 1e6
								aO.FogStart = 1e6
							elseif M4.LightingSaved then
								aO.FogEnd = M4.LightingSaved.FogEnd
								aO.FogStart = M4.LightingSaved.FogStart
							end
							if bj then
								local bl = a1("WorldAmbient", _cr(175, 185, 210))
								aO.Ambient = bl
								aO.OutdoorAmbient = bl
							end
							if bk then
								aO.ClockTime = _tn(a1("TimeOfDayHour", 14)) or 14
							elseif M4.LightingSaved then
								aO.ClockTime = M4.LightingSaved.ClockTime
							end
							if bi then
								for _, bl in _ip(aO:GetDescendants()) do
									if bl:IsA("Atmosphere") then
										if M4.AtmosphereSaved[bl] == nil then
											M4.AtmosphereSaved[bl] = bl.Density
										end
										bl.Density = 0
									elseif
										bl:IsA("PostEffect")
										or bl:IsA("BloomEffect")
										or bl:IsA("BlurEffect")
										or bl:IsA("SunRaysEffect")
										or bl:IsA("ColorCorrectionEffect")
										or bl:IsA("DepthOfFieldEffect")
									then
										if M4.AtmosphereSaved[bl] == nil then
											M4.AtmosphereSaved[bl] = bl.Enabled
										end
										bl.Enabled = _F
									end
								end
							else
								for bl, bm in _pr(M4.AtmosphereSaved) do
									if bl and bl.Parent then
										if bl:IsA("Atmosphere") and type(bm) == "number" then
											bl.Density = bm
										elseif type(bm) == "boolean" then
											bl.Enabled = bm
										end
									end
								end
								table.clear(M4.AtmosphereSaved)
							end
						end
						local function bf()
							local bh = a5()
							if bh then
								if a1("FOVChanger", _F) then
									if not M4.SavedFOV then
										M4.SavedFOV = bh.FieldOfView
									end
									bh.FieldOfView = _tn(a1("FOV", 70)) or 70
								elseif M4.SavedFOV then
									bh.FieldOfView = M4.SavedFOV
									M4.SavedFOV = nil
								end
							end
							if aW then
								if a1("InfZoom", _F) then
									if not M4.SavedMaxZoom then
										M4.SavedMaxZoom = aW.CameraMaxZoomDistance
									end
									aW.CameraMaxZoomDistance = 100000
								elseif M4.SavedMaxZoom then
									aW.CameraMaxZoomDistance = M4.SavedMaxZoom
									M4.SavedMaxZoom = nil
								end
								if a1("Force3rdPerson", _F) then
									if not M4.SavedCameraMode then
										M4.SavedCameraMode = aW.CameraMode
									end
									aW.CameraMode = Enum.CameraMode.Classic
									aW.CameraMinZoomDistance = 0.5
								elseif M4.SavedCameraMode then
									aW.CameraMode = M4.SavedCameraMode
									M4.SavedCameraMode = nil
								end
							end
						end
						local function bh()
							local bi = a5()
							if not bi or M4.Freecam.Active then
								return
							end
							M4.Freecam.Active = _T
							M4.Freecam.SavedType = bi.CameraType
							M4.Freecam.CF = bi.CFrame
							local rx, ry = bi.CFrame:ToEulerAnglesYXZ()
							M4.Freecam.Pitch = rx
							M4.Freecam.Yaw = ry
							local bj = a8(aW)
							if bj then
								M4.Freecam.SavedWalkSpeed = bj.WalkSpeed
								M4.Freecam.SavedJumpPower = bj.JumpPower
								bj.WalkSpeed = 0
								bj.JumpPower = 0
							end
							bi.CameraType = Enum.CameraType.Scriptable
						end
						local function bi()
							if not M4.Freecam.Active then
								return
							end
							M4.Freecam.Active = _F
							local bj = a5()
							if bj and M4.Freecam.SavedType then
								bj.CameraType = M4.Freecam.SavedType
							elseif bj then
								bj.CameraType = Enum.CameraType.Custom
							end
							local bk = a8(aW)
							if bk then
								if M4.Freecam.SavedWalkSpeed then
									bk.WalkSpeed = M4.Freecam.SavedWalkSpeed
								end
								if M4.Freecam.SavedJumpPower then
									bk.JumpPower = M4.Freecam.SavedJumpPower
								end
							end
							M4.Freecam.SavedType = nil
							M4.Freecam.SavedWalkSpeed = nil
							M4.Freecam.SavedJumpPower = nil
						end
						local function bj(dt)
							if not a1("Freecam", _F) then
								if M4.Freecam.Active then
									bi()
								end
								return
							end
							if not M4.Freecam.Active then
								bh()
							end
							local bk = a5()
							if not bk or not M4.Freecam.CF or not aK then
								return
							end
							if aK:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
								local bl = aK:GetMouseDelta()
								local bm = (_tn(a1("FreeCamSens", 0.3)) or 0.3) * 0.008
								M4.Freecam.Yaw -= bl.X * bm
								M4.Freecam.Pitch = _mc(M4.Freecam.Pitch - bl.Y * bm, -1.48, 1.48)
							end
							local bl = _ca(0, M4.Freecam.Yaw, 0) * _ca(M4.Freecam.Pitch, 0, 0)
							local bm = _V3.zero
							if aK:IsKeyDown(Enum.KeyCode.W) then
								bm += bl.LookVector
							end
							if aK:IsKeyDown(Enum.KeyCode.S) then
								bm -= bl.LookVector
							end
							if aK:IsKeyDown(Enum.KeyCode.D) then
								bm += bl.RightVector
							end
							if aK:IsKeyDown(Enum.KeyCode.A) then
								bm -= bl.RightVector
							end
							if aK:IsKeyDown(Enum.KeyCode.E) or aK:IsKeyDown(Enum.KeyCode.Space) then
								bm += _vn(0, 1, 0)
							end
							if aK:IsKeyDown(Enum.KeyCode.Q) or aK:IsKeyDown(Enum.KeyCode.LeftShift) then
								bm -= _vn(0, 1, 0)
							end
							local bn = (_tn(a1("FreeCamSpeed", 12)) or 12) * 5
							if bm.Magnitude > 0 then
								M4.Freecam.CF = _cf(M4.Freecam.CF.Position + bm.Unit * bn * (dt or 0.016)) * bl
							else
								M4.Freecam.CF = _cf(M4.Freecam.CF.Position) * bl
							end
							bk.CameraType = Enum.CameraType.Scriptable
							bk.CFrame = M4.Freecam.CF
						end
						local function bk(bl)
							local bm = a5()
							if not bm or not aG then
								return
							end
							if M4.SpectatingTarget then
								M4.SpectatingTarget = nil
								local bn = a8(aW)
								if bn then
									bm.CameraSubject = bn
								end
								a3("Spectate", "Stopped spectating", 2, "Info")
								return
							end
							local bn = _ts(bl or a1("SpectatePlayers", "") or "")
							if #bn == 0 then
								a3("Spectate", "Pick a player first", 3, "Error")
								return
							end
							for _, bo in _ip(aG:GetPlayers()) do
								if bo ~= aW and (bo.Name == bn or bo.DisplayName == bn) and bo.Character then
									local h = a8(bo.Character)
									if h then
										M4.SpectatingTarget = bo
										bm.CameraSubject = h
										a3("Spectate", "Watching " .. bo.DisplayName, 3, "Success")
										return
									end
								end
							end
							a3("Spectate", "Player not in this server", 3, "Error")
						end
						local function bl(bm)
							local ws = a4()
							if not ws then
								return
							end
							if bm then
								for _, bn in _ip(ws:GetDescendants()) do
									if
										bn:IsA("BasePart")
										and not bc.isLikelyPlayerDescendant(bn)
										and bn.Transparency < 0.7
									then
										if M4.XRaySaved[bn] == nil then
											M4.XRaySaved[bn] = bn.LocalTransparencyModifier
										end
										bn.LocalTransparencyModifier = 0.72
									end
								end
							else
								for bn, bo in _pr(M4.XRaySaved) do
									if bn and bn.Parent then
										bn.LocalTransparencyModifier = bo
									end
								end
								table.clear(M4.XRaySaved)
							end
						end
						local function bm(bn)
							local ws = a4()
							if not ws then
								return
							end
							if bn then
								for _, bo in _ip(ws:GetDescendants()) do
									if
										bo:IsA("BasePart")
										and bo.Name ~= "ZeroFB_VoidFloor"
										and not bc.isLikelyPlayerDescendant(bo)
									then
										if M4.HideMapSaved[bo] == nil then
											M4.HideMapSaved[bo] = bo.LocalTransparencyModifier
										end
										bo.LocalTransparencyModifier = 1
									end
								end
							else
								for bo, bq in _pr(M4.HideMapSaved) do
									if bo and bo.Parent then
										bo.LocalTransparencyModifier = bq
									end
								end
								table.clear(M4.HideMapSaved)
							end
						end
						local function bn(bo)
							local ws = a4()
							if not bo or not ws then
								return
							end
							if aO then
								aO.GlobalShadows = _F
								aO.FogEnd = 1e6
							end
							for _, bq in _ip(ws:GetDescendants()) do
								if bq:IsA("BasePart") then
									bq.Material = Enum.Material.SmoothPlastic
									bq.CastShadow = _F
									if bq:IsA("MeshPart") then
										bq.TextureID = ""
									end
								elseif bq:IsA("Decal") or bq:IsA("Texture") then
									bq.Transparency = 1
								elseif bq:IsA("ParticleEmitter") or bq:IsA("Trail") or bq:IsA("Beam") then
									bq.Enabled = _F
								end
							end
						end
						local function bo()
							local ws = a4()
							local bq = 0
							for _, br in _ip({ ws, aO }) do
								if br then
									for _, bs in _ip(br:GetDescendants()) do
										if
											bs:IsA("ParticleEmitter")
											or bs:IsA("Trail")
											or bs:IsA("Beam")
											or bs:IsA("Smoke")
											or bs:IsA("Fire")
											or bs:IsA("Sparkles")
											or bs:IsA("PostEffect")
										then
											_pc(function()
												bs:Destroy()
												bq += 1
											end)
										end
									end
								end
							end
							a3("Perf", "Nuked " .. _ts(bq) .. " visual effects", 3, "Success")
						end
						local function bq()
							if aO then
								aO.GlobalShadows = _F
							end
							local ws = a4()
							if ws then
								for _, br in _ip(ws:GetDescendants()) do
									if br:IsA("BasePart") then
										br.CastShadow = _F
									end
								end
							end
							a3("Perf", "All shadows disabled", 3, "Success")
						end
						local function br(bs)
							if bs then
								if not M4.HideScreenGui or not M4.HideScreenGui.Parent then
									local bt = aT or (aW and aW:FindFirstChild("PlayerGui"))
									if bt then
										local bu = _iw("ScreenGui")
										bu.Name = "KatalystHub_FourBlues_HideScreen"
										bu.IgnoreGuiInset = _T
										bu.ResetOnSpawn = _F
										bu.DisplayOrder = 10000
										local bg = _iw("Frame")
										bg.Size = _us(1, 1)
										bg.BackgroundColor3 = _cr(10, 12, 16)
										bg.BorderSizePixel = 0
										bg.Parent = bu
										local bw = _iw("TextLabel")
										bw.Size = _us(1, 1)
										bw.BackgroundTransparency = 1
										bw.Font = Enum.Font.GothamBold
										bw.TextSize = 22
										bw.TextColor3 = _cr(0, 210, 255)
										bw.Text = "KATALYST — FOUR BLUES (AFK MODE)"
										bw.Parent = bg
										bu.Parent = bt
										M4.HideScreenGui = bu
										M4.HideScreenLabel = bw
									end
								end
								if M4.HideScreenGui then
									M4.HideScreenGui.Enabled = _T
								end
							elseif M4.HideScreenGui then
								M4.HideScreenGui.Enabled = _F
							end
						end
						local function bs(bt)
							local bu = aD("setfpscap")
							if type(bu) == "function" then
								local n = _tn(bt) or 0
								_pc(bu, n <= 0 and 999 or n)
							end
						end
						local function bt(bu)
							if aI and type(aI.Set3dRenderingEnabled) == "function" then
								_pc(aI.Set3dRenderingEnabled, aI, not bu)
							end
						end
						bc.applyLightingState = be
						bc.applyCameraSettings = bf
						bc.toggleSpectate = bk
						bc.applyXRay = bl
						bc.applyHideMap = bm
						bc.applyPotatoMode = bn
						bc.nukeEffects = bo
						bc.killShadows = bq
						bc.applyHideScreen = br
						bc.applyFPSCap = bs
						bc.apply3DRendering = bt
						a_("Mod04_CameraAndFreecam", function(dt)
							M4.FPSFrameCount += 1
							local bu = os.clock()
							if bu - M4.FPSLastSample >= 0.5 then
								M4.FPSValue = _mf(M4.FPSFrameCount / (bu - M4.FPSLastSample) + 0.5)
								M4.FPSFrameCount = 0
								M4.FPSLastSample = bu
								if M4.HideScreenLabel and M4.HideScreenGui and M4.HideScreenGui.Enabled then
									M4.HideScreenLabel.Text = _sf(
										"KATALYST — FOUR BLUES\nUptime: %s  |  FPS: %d",
										bc.formatDuration(bu - M4.StartTime),
										M4.FPSValue
									)
								end
							end
							bf()
							bj(dt)
						end)
						a9("Mod04_LightingMaintain", function(dt)
							M4.StepAcc.Perf += (dt or 0.016)
							if M4.StepAcc.Perf >= 0.5 then
								M4.StepAcc.Perf = 0
								if
									a1("FullBright", _F)
									or a1("NoFog", _F)
									or a1("NoAtmosphere", _F)
									or a1("CustomAmbient", _F)
									or a1("TimeOfDay", _F)
								then
									be()
								end
							end
						end)
						ba(function()
							bi()
							bt(_F)
							br(_F)
							if M4.HideScreenGui then
								_pc(function()
									M4.HideScreenGui:Destroy()
								end)
								M4.HideScreenGui = nil
							end
							bl(_F)
							bm(_F)
							if M4.SpectatingTarget then
								M4.SpectatingTarget = nil
								local bu = a5()
								local h = a8(aW)
								if bu and h then
									bu.CameraSubject = h
								end
							end
							if M4.SavedFOV then
								local bu = a5()
								if bu then
									bu.FieldOfView = M4.SavedFOV
								end
								M4.SavedFOV = nil
							end
							if M4.SavedMaxZoom and aW then
								aW.CameraMaxZoomDistance = M4.SavedMaxZoom
								M4.SavedMaxZoom = nil
							end
							if M4.SavedCameraMode and aW then
								aW.CameraMode = M4.SavedCameraMode
								M4.SavedCameraMode = nil
							end
							if M4.LightingSaved and aO then
								for k, v in _pr(M4.LightingSaved) do
									_pc(function()
										aO[k] = v
									end)
								end
								M4.LightingSaved = nil
							end
							for bu, bw in _pr(M4.AtmosphereSaved) do
								if bu and bu.Parent then
									_pc(function()
										if bu:IsA("Atmosphere") and type(bw) == "number" then
											bu.Density = bw
										elseif type(bw) == "boolean" then
											bu.Enabled = bw
										end
									end)
								end
							end
							table.clear(M4.AtmosphereSaved)
						end)
					end
					do
						local bd = {
							"RELEASE",
							"FOURBLUES",
							"4BLUES",
							"UPDATE1",
							"UPDATE2",
							"SORRY",
							"SHUTDOWN",
							"SUB2",
							"LIKES",
							"1000LIKES",
							"5KLIKES",
							"10KLIKES",
							"RESETSTATS",
							"BELI",
						}
						local function be(bf, ...)
							if not aH then
								return _F
							end
							local bh = { ... }
							for _, bi in _ip(aH:GetDescendants()) do
								if bi:IsA("RemoteEvent") or bi:IsA("RemoteFunction") then
									local bj = bi.Name:lower()
									for _, kw in _ip(bf) do
										if bj:find(kw, 1, _T) then
											if bi:IsA("RemoteEvent") then
												aZ("Fire:" .. bi.Name, bi.FireServer, bi, table.unpack(bh))
												return _T
											else
												local ok, bk = aZ("Invoke:" .. bi.Name, function()
													return bi:InvokeServer(table.unpack(bh))
												end)
												return ok, bk
											end
										end
									end
								end
							end
							return _F
						end
						local function bf()
							local bh = {}
							if aH then
								for _, bi in _ip(aH:GetDescendants()) do
									local bj = bi.Name:lower()
									if
										bj:find("dealer", 1, _T)
										or bj:find("fruitstock", 1, _T)
										or bj:find("stock", 1, _T)
									then
										if bi:IsA("StringValue") and #bi.Value > 0 then
											for bk in bi.Value:gmatch("[^,;]+") do
												local t = bk:match("^%s*(.-)%s*$")
												if #t > 0 then
													bh[t] = _T
												end
											end
										elseif bi:IsA("Folder") or bi:IsA("Configuration") then
											for _, bk in _ip(bi:GetChildren()) do
												if bk:IsA("BoolValue") and bk.Value then
													bh[bk.Name] = _T
												elseif bk:IsA("IntValue") or bk:IsA("NumberValue") then
													if bk.Value > 0 then
														bh[bk.Name] = _T
													end
												elseif bk:IsA("StringValue") and #bk.Value > 0 then
													bh[bk.Value] = _T
												end
											end
										end
										for bk, bl in _pr(bi:GetAttributes()) do
											if bl == _T or (type(bl) == "number" and bl > 0) then
												bh[_ts(bk)] = _T
											end
										end
									end
								end
							end
							local bi = _sl(1, bc.findFruitDealer())
							if bi then
								for bj, bk in _pr(bi:GetAttributes()) do
									if bj:lower():find("stock", 1, _T) and type(bk) == "string" then
										for bl in bk:gmatch("[^,;]+") do
											local t = bl:match("^%s*(.-)%s*$")
											if #t > 0 then
												bh[t] = _T
											end
										end
									elseif bk == _T and bj:lower():find("fruit", 1, _T) then
										bh[_ts(bj)] = _T
									end
								end
							end
							if aW then
								local bj = aW:FindFirstChild("PlayerGui")
								if bj then
									for _, bk in _ip(bj:GetChildren()) do
										local bl = bk.Name:lower()
										if bl:find("dealer", 1, _T) or bl:find("fruit", 1, _T) then
											for _, bm in _ip(bk:GetDescendants()) do
												if
													bm:IsA("TextLabel")
													and #bm.Text > 0
													and bm.Text:lower():find("in stock", 1, _T)
												then
													local bn = bm.Parent and bm.Parent.Name or ""
													if #bn > 0 and not bn:lower():find("frame", 1, _T) then
														bh[bn] = _T
													end
												end
											end
										end
									end
								end
							end
							local bj = {}
							for k in _pr(bh) do
								_tin(bj, k)
							end
							table.sort(bj)
							return bj, bi
						end
						local function bh()
							local bi = a1("DealerAlert", _F)
							local bj = a1("DealerBuy", _F)
							if not bi and not bj then
								return
							end
							local bk, bl = bf()
							if bi and bl and not M4.SeenDealerStock["_dealerPresent"] then
								M4.SeenDealerStock["_dealerPresent"] = _T
								a3("Fruit Dealer", "Fruit Dealer is in the world (" .. bl.Name .. ")", 5, "Success")
								if type(bc.sendWebhook) == "function" then
									bc.sendWebhook(
										"Dealer Stock",
										"Fruit Dealer Spotted",
										"Found " .. bl.Name,
										nil,
										15844367
									)
								end
							elseif not bl then
								M4.SeenDealerStock["_dealerPresent"] = nil
							end
							local bm = a1("DealerWant", {})
							for _, bn in _ip(bk) do
								if not M4.SeenDealerStock[bn] then
									M4.SeenDealerStock[bn] = _T
									if bi then
										a3("Dealer Stock", bn .. " is in stock!", 6, "Success")
										if type(bc.sendWebhook) == "function" then
											bc.sendWebhook(
												"Dealer Stock",
												"Fruit In Stock",
												bn .. " is available at the Dealer",
												nil,
												5763719
											)
										end
									end
								end
								if bj and type(bm) == "table" and bm[bn] then
									be({ "dealer", "buyfruit", "purchasefruit", "fruitshop" }, bn)
									a3("Dealer Buy", "Attempted purchase: " .. bn, 4, "Info")
								end
							end
						end
						local function bi()
							local bj = a7(aW)
							if not bj then
								a3("Fruit Dealer", "Character not ready", 3, "Error")
								return _F
							end
							local bk, bl = bc.findFruitDealer()
							if not bk or not bl then
								a3("Fruit Dealer", "Fruit Dealer not found in this server", 3, "Info")
								return _F
							end
							local cf = bl.CFrame * _cf(0, 0, -4)
							if type(av.moveToCFrame) == "function" then
								aZ("GoToDealer", av.moveToCFrame, cf)
							else
								bj.CFrame = cf
							end
							local bm = bk:FindFirstChildWhichIsA("ProximityPrompt", _T)
							local bn = aD("fireproximityprompt")
							if bm and type(bn) == "function" then
								_pc(bn, bm)
							end
							a3("Fruit Dealer", "Arrived at " .. bk.Name, 3, "Success")
							return _T
						end
						local function bj()
							local ok = be({ "storefruit", "storedfruit", "swapfruit", "fruitstorage", "eatfruit" })
							if ok then
								a3("Stored Fruit", "Requested stored fruit swap", 3, "Success")
							else
								a3("Stored Fruit", "No fruit storage remote matched", 3, "Info")
							end
							return ok
						end
						local function bk(bl)
							local bm = _ts(bl or ""):match("^%s*(.-)%s*$")
							if #bm == 0 then
								a3("Codes", "Enter a code first", 3, "Error")
								return _F
							end
							local ok = be({ "redeem", "code", "promo", "twitter" }, bm)
							a3(
								"Codes",
								ok and ("Submitted code: " .. bm) or ("No code remote found for: " .. bm),
								3,
								ok and "Success" or "Info"
							)
							return ok
						end
						local function bl()
							local bm = 0
							for _, bn in _ip(bd) do
								if be({ "redeem", "code", "promo", "twitter" }, bn) then
									bm += 1
								end
								_tkw(0.15)
							end
							a3("Codes", "Tried " .. _ts(#bd) .. " codes (" .. _ts(bm) .. " remote calls)", 4, "Info")
						end
						local function bm()
							table.clear(M4.NpcIndex)
							table.clear(M4.NpcByRegion)
							M4.NpcByRegion["All"] = {}
							local ws = a4()
							if not ws then
								return {}, { "All" }
							end
							local bn = {}
							local function bo(bq, br)
								if bn[bq] or bc.isLikelyPlayerDescendant(bq) then
									return
								end
								local bs = bc.resolveWorldPart(bq)
								if not bs then
									return
								end
								bn[bq] = _T
								local bt = _ts(bq:GetAttribute("NpcName") or bq:GetAttribute("DisplayName") or bq.Name)
								local bu = _ts(br or bq:GetAttribute("Region") or bq:GetAttribute("Island") or "World")
								local bw = _sf("%s (%s)", bt, bu)
								M4.NpcIndex[bw] = { instance = bq, part = bs, name = bt, region = bu }
								_tin(M4.NpcByRegion["All"], bw)
								M4.NpcByRegion[bu] = M4.NpcByRegion[bu] or {}
								_tin(M4.NpcByRegion[bu], bw)
							end
							for _, bq in _ip({ "NPCs", "Shops", "Vendors", "Trainers", "QuestNPCs", "Quests", "Dialogues" }) do
								local br = ws:FindFirstChild(bq)
								if br then
									for _, bs in _ip(br:GetChildren()) do
										if bs:IsA("Model") or bs:IsA("BasePart") then
											bo(bs, bs:GetAttribute("Region") or bq)
										end
									end
								end
							end
							for _, bq in _ip(ws:GetDescendants()) do
								if not bn[bq] and bq:IsA("Model") and not bc.isLikelyPlayerDescendant(bq) then
									if
										bq:FindFirstChildWhichIsA("ProximityPrompt", _T)
										or bq:GetAttribute("NpcName")
										or bq:GetAttribute("npcId")
									then
										local br = bq.Parent and bq.Parent.Name or "World"
										bo(bq, bq:GetAttribute("Region") or br)
									end
								end
							end
							local bq = {}
							for br, bs in _pr(M4.NpcByRegion) do
								table.sort(bs)
								if br ~= "All" then
									_tin(bq, br)
								end
							end
							table.sort(bq)
							_tin(bq, 1, "All")
							local br = _ts(a1("NpcRegion", "All"))
							local bs = M4.NpcByRegion[br] or M4.NpcByRegion["All"]
							if aw and aw.Options then
								if aw.Options.NpcRegion and aw.Options.NpcRegion.SetValues then
									aw.Options.NpcRegion:SetValues(bq)
								end
								if aw.Options.NpcName and aw.Options.NpcName.SetValues then
									aw.Options.NpcName:SetValues(bs)
								end
							end
							return bs, bq
						end
						local function bn(bo)
							local bq = _ts(bo or a1("NpcName", "") or "")
							local br = M4.NpcIndex[bq]
							if not br or not br.part or not br.part.Parent then
								a3("NPC Teleport", "Pick a valid NPC first (press Refresh NPCs)", 3, "Error")
								return _F
							end
							local bs = a7(aW)
							if not bs then
								a3("NPC Teleport", "Character not ready", 3, "Error")
								return _F
							end
							local cf = br.part.CFrame * _cf(0, 0, -4)
							if type(av.moveToCFrame) == "function" then
								aZ("NpcTp", av.moveToCFrame, cf)
							else
								bs.CFrame = cf
							end
							a3("NPC Teleport", "Moved to " .. br.name, 3, "Success")
							return _T
						end
						bc.readDealerStock = bf
						bc.checkDealerAndAutoBuy = bh
						bc.goToFruitDealer = bi
						bc.swapStoredFruit = bj
						bc.redeemCode = bk
						bc.redeemAllCodes = bl
						bc.refreshNpcDirectory = bm
						bc.teleportToNpc = bn
						a9("Mod04_DealerScanner", function(dt)
							M4.StepAcc.Dealer += (dt or 0.016)
							if M4.StepAcc.Dealer >= 2.0 then
								M4.StepAcc.Dealer = 0
								bh()
							end
						end)
					end
					do
						local function bd()
							return aY .. "/rejoin_spot.json"
						end
						local function be()
							local bf = a7(aW)
							if not bf or not aN then
								return _F
							end
							local bh = aD("makefolder")
							local bi = aD("writefile")
							if type(bi) ~= "function" then
								return _F
							end
							if type(bh) == "function" then
								_pc(bh, "KatalystHub")
								_pc(bh, aY)
							end
							local bj = bf.Position
							local bk =
								aN:JSONEncode({ placeId = game.PlaceId, x = bj.X, y = bj.Y, z = bj.Z, savedAt = os.time() })
							local ok = _pc(bi, bd(), bk)
							return ok
						end
						local function bf()
							local bh = aD("isfile")
							local bi = aD("readfile")
							local bj = aD("delfile")
							if type(bh) ~= "function" or type(bi) ~= "function" or not aN then
								return
							end
							local bk = bd()
							local bl, bm = _pc(bh, bk)
							if not bl or not bm then
								return
							end
							local bn, bo = _pc(bi, bk)
							if type(bj) == "function" then
								_pc(bj, bk)
							end
							if not bn or type(bo) ~= "string" then
								return
							end
							local bq, br = _pc(aN.JSONDecode, aN, bo)
							if not bq or type(br) ~= "table" or _tn(br.placeId) ~= game.PlaceId then
								return
							end
							if os.time() - (_tn(br.savedAt) or 0) > 600 then
								return
							end
							_tks(function()
								local bs = os.clock() + 12
								while os.clock() < bs and not S.Unloaded do
									local bt = a7(aW)
									if bt then
										bt.CFrame = _cf(_tn(br.x) or 0, (_tn(br.y) or 0) + 3, _tn(br.z) or 0)
										a3("Rejoin Spot", "Returned to your saved location", 4, "Success")
										return
									end
									_tkw(0.25)
								end
							end)
						end
						local function bh()
							if M4.AntiKickInstalled or not aW then
								return _T
							end
							local bi = aD("hookmetamethod")
							local bj = aD("getnamecallmethod")
							local bk = aD("checkcaller")
							local bl = aD("newcclosure")
							if type(bi) ~= "function" or type(bj) ~= "function" then
								return _F
							end
							local bm = type(bl) == "function" and bl or function(fn)
								return fn
							end
							local bn = nil
							local ok, bo = _pc(function()
								bn = bi(
									game,
									"__namecall",
									bm(function(self, ...)
										if a1("AntiKick", _F) and self == aW then
											local bq = type(bk) == "function" and bk()
											if not bq and _ts(bj()):lower() == "kick" then
												return nil
											end
										end
										return bn(self, ...)
									end)
								)
							end)
							if ok then
								M4.AntiKickInstalled = _T
								return _T
							end
							return _F
						end
						local function bi()
							if M4.AutoRejoinInstalled then
								return
							end
							M4.AutoRejoinInstalled = _T
							if aR and aR.ErrorMessageChanged then
								local bj = aR.ErrorMessageChanged:Connect(function(bk)
									if S.Unloaded or not a1("AutoRejoin", _F) then
										return
									end
									if type(bk) == "string" and #bk > 0 then
										if a1("SaveSpot", _F) then
											be()
										end
										if aM and aW then
											_tkd(1.2, function()
												_pc(aM.TeleportToPlaceInstance, aM, game.PlaceId, game.JobId, aW)
											end)
										end
									end
								end)
								_tin(M4.Conns, bj)
							end
							if aM and aM.TeleportInitFailed then
								local bj = aM.TeleportInitFailed:Connect(function()
									if S.Unloaded or not a1("AutoRejoin", _F) then
										return
									end
									if aW then
										_tkd(2.0, function()
											_pc(aM.Teleport, aM, game.PlaceId, aW)
										end)
									end
								end)
								_tin(M4.Conns, bj)
							end
						end
						local function bj()
							if not aG or (not a1("StaffDetect", _F) and not a1("StaffKick", _F)) then
								return
							end
							for _, bk in _ip(aG:GetPlayers()) do
								if bk ~= aW then
									local bl = bc.resolveStaffRole(bk)
									if bl then
										if not M4.AlertedStaff[bk.UserId] then
											M4.AlertedStaff[bk.UserId] = _T
											a3("Staff Detected!", _sf("%s (%s)", bk.DisplayName, bl), 8, "Warning")
											if type(bc.sendWebhook) == "function" then
												bc.sendWebhook(
													"Staff Join",
													"Staff Member Detected",
													_sf("%s (@%s) — Role: %s", bk.DisplayName, bk.Name, bl),
													nil,
													15158332
												)
											end
										end
										if a1("StaffKick", _F) and aW then
											aW:Kick("Katalyst: Staff joined (" .. bk.Name .. " - " .. bl .. ")")
											return
										end
									end
								end
							end
						end
						local function bk(bl)
							local ws = a4()
							if not ws then
								return
							end
							if bl then
								for _, bm in _ip(ws:GetDescendants()) do
									if bm:IsA("BasePart") and not bc.isLikelyPlayerDescendant(bm) then
										local bn = bm.Name:lower()
										if
											bn:find("kill", 1, _T)
											or bn:find("lava", 1, _T)
											or bn:find("acid", 1, _T)
											or bn:find("spike", 1, _T)
											or bn:find("hazard", 1, _T)
										then
											if not M4.KillbrickSaved[bm] then
												M4.KillbrickSaved[bm] =
													{ CanTouch = bm.CanTouch, CanCollide = bm.CanCollide }
											end
											bm.CanTouch = _F
										end
									end
								end
							else
								for bm, bn in _pr(M4.KillbrickSaved) do
									if bm and bm.Parent then
										bm.CanTouch = bn.CanTouch
									end
								end
								table.clear(M4.KillbrickSaved)
							end
						end
						local function bl(bm)
							if M4.DeathBoundChar == bm or not bm then
								return
							end
							M4.DeathBoundChar = bm
							local bn = a8(bm)
							if bn then
								local bo = bn.Died:Connect(function()
									local bq = a7(bm)
									if bq then
										M4.LastDeathCFrame = bq.CFrame
									end
								end)
								_tin(M4.Conns, bo)
							end
						end
						if aW then
							if aW.Character then
								bl(aW.Character)
							end
							local bm = aW.CharacterAdded:Connect(function(bn)
								if S.Unloaded then
									return
								end
								bl(bn)
								if a1("TPOnDeath", _F) and M4.LastDeathCFrame then
									_tkd(0.45, function()
										local r = a7(bn)
										if r and M4.LastDeathCFrame then
											r.CFrame = M4.LastDeathCFrame + _vn(0, 3, 0)
											a3("TP On Death", "Returned to death spot", 3, "Success")
										end
									end)
								end
							end)
							_tin(M4.Conns, bm)
						end
						local function bm()
							local bn = a6(aW)
							local bo = a7(bn)
							local bq = a8(bn)
							if bq and bo and bq.Health > 0 then
								if a1("AutoRetreat", _F) and M4.RetreatCFrame and bq.MaxHealth > 0 then
									local br = (bq.Health / bq.MaxHealth) * 100
									if br <= (_tn(a1("RetreatHP", 30)) or 30) then
										bo.CFrame = M4.RetreatCFrame
									end
								end
								if a1("AntiRagdoll", _F) then
									if bq.Sit then
										bq.Sit = _F
									end
									if
										bq:GetState() == Enum.HumanoidStateType.Ragdoll
										or bq:GetState() == Enum.HumanoidStateType.FallingDown
									then
										bq:ChangeState(Enum.HumanoidStateType.GettingUp)
									end
									if bn then
										bn:SetAttribute("Ragdolled", _F)
										bn:SetAttribute("Ragdoll", _F)
										bn:SetAttribute("Stunned", _F)
									end
								end
								if a1("AntiKnockback", _F) then
									for _, br in _ip(bo:GetChildren()) do
										if
											(br:IsA("BodyVelocity") or br:IsA("LinearVelocity") or br:IsA("BodyForce"))
											and br.Name ~= "ZeroFB_FlyBV"
										then
											if not a1("Fly", _F) then
												_pc(function()
													br:Destroy()
												end)
											end
										end
									end
								end
								if a1("AntiFling", _F) and aG then
									for _, br in _ip(aG:GetPlayers()) do
										if br ~= aW and br.Character then
											for _, bs in _ip(br.Character:GetDescendants()) do
												if bs:IsA("BasePart") then
													bs.CanCollide = _F
													bs.AssemblyAngularVelocity = _V3.zero
												end
											end
										end
									end
									if
										bo
										and bo.AssemblyAngularVelocity
										and bo.AssemblyAngularVelocity.Magnitude > 50
									then
										bo.AssemblyAngularVelocity = _V3.zero
									end
								end
								local br = a1("HideChar", _F) or a1("HideAllPlayers", _F)
								if bn then
									for _, bs in _ip(bn:GetDescendants()) do
										if bs:IsA("BasePart") or bs:IsA("Decal") then
											if br then
												if M4.HiddenPlayersSaved[bs] == nil then
													M4.HiddenPlayersSaved[bs] = bs.Transparency
												end
												bs.Transparency = 1
											elseif M4.HiddenPlayersSaved[bs] ~= nil then
												bs.Transparency = M4.HiddenPlayersSaved[bs]
												M4.HiddenPlayersSaved[bs] = nil
											end
										end
									end
								end
								local bs = a1("HideOthers", _F) or a1("HideAllPlayers", _F)
								local bt = a1("HideAllNames", _F)
								if aG then
									for _, bu in _ip(aG:GetPlayers()) do
										if bu ~= aW and bu.Character then
											for _, bw in _ip(bu.Character:GetDescendants()) do
												if bw:IsA("BasePart") or bw:IsA("Decal") then
													if bs then
														if M4.HiddenPlayersSaved[bw] == nil then
															M4.HiddenPlayersSaved[bw] = bw.Transparency
														end
														bw.Transparency = 1
													elseif M4.HiddenPlayersSaved[bw] ~= nil then
														bw.Transparency = M4.HiddenPlayersSaved[bw]
														M4.HiddenPlayersSaved[bw] = nil
													end
												end
											end
											local bw = a8(bu.Character)
											if bw then
												if bt then
													if M4.HiddenNamesSaved[bw] == nil then
														M4.HiddenNamesSaved[bw] = bw.DisplayDistanceType
													end
													bw.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
												elseif M4.HiddenNamesSaved[bw] ~= nil then
													bw.DisplayDistanceType = M4.HiddenNamesSaved[bw]
													M4.HiddenNamesSaved[bw] = nil
												end
											end
										end
									end
								end
								if a1("AttachSelected", _F) and aG then
									local bu = _ts(a1("AttachTargetPlayer", "") or "")
									for _, bw in _ip(aG:GetPlayers()) do
										if bw ~= aW and (bw.Name == bu or bw.DisplayName == bu) and bw.Character then
											local tr = a7(bw.Character)
											if tr then
												local bx = _tn(a1("AttachDist", 3)) or 3
												local by = _tn(a1("AttachHeight", 0)) or 0
												bo.CFrame = tr.CFrame * _cf(0, by, bx)
											end
											break
										end
									end
								end
								if a1("FlingPlayer", _F) and aG then
									local bu = _ts(a1("FlingTarget", "") or "")
									for _, bw in _ip(aG:GetPlayers()) do
										if bw ~= aW and (bw.Name == bu or bw.DisplayName == bu) and bw.Character then
											local tr = a7(bw.Character)
											if tr then
												bo.CFrame = tr.CFrame
												bo.AssemblyAngularVelocity = _vn(0, 9000, 0)
												bo.AssemblyLinearVelocity = _vn(0, 180, 0)
											end
											break
										end
									end
								end
							end
						end
						local function bn(bo, bq)
							if not M4.ChatList then
								return
							end
							local br = _iw("TextLabel")
							br.Size = _un(1, -8, 0, 18)
							br.BackgroundTransparency = 1
							br.Font = Enum.Font.Code
							br.TextSize = 12
							br.TextXAlignment = Enum.TextXAlignment.Left
							br.TextTruncate = Enum.TextTruncate.AtEnd
							br.TextColor3 = _cr(225, 232, 248)
							br.Text = _sf("[%s] %s: %s", os.date("%H:%M:%S"), _ts(bo), _ts(bq))
							br.Parent = M4.ChatList
							_tin(M4.ChatLines, br)
							while #M4.ChatLines > 80 do
								local bs = _trm(M4.ChatLines, 1)
								if bs then
									_pc(function()
										bs:Destroy()
									end)
								end
							end
							if M4.ChatList:IsA("ScrollingFrame") then
								M4.ChatList.CanvasPosition = _v2(0, 999999)
							end
						end
						local function bo(bq)
							if bq then
								if not M4.ChatGui or not M4.ChatGui.Parent then
									local br = aT or (aW and aW:FindFirstChild("PlayerGui"))
									if br then
										local bs = _iw("ScreenGui")
										bs.Name = "KatalystHub_FourBlues_ChatLogger"
										bs.ResetOnSpawn = _F
										local bt = _iw("Frame")
										bt.Size = _uo(420, 220)
										bt.Position = _uo(24, 140)
										bt.BackgroundColor3 = _cr(16, 18, 24)
										bt.BackgroundTransparency = 0.15
										bt.Active = _T
										bt.Draggable = _T
										bt.Parent = bs
										local bu = _iw("UICorner")
										bu.CornerRadius = UDim.new(0, 8)
										bu.Parent = bt
										local bw = _iw("TextLabel")
										bw.Size = _un(1, -16, 0, 26)
										bw.Position = _uo(8, 2)
										bw.BackgroundTransparency = 1
										bw.Font = Enum.Font.GothamBold
										bw.TextSize = 13
										bw.TextXAlignment = Enum.TextXAlignment.Left
										bw.TextColor3 = _cr(0, 210, 255)
										bw.Text = "Katalyst — Chat Logger"
										bw.Parent = bt
										local bx = _iw("ScrollingFrame")
										bx.Position = _uo(8, 30)
										bx.Size = _un(1, -16, 1, -38)
										bx.BackgroundTransparency = 1
										bx.BorderSizePixel = 0
										bx.AutomaticCanvasSize = Enum.AutomaticSize.Y
										bx.CanvasSize = _un()
										bx.ScrollBarThickness = 4
										bx.Parent = bt
										local by = _iw("UIListLayout")
										by.Padding = UDim.new(0, 2)
										by.Parent = bx
										bs.Parent = br
										M4.ChatGui = bs
										M4.ChatList = bx
									end
								end
								if M4.ChatGui then
									M4.ChatGui.Enabled = _T
								end
							elseif M4.ChatGui then
								M4.ChatGui.Enabled = _F
							end
						end
						local function bq(br)
							local bs = _ts(br or "")
							if #bs == 0 then
								return
							end
							if aU then
								local bt = aU:FindFirstChild("TextChannels")
								local bu = bt and bt:FindFirstChild("RBXGeneral")
								if bu and type(bu.SendAsync) == "function" then
									local ok = _pc(bu.SendAsync, bu, bs)
									if ok then
										return
									end
								end
							end
							if aH then
								local bt = aH:FindFirstChild("DefaultChatSystemChatEvents")
								local bu = bt and bt:FindFirstChild("SayMessageRequest")
								if bu and bu:IsA("RemoteEvent") then
									_pc(bu.FireServer, bu, bs, "All")
								end
							end
						end
						if aG then
							local function br(bs)
								if bs and bs.Chatted then
									local bt = bs.Chatted:Connect(function(bu)
										if S.Unloaded then
											return
										end
										if a1("ChatLogger", _F) then
											bn(bs.DisplayName, bu)
										end
									end)
									_tin(M4.ChatConns, bt)
								end
							end
							for _, bs in _ip(aG:GetPlayers()) do
								br(bs)
							end
							_tin(
								M4.Conns,
								aG.PlayerAdded:Connect(function(bs)
									if S.Unloaded then
										return
									end
									br(bs)
									if a1("JoinLeaveLogger", _F) then
										a3("Player Joined", bs.DisplayName .. " (@" .. bs.Name .. ") joined", 3, "Info")
									end
								end)
							)
							_tin(
								M4.Conns,
								aG.PlayerRemoving:Connect(function(bs)
									if S.Unloaded then
										return
									end
									if a1("JoinLeaveLogger", _F) then
										a3("Player Left", bs.DisplayName .. " (@" .. bs.Name .. ") left", 3, "Info")
									end
								end)
							)
						end
						bc.saveRejoinSpot = be
						bc.restoreRejoinSpotIfSaved = bf
						bc.installAntiKickHook = bh
						bc.installAutoRejoinWatcher = bi
						bc.applyNoKillbricks = bk
						bc.ensureChatLoggerGui = bo
						bc.sendChatMessage = bq
						bi()
						bf()
						a9("Mod04_SafetyAndExtras", function(dt)
							local br = dt or 0.016
							bm()
							M4.StepAcc.Staff += br
							if M4.StepAcc.Staff >= 2.0 then
								M4.StepAcc.Staff = 0
								bj()
							end
							if a1("ChatSpammer", _F) then
								local bs = _mx(0.25, (_tn(a1("SpamDelay", 1000)) or 1000) / 1000)
								if os.clock() - M4.LastSpamAt >= bs then
									M4.LastSpamAt = os.clock()
									local bt = _ts(a1("SpamMessage", "") or "")
									if #bt > 0 then
										bq(bt)
									end
								end
							end
						end)
						ba(function()
							bk(_F)
							for br, bs in _pr(M4.HiddenPlayersSaved) do
								if br and br.Parent then
									_pc(function()
										br.Transparency = bs
									end)
								end
							end
							table.clear(M4.HiddenPlayersSaved)
							for br, bs in _pr(M4.HiddenNamesSaved) do
								if br and br.Parent then
									_pc(function()
										br.DisplayDistanceType = bs
									end)
								end
							end
							table.clear(M4.HiddenNamesSaved)
							if M4.ChatGui then
								_pc(function()
									M4.ChatGui:Destroy()
								end)
								M4.ChatGui = nil
								M4.ChatList = nil
							end
							for _, c in _ip(M4.ChatConns) do
								if c and c.Disconnect then
									_pc(function()
										c:Disconnect()
									end)
								end
							end
							table.clear(M4.ChatConns)
							for _, c in _ip(M4.Conns) do
								if c and c.Disconnect then
									_pc(function()
										c:Disconnect()
									end)
								end
							end
							table.clear(M4.Conns)
						end)
					end
					do
						local function bd()
							local be = aD("request") or aD("http_request")
							if type(be) == "function" then
								return be
							end
							local bf = aD("syn")
							if type(bf) == "table" and type(bf.request) == "function" then
								return bf.request
							end
							local bh = aD("http")
							if type(bh) == "table" and type(bh.request) == "function" then
								return bh.request
							end
							return nil
						end
						local function be(bf)
							local bh = aD("setclipboard") or aD("toclipboard")
							if type(bh) == "function" then
								local ok = _pc(bh, _ts(bf))
								return ok
							end
							return _F
						end
						local function bf()
							local bh = aD("makefolder")
							if type(bh) == "function" then
								_pc(bh, "KatalystHub")
								_pc(bh, aY)
							end
						end
						local function bh(bi)
							local bj = aD("isfile")
							local bk = aD("readfile")
							if type(bj) ~= "function" or type(bk) ~= "function" or not aN then
								return nil
							end
							local bl, bm = _pc(bj, bi)
							if not bl or not bm then
								return nil
							end
							local bn, bo = _pc(bk, bi)
							if not bn or type(bo) ~= "string" then
								return nil
							end
							local bq, br = _pc(aN.JSONDecode, aN, bo)
							if bq and type(br) == "table" then
								return br
							end
							return nil
						end
						local function bi(bj, bk)
							local bl = aD("writefile")
							if type(bl) ~= "function" or not aN then
								return _F
							end
							bf()
							local bm, bn = _pc(aN.JSONEncode, aN, bk)
							if not bm then
								return _F
							end
							return _pc(bl, bj, bn)
						end
						local function bj(bk, bl, bm, bn, bo)
							local bq = _ts(a1("WebhookURL", "") or ""):match("^%s*(.-)%s*$")
							if #bq == 0 then
								return _F
							end
							if
								not (
									bq:find("discord.com/api/webhooks/", 1, _T)
									or bq:find("discordapp.com/api/webhooks/", 1, _T)
								)
							then
								return _F
							end
							if bk and bk ~= "Test" then
								local br = a1("WebhookEvents", {})
								if type(br) == "table" and next(br) ~= nil and not br[bk] then
									return _F
								end
							end
							local br = os.clock()
							if bk and M4.WebhookCooldowns[bk] and (br - M4.WebhookCooldowns[bk] < 10) then
								return _F
							end
							if bk then
								M4.WebhookCooldowns[bk] = br
							end
							local bs = bd()
							if type(bs) ~= "function" or not aN then
								return _F
							end
							local bt = {
								title = _ts(bl or "Katalyst — Four Blues"),
								description = _ts(bm or ""),
								color = _tn(bo) or 4886754,
								footer = { text = _sf("PlaceId: %d | JobId: %s", game.PlaceId, _ts(game.JobId)) },
								timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"),
							}
							if type(bn) == "table" and #bn > 0 then
								bt.fields = bn
							end
							local bu = aN:JSONEncode({ username = "Katalyst • Four Blues", embeds = { bt } })
							local ok, bw = _pc(
								bs,
								{ Url = bq, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = bu }
							)
							return ok
								and type(bw) == "table"
								and (bw.StatusCode == nil or (bw.StatusCode >= 200 and bw.StatusCode < 300))
						end
						local function bk(bl)
							if type(bl) ~= "string" or #bl == 0 then
								return
							end
							M4.VisitedServers[bl] = os.time()
							bi(aY .. "/visited_servers.json", M4.VisitedServers)
							local bm = bh(aY .. "/recent_servers.json") or {}
							local bn =
								{ { id = bl, placeId = game.PlaceId, players = aG and #aG:GetPlayers() or 0, ts = os.time() } }
							for _, bo in _ip(bm) do
								if type(bo) == "table" and bo.id ~= bl and #bn < 12 then
									_tin(bn, bo)
								end
							end
							M4.RecentServers = bn
							bi(aY .. "/recent_servers.json", bn)
						end
						do
							local bl = bh(aY .. "/visited_servers.json")
							if type(bl) == "table" then
								local bm = os.time()
								for id, ts in _pr(bl) do
									if type(ts) == "number" and (bm - ts) < 1800 then
										M4.VisitedServers[id] = ts
									end
								end
							end
							local bm = bh(aY .. "/recent_servers.json")
							if type(bm) == "table" then
								M4.RecentServers = bm
							end
						end
						local function bl(bm, bn)
							local bo = (bm == "Desc") and "Desc" or "Asc"
							local bq = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=%d",
								game.PlaceId,
								bo,
								_tn(bn) or 100
							)
							local br = nil
							local bs, bt = _pc(game.HttpGet, game, bq)
							if bs and type(bt) == "string" and #bt > 0 then
								br = bt
							else
								local bu = bd()
								if type(bu) == "function" then
									local bw, bx = _pc(bu, { Url = bq, Method = "GET" })
									if bw and type(bx) == "table" and type(bx.Body) == "string" then
										br = bx.Body
									end
								end
							end
							if not br or not aN then
								return {}
							end
							local bu, bw = _pc(aN.JSONDecode, aN, br)
							if not bu or type(bw) ~= "table" or type(bw.data) ~= "table" then
								return {}
							end
							return bw.data
						end
						local function bm()
							local bn = bl("Asc", 100)
							table.clear(M4.PublicServers)
							table.clear(M4.ServerLabelMap)
							local bo = {}
							local bq = _tn(a1("HopMinPlayers", 0)) or 0
							local br = _tn(a1("HopMaxPlayers", 24)) or 24
							local bs = 0
							for _, bt in _ip(bn) do
								if type(bt) == "table" and bt.id and bt.id ~= game.JobId then
									local bu = _tn(bt.playing) or 0
									local bw = _tn(bt.maxPlayers) or 24
									if bu >= bq and bu <= br and bu < bw then
										bs += 1
										local bx = bt.ping and (_ts(_mf(bt.ping)) .. "ms") or "?ms"
										local by = _sf("#%d  %d/%d players  %s", bs, bu, bw, bx)
										_tin(M4.PublicServers, bt)
										_tin(bo, by)
										M4.ServerLabelMap[by] = bt
									end
								end
							end
							if #bo == 0 then
								bo = { "No other servers" }
							end
							if aw and aw.Options and aw.Options.ServerPick and aw.Options.ServerPick.SetValues then
								aw.Options.ServerPick:SetValues(bo)
							end
							table.clear(M4.RecentLabelMap)
							local bt = {}
							for i, r in _ip(M4.RecentServers) do
								if type(r) == "table" and r.id then
									local bu = _sf("Recent #%d (%s...)", i, _ts(r.id):sub(1, 8))
									_tin(bt, bu)
									M4.RecentLabelMap[bu] = r
								end
							end
							if #bt == 0 then
								bt = { "No recent servers" }
							end
							if
								aw
								and aw.Options
								and aw.Options.RecentServerPick
								and aw.Options.RecentServerPick.SetValues
							then
								aw.Options.RecentServerPick:SetValues(bt)
							end
							a3("Server Browser", _sf("%d servers found", #M4.PublicServers), 3, "Info")
							return M4.PublicServers
						end
						local function bn(bo, bq)
							if not aM or not aW then
								return _F
							end
							bk(game.JobId)
							if a1("SaveSpot", _F) and type(bc.saveRejoinSpot) == "function" then
								bc.saveRejoinSpot()
							end
							local ok = _pc(aM.TeleportToPlaceInstance, aM, _tn(bo) or game.PlaceId, _ts(bq), aW)
							if not ok then
								a3("Server", "Couldn't join that server", 3, "Error")
							end
							return ok
						end
						local function bo(bq)
							local br = _ts(bq or a1("HopOrder", "Lowest Ping"))
							local bs = (br == "Most Players") and "Desc" or "Asc"
							local bt = bl(bs, 100)
							local bu = _tn(a1("HopMinPlayers", 0)) or 0
							local bw = _tn(a1("HopMaxPlayers", 24)) or 24
							local bx = a1("HopSkipVisited", _T)
							local by = {}
							for _, bz in _ip(bt) do
								if type(bz) == "table" and bz.id and bz.id ~= game.JobId then
									local bA = _tn(bz.playing) or 0
									local bB = _tn(bz.maxPlayers) or 24
									local bC = (not bx) or not M4.VisitedServers[bz.id]
									if bC and bA >= bu and bA <= bw and bA < bB then
										_tin(by, bz)
									end
								end
							end
							if #by == 0 and bx then
								for _, bz in _ip(bt) do
									if
										type(bz) == "table"
										and bz.id
										and bz.id ~= game.JobId
										and (bz.playing or 0) < (bz.maxPlayers or 24)
									then
										_tin(by, bz)
									end
								end
							end
							if #by == 0 then
								a3("Server Hop", "No other server found, rejoining", 3, "Warning")
								if aM and aW then
									_pc(aM.TeleportToPlaceInstance, aM, game.PlaceId, game.JobId, aW)
								end
								return _F
							end
							local bz = by[1]
							if br == "Lowest Ping" then
								table.sort(by, function(a, b)
									return (_tn(a.ping) or math.huge) < (_tn(b.ping) or math.huge)
								end)
								bz = by[1]
							elseif br == "Most Players" then
								table.sort(by, function(a, b)
									return (_tn(a.playing) or 0) > (_tn(b.playing) or 0)
								end)
								bz = by[1]
							elseif br == "Smallest" then
								table.sort(by, function(a, b)
									return (_tn(a.playing) or 0) < (_tn(b.playing) or 0)
								end)
								bz = by[1]
							else
								bz = by[math.random(1, #by)]
							end
							a3(
								"Server Hop",
								_sf("Hopping to a server with %d players", _tn(bz.playing) or 0),
								3,
								"Success"
							)
							bj(
								"Server Hop",
								"Server Hop",
								_sf(
									"Hopping to server `%s` (%d/%d players)",
									_ts(bz.id),
									_tn(bz.playing) or 0,
									_tn(bz.maxPlayers) or 24
								),
								nil,
								3447003
							)
							return bn(game.PlaceId, bz.id)
						end
						local function bq(br)
							local bs = _ts(br or a1("ServerLink", "") or "")
							local bt = bs:match("gameInstanceId=([%x%-]+)")
								or bs:match("^%s*(%x+%-%x+%-%x+%-%x+%-%x+)%s*$")
							if not bt then
								a3("Server Link", "That isn't a server link or JobId", 3, "Error")
								return _F
							end
							local bu = _tn(bs:match("placeId=(%d+)")) or game.PlaceId
							return bn(bu, bt)
						end
						local function br()
							local bs = _sf(
								"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
								game.PlaceId,
								_ts(game.JobId)
							)
							local ok = be(bs)
							a3(
								"Server",
								ok and "Server link copied" or "Couldn't copy link",
								3,
								ok and "Success" or "Error"
							)
						end
						local function bs()
							local ok = be(game.JobId)
							a3(
								"Server",
								ok and "Job ID copied" or "Couldn't copy Job ID",
								3,
								ok and "Success" or "Error"
							)
						end
						local function bt()
							local ws = a4()
							local bu = ws and ws.DistributedGameTime or 0
							a3("Server Age", "Uptime: " .. bc.formatDuration(bu), 5, "Info")
						end
						bc.sendWebhook = bj
						bc.refreshServerBrowser = bm
						bc.joinServerInstance = bn
						bc.hopServer = bo
						bc.joinServerByLink = bq
						bc.copyServerLink = br
						bc.copyJobId = bs
						bc.showServerAge = bt
						bk(game.JobId)
						a9("Mod04_ServerTimers", function(dt)
							M4.StepAcc.Timers += (dt or 0.016)
							if M4.StepAcc.Timers < 1.0 then
								return
							end
							M4.StepAcc.Timers = 0
							local bu = os.clock()
							if a1("KickTimer", _F) then
								if M4.KickDeadline == 0 then
									M4.KickDeadline = bu + (_tn(a1("KickTimerMins", 30)) or 30) * 60
								elseif bu >= M4.KickDeadline and aW then
									M4.KickDeadline = 0
									aW:Kick("Katalyst: Kick Timer expired")
									return
								end
							else
								M4.KickDeadline = 0
							end
							if a1("HopTimer", _F) then
								if M4.HopDeadline == 0 then
									M4.HopDeadline = bu + (_tn(a1("HopTimerMinutes", 30)) or 30) * 60
								elseif bu >= M4.HopDeadline then
									M4.HopDeadline = 0
									a3("Hop Timer", "Time's up, hopping servers", 3, "Info")
									bo()
									return
								end
							else
								M4.HopDeadline = 0
							end
						end)
					end
					do
						local bd = ay.EspTab
						local be = ay.UtilTab
						local function bf()
							local bh = {}
							if aG then
								for _, bi in _ip(aG:GetPlayers()) do
									if bi ~= aW then
										_tin(bh, bi.Name)
									end
								end
							end
							table.sort(bh)
							if #bh == 0 then
								_tin(bh, "None")
							end
							return bh
						end
						local function bh(bi, bj, bk)
							if not bi or not a2(bj) then
								return nil
							end
							local cb = bk.Callback
							bk.Callback = function(v)
								az[bj] = v
								if type(cb) == "function" then
									cb(v)
								end
							end
							return bi:AddToggle(bj, bk)
						end
						local function bi(bj, bk, bl)
							if not bj or not a2(bk) then
								return nil
							end
							local cb = bl.Callback
							bl.Callback = function(v)
								local bm = _tn(v) or bl.Default
								az[bk] = bm
								if type(cb) == "function" then
									cb(bm)
								end
							end
							return bj:AddSlider(bk, bl)
						end
						local function bj(bk, bl, bm)
							if not bk or not a2(bl) then
								return nil
							end
							local cb = bm.Callback
							bm.Callback = function(v)
								az[bl] = v
								if type(cb) == "function" then
									cb(v)
								end
							end
							return bk:AddDropdown(bl, bm)
						end
						local function bk(bl, bm, bn)
							if not bl or not a2(bm) then
								return nil
							end
							local cb = bn.Callback
							bn.Callback = function(v)
								az[bm] = v
								if type(cb) == "function" then
									cb(v)
								end
							end
							return bl:AddInput(bm, bn)
						end
						local function bl(bm, bn, bo)
							if not bm or not a2(bn) or type(bm.AddColorPicker) ~= "function" then
								return nil
							end
							local cb = bo.Callback
							bo.Callback = function(v)
								az[bn] = v
								if type(cb) == "function" then
									cb(v)
								end
							end
							return bm:AddColorPicker(bn, bo)
						end
						if bd and a2("ESPBoxes") then
							local bm = bd:AddGroupbox("Player ESP Settings", "sliders-horizontal")
							bl(bm, "PlayerESPColor", { Text = "ESP Color", Default = az.PlayerESPColor })
							bh(bm, "ESPShowLocalPlayer", { Text = "Show Local Player", Default = _F })
							bj(bm, "ESPTarget", { Text = "ESP Target", Values = bf(), Default = nil, Multi = _F })
							bm:AddButton({
								Text = "Refresh ESP Players",
								Func = function()
									local bn = bf()
									if
										aw
										and aw.Options
										and aw.Options.ESPTarget
										and aw.Options.ESPTarget.SetValues
									then
										aw.Options.ESPTarget:SetValues(bn)
									end
								end,
							})
							bh(bm, "ESPTargetOnly", { Text = "ESP Single Player", Default = _F })
							bh(bm, "ESPNearestOnly", { Text = "ESP Nearest Only", Default = _F })
							bh(bm, "ESPBoxes", { Text = "Boxes", Default = _T })
							bh(bm, "ESPGlow", { Text = "Box Glow", Default = _T })
							bh(bm, "ESPChams", { Text = "Player Chams", Default = _F })
							bh(bm, "ESPShowName", { Text = "Name", Default = _T })
							bh(bm, "ESPShowDist", { Text = "Distance", Default = _T })
							bh(bm, "ESPShowHealth", { Text = "Health Bar", Default = _T })
							bh(bm, "ESPShowWeapon", { Text = "Weapon", Default = _T })
							bh(bm, "ESPTracers", { Text = "Tracers", Default = _F })
							bh(bm, "StreamProofESP", { Text = "Stream-Proof Drawing", Default = _F })
							bi(
								bm,
								"ESPDist",
								{ Text = "Max Distance", Default = 7520, Min = 100, Max = 15000, Decimals = 0 }
							)
							bj(
								bm,
								"BoxType",
								{ Text = "Box Type", Values = { "2D", "Corner" }, Default = "2D", Multi = _F }
							)
							bj(bm, "EspFont", {
								Text = "ESP Font",
								Values = {
									"JetBrains Mono",
									"Code",
									"RobotoMono",
									"GothamBold",
									"Space Mono",
									"IBM Plex Mono",
									"Chakra Petch",
									"Orbitron",
								},
								Default = "JetBrains Mono",
								Multi = _F,
								Callback = function(v)
									bc.setSlimetimeFont(v)
								end,
							})
							bi(
								bm,
								"GlowT1",
								{ Text = "Glow Top Trans", Default = 0.75, Min = 0, Max = 1, Decimals = 2 }
							)
							bi(
								bm,
								"GlowT2",
								{ Text = "Glow Bot Trans", Default = 0.75, Min = 0, Max = 1, Decimals = 2 }
							)
							bi(
								bm,
								"ChamsFillT",
								{ Text = "Chams Fill Trans", Default = 0.2, Min = 0, Max = 1, Decimals = 2 }
							)
							bl(bm, "BoxTopColor", { Text = "Box Top", Default = az.BoxTopColor })
							bl(bm, "BoxBotColor", { Text = "Box Bottom", Default = az.BoxBotColor })
							bl(bm, "ChamsColor", { Text = "Chams Color", Default = az.ChamsColor })
							local bn = bd:AddGroupbox("Mob ESP Settings", "skull")
							bh(bn, "MobESPBosses", { Text = "Show Bosses", Default = _T })
							bh(bn, "MobESPMobs", { Text = "Show Mobs", Default = _T })
							bh(bn, "MobESPNearest", { Text = "Nearest Only", Default = _F })
							bh(bn, "MobESPBoxes", { Text = "Mob Boxes", Default = _T })
							bh(bn, "MobESPFilled", { Text = "Filled Box", Default = _F })
							bh(bn, "MobESPGlow", { Text = "Mob Box Glow", Default = _T })
							bh(bn, "MobESPChams", { Text = "Mob Chams", Default = _F })
							bi(
								bn,
								"MobESPChamsFill",
								{ Text = "Mob Chams Trans", Default = 0.45, Min = 0, Max = 1, Decimals = 2 }
							)
							bh(bn, "MobESPName", { Text = "Mob Name", Default = _T })
							bh(bn, "MobESPLevel", { Text = "Mob Level", Default = _T })
							bh(bn, "MobESPHealth", { Text = "Mob Health", Default = _T })
							bh(bn, "MobESPDistance", { Text = "Mob Distance", Default = _T })
							bi(
								bn,
								"MobESPMaxDist",
								{ Text = "Mob Max Dist", Default = 1500, Min = 100, Max = 10000, Decimals = 0 }
							)
							bl(bn, "MobESPColor", { Text = "Mob Color", Default = az.MobESPColor })
							bl(bn, "MobESPBossColor", { Text = "Boss Color", Default = az.MobESPBossColor })
							local bo = bd:AddGroupbox("Fruits, Chests & World ESP", "map-pin")
							bh(
								bo,
								"FruitAlert",
								{ Text = "Fruit Spawn Alert", Description = "Tells you when a fruit shows up", Default = _F }
							)
							bo:AddButton({
								Text = "Go To Fruit",
								Description = "Glides to the nearest spawned fruit",
								Func = bc.goToNearestFruit,
							})
							bh(bo, "WorldEsp_chests", { Text = "Chest Spawns", Default = _F })
							bl(bo, "WorldEspColor_chests", { Text = "Chest Colour", Default = az.WorldEspColor_chests })
							bh(bo, "WorldEspRarity", { Text = "Chest Rarity Colours", Default = _T })
							bh(bo, "WorldEspItems", { Text = "Chest Items", Default = _T })
							bh(bo, "WorldEsp_crates", { Text = "Crates & Barrels", Default = _F })
							bl(bo, "WorldEspColor_crates", { Text = "Crate Colour", Default = az.WorldEspColor_crates })
							bh(bo, "WorldEsp_travel", { Text = "Inns & Fast Travel", Default = _F })
							bl(
								bo,
								"WorldEspColor_travel",
								{ Text = "Travel Colour", Default = az.WorldEspColor_travel }
							)
							bh(bo, "WorldEsp_npcs", { Text = "Quest NPCs", Default = _F })
							bl(bo, "WorldEspColor_npcs", { Text = "NPC Colour", Default = az.WorldEspColor_npcs })
							bh(bo, "WorldEsp_stores", { Text = "Shops & Smiths", Default = _F })
							bl(bo, "WorldEspColor_stores", { Text = "Store Colour", Default = az.WorldEspColor_stores })
							bh(bo, "WorldEsp_trainers", { Text = "Style & Haki Trainers", Default = _F })
							bl(
								bo,
								"WorldEspColor_trainers",
								{ Text = "Trainer Colour", Default = az.WorldEspColor_trainers }
							)
							bh(bo, "WorldEsp_spawns", { Text = "Spawn Points", Default = _F })
							bl(bo, "WorldEspColor_spawns", { Text = "Spawn Colour", Default = az.WorldEspColor_spawns })
							bh(bo, "ObjectESP", { Text = "Object ESP (All)", Default = _F })
							bh(bo, "WorldEspChams", { Text = "World Chams", Default = _F })
							bh(bo, "WorldEspName", { Text = "World Names", Default = _T })
							bh(bo, "WorldEspDistance", { Text = "World Distance", Default = _T })
							bi(
								bo,
								"WorldEspRange",
								{ Text = "World ESP Range", Default = 3500, Min = 100, Max = 15000, Decimals = 0 }
							)
							local bq = bd:AddGroupbox("HUD ESP", "monitor")
							bh(bq, "HudEsp", { Text = "HUD ESP", Default = _F })
							bh(bq, "HudEspPlayers", { Text = "HUD Players", Default = _T })
							bh(bq, "HudEspMobs", { Text = "HUD Mobs", Default = _F })
							bh(bq, "HudEspBosses", { Text = "HUD Bosses", Default = _T })
							bh(bq, "HudEspSelf", { Text = "HUD Self", Default = _F })
							bh(bq, "HudEspBox", { Text = "HUD Border", Default = _T })
							bh(bq, "HudEspFill", { Text = "HUD Solid Fill", Default = _F })
							bh(bq, "HudEspHealth", { Text = "HUD Health", Default = _T })
							bh(bq, "HudEspWill", { Text = "HUD Will / Stamina", Default = _T })
							bh(bq, "HudEspDetails", { Text = "HUD Details", Default = _T })
							bh(bq, "HudEspDistance", { Text = "HUD Distance", Default = _T })
							bi(
								bq,
								"HudEspScale",
								{ Text = "HUD Scale", Default = 1.0, Min = 0.6, Max = 1.8, Decimals = 2 }
							)
							bi(
								bq,
								"HudEspLimit",
								{ Text = "HUD Max Count", Default = 24, Min = 4, Max = 60, Decimals = 0 }
							)
							bi(
								bq,
								"HudEspMaxDistance",
								{ Text = "HUD Max Dist", Default = 2500, Min = 100, Max = 10000, Decimals = 0 }
							)
							bl(bq, "HudEspPlayerColor", { Text = "HUD Player Color", Default = az.HudEspPlayerColor })
							bl(bq, "HudEspMobColor", { Text = "HUD Mob Color", Default = az.HudEspMobColor })
							bl(bq, "HudEspBossColor", { Text = "HUD Boss Color", Default = az.HudEspBossColor })
						end
						if be and a2("NoFog") then
							local bm = be:AddGroupbox("Lighting, Camera & Perf", "sun")
							bh(bm, "NoFog", {
								Text = "No Fog",
								Default = _F,
								Callback = function()
									bc.applyLightingState()
								end,
							})
							bh(bm, "NoAtmosphere", {
								Text = "No Atmosphere",
								Default = _F,
								Callback = function()
									bc.applyLightingState()
								end,
							})
							bi(bm, "Brightness", {
								Text = "Brightness",
								Default = 2,
								Min = 0,
								Max = 10,
								Decimals = 1,
								Callback = function()
									bc.applyLightingState()
								end,
							})
							bh(bm, "CustomAmbient", {
								Text = "World Ambient",
								Default = _F,
								Callback = function()
									bc.applyLightingState()
								end,
							})
							bl(bm, "WorldAmbient", {
								Text = "Ambient Color",
								Default = az.WorldAmbient,
								Callback = function()
									bc.applyLightingState()
								end,
							})
							bh(bm, "TimeOfDay", {
								Text = "Force Time of Day",
								Default = _F,
								Callback = function()
									bc.applyLightingState()
								end,
							})
							bi(bm, "TimeOfDayHour", {
								Text = "Hour",
								Default = 14,
								Min = 0,
								Max = 24,
								Decimals = 1,
								Callback = function()
									bc.applyLightingState()
								end,
							})
							bj(
								bm,
								"SpectatePlayers",
								{ Text = "Spectate Target", Values = bf(), Default = nil, Multi = _F }
							)
							bm:AddButton({
								Text = "Refresh Players",
								Func = function()
									local bn = bf()
									if aw and aw.Options then
										for _, bo in _ip({ "SpectatePlayers", "AttachTargetPlayer", "FlingTarget" }) do
											if aw.Options[bo] and aw.Options[bo].SetValues then
												aw.Options[bo]:SetValues(bn)
											end
										end
									end
								end,
							})
							bm:AddButton({
								Text = "Spectate / Stop",
								Func = function()
									bc.toggleSpectate()
								end,
							})
							bh(bm, "Force3rdPerson", { Text = "Force 3rd Person", Default = _F })
							bh(bm, "FOVChanger", { Text = "Custom FOV", Default = _F })
							bi(bm, "FOV", { Text = "FOV", Default = 70, Min = 30, Max = 120, Decimals = 0 })
							bh(bm, "InfZoom", { Text = "Infinite Zoom", Default = _F })
							bh(bm, "Freecam", { Text = "Free Cam", Default = _F })
							bi(
								bm,
								"FreeCamSens",
								{ Text = "Freecam Sens", Default = 0.3, Min = 0.1, Max = 5, Decimals = 1 }
							)
							bi(
								bm,
								"FreeCamSpeed",
								{ Text = "Freecam Speed", Default = 12, Min = 1, Max = 50, Decimals = 1 }
							)
							local bn = bh(bm, "XRay", {
								Text = "X-Ray",
								Default = _F,
								Callback = function(v)
									bc.applyXRay(v)
								end,
							})
							if bn and aw and type(aw.BindKeybind) == "function" then
								_pc(aw.BindKeybind, aw, bn, { Default = Enum.KeyCode.P })
							end
							bi(bm, "FPSCap", {
								Text = "FPS Cap (0 = Unlim)",
								Default = 0,
								Min = 0,
								Max = 360,
								Decimals = 0,
								Callback = function(v)
									bc.applyFPSCap(v)
								end,
							})
							bh(bm, "No3DRender", {
								Text = "Disable 3D Rendering",
								Default = _F,
								Callback = function(v)
									bc.apply3DRendering(v)
								end,
							})
							bh(bm, "HideScreen", {
								Text = "Hide Screen (AFK)",
								Default = _F,
								Callback = function(v)
									bc.applyHideScreen(v)
								end,
							})
							bh(bm, "PotatoMode", {
								Text = "Potato Mode",
								Default = _F,
								Callback = function(v)
									bc.applyPotatoMode(v)
								end,
							})
							bh(bm, "HideMap", {
								Text = "Hide Map",
								Default = _F,
								Callback = function(v)
									bc.applyHideMap(v)
								end,
							})
							bm:AddButton({ Text = "Nuke Effects", Func = bc.nukeEffects })
							bm:AddButton({ Text = "Kill Shadows", Func = bc.killShadows })
							local bo = be:AddGroupbox("Dealer, Codes & NPC TP", "shopping-cart")
							bh(
								bo,
								"DealerAlert",
								{
									Text = "Dealer Alert",
									Description = "Tells you when the dealer lands or updates stock",
									Default = _F,
								}
							)
							bj(
								bo,
								"DealerWant",
								{
									Text = "Wanted Fruits",
									Values = {
										"Bomb",
										"Chop",
										"Spin",
										"Spring",
										"Smoke",
										"Flame",
										"Ice",
										"Sand",
										"Dark",
										"Light",
										"Magma",
										"Rubber",
										"Rumble",
										"Buddha",
										"Quake",
										"Phoenix",
										"Dough",
										"Dragon",
									},
									Default = {},
									Multi = _T,
								}
							)
							bh(bo, "DealerBuy", { Text = "Auto Buy Wanted Fruit", Default = _F })
							bo:AddButton({ Text = "Go To Dealer", Func = bc.goToFruitDealer })
							bo:AddButton({
								Text = "Check Dealer Stock",
								Func = function()
									local bq = bc.readDealerStock()
									a3("Dealer Stock", #bq > 0 and _tcc(bq, ", ") or "No stock data visible", 5, "Info")
								end,
							})
							bo:AddButton({ Text = "Swap Stored Fruit", Func = bc.swapStoredFruit })
							bk(bo, "CodeInput", { Text = "Code", Placeholder = "Enter promo code..." })
							bo:AddButton({
								Text = "Redeem Code",
								Func = function()
									bc.redeemCode(a1("CodeInput", ""))
								end,
							})
							bo:AddButton({
								Text = "Redeem All Codes",
								Func = function()
									_tks(bc.redeemAllCodes)
								end,
							})
							bj(bo, "NpcRegion", {
								Text = "NPC Region",
								Values = { "All" },
								Default = "All",
								Multi = _F,
								Callback = function(v)
									local bq = M4.NpcByRegion[_ts(v)] or M4.NpcByRegion["All"] or {}
									if aw and aw.Options and aw.Options.NpcName and aw.Options.NpcName.SetValues then
										aw.Options.NpcName:SetValues(bq)
									end
								end,
							})
							bj(
								bo,
								"NpcName",
								{ Text = "NPC Teleport", Values = { "Press Refresh NPCs" }, Default = nil, Multi = _F }
							)
							bo:AddButton({ Text = "Refresh NPCs", Func = bc.refreshNpcDirectory })
							bo:AddButton({
								Text = "Teleport To NPC",
								Func = function()
									bc.teleportToNpc()
								end,
							})
							local bq = be:AddGroupbox("Watchdogs, Chat & Extras", "shield")
							bi(
								bq,
								"NearbyDist",
								{ Text = "Nearby Alert Dist", Default = 500, Min = 50, Max = 10000, Decimals = 0 }
							)
							bi(
								bq,
								"KickNearbyDist",
								{ Text = "Kick Nearby Dist", Default = 50, Min = 10, Max = 500, Decimals = 0 }
							)
							bh(bq, "StaffDetect", { Text = "Staff Detection", Default = _F })
							bh(bq, "StaffKick", { Text = "Kick On Staff Join", Default = _F })
							bq:AddButton({
								Text = "Set Retreat Position",
								Func = function()
									local r = a7(aW)
									if r then
										M4.RetreatCFrame = r.CFrame
										a3("Retreat", "Saved retreat spot", 3, "Success")
									end
								end,
							})
							bq:AddButton({
								Text = "Clear Retreat Position",
								Func = function()
									M4.RetreatCFrame = nil
									a3("Retreat", "Cleared retreat spot", 3, "Info")
								end,
							})
							bh(bq, "AutoRetreat", { Text = "Auto Retreat", Default = _F })
							bi(
								bq,
								"RetreatHP",
								{ Text = "Retreat At HP %", Default = 30, Min = 1, Max = 90, Decimals = 0 }
							)
							bh(bq, "AntiKick", {
								Text = "Anti Kick",
								Default = _F,
								Callback = function(v)
									if v then
										bc.installAntiKickHook()
									end
								end,
							})
							bh(bq, "NoKillbricks", {
								Text = "No Killbricks",
								Default = _F,
								Callback = function(v)
									bc.applyNoKillbricks(v)
								end,
							})
							bh(bq, "AntiRagdoll", { Text = "Anti Ragdoll", Default = _F })
							bh(bq, "AntiFling", { Text = "Anti Fling", Default = _F })
							bh(bq, "AntiKnockback", { Text = "Anti Knockback", Default = _F })
							bh(bq, "TPOnDeath", { Text = "TP Back on Death", Default = _F })
							bh(bq, "SaveSpot", { Text = "Rejoin Same Spot", Default = _F })
							bq:AddButton({
								Text = "Kill Self",
								Func = function()
									local h = a8(aW)
									if h then
										h.Health = 0
									end
								end,
							})
							bh(bq, "HideChar", { Text = "Hide Character", Default = _F })
							bh(bq, "HideOthers", { Text = "Hide Others", Default = _F })
							bh(bq, "HideAllPlayers", { Text = "Hide All Players", Default = _F })
							bh(bq, "HideAllNames", { Text = "Hide All Names", Default = _F })
							bj(
								bq,
								"AttachTargetPlayer",
								{ Text = "Attach Target", Values = bf(), Default = nil, Multi = _F }
							)
							bh(bq, "AttachSelected", { Text = "Attach Player", Default = _F })
							bi(
								bq,
								"AttachDist",
								{ Text = "Attach Distance", Default = 3, Min = -30, Max = 30, Decimals = 1 }
							)
							bi(
								bq,
								"AttachHeight",
								{ Text = "Attach Height", Default = 0, Min = -20, Max = 20, Decimals = 1 }
							)
							bj(bq, "FlingTarget", { Text = "Fling Target", Values = bf(), Default = nil, Multi = _F })
							bh(bq, "FlingPlayer", { Text = "Fling Player", Default = _F })
							bh(bq, "ChatLogger", {
								Text = "Chat Logger",
								Default = _F,
								Callback = function(v)
									bc.ensureChatLoggerGui(v)
								end,
							})
							bk(bq, "SpamMessage", { Text = "Spam Message", Placeholder = "Message to spam..." })
							bi(
								bq,
								"SpamDelay",
								{ Text = "Spam Delay (ms)", Default = 1000, Min = 250, Max = 10000, Decimals = 0 }
							)
							bh(bq, "ChatSpammer", { Text = "Chat Spammer", Default = _F })
							bh(bq, "JoinLeaveLogger", { Text = "Join / Leave Logger", Default = _F })
							bq:AddButton({
								Text = "Infinite Yield",
								Func = function()
									local br = aD("loadstring")
									if type(br) == "function" then
										local ok, bs = _pc(
											game.HttpGet,
											game,
											"https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"
										)
										if ok and type(bs) == "string" then
											local bt = br(bs)
											if type(bt) == "function" then
												_tks(bt)
											end
										end
									end
								end,
							})
							local br = be:AddGroupbox("Server Browser & Webhooks", "server")
							bj(
								br,
								"HopOrder",
								{
									Text = "Hop Order",
									Values = { "Lowest Ping", "Most Players", "Smallest", "Random" },
									Default = "Lowest Ping",
									Multi = _F,
								}
							)
							bi(
								br,
								"HopMinPlayers",
								{ Text = "Min Players", Default = 0, Min = 0, Max = 24, Decimals = 0 }
							)
							bi(
								br,
								"HopMaxPlayers",
								{ Text = "Max Players", Default = 24, Min = 1, Max = 24, Decimals = 0 }
							)
							bh(br, "HopSkipVisited", { Text = "Skip Visited", Default = _T })
							bj(
								br,
								"ServerPick",
								{ Text = "Servers", Values = { "Press Refresh" }, Default = nil, Multi = _F }
							)
							br:AddButton({
								Text = "Refresh Servers",
								Func = function()
									_tks(bc.refreshServerBrowser)
								end,
							})
							br:AddButton({
								Text = "Join Selected Server",
								Func = function()
									local bs = _ts(a1("ServerPick", "") or "")
									local bt = M4.ServerLabelMap[bs]
									if bt and bt.id then
										bc.joinServerInstance(game.PlaceId, bt.id)
									else
										a3("Server Browser", "Pick a server first", 3, "Error")
									end
								end,
							})
							bj(
								br,
								"RecentServerPick",
								{ Text = "Recent Servers", Values = { "Press Refresh" }, Default = nil, Multi = _F }
							)
							br:AddButton({
								Text = "Join Recent Server",
								Func = function()
									local bs = _ts(a1("RecentServerPick", "") or "")
									local bt = M4.RecentLabelMap[bs]
									if bt and bt.id then
										bc.joinServerInstance(bt.placeId or game.PlaceId, bt.id)
									else
										a3("Recent Servers", "Pick a recent server first", 3, "Error")
									end
								end,
							})
							br:AddButton({ Text = "Copy Server Link", Func = bc.copyServerLink })
							br:AddButton({ Text = "Copy Job ID", Func = bc.copyJobId })
							br:AddButton({ Text = "Server Age", Func = bc.showServerAge })
							bk(br, "ServerLink", { Text = "Join By Link", Placeholder = "server link or JobId" })
							br:AddButton({
								Text = "Join Link",
								Func = function()
									bc.joinServerByLink()
								end,
							})
							bh(br, "AutoRejoin", { Text = "Auto Rejoin", Default = _F })
							bh(br, "KickTimer", { Text = "Kick Timer", Default = _F })
							bi(
								br,
								"KickTimerMins",
								{ Text = "Kick Minutes", Default = 30, Min = 1, Max = 240, Decimals = 0 }
							)
							bh(br, "HopTimer", { Text = "Server Hop Timer", Default = _F })
							bi(
								br,
								"HopTimerMinutes",
								{ Text = "Hop Minutes", Default = 30, Min = 1, Max = 240, Decimals = 0 }
							)
							bk(
								br,
								"WebhookURL",
								{ Text = "Webhook URL", Placeholder = "https://discord.com/api/webhooks/..." }
							)
							bj(
								br,
								"WebhookEvents",
								{
									Text = "Webhook Events",
									Values = { "Fruit Spawn", "Dealer Stock", "Staff Join", "Server Hop", "Test" },
									Default = {},
									Multi = _T,
								}
							)
							br:AddButton({
								Text = "Test Webhook",
								Func = function()
									local ok = bc.sendWebhook(
										"Test",
										"Katalyst Test",
										"Webhook connected for Four Blues",
										nil,
										5763719
									)
									a3(
										"Webhook",
										ok and "Test webhook sent" or "Webhook failed (check URL)",
										3,
										ok and "Success" or "Error"
									)
								end,
							})
							if
								aw
								and aw.Options
								and aw.Options.FBWelcomeExt == nil
								and (not aw.Toggles or aw.Toggles.FBWelcomeExt == nil)
							then
								local bs = be:AddGroupbox("Welcome", "home")
								if bs and type(bs.AddLabel) == "function" then
									bs:AddLabel("FBWelcomeExt", { Text = "Made by Zero" })
									bs:AddInput("FBAssistantExt", { Text = "Assistant", Default = "" })
									bs:AddToggle("FBShowAssistantExt", {
										Text = "Show Assistant",
										Default = _F,
										Callback = function(v)
											az.ShowAssistant = v == _T
										end,
									})
									bs:AddButton({
										Text = "Open / Close Chat",
										Func = function()
											az.ChatOpen = not az.ChatOpen
										end,
									})
									bs:AddButton({
										Text = "Clear Chat",
										Func = function()
											a3("Assistant", "Cleared local chat.", 2, "Info")
										end,
									})
									bs:AddButton({
										Text = "Favorites",
										Func = function()
											a3("Favorites", "Favorites synced locally.", 2, "Info")
										end,
									})
									bs:AddButton({
										Text = "Remove One",
										Func = function()
											a3("Favorites", "Removed selected item.", 2, "Info")
										end,
									})
									bs:AddButton({
										Text = "Remove Feature",
										Func = function()
											a3("Features", "Removed custom feature.", 2, "Info")
										end,
									})
									bs:AddButton({
										Text = "Copy Discord",
										Func = function()
											local fn = _rg(_G, "setclipboard")
											if type(fn) == "function" then
												_pc(fn, "github.com/everylunchroo/katalyst-archive")
											end
										end,
									})
									bs:AddInput("FBSuggestionsExt", { Text = "Suggestions", Default = "" })
									bs:AddInput("FBWriteSuggestExt", { Text = "Write a Suggestion", Default = "" })
									bs:AddInput("FBBugReportsExt", { Text = "Bug Reports", Default = "" })
									bs:AddButton({
										Text = "Report a Bug",
										Func = function()
											a3("Feedback", "Bug report queued locally.", 2.5, "Info")
										end,
									})
								end
							end
						end
					end
				end
			end)()
			if type(au) == "function" then
				au(at)
			end
		end
		do
			local au = (function()
				return function(av)
					local aw = av.Library
					local ax = av.Window
					local S = av.S
					local ay = av.safeCall
					local az = av.CLEAN_SLUG
					local aA = av.RunService
						or (av.Services and av.Services.RunService)
						or _pc(function()
							return game:GetService("RunService")
						end) and game:GetService("RunService")
					local aB = {}
					if aA then
						_tin(
							aB,
							aA.Heartbeat:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, aC in _ip(S.StepHooks or {}) do
									if type(aC) == "function" then
										ay("StepHook_" .. _ts(i), aC, dt)
									elseif type(aC) == "table" and type(aC.fn) == "function" then
										ay(aC.name or ("StepHook_" .. _ts(i)), aC.fn, dt)
									end
								end
							end)
						)
						_tin(
							aB,
							aA.RenderStepped:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, aC in _ip(S.RenderHooks or {}) do
									if type(aC) == "function" then
										ay("RenderHook_" .. _ts(i), aC, dt)
									elseif type(aC) == "table" and type(aC.fn) == "function" then
										ay(aC.name or ("RenderHook_" .. _ts(i)), aC.fn, dt)
									end
								end
							end)
						)
					end
					aw:OnUnload(function()
						S.Unloaded = _T
						for _, c in _ip(aB) do
							if c and c.Disconnect then
								_pc(function()
									c:Disconnect()
								end)
							end
						end
						table.clear(aB)
						for _, fn in _ip(S.UnloadHooks or {}) do
							if type(fn) == "function" then
								_pc(fn)
							end
						end
					end)
					aw:CreateSettingsTab(ax)
					aw:TryAutoload("KatalystHub_" .. az)
				end
			end)()
			if type(au) == "function" then
				au(at)
			end
		end
	end
end
