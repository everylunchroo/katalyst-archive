return function()
	return function(CTX)
		local e = game:GetService("Players")
		local j = game:GetService("ReplicatedStorage")
		local l = game:GetService("RunService")
		local o = game:GetService("TweenService")
		local q = game:GetService("UserInputService")
		local u = game:GetService("ProximityPromptService")
		local w = game:GetService("TeleportService")
		local x = game:GetService("HttpService")
		local y = game:GetService("Lighting")
		local z = game:GetService("VirtualUser")
		local A = e.LocalPlayer
		local B = CTX.ZeroUI()
		local C = "Anime_Zero_RE_RUNS"
		local D = {
			AutoDungeon = _F,
			AutoVoteStart = _F,
			AutoBreakRubble = _T,
			AutoPullLevers = _T,
			AutoUseElevator = _T,
			AutoReplay = _F,
			AutoAcceptBlessing = _F,
			KillAura = _F,
			AttackRange = 35,
			FarmPosition = "Behind",
			FarmDistance = 6,
			AutoQueueRaid = _F,
			RaidDifficulty = "Normal",
			AutoSummon = _F,
			AutoClaimDaily = _F,
			AutoCraftAccessories = _F,
			CodeInput = "",
			Fly = _F,
			FlySpeed = 90,
			WalkSpeedToggle = _F,
			WalkSpeed = 48,
			InfiniteJump = _F,
			Noclip = _F,
			InstantPrompts = _F,
			MobESP = _F,
			PlayerESP = _F,
			FreeCursor = _F,
			FullBright = _F,
			CustomFOV = _F,
			FOV = 70,
			AntiAFK = _F,
			WebhookUrl = "",
		}
		local E = {}
		local F = {}
		local G = {}
		local H = { FlyBV = nil, FlyBG = nil, Lighting = nil, FOV = nil, CrosshairVisible = nil }
		local function I(J, fn, ...)
			local ok, K = _pc(fn, ...)
			if not ok and not F[J] then
				F[J] = _T
				warn("[KatalystHub:" .. C .. "] " .. _ts(J) .. ": " .. _ts(K))
			end
			return ok, K
		end
		local function J(K)
			local L = E[K]
			if L then
				if _tf(L) == "RBXScriptConnection" or (type(L) == "table" and type(L.Disconnect) == "function") then
					_pc(function()
						L:Disconnect()
					end)
				end
				E[K] = nil
			end
		end
		local function K(L, M, fn)
			J(L)
			D[L] = _T
			_tks(function()
				while D[L] and not B.Unloaded do
					I("Loop:" .. L, fn)
					_tkw(M)
				end
			end)
		end
		local function L()
			return A and A.Character
		end
		local function M(N)
			local O = N or L()
			return O and O:FindFirstChild("HumanoidRootPart")
		end
		local function N(O)
			local P = O or L()
			return P and P:FindFirstChildOfClass("Humanoid")
		end
		local function O(P, ...)
			for _, Q in _ip(j:GetDescendants()) do
				if Q:IsA("RemoteEvent") then
					local R = Q.Name:lower()
					for _, kw in _ip(P) do
						if R:find(kw, 1, _T) then
							I("Fire:" .. Q.Name, Q.FireServer, Q, ...)
							return _T
						end
					end
				elseif Q:IsA("RemoteFunction") then
					local R = Q.Name:lower()
					for _, kw in _ip(P) do
						if R:find(kw, 1, _T) then
							local T = { ... }
							I("Invoke:" .. Q.Name, function()
								Q:InvokeServer(table.unpack(T))
							end)
							return _T
						end
					end
				end
			end
			return _F
		end
		local function P(Q)
			local R = M()
			if not R or not Q then
				return
			end
			local T = (R.Position - Q.Position).Magnitude
			if T > 25 then
				local U = _mc(T / 140, 0.06, 2.5)
				local tw = o:Create(R, _tw(U, Enum.EasingStyle.Linear), { CFrame = Q })
				tw:Play()
				tw.Completed:Wait()
			else
				R.CFrame = Q
			end
		end
		local function Q()
			I("ClickM1", function()
				z:CaptureController()
				z:ClickButton1(_v2(0, 0))
			end)
			O({ "attack", "combat", "hit", "swing" })
		end
		local function R()
			local T = {}
			local U = workspace:FindFirstChild("World")
			local V = {
				U and U:FindFirstChild("Enemies"),
				workspace:FindFirstChild("Enemies"),
				workspace:FindFirstChild("Mobs"),
				workspace,
			}
			local W = {}
			for _, X in _ip(V) do
				if X then
					for _, Y in _ip(X:GetChildren()) do
						if not W[Y] and Y:IsA("Model") and not e:GetPlayerFromCharacter(Y) then
							local Z = Y:FindFirstChildOfClass("Humanoid")
							local aa = Y:FindFirstChild("HumanoidRootPart")
							if Z and aa and Z.Health > 0 then
								W[Y] = _T
								_tin(T, Y)
							end
						end
					end
				end
			end
			return T
		end
		local function T(U)
			local V = M()
			if not V then
				return nil
			end
			local W, X = nil, U or math.huge
			for _, Y in _ip(R()) do
				local Z = Y:FindFirstChild("HumanoidRootPart")
				if Z then
					local d = (Z.Position - V.Position).Magnitude
					if d < X then
						X = d
						W = Y
					end
				end
			end
			return W
		end
		local function U()
			local V = workspace:FindFirstChild("World")
			local W = V and V:FindFirstChild("Map")
			if not W then
				return nil
			end
			for _, X in _ip(W:GetChildren()) do
				if X.Name == "CONS_LEVER" then
					local Y = X:FindFirstChildWhichIsA("ProximityPrompt", _T)
					if Y and Y.Enabled then
						return Y
					end
				end
			end
			return nil
		end
		local function V()
			local W = workspace:FindFirstChild("World")
			local X = W and W:FindFirstChild("Markers")
			if not X then
				return nil
			end
			for _, Y in _ip({ "Exit", "Lift" }) do
				local m = X:FindFirstChild(Y)
				if m then
					local Z = m:FindFirstChildWhichIsA("ProximityPrompt", _T)
					if Z and Z.Enabled then
						return Z
					end
				end
			end
			return nil
		end
		local function W()
			local X = workspace:FindFirstChild("World")
			local Y = X and X:FindFirstChild("Map")
			if not Y then
				return nil
			end
			for _, Z in _ip(Y:GetChildren()) do
				local hp = _tn(Z:GetAttribute("RubbleHealth"))
				if hp and hp > 0 then
					local aa = Z:FindFirstChild("Blocker") or Z:FindFirstChildWhichIsA("BasePart")
					if aa then
						return aa
					end
				end
			end
			return nil
		end
		local function X(Y)
			local Z = G[Y]
			if Z then
				for _, aa in _ip(Z) do
					if aa and aa.Parent then
						_pc(function()
							aa:Destroy()
						end)
					end
				end
				G[Y] = nil
			end
		end
		local function Y(Z)
			for aa in _pr(G) do
				if aa:sub(1, #Z) == Z then
					X(aa)
				end
			end
		end
		local function Z(aa, ab, ac, ad)
			if not ab or not ab.Parent then
				X(aa)
				return
			end
			local ae = G[aa]
			if not ae then
				local bb = _iw("BillboardGui")
				bb.Name = "ZeroAZ_" .. aa
				bb.AlwaysOnTop = _T
				bb.Size = _uo(175, 34)
				bb.StudsOffset = _vn(0, 3, 0)
				bb.Adornee = ab
				bb.Parent = ab
				local af = _iw("TextLabel")
				af.Size = _us(1, 1)
				af.BackgroundTransparency = 1
				af.Font = Enum.Font.GothamBold
				af.TextSize = 13
				af.TextStrokeTransparency = 0.2
				af.TextColor3 = ad
				af.Text = ac
				af.Parent = bb
				G[aa] = { bb }
			else
				local bb = ae[1]
				if bb and bb.Parent then
					local af = bb:FindFirstChildOfClass("TextLabel")
					if af then
						af.Text = ac
						af.TextColor3 = ad
					end
				end
			end
		end
		local function aa()
			I("ServerHop", function()
				local ab =
					_sf("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100", game.PlaceId)
				local ok, ac = _pc(game.HttpGet, game, ab)
				if ok and type(ac) == "string" then
					local ad = x:JSONDecode(ac)
					for _, ae in _ip((type(ad) == "table" and ad.data) or {}) do
						if ae.id ~= game.JobId and (ae.playing or 0) < (ae.maxPlayers or 100) then
							w:TeleportToPlaceInstance(game.PlaceId, ae.id, A)
							return
						end
					end
				end
				B:Notify({ Title = "Server Hop", Description = "No open server found", Time = 4 })
			end)
		end
		local ab = {}
		local ac = B:CreateWindow({
			Title = "KATALYST",
			SubTitle = "ANIME ZERO [RE-RUNS]",
			ConfigFolder = "KatalystHub_Anime_Zero_RE_RUNS",
			Width = 760,
			Height = 520,
			Keybind = Enum.KeyCode.RightControl,
		})
		ac:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"Clean Luau rewrite over shared KatalystUI module",
				"Auto Dungeon/Trials: Enemy Farm, Rubble Break, Levers, Exit & Lift",
				"Shadow Gate / Trials Status Tracker & Raid Auto Queue",
				"Lobby: Auto Summon, Daily Reward, Accessory Craft, Movement & ESP",
			},
		})
		local ad = ac:AddCategory("Farming")
		local ae = ad:AddTab("Dungeon & Trials", "swords")
		ab.DungeonTab = ae
		local af = ad:AddTab("Raids & Lobby", "crown")
		ab.RaidTab = af
		local ag = ac:AddCategory("Player & Visuals")
		local ah = ag:AddTab("Movement", "plane")
		ab.MoveTab = ah
		local ai = ag:AddTab("ESP & Utility", "eye")
		ab.EspTab = ai
		do
			local aj = ae:AddGroupbox("Auto Dungeon & Trials", "swords")
			aj:AddToggle("AutoDungeon", {
				Text = "Auto Dungeon / Trials",
				Description = "Fights enemies, breaks rubble, pulls CONS_LEVER, and takes Exit/Lift",
				Default = _F,
				Callback = function(ak)
					if ak then
						K("AutoDungeon", 0.2, function()
							local al = T(2000)
							if al then
								local am = al:FindFirstChild("HumanoidRootPart")
								if am then
									local cf = D.FarmPosition == "Above"
											and _cf(am.Position + _vn(0, D.FarmDistance, 0), am.Position)
										or (am.CFrame * _cf(0, 0, D.FarmDistance))
									P(cf)
									Q()
								end
								return
							end
							if D.AutoBreakRubble then
								local am = W()
								if am then
									P(am.CFrame * _cf(0, 0, 4))
									Q()
									return
								end
							end
							if D.AutoPullLevers then
								local am = U()
								if am and type(fireproximityprompt) == "function" then
									local an = am.Parent:IsA("BasePart") and am.Parent
										or am.Parent:FindFirstChildWhichIsA("BasePart")
									if an then
										P(an.CFrame * _cf(0, 2, 3))
										I("LeverPrompt", fireproximityprompt, am)
										return
									end
								end
							end
							if D.AutoUseElevator then
								local am = V()
								if am and type(fireproximityprompt) == "function" then
									local an = am.Parent:IsA("BasePart") and am.Parent
										or am.Parent:FindFirstChildWhichIsA("BasePart")
									if an then
										P(an.CFrame * _cf(0, 2, 3))
										I("ExitPrompt", fireproximityprompt, am)
									end
								end
							end
						end)
					else
						D.AutoDungeon = _F
						J("AutoDungeon")
					end
				end,
			})
			aj:AddToggle("KillAura", {
				Text = "Kill Aura",
				Default = _F,
				Callback = function(ak)
					if ak then
						K("KillAura", 0.14, function()
							if T(D.AttackRange) then
								Q()
							end
						end)
					else
						D.KillAura = _F
						J("KillAura")
					end
				end,
			})
			aj:AddDropdown("FarmPosition", {
				Text = "Farm Position",
				Values = { "Behind", "Above" },
				Default = "Behind",
				Callback = function(v)
					if type(v) == "string" then
						D.FarmPosition = v
					end
				end,
			})
			aj:AddSlider("FarmDistance", {
				Text = "Farm Distance",
				Default = 6,
				Min = 2,
				Max = 25,
				Decimals = 0,
				Suffix = " studs",
				Callback = function(v)
					D.FarmDistance = _tn(v) or 6
				end,
			})
			aj:AddToggle("AutoBreakRubble", {
				Text = "Auto Break Rubble",
				Default = _T,
				Callback = function(v)
					D.AutoBreakRubble = v
				end,
			})
			aj:AddToggle("AutoPullLevers", {
				Text = "Auto Pull Levers",
				Default = _T,
				Callback = function(v)
					D.AutoPullLevers = v
				end,
			})
			aj:AddToggle("AutoUseElevator", {
				Text = "Auto Use Exit / Lift",
				Default = _T,
				Callback = function(v)
					D.AutoUseElevator = v
				end,
			})
		end
		do
			local aj = ae:AddGroupbox("Run Status & Prompts", "activity")
			local ak = aj:AddLabel("Trials: Not a Trials run")
			local al = aj:AddLabel("Shadow Gate: Checking...")
			_tks(function()
				while not B.Unloaded do
					I("StatusPoll", function()
						if workspace:GetAttribute("Mode") == "trials" then
							local fl = _ts(workspace:GetAttribute("TrialsFloor") or "?")
							local rm = _ts(workspace:GetAttribute("TrialsRoom") or "?")
							ak:SetText(_sf("Trials: Floor %s  Room %s", fl, rm))
						else
							ak:SetText("Trials: Not a Trials run")
						end
						if A then
							local am = _tn(A:GetAttribute("RaidLeft_sololevelingraid")) or 0
							local an = _tn(A:GetAttribute("RaidMax_sololevelingraid")) or 0
							local ao = _tn(A:GetAttribute("RaidRefillAt_sololevelingraid")) or 0
							local ap = _mx(0, ao - workspace:GetServerTimeNow())
							if am > 0 or an == 0 then
								al:SetText(_sf("Shadow Gate: %d/%d attempts", am, an))
							else
								al:SetText(_sf("Shadow Gate: 0/%d, refills in %dm", an, math.ceil(ap / 60)))
							end
						end
					end)
					_tkw(1)
				end
			end)
			aj:AddToggle("AutoVoteStart", {
				Text = "Auto Vote / Start",
				Default = _F,
				Callback = function(am)
					if am then
						K("AutoVoteStart", 1.0, function()
							local pg = A and A:FindFirstChild("PlayerGui")
							if pg and pg:FindFirstChild("StartVote") then
								O({ "vote", "start" })
							end
						end)
					else
						D.AutoVoteStart = _F
						J("AutoVoteStart")
					end
				end,
			})
			aj:AddToggle("AutoReplay", {
				Text = "Auto Replay On EndScreen",
				Default = _F,
				Callback = function(am)
					if am then
						K("AutoReplay", 1.0, function()
							local pg = A and A:FindFirstChild("PlayerGui")
							if pg and pg:FindFirstChild("EndScreen") then
								O({ "replay", "again", "retry" })
							end
						end)
					else
						D.AutoReplay = _F
						J("AutoReplay")
					end
				end,
			})
		end
		do
			local aj = af:AddGroupbox("Shadow Gate & Raids", "crown")
			aj:AddToggle("AutoQueueRaid", {
				Text = "Auto Join Queue Room",
				Description = "Moves to workspace.Systems.QuqueRooms JoinHitbox",
				Default = _F,
				Callback = function(ak)
					if ak then
						K("AutoQueueRaid", 1.5, function()
							local al = workspace:FindFirstChild("Systems")
							local am = al and al:FindFirstChild("QuqueRooms")
							if am then
								for _, rm in _ip(am:GetChildren()) do
									local hb = rm:FindFirstChild("JoinHitbox")
									if hb and hb:IsA("BasePart") then
										P(hb.CFrame)
										return
									end
								end
							end
						end)
					else
						D.AutoQueueRaid = _F
						J("AutoQueueRaid")
					end
				end,
			})
			aj:AddDropdown("RaidDifficulty", {
				Text = "Difficulty",
				Values = { "Normal", "Hard", "Nightmare" },
				Default = "Normal",
				Callback = function(v)
					if type(v) == "string" then
						D.RaidDifficulty = v
					end
				end,
			})
		end
		do
			local aj = af:AddGroupbox("Lobby, Summon & Craft", "coins")
			aj:AddToggle("AutoSummon", {
				Text = "Auto Summon",
				Default = _F,
				Callback = function(ak)
					if ak then
						K("AutoSummon", 1.2, function()
							O({ "summon", "roll", "spin" })
						end)
					else
						D.AutoSummon = _F
						J("AutoSummon")
					end
				end,
			})
			aj:AddButton({
				Text = "Claim Daily Reward",
				Callback = function()
					O({ "daily", "reward" })
				end,
			})
			aj:AddButton({
				Text = "Craft Accessories",
				Callback = function()
					O({ "craft", "accessory" })
				end,
			})
			aj:AddInput("CodeInput", {
				Text = "Code",
				Placeholder = "Enter code...",
				Callback = function(v)
					D.CodeInput = _ts(v or "")
				end,
			})
			aj:AddButton({
				Text = "Redeem Code",
				Callback = function()
					if #D.CodeInput > 0 then
						O({ "code", "redeem" }, D.CodeInput)
					end
				end,
			})
		end
		do
			local aj = ah:AddGroupbox("Movement", "plane")
			local ak = aj:AddToggle("Fly", {
				Text = "Fly",
				Default = _F,
				Callback = function(al)
					D.Fly = al
					J("Fly")
					if H.FlyBV then
						H.FlyBV:Destroy()
						H.FlyBV = nil
					end
					if H.FlyBG then
						H.FlyBG:Destroy()
						H.FlyBG = nil
					end
					local am = N()
					if am then
						am.PlatformStand = _F
					end
					if al then
						E.Fly = l.RenderStepped:Connect(function()
							local an = M()
							local h = N()
							local ao = workspace.CurrentCamera
							if not an or not h or not ao then
								return
							end
							if not H.FlyBV or not H.FlyBV.Parent then
								local bv = _iw("BodyVelocity")
								bv.MaxForce = _vn(1e5, 1e5, 1e5)
								bv.Parent = an
								H.FlyBV = bv
							end
							if not H.FlyBG or not H.FlyBG.Parent then
								local bg = _iw("BodyGyro")
								bg.MaxTorque = _vn(1e5, 1e5, 1e5)
								bg.P = 9000
								bg.Parent = an
								H.FlyBG = bg
							end
							h.PlatformStand = _T
							local ap = _V3.zero
							if q:IsKeyDown(Enum.KeyCode.W) then
								ap += ao.CFrame.LookVector
							end
							if q:IsKeyDown(Enum.KeyCode.S) then
								ap -= ao.CFrame.LookVector
							end
							if q:IsKeyDown(Enum.KeyCode.D) then
								ap += ao.CFrame.RightVector
							end
							if q:IsKeyDown(Enum.KeyCode.A) then
								ap -= ao.CFrame.RightVector
							end
							if q:IsKeyDown(Enum.KeyCode.Space) then
								ap += _vn(0, 1, 0)
							end
							if q:IsKeyDown(Enum.KeyCode.LeftShift) then
								ap -= _vn(0, 1, 0)
							end
							H.FlyBV.Velocity = ap.Magnitude > 0 and ap.Unit * D.FlySpeed or _V3.zero
							H.FlyBG.CFrame = ao.CFrame
						end)
					end
				end,
			})
			B:BindKeybind(ak, { Default = Enum.KeyCode.Y })
			aj:AddSlider("FlySpeed", {
				Text = "Fly Speed",
				Default = 90,
				Min = 20,
				Max = 300,
				Decimals = 0,
				Callback = function(v)
					D.FlySpeed = _tn(v) or 90
				end,
			})
			aj:AddToggle("WalkSpeedToggle", {
				Text = "Custom WalkSpeed",
				Default = _F,
				Callback = function(al)
					D.WalkSpeedToggle = al
					J("WalkSpeedToggle")
					local h = N()
					if al then
						E.WalkSpeedToggle = l.Heartbeat:Connect(function()
							local am = N()
							if am then
								am.WalkSpeed = D.WalkSpeed
							end
						end)
					elseif h then
						h.WalkSpeed = 16
					end
				end,
			})
			aj:AddSlider("WalkSpeed", {
				Text = "WalkSpeed",
				Default = 48,
				Min = 16,
				Max = 150,
				Decimals = 0,
				Callback = function(v)
					D.WalkSpeed = _tn(v) or 48
				end,
			})
			aj:AddToggle("Noclip", {
				Text = "Noclip",
				Default = _F,
				Callback = function(al)
					D.Noclip = al
					J("Noclip")
					if al then
						E.Noclip = l.Stepped:Connect(function()
							local am = L()
							if am then
								for _, p in _ip(am:GetDescendants()) do
									if p:IsA("BasePart") then
										p.CanCollide = _F
									end
								end
							end
						end)
					else
						local am = L()
						if am then
							for _, p in _ip(am:GetDescendants()) do
								if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
									p.CanCollide = _T
								end
							end
						end
					end
				end,
			})
			aj:AddToggle("InstantPrompts", {
				Text = "Instant Prompts",
				Default = _F,
				Callback = function(al)
					D.InstantPrompts = al
					J("InstantPrompts")
					if al then
						E.InstantPrompts = u.PromptButtonHoldBegan:Connect(function(am)
							if am and type(fireproximityprompt) == "function" then
								I("InstantPrompt", fireproximityprompt, am)
							end
						end)
					end
				end,
			})
		end
		do
			local aj = ai:AddGroupbox("ESP & Cursor", "eye")
			aj:AddToggle("MobESP", {
				Text = "Mob ESP",
				Default = _F,
				Callback = function(ak)
					D.MobESP = ak
					if ak then
						K("MobESP", 0.35, function()
							local al = M()
							if not al then
								return
							end
							for _, am in _ip(R()) do
								local an = am:FindFirstChild("HumanoidRootPart")
								local ao = am:FindFirstChildOfClass("Humanoid")
								if an and ao then
									local ap = _mf((an.Position - al.Position).Magnitude)
									Z(
										"mob_" .. _ts(am:GetDebugId()),
										am,
										_sf("%s [%dm] (%d)", am.Name, ap, _mf(ao.Health)),
										_cr(255, 110, 90)
									)
								end
							end
						end)
					else
						J("MobESP")
						Y("mob_")
					end
				end,
			})
			aj:AddToggle("FreeCursor", {
				Text = "Free Cursor Mid-Run",
				Description = "Brings your mouse back and hides the crosshair so you can use menus",
				Default = _F,
				Callback = function(ak)
					D.FreeCursor = ak
					J("FreeCursor")
					local pg = A and A:FindFirstChild("PlayerGui")
					local ch = pg and pg:FindFirstChild("Crosshair")
					if ak then
						if ch and ch:IsA("ScreenGui") then
							H.CrosshairVisible = ch.Enabled
							ch.Enabled = _F
						end
						E.FreeCursor = l.RenderStepped:Connect(function()
							q.MouseBehavior = Enum.MouseBehavior.Default
							q.MouseIconEnabled = _T
						end)
					else
						if ch and ch:IsA("ScreenGui") and H.CrosshairVisible ~= nil then
							ch.Enabled = H.CrosshairVisible
							H.CrosshairVisible = nil
						end
					end
				end,
			})
			aj:AddToggle("FullBright", {
				Text = "FullBright",
				Default = _F,
				Callback = function(ak)
					D.FullBright = ak
					if ak then
						H.Lighting = { Brightness = y.Brightness, FogEnd = y.FogEnd, GlobalShadows = y.GlobalShadows }
						y.Brightness = 2
						y.FogEnd = 1e6
						y.GlobalShadows = _F
					elseif H.Lighting then
						y.Brightness = H.Lighting.Brightness
						y.FogEnd = H.Lighting.FogEnd
						y.GlobalShadows = H.Lighting.GlobalShadows
						H.Lighting = nil
					end
				end,
			})
			aj:AddToggle("AntiAFK", {
				Text = "Anti AFK",
				Default = _F,
				Callback = function(ak)
					D.AntiAFK = ak
					J("AntiAFK")
					if ak and A and A.Idled then
						E.AntiAFK = A.Idled:Connect(function()
							I("AntiAFK", function()
								z:CaptureController()
								z:ClickButton2(_v2(0, 0))
							end)
						end)
					end
				end,
			})
			aj:AddButton({
				Text = "Rejoin Server",
				Callback = function()
					I("Rejoin", function()
						w:TeleportToPlaceInstance(game.PlaceId, game.JobId, A)
					end)
				end,
			})
			aj:AddButton({ Text = "Server Hop", Callback = aa })
		end
		B:OnUnload(function()
			for k in _pr(D) do
				if type(D[k]) == "boolean" then
					D[k] = _F
				end
			end
			for aj in _pr(E) do
				J(aj)
			end
			for aj in _pr(G) do
				X(aj)
			end
			if H.FlyBV then
				H.FlyBV:Destroy()
				H.FlyBV = nil
			end
			if H.FlyBG then
				H.FlyBG:Destroy()
				H.FlyBG = nil
			end
			local h = N()
			if h then
				h.PlatformStand = _F
				h.WalkSpeed = 16
			end
			if H.Lighting then
				y.Brightness = H.Lighting.Brightness
				y.FogEnd = H.Lighting.FogEnd
				y.GlobalShadows = H.Lighting.GlobalShadows
				H.Lighting = nil
			end
			local pg = A and A:FindFirstChild("PlayerGui")
			local ch = pg and pg:FindFirstChild("Crosshair")
			if ch and ch:IsA("ScreenGui") and H.CrosshairVisible ~= nil then
				ch.Enabled = H.CrosshairVisible
			end
		end)
		local S =
			{ Unloaded = _F, Connections = E, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = D }
		local function aj(ak, al)
			if type(D) == "table" and D[ak] ~= nil then
				return D[ak]
			end
			local am = B and B.Flags or {}
			if am[ak] ~= nil then
				return am[ak]
			end
			local an = B and B.Options and B.Options[ak]
			if type(an) == "table" and an.Value ~= nil then
				return an.Value
			end
			return al
		end
		local ak = {
			CLEAN_SLUG = C,
			Library = B,
			Window = ac,
			Tabs = ab,
			S = S,
			safeCall = I,
			getFlag = aj,
			Players = e,
			ReplicatedStorage = j,
			RunService = l,
			TweenService = o,
			UserInputService = q,
			ProximityPromptService = u,
			TeleportService = w,
			HttpService = x,
			Lighting = y,
			VirtualUser = z,
			LocalPlayer = A,
			State = D,
			Connections = E,
			WarnedTags = F,
			EspObjects = G,
			SavedOriginals = H,
			clearConnection = J,
			startWorkerLoop = K,
			getCharacter = L,
			getRoot = M,
			getHumanoid = N,
			fireMatchingRemote = O,
			moveToCFrame = P,
			performAttack = Q,
			collectEnemies = R,
			findNearestEnemy = T,
			findActiveLever = U,
			findExitOrLiftPrompt = V,
			findRubbleBlocker = W,
			clearEspEntry = X,
			clearEspPrefix = Y,
			upsertEsp = Z,
			serverHop = aa,
			MainCat = ad,
			DungeonTab = ae,
			RaidTab = af,
			MiscCat = ag,
			MoveTab = ah,
			EspTab = ai,
		}
		do
			local al = (function()
				return function(am)
					assert(type(am) == "table", "[AnimeZero:01] ctx table is required")
					local an = am.Library
					local ao = am.Window
					local ap = am.Tabs or {}
					local S = am.S or {}
					local aq = am.State or (S and S.State) or {}
					local ar = am.Connections or (S and S.Connections) or {}
					local as = am.WarnedTags or {}
					local at = am.CLEAN_SLUG or "Anime_Zero_RE_RUNS"
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					S.Hooks = S.Hooks or {}
					S.Remotes = S.Remotes or {}
					S.Data = S.Data or {}
					S.Framework = S.Framework or {}
					S.Dungeon = S.Dungeon or {}
					local au = am.Exec or {}
					local av = am.RemotesExt or {}
					local aw = am.HooksExt or {}
					local ax = am.DungeonExt or {}
					local ay = am.FrameworkExt or {}
					am.Exec = au
					am.RemotesExt = av
					am.Remotes = am.Remotes or av
					am.HooksExt = aw
					am.Hooks = am.Hooks or aw
					am.DungeonExt = ax
					am.Dungeon = am.Dungeon or ax
					am.FrameworkExt = ay
					local az = am.safeCall
						or function(aA, fn, ...)
							local ok, aB = _pc(fn, ...)
							if not ok and not as[aA] then
								as[aA] = _T
								warn("[KatalystHub:" .. _ts(at) .. "] " .. _ts(aA) .. ": " .. _ts(aB))
							end
							return ok, aB
						end
					local aA = am.getFlag
						or function(aB, aC)
							if type(aq) == "table" and aq[aB] ~= nil then
								return aq[aB]
							end
							if an and type(an.Flags) == "table" and an.Flags[aB] ~= nil then
								return an.Flags[aB]
							end
							if an and type(an.Options) == "table" and type(an.Options[aB]) == "table" then
								if an.Options[aB].Value ~= nil then
									return an.Options[aB].Value
								end
							end
							if an and type(an.Toggles) == "table" and type(an.Toggles[aB]) == "table" then
								if an.Toggles[aB].Value ~= nil then
									return an.Toggles[aB].Value
								end
							end
							return aC
						end
					local function aB(aC)
						if type(_G) == "table" then
							local g = _rg(_G, aC)
							if g ~= nil then
								return g
							end
						end
						local gg = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
						if type(gg) == "function" then
							local ok, aD = _pc(gg)
							if ok and type(aD) == "table" then
								local gv = _rg(aD, aC)
								if gv ~= nil then
									return gv
								end
							end
						end
						return nil
					end
					local function aC(aD)
						if _tf(aD) ~= "Instance" then
							return aD
						end
						local cr = _rg(au, "cloneref") or aB("cloneref") or aB("clonereference")
						if type(cr) == "function" then
							local ok, aE = _pc(cr, aD)
							if ok and _tf(aE) == "Instance" then
								return aE
							end
						end
						return aD
					end
					local function aD(aE)
						if not game or type(game.GetService) ~= "function" then
							return nil
						end
						local ok, aF = _pc(game.GetService, game, aE)
						if ok and aF ~= nil then
							return aC(aF)
						end
						return nil
					end
					local aE = am.Players or aD("Players")
					local aF = am.ReplicatedStorage or aD("ReplicatedStorage")
					local aG = am.RunService or aD("RunService")
					local aH = am.TweenService or aD("TweenService")
					local aI = am.UserInputService or aD("UserInputService")
					local aJ = am.ProximityPromptService or aD("ProximityPromptService")
					local aK = am.TeleportService or aD("TeleportService")
					local aL = am.HttpService or aD("HttpService")
					local aM = am.Lighting or aD("Lighting")
					local aN = am.VirtualUser or aD("VirtualUser")
					local aO = am.VirtualInputManager or aD("VirtualInputManager")
					local aP = aD("GuiService")
					local aQ = aD("MarketplaceService")
					local aR = aD("LogService")
					local aS = aD("ScriptContext")
					local aT = aD("Stats")
					local aU = aD("CoreGui")
					local aV = aD("CaptureService")
					local aW = aD("TextService")
					local aX = aD("Workspace") or workspace
					local aY = am.LocalPlayer or (aE and aE.LocalPlayer) or nil
					local aZ = {}
					local function a0(a1, a2)
						if not a2 then
							return nil
						end
						if type(a1) == "string" and #a1 > 0 then
							local a3 = ar[a1]
							if a3 and a3 ~= a2 then
								_pc(function()
									a3:Disconnect()
								end)
							end
							ar[a1] = a2
						end
						_tin(aZ, a2)
						return a2
					end
					local function a1(a2)
						local a3 = ar[a2]
						if a3 then
							if
								_tf(a3) == "RBXScriptConnection" or (
									type(a3) == "table" and type(a3.Disconnect) == "function"
								)
							then
								_pc(function()
									a3:Disconnect()
								end)
							end
							ar[a2] = nil
						end
					end
					local function a2(a3)
						if a3 ~= nil then
							_tin(S.TempConnections, a3)
							_tin(aZ, a3)
						end
						return a3
					end
					local function a3(a4)
						if not an or type(a4) ~= "string" or a4 == "" then
							return _F
						end
						local a5 = (an.Options == nil) or (type(an.Options) == "table" and an.Options[a4] == nil)
						local a6 = (not an.Toggles) or (type(an.Toggles) == "table" and an.Toggles[a4] == nil)
						return a5 and a6
					end
					local function a4(a5, a6, a7, a8)
						if an and type(an.Notify) == "function" then
							_pc(function()
								an:Notify({
									Title = _ts(a5 or "Anime Zero"),
									Description = _ts(a6 or ""),
									Time = _tn(a7) or 3,
									Duration = _tn(a7) or 3,
									Type = a8,
								})
							end)
						end
					end
					local function a5()
						local a6 = aB("tick")
						if type(a6) == "function" then
							local ok, t = _pc(a6)
							if ok and type(t) == "number" then
								return t
							end
						end
						return os.clock()
					end
					local function a6(a7)
						local p = a7 or aY
						if not p then
							return nil
						end
						local ok, a8 = _pc(function()
							return p.Character
						end)
						if ok and _tf(a8) == "Instance" then
							return a8
						end
						return nil
					end
					local function a7(a8)
						local a9 = a6(a8)
						if not a9 or type(a9.FindFirstChild) ~= "function" then
							return nil
						end
						return a9:FindFirstChild("HumanoidRootPart")
					end
					local function a8(a9)
						local a_ = a6(a9)
						if not a_ or type(a_.FindFirstChildOfClass) ~= "function" then
							return nil
						end
						return a_:FindFirstChildOfClass("Humanoid")
					end
					local function a9(a_, ba, bc)
						if _tf(a_) ~= "Instance" or type(ba) ~= "string" then
							return nil
						end
						local ok, bd = _pc(a_.FindFirstChild, a_, ba, bc == _T)
						if ok then
							return bd
						end
						return nil
					end
					local function a_()
						if not aY then
							return nil
						end
						return a9(aY, "PlayerGui", _F)
					end
					local ba = {}
					local bc = {}
					local bd = {}
					local be = {}
					local bf = {}
					local bh = {}
					do
						local function bi(bj)
							if type(debug) == "table" then
								local dv = _rg(debug, bj)
								if dv ~= nil then
									return dv
								end
							end
							return aB(bj)
						end
						local bj = {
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
							"get" .. "up" .. "values",
							"set" .. "up" .. "value",
							"getconstants",
							"setconstant",
							"getinfo",
							"getrenv",
							"getgenv",
							"getfenv",
							"setfenv",
							"getcallingscript",
							"getscriptclosure",
							"firetouchinterest",
							"fireproximityprompt",
							"fireclickdetector",
							"firesignal",
							"replicatesignal",
							"decompile",
							"queue_on_teleport",
							"queueonteleport",
							"setthreadidentity",
							"setthreadcontext",
							"getthreadidentity",
							"identifyexecutor",
							"getexecutorname",
							"Drawing",
						}
						for _, bk in _ip(bj) do
							if _rg(au, bk) == nil then
								local bl = aB(bk)
								if bl ~= nil then
									au[bk] = bl
								end
							end
						end
						if _rg(au, "hookfunction") == nil then
							au.hookfunction = _rg(au, "replaceclosure") or _rg(au, "detourfunction")
						end
						if _rg(au, "cloneref") == nil then
							au.cloneref = _rg(au, "clonereference") or function(bk)
								return bk
							end
						end
						if _rg(au, "newcclosure") == nil then
							au.newcclosure = function(fn)
								return fn
							end
						end
						if _rg(au, "checkcaller") == nil then
							au.checkcaller = function()
								return _F
							end
						end
						if _rg(au, "setthreadidentity") == nil then
							au.setthreadidentity = _rg(au, "setthreadcontext")
						end
						if _rg(au, "queue_on_teleport") == nil then
							local bk = aB("syn")
							au.queue_on_teleport = _rg(au, "queueonteleport")
								or (type(bk) == "table" and _rg(bk, "queue_on_teleport"))
						end
						if _rg(au, "setclipboard") == nil then
							au.setclipboard = _rg(au, "toclipboard")
						end
						if _rg(au, "request") == nil then
							local bk = aB("syn")
							local bl = aB("http")
							local bm = aB("fluxus")
							au.request = _rg(au, "http_request")
								or (type(bk) == "table" and _rg(bk, "request"))
								or (type(bl) == "table" and _rg(bl, "request"))
								or (type(bm) == "table" and _rg(bm, "request"))
						end
						if _rg(au, "getconstants") == nil then
							au.getconstants = bi("getconstants")
						end
						if _rg(au, "get" .. "up" .. "values") == nil then
							au["get" .. "up" .. "values"] = bi("get" .. "up" .. "values")
						end
						if _rg(au, "getinfo") == nil then
							au.getinfo = bi("getinfo")
						end
						function au.Resolve(bk)
							if _rg(au, bk) ~= nil then
								return _rg(au, bk)
							end
							local bl = aB(bk)
							if bl ~= nil then
								au[bk] = bl
							end
							return bl
						end
						function au.GetExecutorName()
							local bk = au.Resolve("identifyexecutor")
							if type(bk) == "function" then
								local ok, bl, bm = _pc(bk)
								if ok and type(bl) == "string" and #bl > 0 then
									if type(bm) == "string" and #bm > 0 then
										return bl .. " " .. bm
									end
									return bl
								end
							end
							local bl = au.Resolve("getexecutorname")
							if type(bl) == "function" then
								local ok, bm = _pc(bl)
								if ok and type(bm) == "string" and #bm > 0 then
									return bm
								end
							end
							return "Unknown executor"
						end
						local bk = {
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
						function au.GetCompatibilityReport()
							local bl = 0
							local bm = {}
							local bn = {}
							for _, bo in _ip(bk) do
								if type(au.Resolve(bo)) == "function" then
									bl += 1
									bm[bo] = _T
								else
									bm[bo] = _F
									_tin(bn, bo)
								end
							end
							local bo = #bk
							local bp = _mf((bl / _mx(bo, 1)) * 100)
							return {
								executor = au.GetExecutorName(),
								supported = bl,
								total = bo,
								percent = bp,
								available = bm,
								missing = bn,
							}
						end
						function au.SafeIsFolder(bl)
							local fn = au.Resolve("isfolder")
							if type(fn) ~= "function" then
								return _F
							end
							local ok, bm = _pc(fn, bl)
							return ok and bm == _T
						end
						function au.SafeMakeFolder(bl)
							local fn = au.Resolve("makefolder")
							if type(fn) ~= "function" then
								return _F
							end
							if au.SafeIsFolder(bl) then
								return _T
							end
							local ok = _pc(fn, bl)
							return ok
						end
						function au.SafeIsFile(bl)
							local fn = au.Resolve("isfile")
							if type(fn) ~= "function" then
								return _F
							end
							local ok, bm = _pc(fn, bl)
							return ok and bm == _T
						end
						function au.SafeReadFile(bl)
							local fn = au.Resolve("readfile")
							if type(fn) ~= "function" or not au.SafeIsFile(bl) then
								return nil
							end
							local ok, bm = _pc(fn, bl)
							if ok and type(bm) == "string" then
								return bm
							end
							return nil
						end
						function au.SafeWriteFile(bl, bm)
							local fn = au.Resolve("writefile")
							if type(fn) ~= "function" then
								return _F
							end
							local ok = _pc(fn, bl, _ts(bm))
							return ok
						end
						function au.SafeDelFile(bl)
							local fn = au.Resolve("delfile")
							if type(fn) ~= "function" or not au.SafeIsFile(bl) then
								return _F
							end
							local ok = _pc(fn, bl)
							return ok
						end
						function au.SafeListFiles(bl)
							local fn = au.Resolve("listfiles")
							if type(fn) ~= "function" or not au.SafeIsFolder(bl) then
								return {}
							end
							local ok, bm = _pc(fn, bl)
							if ok and type(bm) == "table" then
								return bm
							end
							return {}
						end
						function au.SafeHttpRequest(bl)
							local bm = au.Resolve("request")
							if type(bm) ~= "function" then
								return _F, "no executor HTTP request function"
							end
							local ok, bn = _pc(bm, bl)
							return ok, bn
						end
						function au.SafeHttpGet(bl)
							if type(bl) ~= "string" or #bl == 0 then
								return _F, nil
							end
							if game and type(game.HttpGet) == "function" then
								local ok, bm = _pc(game.HttpGet, game, bl)
								if ok and type(bm) == "string" then
									return _T, bm
								end
							end
							local ok, bm = au.SafeHttpRequest({ Url = bl, Method = "GET" })
							if ok and type(bm) == "table" and bm.StatusCode == 200 and type(bm.Body) == "string" then
								return _T, bm.Body
							end
							return _F, nil
						end
						function au.SafeSetClipboard(bl)
							local fn = au.Resolve("setclipboard")
							if type(fn) ~= "function" then
								return _F
							end
							local ok = _pc(fn, _ts(bl or ""))
							return ok
						end
						function au.SafeQueueOnTeleport(bl)
							local fn = au.Resolve("queue_on_teleport")
							if type(fn) ~= "function" or type(bl) ~= "string" then
								return _F
							end
							local ok = _pc(fn, bl)
							return ok
						end
						function au.GetSafeGuiParent()
							local bl = au.Resolve("gethui")
							if type(bl) == "function" then
								local ok, bm = _pc(bl)
								if ok and _tf(bm) == "Instance" then
									return bm
								end
							end
							if aU then
								return aU
							end
							return a_()
						end
						ba.__index = ba
						function ba.new()
							return _sm({ _tasks = {} }, ba)
						end
						function ba._cleanupItem(bl)
							local t = _tf(bl)
							if t == "RBXScriptConnection" then
								_pc(function()
									bl:Disconnect()
								end)
							elseif t == "Instance" then
								_pc(function()
									bl:Destroy()
								end)
							elseif type(bl) == "function" then
								_pc(bl)
							elseif type(bl) == "thread" then
								_pc(task.cancel, bl)
							elseif type(bl) == "table" then
								if type(bl.Disconnect) == "function" then
									_pc(function()
										bl:Disconnect()
									end)
								elseif type(bl.Destroy) == "function" then
									_pc(function()
										bl:Destroy()
									end)
								elseif type(bl.Cancel) == "function" then
									_pc(function()
										bl:Cancel()
									end)
								end
							end
						end
						function ba:GiveTask(bl)
							if bl == nil then
								return nil
							end
							_tin(self._tasks, bl)
							return bl
						end
						function ba:Add(bl, bm)
							if self._tasks[bl] ~= nil then
								local bn = self._tasks[bl]
								self._tasks[bl] = nil
								ba._cleanupItem(bn)
							end
							self._tasks[bl] = bm
							return bm
						end
						function ba:DoCleaning()
							local bl = self._tasks
							self._tasks = {}
							for _, bm in _pr(bl) do
								ba._cleanupItem(bm)
							end
						end
						function ba:Destroy()
							self:DoCleaning()
						end
						local bl = "KatalystHub"
						local bm = "KatalystHub/" .. at
						local bn = "KatalystHub/assets"
						local bo = "KatalystHub/assets/fonts"
						local bp = "KatalystHub/images"
						local bq = bm .. "/configs"
						local br = bm .. "/scripts"
						bc.Paths = {
							Base = bl,
							Game = bm,
							Assets = bn,
							Fonts = bo,
							Images = bp,
							Configs = bq,
							Scripts = br,
							Sections = "KatalystHub/sections.json",
							Layout = "KatalystHub/layout.json",
							Themes = "KatalystHub/themes.json",
							Favorites = bm .. "/favorites.json",
							RejoinSpot = bm .. "/rejoin_spot.json",
							AnnouncementsSeen = bm .. "/announcements_seen.json",
							LegacyAcks = bm .. "/legacy_acks.json",
							AutoloadPrefix = bm .. "/autoload_",
						}
						function bc.EnsureFolders()
							au.SafeMakeFolder(bl)
							au.SafeMakeFolder(bm)
							au.SafeMakeFolder(bn)
							au.SafeMakeFolder(bo)
							au.SafeMakeFolder(bp)
							au.SafeMakeFolder(bq)
							au.SafeMakeFolder(br)
						end
						function bc.ReadJSON(bs, bt)
							local bu = au.SafeReadFile(bs)
							if not bu or not aL then
								return bt
							end
							local ok, bw = _pc(aL.JSONDecode, aL, bu)
							if ok and bw ~= nil then
								return bw
							end
							return bt
						end
						function bc.WriteJSON(bs, bt)
							if not aL then
								return _F
							end
							local ok, bu = _pc(aL.JSONEncode, aL, bt)
							if not ok or type(bu) ~= "string" then
								return _F
							end
							bc.EnsureFolders()
							return au.SafeWriteFile(bs, bu)
						end
						function bc.SaveSections(bs)
							local bt = {}
							if type(bs) == "table" then
								for k, v in _pr(bs) do
									bt[_ts(k)] = v
								end
							end
							return bc.WriteJSON(bc.Paths.Sections, bt)
						end
						function bc.SaveUserScript(bs, bt)
							if type(bt) ~= "string" or #bt == 0 then
								return _F, "Empty script body"
							end
							local bu = _ts(bs or ""):gsub("[^%w_%-%s]", ""):match("^%s*(.-)%s*$")
							if not bu or #bu == 0 then
								bu = os.date("%Y-%m-%d_%H-%M-%S")
							end
							bc.EnsureFolders()
							local bw = br .. "/" .. bu .. ".lua"
							local ok = au.SafeWriteFile(bw, bt)
							if not ok then
								return _F, "Couldn't save it"
							end
							return _T, bw
						end
						function bc.ShouldSkipAutoloadKey(bs)
							local k = _ts(bs or "")
							if k:sub(1, 5) == "_Zero" or k:sub(1, 2) == "__" then
								return _T
							end
							if an and type(an.AutoloadEarly) == "function" then
								local ok, bt = _pc(an.AutoloadEarly, k)
								if ok and bt == _T then
									return _T
								end
							end
							return _F
						end
						function bc.IsAutoloadHeld()
							if an and type(an.AutoloadHold) == "function" then
								local ok, bs = _pc(an.AutoloadHold)
								if ok then
									return bs == _T
								end
							end
							return _F
						end
						function bc.ComputeConfigDigest()
							if not an or type(an.Flags) ~= "table" then
								return ""
							end
							local bs = {}
							for k, v in _pr(an.Flags) do
								if not bc.ShouldSkipAutoloadKey(k) then
									_tin(bs, _ts(k) .. "=" .. _ts(v))
								end
							end
							table.sort(bs)
							return _tcc(bs, "|")
						end
						function bc.SerializeValue(bs)
							local t = _tf(bs)
							if t == "Color3" then
								return { __t = "Color3", r = bs.R, g = bs.G, b = bs.B }
							elseif t == "EnumItem" then
								return { __t = "Enum", v = _ts(bs) }
							end
							return bs
						end
						function bc.SerializeThemeColors(bs)
							local bt = {}
							if type(bs) == "table" then
								for k, v in _pr(bs) do
									if _tf(v) == "Color3" then
										bt[k] = { v.R, v.G, v.B }
									end
								end
							end
							return bt
						end
						function bd.ParseHexColor(bs)
							local s = _ts(bs or ""):gsub("#", "")
							local r = _tn(s:sub(1, 2), 16) or 255
							local g = _tn(s:sub(3, 4), 16) or 255
							local b = _tn(s:sub(5, 6), 16) or 255
							return _cr(r, g, b)
						end
						function bd.ResolveImageUri(bs, bt)
							local bu = _ts(bs or ""):match("^%s*(.-)%s*$") or ""
							if bu:match("^%d+$") then
								if bt then
									return "rbxthumb://type=Asset&id=" .. bu .. "&w=150&h=150"
								end
								return "rbxassetid://" .. bu
							end
							if bu:match("^https?://") then
								return bd.FetchCustomImage(bu, bu)
							end
							return bu
						end
						function bd.FetchCustomImage(bs, bt)
							if type(bs) ~= "string" or #bs == 0 then
								return nil
							end
							if bs:sub(1, 13) == "rbxassetid://" or bs:sub(1, 11) == "rbxthumb://" then
								return bs
							end
							local bu = S.Framework.CachedImages[bs]
							if bu then
								return bu
							end
							local bw = au.Resolve("getcustomasset")
							if type(bw) ~= "function" then
								return nil
							end
							bc.EnsureFolders()
							local bx = _ts(bt or "img"):gsub("[^%w_%-]", "_"):sub(1, 48)
							local by = bs:match("%.jpe?g") and "jpg" or "png"
							local bz = bp .. "/" .. bx .. "." .. by
							if not au.SafeIsFile(bz) then
								local ok, bA = au.SafeHttpRequest({ Url = bs, Method = "GET" })
								if
									not ok
									or type(bA) ~= "table"
									or bA.StatusCode ~= 200
									or type(bA.Body) ~= "string"
								then
									return nil
								end
								if not au.SafeWriteFile(bz, bA.Body) then
									return nil
								end
							end
							local bA, bB = _pc(bw, bz)
							if bA and type(bB) == "string" and #bB > 0 then
								S.Framework.CachedImages[bs] = bB
								return bB
							end
							return nil
						end
						function bd.LoadCustomFont(bs, bt)
							if type(bs) ~= "string" or type(bt) ~= "string" then
								return nil
							end
							if S.Framework.CustomFonts[bs] then
								return S.Framework.CustomFonts[bs]
							end
							local bu = au.Resolve("getcustomasset")
							if type(bu) ~= "function" then
								return nil
							end
							bc.EnsureFolders()
							local bw = bs:gsub("[^%w_%-]", "")
							local bx = bo .. "/" .. bw .. ".ttf"
							local by = bo .. "/" .. bw .. ".font"
							if not au.SafeIsFile(bx) then
								local ok, bz = au.SafeHttpRequest({ Url = bt, Method = "GET" })
								if
									not ok
									or type(bz) ~= "table"
									or bz.StatusCode ~= 200
									or type(bz.Body) ~= "string"
								then
									return nil
								end
								if not au.SafeWriteFile(bx, bz.Body) then
									return nil
								end
							end
							local bz, bA = _pc(bu, bx)
							if not bz or type(bA) ~= "string" then
								return nil
							end
							if not au.SafeIsFile(by) then
								local bB = bc.WriteJSON(
									by,
									{ name = bw, faces = { { name = "Regular", weight = 400, style = "Normal", assetId = bA } } }
								)
								if not bB then
									return nil
								end
							end
							local bB, bC = _pc(bu, by)
							if bB and type(bC) == "string" then
								local bD, bE = _pc(Font.new, bC, Enum.FontWeight.Regular, Enum.FontStyle.Normal)
								if bD and bE then
									S.Framework.CustomFonts[bs] = bE
									for bF, bG in _pr(S.Framework.FontRegistry) do
										if _tf(bF) == "Instance" and bF.Parent then
											if bG == bs then
												_pc(function()
													bF.FontFace = bE
												end)
											end
										else
											S.Framework.FontRegistry[bF] = nil
										end
									end
									return bE
								end
							end
							return nil
						end
						function be.GetInstancePath(bs, bt)
							local bu = {}
							local bw = bs
							while bw and bw ~= bt do
								_tin(bu, 1, bw.Name .. ":" .. bw.ClassName)
								bw = bw.Parent
							end
							return _tcc(bu, "/")
						end
						function be.ResolveByPath(bs)
							if _tf(bs) == "Instance" then
								return bs, be.GetInstancePath(bs, game)
							end
							local bt = _ts(bs or ""):gsub("^game%.", "")
							if #bt == 0 then
								return nil, ""
							end
							local bu = game
							for bw in bt:gmatch("[^%./\\>]+") do
								if not bu then
									break
								end
								if bu == game then
									local bx, by = _pc(game.GetService, game, bw)
									if bx and by then
										bu = by
									else
										bu = a9(bu, bw, _F)
									end
								else
									bu = a9(bu, bw, _F)
								end
							end
							return bu, bt
						end
						function be.ScanTree(bs, bt)
							local bu = {}
							local bw = _tn(bt) or 3
							local function bx(by, bz)
								if _tf(by) ~= "Instance" then
									return
								end
								local bA, bB = _pc(by.GetChildren, by)
								if not bA or type(bB) ~= "table" then
									return
								end
								if #bB > 80 then
									_tin(bu, be.GetInstancePath(by, game) .. ": " .. _ts(#bB) .. " children")
									return
								end
								for _, bC in _ip(bB) do
									if bC:IsA("ModuleScript") then
										_tin(bu, be.GetInstancePath(bC, game) .. " (ModuleScript)")
									elseif
										bC:IsA("RemoteEvent")
										or bC:IsA("RemoteFunction")
										or bC:IsA("UnreliableRemoteEvent")
									then
										_tin(bu, be.GetInstancePath(bC, game) .. " (" .. bC.ClassName .. ")")
									elseif (bC:IsA("Folder") or bC:IsA("Configuration")) and bz < bw then
										bx(bC, bz + 1)
									end
								end
							end
							bx(bs, 0)
							return bu
						end
						function be.CollectSortedAttributes(bs, bt)
							if _tf(bs) ~= "Instance" then
								return {}
							end
							local ok, bu = _pc(bs.GetAttributes, bs)
							if not ok or type(bu) ~= "table" then
								return {}
							end
							local bw = {}
							for k, v in _pr(bu) do
								_tin(bw, _ts(k) .. "=" .. _ts(v))
							end
							table.sort(bw)
							local bx = _tn(bt) or 12
							while #bw > bx do
								_trm(bw)
							end
							return bw
						end
						function be.ParseFeatureHeader(bs)
							if type(bs) ~= "string" then
								return nil, nil
							end
							local bt = bs:match("^%s*%-%-%s*[Ff]eature:%s*([^\n]+)")
								or bs:match("\n%s*%-%-%s*[Ff]eature:%s*([^\n]+)")
							local bu = bs:match("%-%-%s*[Aa]bout:%s*([^\n]+)")
							local bw = bt and bt:match("^%s*(.-)%s*$"):sub(1, 32) or nil
							if bw == "" then
								bw = nil
							end
							local bx = bu and bu:match("^%s*(.-)%s*$"):sub(1, 100) or nil
							if bx == "" then
								bx = nil
							end
							return bw, bx
						end
						function be.ExecuteUserScript(bs, bt)
							local bu = au.Resolve("loadstring")
							if type(bu) ~= "function" then
								return _F, "loadstring not supported"
							end
							local bw, bx = _pc(bu, _ts(bs or ""))
							if not bw or type(bx) ~= "function" then
								return _F, _ts(bx)
							end
							local by = au.Resolve("setfenv")
							local bz = au.Resolve("getfenv")
							if type(by) == "function" and type(bz) == "function" then
								local bA, bB = _pc(bz, bx)
								if bA and type(bB) == "table" then
									local bC = _sm(
										{ Zero = { Library = an, State = aq, Remotes = av, Hooks = aw, Dungeon = ax, Label = bt } },
										{ __index = bB, __newindex = bB }
									)
									_pc(by, bx, bC)
								end
							end
							local bA, bB = _pc(bx)
							if not bA then
								return _F, _ts(bB)
							end
							return _T, bt or "Script executed"
						end
						function be.FormatValuePreview(bs)
							local bt = _tf(bs)
							if bt == "Instance" then
								return be.GetInstancePath(bs, game)
							elseif bt == "function" then
								return "a function"
							elseif bt == "string" then
								return '"' .. bs:sub(1, 80) .. '"'
							end
							return _ts(bs):sub(1, 60)
						end
						function bf.FormatDuration(bs)
							local n = _mf(_tn(bs) or 0)
							if n < 60 then
								return _ts(n) .. "s"
							elseif n < 3600 then
								return _sf("%dm %02ds", _mf(n / 60), n % 60)
							end
							return _sf("%dh %02dm", _mf(n / 3600), _mf((n % 3600) / 60))
						end
						function bf.MaskUsername(bs)
							local s = _ts(bs or "")
							if #s <= 2 then
								return s
							end
							return s:sub(1, 2) .. string.rep("*", _mx(#s - 2, 0))
						end
						function bf.GetSortedPlayerRoster(bs)
							if not aE then
								return {}
							end
							local bt = {}
							for _, bu in _ip(aE:GetPlayers()) do
								if bu ~= bs then
									local bw = (bu.DisplayName ~= bu.Name) and (" (@" .. bu.Name .. ")") or ""
									_tin(bt, _ts(bu.DisplayName) .. bw)
								end
							end
							table.sort(bt)
							return bt
						end
						function bf.FetchPublicServers(bs)
							if not aL then
								return _F, {}
							end
							local bt = _mc(_tn(bs) or 100, 10, 100)
							local bu = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=%d",
								game.PlaceId,
								bt
							)
							local ok, bw = au.SafeHttpGet(bu)
							if not ok or type(bw) ~= "string" then
								return _F, {}
							end
							local bx, by = _pc(aL.JSONDecode, aL, bw)
							if not bx or type(by) ~= "table" or type(by.data) ~= "table" then
								return _F, {}
							end
							local bz = {}
							for _, bA in _ip(by.data) do
								if type(bA) == "table" and bA.id ~= game.JobId then
									local bB = _tn(bA.playing) or 0
									local bC = _tn(bA.maxPlayers) or 100
									if bB < bC then
										_tin(
											bz,
											{
												id = _ts(bA.id),
												playing = bB,
												maxPlayers = bC,
												ping = _tn(bA.ping) or 0,
												fps = _tn(bA.fps) or 0,
											}
										)
									end
								end
							end
							return _T, bz
						end
						function bf.ServerHop()
							if S.Framework.HopBusy then
								return _F, "hop_in_progress"
							end
							S.Framework.HopBusy = _T
							local ok, bs = bf.FetchPublicServers(100)
							if ok and #bs > 0 and aK and aY then
								local bt = bs[1]
								local bu, bw = _pc(function()
									aK:TeleportToPlaceInstance(game.PlaceId, bt.id, aY)
								end)
								S.Framework.HopBusy = _F
								if bu then
									return _T, bt.id
								end
								return _F, _ts(bw)
							end
							S.Framework.HopBusy = _F
							a4("Server Hop", "No open server found", 4, "Error")
							return _F, "no_open_server"
						end
						function bf.BuildJoinLink(bs, bt)
							return _sf(
								"roblox://placeId=%d&gameInstanceId=%s",
								_tn(bs) or game.PlaceId,
								_ts(bt or game.JobId)
							)
						end
						function bf.JoinByLinkOrId(bs)
							if not aK or not aY then
								return _F, "no_teleport_service"
							end
							local bt = _ts(bs or ""):match("^%s*(.-)%s*$") or ""
							if #bt == 0 then
								return _F, "empty"
							end
							local bu, bw = bt:match("placeId=(%d+)[^%w%-_]*gameInstanceId=([%w%-]+)")
							if not bw then
								bw = bt:match("([%x]+%-[%x]+%-[%x]+%-[%x]+%-[%x]+)") or bt
							end
							local bx = _tn(bu) or game.PlaceId
							return az("JoinLink", function()
								aK:TeleportToPlaceInstance(bx, bw, aY)
							end)
						end
						function bf.TestScreenshotCapability()
							if aV then
								return _T, "CaptureService ready"
							end
							return _F, "Screenshots don't work here"
						end
						function bh.MatchesAudience(bs, bt, bu)
							if type(bs) ~= "table" then
								return _F
							end
							if bs.audience == "premium" and not bt then
								return _F
							end
							if bs.audience == "free" and bt then
								return _F
							end
							if type(bs.hubs) ~= "table" then
								return _T
							end
							for _, bw in _ip(bs.hubs) do
								if bw == "all" or bw == bu then
									return _T
								end
							end
							return _F
						end
						function bh.FilterPendingAnnouncements(bs, bt)
							local bu = S.Framework.SeenAnnouncements
							local bw = S.Framework.LegacyAcks
							local bx = {}
							for _, by in _ip(bs or {}) do
								local id = by and by.id
								local bz = _tn(by and by.updated) or 0
								if id and bh.MatchesAudience(by, bt, at) then
									local bA = bu[id]
									if not bA or bA < bz then
										if by.frequency == "once" then
											local bB = bw[id]
											if not bB or bB < bz then
												bu[id] = bz
												_tin(bx, by)
											end
										else
											bu[id] = bz
											_tin(bx, by)
										end
									end
								end
							end
							return bx
						end
						function bh.ProcessLegacyAckBatch(bs)
							S.Framework.LegacyAcks = S.Framework.LegacyAcks or {}
							S.Framework.SeenLegacyIds = S.Framework.SeenLegacyIds or {}
							for _, bt in _ip(bs or {}) do
								if type(bt) == "table" and bt.id and not S.Framework.SeenLegacyIds[bt.id] then
									S.Framework.SeenLegacyIds[bt.id] = _T
									S.Framework.LegacyAcks[bt.id] = _tn(bt.updated) or a5()
								end
							end
							bc.WriteJSON(bc.Paths.LegacyAcks, S.Framework.LegacyAcks)
						end
						function bf.PostWebhookJSON(bs, bt, bu)
							if type(bs) ~= "string" or not bs:match("^https?://") then
								return _F, "invalid_url"
							end
							if not aL then
								return _F, "no_http_service"
							end
							local bw, bx = _pc(aL.JSONEncode, aL, bt or {})
							if not bw or type(bx) ~= "string" then
								return _F, "encode_failed"
							end
							local by = { ["Content-Type"] = "application/json" }
							if type(bu) == "string" and #bu > 0 then
								by.Authorization = "Bearer " .. bu
							end
							return au.SafeHttpRequest({ Url = bs, Method = "POST", Headers = by, Body = bx })
						end
						bc.EnsureFolders()
						ay.Maid = ba
						ay.Files = bc
						ay.Assets = bd
						ay.Inspector = be
						ay.ServerUtils = bf
						ay.LegacySync = bh
					end
					local bi = {}
					local bj = {}
					local bk = {}
					local bl = {}
					local bm
					do
						local bn = 260
						local bo = {}
						local bp = {}
						S.Remotes.Cache = S.Remotes.Cache or bi
						S.Remotes.TableSignals = S.Remotes.TableSignals or {}
						S.Remotes.Modules = S.Remotes.Modules or {}
						S.Remotes.ModuleLoaded = S.Remotes.ModuleLoaded or {}
						local bq = {
							"core/game",
							"core",
							"farm",
							"lobby/join",
							"run",
							"lobby/rewards",
							"lobby/craft",
							"lobby/summon",
							"misc/webhooks",
							"lobby/loop",
							"player",
						}
						local br = {
							StartVote = { TableKeys = { "startVote" }, Keywords = { "startvote", "vote", "start" } },
							Replay = { TableKeys = { "replay", "retry", "playAgain" }, Keywords = {
								"replay",
								"retry",
								"again",
							} },
							LeaveRun = {
								TableKeys = { "leave", "returnLobby", "exitRun" },
								Keywords = { "leave", "lobby", "return", "exit" },
							},
							Blessing = {
								TableKeys = { "acceptFate", "selectBlessing", "fateOffer", "pickBlessing" },
								Keywords = { "fate", "bless", "offer", "card", "pick" },
							},
							BasicAttack = {
								TableKeys = { "attack", "combat", "hit", "swing" },
								Keywords = { "attack", "combat", "hit", "swing", "m1" },
							},
							SkillCast = {
								TableKeys = { "useSkill", "castSkill", "ability", "skill" },
								Keywords = { "skill", "ability", "cast", "move", "ultimate", "ult" },
							},
							ClaimQuest = {
								TableKeys = { "claimQuestReward" },
								Keywords = { "claimquest", "questreward", "quest" },
							},
							ClaimAchievement = {
								TableKeys = { "claimAchievementReward" },
								Keywords = { "claimachievement", "achievement" },
							},
							ClaimSeasonPass = {
								TableKeys = { "claimSeasonPass" },
								Keywords = { "seasonpass", "battlepass", "pass" },
							},
							ConvertGems = {
								TableKeys = { "convertGemsToLuckySpins" },
								Keywords = { "convertgems", "luckyspin", "lucky" },
							},
							SetTraitPity = { TableKeys = { "setTraitPityTarget" }, Keywords = {
								"traitpity",
								"pity",
								"trait",
							} },
							RedeemCode = { TableKeys = { "redeemCode" }, Keywords = { "redeem", "code" } },
							Summon = { TableKeys = { "summon", "roll", "spin" }, Keywords = {
								"summon",
								"roll",
								"spin",
								"banner",
							} },
							DailyReward = { TableKeys = { "dailyReward", "claimDaily" }, Keywords = { "daily", "reward" } },
							CraftAccessory = {
								TableKeys = { "craftAccessory", "accessoryCraft" },
								Keywords = { "craft", "accessory" },
							},
						}
						local bs = {
							Account = { "Account", "PlayerAccount", "DataClient", "PlayerData", "ClientData" },
							Characters = { "Characters", "CharacterConfig", "UnitConfig", "Units" },
							BattlePass = { "BattlePass", "SeasonPass", "PassConfig" },
							Traits = { "Traits", "TraitConfig", "RerollConfig" },
							Dungeons = { "Dungeons", "DungeonConfig", "TrialsConfig", "Gamemodes" },
							Quests = { "Quests", "QuestConfig" },
							Achievements = { "Achievements", "AchievementConfig" },
							AccessoryCraft = { "accessoryCraftConfig", "AccessoryCraftConfig", "CraftConfig" },
							DailyRewards = { "dailyReward", "DailyRewardConfig", "DailyRewards" },
							Skills = { "Skills", "SkillConfig", "Abilities" },
						}
						local function bt(bu)
							local bw = {}
							local bx = {}
							local by = {}
							local function bz(bA)
								local bB = bx[bA]
								if bB ~= nil then
									if bB == bo or bB == bp then
										return nil
									end
									return bB
								end
								local bC = bw[bA]
								if not bC then
									if type(bu) == "function" then
										return bu(bA)
									end
									return nil
								end
								bx[bA] = bo
								local ok, bD = _pc(bC, bz, bx, by, bw)
								if ok and bD ~= nil then
									bx[bA] = bD
									return bD
								end
								bx[bA] = bp
								return nil
							end
							local function bA(bB, fn)
								if type(bB) == "string" and type(fn) == "function" then
									bw[bB] = fn
									return _T
								end
								return _F
							end
							return {
								require = bz,
								register = bA,
								has = function(bB)
									return bw[bB] ~= nil or bx[bB] ~= nil
								end,
								cache = bx,
								modules = bw,
								env = by,
							}
						end
						bm = bt(function(bu)
							return S.Remotes.ModuleLoaded[bu]
						end)
						local function bu(bw)
							return _tf(bw) == "Instance"
								and (
									bw:IsA("RemoteEvent")
									or bw:IsA("RemoteFunction")
									or bw:IsA("UnreliableRemoteEvent")
									or bw:IsA("BindableEvent")
								)
						end
						local function bw(bx, by, bz, bA)
							if #bj >= bn then
								_trm(bj, 1)
							end
							local bB = _tf(by) == "Instance" and by.Name or _ts(by)
							local bC = _tf(by) == "Instance" and by:GetFullName() or _ts(by)
							local bD = {
								ts = a5(),
								dir = bx,
								name = bB,
								path = bC,
								method = _ts(bz or "Fire"),
								argc = type(bA) == "table" and (bA.n or #bA) or 0,
								args = bA,
							}
							_tin(bj, bD)
							for _, cb in _ip(bk) do
								_pc(cb, bD)
							end
						end
						function av.AddTrafficSpy(fn)
							if type(fn) == "function" then
								_tin(bk, fn)
								return #bk
							end
							return nil
						end
						function av.GetTrafficLog()
							return bj
						end
						function av.ClearTrafficLog()
							table.clear(bj)
						end
						function av.GenerateRequestId()
							if aL and type(aL.GenerateGUID) == "function" then
								local ok, bx = _pc(aL.GenerateGUID, aL, _F)
								if ok and type(bx) == "string" and #bx > 0 then
									return bx
								end
							end
							return _sf("zh_%d_%d", _mf(a5() * 1000), math.random(1000, 9999))
						end
						function av.RegisterRemote(bx)
							if bu(bx) and type(bx.Name) == "string" and #bx.Name > 0 then
								bi[bx.Name] = bx
								S.Remotes.Cache[bx.Name] = bx
								return _T
							end
							return _F
						end
						function av.RegisterTableSignal(bx, by)
							if type(bx) == "string" and #bx > 0 and by ~= nil then
								S.Remotes.TableSignals[bx] = by
								return _T
							end
							return _F
						end
						function av.RegisterModule(bx, by)
							if type(bx) ~= "string" or #bx == 0 or by == nil then
								return _F
							end
							if type(by) == "function" then
								S.Remotes.Modules[bx] = by
								return bm.register(bx, by)
							end
							S.Remotes.ModuleLoaded[bx] = by
							return _T
						end
						function av.FindModuleScript(bx)
							if not aF then
								return nil
							end
							local by = bs[bx] or { bx }
							local bz = {
								a9(aF, "Modules", _F),
								a9(aF, "Shared", _F),
								a9(aF, "Configs", _F),
								a9(aF, "Config", _F),
								a9(aF, "Client", _F),
								a9(aF, "Controllers", _F),
								aF,
							}
							for _, bA in _ip(by) do
								for _, bB in _ip(bz) do
									if _tf(bB) == "Instance" then
										local bC = a9(bB, bA, _T)
										if bC and bC:IsA("ModuleScript") then
											return bC
										end
									end
								end
							end
							return nil
						end
						function av.SafeRequireModule(bx)
							if type(bx) == "string" then
								local by = S.Remotes.ModuleLoaded[bx]
								if by ~= nil then
									return by
								end
								local bz = bm.require(bx)
								if bz ~= nil then
									S.Remotes.ModuleLoaded[bx] = bz
									return bz
								end
								bx = av.FindModuleScript(bx)
							end
							if _tf(bx) ~= "Instance" or not bx:IsA("ModuleScript") then
								return nil
							end
							local by = au.Resolve("require") or aB("require")
							if type(by) ~= "function" then
								return nil
							end
							local bz = au.Resolve("getthreadidentity")
							local bA = au.Resolve("setthreadidentity")
							local bB = nil
							if type(bz) == "function" then
								local bC, bD = _pc(bz)
								if bC and type(bD) == "number" then
									bB = bD
								end
							end
							if type(bA) == "function" then
								_pc(bA, 2)
							end
							local bC, bD = _pc(by, bx)
							if type(bA) == "function" and bB ~= nil then
								_pc(bA, bB)
							end
							if bC and bD ~= nil then
								S.Remotes.ModuleLoaded[bx.Name] = bD
								return bD
							end
							return nil
						end
						function av.ScanRemotes()
							local bx = {}
							if not aF then
								return bx
							end
							local by = {
								a9(aF, "Remotes", _F),
								a9(aF, "Events", _F),
								a9(aF, "Network", _F),
								a9(aF, "Packages", _F),
								a9(aF, "Shared", _F),
								aF,
							}
							local bz = {}
							for _, bA in _ip(by) do
								if _tf(bA) == "Instance" then
									local bB, bC = _pc(bA.GetDescendants, bA)
									if bB and type(bC) == "table" then
										for _, bD in _ip(bC) do
											if not bz[bD] and bu(bD) then
												bz[bD] = _T
												bi[bD.Name] = bD
												S.Remotes.Cache[bD.Name] = bD
												_tin(bx, bD)
											end
										end
									end
								end
							end
							return bx
						end
						function av.Resolve(bx)
							if type(bx) == "string" then
								local by = S.Remotes.TableSignals[bx]
								if by ~= nil then
									return by
								end
								local bz = bi[bx]
								if _tf(bz) == "Instance" and bz.Parent ~= nil then
									return bz
								end
								if aF then
									local bA = a9(aF, bx, _T)
									if bA and bu(bA) then
										bi[bx] = bA
										return bA
									end
								end
							end
							local by = type(bx) == "table" and bx or { _ts(bx or "") }
							for _, kw in _ip(by) do
								local bz = _ts(kw):lower()
								for bA, bB in _pr(S.Remotes.TableSignals) do
									if bA:lower():find(bz, 1, _T) then
										return bB
									end
								end
							end
							if next(bi) == nil then
								av.ScanRemotes()
							end
							for _, kw in _ip(by) do
								local bz = _ts(kw):lower()
								for bA, bB in _pr(bi) do
									if _tf(bB) == "Instance" and bB.Parent ~= nil and bA:lower():find(bz, 1, _T) then
										return bB
									end
								end
							end
							if aF then
								local bz, bA = _pc(aF.GetDescendants, aF)
								if bz and type(bA) == "table" then
									for _, bB in _ip(bA) do
										if bu(bB) then
											local bC = bB.Name:lower()
											for _, kw in _ip(by) do
												if bC:find(_ts(kw):lower(), 1, _T) then
													bi[bB.Name] = bB
													return bB
												end
											end
										end
									end
								end
							end
							return nil
						end
						local function bx(by, bz, ...)
							if by == nil then
								return _F, "remote_missing"
							end
							local bA = table.pack(...)
							if _tf(by) == "Instance" then
								if by:IsA("RemoteEvent") or by:IsA("UnreliableRemoteEvent") then
									bw("OUT", by, "FireServer", bA)
									local ok, bB = az("Fire:" .. by.Name, function()
										by:FireServer(table.unpack(bA, 1, bA.n))
									end)
									return ok, bB
								elseif by:IsA("RemoteFunction") then
									bw("OUT", by, "InvokeServer", bA)
									local ok, bB = az("Invoke:" .. by.Name, function()
										return by:InvokeServer(table.unpack(bA, 1, bA.n))
									end)
									return ok, bB
								elseif by:IsA("BindableEvent") then
									bw("OUT", by, "Fire", bA)
									local ok, bB = az("Bind:" .. by.Name, function()
										by:Fire(table.unpack(bA, 1, bA.n))
									end)
									return ok, bB
								end
							elseif type(by) == "table" then
								local bB = bz
										and (type(by.invoke) == "function" and "invoke" or type(by.Invoke) == "function" and "Invoke")
									or (
										type(by.fire) == "function" and "fire"
										or type(by.Fire) == "function" and "Fire"
									)
								if bB then
									bw("OUT", bB, bB, bA)
									local ok, bC = az("TblRem:" .. bB, function()
										return by[bB](by, table.unpack(bA, 1, bA.n))
									end)
									return ok, bC
								end
							elseif type(by) == "function" then
								bw("OUT", "Callback", "Call", bA)
								return az("FnRem", function()
									return by(table.unpack(bA, 1, bA.n))
								end)
							end
							return _F, "unsupported_remote_type"
						end
						function av.Fire(by, ...)
							local bz = av.Resolve(by)
							if not bz and type(by) == "string" and br[by] then
								local bA = br[by]
								for _, tk in _ip(bA.TableKeys or {}) do
									if S.Remotes.TableSignals[tk] ~= nil then
										bz = S.Remotes.TableSignals[tk]
										break
									end
								end
								if not bz then
									bz = av.Resolve(bA.Keywords)
								end
							end
							if bz then
								bl[_ts(by)] = a5()
							end
							return bx(bz, _F, ...)
						end
						function av.Invoke(by, ...)
							local bz = av.Resolve(by)
							if not bz and type(by) == "string" and br[by] then
								bz = av.Resolve(br[by].Keywords)
							end
							return bx(bz, _T, ...)
						end
						function av.FireTouch(by)
							local bz = a7(aY)
							if not bz or _tf(by) ~= "Instance" then
								return _F
							end
							local bA = au.Resolve("firetouchinterest")
							if type(bA) ~= "function" then
								return _F
							end
							local bB = by:IsA("BasePart") and by or by:FindFirstChildWhichIsA("BasePart", _T)
							if not bB then
								return _F
							end
							local ok = _pc(bA, bz, bB, 0)
							_tkw()
							_pc(bA, bz, bB, 1)
							return ok
						end
						function av.FireClick(by)
							if _tf(by) ~= "Instance" then
								return _F
							end
							local bz = au.Resolve("fireclickdetector")
							if type(bz) ~= "function" then
								return _F
							end
							local bA = by:IsA("ClickDetector") and by or by:FindFirstChildWhichIsA("ClickDetector", _T)
							if not bA then
								return _F
							end
							local ok = _pc(bz, bA)
							return ok
						end
						function av.FirePrompt(by)
							if _tf(by) ~= "Instance" then
								return _F
							end
							local bz = by:IsA("ProximityPrompt") and by
								or by:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not bz then
								return _F
							end
							local bA = au.Resolve("fireproximityprompt")
							if type(bA) == "function" then
								local ok = _pc(bA, bz)
								if ok then
									return _T
								end
							end
							if type(bz.InputHoldBegin) == "function" then
								local bB = _pc(function()
									bz:InputHoldBegin()
									_tkw(_mn(bz.HoldDuration or 0, 0.25))
									bz:InputHoldEnd()
								end)
								return bB
							end
							return _F
						end
						function av.TriggerButtonConnections(by)
							if _tf(by) ~= "Instance" then
								return _F
							end
							local bz = au.Resolve("getconnections")
							local bA = _F
							if type(bz) == "function" then
								for _, bB in _ip({ "Activated", "MouseButton1Click", "MouseButton1Down" }) do
									local bC, bD = _pc(function()
										return by[bB]
									end)
									if bC and bD ~= nil then
										local bE, bF = _pc(bz, bD)
										if bE and type(bF) == "table" then
											for _, bG in _ip(bF) do
												if bG then
													local bH = _pc(function()
														if type(bG.Fire) == "function" then
															bG:Fire()
														elseif type(bG.Function) == "function" then
															bG.Function()
														end
													end)
													if bH then
														bA = _T
													end
												end
											end
										end
									end
								end
							end
							local bB = au.Resolve("firesignal")
							if not bA and type(bB) == "function" then
								_pc(function()
									bB(by.Activated)
									bA = _T
								end)
							end
							if not bA and aO and by:IsA("GuiObject") then
								_pc(function()
									local bC = by.AbsolutePosition + (by.AbsoluteSize * 0.5)
									aO:SendMouseButtonEvent(bC.X, bC.Y, 0, _T, game, 1)
									_tkw(0.03)
									aO:SendMouseButtonEvent(bC.X, bC.Y, 0, _F, game, 1)
									bA = _T
								end)
							end
							return bA
						end
						function av.UnwrapCurrent(by)
							if type(by) == "table" and by.current ~= nil then
								return by.current
							end
							return by
						end
						function av.UnwrapFirstKey(by)
							if type(by) == "table" then
								local k = next(by)
								if k ~= nil then
									return k
								end
							end
							return by
						end
						function av.GetLocalPlayerAccount()
							local by = S.Data.AccountModule
							if type(by) == "table" and type(by.getLocalPlayerAccount) == "function" then
								local ok, bz = _pc(by.getLocalPlayerAccount)
								if ok and type(bz) == "table" then
									return bz
								end
							end
							local bz = av.SafeRequireModule("Account")
							if type(bz) == "table" and type(bz.getLocalPlayerAccount) == "function" then
								S.Data.AccountModule = bz
								local ok, bA = _pc(bz.getLocalPlayerAccount)
								if ok and type(bA) == "table" then
									return bA
								end
							end
							return nil
						end
						function av.GetCharacterDisplayName(by)
							local bz = S.Data.CharactersModule or av.SafeRequireModule("Characters")
							if type(bz) == "table" then
								S.Data.CharactersModule = bz
								local bA = bz.charactersByName
								if type(bA) == "table" and type(bA[by]) == "table" and bA[by].displayName then
									return _ts(bA[by].displayName)
								end
							end
							return _ts(by or "")
						end
						function av.GetUnlockedCharacters()
							local by = av.GetLocalPlayerAccount()
							if type(by) ~= "table" or type(by.UnlockedCharacters) ~= "table" then
								return {}
							end
							local bz = {}
							local bA = {}
							for i = 1, 30 do
								local bB = av.UnwrapCurrent(by.UnlockedCharacters["Slot" .. i])
								if type(bB) == "table" and av.UnwrapCurrent(bB.Unlocked) then
									local bC = av.UnwrapCurrent(bB.Character)
									if type(bC) == "string" and #bC > 0 and not bA[bC] then
										bA[bC] = _T
										_tin(bz, { id = bC, displayName = av.GetCharacterDisplayName(bC), slot = i })
									end
								end
							end
							return bz
						end
						function av.GetGemsCount()
							local by = av.GetLocalPlayerAccount()
							if type(by) == "table" and type(by.currencies) == "table" then
								local bz = av.UnwrapCurrent(by.currencies.gems)
								if bz ~= nil then
									return _tn(bz) or bz
								end
							end
							return nil
						end
						function av.GetBattlePassLevel()
							local by = av.GetLocalPlayerAccount()
							local bz = S.Data.BattlePassModule or av.SafeRequireModule("BattlePass")
							if
								type(by) == "table"
								and type(by.currencies) == "table"
								and type(bz) == "table"
								and type(bz.getProgress) == "function"
							then
								S.Data.BattlePassModule = bz
								local xp = _tn(av.UnwrapCurrent(by.currencies.jb)) or 0
								local ok, bA = _pc(bz.getProgress, xp)
								if ok and type(bA) == "table" and bA.level then
									return _tn(bA.level) or 0
								end
							end
							return 0
						end
						function av.GetBestTrialsRoom()
							local by = av.GetLocalPlayerAccount()
							local bz = 1
							local bA = S.Data.TrialsConfig
							if type(bA) == "table" and type(bA.Season) == "table" and bA.Season.Id then
								bz = bA.Season.Id
							end
							if
								type(by) == "table"
								and type(by.state) == "table"
								and type(by.state.achievements) == "table"
							then
								for _, bB in _pr(by.state.achievements) do
									if type(bB) == "table" and type(bB.get) == "function" then
										local ok, bC = _pc(bB.get, bB, _sf("trials.s%s.room", _ts(bz)))
										if ok and bC ~= nil then
											if type(bC) == "table" and type(bC.get) == "function" then
												local bD, bE = _pc(bC.get, bC)
												if bD then
													return _tn(bE) or 0
												end
											end
											return _tn(av.UnwrapCurrent(bC)) or 0
										end
									end
								end
							end
							return 0
						end
						function av.FireStartVote()
							local by = S.Remotes.TableSignals.startVote
							if type(by) == "table" and type(by.fire) == "function" then
								local ok = _pc(by.fire, by)
								if ok then
									return _T
								end
							end
							local bz = av.Fire("StartVote")
							if bz then
								return _T
							end
							local bA = a_()
							local bB = bA and a9(bA, "StartVote", _F)
							if bB then
								local bC = bB:FindFirstChildWhichIsA("TextButton", _T)
									or bB:FindFirstChildWhichIsA("ImageButton", _T)
								if bC then
									return av.TriggerButtonConnections(bC)
								end
							end
							return _F
						end
						function av.FireEndScreenButton(by)
							local bz = a_()
							local bA = bz and a9(bz, "EndScreen", _F)
							if not bA then
								return _F
							end
							local bB = a9(bA, by, _T)
							if bB then
								local bC = a9(bB, "Button", _F)
									or (bB:IsA("GuiButton") and bB)
									or bB:FindFirstChildWhichIsA("GuiButton", _T)
								if bC and (not bB:IsA("GuiObject") or bB.Visible) then
									return av.TriggerButtonConnections(bC)
								end
							end
							return _F
						end
						function av.FireReplayOrRetry()
							if
								av.FireEndScreenButton("Retry")
								or av.FireEndScreenButton("Replay")
								or av.FireEndScreenButton("PlayAgain")
							then
								return _T
							end
							return av.Fire("Replay")
						end
						function av.FireLeaveRun()
							if
								av.FireEndScreenButton("Leave")
								or av.FireEndScreenButton("Return")
								or av.FireEndScreenButton("Exit")
							then
								return _T
							end
							return av.Fire("LeaveRun")
						end
						function av.FireBasicAttack(by)
							if aN then
								az("ClickM1", function()
									aN:CaptureController()
									aN:ClickButton1(_v2(0, 0))
								end)
							end
							if by then
								local ok = av.Fire("BasicAttack", by)
								if ok then
									return _T
								end
							end
							return av.Fire("BasicAttack")
						end
						local by = {
							Skill1 = Enum.KeyCode.One,
							Skill2 = Enum.KeyCode.Two,
							Skill3 = Enum.KeyCode.Three,
							Skill4 = Enum.KeyCode.Four,
							Q = Enum.KeyCode.Q,
							E = Enum.KeyCode.E,
							R = Enum.KeyCode.R,
							C = Enum.KeyCode.C,
							Z = Enum.KeyCode.Z,
							X = Enum.KeyCode.X,
							Ultimate = Enum.KeyCode.V,
						}
						function av.FireSkillSlot(bz, bA)
							local bB = bA or by[bz]
							local bC = av.Fire("SkillCast", bz)
							if not bC and bB and aO then
								az("KeyCast:" .. _ts(bz), function()
									aO:SendKeyEvent(_T, bB, _F, game)
									_tkw(0.03)
									aO:SendKeyEvent(_F, bB, _F, game)
								end)
								return _T
							end
							return bC
						end
						function av.FireClaimQuest(bz)
							local bA = S.Remotes.TableSignals.claimQuestReward
							local bB = { questId = bz, requestId = av.GenerateRequestId() }
							if type(bA) == "table" and type(bA.fire) == "function" then
								return _pc(bA.fire, bA, bB)
							end
							return av.Fire("ClaimQuest", bB)
						end
						function av.FireClaimAchievement(bz)
							local bA = S.Remotes.TableSignals.claimAchievementReward
							local bB = { achievementId = bz, requestId = av.GenerateRequestId() }
							if type(bA) == "table" and type(bA.fire) == "function" then
								return _pc(bA.fire, bA, bB)
							end
							return av.Fire("ClaimAchievement", bB)
						end
						function av.FireClaimSeasonPass(bz)
							local bA = S.Remotes.TableSignals.claimSeasonPass
							local bB = { requestId = av.GenerateRequestId(), track = _tn(bz) or 1 }
							if type(bA) == "table" and type(bA.fire) == "function" then
								return _pc(bA.fire, bA, bB)
							end
							return av.Fire("ClaimSeasonPass", bB)
						end
						function av.FireConvertGemsToLuckySpins(bz)
							local bA = S.Remotes.TableSignals.convertGemsToLuckySpins
							local bB = { amount = _tn(bz) or 1, requestId = av.GenerateRequestId() }
							if type(bA) == "table" and type(bA.fire) == "function" then
								return _pc(bA.fire, bA, bB)
							end
							return av.Fire("ConvertGems", bB)
						end
						function av.FireSetTraitPityTarget(bz)
							local bA = S.Remotes.TableSignals.setTraitPityTarget
							local bB = { traitId = bz }
							if type(bA) == "table" and type(bA.fire) == "function" then
								return _pc(bA.fire, bA, bB)
							end
							return av.Fire("SetTraitPity", bB)
						end
						function av.FireRedeemCode(bz)
							local bA = S.Remotes.TableSignals.redeemCode
							if type(bA) == "table" and type(bA.fire) == "function" then
								return _pc(bA.fire, bA, { code = _ts(bz) })
							end
							return av.Fire("RedeemCode", _ts(bz))
						end
						av.BootOrder = bq
						av.Catalog = br
						av.KnownModulePaths = bs
						av.Loader = bm
					end
					do
						S.Hooks.Originals = S.Hooks.Originals or {}
						S.Hooks.Installed = S.Hooks.Installed or {}
						S.Hooks.DisabledConnections = S.Hooks.DisabledConnections or {}
						S.Hooks.LastAttackAt = S.Hooks.LastAttackAt or 0
						S.Hooks.LastVoteAt = S.Hooks.LastVoteAt or 0
						S.Hooks.LastSkillAt = S.Hooks.LastSkillAt or 0
						S.Hooks.LastRewardAt = S.Hooks.LastRewardAt or 0
						local function bn(bo)
							local bp = _ts(bo or "")
							return bp:find("zero script stopped", 1, _T) ~= nil
						end
						function aw.RunProtected(fn, bo, ...)
							if type(fn) ~= "function" then
								return _F, "invalid_callback"
							end
							local bp = table.pack(...)
							local ok, bq = _xp(function()
								return fn(table.unpack(bp, 1, bp.n))
							end, function(br)
								return _ts(br)
							end)
							if not ok and not bn(bq) then
								if type(bo) == "function" then
									_pc(bo, bq)
								end
							end
							return ok, bq
						end
						function aw.CleanupStaleState()
							local bo = au.Resolve("getgc")
							if type(bo) ~= "function" then
								return 0
							end
							local ok, bp = _pc(bo, _T)
							if not ok or type(bp) ~= "table" then
								return 0
							end
							local bq = 0
							for _, br in _ip(bp) do
								if
									type(br) == "table"
									and br ~= aq
									and br ~= S
									and br ~= S.Hooks
									and br ~= S.Data
									and br ~= S.Dungeon
								then
									local bs, bt = _pc(rawget, br, "running")
									local bu, bw = _pc(rawget, br, "AutoDungeon")
									local bx, by = _pc(rawget, br, "blessWant")
									if
										(bs and type(bt) == "boolean" and bt)
										or (bu and type(bw) == "boolean")
										or (bx and type(by) == "table")
									then
										for k, v in _pr(br) do
											if type(v) == "boolean" then
												_pc(rawset, br, k, _F)
											end
										end
										bq += 1
									end
								end
							end
							return bq
						end
						function aw.ScanGameSystems()
							local bo = { TableSignals = 0, Modules = 0, Remotes = 0 }
							local bp = av.ScanRemotes()
							bo.Remotes = #bp
							local bq = au.Resolve("getgc")
							if type(bq) ~= "function" then
								return bo
							end
							local ok, br = _pc(bq, _T)
							if not ok or type(br) ~= "table" then
								return bo
							end
							local bs = {
								"startVote",
								"claimQuestReward",
								"claimAchievementReward",
								"claimSeasonPass",
								"convertGemsToLuckySpins",
								"setTraitPityTarget",
								"redeemCode",
							}
							for _, bt in _ip(br) do
								if type(bt) == "table" then
									for _, bu in _ip(bs) do
										local bw, bx = _pc(rawget, bt, bu)
										if bw and type(bx) == "table" and type(_rg(bx, "fire")) == "function" then
											if av.RegisterTableSignal(bu, bx) then
												bo.TableSignals += 1
											end
										end
									end
									local bu, bw = _pc(rawget, bt, "getLocalPlayerAccount")
									if bu and type(bw) == "function" then
										S.Data.AccountModule = bt
										av.RegisterModule("Account", bt)
										bo.Modules += 1
									end
									local bx, by = _pc(rawget, bt, "charactersByName")
									if bx and type(by) == "table" then
										S.Data.CharactersModule = bt
										av.RegisterModule("Characters", bt)
										bo.Modules += 1
									end
									local bz, bA = _pc(rawget, bt, "getProgress")
									if bz and type(bA) == "function" then
										S.Data.BattlePassModule = bt
										av.RegisterModule("BattlePass", bt)
										bo.Modules += 1
									end
									local bB, bC = _pc(rawget, bt, "accessoryCraftConfig")
									if bB and type(bC) == "table" then
										S.Data.AccessoryCraftConfig = bC
										av.RegisterModule("AccessoryCraft", bt)
										bo.Modules += 1
									end
								end
							end
							return bo
						end
						function aw.DisableErrorConnections()
							local bo = au.Resolve("getconnections")
							if type(bo) ~= "function" or not aS then
								return 0
							end
							local bp = 0
							_pc(function()
								local bq = aS.Error
								if not bq then
									return
								end
								local br = bo(bq)
								if type(br) ~= "table" then
									return
								end
								for _, bs in _ip(br) do
									if bs then
										local bt = _pc(function()
											if type(bs.Disable) == "function" then
												bs:Disable()
											elseif type(bs.Disconnect) == "function" then
												bs:Disconnect()
											end
										end)
										if bt then
											bp += 1
											_tin(S.Hooks.DisabledConnections, bs)
										end
									end
								end
							end)
							return bp
						end
						function aw.RestoreErrorConnections()
							for _, bo in _ip(S.Hooks.DisabledConnections) do
								_pc(function()
									if bo and type(bo.Enable) == "function" then
										bo:Enable()
									end
								end)
							end
							table.clear(S.Hooks.DisabledConnections)
						end
						function aw.InstallLogWatcher(bo, bp)
							if S.Hooks.Installed.LogWatcher then
								return S.Hooks.LogConn
							end
							if not aR or not aR.MessageOut then
								return nil
							end
							S.Hooks.Installed.LogWatcher = _T
							local bq = _ts(bo or "Zero")
							local br = aR.MessageOut:Connect(function(bs, bt)
								if S.Unloaded then
									return
								end
								if bt == Enum.MessageType.MessageError then
									local bu = _ts(bs or "")
									if bu:find(bq, 1, _T) and not bn(bu) then
										S.Hooks.LastLogError = bu
										if type(bp) == "function" then
											_pc(bp, bu)
										end
									end
								end
							end)
							S.Hooks.LogConn = a2(br)
							return br
						end
						function aw.InstallGuiServiceGuard()
							if S.Hooks.Installed.GuiServiceGuard then
								return _T
							end
							if not aP then
								return _F
							end
							S.Hooks.Installed.GuiServiceGuard = _T
							_pc(function()
								if aP.ErrorMessageChanged then
									local bo = aP.ErrorMessageChanged:Connect(function()
										if S.Unloaded then
											return
										end
										local bp, bq = _pc(function()
											return aP:GetErrorCode()
										end)
										if bp and bq ~= nil and bq ~= Enum.ConnectionError.OK then
											S.Hooks.LastGuiErrorCode = _ts(bq)
										end
									end)
									S.Hooks.GuiErrorConn = a2(bo)
								end
								if aP.MenuOpened then
									local bo = aP.MenuOpened:Connect(function()
										S.Hooks.RobloxMenuOpen = _T
									end)
									a2(bo)
								end
								if aP.MenuClosed then
									local bo = aP.MenuClosed:Connect(function()
										S.Hooks.RobloxMenuOpen = _F
									end)
									a2(bo)
								end
							end)
							return _T
						end
						function aw.InstallChattedHook(bo)
							if type(bo) == "function" then
								S.Hooks.OnChattedCallback = bo
							end
							if S.Hooks.Installed.Chatted then
								return S.Hooks.ChattedConn
							end
							if not aY or not aY.Chatted then
								return nil
							end
							S.Hooks.Installed.Chatted = _T
							local bp = aY.Chatted:Connect(function(bq)
								if S.Unloaded then
									return
								end
								S.Hooks.LastChattedAt = a5()
								S.Hooks.LastChattedMsg = _ts(bq or "")
								if type(S.Hooks.OnChattedCallback) == "function" then
									az("ChattedCallback", S.Hooks.OnChattedCallback, bq)
								end
							end)
							S.Hooks.ChattedConn = a2(bp)
							return bp
						end
						function aw.InstallNamecallHooks()
							if S.Hooks.Installed.Namecall then
								return _T
							end
							local bo = au.Resolve("hookmetamethod")
							local bp = au.Resolve("getnamecallmethod")
							local bq = au.Resolve("newcclosure")
							local br = au.Resolve("checkcaller")
							if type(bo) ~= "function" or type(bp) ~= "function" then
								return _F
							end
							S.Hooks.Installed.Namecall = _T
							local ok = az("InstallNamecallHooks", function()
								local bs
								local bt = bq(function(self, ...)
									local bu = _ts(bp() or "")
									if aA("AntiKick", _T) and not S.Unloaded and not (an and an.Unloaded) then
										if self == aY and not br() and bu:lower() == "kick" then
											local bw = _sl(1, ...)
											local bx = (bw ~= nil and _ts(bw) ~= "") and _ts(bw)
												or "Blocked client kick"
											S.Hooks.LastBlockedKick = bx
											a4("Anti-Kick", bx, 3, "Info")
											return nil
										end
									end
									if not S.Unloaded and _tf(self) == "Instance" then
										if
											(bu == "FireServer" or bu == "InvokeServer")
											and (
												self:IsA("RemoteEvent")
												or self:IsA("RemoteFunction")
												or self:IsA("UnreliableRemoteEvent")
											)
										then
											av.RegisterRemote(self)
											if aA("LogRemoteTraffic", _T) then
												local bw = table.pack(...)
												if #bj >= 260 then
													_trm(bj, 1)
												end
												_tin(
													bj,
													{
														ts = a5(),
														dir = "GAME",
														name = self.Name,
														path = self:GetFullName(),
														method = bu,
														argc = bw.n,
														args = bw,
													}
												)
											end
											local bw = self.Name:lower()
											if bw:find("attack") or bw:find("combat") or bw:find("hit") then
												S.Hooks.LastAttackAt = a5()
											elseif bw:find("skill") or bw:find("ability") or bw:find("ult") then
												S.Hooks.LastSkillAt = a5()
											elseif bw:find("vote") or bw:find("start") then
												S.Hooks.LastVoteAt = a5()
											elseif bw:find("claim") or bw:find("reward") then
												S.Hooks.LastRewardAt = a5()
											end
										end
									end
									return bs(self, ...)
								end)
								bs = bo(game, "__namecall", bt)
								S.Hooks.Originals.Namecall = bs
							end)
							return ok
						end
						function aw.InstallRequireHook()
							if S.Hooks.Installed.RequireHook then
								return _T
							end
							local bo = au.Resolve("hookfunction")
							local bp = au.Resolve("newcclosure")
							local bq = au.Resolve("require") or aB("require")
							if type(bo) ~= "function" or type(bq) ~= "function" then
								return _F
							end
							S.Hooks.Installed.RequireHook = _T
							local ok = az("InstallRequireHook", function()
								local br
								br = bo(
									bq,
									bp(function(bs, ...)
										local bt = br(bs, ...)
										if
											not S.Unloaded
											and _tf(bs) == "Instance"
											and bs:IsA("ModuleScript")
											and type(bt) == "table"
										then
											local bu = bs.Name
											av.RegisterModule(bu, bt)
											if type(_rg(bt, "getLocalPlayerAccount")) == "function" then
												S.Data.AccountModule = bt
											elseif type(_rg(bt, "charactersByName")) == "table" then
												S.Data.CharactersModule = bt
											elseif type(_rg(bt, "getProgress")) == "function" then
												S.Data.BattlePassModule = bt
											end
										end
										return bt
									end)
								)
								S.Hooks.Originals.Require = br
							end)
							return ok
						end
						function aw.InstallPlayerGuiWatchers()
							if S.Hooks.Installed.PlayerGuiWatchers then
								return _T
							end
							local bo = a_()
							if not bo then
								return _F
							end
							S.Hooks.Installed.PlayerGuiWatchers = _T
							local function bp(bq)
								if _tf(bq) ~= "Instance" then
									return
								end
								local br = a9(bq, "Header", _T)
								local bs = br and a9(br, "Tag", _F)
								if not bs or bs == S.Hooks.BossTagInst then
									return
								end
								S.Hooks.BossTagInst = bs
								local function bt()
									if S.Unloaded then
										return
									end
									local bu = S.Dungeon.BossImmune == _T
									local bw = bq.Enabled == _T
										and bs.Visible == _T
										and _ts(bs.Text):find("IMMUNE", 1, _T) ~= nil
									S.Dungeon.BossImmune = bw
									local bx = br and a9(br, "Title", _F)
									if bw and bx and bx:IsA("TextLabel") and bx.Text ~= "" then
										S.Dungeon.ImmuneName = bx.Text
									else
										S.Dungeon.ImmuneName = nil
									end
									if bu and not bw and bq.Enabled and aA("UltimateOnVulnerable", _T) then
										if aA("AutoSkills", _F) or aA("AutoDungeon", _F) then
											av.FireSkillSlot("Ultimate", Enum.KeyCode.V)
										end
									end
								end
								a2(bs:GetPropertyChangedSignal("Visible"):Connect(bt))
								a2(bs:GetPropertyChangedSignal("Text"):Connect(bt))
								a2(bq:GetPropertyChangedSignal("Enabled"):Connect(bt))
								bt()
							end
							local bq = a9(bo, "BossBar", _F)
							if bq then
								bp(bq)
							end
							local br = bo.DescendantAdded:Connect(function(bs)
								if S.Unloaded or _tf(bs) ~= "Instance" then
									return
								end
								if bs.Name == "BossBar" and bs:IsA("ScreenGui") then
									bp(bs)
								elseif bs.Name == "Tag" and bs:IsA("TextLabel") then
									local bb = bs:FindFirstAncestor("BossBar")
									if bb then
										bp(bb)
									end
								elseif bs.Name == "Crosshair" and bs:IsA("ScreenGui") and aA("FreeCursor", _F) then
									_pc(function()
										bs.Enabled = _F
									end)
								end
							end)
							S.Hooks.PlayerGuiDescConn = a2(br)
							return _T
						end
						function aw.UnloadAll()
							S.Unloaded = _T
							if type(aq) == "table" then
								for k, v in _pr(aq) do
									if type(v) == "boolean" then
										aq[k] = _F
									end
								end
							end
							for bo in _pr(ar) do
								a1(bo)
							end
							for _, bo in _ip(aZ) do
								_pc(function()
									if bo and type(bo.Disconnect) == "function" then
										bo:Disconnect()
									end
								end)
							end
							table.clear(aZ)
							for _, bo in _ip(S.TempConnections) do
								_pc(function()
									if bo and type(bo.Disconnect) == "function" then
										bo:Disconnect()
									end
								end)
							end
							table.clear(S.TempConnections)
							aw.RestoreErrorConnections()
							local bo = a7(aY)
							if bo then
								_pc(function()
									bo.Anchored = _F
								end)
							end
							local bp = a8(aY)
							if bp then
								_pc(function()
									bp.PlatformStand = _F
									bp.WalkSpeed = 16
								end)
							end
							local bq = a_()
							local br = bq and a9(bq, "Crosshair", _F)
							if
								br
								and br:IsA("ScreenGui")
								and am.SavedOriginals
								and am.SavedOriginals.CrosshairVisible ~= nil
							then
								_pc(function()
									br.Enabled = am.SavedOriginals.CrosshairVisible
								end)
							end
						end
						aw.IsIntentionalStop = bn
						_tin(S.UnloadHooks, aw.UnloadAll)
					end
					do
						S.Dungeon.Running = S.Dungeon.Running or _F
						S.Dungeon.StartedAt = S.Dungeon.StartedAt or a5()
						S.Dungeon.LastStepAt = S.Dungeon.LastStepAt or 0
						S.Dungeon.LastSkillTickAt = S.Dungeon.LastSkillTickAt or 0
						S.Dungeon.LastAttackTickAt = S.Dungeon.LastAttackTickAt or 0
						S.Dungeon.LastBlessTickAt = S.Dungeon.LastBlessTickAt or 0
						S.Dungeon.LastHudTickAt = S.Dungeon.LastHudTickAt or 0
						S.Dungeon.SkillCursor = S.Dungeon.SkillCursor or 0
						S.Dungeon.QueueRoomCooldowns = S.Dungeon.QueueRoomCooldowns or {}
						S.Dungeon.BlessWant = S.Dungeon.BlessWant or {}
						S.Dungeon.Moving = _F
						S.Dungeon.Arrived = _F
						S.Dungeon.CurrentTarget = nil
						S.Dungeon.DifficultyMap = { Easy = 1, Medium = 2, Normal = 2, Hard = 3, Nightmare = 4 }
						local bn = {
							{ Flag = "UseSkill1", Name = "Skill1", Key = Enum.KeyCode.One },
							{ Flag = "UseSkill2", Name = "Skill2", Key = Enum.KeyCode.Two },
							{ Flag = "UseSkill3", Name = "Skill3", Key = Enum.KeyCode.Three },
							{ Flag = "UseSkill4", Name = "Skill4", Key = Enum.KeyCode.Four },
							{ Flag = "UseUltimate", Name = "Ultimate", Key = Enum.KeyCode.V },
						}
						local bo = { ParticleEmitter = _T, Beam = _T, Trail = _T, Smoke = _T, Fire = _T, Sparkles = _T }
						function ax.ResolveWorldPosition(bp)
							local t = _tf(bp)
							if t == "Vector3" then
								return bp
							elseif t == "CFrame" then
								return bp.Position
							elseif t ~= "Instance" then
								return nil
							end
							local bq = bp
							if bq:IsA("Player") then
								bq = a6(bq)
							end
							if not bq then
								return nil
							end
							if bq:IsA("BasePart") then
								return bq.Position
							elseif bq:IsA("Model") then
								local br = a9(bq, "HumanoidRootPart", _F)
								if br and br:IsA("BasePart") then
									return br.Position
								end
								local bs, bt = _pc(bq.GetPivot, bq)
								if bs and _tf(bt) == "CFrame" then
									return bt.Position
								end
								return nil
							elseif bq:IsA("Attachment") then
								return bq.WorldPosition
							end
							local br = bq:FindFirstChildWhichIsA("BasePart", _T)
							return br and br.Position or nil
						end
						function ax.ToReferenceSpace(bp, bq)
							if _tf(bp) ~= "Instance" or not bp:IsA("BasePart") then
								return nil
							end
							if _tf(bq) == "Instance" and bq:IsA("BasePart") then
								local ok, br = _pc(bq.CFrame.PointToObjectSpace, bq.CFrame, bp.Position)
								if ok and br then
									return br
								end
							end
							return bp.Position
						end
						function ax.GetNpcIdentifier(bp)
							if _tf(bp) ~= "Instance" then
								return _ts(bp or "")
							end
							local bq = bp:GetAttribute("hveob")
								or bp:GetAttribute("npcId")
								or bp:GetAttribute("NpcName")
							if bq ~= nil and _ts(bq) ~= "" then
								return _ts(bq)
							end
							return bp.Name
						end
						function ax.GetWorldChild(bp)
							if not aX then
								return nil
							end
							local bq = a9(aX, "World", _F)
							if bq and type(bp) == "string" then
								return a9(bq, bp, _F)
							end
							return bq
						end
						function ax.FindFloorMarker(bp)
							local bq = ax.GetWorldChild("Markers")
							if not bq then
								return nil
							end
							local f = _tn(bp) or 1
							local br = aX and _tn(aX:GetAttribute("FloodFloors"))
							if br then
								if f > br then
									return a9(bq, "Dyyp", _F) or a9(bq, "Floor" .. _ts(br), _F)
								end
							elseif f > 11 then
								return a9(bq, "Dyyp", _F)
							end
							return a9(bq, "Floor" .. _ts(f), _F)
						end
						function ax.GetFloorSpawnPosition(bp)
							local bq = ax.FindFloorMarker(bp)
							if not bq then
								return nil
							end
							local br = a9(bq, "rESPAWN", _F)
							if br and br:IsA("BasePart") then
								return br.Position
							end
							local bs = a9(bq, "EnemySpawns", _F)
							if bs then
								local bt = bs:FindFirstChildWhichIsA("BasePart")
								if bt then
									return bt.Position
								end
							end
							return ax.ResolveWorldPosition(bq)
						end
						function ax.GetFloorEnemySpawnPositions(bp)
							local bq = ax.FindFloorMarker(bp)
							local br = {}
							if not bq then
								return br
							end
							local bs = a9(bq, "EnemySpawns", _F)
							if not bs then
								return br
							end
							for _, bt in _ip(bs:GetDescendants()) do
								if bt:IsA("BasePart") then
									_tin(br, bt.Position)
								end
							end
							return br
						end
						function ax.FindRubbleBlocker()
							local bp = ax.GetWorldChild("Map")
							if not bp then
								return nil
							end
							for _, bq in _ip(bp:GetChildren()) do
								local hp = _tn(bq:GetAttribute("RubbleHealth"))
								if hp and hp > 0 then
									local br = a9(bq, "Blocker", _F) or bq:FindFirstChildWhichIsA("BasePart")
									if br and br:IsA("BasePart") then
										return br, bq
									end
								end
							end
							return nil
						end
						function ax.FindActiveLever()
							local bp = ax.GetWorldChild("Map")
							if not bp then
								return nil
							end
							for _, bq in _ip(bp:GetChildren()) do
								if bq.Name == "CONS_LEVER" then
									local br = a9(bq, "harav", _F)
									local bs = br and br:FindFirstChildWhichIsA("ProximityPrompt", _T)
										or bq:FindFirstChildWhichIsA("ProximityPrompt", _T)
									if bs and bs.Enabled then
										return bs
									end
								end
							end
							return nil
						end
						function ax.FindExitOrLiftPrompt()
							local bp = ax.GetWorldChild("Markers")
							if not bp then
								return nil
							end
							for _, bq in _ip({ "Exit", "Lift" }) do
								local br = a9(bp, bq, _F)
								if br then
									local bs = br:FindFirstChildWhichIsA("ProximityPrompt", _T)
									if bs and bs.Enabled then
										local bt = _ts(bs.ObjectText or "")
										if bt == "Elevator" or bt == "Exit" or bt == "Lift" or bt == "" then
											return bs
										end
										return bs
									end
								end
							end
							return nil
						end
						function ax.FindAvailableQueueRoom()
							if not aX then
								return nil
							end
							local bp = a9(aX, "Systems", _F)
							local bq = bp and a9(bp, "QuqueRooms", _F)
							if not bq then
								return nil
							end
							local br = a5()
							for _, rm in _ip(bq:GetChildren()) do
								local bs = S.Dungeon.QueueRoomCooldowns[rm]
								if not bs or br > bs then
									local bt = a9(rm, "JoinHitbox", _F)
									local bu = a9(rm, "Title", _T)
									if bt and bt:IsA("BasePart") then
										if not bu or not bu:IsA("TextLabel") or bu.Text == "Start Here" then
											return rm, bt
										end
									end
								end
							end
							return nil
						end
						function ax.GetShadowGateStatus()
							if not aY then
								return 0, 0, 0, "Shadow Gate: Waiting for player"
							end
							local bp = _tn(aY:GetAttribute("RaidLeft_sololevelingraid")) or 0
							local bq = _tn(aY:GetAttribute("RaidMax_sololevelingraid")) or 0
							local br = _tn(aY:GetAttribute("RaidRefillAt_sololevelingraid")) or 0
							local bs = aX and aX:GetServerTimeNow() or os.time()
							local bt = _mx(0, br - bs)
							if bp <= 0 and bt > 0 then
								return bp, bq, bt, _sf("Shadow Gate: 0/%d, refills in %dm", bq, math.ceil(bt / 60))
							end
							return bp, bq, bt, _sf("Shadow Gate: %d/%d attempts", bp, bq)
						end
						function ax.GetRoundHudSummary()
							local bp = a_()
							local bq = bp and a9(bp, "RoundHUD", _F)
							if not bq then
								return ""
							end
							local br = {}
							for _, bs in _ip(bq:GetDescendants()) do
								if bs:IsA("TextLabel") and bs.Visible and bs.Text ~= "" then
									_tin(br, bs.Text)
								end
							end
							return _tcc(br, " / ")
						end
						function ax.ParseRoundProgress()
							local bp = ax.GetRoundHudSummary()
							local bq = _tn(bp:match("Enter area (%d+)/"))
							local br = _tn(bp:match("Area (%d+)/"))
							local bs = _tn(bp:match("(%d+) left"))
							return { raw = bp, enterArea = bq, currentArea = br, enemiesLeft = bs }
						end
						function ax.GetBossImmuneName()
							local bp = a_()
							local bq = bp and a9(bp, "BossBar", _F)
							if not bq or not bq.Enabled then
								return nil
							end
							local br = a9(bq, "Header", _T)
							local bs = br and a9(br, "Tag", _F)
							local bt = br and a9(br, "Title", _F)
							if bs and bs:IsA("TextLabel") and bs.Visible then
								if _ts(bs.Text):find("IMMUNE", 1, _T) then
									if bt and bt:IsA("TextLabel") and bt.Text ~= "" then
										return bt.Text
									end
									return "Boss"
								end
							end
							return nil
						end
						function ax.GetTrialsState()
							local bp = aX and aX:GetAttribute("Mode")
							local bq = bp == "trials"
							local br = aX and _tn(aX:GetAttribute("TrialsFloor")) or 0
							local bs = aX and _tn(aX:GetAttribute("TrialsRoom")) or 0
							local bt = av.GetBestTrialsRoom()
							local bu = bt + 1
							if aA("TrialsRoomMode", "Next Room") == "Fixed Room" then
								local bw = _tn(aA("TrialsFixedRoom", 1)) or 1
								bu = _mn(bw, bu)
							end
							return { isTrials = bq, mode = _ts(bp or ""), floor = br, room = bs, bestRoom = bt, nextRoom = bu }
						end
						function ax.SanitizeMapProp(bp)
							if _tf(bp) ~= "Instance" then
								return
							end
							if bp:IsA("BasePart") then
								bp.Anchored = _T
								bp.CanCollide = _F
							end
							for _, bq in _ip(bp:GetDescendants()) do
								if bo[bq.ClassName] then
									_pc(bq.Destroy, bq)
								elseif bq:IsA("BasePart") then
									bq.Anchored = _T
									bq.CanCollide = _F
								end
							end
						end
						function ax.UpdatePreferredBlessings(bp)
							local bq = {}
							if type(bp) == "table" then
								for k, v in _pr(bp) do
									if type(k) == "number" and type(v) == "string" and #v > 0 then
										bq[v:lower():match("^%s*(.-)%s*$") or ""] = _T
									elseif type(k) == "string" and v then
										bq[k:lower():match("^%s*(.-)%s*$") or ""] = _T
									end
								end
							elseif type(bp) == "string" then
								for br in bp:gmatch("[^,;]+") do
									local bs = br:lower():match("^%s*(.-)%s*$")
									if bs and #bs > 0 then
										bq[bs] = _T
									end
								end
							end
							S.Dungeon.BlessWant = bq
							return bq
						end
						function ax.AcceptFateOffer()
							if not aY then
								return _F
							end
							local bp = aY:GetAttribute("FateOffer")
							local bq = _tn(aY:GetAttribute("FateOfferEnds"))
							if bp == nil and (not bq or bq <= 0) then
								return _F
							end
							local br = a_()
							if br then
								for _, bs in _ip(br:GetChildren()) do
									local bt = bs.Name:lower()
									if bt:find("fate") or bt:find("bless") or bt:find("card") or bt:find("offer") then
										if not bs:IsA("ScreenGui") or bs.Enabled then
											local bu = nil
											local bw = nil
											for _, bx in _ip(bs:GetDescendants()) do
												if bx:IsA("GuiButton") and bx.Visible then
													if not bw then
														bw = bx
													end
													local by = bx:FindFirstChildWhichIsA("TextLabel", _T)
													local bz = (by and by.Text or bx.Name):lower()
													for bA in _pr(S.Dungeon.BlessWant) do
														if bz:find(bA, 1, _T) then
															bu = bx
															break
														end
													end
													if bu then
														break
													end
												end
											end
											local bx = bu or bw
											if bx then
												av.TriggerButtonConnections(bx)
												return _T
											end
										end
									end
								end
							end
							return av.Fire("Blessing", bp)
						end
						function ax.CollectEnemies()
							local bp = {}
							local bq = {}
							local br = ax.GetWorldChild("Enemies")
							local bs = { br, aX and a9(aX, "Enemies", _F), aX and a9(aX, "Mobs", _F), aX }
							for _, bt in _ip(bs) do
								if _tf(bt) == "Instance" then
									for _, bu in _ip(bt:GetChildren()) do
										if
											not bq[bu]
											and bu:IsA("Model")
											and (not aE or not aE:GetPlayerFromCharacter(bu))
										then
											local bw = bu:FindFirstChildOfClass("Humanoid")
											local bx = a9(bu, "HumanoidRootPart", _F)
											if bw and bx and bw.Health > 0 then
												bq[bu] = _T
												_tin(bp, bu)
											end
										end
									end
								end
							end
							return bp
						end
						function ax.FindBestEnemy(bp)
							local bq = a7(aY)
							if not bq then
								return nil
							end
							local br = _tn(bp) or math.huge
							local bs = aA("SkipImmuneBoss", _T)
							local bt = bs and ax.GetBossImmuneName() or nil
							local bu, bw = nil, br
							local bx, by = nil, br
							for _, bz in _ip(ax.CollectEnemies()) do
								local bA = a9(bz, "HumanoidRootPart", _F)
								if bA and bA:IsA("BasePart") then
									local d = (bA.Position - bq.Position).Magnitude
									local bB = bt and bz.Name:lower():find(bt:lower(), 1, _T) ~= nil
									if not bB then
										if d < bw then
											bw = d
											bu = bz
										end
									elseif d < by then
										by = d
										bx = bz
									end
								end
							end
							return bu or bx
						end
						function ax.CollectDrops()
							local bp = ax.GetWorldChild("Drops") or (aX and a9(aX, "Drops", _F))
							if not bp then
								return 0
							end
							local bq = 0
							for _, br in _ip(bp:GetChildren()) do
								local bs = ax.ResolveWorldPosition(br)
								if bs then
									if av.FireTouch(br) then
										bq += 1
									else
										local bt = a7(aY)
										if bt then
											bt.CFrame = _cf(bs)
											bq += 1
										end
									end
								end
							end
							return bq
						end
						function ax.MoveToCFrame(bp, bq)
							local br = a7(aY)
							if not br or _tf(bp) ~= "CFrame" then
								return _F
							end
							local bs = (br.Position - bp.Position).Magnitude
							local bt = _tn(bq) or _tn(aA("FarmMoveSpeed", 140)) or 140
							if bs > 25 and aH then
								S.Dungeon.Moving = _T
								local bu = _mc(bs / _mx(bt, 40), 0.05, 2.2)
								local tw = aH:Create(br, _tw(bu, Enum.EasingStyle.Linear), { CFrame = bp })
								tw:Play()
								local bw = _F
								local bx = tw.Completed:Connect(function()
									bw = _T
								end)
								local by = a5() + bu + 0.15
								while not bw and a5() < by and not S.Unloaded do
									if not aA("AutoDungeon", _F) and not aA("AutoQueueRaid", _F) then
										_pc(tw.Cancel, tw)
										break
									end
									_tkw()
								end
								_pc(bx.Disconnect, bx)
								S.Dungeon.Moving = _F
								return _T
							else
								br.CFrame = bp
								return _T
							end
						end
						function ax.ComputeFarmCFrame(bp)
							if _tf(bp) ~= "Instance" or not bp:IsA("BasePart") then
								return nil
							end
							local bq = aA("FarmPosition", "Behind")
							local br = _tn(aA("FarmDistance", 6)) or 6
							if bq == "Above" then
								return _cf(bp.Position + _vn(0, br, 0), bp.Position)
							elseif bq == "Front" then
								return bp.CFrame * _cf(0, 0, -br)
							elseif bq == "Below" then
								return _cf(bp.Position - _vn(0, br, 0), bp.Position)
							end
							return bp.CFrame * _cf(0, 0, br)
						end
						function ax.CastNextSkill(bp)
							local bq = bp or ax.FindBestEnemy(aA("AttackRange", 35))
							if not bq then
								return _F
							end
							local br = ax.GetBossImmuneName() ~= nil
							local bs = #bn
							for _ = 1, bs do
								S.Dungeon.SkillCursor = (S.Dungeon.SkillCursor % bs) + 1
								local bt = bn[S.Dungeon.SkillCursor]
								local bu = bt.Name ~= "Ultimate"
								if aA(bt.Flag, bu) then
									if bt.Name == "Ultimate" and aA("UltimateOnVulnerable", _T) and br then
										continue
									end
									if av.FireSkillSlot(bt.Name, bt.Key) then
										S.Dungeon.LastSkillTickAt = a5()
										return _T, bt.Name
									end
								end
							end
							return _F
						end
						function ax.RunStep()
							if S.Unloaded or (an and an.Unloaded) then
								return "unloaded"
							end
							local bp = a7(aY)
							local bq = a8(aY)
							if not bp or not bq or bq.Health <= 0 then
								return "no_character"
							end
							local br = _tn(aA("LeaveAfterMinutes", 0)) or 0
							if br > 0 and (a5() - S.Dungeon.StartedAt) >= (br * 60) then
								av.FireLeaveRun()
								return "leave_timer_reached"
							end
							local bs = ax.GetTrialsState()
							local bt = _tn(aA("TrialsStopFloor", 0)) or 0
							if bs.isTrials and bt > 0 and bs.floor >= bt then
								if aA("AutoLeaveEnd", _F) then
									av.FireLeaveRun()
								end
								return "trials_stop_floor"
							end
							if aA("AutoAcceptBlessing", _F) then
								if ax.AcceptFateOffer() then
									return "accepted_blessing"
								end
							end
							local bu = a_()
							if aA("AutoVoteStart", _F) and bu and a9(bu, "StartVote", _F) then
								av.FireStartVote()
								return "start_vote"
							end
							if bu and a9(bu, "EndScreen", _F) then
								if aA("AutoLeaveEnd", _F) then
									av.FireLeaveRun()
									return "endscreen_leave"
								elseif aA("AutoReplay", _F) then
									av.FireReplayOrRetry()
									return "endscreen_replay"
								end
							end
							if aA("AutoCollectDrops", _F) then
								local bw = ax.CollectDrops()
								if bw > 0 then
									return "collected_drops"
								end
							end
							local bw = ax.FindBestEnemy(2000)
							if bw then
								S.Dungeon.CurrentTarget = bw
								local bx = a9(bw, "HumanoidRootPart", _F)
								if bx and bx:IsA("BasePart") then
									local by = ax.ComputeFarmCFrame(bx)
									if by then
										ax.MoveToCFrame(by)
									end
									av.FireBasicAttack(bw)
									if aA("AutoSkills", _F) then
										local bz = _tn(aA("SkillGap", 0.45)) or 0.45
										if (a5() - S.Dungeon.LastSkillTickAt) >= bz then
											ax.CastNextSkill(bw)
										end
									end
									return "attacking_enemy"
								end
							else
								S.Dungeon.CurrentTarget = nil
							end
							if aA("AutoBreakRubble", _T) then
								local bx = ax.FindRubbleBlocker()
								if bx then
									ax.MoveToCFrame(bx.CFrame * _cf(0, 0, 4))
									av.FireBasicAttack(bx)
									return "breaking_rubble"
								end
							end
							if aA("AutoPullLevers", _T) then
								local bx = ax.FindActiveLever()
								if bx and bx.Parent then
									local by = bx.Parent:IsA("BasePart") and bx.Parent
										or bx.Parent:FindFirstChildWhichIsA("BasePart")
									if by then
										ax.MoveToCFrame(by.CFrame * _cf(0, 2, 3))
										av.FirePrompt(bx)
										return "pulled_lever"
									end
								end
							end
							if aA("AutoNextArea", _F) then
								local bx = ax.ParseRoundProgress()
								if bx.enterArea then
									local by = ax.FindFloorMarker(bx.enterArea)
									local bz = by and ax.ResolveWorldPosition(by)
									if bz then
										ax.MoveToCFrame(_cf(bz + _vn(0, 3, 0)))
										return "moved_next_area"
									end
								elseif aA("AutoFloodFloors", _F) and bs.isTrials then
									local by = ax.GetFloorSpawnPosition(bs.floor + 1)
									if by then
										ax.MoveToCFrame(_cf(by + _vn(0, 3, 0)))
										return "flood_floor"
									end
								end
							end
							if aA("AutoUseElevator", _T) then
								local bx = ax.FindExitOrLiftPrompt()
								if bx and bx.Parent then
									local by = bx.Parent:IsA("BasePart") and bx.Parent
										or bx.Parent:FindFirstChildWhichIsA("BasePart")
									if by then
										ax.MoveToCFrame(by.CFrame * _cf(0, 2, 3))
										av.FirePrompt(bx)
										return "used_exit_lift"
									end
								end
							end
							return "idle"
						end
						function ax.GetRunStatus()
							local bp = ax.GetTrialsState()
							local bq, br, bs, bt = ax.GetShadowGateStatus()
							return {
								running = aA("AutoDungeon", _F),
								trials = bp,
								shadowGate = { left = bq, max = br, remaining = bs, label = bt },
								bossImmune = ax.GetBossImmuneName(),
								progress = ax.ParseRoundProgress(),
								enemyCount = #ax.CollectEnemies(),
							}
						end
						_tin(S.StepHooks, {
							name = "AnimeZero_DungeonExtStep",
							fn = function()
								if S.Unloaded or (an and an.Unloaded) then
									return
								end
								local t = a5()
								if aA("AutoSkills", _F) then
									local bp = _mx(0.15, _tn(aA("SkillGap", 0.45)) or 0.45)
									if (t - S.Dungeon.LastSkillTickAt) >= bp then
										local bq = _tn(aA("AttackRange", 35)) or 35
										local br = ax.FindBestEnemy(aA("AutoDungeon", _F) and 2000 or bq)
										if br then
											S.Dungeon.LastSkillTickAt = t
											ax.CastNextSkill(br)
										end
									end
								end
								if aA("AutoAcceptBlessing", _F) and (t - S.Dungeon.LastBlessTickAt) >= 0.45 then
									S.Dungeon.LastBlessTickAt = t
									ax.AcceptFateOffer()
								end
								if
									(aA("AutoLeaveEnd", _F) or (_tn(aA("LeaveAfterMinutes", 0)) or 0) > 0)
									and (t - S.Dungeon.LastStepAt) >= 1.0
								then
									S.Dungeon.LastStepAt = t
									local bp = _tn(aA("LeaveAfterMinutes", 0)) or 0
									if bp > 0 and (t - S.Dungeon.StartedAt) >= (bp * 60) then
										av.FireLeaveRun()
									elseif aA("AutoLeaveEnd", _F) then
										local bq = a_()
										if bq and a9(bq, "EndScreen", _F) then
											av.FireLeaveRun()
										end
									end
								end
								if S.Dungeon.TrafficLabel and (t - S.Dungeon.LastHudTickAt) >= 1.0 then
									S.Dungeon.LastHudTickAt = t
									_pc(function()
										S.Dungeon.TrafficLabel:SetText(
											_sf(
												"Traffic: %d events | BossImmune: %s",
												#bj,
												_ts(ax.GetBossImmuneName() or "None")
											)
										)
									end)
								end
							end,
						})
						local bp = ap.DungeonTab
						if bp and type(bp.AddGroupbox) == "function" then
							local bq = bp:AddGroupbox("Dungeon & Trials Config", "sliders")
							if bq then
								if a3("DungeonDifficulty") then
									aq.DungeonDifficulty = aq.DungeonDifficulty or "Easy"
									bq:AddDropdown("DungeonDifficulty", {
										Text = "Dungeon Difficulty",
										Values = { "Easy", "Medium", "Hard", "Nightmare" },
										Default = "Easy",
										Callback = function(br)
											local bs = av.UnwrapFirstKey(br)
											aq.DungeonDifficulty = _ts(bs or "Easy")
											S.Dungeon.DifficultyIndex = S.Dungeon.DifficultyMap[aq.DungeonDifficulty]
												or 1
										end,
									})
								end
								if a3("TrialsRoomMode") then
									aq.TrialsRoomMode = aq.TrialsRoomMode or "Next Room"
									bq:AddDropdown("TrialsRoomMode", {
										Text = "Trials Room Mode",
										Values = { "Next Room", "Fixed Room" },
										Default = "Next Room",
										Callback = function(br)
											local bs = av.UnwrapFirstKey(br)
											aq.TrialsRoomMode = _ts(bs or "Next Room")
										end,
									})
								end
								if a3("TrialsFixedRoom") then
									aq.TrialsFixedRoom = aq.TrialsFixedRoom or 1
									bq:AddSlider("TrialsFixedRoom", {
										Text = "Fixed Trials Room",
										Default = 1,
										Min = 1,
										Max = 100,
										Decimals = 0,
										Callback = function(v)
											aq.TrialsFixedRoom = _tn(v) or 1
										end,
									})
								end
								if a3("TrialsStopFloor") then
									aq.TrialsStopFloor = aq.TrialsStopFloor or 0
									bq:AddSlider("TrialsStopFloor", {
										Text = "Stop At Floor (0 = Off)",
										Default = 0,
										Min = 0,
										Max = 100,
										Decimals = 0,
										Callback = function(v)
											aq.TrialsStopFloor = _tn(v) or 0
										end,
									})
								end
								if a3("AutoNextArea") then
									aq.AutoNextArea = _F
									bq:AddToggle("AutoNextArea", {
										Text = "Auto Enter Next Area",
										Default = _F,
										Callback = function(br)
											aq.AutoNextArea = br == _T
										end,
									})
								end
								if a3("AutoFloodFloors") then
									aq.AutoFloodFloors = _F
									bq:AddToggle("AutoFloodFloors", {
										Text = "Auto Flood Floors",
										Default = _F,
										Callback = function(br)
											aq.AutoFloodFloors = br == _T
										end,
									})
								end
								if a3("AutoLeaveEnd") then
									aq.AutoLeaveEnd = _F
									bq:AddToggle("AutoLeaveEnd", {
										Text = "Auto Leave On EndScreen",
										Default = _F,
										Callback = function(br)
											aq.AutoLeaveEnd = br == _T
										end,
									})
								end
								if a3("LeaveAfterMinutes") then
									aq.LeaveAfterMinutes = 0
									bq:AddSlider("LeaveAfterMinutes", {
										Text = "Leave After Minutes (0 = Off)",
										Default = 0,
										Min = 0,
										Max = 180,
										Decimals = 0,
										Suffix = "m",
										Callback = function(v)
											aq.LeaveAfterMinutes = _tn(v) or 0
										end,
									})
								end
							end
							local br = bp:AddGroupbox("Combat, Skills & Blessings", "sword")
							if br then
								if a3("AttackRange") then
									aq.AttackRange = aq.AttackRange or 35
									br:AddSlider("AttackRange", {
										Text = "Kill Aura / Skill Range",
										Default = 35,
										Min = 10,
										Max = 150,
										Decimals = 0,
										Suffix = " studs",
										Callback = function(v)
											aq.AttackRange = _tn(v) or 35
										end,
									})
								end
								if a3("AutoSkills") then
									aq.AutoSkills = _F
									br:AddToggle("AutoSkills", {
										Text = "Auto Cast Skills",
										Default = _F,
										Callback = function(bs)
											aq.AutoSkills = bs == _T
										end,
									})
								end
								if a3("SkillGap") then
									aq.SkillGap = 0.45
									br:AddSlider("SkillGap", {
										Text = "Skill Rotation Delay",
										Default = 0.45,
										Min = 0.1,
										Max = 3.0,
										Decimals = 2,
										Suffix = "s",
										Callback = function(v)
											aq.SkillGap = _tn(v) or 0.45
										end,
									})
								end
								for bs, bt in _ip(bn) do
									if a3(bt.Flag) then
										local bu = bt.Name ~= "Ultimate"
										aq[bt.Flag] = bu
										br:AddToggle(bt.Flag, {
											Text = "Use " .. bt.Name,
											Default = bu,
											Callback = function(bw)
												aq[bt.Flag] = bw == _T
											end,
										})
									end
								end
								if a3("UltimateOnVulnerable") then
									aq.UltimateOnVulnerable = _T
									br:AddToggle("UltimateOnVulnerable", {
										Text = "Ultimate On Boss Vulnerable",
										Description = "Fires Ultimate immediately when BossBar IMMUNE clears",
										Default = _T,
										Callback = function(bs)
											aq.UltimateOnVulnerable = bs == _T
										end,
									})
								end
								if a3("SkipImmuneBoss") then
									aq.SkipImmuneBoss = _T
									br:AddToggle("SkipImmuneBoss", {
										Text = "Prioritize Non-Immune Targets",
										Default = _T,
										Callback = function(bs)
											aq.SkipImmuneBoss = bs == _T
										end,
									})
								end
								if a3("AutoAcceptBlessing") then
									aq.AutoAcceptBlessing = aq.AutoAcceptBlessing == _T
									br:AddToggle("AutoAcceptBlessing", {
										Text = "Auto Accept Fate / Blessings",
										Default = _F,
										Callback = function(bs)
											aq.AutoAcceptBlessing = bs == _T
										end,
									})
								end
								if a3("PreferredBlessings") then
									aq.PreferredBlessings = ""
									br:AddInput("PreferredBlessings", {
										Text = "Preferred Blessings",
										Placeholder = "Comma-separated names...",
										Callback = function(bs)
											aq.PreferredBlessings = _ts(bs or "")
											ax.UpdatePreferredBlessings(aq.PreferredBlessings)
										end,
									})
								end
								if a3("AutoCollectDrops") then
									aq.AutoCollectDrops = _F
									br:AddToggle("AutoCollectDrops", {
										Text = "Auto Collect Drops",
										Default = _F,
										Callback = function(bs)
											aq.AutoCollectDrops = bs == _T
										end,
									})
								end
							end
							local bs = bp:AddGroupbox("Hooks, Remotes & Diagnostics", "terminal")
							if bs then
								S.Dungeon.TrafficLabel = bs:AddLabel("Traffic: 0 events | BossImmune: None")
								if a3("AntiKick") then
									aq.AntiKick = _T
									bs:AddToggle("AntiKick", {
										Text = "Anti Client Kick (__namecall)",
										Default = _T,
										Callback = function(bt)
											aq.AntiKick = bt == _T
											if bt then
												aw.InstallNamecallHooks()
											end
										end,
									})
								end
								if a3("SuppressScriptErrors") then
									aq.SuppressScriptErrors = _F
									bs:AddToggle("SuppressScriptErrors", {
										Text = "Suppress ScriptContext Errors",
										Default = _F,
										Callback = function(bt)
											aq.SuppressScriptErrors = bt == _T
											if bt then
												local n = aw.DisableErrorConnections()
												a4("Hooks", _sf("Disabled %d error connections", n), 2.5, "Info")
											else
												aw.RestoreErrorConnections()
											end
										end,
									})
								end
								if a3("LogRemoteTraffic") then
									aq.LogRemoteTraffic = _T
									bs:AddToggle("LogRemoteTraffic", {
										Text = "Log Outgoing Remote Traffic",
										Default = _T,
										Callback = function(bt)
											aq.LogRemoteTraffic = bt == _T
										end,
									})
								end
								bs:AddButton({
									Text = "Scan Game Systems (GC)",
									Callback = function()
										local bt = aw.ScanGameSystems()
										a4(
											"GC Scanner",
											_sf(
												"Remotes: %d | Signals: %d | Modules: %d",
												bt.Remotes,
												bt.TableSignals,
												bt.Modules
											),
											3.5,
											"Info"
										)
									end,
								})
								bs:AddButton({
									Text = "Run One Dungeon Step",
									Callback = function()
										local bt = ax.RunStep()
										a4("Dungeon Step", "Result: " .. _ts(bt), 2.5, "Info")
									end,
								})
								bs:AddButton({
									Text = "Copy Remote Traffic Log",
									Callback = function()
										local bt = {}
										for _, bu in _ip(bj) do
											_tin(
												bt,
												_sf(
													"[%.2f] %s %s (%s) argc=%d",
													bu.ts,
													bu.dir,
													bu.name,
													bu.method,
													bu.argc
												)
											)
										end
										local bu = #bt > 0 and _tcc(bt, "\n") or "No traffic recorded"
										if au.SafeSetClipboard(bu) then
											a4("Traffic Log", "Copied " .. _ts(#bt) .. " entries", 2.5, "Success")
										else
											a4("Traffic Log", "Clipboard unavailable", 3, "Error")
										end
									end,
								})
							end
						end
					end
					az("InitCleanupGC", aw.CleanupStaleState)
					az("InitScanGC", aw.ScanGameSystems)
					az("InitNamecallHooks", aw.InstallNamecallHooks)
					az("InitRequireHook", aw.InstallRequireHook)
					az("InitLogWatcher", aw.InstallLogWatcher, "Zero")
					az("InitGuiServiceGuard", aw.InstallGuiServiceGuard)
					az("InitChattedHook", aw.InstallChattedHook)
					az("InitPlayerGuiWatchers", aw.InstallPlayerGuiWatchers)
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
					local S = am.S or {}
					local ap = am.State or {}
					local aq = am.Connections or {}
					local ar = am.Players or game:GetService("Players")
					local as = am.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local at = am.RunService or game:GetService("RunService")
					local au = am.TweenService or game:GetService("TweenService")
					local av = am.UserInputService or game:GetService("UserInputService")
					local aw = am.HttpService or game:GetService("HttpService")
					local ax = am.VirtualUser or game:GetService("VirtualUser")
					local ay = am.LocalPlayer or ar.LocalPlayer
					local az = am.safeCall
						or function(aA, fn, ...)
							local ok, aB = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:RaidExt] " .. _ts(aA) .. ": " .. _ts(aB))
							end
							return ok, aB
						end
					local aA = am.getFlag or function(aB, aC)
						if ap[aB] ~= nil then
							return ap[aB]
						end
						return aC
					end
					local aB = am.clearConnection
						or function(aC)
							local aD = aq[aC]
							if aD then
								_pc(function()
									aD:Disconnect()
								end)
								aq[aC] = nil
							end
						end
					local aC = am.getCharacter or function()
						return ay and ay.Character
					end
					local aD = am.getRoot
						or function(aE)
							local aF = aE or aC()
							return aF and aF:FindFirstChild("HumanoidRootPart")
						end
					local aE = am.getHumanoid
						or function(aF)
							local aG = aF or aC()
							return aG and aG:FindFirstChildOfClass("Humanoid")
						end
					local aF = am.fireMatchingRemote or function()
						return _F
					end
					local aG = am.moveToCFrame or function(cf)
						local aH = aD()
						if aH and cf then
							aH.CFrame = cf
						end
					end
					local aH = am.performAttack or function() end
					local aI = am.collectEnemies or function()
						return {}
					end
					local aJ = am.findNearestEnemy or function()
						return nil
					end
					S.StepHooks = S.StepHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					local aK = am.RaidTab or ao.RaidTab
					am.RaidExt = am.RaidExt or {}
					local aL = am.RaidExt
					local function aM(aN)
						local aO = an and an.Options
						local aP = an and an.Toggles
						return (not aO or aO[aN] == nil) and (not aP or aP[aN] == nil)
					end
					local function aN(aO)
						for k, v in _pr(aO) do
							if ap[k] == nil then
								ap[k] = v
							end
						end
					end
					local function aO(aP)
						local aQ = _rg(_G, aP)
						if aQ ~= nil then
							return aQ
						end
						local aR = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
						if type(aR) == "function" then
							local ok, aS = _pc(aR)
							if ok and type(aS) == "table" and aS[aP] ~= nil then
								return aS[aP]
							end
						end
						return nil
					end
					local function aP()
						local aQ = aO("request") or aO("http_request")
						if type(aQ) == "function" then
							return aQ
						end
						local aR = aO("syn")
						if type(aR) == "table" and type(aR.request) == "function" then
							return aR.request
						end
						local aS = aO("http")
						if type(aS) == "table" and type(aS.request) == "function" then
							return aS.request
						end
						return nil
					end
					local function aQ()
						local ok, aR = _pc(function()
							return game:GetService("VirtualInputManager")
						end)
						if ok then
							return aR
						end
						return nil
					end
					aN({
						AutoQueueRaid = _F,
						RaidDifficulty = "Normal",
						RaidMode = "Shadow Gate",
						AutoBossFarm = _F,
						RaidFarmPosition = "Behind",
						RaidFarmDistance = 7,
						RetreatOnImmune = _T,
						RetreatHealthPct = 28,
						AutoStartVote = _F,
						AutoEndAction = "None",
						AutoFateBlessing = _F,
						BlessingPriority = "Damage, Crit, Attack Speed, Cooldown, Health",
						RaidTrialsRoomMode = "Next Room",
						RaidTrialsTargetRoom = 25,
						RaidWebhookEnabled = _F,
						AutoDodgeAoE = _T,
						AoESafeMargin = 8,
						AoEDetectRadius = 60,
						AoESmoothMove = _T,
						AoEMoveSpeed = 140,
						AutoSkillRotation = _F,
						SkillCycleGap = 0.25,
						SkillOrderMode = "Priority",
						UltOnlyVulnerable = _T,
						ReadHudCooldowns = _T,
						SkillUseM1 = _T,
						SkillUse1 = _T,
						SkillUse2 = _T,
						SkillUse3 = _T,
						SkillUse4 = _T,
						SkillUseZ = _T,
						SkillUseX = _F,
						SkillUseC = _F,
						SkillUseV = _F,
						SkillUseUlt = _T,
						AutoSummon = _F,
						SummonBanner = "Standard",
						SummonBatch = "1x",
						SummonDelay = 1.2,
						AutoConvertGems = _F,
						KeepGemsAmount = 500,
						AutoTraitReroll = _F,
						TraitTargetChar = "",
						TraitTargetList = "Mythic, Monarch, Celestial, Sovereign",
						TraitPityTarget = "",
						AutoAllocateStats = _F,
						StatPrimary = "Attack",
						StatSecondary = "Crit",
						StatBatchSize = 5,
						AutoUpgradeMastery = _F,
						AutoRebirth = _F,
						RebirthMinLevel = 50,
						AutoClaimQuests = _F,
						AutoAcceptQuests = _F,
						AutoClaimAchievements = _F,
						AutoClaimSeasonPass = _F,
						AutoClaimDaily = _F,
						CodeInput = "",
						BulkCodesList = "",
						AutoCollectDrops = _F,
						AutoCraftAccessory = _F,
						CraftRecipeName = "",
						AutoEquipBest = _F,
						AutoSellItems = _F,
						SellMaxRarity = "Rare",
						KeepBestDuplicate = _T,
						ProtectLockedItems = _T,
						MinKeepPower = 0,
					})
					local aR = {}
					aL.Env = aR
					do
						local aS = {}
						local aT = 0
						local aU = 0
						local aV = nil
						local aW = _F
						local aX = nil
						local aY = nil
						local aZ = _F
						function aR.isPlayerAlive()
							local a0 = aC()
							if not a0 or not a0.Parent then
								return _F
							end
							local a1 = aE(a0)
							local a2 = aD(a0)
							return a1 ~= nil and a2 ~= nil and a1.Health > 0
						end
						function aR.getPlayerGui()
							if not ay then
								return nil
							end
							return ay:FindFirstChild("PlayerGui")
						end
						function aR.newRequestId()
							local ok, a0 = _pc(function()
								return aw:GenerateGUID(_F)
							end)
							if ok and type(a0) == "string" then
								return a0
							end
							return _ts(_mf(os.clock() * 100000)) .. "_" .. _ts(math.random(1000, 9999))
						end
						function aR.unwrapSignalValue(a0)
							if type(a0) == "table" then
								if type(a0.get) == "function" then
									local ok, a1 = _pc(a0.get, a0)
									if ok then
										return a1
									end
								end
								if a0.current ~= nil then
									return a0.current
								end
								if a0.Value ~= nil then
									return a0.Value
								end
							end
							return a0
						end
						function aR.toNumber(a0, a1)
							local a2 = aR.unwrapSignalValue(a0)
							local a3 = _tn(a2)
							if a3 ~= nil then
								return a3
							end
							return a1 or 0
						end
						function aR.scanGameModules()
							if aZ then
								return
							end
							aZ = _T
							if not as then
								return
							end
							for _, a0 in _ip(as:GetDescendants()) do
								if a0:IsA("ModuleScript") then
									local a1 = a0.Name:lower()
									if not aX and (a1:find("character", 1, _T) or a1 == "characters") then
										local ok, a2 = _pc(require, a0)
										if ok and type(a2) == "table" then
											if a2.charactersByName or a2.Characters then
												aX = a2
											elseif type(next(a2)) == "string" then
												local _, a3 = next(a2)
												if type(a3) == "table" and (a3.displayName or a3.Name or a3.Rarity) then
													aX = { charactersByName = a2 }
												end
											end
										end
									elseif
										not aY and (a1:find("accessorycraft", 1, _T) or a1:find("craftconfig", 1, _T))
									then
										local ok, a2 = _pc(require, a0)
										if ok and type(a2) == "table" then
											aY = a2
										end
									elseif
										not aW
										and (
											a1:find("account", 1, _T)
											or a1:find("playerdata", 1, _T)
											or a1:find("datastore", 1, _T)
										)
									then
										local ok, a2 = _pc(require, a0)
										if
											ok
											and type(a2) == "table"
											and type(a2.getLocalPlayerAccount) == "function"
										then
											aV = a2
											aW = _T
										end
									end
								end
							end
						end
						function aR.getAccountModule()
							if not aW then
								aR.scanGameModules()
								aW = _T
							end
							return aV
						end
						function aR.getAccountRoot()
							local a0 = aR.getAccountModule()
							if a0 and type(a0.getLocalPlayerAccount) == "function" then
								local ok, a1 = _pc(a0.getLocalPlayerAccount)
								if ok and type(a1) == "table" then
									if type(a1.root) == "table" then
										return a1.root
									end
									return a1
								end
							end
							if ay then
								local a1 = ay:FindFirstChild("Data") or ay:FindFirstChild("PlayerData")
								if a1 then
									return a1
								end
							end
							return nil
						end
						function aR.getCharactersConfig()
							if not aZ then
								aR.scanGameModules()
							end
							return aX
						end
						function aR.getCraftConfig()
							if not aZ then
								aR.scanGameModules()
							end
							return aY
						end
						function aR.getCharacterDisplayName(a0)
							local a1 = aR.getCharactersConfig()
							if a1 and type(a1.charactersByName) == "table" then
								local a2 = a1.charactersByName[a0]
								if
									type(a2) == "table"
									and type(a2.displayName) == "string"
									and a2.displayName ~= ""
								then
									return a2.displayName
								end
							end
							return _ts(a0 or "")
						end
						function aR.getPlayerLevel()
							if not ay then
								return 0
							end
							local ls = ay:FindFirstChild("leaderstats")
							if ls then
								local a0 = ls:FindFirstChild("Level") or ls:FindFirstChild("Lvl")
								if a0 and a0:IsA("ValueBase") then
									return _tn(a0.Value) or 0
								end
							end
							local a0 = ay:GetAttribute("Level")
							if a0 ~= nil then
								return _tn(a0) or 0
							end
							local a1 = aR.getAccountRoot()
							if type(a1) == "table" and a1.level ~= nil then
								return aR.toNumber(a1.level, 0)
							end
							return 0
						end
						function aR.getCurrency(a0)
							local a1 = aR.getAccountRoot()
							if type(a1) == "table" and type(a1.currencies) == "table" then
								local v = a1.currencies[a0]
								if v ~= nil then
									return aR.toNumber(v, 0)
								end
							elseif _tf(a1) == "Instance" then
								local a2 = a1:FindFirstChild("Currencies") or a1:FindFirstChild("currencies") or a1
								local a3 = a2 and a2:FindFirstChild(a0)
								if a3 and a3:IsA("ValueBase") then
									return _tn(a3.Value) or 0
								end
							end
							if ay then
								local a2 = ay:GetAttribute(a0)
								if a2 ~= nil then
									return _tn(a2) or 0
								end
								local ls = ay:FindFirstChild("leaderstats")
								if ls then
									for _, a3 in _ip(ls:GetChildren()) do
										if a3:IsA("ValueBase") and a3.Name:lower() == a0:lower() then
											return _tn(a3.Value) or 0
										end
									end
								end
							end
							return 0
						end
						function aR.refreshRemoteCache(a0)
							local a1 = os.clock()
							if not a0 and (a1 - aT) < 10 and next(aS) ~= nil then
								return
							end
							aT = a1
							table.clear(aS)
							if not as then
								return
							end
							for _, a2 in _ip(as:GetDescendants()) do
								if
									a2:IsA("RemoteEvent")
									or a2:IsA("RemoteFunction")
									or a2:IsA("UnreliableRemoteEvent")
								then
									aS[a2.Name] = a2
									aS[a2.Name:lower()] = a2
								end
							end
						end
						function aR.findRemote(a0, a1)
							aR.refreshRemoteCache(_F)
							if type(a0) == "table" then
								for _, a2 in _ip(a0) do
									local a3 = aS[a2] or aS[a2:lower()]
									if a3 then
										return a3
									end
								end
							elseif type(a0) == "string" then
								local a2 = aS[a0] or aS[a0:lower()]
								if a2 then
									return a2
								end
							end
							if type(a1) == "table" then
								for a2, a3 in _pr(aS) do
									if type(a2) == "string" then
										for _, kw in _ip(a1) do
											if a2:find(kw:lower(), 1, _T) then
												return a3
											end
										end
									end
								end
							end
							return nil
						end
						function aR.dispatchRemote(a0, ...)
							if not a0 then
								return _F, nil
							end
							local a1 = table.pack(...)
							if type(a0) == "table" and type(a0.fire) == "function" then
								return az("RemoteFireTable", function()
									return a0:fire(table.unpack(a1, 1, a1.n))
								end)
							end
							if _tf(a0) == "Instance" then
								if a0:IsA("RemoteEvent") or a0:IsA("UnreliableRemoteEvent") then
									return az("Fire:" .. a0.Name, function()
										a0:FireServer(table.unpack(a1, 1, a1.n))
										return _T
									end)
								elseif a0:IsA("RemoteFunction") then
									return az("Invoke:" .. a0.Name, function()
										return a0:InvokeServer(table.unpack(a1, 1, a1.n))
									end)
								end
							end
							return _F, nil
						end
						function aR.fireFirstRemote(a0, a1, ...)
							local a2 = aR.findRemote(a0, a1)
							if a2 then
								return aR.dispatchRemote(a2, ...)
							end
							if type(a1) == "table" and #a1 > 0 then
								local a3 = aF(a1, ...)
								return a3, nil
							end
							return _F, nil
						end
						function aR.triggerPrompt(a0)
							if not a0 or not a0.Parent or not a0:IsA("ProximityPrompt") or not a0.Enabled then
								return _F
							end
							local a1 = aO("fireproximityprompt")
							if type(a1) == "function" then
								local ok = az("FirePrompt", a1, a0)
								if ok then
									return _T
								end
							end
							local a2 = az("InputHoldPrompt", function()
								a0:InputHoldBegin()
								_tkw(_mn(0.15, (a0.HoldDuration or 0) + 0.05))
								a0:InputHoldEnd()
							end)
							return a2
						end
						function aR.triggerGuiButton(a0)
							if not a0 or not a0.Parent then
								return _F
							end
							local a1 = aO("getconnections")
							if type(a1) == "function" then
								for _, a2 in _ip({ "Activated", "MouseButton1Click" }) do
									local a3, a4 = _pc(function()
										return a0[a2]
									end)
									if a3 and a4 then
										local a5, a6 = _pc(a1, a4)
										if a5 and type(a6) == "table" and #a6 > 0 then
											for _, a7 in _ip(a6) do
												_pc(function()
													if type(a7.Fire) == "function" then
														a7:Fire()
													elseif type(a7.Function) == "function" then
														a7.Function()
													end
												end)
											end
											return _T
										end
									end
								end
							end
							local a2 = aO("firesignal")
							if type(a2) == "function" then
								local a3, a4 = _pc(function()
									return a0.MouseButton1Click
								end)
								if a3 and a4 then
									local ok = _pc(a2, a4)
									if ok then
										return _T
									end
								end
							end
							return _F
						end
						function aR.getRunMode()
							local a0 = workspace:GetAttribute("Mode")
							if type(a0) == "string" and a0 ~= "" then
								return a0:lower()
							end
							local a1 = workspace:FindFirstChild("Systems")
							if a1 and a1:FindFirstChild("QuqueRooms") then
								return "lobby"
							end
							return "run"
						end
						function aR.isInLobby()
							local a0 = aR.getRunMode()
							if a0 == "lobby" then
								return _T
							end
							local a1 = workspace:FindFirstChild("Systems")
							if a1 and a1:FindFirstChild("QuqueRooms") then
								return _T
							end
							return _F
						end
						function aR.sendWebhook(a0, a1, a2, a3)
							if not aA("RaidWebhookEnabled", _F) then
								return _F
							end
							local a4 = _ts(aA("WebhookUrl", "") or "")
							if a4 == "" or not a4:match("^https?://") then
								return _F
							end
							local a5 = os.clock()
							if (a5 - aU) < 2.0 then
								return _F
							end
							aU = a5
							local a6 = aP()
							if not a6 then
								return _F
							end
							local a7 = {
								username = "Katalyst | Anime Zero",
								embeds = {
									{
										title = _ts(a0 or "Notice") .. " — " .. _ts(a1 or ""),
										description = _ts(a2 or ""),
										color = _tn(a3) or 5793266,
										footer = {
											text = (ay and ay.Name or "Player") .. " • Place " .. _ts(game.PlaceId),
										},
									},
								},
							}
							local a8, a9 = _pc(function()
								return aw:JSONEncode(a7)
							end)
							if not a8 then
								return _F
							end
							return az("WebhookPost", function()
								a6({ Url = a4, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = a9 })
							end)
						end
						function aR.getPingMs()
							local ok, a0 = _pc(function()
								return game:GetService("Stats")
							end)
							if ok and a0 then
								local a1 = a0:FindFirstChild("Network")
								local a2 = a1 and a1:FindFirstChild("ServerStatsItem")
								local a3 = a2 and a2:FindFirstChild("Data Ping")
								if a3 then
									local a4, a5 = _pc(function()
										return a3:GetValue()
									end)
									if a4 and _tn(a5) then
										return _mf(_tn(a5))
									end
								end
							end
							return 0
						end
					end
					local aS = {}
					local aT = {}
					aL.Queue = aS
					aL.Boss = aT
					do
						local aU = { Easy = 1, Normal = 2, Medium = 2, Hard = 3, Nightmare = 4 }
						local aV = {}
						local aW = nil
						local aX = nil
						local aY = _F
						local aZ = nil
						local a0 = nil
						local a1 = 0
						local a2 = 0
						local a3 = 0
						local a4 = 0
						local a5 = {}
						function aS.getDifficultyIndex(a6)
							local a7 = _ts(a6 or aA("RaidDifficulty", "Normal"))
							return aU[a7] or 2
						end
						function aS.getShadowGateAttempts()
							if not ay then
								return 0, 0, 0
							end
							local a6 = _tn(ay:GetAttribute("RaidLeft_sololevelingraid")) or 0
							local a7 = _tn(ay:GetAttribute("RaidMax_sololevelingraid")) or 0
							local a8 = _tn(ay:GetAttribute("RaidRefillAt_sololevelingraid")) or 0
							local a9 = _mx(0, a8 - workspace:GetServerTimeNow())
							return a6, a7, a9
						end
						function aS.formatShadowGateStatus()
							local a6, a7, a8 = aS.getShadowGateAttempts()
							if a6 <= 0 and a8 > 0 then
								return _sf("Shadow Gate: 0/%d, refills in %dm", a7, math.ceil(a8 / 60))
							end
							return _sf("Shadow Gate: %d/%d attempts", a6, a7)
						end
						function aS.checkShadowGateWebhook()
							local a6, a7, a8 = aS.getShadowGateAttempts()
							if aW == nil then
								aW = a6
								return
							end
							if a6 <= 0 and aW > 0 then
								aR.sendWebhook(
									"Raids",
									"Out Of Shadow Gate Attempts",
									_sf("0/%d left (refills in %dm)", a7, math.ceil(a8 / 60)),
									15680580
								)
							elseif a6 > aW then
								aR.sendWebhook(
									"Raids",
									"Shadow Gate Refilled",
									_sf("%d/%d attempts available", a6, a7),
									2278750
								)
							end
							aW = a6
						end
						function aS.getBestTrialsRoom()
							local a6 = aR.getAccountRoot()
							local a7 = 1
							if type(a6) == "table" and type(a6.Season) == "table" and a6.Season.Id then
								a7 = a6.Season.Id
							end
							local a8 = type(a6) == "table" and a6.state and a6.state.achievements
							if type(a8) == "table" then
								for _, a9 in _pr(a8) do
									if type(a9) == "table" and type(a9.get) == "function" then
										local ok, a_ = _pc(a9.get, a9, ("trials.s%s.room"):format(_ts(a7)))
										if ok and a_ ~= nil then
											return aR.toNumber(a_, 0)
										end
									end
								end
							end
							return 0
						end
						function aS.getNextTrialsRoom()
							local a6 = aS.getBestTrialsRoom()
							local a7 = a6 + 1
							local a8 = _ts(aA("RaidTrialsRoomMode", "Next Room"))
							if a8 == "Fixed Room" then
								local a9 = _tn(aA("RaidTrialsTargetRoom", 25)) or 25
								return _mn(a9, a7)
							end
							return a7
						end
						function aS.formatTrialsStatus()
							if workspace:GetAttribute("Mode") == "trials" then
								local fl = _ts(workspace:GetAttribute("TrialsFloor") or "?")
								local rm = _ts(workspace:GetAttribute("TrialsRoom") or "?")
								return _sf("Trials: Floor %s  Room %s", fl, rm)
							end
							local a6 = aS.getBestTrialsRoom()
							if a6 > 0 then
								return _sf("Trials: Lobby (Best room %d)", a6)
							end
							return "Trials: Not a Trials run"
						end
						function aS.findOpenQueueRoom()
							local a6 = workspace:FindFirstChild("Systems")
							local a7 = a6 and a6:FindFirstChild("QuqueRooms")
							if not a7 then
								return nil
							end
							local a8 = os.clock()
							for _, a9 in _ip(a7:GetChildren()) do
								local cd = aV[a9]
								if not cd or a8 > cd then
									local a_ = a9:FindFirstChild("JoinHitbox")
									local ba = a9:FindFirstChild("Title", _T)
									if a_ and a_:IsA("BasePart") then
										if not ba or (ba:IsA("TextLabel") and ba.Text == "Start Here") then
											return a9, a_
										end
									end
								end
							end
							return nil
						end
						function aS.stepAutoQueue()
							if not aA("AutoQueueRaid", _F) then
								return _F
							end
							if not aR.isInLobby() then
								return _F
							end
							local a6 = os.clock()
							if (a6 - a4) < 1.25 then
								return _F
							end
							local a7 = _ts(aA("RaidMode", "Shadow Gate"))
							if a7 == "Shadow Gate" then
								local a8, a9 = aS.getShadowGateAttempts()
								if a9 > 0 and a8 <= 0 then
									return _F
								end
							end
							local a8, a9 = aS.findOpenQueueRoom()
							if a8 and a9 then
								a4 = a6
								aV[a8] = a6 + 8.0
								aG(a9.CFrame)
								local a_ = aS.getDifficultyIndex()
								aR.fireFirstRemote(
									{ "createRoom", "joinQueue", "selectDifficulty", "setDifficulty", "startQueue" },
									{ "queue", "difficulty", "raid" },
									{ mode = a7, difficulty = a_, room = a7 == "Trials" and aS.getNextTrialsRoom()
										or nil }
								)
								return _T
							end
							return _F
						end
						function aS.parseRoundAreaInfo()
							local pg = aR.getPlayerGui()
							local a6 = pg and pg:FindFirstChild("RoundHUD")
							if not a6 then
								return nil
							end
							local a7 = {}
							for _, a8 in _ip(a6:GetDescendants()) do
								if a8:IsA("TextLabel") and a8.Text ~= "" then
									_tin(a7, a8.Text)
								end
							end
							local a8 = _tcc(a7, " / ")
							local a9 = _tn(a8:match("Enter area (%d+)/"))
							local a_ = _tn(a8:match("Area (%d+)/"))
							local ba = _tn(a8:match("(%d+) left"))
							return { text = a8, enterArea = a9, area = a_, enemiesLeft = ba }
						end
						function aS.findTrialsFloorPrompt(a6)
							local a7 = workspace:FindFirstChild("World")
							local a8 = a7 and a7:FindFirstChild("Markers")
							if not a8 then
								return nil
							end
							local a9 = _tn(a8:GetAttribute("FloodFloors"))
							if (a9 and a6 > a9) or (not a9 and a6 > 11) then
								return a8:FindFirstChild("Dyyp")
							end
							return a8:FindFirstChild("Floor" .. _ts(a6))
						end
						function aS.stepRunAutomation()
							if aR.isInLobby() then
								return
							end
							local a6 = os.clock()
							local pg = aR.getPlayerGui()
							if aA("AutoStartVote", _F) and (a6 - a1) > 1.2 then
								if pg and pg:FindFirstChild("StartVote") then
									a1 = a6
									aR.fireFirstRemote({ "startVote" }, { "vote", "start" })
								end
							end
							local a7 = _ts(aA("AutoEndAction", "None"))
							if a7 ~= "None" and (a6 - a2) > 1.5 then
								local a8 = pg and pg:FindFirstChild("EndScreen")
								if a8 then
									local a9 = a8:FindFirstChild(a7, _T)
									local a_ = a9 and (a9:FindFirstChild("Button") or a9)
									if a_ and (not a9:IsA("GuiObject") or a9.Visible) then
										a2 = a6
										if not aR.triggerGuiButton(a_) then
											aR.fireFirstRemote(
												{ a7:lower(), "replay", "next", "leave" },
												{ a7:lower(), "replay" }
											)
										end
									elseif a7 == "Replay" then
										a2 = a6
										aR.fireFirstRemote({ "replay", "again", "retry" }, { "replay", "retry" })
									end
								end
							end
							if aA("AutoFateBlessing", _F) and ay and (a6 - a3) > 1.5 then
								local a8 = ay:GetAttribute("FateOffer")
								if type(a8) == "string" and a8 ~= "" then
									a3 = a6
									local a9 = _ts(aA("BlessingPriority", ""))
									local a_ = {}
									for ba in string.gmatch(a9, "[^,]+") do
										local bc = ba:match("^%s*(.-)%s*$")
										if bc ~= "" then
											a_[bc:lower()] = _T
										end
									end
									aR.fireFirstRemote(
										{ "acceptBlessing", "pickBlessing", "fateOffer", "chooseBlessing" },
										{ "bless", "fate" },
										{ offer = a8, priority = a_ }
									)
								end
							end
						end
						function aT.onVulnerable(fn)
							if type(fn) == "function" then
								_tin(a5, fn)
							end
						end
						function aT.inspectBossBar()
							local pg = aR.getPlayerGui()
							local a6 = pg and pg:FindFirstChild("BossBar")
							if not a6 then
								return _F, nil
							end
							local a7 = _F
							local a8, a9 = _pc(function()
								return a6.Enabled
							end)
							a7 = a8 and a9 == _T
							if not a7 then
								return _F, nil
							end
							local a_ = a6:FindFirstChild("Header", _T)
							if not a_ then
								return _F, nil
							end
							local ba = a_:FindFirstChild("Tag")
							local bc = a_:FindFirstChild("Title")
							local bd = (bc and bc:IsA("TextLabel") and bc.Text ~= "") and bc.Text or nil
							local be = _F
							if ba and ba:IsA("TextLabel") and ba.Visible then
								be = _ts(ba.Text):find("IMMUNE", 1, _T) ~= nil
							end
							return be, bd
						end
						function aT.syncBossBarWatcher()
							local pg = aR.getPlayerGui()
							local a6 = pg and pg:FindFirstChild("BossBar")
							local a7 = a6 and a6:FindFirstChild("Header", _T)
							local a8 = a7 and a7:FindFirstChild("Tag")
							if a8 and a8 ~= aX then
								aB("BossBarTagVisible")
								aB("BossBarTagText")
								aX = a8
								local function a9()
									local a_, ba = aT.inspectBossBar()
									if aY and not a_ then
										for _, cb in _ip(a5) do
											az("BossVulnerableCB", cb, ba)
										end
									end
									aY = a_
									aZ = a_ and ba or nil
								end
								aq.BossBarTagVisible = a8:GetPropertyChangedSignal("Visible"):Connect(a9)
								aq.BossBarTagText = a8:GetPropertyChangedSignal("Text"):Connect(a9)
								a9()
							else
								local a9, a_ = aT.inspectBossBar()
								if aY and not a9 then
									for _, cb in _ip(a5) do
										az("BossVulnerableCB", cb, a_)
									end
								end
								aY = a9
								aZ = a9 and a_ or nil
							end
						end
						function aT.isBossImmune()
							local a6 = aT.inspectBossBar()
							return a6
						end
						function aT.getImmuneBossName()
							return aZ
						end
						function aT.isBossModel(a6)
							if not a6 or not a6:IsA("Model") then
								return _F
							end
							if a6:GetAttribute("IsBoss") == _T or a6:GetAttribute("Boss") == _T then
								return _T
							end
							local a7 = a6.Name:lower()
							if
								a7:find("boss", 1, _T)
								or a7:find("raid", 1, _T)
								or a7:find("monarch", 1, _T)
								or a7:find("overlord", 1, _T)
								or a7:find("king", 1, _T)
							then
								return _T
							end
							local a8 = a6:FindFirstChildOfClass("Humanoid")
							if a8 and a8.MaxHealth >= 5000 then
								return _T
							end
							local _, a9 = aT.inspectBossBar()
							if a9 and a7:find(a9:lower(), 1, _T) then
								return _T
							end
							return _F
						end
						function aT.findBestBossOrTarget()
							local a6 = aD()
							if not a6 then
								return nil
							end
							local a7 = aI()
							local a8, a9 = nil, -math.huge
							local _, a_ = aT.inspectBossBar()
							for _, ba in _ip(a7) do
								local bc = ba:FindFirstChild("HumanoidRootPart")
								local bd = ba:FindFirstChildOfClass("Humanoid")
								if bc and bd and bd.Health > 0 then
									local be = (bc.Position - a6.Position).Magnitude
									local bf = aT.isBossModel(ba)
									local bh = (a_ and ba.Name:lower():find(a_:lower(), 1, _T)) and 50000 or 0
									local bi = bf and 10000 or 0
									local bj = bi + bh + _mn(bd.MaxHealth, 5000) - be * 2
									if bj > a9 then
										a9 = bj
										a8 = ba
									end
								end
							end
							a0 = a8
							return a8
						end
						function aT.getActiveBoss()
							if a0 and a0.Parent then
								local a6 = a0:FindFirstChildOfClass("Humanoid")
								if a6 and a6.Health > 0 then
									return a0
								end
							end
							return aT.findBestBossOrTarget()
						end
						function aT.formatBossStatus()
							local a6, a7 = aT.inspectBossBar()
							if a7 then
								return _sf("Boss: %s (%s)", a7, a6 and "IMMUNE" or "VULNERABLE")
							end
							local a8 = a0
							if a8 and a8.Parent then
								local a9 = a8:FindFirstChildOfClass("Humanoid")
								if a9 and a9.Health > 0 then
									return _sf("Target: %s (%d HP)", a8.Name, _mf(a9.Health))
								end
							end
							return "Boss: None active"
						end
						function aT.reset()
							table.clear(aV)
							table.clear(a5)
							aX = nil
							aY = _F
							aZ = nil
							a0 = nil
							aB("BossBarTagVisible")
							aB("BossBarTagText")
						end
					end
					local aU = {}
					aL.AoE = aU
					do
						local aV = {}
						local aW = 0
						local aX = 0
						local aY = 0
						local aZ = {
							"aoe",
							"telegraph",
							"warning",
							"danger",
							"indicator",
							"hazard",
							"slam",
							"meteor",
							"laser",
							"beam",
							"shockwave",
							"blast",
							"redzone",
							"hitmarker",
							"ring",
							"circle",
							"strike",
							"explosion",
							"eruption",
						}
						local function a0(a1)
							local a2 = a1:lower()
							for _, kw in _ip(aZ) do
								if a2:find(kw, 1, _T) then
									return _T
								end
							end
							return _F
						end
						local function a1(a2)
							if _tf(a2) ~= "Color3" then
								return _F
							end
							if a2.R >= 0.72 and a2.G <= 0.42 and a2.B <= 0.42 then
								return _T
							end
							if a2.R >= 0.85 and a2.G >= 0.25 and a2.G <= 0.55 and a2.B <= 0.2 then
								return _T
							end
							return _F
						end
						local function a2(a3)
							local a4 = aC()
							if a4 and a3:IsDescendantOf(a4) then
								return _T
							end
							for _, a5 in _ip(ar:GetPlayers()) do
								if a5.Character and a3:IsDescendantOf(a5.Character) then
									return _T
								end
							end
							return _F
						end
						local function a3(a4, a5, a6)
							if not a4 or not a4.Parent or not a4:IsA("BasePart") then
								return nil
							end
							if a4.Transparency >= 0.96 then
								return nil
							end
							if a2(a4) then
								return nil
							end
							local a7 = (a4.Position - a5).Magnitude
							if a7 > a6 then
								return nil
							end
							local a8 = a4:GetAttribute("IsAoE") == _T
								or a4:GetAttribute("Telegraph") == _T
								or a0(a4.Name)
								or (a4.Parent and a0(a4.Parent.Name))
							if not a8 then
								if a4.Material == Enum.Material.Neon and a1(a4.Color) and not a4.CanCollide then
									a8 = _T
								end
							end
							if not a8 then
								return nil
							end
							local sz = a4.Size
							local a9 = _mx(sz.X, sz.Z) * 0.5
							if a9 < 2.5 then
								a9 = 4
							end
							return {
								part = a4,
								pos = a4.Position,
								cframe = a4.CFrame,
								size = sz,
								radius = _mn(a9, 85),
								isLine = (sz.Z > sz.X * 2.2) or (sz.X > sz.Z * 2.2),
							}
						end
						function aU.scanHazards(a4)
							local a5 = os.clock()
							if not a4 and (a5 - aW) < 0.08 then
								return aV
							end
							aW = a5
							table.clear(aV)
							local a6 = aD()
							if not a6 then
								return aV
							end
							local a7 = a6.Position
							local a8 = _tn(aA("AoEDetectRadius", 60)) or 60
							local a9 = workspace:FindFirstChild("World")
							local a_ = {
								workspace:FindFirstChild("Effects"),
								workspace:FindFirstChild("VFX"),
								workspace:FindFirstChild("Telegraphs"),
								workspace:FindFirstChild("AoE"),
								workspace:FindFirstChild("Debris"),
								a9 and a9:FindFirstChild("Effects"),
								a9 and a9:FindFirstChild("Markers"),
								a9 and a9:FindFirstChild("Telegraphs"),
							}
							local ba = {}
							for _, bc in _ip(a_) do
								if bc then
									for _, bd in _ip(bc:GetDescendants()) do
										if not ba[bd] and bd:IsA("BasePart") then
											ba[bd] = _T
											local hz = a3(bd, a7, a8)
											if hz then
												_tin(aV, hz)
											end
										end
									end
								end
							end
							return aV
						end
						function aU.isPointInHazard(a4, hz, a5)
							local a6 = a5 or 3
							local dx = a4.X - hz.pos.X
							local dz = a4.Z - hz.pos.Z
							local dy = _ma(a4.Y - hz.pos.Y)
							if dy > _mx(14, hz.size.Y + 6) then
								return _F
							end
							if hz.isLine and hz.cframe then
								local a7 = hz.cframe:PointToObjectSpace(a4)
								local a8 = hz.size.X * 0.5 + a6
								local a9 = hz.size.Z * 0.5 + a6
								return _ma(a7.X) <= a8 and _ma(a7.Z) <= a9
							end
							return (dx * dx + dz * dz) <= ((hz.radius + a6) * (hz.radius + a6))
						end
						function aU.isPointSafe(a4, a5, a6)
							for _, hz in _ip(a5) do
								if aU.isPointInHazard(a4, hz, a6) then
									return _F
								end
							end
							return _T
						end
						function aU.hasGroundBelow(a4)
							local ok, a5 = _pc(function()
								local a6 = _RP.new()
								a6.FilterType = Enum.RaycastFilterType.Exclude
								local a7 = aC()
								if a7 then
									a6.FilterDescendantsInstances = { a7 }
								end
								return workspace:Raycast(a4 + _vn(0, 6, 0), _vn(0, -45, 0), a6)
							end)
							return ok and a5 ~= nil
						end
						function aU.computeDesiredCFrame(a4, dt)
							local a5 = aD()
							if not a5 then
								return nil, _F
							end
							local a6 = aA("AutoDodgeAoE", _T) and aU.scanHazards(_F) or {}
							local a7 = _tn(aA("AoESafeMargin", 8)) or 8
							local a8 = _tn(aA("RaidFarmDistance", 7)) or 7
							local a9 = _ts(aA("RaidFarmPosition", "Behind"))
							local a_ = aE()
							local ba = a_
								and a_.MaxHealth > 0
								and ((a_.Health / a_.MaxHealth) * 100) <= (_tn(aA("RetreatHealthPct", 28)) or 28)
							local bc = aA("RetreatOnImmune", _T) and aT.isBossImmune()
							local bd = a4 and a4:FindFirstChild("HumanoidRootPart")
							local be = bd and bd.Position or a5.Position
							local bf = bd and bd.Position or (a5.Position + a5.CFrame.LookVector * 5)
							if (ba or bc) and bd then
								local bh = (a5.Position - bd.Position)
								local bi = _vn(bh.X, 0, bh.Z)
								if bi.Magnitude < 0.5 then
									bi = -bd.CFrame.LookVector
								end
								local bj = _mx(a8 + 22, 28)
								local bk = _vn(bd.Position.X, a5.Position.Y, bd.Position.Z) + bi.Unit * bj
								if aU.isPointSafe(bk, a6, a7) and aU.hasGroundBelow(bk) then
									return _cf(bk, bf), _T
								end
							end
							local bh
							if bd then
								if a9 == "Above" then
									bh = bd.Position + _vn(0, _mx(a8, 8), 0)
								elseif a9 == "Orbit" then
									aY = (aY + (dt or 0.1) * 2.4) % (math.pi * 2)
									bh = bd.Position + _vn(math.cos(aY) * a8, 1.5, math.sin(aY) * a8)
								else
									bh = (bd.CFrame * _cf(0, 0, a8)).Position
								end
							else
								bh = a5.Position
							end
							if aU.isPointSafe(bh, a6, a7 * 0.5) then
								return _cf(bh, bf), _F
							end
							local bi = nil
							local bj = math.huge
							for _, bk in _ip({ a8, a8 + a7, a8 + a7 * 2, a8 + a7 * 3 }) do
								for bl = 0, 11 do
									local bm = (bl / 12) * math.pi * 2
									local bn = _vn(be.X + math.cos(bm) * bk, be.Y + 1.5, be.Z + math.sin(bm) * bk)
									if aU.isPointSafe(bn, a6, a7 * 0.5) and aU.hasGroundBelow(bn) then
										local bo = (bn - a5.Position).Magnitude + _ma(bk - a8) * 0.4
										if bo < bj then
											bj = bo
											bi = bn
										end
									end
								end
								if bi then
									break
								end
							end
							if bi then
								return _cf(bi, bf), _T
							end
							local bk = bh + _vn(0, 16, 0)
							return _cf(bk, bf), _T
						end
						function aU.moveToward(a4, dt)
							local a5 = aD()
							if not a5 or not a4 then
								return
							end
							local a6 = a4.Position - a5.Position
							local a7 = a6.Magnitude
							if a7 < 0.6 then
								a5.CFrame = _cf(
									a5.Position,
									_vn(a4.LookVector.X + a5.Position.X, a5.Position.Y, a4.LookVector.Z + a5.Position.Z)
								)
								return
							end
							if aA("AoESmoothMove", _T) and a7 > 2.5 then
								local a8 = _tn(aA("AoEMoveSpeed", 140)) or 140
								local a9 = _mn(a7, a8 * _mx(dt or 0.05, 0.016))
								local a_ = a5.Position + a6.Unit * a9
								a5.CFrame = _cf(a_, a_ + a4.LookVector)
								a5.AssemblyLinearVelocity = _V3.zero
							else
								a5.CFrame = a4
								a5.AssemblyLinearVelocity = _V3.zero
							end
						end
						function aU.stepBossCombat(dt)
							if not aA("AutoBossFarm", _F) then
								return
							end
							if aR.isInLobby() or not aR.isPlayerAlive() then
								return
							end
							local a4 = os.clock()
							local a5 = aT.findBestBossOrTarget()
							if not a5 then
								if am.findRubbleBlocker then
									local a6 = am.findRubbleBlocker()
									if a6 then
										aU.moveToward(a6.CFrame * _cf(0, 0, 4), dt)
										aH()
										return
									end
								end
								if am.findActiveLever then
									local a6 = am.findActiveLever()
									if a6 and a6.Parent then
										local a7 = a6.Parent:IsA("BasePart") and a6.Parent
											or a6.Parent:FindFirstChildWhichIsA("BasePart")
										if a7 then
											aU.moveToward(a7.CFrame * _cf(0, 2, 3), dt)
											if
												(a7.Position - (aD() and aD().Position or a7.Position)).Magnitude <= 10
											then
												aR.triggerPrompt(a6)
											end
										end
									end
								end
								return
							end
							local a6, a7 = aU.computeDesiredCFrame(a5, dt)
							if a6 then
								aU.moveToward(a6, dt)
							end
							if not a7 and not aT.isBossImmune() and (a4 - aX) >= 0.14 then
								aX = a4
								aH()
							end
						end
						function aU.getHazardCount()
							return #aV
						end
						function aU.reset()
							table.clear(aV)
						end
					end
					local aV = {}
					aL.Skills = aV
					do
						local aW = { "M1", "1", "2", "3", "4", "Z", "X", "C", "V", "Ultimate" }
						local aX = {
							M1 = "SkillUseM1",
							["1"] = "SkillUse1",
							["2"] = "SkillUse2",
							["3"] = "SkillUse3",
							["4"] = "SkillUse4",
							Z = "SkillUseZ",
							X = "SkillUseX",
							C = "SkillUseC",
							V = "SkillUseV",
							Ultimate = "SkillUseUlt",
						}
						local aY = {
							["1"] = Enum.KeyCode.One,
							["2"] = Enum.KeyCode.Two,
							["3"] = Enum.KeyCode.Three,
							["4"] = Enum.KeyCode.Four,
							Z = Enum.KeyCode.Z,
							X = Enum.KeyCode.X,
							C = Enum.KeyCode.C,
							V = Enum.KeyCode.V,
							Ultimate = Enum.KeyCode.R,
						}
						local aZ = {
							M1 = 0.22,
							["1"] = 2.0,
							["2"] = 3.0,
							["3"] = 4.5,
							["4"] = 6.0,
							Z = 3.5,
							X = 5.0,
							C = 7.0,
							V = 9.0,
							Ultimate = 14.0,
						}
						local a0 = {}
						local a1 = 0
						local a2 = 0
						function aV.isSlotEnabled(a3)
							local a4 = aX[a3]
							if not a4 then
								return _F
							end
							return aA(a4, _F) == _T
						end
						function aV.isHudSkillOnCooldown(a3)
							if not aA("ReadHudCooldowns", _T) then
								return _F
							end
							local pg = aR.getPlayerGui()
							if not pg then
								return _F
							end
							for _, a4 in _ip({ "Skills", "Hotbar", "AbilityBar", "CombatHUD", "SkillBar" }) do
								local a5 = pg:FindFirstChild(a4)
								if a5 then
									local a6 = a5:FindFirstChild(a3, _T) or a5:FindFirstChild("Skill" .. a3, _T)
									if a6 then
										local a7 = a6:FindFirstChild("Cooldown", _T) or a6:FindFirstChild("CD", _T)
										if a7 and a7:IsA("TextLabel") and a7.Visible then
											local a8 = _tn(a7.Text:match("[%d%.]+"))
											if a8 and a8 > 0.05 then
												return _T
											end
										end
										local a8 = a6:FindFirstChild("Overlay", _T) or a6:FindFirstChild("Cover", _T)
										if a8 and a8:IsA("GuiObject") and a8.Visible and a8.Size.Y.Scale > 0.08 then
											return _T
										end
									end
								end
							end
							return _F
						end
						function aV.canCastSlot(a3)
							if not aV.isSlotEnabled(a3) then
								return _F
							end
							if a3 == "Ultimate" and aA("UltOnlyVulnerable", _T) and aT.isBossImmune() then
								return _F
							end
							local a4 = os.clock()
							local cd = aZ[a3] or 1.5
							if a0[a3] and (a4 - a0[a3]) < cd then
								return _F
							end
							if aV.isHudSkillOnCooldown(a3) then
								return _F
							end
							return _T
						end
						function aV.dispatchSkill(a3)
							a0[a3] = os.clock()
							if a3 == "M1" then
								aH()
								return _T
							end
							local a4 = aY[a3]
							local a5 = aQ()
							if a5 and a4 then
								az("SkillKey:" .. a3, function()
									a5:SendKeyEvent(_T, a4, _F, game)
									_tkd(0.05, function()
										_pc(function()
											a5:SendKeyEvent(_F, a4, _F, game)
										end)
									end)
								end)
							end
							aR.fireFirstRemote(
								{ "useSkill", "castSkill", "skill", "ability", "activateSkill", "combatSkill" },
								{ "skill", "ability", "cast", "combat" },
								a3,
								{ skill = a3, key = a4 and a4.Name or a3 }
							)
							return _T
						end
						function aV.castFullRotation()
							if not aR.isPlayerAlive() then
								return 0
							end
							local a3 = 0
							for _, a4 in _ip(aW) do
								if aV.canCastSlot(a4) then
									aV.dispatchSkill(a4)
									a3 += 1
									_tkw(0.08)
								end
							end
							return a3
						end
						function aV.stepRotation()
							if not aA("AutoSkillRotation", _F) then
								return _F
							end
							if aR.isInLobby() or not aR.isPlayerAlive() then
								return _F
							end
							local a3 = os.clock()
							local a4 = _tn(aA("SkillCycleGap", 0.25)) or 0.25
							if (a3 - a2) < a4 then
								return _F
							end
							local a5 = aT.getActiveBoss() or aJ(45)
							if not a5 then
								return _F
							end
							local a6 = _ts(aA("SkillOrderMode", "Priority"))
							if a6 == "RoundRobin" then
								for _ = 1, #aW do
									a1 = (a1 % #aW) + 1
									local a7 = aW[a1]
									if aV.canCastSlot(a7) then
										a2 = a3
										return aV.dispatchSkill(a7)
									end
								end
							else
								for i = #aW, 1, -1 do
									local a7 = aW[i]
									if aV.canCastSlot(a7) then
										a2 = a3
										return aV.dispatchSkill(a7)
									end
								end
							end
							return _F
						end
						function aV.reset()
							table.clear(a0)
							a1 = 0
						end
						aT.onVulnerable(function()
							if not aA("AutoSkillRotation", _F) then
								return
							end
							if aA("UltOnlyVulnerable", _T) and aV.isSlotEnabled("Ultimate") then
								aV.dispatchSkill("Ultimate")
							end
						end)
					end
					local aW = {}
					local aX = {}
					aL.Summons = aW
					aL.Traits = aX
					do
						local aY = 0
						local aZ = 0
						local a0 = 0
						local a1 = 0
						local a2 = 0
						local a3 = {}
						function aW.convertExcessGems()
							if not aR.isInLobby() then
								return 0
							end
							local a4 = aR.getCurrency("gems")
							local a5 = _tn(aA("KeepGemsAmount", 500)) or 500
							local a6 = _mf((a4 - a5) / 50)
							if a6 <= 0 then
								return 0
							end
							local ok = aR.fireFirstRemote(
								{ "convertGemsToLuckySpins", "convertGems", "buySpins" },
								{ "convert", "luckyspin", "lucky" },
								{ amount = a6, requestId = aR.newRequestId() }
							)
							if ok then
								a0 = os.clock()
								return a6
							end
							return 0
						end
						function aW.performSummonOnce()
							if not aR.isInLobby() then
								if an and an.Notify then
									an:Notify({ Title = "Summon", Description = "Summoning only works in the lobby", Time = 3 })
								end
								return _F
							end
							if aA("AutoConvertGems", _F) and (os.clock() - a0) > 2.5 then
								aW.convertExcessGems()
							end
							local a4 = _ts(aA("SummonBanner", "Standard"))
							local a5 = _ts(aA("SummonBatch", "1x"))
							local a6 = a5 == "10x" and 10 or (a5 == "5x" and 5 or 1)
							local ok = aR.fireFirstRemote(
								{ "summon", "summonUnit", "rollCharacter", "spinBanner", "gachaRoll" },
								{ "summon", "roll", "spin", "gacha" },
								{ banner = a4, amount = a6, multi = a6 > 1, requestId = aR.newRequestId() }
							)
							if ok then
								a1 += a6
							end
							return ok
						end
						function aW.stepAutoSummon()
							if not aA("AutoSummon", _F) then
								return
							end
							if not aR.isInLobby() then
								return
							end
							local a4 = os.clock()
							local a5 = _tn(aA("SummonDelay", 1.2)) or 1.2
							if (a4 - aY) < a5 then
								return
							end
							aY = a4
							local a6 = aR.getCurrency("gems")
							local a7 = _tn(aA("KeepGemsAmount", 500)) or 500
							if a6 > 0 and a6 <= a7 and aR.getCurrency("luckySpins") <= 0 then
								return
							end
							aW.performSummonOnce()
						end
						function aX.getUnlockedCharacters()
							local a4 = aR.getAccountRoot()
							local a5 = {}
							local a6 = {}
							table.clear(a3)
							if type(a4) == "table" and type(a4.UnlockedCharacters) == "table" then
								for i = 1, 30 do
									local a7 = aR.unwrapSignalValue(a4.UnlockedCharacters["Slot" .. _ts(i)])
									if type(a7) == "table" and aR.unwrapSignalValue(a7.Unlocked) then
										local a8 = aR.unwrapSignalValue(a7.Character)
										if type(a8) == "string" and a8 ~= "" and not a6[a8] then
											a6[a8] = _T
											local a9 = aR.getCharacterDisplayName(a8)
											a3[a9] = a8
											a3[a8] = a8
											_tin(a5, a9)
										end
									end
								end
							end
							table.sort(a5)
							return a5
						end
						function aX.getCharacterTrait(a4)
							local a5 = a3[a4] or a4
							local a6 = aR.getAccountRoot()
							if type(a6) == "table" and type(a6.CharactersData) == "table" then
								local a7 = a6.CharactersData[a5]
								if type(a7) == "table" and type(a7.TraitData) == "table" then
									return _ts(aR.unwrapSignalValue(a7.TraitData.Trait) or "None")
								end
							end
							return "None"
						end
						function aX.parseTargetTraits()
							local a4 = {}
							local a5 = _ts(aA("TraitTargetList", ""))
							for a6 in string.gmatch(a5, "[^,]+") do
								local a7 = a6:match("^%s*(.-)%s*$")
								if a7 ~= "" then
									a4[a7:lower()] = _T
								end
							end
							return a4
						end
						function aX.setPityTarget(a4)
							local a5 = _ts(a4 or aA("TraitPityTarget", ""))
							if a5 == "" then
								return _F
							end
							return aR.fireFirstRemote(
								{ "setTraitPityTarget", "traitPity" },
								{ "pity", "traitpity" },
								{ traitId = a5 }
							)
						end
						function aX.rerollOnce()
							local a4 = _ts(aA("TraitTargetChar", ""))
							local a5 = a3[a4] or a4
							if a5 == "" then
								local a6 = aX.getUnlockedCharacters()
								if #a6 > 0 then
									a5 = a3[a6[1]] or a6[1]
								end
							end
							if a5 == "" then
								return _F
							end
							local ok = aR.fireFirstRemote(
								{ "rerollTrait", "rollTrait", "traitReroll" },
								{ "trait", "reroll" },
								{ character = a5, charId = a5, requestId = aR.newRequestId() }
							)
							if ok then
								a2 += 1
							end
							return ok
						end
						function aX.stepAutoReroll()
							if not aA("AutoTraitReroll", _F) then
								return
							end
							local a4 = os.clock()
							if (a4 - aZ) < 0.75 then
								return
							end
							local a5 = aR.getCurrency("traitRerolls")
							if a5 <= 0 then
								return
							end
							local a6 = _ts(aA("TraitTargetChar", ""))
							if a6 == "" then
								return
							end
							local a7 = aX.getCharacterTrait(a6)
							local a8 = aX.parseTargetTraits()
							if a8[a7:lower()] then
								ap.AutoTraitReroll = _F
								if an and an.Notify then
									an:Notify({ Title = "Trait Reroll", Description = "Hit target trait: " .. a7, Time = 5 })
								end
								return
							end
							aZ = a4
							aX.rerollOnce()
						end
						function aW.formatStatus()
							local a4 = aR.getCurrency("gems")
							local a5 = aR.getCurrency("traitRerolls")
							local a6 = _ts(aA("TraitTargetChar", ""))
							local a7 = a6 ~= "" and aX.getCharacterTrait(a6) or "-"
							return _sf("Gems: %d | Rerolls: %d | Trait: %s | Rolls: %d", a4, a5, a7, a1)
						end
						function aW.reset()
							a1 = 0
							a2 = 0
						end
					end
					local aY = {}
					local aZ = {}
					local a0 = {}
					aL.Progression = aY
					aL.Quests = aZ
					aL.Codes = a0
					do
						local a1 = {
							"RELEASE",
							"ANIMEZERO",
							"RERUNS",
							"SHADOWGATE",
							"SORRYFORDELAY",
							"UPDATELIVE",
							"FREEGEMS",
							"LUCKYSPINS",
						}
						local a2 = {}
						local a3 = 0
						local a4 = 0
						local a5 = 0
						local a6 = 0
						local a7 = 0
						local a8 = 0
						function aY.getAvailableStatPoints()
							if ay then
								for _, a9 in _ip({ "StatPoints", "Points", "UnspentPoints", "SkillPoints" }) do
									local v = ay:GetAttribute(a9)
									if _tn(v) then
										return _tn(v)
									end
								end
							end
							local a9 = aR.getAccountRoot()
							if type(a9) == "table" then
								for _, k in _ip({ "statPoints", "StatPoints", "points", "Points" }) do
									if a9[k] ~= nil then
										return aR.toNumber(a9[k], 0)
									end
								end
							elseif _tf(a9) == "Instance" then
								for _, k in _ip({ "StatPoints", "Points", "UnspentPoints" }) do
									local a_ = a9:FindFirstChild(k)
									if a_ and a_:IsA("ValueBase") then
										return _tn(a_.Value) or 0
									end
								end
							end
							return 0
						end
						function aY.allocateStatBatch(a9)
							local a_ = aY.getAvailableStatPoints()
							local ba = _tn(a9 or aA("StatBatchSize", 5)) or 5
							local bc = _ts(aA("StatPrimary", "Attack"))
							local bd = _ts(aA("StatSecondary", "Crit"))
							local be = a_ > 0 and _mn(a_, ba) or ba
							local ok = aR.fireFirstRemote(
								{ "allocateStat", "addStatPoint", "upgradeStat", "investStat", "statPoint" },
								{ "stat", "allocate", "invest" },
								{ stat = bc, amount = be, requestId = aR.newRequestId() }
							)
							if not ok and bd ~= "" and bd ~= bc then
								ok = aR.fireFirstRemote(
									{ "allocateStat", "addStatPoint", "upgradeStat" },
									{ "stat" },
									bd,
									be
								)
							end
							return ok
						end
						function aY.attemptRebirth()
							local a9 = aR.getPlayerLevel()
							local a_ = _tn(aA("RebirthMinLevel", 50)) or 50
							if a9 > 0 and a9 < a_ then
								return _F
							end
							return aR.fireFirstRemote(
								{ "rebirth", "prestige", "ascend", "rankUp", "awaken" },
								{ "rebirth", "prestige", "ascend", "rank" },
								{ requestId = aR.newRequestId() }
							)
						end
						function aY.stepProgression()
							local a9 = os.clock()
							if aA("AutoAllocateStats", _F) and (a9 - a3) >= 1.5 then
								a3 = a9
								if aY.getAvailableStatPoints() > 0 then
									aY.allocateStatBatch()
								end
							end
							if aA("AutoUpgradeMastery", _F) and (a9 - a4) >= 2.5 then
								a4 = a9
								aR.fireFirstRemote(
									{ "upgradeMastery", "upgradeWeapon", "limitBreak", "upgradeCharacter" },
									{ "upgrade", "mastery", "limitbreak" },
									{ requestId = aR.newRequestId() }
								)
							end
							if aA("AutoRebirth", _F) and (a9 - a5) >= 4.0 then
								a5 = a9
								aY.attemptRebirth()
							end
						end
						function aZ.claimAllQuests()
							local a9 = aR.getAccountRoot()
							local a_ = 0
							if type(a9) == "table" and type(a9.quests) == "table" then
								for ba, bc in _pr(a9.quests) do
									local bd = type(bc) == "table"
										and (
											aR.unwrapSignalValue(bc.completed)
											or aR.unwrapSignalValue(bc.ready)
											or (aR.toNumber(bc.progress, 0) >= aR.toNumber(bc.goal, 1))
										)
									local be = type(bc) == "table" and aR.unwrapSignalValue(bc.claimed)
									if bd and not be then
										local ok = aR.fireFirstRemote(
											{ "claimQuestReward" },
											{ "claimquest", "questreward" },
											{ questId = ba, requestId = aR.newRequestId() }
										)
										if ok then
											a_ += 1
										end
									end
								end
							else
								aR.fireFirstRemote(
									{ "claimQuestReward", "claimAllQuests" },
									{ "quest" },
									{ requestId = aR.newRequestId() }
								)
							end
							return a_
						end
						function aZ.acceptNearbyQuests()
							local a9 = aD()
							if not a9 then
								return _F
							end
							for _, a_ in _ip(workspace:GetDescendants()) do
								if a_:IsA("ProximityPrompt") and a_.Enabled then
									local ba = a_.Parent and a_.Parent.Name:lower() or ""
									local bc = _ts(a_.ActionText or ""):lower()
									if ba:find("quest", 1, _T) or bc:find("quest", 1, _T) then
										local bd = a_.Parent:IsA("BasePart") and a_.Parent
											or a_.Parent:FindFirstChildWhichIsA("BasePart")
										if bd and (bd.Position - a9.Position).Magnitude <= 35 then
											aR.triggerPrompt(a_)
										end
									end
								end
							end
							aR.fireFirstRemote({ "acceptQuest", "startQuest" }, { "acceptquest", "startquest" })
							return _T
						end
						function aZ.claimAchievementsAndPass()
							local a9 = aR.getAccountRoot()
							if aA("AutoClaimAchievements", _F) then
								if type(a9) == "table" and type(a9.achievements) == "table" then
									for a_, ba in _pr(a9.achievements) do
										if
											type(ba) == "table"
											and aR.unwrapSignalValue(ba.completed)
											and not aR.unwrapSignalValue(ba.claimed)
										then
											aR.fireFirstRemote(
												{ "claimAchievementReward" },
												{ "achievement" },
												{ achievementId = a_, requestId = aR.newRequestId() }
											)
										end
									end
								else
									aR.fireFirstRemote(
										{ "claimAchievementReward" },
										{ "achievement" },
										{ requestId = aR.newRequestId() }
									)
								end
							end
							if aA("AutoClaimSeasonPass", _F) then
								aR.fireFirstRemote(
									{ "claimSeasonPass" },
									{ "seasonpass", "battlepass" },
									{ requestId = aR.newRequestId(), track = 1 }
								)
							end
							if aA("AutoClaimDaily", _F) then
								aR.fireFirstRemote(
									{ "claimDailyReward", "claimDaily", "dailyReward" },
									{ "daily", "reward" },
									{ requestId = aR.newRequestId() }
								)
							end
						end
						function aZ.stepQuestsAndRewards()
							local a9 = os.clock()
							if aA("AutoClaimQuests", _F) and (a9 - a6) >= 3.0 then
								a6 = a9
								aZ.claimAllQuests()
							end
							if aA("AutoAcceptQuests", _F) and (a9 - a6) >= 4.0 then
								a6 = a9
								aZ.acceptNearbyQuests()
							end
							if
								(
									aA("AutoClaimAchievements", _F)
									or aA("AutoClaimSeasonPass", _F)
									or aA("AutoClaimDaily", _F)
								) and (a9 - a7) >= 5.0
							then
								a7 = a9
								aZ.claimAchievementsAndPass()
							end
						end
						function a0.getRedeemedSet()
							local a9 = aR.getAccountRoot()
							if type(a9) == "table" and type(a9.codes) == "table" then
								return a9.codes
							end
							return a2
						end
						function a0.redeemSingleCode(a9)
							local a_ = _ts(a9 or ""):match("^%s*(.-)%s*$")
							if a_ == "" then
								return _F
							end
							local ba = a0.getRedeemedSet()
							if ba[a_] or ba[a_:lower()] then
								return _F
							end
							a2[a_] = _T
							a2[a_:lower()] = _T
							a8 += 1
							local ok = aR.fireFirstRemote({ "redeemCode" }, { "code", "redeem" }, a_)
							return ok
						end
						function a0.redeemBulkCodes(a9)
							local a_ = {}
							local ba = _ts(a9 or aA("BulkCodesList", ""))
							if ba ~= "" then
								for bc in string.gmatch(ba, "[^,\n;]+") do
									local bd = bc:match("^%s*(.-)%s*$")
									if bd ~= "" then
										_tin(a_, bd)
									end
								end
							end
							for _, bc in _ip(a1) do
								_tin(a_, bc)
							end
							local bc = 0
							for _, c in _ip(a_) do
								if a0.redeemSingleCode(c) then
									bc += 1
									_tkw(0.35)
								end
							end
							return bc
						end
						function aY.formatStatus()
							local a9 = aR.getPlayerLevel()
							local a_ = aY.getAvailableStatPoints()
							local jb = aR.getCurrency("jb")
							return _sf("Lvl: %d | StatPts: %d | PassXP: %d | Codes: %d", a9, a_, jb, a8)
						end
						function aY.reset()
							table.clear(a2)
							a8 = 0
						end
					end
					local a1 = {}
					aL.Items = a1
					do
						local a2 =
							{ Common = 1, Uncommon = 2, Rare = 3, Epic = 4, Legendary = 5, Mythic = 6, Secret = 7, Divine = 8 }
						local a3 = 0
						local a4 = 0
						local a5 = 0
						local a6 = 0
						local a7 = 0
						local a8 = 0
						function a1.canAffordMaterials(a9)
							local a_ = aR.getAccountRoot()
							local ba = (type(a_) == "table" and type(a_.material) == "table" and a_.material.entries)
								or {}
							local bc = _ts(a9 or "")
							if bc == "" then
								return _T
							end
							for bd, be in string.gmatch(bc, "(%d+),(%d+)") do
								local bf = aR.toNumber(ba[bd] or ba[_tn(bd)], 0)
								local bh = _tn(be) or 0
								if bf < bh then
									return _F
								end
							end
							return _T
						end
						function a1.canAffordCurrencies(a9)
							if type(a9) ~= "table" then
								return _T
							end
							for _, a_ in _ip(a9) do
								if type(a_) == "table" and a_.currency then
									local ba = aR.getCurrency(_ts(a_.currency))
									local bc = _tn(a_.amount) or 0
									if ba < bc then
										return _F
									end
								end
							end
							return _T
						end
						function a1.craftTargetAccessory(a9)
							if not aR.isInLobby() then
								return _F
							end
							local a_ = _ts(a9 or aA("CraftRecipeName", ""))
							local ba = aR.getCraftConfig()
							if type(ba) == "table" then
								for bc, bd in _pr(ba) do
									if type(bd) == "table" then
										local be = _ts(bd.Name or bd.name or bc)
										if a_ == "" or be:lower():find(a_:lower(), 1, _T) then
											local bf = a1.canAffordMaterials(bd.materials or bd.costStr or "")
											local bh = a1.canAffordCurrencies(bd.currencies or bd.currencyCost)
											if bf and bh then
												local ok = aR.fireFirstRemote(
													{ "craftAccessory", "craftItem", "craft" },
													{ "craft", "accessory" },
													{ id = bc, recipe = be, requestId = aR.newRequestId() }
												)
												if ok then
													a8 += 1
													return _T
												end
											end
										end
									end
								end
							end
							local bc = aR.fireFirstRemote(
								{ "craftAccessory", "craftItem" },
								{ "craft", "accessory" },
								a_ ~= "" and a_ or nil
							)
							if bc then
								a8 += 1
							end
							return bc
						end
						function a1.collectDrops()
							if not aR.isPlayerAlive() then
								return 0
							end
							local a9 = aD()
							if not a9 then
								return 0
							end
							local a_ = 0
							local ba = aO("firetouchinterest")
							for _, bc in _ip({ "Drops", "Loot", "Orbs", "Pickups", "Items" }) do
								local bd = workspace:FindFirstChild(bc)
								if bd then
									for _, be in _ip(bd:GetChildren()) do
										local bf = be:IsA("BasePart") and be
											or be:FindFirstChildWhichIsA("BasePart", _T)
										if bf then
											if type(ba) == "function" then
												az("TouchDrop", ba, a9, bf, 0)
												az("TouchDropEnd", ba, a9, bf, 1)
												a_ += 1
											elseif (bf.Position - a9.Position).Magnitude <= 90 then
												bf.CFrame = a9.CFrame
												a_ += 1
											end
										end
									end
								end
							end
							return a_
						end
						function a1.getInventoryItems()
							local a9 = aR.getAccountRoot()
							local a_ = {}
							if type(a9) == "table" then
								for _, ba in _ip({
									"inventory",
									"Inventory",
									"accessories",
									"Accessories",
									"items",
									"Items",
									"relics",
								}) do
									local bc = a9[ba]
									if type(bc) == "table" then
										local bd = type(bc.entries) == "table" and bc.entries or bc
										for id, be in _pr(bd) do
											if type(be) == "table" then
												_tin(
													a_,
													{
														id = id,
														bucket = ba,
														name = _ts(
															aR.unwrapSignalValue(be.name or be.Name or be.id) or id
														),
														rarity = _ts(
															aR.unwrapSignalValue(be.rarity or be.Rarity) or "Common"
														),
														power = aR.toNumber(
															be.power or be.Power or be.level or be.Level,
															0
														),
														locked = aR.unwrapSignalValue(
															be.locked or be.Locked or be.favorite
														) == _T,
														equipped = aR.unwrapSignalValue(be.equipped or be.Equipped)
															== _T,
													}
												)
											end
										end
									end
								end
							end
							return a_
						end
						function a1.filterSellCandidates(a9)
							local a_ = _ts(aA("SellMaxRarity", "Rare"))
							local ba = a2[a_] or 3
							local bc = aA("KeepBestDuplicate", _T)
							local bd = aA("ProtectLockedItems", _T)
							local be = _tn(aA("MinKeepPower", 0)) or 0
							local bf = {}
							if bc then
								for _, it in _ip(a9) do
									local bh = bf[it.name]
									local bi = a2[it.rarity] or 1
									local bj = bi * 100000 + it.power
									if not bh or bj > bh.score then
										bf[it.name] = { id = it.id, score = bj }
									end
								end
							end
							local bh = {}
							for _, it in _ip(a9) do
								local bi = a2[it.rarity] or 1
								local bj = bc and bf[it.name] and bf[it.name].id == it.id
								local bk = it.equipped
									or (bd and it.locked)
									or (bi > ba)
									or (be > 0 and it.power >= be)
									or bj
								if not bk then
									_tin(bh, it)
								end
							end
							return bh
						end
						function a1.runSellFilter(a9)
							local a_ = a1.getInventoryItems()
							local ba = a1.filterSellCandidates(a_)
							if a9 then
								return #ba, #a_
							end
							local bc = {}
							for _, c in _ip(ba) do
								_tin(bc, c.id)
							end
							if #bc > 0 then
								local ok = aR.fireFirstRemote(
									{ "sellItems", "sellAccessories", "salvageItems", "deleteItems", "sell" },
									{ "sell", "salvage" },
									{ ids = bc, items = bc, requestId = aR.newRequestId() }
								)
								if ok then
									a7 += #bc
								end
							end
							return #bc, #a_
						end
						function a1.equipBestItems()
							local a9 = a1.getInventoryItems()
							local a_ = nil
							local ba = -1
							for _, it in _ip(a9) do
								local bc = (a2[it.rarity] or 1) * 100000 + it.power
								if bc > ba then
									ba = bc
									a_ = it
								end
							end
							if a_ and not a_.equipped then
								return aR.fireFirstRemote(
									{ "equipItem", "equipAccessory", "equip" },
									{ "equip" },
									{ id = a_.id, requestId = aR.newRequestId() }
								)
							end
							return _F
						end
						function a1.stepItems()
							local a9 = os.clock()
							if aA("AutoCollectDrops", _F) and (a9 - a3) >= 0.45 then
								a3 = a9
								a1.collectDrops()
							end
							if aA("AutoCraftAccessory", _F) and (a9 - a4) >= 3.0 then
								a4 = a9
								a1.craftTargetAccessory()
							end
							if aA("AutoEquipBest", _F) and (a9 - a6) >= 5.0 then
								a6 = a9
								a1.equipBestItems()
							end
							if aA("AutoSellItems", _F) and (a9 - a5) >= 6.0 then
								a5 = a9
								a1.runSellFilter(_F)
							end
						end
						function a1.formatStatus()
							local a9 = a1.getInventoryItems()
							local a_ = #a1.filterSellCandidates(a9)
							return _sf("Inv: %d | Sellable: %d | Sold: %d | Crafted: %d", #a9, a_, a7, a8)
						end
						function a1.reset()
							a7 = 0
							a8 = 0
						end
					end
					local a2 = {}
					aL.Labels = a2
					do
						if aK then
							if aM("AutoQueueRaid") or aM("RaidDifficulty") then
								local a3 = aK:AddGroupbox("Shadow Gate & Raids (Core)", "crown")
								if aM("AutoQueueRaid") then
									a3:AddToggle("AutoQueueRaid", {
										Text = "Auto Join Queue Room",
										Description = "Moves to workspace.Systems.QuqueRooms JoinHitbox",
										Default = ap.AutoQueueRaid == _T,
										Callback = function(v)
											ap.AutoQueueRaid = v == _T
										end,
									})
								end
								if aM("RaidDifficulty") then
									a3:AddDropdown("RaidDifficulty", {
										Text = "Difficulty",
										Values = { "Easy", "Normal", "Hard", "Nightmare" },
										Default = _ts(ap.RaidDifficulty or "Normal"),
										Callback = function(v)
											if type(v) == "string" then
												ap.RaidDifficulty = v
											end
										end,
									})
								end
							end
							if aM("AutoSummon") or aM("CodeInput") then
								local a3 = aK:AddGroupbox("Lobby, Summon & Codes (Core)", "coins")
								if aM("AutoSummon") then
									a3:AddToggle("AutoSummon", {
										Text = "Auto Summon",
										Default = ap.AutoSummon == _T,
										Callback = function(v)
											ap.AutoSummon = v == _T
										end,
									})
								end
								if aM("CodeInput") then
									a3:AddInput("CodeInput", {
										Text = "Code",
										Placeholder = "Enter code...",
										Default = _ts(ap.CodeInput or ""),
										Callback = function(v)
											ap.CodeInput = _ts(v or "")
										end,
									})
								end
							end
							local a3 = aK:AddGroupbox("Raid Bosses, Queue & AoE Evasion", "shield")
							a2.BossStatus = a3:AddLabel("Boss: None active")
							a2.GateStatus = a3:AddLabel("Shadow Gate: Checking...")
							a2.TrialsStatus = a3:AddLabel("Trials: Checking...")
							a2.AoEStatus = a3:AddLabel("AoE Hazards: 0 active")
							if aM("RaidMode") then
								a3:AddDropdown("RaidMode", {
									Text = "Queue Target Mode",
									Description = "Selects Shadow Gate, Raid, Trials, or World Boss flow",
									Values = { "Shadow Gate", "Raid", "Trials", "World Boss" },
									Default = _ts(ap.RaidMode or "Shadow Gate"),
									Callback = function(v)
										if type(v) == "string" then
											ap.RaidMode = v
										end
									end,
								})
							end
							if aM("AutoBossFarm") then
								a3:AddToggle("AutoBossFarm", {
									Text = "Auto Raid Boss Farm",
									Description = "Prioritizes Raid/World Bosses with AoE evasion and BossBar gating",
									Default = ap.AutoBossFarm == _T,
									Callback = function(v)
										ap.AutoBossFarm = v == _T
									end,
								})
							end
							if aM("AutoDodgeAoE") then
								a3:AddToggle("AutoDodgeAoE", {
									Text = "Auto Evade AoE Telegraphs",
									Description = "Solves safe ring positions outside active warning zones",
									Default = ap.AutoDodgeAoE == _T,
									Callback = function(v)
										ap.AutoDodgeAoE = v == _T
									end,
								})
							end
							if aM("RaidFarmPosition") then
								a3:AddDropdown("RaidFarmPosition", {
									Text = "Boss Positioning",
									Values = { "Behind", "Above", "Orbit" },
									Default = _ts(ap.RaidFarmPosition or "Behind"),
									Callback = function(v)
										if type(v) == "string" then
											ap.RaidFarmPosition = v
										end
									end,
								})
							end
							if aM("RaidFarmDistance") then
								a3:AddSlider("RaidFarmDistance", {
									Text = "Boss Stand Distance",
									Default = _tn(ap.RaidFarmDistance) or 7,
									Min = 3,
									Max = 25,
									Decimals = 0,
									Suffix = " studs",
									Callback = function(v)
										ap.RaidFarmDistance = _tn(v) or 7
									end,
								})
							end
							if aM("AoESafeMargin") then
								a3:AddSlider("AoESafeMargin", {
									Text = "AoE Safe Margin",
									Default = _tn(ap.AoESafeMargin) or 8,
									Min = 2,
									Max = 24,
									Decimals = 0,
									Suffix = " studs",
									Callback = function(v)
										ap.AoESafeMargin = _tn(v) or 8
									end,
								})
							end
							if aM("AoEDetectRadius") then
								a3:AddSlider("AoEDetectRadius", {
									Text = "AoE Scan Radius",
									Default = _tn(ap.AoEDetectRadius) or 60,
									Min = 20,
									Max = 150,
									Decimals = 0,
									Suffix = " studs",
									Callback = function(v)
										ap.AoEDetectRadius = _tn(v) or 60
									end,
								})
							end
							if aM("AoESmoothMove") then
								a3:AddToggle("AoESmoothMove", {
									Text = "Smooth Velocity-Safe Step",
									Default = ap.AoESmoothMove == _T,
									Callback = function(v)
										ap.AoESmoothMove = v == _T
									end,
								})
							end
							if aM("AoEMoveSpeed") then
								a3:AddSlider("AoEMoveSpeed", {
									Text = "Evade Step Speed",
									Default = _tn(ap.AoEMoveSpeed) or 140,
									Min = 40,
									Max = 300,
									Decimals = 0,
									Suffix = " st/s",
									Callback = function(v)
										ap.AoEMoveSpeed = _tn(v) or 140
									end,
								})
							end
							if aM("RetreatOnImmune") then
								a3:AddToggle("RetreatOnImmune", {
									Text = "Kite While Boss IMMUNE",
									Description = "Backs off when BossBar Tag shows IMMUNE",
									Default = ap.RetreatOnImmune == _T,
									Callback = function(v)
										ap.RetreatOnImmune = v == _T
									end,
								})
							end
							if aM("RetreatHealthPct") then
								a3:AddSlider("RetreatHealthPct", {
									Text = "Low-HP Kite Threshold",
									Default = _tn(ap.RetreatHealthPct) or 28,
									Min = 5,
									Max = 80,
									Decimals = 0,
									Suffix = "%",
									Callback = function(v)
										ap.RetreatHealthPct = _tn(v) or 28
									end,
								})
							end
							if aM("AutoStartVote") then
								a3:AddToggle("AutoStartVote", {
									Text = "Auto Start Vote",
									Default = ap.AutoStartVote == _T,
									Callback = function(v)
										ap.AutoStartVote = v == _T
									end,
								})
							end
							if aM("AutoEndAction") then
								a3:AddDropdown("AutoEndAction", {
									Text = "EndScreen Action",
									Values = { "None", "Replay", "Next", "Leave" },
									Default = _ts(ap.AutoEndAction or "None"),
									Callback = function(v)
										if type(v) == "string" then
											ap.AutoEndAction = v
										end
									end,
								})
							end
							if aM("AutoFateBlessing") then
								a3:AddToggle("AutoFateBlessing", {
									Text = "Auto Pick Fate Blessing",
									Default = ap.AutoFateBlessing == _T,
									Callback = function(v)
										ap.AutoFateBlessing = v == _T
									end,
								})
							end
							if aM("BlessingPriority") then
								a3:AddInput("BlessingPriority", {
									Text = "Blessing Priority",
									Default = _ts(ap.BlessingPriority or ""),
									Placeholder = "Damage, Crit, Attack Speed...",
									Callback = function(v)
										ap.BlessingPriority = _ts(v or "")
									end,
								})
							end
							if aM("RaidTrialsRoomMode") then
								a3:AddDropdown("RaidTrialsRoomMode", {
									Text = "Trials Room Progression",
									Values = { "Next Room", "Fixed Room" },
									Default = _ts(ap.RaidTrialsRoomMode or "Next Room"),
									Callback = function(v)
										if type(v) == "string" then
											ap.RaidTrialsRoomMode = v
										end
									end,
								})
							end
							if aM("RaidTrialsTargetRoom") then
								a3:AddSlider("RaidTrialsTargetRoom", {
									Text = "Trials Fixed Room Cap",
									Default = _tn(ap.RaidTrialsTargetRoom) or 25,
									Min = 1,
									Max = 200,
									Decimals = 0,
									Callback = function(v)
										ap.RaidTrialsTargetRoom = _tn(v) or 25
									end,
								})
							end
							if aM("RaidWebhookEnabled") then
								a3:AddToggle("RaidWebhookEnabled", {
									Text = "Shadow Gate Webhook Alerts",
									Description = "Notifies WebhookUrl on Shadow Gate empty/refill",
									Default = ap.RaidWebhookEnabled == _T,
									Callback = function(v)
										ap.RaidWebhookEnabled = v == _T
									end,
								})
							end
							local a4 = aK:AddGroupbox("Skill Rotation & Timing", "zap")
							if aM("AutoSkillRotation") then
								a4:AddToggle("AutoSkillRotation", {
									Text = "Auto Skill Rotation",
									Description = "Cycles enabled skills with cooldown and BossBar IMMUNE awareness",
									Default = ap.AutoSkillRotation == _T,
									Callback = function(v)
										ap.AutoSkillRotation = v == _T
									end,
								})
							end
							if aM("SkillCycleGap") then
								a4:AddSlider("SkillCycleGap", {
									Text = "Rotation Step Delay",
									Default = _tn(ap.SkillCycleGap) or 0.25,
									Min = 0.08,
									Max = 2.0,
									Decimals = 2,
									Suffix = "s",
									Callback = function(v)
										ap.SkillCycleGap = _tn(v) or 0.25
									end,
								})
							end
							if aM("SkillOrderMode") then
								a4:AddDropdown("SkillOrderMode", {
									Text = "Cast Order",
									Values = { "Priority", "RoundRobin" },
									Default = _ts(ap.SkillOrderMode or "Priority"),
									Callback = function(v)
										if type(v) == "string" then
											ap.SkillOrderMode = v
										end
									end,
								})
							end
							if aM("UltOnlyVulnerable") then
								a4:AddToggle("UltOnlyVulnerable", {
									Text = "Hold Ultimate Until Vulnerable",
									Description = "Saves Ultimate while BossBar shows IMMUNE and fires on break",
									Default = ap.UltOnlyVulnerable == _T,
									Callback = function(v)
										ap.UltOnlyVulnerable = v == _T
									end,
								})
							end
							if aM("ReadHudCooldowns") then
								a4:AddToggle("ReadHudCooldowns", {
									Text = "Skip HUD Cooldowns",
									Default = ap.ReadHudCooldowns == _T,
									Callback = function(v)
										ap.ReadHudCooldowns = v == _T
									end,
								})
							end
							for _, a5 in _ip({
								{ flag = "SkillUseM1", label = "Use M1 / Basic" },
								{ flag = "SkillUse1", label = "Use Skill 1" },
								{ flag = "SkillUse2", label = "Use Skill 2" },
								{ flag = "SkillUse3", label = "Use Skill 3" },
								{ flag = "SkillUse4", label = "Use Skill 4" },
								{ flag = "SkillUseZ", label = "Use Skill Z" },
								{ flag = "SkillUseX", label = "Use Skill X" },
								{ flag = "SkillUseC", label = "Use Skill C" },
								{ flag = "SkillUseV", label = "Use Skill V" },
								{ flag = "SkillUseUlt", label = "Use Ultimate (R)" },
							}) do
								if aM(a5.flag) then
									a4:AddToggle(a5.flag, {
										Text = a5.label,
										Default = ap[a5.flag] == _T,
										Callback = function(v)
											ap[a5.flag] = v == _T
										end,
									})
								end
							end
							a4:AddButton({
								Text = "Cast Full Rotation Now",
								Callback = function()
									_tks(function()
										aV.castFullRotation()
									end)
								end,
							})
							local a5 = aK:AddGroupbox("Summons, Lucky Spins & Traits", "sparkles")
							a2.SummonStatus = a5:AddLabel("Gems: - | Rerolls: - | Trait: -")
							if aM("SummonBanner") then
								a5:AddDropdown("SummonBanner", {
									Text = "Summon Banner",
									Values = { "Standard", "Limited", "Event", "Lucky" },
									Default = _ts(ap.SummonBanner or "Standard"),
									Callback = function(v)
										if type(v) == "string" then
											ap.SummonBanner = v
										end
									end,
								})
							end
							if aM("SummonBatch") then
								a5:AddDropdown("SummonBatch", {
									Text = "Summon Batch",
									Values = { "1x", "5x", "10x" },
									Default = _ts(ap.SummonBatch or "1x"),
									Callback = function(v)
										if type(v) == "string" then
											ap.SummonBatch = v
										end
									end,
								})
							end
							if aM("SummonDelay") then
								a5:AddSlider("SummonDelay", {
									Text = "Auto Summon Delay",
									Default = _tn(ap.SummonDelay) or 1.2,
									Min = 0.2,
									Max = 5.0,
									Decimals = 2,
									Suffix = "s",
									Callback = function(v)
										ap.SummonDelay = _tn(v) or 1.2
									end,
								})
							end
							if aM("AutoConvertGems") then
								a5:AddToggle("AutoConvertGems", {
									Text = "Auto Convert Gems -> Lucky Spins",
									Description = "Converts gems above Keep Gems (50 gems/spin) in lobby",
									Default = ap.AutoConvertGems == _T,
									Callback = function(v)
										ap.AutoConvertGems = v == _T
									end,
								})
							end
							if aM("KeepGemsAmount") then
								a5:AddSlider("KeepGemsAmount", {
									Text = "Keep Gems Reserve",
									Default = _tn(ap.KeepGemsAmount) or 500,
									Min = 0,
									Max = 25000,
									Decimals = 0,
									Callback = function(v)
										ap.KeepGemsAmount = _tn(v) or 500
									end,
								})
							end
							a5:AddButton({
								Text = "Convert Excess Gems Now",
								Callback = function()
									local a6 = aW.convertExcessGems()
									if an and an.Notify then
										an:Notify({
											Title = "Gem Conversion",
											Description = _sf("Converted %d lucky spin(s)", a6),
											Time = 3,
										})
									end
								end,
							})
							local a6 = aX.getUnlockedCharacters()
							if #a6 == 0 then
								a6 = { "Slot1" }
							end
							if aM("TraitTargetChar") then
								a5:AddDropdown("TraitTargetChar", {
									Text = "Trait Reroll Character",
									Values = a6,
									Default = _ts(ap.TraitTargetChar ~= "" and ap.TraitTargetChar or a6[1]),
									Callback = function(v)
										if type(v) == "string" then
											ap.TraitTargetChar = v
										end
									end,
								})
							end
							if aM("TraitTargetList") then
								a5:AddInput("TraitTargetList", {
									Text = "Target Traits (comma list)",
									Default = _ts(ap.TraitTargetList or ""),
									Placeholder = "Mythic, Monarch, Celestial...",
									Callback = function(v)
										ap.TraitTargetList = _ts(v or "")
									end,
								})
							end
							if aM("TraitPityTarget") then
								a5:AddInput("TraitPityTarget", {
									Text = "Trait Pity ID",
									Default = _ts(ap.TraitPityTarget or ""),
									Placeholder = "Trait ID...",
									Callback = function(v)
										ap.TraitPityTarget = _ts(v or "")
									end,
								})
							end
							if aM("AutoTraitReroll") then
								a5:AddToggle("AutoTraitReroll", {
									Text = "Auto Reroll Trait",
									Description = "Rerolls until Target Traits match or rerolls run out",
									Default = ap.AutoTraitReroll == _T,
									Callback = function(v)
										ap.AutoTraitReroll = v == _T
									end,
								})
							end
							a5:AddButton({
								Text = "Refresh Unlocked Characters",
								Callback = function()
									local a7 = aX.getUnlockedCharacters()
									local a8 = an and an.Options and an.Options.TraitTargetChar
									if a8 and type(a8.SetValues) == "function" and #a7 > 0 then
										a8:SetValues(a7)
									end
								end,
							})
							a5:AddButton({
								Text = "Set Trait Pity Target",
								Callback = function()
									aX.setPityTarget()
								end,
							})
							a5:AddButton({
								Text = "Reroll Trait Once",
								Callback = function()
									aX.rerollOnce()
								end,
							})
							local a7 = aK:AddGroupbox("Stat Points, Upgrades & Rebirth", "trending-up")
							a2.ProgStatus = a7:AddLabel("Lvl: - | StatPts: 0 | PassXP: 0")
							if aM("AutoAllocateStats") then
								a7:AddToggle("AutoAllocateStats", {
									Text = "Auto Allocate Stat Points",
									Default = ap.AutoAllocateStats == _T,
									Callback = function(v)
										ap.AutoAllocateStats = v == _T
									end,
								})
							end
							if aM("StatPrimary") then
								a7:AddDropdown("StatPrimary", {
									Text = "Primary Stat",
									Values = { "Attack", "Strength", "Health", "Defense", "Crit", "Speed", "Special" },
									Default = _ts(ap.StatPrimary or "Attack"),
									Callback = function(v)
										if type(v) == "string" then
											ap.StatPrimary = v
										end
									end,
								})
							end
							if aM("StatSecondary") then
								a7:AddDropdown("StatSecondary", {
									Text = "Secondary Stat",
									Values = { "Crit", "Attack", "Strength", "Health", "Defense", "Speed", "Special" },
									Default = _ts(ap.StatSecondary or "Crit"),
									Callback = function(v)
										if type(v) == "string" then
											ap.StatSecondary = v
										end
									end,
								})
							end
							if aM("StatBatchSize") then
								a7:AddSlider("StatBatchSize", {
									Text = "Stat Points Per Batch",
									Default = _tn(ap.StatBatchSize) or 5,
									Min = 1,
									Max = 100,
									Decimals = 0,
									Callback = function(v)
										ap.StatBatchSize = _tn(v) or 5
									end,
								})
							end
							if aM("AutoUpgradeMastery") then
								a7:AddToggle("AutoUpgradeMastery", {
									Text = "Auto Upgrade / Limit Break",
									Default = ap.AutoUpgradeMastery == _T,
									Callback = function(v)
										ap.AutoUpgradeMastery = v == _T
									end,
								})
							end
							if aM("AutoRebirth") then
								a7:AddToggle("AutoRebirth", {
									Text = "Auto Rebirth / Ascend",
									Default = ap.AutoRebirth == _T,
									Callback = function(v)
										ap.AutoRebirth = v == _T
									end,
								})
							end
							if aM("RebirthMinLevel") then
								a7:AddSlider("RebirthMinLevel", {
									Text = "Rebirth Min Level",
									Default = _tn(ap.RebirthMinLevel) or 50,
									Min = 1,
									Max = 500,
									Decimals = 0,
									Callback = function(v)
										ap.RebirthMinLevel = _tn(v) or 50
									end,
								})
							end
							a7:AddButton({
								Text = "Allocate Stat Batch Now",
								Callback = function()
									aY.allocateStatBatch()
								end,
							})
							a7:AddButton({
								Text = "Attempt Rebirth Now",
								Callback = function()
									aY.attemptRebirth()
								end,
							})
							local a8 = aK:AddGroupbox("Quests, Rewards & Codes", "scroll")
							if aM("AutoClaimQuests") then
								a8:AddToggle("AutoClaimQuests", {
									Text = "Auto Claim Quest Rewards",
									Default = ap.AutoClaimQuests == _T,
									Callback = function(v)
										ap.AutoClaimQuests = v == _T
									end,
								})
							end
							if aM("AutoAcceptQuests") then
								a8:AddToggle("AutoAcceptQuests", {
									Text = "Auto Accept Nearby Quests",
									Default = ap.AutoAcceptQuests == _T,
									Callback = function(v)
										ap.AutoAcceptQuests = v == _T
									end,
								})
							end
							if aM("AutoClaimAchievements") then
								a8:AddToggle("AutoClaimAchievements", {
									Text = "Auto Claim Achievements",
									Default = ap.AutoClaimAchievements == _T,
									Callback = function(v)
										ap.AutoClaimAchievements = v == _T
									end,
								})
							end
							if aM("AutoClaimSeasonPass") then
								a8:AddToggle("AutoClaimSeasonPass", {
									Text = "Auto Claim Season Pass",
									Default = ap.AutoClaimSeasonPass == _T,
									Callback = function(v)
										ap.AutoClaimSeasonPass = v == _T
									end,
								})
							end
							if aM("AutoClaimDaily") then
								a8:AddToggle("AutoClaimDaily", {
									Text = "Auto Claim Daily Rewards",
									Default = ap.AutoClaimDaily == _T,
									Callback = function(v)
										ap.AutoClaimDaily = v == _T
									end,
								})
							end
							if aM("BulkCodesList") then
								a8:AddInput("BulkCodesList", {
									Text = "Custom Codes (comma list)",
									Default = _ts(ap.BulkCodesList or ""),
									Placeholder = "CODE1, CODE2, CODE3...",
									Callback = function(v)
										ap.BulkCodesList = _ts(v or "")
									end,
								})
							end
							a8:AddButton({
								Text = "Claim All Quests & Rewards",
								Callback = function()
									aZ.claimAllQuests()
									aZ.claimAchievementsAndPass()
								end,
							})
							a8:AddButton({
								Text = "Redeem Known & Custom Codes",
								Callback = function()
									_tks(function()
										local a9 = a0.redeemBulkCodes()
										if an and an.Notify then
											an:Notify({
												Title = "Codes",
												Description = _sf("Submitted %d code(s)", a9),
												Time = 3,
											})
										end
									end)
								end,
							})
							local a9 = aK:AddGroupbox("Items, Crafting & Sell Filters", "package")
							a2.ItemStatus = a9:AddLabel("Inv: 0 | Sellable: 0 | Sold: 0 | Crafted: 0")
							if aM("AutoCollectDrops") then
								a9:AddToggle("AutoCollectDrops", {
									Text = "Auto Collect Drops / Orbs",
									Default = ap.AutoCollectDrops == _T,
									Callback = function(v)
										ap.AutoCollectDrops = v == _T
									end,
								})
							end
							if aM("AutoCraftAccessory") then
								a9:AddToggle("AutoCraftAccessory", {
									Text = "Auto Craft Accessories",
									Default = ap.AutoCraftAccessory == _T,
									Callback = function(v)
										ap.AutoCraftAccessory = v == _T
									end,
								})
							end
							if aM("CraftRecipeName") then
								a9:AddInput("CraftRecipeName", {
									Text = "Craft Recipe Filter",
									Default = _ts(ap.CraftRecipeName or ""),
									Placeholder = "Blank = any affordable recipe",
									Callback = function(v)
										ap.CraftRecipeName = _ts(v or "")
									end,
								})
							end
							if aM("AutoEquipBest") then
								a9:AddToggle("AutoEquipBest", {
									Text = "Auto Equip Best Accessory",
									Default = ap.AutoEquipBest == _T,
									Callback = function(v)
										ap.AutoEquipBest = v == _T
									end,
								})
							end
							if aM("AutoSellItems") then
								a9:AddToggle("AutoSellItems", {
									Text = "Auto Sell Filtered Items",
									Description = "Sells items matching filter while protecting locked/equipped",
									Default = ap.AutoSellItems == _T,
									Callback = function(v)
										ap.AutoSellItems = v == _T
									end,
								})
							end
							if aM("SellMaxRarity") then
								a9:AddDropdown("SellMaxRarity", {
									Text = "Max Rarity To Sell",
									Values = { "Common", "Uncommon", "Rare", "Epic", "Legendary" },
									Default = _ts(ap.SellMaxRarity or "Rare"),
									Callback = function(v)
										if type(v) == "string" then
											ap.SellMaxRarity = v
										end
									end,
								})
							end
							if aM("KeepBestDuplicate") then
								a9:AddToggle("KeepBestDuplicate", {
									Text = "Keep Best Copy Per Name",
									Default = ap.KeepBestDuplicate == _T,
									Callback = function(v)
										ap.KeepBestDuplicate = v == _T
									end,
								})
							end
							if aM("ProtectLockedItems") then
								a9:AddToggle("ProtectLockedItems", {
									Text = "Protect Locked / Favorited",
									Default = ap.ProtectLockedItems == _T,
									Callback = function(v)
										ap.ProtectLockedItems = v == _T
									end,
								})
							end
							if aM("MinKeepPower") then
								a9:AddSlider("MinKeepPower", {
									Text = "Keep Min Power Threshold",
									Default = _tn(ap.MinKeepPower) or 0,
									Min = 0,
									Max = 50000,
									Decimals = 0,
									Callback = function(v)
										ap.MinKeepPower = _tn(v) or 0
									end,
								})
							end
							a9:AddButton({
								Text = "Preview Sell Filter",
								Callback = function()
									local a_, ba = a1.runSellFilter(_T)
									if an and an.Notify then
										an:Notify({
											Title = "Sell Filter Preview",
											Description = _sf("%d of %d items match sell filter", a_, ba),
											Time = 4,
										})
									end
								end,
							})
							a9:AddButton({
								Text = "Run Sell Filter Now",
								Callback = function()
									local a_, ba = a1.runSellFilter(_F)
									if an and an.Notify then
										an:Notify({
											Title = "Auto Sell",
											Description = _sf("Submitted %d of %d items for sale", a_, ba),
											Time = 4,
										})
									end
								end,
							})
							a9:AddButton({
								Text = "Craft Target Accessory Now",
								Callback = function()
									a1.craftTargetAccessory()
								end,
							})
							a9:AddButton({
								Text = "Collect Nearby Drops",
								Callback = function()
									a1.collectDrops()
								end,
							})
						end
					end
					do
						local a3 = 0
						local a4 = 0
						local a5 = 0
						local a6 = 0
						_tin(S.StepHooks, {
							name = "RaidExt_QueueAndBossStep",
							fn = function(dt)
								if S.Unloaded then
									return
								end
								aT.syncBossBarWatcher()
								aU.stepBossCombat(dt)
								local a7 = os.clock()
								if (a7 - a3) >= 0.45 then
									a3 = a7
									aS.stepAutoQueue()
									aS.stepRunAutomation()
								end
							end,
						})
						_tin(S.StepHooks, {
							name = "RaidExt_SkillRotationStep",
							fn = function()
								if S.Unloaded then
									return
								end
								aV.stepRotation()
							end,
						})
						_tin(S.StepHooks, {
							name = "RaidExt_SummonAndTraitStep",
							fn = function()
								if S.Unloaded then
									return
								end
								local a7 = os.clock()
								if (a7 - a4) < 0.25 then
									return
								end
								a4 = a7
								aW.stepAutoSummon()
								aX.stepAutoReroll()
							end,
						})
						_tin(S.StepHooks, {
							name = "RaidExt_ProgressionAndItemsStep",
							fn = function()
								if S.Unloaded then
									return
								end
								local a7 = os.clock()
								if (a7 - a5) < 0.35 then
									return
								end
								a5 = a7
								aY.stepProgression()
								aZ.stepQuestsAndRewards()
								a1.stepItems()
							end,
						})
						_tin(S.StepHooks, {
							name = "RaidExt_StatusSyncStep",
							fn = function()
								if S.Unloaded then
									return
								end
								local a7 = os.clock()
								if (a7 - a6) < 0.85 then
									return
								end
								a6 = a7
								aS.checkShadowGateWebhook()
								if a2.BossStatus and a2.BossStatus.SetText then
									a2.BossStatus:SetText(aT.formatBossStatus())
								end
								if a2.GateStatus and a2.GateStatus.SetText then
									a2.GateStatus:SetText(aS.formatShadowGateStatus())
								end
								if a2.TrialsStatus and a2.TrialsStatus.SetText then
									a2.TrialsStatus:SetText(aS.formatTrialsStatus())
								end
								if a2.AoEStatus and a2.AoEStatus.SetText then
									a2.AoEStatus:SetText(_sf("AoE Hazards: %d active", aU.getHazardCount()))
								end
								if a2.SummonStatus and a2.SummonStatus.SetText then
									a2.SummonStatus:SetText(aW.formatStatus())
								end
								if a2.ProgStatus and a2.ProgStatus.SetText then
									a2.ProgStatus:SetText(aY.formatStatus())
								end
								if a2.ItemStatus and a2.ItemStatus.SetText then
									a2.ItemStatus:SetText(a1.formatStatus())
								end
							end,
						})
						_tin(S.UnloadHooks, function()
							ap.AutoBossFarm = _F
							ap.AutoSkillRotation = _F
							ap.AutoSummon = _F
							ap.AutoTraitReroll = _F
							ap.AutoAllocateStats = _F
							ap.AutoUpgradeMastery = _F
							ap.AutoRebirth = _F
							ap.AutoClaimQuests = _F
							ap.AutoAcceptQuests = _F
							ap.AutoClaimAchievements = _F
							ap.AutoClaimSeasonPass = _F
							ap.AutoClaimDaily = _F
							ap.AutoCollectDrops = _F
							ap.AutoCraftAccessory = _F
							ap.AutoEquipBest = _F
							ap.AutoSellItems = _F
							ap.AutoQueueRaid = _F
							ap.AutoStartVote = _F
							ap.AutoFateBlessing = _F
							aT.reset()
							aU.reset()
							aV.reset()
							aW.reset()
							aY.reset()
							a1.reset()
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
					local S = am.S or {}
					local aq = am.State or S.State or {}
					local ar = am.Connections or S.Connections or {}
					local as = am.EspObjects or {}
					local at = am.SavedOriginals or {}
					S.State = S.State or aq
					S.Connections = S.Connections or ar
					S.TempConnections = S.TempConnections or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					local au = am.CLEAN_SLUG or "Anime_Zero_RE_RUNS"
					local av = am.MoveExt or {}
					local aw = am.VisualsExt or {}
					am.MoveExt = av
					am.VisualsExt = aw
					av._RegisteredButtons = av._RegisteredButtons or {}
					aw._RegisteredButtons = aw._RegisteredButtons or {}
					local ax = {}
					local ay = {}
					local az = {}
					local aA = {}
					local aB = {}
					local aC = {}
					local aD = {}
					local aE = {}
					local aF = {
						Unloaded = _F,
						Conns = {},
						StepTimes = { Move = 0, Travel = 0, Lighting = 0, Alerts = 0, Perf = 0, Streamer = 0, HopTimer = 0 },
						Fly = { Active = _F, CFrame = nil },
						Freecam = { Active = _F, CFrame = nil, Yaw = 0, Pitch = 0, AnchoredRoot = _F },
						AirWalkPart = nil,
						ActiveTween = nil,
						TweenToken = 0,
						LastClickTpAt = 0,
						LastVoidRescueAt = 0,
						SpinAngle = 0,
						AttachAngle = 0,
						SpectatingPlayer = nil,
						RainbowHue = 0,
						Drawings = {
							Supported = nil,
							Players = {},
							Mobs = {},
							Bosses = {},
							Objectives = {},
							Drops = {},
							Custom = {},
							Crosshair = nil,
						},
						EspBuckets = { Players = {}, Mobs = {}, Bosses = {}, Objectives = {}, Drops = {}, Custom = {} },
						CustomTargets = {},
						OrigLighting = nil,
						OrigAtmosphere = {},
						OrigCam = { FOV = nil, MaxZoom = nil, MinZoom = nil },
						OrigCrosshairEnabled = nil,
						OrigGfxState = {},
						OrigPromptDurations = {},
						Caches = {
							Noclip = {},
							Landmarks = {},
							LandmarkMap = {},
							Waypoints = {},
							ServerList = {},
							ServerRaw = {},
							RecentServers = {},
							RecentLookup = {},
							StreamerText = {},
							ChatHooked = {},
						},
						Alerts = {
							LastGateLeft = nil,
							LastBossImmune = _F,
							LastBossTag = nil,
							LastLowHpSent = _F,
							BossTagConns = {},
						},
						Webhook = { UsedTimestamps = {}, ReadyAt = 0, LastSentAt = 0 },
						HopTimer = { Running = _F, Deadline = 0 },
						AntiKickInstalled = _F,
						RejoinTriggered = _F,
						HopBusy = _F,
						FpsAccumulator = 0,
						FpsFrames = 0,
						CurrentFps = 60,
						Labels = { Perf = nil, HopTimer = nil, Status = nil },
					}
					av.Runtime = aF
					av.Util = ax
					av.Movement = ay
					av.Travel = az
					aw.Runtime = aF
					aw.Util = ax
					aw.Movement = ay
					aw.Travel = az
					aw.ESP = aA
					aw.World = aB
					aw.Utility = aC
					aw.Server = aD
					aw.Webhook = aE
					do
						local aG = nil
						do
							local gg = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(gg) == "function" then
								local ok, aH = _pc(gg)
								if ok and type(aH) == "table" then
									aG = aH
								end
							end
						end
						function ax.resolveExec(aH)
							if type(aH) ~= "string" then
								return nil
							end
							if type(aG) == "table" then
								local aI = _rg(aG, aH)
								if aI ~= nil then
									return aI
								end
							end
							return _rg(_G, aH)
						end
						function ax.cloneref(aH)
							if _tf(aH) ~= "Instance" then
								return aH
							end
							local cr = ax.resolveExec("cloneref")
							if type(cr) == "function" then
								local ok, aI = _pc(cr, aH)
								if ok and _tf(aI) == "Instance" then
									return aI
								end
							end
							return aH
						end
						function ax.getService(aH)
							if game and type(game.GetService) == "function" then
								local ok, aI = _pc(game.GetService, game, aH)
								if ok and aI then
									return ax.cloneref(aI)
								end
							end
							return nil
						end
						local aH = am.Players or ax.getService("Players")
						local aI = am.ReplicatedStorage or ax.getService("ReplicatedStorage")
						local aJ = am.RunService or ax.getService("RunService")
						local aK = am.Lighting or ax.getService("Lighting")
						local aL = am.UserInputService or ax.getService("UserInputService")
						local aM = am.TeleportService or ax.getService("TeleportService")
						local aN = am.HttpService or ax.getService("HttpService")
						local aO = am.TweenService or ax.getService("TweenService")
						local aP = am.VirtualUser or ax.getService("VirtualUser")
						local aQ = am.ProximityPromptService or ax.getService("ProximityPromptService")
						local aR = ax.getService("GuiService")
						local aS = ax.getService("CoreGui")
						local aT = ax.getService("Stats")
						ax.Services = {
							Players = aH,
							ReplicatedStorage = aI,
							RunService = aJ,
							Lighting = aK,
							UserInputService = aL,
							TeleportService = aM,
							HttpService = aN,
							TweenService = aO,
							VirtualUser = aP,
							ProximityPromptService = aQ,
							GuiService = aR,
							CoreGui = aS,
							Stats = aT,
						}
						function ax.getWorkspace()
							if workspace ~= nil then
								return workspace
							end
							return ax.getService("Workspace")
						end
						function ax.getCamera()
							local ws = ax.getWorkspace()
							if not ws then
								return nil
							end
							local ok, aU = _pc(function()
								return ws.CurrentCamera
							end)
							if ok and aU then
								return aU
							end
							return nil
						end
						function ax.getLocalPlayer()
							if am.LocalPlayer then
								return am.LocalPlayer
							end
							if aH then
								return aH.LocalPlayer
							end
							return nil
						end
						function ax.getCharacter(aU)
							local aV = aU or ax.getLocalPlayer()
							if not aV then
								return nil
							end
							local ok, aW = _pc(function()
								return aV.Character
							end)
							if ok and _tf(aW) == "Instance" then
								return aW
							end
							return nil
						end
						function ax.getRoot(aU)
							local aV = aU or ax.getCharacter()
							if not aV or type(aV.FindFirstChild) ~= "function" then
								return nil
							end
							return aV:FindFirstChild("HumanoidRootPart")
								or aV:FindFirstChild("Torso")
								or aV:FindFirstChild("UpperTorso")
								or aV.PrimaryPart
						end
						function ax.getHumanoid(aU)
							local aV = aU or ax.getCharacter()
							if not aV or type(aV.FindFirstChildOfClass) ~= "function" then
								return nil
							end
							return aV:FindFirstChildOfClass("Humanoid")
						end
						function ax.safeCall(aU, fn, ...)
							if type(am.safeCall) == "function" then
								return am.safeCall(aU, fn, ...)
							end
							if type(fn) ~= "function" then
								return _F, "invalid callback"
							end
							local ok, aV = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:" .. _ts(au) .. ":Module03] " .. _ts(aU) .. ": " .. _ts(aV))
							end
							return ok, aV
						end
						function ax.isUnloaded()
							if aF.Unloaded then
								return _T
							end
							if S and S.Unloaded then
								return _T
							end
							if an and an.Unloaded then
								return _T
							end
							return _F
						end
						function ax.getNow()
							return os.clock()
						end
						function ax.trim(aU)
							if type(aU) ~= "string" then
								return ""
							end
							local m = _smt(aU, "^%s*(.-)%s*$")
							return m or ""
						end
						function ax.readFlag(aU, aV)
							if type(aq) == "table" and aq[aU] ~= nil then
								return aq[aU]
							end
							if an then
								local aW = an.Flags
								if type(aW) == "table" and aW[aU] ~= nil then
									return aW[aU]
								end
								local aX = an.Options
								if type(aX) == "table" and type(aX[aU]) == "table" and aX[aU].Value ~= nil then
									return aX[aU].Value
								end
								local aY = an.Toggles
								if type(aY) == "table" and type(aY[aU]) == "table" and aY[aU].Value ~= nil then
									return aY[aU].Value
								end
							end
							return aV
						end
						function ax.setFlag(aU, aV)
							if type(aq) == "table" then
								aq[aU] = aV
							end
							if an then
								if type(an.Flags) == "table" then
									an.Flags[aU] = aV
								end
								local aW = an.Options
								if
									type(aW) == "table"
									and type(aW[aU]) == "table"
									and type(aW[aU].SetValue) == "function"
								then
									_pc(aW[aU].SetValue, aW[aU], aV)
								end
								local aX = an.Toggles
								if
									type(aX) == "table"
									and type(aX[aU]) == "table"
									and type(aX[aU].SetValue) == "function"
								then
									_pc(aX[aU].SetValue, aX[aU], aV)
								end
							end
						end
						function ax.notify(aU, aV, aW, aX)
							if an and type(an.Notify) == "function" then
								_pc(
									an.Notify,
									an,
									{ Title = _ts(aU or "Anime Zero"), Description = _ts(aV or ""), Time = _tn(aW) or 3, Type = aX }
								)
							end
						end
						function ax.canAddControl(aU)
							if not an or type(an.Options) ~= "table" then
								return _F
							end
							return an.Options[aU] == nil and (not an.Toggles or an.Toggles[aU] == nil)
						end
						function ax.canAddButton(aU)
							if not an then
								return _F
							end
							if av._RegisteredButtons[aU] or aw._RegisteredButtons[aU] then
								return _F
							end
							if type(an.Buttons) == "table" then
								for _, aV in _ip(an.Buttons) do
									if type(aV) == "table" and aV.name == aU then
										return _F
									end
								end
							end
							return _T
						end
						function ax.markButtonAdded(aU, aV)
							if aV == "Move" then
								av._RegisteredButtons[aU] = _T
							else
								aw._RegisteredButtons[aU] = _T
							end
						end
						function ax.clearConn(aU)
							local c = aF.Conns[aU]
							if c then
								_pc(function()
									c:Disconnect()
								end)
								aF.Conns[aU] = nil
							end
							if ar and ar[aU] then
								_pc(function()
									ar[aU]:Disconnect()
								end)
								ar[aU] = nil
							end
						end
						function ax.trackConn(aU, aV)
							ax.clearConn(aU)
							if aV then
								aF.Conns[aU] = aV
								if ar then
									ar[aU] = aV
								end
							end
							return aV
						end
						function ax.registerStepHook(aU, fn)
							S.StepHooks = S.StepHooks or {}
							_tin(S.StepHooks, { name = aU, fn = fn })
						end
						function ax.registerRenderHook(aU, fn)
							S.RenderHooks = S.RenderHooks or {}
							_tin(S.RenderHooks, { name = aU, fn = fn })
						end
						function ax.registerUnloadHook(fn)
							S.UnloadHooks = S.UnloadHooks or {}
							_tin(S.UnloadHooks, fn)
						end
						function ax.formatDuration(aU)
							local n = _mx(0, _mf(_tn(aU) or 0))
							if n >= 3600 then
								return _sf("%dh %02dm", _mf(n / 3600), _mf((n % 3600) / 60))
							end
							if n >= 60 then
								return _sf("%dm %02ds", _mf(n / 60), n % 60)
							end
							return _sf("%ds", n)
						end
						function ax.formatNumber(aU)
							local n = _tn(aU) or 0
							if n >= 1e9 then
								return _sf("%.2fB", n / 1e9)
							elseif n >= 1e6 then
								return _sf("%.2fM", n / 1e6)
							elseif n >= 1e3 then
								return _sf("%.1fK", n / 1e3)
							end
							return _ts(_mf(n))
						end
						function ax.maskText(aU)
							local aV = _ts(aU or "")
							if not ax.readFlag("StreamerMode", _F) then
								return aV
							end
							if not aH then
								return aV
							end
							local lp = ax.getLocalPlayer()
							for _, aW in _ip(aH:GetPlayers()) do
								local aX = (aW == lp) and "me" or "a player"
								for _, nm in _ip({ aW.Name, aW.DisplayName }) do
									if type(nm) == "string" and #nm >= 3 then
										local aY = _sgs(nm, "(%p)", "%%%1")
										aV = _sgs(aV, aY, aX)
									end
								end
							end
							return aV
						end
						function ax.getAttr(aU, aV)
							if _tf(aU) ~= "Instance" or type(aU.GetAttribute) ~= "function" then
								return nil
							end
							local ok, aW = _pc(aU.GetAttribute, aU, aV)
							if ok then
								return aW
							end
							return nil
						end
						function ax.ensureDir(aU)
							local aV = ax.resolveExec("makefolder")
							local aW = ax.resolveExec("isfolder")
							if type(aV) ~= "function" then
								return _F
							end
							local aX = ""
							for aY in string.gmatch(aU, "[^/]+") do
								aX = aX == "" and aY or (aX .. "/" .. aY)
								local aZ = _F
								if type(aW) == "function" then
									local ok, a0 = _pc(aW, aX)
									aZ = ok and a0 == _T
								end
								if not aZ then
									_pc(aV, aX)
								end
							end
							return _T
						end
						function ax.readFileSafe(aU)
							local aV = ax.resolveExec("isfile")
							local aW = ax.resolveExec("readfile")
							if type(aW) ~= "function" then
								return nil
							end
							if type(aV) == "function" then
								local aX, aY = _pc(aV, aU)
								if not aX or not aY then
									return nil
								end
							end
							local ok, aX = _pc(aW, aU)
							if ok and type(aX) == "string" then
								return aX
							end
							return nil
						end
						function ax.writeFileSafe(aU, aV)
							local aW = ax.resolveExec("writefile")
							if type(aW) ~= "function" then
								return _F
							end
							local aX = _smt(aU, "^(.*)/[^/]+$")
							if aX and #aX > 0 then
								ax.ensureDir(aX)
							end
							local ok = _pc(aW, aU, _ts(aV or ""))
							return ok == _T
						end
						function ax.readJsonSafe(aU)
							local aV = ax.readFileSafe(aU)
							if not aV or aV == "" or not aN then
								return nil
							end
							local ok, aW = _pc(aN.JSONDecode, aN, aV)
							if ok then
								return aW
							end
							return nil
						end
						function ax.writeJsonSafe(aU, aV)
							if not aN then
								return _F
							end
							local ok, aW = _pc(aN.JSONEncode, aN, aV)
							if not ok or type(aW) ~= "string" then
								return _F
							end
							return ax.writeFileSafe(aU, aW)
						end
						function ax.httpRequest(aU)
							local aV = ax.resolveExec("request") or ax.resolveExec("http_request")
							if not aV then
								local aW = ax.resolveExec("syn")
								if type(aW) == "table" and type(aW.request) == "function" then
									aV = aW.request
								end
							end
							if not aV then
								local aW = ax.resolveExec("http")
								if type(aW) == "table" and type(aW.request) == "function" then
									aV = aW.request
								end
							end
							if type(aV) == "function" then
								local ok, aW = _pc(aV, aU)
								if ok and type(aW) == "table" then
									return aW
								end
							end
							if
								type(aU) == "table"
								and (not aU.Method or aU.Method == "GET")
								and type(aU.Url) == "string"
							then
								local aW, aX = _pc(game.HttpGet, game, aU.Url)
								if aW and type(aX) == "string" then
									return { Success = _T, StatusCode = 200, Body = aX }
								end
							end
							return nil
						end
						function ax.copyToClipboard(aU, aV)
							local aW = ax.resolveExec("setclipboard") or ax.resolveExec("toclipboard")
							if type(aW) == "function" then
								local ok = _pc(aW, _ts(aU or ""))
								if ok then
									ax.notify(aV or "Clipboard", "Copied to clipboard", 2.5)
									return _T
								end
							end
							ax.notify(aV or "Clipboard", "Clipboard unavailable on this executor", 3)
							return _F
						end
						function ax.getBossBarState()
							local lp = ax.getLocalPlayer()
							if not lp or type(lp.FindFirstChild) ~= "function" then
								return _F, _F, nil, nil
							end
							local pg = lp:FindFirstChild("PlayerGui")
							if not pg then
								return _F, _F, nil, nil
							end
							local aU = pg:FindFirstChild("BossBar")
							if not aU or not aU.Enabled then
								return _F, _F, nil, nil
							end
							local aV = aU:FindFirstChild("Header", _T)
							if not aV then
								return _T, _F, nil, nil
							end
							local aW = aV:FindFirstChild("Tag")
							local aX = aV:FindFirstChild("Title")
							local aY = aX and aX:IsA("TextLabel") and _ts(aX.Text) or nil
							local aZ = _F
							if aW and aW.Visible then
								local a0 = _ts(aW.Text or "")
								if _sfi(a0, "IMMUNE", 1, _T) then
									aZ = _T
								end
							end
							return _T, aZ, aY, aW
						end
						function ax.collectEnemies()
							if type(am.collectEnemies) == "function" then
								local ok, aU = _pc(am.collectEnemies)
								if ok and type(aU) == "table" then
									return aU
								end
							end
							local ws = ax.getWorkspace()
							if not ws then
								return {}
							end
							local aU = ws:FindFirstChild("World")
							local aV = {
								aU and aU:FindFirstChild("Enemies"),
								ws:FindFirstChild("Enemies"),
								ws:FindFirstChild("Mobs"),
							}
							local aW = {}
							local aX = {}
							for _, aY in _ip(aV) do
								if aY then
									for _, aZ in _ip(aY:GetChildren()) do
										if
											not aX[aZ]
											and aZ:IsA("Model")
											and (not aH or not aH:GetPlayerFromCharacter(aZ))
										then
											local a0 = aZ:FindFirstChildOfClass("Humanoid")
											local a1 = aZ:FindFirstChild("HumanoidRootPart")
											if a0 and a1 and a0.Health > 0 then
												aX[aZ] = _T
												_tin(aW, aZ)
											end
										end
									end
								end
							end
							return aW
						end
					end
					do
						local aG = ax.Services.UserInputService
						function ay.stopFly()
							aF.Fly.Active = _F
							aF.Fly.CFrame = nil
							if at.FlyBV then
								_pc(function()
									at.FlyBV:Destroy()
								end)
								at.FlyBV = nil
							end
							if at.FlyBG then
								_pc(function()
									at.FlyBG:Destroy()
								end)
								at.FlyBG = nil
							end
							local aH = ax.getHumanoid()
							if aH then
								aH.PlatformStand = _F
							end
						end
						function ay.computeFlyDirection()
							local aH = ax.getCamera()
							if not aH or not aG then
								return _V3.zero, nil
							end
							local aI = _V3.zero
							if aG:IsKeyDown(Enum.KeyCode.W) then
								aI = aI + aH.CFrame.LookVector
							end
							if aG:IsKeyDown(Enum.KeyCode.S) then
								aI = aI - aH.CFrame.LookVector
							end
							if aG:IsKeyDown(Enum.KeyCode.D) then
								aI = aI + aH.CFrame.RightVector
							end
							if aG:IsKeyDown(Enum.KeyCode.A) then
								aI = aI - aH.CFrame.RightVector
							end
							local aJ = _tn(ax.readFlag("FlyVerticalMult", 1)) or 1
							if aG:IsKeyDown(Enum.KeyCode.Space) then
								aI = aI + _vn(0, aJ, 0)
							end
							if aG:IsKeyDown(Enum.KeyCode.LeftShift) or aG:IsKeyDown(Enum.KeyCode.LeftControl) then
								aI = aI - _vn(0, aJ, 0)
							end
							return aI, aH
						end
						function ay.renderStep(dt)
							local aH = ax.readFlag("Fly", _F)
							local aI = _ts(ax.readFlag("FlyMode", "BodyVelocity"))
							if not aH then
								if aF.Fly.Active then
									ay.stopFly()
								end
								return
							end
							if aI == "BodyVelocity" then
								aF.Fly.Active = _F
								return
							end
							if ar.Fly then
								_pc(function()
									ar.Fly:Disconnect()
								end)
								ar.Fly = nil
							end
							if at.FlyBV then
								_pc(function()
									at.FlyBV:Destroy()
								end)
								at.FlyBV = nil
							end
							if at.FlyBG then
								_pc(function()
									at.FlyBG:Destroy()
								end)
								at.FlyBG = nil
							end
							local aJ = ax.getRoot()
							local aK = ax.getHumanoid()
							local aL, aM = ay.computeFlyDirection()
							if not aJ or not aK or not aM then
								return
							end
							aF.Fly.Active = _T
							local aN = _tn(ax.readFlag("FlySpeed", 90)) or 90
							local aO = _mc(_tn(dt) or 0.016, 0.001, 0.1)
							if aI == "CFrame" then
								aK.PlatformStand = _T
								aJ.AssemblyLinearVelocity = _V3.zero
								aJ.AssemblyAngularVelocity = _V3.zero
								local aP = aL.Magnitude > 0 and (aL.Unit * aN * aO) or _V3.zero
								local aQ = aJ.Position + aP
								local aR = aM.CFrame.LookVector
								local aS = _vn(aR.X, 0, aR.Z)
								if aS.Magnitude > 0.01 then
									aJ.CFrame = _CF.lookAt(aQ, aQ + aS.Unit)
								else
									aJ.CFrame = _cf(aQ)
								end
							elseif aI == "Velocity" then
								aK.PlatformStand = _F
								if aL.Magnitude > 0 then
									aJ.AssemblyLinearVelocity = aL.Unit * aN
								else
									aJ.AssemblyLinearVelocity = _vn(0, 1.85, 0)
								end
							end
						end
						function ay.handleInfiniteJump()
							if ax.isUnloaded() then
								return
							end
							if not ax.readFlag("InfiniteJump", _F) then
								return
							end
							local aH = ax.getHumanoid()
							local aI = ax.getRoot()
							if not aH or not aI or aH.Health <= 0 then
								return
							end
							local aJ = _tn(ax.readFlag("InfiniteJumpPower", 55)) or 55
							_pc(function()
								aH:ChangeState(Enum.HumanoidStateType.Jumping)
							end)
							local aK = aI.AssemblyLinearVelocity
							aI.AssemblyLinearVelocity = _vn(aK.X, _mx(aK.Y, aJ), aK.Z)
						end
						function ay.resetSpeed()
							local aH = ax.getHumanoid()
							if aH then
								aH.WalkSpeed = 16
								aH.JumpPower = 50
							end
						end
						function ay.destroyAirWalk()
							if aF.AirWalkPart then
								_pc(function()
									aF.AirWalkPart:Destroy()
								end)
								aF.AirWalkPart = nil
							end
						end
						function ay.stepAirWalk()
							if not ax.readFlag("AirWalk", _F) then
								ay.destroyAirWalk()
								return
							end
							local aH = ax.getRoot()
							local ws = ax.getWorkspace()
							if not aH or not ws then
								return
							end
							if not aF.AirWalkPart or not aF.AirWalkPart.Parent then
								local p = _iw("Part")
								p.Name = "_ZeroAZ_AirWalk"
								p.Anchored = _T
								p.CanCollide = _T
								p.Transparency = 1
								p.Size = _vn(12, 1, 12)
								p.Parent = ws
								aF.AirWalkPart = p
							end
							local aI = (aH.Size.Y * 0.5) + 2.5
							aF.AirWalkPart.CFrame = _cf(aH.Position.X, aH.Position.Y - aI, aH.Position.Z)
						end
						function ay.restoreNoclip()
							for aH, aI in _pr(aF.Caches.Noclip) do
								if _tf(aH) == "Instance" and aH.Parent and aH:IsA("BasePart") then
									_pc(function()
										aH.CanCollide = aI
									end)
								end
							end
							table.clear(aF.Caches.Noclip)
						end
						function ay.restorePrompts()
							for aH, aI in _pr(aF.OrigPromptDurations) do
								if _tf(aH) == "Instance" and aH.Parent and aH:IsA("ProximityPrompt") then
									_pc(function()
										aH.HoldDuration = aI
									end)
								end
							end
							table.clear(aF.OrigPromptDurations)
						end
						function ay.stepVoidSafety()
							if not ax.readFlag("NoVoidFall", _F) then
								return
							end
							local aH = ax.getNow()
							if aH - aF.LastVoidRescueAt < 0.5 then
								return
							end
							local aI = ax.getRoot()
							if not aI then
								return
							end
							local aJ = _tn(ax.readFlag("VoidFloorY", -180)) or -180
							if aI.Position.Y < aJ then
								aF.LastVoidRescueAt = aH
								aI.AssemblyLinearVelocity = _V3.zero
								aI.CFrame = _cf(aI.Position.X, _mx(aJ + 120, 45), aI.Position.Z)
								ax.notify("Void Safety", "Rescued character from void", 2)
							end
						end
						function ay.stepSpinBot(dt)
							if not ax.readFlag("SpinBot", _F) then
								return
							end
							local aH = ax.getRoot()
							if not aH then
								return
							end
							local aI = _tn(ax.readFlag("SpinSpeed", 12)) or 12
							aF.SpinAngle = (aF.SpinAngle + aI * (_tn(dt) or 0.016)) % (math.pi * 2)
							local aJ = aH.Position
							aH.CFrame = _cf(aJ) * _ca(0, aF.SpinAngle, 0)
						end
						function ay.handleClickTeleport(aH, aI)
							if aI or ax.isUnloaded() then
								return
							end
							if not ax.readFlag("ClickTeleport", _F) or not aG then
								return
							end
							if aH.UserInputType ~= Enum.UserInputType.MouseButton1 then
								return
							end
							local aJ = _ts(ax.readFlag("ClickTPKey", "LeftControl"))
							local aK = Enum.KeyCode[aJ] or Enum.KeyCode.LeftControl
							if not aG:IsKeyDown(aK) then
								return
							end
							local aL = ax.getNow()
							if aL - aF.LastClickTpAt < 0.15 then
								return
							end
							local aM = ax.getCamera()
							local ws = ax.getWorkspace()
							local aN = ax.getCharacter()
							local aO = ax.getRoot(aN)
							if not aM or not ws or not aO then
								return
							end
							local aP = aG:GetMouseLocation()
							local aQ = aM:ViewportPointToRay(aP.X, aP.Y)
							local aR = _RP.new()
							aR.FilterType = Enum.RaycastFilterType.Exclude
							aR.FilterDescendantsInstances = aN and { aN } or {}
							local aS = ws:Raycast(aQ.Origin, aQ.Direction * 1500, aR)
							if aS and aS.Position then
								aF.LastClickTpAt = aL
								aO.AssemblyLinearVelocity = _V3.zero
								aO.CFrame = _cf(aS.Position + _vn(0, 3.5, 0))
							end
						end
						function ay.applyAvatarScale(aH)
							local aI = _mc(_tn(aH) or 1, 0.3, 5)
							local aJ = ax.getCharacter()
							if not aJ then
								return _F, "no character"
							end
							local aK = _F
							for _, aL in _ip({ "BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale" }) do
								local aM = aJ:FindFirstChild(aL)
								if aM and aM:IsA("NumberValue") then
									aM.Value = aI
									aK = _T
								end
							end
							if not aK then
								return _F, "no scale (R6 avatar)"
							end
							return _T
						end
						function ay.setInvisible(aH)
							local aI = ax.getCharacter()
							if not aI then
								return _F, "no character"
							end
							local on = aH ~= _F
							for _, aJ in _ip(aI:GetDescendants()) do
								if aJ:IsA("BasePart") or aJ:IsA("Decal") then
									if on then
										if aJ:GetAttribute("ZeroOrigTrans") == nil then
											aJ:SetAttribute("ZeroOrigTrans", aJ.Transparency)
										end
										aJ.Transparency = 1
									else
										local aK = aJ:GetAttribute("ZeroOrigTrans")
										if aK ~= nil then
											aJ.Transparency = aK
											aJ:SetAttribute("ZeroOrigTrans", nil)
										end
									end
								end
							end
							return _T
						end
						function ay.setBigHead(aH)
							local aI = ax.getCharacter()
							if not aI then
								return _F, "no character"
							end
							local aJ = aI:FindFirstChild("HeadScale")
							if aJ and aJ:IsA("NumberValue") then
								aJ.Value = aH and 3 or 1
								return _T
							end
							return _F, "no head scale (R6 avatar)"
						end
						function ay.launchFling(aH)
							local aI = ax.getRoot()
							if not aI then
								ax.notify("Physics", "No HumanoidRootPart found", 2.5)
								return _F
							end
							if aH then
								aI.AssemblyLinearVelocity = _vn(math.random(-30, 30), 1400, math.random(-30, 30))
							else
								aI.AssemblyLinearVelocity = _vn(math.random(-80, 80), 320, math.random(-80, 80))
							end
							return _T
						end
						function ay.step(dt)
							if ax.isUnloaded() then
								return
							end
							local aH = ax.getHumanoid()
							if aH then
								if ax.readFlag("WalkSpeedToggle", _F) then
									local ws = _tn(ax.readFlag("WalkSpeed", 48)) or 48
									if aH.WalkSpeed ~= ws then
										aH.WalkSpeed = ws
									end
								end
								if ax.readFlag("JumpPowerToggle", _F) then
									local jp = _tn(ax.readFlag("JumpPower", 50)) or 50
									_pc(function()
										aH.UseJumpPower = _T
									end)
									if aH.JumpPower ~= jp then
										aH.JumpPower = jp
									end
								end
							end
							if ax.readFlag("Noclip", _F) then
								local aI = ax.getCharacter()
								if aI then
									for _, p in _ip(aI:GetDescendants()) do
										if p:IsA("BasePart") then
											if aF.Caches.Noclip[p] == nil then
												aF.Caches.Noclip[p] = p.CanCollide
											end
											p.CanCollide = _F
										end
									end
								end
							elseif next(aF.Caches.Noclip) ~= nil then
								ay.restoreNoclip()
							end
							if ax.readFlag("InstantPrompts", _F) then
								local ws = ax.getWorkspace()
								if ws then
									local aI = ws:FindFirstChild("World")
									local aJ = aI and aI:FindFirstChild("Map")
									local aK = aI and aI:FindFirstChild("Markers")
									for _, aL in _ip({ aJ, aK }) do
										if aL then
											for _, aM in _ip(aL:GetDescendants()) do
												if aM:IsA("ProximityPrompt") and aM.HoldDuration > 0 then
													if aF.OrigPromptDurations[aM] == nil then
														aF.OrigPromptDurations[aM] = aM.HoldDuration
													end
													aM.HoldDuration = 0
												end
											end
										end
									end
								end
							elseif next(aF.OrigPromptDurations) ~= nil then
								ay.restorePrompts()
							end
							ay.stepAirWalk()
							ay.stepVoidSafety()
							ay.stepSpinBot(dt)
						end
					end
					do
						local aG = ax.Services.TweenService
						local aH = ax.Services.Players
						local aI = "KatalystHub/Anime_Zero_RE_RUNS/waypoints.json"
						local aJ = "KatalystHub/Anime_Zero_RE_RUNS/rejoin_spot.json"
						function az.cancelTween()
							aF.TweenToken = aF.TweenToken + 1
							if aF.ActiveTween then
								_pc(function()
									aF.ActiveTween:Cancel()
								end)
								aF.ActiveTween = nil
							end
						end
						function az.teleportToCFrame(aK)
							if _tf(aK) ~= "CFrame" then
								return _F
							end
							az.cancelTween()
							local aL = ax.getRoot()
							if not aL then
								return _F
							end
							aL.AssemblyLinearVelocity = _V3.zero
							aL.AssemblyAngularVelocity = _V3.zero
							aL.CFrame = aK
							return _T
						end
						function az.tweenToCFrame(aK, aL)
							if _tf(aK) ~= "CFrame" then
								return _F
							end
							az.cancelTween()
							local aM = ax.getRoot()
							if not aM then
								return _F
							end
							local aN = (aM.Position - aK.Position).Magnitude
							if aN <= 12 then
								aM.AssemblyLinearVelocity = _V3.zero
								aM.CFrame = aK
								return _T
							end
							local aO = _tn(aL) or _tn(ax.readFlag("TweenSpeed", 140)) or 140
							local aP = _mc(aN / _mx(aO, 20), 0.08, 12)
							if not aG then
								aM.CFrame = aK
								return _T
							end
							local aQ = aF.TweenToken
							local tw = aG:Create(aM, _tw(aP, Enum.EasingStyle.Linear), { CFrame = aK })
							aF.ActiveTween = tw
							local aR = _F
							local aS = tw.Completed:Connect(function()
								aR = _T
							end)
							tw:Play()
							while not aR and aF.TweenToken == aQ and not ax.isUnloaded() do
								local r = ax.getRoot()
								if r then
									r.AssemblyLinearVelocity = _V3.zero
								end
								_tkw(0.05)
							end
							_pc(function()
								aS:Disconnect()
							end)
							if aF.ActiveTween == tw then
								aF.ActiveTween = nil
							end
							return aF.TweenToken == aQ and not ax.isUnloaded()
						end
						function az.collectAnimeZeroLandmarks()
							local ws = ax.getWorkspace()
							local aK = {}
							local aL = {}
							if not ws then
								aF.Caches.Landmarks = aK
								aF.Caches.LandmarkMap = aL
								return aK, aL
							end
							local function aM(aN, cf)
								if _tf(cf) == "CFrame" and not aL[aN] then
									_tin(aK, aN)
									aL[aN] = cf
								end
							end
							local aN = ws:FindFirstChild("World")
							if aN then
								local aO = aN:FindFirstChild("Markers")
								if aO then
									for _, aP in _ip(aO:GetChildren()) do
										local aQ = aP:IsA("BasePart") and aP
											or aP:FindFirstChild("rESPAWN")
											or aP:FindFirstChildWhichIsA("BasePart", _T)
										if aQ and aQ:IsA("BasePart") then
											aM("Marker: " .. aP.Name, aQ.CFrame * _cf(0, 3, 0))
										end
									end
								end
								local aP = aN:FindFirstChild("Map")
								if aP then
									local aQ = 0
									local aR = 0
									for _, aS in _ip(aP:GetChildren()) do
										if aS.Name == "CONS_LEVER" then
											local aT = aS:FindFirstChildWhichIsA("ProximityPrompt", _T)
											if aT and aT.Enabled then
												local p = aT.Parent
													and (
														aT.Parent:IsA("BasePart") and aT.Parent
														or aT.Parent:FindFirstChildWhichIsA("BasePart")
													)
												if p then
													aQ = aQ + 1
													aM(_sf("Active Lever #%d", aQ), p.CFrame * _cf(0, 2, 3))
												end
											end
										elseif _smt(aS.Name, "^Border%d") then
											local hp = _tn(ax.getAttr(aS, "RubbleHealth")) or 0
											if hp > 0 then
												local aT = aS:FindFirstChild("Blocker")
													or aS:FindFirstChildWhichIsA("BasePart")
												if aT and aT:IsA("BasePart") then
													aR = aR + 1
													aM(_sf("Rubble #%d (%s)", aR, aS.Name), aT.CFrame * _cf(0, 2, 4))
												end
											end
										end
									end
								end
							end
							local aO = ws:FindFirstChild("Systems")
							local aP = aO and aO:FindFirstChild("QuqueRooms")
							if aP then
								for aQ, rm in _ip(aP:GetChildren()) do
									local hb = rm:FindFirstChild("JoinHitbox")
									if hb and hb:IsA("BasePart") then
										local aR = rm:FindFirstChild("Title", _T)
										local aS = (aR and aR:IsA("TextLabel") and aR.Text == "Start Here")
												and " [Start Here]"
											or ""
										aM(_sf("Queue Room #%d (%s)%s", aQ, rm.Name, aS), hb.CFrame * _cf(0, 3, 0))
									end
								end
							end
							if #aK == 0 then
								_tin(aK, "-- No Landmarks Detected --")
							end
							aF.Caches.Landmarks = aK
							aF.Caches.LandmarkMap = aL
							return aK, aL
						end
						function az.teleportToNearestEnemy(aK)
							local aL = ax.getRoot()
							if not aL then
								return _F
							end
							local aM, aN = nil, math.huge
							for _, aO in _ip(ax.collectEnemies()) do
								local aP = aO:FindFirstChild("HumanoidRootPart")
								if aP then
									local d = (aP.Position - aL.Position).Magnitude
									if d < aN then
										aN = d
										aM = aP
									end
								end
							end
							if not aM then
								ax.notify("Travel", "No active enemies found", 2.5)
								return _F
							end
							local cf = aM.CFrame * _cf(0, 0, 5)
							if aK then
								return az.tweenToCFrame(cf)
							end
							return az.teleportToCFrame(cf)
						end
						function az.teleportToLever(aK)
							local ws = ax.getWorkspace()
							local aL = ws and ws:FindFirstChild("World")
							local aM = aL and aL:FindFirstChild("Map")
							if not aM then
								ax.notify("Travel", "World.Map not found", 2.5)
								return _F
							end
							for _, aN in _ip(aM:GetChildren()) do
								if aN.Name == "CONS_LEVER" then
									local aO = aN:FindFirstChildWhichIsA("ProximityPrompt", _T)
									if aO and aO.Enabled then
										local aP = aO.Parent
											and (
												aO.Parent:IsA("BasePart") and aO.Parent
												or aO.Parent:FindFirstChildWhichIsA("BasePart")
											)
										if aP then
											local cf = aP.CFrame * _cf(0, 2, 3)
											if aK then
												return az.tweenToCFrame(cf)
											end
											return az.teleportToCFrame(cf)
										end
									end
								end
							end
							ax.notify("Travel", "No active lever found", 2.5)
							return _F
						end
						function az.teleportToExit(aK)
							local ws = ax.getWorkspace()
							local aL = ws and ws:FindFirstChild("World")
							local aM = aL and aL:FindFirstChild("Markers")
							if not aM then
								ax.notify("Travel", "World.Markers not found", 2.5)
								return _F
							end
							for _, nm in _ip({ "Exit", "Lift" }) do
								local m = aM:FindFirstChild(nm)
								if m then
									local aN = m:FindFirstChildWhichIsA("ProximityPrompt", _T)
									local aO = (
										aN
										and aN.Parent
										and (
											aN.Parent:IsA("BasePart") and aN.Parent
											or aN.Parent:FindFirstChildWhichIsA("BasePart")
										)
									) or (
											m:IsA("BasePart") and m or m:FindFirstChildWhichIsA("BasePart", _T)
										)
									if aO then
										local cf = aO.CFrame * _cf(0, 2, 3)
										if aK then
											return az.tweenToCFrame(cf)
										end
										return az.teleportToCFrame(cf)
									end
								end
							end
							ax.notify("Travel", "Exit / Lift marker not found", 2.5)
							return _F
						end
						function az.teleportToQueueRoom(aK)
							local ws = ax.getWorkspace()
							local aL = ws and ws:FindFirstChild("Systems")
							local aM = aL and aL:FindFirstChild("QuqueRooms")
							if not aM then
								ax.notify("Travel", "Queue rooms not present", 2.5)
								return _F
							end
							for _, rm in _ip(aM:GetChildren()) do
								local hb = rm:FindFirstChild("JoinHitbox")
								if hb and hb:IsA("BasePart") then
									local aN = rm:FindFirstChild("Title", _T)
									if not aN or not aN:IsA("TextLabel") or aN.Text == "Start Here" then
										local cf = hb.CFrame * _cf(0, 3, 0)
										if aK then
											return az.tweenToCFrame(cf)
										end
										return az.teleportToCFrame(cf)
									end
								end
							end
							for _, rm in _ip(aM:GetChildren()) do
								local hb = rm:FindFirstChild("JoinHitbox")
								if hb and hb:IsA("BasePart") then
									local cf = hb.CFrame * _cf(0, 3, 0)
									if aK then
										return az.tweenToCFrame(cf)
									end
									return az.teleportToCFrame(cf)
								end
							end
							ax.notify("Travel", "No JoinHitbox found", 2.5)
							return _F
						end
						function az.getPlayerNames()
							local lp = ax.getLocalPlayer()
							local aK = {}
							if aH then
								for _, aL in _ip(aH:GetPlayers()) do
									if aL ~= lp then
										_tin(aK, aL.Name)
									end
								end
								table.sort(aK)
							end
							if #aK == 0 then
								_tin(aK, "-- None --")
							end
							return aK
						end
						function az.findPlayer(aK)
							if not aH or type(aK) ~= "string" or aK == "" or aK == "-- None --" then
								return nil
							end
							local aL = _slw(aK)
							for _, aM in _ip(aH:GetPlayers()) do
								if _slw(aM.Name) == aL or _slw(aM.DisplayName) == aL then
									return aM
								end
							end
							return nil
						end
						function az.teleportToPlayer(aK, aL)
							local aM = az.findPlayer(aK or ax.readFlag("SelectedPlayer", ""))
							local aN = aM and ax.getRoot(ax.getCharacter(aM))
							if not aN then
								ax.notify("Travel", "Target player has no character", 2.5)
								return _F
							end
							local cf = aN.CFrame * _cf(0, 2, 4)
							if aL then
								return az.tweenToCFrame(cf)
							end
							return az.teleportToCFrame(cf)
						end
						function az.setSpectate(aK, aL)
							local aM = ax.getCamera()
							if not aM then
								return _F
							end
							if not aK then
								aF.SpectatingPlayer = nil
								local aN = ax.getHumanoid()
								if aN then
									aM.CameraSubject = aN
								end
								return _T
							end
							local aN = az.findPlayer(aL or ax.readFlag("SelectedPlayer", ""))
							local aO = aN and ax.getHumanoid(ax.getCharacter(aN))
							if not aO then
								ax.notify("Spectate", "Pick a valid player with a character", 2.5)
								ax.setFlag("SpectatePlayer", _F)
								return _F
							end
							aF.SpectatingPlayer = aN
							aM.CameraSubject = aO
							return _T
						end
						function az.stepAttach(dt)
							if not ax.readFlag("AttachToPlayer", _F) then
								return
							end
							local aK = az.findPlayer(ax.readFlag("SelectedPlayer", ""))
							local aL = aK and ax.getRoot(ax.getCharacter(aK))
							local aM = ax.getRoot()
							if not aL or not aM then
								return
							end
							local aN = _ts(ax.readFlag("AttachMode", "Behind"))
							local aO = _tn(ax.readFlag("AttachDistance", 5)) or 5
							aM.AssemblyLinearVelocity = _V3.zero
							if aN == "Above" then
								aM.CFrame = _cf(aL.Position + _vn(0, aO, 0), aL.Position)
							elseif aN == "Orbit" then
								aF.AttachAngle = (aF.AttachAngle + 3.2 * (_tn(dt) or 0.016)) % (math.pi * 2)
								local aP = _vn(math.cos(aF.AttachAngle) * aO, 1.5, math.sin(aF.AttachAngle) * aO)
								aM.CFrame = _cf(aL.Position + aP, aL.Position)
							else
								aM.CFrame = aL.CFrame * _cf(0, 0, aO)
							end
						end
						function az.loadWaypoints()
							local aK = ax.readJsonSafe(aI)
							if type(aK) == "table" then
								aF.Caches.Waypoints = aK
							else
								aF.Caches.Waypoints = {}
							end
							return aF.Caches.Waypoints
						end
						function az.saveWaypoints()
							return ax.writeJsonSafe(aI, aF.Caches.Waypoints)
						end
						function az.getWaypointNames()
							local aK = {}
							for aL in _pr(aF.Caches.Waypoints) do
								_tin(aK, aL)
							end
							table.sort(aK)
							if #aK == 0 then
								_tin(aK, "-- None --")
							end
							return aK
						end
						function az.addWaypoint(aK)
							local aL = ax.trim(_ts(aK or ""))
							if aL == "" then
								ax.notify("Waypoints", "Enter a waypoint name first", 2.5)
								return _F
							end
							local aM = ax.getRoot()
							if not aM then
								ax.notify("Waypoints", "No character root", 2.5)
								return _F
							end
							local aN = aM.Position
							aF.Caches.Waypoints[aL] = { x = aN.X, y = aN.Y, z = aN.Z, placeId = game.PlaceId }
							az.saveWaypoints()
							ax.notify("Waypoints", "Saved '" .. aL .. "'", 2.5)
							return _T
						end
						function az.deleteWaypoint(aK)
							local aL = _ts(aK or "")
							if aF.Caches.Waypoints[aL] then
								aF.Caches.Waypoints[aL] = nil
								az.saveWaypoints()
								ax.notify("Waypoints", "Deleted '" .. aL .. "'", 2.5)
								return _T
							end
							return _F
						end
						function az.teleportWaypoint(aK, aL)
							local wp = aF.Caches.Waypoints[_ts(aK or "")]
							if type(wp) ~= "table" or not wp.x then
								ax.notify("Waypoints", "Select a saved waypoint", 2.5)
								return _F
							end
							local cf = _cf(_tn(wp.x) or 0, _tn(wp.y) or 10, _tn(wp.z) or 0)
							if aL then
								return az.tweenToCFrame(cf)
							end
							return az.teleportToCFrame(cf)
						end
						function az.copyCurrentPosition()
							local aK = ax.getRoot()
							if not aK then
								ax.notify("Position", "No character root", 2.5)
								return nil
							end
							local p = aK.Position
							local aL = _sf("Vector3.new(%.2f, %.2f, %.2f)", p.X, p.Y, p.Z)
							ax.copyToClipboard(aL, "Position")
							return aL
						end
						function az.saveRejoinSpot()
							local aK = ax.getRoot()
							if not aK then
								return _F
							end
							local p = aK.Position
							return ax.writeJsonSafe(
								aJ,
								{ placeId = game.PlaceId, x = p.X, y = p.Y, z = p.Z, at = os.time() }
							)
						end
						function az.restoreRejoinSpotIfRecent()
							local aK = ax.readJsonSafe(aJ)
							if type(aK) ~= "table" then
								return _F
							end
							if _tn(aK.placeId) ~= game.PlaceId then
								return _F
							end
							local aL = os.time() - (_tn(aK.at) or 0)
							if aL < 0 or aL > 180 then
								return _F
							end
							local aM = ax.resolveExec("delfile")
							if type(aM) == "function" then
								_pc(aM, aJ)
							end
							_tks(function()
								for _ = 1, 25 do
									if ax.isUnloaded() then
										return
									end
									local aN = ax.getRoot()
									if aN then
										aN.CFrame = _cf(_tn(aK.x) or 0, (_tn(aK.y) or 10) + 2, _tn(aK.z) or 0)
										ax.notify("Rejoin Spot", "Restored saved position", 3)
										return
									end
									_tkw(0.25)
								end
							end)
							return _T
						end
						az.loadWaypoints()
					end
					do
						local aG = ax.Services.Players
						function aA.isDrawingSupported()
							if aF.Drawings.Supported ~= nil then
								return aF.Drawings.Supported
							end
							local aH = ax.resolveExec("Drawing")
							if type(aH) ~= "table" or type(aH.new) ~= "function" then
								aF.Drawings.Supported = _F
								return _F
							end
							local ok, aI = _pc(aH.new, "Line")
							if ok and aI then
								_pc(function()
									aI:Remove()
								end)
								aF.Drawings.Supported = _T
								return _T
							end
							aF.Drawings.Supported = _F
							return _F
						end
						function aA.newDrawing(aH, aI)
							local aJ = ax.resolveExec("Drawing")
							if type(aJ) ~= "table" or type(aJ.new) ~= "function" then
								return nil
							end
							local ok, aK = _pc(aJ.new, aH)
							if not ok or not aK then
								return nil
							end
							if type(aI) == "table" then
								for k, v in _pr(aI) do
									_pc(function()
										aK[k] = v
									end)
								end
							end
							return aK
						end
						function aA.getRainbowColor(aH)
							local h = (aF.RainbowHue + (_tn(aH) or 0)) % 1
							return _C3.fromHSV(h, 0.85, 1)
						end
						function aA.calculateBox(aH, aI)
							if not aI or _tf(aH) ~= "Instance" then
								return _F
							end
							local cf, aJ
							if aH:IsA("Model") then
								local ok, c, s = _pc(aH.GetBoundingBox, aH)
								if ok and c and s then
									cf, aJ = c, s
								else
									local aK = aH:FindFirstChild("HumanoidRootPart")
										or aH:FindFirstChildWhichIsA("BasePart")
									if aK then
										cf, aJ = aK.CFrame, _vn(4, 6, 3)
									end
								end
							elseif aH:IsA("BasePart") then
								cf, aJ = aH.CFrame, aH.Size
							end
							if not cf or not aJ then
								return _F
							end
							local aK = aJ * 0.5
							local aL, aM = math.huge, math.huge
							local aN, aO = -math.huge, -math.huge
							local aP = _F
							for sx = -1, 1, 2 do
								for sy = -1, 1, 2 do
									for sz = -1, 1, 2 do
										local aQ = (cf * _cf(aK.X * sx, aK.Y * sy, aK.Z * sz)).Position
										local aR, aS = aI:WorldToViewportPoint(aQ)
										if aR.Z > 0 then
											if aS then
												aP = _T
											end
											if aR.X < aL then
												aL = aR.X
											end
											if aR.Y < aM then
												aM = aR.Y
											end
											if aR.X > aN then
												aN = aR.X
											end
											if aR.Y > aO then
												aO = aR.Y
											end
										end
									end
								end
							end
							if not aP or aN <= aL or aO <= aM then
								return _F
							end
							return _T, _v2(aL, aM), _v2(aN - aL, aO - aM)
						end
						function aA.getTracerOrigin(aH)
							if not aH then
								return _v2(0, 0)
							end
							local vp = aH.ViewportSize
							local aI = _ts(ax.readFlag("ESPTracerOrigin", "Bottom"))
							if aI == "Center" then
								return _v2(vp.X * 0.5, vp.Y * 0.5)
							elseif aI == "Mouse" and ax.Services.UserInputService then
								local ok, aJ = _pc(function()
									return ax.Services.UserInputService:GetMouseLocation()
								end)
								if ok and aJ then
									return aJ
								end
							end
							return _v2(vp.X * 0.5, vp.Y)
						end
						function aA.createDrawingRecord()
							if not aA.isDrawingSupported() then
								return nil
							end
							return {
								Outline = aA.newDrawing(
									"Square",
									{ Visible = _F, Thickness = 3, Filled = _F, Color = _cn(0, 0, 0), ZIndex = 1 }
								),
								Rect = aA.newDrawing(
									"Square",
									{ Visible = _F, Thickness = 1.5, Filled = _F, Color = _cn(1, 1, 1), ZIndex = 2 }
								),
								HealthBg = aA.newDrawing(
									"Line",
									{ Visible = _F, Thickness = 4, Color = _cn(0, 0, 0), ZIndex = 1 }
								),
								HealthBar = aA.newDrawing(
									"Line",
									{ Visible = _F, Thickness = 2, Color = _cr(60, 235, 110), ZIndex = 2 }
								),
								Tracer = aA.newDrawing(
									"Line",
									{ Visible = _F, Thickness = 1.3, Color = _cn(1, 1, 1), ZIndex = 1 }
								),
								TitleText = aA.newDrawing(
									"Text",
									{ Visible = _F, Size = 13, Center = _T, Outline = _T, Color = _cn(1, 1, 1), ZIndex = 3 }
								),
								SubText = aA.newDrawing(
									"Text",
									{ Visible = _F, Size = 12, Center = _T, Outline = _T, Color = _cr(200, 215, 235), ZIndex = 3 }
								),
							}
						end
						function aA.hideDrawingRecord(aH)
							if not aH then
								return
							end
							for _, aI in _ip({ "Outline", "Rect", "HealthBg", "HealthBar", "Tracer", "TitleText", "SubText" }) do
								local d = aH[aI]
								if d then
									_pc(function()
										d.Visible = _F
									end)
								end
							end
						end
						function aA.destroyDrawingRecord(aH)
							if not aH then
								return
							end
							for _, aI in _ip({ "Outline", "Rect", "HealthBg", "HealthBar", "Tracer", "TitleText", "SubText" }) do
								local d = aH[aI]
								if d then
									_pc(function()
										if type(d.Remove) == "function" then
											d:Remove()
										elseif type(d.Destroy) == "function" then
											d:Destroy()
										end
									end)
								end
							end
						end
						function aA.ensureHighlight(aH, aI, aJ)
							if _tf(aI) ~= "Instance" or not aI.Parent then
								if aH.Highlight then
									_pc(function()
										aH.Highlight:Destroy()
									end)
									aH.Highlight = nil
								end
								return
							end
							if not aH.Highlight or not aH.Highlight.Parent then
								local hl = _iw("Highlight")
								hl.Name = "_ZeroAZ_Cham"
								hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
								hl.Adornee = aI
								hl.Parent = aI
								aH.Highlight = hl
							end
							aH.Highlight.Adornee = aI
							aH.Highlight.FillColor = aJ
							aH.Highlight.OutlineColor = aJ
							aH.Highlight.FillTransparency = _tn(ax.readFlag("ESPChamsFillTrans", 0.65)) or 0.65
							aH.Highlight.OutlineTransparency = _tn(ax.readFlag("ESPChamsOutlineTrans", 0.1)) or 0.1
							aH.Highlight.Enabled = _T
						end
						function aA.ensureBillboard(aH, aI, aJ, aK)
							if _tf(aI) ~= "Instance" or not aI.Parent then
								if aH.Billboard then
									_pc(function()
										aH.Billboard:Destroy()
									end)
									aH.Billboard = nil
								end
								return
							end
							if not aH.Billboard or not aH.Billboard.Parent then
								local bb = _iw("BillboardGui")
								bb.Name = "_ZeroAZ_BB"
								bb.AlwaysOnTop = _T
								bb.Size = _uo(180, 34)
								bb.StudsOffset = _vn(0, 3.2, 0)
								bb.Adornee = aI
								bb.Parent = aI
								local aL = _iw("TextLabel")
								aL.Size = _us(1, 1)
								aL.BackgroundTransparency = 1
								aL.Font = Enum.Font.GothamBold
								aL.TextSize = _tn(ax.readFlag("ESPTextSize", 13)) or 13
								aL.TextStrokeTransparency = 0.25
								aL.TextColor3 = aK
								aL.Text = aJ
								aL.Parent = bb
								aH.Billboard = bb
								aH.BillboardLabel = aL
							elseif aH.BillboardLabel then
								aH.BillboardLabel.Text = aJ
								aH.BillboardLabel.TextColor3 = aK
								aH.BillboardLabel.TextSize = _tn(ax.readFlag("ESPTextSize", 13)) or 13
							end
						end
						function aA.destroyBucketRecord(aH)
							if not aH then
								return
							end
							if aH.Highlight then
								_pc(function()
									aH.Highlight:Destroy()
								end)
								aH.Highlight = nil
							end
							if aH.Billboard then
								_pc(function()
									aH.Billboard:Destroy()
								end)
								aH.Billboard = nil
								aH.BillboardLabel = nil
							end
						end
						function aA.clearBucket(aH)
							local aI = aF.Drawings[aH]
							if aI then
								for k, aJ in _pr(aI) do
									aA.destroyDrawingRecord(aJ)
									aI[k] = nil
								end
							end
							local aJ = aF.EspBuckets[aH]
							if aJ then
								for k, aK in _pr(aJ) do
									aA.destroyBucketRecord(aK)
									aJ[k] = nil
								end
							end
						end
						function aA.clearAll()
							for _, aH in _ip({ "Players", "Mobs", "Bosses", "Objectives", "Drops", "Custom" }) do
								aA.clearBucket(aH)
							end
							if aF.Drawings.Crosshair then
								for _, aH in _pr(aF.Drawings.Crosshair) do
									_pc(function()
										if type(aH.Remove) == "function" then
											aH:Remove()
										end
									end)
								end
								aF.Drawings.Crosshair = nil
							end
						end
						function aA.addCustomTarget(id, aH, aI, aJ)
							if not id or _tf(aH) ~= "Instance" then
								return _F
							end
							aF.CustomTargets[_ts(id)] =
								{ instance = aH, label = _ts(aI or aH.Name), color = _tf(aJ) == "Color3" and aJ
									or _cr(0, 220, 255) }
							return _T
						end
						function aA.removeCustomTarget(id)
							local aH = _ts(id)
							aF.CustomTargets[aH] = nil
							if aF.Drawings.Custom[aH] then
								aA.destroyDrawingRecord(aF.Drawings.Custom[aH])
								aF.Drawings.Custom[aH] = nil
							end
							if aF.EspBuckets.Custom[aH] then
								aA.destroyBucketRecord(aF.EspBuckets.Custom[aH])
								aF.EspBuckets.Custom[aH] = nil
							end
						end
						function aA.renderEntry(aH, aI, aJ, aK, aL, aM, aN, aO, aP, aQ)
							local aR = aF.Drawings[aH]
							local aS = aF.EspBuckets[aH]
							local aT = aS[aI]
							if not aT then
								aT = {}
								aS[aI] = aT
							end
							if ax.readFlag("ESPShowChams", _F) then
								aA.ensureHighlight(aT, aJ, aN)
							elseif aT.Highlight then
								_pc(function()
									aT.Highlight:Destroy()
								end)
								aT.Highlight = nil
							end
							local aU = aA.isDrawingSupported()
							if not aU then
								if aQ then
									aA.ensureBillboard(aT, aK, aL .. (aM ~= "" and (" | " .. aM) or ""), aN)
								end
								return
							end
							local aV = aR[aI]
							if not aV then
								aV = aA.createDrawingRecord()
								aR[aI] = aV
							end
							if not aV then
								return
							end
							local aW, aX, aY = aA.calculateBox(aJ, aP)
							if not aW then
								aA.hideDrawingRecord(aV)
								return
							end
							local aZ = _tn(ax.readFlag("ESPTextSize", 13)) or 13
							local a0 = ax.readFlag("ESPShowBoxes", _T)
							if aV.Outline and aV.Rect then
								aV.Outline.Position = aX
								aV.Outline.Size = aY
								aV.Outline.Visible = a0
								aV.Rect.Position = aX
								aV.Rect.Size = aY
								aV.Rect.Color = aN
								aV.Rect.Visible = a0
							end
							local a1 = ax.readFlag("ESPShowHealth", _T) and aO ~= nil
							if aV.HealthBg and aV.HealthBar then
								if a1 then
									local a2 = _mc(aO, 0, 1)
									local a3 = aX.X - 6
									local a4 = aX.Y + aY.Y
									local a5 = a4 - (aY.Y * a2)
									aV.HealthBg.From = _v2(a3, aX.Y)
									aV.HealthBg.To = _v2(a3, a4)
									aV.HealthBg.Visible = _T
									aV.HealthBar.From = _v2(a3, a5)
									aV.HealthBar.To = _v2(a3, a4)
									aV.HealthBar.Color = _cr(_mf(255 * (1 - a2)), _mf(235 * a2), 60)
									aV.HealthBar.Visible = _T
								else
									aV.HealthBg.Visible = _F
									aV.HealthBar.Visible = _F
								end
							end
							if aV.Tracer then
								local a2 = ax.readFlag("ESPShowTracers", _F)
								if a2 then
									aV.Tracer.From = aA.getTracerOrigin(aP)
									aV.Tracer.To = _v2(aX.X + aY.X * 0.5, aX.Y + aY.Y)
									aV.Tracer.Color = aN
									aV.Tracer.Visible = _T
								else
									aV.Tracer.Visible = _F
								end
							end
							if aV.TitleText then
								aV.TitleText.Text = aL
								aV.TitleText.Size = aZ
								aV.TitleText.Color = aN
								aV.TitleText.Position = _v2(aX.X + aY.X * 0.5, aX.Y - aZ - 3)
								aV.TitleText.Visible = _T
							end
							if aV.SubText then
								if aM and aM ~= "" then
									aV.SubText.Text = aM
									aV.SubText.Size = _mx(10, aZ - 1)
									aV.SubText.Position = _v2(aX.X + aY.X * 0.5, aX.Y + aY.Y + 2)
									aV.SubText.Visible = _T
								else
									aV.SubText.Visible = _F
								end
							end
						end
						function aA.pruneMissing(aH, aI)
							local aJ = aF.Drawings[aH]
							if aJ then
								for k, aK in _pr(aJ) do
									if not aI[k] then
										aA.destroyDrawingRecord(aK)
										aJ[k] = nil
									end
								end
							end
							local aK = aF.EspBuckets[aH]
							if aK then
								for k, aL in _pr(aK) do
									if not aI[k] then
										aA.destroyBucketRecord(aL)
										aK[k] = nil
									end
								end
							end
						end
						function aA.stepRender(dt)
							if ax.isUnloaded() then
								return
							end
							aF.RainbowHue = (aF.RainbowHue + (_tn(dt) or 0.016) * 0.25) % 1
							local aH = ax.getCamera()
							if not aH then
								return
							end
							local aI = ax.getRoot()
							local aJ = aI and aI.Position or aH.CFrame.Position
							local aK = _tn(ax.readFlag("ESPMaxDistance", 1500)) or 1500
							local aL = ax.readFlag("ESPRainbow", _F)
							local aM = ax.readFlag("ESPDistanceText", _T)
							if ax.readFlag("PlayerESP", _F) and aG then
								local aN = {}
								local lp = ax.getLocalPlayer()
								local aO = aL and aA.getRainbowColor(0)
									or (ax.readFlag("ESPPlayerColor", _cr(90, 200, 255)))
								for _, aP in _ip(aG:GetPlayers()) do
									if aP ~= lp then
										local aQ = ax.getCharacter(aP)
										local aR = ax.getRoot(aQ)
										local aS = ax.getHumanoid(aQ)
										if aQ and aR and aS and aS.Health > 0 then
											local aT = (aR.Position - aJ).Magnitude
											if aT <= aK then
												local aU = _ts(aP.UserId)
												aN[aU] = _T
												local aV = ax.maskText(aP.DisplayName or aP.Name)
												local aW = aM and _sf("%s [%dm]", aV, _mf(aT)) or aV
												local aX = _sf(
													"%s/%s HP",
													ax.formatNumber(aS.Health),
													ax.formatNumber(aS.MaxHealth)
												)
												local aY = aS.MaxHealth > 0 and (aS.Health / aS.MaxHealth) or 1
												aA.renderEntry("Players", aU, aQ, aR, aW, aX, aO, aY, aH, _T)
											end
										end
									end
								end
								aA.pruneMissing("Players", aN)
							else
								aA.clearBucket("Players")
							end
							local aN = ax.readFlag("MobESP", _F)
							local aO = ax.readFlag("BossESP", _F)
							if aN or aO then
								local aP = {}
								local aQ = {}
								local aR = aL and aA.getRainbowColor(0.2)
									or (ax.readFlag("ESPMobColor", _cr(255, 110, 90)))
								local aS = aL and aA.getRainbowColor(0.4)
									or (ax.readFlag("ESPBossColor", _cr(255, 205, 65)))
								local _, aT, aU = ax.getBossBarState()
								for _, aV in _ip(ax.collectEnemies()) do
									local aW = aV:FindFirstChild("HumanoidRootPart")
									local aX = aV:FindFirstChildOfClass("Humanoid")
									if aW and aX and aX.Health > 0 then
										local aY = (aW.Position - aJ).Magnitude
										if aY <= aK then
											local aZ = (aX.MaxHealth >= 5000)
												or (aU and _sfi(_slw(aV.Name), _slw(aU), 1, _T) ~= nil)
											local a0 = _ts(aV:GetDebugId())
											local a1 = aX.MaxHealth > 0 and (aX.Health / aX.MaxHealth) or 1
											local a2 = aM and _sf(" [%dm]", _mf(aY)) or ""
											if aZ and aO then
												aQ[a0] = _T
												local a3 = aT and "IMMUNE" or "VULNERABLE"
												local a4 = _sf("[BOSS] %s%s", aV.Name, a2)
												local a5 = _sf(
													"%s/%s HP | %s",
													ax.formatNumber(aX.Health),
													ax.formatNumber(aX.MaxHealth),
													a3
												)
												aA.renderEntry("Bosses", a0, aV, aW, a4, a5, aS, a1, aH, _T)
											elseif aN then
												aP[a0] = _T
												local a3 = _sf("%s%s", aV.Name, a2)
												local a4 = _sf(
													"%s/%s HP",
													ax.formatNumber(aX.Health),
													ax.formatNumber(aX.MaxHealth)
												)
												aA.renderEntry("Mobs", a0, aV, aW, a3, a4, aR, a1, aH, _F)
											end
										end
									end
								end
								aA.pruneMissing("Mobs", aP)
								aA.pruneMissing("Bosses", aQ)
							else
								aA.clearBucket("Mobs")
								aA.clearBucket("Bosses")
							end
							if ax.readFlag("ObjectiveESP", _F) then
								local aP = {}
								local aQ = aL and aA.getRainbowColor(0.6)
									or (ax.readFlag("ESPObjectiveColor", _cr(115, 255, 165)))
								local ws = ax.getWorkspace()
								local aR = ws and ws:FindFirstChild("World")
								local aS = aR and aR:FindFirstChild("Map")
								local aT = aR and aR:FindFirstChild("Markers")
								local aU = ws and ws:FindFirstChild("Systems")
								local aV = aU and aU:FindFirstChild("QuqueRooms")
								if aS then
									for _, aW in _ip(aS:GetChildren()) do
										if aW.Name == "CONS_LEVER" then
											local aX = aW:FindFirstChildWhichIsA("ProximityPrompt", _T)
											if aX and aX.Enabled then
												local p = aX.Parent
													and (
														aX.Parent:IsA("BasePart") and aX.Parent
														or aX.Parent:FindFirstChildWhichIsA("BasePart")
													)
												if p and (p.Position - aJ).Magnitude <= aK then
													local aY = "lever_" .. _ts(aW:GetDebugId())
													aP[aY] = _T
													aA.renderEntry(
														"Objectives",
														aY,
														aW,
														p,
														"Lever",
														_sf("%dm", _mf((p.Position - aJ).Magnitude)),
														aQ,
														nil,
														aH,
														_T
													)
												end
											end
										elseif _smt(aW.Name, "^Border%d") then
											local hp = _tn(ax.getAttr(aW, "RubbleHealth")) or 0
											if hp > 0 then
												local aX = aW:FindFirstChild("Blocker")
													or aW:FindFirstChildWhichIsA("BasePart")
												if aX and aX:IsA("BasePart") and (aX.Position - aJ).Magnitude <= aK then
													local aY = "rubble_" .. _ts(aW:GetDebugId())
													aP[aY] = _T
													aA.renderEntry(
														"Objectives",
														aY,
														aX,
														aX,
														"Rubble",
														_sf("HP %d | %dm", _mf(hp), _mf((aX.Position - aJ).Magnitude)),
														_cr(255, 165, 65),
														nil,
														aH,
														_T
													)
												end
											end
										end
									end
								end
								if aT then
									for _, nm in _ip({ "Exit", "Lift" }) do
										local m = aT:FindFirstChild(nm)
										if m then
											local p = m:IsA("BasePart") and m
												or m:FindFirstChildWhichIsA("BasePart", _T)
											if p and (p.Position - aJ).Magnitude <= aK then
												local aW = "marker_" .. nm
												aP[aW] = _T
												aA.renderEntry(
													"Objectives",
													aW,
													m,
													p,
													nm,
													_sf("%dm", _mf((p.Position - aJ).Magnitude)),
													_cr(90, 235, 255),
													nil,
													aH,
													_T
												)
											end
										end
									end
								end
								if aV then
									for _, rm in _ip(aV:GetChildren()) do
										local hb = rm:FindFirstChild("JoinHitbox")
										if hb and hb:IsA("BasePart") and (hb.Position - aJ).Magnitude <= aK then
											local aW = "qroom_" .. _ts(rm:GetDebugId())
											aP[aW] = _T
											aA.renderEntry(
												"Objectives",
												aW,
												hb,
												hb,
												"Queue: " .. rm.Name,
												_sf("%dm", _mf((hb.Position - aJ).Magnitude)),
												aQ,
												nil,
												aH,
												_T
											)
										end
									end
								end
								aA.pruneMissing("Objectives", aP)
							else
								aA.clearBucket("Objectives")
							end
							if ax.readFlag("DropESP", _F) then
								local aP = {}
								local ws = ax.getWorkspace()
								local aQ = ws and ws:FindFirstChild("World")
								local aR = {
									aQ and aQ:FindFirstChild("Drops"),
									aQ and aQ:FindFirstChild("Chests"),
									ws and ws:FindFirstChild("Drops"),
								}
								for _, aS in _ip(aR) do
									if aS then
										for _, aT in _ip(aS:GetChildren()) do
											local aU = aT:IsA("BasePart") and aT
												or aT:FindFirstChildWhichIsA("BasePart", _T)
											if aU and (aU.Position - aJ).Magnitude <= aK then
												local aV = "drop_" .. _ts(aT:GetDebugId())
												aP[aV] = _T
												aA.renderEntry(
													"Drops",
													aV,
													aT,
													aU,
													aT.Name,
													_sf("%dm", _mf((aU.Position - aJ).Magnitude)),
													_cr(255, 225, 100),
													nil,
													aH,
													_T
												)
											end
										end
									end
								end
								aA.pruneMissing("Drops", aP)
							else
								aA.clearBucket("Drops")
							end
							if next(aF.CustomTargets) ~= nil then
								local aP = {}
								for id, aQ in _pr(aF.CustomTargets) do
									local aR = aQ.instance
									if _tf(aR) == "Instance" and aR.Parent then
										local aS = aR:IsA("BasePart") and aR
											or aR:FindFirstChildWhichIsA("BasePart", _T)
										if aS and (aS.Position - aJ).Magnitude <= aK then
											aP[id] = _T
											aA.renderEntry(
												"Custom",
												id,
												aR,
												aS,
												aQ.label,
												_sf("%dm", _mf((aS.Position - aJ).Magnitude)),
												aQ.color,
												nil,
												aH,
												_T
											)
										end
									end
								end
								aA.pruneMissing("Custom", aP)
							else
								aA.clearBucket("Custom")
							end
						end
					end
					do
						local aG = ax.Services.Lighting
						local aH = ax.Services.RunService
						local aI = ax.Services.UserInputService
						local aJ = ax.Services.Stats
						local aK = ax.Services.Players
						function aB.stepCrosshair(aL)
							local aM = ax.readFlag("CustomCrosshair", _F)
							if not aM or not aL or not aA.isDrawingSupported() then
								if aF.Drawings.Crosshair then
									for _, aN in _pr(aF.Drawings.Crosshair) do
										_pc(function()
											aN.Visible = _F
										end)
									end
								end
								return
							end
							if not aF.Drawings.Crosshair then
								aF.Drawings.Crosshair = {
									H = aA.newDrawing(
										"Line",
										{ Thickness = 1.5, Color = _cr(0, 225, 255), Visible = _F, ZIndex = 5 }
									),
									V = aA.newDrawing(
										"Line",
										{ Thickness = 1.5, Color = _cr(0, 225, 255), Visible = _F, ZIndex = 5 }
									),
								}
							end
							local vp = aL.ViewportSize
							local cx, cy = vp.X * 0.5, vp.Y * 0.5
							local aN = 7
							local ch = aF.Drawings.Crosshair
							if ch.H and ch.V then
								ch.H.From = _v2(cx - aN, cy)
								ch.H.To = _v2(cx + aN, cy)
								ch.H.Visible = _T
								ch.V.From = _v2(cx, cy - aN)
								ch.V.To = _v2(cx, cy + aN)
								ch.V.Visible = _T
							end
						end
						function aB.stopFreeCam()
							if not aF.Freecam.Active then
								return
							end
							aF.Freecam.Active = _F
							local aL = ax.getCamera()
							local aM = ax.getHumanoid()
							local aN = ax.getRoot()
							if aN and aF.Freecam.AnchoredRoot then
								_pc(function()
									aN.Anchored = _F
								end)
								aF.Freecam.AnchoredRoot = _F
							end
							if aL then
								_pc(function()
									aL.CameraType = Enum.CameraType.Custom
									if aM then
										aL.CameraSubject = aM
									end
								end)
							end
						end
						function aB.stepCamera(dt)
							local aL = ax.getCamera()
							local lp = ax.getLocalPlayer()
							if aL then
								if ax.readFlag("CustomFOV", _F) then
									if aF.OrigCam.FOV == nil then
										aF.OrigCam.FOV = aL.FieldOfView
									end
									local aM = _mc(_tn(ax.readFlag("FOV", 70)) or 70, 30, 120)
									if _ma(aL.FieldOfView - aM) > 0.1 then
										aL.FieldOfView = aM
									end
								elseif aF.OrigCam.FOV ~= nil then
									aL.FieldOfView = aF.OrigCam.FOV
									aF.OrigCam.FOV = nil
								end
								aB.stepCrosshair(aL)
							end
							if lp then
								if ax.readFlag("UnlockMaxZoom", _F) then
									if aF.OrigCam.MaxZoom == nil then
										aF.OrigCam.MaxZoom = lp.CameraMaxZoomDistance
									end
									local aM = _mc(_tn(ax.readFlag("CameraMaxZoom", 128)) or 128, 12, 500)
									if lp.CameraMaxZoomDistance ~= aM then
										lp.CameraMaxZoomDistance = aM
									end
								elseif aF.OrigCam.MaxZoom ~= nil then
									lp.CameraMaxZoomDistance = aF.OrigCam.MaxZoom
									aF.OrigCam.MaxZoom = nil
								end
							end
							if ax.readFlag("FreeCam", _F) and aL and aI then
								if not aF.Freecam.Active then
									aF.Freecam.Active = _T
									aF.Freecam.CFrame = aL.CFrame
									local _, aM, _ = aL.CFrame:ToEulerAnglesYXZ()
									aF.Freecam.Yaw = aM
									aF.Freecam.Pitch = 0
									local aN = ax.getRoot()
									if aN and not aN.Anchored then
										aN.Anchored = _T
										aF.Freecam.AnchoredRoot = _T
									end
									aL.CameraType = Enum.CameraType.Scriptable
								end
								if aI:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
									local aM = aI:GetMouseDelta()
									aF.Freecam.Yaw = aF.Freecam.Yaw - aM.X * 0.004
									aF.Freecam.Pitch = _mc(aF.Freecam.Pitch - aM.Y * 0.004, -1.45, 1.45)
								end
								local aM = _ca(0, aF.Freecam.Yaw, 0) * _ca(aF.Freecam.Pitch, 0, 0)
								local aN = _V3.zero
								if aI:IsKeyDown(Enum.KeyCode.W) then
									aN = aN + aM.LookVector
								end
								if aI:IsKeyDown(Enum.KeyCode.S) then
									aN = aN - aM.LookVector
								end
								if aI:IsKeyDown(Enum.KeyCode.D) then
									aN = aN + aM.RightVector
								end
								if aI:IsKeyDown(Enum.KeyCode.A) then
									aN = aN - aM.RightVector
								end
								if aI:IsKeyDown(Enum.KeyCode.E) or aI:IsKeyDown(Enum.KeyCode.Space) then
									aN = aN + _vn(0, 1, 0)
								end
								if aI:IsKeyDown(Enum.KeyCode.Q) or aI:IsKeyDown(Enum.KeyCode.LeftShift) then
									aN = aN - _vn(0, 1, 0)
								end
								local aO = _tn(ax.readFlag("FreeCamSpeed", 65)) or 65
								local aP = _mc(_tn(dt) or 0.016, 0.001, 0.1)
								local aQ = (aF.Freecam.CFrame and aF.Freecam.CFrame.Position or aL.CFrame.Position)
									+ (aN.Magnitude > 0 and aN.Unit * aO * aP or _V3.zero)
								aF.Freecam.CFrame = _cf(aQ) * aM
								aL.CFrame = aF.Freecam.CFrame
							elseif aF.Freecam.Active then
								aB.stopFreeCam()
							end
						end
						function aB.stepLighting()
							if not aG then
								return
							end
							local aL = ax.readFlag("NoFog", _F)
							local aM = ax.readFlag("DisableShadows", _F)
							local aN = ax.readFlag("CustomTime", _F)
							local aO = ax.readFlag("AmbientOverride", _F)
							local aP = ax.readFlag("DisableAtmosphere", _F)
							local aQ = aL or aM or aN or aO
							if aQ and not aF.OrigLighting then
								aF.OrigLighting = {
									FogEnd = aG.FogEnd,
									FogStart = aG.FogStart,
									GlobalShadows = aG.GlobalShadows,
									ClockTime = aG.ClockTime,
									Ambient = aG.Ambient,
									OutdoorAmbient = aG.OutdoorAmbient,
								}
							end
							if aQ then
								if aL then
									aG.FogStart = 1e6
									aG.FogEnd = 1e6
								end
								if aM then
									aG.GlobalShadows = _F
								end
								if aN then
									aG.ClockTime = _tn(ax.readFlag("ClockTime", 14)) or 14
								end
								if aO then
									local aR = ax.readFlag("AmbientColor", _cr(200, 200, 200))
									if _tf(aR) == "Color3" then
										aG.Ambient = aR
										aG.OutdoorAmbient = aR
									end
								end
							elseif aF.OrigLighting and not ax.readFlag("FullBright", _F) then
								aG.FogStart = aF.OrigLighting.FogStart
								aG.FogEnd = aF.OrigLighting.FogEnd
								aG.GlobalShadows = aF.OrigLighting.GlobalShadows
								aG.ClockTime = aF.OrigLighting.ClockTime
								aG.Ambient = aF.OrigLighting.Ambient
								aG.OutdoorAmbient = aF.OrigLighting.OutdoorAmbient
								aF.OrigLighting = nil
							end
							if aP then
								for _, aR in _ip(aG:GetChildren()) do
									if
										aR:IsA("Atmosphere")
										or aR:IsA("BloomEffect")
										or aR:IsA("BlurEffect")
										or aR:IsA("ColorCorrectionEffect")
										or aR:IsA("SunRaysEffect")
										or aR:IsA("DepthOfFieldEffect")
									then
										if aR:IsA("Atmosphere") then
											if aF.OrigAtmosphere[aR] == nil then
												aF.OrigAtmosphere[aR] = aR.Density
											end
											aR.Density = 0
										else
											if aF.OrigAtmosphere[aR] == nil then
												aF.OrigAtmosphere[aR] = aR.Enabled
											end
											aR.Enabled = _F
										end
									end
								end
							elseif next(aF.OrigAtmosphere) ~= nil then
								for aR, aS in _pr(aF.OrigAtmosphere) do
									if _tf(aR) == "Instance" and aR.Parent then
										_pc(function()
											if aR:IsA("Atmosphere") and type(aS) == "number" then
												aR.Density = aS
											elseif type(aS) == "boolean" then
												aR.Enabled = aS
											end
										end)
									end
								end
								table.clear(aF.OrigAtmosphere)
							end
						end
						function aB.setLowGFX(aL)
							local ws = ax.getWorkspace()
							if not ws then
								return
							end
							if aL then
								for _, aM in _ip(ws:GetDescendants()) do
									if
										aM:IsA("ParticleEmitter")
										or aM:IsA("Trail")
										or aM:IsA("Beam")
										or aM:IsA("Smoke")
										or aM:IsA("Fire")
										or aM:IsA("Sparkles")
									then
										if aF.OrigGfxState[aM] == nil then
											aF.OrigGfxState[aM] = { prop = "Enabled", val = aM.Enabled }
										end
										aM.Enabled = _F
									elseif aM:IsA("BasePart") and aM.CastShadow then
										if aF.OrigGfxState[aM] == nil then
											aF.OrigGfxState[aM] = { prop = "CastShadow", val = _T }
										end
										aM.CastShadow = _F
									end
								end
							else
								for aM, aN in _pr(aF.OrigGfxState) do
									if _tf(aM) == "Instance" and aM.Parent and type(aN) == "table" then
										_pc(function()
											aM[aN.prop] = aN.val
										end)
									end
								end
								table.clear(aF.OrigGfxState)
							end
						end
						function aB.set3DRendering(aL)
							if not aH or type(aH.Set3dRenderingEnabled) ~= "function" then
								return _F
							end
							local ok = _pc(aH.Set3dRenderingEnabled, aH, not aL)
							return ok == _T
						end
						function aB.applyFpsCap(aL)
							local aM = ax.resolveExec("setfpscap")
							if type(aM) ~= "function" then
								return _F
							end
							local aN = _mc(_tn(aL) or 60, 15, 360)
							local ok = _pc(aM, aN)
							return ok == _T
						end
						function aB.getPerformanceSummary()
							local ws = ax.getWorkspace()
							local aL = ws and ws.DistributedGameTime or 0
							local aM = 0
							local aN = 0
							if aJ then
								_pc(function()
									aM = _mf(aJ:GetTotalMemoryUsageMb())
								end)
								_pc(function()
									local aO = aJ:FindFirstChild("Network")
									local aP = aO and aO:FindFirstChild("ServerStatsItem")
									local aQ = aP and aP:FindFirstChild("Data Ping")
									if aQ then
										aN = _mf(aQ:GetValue())
									end
								end)
							end
							return _sf(
								"FPS: %d | Ping: %dms | Mem: %d MB | Age: %s",
								_mf(aF.CurrentFps + 0.5),
								aN,
								aM,
								ax.formatDuration(aL)
							)
						end
						function aB.stepStreamerMode()
							local on = ax.readFlag("StreamerMode", _F)
							local lp = ax.getLocalPlayer()
							local pg = lp and lp:FindFirstChild("PlayerGui")
							if not pg then
								return
							end
							if not on then
								for aL, aM in _pr(aF.Caches.StreamerText) do
									if _tf(aL) == "Instance" and aL.Parent and aL:IsA("TextLabel") then
										_pc(function()
											aL.Text = aM
										end)
									end
								end
								table.clear(aF.Caches.StreamerText)
								return
							end
							if not aK then
								return
							end
							for _, aL in _ip(pg:GetDescendants()) do
								if aL:IsA("TextLabel") and aL.Text ~= "" then
									local aM = ax.maskText(aL.Text)
									if aM ~= aL.Text then
										if aF.Caches.StreamerText[aL] == nil then
											aF.Caches.StreamerText[aL] = aL.Text
										end
										aL.Text = aM
									end
								end
							end
						end
						function aB.restoreAllVisuals()
							aB.stopFreeCam()
							aB.set3DRendering(_F)
							aB.setLowGFX(_F)
							local aL = ax.getCamera()
							if aL and aF.OrigCam.FOV ~= nil then
								aL.FieldOfView = aF.OrigCam.FOV
								aF.OrigCam.FOV = nil
							end
							local lp = ax.getLocalPlayer()
							if lp and aF.OrigCam.MaxZoom ~= nil then
								lp.CameraMaxZoomDistance = aF.OrigCam.MaxZoom
								aF.OrigCam.MaxZoom = nil
							end
							if aG and aF.OrigLighting and not ax.readFlag("FullBright", _F) then
								aG.FogStart = aF.OrigLighting.FogStart
								aG.FogEnd = aF.OrigLighting.FogEnd
								aG.GlobalShadows = aF.OrigLighting.GlobalShadows
								aG.ClockTime = aF.OrigLighting.ClockTime
								aG.Ambient = aF.OrigLighting.Ambient
								aG.OutdoorAmbient = aF.OrigLighting.OutdoorAmbient
								aF.OrigLighting = nil
							end
							for aM, aN in _pr(aF.OrigAtmosphere) do
								if _tf(aM) == "Instance" and aM.Parent then
									_pc(function()
										if aM:IsA("Atmosphere") and type(aN) == "number" then
											aM.Density = aN
										elseif type(aN) == "boolean" then
											aM.Enabled = aN
										end
									end)
								end
							end
							table.clear(aF.OrigAtmosphere)
							for aM, aN in _pr(aF.Caches.StreamerText) do
								if _tf(aM) == "Instance" and aM.Parent and aM:IsA("TextLabel") then
									_pc(function()
										aM.Text = aN
									end)
								end
							end
							table.clear(aF.Caches.StreamerText)
						end
					end
					do
						local aG = ax.Services.Players
						local aH = ax.Services.HttpService
						local aI = ax.Services.TeleportService
						local aJ = ax.Services.GuiService
						local aK = "KatalystHub/Anime_Zero_RE_RUNS/servers.json"
						function aE.canSendNow(aL)
							local aM = ax.getNow()
							if aM < aF.Webhook.ReadyAt then
								return _F
							end
							local aN = aF.Webhook.UsedTimestamps
							for i = #aN, 1, -1 do
								if aM - aN[i] >= 62 then
									_trm(aN, i)
								end
							end
							return #aN < (_tn(aL) or 5)
						end
						function aE.send(aL, aM, aN, aO, aP)
							local aQ = aP or ax.readFlag("WebhookEnabled", _F)
							local aR = ax.trim(_ts(ax.readFlag("WebhookUrl", "")))
							if aR == "" then
								aR = ax.trim(_ts(ax.readFlag("WebhookURL", "")))
							end
							if not aQ or aR == "" then
								return _F, "Webhook disabled or URL empty"
							end
							if
								not _smt(aR, "^https://discord%.com/api/webhooks/")
								and not _smt(aR, "^https://discordapp%.com/api/webhooks/")
							then
								return _F, "Invalid Discord webhook URL"
							end
							if not aP and not aE.canSendNow(5) then
								return _F, "Rate limited"
							end
							if not aH then
								return _F, "HttpService unavailable"
							end
							local lp = ax.getLocalPlayer()
							local aS = {
								username = "Katalyst",
								embeds = {
									{
										title = _ts(aL or "Anime Zero [RE-RUNS]"),
										description = _ts(aM or ""),
										color = _tn(aN) or 0x00D2FF,
										fields = type(aO) == "table" and aO or {},
										footer = {
											text = _sf(
												"Katalyst | %s | Place %d",
												lp and lp.Name or "Player",
												game.PlaceId
											),
										},
									},
								},
							}
							local aT, aU = _pc(aH.JSONEncode, aH, aS)
							if not aT or type(aU) ~= "string" then
								return _F, "JSON encode failed"
							end
							_tin(aF.Webhook.UsedTimestamps, ax.getNow())
							aF.Webhook.LastSentAt = ax.getNow()
							local aV = ax.httpRequest({
								Url = aR,
								Method = "POST",
								Headers = { ["Content-Type"] = "application/json" },
								Body = aU,
							})
							if
								aV and (
									aV.Success or ((_tn(aV.StatusCode) or 0) >= 200 and (_tn(aV.StatusCode) or 0) < 300)
								)
							then
								return _T
							end
							return _F, "HTTP request failed"
						end
						function aC.getTrialsAndGateStatus()
							local ws = ax.getWorkspace()
							local lp = ax.getLocalPlayer()
							local aL = "Trials: Not a Trials run"
							if ws and ax.getAttr(ws, "Mode") == "trials" then
								local fl = _ts(ax.getAttr(ws, "TrialsFloor") or "?")
								local rm = _ts(ax.getAttr(ws, "TrialsRoom") or "?")
								aL = _sf("Trials: Floor %s Room %s", fl, rm)
							end
							local aM = "Shadow Gate: --"
							if lp then
								local aN = _tn(ax.getAttr(lp, "RaidLeft_sololevelingraid")) or 0
								local aO = _tn(ax.getAttr(lp, "RaidMax_sololevelingraid")) or 0
								local aP = _tn(ax.getAttr(lp, "RaidRefillAt_sololevelingraid")) or 0
								local aQ = ws and ws:GetServerTimeNow() or os.time()
								local aR = _mx(0, aP - aQ)
								if aN <= 0 and aR > 0 then
									aM = _sf("Shadow Gate: 0/%d, refills in %dm", aO, math.ceil(aR / 60))
								else
									aM = _sf("Shadow Gate: %d/%d attempts", aN, aO)
								end
							end
							return aL .. " | " .. aM
						end
						function aC.stepGameAlerts()
							if ax.isUnloaded() then
								return
							end
							local lp = ax.getLocalPlayer()
							if lp then
								local aL = _tn(ax.getAttr(lp, "RaidLeft_sololevelingraid"))
								if aL ~= nil then
									local aM = aF.Alerts.LastGateLeft
									if aM ~= nil then
										if aL <= 0 and aM > 0 then
											local aN = aC.getTrialsAndGateStatus()
											if ax.readFlag("ShadowGateAlerts", _F) then
												ax.notify("Shadow Gate", "Out Of Shadow Gate Attempts", 4)
											end
											if ax.readFlag("WebhookShadowGate", _F) then
												aE.send("Raids — Out Of Shadow Gate Attempts", aN, 15680580)
											end
										elseif aL > aM then
											local aN = aC.getTrialsAndGateStatus()
											if ax.readFlag("ShadowGateAlerts", _F) then
												ax.notify("Shadow Gate", "Shadow Gate Refilled", 4)
											end
											if ax.readFlag("WebhookShadowGate", _F) then
												aE.send("Raids — Shadow Gate Refilled", aN, 2278750)
											end
										end
									end
									aF.Alerts.LastGateLeft = aL
								end
							end
							local aL, aM, aN = ax.getBossBarState()
							if aL then
								if aF.Alerts.LastBossImmune and not aM then
									if ax.readFlag("BossVulnerableAlert", _F) then
										ax.notify("Boss Vulnerable", _ts(aN or "Boss") .. " shield dropped!", 4)
									end
									if ax.readFlag("WebhookBossAlert", _F) then
										aE.send("Boss Vulnerable", _ts(aN or "Boss") .. " is now vulnerable!", 0x38E57A)
									end
								end
								aF.Alerts.LastBossImmune = aM
							else
								aF.Alerts.LastBossImmune = _F
							end
							if ax.readFlag("WebhookLowHP", _F) then
								local aO = ax.getHumanoid()
								if aO and aO.MaxHealth > 0 then
									local aP = (aO.Health / aO.MaxHealth) * 100
									local aQ = _tn(ax.readFlag("WebhookLowHPThreshold", 25)) or 25
									if aP <= aQ and aO.Health > 0 and not aF.Alerts.LastLowHpSent then
										aF.Alerts.LastLowHpSent = _T
										aE.send(
											"Low HP Alert",
											_sf("Health dropped to %.0f%% (%.0f/%.0f)", aP, aO.Health, aO.MaxHealth),
											0xFF8800
										)
									elseif aP > aQ + 15 then
										aF.Alerts.LastLowHpSent = _F
									end
								end
							end
						end
						function aC.installAntiKick()
							if aF.AntiKickInstalled then
								return _T
							end
							local aL = ax.resolveExec("hookmetamethod")
							local aM = ax.resolveExec("getnamecallmethod")
							local aN = ax.resolveExec("checkcaller")
							local aO = ax.resolveExec("newcclosure")
							if type(aL) ~= "function" or type(aM) ~= "function" then
								ax.notify("Anti Kick", "Your executor can't block kicks", 3)
								ax.setFlag("AntiKick", _F)
								return _F
							end
							local lp = ax.getLocalPlayer()
							local aP = type(aO) == "function" and aO or function(fn)
								return fn
							end
							local ok = _pc(function()
								local aQ
								aQ = aL(
									game,
									"__namecall",
									aP(function(self, ...)
										if ax.readFlag("AntiKick", _F) and not ax.isUnloaded() then
											local aR = type(aN) == "function" and aN()
											if not aR and self == lp then
												local aS = aM()
												if aS == "Kick" or aS == "kick" then
													return nil
												end
											end
										end
										return aQ(self, ...)
									end)
								)
							end)
							if ok then
								aF.AntiKickInstalled = _T
								ax.notify("Anti Kick", "Kick protection active", 2.5)
								return _T
							end
							ax.notify("Anti Kick", "Failed to install Anti Kick hook", 3)
							ax.setFlag("AntiKick", _F)
							return _F
						end
						function aC.triggerRejoinSequence()
							if aF.RejoinTriggered or ax.isUnloaded() then
								return
							end
							aF.RejoinTriggered = _T
							if ax.readFlag("SaveRejoinSpot", _F) then
								az.saveRejoinSpot()
							end
							local aL = ax.resolveExec("queue_on_teleport") or ax.resolveExec("queueonteleport")
							if type(aL) == "function" then
								_pc(aL, "-- KatalystHub Anime_Zero_RE_RUNS auto-rejoin placeholder")
							end
							local lp = ax.getLocalPlayer()
							if aI and lp then
								_tkd(0.6, function()
									local ok = _pc(function()
										aI:TeleportToPlaceInstance(game.PlaceId, game.JobId, lp)
									end)
									if not ok then
										_pc(function()
											aI:Teleport(game.PlaceId, lp)
										end)
									end
								end)
							end
						end
						function aC.bindAutoRejoinHooks()
							if aJ then
								local ok, aL = _pc(function()
									return aJ.ErrorMessageChanged
								end)
								if ok and aL then
									ax.trackConn(
										"AutoRejoinGuiErr",
										aL:Connect(function()
											if ax.readFlag("AutoRejoin", _F) then
												aC.triggerRejoinSequence()
											end
										end)
									)
								end
							end
							if aI then
								local ok, aL = _pc(function()
									return aI.TeleportInitFailed
								end)
								if ok and aL then
									ax.trackConn(
										"AutoRejoinTpFail",
										aL:Connect(function()
											if ax.readFlag("AutoRejoin", _F) then
												_tkw(1.5)
												aF.RejoinTriggered = _F
												aD.hopServer("Random")
											end
										end)
									)
								end
							end
						end
						function aC.bindChatListener(aL)
							if _tf(aL) ~= "Instance" or aF.Caches.ChatHooked[aL] then
								return
							end
							local ok, aM = _pc(function()
								return aL.Chatted
							end)
							if ok and aM then
								aF.Caches.ChatHooked[aL] = _T
								ax.trackConn(
									"Chat_" .. _ts(aL.UserId),
									aM:Connect(function(aN)
										if ax.readFlag("StreamerMode", _F) then
											aB.stepStreamerMode()
										end
										local _ = aN
									end)
								)
							end
						end
						function aD.loadRecentServers()
							local aL = ax.readJsonSafe(aK)
							local aM = {}
							if type(aL) == "table" then
								for _, aN in _ip(aL) do
									if type(aN) == "table" and aN.job and aN.job ~= "" then
										_tin(aM, aN)
									end
								end
							end
							return aM
						end
						function aD.recordCurrentServer()
							local aL = aD.loadRecentServers()
							local aM = { { place = game.PlaceId, job = _ts(game.JobId), at = os.time() } }
							for _, aN in _ip(aL) do
								if aN.job ~= _ts(game.JobId) and #aM < 12 then
									_tin(aM, aN)
								end
							end
							ax.writeJsonSafe(aK, aM)
							local aN = {}
							local aO = {}
							for aP, aQ in _ip(aM) do
								local aR = ax.formatDuration(os.time() - (_tn(aQ.at) or os.time()))
								local aS = _sf("#%d  %s (%s ago)", aP, _ssb(_ts(aQ.job), 1, 8), aR)
								_tin(aN, aS)
								aO[aS] = aQ
							end
							if #aN == 0 then
								_tin(aN, "None yet")
							end
							aF.Caches.RecentServers = aN
							aF.Caches.RecentLookup = aO
							return aN, aO
						end
						function aD.fetchPublicServers(aL, aM)
							if not aH then
								return {}, {}
							end
							local aN = (aL == "Desc" or aL == "Asc") and aL or "Asc"
							local aO = _mc(_tn(aM) or 2, 1, 5)
							local aP = ""
							local aQ = {}
							local aR = _tn(ax.readFlag("MinPlayers", 1)) or 1
							for _ = 1, aO do
								local aS = _sf(
									"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100%s",
									game.PlaceId,
									aN,
									aP ~= "" and ("&cursor=" .. aH:UrlEncode(aP)) or ""
								)
								local aT = ax.httpRequest({ Url = aS, Method = "GET" })
								if not aT or type(aT.Body) ~= "string" then
									break
								end
								local aU, aV = _pc(aH.JSONDecode, aH, aT.Body)
								if not aU or type(aV) ~= "table" or type(aV.data) ~= "table" then
									break
								end
								for _, aW in _ip(aV.data) do
									if type(aW) == "table" and aW.id and aW.id ~= game.JobId then
										local aX = _tn(aW.playing) or 0
										local aY = _tn(aW.maxPlayers) or 100
										if aX >= aR and aX < aY then
											_tin(aQ, aW)
										end
									end
								end
								if type(aV.nextPageCursor) == "string" and #aV.nextPageCursor > 0 then
									aP = aV.nextPageCursor
								else
									break
								end
							end
							local aS = {}
							local aT = {}
							for aU, aV in _ip(aQ) do
								local aW = aV.ping and (_ts(aV.ping) .. "ms") or "?ms"
								local aX =
									_sf("#%d  %d/%d players  %s", aU, _tn(aV.playing) or 0, _tn(aV.maxPlayers) or 0, aW)
								_tin(aS, aX)
								aT[aX] = aV
							end
							aF.Caches.ServerList = aS
							aF.Caches.ServerRaw = aT
							return aS, aT
						end
						function aD.teleportToInstance(aL, aM)
							local lp = ax.getLocalPlayer()
							if not aI or not lp then
								ax.notify("Server", "TeleportService unavailable", 3)
								return _F
							end
							if ax.readFlag("SaveRejoinSpot", _F) then
								az.saveRejoinSpot()
							end
							local aN = _tn(aL) or game.PlaceId
							local aO = _ts(aM or "")
							if aO == "" then
								return _F
							end
							local ok, aP = _pc(function()
								aI:TeleportToPlaceInstance(aN, aO, lp)
							end)
							if not ok then
								ax.notify("Server", "Couldn't join that server: " .. _ts(aP), 3)
								return _F
							end
							return _T
						end
						function aD.hopServer(aL)
							if aF.HopBusy then
								return _F
							end
							aF.HopBusy = _T
							local aM = _ts(aL or ax.readFlag("HopTo", "Random"))
							local aN = (aM == "Fullest") and "Desc" or "Asc"
							local _, aO = aD.fetchPublicServers(aN, 2)
							local aP = {}
							for _, aQ in _pr(aO) do
								_tin(aP, aQ)
							end
							if #aP == 0 then
								aF.HopBusy = _F
								ax.notify("Server Hop", "No other server found, rejoining", 3)
								return aD.teleportToInstance(game.PlaceId, game.JobId)
							end
							local aQ = nil
							if aM == "Lowest Ping" then
								table.sort(aP, function(a, b)
									return (_tn(a.ping) or 9999) < (_tn(b.ping) or 9999)
								end)
								aQ = aP[1]
							elseif aM == "Smallest" then
								table.sort(aP, function(a, b)
									return (_tn(a.playing) or 999) < (_tn(b.playing) or 999)
								end)
								aQ = aP[1]
							elseif aM == "Fullest" then
								table.sort(aP, function(a, b)
									return (_tn(a.playing) or 0) > (_tn(b.playing) or 0)
								end)
								aQ = aP[1]
							else
								aQ = aP[math.random(1, #aP)]
							end
							aF.HopBusy = _F
							if aQ and aQ.id then
								return aD.teleportToInstance(game.PlaceId, aQ.id)
							end
							return _F
						end
						function aD.joinServerFromText(aL)
							local aM = _ts(aL or ax.readFlag("ServerLink", ""))
							local aN = _smt(aM, "gameInstanceId=([%x%-]+)")
							if not aN then
								aN = _smt(aM, "^%s*(%x+%-%x+%-%x+%-%x+%-%x+)%s*$")
							end
							if not aN then
								ax.notify("Server", "That isn't a server link", 3)
								return _F
							end
							local aO = _tn(_smt(aM, "placeId=(%d+)")) or game.PlaceId
							return aD.teleportToInstance(aO, aN)
						end
						function aD.copyJobId()
							ax.copyToClipboard(_ts(game.JobId), "Job ID")
						end
						function aD.copyServerLink()
							local aL = _sf(
								"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
								game.PlaceId,
								_ts(game.JobId)
							)
							ax.copyToClipboard(aL, "Server Link")
						end
						function aD.getServerInfoSummary()
							local ws = ax.getWorkspace()
							local aL = ws and ws.DistributedGameTime or 0
							local aM = aG and #aG:GetPlayers() or 0
							local aN = aG and aG.MaxPlayers or 0
							return _sf(
								"Place %d | Players: %d/%d | Age: %s",
								game.PlaceId,
								aM,
								aN,
								ax.formatDuration(aL)
							)
						end
						function aD.stepHopTimer()
							local on = ax.readFlag("HopTimer", _F)
							if not on then
								aF.HopTimer.Running = _F
								if aF.Labels.HopTimer and type(aF.Labels.HopTimer.SetText) == "function" then
									_pc(aF.Labels.HopTimer.SetText, aF.Labels.HopTimer, "Timer is off")
								end
								return
							end
							if not aF.HopTimer.Running then
								local aL = _mc(_tn(ax.readFlag("HopTimerMinutes", 30)) or 30, 1, 180)
								aF.HopTimer.Running = _T
								aF.HopTimer.Deadline = ax.getNow() + (aL * 60)
							end
							local aL = _mx(0, aF.HopTimer.Deadline - ax.getNow())
							if aF.Labels.HopTimer and type(aF.Labels.HopTimer.SetText) == "function" then
								_pc(
									aF.Labels.HopTimer.SetText,
									aF.Labels.HopTimer,
									"Hopping in " .. ax.formatDuration(aL)
								)
							end
							if aL <= 0 then
								aF.HopTimer.Running = _F
								ax.setFlag("HopTimer", _F)
								aD.hopServer(ax.readFlag("HopTo", "Random"))
							end
						end
						aD.recordCurrentServer()
					end
					do
						local aG = ap.MoveTab or am.MoveTab
						if aG and type(aG.AddGroupbox) == "function" then
							do
								local aH = aG:AddGroupbox("Extended Movement & Physics", "wind")
								if ax.canAddControl("FlyMode") then
									aH:AddDropdown("FlyMode", {
										Text = "Fly Mode",
										Description = "BodyVelocity, CFrame, or Velocity flight engine",
										Values = { "BodyVelocity", "CFrame", "Velocity" },
										Default = aq.FlyMode or "BodyVelocity",
										Callback = function(v)
											aq.FlyMode = type(v) == "table" and (next(v) or "BodyVelocity")
												or _ts(v or "BodyVelocity")
											if aq.FlyMode ~= "BodyVelocity" then
												ay.stopFly()
											end
										end,
									})
								end
								if ax.canAddControl("FlyVerticalMult") then
									aH:AddSlider("FlyVerticalMult", {
										Text = "Fly Vertical Scale",
										Default = aq.FlyVerticalMult or 1,
										Min = 0.5,
										Max = 3,
										Decimals = 1,
										Suffix = "x",
										Callback = function(v)
											aq.FlyVerticalMult = _tn(v) or 1
										end,
									})
								end
								if ax.canAddControl("InfiniteJump") then
									local aI = aH:AddToggle("InfiniteJump", {
										Text = "Infinite Jump",
										Default = aq.InfiniteJump == _T,
										Callback = function(v)
											aq.InfiniteJump = v == _T
										end,
									})
									if an and type(an.BindKeybind) == "function" then
										an:BindKeybind(aI, { Default = Enum.KeyCode.J })
									end
								end
								if ax.canAddControl("InfiniteJumpPower") then
									aH:AddSlider("InfiniteJumpPower", {
										Text = "Infinite Jump Boost",
										Default = aq.InfiniteJumpPower or 55,
										Min = 30,
										Max = 160,
										Decimals = 0,
										Callback = function(v)
											aq.InfiniteJumpPower = _tn(v) or 55
										end,
									})
								end
								if ax.canAddControl("JumpPowerToggle") then
									aH:AddToggle("JumpPowerToggle", {
										Text = "Custom JumpPower",
										Default = _F,
										Callback = function(v)
											aq.JumpPowerToggle = v == _T
											if not v then
												local aI = ax.getHumanoid()
												if aI then
													aI.JumpPower = 50
												end
											end
										end,
									})
								end
								if ax.canAddControl("JumpPower") then
									aH:AddSlider("JumpPower", {
										Text = "JumpPower",
										Default = aq.JumpPower or 50,
										Min = 50,
										Max = 250,
										Decimals = 0,
										Callback = function(v)
											aq.JumpPower = _tn(v) or 50
										end,
									})
								end
								if ax.canAddControl("AirWalk") then
									aH:AddToggle("AirWalk", {
										Text = "Air Walk",
										Description = "Maintains an invisible platform under your feet",
										Default = _F,
										Callback = function(v)
											aq.AirWalk = v == _T
											if not v then
												ay.destroyAirWalk()
											end
										end,
									})
								end
								if ax.canAddControl("NoVoidFall") then
									aH:AddToggle("NoVoidFall", {
										Text = "Void Fall Rescue",
										Default = _F,
										Callback = function(v)
											aq.NoVoidFall = v == _T
										end,
									})
								end
								if ax.canAddControl("VoidFloorY") then
									aH:AddSlider("VoidFloorY", {
										Text = "Void Floor Y",
										Default = aq.VoidFloorY or -180,
										Min = -500,
										Max = 0,
										Decimals = 0,
										Callback = function(v)
											aq.VoidFloorY = _tn(v) or -180
										end,
									})
								end
								if ax.canAddControl("ClickTeleport") then
									aH:AddToggle("ClickTeleport", {
										Text = "Click Teleport",
										Description = "Hold the Click TP Key and left-click to teleport",
										Default = _F,
										Callback = function(v)
											aq.ClickTeleport = v == _T
										end,
									})
								end
								if ax.canAddControl("ClickTPKey") then
									aH:AddDropdown("ClickTPKey", {
										Text = "Click TP Key",
										Values = { "LeftControl", "LeftAlt", "LeftShift" },
										Default = aq.ClickTPKey or "LeftControl",
										Callback = function(v)
											aq.ClickTPKey = type(v) == "table" and (next(v) or "LeftControl")
												or _ts(v or "LeftControl")
										end,
									})
								end
							end
							do
								local aH = aG:AddGroupbox("Avatar & Fun Physics", "sparkles")
								if ax.canAddControl("AvatarScale") then
									aH:AddSlider("AvatarScale", {
										Text = "Avatar Scale",
										Default = 1,
										Min = 0.3,
										Max = 5,
										Decimals = 2,
										Suffix = "x",
										Callback = function(v)
											aq.AvatarScale = _tn(v) or 1
											if _ma(aq.AvatarScale - 1) > 0.01 then
												ay.applyAvatarScale(aq.AvatarScale)
											end
										end,
									})
								end
								if ax.canAddButton("Apply Avatar Scale") then
									ax.markButtonAdded("Apply Avatar Scale", "Move")
									aH:AddButton({
										Text = "Apply Avatar Scale",
										Func = function()
											local ok, aI = ay.applyAvatarScale(aq.AvatarScale or 1)
											if not ok then
												ax.notify("Avatar Scale", _ts(aI), 2.5)
											end
										end,
									})
								end
								if ax.canAddControl("BigHead") then
									aH:AddToggle("BigHead", {
										Text = "Big Head",
										Default = _F,
										Callback = function(v)
											aq.BigHead = v == _T
											local ok, aI = ay.setBigHead(aq.BigHead)
											if not ok and aq.BigHead then
												ax.notify("Big Head", _ts(aI), 2.5)
											end
										end,
									})
								end
								if ax.canAddControl("InvisibleChar") then
									aH:AddToggle("InvisibleChar", {
										Text = "Invisible Character (Local)",
										Default = _F,
										Callback = function(v)
											aq.InvisibleChar = v == _T
											ay.setInvisible(aq.InvisibleChar)
										end,
									})
								end
								if ax.canAddControl("SpinBot") then
									aH:AddToggle("SpinBot", {
										Text = "Spin Bot",
										Default = _F,
										Callback = function(v)
											aq.SpinBot = v == _T
										end,
									})
								end
								if ax.canAddControl("SpinSpeed") then
									aH:AddSlider("SpinSpeed", {
										Text = "Spin Speed",
										Default = 12,
										Min = 1,
										Max = 40,
										Decimals = 0,
										Callback = function(v)
											aq.SpinSpeed = _tn(v) or 12
										end,
									})
								end
								if ax.canAddButton("Fling Burst") then
									ax.markButtonAdded("Fling Burst", "Move")
									aH:AddButton({
										Text = "Fling Burst",
										Func = function()
											ay.launchFling(_F)
										end,
									})
								end
								if ax.canAddButton("Sky Launch") then
									ax.markButtonAdded("Sky Launch", "Move")
									aH:AddButton({
										Text = "Sky Launch",
										Func = function()
											ay.launchFling(_T)
										end,
									})
								end
							end
							do
								local aH = aG:AddGroupbox("Safe Tween & Anime Zero Landmarks", "compass")
								if ax.canAddControl("TweenSpeed") then
									aH:AddSlider("TweenSpeed", {
										Text = "Tween Travel Speed",
										Default = aq.TweenSpeed or 140,
										Min = 40,
										Max = 350,
										Decimals = 0,
										Suffix = " st/s",
										Callback = function(v)
											aq.TweenSpeed = _tn(v) or 140
										end,
									})
								end
								local aI = az.collectAnimeZeroLandmarks()
								if ax.canAddControl("AZLandmarkSelect") then
									aH:AddDropdown("AZLandmarkSelect", {
										Text = "Detected Landmarks",
										Values = aI,
										Default = aI[1],
										Callback = function(v)
											aq.AZLandmarkSelect = type(v) == "table" and (next(v) or "") or _ts(v or "")
										end,
									})
								end
								if ax.canAddButton("Refresh Landmarks") then
									ax.markButtonAdded("Refresh Landmarks", "Move")
									aH:AddButton({
										Text = "Refresh Landmarks",
										Func = function()
											local aJ = az.collectAnimeZeroLandmarks()
											if
												an
												and an.Options
												and an.Options.AZLandmarkSelect
												and type(an.Options.AZLandmarkSelect.SetValues) == "function"
											then
												an.Options.AZLandmarkSelect:SetValues(aJ)
											end
											ax.notify("Landmarks", "Found " .. _ts(#aJ) .. " entries", 2)
										end,
									})
								end
								if ax.canAddButton("Teleport to Landmark") then
									ax.markButtonAdded("Teleport to Landmark", "Move")
									aH:AddButton({
										Text = "Teleport to Landmark",
										Func = function()
											local cf = aF.Caches.LandmarkMap[_ts(ax.readFlag("AZLandmarkSelect", ""))]
											if cf then
												az.teleportToCFrame(cf)
											else
												ax.notify("Landmarks", "Refresh and pick a valid landmark", 2.5)
											end
										end,
									})
								end
								if ax.canAddButton("Tween to Landmark") then
									ax.markButtonAdded("Tween to Landmark", "Move")
									aH:AddButton({
										Text = "Tween to Landmark",
										Func = function()
											local cf = aF.Caches.LandmarkMap[_ts(ax.readFlag("AZLandmarkSelect", ""))]
											if cf then
												_tks(az.tweenToCFrame, cf)
											else
												ax.notify("Landmarks", "Refresh and pick a valid landmark", 2.5)
											end
										end,
									})
								end
								if ax.canAddButton("Teleport to Active Lever") then
									ax.markButtonAdded("Teleport to Active Lever", "Move")
									aH:AddButton({
										Text = "Teleport to Active Lever",
										Func = function()
											az.teleportToLever(_F)
										end,
									})
								end
								if ax.canAddButton("Teleport to Exit / Lift") then
									ax.markButtonAdded("Teleport to Exit / Lift", "Move")
									aH:AddButton({
										Text = "Teleport to Exit / Lift",
										Func = function()
											az.teleportToExit(_F)
										end,
									})
								end
								if ax.canAddButton("Teleport to Queue Room") then
									ax.markButtonAdded("Teleport to Queue Room", "Move")
									aH:AddButton({
										Text = "Teleport to Queue Room",
										Func = function()
											az.teleportToQueueRoom(_F)
										end,
									})
								end
								if ax.canAddButton("Teleport to Nearest Enemy") then
									ax.markButtonAdded("Teleport to Nearest Enemy", "Move")
									aH:AddButton({
										Text = "Teleport to Nearest Enemy",
										Func = function()
											az.teleportToNearestEnemy(_F)
										end,
									})
								end
								if ax.canAddButton("Cancel Active Tween") then
									ax.markButtonAdded("Cancel Active Tween", "Move")
									aH:AddButton({
										Text = "Cancel Active Tween",
										Func = function()
											az.cancelTween()
										end,
									})
								end
							end
							do
								local aH = aG:AddGroupbox("Player Travel & Waypoints", "map-pin")
								local aI = az.getPlayerNames()
								if ax.canAddControl("SelectedPlayer") then
									aH:AddDropdown("SelectedPlayer", {
										Text = "Target Player",
										Values = aI,
										Default = aI[1],
										Callback = function(v)
											aq.SelectedPlayer = type(v) == "table" and (next(v) or "") or _ts(v or "")
											if ax.readFlag("SpectatePlayer", _F) then
												az.setSpectate(_T, aq.SelectedPlayer)
											end
										end,
									})
								end
								if ax.canAddButton("Teleport to Player") then
									ax.markButtonAdded("Teleport to Player", "Move")
									aH:AddButton({
										Text = "Teleport to Player",
										Func = function()
											az.teleportToPlayer(aq.SelectedPlayer, _F)
										end,
									})
								end
								if ax.canAddButton("Tween to Player") then
									ax.markButtonAdded("Tween to Player", "Move")
									aH:AddButton({
										Text = "Tween to Player",
										Func = function()
											_tks(az.teleportToPlayer, aq.SelectedPlayer, _T)
										end,
									})
								end
								if ax.canAddControl("SpectatePlayer") then
									aH:AddToggle("SpectatePlayer", {
										Text = "Spectate Player",
										Default = _F,
										Callback = function(v)
											aq.SpectatePlayer = v == _T
											az.setSpectate(aq.SpectatePlayer, aq.SelectedPlayer)
										end,
									})
								end
								if ax.canAddControl("AttachToPlayer") then
									aH:AddToggle("AttachToPlayer", {
										Text = "Attach to Player",
										Default = _F,
										Callback = function(v)
											aq.AttachToPlayer = v == _T
										end,
									})
								end
								if ax.canAddControl("AttachMode") then
									aH:AddDropdown("AttachMode", {
										Text = "Attach Mode",
										Values = { "Behind", "Above", "Orbit" },
										Default = aq.AttachMode or "Behind",
										Callback = function(v)
											aq.AttachMode = type(v) == "table" and (next(v) or "Behind")
												or _ts(v or "Behind")
										end,
									})
								end
								if ax.canAddControl("AttachDistance") then
									aH:AddSlider("AttachDistance", {
										Text = "Attach Distance",
										Default = aq.AttachDistance or 5,
										Min = 2,
										Max = 25,
										Decimals = 0,
										Suffix = " st",
										Callback = function(v)
											aq.AttachDistance = _tn(v) or 5
										end,
									})
								end
								aH:AddDivider()
								if ax.canAddControl("WaypointName") then
									aH:AddInput("WaypointName", {
										Text = "Waypoint Name",
										Default = "",
										Placeholder = "e.g. BossDoor",
										Callback = function(v)
											aq.WaypointName = _ts(v or "")
										end,
									})
								end
								local aJ = az.getWaypointNames()
								if ax.canAddControl("SelectedWaypoint") then
									aH:AddDropdown("SelectedWaypoint", {
										Text = "Saved Waypoints",
										Values = aJ,
										Default = aJ[1],
										Callback = function(v)
											aq.SelectedWaypoint = type(v) == "table" and (next(v) or "") or _ts(v or "")
										end,
									})
								end
								if ax.canAddButton("Save Waypoint") then
									ax.markButtonAdded("Save Waypoint", "Move")
									aH:AddButton({
										Text = "Save Waypoint",
										Func = function()
											if az.addWaypoint(aq.WaypointName) then
												if
													an
													and an.Options
													and an.Options.SelectedWaypoint
													and type(an.Options.SelectedWaypoint.SetValues) == "function"
												then
													an.Options.SelectedWaypoint:SetValues(az.getWaypointNames())
												end
											end
										end,
									})
								end
								if ax.canAddButton("Teleport Waypoint") then
									ax.markButtonAdded("Teleport Waypoint", "Move")
									aH:AddButton({
										Text = "Teleport Waypoint",
										Func = function()
											az.teleportWaypoint(aq.SelectedWaypoint, _F)
										end,
									})
								end
								if ax.canAddButton("Delete Waypoint") then
									ax.markButtonAdded("Delete Waypoint", "Move")
									aH:AddButton({
										Text = "Delete Waypoint",
										Func = function()
											if az.deleteWaypoint(aq.SelectedWaypoint) then
												if
													an
													and an.Options
													and an.Options.SelectedWaypoint
													and type(an.Options.SelectedWaypoint.SetValues) == "function"
												then
													an.Options.SelectedWaypoint:SetValues(az.getWaypointNames())
												end
											end
										end,
									})
								end
								if ax.canAddButton("Copy Position") then
									ax.markButtonAdded("Copy Position", "Move")
									aH:AddButton({
										Text = "Copy Position",
										Func = function()
											az.copyCurrentPosition()
										end,
									})
								end
							end
						end
						local aH = ap.EspTab or am.EspTab
						if aH and type(aH.AddGroupbox) == "function" then
							do
								local aI = aH:AddGroupbox("Dual-Backend ESP & Chams", "scan-eye")
								if ax.canAddControl("PlayerESP") then
									aI:AddToggle("PlayerESP", {
										Text = "Player ESP",
										Default = aq.PlayerESP == _T,
										Callback = function(v)
											aq.PlayerESP = v == _T
											if not v then
												aA.clearBucket("Players")
											end
										end,
									})
								end
								if ax.canAddControl("BossESP") then
									aI:AddToggle("BossESP", {
										Text = "Boss & Immune ESP",
										Description = "Highlights high-HP bosses and shows IMMUNE / VULNERABLE status",
										Default = _F,
										Callback = function(v)
											aq.BossESP = v == _T
											if not v then
												aA.clearBucket("Bosses")
											end
										end,
									})
								end
								if ax.canAddControl("ObjectiveESP") then
									aI:AddToggle("ObjectiveESP", {
										Text = "Lever, Rubble, Exit & Queue ESP",
										Default = _F,
										Callback = function(v)
											aq.ObjectiveESP = v == _T
											if not v then
												aA.clearBucket("Objectives")
											end
										end,
									})
								end
								if ax.canAddControl("DropESP") then
									aI:AddToggle("DropESP", {
										Text = "Drops & Chest ESP",
										Default = _F,
										Callback = function(v)
											aq.DropESP = v == _T
											if not v then
												aA.clearBucket("Drops")
											end
										end,
									})
								end
								aI:AddDivider()
								if ax.canAddControl("ESPShowBoxes") then
									aI:AddToggle("ESPShowBoxes", {
										Text = "2D Boxes",
										Default = _T,
										Callback = function(v)
											aq.ESPShowBoxes = v == _T
										end,
									})
								end
								if ax.canAddControl("ESPShowHealth") then
									aI:AddToggle("ESPShowHealth", {
										Text = "Health Bars",
										Default = _T,
										Callback = function(v)
											aq.ESPShowHealth = v == _T
										end,
									})
								end
								if ax.canAddControl("ESPShowTracers") then
									aI:AddToggle("ESPShowTracers", {
										Text = "Tracers",
										Default = _F,
										Callback = function(v)
											aq.ESPShowTracers = v == _T
										end,
									})
								end
								if ax.canAddControl("ESPShowChams") then
									aI:AddToggle("ESPShowChams", {
										Text = "Highlight Chams",
										Default = _F,
										Callback = function(v)
											aq.ESPShowChams = v == _T
										end,
									})
								end
								if ax.canAddControl("ESPDistanceText") then
									aI:AddToggle("ESPDistanceText", {
										Text = "Show Distance",
										Default = _T,
										Callback = function(v)
											aq.ESPDistanceText = v == _T
										end,
									})
								end
								if ax.canAddControl("ESPRainbow") then
									aI:AddToggle("ESPRainbow", {
										Text = "Rainbow ESP",
										Default = _F,
										Callback = function(v)
											aq.ESPRainbow = v == _T
										end,
									})
								end
							end
							do
								local aI = aH:AddGroupbox("ESP Appearance & Colors", "palette")
								if ax.canAddControl("ESPMaxDistance") then
									aI:AddSlider("ESPMaxDistance", {
										Text = "Max ESP Distance",
										Default = 1500,
										Min = 100,
										Max = 5000,
										Decimals = 0,
										Suffix = "m",
										Callback = function(v)
											aq.ESPMaxDistance = _tn(v) or 1500
										end,
									})
								end
								if ax.canAddControl("ESPTextSize") then
									aI:AddSlider("ESPTextSize", {
										Text = "ESP Text Size",
										Default = 13,
										Min = 10,
										Max = 22,
										Decimals = 0,
										Callback = function(v)
											aq.ESPTextSize = _tn(v) or 13
										end,
									})
								end
								if ax.canAddControl("ESPTracerOrigin") then
									aI:AddDropdown("ESPTracerOrigin", {
										Text = "Tracer Origin",
										Values = { "Bottom", "Center", "Mouse" },
										Default = "Bottom",
										Callback = function(v)
											aq.ESPTracerOrigin = type(v) == "table" and (next(v) or "Bottom")
												or _ts(v or "Bottom")
										end,
									})
								end
								if ax.canAddControl("ESPChamsFillTrans") then
									aI:AddSlider("ESPChamsFillTrans", {
										Text = "Chams Fill Transparency",
										Default = 0.65,
										Min = 0,
										Max = 1,
										Decimals = 2,
										Callback = function(v)
											aq.ESPChamsFillTrans = _tn(v) or 0.65
										end,
									})
								end
								if ax.canAddControl("ESPChamsOutlineTrans") then
									aI:AddSlider("ESPChamsOutlineTrans", {
										Text = "Chams Outline Transparency",
										Default = 0.1,
										Min = 0,
										Max = 1,
										Decimals = 2,
										Callback = function(v)
											aq.ESPChamsOutlineTrans = _tn(v) or 0.1
										end,
									})
								end
								if ax.canAddControl("ESPPlayerColor") then
									aI:AddColorPicker("ESPPlayerColor", {
										Text = "Player ESP Color",
										Default = _cr(90, 200, 255),
										Callback = function(c)
											aq.ESPPlayerColor = c
										end,
									})
								end
								if ax.canAddControl("ESPMobColor") then
									aI:AddColorPicker("ESPMobColor", {
										Text = "Mob ESP Color",
										Default = _cr(255, 110, 90),
										Callback = function(c)
											aq.ESPMobColor = c
										end,
									})
								end
								if ax.canAddControl("ESPBossColor") then
									aI:AddColorPicker("ESPBossColor", {
										Text = "Boss ESP Color",
										Default = _cr(255, 205, 65),
										Callback = function(c)
											aq.ESPBossColor = c
										end,
									})
								end
								if ax.canAddControl("ESPObjectiveColor") then
									aI:AddColorPicker("ESPObjectiveColor", {
										Text = "Objective ESP Color",
										Default = _cr(115, 255, 165),
										Callback = function(c)
											aq.ESPObjectiveColor = c
										end,
									})
								end
							end
							do
								local aI = aH:AddGroupbox("Camera, Crosshair & Lighting", "camera")
								if ax.canAddControl("CustomFOV") then
									aI:AddToggle("CustomFOV", {
										Text = "Custom FOV",
										Default = aq.CustomFOV == _T,
										Callback = function(v)
											aq.CustomFOV = v == _T
										end,
									})
								end
								if ax.canAddControl("FOV") then
									aI:AddSlider("FOV", {
										Text = "Field of View",
										Default = aq.FOV or 70,
										Min = 30,
										Max = 120,
										Decimals = 0,
										Callback = function(v)
											aq.FOV = _tn(v) or 70
										end,
									})
								end
								if ax.canAddControl("UnlockMaxZoom") then
									aI:AddToggle("UnlockMaxZoom", {
										Text = "Custom Max Camera Zoom",
										Default = _F,
										Callback = function(v)
											aq.UnlockMaxZoom = v == _T
										end,
									})
								end
								if ax.canAddControl("CameraMaxZoom") then
									aI:AddSlider("CameraMaxZoom", {
										Text = "Max Zoom Distance",
										Default = 128,
										Min = 12,
										Max = 500,
										Decimals = 0,
										Callback = function(v)
											aq.CameraMaxZoom = _tn(v) or 128
										end,
									})
								end
								if ax.canAddControl("FreeCam") then
									local aJ = aI:AddToggle("FreeCam", {
										Text = "Free Cam",
										Description = "WASD + E/Q + Right Mouse to look around",
										Default = _F,
										Callback = function(v)
											aq.FreeCam = v == _T
											if not v then
												aB.stopFreeCam()
											end
										end,
									})
									if an and type(an.BindKeybind) == "function" then
										an:BindKeybind(aJ, { Default = Enum.KeyCode.P })
									end
								end
								if ax.canAddControl("FreeCamSpeed") then
									aI:AddSlider("FreeCamSpeed", {
										Text = "Free Cam Speed",
										Default = 65,
										Min = 15,
										Max = 250,
										Decimals = 0,
										Callback = function(v)
											aq.FreeCamSpeed = _tn(v) or 65
										end,
									})
								end
								if ax.canAddControl("CustomCrosshair") then
									aI:AddToggle("CustomCrosshair", {
										Text = "2D Crosshair Overlay",
										Default = _F,
										Callback = function(v)
											aq.CustomCrosshair = v == _T
										end,
									})
								end
								aI:AddDivider()
								if ax.canAddControl("NoFog") then
									aI:AddToggle("NoFog", {
										Text = "Remove Fog",
										Default = _F,
										Callback = function(v)
											aq.NoFog = v == _T
											aB.stepLighting()
										end,
									})
								end
								if ax.canAddControl("DisableShadows") then
									aI:AddToggle("DisableShadows", {
										Text = "Disable Global Shadows",
										Default = _F,
										Callback = function(v)
											aq.DisableShadows = v == _T
											aB.stepLighting()
										end,
									})
								end
								if ax.canAddControl("DisableAtmosphere") then
									aI:AddToggle("DisableAtmosphere", {
										Text = "Disable Atmosphere & PostFX",
										Default = _F,
										Callback = function(v)
											aq.DisableAtmosphere = v == _T
											aB.stepLighting()
										end,
									})
								end
								if ax.canAddControl("CustomTime") then
									aI:AddToggle("CustomTime", {
										Text = "Override Time of Day",
										Default = _F,
										Callback = function(v)
											aq.CustomTime = v == _T
											aB.stepLighting()
										end,
									})
								end
								if ax.canAddControl("ClockTime") then
									aI:AddSlider("ClockTime", {
										Text = "Clock Time",
										Default = 14,
										Min = 0,
										Max = 24,
										Decimals = 1,
										Callback = function(v)
											aq.ClockTime = _tn(v) or 14
											aB.stepLighting()
										end,
									})
								end
								if ax.canAddControl("AmbientOverride") then
									aI:AddToggle("AmbientOverride", {
										Text = "Override Ambient Color",
										Default = _F,
										Callback = function(v)
											aq.AmbientOverride = v == _T
											aB.stepLighting()
										end,
									})
								end
								if ax.canAddControl("AmbientColor") then
									aI:AddColorPicker("AmbientColor", {
										Text = "Ambient Color",
										Default = _cr(200, 200, 200),
										Callback = function(c)
											aq.AmbientColor = c
											aB.stepLighting()
										end,
									})
								end
							end
							do
								local aI = aH:AddGroupbox("Performance, Stats & Privacy", "cpu")
								aF.Labels.Perf = aI:AddLabel(aB.getPerformanceSummary())
								if ax.canAddControl("LowGFX") then
									aI:AddToggle("LowGFX", {
										Text = "Low GFX / Potato Mode",
										Description = "Disables particles, trails, beams, and part shadows",
										Default = _F,
										Callback = function(v)
											aq.LowGFX = v == _T
											aB.setLowGFX(aq.LowGFX)
										end,
									})
								end
								if ax.canAddControl("Disable3DRendering") then
									aI:AddToggle("Disable3DRendering", {
										Text = "Disable 3D Rendering (AFK)",
										Default = _F,
										Callback = function(v)
											aq.Disable3DRendering = v == _T
											aB.set3DRendering(aq.Disable3DRendering)
										end,
									})
								end
								if ax.canAddControl("UnlockFPS") then
									aI:AddToggle("UnlockFPS", {
										Text = "Apply FPS Cap",
										Default = _F,
										Callback = function(v)
											aq.UnlockFPS = v == _T
											if v then
												aB.applyFpsCap(aq.FPSTarget or 240)
											else
												aB.applyFpsCap(60)
											end
										end,
									})
								end
								if ax.canAddControl("FPSTarget") then
									aI:AddSlider("FPSTarget", {
										Text = "Target FPS",
										Default = 240,
										Min = 30,
										Max = 360,
										Decimals = 0,
										Callback = function(v)
											aq.FPSTarget = _tn(v) or 240
											if ax.readFlag("UnlockFPS", _F) then
												aB.applyFpsCap(aq.FPSTarget)
											end
										end,
									})
								end
								if ax.canAddControl("StreamerMode") then
									aI:AddToggle("StreamerMode", {
										Text = "Streamer Mode (Mask Names)",
										Description = "Replaces player names in ESP and HUD with 'me' / 'a player'",
										Default = _F,
										Callback = function(v)
											aq.StreamerMode = v == _T
											aB.stepStreamerMode()
										end,
									})
								end
							end
							do
								local aI = aH:AddGroupbox("Alerts, Protections & Webhooks", "bell")
								aF.Labels.Status = aI:AddLabel(aC.getTrialsAndGateStatus())
								if ax.canAddControl("ShadowGateAlerts") then
									aI:AddToggle("ShadowGateAlerts", {
										Text = "Shadow Gate Refill / Empty Alerts",
										Default = _F,
										Callback = function(v)
											aq.ShadowGateAlerts = v == _T
										end,
									})
								end
								if ax.canAddControl("BossVulnerableAlert") then
									aI:AddToggle("BossVulnerableAlert", {
										Text = "Boss Vulnerable Alert",
										Default = _F,
										Callback = function(v)
											aq.BossVulnerableAlert = v == _T
										end,
									})
								end
								if ax.canAddControl("AntiKick") then
									aI:AddToggle("AntiKick", {
										Text = "Anti Kick",
										Default = _F,
										Callback = function(v)
											aq.AntiKick = v == _T
											if v then
												aC.installAntiKick()
											end
										end,
									})
								end
								if ax.canAddControl("AutoRejoin") then
									aI:AddToggle("AutoRejoin", {
										Text = "Auto Rejoin on Disconnect",
										Default = _F,
										Callback = function(v)
											aq.AutoRejoin = v == _T
											if v then
												aC.bindAutoRejoinHooks()
											end
										end,
									})
								end
								if ax.canAddControl("SaveRejoinSpot") then
									aI:AddToggle("SaveRejoinSpot", {
										Text = "Save Position on Hop / Rejoin",
										Default = _F,
										Callback = function(v)
											aq.SaveRejoinSpot = v == _T
										end,
									})
								end
								aI:AddDivider()
								if ax.canAddControl("WebhookUrl") then
									aI:AddInput("WebhookUrl", {
										Text = "Discord Webhook URL",
										Default = aq.WebhookUrl or "",
										Placeholder = "https://discord.com/api/webhooks/...",
										Callback = function(v)
											aq.WebhookUrl = ax.trim(_ts(v or ""))
										end,
									})
								end
								if ax.canAddControl("WebhookEnabled") then
									aI:AddToggle("WebhookEnabled", {
										Text = "Enable Discord Webhooks",
										Default = _F,
										Callback = function(v)
											aq.WebhookEnabled = v == _T
										end,
									})
								end
								if ax.canAddControl("WebhookShadowGate") then
									aI:AddToggle("WebhookShadowGate", {
										Text = "Webhook Shadow Gate Alerts",
										Default = _F,
										Callback = function(v)
											aq.WebhookShadowGate = v == _T
										end,
									})
								end
								if ax.canAddControl("WebhookBossAlert") then
									aI:AddToggle("WebhookBossAlert", {
										Text = "Webhook Boss Vulnerable Alert",
										Default = _F,
										Callback = function(v)
											aq.WebhookBossAlert = v == _T
										end,
									})
								end
								if ax.canAddControl("WebhookLowHP") then
									aI:AddToggle("WebhookLowHP", {
										Text = "Webhook Low HP Alert",
										Default = _F,
										Callback = function(v)
											aq.WebhookLowHP = v == _T
										end,
									})
								end
								if ax.canAddControl("WebhookLowHPThreshold") then
									aI:AddSlider("WebhookLowHPThreshold", {
										Text = "Low HP Threshold %",
										Default = 25,
										Min = 5,
										Max = 75,
										Decimals = 0,
										Suffix = "%",
										Callback = function(v)
											aq.WebhookLowHPThreshold = _tn(v) or 25
										end,
									})
								end
								if ax.canAddButton("Test Webhook") then
									ax.markButtonAdded("Test Webhook", "Visuals")
									aI:AddButton({
										Text = "Test Webhook",
										Func = function()
											local ok, aJ = aE.send(
												"Webhook Connected",
												"Anime Zero alerts will show up here",
												0x38E57A,
												{
													{ name = "Status", value = aC.getTrialsAndGateStatus(), inline = _F },
													{ name = "Server", value = aD.getServerInfoSummary(), inline = _F },
												},
												_T
											)
											ax.notify("Webhook", ok and "Test webhook sent" or _ts(aJ), 3)
										end,
									})
								end
							end
							do
								local aI = aH:AddGroupbox("Server Browser & Hop Timer", "server")
								if ax.canAddControl("HopTo") then
									aI:AddDropdown("HopTo", {
										Text = "Hop To",
										Description = "Target mode used by Server Hop",
										Values = { "Random", "Smallest", "Fullest", "Lowest Ping" },
										Default = aq.HopTo or "Random",
										Callback = function(v)
											aq.HopTo = type(v) == "table" and (next(v) or "Random")
												or _ts(v or "Random")
										end,
									})
								end
								if ax.canAddControl("MinPlayers") then
									aI:AddSlider("MinPlayers", {
										Text = "Min Players Filter",
										Default = 1,
										Min = 1,
										Max = 40,
										Decimals = 0,
										Callback = function(v)
											aq.MinPlayers = _tn(v) or 1
										end,
									})
								end
								if ax.canAddControl("ServerPick") then
									aI:AddDropdown("ServerPick", {
										Text = "Servers",
										Description = "Other public servers of this game",
										Values = { "Press Refresh" },
										Default = "Press Refresh",
										Callback = function(v)
											aq.ServerPick = type(v) == "table" and (next(v) or "") or _ts(v or "")
										end,
									})
								end
								if ax.canAddButton("Refresh Servers") then
									ax.markButtonAdded("Refresh Servers", "Visuals")
									aI:AddButton({
										Text = "Refresh Servers",
										Func = function()
											local aJ = aD.fetchPublicServers("Asc", 2)
											if
												an
												and an.Options
												and an.Options.ServerPick
												and type(an.Options.ServerPick.SetValues) == "function"
											then
												an.Options.ServerPick:SetValues(
													#aJ > 0 and aJ or { "-- No Servers Found --" }
												)
											end
											ax.notify("Server Browser", "Loaded " .. _ts(#aJ) .. " servers", 2.5)
										end,
									})
								end
								if ax.canAddButton("Join Server") then
									ax.markButtonAdded("Join Server", "Visuals")
									aI:AddButton({
										Text = "Join Server",
										Func = function()
											local aJ = aF.Caches.ServerRaw[_ts(aq.ServerPick or "")]
											if aJ and aJ.id then
												aD.teleportToInstance(game.PlaceId, aJ.id)
											else
												ax.notify("Server Browser", "Pick a server first", 2.5)
											end
										end,
									})
								end
								if ax.canAddButton("Smart Server Hop") then
									ax.markButtonAdded("Smart Server Hop", "Visuals")
									aI:AddButton({
										Text = "Smart Server Hop",
										Description = "Hops using the selected Hop To mode",
										Func = function()
											aD.hopServer(aq.HopTo)
										end,
									})
								end
								if ax.canAddControl("ServerLink") then
									aI:AddInput("ServerLink", {
										Text = "Join By Link or JobId",
										Default = "",
										Placeholder = "server link or job id",
										Callback = function(v)
											aq.ServerLink = _ts(v or "")
										end,
									})
								end
								if ax.canAddButton("Join Link") then
									ax.markButtonAdded("Join Link", "Visuals")
									aI:AddButton({
										Text = "Join Link",
										Func = function()
											aD.joinServerFromText(aq.ServerLink)
										end,
									})
								end
								if ax.canAddButton("Copy Server Link") then
									ax.markButtonAdded("Copy Server Link", "Visuals")
									aI:AddButton({
										Text = "Copy Server Link",
										Func = function()
											aD.copyServerLink()
										end,
									})
								end
								if ax.canAddButton("Copy Job ID") then
									ax.markButtonAdded("Copy Job ID", "Visuals")
									aI:AddButton({
										Text = "Copy Job ID",
										Func = function()
											aD.copyJobId()
										end,
									})
								end
								if ax.canAddButton("Show Server Info") then
									ax.markButtonAdded("Show Server Info", "Visuals")
									aI:AddButton({
										Text = "Show Server Info",
										Func = function()
											ax.notify("Server Info", aD.getServerInfoSummary(), 4)
										end,
									})
								end
								local aJ = aF.Caches.RecentServers or { "None yet" }
								if ax.canAddControl("AZRecentServers") then
									aI:AddDropdown("AZRecentServers", {
										Text = "Recent Servers",
										Values = #aJ > 0 and aJ or { "None yet" },
										Default = aJ[1] or "None yet",
										Callback = function(v)
											aq.AZRecentServers = type(v) == "table" and (next(v) or "") or _ts(v or "")
										end,
									})
								end
								if ax.canAddButton("Join Recent Server") then
									ax.markButtonAdded("Join Recent Server", "Visuals")
									aI:AddButton({
										Text = "Join Recent Server",
										Func = function()
											local aK = aF.Caches.RecentLookup[_ts(aq.AZRecentServers or "")]
											if aK and aK.job then
												aD.teleportToInstance(aK.place or game.PlaceId, aK.job)
											else
												ax.notify("Recent Servers", "Select a recent server first", 2.5)
											end
										end,
									})
								end
								aI:AddDivider()
								if ax.canAddControl("HopTimerMinutes") then
									aI:AddSlider("HopTimerMinutes", {
										Text = "Hop Timer Minutes",
										Default = 30,
										Min = 1,
										Max = 180,
										Decimals = 0,
										Suffix = "m",
										Callback = function(v)
											aq.HopTimerMinutes = _tn(v) or 30
											if aF.HopTimer.Running then
												aF.HopTimer.Deadline = ax.getNow() + (aq.HopTimerMinutes * 60)
											end
										end,
									})
								end
								aF.Labels.HopTimer = aI:AddLabel("Timer is off")
								if ax.canAddControl("HopTimer") then
									aI:AddToggle("HopTimer", {
										Text = "Server Hop Timer",
										Default = _F,
										Callback = function(v)
											aq.HopTimer = v == _T
											aF.HopTimer.Running = _F
											aD.stepHopTimer()
										end,
									})
								end
							end
						end
					end
					do
						local aG = ax.Services.Players
						local aH = ax.Services.UserInputService
						if aH then
							ax.trackConn(
								"M03_JumpRequest",
								aH.JumpRequest:Connect(function()
									ay.handleInfiniteJump()
								end)
							)
							ax.trackConn(
								"M03_ClickTPInput",
								aH.InputBegan:Connect(function(aI, gp)
									ay.handleClickTeleport(aI, gp)
								end)
							)
						end
						if aG then
							for _, aI in _ip(aG:GetPlayers()) do
								aC.bindChatListener(aI)
							end
							ax.trackConn(
								"M03PlayerAdded",
								aG.PlayerAdded:Connect(function(aI)
									aC.bindChatListener(aI)
									if
										an
										and an.Options
										and an.Options.SelectedPlayer
										and type(an.Options.SelectedPlayer.SetValues) == "function"
									then
										_pc(
											an.Options.SelectedPlayer.SetValues,
											an.Options.SelectedPlayer,
											az.getPlayerNames()
										)
									end
								end)
							)
							ax.trackConn(
								"M03PlayerRemoving",
								aG.PlayerRemoving:Connect(function(aI)
									aF.Caches.ChatHooked[aI] = nil
									if aF.SpectatingPlayer == aI then
										az.setSpectate(_F)
										ax.setFlag("SpectatePlayer", _F)
									end
									if
										an
										and an.Options
										and an.Options.SelectedPlayer
										and type(an.Options.SelectedPlayer.SetValues) == "function"
									then
										_pc(
											an.Options.SelectedPlayer.SetValues,
											an.Options.SelectedPlayer,
											az.getPlayerNames()
										)
									end
									local aJ = _ts(aI.UserId)
									if aF.Drawings.Players[aJ] then
										aA.destroyDrawingRecord(aF.Drawings.Players[aJ])
										aF.Drawings.Players[aJ] = nil
									end
									if aF.EspBuckets.Players[aJ] then
										aA.destroyBucketRecord(aF.EspBuckets.Players[aJ])
										aF.EspBuckets.Players[aJ] = nil
									end
								end)
							)
						end
						if ax.readFlag("AutoRejoin", _F) then
							aC.bindAutoRejoinHooks()
						end
						az.restoreRejoinSpotIfRecent()
						ax.registerStepHook("M03_Step", function(dt)
							if ax.isUnloaded() then
								return
							end
							local aI = ax.getNow()
							aF.FpsAccumulator = aF.FpsAccumulator + (_tn(dt) or 0.016)
							aF.FpsFrames = aF.FpsFrames + 1
							if aF.FpsAccumulator >= 0.5 then
								aF.CurrentFps = aF.FpsFrames / aF.FpsAccumulator
								aF.FpsAccumulator = 0
								aF.FpsFrames = 0
							end
							ay.step(dt)
							az.stepAttach(dt)
							if aI - aF.StepTimes.Lighting >= 0.3 then
								aF.StepTimes.Lighting = aI
								aB.stepLighting()
							end
							if aI - aF.StepTimes.Alerts >= 1.0 then
								aF.StepTimes.Alerts = aI
								aC.stepGameAlerts()
								if aF.Labels.Status and type(aF.Labels.Status.SetText) == "function" then
									_pc(aF.Labels.Status.SetText, aF.Labels.Status, aC.getTrialsAndGateStatus())
								end
							end
							if aI - aF.StepTimes.Perf >= 1.0 then
								aF.StepTimes.Perf = aI
								if aF.Labels.Perf and type(aF.Labels.Perf.SetText) == "function" then
									_pc(aF.Labels.Perf.SetText, aF.Labels.Perf, aB.getPerformanceSummary())
								end
							end
							if aI - aF.StepTimes.Streamer >= 0.75 then
								aF.StepTimes.Streamer = aI
								if ax.readFlag("StreamerMode", _F) then
									aB.stepStreamerMode()
								end
							end
							if aI - aF.StepTimes.HopTimer >= 1.0 then
								aF.StepTimes.HopTimer = aI
								aD.stepHopTimer()
							end
						end)
						ax.registerRenderHook("M03_Render", function(dt)
							if ax.isUnloaded() then
								return
							end
							ay.renderStep(dt)
							aB.stepCamera(dt)
							aA.stepRender(dt)
						end)
						ax.registerUnloadHook(function()
							aF.Unloaded = _T
							for aI in _pr(aF.Conns) do
								ax.clearConn(aI)
							end
							ay.stopFly()
							ay.restoreNoclip()
							ay.restorePrompts()
							ay.destroyAirWalk()
							ay.resetSpeed()
							ay.setInvisible(_F)
							az.cancelTween()
							az.setSpectate(_F)
							aA.clearAll()
							aB.restoreAllVisuals()
							for aI in _pr(as) do
								if type(am.clearEspEntry) == "function" then
									_pc(am.clearEspEntry, aI)
								end
							end
						end)
						av.StopFly = ay.stopFly
						av.ResetSpeed = ay.resetSpeed
						av.ApplyAvatarScale = ay.applyAvatarScale
						av.SetInvisible = ay.setInvisible
						av.SetBigHead = ay.setBigHead
						av.LaunchFling = ay.launchFling
						av.CancelTween = az.cancelTween
						av.TeleportToCFrame = az.teleportToCFrame
						av.TweenToCFrame = az.tweenToCFrame
						av.TeleportToPlayer = az.teleportToPlayer
						av.TeleportToLever = az.teleportToLever
						av.TeleportToExit = az.teleportToExit
						av.TeleportToQueueRoom = az.teleportToQueueRoom
						av.TeleportToNearestEnemy = az.teleportToNearestEnemy
						av.SetSpectate = az.setSpectate
						av.CopyPosition = az.copyCurrentPosition
						av.CollectLandmarks = az.collectAnimeZeroLandmarks
						aw.AddCustomESP = aA.addCustomTarget
						aw.RemoveCustomESP = aA.removeCustomTarget
						aw.ClearAllESP = aA.clearAll
						aw.CalculateBox = aA.calculateBox
						aw.RestoreVisuals = aB.restoreAllVisuals
						aw.SetLowGFX = aB.setLowGFX
						aw.Set3DRendering = aB.set3DRendering
						aw.GetPerformanceSummary = aB.getPerformanceSummary
						aw.GetTrialsAndGateStatus = aC.getTrialsAndGateStatus
						aw.SendWebhook = aE.send
						aw.InstallAntiKick = aC.installAntiKick
						aw.FetchPublicServers = aD.fetchPublicServers
						aw.HopServer = aD.hopServer
						aw.JoinServerFromText = aD.joinServerFromText
						aw.CopyJobId = aD.copyJobId
						aw.CopyServerLink = aD.copyServerLink
						aw.GetServerInfo = aD.getServerInfoSummary
						local aI = ap.EspTab
						if
							aI
							and an
							and an.Options
							and an.Options.AZWelcomeExt == nil
							and (not an.Toggles or an.Toggles.AZWelcomeExt == nil)
							and type(aI.AddGroupbox) == "function"
						then
							local aJ = aI:AddGroupbox("Welcome", "info")
							if aJ and type(aJ.AddLabel) == "function" then
								aJ:AddLabel("AZWelcomeExt", { Text = "Tip: Enable Auto Farm in Dungeon or Raid tabs." })
								aJ:AddInput("AZSuggestionsExt", { Text = "Suggestions", Default = "" })
								aJ:AddInput("AZWriteSuggestExt", { Text = "Write a Suggestion", Default = "" })
								aJ:AddButton({
									Text = "Bug Reports",
									Func = function()
										if an.Notify then
											an:Notify("Feedback", "Bug report queued locally.", 2.5)
										end
									end,
								})
								aJ:AddButton({
									Text = "Copy Discord",
									Func = function()
										local fn = ax.exec and ax.exec("setclipboard") or _rg(_G, "setclipboard")
										if type(fn) == "function" then
											_pc(fn, "github.com/everylunchroo/katalyst-archive")
										end
									end,
								})
							end
						end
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
