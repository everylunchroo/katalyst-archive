return function()
	return function(CTX)
		local e = game:GetService("Players")
		local j = game:GetService("ReplicatedStorage")
		local l = game:GetService("RunService")
		local q = game:GetService("UserInputService")
		local u = game:GetService("TeleportService")
		local w = game:GetService("HttpService")
		local x = game:GetService("VirtualUser")
		local y = e.LocalPlayer
		local z = CTX.ZeroUI()
		local A = "KEN"
		local B = { ["Double Patty"] = _T, ["Cheese Kebab"] = _T, ["Sausage Kebab"] = _T }
		local C = {
			AutoClick = _F,
			ClickInterval = 0.25,
			AutoMachines = _F,
			AutoRoadwork = _F,
			AutoEatFood = _F,
			SelectedFood = "Double Patty",
			BuyTarget = "",
			AutoBuySelected = _F,
			NPCTarget = "",
			SelectedPlayer = "",
			Spectating = _F,
			EntityESP = _F,
			PlayerESP = _F,
			ESPColor = _cr(0, 210, 255),
			WalkSpeedEnabled = _F,
			WalkSpeed = 32,
			CFrameWalkBypass = _F,
			FlyEnabled = _F,
			FlySpeed = 55,
			InfJump = _F,
			GhostMode = _F,
			AntiAfk = _F,
			HopMode = "Random",
		}
		local D = {}
		local E = {}
		local F = {}
		local function G(H, fn, ...)
			local ok, I = _pc(fn, ...)
			if not ok and not E[H] then
				E[H] = _T
				warn("[KatalystHub:" .. A .. "] " .. _ts(H) .. ": " .. _ts(I))
			end
			return ok, I
		end
		local function H(I)
			local J = D[I]
			if J then
				if _tf(J) == "RBXScriptConnection" or (type(J) == "table" and type(J.Disconnect) == "function") then
					_pc(function()
						J:Disconnect()
					end)
				end
				D[I] = nil
			end
		end
		local function I()
			return y and y.Character or nil
		end
		local function J()
			local K = I()
			return K and K:FindFirstChild("HumanoidRootPart") or nil
		end
		local function K()
			local L = I()
			return L and L:FindFirstChildOfClass("Humanoid") or nil
		end
		local function L(M)
			local N = j:FindFirstChild(M, _T)
			if N and (N:IsA("RemoteEvent") or N:IsA("RemoteFunction")) then
				return N
			end
			return nil
		end
		local function M(N, ...)
			local O = L(N)
			if O and O:IsA("RemoteEvent") then
				G("Remote:" .. N, O.FireServer, O, ...)
				return _T
			elseif O and O:IsA("RemoteFunction") then
				local P = { ... }
				local ok, Q = G("RemoteFn:" .. N, function()
					return O:InvokeServer(table.unpack(P))
				end)
				return ok, Q
			end
			return _F
		end
		local function N(O)
			if not O then
				return _F
			end
			local cd = O:FindFirstChildOfClass("ClickDetector") or O:FindFirstChildWhichIsA("ClickDetector", _T)
			if cd and type(fireclickdetector) == "function" then
				G("ClickDetector:" .. O.Name, fireclickdetector, cd)
				return _T
			end
			local P = O:FindFirstChildOfClass("ProximityPrompt") or O:FindFirstChildWhichIsA("ProximityPrompt", _T)
			if P and type(fireproximityprompt) == "function" then
				G("Prompt:" .. O.Name, fireproximityprompt, P)
				return _T
			end
			return _F
		end
		local function O(P)
			if not P then
				return ""
			end
			local Q = P:GetAttribute("npcid") or P:GetAttribute("npcId") or P:GetAttribute("NpcName")
			if type(Q) == "string" and #Q > 0 then
				return Q
			end
			return P.Name
		end
		local function P()
			local Q = {}
			for _, R in _ip({ "NPCs", "Trainers" }) do
				local T = workspace:FindFirstChild(R)
				if T then
					for _, U in _ip(T:GetChildren()) do
						if U:IsA("Model") then
							_tin(Q, U.Name)
						end
					end
				end
			end
			table.sort(Q)
			return Q
		end
		local function Q()
			local R = {}
			local T = workspace:FindFirstChild("BuyButtons")
			if T then
				for _, U in _ip(T:GetChildren()) do
					_tin(R, U.Name)
				end
			end
			table.sort(R)
			return R
		end
		local function R(T, U)
			if not T then
				return
			end
			for _, V in _ip(T:GetDescendants()) do
				if V:IsA("BasePart") or V:IsA("Decal") then
					if U then
						if V:GetAttribute("_kenOrigTrans") == nil then
							V:SetAttribute("_kenOrigTrans", V.Transparency)
						end
						V.Transparency = 1
					else
						local W = V:GetAttribute("_kenOrigTrans")
						if W ~= nil then
							V.Transparency = W
							V:SetAttribute("_kenOrigTrans", nil)
						end
					end
				end
			end
		end
		local function T(U, V, fn)
			H(U)
			C[U] = _T
			_tks(function()
				while C[U] and not z.Unloaded do
					G("Loop:" .. U, fn)
					_tkw(V)
				end
			end)
		end
		local function U(V)
			local W = F[V]
			if type(W) == "table" then
				for _, X in _pr(W) do
					if _tf(X) == "Instance" then
						_pc(function()
							X:Destroy()
						end)
					end
				end
			end
			F[V] = {}
		end
		local function V(W, X, Y, Z)
			if not X or not X.Parent then
				return
			end
			F[W] = F[W] or {}
			local aa = "_ZeroKEN_HL_" .. W
			local hl = X:FindFirstChild(aa)
			if not hl then
				hl = _iw("Highlight")
				hl.Name = aa
				hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
				hl.FillTransparency = 0.7
				hl.OutlineTransparency = 0
				hl.Parent = X
				_tin(F[W], hl)
			end
			hl.FillColor = Z
			hl.OutlineColor = Z
			local ab = X:FindFirstChild("Head")
				or X:FindFirstChild("HumanoidRootPart")
				or X.PrimaryPart
				or X:FindFirstChildWhichIsA("BasePart", _T)
			if ab then
				local ac = "_ZeroKEN_BB_" .. W
				local bb = ab:FindFirstChild(ac)
				if not bb then
					bb = _iw("BillboardGui")
					bb.Name = ac
					bb.Size = _uo(150, 28)
					bb.StudsOffset = _vn(0, 2.8, 0)
					bb.AlwaysOnTop = _T
					bb.Parent = ab
					local ad = _iw("TextLabel")
					ad.Name = "Tag"
					ad.Size = _us(1, 1)
					ad.BackgroundTransparency = 1
					ad.Font = Enum.Font.GothamBold
					ad.TextSize = 12
					ad.TextStrokeTransparency = 0.25
					ad.Parent = bb
					_tin(F[W], bb)
				end
				local ad = bb:FindFirstChild("Tag")
				if ad then
					ad.Text = Y
					ad.TextColor3 = Z
				end
			end
		end
		local W = {}
		local X = z:CreateWindow({
			Title = "KATALYST",
			SubTitle = "KEN",
			ConfigFolder = "KatalystHub_KEN",
			Width = 720,
			Height = 490,
			Keybind = Enum.KeyCode.RightControl,
		})
		X:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"Clean Luau rewrite over shared KatalystUI module",
				"Auto Click, Auto Machines, Auto Roadwork & Auto Eat Food",
				"BuyButtons Scanner, NPC & Trainer Teleports, Entity & Player ESP",
				"CFrame WalkSpeed Bypass, Fly, Infinite Jump, Ghost Mode & Server Hop",
			},
		})
		local Y = X:AddCategory("Main")
		local Z = Y:AddTab("Training & Food", "dumbbell")
		W.TrainTab = Z
		local aa = Y:AddTab("NPCs & Shop", "map-pin")
		W.WorldTab = aa
		local ab = X:AddCategory("Misc")
		local ac = ab:AddTab("Visuals & Movement", "eye")
		W.VisualTab = ac
		local ad = ab:AddTab("Server", "server")
		W.ServerTab = ad
		do
			local ae = Z:AddGroupbox("Auto Training", "dumbbell")
			ae:AddToggle("AutoClick", {
				Text = "Auto Click",
				Description = "Clicks your equipped training tool automatically",
				Default = _F,
				Callback = function(af)
					if af then
						T("AutoClick", _mx(C.ClickInterval, 0.05), function()
							local ag = I()
							local ah = ag and ag:FindFirstChildOfClass("Tool")
							if ah then
								G("ToolClick", ah.Activate, ah)
							end
							x:CaptureController()
							x:ClickButton1(_v2(0, 0))
						end)
					else
						C.AutoClick = _F
						H("AutoClick")
					end
				end,
			})
			ae:AddSlider("ClickInterval", {
				Text = "Click Interval (s)",
				Default = 0.25,
				Min = 0.05,
				Max = 3.0,
				Decimals = 2,
				Suffix = " s",
				Callback = function(af)
					C.ClickInterval = _tn(af) or 0.25
				end,
			})
			ae:AddToggle("AutoMachines", {
				Text = "Auto Machines",
				Description = "Clicks automatically whenever PlayerGui.Machines is open",
				Default = _F,
				Callback = function(af)
					if af then
						T("AutoMachines", 0.3, function()
							local ag = y and y:FindFirstChild("PlayerGui")
							local ah = ag and ag:FindFirstChild("Machines")
							if ah and ah:IsA("ScreenGui") and ah.Enabled then
								x:CaptureController()
								x:ClickButton1(_v2(0, 0))
								M("MachineClick")
							end
						end)
					else
						C.AutoMachines = _F
						H("AutoMachines")
					end
				end,
			})
			ae:AddToggle("AutoRoadwork", {
				Text = "Auto Roadwork",
				Description = "Equips Roadwork and activates/buys it when missing",
				Default = _F,
				Callback = function(af)
					if af then
						T("AutoRoadwork", 1.0, function()
							local ag = I()
							local ah = K()
							local ai = y and y:FindFirstChild("Backpack")
							if not ag or not ah or not ai then
								return
							end
							local aj = ag:FindFirstChild("Roadwork") or ai:FindFirstChild("Roadwork")
							if not aj then
								local ak = workspace:FindFirstChild("BuyButtons")
								local al = ak and ak:FindFirstChild("Roadwork")
								if al then
									N(al)
								end
								return
							end
							if aj.Parent == ai then
								ah:EquipTool(aj)
							end
							if aj:IsA("Tool") then
								G("RoadworkActivate", aj.Activate, aj)
							end
						end)
					else
						C.AutoRoadwork = _F
						H("AutoRoadwork")
					end
				end,
			})
		end
		do
			local ae = Z:AddGroupbox("Food & Hunger", "utensils")
			ae:AddDropdown("SelectedFood", {
				Text = "Preferred Food",
				Values = { "Double Patty", "Cheese Kebab", "Sausage Kebab" },
				Default = "Double Patty",
				Callback = function(af)
					C.SelectedFood = af
				end,
			})
			ae:AddToggle("AutoEatFood", {
				Text = "Auto Eat / Buy Food",
				Description = "Equips and eats food from Backpack, or buys if out",
				Default = _F,
				Callback = function(af)
					if af then
						T("AutoEatFood", 2.0, function()
							local ag = I()
							local ah = K()
							local ai = y and y:FindFirstChild("Backpack")
							if not ag or not ah or not ai then
								return
							end
							local aj = nil
							for _, ak in _ip(ag:GetChildren()) do
								if ak:IsA("Tool") and B[ak.Name] then
									aj = ak
									break
								end
							end
							if not aj then
								for _, ak in _ip(ai:GetChildren()) do
									if ak:IsA("Tool") and B[ak.Name] then
										aj = ak
										break
									end
								end
							end
							if aj then
								if aj.Parent == ai then
									ah:EquipTool(aj)
								end
								G("EatFood", aj.Activate, aj)
							else
								local ak = workspace:FindFirstChild("BuyButtons")
								local al = ak and ak:FindFirstChild(C.SelectedFood)
								if al then
									N(al)
								else
									M("KenEatsOrder", { [C.SelectedFood] = 1 })
								end
							end
						end)
					else
						C.AutoEatFood = _F
						H("AutoEatFood")
					end
				end,
			})
		end
		do
			local ae = aa:AddGroupbox("NPCs & Trainers", "users")
			ae:AddDropdown("NPCTarget", {
				Text = "Select NPC / Trainer",
				Values = P(),
				Default = nil,
				Callback = function(af)
					C.NPCTarget = af
				end,
			})
			ae:AddButton({
				Text = "Refresh NPCs & Trainers",
				Callback = function()
					local af = P()
					if z.Options.NPCTarget and z.Options.NPCTarget.SetValues then
						z.Options.NPCTarget:SetValues(af)
					end
					z:Notify({ Title = "NPC Scan", Description = "Found " .. _ts(#af) .. " NPC/Trainer(s)", Time = 2 })
				end,
			})
			ae:AddButton({
				Text = "Teleport to NPC",
				Callback = function()
					local af = J()
					if not af or C.NPCTarget == "" then
						return
					end
					for _, ag in _ip({ "NPCs", "Trainers" }) do
						local ah = workspace:FindFirstChild(ag)
						local ai = ah and ah:FindFirstChild(C.NPCTarget)
						if ai then
							af.CFrame = ai:GetPivot() * _cf(0, 0, 4)
							return
						end
					end
					z:Notify({ Title = "NPC", Description = "Target NPC not found", Time = 2 })
				end,
			})
		end
		do
			local ae = aa:AddGroupbox("BuyButtons Shop", "shopping-cart")
			ae:AddDropdown("BuyTarget", {
				Text = "Buy Button",
				Values = Q(),
				Default = nil,
				Callback = function(af)
					C.BuyTarget = af
				end,
			})
			ae:AddButton({
				Text = "Refresh BuyButtons",
				Callback = function()
					local af = Q()
					if z.Options.BuyTarget and z.Options.BuyTarget.SetValues then
						z.Options.BuyTarget:SetValues(af)
					end
					z:Notify({ Title = "Shop Scan", Description = "Found " .. _ts(#af) .. " buy button(s)", Time = 2 })
				end,
			})
			ae:AddButton({
				Text = "Buy Selected Item",
				Callback = function()
					local af = workspace:FindFirstChild("BuyButtons")
					local ag = af and af:FindFirstChild(C.BuyTarget or "")
					if ag and N(ag) then
						z:Notify({ Title = "Shop", Description = "Triggered " .. ag.Name, Time = 2 })
					else
						z:Notify({ Title = "Shop", Description = "Select a valid BuyButton first", Time = 2 })
					end
				end,
			})
			ae:AddToggle("AutoBuySelected", {
				Text = "Auto Buy Selected",
				Default = _F,
				Callback = function(af)
					if af then
						T("AutoBuySelected", 1.5, function()
							local ag = workspace:FindFirstChild("BuyButtons")
							local ah = ag and ag:FindFirstChild(C.BuyTarget or "")
							if ah then
								N(ah)
							end
						end)
					else
						C.AutoBuySelected = _F
						H("AutoBuySelected")
					end
				end,
			})
		end
		do
			local ae = ac:AddGroupbox("ESP & Movement", "eye")
			ae:AddToggle("PlayerESP", {
				Text = "Player ESP",
				Default = _F,
				Callback = function(af)
					C.PlayerESP = af
					U("Players")
					if af then
						T("PlayerESP", 1.0, function()
							U("Players")
							for _, ag in _ip(e:GetPlayers()) do
								if ag ~= y and ag.Character then
									V("Players", ag.Character, ag.DisplayName, C.ESPColor)
								end
							end
						end)
					else
						H("PlayerESP")
					end
				end,
			})
			ae:AddToggle("EntityESP", {
				Text = "Entities ESP",
				Default = _F,
				Callback = function(af)
					C.EntityESP = af
					U("Entities")
					if af then
						T("EntityESP", 1.5, function()
							U("Entities")
							local ag = workspace:FindFirstChild("Entities")
							if ag then
								for _, m in _ip(ag:GetChildren()) do
									if m:IsA("Model") and not e:GetPlayerFromCharacter(m) then
										V("Entities", m, O(m), _cr(255, 110, 90))
									end
								end
							end
						end)
					else
						H("EntityESP")
					end
				end,
			})
			ae:AddColorPicker("ESPColor", {
				Text = "Player ESP Color",
				Default = C.ESPColor,
				Callback = function(c)
					C.ESPColor = c
				end,
			})
			ae:AddToggle("WalkSpeedToggle", {
				Text = "Custom WalkSpeed",
				Default = _F,
				Callback = function(af)
					C.WalkSpeedEnabled = af
					H("WalkSpeedLoop")
					if af then
						D.WalkSpeedLoop = l.Heartbeat:Connect(function()
							local ag = K()
							if ag then
								ag.WalkSpeed = C.WalkSpeed
							end
						end)
					else
						local ag = K()
						if ag then
							ag.WalkSpeed = 16
						end
					end
				end,
			})
			ae:AddSlider("WalkSpeedValue", {
				Text = "WalkSpeed",
				Default = 32,
				Min = 16,
				Max = 140,
				Decimals = 0,
				Callback = function(af)
					C.WalkSpeed = _tn(af) or 32
				end,
			})
			ae:AddToggle("CFrameWalkBypass", {
				Text = "CFrame Move When Frozen",
				Description = "Moves along MoveDirection when WalkSpeed is forced to 0",
				Default = _F,
				Callback = function(af)
					C.CFrameWalkBypass = af
					H("CFrameWalkBypass")
					if af then
						D.CFrameWalkBypass = l.RenderStepped:Connect(function(dt)
							local ag = K()
							local ah = J()
							if ag and ah and ag.Health > 0 and ag.WalkSpeed == 0 and ag.MoveDirection.Magnitude > 0 then
								ah.CFrame = ah.CFrame + ag.MoveDirection * 16 * dt
							end
						end)
					end
				end,
			})
			ae:AddToggle("FlyEnabled", {
				Text = "Fly",
				Default = _F,
				Callback = function(af)
					C.FlyEnabled = af
					H("FlyLoop")
					local ag = K()
					if ag then
						ag.PlatformStand = af
					end
					if af then
						D.FlyLoop = l.RenderStepped:Connect(function(dt)
							local ah = J()
							local ai = workspace.CurrentCamera
							if not ah or not ai then
								return
							end
							local aj = _V3.zero
							if q:IsKeyDown(Enum.KeyCode.W) then
								aj = aj + ai.CFrame.LookVector
							end
							if q:IsKeyDown(Enum.KeyCode.S) then
								aj = aj - ai.CFrame.LookVector
							end
							if q:IsKeyDown(Enum.KeyCode.A) then
								aj = aj - ai.CFrame.RightVector
							end
							if q:IsKeyDown(Enum.KeyCode.D) then
								aj = aj + ai.CFrame.RightVector
							end
							if q:IsKeyDown(Enum.KeyCode.Space) then
								aj = aj + _vn(0, 1, 0)
							end
							if q:IsKeyDown(Enum.KeyCode.LeftShift) then
								aj = aj - _vn(0, 1, 0)
							end
							if aj.Magnitude > 0 then
								ah.CFrame = ah.CFrame + aj.Unit * C.FlySpeed * dt
							end
							ah.AssemblyLinearVelocity = _V3.zero
						end)
					end
				end,
			})
			ae:AddSlider("FlySpeed", {
				Text = "Fly Speed",
				Default = 55,
				Min = 15,
				Max = 180,
				Decimals = 0,
				Callback = function(af)
					C.FlySpeed = _tn(af) or 55
				end,
			})
			ae:AddToggle("InfJump", {
				Text = "Infinite Jump",
				Default = _F,
				Callback = function(af)
					C.InfJump = af
					H("InfJump")
					if af then
						D.InfJump = q.JumpRequest:Connect(function()
							local ag = K()
							if ag and ag.Health > 0 then
								ag:ChangeState(Enum.HumanoidStateType.Jumping)
							end
						end)
					end
				end,
			})
			ae:AddToggle("GhostMode", {
				Text = "Ghost (Local Invisible)",
				Default = _F,
				Callback = function(af)
					C.GhostMode = af
					R(I(), af)
				end,
			})
		end
		do
			local ae = ad:AddGroupbox("Player & Server", "server")
			ae:AddButton({
				Text = "Copy Position",
				Callback = function()
					local af = J()
					if af and type(setclipboard) == "function" then
						setclipboard(_ts(af.Position))
						z:Notify({ Title = "Copied", Description = "Position copied", Time = 2 })
					end
				end,
			})
			ae:AddToggle("AntiAfk", {
				Text = "Anti AFK",
				Default = _F,
				Callback = function(af)
					C.AntiAfk = af
					H("AntiAfk")
					if af and y and y.Idled then
						D.AntiAfk = y.Idled:Connect(function()
							G("AntiAfk", function()
								x:CaptureController()
								x:ClickButton2(_v2(0, 0))
							end)
						end)
					end
				end,
			})
			ae:AddButton({
				Text = "Rejoin Server",
				Callback = function()
					G("Rejoin", function()
						u:TeleportToPlaceInstance(game.PlaceId, game.JobId, y)
					end)
				end,
			})
			ae:AddDropdown("HopTo", {
				Text = "Hop To",
				Values = { "Random", "Smallest", "Lowest Ping" },
				Default = "Random",
				Callback = function(af)
					C.HopMode = af
				end,
			})
			ae:AddButton({
				Text = "Server Hop",
				Callback = function()
					G("ServerHop", function()
						local af = C.HopMode == "Smallest" and "Asc" or "Desc"
						local ag = _sf(
							"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
							game.PlaceId,
							af
						)
						local ok, ah = _pc(game.HttpGet, game, ag)
						if ok and type(ah) == "string" then
							local ai = w:JSONDecode(ah)
							for _, aj in _ip((type(ai) == "table" and ai.data) or {}) do
								if aj.id ~= game.JobId and (aj.playing or 0) < (aj.maxPlayers or 100) then
									u:TeleportToPlaceInstance(game.PlaceId, aj.id, y)
									return
								end
							end
						end
						z:Notify({ Title = "Server Hop", Description = "No other open server found", Time = 4 })
					end)
				end,
			})
		end
		z:OnUnload(function()
			for k in _pr(C) do
				if type(C[k]) == "boolean" then
					C[k] = _F
				end
			end
			for ae in _pr(D) do
				H(ae)
			end
			for ae in _pr(F) do
				U(ae)
			end
			R(I(), _F)
			local ae = K()
			if ae then
				ae.WalkSpeed = 16
				ae.PlatformStand = _F
			end
		end)
		local S =
			{ Unloaded = _F, Connections = D, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = C }
		local function ae(af, ag)
			if type(C) == "table" and C[af] ~= nil then
				return C[af]
			end
			local ah = z and z.Flags or {}
			if ah[af] ~= nil then
				return ah[af]
			end
			local ai = z and z.Options and z.Options[af]
			if type(ai) == "table" and ai.Value ~= nil then
				return ai.Value
			end
			return ag
		end
		local af = {
			CLEAN_SLUG = A,
			Library = z,
			Window = X,
			Tabs = W,
			S = S,
			safeCall = G,
			getFlag = ae,
			Players = e,
			ReplicatedStorage = j,
			RunService = l,
			UserInputService = q,
			TeleportService = u,
			HttpService = w,
			VirtualUser = x,
			LocalPlayer = y,
			FOOD_NAMES = B,
			State = C,
			Connections = D,
			WarnedTags = E,
			ESPObjects = F,
			clearConnection = H,
			getCharacter = I,
			getRoot = J,
			getHumanoid = K,
			findRemote = L,
			fireRemote = M,
			clickButtonObject = N,
			getNpcLabel = O,
			listNpcAndTrainerNames = P,
			listBuyButtonNames = Q,
			setGhostVisibility = R,
			startWorkerLoop = T,
			clearESPGroup = U,
			applyHighlight = V,
			MainCategory = Y,
			TrainTab = Z,
			WorldTab = aa,
			MiscCategory = ab,
			VisualTab = ac,
			ServerTab = ad,
		}
		do
			local ag = (function()
				return function(ah)
					assert(type(ah) == "table", "[KEN:01] ctx table required")
					local ai = ah.Library
					local aj = ah.Window
					local ak = ah.Tabs or {}
					local S = ah.S or {}
					local al = ah.State or (S and S.State) or {}
					local am = ah.Connections or (S and S.Connections) or {}
					local an = ah.WarnedTags or {}
					local ao = ah.FOOD_NAMES or { ["Double Patty"] = _T, ["Cheese Kebab"] = _T, ["Sausage Kebab"] = _T }
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					local ap = ah.CLEAN_SLUG or "KEN"
					local aq = ah.safeCall
						or function(ar, fn, ...)
							local ok, as = _pc(fn, ...)
							if not ok and not an[ar] then
								an[ar] = _T
								warn("[KatalystHub:" .. ap .. "] " .. _ts(ar) .. ": " .. _ts(as))
							end
							return ok, as
						end
					local ar = ah.getFlag
						or function(as, at)
							if type(al) == "table" and al[as] ~= nil then
								return al[as]
							end
							if ai and type(ai.Flags) == "table" and ai.Flags[as] ~= nil then
								return ai.Flags[as]
							end
							if ai and type(ai.Options) == "table" and type(ai.Options[as]) == "table" then
								if ai.Options[as].Value ~= nil then
									return ai.Options[as].Value
								end
							end
							if ai and type(ai.Toggles) == "table" and type(ai.Toggles[as]) == "table" then
								if ai.Toggles[as].Value ~= nil then
									return ai.Toggles[as].Value
								end
							end
							return at
						end
					local as = ah.RemotesExt or {}
					local at = ah.HooksExt or {}
					local au = ah.TrainExt or {}
					ah.RemotesExt = as
					ah.HooksExt = at
					ah.TrainExt = au
					local function av(aw)
						local ax = _rg(_G, aw)
						if ax ~= nil then
							return ax
						end
						local ay = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
						if type(ay) == "function" then
							local ok, az = _pc(ay)
							if ok and type(az) == "table" then
								local gv = _rg(az, aw)
								if gv ~= nil then
									return gv
								end
							end
						end
						return nil
					end
					local aw = av("cloneref")
					local function ax(ay)
						if type(aw) == "function" and _tf(ay) == "Instance" then
							local ok, az = _pc(aw, ay)
							if ok and az ~= nil then
								return az
							end
						end
						return ay
					end
					local function ay(az)
						if not game or type(game.GetService) ~= "function" then
							return nil
						end
						local ok, aA = _pc(game.GetService, game, az)
						if ok and aA ~= nil then
							return ax(aA)
						end
						return nil
					end
					local az = ah.Players or ay("Players")
					local aA = ah.ReplicatedStorage or ay("ReplicatedStorage")
					local aB = ah.RunService or ay("RunService")
					local aC = ah.UserInputService or ay("UserInputService")
					local aD = ah.TeleportService or ay("TeleportService")
					local aE = ah.HttpService or ay("HttpService")
					local aF = ah.VirtualUser or ay("VirtualUser")
					local aG = ay("GuiService")
					local aH = ay("Workspace") or workspace
					local aI = ah.LocalPlayer or (az and az.LocalPlayer) or nil
					local aJ = {}
					local function aK(aL, aM)
						if not aM then
							return nil
						end
						if type(aL) == "string" and #aL > 0 then
							local aN = am[aL]
							if aN and aN ~= aM then
								_pc(function()
									aN:Disconnect()
								end)
							end
							am[aL] = aM
						end
						_tin(aJ, aM)
						return aM
					end
					local function aL(aM)
						local aN = am[aM]
						if aN then
							if
								_tf(aN) == "RBXScriptConnection" or (
									type(aN) == "table" and type(aN.Disconnect) == "function"
								)
							then
								_pc(function()
									aN:Disconnect()
								end)
							end
							am[aM] = nil
						end
					end
					local function aM(aN)
						if not ai or type(aN) ~= "string" or #aN == 0 then
							return _F
						end
						if type(ai.Options) == "table" and ai.Options[aN] ~= nil then
							return _F
						end
						if type(ai.Toggles) == "table" and ai.Toggles[aN] ~= nil then
							return _F
						end
						return _T
					end
					local function aN(aO, aP, aQ, aR)
						if ai and type(ai.Notify) == "function" then
							_pc(function()
								ai:Notify({ Title = _ts(aO or ap), Description = _ts(aP or ""), Time = _tn(aQ) or 3, Type = aR })
							end)
						end
					end
					local function aO()
						local aP = av("tick")
						if type(aP) == "function" then
							local ok, t = _pc(aP)
							if ok and type(t) == "number" then
								return t
							end
						end
						return os.clock()
					end
					local function aP()
						local aQ = av("getgenv")
						if type(aQ) == "function" then
							local ok, aR = _pc(aQ)
							if ok and type(aR) == "table" then
								return aR
							end
						end
						return _G
					end
					local aQ = {}
					local aR = {}
					local aS = {}
					local aT = {}
					local aU = {}
					do
						local aV = ay("CoreGui")
						local aW = {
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
							"restorefunction",
							"getnamecallmethod",
							"newcclosure",
							"checkcaller",
							"islclosure",
							"iscclosure",
							"getconnections",
							"cloneref",
							"gethui",
							"setthreadidentity",
							"getthreadidentity",
							"setclipboard",
							"toclipboard",
							"getclipboard",
							"setfpscap",
							"request",
							"http_request",
							"getrawmetatable",
							"setreadonly",
							"isreadonly",
							"make_writeable",
							"getgc",
							"get" .. "up" .. "values",
							"set" .. "up" .. "value",
							"getconstants",
							"setconstant",
							"getrenv",
							"getgenv",
							"getcallingscript",
							"firetouchinterest",
							"fireproximityprompt",
							"fireclickdetector",
							"decompile",
							"queue_on_teleport",
							"identifyexecutor",
							"getexecutorname",
							"Drawing",
						}
						for _, aX in _ip(aW) do
							aQ[aX] = av(aX)
						end
						if not aQ.request and type(aQ.http_request) == "function" then
							aQ.request = aQ.http_request
						end
						if not aQ.request then
							local aX = av("syn")
							if type(aX) == "table" and type(_rg(aX, "request")) == "function" then
								aQ.request = _rg(aX, "request")
							end
						end
						if not aQ.request then
							local aX = av("http")
							if type(aX) == "table" and type(_rg(aX, "request")) == "function" then
								aQ.request = _rg(aX, "request")
							end
						end
						if not aQ.setclipboard and type(aQ.toclipboard) == "function" then
							aQ.setclipboard = aQ.toclipboard
						end
						if not aQ.hookfunction and type(aQ.replaceclosure) == "function" then
							aQ.hookfunction = aQ.replaceclosure
						end
						if not aQ.setthreadidentity then
							local aX = av("syn")
							if type(aX) == "table" and type(_rg(aX, "set_thread_identity")) == "function" then
								aQ.setthreadidentity = _rg(aX, "set_thread_identity")
							end
						end
						if not aQ.getthreadidentity then
							local aX = av("syn")
							if type(aX) == "table" and type(_rg(aX, "get_thread_identity")) == "function" then
								aQ.getthreadidentity = _rg(aX, "get_thread_identity")
							end
						end
						if not aQ.queue_on_teleport then
							local aX = av("syn")
							if type(aX) == "table" and type(_rg(aX, "queue_on_teleport")) == "function" then
								aQ.queue_on_teleport = _rg(aX, "queue_on_teleport")
							elseif type(av("queueonteleport")) == "function" then
								aQ.queue_on_teleport = av("queueonteleport")
							end
						end
						function aQ.Resolve(aX)
							if aQ[aX] ~= nil then
								return aQ[aX]
							end
							local aY = av(aX)
							aQ[aX] = aY
							return aY
						end
						function aQ.IsSupported(aX)
							local aY = aQ.Resolve(aX)
							return type(aY) == "function" or type(aY) == "table"
						end
						function aQ.GetExecutorName()
							if type(aQ.identifyexecutor) == "function" then
								local ok, aX, aY = _pc(aQ.identifyexecutor)
								if ok and aX then
									return aY and (_ts(aX) .. " " .. _ts(aY)) or _ts(aX)
								end
							end
							if type(aQ.getexecutorname) == "function" then
								local ok, aX = _pc(aQ.getexecutorname)
								if ok and aX then
									return _ts(aX)
								end
							end
							return "Unknown Executor"
						end
						function aQ.GetCompatibilityReport()
							local aX = 0
							local aY = {}
							for _, aZ in _ip(aW) do
								if aQ.IsSupported(aZ) then
									aX += 1
								else
									_tin(aY, aZ)
								end
							end
							local aZ = #aW
							local a0 = aZ > 0 and _mf((aX / aZ) * 100 + 0.5) or 0
							return { executor = aQ.GetExecutorName(), supported = aX, total = aZ, percent = a0, missing = aY }
						end
						function aQ.SafeIsFolder(aX)
							if type(aQ.isfolder) ~= "function" then
								return _F
							end
							local ok, aY = _pc(aQ.isfolder, aX)
							return ok and aY == _T
						end
						function aQ.SafeMakeFolder(aX)
							if type(aQ.makefolder) ~= "function" then
								return _F
							end
							if aQ.SafeIsFolder(aX) then
								return _T
							end
							local ok = _pc(aQ.makefolder, aX)
							return ok
						end
						function aQ.SafeIsFile(aX)
							if type(aQ.isfile) ~= "function" then
								return _F
							end
							local ok, aY = _pc(aQ.isfile, aX)
							return ok and aY == _T
						end
						function aQ.SafeReadFile(aX)
							if type(aQ.readfile) ~= "function" or not aQ.SafeIsFile(aX) then
								return nil
							end
							local ok, aY = _pc(aQ.readfile, aX)
							if ok and type(aY) == "string" then
								return aY
							end
							return nil
						end
						function aQ.SafeWriteFile(aX, aY)
							if type(aQ.writefile) ~= "function" then
								return _F
							end
							local ok = _pc(aQ.writefile, aX, _ts(aY))
							return ok
						end
						function aQ.SafeDelFile(aX)
							if type(aQ.delfile) ~= "function" or not aQ.SafeIsFile(aX) then
								return _F
							end
							local ok = _pc(aQ.delfile, aX)
							return ok
						end
						function aQ.SafeListFiles(aX)
							if type(aQ.listfiles) ~= "function" or not aQ.SafeIsFolder(aX) then
								return {}
							end
							local ok, aY = _pc(aQ.listfiles, aX)
							if ok and type(aY) == "table" then
								return aY
							end
							return {}
						end
						function aQ.SafeHttpRequest(aX)
							if type(aQ.request) ~= "function" then
								return _F, "no executor http request available"
							end
							local ok, aY = _pc(aQ.request, aX)
							return ok, aY
						end
						function aQ.SetClipboard(aX)
							if type(aQ.setclipboard) ~= "function" then
								return _F
							end
							local ok = _pc(aQ.setclipboard, _ts(aX or ""))
							return ok
						end
						local aX = 7
						if type(aQ.getthreadidentity) == "function" then
							local aY, aZ = _pc(aQ.getthreadidentity)
							if aY and type(aZ) == "number" then
								aX = aZ
							end
						end
						function aR.GetIdentity()
							if type(aQ.getthreadidentity) == "function" then
								local ok, id = _pc(aQ.getthreadidentity)
								if ok and type(id) == "number" then
									return id
								end
							end
							return aX
						end
						function aR.SetIdentity(aY)
							if type(aQ.setthreadidentity) == "function" and type(aY) == "number" then
								return _pc(aQ.setthreadidentity, aY)
							end
							return _F
						end
						function aR.ResolveInstancePath(aY)
							if _tf(aY) == "Instance" then
								return aY
							end
							local aZ = game
							for a0 in _ts(aY or ""):gmatch("[^%.]+") do
								if not aZ then
									break
								end
								if aZ == game then
									local a1, a2 = _pc(game.GetService, game, a0)
									if a1 and a2 then
										aZ = a2
									else
										aZ = aZ:FindFirstChild(a0)
									end
								else
									aZ = aZ:FindFirstChild(a0)
								end
							end
							return aZ
						end
						function aR.CreateRequireWrapper(aY)
							local aZ = type(aY) == "function" and aY or av("require")
							local a0 = aR.GetIdentity()
							return {
								require = function(...)
									local a1 = table.pack(...)
									local a2 = {}
									local a3 = _F
									_tks(function()
										aR.SetIdentity(2)
										for i = 1, a1.n do
											local a4 = aR.ResolveInstancePath(a1[i])
											if _tf(a4) == "Instance" and type(aZ) == "function" then
												local ok, a5 = _pc(aZ, a4)
												if ok then
													a2[i] = a5
												end
											end
										end
										a3 = _T
									end)
									local a4 = os.clock()
									while not a3 do
										if os.clock() - a4 >= 15 then
											break
										end
										_tkw()
									end
									return table.unpack(a2, 1, a1.n)
								end,
								callback = function(a1)
									return function(...)
										local a2 = table.pack(...)
										_tks(function()
											aR.SetIdentity(a0)
											if type(a1) == "function" then
												a1(table.unpack(a2, 1, a2.n))
											end
										end)
									end
								end,
							}
						end
						aS.ClassName = "Maid"
						function aS.new()
							return _sm({ _tasks = {} }, aS)
						end
						function aS.isMaid(aY)
							return type(aY) == "table" and aY.ClassName == "Maid"
						end
						function aS:__index(aY)
							if aS[aY] ~= nil then
								return aS[aY]
							end
							return _rg(self, "_tasks")[aY]
						end
						local function aY(aZ)
							if aZ == nil then
								return
							end
							local a0 = type(aZ)
							if a0 == "function" then
								_pc(aZ)
							elseif a0 == "thread" then
								_pc(task.cancel, aZ)
							elseif _tf(aZ) == "RBXScriptConnection" then
								_pc(function()
									if aZ.Connected then
										aZ:Disconnect()
									end
								end)
							elseif a0 == "table" then
								if type(aZ.Destroy) == "function" then
									_pc(aZ.Destroy, aZ)
								elseif type(aZ.Disconnect) == "function" then
									_pc(aZ.Disconnect, aZ)
								elseif type(aZ.DoCleaning) == "function" then
									_pc(aZ.DoCleaning, aZ)
								end
							elseif _tf(aZ) == "Instance" then
								_pc(function()
									aZ:Destroy()
								end)
							end
						end
						function aS:__newindex(aZ, a0)
							if aS[aZ] ~= nil then
								error(_sf("[Maid] '%s' is reserved", _ts(aZ)), 2)
							end
							local a1 = _rg(self, "_tasks")
							local a2 = a1[aZ]
							if a2 == a0 then
								return
							end
							a1[aZ] = a0
							if a2 ~= nil then
								aY(a2)
							end
						end
						function aS:GiveTask(aZ)
							if not aZ then
								return nil
							end
							local a0 = _rg(self, "_tasks")
							local id = #a0 + 1
							a0[id] = aZ
							return id
						end
						function aS:DoCleaning()
							local aZ = _rg(self, "_tasks")
							for a0, a1 in _pr(aZ) do
								if _tf(a1) == "RBXScriptConnection" then
									aZ[a0] = nil
									aY(a1)
								end
							end
							local a0, a1 = next(aZ)
							while a1 ~= nil do
								aZ[a0] = nil
								aY(a1)
								a0, a1 = next(aZ)
							end
						end
						aS.Destroy = aS.DoCleaning
						local aZ = "KatalystHub"
						local a0 = "KatalystHub/KEN"
						local a1 = "KatalystHub/KEN/rejoin_spot.json"
						local a2 = "KatalystHub/KEN/train_stats.json"
						local a3 = "KatalystHub/themes.json"
						local a4 = "KatalystHub/KEN/history.json"
						function aT.EnsureFolders()
							aQ.SafeMakeFolder(aZ)
							aQ.SafeMakeFolder(a0)
						end
						function aT.SaveJSON(a5, a6)
							if not aE then
								return _F
							end
							aT.EnsureFolders()
							local a7, a8 = _pc(aE.JSONEncode, aE, a6)
							if a7 and type(a8) == "string" then
								return aQ.SafeWriteFile(a5, a8)
							end
							return _F
						end
						function aT.LoadJSON(a5)
							local a6 = aQ.SafeReadFile(a5)
							if not a6 or #a6 == 0 or not aE then
								return nil
							end
							local a7, a8 = _pc(aE.JSONDecode, aE, a6)
							if a7 and type(a8) == "table" then
								return a8
							end
							return nil
						end
						function aT.AppendHistory(a5)
							local a6 = aT.LoadJSON(a4)
							if type(a6) ~= "table" then
								a6 = {}
							end
							_tin(a6, a5)
							while #a6 > 200 do
								_trm(a6, 1)
							end
							return aT.SaveJSON(a4, a6)
						end
						function aT.GetAutoloadFile(a5, a6)
							local a7 = _ts(a5 or ("KatalystHub_" .. ap))
							if a6 and aI then
								return a7 .. "/autoload_" .. _ts(aI.UserId) .. ".txt"
							end
							return a7 .. "/autoload.txt"
						end
						function aT.ReadAutoload(a5)
							for _, a6 in _ip({ _T, _F }) do
								local a7 = aQ.SafeReadFile(aT.GetAutoloadFile(a5, a6))
								if a7 then
									local a8 = a7:match("^%s*(.-)%s*$")
									if a8 and #a8 > 0 then
										return a8, a6
									end
								end
							end
							return nil, _F
						end
						function aT.ClearAutoload(a5)
							aQ.SafeDelFile(aT.GetAutoloadFile(a5, _T))
							aQ.SafeDelFile(aT.GetAutoloadFile(a5, _F))
							if ai then
								ai.AutoloadName = nil
							end
							return _T
						end
						function aT.LoadUserThemes()
							local a5 = aT.LoadJSON(a3)
							if type(a5) == "table" then
								return a5
							end
							return {}
						end
						function aT.SaveRejoinSpot(cf)
							if _tf(cf) ~= "CFrame" then
								return _F
							end
							return aT.SaveJSON(
								a1,
								{ placeId = game.PlaceId, x = cf.X, y = cf.Y, z = cf.Z, ts = os.time() }
							)
						end
						function aT.ConsumeRejoinSpot()
							local a5 = aT.LoadJSON(a1)
							if type(a5) ~= "table" then
								return nil
							end
							if _tn(a5.placeId) ~= game.PlaceId then
								return nil
							end
							aQ.SafeDelFile(a1)
							if _tn(a5.x) and _tn(a5.y) and _tn(a5.z) then
								return _cf(_tn(a5.x), _tn(a5.y), _tn(a5.z))
							end
							return nil
						end
						function aT.SaveTrainStats(a5)
							return aT.SaveJSON(a2, a5)
						end
						function aT.LoadTrainStats()
							return aT.LoadJSON(a2)
						end
						aT.EnsureFolders()
						function aU.Create()
							local a5 = _T
							local a6 = {}
							local a7 = {}
							local a8 = {}
							local a9 = {}
							local a_ = 0
							local ba = nil
							local bc = {}
							function bc.char()
								if not aI then
									return nil
								end
								return aI.Character
							end
							function bc.root()
								local c = bc.char()
								if c then
									return c:FindFirstChild("HumanoidRootPart")
								end
								return nil
							end
							function bc.hum()
								local c = bc.char()
								if c then
									return c:FindFirstChildOfClass("Humanoid")
								end
								return nil
							end
							function bc.alive()
								local h = bc.hum()
								return h ~= nil and h.Health > 0
							end
							function bc.wait(bd)
								_tkw(bd)
								if not a5 or S.Unloaded or (ai and ai.Unloaded) then
									error("zero script stopped", 0)
								end
							end
							function bc.pos(bd)
								if _tf(bd) == "Vector3" then
									return bd
								elseif _tf(bd) == "CFrame" then
									return bd.Position
								elseif _tf(bd) == "Instance" then
									local be = bd
									if be:IsA("Player") then
										be = be.Character
										if not be then
											return nil
										end
									end
									if be:IsA("BasePart") then
										return be.Position
									elseif be:IsA("Model") then
										local bf, cf = _pc(be.GetPivot, be)
										if bf and _tf(cf) == "CFrame" then
											return cf.Position
										end
										local bh = be.PrimaryPart or be:FindFirstChildWhichIsA("BasePart", _T)
										return bh and bh.Position or nil
									elseif be:IsA("Attachment") then
										return be.WorldPosition
									else
										local bf = be:FindFirstChildWhichIsA("BasePart", _T)
										return bf and bf.Position or nil
									end
								end
								return nil
							end
							function bc.find(bd, be)
								local bf = _ts(bd or ""):lower()
								if #bf == 0 then
									return {}
								end
								local bh = _tf(be) == "Instance" and be or aH
								if not bh then
									return {}
								end
								local bi = {}
								for _, bj in _ip(bh:GetDescendants()) do
									if bj.Name:lower():find(bf, 1, _T) then
										_tin(bi, bj)
									end
								end
								return bi
							end
							local function bd(be)
								if type(be) == "string" then
									return bc.find(be)
								elseif _tf(be) == "Instance" then
									return be:GetChildren()
								elseif type(be) == "table" then
									return be
								end
								return {}
							end
							function bc.nearest(be, bf)
								local bh = bc.root()
								if not bh then
									return nil, nil
								end
								local bi = _tn(bf) or math.huge
								local bj = nil
								local bk = bc.char()
								for _, bl in _ip(bd(be)) do
									if _tf(bl) == "Instance" then
										local bm = bk and (bl == bk or bl:IsDescendantOf(bk))
										if not bm then
											local bn = bl:FindFirstChildOfClass("Humanoid")
											local bo = bn and bn.Health <= 0
											if not bo then
												local p = bc.pos(bl)
												if p then
													local bq = (p - bh.Position).Magnitude
													if bq < bi then
														bi = bq
														bj = bl
													end
												end
											end
										end
									end
								end
								if bj then
									return bj, bi
								end
								return nil, nil
							end
							function bc.tp(be, bf)
								local bh = bc.root()
								if not bh then
									return _F
								end
								local bi = _tf(bf) == "CFrame" and bf or _cf(0, 0, 0)
								if _tf(be) == "CFrame" then
									bh.CFrame = be * bi
									return _T
								elseif _tf(be) == "Vector3" then
									bh.CFrame = _cf(be) * bi
									return _T
								elseif _tf(be) == "Instance" then
									if be:IsA("Player") then
										be = be.Character
									end
									if be then
										if be:IsA("BasePart") then
											bh.CFrame = be.CFrame * bi
											return _T
										elseif be:IsA("Model") then
											local ok, bj = _pc(be.GetPivot, be)
											if ok and _tf(bj) == "CFrame" then
												bh.CFrame = bj * bi
												return _T
											end
										else
											local p = bc.pos(be)
											if p then
												bh.CFrame = _cf(p) * bi
												return _T
											end
										end
									end
								end
								return _F
							end
							function bc.on(be, fn)
								if not be or type(fn) ~= "function" then
									return nil
								end
								local bf = be:Connect(function(...)
									if not a5 or S.Unloaded then
										return
									end
									aq("FrameworkSignal", fn, ...)
								end)
								_tin(a6, bf)
								return bf
							end
							function bc.frame(fn)
								if not aB or type(fn) ~= "function" then
									return nil
								end
								return bc.on(aB.RenderStepped, fn)
							end
							function bc.loop(be, fn)
								if type(fn) ~= "function" then
									return nil
								end
								local bf = _mx(_tn(be) or 0.1, 0.01)
								a_ += 1
								local bh = a_
								local bi = _tks(function()
									while a5 and not S.Unloaded and not (ai and ai.Unloaded) do
										aq("FrameworkLoop_" .. _ts(bh), fn)
										_tkw(bf)
									end
								end)
								_tin(a8, function()
									_pc(task.cancel, bi)
								end)
								return bi
							end
							function bc.unesp(be)
								local bf = a9[be]
								if not bf then
									return
								end
								a9[be] = nil
								if bf.c then
									_pc(function()
										bf.c:Disconnect()
									end)
								end
								if bf.h then
									_pc(function()
										bf.h:Destroy()
									end)
								end
								if bf.bb then
									_pc(function()
										bf.bb:Destroy()
									end)
								end
							end
							function bc.esp(be, bf)
								if _tf(be) ~= "Instance" or not be.Parent then
									return nil
								end
								bc.unesp(be)
								bf = type(bf) == "table" and bf or {}
								local bh = _tf(bf.Color) == "Color3" and bf.Color or (al.ESPColor or _cr(0, 210, 255))
								local bi = _ts(bf.Text or be.Name)
								local hl = _iw("Highlight")
								hl.Name = "_ZeroKEN_FW_HL"
								hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
								hl.FillTransparency = _tn(bf.FillTransparency) or 0.72
								hl.OutlineTransparency = _tn(bf.OutlineTransparency) or 0
								hl.FillColor = bh
								hl.OutlineColor = bh
								hl.Parent = be
								local bb = nil
								local bj = be:FindFirstChild("Head")
									or be:FindFirstChild("HumanoidRootPart")
									or (be:IsA("Model") and be.PrimaryPart)
									or be:FindFirstChildWhichIsA("BasePart", _T)
								if bj then
									bb = _iw("BillboardGui")
									bb.Name = "_ZeroKEN_FW_BB"
									bb.Size = _uo(150, 28)
									bb.StudsOffset = _vn(0, 2.8, 0)
									bb.AlwaysOnTop = _T
									bb.Parent = bj
									local bk = _iw("TextLabel")
									bk.Name = "Tag"
									bk.Size = _us(1, 1)
									bk.BackgroundTransparency = 1
									bk.Font = Enum.Font.GothamBold
									bk.TextSize = 12
									bk.TextStrokeTransparency = 0.25
									bk.Text = bi
									bk.TextColor3 = bh
									bk.Parent = bb
								end
								local bk = be.AncestryChanged:Connect(function(_, bl)
									if not bl then
										bc.unesp(be)
									end
								end)
								a9[be] = { h = hl, bb = bb, c = bk }
								return a9[be]
							end
							function bc.espAll(be, bf)
								for _, bh in _ip(bd(be)) do
									bc.esp(bh, bf)
								end
								if _tf(be) == "Instance" then
									bc.on(be.ChildAdded, function(bh)
										_tkw(0.1)
										if a5 then
											bc.esp(bh, bf)
										end
									end)
								end
							end
							function bc.espPlayers(be)
								if not az then
									return
								end
								local function bf(bh)
									if bh ~= aI then
										if bh.Character then
											bc.esp(bh.Character, be)
										end
										bc.on(bh.CharacterAdded, function(bi)
											_tkw(0.3)
											if a5 then
												bc.esp(bi, be)
											end
										end)
									end
								end
								for _, bh in _ip(az:GetPlayers()) do
									bf(bh)
								end
								bc.on(az.PlayerAdded, bf)
							end
							function bc.prompt(be)
								if _tf(be) ~= "Instance" then
									return _F
								end
								local pp = be:IsA("ProximityPrompt") and be
									or be:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if not pp or type(aQ.fireproximityprompt) ~= "function" then
									return _F
								end
								local ok = _pc(aQ.fireproximityprompt, pp)
								return ok
							end
							function bc.click(be)
								if _tf(be) ~= "Instance" then
									return _F
								end
								local cd = be:IsA("ClickDetector") and be
									or be:FindFirstChildWhichIsA("ClickDetector", _T)
								if not cd or type(aQ.fireclickdetector) ~= "function" then
									return _F
								end
								local ok = _pc(aQ.fireclickdetector, cd)
								return ok
							end
							function bc.touch(be)
								local bf = bc.root()
								if not bf or _tf(be) ~= "Instance" then
									return _F
								end
								local bh = be:IsA("BasePart") and be or be:FindFirstChildWhichIsA("BasePart", _T)
								if not bh or type(aQ.firetouchinterest) ~= "function" then
									return _F
								end
								_pc(aQ.firetouchinterest, bf, bh, 0)
								_tkw()
								_pc(aQ.firetouchinterest, bf, bh, 1)
								return _T
							end
							function bc.make(be, bf)
								local bh = _iw(be)
								local bi = nil
								if type(bf) == "table" then
									for k, v in _pr(bf) do
										if k == "Parent" then
											bi = v
										else
											_pc(function()
												bh[k] = v
											end)
										end
									end
								end
								if bi ~= nil then
									bh.Parent = bi
								end
								_tin(a7, bh)
								return bh
							end
							function bc.gui()
								local sg = bc.make(
									"ScreenGui",
									{ ResetOnSpawn = _F, ZIndexBehavior = Enum.ZIndexBehavior.Sibling }
								)
								local be = nil
								if type(aQ.gethui) == "function" then
									local bf, bh = _pc(aQ.gethui)
									if bf and _tf(bh) == "Instance" then
										be = bh
									end
								end
								if not be then
									be = aV or (aI and aI:FindFirstChild("PlayerGui"))
								end
								if be then
									sg.Parent = be
								end
								ba = sg
								return sg
							end
							function bc.notify(be)
								aN(ap, _ts(be), 4, "Info")
							end
							function bc.cleanup(fn)
								if type(fn) == "function" then
									_tin(a8, fn)
								end
							end
							function bc.destroy()
								a5 = _F
								for _, be in _ip(a6) do
									_pc(function()
										be:Disconnect()
									end)
								end
								for be in _pr(a9) do
									bc.unesp(be)
								end
								for _, be in _ip(a7) do
									_pc(function()
										be:Destroy()
									end)
								end
								for _, fn in _ip(a8) do
									_pc(fn)
								end
								if ba then
									_pc(function()
										ba:Destroy()
									end)
									ba = nil
								end
								table.clear(a6)
								table.clear(a7)
								table.clear(a8)
							end
							function bc.isClean()
								return #a6 == 0 and next(a9) == nil and #a7 == 0 and #a8 == 0
							end
							return bc
						end
					end
					local aV = {}
					local aW = {}
					do
						function aV.Create(aX)
							local aY = {}
							local aZ = {}
							local a0 = {}
							local a1 = {}
							local a2 = {}
							local function a3(a4)
								local a5 = a1[a4]
								if a5 ~= nil then
									if a5 == aY or a5 == aZ then
										return nil
									end
									return a5
								end
								local a6 = a0[a4]
								if not a6 then
									if type(aX) == "function" then
										return aX(a4)
									end
									local a7 = type(a4) == "string" and ('"' .. a4 .. '"') or _ts(a4)
									error("Tried to require " .. a7 .. ", but no such module has been registered")
								end
								a1[a4] = aY
								local a7 = a6(a3, a1, a2, a0)
								if a7 ~= nil then
									a1[a4] = a7
								else
									a1[a4] = aZ
								end
								return a7
							end
							local function a4(a5, fn)
								if a0[a5] == nil and type(fn) == "function" then
									a0[a5] = fn
									return _T
								end
								return _F
							end
							local function a5(a6)
								return a0[a6] ~= nil or a1[a6] ~= nil
							end
							return { require = a3, register = a4, has = a5, cache = a1, modules = a0, env = a2 }
						end
						function aW.GetInstancePath(aX, aY)
							local aZ = {}
							local a0 = aX
							while a0 and a0 ~= aY do
								_tin(aZ, 1, a0.Name .. ":" .. a0.ClassName)
								a0 = a0.Parent
							end
							return _tcc(aZ, "/")
						end
						function aW.MirrorInstance(aX, aY, aZ)
							if aZ == aX then
								return aY
							end
							local a0 = {}
							local a1 = aZ
							while a1 and a1 ~= aX do
								_tin(a0, 1, a1)
								a1 = a1.Parent
							end
							if a1 ~= aX then
								return nil
							end
							local a2 = aY
							for _, a3 in _ip(a0) do
								local a4 = nil
								for _, a5 in _ip(a2:GetChildren()) do
									if a5.Name == a3.Name and a5.ClassName == a3.ClassName then
										a4 = a5
										break
									end
								end
								if not a4 then
									return nil
								end
								a2 = a4
							end
							return a2
						end
						function aW.ResolveByPath(aX)
							if type(aX) ~= "string" or #aX == 0 then
								return nil, _ts(aX or "")
							end
							local aY = aX:gsub("^game%.", "")
							local aZ = game
							for a0 in aY:gmatch("[^%.]+") do
								if not aZ then
									break
								end
								if aZ == game then
									local a1, a2 = _pc(game.GetService, game, a0)
									if a1 and a2 then
										aZ = a2
									else
										aZ = game:FindFirstChild(a0)
									end
								else
									aZ = aZ:FindFirstChild(a0)
								end
							end
							return aZ, aX
						end
						function aW.ScanKenWorldSummary()
							local aX = {}
							local aY = 0
							local function aZ(a0)
								if aY > 2400 then
									return _F
								end
								aY = aY + #a0 + 1
								_tin(aX, a0)
								return _T
							end
							local function a0(a1, a2)
								if not a1 or _tf(a1) ~= "Instance" then
									return _T
								end
								local a3 = a1:GetChildren()
								if #a3 > 80 then
									return aZ(aW.GetInstancePath(a1, game) .. ": " .. _ts(#a3) .. " things inside")
								end
								for _, a4 in _ip(a3) do
									if a4:IsA("ModuleScript") then
										if not aZ(aW.GetInstancePath(a4, game) .. " (module)") then
											return _F
										end
									elseif (a4:IsA("Folder") or a4:IsA("Configuration")) and a2 < 3 then
										if not a0(a4, a2 + 1) then
											return _F
										end
									elseif a4:IsA("RemoteEvent") or a4:IsA("RemoteFunction") then
										if not aZ(aW.GetInstancePath(a4, game) .. " (" .. a4.ClassName .. ")") then
											return _F
										end
									end
								end
								return _T
							end
							if aA then
								a0(aA, 1)
							end
							if aH then
								local a1 = {}
								local a2 = aI and aI.Character
								for _, a3 in _ip(aH:GetChildren()) do
									if (a3:IsA("Folder") or a3:IsA("Model")) and a3 ~= a2 then
										local a4 = az and az:GetPlayerFromCharacter(a3) ~= nil
										if not a4 and #a1 < 40 then
											_tin(a1, a3.Name)
										end
									end
								end
								_tin(aX, "Workspace: " .. _tcc(a1, ", "))
							end
							return _tcc(aX, "\n")
						end
						function aW.ParseFeatureHeader(aX)
							if type(aX) ~= "string" then
								return nil, nil
							end
							local aY = aX:match("^%s*%-%-%s*[Ff]eature:%s*([^\n]+)")
								or aX:match("\n%s*%-%-%s*[Ff]eature:%s*([^\n]+)")
							local aZ = aX:match("%-%-%s*[Aa]bout:%s*([^\n]+)")
							local a0 = aY and aY:match("^%s*(.-)%s*$"):sub(1, 32) or nil
							if a0 == "" then
								a0 = nil
							end
							local a1 = aZ and aZ:match("^%s*(.-)%s*$"):sub(1, 100) or nil
							if a1 == "" then
								a1 = nil
							end
							return a0, a1
						end
						function aW.ScanCustomLuaScripts(aX, aY)
							if not aQ.SafeIsFolder(aX) then
								return 0
							end
							local aZ = 0
							for _, a0 in _ip(aQ.SafeListFiles(aX)) do
								if aZ >= 30 then
									break
								end
								local a1 = _ts(a0)
								if a1:sub(-4) == ".lua" or a1:sub(-5) == ".luau" then
									local a2 = aQ.SafeReadFile(a1)
									if type(a2) == "string" and #a2 > 0 then
										local a3, a4 = aW.ParseFeatureHeader(a2)
										if not a3 then
											a3 = a1:match("([^/\\]+)$") or a1
										end
										aZ += 1
										if type(aY) == "function" then
											_pc(aY, a3, a2, a4, _F, _T)
										end
									end
								end
							end
							return aZ
						end
						function aW.DecompileScript(aX)
							local aY, aZ
							if _tf(aX) == "Instance" then
								aY = aX
								aZ = aW.GetInstancePath(aX, game)
							else
								aY, aZ = aW.ResolveByPath(_ts(aX))
							end
							if not aY or not aY:IsA("LuaSourceContainer") then
								return _F, "No script at " .. _ts(aZ)
							end
							local a0 = aQ.Resolve("decompile")
							if type(a0) ~= "function" then
								return _F, "Executor does not support decompile"
							end
							local ok, a1 = _pc(a0, aY)
							if not ok or type(a1) ~= "string" or #a1 == 0 then
								return _F, "Couldn't read that script"
							end
							local a2 = a1:match("^%s*(.-)%s*$")
							if #a2 > 2500 then
								return _T, a2:sub(1, 2500) .. _sf("\n(cut here, %d characters in all)", #a2)
							end
							return _T, a2
						end
					end
					local aX = {}
					local aY = {}
					local aZ = {}
					local a0 = {}
					local a1 = {}
					do
						local a2 = 250
						local a3 = {
							MachineClick = {
								container = "ReplicatedStorage",
								method = "FireServer",
								args = {},
								cooldown = 0.08,
								category = "Training",
								description = "Triggers gym machine rep click when PlayerGui.Machines is open",
							},
							KenEatsOrder = {
								container = "ReplicatedStorage / InternalBus",
								method = "FireServer",
								args = { "{ [FoodName] = Quantity }" },
								cooldown = 0.50,
								category = "Food",
								description = "Places food delivery order for Double Patty, Cheese Kebab, or Sausage Kebab",
							},
							AutoEatConfigSet = {
								container = "ReplicatedStorage / InternalBus",
								method = "FireServer",
								args = { "{ Enabled = boolean, Hunger = number, Protein = number }" },
								cooldown = 0.25,
								category = "Food",
								description = "Syncs AutoEat hunger and protein thresholds",
							},
							RoadworkWaypointPush = {
								container = "ReplicatedStorage",
								method = "OnClientEvent",
								args = { "waypointPayload" },
								cooldown = 0.0,
								category = "Training",
								description = "Pushes active Roadwork waypoint updates to the client",
							},
							BuyButtonInteract = {
								container = "workspace.BuyButtons.<ItemName>",
								method = "ClickDetector / ProximityPrompt",
								args = { "buttonName" },
								cooldown = 0.25,
								category = "Shop",
								description = "Triggers ClickDetector or ProximityPrompt on a workspace.BuyButtons node",
							},
						}
						local function a4(a5)
							return _tf(a5) == "Instance"
								and (
									a5:IsA("RemoteEvent")
									or a5:IsA("RemoteFunction")
									or a5:IsA("UnreliableRemoteEvent")
									or a5:IsA("BindableEvent")
									or a5:IsA("BindableFunction")
								)
						end
						local function a5(a6, a7, a8, a9)
							if #aY >= a2 then
								_trm(aY, 1)
							end
							local a_ = {
								ts = aO(),
								dir = a6,
								name = _tf(a7) == "Instance" and a7.Name or _ts(a7),
								path = _tf(a7) == "Instance" and a7:GetFullName() or _ts(a7),
								method = a8,
								args = a9,
							}
							_tin(aY, a_)
							for _, cb in _ip(aZ) do
								_pc(cb, a_)
							end
						end
						function as.GetSignatures()
							return a3
						end
						function as.AddTrafficSpy(fn)
							if type(fn) == "function" then
								_tin(aZ, fn)
								return #aZ
							end
							return nil
						end
						function as.GetTrafficLog()
							return aY
						end
						function as.ClearTrafficLog()
							table.clear(aY)
						end
						function as.RegisterRemote(a6)
							if a4(a6) and type(a6.Name) == "string" and #a6.Name > 0 then
								aX[a6.Name] = a6
							end
						end
						function as.ScanRemotes()
							local a6 = {}
							if aA then
								for _, a7 in _ip(aA:GetDescendants()) do
									if a4(a7) then
										aX[a7.Name] = a7
										_tin(a6, a7)
									end
								end
							end
							if aI then
								local a7 = aI.Character
								if a7 then
									for _, a8 in _ip(a7:GetDescendants()) do
										if a4(a8) then
											if not aX[a8.Name] then
												aX[a8.Name] = a8
											end
											_tin(a6, a8)
										end
									end
								end
								local bp = aI:FindFirstChild("Backpack")
								if bp then
									for _, a8 in _ip(bp:GetDescendants()) do
										if a4(a8) then
											if not aX[a8.Name] then
												aX[a8.Name] = a8
											end
											_tin(a6, a8)
										end
									end
								end
							end
							return a6
						end
						function as.FindRemote(a6)
							if type(a6) ~= "string" or #a6 == 0 then
								return nil
							end
							local a7 = aX[a6]
							if a7 and _tf(a7) == "Instance" and a7.Parent and a7:IsDescendantOf(game) then
								return a7
							end
							if aA then
								local a8 = aA:FindFirstChild(a6, _T)
								if a4(a8) then
									aX[a6] = a8
									return a8
								end
							end
							if aH then
								local a8 = aH:FindFirstChild(a6, _T)
								if a4(a8) then
									aX[a6] = a8
									return a8
								end
							end
							if aI then
								local a8 = aI.Character
								if a8 then
									local a9 = a8:FindFirstChild(a6, _T)
									if a4(a9) then
										aX[a6] = a9
										return a9
									end
								end
								local bp = aI:FindFirstChild("Backpack")
								if bp then
									local a9 = bp:FindFirstChild(a6, _T)
									if a4(a9) then
										aX[a6] = a9
										return a9
									end
								end
							end
							return nil
						end
						function as.FindRemotesMatching(a6)
							local a7 = {}
							if type(a6) ~= "string" or #a6 == 0 then
								return a7
							end
							local a8 = a6:lower()
							as.ScanRemotes()
							for a9, a_ in _pr(aX) do
								if _tf(a_) == "Instance" and a_:IsDescendantOf(game) then
									if a9:lower():find(a8, 1, _T) then
										_tin(a7, a_)
									end
								end
							end
							return a7
						end
						function as.Dispatch(a6, ...)
							if not a4(a6) then
								return _F, nil
							end
							local a7 = table.pack(...)
							if al.RemoteSpyEnabled then
								local a8 = a6:IsA("RemoteFunction") and "InvokeServer"
									or a6:IsA("BindableEvent") and "Fire"
									or a6:IsA("BindableFunction") and "Invoke"
									or "FireServer"
								a5("OUT", a6, a8, a7)
							end
							if a6:IsA("RemoteEvent") or a6:IsA("UnreliableRemoteEvent") then
								local ok, a8 = aq("Remote:" .. a6.Name, a6.FireServer, a6, table.unpack(a7, 1, a7.n))
								return ok, a8
							elseif a6:IsA("RemoteFunction") then
								local ok, a8 = aq("RemoteFn:" .. a6.Name, function()
									return a6:InvokeServer(table.unpack(a7, 1, a7.n))
								end)
								return ok, a8
							elseif a6:IsA("BindableEvent") then
								local ok, a8 = aq("Bindable:" .. a6.Name, a6.Fire, a6, table.unpack(a7, 1, a7.n))
								return ok, a8
							elseif a6:IsA("BindableFunction") then
								local ok, a8 = aq("BindableFn:" .. a6.Name, function()
									return a6:Invoke(table.unpack(a7, 1, a7.n))
								end)
								return ok, a8
							end
							return _F, nil
						end
						function as.Fire(a6, ...)
							local a7 = as.FindRemote(a6)
							if not a7 then
								return _F, nil
							end
							return as.Dispatch(a7, ...)
						end
						function as.Invoke(a6, ...)
							local a7 = as.FindRemote(a6)
							if not a7 or not (a7:IsA("RemoteFunction") or a7:IsA("BindableFunction")) then
								return _F, nil
							end
							return as.Dispatch(a7, ...)
						end
						function as.FireRateLimited(a6, a7, ...)
							local a8 = aO()
							local a9 = a0[a6] or 0
							if (a8 - a9) < (_tn(a7) or 0.1) then
								return _F, "rate_limited"
							end
							a0[a6] = a8
							return as.Fire(a6, ...)
						end
						function as.GetOrCreateSignalBus(a6)
							if a1[a6] then
								return a1[a6]
							end
							local a7 = as.FindRemote(a6)
							if a7 and a7:IsA("BindableEvent") then
								a1[a6] = a7
								return a7
							end
							local a8 = {}
							local a9 = {
								Name = a6,
								Fire = function(_, ...)
									if al.RemoteSpyEnabled then
										a5("BUS_OUT", a6, "Fire", table.pack(...))
									end
									for _, fn in _ip(a8) do
										_pc(fn, ...)
									end
								end,
								Connect = function(_, fn)
									if type(fn) ~= "function" then
										return { Disconnect = function() end }
									end
									_tin(a8, fn)
									local a_ = _F
									return {
										Connected = _T,
										Disconnect = function(ba)
											if a_ then
												return
											end
											a_ = _T
											ba.Connected = _F
											for bc, bd in _ip(a8) do
												if bd == fn then
													_trm(a8, bc)
													break
												end
											end
										end,
									}
								end,
							}
							a1[a6] = a9
							return a9
						end
						function as.BindSignal(a6, fn)
							local a7 = as.FindRemote(a6)
							if a7 and (a7:IsA("RemoteEvent") or a7:IsA("UnreliableRemoteEvent")) then
								return aK("Signal_" .. a6, a7.OnClientEvent:Connect(fn))
							elseif a7 and a7:IsA("BindableEvent") then
								return aK("Signal_" .. a6, a7.Event:Connect(fn))
							end
							local a8 = as.GetOrCreateSignalBus(a6)
							return a8:Connect(fn)
						end
						function as.FireSignal(a6, ...)
							local a7 = as.FindRemote(a6)
							if a7 then
								return as.Dispatch(a7, ...)
							end
							local a8 = as.GetOrCreateSignalBus(a6)
							a8:Fire(...)
							return _T
						end
						function as.FireClickDetector(a6)
							if _tf(a6) ~= "Instance" then
								return _F
							end
							local cd = a6:IsA("ClickDetector") and a6 or a6:FindFirstChildWhichIsA("ClickDetector", _T)
							if not cd then
								return _F
							end
							local a7 = aQ.Resolve("fireclickdetector")
							if type(a7) ~= "function" then
								return _F
							end
							local ok = _pc(a7, cd)
							return ok
						end
						function as.FireProximityPrompt(a6)
							if _tf(a6) ~= "Instance" then
								return _F
							end
							local pp = a6:IsA("ProximityPrompt") and a6
								or a6:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not pp then
								return _F
							end
							local a7 = aQ.Resolve("fireproximityprompt")
							if type(a7) ~= "function" then
								return _F
							end
							local ok = _pc(a7, pp)
							return ok
						end
						function as.TouchPart(a6, a7)
							local a8 = aI and aI.Character
							local a9 = a8 and a8:FindFirstChild("HumanoidRootPart")
							if not a9 or _tf(a6) ~= "Instance" then
								return _F
							end
							local a_ = a6:IsA("BasePart") and a6 or a6:FindFirstChildWhichIsA("BasePart", _T)
							if not a_ then
								return _F
							end
							local ba = aQ.Resolve("firetouchinterest")
							if type(ba) ~= "function" then
								return _F
							end
							_pc(ba, a9, a_, 0)
							if a7 and a7 > 0 then
								_tkd(a7, function()
									if a9.Parent and a_.Parent then
										_pc(ba, a9, a_, 1)
									end
								end)
							else
								task.defer(function()
									if a9.Parent and a_.Parent then
										_pc(ba, a9, a_, 1)
									end
								end)
							end
							return _T
						end
						function as.TriggerInteractable(a6)
							if _tf(a6) ~= "Instance" then
								return _F
							end
							if as.FireClickDetector(a6) then
								return _T
							end
							if as.FireProximityPrompt(a6) then
								return _T
							end
							return as.TouchPart(a6, 0.05)
						end
						function as.SendMachineClick()
							local a6 = as.FireRateLimited("MachineClick", 0.08)
							if aF then
								_pc(function()
									aF:CaptureController()
									aF:ClickButton1(_v2(0, 0))
								end)
							end
							return a6
						end
						function as.SendBuyButton(a6)
							local a7 = _ts(a6 or ar("BuyTarget", ""))
							if #a7 == 0 or not aH then
								return _F
							end
							local a8 = aH:FindFirstChild("BuyButtons")
							if not a8 then
								return _F
							end
							local a9 = a8:FindFirstChild(a7)
							if not a9 then
								for _, a_ in _ip(a8:GetChildren()) do
									if a_.Name == a7 then
										a9 = a_
										break
									end
								end
							end
							if not a9 then
								return _F
							end
							if as.TriggerInteractable(a9) then
								a0["BuyButton:" .. a7] = aO()
								return _T
							end
							return _F
						end
						function as.SendKenEatsOrder(a6)
							local a7 = type(a6) == "table" and a6
								or {
									[_ts(ar("SelectedFood", "Double Patty"))] = _mx(
										1,
										_mf(_tn(ar("KENFoodOrderQty", 1)) or 1)
									),
								}
							local a8 = as.FindRemote("KenEatsOrder")
							if a8 then
								return as.Dispatch(a8, a7)
							end
							local a9 = _F
							for a_, ba in _pr(a7) do
								local bc = _mx(1, _mf(_tn(ba) or 1))
								for _ = 1, _mn(bc, 5) do
									if as.SendBuyButton(a_) then
										a9 = _T
									end
								end
							end
							as.FireSignal("KenEatsOrder", a7)
							return a9
						end
						function as.SendAutoEatConfig(a6, a7, a8)
							local a9 = {
								Enabled = a6 == _T,
								Hunger = _tn(a7) or _tn(ar("EatHunger", 65)) or 65,
								Protein = _tn(a8) or _tn(ar("EatProtein", 35)) or 35,
							}
							return as.FireSignal("AutoEatConfigSet", a9)
						end
						function as.SendCombatInput(a6, ...)
							local a7 = { "Combat", "Input", "Attack", "Melee", "Punch", "Block" }
							for _, a8 in _ip(a7) do
								local a9 = as.FindRemote(a8)
								if a9 then
									return as.Dispatch(a9, a6, ...)
								end
							end
							return _F
						end
						if aA then
							aK(
								"RemotesExt_RsAdded",
								aA.DescendantAdded:Connect(function(a6)
									if a4(a6) then
										as.RegisterRemote(a6)
									end
								end)
							)
						end
					end
					local a2 = {
						NamecallInstalled = _F,
						OrigNamecall = nil,
						FunctionHooks = {},
						DisabledConnections = {},
						RequireHooked = _F,
						OrigRequire = nil,
						RequireCache = {},
						BypassLogs = {},
						NamecallHandlers = {},
						BlockedKicks = 0,
						GCScanCache = {},
						LastGCScanAt = 0,
						WaypointConn = nil,
					}
					do
						local function a3(a4, a5)
							if #a2.BypassLogs >= 200 then
								_trm(a2.BypassLogs, 1)
							end
							_tin(a2.BypassLogs, _sf("[%.2f][%s] %s", aO(), _ts(a4), _ts(a5)))
						end
						function at.GetBypassLogs()
							return a2.BypassLogs
						end
						function at.ClearBypassLogs()
							table.clear(a2.BypassLogs)
						end
						function at.GetBlockedKicksCount()
							return a2.BlockedKicks
						end
						function at.CheckCallerSafe()
							local fn = aQ.Resolve("checkcaller")
							if type(fn) == "function" then
								local ok, a4 = _pc(fn)
								if ok then
									return a4 == _T
								end
							end
							return _F
						end
						function at.GetNamecallMethodSafe()
							local fn = aQ.Resolve("getnamecallmethod")
							if type(fn) == "function" then
								local ok, a4 = _pc(fn)
								if ok and type(a4) == "string" then
									return a4
								end
							end
							return ""
						end
						function at.WrapCClosure(fn)
							local a4 = aQ.Resolve("newcclosure")
							if type(a4) == "function" then
								local ok, a5 = _pc(a4, fn)
								if ok and type(a5) == "function" then
									return a5
								end
							end
							return fn
						end
						function at.RegisterNamecallHandler(a4, fn)
							if type(a4) == "string" and type(fn) == "function" then
								a2.NamecallHandlers[a4] = fn
							end
						end
						function at.UnregisterNamecallHandler(a4)
							a2.NamecallHandlers[a4] = nil
						end
						function at.InstallNamecallHook()
							if a2.NamecallInstalled then
								return _T
							end
							local a4 = aQ.Resolve("hookmetamethod")
							local a5 = aQ.Resolve("getnamecallmethod")
							if type(a4) ~= "function" or type(a5) ~= "function" then
								a3(
									"Namecall",
									"executor missing hookmetamethod/getnamecallmethod; using fallback hooks"
								)
								return _F
							end
							local a6 = aQ.Resolve("checkcaller")
							local a7 = nil
							local a8 = aR.CreateRequireWrapper().callback(function()
								aN("Anti Kick", "Blocked a kick", 3, "Info")
							end)
							local function a9(self, ...)
								local a_ = a5()
								local ba = type(a6) == "function" and a6() == _T
								if type(a_) == "string" then
									local bc = _slw(a_)
									if ar("AntiKick", _F) and not ba and self == aI then
										if bc == "kick" then
											a2.BlockedKicks += 1
											a3("AntiKick", "Blocked LocalPlayer:Kick() #" .. _ts(a2.BlockedKicks))
											a8()
											return nil
										end
									end
									if
										not ba
										and (bc == "fireserver" or bc == "invokeserver")
										and _tf(self) == "Instance"
									then
										local bd = { ... }
										local be = self.Name
										local bf = be:lower()
										local bh = _ts(bd[1] or ""):lower()
										if ar("KENRemoteSpy", _F) or al.RemoteSpyEnabled then
											local bi = as.GetTrafficLog()
											if #bi < 250 then
												_tin(
													bi,
													{
														ts = aO(),
														dir = "GAME_OUT",
														name = be,
														path = self:GetFullName(),
														method = a_,
														args = bd,
													}
												)
											end
										end
										if ar("KENStaminaHook", _F) then
											if
												bc == "fireserver" and (
													bf:find("stamina", 1, _T) or bf:find("fatigue", 1, _T)
												)
											then
												if bh:find("drain", 1, _T) or bh:find("consume", 1, _T) then
													a3("StaminaHook", "Suppressed stamina drain FireServer on " .. be)
													return nil
												end
											end
										end
									end
								end
								for _, bc in _pr(a2.NamecallHandlers) do
									local bd, be, r1, r2, r3 = _pc(bc, self, a_, ba, ...)
									if bd and be == _T then
										return r1, r2, r3
									end
								end
								return a7(self, ...)
							end
							local ok, a_ = _pc(a4, game, "__namecall", at.WrapCClosure(a9))
							if ok and type(a_) == "function" then
								a7 = a_
								a2.OrigNamecall = a_
								a2.NamecallInstalled = _T
								al.HookInstalled = _T
								a3("Namecall", "Installed unified __namecall hook")
								return _T
							end
							a3("Namecall", "Failed to install __namecall hook")
							return _F
						end
						function at.UninstallNamecallHook()
							if not a2.NamecallInstalled or not a2.OrigNamecall then
								return _F
							end
							local a4 = aQ.Resolve("hookmetamethod")
							if type(a4) == "function" then
								_pc(a4, game, "__namecall", a2.OrigNamecall)
							end
							a2.NamecallInstalled = _F
							a2.OrigNamecall = nil
							al.HookInstalled = _F
							a3("Namecall", "Restored original __namecall")
							return _T
						end
						function at.HookFunctionSafe(a4, a5, a6)
							if type(a5) ~= "function" or type(a6) ~= "function" then
								return _F, nil
							end
							if a2.FunctionHooks[a4] then
								return _T, a2.FunctionHooks[a4].orig
							end
							local hf = aQ.Resolve("hookfunction")
							if type(hf) ~= "function" then
								return _F, nil
							end
							local a7 = at.WrapCClosure(a6)
							local ok, a8 = _pc(hf, a5, a7)
							if ok and type(a8) == "function" then
								a2.FunctionHooks[a4] = { target = a5, orig = a8, replacement = a7 }
								a3("HookFn", "Hooked " .. _ts(a4))
								return _T, a8
							end
							return _F, nil
						end
						function at.RestoreFunctionSafe(a4)
							local a5 = a2.FunctionHooks[a4]
							if not a5 then
								return _F
							end
							local a6 = aQ.Resolve("restorefunction")
							local hf = aQ.Resolve("hookfunction")
							if type(a6) == "function" then
								_pc(a6, a5.target)
							elseif type(hf) == "function" and type(a5.orig) == "function" then
								_pc(hf, a5.target, a5.orig)
							end
							a2.FunctionHooks[a4] = nil
							a3("HookFn", "Restored " .. _ts(a4))
							return _T
						end
						function at.RestoreAllFunctionHooks()
							local a4 = {}
							for k in _pr(a2.FunctionHooks) do
								_tin(a4, k)
							end
							for _, k in _ip(a4) do
								at.RestoreFunctionSafe(k)
							end
						end
						function at.InstallKickMethodHook()
							if not aI or type(aI.Kick) ~= "function" then
								return _F
							end
							local a4 = aI.Kick
							local ok, a5 = at.HookFunctionSafe("LocalPlayer_Kick", a4, function(self, ...)
								if ar("AntiKick", _F) and self == aI then
									a2.BlockedKicks += 1
									a3("AntiKick", "Blocked direct Kick() invocation")
									aN("Anti Kick", "Blocked a kick", 3, "Info")
									return nil
								end
								local a6 = a2.FunctionHooks["LocalPlayer_Kick"]
								if a6 and type(a6.orig) == "function" then
									return a6.orig(self, ...)
								end
								return nil
							end)
							return ok, a5
						end
						function at.ScanGC(a4, a5)
							local a6 = aQ.Resolve("getgc")
							if type(a6) ~= "function" or type(a4) ~= "function" then
								return {}
							end
							local ok, a7 = _pc(a6, _T)
							if not ok or type(a7) ~= "table" then
								return {}
							end
							local a8 = _tn(a5) or 32
							local a9 = {}
							for i = 1, #a7 do
								local a_ = a7[i]
								local ba, bc = _pc(a4, a_)
								if ba and bc == _T then
									_tin(a9, a_)
									if #a9 >= a8 then
										break
									end
								end
							end
							return a9
						end
						function at.ScanGCKenTables(a4)
							local a5 = aO()
							if not a4 and (a5 - a2.LastGCScanAt) < 2.5 and #a2.GCScanCache > 0 then
								return a2.GCScanCache
							end
							a2.LastGCScanAt = a5
							local a6 = {
								"Hunger",
								"Protein",
								"Stamina",
								"Energy",
								"Fatigue",
								"Agility",
								"Strength",
								"Durability",
								"Endurance",
								"Roadwork",
								"Money",
								"Cash",
								"Yen",
								"Blocking",
								"Stunned",
							}
							local a7 = {}
							local a8 = at.ScanGC(function(a9)
								if type(a9) ~= "table" then
									return _F
								end
								local a_ = 0
								for _, k in _ip(a6) do
									if _rg(a9, k) ~= nil then
										a_ += 1
										if a_ >= 2 then
											return _T
										end
									end
								end
								return _F
							end, 16)
							for _, a9 in _ip(a8) do
								local a_ = {}
								for _, k in _ip(a6) do
									if _rg(a9, k) ~= nil then
										_tin(a_, k)
									end
								end
								_tin(a7, { tableRef = a9, keys = a_ })
							end
							a2.GCScanCache = a7
							return a7
						end
						function at.DisableConnections(a4, a5)
							local a6 = aQ.Resolve("getconnections")
							if type(a6) ~= "function" or a5 == nil then
								return 0
							end
							local ok, a7 = _pc(a6, a5)
							if not ok or type(a7) ~= "table" then
								return 0
							end
							a2.DisabledConnections[a4] = a2.DisabledConnections[a4] or {}
							local a8 = 0
							for _, a9 in _ip(a7) do
								if a9 and type(a9.Disable) == "function" then
									local a_ = _pc(function()
										a9:Disable()
									end)
									if a_ then
										_tin(a2.DisabledConnections[a4], a9)
										a8 += 1
									end
								end
							end
							if a8 > 0 then
								a3("Connections", _sf("Disabled %d connection(s) for %s", a8, _ts(a4)))
							end
							return a8
						end
						function at.RestoreConnections(a4)
							local a5 = a2.DisabledConnections[a4]
							if not a5 then
								return 0
							end
							local a6 = 0
							for _, a7 in _ip(a5) do
								if a7 and type(a7.Enable) == "function" then
									local a8 = _pc(function()
										a7:Enable()
									end)
									if a8 then
										a6 += 1
									end
								end
							end
							a2.DisabledConnections[a4] = nil
							return a6
						end
						function at.RestoreAllConnections()
							local a4 = {}
							for a5 in _pr(a2.DisabledConnections) do
								_tin(a4, a5)
							end
							for _, a5 in _ip(a4) do
								at.RestoreConnections(a5)
							end
						end
						function at.DisableIdleKickConnections()
							if not aI then
								return 0
							end
							local a4, a5 = _pc(function()
								return aI.Idled
							end)
							if not a4 or not a5 then
								return 0
							end
							return at.DisableConnections("LocalPlayer_Idled", a5)
						end
						function at.SafeRequire(a4)
							if _tf(a4) ~= "Instance" or not a4:IsA("ModuleScript") then
								return _F, nil
							end
							if a2.RequireCache[a4] ~= nil then
								return _T, a2.RequireCache[a4]
							end
							local a5 = aR.CreateRequireWrapper(av("require"))
							local ok, a6 = _pc(a5.require, a4)
							if ok and a6 ~= nil then
								a2.RequireCache[a4] = a6
								return _T, a6
							end
							local a7, a8 = _pc(require, a4)
							if a7 then
								a2.RequireCache[a4] = a8
								return _T, a8
							end
							return _F, a8
						end
						function at.FindAndRequireModule(a4)
							local a5 = _ts(a4 or ""):lower()
							if #a5 == 0 then
								return nil, nil
							end
							local a6 = {}
							if aA then
								_tin(a6, aA)
							end
							if aI then
								local ps = aI:FindFirstChild("PlayerScripts")
								if ps then
									_tin(a6, ps)
								end
							end
							for _, a7 in _ip(a6) do
								for _, a8 in _ip(a7:GetDescendants()) do
									if a8:IsA("ModuleScript") and a8.Name:lower():find(a5, 1, _T) then
										local ok, a9 = at.SafeRequire(a8)
										if ok then
											return a8, a9
										end
									end
								end
							end
							return nil, nil
						end
						function at.InstallRequireHook(a4)
							if a2.RequireHooked then
								return _T
							end
							local a5 = av("require")
							if type(a5) ~= "function" then
								return _F
							end
							local ok, a6 = at.HookFunctionSafe("GlobalRequire", a5, function(a7, ...)
								if type(a4) == "function" then
									local a8, a9 = a4(a7, ...)
									if a8 == _T then
										return a9
									end
								end
								return a2.OrigRequire(a7, ...)
							end)
							if ok and a6 then
								a2.OrigRequire = a6
								a2.RequireHooked = _T
								return _T
							end
							return _F
						end
						function at.BindRoadworkWaypointListener(a4)
							if a2.WaypointConn then
								_pc(function()
									a2.WaypointConn:Disconnect()
								end)
								a2.WaypointConn = nil
							end
							a2.WaypointConn = as.BindSignal("RoadworkWaypointPush", function(...)
								if type(a4) == "function" then
									aq("RoadworkWaypointPush", a4, ...)
								end
							end)
							return a2.WaypointConn
						end
						function at.InstallAllCoreHooks()
							local a4 = at.InstallNamecallHook()
							if not a4 then
								at.InstallKickMethodHook()
							end
							return a4
						end
					end
					local a3 = {}
					local a4 = {}
					local a5 = {}
					do
						function a3.GetCharacter(a6)
							local a7 = a6 or aI
							if not a7 or _tf(a7) ~= "Instance" then
								return nil
							end
							return a7.Character
						end
						function a3.GetRoot(a6)
							local a7 = a3.GetCharacter(a6)
							if not a7 then
								return nil
							end
							return a7:FindFirstChild("HumanoidRootPart")
						end
						function a3.GetHumanoid(a6)
							local a7 = a3.GetCharacter(a6)
							if not a7 then
								return nil
							end
							return a7:FindFirstChildOfClass("Humanoid")
						end
						function a3.GetAnimator(a6)
							local a7 = a3.GetHumanoid(a6)
							if not a7 then
								return nil
							end
							return a7:FindFirstChildOfClass("Animator")
						end
						function a3.GetBackpack()
							if not aI then
								return nil
							end
							return aI:FindFirstChild("Backpack") or aI:FindFirstChildOfClass("Backpack")
						end
						function a3.GetPlayerGui()
							if not aI then
								return nil
							end
							return aI:FindFirstChild("PlayerGui") or aI:FindFirstChildOfClass("PlayerGui")
						end
						function a3.WatchCharacter(a6)
							if not aI or type(a6) ~= "function" then
								return nil
							end
							if aI.Character then
								_tks(aq, "WatchCharInit", a6, aI.Character)
							end
							return aK(
								"WatchCharacter",
								aI.CharacterAdded:Connect(function(a7)
									if S.Unloaded or (ai and ai.Unloaded) then
										return
									end
									aq("WatchCharAdded", a6, a7)
								end)
							)
						end
						function a3.WatchLocalChatted(a6)
							if not aI or type(a6) ~= "function" then
								return nil
							end
							local a7, a8 = _pc(function()
								return aI.Chatted
							end)
							if not a7 or not a8 then
								return nil
							end
							return aK(
								"LocalChatted",
								a8:Connect(function(a9, a_)
									if S.Unloaded or (ai and ai.Unloaded) then
										return
									end
									aq("LocalChatted", a6, a9, a_)
								end)
							)
						end
						function a3.ListOwnedTools()
							local a6 = {}
							local a7 = {}
							local a8 = a3.GetCharacter(aI)
							local bp = a3.GetBackpack()
							for _, a9 in _ip({ a8, bp }) do
								if a9 then
									for _, a_ in _ip(a9:GetChildren()) do
										if a_:IsA("Tool") and not a7[a_] then
											a7[a_] = _T
											_tin(a6, a_)
										end
									end
								end
							end
							return a6
						end
						function a3.FindToolByName(a6)
							if type(a6) ~= "string" or #a6 == 0 then
								return nil
							end
							local a7 = a6:lower()
							local a8 = a3.GetCharacter(aI)
							local bp = a3.GetBackpack()
							for _, a9 in _ip({ a8, bp }) do
								if a9 then
									local a_ = a9:FindFirstChild(a6)
									if a_ and a_:IsA("Tool") then
										return a_
									end
									for _, ba in _ip(a9:GetChildren()) do
										if ba:IsA("Tool") and ba.Name:lower():find(a7, 1, _T) then
											return ba
										end
									end
								end
							end
							return nil
						end
						function a3.FindRoadworkTool()
							return a3.FindToolByName("Roadwork")
						end
						function a3.FindFoodTool(a6)
							local a7 = a3.GetCharacter(aI)
							local bp = a3.GetBackpack()
							if type(a6) == "string" and #a6 > 0 then
								for _, a8 in _ip({ a7, bp }) do
									if a8 then
										local a9 = a8:FindFirstChild(a6)
										if a9 and a9:IsA("Tool") then
											return a9
										end
									end
								end
							end
							for _, a8 in _ip({ a7, bp }) do
								if a8 then
									for _, a9 in _ip(a8:GetChildren()) do
										if a9:IsA("Tool") and ao[a9.Name] then
											return a9
										end
									end
								end
							end
							return nil
						end
						function a3.FindCombatTool()
							local a6 = a3.GetCharacter(aI)
							local bp = a3.GetBackpack()
							local a7 =
								{ "Combat", "Fists", "Punch", "Style", "Strike", "Boxing", "Karate", "Muay Thai" }
							for _, a8 in _ip(a7) do
								for _, a9 in _ip({ a6, bp }) do
									if a9 then
										for _, a_ in _ip(a9:GetChildren()) do
											if a_:IsA("Tool") and not ao[a_.Name] and a_.Name ~= "Roadwork" then
												if a_.Name:lower():find(a8:lower(), 1, _T) then
													return a_
												end
											end
										end
									end
								end
							end
							for _, a8 in _ip({ a6, bp }) do
								if a8 then
									for _, a9 in _ip(a8:GetChildren()) do
										if a9:IsA("Tool") and not ao[a9.Name] and a9.Name ~= "Roadwork" then
											if a9:GetAttribute("CombatTool") or a9:GetAttribute("SkillTool") then
												return a9
											end
										end
									end
								end
							end
							return nil
						end
						function a3.EquipToolSafe(a6)
							if _tf(a6) ~= "Instance" or not a6:IsA("Tool") then
								return _F
							end
							local a7 = a3.GetCharacter(aI)
							local a8 = a3.GetHumanoid(aI)
							if not a7 or not a8 or a8.Health <= 0 then
								return _F
							end
							if a6.Parent == a7 then
								return _T
							end
							local ok = _pc(a8.EquipTool, a8, a6)
							return ok and a6.Parent == a7
						end
						function a3.IsNearbyEnemyAttacking(a6, a7)
							local a8 = a3.GetRoot(aI)
							if not a8 then
								return _F, nil
							end
							local a9 = _tn(a6) or 14
							local a_ = _tn(a7) or 0.02
							local ba = a3.GetCharacter(aI)
							local function bc(bd)
								if _tf(bd) ~= "Instance" or not bd:IsA("Model") or bd == ba then
									return _F, nil
								end
								local be = bd:FindFirstChild("HumanoidRootPart")
								local bf = bd:FindFirstChildOfClass("Humanoid")
								if not be or not bf or bf.Health <= 0 then
									return _F, nil
								end
								if (be.Position - a8.Position).Magnitude > a9 then
									return _F, nil
								end
								local bh = bf:FindFirstChildOfClass("Animator")
								if bh then
									for _, bi in _ip(bh:GetPlayingAnimationTracks()) do
										if bi.Animation and bi.TimePosition >= a_ then
											local bj = (bi.Name or ""):lower()
											if
												bj:find("attack", 1, _T)
												or bj:find("punch", 1, _T)
												or bj:find("kick", 1, _T)
												or bj:find("swing", 1, _T)
												or bj:find("heavy", 1, _T)
												or bi.Priority == Enum.AnimationPriority.Action
												or bi.Priority == Enum.AnimationPriority.Action2
											then
												return _T, bd, bi
											end
										end
									end
								end
								return _F, nil
							end
							if az then
								for _, bd in _ip(az:GetPlayers()) do
									if bd ~= aI and bd.Character then
										local be, bf, bh = bc(bd.Character)
										if be then
											return _T, bf, bh
										end
									end
								end
							end
							if aH then
								for _, bd in _ip({ "Entities", "NPCs", "Trainers" }) do
									local be = aH:FindFirstChild(bd)
									if be then
										for _, bf in _ip(be:GetChildren()) do
											local bh, bi, bj = bc(bf)
											if bh then
												return _T, bi, bj
											end
										end
									end
								end
							end
							return _F, nil
						end
						local function a6(a7)
							local a8 = a3.GetPlayerGui()
							if not a8 then
								return nil
							end
							for _, a9 in _ip(a8:GetDescendants()) do
								local a_ = a9.Name:lower()
								local ba = _F
								for _, kw in _ip(a7) do
									if a_:find(kw, 1, _T) then
										ba = _T
										break
									end
								end
								if ba then
									if a9:IsA("ValueBase") and _tn(a9.Value) then
										return _tn(a9.Value)
									elseif a9:IsA("TextLabel") and type(a9.Text) == "string" then
										local bc, bd = a9.Text:match("(%d+%.?%d*)%s*/%s*(%d+%.?%d*)")
										if bc and bd and _tn(bd) and _tn(bd) > 0 then
											return (_tn(bc) / _tn(bd)) * 100
										end
										local be = a9.Text:match("(%d+%.?%d*)%s*%%")
										if be and _tn(be) then
											return _tn(be)
										end
									elseif a9:IsA("Frame") and a9.Size then
										if
											a9.Size.X.Scale > 0
											and a9.Size.X.Scale <= 1.05
											and a9.Name:lower():find("bar", 1, _T)
										then
											return _mc(a9.Size.X.Scale * 100, 0, 100)
										end
									end
								end
							end
							return nil
						end
						function a4.Read(a7, a8)
							if not aI then
								return a8
							end
							local a9 = aI:GetAttribute(a7)
							if a9 ~= nil then
								return a9
							end
							local a_ = a3.GetCharacter(aI)
							if a_ then
								local ba = a_:GetAttribute(a7)
								if ba ~= nil then
									return ba
								end
							end
							for _, ba in _ip({ "leaderstats", "Data", "Stats", "Values", "PlayerData" }) do
								local f = aI:FindFirstChild(ba)
								if f then
									local bc = f:FindFirstChild(a7, _T)
									if bc and bc:IsA("ValueBase") then
										return bc.Value
									end
								end
							end
							local ba = at.ScanGCKenTables(_F)
							for _, bc in _ip(ba) do
								local v = _rg(bc.tableRef, a7)
								if v ~= nil then
									return v
								end
							end
							return a8
						end
						function a4.GetHunger()
							local a7 = _tn(a4.Read("Hunger", nil))
							if a7 ~= nil then
								return _mc(a7, 0, 100)
							end
							local a8 = a6({ "hunger", "food" })
							if a8 ~= nil then
								return _mc(a8, 0, 100)
							end
							return 100
						end
						function a4.GetProtein()
							local a7 = _tn(a4.Read("Protein", nil))
							if a7 ~= nil then
								return _mc(a7, 0, 100)
							end
							local a8 = a6({ "protein" })
							if a8 ~= nil then
								return _mc(a8, 0, 100)
							end
							return 100
						end
						function a4.GetStamina()
							local a7 = _tn(a4.Read("Stamina", a4.Read("Energy", nil)))
							if a7 ~= nil then
								local a8 = _tn(a4.Read("MaxStamina", a4.Read("MaxEnergy", 100))) or 100
								if a8 > 0 and a7 > 100 then
									return _mc((a7 / a8) * 100, 0, 100)
								end
								return _mc(a7, 0, 100)
							end
							local a8 = a6({ "stamina", "energy" })
							if a8 ~= nil then
								return _mc(a8, 0, 100)
							end
							return 100
						end
						function a4.GetFatigue()
							return _tn(a4.Read("Fatigue", 0)) or 0
						end
						function a4.GetCash()
							return _tn(a4.Read("Money", a4.Read("Cash", a4.Read("Yen", 0)))) or 0
						end
						function a4.GetSnapshot()
							return {
								Hunger = a4.GetHunger(),
								Protein = a4.GetProtein(),
								Stamina = a4.GetStamina(),
								Fatigue = a4.GetFatigue(),
								Cash = a4.GetCash(),
								Strength = _tn(a4.Read("Strength", 0)) or 0,
								Agility = _tn(a4.Read("Agility", 0)) or 0,
								Durability = _tn(a4.Read("Durability", a4.Read("Endurance", 0))) or 0,
							}
						end
						function a4.FormatSummaryLines()
							local a7 = a4.GetSnapshot()
							return {
								_sf("Hunger: %.0f%%   |   Protein: %.0f%%", a7.Hunger, a7.Protein),
								_sf("Stamina: %.0f%%   |   Fatigue: %.0f", a7.Stamina, a7.Fatigue),
								_sf(
									"Strength: %.1f   |   Agility: %.1f   |   Durability: %.1f",
									a7.Strength,
									a7.Agility,
									a7.Durability
								),
								_sf("Money: %.0f", a7.Cash),
							}
						end
						function a5.GetMachinesGui()
							local a7 = a3.GetPlayerGui()
							if not a7 then
								return nil
							end
							return a7:FindFirstChild("Machines")
						end
						function a5.IsMachinesOpen()
							local a7 = a5.GetMachinesGui()
							if a7 and a7:IsA("ScreenGui") then
								return a7.Enabled == _T
							end
							return _F
						end
						function a5.FindRoadworkBuyButton()
							if not aH then
								return nil
							end
							local a7 = aH:FindFirstChild("BuyButtons")
							if not a7 then
								return nil
							end
							for _, a8 in _ip(a7:GetChildren()) do
								if a8.Name == "Roadwork" then
									return a8
								end
							end
							return nil
						end
						function a5.ListBuyButtons()
							local a7 = {}
							if aH then
								local a8 = aH:FindFirstChild("BuyButtons")
								if a8 then
									for _, a9 in _ip(a8:GetChildren()) do
										_tin(a7, a9.Name)
									end
								end
							end
							table.sort(a7)
							return a7
						end
						function a5.ListNPCsAndTrainers()
							local a7 = {}
							if aH then
								for _, a8 in _ip({ "NPCs", "Trainers" }) do
									local a9 = aH:FindFirstChild(a8)
									if a9 then
										for _, a_ in _ip(a9:GetChildren()) do
											if a_:IsA("Model") then
												_tin(a7, a_.Name)
											end
										end
									end
								end
							end
							table.sort(a7)
							return a7
						end
						function a5.FindNearestSparTarget(a7, a8)
							local a9 = a3.GetRoot(aI)
							local a_ = a3.GetCharacter(aI)
							if not a9 then
								return nil, nil
							end
							local ba = _tn(a7) or 45
							local bc = _ts(a8 or "Nearest Entity")
							if bc == "Selected NPCTarget" and aH then
								local bd = _ts(ar("NPCTarget", ""))
								if #bd > 0 then
									for _, be in _ip({ "NPCs", "Trainers", "Entities" }) do
										local bf = aH:FindFirstChild(be)
										local bh = bf and bf:FindFirstChild(bd)
										if bh and bh:IsA("Model") then
											local bi = bh:FindFirstChildOfClass("Humanoid")
											local bj = bh:FindFirstChild("HumanoidRootPart") or bh.PrimaryPart
											if bi and bi.Health > 0 and bj then
												return bh, (bj.Position - a9.Position).Magnitude
											end
										end
									end
								end
							end
							local bd = {}
							if bc == "Nearest Player" and az then
								for _, be in _ip(az:GetPlayers()) do
									if be ~= aI and be.Character then
										_tin(bd, be.Character)
									end
								end
							elseif bc == "Nearest Trainer/NPC" and aH then
								for _, be in _ip({ "NPCs", "Trainers" }) do
									local bf = aH:FindFirstChild(be)
									if bf then
										for _, m in _ip(bf:GetChildren()) do
											_tin(bd, m)
										end
									end
								end
							elseif aH then
								local be = aH:FindFirstChild("Entities")
								if be then
									for _, m in _ip(be:GetChildren()) do
										_tin(bd, m)
									end
								end
								for _, bf in _ip({ "NPCs", "Trainers" }) do
									local bh = aH:FindFirstChild(bf)
									if bh then
										for _, m in _ip(bh:GetChildren()) do
											_tin(bd, m)
										end
									end
								end
							end
							local be = nil
							local bf = ba
							for _, bh in _ip(bd) do
								if _tf(bh) == "Instance" and bh:IsA("Model") and bh ~= a_ then
									local bi = bh:FindFirstChildOfClass("Humanoid")
									local bj = bh:FindFirstChild("HumanoidRootPart")
										or bh.PrimaryPart
										or bh:FindFirstChildWhichIsA("BasePart", _T)
									if bi and bi.Health > 0 and bj then
										local bk = (bj.Position - a9.Position).Magnitude
										if bk < bf then
											bf = bk
											be = bh
										end
									end
								end
							end
							return be, be and bf or nil
						end
						function a5.FormatDuration(a7)
							local s = _mx(0, _mf(_tn(a7) or 0))
							if s < 60 then
								return _ts(s) .. "s"
							elseif s < 3600 then
								return _sf("%dm %02ds", _mf(s / 60), s % 60)
							end
							return _sf("%dh %02dm", _mf(s / 3600), _mf((s % 3600) / 60))
						end
						function a5.IsPointInsideGui(a7, a8)
							if _tf(a7) ~= "Instance" or not a8 then
								return _F
							end
							local a9 = a7.AbsolutePosition
							local a_ = a7.AbsoluteSize
							return a8.X >= a9.X and a8.X <= (a9.X + a_.X) and a8.Y >= a9.Y and a8.Y <= (a9.Y + a_.Y)
						end
						function a5.ApplyGhostVisibility(a7, a8)
							if _tf(a7) ~= "Instance" then
								return _F
							end
							for _, a9 in _ip(a7:GetDescendants()) do
								if a9:IsA("BasePart") or a9:IsA("Decal") then
									if a8 then
										if a9:GetAttribute("_kenOrigTrans") == nil then
											a9:SetAttribute("_kenOrigTrans", a9.Transparency)
										end
										a9.Transparency = 1
									else
										local a_ = a9:GetAttribute("_kenOrigTrans")
										if a_ ~= nil then
											a9.Transparency = a_
											a9:SetAttribute("_kenOrigTrans", nil)
										end
									end
								end
							end
							return _T
						end
					end
					local a6 = {
						PausedForStamina = _F,
						PausedForHunger = _F,
						PauseReason = "None",
						LastClickAt = 0,
						LastMachineAt = 0,
						LastRoadworkAt = 0,
						LastWaypointAt = 0,
						LastEatAt = 0,
						LastOrderAt = 0,
						LastSparAt = 0,
						LastBlockAt = 0,
						LastGuardCheckAt = 0,
						ActiveWaypointPos = nil,
						ActiveWaypointUpdatedAt = 0,
						WaypointHistory = {},
						ClickCount = 0,
						MachineCount = 0,
						RoadworkCount = 0,
						EatCount = 0,
						OrderCount = 0,
						SparHitCount = 0,
						SparBlockCount = 0,
						SessionStartedAt = aO(),
					}
					do
						au.State = a6
						function au.SyncAutoEatGlobals()
							local a7 = aP()
							local a8 = ar("AutoEatFood", _F) == _T
							local a9 = ar("KENAutoOrderFood", _F) == _T
							a7._ZH_autoEat = a8
							a7._ZH_autoOrder = a9
							if a8 then
								as.SendAutoEatConfig(_T, ar("EatHunger", 65), ar("EatProtein", 35))
							end
						end
						function au.CheckStaminaGuard()
							if not ar("KENStaminaGuard", _F) then
								a6.PausedForStamina = _F
								return _F
							end
							local a7 = a4.GetStamina()
							local a8 = _tn(ar("KENMinStamina", 20)) or 20
							local a9 = _mx(a8 + 10, _tn(ar("KENResumeStamina", 65)) or 65)
							if a6.PausedForStamina then
								if a7 >= a9 then
									a6.PausedForStamina = _F
								end
							else
								if a7 <= a8 then
									a6.PausedForStamina = _T
								end
							end
							return a6.PausedForStamina
						end
						function au.CheckHungerGuard()
							if not ar("KENHungerGuard", _F) then
								a6.PausedForHunger = _F
								return _F
							end
							local a7 = a4.GetHunger()
							local a8 = _tn(ar("EatHunger", 65)) or 65
							local a9 = _mn(98, a8 + 15)
							if a6.PausedForHunger then
								if a7 >= a9 then
									a6.PausedForHunger = _F
								end
							else
								if a7 <= _mx(10, a8 - 10) then
									a6.PausedForHunger = _T
								end
							end
							return a6.PausedForHunger
						end
						function au.IsTrainingPaused()
							local a7 = aO()
							if (a7 - a6.LastGuardCheckAt) >= 0.25 then
								a6.LastGuardCheckAt = a7
								au.CheckStaminaGuard()
								au.CheckHungerGuard()
							end
							if a6.PausedForHunger then
								a6.PauseReason = "Low Hunger"
								return _T, "Low Hunger"
							end
							if a6.PausedForStamina then
								a6.PauseReason = "Low Stamina"
								return _T, "Low Stamina"
							end
							a6.PauseReason = "None"
							return _F, "None"
						end
						function au.EquipTrainingTool()
							if not ar("KENAutoEquipTool", _F) then
								return nil
							end
							local a7 = _ts(ar("KENTrainingToolName", "Pushup"))
							local a8 = a3.FindToolByName(a7)
							if not a8 then
								for _, t in _ip(a3.ListOwnedTools()) do
									if not ao[t.Name] then
										a8 = t
										break
									end
								end
							end
							if a8 then
								a3.EquipToolSafe(a8)
							end
							return a8
						end
						function au.HasFoodInInventory()
							return a3.FindFoodTool(ar("SelectedFood", "Double Patty")) ~= nil
						end
						function au.StepAutoOrder()
							if not ar("KENAutoOrderFood", _F) then
								return _F
							end
							local a7 = aO()
							if (a7 - a6.LastOrderAt) < 3.0 then
								return _F
							end
							if au.HasFoodInInventory() then
								return _F
							end
							a6.LastOrderAt = a7
							local a8 = _ts(ar("SelectedFood", "Double Patty"))
							local a9 = _mx(1, _mf(_tn(ar("KENFoodOrderQty", 1)) or 1))
							local a_ = as.SendKenEatsOrder({ [a8] = a9 })
							if a_ then
								a6.OrderCount += 1
							end
							return a_
						end
						function au.StepAutoEat()
							if not ar("AutoEatFood", _F) then
								return _F
							end
							local a7 = aO()
							if (a7 - a6.LastEatAt) < 2.0 then
								return _F
							end
							local a8 = a4.GetHunger()
							local a9 = a4.GetProtein()
							local a_ = _tn(ar("EatHunger", 65)) or 65
							local ba = _tn(ar("EatProtein", 35)) or 35
							if ar("KENHungerGuard", _F) and a8 > a_ and a9 > ba then
								return _F
							end
							local bc = _ts(ar("SelectedFood", "Double Patty"))
							local bd = a3.FindFoodTool(bc)
							if bd then
								a6.LastEatAt = a7
								if a3.EquipToolSafe(bd) then
									local ok = _pc(bd.Activate, bd)
									if ok then
										a6.EatCount += 1
										return _T
									end
								end
							else
								au.StepAutoOrder()
							end
							return _F
						end
						function au.RecordWaypoint(a7)
							local a8 = nil
							if _tf(a7) == "Vector3" then
								a8 = a7
							elseif _tf(a7) == "CFrame" then
								a8 = a7.Position
							elseif _tf(a7) == "Instance" then
								local p = a7:IsA("BasePart") and a7 or a7:FindFirstChildWhichIsA("BasePart", _T)
								if p then
									a8 = p.Position
								end
							elseif type(a7) == "table" then
								if _tf(a7.Position) == "Vector3" then
									a8 = a7.Position
								elseif _tf(a7.CFrame) == "CFrame" then
									a8 = a7.CFrame.Position
								elseif _tn(a7.X) and _tn(a7.Y) and _tn(a7.Z) then
									a8 = _vn(_tn(a7.X), _tn(a7.Y), _tn(a7.Z))
								end
							end
							if a8 then
								a6.ActiveWaypointPos = a8
								a6.ActiveWaypointUpdatedAt = aO()
								_tin(a6.WaypointHistory, { ts = a6.ActiveWaypointUpdatedAt, pos = a8 })
								if #a6.WaypointHistory > 25 then
									_trm(a6.WaypointHistory, 1)
								end
							end
						end
						function au.FindActiveRoadworkWaypoint()
							local a7 = aO()
							if a6.ActiveWaypointPos and (a7 - a6.ActiveWaypointUpdatedAt) < 12 then
								return a6.ActiveWaypointPos
							end
							local a8 = a3.GetPlayerGui()
							if a8 then
								for _, a9 in _ip(a8:GetDescendants()) do
									if a9:IsA("BillboardGui") and a9.Enabled and a9.Adornee then
										local a_ = a9.Adornee.Name:lower()
										if
											a_:find("waypoint", 1, _T)
											or a_:find("roadwork", 1, _T)
											or a_:find("marker", 1, _T)
										then
											local p = a9.Adornee:IsA("BasePart") and a9.Adornee
												or a9.Adornee:FindFirstChildWhichIsA("BasePart", _T)
											if p then
												return p.Position
											end
										end
									end
								end
							end
							if aH then
								for _, a9 in _ip({ "RoadworkWaypoints", "Waypoints", "Roadwork" }) do
									local f = aH:FindFirstChild(a9)
									if f then
										for _, a_ in _ip(f:GetDescendants()) do
											if a_:IsA("BasePart") and a_.Transparency < 0.95 then
												return a_.Position
											end
										end
									end
								end
							end
							return nil
						end
						function au.StepAutoClick()
							if not ar("AutoClick", _F) then
								return _F
							end
							local a7 = au.IsTrainingPaused()
							if a7 then
								return _F
							end
							local a8 = aO()
							local a9 = _mx(_tn(ar("ClickInterval", 0.25)) or 0.25, 0.05)
							if (a8 - a6.LastClickAt) < a9 then
								return _F
							end
							a6.LastClickAt = a8
							au.EquipTrainingTool()
							local a_ = a3.GetCharacter(aI)
							local ba = a_ and a_:FindFirstChildOfClass("Tool")
							if ba and not ao[ba.Name] then
								_pc(ba.Activate, ba)
							end
							if aF then
								_pc(function()
									aF:CaptureController()
									aF:ClickButton1(_v2(0, 0))
								end)
							end
							a6.ClickCount += 1
							return _T
						end
						function au.StepAutoMachines()
							if not ar("AutoMachines", _F) then
								return _F
							end
							local a7 = au.IsTrainingPaused()
							if a7 then
								return _F
							end
							if not a5.IsMachinesOpen() then
								return _F
							end
							local a8 = aO()
							if (a8 - a6.LastMachineAt) < 0.28 then
								return _F
							end
							a6.LastMachineAt = a8
							as.SendMachineClick()
							a6.MachineCount += 1
							return _T
						end
						function au.StepAutoRoadwork()
							if not ar("AutoRoadwork", _F) then
								return _F
							end
							local a7 = au.IsTrainingPaused()
							if a7 then
								return _F
							end
							local a8 = aO()
							if (a8 - a6.LastRoadworkAt) >= 1.0 then
								a6.LastRoadworkAt = a8
								local a9 = a3.FindRoadworkTool()
								if not a9 then
									local a_ = a5.FindRoadworkBuyButton()
									if a_ then
										as.TriggerInteractable(a_)
									end
								else
									if a3.EquipToolSafe(a9) then
										_pc(a9.Activate, a9)
										a6.RoadworkCount += 1
									end
								end
							end
							if ar("KENAutoRoadworkWaypoints", _F) then
								local a9 = _mx(_tn(ar("KENWaypointInterval", 0.75)) or 0.75, 0.2)
								if (a8 - a6.LastWaypointAt) >= a9 then
									local a_ = au.FindActiveRoadworkWaypoint()
									local ba = a3.GetRoot(aI)
									if a_ and ba then
										a6.LastWaypointAt = a8
										if (ba.Position - a_).Magnitude > 4 then
											local bc = a3.GetHumanoid(aI)
											if bc then
												bc:MoveTo(a_)
											end
										end
									end
								end
							end
							return _T
						end
						function au.StepAutoSpar()
							if not ar("KENAutoSpar", _F) then
								return _F
							end
							local a7 = au.IsTrainingPaused()
							if a7 then
								return _F
							end
							local a8 = aO()
							local a9 = _tn(ar("KENSparRange", 45)) or 45
							local a_ = ar("KENSparTargetMode", "Nearest Entity")
							local ba, bc = a5.FindNearestSparTarget(a9, a_)
							if not ba then
								return _F
							end
							local bd = a3.GetRoot(aI)
							local be = a3.GetHumanoid(aI)
							local bf = ba:FindFirstChild("HumanoidRootPart") or ba.PrimaryPart
							if not bd or not be or not bf then
								return _F
							end
							if bc and bc > 5.5 then
								be:MoveTo(bf.Position)
							end
							if ar("KENAutoBlockSpar", _F) and (a8 - a6.LastBlockAt) >= 0.45 then
								local bh = a3.IsNearbyEnemyAttacking(11, 0.02)
								if bh then
									a6.LastBlockAt = a8
									as.SendCombatInput("Block", _T)
									a6.SparBlockCount += 1
									_tkd(0.28, function()
										if not S.Unloaded then
											as.SendCombatInput("Block", _F)
										end
									end)
									return _T
								end
							end
							local bh = _mx(_tn(ar("KENSparCadence", 0.28)) or 0.28, 0.1)
							if bc and bc <= 7.5 and (a8 - a6.LastSparAt) >= bh then
								a6.LastSparAt = a8
								local bi = a3.FindCombatTool()
								if bi then
									a3.EquipToolSafe(bi)
									_pc(bi.Activate, bi)
								end
								if aF then
									_pc(function()
										aF:CaptureController()
										aF:ClickButton1(_v2(0, 0))
									end)
								end
								as.SendCombatInput("M1")
								a6.SparHitCount += 1
								return _T
							end
							return _F
						end
						function au.StepRenderFaceSpar()
							if not ar("KENAutoSpar", _F) or not ar("KENAutoFaceSpar", _F) then
								return
							end
							local a7 = a3.GetRoot(aI)
							if not a7 then
								return
							end
							local a8 = _tn(ar("KENSparRange", 45)) or 45
							local a9 = ar("KENSparTargetMode", "Nearest Entity")
							local a_ = a5.FindNearestSparTarget(a8, a9)
							if not a_ then
								return
							end
							local ba = a_:FindFirstChild("HumanoidRootPart") or a_.PrimaryPart
							if not ba then
								return
							end
							local bc = _vn(ba.Position.X, a7.Position.Y, ba.Position.Z)
							if (bc - a7.Position).Magnitude > 0.2 then
								a7.CFrame = _CF.lookAt(a7.Position, bc)
							end
						end
						function au.GetStatusSummary()
							local a7 = aO() - a6.SessionStartedAt
							return _sf(
								"Uptime: %s | Clicks: %d | Machines: %d | Roadwork: %d | Ate: %d | Orders: %d | Spar: %d | Pause: %s",
								a5.FormatDuration(a7),
								a6.ClickCount,
								a6.MachineCount,
								a6.RoadworkCount,
								a6.EatCount,
								a6.OrderCount,
								a6.SparHitCount,
								a6.PauseReason
							)
						end
						function au.ResetCounters()
							a6.ClickCount = 0
							a6.MachineCount = 0
							a6.RoadworkCount = 0
							a6.EatCount = 0
							a6.OrderCount = 0
							a6.SparHitCount = 0
							a6.SparBlockCount = 0
							a6.SessionStartedAt = aO()
						end
					end
					local a7 = {}
					local a8 = {}
					do
						local a9 = {}
						local a_ = nil
						local function ba(bc)
							if not aE then
								return {}
							end
							local bd = bc == "Asc" and "Asc" or "Desc"
							local be = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								bd
							)
							local ok, bf = _pc(game.HttpGet, game, be)
							if not ok or type(bf) ~= "string" then
								return {}
							end
							local bh, bi = _pc(aE.JSONDecode, aE, bf)
							if not bh or type(bi) ~= "table" or type(bi.data) ~= "table" then
								return {}
							end
							local bj = {}
							for _, bk in _ip(bi.data) do
								if type(bk) == "table" and bk.id and bk.id ~= game.JobId then
									local bl = _tn(bk.playing) or 0
									local bm = _tn(bk.maxPlayers) or 100
									if bl < bm then
										_tin(bj, bk)
									end
								end
							end
							return bj
						end
						function a7.FetchPublicServers(bc, bd)
							if not bd and #a9 > 0 then
								return a9
							end
							a9 = ba(bc)
							return a9
						end
						function a7.GetServerLabels()
							local bc = {}
							for _, bd in _ip(a9) do
								local be = _tn(bd.playing) or 0
								local bf = _tn(bd.maxPlayers) or 0
								local bh = _tn(bd.ping) or 0
								local bi = _ts(bd.id):sub(1, 8)
								_tin(bc, _sf("%d/%d players | %dms | %s", be, bf, bh, bi))
							end
							return bc
						end
						function a7.SelectServerByLabel(bc)
							if type(bc) ~= "string" then
								a_ = nil
								return nil
							end
							local bd = bc:match("|%s*([^|%s]+)$")
							for _, be in _ip(a9) do
								if _ts(be.id):sub(1, 8) == bd then
									a_ = be.id
									return be.id
								end
							end
							a_ = nil
							return nil
						end
						function a7.JoinSelectedServer()
							if not a_ or not aD or not aI then
								aN("Server Browser", "Pick a server from the list first", 3, "Error")
								return _F
							end
							aN("Server Browser", "Joining selected server...", 3, "Info")
							return _pc(aD.TeleportToPlaceInstance, aD, game.PlaceId, a_, aI)
						end
						function a7.HopServer(bc)
							local bd = _ts(bc or ar("HopTo", "Random"))
							local be
							if bd == "Smallest" then
								be = ba("Asc")
							else
								be = ba("Desc")
							end
							if #be == 0 then
								aN("Server Hop", "No other server found, rejoining", 3, "Info")
								if aD and aI then
									_pc(aD.TeleportToPlaceInstance, aD, game.PlaceId, game.JobId, aI)
								end
								return _F
							end
							local bf = be[1]
							if bd == "Random" then
								bf = be[math.random(1, #be)]
							elseif bd == "Lowest Ping" then
								local bh = math.huge
								for _, bi in _ip(be) do
									local p = _tn(bi.ping) or math.huge
									if p < bh then
										bh = p
										bf = bi
									end
								end
							end
							if bf and bf.id and aD and aI then
								aN(
									"Server Hop",
									_sf("Hopping to a server with %d players", _tn(bf.playing) or 0),
									3,
									"Info"
								)
								return _pc(aD.TeleportToPlaceInstance, aD, game.PlaceId, bf.id, aI)
							end
							return _F
						end
						function a7.CopyJobId()
							local bc = aQ.SetClipboard(_ts(game.JobId))
							aN(
								"Server",
								bc and "Copied JobId to clipboard" or "Clipboard unavailable",
								2,
								bc and "Success" or "Error"
							)
							return bc
						end
						function a7.CopyJoinLink()
							local bc = _sf(
								"game:GetService('TeleportService'):TeleportToPlaceInstance(%d, '%s', game:GetService('Players').LocalPlayer)",
								game.PlaceId,
								_ts(game.JobId)
							)
							local bd = aQ.SetClipboard(bc)
							aN(
								"Server",
								bd and "Copied join snippet" or "Clipboard unavailable",
								2,
								bd and "Success" or "Error"
							)
							return bd
						end
						function a7.SaveRejoinSpot()
							local bc = a3.GetRoot(aI)
							if not bc then
								return _F
							end
							return aT.SaveRejoinSpot(bc.CFrame)
						end
						function a7.TryRestoreRejoinSpot()
							local cf = aT.ConsumeRejoinSpot()
							if not cf then
								return _F
							end
							local bc = a3.GetRoot(aI)
							if bc then
								bc.CFrame = cf
								aN("Rejoin Spot", "Restored previous server position", 3, "Info")
								return _T
							end
							return _F
						end
						function a7.AttachGuiServiceGuards(bc, bd)
							if aG then
								local be, bf = _pc(function()
									return aG.MenuOpened
								end)
								if be and bf then
									aK(
										"GuiService_MenuOpened",
										bf:Connect(function()
											if S.Unloaded then
												return
											end
											if type(bc) == "function" then
												aq("GuiServiceMenuOpened", bc)
											end
										end)
									)
								end
							end
							if aI then
								local be, bf = _pc(function()
									return aI.OnTeleport
								end)
								if be and bf then
									aK(
										"LocalPlayer_OnTeleport",
										bf:Connect(function(bh)
											if S.Unloaded then
												return
											end
											if type(bd) == "function" then
												aq("LocalPlayerOnTeleport", bd, bh)
											end
										end)
									)
								end
							end
						end
						function a8.TakeCleanScreenshot(bc)
							local bd = ay("CaptureService")
							if not bd then
								return _F, "Screenshots don't work here"
							end
							local be = {}
							if aj and aj.Gui and aj.Gui.Enabled then
								aj.Gui.Enabled = _F
								_tin(be, aj.Gui)
							end
							_tks(function()
								_tkw(0.15)
								local bf = nil
								local bh = _pc(function()
									if type(bd.CaptureScreenshot) == "function" then
										bd:CaptureScreenshot(function(id)
											bf = id
										end)
									end
								end)
								local bi = os.clock()
								while bh and not bf and (os.clock() - bi) < 5 do
									_tkw(0.1)
								end
								for _, g in _ip(be) do
									if g and g.Parent then
										g.Enabled = _T
									end
								end
								if type(bc) == "function" then
									bc(bf ~= nil, bf)
								end
							end)
							return _T, nil
						end
					end
					as.Server = a7
					as.Capture = a8
					as.Stats = a4
					at.Exec = aQ
					at.Identity = aR
					at.Maid = aS
					at.Files = aT
					at.Loader = aV
					at.Inspector = aW
					at.Char = a3
					at.Util = a5
					au.Char = a3
					au.Stats = a4
					au.Util = a5
					ah.Exec = aQ
					ah.Framework = aU
					ah.Inspector = aW
					ah.CharHelpers = a3
					ah.StatReaders = a4
					local a9 = aS.new()
					at.ModuleMaid = a9
					do
						local a_ = ak.TrainTab
						local ba = ak.ServerTab
						if a_ and aM("KENAutoEquipTool") then
							local bc = a_:AddGroupbox("Tool & Stamina Guards", "shield")
							bc:AddToggle("KENAutoEquipTool", {
								Text = "Auto Equip Training Tool",
								Description = "Equips your selected training tool automatically before clicking",
								Default = _F,
								Callback = function(bd)
									al.KENAutoEquipTool = bd == _T
								end,
							})
							if aM("KENTrainingToolName") then
								bc:AddInput("KENTrainingToolName", {
									Text = "Training Tool Name",
									Default = "Pushup",
									Placeholder = "Pushup / Situp / Squat / Weights",
									Callback = function(bd)
										al.KENTrainingToolName = _ts(bd or "Pushup")
									end,
								})
							end
							if aM("KENStaminaGuard") then
								bc:AddToggle("KENStaminaGuard", {
									Text = "Stamina Guard",
									Description = "Pauses training loops when Stamina drops too low",
									Default = _F,
									Callback = function(bd)
										al.KENStaminaGuard = bd == _T
										if not bd then
											au.State.PausedForStamina = _F
										end
									end,
								})
							end
							if aM("KENMinStamina") then
								bc:AddSlider("KENMinStamina", {
									Text = "Pause Below Stamina (%)",
									Default = 20,
									Min = 5,
									Max = 80,
									Decimals = 0,
									Suffix = "%",
									Callback = function(bd)
										al.KENMinStamina = _tn(bd) or 20
									end,
								})
							end
							if aM("KENResumeStamina") then
								bc:AddSlider("KENResumeStamina", {
									Text = "Resume Above Stamina (%)",
									Default = 65,
									Min = 25,
									Max = 100,
									Decimals = 0,
									Suffix = "%",
									Callback = function(bd)
										al.KENResumeStamina = _tn(bd) or 65
									end,
								})
							end
							if aM("KENHungerGuard") then
								bc:AddToggle("KENHungerGuard", {
									Text = "Hunger Guard",
									Description = "Pauses training until Auto Eat restores your hunger",
									Default = _F,
									Callback = function(bd)
										al.KENHungerGuard = bd == _T
										if not bd then
											au.State.PausedForHunger = _F
										end
									end,
								})
							end
							if aM("KENAutoRoadworkWaypoints") then
								bc:AddToggle("KENAutoRoadworkWaypoints", {
									Text = "Auto Roadwork Waypoints",
									Description = "Walks toward active Roadwork waypoints pushed by the server",
									Default = _F,
									Callback = function(bd)
										al.KENAutoRoadworkWaypoints = bd == _T
									end,
								})
							end
							if aM("KENWaypointInterval") then
								bc:AddSlider("KENWaypointInterval", {
									Text = "Waypoint Timer (s)",
									Default = 0.75,
									Min = 0.2,
									Max = 3.0,
									Decimals = 2,
									Suffix = " s",
									Callback = function(bd)
										al.KENWaypointInterval = _tn(bd) or 0.75
									end,
								})
							end
						end
						if a_ and aM("EatHunger") then
							local bc = a_:AddGroupbox("Nutrition & Auto Order", "shopping-bag")
							bc:AddSlider("EatHunger", {
								Text = "Eat Hunger Threshold (%)",
								Default = 65,
								Min = 10,
								Max = 95,
								Decimals = 0,
								Suffix = "%",
								Callback = function(bd)
									al.EatHunger = _tn(bd) or 65
									au.SyncAutoEatGlobals()
								end,
							})
							if aM("EatProtein") then
								bc:AddSlider("EatProtein", {
									Text = "Eat Protein Threshold (%)",
									Default = 35,
									Min = 5,
									Max = 95,
									Decimals = 0,
									Suffix = "%",
									Callback = function(bd)
										al.EatProtein = _tn(bd) or 35
										au.SyncAutoEatGlobals()
									end,
								})
							end
							if aM("KENAutoOrderFood") then
								bc:AddToggle("KENAutoOrderFood", {
									Text = "Auto Order Food",
									Description = "Orders Selected Food via KenEats / BuyButtons when out of stock",
									Default = _F,
									Callback = function(bd)
										al.KENAutoOrderFood = bd == _T
										au.SyncAutoEatGlobals()
									end,
								})
							end
							if aM("KENFoodOrderQty") then
								bc:AddSlider("KENFoodOrderQty", {
									Text = "Order Quantity",
									Default = 1,
									Min = 1,
									Max = 5,
									Decimals = 0,
									Callback = function(bd)
										al.KENFoodOrderQty = _mx(1, _mf(_tn(bd) or 1))
									end,
								})
							end
							bc:AddButton({
								Text = "Order Selected Food Now",
								Description = "Places an immediate order for the chosen food item",
								Callback = function()
									local bd = _ts(ar("SelectedFood", "Double Patty"))
									local be = _mx(1, _mf(_tn(ar("KENFoodOrderQty", 1)) or 1))
									local ok = as.SendKenEatsOrder({ [bd] = be })
									aN(
										"KenEats",
										ok and ("Ordered " .. _ts(be) .. "x " .. bd) or ("Failed to order " .. bd),
										2,
										ok and "Success" or "Error"
									)
								end,
							})
						end
						if a_ and aM("KENAutoSpar") then
							local bc = a_:AddGroupbox("Auto Spar & Combat Timing", "swords")
							bc:AddToggle("KENAutoSpar", {
								Text = "Auto Spar",
								Description = "Approaches and spars selected entities/NPCs with timed M1s",
								Default = _F,
								Callback = function(bd)
									al.KENAutoSpar = bd == _T
								end,
							})
							if aM("KENSparTargetMode") then
								bc:AddDropdown("KENSparTargetMode", {
									Text = "Spar Target Mode",
									Values = {
										"Nearest Entity",
										"Nearest Trainer/NPC",
										"Nearest Player",
										"Selected NPCTarget",
									},
									Default = "Nearest Entity",
									Callback = function(bd)
										al.KENSparTargetMode = _ts(bd or "Nearest Entity")
									end,
								})
							end
							if aM("KENSparRange") then
								bc:AddSlider("KENSparRange", {
									Text = "Spar Search Range",
									Default = 45,
									Min = 10,
									Max = 150,
									Decimals = 0,
									Suffix = " studs",
									Callback = function(bd)
										al.KENSparRange = _tn(bd) or 45
									end,
								})
							end
							if aM("KENSparCadence") then
								bc:AddSlider("KENSparCadence", {
									Text = "Spar M1 Cadence (s)",
									Default = 0.28,
									Min = 0.1,
									Max = 1.5,
									Decimals = 2,
									Suffix = " s",
									Callback = function(bd)
										al.KENSparCadence = _tn(bd) or 0.28
									end,
								})
							end
							if aM("KENAutoBlockSpar") then
								bc:AddToggle("KENAutoBlockSpar", {
									Text = "Auto Block Incoming Attacks",
									Description = "Blocks briefly when a nearby sparring target starts an attack animation",
									Default = _F,
									Callback = function(bd)
										al.KENAutoBlockSpar = bd == _T
									end,
								})
							end
							if aM("KENAutoFaceSpar") then
								bc:AddToggle("KENAutoFaceSpar", {
									Text = "Auto Face Spar Target",
									Description = "Aligns character facing toward the active sparring target",
									Default = _F,
									Callback = function(bd)
										al.KENAutoFaceSpar = bd == _T
									end,
								})
							end
							local bd = bc:AddLabel("Session: Idle")
							bc:AddButton({
								Text = "Refresh Training Status",
								Callback = function()
									bd:SetText(au.GetStatusSummary())
									aN("Training", au.GetStatusSummary(), 3, "Info")
								end,
							})
						end
						if ba and aM("AntiKick") then
							local bc = ba:AddGroupbox("Security & Hooks", "shield-check")
							bc:AddToggle("AntiKick", {
								Text = "Anti Kick",
								Description = "Blocks kicks the game does on your side",
								Default = _F,
								Callback = function(bd)
									al.AntiKick = bd == _T
									if bd then
										at.InstallAllCoreHooks()
									end
								end,
							})
							if aM("KENRemoteSpy") then
								bc:AddToggle("KENRemoteSpy", {
									Text = "Remote Traffic Logger",
									Description = "Captures outbound RemoteEvent/RemoteFunction traffic into memory",
									Default = _F,
									Callback = function(bd)
										al.RemoteSpyEnabled = bd == _T
										al.KENRemoteSpy = bd == _T
										if bd then
											at.InstallNamecallHook()
										end
									end,
								})
							end
							if aM("KENStaminaHook") then
								bc:AddToggle("KENStaminaHook", {
									Text = "Hook Stamina Drain Guard",
									Description = "Intercepts outbound stamina/fatigue drain remote calls via __namecall",
									Default = _F,
									Callback = function(bd)
										al.KENStaminaHook = bd == _T
										if bd then
											at.InstallNamecallHook()
										end
									end,
								})
							end
							bc:AddButton({
								Text = "Check Executor Capabilities",
								Callback = function()
									local bd = aQ.GetCompatibilityReport()
									aN(
										"Executor",
										_sf(
											"%s — %d/%d (%d%%) supported",
											bd.executor,
											bd.supported,
											bd.total,
											bd.percent
										),
										4,
										"Info"
									)
								end,
							})
							bc:AddButton({
								Text = "Scan Remotes & Stats",
								Callback = function()
									local bd = as.ScanRemotes()
									local be = a4.GetSnapshot()
									aN(
										"KEN Scan",
										_sf(
											"Remotes: %d | Hunger: %.0f%% | Stamina: %.0f%%",
											#bd,
											be.Hunger,
											be.Stamina
										),
										3,
										"Info"
									)
								end,
							})
						end
						if ba and aM("KENServerPick") then
							local bc = ba:AddGroupbox("Server Browser", "list")
							bc:AddDropdown("KENServerPick", {
								Text = "Servers",
								Description = "Other open servers of this game",
								Values = { "Press Refresh" },
								Default = nil,
								Callback = function(bd)
									a7.SelectServerByLabel(bd)
								end,
							})
							bc:AddButton({
								Text = "Refresh Servers",
								Callback = function()
									a7.FetchPublicServers("Asc", _T)
									local bd = a7.GetServerLabels()
									if #bd == 0 then
										bd = { "No servers found" }
									end
									if
										ai
										and ai.Options
										and ai.Options.KENServerPick
										and ai.Options.KENServerPick.SetValues
									then
										ai.Options.KENServerPick:SetValues(bd)
									end
									aN("Servers", "Loaded " .. _ts(#bd) .. " server(s)", 2, "Info")
								end,
							})
							bc:AddButton({
								Text = "Join Picked Server",
								Callback = function()
									a7.JoinSelectedServer()
								end,
							})
						end
					end
					at.BindRoadworkWaypointListener(function(a_)
						au.RecordWaypoint(a_)
					end)
					a7.AttachGuiServiceGuards(function()
						if ar("AntiAfk", _F) then
							at.DisableIdleKickConnections()
						end
					end, function(a_)
						if a_ == Enum.TeleportState.Started then
							a7.SaveRejoinSpot()
						end
					end)
					a3.WatchLocalChatted(function(a_)
						if type(a_) ~= "string" then
							return
						end
						local ba = a_:lower()
						if ba == "/rejoinspot" then
							local bc = a7.SaveRejoinSpot()
							aN(
								"Rejoin Spot",
								bc and "Saved current position" or "No character root",
								2,
								bc and "Success" or "Error"
							)
						elseif ba == "/kenstats" then
							aN("KEN Stats", _tcc(a4.FormatSummaryLines(), "\n"), 5, "Info")
						elseif ba == "/orderfood" then
							local bc = _ts(ar("SelectedFood", "Double Patty"))
							local ok = as.SendKenEatsOrder({ [bc] = 1 })
							aN("KenEats", ok and ("Ordered " .. bc) or "Order failed", 2, ok and "Success" or "Error")
						end
					end)
					_tin(S.StepHooks, {
						name = "KEN_Module01_Step",
						fn = function()
							if S.Unloaded or (ai and ai.Unloaded) then
								return
							end
							au.SyncAutoEatGlobals()
							au.StepAutoEat()
							au.StepAutoOrder()
							au.StepAutoClick()
							au.StepAutoMachines()
							au.StepAutoRoadwork()
							au.StepAutoSpar()
						end,
					})
					_tin(S.RenderHooks, {
						name = "KEN_Module01_Render",
						fn = function()
							if S.Unloaded or (ai and ai.Unloaded) then
								return
							end
							au.StepRenderFaceSpar()
						end,
					})
					_tin(S.UnloadHooks, function()
						al.AntiKick = _F
						al.RemoteSpyEnabled = _F
						al.KENRemoteSpy = _F
						al.KENStaminaHook = _F
						al.KENAutoSpar = _F
						al.KENAutoOrderFood = _F
						al.KENAutoRoadworkWaypoints = _F
						local a_ = aP()
						a_._ZH_autoEat = _F
						a_._ZH_autoOrder = _F
						_pc(at.UninstallNamecallHook)
						_pc(at.RestoreAllFunctionHooks)
						_pc(at.RestoreAllConnections)
						if a2.WaypointConn then
							_pc(function()
								a2.WaypointConn:Disconnect()
							end)
							a2.WaypointConn = nil
						end
						for _, c in _ip(aJ) do
							if
								c
								and (
									_tf(c) == "RBXScriptConnection"
									or (type(c) == "table" and type(c.Disconnect) == "function")
								)
							then
								_pc(function()
									c:Disconnect()
								end)
							end
						end
						table.clear(aJ)
						aL("RemotesExt_RsAdded")
						aL("GuiService_MenuOpened")
						aL("LocalPlayer_OnTeleport")
						aL("LocalChatted")
						aL("WatchCharacter")
						_pc(function()
							a9:Destroy()
						end)
						table.clear(aX)
						table.clear(aY)
						table.clear(aZ)
						table.clear(a1)
						table.clear(a2.GCScanCache)
					end)
					_tks(function()
						aq("InitialRemoteScan", as.ScanRemotes)
						aq("RestoreRejoinSpot", a7.TryRestoreRejoinSpot)
					end)
				end
			end)()
			if type(ag) == "function" then
				ag(af)
			end
		end
		do
			local ag = (function()
				return function(ah)
					local ai = ah.Library
					local aj = ah.Tabs or {}
					local S = ah.S or {}
					local ak = ah.State or {}
					local al = ah.Connections or {}
					local am = ah.safeCall
					local an = ah.clearConnection
					local ao = ah.getFlag
					local ap = ah.Players or game:GetService("Players")
					local aq = ah.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local ar = ah.RunService or game:GetService("RunService")
					local as = ah.UserInputService or game:GetService("UserInputService")
					local at = ah.TweenService or game:GetService("TweenService")
					local au = ah.TeleportService or game:GetService("TeleportService")
					local av = ah.HttpService or game:GetService("HttpService")
					local aw = ah.VirtualUser or game:GetService("VirtualUser")
					local ax = ah.LocalPlayer or (ap and ap.LocalPlayer)
					local ay = (aj and aj.WorldTab) or ah.WorldTab
					local az = (aj and aj.VisualTab) or ah.VisualTab
					local aA = (aj and aj.ServerTab) or ah.ServerTab
					local aB = (aj and aj.TrainTab) or ah.TrainTab
					local aC = ah.FOOD_NAMES or { ["Double Patty"] = _T, ["Cheese Kebab"] = _T, ["Sausage Kebab"] = _T }
					if type(am) ~= "function" then
						am = function(_, fn, ...)
							return _pc(fn, ...)
						end
					end
					if type(an) ~= "function" then
						an = function(aD)
							local aE = al[aD]
							if aE then
								if
									_tf(aE) == "RBXScriptConnection"
									or (type(aE) == "table" and type(aE.Disconnect) == "function")
								then
									_pc(function()
										aE:Disconnect()
									end)
								end
								al[aD] = nil
							end
						end
					end
					if type(ao) ~= "function" then
						ao = function(aD, aE)
							if ak[aD] ~= nil then
								return ak[aD]
							end
							local aF = ai and ai.Flags
							if type(aF) == "table" and aF[aD] ~= nil then
								return aF[aD]
							end
							local aG = ai and ai.Options
							if type(aG) == "table" and type(aG[aD]) == "table" and aG[aD].Value ~= nil then
								return aG[aD].Value
							end
							return aE
						end
					end
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					ah.WorldExt = ah.WorldExt or {}
					local aD = ah.WorldExt
					local function aE(aF)
						local aG = _rg(_G, aF)
						if aG ~= nil then
							return aG
						end
						local aH = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
						if type(aH) == "function" then
							local ok, aI = _pc(aH)
							if ok and type(aI) == "table" then
								local aJ = _rg(aI, aF)
								if aJ ~= nil then
									return aJ
								end
							end
						end
						return nil
					end
					local function aF(aG)
						local aH = ai and ai.Options
						local aI = ai and ai.Toggles
						local aJ = (not aH) or (aH[aG] == nil)
						local aK = (not aI) or (aI[aG] == nil)
						return aJ and aK
					end
					local function aG(aH)
						for k, v in _pr(aH) do
							if ak[k] == nil then
								ak[k] = v
							end
						end
					end
					local function aH(aI, aJ)
						an(aI)
						if aJ then
							al[aI] = aJ
						end
						return aJ
					end
					local function aI(aJ, aK, aL, aM)
						if ai and type(ai.Notify) == "function" then
							_pc(
								ai.Notify,
								ai,
								{ Title = _ts(aJ or "KEN"), Description = _ts(aK or ""), Time = _tn(aL) or 3, Type = aM }
							)
						end
					end
					aG({
						WorldTraversalMode = "Tween",
						WorldTweenSpeed = 85,
						WorldTweenNoclip = _T,
						WorldHoverSettle = _T,
						WorldArrivalThreshold = 4.5,
						AutoRoadworkWaypoints = _F,
						AutoErrandRunner = _F,
						JobActionCadence = 0.65,
						JobMaxRuns = 0,
						JobUseBillboard = _T,
						JobSkipOwnedTool = _F,
						WaypointTimerActive = _F,
						NpcUseTween = _F,
						NpcAutoInteract = _F,
						ShopMoveToButton = _T,
						BuyQuantity = 1,
						EatHungerThreshold = 70,
						EatProteinThreshold = 35,
						OrderFoodQty = 1,
						SkipOrderIfOwned = _T,
						AutoOrderKenEats = _F,
						SelectedLandmark = "",
						CustomWaypointName = "Spot1",
						SelectedCustomWaypoint = "",
						SelectedPlayer = "",
						Spectating = _F,
						FollowSelectedPlayer = _F,
						FollowDistance = 3.5,
						NoclipEnabled = _F,
						CFrameBypassSpeed = 16,
						FreezeEnabled = _F,
						RagdollEnabled = _F,
						NoAnimEnabled = _F,
						SpinEnabled = _F,
						SpinSpeed = 12,
						BigHeadEnabled = _F,
						JobIDInput = "",
						HopMinPlayers = 0,
						SelectedServerEntry = "",
					})
					aD.ResolveGlobal = aE
					aD.HasControl = aF
					aD.TrackConn = aH
					aD.ClearConn = an
					aD.Notify = aI
					do
						local aJ = {
							lastRefresh = 0,
							snapshot = {},
							billboardNameHint = "Waypoint",
							statusLabel = nil,
							statTable = nil,
						}
						local function aK(aL)
							local aM = aL or ax
							if not aM then
								return nil
							end
							local aN = aM.Character
							if aN and aN.Parent then
								return aN
							end
							return nil
						end
						local function aL(aM)
							local aN = aK(aM)
							if not aN then
								return nil
							end
							return aN:FindFirstChild("HumanoidRootPart") or aN.PrimaryPart
						end
						local function aM(aN)
							local aO = aK(aN)
							if not aO then
								return nil
							end
							return aO:FindFirstChildOfClass("Humanoid")
						end
						local function aN(aO)
							local aP = aM(aO)
							if not aP then
								return nil
							end
							return aP:FindFirstChildOfClass("Animator")
						end
						local function aO(aP)
							local aQ = aK(aP)
							local aR = aL(aP)
							local aS = aM(aP)
							if not aQ or not aR or not aS then
								return _F
							end
							if aS.Health <= 0 then
								return _F
							end
							if aS:GetState() == Enum.HumanoidStateType.Dead then
								return _F
							end
							return _T
						end
						local function aP(aQ)
							if _tf(aQ) == "Vector3" then
								return aQ
							end
							if _tf(aQ) == "CFrame" then
								return aQ.Position
							end
							if _tf(aQ) ~= "Instance" then
								return nil
							end
							local aR = aQ
							if aR:IsA("Player") then
								aR = aR.Character
								if not aR then
									return nil
								end
							end
							if aR:IsA("BasePart") then
								return aR.Position
							end
							if aR:IsA("Attachment") then
								return aR.WorldPosition
							end
							if aR:IsA("Model") then
								local ok, aS = _pc(aR.GetPivot, aR)
								if ok and _tf(aS) == "CFrame" then
									return aS.Position
								end
							end
							if aR:IsA("ClickDetector") or aR:IsA("ProximityPrompt") then
								local aS = aR.Parent
								if aS then
									return aP(aS)
								end
							end
							local aS = aR:FindFirstChildWhichIsA("BasePart", _T)
							if aS then
								return aS.Position
							end
							return nil
						end
						local function aQ(aR, aS)
							local aT = nil
							if _tf(aR) == "CFrame" then
								aT = aR
							elseif _tf(aR) == "Vector3" then
								aT = _cf(aR)
							elseif _tf(aR) == "Instance" then
								local aU = aR
								if aU:IsA("Player") then
									aU = aU.Character
								end
								if aU then
									if aU:IsA("BasePart") then
										aT = aU.CFrame
									elseif aU:IsA("Attachment") then
										aT = aU.WorldCFrame
									elseif aU:IsA("Model") then
										local ok, aV = _pc(aU.GetPivot, aU)
										if ok and _tf(aV) == "CFrame" then
											aT = aV
										end
									else
										local aV = aU:FindFirstChildWhichIsA("BasePart", _T)
										if aV then
											aT = aV.CFrame
										end
									end
								end
							end
							if not aT then
								return nil
							end
							if _tf(aS) == "CFrame" then
								return aT * aS
							end
							if _tf(aS) == "Vector3" then
								return aT + aS
							end
							return aT
						end
						local function aR(aS)
							if _tf(aS) ~= "Instance" then
								return nil
							end
							if aS:IsA("ValueBase") then
								local ok, aT = _pc(function()
									return aS.Value
								end)
								if ok and aT ~= nil then
									if _tf(aT) == "Instance" then
										return aT:GetFullName()
									end
									return aT
								end
							end
							return nil
						end
						local function aS(aT, aU, aV)
							if _tf(aT) ~= "Instance" or aV > 3 then
								return
							end
							local aW, aX = _pc(aT.GetAttributes, aT)
							if aW and type(aX) == "table" then
								for k, v in _pr(aX) do
									if aU[k] == nil then
										aU[k] = v
									end
								end
							end
							for _, aY in _ip(aT:GetChildren()) do
								if aY:IsA("ValueBase") then
									local aZ = aR(aY)
									if aZ ~= nil and aU[aY.Name] == nil then
										aU[aY.Name] = aZ
									end
								elseif aY:IsA("Folder") or aY:IsA("Configuration") then
									aS(aY, aU, aV + 1)
								end
							end
						end
						local function aT()
							local aU = {}
							if not ax then
								return aU
							end
							local aV = aK(ax)
							if aV then
								aS(aV, aU, 1)
							end
							aS(ax, aU, 1)
							for _, aW in _ip({ "leaderstats", "Stats", "Data", "PlayerData", "Attributes" }) do
								local aX = ax:FindFirstChild(aW)
								if aX then
									aS(aX, aU, 1)
								end
							end
							return aU
						end
						local function aU(aV, aW, aX)
							for _, aY in _ip(aW) do
								if aV[aY] ~= nil then
									return aV[aY]
								end
							end
							local aY = {}
							for _, aZ in _ip(aW) do
								aY[_slw(aZ)] = _T
							end
							for k, v in _pr(aV) do
								if type(k) == "string" and aY[_slw(k)] then
									return v
								end
							end
							return aX
						end
						local function aV(aW, aX, aY)
							local aZ = aU(aW, aX, nil)
							local a0 = _tn(aZ)
							if a0 ~= nil then
								return a0
							end
							return aY
						end
						local function aW()
							local aX = ax and ax:FindFirstChild("PlayerGui")
							local aY = aX and aX:FindFirstChild("Machines")
							if aY and aY:IsA("ScreenGui") then
								return aY.Enabled == _T
							end
							return _F
						end
						local function aX()
							local aY = aK(ax)
							if aY then
								local aZ = aY:FindFirstChild("Roadwork")
								if aZ then
									return aZ, _T
								end
							end
							local aZ = ax and ax:FindFirstChild("Backpack")
							if aZ then
								local a0 = aZ:FindFirstChild("Roadwork")
								if a0 then
									return a0, _F
								end
							end
							return nil, _F
						end
						local function aY()
							local aZ = {}
							local a0 = 0
							local a1 = ax and ax:FindFirstChild("Backpack")
							local a2 = aK(ax)
							for _, a3 in _ip({ a2, a1 }) do
								if a3 then
									for _, a4 in _ip(a3:GetChildren()) do
										if a4:IsA("Tool") then
											local a5 = aC[a4.Name] == _T
											if not a5 then
												local a6 = a4:GetAttribute("Food") or a4:GetAttribute("IsFood")
												if a6 == _T then
													a5 = _T
												end
											end
											if a5 then
												aZ[a4.Name] = (aZ[a4.Name] or 0) + 1
												a0 += 1
											end
										end
									end
								end
							end
							return a0, aZ
						end
						local function aZ(a0)
							local a1 = {}
							local a2 = ax and ax:FindFirstChild("PlayerGui")
							if not a2 then
								return a1
							end
							local a3 = aL(ax)
							local a4 = a3 and a3.Position or nil
							local a5 = type(a0) == "string" and #a0 > 0 and _slw(a0) or nil
							for _, a6 in _ip(a2:GetDescendants()) do
								if a6:IsA("BillboardGui") and a6.Enabled ~= _F then
									local a7 = a6.Name
									if _ssb(a7, 1, 9) ~= "_ZeroKEN_" then
										local a8 = a6.Adornee
										if a8 and a8.Parent then
											local a9 = aP(a8)
											if a9 then
												local a_ = a7
												local ba = a6:FindFirstChildWhichIsA("TextLabel", _T)
												if ba and type(ba.Text) == "string" and #ba.Text > 0 then
													a_ = ba.Text
												end
												local bc = _T
												if a5 then
													local bd = _slw(a7 .. " " .. a_)
													bc = _sfi(bd, a5, 1, _T) ~= nil
												end
												if bc then
													local bd = a4 and (a9 - a4).Magnitude or 0
													_tin(
														a1,
														{ gui = a6, name = a7, text = a_, adornee = a8, position = a9, distance = bd }
													)
												end
											end
										end
									end
								end
							end
							table.sort(a1, function(a, b)
								return a.distance < b.distance
							end)
							return a1
						end
						local function a0(a1)
							local a2 = ax and ax:FindFirstChild("PlayerGui")
							if not a2 then
								return nil, nil
							end
							for _, a3 in _ip(a2:GetChildren()) do
								if a3:IsA("BillboardGui") and a3.Enabled ~= _F then
									if not a1 or a3.Name == a1 then
										if a3.Adornee and a3.Adornee.Parent then
											return a3.Adornee, aP(a3.Adornee)
										end
									end
								end
							end
							if type(a1) == "string" and #a1 > 0 then
								local a3 = aZ(a1)
								if a3[1] then
									return a3[1].adornee, a3[1].position
								end
							end
							return nil, nil
						end
						local function a1(a2, a3, a4)
							local a5 = os.clock()
							local a6 = _tn(a3) or 5
							local a7 = _tn(a4) or 0.1
							while (os.clock() - a5) < a6 and not S.Unloaded do
								local ok, a8 = _pc(a2)
								if ok and a8 then
									return a8
								end
								_tkw(a7)
							end
							return nil
						end
						local function a2(a3)
							if type(a3) ~= "table" then
								return nil
							end
							local p1, p2 = nil, nil
							for _, pt in _pr(a3) do
								if _tf(pt) == "Vector3" then
									if not p1 then
										p1 = pt
									elseif not p2 then
										p2 = pt
										break
									end
								end
							end
							if p1 and p2 then
								return (p1 - p2).Magnitude
							end
							return nil
						end
						local function a3(a4)
							local a5 = os.clock()
							if not a4 and aJ.snapshot and (a5 - aJ.lastRefresh) < 0.35 then
								return aJ.snapshot
							end
							aJ.lastRefresh = a5
							local a6 = aT()
							local a7 = aM(ax)
							local a8 = aL(ax)
							local a9 = aY()
							local a_, ba = aX()
							local bc = {
								Hunger = _mc(aV(a6, { "Hunger", "hunger", "Food" }, 100), 0, 100),
								Protein = aV(a6, { "Protein", "protein" }, 0),
								Stamina = aV(a6, { "Stamina", "stamina", "Energy" }, 100),
								MaxStamina = aV(a6, { "MaxStamina", "maxStamina" }, 100),
								Cash = _mx(0, _mf(aV(a6, { "Cash", "Yen", "Money", "Coins", "Gold" }, 0))),
								Agility = aV(a6, { "Agility", "agility", "SpeedStat" }, 0),
								Strength = aV(a6, { "Strength", "strength", "Power" }, 0),
								Durability = aV(a6, { "Durability", "durability", "Endurance" }, 0),
								Fatigue = aV(a6, { "Fatigue", "fatigue" }, 0),
								WalkSpeed = a7 and _mf(a7.WalkSpeed * 10) / 10 or 0,
								Health = a7 and _mf(a7.Health) or 0,
								MaxHealth = a7 and _mf(a7.MaxHealth) or 0,
								Position = a8 and a8.Position or _V3.zero,
								MachinesOpen = aW(),
								HasRoadwork = a_ ~= nil,
								RoadworkEquipped = ba,
								FoodCount = a9,
								Raw = a6,
							}
							aJ.snapshot = bc
							return bc
						end
						aD.Spatial = {
							GetCharacter = aK,
							GetRoot = aL,
							GetHumanoid = aM,
							GetAnimator = aN,
							IsAlive = aO,
							ResolvePosition = aP,
							ResolveCFrame = aQ,
							WaitUntil = a1,
							ComputePairDistance = a2,
							ListActiveBillboards = aZ,
							FindBillboardAdornee = a0,
						}
						aD.Stats = {
							ReadValueBase = aR,
							CollectMap = aT,
							GetSnapshot = a3,
							ReadHunger = function()
								return a3(_F).Hunger
							end,
							ReadProtein = function()
								return a3(_F).Protein
							end,
							ReadStamina = function()
								return a3(_F).Stamina
							end,
							ReadCash = function()
								return a3(_F).Cash
							end,
							ReadAgility = function()
								return a3(_F).Agility
							end,
							IsMachinesOpen = aW,
							FindRoadworkTool = aX,
							CountFood = aY,
						}
						aD.StatsCache = aJ
					end
					do
						local aJ = {
							active = _F,
							mode = "Tween",
							startPos = nil,
							goalCF = nil,
							goalPos = nil,
							startClock = 0,
							duration = 0,
							speed = 85,
							arrivalThreshold = 4.5,
							preserveRotation = _T,
							hoverSettle = _T,
							useNoclip = _F,
							noclipOriginals = {},
							onComplete = nil,
							onCancel = nil,
							lastError = nil,
							statusText = "Idle",
							completedCount = 0,
							statusLabel = nil,
						}
						local function aK()
							for aL, aM in _pr(aJ.noclipOriginals) do
								if _tf(aL) == "Instance" and aL.Parent and aL:IsA("BasePart") then
									_pc(function()
										aL.CanCollide = aM
									end)
								end
							end
							table.clear(aJ.noclipOriginals)
						end
						local function aL()
							if not aJ.useNoclip then
								return
							end
							local aM = aD.Spatial.GetCharacter(ax)
							if not aM then
								return
							end
							for _, aN in _ip(aM:GetDescendants()) do
								if aN:IsA("BasePart") and aN.CanCollide then
									if aJ.noclipOriginals[aN] == nil then
										aJ.noclipOriginals[aN] = _T
									end
									aN.CanCollide = _F
								end
							end
						end
						local function aM(aN)
							if not aJ.active then
								aK()
								return
							end
							aJ.active = _F
							aJ.statusText = _ts(aN or "Cancelled")
							aK()
							local aO = aD.Spatial.GetRoot(ax)
							if aO then
								_pc(function()
									aO.AssemblyLinearVelocity = _V3.zero
									aO.AssemblyAngularVelocity = _V3.zero
								end)
							end
							local cb = aJ.onCancel
							aJ.onComplete = nil
							aJ.onCancel = nil
							if type(cb) == "function" then
								_pc(cb, aN)
							end
						end
						local function aN()
							local aO = aJ.goalCF
							local aP = aJ.hoverSettle
							local aQ = aJ.onComplete
							aJ.active = _F
							aJ.onComplete = nil
							aJ.onCancel = nil
							aJ.completedCount += 1
							aJ.statusText = "Arrived"
							local aR = aD.Spatial.GetRoot(ax)
							if aR and _tf(aO) == "CFrame" then
								_pc(function()
									if aJ.preserveRotation then
										aR.CFrame = _cf(aO.Position) * aR.CFrame.Rotation
									else
										aR.CFrame = aO
									end
									if aP then
										aR.AssemblyLinearVelocity = _V3.zero
										aR.AssemblyAngularVelocity = _V3.zero
									end
								end)
							end
							aK()
							if type(aQ) == "function" then
								_pc(aQ)
							end
						end
						local function aO(aP, aQ)
							aQ = type(aQ) == "table" and aQ or {}
							local aR = aD.Spatial.GetRoot(ax)
							if not aR then
								aJ.lastError = "No HumanoidRootPart"
								return _F, "No HumanoidRootPart"
							end
							local aS = aQ.offset
							if aS == nil and type(aQ.yOffset) == "number" then
								aS = _vn(0, aQ.yOffset, 0)
							end
							local aT = aD.Spatial.ResolveCFrame(aP, aS)
							if not aT then
								aJ.lastError = "Invalid target"
								return _F, "Invalid target"
							end
							local aU = aQ.mode or ao("WorldTraversalMode", ak.WorldTraversalMode) or "Tween"
							local aV =
								_mc(_tn(aQ.speed) or _tn(ao("WorldTweenSpeed", ak.WorldTweenSpeed)) or 85, 10, 500)
							local aW = _mc(_tn(aQ.threshold) or _tn(ak.WorldArrivalThreshold) or 4.5, 1, 25)
							local aX = (aT.Position - aR.Position).Magnitude
							if aJ.active then
								aM("Preempted")
							end
							if aU == "Instant" or aX <= aW then
								_pc(function()
									if aQ.preserveRotation ~= _F then
										aR.CFrame = _cf(aT.Position) * aR.CFrame.Rotation
									else
										aR.CFrame = aT
									end
									aR.AssemblyLinearVelocity = _V3.zero
									aR.AssemblyAngularVelocity = _V3.zero
								end)
								aJ.completedCount += 1
								aJ.statusText = "Arrived (Instant)"
								if type(aQ.onComplete) == "function" then
									_pc(aQ.onComplete)
								end
								return _T
							end
							if aU == "Walk" then
								local aY = aD.Spatial.GetHumanoid(ax)
								if not aY then
									return _F, "No Humanoid"
								end
								aJ.active = _T
								aJ.mode = "Walk"
								aJ.startPos = aR.Position
								aJ.goalCF = aT
								aJ.goalPos = aT.Position
								aJ.startClock = os.clock()
								aJ.duration = _mx(aX / _mx(aY.WalkSpeed, 16), 0.25) + 4
								aJ.speed = aV
								aJ.arrivalThreshold = aW
								aJ.preserveRotation = aQ.preserveRotation ~= _F
								aJ.hoverSettle = aQ.hoverSettle ~= _F
								aJ.useNoclip = _F
								aJ.onComplete = aQ.onComplete
								aJ.onCancel = aQ.onCancel
								aJ.statusText = _sf("Walking (%.0f studs)", aX)
								_pc(function()
									aY:MoveTo(aT.Position)
								end)
								return _T
							end
							aJ.active = _T
							aJ.mode = aU
							aJ.startPos = aR.Position
							aJ.goalCF = aT
							aJ.goalPos = aT.Position
							aJ.startClock = os.clock()
							aJ.duration = _mx(aX / aV, 0.05)
							aJ.speed = aV
							aJ.arrivalThreshold = aW
							aJ.preserveRotation = aQ.preserveRotation ~= _F
							aJ.hoverSettle = aQ.hoverSettle ~= _F
							aJ.useNoclip = aQ.noclip ~= nil and aQ.noclip == _T
								or (ao("WorldTweenNoclip", ak.WorldTweenNoclip) == _T)
							aJ.onComplete = aQ.onComplete
							aJ.onCancel = aQ.onCancel
							aJ.statusText = _sf("%s (%.0f studs)", aU, aX)
							aL()
							return _T
						end
						local function aP(aQ, aR)
							aR = type(aR) == "table" and aR or {}
							local aS = _F
							local aT = _F
							local aU = aR.onComplete
							local aV = aR.onCancel
							local aW = {}
							for k, v in _pr(aR) do
								aW[k] = v
							end
							aW.onComplete = function()
								aS = _T
								if type(aU) == "function" then
									_pc(aU)
								end
							end
							aW.onCancel = function(aX)
								aT = _T
								if type(aV) == "function" then
									_pc(aV, aX)
								end
							end
							local ok, aX = aO(aQ, aW)
							if not ok then
								return _F, aX
							end
							local aY = _tn(aR.timeout) or _mx((aJ.duration or 5) + 4, 8)
							local aZ = os.clock()
							while not aS and not aT and not S.Unloaded do
								if (os.clock() - aZ) >= aY then
									aM("Timeout")
									return _F, "Timeout"
								end
								_tkw(0.05)
							end
							return aS and not aT
						end
						_tin(S.RenderHooks, {
							name = "KEN_SafeTraversal",
							fn = function(dt)
								if not aJ.active or S.Unloaded then
									return
								end
								local aQ = aD.Spatial.GetRoot(ax)
								if not aQ or not aQ.Parent then
									aM("Character lost")
									return
								end
								local aR = aJ.goalPos
								if not aR then
									aM("Missing goal")
									return
								end
								if aJ.mode == "Walk" then
									local aS = aD.Spatial.GetHumanoid(ax)
									if not aS or aS.Health <= 0 then
										aM("Humanoid dead")
										return
									end
									local aT = (aR - aQ.Position).Magnitude
									if aT <= aJ.arrivalThreshold then
										aN()
										return
									end
									if (os.clock() - aJ.startClock) >= aJ.duration then
										aM("Walk timeout")
										return
									end
									aS:MoveTo(aR)
									return
								end
								aL()
								if aJ.mode == "Lerp" then
									local aS = aR - aQ.Position
									local aT = aS.Magnitude
									if aT <= aJ.arrivalThreshold then
										aN()
										return
									end
									local aU = _mn(aJ.speed * _mx(dt or 0.016, 0.001), aT)
									local aV = aQ.Position + aS.Unit * aU
									local aW = _mn((os.clock() - aJ.startClock) / _mx(aJ.duration, 0.05), 1)
									if aW >= 1 or (aR - aV).Magnitude <= aJ.arrivalThreshold then
										aN()
										return
									end
									if aJ.preserveRotation then
										aQ.CFrame = _cf(aV) * aQ.CFrame.Rotation
									else
										aQ.CFrame = _cf(aV, aR)
									end
									aQ.AssemblyLinearVelocity = _V3.zero
									aQ.AssemblyAngularVelocity = _V3.zero
									return
								end
								local aS = os.clock() - aJ.startClock
								local aT = _mn(aS / _mx(aJ.duration, 0.05), 1)
								local aU = aJ.startPos:Lerp(aR, aT)
								if aJ.preserveRotation then
									aQ.CFrame = _cf(aU) * aQ.CFrame.Rotation
								else
									aQ.CFrame = _cf(aU) * aJ.goalCF.Rotation
								end
								aQ.AssemblyLinearVelocity = _V3.zero
								aQ.AssemblyAngularVelocity = _V3.zero
								if aT >= 1 then
									aN()
								end
							end,
						})
						_tin(S.UnloadHooks, function()
							aM("Unloaded")
						end)
						aD.Traversal = {
							State = aJ,
							MoveTo = aO,
							MoveToAndWait = aP,
							TweenTo = function(aQ, aR, aS)
								local o = type(aS) == "table" and aS or {}
								o.mode = "Tween"
								if aR then
									o.speed = aR
								end
								return aO(aQ, o)
							end,
							Cancel = aM,
							IsActive = function()
								return aJ.active
							end,
							GetStatus = function()
								return aJ.statusText
							end,
						}
					end
					do
						local aJ = {
							noclipOriginals = {},
							noAnimConn = nil,
							noAnimAnimator = nil,
							charAddedConn = nil,
							wasFrozen = _F,
							wasRagdoll = _F,
							wasWalkSpeed = _F,
							wasFly = _F,
						}
						local function aK()
							for aL, aM in _pr(aJ.noclipOriginals) do
								if _tf(aL) == "Instance" and aL.Parent and aL:IsA("BasePart") then
									_pc(function()
										aL.CanCollide = aM
									end)
								end
							end
							table.clear(aJ.noclipOriginals)
						end
						local function aL()
							local aM = aD.Spatial.GetCharacter(ax)
							if not aM then
								return
							end
							for _, aN in _ip(aM:GetDescendants()) do
								if aN:IsA("BasePart") and aN.CanCollide then
									if aJ.noclipOriginals[aN] == nil then
										aJ.noclipOriginals[aN] = _T
									end
									aN.CanCollide = _F
								end
							end
						end
						local function aM(aN)
							ak.NoclipEnabled = aN == _T
							if not ak.NoclipEnabled then
								aK()
							else
								aL()
							end
						end
						local function aN(aO, aP)
							if aP ~= nil then
								ak.WalkSpeed = _mc(_tn(aP) or 32, 1, 500)
							end
							ak.WalkSpeedEnabled = aO == _T
							local aQ = aD.Spatial.GetHumanoid(ax)
							if aQ then
								if ak.WalkSpeedEnabled then
									aQ.WalkSpeed = _mc(_tn(ak.WalkSpeed) or 32, 1, 500)
								else
									aQ.WalkSpeed = 16
								end
							end
						end
						local function aO(aP, aQ)
							if aQ ~= nil then
								ak.FlySpeed = _mc(_tn(aQ) or 55, 10, 400)
							end
							ak.FlyEnabled = aP == _T
							local aR = aD.Spatial.GetHumanoid(ax)
							if aR then
								aR.PlatformStand = ak.FlyEnabled or (ak.RagdollEnabled == _T)
							end
						end
						local function aP(aQ)
							ak.FreezeEnabled = aQ == _T
							local aR = aD.Spatial.GetRoot(ax)
							if aR then
								_pc(function()
									aR.Anchored = ak.FreezeEnabled
								end)
							end
						end
						local function aQ(aR)
							ak.RagdollEnabled = aR == _T
							local aS = aD.Spatial.GetHumanoid(ax)
							if aS then
								_pc(function()
									aS.PlatformStand = ak.RagdollEnabled or (ak.FlyEnabled == _T)
								end)
							end
						end
						local function aR(aS)
							ak.GhostMode = aS == _T
							local aT = aD.Spatial.GetCharacter(ax)
							if not aT then
								return
							end
							if type(ah.setGhostVisibility) == "function" then
								ah.setGhostVisibility(aT, ak.GhostMode)
								return
							end
							for _, aU in _ip(aT:GetDescendants()) do
								if aU:IsA("BasePart") or aU:IsA("Decal") then
									if ak.GhostMode then
										if aU:GetAttribute("_kenOrigTrans") == nil then
											aU:SetAttribute("_kenOrigTrans", aU.Transparency)
										end
										aU.Transparency = 1
									else
										local aV = aU:GetAttribute("_kenOrigTrans")
										if aV ~= nil then
											aU.Transparency = aV
											aU:SetAttribute("_kenOrigTrans", nil)
										end
									end
								end
							end
						end
						local function aS()
							if aJ.noAnimConn then
								_pc(function()
									aJ.noAnimConn:Disconnect()
								end)
								aJ.noAnimConn = nil
							end
							aJ.noAnimAnimator = nil
						end
						local function aT(aU)
							aS()
							if not ak.NoAnimEnabled then
								return
							end
							local aV = aU or aD.Spatial.GetCharacter(ax)
							if not aV then
								return
							end
							local aW = aV:FindFirstChildOfClass("Humanoid")
							local aX = aW and aW:FindFirstChildOfClass("Animator")
							if not aX then
								return
							end
							for _, aY in _ip(aX:GetPlayingAnimationTracks()) do
								_pc(aY.Stop, aY, 0)
							end
							aJ.noAnimAnimator = aX
							aJ.noAnimConn = aX.AnimationPlayed:Connect(function(aY)
								if ak.NoAnimEnabled and not S.Unloaded then
									task.defer(pcall, aY.Stop, aY, 0)
								end
							end)
						end
						local function aU(aV)
							ak.NoAnimEnabled = aV == _T
							if ak.NoAnimEnabled then
								aT(nil)
							else
								aS()
							end
						end
						local function aV(aW)
							ak.BigHeadEnabled = aW == _T
							local aX = aD.Spatial.GetCharacter(ax)
							if not aX then
								if ak.BigHeadEnabled then
									aI("Big Head", "No active character found", 2, "Error")
								end
								return _F
							end
							local aY = aX:FindFirstChild("HeadScale")
							if aY and aY:IsA("NumberValue") then
								aY.Value = ak.BigHeadEnabled and 3 or 1
								return _T
							end
							local aZ = aD.Spatial.GetHumanoid(ax)
							local hs = aZ and aZ:FindFirstChild("HeadScale")
							if hs and hs:IsA("NumberValue") then
								hs.Value = ak.BigHeadEnabled and 3 or 1
								return _T
							end
							if ak.BigHeadEnabled then
								ak.BigHeadEnabled = _F
								aI("Big Head", "R15 HeadScale not present (R6 rig)", 2, "Info")
							end
							return _F
						end
						local function aW(aX)
							local aY = aD.Spatial.GetRoot(ax)
							if not aY then
								aI("Launch", "No HumanoidRootPart found", 2, "Error")
								return _F
							end
							if aX then
								aY.AssemblyLinearVelocity = _vn(math.random(-30, 30), 1400, math.random(-30, 30))
							else
								aY.AssemblyLinearVelocity = _vn(math.random(-80, 80), 320, math.random(-80, 80))
							end
							return _T
						end
						if ax and ax.CharacterAdded then
							aJ.charAddedConn = ax.CharacterAdded:Connect(function(aX)
								if S.Unloaded then
									return
								end
								_tkw(0.25)
								if S.Unloaded then
									return
								end
								table.clear(aJ.noclipOriginals)
								if ak.GhostMode then
									aR(_T)
								end
								if ak.NoAnimEnabled then
									aT(aX)
								end
								if ak.WalkSpeedEnabled then
									aN(_T, ak.WalkSpeed)
								end
								if ak.FreezeEnabled then
									aP(_T)
								end
								if ak.RagdollEnabled then
									aQ(_T)
								end
								if ak.BigHeadEnabled then
									aV(_T)
								end
							end)
							aH("WorldExt_CharAdded", aJ.charAddedConn)
						end
						_tin(S.StepHooks, {
							name = "KEN_MovementPhysicsStep",
							fn = function()
								if S.Unloaded then
									return
								end
								if ak.NoclipEnabled then
									aL()
								elseif next(aJ.noclipOriginals) ~= nil then
									aK()
								end
								local aX = aD.Spatial.GetHumanoid(ax)
								if aX then
									if ak.WalkSpeedEnabled and al.WalkSpeedLoop == nil then
										local aY = _mc(_tn(ak.WalkSpeed) or 32, 1, 500)
										if aX.WalkSpeed ~= aY then
											aX.WalkSpeed = aY
										end
										aJ.wasWalkSpeed = _T
									elseif not ak.WalkSpeedEnabled and aJ.wasWalkSpeed then
										aJ.wasWalkSpeed = _F
										aX.WalkSpeed = 16
									end
									if ak.RagdollEnabled then
										if not aX.PlatformStand then
											aX.PlatformStand = _T
										end
										aJ.wasRagdoll = _T
									elseif aJ.wasRagdoll then
										aJ.wasRagdoll = _F
										if not ak.FlyEnabled then
											aX.PlatformStand = _F
										end
									end
									if ak.NoAnimEnabled then
										local aY = aX:FindFirstChildOfClass("Animator")
										if aY and aY ~= aJ.noAnimAnimator then
											aT(nil)
										end
									end
								end
								local aY = aD.Spatial.GetRoot(ax)
								if aY then
									if ak.FreezeEnabled then
										if not aY.Anchored then
											aY.Anchored = _T
										end
										aJ.wasFrozen = _T
									elseif aJ.wasFrozen then
										aJ.wasFrozen = _F
										aY.Anchored = _F
									end
								end
							end,
						})
						_tin(S.RenderHooks, {
							name = "KEN_MovementRenderStep",
							fn = function(dt)
								if S.Unloaded then
									return
								end
								local aX = _mc(_tn(dt) or 0.016, 0.001, 0.1)
								local aY = aD.Spatial.GetRoot(ax)
								local aZ = aD.Spatial.GetHumanoid(ax)
								if not aY or not aZ then
									return
								end
								if ak.CFrameWalkBypass and al.CFrameWalkBypass == nil then
									if aZ.Health > 0 and aZ.WalkSpeed == 0 and aZ.MoveDirection.Magnitude > 0 then
										local a0 = _mc(_tn(ao("CFrameBypassSpeed", ak.CFrameBypassSpeed)) or 16, 4, 150)
										aY.CFrame = aY.CFrame + aZ.MoveDirection * a0 * aX
									end
								end
								if ak.SpinEnabled and not aD.Traversal.IsActive() then
									local a0 = _mc(_tn(ao("SpinSpeed", ak.SpinSpeed)) or 12, 1, 60)
									aY.CFrame = aY.CFrame * _ca(0, a0 * aX, 0)
								end
								if ak.FlyEnabled and al.FlyLoop == nil then
									local a0 = workspace.CurrentCamera
									if a0 then
										local a1 = _V3.zero
										if as:IsKeyDown(Enum.KeyCode.W) then
											a1 = a1 + a0.CFrame.LookVector
										end
										if as:IsKeyDown(Enum.KeyCode.S) then
											a1 = a1 - a0.CFrame.LookVector
										end
										if as:IsKeyDown(Enum.KeyCode.A) then
											a1 = a1 - a0.CFrame.RightVector
										end
										if as:IsKeyDown(Enum.KeyCode.D) then
											a1 = a1 + a0.CFrame.RightVector
										end
										if as:IsKeyDown(Enum.KeyCode.Space) then
											a1 = a1 + _vn(0, 1, 0)
										end
										if as:IsKeyDown(Enum.KeyCode.LeftShift) then
											a1 = a1 - _vn(0, 1, 0)
										end
										if a1.Magnitude > 0 then
											local a2 = _mc(_tn(ak.FlySpeed) or 55, 10, 400)
											aY.CFrame = aY.CFrame + a1.Unit * a2 * aX
										end
										aY.AssemblyLinearVelocity = _V3.zero
									end
								end
							end,
						})
						_tin(S.UnloadHooks, function()
							ak.NoclipEnabled = _F
							ak.FreezeEnabled = _F
							ak.RagdollEnabled = _F
							ak.NoAnimEnabled = _F
							ak.SpinEnabled = _F
							ak.FlyEnabled = _F
							ak.WalkSpeedEnabled = _F
							ak.BigHeadEnabled = _F
							aK()
							aS()
							an("WorldExt_CharAdded")
							local aX = aD.Spatial.GetRoot(ax)
							if aX then
								_pc(function()
									aX.Anchored = _F
								end)
							end
							local aY = aD.Spatial.GetHumanoid(ax)
							if aY then
								_pc(function()
									aY.PlatformStand = _F
									aY.WalkSpeed = 16
								end)
							end
						end)
						aD.Movement = {
							SetNoclip = aM,
							SetWalkSpeed = aN,
							SetFly = aO,
							SetFreeze = aP,
							SetRagdoll = aQ,
							SetGhost = aR,
							SetNoAnim = aU,
							SetBigHead = aV,
							TriggerLaunch = aW,
							RestoreNoclip = aK,
						}
					end
					do
						local aJ = {
							activeWaypointPos = nil,
							activeWaypointInst = nil,
							activeWaypointLabel = "None",
							waypointSource = "None",
							waypointUpdatedAt = 0,
							waypointTimerStart = 0,
							runsCompleted = 0,
							lastJobTick = 0,
							lastRemoteProbe = 0,
							remoteHooked = _F,
							pushedCount = 0,
							statusText = "Idle",
							timerText = "Timer is off",
							statusLabel = nil,
							timerLabel = nil,
						}
						local function aK(aL)
							local n = _mx(0, _mf(_tn(aL) or 0))
							if n >= 3600 then
								return _sf("%dh %02dm", _mf(n / 3600), _mf((n % 3600) / 60))
							elseif n >= 60 then
								return _sf("%dm %02ds", _mf(n / 60), n % 60)
							end
							return _sf("%ds", n)
						end
						local function aL(aM)
							if _tf(aM) ~= "Instance" then
								return _F
							end
							if type(ah.clickButtonObject) == "function" then
								if ah.clickButtonObject(aM) then
									return _T
								end
							end
							local aN = aE("fireclickdetector")
							local cd = aM:IsA("ClickDetector") and aM
								or aM:FindFirstChildOfClass("ClickDetector")
								or aM:FindFirstChildWhichIsA("ClickDetector", _T)
							if cd and type(aN) == "function" then
								local ok = _pc(aN, cd)
								if ok then
									return _T
								end
							end
							local aO = aE("fireproximityprompt")
							local aP = aM:IsA("ProximityPrompt") and aM
								or aM:FindFirstChildOfClass("ProximityPrompt")
								or aM:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if aP and type(aO) == "function" then
								local ok = _pc(aO, aP)
								if ok then
									return _T
								end
							end
							local aQ = aE("firetouchinterest")
							local aR = aD.Spatial.GetRoot(ax)
							local aS = aM:IsA("BasePart") and aM or aM:FindFirstChildWhichIsA("BasePart", _T)
							if aS and aR and type(aQ) == "function" then
								_pc(aQ, aR, aS, 0)
								_tkw(0.05)
								_pc(aQ, aR, aS, 1)
								return _T
							end
							return _F
						end
						local function aM(aN)
							if _tf(aN) == "Vector3" then
								return aN, nil, "Pushed Vector3"
							elseif _tf(aN) == "CFrame" then
								return aN.Position, nil, "Pushed CFrame"
							elseif _tf(aN) == "Instance" then
								return aD.Spatial.ResolvePosition(aN), aN, aN.Name
							elseif type(aN) == "table" then
								local aO = aN.Position
									or aN.position
									or aN.Pos
									or aN.pos
									or aN.Target
									or aN.target
									or aN.Part
									or aN.part
									or aN.CFrame
									or aN.cframe
									or aN[1]
								local aP = aD.Spatial.ResolvePosition(aO)
								local aQ = _tf(aO) == "Instance" and aO or nil
								local aR =
									_ts(aN.Name or aN.name or aN.Label or (aQ and aQ.Name) or "Roadwork Waypoint")
								return aP, aQ, aR
							end
							return nil, nil, nil
						end
						local function aN()
							if aJ.remoteHooked then
								return
							end
							local aO = os.clock()
							if (aO - aJ.lastRemoteProbe) < 2.0 then
								return
							end
							aJ.lastRemoteProbe = aO
							for _, aP in _ip({ "RoadworkWaypointPush", "WaypointPush", "ErrandPush", "JobWaypoint" }) do
								local aQ = aq and aq:FindFirstChild(aP, _T)
								if aQ and aQ:IsA("RemoteEvent") then
									aJ.remoteHooked = _T
									local aR = aQ.OnClientEvent:Connect(function(aS, aT)
										if S.Unloaded then
											return
										end
										local aU, aV, aW = aM(aS)
										if not aU and aT ~= nil then
											aU, aV, aW = aM(aT)
										end
										if aU then
											aJ.activeWaypointPos = aU
											aJ.activeWaypointInst = aV
											aJ.activeWaypointLabel = aW or aP
											aJ.waypointSource = aP
											aJ.waypointUpdatedAt = os.clock()
											if aJ.waypointTimerStart == 0 then
												aJ.waypointTimerStart = os.clock()
											end
											aJ.pushedCount += 1
										else
											aJ.activeWaypointPos = nil
											aJ.activeWaypointInst = nil
											aJ.waypointSource = aP .. " (Cleared)"
										end
									end)
									aH("WorldExt_Waypoint_" .. aP, aR)
									break
								end
							end
						end
						local function aO()
							local aP = aD.Spatial.GetRoot(ax)
							local aQ = aP and aP.Position or nil
							local aR = nil
							local aS = nil
							local aT = math.huge
							local aU = "Workspace Marker"
							for _, aV in _ip({
								"Waypoints",
								"RoadworkWaypoints",
								"Roadwork",
								"Errands",
								"Deliveries",
								"Jobs",
								"JobWaypoints",
							}) do
								local aW = workspace:FindFirstChild(aV)
								if aW then
									for _, aX in _ip(aW:GetChildren()) do
										local aY = _T
										if
											aX:IsA("BasePart")
											and aX.Transparency >= 0.99
											and not aX:FindFirstChildOfClass("BillboardGui")
											and not aX:FindFirstChildOfClass("ProximityPrompt")
											and not aX:FindFirstChildOfClass("TouchTransmitter")
										then
											aY = _F
										end
										if aY then
											local aZ = aD.Spatial.ResolvePosition(aX)
											if aZ then
												local a0 = aQ and (aZ - aQ).Magnitude or 0
												if a0 < aT then
													aT = a0
													aR = aX
													aS = aZ
													aU = aV .. "/" .. aX.Name
												end
											end
										end
									end
								end
							end
							return aR, aS, aU
						end
						local function aP()
							aN()
							if aJ.activeWaypointPos then
								local aQ = aJ.activeWaypointInst
								if aQ and not aQ.Parent then
									aJ.activeWaypointPos = nil
									aJ.activeWaypointInst = nil
								elseif (os.clock() - aJ.waypointUpdatedAt) < 45 then
									return aJ.activeWaypointInst or aJ.activeWaypointPos,
										aJ.activeWaypointPos,
										aJ.activeWaypointLabel,
										aJ.waypointSource
								end
							end
							if ao("JobUseBillboard", ak.JobUseBillboard) ~= _F then
								local aQ = aD.Spatial.ListActiveBillboards(nil)
								for _, bb in _ip(aQ) do
									local aR = _slw(bb.name .. " " .. bb.text)
									if
										_sfi(aR, "way", 1, _T)
										or _sfi(aR, "road", 1, _T)
										or _sfi(aR, "job", 1, _T)
										or _sfi(aR, "deliver", 1, _T)
										or _sfi(aR, "drop", 1, _T)
										or _sfi(aR, "errand", 1, _T)
										or _sfi(aR, "crate", 1, _T)
										or _sfi(aR, "target", 1, _T)
										or _sfi(aR, "stud", 1, _T)
									then
										return bb.adornee, bb.position, bb.text, "BillboardGui"
									end
								end
								if aQ[1] then
									return aQ[1].adornee, aQ[1].position, aQ[1].text, "BillboardGui"
								end
							end
							local aQ, aR, aS = aO()
							if aR then
								return aQ or aR, aR, aS, "Workspace"
							end
							return nil, nil, "None", "None"
						end
						local function aQ()
							local aR = aD.Spatial.GetCharacter(ax)
							local aS = aD.Spatial.GetHumanoid(ax)
							local aT = ax and ax:FindFirstChild("Backpack")
							if not aR or not aS or not aT then
								return _F, "Missing character/backpack"
							end
							local aU, aV = aD.Stats.FindRoadworkTool()
							if not aU then
								if ao("JobSkipOwnedTool", ak.JobSkipOwnedTool) == _T then
									return _F, "Roadwork tool not owned"
								end
								local aW = workspace:FindFirstChild("BuyButtons")
								local aX = aW and aW:FindFirstChild("Roadwork")
								if aX then
									aL(aX)
									aJ.statusText = "Buying Roadwork"
									return _F, "Requested Roadwork purchase"
								end
								return _F, "Roadwork BuyButton not found"
							end
							if not aV and aU:IsA("Tool") then
								_pc(aS.EquipTool, aS, aU)
							end
							if aU:IsA("Tool") then
								_pc(aU.Activate, aU)
							end
							return _T
						end
						local function aR()
							local aS = _tn(ao("JobMaxRuns", ak.JobMaxRuns)) or 0
							if aS > 0 and aJ.runsCompleted >= aS then
								ak.AutoRoadworkWaypoints = _F
								ak.AutoErrandRunner = _F
								aJ.statusText = _sf("Reached max runs (%d)", aS)
								return _F
							end
							local aT = aD.Spatial.GetRoot(ax)
							if not aT then
								aJ.statusText = "Waiting for character"
								return _F
							end
							if ak.AutoRoadworkWaypoints then
								aQ()
							end
							local aU, aV, aW, aX = aP()
							if not aV then
								if ak.AutoErrandRunner then
									local aY = aq and aq:FindFirstChild("JobsCommand", _T)
									if aY and aY:IsA("RemoteEvent") then
										_pc(aY.FireServer, aY, "Start")
										aJ.statusText = "Fired JobsCommand"
										return _T
									elseif aY and aY:IsA("RemoteFunction") then
										_pc(aY.InvokeServer, aY, "Start")
										aJ.statusText = "Invoked JobsCommand"
										return _T
									end
								end
								aJ.statusText = "Scanning for waypoint / errand"
								return _F
							end
							if aJ.waypointTimerStart == 0 then
								aJ.waypointTimerStart = os.clock()
							end
							local aY = (aV - aT.Position).Magnitude
							aJ.activeWaypointLabel = aW
							aJ.waypointSource = aX
							if aY > (_tn(ak.WorldArrivalThreshold) or 4.5) then
								aJ.statusText = _sf("Moving to %s (%.0f studs)", _ts(aW), aY)
								if not aD.Traversal.IsActive() then
									aD.Traversal.MoveTo(aU or aV, {
										mode = ao("WorldTraversalMode", ak.WorldTraversalMode),
										speed = ao("WorldTweenSpeed", ak.WorldTweenSpeed),
										onComplete = function()
											if _tf(aU) == "Instance" then
												aL(aU)
											end
											aJ.runsCompleted += 1
											aJ.activeWaypointPos = nil
											aJ.activeWaypointInst = nil
										end,
									})
								end
								return _T
							end
							if _tf(aU) == "Instance" then
								aL(aU)
							end
							aJ.runsCompleted += 1
							aJ.activeWaypointPos = nil
							aJ.activeWaypointInst = nil
							aJ.statusText = _sf("Completed %s (#%d)", _ts(aW), aJ.runsCompleted)
							return _T
						end
						local function aS()
							aJ.runsCompleted = 0
							aJ.pushedCount = 0
							aJ.waypointTimerStart = 0
							aJ.activeWaypointPos = nil
							aJ.activeWaypointInst = nil
							aJ.statusText = "Counters reset"
							aJ.timerText = "Timer is off"
						end
						aN()
						_tin(S.StepHooks, {
							name = "KEN_JobsWaypointRunner",
							fn = function()
								if S.Unloaded then
									return
								end
								local aT = (ak.AutoRoadworkWaypoints == _T) or (ak.AutoErrandRunner == _T)
								if aT then
									if aJ.waypointTimerStart == 0 then
										aJ.waypointTimerStart = os.clock()
									end
									aJ.timerText = "Waypoint Timer: " .. aK(os.clock() - aJ.waypointTimerStart)
									local aU = _mc(_tn(ao("JobActionCadence", ak.JobActionCadence)) or 0.65, 0.15, 5.0)
									local aV = os.clock()
									if (aV - aJ.lastJobTick) >= aU then
										aJ.lastJobTick = aV
										aR()
									end
								else
									if aJ.waypointTimerStart ~= 0 then
										aJ.waypointTimerStart = 0
									end
									aJ.timerText = "Timer is off"
								end
							end,
						})
						_tin(S.UnloadHooks, function()
							ak.AutoRoadworkWaypoints = _F
							ak.AutoErrandRunner = _F
							aJ.activeWaypointPos = nil
							aJ.activeWaypointInst = nil
						end)
						aD.Jobs = {
							State = aJ,
							ResolveWaypoint = aP,
							EnsureRoadwork = aQ,
							RunCycle = aR,
							ResetCounters = aS,
							TriggerInteractable = aL,
							FormatClock = aK,
						}
					end
					do
						local aJ = {
							npcList = {},
							npcMeta = {},
							buyList = {},
							buyMeta = {},
							lastAutoBuy = 0,
							lastAutoOrder = 0,
							lastScanAt = 0,
						}
						local function aK(aL)
							if type(ah.getNpcLabel) == "function" then
								local ok, aM = _pc(ah.getNpcLabel, aL)
								if ok and type(aM) == "string" and #aM > 0 then
									return aM
								end
							end
							if not aL then
								return ""
							end
							local aM = aL:GetAttribute("npcid")
								or aL:GetAttribute("npcId")
								or aL:GetAttribute("NpcName")
							if type(aM) == "string" and #aM > 0 then
								return aM
							end
							return aL.Name
						end
						local function aL()
							local aM = {}
							local aN = {}
							local aO = {}
							local aP = aD.Spatial.GetRoot(ax)
							local aQ = aP and aP.Position or nil
							for _, aR in _ip({ "NPCs", "Trainers" }) do
								local aS = workspace:FindFirstChild(aR)
								if aS then
									for _, aT in _ip(aS:GetChildren()) do
										if aT:IsA("Model") then
											local aU = aT.Name
											if not aO[aU] then
												aO[aU] = _T
												_tin(aM, aU)
												local aV = aD.Spatial.ResolvePosition(aT)
												aN[aU] = {
													name = aU,
													label = aK(aT),
													folder = aR,
													model = aT,
													position = aV,
													distance = (aQ and aV) and (aV - aQ).Magnitude or 0,
													hasPrompt = aT:FindFirstChildWhichIsA("ProximityPrompt", _T) ~= nil,
													hasClick = aT:FindFirstChildWhichIsA("ClickDetector", _T) ~= nil,
												}
											end
										end
									end
								end
							end
							table.sort(aM)
							aJ.npcList = aM
							aJ.npcMeta = aN
							return aM, aN
						end
						local function aM(aN)
							if type(aN) ~= "string" or #aN == 0 then
								return nil
							end
							for _, aO in _ip({ "NPCs", "Trainers" }) do
								local aP = workspace:FindFirstChild(aO)
								local aQ = aP and aP:FindFirstChild(aN)
								if aQ then
									return aQ, aO
								end
							end
							local aO = _slw(aN)
							for _, aP in _ip({ "NPCs", "Trainers" }) do
								local aQ = workspace:FindFirstChild(aP)
								if aQ then
									for _, aR in _ip(aQ:GetChildren()) do
										if _slw(aR.Name) == aO or _slw(aK(aR)) == aO then
											return aR, aP
										end
									end
								end
							end
							return nil
						end
						local function aN(aO, aP)
							aP = type(aP) == "table" and aP or {}
							local aQ = aO or ao("NPCTarget", ak.NPCTarget)
							local aR = aM(aQ)
							if not aR then
								aI("NPC", "Target NPC not found: " .. _ts(aQ), 2, "Error")
								return _F
							end
							local aS = aD.Spatial.ResolveCFrame(aR, _cf(0, 0, 4))
							if not aS then
								aI("NPC", "Unable to resolve NPC CFrame", 2, "Error")
								return _F
							end
							local aT = aP.useTween
							if aT == nil then
								aT = ao("NpcUseTween", ak.NpcUseTween) == _T
							end
							local aU = aP.interact
							if aU == nil then
								aU = ao("NpcAutoInteract", ak.NpcAutoInteract) == _T
							end
							local aV = aT and (ao("WorldTraversalMode", ak.WorldTraversalMode) or "Tween") or "Instant"
							if aV == "Walk" and not aT then
								aV = "Instant"
							end
							return aD.Traversal.MoveTo(aS, {
								mode = aV,
								speed = ao("WorldTweenSpeed", ak.WorldTweenSpeed),
								preserveRotation = _F,
								onComplete = function()
									if aU then
										aD.Jobs.TriggerInteractable(aR)
									end
								end,
							})
						end
						local function aO(aP)
							local aQ = aP or ao("NPCTarget", ak.NPCTarget)
							local aR = aM(aQ)
							if not aR then
								aI("NPC", "Target NPC not found", 2, "Error")
								return _F
							end
							local aS = aD.Spatial.GetRoot(ax)
							local aT = aD.Spatial.ResolvePosition(aR)
							if aS and aT and (aT - aS.Position).Magnitude > 10 then
								return aN(aQ, { interact = _T })
							end
							local ok = aD.Jobs.TriggerInteractable(aR)
							if ok then
								aI("NPC", "Interacted with " .. aR.Name, 2)
							else
								aI("NPC", "No ClickDetector or ProximityPrompt on " .. aR.Name, 2, "Info")
							end
							return ok
						end
						local function aP()
							local aQ = {}
							local aR = {}
							local aS = workspace:FindFirstChild("BuyButtons")
							local aT = aD.Spatial.GetRoot(ax)
							local aU = aT and aT.Position or nil
							if aS then
								for _, aV in _ip(aS:GetChildren()) do
									_tin(aQ, aV.Name)
									local aW = aD.Spatial.ResolvePosition(aV)
									local cd = aV:FindFirstChildOfClass("ClickDetector")
										or aV:FindFirstChildWhichIsA("ClickDetector", _T)
									local pp = aV:FindFirstChildOfClass("ProximityPrompt")
										or aV:FindFirstChildWhichIsA("ProximityPrompt", _T)
									local aX = aC[aV.Name] and "Food" or (
											aV.Name == "Roadwork" and "Training" or "Shop"
										)
									aR[aV.Name] = {
										name = aV.Name,
										instance = aV,
										category = aX,
										position = aW,
										distance = (aU and aW) and (aW - aU).Magnitude or 0,
										maxDist = (cd and cd.MaxActivationDistance)
											or (pp and pp.MaxActivationDistance)
											or 12,
										price = aV:GetAttribute("Price") or aV:GetAttribute("Cost"),
									}
								end
							end
							table.sort(aQ)
							aJ.buyList = aQ
							aJ.buyMeta = aR
							return aQ, aR
						end
						local function aQ(aR, aS, aT)
							local aU = aR or ao("BuyTarget", ak.BuyTarget)
							if type(aU) ~= "string" or #aU == 0 then
								return _F, "No item selected"
							end
							local aV = workspace:FindFirstChild("BuyButtons")
							local aW = aV and aV:FindFirstChild(aU)
							if not aW then
								return _F, "BuyButton not found"
							end
							local aX = _mc(_mf(_tn(aS) or _tn(ao("BuyQuantity", ak.BuyQuantity)) or 1), 1, 25)
							local aY = aT
							if aY == nil then
								aY = ao("ShopMoveToButton", ak.ShopMoveToButton) == _T
							end
							local aZ = aD.Spatial.GetRoot(ax)
							local a0 = aD.Spatial.ResolvePosition(aW)
							local cd = aW:FindFirstChildOfClass("ClickDetector")
								or aW:FindFirstChildWhichIsA("ClickDetector", _T)
							local pp = aW:FindFirstChildOfClass("ProximityPrompt")
								or aW:FindFirstChildWhichIsA("ProximityPrompt", _T)
							local a1 = (cd and cd.MaxActivationDistance) or (pp and pp.MaxActivationDistance) or 14
							if aY and aZ and a0 and (a0 - aZ.Position).Magnitude > (a1 - 1) then
								aD.Traversal.MoveTo(a0 + _vn(0, 2, 0), {
									mode = ao("WorldTraversalMode", ak.WorldTraversalMode),
									speed = ao("WorldTweenSpeed", ak.WorldTweenSpeed),
									onComplete = function()
										for i = 1, aX do
											if S.Unloaded then
												break
											end
											aD.Jobs.TriggerInteractable(aW)
											if i < aX then
												_tkw(0.15)
											end
										end
									end,
								})
								return _T, "Moving to BuyButton"
							end
							local a2 = _F
							for i = 1, aX do
								if S.Unloaded then
									break
								end
								if aD.Jobs.TriggerInteractable(aW) then
									a2 = _T
								end
								if i < aX then
									_tkw(0.15)
								end
							end
							return a2, a2 and "Triggered" or "Missing ClickDetector/Prompt"
						end
						local function aR(aS, aT, aU)
							local aV = aq and aq:FindFirstChild("AutoEatConfigSet", _T)
							if not aV or not aV:IsA("RemoteEvent") then
								return _F, "AutoEatConfigSet remote not found"
							end
							local aW =
								_mc(_tn(aT) or _tn(ao("EatHungerThreshold", ak.EatHungerThreshold)) or 70, 5, 100)
							local aX =
								_mc(_tn(aU) or _tn(ao("EatProteinThreshold", ak.EatProteinThreshold)) or 35, 0, 100)
							local ok = _pc(aV.FireServer, aV, { Enabled = aS ~= _F, Hunger = aW, Protein = aX })
							return ok, ok and "Synced AutoEatConfigSet" or "Remote error"
						end
						local function aS(aT, aU, aV)
							local aW = aT or ao("SelectedFood", ak.SelectedFood) or "Double Patty"
							local aX = _mc(_mf(_tn(aU) or _tn(ao("OrderFoodQty", ak.OrderFoodQty)) or 1), 1, 20)
							local aY = aV
							if aY == nil then
								aY = ao("SkipOrderIfOwned", ak.SkipOrderIfOwned) == _T
							end
							if aY then
								local aZ = aD.Stats.CountFood()
								if aZ > 0 then
									return _F, "Food already in Backpack/Character"
								end
							end
							local aZ = aq and aq:FindFirstChild("KenEatsOrder", _T)
							if aZ and aZ:IsA("RemoteEvent") then
								local ok = _pc(aZ.FireServer, aZ, { [aW] = aX })
								if ok then
									return _T, "Ordered via KenEatsOrder"
								end
							elseif aZ and aZ:IsA("RemoteFunction") then
								local ok = _pc(aZ.InvokeServer, aZ, { [aW] = aX })
								if ok then
									return _T, "Ordered via KenEatsOrder"
								end
							end
							return aQ(aW, aX, _T)
						end
						_tin(S.StepHooks, {
							name = "KEN_ShopAndFoodRunner",
							fn = function()
								if S.Unloaded then
									return
								end
								local aT = os.clock()
								if ak.AutoOrderKenEats and (aT - aJ.lastAutoOrder) >= 3.0 then
									aJ.lastAutoOrder = aT
									local aU = aD.Stats.ReadHunger()
									local aV = _tn(ao("EatHungerThreshold", ak.EatHungerThreshold)) or 70
									if aU <= aV then
										aS(ak.SelectedFood, ak.OrderFoodQty, ak.SkipOrderIfOwned)
									end
								end
							end,
						})
						aD.NPC = { State = aJ, Scan = aL, Find = aM, GetLabel = aK, TeleportTo = aN, Interact = aO }
						aD.Shop =
							{ State = aJ, ScanBuyButtons = aP, BuyItem = aQ, SyncAutoEatConfig = aR, OrderKenEats = aS }
					end
					do
						local aJ = {
							landmarks = {},
							landmarkMap = {},
							customWaypoints = {},
							customNames = {},
							spectateTarget = nil,
							lastFollowTick = 0,
							lastPlayerRefresh = 0,
						}
						local function aK()
							local aL = {}
							local aM = {}
							local aN = {}
							local aO = aD.Spatial.GetRoot(ax)
							local aP = aO and aO.Position or nil
							local function aQ(aR, aS)
								if type(aR) ~= "string" or #aR == 0 or aN[aR] then
									return
								end
								local cf = aD.Spatial.ResolveCFrame(aS, _vn(0, 3, 0))
								if not cf then
									return
								end
								aN[aR] = _T
								_tin(aL, aR)
								aM[aR] = {
									name = aR,
									cframe = cf,
									position = cf.Position,
									target = aS,
									distance = aP and (cf.Position - aP).Magnitude or 0,
								}
							end
							local aR = workspace:FindFirstChildOfClass("SpawnLocation")
							if aR then
								aQ("SpawnLocation", aR)
							end
							local aS = {
								"Locations",
								"Landmarks",
								"Teleports",
								"Zones",
								"Areas",
								"Buildings",
								"Map",
								"Gyms",
								"Dojos",
								"Shops",
								"Stations",
								"Machines",
							}
							for _, aT in _ip(aS) do
								local aU = workspace:FindFirstChild(aT)
								if aU then
									aQ(aT, aU)
									local aV = 0
									for _, aW in _ip(aU:GetChildren()) do
										if aW:IsA("Model") or aW:IsA("BasePart") or aW:IsA("Folder") then
											aQ(aT .. ": " .. aW.Name, aW)
											aV += 1
											if aV >= 25 then
												break
											end
										end
									end
								end
							end
							local aT = workspace:FindFirstChild("BuyButtons")
							if aT then
								for _, aU in _ip(aT:GetChildren()) do
									aQ("Shop: " .. aU.Name, aU)
								end
							end
							for _, aU in _ip({ "Trainers", "NPCs" }) do
								local aV = workspace:FindFirstChild(aU)
								if aV then
									local aW = 0
									for _, aX in _ip(aV:GetChildren()) do
										if aX:IsA("Model") then
											aQ(aU .. ": " .. aX.Name, aX)
											aW += 1
											if aW >= 25 then
												break
											end
										end
									end
								end
							end
							table.sort(aL)
							aJ.landmarks = aL
							aJ.landmarkMap = aM
							return aL, aM
						end
						local function aL(aM, aN)
							local aO = aM or ao("SelectedLandmark", ak.SelectedLandmark)
							if type(aO) ~= "string" or #aO == 0 then
								aI("Landmarks", "Select a landmark first", 2, "Error")
								return _F
							end
							if not aJ.landmarkMap[aO] then
								aK()
							end
							local aP = aJ.landmarkMap[aO]
							if not aP then
								aI("Landmarks", "Landmark not found: " .. aO, 2, "Error")
								return _F
							end
							local o = type(aN) == "table" and aN or {}
							o.mode = o.mode or ao("WorldTraversalMode", ak.WorldTraversalMode)
							o.speed = o.speed or ao("WorldTweenSpeed", ak.WorldTweenSpeed)
							return aD.Traversal.MoveTo(aP.cframe, o)
						end
						local function aM(aN)
							local aO = aD.Spatial.GetRoot(ax)
							if not aO then
								aI("Waypoints", "No HumanoidRootPart found", 2, "Error")
								return _F
							end
							local aP = _ts(aN or ao("CustomWaypointName", ak.CustomWaypointName) or "")
								:gsub("^%s+", "")
								:gsub("%s+$", "")
							if #aP == 0 then
								aP = "Spot_" .. _ts(#aJ.customNames + 1)
							end
							if not aJ.customWaypoints[aP] then
								_tin(aJ.customNames, aP)
								table.sort(aJ.customNames)
							end
							aJ.customWaypoints[aP] = aO.CFrame
							ak.SelectedCustomWaypoint = aP
							if ai and ai.Options and ai.Options.SelectedCustomWaypoint then
								if ai.Options.SelectedCustomWaypoint.SetValues then
									ai.Options.SelectedCustomWaypoint:SetValues(aJ.customNames)
								end
								if ai.Options.SelectedCustomWaypoint.SetValue then
									ai.Options.SelectedCustomWaypoint:SetValue(aP)
								end
							end
							aI("Waypoints", "Saved waypoint: " .. aP, 2)
							return _T
						end
						local function aN(aO)
							local aP = aO or ao("SelectedCustomWaypoint", ak.SelectedCustomWaypoint)
							local cf = aP and aJ.customWaypoints[aP]
							if not cf then
								aI("Waypoints", "Select a saved waypoint first", 2, "Error")
								return _F
							end
							return aD.Traversal.MoveTo(
								cf,
								{
									mode = ao("WorldTraversalMode", ak.WorldTraversalMode),
									speed = ao("WorldTweenSpeed", ak.WorldTweenSpeed),
								}
							)
						end
						local function aO(aP)
							local aQ = aP or ao("SelectedCustomWaypoint", ak.SelectedCustomWaypoint)
							if not aQ or not aJ.customWaypoints[aQ] then
								return _F
							end
							aJ.customWaypoints[aQ] = nil
							local aR = {}
							for _, aS in _ip(aJ.customNames) do
								if aS ~= aQ then
									_tin(aR, aS)
								end
							end
							aJ.customNames = aR
							ak.SelectedCustomWaypoint = aR[1] or ""
							if
								ai
								and ai.Options
								and ai.Options.SelectedCustomWaypoint
								and ai.Options.SelectedCustomWaypoint.SetValues
							then
								ai.Options.SelectedCustomWaypoint:SetValues(aR)
							end
							aI("Waypoints", "Removed waypoint: " .. aQ, 2)
							return _T
						end
						local function aP()
							local aQ = {}
							if not ap then
								return aQ
							end
							for _, aR in _ip(ap:GetPlayers()) do
								if aR ~= ax then
									_tin(aQ, aR.Name)
								end
							end
							table.sort(aQ)
							return aQ
						end
						local function aQ(aR)
							if _tf(aR) == "Instance" and aR:IsA("Player") then
								return aR
							end
							if type(aR) ~= "string" or #aR == 0 or not ap then
								return nil
							end
							local aS = ap:FindFirstChild(aR)
							if aS and aS:IsA("Player") then
								return aS
							end
							local aT = _slw(aR)
							for _, aU in _ip(ap:GetPlayers()) do
								if aU ~= ax then
									if _slw(aU.Name) == aT or _slw(aU.DisplayName) == aT then
										return aU
									end
								end
							end
							for _, aU in _ip(ap:GetPlayers()) do
								if aU ~= ax then
									if _sfi(_slw(aU.Name), aT, 1, _T) or _sfi(_slw(aU.DisplayName), aT, 1, _T) then
										return aU
									end
								end
							end
							return nil
						end
						local function aR(aS, aT, aU)
							local aV = aQ(aS or ao("SelectedPlayer", ak.SelectedPlayer))
							if not aV then
								aI("Players", "Target player not found", 2, "Error")
								return _F
							end
							local aW = aD.Spatial.GetRoot(aV)
							if not aW then
								aI("Players", aV.Name .. " has no active character", 2, "Error")
								return _F
							end
							local aX = _tn(aT) or _tn(ao("FollowDistance", ak.FollowDistance)) or 3.5
							local aY = aW.CFrame * _cf(0, 0, aX)
							local o = type(aU) == "table" and aU or {}
							o.mode = o.mode or ao("WorldTraversalMode", ak.WorldTraversalMode)
							o.speed = o.speed or ao("WorldTweenSpeed", ak.WorldTweenSpeed)
							o.preserveRotation = _F
							return aD.Traversal.MoveTo(aY, o)
						end
						local function aS()
							local aT = workspace.CurrentCamera
							if not aT then
								return
							end
							local aU = aD.Spatial.GetHumanoid(ax)
							if aU and aT.CameraSubject ~= aU then
								aT.CameraSubject = aU
							end
							aJ.spectateTarget = nil
						end
						local function aT(aU, aV)
							ak.Spectating = aU == _T
							if not ak.Spectating then
								aS()
								return _T
							end
							local aW = aQ(aV or ao("SelectedPlayer", ak.SelectedPlayer))
							if not aW then
								ak.Spectating = _F
								aS()
								aI("Spectate", "Select a valid player first", 2, "Error")
								return _F
							end
							aJ.spectateTarget = aW
							local aX = workspace.CurrentCamera
							local aY = aD.Spatial.GetHumanoid(aW) or aD.Spatial.GetRoot(aW)
							if aX and aY then
								aX.CameraSubject = aY
								return _T
							end
							aI("Spectate", aW.Name .. " has no character to spectate", 2, "Info")
							return _F
						end
						local function aU()
							local aV = aP()
							if
								ai
								and ai.Options
								and ai.Options.SelectedPlayer
								and ai.Options.SelectedPlayer.SetValues
							then
								_pc(ai.Options.SelectedPlayer.SetValues, ai.Options.SelectedPlayer, aV)
							end
							return aV
						end
						if ap then
							if ap.PlayerAdded then
								aH(
									"WorldExtPlrAdded",
									ap.PlayerAdded:Connect(function()
										if not S.Unloaded then
											task.defer(aU)
										end
									end)
								)
							end
							if ap.PlayerRemoving then
								aH(
									"WorldExtPlrRemoving",
									ap.PlayerRemoving:Connect(function(aV)
										if S.Unloaded then
											return
										end
										if aJ.spectateTarget == aV then
											ak.Spectating = _F
											aS()
											if
												ai
												and ai.Options
												and ai.Options.Spectating
												and ai.Options.Spectating.SetValue
											then
												_pc(ai.Options.Spectating.SetValue, ai.Options.Spectating, _F)
											end
										end
										task.defer(aU)
									end)
								)
							end
						end
						_tin(S.StepHooks, {
							name = "KENPlayerSpectateAndFollow",
							fn = function()
								if S.Unloaded then
									return
								end
								if ak.Spectating then
									local aV = aJ.spectateTarget or aQ(ao("SelectedPlayer", ak.SelectedPlayer))
									if aV and aV.Parent == ap then
										local aW = workspace.CurrentCamera
										local aX = aD.Spatial.GetHumanoid(aV) or aD.Spatial.GetRoot(aV)
										if aW and aX and aW.CameraSubject ~= aX then
											aW.CameraSubject = aX
										end
									else
										ak.Spectating = _F
										aS()
									end
								elseif aJ.spectateTarget ~= nil then
									aS()
								end
								if ak.FollowSelectedPlayer then
									local aV = os.clock()
									if (aV - aJ.lastFollowTick) >= 0.18 then
										aJ.lastFollowTick = aV
										local aW = aQ(ao("SelectedPlayer", ak.SelectedPlayer))
										local aX = aW and aD.Spatial.GetRoot(aW)
										local aY = aD.Spatial.GetRoot(ax)
										if aX and aY then
											local aZ = _tn(ao("FollowDistance", ak.FollowDistance)) or 3.5
											local a0 = aX.CFrame * _cf(0, 0, aZ)
											if
												(a0.Position - aY.Position).Magnitude > 2.5
												and not aD.Traversal.IsActive()
											then
												aD.Traversal.MoveTo(
													a0,
													{
														mode = ao("WorldTraversalMode", ak.WorldTraversalMode),
														speed = ao("WorldTweenSpeed", ak.WorldTweenSpeed),
														preserveRotation = _F,
													}
												)
											end
										end
									end
								end
							end,
						})
						_tin(S.UnloadHooks, function()
							ak.Spectating = _F
							ak.FollowSelectedPlayer = _F
							aS()
							an("WorldExtPlrAdded")
							an("WorldExtPlrRemoving")
						end)
						aD.Teleports = {
							State = aJ,
							ScanLandmarks = aK,
							ToLandmark = aL,
							SaveWaypoint = aM,
							ToWaypoint = aN,
							DeleteWaypoint = aO,
							ListPlayers = aP,
							ResolvePlayer = aQ,
							RefreshPlayers = aU,
							ToPlayer = aR,
							SetSpectating = aT,
							RestoreCamera = aS,
						}
					end
					do
						local aJ = { serverIdByLabel = {}, serverLabels = {}, lastFetchAt = 0, statusText = "Ready" }
						local function aK(aL, aM)
							local aN = (aL == "Smallest" or aL == "Asc") and "Asc" or "Desc"
							local aO = _mx(0, _mf(_tn(aM) or _tn(ao("HopMinPlayers", ak.HopMinPlayers)) or 0))
							local aP = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								aN
							)
							local aQ, aR = _pc(game.HttpGet, game, aP)
							if not aQ or type(aR) ~= "string" then
								aJ.statusText = "HttpGet failed"
								return {}, "HttpGet unavailable or failed"
							end
							local aS, aT = _pc(av.JSONDecode, av, aR)
							local aU = (aS and type(aT) == "table" and type(aT.data) == "table") and aT.data or {}
							local aV = {}
							local aW = {}
							for aX, aY in _ip(aU) do
								if type(aY) == "table" and aY.id and aY.id ~= game.JobId then
									local aZ = _tn(aY.playing) or 0
									local a0 = _tn(aY.maxPlayers) or 100
									if aZ < a0 and aZ >= aO then
										local a1 = aY.ping and (_ts(aY.ping) .. " ms") or "? ms"
										local a2 = _sf("#%d  %d/%d players  %s", #aV + 1, aZ, a0, a1)
										_tin(aV, a2)
										aW[a2] = _ts(aY.id)
									end
								end
							end
							if aL == "Lowest Ping" then
								table.sort(aV, function(a, b)
									local pa = _tn(_smt(a, "(%d+)%s*ms")) or 9999
									local pb = _tn(_smt(b, "(%d+)%s*ms")) or 9999
									return pa < pb
								end)
							end
							if #aV == 0 then
								aV[1] = "No other servers"
							end
							aJ.serverLabels = aV
							aJ.serverIdByLabel = aW
							aJ.lastFetchAt = os.clock()
							aJ.statusText = _sf("Found %d server(s)", #aW == 0 and (aW[aV[1]] and 1 or 0) or #aV)
							return aV
						end
						local function aL(aM)
							local aN =
								_ts(aM or ao("JobIDInput", ak.JobIDInput) or ""):gsub("^%s+", ""):gsub("%s+$", "")
							if #aN == 0 then
								aI("Server", "Enter a Job ID first", 2, "Error")
								return _F
							end
							local ok, aO = _pc(au.TeleportToPlaceInstance, au, game.PlaceId, aN, ax)
							if not ok then
								aI("Server", "Teleport failed: " .. _ts(aO), 3, "Error")
								return _F
							end
							return _T
						end
						local function aM(aN)
							local aO = aN or ao("SelectedServerEntry", ak.SelectedServerEntry)
							local id = aO and aJ.serverIdByLabel[aO]
							if not id then
								aI("Server", "Refresh and pick a valid server first", 2, "Error")
								return _F
							end
							return aL(id)
						end
						local function aN()
							local aO = aE("setclipboard")
							if type(aO) ~= "function" then
								aI("Server", "Clipboard API not available", 2, "Error")
								return _F
							end
							local ok = _pc(aO, _ts(game.JobId))
							if ok then
								aI("Server", "Job ID copied to clipboard", 2)
							end
							return ok
						end
						local function aO(aP)
							if type(aP) ~= "string" or #aP == 0 then
								return _F
							end
							local aQ = aE("syn")
							local aR = aE("queue_on_teleport")
								or (type(aQ) == "table" and _rg(aQ, "queue_on_teleport"))
								or aE("queueonteleport")
							if type(aR) ~= "function" then
								return _F
							end
							local ok = _pc(aR, aP)
							return ok
						end
						aD.Server = {
							State = aJ,
							FetchServers = aK,
							JoinJobId = aL,
							JoinSelected = aM,
							CopyJobId = aN,
							QueueOnTeleport = aO,
						}
					end
					do
						if ay then
							local aJ = ay:AddGroupbox("Traversal & Waypoints", "navigation")
							if aF("WorldTraversalMode") then
								aJ:AddDropdown("WorldTraversalMode", {
									Text = "Traversal Mode",
									Values = { "Tween", "Lerp", "Instant", "Walk" },
									Default = ak.WorldTraversalMode,
									Callback = function(aK)
										ak.WorldTraversalMode = aK or "Tween"
									end,
								})
							end
							if aF("WorldTweenSpeed") then
								aJ:AddSlider("WorldTweenSpeed", {
									Text = "Tween / Lerp Speed",
									Default = ak.WorldTweenSpeed,
									Min = 20,
									Max = 350,
									Decimals = 0,
									Suffix = " st/s",
									Callback = function(aK)
										ak.WorldTweenSpeed = _mc(_tn(aK) or 85, 10, 500)
									end,
								})
							end
							if aF("WorldTweenNoclip") then
								aJ:AddToggle("WorldTweenNoclip", {
									Text = "Noclip During Tween",
									Description = "Temporarily disables character collision while moving",
									Default = ak.WorldTweenNoclip,
									Callback = function(aK)
										ak.WorldTweenNoclip = aK == _T
									end,
								})
							end
							if aF("WorldHoverSettle") then
								aJ:AddToggle("WorldHoverSettle", {
									Text = "Zero Velocity On Arrival",
									Default = ak.WorldHoverSettle,
									Callback = function(aK)
										ak.WorldHoverSettle = aK == _T
									end,
								})
							end
							aJ:AddButton({
								Text = "Cancel Active Traversal",
								Callback = function()
									aD.Traversal.Cancel("User cancelled")
									aI("Traversal", "Cancelled active movement", 2)
								end,
							})
							aD.Traversal.State.statusLabel = aJ:AddLabel("Traversal: Idle")
							local aK = ay:AddGroupbox("Jobs, Roadwork & Errands", "briefcase")
							if aF("AutoRoadworkWaypoints") then
								aK:AddToggle("AutoRoadworkWaypoints", {
									Text = "Auto Roadwork Waypoints",
									Description = "Tracks RoadworkWaypointPush & BillboardGui markers and traverses to them",
									Default = ak.AutoRoadworkWaypoints,
									Callback = function(aL)
										ak.AutoRoadworkWaypoints = aL == _T
										if not aL then
											aD.Traversal.Cancel("Roadwork stopped")
										end
									end,
								})
							end
							if aF("AutoErrandRunner") then
								aK:AddToggle("AutoErrandRunner", {
									Text = "Auto Errand / Job Runner",
									Description = "Runs active BillboardGui/Workspace errands and fires JobsCommand",
									Default = ak.AutoErrandRunner,
									Callback = function(aL)
										ak.AutoErrandRunner = aL == _T
										if not aL then
											aD.Traversal.Cancel("Errands stopped")
										end
									end,
								})
							end
							if aF("JobUseBillboard") then
								aK:AddToggle("JobUseBillboard", {
									Text = "Track PlayerGui Billboards",
									Default = ak.JobUseBillboard,
									Callback = function(aL)
										ak.JobUseBillboard = aL == _T
									end,
								})
							end
							if aF("JobSkipOwnedTool") then
								aK:AddToggle("JobSkipOwnedTool", {
									Text = "Skip Buying Roadwork If Missing",
									Default = ak.JobSkipOwnedTool,
									Callback = function(aL)
										ak.JobSkipOwnedTool = aL == _T
									end,
								})
							end
							if aF("JobActionCadence") then
								aK:AddSlider("JobActionCadence", {
									Text = "Job Cycle Cadence (s)",
									Default = ak.JobActionCadence,
									Min = 0.2,
									Max = 3.0,
									Decimals = 2,
									Suffix = " s",
									Callback = function(aL)
										ak.JobActionCadence = _mc(_tn(aL) or 0.65, 0.15, 5.0)
									end,
								})
							end
							if aF("JobMaxRuns") then
								aK:AddSlider("JobMaxRuns", {
									Text = "Max Runs (0 = unlimited)",
									Default = ak.JobMaxRuns,
									Min = 0,
									Max = 100,
									Decimals = 0,
									Callback = function(aL)
										ak.JobMaxRuns = _mx(0, _mf(_tn(aL) or 0))
									end,
								})
							end
							aK:AddButtonRow({
								Text = "Step Waypoint Once",
								Callback = function()
									local ok = aD.Jobs.RunCycle()
									aI("Jobs", ok and aD.Jobs.State.statusText or "No active waypoint found", 2)
								end,
							}, {
								Text = "Reset Job Stats",
								Callback = function()
									aD.Jobs.ResetCounters()
									aI("Jobs", "Cleared waypoint & run counters", 2)
								end,
							})
							aD.Jobs.State.timerLabel = aK:AddLabel("Timer is off")
							aD.Jobs.State.statusLabel = aK:AddLabel("Jobs: Idle")
							local aL = ay:AddGroupbox("NPC, Shop & KenEats Extras", "shopping-bag")
							if aF("NpcUseTween") then
								aL:AddToggle("NpcUseTween", {
									Text = "Tween to NPCs",
									Description = "Uses configured Traversal Mode when teleporting to NPCs",
									Default = ak.NpcUseTween,
									Callback = function(aM)
										ak.NpcUseTween = aM == _T
									end,
								})
							end
							if aF("NpcAutoInteract") then
								aL:AddToggle("NpcAutoInteract", {
									Text = "Auto Interact After NPC TP",
									Default = ak.NpcAutoInteract,
									Callback = function(aM)
										ak.NpcAutoInteract = aM == _T
									end,
								})
							end
							aL:AddButton({
								Text = "Teleport & Interact NPC",
								Callback = function()
									aD.NPC.Interact(ao("NPCTarget", ak.NPCTarget))
								end,
							})
							if aF("ShopMoveToButton") then
								aL:AddToggle("ShopMoveToButton", {
									Text = "Move In Range Before Buy",
									Default = ak.ShopMoveToButton,
									Callback = function(aM)
										ak.ShopMoveToButton = aM == _T
									end,
								})
							end
							if aF("BuyQuantity") then
								aL:AddSlider("BuyQuantity", {
									Text = "Buy Click Quantity",
									Default = ak.BuyQuantity,
									Min = 1,
									Max = 10,
									Decimals = 0,
									Callback = function(aM)
										ak.BuyQuantity = _mc(_mf(_tn(aM) or 1), 1, 25)
									end,
								})
							end
							aL:AddButton({
								Text = "Buy Selected (Range-Safe)",
								Callback = function()
									local ok, aM = aD.Shop.BuyItem(
										ao("BuyTarget", ak.BuyTarget),
										ak.BuyQuantity,
										ak.ShopMoveToButton
									)
									aI("Shop", _ts(aM), 2, ok and "Success" or "Error")
								end,
							})
							if aF("EatHungerThreshold") then
								aL:AddSlider("EatHungerThreshold", {
									Text = "AutoEat Hunger %",
									Default = ak.EatHungerThreshold,
									Min = 10,
									Max = 95,
									Decimals = 0,
									Suffix = "%",
									Callback = function(aM)
										ak.EatHungerThreshold = _tn(aM) or 70
									end,
								})
							end
							if aF("EatProteinThreshold") then
								aL:AddSlider("EatProteinThreshold", {
									Text = "AutoEat Protein %",
									Default = ak.EatProteinThreshold,
									Min = 0,
									Max = 100,
									Decimals = 0,
									Suffix = "%",
									Callback = function(aM)
										ak.EatProteinThreshold = _tn(aM) or 35
									end,
								})
							end
							if aF("OrderFoodQty") then
								aL:AddSlider("OrderFoodQty", {
									Text = "KenEats Order Qty",
									Default = ak.OrderFoodQty,
									Min = 1,
									Max = 10,
									Decimals = 0,
									Callback = function(aM)
										ak.OrderFoodQty = _mc(_mf(_tn(aM) or 1), 1, 20)
									end,
								})
							end
							if aF("SkipOrderIfOwned") then
								aL:AddToggle("SkipOrderIfOwned", {
									Text = "Skip Order If Food Owned",
									Default = ak.SkipOrderIfOwned,
									Callback = function(aM)
										ak.SkipOrderIfOwned = aM == _T
									end,
								})
							end
							if aF("AutoOrderKenEats") then
								aL:AddToggle("AutoOrderKenEats", {
									Text = "Auto Order KenEats Low Hunger",
									Default = ak.AutoOrderKenEats,
									Callback = function(aM)
										ak.AutoOrderKenEats = aM == _T
									end,
								})
							end
							aL:AddButtonRow({
								Text = "Order KenEats Now",
								Callback = function()
									local ok, aM = aD.Shop.OrderKenEats(
										ao("SelectedFood", ak.SelectedFood),
										ak.OrderFoodQty,
										ak.SkipOrderIfOwned
									)
									aI("KenEats", _ts(aM), 2, ok and "Success" or "Info")
								end,
							}, {
								Text = "Sync AutoEat Remote",
								Callback = function()
									local ok, aM =
										aD.Shop.SyncAutoEatConfig(_T, ak.EatHungerThreshold, ak.EatProteinThreshold)
									aI("AutoEat", _ts(aM), 2, ok and "Success" or "Info")
								end,
							})
						end
					end
					do
						if ay then
							local aJ = ay:AddGroupbox("Landmarks & Waypoints", "compass")
							local aK = aD.Teleports.ScanLandmarks()
							if aF("SelectedLandmark") then
								aJ:AddDropdown("SelectedLandmark", {
									Text = "Select Landmark",
									Values = aK,
									Default = aK[1],
									Callback = function(aL)
										ak.SelectedLandmark = _ts(aL or "")
									end,
								})
							end
							aJ:AddButtonRow({
								Text = "Refresh Landmarks",
								Callback = function()
									local aL = aD.Teleports.ScanLandmarks()
									if
										ai
										and ai.Options
										and ai.Options.SelectedLandmark
										and ai.Options.SelectedLandmark.SetValues
									then
										ai.Options.SelectedLandmark:SetValues(aL)
									end
									aI("Landmarks", "Found " .. _ts(#aL) .. " landmark(s)", 2)
								end,
							}, {
								Text = "Teleport Landmark",
								Callback = function()
									aD.Teleports.ToLandmark(ao("SelectedLandmark", ak.SelectedLandmark))
								end,
							})
							if aF("CustomWaypointName") then
								aJ:AddInput("CustomWaypointName", {
									Text = "Custom Waypoint Name",
									Default = ak.CustomWaypointName,
									Placeholder = "Spot1",
									Callback = function(aL)
										ak.CustomWaypointName = _ts(aL or "Spot1")
									end,
								})
							end
							if aF("SelectedCustomWaypoint") then
								aJ:AddDropdown("SelectedCustomWaypoint", {
									Text = "Saved Waypoints",
									Values = aD.Teleports.State.customNames,
									Default = nil,
									Callback = function(aL)
										ak.SelectedCustomWaypoint = _ts(aL or "")
									end,
								})
							end
							aJ:AddButtonRow({
								Text = "Save Current Spot",
								Callback = function()
									aD.Teleports.SaveWaypoint(ao("CustomWaypointName", ak.CustomWaypointName))
								end,
							}, {
								Text = "TP Saved Spot",
								Callback = function()
									aD.Teleports.ToWaypoint(ao("SelectedCustomWaypoint", ak.SelectedCustomWaypoint))
								end,
							})
							aJ:AddButton({
								Text = "Delete Selected Waypoint",
								Callback = function()
									aD.Teleports.DeleteWaypoint(ao("SelectedCustomWaypoint", ak.SelectedCustomWaypoint))
								end,
							})
							local aL = ay:AddGroupbox("Player Teleports & Spectate", "user")
							local aM = aD.Teleports.ListPlayers()
							if aF("SelectedPlayer") then
								aL:AddDropdown("SelectedPlayer", {
									Text = "Select Player",
									Values = aM,
									Default = aM[1],
									Callback = function(aN)
										ak.SelectedPlayer = _ts(aN or "")
									end,
								})
							end
							aL:AddButtonRow({
								Text = "Refresh Players",
								Callback = function()
									local aN = aD.Teleports.RefreshPlayers()
									aI("Players", "Found " .. _ts(#aN) .. " other player(s)", 2)
								end,
							}, {
								Text = "Teleport to Player",
								Callback = function()
									aD.Teleports.ToPlayer(ao("SelectedPlayer", ak.SelectedPlayer), ak.FollowDistance)
								end,
							})
							if aF("Spectating") then
								aL:AddToggle("Spectating", {
									Text = "Spectate Player",
									Default = ak.Spectating,
									Callback = function(aN)
										aD.Teleports.SetSpectating(aN, ao("SelectedPlayer", ak.SelectedPlayer))
									end,
								})
							end
							if aF("FollowSelectedPlayer") then
								aL:AddToggle("FollowSelectedPlayer", {
									Text = "Follow Selected Player",
									Default = ak.FollowSelectedPlayer,
									Callback = function(aN)
										ak.FollowSelectedPlayer = aN == _T
										if not aN then
											aD.Traversal.Cancel("Follow stopped")
										end
									end,
								})
							end
							if aF("FollowDistance") then
								aL:AddSlider("FollowDistance", {
									Text = "Player Offset (studs)",
									Default = ak.FollowDistance,
									Min = 1,
									Max = 20,
									Decimals = 1,
									Suffix = " st",
									Callback = function(aN)
										ak.FollowDistance = _tn(aN) or 3.5
									end,
								})
							end
							local aN = ay:AddGroupbox("Live Character & World Stats", "activity")
							if type(aN.AddTable) == "function" then
								aD.StatsCache.statTable = aN:AddTable(
									"KENLiveStats",
									{
										Columns = 3,
										Rows = {
											{ "100%", "Hunger" },
											{ "100", "Stamina" },
											{ "0", "Cash" },
											{ "0", "Agility" },
											{ "Closed", "Machines" },
											{ "0", "Food Bag" },
										},
									}
								)
							end
							aD.StatsCache.statusLabel = aN:AddLabel("Pos: 0, 0, 0 | Waypoint: None")
						end
					end
					do
						if az then
							local aJ = az:AddGroupbox("Advanced Physics & Movement", "wind")
							if aF("NoclipEnabled") then
								aJ:AddToggle("NoclipEnabled", {
									Text = "Noclip",
									Description = "Disables collisions on your character parts",
									Default = ak.NoclipEnabled,
									Callback = function(aK)
										aD.Movement.SetNoclip(aK)
									end,
								})
							end
							if aF("CFrameBypassSpeed") then
								aJ:AddSlider("CFrameBypassSpeed", {
									Text = "CFrame Bypass Speed",
									Default = ak.CFrameBypassSpeed,
									Min = 8,
									Max = 100,
									Decimals = 0,
									Callback = function(aK)
										ak.CFrameBypassSpeed = _tn(aK) or 16
									end,
								})
							end
							if aF("FreezeEnabled") then
								aJ:AddToggle("FreezeEnabled", {
									Text = "Freeze Character",
									Description = "Anchors HumanoidRootPart in place",
									Default = ak.FreezeEnabled,
									Callback = function(aK)
										aD.Movement.SetFreeze(aK)
									end,
								})
							end
							if aF("RagdollEnabled") then
								aJ:AddToggle("RagdollEnabled", {
									Text = "Ragdoll (PlatformStand)",
									Default = ak.RagdollEnabled,
									Callback = function(aK)
										aD.Movement.SetRagdoll(aK)
									end,
								})
							end
							if aF("NoAnimEnabled") then
								aJ:AddToggle("NoAnimEnabled", {
									Text = "No Animations",
									Description = "Stops active & incoming Animator tracks",
									Default = ak.NoAnimEnabled,
									Callback = function(aK)
										aD.Movement.SetNoAnim(aK)
									end,
								})
							end
							if aF("SpinEnabled") then
								aJ:AddToggle("SpinEnabled", {
									Text = "Spin Character",
									Default = ak.SpinEnabled,
									Callback = function(aK)
										ak.SpinEnabled = aK == _T
									end,
								})
							end
							if aF("SpinSpeed") then
								aJ:AddSlider("SpinSpeed", {
									Text = "Spin Speed",
									Default = ak.SpinSpeed,
									Min = 2,
									Max = 45,
									Decimals = 0,
									Callback = function(aK)
										ak.SpinSpeed = _tn(aK) or 12
									end,
								})
							end
							if aF("BigHeadEnabled") then
								aJ:AddToggle("BigHeadEnabled", {
									Text = "Big Head (R15)",
									Default = ak.BigHeadEnabled,
									Callback = function(aK)
										aD.Movement.SetBigHead(aK)
									end,
								})
							end
							aJ:AddButtonRow({
								Text = "Hop Launch",
								Callback = function()
									aD.Movement.TriggerLaunch(_F)
								end,
							}, {
								Text = "High Launch",
								Color = "Risky",
								Callback = function()
									aD.Movement.TriggerLaunch(_T)
								end,
							})
						end
						if aA then
							local aJ = aA:AddGroupbox("Job ID & Server Browser", "globe")
							if aF("JobIDInput") then
								aJ:AddInput("JobIDInput", {
									Text = "Target Job ID",
									Default = ak.JobIDInput,
									Placeholder = "Paste JobId here...",
									Callback = function(aK)
										ak.JobIDInput = _ts(aK or "")
									end,
								})
							end
							aJ:AddButtonRow({
								Text = "Join Job ID",
								Callback = function()
									aD.Server.JoinJobId(ao("JobIDInput", ak.JobIDInput))
								end,
							}, {
								Text = "Copy Current Job ID",
								Callback = function()
									aD.Server.CopyJobId()
								end,
							})
							if aF("HopMinPlayers") then
								aJ:AddSlider("HopMinPlayers", {
									Text = "Min Players Filter",
									Default = ak.HopMinPlayers,
									Min = 0,
									Max = 30,
									Decimals = 0,
									Callback = function(aK)
										ak.HopMinPlayers = _mx(0, _mf(_tn(aK) or 0))
									end,
								})
							end
							if aF("SelectedServerEntry") then
								aJ:AddDropdown("SelectedServerEntry", {
									Text = "Public Servers",
									Values = { "Press Refresh Servers" },
									Default = nil,
									Callback = function(aK)
										ak.SelectedServerEntry = _ts(aK or "")
									end,
								})
							end
							aJ:AddButtonRow({
								Text = "Refresh Servers",
								Callback = function()
									local aK, aL = aD.Server.FetchServers(ao("HopTo", ak.HopMode), ak.HopMinPlayers)
									if
										ai
										and ai.Options
										and ai.Options.SelectedServerEntry
										and ai.Options.SelectedServerEntry.SetValues
									then
										ai.Options.SelectedServerEntry:SetValues(aK)
									end
									aI("Servers", aL or aD.Server.State.statusText, 2)
								end,
							}, {
								Text = "Join Selected Server",
								Callback = function()
									aD.Server.JoinSelected(ao("SelectedServerEntry", ak.SelectedServerEntry))
								end,
							})
						end
						local aJ = 0
						_tin(S.StepHooks, {
							name = "KEN_WorldExtUiSync",
							fn = function()
								if S.Unloaded then
									return
								end
								local aK = os.clock()
								if (aK - aJ) < 0.75 then
									return
								end
								aJ = aK
								local aL = aD.Traversal.State.statusLabel
								if aL and aL.SetText then
									aL:SetText("Traversal: " .. _ts(aD.Traversal.State.statusText))
								end
								local aM = aD.Jobs.State.timerLabel
								if aM and aM.SetText then
									aM:SetText(_ts(aD.Jobs.State.timerText))
								end
								local aN = aD.Jobs.State.statusLabel
								if aN and aN.SetText then
									aN:SetText(
										_sf(
											"Jobs: %s | Runs: %d",
											_ts(aD.Jobs.State.statusText),
											_tn(aD.Jobs.State.runsCompleted) or 0
										)
									)
								end
								local aO = aD.Stats.GetSnapshot(_T)
								local aP = aD.StatsCache.statTable
								if aP and aP.Set then
									aP:Set("Hunger", _sf("%d%%", _mf(aO.Hunger)))
									aP:Set("Stamina", _sf("%d/%d", _mf(aO.Stamina), _mf(aO.MaxStamina)))
									aP:Set("Cash", _ts(aO.Cash))
									aP:Set("Agility", _ts(aO.Agility))
									aP:Set("Machines", aO.MachinesOpen and "Open" or "Closed")
									aP:Set("Food Bag", _ts(aO.FoodCount))
								end
								local aQ = aD.StatsCache.statusLabel
								if aQ and aQ.SetText then
									local p = aO.Position
									aQ:SetText(
										_sf(
											"Pos: %.0f, %.0f, %.0f | Waypoint: %s",
											p.X,
											p.Y,
											p.Z,
											_ts(aD.Jobs.State.activeWaypointLabel)
										)
									)
								end
							end,
						})
					end
				end
			end)()
			if type(ag) == "function" then
				ag(af)
			end
		end
		do
			local ag = (function()
				return function(ah)
					if type(ah) ~= "table" then
						return
					end
					local ai = ah.Library
					local aj = ah.Window
					local ak = ah.Tabs or {}
					local S = ah.S or {}
					local al = ah.State or {}
					local am = ah.Connections or {}
					local an = ah.ESPObjects or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.State = S.State or al
					S.Connections = S.Connections or am
					ah.S = S
					local function ao(ap)
						if type(ap) ~= "string" then
							return nil
						end
						if type(_G) == "table" then
							local aq = _rg(_G, ap)
							if aq ~= nil then
								return aq
							end
							local ar = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(ar) == "function" then
								local ok, as = _pc(ar)
								if ok and type(as) == "table" then
									local at = _rg(as, ap)
									if at ~= nil then
										return at
									end
								end
							end
						end
						return nil
					end
					local function ap()
						local aq = ao("getgenv")
						if type(aq) == "function" then
							local ok, ar = _pc(aq)
							if ok and type(ar) == "table" then
								return ar
							end
						end
						return _G
					end
					local function aq(ar)
						if game and type(game.GetService) == "function" then
							local ok, as = _pc(game.GetService, game, ar)
							if ok and as then
								return as
							end
						end
						return nil
					end
					local ar = ah.Players or aq("Players")
					local as = ah.ReplicatedStorage or aq("ReplicatedStorage")
					local at = ah.RunService or aq("RunService")
					local au = ah.TweenService or aq("TweenService")
					local av = ah.UserInputService or aq("UserInputService")
					local aw = ah.TeleportService or aq("TeleportService")
					local ax = ah.HttpService or aq("HttpService")
					local ay = ah.Lighting or aq("Lighting")
					local az = ah.VirtualUser or aq("VirtualUser")
					local aA = ah.VirtualInputManager or aq("VirtualInputManager")
					local aB = aq("GuiService")
					local aC = aq("Stats")
					local aD = aq("CoreGui")
					local aE = aq("ScriptContext")
					local aF = aq("MarketplaceService")
					local aG = aq("TextChatService")
					local aH = ah.LocalPlayer or (ar and ar.LocalPlayer)
					local aI = ah.CLEAN_SLUG or "KEN"
					local aJ = ah.STAFF_ROLES
						or {
							"Trial",
							"Moderator",
							"Mod",
							"Head Admin",
							"HeadAdmin",
							"Developer",
							"Developers",
							"Co-Creator",
							"Creator",
							"Owner",
							"Admin",
							"Staff",
						}
					local aK = ah.safeCall
						or function(aL, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, aM, aN = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:" .. _ts(aI) .. ":M03:" .. _ts(aL) .. "] " .. _ts(aM))
							end
							return ok, aM, aN
						end
					local aL = ah.clearConnection
						or function(aM)
							local aN = am[aM]
							if aN then
								if
									_tf(aN) == "RBXScriptConnection"
									or (type(aN) == "table" and type(aN.Disconnect) == "function")
								then
									_pc(function()
										aN:Disconnect()
									end)
								end
								am[aM] = nil
							end
						end
					local function aM(aN, aO)
						if type(ah.getFlag) == "function" then
							local v = ah.getFlag(aN, nil)
							if v ~= nil then
								return v
							end
						end
						if type(al) == "table" and al[aN] ~= nil then
							return al[aN]
						end
						local aP = ai and ai.Flags or {}
						if aP[aN] ~= nil then
							return aP[aN]
						end
						local aQ = ai and ai.Options or {}
						local aR = aQ[aN]
						if type(aR) == "table" and aR.Value ~= nil then
							return aR.Value
						end
						local aS = ai and ai.Toggles or {}
						local aT = aS[aN]
						if type(aT) == "table" and aT.Value ~= nil then
							return aT.Value
						end
						return aO
					end
					local function aN(aO)
						if not ai then
							return _F
						end
						local aP = ai.Options
						local aQ = ai.Toggles
						return (not aP or aP[aO] == nil) and (not aQ or aQ[aO] == nil)
					end
					local function aO(aP, aQ, aR, aS)
						if ai and type(ai.Notify) == "function" then
							_pc(function()
								ai:Notify({
									Title = _ts(aP or "Katalyst"),
									Description = _ts(aQ or ""),
									Time = _tn(aR) or 3,
									Type = aS,
								})
							end)
						end
					end
					local function aP()
						local ws = workspace
						if not ws and game and type(game.GetService) == "function" then
							local ok, aQ = _pc(game.GetService, game, "Workspace")
							if ok then
								ws = aQ
							end
						end
						return ws
					end
					local function aQ()
						local ws = aP()
						return ws and ws.CurrentCamera or nil
					end
					local function aR(aS)
						if _tf(aS) == "Instance" then
							if aS:IsA("Player") then
								return aS.Character
							elseif aS:IsA("Model") then
								return aS
							end
						end
						if type(ah.getCharacter) == "function" and aS == nil then
							return ah.getCharacter()
						end
						return aH and aH.Character or nil
					end
					local function aS(aT)
						local aU = aR(aT)
						if not aU or _tf(aU) ~= "Instance" or type(aU.FindFirstChild) ~= "function" then
							return nil
						end
						return aU:FindFirstChild("HumanoidRootPart") or (aU:IsA("Model") and aU.PrimaryPart) or nil
					end
					local function aT(aU)
						local aV = aR(aU)
						if not aV or _tf(aV) ~= "Instance" or type(aV.FindFirstChildOfClass) ~= "function" then
							return nil
						end
						return aV:FindFirstChildOfClass("Humanoid")
					end
					local aU = ah.findRemote
						or function(aV)
							if not as or type(aV) ~= "string" then
								return nil
							end
							local aW = as:FindFirstChild(aV, _T)
							if aW and (aW:IsA("RemoteEvent") or aW:IsA("RemoteFunction")) then
								return aW
							end
							return nil
						end
					local aV = ah.fireRemote
						or function(aW, ...)
							local aX = aU(aW)
							if aX and aX:IsA("RemoteEvent") then
								return aK("Remote:" .. aW, aX.FireServer, aX, ...)
							elseif aX and aX:IsA("RemoteFunction") then
								local aY = { ... }
								return aK("RemoteFn:" .. aW, function()
									return aX:InvokeServer(table.unpack(aY))
								end)
							end
							return _F
						end
					local function aW(aX, fn)
						if type(fn) == "function" then
							_tin(S.StepHooks, { name = aX, fn = fn })
						end
					end
					local function aX(aY, fn)
						if type(fn) == "function" then
							_tin(S.RenderHooks, { name = aY, fn = fn })
						end
					end
					local function aY(fn)
						if type(fn) == "function" then
							_tin(S.UnloadHooks, fn)
						end
					end
					ah.VisualsExt = ah.VisualsExt or {}
					local aZ = ah.VisualsExt
					do
						local a0 = {
							AdvancedPlayerESP = _F,
							ShowLocalESP = _F,
							ESPTargetOnly = _F,
							ESPTargetPlayer = "-- None --",
							ESPNearestOnly = _F,
							ESPDist = 7500,
							ESPWhitelist = "",
							ESPBoxes = _T,
							ESPGlow = _T,
							ESPChams = _F,
							ESPTracers = _F,
							ESPShowName = _T,
							ESPShowDist = _T,
							ESPShowHP = _T,
							ESPShowWeapon = _T,
							ESPShowStats = _T,
							StreamProofESP = _F,
							ChamsColor = _cr(255, 255, 255),
							ChamsFillT = 0.5,
							BoxType = "2D",
							EspFont = "JetBrains Mono",
							EspTextSize = 13,
							BoxTopColor = al.ESPColor or _cr(0, 210, 255),
							BoxBotColor = _cr(255, 255, 255),
							GlowT1 = 0.75,
							GlowT2 = 0.75,
							EntitiesESPExt = _F,
							EntitiesESPColor = _cr(255, 110, 90),
							NpcTrainerESP = _F,
							NpcTrainerESPColor = _cr(205, 145, 255),
							BuyButtonsESP = _F,
							BuyButtonsESPColor = _cr(115, 235, 160),
							WaypointESP = _F,
							WaypointESPColor = _cr(255, 205, 85),
							WorldEspDist = 4500,
							FullBright = _F,
							CustomAmbient = _F,
							AmbientColor = _cr(185, 185, 195),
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
							HideScreenAFK = _F,
							FPSCapEnabled = _F,
							FPSCap = 60,
							NoAnimations = _F,
							FreezeChar = _F,
							SitChar = _F,
							SpinChar = _F,
							SpinSpeed = 24,
							BigHead = _F,
							CharScale = 1.0,
							SimRadiusUnlock = _F,
							StaffAlert = _F,
							StaffAutoHop = _F,
							StaffAutoLeave = _F,
							ProximityAlert = _F,
							CombatProximityAlert = _F,
							ProximityDist = 45,
							KenChatSpy = _F,
							IdleKeepAlive = _F,
							IdleInterval = 240,
							AntiAfkTp = _F,
							AntiKick = _F,
							AutoRejoinDisconnect = _F,
							ServerBrowserOrder = "Smallest",
							ServerMinPlayers = 0,
							ServerMaxPlayers = 100,
							ServerPick = "",
							RecentServersList = "",
							ServerLink = "",
							HopTimer = _F,
							HopTimerMinutes = 30,
							WebhookURL = "",
							WebhookStaffAlert = _F,
							WebhookProximity = _F,
							WebhookServerHop = _F,
							WebhookDeath = _F,
						}
						for k, v in _pr(a0) do
							if al[k] == nil then
								al[k] = v
							end
						end
					end
					local M3 = {
						Conns = {},
						Labels = {},
						StartTime = os.clock(),
						FPSValue = 60,
						FPSFrameCount = 0,
						FPSLastSample = os.clock(),
						GameTitle = "KEN",
						Overlay = {
							Holder = nil,
							Cache = {},
							EspFontFace = nil,
							EspFontEnum = Enum.Font.Code,
							WhitelistMap = {},
							FilterActive = _F,
						},
						WorldESP = { Entities = {}, NpcsTrainers = {}, BuyButtons = {}, Waypoints = {}, Custom = {} },
						WorldEspConns = {},
						TrackedWaypoints = {},
						RoadworkWaypointConns = {},
						LightingSaved = nil,
						AtmosphereSaved = {},
						EffectsSaved = {},
						TerrainSaved = nil,
						SavedFOV = nil,
						SavedMaxZoom = nil,
						Freecam = { Active = _F, CF = nil, Yaw = 0, Pitch = 0, SavedType = nil },
						HiddenParts = {},
						HideScreenGui = nil,
						HideScreenLabel = nil,
						SpinAngle = 0,
						NoAnimConn = nil,
						NoAnimChar = nil,
						StaffRoleCache = {},
						AlertedStaff = {},
						AlertedProximity = {},
						ChatSpyConns = {},
						ChatSpyGui = nil,
						ChatSpyList = nil,
						ChatSpyLines = {},
						AntiKickInstalled = _F,
						AutoRejoinInstalled = _F,
						IdleLastPulseAt = os.clock(),
						LastAfkTpAt = 0,
						DeathBoundChar = nil,
						PublicServers = {},
						ServerLabelMap = {},
						SelectedServerLabel = nil,
						RecentServers = {},
						RecentLabelMap = {},
						SelectedRecentLabel = nil,
						HopTimer = { Generation = 0, Active = _F, Deadline = 0 },
						WebhookBucket = { used = {}, perMinute = 10, readyAt = 0 },
						WebhookCooldowns = {},
						StepAcc = { WorldEsp = 0, Staff = 0, Proximity = 0, Perf = 0, Status = 0, Idle = 0 },
					}
					S.State.Mod03 = M3
					aZ.M3 = M3
					aZ.ESPObjects = {
						Bootstrap = an,
						Players = M3.Overlay.Cache,
						Entities = M3.WorldESP.Entities,
						NpcsTrainers = M3.WorldESP.NpcsTrainers,
						BuyButtons = M3.WorldESP.BuyButtons,
						Waypoints = M3.WorldESP.Waypoints,
						Custom = M3.WorldESP.Custom,
					}
					do
						local a0 = {
							["Trial"] = _T,
							["Moderator"] = _T,
							["Mod"] = _T,
							["Head Admin"] = _T,
							["HeadAdmin"] = _T,
							["Developer"] = _T,
							["Developers"] = _T,
							["Co-Creator"] = _T,
							["Creator"] = _T,
							["Owner"] = _T,
							["Admin"] = _T,
							["Staff"] = _T,
						}
						local function a1(a2)
							if _tf(a2) ~= "Instance" or not ar then
								return _F
							end
							if a2:IsA("Player") then
								return a2 ~= aH
							end
							local a3 = ar:GetPlayerFromCharacter(a2)
							return a3 ~= nil and a3 ~= aH
						end
						local function a2(a3)
							if not ar or _tf(a3) ~= "Instance" then
								return _F
							end
							for _, a4 in _ip(ar:GetPlayers()) do
								if a4.Character and (a3 == a4.Character or a3:IsDescendantOf(a4.Character)) then
									return _T
								end
							end
							return _F
						end
						local function a3(a4)
							if _tf(a4) ~= "Instance" then
								return _ts(a4 or "")
							end
							if a4 == aH or (aH and a4 == aH.Character) then
								return "me"
							end
							if a1(a4) then
								return "a player"
							end
							return a4.Name
						end
						local function a4(a5)
							if _tf(a5) ~= "Instance" or not a5.Parent then
								return nil
							end
							if a5:IsA("BasePart") then
								return a5
							end
							if a5:IsA("Model") then
								return a5.PrimaryPart
									or a5:FindFirstChild("HumanoidRootPart")
									or a5:FindFirstChild("Head")
									or a5:FindFirstChildWhichIsA("BasePart", _T)
							end
							return a5:FindFirstChildWhichIsA("BasePart", _T)
						end
						local function a5(a6)
							if _tf(a6) == "Vector3" then
								return a6
							elseif _tf(a6) == "CFrame" then
								return a6.Position
							elseif type(a6) == "string" then
								local a7, a8, a9 = a6:match("^%s*([%-%d%.]+)%s*,%s*([%-%d%.]+)%s*,%s*([%-%d%.]+)%s*$")
								if a7 and a8 and a9 then
									local a_, ba, bc = _tn(a7), _tn(a8), _tn(a9)
									if a_ and ba and bc then
										return _vn(a_, ba, bc)
									end
								end
								return nil
							elseif _tf(a6) == "Instance" and a6.Parent then
								if a6:IsA("Player") then
									local a7 = a6.Character
									return a7 and a5(a7) or nil
								elseif a6:IsA("BasePart") then
									return a6.Position
								elseif a6:IsA("Attachment") then
									return a6.WorldPosition
								elseif a6:IsA("Model") then
									local ok, cf = _pc(a6.GetPivot, a6)
									if ok and _tf(cf) == "CFrame" and cf.Position then
										return cf.Position
									end
									local a7 = a4(a6)
									if a7 then
										return a7.Position
									end
								else
									local a7 = a6:FindFirstChildWhichIsA("BasePart", _T)
									if a7 then
										return a7.Position
									end
								end
							end
							return nil
						end
						local function a6(a7)
							if _tf(a7) == "CFrame" then
								return a7
							elseif _tf(a7) == "Vector3" then
								return _cf(a7)
							elseif _tf(a7) == "Instance" and a7.Parent then
								if a7:IsA("Player") then
									local a8 = a7.Character
									return a8 and a6(a8) or nil
								elseif a7:IsA("BasePart") then
									return a7.CFrame
								elseif a7:IsA("Model") then
									local ok, cf = _pc(a7.GetPivot, a7)
									if ok and _tf(cf) == "CFrame" then
										return cf
									end
									local a8 = a4(a7)
									if a8 then
										return a8.CFrame
									end
								else
									local a8 = a7:FindFirstChildWhichIsA("BasePart", _T)
									if a8 then
										return a8.CFrame
									end
								end
							end
							return nil
						end
						local function a7(a8)
							local a9 = {}
							local a_ = a8
							while _tf(a_) == "Instance" and a_ ~= game do
								_tin(a9, 1, a_.Name)
								a_ = a_.Parent
							end
							return _tcc(a9, ".")
						end
						local function a8(a9, a_)
							if _tf(a9) ~= "Instance" or type(a9.GetAttributes) ~= "function" then
								return {}
							end
							local ba = {}
							for k, v in _pr(a9:GetAttributes()) do
								_tin(ba, _ts(k) .. "=" .. _ts(v):sub(1, 40))
							end
							table.sort(ba)
							local bc = _tn(a_) or 12
							while #ba > bc do
								_trm(ba)
							end
							return ba
						end
						local function a9(a_)
							if _tf(a_) ~= "Instance" then
								return _ts(a_ or "")
							end
							local ba = a_:GetAttribute("npcid")
								or a_:GetAttribute("npcId")
								or a_:GetAttribute("NpcName")
							if type(ba) == "string" and #ba > 0 then
								return ba
							end
							if type(ah.getNpcLabel) == "function" then
								local ok, bc = _pc(ah.getNpcLabel, a_)
								if ok and type(bc) == "string" and #bc > 0 then
									return bc
								end
							end
							return a_.Name
						end
						local function a_(ba)
							local bc = _tn(ba)
							if not bc then
								return _ts(ba or "0")
							end
							if bc >= 1000000 then
								return _sf("%.2fM", bc / 1000000)
							elseif bc >= 1000 then
								return _sf("%.1fK", bc / 1000)
							end
							return _ts(_mf(bc))
						end
						local function ba(bc)
							local n = _mx(0, _mf(_tn(bc) or 0))
							if n >= 3600 then
								return _sf("%dh %02dm", _mf(n / 3600), _mf((n % 3600) / 60))
							elseif n >= 60 then
								return _sf("%dm %02ds", _mf(n / 60), n % 60)
							end
							return _ts(n) .. "s"
						end
						local function bc(bd)
							if _tf(bd) ~= "Instance" or type(bd.FindFirstChildOfClass) ~= "function" then
								return nil
							end
							local be = bd:FindFirstChildOfClass("Tool")
							if be then
								return be.Name
							end
							return nil
						end
						local function bd(be)
							if _tf(be) ~= "Instance" then
								return nil
							end
							local bf = {}
							local bh = be:GetAttribute("Hunger")
								or (be.Character and be.Character:GetAttribute("Hunger"))
							local bi = be:GetAttribute("Agility")
								or (be.Character and be.Character:GetAttribute("Agility"))
							local bj = be:GetAttribute("Power")
								or be:GetAttribute("Strength")
								or be:GetAttribute("TotalPower")
							if bj ~= nil then
								_tin(bf, "PWR:" .. a_(bj))
							end
							if bi ~= nil then
								_tin(bf, "AGI:" .. a_(bi))
							end
							if bh ~= nil then
								_tin(bf, "HGR:" .. a_(bh))
							end
							if #bf == 0 then
								for _, bk in _ip({ "leaderstats", "Data", "Stats", "Values" }) do
									local bl = be:FindFirstChild(bk)
									if bl then
										for _, bm in _ip(bl:GetChildren()) do
											if bm:IsA("NumberValue") or bm:IsA("IntValue") then
												_tin(bf, bm.Name:sub(1, 5) .. ":" .. a_(bm.Value))
												if #bf >= 2 then
													break
												end
											end
										end
									end
									if #bf >= 2 then
										break
									end
								end
							end
							if #bf > 0 then
								return _tcc(bf, " ")
							end
							return nil
						end
						local function be(bf)
							if type(bf) ~= "string" or #bf == 0 then
								return _F
							end
							if a0[bf] then
								return _T
							end
							local bh = bf:lower()
							for _, kw in _ip(aJ) do
								if bh:find(kw:lower(), 1, _T) then
									return _T
								end
							end
							if
								bh:find("staff", 1, _T)
								or bh:find("admin", 1, _T)
								or bh:find("mod", 1, _T)
								or bh:find("dev", 1, _T)
								or bh:find("owner", 1, _T)
							then
								return _T
							end
							return _F
						end
						local function bf(bh)
							if _tf(bh) ~= "Instance" or not bh:IsA("Player") then
								return nil
							end
							local bi = bh.UserId
							local bj = M3.StaffRoleCache[bi]
							if bj ~= nil then
								return bj ~= _F and bj or nil
							end
							if game.CreatorId and game.CreatorId > 0 and bi == game.CreatorId then
								M3.StaffRoleCache[bi] = "Creator"
								return "Creator"
							end
							for _, bk in _ip({ "Role", "Rank", "Staff", "AdminRole", "StaffRank", "GroupRole" }) do
								local bl = bh:GetAttribute(bk)
								if bl ~= nil then
									local s = (bl == _T) and "Staff" or _ts(bl)
									if be(s) then
										M3.StaffRoleCache[bi] = s
										return s
									end
								end
							end
							if game.CreatorType == Enum.CreatorType.Group and game.CreatorId and game.CreatorId > 0 then
								local ok, bk = _pc(bh.GetRoleInGroup, bh, game.CreatorId)
								if ok and type(bk) == "string" and be(bk) then
									M3.StaffRoleCache[bi] = bk
									return bk
								end
							end
							M3.StaffRoleCache[bi] = _F
							return nil
						end
						local function bh()
							local bi = {}
							local ws = aP()
							if not ws then
								return bi
							end
							local bj = ws:FindFirstChild("Entities")
							if not bj then
								return bi
							end
							for _, bk in _ip(bj:GetChildren()) do
								if
									(bk:IsA("Model") or bk:IsA("BasePart")) and not (
										ar and ar:GetPlayerFromCharacter(bk)
									)
								then
									local bl = a4(bk)
									if bl then
										local bm = bk:FindFirstChildOfClass("Humanoid")
										local bn = ""
										if bm then
											bn = _sf(" [%d/%d]", _mf(bm.Health), _mf(bm.MaxHealth))
										end
										_tin(bi, { instance = bk, part = bl, name = a9(bk) .. bn, rawName = bk.Name })
									end
								end
							end
							return bi
						end
						local function bi()
							local bj = {}
							local ws = aP()
							if not ws then
								return bj
							end
							local bk = {}
							for _, bl in _ip({ "NPCs", "Trainers" }) do
								local bm = ws:FindFirstChild(bl)
								if bm then
									for _, bn in _ip(bm:GetChildren()) do
										if (bn:IsA("Model") or bn:IsA("BasePart")) and not bk[bn] and not a2(bn) then
											local bo = a4(bn)
											if bo then
												bk[bn] = _T
												_tin(bj, { instance = bn, part = bo, folder = bl, name = a9(bn) })
											end
										end
									end
								end
							end
							return bj
						end
						local function bj()
							local bk = {}
							local ws = aP()
							if not ws then
								return bk
							end
							local bl = ws:FindFirstChild("BuyButtons")
							if not bl then
								return bk
							end
							for _, bm in _ip(bl:GetChildren()) do
								local bn = a4(bm)
								if bn then
									_tin(bk, { instance = bm, part = bn, name = bm.Name })
								end
							end
							return bk
						end
						local function bk()
							local bl = {}
							local ws = aP()
							local bm = os.clock()
							for bn, wp in _pr(M3.TrackedWaypoints) do
								if wp.expiresAt and wp.expiresAt < bm then
									M3.TrackedWaypoints[bn] = nil
								elseif wp.pos then
									_tin(
										bl,
										{
											key = bn,
											instance = wp.part,
											part = wp.part,
											pos = wp.pos,
											name = wp.label or "Roadwork Waypoint",
											expiresAt = wp.expiresAt,
										}
									)
								end
							end
							if ws then
								for _, bn in _ip({ "Waypoints", "RoadworkWaypoints", "Markers" }) do
									local bo = ws:FindFirstChild(bn)
									if bo then
										for _, bq in _ip(bo:GetChildren()) do
											local br = a5(bq)
											if br then
												_tin(
													bl,
													{ key = bq, instance = bq, part = a4(bq), pos = br, name = bq.Name }
												)
											end
										end
									end
								end
							end
							return bl
						end
						aZ.isOtherPlayer = a1
						aZ.isLikelyPlayerDescendant = a2
						aZ.getFriendlyActorName = a3
						aZ.resolveWorldPart = a4
						aZ.resolveWorldPosition = a5
						aZ.resolveWorldCFrame = a6
						aZ.getInstancePath = a7
						aZ.inspectAttributesSummary = a8
						aZ.getKenNpcLabel = a9
						aZ.formatCompactNumber = a_
						aZ.formatDuration = ba
						aZ.getPlayerWeapon = bc
						aZ.getPlayerKenStats = bd
						aZ.resolveStaffRole = bf
						aZ.collectKENEntities = bh
						aZ.collectKENNpcsAndTrainers = bi
						aZ.collectKENBuyButtons = bj
						aZ.collectKENWaypoints = bk
					end
					do
						local a0 = ao("Drawing")
						local function a1()
							return type(a0) == "table" and type(a0.new) == "function"
						end
						local function a2(a3, a4)
							if not a1() then
								return nil
							end
							local ok, a5 = _pc(a0.new, a3)
							if not ok or not a5 then
								return nil
							end
							if type(a4) == "table" then
								for k, v in _pr(a4) do
									_pc(function()
										a5[k] = v
									end)
								end
							end
							return a5
						end
						local function a3(a4)
							if not a4 then
								return
							end
							_pc(function()
								a4.Visible = _F
							end)
							_pc(function()
								if type(a4.Remove) == "function" then
									a4:Remove()
								elseif type(a4.Destroy) == "function" then
									a4:Destroy()
								end
							end)
						end
						local a4 = {
							["JetBrains Mono"] = Enum.Font.Code,
							["Code"] = Enum.Font.Code,
							["RobotoMono"] = Enum.Font.RobotoMono,
							["GothamBold"] = Enum.Font.GothamBold,
							["Gotham"] = Enum.Font.Gotham,
							["Ubuntu"] = Enum.Font.Ubuntu,
							["Arial"] = Enum.Font.Arial,
							["SourceSansBold"] = Enum.Font.SourceSansBold,
							["Minecraftia"] = Enum.Font.Arcade,
							["Audiowide"] = Enum.Font.SciFi,
						}
						local function a5(a6)
							local a7 = _ts(a6 or "JetBrains Mono")
							if a4[a7] then
								return a4[a7]
							end
							for k, v in _pr(a4) do
								if k:lower() == a7:lower() then
									return v
								end
							end
							return Enum.Font.Code
						end
						local function a6()
							local a7 = ao("isfile")
							local a8 = ao("writefile")
							local a9 = ao("makefolder")
							local a_ = ao("getcustomasset")
							if type(a7) == "function" and type(a8) == "function" and type(a_) == "function" and ax then
								local ba = "KatalystHub/assets/JetBrainsMono-Medium.ttf"
								local bc = "KatalystHub/assets/JetBrainsMono.font"
								local bd, be = _pc(a7, ba)
								if bd and be then
									if type(a9) == "function" then
										_pc(a9, "KatalystHub")
										_pc(a9, "KatalystHub/assets")
									end
									local bf, bh = _pc(a_, ba)
									if bf and type(bh) == "string" and #bh > 0 then
										_pc(function()
											local bi = ax:JSONEncode({
												name = "JetBrains Mono",
												faces = { { name = "Medium", weight = 500, style = "normal", assetId = bh } },
											})
											a8(bc, bi)
										end)
										local bi, bj = _pc(a_, bc)
										if
											bi
											and type(bj) == "string"
											and type(Font) == "table"
											and type(Font.new) == "function"
										then
											local bk, bl =
												_pc(Font.new, bj, Enum.FontWeight.Medium, Enum.FontStyle.Normal)
											if bk and bl then
												return bl
											end
										end
									end
								end
							end
							local ba = a5(aM("EspFont", "JetBrains Mono"))
							if type(Font) == "table" and type(Font.fromEnum) == "function" then
								local bc, bd = _pc(Font.fromEnum, ba)
								if bc and bd then
									return bd
								end
							end
							return nil
						end
						local function a7()
							local a8 = ao("gethui")
							if type(a8) == "function" then
								local ok, ui = _pc(a8)
								if ok and _tf(ui) == "Instance" then
									return ui
								end
							end
							if aD then
								return aD
							end
							if aH then
								return aH:FindFirstChild("PlayerGui")
							end
							return nil
						end
						local function a8(a9, a_)
							local ba = _iw(a9)
							if type(a_) == "table" then
								local bc = a_.Parent
								for k, v in _pr(a_) do
									if k ~= "Parent" then
										_pc(function()
											ba[k] = v
										end)
									end
								end
								if bc then
									ba.Parent = bc
								end
							end
							return ba
						end
						local function a9()
							if M3.Overlay.Holder and M3.Overlay.Holder.Parent then
								return M3.Overlay.Holder
							end
							local a_ = a7()
							if not a_ then
								return nil
							end
							local ba = a8(
								"ScreenGui",
								{
									Name = "KatalystHub_KEN_OverlayESP",
									ResetOnSpawn = _F,
									IgnoreGuiInset = _T,
									DisplayOrder = 9998,
									ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
									Parent = a_,
								}
							)
							M3.Overlay.Holder = ba
							return ba
						end
						local function a_(ba)
							al.EspFont = _ts(ba or "JetBrains Mono")
							M3.Overlay.EspFontEnum = a5(al.EspFont)
							if al.EspFont == "JetBrains Mono" then
								M3.Overlay.EspFontFace = a6()
							elseif type(Font) == "table" and type(Font.fromEnum) == "function" then
								local ok, bc = _pc(Font.fromEnum, M3.Overlay.EspFontEnum)
								M3.Overlay.EspFontFace = ok and bc or nil
							end
							local bc = M3.Overlay.Holder
							if bc and bc.Parent then
								for _, bd in _ip(bc:GetDescendants()) do
									if bd:IsA("TextLabel") then
										if M3.Overlay.EspFontFace then
											_pc(function()
												bd.FontFace = M3.Overlay.EspFontFace
											end)
										else
											bd.Font = M3.Overlay.EspFontEnum
										end
									end
								end
							end
						end
						local function ba(bc)
							table.clear(M3.Overlay.WhitelistMap)
							local bd = _ts(bc or "")
							local be = _F
							for bf in bd:gmatch("[^,%s]+") do
								local bh = bf:match("^%s*(.-)%s*$"):lower()
								if bh ~= "" then
									M3.Overlay.WhitelistMap[bh] = _T
									be = _T
								end
							end
							M3.Overlay.FilterActive = be
						end
						local function bc(bd)
							if _tf(bd) ~= "Color3" then
								return
							end
							al.ESPColor = bd
							al.BoxTopColor = bd
							local be = ap()
							if type(be) == "table" then
								be._ZH_PlayerESPColor = bd
							end
							for bf, bh in _pr(M3.Overlay.Cache) do
								if _tf(bf) == "Instance" and type(bh) == "table" then
									bh.CustomGradTop = bd
								end
							end
						end
						local function bd(be)
							local bf = a9()
							if not bf then
								return
							end
							local bh = be.Objects
							local bi = M3.Overlay.EspFontEnum or Enum.Font.Code
							local bj = _tn(aM("EspTextSize", 13)) or 13
							local bk = aM("BoxTopColor", al.ESPColor or _cr(0, 210, 255))
							local bl = aM("BoxBotColor", _cr(255, 255, 255))
							local bm = a8(
								"Frame",
								{
									Name = "TargetHolder",
									Parent = bf,
									Visible = _F,
									BackgroundTransparency = 1,
									Position = _uo(0, 0),
									Size = _uo(0, 0),
									BorderSizePixel = 0,
								}
							)
							bh.TargetHolder = bm
							bh.TopHolder = a8(
								"Frame",
								{
									Parent = bm,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _T,
									BackgroundTransparency = 1,
									AnchorPoint = _v2(0, 1),
									Position = _un(0, -2, 0, -5),
									Size = _un(1, 4, 0, 0),
									BorderSizePixel = 0,
								}
							)
							bh.BottomHolder = a8(
								"Frame",
								{
									Parent = bm,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _un(0, -2, 1, 3),
									Size = _un(1, 4, 0, 0),
									BorderSizePixel = 0,
								}
							)
							bh.TopTextHolder = a8(
								"Frame",
								{
									Parent = bh.TopHolder,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _T,
									BackgroundTransparency = 1,
									Size = _un(1, 0, 0, 0),
									BorderSizePixel = 0,
								}
							)
							bh.BottomTextHolder = a8(
								"Frame",
								{
									Parent = bh.BottomHolder,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _T,
									BackgroundTransparency = 1,
									Size = _un(1, 0, 0, 0),
									BorderSizePixel = 0,
								}
							)
							a8(
								"UIListLayout",
								{
									Parent = bh.TopTextHolder,
									VerticalAlignment = Enum.VerticalAlignment.Bottom,
									HorizontalAlignment = Enum.HorizontalAlignment.Center,
									Padding = UDim.new(0, 1),
									SortOrder = Enum.SortOrder.LayoutOrder,
								}
							)
							a8(
								"UIListLayout",
								{
									Parent = bh.BottomTextHolder,
									HorizontalAlignment = Enum.HorizontalAlignment.Center,
									Padding = UDim.new(0, -1),
									SortOrder = Enum.SortOrder.LayoutOrder,
								}
							)
							bh.BoxGlow = a8(
								"ImageLabel",
								{
									Parent = bm,
									Image = "rbxassetid://110204605000367",
									ScaleType = Enum.ScaleType.Slice,
									SliceCenter = Rect.new(_v2(21, 21), _v2(79, 79)),
									ImageTransparency = 0.65,
									ResampleMode = Enum.ResamplerMode.Pixelated,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _uo(-21, -21),
									Size = _un(1, 42, 1, 42),
									BorderSizePixel = 0,
								}
							)
							bh.BoxGlowGradient = a8(
								"UIGradient",
								{
									Parent = bh.BoxGlow,
									Rotation = 90,
									Color = ColorSequence.new({
										ColorSequenceKeypoint.new(0, bk),
										ColorSequenceKeypoint.new(1, bl),
									}),
									Transparency = NumberSequence.new({
										NumberSequenceKeypoint.new(0, _tn(aM("GlowT1", 0.75)) or 0.75),
										NumberSequenceKeypoint.new(1, _tn(aM("GlowT2", 0.75)) or 0.75),
									}),
								}
							)
							bh.BoxOutlineHolder = a8(
								"Frame",
								{ Parent = bm, Visible = _T, BackgroundTransparency = 1, Size = _us(1, 1), BorderSizePixel = 0 }
							)
							bh.BoxOutline = a8(
								"UIStroke",
								{
									Parent = bh.BoxOutlineHolder,
									Thickness = 2.2,
									Color = _cn(0, 0, 0),
									Transparency = 0.2,
									LineJoinMode = Enum.LineJoinMode.Miter,
								}
							)
							bh.BoxInlineHolder = a8(
								"Frame",
								{ Parent = bm, Visible = _T, BackgroundTransparency = 1, Size = _us(1, 1), BorderSizePixel = 0 }
							)
							bh.BoxInline = a8(
								"UIStroke",
								{
									Parent = bh.BoxInlineHolder,
									Thickness = 1,
									Color = _cr(255, 255, 255),
									LineJoinMode = Enum.LineJoinMode.Miter,
								}
							)
							bh.BoxInlineGradient = a8(
								"UIGradient",
								{
									Parent = bh.BoxInline,
									Rotation = 90,
									Color = ColorSequence.new({
										ColorSequenceKeypoint.new(0, bk),
										ColorSequenceKeypoint.new(1, bl),
									}),
								}
							)
							bh.BoxFill = a8(
								"Frame",
								{
									Parent = bm,
									Visible = _F,
									BackgroundTransparency = 0.88,
									Size = _us(1, 1),
									BorderSizePixel = 0,
									BackgroundColor3 = bk,
								}
							)
							local bn = a8(
								"Frame",
								{ Parent = bm, Visible = _F, BackgroundTransparency = 1, Size = _us(1, 1), BorderSizePixel = 0 }
							)
							bh.CornerHolder = bn
							bh.Corners = {}
							local bo = {
								{ ax = 0, ay = 0, px = 0, py = 0, horiz = _T },
								{ ax = 0, ay = 0, px = 0, py = 0, horiz = _F },
								{ ax = 1, ay = 0, px = 1, py = 0, horiz = _T },
								{ ax = 1, ay = 0, px = 1, py = 0, horiz = _F },
								{ ax = 0, ay = 1, px = 0, py = 1, horiz = _T },
								{ ax = 0, ay = 1, px = 0, py = 1, horiz = _F },
								{ ax = 1, ay = 1, px = 1, py = 1, horiz = _T },
								{ ax = 1, ay = 1, px = 1, py = 1, horiz = _F },
							}
							for _, bq in _ip(bo) do
								local br = a8(
									"Frame",
									{
										Parent = bn,
										AnchorPoint = _v2(bq.ax, bq.ay),
										Position = _us(bq.px, bq.py),
										Size = bq.horiz and _un(0.28, 0, 0, 2) or _un(0, 2, 0.24, 0),
										BackgroundColor3 = bk,
										BorderSizePixel = 0,
									}
								)
								_tin(bh.Corners, br)
							end
							bh.HealthBarBg = a8(
								"Frame",
								{
									Parent = bm,
									Visible = _T,
									AnchorPoint = _v2(1, 0),
									Position = _un(0, -4, 0, 0),
									Size = _un(0, 4, 1, 0),
									BackgroundColor3 = _cr(16, 16, 20),
									BorderColor3 = _cn(0, 0, 0),
									BorderSizePixel = 1,
								}
							)
							bh.HealthBarFill = a8(
								"Frame",
								{
									Parent = bh.HealthBarBg,
									AnchorPoint = _v2(0, 1),
									Position = _us(0, 1),
									Size = _us(1, 1),
									BackgroundColor3 = _cr(80, 240, 120),
									BorderSizePixel = 0,
								}
							)
							local function bq(br, bs, bt, bu)
								local bv = a8(
									"TextLabel",
									{
										Parent = br,
										LayoutOrder = bs,
										AutomaticSize = Enum.AutomaticSize.XY,
										Size = _un(0, 0, 0, 0),
										BackgroundTransparency = 1,
										Text = "",
										TextColor3 = bt or _cn(1, 1, 1),
										TextStrokeTransparency = 0.25,
										TextStrokeColor3 = _cn(0, 0, 0),
										Font = bi,
										TextSize = bu or bj,
										Visible = _F,
									}
								)
								if M3.Overlay.EspFontFace then
									_pc(function()
										bv.FontFace = M3.Overlay.EspFontFace
									end)
								end
								return bv
							end
							bh.NameLabel = bq(bh.TopTextHolder, 1, bk, bj)
							bh.DistLabel = bq(bh.BottomTextHolder, 1, _cr(220, 232, 245), _mx(10, bj - 1))
							bh.WeaponLabel = bq(bh.BottomTextHolder, 2, _cr(255, 215, 130), _mx(10, bj - 1))
							bh.StatsLabel = bq(bh.BottomTextHolder, 3, _cr(165, 225, 255), _mx(10, bj - 1))
							bh.Highlight = a8(
								"Highlight",
								{
									Name = "ZeroKENChams",
									DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
									Enabled = _F,
									FillColor = aM("ChamsColor", _cr(255, 255, 255)),
									OutlineColor = bk,
									FillTransparency = _tn(aM("ChamsFillT", 0.5)) or 0.5,
								}
							)
							if a1() then
								bh.DrawBox = a2("Square", { Visible = _F, Thickness = 1.4, Filled = _F, Color = bk })
								bh.DrawTracer =
									a2("Line", { Visible = _F, Thickness = 1.2, Transparency = 0.85, Color = bk })
								bh.DrawHealthBg = a2("Square", { Visible = _F, Filled = _T, Color = _cr(16, 16, 20) })
								bh.DrawHealthFill =
									a2("Square", { Visible = _F, Filled = _T, Color = _cr(80, 240, 120) })
								bh.DrawTopText = a2(
									"Text",
									{ Visible = _F, Center = _T, Outline = _T, Size = bj, Color = bk, Text = "" }
								)
								bh.DrawBotText = a2(
									"Text",
									{ Visible = _F, Center = _T, Outline = _T, Size = _mx(10, bj - 1), Color = _cr(
										220,
										232,
										245
									), Text = "" }
								)
							end
						end
						local function be(bf)
							if not bf or not bf.Objects then
								return
							end
							local bh = bf.Objects
							if bh.TargetHolder then
								bh.TargetHolder.Visible = _F
							end
							if bh.Highlight then
								bh.Highlight.Enabled = _F
							end
							for _, bi in _ip({
								"DrawBox",
								"DrawTracer",
								"DrawHealthBg",
								"DrawHealthFill",
								"DrawTopText",
								"DrawBotText",
							}) do
								if bh[bi] then
									_pc(function()
										bh[bi].Visible = _F
									end)
								end
							end
						end
						local function bf(bh)
							local bi = M3.Overlay.Cache[bh]
							if not bi then
								return
							end
							if type(bi.Conns) == "table" then
								for _, c in _pr(bi.Conns) do
									if c and type(c.Disconnect) == "function" then
										_pc(c.Disconnect, c)
									end
								end
								table.clear(bi.Conns)
							end
							if type(bi.Objects) == "table" then
								if bi.Objects.Highlight then
									_pc(function()
										bi.Objects.Highlight:Destroy()
									end)
								end
								if bi.Objects.TargetHolder then
									_pc(function()
										bi.Objects.TargetHolder:Destroy()
									end)
								end
								for _, bj in _ip({
									"DrawBox",
									"DrawTracer",
									"DrawHealthBg",
									"DrawHealthFill",
									"DrawTopText",
									"DrawBotText",
								}) do
									a3(bi.Objects[bj])
								end
								table.clear(bi.Objects)
							end
							M3.Overlay.Cache[bh] = nil
						end
						local function bh(bi, bj)
							if not bi then
								return
							end
							for _, bk in _ip({ "ToolAdded", "ToolRemoved" }) do
								local c = bi.Conns[bk]
								if c and type(c.Disconnect) == "function" then
									_pc(c.Disconnect, c)
								end
								bi.Conns[bk] = nil
							end
							bi.Character = bj
							if not bj or _tf(bj) ~= "Instance" or not bj.Parent then
								bi.RootPart = nil
								bi.Humanoid = nil
								bi.Alive = _F
								bi.CurrentTool = nil
								return
							end
							bi.RootPart = bj:FindFirstChild("HumanoidRootPart") or bj.PrimaryPart
							bi.Humanoid = bj:FindFirstChildOfClass("Humanoid")
							bi.Alive = bi.Humanoid ~= nil and bi.Humanoid.Health > 0
							bi.CurrentTool = aZ.getPlayerWeapon(bj)
							bi.Conns.ToolAdded = bj.ChildAdded:Connect(function(ch)
								if ch:IsA("Tool") then
									bi.CurrentTool = ch.Name
								elseif ch.Name == "HumanoidRootPart" then
									bi.RootPart = ch
								elseif ch:IsA("Humanoid") then
									bi.Humanoid = ch
									bi.Alive = ch.Health > 0
								end
							end)
							bi.Conns.ToolRemoved = bj.ChildRemoved:Connect(function(ch)
								if ch:IsA("Tool") then
									bi.CurrentTool = aZ.getPlayerWeapon(bj)
								end
							end)
							if bi.Objects and bi.Objects.Highlight then
								bi.Objects.Highlight.Adornee = bj
								bi.Objects.Highlight.Parent = a7() or bj
							end
						end
						local function bi(bj)
							if _tf(bj) ~= "Instance" or not bj:IsA("Player") then
								return nil
							end
							if bj == aH and not aM("ShowLocalESP", _F) then
								return nil
							end
							if M3.Overlay.Cache[bj] then
								return M3.Overlay.Cache[bj]
							end
							local bk = {
								Player = bj,
								Objects = {},
								Conns = {},
								Character = nil,
								RootPart = nil,
								Humanoid = nil,
								CurrentTool = nil,
								Alive = _F,
								CustomGradTop = aM("ESPColor", _cr(0, 210, 255)),
								CustomGradBot = aM("BoxBotColor", _cr(255, 255, 255)),
							}
							bd(bk)
							M3.Overlay.Cache[bj] = bk
							bk.Conns.CharAdded = bj.CharacterAdded:Connect(function(ch)
								task.defer(bh, bk, ch)
							end)
							bk.Conns.CharRemoving = bj.CharacterRemoving:Connect(function()
								bh(bk, nil)
								be(bk)
							end)
							if bj.Character then
								task.defer(bh, bk, bj.Character)
							end
							return bk
						end
						local function bj()
							local bk = { "-- None --" }
							if not ar then
								return bk
							end
							local bl = {}
							for _, p in _ip(ar:GetPlayers()) do
								if p ~= aH then
									_tin(bl, p.Name)
								end
							end
							table.sort(bl)
							for _, n in _ip(bl) do
								_tin(bk, n)
							end
							return bk
						end
						local function bk(bl)
							if not bl then
								return
							end
							for _, bm in _pr(an) do
								if type(bm) == "table" then
									for _, bn in _pr(bm) do
										if _tf(bn) == "Instance" then
											_pc(function()
												if bn:IsA("BillboardGui") or bn:IsA("Highlight") then
													bn.Enabled = _F
												end
											end)
										end
									end
								end
							end
						end
						local function bl()
							local bm = aM("AdvancedPlayerESP", _F) or aM("ESPChams", _F) or aM("ESPTracers", _F)
							if not bm then
								for bn in _pr(M3.Overlay.Cache) do
									bf(bn)
								end
								return
							end
							local bn = aQ()
							if not bn or not ar then
								return
							end
							local bo = aM("AdvancedPlayerESP", _F)
							local bq = aM("ShowLocalESP", _F)
							local br = aM("StreamProofESP", _F)
							local bs = aM("ESPTargetOnly", _F)
							local bt = _ts(aM("ESPTargetPlayer", "-- None --"))
							if bt == "-- None --" then
								bt = ""
							end
							local bu = aM("ESPNearestOnly", _F)
							local bv = _tn(aM("ESPDist", 7500)) or 7500
							local bw = aM("ESPColor", _cr(0, 210, 255))
							local bx = aM("BoxTopColor", bw)
							local by = aM("BoxBotColor", _cr(255, 255, 255))
							local bz = aM("ChamsColor", _cr(255, 255, 255))
							local bA = _tn(aM("ChamsFillT", 0.5)) or 0.5
							local bB = _tn(aM("GlowT1", 0.75)) or 0.75
							local bC = _tn(aM("GlowT2", 0.75)) or 0.75
							local bD = bo and aM("ESPBoxes", _T)
							local bE = bo and aM("ESPGlow", _T)
							local bF = aM("ESPChams", _F)
							local bG = bo and aM("ESPShowName", _T)
							local bH = bo and aM("ESPShowDist", _T)
							local bI = bo and aM("ESPShowHP", _T)
							local bJ = bo and aM("ESPShowWeapon", _T)
							local bK = bo and aM("ESPShowStats", _T)
							local bL = aM("ESPTracers", _F)
							local bM = _ts(aM("BoxType", "2D"))
							local bN = _tn(aM("EspTextSize", 13)) or 13
							local bO = aS(aH)
							local bP = nil
							local bQ = math.huge
							if bu and bO then
								for _, bR in _ip(ar:GetPlayers()) do
									if bR ~= aH then
										local r = aS(bR)
										if r then
											local d = (r.Position - bO.Position).Magnitude
											if d < bQ then
												bQ = d
												bP = bR
											end
										end
									end
								end
							end
							ba(aM("ESPWhitelist", ""))
							local vp = bn.ViewportSize
							local bR = _v2(vp.X * 0.5, vp.Y)
							local bS = {}
							bk(br)
							for _, bT in _ip(ar:GetPlayers()) do
								if bT ~= aH or bq then
									bS[bT] = _T
									local bU = M3.Overlay.Cache[bT] or bi(bT)
									if bU then
										local bV = _F
										if M3.Overlay.WhitelistMap[bT.Name:lower()] then
											bV = _T
										elseif bs and #bt > 0 and bT.Name ~= bt then
											bV = _T
										elseif bu and bT ~= bP then
											bV = _T
										end
										local bW = bT.Character
										if not bV and bW and bU.Character ~= bW then
											bh(bU, bW)
										end
										local bX = bW and (bU.RootPart and bU.RootPart.Parent and bU.RootPart or aS(bW))
										local bY = bW and (bU.Humanoid and bU.Humanoid.Parent and bU.Humanoid or aT(bW))
										if bV or not bW or not bX or not bY or bY.Health <= 0 then
											be(bU)
										else
											local bZ = bO and (bX.Position - bO.Position).Magnitude
												or (bX.Position - bn.CFrame.Position).Magnitude
											if bZ > bv then
												be(bU)
											else
												local b0, b1 = bn:WorldToViewportPoint(bX.Position + _vn(0, 3.0, 0))
												local b2, b3 = bn:WorldToViewportPoint(bX.Position - _vn(0, 3.3, 0))
												if (not b1 and not b3) or b0.Z <= 0 or b2.Z <= 0 then
													be(bU)
												else
													local b4 = _mc(_ma(b2.Y - b0.Y), 16, 440)
													local b5 = _mc(b4 * 0.62, 12, 290)
													local b6 = b0.X - b5 * 0.5
													local b7 = _mn(b0.Y, b2.Y)
													local b8 = bY.MaxHealth > 0 and _mc(bY.Health / bY.MaxHealth, 0, 1)
														or 1
													local b9 = _cr(_mf(255 * (1 - b8)), _mf(235 * b8 + 20), 75)
													local b_ = bU.Objects
													local ca = bo and not br and b_.TargetHolder ~= nil
													if b_.TargetHolder then
														b_.TargetHolder.Visible = ca
														if ca then
															b_.TargetHolder.Position = _uo(b6, b7)
															b_.TargetHolder.Size = _uo(b5, b4)
															local cc = (bM == "Corner")
															if b_.BoxOutlineHolder then
																b_.BoxOutlineHolder.Visible = bD and not cc
															end
															if b_.BoxInlineHolder then
																b_.BoxInlineHolder.Visible = bD and not cc
															end
															if b_.CornerHolder then
																b_.CornerHolder.Visible = bD and cc
																if cc and b_.Corners then
																	for _, ce in _ip(b_.Corners) do
																		ce.BackgroundColor3 = bx
																	end
																end
															end
															if b_.BoxGlow then
																b_.BoxGlow.Visible = bD and bE
																if b_.BoxGlowGradient then
																	b_.BoxGlowGradient.Color = ColorSequence.new({
																		ColorSequenceKeypoint.new(0, bx),
																		ColorSequenceKeypoint.new(1, by),
																	})
																	b_.BoxGlowGradient.Transparency =
																		NumberSequence.new({
																			NumberSequenceKeypoint.new(0, bB),
																			NumberSequenceKeypoint.new(1, bC),
																		})
																end
															end
															if b_.BoxInlineGradient then
																b_.BoxInlineGradient.Color = ColorSequence.new({
																	ColorSequenceKeypoint.new(0, bx),
																	ColorSequenceKeypoint.new(1, by),
																})
															end
															if b_.BoxFill then
																b_.BoxFill.Visible = bD and not cc
																b_.BoxFill.BackgroundColor3 = bx
															end
															if b_.HealthBarBg and b_.HealthBarFill then
																b_.HealthBarBg.Visible = bI
																b_.HealthBarFill.Size = _us(1, b8)
																b_.HealthBarFill.BackgroundColor3 = b9
															end
															if b_.NameLabel then
																b_.NameLabel.Visible = bG
																b_.NameLabel.Text = bT.DisplayName
																b_.NameLabel.TextColor3 = bw
																b_.NameLabel.TextSize = bN
															end
															if b_.DistLabel then
																b_.DistLabel.Visible = bH
																b_.DistLabel.Text = _sf("[%dm]", _mf(bZ))
																b_.DistLabel.TextSize = _mx(10, bN - 1)
															end
															local ce = bJ and (bU.CurrentTool or aZ.getPlayerWeapon(bW))
																or nil
															if b_.WeaponLabel then
																b_.WeaponLabel.Visible = ce ~= nil
																if ce then
																	b_.WeaponLabel.Text = ce
																end
															end
															local cg = bK and aZ.getPlayerKenStats(bT) or nil
															if b_.StatsLabel then
																b_.StatsLabel.Visible = cg ~= nil
																if cg then
																	b_.StatsLabel.Text = cg
																end
															end
														end
													end
													if b_.Highlight then
														b_.Highlight.Enabled = bF and not br
														if b_.Highlight.Enabled then
															b_.Highlight.Adornee = bW
															b_.Highlight.FillColor = bz
															b_.Highlight.OutlineColor = bw
															b_.Highlight.FillTransparency = bA
														end
													end
													if b_.DrawBox then
														_pc(function()
															b_.DrawBox.Visible = bD and br
															if b_.DrawBox.Visible then
																b_.DrawBox.Position = _v2(b6, b7)
																b_.DrawBox.Size = _v2(b5, b4)
																b_.DrawBox.Color = bx
															end
														end)
													end
													if b_.DrawHealthBg and b_.DrawHealthFill then
														_pc(function()
															local cc = bI and bD and br
															b_.DrawHealthBg.Visible = cc
															b_.DrawHealthFill.Visible = cc
															if cc then
																b_.DrawHealthBg.Position = _v2(b6 - 5, b7)
																b_.DrawHealthBg.Size = _v2(3, b4)
																local ce = _mx(1, b4 * b8)
																b_.DrawHealthFill.Position = _v2(b6 - 5, b7 + (b4 - ce))
																b_.DrawHealthFill.Size = _v2(3, ce)
																b_.DrawHealthFill.Color = b9
															end
														end)
													end
													if b_.DrawTopText then
														_pc(function()
															b_.DrawTopText.Visible = bo and br and (bG or bH)
															if b_.DrawTopText.Visible then
																local cc = {}
																if bG then
																	_tin(cc, bT.DisplayName)
																end
																if bH then
																	_tin(cc, _sf("[%dm]", _mf(bZ)))
																end
																b_.DrawTopText.Text = _tcc(cc, " ")
																b_.DrawTopText.Position = _v2(b0.X, b7 - 16)
																b_.DrawTopText.Color = bw
																b_.DrawTopText.Size = bN
															end
														end)
													end
													if b_.DrawBotText then
														_pc(function()
															local cc = {}
															if bI then
																_tin(
																	cc,
																	_sf("HP %d/%d", _mf(bY.Health), _mf(bY.MaxHealth))
																)
															end
															local ce = bJ and (bU.CurrentTool or aZ.getPlayerWeapon(bW))
																or nil
															if ce then
																_tin(cc, ce)
															end
															local cg = bK and aZ.getPlayerKenStats(bT) or nil
															if cg then
																_tin(cc, cg)
															end
															b_.DrawBotText.Visible = bo and br and (#cc > 0)
															if b_.DrawBotText.Visible then
																b_.DrawBotText.Text = _tcc(cc, " | ")
																b_.DrawBotText.Position = _v2(b0.X, b7 + b4 + 3)
																b_.DrawBotText.Size = _mx(10, bN - 1)
															end
														end)
													end
													if b_.DrawTracer then
														_pc(function()
															b_.DrawTracer.Visible = bL
															if bL then
																b_.DrawTracer.From = bR
																b_.DrawTracer.To = _v2(b0.X, b7 + b4)
																b_.DrawTracer.Color = bw
															end
														end)
													end
												end
											end
										end
									end
								end
							end
							for bT in _pr(M3.Overlay.Cache) do
								if not bT.Parent or not bS[bT] then
									bf(bT)
								end
							end
						end
						local function bm(bn)
							if not bn then
								return
							end
							if bn.Billboard then
								_pc(function()
									bn.Billboard:Destroy()
								end)
							end
							if bn.Highlight then
								_pc(function()
									bn.Highlight:Destroy()
								end)
							end
							a3(bn.DrawLabel)
						end
						local function bn(bo, bq, br, bs, bt)
							local bu = a7()
							local bv = aM("StreamProofESP", _F)
							local bw = { Target = bo, Part = bq, PosOverride = bt, Text = br, Color = bs
								or _cr(255, 220, 100) }
							if not bv and bu and bq then
								local bb = _iw("BillboardGui")
								bb.Name = "ZeroKENWorldESP"
								bb.AlwaysOnTop = _T
								bb.Size = _uo(180, 34)
								bb.StudsOffsetWorldSpace = _vn(0, 2.5, 0)
								bb.MaxDistance = _tn(aM("WorldEspDist", 4500)) or 4500
								bb.Adornee = bq
								bb.Parent = bu
								local bx = _iw("TextLabel")
								bx.Size = _us(1, 1)
								bx.BackgroundTransparency = 1
								bx.TextStrokeTransparency = 0.3
								bx.Font = a5(aM("EspFont", "JetBrains Mono"))
								bx.TextSize = _tn(aM("EspTextSize", 13)) or 13
								bx.TextColor3 = bw.Color
								bx.Text = br
								bx.Parent = bb
								if _tf(bo) == "Instance" and (bo:IsA("Model") or bo:IsA("BasePart")) then
									local hl = _iw("Highlight")
									hl.Name = "ZeroKENWorldHL"
									hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
									hl.FillColor = bw.Color
									hl.OutlineColor = bw.Color
									hl.FillTransparency = 0.8
									hl.Adornee = bo
									hl.Parent = bu
									bw.Highlight = hl
								end
								bw.Billboard = bb
								bw.Label = bx
							end
							if a1() then
								bw.DrawLabel = a2(
									"Text",
									{
										Visible = _F,
										Center = _T,
										Outline = _T,
										Size = _tn(aM("EspTextSize", 13)) or 13,
										Color = bw.Color,
										Text = br,
									}
								)
							end
							return bw
						end
						local function bo(bq)
							local br = M3.WorldESP[bq]
							if type(br) ~= "table" then
								return
							end
							for k, bs in _pr(br) do
								bm(bs)
								br[k] = nil
							end
						end
						local function bq(br, bs, bt, bu, bv, bw, bx)
							local by = aM("StreamProofESP", _F)
							local bz = br[bs]
							if
								bz
								and (
									bz.Target ~= bt
									or bz.Part ~= bu
									or (by and bz.Billboard ~= nil)
									or (not by and bz.Billboard == nil and bu ~= nil)
								)
							then
								bm(bz)
								bz = nil
								br[bs] = nil
							end
							if not bz then
								bz = bn(bt, bu, bv, bw, bx)
								br[bs] = bz
							else
								bz.Color = bw or bz.Color
								bz.Text = bv or bz.Text
								bz.PosOverride = bx or bz.PosOverride
								if bz.Label and bz.Label.Parent then
									bz.Label.Text = bz.Text
									bz.Label.TextColor3 = bz.Color
									bz.Label.Font = a5(aM("EspFont", "JetBrains Mono"))
									bz.Label.TextSize = _tn(aM("EspTextSize", 13)) or 13
								end
								if bz.Billboard and bz.Billboard.Parent then
									bz.Billboard.MaxDistance = _tn(aM("WorldEspDist", 4500)) or 4500
								end
								if bz.Highlight and bz.Highlight.Parent then
									bz.Highlight.FillColor = bz.Color
									bz.Highlight.OutlineColor = bz.Color
								end
								if bz.DrawLabel then
									_pc(function()
										bz.DrawLabel.Text = bz.Text
										bz.DrawLabel.Color = bz.Color
										bz.DrawLabel.Size = _tn(aM("EspTextSize", 13)) or 13
									end)
								end
							end
							return bz
						end
						local function br()
							if not a1() then
								return
							end
							local bs = aQ()
							local bt = aM("StreamProofESP", _F)
							for _, bu in _ip({ "Entities", "NpcsTrainers", "BuyButtons", "Waypoints", "Custom" }) do
								local bv = M3.WorldESP[bu]
								for _, bw in _pr(bv) do
									if bw.DrawLabel then
										local bx = _F
										local by = (bw.Part and bw.Part.Parent and bw.Part.Position) or bw.PosOverride
										if (bt or bw.Part == nil) and bs and _tf(by) == "Vector3" then
											local bz, bA = bs:WorldToViewportPoint(by + _vn(0, 2.5, 0))
											if bA and bz.Z > 0 then
												bx = _T
												_pc(function()
													bw.DrawLabel.Position = _v2(bz.X, bz.Y)
													bw.DrawLabel.Text = bw.Text
													bw.DrawLabel.Color = bw.Color
													bw.DrawLabel.Visible = _T
												end)
											end
										end
										if not bx then
											_pc(function()
												bw.DrawLabel.Visible = _F
											end)
										end
									end
								end
							end
						end
						local function bs()
							local bt = aS(aH)
							local bu = _tn(aM("WorldEspDist", 4500)) or 4500
							if aM("EntitiesESPExt", _F) then
								local bv = {}
								local bw = aM("EntitiesESPColor", _cr(255, 110, 90))
								for _, bx in _ip(aZ.collectKENEntities()) do
									local by = bt and _mf((bx.part.Position - bt.Position).Magnitude) or 0
									if by <= bu then
										bv[bx.instance] = _T
										local bz = _sf("[ENTITY] %s (%dm)", bx.name, by)
										bq(M3.WorldESP.Entities, bx.instance, bx.instance, bx.part, bz, bw)
									end
								end
								for k, bx in _pr(M3.WorldESP.Entities) do
									if not bv[k] or not k.Parent then
										bm(bx)
										M3.WorldESP.Entities[k] = nil
									end
								end
							else
								bo("Entities")
							end
							if aM("NpcTrainerESP", _F) then
								local bv = {}
								local bw = aM("NpcTrainerESPColor", _cr(205, 145, 255))
								for _, bx in _ip(aZ.collectKENNpcsAndTrainers()) do
									local by = bt and _mf((bx.part.Position - bt.Position).Magnitude) or 0
									if by <= bu then
										bv[bx.instance] = _T
										local bz = bx.folder == "Trainers" and "[TRAINER]" or "[NPC]"
										local bA = _sf("%s %s (%dm)", bz, bx.name, by)
										bq(M3.WorldESP.NpcsTrainers, bx.instance, bx.instance, bx.part, bA, bw)
									end
								end
								for k, bx in _pr(M3.WorldESP.NpcsTrainers) do
									if not bv[k] or not k.Parent then
										bm(bx)
										M3.WorldESP.NpcsTrainers[k] = nil
									end
								end
							else
								bo("NpcsTrainers")
							end
							if aM("BuyButtonsESP", _F) then
								local bv = {}
								local bw = aM("BuyButtonsESPColor", _cr(115, 235, 160))
								for _, bx in _ip(aZ.collectKENBuyButtons()) do
									local by = bt and _mf((bx.part.Position - bt.Position).Magnitude) or 0
									if by <= bu then
										bv[bx.instance] = _T
										local bz = _sf("[BUY] %s (%dm)", bx.name, by)
										bq(M3.WorldESP.BuyButtons, bx.instance, bx.instance, bx.part, bz, bw)
									end
								end
								for k, bx in _pr(M3.WorldESP.BuyButtons) do
									if not bv[k] or not k.Parent then
										bm(bx)
										M3.WorldESP.BuyButtons[k] = nil
									end
								end
							else
								bo("BuyButtons")
							end
							if aM("WaypointESP", _F) then
								local bv = {}
								local bw = aM("WaypointESPColor", _cr(255, 205, 85))
								for _, wp in _ip(aZ.collectKENWaypoints()) do
									local bx = wp.pos or (wp.part and wp.part.Position)
									if bx then
										local by = bt and _mf((bx - bt.Position).Magnitude) or 0
										if by <= bu then
											bv[wp.key] = _T
											local bz = wp.expiresAt
													and _sf(" [%ds]", _mx(0, math.ceil(wp.expiresAt - os.clock())))
												or ""
											local bA = _sf("[WP] %s (%dm)%s", wp.name, by, bz)
											bq(M3.WorldESP.Waypoints, wp.key, wp.instance, wp.part, bA, bw, bx)
										end
									end
								end
								for k, bx in _pr(M3.WorldESP.Waypoints) do
									if not bv[k] then
										bm(bx)
										M3.WorldESP.Waypoints[k] = nil
									end
								end
							else
								bo("Waypoints")
							end
							for k, bv in _pr(M3.WorldESP.Custom) do
								if not k or _tf(k) ~= "Instance" or not k.Parent then
									bm(bv)
									M3.WorldESP.Custom[k] = nil
								else
									local bw = bv.Part and bv.Part.Parent and bv.Part.Position
										or aZ.resolveWorldPosition(k)
									local bx = (bt and bw) and _mf((bw - bt.Position).Magnitude) or nil
									local by = bv.CustomTextFn and bv.CustomTextFn(k) or bv.BaseText or k.Name
									local bz = bx and _sf("%s (%dm)", _ts(by), bx) or _ts(by)
									bv.Text = bz
									if bv.Label and bv.Label.Parent then
										bv.Label.Text = bz
									end
								end
							end
						end
						local function bt(bu, bv)
							if _tf(bu) ~= "Instance" or not bu.Parent then
								return nil
							end
							bv = type(bv) == "table" and bv or {}
							local bw = aZ.resolveWorldPart(bu)
							if not bw then
								return nil
							end
							local bx = _tf(bv.color) == "Color3" and bv.color or _cr(255, 120, 80)
							local by = type(bv.text) == "string" and bv.text or bu.Name
							local bz = bq(M3.WorldESP.Custom, bu, bu, bw, by, bx)
							bz.BaseText = by
							if type(bv.text) == "function" then
								bz.CustomTextFn = bv.text
							end
							return bz
						end
						local function bu(bv)
							local bw = M3.WorldESP.Custom[bv]
							if bw then
								bm(bw)
								M3.WorldESP.Custom[bv] = nil
							end
						end
						local function bv(bw, bx)
							local ws = aP()
							local by = nil
							if _tf(bw) == "Instance" then
								by = bw
							elseif type(bw) == "string" and ws then
								by = ws:FindFirstChild(bw, _T)
							end
							if not by then
								return 0
							end
							local bz = 0
							for _, bA in _ip(by:GetChildren()) do
								if bt(bA, bx) then
									bz += 1
								end
							end
							local bA = by.ChildAdded:Connect(function(bB)
								_tkw(0.1)
								if not S.Unloaded and bB and bB.Parent then
									bt(bB, bx)
								end
							end)
							_tin(M3.WorldEspConns, bA)
							return bz
						end
						local function bw()
							for bx in _pr(M3.Overlay.Cache) do
								bf(bx)
							end
							if M3.Overlay.Holder then
								_pc(function()
									M3.Overlay.Holder:Destroy()
								end)
								M3.Overlay.Holder = nil
							end
							for _, bx in _ip({ "Entities", "NpcsTrainers", "BuyButtons", "Waypoints", "Custom" }) do
								bo(bx)
							end
							for _, bx in _ip(M3.WorldEspConns) do
								if bx and type(bx.Disconnect) == "function" then
									_pc(bx.Disconnect, bx)
								end
							end
							table.clear(M3.WorldEspConns)
							if type(ah.clearESPGroup) == "function" then
								for bx in _pr(an) do
									_pc(ah.clearESPGroup, bx)
								end
							end
						end
						local function bx(by, bz)
							local bA = aS(aH)
							if not bA or #by == 0 then
								aO(bz, "Nothing found nearby", 3, "Warning")
								return _F
							end
							local bB, bC = nil, math.huge
							for _, bD in _ip(by) do
								if bD.part and bD.part.Parent then
									local d = (bD.part.Position - bA.Position).Magnitude
									if d < bC then
										bC = d
										bB = bD
									end
								end
							end
							if bB and bB.part then
								bA.CFrame = bB.part.CFrame * _cf(0, 3, 3)
								aO(bz, _sf("Teleported to %s (%dm)", bB.name, _mf(bC)), 3, "Success")
								return _T
							end
							return _F
						end
						local function by(bz)
							local bA = _ts(bz or "")
							if #bA == 0 or bA == "-- None --" or not ar then
								aO("Player TP", "Pick a player first", 2, "Warning")
								return _F
							end
							local bB = ar:FindFirstChild(bA)
							local bC = bB and aS(bB)
							local bD = aS(aH)
							if bC and bD then
								bD.CFrame = bC.CFrame * _cf(0, 0, 3)
								aO("Player TP", "Teleported to " .. bB.DisplayName, 2, "Success")
								return _T
							end
							aO("Player TP", "Target character not found", 2, "Warning")
							return _F
						end
						local function bz(bA, bB)
							al.Spectating = bA and _T or _F
							local bC = aQ()
							if not bC then
								return _F
							end
							if not al.Spectating then
								local bD = aT(aH)
								if bD then
									bC.CameraSubject = bD
								end
								return _F
							end
							local bD = _ts(bB or aM("ESPTargetPlayer", al.SelectedPlayer or ""))
							if #bD == 0 or bD == "-- None --" or not ar then
								al.Spectating = _F
								aO("Spectate", "Select a valid player first", 2, "Warning")
								return _F
							end
							local bE = ar:FindFirstChild(bD)
							local bF = bE and aT(bE)
							if bF then
								al.SelectedPlayer = bD
								bC.CameraSubject = bF
								aO("Spectate", "Spectating " .. bE.DisplayName, 2, "Info")
								return _T
							end
							al.Spectating = _F
							aO("Spectate", "Target humanoid not found", 2, "Warning")
							return _F
						end
						aZ.hasDrawing = a1
						aZ.createDrawingSafe = a2
						aZ.removeDrawingSafe = a3
						aZ.resolveEnumFont = a5
						aZ.setOverlayFont = a_
						aZ.setPlayerESPColor = bc
						aZ.getPlayerDropdownValues = bj
						aZ.clearCategoryESP = bo
						aZ.clearAllEspOverlays = bw
						aZ.esp = bt
						aZ.espAll = bv
						aZ.unesp = bu
						aZ.teleportNearestEntity = function()
							return bx(aZ.collectKENEntities(), "Entity TP")
						end
						aZ.teleportNearestNpcOrTrainer = function()
							return bx(aZ.collectKENNpcsAndTrainers(), "NPC / Trainer TP")
						end
						aZ.teleportToPlayerByName = by
						aZ.setSpectatePlayer = bz
						aZ._renderOverlayPlayerESP = bl
						aZ._renderWorldDrawingLabels = br
						aZ._stepWorldESP = bs
						a_(al.EspFont)
					end
					do
						local function a0()
							if M3.LightingSaved or not ay then
								return
							end
							M3.LightingSaved = {
								Brightness = ay.Brightness,
								FogStart = ay.FogStart,
								FogEnd = ay.FogEnd,
								FogColor = ay.FogColor,
								GlobalShadows = ay.GlobalShadows,
								ClockTime = ay.ClockTime,
								Ambient = ay.Ambient,
								OutdoorAmbient = ay.OutdoorAmbient,
								ExposureCompensation = ay.ExposureCompensation,
							}
						end
						local function a1()
							if
								aM("FullBright", _F)
								or aM("CustomAmbient", _F)
								or aM("NoFog", _F)
								or aM("ForceTime", _F)
								or aM("GraphicsOptimizer", _F)
							then
								return
							end
							if not M3.LightingSaved or not ay then
								return
							end
							_pc(function()
								ay.Brightness = M3.LightingSaved.Brightness
								ay.FogStart = M3.LightingSaved.FogStart
								ay.FogEnd = M3.LightingSaved.FogEnd
								ay.FogColor = M3.LightingSaved.FogColor
								ay.GlobalShadows = M3.LightingSaved.GlobalShadows
								ay.ClockTime = M3.LightingSaved.ClockTime
								ay.Ambient = M3.LightingSaved.Ambient
								ay.OutdoorAmbient = M3.LightingSaved.OutdoorAmbient
								ay.ExposureCompensation = M3.LightingSaved.ExposureCompensation
							end)
							M3.LightingSaved = nil
						end
						local function a2(a3)
							al.FullBright = a3 and _T or _F
							if not ay then
								return
							end
							if al.FullBright then
								a0()
								_pc(function()
									ay.Brightness = 2.2
									ay.GlobalShadows = _F
									if not aM("CustomAmbient", _F) then
										ay.Ambient = _cr(205, 205, 205)
										ay.OutdoorAmbient = _cr(205, 205, 205)
									end
								end)
							else
								if M3.LightingSaved then
									_pc(function()
										ay.Brightness = M3.LightingSaved.Brightness
										if not aM("GraphicsOptimizer", _F) then
											ay.GlobalShadows = M3.LightingSaved.GlobalShadows
										end
										if not aM("CustomAmbient", _F) then
											ay.Ambient = M3.LightingSaved.Ambient
											ay.OutdoorAmbient = M3.LightingSaved.OutdoorAmbient
										end
									end)
								end
								a1()
							end
						end
						local function a3(a4, a5)
							al.CustomAmbient = a4 and _T or _F
							if _tf(a5) == "Color3" then
								al.AmbientColor = a5
							end
							if not ay then
								return
							end
							if al.CustomAmbient then
								a0()
								local a6 = _tf(al.AmbientColor) == "Color3" and al.AmbientColor or _cr(185, 185, 195)
								_pc(function()
									ay.Ambient = a6
									ay.OutdoorAmbient = a6
								end)
							else
								if M3.LightingSaved then
									_pc(function()
										if aM("FullBright", _F) then
											ay.Ambient = _cr(205, 205, 205)
											ay.OutdoorAmbient = _cr(205, 205, 205)
										else
											ay.Ambient = M3.LightingSaved.Ambient
											ay.OutdoorAmbient = M3.LightingSaved.OutdoorAmbient
										end
									end)
								end
								a1()
							end
						end
						local function a4(a5)
							al.NoFog = a5 and _T or _F
							if not ay then
								return
							end
							if al.NoFog then
								a0()
								_pc(function()
									ay.FogStart = 1e6
									ay.FogEnd = 1e6
								end)
								for _, a6 in _ip(ay:GetChildren()) do
									if a6:IsA("Atmosphere") then
										if not M3.AtmosphereSaved[a6] then
											M3.AtmosphereSaved[a6] =
												{ Density = a6.Density, Haze = a6.Haze, Glare = a6.Glare }
										end
										_pc(function()
											a6.Density = 0
											a6.Haze = 0
											a6.Glare = 0
										end)
									end
								end
							else
								if M3.LightingSaved then
									_pc(function()
										ay.FogStart = M3.LightingSaved.FogStart
										ay.FogEnd = M3.LightingSaved.FogEnd
									end)
								end
								for a6, a7 in _pr(M3.AtmosphereSaved) do
									if a6 and a6.Parent then
										_pc(function()
											a6.Density = a7.Density
											a6.Haze = a7.Haze
											a6.Glare = a7.Glare
										end)
									end
								end
								table.clear(M3.AtmosphereSaved)
								a1()
							end
						end
						local function a5(a6, a7)
							al.ForceTime = a6 and _T or _F
							if a7 ~= nil then
								al.ForceHour = _mc(_tn(a7) or 14, 0, 24)
							end
							if al.ForceTime and ay then
								a0()
								_pc(function()
									ay.ClockTime = al.ForceHour
								end)
							else
								if ay and M3.LightingSaved then
									_pc(function()
										ay.ClockTime = M3.LightingSaved.ClockTime
									end)
								end
								a1()
							end
						end
						local function a6(a7)
							al.GraphicsOptimizer = a7 and _T or _F
							local ws = aP()
							if al.GraphicsOptimizer then
								a0()
								if ay then
									_pc(function()
										ay.GlobalShadows = _F
									end)
									for _, a8 in _ip(ay:GetChildren()) do
										if
											a8:IsA("BlurEffect")
											or a8:IsA("BloomEffect")
											or a8:IsA("SunRaysEffect")
											or a8:IsA("DepthOfFieldEffect")
											or a8:IsA("ColorCorrectionEffect")
										then
											if M3.EffectsSaved[a8] == nil then
												M3.EffectsSaved[a8] = a8.Enabled
											end
											_pc(function()
												a8.Enabled = _F
											end)
										end
									end
								end
								if ws then
									local a8 = ws.Terrain
									if a8 and not M3.TerrainSaved then
										_pc(function()
											M3.TerrainSaved = {
												WaterReflectance = a8.WaterReflectance,
												WaterWaveSize = a8.WaterWaveSize,
												WaterWaveSpeed = a8.WaterWaveSpeed,
											}
											a8.WaterReflectance = 0
											a8.WaterWaveSize = 0
											a8.WaterWaveSpeed = 0
										end)
									end
									for _, a9 in _ip(ws:GetDescendants()) do
										if a9:IsA("ParticleEmitter") or a9:IsA("Trail") or a9:IsA("Beam") then
											if M3.EffectsSaved[a9] == nil then
												M3.EffectsSaved[a9] = a9.Enabled
											end
											_pc(function()
												a9.Enabled = _F
											end)
										end
									end
								end
							else
								for a8, a9 in _pr(M3.EffectsSaved) do
									if a8 and a8.Parent then
										_pc(function()
											a8.Enabled = a9
										end)
									end
								end
								table.clear(M3.EffectsSaved)
								if ws and ws.Terrain and M3.TerrainSaved then
									local a8 = ws.Terrain
									_pc(function()
										a8.WaterReflectance = M3.TerrainSaved.WaterReflectance
										a8.WaterWaveSize = M3.TerrainSaved.WaterWaveSize
										a8.WaterWaveSpeed = M3.TerrainSaved.WaterWaveSpeed
									end)
									M3.TerrainSaved = nil
								end
								if ay and M3.LightingSaved and not aM("FullBright", _F) then
									_pc(function()
										ay.GlobalShadows = M3.LightingSaved.GlobalShadows
									end)
								end
								a1()
							end
						end
						local function a7()
							if not ay then
								return
							end
							if aM("ForceTime", _F) then
								a0()
								local h = _mc(_tn(aM("ForceHour", 14)) or 14, 0, 24)
								if _ma(ay.ClockTime - h) > 0.05 then
									ay.ClockTime = h
								end
							end
							if aM("FullBright", _F) then
								a0()
								if ay.Brightness < 2.0 then
									ay.Brightness = 2.2
								end
								if ay.GlobalShadows then
									ay.GlobalShadows = _F
								end
							end
							if aM("CustomAmbient", _F) then
								a0()
								local a8 = aM("AmbientColor", al.AmbientColor)
								if _tf(a8) == "Color3" then
									if ay.Ambient ~= a8 then
										ay.Ambient = a8
									end
									if ay.OutdoorAmbient ~= a8 then
										ay.OutdoorAmbient = a8
									end
								end
							end
							if aM("NoFog", _F) then
								a0()
								if ay.FogEnd < 9e5 then
									ay.FogEnd = 1e6
								end
							end
						end
						local function a8(a9, a_)
							al.FOVChanger = a9 and _T or _F
							if a_ ~= nil then
								al.FOVValue = _mc(_tn(a_) or 75, 30, 120)
							end
							local ba = aQ()
							if not ba then
								return
							end
							if al.FOVChanger then
								if M3.SavedFOV == nil then
									M3.SavedFOV = ba.FieldOfView
								end
								ba.FieldOfView = al.FOVValue
							else
								ba.FieldOfView = M3.SavedFOV or 70
								M3.SavedFOV = nil
							end
						end
						local function a9(a_)
							al.InfZoom = a_ and _T or _F
							if not aH then
								return
							end
							if al.InfZoom then
								if M3.SavedMaxZoom == nil then
									M3.SavedMaxZoom = aH.CameraMaxZoomDistance
								end
								aH.CameraMaxZoomDistance = 1e5
							elseif M3.SavedMaxZoom ~= nil then
								aH.CameraMaxZoomDistance = M3.SavedMaxZoom
								M3.SavedMaxZoom = nil
							end
						end
						local function a_(ba)
							al.Freecam = ba and _T or _F
							local bc = aQ()
							local bd = aS(aH)
							if al.Freecam then
								if not bc then
									al.Freecam = _F
									return
								end
								M3.Freecam.Active = _T
								M3.Freecam.SavedType = bc.CameraType
								M3.Freecam.CF = bc.CFrame
								local rx, ry = bc.CFrame:ToEulerAnglesYXZ()
								M3.Freecam.Pitch = rx
								M3.Freecam.Yaw = ry
								bc.CameraType = Enum.CameraType.Scriptable
								if bd then
									bd.Anchored = _T
								end
							else
								M3.Freecam.Active = _F
								if bc then
									bc.CameraType = M3.Freecam.SavedType or Enum.CameraType.Custom
								end
								M3.Freecam.SavedType = nil
								M3.Freecam.CF = nil
								if bd and not aM("FreezeChar", _F) then
									bd.Anchored = _F
								end
							end
						end
						local function ba(dt)
							M3.FPSFrameCount += 1
							local bc = os.clock()
							if (bc - M3.FPSLastSample) >= 0.5 then
								M3.FPSValue = _mx(1, _mf(M3.FPSFrameCount / (bc - M3.FPSLastSample) + 0.5))
								M3.FPSFrameCount = 0
								M3.FPSLastSample = bc
							end
							local bd = aQ()
							if not bd then
								return
							end
							if aM("FOVChanger", _F) then
								if M3.SavedFOV == nil then
									M3.SavedFOV = bd.FieldOfView
								end
								bd.FieldOfView = _mc(_tn(aM("FOVValue", 75)) or 75, 30, 120)
							end
							if aM("Freecam", _F) and M3.Freecam.Active then
								bd.CameraType = Enum.CameraType.Scriptable
								if av and av:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
									local be = av:GetMouseDelta()
									M3.Freecam.Yaw -= be.X * 0.004
									M3.Freecam.Pitch = _mc(M3.Freecam.Pitch - be.Y * 0.004, -1.5, 1.5)
								end
								local be = _CF.fromEulerAnglesYXZ(M3.Freecam.Pitch, M3.Freecam.Yaw, 0)
								local bf = (M3.Freecam.CF and M3.Freecam.CF.Position) or bd.CFrame.Position
								local bh = _V3.zero
								if av then
									if av:IsKeyDown(Enum.KeyCode.W) then
										bh += be.LookVector
									end
									if av:IsKeyDown(Enum.KeyCode.S) then
										bh -= be.LookVector
									end
									if av:IsKeyDown(Enum.KeyCode.D) then
										bh += be.RightVector
									end
									if av:IsKeyDown(Enum.KeyCode.A) then
										bh -= be.RightVector
									end
									if av:IsKeyDown(Enum.KeyCode.E) or av:IsKeyDown(Enum.KeyCode.Space) then
										bh += _vn(0, 1, 0)
									end
									if av:IsKeyDown(Enum.KeyCode.Q) or av:IsKeyDown(Enum.KeyCode.LeftShift) then
										bh -= _vn(0, 1, 0)
									end
								end
								local bi = _mc(_tn(aM("FreecamSpeed", 80)) or 80, 10, 400)
								local bj = _mc(_tn(dt) or 0.016, 0.001, 0.1)
								local bk = bf + (bh.Magnitude > 0 and (bh.Unit * bi * bj) or _V3.zero)
								local bl = _cf(bk) * be
								M3.Freecam.CF = bl
								bd.CFrame = bl
							end
						end
						local function bc(bd)
							al.HidePlayers = bd and _T or _F
							if al.HidePlayers then
								if ar then
									for _, be in _ip(ar:GetPlayers()) do
										if be ~= aH and be.Character then
											for _, bf in _ip(be.Character:GetDescendants()) do
												if bf:IsA("BasePart") or bf:IsA("Decal") then
													if M3.HiddenParts[bf] == nil then
														M3.HiddenParts[bf] = bf.LocalTransparencyModifier
													end
													bf.LocalTransparencyModifier = 1
												end
											end
										end
									end
								end
							else
								for be, bf in _pr(M3.HiddenParts) do
									if be and be.Parent then
										_pc(function()
											be.LocalTransparencyModifier = bf
										end)
									end
								end
								table.clear(M3.HiddenParts)
							end
						end
						local function bd()
							if not aM("HidePlayers", _F) or not ar then
								return
							end
							for _, be in _ip(ar:GetPlayers()) do
								if be ~= aH and be.Character then
									for _, bf in _ip(be.Character:GetDescendants()) do
										if
											(bf:IsA("BasePart") or bf:IsA("Decal"))
											and bf.LocalTransparencyModifier < 1
										then
											if M3.HiddenParts[bf] == nil then
												M3.HiddenParts[bf] = bf.LocalTransparencyModifier
											end
											bf.LocalTransparencyModifier = 1
										end
									end
								end
							end
						end
						local function be(bf)
							al.Disable3DRendering = bf and _T or _F
							if at then
								_pc(function()
									at:Set3dRenderingEnabled(not al.Disable3DRendering)
								end)
							end
						end
						local function bf(bh)
							al.HideScreenAFK = bh and _T or _F
							if not al.HideScreenAFK then
								if M3.HideScreenGui then
									_pc(function()
										M3.HideScreenGui:Destroy()
									end)
									M3.HideScreenGui = nil
									M3.HideScreenLabel = nil
								end
								return
							end
							if M3.HideScreenGui and M3.HideScreenGui.Parent then
								return
							end
							local bi = ao("gethui")
							local bj = (type(bi) == "function" and _sl(2, _pc(bi)))
								or aD
								or (aH and aH:FindFirstChild("PlayerGui"))
							if _tf(bj) ~= "Instance" then
								return
							end
							local sg = _iw("ScreenGui")
							sg.Name = "KatalystHub_KEN_HideScreen"
							sg.IgnoreGuiInset = _T
							sg.DisplayOrder = 100
							sg.ResetOnSpawn = _F
							sg.Parent = bj
							local bg = _iw("Frame")
							bg.Size = _us(1, 1)
							bg.BackgroundColor3 = _cr(10, 12, 16)
							bg.BorderSizePixel = 0
							bg.Parent = sg
							local bk = _iw("TextLabel")
							bk.Size = _un(1, 0, 0, 36)
							bk.Position = _un(0, 0, 0.44, -20)
							bk.BackgroundTransparency = 1
							bk.Font = Enum.Font.GothamBold
							bk.TextSize = 24
							bk.TextColor3 = _cr(0, 210, 255)
							bk.Text = "KATALYST — KEN (AFK SCREEN)"
							bk.Parent = bg
							local bl = _iw("TextLabel")
							bl.Size = _un(1, 0, 0, 28)
							bl.Position = _un(0, 0, 0.44, 20)
							bl.BackgroundTransparency = 1
							bl.Font = Enum.Font.Code
							bl.TextSize = 15
							bl.TextColor3 = _cr(210, 220, 230)
							bl.Text = "Toggle 'Hide Screen (AFK)' off or press RightControl to return"
							bl.Parent = bg
							M3.HideScreenGui = sg
							M3.HideScreenLabel = bl
						end
						local function bh(bi, bj)
							al.FPSCapEnabled = bi and _T or _F
							if bj ~= nil then
								al.FPSCap = _mc(_tn(bj) or 60, 10, 360)
							end
							local bk = ao("setfpscap")
							if type(bk) == "function" then
								_pc(bk, al.FPSCapEnabled and al.FPSCap or 0)
							end
						end
						local function bi(bj)
							al.NoAnimations = bj and _T or _F
							if M3.NoAnimConn then
								_pc(function()
									M3.NoAnimConn:Disconnect()
								end)
								M3.NoAnimConn = nil
							end
							M3.NoAnimChar = nil
							if not al.NoAnimations then
								return
							end
							local bk = aR(aH)
							local bl = aT(aH)
							local bm = bl and bl:FindFirstChildOfClass("Animator")
							if bk and bm then
								M3.NoAnimChar = bk
								for _, bn in _ip(bm:GetPlayingAnimationTracks()) do
									_pc(bn.Stop, bn, 0)
								end
								M3.NoAnimConn = bm.AnimationPlayed:Connect(function(bn)
									if not S.Unloaded and aM("NoAnimations", _F) and bn then
										task.defer(pcall, bn.Stop, bn, 0)
									end
								end)
							end
						end
						local function bj(bk)
							al.BigHead = bk and _T or _F
							local bl = aR(aH)
							local bm = aT(aH)
							local hs = (bl and bl:FindFirstChild("HeadScale"))
								or (bm and bm:FindFirstChild("HeadScale"))
							if hs and hs:IsA("NumberValue") then
								hs.Value = al.BigHead and 3.5 or (_tn(aM("CharScale", 1.0)) or 1.0)
							end
						end
						local function bk(bl)
							local sc = _mc(_tn(bl) or 1.0, 0.3, 5.0)
							al.CharScale = sc
							local bm = aR(aH)
							local bn = aT(aH)
							if not bm and not bn then
								return _F
							end
							local bo = _F
							for _, bq in _ip({ "BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale" }) do
								local nv = (bm and bm:FindFirstChild(bq)) or (bn and bn:FindFirstChild(bq))
								if nv and nv:IsA("NumberValue") then
									if bq == "HeadScale" and aM("BigHead", _F) then
										nv.Value = _mx(sc, 3.5)
									else
										nv.Value = sc
									end
									bo = _T
								end
							end
							return bo
						end
						local function bl()
							local bm = aS(aH)
							if not bm then
								aO("Fling", "No character root part found", 2, "Warning")
								return _F
							end
							bm.AssemblyLinearVelocity = _vn(math.random(-80, 80), 320, math.random(-80, 80))
							return _T
						end
						local function bm(bn)
							al.SimRadiusUnlock = bn and _T or _F
							if not al.SimRadiusUnlock or not aH then
								return
							end
							local bo = ao("sethiddenproperty")
							if type(bo) == "function" then
								_pc(bo, aH, "MaxSimulationRadius", math.huge)
								_pc(bo, aH, "SimulationRadius", math.huge)
							end
						end
						local function bn(dt)
							local bo = aR(aH)
							local bq = aS(aH)
							local br = aT(aH)
							if aM("NoAnimations", _F) and bo and M3.NoAnimChar ~= bo then
								bi(_T)
							end
							if bq then
								if aM("FreezeChar", _F) then
									if not bq.Anchored then
										bq.Anchored = _T
									end
								elseif bq.Anchored and not aM("Freecam", _F) and not aM("FlyEnabled", _F) then
									bq.Anchored = _F
								end
								if aM("SpinChar", _F) then
									local bs = _tn(aM("SpinSpeed", 24)) or 24
									M3.SpinAngle = (M3.SpinAngle + bs * (_tn(dt) or 0.016)) % (math.pi * 2)
									bq.CFrame = _cf(bq.Position) * _ca(0, M3.SpinAngle, 0)
								end
							end
							if br then
								if aM("SitChar", _F) and not br.Sit then
									br.Sit = _T
								end
							end
						end
						local function bo()
							local bq = 0
							if aC and type(aC.GetTotalMemoryUsageMb) == "function" then
								local ok, m = _pc(aC.GetTotalMemoryUsageMb, aC)
								if ok and type(m) == "number" then
									bq = _mf(m)
								end
							end
							local br = _sf(
								"%d fps  |  Memory: %d MB  |  Uptime: %s",
								M3.FPSValue,
								bq,
								aZ.formatDuration(os.clock() - M3.StartTime)
							)
							if M3.Labels.PerfInfo and M3.Labels.PerfInfo.SetText then
								M3.Labels.PerfInfo:SetText(br)
							end
							if M3.HideScreenLabel and M3.HideScreenLabel.Parent then
								M3.HideScreenLabel.Text = br
							end
						end
						aZ.applyFullBright = a2
						aZ.applyCustomAmbient = a3
						aZ.applyNoFog = a4
						aZ.setForceTimeEnabled = a5
						aZ.applyGraphicsOptimizer = a6
						aZ.setFOVEnabled = a8
						aZ.setInfZoomEnabled = a9
						aZ.setFreecamEnabled = a_
						aZ.setHidePlayersEnabled = bc
						aZ.setDisable3DRendering = be
						aZ.setHideScreenAFK = bf
						aZ.applyFPSCap = bh
						aZ.setNoAnimEnabled = bi
						aZ.applyBigHead = bj
						aZ.applyCharScale = bk
						aZ.triggerSelfFling = bl
						aZ.applySimRadiusUnlock = bm
						aZ._stepLightingGuards = a7
						aZ._stepCameraRender = ba
						aZ._stepHidePlayers = bd
						aZ._stepCharacterMods = bn
						aZ._stepPerfLabel = bo
					end
					do
						local function a0()
							local a1 = { ao("request"), ao("http_request") }
							local a2 = ao("syn")
							if type(a2) == "table" and type(a2.request) == "function" then
								_tin(a1, a2.request)
							end
							local a3 = ao("http")
							if type(a3) == "table" and type(a3.request) == "function" then
								_tin(a1, a3.request)
							end
							for _, fn in _ip(a1) do
								if type(fn) == "function" then
									return fn
								end
							end
							return nil
						end
						local function a1(a2)
							local fn = a0()
							if fn then
								local ok, a3 = _pc(fn, a2)
								if ok and type(a3) == "table" then
									return _T, a3
								end
							end
							if a2 and a2.Method == "GET" and type(game.HttpGet) == "function" then
								local ok, a3 = _pc(game.HttpGet, game, a2.Url)
								if ok and type(a3) == "string" then
									return _T, { StatusCode = 200, Body = a3 }
								end
							end
							return _F, nil
						end
						local function a2(a3)
							local a4 = M3.WebhookBucket
							if a3 < a4.readyAt then
								return _F
							end
							for i = #a4.used, 1, -1 do
								if (a3 - a4.used[i]) >= 62 then
									_trm(a4.used, i)
								end
							end
							return #a4.used < a4.perMinute
						end
						local function a3()
							local a4 = _ts(aM("WebhookURL", al.WebhookURL or "")):gsub("^%s*(.-)%s*$", "%1")
							if #a4 == 0 or not a4:match("^https?://") then
								return nil
							end
							return a4
						end
						local function a4(a5, a6, a7, a8, a9)
							local a_ = a3()
							if not a_ or not ax then
								return _F
							end
							local ba = os.clock()
							if a5 ~= "Test" and (ba - (M3.WebhookCooldowns[a5] or 0)) < 3 then
								return _F
							end
							if not a2(ba) then
								return _F
							end
							_tin(M3.WebhookBucket.used, ba)
							M3.WebhookCooldowns[a5] = ba
							local bc = {
								username = "Katalyst — KEN",
								embeds = {
									{
										title = _ts(a6 or "Katalyst | KEN"),
										description = _ts(a7 or ""),
										color = _tn(a8) or 5814783,
										fields = a9,
										footer = {
											text = _sf(
												"%s | PlaceId: %d | JobId: %s",
												aH and aH.Name or "Player",
												game.PlaceId,
												_ts(game.JobId)
											),
										},
									},
								},
							}
							local bd, be = _pc(ax.JSONEncode, ax, bc)
							if not bd or type(be) ~= "string" then
								return _F
							end
							_tks(function()
								local ok, bf = a1({
									Url = a_,
									Method = "POST",
									Headers = { ["Content-Type"] = "application/json" },
									Body = be,
								})
								if ok and type(bf) == "table" and _tn(bf.StatusCode) == 429 then
									local bh = 5
									if type(bf.Headers) == "table" then
										bh = _tn(bf.Headers["Retry-After"] or bf.Headers["retry-after"]) or 5
									end
									M3.WebhookBucket.readyAt = os.clock() + bh
								end
							end)
							return _T
						end
						aZ.httpRequestSafe = a1
						aZ.getValidWebhookURL = a3
						aZ.sendEventWebhook = a4
					end
					do
						local function a0()
							for a1, a2 in _pr(M3.ChatSpyConns) do
								if a2 and type(a2.Disconnect) == "function" then
									_pc(a2.Disconnect, a2)
								end
								M3.ChatSpyConns[a1] = nil
							end
							if M3.ChatSpyGui then
								_pc(function()
									M3.ChatSpyGui:Destroy()
								end)
								M3.ChatSpyGui = nil
								M3.ChatSpyList = nil
							end
							table.clear(M3.ChatSpyLines)
						end
						local function a1()
							if M3.ChatSpyGui and M3.ChatSpyGui.Parent then
								return M3.ChatSpyGui
							end
							local a2 = ao("gethui")
							local a3 = (type(a2) == "function" and _sl(2, _pc(a2)))
								or aD
								or (aH and aH:FindFirstChild("PlayerGui"))
							if _tf(a3) ~= "Instance" then
								return nil
							end
							local sg = _iw("ScreenGui")
							sg.Name = "KatalystHub_KEN_ChatSpy"
							sg.ResetOnSpawn = _F
							sg.DisplayOrder = 500
							sg.Parent = a3
							local a4 = _iw("Frame")
							a4.Size = _uo(380, 210)
							a4.Position = _un(0, 18, 1, -240)
							a4.BackgroundColor3 = _cr(16, 18, 24)
							a4.BackgroundTransparency = 0.15
							a4.BorderSizePixel = 0
							a4.Active = _T
							a4.Draggable = _T
							a4.Parent = sg
							local a5 = _iw("UICorner")
							a5.CornerRadius = UDim.new(0, 8)
							a5.Parent = a4
							local a6 = _iw("TextLabel")
							a6.Size = _un(1, -12, 0, 24)
							a6.Position = _uo(8, 2)
							a6.BackgroundTransparency = 1
							a6.Font = Enum.Font.GothamBold
							a6.TextSize = 13
							a6.TextXAlignment = Enum.TextXAlignment.Left
							a6.TextColor3 = _cr(0, 210, 255)
							a6.Text = "KEN Chat Spy"
							a6.Parent = a4
							local a7 = _iw("ScrollingFrame")
							a7.Position = _uo(6, 26)
							a7.Size = _un(1, -12, 1, -32)
							a7.BackgroundTransparency = 1
							a7.BorderSizePixel = 0
							a7.ScrollBarThickness = 3
							a7.AutomaticCanvasSize = Enum.AutomaticSize.Y
							a7.CanvasSize = _un()
							a7.Parent = a4
							local a8 = _iw("UIListLayout")
							a8.Padding = UDim.new(0, 2)
							a8.SortOrder = Enum.SortOrder.LayoutOrder
							a8.Parent = a7
							M3.ChatSpyGui = sg
							M3.ChatSpyList = a7
							return sg
						end
						local function a2(a3, a4)
							if not aM("KenChatSpy", al.KenChatSpy) then
								return
							end
							local a5 = M3.ChatSpyList
							if not a5 or not a5.Parent then
								a1()
								a5 = M3.ChatSpyList
							end
							if not a5 then
								return
							end
							local a6 = _iw("TextLabel")
							a6.Size = _un(1, -6, 0, 0)
							a6.AutomaticSize = Enum.AutomaticSize.Y
							a6.BackgroundTransparency = 1
							a6.TextWrapped = _T
							a6.TextXAlignment = Enum.TextXAlignment.Left
							a6.Font = Enum.Font.Code
							a6.TextSize = 12
							a6.TextColor3 = _cr(230, 236, 244)
							a6.Text = _sf("[%s]: %s", _ts(a3), _ts(a4))
							a6.Parent = a5
							_tin(M3.ChatSpyLines, a6)
							while #M3.ChatSpyLines > 50 do
								local a7 = _trm(M3.ChatSpyLines, 1)
								if a7 then
									_pc(function()
										a7:Destroy()
									end)
								end
							end
						end
						local function a3(a4)
							if _tf(a4) ~= "Instance" then
								return
							end
							local a5 = "Chat_" .. _ts(a4.UserId)
							if M3.ChatSpyConns[a5] then
								return
							end
							local a6, a7 = _pc(function()
								return a4.Chatted
							end)
							if a6 and a7 and type(a7.Connect) == "function" then
								M3.ChatSpyConns[a5] = a7:Connect(function(a8)
									if not S.Unloaded and aM("KenChatSpy", al.KenChatSpy) then
										a2(a4.DisplayName or a4.Name, a8)
									end
								end)
							end
						end
						local function a4()
							local a5 = aM("KenChatSpy", al.KenChatSpy) and _T or _F
							if not a5 then
								if M3.ChatSpyGui or next(M3.ChatSpyConns) ~= nil then
									a0()
								end
								return
							end
							a1()
							if ar then
								for _, a6 in _ip(ar:GetPlayers()) do
									a3(a6)
								end
								if not M3.ChatSpyConns.PlayerAdded then
									M3.ChatSpyConns.PlayerAdded = ar.PlayerAdded:Connect(function(a6)
										if not S.Unloaded and aM("KenChatSpy", al.KenChatSpy) then
											a3(a6)
										end
									end)
								end
							end
							if aG and not M3.ChatSpyConns.TextChat and aG.MessageReceived then
								M3.ChatSpyConns.TextChat = aG.MessageReceived:Connect(function(a6)
									if S.Unloaded or not aM("KenChatSpy", al.KenChatSpy) then
										return
									end
									if type(a6) == "userdata" or type(a6) == "table" then
										local a7 = a6.TextSource
										local a8 = a6.Text
										if a8 and #a8 > 0 then
											local a9 = a7 and a7.Name or "System"
											a2(a9, a8)
										end
									end
								end)
							end
						end
						local function a5(a6)
							if not ar then
								return 0
							end
							local a7 = 0
							for _, a8 in _ip(ar:GetPlayers()) do
								if a8 ~= aH then
									local a9 = aZ.resolveStaffRole(a8)
									if a9 then
										a7 += 1
										if not M3.AlertedStaff[a8.UserId] then
											M3.AlertedStaff[a8.UserId] = _T
											local a_ = _sf("%s (@%s) — %s", a8.DisplayName, a8.Name, a9)
											warn("[KEN] STAFF DETECTED: " .. a_)
											aO("Staff Alert", a_, 8, "Warning")
											if aM("WebhookStaffAlert", _F) and aZ.sendEventWebhook then
												aZ.sendEventWebhook(
													"StaffAlert",
													"KEN Staff Detected",
													_sf("**%s** (@%s) joined as **%s**", a8.DisplayName, a8.Name, a9),
													15158332
												)
											end
											if aM("StaffAutoLeave", _F) and aH then
												_pc(function()
													aH:Kick("[Katalyst] Staff detected: " .. a_)
												end)
												return a7
											elseif aM("StaffAutoHop", _F) and aZ.hopServer then
												aZ.hopServer(aM("HopTo", al.HopMode or "Random"))
												return a7
											end
										end
									end
								end
							end
							if a6 and a7 == 0 then
								aO("Staff Alert", "No staff detected in server", 3, "Info")
							end
							return a7
						end
						local function a6(a7)
							if _tf(a7) ~= "Instance" then
								return _F
							end
							local a8 = a7:GetAttribute("Attacking")
								or a7:GetAttribute("Action")
								or a7:GetAttribute("Swing")
								or a7:GetAttribute("Combat")
							if a8 then
								return _T
							end
							local a9 = a7:FindFirstChildOfClass("Humanoid")
							local a_ = a9 and a9:FindFirstChildOfClass("Animator")
							if a_ then
								for _, ba in _ip(a_:GetPlayingAnimationTracks()) do
									local bc = ba.Animation
									if bc and ba.IsPlaying then
										local bd = _ts(bc.Name .. " " .. bc.AnimationId):lower()
										if
											bd:find("punch", 1, _T)
											or bd:find("kick", 1, _T)
											or bd:find("heavy", 1, _T)
											or bd:find("attack", 1, _T)
											or bd:find("m1", 1, _T)
										then
											return _T
										end
									end
								end
							end
							return _F
						end
						local function a7()
							local a8 = aM("ProximityAlert", _F)
							local a9 = aM("CombatProximityAlert", _F)
							if not a8 and not a9 then
								return
							end
							local a_ = aS(aH)
							if not a_ or not ar then
								return
							end
							local ba = _tn(aM("ProximityDist", 45)) or 45
							local bc = os.clock()
							for _, bd in _ip(ar:GetPlayers()) do
								if bd ~= aH then
									local be = aS(bd)
									local bf = aR(bd)
									local bh = aT(bd)
									if be and bf and bh and bh.Health > 0 then
										local bi = (be.Position - a_.Position).Magnitude
										if bi <= ba then
											local bj = a6(bf)
											if a8 or (a9 and bj) then
												local bk = M3.AlertedProximity[bd.UserId] or 0
												if (bc - bk) >= 12 then
													M3.AlertedProximity[bd.UserId] = bc
													local bl = bj and "ATTACKING NEARBY" or "Player Nearby"
													local bm = _sf(
														"%s (@%s) — %d studs away",
														bd.DisplayName,
														bd.Name,
														_mf(bi)
													)
													aO(bl, bm, 4, bj and "Warning" or "Info")
													if aM("WebhookProximity", _F) and aZ.sendEventWebhook then
														aZ.sendEventWebhook(
															"Proximity",
															bl,
															bm,
															bj and 15105570 or 3447003
														)
													end
												end
											end
										elseif M3.AlertedProximity[bd.UserId] and bi > (ba + 15) then
											M3.AlertedProximity[bd.UserId] = nil
										end
									end
								end
							end
						end
						local function a8()
							if S.Unloaded then
								return
							end
							aK("IdleKeepAlive", function()
								if az then
									az:CaptureController()
									az:ClickButton2(_v2(0, 0))
								end
							end)
							M3.IdleLastPulseAt = os.clock()
						end
						local function a9(a_)
							al.IdleKeepAlive = a_ and _T or _F
							aL("Mod03_IdleKeepAlive")
							if al.IdleKeepAlive then
								M3.IdleLastPulseAt = os.clock()
								if aH then
									local ba, bc = _pc(function()
										return aH.Idled
									end)
									if ba and bc and type(bc.Connect) == "function" then
										am.Mod03_IdleKeepAlive = bc:Connect(function()
											if S.Unloaded or not aM("IdleKeepAlive", _F) then
												return
											end
											a8()
										end)
									end
								end
							end
						end
						local function a_()
							if aM("IdleKeepAlive", _F) then
								local ba = _mc(_tn(aM("IdleInterval", 240)) or 240, 30, 900)
								if (os.clock() - M3.IdleLastPulseAt) >= ba then
									a8()
								end
							end
							if aM("AntiAfkTp", al.AntiAfkTp) and (os.clock() - M3.LastAfkTpAt) >= 45 then
								M3.LastAfkTpAt = os.clock()
								aV("AntiAfkTp")
								if aH then
									local ba = aH:FindFirstChild("PlayerGui")
									local bc = ba and (ba:FindFirstChild("AFK", _T) or ba:FindFirstChild("AntiAfk", _T))
									if bc and bc:IsA("GuiObject") and bc.Visible then
										local bd = bc:FindFirstChildWhichIsA("GuiButton", _T)
										local be = ao("firesignal")
										if bd and type(be) == "function" then
											_pc(be, bd.MouseButton1Click)
										end
									end
								end
							end
						end
						local function ba()
							local bc = ao("getconnections")
							if type(bc) ~= "function" or not aE then
								return _F
							end
							_pc(function()
								for _, bd in _ip(bc(aE.Error)) do
									if bd and type(bd.Disable) == "function" then
										_pc(bd.Disable, bd)
									end
								end
							end)
							return _T
						end
						local function bc(bd)
							al.AntiKick = bd and _T or _F
							if not al.AntiKick then
								return
							end
							if not M3.AntiKickInstalled then
								local be = ao("hookmetamethod")
								local bf = ao("getnamecallmethod")
								local bh = ao("newcclosure")
								local bi = ao("checkcaller")
								if type(be) == "function" and type(bf) == "function" then
									local bj = type(bh) == "function" and bh or function(f)
										return f
									end
									local ok = _pc(function()
										local bk
										bk = be(
											game,
											"__namecall",
											bj(function(self, ...)
												if al.AntiKick and not S.Unloaded and self == aH then
													local bl = type(bi) ~= "function" or not bi()
													if bl and _ts(bf()):lower() == "kick" then
														task.defer(aO, "Anti Kick", "Blocked a kick", 3, "Warning")
														return nil
													end
												end
												return bk(self, ...)
											end)
										)
									end)
									if ok then
										M3.AntiKickInstalled = _T
									end
								end
							end
						end
						local function bd(be)
							al.AutoRejoinDisconnect = be and _T or _F
							if al.AutoRejoinDisconnect and not M3.AutoRejoinInstalled and aB then
								local bf, bh = _pc(function()
									return aB.ErrorMessageChanged
								end)
								if bf and bh and type(bh.Connect) == "function" then
									M3.AutoRejoinInstalled = _T
									am.Mod03_AutoRejoin = bh:Connect(function()
										if S.Unloaded or not aM("AutoRejoinDisconnect", _F) then
											return
										end
										_tkd(2.0, function()
											if not S.Unloaded and aM("AutoRejoinDisconnect", _F) and aw and aH then
												_pc(aw.TeleportToPlaceInstance, aw, game.PlaceId, game.JobId, aH)
											end
										end)
									end)
								end
							end
						end
						local function be()
							return "KatalystHub_" .. aI .. "/rejoin_spot.json"
						end
						local function bf()
							local bh = aS(aH)
							if not bh then
								return _F
							end
							al.SavedSpot = bh.CFrame
							local bi = ao("writefile")
							local bj = ao("makefolder")
							if type(bi) == "function" and ax then
								_pc(function()
									if type(bj) == "function" then
										_pc(bj, "KatalystHub_" .. aI)
									end
									local bk =
										{ place = game.PlaceId, at = os.time(), cf = { bh.CFrame:GetComponents() } }
									bi(be(), ax:JSONEncode(bk))
								end)
							end
							return _T
						end
						local function bh()
							local bi = be()
							local bj = ao("isfile")
							local bk = ao("readfile")
							local bl = ao("delfile")
							if type(bj) ~= "function" or type(bk) ~= "function" or not ax then
								return _F
							end
							local bm, bn = _pc(bj, bi)
							if not bm or not bn then
								return _F
							end
							local bo, bq = _pc(bk, bi)
							if not bo or type(bq) ~= "string" then
								return _F
							end
							local br, bs = _pc(ax.JSONDecode, ax, bq)
							if not br or type(bs) ~= "table" or type(bs.cf) ~= "table" or #bs.cf < 12 then
								return _F
							end
							if _tn(bs.place) ~= game.PlaceId then
								return _F
							end
							if bs.at and (os.time() - _tn(bs.at)) > 600 then
								if type(bl) == "function" then
									_pc(bl, bi)
								end
								return _F
							end
							local cf = _cf(table.unpack(bs.cf, 1, 12))
							al.SavedSpot = cf
							if type(bl) == "function" then
								_pc(bl, bi)
							end
							task.defer(function()
								for _ = 1, 20 do
									local r = aS(aH)
									if r then
										r.CFrame = cf
										aO("Rejoin Spot", "Returned to your saved spot", 3, "Success")
										break
									end
									_tkw(0.25)
								end
							end)
							return _T
						end
						local function bi()
							if not aM("WebhookDeath", _F) then
								return
							end
							local bj = aR(aH)
							local bk = aT(aH)
							if bj and bk and M3.DeathBoundChar ~= bj then
								M3.DeathBoundChar = bj
								aL("Mod03_DeathWatch")
								am.Mod03_DeathWatch = bk.Died:Connect(function()
									if not S.Unloaded and aM("WebhookDeath", _F) and aZ.sendEventWebhook then
										aZ.sendEventWebhook(
											"Death",
											"KEN Character Died",
											"Your character died in server " .. _ts(game.JobId),
											15158332
										)
									end
								end)
							end
						end
						local function bj()
							for _, c in _ip(M3.RoadworkWaypointConns) do
								if c and type(c.Disconnect) == "function" then
									_pc(c.Disconnect, c)
								end
							end
							table.clear(M3.RoadworkWaypointConns)
							local bk = aU("RoadworkWaypointPush")
							if bk and bk:IsA("RemoteEvent") then
								local bl = bk.OnClientEvent:Connect(function(bm)
									if S.Unloaded then
										return
									end
									local bn = aZ.resolveWorldPosition(bm)
									local bo = 60
									if type(bm) == "table" then
										bn = bn
											or aZ.resolveWorldPosition(
												bm.Position or bm.position or bm.CFrame or bm.cframe or bm.Target
											)
										bo = _tn(bm.Duration or bm.duration or bm.Timer or bm.time) or bo
									end
									if bn then
										local bq = _sf("%.1f_%.1f_%.1f", bn.X, bn.Y, bn.Z)
										M3.TrackedWaypoints[bq] = {
											pos = bn,
											label = "Roadwork Waypoint",
											expiresAt = os.clock() + _mx(5, bo),
										}
									end
								end)
								_tin(M3.RoadworkWaypointConns, bl)
							end
						end
						local function bk()
							local bl = M3.Labels.WaypointTimer
							if not bl or not bl.SetText then
								return
							end
							local bm = aZ.collectKENWaypoints()
							if #bm == 0 then
								bl:SetText("Waypoint Timer: No active waypoint")
								return
							end
							local bn = aS(aH)
							local bo = bm[1]
							local bq = math.huge
							for _, wp in _ip(bm) do
								local br = wp.pos or (wp.part and wp.part.Position)
								local d = (bn and br) and (br - bn.Position).Magnitude or 0
								if d < bq then
									bq = d
									bo = wp
								end
							end
							local br = bo.expiresAt and (aZ.formatDuration(_mx(0, bo.expiresAt - os.clock())) .. " left")
								or "Active"
							bl:SetText(_sf("Waypoint: %s (%dm | %s)", _ts(bo.name), _mf(bq), br))
						end
						local function bl()
							aL("Mod03_PlrRemoving")
							if ar then
								am.Mod03_PlrRemoving = ar.PlayerRemoving:Connect(function(bm)
									M3.StaffRoleCache[bm.UserId] = nil
									M3.AlertedStaff[bm.UserId] = nil
									M3.AlertedProximity[bm.UserId] = nil
									local bn = "Chat_" .. _ts(bm.UserId)
									if M3.ChatSpyConns[bn] then
										_pc(function()
											M3.ChatSpyConns[bn]:Disconnect()
										end)
										M3.ChatSpyConns[bn] = nil
									end
								end)
							end
						end
						aZ.scanStaffWatchdog = a5
						aZ.syncChatSpyState = a4
						aZ.clearChatSpyWindow = a0
						aZ.pulseIdleKeepAlive = a8
						aZ.setIdleKeepAliveEnabled = a9
						aZ.disableErrorConnections = ba
						aZ.installAntiKickExtended = bc
						aZ.setAutoRejoinDisconnect = bd
						aZ.saveRejoinSpotToDisk = bf
						aZ.loadRejoinSpotFromDisk = bh
						aZ._stepProximityWatchdog = a7
						aZ._stepIdleAndAfkTp = a_
						aZ._stepDeathWebhookWatcher = bi
						aZ._stepWaypointTimerLabel = bk
						bl()
						bj()
						aK("RestoreRejoinSpot", bh)
					end
					do
						local function a0()
							return "KatalystHub_" .. aI .. "/servers.json"
						end
						local function a1()
							table.clear(M3.RecentServers)
							table.clear(M3.RecentLabelMap)
							local a2 = a0()
							local a3 = ao("isfile")
							local a4 = ao("readfile")
							if type(a3) == "function" and type(a4) == "function" and ax then
								local a5, a6 = _pc(a3, a2)
								if a5 and a6 then
									local a7, a8 = _pc(a4, a2)
									if a7 and type(a8) == "string" then
										local a9, a_ = _pc(ax.JSONDecode, ax, a8)
										if a9 and type(a_) == "table" then
											for _, ba in _ip(a_) do
												if type(ba) == "table" and type(ba.id) == "string" and #ba.id > 4 then
													_tin(M3.RecentServers, ba)
												end
											end
										end
									end
								end
							end
							return M3.RecentServers
						end
						local function a2()
							local a3 = a0()
							a1()
							local a4 = _ts(game.JobId or "")
							if #a4 == 0 then
								return
							end
							local a5 = { { id = a4, placeId = game.PlaceId, at = os.time(), players = ar
									and #ar:GetPlayers()
								or 0 } }
							for _, a6 in _ip(M3.RecentServers) do
								if a6.id ~= a4 and #a5 < 12 then
									_tin(a5, a6)
								end
							end
							M3.RecentServers = a5
							local a6 = ao("writefile")
							local a7 = ao("makefolder")
							if type(a6) == "function" and ax then
								_pc(function()
									if type(a7) == "function" then
										_pc(a7, "KatalystHub_" .. aI)
									end
									a6(a3, ax:JSONEncode(a5))
								end)
							end
						end
						local function a3()
							a1()
							table.clear(M3.RecentLabelMap)
							local a4 = {}
							for a5, a6 in _ip(M3.RecentServers) do
								local a7 = (a6.id == _ts(game.JobId)) and " (current)" or ""
								local a8 = a6.id:sub(1, 8)
								local a9 = _sf("#%d  %s...  %d plrs%s", a5, a8, _tn(a6.players) or 0, a7)
								_tin(a4, a9)
								M3.RecentLabelMap[a9] = a6
							end
							if #a4 == 0 then
								_tin(a4, "None yet")
							end
							return a4
						end
						local function a4(a5)
							local a6 = (a5 == "Fullest" or a5 == "Desc") and "Desc" or "Asc"
							local a7 = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								a6
							)
							local ok, a8 = aZ.httpRequestSafe({ Url = a7, Method = "GET" })
							if not ok or not a8 or type(a8.Body) ~= "string" or not ax then
								return {}
							end
							local a9, a_ = _pc(ax.JSONDecode, ax, a8.Body)
							if not a9 or type(a_) ~= "table" or type(a_.data) ~= "table" then
								return {}
							end
							local ba = {}
							for _, bc in _ip(a_.data) do
								if
									type(bc) == "table"
									and bc.id ~= game.JobId
									and bc.playing
									and bc.maxPlayers
									and bc.playing < bc.maxPlayers
								then
									_tin(ba, bc)
								end
							end
							M3.PublicServers = ba
							return ba
						end
						local function a5(a6)
							local a7 = a4(a6 or aM("ServerBrowserOrder", "Smallest"))
							table.clear(M3.ServerLabelMap)
							local a8 = {}
							local a9 = _tn(aM("ServerMinPlayers", 0)) or 0
							local a_ = _tn(aM("ServerMaxPlayers", 100)) or 100
							for ba, bc in _ip(a7) do
								local p = _tn(bc.playing) or 0
								local m = _tn(bc.maxPlayers) or 100
								if p >= a9 and p <= a_ then
									local bd = bc.ping and (_ts(bc.ping) .. " ms") or ""
									local be = _sf("#%d  %d/%d players  %s", ba, p, m, bd)
									_tin(a8, be)
									M3.ServerLabelMap[be] = bc.id
								end
							end
							if #a8 == 0 then
								_tin(a8, "No other servers")
							end
							return a8
						end
						local function a6(a7)
							local a8 = _ts(a7 or aM("HopTo", al.HopMode or "Random"))
							local a9 = (a8 == "Smallest") and "Asc" or "Desc"
							local a_ = a4(a9)
							if #a_ == 0 then
								aO("Server Hop", "No other server found, rejoining", 3, "Warning")
								if aw and aH then
									_pc(aw.Teleport, aw, game.PlaceId, aH)
								end
								return _F
							end
							local ba = a_[1]
							if a8 == "Random" then
								ba = a_[math.random(1, #a_)]
							elseif a8 == "Lowest Ping" then
								local bc = math.huge
								for _, bd in _ip(a_) do
									local p = _tn(bd.ping) or math.huge
									if p < bc then
										bc = p
										ba = bd
									end
								end
							end
							if ba and ba.id and aw and aH then
								if aM("WebhookServerHop", _F) and aZ.sendEventWebhook then
									aZ.sendEventWebhook(
										"ServerHop",
										"KEN Server Hopping",
										_sf(
											"Mode: %s | Target players: %d/%d",
											a8,
											_tn(ba.playing) or 0,
											_tn(ba.maxPlayers) or 0
										),
										3447003
									)
								end
								aO(
									"Server Hop",
									_sf("Hopping to a server with %d players", _tn(ba.playing) or 0),
									3,
									"Success"
								)
								local ok = _pc(aw.TeleportToPlaceInstance, aw, game.PlaceId, ba.id, aH)
								if not ok then
									aO("Server Hop", "Couldn't join that server", 3, "Error")
								end
								return ok
							end
							return _F
						end
						local function a7(a8)
							local a9 = _ts(a8 or aM("ServerLink", al.ServerLink or "")):gsub("^%s*(.-)%s*$", "%1")
							local a_ = _tn(a9:match("placeId=(%d+)")) or game.PlaceId
							local ba = a9:match("gameInstanceId=([%x%-]+)")
								or a9:match("^%s*(%x+%-%x+%-%x+%-%x+%-%x+)%s*$")
							if not ba or #ba < 8 then
								aO("Join Server", "That isn't a server link", 3, "Warning")
								return _F
							end
							if aw and aH then
								aO("Join Server", "Joining " .. ba:sub(1, 8) .. "...", 2, "Info")
								local ok = _pc(aw.TeleportToPlaceInstance, aw, a_, ba, aH)
								if not ok then
									aO("Join Server", "Couldn't join that server", 3, "Error")
								end
								return ok
							end
							return _F
						end
						local function a8()
							aZ.saveRejoinSpotToDisk()
							aO("Rejoin", "Rejoining this server", 3, "Info")
							if aw and aH then
								local ok = _pc(aw.TeleportToPlaceInstance, aw, game.PlaceId, game.JobId, aH)
								if not ok then
									_pc(aw.Teleport, aw, game.PlaceId, aH)
								end
								return _T
							end
							return _F
						end
						local function a9()
							local a_ = ao("setclipboard")
							if type(a_) ~= "function" then
								aO("Server", "Couldn't copy it", 3, "Error")
								return _F
							end
							local ok = _pc(a_, _ts(game.JobId))
							aO("Server", ok and "Job ID copied" or "Couldn't copy it", 3, ok and "Success" or "Error")
							return ok
						end
						local function a_()
							local ba = ao("setclipboard")
							if type(ba) ~= "function" then
								aO("Server", "Couldn't copy it", 3, "Error")
								return _F
							end
							local bc = _sf(
								"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
								game.PlaceId,
								_ts(game.JobId)
							)
							local ok = _pc(ba, bc)
							aO(
								"Server",
								ok and "Server link copied" or "Couldn't copy it",
								3,
								ok and "Success" or "Error"
							)
							return ok
						end
						local function ba(bc, bd)
							al.HopTimer = bc and _T or _F
							if bd ~= nil then
								al.HopTimerMinutes = _mc(_tn(bd) or 30, 1, 180)
							end
							M3.HopTimer.Generation += 1
							if al.HopTimer then
								local be = M3.HopTimer.Generation
								M3.HopTimer.Active = _T
								M3.HopTimer.Deadline = os.clock() + (al.HopTimerMinutes * 60)
								_tks(function()
									while
										not S.Unloaded
										and M3.HopTimer.Active
										and M3.HopTimer.Generation == be
										and al.HopTimer
									do
										local bf = _mx(0, math.ceil(M3.HopTimer.Deadline - os.clock()))
										if M3.Labels.HopTimer and M3.Labels.HopTimer.SetText then
											local bh = _mf(bf / 60)
											local bi = bf % 60
											M3.Labels.HopTimer:SetText(_sf("Hopping in %d:%02d", bh, bi))
										end
										if bf <= 0 then
											if M3.Labels.HopTimer and M3.Labels.HopTimer.SetText then
												M3.Labels.HopTimer:SetText("Hopping")
											end
											aO("Hop Timer", "Time's up, hopping servers", 3, "Info")
											a6(aM("HopTo", al.HopMode))
											break
										end
										_tkw(1)
									end
								end)
							else
								M3.HopTimer.Active = _F
								if M3.Labels.HopTimer and M3.Labels.HopTimer.SetText then
									M3.Labels.HopTimer:SetText("Timer is off")
								end
							end
						end
						local function bc()
							if not M3.Labels.ServerInfo or not M3.Labels.ServerInfo.SetText then
								return
							end
							local bd = 0
							if aC then
								_pc(function()
									local be = aC:FindFirstChild("Network")
									local bf = be and be:FindFirstChild("ServerStatsItem")
									local dp = bf and bf:FindFirstChild("Data Ping")
									if dp and type(dp.GetValue) == "function" then
										bd = _mf(dp:GetValue())
									end
								end)
							end
							local be = ar and #ar:GetPlayers() or 0
							local bf = ar and ar.MaxPlayers or 0
							local bh = aZ.formatDuration(os.clock() - M3.StartTime)
							local bi = _ts(game.JobId or ""):sub(1, 8)
							M3.Labels.ServerInfo:SetText(
								_sf("%s | %d/%d plrs | %d ms | Age: %s | Job: %s", M3.GameTitle, be, bf, bd, bh, bi)
							)
						end
						_tks(function()
							if aF then
								local ok, bd = _pc(aF.GetProductInfo, aF, game.PlaceId)
								if ok and type(bd) == "table" and bd.Name then
									M3.GameTitle = _ts(bd.Name)
								end
							end
						end)
						aZ.fetchPublicServers = a4
						aZ.getPublicServerDropdownValues = a5
						aZ.getRecentServerDropdownValues = a3
						aZ.hopServer = a6
						aZ.joinByLinkOrJobId = a7
						aZ.rejoinSameSpot = a8
						aZ.copyJobId = a9
						aZ.copyServerLink = a_
						aZ.setHopTimerEnabled = ba
						aZ._stepServerStatusLabel = bc
						aK("RecordServer", a2)
					end
					do
						local function a0(a1, a2, a3)
							if not a1 or type(a1.AddToggle) ~= "function" or not aN(a2) then
								return nil
							end
							return a1:AddToggle(a2, a3)
						end
						local function a1(a2, a3, a4)
							if not a2 or type(a2.AddSlider) ~= "function" or not aN(a3) then
								return nil
							end
							return a2:AddSlider(a3, a4)
						end
						local function a2(a3, a4, a5)
							if not a3 or type(a3.AddDropdown) ~= "function" or not aN(a4) then
								return nil
							end
							return a3:AddDropdown(a4, a5)
						end
						local function a3(a4, a5, a6)
							if not a4 or type(a4.AddInput) ~= "function" or not aN(a5) then
								return nil
							end
							return a4:AddInput(a5, a6)
						end
						local function a4(a5, a6, a7)
							if not a5 or type(a5.AddColorPicker) ~= "function" or not aN(a6) then
								return nil
							end
							return a5:AddColorPicker(a6, a7)
						end
						local a5 = ak.VisualTab
						local a6 = ak.ServerTab
						if a5 and type(a5.AddGroupbox) == "function" then
							local a7 = a5:AddGroupbox("Advanced Player ESP", "scan-eye")
							a0(a7, "AdvancedPlayerESP", {
								Text = "Advanced Player ESP (2D / Corner)",
								Description = "Draws 2D/Corner boxes, health bars, weapon & KEN stat tags",
								Default = _F,
								Callback = function(v)
									al.AdvancedPlayerESP = v
								end,
							})
							a0(a7, "ESPBoxes", {
								Text = "Boxes & Glow",
								Default = _T,
								Callback = function(v)
									al.ESPBoxes = v
								end,
							})
							a0(a7, "ESPGlow", {
								Text = "Box Glow",
								Description = "Add a glow around the boxes",
								Default = _T,
								Callback = function(v)
									al.ESPGlow = v
								end,
							})
							a0(a7, "ESPChams", {
								Text = "Player Chams",
								Default = _F,
								Callback = function(v)
									al.ESPChams = v
								end,
							})
							a0(a7, "ESPTracers", {
								Text = "Player Tracers",
								Default = _F,
								Callback = function(v)
									al.ESPTracers = v
								end,
							})
							a0(a7, "ESPShowName", {
								Text = "Show Names",
								Default = _T,
								Callback = function(v)
									al.ESPShowName = v
								end,
							})
							a0(a7, "ESPShowDist", {
								Text = "Show Distance",
								Default = _T,
								Callback = function(v)
									al.ESPShowDist = v
								end,
							})
							a0(a7, "ESPShowHP", {
								Text = "Show Health Bar",
								Default = _T,
								Callback = function(v)
									al.ESPShowHP = v
								end,
							})
							a0(a7, "ESPShowWeapon", {
								Text = "Show Equipped Tool",
								Default = _T,
								Callback = function(v)
									al.ESPShowWeapon = v
								end,
							})
							a0(a7, "ESPShowStats", {
								Text = "Show Player Stats",
								Default = _T,
								Callback = function(v)
									al.ESPShowStats = v
								end,
							})
							a0(a7, "StreamProofESP", {
								Text = "Stream-Proof ESP (Drawing Only)",
								Description = "Hides Roblox BillboardGui/Highlight overlays and uses Drawing API",
								Default = _F,
								Callback = function(v)
									al.StreamProofESP = v
								end,
							})
							a0(a7, "ShowLocalESP", {
								Text = "Include Local Player",
								Default = _F,
								Callback = function(v)
									al.ShowLocalESP = v
								end,
							})
							a0(a7, "ESPNearestOnly", {
								Text = "Nearest Player Only",
								Default = _F,
								Callback = function(v)
									al.ESPNearestOnly = v
								end,
							})
							a0(a7, "ESPTargetOnly", {
								Text = "Target Player Only",
								Default = _F,
								Callback = function(v)
									al.ESPTargetOnly = v
								end,
							})
							a2(a7, "ESPTargetPlayer", {
								Text = "Target / Spectate Player",
								Values = aZ.getPlayerDropdownValues(),
								Default = "-- None --",
								Callback = function(v)
									al.ESPTargetPlayer = _ts(v or "-- None --")
									al.SelectedPlayer = al.ESPTargetPlayer
								end,
							})
							a7:AddButton({
								Text = "Refresh Player List",
								Callback = function()
									local a8 = aZ.getPlayerDropdownValues()
									if
										ai
										and ai.Options
										and ai.Options.ESPTargetPlayer
										and ai.Options.ESPTargetPlayer.SetValues
									then
										ai.Options.ESPTargetPlayer:SetValues(a8)
									end
									aO("Players", _sf("%d player(s) listed", _mx(0, #a8 - 1)), 2, "Info")
								end,
							})
							a7:AddButton({
								Text = "Teleport to Selected Player",
								Callback = function()
									aZ.teleportToPlayerByName(aM("ESPTargetPlayer", al.SelectedPlayer))
								end,
							})
							a7:AddButton({
								Text = "Spectate Selected Player",
								Callback = function()
									aZ.setSpectatePlayer(_T, aM("ESPTargetPlayer", al.SelectedPlayer))
								end,
							})
							a7:AddButton({
								Text = "Stop Spectating",
								Callback = function()
									aZ.setSpectatePlayer(_F)
								end,
							})
							a3(a7, "ESPWhitelist", {
								Text = "ESP Whitelist (comma separated)",
								Default = "",
								Placeholder = "Name1, Name2",
								Callback = function(v)
									al.ESPWhitelist = _ts(v or "")
								end,
							})
							a1(a7, "ESPDist", {
								Text = "Max Player ESP Distance",
								Default = 7500,
								Min = 250,
								Max = 15000,
								Decimals = 0,
								Callback = function(v)
									al.ESPDist = _tn(v) or 7500
								end,
							})
							a2(a7, "BoxType", {
								Text = "Box Type",
								Values = { "2D", "Corner" },
								Default = "2D",
								Callback = function(v)
									al.BoxType = _ts(v or "2D")
								end,
							})
							a2(a7, "EspFont", {
								Text = "ESP Font",
								Values = {
									"JetBrains Mono",
									"Code",
									"RobotoMono",
									"GothamBold",
									"Gotham",
									"Ubuntu",
									"Arial",
									"SourceSansBold",
									"Minecraftia",
									"Audiowide",
								},
								Default = "JetBrains Mono",
								Callback = function(v)
									aZ.setOverlayFont(v)
								end,
							})
							a1(a7, "EspTextSize", {
								Text = "ESP Text Size",
								Default = 13,
								Min = 10,
								Max = 22,
								Decimals = 0,
								Callback = function(v)
									al.EspTextSize = _tn(v) or 13
								end,
							})
							a4(a7, "BoxTopColor", {
								Text = "Box Top Color",
								Default = al.BoxTopColor,
								Callback = function(c)
									al.BoxTopColor = c
								end,
							})
							a4(a7, "BoxBotColor", {
								Text = "Box Bottom Color",
								Default = al.BoxBotColor,
								Callback = function(c)
									al.BoxBotColor = c
								end,
							})
							a4(a7, "ChamsColor", {
								Text = "Chams Fill Color",
								Default = al.ChamsColor,
								Callback = function(c)
									al.ChamsColor = c
								end,
							})
							a1(a7, "ChamsFillT", {
								Text = "Chams Fill Transparency",
								Default = 0.5,
								Min = 0,
								Max = 1,
								Decimals = 2,
								Callback = function(v)
									al.ChamsFillT = _tn(v) or 0.5
								end,
							})
							a1(a7, "GlowT1", {
								Text = "Glow Top Transparency",
								Default = 0.75,
								Min = 0,
								Max = 1,
								Decimals = 2,
								Callback = function(v)
									al.GlowT1 = _tn(v) or 0.75
								end,
							})
							a1(a7, "GlowT2", {
								Text = "Glow Bottom Transparency",
								Default = 0.75,
								Min = 0,
								Max = 1,
								Decimals = 2,
								Callback = function(v)
									al.GlowT2 = _tn(v) or 0.75
								end,
							})
							local a8 = a5:AddGroupbox("World & KEN ESP", "compass")
							a0(a8, "EntitiesESPExt", {
								Text = "Entities ESP (HP & Distance)",
								Description = "Tracks workspace.Entities with health, distance & Stream-Proof support",
								Default = _F,
								Callback = function(v)
									al.EntitiesESPExt = v
									if not v then
										aZ.clearCategoryESP("Entities")
									end
								end,
							})
							a4(a8, "EntitiesESPColor", {
								Text = "Entities ESP Color",
								Default = al.EntitiesESPColor,
								Callback = function(c)
									al.EntitiesESPColor = c
								end,
							})
							a0(a8, "NpcTrainerESP", {
								Text = "NPCs & Trainers ESP",
								Description = "Highlights NPCs and Trainers with distance labels",
								Default = _F,
								Callback = function(v)
									al.NpcTrainerESP = v
									if not v then
										aZ.clearCategoryESP("NpcsTrainers")
									end
								end,
							})
							a4(a8, "NpcTrainerESPColor", {
								Text = "NPC / Trainer ESP Color",
								Default = al.NpcTrainerESPColor,
								Callback = function(c)
									al.NpcTrainerESPColor = c
								end,
							})
							a0(a8, "BuyButtonsESP", {
								Text = "BuyButtons Shop ESP",
								Description = "Highlights workspace.BuyButtons across the map",
								Default = _F,
								Callback = function(v)
									al.BuyButtonsESP = v
									if not v then
										aZ.clearCategoryESP("BuyButtons")
									end
								end,
							})
							a4(a8, "BuyButtonsESPColor", {
								Text = "BuyButtons ESP Color",
								Default = al.BuyButtonsESPColor,
								Callback = function(c)
									al.BuyButtonsESPColor = c
								end,
							})
							a0(a8, "WaypointESP", {
								Text = "Roadwork Waypoint ESP",
								Description = "Displays active RoadworkWaypointPush markers and remaining timers",
								Default = _F,
								Callback = function(v)
									al.WaypointESP = v
									if not v then
										aZ.clearCategoryESP("Waypoints")
									end
								end,
							})
							a4(a8, "WaypointESPColor", {
								Text = "Waypoint ESP Color",
								Default = al.WaypointESPColor,
								Callback = function(c)
									al.WaypointESPColor = c
								end,
							})
							a1(a8, "WorldEspDist", {
								Text = "Max World ESP Distance",
								Default = 4500,
								Min = 250,
								Max = 15000,
								Decimals = 0,
								Callback = function(v)
									al.WorldEspDist = _tn(v) or 4500
								end,
							})
							a8:AddButton({
								Text = "TP Nearest Entity",
								Callback = function()
									aZ.teleportNearestEntity()
								end,
							})
							a8:AddButton({
								Text = "TP Nearest Trainer / NPC",
								Callback = function()
									aZ.teleportNearestNpcOrTrainer()
								end,
							})
							a8:AddButton({
								Text = "Clear All ESP Overlays",
								Callback = function()
									aZ.clearAllEspOverlays()
									aO("ESP", "Cleared all ESP overlays", 2, "Info")
								end,
							})
							local a9 = a5:AddGroupbox("Lighting & Camera", "sun")
							a0(a9, "FullBright", {
								Text = "Fullbright",
								Default = _F,
								Callback = function(v)
									aZ.applyFullBright(v)
								end,
							})
							a0(a9, "CustomAmbient", {
								Text = "Custom Ambient",
								Default = _F,
								Callback = function(v)
									aZ.applyCustomAmbient(v, al.AmbientColor)
								end,
							})
							a4(a9, "AmbientColor", {
								Text = "Ambient Color",
								Default = al.AmbientColor,
								Callback = function(c)
									aZ.applyCustomAmbient(al.CustomAmbient, c)
								end,
							})
							a0(a9, "NoFog", {
								Text = "No Fog",
								Default = _F,
								Callback = function(v)
									aZ.applyNoFog(v)
								end,
							})
							a0(a9, "ForceTime", {
								Text = "Force ClockTime",
								Default = _F,
								Callback = function(v)
									aZ.setForceTimeEnabled(v, al.ForceHour)
								end,
							})
							a1(a9, "ForceHour", {
								Text = "Clock Hour",
								Default = 14,
								Min = 0,
								Max = 24,
								Decimals = 1,
								Callback = function(v)
									aZ.setForceTimeEnabled(al.ForceTime, v)
								end,
							})
							a0(a9, "FOVChanger", {
								Text = "FOV Changer",
								Default = _F,
								Callback = function(v)
									aZ.setFOVEnabled(v, al.FOVValue)
								end,
							})
							a1(a9, "FOVValue", {
								Text = "Camera FOV",
								Default = 75,
								Min = 30,
								Max = 120,
								Decimals = 0,
								Callback = function(v)
									aZ.setFOVEnabled(al.FOVChanger, v)
								end,
							})
							a0(a9, "InfZoom", {
								Text = "Infinite Camera Zoom",
								Default = _F,
								Callback = function(v)
									aZ.setInfZoomEnabled(v)
								end,
							})
							a0(a9, "Freecam", {
								Text = "Freecam (Hold RMB to Look)",
								Default = _F,
								Callback = function(v)
									aZ.setFreecamEnabled(v)
								end,
							})
							a1(a9, "FreecamSpeed", {
								Text = "Freecam Speed",
								Default = 80,
								Min = 15,
								Max = 300,
								Decimals = 0,
								Callback = function(v)
									al.FreecamSpeed = _tn(v) or 80
								end,
							})
							local a_ = a5:AddGroupbox("Performance & Character Extras", "cpu")
							M3.Labels.PerfInfo = a_:AddLabel("60 fps  |  Memory: -- MB  |  Uptime: 0s")
							a0(a_, "GraphicsOptimizer", {
								Text = "Graphics Optimizer (FPS Boost)",
								Description = "Disables shadows, post effects, water waves and particles",
								Default = _F,
								Callback = function(v)
									aZ.applyGraphicsOptimizer(v)
								end,
							})
							a0(a_, "HidePlayers", {
								Text = "Hide Other Players",
								Default = _F,
								Callback = function(v)
									aZ.setHidePlayersEnabled(v)
								end,
							})
							a0(a_, "Disable3DRendering", {
								Text = "Disable 3D Rendering (AFK)",
								Description = "Stops drawing the game world to reduce GPU load",
								Default = _F,
								Callback = function(v)
									aZ.setDisable3DRendering(v)
								end,
							})
							a0(a_, "HideScreenAFK", {
								Text = "Hide Screen (AFK)",
								Description = "Covers your screen with the AFK banner while away",
								Default = _F,
								Callback = function(v)
									aZ.setHideScreenAFK(v)
								end,
							})
							a0(a_, "FPSCapEnabled", {
								Text = "Custom FPS Cap",
								Default = _F,
								Callback = function(v)
									aZ.applyFPSCap(v, al.FPSCap)
								end,
							})
							a1(a_, "FPSCap", {
								Text = "FPS Cap",
								Default = 60,
								Min = 15,
								Max = 240,
								Decimals = 0,
								Callback = function(v)
									aZ.applyFPSCap(al.FPSCapEnabled, v)
								end,
							})
							a0(a_, "NoAnimations", {
								Text = "Disable Animations",
								Default = _F,
								Callback = function(v)
									aZ.setNoAnimEnabled(v)
								end,
							})
							a0(a_, "FreezeChar", {
								Text = "Freeze Character",
								Default = _F,
								Callback = function(v)
									al.FreezeChar = v
								end,
							})
							a0(a_, "SitChar", {
								Text = "Force Sit",
								Default = _F,
								Callback = function(v)
									al.SitChar = v
								end,
							})
							a0(a_, "SpinChar", {
								Text = "Spin Character",
								Default = _F,
								Callback = function(v)
									al.SpinChar = v
								end,
							})
							a1(a_, "SpinSpeed", {
								Text = "Spin Speed",
								Default = 24,
								Min = 2,
								Max = 80,
								Decimals = 0,
								Callback = function(v)
									al.SpinSpeed = _tn(v) or 24
								end,
							})
							a0(a_, "BigHead", {
								Text = "Big Head",
								Default = _F,
								Callback = function(v)
									aZ.applyBigHead(v)
								end,
							})
							a1(a_, "CharScale", {
								Text = "Avatar Scale",
								Default = 1.0,
								Min = 0.3,
								Max = 3.0,
								Decimals = 2,
								Callback = function(v)
									aZ.applyCharScale(v)
								end,
							})
							a0(a_, "SimRadiusUnlock", {
								Text = "Max Simulation Radius",
								Default = _F,
								Callback = function(v)
									aZ.applySimRadiusUnlock(v)
								end,
							})
							a_:AddButton({
								Text = "Self Fling",
								Callback = function()
									aZ.triggerSelfFling()
								end,
							})
						end
						if a6 and type(a6.AddGroupbox) == "function" then
							local a7 = a6:AddGroupbox("Watchdogs & Protection", "shield-alert")
							M3.Labels.WaypointTimer = a7:AddLabel("Waypoint Timer: No active waypoint")
							a0(a7, "StaffAlert", {
								Text = "Staff Join Alert",
								Description = "Scans server for admins, moderators & developers",
								Default = _F,
								Callback = function(v)
									al.StaffAlert = v
									if v then
										aZ.scanStaffWatchdog(_T)
									end
								end,
							})
							a0(a7, "StaffAutoHop", {
								Text = "Auto-Hop on Staff",
								Description = "Automatically hops servers when staff join",
								Default = _F,
								Callback = function(v)
									al.StaffAutoHop = v
								end,
							})
							a0(a7, "StaffAutoLeave", {
								Text = "Auto-Leave on Staff",
								Description = "Disconnects immediately if staff are detected",
								Default = _F,
								Callback = function(v)
									al.StaffAutoLeave = v
								end,
							})
							a7:AddButton({
								Text = "Scan Staff Now",
								Callback = function()
									local n = aZ.scanStaffWatchdog(_T)
									if n > 0 then
										aO("Staff Alert", _sf("Detected %d staff member(s)", n), 4, "Warning")
									end
								end,
							})
							a0(a7, "ProximityAlert", {
								Text = "Player Proximity Alert",
								Description = "Notifies when players come within range",
								Default = _F,
								Callback = function(v)
									al.ProximityAlert = v
								end,
							})
							a0(a7, "CombatProximityAlert", {
								Text = "Combat Proximity Alert",
								Description = "Only alerts when a nearby player is attacking",
								Default = _F,
								Callback = function(v)
									al.CombatProximityAlert = v
								end,
							})
							a1(a7, "ProximityDist", {
								Text = "Proximity Range (studs)",
								Default = 45,
								Min = 10,
								Max = 250,
								Decimals = 0,
								Callback = function(v)
									al.ProximityDist = _tn(v) or 45
								end,
							})
							a0(a7, "KenChatSpy", {
								Text = "Chat Spy Window",
								Description = "Captures player chat & TextChatService messages into a floating log",
								Default = _F,
								Callback = function(v)
									al.KenChatSpy = v
									aZ.syncChatSpyState()
								end,
							})
							a0(a7, "IdleKeepAlive", {
								Text = "Idle Keep-Alive",
								Description = "Prevents 20-minute AFK disconnects using periodic pulses",
								Default = _F,
								Callback = function(v)
									aZ.setIdleKeepAliveEnabled(v)
								end,
							})
							a1(a7, "IdleInterval", {
								Text = "Keep-Alive Interval (s)",
								Default = 240,
								Min = 30,
								Max = 900,
								Decimals = 0,
								Callback = function(v)
									al.IdleInterval = _tn(v) or 240
								end,
							})
							a0(a7, "AntiKick", {
								Text = "Anti Kick (Client Hook)",
								Description = "Blocks client-side LocalPlayer:Kick calls",
								Default = _F,
								Callback = function(v)
									aZ.installAntiKickExtended(v)
								end,
							})
							a0(a7, "AutoRejoinDisconnect", {
								Text = "Auto Rejoin On Disconnect",
								Default = _F,
								Callback = function(v)
									aZ.setAutoRejoinDisconnect(v)
								end,
							})
							a7:AddButton({
								Text = "Suppress Error Log Hooks",
								Callback = function()
									aZ.disableErrorConnections()
									aO("Protection", "Disabled ScriptContext.Error log listeners", 3, "Info")
								end,
							})
							local a8 = a6:AddGroupbox("Server Browser & Hop Timer", "list")
							M3.Labels.ServerInfo = a8:AddLabel("KEN | Players: -- | Ping: -- ms")
							a2(a8, "ServerBrowserOrder", {
								Text = "Browser Order",
								Values = { "Smallest", "Fullest" },
								Default = "Smallest",
								Callback = function(v)
									al.ServerBrowserOrder = _ts(v or "Smallest")
								end,
							})
							a1(a8, "ServerMinPlayers", {
								Text = "Min Players",
								Default = 0,
								Min = 0,
								Max = 50,
								Decimals = 0,
								Callback = function(v)
									al.ServerMinPlayers = _tn(v) or 0
								end,
							})
							a1(a8, "ServerMaxPlayers", {
								Text = "Max Players",
								Default = 100,
								Min = 1,
								Max = 100,
								Decimals = 0,
								Callback = function(v)
									al.ServerMaxPlayers = _tn(v) or 100
								end,
							})
							a2(a8, "ServerPick", {
								Text = "Servers",
								Description = "Other servers of this game",
								Values = { "Press Refresh" },
								Default = "Press Refresh",
								Callback = function(v)
									M3.SelectedServerLabel = v
								end,
							})
							a8:AddButton({
								Text = "Refresh Servers",
								Description = "Lists the servers with room",
								Callback = function()
									_tks(function()
										local a9 = aZ.getPublicServerDropdownValues(al.ServerBrowserOrder)
										if
											ai
											and ai.Options
											and ai.Options.ServerPick
											and ai.Options.ServerPick.SetValues
										then
											ai.Options.ServerPick:SetValues(a9)
										end
										aO("Server Browser", _sf("%d server(s) found", #M3.PublicServers), 3, "Info")
									end)
								end,
							})
							a8:AddButton({
								Text = "Join Selected Server",
								Description = "Joins the one you picked",
								Callback = function()
									local a9 = M3.ServerLabelMap[M3.SelectedServerLabel]
									if not a9 then
										aO("Server Browser", "Pick a server first", 2, "Warning")
										return
									end
									if aw and aH then
										local ok = _pc(aw.TeleportToPlaceInstance, aw, game.PlaceId, a9, aH)
										if not ok then
											aO("Server Browser", "That server's gone", 3, "Error")
										end
									end
								end,
							})
							a2(a8, "RecentServersList", {
								Text = "Recent Servers",
								Description = "Servers of this game you were in",
								Values = aZ.getRecentServerDropdownValues(),
								Default = "",
								Callback = function(v)
									M3.SelectedRecentLabel = v
								end,
							})
							a8:AddButton({
								Text = "Join Recent Server",
								Description = "Hops back to the one you picked",
								Callback = function()
									local a9 = M3.RecentLabelMap[M3.SelectedRecentLabel]
									if not a9 or not a9.id then
										aO("Recent Servers", "Pick a server first", 2, "Warning")
										return
									end
									if aw and aH then
										local ok = _pc(
											aw.TeleportToPlaceInstance,
											aw,
											_tn(a9.placeId) or game.PlaceId,
											a9.id,
											aH
										)
										if not ok then
											aO("Recent Servers", "That server's gone", 3, "Error")
										end
									end
								end,
							})
							a3(a8, "ServerLink", {
								Text = "Server Link / Job ID",
								Default = "",
								Placeholder = "JobId or https://www.roblox.com/games/start?...",
								Callback = function(v)
									al.ServerLink = _ts(v or "")
								end,
							})
							a8:AddButton({
								Text = "Join Link / Job ID",
								Callback = function()
									aZ.joinByLinkOrJobId(aM("ServerLink", al.ServerLink))
								end,
							})
							a8:AddButton({
								Text = "Copy Server Link",
								Description = "A link straight into this server",
								Callback = function()
									aZ.copyServerLink()
								end,
							})
							a8:AddButton({
								Text = "Copy Job ID",
								Callback = function()
									aZ.copyJobId()
								end,
							})
							a8:AddButton({
								Text = "Rejoin Same Spot",
								Description = "Rejoins this server and puts you back where you stood",
								Callback = function()
									aZ.rejoinSameSpot()
								end,
							})
							a8:AddDivider()
							a0(a8, "HopTimer", {
								Text = "Server Hop Timer",
								Description = "Hops servers when the time's up",
								Default = _F,
								Callback = function(v)
									aZ.setHopTimerEnabled(v, al.HopTimerMinutes)
								end,
							})
							a1(a8, "HopTimerMinutes", {
								Text = "Hop Timer (min)",
								Description = "How long before it hops",
								Default = 30,
								Min = 1,
								Max = 180,
								Decimals = 0,
								Callback = function(v)
									al.HopTimerMinutes = _tn(v) or 30
									if al.HopTimer then
										aZ.setHopTimerEnabled(_T, al.HopTimerMinutes)
									end
								end,
							})
							M3.Labels.HopTimer = a8:AddLabel("Timer is off")
							local a9 = a6:AddGroupbox("Discord Webhooks", "bell")
							a3(a9, "WebhookURL", {
								Text = "Webhook URL",
								Default = "",
								Placeholder = "https://discord.com/api/webhooks/...",
								Callback = function(v)
									al.WebhookURL = _ts(v or "")
								end,
							})
							a0(a9, "WebhookStaffAlert", {
								Text = "Webhook on Staff Join",
								Default = _F,
								Callback = function(v)
									al.WebhookStaffAlert = v
								end,
							})
							a0(a9, "WebhookProximity", {
								Text = "Webhook on Proximity Alert",
								Default = _F,
								Callback = function(v)
									al.WebhookProximity = v
								end,
							})
							a0(a9, "WebhookServerHop", {
								Text = "Webhook on Server Hop",
								Default = _F,
								Callback = function(v)
									al.WebhookServerHop = v
								end,
							})
							a0(a9, "WebhookDeath", {
								Text = "Webhook on Death",
								Default = _F,
								Callback = function(v)
									al.WebhookDeath = v
								end,
							})
							a9:AddButton({
								Text = "Test Webhook",
								Callback = function()
									if not aZ.getValidWebhookURL() then
										aO("Webhook", "Set a valid Webhook URL first", 3, "Warning")
										return
									end
									aZ.sendEventWebhook("Test", "Katalyst — KEN", "Webhook test succeeded!", 5763719)
									aO("Webhook", "Test payload queued", 3, "Success")
								end,
							})
						end
						if
							ai
							and ai.Options
							and ai.Options.ESPColor
							and type(ai.Options.ESPColor.OnChanged) == "function"
						then
							_pc(function()
								ai.Options.ESPColor:OnChanged(function(c)
									aZ.setPlayerESPColor(c)
								end)
							end)
						end
						aX("Mod03_Render", function(dt)
							aZ._renderOverlayPlayerESP()
							aZ._renderWorldDrawingLabels()
							aZ._stepCameraRender(dt)
						end)
						aW("Mod03_Step", function(dt)
							local a7 = _tn(dt) or 0.016
							aZ._stepLightingGuards()
							aZ._stepCharacterMods(a7)
							aZ._stepDeathWebhookWatcher()
							M3.StepAcc.WorldEsp += a7
							if M3.StepAcc.WorldEsp >= 0.45 then
								M3.StepAcc.WorldEsp = 0
								aZ._stepWorldESP()
								aZ._stepHidePlayers()
								aZ.syncChatSpyState()
							end
							M3.StepAcc.Staff += a7
							if M3.StepAcc.Staff >= 5.0 then
								M3.StepAcc.Staff = 0
								if aM("StaffAlert", al.StaffAlert) then
									aZ.scanStaffWatchdog(_F)
								end
							end
							M3.StepAcc.Proximity += a7
							if M3.StepAcc.Proximity >= 0.5 then
								M3.StepAcc.Proximity = 0
								aZ._stepProximityWatchdog()
							end
							M3.StepAcc.Perf += a7
							if M3.StepAcc.Perf >= 1.0 then
								M3.StepAcc.Perf = 0
								aZ._stepPerfLabel()
								aZ._stepWaypointTimerLabel()
							end
							M3.StepAcc.Status += a7
							if M3.StepAcc.Status >= 2.0 then
								M3.StepAcc.Status = 0
								aZ._stepServerStatusLabel()
							end
							M3.StepAcc.Idle += a7
							if M3.StepAcc.Idle >= 5.0 then
								M3.StepAcc.Idle = 0
								aZ._stepIdleAndAfkTp()
							end
						end)
						aY(function()
							aZ.setHopTimerEnabled(_F)
							aZ.setSpectatePlayer(_F)
							aZ.setFreecamEnabled(_F)
							aZ.setHidePlayersEnabled(_F)
							aZ.setDisable3DRendering(_F)
							aZ.setHideScreenAFK(_F)
							aZ.applyFPSCap(_F)
							aZ.applyGraphicsOptimizer(_F)
							aZ.applyNoFog(_F)
							aZ.applyCustomAmbient(_F)
							aZ.applyFullBright(_F)
							aZ.setForceTimeEnabled(_F)
							aZ.setFOVEnabled(_F)
							aZ.setInfZoomEnabled(_F)
							aZ.setNoAnimEnabled(_F)
							aZ.applyBigHead(_F)
							aZ.applyCharScale(1.0)
							al.FreezeChar = _F
							al.SitChar = _F
							al.SpinChar = _F
							al.AntiKick = _F
							local a7 = aS(aH)
							if a7 and a7.Anchored then
								a7.Anchored = _F
							end
							aZ.setIdleKeepAliveEnabled(_F)
							aZ.setAutoRejoinDisconnect(_F)
							aZ.clearChatSpyWindow()
							aZ.clearAllEspOverlays()
							for _, a8 in _ip(M3.RoadworkWaypointConns) do
								if a8 and type(a8.Disconnect) == "function" then
									_pc(a8.Disconnect, a8)
								end
							end
							table.clear(M3.RoadworkWaypointConns)
							aL("Mod03_IdleKeepAlive")
							aL("Mod03_AutoRejoin")
							aL("Mod03_DeathWatch")
							aL("Mod03_PlrRemoving")
						end)
					end
				end
			end)()
			if type(ag) == "function" then
				ag(af)
			end
		end
		do
			local ag = (function()
				return function(ah)
					local ai = ah.Library
					local aj = ah.Window
					local S = ah.S
					local ak = ah.safeCall
					local al = ah.CLEAN_SLUG
					local am = ah.RunService
						or (ah.Services and ah.Services.RunService)
						or _pc(function()
							return game:GetService("RunService")
						end) and game:GetService("RunService")
					local an = {}
					if am then
						_tin(
							an,
							am.Heartbeat:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, ao in _ip(S.StepHooks or {}) do
									if type(ao) == "function" then
										ak("StepHook_" .. _ts(i), ao, dt)
									elseif type(ao) == "table" and type(ao.fn) == "function" then
										ak(ao.name or ("StepHook_" .. _ts(i)), ao.fn, dt)
									end
								end
							end)
						)
						_tin(
							an,
							am.RenderStepped:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, ao in _ip(S.RenderHooks or {}) do
									if type(ao) == "function" then
										ak("RenderHook_" .. _ts(i), ao, dt)
									elseif type(ao) == "table" and type(ao.fn) == "function" then
										ak(ao.name or ("RenderHook_" .. _ts(i)), ao.fn, dt)
									end
								end
							end)
						)
					end
					ai:OnUnload(function()
						S.Unloaded = _T
						for _, c in _ip(an) do
							if c and c.Disconnect then
								_pc(function()
									c:Disconnect()
								end)
							end
						end
						table.clear(an)
						for _, fn in _ip(S.UnloadHooks or {}) do
							if type(fn) == "function" then
								_pc(fn)
							end
						end
					end)
					ai:CreateSettingsTab(aj)
					ai:TryAutoload("KatalystHub_" .. al)
				end
			end)()
			if type(ag) == "function" then
				ag(af)
			end
		end
	end
end
