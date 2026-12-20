return function()
	return function(CTX)
		local e = game:GetService("Players")
		local j = game:GetService("RunService")
		local l = game:GetService("UserInputService")
		local o = game:GetService("Lighting")
		local q = game:GetService("TeleportService")
		local u = game:GetService("HttpService")
		local A = game:GetService("VirtualUser")
		local B = game:GetService("VirtualInputManager")
		local C = game:GetService("CoreGui")
		local D = e.LocalPlayer
		local E = CTX.ZeroUI()
		local F = "Sequence_Basketball_BETA"
		local G = {
			AutoRelease = _F,
			ReleaseThreshold = 98,
			MeterTimingBlock = _F,
			InfStamina = _F,
			AnimSpeed = _F,
			AnimSpeedValue = 1.5,
			NoAnims = _F,
			RakNetDesync = _F,
			QDSpeed = _F,
			SpeedhackSpeed = 24,
			JumpPowerToggle = _F,
			JumpHeight = 55,
			InfiniteJump = _F,
			InfJumpHeight = 50,
			Fly = _F,
			FlySpeed = 65,
			Noclip = _F,
			AttachTarget = "",
			AttachPlayer = _F,
			AttachHeight = 4,
			ClickTP = _F,
			CoordInput = "",
			PlayerESPEnabled = _F,
			PlayerESPColor = _cr(0, 210, 255),
			ESPBoxes = _T,
			ESPShowName = _T,
			ESPShowHP = _T,
			ESPShowDist = _T,
			ESPChams = _T,
			ChamsFillT = 0.5,
			ShowLocalESP = _F,
			ESPNearestOnly = _F,
			ESPTargetOnly = _F,
			ESPTargetPlayer = "",
			ESPWhitelist = "",
			FreeCam = _F,
			FreeCamSpeed = 60,
			Force3rdPerson = _F,
			CameraFOVToggle = _F,
			CameraFOV = 70,
			WorldAmbient = _F,
			AmbientColor = _cr(160, 160, 160),
			NoFog = _F,
			DotCursor = _F,
			DotHollow = _F,
			CursorRingSize = 8,
			FPSCapEnabled = _F,
			AntiLagFPSCap = 60,
			AntiKick = _F,
			AntiAFK = _F,
			NearbyAlert = _F,
			NearbyDist = 50,
			Fling = _F,
			HopTo = "Random",
			ServerLink = "",
			HopTimer = _F,
			HopTimerMins = 30,
		}
		local H = {}
		local I = {}
		local J = {}
		local K = {}
		local L = {}
		local M = {}
		local N = {}
		local O = {
			WalkSpeed = nil,
			JumpPower = nil,
			JumpHeight = nil,
			UseJumpPower = nil,
			CameraFOV = nil,
			CameraMode = nil,
			CameraMinZoom = nil,
			CameraType = nil,
			CameraSubject = nil,
			Ambient = nil,
			OutdoorAmbient = nil,
			FogStart = nil,
			FogEnd = nil,
			MouseIconEnabled = nil,
			FreeCamCFrame = nil,
			FlyBV = nil,
			FlyBG = nil,
			CursorGui = nil,
			OldNamecall = nil,
			ReleaseHookActive = _F,
			AntiKickActive = _F,
			LastAutoReleaseAt = 0,
			RakNetHooked = _F,
			RakNetSendFn = nil,
		}
		local function P(Q, fn, ...)
			local ok, R = _pc(fn, ...)
			if not ok and not J[Q] then
				J[Q] = _T
				warn("[KatalystHub:" .. F .. "] " .. _ts(Q) .. ": " .. _ts(R))
			end
			return ok, R
		end
		local function Q(R)
			local T = H[R]
			if T then
				if _tf(T) == "RBXScriptConnection" or (type(T) == "table" and type(T.Disconnect) == "function") then
					_pc(function()
						T:Disconnect()
					end)
				end
				H[R] = nil
			end
		end
		local function R(T)
			if I[T] then
				_pc(function()
					j:UnbindFromRenderStep(T)
				end)
				I[T] = nil
			end
		end
		local function T()
			return D and D.Character or nil
		end
		local function U()
			local V = T()
			return V and V:FindFirstChildOfClass("Humanoid") or nil
		end
		local function V()
			local W = T()
			return W and (W:FindFirstChild("HumanoidRootPart") or W.PrimaryPart) or nil
		end
		local function W()
			local X = {}
			for _, Y in _ip(e:GetPlayers()) do
				if Y ~= D then
					_tin(X, Y.Name)
				end
			end
			table.sort(X)
			return X
		end
		local function X()
			local Y = W()
			if E.Options.AttachTarget and E.Options.AttachTarget.SetValues then
				E.Options.AttachTarget:SetValues(Y)
			end
			if E.Options.ESPTargetPlayer and E.Options.ESPTargetPlayer.SetValues then
				E.Options.ESPTargetPlayer:SetValues(Y)
			end
		end
		local function Y(Z)
			local aa = {}
			for ab in _ts(Z or ""):gmatch("[^,]+") do
				local ac = ab:match("^%s*(.-)%s*$"):lower()
				if ac ~= "" then
					aa[ac] = _T
				end
			end
			M = aa
		end
		local function Z()
			local ok, aa = _pc(function()
				return gethui and gethui() or nil
			end)
			if ok and _tf(aa) == "Instance" then
				return aa
			end
			return C
		end
		local function aa()
			local ab = os.clock()
			if ab - O.LastAutoReleaseAt < 0.25 then
				return
			end
			O.LastAutoReleaseAt = ab
			P("AutoRelease:Input", function()
				B:SendKeyEvent(_F, Enum.KeyCode.E, _F, game)
				if l:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
					B:SendMouseButtonEvent(0, 0, 0, _F, game, 0)
				end
				if type(mouse1release) == "function" then
					mouse1release()
				end
			end)
		end
		local function ab(ac)
			if not ac or not G.AutoRelease then
				return
			end
			local ad = ac:GetAttribute("MeterTiming")
			if type(ad) == "number" then
				local ae = ac:GetAttribute("TargetTiming") or ac:GetAttribute("GreenTiming")
				local af = type(ae) == "number" and ae or G.ReleaseThreshold
				if ad >= af then
					aa()
				end
			end
		end
		local function ac()
			Q("AutoReleaseChar")
			Q("AutoReleaseDesc")
			Q("AutoReleaseLP")
			Q("AutoReleaseLoop")
			if not G.AutoRelease then
				return
			end
			local ad = {}
			local function ae(af)
				if not af or ad[af] then
					return
				end
				if af:GetAttribute("MeterTiming") ~= nil then
					ad[af] = _T
					af:GetAttributeChangedSignal("MeterTiming"):Connect(function()
						if G.AutoRelease then
							ab(af)
						end
					end)
				end
			end
			if D then
				ae(D)
				H.AutoReleaseLP = D:GetAttributeChangedSignal("MeterTiming"):Connect(function()
					if G.AutoRelease then
						ab(D)
					end
				end)
			end
			local af = T()
			if af then
				ae(af)
				for _, ag in _ip(af:GetDescendants()) do
					ae(ag)
				end
				H.AutoReleaseDesc = af.DescendantAdded:Connect(function(ag)
					if G.AutoRelease then
						ae(ag)
					end
				end)
			end
			H.AutoReleaseLoop = j.Heartbeat:Connect(function()
				if not G.AutoRelease then
					return
				end
				if D then
					ab(D)
				end
				local c = T()
				if c then
					ab(c)
					for ag in _pr(ad) do
						if ag.Parent then
							ab(ag)
						else
							ad[ag] = nil
						end
					end
				end
			end)
		end
		local function ad()
			if
				O.OldNamecall
				or type(hookmetamethod) ~= "function"
				or type(newcclosure) ~= "function"
				or type(getnamecallmethod) ~= "function"
			then
				return
			end
			P("HookNamecall", function()
				local ae
				ae = hookmetamethod(
					game,
					"__namecall",
					newcclosure(function(self, ...)
						local af = getnamecallmethod()
						if O.AntiKickActive and self == D and (af == "Kick" or af == "kick") then
							return nil
						end
						if
							O.ReleaseHookActive
							and af == "FireServer"
							and _tf(self) == "Instance"
							and self:IsA("RemoteEvent")
						then
							local ag = _sl(1, ...)
							if
								ag == _F
								and (
									self.Name:lower():find("shoot")
									or self.Name:lower():find("meter")
									or self.Name:lower():find("release")
								)
							then
								return nil
							end
						end
						return ae(self, ...)
					end)
				)
				O.OldNamecall = ae
			end)
		end
		local function ae(af)
			local ag = U()
			local ah = ag and ag:FindFirstChildOfClass("Animator")
			if not ah then
				return
			end
			for _, ai in _ip(ah:GetPlayingAnimationTracks()) do
				P("AnimSpeed:Adjust", function()
					ai:AdjustSpeed(af)
				end)
			end
		end
		local function af()
			if O.FlyBV then
				_pc(function()
					O.FlyBV:Destroy()
				end)
				O.FlyBV = nil
			end
			if O.FlyBG then
				_pc(function()
					O.FlyBG:Destroy()
				end)
				O.FlyBG = nil
			end
			local ag = U()
			if ag then
				ag.PlatformStand = _F
			end
		end
		local function ag()
			for ah, ai in _pr(L) do
				if _tf(ah) == "Instance" and ah.Parent and ah:IsA("BasePart") then
					ah.CanCollide = ai
				end
			end
			table.clear(L)
		end
		local function ah(ai)
			local aj = K[ai]
			if aj then
				if aj.Highlight then
					_pc(function()
						aj.Highlight:Destroy()
					end)
				end
				if aj.Billboard then
					_pc(function()
						aj.Billboard:Destroy()
					end)
				end
				K[ai] = nil
			end
		end
		local function ai()
			for aj in _pr(K) do
				ah(aj)
			end
		end
		local function aj()
			if not G.PlayerESPEnabled then
				ai()
				return
			end
			local ak = V()
			local al = nil
			local am = math.huge
			if G.ESPNearestOnly and ak then
				for _, an in _ip(e:GetPlayers()) do
					if an ~= D and not M[an.Name:lower()] then
						local ch = an.Character
						local ao = ch and ch:FindFirstChild("HumanoidRootPart")
						if ao then
							local d = (ao.Position - ak.Position).Magnitude
							if d < am then
								am = d
								al = an
							end
						end
					end
				end
			end
			for _, an in _ip(e:GetPlayers()) do
				local ao = (an == D)
				local ap = _F
				if ao and not G.ShowLocalESP then
					ap = _T
				elseif not ao and M[an.Name:lower()] then
					ap = _T
				elseif G.ESPTargetOnly and G.ESPTargetPlayer ~= "" and an.Name ~= G.ESPTargetPlayer then
					ap = _T
				elseif G.ESPNearestOnly and an ~= al then
					ap = _T
				end
				local ch = an.Character
				local aq = ch and ch:FindFirstChildOfClass("Humanoid")
				local ar = ch and (ch:FindFirstChild("Head") or ch:FindFirstChild("HumanoidRootPart"))
				local as = ch and ch:FindFirstChild("HumanoidRootPart")
				if ap or not ch or not ar or not aq or aq.Health <= 0 then
					ah(an)
				else
					local at = K[an]
					if not at then
						at = {}
						K[an] = at
					end
					if G.ESPChams or G.ESPBoxes then
						if not at.Highlight or at.Highlight.Parent ~= ch then
							if at.Highlight then
								_pc(function()
									at.Highlight:Destroy()
								end)
							end
							local hl = _iw("Highlight")
							hl.Name = "_KH_ESPHighlight"
							hl.Adornee = ch
							hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
							hl.Parent = ch
							at.Highlight = hl
						end
						at.Highlight.Enabled = _T
						at.Highlight.FillColor = G.PlayerESPColor
						at.Highlight.OutlineColor = G.PlayerESPColor
						at.Highlight.FillTransparency = G.ESPChams and G.ChamsFillT or 1
						at.Highlight.OutlineTransparency = G.ESPBoxes and 0 or 1
					elseif at.Highlight then
						at.Highlight:Destroy()
						at.Highlight = nil
					end
					if G.ESPShowName or G.ESPShowHP or G.ESPShowDist then
						if not at.Billboard or at.Billboard.Parent ~= ar then
							if at.Billboard then
								_pc(function()
									at.Billboard:Destroy()
								end)
							end
							local bb = _iw("BillboardGui")
							bb.Name = "_KH_ESPBillboard"
							bb.Adornee = ar
							bb.Size = _uo(180, 44)
							bb.StudsOffsetWorldSpace = _vn(0, 2.8, 0)
							bb.AlwaysOnTop = _T
							bb.Parent = ar
							local au = _iw("TextLabel")
							au.Name = "Info"
							au.Size = _us(1, 1)
							au.BackgroundTransparency = 1
							au.Font = Enum.Font.GothamBold
							au.TextSize = 13
							au.TextStrokeTransparency = 0.25
							au.Parent = bb
							at.Billboard = bb
							at.Label = au
						end
						local au = {}
						if G.ESPShowName then
							_tin(au, an.DisplayName ~= "" and an.DisplayName or an.Name)
						end
						if G.ESPShowHP then
							_tin(au, _sf("[%d/%d]", _mf(aq.Health), _mf(aq.MaxHealth)))
						end
						if G.ESPShowDist and ak and as then
							_tin(au, _sf("%dm", _mf((as.Position - ak.Position).Magnitude)))
						end
						at.Label.TextColor3 = G.PlayerESPColor
						at.Label.Text = _tcc(au, " ")
					elseif at.Billboard then
						at.Billboard:Destroy()
						at.Billboard = nil
						at.Label = nil
					end
				end
			end
			for an in _pr(K) do
				if not an.Parent then
					ah(an)
				end
			end
		end
		local function ak()
			if O.CursorGui then
				_pc(function()
					O.CursorGui:Destroy()
				end)
				O.CursorGui = nil
			end
			if O.MouseIconEnabled ~= nil then
				l.MouseIconEnabled = O.MouseIconEnabled
				O.MouseIconEnabled = nil
			end
		end
		local function al()
			Q("DotCursorStep")
			ak()
			if not G.DotCursor then
				return
			end
			if O.MouseIconEnabled == nil then
				O.MouseIconEnabled = l.MouseIconEnabled
			end
			l.MouseIconEnabled = _F
			local am = _iw("ScreenGui")
			am.Name = "_ZHCrosshair"
			am.IgnoreGuiInset = _T
			am.DisplayOrder = 99999
			am.ResetOnSpawn = _F
			am.Parent = Z()
			local an = _iw("Frame")
			an.AnchorPoint = _v2(0.5, 0.5)
			an.Size = _uo(G.CursorRingSize, G.CursorRingSize)
			an.BackgroundColor3 = _cr(255, 255, 255)
			an.BackgroundTransparency = G.DotHollow and 1 or 0
			an.BorderSizePixel = 0
			an.Parent = am
			local ao = _iw("UICorner")
			ao.CornerRadius = UDim.new(1, 0)
			ao.Parent = an
			local ap = _iw("UIStroke")
			ap.Thickness = 1.5
			ap.Color = _cr(0, 0, 0)
			ap.Parent = an
			O.CursorGui = am
			H.DotCursorStep = j.RenderStepped:Connect(function()
				if not G.DotCursor or not an.Parent then
					return
				end
				local aq = l:GetMouseLocation()
				an.Position = _uo(aq.X, aq.Y)
				an.Size = _uo(G.CursorRingSize, G.CursorRingSize)
				an.BackgroundTransparency = G.DotHollow and 1 or 0
			end)
		end
		local function am(an)
			P("ServerHop", function()
				local ao = an == "Server Age" and "Asc" or "Desc"
				local ap = _sf(
					"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
					game.PlaceId,
					ao
				)
				local ok, aq = _pc(game.HttpGet, game, ap)
				if not ok or type(aq) ~= "string" then
					E:Notify({ Title = "Server Hop", Description = "Failed to fetch server list", Time = 4 })
					return
				end
				local ar = u:JSONDecode(aq)
				local as = {}
				for _, at in _ip((type(ar) == "table" and ar.data) or {}) do
					if at.id ~= game.JobId and (at.playing or 0) < (at.maxPlayers or 100) then
						_tin(as, at)
					end
				end
				if #as == 0 then
					E:Notify({ Title = "Server Hop", Description = "No open server found", Time = 4 })
					return
				end
				local at = as[1]
				if an == "Lowest Ping" then
					table.sort(as, function(a, b)
						return (a.ping or 9999) < (b.ping or 9999)
					end)
					at = as[1]
				elseif an == "Random" then
					at = as[math.random(1, #as)]
				end
				q:TeleportToPlaceInstance(game.PlaceId, at.id, D)
			end)
		end
		local an = {}
		local ao = E:CreateWindow({
			Title = "KATALYST",
			SubTitle = "SEQUENCE BASKETBALL (BETA)",
			ConfigFolder = "KatalystHub_" .. F,
			Width = 760,
			Height = 520,
			Keybind = Enum.KeyCode.RightControl,
		})
		ao:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"Auto Release timing watcher via MeterTiming attribute",
				"Infinite Stamina, Animation Speed, QD Speed & RakNet Desync",
				"Attach Player, Click TP, FreeCam, Dot Cursor & Player ESP",
				"Anti-Kick, Anti-AFK, Nearby Alert & Server Hop tools",
			},
		})
		local ap = ao:AddCategory("Main")
		local aq = ap:AddTab("Basketball", "trophy")
		an.BasketballTab = aq
		local ar = ap:AddTab("Movement", "footprints")
		an.MovementTab = ar
		local as = ap:AddTab("Teleport", "map-pin")
		an.TeleportTab = as
		local at = ao:AddCategory("Visuals")
		local au = at:AddTab("ESP", "eye")
		an.ESPTab = au
		local av = at:AddTab("World", "sun")
		an.WorldTab = av
		local aw = ao:AddCategory("Misc")
		local ax = aw:AddTab("Safety & Server", "shield")
		an.UtilityTab = ax
		do
			local ay = aq:AddGroupbox("Shooting & Timing", "target")
			ay:AddToggle("AutoRelease", {
				Text = "Auto Release",
				Description = "Releases your shot automatically when MeterTiming hits the threshold",
				Default = _F,
				Callback = function(az)
					G.AutoRelease = az
					if az then
						ac()
					else
						Q("AutoReleaseChar")
						Q("AutoReleaseDesc")
						Q("AutoReleaseLP")
						Q("AutoReleaseLoop")
					end
				end,
			})
			ay:AddSlider("ReleaseThreshold", {
				Text = "Release Threshold",
				Description = "MeterTiming value to release at",
				Default = 98,
				Min = 70,
				Max = 105,
				Decimals = 0,
				Callback = function(az)
					G.ReleaseThreshold = _tn(az) or 98
				end,
			})
			ay:AddToggle("MeterTimingBlock", {
				Text = "Block Early Release",
				Description = "Blocks false release FireServer calls when supported",
				Default = _F,
				Callback = function(az)
					G.MeterTimingBlock = az
					O.ReleaseHookActive = az
					if az then
						ad()
					end
				end,
			})
		end
		do
			local ay = aq:AddGroupbox("Court & Player", "zap")
			ay:AddToggle("InfStamina", {
				Text = "Infinite Stamina",
				Description = "Locks your Stamina attribute to 100",
				Default = _F,
				Callback = function(az)
					G.InfStamina = az
					Q("InfStamina")
					if az then
						H.InfStamina = j.Heartbeat:Connect(function()
							if not G.InfStamina then
								return
							end
							if D and D:GetAttribute("Stamina") ~= nil then
								D:SetAttribute("Stamina", 100)
							end
							local aA = T()
							if aA and aA:GetAttribute("Stamina") ~= nil then
								aA:SetAttribute("Stamina", 100)
							end
						end)
					end
				end,
			})
			ay:AddToggle("AnimSpeed", {
				Text = "AnimSpeed",
				Description = "Speed up or slow down your animations",
				Default = _F,
				Callback = function(az)
					G.AnimSpeed = az
					Q("AnimSpeed")
					if az then
						H.AnimSpeed = j.Heartbeat:Connect(function()
							if G.AnimSpeed and not G.NoAnims then
								ae(G.AnimSpeedValue)
							end
						end)
					else
						ae(1)
					end
				end,
			})
			ay:AddSlider("AnimSpeedSlider", {
				Text = "Speed",
				Description = "How fast your animations play",
				Default = 1.5,
				Min = 0.1,
				Max = 200,
				Decimals = 1,
				Callback = function(az)
					G.AnimSpeedValue = _tn(az) or 1.5
				end,
			})
			ay:AddToggle("NoAnims", {
				Text = "No Animations",
				Description = "Stops active character animation tracks",
				Default = _F,
				Callback = function(az)
					G.NoAnims = az
					Q("NoAnims")
					if az then
						H.NoAnims = j.Heartbeat:Connect(function()
							local aA = U()
							local aB = aA and aA:FindFirstChildOfClass("Animator")
							if aB then
								for _, aC in _ip(aB:GetPlayingAnimationTracks()) do
									aC:Stop(0)
								end
							end
						end)
					end
				end,
			})
			ay:AddToggle("RakNetDesync", {
				Text = "RakNet Desync",
				Description = "Pauses outbound RakNet send hooks when supported",
				Default = _F,
				Callback = function(az)
					G.RakNetDesync = az
					local rk = (type(getgenv) == "function" and type(getgenv()) == "table" and getgenv().raknet)
						or (type(raknet) == "table" and raknet)
						or (type(_G) == "table" and _G.raknet)
						or nil
					if type(rk) ~= "table" then
						if az then
							G.RakNetDesync = _F
							E:Notify({ Title = "RakNet Desync", Description = "RakNet not found on this executor", Time = 3 })
							if E.Options.RakNetDesync and E.Options.RakNetDesync.SetValue then
								E.Options.RakNetDesync:SetValue(_F)
							end
						end
						return
					end
					P("RakNetDesync", function()
						if az and not O.RakNetHooked then
							if not O.RakNetSendFn then
								O.RakNetSendFn = function()
									return _F
								end
							end
							if type(rk.add_send_hook) == "function" then
								rk.add_send_hook(O.RakNetSendFn)
								O.RakNetHooked = _T
							end
						elseif not az and O.RakNetHooked then
							if type(rk.remove_send_hook) == "function" and O.RakNetSendFn then
								rk.remove_send_hook(O.RakNetSendFn)
							end
							O.RakNetHooked = _F
						end
					end)
				end,
			})
		end
		do
			local ay = ar:AddGroupbox("Speed & Jump", "wind")
			ay:AddToggle("QDSpeed", {
				Text = "WalkSpeed (QDSpeed)",
				Description = "Applies custom WalkSpeed on every render frame",
				Default = _F,
				Callback = function(az)
					G.QDSpeed = az
					R("QDSpeed")
					local aA = U()
					if az then
						if aA and O.WalkSpeed == nil then
							O.WalkSpeed = aA.WalkSpeed
						end
						I.QDSpeed = _T
						j:BindToRenderStep("QDSpeed", Enum.RenderPriority.Input.Value, function()
							local h = U()
							if h and G.QDSpeed then
								h.WalkSpeed = G.SpeedhackSpeed
							end
						end)
					else
						if aA then
							aA.WalkSpeed = O.WalkSpeed or 16
						end
						O.WalkSpeed = nil
					end
				end,
			})
			ay:AddSlider("SpeedhackSpeed", {
				Text = "WalkSpeed",
				Default = 24,
				Min = 16,
				Max = 150,
				Decimals = 0,
				Callback = function(az)
					G.SpeedhackSpeed = _tn(az) or 24
				end,
			})
			ay:AddToggle("JumpPowerToggle", {
				Text = "Custom Jump",
				Description = "Sets custom JumpPower / JumpHeight",
				Default = _F,
				Callback = function(az)
					G.JumpPowerToggle = az
					Q("JumpPower")
					local aA = U()
					if az then
						if aA and O.JumpPower == nil then
							O.JumpPower = aA.JumpPower
							O.JumpHeight = aA.JumpHeight
							O.UseJumpPower = aA.UseJumpPower
						end
						H.JumpPower = j.Heartbeat:Connect(function()
							local h = U()
							if h and G.JumpPowerToggle then
								h:SetStateEnabled(Enum.HumanoidStateType.Jumping, _T)
								h.UseJumpPower = _T
								h.JumpPower = G.JumpHeight
							end
						end)
					else
						if aA then
							aA.JumpPower = O.JumpPower or 50
							aA.JumpHeight = O.JumpHeight or 7.2
							if O.UseJumpPower ~= nil then
								aA.UseJumpPower = O.UseJumpPower
							end
						end
						O.JumpPower = nil
						O.JumpHeight = nil
						O.UseJumpPower = nil
					end
				end,
			})
			ay:AddSlider("JumpHeight", {
				Text = "Jump Power",
				Description = "How high each jump goes",
				Default = 55,
				Min = 50,
				Max = 200,
				Decimals = 0,
				Callback = function(az)
					G.JumpHeight = _tn(az) or 55
				end,
			})
			ay:AddToggle("InfiniteJump", {
				Text = "Infinite Jump",
				Description = "Jump again anytime in mid-air",
				Default = _F,
				Callback = function(az)
					G.InfiniteJump = az
					Q("InfiniteJump")
					if az then
						H.InfiniteJump = l.JumpRequest:Connect(function()
							if not G.InfiniteJump then
								return
							end
							local aA = V()
							if aA then
								aA.AssemblyLinearVelocity =
									_vn(aA.AssemblyLinearVelocity.X, G.InfJumpHeight, aA.AssemblyLinearVelocity.Z)
							end
						end)
					end
				end,
			})
			ay:AddSlider("InfJumpHeight", {
				Text = "Inf Jump Height",
				Default = 50,
				Min = 20,
				Max = 150,
				Decimals = 0,
				Callback = function(az)
					G.InfJumpHeight = _tn(az) or 50
				end,
			})
		end
		do
			local ay = ar:AddGroupbox("Flight & Collision", "feather")
			local az = ay:AddToggle("Fly", {
				Text = "Fly",
				Description = "Camera-directed flight with WASD + Space / LeftControl",
				Default = _F,
				Callback = function(aA)
					G.Fly = aA
					Q("Fly")
					af()
					if aA then
						local aB = V()
						local aC = U()
						if not aB or not aC then
							return
						end
						aC.PlatformStand = _T
						local bv = _iw("BodyVelocity")
						bv.MaxForce = _vn(1e6, 1e6, 1e6)
						bv.Velocity = _V3.zero
						bv.Parent = aB
						local bg = _iw("BodyGyro")
						bg.MaxTorque = _vn(1e6, 1e6, 1e6)
						bg.P = 90000
						bg.CFrame = aB.CFrame
						bg.Parent = aB
						O.FlyBV = bv
						O.FlyBG = bg
						H.Fly = j.RenderStepped:Connect(function()
							if not G.Fly then
								return
							end
							local r = V()
							local aD = workspace.CurrentCamera
							if not r or not aD or not bv.Parent or not bg.Parent then
								af()
								return
							end
							local aE = _V3.zero
							if l:IsKeyDown(Enum.KeyCode.W) then
								aE += aD.CFrame.LookVector
							end
							if l:IsKeyDown(Enum.KeyCode.S) then
								aE -= aD.CFrame.LookVector
							end
							if l:IsKeyDown(Enum.KeyCode.D) then
								aE += aD.CFrame.RightVector
							end
							if l:IsKeyDown(Enum.KeyCode.A) then
								aE -= aD.CFrame.RightVector
							end
							if l:IsKeyDown(Enum.KeyCode.Space) then
								aE += _vn(0, 1, 0)
							end
							if l:IsKeyDown(Enum.KeyCode.LeftControl) then
								aE -= _vn(0, 1, 0)
							end
							if aE.Magnitude > 0 then
								aE = aE.Unit
							end
							bv.Velocity = aE * G.FlySpeed
							bg.CFrame = aD.CFrame
						end)
					end
				end,
			})
			E:BindKeybind(az, { Mode = "Toggle" })
			ay:AddSlider("FlySpeed", {
				Text = "Fly Speed",
				Default = 65,
				Min = 16,
				Max = 250,
				Decimals = 0,
				Callback = function(aA)
					G.FlySpeed = _tn(aA) or 65
				end,
			})
			local aA = ay:AddToggle("Noclip", {
				Text = "Noclip",
				Description = "Walk through walls and objects",
				Default = _F,
				Callback = function(aB)
					G.Noclip = aB
					Q("Noclip")
					if aB then
						H.Noclip = j.Stepped:Connect(function()
							local aC = T()
							if not aC or not G.Noclip then
								return
							end
							for _, aD in _ip(aC:GetDescendants()) do
								if aD:IsA("BasePart") then
									if L[aD] == nil then
										L[aD] = aD.CanCollide
									end
									aD.CanCollide = _F
								end
							end
						end)
					else
						ag()
					end
				end,
			})
			E:BindKeybind(aA, { Mode = "Toggle" })
		end
		do
			local ay = as:AddGroupbox("Attach Player", "user-plus")
			ay:AddDropdown("AttachTarget", {
				Text = "Attach Target",
				Values = W(),
				Default = nil,
				Callback = function(az)
					G.AttachTarget = type(az) == "string" and az or ""
				end,
			})
			ay:AddButton({
				Text = "Refresh Players",
				Description = "Updates the player list",
				Callback = function()
					X()
				end,
			})
			ay:AddToggle("AttachPlayer", {
				Text = "Attach Player",
				Description = "Follow and stay on top of the selected player",
				Default = _F,
				Callback = function(az)
					G.AttachPlayer = az
					Q("AttachPlayer")
					if az then
						H.AttachPlayer = j.Heartbeat:Connect(function()
							if not G.AttachPlayer or G.AttachTarget == "" then
								return
							end
							local aA = e:FindFirstChild(G.AttachTarget)
							local aB = aA and aA.Character and aA.Character:FindFirstChild("HumanoidRootPart")
							local aC = V()
							if aB and aC then
								aC.CFrame = aB.CFrame * _cf(0, G.AttachHeight, 0)
								aC.AssemblyLinearVelocity = _V3.zero
							end
						end)
					end
				end,
			})
			ay:AddSlider("AttachHeight", {
				Text = "Height Offset",
				Description = "How high above them you stay",
				Default = 4,
				Min = -10,
				Max = 25,
				Decimals = 1,
				Callback = function(az)
					G.AttachHeight = _tn(az) or 4
				end,
			})
			ay:AddButton({
				Text = "Teleport to Target",
				Callback = function()
					local az = G.AttachTarget ~= "" and e:FindFirstChild(G.AttachTarget)
					local aA = az and az.Character and az.Character:FindFirstChild("HumanoidRootPart")
					local aB = V()
					if aA and aB then
						aB.CFrame = aA.CFrame + _vn(0, 3, 0)
					else
						E:Notify({ Title = "Teleport", Description = "Target player or character unavailable", Time = 3 })
					end
				end,
			})
		end
		do
			local ay = as:AddGroupbox("Coordinates & Click TP", "navigation")
			ay:AddToggle("ClickTP", {
				Text = "Click TP",
				Description = "Right-click to teleport anywhere on the map",
				Default = _F,
				Callback = function(az)
					G.ClickTP = az
					Q("ClickTP")
					if az then
						H.ClickTP = l.InputBegan:Connect(function(aA, aB)
							if aB or not G.ClickTP then
								return
							end
							if aA.UserInputType == Enum.UserInputType.MouseButton2 then
								local aC = workspace.CurrentCamera
								local aD = V()
								if not aC or not aD then
									return
								end
								local aE = l:GetMouseLocation()
								local aF = aC:ViewportPointToRay(aE.X, aE.Y)
								local aG = _RP.new()
								aG.FilterType = Enum.RaycastFilterType.Exclude
								aG.FilterDescendantsInstances = { T() }
								local aH = workspace:Raycast(aF.Origin, aF.Direction * 2500, aG)
								if aH then
									aD.CFrame = _cf(aH.Position + _vn(0, 3, 0))
								end
							end
						end)
					end
				end,
			})
			ay:AddInput("Coordinates", {
				Text = "Coordinates",
				Placeholder = "Where to go (x, y, z)",
				Default = "",
				Callback = function(az)
					G.CoordInput = _ts(az or "")
				end,
			})
			ay:AddButton({
				Text = "Copy Coordinates",
				Description = "Copies where you're standing as X, Y, Z",
				Callback = function()
					local az = V()
					if not az then
						return
					end
					local p = az.Position
					local aA = _sf("%.2f, %.2f, %.2f", p.X, p.Y, p.Z)
					if type(setclipboard) == "function" then
						_pc(setclipboard, aA)
					end
					if E.Options.Coordinates and E.Options.Coordinates.SetValue then
						E.Options.Coordinates:SetValue(aA)
					end
					G.CoordInput = aA
					E:Notify({
						Title = "Coordinates",
						Description = "standing at " .. _sf("%d, %d, %d", _mf(p.X), _mf(p.Y), _mf(p.Z)),
						Time = 3,
					})
				end,
			})
			ay:AddButton({
				Text = "Teleport to Coordinates",
				Callback = function()
					local az = V()
					if not az then
						return
					end
					local aA = {}
					for n in G.CoordInput:gmatch("[-%d%.]+") do
						local v = _tn(n)
						if v then
							_tin(aA, v)
						end
					end
					if #aA >= 3 then
						az.CFrame = _cf(aA[1], aA[2], aA[3])
					else
						E:Notify({ Title = "Teleport", Description = "Enter valid X, Y, Z coordinates", Time = 3 })
					end
				end,
			})
		end
		do
			local ay = au:AddGroupbox("Player ESP", "eye")
			ay:AddToggle("PlayerESPEnabled", {
				Text = "Player ESP",
				Description = "See players through walls",
				Default = _F,
				Callback = function(az)
					G.PlayerESPEnabled = az
					Q("ESPLoop")
					if az then
						aj()
						H.ESPLoop = j.Heartbeat:Connect(function()
							P("ESP:Update", aj)
						end)
					else
						ai()
					end
				end,
			})
			ay:AddColorPicker("PlayerESPColor", {
				Text = "ESP Color",
				Default = G.PlayerESPColor,
				Callback = function(az)
					if _tf(az) == "Color3" then
						G.PlayerESPColor = az
					end
				end,
			})
			ay:AddToggle("ESPBoxes", {
				Text = "Boxes / Outline",
				Default = _T,
				Callback = function(az)
					G.ESPBoxes = az
				end,
			})
			ay:AddToggle("ESPShowName", {
				Text = "Show Names",
				Description = "Show each player's name above them",
				Default = _T,
				Callback = function(az)
					G.ESPShowName = az
				end,
			})
			ay:AddToggle("ESPShowHP", {
				Text = "Show Health",
				Description = "Show how much health each player has",
				Default = _T,
				Callback = function(az)
					G.ESPShowHP = az
				end,
			})
			ay:AddToggle("ESPShowDist", {
				Text = "Show Distance",
				Default = _T,
				Callback = function(az)
					G.ESPShowDist = az
				end,
			})
			ay:AddToggle("ESPChams", {
				Text = "Chams",
				Description = "Color players so you can see them through anything",
				Default = _T,
				Callback = function(az)
					G.ESPChams = az
				end,
			})
			ay:AddSlider("ChamsFillT", {
				Text = "Fill Transparency",
				Description = "How see-through chams are",
				Default = 0.5,
				Min = 0,
				Max = 1,
				Decimals = 2,
				Callback = function(az)
					G.ChamsFillT = _tn(az) or 0.5
				end,
			})
		end
		do
			local ay = au:AddGroupbox("Filter", "list-checks")
			ay:AddToggle("ShowLocalESP", {
				Text = "Show Local Player",
				Description = "See ESP on your own character too",
				Default = _F,
				Callback = function(az)
					G.ShowLocalESP = az
				end,
			})
			ay:AddToggle("ESPNearestOnly", {
				Text = "ESP Nearest Only",
				Description = "Only show ESP on whoever is closest to you",
				Default = _F,
				Callback = function(az)
					G.ESPNearestOnly = az
				end,
			})
			ay:AddToggle("ESPTargetOnly", {
				Text = "ESP Target Only",
				Default = _F,
				Callback = function(az)
					G.ESPTargetOnly = az
				end,
			})
			ay:AddDropdown("ESPTargetPlayer", {
				Text = "ESP Target",
				Values = W(),
				Default = nil,
				Callback = function(az)
					G.ESPTargetPlayer = type(az) == "string" and az or ""
				end,
			})
			ay:AddInput("ESPWhitelist", {
				Text = "ESP Whitelist",
				Placeholder = "name1, name2",
				Description = "Comma separated usernames to leave off",
				Default = "",
				Callback = function(az)
					G.ESPWhitelist = _ts(az or "")
					Y(G.ESPWhitelist)
				end,
			})
		end
		do
			local ay = av:AddGroupbox("Camera & Lighting", "camera")
			local az = ay:AddToggle("FreeCam", {
				Text = "Free Cam",
				Description = "Detach camera and move freely with WASD",
				Default = _F,
				Callback = function(aA)
					G.FreeCam = aA
					Q("FreeCam")
					local aB = workspace.CurrentCamera
					local aC = U()
					if aA and aB then
						O.CameraType = aB.CameraType
						O.CameraSubject = aB.CameraSubject
						O.FreeCamCFrame = aB.CFrame
						if aC then
							aC.WalkSpeed = 0
						end
						aB.CameraType = Enum.CameraType.Scriptable
						H.FreeCam = j.RenderStepped:Connect(function(dt)
							if not G.FreeCam then
								return
							end
							local c = workspace.CurrentCamera
							if not c then
								return
							end
							local cf = O.FreeCamCFrame or c.CFrame
							local aD = _V3.zero
							if l:IsKeyDown(Enum.KeyCode.W) then
								aD += cf.LookVector
							end
							if l:IsKeyDown(Enum.KeyCode.S) then
								aD -= cf.LookVector
							end
							if l:IsKeyDown(Enum.KeyCode.D) then
								aD += cf.RightVector
							end
							if l:IsKeyDown(Enum.KeyCode.A) then
								aD -= cf.RightVector
							end
							if l:IsKeyDown(Enum.KeyCode.Space) then
								aD += _vn(0, 1, 0)
							end
							if l:IsKeyDown(Enum.KeyCode.LeftControl) then
								aD -= _vn(0, 1, 0)
							end
							if aD.Magnitude > 0 then
								cf = cf + aD.Unit * G.FreeCamSpeed * dt
							end
							O.FreeCamCFrame = cf
							c.CFrame = cf
						end)
					else
						if aB then
							aB.CameraType = O.CameraType or Enum.CameraType.Custom
							if O.CameraSubject then
								aB.CameraSubject = O.CameraSubject
							elseif aC then
								aB.CameraSubject = aC
							end
						end
						if aC and not G.QDSpeed then
							aC.WalkSpeed = O.WalkSpeed or 16
						end
						O.FreeCamCFrame = nil
					end
				end,
			})
			E:BindKeybind(az, { Mode = "Toggle" })
			ay:AddSlider("FreeCamSpeed", {
				Text = "Free Cam Speed",
				Default = 60,
				Min = 10,
				Max = 200,
				Decimals = 0,
				Callback = function(aA)
					G.FreeCamSpeed = _tn(aA) or 60
				end,
			})
			ay:AddToggle("Force3rdPerson", {
				Text = "Force 3rd Person",
				Default = _F,
				Callback = function(aA)
					G.Force3rdPerson = aA
					Q("Force3rdPerson")
					if D then
						if aA then
							O.CameraMode = D.CameraMode
							O.CameraMinZoom = D.CameraMinZoomDistance
							H.Force3rdPerson = j.RenderStepped:Connect(function()
								if D and G.Force3rdPerson then
									D.CameraMode = Enum.CameraMode.Classic
									if D.CameraMinZoomDistance < 5 then
										D.CameraMinZoomDistance = 5
									end
								end
							end)
						else
							if O.CameraMode then
								D.CameraMode = O.CameraMode
							end
							if O.CameraMinZoom ~= nil then
								D.CameraMinZoomDistance = O.CameraMinZoom
							end
							O.CameraMode = nil
							O.CameraMinZoom = nil
						end
					end
				end,
			})
			ay:AddToggle("CameraFOVToggle", {
				Text = "Camera FOV",
				Default = _F,
				Callback = function(aA)
					G.CameraFOVToggle = aA
					Q("CameraFOV")
					local aB = workspace.CurrentCamera
					if aA then
						if aB and O.CameraFOV == nil then
							O.CameraFOV = aB.FieldOfView
						end
						H.CameraFOV = j.RenderStepped:Connect(function()
							local c = workspace.CurrentCamera
							if c and G.CameraFOVToggle then
								c.FieldOfView = G.CameraFOV
							end
						end)
					else
						if aB then
							aB.FieldOfView = O.CameraFOV or 70
						end
						O.CameraFOV = nil
					end
				end,
			})
			ay:AddSlider("CameraFOV", {
				Text = "FOV Value",
				Default = 70,
				Min = 40,
				Max = 120,
				Decimals = 0,
				Callback = function(aA)
					G.CameraFOV = _tn(aA) or 70
				end,
			})
			ay:AddToggle("WorldAmbient", {
				Text = "World Ambient",
				Default = _F,
				Callback = function(aA)
					G.WorldAmbient = aA
					if aA then
						if O.Ambient == nil then
							O.Ambient = o.Ambient
							O.OutdoorAmbient = o.OutdoorAmbient
						end
						o.Ambient = G.AmbientColor
						o.OutdoorAmbient = G.AmbientColor
					else
						if O.Ambient then
							o.Ambient = O.Ambient
						end
						if O.OutdoorAmbient then
							o.OutdoorAmbient = O.OutdoorAmbient
						end
						O.Ambient = nil
						O.OutdoorAmbient = nil
					end
				end,
			})
			ay:AddColorPicker("AmbientColor", {
				Text = "Ambient Color",
				Default = G.AmbientColor,
				Callback = function(aA)
					if _tf(aA) == "Color3" then
						G.AmbientColor = aA
						if G.WorldAmbient then
							o.Ambient = aA
							o.OutdoorAmbient = aA
						end
					end
				end,
			})
			ay:AddToggle("NoFog", {
				Text = "No Fog",
				Default = _F,
				Callback = function(aA)
					G.NoFog = aA
					Q("NoFog")
					if aA then
						O.FogStart = o.FogStart
						O.FogEnd = o.FogEnd
						H.NoFog = j.RenderStepped:Connect(function()
							if G.NoFog then
								o.FogStart = 1e6
								o.FogEnd = 1e6
							end
						end)
					else
						if O.FogStart ~= nil then
							o.FogStart = O.FogStart
						end
						if O.FogEnd ~= nil then
							o.FogEnd = O.FogEnd
						end
					end
				end,
			})
		end
		do
			local ay = av:AddGroupbox("Crosshair & FPS", "crosshair")
			ay:AddToggle("DotCursor", {
				Text = "Dot Cursor",
				Description = "Use a custom dot cursor instead of the default",
				Default = _F,
				Callback = function(az)
					G.DotCursor = az
					al()
				end,
			})
			ay:AddToggle("DotHollow", {
				Text = "Hollow Dot",
				Description = "Make the cursor dot solid or hollow",
				Default = _F,
				Callback = function(az)
					G.DotHollow = az
				end,
			})
			ay:AddSlider("CursorRingSize", {
				Text = "Cursor Ring Size",
				Default = 8,
				Min = 4,
				Max = 32,
				Decimals = 0,
				Callback = function(az)
					G.CursorRingSize = _tn(az) or 8
				end,
			})
			ay:AddToggle("FPSCapEnabled", {
				Text = "FPS Cap",
				Default = _F,
				Callback = function(az)
					G.FPSCapEnabled = az
					if type(setfpscap) == "function" then
						_pc(setfpscap, az and G.AntiLagFPSCap or 0)
					end
				end,
			})
			ay:AddSlider("AntiLagFPSCap", {
				Text = "FPS Limit",
				Default = 60,
				Min = 15,
				Max = 240,
				Decimals = 0,
				Callback = function(az)
					G.AntiLagFPSCap = _tn(az) or 60
					if G.FPSCapEnabled and type(setfpscap) == "function" then
						_pc(setfpscap, G.AntiLagFPSCap)
					end
				end,
			})
		end
		do
			local ay = ax:AddGroupbox("Safety & Protections", "shield")
			ay:AddToggle("AntiKick", {
				Text = "Anti Kick",
				Description = "Blocks kicks the game does on your side",
				Default = _F,
				Callback = function(az)
					G.AntiKick = az
					O.AntiKickActive = az
					if az then
						ad()
					end
				end,
			})
			ay:AddToggle("AntiAFK", {
				Text = "Anti AFK",
				Default = _F,
				Callback = function(az)
					G.AntiAFK = az
					Q("AntiAFK")
					Q("AntiAFKTask")
					if az then
						if D and D.Idled then
							H.AntiAFK = D.Idled:Connect(function()
								P("AntiAFK:VirtualUser", function()
									A:CaptureController()
									A:ClickButton2(_v2(0, 0))
								end)
							end)
						end
						_tks(function()
							while G.AntiAFK and not E.Unloaded do
								_tkw(240)
								if G.AntiAFK and not E.Unloaded then
									P("AntiAFK:Pulse", function()
										A:CaptureController()
										A:ClickButton2(_v2(0, 0))
									end)
								end
							end
						end)
					end
				end,
			})
			ay:AddToggle("NearbyAlert", {
				Text = "Nearby Alert",
				Description = "Alert when a player gets close to you",
				Default = _F,
				Callback = function(az)
					G.NearbyAlert = az
					Q("NearbyAlert")
					table.clear(N)
					if az then
						H.NearbyAlert = j.Heartbeat:Connect(function()
							local aA = V()
							if not aA or not G.NearbyAlert then
								return
							end
							local aB = os.clock()
							for _, aC in _ip(e:GetPlayers()) do
								if aC ~= D then
									local aD = aC.Character and aC.Character:FindFirstChild("HumanoidRootPart")
									if aD then
										local d = (aD.Position - aA.Position).Magnitude
										if d <= G.NearbyDist and (aB - (N[aC] or 0)) > 10 then
											N[aC] = aB
											E:Notify({
												Title = "Nearby Player",
												Description = _sf("%s is %d studs away", aC.Name, _mf(d)),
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
			ay:AddSlider("NearbyDist", {
				Text = "Nearby Distance",
				Default = 50,
				Min = 10,
				Max = 300,
				Decimals = 0,
				Callback = function(az)
					G.NearbyDist = _tn(az) or 50
				end,
			})
			ay:AddToggle("Fling", {
				Text = "Fling",
				Description = "Spins your root part at high angular velocity",
				Default = _F,
				Callback = function(az)
					G.Fling = az
					Q("Fling")
					local aA = V()
					if az then
						H.Fling = j.Heartbeat:Connect(function()
							local r = V()
							if r and G.Fling then
								r.AssemblyAngularVelocity = _vn(0, 1200, 0)
							end
						end)
					elseif aA then
						aA.AssemblyAngularVelocity = _V3.zero
					end
				end,
			})
			ay:AddButton({
				Text = "Kill Self",
				Description = "Resets your character",
				Callback = function()
					local az = U()
					if az then
						az.Health = 0
					end
				end,
			})
		end
		do
			local ay = ax:AddGroupbox("Server Hop", "server")
			ay:AddDropdown("HopTo", {
				Text = "Hop To",
				Values = { "Random", "Lowest Ping", "Server Age" },
				Default = "Random",
				Callback = function(az)
					if type(az) == "string" then
						G.HopTo = az
					end
				end,
			})
			ay:AddButton({
				Text = "Server Hop",
				Description = "Hops back to the one you picked",
				Callback = function()
					am(G.HopTo)
				end,
			})
			ay:AddButton({
				Text = "Rejoin Server",
				Callback = function()
					P("Rejoin", function()
						q:TeleportToPlaceInstance(game.PlaceId, game.JobId, D)
					end)
				end,
			})
			ay:AddInput("JoinByLink", {
				Text = "Join By Link",
				Placeholder = "PlaceId / JobId or roblox link",
				Default = "",
				Callback = function(az)
					G.ServerLink = _ts(az or "")
				end,
			})
			ay:AddButton({
				Text = "Join Server Link",
				Callback = function()
					local az = G.ServerLink:match("([%x]+%-[%x]+%-[%x]+%-[%x]+%-[%x]+)")
						or G.ServerLink:match("^%s*([%w%-]+)%s*$")
					if az and #az > 8 then
						P("JoinByLink", function()
							q:TeleportToPlaceInstance(game.PlaceId, az, D)
						end)
					else
						E:Notify({ Title = "Join By Link", Description = "That isn't a server link", Time = 3 })
					end
				end,
			})
			ay:AddToggle("HopTimer", {
				Text = "Hop Timer",
				Description = "Hops servers when the time's up",
				Default = _F,
				Callback = function(az)
					G.HopTimer = az
					if az then
						_tks(function()
							local aA = os.clock() + (G.HopTimerMins * 60)
							while G.HopTimer and not E.Unloaded do
								if os.clock() >= aA then
									am(G.HopTo)
									break
								end
								_tkw(1)
							end
						end)
					end
				end,
			})
			ay:AddSlider("HopTimerMins", {
				Text = "Timer (Minutes)",
				Default = 30,
				Min = 1,
				Max = 180,
				Decimals = 0,
				Callback = function(az)
					G.HopTimerMins = _tn(az) or 30
				end,
			})
		end
		H.PlayerAddedRefresh = e.PlayerAdded:Connect(X)
		H.PlayerRemovingRefresh = e.PlayerRemoving:Connect(function(ay)
			ah(ay)
			X()
		end)
		E:OnUnload(function()
			for k, v in _pr(G) do
				if type(v) == "boolean" then
					G[k] = _F
				end
			end
			O.AntiKickActive = _F
			O.ReleaseHookActive = _F
			for ay in _pr(H) do
				Q(ay)
			end
			for ay in _pr(I) do
				R(ay)
			end
			af()
			ag()
			ai()
			ak()
			local ay = U()
			if ay then
				ay.WalkSpeed = O.WalkSpeed or 16
				ay.JumpPower = O.JumpPower or 50
				ay.JumpHeight = O.JumpHeight or 7.2
				if O.UseJumpPower ~= nil then
					ay.UseJumpPower = O.UseJumpPower
				end
			end
			local az = V()
			if az then
				az.AssemblyAngularVelocity = _V3.zero
			end
			local aA = workspace.CurrentCamera
			if aA then
				if O.CameraFOV ~= nil then
					aA.FieldOfView = O.CameraFOV
				end
				if O.CameraType then
					aA.CameraType = O.CameraType
				end
				if O.CameraSubject then
					aA.CameraSubject = O.CameraSubject
				end
			end
			if D then
				if O.CameraMode then
					D.CameraMode = O.CameraMode
				end
				if O.CameraMinZoom ~= nil then
					D.CameraMinZoomDistance = O.CameraMinZoom
				end
			end
			if O.Ambient then
				o.Ambient = O.Ambient
			end
			if O.OutdoorAmbient then
				o.OutdoorAmbient = O.OutdoorAmbient
			end
			if O.FogStart ~= nil then
				o.FogStart = O.FogStart
			end
			if O.FogEnd ~= nil then
				o.FogEnd = O.FogEnd
			end
			if type(setfpscap) == "function" then
				_pc(setfpscap, 0)
			end
			ae(1)
		end)
		local S =
			{ Unloaded = _F, Connections = H, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = G }
		local function ay(az, aA)
			if type(G) == "table" and G[az] ~= nil then
				return G[az]
			end
			local aB = E and E.Flags or {}
			if aB[az] ~= nil then
				return aB[az]
			end
			local aC = E and E.Toggles and E.Toggles[az]
			if type(aC) == "table" and aC.Value ~= nil then
				return aC.Value
			end
			local aD = E and E.Options and E.Options[az]
			if type(aD) == "table" and aD.Value ~= nil then
				return aD.Value
			end
			return aA
		end
		local az = {
			CLEAN_SLUG = F,
			Library = E,
			Window = ao,
			Tabs = an,
			S = S,
			safeCall = P,
			getFlag = ay,
			Players = e,
			RunService = j,
			UserInputService = l,
			Lighting = o,
			TeleportService = q,
			HttpService = u,
			VirtualUser = A,
			VirtualInputManager = B,
			CoreGui = C,
			LocalPlayer = D,
			State = G,
			Connections = H,
			RenderSteps = I,
			WarnedTags = J,
			ESPObjects = K,
			NoclipCache = L,
			WhitelistMap = M,
			NearbyNotified = N,
			SavedOriginals = O,
			clearConnection = Q,
			clearRenderStep = R,
			getCharacter = T,
			getHumanoid = U,
			getRoot = V,
			getPlayerNames = W,
			refreshPlayerDropdowns = X,
			parseWhitelist = Y,
			getGuiParent = Z,
			triggerReleaseInput = aa,
			checkMeterNode = ab,
			attachMeterWatchers = ac,
			installNamecallHook = ad,
			setAnimSpeed = ae,
			clearFlyInstances = af,
			restoreNoclip = ag,
			destroyESPForPlayer = ah,
			clearAllESP = ai,
			updateESP = aj,
			destroyCursorGui = ak,
			refreshCursorOverlay = al,
			performServerHop = am,
			MainCategory = ap,
			BasketballTab = aq,
			MovementTab = ar,
			TeleportTab = as,
			VisualsCategory = at,
			ESPTab = au,
			WorldTab = av,
			MiscCategory = aw,
			UtilityTab = ax,
		}
		do
			local aA = (function()
				return function(aB)
					assert(type(aB) == "table", "[SequenceBasketball:01] ctx table required")
					local aC = type(aB.Library) == "table" and aB.Library or nil
					local aD = type(aB.Window) == "table" and aB.Window or nil
					local aE = type(aB.Tabs) == "table" and aB.Tabs or {}
					local S = type(aB.S) == "table" and aB.S or {}
					local aF = type(aB.State) == "table" and aB.State or (type(S.State) == "table" and S.State or {})
					local aG = type(aB.Connections) == "table" and aB.Connections
						or (type(S.Connections) == "table" and S.Connections or {})
					local aH = type(aB.SavedOriginals) == "table" and aB.SavedOriginals or {}
					aB.S = S
					aB.State = aF
					aB.Connections = aG
					aB.SavedOriginals = aH
					local aI = type(aB.safeCall) == "function" and aB.safeCall
						or function(_, fn, ...)
							if type(fn) ~= "function" then
								return _F, "invalid callback"
							end
							return _pc(fn, ...)
						end
					local aJ = type(aB.getFlag) == "function" and aB.getFlag
						or function(aK, aL)
							if type(aF) == "table" and aF[aK] ~= nil then
								return aF[aK]
							end
							if type(aC) == "table" then
								local aM = _rg(aC, "Flags")
								if type(aM) == "table" and aM[aK] ~= nil then
									return aM[aK]
								end
								local aN = _rg(aC, "Options")
								if type(aN) == "table" and type(aN[aK]) == "table" and aN[aK].Value ~= nil then
									return aN[aK].Value
								end
								local aO = _rg(aC, "Toggles")
								if type(aO) == "table" and type(aO[aK]) == "table" and aO[aK].Value ~= nil then
									return aO[aK].Value
								end
							end
							return aL
						end
					local aK = type(aB.clearConnection) == "function" and aB.clearConnection
						or function(aL)
							local aM = aG[aL]
							if aM then
								if
									_tf(aM) == "RBXScriptConnection"
									or (type(aM) == "table" and type(aM.Disconnect) == "function")
								then
									_pc(aM.Disconnect, aM)
								end
								aG[aL] = nil
							end
						end
					local aL = type(aB.CLEAN_SLUG) == "string" and aB.CLEAN_SLUG or "Sequence_Basketball_BETA"
					local function aM(aN, aO)
						if _tf(aO) == "Instance" then
							return aO
						end
						if game and type(game.GetService) == "function" then
							local ok, aP = _pc(game.GetService, game, aN)
							if ok and _tf(aP) == "Instance" then
								return aP
							end
						end
						return nil
					end
					local aN = aM("Players", aB.Players)
					local aO = aM("ReplicatedStorage", aB.ReplicatedStorage)
					local aP = aM("RunService", aB.RunService)
					local aQ = aM("UserInputService", aB.UserInputService)
					local aR = aM("VirtualInputManager", aB.VirtualInputManager)
					local aS = aM("VirtualUser", aB.VirtualUser)
					local aT = aM("Lighting", aB.Lighting)
					local aU = aM("TeleportService", aB.TeleportService)
					local aV = aM("HttpService", aB.HttpService)
					local aW = aM("TweenService", aB.TweenService)
					local aX = aM("Stats", aB.Stats)
					local aY = aM("GuiService", aB.GuiService)
					local aZ = aM("ScriptContext", aB.ScriptContext)
					local a0 = aM("CoreGui", aB.CoreGui)
					local a1 = aM("Workspace", aB.Workspace) or workspace
					local a2 = aB.LocalPlayer or (aN and aN.LocalPlayer) or nil
					local a3 = aE.BasketballTab or aB.BasketballTab
					local a4 = aE.MovementTab or aB.MovementTab
					local a5 = aE.TeleportTab or aB.TeleportTab
					local a6 = aE.ESPTab or aB.ESPTab
					local a7 = aE.WorldTab or aB.WorldTab
					local a8 = aE.UtilityTab or aB.UtilityTab
					S.StepHooks = type(S.StepHooks) == "table" and S.StepHooks or {}
					S.RenderHooks = type(S.RenderHooks) == "table" and S.RenderHooks or {}
					S.UnloadHooks = type(S.UnloadHooks) == "table" and S.UnloadHooks or {}
					S.TempConnections = type(S.TempConnections) == "table" and S.TempConnections or {}
					S.Hooks = type(S.Hooks) == "table" and S.Hooks or {}
					local a9 = type(aB.RemotesExt) == "table" and aB.RemotesExt or {}
					local a_ = type(aB.HooksExt) == "table" and aB.HooksExt or {}
					local ba = type(aB.BasketballExt) == "table" and aB.BasketballExt or {}
					local bc = type(aB.Framework) == "table" and aB.Framework or {}
					aB.RemotesExt = a9
					aB.HooksExt = a_
					aB.Hooks = aB.Hooks or a_
					aB.BasketballExt = ba
					aB.Framework = bc
					local bd = type(bc.ExecBridge) == "table" and bc.ExecBridge or {}
					local be = type(bc.ModuleRegistry) == "table" and bc.ModuleRegistry or {}
					local bf = type(bc.AssistantBridge) == "table" and bc.AssistantBridge or {}
					local bh = type(bc.ServerBrowser) == "table" and bc.ServerBrowser or {}
					local bi = type(bc.UIHelpers) == "table" and bc.UIHelpers or {}
					local bj = type(bc.ESPBridge) == "table" and bc.ESPBridge or {}
					bc.ExecBridge = bd
					bc.ModuleRegistry = be
					bc.AssistantBridge = bf
					bc.ServerBrowser = bh
					bc.UIHelpers = bi
					bc.ESPBridge = bj
					local function bk(bl)
						if type(aC) ~= "table" or type(bl) ~= "string" or bl == "" then
							return _F
						end
						local bm = _rg(aC, "Options")
						local bn = _rg(aC, "Toggles")
						if type(bm) == "table" and bm[bl] ~= nil then
							return _F
						end
						if type(bn) == "table" and bn[bl] ~= nil then
							return _F
						end
						return _T
					end
					local bl = {}
					local function bm(bn, bo)
						if not bo then
							return nil
						end
						if type(bn) == "string" and bn ~= "" then
							aK(bn)
							aG[bn] = bo
						end
						_tin(bl, bo)
						return bo
					end
					do
						local bn = type(aB.Exec) == "table" and aB.Exec or nil
						local bo = (type(getgenv) == "function" and getgenv)
							or (type(_G) == "table" and _rg(_G, "getgenv"))
							or nil
						local bq = nil
						if type(bo) == "function" then
							local br, bs = _pc(bo)
							if br and type(bs) == "table" then
								bq = bs
							end
						end
						local function br(bs)
							if type(bs) ~= "string" then
								return nil
							end
							if type(bn) == "table" then
								local ev = _rg(bn, bs)
								if ev ~= nil then
									return ev
								end
							end
							if type(bq) == "table" then
								local gv = _rg(bq, bs)
								if gv ~= nil then
									return gv
								end
							end
							if type(getfenv) == "function" then
								local bt, bu = _pc(getfenv, 0)
								if bt and type(bu) == "table" then
									local fv = _rg(bu, bs)
									if fv ~= nil then
										return fv
									end
								end
							end
							if type(_G) == "table" then
								local g = _rg(_G, bs)
								if g ~= nil then
									return g
								end
							end
							return nil
						end
						bd.resolveExec = br
						bd.gEnv = bq
						bd.getgenv = bo
						bd.hookmetamethod = br("hookmetamethod")
						bd.hookfunction = br("hookfunction") or br("replaceclosure")
						bd.restorefunction = br("restorefunction")
						bd.getgc = br("getgc")
						bd.filtergc = br("filtergc")
						bd.getconnections = br("getconnections")
						bd.newcclosure = br("newcclosure") or function(fn)
							return fn
						end
						bd.checkcaller = br("checkcaller") or function()
							return _F
						end
						bd.islclosure = br("islclosure") or function()
							return _T
						end
						bd.iscclosure = br("iscclosure") or function()
							return _F
						end
						bd.getnamecallmethod = br("getnamecallmethod")
						bd.getrawmetatable = br("getrawmetatable")
						bd.setreadonly = br("setreadonly")
						bd.isreadonly = br("isreadonly")
						bd.make_writeable = br("make_writeable")
						bd.getnilinstances = br("getnilinstances")
						bd.gethiddenproperty = br("gethiddenproperty")
						bd.sethiddenproperty = br("sethiddenproperty")
						bd.fireproximityprompt = br("fireproximityprompt")
						bd.firetouchinterest = br("firetouchinterest")
						bd.fireclickdetector = br("fireclickdetector")
						bd.firesignal = br("firesignal")
						bd.replicatesignal = br("replicatesignal")
						bd.getthreadidentity = br("getthreadidentity") or br("getidentity")
						bd.setthreadidentity = br("setthreadidentity")
							or br("set_thread_identity")
							or br("setthreadcontext")
						bd.getcallingscript = br("getcallingscript")
						bd.cloneref = br("cloneref") or br("clonereference") or function(bs)
							return bs
						end
						bd.getrenv = br("getrenv")
						bd.getsenv = br("getsenv")
						bd.gethui = br("gethui")
						bd.isfile = br("isfile")
						bd.readfile = br("readfile")
						bd.writefile = br("writefile")
						bd.delfile = br("delfile")
						bd.listfiles = br("listfiles")
						bd.makefolder = br("makefolder")
						bd.isfolder = br("isfolder")
						bd.getcustomasset = br("getcustomasset") or br("getsynasset")
						bd.loadstring = br("loadstring")
						bd.queue_on_teleport = br("queue_on_teleport") or br("queueonteleport")
						bd.setclipboard = br("setclipboard") or br("toclipboard")
						bd.setfpscap = br("setfpscap")
						bd.mouse1press = br("mouse1press")
						bd.mouse1release = br("mouse1release")
						bd.mousemoverel = br("mousemoverel")
						bd.keypress = br("keypress")
						bd.keyrelease = br("keyrelease")
						bd.Drawing = br("Drawing")
						bd.raknet = br("raknet")
						local bs = br("syn")
						local bt = br("http")
						local bu = br("fluxus")
						bd.request = br("request")
							or (type(bs) == "table" and _rg(bs, "request"))
							or (type(bt) == "table" and _rg(bt, "request"))
							or br("http_request")
							or (type(bu) == "table" and _rg(bu, "request"))
						if
							type(bs) == "table"
							and type(_rg(bs, "queue_on_teleport")) == "function"
							and not bd.queue_on_teleport
						then
							bd.queue_on_teleport = _rg(bs, "queue_on_teleport")
						end
						bd.getinfo = (type(debug) == "table" and type(debug.getinfo) == "function" and debug.getinfo)
							or br("getinfo")
						bd.getconstants = (
							type(debug) == "table"
							and type(debug.getconstants) == "function"
							and debug.getconstants
						) or br("getconstants")
						local bw = "get" .. "up" .. "values"
						local bx = "set" .. "up" .. "value"
						bd[bw] = (type(debug) == "table" and type(debug[bw]) == "function" and debug[bw]) or br(bw)
						bd.setconstant = (
							type(debug) == "table"
							and type(debug.setconstant) == "function"
							and debug.setconstant
						) or br("setconstant")
						bd[bx] = (type(debug) == "table" and type(debug[bx]) == "function" and debug[bx]) or br(bx)
						function bd.clonerefSafe(by)
							if _tf(by) ~= "Instance" then
								return by
							end
							if type(bd.cloneref) == "function" then
								local ok, bz = _pc(bd.cloneref, by)
								if ok and _tf(bz) == "Instance" then
									return bz
								end
							end
							return by
						end
						function bd.getServiceSafe(by)
							if not game or type(game.GetService) ~= "function" then
								return nil
							end
							local ok, bz = _pc(game.GetService, game, by)
							if ok and _tf(bz) == "Instance" then
								return bd.clonerefSafe(bz)
							end
							return nil
						end
						function bd.now()
							if type(os) == "table" and type(os.clock) == "function" then
								return os.clock()
							end
							return tick()
						end
						function bd.notify(by, bz, bA, bB)
							if type(aC) == "table" and type(aC.Notify) == "function" then
								_pc(
									aC.Notify,
									aC,
									{ Title = _ts(by or "Katalyst"), Description = _ts(bz or ""), Time = _tn(bA) or 3, Type = bB }
								)
							end
						end
						function bd.notifyDeferred(by, bz, bA, bB)
							task.defer(function()
								bd.notify(bA or "Katalyst", by, bz or 3, bB)
							end)
						end
						function bd.withThreadIdentity(by, fn, ...)
							if type(fn) ~= "function" then
								return _F, "invalid callback"
							end
							local bz = nil
							if type(bd.getthreadidentity) == "function" then
								local bA, id = _pc(bd.getthreadidentity)
								if bA then
									bz = id
								end
							end
							if type(bd.setthreadidentity) == "function" and type(by) == "number" then
								_pc(bd.setthreadidentity, by)
							end
							local bA = table.pack(_pc(fn, ...))
							if type(bd.setthreadidentity) == "function" and bz ~= nil then
								_pc(bd.setthreadidentity, bz)
							end
							return table.unpack(bA, 1, bA.n)
						end
						function bd.getGuiParent()
							if type(bd.gethui) == "function" then
								local by, bz = _pc(bd.gethui)
								if by and _tf(bz) == "Instance" then
									return bz
								end
							end
							local by = a0 or bd.getServiceSafe("CoreGui")
							if _tf(by) == "Instance" then
								return by
							end
							if a2 then
								local pg = a2:FindFirstChildOfClass("PlayerGui")
								if pg then
									return pg
								end
							end
							return nil
						end
						function bd.copyToClipboard(by, bz)
							if type(bd.setclipboard) ~= "function" then
								bd.notify(bz or "Clipboard", "Executor missing setclipboard", 2, "Error")
								return _F
							end
							local ok = _pc(bd.setclipboard, _ts(by or ""))
							if ok then
								bd.notify(bz or "Clipboard", "Copied: " .. _ts(by or ""), 2, "Success")
							else
								bd.notify(bz or "Clipboard", "Couldn't copy it", 2, "Error")
							end
							return ok
						end
						function bd.ensureFolder(by)
							if type(bd.makefolder) ~= "function" then
								return _F
							end
							local bz = ""
							for bA in _ts(by or ""):gmatch("[^/\\]+") do
								bz = (bz == "") and bA or (bz .. "/" .. bA)
								_pc(function()
									if type(bd.isfolder) == "function" then
										if bd.isfolder(bz) then
											return
										end
									end
									bd.makefolder(bz)
								end)
							end
							return bz ~= ""
						end
						function bd.readJsonFile(by, bz)
							if type(bd.isfile) ~= "function" or type(bd.readfile) ~= "function" or not aV then
								return bz
							end
							local bA, bB = _pc(bd.isfile, by)
							if not bA or not bB then
								return bz
							end
							local bC, bD = _pc(bd.readfile, by)
							if not bC or type(bD) ~= "string" or #bD == 0 then
								return bz
							end
							local bE, bF = _pc(aV.JSONDecode, aV, bD)
							if bE and type(bF) == "table" then
								return bF
							end
							return bz
						end
						function bd.writeJsonFile(by, bz)
							if type(bd.writefile) ~= "function" or not aV then
								return _F
							end
							local bA = _ts(by or ""):match("^(.*)[/\\]")
							if bA and bA ~= "" then
								bd.ensureFolder(bA)
							end
							local bB, bC = _pc(aV.JSONEncode, aV, bz)
							if not bB or type(bC) ~= "string" then
								return _F
							end
							return _pc(bd.writefile, by, bC)
						end
						function bd.listConfigNames(by)
							local bz = {}
							if type(bd.listfiles) ~= "function" then
								return bz
							end
							local bA = (by or ("KatalystHub/" .. aL)) .. "/configs"
							if type(bd.isfolder) == "function" then
								local bB, bC = _pc(bd.isfolder, bA)
								if not bB or not bC then
									return bz
								end
							end
							local bB, bC = _pc(bd.listfiles, bA)
							if not bB or type(bC) ~= "table" then
								return bz
							end
							for _, bD in _ip(bC) do
								if type(bD) == "string" then
									local bE = bD:match("([^/\\]+)%.json$")
									if bE and bE ~= "_share" then
										_tin(bz, bE)
									end
								end
							end
							table.sort(bz)
							return bz
						end
						function bd.getAutoloadPath(by, bz)
							local bA = by or ("KatalystHub/" .. aL)
							if bz and a2 then
								return bA .. "/autoload_" .. _ts(a2.UserId) .. ".txt"
							end
							return bA .. "/autoload.txt"
						end
						function bd.readAutoloadName(by)
							if type(bd.readfile) ~= "function" then
								return nil, _F
							end
							for _, bz in _ip({ _T, _F }) do
								local bA = bd.getAutoloadPath(by, bz)
								local bB, bC = _pc(bd.readfile, bA)
								if bB and type(bC) == "string" then
									local bD = bC:match("^%s*(.-)%s*$")
									if bD and bD ~= "" then
										return bD, bz
									end
								end
							end
							return nil, _F
						end
						function bd.clearAutoload(by)
							if type(bd.delfile) ~= "function" then
								return _F
							end
							_pc(bd.delfile, bd.getAutoloadPath(by, _T))
							_pc(bd.delfile, bd.getAutoloadPath(by, _F))
							if type(aC) == "table" then
								aC.AutoloadName = nil
							end
							bd.notify("Configs", "Autoload cleared", 3, "Info")
							return _T
						end
						function bd.filterConfigKey(by)
							if type(by) ~= "string" or by == "" then
								return _F
							end
							if by:find("^_ZeroColor_") or by:find("^_ZeroFav") then
								return _F
							end
							if by:sub(1, 2) == "__" or by:sub(1, 5) == "_Zero" then
								return _F
							end
							return _T
						end
						function bd.serializeValue(by)
							local t = _tf(by)
							if t == "Color3" then
								return { __t = "Color3", r = by.R, g = by.G, b = by.B }
							elseif t == "EnumItem" then
								return { __t = "Enum", v = _ts(by) }
							end
							return by
						end
						function bd.deserializeValue(by)
							if type(by) ~= "table" then
								return by
							end
							if by.__t == "Color3" then
								return _cn(
									_tn(by.r or by[1] or by["1"]) or 0,
									_tn(by.g or by[2] or by["2"]) or 0,
									_tn(by.b or by[3] or by["3"]) or 0
								)
							elseif by.__t == "Enum" then
								local bz = by.v or by[1] or by["1"]
								if type(bz) ~= "string" then
									return nil
								end
								local bA, bB = _pc(function()
									local bC = Enum
									local bD = 0
									for bE in string.gmatch(bz, "[^%.]+") do
										bD += 1
										if bD > 1 then
											bC = bC[bE]
										end
									end
									return bC
								end)
								if bA and bB ~= nil then
									return bB
								end
								return nil
							end
							return by
						end
						function bd.hexToColor3(by)
							local bz = _ts(by or ""):gsub("#", "")
							local r = _tn(bz:sub(1, 2), 16) or 255
							local g = _tn(bz:sub(3, 4), 16) or 255
							local b = _tn(bz:sub(5, 6), 16) or 255
							return _cr(r, g, b)
						end
						function bd.loadImageAsset(by, bz, bA)
							if
								type(bd.request) ~= "function"
								or type(bd.writefile) ~= "function"
								or type(bd.getcustomasset) ~= "function"
							then
								return nil
							end
							local bB, bC = _pc(bd.request, { Url = by, Method = "GET" })
							if
								not bB
								or type(bC) ~= "table"
								or _tn(bC.StatusCode) ~= 200
								or type(bC.Body) ~= "string"
							then
								return nil
							end
							local bD = (bA or ("KatalystHub/" .. aL)) .. "/assets"
							bd.ensureFolder(bD)
							local bE = bD .. "/" .. _ts(bz or "image") .. ".png"
							local bF = _pc(bd.writefile, bE, bC.Body)
							if not bF then
								return nil
							end
							local bG, bH = _pc(bd.getcustomasset, bE)
							if bG and bH then
								return bH
							end
							return nil
						end
						function bd.saveScriptFile(by, bz, bA)
							if type(bd.writefile) ~= "function" then
								return _F, "Executor missing writefile"
							end
							local bB = by or ("KatalystHub/" .. aL)
							bd.ensureFolder(bB .. "/scripts")
							local bC = _ts(bz or os.date("%Y-%m-%d_%H-%M-%S")):gsub("[^%w%-%_]", "_")
							local bD = bB .. "/scripts/" .. bC .. ".lua"
							local bE = _pc(bd.writefile, bD, _ts(bA or ""))
							if bE then
								return _T, bD
							end
							return _F, "Couldn't save script"
						end
						function bd.httpGetJson(by)
							if type(bd.request) == "function" and aV then
								local bz, bA = _pc(bd.request, { Url = by, Method = "GET" })
								if
									bz
									and type(bA) == "table"
									and _tn(bA.StatusCode) == 200
									and type(bA.Body) == "string"
								then
									local bB, bC = _pc(aV.JSONDecode, aV, bA.Body)
									if bB and type(bC) == "table" then
										return _T, bC
									end
								end
							end
							if game and type(game.HttpGet) == "function" and aV then
								local bz, bA = _pc(game.HttpGet, game, by)
								if bz and type(bA) == "string" then
									local bB, bC = _pc(aV.JSONDecode, aV, bA)
									if bB and type(bC) == "table" then
										return _T, bC
									end
								end
							end
							return _F, nil
						end
						function bd.postJson(by, bz)
							if type(bd.request) ~= "function" or not aV then
								return _F
							end
							local bA, bB = _pc(aV.JSONEncode, aV, bz)
							if not bA or type(bB) ~= "string" then
								return _F
							end
							local bC, bD = _pc(
								bd.request,
								{ Url = by, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = bB }
							)
							if bC and type(bD) == "table" then
								return bD.StatusCode == 200 or bD.StatusCode == nil
							end
							return _F
						end
						function bd.flushPendingEvents(by, bz)
							if type(bd.readfile) ~= "function" or type(bd.delfile) ~= "function" then
								return 0
							end
							local bA = bd.readJsonFile(by, nil)
							if type(bA) ~= "table" or #bA == 0 then
								return 0
							end
							local bB = _T
							local bC = 0
							for _, bD in _ip(bA) do
								if type(bz) == "function" and bz(bD) then
									bC += 1
								else
									bB = _F
								end
							end
							if bB then
								_pc(bd.delfile, by)
							end
							return bC
						end
						function bd.getCompatibilityMatrix()
							local by = {
								{ name = "writefile", fn = bd.writefile },
								{ name = "readfile", fn = bd.readfile },
								{ name = "isfile", fn = bd.isfile },
								{ name = "makefolder", fn = bd.makefolder },
								{ name = "delfile", fn = bd.delfile },
								{ name = "listfiles", fn = bd.listfiles },
								{ name = "getcustomasset", fn = bd.getcustomasset },
								{ name = "loadstring", fn = bd.loadstring },
								{ name = "hookmetamethod", fn = bd.hookmetamethod },
								{ name = "hookfunction", fn = bd.hookfunction },
								{ name = "getnamecallmethod", fn = bd.getnamecallmethod },
								{ name = "newcclosure", fn = bd.newcclosure },
								{ name = "checkcaller", fn = bd.checkcaller },
								{ name = "getgc", fn = bd.getgc },
								{ name = "getconnections", fn = bd.getconnections },
								{ name = "getthreadidentity", fn = bd.getthreadidentity },
								{ name = "setthreadidentity", fn = bd.setthreadidentity },
								{ name = "cloneref", fn = br("cloneref") },
								{ name = "gethui", fn = bd.gethui },
								{ name = "setclipboard", fn = bd.setclipboard },
								{ name = "setfpscap", fn = bd.setfpscap },
								{ name = "request", fn = bd.request },
							}
							local bz = 0
							local bA = {}
							local bB = {}
							for _, bC in _ip(by) do
								local ok = type(bC.fn) == "function"
								if ok then
									bz += 1
								else
									_tin(bA, bC.name)
								end
								bB[bC.name] = ok
							end
							local bC
							if bz == #by then
								bC = "Full executor support (" .. _ts(bz) .. "/" .. _ts(#by) .. ")"
							elseif bz >= 14 then
								bC = "Most of the hub works on your executor (" .. _ts(bz) .. "/" .. _ts(#by) .. ")"
							else
								bC = "Limited executor support (" .. _ts(bz) .. "/" .. _ts(#by) .. ")"
							end
							return { passed = bz, total = #by, missing = bA, details = bB, summary = bC }
						end
					end
					do
						local bn = newproxy and newproxy(_F) or {}
						local bo = newproxy and newproxy(_F) or {}
						be.Cache = type(be.Cache) == "table" and be.Cache or {}
						be.Loaders = type(be.Loaders) == "table" and be.Loaders or {}
						be.Fallback = be.Fallback or nil
						function be.Register(bq, br)
							if type(bq) ~= "string" or type(br) ~= "function" then
								return _F
							end
							be.Loaders[bq] = br
							return _T
						end
						function be.Require(bq)
							local br = be.Cache[bq]
							if br ~= nil then
								if br == bn or br == bo then
									return nil
								end
								return br
							end
							local bs = be.Loaders[bq]
							if not bs then
								if type(be.Fallback) == "function" then
									return be.Fallback(bq)
								end
								local bt = type(bq) == "string" and ('"' .. bq .. '"') or _ts(bq)
								error("Tried to require " .. bt .. ", but no such module has been registered")
							end
							be.Cache[bq] = bn
							local bt = bs(be.Require, be.Cache, be, be.Loaders)
							be.Cache[bq] = (bt ~= nil) and bt or bo
							return bt
						end
						function be.ClearCache()
							table.clear(be.Cache)
						end
						function be.ResolveInstancePath(bq)
							if _tf(bq) == "Instance" then
								return bq
							end
							local br = game
							for bs in _ts(bq or ""):gmatch("[^%.]+") do
								if not br then
									return nil
								end
								if bs ~= "game" then
									br = br:FindFirstChild(bs)
								end
							end
							return br
						end
						function be.ElevatedRequire(...)
							local bq = table.pack(...)
							local br = {}
							local bs = _F
							local bt = require
							if type(bt) ~= "function" then
								return nil
							end
							_tks(function()
								if type(bd.setthreadidentity) == "function" then
									_pc(bd.setthreadidentity, 8)
								end
								for i = 1, bq.n do
									local bu = be.ResolveInstancePath(bq[i])
									if _tf(bu) == "Instance" and bu:IsA("ModuleScript") then
										local bw, bx = _pc(bt, bu)
										if bw then
											br[i] = bx
										end
									end
								end
								bs = _T
							end)
							local bu = bd.now()
							while not bs and (bd.now() - bu) < 15 do
								_tkw()
							end
							return table.unpack(br, 1, bq.n)
						end
						function be.RequireGameModule(bq)
							if not aO then
								return nil
							end
							local br = aO
							if type(bq) == "string" then
								for bs in string.gmatch(bq, "[^%.]+") do
									br = br and br:FindFirstChild(bs)
								end
							elseif type(bq) == "table" then
								for _, bs in _ip(bq) do
									br = br and br:FindFirstChild(bs)
								end
							end
							if br and br:IsA("ModuleScript") then
								local ok, bs = _pc(require, br)
								if ok then
									return bs
								end
							end
							return nil
						end
						function bf.CreatePRNG(bq)
							local a = 1103515245
							local c = 12345
							local m = 99999999
							local br = (_tn(bq) or 1) % 2147483648
							local bs = 1
							return function(bt, bu)
								local lo = _tn(bt) or 1
								local hi = _tn(bu) or 100
								local bw = a * br + c
								local bx = bw % m + bs
								bs += 1
								br = bx
								c = bw % 4859 * m % 5781
								if hi <= lo then
									return lo
								end
								return lo + (bx % (hi - lo + 1))
							end
						end
						function bf.FormatDuration(bq)
							local s = _mx(0, _mf(_tn(bq) or 0))
							if s < 60 then
								return _ts(s) .. "s"
							elseif s < 3600 then
								return _sf("%dm %02ds", _mf(s / 60), s % 60)
							end
							return _sf("%dh %02dm", _mf(s / 3600), _mf((s % 3600) / 60))
						end
						function bf.FormatCompactDuration(bq)
							local s = _mx(0, _mf(_tn(bq) or 0))
							if s >= 3600 then
								return _sf("%dh %02dm", _mf(s / 3600), _mf((s % 3600) / 60))
							elseif s >= 60 then
								return _ts(_mf(s / 60)) .. "m"
							end
							return _ts(s) .. "s"
						end
						function bf.FormatUptime(bq, br)
							local bs = _mx(0, _mf(bd.now() - (_tn(bq) or bd.now())))
							local bt = _mf(bs / 3600)
							local bu = _mf((bs % 3600) / 60)
							if br then
								if bt > 0 then
									return _sf("%dh %02dm", bt, bu)
								end
								return _sf("%dm %02ds", bu, bs % 60)
							end
							if bt > 0 then
								return _sf("%dh %dm up", bt, bu)
							elseif bu > 0 then
								return _sf("%dm up", bu)
							end
							return _sf("%ds up", bs)
						end
						function bf.ReadValueBase(bq)
							if _tf(bq) ~= "Instance" or not bq:IsA("ValueBase") then
								return nil
							end
							local br, bs = _pc(function()
								return bq.Value
							end)
							if not br or bs == nil then
								return nil
							end
							if _tf(bs) == "Instance" then
								return bs:GetFullName()
							end
							return _ts(bs):sub(1, 60)
						end
						function bf.FormatValueSummary(bq)
							local tv = _tf(bq)
							if tv == "Instance" then
								return bq:GetFullName()
							elseif tv == "function" then
								return "a function"
							elseif tv == "string" then
								return '"' .. _ts(bq):sub(1, 80) .. '"'
							end
							return _ts(bq):sub(1, 60)
						end
						function bf.InspectValueChildren(bq)
							if _tf(bq) ~= "Instance" then
								return ""
							end
							local br = {}
							for _, bs in _ip(bq:GetChildren()) do
								local bt = bf.ReadValueBase(bs)
								if bt then
									_tin(br, bs.Name .. "=" .. bt)
								end
							end
							return _tcc(br, ", ")
						end
						function bf.AnonymizePlayerNames(bq)
							local br = _ts(bq or "")
							if not aN then
								return br
							end
							for _, bs in _ip(aN:GetPlayers()) do
								for _, bt in _ip({ bs.Name, bs.DisplayName }) do
									if type(bt) == "string" and #bt >= 3 then
										local bu = bt:gsub("[%(%)%.%%%+%-%*%?%[%]%^%$]", "%%%0")
										local bw = (bs == a2) and "me" or "a player"
										br = br:gsub(bu, bw)
									end
								end
							end
							return br
						end
						function bf.ScanGameTree()
							local bq = {}
							local br = 0
							local function bs(bt, bu)
								if bu > 4 or br >= 60 or _tf(bt) ~= "Instance" then
									return
								end
								local bw = bt:GetChildren()
								if #bw > 80 then
									_tin(bq, bt.Name .. ": " .. _ts(#bw) .. " things inside")
									return
								end
								for _, bx in _ip(bw) do
									if bx:IsA("ModuleScript") then
										br += 1
										_tin(bq, bx.Name .. " (module)")
									elseif bx:IsA("Folder") then
										bs(bx, bu + 1)
									end
								end
							end
							if aO then
								bs(aO, 1)
							end
							local bt = {}
							if a1 then
								local bu = a2 and a2.Character
								for _, bw in _ip(a1:GetChildren()) do
									if (bw:IsA("Folder") or bw:IsA("Model")) and bw ~= bu and #bt < 40 then
										if not (aN and aN:GetPlayerFromCharacter(bw)) then
											_tin(bt, bw.Name)
										end
									end
								end
							end
							_tin(bq, "Workspace: " .. _tcc(bt, ", "))
							return _tcc(bq, "\n")
						end
						bf.SeenAnnouncements = type(bf.SeenAnnouncements) == "table" and bf.SeenAnnouncements or {}
						bf.OnceAnnouncements = type(bf.OnceAnnouncements) == "table" and bf.OnceAnnouncements or {}
						function bf.ProcessAnnouncements(bq, br)
							if type(bq) ~= "table" then
								return {}
							end
							local bs = {}
							for _, bt in _ip(bq) do
								if type(bt) == "table" and bt.id then
									local id = bt.id
									local bu = _tn(bt.updated) or 0
									local bw = (type(br) ~= "function") or br(bt)
									if bw then
										local bx = bf.SeenAnnouncements[id]
										if not bx or bx < bu then
											if bt.frequency == "once" then
												local by = bf.OnceAnnouncements[id]
												if not by or by < bu then
													bf.SeenAnnouncements[id] = bu
													bf.OnceAnnouncements[id] = bu
													_tin(bs, bt)
												end
											else
												bf.SeenAnnouncements[id] = bu
												_tin(bs, bt)
											end
										end
									end
								end
							end
							return bs
						end
						local bq = {}
						function bf.canRun(br, bs)
							local bt = bd.now()
							local bu = bq[br] or 0
							if bt - bu >= (bs or 0.1) then
								bq[br] = bt
								return _T
							end
							return _F
						end
						function bf.resetLimiter(br)
							if br then
								bq[br] = nil
							else
								table.clear(bq)
							end
						end
						function bf.wrapSafeCallback(fn, br)
							return function(...)
								if S.Unloaded then
									return
								end
								local bs = table.pack(...)
								local ok, bt = _pc(fn, table.unpack(bs, 1, bs.n))
								if not ok and not S.Unloaded then
									if not _ts(bt):find("zero script stopped", 1, _T) then
										if type(br) == "function" then
											_pc(br, bt)
										end
									end
								end
							end
						end
					end
					do
						local bn = type(a9.Cache) == "table" and a9.Cache or {}
						local bo = type(a9.Aliases) == "table" and a9.Aliases or {}
						local bq = type(a9.CourtCache) == "table" and a9.CourtCache or {
								LastScan = 0,
								Hoops = {},
								Balls = {},
							}
						a9.Cache = bn
						a9.Aliases = bo
						a9.CourtCache = bq
						local function br(bs, bt)
							if _tf(bs) ~= "Instance" then
								return _F
							end
							if bt then
								return bs:IsA(bt)
							end
							return bs:IsA("RemoteEvent")
								or bs:IsA("RemoteFunction")
								or bs:IsA("UnreliableRemoteEvent")
								or bs:IsA("BindableEvent")
						end
						function a9.getSearchRoots()
							local bs = {}
							if aO then
								_tin(bs, aO)
							end
							if a1 then
								_tin(bs, a1)
							end
							if a2 then
								local bt = a2.Character
								if bt then
									_tin(bs, bt)
								end
								local bp = a2:FindFirstChildOfClass("Backpack")
								if bp then
									_tin(bs, bp)
								end
								local pg = a2:FindFirstChildOfClass("PlayerGui")
								if pg then
									_tin(bs, pg)
								end
							end
							return bs
						end
						function a9.findRemote(bs, bt)
							if type(bs) ~= "string" or bs == "" then
								return nil
							end
							local bu = _ts(bt or "ANY") .. "::" .. bs
							local bw = bn[bu]
							if _tf(bw) == "Instance" and bw.Parent then
								return bw
							end
							bn[bu] = nil
							local bx = _slw(bs)
							for _, by in _ip(a9.getSearchRoots()) do
								local bz, bA = _pc(by.GetDescendants, by)
								if bz and type(bA) == "table" then
									for _, bB in _ip(bA) do
										if br(bB, bt) and _slw(bB.Name) == bx then
											bn[bu] = bB
											return bB
										end
									end
								end
							end
							if type(bd.getnilinstances) == "function" then
								local by, bz = _pc(bd.getnilinstances)
								if by and type(bz) == "table" then
									for _, bA in _ip(bz) do
										if br(bA, bt) and _slw(bA.Name) == bx then
											bn[bu] = bA
											return bA
										end
									end
								end
							end
							return nil
						end
						function a9.findRemotesMatching(bs, bt)
							local bu = {}
							local bw = {}
							if type(bs) ~= "table" then
								return bu
							end
							for _, bx in _ip(a9.getSearchRoots()) do
								local by, bz = _pc(bx.GetDescendants, bx)
								if by and type(bz) == "table" then
									for _, bA in _ip(bz) do
										if br(bA, bt) and not bw[bA] then
											local bB = _slw(bA.Name)
											for _, bC in _ip(bs) do
												if bB:find(_slw(bC), 1, _T) then
													bw[bA] = _T
													_tin(bu, bA)
													break
												end
											end
										end
									end
								end
							end
							return bu
						end
						function a9.resolveAliasRemote(bs, bt, bu)
							local bw = bo[bs]
							if _tf(bw) == "Instance" and bw.Parent then
								return bw
							end
							bo[bs] = nil
							for _, bx in _ip(bt) do
								local by = a9.findRemote(bx, bu)
								if by then
									bo[bs] = by
									return by
								end
							end
							local bx = a9.findRemotesMatching(bt, bu)
							if #bx > 0 then
								bo[bs] = bx[1]
								return bx[1]
							end
							return nil
						end
						function a9.listAllRemotes()
							local bs = {}
							local bt = {}
							for _, bu in _ip(a9.getSearchRoots()) do
								local bw, bx = _pc(bu.GetDescendants, bu)
								if bw and type(bx) == "table" then
									for _, by in _ip(bx) do
										if br(by, nil) and not bt[by] then
											bt[by] = _T
											_tin(
												bs,
												{
													name = by.Name,
													className = by.ClassName,
													path = a9.getInstancePath(by),
													instance = by,
												}
											)
										end
									end
								end
							end
							table.sort(bs, function(a, b)
								return a.path < b.path
							end)
							return bs
						end
						function a9.fireServerSafe(bs, ...)
							if _tf(bs) ~= "Instance" then
								return _F, "missing remote"
							end
							if bs:IsA("RemoteEvent") or bs:IsA("UnreliableRemoteEvent") then
								local ok, bt = _pc(bs.FireServer, bs, ...)
								return ok, bt
							elseif bs:IsA("BindableEvent") then
								local ok, bt = _pc(bs.Fire, bs, ...)
								return ok, bt
							end
							return _F, "unsupported class " .. _ts(bs.ClassName)
						end
						function a9.invokeServerSafe(bs, ...)
							if _tf(bs) ~= "Instance" or not bs:IsA("RemoteFunction") then
								return _F, nil
							end
							local ok, bt = _pc(bs.InvokeServer, bs, ...)
							return ok, bt
						end
						function a9.getShootRemote()
							return a9.resolveAliasRemote(
								"Shoot",
								{ "Shoot", "Shot", "ShootBall", "TakeShot", "JumpShot", "Action", "BallAction" }
							)
						end
						function a9.getReleaseRemote()
							return a9.resolveAliasRemote(
								"Release",
								{ "Release", "ReleaseShot", "ShotRelease", "Meter", "MeterTiming", "Shoot", "Shot" }
							)
						end
						function a9.getDribbleRemote()
							return a9.resolveAliasRemote(
								"Dribble",
								{ "Dribble", "Crossover", "BTL", "BehindTheBack", "SpinMove", "Stepback", "AnkleBreaker" }
							)
						end
						function a9.getPassRemote()
							return a9.resolveAliasRemote("Pass", { "Pass", "PassBall", "ThrowPass", "AlleyOop", "Lob" })
						end
						function a9.getStealRemote()
							return a9.resolveAliasRemote("Steal", { "Steal", "Reach", "Swipe", "PokeBall", "Strip" })
						end
						function a9.getGuardRemote()
							return a9.resolveAliasRemote(
								"Guard",
								{ "Guard", "Defense", "Defend", "Contest", "HandsUp", "LockOn" }
							)
						end
						function a9.getBlockRemote()
							return a9.resolveAliasRemote("Block", { "Block", "JumpBlock", "ContestShot", "Swat" })
						end
						function a9.getReboundRemote()
							return a9.resolveAliasRemote("Rebound", { "Rebound", "GrabBall", "PickupBall", "Catch" })
						end
						function a9.getDunkRemote()
							return a9.resolveAliasRemote("Dunk", { "Dunk", "Layup", "Finish", "RimHang", "Slam" })
						end
						function a9.getPumpFakeRemote()
							return a9.resolveAliasRemote("PumpFake", { "PumpFake", "Fake", "CancelShot" })
						end
						function a9.dispatchShotStart(...)
							local bs = a9.getShootRemote()
							if not bs then
								return _F
							end
							if _sl("#", ...) > 0 then
								return a9.fireServerSafe(bs, ...)
							end
							return a9.fireServerSafe(bs, _T)
						end
						function a9.dispatchShotRelease(bs, ...)
							local bt = a9.getReleaseRemote() or a9.getShootRemote()
							if not bt then
								return _F
							end
							if _sl("#", ...) > 0 then
								return a9.fireServerSafe(bt, bs, ...)
							end
							if bs ~= nil then
								return a9.fireServerSafe(bt, bs)
							end
							return a9.fireServerSafe(bt, _F)
						end
						function a9.dispatchDribble(bs, bt)
							local bu = a9.getDribbleRemote()
							if not bu then
								return _F
							end
							if bt ~= nil then
								return a9.fireServerSafe(bu, bs or "Crossover", bt)
							end
							return a9.fireServerSafe(bu, bs or "Crossover")
						end
						function a9.dispatchPass(bs, bt)
							local bu = a9.getPassRemote()
							if not bu then
								return _F
							end
							if bt ~= nil then
								return a9.fireServerSafe(bu, bs, bt)
							end
							return a9.fireServerSafe(bu, bs)
						end
						function a9.dispatchSteal(bs)
							local bt = a9.getStealRemote()
							if not bt then
								return _F
							end
							if bs ~= nil then
								return a9.fireServerSafe(bt, bs)
							end
							return a9.fireServerSafe(bt)
						end
						function a9.dispatchGuard(bs)
							local bt = a9.getGuardRemote()
							if not bt then
								return _F
							end
							return a9.fireServerSafe(bt, bs == _T)
						end
						function a9.dispatchBlock(bs)
							local bt = a9.getBlockRemote()
							if not bt then
								return _F
							end
							if bs ~= nil then
								return a9.fireServerSafe(bt, bs)
							end
							return a9.fireServerSafe(bt)
						end
						function a9.dispatchRebound(bs)
							local bt = a9.getReboundRemote()
							if not bt then
								return _F
							end
							if bs ~= nil then
								return a9.fireServerSafe(bt, bs)
							end
							return a9.fireServerSafe(bt)
						end
						function a9.dispatchDunk(bs, bt)
							local bu = a9.getDunkRemote() or a9.getShootRemote()
							if not bu then
								return _F
							end
							if bt ~= nil then
								return a9.fireServerSafe(bu, bs or "Dunk", bt)
							end
							return a9.fireServerSafe(bu, bs or "Dunk")
						end
						function a9.dispatchPumpFake()
							local bs = a9.getPumpFakeRemote()
							if not bs then
								return _F
							end
							return a9.fireServerSafe(bs)
						end
						function a9.getCharacter(bs)
							local bt = bs or a2
							if _tf(bt) == "Instance" and bt:IsA("Player") then
								return bt.Character
							end
							return nil
						end
						function a9.getRoot(bs)
							local c = bs or a9.getCharacter()
							if _tf(c) ~= "Instance" then
								return nil
							end
							local bt = c:FindFirstChild("HumanoidRootPart")
							if bt and bt:IsA("BasePart") then
								return bt
							end
							if c:IsA("Model") and c.PrimaryPart then
								return c.PrimaryPart
							end
							return c:FindFirstChildWhichIsA("BasePart")
						end
						function a9.getHumanoid(bs)
							local c = bs or a9.getCharacter()
							if _tf(c) ~= "Instance" then
								return nil
							end
							return c:FindFirstChildOfClass("Humanoid")
						end
						function a9.getAnimator(bs)
							local bt = a9.getHumanoid(bs)
							if not bt then
								return nil
							end
							return bt:FindFirstChildOfClass("Animator")
						end
						function a9.getEquippedTool(bs)
							local c = bs or a9.getCharacter()
							if _tf(c) ~= "Instance" then
								return nil
							end
							return c:FindFirstChildOfClass("Tool")
						end
						function a9.getAttributeSafe(bs, bt)
							if _tf(bs) ~= "Instance" or type(bt) ~= "string" then
								return nil
							end
							local ok, bu = _pc(bs.GetAttribute, bs, bt)
							if ok then
								return bu
							end
							return nil
						end
						function a9.setAttributeSafe(bs, bt, bu)
							if _tf(bs) ~= "Instance" or type(bt) ~= "string" then
								return _F
							end
							local ok = _pc(bs.SetAttribute, bs, bt, bu)
							return ok
						end
						function a9.inspectAttributes(bs, bt)
							local bu = {}
							if _tf(bs) ~= "Instance" then
								return bu
							end
							local ok, bw = _pc(bs.GetAttributes, bs)
							if not ok or type(bw) ~= "table" then
								return bu
							end
							local bx = _tn(bt) or 40
							local by = 0
							for k, v in _pr(bw) do
								by += 1
								if by > bx then
									break
								end
								bu[k] = v
							end
							return bu
						end
						function a9.getInstancePath(bs, bt)
							if _tf(bs) ~= "Instance" then
								return _ts(bs)
							end
							local bu = {}
							local bw = bs
							while bw and bw ~= bt do
								_tin(bu, 1, bw.Name .. ":" .. bw.ClassName)
								bw = bw.Parent
							end
							return _tcc(bu, "/")
						end
						function a9.getNpcId(bs)
							if _tf(bs) ~= "Instance" then
								return nil
							end
							return a9.getAttributeSafe(bs, "NpcId")
								or a9.getAttributeSafe(bs, "npcId")
								or a9.getAttributeSafe(bs, "NpcName")
						end
						function a9.resolveWorldPosition(bs)
							local t = _tf(bs)
							if t == "Vector3" then
								return bs
							elseif t == "CFrame" then
								return bs.Position
							elseif t ~= "Instance" then
								return nil
							end
							if bs:IsA("Player") then
								bs = bs.Character
								if not bs then
									return nil
								end
							end
							if bs:IsA("BasePart") then
								return bs.Position
							elseif bs:IsA("Model") then
								local bt, bu = _pc(bs.GetPivot, bs)
								if bt and _tf(bu) == "CFrame" then
									return bu.Position
								end
							elseif bs:IsA("Attachment") then
								return bs.WorldPosition
							end
							local bt = bs:FindFirstChildWhichIsA("BasePart", _T)
							return bt and bt.Position or nil
						end
						function a9.toLocalSpace(bs, bt)
							local bu = a9.resolveWorldPosition(bs)
							if not bu then
								return nil
							end
							if _tf(bt) == "Instance" and bt:IsA("BasePart") then
								return bt.CFrame:PointToObjectSpace(bu)
							end
							return bu
						end
						function a9.refreshCourtObjects(bs)
							local bt = bd.now()
							if not bs and (bt - (bq.LastScan or 0)) < 2.5 then
								return bq
							end
							bq.LastScan = bt
							local bu = {}
							local bw = {}
							local bx = {}
							local by = {}
							if a1 then
								local bz, bA = _pc(a1.GetDescendants, a1)
								if bz and type(bA) == "table" then
									for _, bB in _ip(bA) do
										local bC = _slw(bB.Name)
										if (bB:IsA("BasePart") or bB:IsA("Model")) and not bx[bB] then
											if
												bC == "rim"
												or bC == "hoop"
												or bC == "goal"
												or bC == "basket"
												or bC:find("rim", 1, _T)
												or bC:find("hoop", 1, _T)
											then
												local bD = a9.resolveWorldPosition(bB)
												if bD then
													bx[bB] = _T
													_tin(bu, { instance = bB, position = bD, name = bB.Name })
												end
											end
										end
										if (bB:IsA("BasePart") or bB:IsA("Model") or bB:IsA("Tool")) and not by[bB] then
											if
												bC == "ball"
												or bC == "basketball"
												or bC:find("basketball", 1, _T)
												or a9.getAttributeSafe(bB, "IsBall") == _T
											then
												local bD = a9.resolveWorldPosition(bB)
												if bD then
													by[bB] = _T
													_tin(bw, { instance = bB, position = bD, name = bB.Name })
												end
											end
										end
									end
								end
							end
							bq.Hoops = bu
							bq.Balls = bw
							return bq
						end
						function a9.findBasketballs()
							return a9.refreshCourtObjects(_F).Balls
						end
						function a9.findHoops()
							return a9.refreshCourtObjects(_F).Hoops
						end
						function a9.getNearestHoop(bs)
							local bt = bs
							if not bt then
								local bu = a9.getRoot()
								bt = bu and bu.Position or nil
							end
							if not bt then
								return nil, math.huge
							end
							local bu = a9.findHoops()
							local bw = nil
							local bx = math.huge
							for _, by in _ip(bu) do
								local p = a9.resolveWorldPosition(by.instance) or by.position
								if p then
									local d = (p - bt).Magnitude
									if d < bx then
										bx = d
										bw = by.instance
									end
								end
							end
							return bw, bx
						end
						function a9.getNearestBall(bs)
							local bt = bs
							if not bt then
								local bu = a9.getRoot()
								bt = bu and bu.Position or nil
							end
							if not bt then
								return nil, math.huge
							end
							local bu = a9.findBasketballs()
							local bw = nil
							local bx = math.huge
							for _, by in _ip(bu) do
								if by.instance and by.instance.Parent then
									local p = a9.resolveWorldPosition(by.instance)
									if p then
										local d = (p - bt).Magnitude
										if d < bx then
											bx = d
											bw = by.instance
										end
									end
								end
							end
							return bw, bx
						end
						function a9.hasBallPossession(bs)
							local bt = bs or a2
							if not bt then
								return _F
							end
							local bu = bt.Character
							for _, bw in _ip({ "HasBall", "Possession", "WithBall", "HoldingBall" }) do
								if a9.getAttributeSafe(bt, bw) == _T then
									return _T
								end
								if bu and a9.getAttributeSafe(bu, bw) == _T then
									return _T
								end
							end
							if bu then
								for _, bw in _ip(bu:GetChildren()) do
									local bx = _slw(bw.Name)
									if
										(bw:IsA("Tool") or bw:IsA("Model") or bw:IsA("BasePart"))
										and (bx:find("ball", 1, _T) or a9.getAttributeSafe(bw, "IsBall") == _T)
									then
										return _T
									end
								end
							end
							return _F
						end
						function a9.findNearestOpponent(bs)
							local bt = a9.getRoot()
							if not bt or not aN then
								return nil, math.huge
							end
							local bu = nil
							local bw = _tn(bs) or math.huge
							for _, bx in _ip(aN:GetPlayers()) do
								if bx ~= a2 then
									local ch = bx.Character
									local by = ch and ch:FindFirstChildOfClass("Humanoid")
									local bz = ch and ch:FindFirstChild("HumanoidRootPart")
									if bz and by and by.Health > 0 then
										local d = (bz.Position - bt.Position).Magnitude
										if d < bw then
											bw = d
											bu = bx
										end
									end
								end
							end
							return bu, bw
						end
						function a9.findNearestTeammate(bs)
							local bt = a9.getRoot()
							if not bt or not aN then
								return nil, math.huge
							end
							local bu = a2 and a2.Team
							local bw = nil
							local bx = _tn(bs) or math.huge
							for _, by in _ip(aN:GetPlayers()) do
								if by ~= a2 and (bu == nil or by.Team == bu) then
									local ch = by.Character
									local bz = ch and ch:FindFirstChildOfClass("Humanoid")
									local bA = ch and ch:FindFirstChild("HumanoidRootPart")
									if bA and bz and bz.Health > 0 then
										local d = (bA.Position - bt.Position).Magnitude
										if d < bx then
											bx = d
											bw = by
										end
									end
								end
							end
							return bw, bx
						end
						function a9.fireProximityPromptSafe(bs)
							if _tf(bs) ~= "Instance" or type(bd.fireproximityprompt) ~= "function" then
								return _F
							end
							local bt = bs:IsA("ProximityPrompt") and bs
								or bs:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not bt then
								return _F
							end
							local ok = _pc(bd.fireproximityprompt, bt)
							return ok
						end
						function a9.fireTouchInterestSafe(bs)
							local bt = a9.getRoot()
							if not bt or _tf(bs) ~= "Instance" or type(bd.firetouchinterest) ~= "function" then
								return _F
							end
							local bu = bs:IsA("BasePart") and bs or bs:FindFirstChildWhichIsA("BasePart", _T)
							if not bu then
								return _F
							end
							local bw = _pc(bd.firetouchinterest, bt, bu, 0)
							_tkw()
							local bx = _pc(bd.firetouchinterest, bt, bu, 1)
							return bw and bx
						end
						function a9.fireClickDetectorSafe(bs)
							if _tf(bs) ~= "Instance" or type(bd.fireclickdetector) ~= "function" then
								return _F
							end
							local cd = bs:IsA("ClickDetector") and bs or bs:FindFirstChildWhichIsA("ClickDetector", _T)
							if not cd then
								return _F
							end
							return _pc(bd.fireclickdetector, cd)
						end
						function a9.interactTarget(bs)
							if a9.fireProximityPromptSafe(bs) then
								return _T
							end
							if a9.fireClickDetectorSafe(bs) then
								return _T
							end
							return a9.fireTouchInterestSafe(bs)
						end
					end
					do
						local bn = S.Hooks
						bn.Originals = type(bn.Originals) == "table" and bn.Originals or {}
						bn.Installed = type(bn.Installed) == "table" and bn.Installed or {}
						bn.SendHooks = type(bn.SendHooks) == "table" and bn.SendHooks or {}
						bn.BlockedRemotes = type(bn.BlockedRemotes) == "table" and bn.BlockedRemotes or {}
						bn.TrafficLog = type(bn.TrafficLog) == "table" and bn.TrafficLog or {}
						bn.DisabledConnections = type(bn.DisabledConnections) == "table" and bn.DisabledConnections
							or {}
						bn.ErrorConnections = type(bn.ErrorConnections) == "table" and bn.ErrorConnections or {}
						bn.HookedFunctions = type(bn.HookedFunctions) == "table" and bn.HookedFunctions or {}
						bn.GCShotTables = type(bn.GCShotTables) == "table" and bn.GCShotTables or {}
						bn.NamecallActive = bn.NamecallActive or _F
						bn.KickBlockedCount = bn.KickBlockedCount or 0
						bn.ReleaseBlockedCount = bn.ReleaseBlockedCount or 0
						bn.CurrentTool = bn.CurrentTool or nil
						bn.RakNetHooked = bn.RakNetHooked or _F
						bn.RakNetSendFn = bn.RakNetSendFn or nil
						a_.State = bn
						function a_.addSendHook(id, fn)
							if type(id) ~= "string" or type(fn) ~= "function" then
								return _F
							end
							bn.SendHooks[id] = fn
							return _T
						end
						function a_.removeSendHook(id)
							if type(id) ~= "string" then
								return _F
							end
							bn.SendHooks[id] = nil
							return _T
						end
						function a_.setRemoteBlocked(bo, bq)
							if type(bo) ~= "string" then
								return
							end
							bn.BlockedRemotes[_slw(bo)] = bq and _T or nil
						end
						function a_.getTrafficLog()
							return bn.TrafficLog
						end
						function a_.clearTrafficLog()
							table.clear(bn.TrafficLog)
						end
						function a_.installNamecallHook()
							if bn.Installed.Namecall or aH.OldNamecall then
								bn.NamecallActive = _T
								bn.Installed.Namecall = _T
								return _T
							end
							if type(bd.hookmetamethod) ~= "function" or type(bd.getnamecallmethod) ~= "function" then
								return _F, "Executor missing hookmetamethod/getnamecallmethod"
							end
							bn.NamecallActive = _T
							local bo = nil
							local bq = bd.newcclosure(function(self, ...)
								if bn.NamecallActive and _tf(self) == "Instance" then
									local br, bs = _pc(bd.getnamecallmethod)
									local bt = br and _ts(bs or "") or ""
									local bu = _slw(bt)
									if
										(aJ("AntiKick", _F) or aH.AntiKickActive)
										and self == a2
										and not bd.checkcaller()
									then
										if bu == "kick" then
											bn.KickBlockedCount += 1
											bd.notifyDeferred(
												"Blocked a kick (" .. _ts(bn.KickBlockedCount) .. ")",
												3,
												"Anti Kick",
												"Info"
											)
											return nil
										end
									end
									if
										(bu == "fireserver" or bu == "invokeserver")
										and (
											self:IsA("RemoteEvent")
											or self:IsA("RemoteFunction")
											or self:IsA("UnreliableRemoteEvent")
										)
									then
										local bw = self.Name
										local bx = _slw(bw)
										if
											(aJ("MeterTimingBlock", _F) or aH.ReleaseHookActive)
											and bu == "fireserver"
										then
											local by = _sl(1, ...)
											if
												(by == _F or by == "Early")
												and (
													bx:find("shoot", 1, _T)
													or bx:find("meter", 1, _T)
													or bx:find("release", 1, _T)
													or bx:find("shot", 1, _T)
												)
											then
												bn.ReleaseBlockedCount += 1
												return nil
											end
										end
										if bn.BlockedRemotes[bx] and not bd.checkcaller() then
											return nil
										end
										if aJ("NetSpy", _F) and not bd.checkcaller() then
											_tin(
												bn.TrafficLog,
												{ t = bd.now(), remote = bw, method = bt, args = table.pack(...) }
											)
											if #bn.TrafficLog > 120 then
												_trm(bn.TrafficLog, 1)
											end
										end
										for _, by in _pr(bn.SendHooks) do
											if type(by) == "function" then
												local bz, bA = _pc(by, self, bt, ...)
												if bz and bA == _F then
													return nil
												end
											end
										end
									end
								end
								if bo then
									return bo(self, ...)
								end
								return nil
							end)
							local br, bs = _pc(bd.hookmetamethod, game, "__namecall", bq)
							if not br or type(bs) ~= "function" then
								bn.NamecallActive = _F
								return _F, _ts(bs)
							end
							bo = bs
							bn.Originals.Namecall = bs
							bn.Installed.Namecall = _T
							aH.OldNamecall = bs
							return _T
						end
						function a_.restoreNamecallHook()
							bn.NamecallActive = _F
							if type(bn.Originals.Namecall) == "function" and type(bd.hookmetamethod) == "function" then
								_pc(bd.hookmetamethod, game, "__namecall", bn.Originals.Namecall)
							end
							bn.Originals.Namecall = nil
							bn.Installed.Namecall = _F
							aH.OldNamecall = nil
						end
						function a_.disableErrorConnections()
							if not aZ or type(bd.getconnections) ~= "function" then
								return 0
							end
							local bo, bq = _pc(function()
								return aZ.Error
							end)
							if not bo or not bq then
								return 0
							end
							local br, bs = _pc(bd.getconnections, bq)
							if not br or type(bs) ~= "table" then
								return 0
							end
							local bt = 0
							for _, bu in _ip(bs) do
								if bu then
									local bw = _F
									if type(bu.Disable) == "function" then
										local bx = _pc(bu.Disable, bu)
										if bx then
											_tin(bn.ErrorConnections, bu)
											bw = _T
										end
									elseif type(bu.Disconnect) == "function" then
										local bx = _pc(bu.Disconnect, bu)
										if bx then
											bw = _T
										end
									end
									if bw then
										bt += 1
									end
								end
							end
							return bt
						end
						function a_.restoreErrorConnections()
							for _, bo in _ip(bn.ErrorConnections) do
								if bo and type(bo.Enable) == "function" then
									_pc(bo.Enable, bo)
								end
							end
							table.clear(bn.ErrorConnections)
						end
						function a_.disableIdleConnections()
							if not a2 or not a2.Idled or type(bd.getconnections) ~= "function" then
								return 0
							end
							local bo = 0
							local bq, br = _pc(bd.getconnections, a2.Idled)
							if bq and type(br) == "table" then
								for _, bs in _ip(br) do
									if bs and type(bs.Disable) == "function" then
										local bt = _pc(bs.Disable, bs)
										if bt then
											_tin(bn.DisabledConnections, bs)
											bo += 1
										end
									end
								end
							end
							return bo
						end
						function a_.restoreDisabledConnections()
							for _, bo in _ip(bn.DisabledConnections) do
								if bo and type(bo.Enable) == "function" then
									_pc(bo.Enable, bo)
								end
							end
							table.clear(bn.DisabledConnections)
						end
						function a_.scanGCTables(bo)
							local bq = {}
							if type(bo) ~= "function" then
								return bq
							end
							if type(bd.filtergc) == "function" then
								local br, bs = _pc(bd.filtergc, "table", {})
								if br and type(bs) == "table" then
									for _, bt in _ip(bs) do
										if type(bt) == "table" then
											local bu, bw = _pc(bo, bt)
											if bu and bw then
												_tin(bq, bt)
											end
										end
									end
									return bq
								end
							end
							if type(bd.getgc) == "function" then
								local br, bs = _pc(bd.getgc, _T)
								if br and type(bs) == "table" then
									for _, bt in _ip(bs) do
										if type(bt) == "table" then
											local bu, bw = _pc(bo, bt)
											if bu and bw then
												_tin(bq, bt)
											end
										end
									end
								end
							end
							return bq
						end
						function a_.scanGCFunctions(bo)
							local bq = {}
							if type(bo) ~= "string" then
								return bq
							end
							if type(bd.getgc) ~= "function" or type(bd.getconstants) ~= "function" then
								return bq
							end
							local br, bs = _pc(bd.getgc, _F)
							if not br or type(bs) ~= "table" then
								return bq
							end
							for _, fn in _ip(bs) do
								if type(fn) == "function" and bd.islclosure(fn) then
									local bt, bu = _pc(bd.getconstants, fn)
									if bt and type(bu) == "table" then
										for _, c in _pr(bu) do
											if c == bo then
												_tin(bq, fn)
												break
											end
										end
									end
								end
							end
							return bq
						end
						function a_.scanBasketballGCTables()
							local bo = a_.scanGCTables(function(bq)
								if
									_rg(bq, "MeterTiming") ~= nil
									or _rg(bq, "GreenWindow") ~= nil
									or _rg(bq, "ShotSpeed") ~= nil
									or _rg(bq, "ReleaseWindow") ~= nil
								then
									return _T
								end
								if
									_rg(bq, "ShotMeter") ~= nil
									or _rg(bq, "DunkRange") ~= nil
									or _rg(bq, "StaminaDrain") ~= nil
								then
									return _T
								end
								return _F
							end)
							bn.GCShotTables = bo
							return bo
						end
						function a_.hookFunctionSafe(bo, bq, br)
							if type(bo) ~= "string" or type(bq) ~= "function" or type(br) ~= "function" then
								return _F, "invalid arguments"
							end
							if bn.HookedFunctions[bo] then
								return _T
							end
							if type(bd.hookfunction) ~= "function" then
								return _F, "Executor missing hookfunction"
							end
							local ok, bs = _pc(bd.hookfunction, bq, bd.newcclosure(br))
							if ok and type(bs) == "function" then
								bn.HookedFunctions[bo] = { target = bq, original = bs }
								return _T, bs
							end
							return _F, _ts(bs)
						end
						function a_.restoreFunctionSafe(bo)
							local bq = bn.HookedFunctions[bo]
							if type(bq) ~= "table" then
								return _F
							end
							if type(bd.restorefunction) == "function" and type(bq.target) == "function" then
								_pc(bd.restorefunction, bq.target)
							elseif
								type(bd.hookfunction) == "function"
								and type(bq.target) == "function"
								and type(bq.original) == "function"
							then
								_pc(bd.hookfunction, bq.target, bq.original)
							end
							bn.HookedFunctions[bo] = nil
							return _T
						end
						function a_.setRakNetDesync(bo)
							local rk = bd.resolveExec("raknet")
							if type(rk) ~= "table" then
								if bo then
									aF.RakNetDesync = _F
									bd.notify("RakNet Desync", "RakNet not found on this executor", 3, "Warning")
									if
										type(aC) == "table"
										and type(aC.Options) == "table"
										and type(aC.Options.RakNetDesync) == "table"
										and type(aC.Options.RakNetDesync.SetValue) == "function"
									then
										_pc(aC.Options.RakNetDesync.SetValue, aC.Options.RakNetDesync, _F)
									end
								end
								bn.RakNetHooked = _F
								aH.RakNetHooked = _F
								return _F
							end
							if bo and not bn.RakNetHooked then
								if type(bn.RakNetSendFn) ~= "function" then
									bn.RakNetSendFn = function()
										return _F
									end
								end
								if type(rk.add_send_hook) == "function" then
									local bq = _pc(rk.add_send_hook, bn.RakNetSendFn)
									if bq then
										bn.RakNetHooked = _T
										aH.RakNetHooked = _T
										aH.RakNetSendFn = bn.RakNetSendFn
										return _T
									end
								end
							elseif not bo and bn.RakNetHooked then
								if type(rk.remove_send_hook) == "function" and type(bn.RakNetSendFn) == "function" then
									_pc(rk.remove_send_hook, bn.RakNetSendFn)
								end
								bn.RakNetHooked = _F
								aH.RakNetHooked = _F
								return _T
							end
							return _F
						end
						function a_.bindToolWatcher(bo)
							aK("Mod01_ToolAdded")
							aK("Mod01_ToolRemoved")
							bn.CurrentTool = nil
							if _tf(bo) ~= "Instance" then
								return
							end
							local bq = bo:FindFirstChildOfClass("Tool")
							if bq then
								bn.CurrentTool = bq.Name
							end
							bm(
								"Mod01_ToolAdded",
								bo.ChildAdded:Connect(function(br)
									if br:IsA("Tool") then
										bn.CurrentTool = br.Name
									end
								end)
							)
							bm(
								"Mod01_ToolRemoved",
								bo.ChildRemoved:Connect(function(br)
									if br:IsA("Tool") and bn.CurrentTool == br.Name then
										bn.CurrentTool = nil
									end
								end)
							)
						end
						function a_.bindLocalCharacterLifecycle(bo)
							aK("Mod01_CharAdded")
							aK("Mod01_CharPartAdded")
							if not a2 then
								return
							end
							local function bq(br)
								if _tf(br) ~= "Instance" then
									return
								end
								a_.bindToolWatcher(br)
								aK("Mod01_CharPartAdded")
								bm(
									"Mod01_CharPartAdded",
									br.ChildAdded:Connect(function(bs)
										if
											a2.Character == br and (bs.Name == "HumanoidRootPart" or bs:IsA("Humanoid"))
										then
											if type(bo) == "function" then
												task.defer(bo, br)
											end
											if type(ba.attachWatchers) == "function" and aJ("AutoRelease", _F) then
												task.defer(ba.attachWatchers)
											end
										end
									end)
								)
								_tks(function()
									local bs = br:FindFirstChildOfClass("Humanoid") or br:WaitForChild("Humanoid", 5)
									if bs and aJ("AutoRelease", _F) and type(ba.attachWatchers) == "function" then
										ba.attachWatchers()
									end
									if type(bo) == "function" then
										bo(br)
									end
								end)
							end
							if a2.Character then
								bq(a2.Character)
							end
							bm("Mod01_CharAdded", a2.CharacterAdded:Connect(bq))
						end
						function a_.uninstallAll()
							a_.setRakNetDesync(_F)
							a_.restoreDisabledConnections()
							a_.restoreErrorConnections()
							for bo in _pr(bn.HookedFunctions) do
								a_.restoreFunctionSafe(bo)
							end
							a_.restoreNamecallHook()
							table.clear(bn.SendHooks)
							table.clear(bn.BlockedRemotes)
							table.clear(bn.GCShotTables)
						end
					end
					do
						local bn = {
							LastReleaseAt = 0,
							LastMeterVal = nil,
							LastMeterTime = 0,
							MeterRatePerSec = 0,
							SmoothedPingMs = 0,
							LastPingSample = 0,
							LastActionAt = {},
							WatchedNodes = {},
							WatcherConns = {},
							LastReleaseInfo = nil,
							ActiveMeterSource = "None",
						}
						local bo = {
							JumpShot = { baseThreshold = 98.0, minWindow = 95.0, maxWindow = 101.0, pingScale = 0.045 },
							Fadeaway = { baseThreshold = 97.0, minWindow = 94.0, maxWindow = 100.5, pingScale = 0.050 },
							Stepback = { baseThreshold = 97.5, minWindow = 94.5, maxWindow = 100.5, pingScale = 0.048 },
							CatchAndShoot = { baseThreshold = 98.5, minWindow = 95.5, maxWindow = 101.0, pingScale = 0.042 },
							Dunk = { baseThreshold = 96.0, minWindow = 92.5, maxWindow = 100.0, pingScale = 0.055 },
							Layup = { baseThreshold = 96.5, minWindow = 93.0, maxWindow = 100.0, pingScale = 0.052 },
							FreeThrow = { baseThreshold = 99.0, minWindow = 96.5, maxWindow = 101.0, pingScale = 0.035 },
							Custom = { baseThreshold = 98.0, minWindow = 70.0, maxWindow = 105.0, pingScale = 0.045 },
						}
						ba.State = bn
						ba.TimingProfiles = bo
						local bq = { "MeterTiming", "ShotMeter", "Meter", "Charge", "Power", "ReleaseTiming" }
						local br = { "TargetTiming", "GreenTiming", "PerfectTiming", "SweetSpot" }
						function ba.getPingMs()
							local bs = bd.now()
							if bs - bn.LastPingSample < 0.25 and bn.SmoothedPingMs > 0 then
								return bn.SmoothedPingMs
							end
							bn.LastPingSample = bs
							local bt = nil
							if aX then
								local bu, bw = _pc(aX.FindFirstChild, aX, "Network")
								if bu and bw then
									local bx = bw:FindFirstChild("ServerStatsItem")
									if bx then
										local dp = bx:FindFirstChild("Data Ping")
										if dp and type(dp.GetValue) == "function" then
											local by, bz = _pc(dp.GetValue, dp)
											if by and type(bz) == "number" then
												bt = bz
											end
										end
									end
								end
							end
							if bt == nil and a2 and type(a2.GetNetworkPing) == "function" then
								local bu, bw = _pc(a2.GetNetworkPing, a2)
								if bu and type(bw) == "number" then
									bt = bw * 1000
								end
							end
							if type(bt) == "number" and bt >= 0 and bt < 2000 then
								if bn.SmoothedPingMs <= 0 then
									bn.SmoothedPingMs = bt
								else
									bn.SmoothedPingMs = bn.SmoothedPingMs * 0.75 + bt * 0.25
								end
							end
							return bn.SmoothedPingMs
						end
						function ba.getProfileConfig(bs)
							local bt = type(bs) == "string" and bs or _ts(aJ("ShotProfile", "JumpShot"))
							return bo[bt] or bo.JumpShot, bt
						end
						function ba.computeEffectiveThreshold(bs)
							local bt, bu = ba.getProfileConfig()
							local bw = _tn(aJ("ReleaseThreshold", bt.baseThreshold)) or bt.baseThreshold
							if bu ~= "Custom" then
								bw = bt.baseThreshold
							end
							if type(bs) == "number" and bs > 0 and bs <= 120 then
								bw = bs
							end
							local bx = _tn(aJ("TimingOffset", 0)) or 0
							local by = 0
							if aJ("PingCompensation", _T) then
								local bz = ba.getPingMs()
								local bA = _tn(aJ("PingScale", bt.pingScale)) or bt.pingScale
								by = _mc(bz * bA, 0, 14)
							end
							return _mc(bw + bx - by, 60, 105), bu
						end
						function ba.readAttributeMeterOnNode(bs)
							if _tf(bs) ~= "Instance" then
								return nil, nil
							end
							local bt = nil
							for _, bu in _ip(bq) do
								local v = a9.getAttributeSafe(bs, bu)
								if type(v) == "number" then
									bt = v
									break
								end
							end
							if bt == nil then
								return nil, nil
							end
							local bu = nil
							for _, bw in _ip(br) do
								local tv = a9.getAttributeSafe(bs, bw)
								if type(tv) == "number" then
									bu = tv
									break
								end
							end
							return bt, bu
						end
						function ba.readGuiMeterValue()
							if not a2 then
								return nil, nil
							end
							local pg = a2:FindFirstChildOfClass("PlayerGui")
							if not pg then
								return nil, nil
							end
							local bs, bt = _pc(pg.GetDescendants, pg)
							if not bs or type(bt) ~= "table" then
								return nil, nil
							end
							for _, bu in _ip(bt) do
								if bu:IsA("GuiObject") and bu.Visible then
									local bw = _slw(bu.Name)
									if
										bw:find("meter", 1, _T)
										or bw:find("shotbar", 1, _T)
										or bw:find("timing", 1, _T)
									then
										local bx, by = ba.readAttributeMeterOnNode(bu)
										if type(bx) == "number" then
											return bx, by
										end
										local bz = bu:FindFirstChild("Fill")
											or bu:FindFirstChild("Bar")
											or bu:FindFirstChild("Progress")
										if bz and bz:IsA("GuiObject") and bz.Visible then
											local bA = 0
											if bu.AbsoluteSize.Y > bu.AbsoluteSize.X and bu.AbsoluteSize.Y > 0 then
												bA = bz.AbsoluteSize.Y / bu.AbsoluteSize.Y
											elseif bu.AbsoluteSize.X > 0 then
												bA = bz.AbsoluteSize.X / bu.AbsoluteSize.X
											else
												bA = _mx(bz.Size.X.Scale, bz.Size.Y.Scale)
											end
											if bA > 0.01 and bA <= 1.2 then
												local bB = bu:FindFirstChild("GreenZone")
													or bu:FindFirstChild("SweetSpot")
													or bu:FindFirstChild("Green")
												local bC = nil
												if bB and bB:IsA("GuiObject") then
													if
														bu.AbsoluteSize.Y > bu.AbsoluteSize.X
														and bu.AbsoluteSize.Y > 0
													then
														local bD = (bB.AbsolutePosition.Y + bB.AbsoluteSize.Y * 0.5)
															- bu.AbsolutePosition.Y
														bC = _mc((1 - (bD / bu.AbsoluteSize.Y)) * 100, 70, 102)
													elseif bu.AbsoluteSize.X > 0 then
														local bD = (bB.AbsolutePosition.X + bB.AbsoluteSize.X * 0.5)
															- bu.AbsolutePosition.X
														bC = _mc((bD / bu.AbsoluteSize.X) * 100, 70, 102)
													end
												end
												return _mc(bA * 100, 0, 110), bC
											end
										end
									elseif
										bu:IsA("TextLabel") and (bw:find("meter", 1, _T) or bw:find("timing", 1, _T))
									then
										local bx = _tn(_ts(bu.Text):match("(%d+%.?%d*)"))
										if bx and bx >= 0 and bx <= 110 then
											return bx, nil
										end
									end
								end
							end
							return nil, nil
						end
						function ba.sampleActiveMeter()
							if a2 then
								local v, t = ba.readAttributeMeterOnNode(a2)
								if type(v) == "number" then
									bn.ActiveMeterSource = "LocalPlayerAttribute"
									return v, t
								end
							end
							local bs = a9.getCharacter()
							if bs then
								local v, t = ba.readAttributeMeterOnNode(bs)
								if type(v) == "number" then
									bn.ActiveMeterSource = "CharacterAttribute"
									return v, t
								end
								local bt = a9.getEquippedTool(bs)
								if bt then
									local tv, tt = ba.readAttributeMeterOnNode(bt)
									if type(tv) == "number" then
										bn.ActiveMeterSource = "ToolAttribute"
										return tv, tt
									end
								end
								for bu in _pr(bn.WatchedNodes) do
									if _tf(bu) == "Instance" and bu.Parent then
										local nv, nt = ba.readAttributeMeterOnNode(bu)
										if type(nv) == "number" then
											bn.ActiveMeterSource = "WatchedNode:" .. bu.Name
											return nv, nt
										end
									else
										bn.WatchedNodes[bu] = nil
									end
								end
							end
							if aJ("GuiMeterReader", _T) then
								local gv, gt = ba.readGuiMeterValue()
								if type(gv) == "number" then
									bn.ActiveMeterSource = "PlayerGui"
									return gv, gt
								end
							end
							bn.ActiveMeterSource = "None"
							return nil, nil
						end
						function ba.triggerShotRelease(bs, bt, bu)
							local bw = bd.now()
							if bw - bn.LastReleaseAt < 0.22 then
								return _F
							end
							bn.LastReleaseAt = bw
							aH.LastAutoReleaseAt = bw
							aI("Basketball:AutoRelease", function()
								if aR then
									_pc(aR.SendKeyEvent, aR, _F, Enum.KeyCode.E, _F, game)
									if aQ and aQ:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
										_pc(aR.SendMouseButtonEvent, aR, 0, 0, 0, _F, game, 0)
									end
								end
								if type(bd.keyrelease) == "function" then
									_pc(bd.keyrelease, 0x45)
								end
								if type(bd.mouse1release) == "function" then
									_pc(bd.mouse1release)
								end
								if aJ("AutoReleaseRemote", _F) then
									a9.dispatchShotRelease(bs or bt)
								end
							end)
							bn.LastReleaseInfo = {
								meter = bs,
								threshold = bt,
								profile = bu,
								pingMs = ba.getPingMs(),
								source = bn.ActiveMeterSource,
								at = bw,
							}
							return _T
						end
						function ba.evaluateMeterTick(dt)
							if not aJ("AutoRelease", _F) then
								return _F
							end
							local bs, bt = ba.sampleActiveMeter()
							if type(bs) ~= "number" or bs <= 0 then
								bn.LastMeterVal = nil
								bn.MeterRatePerSec = 0
								return _F
							end
							local bu = bd.now()
							if type(bn.LastMeterVal) == "number" and bu > bn.LastMeterTime then
								local bw = bu - bn.LastMeterTime
								if bw > 0.001 and bw < 0.5 then
									local bx = (bs - bn.LastMeterVal) / bw
									bn.MeterRatePerSec = bn.MeterRatePerSec * 0.5 + bx * 0.5
								end
							end
							bn.LastMeterVal = bs
							bn.LastMeterTime = bu
							local bw, bx = ba.computeEffectiveThreshold(bt)
							local by = 0
							if bn.MeterRatePerSec > 0 then
								local bz = _mc(_tn(dt) or (1 / 60), 0.004, 0.05)
								by = bn.MeterRatePerSec * bz * 0.5
							end
							if (bs + by) >= bw then
								return ba.triggerShotRelease(bs, bw, bx)
							end
							return _F
						end
						function ba.detachWatchers()
							for _, bs in _ip(bn.WatcherConns) do
								if bs and type(bs.Disconnect) == "function" then
									_pc(bs.Disconnect, bs)
								end
							end
							table.clear(bn.WatcherConns)
							table.clear(bn.WatchedNodes)
							aK("Mod01_AutoReleaseLP")
							aK("Mod01_AutoReleaseDesc")
						end
						function ba.attachWatchers()
							ba.detachWatchers()
							if not aJ("AutoRelease", _F) then
								return
							end
							local function bs(bt)
								if _tf(bt) ~= "Instance" or bn.WatchedNodes[bt] then
									return
								end
								local bu = _F
								for _, bw in _ip(bq) do
									if a9.getAttributeSafe(bt, bw) ~= nil then
										bu = _T
										local bx, by = _pc(bt.GetAttributeChangedSignal, bt, bw)
										if bx and by then
											local c = by:Connect(function()
												if aJ("AutoRelease", _F) then
													ba.evaluateMeterTick(1 / 60)
												end
											end)
											_tin(bn.WatcherConns, c)
										end
									end
								end
								if bu then
									bn.WatchedNodes[bt] = _T
								end
							end
							if a2 then
								bs(a2)
								local bt, bu = _pc(a2.GetAttributeChangedSignal, a2, "MeterTiming")
								if bt and bu then
									bm(
										"Mod01_AutoReleaseLP",
										bu:Connect(function()
											if aJ("AutoRelease", _F) then
												ba.evaluateMeterTick(1 / 60)
											end
										end)
									)
								end
							end
							local bt = a9.getCharacter()
							if bt then
								bs(bt)
								for _, bu in _ip(bt:GetDescendants()) do
									bs(bu)
								end
								bm(
									"Mod01_AutoReleaseDesc",
									bt.DescendantAdded:Connect(function(bu)
										if aJ("AutoRelease", _F) then
											bs(bu)
										end
									end)
								)
							end
						end
						function ba.applyInfiniteStamina()
							if not aJ("InfStamina", _F) then
								return
							end
							if a2 then
								if a9.getAttributeSafe(a2, "Stamina") ~= nil then
									a9.setAttributeSafe(a2, "Stamina", 100)
								end
								local bs = a2:FindFirstChild("Stamina")
								if bs and bs:IsA("NumberValue") then
									bs.Value = 100
								end
							end
							local bs = a9.getCharacter()
							if bs then
								if a9.getAttributeSafe(bs, "Stamina") ~= nil then
									a9.setAttributeSafe(bs, "Stamina", 100)
								end
								local bt = bs:FindFirstChild("Stamina")
								if bt and bt:IsA("NumberValue") then
									bt.Value = 100
								end
							end
						end
						function ba.applyAnimationControls()
							local bs = a9.getAnimator()
							if not bs then
								return
							end
							if aJ("NoAnims", _F) then
								for _, bt in _ip(bs:GetPlayingAnimationTracks()) do
									_pc(function()
										bt:Stop(0)
									end)
								end
								return
							end
							if aJ("AnimSpeed", _F) then
								local bt = _tn(aJ("AnimSpeedValue", aJ("AnimSpeedSlider", 1.5))) or 1.5
								for _, bu in _ip(bs:GetPlayingAnimationTracks()) do
									_pc(bu.AdjustSpeed, bu, bt)
								end
							end
						end
						local function bs(bt, cd)
							local bu = bd.now()
							local bw = bn.LastActionAt[bt] or 0
							if bu - bw >= cd then
								bn.LastActionAt[bt] = bu
								return _T
							end
							return _F
						end
						function ba.performDribbleMove(bt)
							if not a9.hasBallPossession(a2) then
								return _F
							end
							local bu = type(bt) == "string" and bt or _ts(aJ("DribbleMove", "Crossover"))
							return a9.dispatchDribble(bu)
						end
						function ba.performAutoPass()
							if not a9.hasBallPossession(a2) then
								return _F
							end
							local bt = _ts(aJ("PassTarget", ""))
							local bu = nil
							if bt ~= "" and bt ~= "--" and aN then
								bu = aN:FindFirstChild(bt)
							end
							if not bu then
								bu = a9.findNearestTeammate(120)
							end
							if bu then
								return a9.dispatchPass(bu)
							end
							return _F
						end
						function ba.stepCourtAutomation()
							local bt = a9.getRoot()
							if not bt then
								return
							end
							local bu = a9.hasBallPossession(a2)
							if aJ("AutoDribble", _F) and bu and bs("AutoDribble", 0.45) then
								ba.performDribbleMove()
							end
							if aJ("AutoSteal", _F) and not bu and bs("AutoSteal", 0.35) then
								local bw = _tn(aJ("StealRange", 12)) or 12
								local bx, by = a9.findNearestOpponent(bw)
								if bx and by <= bw and a9.hasBallPossession(bx) then
									a9.dispatchSteal(bx)
								end
							end
							if aJ("AutoBlock", _F) and not bu and bs("AutoBlock", 0.4) then
								local bw, bx = a9.findNearestOpponent(14)
								if bw and bx <= 14 then
									local by = bw.Character
									local bz = by and by:FindFirstChildOfClass("Humanoid")
									if bz and bz:GetState() == Enum.HumanoidStateType.Jumping then
										a9.dispatchBlock(bw)
									end
								end
							end
							if aJ("AutoRebound", _F) and not bu and bs("AutoRebound", 0.3) then
								local bw, bx = a9.getNearestBall(bt.Position)
								if bw and bx <= 14 then
									a9.dispatchRebound(bw)
								end
							end
							if aJ("AutoGuard", _F) and not bu then
								local bw = _tn(aJ("GuardDistance", 5)) or 5
								local bx = a9.findNearestOpponent(45)
								if bx and bx.Character then
									local by = bx.Character:FindFirstChild("HumanoidRootPart")
									local bz = a9.getNearestHoop(by and by.Position or bt.Position)
									local bA = a9.getHumanoid()
									if by and bA then
										local bB = _vn(0, 0, -1)
										if bz then
											local bC = a9.resolveWorldPosition(bz)
											if bC then
												local bD = _vn(bC.X - by.Position.X, 0, bC.Z - by.Position.Z)
												if bD.Magnitude > 0.2 then
													bB = bD.Unit
												end
											end
										end
										local bC = by.Position + bB * bw
										bA:MoveTo(bC)
									end
								end
							end
						end
					end
					do
						local bn = {
							SpinEnabled = _F,
							SpinSpeed = 40,
							FreezeEnabled = _F,
							RagdollEnabled = _F,
							PotatoEnabled = _F,
							TPOnDeathEnabled = _F,
							LastAliveCFrame = nil,
							DeathConns = {},
						}
						bc.MovementState = bn
						function bc.setCharacterScale(bo)
							local bq = _mc(_tn(bo) or 1, 0.3, 5)
							local br = a9.getCharacter()
							if not br then
								return _F, "no character"
							end
							local bs = _F
							for _, bt in _ip({ "BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale" }) do
								local bu = br:FindFirstChild(bt)
								if bu and bu:IsA("NumberValue") then
									bu.Value = bq
									bs = _T
								end
							end
							if not bs then
								return _F, "no scale (R6 avatar)"
							end
							return _T
						end
						function bc.setSpinEnabled(bo, bq)
							bn.SpinEnabled = bo == _T
							if type(bq) == "number" then
								bn.SpinSpeed = _mc(bq, 1, 180)
							end
						end
						function bc.setFreezeEnabled(bo)
							bn.FreezeEnabled = bo == _T
							local bq = a9.getRoot()
							if bq then
								_pc(function()
									bq.Anchored = bn.FreezeEnabled
								end)
							end
						end
						function bc.setRagdollEnabled(bo)
							bn.RagdollEnabled = bo == _T
							local bq = a9.getHumanoid()
							if bq then
								_pc(function()
									bq.PlatformStand = bn.RagdollEnabled
								end)
							end
						end
						function bc.setPotatoMode(bo)
							bn.PotatoEnabled = bo == _T
							if not bo then
								return
							end
							_pc(function()
								for _, bq in _ip(game:GetDescendants()) do
									if
										bq:IsA("ParticleEmitter")
										or bq:IsA("Smoke")
										or bq:IsA("Fire")
										or bq:IsA("Sparkles")
									then
										bq.Enabled = _F
									elseif
										bq:IsA("BloomEffect")
										or bq:IsA("BlurEffect")
										or bq:IsA("DepthOfFieldEffect")
										or bq:IsA("SunRaysEffect")
									then
										bq.Enabled = _F
									end
								end
								if aT then
									aT.GlobalShadows = _F
									aT.Brightness = 2
								end
							end)
						end
						function bc.clearAtmosphereFog()
							if not aT then
								return
							end
							if aT.FogEnd < 1e8 then
								aT.FogStart = 1e9
								aT.FogEnd = 1e9
							end
							local bo = aT:FindFirstChildOfClass("Atmosphere")
							if bo and bo.Density > 0 then
								bo.Density = 0
								bo.Haze = 0
								bo.Glare = 0
							end
						end
						function bc.teleportBehindPlayer(bo)
							if _tf(bo) ~= "Instance" or not bo:IsA("Player") then
								return _F
							end
							local bq = bo.Character
							local br = bq and bq:FindFirstChild("HumanoidRootPart")
							local bs = a9.getRoot()
							if br and bs then
								bs.CFrame = br.CFrame * _cf(0, 0, 3)
								return _T
							end
							return _F
						end
						function bc.teleportToCoords(x, y, z)
							local bo = a9.getRoot()
							local nx, ny, nz = _tn(x), _tn(y), _tn(z)
							if bo and nx and ny and nz then
								bo.CFrame = _cf(nx, ny, nz)
								return _T
							end
							return _F
						end
						function bc.freezePreviewModel(bo)
							if _tf(bo) ~= "Instance" then
								return
							end
							if bo:IsA("BasePart") then
								bo.Anchored = _T
								bo.CanCollide = _F
							end
							for _, bq in _ip(bo:GetDescendants()) do
								if bq:IsA("Script") or bq:IsA("LocalScript") or bq:IsA("JointInstance") then
									_pc(bq.Destroy, bq)
								elseif bq:IsA("BasePart") then
									bq.Anchored = _T
									bq.CanCollide = _F
								end
							end
						end
						function bc.setTPOnDeath(bo)
							bn.TPOnDeathEnabled = bo == _T
							for _, c in _ip(bn.DeathConns) do
								if c and type(c.Disconnect) == "function" then
									_pc(c.Disconnect, c)
								end
							end
							table.clear(bn.DeathConns)
							bn.LastAliveCFrame = nil
							if not bn.TPOnDeathEnabled or not a2 then
								return
							end
							local function bq(br)
								if _tf(br) ~= "Instance" then
									return
								end
								_tks(function()
									local bs = br:WaitForChild("Humanoid", 5)
									local bt = br:WaitForChild("HumanoidRootPart", 5)
									if not bs or not bt then
										return
									end
									bn.LastAliveCFrame = bt.CFrame
									if aP then
										local bu = aP.Heartbeat:Connect(function()
											if bn.TPOnDeathEnabled and bs.Health > 0 and bt.Parent then
												bn.LastAliveCFrame = bt.CFrame
											end
										end)
										_tin(bn.DeathConns, bu)
									end
									if bs and bs.Died then
										local bu = bs.Died:Connect(function()
											local bw = bn.LastAliveCFrame
											if bw and bn.TPOnDeathEnabled then
												_tks(function()
													local bx = a2.CharacterAdded:Wait()
													local by = bx and bx:WaitForChild("HumanoidRootPart", 5)
													if by and bn.TPOnDeathEnabled then
														_tkw(0.15)
														by.CFrame = bw
													end
												end)
											end
										end)
										_tin(bn.DeathConns, bu)
									end
								end)
							end
							if a2.Character then
								bq(a2.Character)
							end
							_tin(
								bn.DeathConns,
								a2.CharacterAdded:Connect(function(ch)
									_tkw(0.25)
									bq(ch)
								end)
							)
						end
						function bc.stepMovementHelpers()
							if bn.SpinEnabled then
								local bo = a9.getRoot()
								if bo then
									bo.CFrame = bo.CFrame * _ca(0, _mr(bn.SpinSpeed), 0)
								end
							end
							if bn.FreezeEnabled then
								local bo = a9.getRoot()
								if bo and not bo.Anchored then
									bo.Anchored = _T
								end
							end
							if bn.RagdollEnabled then
								local bo = a9.getHumanoid()
								if bo and not bo.PlatformStand then
									bo.PlatformStand = _T
								end
							end
							if aJ("NoFog", _F) then
								bc.clearAtmosphereFog()
							end
						end
						function bc.cleanupMovementHelpers()
							bn.SpinEnabled = _F
							bn.FreezeEnabled = _F
							bn.RagdollEnabled = _F
							bc.setTPOnDeath(_F)
							local bo = a9.getRoot()
							if bo then
								_pc(function()
									bo.Anchored = _F
									bo.AssemblyAngularVelocity = _V3.zero
								end)
							end
							local bq = a9.getHumanoid()
							if bq then
								_pc(function()
									bq.PlatformStand = _F
								end)
							end
						end
					end
					do
						local bn = "KatalystHub/" .. aL .. "/rejoin_spot.json"
						function bh.fetchPublicServers(bo)
							local bq = (bo == "Smallest" or bo == "Server Age" or bo == "Asc") and "Asc" or "Desc"
							local br = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								bq
							)
							local ok, bs = bd.httpGetJson(br)
							if not ok or type(bs) ~= "table" or type(bs.data) ~= "table" then
								return {}
							end
							local bt = {}
							for _, bu in _ip(bs.data) do
								if type(bu) == "table" and bu.id and bu.id ~= game.JobId then
									local bw = _tn(bu.playing) or 0
									local bx = _tn(bu.maxPlayers) or 100
									if bw < bx then
										_tin(bt, bu)
									end
								end
							end
							return bt
						end
						function bh.hopServer(bo)
							local bq = type(bo) == "string" and bo or _ts(aJ("HopTo", "Random"))
							local br = bh.fetchPublicServers(bq)
							if #br == 0 then
								bd.notify("Server Hop", "No open server found", 4, "Warning")
								return _F
							end
							local bs = br[1]
							if bq == "Lowest Ping" then
								table.sort(br, function(a, b)
									return (_tn(a.ping) or 9999) < (_tn(b.ping) or 9999)
								end)
								bs = br[1]
							elseif bq == "Smallest" then
								table.sort(br, function(a, b)
									return (_tn(a.playing) or 9999) < (_tn(b.playing) or 9999)
								end)
								bs = br[1]
							elseif bq == "Fullest" then
								table.sort(br, function(a, b)
									return (_tn(a.playing) or 0) > (_tn(b.playing) or 0)
								end)
								bs = br[1]
							elseif bq == "Random" then
								bs = br[math.random(1, #br)]
							end
							if aU and a2 and bs and bs.id then
								local bt = _pc(aU.TeleportToPlaceInstance, aU, game.PlaceId, bs.id, a2)
								if not bt then
									bd.notify("Server Hop", "That server's gone", 3, "Error")
								end
								return bt
							end
							return _F
						end
						function bh.rejoinSameSpot()
							local bo = a9.getRoot()
							if bo then
								local bq = table.pack(bo.CFrame:GetComponents())
								local br = {}
								for i = 1, bq.n do
									br[i] = bq[i]
								end
								bd.writeJsonFile(bn, { place = game.PlaceId, at = os.time(), cf = br })
							end
							bd.notify("Rejoin", "Rejoining same server...", 3, "Info")
							if aU and a2 then
								local bq = _pc(aU.TeleportToPlaceInstance, aU, game.PlaceId, game.JobId, a2)
								return bq
							end
							return _F
						end
						function bh.restoreRejoinSpotOnLoad()
							local bo = bd.readJsonFile(bn, nil)
							if
								type(bo) ~= "table"
								or _tn(bo.place) ~= game.PlaceId
								or type(bo.cf) ~= "table"
								or #bo.cf < 12
							then
								return _F
							end
							if type(bd.delfile) == "function" then
								_pc(bd.delfile, bn)
							end
							if (os.time() - (_tn(bo.at) or 0)) > 180 then
								return _F
							end
							local bq = bo.cf
							local br = _cf(
								_tn(bq[1]) or 0,
								_tn(bq[2]) or 0,
								_tn(bq[3]) or 0,
								_tn(bq[4]) or 1,
								_tn(bq[5]) or 0,
								_tn(bq[6]) or 0,
								_tn(bq[7]) or 0,
								_tn(bq[8]) or 1,
								_tn(bq[9]) or 0,
								_tn(bq[10]) or 0,
								_tn(bq[11]) or 0,
								_tn(bq[12]) or 1
							)
							_tks(function()
								local bs = bd.now() + 12
								while bd.now() < bs do
									local bt = a9.getRoot()
									if bt then
										bt.CFrame = br
										break
									end
									_tkw(0.25)
								end
							end)
							return _T
						end
						function bh.copyJobId()
							return bd.copyToClipboard(_ts(game.JobId), "Server")
						end
						function bh.bindAutoRejoin()
							if not aY or not aU or not a2 then
								return nil
							end
							local bo, bq = _pc(function()
								return aY.ErrorMessageChanged
							end)
							if not bo or not bq then
								return nil
							end
							return bm(
								"Mod01_AutoRejoin",
								bq:Connect(function()
									if not aJ("AutoRejoin", _F) then
										return
									end
									local br, bs = _pc(aY.GetErrorCode, aY)
									if br and bs ~= Enum.ConnectionError.OK then
										_tkd(1.5, function()
											if aJ("AutoRejoin", _F) then
												_pc(aU.Teleport, aU, game.PlaceId, a2)
											end
										end)
									end
								end)
							)
						end
						function bh.bindChattedCommands()
							if not a2 or not a2.Chatted then
								return nil
							end
							return bm(
								"Mod01_ChattedCmds",
								a2.Chatted:Connect(function(bo)
									if type(bo) ~= "string" then
										return
									end
									local bq = bo:match("^%s*%.([%w_%-]+)")
									if not bq then
										return
									end
									local br = _slw(bq)
									if br == "rejoin" then
										bh.rejoinSameSpot()
									elseif br == "hop" then
										bh.hopServer()
									elseif br == "copypos" then
										local bs = a9.getRoot()
										if bs then
											local p = bs.Position
											bd.copyToClipboard(_sf("%.2f, %.2f, %.2f", p.X, p.Y, p.Z), "Position")
										end
									elseif br == "reset" then
										local bs = a9.getHumanoid()
										if bs then
											bs.Health = 0
										end
									elseif br == "ping" then
										bd.notify("Ping", _sf("%.1f ms", ba.getPingMs()), 3, "Info")
									elseif br == "meter" then
										local bs, bt = ba.sampleActiveMeter()
										local bu, bw = ba.computeEffectiveThreshold(bt)
										bd.notify(
											"Meter Diagnostic",
											_sf(
												"Profile=%s Val=%s EffThresh=%.1f Src=%s",
												_ts(bw),
												_ts(bs or "nil"),
												bu,
												_ts(ba.State.ActiveMeterSource)
											),
											4,
											"Info"
										)
									end
								end)
							)
						end
					end
					do
						function bi.Tween(bn, bo, bq, br, bs)
							if _tf(bn) ~= "Instance" or not aW then
								return nil
							end
							local bt =
								_tw(_tn(bq) or 0.18, br or Enum.EasingStyle.Quart, bs or Enum.EasingDirection.Out)
							local tw = aW:Create(bn, bt, bo)
							tw:Play()
							return tw
						end
						function bi.AddPadding(bn, bo, bq, br, bs)
							if _tf(bn) ~= "Instance" then
								return nil
							end
							local bt = _iw("UIPadding")
							bt.PaddingLeft = UDim.new(0, bo or 0)
							bt.PaddingRight = UDim.new(0, bq or bo or 0)
							bt.PaddingTop = UDim.new(0, br or bo or 0)
							bt.PaddingBottom = UDim.new(0, bs or br or bo or 0)
							bt.Parent = bn
							return bt
						end
						function bi.AddListLayout(bn, bo, bq, br, bs)
							if _tf(bn) ~= "Instance" then
								return nil
							end
							local bt = _iw("UIListLayout")
							bt.Padding = UDim.new(0, bo or 0)
							bt.FillDirection = bq or Enum.FillDirection.Vertical
							bt.SortOrder = Enum.SortOrder.LayoutOrder
							bt.HorizontalAlignment = br or Enum.HorizontalAlignment.Left
							bt.VerticalAlignment = bs or Enum.VerticalAlignment.Top
							bt.Parent = bn
							return bt
						end
						function bi.AttachDrag(bn, bo)
							if not aQ then
								return nil, nil
							end
							local bq, br
							bq = aQ.InputChanged:Connect(function(bs)
								if
									bs.UserInputType == Enum.UserInputType.MouseMovement
									or bs.UserInputType == Enum.UserInputType.Touch
								then
									if type(bn) == "function" then
										bn(bs)
									end
								end
							end)
							br = aQ.InputEnded:Connect(function(bs)
								if
									bs.UserInputType == Enum.UserInputType.MouseButton1
									or bs.UserInputType == Enum.UserInputType.Touch
								then
									if bq then
										bq:Disconnect()
									end
									if br then
										br:Disconnect()
									end
									if type(bo) == "function" then
										bo(bs)
									end
								end
							end)
							return bq, br
						end
						function bi.PointInGui(bn, bo)
							if _tf(bn) ~= "Instance" or not bn:IsA("GuiObject") then
								return _F
							end
							local bq = bn.AbsolutePosition
							local sz = bn.AbsoluteSize
							return bo.X >= bq.X and bo.Y >= bq.Y and bo.X <= (bq.X + sz.X) and bo.Y <= (bq.Y + sz.Y)
						end
						function bi.SetControlValueSafe(bn, bo)
							if type(aC) ~= "table" or type(bn) ~= "string" then
								return _F
							end
							local bq = _rg(aC, "Options")
							local br = type(bq) == "table" and bq[bn] or nil
							if type(br) == "table" and type(br.SetValue) == "function" and br.Value ~= bo then
								_pc(br.SetValue, br, bo)
								return _T
							end
							local bs = _rg(aC, "Toggles")
							local bt = type(bs) == "table" and bs[bn] or nil
							if type(bt) == "table" and type(bt.SetValue) == "function" and bt.Value ~= bo then
								_pc(bt.SetValue, bt, bo)
								return _T
							end
							return _F
						end
						function bi.UpdateGlow(bn, bo, bq, br)
							if _tf(bn) == "Instance" and bn:IsA("UIStroke") then
								bn.Color = bo
								bn.Enabled = (bq == _T) and (br == _T)
							end
						end
						local bn = { Running = _F, WhitelistMap = {}, HidePredicates = {} }
						bj.State = bn
						function bj.setWhitelist(bo)
							local bq = {}
							for br in _ts(bo or ""):gmatch("[^,]+") do
								local bs = br:match("^%s*(.-)%s*$"):lower()
								if bs ~= "" then
									bq[bs] = _T
								end
							end
							bn.WhitelistMap = bq
						end
						function bj.addHidePredicate(fn)
							if type(fn) == "function" then
								_tin(bn.HidePredicates, fn)
							end
						end
						function bj.syncPlayerESPColor(bo)
							if _tf(bo) ~= "Color3" then
								return
							end
							if type(bd.gEnv) == "table" then
								bd.gEnv["_KH_" .. "PlayerESPColor"] = bo
							end
							local bq = bd.resolveExec("_KH_EspLib")
							if type(bq) == "table" and type(bq.Cache) == "table" then
								for br, bs in _pr(bq.Cache) do
									if _tf(br) == "Instance" and type(bs) == "table" then
										bs.CustomGradTop = bo
										bs.CustomGradBot = bo
										bs.LastGradTop = nil
										bs.LastGradBot = nil
										bs.LastGlowTop = nil
										bs.LastGlowBot = nil
										bs.LastFillTop = nil
										bs.LastFillBot = nil
									end
								end
							end
						end
						function bj.stepESPLibFilters()
							local bo = bd.resolveExec("_KH_EspLib")
							if type(bo) ~= "table" or type(bo.Cache) ~= "table" or not aN then
								return
							end
							local bq = nil
							if type(bo.Table) == "table" then
								bq = {}
								for k, v in _pr(bo.Table) do
									bq[k] = v
								end
								bq.Enabled = _F
							end
							local br = a9.getRoot()
							for _, bs in _ip(aN:GetPlayers()) do
								local bt = bo.Cache[bs]
								if type(bt) == "table" then
									local bu = bn.WhitelistMap[_slw(bs.Name)] == _T
									if not bu then
										for _, bw in _ip(bn.HidePredicates) do
											local bx, by = _pc(bw, bs)
											if bx and by == _T then
												bu = _T
												break
											end
										end
									end
									if bu and bq then
										bt.Cfg = bq
									else
										bt.Cfg = nil
									end
									if bt.txt and bt.part and bt.part.Parent and br then
										local bw = bt.text
										if type(bw) == "function" then
											local bx, by = _pc(bw, bs)
											bw = bx and _ts(by or bs.Name) or bs.Name
										else
											bw = _ts(bw or bs.Name)
										end
										local bx = _mf((bt.part.Position - br.Position).Magnitude)
										bt.txt.Text = bw .. "  " .. _ts(bx) .. "m"
									end
								end
							end
						end
						if a3 then
							local bo = a3:AddGroupbox("Timing Profiles & Latency", "sliders")
							if bo then
								if bk("ShotProfile") then
									aF.ShotProfile = aF.ShotProfile or "JumpShot"
									bo:AddDropdown("ShotProfile", {
										Text = "Shot / Dunk Profile",
										Description = "Selects timing curve and latency scaling for the shot type",
										Values = {
											"JumpShot",
											"Fadeaway",
											"Stepback",
											"CatchAndShoot",
											"Dunk",
											"Layup",
											"FreeThrow",
											"Custom",
										},
										Default = "JumpShot",
										Callback = function(bq)
											if type(bq) == "string" then
												aF.ShotProfile = bq
												local br = ba.getProfileConfig(bq)
												if bq ~= "Custom" then
													bi.SetControlValueSafe(
														"ReleaseThreshold",
														_mf(br.baseThreshold + 0.5)
													)
												end
											end
										end,
									})
								end
								if bk("PingCompensation") then
									aF.PingCompensation = aF.PingCompensation ~= _F
									bo:AddToggle("PingCompensation", {
										Text = "Latency Compensation",
										Description = "Adjusts release threshold dynamically using live Data Ping",
										Default = _T,
										Callback = function(bq)
											aF.PingCompensation = bq == _T
										end,
									})
								end
								if bk("PingScale") then
									aF.PingScale = aF.PingScale or 0.045
									bo:AddSlider("PingScale", {
										Text = "Ping Scale (per ms)",
										Description = "How much earlier per ms of ping to release",
										Default = 0.045,
										Min = 0.0,
										Max = 0.12,
										Decimals = 3,
										Callback = function(bq)
											aF.PingScale = _tn(bq) or 0.045
										end,
									})
								end
								if bk("TimingOffset") then
									aF.TimingOffset = aF.TimingOffset or 0
									bo:AddSlider("TimingOffset", {
										Text = "Timing Offset",
										Description = "Fine manual adjustment added to effective threshold",
										Default = 0,
										Min = -12,
										Max = 8,
										Decimals = 1,
										Callback = function(bq)
											aF.TimingOffset = _tn(bq) or 0
										end,
									})
								end
								if bk("GuiMeterReader") then
									aF.GuiMeterReader = aF.GuiMeterReader ~= _F
									bo:AddToggle("GuiMeterReader", {
										Text = "GUI Meter Fallback",
										Description = "Reads PlayerGui shot meter bars when MeterTiming attribute is absent",
										Default = _T,
										Callback = function(bq)
											aF.GuiMeterReader = bq == _T
										end,
									})
								end
								if bk("AutoReleaseRemote") then
									aF.AutoReleaseRemote = aF.AutoReleaseRemote == _T
									bo:AddToggle("AutoReleaseRemote", {
										Text = "Dispatch Release Remote",
										Description = "Also fires the resolved shot release remote alongside input release",
										Default = _F,
										Callback = function(bq)
											aF.AutoReleaseRemote = bq == _T
										end,
									})
								end
								if bk("MeterDiagBtn") then
									bo:AddButton({
										Text = "Inspect Meter & Ping",
										Description = "Shows current meter source, threshold, and ping compensation",
										Callback = function()
											local bq, br = ba.sampleActiveMeter()
											local bs, bt = ba.computeEffectiveThreshold(br)
											local bu = ba.getPingMs()
											bd.notify(
												"Meter Diagnostic",
												_sf(
													"Profile=%s | Ping=%.1fms | Eff=%.1f | Meter=%s (%s)",
													_ts(bt),
													bu,
													bs,
													_ts(bq or "idle"),
													_ts(ba.State.ActiveMeterSource)
												),
												4,
												"Info"
											)
										end,
									})
								end
							end
							local bq = a3:AddGroupbox("Court Automation", "activity")
							if bq then
								if bk("AutoDribble") then
									aF.AutoDribble = aF.AutoDribble == _T
									bq:AddToggle("AutoDribble", {
										Text = "Auto Dribble",
										Description = "Dispatches dribble move while holding the ball",
										Default = _F,
										Callback = function(br)
											aF.AutoDribble = br == _T
										end,
									})
								end
								if bk("DribbleMove") then
									aF.DribbleMove = aF.DribbleMove or "Crossover"
									bq:AddDropdown("DribbleMove", {
										Text = "Dribble Move",
										Values = { "Crossover", "BehindTheBack", "SpinMove", "Stepback", "Hesi" },
										Default = "Crossover",
										Callback = function(br)
											if type(br) == "string" then
												aF.DribbleMove = br
											end
										end,
									})
								end
								if bk("PassTarget") then
									aF.PassTarget = aF.PassTarget or "--"
									local br = { "--" }
									if aN then
										for _, p in _ip(aN:GetPlayers()) do
											if p ~= a2 then
												_tin(br, p.Name)
											end
										end
									end
									bq:AddDropdown("PassTarget", {
										Text = "Pass Target",
										Values = br,
										Default = "--",
										Callback = function(bs)
											if type(bs) == "string" then
												aF.PassTarget = bs
											end
										end,
									})
								end
								if bk("QuickPassBtn") then
									bq:AddButton({
										Text = "Quick Pass",
										Description = "Passes to selected target or nearest teammate",
										Callback = function()
											local ok = ba.performAutoPass()
											if not ok then
												bd.notify(
													"Pass",
													"No valid ball possession or teammate/remote",
													2,
													"Warning"
												)
											end
										end,
									})
								end
								if bk("AutoSteal") then
									aF.AutoSteal = aF.AutoSteal == _T
									bq:AddToggle("AutoSteal", {
										Text = "Auto Steal",
										Description = "Attempts steal when ball carrier is within range",
										Default = _F,
										Callback = function(br)
											aF.AutoSteal = br == _T
										end,
									})
								end
								if bk("StealRange") then
									aF.StealRange = aF.StealRange or 12
									bq:AddSlider("StealRange", {
										Text = "Steal Range",
										Default = 12,
										Min = 4,
										Max = 25,
										Decimals = 0,
										Callback = function(br)
											aF.StealRange = _tn(br) or 12
										end,
									})
								end
								if bk("AutoBlock") then
									aF.AutoBlock = aF.AutoBlock == _T
									bq:AddToggle("AutoBlock", {
										Text = "Auto Block / Contest",
										Description = "Dispatches block when nearby opponent jumps",
										Default = _F,
										Callback = function(br)
											aF.AutoBlock = br == _T
										end,
									})
								end
								if bk("AutoRebound") then
									aF.AutoRebound = aF.AutoRebound == _T
									bq:AddToggle("AutoRebound", {
										Text = "Auto Rebound",
										Description = "Dispatches rebound/grab when loose ball is nearby",
										Default = _F,
										Callback = function(br)
											aF.AutoRebound = br == _T
										end,
									})
								end
								if bk("AutoGuard") then
									aF.AutoGuard = aF.AutoGuard == _T
									bq:AddToggle("AutoGuard", {
										Text = "Auto Guard",
										Description = "Positions between nearest opponent and the hoop",
										Default = _F,
										Callback = function(br)
											aF.AutoGuard = br == _T
										end,
									})
								end
								if bk("GuardDistance") then
									aF.GuardDistance = aF.GuardDistance or 5
									bq:AddSlider("GuardDistance", {
										Text = "Guard Distance",
										Default = 5,
										Min = 2,
										Max = 14,
										Decimals = 1,
										Callback = function(br)
											aF.GuardDistance = _tn(br) or 5
										end,
									})
								end
							end
						end
						if a4 then
							local bo = a4:AddGroupbox("Avatar & Survival", "user")
							if bo then
								if bk("CharScale") then
									aF.CharScale = aF.CharScale or 1
									bo:AddSlider("CharScale", {
										Text = "Avatar Scale (R15)",
										Default = 1,
										Min = 0.3,
										Max = 5,
										Decimals = 2,
										Callback = function(bq)
											aF.CharScale = _tn(bq) or 1
											bc.setCharacterScale(aF.CharScale)
										end,
									})
								end
								if bk("SpinBot") then
									aF.SpinBot = aF.SpinBot == _T
									bo:AddToggle("SpinBot", {
										Text = "Spin Character",
										Default = _F,
										Callback = function(bq)
											aF.SpinBot = bq == _T
											bc.setSpinEnabled(aF.SpinBot, aF.SpinSpeed)
										end,
									})
								end
								if bk("SpinSpeed") then
									aF.SpinSpeed = aF.SpinSpeed or 40
									bo:AddSlider("SpinSpeed", {
										Text = "Spin Degrees / Tick",
										Default = 40,
										Min = 5,
										Max = 180,
										Decimals = 0,
										Callback = function(bq)
											aF.SpinSpeed = _tn(bq) or 40
											bc.setSpinEnabled(aF.SpinBot, aF.SpinSpeed)
										end,
									})
								end
								if bk("FreezeChar") then
									aF.FreezeChar = aF.FreezeChar == _T
									bo:AddToggle("FreezeChar", {
										Text = "Freeze Character",
										Default = _F,
										Callback = function(bq)
											aF.FreezeChar = bq == _T
											bc.setFreezeEnabled(aF.FreezeChar)
										end,
									})
								end
								if bk("Ragdoll") then
									aF.Ragdoll = aF.Ragdoll == _T
									bo:AddToggle("Ragdoll", {
										Text = "Ragdoll / PlatformStand",
										Default = _F,
										Callback = function(bq)
											aF.Ragdoll = bq == _T
											bc.setRagdollEnabled(aF.Ragdoll)
										end,
									})
								end
								if bk("TPOnDeath") then
									aF.TPOnDeath = aF.TPOnDeath == _T
									bo:AddToggle("TPOnDeath", {
										Text = "TP Back on Death",
										Description = "Returns you to where you died after respawn",
										Default = _F,
										Callback = function(bq)
											aF.TPOnDeath = bq == _T
											bc.setTPOnDeath(aF.TPOnDeath)
										end,
									})
								end
							end
						end
						if a7 then
							local bo = a7:AddGroupbox("Performance & Effects", "zap")
							if bo and bk("PotatoMode") then
								aF.PotatoMode = aF.PotatoMode == _T
								bo:AddToggle("PotatoMode", {
									Text = "Anti-Lag / Potato Mode",
									Description = "Disables particles, post-processing effects & shadows",
									Default = _F,
									Callback = function(bq)
										aF.PotatoMode = bq == _T
										bc.setPotatoMode(aF.PotatoMode)
									end,
								})
							end
						end
						if a8 then
							local bo = a8:AddGroupbox("Hooks & Diagnostics", "terminal")
							if bo then
								if bk("NetSpy") then
									aF.NetSpy = aF.NetSpy == _T
									bo:AddToggle("NetSpy", {
										Text = "NetSpy Ring Buffer",
										Description = "Captures outbound FireServer/InvokeServer calls into memory",
										Default = _F,
										Callback = function(bq)
											aF.NetSpy = bq == _T
											if bq then
												a_.installNamecallHook()
											end
										end,
									})
								end
								if bk("DisableErrorConns") then
									aF.DisableErrorConns = aF.DisableErrorConns == _T
									bo:AddToggle("DisableErrorConns", {
										Text = "Disable Error Telemetry",
										Description = "Disables ScriptContext.Error connections via getconnections",
										Default = _F,
										Callback = function(bq)
											aF.DisableErrorConns = bq == _T
											if bq then
												local n = a_.disableErrorConnections()
												bd.notify(
													"Hooks",
													"Disabled " .. _ts(n) .. " error connection(s)",
													3,
													"Info"
												)
											else
												a_.restoreErrorConnections()
											end
										end,
									})
								end
								if bk("AutoRejoin") then
									aF.AutoRejoin = aF.AutoRejoin == _T
									bo:AddToggle("AutoRejoin", {
										Text = "Auto Rejoin on Disconnect",
										Default = _F,
										Callback = function(bq)
											aF.AutoRejoin = bq == _T
										end,
									})
								end
								bo:AddButton({
									Text = "Rejoin Same Spot",
									Description = "Rejoins and puts you back at your current position",
									Callback = function()
										bh.rejoinSameSpot()
									end,
								})
								bo:AddButton({
									Text = "Copy Job ID",
									Callback = function()
										bh.copyJobId()
									end,
								})
								bo:AddButton({
									Text = "Scan Remotes & Court",
									Description = "Logs discovered basketball remotes, hoops, and balls",
									Callback = function()
										local bq = a9.listAllRemotes()
										local br = a9.findHoops()
										local bs = a9.findBasketballs()
										bd.notify(
											"Court & Remotes",
											_sf("Remotes=%d | Hoops=%d | Balls=%d", #bq, #br, #bs),
											4,
											"Info"
										)
									end,
								})
							end
						end
					end
					do
						a_.bindLocalCharacterLifecycle(function()
							if aJ("AutoRelease", _F) then
								ba.attachWatchers()
							end
						end)
						if aJ("AntiKick", _F) or aJ("MeterTimingBlock", _F) or aJ("NetSpy", _F) then
							a_.installNamecallHook()
						end
						if aJ("AutoRelease", _F) then
							ba.attachWatchers()
						end
						bh.restoreRejoinSpotOnLoad()
						bh.bindAutoRejoin()
						bh.bindChattedCommands()
						local bn = 0
						_tin(S.StepHooks, {
							name = "Mod01_BasketballStep",
							fn = function(dt)
								if S.Unloaded then
									return
								end
								ba.applyInfiniteStamina()
								ba.applyAnimationControls()
								ba.evaluateMeterTick(dt)
								ba.stepCourtAutomation()
								bc.stepMovementHelpers()
								bn += (_tn(dt) or 0)
								if bn >= 0.2 then
									bn = 0
									bj.stepESPLibFilters()
								end
							end,
						})
						_tin(S.RenderHooks, {
							name = "Mod01_BasketballMeterRender",
							fn = function(dt)
								if S.Unloaded then
									return
								end
								if aJ("AutoRelease", _F) then
									ba.evaluateMeterTick(dt)
								end
							end,
						})
						_tin(S.UnloadHooks, function()
							ba.detachWatchers()
							bc.cleanupMovementHelpers()
							a_.uninstallAll()
							for _, bo in _ip(bl) do
								if
									_tf(bo) == "RBXScriptConnection"
									or (type(bo) == "table" and type(bo.Disconnect) == "function")
								then
									_pc(bo.Disconnect, bo)
								end
							end
							table.clear(bl)
							for bo in _pr(aG) do
								if type(bo) == "string" and bo:sub(1, 6) == "Mod01_" then
									aK(bo)
								end
							end
							table.clear(a9.Cache)
							table.clear(a9.Aliases)
						end)
					end
				end
			end)()
			if type(aA) == "function" then
				aA(az)
			end
		end
		do
			local aA = (function()
				return function(aB)
					local aC = aB.Library
					local aD = aB.Window
					local aE = aB.Tabs or {}
					local S = aB.S or {}
					local aF = aB.State or S.State or {}
					local aG = aB.SavedOriginals or {}
					local aH = aB.Connections or S.Connections or {}
					local aI = aB.RenderSteps or {}
					local aJ = aB.NoclipCache or {}
					local aK = aB.Players or game:GetService("Players")
					local aL = aB.RunService or game:GetService("RunService")
					local aM = aB.UserInputService or game:GetService("UserInputService")
					local aN = aB.Lighting or game:GetService("Lighting")
					local aO = aB.TeleportService or game:GetService("TeleportService")
					local aP = aB.HttpService or game:GetService("HttpService")
					local aQ = aB.VirtualUser or game:GetService("VirtualUser")
					local aR = aB.VirtualInputManager or game:GetService("VirtualInputManager")
					local aS = aB.CoreGui or game:GetService("CoreGui")
					local aT = aB.LocalPlayer or (aK and aK.LocalPlayer)
					local aU = aB.CLEAN_SLUG or "Sequence_Basketball_BETA"
					local aV = aB.safeCall
						or function(aW, fn, ...)
							local ok, aX = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:" .. _ts(aU) .. "] " .. _ts(aW) .. ": " .. _ts(aX))
							end
							return ok, aX
						end
					local aW = aB.getFlag
						or function(aX, aY)
							if type(aF) == "table" and aF[aX] ~= nil then
								return aF[aX]
							end
							local aZ = aC and aC.Flags or {}
							if aZ[aX] ~= nil then
								return aZ[aX]
							end
							local a0 = aC and aC.Options and aC.Options[aX]
							if type(a0) == "table" and a0.Value ~= nil then
								return a0.Value
							end
							return aY
						end
					local aX = aE.MovementTab or aB.MovementTab
					local aY = aE.TeleportTab or aB.TeleportTab
					local aZ = aE.BasketballTab or aB.BasketballTab
					if not S.StepHooks then
						S.StepHooks = {}
					end
					if not S.RenderHooks then
						S.RenderHooks = {}
					end
					if not S.UnloadHooks then
						S.UnloadHooks = {}
					end
					if not S.TempConnections then
						S.TempConnections = {}
					end
					local a0 = nil
					local a1 = nil
					local a2 = nil
					local a3 = nil
					local a4 = nil
					do
						local a5, rs = _pc(game.GetService, game, "ReplicatedStorage")
						if a5 then
							a0 = rs
						end
						local a6, ts = _pc(game.GetService, game, "TweenService")
						if a6 then
							a1 = ts
						end
						local a7, st = _pc(game.GetService, game, "Stats")
						if a7 then
							a2 = st
						end
						local a8, gs = _pc(game.GetService, game, "GuiService")
						if a8 then
							a3 = gs
						end
						local a9, sg = _pc(game.GetService, game, "StarterGui")
						if a9 then
							a4 = sg
						end
					end
					local function a5(a6)
						local gg = (type(getgenv) == "function" and getgenv)
							or (type(_G) == "table" and _rg(_G, "getgenv"))
						if type(gg) == "function" then
							local a7, a8 = _pc(gg)
							if a7 and type(a8) == "table" then
								local a9 = _rg(a8, a6)
								if a9 ~= nil then
									return a9
								end
							end
						end
						if type(getfenv) == "function" then
							local a7, a8 = _pc(getfenv, 0)
							if a7 and type(a8) == "table" then
								local a9 = _rg(a8, a6)
								if a9 ~= nil then
									return a9
								end
							end
						end
						if type(_G) == "table" then
							local a7 = _rg(_G, a6)
							if a7 ~= nil then
								return a7
							end
						end
						return nil
					end
					local function a6()
						local gg = (type(getgenv) == "function" and getgenv)
							or (type(_G) == "table" and _rg(_G, "getgenv"))
						if type(gg) == "function" then
							local a7, a8 = _pc(gg)
							if a7 and type(a8) == "table" then
								return a8
							end
						end
						return _G
					end
					local function a7(a8, a9, a_)
						if aC and type(aC.Notify) == "function" then
							_pc(
								aC.Notify,
								aC,
								{ Title = _ts(a8 or "Katalyst"), Description = _ts(a9 or ""), Time = _tn(a_) or 3 }
							)
						end
					end
					local function a8(a9)
						local fn = a5("readfile")
						if type(fn) ~= "function" then
							return nil
						end
						local ok, a_ = _pc(fn, a9)
						if ok and type(a_) == "string" then
							return a_
						end
						return nil
					end
					local function a9(a_, ba)
						local fn = a5("writefile")
						if type(fn) ~= "function" then
							return _F
						end
						local ok = _pc(fn, a_, ba)
						return ok
					end
					local function a_(ba)
						local fn = a5("isfile")
						if type(fn) ~= "function" then
							return _F
						end
						local ok, bc = _pc(fn, ba)
						return ok and bc == _T
					end
					local function ba(bc)
						local fn = a5("delfile")
						if type(fn) ~= "function" then
							return _F
						end
						local ok = _pc(fn, bc)
						return ok
					end
					local function bc(bd)
						local fn = a5("makefolder")
						if type(fn) ~= "function" then
							return _F
						end
						local ok = _pc(fn, bd)
						return ok
					end
					local function bd(be)
						local fn = a5("isfolder")
						if type(fn) ~= "function" then
							return _F
						end
						local ok, bf = _pc(fn, be)
						return ok and bf == _T
					end
					local function be(bf)
						local fn = a5("setclipboard") or a5("toclipboard")
						if type(fn) ~= "function" then
							return _F
						end
						local ok = _pc(fn, _ts(bf or ""))
						return ok
					end
					local function bf(bh, bi, bj)
						local fn = a5("firetouchinterest")
						if type(fn) ~= "function" then
							return _F
						end
						if _tf(bh) ~= "Instance" or _tf(bi) ~= "Instance" then
							return _F
						end
						local ok = _pc(fn, bh, bi, bj)
						return ok
					end
					local function bh(bi)
						local fn = a5("fireclickdetector")
						if type(fn) ~= "function" then
							return _F
						end
						if _tf(bi) ~= "Instance" then
							return _F
						end
						local ok = _pc(fn, bi)
						return ok
					end
					local function bi()
						if type(aB.getGuiParent) == "function" then
							local ok, p = _pc(aB.getGuiParent)
							if ok and _tf(p) == "Instance" then
								return p
							end
						end
						local bj = a5("gethui")
						if type(bj) == "function" then
							local ok, bk = _pc(bj)
							if ok and _tf(bk) == "Instance" then
								return bk
							end
						end
						return aS
					end
					local function bj(bk)
						if type(bk) ~= "string" or bk == "" then
							return _F
						end
						if aC and type(aC.Options) == "table" and aC.Options[bk] ~= nil then
							return _T
						end
						if aC and type(aC.Toggles) == "table" and aC.Toggles[bk] ~= nil then
							return _T
						end
						return _F
					end
					local function bk(bl, bm, bn)
						if not bl or type(bl.AddToggle) ~= "function" then
							return nil
						end
						if bj(bm) then
							return aC.Options[bm] or (aC.Toggles and aC.Toggles[bm])
						end
						local ok, bo = _pc(bl.AddToggle, bl, bm, bn)
						if ok then
							return bo
						end
						return nil
					end
					local function bl(bm, bn, bo)
						if not bm or type(bm.AddSlider) ~= "function" then
							return nil
						end
						if bj(bn) then
							return aC.Options[bn]
						end
						local ok, bq = _pc(bm.AddSlider, bm, bn, bo)
						if ok then
							return bq
						end
						return nil
					end
					local function bm(bn, bo, bq)
						if not bn or type(bn.AddDropdown) ~= "function" then
							return nil
						end
						if bj(bo) then
							return aC.Options[bo]
						end
						local ok, br = _pc(bn.AddDropdown, bn, bo, bq)
						if ok then
							return br
						end
						return nil
					end
					local function bn(bo, bq, br)
						if not bo or type(bo.AddInput) ~= "function" then
							return nil
						end
						if bj(bq) then
							return aC.Options[bq]
						end
						local ok, bs = _pc(bo.AddInput, bo, bq, br)
						if ok then
							return bs
						end
						return nil
					end
					local function bo(bq, br)
						if not bq or type(bq.AddButton) ~= "function" then
							return nil
						end
						local ok, bs = _pc(bq.AddButton, bq, br)
						if ok then
							return bs
						end
						return nil
					end
					local function bq(br, a, b)
						if not br or type(br.AddButtonRow) ~= "function" then
							return nil
						end
						local ok, bs = _pc(br.AddButtonRow, br, a, b)
						if ok then
							return bs
						end
						return nil
					end
					local function br(bs, bt, bu)
						if not bs or type(bs.AddLabel) ~= "function" then
							return nil
						end
						local ok, bw = _pc(bs.AddLabel, bs, bt, bu)
						if ok then
							return bw
						end
						return nil
					end
					local function bs(bt, bu)
						if not bt or not aC or type(aC.BindKeybind) ~= "function" then
							return nil
						end
						local ok, kb = _pc(aC.BindKeybind, aC, bt, bu)
						if ok then
							return kb
						end
						return nil
					end
					local function bt(bu)
						if type(aB.clearConnection) == "function" then
							aB.clearConnection(bu)
						end
						local c = aH[bu]
						if c then
							if
								_tf(c) == "RBXScriptConnection" or (
									type(c) == "table" and type(c.Disconnect) == "function"
								)
							then
								_pc(function()
									c:Disconnect()
								end)
							end
							aH[bu] = nil
						end
					end
					local function bu(bw, bx)
						bt(bw)
						if bx then
							aH[bw] = bx
							_tin(S.TempConnections, bx)
						end
						return bx
					end
					local function bw()
						if type(aB.getCharacter) == "function" then
							local c = aB.getCharacter()
							if _tf(c) == "Instance" and c.Parent then
								return c
							end
						end
						if aT and aT.Character and aT.Character.Parent then
							return aT.Character
						end
						return nil
					end
					local function bx()
						local c = bw()
						if not c then
							return nil
						end
						return c:FindFirstChildOfClass("Humanoid")
					end
					local function by()
						local c = bw()
						if not c then
							return nil
						end
						return c:FindFirstChild("HumanoidRootPart")
							or c.PrimaryPart
							or c:FindFirstChild("Torso")
							or c:FindFirstChild("UpperTorso")
					end
					local bz = "KatalystHub"
					local bA = bz .. "/" .. aU
					local bB = bA .. "/rejoin_spot.json"
					local bC = bA .. "/court_spots.json"
					local bD = {
						Version = "2.0.0",
						DataFolder = bA,
						State = {
							CFrameSpeedMode = _F,
							SpeedhackEnabled = _F,
							SpeedhackWalkSpeed = 32,
							WalkSpeedInputText = "32",
							JumpFixEnabled = _F,
							FlyMode = "BodyVelocity (Camera)",
							InvisibilityEnabled = _F,
							FreezeEnabled = _F,
							SitEnabled = _F,
							BigHeadEnabled = _F,
							MovementHUDEnabled = _F,
							AttachTargetPlayer = "",
							AttachMode = "Above",
							AttachDistance = 4,
							AttachLookAt = _T,
							SpectateEnabled = _F,
							SpectateTarget = "",
							TweenMode = "Smooth Glide",
							TweenSpeed = 85,
							ClickTPUseTween = _F,
							LockCurrentPosition = _F,
							LockedCFrame = nil,
							TPOnDeath = _F,
							LastAliveCFrame = nil,
							AutoRestoreRejoinSpot = _T,
							CourtSpotSelect = "Half Court",
							SavedSpotName = "",
							SelectedSavedSpot = "",
							FunnelMeterWatch = _T,
							PingCompensatedRelease = _F,
							ReleaseLatencyBiasMs = 0,
							AutoGuard = _F,
							AutoGuardRange = 45,
							AutoGuardDistance = 4.5,
							AutoGuardResponsiveness = 0.85,
							AutoGuardPredict = _T,
							AutoGuardFaceBall = _T,
							AutoChaseBall = _F,
							ChaseBallRange = 90,
							ChaseLooseOnly = _T,
							AutoRebound = _F,
							ReboundRange = 28,
							ReboundMinHeight = 6.5,
							AutoReboundBoxOut = _T,
							AutoBlock = _F,
							BlockRange = 18,
							BlockReactionDelay = 0.06,
							AutoSteal = _F,
							StealRange = 11,
							StealCooldown = 0.65,
							BallMagnet = _F,
							MagnetMode = "TouchInterest",
							MagnetRange = 18,
							MagnetStrength = 48,
							AutoDribble = _F,
							DribbleMacroPreset = "Crossover Loop",
							DribbleIntervalMs = 260,
							CustomDribbleCombo = "Z, X, C",
							RakNetPulse = _F,
							RakNetPulseMs = 120,
						},
						Runtime = {
							ActiveTween = nil,
							TransparencyCache = {},
							SavedCourtSpots = {},
							CourtCache = { Balls = {}, Hoops = {}, Spots = {}, LastScanAt = 0 },
							MeterTelemetry = {
								WatchedCount = 0,
								LastMeterValue = 0,
								LastTargetValue = 98,
								LastGreenAt = 0,
								TotalReleases = 0,
								CurrentPingMs = 0,
								WatchedObjects = _sm({}, { __mode = "k" }),
							},
							GameplayCooldowns = {
								LastBlockAt = 0,
								LastStealAt = 0,
								LastReboundAt = 0,
								LastDribbleAt = 0,
								LastMagnetAt = 0,
								LastRakPulseAt = 0,
								DribbleStepIndex = 1,
								DribbleBusy = _F,
								IsRejoining = _F,
							},
							HUD = {
								Gui = nil,
								WalkLabel = nil,
								JumpLabel = nil,
								SpeedLabel = nil,
								MeterLabel = nil,
								WalkActive = _F,
								JumpActive = _F,
							},
							ActiveButtons = {},
							LocalConnKeys = {},
						},
						Zero = {},
						Movement = {},
						Teleport = {},
						Gameplay = {},
					}
					aB.MoveGameplayExt = bD
					do
						local bE = bD.Zero
						local function bF(bG)
							return _ts(bG or ""):match("^%s*(.-)%s*$")
						end
						function bE.char()
							return bw()
						end
						function bE.hum()
							return bx()
						end
						function bE.root()
							return by()
						end
						function bE.alive()
							local bG = bx()
							local bH = by()
							return bG ~= nil and bH ~= nil and bH.Parent ~= nil and bG.Health > 0
						end
						function bE.wait(bG)
							local bH = os.clock() + (_tn(bG) or 5)
							while os.clock() < bH do
								if S.Unloaded or (aC and aC.Unloaded) then
									return nil
								end
								if bE.alive() then
									return bE.char(), bE.root(), bE.hum()
								end
								_tkw(0.05)
							end
							return nil
						end
						function bE.getFullPath(bG)
							if _tf(bG) ~= "Instance" then
								return ""
							end
							local bH = {}
							local bI = bG
							while bI and bI ~= game do
								_tin(bH, 1, bI.Name)
								bI = bI.Parent
							end
							return _tcc(bH, ".")
						end
						function bE.find(bG)
							if _tf(bG) == "Instance" then
								return bG
							end
							local bH = bF(bG)
							if bH == "" then
								return nil
							end
							local bI = {}
							for bJ in bH:gmatch("[^%.]+") do
								_tin(bI, bJ)
							end
							if #bI >= 1 then
								local bJ = game
								local bK = 1
								local bL = bI[1]:lower()
								if bL == "game" then
									bK = 2
								elseif bL == "workspace" then
									bJ = workspace
									bK = 2
								else
									local bM, bN = _pc(game.GetService, game, bI[1])
									if bM and bN then
										bJ = bN
										bK = 2
									end
								end
								local bM = bJ
								for i = bK, #bI do
									if not bM then
										break
									end
									bM = bM:FindFirstChild(bI[i])
								end
								if bM then
									return bM
								end
							end
							local bJ = bH:lower()
							for _, bK in _ip(aK:GetPlayers()) do
								if bK.Name:lower() == bJ or bK.DisplayName:lower() == bJ then
									return bK
								end
							end
							for _, bK in _ip(aK:GetPlayers()) do
								if bK.Name:lower():find(bJ, 1, _T) or bK.DisplayName:lower():find(bJ, 1, _T) then
									return bK
								end
							end
							if workspace then
								local bK = workspace:FindFirstChild(bH, _T)
								if bK then
									return bK
								end
								for _, bL in _ip(workspace:GetDescendants()) do
									if bL.Name:lower():find(bJ, 1, _T) then
										if bL:IsA("BasePart") or bL:IsA("Model") or bL:IsA("Attachment") then
											return bL
										end
									end
								end
							end
							return nil
						end
						function bE.pos(bG)
							if _tf(bG) == "Vector3" then
								return bG
							end
							if _tf(bG) == "CFrame" then
								return bG.Position
							end
							if type(bG) == "string" then
								local bH, bI, bJ =
									bG:match("^%s*([%-]?%d+%.?%d*)%s*,%s*([%-]?%d+%.?%d*)%s*,%s*([%-]?%d+%.?%d*)%s*$")
								if bH and bI and bJ then
									local x, y, z = _tn(bH), _tn(bI), _tn(bJ)
									if x and y and z then
										return _vn(x, y, z)
									end
								end
								local bK = bE.find(bG)
								if not bK then
									return nil
								end
								bG = bK
							end
							if _tf(bG) == "Instance" then
								if bG:IsA("Player") then
									local ch = bG.Character
									local bH = ch and (ch:FindFirstChild("HumanoidRootPart") or ch.PrimaryPart)
									if bH and bH:IsA("BasePart") then
										return bH.Position
									end
									if ch and ch:IsA("Model") then
										return ch:GetPivot().Position
									end
									return nil
								end
								if bG:IsA("BasePart") then
									return bG.Position
								end
								if bG:IsA("Attachment") then
									return bG.WorldPosition
								end
								if bG:IsA("Model") then
									local bH = bG:FindFirstChild("HumanoidRootPart") or bG.PrimaryPart
									if bH and bH:IsA("BasePart") then
										return bH.Position
									end
									local bI, cf = _pc(bG.GetPivot, bG)
									if bI and _tf(cf) == "CFrame" then
										return cf.Position
									end
									local bJ = bG:FindFirstChildWhichIsA("BasePart", _T)
									if bJ then
										return bJ.Position
									end
								end
								if bG:IsA("Tool") then
									local bH = bG:FindFirstChild("Handle")
									if bH and bH:IsA("BasePart") then
										return bH.Position
									end
									local bI = bG:FindFirstChildWhichIsA("BasePart", _T)
									if bI then
										return bI.Position
									end
								end
							end
							return nil
						end
						function bE.nearest(bG, bH)
							local bI = bE.root()
							if not bI then
								return nil, nil
							end
							local bJ = _tn(bH) or math.huge
							local bK = {}
							if type(bG) == "table" then
								bK = bG
							elseif type(bG) == "string" then
								local bL = bG:lower()
								if workspace then
									for _, bM in _ip(workspace:GetDescendants()) do
										if
											(bM:IsA("Model") or bM:IsA("BasePart")) and bM.Name:lower():find(bL, 1, _T)
										then
											_tin(bK, bM)
										end
									end
								end
							end
							local bL = bE.char()
							local bM = nil
							local bN = bJ
							for _, bO in _ip(bK) do
								if _tf(bO) == "Instance" and bO.Parent then
									local bP = bL and (bO == bL or bO:IsDescendantOf(bL))
									if not bP then
										local bQ = bO:FindFirstChildOfClass("Humanoid")
										if not bQ or bQ.Health > 0 then
											local p = bE.pos(bO)
											if p then
												local bR = (p - bI.Position).Magnitude
												if bR < bN then
													bN = bR
													bM = bO
												end
											end
										end
									end
								end
							end
							if bM then
								return bM, bN
							end
							return nil, nil
						end
						function bE.cancelTween()
							local bG = bD.Runtime.ActiveTween
							if bG then
								bG.Cancelled = _T
								bD.Runtime.ActiveTween = nil
							end
							bt("MoveGameplay_ActiveGlide")
							local bH = bE.root()
							if bH then
								bH.AssemblyLinearVelocity = _V3.zero
							end
						end
						function bE.tp(bG, bH)
							local bI = bE.root()
							local bJ = bE.pos(bG)
							if not bI or not bJ then
								return _F
							end
							bE.cancelTween()
							local bK = _tf(bH) == "Vector3" and bH or _vn(0, 3, 0)
							local bL = bI.CFrame.Rotation
							bI.CFrame = _cf(bJ + bK) * bL
							bI.AssemblyLinearVelocity = _V3.zero
							bI.AssemblyAngularVelocity = _V3.zero
							return _T
						end
						function bE.glide(bG, bH, bI, bJ)
							local bK = bE.root()
							local bL = bE.pos(bG)
							if not bK or not bL then
								return _F
							end
							bE.cancelTween()
							local bM = _tf(bI) == "Vector3" and bI or _vn(0, 3, 0)
							local bN = bL + bM
							local bO = bK.Position
							local bP = (bN - bO).Magnitude
							if bP <= 1.2 then
								bK.CFrame = _cf(bN) * bK.CFrame.Rotation
								bK.AssemblyLinearVelocity = _V3.zero
								if type(bJ) == "function" then
									_pc(bJ, _T)
								end
								return _T
							end
							local bQ = _mx(10, _tn(bH) or bD.State.TweenSpeed or 85)
							local bR = _mx(0.08, bP / bQ)
							local bS = {
								StartedAt = os.clock(),
								Duration = bR,
								StartPos = bO,
								GoalPos = bN,
								Cancelled = _F,
								Mode = bD.State.TweenMode or "Smooth Glide",
							}
							bD.Runtime.ActiveTween = bS
							bu(
								"MoveGameplay_ActiveGlide",
								aL.Heartbeat:Connect(function(dt)
									if bS.Cancelled or S.Unloaded or (aC and aC.Unloaded) then
										bt("MoveGameplay_ActiveGlide")
										return
									end
									local r = bE.root()
									if not r or not r.Parent then
										bS.Cancelled = _T
										bD.Runtime.ActiveTween = nil
										bt("MoveGameplay_ActiveGlide")
										return
									end
									local bT = _mn((os.clock() - bS.StartedAt) / bS.Duration, 1)
									local bU = bT
									if bS.Mode == "Smooth Glide" then
										bU = bT * bT * (3 - 2 * bT)
									end
									local bV = bS.StartPos:Lerp(bS.GoalPos, bU)
									r.CFrame = _cf(bV) * r.CFrame.Rotation
									r.AssemblyLinearVelocity = _V3.zero
									r.AssemblyAngularVelocity = _V3.zero
									if bT >= 1 then
										bD.Runtime.ActiveTween = nil
										bt("MoveGameplay_ActiveGlide")
										if type(bJ) == "function" then
											_pc(bJ, _T)
										end
									end
								end)
							)
							return _T
						end
						function bE.click(bG)
							if _tf(bG) ~= "Instance" then
								return _F
							end
							local bH = bG:IsA("ClickDetector") and bG or bG:FindFirstChildWhichIsA("ClickDetector", _T)
							if not bH then
								return _F
							end
							return bh(bH)
						end
						function bE.touch(bG)
							local bH = bE.root()
							if not bH or _tf(bG) ~= "Instance" then
								return _F
							end
							local bI = bG:IsA("BasePart") and bG or bG:FindFirstChildWhichIsA("BasePart", _T)
							if not bI then
								return _F
							end
							local bJ = bf(bH, bI, 0)
							if not bJ then
								return _F
							end
							_tkd(0.03, function()
								if bH.Parent and bI.Parent then
									bf(bH, bI, 1)
								end
							end)
							return _T
						end
						function bE.nudgeUp(bG)
							local bH = bE.root()
							if not bH then
								return _F
							end
							local dy = _tn(bG) or 3
							bH.CFrame = _cf(bH.Position + _vn(0, dy, 0)) * bH.CFrame.Rotation
							bH.AssemblyLinearVelocity = _V3.zero
							return _T
						end
						function bE.notify(bG, bH)
							a7("Katalyst", bG, bH)
						end
					end
					do
						local bE = bD.Movement
						local bF = bD.Zero
						function bE.applyJumpFix()
							local bG = bx()
							if not bG then
								return _F
							end
							_pc(function()
								bG:SetStateEnabled(Enum.HumanoidStateType.Jumping, _T)
								bG:SetStateEnabled(Enum.HumanoidStateType.Freefall, _T)
								if bG.JumpPower <= 0 then
									bG.JumpPower = 50
								end
								if bG.JumpHeight <= 0 then
									bG.JumpHeight = 7.2
								end
								bG.UseJumpPower = _T
							end)
							return _T
						end
						function bE.setWalkSpeed(bG)
							local bH = _mc(_tn(bG) or 16, 0, 500)
							bD.State.SpeedhackWalkSpeed = bH
							local bI = bx()
							if bI then
								if aG.WalkSpeed == nil then
									aG.WalkSpeed = bI.WalkSpeed
								end
								bI.WalkSpeed = bH
							end
							return bH
						end
						function bE.resetWalkSpeed()
							bD.State.SpeedhackEnabled = _F
							local bG = bx()
							local bH = aG.WalkSpeed or 16
							if bG then
								bG.WalkSpeed = bH
							end
							if aC and aC.Options and aC.Options.Speedhack and aC.Options.Speedhack.SetValue then
								_pc(aC.Options.Speedhack.SetValue, aC.Options.Speedhack, _F)
							end
							return bH
						end
						function bE.applyInvisibilityToCharacter(bG, bH)
							if _tf(bG) ~= "Instance" then
								return
							end
							local bI = bD.Runtime.TransparencyCache
							if bH then
								for _, bJ in _ip(bG:GetDescendants()) do
									if bJ:IsA("BasePart") or bJ:IsA("Decal") then
										if bI[bJ] == nil then
											bI[bJ] = bJ.Transparency
										end
										bJ.Transparency = 1
									end
								end
							else
								for bJ, bK in _pr(bI) do
									if
										_tf(bJ) == "Instance"
										and bJ.Parent
										and (bJ:IsA("BasePart") or bJ:IsA("Decal"))
									then
										bJ.Transparency = bK
									end
									bI[bJ] = nil
								end
							end
						end
						function bE.setInvisibility(bG)
							bD.State.InvisibilityEnabled = bG and _T or _F
							bt("MoveGameplay_InvisDesc")
							local bH = bw()
							if bG then
								if bH then
									bE.applyInvisibilityToCharacter(bH, _T)
									bu(
										"MoveGameplay_InvisDesc",
										bH.DescendantAdded:Connect(function(bI)
											if not bD.State.InvisibilityEnabled then
												return
											end
											if bI:IsA("BasePart") or bI:IsA("Decal") then
												local p = bI.Parent
												local bJ = p and (p:IsA("Accessory") or p:IsA("Tool"))
												if bI:IsA("BasePart") or bI:IsA("Decal") or bJ then
													if bD.Runtime.TransparencyCache[bI] == nil then
														bD.Runtime.TransparencyCache[bI] = bI.Transparency
													end
													bI.Transparency = 1
												end
											end
										end)
									)
								end
							else
								bE.applyInvisibilityToCharacter(bH, _F)
							end
						end
						function bE.setFreeze(bG)
							bD.State.FreezeEnabled = bG and _T or _F
							local bH = by()
							if bH then
								bH.Anchored = bD.State.FreezeEnabled
								if bD.State.FreezeEnabled then
									bH.AssemblyLinearVelocity = _V3.zero
									bH.AssemblyAngularVelocity = _V3.zero
								end
							end
						end
						function bE.setSit(bG)
							bD.State.SitEnabled = bG and _T or _F
							local bH = bx()
							if bH then
								bH.Sit = bD.State.SitEnabled
							end
						end
						function bE.setBigHead(bG)
							bD.State.BigHeadEnabled = bG and _T or _F
							local bH = bw()
							if not bH then
								a7("Big Head", "Character unavailable", 3)
								return _F
							end
							local bI = bx()
							local bJ = (bI and bI:FindFirstChild("HeadScale")) or bH:FindFirstChild("HeadScale")
							if bJ and bJ:IsA("NumberValue") then
								bJ.Value = bD.State.BigHeadEnabled and 3 or 1
								return _T
							end
							if bD.State.BigHeadEnabled then
								a7("Big Head", "No HeadScale found (R6 avatar)", 3)
							end
							return _F
						end
						function bE.impulseLaunch(bG)
							local bH = by()
							if not bH then
								return _F
							end
							local bI = _tn(bG) or 320
							bH.AssemblyLinearVelocity = _vn(math.random(-35, 35), bI, math.random(-35, 35))
							return _T
						end
						function bE.setFlyMode(bG)
							bD.State.FlyMode = _ts(bG or "BodyVelocity (Camera)")
							local bH = a6()
							if bD.State.FlyMode ~= "CFrame Glide" then
								bH._QD_flyFrame = nil
							end
						end
						function bE.destroyMovementHUD()
							local bG = bD.Runtime.HUD
							if bG.Gui then
								_pc(function()
									bG.Gui:Destroy()
								end)
								bG.Gui = nil
							end
							bG.WalkLabel = nil
							bG.JumpLabel = nil
							bG.SpeedLabel = nil
							bG.MeterLabel = nil
							bG.WalkActive = _F
							bG.JumpActive = _F
						end
						function bE.createMovementHUD()
							bE.destroyMovementHUD()
							if not bD.State.MovementHUDEnabled then
								return
							end
							local bG = _iw("ScreenGui")
							bG.Name = "_KH_MoveHUD"
							bG.IgnoreGuiInset = _T
							bG.DisplayOrder = 99950
							bG.ResetOnSpawn = _F
							bG.Parent = bi()
							local bH = _iw("Frame")
							bH.Name = "HUDPanel"
							bH.AnchorPoint = _v2(0, 1)
							bH.Position = _un(0, 16, 1, -18)
							bH.Size = _uo(230, 82)
							bH.BackgroundColor3 = _cr(16, 18, 24)
							bH.BackgroundTransparency = 0.2
							bH.BorderSizePixel = 0
							bH.Parent = bG
							local bI = _iw("UICorner")
							bI.CornerRadius = UDim.new(0, 8)
							bI.Parent = bH
							local bJ = _iw("UIStroke")
							bJ.Thickness = 1
							bJ.Color = _cr(70, 185, 255)
							bJ.Transparency = 0.4
							bJ.Parent = bH
							local bK = _iw("UIListLayout")
							bK.FillDirection = Enum.FillDirection.Vertical
							bK.Padding = UDim.new(0, 3)
							bK.SortOrder = Enum.SortOrder.LayoutOrder
							bK.Parent = bH
							local bL = _iw("UIPadding")
							bL.PaddingLeft = UDim.new(0, 10)
							bL.PaddingRight = UDim.new(0, 10)
							bL.PaddingTop = UDim.new(0, 7)
							bL.PaddingBottom = UDim.new(0, 7)
							bL.Parent = bH
							local function bM(bN, bO, bP, bQ)
								local bR = _iw("TextLabel")
								bR.Name = bN
								bR.LayoutOrder = bO
								bR.Size = _un(1, 0, 0, 15)
								bR.BackgroundTransparency = 1
								bR.Font = Enum.Font.GothamMedium
								bR.TextSize = 12
								bR.TextXAlignment = Enum.TextXAlignment.Left
								bR.TextColor3 = bQ
								bR.Text = bP
								bR.Parent = bH
								return bR
							end
							bD.Runtime.HUD.Gui = bG
							bD.Runtime.HUD.WalkLabel = bM("WalkFlag", 1, "Walk: Idle", _cr(180, 190, 210))
							bD.Runtime.HUD.JumpLabel = bM("JumpFlag", 2, "Air: Grounded", _cr(180, 190, 210))
							bD.Runtime.HUD.SpeedLabel = bM("SpeedStat", 3, "Vel: 0.0 st/s", _cr(120, 220, 255))
							bD.Runtime.HUD.MeterLabel = bM("MeterStat", 4, "Meter: --", _cr(140, 255, 165))
						end
						function bE.stepMovementHUD()
							local bG = bD.Runtime.HUD
							if not bD.State.MovementHUDEnabled or not bG.Gui or not bG.Gui.Parent then
								return
							end
							local bH = bx()
							local bI = by()
							if bH and bG.WalkLabel then
								local bJ = bH.MoveDirection.Magnitude > 0.05
								bG.WalkActive = bJ
								local st = bH:GetState()
								local bK = (
									st == Enum.HumanoidStateType.Jumping or st == Enum.HumanoidStateType.Freefall
								)
								bG.JumpActive = bK
								if bJ and not bK then
									bG.WalkLabel.LayoutOrder = 1
									bG.JumpLabel.LayoutOrder = 2
								elseif bK and not bJ then
									bG.JumpLabel.LayoutOrder = 1
									bG.WalkLabel.LayoutOrder = 2
								end
								bG.WalkLabel.Text = bJ and _sf("Walk: Moving (WS %d)", _mf(bH.WalkSpeed))
									or _sf("Walk: Idle (WS %d)", _mf(bH.WalkSpeed))
								bG.WalkLabel.TextColor3 = bJ and _cr(125, 245, 180) or _cr(175, 185, 200)
								bG.JumpLabel.Text = bK and "Air: Jumping / Freefall" or "Air: Grounded"
								bG.JumpLabel.TextColor3 = bK and _cr(255, 215, 110) or _cr(175, 185, 200)
							end
							if bI and bG.SpeedLabel then
								local v = bI.AssemblyLinearVelocity
								local bJ = _vn(v.X, 0, v.Z).Magnitude
								bG.SpeedLabel.Text = _sf("Vel: %.1f st/s | Y: %.1f", bJ, v.Y)
							end
							if bG.MeterLabel then
								local mt = bD.Runtime.MeterTelemetry
								if mt.LastMeterValue > 0 then
									bG.MeterLabel.Text = _sf(
										"Meter: %.1f / %.1f (%d ms)",
										mt.LastMeterValue,
										mt.LastTargetValue,
										_mf(mt.CurrentPingMs)
									)
								else
									bG.MeterLabel.Text = _sf("Meter: Idle (%d ms)", _mf(mt.CurrentPingMs))
								end
							end
						end
						function bE.stepRender(dt)
							local bG = bw()
							local bH = bG and bG:FindFirstChildOfClass("Humanoid")
							local bI = bG and (bG:FindFirstChild("HumanoidRootPart") or bG.PrimaryPart)
							if not bH or not bI or bH.Health <= 0 then
								return
							end
							if bD.State.CFrameSpeedMode and (aF.QDSpeed or bD.State.SpeedhackEnabled) then
								local bJ = bH.MoveDirection
								if bJ.Magnitude > 0.01 then
									local bK = bD.State.SpeedhackEnabled and bD.State.SpeedhackWalkSpeed
										or (aF.SpeedhackSpeed or 24)
									local bL = _mx(0, bK - bH.WalkSpeed)
									if bL > 0.25 then
										bI.CFrame = bI.CFrame + (bJ.Unit * bL * dt)
									end
								end
							end
							if aF.Fly then
								local bJ = workspace and workspace.CurrentCamera
								local bK = bD.State.FlyMode
								if bJ and bK == "CFrame Glide" then
									local bL = a6()
									bL._QD_flyFrame = _T
									local bM = _V3.zero
									if aM:IsKeyDown(Enum.KeyCode.W) then
										bM += bJ.CFrame.LookVector
									end
									if aM:IsKeyDown(Enum.KeyCode.S) then
										bM -= bJ.CFrame.LookVector
									end
									if aM:IsKeyDown(Enum.KeyCode.D) then
										bM += bJ.CFrame.RightVector
									end
									if aM:IsKeyDown(Enum.KeyCode.A) then
										bM -= bJ.CFrame.RightVector
									end
									if aM:IsKeyDown(Enum.KeyCode.Space) then
										bM += _vn(0, 1, 0)
									end
									if aM:IsKeyDown(Enum.KeyCode.LeftControl) then
										bM -= _vn(0, 1, 0)
									end
									local bN = aF.FlySpeed or 65
									if bM.Magnitude > 0 then
										bI.CFrame = _cf(bI.Position + bM.Unit * bN * dt) * bJ.CFrame.Rotation
									else
										bI.CFrame = _cf(bI.Position) * bJ.CFrame.Rotation
									end
									if aG.FlyBV and aG.FlyBV.Parent then
										aG.FlyBV.Velocity = _V3.zero
									end
									bI.AssemblyLinearVelocity = _V3.zero
								elseif bJ and bK == "Horizontal Lock" then
									local bL = _vn(bJ.CFrame.LookVector.X, 0, bJ.CFrame.LookVector.Z)
									local bM = _vn(bJ.CFrame.RightVector.X, 0, bJ.CFrame.RightVector.Z)
									local bN = _V3.zero
									if bL.Magnitude > 0.001 then
										bL = bL.Unit
									end
									if bM.Magnitude > 0.001 then
										bM = bM.Unit
									end
									if aM:IsKeyDown(Enum.KeyCode.W) then
										bN += bL
									end
									if aM:IsKeyDown(Enum.KeyCode.S) then
										bN -= bL
									end
									if aM:IsKeyDown(Enum.KeyCode.D) then
										bN += bM
									end
									if aM:IsKeyDown(Enum.KeyCode.A) then
										bN -= bM
									end
									if aM:IsKeyDown(Enum.KeyCode.Space) then
										bN += _vn(0, 1, 0)
									end
									if aM:IsKeyDown(Enum.KeyCode.LeftControl) then
										bN -= _vn(0, 1, 0)
									end
									if bN.Magnitude > 0 then
										bN = bN.Unit
									end
									if aG.FlyBV and aG.FlyBV.Parent then
										aG.FlyBV.Velocity = bN * (aF.FlySpeed or 65)
									end
								end
							end
						end
						function bE.stepHeartbeat()
							local bG = bw()
							local bH = bG and bG:FindFirstChildOfClass("Humanoid")
							local bI = bG and (bG:FindFirstChild("HumanoidRootPart") or bG.PrimaryPart)
							if bD.State.SpeedhackEnabled and bH then
								if bH.WalkSpeed ~= bD.State.SpeedhackWalkSpeed then
									bH.WalkSpeed = bD.State.SpeedhackWalkSpeed
								end
							end
							if bD.State.JumpFixEnabled and bH then
								bE.applyJumpFix()
							end
							if bD.State.FreezeEnabled and bI then
								if not bI.Anchored then
									bI.Anchored = _T
								end
								bI.AssemblyLinearVelocity = _V3.zero
								bI.AssemblyAngularVelocity = _V3.zero
							end
							if bD.State.SitEnabled and bH then
								if not bH.Sit then
									bH.Sit = _T
								end
							end
							bE.stepMovementHUD()
						end
						if aX then
							local bG = aX:AddGroupbox("Speed & Physics Extensions", "gauge")
							bk(bG, "CFrameSpeedMode", {
								Text = "CFrame Speed (MoveDir)",
								Description = "Applies extra horizontal CFrame velocity along MoveDirection",
								Default = _F,
								Callback = function(bH)
									bD.State.CFrameSpeedMode = bH
								end,
							})
							bk(bG, "Speedhack", {
								Text = "Speedhack (WalkSpeed Lock)",
								Description = "Move faster than normal walk speed",
								Default = _F,
								Callback = function(bH)
									bD.State.SpeedhackEnabled = bH
									if bH then
										bE.setWalkSpeed(bD.State.SpeedhackWalkSpeed)
									else
										bE.resetWalkSpeed()
									end
								end,
							})
							bl(bG, "SpeedhackWalkSpeed", {
								Text = "Speedhack Speed",
								Default = 32,
								Min = 0,
								Max = 500,
								Decimals = 0,
								Callback = function(bH)
									bD.State.SpeedhackWalkSpeed = _mc(_tn(bH) or 32, 0, 500)
									if bD.State.SpeedhackEnabled then
										bE.setWalkSpeed(bD.State.SpeedhackWalkSpeed)
									end
								end,
							})
							bn(bG, "WalkSpeedInput", {
								Text = "WalkSpeed (e.g. 50)",
								Placeholder = "Enter speed 0-500",
								Default = "32",
								Callback = function(bH)
									bD.State.WalkSpeedInputText = _ts(bH or "")
								end,
							})
							bq(bG, {
								Text = "Set speed",
								Func = function()
									local n = _tn(bD.State.WalkSpeedInputText) or 16
									local bH = bE.setWalkSpeed(n)
									if
										aC
										and aC.Options
										and aC.Options.SpeedhackWalkSpeed
										and aC.Options.SpeedhackWalkSpeed.SetValue
									then
										_pc(aC.Options.SpeedhackWalkSpeed.SetValue, aC.Options.SpeedhackWalkSpeed, bH)
									end
									if aC and aC.Options and aC.Options.Speedhack and aC.Options.Speedhack.SetValue then
										_pc(aC.Options.Speedhack.SetValue, aC.Options.Speedhack, _T)
									end
								end,
							}, {
								Text = "Reset speed",
								Func = function()
									bE.resetWalkSpeed()
								end,
							})
							bk(bG, "JumpFix", {
								Text = "Jump Fix",
								Description = "Jump even when the game tries to stop you",
								Default = _F,
								Callback = function(bH)
									bD.State.JumpFixEnabled = bH
									if bH then
										bE.applyJumpFix()
									end
								end,
							})
							bq(bG, {
								Text = "Impulse Launch",
								Func = function()
									bE.impulseLaunch(320)
								end,
							}, {
								Text = "Nudge Up (+3)",
								Func = function()
									bF.nudgeUp(3)
								end,
							})
							local bH = aX:AddGroupbox("Flight, Visibility & States", "sparkles")
							bm(bH, "FlyMode", {
								Text = "Fly Mode",
								Description = "Choose how fly direction works",
								Values = { "BodyVelocity (Camera)", "CFrame Glide", "Horizontal Lock" },
								Default = "BodyVelocity (Camera)",
								Callback = function(bI)
									bE.setFlyMode(bI)
								end,
							})
							local bI = bk(bH, "Invisibility", {
								Text = "Invisible",
								Description = "Become invisible to other players",
								Default = _F,
								Callback = function(bJ)
									bE.setInvisibility(bJ)
								end,
							})
							bs(bI, { Mode = "Toggle" })
							local bJ = bk(bH, "Freeze", {
								Text = "Freeze",
								Description = "Anchors your HumanoidRootPart in place",
								Default = _F,
								Callback = function(bK)
									bE.setFreeze(bK)
								end,
							})
							bs(bJ, { Mode = "Toggle" })
							bk(bH, "Sit", {
								Text = "Sit",
								Description = "Forces your character into Sit state",
								Default = _F,
								Callback = function(bK)
									bE.setSit(bK)
								end,
							})
							bk(bH, "BigHead", {
								Text = "Big head",
								Description = "Scales your character HeadScale up (R15)",
								Default = _F,
								Callback = function(bK)
									bE.setBigHead(bK)
								end,
							})
							bk(bH, "MovementStateHUD", {
								Text = "Movement & Meter HUD",
								Description = "Shows live WalkFlag, JumpFlag, Velocity and Meter readout",
								Default = _F,
								Callback = function(bK)
									bD.State.MovementHUDEnabled = bK
									if bK then
										bE.createMovementHUD()
									else
										bE.destroyMovementHUD()
									end
								end,
							})
						end
					end
					do
						local bE = bD.Teleport
						local bF = bD.Zero
						local function bG()
							if not bd(bz) then
								bc(bz)
							end
							if not bd(bA) then
								bc(bA)
							end
						end
						local function bH()
							local bI = { "-- None --" }
							if type(aB.getPlayerNames) == "function" then
								for _, bJ in _ip(aB.getPlayerNames()) do
									_tin(bI, bJ)
								end
							else
								local bJ = {}
								for _, bK in _ip(aK:GetPlayers()) do
									if bK ~= aT then
										_tin(bJ, bK.Name)
									end
								end
								table.sort(bJ)
								for _, bK in _ip(bJ) do
									_tin(bI, bK)
								end
							end
							return bI
						end
						function bE.refreshTargetDropdowns()
							local bI = bH()
							if aC and aC.Options then
								if aC.Options.AttachTargetPlayer and aC.Options.AttachTargetPlayer.SetValues then
									_pc(aC.Options.AttachTargetPlayer.SetValues, aC.Options.AttachTargetPlayer, bI)
								end
								if aC.Options.SpectateTarget and aC.Options.SpectateTarget.SetValues then
									_pc(aC.Options.SpectateTarget.SetValues, aC.Options.SpectateTarget, bI)
								end
							end
							if type(aB.refreshPlayerDropdowns) == "function" then
								_pc(aB.refreshPlayerDropdowns)
							end
						end
						function bE.resolveAttachTarget()
							local bI = bD.State.AttachTargetPlayer
							if type(bI) ~= "string" or bI == "" or bI == "-- None --" then
								bI = aF.AttachTarget
							end
							if type(bI) ~= "string" or bI == "" or bI == "-- None --" then
								return nil
							end
							return aK:FindFirstChild(bI)
						end
						function bE.attachToPlayer(bI)
							if type(bI) == "string" and bI ~= "-- None --" then
								bD.State.AttachTargetPlayer = bI
								aF.AttachTarget = bI
							end
							local bJ = bE.resolveAttachTarget()
							if not bJ or not bJ.Character then
								return _F
							end
							local bK = bJ.Character:FindFirstChild("HumanoidRootPart") or bJ.Character.PrimaryPart
							local bL = by()
							if not bK or not bL then
								return _F
							end
							local bM = bD.State.AttachMode
							local bN = _tn(bD.State.AttachDistance) or 4
							local bO = _tn(aF.AttachHeight) or 4
							local bP = bK.CFrame
							if bM == "Above" then
								bP = bK.CFrame * _cf(0, bO, 0)
							elseif bM == "Behind" then
								bP = bK.CFrame * _cf(0, 0.5, bN)
							elseif bM == "Front (Guard)" then
								bP = bK.CFrame * _cf(0, 0, -bN)
							elseif bM == "Weld Offset" then
								bP = bK.CFrame * _cf(0, bO, bN * 0.5)
							end
							if bD.State.AttachLookAt then
								local bQ = _vn(bK.Position.X, bP.Position.Y, bK.Position.Z)
								if (bQ - bP.Position).Magnitude > 0.05 then
									bP = _CF.lookAt(bP.Position, bQ)
								end
							end
							bL.CFrame = bP
							bL.AssemblyLinearVelocity = _V3.zero
							return _T
						end
						function bE.detachPlayer()
							aF.AttachPlayer = _F
							bt("AttachPlayer")
							if aC and aC.Options and aC.Options.AttachPlayer and aC.Options.AttachPlayer.SetValue then
								_pc(aC.Options.AttachPlayer.SetValue, aC.Options.AttachPlayer, _F)
							end
						end
						function bE.stopSpectate()
							bt("MoveGameplay_SpectateAdded")
							bD.State.SpectateEnabled = _F
							local bI = workspace and workspace.CurrentCamera
							local bJ = bx()
							if bI and bJ then
								bI.CameraSubject = bJ
								bI.CameraType = Enum.CameraType.Custom
							end
						end
						function bE.spectatePlayer(bI)
							bt("MoveGameplay_SpectateAdded")
							local bJ = _ts(bI or bD.State.SpectateTarget or "")
							if bJ == "" or bJ == "-- None --" then
								bE.stopSpectate()
								return _F
							end
							local bK = aK:FindFirstChild(bJ)
							local bL = workspace and workspace.CurrentCamera
							if not bK or not bL then
								bE.stopSpectate()
								return _F
							end
							bD.State.SpectateEnabled = _T
							bD.State.SpectateTarget = bJ
							local ch = bK.Character
							local bM = ch and ch:FindFirstChildOfClass("Humanoid")
							if bM then
								bL.CameraSubject = bM
								bL.CameraType = Enum.CameraType.Custom
							end
							if bK.CharacterAdded then
								bu(
									"MoveGameplay_SpectateAdded",
									bK.CharacterAdded:Connect(function(bN)
										if not bD.State.SpectateEnabled then
											return
										end
										_tkw(0.4)
										if not bD.State.SpectateEnabled or not bN or not bN.Parent then
											return
										end
										local h = bN:FindFirstChildOfClass("Humanoid")
										local c = workspace and workspace.CurrentCamera
										if h and c then
											c.CameraSubject = h
											c.CameraType = Enum.CameraType.Custom
										end
									end)
								)
							end
							return _T
						end
						function bE.tweenTo(bI, bJ, bK)
							if bD.State.TweenMode == "Instant" then
								return bF.tp(bI, bK)
							end
							return bF.glide(bI, bJ or bD.State.TweenSpeed, bK)
						end
						function bE.cancelTween()
							bF.cancelTween()
						end
						function bE.clickTPToMouse()
							local bI = workspace and workspace.CurrentCamera
							local bJ = by()
							local bK = bw()
							if not bI or not bJ then
								return _F
							end
							local bL = aM:GetMouseLocation()
							local bM = bI:ViewportPointToRay(bL.X, bL.Y)
							local bN = _RP.new()
							bN.FilterType = Enum.RaycastFilterType.Exclude
							bN.FilterDescendantsInstances = bK and { bK } or {}
							local bO = workspace:Raycast(bM.Origin, bM.Direction * 2500, bN)
							if not bO then
								return _F
							end
							local bP = bO.Position + _vn(0, 3, 0)
							if bD.State.ClickTPUseTween then
								return bF.glide(bP, bD.State.TweenSpeed, _V3.zero)
							end
							return bF.tp(bP, _V3.zero)
						end
						function bE.lockPosition(bI)
							bD.State.LockCurrentPosition = bI and _T or _F
							if bD.State.LockCurrentPosition then
								local bJ = by()
								if bJ then
									bD.State.LockedCFrame = bJ.CFrame
								end
							else
								bD.State.LockedCFrame = nil
							end
						end
						function bE.resetPosition()
							local bI = by()
							if not bI then
								return _F
							end
							if bD.State.LockedCFrame then
								bI.CFrame = bD.State.LockedCFrame
								bI.AssemblyLinearVelocity = _V3.zero
								return _T
							end
							local spawn = workspace and workspace:FindFirstChildWhichIsA("SpawnLocation", _T)
							if spawn then
								bI.CFrame = spawn.CFrame + _vn(0, 4, 0)
								bI.AssemblyLinearVelocity = _V3.zero
								return _T
							end
							return _F
						end
						function bE.bindTPOnDeath(bI)
							bD.State.TPOnDeath = bI and _T or _F
							bt("MoveGameplay_TPDeathChar")
							bt("MoveGameplay_TPDeathDied")
							if not bD.State.TPOnDeath then
								bD.State.LastAliveCFrame = nil
								return
							end
							local function bJ(ch)
								bt("MoveGameplay_TPDeathDied")
								if not ch then
									return
								end
								local bK = ch:FindFirstChildOfClass("Humanoid") or ch:WaitForChild("Humanoid", 5)
								local bL = ch:FindFirstChild("HumanoidRootPart")
									or ch:WaitForChild("HumanoidRootPart", 5)
								if not bK or not bL then
									return
								end
								if bK.Health > 0 then
									bD.State.LastAliveCFrame = bL.CFrame
								end
								if bK.Died then
									bu(
										"MoveGameplay_TPDeathDied",
										bK.Died:Connect(function()
											if not bD.State.TPOnDeath or not bD.State.LastAliveCFrame then
												return
											end
											local bM = bD.State.LastAliveCFrame
											if aT and aT.CharacterAdded then
												local bN
												bN = aT.CharacterAdded:Connect(function(bO)
													if bN then
														bN:Disconnect()
													end
													if not bD.State.TPOnDeath then
														return
													end
													local bP = bO:WaitForChild("HumanoidRootPart", 6)
													_tkw(0.25)
													if bP and bP.Parent and bD.State.TPOnDeath then
														bP.CFrame = bM
														bP.AssemblyLinearVelocity = _V3.zero
													end
												end)
												_tin(S.TempConnections, bN)
											end
										end)
									)
								end
							end
							local bK = bw()
							if bK then
								bJ(bK)
							end
							if aT and aT.CharacterAdded then
								bu(
									"MoveGameplay_TPDeathChar",
									aT.CharacterAdded:Connect(function(bL)
										if bD.State.TPOnDeath then
											_tkw(0.15)
											bJ(bL)
										end
									end)
								)
							end
						end
						function bE.saveRejoinSpotAndRejoin()
							if bD.Runtime.GameplayCooldowns.IsRejoining then
								return _F
							end
							bD.Runtime.GameplayCooldowns.IsRejoining = _T
							bG()
							local bI = by()
							if bI then
								local bJ = { place = game.PlaceId, at = os.time(), cf = { bI.CFrame:GetComponents() } }
								local bK, bL = _pc(aP.JSONEncode, aP, bJ)
								if bK and type(bL) == "string" then
									a9(bB, bL)
								end
							end
							a7("Rejoin Same Spot", "Rejoining server and saving position...", 3)
							_tkd(0.25, function()
								local bJ = _pc(aO.TeleportToPlaceInstance, aO, game.PlaceId, game.JobId, aT)
								if not bJ then
									bD.Runtime.GameplayCooldowns.IsRejoining = _F
									a7("Rejoin Same Spot", "Teleport request failed", 3)
								end
							end)
							return _T
						end
						function bE.restoreRejoinSpotIfRecent()
							if not bD.State.AutoRestoreRejoinSpot then
								return _F
							end
							if not a_(bB) then
								return _F
							end
							local bI = a8(bB)
							ba(bB)
							if not bI or bI == "" then
								return _F
							end
							local bJ, bK = _pc(aP.JSONDecode, aP, bI)
							if not bJ or type(bK) ~= "table" then
								return _F
							end
							if bK.place ~= game.PlaceId then
								return _F
							end
							local bL = os.time() - (_tn(bK.at) or 0)
							if bL > 300 or type(bK.cf) ~= "table" or #bK.cf < 12 then
								return _F
							end
							local _, bM = bF.wait(8)
							if not bM then
								return _F
							end
							local bN, bO = _pc(_CF.new, table.unpack(bK.cf, 1, 12))
							if bN and _tf(bO) == "CFrame" then
								bM.CFrame = bO
								bM.AssemblyLinearVelocity = _V3.zero
								a7("Rejoin Same Spot", "Restored saved spot from previous session", 3)
								return _T
							end
							return _F
						end
						local function bI()
							bG()
							if not a_(bC) then
								return {}
							end
							local bJ = a8(bC)
							if not bJ or bJ == "" then
								return {}
							end
							local bK, bL = _pc(aP.JSONDecode, aP, bJ)
							if bK and type(bL) == "table" then
								return bL
							end
							return {}
						end
						local function bJ()
							bG()
							local bK, bL = _pc(aP.JSONEncode, aP, bD.Runtime.SavedCourtSpots)
							if bK and type(bL) == "string" then
								a9(bC, bL)
							end
						end
						local function bK()
							local bL = {}
							for bM in _pr(bD.Runtime.SavedCourtSpots) do
								_tin(bL, bM)
							end
							table.sort(bL)
							if #bL == 0 then
								_tin(bL, "-- No Saved Spots --")
							end
							return bL
						end
						function bE.refreshSavedSpotDropdown()
							local bL = bK()
							if
								aC
								and aC.Options
								and aC.Options.SavedSpotList
								and aC.Options.SavedSpotList.SetValues
							then
								_pc(aC.Options.SavedSpotList.SetValues, aC.Options.SavedSpotList, bL)
							end
						end
						function bE.saveCourtSpot(bL)
							local bM = _ts(bL or bD.State.SavedSpotName or ""):match("^%s*(.-)%s*$")
							if bM == "" then
								bM = _sf("Spot_%d", _mf(os.clock() * 10) % 10000)
							end
							local bN = by()
							if not bN then
								a7("Court Spots", "Character root unavailable", 3)
								return _F
							end
							local bO = { bN.CFrame:GetComponents() }
							bD.Runtime.SavedCourtSpots[bM] = { place = game.PlaceId, cf = bO, savedAt = os.time() }
							bJ()
							bE.refreshSavedSpotDropdown()
							bD.State.SelectedSavedSpot = bM
							if aC and aC.Options and aC.Options.SavedSpotList and aC.Options.SavedSpotList.SetValue then
								_pc(aC.Options.SavedSpotList.SetValue, aC.Options.SavedSpotList, bM)
							end
							a7("Court Spots", "Saved spot: " .. bM, 3)
							return _T
						end
						function bE.teleportToSavedSpot(bL, bM)
							local bN = _ts(bL or bD.State.SelectedSavedSpot or "")
							local bO = bD.Runtime.SavedCourtSpots[bN]
							if not bO or type(bO.cf) ~= "table" or #bO.cf < 12 then
								a7("Court Spots", "Select a valid saved spot first", 3)
								return _F
							end
							local bP, bQ = _pc(_CF.new, table.unpack(bO.cf, 1, 12))
							if not bP or _tf(bQ) ~= "CFrame" then
								return _F
							end
							if bM then
								return bF.glide(bQ.Position, bD.State.TweenSpeed, _V3.zero)
							end
							local bR = by()
							if bR then
								bF.cancelTween()
								bR.CFrame = bQ
								bR.AssemblyLinearVelocity = _V3.zero
								return _T
							end
							return _F
						end
						function bE.deleteCourtSpot(bL)
							local bM = _ts(bL or bD.State.SelectedSavedSpot or "")
							if not bD.Runtime.SavedCourtSpots[bM] then
								return _F
							end
							bD.Runtime.SavedCourtSpots[bM] = nil
							bJ()
							bE.refreshSavedSpotDropdown()
							bD.State.SelectedSavedSpot = ""
							a7("Court Spots", "Deleted spot: " .. bM, 2)
							return _T
						end
						function bE.scanCourt(bL)
							local bM = bD.Runtime.CourtCache
							local bN = os.clock()
							if not bL and (bN - bM.LastScanAt) < 1.25 then
								return bM
							end
							bM.LastScanAt = bN
							local bO = {}
							local bP = {}
							local bQ = {}
							local bR = bw()
							if workspace then
								for _, bS in _ip(workspace:GetDescendants()) do
									if not bR or (bS ~= bR and not bS:IsDescendantOf(bR)) then
										local bT = bS.Name:lower()
										if bS:IsA("BasePart") then
											if
												bT:find("basketball", 1, _T)
												or bT == "ball"
												or bT:find("gameball", 1, _T)
												or (bT:find("ball", 1, _T) and bS.Shape == Enum.PartType.Ball)
											then
												_tin(bO, bS)
											elseif
												bT:find("hoop", 1, _T)
												or bT:find("rim", 1, _T)
												or bT:find("backboard", 1, _T)
												or bT == "goal"
												or bT:find("basket", 1, _T)
											then
												_tin(bP, bS)
											elseif
												bT:find("court", 1, _T)
												or bT:find("halfcourt", 1, _T)
												or bT:find("freethrow", 1, _T)
												or bT:find("threepoint", 1, _T)
												or bT:find("paint", 1, _T)
												or bT:find("pad", 1, _T)
												or bT:find("queue", 1, _T)
											then
												_tin(bQ, bS)
											end
										elseif bS:IsA("Model") then
											if
												bT:find("basketball", 1, _T)
												or bT == "ball"
												or bT:find("gameball", 1, _T)
											then
												local p = bS.PrimaryPart or bS:FindFirstChildWhichIsA("BasePart", _T)
												if p then
													_tin(bO, p)
												end
											elseif
												bT:find("hoop", 1, _T)
												or bT:find("rim", 1, _T)
												or bT:find("goal", 1, _T)
											then
												local p = bS:FindFirstChild("Rim", _T)
													or bS:FindFirstChild("Hoop", _T)
													or bS.PrimaryPart
													or bS:FindFirstChildWhichIsA("BasePart", _T)
												if p and p:IsA("BasePart") then
													_tin(bP, p)
												end
											elseif bT:find("court", 1, _T) then
												local p = bS.PrimaryPart or bS:FindFirstChildWhichIsA("BasePart", _T)
												if p then
													_tin(bQ, p)
												end
											end
										end
									end
								end
							end
							bM.Balls = bO
							bM.Hoops = bP
							bM.Spots = bQ
							return bM
						end
						function bE.resolveCourtSpotPosition(bL)
							local bM = bE.scanCourt(_F)
							local bN = by()
							local bO = bN and bN.Position or _V3.zero
							local bP = _ts(bL or bD.State.CourtSpotSelect or "Half Court")
							if bP == "Nearest Ball" then
								local b = bF.nearest(bM.Balls, math.huge)
								if b then
									return bF.pos(b)
								end
								return nil
							elseif bP == "Nearest Hoop" then
								local h = bF.nearest(bM.Hoops, math.huge)
								if h then
									return bF.pos(h)
								end
								return nil
							end
							local bQ = {}
							for _, h in _ip(bM.Hoops) do
								if _tf(h) == "Instance" and h.Parent then
									local p = bF.pos(h)
									if p then
										_tin(bQ, { inst = h, pos = p })
									end
								end
							end
							table.sort(bQ, function(a, b)
								if _ma(a.pos.X - b.pos.X) > 1 then
									return a.pos.X < b.pos.X
								end
								return a.pos.Z < b.pos.Z
							end)
							local bR = {}
							for _, bS in _ip(bQ) do
								local bT = _F
								for _, bU in _ip(bR) do
									if (bU.pos - bS.pos).Magnitude < 8 then
										bT = _T
										break
									end
								end
								if not bT then
									_tin(bR, bS)
								end
							end
							if #bR >= 2 then
								local h1 = bR[1].pos
								local h2 = bR[2].pos
								if #bR > 2 then
									table.sort(bR, function(a, b)
										return (a.pos - bO).Magnitude < (b.pos - bO).Magnitude
									end)
									h1 = bR[1].pos
									local bS = bR[2].pos
									local bT = math.huge
									for i = 2, #bR do
										local d = (bR[i].pos - h1).Magnitude
										if d >= 25 and d <= 160 and d < bT then
											bT = d
											bS = bR[i].pos
										end
									end
									h2 = bS
								end
								local bS = (h1 + h2) * 0.5
								local bT = _vn(h2.X - h1.X, 0, h2.Z - h1.Z)
								local bU = bT.Magnitude > 0.1 and bT.Unit or _vn(0, 0, 1)
								local bV = _vn(-bU.Z, 0, bU.X)
								local bW = bO.Y
								if bP == "Home Hoop" then
									return _vn(h1.X, bW, h1.Z) + bU * 4
								elseif bP == "Away Hoop" then
									return _vn(h2.X, bW, h2.Z) - bU * 4
								elseif bP == "Half Court" then
									return _vn(bS.X, bW, bS.Z)
								elseif bP == "Top of Key (3PT)" then
									local bX = (h1 - bO).Magnitude <= (h2 - bO).Magnitude and h1 or h2
									local bY = (bS - bX)
									local bZ = _vn(bY.X, 0, bY.Z).Unit
									return _vn(bX.X, bW, bX.Z) + bZ * 25
								elseif bP == "Left Corner (3PT)" then
									local bX = (h1 - bO).Magnitude <= (h2 - bO).Magnitude and h1 or h2
									local bY = _vn(bS.X - bX.X, 0, bS.Z - bX.Z).Unit
									local bZ = _vn(-bY.Z, 0, bY.X)
									return _vn(bX.X, bW, bX.Z) + bY * 6 + bZ * 22
								elseif bP == "Right Corner (3PT)" then
									local bX = (h1 - bO).Magnitude <= (h2 - bO).Magnitude and h1 or h2
									local bY = _vn(bS.X - bX.X, 0, bS.Z - bX.Z).Unit
									local bZ = _vn(-bY.Z, 0, bY.X)
									return _vn(bX.X, bW, bX.Z) + bY * 6 - bZ * 22
								elseif bP == "Free Throw Line" then
									local bX = (h1 - bO).Magnitude <= (h2 - bO).Magnitude and h1 or h2
									local bY = _vn(bS.X - bX.X, 0, bS.Z - bX.Z).Unit
									return _vn(bX.X, bW, bX.Z) + bY * 15
								elseif bP == "Paint / Under Rim" then
									local bX = (h1 - bO).Magnitude <= (h2 - bO).Magnitude and h1 or h2
									local bY = _vn(bS.X - bX.X, 0, bS.Z - bX.Z).Unit
									return _vn(bX.X, bW, bX.Z) + bY * 3.5
								end
							elseif #bR == 1 then
								local h = bR[1].pos
								return _vn(h.X, bO.Y, h.Z)
							end
							if #bM.Spots > 0 then
								local s = bF.nearest(bM.Spots, math.huge)
								if s then
									return bF.pos(s)
								end
							end
							return nil
						end
						function bE.teleportToCourtSpot(bL, bM)
							local bN = bE.resolveCourtSpotPosition(bL)
							if not bN then
								a7("Court Teleport", "Could not locate court geometry for: " .. _ts(bL), 3)
								return _F
							end
							if bM then
								return bF.glide(bN, bD.State.TweenSpeed, _vn(0, 2.5, 0))
							end
							return bF.tp(bN, _vn(0, 2.5, 0))
						end
						function bE.stepHeartbeat()
							if bD.State.TPOnDeath then
								local bL = bx()
								local bM = by()
								if bL and bM and bL.Health > 0 then
									bD.State.LastAliveCFrame = bM.CFrame
								end
							end
							if bD.State.LockCurrentPosition and bD.State.LockedCFrame then
								local bL = by()
								if bL and (bL.Position - bD.State.LockedCFrame.Position).Magnitude > 0.25 then
									bL.CFrame = bD.State.LockedCFrame
									bL.AssemblyLinearVelocity = _V3.zero
								end
							end
							if aF.AttachPlayer and bD.State.AttachMode ~= "Above" then
								bE.attachToPlayer(bD.State.AttachTargetPlayer)
							end
						end
						bD.Runtime.SavedCourtSpots = bI()
						bu(
							"MoveGameplay_ClickTPGlideHook",
							aM.InputBegan:Connect(function(bL, bM)
								if bM or S.Unloaded or (aC and aC.Unloaded) then
									return
								end
								if
									aF.ClickTP
									and bD.State.ClickTPUseTween
									and bL.UserInputType == Enum.UserInputType.MouseButton2
								then
									bE.clickTPToMouse()
								end
							end)
						)
						if aY then
							local bL = aY:AddGroupbox("Attach & Spectate Extensions", "users")
							bm(bL, "AttachTargetPlayer", {
								Text = "Attach Target Player",
								Description = "Choose a player to follow or spectate",
								Values = bH(),
								Default = "-- None --",
								Callback = function(bM)
									local bN = (type(bM) == "string" and bM ~= "-- None --") and bM or ""
									bD.State.AttachTargetPlayer = bN
									bD.State.SpectateTarget = bN
									if bN ~= "" then
										aF.AttachTarget = bN
									end
									if bD.State.SpectateEnabled then
										bE.spectatePlayer(bN)
									end
								end,
							})
							bm(bL, "AttachMode", {
								Text = "Attach Mode",
								Description = "Positioning offset around the attached player",
								Values = { "Above", "Behind", "Front (Guard)", "Weld Offset" },
								Default = "Above",
								Callback = function(bM)
									if type(bM) == "string" then
										bD.State.AttachMode = bM
									end
								end,
							})
							bl(bL, "AttachDistance", {
								Text = "Attach Distance",
								Default = 4,
								Min = 1,
								Max = 25,
								Decimals = 1,
								Callback = function(bM)
									bD.State.AttachDistance = _tn(bM) or 4
								end,
							})
							bk(bL, "AttachLookAt", {
								Text = "Face Attached Target",
								Default = _T,
								Callback = function(bM)
									bD.State.AttachLookAt = bM
								end,
							})
							bk(bL, "SpectateTarget", {
								Text = "Spectate Target",
								Description = "Locks camera onto the selected player",
								Default = _F,
								Callback = function(bM)
									if bM then
										local t = bD.State.SpectateTarget
										if t == "" then
											t = aF.AttachTarget
										end
										if not bE.spectatePlayer(t) then
											a7("Spectate", "Select a valid target player first", 3)
											if
												aC
												and aC.Options
												and aC.Options.SpectateTarget
												and aC.Options.SpectateTarget.SetValue
											then
												_pc(aC.Options.SpectateTarget.SetValue, aC.Options.SpectateTarget, _F)
											end
										end
									else
										bE.stopSpectate()
									end
								end,
							})
							local bM = aY:AddGroupbox("Glide, Position Lock & Rejoin", "compass")
							bm(bM, "TweenMode", {
								Text = "Tween Mode",
								Values = { "Smooth Glide", "Linear Step", "Instant" },
								Default = "Smooth Glide",
								Callback = function(bN)
									if type(bN) == "string" then
										bD.State.TweenMode = bN
									end
								end,
							})
							bl(bM, "TweenSpeed", {
								Text = "Tween Speed",
								Description = "Glide speed in studs per second",
								Default = 85,
								Min = 15,
								Max = 350,
								Decimals = 0,
								Callback = function(bN)
									bD.State.TweenSpeed = _tn(bN) or 85
								end,
							})
							bk(bM, "ClickTPUseTween", {
								Text = "Glide on Click TP",
								Description = "Smoothly glides instead of snapping when Click TP triggers",
								Default = _F,
								Callback = function(bN)
									bD.State.ClickTPUseTween = bN
								end,
							})
							bq(bM, {
								Text = "Tween to Target",
								Func = function()
									local bN = bE.resolveAttachTarget()
									if bN then
										bE.tweenTo(bN, bD.State.TweenSpeed, _vn(0, 3, 0))
									else
										a7("Tween", "Target player unavailable", 3)
									end
								end,
							}, {
								Text = "Cancel Tween",
								Description = "Stops a Tween To or Click TP on the way",
								Func = function()
									bE.cancelTween()
								end,
							})
							bo(bM, {
								Text = "Tween to Coordinates",
								Func = function()
									local bN = _ts(aF.CoordInput or "")
									local bO = bF.pos(bN)
									if bO then
										bE.tweenTo(bO, bD.State.TweenSpeed, _V3.zero)
									else
										a7("Tween", "Enter valid X, Y, Z coordinates first", 3)
									end
								end,
							})
							bk(bM, "LockCurrentPosition", {
								Text = "Lock Current Position",
								Description = "Holds your character at the locked CFrame",
								Default = _F,
								Callback = function(bN)
									bE.lockPosition(bN)
								end,
							})
							bk(bM, "TPOnDeath", {
								Text = "TP Back on Death",
								Description = "Returns you to your death location after respawning",
								Default = _F,
								Callback = function(bN)
									bE.bindTPOnDeath(bN)
								end,
							})
							bq(bM, {
								Text = "Reset Position",
								Func = function()
									if not bE.resetPosition() then
										a7("Position", "No locked position or spawn found", 3)
									end
								end,
							}, {
								Text = "Copy Position",
								Func = function()
									local bN = by()
									if bN then
										local p = bN.Position
										local bO = _sf("%.2f, %.2f, %.2f", p.X, p.Y, p.Z)
										be(bO)
										a7("Copy Position", bO, 3)
									end
								end,
							})
							bk(bM, "AutoRestoreRejoinSpot", {
								Text = "Auto Restore Rejoin Spot",
								Default = _T,
								Callback = function(bN)
									bD.State.AutoRestoreRejoinSpot = bN
								end,
							})
							bo(bM, {
								Text = "Rejoin Same Spot",
								Description = "Rejoins and puts you back here",
								Func = function()
									bE.saveRejoinSpotAndRejoin()
								end,
							})
							local bN = aY:AddGroupbox("Court Spots & Saved Locations", "map-pin")
							bm(bN, "CourtSpotSelect", {
								Text = "Court Spot",
								Values = {
									"Half Court",
									"Nearest Ball",
									"Nearest Hoop",
									"Home Hoop",
									"Away Hoop",
									"Top of Key (3PT)",
									"Left Corner (3PT)",
									"Right Corner (3PT)",
									"Free Throw Line",
									"Paint / Under Rim",
								},
								Default = "Half Court",
								Callback = function(bO)
									if type(bO) == "string" then
										bD.State.CourtSpotSelect = bO
									end
								end,
							})
							bq(bN, {
								Text = "TP Court Spot",
								Func = function()
									bE.teleportToCourtSpot(bD.State.CourtSpotSelect, _F)
								end,
							}, {
								Text = "Glide Court Spot",
								Func = function()
									bE.teleportToCourtSpot(bD.State.CourtSpotSelect, _T)
								end,
							})
							bn(bN, "SavedSpotName", {
								Text = "Spot Name",
								Placeholder = "e.g. Corner3_Left",
								Default = "",
								Callback = function(bO)
									bD.State.SavedSpotName = _ts(bO or "")
								end,
							})
							bm(bN, "SavedSpotList", {
								Text = "Saved Court Spots",
								Values = bK(),
								Default = nil,
								Callback = function(bO)
									if type(bO) == "string" and bO ~= "-- No Saved Spots --" then
										bD.State.SelectedSavedSpot = bO
									else
										bD.State.SelectedSavedSpot = ""
									end
								end,
							})
							bo(bN, {
								Text = "Save Current Spot",
								Description = "Saves your current court CFrame to disk",
								Func = function()
									bE.saveCourtSpot(bD.State.SavedSpotName)
								end,
							})
							bq(bN, {
								Text = "Go to Saved Spot",
								Func = function()
									bE.teleportToSavedSpot(bD.State.SelectedSavedSpot, _F)
								end,
							}, {
								Text = "Delete Spot",
								Color = "Danger",
								Func = function()
									bE.deleteCourtSpot(bD.State.SelectedSavedSpot)
								end,
							})
						end
					end
					do
						local bE = bD.Gameplay
						local bF = bD.Zero
						local bG = bD.Teleport
						local bH = { "FunnelMeter", "HorizontalMeter", "ShotMeter", "Meter", "TimingBar" }
						local bI = {
							SPACE = Enum.KeyCode.Space,
							LSHIFT = Enum.KeyCode.LeftShift,
							SHIFT = Enum.KeyCode.LeftShift,
							RSHIFT = Enum.KeyCode.RightShift,
							LCTRL = Enum.KeyCode.LeftControl,
							CTRL = Enum.KeyCode.LeftControl,
							TAB = Enum.KeyCode.Tab,
							MB1 = "MB1",
							LMB = "MB1",
							CLICK = "MB1",
							MB2 = "MB2",
							RMB = "MB2",
						}
						local bJ = {
							["Crossover Loop"] = { "Z", "X" },
							["Behind-the-Back"] = { "C", "Z", "C" },
							["Spin Move"] = { "Q", "E", "Z" },
							["Stepback 3PT"] = { "S", "X", "C" },
							["Momentum Hesitation"] = { "Z", "LSHIFT", "X" },
						}
						local function bK(bL)
							local bM = _ts(bL or ""):match("^%s*(.-)%s*$"):upper()
							if bM == "" then
								return nil
							end
							if bI[bM] ~= nil then
								return bI[bM]
							end
							local ok, kc = _pc(function()
								return Enum.KeyCode[bM]
							end)
							if ok and _tf(kc) == "EnumItem" then
								return kc
							end
							return nil
						end
						local function bL(bM, bN)
							local bO = bK(bM)
							if not bO then
								return _F
							end
							local bP = _mc(_tn(bN) or 0.045, 0.015, 0.25)
							if bO == "MB1" or bO == "MB2" then
								local bQ = bO == "MB1" and 0 or 1
								_pc(aR.SendMouseButtonEvent, aR, 0, 0, bQ, _T, game, 0)
								_tkd(bP, function()
									_pc(aR.SendMouseButtonEvent, aR, 0, 0, bQ, _F, game, 0)
								end)
								return _T
							end
							_pc(aR.SendKeyEvent, aR, _T, bO, _F, game)
							_tkd(bP, function()
								_pc(aR.SendKeyEvent, aR, _F, bO, _F, game)
							end)
							return _T
						end
						local function bM()
							local bN = 0
							if a2 then
								_pc(function()
									local bO = a2:FindFirstChild("Network")
									local bP = bO and bO:FindFirstChild("ServerStatsItem")
									local bQ = bP and bP:FindFirstChild("Data Ping")
									if bQ and type(bQ.GetValue) == "function" then
										bN = _tn(bQ:GetValue()) or 0
									end
								end)
							end
							bD.Runtime.MeterTelemetry.CurrentPingMs = bN
							return bN
						end
						local function bN(bO)
							local bP = _tn(bO) or aF.ReleaseThreshold or 98
							if bD.State.PingCompensatedRelease then
								local bQ = bM()
								local bR = _tn(bD.State.ReleaseLatencyBiasMs) or 0
								local bS = ((bQ * 0.5) + bR) * 0.14
								return _mc(bP - bS, 55, 105)
							end
							local bQ = (_tn(bD.State.ReleaseLatencyBiasMs) or 0) * 0.14
							return _mc(bP - bQ, 55, 105)
						end
						local function bO(bP)
							local mt = bD.Runtime.MeterTelemetry
							mt.LastGreenAt = os.clock()
							mt.TotalReleases += 1
							if type(aB.triggerReleaseInput) == "function" then
								aB.triggerReleaseInput()
								return
							end
							_pc(aR.SendKeyEvent, aR, _F, Enum.KeyCode.E, _F, game)
							if aM:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
								_pc(aR.SendMouseButtonEvent, aR, 0, 0, 0, _F, game, 0)
							end
							local bQ = a5("mouse1release")
							if type(bQ) == "function" then
								_pc(bQ)
							end
						end
						local function bP(bQ)
							if _tf(bQ) ~= "Instance" or not bQ.Parent then
								return
							end
							local mt = bD.Runtime.MeterTelemetry
							local bR = bQ:GetAttribute("MeterTiming")
							if type(bR) == "number" then
								local bS = bQ:GetAttribute("TargetTiming")
									or bQ:GetAttribute("GreenTiming")
									or bQ:GetAttribute("SweetSpot")
								local bT = type(bS) == "number" and bS or (aF.ReleaseThreshold or 98)
								local bU = bN(bT)
								mt.LastMeterValue = bR
								mt.LastTargetValue = bU
								if aF.AutoRelease and bR >= bU then
									bO(bQ.Name)
								end
								return
							end
							if bD.State.FunnelMeterWatch and bQ:IsA("GuiObject") and bQ.Visible then
								local bS = bQ.Name:lower()
								if
									bS == "fill"
									or bS == "bar"
									or bS == "progress"
									or bS == "meterbar"
									or bS == "indicator"
								then
									local bT = bQ.Parent
									if bT and bT:IsA("GuiObject") and bT.Visible then
										local bU = bT.Name:lower()
										if
											bU:find("funnelmeter", 1, _T)
											or bU:find("horizontalmeter", 1, _T)
											or bU:find("shotmeter", 1, _T)
										then
											local bV = _mx(bQ.Size.X.Scale, bQ.Size.Y.Scale) * 100
											if bV > 1 and bV <= 120 then
												local bW = bN(aF.ReleaseThreshold or 98)
												mt.LastMeterValue = bV
												mt.LastTargetValue = bW
												if aF.AutoRelease and bV >= bW then
													bO(bT.Name)
												end
											end
										end
									end
								end
							end
						end
						local function bQ(bR)
							if _tf(bR) ~= "Instance" then
								return
							end
							local mt = bD.Runtime.MeterTelemetry
							if mt.WatchedObjects[bR] then
								return
							end
							local bS = _F
							if bR:GetAttribute("MeterTiming") ~= nil then
								bS = _T
							else
								for _, bT in _ip(bH) do
									if bR.Name == bT then
										bS = _T
										break
									end
								end
							end
							if not bS then
								return
							end
							mt.WatchedObjects[bR] = _T
							mt.WatchedCount += 1
							if bR:GetAttribute("MeterTiming") ~= nil then
								local bT = bR:GetAttributeChangedSignal("MeterTiming")
								if bT then
									_tin(
										S.TempConnections,
										bT:Connect(function()
											if aF.AutoRelease or bD.State.FunnelMeterWatch then
												bP(bR)
											end
										end)
									)
								end
							end
							if bR:IsA("GuiObject") then
								for _, bT in _ip(bR:GetDescendants()) do
									if bT:IsA("GuiObject") then
										mt.WatchedObjects[bT] = _T
										local bU = bT:GetPropertyChangedSignal("Size")
										if bU then
											_tin(
												S.TempConnections,
												bU:Connect(function()
													if aF.AutoRelease and bD.State.FunnelMeterWatch then
														bP(bT)
													end
												end)
											)
										end
									end
								end
							end
						end
						function bE.attachMeterWatchersExtended()
							bt("MoveGameplay_GuiMeter")
							bt("MoveGameplay_CharMeter")
							if aT then
								bQ(aT)
								local bR = aT:FindFirstChildOfClass("PlayerGui")
								if bR then
									for _, bS in _ip(bH) do
										local bT = bR:FindFirstChild(bS, _T)
										if bT then
											bQ(bT)
										end
									end
									for _, bS in _ip(bR:GetDescendants()) do
										if bS:GetAttribute("MeterTiming") ~= nil then
											bQ(bS)
										end
									end
									bu(
										"MoveGameplay_GuiMeter",
										bR.DescendantAdded:Connect(function(bS)
											if not aF.AutoRelease and not bD.State.FunnelMeterWatch then
												return
											end
											for _, bT in _ip(bH) do
												if bS.Name == bT or bS:GetAttribute("MeterTiming") ~= nil then
													bQ(bS)
													break
												end
											end
										end)
									)
								end
							end
							local bR = bw()
							if bR then
								bQ(bR)
								for _, bS in _ip(bH) do
									local bT = bR:FindFirstChild(bS, _T)
									if bT then
										bQ(bT)
									end
								end
								for _, bS in _ip(bR:GetDescendants()) do
									if bS:GetAttribute("MeterTiming") ~= nil then
										bQ(bS)
									end
								end
								bu(
									"MoveGameplay_CharMeter",
									bR.DescendantAdded:Connect(function(bS)
										if bS:GetAttribute("MeterTiming") ~= nil then
											bQ(bS)
										else
											for _, bT in _ip(bH) do
												if bS.Name == bT then
													bQ(bS)
													break
												end
											end
										end
									end)
								)
							end
						end
						local function bR()
							local bS = bG.scanCourt(_F)
							local bT = by()
							local bU = bT and bT.Position or _V3.zero
							local bV = nil
							local bW = math.huge
							for _, b in _ip(bS.Balls) do
								if _tf(b) == "Instance" and b.Parent then
									local d = (b.Position - bU).Magnitude
									if d < bW then
										bW = d
										bV = b
									end
								end
							end
							local bX = nil
							local bY = 7.5
							if bV then
								local bZ = bV:GetAttribute("Owner")
									or bV:GetAttribute("Carrier")
									or bV:GetAttribute("Holder")
								if type(bZ) == "string" and bZ ~= "" then
									local b0 = aK:FindFirstChild(bZ)
									if b0 and b0 ~= aT then
										bX = b0
									end
								end
								if not bX then
									for _, b0 in _ip(aK:GetPlayers()) do
										if b0 ~= aT and b0.Character then
											local b1 = b0.Character:FindFirstChild("HumanoidRootPart")
											if b1 then
												local b2 = (b1.Position - bV.Position).Magnitude
												if b2 < bY then
													bY = b2
													bX = b0
												end
											end
										end
									end
								end
							end
							return bV, bX
						end
						local function bS(bT)
							local bU = bG.scanCourt(_F)
							local bV = nil
							local bW = math.huge
							local bX = bT or (by() and by().Position) or _V3.zero
							for _, h in _ip(bU.Hoops) do
								if _tf(h) == "Instance" and h.Parent then
									local p = h.Position
									local d = (p - bX).Magnitude
									if d < bW then
										bW = d
										bV = p
									end
								end
							end
							return bV
						end
						local function bT(bU)
							if not bU or not bU.Character then
								return _F
							end
							local ch = bU.Character
							if
								ch:GetAttribute("Shooting") == _T
								or ch:GetAttribute("MeterTiming") ~= nil
								or bU:GetAttribute("Shooting") == _T
							then
								return _T
							end
							local bV = ch:FindFirstChildOfClass("Humanoid")
							if not bV then
								return _F
							end
							local st = bV:GetState()
							if st == Enum.HumanoidStateType.Jumping then
								return _T
							end
							local bW = bV:FindFirstChildOfClass("Animator")
							if bW then
								for _, bX in _ip(bW:GetPlayingAnimationTracks()) do
									local bY = bX.Animation
									local bZ = (bX.Name .. " " .. (bY and bY.Name or "")):lower()
									if
										bZ:find("shoot", 1, _T)
										or bZ:find("dunk", 1, _T)
										or bZ:find("layup", 1, _T)
										or bZ:find("jumper", 1, _T)
										or bZ:find("release", 1, _T)
									then
										return _T
									end
								end
							end
							return _F
						end
						local function bU()
							return aM:IsKeyDown(Enum.KeyCode.W)
								or aM:IsKeyDown(Enum.KeyCode.A)
								or aM:IsKeyDown(Enum.KeyCode.S)
								or aM:IsKeyDown(Enum.KeyCode.D)
						end
						function bE.stepAutoGuard(dt)
							if not bD.State.AutoGuard then
								return
							end
							local bV = bx()
							local bW = by()
							if not bV or not bW or bV.Health <= 0 then
								return
							end
							if bU() then
								return
							end
							local bX, bY = bR()
							local bZ = bY
							if not bZ then
								local b0 = bD.State.AutoGuardRange
								for _, b1 in _ip(aK:GetPlayers()) do
									if b1 ~= aT and b1.Character then
										local tr = b1.Character:FindFirstChild("HumanoidRootPart")
										local th = b1.Character:FindFirstChildOfClass("Humanoid")
										if tr and th and th.Health > 0 then
											local d = (tr.Position - bW.Position).Magnitude
											if d <= b0 then
												b0 = d
												bZ = b1
											end
										end
									end
								end
							end
							if not bZ or not bZ.Character then
								return
							end
							local b0 = bZ.Character:FindFirstChild("HumanoidRootPart")
							if not b0 then
								return
							end
							local b1 = (b0.Position - bW.Position).Magnitude
							if b1 > bD.State.AutoGuardRange then
								return
							end
							local b2 = b0.Position
							if bD.State.AutoGuardPredict then
								b2 = b2 + (b0.AssemblyLinearVelocity * 0.14)
							end
							local b3 = bS(b2)
							local b4
							if b3 then
								local b5 = _vn(b3.X - b2.X, 0, b3.Z - b2.Z)
								local b6 = b5.Magnitude > 0.1 and b5.Unit or b0.CFrame.LookVector
								b4 = _vn(b2.X, bW.Position.Y, b2.Z) + b6 * bD.State.AutoGuardDistance
							else
								local b5 = _vn(b0.CFrame.LookVector.X, 0, b0.CFrame.LookVector.Z)
								local b6 = b5.Magnitude > 0.1 and b5.Unit or _vn(0, 0, -1)
								b4 = _vn(b2.X, bW.Position.Y, b2.Z) + b6 * bD.State.AutoGuardDistance
							end
							local b5 = _vn(b4.X - bW.Position.X, 0, b4.Z - bW.Position.Z)
							if b5.Magnitude > 0.6 then
								bV:MoveTo(b4)
								local b6 = _mc(bD.State.AutoGuardResponsiveness, 0.1, 1)
								if b5.Magnitude < 16 then
									local b7 = b5.Unit * _mn(b5.Magnitude, (bV.WalkSpeed * 0.55) * b6 * dt)
									bW.CFrame = bW.CFrame + b7
								end
							end
							if bD.State.AutoGuardFaceBall then
								local b6 = bX and bX.Position or b2
								local b7 = _vn(b6.X, bW.Position.Y, b6.Z)
								if (b7 - bW.Position).Magnitude > 0.2 then
									local b8 = _CF.lookAt(bW.Position, b7)
									bW.CFrame = bW.CFrame:Lerp(b8, _mc(dt * 14, 0, 1))
								end
							end
						end
						function bE.stepChaseBall()
							if not bD.State.AutoChaseBall then
								return
							end
							if bU() then
								return
							end
							local bV = bx()
							local bW = by()
							if not bV or not bW or bV.Health <= 0 then
								return
							end
							local bX, bY = bR()
							if not bX then
								return
							end
							if bD.State.ChaseLooseOnly and bY ~= nil then
								return
							end
							local bZ = (bX.Position - bW.Position).Magnitude
							if bZ > bD.State.ChaseBallRange or bZ < 2 then
								return
							end
							local b0 = bX.Position + (bX.AssemblyLinearVelocity * 0.18)
							bV:MoveTo(_vn(b0.X, bW.Position.Y, b0.Z))
						end
						function bE.stepReboundBlockSteal()
							local bV = bx()
							local bW = by()
							if not bV or not bW or bV.Health <= 0 then
								return
							end
							local bX = os.clock()
							local cd = bD.Runtime.GameplayCooldowns
							local bY, bZ = bR()
							if bD.State.AutoRebound and bY and (bX - cd.LastReboundAt) >= 0.45 then
								local b0 =
									_vn(bY.Position.X - bW.Position.X, 0, bY.Position.Z - bW.Position.Z).Magnitude
								local b1 = bY.Position.Y - bW.Position.Y
								local b2 = bY.AssemblyLinearVelocity.Y <= 8
								if b0 <= bD.State.ReboundRange and bZ == nil then
									if bD.State.AutoReboundBoxOut and not bU() and b0 > 2.5 then
										bV:MoveTo(_vn(bY.Position.X, bW.Position.Y, bY.Position.Z))
									end
									if b0 <= 9.5 and b1 >= bD.State.ReboundMinHeight and b2 then
										cd.LastReboundAt = bX
										bV.Jump = _T
										bL("E", 0.05)
									end
								end
							end
							if bD.State.AutoBlock and (bX - cd.LastBlockAt) >= 0.65 then
								for _, b0 in _ip(aK:GetPlayers()) do
									if b0 ~= aT and b0.Character then
										local tr = b0.Character:FindFirstChild("HumanoidRootPart")
										if tr and (tr.Position - bW.Position).Magnitude <= bD.State.BlockRange then
											if bT(b0) then
												cd.LastBlockAt = bX
												local b1 = _mc(bD.State.BlockReactionDelay, 0, 0.35)
												_tkd(b1, function()
													if not bD.State.AutoBlock then
														return
													end
													local h = bx()
													local r = by()
													if h and r and h.Health > 0 and tr.Parent then
														local b2 = _vn(tr.Position.X, r.Position.Y, tr.Position.Z)
														if (b2 - r.Position).Magnitude > 0.2 then
															r.CFrame = _CF.lookAt(r.Position, b2)
														end
														h.Jump = _T
														bL("E", 0.06)
													end
												end)
												break
											end
										end
									end
								end
							end
							if
								bD.State.AutoSteal
								and bZ
								and bZ.Character
								and (bX - cd.LastStealAt) >= bD.State.StealCooldown
							then
								local tr = bZ.Character:FindFirstChild("HumanoidRootPart")
								if tr and (tr.Position - bW.Position).Magnitude <= bD.State.StealRange then
									cd.LastStealAt = bX
									bL("F", 0.045)
									bL("MB1", 0.04)
								end
							end
						end
						function bE.stepBallMagnet(dt)
							if not bD.State.BallMagnet then
								return
							end
							local bV = by()
							if not bV then
								return
							end
							local bW = os.clock()
							local cd = bD.Runtime.GameplayCooldowns
							local bX, bY = bR()
							if not bX or bY ~= nil then
								return
							end
							local bZ = (bX.Position - bV.Position).Magnitude
							if bZ > bD.State.MagnetRange then
								return
							end
							local b0 = bD.State.MagnetMode
							if b0 == "TouchInterest" then
								if (bW - cd.LastMagnetAt) >= 0.08 then
									cd.LastMagnetAt = bW
									bF.touch(bX)
								end
							elseif b0 == "Velocity Pull" then
								if not bX.Anchored then
									local b1 = (bV.Position - bX.Position)
									if b1.Magnitude > 0.2 then
										bX.AssemblyLinearVelocity = b1.Unit * bD.State.MagnetStrength
									end
								end
							elseif b0 == "CFrame Reach" then
								if not bX.Anchored and bZ > 1.5 then
									local b1 = (bV.Position - bX.Position).Unit * _mn(bZ, bD.State.MagnetStrength * dt)
									bX.CFrame = bX.CFrame + b1
									bF.touch(bX)
								end
							end
						end
						function bE.triggerDribbleMacro(bV)
							local cd = bD.Runtime.GameplayCooldowns
							if cd.DribbleBusy then
								return _F
							end
							local bW = _ts(bV or bD.State.DribbleMacroPreset or "Crossover Loop")
							local bX = bJ[bW]
							if bW == "Custom Sequence" or not bX then
								bX = {}
								for bY in _ts(bD.State.CustomDribbleCombo or "Z, X, C"):gmatch("[^,]+") do
									local bZ = bY:match("^%s*(.-)%s*$")
									if bZ ~= "" then
										_tin(bX, bZ)
									end
								end
							end
							if #bX == 0 then
								return _F
							end
							cd.DribbleBusy = _T
							local bY = _mc((_tn(bD.State.DribbleIntervalMs) or 260) / 1000, 0.08, 1.5)
							_tks(function()
								for _, bZ in _ip(bX) do
									if S.Unloaded or (aC and aC.Unloaded) then
										break
									end
									bL(bZ, 0.045)
									_tkw(bY)
								end
								cd.DribbleBusy = _F
							end)
							return _T
						end
						function bE.stepAutoDribble()
							if not bD.State.AutoDribble then
								return
							end
							local cd = bD.Runtime.GameplayCooldowns
							if cd.DribbleBusy then
								return
							end
							local bV = os.clock()
							local bW = _mc((_tn(bD.State.DribbleIntervalMs) or 260) / 1000, 0.08, 1.5)
							if (bV - cd.LastDribbleAt) < bW then
								return
							end
							local bX = _ts(bD.State.DribbleMacroPreset or "Crossover Loop")
							local bY = bJ[bX]
							if bX == "Custom Sequence" or not bY then
								bY = {}
								for bZ in _ts(bD.State.CustomDribbleCombo or "Z, X, C"):gmatch("[^,]+") do
									local b0 = bZ:match("^%s*(.-)%s*$")
									if b0 ~= "" then
										_tin(bY, b0)
									end
								end
							end
							if #bY == 0 then
								return
							end
							if cd.DribbleStepIndex > #bY then
								cd.DribbleStepIndex = 1
							end
							cd.LastDribbleAt = bV
							bL(bY[cd.DribbleStepIndex], 0.045)
							cd.DribbleStepIndex += 1
						end
						function bE.stepRakNetPulse()
							if not bD.State.RakNetPulse then
								return
							end
							local rk = a5("raknet")
							if type(rk) ~= "table" then
								return
							end
							local bV = os.clock()
							local cd = bD.Runtime.GameplayCooldowns
							local bW = _mc((_tn(bD.State.RakNetPulseMs) or 120) / 1000, 0.03, 1.0)
							if (bV - cd.LastRakPulseAt) < bW then
								return
							end
							cd.LastRakPulseAt = bV
							if not aG.RakNetSendFn then
								aG.RakNetSendFn = function()
									return _F
								end
							end
							if aG.RakNetHooked then
								if type(rk.remove_send_hook) == "function" then
									_pc(rk.remove_send_hook, aG.RakNetSendFn)
								end
								aG.RakNetHooked = _F
							else
								if type(rk.add_send_hook) == "function" then
									_pc(rk.add_send_hook, aG.RakNetSendFn)
									aG.RakNetHooked = _T
								end
							end
						end
						function bE.getCourtTelemetry()
							local bV = bG.scanCourt(_F)
							local bW, bX = bR()
							local bY = by()
							local bZ = (bW and bY) and (bW.Position - bY.Position).Magnitude or -1
							return {
								BallsFound = #bV.Balls,
								HoopsFound = #bV.Hoops,
								SpotsFound = #bV.Spots,
								NearestBallDist = bZ,
								BallHandler = bX and bX.Name or "Loose",
								Meter = bD.Runtime.MeterTelemetry,
							}
						end
						function bE.stepHeartbeat(dt)
							bM()
							if aF.AutoRelease or bD.State.FunnelMeterWatch then
								for bV in _pr(bD.Runtime.MeterTelemetry.WatchedObjects) do
									if _tf(bV) == "Instance" and bV.Parent then
										bP(bV)
									else
										bD.Runtime.MeterTelemetry.WatchedObjects[bV] = nil
									end
								end
							end
							bE.stepAutoGuard(dt)
							bE.stepChaseBall()
							bE.stepReboundBlockSteal()
							bE.stepBallMagnet(dt)
							bE.stepAutoDribble()
							bE.stepRakNetPulse()
						end
						if aT and aT.CharacterAdded then
							bu(
								"MoveGameplay_RespawnPersist",
								aT.CharacterAdded:Connect(function(bV)
									_tkw(0.25)
									if S.Unloaded or (aC and aC.Unloaded) then
										return
									end
									if bD.State.InvisibilityEnabled then
										bD.Movement.setInvisibility(_T)
									end
									if bD.State.JumpFixEnabled then
										bD.Movement.applyJumpFix()
									end
									if bD.State.SpeedhackEnabled then
										bD.Movement.setWalkSpeed(bD.State.SpeedhackWalkSpeed)
									end
									if bD.State.BigHeadEnabled then
										bD.Movement.setBigHead(_T)
									end
									if aF.AutoRelease or bD.State.FunnelMeterWatch then
										bE.attachMeterWatchersExtended()
									end
									if aF.NoAnims then
										local bW = bV:FindFirstChildOfClass("Humanoid")
										local bX = bW and bW:FindFirstChildOfClass("Animator")
										if bX then
											for _, bY in _ip(bX:GetPlayingAnimationTracks()) do
												_pc(bY.Stop, bY, 0)
											end
										end
									end
								end)
							)
						end
						if aZ then
							local bV = aZ:AddGroupbox("Meter & Timing Extensions", "timer")
							bk(bV, "FunnelMeterWatch", {
								Text = "Watch Funnel / Horizontal Meter",
								Description = "Monitors FunnelMeter, HorizontalMeter and ShotMeter UI bars",
								Default = _T,
								Callback = function(bW)
									bD.State.FunnelMeterWatch = bW
									if bW then
										bE.attachMeterWatchersExtended()
									end
								end,
							})
							bk(bV, "PingCompensatedRelease", {
								Text = "Ping-Compensated Release",
								Description = "Scales release threshold dynamically from live Data Ping",
								Default = _F,
								Callback = function(bW)
									bD.State.PingCompensatedRelease = bW
								end,
							})
							bl(bV, "ReleaseLatencyBiasMs", {
								Text = "Release Bias (ms)",
								Description = "Extra early release lead in milliseconds",
								Default = 0,
								Min = -60,
								Max = 140,
								Decimals = 0,
								Callback = function(bW)
									bD.State.ReleaseLatencyBiasMs = _tn(bW) or 0
								end,
							})
							bk(bV, "RakNetPulse", {
								Text = "RakNet Pulse Desync",
								Description = "Cycles outbound RakNet send hook at pulse interval",
								Default = _F,
								Callback = function(bW)
									bD.State.RakNetPulse = bW
									local rk = a5("raknet")
									if bW and type(rk) ~= "table" then
										bD.State.RakNetPulse = _F
										a7("RakNet Pulse", "RakNet not found on this executor", 3)
										if
											aC
											and aC.Options
											and aC.Options.RakNetPulse
											and aC.Options.RakNetPulse.SetValue
										then
											_pc(aC.Options.RakNetPulse.SetValue, aC.Options.RakNetPulse, _F)
										end
									elseif
										not bW
										and aG.RakNetHooked
										and type(rk) == "table"
										and type(rk.remove_send_hook) == "function"
									then
										if aG.RakNetSendFn then
											_pc(rk.remove_send_hook, aG.RakNetSendFn)
										end
										aG.RakNetHooked = _F
									end
								end,
							})
							bl(bV, "RakNetPulseMs", {
								Text = "Pulse Interval (ms)",
								Default = 120,
								Min = 30,
								Max = 500,
								Decimals = 0,
								Callback = function(bW)
									bD.State.RakNetPulseMs = _tn(bW) or 120
								end,
							})
							local bW = aZ:AddGroupbox("Auto Guard & Defense", "shield-alert")
							local bX = bk(bW, "AutoGuard", {
								Text = "Auto Guard",
								Description = "Positions your defender between the ball handler and hoop",
								Default = _F,
								Callback = function(bY)
									bD.State.AutoGuard = bY
								end,
							})
							bs(bX, { Mode = "Toggle" })
							bl(bW, "AutoGuardRange", {
								Text = "Guard Range",
								Default = 45,
								Min = 10,
								Max = 120,
								Decimals = 0,
								Callback = function(bY)
									bD.State.AutoGuardRange = _tn(bY) or 45
								end,
							})
							bl(bW, "AutoGuardDistance", {
								Text = "Guard Cushion",
								Default = 4.5,
								Min = 2,
								Max = 14,
								Decimals = 1,
								Callback = function(bY)
									bD.State.AutoGuardDistance = _tn(bY) or 4.5
								end,
							})
							bl(bW, "AutoGuardResponsiveness", {
								Text = "Guard Responsiveness",
								Default = 0.85,
								Min = 0.1,
								Max = 1.0,
								Decimals = 2,
								Callback = function(bY)
									bD.State.AutoGuardResponsiveness = _tn(bY) or 0.85
								end,
							})
							bk(bW, "AutoGuardPredict", {
								Text = "Predict Handler Velocity",
								Default = _T,
								Callback = function(bY)
									bD.State.AutoGuardPredict = bY
								end,
							})
							bk(bW, "AutoGuardFaceBall", {
								Text = "Face Ball / Handler",
								Default = _T,
								Callback = function(bY)
									bD.State.AutoGuardFaceBall = bY
								end,
							})
							local bY = bk(bW, "AutoBlock", {
								Text = "Auto Block",
								Description = "Jumps and contests when nearby opponents start a shot",
								Default = _F,
								Callback = function(bZ)
									bD.State.AutoBlock = bZ
								end,
							})
							bs(bY, { Mode = "Toggle" })
							bl(bW, "BlockRange", {
								Text = "Block Range",
								Default = 18,
								Min = 5,
								Max = 40,
								Decimals = 0,
								Callback = function(bZ)
									bD.State.BlockRange = _tn(bZ) or 18
								end,
							})
							bl(bW, "BlockReactionDelay", {
								Text = "Block Delay (s)",
								Default = 0.06,
								Min = 0.0,
								Max = 0.35,
								Decimals = 2,
								Callback = function(bZ)
									bD.State.BlockReactionDelay = _tn(bZ) or 0.06
								end,
							})
							local bZ = bk(bW, "AutoSteal", {
								Text = "Auto Steal",
								Description = "Triggers steal timing when ball handler is within reach",
								Default = _F,
								Callback = function(b0)
									bD.State.AutoSteal = b0
								end,
							})
							bs(bZ, { Mode = "Toggle" })
							bl(bW, "StealRange", {
								Text = "Steal Range",
								Default = 11,
								Min = 4,
								Max = 25,
								Decimals = 0,
								Callback = function(b0)
									bD.State.StealRange = _tn(b0) or 11
								end,
							})
							bl(bW, "StealCooldown", {
								Text = "Steal Cooldown (s)",
								Default = 0.65,
								Min = 0.2,
								Max = 2.5,
								Decimals = 2,
								Callback = function(b0)
									bD.State.StealCooldown = _tn(b0) or 0.65
								end,
							})
							local b0 = aZ:AddGroupbox("Rebound, Magnet & Dribble Macros", "activity")
							local b1 = bk(b0, "AutoChaseBall", {
								Text = "Auto Chase Ball",
								Description = "Moves toward loose basketballs automatically",
								Default = _F,
								Callback = function(b2)
									bD.State.AutoChaseBall = b2
								end,
							})
							bs(b1, { Mode = "Toggle" })
							bl(b0, "ChaseBallRange", {
								Text = "Chase Range",
								Default = 90,
								Min = 15,
								Max = 250,
								Decimals = 0,
								Callback = function(b2)
									bD.State.ChaseBallRange = _tn(b2) or 90
								end,
							})
							bk(b0, "ChaseLooseOnly", {
								Text = "Loose Balls Only",
								Default = _T,
								Callback = function(b2)
									bD.State.ChaseLooseOnly = b2
								end,
							})
							bk(b0, "AutoRebound", {
								Text = "Auto Rebound",
								Description = "Boxes out and jumps to grab descending airborne balls",
								Default = _F,
								Callback = function(b2)
									bD.State.AutoRebound = b2
								end,
							})
							bl(b0, "ReboundRange", {
								Text = "Rebound Range",
								Default = 28,
								Min = 8,
								Max = 65,
								Decimals = 0,
								Callback = function(b2)
									bD.State.ReboundRange = _tn(b2) or 28
								end,
							})
							bl(b0, "ReboundMinHeight", {
								Text = "Min Ball Height",
								Default = 6.5,
								Min = 2,
								Max = 24,
								Decimals = 1,
								Callback = function(b2)
									bD.State.ReboundMinHeight = _tn(b2) or 6.5
								end,
							})
							bk(b0, "AutoReboundBoxOut", {
								Text = "Auto Box-Out Move",
								Default = _T,
								Callback = function(b2)
									bD.State.AutoReboundBoxOut = b2
								end,
							})
							local b2 = bk(b0, "BallMagnet", {
								Text = "Ball Magnet",
								Description = "Assists loose ball pickup within magnet range",
								Default = _F,
								Callback = function(b3)
									bD.State.BallMagnet = b3
								end,
							})
							bs(b2, { Mode = "Toggle" })
							bm(b0, "MagnetMode", {
								Text = "Magnet Mode",
								Values = { "TouchInterest", "Velocity Pull", "CFrame Reach" },
								Default = "TouchInterest",
								Callback = function(b3)
									if type(b3) == "string" then
										bD.State.MagnetMode = b3
									end
								end,
							})
							bl(b0, "MagnetRange", {
								Text = "Magnet Range",
								Default = 18,
								Min = 4,
								Max = 60,
								Decimals = 0,
								Callback = function(b3)
									bD.State.MagnetRange = _tn(b3) or 18
								end,
							})
							bl(b0, "MagnetStrength", {
								Text = "Magnet Pull Speed",
								Default = 48,
								Min = 10,
								Max = 150,
								Decimals = 0,
								Callback = function(b3)
									bD.State.MagnetStrength = _tn(b3) or 48
								end,
							})
							local b3 = bk(b0, "AutoDribble", {
								Text = "Auto Dribble Macro",
								Description = "Cycles dribble combo key sequences automatically",
								Default = _F,
								Callback = function(b4)
									bD.State.AutoDribble = b4
								end,
							})
							bs(b3, { Mode = "Toggle" })
							bm(b0, "DribbleMacroPreset", {
								Text = "Dribble Preset",
								Values = {
									"Crossover Loop",
									"Behind-the-Back",
									"Spin Move",
									"Stepback 3PT",
									"Momentum Hesitation",
									"Custom Sequence",
								},
								Default = "Crossover Loop",
								Callback = function(b4)
									if type(b4) == "string" then
										bD.State.DribbleMacroPreset = b4
									end
								end,
							})
							bl(b0, "DribbleIntervalMs", {
								Text = "Macro Interval (ms)",
								Default = 260,
								Min = 80,
								Max = 1000,
								Decimals = 0,
								Callback = function(b4)
									bD.State.DribbleIntervalMs = _tn(b4) or 260
								end,
							})
							bn(b0, "CustomDribbleCombo", {
								Text = "Custom Combo Keys",
								Placeholder = "e.g. Z, X, C",
								Default = "Z, X, C",
								Callback = function(b4)
									bD.State.CustomDribbleCombo = _ts(b4 or "Z, X, C")
								end,
							})
							bq(b0, {
								Text = "Run Dribble Once",
								Func = function()
									bE.triggerDribbleMacro()
								end,
							}, {
								Text = "Scan Court Objects",
								Func = function()
									local b4 = bE.getCourtTelemetry()
									a7(
										"Court Scanner",
										_sf(
											"Balls: %d | Hoops: %d | Spots: %d",
											b4.BallsFound,
											b4.HoopsFound,
											b4.SpotsFound
										),
										3
									)
								end,
							})
						end
					end
					do
						local function bE(dt)
							if S.Unloaded or (aC and aC.Unloaded) then
								return
							end
							local bF = _tn(dt) or 0.016
							aV("MoveGameplayExt:MovementStep", bD.Movement.stepHeartbeat, bF)
							aV("MoveGameplayExt:TeleportStep", bD.Teleport.stepHeartbeat, bF)
							aV("MoveGameplayExt:GameplayStep", bD.Gameplay.stepHeartbeat, bF)
						end
						local function bF(dt)
							if S.Unloaded or (aC and aC.Unloaded) then
								return
							end
							local bG = _tn(dt) or 0.016
							aV("MoveGameplayExt:MovementRender", bD.Movement.stepRender, bG)
						end
						local function bG()
							for bH, bI in _pr(bD.State) do
								if type(bI) == "boolean" then
									bD.State[bH] = _F
								end
							end
							_pc(bD.Zero.cancelTween)
							_pc(bD.Movement.setInvisibility, _F)
							_pc(bD.Movement.setFreeze, _F)
							_pc(bD.Movement.setSit, _F)
							_pc(bD.Movement.setBigHead, _F)
							_pc(bD.Movement.destroyMovementHUD)
							local bH = bx()
							if bH then
								bH.WalkSpeed = aG.WalkSpeed or 16
							end
							_pc(bD.Teleport.stopSpectate)
							local bI = a6()
							bI._QD_flyFrame = nil
							if aG.RakNetHooked then
								local rk = a5("raknet")
								if
									type(rk) == "table"
									and type(rk.remove_send_hook) == "function"
									and aG.RakNetSendFn
								then
									_pc(rk.remove_send_hook, aG.RakNetSendFn)
								end
								aG.RakNetHooked = _F
							end
							for _, bJ in _ip({
								"MoveGameplay_ActiveGlide",
								"MoveGameplay_InvisDesc",
								"MoveGameplay_SpectateAdded",
								"MoveGameplay_TPDeathChar",
								"MoveGameplay_TPDeathDied",
								"MoveGameplay_ClickTPGlideHook",
								"MoveGameplay_GuiMeter",
								"MoveGameplay_CharMeter",
								"MoveGameplay_RespawnPersist",
								"MoveGameplayPlrAdded",
								"MoveGameplayPlrRemoving",
							}) do
								bt(bJ)
							end
						end
						_tin(S.StepHooks, { name = "MoveGameplayExt:Step", fn = bE })
						_tin(S.RenderHooks, { name = "MoveGameplayExt:Render", fn = bF })
						_tin(S.UnloadHooks, bG)
						if aK and aK.PlayerAdded then
							bu(
								"MoveGameplayPlrAdded",
								aK.PlayerAdded:Connect(function()
									bD.Teleport.refreshTargetDropdowns()
								end)
							)
						end
						if aK and aK.PlayerRemoving then
							bu(
								"MoveGameplayPlrRemoving",
								aK.PlayerRemoving:Connect(function(bH)
									if bD.State.SpectateEnabled and bH and bH.Name == bD.State.SpectateTarget then
										bD.Teleport.stopSpectate()
									end
									bD.Teleport.refreshTargetDropdowns()
								end)
							)
						end
						task.defer(function()
							if S.Unloaded or (aC and aC.Unloaded) then
								return
							end
							aV("MoveGameplayExt:MeterWatchInit", bD.Gameplay.attachMeterWatchersExtended)
							aV("MoveGameplayExt:CourtScanInit", bD.Teleport.scanCourt, _T)
							aV("MoveGameplayExt:RejoinSpotRestore", bD.Teleport.restoreRejoinSpotIfRecent)
						end)
					end
				end
			end)()
			if type(aA) == "function" then
				aA(az)
			end
		end
		do
			local aA = (function()
				return function(aB)
					if type(aB) ~= "table" then
						return
					end
					local aC = aB.Library
					local aD = aB.Window
					local aE = aB.Tabs or {}
					local S = aB.S or {}
					local aF = aB.State or {}
					local aG = aB.SavedOriginals or {}
					local aH = aB.Connections or {}
					local aI = _ts(aB.CLEAN_SLUG or "Sequence_Basketball_BETA")
					local function aJ(aK)
						if aB[aK] ~= nil then
							return aB[aK]
						end
						if type(aB.Services) == "table" and aB.Services[aK] ~= nil then
							return aB.Services[aK]
						end
						local ok, aL = _pc(function()
							return game:GetService(aK)
						end)
						return ok and aL or nil
					end
					local aK = aJ("Players")
					local aL = aJ("RunService")
					local aM = aJ("UserInputService")
					local aN = aJ("TweenService")
					local aO = aJ("Lighting")
					local aP = aJ("TeleportService")
					local aQ = aJ("HttpService")
					local aR = aJ("Stats")
					local aS = aJ("GuiService")
					local aT = aJ("MarketplaceService")
					local aU = aJ("VirtualUser")
					local aV = aJ("VirtualInputManager")
					local aW = aJ("TextService")
					local aX = aJ("CoreGui")
					local aY = aJ("Workspace") or workspace
					local aZ = aB.LocalPlayer or (aK and aK.LocalPlayer)
					local a0 = aB.safeCall
						or function(a1, fn, ...)
							local ok, a2 = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:" .. aI .. "] " .. _ts(a1) .. ": " .. _ts(a2))
							end
							return ok, a2
						end
					local a1 = aB.getFlag
						or function(a2, a3)
							if type(aF) == "table" and aF[a2] ~= nil then
								return aF[a2]
							end
							local a4 = aC and aC.Flags
							if type(a4) == "table" and a4[a2] ~= nil then
								return a4[a2]
							end
							local a5 = aC and aC.Options and aC.Options[a2]
							if type(a5) == "table" and a5.Value ~= nil then
								return a5.Value
							end
							local a6 = aC and aC.Toggles and aC.Toggles[a2]
							if type(a6) == "table" and a6.Value ~= nil then
								return a6.Value
							end
							return a3
						end
					local a2 = aE.ESPTab or aB.ESPTab
					local a3 = aE.WorldTab or aB.WorldTab
					local a4 = aE.UtilityTab or aB.UtilityTab
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					local a5 = aB.VisualsExt or {}
					aB.VisualsExt = a5
					a5.ModuleConnections = a5.ModuleConnections or {}
					local function a6(a7)
						local a8 = (type(getgenv) == "function" and getgenv)
							or (type(_G) == "table" and _rg(_G, "getgenv"))
						if type(a8) == "function" then
							local ok, a9 = _pc(a8)
							if ok and type(a9) == "table" then
								local v = _rg(a9, a7)
								if v ~= nil then
									return v
								end
							end
						end
						if type(getfenv) == "function" then
							local a9, a_ = _pc(getfenv, 0)
							if a9 and type(a_) == "table" then
								local fv = _rg(a_, a7)
								if fv ~= nil then
									return fv
								end
							end
						end
						return type(_G) == "table" and _rg(_G, a7) or nil
					end
					local function a7(a8, a9)
						local a_ = (type(getgenv) == "function" and getgenv)
							or (type(_G) == "table" and _rg(_G, "getgenv"))
						if type(a_) == "function" then
							local ok, ba = _pc(a_)
							if ok and type(ba) == "table" then
								_rs(ba, a8, a9)
								return
							end
						end
						_rs(_G, a8, a9)
					end
					local a8 = {}
					a5.Helpers = a8
					do
						local function a9(a_)
							if not a_ or not aC then
								return _F
							end
							local ba = type(aC.Options) == "table" and aC.Options[a_] ~= nil
							local bc = type(aC.Toggles) == "table" and aC.Toggles[a_] ~= nil
							return (not ba) and not bc
						end
						a8.isControlMissing = a9
						local function a_(ba)
							if not ba or not aC then
								return nil
							end
							if type(aC.Options) == "table" and aC.Options[ba] ~= nil then
								return aC.Options[ba]
							end
							if type(aC.Toggles) == "table" and aC.Toggles[ba] ~= nil then
								return aC.Toggles[ba]
							end
							return nil
						end
						a8.getControl = a_
						local function ba(bc, bd, be)
							if not bc then
								return nil
							end
							if type(bc.Groupboxes) == "table" then
								for _, gb in _ip(bc.Groupboxes) do
									if type(gb) == "table" and (gb.Title == bd or gb.Name == bd) then
										return gb
									end
								end
							end
							if type(bc.AddGroupbox) == "function" then
								return bc:AddGroupbox(bd, be)
							end
							return nil
						end
						a8.getOrCreateGroupbox = ba
						local function bc(bd, be, bf)
							if not bd or type(bd.AddToggle) ~= "function" then
								return nil
							end
							if not a9(be) then
								return a_(be)
							end
							if aF[be] == nil and bf and bf.Default ~= nil then
								aF[be] = bf.Default
							end
							return bd:AddToggle(be, bf)
						end
						a8.addToggleSafe = bc
						local function bd(be, bf, bh)
							if not be or type(be.AddSlider) ~= "function" then
								return nil
							end
							if not a9(bf) then
								return a_(bf)
							end
							if aF[bf] == nil and bh and bh.Default ~= nil then
								aF[bf] = bh.Default
							end
							return be:AddSlider(bf, bh)
						end
						a8.addSliderSafe = bd
						local function be(bf, bh, bi)
							if not bf or type(bf.AddDropdown) ~= "function" then
								return nil
							end
							if not a9(bh) then
								return a_(bh)
							end
							if aF[bh] == nil and bi and bi.Default ~= nil then
								aF[bh] = bi.Default
							end
							return bf:AddDropdown(bh, bi)
						end
						a8.addDropdownSafe = be
						local function bf(bh, bi, bj)
							if not bh or type(bh.AddColorPicker) ~= "function" then
								return nil
							end
							if not a9(bi) then
								return a_(bi)
							end
							if aF[bi] == nil and bj and bj.Default ~= nil then
								aF[bi] = bj.Default
							end
							return bh:AddColorPicker(bi, bj)
						end
						a8.addColorPickerSafe = bf
						local function bh(bi, bj, bk)
							if not bi or type(bi.AddInput) ~= "function" then
								return nil
							end
							if not a9(bj) then
								return a_(bj)
							end
							if aF[bj] == nil and bk and bk.Default ~= nil then
								aF[bj] = bk.Default
							end
							return bi:AddInput(bj, bk)
						end
						a8.addInputSafe = bh
						local function bi(bj, bk)
							if not bj or type(bj.AddButton) ~= "function" then
								return nil
							end
							return bj:AddButton(bk)
						end
						a8.addButtonSafe = bi
						local function bj(bk, bl, fn)
							if not bl or type(fn) ~= "function" then
								return nil
							end
							local bm = a5.ModuleConnections[bk]
							if bm then
								_pc(function()
									bm:Disconnect()
								end)
								a5.ModuleConnections[bk] = nil
							end
							local ok, bn = _pc(function()
								return bl:Connect(fn)
							end)
							if ok and bn then
								a5.ModuleConnections[bk] = bn
								return bn
							end
							return nil
						end
						a8.trackConn = bj
						local function bk(bl)
							local bm = a5.ModuleConnections[bl]
							if bm then
								_pc(function()
									bm:Disconnect()
								end)
								a5.ModuleConnections[bl] = nil
							end
						end
						a8.clearTrackedConn = bk
						local function bl(bm, fn)
							if type(fn) ~= "function" then
								return
							end
							for _, bn in _ip(S.StepHooks) do
								if type(bn) == "table" and bn.name == bm then
									bn.fn = fn
									return
								end
							end
							_tin(S.StepHooks, { name = bm, fn = fn })
						end
						a8.registerStepHook = bl
						local function bm(bn, fn)
							if type(fn) ~= "function" then
								return
							end
							for _, bo in _ip(S.RenderHooks) do
								if type(bo) == "table" and bo.name == bn then
									bo.fn = fn
									return
								end
							end
							_tin(S.RenderHooks, { name = bn, fn = fn })
						end
						a8.registerRenderHook = bm
						local function bn(fn)
							if type(fn) == "function" then
								_tin(S.UnloadHooks, fn)
							end
						end
						a8.registerUnloadHook = bn
						local function bo()
							local ws = aY or workspace
							return ws and ws.CurrentCamera or nil
						end
						a8.getCamera = bo
						local function bq()
							if not aZ then
								return nil
							end
							return aZ.Character
						end
						a8.getCharacter = bq
						local function br(bs)
							local c = bs or bq()
							if not c then
								return nil
							end
							return c:FindFirstChildOfClass("Humanoid")
						end
						a8.getHumanoid = br
						local function bs(bt)
							local c = bt or bq()
							if not c then
								return nil
							end
							return c:FindFirstChild("HumanoidRootPart")
								or c.PrimaryPart
								or c:FindFirstChild("Torso")
								or c:FindFirstChild("UpperTorso")
						end
						a8.getRoot = bs
						local function bt()
							if type(aB.getGuiParent) == "function" then
								local ok, bu = _pc(aB.getGuiParent)
								if ok and _tf(bu) == "Instance" then
									return bu
								end
							end
							local bu = a6("gethui")
							if type(bu) == "function" then
								local ok, bw = _pc(bu)
								if ok and _tf(bw) == "Instance" then
									return bw
								end
							end
							local bw = _pc(function()
								local bx = _iw("Folder")
								bx.Parent = aX
								bx:Destroy()
							end)
							if bw and aX then
								return aX
							end
							if aZ then
								return aZ:FindFirstChildOfClass("PlayerGui")
							end
							return aX
						end
						a8.getGuiParent = bt
						local function bu(bw, bx, by, bz)
							if aC and type(aC.Notify) == "function" then
								_pc(function()
									aC:Notify({
										Title = _ts(bw or "Katalyst"),
										Description = _ts(bx or ""),
										Type = by or "Info",
										Time = _tn(bz) or 3,
									})
								end)
							end
						end
						a8.safeNotify = bu
						local function bw(bx)
							local fn = a6("setclipboard") or a6("toclipboard")
							if type(fn) == "function" then
								return _pc(fn, _ts(bx or ""))
							end
							return _F
						end
						a8.safeSetClipboard = bw
						local function bx(by)
							local bz = a6("isfolder")
							local bA = a6("makefolder")
							if type(bA) ~= "function" then
								return _F
							end
							local bB = ""
							for bC in _ts(by or ""):gmatch("[^/\\]+") do
								bB = (bB == "") and bC or (bB .. "/" .. bC)
								local bD = _F
								if type(bz) == "function" then
									local ok, bE = _pc(bz, bB)
									bD = ok and bE == _T
								end
								if not bD then
									_pc(bA, bB)
								end
							end
							return _T
						end
						a8.ensureFolder = bx
						local function by(bz)
							local bA = a6("isfile")
							local bB = a6("readfile")
							if type(bB) ~= "function" then
								return nil
							end
							if type(bA) == "function" then
								local bC, bD = _pc(bA, bz)
								if not bC or not bD then
									return nil
								end
							end
							local ok, bC = _pc(bB, bz)
							if ok and type(bC) == "string" then
								return bC
							end
							return nil
						end
						a8.safeReadFile = by
						local function bz(bA, bB)
							local bC = a6("writefile")
							if type(bC) ~= "function" then
								return _F
							end
							local bD = _ts(bA):match("^(.*)[/\\][^/\\]+$")
							if bD and bD ~= "" then
								bx(bD)
							end
							local ok = _pc(bC, bA, _ts(bB or ""))
							return ok
						end
						a8.safeWriteFile = bz
						local function bA(bB)
							local bC = a6("delfile")
							if type(bC) ~= "function" then
								return _F
							end
							return _pc(bC, bB)
						end
						a8.safeDeleteFile = bA
						local function bB()
							local bC = a6("syn")
							if type(bC) == "table" and type(bC.request) == "function" then
								return bC.request
							end
							local bD = a6("http")
							if type(bD) == "table" and type(bD.request) == "function" then
								return bD.request
							end
							local bE = a6("request") or a6("http_request")
							if type(bE) == "function" then
								return bE
							end
							return nil
						end
						a8.getHttpRequestFn = bB
						local function bC(bD)
							local bE = bB()
							if type(bE) == "function" then
								local ok, bF = _pc(bE, bD)
								return ok, bF
							end
							return _F, "no executor request function"
						end
						a8.safeHttpRequest = bC
						local function bD(bE)
							local ok, bF = _pc(function()
								return game:HttpGet(bE)
							end)
							if ok and type(bF) == "string" then
								return _T, bF
							end
							local bG, bH = bC({ Url = bE, Method = "GET" })
							if bG and type(bH) == "table" and type(bH.Body) == "string" then
								return _T, bH.Body
							end
							return _F, nil
						end
						a8.safeHttpGet = bD
						local function bE(bF)
							local bG = {}
							for bH in _ts(bF or ""):gmatch("[^,]+") do
								local bI = bH:match("^%s*(.-)%s*$"):lower()
								if bI ~= "" then
									bG[bI] = _T
								end
							end
							return bG
						end
						a8.parseWhitelistMap = bE
						local function bF(bG)
							local s = _mx(0, _mf(_tn(bG) or 0))
							if s < 60 then
								return _ts(s) .. "s"
							elseif s < 3600 then
								return _sf("%dm %02ds", _mf(s / 60), s % 60)
							end
							return _sf("%dh %02dm", _mf(s / 3600), _mf((s % 3600) / 60))
						end
						a8.formatClockShort = bF
						local function bG()
							local bH = {}
							return {
								Connect = function(_, fn)
									if type(fn) ~= "function" then
										return { Disconnect = function() end }
									end
									_tin(bH, fn)
									local bI = _T
									return {
										Disconnect = function()
											if not bI then
												return
											end
											bI = _F
											for i = #bH, 1, -1 do
												if bH[i] == fn then
													_trm(bH, i)
													break
												end
											end
										end,
									}
								end,
								Fire = function(_, ...)
									for _, fn in _ip(bH) do
										_pc(fn, ...)
									end
								end,
							}
						end
						a8.createPseudoSignal = bG
					end
					local a9 = {
						Cache = {},
						Connections = {},
						Threads = {},
						Whitelist = {},
						HidePredicates = {},
						Holder = nil,
						EspFont = Font.fromEnum(Enum.Font.GothamBold),
						ViewportSize = _v2(1920, 1080),
						Table = {
							Enabled = _F,
							ShowLocalPlayer = _F,
							Distance = 7520,
							RefreshRate = 60,
							Font = "GothamBold",
							FontSize = 12,
							FontType = "none",
							NearestOnly = _F,
							TargetOnly = _F,
							TargetPlayer = "",
							Boxes = {
								Enabled = _T,
								Type = "2D",
								Rotation = 90,
								Gradients = { Top = _cr(0, 210, 255), Bot = _cr(0, 210, 255) },
								["Box Glow"] = {
									Enabled = _F,
									Top = _cr(0, 210, 255),
									Bot = _cr(0, 210, 255),
									Transparency = { 0.75, 0.75 },
								},
								Filled = { Enabled = _F, Top = _cr(0, 210, 255), Bot = _cr(255, 255, 255), Transparency = {
									0.9,
									0.65,
								} },
							},
							HealthBar = {
								Enabled = _T,
								ShowText = _T,
								Low = _cr(255, 70, 70),
								Mid = _cr(255, 210, 70),
								High = _cr(70, 240, 120),
							},
							ArmorBar = { Enabled = _F, ShowText = _F, Top = _cr(90, 175, 255), Bot = _cr(45, 110, 210) },
							Names = { Enabled = _T, Color = _cr(0, 210, 255) },
							DistanceText = { Enabled = _T, Color = _cr(220, 230, 240) },
							Weapon = { Enabled = _F, Color = _cr(255, 215, 130) },
							Flags = { Enabled = _F, Color = _cr(185, 220, 255) },
							Chams = {
								Enabled = _T,
								FillColor = _cr(0, 210, 255),
								OutlineColor = _cr(0, 210, 255),
								FillTransparency = 0.5,
								OutlineTransparency = 0,
							},
						},
					}
					a5.EspLib = a9
					do
						local a_ = {
							GothamBold = Font.fromEnum(Enum.Font.GothamBold),
							SourceSansBold = Font.fromEnum(Enum.Font.SourceSansBold),
							RobotoMono = Font.fromEnum(Enum.Font.RobotoMono),
							Code = Font.fromEnum(Enum.Font.Code),
							Arcade = Font.fromEnum(Enum.Font.Arcade),
							BuilderSans = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Bold),
							TahomaBold = Font.fromEnum(Enum.Font.SourceSansBold),
							Montserrat = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold),
						}
						local ba = {
							JetBrainsMono = "https://raw.githubusercontent.com/JetBrains/JetBrainsMono/master/fonts/ttf/JetBrainsMono-Medium.ttf",
							Minecraftia = "https://raw.githubusercontent.com/i77lhm/storage/main/fonts/Minecraftia-Regular.ttf",
							["Courier Prime"] = "https://raw.githubusercontent.com/google/fonts/main/ofl/courierprime/CourierPrime-Regular.ttf",
							["Overpass Mono"] = "https://raw.githubusercontent.com/google/fonts/main/ofl/overpassmono/OverpassMono%5Bwght%5D.ttf",
						}
						local bc = {
							{ key = "TLH", ax = 0, ay = 0, sx = 1, sy = 0, px = 0, py = 0 },
							{ key = "TLV", ax = 0, ay = 0, sx = 0, sy = 1, px = 0, py = 0 },
							{ key = "TRH", ax = 1, ay = 0, sx = 1, sy = 0, px = 1, py = 0 },
							{ key = "TRV", ax = 1, ay = 0, sx = 0, sy = 1, px = 1, py = 0 },
							{ key = "BLH", ax = 0, ay = 1, sx = 1, sy = 0, px = 0, py = 1 },
							{ key = "BLV", ax = 0, ay = 1, sx = 0, sy = 1, px = 0, py = 1 },
							{ key = "BRH", ax = 1, ay = 1, sx = 1, sy = 0, px = 1, py = 1 },
							{ key = "BRV", ax = 1, ay = 1, sx = 0, sy = 1, px = 1, py = 1 },
						}
						local function bd(be, bf)
							local bh = _iw(be)
							if type(bf) == "table" then
								local bi = bf.Parent
								for k, v in _pr(bf) do
									if k ~= "Parent" then
										_pc(function()
											bh[k] = v
										end)
									end
								end
								if bi then
									bh.Parent = bi
								end
							end
							return bh
						end
						function a9:CreateObjects(be, bf)
							return bd(be, bf)
						end
						local function be()
							local bf = a8.getCamera()
							if bf and bf.ViewportSize and bf.ViewportSize.X >= 2 and bf.ViewportSize.Y >= 2 then
								a9.ViewportSize = bf.ViewportSize
							end
						end
						local function bf()
							if a9.Holder and a9.Holder.Parent then
								return a9.Holder
							end
							local bh = a6("_KH_EspLib")
							if type(bh) == "table" and bh ~= a9 and type(bh.Unload) == "function" then
								_pc(bh.Unload, bh)
							end
							local bi = _iw("ScreenGui")
							bi.Name = "_KH_EspLib"
							bi.IgnoreGuiInset = _T
							bi.ResetOnSpawn = _F
							bi.DisplayOrder = 5000
							_pc(function()
								bi.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
							end)
							bi.Parent = a8.getGuiParent()
							a9.Holder = bi
							a7("_KH_EspLib", a9)
							return bi
						end
						function a9:SetFont(bh)
							local bi = a_[bh]
							if not bi and ba[bh] then
								local bj = a6("isfile")
								local bk = a6("getcustomasset")
								local bl = a6("writefile")
								if type(bk) == "function" and type(bl) == "function" then
									local bm = _ts(bh):gsub("[^%w]", "")
									local bn = "KatalystHub/assets/fonts/" .. bm .. ".ttf"
									local bo = "KatalystHub/assets/fonts/" .. bm .. ".font"
									local bq = type(bj) == "function" and _pc(bj, bn) and bj(bn)
									if not bq then
										local ok, br = a8.safeHttpGet(ba[bh])
										if ok and br and #br > 1024 then
											a8.safeWriteFile(bn, br)
											bq = _T
										end
									end
									if bq and aQ then
										local br, bs = _pc(bk, bn)
										if br and bs then
											local bt = aQ:JSONEncode({
												name = bh,
												faces = { { name = "Regular", weight = 500, style = "normal", assetId = bs } },
											})
											a8.safeWriteFile(bo, bt)
											local bu, bw = _pc(bk, bo)
											if bu and bw then
												local bx, by =
													_pc(Font.new, bw, Enum.FontWeight.Medium, Enum.FontStyle.Normal)
												if bx and by then
													bi = by
													a_[bh] = by
												end
											end
										end
									end
								end
							end
							if not bi then
								bi = Font.fromEnum(Enum.Font.GothamBold)
							end
							a9.EspFont = bi
							if a9.Holder then
								for _, bj in _ip(a9.Holder:GetDescendants()) do
									if bj:IsA("TextLabel") then
										_pc(function()
											bj.FontFace = bi
										end)
									end
								end
							end
						end
						local function bh(bi)
							if type(bi.Lines3D) == "table" then
								for _, ln in _ip(bi.Lines3D) do
									_pc(function()
										ln.Visible = _F
										ln:Remove()
									end)
								end
								bi.Lines3D = nil
							end
						end
						local function bi(bj)
							if type(bj.Lines3D) == "table" and #bj.Lines3D == 12 then
								return bj.Lines3D
							end
							bh(bj)
							local bk = a6("Drawing")
							if type(bk) ~= "table" or type(bk.new) ~= "function" then
								return nil
							end
							local bl = {}
							for i = 1, 12 do
								local ok, ln = _pc(bk.new, "Line")
								if not ok or not ln then
									for _, bm in _ip(bl) do
										_pc(function()
											bm:Remove()
										end)
									end
									return nil
								end
								ln.Thickness = 1.5
								ln.Transparency = 1
								ln.Visible = _F
								bl[i] = ln
							end
							bj.Lines3D = bl
							return bl
						end
						function a9:InitEsp(bj)
							local bk = bf()
							local bl = bj.Objects
							bl.TargetHolder = bd(
								"Frame",
								{
									Parent = bk,
									Visible = _F,
									BackgroundTransparency = 1,
									Position = _uo(0, 0),
									Size = _uo(0, 0),
									BorderSizePixel = 0,
								}
							)
							bl.TopHolder = bd(
								"Frame",
								{
									Parent = bl.TargetHolder,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _T,
									BackgroundTransparency = 1,
									AnchorPoint = _v2(0, 1),
									Position = _un(0, -2, 0, -5),
									Size = _un(1, 4, 0, 0),
									BorderSizePixel = 0,
								}
							)
							bl.BottomHolder = bd(
								"Frame",
								{
									Parent = bl.TargetHolder,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _un(0, -2, 1, 3),
									Size = _un(1, 4, 0, 0),
									BorderSizePixel = 0,
								}
							)
							bl.LeftHolder = bd(
								"Frame",
								{
									Parent = bl.TargetHolder,
									AutomaticSize = Enum.AutomaticSize.X,
									Visible = _T,
									BackgroundTransparency = 1,
									AnchorPoint = _v2(1, 0),
									Position = _un(0, -5, 0, -2),
									Size = _un(0, 0, 1, 4),
									BorderSizePixel = 0,
								}
							)
							bl.RightHolder = bd(
								"Frame",
								{
									Parent = bl.TargetHolder,
									AutomaticSize = Enum.AutomaticSize.X,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _un(1, 5, 0, -2),
									Size = _un(0, 0, 1, 4),
									BorderSizePixel = 0,
								}
							)
							bl.TopTextHolder = bd(
								"Frame",
								{
									Parent = bl.TopHolder,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _uo(0, 0),
									Size = _un(1, 0, 0, 0),
									BorderSizePixel = 0,
								}
							)
							bl.BottomTextHolder = bd(
								"Frame",
								{
									Parent = bl.BottomHolder,
									LayoutOrder = 2,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _uo(0, 0),
									Size = _un(1, 0, 0, 0),
									BorderSizePixel = 0,
								}
							)
							bd(
								"UIListLayout",
								{ Parent = bl.BottomHolder, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(
									0,
									2
								) }
							)
							bd(
								"UIListLayout",
								{
									Parent = bl.BottomTextHolder,
									SortOrder = Enum.SortOrder.LayoutOrder,
									HorizontalAlignment = Enum.HorizontalAlignment.Center,
									Padding = UDim.new(0, 1),
								}
							)
							bl.LeftTextHolder = bd(
								"Frame",
								{
									Parent = bl.LeftHolder,
									AutomaticSize = Enum.AutomaticSize.XY,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _uo(0, 0),
									Size = _un(1, 0, 0, 0),
									BorderSizePixel = 0,
								}
							)
							bl.RightTextHolder = bd(
								"Frame",
								{
									Parent = bl.RightHolder,
									LayoutOrder = 2,
									AutomaticSize = Enum.AutomaticSize.XY,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _uo(0, 0),
									Size = _uo(0, 0),
									BorderSizePixel = 0,
								}
							)
							bd(
								"UIListLayout",
								{ Parent = bl.RightTextHolder, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(
									0,
									1
								) }
							)
							bl.LeftBarHolder = bd(
								"Frame",
								{
									Parent = bl.LeftHolder,
									AutomaticSize = Enum.AutomaticSize.X,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _uo(0, 0),
									Size = _un(0, 0, 1, 0),
									BorderSizePixel = 0,
								}
							)
							bd(
								"UIListLayout",
								{
									Parent = bl.LeftBarHolder,
									FillDirection = Enum.FillDirection.Horizontal,
									HorizontalAlignment = Enum.HorizontalAlignment.Right,
									SortOrder = Enum.SortOrder.LayoutOrder,
									Padding = UDim.new(0, 2),
								}
							)
							bl.BoxOutlineHolder = bd(
								"Frame",
								{
									Parent = bl.TargetHolder,
									BackgroundTransparency = 1,
									Position = _uo(-1, -1),
									Size = _un(1, 2, 1, 2),
									BorderSizePixel = 0,
									ZIndex = 2,
								}
							)
							bl.BoxOutline = bd(
								"UIStroke",
								{
									Parent = bl.BoxOutlineHolder,
									Thickness = 2.5,
									Color = _cn(0, 0, 0),
									Transparency = 0.25,
									LineJoinMode = Enum.LineJoinMode.Miter,
								}
							)
							bl.BoxInlineHolder = bd(
								"Frame",
								{
									Parent = bl.TargetHolder,
									BackgroundTransparency = 1,
									Position = _uo(0, 0),
									Size = _us(1, 1),
									BorderSizePixel = 0,
									ZIndex = 3,
								}
							)
							bl.BoxInline = bd(
								"UIStroke",
								{
									Parent = bl.BoxInlineHolder,
									Thickness = 1.2,
									Color = _cn(1, 1, 1),
									LineJoinMode = Enum.LineJoinMode.Miter,
								}
							)
							bl.BoxInlineGradient = bd("UIGradient", { Parent = bl.BoxInline, Rotation = 90 })
							bl.BoxFill = bd(
								"Frame",
								{
									Parent = bl.TargetHolder,
									Visible = _F,
									BackgroundColor3 = _cn(1, 1, 1),
									BackgroundTransparency = 0.5,
									Size = _us(1, 1),
									BorderSizePixel = 0,
									ZIndex = 1,
								}
							)
							bl.BoxFillGradient = bd("UIGradient", { Parent = bl.BoxFill, Rotation = 90 })
							bl.BoxGlow = bd(
								"ImageLabel",
								{
									Parent = bl.TargetHolder,
									Visible = _F,
									BackgroundTransparency = 1,
									AnchorPoint = _v2(0.5, 0.5),
									Position = _us(0.5, 0.5),
									Size = _un(1, 16, 1, 16),
									Image = "rbxassetid://5028857084",
									ScaleType = Enum.ScaleType.Slice,
									SliceCenter = Rect.new(24, 24, 276, 276),
									ZIndex = 0,
								}
							)
							bl.BoxGlowGradient = bd("UIGradient", { Parent = bl.BoxGlow, Rotation = 90 })
							bl.CornerHolder = bd(
								"Frame",
								{
									Parent = bl.TargetHolder,
									Visible = _F,
									BackgroundTransparency = 1,
									Size = _us(1, 1),
									BorderSizePixel = 0,
									ZIndex = 4,
								}
							)
							bl.CornerLines = {}
							for _, bm in _ip(bc) do
								local bn = bd(
									"Frame",
									{
										Parent = bl.CornerHolder,
										AnchorPoint = _v2(bm.ax, bm.ay),
										Position = _us(bm.px, bm.py),
										Size = _uo(1, 1),
										BackgroundColor3 = _cn(1, 1, 1),
										BorderSizePixel = 0,
									}
								)
								bd(
									"UIStroke",
									{ Parent = bn, Thickness = 1, Color = _cn(0, 0, 0), Transparency = 0.35 }
								)
								bl.CornerLines[bm.key] = { frame = bn, spec = bm }
							end
							bl.ArmorBarOutline = bd(
								"Frame",
								{
									Parent = bl.LeftBarHolder,
									LayoutOrder = 1,
									Visible = _F,
									BackgroundColor3 = _cn(0, 0, 0),
									BackgroundTransparency = 0.25,
									Size = _un(0, 4, 1, 0),
									BorderSizePixel = 0,
								}
							)
							bl.ArmorBar = bd(
								"Frame",
								{
									Parent = bl.ArmorBarOutline,
									AnchorPoint = _v2(0, 1),
									Position = _un(0, 1, 1, -1),
									Size = _un(1, -2, 1, -2),
									BackgroundColor3 = _cn(1, 1, 1),
									BorderSizePixel = 0,
								}
							)
							bl.ArmorBarGradient = bd("UIGradient", { Parent = bl.ArmorBar, Rotation = -90 })
							bl.HealthBarOutline = bd(
								"Frame",
								{
									Parent = bl.LeftBarHolder,
									LayoutOrder = 2,
									Visible = _T,
									BackgroundColor3 = _cn(0, 0, 0),
									BackgroundTransparency = 0.25,
									Size = _un(0, 4, 1, 0),
									BorderSizePixel = 0,
								}
							)
							bl.HealthBar = bd(
								"Frame",
								{
									Parent = bl.HealthBarOutline,
									AnchorPoint = _v2(0, 1),
									Position = _un(0, 1, 1, -1),
									Size = _un(1, -2, 1, -2),
									BackgroundColor3 = _cn(1, 1, 1),
									BorderSizePixel = 0,
								}
							)
							bl.HealthBarGradient = bd("UIGradient", { Parent = bl.HealthBar, Rotation = -90 })
							bl.HealthBarText = bd(
								"TextLabel",
								{
									Parent = bl.HealthBarOutline,
									Visible = _F,
									BackgroundTransparency = 1,
									AnchorPoint = _v2(1, 0.5),
									Position = _un(0, -3, 0, 0),
									Size = _uo(36, 12),
									FontFace = a9.EspFont,
									TextSize = 10,
									TextXAlignment = Enum.TextXAlignment.Right,
									TextColor3 = _cn(1, 1, 1),
									TextStrokeTransparency = 0.2,
									Text = "100",
								}
							)
							bl.NameLabel = bd(
								"TextLabel",
								{
									Parent = bl.TopTextHolder,
									Visible = _T,
									BackgroundTransparency = 1,
									Size = _un(1, 0, 0, 14),
									FontFace = a9.EspFont,
									TextSize = 12,
									TextColor3 = _cn(1, 1, 1),
									TextStrokeTransparency = 0.2,
									Text = _ts(bj.DisplayName or ""),
								}
							)
							bl.DistLabel = bd(
								"TextLabel",
								{
									Parent = bl.BottomTextHolder,
									LayoutOrder = 1,
									Visible = _T,
									BackgroundTransparency = 1,
									Size = _un(1, 0, 0, 12),
									FontFace = a9.EspFont,
									TextSize = 11,
									TextColor3 = _cr(220, 230, 240),
									TextStrokeTransparency = 0.25,
									Text = "0m",
								}
							)
							bl.WeaponLabel = bd(
								"TextLabel",
								{
									Parent = bl.BottomTextHolder,
									LayoutOrder = 2,
									Visible = _F,
									BackgroundTransparency = 1,
									Size = _un(1, 0, 0, 12),
									FontFace = a9.EspFont,
									TextSize = 11,
									TextColor3 = _cr(255, 215, 130),
									TextStrokeTransparency = 0.25,
									Text = "",
								}
							)
							bl.FlagsLabel = bd(
								"TextLabel",
								{
									Parent = bl.RightTextHolder,
									LayoutOrder = 1,
									Visible = _F,
									BackgroundTransparency = 1,
									AutomaticSize = Enum.AutomaticSize.XY,
									FontFace = a9.EspFont,
									TextSize = 10,
									TextXAlignment = Enum.TextXAlignment.Left,
									TextYAlignment = Enum.TextYAlignment.Top,
									TextColor3 = _cr(185, 220, 255),
									TextStrokeTransparency = 0.25,
									Text = "",
								}
							)
						end
						function a9:RemoveTarget(bj)
							local bk = a9.Cache[bj]
							if not bk then
								return
							end
							for _, bl in _pr(bk.Conns or {}) do
								_pc(function()
									bl:Disconnect()
								end)
							end
							if type(bk.Conns) == "table" then
								table.clear(bk.Conns)
							end
							if bk.Objects then
								if bk.Objects.Highlight then
									_pc(function()
										bk.Objects.Highlight:Destroy()
									end)
								end
								if bk.Objects.TargetHolder then
									_pc(function()
										bk.Objects.TargetHolder:Destroy()
									end)
								end
								bh(bk.Objects)
								table.clear(bk.Objects)
							end
							a9.Cache[bj] = nil
						end
						function a9:AddTarget(bj)
							if not bj then
								return
							end
							if bj == aZ and not a9.Table.ShowLocalPlayer then
								return
							end
							if a9.Cache[bj] then
								return
							end
							local bk = {
								Player = bj,
								Objects = {},
								Conns = {},
								Character = nil,
								RootPart = nil,
								Humanoid = nil,
								Children = nil,
								Health = 100,
								MaxHealth = 100,
								Armor = 0,
								MaxArmor = 100,
								CurrentTool = nil,
								Alive = _F,
								DisplayName = bj.DisplayName or bj.Name or "Target",
								Static = bj.Static == _T,
								BoxModel = nil,
								Cfg = nil,
								WalkActive = _F,
								JumpActive = _F,
								FallingActive = _F,
								SwimmingActive = _F,
								CustomGradTop = nil,
								CustomGradBot = nil,
							}
							local function bl(bm)
								if bk.Conns.HealthChanged then
									_pc(function()
										bk.Conns.HealthChanged:Disconnect()
									end)
									bk.Conns.HealthChanged = nil
								end
								if bk.Conns.MaxHealthChanged then
									_pc(function()
										bk.Conns.MaxHealthChanged:Disconnect()
									end)
									bk.Conns.MaxHealthChanged = nil
								end
								if not bm then
									bk.Health = 0
									bk.MaxHealth = 100
									bk.Alive = _F
									return
								end
								bk.Health = bm.Health
								bk.MaxHealth = _mx(1, bm.MaxHealth)
								bk.Alive = bm.Health > 0
								if bm.GetPropertyChangedSignal then
									bk.Conns.HealthChanged = bm:GetPropertyChangedSignal("Health"):Connect(function()
										bk.Health = bm.Health
										bk.Alive = bm.Health > 0
									end)
									bk.Conns.MaxHealthChanged = bm:GetPropertyChangedSignal("MaxHealth")
										:Connect(function()
											bk.MaxHealth = _mx(1, bm.MaxHealth)
										end)
								end
							end
							local function bm(bn)
								if bk.Conns.StateChanged then
									_pc(function()
										bk.Conns.StateChanged:Disconnect()
									end)
									bk.Conns.StateChanged = nil
								end
								if not bn then
									bk.WalkActive = _F
									bk.JumpActive = _F
									bk.FallingActive = _F
									bk.SwimmingActive = _F
									return
								end
								local function bo(st)
									bk.WalkActive = (
										st == Enum.HumanoidStateType.Running
										or st == Enum.HumanoidStateType.RunningNoPhysics
									)
									bk.JumpActive = (st == Enum.HumanoidStateType.Jumping)
									bk.FallingActive = (st == Enum.HumanoidStateType.Freefall)
									bk.SwimmingActive = (st == Enum.HumanoidStateType.Swimming)
								end
								_pc(function()
									bo(bn:GetState())
								end)
								if bn.StateChanged then
									bk.Conns.StateChanged = bn.StateChanged:Connect(function(_, bq)
										bo(bq)
									end)
								end
							end
							local function bn(bo)
								if bk.Conns.ToolAdded then
									_pc(function()
										bk.Conns.ToolAdded:Disconnect()
									end)
									bk.Conns.ToolAdded = nil
								end
								if bk.Conns.ToolRemoved then
									_pc(function()
										bk.Conns.ToolRemoved:Disconnect()
									end)
									bk.Conns.ToolRemoved = nil
								end
								bk.CurrentTool = nil
								if not bo then
									return
								end
								for _, ch in _ip(bk.Children or bo:GetChildren()) do
									if ch:IsA("Tool") then
										bk.CurrentTool = ch.Name
										break
									end
								end
								bk.Conns.ToolAdded = bo.ChildAdded:Connect(function(ch)
									if ch:IsA("Tool") then
										bk.CurrentTool = ch.Name
									end
								end)
								bk.Conns.ToolRemoved = bo.ChildRemoved:Connect(function(ch)
									if ch:IsA("Tool") then
										local bq = bo:FindFirstChildOfClass("Tool")
										bk.CurrentTool = bq and bq.Name or nil
									end
								end)
							end
							local function bo(bq)
								if bk.Conns.ChildAdded then
									_pc(function()
										bk.Conns.ChildAdded:Disconnect()
									end)
									bk.Conns.ChildAdded = nil
								end
								if bk.Conns.ChildRemoved then
									_pc(function()
										bk.Conns.ChildRemoved:Disconnect()
									end)
									bk.Conns.ChildRemoved = nil
								end
								if not bq then
									bk.Children = nil
									return
								end
								bk.Children = bq:GetChildren()
								bk.Conns.ChildAdded = bq.ChildAdded:Connect(function()
									bk.Children = bq:GetChildren()
								end)
								bk.Conns.ChildRemoved = bq.ChildRemoved:Connect(function()
									bk.Children = bq:GetChildren()
								end)
								bn(bq)
							end
							local function bq(br)
								bk.Character = br
								bk.RootPart = nil
								bk.Humanoid = nil
								bk.Children = nil
								if not br then
									bk.Alive = _F
									return
								end
								_tks(function()
									local bs = br:FindFirstChild("HumanoidRootPart")
										or br:WaitForChild("HumanoidRootPart", 5)
									local bt = br:FindFirstChildOfClass("Humanoid") or br:WaitForChild("Humanoid", 5)
									if bk.Character ~= br then
										return
									end
									if not bs and br:IsA("Model") then
										bs = br.PrimaryPart or br:FindFirstChildWhichIsA("BasePart")
									elseif not bs and br:IsA("BasePart") then
										bs = br
									end
									bk.RootPart = bs
									bk.Humanoid = bt
									bo(br)
									if bt then
										bl(bt)
										bm(bt)
									elseif bk.Static then
										bk.Health = 100
										bk.MaxHealth = 100
										bk.Alive = _T
									end
								end)
							end
							bk.BindHealth = bl
							bk.BindTool = bn
							bk.BindChildren = bo
							bk.BindFlags = bm
							bk.OnCharacter = bq
							a9:InitEsp(bk)
							a9.Cache[bj] = bk
							if bj.CharacterAdded and type(bj.CharacterAdded.Connect) == "function" then
								bk.Conns.CharAdded = bj.CharacterAdded:Connect(bq)
							end
							if bj.Character then
								task.defer(bq, bj.Character)
							end
						end
						function a9:AddCustomTarget(id, bj, bk, bl, bm, bn)
							local bo = {
								Name = _ts(bk or id),
								DisplayName = _ts(bk or id),
								Character = bj,
								CharacterAdded = a8.createPseudoSignal(),
								Static = bm == _T,
								CustomId = id,
							}
							a9:AddTarget(bo)
							local bq = a9.Cache[bo]
							if bq then
								bq.DisplayName = _ts(bk or id)
								bq.Cfg = bl
								bq.CustomGradTop = bn
								bq.CustomGradBot = bn
								bq.BoxModel = bj
							end
							return bo, bq
						end
						function a9:CalculateBox(bj)
							local bk = a8.getCamera()
							if not bk then
								return _F
							end
							local bl = bj.Character
							local bm = bj.RootPart
							if not bm or not bm.Parent then
								if _tf(bl) == "Instance" then
									if bl:IsA("Model") then
										bm = bl:FindFirstChild("HumanoidRootPart")
											or bl.PrimaryPart
											or bl:FindFirstChildWhichIsA("BasePart")
									elseif bl:IsA("BasePart") then
										bm = bl
									end
									bj.RootPart = bm
								end
							end
							if not bm or not bm.Parent then
								return _F
							end
							local bn = bm.Position
							local bo = (bk.CFrame.Position - bn).Magnitude
							if bo > (a9.Table.Distance or 7520) then
								return _F
							end
							local bq = _vn(2, 3, 1.5)
							local br = bm.CFrame
							if _tf(bl) == "Instance" and bl:IsA("Model") then
								local bs, cf, sz = _pc(bl.GetBoundingBox, bl)
								if bs and cf and sz then
									br = cf
									bq =
										_vn(_mc(sz.X * 0.5, 1.1, 6), _mc(sz.Y * 0.5, 2.0, 7.5), _mc(sz.Z * 0.5, 1.0, 6))
								end
							elseif _tf(bl) == "Instance" and bl:IsA("BasePart") then
								local sz = bl.Size
								bq = _vn(_mx(0.6, sz.X * 0.5), _mx(0.6, sz.Y * 0.5), _mx(0.6, sz.Z * 0.5))
							end
							local bs, bt = math.huge, math.huge
							local bu, bw = -math.huge, -math.huge
							local bx = _F
							local by = {}
							for ix = -1, 1, 2 do
								for iy = -1, 1, 2 do
									for iz = -1, 1, 2 do
										local bz = br:PointToWorldSpace(_vn(bq.X * ix, bq.Y * iy, bq.Z * iz))
										local vp, bA = bk:WorldToViewportPoint(bz)
										if vp.Z > 0 then
											bx = bx or bA
											if vp.X < bs then
												bs = vp.X
											end
											if vp.Y < bt then
												bt = vp.Y
											end
											if vp.X > bu then
												bu = vp.X
											end
											if vp.Y > bw then
												bw = vp.Y
											end
										end
										_tin(by, { vp = vp, onScreen = bA })
									end
								end
							end
							if not bx or bs == math.huge then
								return _F
							end
							local w = _mx(4, _mf(bu - bs + 0.5))
							local h = _mx(6, _mf(bw - bt + 0.5))
							local x = _mf(bs + 0.5)
							local y = _mf(bt + 0.5)
							return _T, x, y, w, h, bo, by
						end
						local bj = { { 1, 2 }, { 1, 3 }, { 1, 5 }, { 2, 4 }, { 2, 6 }, { 3, 4 }, { 3, 7 }, { 4, 8 }, {
							5,
							6,
						}, {
							5,
							7,
						}, {
							6,
							8,
						}, {
							7,
							8,
						} }
						local function bk(bl)
							local bm = bl.Objects
							if bm and bm.TargetHolder and bm.TargetHolder.Visible then
								bm.TargetHolder.Visible = _F
							end
							if bm and bm.Highlight then
								bm.Highlight.Enabled = _F
							end
							if bm and bm.Lines3D then
								for _, ln in _ip(bm.Lines3D) do
									ln.Visible = _F
								end
							end
						end
						local function bl(bm, bn, x, y, w, h, bo, bq)
							local br = bm.Objects
							local th = br.TargetHolder
							if not th then
								return
							end
							th.Visible = _T
							if bm.LastX ~= x or bm.LastY ~= y then
								bm.LastX = x
								bm.LastY = y
								th.Position = _uo(x, y)
							end
							if bm.LastW ~= w or bm.LastH ~= h then
								bm.LastW = w
								bm.LastH = h
								th.Size = _uo(w, h)
							end
							local bs = bn.Boxes or a9.Table.Boxes
							local bt = bs.Enabled == _T
							local bu = bs.Type or "2D"
							local bw = bm.CustomGradTop or (bs.Gradients and bs.Gradients.Top) or _cn(1, 1, 1)
							local bx = bm.CustomGradBot or (bs.Gradients and bs.Gradients.Bot) or bw
							if bt and bu == "2D" then
								br.BoxOutlineHolder.Visible = _T
								br.BoxInlineHolder.Visible = _T
								br.CornerHolder.Visible = _F
								bh(br)
								if bm.LastGradTop ~= bw or bm.LastGradBot ~= bx then
									bm.LastGradTop = bw
									bm.LastGradBot = bx
									br.BoxInlineGradient.Color = ColorSequence.new(bw, bx)
								end
								br.BoxInlineGradient.Rotation = _tn(bs.Rotation) or 90
							elseif bt and bu == "Corner" then
								br.BoxOutlineHolder.Visible = _F
								br.BoxInlineHolder.Visible = _F
								br.CornerHolder.Visible = _T
								bh(br)
								local cw = _mx(3, _mf(w * 0.28))
								local ch = _mx(3, _mf(h * 0.28))
								for _, by in _pr(br.CornerLines) do
									by.frame.BackgroundColor3 = bw
									if by.spec.sx == 1 then
										by.frame.Size = _uo(cw, 1)
									else
										by.frame.Size = _uo(1, ch)
									end
								end
							elseif bt and bu == "3D" then
								br.BoxOutlineHolder.Visible = _F
								br.BoxInlineHolder.Visible = _F
								br.CornerHolder.Visible = _F
								local by = bi(br)
								if by and bq then
									for i, bz in _ip(bj) do
										local c1 = bq[bz[1]]
										local c2 = bq[bz[2]]
										local ln = by[i]
										if c1 and c2 and c1.vp.Z > 0 and c2.vp.Z > 0 then
											ln.From = _v2(c1.vp.X, c1.vp.Y)
											ln.To = _v2(c2.vp.X, c2.vp.Y)
											ln.Color = bw
											ln.Visible = _T
										else
											ln.Visible = _F
										end
									end
								end
							else
								br.BoxOutlineHolder.Visible = _F
								br.BoxInlineHolder.Visible = _F
								br.CornerHolder.Visible = _F
								bh(br)
							end
							local by = bs.Filled
							if bt and by and by.Enabled then
								br.BoxFill.Visible = _T
								local bz = by.Top or bw
								local bA = by.Bot or bx
								local t1 = (by.Transparency and by.Transparency[1]) or 0.9
								local t2 = (by.Transparency and by.Transparency[2]) or 0.65
								if bm.LastFillTop ~= bz or bm.LastFillBot ~= bA then
									bm.LastFillTop = bz
									bm.LastFillBot = bA
									br.BoxFillGradient.Color = ColorSequence.new(bz, bA)
								end
								if bm.LastFillT1 ~= t1 or bm.LastFillT2 ~= t2 then
									bm.LastFillT1 = t1
									bm.LastFillT2 = t2
									br.BoxFillGradient.Transparency = NumberSequence.new(t1, t2)
								end
								br.BoxFill.BackgroundTransparency = 0
							else
								br.BoxFill.Visible = _F
							end
							local bz = bs["Box Glow"]
							if bt and bz and bz.Enabled then
								br.BoxGlow.Visible = _T
								local bA = bz.Top or bw
								local bB = bz.Bot or bx
								local bC = (bz.Transparency and bz.Transparency[1]) or 0.75
								local bD = (bz.Transparency and bz.Transparency[2]) or 0.75
								if bm.LastGlowTop ~= bA or bm.LastGlowBot ~= bB then
									bm.LastGlowTop = bA
									bm.LastGlowBot = bB
									br.BoxGlowGradient.Color = ColorSequence.new(bA, bB)
								end
								if bm.LastGlowT1 ~= bC or bm.LastGlowT2 ~= bD then
									bm.LastGlowT1 = bC
									bm.LastGlowT2 = bD
									br.BoxGlowGradient.Transparency = NumberSequence.new(bC, bD)
								end
							else
								br.BoxGlow.Visible = _F
							end
							local bA = bn.HealthBar or a9.Table.HealthBar
							if bA and bA.Enabled and not bm.Static then
								br.HealthBarOutline.Visible = _T
								local bB = _mc((bm.Health or 0) / _mx(1, bm.MaxHealth or 100), 0, 1)
								if bm.LastRatio ~= bB then
									bm.LastRatio = bB
									br.HealthBar.Size = _un(1, -2, bB, _mf(-2 * bB))
								end
								local bC = bA.Low or _cr(255, 70, 70)
								local bD = bA.Mid or _cr(255, 210, 70)
								local bE = bA.High or _cr(70, 240, 120)
								if bm.LastHealthTop ~= bE or bm.LastHealthMid ~= bD or bm.LastHealthBot ~= bC then
									bm.LastHealthTop = bE
									bm.LastHealthMid = bD
									bm.LastHealthBot = bC
									br.HealthBarGradient.Color = ColorSequence.new({
										ColorSequenceKeypoint.new(0, bC),
										ColorSequenceKeypoint.new(0.5, bD),
										ColorSequenceKeypoint.new(1, bE),
									})
								end
								local bF = _mf(bm.Health or 0)
								if bA.ShowText and bB < 0.99 then
									br.HealthBarText.Visible = _T
									if bm.LastHealthFloor ~= bF then
										bm.LastHealthFloor = bF
										br.HealthBarText.Text = _ts(bF)
									end
									br.HealthBarText.Position = _un(0, -3, 1 - bB, 0)
								else
									br.HealthBarText.Visible = _F
								end
							else
								br.HealthBarOutline.Visible = _F
							end
							local bB = bn.ArmorBar or a9.Table.ArmorBar
							if bB and bB.Enabled and (bm.MaxArmor or 0) > 0 and (bm.Armor or 0) > 0 then
								br.ArmorBarOutline.Visible = _T
								local bC = _mc(bm.Armor / _mx(1, bm.MaxArmor), 0, 1)
								if bm.LastArmorRatio ~= bC then
									bm.LastArmorRatio = bC
									br.ArmorBar.Size = _un(1, -2, bC, _mf(-2 * bC))
								end
								local bD = bB.Top or _cr(90, 175, 255)
								local bE = bB.Bot or _cr(45, 110, 210)
								if bm.LastArmorTop ~= bD or bm.LastArmorBot ~= bE then
									bm.LastArmorTop = bD
									bm.LastArmorBot = bE
									br.ArmorBarGradient.Color = ColorSequence.new(bE, bD)
								end
							else
								br.ArmorBarOutline.Visible = _F
							end
							local bC = bn.Names or a9.Table.Names
							if bC and bC.Enabled then
								br.NameLabel.Visible = _T
								local bD = _ts(bm.DisplayName or (bm.Player and bm.Player.Name) or "")
								if bm.LastDisplayName ~= bD then
									bm.LastDisplayName = bD
									br.NameLabel.Text = bD
								end
								local bE = bm.CustomGradTop or bC.Color or bw
								if bm.LastNameColor ~= bE then
									bm.LastNameColor = bE
									br.NameLabel.TextColor3 = bE
								end
							else
								br.NameLabel.Visible = _F
							end
							local bD = bn.DistanceText or a9.Table.DistanceText
							if bD and bD.Enabled then
								br.DistLabel.Visible = _T
								local bE = _mf(bo)
								if bm.LastDist ~= bE then
									bm.LastDist = bE
									br.DistLabel.Text = _ts(bE) .. "m"
								end
								local bF = bD.Color or _cr(220, 230, 240)
								if bm.LastDistColor ~= bF then
									bm.LastDistColor = bF
									br.DistLabel.TextColor3 = bF
								end
							else
								br.DistLabel.Visible = _F
							end
							local bE = bn.Weapon or a9.Table.Weapon
							if bE and bE.Enabled and bm.CurrentTool and bm.CurrentTool ~= "" then
								br.WeaponLabel.Visible = _T
								if bm.LastWeapon ~= bm.CurrentTool then
									bm.LastWeapon = bm.CurrentTool
									br.WeaponLabel.Text = "[" .. _ts(bm.CurrentTool) .. "]"
								end
								local bF = bE.Color or _cr(255, 215, 130)
								if bm.LastWeaponColor ~= bF then
									bm.LastWeaponColor = bF
									br.WeaponLabel.TextColor3 = bF
								end
							else
								br.WeaponLabel.Visible = _F
							end
							local bF = bn.Flags or a9.Table.Flags
							if bF and bF.Enabled and not bm.Static then
								local bG = {}
								if bm.JumpActive then
									_tin(bG, "JUMP")
								end
								if bm.FallingActive then
									_tin(bG, "AIR")
								end
								if bm.SwimmingActive then
									_tin(bG, "SWIM")
								end
								if bm.WalkActive and #bG == 0 then
									_tin(bG, "RUN")
								end
								if #bG > 0 then
									br.FlagsLabel.Visible = _T
									br.FlagsLabel.Text = _tcc(bG, "\n")
									br.FlagsLabel.TextColor3 = bF.Color or _cr(185, 220, 255)
								else
									br.FlagsLabel.Visible = _F
								end
							else
								br.FlagsLabel.Visible = _F
							end
							local bG = bn.Chams or a9.Table.Chams
							local bH = bm.Character
							if bG and bG.Enabled and _tf(bH) == "Instance" and bH.Parent then
								if not br.Highlight or br.Highlight.Parent ~= bH then
									if br.Highlight then
										_pc(function()
											br.Highlight:Destroy()
										end)
									end
									local hl = _iw("Highlight")
									hl.Name = "_KH_EspLibCham"
									hl.Adornee = bH
									hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
									hl.Parent = bH
									br.Highlight = hl
									bm.LastChamsFill = nil
									bm.LastChamsOutline = nil
									bm.LastChamsT = nil
								end
								br.Highlight.Enabled = _T
								local bI = bm.CustomGradTop or bG.FillColor or bw
								local bJ = bm.CustomGradTop or bG.OutlineColor or bw
								local bK = _tn(bG.FillTransparency) or 0.5
								if bm.LastChamsFill ~= bI then
									bm.LastChamsFill = bI
									br.Highlight.FillColor = bI
								end
								if bm.LastChamsOutline ~= bJ then
									bm.LastChamsOutline = bJ
									br.Highlight.OutlineColor = bJ
								end
								if bm.LastChamsT ~= bK then
									bm.LastChamsT = bK
									br.Highlight.FillTransparency = bK
									br.Highlight.OutlineTransparency = _tn(bG.OutlineTransparency) or 0
								end
							elseif br.Highlight then
								_pc(function()
									br.Highlight:Destroy()
								end)
								br.Highlight = nil
							end
						end
						function a9:SyncFromFlags()
							local t = a9.Table
							t.Enabled = a1("PlayerESPEnabled", _F) == _T
							t.ShowLocalPlayer = a1("ShowLocalESP", _F) == _T
							t.NearestOnly = a1("ESPNearestOnly", _F) == _T
							t.TargetOnly = a1("ESPTargetOnly", _F) == _T
							t.TargetPlayer = _ts(a1("ESPTargetPlayer", "") or "")
							t.Distance = _tn(a1("ESPMaxDistance", 7520)) or 7520
							local bm = a1("PlayerESPColor", _cr(0, 210, 255))
							if _tf(bm) ~= "Color3" then
								bm = _cr(0, 210, 255)
							end
							a7("_KH_PlayerESPColor", bm)
							local bn = a1("BoxTopColor", bm)
							local bo = a1("BoxBotColor", bm)
							t.Boxes.Enabled = a1("ESPBoxes", _T) == _T
							t.Boxes.Type = _ts(a1("BoxType", "2D") or "2D")
							t.Boxes.Gradients.Top = _tf(bn) == "Color3" and bn or bm
							t.Boxes.Gradients.Bot = _tf(bo) == "Color3" and bo or bm
							t.Boxes["Box Glow"].Enabled = a1("ESPGlow", _F) == _T
							t.Boxes["Box Glow"].Top = _tf(a1("GlowTopColor", bm)) == "Color3" and a1("GlowTopColor", bm)
								or bm
							t.Boxes["Box Glow"].Bot = _tf(a1("GlowBotColor", bo)) == "Color3" and a1("GlowBotColor", bo)
								or bo
							t.Boxes["Box Glow"].Transparency =
								{ _tn(a1("GlowT1", 0.75)) or 0.75, _tn(a1("GlowT2", 0.75)) or 0.75 }
							t.Boxes.Filled.Enabled = a1("BoxFill", _F) == _T
							t.Boxes.Filled.Top = t.Boxes.Gradients.Top
							t.Boxes.Filled.Bot = t.Boxes.Gradients.Bot
							t.Names.Enabled = a1("ESPShowName", _T) == _T
							t.Names.Color = bm
							t.HealthBar.Enabled = a1("ESPShowHP", _T) == _T
							t.DistanceText.Enabled = a1("ESPShowDist", _T) == _T
							t.Weapon.Enabled = a1("ESPShowWeapon", _F) == _T
							t.ArmorBar.Enabled = a1("ESPArmorBar", _F) == _T
							t.Flags.Enabled = a1("ESPShowFlags", _F) == _T
							local bq = a1("ChamsColor", bm)
							t.Chams.Enabled = a1("ESPChams", _T) == _T
							t.Chams.FillColor = _tf(bq) == "Color3" and bq or bm
							t.Chams.OutlineColor = bm
							t.Chams.FillTransparency = _tn(a1("ChamsFillT", 0.5)) or 0.5
							a9.Whitelist = a8.parseWhitelistMap(a1("ESPWhitelist", ""))
						end
						function a9:Update()
							a9:SyncFromFlags()
							be()
							if not a9.Table.Enabled then
								for _, bm in _pr(a9.Cache) do
									bk(bm)
								end
								return
							end
							if type(aB.clearConnection) == "function" and aH.ESPLoop then
								aB.clearConnection("ESPLoop")
								if type(aB.clearAllESP) == "function" then
									_pc(aB.clearAllESP)
								end
							end
							local bm = a8.getRoot()
							local bn = nil
							local bo = math.huge
							if a9.Table.NearestOnly and bm then
								for bq, br in _pr(a9.Cache) do
									if _tf(bq) == "Instance" and bq:IsA("Player") and bq ~= aZ then
										local bs = bq.Name:lower()
										if not a9.Whitelist[bs] and br.RootPart and br.RootPart.Parent and br.Alive then
											local d = (br.RootPart.Position - bm.Position).Magnitude
											if d < bo then
												bo = d
												bn = bq
											end
										end
									end
								end
							end
							for bq, br in _pr(a9.Cache) do
								local bs = _tf(bq) == "Instance" and bq:IsA("Player")
								if bs and not bq.Parent then
									a9:RemoveTarget(bq)
								else
									local bt = br.Cfg or a9.Table
									local bu = _F
									if bt.Enabled == _F then
										bu = _T
									elseif bs then
										if bq == aZ and not a9.Table.ShowLocalPlayer then
											bu = _T
										elseif bq ~= aZ and a9.Whitelist[bq.Name:lower()] then
											bu = _T
										elseif
											a9.Table.TargetOnly
											and a9.Table.TargetPlayer ~= ""
											and bq.Name ~= a9.Table.TargetPlayer
										then
											bu = _T
										elseif a9.Table.NearestOnly and bq ~= bn then
											bu = _T
										end
									end
									if not bu then
										for _, bw in _ip(a9.HidePredicates) do
											local bx, by = _pc(bw, bq)
											if bx and by == _T then
												bu = _T
												break
											end
										end
									end
									if bu or (not br.Static and not br.Alive) then
										bk(br)
									else
										local bw, x, y, w, h, bx, by = a9:CalculateBox(br)
										if not bw then
											bk(br)
										else
											bl(br, bt, x, y, w, h, bx, by)
										end
									end
								end
							end
						end
						function a9:Unload()
							for bm in _pr(a9.Cache) do
								a9:RemoveTarget(bm)
							end
							for _, bm in _pr(a9.Connections) do
								_pc(function()
									bm:Disconnect()
								end)
							end
							table.clear(a9.Connections)
							for _, bm in _pr(a9.Threads) do
								_pc(function()
									bm:Disconnect()
								end)
							end
							table.clear(a9.Threads)
							if a9.Holder then
								_pc(function()
									a9.Holder:Destroy()
								end)
								a9.Holder = nil
							end
							table.clear(a9.Cache)
						end
						local function bm()
							if not aK then
								return
							end
							for _, bn in _ip(aK:GetPlayers()) do
								if bn ~= aZ or a9.Table.ShowLocalPlayer then
									if not a9.Cache[bn] then
										a9:AddTarget(bn)
									end
								elseif a9.Cache[bn] then
									a9:RemoveTarget(bn)
								end
							end
						end
						a9.syncPlayerTargets = bm
						if a2 then
							local bn = a8.getOrCreateGroupbox(a2, "ESP Style & Chams", "sparkles")
							a8.addDropdownSafe(bn, "BoxType", {
								Text = "Box Type",
								Description = "Choose box rendering style",
								Values = { "2D", "Corner", "3D" },
								Default = "2D",
								Callback = function(bo)
									aF.BoxType = type(bo) == "string" and bo or "2D"
									a9.Table.Boxes.Type = aF.BoxType
								end,
							})
							a8.addColorPickerSafe(bn, "BoxTopColor", {
								Text = "Box Top",
								Default = _cr(0, 210, 255),
								Callback = function(bo)
									if _tf(bo) == "Color3" then
										aF.BoxTopColor = bo
									end
								end,
							})
							a8.addColorPickerSafe(bn, "BoxBotColor", {
								Text = "Box Bottom",
								Default = _cr(0, 140, 255),
								Callback = function(bo)
									if _tf(bo) == "Color3" then
										aF.BoxBotColor = bo
									end
								end,
							})
							a8.addToggleSafe(bn, "BoxFill", {
								Text = "Box Fill",
								Description = "Gradient fill inside player boxes",
								Default = _F,
								Callback = function(bo)
									aF.BoxFill = bo
								end,
							})
							a8.addToggleSafe(bn, "ESPGlow", {
								Text = "Box Glow",
								Description = "Add a glow around the boxes",
								Default = _F,
								Callback = function(bo)
									aF.ESPGlow = bo
								end,
							})
							a8.addSliderSafe(bn, "GlowT1", {
								Text = "Glow Top Trans",
								Description = "How see-through the glow's top is",
								Default = 0.75,
								Min = 0,
								Max = 1,
								Decimals = 2,
								Callback = function(bo)
									aF.GlowT1 = _tn(bo) or 0.75
								end,
							})
							a8.addSliderSafe(bn, "GlowT2", {
								Text = "Glow Bot Trans",
								Description = "How see-through the glow's bottom is",
								Default = 0.75,
								Min = 0,
								Max = 1,
								Decimals = 2,
								Callback = function(bo)
									aF.GlowT2 = _tn(bo) or 0.75
								end,
							})
							a8.addColorPickerSafe(bn, "ChamsColor", {
								Text = "Chams Color",
								Default = _cr(0, 210, 255),
								Callback = function(bo)
									if _tf(bo) == "Color3" then
										aF.ChamsColor = bo
									end
								end,
							})
							a8.addToggleSafe(bn, "ESPShowWeapon", {
								Text = "Show Equipped Tool",
								Description = "Shows active ball/tool above or below player",
								Default = _F,
								Callback = function(bo)
									aF.ESPShowWeapon = bo
								end,
							})
							a8.addToggleSafe(bn, "ESPArmorBar", {
								Text = "Armor / Stamina Bar",
								Description = "Shows secondary bar when attribute is available",
								Default = _F,
								Callback = function(bo)
									aF.ESPArmorBar = bo
								end,
							})
							a8.addToggleSafe(bn, "ESPShowFlags", {
								Text = "Show Movement Flags",
								Description = "Displays RUN / JUMP / AIR state tags",
								Default = _F,
								Callback = function(bo)
									aF.ESPShowFlags = bo
								end,
							})
							a8.addSliderSafe(bn, "ESPMaxDistance", {
								Text = "Max Distance",
								Description = "How far ESP shows",
								Default = 2500,
								Min = 100,
								Max = 7520,
								Decimals = 0,
								Callback = function(bo)
									aF.ESPMaxDistance = _tn(bo) or 2500
								end,
							})
							a8.addDropdownSafe(bn, "EspFont", {
								Text = "ESP Font",
								Description = "The font ESP text is written in",
								Values = {
									"GothamBold",
									"TahomaBold",
									"RobotoMono",
									"BuilderSans",
									"Montserrat",
									"Code",
									"JetBrainsMono",
									"Courier Prime",
								},
								Default = "GothamBold",
								Callback = function(bo)
									if type(bo) == "string" then
										aF.EspFont = bo
										a9:SetFont(bo)
									end
								end,
							})
						end
					end
					local a_ =
						{ BallCache = {}, HoopCache = {}, RingDrawings = {}, RingParts = {}, CustomEntries = {}, LastScanAt = 0 }
					a5.CourtESP = a_
					do
						local ba = { "basketball", "ball", "gameball" }
						local bc = { "hoop", "rim", "basket", "goal", "net" }
						local function bd(be, bf)
							local bh = _ts(be or ""):lower()
							for _, kw in _ip(bf) do
								if bh:find(kw, 1, _T) then
									return _T
								end
							end
							return _F
						end
						local function be(bf)
							if _tf(bf) ~= "Instance" or not bf.Parent then
								return _F
							end
							if aK and aK:GetPlayerFromCharacter(bf.Parent) then
								return _F
							end
							if bf:IsA("BasePart") then
								if bf.Shape == Enum.PartType.Ball and bd(bf.Name, ba) then
									return _T
								end
								if bd(bf.Name, ba) and bf.Size.Magnitude < 12 then
									return _T
								end
							elseif bf:IsA("Model") and bd(bf.Name, ba) then
								local bh = bf.PrimaryPart or bf:FindFirstChildWhichIsA("BasePart")
								if bh and bh.Size.Magnitude < 14 then
									return _T
								end
							end
							return _F
						end
						local function bf(bh)
							if _tf(bh) ~= "Instance" or not bh.Parent then
								return _F
							end
							if
								bh:IsA("BasePart")
								and (
									bh.Name:lower() == "rim"
									or bh.Name:lower() == "hoop"
									or bh.Name:lower():find("rim", 1, _T)
									or bh.Name:lower():find("hoop", 1, _T)
								)
							then
								if bh.Anchored and bh.Position.Y >= 5 then
									return _T
								end
							elseif bh:IsA("Model") and bd(bh.Name, bc) then
								local bi = bh:FindFirstChild("Rim", _T)
									or bh:FindFirstChild("Hoop", _T)
									or bh.PrimaryPart
									or bh:FindFirstChildWhichIsA("BasePart")
								if bi and bi:IsA("BasePart") and bi.Position.Y >= 5 then
									return _T
								end
							end
							return _F
						end
						local function bh(bi)
							if _tf(bi) ~= "Instance" or not bi.Parent then
								return nil
							end
							if bi:IsA("BasePart") then
								return bi
							end
							if bi:IsA("Model") then
								return bi:FindFirstChild("Rim", _T)
									or bi.PrimaryPart
									or bi:FindFirstChildWhichIsA("BasePart")
							end
							return nil
						end
						local function bi()
							for _, ln in _ip(a_.RingDrawings) do
								_pc(function()
									ln.Visible = _F
									ln:Remove()
								end)
							end
							table.clear(a_.RingDrawings)
							for _, p in _ip(a_.RingParts) do
								_pc(function()
									p:Destroy()
								end)
							end
							table.clear(a_.RingParts)
						end
						local function bj(bk, bl)
							local bm = bk[bl]
							if not bm then
								return
							end
							if bm.Highlight then
								_pc(function()
									bm.Highlight:Destroy()
								end)
							end
							if bm.Billboard then
								_pc(function()
									bm.Billboard:Destroy()
								end)
							end
							bk[bl] = nil
						end
						local function bk()
							for bl in _pr(a_.BallCache) do
								bj(a_.BallCache, bl)
							end
							for bl in _pr(a_.HoopCache) do
								bj(a_.HoopCache, bl)
							end
							bi()
						end
						a_.clearAll = bk
						local function bl(bm)
							local bn = os.clock()
							if not bm and (bn - a_.LastScanAt) < 2.5 then
								return
							end
							a_.LastScanAt = bn
							local ws = aY or workspace
							if not ws then
								return
							end
							for _, bo in _ip(ws:GetDescendants()) do
								if be(bo) and not a_.BallCache[bo] then
									a_.BallCache[bo] = { Inst = bo, Kind = "Ball" }
								elseif bf(bo) and not a_.HoopCache[bo] then
									a_.HoopCache[bo] = { Inst = bo, Kind = "Hoop" }
								end
							end
						end
						a_.scan = bl
						local function bm()
							local ws = aY or workspace
							if not ws then
								return
							end
							a8.trackConn("CourtDescAdded", ws.DescendantAdded, function(bn)
								if
									not (
										a1("ESPBallEnabled", _F)
										or a1("ESPHoopEnabled", _F)
										or a1("ESPRangeRings", _F)
									)
								then
									return
								end
								if be(bn) and not a_.BallCache[bn] then
									a_.BallCache[bn] = { Inst = bn, Kind = "Ball" }
								elseif bf(bn) and not a_.HoopCache[bn] then
									a_.HoopCache[bn] = { Inst = bn, Kind = "Hoop" }
								end
							end)
							a8.trackConn("CourtDescRemoving", ws.DescendantRemoving, function(bn)
								if a_.BallCache[bn] then
									bj(a_.BallCache, bn)
								end
								if a_.HoopCache[bn] then
									bj(a_.HoopCache, bn)
								end
							end)
						end
						a_.bindWatchers = bm
						local function bn(bo, bq, br)
							if not bq or not bq.Parent then
								return
							end
							if not bo.Highlight or bo.Highlight.Parent ~= bo.Inst then
								if bo.Highlight then
									_pc(function()
										bo.Highlight:Destroy()
									end)
								end
								local hl = _iw("Highlight")
								hl.Name = "_KH_CourtHighlight"
								hl.Adornee = bo.Inst
								hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
								hl.FillColor = br
								hl.OutlineColor = br
								hl.FillTransparency = 0.6
								hl.OutlineTransparency = 0
								hl.Parent = bo.Inst
								bo.Highlight = hl
							end
							bo.Highlight.Enabled = _T
							bo.Highlight.FillColor = br
							bo.Highlight.OutlineColor = br
							if not bo.Billboard or bo.Billboard.Parent ~= bq then
								if bo.Billboard then
									_pc(function()
										bo.Billboard:Destroy()
									end)
								end
								local bb = _iw("BillboardGui")
								bb.Name = "_KH_CourtBillboard"
								bb.Adornee = bq
								bb.Size = _uo(140, 34)
								bb.StudsOffsetWorldSpace = _vn(0, 2.2, 0)
								bb.AlwaysOnTop = _T
								bb.Parent = bq
								local bs = _iw("TextLabel")
								bs.Name = "Label"
								bs.Size = _us(1, 1)
								bs.BackgroundTransparency = 1
								bs.Font = Enum.Font.GothamBold
								bs.TextSize = 12
								bs.TextStrokeTransparency = 0.25
								bs.TextColor3 = br
								bs.Parent = bb
								bo.Billboard = bb
								bo.Label = bs
							end
						end
						local function bo(bq)
							local br = a6("Drawing")
							if type(br) ~= "table" or type(br.new) ~= "function" then
								return _F
							end
							while #a_.RingDrawings < bq do
								local ok, ln = _pc(br.new, "Line")
								if not ok or not ln then
									break
								end
								ln.Thickness = 1.6
								ln.Transparency = 0.85
								ln.Visible = _F
								_tin(a_.RingDrawings, ln)
							end
							return #a_.RingDrawings > 0
						end
						local function bq(br, bs, bt, bu, bw, bx)
							local by = nil
							local bz = bx
							for i = 0, bu do
								local bA = (i / bu) * math.pi * 2
								local bB = _vn(bs.X + math.cos(bA) * bt, bs.Y, bs.Z + math.sin(bA) * bt)
								local vp, _ = br:WorldToViewportPoint(bB)
								if by and vp.Z > 0 and by.Z > 0 then
									bz += 1
									local ln = a_.RingDrawings[bz]
									if ln then
										ln.From = _v2(by.X, by.Y)
										ln.To = _v2(vp.X, vp.Y)
										ln.Color = bw
										ln.Visible = _T
									end
								end
								by = vp
							end
							return bz
						end
						function a_:StepRender()
							local br = a1("ESPBallEnabled", _F) == _T
							local bs = a1("ESPHoopEnabled", _F) == _T
							local bt = a1("ESPRangeRings", _F) == _T
							if not br and not bs and not bt then
								bk()
								return
							end
							bl(_F)
							local bu = a8.getRoot()
							local bw = a8.getCamera()
							if br then
								local bx = a1("ESPBallColor", _cr(255, 165, 45))
								if _tf(bx) ~= "Color3" then
									bx = _cr(255, 165, 45)
								end
								for by, bz in _pr(a_.BallCache) do
									if not by.Parent then
										bj(a_.BallCache, by)
									else
										local bA = bh(by)
										if bA then
											bn(bz, bA, bx)
											local bB = bu and _mf((bA.Position - bu.Position).Magnitude) or 0
											local bC = by:GetAttribute("Carrier") or by:GetAttribute("Owner")
											local bD = bC and (" [" .. _ts(bC) .. "]") or ""
											if bz.Label then
												bz.Label.TextColor3 = bx
												bz.Label.Text = _sf("Ball%s %dm", bD, bB)
											end
										end
									end
								end
							else
								for bx in _pr(a_.BallCache) do
									bj(a_.BallCache, bx)
								end
							end
							local bx = {}
							if bs or bt then
								local by = a1("ESPHoopColor", _cr(110, 255, 140))
								if _tf(by) ~= "Color3" then
									by = _cr(110, 255, 140)
								end
								for bz, bA in _pr(a_.HoopCache) do
									if not bz.Parent then
										bj(a_.HoopCache, bz)
									else
										local bB = bh(bz)
										if bB then
											_tin(bx, bB)
											if bs then
												bn(bA, bB, by)
												local bC = bu and _mf((bB.Position - bu.Position).Magnitude) or 0
												if bA.Label then
													bA.Label.TextColor3 = by
													bA.Label.Text = _sf("Hoop %dm", bC)
												end
											elseif bA.Highlight or bA.Billboard then
												bj(a_.HoopCache, bz)
											end
										end
									end
								end
							else
								for by in _pr(a_.HoopCache) do
									bj(a_.HoopCache, by)
								end
							end
							if bt and bw then
								local by = 32
								local bz = _tn(a1("ESPRangeRadius", 28)) or 28
								local bA = a1("ESPRangeColor", _cr(90, 220, 255))
								if _tf(bA) ~= "Color3" then
									bA = _cr(90, 220, 255)
								end
								local bB = {}
								for _, hp in _ip(bx) do
									if not bu or (hp.Position - bu.Position).Magnitude <= 220 then
										_tin(
											bB,
											_vn(
												hp.Position.X,
												(bu and (bu.Position.Y - 2.6) or (hp.Position.Y - 9)),
												hp.Position.Z
											)
										)
									end
								end
								if #bB == 0 and bu then
									_tin(bB, _vn(bu.Position.X, bu.Position.Y - 2.6, bu.Position.Z))
								end
								local bC = #bB * by
								if bo(bC) then
									local bD = 0
									for _, bE in _ip(bB) do
										bD = bq(bw, bE, bz, by, bA, bD)
									end
									for i = bD + 1, #a_.RingDrawings do
										a_.RingDrawings[i].Visible = _F
									end
								end
							elseif #a_.RingDrawings > 0 then
								bi()
							end
						end
						if a2 then
							local br = a8.getOrCreateGroupbox(a2, "Court & Ball ESP", "target")
							a8.addToggleSafe(br, "ESPBallEnabled", {
								Text = "Basketball ESP",
								Description = "Highlights active basketballs with distance",
								Default = _F,
								Callback = function(bs)
									aF.ESPBallEnabled = bs
									if bs then
										a_.scan(_T)
										a_.bindWatchers()
									end
								end,
							})
							a8.addColorPickerSafe(br, "ESPBallColor", {
								Text = "Ball Color",
								Default = _cr(255, 165, 45),
								Callback = function(bs)
									if _tf(bs) == "Color3" then
										aF.ESPBallColor = bs
									end
								end,
							})
							a8.addToggleSafe(br, "ESPHoopEnabled", {
								Text = "Hoop / Rim ESP",
								Description = "Highlights court rims and shows distance",
								Default = _F,
								Callback = function(bs)
									aF.ESPHoopEnabled = bs
									if bs then
										a_.scan(_T)
										a_.bindWatchers()
									end
								end,
							})
							a8.addColorPickerSafe(br, "ESPHoopColor", {
								Text = "Hoop Color",
								Default = _cr(110, 255, 140),
								Callback = function(bs)
									if _tf(bs) == "Color3" then
										aF.ESPHoopColor = bs
									end
								end,
							})
							a8.addToggleSafe(br, "ESPRangeRings", {
								Text = "3PT / Shot Range Rings",
								Description = "Draws shot range rings around hoops when Drawing is supported",
								Default = _F,
								Callback = function(bs)
									aF.ESPRangeRings = bs
									if bs then
										a_.scan(_T)
										a_.bindWatchers()
									else
										bi()
									end
								end,
							})
							a8.addSliderSafe(br, "ESPRangeRadius", {
								Text = "Ring Radius (Studs)",
								Default = 28,
								Min = 8,
								Max = 80,
								Decimals = 0,
								Callback = function(bs)
									aF.ESPRangeRadius = _tn(bs) or 28
								end,
							})
							a8.addColorPickerSafe(br, "ESPRangeColor", {
								Text = "Ring Color",
								Default = _cr(90, 220, 255),
								Callback = function(bs)
									if _tf(bs) == "Color3" then
										aF.ESPRangeColor = bs
									end
								end,
							})
						end
					end
					local ba =
						{ Yaw = 0, Pitch = 0, InitializedAngles = _F, SavedMouseBehavior = nil, DraggingLook = _F }
					a5.Camera = ba
					do
						local function bc(bd)
							if not bd then
								return
							end
							local rx, ry, _ = bd.CFrame:ToEulerAnglesYXZ()
							ba.Pitch = rx
							ba.Yaw = ry
							ba.InitializedAngles = _T
						end
						local function bd(dt)
							local be = a8.getCamera()
							local bf = a1("FreeCam", _F) == _T
							if bf and be then
								if not ba.InitializedAngles then
									bc(be)
									if aG.CameraType == nil then
										aG.CameraType = be.CameraType
										aG.CameraSubject = be.CameraSubject
									end
									if ba.SavedMouseBehavior == nil and aM then
										ba.SavedMouseBehavior = aM.MouseBehavior
									end
								end
								if aH.FreeCam and type(aB.clearConnection) == "function" then
									aB.clearConnection("FreeCam")
								end
								be.CameraType = Enum.CameraType.Scriptable
								local bh = _tn(a1("FreeCamSens", 0.35)) or 0.35
								local bi = _tn(a1("FreeCamSpeed", 60)) or 60
								if aM then
									local bj = aM:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
									if bj then
										aM.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition
										local bk = aM:GetMouseDelta()
										ba.Yaw -= bk.X * bh * 0.008
										ba.Pitch = _mc(ba.Pitch - bk.Y * bh * 0.008, -1.52, 1.52)
									elseif
										ba.SavedMouseBehavior ~= nil
										and aM.MouseBehavior == Enum.MouseBehavior.LockCurrentPosition
									then
										aM.MouseBehavior = ba.SavedMouseBehavior
									end
								end
								local bj = _CF.fromEulerAnglesYXZ(ba.Pitch, ba.Yaw, 0)
								local bk = (aG.FreeCamCFrame and aG.FreeCamCFrame.Position) or be.CFrame.Position
								local bl = _V3.zero
								if aM then
									if aM:IsKeyDown(Enum.KeyCode.W) then
										bl += bj.LookVector
									end
									if aM:IsKeyDown(Enum.KeyCode.S) then
										bl -= bj.LookVector
									end
									if aM:IsKeyDown(Enum.KeyCode.D) then
										bl += bj.RightVector
									end
									if aM:IsKeyDown(Enum.KeyCode.A) then
										bl -= bj.RightVector
									end
									if aM:IsKeyDown(Enum.KeyCode.Space) or aM:IsKeyDown(Enum.KeyCode.E) then
										bl += _vn(0, 1, 0)
									end
									if aM:IsKeyDown(Enum.KeyCode.LeftControl) or aM:IsKeyDown(Enum.KeyCode.Q) then
										bl -= _vn(0, 1, 0)
									end
									if aM:IsKeyDown(Enum.KeyCode.LeftShift) then
										bi = bi * 2
									end
								end
								if bl.Magnitude > 0 then
									bk = bk + bl.Unit * bi * (dt or 0.016)
								end
								local bm = _cf(bk) * bj
								aG.FreeCamCFrame = bm
								be.CFrame = bm
							elseif ba.InitializedAngles then
								ba.InitializedAngles = _F
								if aM and ba.SavedMouseBehavior ~= nil then
									_pc(function()
										aM.MouseBehavior = ba.SavedMouseBehavior
									end)
									ba.SavedMouseBehavior = nil
								end
							end
							local bh = a1("CameraFOVToggle", _F) == _T
							if bh and be then
								if aG.CameraFOV == nil then
									aG.CameraFOV = be.FieldOfView
								end
								be.FieldOfView = _tn(a1("CameraFOV", 70)) or 70
							end
							local bi = a1("Force3rdPerson", _F) == _T
							if bi and aZ then
								if aG.CameraMode == nil then
									aG.CameraMode = aZ.CameraMode
								end
								if aG.CameraMinZoom == nil then
									aG.CameraMinZoom = aZ.CameraMinZoomDistance
								end
								_pc(function()
									aZ.CameraMode = Enum.CameraMode.Classic
									if aZ.CameraMinZoomDistance < 5 then
										aZ.CameraMinZoomDistance = 5
									end
								end)
							end
						end
						ba.step = bd
						function ba.restoreAll()
							ba.InitializedAngles = _F
							local be = a8.getCamera()
							if be then
								if aG.CameraFOV ~= nil then
									be.FieldOfView = aG.CameraFOV
								end
								if aG.CameraType ~= nil then
									be.CameraType = aG.CameraType
								end
								if aG.CameraSubject ~= nil then
									be.CameraSubject = aG.CameraSubject
								end
							end
							if aZ then
								if aG.CameraMode ~= nil then
									_pc(function()
										aZ.CameraMode = aG.CameraMode
									end)
								end
								if aG.CameraMinZoom ~= nil then
									_pc(function()
										aZ.CameraMinZoomDistance = aG.CameraMinZoom
									end)
								end
							end
							if aM and ba.SavedMouseBehavior ~= nil then
								_pc(function()
									aM.MouseBehavior = ba.SavedMouseBehavior
								end)
								ba.SavedMouseBehavior = nil
							end
						end
						if a3 then
							local be = a8.getOrCreateGroupbox(a3, "Camera & Lighting", "camera")
							a8.addSliderSafe(be, "FreeCamSens", {
								Text = "Look Sensitivity",
								Description = "Mouse look sensitivity while Free Cam is active (hold RMB)",
								Default = 0.35,
								Min = 0.05,
								Max = 2.0,
								Decimals = 2,
								Callback = function(bf)
									aF.FreeCamSens = _tn(bf) or 0.35
								end,
							})
						end
					end
					local bc = {
						SavedLighting = {},
						SavedAtmosphere = nil,
						SavedPostEffects = {},
						DisabledParticles = {},
						WeatherGui = nil,
						WeatherDrops = {},
					}
					a5.World = bc
					do
						local function bd()
							if not aO then
								return
							end
							if bc.SavedLighting.Brightness == nil then
								bc.SavedLighting.Brightness = aO.Brightness
								bc.SavedLighting.ClockTime = aO.ClockTime
								bc.SavedLighting.GlobalShadows = aO.GlobalShadows
								bc.SavedLighting.FogStart = aO.FogStart
								bc.SavedLighting.FogEnd = aO.FogEnd
								bc.SavedLighting.Ambient = aO.Ambient
								bc.SavedLighting.OutdoorAmbient = aO.OutdoorAmbient
							end
							local be = aO:FindFirstChildOfClass("Atmosphere")
							if be and not bc.SavedAtmosphere then
								bc.SavedAtmosphere = {
									Instance = be,
									Density = be.Density,
									Offset = be.Offset,
									Haze = be.Haze,
									Glare = be.Glare,
								}
							end
						end
						local function be(bf)
							if not aO then
								return
							end
							bd()
							if bf then
								if aO.FogEnd < 100000000 then
									aO.FogStart = 1e9
									aO.FogEnd = 1e9
								end
								local bh = aO:FindFirstChildOfClass("Atmosphere")
								if bh then
									bh.Density = 0
									bh.Offset = 0
									bh.Haze = 0
									bh.Glare = 0
								end
							else
								if bc.SavedLighting.FogStart ~= nil then
									aO.FogStart = bc.SavedLighting.FogStart
								end
								if bc.SavedLighting.FogEnd ~= nil then
									aO.FogEnd = bc.SavedLighting.FogEnd
								end
								local bh = bc.SavedAtmosphere
								if bh and bh.Instance and bh.Instance.Parent then
									bh.Instance.Density = bh.Density
									bh.Instance.Offset = bh.Offset
									bh.Instance.Haze = bh.Haze
									bh.Instance.Glare = bh.Glare
								end
							end
						end
						local function bf(bh)
							bd()
							if bh then
								if aO then
									aO.GlobalShadows = _F
									aO.Brightness = _mx(aO.Brightness, 2)
									for _, bi in _ip(aO:GetChildren()) do
										if
											bi:IsA("PostEffect")
											or bi:IsA("BloomEffect")
											or bi:IsA("BlurEffect")
											or bi:IsA("DepthOfFieldEffect")
											or bi:IsA("SunRaysEffect")
										then
											if bc.SavedPostEffects[bi] == nil then
												bc.SavedPostEffects[bi] = bi.Enabled
											end
											_pc(function()
												bi.Enabled = _F
											end)
										end
									end
								end
								local ws = aY or workspace
								if ws then
									for _, bi in _ip(ws:GetDescendants()) do
										if
											bi:IsA("ParticleEmitter")
											or bi:IsA("Trail")
											or bi:IsA("Smoke")
											or bi:IsA("Fire")
											or bi:IsA("Sparkles")
										then
											if bc.DisabledParticles[bi] == nil then
												bc.DisabledParticles[bi] = bi.Enabled
											end
											_pc(function()
												bi.Enabled = _F
											end)
										end
									end
								end
							else
								if aO and bc.SavedLighting.GlobalShadows ~= nil and not a1("Fullbright", _F) then
									aO.GlobalShadows = bc.SavedLighting.GlobalShadows
									aO.Brightness = bc.SavedLighting.Brightness
								end
								for bi, bj in _pr(bc.SavedPostEffects) do
									if bi and bi.Parent then
										_pc(function()
											bi.Enabled = bj
										end)
									end
								end
								table.clear(bc.SavedPostEffects)
								for bi, bj in _pr(bc.DisabledParticles) do
									if bi and bi.Parent then
										_pc(function()
											bi.Enabled = bj
										end)
									end
								end
								table.clear(bc.DisabledParticles)
							end
						end
						bc.applyFPSBoost = bf
						local function bh()
							if bc.WeatherGui then
								_pc(function()
									bc.WeatherGui:Destroy()
								end)
								bc.WeatherGui = nil
							end
							table.clear(bc.WeatherDrops)
						end
						local function bi()
							if bc.WeatherGui and bc.WeatherGui.Parent then
								return
							end
							local bj = _iw("ScreenGui")
							bj.Name = "_KH_WeatherLayer"
							bj.IgnoreGuiInset = _T
							bj.ResetOnSpawn = _F
							bj.DisplayOrder = 100
							bj.Parent = a8.getGuiParent()
							bc.WeatherGui = bj
						end
						local function bj(dt)
							local bk = a1("WeatherEnabled", _F) == _T
							if not bk then
								if bc.WeatherGui then
									bh()
								end
								return
							end
							bi()
							local bl = _ts(a1("WeatherKind", "Snow") or "Snow")
							local bm = _mc(_mf(_tn(a1("WeatherAmount", 36)) or 36), 8, 90)
							local bn = _mc(_tn(a1("WeatherSize", 4)) or 4, 2, 12)
							while #bc.WeatherDrops < bm do
								local bo = _iw("Frame")
								bo.BorderSizePixel = 0
								bo.BackgroundColor3 = (bl == "Rain") and _cr(165, 210, 255)
									or (bl == "Embers" and _cr(255, 145, 70) or _cr(240, 246, 255))
								bo.BackgroundTransparency = (bl == "Rain") and 0.35 or 0.25
								bo.Parent = bc.WeatherGui
								local bq = _iw("UICorner")
								bq.CornerRadius = UDim.new(bl == "Rain" and 0 or 1, 0)
								bq.Parent = bo
								_tin(
									bc.WeatherDrops,
									{
										frame = bo,
										x = math.random(),
										y = math.random(),
										spd = 0.22 + math.random() * 0.45,
										drift = (math.random() - 0.5) * 0.08,
									}
								)
							end
							while #bc.WeatherDrops > bm do
								local bo = _trm(bc.WeatherDrops)
								if bo and bo.frame then
									_pc(function()
										bo.frame:Destroy()
									end)
								end
							end
							local bo = _mn(dt or 0.016, 0.05)
							for _, d in _ip(bc.WeatherDrops) do
								if bl == "Rain" then
									d.y = d.y + d.spd * 2.4 * bo
									d.x = d.x + 0.06 * bo
									d.frame.Size = _uo(_mx(1, _mf(bn * 0.4)), bn * 3)
									d.frame.BackgroundColor3 = _cr(165, 210, 255)
								elseif bl == "Embers" then
									d.y = d.y - d.spd * 0.75 * bo
									d.x = d.x + d.drift * bo
									d.frame.Size = _uo(bn, bn)
									d.frame.BackgroundColor3 = _cr(255, 145, 70)
								else
									d.y = d.y + d.spd * 0.65 * bo
									d.x = d.x + d.drift * bo
									d.frame.Size = _uo(bn, bn)
									d.frame.BackgroundColor3 = _cr(240, 246, 255)
								end
								if d.y > 1.05 then
									d.y = -0.05
									d.x = math.random()
								end
								if d.y < -0.05 then
									d.y = 1.05
									d.x = math.random()
								end
								if d.x > 1.02 then
									d.x = -0.02
								end
								if d.x < -0.02 then
									d.x = 1.02
								end
								d.frame.Position = _us(d.x, d.y)
							end
						end
						local function bk(dt)
							if aO then
								if a1("NoFog", _F) == _T then
									be(_T)
								end
								if a1("WorldAmbient", _F) == _T then
									bd()
									local bl = a1("AmbientColor", _cr(160, 160, 160))
									if _tf(bl) == "Color3" then
										aO.Ambient = bl
										aO.OutdoorAmbient = bl
									end
								end
								if a1("Fullbright", _F) == _T then
									bd()
									aO.Brightness = 2.5
									aO.ClockTime = 14
									aO.GlobalShadows = _F
								elseif a1("TimeOfDayEnabled", _F) == _T then
									bd()
									aO.ClockTime = _tn(a1("TimeOfDay", 14)) or 14
								end
							end
							bj(dt)
						end
						bc.step = bk
						function bc.restoreAll()
							bh()
							bf(_F)
							be(_F)
							if aO then
								for bl, bm in _pr(bc.SavedLighting) do
									_pc(function()
										aO[bl] = bm
									end)
								end
							end
						end
						if a3 then
							local bl = a8.getOrCreateGroupbox(a3, "World Visuals & Weather", "sun")
							a8.addToggleSafe(bl, "FPSBoost", {
								Text = "FPS Boost",
								Description = "Turns off particles, blur and shadows for better FPS",
								Default = _F,
								Callback = function(bm)
									aF.FPSBoost = bm
									bf(bm)
								end,
							})
							a8.addToggleSafe(bl, "Fullbright", {
								Text = "Fullbright",
								Description = "Brightens court lighting and disables global shadows",
								Default = _F,
								Callback = function(bm)
									aF.Fullbright = bm
									bd()
									if not bm and aO and not a1("FPSBoost", _F) then
										if bc.SavedLighting.Brightness ~= nil then
											aO.Brightness = bc.SavedLighting.Brightness
										end
										if bc.SavedLighting.GlobalShadows ~= nil then
											aO.GlobalShadows = bc.SavedLighting.GlobalShadows
										end
										if bc.SavedLighting.ClockTime ~= nil and not a1("TimeOfDayEnabled", _F) then
											aO.ClockTime = bc.SavedLighting.ClockTime
										end
									end
								end,
							})
							a8.addToggleSafe(bl, "TimeOfDayEnabled", {
								Text = "Custom Clock Time",
								Default = _F,
								Callback = function(bm)
									aF.TimeOfDayEnabled = bm
									bd()
									if
										not bm
										and aO
										and bc.SavedLighting.ClockTime ~= nil
										and not a1("Fullbright", _F)
									then
										aO.ClockTime = bc.SavedLighting.ClockTime
									end
								end,
							})
							a8.addSliderSafe(bl, "TimeOfDay", {
								Text = "Clock Time",
								Default = 14,
								Min = 0,
								Max = 24,
								Decimals = 1,
								Callback = function(bm)
									aF.TimeOfDay = _tn(bm) or 14
								end,
							})
							a8.addToggleSafe(bl, "WeatherEnabled", {
								Text = "Weather Overlay",
								Description = "Renders lightweight client weather particles",
								Default = _F,
								Callback = function(bm)
									aF.WeatherEnabled = bm
									if not bm then
										bh()
									end
								end,
							})
							a8.addDropdownSafe(bl, "WeatherKind", {
								Text = "Weather Kind",
								Values = { "Snow", "Rain", "Embers" },
								Default = "Snow",
								Callback = function(bm)
									if type(bm) == "string" then
										aF.WeatherKind = bm
									end
								end,
							})
							a8.addSliderSafe(bl, "WeatherAmount", {
								Text = "Weather Amount",
								Default = 36,
								Min = 8,
								Max = 90,
								Decimals = 0,
								Callback = function(bm)
									aF.WeatherAmount = _tn(bm) or 36
								end,
							})
							a8.addSliderSafe(bl, "WeatherSize", {
								Text = "Weather Size",
								Default = 4,
								Min = 2,
								Max = 12,
								Decimals = 0,
								Callback = function(bm)
									aF.WeatherSize = _tn(bm) or 4
								end,
							})
						end
					end
					local bd = {
						CrossGui = nil,
						CrossParts = nil,
						PerfGui = nil,
						PerfLabel = nil,
						LastPerfAt = 0,
						FrameCount = 0,
						CurrentFPS = 60,
						StartedClock = os.clock(),
					}
					a5.Crosshair = bd
					do
						local function be()
							if bd.CrossGui then
								_pc(function()
									bd.CrossGui:Destroy()
								end)
								bd.CrossGui = nil
								bd.CrossParts = nil
							end
						end
						local function bf()
							if bd.CrossGui and bd.CrossGui.Parent and bd.CrossParts then
								return bd.CrossParts
							end
							be()
							local bh = _iw("ScreenGui")
							bh.Name = "_KH_CustomCrosshair"
							bh.IgnoreGuiInset = _T
							bh.ResetOnSpawn = _F
							bh.DisplayOrder = 99990
							bh.Parent = a8.getGuiParent()
							local bi = _iw("Frame")
							bi.AnchorPoint = _v2(0.5, 0.5)
							bi.Position = _us(0.5, 0.5)
							bi.Size = _uo(40, 40)
							bi.BackgroundTransparency = 1
							bi.Parent = bh
							local function bj(bk)
								local f = _iw("Frame")
								f.Name = bk
								f.BorderSizePixel = 0
								f.BackgroundColor3 = _cn(1, 1, 1)
								f.Parent = bi
								local st = _iw("UIStroke")
								st.Thickness = 1
								st.Color = _cn(0, 0, 0)
								st.Transparency = 0.25
								st.Parent = f
								return f
							end
							local bk = {
								Root = bi,
								Top = bj("Top"),
								Bottom = bj("Bottom"),
								Left = bj("Left"),
								Right = bj("Right"),
								Dot = bj("CenterDot"),
							}
							local bl = _iw("UICorner")
							bl.CornerRadius = UDim.new(1, 0)
							bl.Parent = bk.Dot
							bd.CrossGui = bh
							bd.CrossParts = bk
							return bk
						end
						local function bh()
							if bd.PerfGui then
								_pc(function()
									bd.PerfGui:Destroy()
								end)
								bd.PerfGui = nil
								bd.PerfLabel = nil
							end
						end
						local function bi()
							if bd.PerfGui and bd.PerfGui.Parent and bd.PerfLabel then
								return bd.PerfLabel
							end
							bh()
							local bj = _iw("ScreenGui")
							bj.Name = "_KH_PerfHud"
							bj.IgnoreGuiInset = _T
							bj.ResetOnSpawn = _F
							bj.DisplayOrder = 99980
							bj.Parent = a8.getGuiParent()
							local bk = _iw("Frame")
							bk.AnchorPoint = _v2(0.5, 0)
							bk.Position = _un(0.5, 0, 0, 12)
							bk.AutomaticSize = Enum.AutomaticSize.X
							bk.Size = _uo(0, 26)
							bk.BackgroundColor3 = _cr(16, 16, 18)
							bk.BackgroundTransparency = 0.15
							bk.BorderSizePixel = 0
							bk.Parent = bj
							local bl = _iw("UIPadding")
							bl.PaddingLeft = UDim.new(0, 10)
							bl.PaddingRight = UDim.new(0, 10)
							bl.Parent = bk
							local bm = _iw("UICorner")
							bm.CornerRadius = UDim.new(0, 6)
							bm.Parent = bk
							local bn = _iw("UIStroke")
							bn.Thickness = 1
							bn.Color = _cr(48, 48, 56)
							bn.Parent = bk
							local bo = _iw("TextLabel")
							bo.AutomaticSize = Enum.AutomaticSize.X
							bo.Size = _us(0, 1)
							bo.BackgroundTransparency = 1
							bo.Font = Enum.Font.GothamMedium
							bo.TextSize = 12
							bo.TextColor3 = _cr(238, 240, 245)
							bo.Text = "Katalyst | 60 fps"
							bo.Parent = bk
							bd.PerfGui = bj
							bd.PerfLabel = bo
							return bo
						end
						local function bj()
							if not aR then
								return 0
							end
							local ok, bk = _pc(function()
								local bl = aR:FindFirstChild("Network")
								local bm = bl and bl:FindFirstChild("ServerStatsItem")
								local bn = bm and bm:FindFirstChild("Data Ping")
								return bn and _mf(bn:GetValue()) or 0
							end)
							return ok and _tn(bk) or 0
						end
						local function bk(dt)
							bd.FrameCount += 1
							local bl = os.clock()
							if dt and dt > 0 then
								bd.CurrentFPS = _mf((bd.CurrentFPS * 0.9) + ((1 / dt) * 0.1) + 0.5)
							end
							local bm = a1("CustomCrosshair", _F) == _T
							if bm then
								local bn = bf()
								local sz = _mc(_mf(_tn(a1("CrosshairSize", 8)) or 8), 2, 30)
								local bo = _mc(_mf(_tn(a1("CrosshairGap", 4)) or 4), 0, 24)
								local bq = _mc(_mf(_tn(a1("CrosshairThickness", 2)) or 2), 1, 8)
								local br = a1("CrosshairColor", _cr(0, 225, 255))
								if _tf(br) ~= "Color3" then
									br = _cr(0, 225, 255)
								end
								bn.Top.BackgroundColor3 = br
								bn.Bottom.BackgroundColor3 = br
								bn.Left.BackgroundColor3 = br
								bn.Right.BackgroundColor3 = br
								bn.Dot.BackgroundColor3 = br
								bn.Top.AnchorPoint = _v2(0.5, 1)
								bn.Top.Position = _un(0.5, 0, 0.5, -bo)
								bn.Top.Size = _uo(bq, sz)
								bn.Bottom.AnchorPoint = _v2(0.5, 0)
								bn.Bottom.Position = _un(0.5, 0, 0.5, bo)
								bn.Bottom.Size = _uo(bq, sz)
								bn.Left.AnchorPoint = _v2(1, 0.5)
								bn.Left.Position = _un(0.5, -bo, 0.5, 0)
								bn.Left.Size = _uo(sz, bq)
								bn.Right.AnchorPoint = _v2(0, 0.5)
								bn.Right.Position = _un(0.5, bo, 0.5, 0)
								bn.Right.Size = _uo(sz, bq)
								bn.Dot.AnchorPoint = _v2(0.5, 0.5)
								bn.Dot.Position = _us(0.5, 0.5)
								bn.Dot.Size = _uo(_mx(2, bq), _mx(2, bq))
							elseif bd.CrossGui then
								be()
							end
							local bn = a1("PerfOverlay", _F) == _T
							if bn then
								local bo = bi()
								if (bl - bd.LastPerfAt) >= 0.4 then
									bd.LastPerfAt = bl
									local bq = bj()
									local br = 0
									if aR and type(aR.GetTotalMemoryUsageMb) == "function" then
										local bs, m = _pc(aR.GetTotalMemoryUsageMb, aR)
										if bs and type(m) == "number" then
											br = _mf(m)
										end
									end
									local bs = a8.formatClockShort(bl - bd.StartedClock)
									local bt = aK and #aK:GetPlayers() or 0
									bo.Text = _sf(
										"Sequence Basketball  |  %d fps  |  %d ms  |  %d MB  |  %d plrs  |  %s",
										bd.CurrentFPS,
										bq,
										br,
										bt,
										bs
									)
								end
							elseif bd.PerfGui then
								bh()
							end
						end
						bd.step = bk
						function bd.cleanup()
							be()
							bh()
						end
						if a3 then
							local bl = a8.getOrCreateGroupbox(a3, "Crosshair & FPS", "crosshair")
							a8.addToggleSafe(bl, "CustomCrosshair", {
								Text = "Center Crosshair",
								Description = "Show a crosshair in the center of your screen",
								Default = _F,
								Callback = function(bm)
									aF.CustomCrosshair = bm
									if not bm then
										be()
									end
								end,
							})
							a8.addColorPickerSafe(bl, "CrosshairColor", {
								Text = "Crosshair Color",
								Default = _cr(0, 225, 255),
								Callback = function(bm)
									if _tf(bm) == "Color3" then
										aF.CrosshairColor = bm
									end
								end,
							})
							a8.addSliderSafe(bl, "CrosshairSize", {
								Text = "Crosshair Length",
								Default = 8,
								Min = 2,
								Max = 24,
								Decimals = 0,
								Callback = function(bm)
									aF.CrosshairSize = _tn(bm) or 8
								end,
							})
							a8.addSliderSafe(bl, "CrosshairGap", {
								Text = "Crosshair Gap",
								Default = 4,
								Min = 0,
								Max = 20,
								Decimals = 0,
								Callback = function(bm)
									aF.CrosshairGap = _tn(bm) or 4
								end,
							})
							a8.addSliderSafe(bl, "CrosshairThickness", {
								Text = "Crosshair Thickness",
								Default = 2,
								Min = 1,
								Max = 6,
								Decimals = 0,
								Callback = function(bm)
									aF.CrosshairThickness = _tn(bm) or 2
								end,
							})
							local bm = a8.getOrCreateGroupbox(a3, "Performance & HUD", "activity")
							a8.addToggleSafe(bm, "PerfOverlay", {
								Text = "Performance HUD",
								Description = "Rolls fps, ping, memory and uptime at the top of the screen",
								Default = _F,
								Callback = function(bn)
									aF.PerfOverlay = bn
									if not bn then
										bh()
									end
								end,
							})
						end
					end
					local be = {
						LastDeathCFrame = nil,
						LastAFKPulseAt = 0,
						ErrorConnsDisabled = _F,
						NearbyInside = {},
						LastNearbyCheck = 0,
						ChatHistory = {},
					}
					a5.Safety = be
					do
						local function bf()
							local bh = a6("getconnections")
							if type(bh) ~= "function" then
								return _F
							end
							local bi, bj = _pc(function()
								return game:GetService("ScriptContext")
							end)
							if not bi or not bj then
								return _F
							end
							local bk, bl = _pc(bh, bj.Error)
							if not bk or type(bl) ~= "table" then
								return _F
							end
							for _, bm in _ip(bl) do
								_pc(function()
									if bm.Disable then
										bm:Disable()
									elseif bm.Disconnect then
										bm:Disconnect()
									end
								end)
							end
							be.ErrorConnsDisabled = _T
							return _T
						end
						be.suppressScriptErrors = bf
						local function bh()
							if aU then
								_pc(function()
									aU:CaptureController()
									aU:ClickButton2(_v2(0, 0))
								end)
							end
							if aV then
								_pc(function()
									aV:SendKeyEvent(_T, Enum.KeyCode.Unknown, _F, game)
									task.defer(function()
										_pc(function()
											aV:SendKeyEvent(_F, Enum.KeyCode.Unknown, _F, game)
										end)
									end)
								end)
							end
							be.LastAFKPulseAt = os.clock()
						end
						be.pulseAntiAFK = bh
						local function bi(bj)
							a8.clearTrackedConn("TPDeathCharAdded")
							a8.clearTrackedConn("TPDeathDied")
							be.LastDeathCFrame = nil
							if not bj or not aZ then
								return
							end
							local function bk(bl)
								a8.clearTrackedConn("TPDeathDied")
								if not bl then
									return
								end
								local bm = bl:FindFirstChildOfClass("Humanoid") or bl:WaitForChild("Humanoid", 5)
								local bn = bl:FindFirstChild("HumanoidRootPart")
									or bl:WaitForChild("HumanoidRootPart", 5)
								if not bm or not bn then
									return
								end
								be.LastDeathCFrame = bn.CFrame
								a8.trackConn("TPDeathDied", bm.Died, function()
									if not a1("TPOnDeath", _F) then
										return
									end
									local bo = be.LastDeathCFrame
									if not bo then
										return
									end
									local bq = aZ.CharacterAdded:Wait()
									if not a1("TPOnDeath", _F) or not bq then
										return
									end
									local br = bq:WaitForChild("HumanoidRootPart", 6)
									if br and br.Parent then
										_tkw(0.15)
										br.CFrame = bo
										br.AssemblyLinearVelocity = _V3.zero
									end
								end)
							end
							if aZ.Character then
								_tks(bk, aZ.Character)
							end
							a8.trackConn("TPDeathCharAdded", aZ.CharacterAdded, function(bl)
								_tkw(0.25)
								bk(bl)
							end)
						end
						be.setupTPOnDeath = bi
						local function bj()
							if not aS then
								return
							end
							local bk, bl = _pc(function()
								return aS.ErrorMessageChanged
							end)
							if not bk or not bl then
								return
							end
							a8.trackConn("BanWatchError", bl, function()
								if not a1("BanWatch", _F) then
									return
								end
								local bm, bn = _pc(function()
									return aS:GetErrorMessage()
								end)
								local bo, bq = _pc(function()
									return aS:GetErrorCode()
								end)
								if bm and type(bn) == "string" and bn ~= "" then
									local br = _sf("[%s] %s", bo and _ts(bq) or "Err", bn:sub(1, 140))
									a8.safeNotify("Disconnect / Error", br, "Warning", 5)
									if a5.Webhook and type(a5.Webhook.emit) == "function" then
										a5.Webhook.emit("Disconnect", br)
									end
								end
							end)
						end
						local function bk()
							if not aZ then
								return
							end
							local bl, bm = _pc(function()
								return aZ.Chatted
							end)
							if not bl or not bm then
								return
							end
							a8.trackConn("LocalChatted", bm, function(bn)
								if type(bn) ~= "string" then
									return
								end
								_tin(be.ChatHistory, { at = os.time(), text = bn:sub(1, 200) })
								if #be.ChatHistory > 30 then
									_trm(be.ChatHistory, 1)
								end
								if not a1("ChatCommands", _F) then
									return
								end
								local bo = bn:match("^%s*(.-)%s*$"):lower()
								if bo == ";rejoin" or bo == "/zh rejoin" then
									if a5.Servers and type(a5.Servers.rejoinSameSpot) == "function" then
										a5.Servers.rejoinSameSpot()
									end
								elseif bo == ";hop" or bo == "/zh hop" then
									if a5.Servers and type(a5.Servers.performHop) == "function" then
										a5.Servers.performHop(a1("HopTo", "Random"))
									end
								elseif bo == ";spot" or bo == "/zh spot" then
									local bq = a8.getRoot()
									if bq then
										local p = bq.Position
										local br = _sf("%.2f, %.2f, %.2f", p.X, p.Y, p.Z)
										a8.safeSetClipboard(br)
										a8.safeNotify("Coordinates", "Copied " .. br, "Success", 3)
									end
								end
							end)
						end
						local function bl()
							local bm = os.clock()
							if a1("AntiAFK", _F) == _T and (bm - be.LastAFKPulseAt) >= 240 then
								bh()
							end
							if a1("TPOnDeath", _F) == _T then
								local bn = a8.getHumanoid()
								local bo = a8.getRoot()
								if bn and bn.Health > 0 and bo and bo.Parent then
									be.LastDeathCFrame = bo.CFrame
								end
							end
							if a1("NearbyAlert", _F) == _T and (bm - be.LastNearbyCheck) >= 0.35 then
								be.LastNearbyCheck = bm
								local bn = a8.getRoot()
								local bo = _tn(a1("NearbyDist", 50)) or 50
								if bn and aK then
									for _, bq in _ip(aK:GetPlayers()) do
										if bq ~= aZ then
											local ch = bq.Character
											local br = ch and ch:FindFirstChild("HumanoidRootPart")
											if br then
												local d = (br.Position - bn.Position).Magnitude
												if d <= bo and not be.NearbyInside[bq] then
													be.NearbyInside[bq] = _T
													if a5.Webhook and type(a5.Webhook.emit) == "function" then
														a5.Webhook.emit(
															"Nearby",
															_sf("%s is nearby [%dm]", bq.Name, _mf(d))
														)
													end
												elseif d > (bo + 8) and be.NearbyInside[bq] then
													be.NearbyInside[bq] = nil
												end
											else
												be.NearbyInside[bq] = nil
											end
										end
									end
								end
							end
						end
						be.step = bl
						function be.cleanup()
							bi(_F)
							table.clear(be.NearbyInside)
						end
						bj()
						bk()
						if aZ and aZ.Idled then
							a8.trackConn("ExtAntiAFKIdled", aZ.Idled, function()
								if a1("AntiAFK", _F) == _T then
									bh()
								end
							end)
						end
						if a4 then
							local bm = a8.getOrCreateGroupbox(a4, "Safety & Protections", "shield")
							a8.addToggleSafe(bm, "TPOnDeath", {
								Text = "TP Back on Death",
								Description = "Saves your position and teleports back after respawning",
								Default = _F,
								Callback = function(bn)
									aF.TPOnDeath = bn
									bi(bn)
								end,
							})
							a8.addToggleSafe(bm, "SuppressScriptErrors", {
								Text = "Suppress Script Errors",
								Description = "Disables ScriptContext.Error telemetry listeners",
								Default = _F,
								Callback = function(bn)
									aF.SuppressScriptErrors = bn
									if bn then
										bf()
									end
								end,
							})
							a8.addToggleSafe(bm, "BanWatch", {
								Text = "Disconnect / Error Watch",
								Description = "Notifies and logs GuiService disconnect errors",
								Default = _T,
								Callback = function(bn)
									aF.BanWatch = bn
								end,
							})
							a8.addToggleSafe(bm, "ChatCommands", {
								Text = "Local Chat Commands",
								Description = "Enables ;rejoin, ;hop and ;spot via LocalPlayer.Chatted",
								Default = _F,
								Callback = function(bn)
									aF.ChatCommands = bn
								end,
							})
						end
					end
					local bf = {
						ServerListMap = {},
						RecentServers = {},
						LastTimerNotify = 0,
						HopDeadline = nil,
						RejoinSpotFile = "KatalystHub/rejoin_spot.json",
						RecentServersFile = "KatalystHub/servers.json",
					}
					a5.Servers = bf
					do
						local function bh()
							local bi = a8.safeReadFile(bf.RecentServersFile)
							local bj = {}
							if bi and aQ then
								local ok, bk = _pc(aQ.JSONDecode, aQ, bi)
								if ok and type(bk) == "table" then
									bj = bk
								end
							end
							local bk = {
								{
									placeId = game.PlaceId,
									jobId = game.JobId,
									at = os.time(),
									players = aK and #aK:GetPlayers() or 1,
								},
							}
							for _, bl in _ip(bj) do
								if type(bl) == "table" and bl.jobId and bl.jobId ~= game.JobId then
									_tin(bk, bl)
									if #bk >= 12 then
										break
									end
								end
							end
							bf.RecentServers = bk
							if aQ then
								_pc(function()
									a8.safeWriteFile(bf.RecentServersFile, aQ:JSONEncode(bk))
								end)
							end
						end
						local function bi()
							local bj = a8.safeReadFile(bf.RejoinSpotFile)
							if not bj or not aQ then
								return
							end
							local ok, bk = _pc(aQ.JSONDecode, aQ, bj)
							if not ok or type(bk) ~= "table" then
								return
							end
							if _tn(bk.place) ~= game.PlaceId or (os.time() - (_tn(bk.at) or 0)) > 180 then
								a8.safeDeleteFile(bf.RejoinSpotFile)
								return
							end
							if type(bk.cf) == "table" and #bk.cf >= 12 then
								a8.safeDeleteFile(bf.RejoinSpotFile)
								_tks(function()
									local bl = os.clock() + 12
									while os.clock() < bl do
										local bm = a8.getRoot()
										if bm and bm.Parent then
											local c = bk.cf
											bm.CFrame = _cf(
												c[1],
												c[2],
												c[3],
												c[4],
												c[5],
												c[6],
												c[7],
												c[8],
												c[9],
												c[10],
												c[11],
												c[12]
											)
											bm.AssemblyLinearVelocity = _V3.zero
											a8.safeNotify(
												"Rejoin Same Spot",
												"Restored saved court position",
												"Success",
												3
											)
											break
										end
										_tkw(0.2)
									end
								end)
							end
						end
						local function bj(bk)
							if not aQ then
								return {}
							end
							local bl = (bk == "Asc") and "Asc" or "Desc"
							local bm = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								bl
							)
							local ok, bn = a8.safeHttpGet(bm)
							if not ok or type(bn) ~= "string" then
								return {}
							end
							local bo, bq = _pc(aQ.JSONDecode, aQ, bn)
							if not bo or type(bq) ~= "table" or type(bq.data) ~= "table" then
								return {}
							end
							local br = {}
							for _, bs in _ip(bq.data) do
								if
									type(bs) == "table"
									and bs.id
									and bs.id ~= game.JobId
									and (bs.playing or 0) < (bs.maxPlayers or 100)
								then
									_tin(br, bs)
								end
							end
							return br
						end
						bf.fetchServers = bj
						local function bk(bl, bm)
							if not aP then
								return _F
							end
							local ok = _pc(function()
								aP:TeleportToPlaceInstance(_tn(bl) or game.PlaceId, _ts(bm), aZ)
							end)
							if not ok then
								a8.safeNotify("Server", "Couldn't join that server", "Error", 3)
							end
							return ok
						end
						bf.teleportSafe = bk
						local function bl(bm)
							_tks(function()
								local bn = _ts(bm or a1("HopTo", "Random"))
								local bo = (bn == "Smallest" or bn == "Server Age") and "Asc" or "Desc"
								local bq = bj(bo)
								if #bq == 0 then
									a8.safeNotify("Server Hop", "No other server found, rejoining", "Warning", 3)
									bk(game.PlaceId, game.JobId)
									return
								end
								local br = bq[1]
								if bn == "Lowest Ping" then
									table.sort(bq, function(a, b)
										return (a.ping or 9999) < (b.ping or 9999)
									end)
									br = bq[1]
								elseif bn == "Smallest" then
									table.sort(bq, function(a, b)
										return (a.playing or 0) < (b.playing or 0)
									end)
									br = bq[1]
								elseif bn == "Fullest" then
									table.sort(bq, function(a, b)
										return (a.playing or 0) > (b.playing or 0)
									end)
									br = bq[1]
								elseif bn == "Random" then
									br = bq[math.random(1, #bq)]
								end
								a8.safeNotify(
									"Server Hop",
									_sf("Hopping to a server with %d players", br.playing or 0),
									"Info",
									3
								)
								if a5.Webhook and type(a5.Webhook.emit) == "function" then
									a5.Webhook.emit(
										"ServerHop",
										_sf(
											"Hopped (%s) -> %s (%d/%d)",
											bn,
											_ts(br.id),
											br.playing or 0,
											br.maxPlayers or 0
										)
									)
								end
								bk(game.PlaceId, br.id)
							end)
						end
						bf.performHop = bl
						local function bm()
							_tks(function()
								local bn = bj("Desc")
								local bo = {}
								table.clear(bf.ServerListMap)
								for bq, br in _ip(bn) do
									local bs = br.ping and (_ts(br.ping) .. " ms") or ""
									local bt =
										_sf("#%d  %d/%d players  %s", bq, br.playing or 0, br.maxPlayers or 0, bs)
									bo[bq] = bt
									bf.ServerListMap[bt] = br.id
									if bq >= 40 then
										break
									end
								end
								if #bo == 0 then
									bo[1] = "No other servers"
								end
								local bq = a8.getControl("ServerPick")
								if bq and type(bq.SetValues) == "function" then
									_pc(bq.SetValues, bq, bo)
								end
								a8.safeNotify("Servers", _sf("%d servers found", #bn), "Info", 2)
							end)
						end
						bf.refreshList = bm
						local function bn()
							local bo = a8.getRoot()
							if bo and aQ then
								local bq =
									aQ:JSONEncode({ place = game.PlaceId, at = os.time(), cf = {
										bo.CFrame:GetComponents(),
									} })
								a8.safeWriteFile(bf.RejoinSpotFile, bq)
							end
							a8.safeNotify("Rejoin", "Rejoining this server at saved spot", "Info", 3)
							bk(game.PlaceId, game.JobId)
						end
						bf.rejoinSameSpot = bn
						local function bo(bq)
							local br = _ts(bq or a1("JoinByLink", "") or "")
							local bs = br:match("gameInstanceId=([%x%-]+)")
								or br:match("([%x]+%-[%x]+%-[%x]+%-[%x]+%-[%x]+)")
								or br:match("^%s*([%w%-]+)%s*$")
							local bt = _tn(br:match("placeId=(%d+)") or br:match("roblox%.com/games/(%d+)"))
								or game.PlaceId
							if bs and #bs > 8 then
								bk(bt, bs)
							else
								a8.safeNotify("Join By Link", "That isn't a server link", "Error", 3)
							end
						end
						bf.joinByLink = bo
						local function bq()
							local br = a1("HopTimer", _F) == _T
							if not br then
								bf.HopDeadline = nil
								return
							end
							local bs = _mx(1, _tn(a1("HopTimerMins", 30)) or 30)
							if not bf.HopDeadline then
								bf.HopDeadline = os.clock() + bs * 60
								return
							end
							local bt = bf.HopDeadline - os.clock()
							if bt <= 0 then
								bf.HopDeadline = nil
								a8.safeNotify("Hop Timer", "Time's up, hopping servers", "Info", 3)
								bl(a1("HopTo", "Random"))
							elseif bt <= 60 and (os.clock() - bf.LastTimerNotify) >= 15 then
								bf.LastTimerNotify = os.clock()
								local rm = _mf(bt / 60)
								local rs = _mf(bt % 60)
								a8.safeNotify("Hop Timer", _sf("Hopping in %d:%02d", rm, rs), "Info", 2)
							end
						end
						bf.step = bq
						bh()
						bi()
						local br = a8.getControl("HopTo")
						if br and type(br.SetValues) == "function" then
							_pc(br.SetValues, br, { "Random", "Smallest", "Fullest", "Lowest Ping", "Server Age" })
						end
						if a4 then
							local bs = a8.getOrCreateGroupbox(a4, "Server Browser & Spot", "globe")
							a8.addDropdownSafe(bs, "ServerPick", {
								Text = "Server Browser",
								Description = "Lists public servers with open slots",
								Values = { "No other servers" },
								Default = nil,
								Callback = function(bt)
									aF.ServerPick = type(bt) == "string" and bt or ""
								end,
							})
							a8.addButtonSafe(bs, {
								Text = "Refresh Servers",
								Description = "Fetches live public servers for this place",
								Callback = function()
									bm()
								end,
							})
							a8.addButtonSafe(bs, {
								Text = "Join Selected Server",
								Description = "Joins the server picked in the dropdown",
								Callback = function()
									local bt = _ts(a1("ServerPick", "") or "")
									local id = bf.ServerListMap[bt]
									if id then
										bk(game.PlaceId, id)
									else
										a8.safeNotify("Servers", "Pick a server first", "Warning", 2)
									end
								end,
							})
							a8.addButtonSafe(bs, {
								Text = "Rejoin Same Spot",
								Description = "Rejoins and puts you back here",
								Callback = function()
									bn()
								end,
							})
							a8.addButtonSafe(bs, {
								Text = "Copy Server Link",
								Description = "Copies the direct Roblox server launch link",
								Callback = function()
									local bt = _sf(
										"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
										game.PlaceId,
										_ts(game.JobId)
									)
									if a8.safeSetClipboard(bt) then
										a8.safeNotify("Server", "Server link copied", "Success", 2)
									end
								end,
							})
							a8.addButtonSafe(bs, {
								Text = "Copy Job ID",
								Description = "Copies this server's JobId",
								Callback = function()
									if a8.safeSetClipboard(_ts(game.JobId)) then
										a8.safeNotify("Server", "Job ID copied", "Success", 2)
									else
										a8.safeNotify("Server", "Couldn't copy it", "Error", 2)
									end
								end,
							})
							a8.addButtonSafe(bs, {
								Text = "Join Link (Parsed)",
								Description = "Joins a pasted Roblox link or JobId across places",
								Callback = function()
									bo(aF.ServerLink)
								end,
							})
						end
					end
					local bh = { LastSentAt = 0, Queue = {}, Dispatching = _F }
					a5.Webhook = bh
					do
						local function bi(bj)
							local s = _ts(bj or "")
							if #s <= 2 then
								return s
							end
							return s:sub(1, 2) .. string.rep("*", #s - 2)
						end
						local function bj(bk)
							local s = _ts(bk or ""):match("^%s*(.-)%s*$")
							if s == "" then
								return _F
							end
							return s:match("^https://[%w%.%-]*discord[app]*%.com/api/webhooks/%d+/[%w%-%_]+") ~= nil
						end
						local function bk(bl)
							local bm = _ts(a1("WebhookUrl", "") or ""):match("^%s*(.-)%s*$")
							if not bj(bm) or not aQ then
								return _F
							end
							local ok, bn = a8.safeHttpRequest({
								Url = bm,
								Method = "POST",
								Headers = { ["Content-Type"] = "application/json" },
								Body = aQ:JSONEncode(bl),
							})
							return ok
								and (
									type(bn) ~= "table"
									or bn.StatusCode == nil
									or (bn.StatusCode >= 200 and bn.StatusCode < 300)
								)
						end
						local function bl()
							if bh.Dispatching then
								return
							end
							bh.Dispatching = _T
							_tks(function()
								while #bh.Queue > 0 and not S.Unloaded do
									local bm = os.clock()
									local bn = 2.0 - (bm - bh.LastSentAt)
									if bn > 0 then
										_tkw(bn)
									end
									local bo = _trm(bh.Queue, 1)
									if bo then
										bh.LastSentAt = os.clock()
										bk(bo)
									end
								end
								bh.Dispatching = _F
							end)
						end
						function bh.emit(bm, bn, bo)
							if not bo and not a1("WebhookEnabled", _F) then
								return _F
							end
							local bq = _ts(a1("WebhookUrl", "") or "")
							if not bj(bq) then
								return _F
							end
							local br = aZ and aZ.Name or "Unknown"
							if a1("WebhookMaskUser", _F) then
								br = bi(br)
							end
							local bs = {
								username = "Katalyst | Sequence Basketball",
								embeds = {
									{
										title = _ts(bm or "Event"),
										description = _ts(bn or ""),
										color = 54783,
										fields = {
											{ name = "Player", value = br, inline = _T },
											{ name = "PlaceId", value = _ts(game.PlaceId), inline = _T },
										},
										footer = { text = "Katalyst • " .. os.date("%H:%M:%S") },
									},
								},
							}
							_tin(bh.Queue, bs)
							if #bh.Queue > 10 then
								_trm(bh.Queue, 1)
							end
							bl()
							return _T
						end
						if a4 then
							local bm = a8.getOrCreateGroupbox(a4, "Webhook & Diagnostics", "bell-ring")
							a8.addToggleSafe(bm, "WebhookEnabled", {
								Text = "Webhook Events",
								Description = "Sends nearby/hop/disconnect alerts to your Discord webhook",
								Default = _F,
								Callback = function(bn)
									aF.WebhookEnabled = bn
								end,
							})
							a8.addInputSafe(bm, "WebhookUrl", {
								Text = "Webhook URL",
								Placeholder = "https://discord.com/api/webhooks/...",
								Default = "",
								Callback = function(bn)
									aF.WebhookUrl = _ts(bn or "")
								end,
							})
							a8.addToggleSafe(bm, "WebhookMaskUser", {
								Text = "Mask Username",
								Description = "Hides your Roblox username in webhook payloads",
								Default = _T,
								Callback = function(bn)
									aF.WebhookMaskUser = bn
								end,
							})
							a8.addButtonSafe(bm, {
								Text = "Test Webhook",
								Description = "Sends a test embed to the configured webhook",
								Callback = function()
									local bn = _ts(a1("WebhookUrl", "") or "")
									if not bj(bn) then
										a8.safeNotify("Webhook", "Enter a valid Discord webhook URL first", "Error", 3)
										return
									end
									bh.emit("Test Alert", "Sequence Basketball webhook connected.", _T)
									a8.safeNotify("Webhook", "Test payload queued", "Success", 2)
								end,
							})
						end
					end
					do
						a9.syncPlayerTargets()
						if aK then
							a8.trackConn("EspLibPlayerAdded", aK.PlayerAdded, function(bi)
								a9:AddTarget(bi)
							end)
							a8.trackConn("EspLibPlayerRemoving", aK.PlayerRemoving, function(bi)
								a9:RemoveTarget(bi)
							end)
						end
						local bi = a8.getCamera()
						if bi then
							a8.trackConn("EspLibViewport", bi:GetPropertyChangedSignal("ViewportSize"), function()
								if bi.ViewportSize then
									a9.ViewportSize = bi.ViewportSize
								end
							end)
						end
						a8.registerRenderHook("Module03_EspLib", function()
							a9:Update()
						end)
						a8.registerRenderHook("Module03_CourtESP", function()
							a_:StepRender()
						end)
						a8.registerRenderHook("Module03_Camera", function(dt)
							ba.step(dt)
						end)
						a8.registerRenderHook("Module03_World", function(dt)
							bc.step(dt)
						end)
						a8.registerRenderHook("Module03_CrosshairPerf", function(dt)
							bd.step(dt)
						end)
						a8.registerStepHook("Module03_SafetyAndServers", function()
							be.step()
							bf.step()
						end)
						local function bj()
							for bk, bl in _pr(a5.ModuleConnections) do
								_pc(function()
									bl:Disconnect()
								end)
								a5.ModuleConnections[bk] = nil
							end
							a9:Unload()
							a_.clearAll()
							ba.restoreAll()
							bc.restoreAll()
							bd.cleanup()
							be.cleanup()
						end
						a5.cleanupAll = bj
						a8.registerUnloadHook(bj)
					end
				end
			end)()
			if type(aA) == "function" then
				aA(az)
			end
		end
		do
			local aA = (function()
				return function(aB)
					local aC = aB.Library
					local aD = aB.Window
					local S = aB.S
					local aE = aB.safeCall
					local aF = aB.CLEAN_SLUG
					local aG = aB.RunService
						or (aB.Services and aB.Services.RunService)
						or _pc(function()
							return game:GetService("RunService")
						end) and game:GetService("RunService")
					local aH = {}
					if aG then
						_tin(
							aH,
							aG.Heartbeat:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, aI in _ip(S.StepHooks or {}) do
									if type(aI) == "function" then
										aE("StepHook_" .. _ts(i), aI, dt)
									elseif type(aI) == "table" and type(aI.fn) == "function" then
										aE(aI.name or ("StepHook_" .. _ts(i)), aI.fn, dt)
									end
								end
							end)
						)
						_tin(
							aH,
							aG.RenderStepped:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, aI in _ip(S.RenderHooks or {}) do
									if type(aI) == "function" then
										aE("RenderHook_" .. _ts(i), aI, dt)
									elseif type(aI) == "table" and type(aI.fn) == "function" then
										aE(aI.name or ("RenderHook_" .. _ts(i)), aI.fn, dt)
									end
								end
							end)
						)
					end
					aC:OnUnload(function()
						S.Unloaded = _T
						for _, c in _ip(aH) do
							if c and c.Disconnect then
								_pc(function()
									c:Disconnect()
								end)
							end
						end
						table.clear(aH)
						for _, fn in _ip(S.UnloadHooks or {}) do
							if type(fn) == "function" then
								_pc(fn)
							end
						end
					end)
					aC:CreateSettingsTab(aD)
					aC:TryAutoload("KatalystHub_" .. aF)
				end
			end)()
			if type(aA) == "function" then
				aA(az)
			end
		end
	end
end
