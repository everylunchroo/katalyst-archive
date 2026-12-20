return function()
	return function(CTX)
		local fireproximityprompt = (_tf(fireproximityprompt) == "function" and fireproximityprompt)
			or (_tf(fire_proximity_prompt) == "function" and fire_proximity_prompt)
			or function(aa, ab, ac)
				if _tf(aa) == "Instance" and aa:IsA("ProximityPrompt") then
					_tks(function()
						local ad = aa.HoldDuration
						if ac ~= _F then
							_pc(function()
								aa.HoldDuration = 0
							end)
						end
						_pc(function()
							aa:InputHoldBegin()
						end)
						_tkw(ac ~= _F and 0.05 or _mx(0.05, ad))
						_pc(function()
							aa:InputHoldEnd()
						end)
						if ac ~= _F then
							_pc(function()
								aa.HoldDuration = ad
							end)
						end
					end)
				end
			end
		local aa = fireproximityprompt
		local firetouchinterest = (_tf(firetouchinterest) == "function" and firetouchinterest)
			or function(ab, ac, ad)
				if
					ad == 0
					and _tf(ab) == "Instance"
					and _tf(ac) == "Instance"
					and ab:IsA("BasePart")
					and ac:IsA("BasePart")
				then
					_pc(function()
						local ae = ac.CFrame
						local af = ac.CanCollide
						ac.CanCollide = _F
						ac.CFrame = ab.CFrame
						_tkd(0.05, function()
							_pc(function()
								ac.CFrame = ae
								ac.CanCollide = af
							end)
						end)
					end)
				end
			end
		local fireclickdetector = (_tf(fireclickdetector) == "function" and fireclickdetector) or function() end
		local v = {}
		if _G.GG_Cleanup then
			_pc(_G.GG_Cleanup)
		end
		local j = game:GetService("Players")
		local e = game:GetService("TweenService")
		local Q = game:GetService("UserInputService")
		local F = game:GetService("RunService")
		local N = game:GetService("HttpService")
		local S = j.LocalPlayer
		while not S do
			_tkw(0.5)
			S = j.LocalPlayer
		end
		local E = _T
		local b = {}
		local P = os.clock()
		local function c(j)
			_tin(b, j)
			return j
		end
		local function M()
			local j = (syn and syn.identify_executor) or identify_executor or identifyexecutor
			if j then
				local e, Q = _pc(j)
				if e and (Q and Q ~= "") then
					return _ts(Q)
				end
			end
			if syn and syn.request then
				return "Synapse X"
			end
			if Krnl then
				return "Krnl"
			end
			if fluxus then
				return "Fluxus"
			end
			if electron then
				return "Electron"
			end
			if script_ware then
				return "Script-Ware"
			end
			if solara then
				return "Solara"
			end
			return "Unknown"
		end
		local R = ""
		local W = ""
		local function K()
			return (syn and syn.request)
				or (http and http.request)
				or http_request
				or (fluxus and fluxus.request)
				or request
		end
		local function T(j, e, Q)
			if not j or j == "" then
				return nil
			end
			local F = K()
			if not F then
				return nil
			end
			local N, S = _pc(F, { Url = j, Method = e, Headers = { ["Content-Type"] = "application/json" }, Body = Q })
			return N and S or nil
		end
		local function a()
			local j = {
				title = "🌱 Grow a Garden Helper — Executed!",
				color = 5767050,
				fields = {
					{ name = "Username", value = _sf("%s (@%s)", S.DisplayName, S.Name), inline = _T },
					{ name = "User ID", value = _ts(S.UserId), inline = _T },
					{ name = "Executor", value = M(), inline = _T },
					{ name = "Time", value = os.date("%Y-%m-%d %H:%M:%S"), inline = _F },
				},
				footer = { text = "6locc Scripts • Grow a Garden Helper v1.2.0" },
				timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"),
			}
			T(R, "POST", N:JSONEncode({ embeds = { j } }))
		end
		local function Y(j)
			local e = "https://www.roblox.com/headshot-thumbnail/image?userId="
				.. (_ts(S.UserId) .. "&width=150&height=150&format=png")
			_pc(function()
				local j = K()
				if j then
					local Q = j({
						Url = "https://thumbnails.roproxy.com/v1/users/avatar-headshot?userIds="
							.. (_ts(S.UserId) .. "&size=150x150&format=Png&isCircular=false"),
						Method = "GET",
					})
					if Q and Q.Body then
						local j = N:JSONDecode(Q.Body)
						if j and (j.data and j.data[1]) then
							e = j.data[1].imageUrl
						end
					end
				end
			end)
			local Q = {
				author = {
					name = _sf("%s (@%s)", S.DisplayName, S.Name),
					icon_url = e,
					url = "https://www.roblox.com/users/" .. (_ts(S.UserId) .. "/profile"),
				},
				title = "💡 New Suggestion",
				description = j,
				color = 9066495,
				thumbnail = { url = e },
				fields = { { name = "Executor", value = "`" .. (M() .. "`"), inline = _F } },
				footer = { text = "6locc Scripts • Grow a Garden 2" },
				timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"),
			}
			T(W, "POST", N:JSONEncode({ embeds = { Q } }))
		end
		_tks(function()
			_tkw(2)
			_pc(a)
		end)
		local i = nil
		local k = _F
		local function p(j)
			if i then
				_pc(function()
					i:Disconnect()
				end)
				i = nil
			end
			k = j
			if j then
				_pc(function()
					i = S.Idled:Connect(function()
						local j = game:GetService("VirtualUser")
						j:CaptureController()
						j:ClickButton2(_v2(0, 0))
					end)
				end)
				_tks(function()
					while k and E do
						_pc(function()
							local j = S.Character
							local e = j and j:FindFirstChildOfClass("Humanoid")
							if e and e.Health > 0 then
								if e.Sit then
									e.Sit = _F
								end
								e.Jump = _T
								e:ChangeState(Enum.HumanoidStateType.Jumping)
							end
						end)
						_tkw(15)
					end
				end)
			end
		end
		local I = {
			"Carrot",
			"Strawberry",
			"Blueberry",
			"Tulip",
			"Tomato",
			"Apple",
			"Bamboo",
			"Corn",
			"Cactus",
			"Pineapple",
			"Mushroom",
			"Green Bean",
			"Banana",
			"Grape",
			"Coconut",
			"Mango",
			"Dragon Fruit",
			"Acorn",
			"Cherry",
			"Sunflower",
			"Venus Fly Trap",
			"Pomegranate",
			"Poison Apple",
			"Moon Bloom",
			"Dragon's Breath",
		}
		local O = {}
		local function Z()
			O = {}
			for j, e in _ip(I) do
				O[e:lower()] = e
			end
		end
		Z()
		local function V()
			Z()
			if v.AutobuySeeds then
				_pc(function()
					v.AutobuySeeds.refreshOptions(I)
				end)
			end
			if v.HarvestFruits then
				_pc(function()
					v.HarvestFruits.refreshOptions(I)
				end)
			end
			if v.HarvestFruitsFM then
				_pc(function()
					v.HarvestFruitsFM.refreshOptions(I)
				end)
			end
			if v.AutoStealFruits then
				_pc(function()
					v.AutoStealFruits.refreshOptions(I)
				end)
			end
			if v.AutoPlantSeeds then
				_pc(function()
					v.AutoPlantSeeds.refreshOptions(I)
				end)
			end
		end
		local D = {}
		_pc(function()
			local j = (game:GetService("ReplicatedStorage")):FindFirstChild("Assets")
			local e = j and j:FindFirstChild("Pets")
			if e then
				for j, e in _ip(e:GetChildren()) do
					_tin(D, e.Name)
				end
				table.sort(D)
			end
		end)
		local h = { "None" }
		_pc(function()
			local j = S:WaitForChild("PlayerScripts", 5)
			local e = j and j:FindFirstChild("Controllers")
			local Q = e and e:FindFirstChild("MutationController")
			if Q then
				for j, e in _ip(Q:GetChildren()) do
					_tin(h, e.Name)
				end
				table.sort(h, function(j, e)
					if j == "None" then
						return _T
					end
					if e == "None" then
						return _F
					end
					return j:lower() < e:lower()
				end)
			end
		end)
		local y = buffer.fromstring("\179\0\29")
		local o = "z"
		local A = "{"
		local q = 10
		local X = {
			AntiAfk = _F,
			AntiWheelbarrow = _F,
			AutoSell = _F,
			AutoTpCollectFruits = _F,
			HarvestAll = _F,
			HarvestByFruitEnabled = _F,
			HarvestFruits = {},
			HarvestByFruitAndMutation = _F,
			HarvestFruitMutations = {},
			HarvestByMutationEnabled = _F,
			HarvestMutations = {},
			AutobuySeedEnabled = _F,
			AutobuySeeds = {},
			AutobuyGearEnabled = _F,
			AutobuyGears = {},
			AutobuyPetEnabled = _F,
			AutobuyPets = {},
			WalkSpeedEnabled = _F,
			WalkSpeedValue = 16,
			JumpPowerEnabled = _F,
			JumpPowerValue = 50,
			InfiniteJumpEnabled = _F,
			AntiKnockback = _F,
			AntiRagdoll = _F,
			AntiSteal = _F,
			AutoSteal = _F,
			AutoStealFruits = {},
			AutoCollectGoldSeeds = _F,
			CollectOnlyIfGardenSafe = _F,
			AutoEquipShovel = _F,
			AutoPlantEnabled = _F,
			AutoPlantSeeds = {},
		}
		local function l(j)
			local e = {}
			for j, Q in _pr(j) do
				if type(Q) == "table" then
					e[j] = l(Q)
				elseif type(Q) == "boolean" or type(Q) == "number" or type(Q) == "string" then
					e[j] = Q
				end
			end
			return e
		end
		local function m(j, e)
			for e, Q in _pr(e) do
				if type(Q) == "table" then
					if type(j[e]) ~= "table" then
						j[e] = {}
					end
					m(j[e], Q)
				else
					j[e] = Q
				end
			end
		end
		local function G(j)
			for e in _pr(j) do
				j[e] = nil
			end
		end
		local d = l(X)
		local r = { activeProfile = "Default", profiles = {} }
		local f = "GG_Helper_Configs.json"
		local function B()
			_pc(function()
				local j = writefile or make_writefile or (syn and syn.writefile)
				if not j then
					return
				end
				local e = { activeProfile = r.activeProfile, profiles = {} }
				for j, Q in _pr(r.profiles) do
					e.profiles[j] = l(Q)
				end
				j(f, N:JSONEncode(e))
			end)
		end
		local function x()
			if r.activeProfile == "Default" then
				return
			end
			if r.profiles[r.activeProfile] == nil then
				r.profiles[r.activeProfile] = {}
			end
			r.profiles[r.activeProfile] = l(X)
			B()
		end
		v = v or {}
		local s
		local w
		local function t(j)
			local e = r.profiles[j]
			if not e then
				return
			end
			r.activeProfile = j
			G(X.AutobuySeeds)
			G(X.AutobuyGears)
			G(X.HarvestFruits)
			m(X, e)
			B()
			if s then
				_pc(s)
			end
		end
		local function z()
			r.profiles.Default = l(X)
			local j = readfile or (syn and syn.readfile)
			local e = isfile or (syn and syn.isfile)
			if j and (e and e(f)) then
				_pc(function()
					local e = j(f)
					if e and e ~= "" then
						local j = N:JSONDecode(e)
						if j and j.profiles then
							for j, e in _pr(j.profiles) do
								local Q = {}
								m(Q, l(X))
								m(Q, e)
								r.profiles[j] = Q
							end
						end
					end
				end)
			end
			r.activeProfile = "Default"
			G(X.AutobuySeeds)
			G(X.AutobuyGears)
			G(X.HarvestFruits)
			m(X, d)
		end
		z()
		local g = _F
		do
			local j = (syn and syn.identify_executor) or identify_executor or identifyexecutor
			local e = "Unknown"
			if j then
				local Q, F = _pc(j)
				if Q and (F and F ~= "") then
					e = _ts(F)
				end
			end
			e = e:lower()
			local F = e:find("delta") or e:find("codex") or e:find("arceus") or e:find("vega") or e:find("evon")
			local N = workspace.CurrentCamera
			local S = _F
			if N then
				local j = N.ViewportSize
				if j.Y < 600 or j.X < 600 then
					S = _T
				end
			end
			g = Q.TouchEnabled or F or S
		end
		local n = {
			Bg = _cr(10, 11, 18),
			Sidebar = _cr(16, 17, 28),
			Card = _cr(22, 24, 38),
			Elevated = _cr(28, 30, 48),
			HoverCard = _cr(36, 38, 60),
			Accent = _cr(138, 87, 255),
			AccentCyan = _cr(0, 210, 255),
			AccentGreen = _cr(0, 240, 140),
			Stroke = _cr(45, 40, 75),
			Text = _cr(240, 242, 255),
			TextSub = _cr(165, 170, 195),
			Muted = _cr(100, 105, 130),
			Danger = _cr(255, 70, 100),
			Success = _cr(0, 240, 140),
			Warning = _cr(255, 180, 50),
			Radius = 14,
			CardRadius = 8,
			MainW = g and 460 or 540,
			MainH = g and 300 or 360,
			TitleH = 38,
		}
		local function H()
			local j = (syn and syn.identify_executor) or identify_executor or identifyexecutor
			if j then
				local e, Q = _pc(j)
				if e and (Q and Q ~= "") then
					return _ts(Q)
				end
			end
			if syn and syn.request then
				return "Synapse X"
			end
			if Krnl then
				return "Krnl"
			end
			if fluxus then
				return "Fluxus"
			end
			if electron then
				return "Electron"
			end
			if script_ware then
				return "Script-Ware"
			end
			if solara then
				return "Solara"
			end
			return "Unknown"
		end
		local u
		local C = S:WaitForChild("PlayerGui", 15) or S:FindFirstChildOfClass("PlayerGui")
		do
			local j, e = _pc(function()
				return game:GetService("CoreGui")
			end)
			u = (j and e) or C
		end
		local J = _iw("ScreenGui")
		J.Enabled = _F
		J.Name = "KatalystGGGui"
		J.ResetOnSpawn = _F
		J.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		_pc(function()
			J.Parent = nil
		end)
		if not J.Parent then
			J.Parent = nil
		end
		local L = {}
		local U = _F
		local function jl(j, Q, F)
			_tin(L, { title = j, message = Q, notifType = F or "info" })
			if U then
				return
			end
			_tks(function()
				U = _T
				while #L > 0 do
					local j = _trm(L, 1)
					local Q = { info = n.AccentCyan, success = n.AccentGreen, warning = n.Warning, error = n.Danger }
					local F = Q[j.notifType] or n.AccentCyan
					local N = ({ info = "ℹ", success = "✓", warning = "⚠", error = "✕" })[j.notifType] or "ℹ"
					local S = _iw("Frame")
					S.Size = _un(0, 260, 0, 58)
					S.Position = _un(1, 10, 0, 20)
					S.BackgroundColor3 = n.Card
					S.BorderSizePixel = 0
					S.ZIndex = 100
					S.Parent = J;
					(_iw("UICorner", S)).CornerRadius = UDim.new(0, n.CardRadius)
					local E = _iw("UIStroke", S)
					E.Color = F
					E.Thickness = 1
					E.Transparency = 0.3
					local b = _iw("Frame")
					b.Size = _un(0, 3, 1, -12)
					b.Position = _un(0, 6, 0, 6)
					b.BackgroundColor3 = F
					b.BorderSizePixel = 0
					b.Parent = S;
					(_iw("UICorner", b)).CornerRadius = UDim.new(1, 0)
					local P = _iw("TextLabel")
					P.Size = _un(0, 20, 0, 20)
					P.Position = _un(0, 14, 0, 6)
					P.BackgroundTransparency = 1
					P.Text = N
					P.TextColor3 = F
					P.Font = Enum.Font.GothamBold
					P.TextSize = 15
					P.Parent = S
					local c = _iw("TextLabel")
					c.Size = _un(1, -44, 0, 16)
					c.Position = _un(0, 38, 0, 6)
					c.BackgroundTransparency = 1
					c.Text = j.title
					c.TextColor3 = n.Text
					c.Font = Enum.Font.GothamBold
					c.TextSize = 13
					c.TextXAlignment = Enum.TextXAlignment.Left
					c.Parent = S
					local M = _iw("TextLabel")
					M.Size = _un(1, -44, 0, 24)
					M.Position = _un(0, 38, 0, 22)
					M.BackgroundTransparency = 1
					M.Text = j.message
					M.TextColor3 = n.TextSub
					M.Font = Enum.Font.Gotham
					M.TextSize = 12
					M.TextXAlignment = Enum.TextXAlignment.Left
					M.TextWrapped = _T
					M.Parent = S;
					(e:Create(
						S,
						_tw(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
						{ Position = _un(1, -270, 0, 20) }
					)):Play()
					_tkw(3);
					(e:Create(
						S,
						_tw(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
						{ Position = _un(1, 10, 0, 20) }
					)):Play()
					_tkw(0.35)
					_pc(function()
						S:Destroy()
					end)
					_tkw(0.15)
				end
				U = _F
			end)
		end
		local elBusy
		local function el(j, Q, F, N)
			if elBusy then
				return
			end
			elBusy = _T
			_pc(F)
			elBusy = _F
			do
				return
			end
			local S = _iw("Frame")
			S.Size = _un(2, 0, 2, 0)
			S.Position = _un(-0.5, 0, -0.5, 0)
			S.BackgroundColor3 = _cr(0, 0, 0)
			S.BackgroundTransparency = 1
			S.BorderSizePixel = 0
			S.ZIndex = 9
			S.Parent = J;
			(e:Create(S, _tw(0.25), { BackgroundTransparency = 0.5 })):Play()
			local E
			_pc(function()
				E = _iw("BlurEffect")
				E.Size = 0
				E.Parent = game:GetService("Lighting");
				(e:Create(E, _tw(0.25), { Size = 12 })):Play()
			end)
			local b = _iw("Frame")
			b.AnchorPoint = _v2(0.5, 0.5)
			b.Size = _un(0, 0, 0, 0)
			b.Position = _un(0.5, 0, 0.5, 0)
			b.BackgroundColor3 = n.Card
			b.BorderSizePixel = 0
			b.ZIndex = 10
			b.ClipsDescendants = _T
			b.Parent = J
			local P = _iw("UICorner", b)
			P.CornerRadius = UDim.new(0, n.Radius)
			local c = _iw("UIStroke", b)
			c.Color = n.Danger
			c.Thickness = 1.5
			c.Transparency = 0.2
			local M = _iw("UISizeConstraint", b)
			M.MaxSize = _v2(360, 9999)
			M.MinSize = _v2(280, 0)
			local R = _iw("Frame")
			R.Size = _un(1, 0, 0, 3)
			R.BackgroundColor3 = n.Danger
			R.BorderSizePixel = 0
			R.ZIndex = 11
			R.Parent = b
			local W = _iw("TextLabel")
			W.Size = _un(0, 32, 0, 32)
			W.Position = _un(0, 14, 0, 14)
			W.BackgroundTransparency = 1
			W.Text = "⚠️"
			W.TextSize = 22
			W.Font = Enum.Font.GothamBold
			W.ZIndex = 11
			W.Parent = b
			local K = _iw("TextLabel")
			K.Size = _un(1, -60, 0, 24)
			K.Position = _un(0, 50, 0, 16)
			K.BackgroundTransparency = 1
			K.Text = j
			K.TextColor3 = n.Danger
			K.Font = Enum.Font.GothamBold
			K.TextSize = 15
			K.TextXAlignment = Enum.TextXAlignment.Left
			K.ZIndex = 11
			K.Parent = b
			local T = _iw("Frame")
			T.Size = _un(1, -28, 0, 1)
			T.Position = _un(0, 14, 0, 48)
			T.BackgroundColor3 = n.Stroke
			T.BorderSizePixel = 0
			T.ZIndex = 11
			T.Parent = b
			local a = _iw("TextLabel")
			a.Size = _un(1, -28, 0, 65)
			a.Position = _un(0, 14, 0, 54)
			a.BackgroundTransparency = 1
			a.Text = Q
			a.TextColor3 = n.TextSub
			a.Font = Enum.Font.Gotham
			a.TextSize = 12.5
			a.TextWrapped = _T
			a.TextXAlignment = Enum.TextXAlignment.Left
			a.TextYAlignment = Enum.TextYAlignment.Top
			a.ZIndex = 11
			a.Parent = b
			local Y = _iw("TextButton")
			Y.Size = _un(0.48, -8, 0, 34)
			Y.Position = _un(0, 14, 1, -48)
			Y.BackgroundColor3 = n.Danger
			Y.Text = "✓  YES, HARVEST ALL"
			Y.TextColor3 = _cr(255, 255, 255)
			Y.Font = Enum.Font.GothamBold
			Y.TextSize = 12
			Y.AutoButtonColor = _F
			Y.ZIndex = 11
			Y.Parent = b;
			(_iw("UICorner", Y)).CornerRadius = UDim.new(0, 6)
			local i = _iw("TextButton")
			i.Size = _un(0.48, -8, 0, 34)
			i.Position = _un(0.52, -6, 1, -48)
			i.BackgroundColor3 = n.Elevated
			i.Text = "✕  CANCEL"
			i.TextColor3 = n.Text
			i.Font = Enum.Font.GothamBold
			i.TextSize = 12
			i.AutoButtonColor = _F
			i.ZIndex = 11
			i.Parent = b;
			(_iw("UICorner", i)).CornerRadius = UDim.new(0, 6)
			local k = _iw("UIStroke", i)
			k.Color = n.Stroke
			k.Thickness = 1
			Y.MouseEnter:Connect(function()
				(e:Create(Y, _tw(0.12), { BackgroundColor3 = _cr(230, 80, 80) })):Play()
			end)
			Y.MouseLeave:Connect(function()
				(e:Create(Y, _tw(0.12), { BackgroundColor3 = n.Danger })):Play()
			end)
			i.MouseEnter:Connect(function()
				(e:Create(i, _tw(0.12), { BackgroundColor3 = n.HoverCard })):Play()
			end)
			i.MouseLeave:Connect(function()
				(e:Create(i, _tw(0.12), { BackgroundColor3 = n.Elevated })):Play()
			end)
			local function p(j)
				(e:Create(b, _tw(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Size = _un(0, 0, 0, 0) })):Play();
				(e:Create(S, _tw(0.2), { BackgroundTransparency = 1 })):Play()
				if E then
					_pc(function()
						(e:Create(E, _tw(0.2), { Size = 0 })):Play()
					end)
				end
				_tkd(0.22, function()
					_pc(function()
						b:Destroy()
					end)
					_pc(function()
						S:Destroy()
					end)
					if E then
						_pc(function()
							E:Destroy()
						end)
					end
					if j then
						j()
					end
				end)
			end
			Y.MouseButton1Click:Connect(function()
				p(F)
			end)
			i.MouseButton1Click:Connect(function()
				p(N)
			end);
			(e:Create(b, _tw(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Size = _un(0.85, 0, 0, 175) })):Play()
		end
		local Ql = _iw("Frame")
		Ql.Size = _un(0, n.MainW, 0, n.MainH)
		Ql.Position = _un(0.5, -n.MainW / 2, 0.5, -n.MainH / 2)
		Ql.BackgroundColor3 = n.Bg
		Ql.BorderSizePixel = 0
		Ql.ClipsDescendants = _T
		Ql.Visible = not g
		Ql.Parent = J;
		(_iw("UICorner", Ql)).CornerRadius = UDim.new(0, n.Radius)
		local Fl = _iw("UIStroke", Ql)
		Fl.Color = n.Stroke
		Fl.Thickness = 1.2
		Fl.Transparency = 0.25
		local Nl = _iw("Frame")
		Nl.Size = _un(1, 0, 0, n.TitleH)
		Nl.BackgroundColor3 = n.Sidebar
		Nl.BorderSizePixel = 0
		Nl.Parent = Ql
		local Sl = _iw("Frame")
		Sl.Size = _un(1, 0, 0, 1)
		Sl.Position = _un(0, 0, 1, -1)
		Sl.BackgroundColor3 = n.Accent
		Sl.BorderSizePixel = 0
		Sl.Parent = Nl
		local El = _iw("UIGradient", Sl)
		El.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, _cr(138, 87, 255)),
			ColorSequenceKeypoint.new(0.5, _cr(0, 210, 255)),
			ColorSequenceKeypoint.new(1, _cr(138, 87, 255)),
		})
		local bl = _iw("TextLabel")
		bl.Size = _un(0, 300, 1, 0)
		bl.Position = _un(0, 12, 0, 0)
		bl.BackgroundTransparency = 1
		bl.Text = "6locc Scripts | Grow a Garden 2"
		bl.TextColor3 = n.Text
		bl.Font = Enum.Font.GothamBold
		bl.TextSize = 15
		bl.TextXAlignment = Enum.TextXAlignment.Left
		bl.Parent = Nl
		local Pl = _iw("TextButton")
		Pl.Size = _un(0, 22, 0, 22)
		Pl.Position = _un(1, -56, 0.5, -11)
		Pl.BackgroundColor3 = n.Elevated
		Pl.Text = "—"
		Pl.TextColor3 = n.TextSub
		Pl.Font = Enum.Font.GothamBold
		Pl.TextSize = 12
		Pl.AutoButtonColor = _F
		Pl.Parent = Nl;
		(_iw("UICorner", Pl)).CornerRadius = UDim.new(0, 5)
		local cl = _iw("TextButton")
		cl.Size = _un(0, 22, 0, 22)
		cl.Position = _un(1, -28, 0.5, -11)
		cl.BackgroundColor3 = _cr(55, 22, 28)
		cl.Text = "✕"
		cl.TextColor3 = n.Danger
		cl.Font = Enum.Font.GothamBold
		cl.TextSize = 12
		cl.AutoButtonColor = _F
		cl.Parent = Nl;
		(_iw("UICorner", cl)).CornerRadius = UDim.new(0, 5)
		local Ml = _iw("Frame")
		Ml.Size = _un(0, 150, 1, -n.TitleH)
		Ml.Position = _un(0, 0, 0, n.TitleH)
		Ml.BackgroundColor3 = n.Sidebar
		Ml.BorderSizePixel = 0
		Ml.Parent = Ql
		local Rl = _iw("Frame")
		Rl.Size = _un(0, 1, 1, 0)
		Rl.Position = _un(1, -1, 0, 0)
		Rl.BackgroundColor3 = n.Stroke
		Rl.BorderSizePixel = 0
		Rl.Parent = Ml
		local Wl = _iw("ScrollingFrame")
		Wl.Size = _un(1, 0, 1, -74)
		Wl.Position = _un(0, 0, 0, 8)
		Wl.BackgroundTransparency = 1
		Wl.BorderSizePixel = 0
		Wl.ScrollBarThickness = 1
		Wl.ScrollBarImageColor3 = n.Accent
		Wl.ScrollBarImageTransparency = 0.7
		Wl.Parent = Ml
		local Kl = _iw("UIListLayout")
		Kl.Padding = UDim.new(0, 4)
		Kl.SortOrder = Enum.SortOrder.LayoutOrder
		Kl.Parent = Wl
		local Tl = _iw("Frame")
		Tl.Size = _un(1, -16, 0, 48)
		Tl.Position = _un(0, 8, 1, -56)
		Tl.BackgroundColor3 = n.Card
		Tl.BorderSizePixel = 0
		Tl.Parent = Ml;
		(_iw("UICorner", Tl)).CornerRadius = UDim.new(0, n.CardRadius);
		(_iw("UIStroke", Tl)).Color = n.Stroke
		local al = _iw("ImageLabel")
		al.Size = _un(0, 32, 0, 32)
		al.Position = _un(0, 8, 0.5, -16)
		al.BackgroundTransparency = 1
		al.Parent = Tl
		local Yl = _iw("UICorner")
		Yl.CornerRadius = UDim.new(0.5, 0)
		Yl.Parent = al
		_tks(function()
			local e, Q = _pc(function()
				return j:GetUserThumbnailAsync(S.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
			end)
			if e and Q then
				al.Image = Q
			else
				al.Image = "rbxassetid://0"
			end
		end)
		local il = _iw("TextLabel")
		il.Size = _un(1, -50, 0, 14)
		il.Position = _un(0, 44, 0, 6)
		il.BackgroundTransparency = 1
		il.Text = S.DisplayName
		il.TextColor3 = n.Text
		il.Font = Enum.Font.GothamBold
		il.TextSize = 13
		il.TextXAlignment = Enum.TextXAlignment.Left
		il.Parent = Tl
		local kl = _iw("TextLabel")
		kl.Size = _un(1, -50, 0, 12)
		kl.Position = _un(0, 44, 0, 22)
		kl.BackgroundTransparency = 1
		kl.Text = "@" .. S.Name
		kl.TextColor3 = n.Muted
		kl.Font = Enum.Font.Gotham
		kl.TextSize = 10
		kl.TextXAlignment = Enum.TextXAlignment.Left
		kl.Parent = Tl
		local pl = _iw("Frame")
		pl.Size = _un(1, -162, 1, -n.TitleH - 1245495384 % 16388097)
		pl.Position = _un(0, 156, 0, n.TitleH + 6)
		pl.BackgroundTransparency = 1
		pl.Parent = Ql
		local Il = _iw("Folder")
		Il.Name = "Tabs"
		Il.Parent = pl
		local Ol = {}
		local Zl = {}
		local Vl = nil
		local function Dl(j)
			if Vl == j then
				return
			end
			for Q, F in _pr(Ol) do
				local N = F:FindFirstChild("Indicator")
				local S = F:FindFirstChild("Label")
				local E = F:FindFirstChild("Icon")
				if Q == j then
					(e:Create(F, _tw(0.2), { BackgroundTransparency = 0.85 })):Play()
					if N then
						(e:Create(N, _tw(0.2), { Size = _un(0, 3, 0.6, 0), BackgroundTransparency = 0 })):Play()
					end
					if S then
						(e:Create(S, _tw(0.2), { TextColor3 = n.Text })):Play()
					end
					if E then
						(e:Create(E, _tw(0.2), { TextColor3 = n.Accent })):Play()
					end
				else
					(e:Create(F, _tw(0.2), { BackgroundTransparency = 1 })):Play()
					if N then
						(e:Create(N, _tw(0.2), { Size = _un(0, 0, 0.6, 0), BackgroundTransparency = 1 })):Play()
					end
					if S then
						(e:Create(S, _tw(0.2), { TextColor3 = n.TextSub })):Play()
					end
					if E then
						(e:Create(E, _tw(0.2), { TextColor3 = n.TextSub })):Play()
					end
				end
			end
			for Q, F in _pr(Zl) do
				if Q == j then
					F.Visible = _T
					F.GroupTransparency = 1
					(e:Create(F, _tw(0.2), { GroupTransparency = 0 })):Play()
				else
					F.Visible = _F
				end
			end
			Vl = j
		end
		local function hl(j, Q, F)
			local N = _iw("TextButton")
			N.Name = j .. "TabBtn"
			N.Size = _un(1, -16, 0, 30)
			N.Position = _un(0, 8, 0, 0)
			N.BackgroundTransparency = 1
			N.BackgroundColor3 = n.Accent
			N.Text = ""
			N.AutoButtonColor = _F
			N.Parent = Wl;
			(_iw("UICorner", N)).CornerRadius = UDim.new(0, 6)
			local S = _iw("Frame")
			S.Name = "Indicator"
			S.Size = _un(0, 0, 0.6, 0)
			S.Position = _un(0, 4, 0.2, 0)
			S.BackgroundColor3 = n.Accent
			S.BorderSizePixel = 0
			S.BackgroundTransparency = 1
			S.Parent = N;
			(_iw("UICorner", S)).CornerRadius = UDim.new(1, 0)
			local E = _iw("TextLabel")
			E.Name = "Icon"
			E.Size = _un(0, 22, 1, 0)
			E.Position = _un(0, 10, 0, 0)
			E.BackgroundTransparency = 1
			E.Text = Q
			E.TextColor3 = n.TextSub
			E.Font = Enum.Font.GothamMedium
			E.TextSize = 15
			E.TextXAlignment = Enum.TextXAlignment.Center
			E.Parent = N
			local b = _iw("TextLabel")
			b.Name = "Label"
			b.Size = _un(1, -38, 1, 0)
			b.Position = _un(0, 34, 0, 0)
			b.BackgroundTransparency = 1
			b.Text = F
			b.TextColor3 = n.TextSub
			b.Font = Enum.Font.GothamMedium
			b.TextSize = 13
			b.TextXAlignment = Enum.TextXAlignment.Left
			b.Parent = N
			N.MouseEnter:Connect(function()
				if Vl ~= j then
					(e:Create(N, _tw(0.15), { BackgroundTransparency = 0.93 })):Play()
				end
			end)
			N.MouseLeave:Connect(function()
				if Vl ~= j then
					(e:Create(N, _tw(0.15), { BackgroundTransparency = 1 })):Play()
				end
			end)
			N.MouseButton1Click:Connect(function()
				Dl(j)
			end)
			Ol[j] = N
			local P = _iw("CanvasGroup")
			P.Name = j .. "TabContainer"
			P.Size = _un(1, 0, 1, 0)
			P.BackgroundTransparency = 1
			P.BorderSizePixel = 0
			P.Visible = _F
			P.Parent = Il
			local c = _iw("ScrollingFrame")
			c.Size = _un(1, 0, 1, 0)
			c.BackgroundTransparency = 1
			c.BorderSizePixel = 0
			c.ScrollBarThickness = 2
			c.ScrollBarImageColor3 = n.Accent
			c.ScrollBarImageTransparency = 0.4
			c.Parent = P
			local M = _iw("UIPadding")
			M.PaddingTop = UDim.new(0, 2)
			M.PaddingBottom = UDim.new(0, 8)
			M.PaddingRight = UDim.new(0, 4)
			M.Parent = c
			local R = _iw("UIListLayout")
			R.Padding = UDim.new(0, 5)
			R.SortOrder = Enum.SortOrder.LayoutOrder
			R.Parent = c;
			(R:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function()
				c.CanvasSize = _un(0, 0, 0, R.AbsoluteContentSize.Y + 583203831 % 11435369)
			end)
			Zl[j] = P
			return c
		end
		local function yl(j, e, Q)
			local F = Q or n.Accent
			local N = _iw("Frame")
			N.Size = _un(1, 0, 0, 22)
			N.BackgroundTransparency = 1
			N.BorderSizePixel = 0
			N.Parent = j
			local S = _iw("Frame")
			S.Size = _un(1, -16, 0, 1)
			S.Position = _un(0, 8, 1, -1)
			S.BackgroundColor3 = n.Stroke
			S.BorderSizePixel = 0
			S.Parent = N
			local E = _iw("TextLabel")
			E.Size = _un(1, -16, 1, 0)
			E.Position = _un(0, 8, 0, 0)
			E.BackgroundTransparency = 1
			E.Text = e:upper()
			E.TextColor3 = F
			E.Font = Enum.Font.GothamBold
			E.TextSize = 11.5
			E.TextXAlignment = Enum.TextXAlignment.Left
			E.Parent = N
		end
		local function ol(j, Q, F, N, S)
			local E = S or n.Accent
			local b = _iw("Frame")
			b.Size = _un(1, 0, 0, 32)
			b.BackgroundColor3 = n.Card
			b.BackgroundTransparency = 0.5
			b.BorderSizePixel = 0
			b.Parent = j;
			(_iw("UICorner", b)).CornerRadius = UDim.new(0, n.CardRadius)
			local P = _iw("UIStroke", b)
			P.Color = n.Stroke
			P.Thickness = 1
			local c = _iw("TextLabel")
			c.Size = _un(1, -64, 1, 0)
			c.Position = _un(0, 10, 0, 0)
			c.BackgroundTransparency = 1
			c.Text = Q
			c.TextColor3 = n.Text
			c.Font = Enum.Font.GothamSemibold
			c.TextSize = 12.5
			c.TextXAlignment = Enum.TextXAlignment.Left
			c.Parent = b
			local M = _iw("TextButton")
			M.Size = _un(0, 34, 0, 18)
			M.Position = _un(1, -44, 0.5, -9)
			M.BackgroundColor3 = F and E or n.Elevated
			M.Text = ""
			M.AutoButtonColor = _F
			M.Parent = b;
			(_iw("UICorner", M)).CornerRadius = UDim.new(1, 0)
			local R = _iw("UIStroke", M)
			R.Color = F and E or n.Stroke
			R.Thickness = 1
			local W = _iw("Frame")
			W.Size = _un(0, 12, 0, 12)
			W.Position = F and _un(1, -15, 0.5, -6) or _un(0, 3, 0.5, -6)
			W.BackgroundColor3 = _cr(255, 255, 255)
			W.BorderSizePixel = 0
			W.Parent = M;
			(_iw("UICorner", W)).CornerRadius = UDim.new(1, 0)
			local K = F
			local function T(j)
				K = j;
				(e:Create(M, _tw(0.18, Enum.EasingStyle.Quad), { BackgroundColor3 = K and E or n.Elevated })):Play();
				(e:Create(R, _tw(0.18), { Color = K and E or n.Stroke })):Play();
				(e:Create(
					W,
					_tw(0.18, Enum.EasingStyle.Quad),
					{ Position = K and _un(1, -15, 0.5, -6) or _un(0, 3, 0.5, -6) }
				)):Play()
			end
			M.MouseButton1Click:Connect(function()
				T(not K)
				N(K)
			end)
			return { setValue = T }
		end
		local function Al(j, Q, F, N, S)
			local E = _iw("Frame")
			E.Size = _un(1, 0, 0, 36)
			E.BackgroundColor3 = n.Card
			E.BackgroundTransparency = 0.5
			E.BorderSizePixel = 0
			E.Parent = j;
			(_iw("UICorner", E)).CornerRadius = UDim.new(0, n.CardRadius)
			local b = _iw("UIStroke", E)
			b.Color = n.Stroke
			b.Thickness = 1
			local P = _iw("TextLabel")
			P.Size = _un(0.5, -10, 1, 0)
			P.Position = _un(0, 10, 0, 0)
			P.BackgroundTransparency = 1
			P.Text = Q
			P.TextColor3 = n.Text
			P.Font = Enum.Font.GothamSemibold
			P.TextSize = 12.5
			P.TextXAlignment = Enum.TextXAlignment.Left
			P.Parent = E
			local c = _iw("Frame")
			c.Size = _un(0.4, 0, 0, 22)
			c.Position = _un(0.6, -10, 0.5, -11)
			c.BackgroundColor3 = n.Elevated
			c.BorderSizePixel = 0
			c.Parent = E;
			(_iw("UICorner", c)).CornerRadius = UDim.new(0, 5)
			local M = _iw("UIStroke", c)
			M.Color = n.Stroke
			M.Thickness = 1
			local R = _iw("TextBox")
			R.Size = _un(1, -10, 1, 0)
			R.Position = _un(0, 5, 0, 0)
			R.BackgroundTransparency = 1
			R.Text = _ts(F)
			R.PlaceholderText = N
			R.PlaceholderColor3 = n.Muted
			R.TextColor3 = n.Text
			R.Font = Enum.Font.GothamSemibold
			R.TextSize = 12
			R.TextXAlignment = Enum.TextXAlignment.Center
			R.ClearTextOnFocus = _F
			R.Parent = c
			R.Focused:Connect(function()
				(e:Create(M, _tw(0.15), { Color = n.Accent })):Play()
			end)
			R.FocusLost:Connect(function()
				(e:Create(M, _tw(0.15), { Color = n.Stroke })):Play()
				S(R.Text)
			end)
			return {
				setValue = function(j)
					R.Text = _ts(j)
				end,
			}
		end
		local function ql(j, Q, F, N, S)
			local E = _iw("Frame")
			E.Size = _un(1, 0, 0, 0)
			E.BackgroundTransparency = 1
			E.AutomaticSize = Enum.AutomaticSize.Y
			E.BorderSizePixel = 0
			E.Parent = j
			local b = _iw("UIListLayout")
			b.SortOrder = Enum.SortOrder.LayoutOrder
			b.Padding = UDim.new(0, 4)
			b.Parent = E
			local P = _iw("TextButton")
			P.Size = _un(1, 0, 0, 32)
			P.BackgroundColor3 = n.Card
			P.BackgroundTransparency = 0.5
			P.Text = ""
			P.AutoButtonColor = _F
			P.LayoutOrder = 1
			P.Parent = E;
			(_iw("UICorner", P)).CornerRadius = UDim.new(0, n.CardRadius)
			local c = _iw("UIStroke", P)
			c.Color = n.Stroke
			c.Thickness = 1
			local M = _iw("TextLabel")
			M.Size = _un(0.45, 0, 1, 0)
			M.Position = _un(0, 10, 0, 0)
			M.BackgroundTransparency = 1
			M.Text = Q
			M.TextColor3 = n.Text
			M.Font = Enum.Font.GothamSemibold
			M.TextSize = 12.5
			M.TextXAlignment = Enum.TextXAlignment.Left
			M.Parent = P
			local R = _iw("TextLabel")
			R.Size = _un(0.55, -30, 1, 0)
			R.Position = _un(0.45, 0, 0, 0)
			R.BackgroundTransparency = 1
			R.Text = "None"
			R.TextColor3 = n.AccentCyan
			R.Font = Enum.Font.GothamBold
			R.TextSize = 11
			R.TextXAlignment = Enum.TextXAlignment.Right
			R.Parent = P
			local W = _iw("TextLabel")
			W.Size = _un(0, 20, 0, 20)
			W.Position = _un(1, -24, 0.5, -10)
			W.BackgroundTransparency = 1
			W.Text = "▼"
			W.TextColor3 = n.TextSub
			W.Font = Enum.Font.GothamBold
			W.TextSize = 10
			W.Parent = P
			local K = _iw("Frame")
			K.Size = _un(1, 0, 0, 0)
			K.BackgroundTransparency = 1
			K.ClipsDescendants = _T
			K.LayoutOrder = 2
			K.Parent = E
			local T = _iw("UIListLayout")
			T.SortOrder = Enum.SortOrder.LayoutOrder
			T.Padding = UDim.new(0, 3)
			T.Parent = K
			local a = _F
			local function Y()
				a = not a
				local j = a and T.AbsoluteContentSize.Y or 0
				(e:Create(K, _tw(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Size = _un(1, 0, 0, j) })):Play()
				W.Text = a and "▲" or "▼"
			end
			P.MouseButton1Click:Connect(Y);
			(T:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function()
				if a then
					K.Size = _un(1, 0, 0, T.AbsoluteContentSize.Y)
				end
			end)
			local function i()
				local j = {}
				for e, Q in _pr(N) do
					if Q then
						_tin(j, e)
					end
				end
				table.sort(j)
				if #j == 0 then
					R.Text = "None"
				elseif #j == 1 then
					R.Text = j[1]
				elseif #j == 2 then
					R.Text = j[1] .. (", " .. j[2])
				else
					R.Text = _ts(#j) .. " Selected"
				end
			end
			local function k(j)
				for j, e in _ip(K:GetChildren()) do
					if e:IsA("Frame") or e:IsA("TextButton") then
						e:Destroy()
					end
				end
				local Q = _iw("Frame")
				Q.Size = _un(1, 0, 0, 24)
				Q.BackgroundTransparency = 1
				Q.LayoutOrder = 0
				Q.Parent = K
				local F = _iw("TextButton")
				F.Size = _un(0.5, -6, 1, 0)
				F.Position = _un(0, 4, 0, 0)
				F.BackgroundTransparency = 1
				F.Text = "☑ SELECT ALL"
				F.TextColor3 = n.AccentGreen
				F.Font = Enum.Font.GothamBold
				F.TextSize = 10
				F.Parent = Q
				local E = _iw("TextButton")
				E.Size = _un(0.5, -6, 1, 0)
				E.Position = _un(0.5, 2, 0, 0)
				E.BackgroundTransparency = 1
				E.Text = "☒ UNSELECT ALL"
				E.TextColor3 = n.Danger
				E.Font = Enum.Font.GothamBold
				E.TextSize = 10
				E.Parent = Q
				F.MouseButton1Click:Connect(function()
					for j, e in _ip(j) do
						N[e] = _T
					end
					S(N)
					k(j)
				end)
				E.MouseButton1Click:Connect(function()
					for j, e in _ip(j) do
						N[e] = nil
					end
					S(N)
					k(j)
				end)
				local b = 1
				for j, Q in _ip(j) do
					local F = _iw("Frame")
					F.Size = _un(1, 0, 0, 26)
					F.BackgroundTransparency = 1
					F.LayoutOrder = b
					b = b + 1
					F.Parent = K
					local E = _iw("Frame")
					E.Size = _un(0, 1, 0.5, 0)
					E.Position = _un(0, 14, 0.25, 0)
					E.BackgroundColor3 = n.Stroke
					E.BorderSizePixel = 0
					E.Parent = F
					local P = _iw("TextLabel")
					P.Size = _un(1, -68, 1, 0)
					P.Position = _un(0, 22, 0, 0)
					P.BackgroundTransparency = 1
					P.Text = Q
					P.TextColor3 = n.TextSub
					P.Font = Enum.Font.Gotham
					P.TextSize = 12
					P.TextXAlignment = Enum.TextXAlignment.Left
					P.Parent = F
					local c = _iw("TextButton")
					c.Size = _un(0, 28, 0, 14)
					c.Position = _un(1, -38, 0.5, -7)
					c.BackgroundColor3 = N[Q] and n.AccentGreen or n.Elevated
					c.Text = ""
					c.AutoButtonColor = _F
					c.Parent = F;
					(_iw("UICorner", c)).CornerRadius = UDim.new(1, 0)
					local M = _iw("Frame")
					M.Size = _un(0, 10, 0, 10)
					M.Position = N[Q] and _un(1, -12, 0.5, -5) or _un(0, 2, 0.5, -5)
					M.BackgroundColor3 = _cr(220, 220, 240)
					M.BorderSizePixel = 0
					M.Parent = c;
					(_iw("UICorner", M)).CornerRadius = UDim.new(1, 0)
					c.MouseButton1Click:Connect(function()
						local j = not N[Q]
						N[Q] = j or nil
						(e:Create(
							c,
							_tw(0.15, Enum.EasingStyle.Quad),
							{ BackgroundColor3 = j and n.AccentGreen or n.Elevated }
						)):Play();
						(e:Create(
							M,
							_tw(0.15, Enum.EasingStyle.Quad),
							{ Position = j and _un(1, -12, 0.5, -5) or _un(0, 2, 0.5, -5) }
						)):Play()
						i()
						S(N)
					end)
				end
				i()
			end
			k(F)
			return {
				refreshOptions = k,
				updateValueLabel = i,
				setValue = function(ab)
					N = type(ab) == "table" and ab or {}
					k(F)
				end,
			}
		end
		local function Xl(j, Q, F, N)
			local S = N or n.Accent
			local E = _iw("TextButton")
			E.Size = _un(1, 0, 0, 28)
			E.BackgroundColor3 = S
			E.Text = Q
			E.TextColor3 = _cr(255, 255, 255)
			E.Font = Enum.Font.GothamBold
			E.TextSize = 12
			E.AutoButtonColor = _F
			E.Parent = j;
			(_iw("UICorner", E)).CornerRadius = UDim.new(0, n.CardRadius)
			local b = _iw("UIStroke", E)
			b.Color = n.Stroke
			b.Thickness = 1
			E.MouseEnter:Connect(function()
				(e:Create(E, _tw(0.15), { BackgroundTransparency = 0.15 })):Play()
			end)
			E.MouseLeave:Connect(function()
				(e:Create(E, _tw(0.15), { BackgroundTransparency = 0 })):Play()
			end)
			E.MouseButton1Click:Connect(F)
			return E
		end
		local function ll(j, e)
			local F, N, S, E
			local function b(e)
				local Q = e.Position - S
				j.Position = _un(E.X.Scale, E.X.Offset + Q.X, E.Y.Scale, E.Y.Offset + Q.Y)
			end
			e.InputBegan:Connect(function(e)
				if
					e.UserInputType == Enum.UserInputType.MouseButton1
					or e.UserInputType == Enum.UserInputType.Touch
				then
					F = _T
					S = e.Position
					E = j.Position
					e.Changed:Connect(function()
						if e.UserInputState == Enum.UserInputState.End then
							F = _F
						end
					end)
				end
			end)
			e.InputChanged:Connect(function(j)
				if
					j.UserInputType == Enum.UserInputType.MouseMovement
					or j.UserInputType == Enum.UserInputType.Touch
				then
					N = j
				end
			end)
			c(Q.InputChanged:Connect(function(j)
				if j == N and F then
					b(j)
				end
			end))
		end
		ll(Ql, Nl)
		local ml = _F
		Pl.MouseButton1Click:Connect(function()
			ml = not ml
			local j = ml and n.TitleH or n.MainH
			pl.Visible = not ml
			Ml.Visible = not ml;
			(e:Create(Ql, _tw(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Size = _un(0, n.MainW, 0, j) })):Play()
			Pl.Text = ml and "+" or "—"
		end)
		local function Gl()
			E = _F
			_G.GG_Cleanup = nil
			for j, e in _ip(b) do
				_pc(function()
					e:Disconnect()
				end)
			end
			_pc(function()
				(e:Create(
					Ql,
					_tw(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
					{ Size = _un(0, 0, 0, 0), BackgroundTransparency = 1 }
				)):Play()
			end)
			_tks(function()
				_tkw(0.2)
				_pc(function()
					J:Destroy()
				end)
			end)
		end
		cl.MouseButton1Click:Connect(function()
			Gl()
		end)
		_G.GG_Cleanup = Gl
		if g then
			local j = _iw("TextButton")
			j.Name = "KatalystGGMobileToggle"
			j.Size = _un(0, 42, 0, 42)
			j.Position = _un(0, 15, 0.5, -21)
			j.BackgroundColor3 = n.Bg
			j.Text = "🌱"
			j.TextColor3 = n.Text
			j.Font = Enum.Font.GothamBold
			j.TextSize = 18
			j.AutoButtonColor = _F
			j.Parent = J;
			(_iw("UICorner", j)).CornerRadius = UDim.new(0.5, 0)
			local Q = _iw("UIStroke", j)
			Q.Color = n.Accent
			Q.Thickness = 1.2
			ll(j, j)
			j.MouseButton1Click:Connect(function()
				Ql.Visible = not Ql.Visible
				if Ql.Visible then
					Ql.Size = _un(0, 0, 0, 0);
					(e:Create(
						Ql,
						_tw(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
						{ Size = _un(0, n.MainW, 0, n.MainH) }
					)):Play()
				end
			end)
		end
		local function dl(j)
			local e = S.Character
			local Q = e and e:FindFirstChild("HumanoidRootPart")
			if Q then
				if _tf(j) == "CFrame" then
					Q.CFrame = j
				elseif _tf(j) == "Vector3" then
					Q.CFrame = _cf(j)
				elseif j:IsA("BasePart") then
					Q.CFrame = j.CFrame
				end
			end
		end
		local function rl()
			local j = w()
			if not j then
				jl("Teleport", "Could not locate your garden plot!", "error")
				return
			end
			local e = j:FindFirstChild("GardenZonePart", _T)
			if e then
				dl(e.CFrame + _vn(0, 3, 0))
				jl("Teleport", "Teleported to Garden Plot.", "success")
			else
				jl("Teleport", "GardenZonePart not found in plot!", "error")
			end
		end
		local function fl(j)
			local e = workspace:FindFirstChild("Teleports")
			local Q = e and e:FindFirstChild(j)
			if Q then
				dl(Q.CFrame + _vn(0, 3, 0))
				jl("Teleport", "Teleported to " .. (j .. "."), "success")
			else
				jl("Teleport", "Teleport location '" .. (j .. "' not found!"), "error")
			end
		end
		local ab = CTX.HypnosisClassic()
		jl = ab.showNotification
		hl = ab.createTab
		yl = ab.createSection
		ol = ab.createToggle
		Al = ab.createInput
		ql = ab.createMultiSelector
		Xl = ab.createButton
		local Bl = hl("Home", "🏠", "Dashboard")
		local xl = hl("Farm", "🌱", "Farming")
		local vl = hl("Shop", "🛒", "Autobuy")
		local sl = hl("Teleports", "📍", "Teleports")
		local wl = hl("Player", "⚡", "Modifiers")
		local tl = hl("Config", "⚙", "Configs")
		Dl("Home")
		do
			yl(Bl, "Session Overview", n.Accent)
			ab.createLabel(Bl, "Welcome back, " .. ((S and S.DisplayName or "Player") .. "!"))
			ab.createLabel(Bl, "Active Session - Executor: " .. _ts(H()))
			ab.createLabel(Bl, "Toggle Menu: RightShift / RightControl")
			Xl(Bl, "Copy archive link (github.com/everylunchroo/katalyst-archive)", function()
				if setclipboard then _pc(setclipboard, "https://github.com/everylunchroo/katalyst-archive")
				elseif toclipboard then _pc(toclipboard, "https://github.com/everylunchroo/katalyst-archive") end
				jl("KATALYST", "Discord link copied to clipboard!", "success")
			end)
			Xl(Bl, "Rejoin Server", function()
				_pc(function()
					local _tsvc = game:GetService("TeleportService")
					if _tsvc and S then _tsvc:TeleportToPlaceInstance(game.PlaceId, game.JobId, S) end
				end)
			end)
			yl(Bl, "Garden Statistics", n.AccentCyan)
			local function M(val)
				val = _tn(val) or 0
				if val >= 1000000000 then return _sf("%.2fB", val / 1000000000)
				elseif val >= 1000000 then return _sf("%.2fM", val / 1000000)
				elseif val >= 1000 then return _sf("%.2fK", val / 1000)
				else return _ts(_mf(val)) end
			end
			local K = ab.createLabel(Bl, "Sheckles: —")
			local T = ab.createLabel(Bl, "Planted Seeds: —")
			local function a()
				_pc(function()
					local ls = S and S:FindFirstChild("leaderstats")
					local sh = ls and ls:FindFirstChild("Sheckles")
					K:Set("Sheckles: " .. (sh and M(sh.Value) or "—"))
				end)
				_pc(function()
					local g = w and w()
					local pl = g and g:FindFirstChild("Plants")
					T:Set("Planted Seeds: " .. (pl and _ts(#pl:GetChildren()) or "—"))
				end)
			end
			_tks(function()
				while E do
					a()
					_tkw(3)
				end
			end)
		end
		w = function()
			local j = workspace:FindFirstChild("Gardens")
			if not j then
				return nil
			end
			local e = _ts(S.UserId)
			local Q = S.Name
			local F = S.DisplayName
			for j, N in _ip(j:GetChildren()) do
				local S = N:GetAttribute("Owner")
				if S then
					local j = _ts(S)
					if j == Q or j == F or j == e then
						return N
					end
				else
					local j = N:FindFirstChild("Owner")
					if j and (j:IsA("StringValue") or j:IsA("ObjectValue") or j:IsA("ValueBase")) then
						local S = _ts(j.Value)
						if S == Q or S == F or S == e then
							return N
						end
					end
				end
			end
			return nil
		end
		yl(xl, "Garden Automation", n.Accent)
		v.AntiAfk = ol(xl, "Anti AFK", X.AntiAfk, function(j)
			X.AntiAfk = j
			p(j)
			x()
			if j then
				jl("Anti AFK", "Active: Jump simulation and idle capture active.", "success")
			end
		end, n.Accent)
		v.AntiWheelbarrow = ol(xl, "Anti Wheelbarrow", X.AntiWheelbarrow, function(j)
			X.AntiWheelbarrow = j
			x()
			if j then
				jl("Anti Wheelbarrow", "Active: Deleting seats every 2 seconds.", "success")
			end
		end, n.Accent)
		v.AutoEquipShovel = ol(xl, "Auto Equip Shovel", X.AutoEquipShovel, function(j)
			X.AutoEquipShovel = j
			x()
			if j then
				jl("Auto Equip", "Active: Automatically equipping Shovel tool.", "success")
			end
		end, n.Accent)
		v.AutoPlantEnabled = ol(xl, "Auto Plant Seeds", X.AutoPlantEnabled, function(j)
			X.AutoPlantEnabled = j
			x()
			if j then
				jl("Auto Plant", "Active: Automatically planting selected seeds.", "success")
			end
		end, n.AccentGreen)
		local zl
		zl = ql(xl, "Select Seeds to Plant", I, X.AutoPlantSeeds, function(j)
			X.AutoPlantSeeds = j
			x()
		end)
		v.AutoPlantSeeds = zl
		v.AutoSell = ol(xl, "Auto Sell", X.AutoSell, function(j)
			X.AutoSell = j
			x()
			if j then
				jl("Auto Sell", "Active: Selling items in slot 25 every 2 seconds.", "success")
			end
		end, n.AccentCyan)
		v.AutoTpCollectFruits = ol(xl, "Auto TP & Collect Fruits", X.AutoTpCollectFruits, function(j)
			X.AutoTpCollectFruits = j
			x()
			if j then
				jl("Auto TP & Collect", "Active: Teleporting and collecting dropped fruits on the ground.", "success")
			end
		end, n.AccentGreen)
		v.AntiSteal = ol(xl, "Anti Steal (Night)", X.AntiSteal, function(j)
			X.AntiSteal = j
			x()
			if j then
				jl("Anti Steal", "Active: Defends garden against stealers at night.", "success")
			end
		end, n.Accent)
		yl(xl, "Steal Automation", n.Danger)
		v.AutoSteal = ol(xl, "Auto Steal (Night)", X.AutoSteal, function(j)
			X.AutoSteal = j
			x()
			if j then
				jl("Auto Steal", "Active: Teleporting and stealing selected fruits at night.", "success")
			end
		end, n.Danger)
		v.AutoStealFruits = ql(xl, "Select Fruits to Steal", I, X.AutoStealFruits, function(j)
			X.AutoStealFruits = j
			x()
		end)
		yl(xl, "Gold Seed Automation", n.Accent)
		v.AutoCollectGoldSeeds = ol(xl, "Auto Collect Gold Seeds", X.AutoCollectGoldSeeds, function(j)
			X.AutoCollectGoldSeeds = j
			x()
			if j then
				jl("Gold Seed", "Active: Collecting gold seeds every 5 seconds.", "success")
			end
		end, n.Accent)
		v.CollectOnlyIfGardenSafe = ol(xl, "Tp only if nobody is near garden", X.CollectOnlyIfGardenSafe, function(j)
			X.CollectOnlyIfGardenSafe = j
			x()
		end, n.Accent)
		yl(xl, "Harvest — All Plants", n.Danger)
		local function gl(j)
			X.HarvestAll = (j == "HarvestAll") and X.HarvestAll or _F
			X.HarvestByFruitEnabled = (j == "HarvestByFruitEnabled") and X.HarvestByFruitEnabled or _F
			X.HarvestByFruitAndMutation = (j == "HarvestByFruitAndMutation") and X.HarvestByFruitAndMutation or _F
			X.HarvestByMutationEnabled = (j == "HarvestByMutationEnabled") and X.HarvestByMutationEnabled or _F
			if j ~= "HarvestAll" and v.HarvestAll then
				v.HarvestAll.setValue(_F)
			end
			if j ~= "HarvestByFruitEnabled" and v.HarvestByFruitEnabled then
				v.HarvestByFruitEnabled.setValue(_F)
			end
			if j ~= "HarvestByFruitAndMutation" and v.HarvestByFruitAndMutation then
				v.HarvestByFruitAndMutation.setValue(_F)
			end
			if j ~= "HarvestByMutationEnabled" and v.HarvestByMutationEnabled then
				v.HarvestByMutationEnabled.setValue(_F)
			end
		end
		v.HarvestAll = ol(xl, "Harvest All Plants", X.HarvestAll, function(j)
			if j then
				el(
					"⚠  Harvest All Plants",
					"You are about to harvest ALL plants in your garden indiscriminately.\nAre you sure you want to proceed?",
					function()
						gl("HarvestAll")
						X.HarvestAll = _T
						v.HarvestAll.setValue(_T)
						x()
						jl("Harvest All", "Active: Harvesting all plants.", "warning")
					end,
					function()
						v.HarvestAll.setValue(_F)
					end
				)
			else
				X.HarvestAll = _F
				x()
			end
		end, n.Danger)
		yl(xl, "Harvest — By Fruit", n.AccentGreen)
		v.HarvestByFruitEnabled = ol(xl, "Harvest By Fruit", X.HarvestByFruitEnabled, function(j)
			if j then
				gl("HarvestByFruitEnabled")
				X.HarvestByFruitEnabled = _T
			else
				X.HarvestByFruitEnabled = _F
			end
			x()
		end, n.AccentGreen)
		local nl
		nl = ql(xl, "Select Fruits to Harvest", I, X.HarvestFruits, function(j)
			X.HarvestFruits = j
			x()
		end)
		v.HarvestFruits = nl
		yl(xl, "Harvest — By Fruit + Mutation", n.Warning)
		v.HarvestByFruitAndMutation = ol(xl, "Harvest By Fruit + Mutation", X.HarvestByFruitAndMutation, function(j)
			if j then
				gl("HarvestByFruitAndMutation")
				X.HarvestByFruitAndMutation = _T
			else
				X.HarvestByFruitAndMutation = _F
			end
			x()
		end, n.Warning)
		local Hl
		Hl = ql(xl, "Select Fruits to Harvest", I, X.HarvestFruits, function(j)
			X.HarvestFruits = j
			x()
		end)
		v.HarvestFruitsFM = Hl
		local ul
		ul = ql(xl, "Select Mutations of Fruits", h, X.HarvestFruitMutations, function(j)
			X.HarvestFruitMutations = j
			x()
		end)
		v.HarvestFruitMutations = ul
		yl(xl, "Harvest — By Mutation", n.Warning)
		v.HarvestByMutationEnabled = ol(xl, "Harvest By Mutation", X.HarvestByMutationEnabled, function(j)
			if j then
				gl("HarvestByMutationEnabled")
				X.HarvestByMutationEnabled = _T
			else
				X.HarvestByMutationEnabled = _F
			end
			x()
		end, n.Warning)
		local Cl
		Cl = ql(xl, "Select Mutations to Harvest", h, X.HarvestMutations, function(j)
			X.HarvestMutations = j
			x()
		end)
		v.HarvestMutations = Cl
		local Jl = _sm({}, { __mode = "k" })
		local Ll = _sm({}, { __mode = "k" })
		local function Ul(j)
			local e = Jl[j]
			if e then
				return e
			end
			local Q = j:GetAttribute("SeedName")
			if Q and Q ~= "" then
				Jl[j] = Q
				return Q
			end
			local F = j.Name
			if F and (F ~= "" and (not F:find("_") and not _tn(F))) then
				Jl[j] = F
				return F
			end
			for e, Q in _ip(j:GetChildren()) do
				if Q:IsA("StringValue") and ((Q.Name:lower()):find("fruit") or (Q.Name:lower()):find("seed")) then
					local e = Q.Value
					Jl[j] = e
					return e
				end
				if Q:IsA("TextLabel") and (Q.Name:lower()):find("fruit") then
					local e = Q.Text
					Jl[j] = e
					return e
				end
			end
			return nil
		end
		local function jW(j)
			local e = j:GetAttribute("Mutation")
			if e and e ~= "" then
				return _ts(e)
			end
			local Q = j:FindFirstChild("Mutation")
			if Q then
				if Q:IsA("StringValue") or Q:IsA("TextLabel") or Q:IsA("ValueBase") then
					return _ts(Q.Value)
				else
					return Q.Name
				end
			end
			for j, e in _ip(j:GetChildren()) do
				if (e.Name:lower()):find("mutation") then
					if e:IsA("StringValue") then
						return e.Value
					else
						return e.Name
					end
				end
			end
			return "None"
		end
		local function eW(j)
			local e = Ll[j]
			if e and (e.prompt and e.seedName) then
				return e
			end
			local Q = j:FindFirstChild("HarvestPart")
			local F = Q and Q:FindFirstChild("HarvestPrompt")
			local N = Ul(j)
			local S = { prompt = F, seedName = N }
			if F and N then
				Ll[j] = S
			end
			return S
		end
		yl(vl, "Autobuy Seeds Config", n.AccentGreen)
		v.AutobuySeedEnabled = ol(vl, "Auto Buy Seeds Enabled", X.AutobuySeedEnabled, function(j)
			X.AutobuySeedEnabled = j
			x()
			if j then
				jl("Autobuy Seeds", "Active: Checking stock every 0.5 seconds.", "success")
			end
		end, n.AccentGreen)
		local QW
		QW = ql(vl, "Select Seeds to Buy", I, X.AutobuySeeds, function(j)
			X.AutobuySeeds = j
			x()
		end)
		v.AutobuySeeds = QW
		yl(vl, "Autobuy Gears Config", n.AccentGreen)
		v.AutobuyGearEnabled = ol(vl, "Auto Buy Gears Enabled", X.AutobuyGearEnabled, function(j)
			X.AutobuyGearEnabled = j
			x()
			if j then
				jl("Autobuy Gears", "Active: Checking stock and buying gears.", "success")
			end
		end, n.AccentGreen)
		local FW = {
			"Common Watering Can",
			"Common Sprinkler",
			"Sign",
			"Uncommon Sprinkler",
			"Trowel",
			"Rare Sprinkler",
			"Jump Mushroom",
			"Speed Mushroom",
			"Lantern",
			"Shrink Mushroom",
			"Supersize Mushroom",
			"Gnome",
			"Flashbang",
			"Basic Pot",
			"Legendary Sprinkler",
			"Invisibility Sprinkler",
			"Teleporter",
			"Wheelbarrow",
			"Super Watering Can",
			"Super Sprinkler",
		}
		local NW
		NW = ql(vl, "Select Gears to Buy", FW, X.AutobuyGears, function(j)
			X.AutobuyGears = j
			x()
		end)
		v.AutobuyGears = NW
		_pc(function()
			local j = S:FindFirstChildOfClass("PlayerGui") or S:WaitForChild("PlayerGui", 5)
			local e = j and (j:FindFirstChild("GearShop") or j:WaitForChild("GearShop", 5))
			local Q = e and e:FindFirstChild("Frame")
			local F = Q and Q:FindFirstChild("ScrollingFrame")
			if F then
				local j = {}
				for e, Q in _ip(FW) do
					j[Q] = _T
				end
				local function e()
					local e = _F
					for Q, F in _ip(F:GetChildren()) do
						local N = F.Name
						if
							N ~= "Item_Size"
							and (
								N ~= "UIListLayout"
								and (
									N ~= "GenerateItems"
									and (
										N ~= "BevelEffect"
										and (
											N ~= "InletTexture"
											and (
												N ~= "Padding"
												and (
													N ~= "Robux_Shelf"
													and (N ~= "Sheckles_Shelf" and (N ~= "ItemTemplate" and not j[N]))
												)
											)
										)
									)
								)
							)
						then
							j[N] = _T
							e = _T
						end
					end
					if e then
						local e = {}
						for j in _pr(j) do
							_tin(e, j)
						end
						table.sort(e)
						FW = e
						if NW and NW.refreshOptions then
							_pc(function()
								NW.refreshOptions(FW)
							end)
						end
					end
				end
				e()
				c(F.ChildAdded:Connect(function()
					_tkw(0.5)
					e()
				end))
			end
		end)
		_pc(function()
			local j = S:FindFirstChildOfClass("PlayerGui") or S:WaitForChild("PlayerGui", 5)
			local e = j and (j:FindFirstChild("SeedShop") or j:WaitForChild("SeedShop", 5))
			local Q = e and e:FindFirstChild("Frame")
			local F = Q and Q:FindFirstChild("NormalShop")
			if F then
				local j = {}
				for e, Q in _ip(I) do
					j[Q] = _T
				end
				local function e()
					local e = _F
					for Q, F in _ip(F:GetChildren()) do
						local N = F.Name
						if
							N ~= "Item_Size"
							and (
								N ~= "UIListLayout"
								and (
									N ~= "GenerateItems"
									and (
										N ~= "ItemTemplate"
										and (
											N ~= "Padding"
											and (
												N ~= "Sheckles_Shelf"
												and (
													N ~= "Robux_Shelf"
													and (N ~= "BevelEffect" and (N ~= "InletTexture" and not j[N]))
												)
											)
										)
									)
								)
							)
						then
							j[N] = _T
							e = _T
						end
					end
					if e then
						local e = {}
						for j in _pr(j) do
							_tin(e, j)
						end
						table.sort(e)
						I = e
						_pc(V)
					end
				end
				e()
				c(F.ChildAdded:Connect(function()
					_tkw(0.5)
					e()
				end))
			end
		end)
		yl(vl, "Autobuy Wild Pets Config", n.AccentCyan)
		v.AutobuyPetEnabled = ol(vl, "Auto Buy Wild Pets Enabled", X.AutobuyPetEnabled, function(j)
			X.AutobuyPetEnabled = j
			x()
			if j then
				jl("Autobuy Pets", "Active: Teleporting to and buying selected wild pets.", "success")
			end
		end, n.AccentCyan)
		local SW
		if #D > 0 then
			SW = ql(vl, "Select Pets to Buy", D, X.AutobuyPets, function(j)
				X.AutobuyPets = j
				x()
			end)
		else
			SW = ql(vl, "Select Pets to Buy", { "(No pets found)" }, X.AutobuyPets, function(j)
				X.AutobuyPets = j
				x()
			end)
		end
		v.AutobuyPets = SW
		yl(tl, "Profile Management", n.Accent)
		local _actLbl = ab.createLabel(tl, "Active Profile: " .. _ts(r.activeProfile or "Default"))
		local _newName = ""
		local _selProf = r.activeProfile or "Default"
		local function _listP()
			local out = {}
			for k in _pr(r.profiles) do _tin(out, k) end
			table.sort(out, function(a, b)
				if a == "Default" then return _T end
				if b == "Default" then return _F end
				return a:lower() < b:lower()
			end)
			if #out == 0 then out[1] = "Default" end
			return out
		end
		local _profDrop = ab.createSelector(tl, "Saved Configurations", _listP(), _selProf, function(v)
			_selProf = v
		end)
		Al(tl, "New Profile Name", "", "e.g. TomatoFarm...", function(v)
			_newName = _ts(v or "")
		end)
		local function iW()
			_actLbl:Set("Active Profile: " .. _ts(r.activeProfile or "Default"))
			_profDrop:Refresh(_listP())
			_profDrop:Set(r.activeProfile or "Default")
		end
		Xl(tl, "Save Configuration", function()
			local nm = _newName:gsub("^%s*(.-)%s*$", "%1")
			if nm == "" then jl("Error", "Please enter a valid configuration name!", "error"); return end
			if nm == "Default" then jl("Error", "Cannot overwrite Default profile!", "error"); return end
			if nm:len() > 20 then jl("Error", "Configuration name is too long (max 20 chars)", "error"); return end
			r.profiles[nm] = l(X)
			r.activeProfile = nm
			_selProf = nm
			B()
			iW()
			jl("Profile Saved", "Configuration '" .. (nm .. "' created and saved!"), "success")
		end)
		Xl(tl, "Load Selected Profile", function()
			local nm = _selProf
			if nm and r.profiles[nm] then
				t(nm)
				iW()
				jl("Profile Loaded", "Configuration '" .. (nm .. "' successfully loaded!"), "success")
			end
		end)
		Xl(tl, "Delete Selected Profile", function()
			local nm = _selProf
			if nm and nm ~= "Default" and r.profiles[nm] then
				r.profiles[nm] = nil
				if r.activeProfile == nm then t("Default") else B() end
				_selProf = r.activeProfile
				iW()
				jl("Profile Deleted", "Configuration '" .. (nm .. "' has been removed."), "info")
			end
		end)
		iW()
		yl(tl, "System Maintenance", n.Danger)
		Xl(tl, "Reset to Default Settings", function()
			t("Default")
			iW()
			jl("Reset Complete", "All settings reset to default values.", "success")
		end)
		Xl(tl, "Unload Script & UI", function()
			E = _F
			_pc(function() CTX.KatalystUI():Unload() end)
		end)
		do
			yl(sl, "Main Teleports", n.Accent)
			Xl(sl, "📍  TELEPORT TO GARDEN", function()
				rl()
			end, n.Accent)
			Xl(sl, "🛒  TELEPORT TO SEEDS SHOP", function()
				fl("Seeds")
			end, n.Elevated)
			Xl(sl, "💰  TELEPORT TO SELL AREA", function()
				fl("Sell")
			end, n.Elevated)
			Xl(sl, "🔧  TELEPORT TO GEARS SHOP", function()
				fl("Gears")
			end, n.Elevated)
			Xl(sl, "🪵  TELEPORT TO PROPS SHOP", function()
				fl("Props")
			end, n.Elevated)
		end
		do
			yl(wl, "WalkSpeed Modifier", n.AccentCyan)
			v.WalkSpeedEnabled = ol(wl, "Enable WalkSpeed", X.WalkSpeedEnabled, function(j)
				X.WalkSpeedEnabled = j
				x()
				if j then
					jl("WalkSpeed", "WalkSpeed modifier activated.", "success")
				end
			end, n.AccentCyan)
			v.WalkSpeedValue = Al(wl, "Custom WalkSpeed", X.WalkSpeedValue, "16", function(j)
				local e = _tn(j)
				if e then
					X.WalkSpeedValue = e
					x()
				else
					jl("Error", "Invalid WalkSpeed value!", "error")
				end
			end)
			yl(wl, "Jump Modifier", n.AccentCyan)
			v.JumpPowerEnabled = ol(wl, "Enable Jump Modifier", X.JumpPowerEnabled, function(j)
				X.JumpPowerEnabled = j
				x()
				if j then
					jl("Jump Modifier", "Jump modifier activated.", "success")
				end
			end, n.AccentCyan)
			v.JumpPowerValue = Al(wl, "Custom Jump Value", X.JumpPowerValue, "50", function(j)
				local e = _tn(j)
				if e then
					X.JumpPowerValue = e
					x()
				else
					jl("Error", "Invalid Jump value!", "error")
				end
			end)
			yl(wl, "Infinite Jump", n.AccentCyan)
			v.InfiniteJumpEnabled = ol(wl, "Enable Infinite Jump", X.InfiniteJumpEnabled, function(j)
				X.InfiniteJumpEnabled = j
				x()
				if j then
					jl("Infinite Jump", "Infinite Jump activated.", "success")
				end
			end, n.AccentCyan)
			yl(wl, "Anti Knockback", n.AccentCyan)
			v.AntiKnockback = ol(wl, "Enable Anti Knockback", X.AntiKnockback, function(j)
				X.AntiKnockback = j
				x()
				if j then
					jl("Anti Knockback", "Anti Knockback activated.", "success")
				end
			end, n.AccentCyan)
			yl(wl, "Anti Ragdoll", n.AccentCyan)
			v.AntiRagdoll = ol(wl, "Enable Anti Ragdoll", X.AntiRagdoll, function(j)
				X.AntiRagdoll = j
				x()
				if j then
					jl("Anti Ragdoll", "Anti Ragdoll activated.", "success")
				end
			end, n.AccentCyan)
		end
		s = function()
			if v.AntiAfk then
				v.AntiAfk.setValue(X.AntiAfk)
			end
			if v.AntiWheelbarrow then
				v.AntiWheelbarrow.setValue(X.AntiWheelbarrow)
			end
			if v.AutoSell then
				v.AutoSell.setValue(X.AutoSell)
			end
			if v.HarvestAll then
				v.HarvestAll.setValue(X.HarvestAll)
			end
			if v.HarvestByFruitEnabled then
				v.HarvestByFruitEnabled.setValue(X.HarvestByFruitEnabled)
			end
			if v.HarvestByFruitAndMutation then
				v.HarvestByFruitAndMutation.setValue(X.HarvestByFruitAndMutation)
			end
			if v.HarvestByMutationEnabled then
				v.HarvestByMutationEnabled.setValue(X.HarvestByMutationEnabled)
			end
			if v.AutobuySeedEnabled then
				v.AutobuySeedEnabled.setValue(X.AutobuySeedEnabled)
			end
			if v.AutobuyGearEnabled then
				v.AutobuyGearEnabled.setValue(X.AutobuyGearEnabled)
			end
			if v.AutobuyPetEnabled then
				v.AutobuyPetEnabled.setValue(X.AutobuyPetEnabled)
			end
			if v.WalkSpeedEnabled then
				v.WalkSpeedEnabled.setValue(X.WalkSpeedEnabled)
			end
			if v.WalkSpeedValue then
				v.WalkSpeedValue.setValue(X.WalkSpeedValue)
			end
			if v.JumpPowerEnabled then
				v.JumpPowerEnabled.setValue(X.JumpPowerEnabled)
			end
			if v.JumpPowerValue then
				v.JumpPowerValue.setValue(X.JumpPowerValue)
			end
			if v.AntiSteal then
				v.AntiSteal.setValue(X.AntiSteal)
			end
			if v.AutoSteal then
				v.AutoSteal.setValue(X.AutoSteal)
			end
			if v.AutoStealFruits then
				v.AutoStealFruits.setValue(X.AutoStealFruits)
			end
			if v.AutoCollectGoldSeeds then
				v.AutoCollectGoldSeeds.setValue(X.AutoCollectGoldSeeds)
			end
			if v.CollectOnlyIfGardenSafe then
				v.CollectOnlyIfGardenSafe.setValue(X.CollectOnlyIfGardenSafe)
			end
			if v.InfiniteJumpEnabled then
				v.InfiniteJumpEnabled.setValue(X.InfiniteJumpEnabled)
			end
			if v.AntiKnockback then
				v.AntiKnockback.setValue(X.AntiKnockback)
			end
			if v.AntiRagdoll then
				v.AntiRagdoll.setValue(X.AntiRagdoll)
			end
			if v.AutoEquipShovel then
				v.AutoEquipShovel.setValue(X.AutoEquipShovel)
			end
			if v.AutoPlantEnabled then
				v.AutoPlantEnabled.setValue(X.AutoPlantEnabled)
			end
			if v.AutoPlantSeeds then
				v.AutoPlantSeeds.setValue(X.AutoPlantSeeds)
			end
			if v.AutoTpCollectFruits then
				v.AutoTpCollectFruits.setValue(X.AutoTpCollectFruits)
			end
			p(X.AntiAfk)
			if v.AutobuySeeds then
				v.AutobuySeeds.refreshOptions(I)
			end
			if v.AutobuyGears then
				v.AutobuyGears.refreshOptions(FW)
			end
			if v.AutobuyPets then
				v.AutobuyPets.refreshOptions(#D > 0 and D or { "(No pets found)" })
			end
			if v.HarvestFruits then
				v.HarvestFruits.refreshOptions(I)
			end
			if v.HarvestFruitsFM then
				v.HarvestFruitsFM.refreshOptions(I)
			end
			if v.HarvestFruitMutations then
				v.HarvestFruitMutations.refreshOptions(h)
			end
			if v.HarvestMutations then
				v.HarvestMutations.refreshOptions(h)
			end
			if v.AutoStealFruits then
				v.AutoStealFruits.refreshOptions(I)
			end
			if v.AutoPlantSeeds then
				v.AutoPlantSeeds.refreshOptions(I)
			end
		end
		local function IW(j)
			if not j or not j.Enabled then
				return
			end
			local e = fireproximityprompt or aa
			if e then
				_pc(e, j)
			else
				_pc(function()
					j:InputBegan(S)
					_tkw(j.HoldDuration or 0.1)
					j:InputEnded(S)
				end)
			end
		end
		_tks(function()
			while E do
				if X.AntiWheelbarrow then
					_pc(function()
						for j, e in _ip(j:GetPlayers()) do
							local Q = workspace:FindFirstChild(e.Name)
							if Q then
								local j = Q:FindFirstChild("Wheelbarrow")
								if j then
									local e = j:FindFirstChild("Seat")
									if e then
										e:Destroy()
									end
								end
							end
						end
					end)
				end
				_tkw(2)
			end
		end)
		_tks(function()
			while E do
				if X.AutoSell then
					_pc(function()
						local j = (game:GetService("ReplicatedStorage")):FindFirstChild("SharedModules")
						j = j and j:FindFirstChild("Packet")
						j = j and j:FindFirstChild("RemoteEvent")
						if j then
							local e = { y }
							j:FireServer(unpack(e))
						end
					end)
				end
				_tkw(2)
			end
		end)
		local OW = {}
		local ZW = {}
		_sm(ZW, { __mode = "k" })
		local function VW(j)
			if not j:IsA("ProximityPrompt") then
				return _F
			end
			local e = j.Name:lower()
			if
				e:find("harvest")
				or e:find("collect")
				or e:find("pickup")
				or e:find("take")
				or e:find("grab")
				or e:find("fruit")
			then
				if not e:find("buy") and (not e:find("shop") and not e:find("purchase")) then
					local e = j.Parent
					if e and e:IsA("BasePart") then
						local j = S.Character
						local Q = j and j.Parent
						if e ~= j and (not Q or e.Parent ~= Q) then
							return _T
						end
					end
				end
			end
			return _F
		end
		local function DW()
			OW = {}
			local function j(j)
				if VW(j) then
					OW[j] = _T
				end
			end
			local function e(j)
				OW[j] = nil
			end
			local Q = workspace:GetDescendants()
			for j, e in _ip(Q) do
				if j % 2000 == 0 then
					_tkw()
				end
				if VW(e) then
					OW[e] = _T
				end
			end
			c(workspace.DescendantAdded:Connect(j))
			c(workspace.DescendantRemoving:Connect(e))
		end
		_tks(pcall, DW)
		_tks(function()
			while E do
				if X.AutoTpCollectFruits then
					_pc(function()
						local j = S.Character
						local e = j and j:FindFirstChild("HumanoidRootPart")
						if not e then
							return
						end
						local Q = nil
						local F = tick()
						for j, e in _pr(OW) do
							if j.Enabled and (j.Parent and j:IsDescendantOf(workspace)) then
								local e = ZW[j] or 0
								if F - e > 4 then
									Q = j
									break
								end
							end
						end
						if not Q then
							return
						end
						local N = Q.Parent
						if N and (N.Parent and N:IsDescendantOf(workspace)) then
							ZW[Q] = F
							e.CFrame = N.CFrame + _vn(0, 1.5, 0)
							_tkw(0.05)
							IW(Q)
							if firetouchinterest and N:FindFirstChildWhichIsA("TouchTransmitter") then
								firetouchinterest(e, N, 0)
								_tkw()
								firetouchinterest(e, N, 1)
							end
						end
					end)
				end
				_tkw(0.2)
			end
		end)
		_tks(function()
			while E do
				local j = X.HarvestAll
					or X.HarvestByFruitEnabled
					or X.HarvestByFruitAndMutation
					or X.HarvestByMutationEnabled
				if j then
					_pc(function()
						local j = w()
						local e = j and j:FindFirstChild("Plants")
						if not e then
							return
						end
						for j, e in _ip(e:GetChildren()) do
							local Q = Ul(e)
							local F = e:FindFirstChild("Fruits")
							if F then
								for j, e in _ip(F:GetChildren()) do
									local F = e:FindFirstChild("HarvestPart")
									local N = F and F:FindFirstChild("HarvestPrompt")
									if N and N.Enabled then
										local j = e:GetAttribute("Mutation") or jW(e) or "None"
										local F = _F
										if X.HarvestAll then
											F = _T
										elseif X.HarvestByFruitEnabled then
											F = (Q and X.HarvestFruits[Q]) and _T or _F
										elseif X.HarvestByFruitAndMutation then
											local e = Q and X.HarvestFruits[Q]
											local N = X.HarvestFruitMutations[j] == _T
											F = e and N
										elseif X.HarvestByMutationEnabled then
											F = X.HarvestMutations[j] == _T
										end
										if F then
											_tks(function()
												_pc(IW, N)
											end)
										end
									end
								end
							else
								local j = e:FindFirstChild("HarvestPart")
								local F = j and j:FindFirstChild("HarvestPrompt")
								if F and F.Enabled then
									local j = jW(e) or "None"
									local N = _F
									if X.HarvestAll then
										N = _T
									elseif X.HarvestByFruitEnabled then
										N = (Q and X.HarvestFruits[Q]) and _T or _F
									elseif X.HarvestByFruitAndMutation then
										local e = Q and X.HarvestFruits[Q]
										local F = X.HarvestFruitMutations[j] == _T
										N = e and F
									elseif X.HarvestByMutationEnabled then
										N = X.HarvestMutations[j] == _T
									end
									if N then
										_tks(function()
											_pc(IW, F)
										end)
									end
								end
							end
						end
					end)
				end
				_tkw(0.1)
			end
		end)
		_tks(function()
			while E do
				if X.AutobuySeedEnabled then
					_pc(function()
						local j = S:FindFirstChild("PlayerGui")
						j = j and j:FindFirstChild("SeedShop")
						j = j and j:FindFirstChild("Frame")
						j = j and j:FindFirstChild("NormalShop")
						if not j then
							return
						end
						local e = (game:GetService("ReplicatedStorage")):FindFirstChild("SharedModules")
						e = e and e:FindFirstChild("Packet")
						e = e and e:FindFirstChild("RemoteEvent")
						if not e then
							return
						end
						for Q, F in _pr(X.AutobuySeeds) do
							if F then
								local F = j:FindFirstChild(Q)
								if F then
									local j = F:FindFirstChild("Main_Frame")
									local N = j and j:FindFirstChild("Stock_Text")
									local S = _F
									if N then
										local j = N.Text
										local e = j:lower()
										if e:find("0x") or e:find("x0") or e:find("out of stock") then
											S = _T
										end
									end
									if not S then
										local j = o .. ("\0" .. (string.char(#Q) .. Q))
										e:FireServer(buffer.fromstring(j))
										jl("Autobuy Seeds", "Purchased: " .. Q, "success")
										_tkw(0.1)
									end
								end
							end
						end
					end)
				end
				_tkw(0.5)
			end
		end)
		local function hW(j)
			local e = S:FindFirstChildOfClass("PlayerGui")
			if not e then
				return nil
			end
			for e, Q in _ip(e:GetChildren()) do
				if Q:IsA("ScreenGui") then
					local e = Q:FindFirstChild(j, _T)
					if e then
						return e
					end
				end
			end
			return nil
		end
		_tks(function()
			while E do
				if X.AutobuyGearEnabled then
					_pc(function()
						local j = (game:GetService("ReplicatedStorage")):FindFirstChild("SharedModules")
						j = j and j:FindFirstChild("Packet")
						j = j and j:FindFirstChild("RemoteEvent")
						if not j then
							return
						end
						for e, Q in _pr(X.AutobuyGears) do
							if Q then
								local Q = hW(e)
								local F = _F
								if Q then
									local j = Q:FindFirstChild("Main_Frame")
									local e = j and j:FindFirstChild("Stock_Text")
									if e then
										local j = e.Text
										local Q = j:lower()
										if Q:find("0x") or Q:find("x0") or Q:find("out of stock") then
											F = _T
										end
									end
								end
								if not F then
									local Q = "{\0" .. (string.char(#e) .. e)
									j:FireServer(buffer.fromstring(Q))
									jl("Autobuy Gears", "Purchased: " .. e, "success")
									_tkw(0.1)
								end
							end
						end
					end)
				end
				_tkw(0.5)
			end
		end)
		_tks(function()
			while E do
				if X.AutobuyPetEnabled then
					_pc(function()
						local j = workspace:FindFirstChild("Map")
						j = j and j:FindFirstChild("WildPetSpawns")
						if not j then
							return
						end
						local e = S.Character
						local Q = e and e:FindFirstChild("HumanoidRootPart")
						if not Q then
							return
						end
						for j, e in _ip(j:GetChildren()) do
							local F = e.Name:match("WildPet_(.-)_WildPet_") or e.Name:match("WildPet_(.+)$")
							if F and X.AutobuyPets[F] then
								local j = e:FindFirstChild("RootPart")
								local N = j and j:FindFirstChild("BuyPrompt")
								if j and N then
									Q.CFrame = j.CFrame + _vn(0, 3, 0)
									_tkw(0.3)
									_pc(IW, N)
									_tkw(0.3)
									jl("Wild Pet", "Bought: " .. F, "success")
								end
							end
						end
					end)
				end
				_tkw(1)
			end
		end)
		local function yW(j, e, Q, F)
			local N = 3667981283 % 15411686 + #F
			local S = buffer.create(N)
			buffer.writeu8(S, 0, q)
			buffer.writeu8(S, 1, 0)
			buffer.writef32(S, 2, j)
			buffer.writef32(S, 6, e)
			buffer.writef32(S, 10, Q)
			buffer.writeu8(S, 14, #F)
			for j = 1, #F, 1 do
				buffer.writeu8(S, 14 + j, string.byte(F, j))
			end
			return S
		end
		local function oW()
			local j = {}
			local function e(e)
				if e:IsA("Tool") then
					local Q = e.Name
					for F, N in _ip(I) do
						if
							Q:lower() == N:lower()
							or Q:lower() == (N:lower() .. " seed")
							or Q:lower() == (N:lower() .. " seeds")
						then
							j[N] = e
						end
					end
				end
			end
			for j, Q in _ip(S.Backpack:GetChildren()) do
				e(Q)
			end
			if S.Character then
				for j, Q in _ip(S.Character:GetChildren()) do
					e(Q)
				end
			end
			return j
		end
		local AW = nil
		local qW = nil
		local function XW(j)
			local e = {}
			if not j then
				return e
			end
			local Q = { "Plots", "Soil", "Dirt", "Grid", "PlantSpots", "Spots", "DirtPatches", "Slots" }
			local F = nil
			for e, Q in _ip(Q) do
				local N = j:FindFirstChild(Q)
				if N then
					F = N
					break
				end
			end
			if F then
				for j, Q in _ip(F:GetChildren()) do
					if Q:IsA("BasePart") then
						_tin(e, Q)
					elseif Q:IsA("Model") then
						local j = Q:FindFirstChild("Soil")
							or Q:FindFirstChild("Dirt")
							or Q:FindFirstChild("Base")
							or Q:FindFirstChild("Part")
							or Q.PrimaryPart
							or Q:FindFirstChildWhichIsA("BasePart")
						if j then
							_tin(e, j)
						end
					end
				end
			end
			local N = j:FindFirstChild("Plants")
			if #e == 0 then
				for j, Q in _ip(j:GetDescendants()) do
					if Q:IsA("BasePart") then
						local j = _F
						if N then
							_pc(function()
								if Q:IsDescendantOf(N) then
									j = _T
								end
							end)
						end
						if not j then
							local j = Q.Name:lower()
							if
								j == "soil"
								or j == "dirt"
								or j == "plot"
								or j == "patch"
								or j == "spot"
								or j == "gridpart"
							then
								_tin(e, Q)
							end
						end
					end
				end
			end
			if #e == 0 then
				for j, Q in _ip(j:GetDescendants()) do
					if Q:IsA("BasePart") and Q.Size.Y < 1.5 then
						local j = _F
						if N then
							_pc(function()
								if Q:IsDescendantOf(N) then
									j = _T
								end
							end)
						end
						if not j then
							local j = Q.Position.Y
							if j > 135 and j < 150 then
								_tin(e, Q)
							end
						end
					end
				end
			end
			return e
		end
		local function lW(j, e)
			if not e then
				return _F
			end
			for e, Q in _ip(e:GetChildren()) do
				local F = Q.PrimaryPart or Q:FindFirstChildWhichIsA("BasePart", _T)
				if F then
					local e = ((_vn(j.X, 0, j.Z) - _vn(F.Position.X, 0, F.Position.Z))).Magnitude
					if e < 2.5 then
						return _T
					end
				end
			end
			return _F
		end
		_tks(function()
			while E do
				if X.AutoPlantEnabled then
					_pc(function()
						local j = w()
						if not j then
							return
						end
						if AW ~= j.Name or not qW or #qW == 0 then
							AW = j.Name
							qW = XW(j)
						end
						local e = qW
						local Q = j:FindFirstChild("Plants")
						local F = {}
						for j, e in _ip(e) do
							if not lW(e.Position, Q) then
								_tin(F, e)
							end
						end
						if #F == 0 then
							return
						end
						local N = (game:GetService("ReplicatedStorage")):FindFirstChild("SharedModules")
						N = N and N:FindFirstChild("Packet")
						N = N and N:FindFirstChild("RemoteEvent")
						if not N then
							return
						end
						local S = oW()
						for j, e in _ip(F) do
							if not X.AutoPlantEnabled or not E then
								break
							end
							local Q = nil
							local F = nil
							for j, e in _pr(S) do
								if X.AutoPlantSeeds[j] then
									F = j
									Q = e
									break
								end
							end
							if F and Q then
								local j = e.Position
								local E = yW(j.X, j.Y, j.Z, F)
								_pc(function()
									N:FireServer(E, { Q })
								end)
								_tkw(0.2)
								S = oW()
							end
						end
					end)
				end
				_tkw(1.5)
			end
		end)
		local function mW()
			local j = _F
			_pc(function()
				local e = S:FindFirstChildOfClass("PlayerGui")
				local Q = e and e:FindFirstChild("TeleportButtons")
				local F = Q and Q:FindFirstChild("TimeCycleBar")
				local N = F and F:FindFirstChild("Vector")
				if N then
					local e = _ts(N.Image or "")
					j = _sfi(e, "91446334780160") ~= nil
				end
			end)
			if not j then
				_pc(function()
					local e = game:GetService("Lighting")
					if e.ClockTime >= 18.5 or e.ClockTime <= 5.5 then
						j = _T
					end
				end)
			end
			return j
		end
		local function GW(e, Q, F)
			for j, N in _ip(j:GetPlayers()) do
				if not F or N ~= S then
					local j = N.Character
					local F = j and j:FindFirstChild("HumanoidRootPart")
					if F and e then
						local j = ((_vn(F.Position.X, 0, F.Position.Z) - _vn(e.Position.X, 0, e.Position.Z))).Magnitude
						if j <= Q then
							return _T
						end
					end
				end
			end
			return _F
		end
		local function dW(e)
			local Q = S.Character
			local F = Q and Q:FindFirstChild("HumanoidRootPart")
			if not F then
				return _F
			end
			for j, Q in _ip(j:GetPlayers()) do
				if Q ~= S then
					local j = Q.Character
					local N = j and j:FindFirstChild("HumanoidRootPart")
					if N then
						local j = ((_vn(N.Position.X, 0, N.Position.Z) - _vn(F.Position.X, 0, F.Position.Z))).Magnitude
						if j <= e then
							return _T
						end
					end
				end
			end
			return _F
		end
		local function rW(e)
			local Q = e:GetAttribute("Owner")
			local F = nil
			if Q then
				F = _ts(Q)
			end
			if not F then
				local j = e:FindFirstChild("Owner")
				if j and (j:IsA("StringValue") or j:IsA("ObjectValue") or j:IsA("ValueBase")) then
					F = _ts(j.Value)
				end
			end
			if not F or F == "" then
				return _F
			end
			local N = nil
			for j, e in _ip(j:GetPlayers()) do
				if e.Name == F or e.DisplayName == F or _ts(e.UserId) == F then
					N = e
					break
				end
			end
			if not N then
				return _F
			end
			local S = N.Character
			local E = S and S:FindFirstChild("HumanoidRootPart")
			local b = e:FindFirstChild("GardenZonePart", _T)
			if E and b then
				local j = ((_vn(E.Position.X, 0, E.Position.Z) - _vn(b.Position.X, 0, b.Position.Z))).Magnitude
				if j <= 50 then
					return _T
				end
			end
			return _F
		end
		local function fW(j)
			for j, e in _ip(j:GetDescendants()) do
				if e:IsA("ProximityPrompt") and e.Enabled then
					return e
				end
			end
			return nil
		end
		local function BW(e, Q)
			for j, F in _ip(j:GetPlayers()) do
				if F ~= S then
					local j = F.Character
					local N = j and j:FindFirstChild("HumanoidRootPart")
					if N and e then
						local j = ((_vn(N.Position.X, 0, N.Position.Z) - _vn(e.Position.X, 0, e.Position.Z))).Magnitude
						if j <= Q then
							return _T
						end
					end
				end
			end
			return _F
		end
		local function xW(e, Q)
			Q = Q or 65
			local F = {}
			for j, N in _ip(j:GetPlayers()) do
				if N ~= S then
					local j = N.Character
					local S = j and j:FindFirstChild("HumanoidRootPart")
					if S and e then
						local j = ((_vn(S.Position.X, 0, S.Position.Z) - _vn(e.Position.X, 0, e.Position.Z))).Magnitude
						if j <= Q then
							_tin(F, N)
						end
					end
				end
			end
			return F
		end
		_tks(function()
			while E do
				if X.AntiSteal then
					_pc(function()
						if mW() then
							local j = w()
							local e = j and j:FindFirstChild("GardenZonePart", _T)
							local Q = S.Character
							local F = Q and Q:FindFirstChild("HumanoidRootPart")
							if e and F then
								local j = ((_vn(F.Position.X, 0, F.Position.Z) - _vn(e.Position.X, 0, e.Position.Z))).Magnitude
								if j > 22 then
									local j = xW(e, 65)
									if #j > 0 then
										F.CFrame = e.CFrame + _vn(0, 3, 0)
										jl("Anti Steal", "Intruder detected! Teleported to garden.", "warning")
									end
								end
							end
						end
					end)
				end
				_tkw(0.15)
			end
		end)
		local vW = 16
		local sW = 50
		local wW = 7.2
		local function tW(j)
			if not j then
				return
			end
			local e = j:FindFirstChildOfClass("Humanoid")
			if e then
				if not X.WalkSpeedEnabled then
					vW = e.WalkSpeed
				end
				if not X.JumpPowerEnabled then
					sW = e.JumpPower
					wW = e.JumpHeight
				end
			end
		end
		local function zW(j)
			if not j then
				return
			end
			local e = j.DescendantAdded:Connect(function(j)
				if X.AntiKnockback then
					if j:IsA("BodyMover") or j:IsA("LinearVelocity") or j:IsA("VectorForce") then
						task.defer(function()
							_pc(function()
								j:Destroy()
							end)
						end)
					end
				end
			end)
			c(e)
			for j, e in _ip(j:GetDescendants()) do
				if X.AntiKnockback then
					if e:IsA("BodyMover") or e:IsA("LinearVelocity") or e:IsA("VectorForce") then
						_pc(function()
							e:Destroy()
						end)
					end
				end
			end
		end
		local function gW(j)
			if not j then
				return
			end
			local e = j:FindFirstChildOfClass("Humanoid")
			if e then
				local j = e.StateChanged:Connect(function(j, Q)
					if X.AntiRagdoll then
						if
							Q == Enum.HumanoidStateType.Physics
							or Q == Enum.HumanoidStateType.Ragdoll
							or Q == Enum.HumanoidStateType.FallenDown
						then
							e:ChangeState(Enum.HumanoidStateType.GettingUp)
						end
					end
				end)
				c(j)
				local Q = (e:GetPropertyChangedSignal("PlatformStand")):Connect(function()
					if X.AntiRagdoll and e.PlatformStand then
						e.PlatformStand = _F
					end
				end)
				c(Q)
			end
			local Q = j.DescendantAdded:Connect(function(j)
				if X.AntiRagdoll then
					if j:IsA("Motor6D") then
						local e = (j:GetPropertyChangedSignal("Enabled")):Connect(function()
							if X.AntiRagdoll and not j.Enabled then
								j.Enabled = _T
							end
						end)
						c(e)
					elseif j:IsA("BallSocketConstraint") or j:IsA("HingeConstraint") then
						task.defer(function()
							_pc(function()
								j:Destroy()
							end)
						end)
					end
				end
			end)
			c(Q)
			for j, e in _ip(j:GetDescendants()) do
				if X.AntiRagdoll then
					if e:IsA("Motor6D") then
						e.Enabled = _T
						local j = (e:GetPropertyChangedSignal("Enabled")):Connect(function()
							if X.AntiRagdoll and not e.Enabled then
								e.Enabled = _T
							end
						end)
						c(j)
					elseif e:IsA("BallSocketConstraint") or e:IsA("HingeConstraint") then
						_pc(function()
							e:Destroy()
						end)
					end
				end
			end
		end
		_pc(function()
			tW(S.Character)
			zW(S.Character)
			gW(S.Character)
		end)
		c(S.CharacterAdded:Connect(function(j)
			_tkw(0.5)
			_pc(tW, j)
			_pc(zW, j)
			_pc(gW, j)
		end))
		local nW = _F
		local HW = _F
		_tks(function()
			while E do
				_pc(function()
					local j = S.Character
					local e = j and j:FindFirstChildOfClass("Humanoid")
					if e then
						if X.WalkSpeedEnabled then
							nW = _T
							e.WalkSpeed = _tn(X.WalkSpeedValue) or 16
						else
							if nW then
								nW = _F
								e.WalkSpeed = vW
							else
								local j = e.WalkSpeed
								if j ~= _tn(X.WalkSpeedValue) then
									vW = j
								end
							end
						end
						if X.JumpPowerEnabled then
							HW = _T
							local j = _tn(X.JumpPowerValue) or 50
							if e.UseJumpPower then
								e.JumpPower = j
							else
								e.JumpHeight = j
							end
						else
							if HW then
								HW = _F
								if e.UseJumpPower then
									e.JumpPower = sW
								else
									e.JumpHeight = wW
								end
							else
								if e.UseJumpPower then
									local j = e.JumpPower
									if j ~= _tn(X.JumpPowerValue) then
										sW = j
									end
								else
									local j = e.JumpHeight
									if j ~= _tn(X.JumpPowerValue) then
										wW = j
									end
								end
							end
						end
					end
				end)
				_tkw(0.1)
			end
		end)
		c((game:GetService("UserInputService")).JumpRequest:Connect(function()
			if X.InfiniteJumpEnabled then
				local j = S.Character
				local e = j and j:FindFirstChildOfClass("Humanoid")
				if e then
					e:ChangeState(Enum.HumanoidStateType.Jumping)
				end
			end
		end))
		_tks(function()
			local j = nil
			local e = 0
			local Q = {}
			while E do
				if X.AutoSteal then
					_pc(function()
						local F = mW()
						local N = w()
						local E = N and N:FindFirstChild("GardenZonePart", _T)
						local b = S.Character
						local P = b and b:FindFirstChild("HumanoidRootPart")
						if P and E then
							local S = ((_vn(P.Position.X, 0, P.Position.Z) - _vn(E.Position.X, 0, E.Position.Z))).Magnitude
							if not F then
								if S > 22 then
									P.CFrame = E.CFrame + _vn(0, 3, 0)
									P.Velocity = _vn(0, 0, 0)
								end
							else
								local F = GW(E, 65, _T)
								if F then
									if S > 22 then
										P.CFrame = E.CFrame + _vn(0, 3, 0)
										P.Velocity = _vn(0, 0, 0)
										jl(
											"Auto Steal",
											"Intruder at our garden! Teleported back to defend.",
											"warning"
										)
										_tkw(0.5)
									end
								else
									local F = workspace:FindFirstChild("Gardens")
									local b = _F
									if F then
										for F, S in _ip(F:GetChildren()) do
											if S ~= N and not rW(S) then
												local F = S:FindFirstChild("Plants")
												if F then
													for F, N in _ip(F:GetChildren()) do
														local S = Ul(N)
														if S and X.AutoStealFruits[S] then
															local F = nil
															local S = nil
															local c = N:FindFirstChild("Fruits")
															if c then
																for j, e in _ip(c:GetChildren()) do
																	local Q = fW(e)
																	if Q then
																		F = Q
																		S = Q.Parent
																		break
																	end
																end
															else
																local j = fW(N)
																if j then
																	F = j
																	S = j.Parent
																end
															end
															if F and S then
																if
																	not (Q[F] and os.clock() < Q[F]) and not BW(S, 25)
																then
																	if j == F then
																		e = e + 1
																		if e >= 3 then
																			Q[F] = os.clock() + 20
																			jl(
																				"Auto Steal",
																				"Stuck detected! Teleported back to garden.",
																				"warning"
																			)
																			P.CFrame = E.CFrame + _vn(0, 3, 0)
																			P.Velocity = _vn(0, 0, 0)
																			_tkw(0.5)
																			j = nil
																			e = 0
																			b = _T
																			break
																		end
																	else
																		j = F
																		e = 1
																	end
																	P.CFrame = S.CFrame + _vn(0, 3, 0)
																	P.Velocity = _vn(0, 0, 0)
																	_tkw(0.08)
																	if dW(25) or GW(E, 65, _T) or not mW() then
																		P.CFrame = E.CFrame + _vn(0, 3, 0)
																		P.Velocity = _vn(0, 0, 0)
																		jl(
																			"Auto Steal",
																			"Safety trigger! Teleported back to garden.",
																			"warning"
																		)
																		_tkw(0.25)
																		b = _T
																		break
																	end
																	_pc(IW, F)
																	_tkw(0.05)
																	P.CFrame = E.CFrame + _vn(0, 3, 0)
																	P.Velocity = _vn(0, 0, 0)
																	b = _T
																	break
																end
															end
														end
													end
												end
											end
											if b then
												break
											end
										end
									end
									if not b and S > 22 then
										P.CFrame = E.CFrame + _vn(0, 3, 0)
										P.Velocity = _vn(0, 0, 0)
									end
								end
							end
						end
					end)
				end
				_tkw(0.25)
			end
		end)
		_tks(function()
			while E do
				if X.AutoCollectGoldSeeds then
					_pc(function()
						local j = w()
						local e = j and j:FindFirstChild("GardenZonePart", _T)
						local Q = S.Character
						local F = Q and Q:FindFirstChild("HumanoidRootPart")
						if F and e then
							local j = _T
							if X.CollectOnlyIfGardenSafe then
								if GW(e, 65, _T) then
									j = _F
								end
							end
							if j then
								local j = workspace:FindFirstChild("Map")
								local N = j and j:FindFirstChild("SeedPackSpawnServerLocations")
								if N then
									local j = nil
									local S = nil
									for e, Q in _ip(N:GetDescendants()) do
										if Q:IsA("ProximityPrompt") and Q.Enabled then
											local e = Q.Parent
											if e and e:IsA("BasePart") then
												j = Q
												S = e
												break
											end
										end
									end
									if j and S then
										for j, e in _ip(Q:GetDescendants()) do
											if e:IsA("BasePart") then
												e.CanCollide = _F
											end
										end
										j.HoldDuration = 0
										j.MaxActivationDistance = 450
										F.CFrame = S.CFrame + _vn(0, 2, 0)
										F.Velocity = _vn(0, 0, 0)
										_tkw(0.08)
										IW(j)
										_tkw(0.05)
										F.Velocity = _vn(0, 0, 0)
										F.CFrame = e.CFrame + _vn(0, 3, 0)
									end
								end
							end
						end
					end)
				end
				_tkw(5)
			end
		end)
		_tks(function()
			while E do
				_pc(function()
					local e = workspace:FindFirstChild("Gardens")
					if e then
						local Q = e:GetChildren()
						if #Q > 0 then
							local e = Q[1]
							local F = {}
							for j, e in _pr(e:GetAttributes()) do
								_tin(F, j .. ("=" .. _ts(e)))
							end
							print("[GG DEBUG] First Plot Name: " .. _ts(e.Name))
							print("[GG DEBUG] First Plot Attributes: " .. _tcc(F, ", "))
							local N = e:FindFirstChild("Owner")
							print("[GG DEBUG] First Plot Owner Child exists: " .. _ts(N ~= nil))
							if N then
								print(
									"[GG DEBUG] First Plot Owner Child Class: "
										.. (_ts(N.ClassName) .. (", Value: " .. _ts(N.Value)))
								)
							end
							local S = e:FindFirstChild("GardenZonePart", _T)
							print("[GG DEBUG] GardenZonePart found: " .. _ts(S ~= nil))
							if S then
								local Q = S.Parent.Name
								if S.Parent.Parent then
									Q = S.Parent.Parent.Name .. ("." .. Q)
								end
								print("[GG DEBUG] GardenZonePart Path: " .. (e.Name .. ("." .. (Q .. ("." .. S.Name)))))
								for j, Q in _ip(j:GetPlayers()) do
									local F = Q.Character
									local N = F and F:FindFirstChild("HumanoidRootPart")
									if N then
										local j = ((_vn(N.Position.X, 0, N.Position.Z) - _vn(
											S.Position.X,
											0,
											S.Position.Z
										))).Magnitude
										print(
											"[GG DEBUG] Player "
												.. (
													Q.Name
													.. (
														" is " .. (
															_sf("%.2f", j) .. (
																" studs from " .. (e.Name .. " zonePart")
															)
														)
													)
												)
										)
									end
								end
							else
								local j = {}
								for e, Q in _ip(e:GetDescendants()) do
									if
										Q:IsA("BasePart")
										and ((Q.Name:lower()):find("zone") or (Q.Name:lower()):find("garden"))
									then
										_tin(j, Q.Name .. (" (" .. (Q.ClassName .. ")")))
									end
								end
								print("[GG DEBUG] Potential Zone Parts found: " .. _tcc(j, ", "))
							end
						else
							print("[GG DEBUG] No plots found in workspace.Gardens!")
						end
					else
						print("[GG DEBUG] workspace.Gardens not found!")
					end
					local Q = w()
					print("[GG DEBUG] My Resolved Plot: " .. _ts(Q and Q.Name or "NIL"))
					print(
						"[GG DEBUG] LocalPlayer Info - Name: "
							.. (
								_ts(S.Name) .. (
									", UserId: " .. (_ts(S.UserId) .. (", DisplayName: " .. _ts(S.DisplayName)))
								)
							)
					)
					print(
						"[GG DEBUG] Night Check: "
							.. (_ts(mW()) .. (", ClockTime: " .. _ts((game:GetService("Lighting")).ClockTime)))
					)
				end)
				_tkw(5)
			end
		end)
		_tks(function()
			while E do
				if X.AntiKnockback then
					_pc(function()
						local j = S.Character
						local e = j and j:FindFirstChild("HumanoidRootPart")
						if e then
							local j = e.Velocity
							if j.Magnitude > 85 then
								e.Velocity = _vn(0, 0, 0)
								e.AssemblyLinearVelocity = _vn(0, 0, 0)
							end
						end
					end)
				end
				_tkw(0.1)
			end
		end)
		_tks(function()
			while E do
				if X.AutoEquipShovel then
					_pc(function()
						local j = S.Character
						if j then
							local e = j:FindFirstChild("Shovel")
							if not e then
								local e = S:FindFirstChild("Backpack")
								local Q = e and e:FindFirstChild("Shovel")
								local F = j:FindFirstChildOfClass("Humanoid")
								if Q and (F and F.Health > 0) then
									F:EquipTool(Q)
								end
							end
						end
					end)
				end
				_tkw(1)
			end
		end)
		jl("Grow Garden Helper", "Script loaded successfully!", "success")
		_pc(function()
			local j = game:GetService("ReplicatedStorage")
			local e = ((j:WaitForChild("SharedModules")):WaitForChild("Packet")):WaitForChild("RemoteEvent")
			local Q
			Q = hookfunction(e.FireServer, function(j, ...)
				local e = { ... }
				local F = e[1]
				local N = e[2]
				if _tf(F) == "buffer" then
					local j = buffer.len(F)
					if j == 3 then
						local j = buffer.readu8(F, 0)
						local e = buffer.readu8(F, 1)
						local Q = buffer.readu8(F, 2)
						if e == 0 and (j > 0 and Q > 0) then
							local N = buffer.readu8(y, 0)
							local S = buffer.readu8(y, 2)
							if j ~= N or Q ~= S then
								y = F
								print("[Garden Sniffer] Sell Packet auto-adapted to:", j, e, Q)
								_pc(function()
									jl(
										"Packet Adaptability",
										"Auto-adapted Sell Packet to: " .. (_ts(j) .. (", " .. _ts(Q))),
										"info"
									)
								end)
							end
						end
					elseif _tf(N) == "table" and (#N > 0 and (_tf(N[1]) == "Instance" and N[1]:IsA("Tool"))) then
						local j = buffer.readu8(F, 0)
						if j ~= q then
							q = j
							print("[Garden Sniffer] Plant Opcode auto-adapted to:", j)
							_pc(function()
								jl("Packet Adaptability", "Auto-adapted Plant Opcode to: " .. _ts(j), "info")
							end)
						end
					elseif j > 3 then
						local e = buffer.readu8(F, 0)
						local Q = buffer.readu8(F, 1)
						local N = buffer.readu8(F, 2)
						if Q == 0 and (N > 0 and j == 520787028 % 2815065 + N) then
							local j = {}
							for e = 1, N, 1 do
								_tin(j, string.char(buffer.readu8(F, 2 + e)))
							end
							local Q = _tcc(j)
							local S = string.char(e)
							local E = _F
							if I then
								for j, e in _ip(I) do
									if e:lower() == Q:lower() then
										E = _T
										break
									end
								end
							end
							if E then
								if S ~= o then
									o = S
									print("[Garden Sniffer] Buy Seed Opcode auto-adapted to:", S)
									_pc(function()
										jl("Packet Adaptability", "Auto-adapted Buy Seed Opcode to: " .. S, "info")
									end)
								end
							else
								local j = _F
								if X and X.AutobuyGears then
									for e, F in _pr(X.AutobuyGears) do
										if e:lower() == Q:lower() then
											j = _T
											break
										end
									end
								end
								if
									j
									or Q:find("Watering")
									or Q:find("Scythe")
									or Q:find("Axe")
									or Q:find("Pickaxe")
									or Q:find("Shovel")
								then
									if S ~= A then
										A = S
										print("[Garden Sniffer] Buy Gear Opcode auto-adapted to:", S)
										_pc(function()
											jl("Packet Adaptability", "Auto-adapted Buy Gear Opcode to: " .. S, "info")
										end)
									end
								end
							end
						end
					end
				end
				return Q(j, ...)
			end)
		end)
	end
end
