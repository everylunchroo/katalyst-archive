return function()
	return function(CTX)
		local e = game:GetService("Players")
		local j = game:GetService("RunService")
		local l = game:GetService("UserInputService")
		local o = game:GetService("Lighting")
		local q = game:GetService("ProximityPromptService")
		local u = game:GetService("TeleportService")
		local z = game:GetService("HttpService")
		local A = game:GetService("VirtualUser")
		local B = game:GetService("TextChatService")
		local C = game:GetService("ReplicatedStorage")
		local D = game:GetService("GuiService")
		local E = e.LocalPlayer
		local F = CTX.ZeroUI()
		local G = "KatalystHub_Universal_Fallback"
		local H = {
			WalkSpeedToggle = _F,
			WalkSpeed = 50,
			JumpPowerToggle = _F,
			JumpHeight = 100,
			InfiniteJump = _F,
			InfiniteJumpHeight = 50,
			BunnyHop = _F,
			IgnoreJumpLock = _F,
			FlyEnabled = _F,
			FlySpeed = 65,
			Noclip = _F,
			AntiRagdoll = _F,
			AntiKnockback = _F,
			AntiVoid = _F,
			TPOnDeath = _F,
			AutoRetreat = _F,
			RetreatHP = 25,
			RetreatPosition = nil,
			Invisible = _F,
			HideOthers = _F,
			NoAnims = _F,
			AnimSpeed = _F,
			AnimSpeedValue = 1.0,
			ClickTP = _F,
			XYZInput = "",
			TargetPlayer = "",
			SpectatePlayer = _F,
			OrbitPlayer = _F,
			OrbitDistance = 8,
			OrbitSpeed = 3,
			HeadSit = _F,
			FlingTarget = _F,
			JoinLeaveLog = _F,
			ChatSpammerMsg = "Katalyst on top",
			ChatSpammer = _F,
			PlayerESPEnabled = _F,
			PlayerESPColor = _cr(0, 255, 0),
			ShowLocalESP = _F,
			ESPTargetPlayer = "",
			ESPTargetOnly = _F,
			ESPNearestOnly = _F,
			ESPWhitelist = "",
			ESPShowName = _T,
			ESPShowDist = _T,
			ESPShowHP = _T,
			ESPShowWeapon = _T,
			ESPChams = _F,
			ESPDist = 5000,
			ChamsFillT = 0.5,
			ChamsColor = _cr(255, 255, 255),
			FreeCam = _F,
			FreeCamSpeed = 60,
			FreeCamSens = 0.5,
			FOVChanger = _F,
			CameraFOV = 70,
			InfiniteZoom = _F,
			Force3rdPerson = _F,
			Fullbright = _F,
			NoFog = _F,
			ForceTimeOfDay = _F,
			TimeOfDayHour = 12,
			CustomAmbient = _F,
			AmbientColor = _cr(160, 160, 160),
			KillShadows = _F,
			HideMap = _F,
			PerfFPSCap = 0,
			AntiAFK = _F,
			InstantPrompts = _F,
			HideAllNames = _F,
			KickOnStaff = _F,
			KickNearby = _F,
			KickNearbyDist = 35,
			HopTo = "Random",
			ServerPick = "",
			HopTimerMinutes = 30,
			HopTimer = _F,
			AutoRejoin = _F,
			PlaceIdInput = "",
			OrigWalkSpeed = nil,
			OrigJumpPower = nil,
			OrigJumpHeight = nil,
			OrigUseJumpPower = nil,
			OrigFOV = nil,
			OrigMaxZoom = nil,
			OrigCameraMode = nil,
			OrigFallenHeight = nil,
			OrigLighting = nil,
			OrigAmbient = nil,
			OrigClockTime = nil,
			LastSafeCFrame = nil,
			DeathCFrame = nil,
			FreeCamCFrame = nil,
		}
		local I = {}
		local J = {}
		local K = {}
		local L = {}
		local M = {}
		local N = {}
		local O = {}
		local P = {}
		local function Q(R, fn, ...)
			local ok, T = _pc(fn, ...)
			if not ok and not J[R] then
				J[R] = _T
				warn("[KatalystHub:" .. G .. "] " .. _ts(R) .. ": " .. _ts(T))
			end
			return ok, T
		end
		local function R(T)
			local U = I[T]
			if U then
				if _tf(U) == "RBXScriptConnection" or (type(U) == "table" and type(U.Disconnect) == "function") then
					_pc(function()
						U:Disconnect()
					end)
				end
				I[T] = nil
			end
		end
		local function T()
			return E and E.Character or nil
		end
		local function U()
			local V = T()
			return V and V:FindFirstChild("HumanoidRootPart") or nil
		end
		local function V()
			local W = T()
			return W and W:FindFirstChildOfClass("Humanoid") or nil
		end
		local function W(X, Y, fn)
			R(X)
			H[X] = _T
			_tks(function()
				while H[X] and not F.Unloaded do
					Q("Loop:" .. X, fn)
					_tkw(Y)
				end
			end)
		end
		local function X(Y)
			local Z = {}
			for _, aa in _ip(e:GetPlayers()) do
				if Y or aa ~= E then
					_tin(Z, aa.Name)
				end
			end
			table.sort(Z)
			return Z
		end
		local function Y(Z)
			if type(Z) ~= "string" or #Z == 0 then
				return nil
			end
			local aa = _slw(Z)
			for _, ab in _ip(e:GetPlayers()) do
				if _slw(ab.Name) == aa or _slw(ab.DisplayName) == aa then
					return ab
				end
			end
			return nil
		end
		local function Z()
			for aa, ab in _pr(M) do
				if _tf(aa) == "Instance" and aa.Parent and aa:IsA("BasePart") then
					_pc(function()
						aa.CanCollide = ab
					end)
				end
			end
			table.clear(M)
		end
		local function aa()
			for ab, ac in _pr(N) do
				if _tf(ab) == "Instance" and ab.Parent and ab:IsA("ProximityPrompt") then
					_pc(function()
						ab.HoldDuration = ac
					end)
				end
			end
			table.clear(N)
		end
		local function ab()
			for ac, ad in _pr(O) do
				if _tf(ac) == "Instance" and ac.Parent and ac:IsA("BasePart") then
					_pc(function()
						ac.LocalTransparencyModifier = ad
					end)
				end
			end
			table.clear(O)
		end
		local function ac(ad, ae, af)
			if not ad then
				return
			end
			for _, ag in _ip(ad:GetDescendants()) do
				if ag:IsA("BasePart") or ag:IsA("Decal") then
					if ae then
						if ag:GetAttribute(af) == nil then
							ag:SetAttribute(af, ag.LocalTransparencyModifier)
						end
						ag.LocalTransparencyModifier = 1
					else
						local ah = ag:GetAttribute(af)
						if ah ~= nil then
							ag.LocalTransparencyModifier = ah
							ag:SetAttribute(af, nil)
						end
					end
				end
			end
		end
		local function ad()
			for ae, af in _pr(P) do
				if _tf(ae) == "Instance" and ae.Parent then
					if ae:IsA("Humanoid") then
						_pc(function()
							ae.DisplayDistanceType = af
						end)
					elseif ae:IsA("BillboardGui") then
						_pc(function()
							ae.Enabled = af
						end)
					end
				end
			end
			table.clear(P)
		end
		local function ae()
			if H.OrigLighting then
				o.Brightness = H.OrigLighting.Brightness
				o.FogEnd = H.OrigLighting.FogEnd
				o.FogStart = H.OrigLighting.FogStart
				o.GlobalShadows = H.OrigLighting.GlobalShadows
				H.OrigLighting = nil
			end
			if H.OrigAmbient then
				o.Ambient = H.OrigAmbient.Ambient
				o.OutdoorAmbient = H.OrigAmbient.OutdoorAmbient
				H.OrigAmbient = nil
			end
			if H.OrigClockTime ~= nil then
				o.ClockTime = H.OrigClockTime
				H.OrigClockTime = nil
			end
		end
		local function af(ag)
			local ah = K[ag]
			if type(ah) == "table" then
				for _, ai in _pr(ah) do
					if _tf(ai) == "Instance" then
						_pc(function()
							ai:Destroy()
						end)
					end
				end
			end
			K[ag] = {}
		end
		local function ag()
			local ah = {}
			for ai in string.gmatch(H.ESPWhitelist or "", "[^,]+") do
				local aj = _slw((ai:gsub("^%s+", ""):gsub("%s+$", "")))
				if #aj > 0 then
					ah[aj] = _T
				end
			end
			return ah
		end
		local function ah(ai, aj, ak)
			local al = ai and ai.Character
			local am = al and al:FindFirstChild("HumanoidRootPart")
			local an = al and al:FindFirstChildOfClass("Humanoid")
			if not al or not am then
				return
			end
			K.Players = K.Players or {}
			if H.ESPChams then
				local ao = "_KH_Uni_HL"
				local hl = al:FindFirstChild(ao)
				if not hl then
					hl = _iw("Highlight")
					hl.Name = ao
					hl.Adornee = al
					hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
					hl.Parent = al
					_tin(K.Players, hl)
				end
				hl.FillColor = H.ChamsColor
				hl.OutlineColor = aj
				hl.FillTransparency = H.ChamsFillT
				hl.OutlineTransparency = 0
			else
				local ao = al:FindFirstChild("_KH_Uni_HL")
				if ao then
					ao:Destroy()
				end
			end
			local ao = "_KH_Uni_BB"
			local bb = am:FindFirstChild(ao)
			if not bb then
				bb = _iw("BillboardGui")
				bb.Name = ao
				bb.Adornee = am
				bb.AlwaysOnTop = _T
				bb.Size = _uo(180, 44)
				bb.StudsOffset = _vn(0, 3.2, 0)
				local aq = _iw("TextLabel")
				aq.Name = "Info"
				aq.BackgroundTransparency = 1
				aq.Size = _us(1, 1)
				aq.Font = Enum.Font.RobotoMono
				aq.TextSize = 13
				aq.TextStrokeTransparency = 0.25
				aq.Parent = bb
				bb.Parent = am
				_tin(K.Players, bb)
			end
			local aq = {}
			if H.ESPShowName then
				_tin(aq, ai.DisplayName)
			end
			if H.ESPShowHP and an then
				_tin(aq, _sf("[%d/%d]", _mf(an.Health), _mf(_mx(1, an.MaxHealth))))
			end
			if H.ESPShowDist and ak then
				_tin(aq, ak)
			end
			if H.ESPShowWeapon then
				local ar = al:FindFirstChildOfClass("Tool")
				if ar then
					_tin(aq, "(" .. ar.Name .. ")")
				end
			end
			local ar = bb:FindFirstChild("Info")
			if ar and ar:IsA("TextLabel") then
				ar.TextColor3 = aj
				ar.Text = _tcc(aq, " ")
			end
		end
		local function ai()
			if not H.PlayerESPEnabled then
				return
			end
			local aj = U()
			local ak = ag()
			local al = next(ak) ~= nil
			local am = nil
			local an = math.huge
			if H.ESPNearestOnly and aj then
				for _, ao in _ip(e:GetPlayers()) do
					if ao ~= E and ao.Character then
						local r = ao.Character:FindFirstChild("HumanoidRootPart")
						if r then
							local d = (r.Position - aj.Position).Magnitude
							if d < an then
								an = d
								am = ao
							end
						end
					end
				end
			end
			for _, ao in _ip(e:GetPlayers()) do
				local aq = ao.Character
				local ar = aq and aq:FindFirstChild("HumanoidRootPart")
				if aq and ar then
					local at = _T
					if ao == E and not H.ShowLocalESP then
						at = _F
					elseif H.ESPTargetOnly and #H.ESPTargetPlayer > 0 and ao.Name ~= H.ESPTargetPlayer then
						at = _F
					elseif H.ESPNearestOnly and ao ~= am then
						at = _F
					end
					local au = aj and (ar.Position - aj.Position).Magnitude or 0
					if au > H.ESPDist then
						at = _F
					end
					if at then
						local av = H.PlayerESPColor
						if al and (ak[_slw(ao.Name)] or ak[_slw(ao.DisplayName)]) then
							av = _cr(255, 220, 60)
						end
						ah(ao, av, _sf("%.0fm", au))
					else
						local bb = ar:FindFirstChild("_KH_Uni_BB")
						if bb then
							bb:Destroy()
						end
						local hl = aq:FindFirstChild("_KH_Uni_HL")
						if hl then
							hl:Destroy()
						end
					end
				end
			end
		end
		local function aj()
			H.FlyEnabled = _F
			R("FlyLoop")
			local ak = U()
			if ak then
				local bv = ak:FindFirstChild("_KH_FlyBV")
				if bv then
					bv:Destroy()
				end
				local bg = ak:FindFirstChild("_KH_FlyBG")
				if bg then
					bg:Destroy()
				end
			end
			local al = V()
			if al then
				al.PlatformStand = _F
			end
		end
		local function ak()
			H.FreeCam = _F
			R("FreeCamLoop")
			H.FreeCamCFrame = nil
			local al = workspace.CurrentCamera
			local am = V()
			if al then
				al.CameraType = Enum.CameraType.Custom
				if am then
					al.CameraSubject = am
				end
			end
			local an = U()
			if an then
				an.Anchored = _F
			end
		end
		local function al(am)
			local an = (am == "Smallest") and "Asc" or "Desc"
			local ao = _sf(
				"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
				game.PlaceId,
				an
			)
			local ok, aq = _pc(game.HttpGet, game, ao)
			if not ok or type(aq) ~= "string" then
				F:Notify({ Title = "Server Hop", Description = "HTTP request failed", Time = 4 })
				return
			end
			local ar, at = _pc(z.JSONDecode, z, aq)
			local au = ar and type(at) == "table" and at.data or {}
			local av = {}
			for _, aw in _ip(au) do
				if
					type(aw) == "table"
					and aw.id
					and aw.id ~= game.JobId
					and (aw.playing or 0) < (aw.maxPlayers or 100)
				then
					_tin(av, aw)
				end
			end
			if #av == 0 then
				F:Notify({ Title = "Server Hop", Description = "No other open servers found", Time = 4 })
				return
			end
			local aw = av[1]
			if am == "Random" then
				aw = av[math.random(1, #av)]
			elseif am == "Lowest Ping" then
				table.sort(av, function(a, b)
					return (a.ping or 9999) < (b.ping or 9999)
				end)
				aw = av[1]
			elseif am == "Smallest" then
				table.sort(av, function(a, b)
					return (a.playing or 0) < (b.playing or 0)
				end)
				aw = av[1]
			elseif am == "Fullest" then
				table.sort(av, function(a, b)
					return (a.playing or 0) > (b.playing or 0)
				end)
				aw = av[1]
			end
			F:Notify({
				Title = "Server Hop",
				Description = _sf("Hopping to a server with %d players", aw.playing or 0),
				Time = 3,
			})
			u:TeleportToPlaceInstance(game.PlaceId, aw.id, E)
		end
		local function am()
			table.clear(L)
			local an = {}
			local ao = _sf("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Desc&limit=100", game.PlaceId)
			local ok, aq = _pc(game.HttpGet, game, ao)
			if ok and type(aq) == "string" then
				local ar, at = _pc(z.JSONDecode, z, aq)
				if ar and type(at) == "table" and type(at.data) == "table" then
					for au, av in _ip(at.data) do
						if type(av) == "table" and av.id then
							local aw = av.ping and (_ts(av.ping) .. " ms") or ""
							local ax = _sf("#%d  %d/%d players  %s", au, av.playing or 0, av.maxPlayers or 0, aw)
							_tin(an, ax)
							L[ax] = av.id
						end
					end
				end
			end
			if #an == 0 then
				_tin(an, "No other servers")
			end
			return an
		end
		local function an()
			for k, v in _pr(H) do
				if type(v) == "boolean" then
					H[k] = _F
				end
			end
			for ao in _pr(I) do
				R(ao)
			end
			aj()
			ak()
			Z()
			aa()
			ab()
			ad()
			ae()
			af("Players")
			local ao = V()
			if ao then
				if H.OrigWalkSpeed then
					ao.WalkSpeed = H.OrigWalkSpeed
				else
					ao.WalkSpeed = 16
				end
				if H.OrigJumpPower then
					ao.JumpPower = H.OrigJumpPower
				end
				if H.OrigJumpHeight then
					ao.JumpHeight = H.OrigJumpHeight
				end
				ao.PlatformStand = _F
				ao:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, _T)
				ao:SetStateEnabled(Enum.HumanoidStateType.FallingDown, _T)
			end
			local aq = workspace.CurrentCamera
			if aq then
				if H.OrigFOV then
					aq.FieldOfView = H.OrigFOV
				end
				aq.CameraType = Enum.CameraType.Custom
				if ao then
					aq.CameraSubject = ao
				end
			end
			if E then
				if H.OrigMaxZoom then
					E.CameraMaxZoomDistance = H.OrigMaxZoom
				end
				if H.OrigCameraMode then
					E.CameraMode = H.OrigCameraMode
				end
			end
			for _, ar in _ip(e:GetPlayers()) do
				if ar.Character then
					ac(ar.Character, _F, "_KH_OrigLocalTrans")
					ac(ar.Character, _F, "_KH_OrigOtherTrans")
				end
			end
		end
		local ao = {}
		local aq = F:CreateWindow({
			Title = "KATALYST",
			SubTitle = "UNIVERSAL FALLBACK",
			ConfigFolder = "KatalystHub_Universal",
			Width = 720,
			Height = 480,
			Keybind = Enum.KeyCode.RightControl,
		})
		aq:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"Clean Luau rewrite over shared KatalystUI module",
				"Movement suite: WalkSpeed, JumpHeight, Infinite Jump, BHop, Fly, Noclip",
				"Protections: Anti Ragdoll, Anti Knockback, Anti Void, TP Back on Death, Retreat",
				"Player actions, Player ESP, Camera/Lighting, and Server Browser/Hopper",
			},
		})
		local ar = aq:AddCategory("Player")
		local at = ar:AddTab("Movement", "wind")
		ao.MovementTab = at
		local au = ar:AddTab("Character & Safety", "shield")
		ao.SafetyTab = au
		local av = aq:AddCategory("Players & Visuals")
		local aw = av:AddTab("Player Actions", "users")
		ao.TargetTab = aw
		local ax = av:AddTab("ESP", "eye")
		ao.EspTab = ax
		local ay = av:AddTab("World & Camera", "sun")
		ao.WorldTab = ay
		local az = aq:AddCategory("Misc")
		local aA = az:AddTab("Utility & Server", "server")
		ao.ServerTab = aA
		do
			local aB = at:AddGroupbox("Movement", "gauge")
			local aC = aB:AddToggle("WalkSpeedToggle", {
				Text = "Speedhack",
				Description = "Overrides your character WalkSpeed",
				Default = _F,
				Callback = function(aD)
					H.WalkSpeedToggle = aD
					R("WalkSpeedLoop")
					local aE = V()
					if aD then
						if aE and H.OrigWalkSpeed == nil then
							H.OrigWalkSpeed = aE.WalkSpeed
						end
						I.WalkSpeedLoop = j.Heartbeat:Connect(function()
							local h = V()
							if h then
								h.WalkSpeed = H.WalkSpeed
							end
						end)
					else
						if aE then
							aE.WalkSpeed = H.OrigWalkSpeed or 16
						end
					end
				end,
			})
			F:BindKeybind(aC, { Default = Enum.KeyCode.Z, Mode = "Toggle" })
			aB:AddSlider("WalkSpeedValue", {
				Text = "WalkSpeed",
				Description = "WalkSpeed (e.g. 50)",
				Default = 50,
				Min = 16,
				Max = 250,
				Decimals = 0,
				Callback = function(aD)
					H.WalkSpeed = _tn(aD) or 50
				end,
			})
			aB:AddToggle("JumpPowerToggle", {
				Text = "Custom Jump",
				Description = "Overrides JumpPower / JumpHeight",
				Default = _F,
				Callback = function(aD)
					H.JumpPowerToggle = aD
					R("JumpLoop")
					local aE = V()
					if aD then
						if aE then
							if H.OrigJumpPower == nil then
								H.OrigJumpPower = aE.JumpPower
							end
							if H.OrigJumpHeight == nil then
								H.OrigJumpHeight = aE.JumpHeight
							end
						end
						I.JumpLoop = j.Heartbeat:Connect(function()
							local h = V()
							if h then
								if h.UseJumpPower then
									h.JumpPower = H.JumpHeight
								else
									h.JumpHeight = H.JumpHeight * 0.25
								end
							end
						end)
					else
						if aE then
							if H.OrigJumpPower then
								aE.JumpPower = H.OrigJumpPower
							end
							if H.OrigJumpHeight then
								aE.JumpHeight = H.OrigJumpHeight
							end
						end
					end
				end,
			})
			aB:AddSlider("JumpHeight", {
				Text = "Jump Power",
				Default = 100,
				Min = 30,
				Max = 300,
				Decimals = 0,
				Callback = function(aD)
					H.JumpHeight = _tn(aD) or 100
				end,
			})
			aB:AddToggle("InfiniteJump", {
				Text = "Infinite Jump",
				Description = "Keep jumping in mid-air as many times as you want",
				Default = _F,
				Callback = function(aD)
					H.InfiniteJump = aD
					R("InfiniteJump")
					if aD then
						I.InfiniteJump = l.JumpRequest:Connect(function()
							local aE = U()
							local aF = V()
							if aE and aF then
								local aG = aE.AssemblyLinearVelocity
								aE.AssemblyLinearVelocity = _vn(aG.X, H.InfiniteJumpHeight, aG.Z)
							end
						end)
					end
				end,
			})
			aB:AddSlider("InfiniteJumpHeight", {
				Text = "Infinite Jump Height",
				Default = 50,
				Min = 20,
				Max = 150,
				Decimals = 0,
				Callback = function(aD)
					H.InfiniteJumpHeight = _tn(aD) or 50
				end,
			})
			aB:AddToggle("BunnyHop", {
				Text = "Bunny Hop",
				Description = "Automatically jump again the instant you touch the ground",
				Default = _F,
				Callback = function(aD)
					H.BunnyHop = aD
					R("BunnyHop")
					if aD then
						I.BunnyHop = j.Heartbeat:Connect(function()
							local aE = V()
							if aE and aE.FloorMaterial ~= Enum.Material.Air and aE.MoveDirection.Magnitude > 0.1 then
								aE:ChangeState(Enum.HumanoidStateType.Jumping)
							end
						end)
					end
				end,
			})
			aB:AddToggle("IgnoreJumpLock", {
				Text = "Ignore Jump Lock",
				Description = "Keeps Jumping state enabled if the game blocks it",
				Default = _F,
				Callback = function(aD)
					H.IgnoreJumpLock = aD
					R("IgnoreJumpLock")
					if aD then
						I.IgnoreJumpLock = j.Heartbeat:Connect(function()
							local aE = V()
							if aE then
								aE:SetStateEnabled(Enum.HumanoidStateType.Jumping, _T)
							end
						end)
					end
				end,
			})
			local aD = aB:AddToggle("FlyEnabled", {
				Text = "Fly",
				Description = "Fly around the map in any direction",
				Default = _F,
				Callback = function(aE)
					if not aE then
						aj()
						return
					end
					H.FlyEnabled = _T
					R("FlyLoop")
					I.FlyLoop = j.RenderStepped:Connect(function()
						local aF = U()
						local aG = V()
						local aH = workspace.CurrentCamera
						if not aF or not aG or not aH then
							return
						end
						aG.PlatformStand = _T
						local bv = aF:FindFirstChild("_KH_FlyBV")
						if not bv then
							bv = _iw("BodyVelocity")
							bv.Name = "_KH_FlyBV"
							bv.MaxForce = _vn(9e9, 9e9, 9e9)
							bv.Parent = aF
						end
						local bg = aF:FindFirstChild("_KH_FlyBG")
						if not bg then
							bg = _iw("BodyGyro")
							bg.Name = "_KH_FlyBG"
							bg.MaxTorque = _vn(9e9, 9e9, 9e9)
							bg.P = 9e4
							bg.Parent = aF
						end
						local aI = _V3.zero
						if l:IsKeyDown(Enum.KeyCode.W) then
							aI = aI + aH.CFrame.LookVector
						end
						if l:IsKeyDown(Enum.KeyCode.S) then
							aI = aI - aH.CFrame.LookVector
						end
						if l:IsKeyDown(Enum.KeyCode.A) then
							aI = aI - aH.CFrame.RightVector
						end
						if l:IsKeyDown(Enum.KeyCode.D) then
							aI = aI + aH.CFrame.RightVector
						end
						if l:IsKeyDown(Enum.KeyCode.Space) then
							aI = aI + _vn(0, 1, 0)
						end
						if l:IsKeyDown(Enum.KeyCode.LeftShift) then
							aI = aI - _vn(0, 1, 0)
						end
						bv.Velocity = aI.Magnitude > 0 and (aI.Unit * H.FlySpeed) or _V3.zero
						bg.CFrame = aH.CFrame
					end)
				end,
			})
			F:BindKeybind(aD, { Default = Enum.KeyCode.F, Mode = "Toggle" })
			aB:AddSlider("FlySpeed", {
				Text = "Fly Speed",
				Description = "How fast you fly",
				Default = 65,
				Min = 10,
				Max = 300,
				Decimals = 0,
				Callback = function(aE)
					H.FlySpeed = _tn(aE) or 65
				end,
			})
			aB:AddToggle("Noclip", {
				Text = "Noclip",
				Description = "Phase through any wall or object",
				Default = _F,
				Callback = function(aE)
					H.Noclip = aE
					R("NoclipLoop")
					if aE then
						I.NoclipLoop = j.Stepped:Connect(function()
							local aF = T()
							if not aF then
								return
							end
							for _, aG in _ip(aF:GetDescendants()) do
								if aG:IsA("BasePart") then
									if M[aG] == nil then
										M[aG] = aG.CanCollide
									end
									aG.CanCollide = _F
								end
							end
						end)
					else
						Z()
					end
				end,
			})
		end
		do
			local aB = au:AddGroupbox("Protections", "shield")
			aB:AddToggle("AntiRagdoll", {
				Text = "Anti Ragdoll",
				Description = "Keeps you on your feet, out of seats too",
				Default = _F,
				Callback = function(aC)
					H.AntiRagdoll = aC
					R("AntiRagdoll")
					local aD = V()
					if aC then
						I.AntiRagdoll = j.Heartbeat:Connect(function()
							local h = V()
							if h then
								h:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, _F)
								h:SetStateEnabled(Enum.HumanoidStateType.FallingDown, _F)
								if h.Sit then
									h.Sit = _F
								end
							end
						end)
					else
						if aD then
							aD:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, _T)
							aD:SetStateEnabled(Enum.HumanoidStateType.FallingDown, _T)
						end
					end
				end,
			})
			aB:AddToggle("AntiKnockback", {
				Text = "Anti Knockback",
				Description = "Hits can't push you around",
				Default = _F,
				Callback = function(aC)
					H.AntiKnockback = aC
					R("AntiKnockback")
					local aD =
						{ BodyVelocity = _T, BodyForce = _T, BodyThrust = _T, LinearVelocity = _T, VectorForce = _T }
					if aC then
						I.AntiKnockback = j.Heartbeat:Connect(function()
							if H.FlyEnabled then
								return
							end
							local aE = T()
							if not aE then
								return
							end
							for _, aF in _ip(aE:GetDescendants()) do
								if aD[aF.ClassName] and aF.Name ~= "_KH_FlyBV" then
									_pc(function()
										aF:Destroy()
									end)
								end
							end
						end)
					end
				end,
			})
			aB:AddToggle("AntiVoid", {
				Text = "Anti Void",
				Description = "Walk over kill parts and avoid falling into the void",
				Default = _F,
				Callback = function(aC)
					H.AntiVoid = aC
					R("AntiVoid")
					if aC then
						if H.OrigFallenHeight == nil then
							H.OrigFallenHeight = workspace.FallenPartsDestroyHeight
						end
						_pc(function()
							workspace.FallenPartsDestroyHeight = -50000
						end)
						I.AntiVoid = j.Heartbeat:Connect(function()
							local aD = U()
							local aE = V()
							if not aD or not aE then
								return
							end
							if aE.FloorMaterial ~= Enum.Material.Air and aD.Position.Y > -50 then
								H.LastSafeCFrame = aD.CFrame
							elseif aD.Position.Y < -200 and H.LastSafeCFrame then
								aD.AssemblyLinearVelocity = _V3.zero
								aD.CFrame = H.LastSafeCFrame + _vn(0, 4, 0)
							end
						end)
					else
						if H.OrigFallenHeight ~= nil then
							_pc(function()
								workspace.FallenPartsDestroyHeight = H.OrigFallenHeight
							end)
						end
					end
				end,
			})
			aB:AddToggle("TPOnDeath", {
				Text = "TP Back on Death",
				Description = "Returns you to your death spot after respawning",
				Default = _F,
				Callback = function(aC)
					H.TPOnDeath = aC
					R("TPOnDeathChar")
					R("TPOnDeathDied")
					if aC and E then
						local function aD(aE)
							R("TPOnDeathDied")
							local aF = aE and aE:WaitForChild("Humanoid", 5)
							if aF and aF.Died then
								I.TPOnDeathDied = aF.Died:Connect(function()
									local r = aE:FindFirstChild("HumanoidRootPart")
									if r then
										H.DeathCFrame = r.CFrame
									end
								end)
							end
							if H.DeathCFrame then
								local r = aE and aE:WaitForChild("HumanoidRootPart", 5)
								if r then
									_tkw(0.25)
									r.CFrame = H.DeathCFrame
									H.DeathCFrame = nil
								end
							end
						end
						if E.Character then
							_tks(aD, E.Character)
						end
						I.TPOnDeathChar = E.CharacterAdded:Connect(aD)
					else
						H.DeathCFrame = nil
					end
				end,
			})
			aB:AddSlider("RetreatHP", {
				Text = "Retreat At HP %",
				Default = 25,
				Min = 5,
				Max = 90,
				Decimals = 0,
				Suffix = "%",
				Callback = function(aC)
					H.RetreatHP = _tn(aC) or 25
				end,
			})
			aB:AddToggle("AutoRetreat", {
				Text = "Auto Retreat",
				Description = "Teleport to your retreat point when health gets low",
				Default = _F,
				Callback = function(aC)
					H.AutoRetreat = aC
					R("AutoRetreat")
					if aC then
						I.AutoRetreat = j.Heartbeat:Connect(function()
							if not H.RetreatPosition then
								return
							end
							local aD = V()
							local aE = U()
							if aD and aE and aD.MaxHealth > 0 and aD.Health > 0 then
								local aF = (aD.Health / aD.MaxHealth) * 100
								if aF <= H.RetreatHP then
									aE.CFrame = H.RetreatPosition
								end
							end
						end)
					end
				end,
			})
			aB:AddButton({
				Text = "Set Retreat Position",
				Description = "Saves your current position as the retreat spot",
				Callback = function()
					local aC = U()
					if aC then
						H.RetreatPosition = aC.CFrame
						F:Notify({
							Title = "Retreat",
							Description = _sf(
								"Retreat set: %.0f, %.0f, %.0f",
								aC.Position.X,
								aC.Position.Y,
								aC.Position.Z
							),
							Time = 3,
						})
					else
						F:Notify({ Title = "Retreat", Description = "No character found", Time = 3 })
					end
				end,
			})
			aB:AddButton({
				Text = "Clear Retreat Position",
				Callback = function()
					H.RetreatPosition = nil
					F:Notify({ Title = "Retreat", Description = "Retreat position cleared", Time = 3 })
				end,
			})
		end
		do
			local aB = au:AddGroupbox("Character Actions", "user")
			aB:AddToggle("Invisible", {
				Text = "Hide Character",
				Description = "Make yourself invisible on your screen",
				Default = _F,
				Callback = function(aC)
					H.Invisible = aC
					R("InvisibleLoop")
					local aD = T()
					ac(aD, aC, "_KH_OrigLocalTrans")
					if aC and E then
						I.InvisibleLoop = E.CharacterAdded:Connect(function(aE)
							_tkw(0.2)
							if H.Invisible then
								ac(aE, _T, "_KH_OrigLocalTrans")
							end
						end)
					end
				end,
			})
			aB:AddToggle("HideOthers", {
				Text = "Hide Other Players",
				Description = "Make every other player invisible on your screen",
				Default = _F,
				Callback = function(aC)
					H.HideOthers = aC
					R("HideOthers")
					for _, aD in _ip(e:GetPlayers()) do
						if aD ~= E and aD.Character then
							ac(aD.Character, aC, "_KH_OrigOtherTrans")
						end
					end
					if aC then
						I.HideOthers = j.Heartbeat:Connect(function()
							for _, aD in _ip(e:GetPlayers()) do
								if aD ~= E and aD.Character then
									ac(aD.Character, _T, "_KH_OrigOtherTrans")
								end
							end
						end)
					end
				end,
			})
			aB:AddToggle("NoAnims", {
				Text = "No Anims",
				Description = "Stop all character animations",
				Default = _F,
				Callback = function(aC)
					H.NoAnims = aC
					R("NoAnims")
					if aC then
						I.NoAnims = j.Heartbeat:Connect(function()
							local aD = V()
							local aE = aD and aD:FindFirstChildOfClass("Animator")
							if aE then
								for _, aF in _ip(aE:GetPlayingAnimationTracks()) do
									aF:Stop(0)
								end
							end
						end)
					end
				end,
			})
			aB:AddToggle("AnimSpeed", {
				Text = "Anim Speed",
				Description = "Make your animations play faster or slower",
				Default = _F,
				Callback = function(aC)
					H.AnimSpeed = aC
					R("AnimSpeed")
					if aC then
						I.AnimSpeed = j.Heartbeat:Connect(function()
							local aD = V()
							local aE = aD and aD:FindFirstChildOfClass("Animator")
							if aE then
								for _, aF in _ip(aE:GetPlayingAnimationTracks()) do
									aF:AdjustSpeed(H.AnimSpeedValue)
								end
							end
						end)
					else
						local aD = V()
						local aE = aD and aD:FindFirstChildOfClass("Animator")
						if aE then
							for _, aF in _ip(aE:GetPlayingAnimationTracks()) do
								aF:AdjustSpeed(1)
							end
						end
					end
				end,
			})
			aB:AddSlider("AnimSpeedSlider", {
				Text = "Animation Speed",
				Default = 1.0,
				Min = 0.1,
				Max = 5.0,
				Decimals = 2,
				Suffix = "x",
				Callback = function(aC)
					H.AnimSpeedValue = _tn(aC) or 1.0
				end,
			})
			aB:AddToggle("ClickTP", {
				Text = "Click TP",
				Description = "Hold Left Control + Click to teleport to your mouse",
				Default = _F,
				Callback = function(aC)
					H.ClickTP = aC
					R("ClickTP")
					if aC then
						I.ClickTP = l.InputBegan:Connect(function(aD, aE)
							if aE then
								return
							end
							if
								aD.UserInputType == Enum.UserInputType.MouseButton1
								and l:IsKeyDown(Enum.KeyCode.LeftControl)
							then
								local aF = U()
								local aG = E and E:GetMouse()
								if aF and aG and aG.Hit then
									aF.CFrame = _cf(aG.Hit.Position + _vn(0, 3, 0))
								end
							end
						end)
					end
				end,
			})
			aB:AddInput("XYZInput", {
				Text = "Coordinates",
				Placeholder = "Where to go (x, y, z)",
				Default = "",
				Callback = function(aC)
					H.XYZInput = _ts(aC or "")
				end,
			})
			aB:AddButton({
				Text = "Teleport To XYZ",
				Callback = function()
					local aC = {}
					for n in string.gmatch(H.XYZInput or "", "[%-%.%d]+") do
						local aD = _tn(n)
						if aD then
							_tin(aC, aD)
						end
					end
					local aD = U()
					if aD and #aC >= 3 then
						aD.CFrame = _cf(aC[1], aC[2], aC[3])
					else
						F:Notify({ Title = "Teleport", Description = "Enter valid x, y, z coordinates", Time = 3 })
					end
				end,
			})
		end
		do
			local aB = aw:AddGroupbox("Target Player", "crosshair")
			aB:AddDropdown("TargetPlayer", {
				Text = "Select Player",
				Values = X(_F),
				Default = "",
				Callback = function(aC)
					H.TargetPlayer = _ts(aC or "")
				end,
			})
			aB:AddButton({
				Text = "Refresh Players",
				Description = "Refreshes the player list",
				Callback = function()
					local aC = X(_F)
					if F.Options.TargetPlayer and F.Options.TargetPlayer.SetValues then
						F.Options.TargetPlayer:SetValues(aC)
					end
				end,
			})
			aB:AddButton({
				Text = "Teleport To Player",
				Callback = function()
					local aC = Y(H.TargetPlayer)
					local aD = aC and aC.Character and aC.Character:FindFirstChild("HumanoidRootPart")
					local aE = U()
					if aD and aE then
						aE.CFrame = aD.CFrame * _cf(0, 0, 3)
					else
						F:Notify({ Title = "Teleport", Description = "Pick a valid player first", Time = 3 })
					end
				end,
			})
			aB:AddToggle("SpectatePlayer", {
				Text = "Spectate Player",
				Description = "Spectate / Stop viewing the selected player",
				Default = _F,
				Callback = function(aC)
					H.SpectatePlayer = aC
					R("SpectateLoop")
					local aD = workspace.CurrentCamera
					if aC then
						I.SpectateLoop = j.RenderStepped:Connect(function()
							local aE = Y(H.TargetPlayer)
							local aF = aE and aE.Character and aE.Character:FindFirstChildOfClass("Humanoid")
							if aD and aF then
								aD.CameraSubject = aF
								aD.CameraType = Enum.CameraType.Custom
							end
						end)
					else
						local aE = V()
						if aD and aE then
							aD.CameraSubject = aE
							aD.CameraType = Enum.CameraType.Custom
						end
					end
				end,
			})
			aB:AddToggle("OrbitPlayer", {
				Text = "Orbit Player",
				Description = "Circles around the selected player",
				Default = _F,
				Callback = function(aC)
					H.OrbitPlayer = aC
					R("OrbitLoop")
					if aC then
						local aD = 0
						I.OrbitLoop = j.Heartbeat:Connect(function(dt)
							local aE = Y(H.TargetPlayer)
							local aF = aE and aE.Character and aE.Character:FindFirstChild("HumanoidRootPart")
							local aG = U()
							if aF and aG then
								aD = aD + dt * H.OrbitSpeed
								local aH = _vn(math.cos(aD) * H.OrbitDistance, 1.5, math.sin(aD) * H.OrbitDistance)
								aG.CFrame = _CF.lookAt(aF.Position + aH, aF.Position)
							end
						end)
					end
				end,
			})
			aB:AddSlider("OrbitDistance", {
				Text = "Orbit Distance",
				Default = 8,
				Min = 2,
				Max = 35,
				Decimals = 0,
				Callback = function(aC)
					H.OrbitDistance = _tn(aC) or 8
				end,
			})
			aB:AddSlider("OrbitSpeed", {
				Text = "Orbit Speed",
				Default = 3,
				Min = 0.5,
				Max = 15,
				Decimals = 1,
				Callback = function(aC)
					H.OrbitSpeed = _tn(aC) or 3
				end,
			})
			aB:AddToggle("HeadSit", {
				Text = "Head Sit",
				Description = "Sits on top of the selected player's head",
				Default = _F,
				Callback = function(aC)
					H.HeadSit = aC
					R("HeadSitLoop")
					local aD = V()
					if aC then
						I.HeadSitLoop = j.Heartbeat:Connect(function()
							local aE = Y(H.TargetPlayer)
							local aF = aE and aE.Character and aE.Character:FindFirstChild("Head")
							local aG = U()
							local aH = V()
							if aF and aG and aH then
								aH.Sit = _T
								aG.AssemblyLinearVelocity = _V3.zero
								aG.CFrame = aF.CFrame * _cf(0, 1.8, 0)
							end
						end)
					else
						if aD then
							aD.Sit = _F
						end
					end
				end,
			})
			aB:AddToggle("FlingTarget", {
				Text = "Fling Target",
				Description = "Teleport to a player and launch them into the sky",
				Default = _F,
				Callback = function(aC)
					H.FlingTarget = aC
					R("FlingLoop")
					local aD = U()
					if aC then
						local aE = aD and aD.CFrame
						I.FlingLoop = j.Heartbeat:Connect(function()
							local aF = Y(H.TargetPlayer)
							local aG = aF and aF.Character and aF.Character:FindFirstChild("HumanoidRootPart")
							local aH = U()
							if aG and aH then
								aH.CFrame = aG.CFrame
								aH.AssemblyAngularVelocity = _vn(9000, 9000, 9000)
							end
						end)
						H.LastSafeCFrame = aE or H.LastSafeCFrame
					else
						if aD then
							aD.AssemblyAngularVelocity = _V3.zero
							aD.AssemblyLinearVelocity = _V3.zero
							if H.LastSafeCFrame then
								aD.CFrame = H.LastSafeCFrame
							end
						end
					end
				end,
			})
		end
		do
			local aB = aw:AddGroupbox("Logger & Chat", "message-square")
			aB:AddToggle("JoinLeaveLog", {
				Text = "Join / Leave Logger",
				Description = "Get notified whenever someone joins or leaves the server",
				Default = _F,
				Callback = function(aC)
					H.JoinLeaveLog = aC
					R("JoinLog")
					R("LeaveLog")
					if aC then
						I.JoinLog = e.PlayerAdded:Connect(function(aD)
							F:Notify({ Title = "Joined", Description = aD.DisplayName .. " (@" .. aD.Name .. ")", Time = 3 })
						end)
						I.LeaveLog = e.PlayerRemoving:Connect(function(aD)
							F:Notify({ Title = "Left", Description = aD.DisplayName .. " (@" .. aD.Name .. ")", Time = 3 })
						end)
					end
				end,
			})
			aB:AddInput("ChatSpammerMsg", {
				Text = "Chat Message",
				Default = "Katalyst on top",
				Placeholder = "Message to send...",
				Callback = function(aC)
					H.ChatSpammerMsg = _ts(aC or "")
				end,
			})
			aB:AddToggle("ChatSpammer", {
				Text = "Chat Spammer",
				Default = _F,
				Callback = function(aC)
					if aC then
						W("ChatSpammer", 2.5, function()
							local aD = H.ChatSpammerMsg
							if type(aD) ~= "string" or #aD == 0 then
								return
							end
							local aE = B:FindFirstChild("TextChannels")
							local aF = aE and aE:FindFirstChild("RBXGeneral")
							if aF and type(aF.SendAsync) == "function" then
								aF:SendAsync(aD)
								return
							end
							local aG = C:FindFirstChild("DefaultChatSystemChatEvents")
							local aH = aG and aG:FindFirstChild("SayMessageRequest")
							if aH and aH:IsA("RemoteEvent") then
								aH:FireServer(aD, "All")
							end
						end)
					else
						H.ChatSpammer = _F
						R("ChatSpammer")
					end
				end,
			})
		end
		do
			local aB = ax:AddGroupbox("Player ESP", "eye")
			aB:AddToggle("PlayerESPEnabled", {
				Text = "Player ESP",
				Description = "See all players through walls",
				Default = _F,
				Callback = function(aC)
					H.PlayerESPEnabled = aC
					if aC then
						W("PlayerESPEnabled", 0.25, ai)
					else
						R("PlayerESPEnabled")
						af("Players")
					end
				end,
			})
			aB:AddColorPicker("PlayerESPColor", {
				Text = "ESP Color",
				Default = _cr(0, 255, 0),
				Callback = function(aC)
					H.PlayerESPColor = aC
				end,
			})
			aB:AddToggle("ShowLocalESP", {
				Text = "Show Local Player",
				Description = "See ESP on your own character too",
				Default = _F,
				Callback = function(aC)
					H.ShowLocalESP = aC
				end,
			})
			aB:AddDropdown("ESPTargetPlayer", {
				Text = "ESP Target",
				Description = "Only show ESP on this player",
				Values = X(_F),
				Default = "",
				Callback = function(aC)
					H.ESPTargetPlayer = _ts(aC or "")
				end,
			})
			aB:AddButton({
				Text = "Refresh ESP Players",
				Description = "Refreshes the player list",
				Callback = function()
					if F.Options.ESPTargetPlayer and F.Options.ESPTargetPlayer.SetValues then
						F.Options.ESPTargetPlayer:SetValues(X(_F))
					end
				end,
			})
			aB:AddToggle("ESPTargetOnly", {
				Text = "ESP Single Player",
				Description = "Only show ESP on the player you picked above",
				Default = _F,
				Callback = function(aC)
					H.ESPTargetOnly = aC
				end,
			})
			aB:AddToggle("ESPNearestOnly", {
				Text = "ESP Nearest Only",
				Description = "Only show ESP on whoever is closest to you",
				Default = _F,
				Callback = function(aC)
					H.ESPNearestOnly = aC
				end,
			})
			aB:AddInput("ESPWhitelist", {
				Text = "ESP Whitelist",
				Placeholder = "name1, name2...",
				Default = "",
				Callback = function(aC)
					H.ESPWhitelist = _ts(aC or "")
				end,
			})
		end
		do
			local aB = ax:AddGroupbox("ESP Style & Elements", "brush")
			aB:AddToggle("ESPShowName", {
				Text = "Name",
				Default = _T,
				Callback = function(aC)
					H.ESPShowName = aC
				end,
			})
			aB:AddToggle("ESPShowDist", {
				Text = "Distance",
				Default = _T,
				Callback = function(aC)
					H.ESPShowDist = aC
				end,
			})
			aB:AddToggle("ESPShowHP", {
				Text = "Health Bar",
				Default = _T,
				Callback = function(aC)
					H.ESPShowHP = aC
				end,
			})
			aB:AddToggle("ESPShowWeapon", {
				Text = "Weapon",
				Default = _T,
				Callback = function(aC)
					H.ESPShowWeapon = aC
				end,
			})
			aB:AddToggle("ESPChams", {
				Text = "Chams",
				Description = "Color players so you can see them through anything",
				Default = _F,
				Callback = function(aC)
					H.ESPChams = aC
				end,
			})
			aB:AddSlider("ESPDist", {
				Text = "Max Distance",
				Description = "How far ESP shows",
				Default = 5000,
				Min = 100,
				Max = 15000,
				Decimals = 0,
				Callback = function(aC)
					H.ESPDist = _tn(aC) or 5000
				end,
			})
			aB:AddSlider("ChamsFillT", {
				Text = "Chams Fill Trans",
				Default = 0.5,
				Min = 0,
				Max = 1,
				Decimals = 2,
				Callback = function(aC)
					H.ChamsFillT = _tn(aC) or 0.5
				end,
			})
			aB:AddColorPicker("ChamsColor", {
				Text = "Chams Color",
				Default = _cr(255, 255, 255),
				Callback = function(aC)
					H.ChamsColor = aC
				end,
			})
		end
		do
			local aB = ay:AddGroupbox("Camera", "camera")
			aB:AddToggle("FreeCam", {
				Text = "Free Cam",
				Default = _F,
				Callback = function(aC)
					if not aC then
						ak()
						return
					end
					H.FreeCam = _T
					R("FreeCamLoop")
					local aD = workspace.CurrentCamera
					local aE = U()
					if aD then
						H.FreeCamCFrame = aD.CFrame
						aD.CameraType = Enum.CameraType.Scriptable
					end
					if aE then
						aE.Anchored = _T
					end
					I.FreeCamLoop = j.RenderStepped:Connect(function(dt)
						local c = workspace.CurrentCamera
						if not c or not H.FreeCamCFrame then
							return
						end
						local aF = l:GetMouseDelta()
						local aG = -aF.X * 0.004 * H.FreeCamSens
						local aH = -aF.Y * 0.004 * H.FreeCamSens
						local cf = H.FreeCamCFrame
						if l:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
							cf = _cf(cf.Position) * _ca(0, aG, 0) * (cf - cf.Position) * _ca(aH, 0, 0)
						end
						local aI = _V3.zero
						if l:IsKeyDown(Enum.KeyCode.W) then
							aI = aI + cf.LookVector
						end
						if l:IsKeyDown(Enum.KeyCode.S) then
							aI = aI - cf.LookVector
						end
						if l:IsKeyDown(Enum.KeyCode.A) then
							aI = aI - cf.RightVector
						end
						if l:IsKeyDown(Enum.KeyCode.D) then
							aI = aI + cf.RightVector
						end
						if l:IsKeyDown(Enum.KeyCode.E) then
							aI = aI + _vn(0, 1, 0)
						end
						if l:IsKeyDown(Enum.KeyCode.Q) then
							aI = aI - _vn(0, 1, 0)
						end
						if aI.Magnitude > 0 then
							cf = cf + aI.Unit * H.FreeCamSpeed * dt
						end
						H.FreeCamCFrame = cf
						c.CFrame = cf
					end)
				end,
			})
			aB:AddSlider("FreeCamSpeed", {
				Text = "Free Cam Speed",
				Default = 60,
				Min = 10,
				Max = 250,
				Decimals = 0,
				Callback = function(aC)
					H.FreeCamSpeed = _tn(aC) or 60
				end,
			})
			aB:AddSlider("FreeCamSens", {
				Text = "Free Cam Sensitivity",
				Default = 0.5,
				Min = 0.1,
				Max = 2.0,
				Decimals = 2,
				Callback = function(aC)
					H.FreeCamSens = _tn(aC) or 0.5
				end,
			})
			aB:AddToggle("FOVChanger", {
				Text = "Custom FOV",
				Default = _F,
				Callback = function(aC)
					H.FOVChanger = aC
					R("FOVLoop")
					local aD = workspace.CurrentCamera
					if aC then
						if aD and H.OrigFOV == nil then
							H.OrigFOV = aD.FieldOfView
						end
						I.FOVLoop = j.RenderStepped:Connect(function()
							local c = workspace.CurrentCamera
							if c then
								c.FieldOfView = H.CameraFOV
							end
						end)
					else
						if aD and H.OrigFOV then
							aD.FieldOfView = H.OrigFOV
						end
					end
				end,
			})
			aB:AddSlider("CameraFOV", {
				Text = "Camera FOV",
				Default = 70,
				Min = 30,
				Max = 120,
				Decimals = 0,
				Callback = function(aC)
					H.CameraFOV = _tn(aC) or 70
				end,
			})
			aB:AddToggle("InfiniteZoom", {
				Text = "Infinite Zoom",
				Default = _F,
				Callback = function(aC)
					H.InfiniteZoom = aC
					if E then
						if aC then
							if H.OrigMaxZoom == nil then
								H.OrigMaxZoom = E.CameraMaxZoomDistance
							end
							E.CameraMaxZoomDistance = 10000
						elseif H.OrigMaxZoom then
							E.CameraMaxZoomDistance = H.OrigMaxZoom
						end
					end
				end,
			})
			aB:AddToggle("Force3rdPerson", {
				Text = "Force 3rd Person",
				Default = _F,
				Callback = function(aC)
					H.Force3rdPerson = aC
					R("Force3rdPerson")
					if E then
						if aC then
							if H.OrigCameraMode == nil then
								H.OrigCameraMode = E.CameraMode
							end
							I.Force3rdPerson = j.RenderStepped:Connect(function()
								if E then
									E.CameraMode = Enum.CameraMode.Classic
								end
							end)
						elseif H.OrigCameraMode then
							E.CameraMode = H.OrigCameraMode
						end
					end
				end,
			})
		end
		do
			local aB = ay:AddGroupbox("Lighting & FPS", "sun")
			aB:AddToggle("Fullbright", {
				Text = "Fullbright",
				Default = _F,
				Callback = function(aC)
					H.Fullbright = aC
					R("Fullbright")
					if aC then
						if not H.OrigLighting then
							H.OrigLighting = {
								Brightness = o.Brightness,
								FogEnd = o.FogEnd,
								FogStart = o.FogStart,
								GlobalShadows = o.GlobalShadows,
							}
						end
						I.Fullbright = j.RenderStepped:Connect(function()
							o.Brightness = 2
							o.GlobalShadows = _F
							o.FogEnd = 100000
						end)
					else
						ae()
					end
				end,
			})
			aB:AddToggle("NoFog", {
				Text = "No Fog",
				Default = _F,
				Callback = function(aC)
					H.NoFog = aC
					R("NoFog")
					if aC then
						if not H.OrigLighting then
							H.OrigLighting = {
								Brightness = o.Brightness,
								FogEnd = o.FogEnd,
								FogStart = o.FogStart,
								GlobalShadows = o.GlobalShadows,
							}
						end
						I.NoFog = j.RenderStepped:Connect(function()
							o.FogStart = 100000
							o.FogEnd = 100000
						end)
					else
						ae()
					end
				end,
			})
			aB:AddToggle("ForceTimeOfDay", {
				Text = "Force Time of Day",
				Description = "Lock the in-game clock to whatever hour you want",
				Default = _F,
				Callback = function(aC)
					H.ForceTimeOfDay = aC
					R("TimeOfDay")
					if aC then
						if H.OrigClockTime == nil then
							H.OrigClockTime = o.ClockTime
						end
						I.TimeOfDay = j.RenderStepped:Connect(function()
							o.ClockTime = H.TimeOfDayHour
						end)
					else
						if H.OrigClockTime ~= nil then
							o.ClockTime = H.OrigClockTime
							H.OrigClockTime = nil
						end
					end
				end,
			})
			aB:AddSlider("TimeOfDayHour", {
				Text = "Clock Hour",
				Default = 12,
				Min = 0,
				Max = 24,
				Decimals = 1,
				Callback = function(aC)
					H.TimeOfDayHour = _tn(aC) or 12
				end,
			})
			aB:AddToggle("CustomAmbient", {
				Text = "World Ambient",
				Default = _F,
				Callback = function(aC)
					H.CustomAmbient = aC
					R("AmbientLoop")
					if aC then
						if not H.OrigAmbient then
							H.OrigAmbient = { Ambient = o.Ambient, OutdoorAmbient = o.OutdoorAmbient }
						end
						I.AmbientLoop = j.RenderStepped:Connect(function()
							o.Ambient = H.AmbientColor
							o.OutdoorAmbient = H.AmbientColor
						end)
					else
						if H.OrigAmbient then
							o.Ambient = H.OrigAmbient.Ambient
							o.OutdoorAmbient = H.OrigAmbient.OutdoorAmbient
							H.OrigAmbient = nil
						end
					end
				end,
			})
			aB:AddColorPicker("AmbientColor", {
				Text = "Ambient Color",
				Default = _cr(160, 160, 160),
				Callback = function(aC)
					H.AmbientColor = aC
				end,
			})
			aB:AddToggle("KillShadows", {
				Text = "Kill Shadows",
				Description = "Turn off all shadows",
				Default = _F,
				Callback = function(aC)
					H.KillShadows = aC
					if aC then
						if not H.OrigLighting then
							H.OrigLighting = {
								Brightness = o.Brightness,
								FogEnd = o.FogEnd,
								FogStart = o.FogStart,
								GlobalShadows = o.GlobalShadows,
							}
						end
						o.GlobalShadows = _F
					elseif H.OrigLighting then
						o.GlobalShadows = H.OrigLighting.GlobalShadows
					end
				end,
			})
			aB:AddToggle("HideMap", {
				Text = "Hide Map",
				Description = "Stops drawing the game for max FPS",
				Default = _F,
				Callback = function(aC)
					H.HideMap = aC
					if aC then
						for _, aD in _ip(workspace:GetDescendants()) do
							if aD:IsA("BasePart") and not aD:IsDescendantOf(T() or workspace.CurrentCamera) then
								if O[aD] == nil then
									O[aD] = aD.LocalTransparencyModifier
								end
								aD.LocalTransparencyModifier = 1
							end
						end
					else
						ab()
					end
				end,
			})
			aB:AddButton({
				Text = "FPS Boost (Destroy FX)",
				Description = "Permanently destroy every particle, trail, beam and post-processing effect in the game",
				DoubleClick = _T,
				Callback = function()
					for _, aC in _ip(workspace:GetDescendants()) do
						if aC:IsA("ParticleEmitter") or aC:IsA("Trail") or aC:IsA("Beam") then
							_pc(function()
								aC:Destroy()
							end)
						end
					end
					for _, fx in _ip(o:GetChildren()) do
						if fx:IsA("PostEffect") or fx:IsA("Atmosphere") then
							_pc(function()
								fx:Destroy()
							end)
						end
					end
					F:Notify({ Title = "FPS Boost", Description = "Cleared particles and post-processing effects", Time = 3 })
				end,
			})
			aB:AddSlider("PerfFPSCap", {
				Text = "FPS Cap (0 = unlimited)",
				Default = 0,
				Min = 0,
				Max = 240,
				Decimals = 0,
				Callback = function(aC)
					H.PerfFPSCap = _tn(aC) or 0
					if type(setfpscap) == "function" then
						Q("SetFPSCap", setfpscap, H.PerfFPSCap)
					end
				end,
			})
		end
		do
			local aB = aA:AddGroupbox("Safety & Prompts", "wrench")
			aB:AddToggle("AntiAFK", {
				Text = "Anti AFK",
				Default = _F,
				Callback = function(aC)
					H.AntiAFK = aC
					R("AntiAFK")
					if aC and E and E.Idled then
						I.AntiAFK = E.Idled:Connect(function()
							Q("AntiAFK", function()
								A:CaptureController()
								A:ClickButton2(_v2(0, 0))
							end)
						end)
					end
				end,
			})
			aB:AddToggle("InstantPrompts", {
				Text = "Instant Prompts",
				Description = "Removes hold time from ProximityPrompts",
				Default = _F,
				Callback = function(aC)
					H.InstantPrompts = aC
					R("InstantPrompts")
					if aC then
						for _, aD in _ip(workspace:GetDescendants()) do
							if aD:IsA("ProximityPrompt") then
								if N[aD] == nil then
									N[aD] = aD.HoldDuration
								end
								aD.HoldDuration = 0
							end
						end
						I.InstantPrompts = q.PromptShown:Connect(function(aD)
							if H.InstantPrompts and aD:IsA("ProximityPrompt") then
								if N[aD] == nil then
									N[aD] = aD.HoldDuration
								end
								aD.HoldDuration = 0
							end
						end)
					else
						aa()
					end
				end,
			})
			aB:AddToggle("HideAllNames", {
				Text = "Hide All Names",
				Description = "Hides overhead player names locally",
				Default = _F,
				Callback = function(aC)
					H.HideAllNames = aC
					R("HideAllNames")
					if aC then
						I.HideAllNames = j.Heartbeat:Connect(function()
							for _, aD in _ip(e:GetPlayers()) do
								local aE = aD.Character
								if aE then
									local aF = aE:FindFirstChildOfClass("Humanoid")
									if aF then
										if P[aF] == nil then
											P[aF] = aF.DisplayDistanceType
										end
										aF.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
									end
									for _, d in _ip(aE:GetDescendants()) do
										if d:IsA("BillboardGui") and d.Name ~= "_KH_Uni_BB" then
											if P[d] == nil then
												P[d] = d.Enabled
											end
											d.Enabled = _F
										end
									end
								end
							end
						end)
					else
						ad()
					end
				end,
			})
			aB:AddToggle("KickOnStaff", {
				Text = "Kick On Staff Join",
				Description = "Automatically leave the server when staff is detected",
				Default = _F,
				Callback = function(aC)
					H.KickOnStaff = aC
					R("KickOnStaff")
					local function aD(aE)
						if aE == E then
							return
						end
						local ok, aF = _pc(function()
							return game.CreatorType == Enum.CreatorType.Group and aE:GetRankInGroup(game.CreatorId) or 0
						end)
						if ok and type(aF) == "number" and aF >= 200 and E then
							E:Kick("Staff detected: " .. aE.Name)
						end
					end
					if aC then
						for _, aE in _ip(e:GetPlayers()) do
							aD(aE)
						end
						I.KickOnStaff = e.PlayerAdded:Connect(aD)
					end
				end,
			})
			aB:AddToggle("KickNearby", {
				Text = "Kick Nearby",
				Description = "Leaves the server if another player gets too close",
				Default = _F,
				Callback = function(aC)
					H.KickNearby = aC
					R("KickNearby")
					if aC then
						I.KickNearby = j.Heartbeat:Connect(function()
							local aD = U()
							if not aD then
								return
							end
							for _, aE in _ip(e:GetPlayers()) do
								if aE ~= E and aE.Character then
									local r = aE.Character:FindFirstChild("HumanoidRootPart")
									if r and (r.Position - aD.Position).Magnitude <= H.KickNearbyDist and E then
										E:Kick("Player nearby: " .. aE.Name)
										return
									end
								end
							end
						end)
					end
				end,
			})
			aB:AddSlider("KickNearbyDist", {
				Text = "Alert Range",
				Description = "Warns or leaves when someone is this close",
				Default = 35,
				Min = 10,
				Max = 200,
				Decimals = 0,
				Callback = function(aC)
					H.KickNearbyDist = _tn(aC) or 35
				end,
			})
		end
		do
			local aB = aA:AddGroupbox("Server Controls", "globe")
			aB:AddDropdown("HopTo", {
				Text = "Hop To",
				Description = "Which server a hop picks",
				Values = { "Random", "Smallest", "Fullest", "Lowest Ping" },
				Default = "Random",
				Callback = function(aC)
					H.HopTo = _ts(aC or "Random")
				end,
			})
			aB:AddDropdown("ServerPick", {
				Text = "Server List",
				Values = { "Press Refresh Servers" },
				Default = "Press Refresh Servers",
				Callback = function(aC)
					H.ServerPick = _ts(aC or "")
				end,
			})
			aB:AddButton({
				Text = "Refresh Servers",
				Callback = function()
					_tks(function()
						local aC = am()
						if F.Options.ServerPick and F.Options.ServerPick.SetValues then
							F.Options.ServerPick:SetValues(aC)
						end
					end)
				end,
			})
			aB:AddButton({
				Text = "Join Server",
				Callback = function()
					local aC = L[H.ServerPick]
					if aC then
						u:TeleportToPlaceInstance(game.PlaceId, aC, E)
					else
						F:Notify({ Title = "Server", Description = "Pick a server first", Time = 3 })
					end
				end,
			})
			aB:AddButton({
				Text = "Server Hop",
				Callback = function()
					_tks(al, H.HopTo)
				end,
			})
			aB:AddSlider("HopTimerMinutes", {
				Text = "Hop Timer (Minutes)",
				Description = "How long before it hops",
				Default = 30,
				Min = 1,
				Max = 180,
				Decimals = 0,
				Callback = function(aC)
					H.HopTimerMinutes = _tn(aC) or 30
				end,
			})
			local aC = aB:AddLabel("Timer is off")
			aB:AddToggle("HopTimer", {
				Text = "Server Hop Timer",
				Description = "Hops servers when the time's up",
				Default = _F,
				Callback = function(aD)
					H.HopTimer = aD
					R("HopTimer")
					if aD then
						local aE = os.clock()
						W("HopTimer", 1.0, function()
							local aF = _mx(0, _mf(H.HopTimerMinutes * 60 - (os.clock() - aE)))
							aC:SetText(_sf("Hopping in %d:%02d", _mf(aF / 60), aF % 60))
							if aF <= 0 then
								H.HopTimer = _F
								al(H.HopTo)
							end
						end)
					else
						aC:SetText("Timer is off")
					end
				end,
			})
			aB:AddButton({
				Text = "Rejoin Server",
				Description = "Rejoins this exact server",
				Callback = function()
					Q("Rejoin", function()
						u:TeleportToPlaceInstance(game.PlaceId, game.JobId, E)
					end)
				end,
			})
			aB:AddToggle("AutoRejoin", {
				Text = "Auto Rejoin",
				Description = "Automatically rejoin if you get kicked or disconnected",
				Default = _F,
				Callback = function(aD)
					H.AutoRejoin = aD
					R("AutoRejoin")
					if aD then
						I.AutoRejoin = D.ErrorMessageChanged:Connect(function()
							if H.AutoRejoin then
								_tkw(1)
								u:Teleport(game.PlaceId, E)
							end
						end)
					end
				end,
			})
			aB:AddInput("PlaceIdInput", {
				Text = "Place ID",
				Placeholder = "Enter PlaceId...",
				Default = "",
				Callback = function(aD)
					H.PlaceIdInput = _ts(aD or "")
				end,
			})
			aB:AddButton({
				Text = "Teleport To Place",
				Callback = function()
					local aD = _tn(H.PlaceIdInput)
					if aD then
						u:Teleport(aD, E)
					else
						F:Notify({ Title = "Teleport", Description = "Enter a numeric Place ID", Time = 3 })
					end
				end,
			})
			aB:AddButton({
				Text = "Copy Server Link",
				Description = "A link straight into this server",
				Callback = function()
					local aD =
						_sf("https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s", game.PlaceId, game.JobId)
					if type(setclipboard) == "function" then
						_pc(setclipboard, aD)
						F:Notify({ Title = "Copied", Description = "Server link copied", Time = 3 })
					else
						F:Notify({ Title = "Server Link", Description = aD, Time = 5 })
					end
				end,
			})
		end
		F:OnUnload(function()
			an()
		end)
		local S =
			{ Unloaded = _F, Connections = I, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = H }
		local function aB(aC, aD)
			if type(H) == "table" and H[aC] ~= nil then
				return H[aC]
			end
			local aE = F and F.Flags or {}
			if aE[aC] ~= nil then
				return aE[aC]
			end
			local aF = F and F.Options and F.Options[aC]
			if type(aF) == "table" and aF.Value ~= nil then
				return aF.Value
			end
			return aD
		end
		local aC = {
			CLEAN_SLUG = G,
			Library = F,
			Window = aq,
			Tabs = ao,
			S = S,
			safeCall = Q,
			getFlag = aB,
			Players = e,
			RunService = j,
			UserInputService = l,
			Lighting = o,
			ProximityPromptService = q,
			TeleportService = u,
			HttpService = z,
			VirtualUser = A,
			TextChatService = B,
			ReplicatedStorage = C,
			GuiService = D,
			LocalPlayer = E,
			State = H,
			Connections = I,
			WarnedTags = J,
			ESPObjects = K,
			ServerIdMap = L,
			NoclipCache = M,
			PromptCache = N,
			HiddenMapCache = O,
			NameCache = P,
			clearConnection = R,
			getCharacter = T,
			getRoot = U,
			getHumanoid = V,
			startWorkerLoop = W,
			getPlayerNames = X,
			findPlayerByName = Y,
			restoreNoclip = Z,
			restorePrompts = aa,
			restoreHiddenMap = ab,
			setModelTransparency = ac,
			restoreHideAllNames = ad,
			restoreLighting = ae,
			clearESPGroup = af,
			parseWhitelist = ag,
			applyPlayerESP = ah,
			refreshESPTick = ai,
			disableFly = aj,
			disableFreeCam = ak,
			performServerHop = al,
			fetchServerList = am,
			restoreAllState = an,
			PlayerCategory = ar,
			MovementTab = at,
			SafetyTab = au,
			VisualCategory = av,
			TargetTab = aw,
			EspTab = ax,
			WorldTab = ay,
			MiscCategory = az,
			ServerTab = aA,
		}
		do
			local aD = (function()
				return function(aE)
					if type(aE) ~= "table" then
						return
					end
					local aF = aE.Library
					local aG = aE.Tabs or {}
					local S = aE.S or {}
					local aH = aE.State or aE.S.State or {}
					local aI = aE.Connections or S.Connections or {}
					local aJ = aE.safeCall
						or function(aK, fn, ...)
							local ok, aL = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:" .. _ts(aK) .. "] " .. _ts(aL))
							end
							return ok, aL
						end
					local aK = aE.clearConnection
						or function(aL)
							local aM = aI[aL]
							if aM then
								if
									_tf(aM) == "RBXScriptConnection"
									or (type(aM) == "table" and type(aM.Disconnect) == "function")
								then
									_pc(function()
										aM:Disconnect()
									end)
								end
								aI[aL] = nil
							end
						end
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S._AttachedButtons = S._AttachedButtons or {}
					local function aL(aM)
						if aE[aM] ~= nil then
							return aE[aM]
						end
						if type(aE.Services) == "table" and aE.Services[aM] ~= nil then
							return aE.Services[aM]
						end
						local ok, aN = _pc(function()
							return game:GetService(aM)
						end)
						if ok then
							return aN
						end
						return nil
					end
					local aM = aL("Players")
					local aN = aL("RunService")
					local aO = aL("UserInputService")
					local aP = aL("Lighting")
					local aQ = aL("ProximityPromptService")
					local aR = aL("TeleportService")
					local aS = aL("HttpService")
					local aT = aL("TextChatService")
					local aU = aL("ReplicatedStorage")
					local aV = aL("GuiService")
					local aW = aL("VirtualUser")
					local aX = aL("ScriptContext")
					local aY = aL("LogService")
					local aZ = aL("StarterPack")
					local a0 = aL("SoundService")
					local a1 = aL("TweenService")
					local a2 = aL("CoreGui")
					local a3 = aE.LocalPlayer or (aM and aM.LocalPlayer) or nil
					local function a4(a5)
						if not aF then
							return _T
						end
						local a6 = type(aF.Options) == "table" and aF.Options[a5] ~= nil
						local a7 = type(aF.Toggles) == "table" and aF.Toggles[a5] ~= nil
						return a6 or a7
					end
					local function a5(a6)
						if S._AttachedButtons[a6] then
							return _F
						end
						S._AttachedButtons[a6] = _T
						return _T
					end
					local function a6(a7, a8, a9, a_)
						if aF and type(aF.Notify) == "function" then
							_pc(function()
								aF:Notify({
									Title = _ts(a7 or "Katalyst"),
									Description = _ts(a8 or ""),
									Time = _tn(a9) or 3,
									Type = a_,
								})
							end)
						end
					end
					local function a7()
						if not a3 then
							return nil
						end
						local ok, a8 = _pc(function()
							return a3.Character
						end)
						if ok and _tf(a8) == "Instance" then
							return a8
						end
						return nil
					end
					local function a8(a9, a_, ba)
						if _tf(a9) ~= "Instance" or type(a_) ~= "string" then
							return nil
						end
						local ok, bc = _pc(function()
							return a9:FindFirstChild(a_, ba == _T)
						end)
						if ok then
							return bc
						end
						return nil
					end
					local function a9(a_, ba)
						if _tf(a_) ~= "Instance" or type(ba) ~= "string" then
							return nil
						end
						local ok, bc = _pc(function()
							return a_:FindFirstChildOfClass(ba)
						end)
						if ok then
							return bc
						end
						return nil
					end
					local function a_(ba, bc, bd)
						if _tf(ba) ~= "Instance" or type(bc) ~= "string" then
							return nil
						end
						local ok, be = _pc(function()
							return ba:FindFirstChildWhichIsA(bc, bd == _T)
						end)
						if ok then
							return be
						end
						return nil
					end
					local function ba()
						local bc = a7()
						if not bc then
							return nil
						end
						local bd = a8(bc, "HumanoidRootPart", _F)
						if bd and bd:IsA("BasePart") then
							return bd
						end
						local be = bc.PrimaryPart
						if be and be:IsA("BasePart") then
							return be
						end
						return a_(bc, "BasePart", _F)
					end
					local function bc()
						local bd = a7()
						if not bd then
							return nil
						end
						return a9(bd, "Humanoid")
					end
					local function bd()
						local be = bc()
						if not be then
							return nil
						end
						return a9(be, "Animator")
					end
					local function be()
						local ok, bf = _pc(function()
							return workspace.CurrentCamera
						end)
						if ok and _tf(bf) == "Instance" then
							return bf
						end
						return nil
					end
					local bf = {}
					do
						local bh = nil
						do
							local bi = (type(getgenv) == "function" and getgenv)
								or (type(_G) == "table" and _rg(_G, "getgenv"))
							if type(bi) == "function" then
								local ok, bj = _pc(bi)
								if ok and type(bj) == "table" then
									bh = bj
								end
							end
						end
						local function bi(bj)
							if bh then
								local ok, bk = _pc(rawget, bh, bj)
								if ok and bk ~= nil then
									return bk
								end
							end
							local bk = _rg(_G, bj)
							if bk ~= nil then
								return bk
							end
							local bl, bm = _pc(getfenv, 0)
							if bl and type(bm) == "table" then
								local bn = _rg(bm, bj)
								if bn ~= nil then
									return bn
								end
							end
							return nil
						end
						local function bj(bk)
							for _, bl in _ip(bk) do
								local bm = bi(bl)
								if bm ~= nil then
									return bm
								end
							end
							return nil
						end
						local function bk(bl, bm)
							local bn = bi(bl)
							if type(bn) == "function" then
								return bn
							end
							if type(bm) == "table" then
								for _, bo in _ip(bm) do
									local bq = bi(bo)
									if type(bq) == "function" then
										return bq
									end
								end
							end
							local bo = bi("debug")
							if type(bo) == "table" then
								local fn = _rg(bo, bl)
								if type(fn) == "function" then
									return fn
								end
							end
							return nil
						end
						local bl = bi("syn")
						local bm = bi("crypt") or bi("base64")
						local bn = bi("lz4")
						local bo = {
							writefile = bi("writefile"),
							readfile = bi("readfile"),
							isfile = bi("isfile"),
							makefolder = bi("makefolder"),
							delfile = bi("delfile"),
							delfolder = bi("delfolder"),
							listfiles = bi("listfiles"),
							isfolder = bi("isfolder"),
							getcustomasset = bj({ "getcustomasset", "getsynasset" }),
							loadstring = bi("loadstring"),
							getgenv = bi("getgenv"),
							getrenv = bi("getrenv"),
							getfenv = bi("getfenv") or getfenv,
							setfenv = bi("setfenv") or setfenv,
							getscriptbytecode = bj({ "getscriptbytecode", "dumpstring" }),
							getscriptclosure = bj({ "getscriptclosure", "get_script_closure" }),
							decompile = bi("decompile"),
							run_on_actor = bj({ "run_on_actor", "runonactor" }),
							getthreadidentity = bj({ "getthreadidentity", "get_thread_identity", "getidentity" }),
							setthreadidentity = bj({ "setthreadidentity", "set_thread_identity", "setidentity" }),
							hookmetamethod = bi("hookmetamethod"),
							hookfunction = bj({ "hookfunction", "replaceclosure" }),
							getnamecallmethod = bi("getnamecallmethod"),
							setnamecallmethod = bi("setnamecallmethod"),
							newcclosure = bi("newcclosure"),
							iscclosure = bi("iscclosure"),
							islclosure = bi("islclosure"),
							checkcaller = bi("checkcaller"),
							getrawmetatable = bi("getrawmetatable"),
							setrawmetatable = bi("setrawmetatable"),
							setreadonly = bi("setreadonly"),
							isreadonly = bi("isreadonly"),
							getconnections = bj({ "getconnections", "get_signal_cons" }),
							firesignal = bi("firesignal"),
							getgc = bi("getgc"),
							getregistry = bj({ "getregistry", "get_registry" }),
							getupvalue = bk("getupvalue", { "get_upvalue" }),
							getupvalues = bk("getupvalues", { "get_upvalues" }),
							setupvalue = bk("setupvalue", { "set_upvalue" }),
							getconstant = bk("getconstant", { "get_constant" }),
							getconstants = bk("getconstants", { "get_constants" }),
							setconstant = bk("setconstant", { "set_constant" }),
							getproto = bk("getproto", { "get_proto" }),
							getprotos = bk("getprotos", { "get_protos" }),
							getinfo = bk("getinfo", { "get_info" }),
							getstack = bk("getstack", { "get_stack" }),
							setstack = bk("setstack", { "set_stack" }),
							getcallstack = bk("getcallstack", { "get_callstack" }),
							validlevel = bk("validlevel", { "isvalidlevel", "is_valid_level", "valid_level" }),
							cloneref = bi("cloneref"),
							compareinstances = bj({ "compareinstances", "compare_instances" }),
							gethui = bi("gethui"),
							firetouchinterest = bi("firetouchinterest"),
							fireproximityprompt = bi("fireproximityprompt"),
							fireclickdetector = bi("fireclickdetector"),
							setclipboard = bj({ "setclipboard", "toclipboard" }),
							setfpscap = bi("setfpscap"),
							queue_on_teleport = bj({ "queue_on_teleport", "queueonteleport" }),
							clear_teleport_queue = bj({ "clear_teleport_queue", "clearteleportqueue" }),
							identifyexecutor = bj({ "identifyexecutor", "getexecutorname" }),
							request = bj({ "request", "http_request" })
								or (type(bl) == "table" and _rg(bl, "request"))
								or nil,
							WebSocket = bi("WebSocket"),
						}
						if not bo.queue_on_teleport and type(bl) == "table" then
							bo.queue_on_teleport = _rg(bl, "queue_on_teleport")
						end
						local bq = {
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
						function bf.ResolveGlobal(br)
							return bi(br)
						end
						function bf.GetAPI()
							return bo
						end
						function bf.GetGenv()
							return bh or _G
						end
						function bf.CloneRef(br)
							if _tf(br) ~= "Instance" then
								return br
							end
							if type(bo.cloneref) == "function" then
								local ok, bs = _pc(bo.cloneref, br)
								if ok and _tf(bs) == "Instance" then
									return bs
								end
							end
							return br
						end
						function bf.CompareInstances(a, b)
							if _tf(a) ~= "Instance" or _tf(b) ~= "Instance" then
								return a == b
							end
							if type(bo.compareinstances) == "function" then
								local ok, eq = _pc(bo.compareinstances, a, b)
								if ok and type(eq) == "boolean" then
									return eq
								end
							end
							return a == b
						end
						function bf.GetExecutorName()
							if type(bo.identifyexecutor) == "function" then
								local ok, br, bs = _pc(bo.identifyexecutor)
								if ok and type(br) == "string" and #br > 0 then
									if type(bs) == "string" and #bs > 0 then
										return br .. " (" .. bs .. ")"
									end
									return br
								end
							end
							if bi("Electron_Loaded") then
								return "Electron"
							end
							if bi("OZONE_LOADED") then
								return "Ozone"
							end
							if type(bl) == "table" then
								return "Synapse"
							end
							return "Unknown"
						end
						function bf.ProbeCapabilities()
							local br = #bq + 1
							local bs = 0
							local bt = {}
							local bu = _pc(function()
								return type(bo.writefile) == "function" and type(bo.readfile) == "function"
							end)
							if bu and type(bo.writefile) == "function" and type(bo.readfile) == "function" then
								bs += 1
								bt.filesystem = _T
							else
								bt.filesystem = _F
							end
							for _, bw in _ip(bq) do
								local bx = type(bo[bw]) == "function"
								bt[bw] = bx
								if bx then
									bs += 1
								end
							end
							local bw = _mf((bs / br) * 100)
							return {
								Executor = bf.GetExecutorName(),
								Passed = bs,
								Total = br,
								Percent = bw,
								Details = bt,
								HasHooks = type(bo.hookmetamethod) == "function" and type(bo.newcclosure) == "function",
								HasConnections = type(bo.getconnections) == "function",
								HasGC = type(bo.getgc) == "function",
								HasHttp = type(bo.request) == "function",
								HasFiles = type(bo.writefile) == "function" and type(bo.readfile) == "function",
							}
						end
						function bf.GetSafeGuiParent()
							if type(bo.gethui) == "function" then
								local ok, br = _pc(bo.gethui)
								if ok and _tf(br) == "Instance" then
									return br
								end
							end
							if a2 then
								local ok = _pc(function()
									return a2.Name
								end)
								if ok then
									return a2
								end
							end
							if a3 then
								return a9(a3, "PlayerGui")
							end
							return nil
						end
						function bf.EnsureFolder(br)
							if type(br) ~= "string" or #br == 0 then
								return _F
							end
							if type(bo.makefolder) ~= "function" then
								return _F
							end
							if type(bo.isfolder) == "function" then
								local bs, bt = _pc(bo.isfolder, br)
								if bs and bt then
									return _T
								end
							end
							local ok = _pc(bo.makefolder, br)
							return ok
						end
						function bf.ReadFileSafe(br)
							if type(br) ~= "string" or type(bo.readfile) ~= "function" then
								return nil
							end
							if type(bo.isfile) == "function" then
								local bs, bt = _pc(bo.isfile, br)
								if not bs or not bt then
									return nil
								end
							end
							local ok, bs = _pc(bo.readfile, br)
							if ok and type(bs) == "string" then
								return bs
							end
							return nil
						end
						function bf.WriteFileSafe(br, bs)
							if type(br) ~= "string" or type(bs) ~= "string" or type(bo.writefile) ~= "function" then
								return _F
							end
							local bt = br:match("^(.*)[/\\][^/\\]+$")
							if bt and #bt > 0 then
								bf.EnsureFolder(bt)
							end
							local ok = _pc(bo.writefile, br, bs)
							return ok
						end
						function bf.DeleteFileSafe(br)
							if type(br) ~= "string" or type(bo.delfile) ~= "function" then
								return _F
							end
							local ok = _pc(bo.delfile, br)
							return ok
						end
						function bf.ReadJsonTable(br)
							local bs = bf.ReadFileSafe(br)
							if not bs or not aS then
								return nil
							end
							local ok, bt = _pc(aS.JSONDecode, aS, bs)
							if ok and type(bt) == "table" then
								return bt
							end
							return nil
						end
						function bf.WriteJsonTable(br, bs)
							if type(bs) ~= "table" or not aS then
								return _F
							end
							local bt, bu = _pc(aS.JSONEncode, aS, bs)
							if not bt or type(bu) ~= "string" then
								return _F
							end
							return bf.WriteFileSafe(br, bu)
						end
						function bf.HttpRequest(br)
							if type(br) ~= "table" or type(br.Url) ~= "string" then
								return _F, "invalid request options"
							end
							if type(bo.request) == "function" then
								local ok, bs = _pc(bo.request, br)
								if ok and type(bs) == "table" then
									return _T, bs
								end
								return _F, bs
							end
							if not br.Method or string.upper(br.Method) == "GET" then
								local bs, bt = _pc(game.HttpGet, game, br.Url)
								if bs and type(bt) == "string" then
									return _T, { StatusCode = 200, Body = bt, Success = _T }
								end
								return _F, bt
							end
							return _F, "executor has no HTTP request support"
						end
						function bf.FetchAndCacheAsset(br, bs, bt)
							if type(br) ~= "string" or type(bs) ~= "string" then
								return nil
							end
							if type(bo.getcustomasset) ~= "function" or type(bo.writefile) ~= "function" then
								return nil
							end
							local bu = bt or "KatalystHub/assets"
							bf.EnsureFolder("KatalystHub")
							bf.EnsureFolder(bu)
							local bw = bu .. "/" .. bs .. ".png"
							if type(bo.isfile) == "function" then
								local bx, by = _pc(bo.isfile, bw)
								if bx and by then
									local bz, bA = _pc(bo.getcustomasset, bw)
									if bz and type(bA) == "string" and #bA > 0 then
										return bA
									end
								end
							end
							local ok, bx = bf.HttpRequest({ Url = br, Method = "GET" })
							if
								not ok
								or type(bx) ~= "table"
								or (bx.StatusCode and bx.StatusCode ~= 200)
								or type(bx.Body) ~= "string"
							then
								return nil
							end
							if not bf.WriteFileSafe(bw, bx.Body) then
								return nil
							end
							local by, bz = _pc(bo.getcustomasset, bw)
							if by and type(bz) == "string" and #bz > 0 then
								return bz
							end
							return nil
						end
						function bf.CopyToClipboard(br)
							if type(br) ~= "string" then
								br = _ts(br or "")
							end
							if type(bo.setclipboard) == "function" then
								local ok = _pc(bo.setclipboard, br)
								return ok
							end
							return _F
						end
						function bf.SetFPSCapSafe(br)
							local bs = _tn(br)
							if not bs or bs < 0 then
								return _F
							end
							if type(bo.setfpscap) == "function" then
								local ok = _pc(bo.setfpscap, bs)
								return ok
							end
							return _F
						end
						function bf.Base64Encode(br)
							if type(br) ~= "string" then
								return ""
							end
							if type(bm) == "table" then
								local bs = _rg(bm, "base64encode") or _rg(bm, "base64_encode") or _rg(bm, "encode")
								if type(bs) == "function" then
									local ok, bt = _pc(bs, br)
									if ok and type(bt) == "string" then
										return bt
									end
								end
								local bt = _rg(bm, "base64")
								if type(bt) == "table" and type(_rg(bt, "encode")) == "function" then
									local ok, bu = _pc(_rg(bt, "encode"), br)
									if ok and type(bu) == "string" then
										return bu
									end
								end
							end
							local bs = bj({ "base64encode", "base64_encode" })
							if type(bs) == "function" then
								local ok, bt = _pc(bs, br)
								if ok and type(bt) == "string" then
									return bt
								end
							end
							return br
						end
						function bf.Base64Decode(br)
							if type(br) ~= "string" then
								return ""
							end
							if type(bm) == "table" then
								local bs = _rg(bm, "base64decode") or _rg(bm, "base64_decode") or _rg(bm, "decode")
								if type(bs) == "function" then
									local ok, bt = _pc(bs, br)
									if ok and type(bt) == "string" then
										return bt
									end
								end
								local bt = _rg(bm, "base64")
								if type(bt) == "table" and type(_rg(bt, "decode")) == "function" then
									local ok, bu = _pc(_rg(bt, "decode"), br)
									if ok and type(bu) == "string" then
										return bu
									end
								end
							end
							local bs = bj({ "base64decode", "base64_decode" })
							if type(bs) == "function" then
								local ok, bt = _pc(bs, br)
								if ok and type(bt) == "string" then
									return bt
								end
							end
							return br
						end
						function bf.LZ4Compress(br)
							if type(br) ~= "string" then
								return br
							end
							local fn = bj({ "lz4compress", "lz4_compress" })
							if not fn and type(bn) == "table" then
								fn = _rg(bn, "compress")
							end
							if type(fn) == "function" then
								local ok, bs = _pc(fn, br)
								if ok and type(bs) == "string" then
									return bs
								end
							end
							return br
						end
						function bf.LZ4Decompress(br, bs)
							if type(br) ~= "string" then
								return br
							end
							local fn = bj({ "lz4decompress", "lz4_decompress" })
							if not fn and type(bn) == "table" then
								fn = _rg(bn, "decompress")
							end
							if type(fn) == "function" then
								local ok, bt = _pc(fn, br, bs)
								if ok and type(bt) == "string" then
									return bt
								end
							end
							return br
						end
						function bf.RunWithZeroEnv(fn, br)
							if type(fn) ~= "function" then
								return _F, "expected function"
							end
							local bs = bo.getfenv
							local bt = bo.setfenv
							if type(bs) == "function" and type(bt) == "function" then
								local bu, bw = _pc(bs, fn)
								if bu and type(bw) == "table" then
									local bx = _sm({ Zero = br or aE }, { __index = bw, __newindex = bw })
									_pc(bt, fn, bx)
								end
							end
							return _pc(fn)
						end
						function bf.FilterAnnouncements(br, bs, bt, bu)
							local bw = {}
							if type(br) ~= "table" then
								return bw
							end
							bs = bs or {}
							bt = bt or {}
							for _, bx in _ip(br) do
								if type(bx) == "table" and bx.id ~= nil then
									local id = bx.id
									local by = _tn(bx.updated) or 0
									local bz = (type(bu) ~= "function") or bu(bx)
									if bz then
										local bA = bt[id]
										if not bA or bA < by then
											if bx.frequency == "once" then
												local bB = bs[id]
												if not bB or by > bB then
													bt[id] = by
													bs[id] = by
													_tin(bw, bx)
												end
											else
												bt[id] = by
												_tin(bw, bx)
											end
										end
									end
								end
							end
							return bw
						end
						function bf.ReadAutoloadFlag(br, bs)
							if type(br) ~= "string" or type(bs) ~= "string" then
								return nil, _F
							end
							for _, bt in _ip({ _T, _F }) do
								local bu = bt and "_early.txt" or ".txt"
								local bw = br .. "/autoload_" .. bs .. bu
								local bx = bf.ReadFileSafe(bw)
								if type(bx) == "string" then
									local by = bx:match("^%s*(.-)%s*$")
									if by and #by > 0 then
										return by, bt
									end
								end
							end
							return nil, _F
						end
					end
					aE.ExecutorBridge = bf
					local bh = {}
					do
						local bi = "KatalystHub/rejoin_spot.json"
						function bh.TrimString(bj)
							if type(bj) ~= "string" then
								return ""
							end
							local bk = bj:gsub("[%c]", "")
							return bk:match("^%s*(.-)%s*$") or ""
						end
						function bh.HexToColor3(bj)
							local bk = _ts(bj or ""):gsub("#", ""):gsub("%s+", "")
							local r = _tn(bk:sub(1, 2), 16) or 255
							local g = _tn(bk:sub(3, 4), 16) or 255
							local b = _tn(bk:sub(5, 6), 16) or 255
							return _cr(r, g, b)
						end
						function bh.SerializeColorTable(bj)
							local bk = {}
							if type(bj) ~= "table" then
								return bk
							end
							for k, v in _pr(bj) do
								if _tf(v) == "Color3" then
									bk[k] = { v.R, v.G, v.B }
								end
							end
							return bk
						end
						function bh.FormatDuration(bj, bk)
							local n = _mx(0, _mf(_tn(bj) or 0))
							local bl = _mf(n / 3600)
							local bm = _mf((n % 3600) / 60)
							local bn = n % 60
							if bk then
								if bl > 0 then
									return _sf("%dh %02dm", bl, bm)
								end
								return _sf("%dm %02ds", bm, bn)
							end
							if bl > 0 then
								return _sf("%dh %dm up", bl, bm)
							elseif bm > 0 then
								return _sf("%dm up", bm)
							end
							return _sf("%ds up", n)
						end
						function bh.FormatValuePreview(bj)
							local bk = _tf(bj)
							if bk == "Instance" then
								return bh.GetInstancePath(bj, game)
							elseif bk == "function" then
								return "<function>"
							elseif bk == "string" then
								local s = _ts(bj)
								if #s > 80 then
									s = s:sub(1, 80) .. "..."
								end
								return '"' .. s .. '"'
							elseif bk == "table" then
								local bl = 0
								for _ in _pr(bj) do
									bl += 1
								end
								return _sf("<table:%d>", bl)
							end
							local s = _ts(bj)
							if #s > 60 then
								s = s:sub(1, 60) .. "..."
							end
							return s
						end
						function bh.SanitizePlayerNames(bj)
							local bk = _ts(bj or "")
							if not aM then
								return bk
							end
							for _, bl in _ip(aM:GetPlayers()) do
								local bm = (bl == a3) and "me" or "a player"
								for _, bn in _ip({ bl.Name, bl.DisplayName }) do
									if type(bn) == "string" and #bn >= 3 then
										local bo = bn:gsub("[%(%)%.%%%+%-%*%?%[%]%^%$]", "%%%0")
										bk = bk:gsub(bo, bm)
									end
								end
							end
							return bk
						end
						function bh.NormalizeSet(bj)
							if type(bj) ~= "table" then
								if bj ~= nil then
									return { [bj] = _T }
								end
								return {}
							end
							local bk = {}
							for k, v in _pr(bj) do
								if type(k) == "number" then
									if v ~= nil then
										bk[v] = _T
									end
								elseif v then
									bk[k] = _T
								end
							end
							return bk
						end
						function bh.GetInstancePath(bj, bk)
							local bl = {}
							local bm = bj
							local bn = 0
							while _tf(bm) == "Instance" and bm ~= bk and bm ~= game and bn < 64 do
								_tin(bl, 1, bm.Name .. ":" .. bm.ClassName)
								bm = bm.Parent
								bn += 1
							end
							return _tcc(bl, "/")
						end
						function bh.GetCleanPath(bj)
							local bk = {}
							local bl = bj
							local bm = 0
							while _tf(bl) == "Instance" and bl ~= game and bm < 64 do
								_tin(bk, 1, bl.Name)
								bl = bl.Parent
								bm += 1
							end
							return _tcc(bk, ".")
						end
						function bh.FindChildOfClassNamed(bj, bk, bl)
							if _tf(bj) ~= "Instance" then
								return nil
							end
							for _, bm in _ip(bj:GetChildren()) do
								if bm:IsA(bk) and bm.Name == bl then
									return bm
								end
							end
							return nil
						end
						function bh.CollectChildrenSummary(bj, bk)
							local bl = {}
							if _tf(bj) ~= "Instance" then
								return bl
							end
							for _, bm in _ip(bj:GetChildren()) do
								local bn = type(bk) == "function" and bk(bm) or bm.ClassName
								if bn then
									_tin(bl, bm.Name .. "=" .. _ts(bn))
								end
							end
							return bl
						end
						function bh.CollectAttributesSummary(bj, bk)
							local bl = {}
							if _tf(bj) ~= "Instance" then
								return bl
							end
							local ok, bm = _pc(function()
								return bj:GetAttributes()
							end)
							if not ok or type(bm) ~= "table" then
								return bl
							end
							for k, v in _pr(bm) do
								_tin(bl, _ts(k) .. "=" .. _ts(v):sub(1, 40))
							end
							table.sort(bl)
							local bn = _tn(bk) or 12
							while #bl > bn do
								_trm(bl)
							end
							return bl
						end
						function bh.GetPositionOf(bj)
							if _tf(bj) == "Vector3" then
								return bj
							elseif _tf(bj) == "CFrame" then
								return bj.Position
							elseif _tf(bj) == "Instance" then
								if bj:IsA("BasePart") then
									return bj.Position
								elseif bj:IsA("Model") then
									local bk = bj.PrimaryPart
										or a8(bj, "HumanoidRootPart", _F)
										or a_(bj, "BasePart", _T)
									if bk then
										return bk.Position
									end
									local ok, cf = _pc(function()
										return bj:GetPivot()
									end)
									if ok and _tf(cf) == "CFrame" then
										return cf.Position
									end
								elseif bj:IsA("Attachment") then
									return bj.WorldPosition
								elseif bj:IsA("Player") and bj.Character then
									return bh.GetPositionOf(bj.Character)
								end
							end
							return nil
						end
						function bh.ResolveTargets(bj)
							if type(bj) == "string" then
								local bk = {}
								local bl = _slw(bj)
								for _, bm in _ip(workspace:GetDescendants()) do
									if _slw(bm.Name):find(bl, 1, _T) then
										_tin(bk, bm)
									end
								end
								return bk
							elseif _tf(bj) == "Instance" then
								return bj:GetChildren()
							elseif type(bj) == "table" then
								return bj
							end
							return {}
						end
						function bh.FindNearestEntity(bj, bk)
							local bl = ba()
							if not bl then
								return nil, nil
							end
							local bm = _tn(bk) or math.huge
							local bn = nil
							local bo = a7()
							for _, bq in _ip(bh.ResolveTargets(bj)) do
								if _tf(bq) == "Instance" then
									local br = bo and (bq == bo or bq:IsDescendantOf(bo))
									if not br then
										local bs = a9(bq, "Humanoid")
										local bt = (not bs) or (bs.Health > 0)
										if bt then
											local bu = bh.GetPositionOf(bq)
											if bu then
												local bw = (bu - bl.Position).Magnitude
												if bw < bm then
													bm = bw
													bn = bq
												end
											end
										end
									end
								end
							end
							if bn then
								return bn, bm
							end
							return nil, nil
						end
						function bh.TeleportToPosition(bj, bk)
							local bl = ba()
							local bm = bh.GetPositionOf(bj)
							if not bl or not bm then
								return _F
							end
							local bn = _tf(bk) == "Vector3" and bk or _vn(0, 3, 0)
							local bo = bl.CFrame.Rotation
							bl.CFrame = _cf(bm + bn) * bo
							bl.AssemblyLinearVelocity = _V3.zero
							return _T
						end
						function bh.ResolveAssetUri(bj, bk)
							if type(bj) == "number" then
								return "rbxassetid://" .. _ts(bj)
							end
							if type(bj) == "string" then
								if bj:find("rbxassetid://", 1, _T) then
									return bj
								end
								if _tn(bj) then
									return "rbxassetid://" .. bj
								end
								if type(bk) == "table" then
									for _, bl in _ip(bk) do
										if type(bl) == "table" and bl[bj] then
											return "rbxassetid://" .. _ts(bl[bj])
										end
									end
								end
							end
							return ""
						end
						function bh.ResolveTargetPlayerRootAndHead(bj)
							if not aM then
								return nil, nil
							end
							local bk = type(bj) == "string" and bj or aH.TargetPlayer
							if type(bk) ~= "string" or #bk == 0 or bk == "--" or bk == "-- None --" then
								return nil, nil
							end
							local bl = aE.findPlayerByName and aE.findPlayerByName(bk) or a8(aM, bk, _F)
							if not bl or bl == a3 then
								return nil, nil
							end
							local bm = bl.Character
							if not bm then
								return nil, nil
							end
							return a8(bm, "HumanoidRootPart", _F), a8(bm, "Head", _F)
						end
						function bh.GetPlayerListFormatted(bj)
							local bk = {}
							if not aM then
								return bk
							end
							for _, bl in _ip(aM:GetPlayers()) do
								if not bj or bl ~= a3 then
									local bm = (bl.DisplayName ~= bl.Name) and (" (@" .. bl.Name .. ")") or ""
									_tin(bk, bl.DisplayName .. bm)
								end
							end
							table.sort(bk)
							return bk
						end
						function bh.JoinServerByLinkOrId(bj)
							local bk = bh.TrimString(bj)
							if #bk == 0 then
								a6("Server", "Enter a server link or JobId first", 3, "Error")
								return _F
							end
							local bl = bk:match("gameInstanceId=([%x%-]+)")
							if not bl then
								bl = bk:match("^%s*(%x+%-%x+%-%x+%-%x+%-%x+)%s*$")
							end
							if not bl then
								a6("Server", "That isn't a valid server link or JobId", 3, "Error")
								return _F
							end
							local bm = _tn(bk:match("placeId=(%d+)")) or _tn(bk:match("/games/(%d+)")) or game.PlaceId
							if aR and a3 then
								local ok, bn = _pc(function()
									aR:TeleportToPlaceInstance(bm, bl, a3)
								end)
								if not ok then
									a6("Server", "Teleport failed: " .. _ts(bn), 4, "Error")
									return _F
								end
								return _T
							end
							return _F
						end
						function bh.SaveRejoinSpot()
							local bj = ba()
							if not bj then
								return _F
							end
							local bk = { place = game.PlaceId, at = os.time(), cf = { bj.CFrame:GetComponents() } }
							return bf.WriteJsonTable(bi, bk)
						end
						function bh.TryRestoreRejoinSpot()
							local bj = bf.ReadJsonTable(bi)
							if
								type(bj) ~= "table"
								or _tn(bj.place) ~= game.PlaceId
								or type(bj.cf) ~= "table"
								or #bj.cf < 12
							then
								return _F
							end
							local bk = os.time() - (_tn(bj.at) or 0)
							bf.DeleteFileSafe(bi)
							if bk > 180 then
								return _F
							end
							local bl = ba()
							if not bl and a3 then
								local bm = a3.Character or a3.CharacterAdded:Wait()
								bl = bm and bm:WaitForChild("HumanoidRootPart", 8)
							end
							if bl then
								local bm = bj.cf
								local ok, cf = _pc(_CF.new, table.unpack(bm, 1, 12))
								if ok and _tf(cf) == "CFrame" then
									_tkw(0.2)
									bl.CFrame = cf
									a6("Rejoin", "Restored saved spot", 3, "Info")
									return _T
								end
							end
							return _F
						end
						function bh.RejoinSameSpot()
							local bj = bh.SaveRejoinSpot()
							if not bj then
								a6("Rejoin", "Could not save position (no file API or character)", 3, "Info")
							else
								a6("Rejoin", "Spot saved, rejoining server...", 3, "Info")
							end
							if aR and a3 then
								aJ("RejoinSameSpot", function()
									aR:TeleportToPlaceInstance(game.PlaceId, game.JobId, a3)
								end)
							end
						end
					end
					aE.UtilExt = bh
					local bi = {
						Cache = { ByPath = {}, ByName = {}, All = {}, LastScan = 0 },
						TrafficLog = {},
						MaxTrafficLog = 250,
						BlockedRemotes = {},
						CaptureEnabled = _F,
					}
					do
						local bj = {
							RemoteEvent = _T,
							UnreliableRemoteEvent = _T,
							RemoteFunction = _T,
							BindableEvent = _T,
							BindableFunction = _T,
						}
						local function bk()
							local bl = {}
							if aU then
								_tin(bl, aU)
							end
							_tin(bl, workspace)
							if aZ then
								_tin(bl, aZ)
							end
							if a0 then
								_tin(bl, a0)
							end
							if aP then
								_tin(bl, aP)
							end
							if a3 then
								local pg = a9(a3, "PlayerGui")
								if pg then
									_tin(bl, pg)
								end
								local bp = a9(a3, "Backpack")
								if bp then
									_tin(bl, bp)
								end
								local bm = a7()
								if bm then
									_tin(bl, bm)
								end
							end
							return bl
						end
						function bi.ScanRemotes(bl)
							local bm = {}
							local bn = {}
							local bo = {}
							local bq = {}
							local br = type(bl) == "table" and bl or bk()
							for _, bs in _ip(br) do
								if _tf(bs) == "Instance" then
									local ok, bt = _pc(function()
										return bs:GetDescendants()
									end)
									if ok and type(bt) == "table" then
										for _, bu in _ip(bt) do
											if _tf(bu) == "Instance" and bj[bu.ClassName] and not bq[bu] then
												bq[bu] = _T
												local bw = bh.GetCleanPath(bu)
												local bx =
													{ Instance = bu, Name = bu.Name, ClassName = bu.ClassName, Path = bw }
												bm[bw] = bu
												bn[bu.Name] = bn[bu.Name] or {}
												_tin(bn[bu.Name], bu)
												_tin(bo, bx)
											end
										end
									end
								end
							end
							table.sort(bo, function(a, b)
								return a.Path < b.Path
							end)
							bi.Cache.ByPath = bm
							bi.Cache.ByName = bn
							bi.Cache.All = bo
							bi.Cache.LastScan = os.clock()
							return bo
						end
						local function bl()
							if bi.Cache.LastScan == 0 or (os.clock() - bi.Cache.LastScan) > 15 then
								bi.ScanRemotes()
							end
						end
						function bi.ResolveRemote(bm, bn)
							if _tf(bm) == "Instance" then
								if bj[bm.ClassName] then
									if not bn or bm:IsA(bn) then
										return bm
									end
								end
								return nil
							end
							if type(bm) ~= "string" or #bm == 0 then
								return nil
							end
							bl()
							local bo = bi.Cache.ByPath[bm]
							if bo and bo.Parent then
								if not bn or bo:IsA(bn) then
									return bo
								end
							end
							local bq = bi.Cache.ByName[bm]
							if type(bq) == "table" then
								for _, br in _ip(bq) do
									if br and br.Parent and (not bn or br:IsA(bn)) then
										return br
									end
								end
							end
							local br = _slw(bm)
							for _, bs in _ip(bi.Cache.All) do
								local bt = bs.Instance
								if bt and bt.Parent and (not bn or bt:IsA(bn)) then
									if _slw(bs.Name) == br or _slw(bs.Path):find(br, 1, _T) then
										return bt
									end
								end
							end
							return nil
						end
						function bi.ResolveAllRemotes(bm, bn)
							bl()
							local bo = {}
							local bq = type(bm) == "string" and _slw(bm) or nil
							for _, br in _ip(bi.Cache.All) do
								local bs = br.Instance
								if bs and bs.Parent then
									local bt = (not bn) or bs:IsA(bn)
									local bu = not bq
										or (#bq == 0)
										or _slw(br.Name):find(bq, 1, _T) ~= nil
										or _slw(br.Path):find(bq, 1, _T) ~= nil
									if bt and bu then
										_tin(bo, bs)
									end
								end
							end
							return bo
						end
						function bi.ListRemotes(bm, bn)
							bl()
							local bo = {}
							local bq = type(bn) == "string" and _slw(bn) or nil
							for _, br in _ip(bi.Cache.All) do
								if not bm or br.ClassName == bm then
									if not bq or #bq == 0 or _slw(br.Path):find(bq, 1, _T) then
										_tin(bo, br)
									end
								end
							end
							return bo
						end
						function bi.RecordTraffic(bm, bn, bo, bq)
							if not bi.CaptureEnabled and not aH.RemoteSpyEnabled then
								return
							end
							local br = {}
							local bs = bo and bo.n or 0
							for i = 1, _mn(bs, 8) do
								_tin(br, bh.FormatValuePreview(bo[i]))
							end
							if bs > 8 then
								_tin(br, _sf("...(+%d)", bs - 8))
							end
							local bt = {
								Time = os.clock(),
								Instance = bm,
								Name = _tf(bm) == "Instance" and bm.Name or _ts(bm),
								ClassName = _tf(bm) == "Instance" and bm.ClassName or "Unknown",
								Path = _tf(bm) == "Instance" and bh.GetCleanPath(bm) or _ts(bm),
								Method = _ts(bn or "Unknown"),
								Args = bo,
								ArgsPreview = _tcc(br, ", "),
								Blocked = bq == _T,
							}
							_tin(bi.TrafficLog, bt)
							while #bi.TrafficLog > bi.MaxTrafficLog do
								_trm(bi.TrafficLog, 1)
							end
						end
						function bi.SetTrafficCapture(bm)
							local bn = bm == _T
							bi.CaptureEnabled = bn
							aH.RemoteSpyEnabled = bn
						end
						function bi.GetTrafficLog()
							return bi.TrafficLog
						end
						function bi.ClearTrafficLog()
							table.clear(bi.TrafficLog)
						end
						function bi.BlockRemote(bm, bn)
							local bo = _tf(bm) == "Instance" and bh.GetCleanPath(bm) or _ts(bm or "")
							if #bo == 0 then
								return _F
							end
							if bn == _F then
								bi.BlockedRemotes[bo] = nil
								if _tf(bm) == "Instance" then
									bi.BlockedRemotes[bm] = nil
								end
							else
								bi.BlockedRemotes[bo] = _T
								if _tf(bm) == "Instance" then
									bi.BlockedRemotes[bm] = _T
								end
							end
							return _T
						end
						function bi.IsRemoteBlocked(bm)
							if _tf(bm) ~= "Instance" then
								return _F
							end
							if bi.BlockedRemotes[bm] then
								return _T
							end
							local bn = bh.GetCleanPath(bm)
							if bi.BlockedRemotes[bn] or bi.BlockedRemotes[bm.Name] then
								return _T
							end
							return _F
						end
						function bi.FireRemote(bm, ...)
							local bn = bi.ResolveRemote(bm, "RemoteEvent")
								or bi.ResolveRemote(bm, "UnreliableRemoteEvent")
							if not bn then
								return _F, "remote not found: " .. _ts(bm)
							end
							local bo = table.pack(...)
							local ok, bq = _pc(function()
								bn:FireServer(table.unpack(bo, 1, bo.n))
							end)
							bi.RecordTraffic(bn, "FireServer(KatalystHub)", bo, _F)
							return ok, bq
						end
						function bi.InvokeRemote(bm, ...)
							local bn = bi.ResolveRemote(bm, "RemoteFunction")
							if not bn then
								return _F, "remotefunction not found: " .. _ts(bm)
							end
							local bo = table.pack(...)
							local bq = table.pack(_pc(function()
								return bn:InvokeServer(table.unpack(bo, 1, bo.n))
							end))
							bi.RecordTraffic(bn, "InvokeServer(KatalystHub)", bo, _F)
							if bq[1] then
								return _T, table.unpack(bq, 2, bq.n)
							end
							return _F, bq[2]
						end
						function bi.FireBindable(bm, ...)
							local bn = bi.ResolveRemote(bm, "BindableEvent") or bi.ResolveRemote(bm, "BindableFunction")
							if not bn then
								return _F, "bindable not found: " .. _ts(bm)
							end
							local bo = table.pack(...)
							if bn:IsA("BindableEvent") then
								return _pc(function()
									bn:Fire(table.unpack(bo, 1, bo.n))
								end)
							else
								return _pc(function()
									return bn:Invoke(table.unpack(bo, 1, bo.n))
								end)
							end
						end
						function bi.FireBatch(bm, ...)
							local bn = type(bm) == "table" and bm or bi.ResolveAllRemotes(bm)
							local bo = 0
							local bq = table.pack(...)
							for _, br in _ip(bn) do
								local ok = bi.FireRemote(br, table.unpack(bq, 1, bq.n))
								if ok then
									bo += 1
								end
							end
							return bo
						end
						function bi.ReplayLogEntry(bm)
							local bn = bi.TrafficLog[bm]
							if not bn or _tf(bn.Instance) ~= "Instance" or not bn.Instance.Parent then
								return _F, "invalid or stale log entry"
							end
							local bo = bn.Args or { n = 0 }
							if bn.Instance:IsA("RemoteFunction") then
								return bi.InvokeRemote(bn.Instance, table.unpack(bo, 1, bo.n))
							end
							return bi.FireRemote(bn.Instance, table.unpack(bo, 1, bo.n))
						end
						function bi.DispatchChat(bm)
							if type(bm) ~= "string" or #bm == 0 then
								return _F
							end
							if aT then
								local bn = a8(aT, "TextChannels", _F)
								local bo = bn and a8(bn, "RBXGeneral", _F)
								if bo and type(bo.SendAsync) == "function" then
									local ok = _pc(function()
										bo:SendAsync(bm)
									end)
									if ok then
										return _T
									end
								end
							end
							if aU then
								local bn = a8(aU, "DefaultChatSystemChatEvents", _F)
								local bo = bn and a8(bn, "SayMessageRequest", _F)
								if bo and bo:IsA("RemoteEvent") then
									local ok = _pc(function()
										bo:FireServer(bm, "All")
									end)
									if ok then
										return _T
									end
								end
							end
							return _F
						end
						function bi.TouchPart(bm, bn)
							local bo = ba()
							if not bo or _tf(bm) ~= "Instance" then
								return _F
							end
							local bq = bm:IsA("BasePart") and bm or a_(bm, "BasePart", _T)
							if not bq or not bq.Parent then
								return _F
							end
							local br = bf.GetAPI()
							if type(br.firetouchinterest) == "function" then
								local bs = _pc(br.firetouchinterest, bo, bq, 0)
								_tkw(_tn(bn) or 0.03)
								local bt = _pc(br.firetouchinterest, bo, bq, 1)
								return bs and bt
							end
							local bs = bo.CFrame
							local bt = _pc(function()
								bo.CFrame = bq.CFrame
							end)
							_tkw(_tn(bn) or 0.05)
							_pc(function()
								bo.CFrame = bs
							end)
							return bt
						end
						function bi.FirePrompt(bm)
							if _tf(bm) ~= "Instance" then
								return _F
							end
							local bn = bm:IsA("ProximityPrompt") and bm or a_(bm, "ProximityPrompt", _T)
							if not bn or not bn.Parent then
								return _F
							end
							local bo = bf.GetAPI()
							if type(bo.fireproximityprompt) == "function" then
								local ok = _pc(bo.fireproximityprompt, bn)
								if ok then
									return _T
								end
							end
							local bq = _pc(function()
								local br = bn.HoldDuration
								bn.HoldDuration = 0
								bn:InputHoldBegin()
								_tkw(0.02)
								bn:InputHoldEnd()
								bn.HoldDuration = br
							end)
							return bq
						end
						function bi.ClickDetector(bm, bn, bo)
							if _tf(bm) ~= "Instance" then
								return _F
							end
							local bq = bm:IsA("ClickDetector") and bm or a_(bm, "ClickDetector", _T)
							if not bq or not bq.Parent then
								return _F
							end
							local br = bf.GetAPI()
							if type(br.fireclickdetector) == "function" then
								local ok = _pc(br.fireclickdetector, bq, _tn(bn) or 0, bo == _T)
								if ok then
									return _T
								end
							end
							local bs = bo and bq.RightMouseClick or bq.MouseClick
							if type(br.firesignal) == "function" then
								local ok = _pc(br.firesignal, bs, a3)
								if ok then
									return _T
								end
							end
							return _F
						end
						function bi.FireSignalConnections(bm, ...)
							if not bm then
								return _F
							end
							local bn = bf.GetAPI()
							local bo = table.pack(...)
							if type(bn.firesignal) == "function" then
								local ok = _pc(function()
									bn.firesignal(bm, table.unpack(bo, 1, bo.n))
								end)
								if ok then
									return _T
								end
							end
							if type(bn.getconnections) == "function" then
								local ok, bq = _pc(bn.getconnections, bm)
								if ok and type(bq) == "table" then
									local br = 0
									for _, bs in _ip(bq) do
										if bs and type(bs.Fire) == "function" then
											_pc(function()
												bs:Fire(table.unpack(bo, 1, bo.n))
											end)
											br += 1
										elseif bs and type(bs.Function) == "function" then
											_pc(bs.Function, table.unpack(bo, 1, bo.n))
											br += 1
										end
									end
									return br > 0
								end
							end
							return _F
						end
						function bi.ExportRemoteMap()
							bl()
							local bm = {}
							for _, bn in _ip(bi.Cache.All) do
								_tin(bm, _sf("[%s] %s", bn.ClassName, bn.Path))
							end
							return _tcc(bm, "\n")
						end
						_tin(S.UnloadHooks, function()
							bi.CaptureEnabled = _F
							table.clear(bi.BlockedRemotes)
							table.clear(bi.TrafficLog)
						end)
					end
					aE.RemotesExt = bi
					local bj = {
						Installed = { Namecall = _F, KickFunction = _F, Require = _F, ErrorSuppress = _F },
						Stats = {
							KicksBlocked = 0,
							RemotesLogged = 0,
							RemotesBlocked = 0,
							ConnectionsDisabled = 0,
							RequireCalls = 0,
							GCPatched = 0,
						},
						DisabledConnections = {},
						RequireOverrides = {},
						RequireCache = {},
						PatchedUpvalues = {},
						PatchedConstants = {},
					}
					do
						local bk = nil
						local bl = nil
						local bm = nil
						local bn = bf.GetAPI()
						function bj.InstallNamecallHook()
							if bj.Installed.Namecall then
								return _T
							end
							if type(bn.hookmetamethod) ~= "function" or type(bn.getnamecallmethod) ~= "function" then
								return _F, "hookmetamethod or getnamecallmethod unavailable"
							end
							local bo = type(bn.newcclosure) == "function" and bn.newcclosure
								or function(f)
									return f
								end
							local bq = type(bn.checkcaller) == "function" and bn.checkcaller
								or function()
									return _F
								end
							local ok, br = _pc(function()
								return bn.hookmetamethod(
									game,
									"__namecall",
									bo(function(self, ...)
										local bs = bn.getnamecallmethod()
										local bt = bq()
										if aH.AntiKick and a3 and self == a3 and not bt then
											if _ts(bs):lower() == "kick" then
												bj.Stats.KicksBlocked += 1
												return nil
											end
										end
										if _tf(self) == "Instance" and (bs == "FireServer" or bs == "InvokeServer") then
											if
												self:IsA("RemoteEvent")
												or self:IsA("UnreliableRemoteEvent")
												or self:IsA("RemoteFunction")
											then
												local bu = (not bt) and bi.IsRemoteBlocked(self)
												if aH.RemoteSpyEnabled or bi.CaptureEnabled then
													bj.Stats.RemotesLogged += 1
													local bw = table.pack(...)
													bi.RecordTraffic(self, bs, bw, bu)
												end
												if bu then
													bj.Stats.RemotesBlocked += 1
													return nil
												end
											end
										end
										if bk then
											return bk(self, ...)
										end
										return nil
									end)
								)
							end)
							if ok and type(br) == "function" then
								bk = br
								bj.Installed.Namecall = _T
								return _T
							end
							return _F, _ts(br)
						end
						function bj.UninstallNamecallHook()
							if not bj.Installed.Namecall or not bk then
								return _F
							end
							if type(bn.hookmetamethod) == "function" then
								_pc(bn.hookmetamethod, game, "__namecall", bk)
							end
							bk = nil
							bj.Installed.Namecall = _F
							return _T
						end
						function bj.InstallKickFunctionHook()
							if bj.Installed.KickFunction then
								return _T
							end
							if type(bn.hookfunction) ~= "function" or not a3 then
								return _F
							end
							local bo = type(bn.newcclosure) == "function" and bn.newcclosure
								or function(f)
									return f
								end
							local bq = type(bn.checkcaller) == "function" and bn.checkcaller
								or function()
									return _F
								end
							local br = a3.Kick
							if type(br) ~= "function" then
								return _F
							end
							local ok, bs = _pc(function()
								return bn.hookfunction(
									br,
									bo(function(self, ...)
										if aH.AntiKick and self == a3 and not bq() then
											bj.Stats.KicksBlocked += 1
											return nil
										end
										if bl then
											return bl(self, ...)
										end
										return nil
									end)
								)
							end)
							if ok and type(bs) == "function" then
								bl = bs
								bj.Installed.KickFunction = _T
								return _T
							end
							return _F
						end
						function bj.UninstallKickFunctionHook()
							if not bj.Installed.KickFunction or not bl then
								return _F
							end
							if type(bn.hookfunction) == "function" and a3 and type(a3.Kick) == "function" then
								_pc(bn.hookfunction, a3.Kick, bl)
							end
							bl = nil
							bj.Installed.KickFunction = _F
							return _T
						end
						function bj.SetAntiKick(bo)
							aH.AntiKick = bo == _T
							if aH.AntiKick then
								local bq = bj.InstallNamecallHook()
								local br = bj.InstallKickFunctionHook()
								if not bq and not br then
									aH.AntiKick = _F
									a6("Anti Kick", "Your executor can't block kicks", 4, "Error")
									return _F
								end
								return _T
							end
							return _T
						end
						function bj.DisableSignalConnections(bo, bq)
							if not bo or type(bn.getconnections) ~= "function" then
								return 0
							end
							local br = _ts(bq or "default")
							bj.DisabledConnections[br] = bj.DisabledConnections[br] or {}
							local bs = bj.DisabledConnections[br]
							local ok, bt = _pc(bn.getconnections, bo)
							if not ok or type(bt) ~= "table" then
								return 0
							end
							local bu = 0
							for _, bw in _ip(bt) do
								if bw and type(bw.Disable) == "function" then
									local bx = (bw.Enabled == nil) or (bw.Enabled == _T)
									if bx then
										local by = _pc(function()
											bw:Disable()
										end)
										if by then
											_tin(bs, bw)
											bu += 1
											bj.Stats.ConnectionsDisabled += 1
										end
									end
								end
							end
							return bu
						end
						function bj.RestoreSignalConnections(bo)
							local bq = _ts(bo or "default")
							local br = bj.DisabledConnections[bq]
							if type(br) ~= "table" then
								return 0
							end
							local bs = 0
							for _, bt in _ip(br) do
								if bt and type(bt.Enable) == "function" then
									local ok = _pc(function()
										bt:Enable()
									end)
									if ok then
										bs += 1
									end
								end
							end
							bj.DisabledConnections[bq] = nil
							return bs
						end
						function bj.RestoreAllConnections()
							local bo = 0
							local bq = {}
							for k in _pr(bj.DisabledConnections) do
								_tin(bq, k)
							end
							for _, k in _ip(bq) do
								bo += bj.RestoreSignalConnections(k)
							end
							return bo
						end
						function bj.SuppressErrorConnections(bo)
							local bq = bo == _T
							aH.SuppressErrors = bq
							bj.Installed.ErrorSuppress = bq
							if bq then
								local br = 0
								if aX and aX.Error then
									br += bj.DisableSignalConnections(aX.Error, "ScriptContextError")
								end
								if aY and aY.MessageOut then
									br += bj.DisableSignalConnections(aY.MessageOut, "LogServiceMessageOut")
								end
								if aV and aV.ErrorMessageChanged then
									br += bj.DisableSignalConnections(aV.ErrorMessageChanged, "GuiErrorChanged")
								end
								return br
							else
								local br = 0
								br += bj.RestoreSignalConnections("ScriptContextError")
								br += bj.RestoreSignalConnections("LogServiceMessageOut")
								br += bj.RestoreSignalConnections("GuiErrorChanged")
								return br
							end
						end
						function bj.DisableIdleConnections()
							if not a3 or not a3.Idled then
								return 0
							end
							return bj.DisableSignalConnections(a3.Idled, "LocalPlayerIdled")
						end
						function bj.InspectConnections(bo)
							local bq = {}
							if not bo or type(bn.getconnections) ~= "function" then
								return bq
							end
							local ok, br = _pc(bn.getconnections, bo)
							if not ok or type(br) ~= "table" then
								return bq
							end
							for bs, bt in _ip(br) do
								local bu = "unknown"
								if bt and type(bt.Function) == "function" and type(bn.getinfo) == "function" then
									local bw, bx = _pc(bn.getinfo, bt.Function)
									if bw and type(bx) == "table" then
										bu = _ts(bx.name or bx.short_src or "closure")
									end
								end
								_tin(
									bq,
									{
										Index = bs,
										Enabled = bt and bt.Enabled,
										ForeignState = bt and bt.ForeignState,
										FunctionName = bu,
									}
								)
							end
							return bq
						end
						function bj.SafeRequire(bo, bq)
							if _tf(bo) ~= "Instance" or not bo:IsA("ModuleScript") then
								return _F, "expected ModuleScript"
							end
							local br = bj.RequireOverrides[bo] or bj.RequireOverrides[bo.Name]
							if type(br) == "function" then
								bj.Stats.RequireCalls += 1
								return _pc(br, bo)
							end
							local bs = nil
							if
								bq ~= _F
								and type(bn.getthreadidentity) == "function"
								and type(bn.setthreadidentity) == "function"
							then
								local bt, bu = _pc(bn.getthreadidentity)
								if bt and type(bu) == "number" then
									bs = bu
								end
								_pc(bn.setthreadidentity, 8)
							end
							bj.Stats.RequireCalls += 1
							local ok, bt = _pc(require, bo)
							if bs ~= nil and type(bn.setthreadidentity) == "function" then
								_pc(bn.setthreadidentity, bs)
							end
							if ok then
								bj.RequireCache[bo] = bt
							end
							return ok, bt
						end
						function bj.RegisterRequireOverride(bo, bq)
							if type(bq) == "function" then
								bj.RequireOverrides[bo] = bq
							else
								bj.RequireOverrides[bo] = nil
							end
						end
						function bj.InstallRequireHook()
							if bj.Installed.Require then
								return _T
							end
							local bo = _rg(_G, "require") or require
							if type(bn.hookfunction) ~= "function" or type(bo) ~= "function" then
								return _F
							end
							local bq = type(bn.checkcaller) == "function" and bn.checkcaller
								or function()
									return _F
								end
							local ok, br = _pc(function()
								return bn.hookfunction(bo, function(bs, ...)
									bj.Stats.RequireCalls += 1
									if _tf(bs) == "Instance" and not bq() then
										local bt = bj.RequireOverrides[bs] or bj.RequireOverrides[bs.Name]
										if type(bt) == "function" then
											return bt(bs, ...)
										end
									end
									if bm then
										return bm(bs, ...)
									end
									return nil
								end)
							end)
							if ok and type(br) == "function" then
								bm = br
								bj.Installed.Require = _T
								return _T
							end
							return _F
						end
						function bj.UninstallRequireHook()
							if not bj.Installed.Require or not bm then
								return _F
							end
							local bo = _rg(_G, "require") or require
							if type(bn.hookfunction) == "function" and type(bo) == "function" then
								_pc(bn.hookfunction, bo, bm)
							end
							bm = nil
							bj.Installed.Require = _F
							return _T
						end
						function bj.ScanGC(bo, bq)
							local br = {}
							if type(bn.getgc) ~= "function" then
								return br
							end
							local ok, bs = _pc(bn.getgc, bq == _T)
							if not ok or type(bs) ~= "table" then
								return br
							end
							for _, bt in _ip(bs) do
								if type(bo) ~= "function" or bo(bt) then
									_tin(br, bt)
								end
							end
							return br
						end
						function bj.FindClosuresByConstant(bo, bq)
							local br = {}
							if type(bn.getgc) ~= "function" or type(bn.getconstants) ~= "function" then
								return br
							end
							local ok, bs = _pc(bn.getgc, _F)
							if not ok or type(bs) ~= "table" then
								return br
							end
							local bt = type(bq) == "string" and _slw(bq) or nil
							for _, bu in _ip(bs) do
								if
									type(bu) == "function" and (type(bn.islclosure) ~= "function" or bn.islclosure(bu))
								then
									local bw = _T
									if bt and #bt > 0 and type(bn.getinfo) == "function" then
										local bx, by = _pc(bn.getinfo, bu)
										local bz = bx and type(by) == "table" and _ts(by.name or "") or ""
										bw = _slw(bz):find(bt, 1, _T) ~= nil
									end
									if bw then
										local bx, by = _pc(bn.getconstants, bu)
										if bx and type(by) == "table" then
											for bz, bA in _pr(by) do
												if bA == bo then
													_tin(br, { Function = bu, ConstantIndex = bz, Value = bA })
													break
												end
											end
										end
									end
								end
							end
							return br
						end
						function bj.FindClosuresByUpvalue(bo, bq)
							local br = {}
							if type(bn.getgc) ~= "function" or type(bn.getupvalues) ~= "function" then
								return br
							end
							local ok, bs = _pc(bn.getgc, _F)
							if not ok or type(bs) ~= "table" then
								return br
							end
							local bt = type(bq) == "string" and _slw(bq) or nil
							for _, bu in _ip(bs) do
								if
									type(bu) == "function" and (type(bn.islclosure) ~= "function" or bn.islclosure(bu))
								then
									local bw = _T
									if bt and #bt > 0 and type(bn.getinfo) == "function" then
										local bx, by = _pc(bn.getinfo, bu)
										local bz = bx and type(by) == "table" and _ts(by.name or "") or ""
										bw = _slw(bz):find(bt, 1, _T) ~= nil
									end
									if bw then
										local bx, by = _pc(bn.getupvalues, bu)
										if bx and type(by) == "table" then
											for bz, bA in _pr(by) do
												if bA == bo or (type(bA) == "table" and bA[bo] ~= nil) then
													_tin(br, { Function = bu, UpvalueIndex = bz, Value = bA })
													break
												end
											end
										end
									end
								end
							end
							return br
						end
						function bj.PatchUpvalue(fn, bo, bq)
							if
								type(fn) ~= "function"
								or type(bn.getupvalue) ~= "function"
								or type(bn.setupvalue) ~= "function"
							then
								return _F
							end
							local br, bs = _pc(bn.getupvalue, fn, bo)
							if not br then
								return _F
							end
							local bt = _pc(bn.setupvalue, fn, bo, bq)
							if bt then
								_tin(bj.PatchedUpvalues, { Function = fn, Index = bo, Original = bs })
								bj.Stats.GCPatched += 1
								return _T
							end
							return _F
						end
						function bj.PatchConstant(fn, bo, bq)
							if
								type(fn) ~= "function"
								or type(bn.getconstant) ~= "function"
								or type(bn.setconstant) ~= "function"
							then
								return _F
							end
							local br, bs = _pc(bn.getconstant, fn, bo)
							if not br then
								return _F
							end
							local bt = _pc(bn.setconstant, fn, bo, bq)
							if bt then
								_tin(bj.PatchedConstants, { Function = fn, Index = bo, Original = bs })
								bj.Stats.GCPatched += 1
								return _T
							end
							return _F
						end
						function bj.RestoreAllPatches()
							local bo = 0
							if type(bn.setupvalue) == "function" then
								for i = #bj.PatchedUpvalues, 1, -1 do
									local bq = bj.PatchedUpvalues[i]
									if _pc(bn.setupvalue, bq.Function, bq.Index, bq.Original) then
										bo += 1
									end
								end
							end
							table.clear(bj.PatchedUpvalues)
							if type(bn.setconstant) == "function" then
								for i = #bj.PatchedConstants, 1, -1 do
									local bq = bj.PatchedConstants[i]
									if _pc(bn.setconstant, bq.Function, bq.Index, bq.Original) then
										bo += 1
									end
								end
							end
							table.clear(bj.PatchedConstants)
							return bo
						end
						function bj.SetQueueOnTeleport(bo)
							if type(bo) ~= "string" or #bo == 0 then
								return _F
							end
							if type(bn.queue_on_teleport) == "function" then
								local ok = _pc(bn.queue_on_teleport, bo)
								return ok
							end
							return _F
						end
						function bj.ClearTeleportQueue()
							if type(bn.clear_teleport_queue) == "function" then
								local ok = _pc(bn.clear_teleport_queue)
								return ok
							end
							return _F
						end
						function bj.AttachChatCommandListener(bo, bq)
							aK("ChatCommandListener")
							if not a3 or not a3.Chatted or type(bq) ~= "function" then
								return nil
							end
							local br = type(bo) == "string" and bo or ";"
							local ok, bs = _pc(function()
								return a3.Chatted:Connect(function(bt)
									if S.Unloaded or type(bt) ~= "string" then
										return
									end
									if bt:sub(1, #br) == br then
										local bu = bt:sub(#br + 1)
										local bw, bx = bu:match("^(%S+)%s*(.*)$")
										if bw then
											aJ("ChatCommand:" .. bw, bq, _slw(bw), bx or "", bt)
										end
									end
								end)
							end)
							if ok and bs then
								aI.ChatCommandListener = bs
								return bs
							end
							return nil
						end
						function bj.AttachGuiErrorWatcher(bo)
							aK("GuiErrorWatcher")
							if not aV or not aV.ErrorMessageChanged or type(bo) ~= "function" then
								return nil
							end
							local ok, bq = _pc(function()
								return aV.ErrorMessageChanged:Connect(function(br)
									if S.Unloaded then
										return
									end
									aJ("GuiErrorWatcher", bo, _ts(br or ""))
								end)
							end)
							if ok and bq then
								aI.GuiErrorWatcher = bq
								return bq
							end
							return nil
						end
						function bj.GetHooksStatus()
							return {
								Installed = bj.Installed,
								Stats = bj.Stats,
								DisabledBuckets = (function()
									local n = 0
									for _ in _pr(bj.DisabledConnections) do
										n += 1
									end
									return n
								end)(),
							}
						end
						_tin(S.UnloadHooks, function()
							aH.AntiKick = _F
							aH.RemoteSpyEnabled = _F
							aH.SuppressErrors = _F
							bj.RestoreAllPatches()
							bj.RestoreAllConnections()
							bj.UninstallRequireHook()
							bj.UninstallKickFunctionHook()
							bj.UninstallNamecallHook()
							aK("ChatCommandListener")
							aK("GuiErrorWatcher")
						end)
					end
					aE.HooksExt = bj
					local bk = {
						SavedScale = _sm({}, { __mode = "k" }),
						AirWalkPart = nil,
						LastSitTick = 0,
						LastWaterTick = 0,
						OriginalWalkSpeed = nil,
						OriginalAnchored = nil,
						OutfitPresets = {
							{ Name = "Tung Tung Sahur", Id = 144713363604198 },
							{ Name = "IShowSpeed", Id = 168172198202002 },
							{ Name = "SpongeBob", Id = 202718690054997 },
							{ Name = "Patrick", Id = 226771926641501 },
							{ Name = "Iron Man", Id = 223717938271418 },
							{ Name = "Spider-Man", Id = 24062303475423 },
							{ Name = "Monkey", Id = 163469843310033 },
							{ Name = "Ronaldo", Id = 153743446819771 },
							{ Name = "Sun Man", Id = 191207971903334 },
							{ Name = "Skeleton", Id = 15021396217542 },
							{ Name = "Anime Girl", Id = 159462235373875 },
						},
						R15ToR6Map = {
							Head = "Head",
							UpperTorso = "Torso",
							LowerTorso = "Torso",
							LeftUpperArm = "Left Arm",
							LeftLowerArm = "Left Arm",
							LeftHand = "Left Arm",
							RightUpperArm = "Right Arm",
							RightLowerArm = "Right Arm",
							RightHand = "Right Arm",
							LeftUpperLeg = "Left Leg",
							LeftLowerLeg = "Left Leg",
							LeftFoot = "Left Leg",
							RightUpperLeg = "Right Leg",
							RightLowerLeg = "Right Leg",
							RightFoot = "Right Leg",
						},
					}
					do
						if aH.SpeedMode == nil then
							aH.SpeedMode = "WalkSpeed"
						end
						if aH.CFrameSpeed == nil then
							aH.CFrameSpeed = 50
						end
						if aH.NoSlowdown == nil then
							aH.NoSlowdown = _F
						end
						if aH.FlyMode == nil then
							aH.FlyMode = "BodyVelocity"
						end
						if aH.AirWalk == nil then
							aH.AirWalk = _F
						end
						if aH.AirWalkOffset == nil then
							aH.AirWalkOffset = 3.1
						end
						if aH.SpiderClimb == nil then
							aH.SpiderClimb = _F
						end
						if aH.SpiderSpeed == nil then
							aH.SpiderSpeed = 35
						end
						if aH.AutoStrafe == nil then
							aH.AutoStrafe = _F
						end
						if aH.WalkOnWater == nil then
							aH.WalkOnWater = _F
						end
						if aH.SpinEnabled == nil then
							aH.SpinEnabled = _F
						end
						if aH.SpinSpeed == nil then
							aH.SpinSpeed = 6
						end
						if aH.FreezeCharacter == nil then
							aH.FreezeCharacter = _F
						end
						if aH.ForceSit == nil then
							aH.ForceSit = _F
						end
						if aH.FullInvisible == nil then
							aH.FullInvisible = _F
						end
						if aH.CharacterScaleEnabled == nil then
							aH.CharacterScaleEnabled = _F
						end
						if aH.CharacterScale == nil then
							aH.CharacterScale = 1.5
						end
						if aH.BigHeadEnabled == nil then
							aH.BigHeadEnabled = _F
						end
						if aH.AntiKick == nil then
							aH.AntiKick = _F
						end
						if aH.RemoteSpyEnabled == nil then
							aH.RemoteSpyEnabled = _F
						end
						if aH.SuppressErrors == nil then
							aH.SuppressErrors = _F
						end
						if aH.ServerLinkInput == nil then
							aH.ServerLinkInput = ""
						end
						local bl = {
							Enum.HumanoidStateType.Ragdoll,
							Enum.HumanoidStateType.FallingDown,
							Enum.HumanoidStateType.Physics,
						}
						local function bm(bn, bo)
							local bq = _V3.zero
							if aO then
								if aO:IsKeyDown(Enum.KeyCode.W) and bo then
									bq += bo.CFrame.LookVector
								end
								if aO:IsKeyDown(Enum.KeyCode.S) and bo then
									bq -= bo.CFrame.LookVector
								end
								if aO:IsKeyDown(Enum.KeyCode.A) and bo then
									bq -= bo.CFrame.RightVector
								end
								if aO:IsKeyDown(Enum.KeyCode.D) and bo then
									bq += bo.CFrame.RightVector
								end
								if aO:IsKeyDown(Enum.KeyCode.Space) or aO:IsKeyDown(Enum.KeyCode.E) then
									bq += _vn(0, 1, 0)
								end
								if aO:IsKeyDown(Enum.KeyCode.LeftShift) or aO:IsKeyDown(Enum.KeyCode.Q) then
									bq -= _vn(0, 1, 0)
								end
							end
							if bq.Magnitude < 0.01 and bn and bn.MoveDirection.Magnitude > 0.05 then
								bq = bn.MoveDirection
							end
							return bq
						end
						function bk.DestroyFlyConstraints()
							local bn = ba()
							if bn then
								for _, bo in _ip({ "_KH_FlyBV", "_KH_FlyBG", "_KH_FlyLV", "_KH_FlyAtt" }) do
									local bq = a8(bn, bo, _F)
									if bq then
										_pc(function()
											bq:Destroy()
										end)
									end
								end
							end
							local bo = bc()
							if bo then
								_pc(function()
									bo.PlatformStand = _F
								end)
							end
						end
						function bk.DestroyAirWalkPart()
							if bk.AirWalkPart then
								_pc(function()
									bk.AirWalkPart:Destroy()
								end)
								bk.AirWalkPart = nil
							end
						end
						function bk.SetFullInvisible(bn)
							local bo = bn == _T
							aH.FullInvisible = bo
							local bq = a7()
							if not bq then
								return _F
							end
							for _, br in _ip(bq:GetDescendants()) do
								if br:IsA("BasePart") or br:IsA("Decal") then
									if bo then
										if br:GetAttribute("_ztrans") == nil then
											_pc(function()
												br:SetAttribute("_ztrans", br.Transparency)
											end)
										end
										_pc(function()
											br.Transparency = 1
										end)
									else
										local bs = br:GetAttribute("_ztrans")
										if bs ~= nil then
											_pc(function()
												br.Transparency = bs
												br:SetAttribute("_ztrans", nil)
											end)
										end
									end
								end
							end
							return _T
						end
						function bk.SetCharacterScale(bn, bo, bq)
							local br = bc()
							if not br then
								if bn then
									a6("Scale", "You don't have a character right now", 3, "Error")
								end
								return _F
							end
							if bq ~= nil then
								aH.BigHeadEnabled = bq == _T
								local bs = a8(br, "HeadScale", _F)
								if not bs or not bs:IsA("NumberValue") then
									if aH.BigHeadEnabled then
										aH.BigHeadEnabled = _F
										a6("Big Head", "No HeadScale found (R6 avatar)", 3, "Error")
									end
									return _F
								end
								local bt = bk.SavedScale[br] or {}
								bk.SavedScale[br] = bt
								if bt.HeadScale == nil then
									bt.HeadScale = bs.Value
								end
								bs.Value = aH.BigHeadEnabled and 3 or bt.HeadScale
								return _T
							end
							aH.CharacterScaleEnabled = bn == _T
							local bs = _mc(_tn(bo or aH.CharacterScale) or 1.5, 0.25, 8)
							local bt = { "BodyDepthScale", "BodyWidthScale", "BodyHeightScale", "HeadScale" }
							local bu = _F
							local bw = bk.SavedScale[br] or {}
							bk.SavedScale[br] = bw
							for _, bx in _ip(bt) do
								local nv = a8(br, bx, _F)
								if nv and nv:IsA("NumberValue") then
									bu = _T
									if bw[bx] == nil then
										bw[bx] = nv.Value
									end
									if aH.CharacterScaleEnabled then
										if bx == "HeadScale" and aH.BigHeadEnabled then
											nv.Value = _mx(3, bs)
										else
											nv.Value = bs
										end
									else
										nv.Value = bw[bx]
									end
								end
							end
							if not bu and aH.CharacterScaleEnabled then
								aH.CharacterScaleEnabled = _F
								a6("Scale", "Avatar does not support NumberValue scaling (R6)", 3, "Error")
								return _F
							end
							return bu
						end
						function bk.SetFreeze(bn)
							local bo = bn == _T
							aH.FreezeCharacter = bo
							local bq = ba()
							if not bq then
								return _F
							end
							if bo then
								if bk.OriginalAnchored == nil then
									bk.OriginalAnchored = bq.Anchored
								end
								bq.Anchored = _T
								bq.AssemblyLinearVelocity = _V3.zero
								bq.AssemblyAngularVelocity = _V3.zero
							else
								bq.Anchored = bk.OriginalAnchored == _T
								bk.OriginalAnchored = nil
							end
							return _T
						end
						function bk.LaunchUp(bn)
							local bo = ba()
							if not bo then
								a6("Character", "You don't have a character right now", 3, "Error")
								return _F
							end
							local bq = _tn(bn) or 1400
							bo.AssemblyLinearVelocity = _vn(math.random(-30, 30), bq, math.random(-30, 30))
							return _T
						end
						function bk.SetFallStatesEnabled(bn)
							local bo = bc()
							if not bo then
								return _F
							end
							for _, st in _ip(bl) do
								_pc(bo.SetStateEnabled, bo, st, bn == _T)
							end
							return _T
						end
						function bk.RecoverCharacter()
							local bn = bc()
							local bo = ba()
							if not bn or not bo then
								a6("Character", "No character found", 3, "Error")
								return _F
							end
							bk.SetFallStatesEnabled(_T)
							bn.PlatformStand = _F
							bn.Sit = _F
							_pc(function()
								bn:ChangeState(Enum.HumanoidStateType.GettingUp)
							end)
							bo.AssemblyLinearVelocity = _V3.zero
							bo.AssemblyAngularVelocity = _V3.zero
							return _T
						end
						function bk.ResetPhysics()
							local bn = a7()
							local bo = ba()
							if not bn or not bo then
								a6("Physics", "No character found", 3, "Error")
								return _F
							end
							for _, bq in _ip(bn:GetDescendants()) do
								if bq:IsA("BasePart") then
									_pc(function()
										bq.CustomPhysicalProperties = PhysicalProperties.new(0.7, 0.3, 0.5)
										bq.Massless = _F
									end)
								end
							end
							bo.AssemblyLinearVelocity = _V3.zero
							bo.AssemblyAngularVelocity = _V3.zero
							a6("Physics", "Character physical properties reset", 2.5, "Info")
							return _T
						end
						function bk.ApplyOutfitById(bn)
							local bo = _tn(bn)
							local bq = bc()
							if not bo or not bq or not aM then
								a6("Morph", "Invalid outfit ID or missing humanoid", 3, "Error")
								return _F
							end
							local ok, br = _pc(function()
								return aM:GetHumanoidDescriptionFromOutfitId(bo)
							end)
							if ok and _tf(br) == "Instance" then
								local bs = _pc(function()
									bq:ApplyDescription(br)
								end)
								if bs then
									a6("Morph", "Applied outfit " .. _ts(bo), 3, "Info")
									return _T
								end
							end
							a6("Morph", "Couldn't load that character", 3, "Error")
							return _F
						end
						_tin(S.StepHooks, {
							name = "MoveExt_MovementStep",
							fn = function(dt)
								local bn = _mn(_tn(dt) or 0.016, 0.1)
								local bo = ba()
								local bq = bc()
								if not bo or not bq then
									bk.DestroyAirWalkPart()
									return
								end
								if aH.NoSlowdown and not aH.WalkSpeedToggle then
									if bq.WalkSpeed < 16 then
										bq.WalkSpeed = 16
									end
								end
								if aH.FreezeCharacter then
									bo.Anchored = _T
									bo.AssemblyLinearVelocity = _V3.zero
									bo.AssemblyAngularVelocity = _V3.zero
									return
								end
								local br = _ts(aH.SpeedMode or "WalkSpeed")
								local bs = bq.MoveDirection
								if aH.WalkSpeedToggle and br ~= "WalkSpeed" and bs.Magnitude > 0.05 then
									local bt = _tn(aH.CFrameSpeed) or _tn(aH.WalkSpeed) or 50
									if br == "CFrame" then
										bo.CFrame = bo.CFrame + (bs.Unit * _mx(0, bt - bq.WalkSpeed) * bn)
									elseif br == "Velocity" then
										local bu = bo.AssemblyLinearVelocity
										bo.AssemblyLinearVelocity = _vn(bs.Unit.X * bt, bu.Y, bs.Unit.Z * bt)
									elseif br == "Hybrid" then
										local bu = bo.AssemblyLinearVelocity
										bo.AssemblyLinearVelocity =
											_vn(bs.Unit.X * (bt * 0.65), bu.Y, bs.Unit.Z * (bt * 0.65))
										bo.CFrame = bo.CFrame + (bs.Unit * (bt * 0.35) * bn)
									end
								end
								if
									aH.AutoStrafe
									and bq.FloorMaterial == Enum.Material.Air
									and bs.Magnitude > 0.05
									and not aH.FlyEnabled
								then
									local bt = bo.AssemblyLinearVelocity
									local bu = _mx(_v2(bt.X, bt.Z).Magnitude, bq.WalkSpeed)
									bo.AssemblyLinearVelocity = _vn(bs.Unit.X * bu, bt.Y, bs.Unit.Z * bu)
								end
								if aH.AirWalk and not aH.FlyEnabled then
									local bt = bk.AirWalkPart
									if not bt or not bt.Parent then
										bt = _iw("Part")
										bt.Name = "_KH_AirWalkPart"
										bt.Anchored = _T
										bt.CanCollide = _T
										bt.Transparency = 1
										bt.Size = _vn(8, 1, 8)
										bt.Parent = workspace
										bk.AirWalkPart = bt
									end
									local bu = _tn(aH.AirWalkOffset) or 3.1
									if aO and aO:IsKeyDown(Enum.KeyCode.LeftControl) then
										bu += 3.5
									end
									local bw = bo.Position
									bt.CFrame = _cf(bw.X, bw.Y - bu, bw.Z)
								else
									bk.DestroyAirWalkPart()
								end
								if aH.SpiderClimb and not aH.FlyEnabled then
									local bt = (bs.Magnitude > 0.05) and bs.Unit or bo.CFrame.LookVector
									local bu = _RP.new()
									bu.FilterType = Enum.RaycastFilterType.Exclude
									bu.FilterDescendantsInstances = { a7() }
									local bw = workspace:Raycast(bo.Position, bt * 3.2, bu)
									if bw and _ma(bw.Normal.Y) < 0.45 then
										local bx = _tn(aH.SpiderSpeed) or 35
										local by = bo.AssemblyLinearVelocity
										bo.AssemblyLinearVelocity = _vn(by.X, bx, by.Z)
									end
								end
								if aH.WalkOnWater and not aH.FlyEnabled then
									local bt = os.clock()
									if bt - bk.LastWaterTick >= 0.05 then
										bk.LastWaterTick = bt
										if bq:GetState() == Enum.HumanoidStateType.Swimming then
											local bu = bo.AssemblyLinearVelocity
											bo.AssemblyLinearVelocity = _vn(bu.X, _mx(12, bu.Y), bu.Z)
										end
									end
								end
								if aH.SpinEnabled then
									local bt = _tn(aH.SpinSpeed) or 6
									local bu = _mr(bt * 360 * bn)
									bo.CFrame = bo.CFrame * _ca(0, bu, 0)
								end
								if aH.ForceSit then
									local bt = os.clock()
									if bt - bk.LastSitTick >= 0.25 then
										bk.LastSitTick = bt
										if not bq.Sit then
											bq.Sit = _T
										end
									end
								end
							end,
						})
						_tin(S.RenderHooks, {
							name = "MoveExt_FlyOverrideRender",
							fn = function(dt)
								if not aH.FlyEnabled then
									return
								end
								local bn = _ts(aH.FlyMode or "BodyVelocity")
								if bn == "BodyVelocity" then
									return
								end
								local bo = ba()
								local bq = bc()
								local br = be()
								if not bo or not bq or not br then
									return
								end
								local bs = a8(bo, "_KH_FlyBV", _F)
								if bs then
									bs:Destroy()
								end
								local bt = a8(bo, "_KH_FlyBG", _F)
								if bt then
									bt:Destroy()
								end
								local bu = _mn(_tn(dt) or 0.016, 0.1)
								local bw = bm(bq, br)
								local bx = _tn(aH.FlySpeed) or 65
								bq.PlatformStand = _T
								if bn == "CFrame" then
									bo.AssemblyLinearVelocity = _V3.zero
									bo.AssemblyAngularVelocity = _V3.zero
									local by = br.CFrame.Rotation
									local bz = bo.Position + (bw.Magnitude > 0 and (bw.Unit * bx * bu) or _V3.zero)
									bo.CFrame = _cf(bz) * by
								elseif bn == "LinearVelocity" then
									local by = a8(bo, "_KH_FlyAtt", _F)
									if not by then
										by = _iw("Attachment")
										by.Name = "_KH_FlyAtt"
										by.Parent = bo
									end
									local lv = a8(bo, "_KH_FlyLV", _F)
									if not lv then
										lv = _iw("LinearVelocity")
										lv.Name = "_KH_FlyLV"
										lv.Attachment0 = by
										lv.MaxForce = 9e9
										lv.RelativeTo = Enum.ActuatorRelativeTo.World
										lv.Parent = bo
									end
									lv.VectorVelocity = bw.Magnitude > 0 and (bw.Unit * bx) or _V3.zero
									bo.CFrame = _cf(bo.Position) * br.CFrame.Rotation
								end
							end,
						})
						if a3 and a3.CharacterAdded then
							aK("MoveExt_CharAdded")
							aI.MoveExt_CharAdded = a3.CharacterAdded:Connect(function()
								_tkw(0.25)
								if S.Unloaded then
									return
								end
								if aH.FullInvisible then
									bk.SetFullInvisible(_T)
								end
								if aH.CharacterScaleEnabled then
									bk.SetCharacterScale(_T, aH.CharacterScale)
								elseif aH.BigHeadEnabled then
									bk.SetCharacterScale(_T, nil, _T)
								end
							end)
						end
						_tin(S.UnloadHooks, function()
							aH.AirWalk = _F
							aH.SpiderClimb = _F
							aH.SpinEnabled = _F
							aH.FreezeCharacter = _F
							aH.ForceSit = _F
							aH.FullInvisible = _F
							aH.CharacterScaleEnabled = _F
							aH.BigHeadEnabled = _F
							aH.WalkOnWater = _F
							aH.AutoStrafe = _F
							aH.NoSlowdown = _F
							aK("MoveExt_CharAdded")
							bk.DestroyFlyConstraints()
							bk.DestroyAirWalkPart()
							bk.SetFullInvisible(_F)
							bk.SetFreeze(_F)
							bk.SetCharacterScale(_F, 1)
							bk.SetCharacterScale(_F, nil, _F)
							bk.SetFallStatesEnabled(_T)
						end)
					end
					aE.MoveExt = bk
					do
						local bl = aG.MovementTab
						local bm = aG.SafetyTab
						local bn = aG.ServerTab
						if bl and type(bl.AddGroupbox) == "function" then
							local bo = bl:AddGroupbox("Advanced Movement", "zap")
							if not a4("SpeedMode") then
								bo:AddDropdown("SpeedMode", {
									Text = "Speed Mode",
									Description = "Choose WalkSpeed, CFrame, Velocity, or Hybrid stepping",
									Values = { "WalkSpeed", "CFrame", "Velocity", "Hybrid" },
									Default = aH.SpeedMode or "WalkSpeed",
									Callback = function(bq)
										aH.SpeedMode = _ts(bq or "WalkSpeed")
									end,
								})
							end
							if not a4("CFrameSpeed") then
								bo:AddSlider("CFrameSpeed", {
									Text = "CFrame / Velocity Speed",
									Description = "Horizontal step speed used by CFrame, Velocity, and Hybrid modes",
									Default = aH.CFrameSpeed or 50,
									Min = 10,
									Max = 300,
									Decimals = 0,
									Callback = function(bq)
										aH.CFrameSpeed = _tn(bq) or 50
									end,
								})
							end
							if not a4("NoSlowdown") then
								bo:AddToggle("NoSlowdown", {
									Text = "No Slowdown",
									Description = "Prevents game scripts from dropping WalkSpeed below 16",
									Default = _F,
									Callback = function(bq)
										aH.NoSlowdown = bq == _T
									end,
								})
							end
							if not a4("FlyMode") then
								bo:AddDropdown("FlyMode", {
									Text = "Fly Mode",
									Description = "Physics constraint or CFrame flight engine",
									Values = { "BodyVelocity", "CFrame", "LinearVelocity" },
									Default = aH.FlyMode or "BodyVelocity",
									Callback = function(bq)
										aH.FlyMode = _ts(bq or "BodyVelocity")
										bk.DestroyFlyConstraints()
									end,
								})
							end
							if not a4("AirWalk") then
								bo:AddToggle("AirWalk", {
									Text = "Air Walk",
									Description = "Walk in mid-air on an invisible local platform (Ctrl to descend)",
									Default = _F,
									Callback = function(bq)
										aH.AirWalk = bq == _T
										if not aH.AirWalk then
											bk.DestroyAirWalkPart()
										end
									end,
								})
							end
							if not a4("AirWalkOffset") then
								bo:AddSlider("AirWalkOffset", {
									Text = "Air Walk Offset",
									Default = aH.AirWalkOffset or 3.1,
									Min = 1.0,
									Max = 6.0,
									Decimals = 1,
									Callback = function(bq)
										aH.AirWalkOffset = _tn(bq) or 3.1
									end,
								})
							end
							if not a4("SpiderClimb") then
								bo:AddToggle("SpiderClimb", {
									Text = "Spider / Wall Climb",
									Description = "Climb up vertical walls by walking into them",
									Default = _F,
									Callback = function(bq)
										aH.SpiderClimb = bq == _T
									end,
								})
							end
							if not a4("SpiderSpeed") then
								bo:AddSlider("SpiderSpeed", {
									Text = "Climb Speed",
									Default = aH.SpiderSpeed or 35,
									Min = 10,
									Max = 120,
									Decimals = 0,
									Callback = function(bq)
										aH.SpiderSpeed = _tn(bq) or 35
									end,
								})
							end
							if not a4("AutoStrafe") then
								bo:AddToggle("AutoStrafe", {
									Text = "Air Auto-Strafe",
									Description = "Steers airborne velocity toward your movement direction",
									Default = _F,
									Callback = function(bq)
										aH.AutoStrafe = bq == _T
									end,
								})
							end
							if not a4("WalkOnWater") then
								bo:AddToggle("WalkOnWater", {
									Text = "Swim Boost / Surface",
									Description = "Pushes you up to the water surface while swimming",
									Default = _F,
									Callback = function(bq)
										aH.WalkOnWater = bq == _T
									end,
								})
							end
							local bq = bl:AddGroupbox("Character Modifiers", "user-cog")
							if not a4("SpinEnabled") then
								bq:AddToggle("SpinEnabled", {
									Text = "Spin Character",
									Description = "Continuously spins your character around the Y axis",
									Default = _F,
									Callback = function(br)
										aH.SpinEnabled = br == _T
									end,
								})
							end
							if not a4("SpinSpeed") then
								bq:AddSlider("SpinSpeed", {
									Text = "Spin Speed (RPS)",
									Default = aH.SpinSpeed or 6,
									Min = 1,
									Max = 25,
									Decimals = 0,
									Callback = function(br)
										aH.SpinSpeed = _tn(br) or 6
									end,
								})
							end
							if not a4("FreezeCharacter") then
								bq:AddToggle("FreezeCharacter", {
									Text = "Freeze Character",
									Description = "Anchors your HumanoidRootPart in place",
									Default = _F,
									Callback = function(br)
										bk.SetFreeze(br)
									end,
								})
							end
							if not a4("ForceSit") then
								bq:AddToggle("ForceSit", {
									Text = "Force Sit",
									Description = "Locks your character into the sitting state",
									Default = _F,
									Callback = function(br)
										aH.ForceSit = br == _T
										local bs = bc()
										if bs then
											bs.Sit = aH.ForceSit
										end
									end,
								})
							end
							if not a4("FullInvisible") then
								bq:AddToggle("FullInvisible", {
									Text = "Full Transparency (Local)",
									Description = "Sets local character Transparency to 1 and restores on disable",
									Default = _F,
									Callback = function(br)
										bk.SetFullInvisible(br)
									end,
								})
							end
							if not a4("CharacterScaleEnabled") then
								bq:AddToggle("CharacterScaleEnabled", {
									Text = "Custom Character Scale",
									Description = "Scales R15 body proportions (Head/Depth/Width/Height)",
									Default = _F,
									Callback = function(br)
										bk.SetCharacterScale(br, aH.CharacterScale)
									end,
								})
							end
							if not a4("CharacterScale") then
								bq:AddSlider("CharacterScale", {
									Text = "Scale Multiplier",
									Default = aH.CharacterScale or 1.5,
									Min = 0.5,
									Max = 5.0,
									Decimals = 2,
									Suffix = "x",
									Callback = function(br)
										aH.CharacterScale = _tn(br) or 1.5
										if aH.CharacterScaleEnabled then
											bk.SetCharacterScale(_T, aH.CharacterScale)
										end
									end,
								})
							end
							if not a4("BigHeadEnabled") then
								bq:AddToggle("BigHeadEnabled", {
									Text = "Big Head (R15)",
									Description = "Enlarges HeadScale on R15 avatars",
									Default = _F,
									Callback = function(br)
										bk.SetCharacterScale(_T, nil, br)
									end,
								})
							end
							if a5("MoveExt_LaunchUp") then
								bq:AddButton({
									Text = "Launch Upward",
									Description = "Applies an upward velocity impulse",
									Callback = function()
										bk.LaunchUp(1400)
									end,
								})
							end
							if a5("MoveExt_RecoverChar") then
								bq:AddButton({
									Text = "Recover / Unragdoll",
									Description = "Restores humanoid states and clears velocity",
									Callback = function()
										bk.RecoverCharacter()
									end,
								})
							end
							if a5("MoveExt_ResetPhysics") then
								bq:AddButton({
									Text = "Reset Physical Properties",
									Description = "Restores default density/friction and zeroes velocity",
									Callback = function()
										bk.ResetPhysics()
									end,
								})
							end
						end
						if bm and type(bm.AddGroupbox) == "function" then
							local bo = bm:AddGroupbox("Hooks & Remote Guard", "shield-alert")
							if not a4("AntiKick") then
								bo:AddToggle("AntiKick", {
									Text = "Anti Kick",
									Description = "Blocks client-side LocalPlayer:Kick() calls via __namecall & hookfunction",
									Default = _F,
									Callback = function(bq)
										bj.SetAntiKick(bq)
									end,
								})
							end
							if not a4("SuppressErrors") then
								bo:AddToggle("SuppressErrors", {
									Text = "Suppress Error Signals",
									Description = "Disables ScriptContext.Error / LogService.MessageOut connections",
									Default = _F,
									Callback = function(bq)
										local br = bj.SuppressErrorConnections(bq)
										a6(
											"Error Guard",
											(bq and "Disabled " or "Restored ") .. _ts(br) .. " connections",
											3,
											"Info"
										)
									end,
								})
							end
							if not a4("RemoteSpyEnabled") then
								bo:AddToggle("RemoteSpyEnabled", {
									Text = "Remote Traffic Logger",
									Description = "Logs outgoing FireServer / InvokeServer calls to RemotesExt.TrafficLog",
									Default = _F,
									Callback = function(bq)
										local br = bq == _T
										bi.SetTrafficCapture(br)
										if br then
											local ok, bs = bj.InstallNamecallHook()
											if not ok then
												bi.SetTrafficCapture(_F)
												a6("Remote Spy", "Hook unavailable: " .. _ts(bs), 3, "Error")
											end
										end
									end,
								})
							end
							if a5("RemotesExt_ScanRemotes") then
								bo:AddButton({
									Text = "Scan Game Remotes",
									Description = "Indexes all RemoteEvent/RemoteFunction/Bindable instances",
									Callback = function()
										local bq = bi.ScanRemotes()
										a6("Remotes", _sf("Indexed %d remotes/bindables", #bq), 3, "Info")
									end,
								})
							end
							if a5("RemotesExt_ClearLog") then
								bo:AddButton({
									Text = "Clear Remote Log",
									Description = "Clears captured remote traffic entries",
									Callback = function()
										bi.ClearTrafficLog()
										a6("Remote Log", "Cleared traffic buffer", 2.5, "Info")
									end,
								})
							end
							if a5("HooksExt_DumpStats") then
								bo:AddButton({
									Text = "Hook Status Summary",
									Description = "Shows active hooks and blocked call counts",
									Callback = function()
										local st = bj.GetHooksStatus()
										local bq = _sf(
											"Namecall=%s | KicksBlocked=%d | Logged=%d | Blocked=%d",
											_ts(st.Installed.Namecall),
											st.Stats.KicksBlocked,
											st.Stats.RemotesLogged,
											st.Stats.RemotesBlocked
										)
										a6("Hooks", bq, 4, "Info")
									end,
								})
							end
						end
						if bn and type(bn.AddGroupbox) == "function" then
							local bo = bn:AddGroupbox("Session & Diagnostics", "terminal")
							if not a4("ServerLinkInput") then
								bo:AddInput("ServerLinkInput", {
									Text = "Server Link / JobId",
									Placeholder = "Paste roblox.com/games/start?... or JobId",
									Default = "",
									Callback = function(bq)
										aH.ServerLinkInput = _ts(bq or "")
									end,
								})
							end
							if a5("UtilExt_JoinServerLink") then
								bo:AddButton({
									Text = "Join Server Link",
									Description = "Parses a server link or JobId and teleports you in",
									Callback = function()
										bh.JoinServerByLinkOrId(aH.ServerLinkInput)
									end,
								})
							end
							if a5("UtilExt_RejoinSameSpot") then
								bo:AddButton({
									Text = "Rejoin Same Spot",
									Description = "Rejoins and puts you back here",
									Callback = function()
										bh.RejoinSameSpot()
									end,
								})
							end
							if a5("ExecutorBridge_Compat") then
								bo:AddButton({
									Text = "Check Executor Compatibility",
									Description = "Reports executor identity and supported API score",
									Callback = function()
										local bq = bf.ProbeCapabilities()
										a6(
											"Compatibility",
											_sf("%s: %d/%d (%d%%)", bq.Executor, bq.Passed, bq.Total, bq.Percent),
											4,
											"Info"
										)
									end,
								})
							end
						end
					end
				end
			end)()
			if type(aD) == "function" then
				aD(aC)
			end
		end
		do
			local aD = (function()
				return function(aE)
					if type(aE) ~= "table" then
						return
					end
					local aF = aE.Library
					local aG = aE.Window
					local aH = aE.Tabs or {}
					local S = aE.S
						or {
							Unloaded = _F,
							Connections = {},
							TempConnections = {},
							StepHooks = {},
							RenderHooks = {},
							UnloadHooks = {},
							State = {},
						}
					local aI = aE.State or S.State or {}
					local aJ = aE.Connections or S.Connections or {}
					local function aK(aL)
						if aE[aL] ~= nil then
							return aE[aL]
						end
						local ok, aM = _pc(game.GetService, game, aL)
						if ok then
							return aM
						end
						return nil
					end
					local aL = aK("Players")
					local aM = aK("RunService")
					local aN = aK("UserInputService")
					local aO = aK("TweenService")
					local aP = aK("HttpService")
					local aQ = aK("TeleportService")
					local aR = aK("ProximityPromptService")
					local aS = aK("VirtualUser")
					local aT = aK("TextChatService")
					local aU = aK("ReplicatedStorage")
					local aV = aK("GuiService")
					local aW = aK("MarketplaceService")
					local aX = aK("Stats")
					local aY = aK("CaptureService")
					local aZ = aE.LocalPlayer or (aL and aL.LocalPlayer)
					local a0 = aE.CLEAN_SLUG or "KatalystHub_Universal_Fallback"
					local a1 = aE.safeCall
						or function(a2, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, a3 = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:" .. _ts(a0) .. ":SafetyTargetExt] " .. _ts(a2) .. ": " .. _ts(a3))
							end
							return ok, a3
						end
					local a2 = aE.getFlag
						or function(a3, a4)
							if type(aI) == "table" and aI[a3] ~= nil then
								return aI[a3]
							end
							if aF and aF.Flags and aF.Flags[a3] ~= nil then
								return aF.Flags[a3]
							end
							local a5 = aF and aF.Options and aF.Options[a3]
							if type(a5) == "table" and a5.Value ~= nil then
								return a5.Value
							end
							local a6 = aF and aF.Toggles and aF.Toggles[a3]
							if type(a6) == "table" and a6.Value ~= nil then
								return a6.Value
							end
							return a4
						end
					local a3 = aE.clearConnection
						or function(a4)
							local a5 = aJ[a4]
							if a5 then
								if
									_tf(a5) == "RBXScriptConnection"
									or (type(a5) == "table" and type(a5.Disconnect) == "function")
								then
									_pc(function()
										a5:Disconnect()
									end)
								end
								aJ[a4] = nil
							end
						end
					local a4 = aE.getCharacter or function()
						return aZ and aZ.Character or nil
					end
					local a5 = aE.getRoot
						or function()
							local a6 = a4()
							return a6 and a6:FindFirstChild("HumanoidRootPart") or nil
						end
					local a6 = aE.getHumanoid
						or function()
							local a7 = a4()
							return a7 and a7:FindFirstChildOfClass("Humanoid") or nil
						end
					local a7 = aE.getPlayerNames
						or function(a8)
							local a9 = {}
							if not aL then
								return a9
							end
							for _, a_ in _ip(aL:GetPlayers()) do
								if a8 or a_ ~= aZ then
									_tin(a9, a_.Name)
								end
							end
							table.sort(a9)
							return a9
						end
					local a8 = aE.findPlayerByName
						or function(a9)
							if type(a9) ~= "string" or #a9 == 0 or not aL then
								return nil
							end
							local a_ = _slw(a9)
							for _, ba in _ip(aL:GetPlayers()) do
								if _slw(ba.Name) == a_ or _slw(ba.DisplayName) == a_ then
									return ba
								end
							end
							for _, ba in _ip(aL:GetPlayers()) do
								if _sfi(_slw(ba.Name), a_, 1, _T) or _sfi(_slw(ba.DisplayName), a_, 1, _T) then
									return ba
								end
							end
							return nil
						end
					local a9 = aE.setModelTransparency
						or function(a_, ba, bc)
							if not a_ then
								return
							end
							for _, bd in _ip(a_:GetDescendants()) do
								if bd:IsA("BasePart") or bd:IsA("Decal") then
									if ba then
										if bd:GetAttribute(bc) == nil then
											bd:SetAttribute(bc, bd.LocalTransparencyModifier)
										end
										bd.LocalTransparencyModifier = 1
									else
										local be = bd:GetAttribute(bc)
										if be ~= nil then
											bd.LocalTransparencyModifier = be
											bd:SetAttribute(bc, nil)
										end
									end
								end
							end
						end
					local function a_(ba)
						local bc = (type(getgenv) == "function" and getgenv)
							or (type(_G) == "table" and _rg(_G, "getgenv"))
						if type(bc) == "function" then
							local ok, bd = _pc(bc)
							if ok and type(bd) == "table" and type(bd[ba]) == "function" then
								return bd[ba]
							end
						end
						if type(getfenv) == "function" then
							local bd, be = _pc(getfenv, 0)
							if bd and type(be) == "table" and type(_rg(be, ba)) == "function" then
								return _rg(be, ba)
							end
						end
						local fn = type(_G) == "table" and _rg(_G, ba)
						if type(fn) == "function" then
							return fn
						end
						return nil
					end
					local function ba(bc)
						local bd = (type(getgenv) == "function" and getgenv)
							or (type(_G) == "table" and _rg(_G, "getgenv"))
						if type(bd) == "function" then
							local ok, be = _pc(bd)
							if ok and type(be) == "table" and type(be[bc]) == "table" then
								return be[bc]
							end
						end
						if type(getfenv) == "function" then
							local be, bf = _pc(getfenv, 0)
							if be and type(bf) == "table" and type(_rg(bf, bc)) == "table" then
								return _rg(bf, bc)
							end
						end
						local be = type(_G) == "table" and _rg(_G, bc)
						if type(be) == "table" then
							return be
						end
						return nil
					end
					local function bc()
						local bd = a_("request") or a_("http_request")
						if bd then
							return bd
						end
						local be = ba("syn")
						if be and type(be.request) == "function" then
							return be.request
						end
						local bf = ba("http")
						if bf and type(bf.request) == "function" then
							return bf.request
						end
						return nil
					end
					local bd = aH.SafetyTab or aE.SafetyTab
					local be = aH.TargetTab or aE.TargetTab
					local bf = aH.ServerTab or aE.ServerTab
					local bh = aE.SafetyTargetExt or {}
					aE.SafetyTargetExt = bh
					bh.UI = bh.UI or {}
					bh.Utils = bh.Utils or {}
					bh.Watchdogs = bh.Watchdogs or {}
					bh.Safety = bh.Safety or {}
					bh.Teleport = bh.Teleport or {}
					bh.Sandbox = bh.Sandbox or {}
					bh.Target = bh.Target or {}
					bh.Assistant = bh.Assistant or {}
					bh.Panels = bh.Panels or {}
					local bi = {}
					local bj = {
						Folder = "KatalystHub/Universal",
						RootFolder = "KatalystHub",
						CollapseFile = "KatalystHub/universal_cards.json",
						LayoutFile = "KatalystHub/universal_layout.json",
						AssetsFolder = "KatalystHub/assets",
						ScriptsFolder = "KatalystHub/Universal/scripts",
						ChatLogFile = "KatalystHub/Universal/chatlogs.txt",
						BugLogFile = "KatalystHub/Universal/bug_reports.json",
						SuggestionLogFile = "KatalystHub/Universal/suggestions.json",
						AnnouncementsFile = "KatalystHub/Universal/announcements_seen.json",
						UserThemeFile = "KatalystHub/Universal/user_themes.json",
						DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
						ApiBase = "",
						Version = "v3.27",
						SessionStartedAt = os.clock(),
						LastStaffScan = 0,
						LastProxCheck = 0,
						LastKillScan = 0,
						LastTargetStatsAt = 0,
						LastStatsTick = 0,
						LastHomeSync = 0,
						KickBlockedCount = 0,
						AntiKickInstalled = _F,
						OriginalNamecall = nil,
						OrbitAngle = 0,
						ClickTPTool = nil,
						StrippedAccessories = {},
						KillPartTouchCache = {},
						AntiFlingPartCache = {},
						HiddenMapCache = {},
						CustomCharLooks = {},
						CustomCharSaved = nil,
						CustomCharBusy = _F,
						AssistantBusy = _F,
						AssistantHistory = {},
						AssistantLastScript = "",
						AssistantTurn = 0,
						ChatHistory = {},
						AnnouncementsSeen = {},
						PendingGroupboxes = {},
						CompatibilityReport = nil,
						ProfileCache = nil,
						PlayerRosterLabels = {},
						SandboxRunning = _F,
						SandboxSpinAngle = 0,
					}
					bh.State = bj
					local function bk(bl, bm)
						if bi[bl] then
							_pc(function()
								bi[bl]:Disconnect()
							end)
							bi[bl] = nil
						end
						if bm then
							bi[bl] = bm
						end
						return bm
					end
					local function bl(bm)
						local bn = bi[bm]
						if bn then
							_pc(function()
								bn:Disconnect()
							end)
							bi[bm] = nil
						end
					end
					local function bm(bn, bo, bq, br)
						if aF and type(aF.Notify) == "function" then
							_pc(function()
								aF:Notify({
									Title = _ts(bn or "Katalyst"),
									Description = _ts(bo or ""),
									Time = _tn(bq) or 3,
									Type = br or "Info",
								})
							end)
						end
					end
					local function bn(bo, bq)
						aI[bo] = bq
						if aF and aF.Flags then
							aF.Flags[bo] = bq
						end
					end
					do
						local UI = bh.UI
						function UI.hasControl(bo)
							if type(bo) ~= "string" or #bo == 0 then
								return _F
							end
							local bq = aF and aF.Options and aF.Options[bo] ~= nil
							local br = aF and aF.Toggles and aF.Toggles[bo] ~= nil
							return bq or br
						end
						function UI.setControlValue(bo, bq, br)
							if type(bo) ~= "string" then
								return _F
							end
							bn(bo, bq)
							local bs = aF and aF.Options and aF.Options[bo]
							if not bs and aF and aF.Toggles then
								bs = aF.Toggles[bo]
							end
							if type(bs) == "table" and type(bs.SetValue) == "function" then
								_pc(function()
									bs:SetValue(bq, br)
								end)
								return _T
							end
							return _F
						end
						function UI.addToggleSafe(bo, bq, br)
							if not bo or type(bo.AddToggle) ~= "function" then
								return nil
							end
							if UI.hasControl(bq) then
								return aF.Options[bq] or (aF.Toggles and aF.Toggles[bq])
							end
							if aI[bq] == nil and br and br.Default ~= nil then
								aI[bq] = br.Default
							end
							local ok, bs = _pc(bo.AddToggle, bo, bq, br)
							if ok then
								return bs
							end
							return nil
						end
						function UI.addSliderSafe(bo, bq, br)
							if not bo or type(bo.AddSlider) ~= "function" then
								return nil
							end
							if UI.hasControl(bq) then
								return aF.Options[bq]
							end
							if aI[bq] == nil and br and br.Default ~= nil then
								aI[bq] = br.Default
							end
							local ok, bs = _pc(bo.AddSlider, bo, bq, br)
							if ok then
								return bs
							end
							return nil
						end
						function UI.addDropdownSafe(bo, bq, br)
							if not bo or type(bo.AddDropdown) ~= "function" then
								return nil
							end
							if UI.hasControl(bq) then
								return aF.Options[bq]
							end
							if aI[bq] == nil and br and br.Default ~= nil then
								aI[bq] = br.Default
							end
							local ok, bs = _pc(bo.AddDropdown, bo, bq, br)
							if ok then
								return bs
							end
							return nil
						end
						function UI.addInputSafe(bo, bq, br)
							if not bo or type(bo.AddInput) ~= "function" then
								return nil
							end
							if UI.hasControl(bq) then
								return aF.Options[bq]
							end
							if aI[bq] == nil and br and br.Default ~= nil then
								aI[bq] = br.Default
							end
							local ok, bs = _pc(bo.AddInput, bo, bq, br)
							if ok then
								return bs
							end
							return nil
						end
						function UI.addButtonSafe(bo, bq)
							if not bo or type(bo.AddButton) ~= "function" then
								return nil
							end
							local ok, br = _pc(bo.AddButton, bo, bq)
							if ok then
								return br
							end
							return nil
						end
						function UI.addLabelSafe(bo, bq, br)
							if not bo or type(bo.AddLabel) ~= "function" then
								return nil
							end
							local ok, bs = _pc(bo.AddLabel, bo, bq, br)
							if ok then
								return bs
							end
							return nil
						end
						function UI.ensureGroupbox(bo, bq, br)
							if not bo or type(bo.AddGroupbox) ~= "function" then
								return nil
							end
							if type(bo.Groupboxes) == "table" then
								for _, gb in _ip(bo.Groupboxes) do
									if type(gb) == "table" and gb.Name == bq then
										return gb
									end
								end
							end
							local ok, gb = _pc(bo.AddGroupbox, bo, bq, br)
							if ok then
								return gb
							end
							return nil
						end
						function UI.setOptionValues(bo, bq)
							local br = aF and aF.Options and aF.Options[bo]
							if type(br) == "table" and type(br.SetValues) == "function" then
								_pc(function()
									br:SetValues(bq)
								end)
								return _T
							end
							return _F
						end
					end
					do
						local bo = bh.Utils
						local function bq(br)
							return (_ts(br or ""):match("^%s*(.-)%s*$")) or ""
						end
						bo.trimString = bq
						function bo.maskName(br)
							local s = _ts(br or "")
							if #s <= 2 then
								return s
							end
							return _ssb(s, 1, 2) .. string.rep("*", #s - 2)
						end
						function bo.formatDuration(br)
							local n = _mx(0, _mf(_tn(br) or 0))
							if n < 60 then
								return _ts(n) .. "s"
							elseif n < 3600 then
								return _sf("%dm %02ds", _mf(n / 60), n % 60)
							end
							local bs = _mf(n / 3600)
							local bt = _mf((n % 3600) / 60)
							return _sf("%dh %02dm", bs, bt)
						end
						function bo.formatTierRemaining(br, bs, bt)
							if br ~= _T then
								return "Free"
							end
							local bu = _tn(bs)
							if not bu or bu == math.huge or bu <= 0 then
								return "Lifetime"
							end
							local bw = _mx(0, bu - os.time() - (_tn(bt) or 0))
							local bx = _mf(bw / 86400)
							if bx >= 1 then
								return _ts(bx) .. (bx == 1 and " day left" or " days left")
							end
							local by = _mx(1, _mf(bw / 3600))
							return _ts(by) .. (by == 1 and " hour left" or " hours left")
						end
						function bo.formatExecutorName()
							local br = a_("identifyexecutor") or a_("getexecutorname")
							if not br then
								return "Unknown"
							end
							local ok, bs, bt = _pc(br)
							if not ok or type(bs) ~= "string" then
								return "Unknown"
							end
							if bt and _ts(bt) ~= "" then
								return bs .. " " .. _ts(bt)
							end
							return bs
						end
						function bo.isR15(br)
							if _tf(br) ~= "Instance" then
								return _F
							end
							local bs = br:FindFirstChildOfClass("Humanoid")
							if not bs then
								return _F
							end
							return bs.RigType == Enum.HumanoidRigType.R15
						end
						function bo.getEquippedTool(br)
							if _tf(br) ~= "Instance" then
								return nil
							end
							for _, bs in _ip(br:GetChildren()) do
								if bs:IsA("Tool") then
									return bs
								end
							end
							return nil
						end
						function bo.resolvePosition(br)
							if _tf(br) == "Vector3" then
								return br
							elseif _tf(br) == "CFrame" then
								return br.Position
							elseif _tf(br) ~= "Instance" then
								return nil
							end
							local bs = br
							if bs:IsA("Player") then
								bs = bs.Character
								if not bs then
									return nil
								end
							end
							if bs:IsA("BasePart") then
								return bs.Position
							elseif bs:IsA("Model") then
								local ok, bt = _pc(bs.GetPivot, bs)
								if ok and _tf(bt) == "CFrame" then
									return bt.Position
								end
							elseif bs:IsA("Attachment") then
								return bs.WorldPosition
							end
							local bt = bs:FindFirstChildWhichIsA("BasePart", _T)
							if bt then
								return bt.Position
							end
							return nil
						end
						function bo.resolveCFrame(br)
							if _tf(br) == "CFrame" then
								return br
							elseif _tf(br) == "Vector3" then
								return _cf(br)
							elseif _tf(br) ~= "Instance" then
								return nil
							end
							local bs = br
							if bs:IsA("Player") then
								bs = bs.Character
								if not bs then
									return nil
								end
							end
							if bs:IsA("BasePart") then
								return bs.CFrame
							elseif bs:IsA("Model") then
								local bt = bs.PrimaryPart or bs:FindFirstChild("HumanoidRootPart")
								if bt and bt:IsA("BasePart") then
									return bt.CFrame
								end
								local ok, bu = _pc(bs.GetPivot, bs)
								if ok and _tf(bu) == "CFrame" then
									return bu
								end
							elseif bs:IsA("Attachment") then
								return bs.WorldCFrame
							end
							local bt = bs:FindFirstChildWhichIsA("BasePart", _T)
							if bt then
								return bt.CFrame
							end
							return nil
						end
						function bo.resolveInstancePath(br)
							if _tf(br) == "Instance" then
								return br
							end
							local bs = bq(br)
							if bs == "" then
								return nil
							end
							local bt = game
							local bu = 0
							for bw in string.gmatch(bs, "[^%./\\]+") do
								bu = bu + 1
								if bu == 1 and _slw(bw) == "game" then
									bt = game
								elseif bu == 1 and _slw(bw) == "workspace" then
									bt = workspace
								elseif bt then
									local bx = bt:FindFirstChild(bw)
									if not bx and bt == game then
										local ok, by = _pc(game.GetService, game, bw)
										if ok and by then
											bx = by
										end
									end
									bt = bx
								end
							end
							return bt
						end
						function bo.getNpcId(br)
							if _tf(br) ~= "Instance" then
								return nil
							end
							return br:GetAttribute("NPCID") or br:GetAttribute("npcId") or br:GetAttribute("Id")
						end
						function bo.serializeValue(br)
							if _tf(br) == "Color3" then
								return { __t = "Color3", r = br.R, g = br.G, b = br.B }
							elseif _tf(br) == "EnumItem" then
								return { __t = "Enum", v = _ts(br) }
							end
							return br
						end
						function bo.deserializeValue(br)
							if type(br) ~= "table" then
								return br
							end
							if br.__t == "Color3" then
								local r = _tn(br.r or br[1] or br["1"]) or 0
								local g = _tn(br.g or br[2] or br["2"]) or 0
								local b = _tn(br.b or br[3] or br["3"]) or 0
								return _cn(r, g, b)
							elseif br.__t == "Enum" and type(br.v) == "string" then
								local bs = {}
								for bt in string.gmatch(br.v, "[^%.]+") do
									_tin(bs, bt)
								end
								if #bs == 3 and bs[1] == "Enum" then
									local ok, bt = _pc(function()
										return Enum[bs[2]][bs[3]]
									end)
									if ok and _tf(bt) == "EnumItem" then
										return bt
									end
								end
							end
							return br
						end
						function bo.valuesEqual(a, b)
							if a == b then
								return _T
							end
							if type(a) == "table" and type(b) == "table" and aP then
								local br, j1 = _pc(aP.JSONEncode, aP, a)
								local bs, j2 = _pc(aP.JSONEncode, aP, b)
								if br and bs then
									return j1 == j2
								end
							end
							return _F
						end
						function bo.parseXYZ(br)
							local bs = {}
							for bt in string.gmatch(_ts(br or ""), "[%-%+%d%.]+") do
								local n = _tn(bt)
								if n then
									_tin(bs, n)
								end
							end
							if #bs >= 3 then
								return _vn(bs[1], bs[2], bs[3])
							end
							return nil
						end
						function bo.touchInstance(br)
							local bs = a_("firetouchinterest")
							local bt = a5()
							if not bt or not bs or _tf(br) ~= "Instance" then
								return _F
							end
							local bu = br:IsA("BasePart") and br or br:FindFirstChildWhichIsA("BasePart", _T)
							if not bu then
								return _F
							end
							_pc(bs, bt, bu, 0)
							_tkw()
							_pc(bs, bt, bu, 1)
							return _T
						end
						function bo.pointInGui(br, bs)
							if _tf(br) ~= "Instance" or not br:IsA("GuiObject") then
								return _F
							end
							local ap = br.AbsolutePosition
							local as = br.AbsoluteSize
							return bs.X >= ap.X and bs.X <= ap.X + as.X and bs.Y >= ap.Y and bs.Y <= ap.Y + as.Y
						end
						function bo.ensureFolders()
							local br = a_("makefolder")
							if not br then
								return _F
							end
							_pc(br, bj.RootFolder)
							_pc(br, bj.Folder)
							_pc(br, bj.AssetsFolder)
							_pc(br, bj.AssetsFolder .. "/fonts")
							_pc(br, bj.ScriptsFolder)
							_pc(br, bj.Folder .. "/configs")
							return _T
						end
						function bo.readJsonFile(br, bs)
							local bt = a_("readfile")
							local bu = a_("isfile")
							if not bt or not aP then
								return bs or {}
							end
							if bu then
								local bw, bx = _pc(bu, br)
								if not bw or not bx then
									return bs or {}
								end
							end
							local bw, bx = _pc(bt, br)
							if not bw or type(bx) ~= "string" or #bx == 0 then
								return bs or {}
							end
							local by, bz = _pc(aP.JSONDecode, aP, bx)
							if by and type(bz) == "table" then
								return bz
							end
							return bs or {}
						end
						function bo.writeJsonFile(br, bs)
							local bt = a_("writefile")
							if not bt or not aP then
								return _F
							end
							bo.ensureFolders()
							local bu, bw = _pc(aP.JSONEncode, aP, bs)
							if not bu or type(bw) ~= "string" then
								return _F
							end
							local bx = _pc(bt, br, bw)
							return bx
						end
					end
					do
						local bo = bh.Watchdogs
						local bq = {
							"admin",
							"moderator",
							"mod_",
							"_mod",
							"staff",
							"owner",
							"creator",
							"developer",
							"dev_",
							"anticheat",
							"anti_cheat",
							"antiexploit",
							"anti_exploit",
							"adonis",
							"hdadmin",
							"kohl",
							"basicadmin",
							"sentinel_ac",
						}
						local br = {
							"owner",
							"creator",
							"admin",
							"administrator",
							"mod",
							"moderator",
							"staff",
							"dev",
							"developer",
							"helper",
							"manager",
							"founder",
							"director",
							"head",
						}
						local bs = {}
						local bt = {}
						local bu = 0
						function bo.getPlayerGroupInfo(bw)
							if _tf(bw) ~= "Instance" or not bw:IsA("Player") then
								return 0, ""
							end
							if game.CreatorType ~= Enum.CreatorType.Group or game.CreatorId <= 0 then
								return 0, ""
							end
							local bx, by = _pc(bw.GetRankInGroup, bw, game.CreatorId)
							local bz, bA = _pc(bw.GetRoleInGroup, bw, game.CreatorId)
							return (bx and type(by) == "number") and by or 0, (bz and type(bA) == "string") and bA or ""
						end
						function bo.isPlayerStaff(bw, bx)
							if not bw or bw == aZ then
								return _F, nil
							end
							local by = _tn(bx or a2("StaffMinRank", 200)) or 200
							if game.CreatorType == Enum.CreatorType.User and bw.UserId == game.CreatorId then
								return _T, "Game Owner (UserId match)"
							end
							local bz, bA = bo.getPlayerGroupInfo(bw)
							if bz >= by then
								return _T, _sf("Group Rank %d (%s)", bz, bA ~= "" and bA or "Staff")
							end
							local bB = _slw(bA)
							if bB ~= "" then
								for _, kw in _ip(br) do
									if _sfi(bB, kw, 1, _T) then
										return _T, _sf("Group Role '%s' (Rank %d)", bA, bz)
									end
								end
							end
							if
								bw:GetAttribute("IsAdmin") == _T
								or bw:GetAttribute("IsStaff") == _T
								or bw:GetAttribute("Moderator") == _T
							then
								return _T, "Staff Player Attribute"
							end
							local bC = bw.Team and _slw(bw.Team.Name) or ""
							if bC ~= "" then
								for _, kw in _ip(br) do
									if _sfi(bC, kw, 1, _T) then
										return _T, "Staff Team: " .. bw.Team.Name
									end
								end
							end
							return _F, nil
						end
						function bo.scanObjectForAdminScripts(bw)
							if _tf(bw) ~= "Instance" then
								return _F, nil
							end
							local bx = _slw(bw.Name)
							for _, by in _ip(bq) do
								if _sfi(bx, by, 1, _T) then
									return _T, bw:GetFullName()
								end
							end
							for _, by in _ip(bw:GetChildren()) do
								if by:IsA("Script") or by:IsA("LocalScript") or by:IsA("ModuleScript") then
									local bz = _slw(by.Name)
									for _, bA in _ip(bq) do
										if _sfi(bz, bA, 1, _T) then
											return _T, by:GetFullName()
										end
									end
								end
							end
							return _F, nil
						end
						function bo.runScriptAudit(bw)
							local bx = {}
							local by = { aU, workspace, aL }
							for _, bz in _ip(by) do
								if bz then
									for _, bA in _ip(bz:GetChildren()) do
										local bB, bC = bo.scanObjectForAdminScripts(bA)
										if bB and bC then
											_tin(bx, bC)
										end
									end
								end
							end
							if aZ then
								local bz = aZ:FindFirstChild("PlayerScripts")
								if bz then
									for _, bA in _ip(bz:GetChildren()) do
										local bB, bC = bo.scanObjectForAdminScripts(bA)
										if bB and bC then
											_tin(bx, bC)
										end
									end
								end
							end
							if not bw then
								if #bx > 0 then
									bm(
										"Script Watchdog",
										_sf("Detected %d admin/AC signature(s): %s", #bx, bx[1]),
										5,
										"Warning"
									)
								else
									bm("Script Watchdog", "No common admin/AC signatures found at top level", 3, "Info")
								end
							end
							return bx
						end
						local function bw(bx, by)
							if bx == "Kick Self" then
								if aZ then
									_pc(function()
										aZ:Kick(by)
									end)
								end
							elseif bx == "Server Hop" then
								if type(aE.performServerHop) == "function" then
									_tks(aE.performServerHop, a2("HopTo", "Random"))
								elseif aQ and aZ then
									_pc(function()
										aQ:Teleport(game.PlaceId, aZ)
									end)
								end
							elseif bx == "Retreat" or bx == "Auto Retreat" then
								local bz = a5()
								if bz and aI.RetreatPosition then
									bz.AssemblyLinearVelocity = _V3.zero
									bz.CFrame = aI.RetreatPosition
									bm("Watchdog Retreat", by, 4, "Warning")
								else
									bm("Watchdog Alert", by .. " (no retreat spot set)", 4, "Warning")
								end
							else
								bm("Watchdog Alert", by, 5, "Warning")
							end
						end
						function bo.checkPlayerForStaff(bx)
							if not bx or bx == aZ then
								return _F
							end
							local by, bz = bo.isPlayerStaff(bx)
							if not by then
								return _F
							end
							local bA = _sf("Staff detected: %s (@%s) — %s", bx.DisplayName, bx.Name, _ts(bz))
							if a2("KickOnStaff", _F) and aZ then
								_pc(function()
									aZ:Kick(bA)
								end)
								return _T
							end
							if a2("StaffWatchdog", _F) then
								local bB = _ts(a2("StaffAction", "Notify Only"))
								if bB ~= "Notify Only" or not bs[bx.UserId] then
									bs[bx.UserId] = _T
									bw(bB, bA)
								end
								return _T
							end
							return _F
						end
						function bo.stepWatchdogs()
							local bx = os.clock()
							if a2("StaffWatchdog", _F) and (bx - bj.LastStaffScan >= 3.0) then
								bj.LastStaffScan = bx
								if aL then
									for _, by in _ip(aL:GetPlayers()) do
										if by ~= aZ then
											bo.checkPlayerForStaff(by)
										end
									end
								end
							end
							if a2("ScanAntiCheatScripts", _F) and (bx - bj.LastStaffScan >= 5.0) then
								bj.LastStaffScan = bx
								local by = bo.runScriptAudit(_T)
								for _, bz in _ip(by) do
									if not bt[bz] then
										bt[bz] = _T
										bm("AC/Admin Signature", bz, 4, "Warning")
									end
								end
							end
							local by = a2("ProximityWatchdog", _F)
							if by and not a2("KickNearby", _F) and (bx - bj.LastProxCheck >= 0.2) then
								bj.LastProxCheck = bx
								local bz = a5()
								if bz and aL then
									local bA = _tn(a2("ProximityRange", a2("KickNearbyDist", 35))) or 35
									local bB = nil
									local bC = math.huge
									for _, bD in _ip(aL:GetPlayers()) do
										if bD ~= aZ and bD.Character then
											local r = bD.Character:FindFirstChild("HumanoidRootPart")
											if r and r:IsA("BasePart") then
												local d = (r.Position - bz.Position).Magnitude
												if d <= bA and d < bC then
													bC = d
													bB = bD
												end
											end
										end
									end
									if bB and (bx - bu >= 3.0) then
										bu = bx
										local bD = _ts(a2("ProximityAction", "Notify Only"))
										local bE = _sf("Player nearby: %s (%.1f studs)", bB.Name, bC)
										bw(bD, bE)
									end
								end
							end
						end
						function bo.installAntiKick(bx)
							bn("AntiKick", bx)
							if not bx then
								return _T
							end
							if bj.AntiKickInstalled then
								return _T
							end
							local by = a_("hookmetamethod")
							local bz = a_("getnamecallmethod")
							local bA = a_("newcclosure")
							local bB = a_("checkcaller")
							if not by or not bz then
								bm("Anti Kick", "Your executor can't block kicks", 4, "Warning")
								return _F
							end
							local bC = bA or function(fn)
								return fn
							end
							local ok, bD = _pc(function()
								local bE
								bE = by(
									game,
									"__namecall",
									bC(function(self, ...)
										if a2("AntiKick", _F) and self == aZ then
											local bF = bB and bB() or _F
											if not bF then
												local bG, bH = _pc(bz)
												if bG and _slw(_ts(bH)) == "kick" then
													bj.KickBlockedCount = bj.KickBlockedCount + 1
													return nil
												end
											end
										end
										return bE(self, ...)
									end)
								)
								return bE
							end)
							if ok and bD then
								bj.AntiKickInstalled = _T
								bj.OriginalNamecall = bD
								bm("Anti Kick", "Local Kick() calls are now blocked", 3, "Success")
								return _T
							end
							bm("Anti Kick", "Your executor can't block kicks", 4, "Warning")
							return _F
						end
						function bo.applyAntiAFK(bx, by)
							bn("AntiAFKExtended", bx)
							bl("AntiAFKExtended")
							if not bx or not aZ then
								return
							end
							local bz = _ts(by or a2("AntiAFKMode", "Both"))
							if bz == "IdleConnections" or bz == "Both" then
								local bA = a_("getconnections")
								if bA and aZ.Idled then
									_pc(function()
										for _, bB in _ip(bA(aZ.Idled)) do
											if type(bB.Disable) == "function" then
												_pc(bB.Disable, bB)
											elseif type(bB.Disconnect) == "function" then
												_pc(bB.Disconnect, bB)
											end
										end
									end)
								end
							end
							if (bz == "VirtualUser" or bz == "Both") and aZ.Idled then
								bk(
									"AntiAFKExtended",
									aZ.Idled:Connect(function()
										a1("AntiAFKExtended", function()
											if aS then
												aS:CaptureController()
												aS:ClickButton2(_v2(0, 0))
											end
										end)
									end)
								)
							end
						end
						if aL then
							bk(
								"StaffWatchdogJoin",
								aL.PlayerAdded:Connect(function(bx)
									if a2("StaffWatchdog", _F) or a2("KickOnStaff", _F) then
										task.defer(bo.checkPlayerForStaff, bx)
									end
								end)
							)
							bk(
								"StaffWatchdogLeave",
								aL.PlayerRemoving:Connect(function(bx)
									if bx then
										bs[bx.UserId] = nil
									end
								end)
							)
						end
					end
					do
						local bo = bh.Safety
						local bq = bh.Teleport
						local br = bh.Watchdogs
						local UI = bh.UI
						local bs = bh.Utils
						local bt = { "kill", "lava", "void", "death", "hazard", "laser", "acid", "spike" }
						local bu = 0
						local bw = 0
						function bo.restoreAntiFlingParts()
							for bx, by in _pr(bj.AntiFlingPartCache) do
								if _tf(bx) == "Instance" and bx.Parent and bx:IsA("BasePart") then
									_pc(function()
										bx.CanCollide = by
									end)
								end
							end
							table.clear(bj.AntiFlingPartCache)
						end
						function bo.restoreKillParts()
							for bx, by in _pr(bj.KillPartTouchCache) do
								if _tf(bx) == "Instance" and bx.Parent and bx:IsA("BasePart") then
									_pc(function()
										bx.CanTouch = by
									end)
								end
							end
							table.clear(bj.KillPartTouchCache)
						end
						function bo.scanAndDisableKillParts()
							local bx = os.clock()
							if bx - bj.LastKillScan < 1.5 then
								return
							end
							bj.LastKillScan = bx
							local by = a4()
							for _, bz in _ip(workspace:GetDescendants()) do
								if bz:IsA("BasePart") and (not by or not bz:IsDescendantOf(by)) then
									local bA = _slw(bz.Name)
									local bB = _F
									for _, bC in _ip(bt) do
										if _sfi(bA, bC, 1, _T) then
											bB = _T
											break
										end
									end
									if not bB and bz:FindFirstChild("TouchInterest") then
										local bC = bz.Parent and _slw(bz.Parent.Name) or ""
										for _, bD in _ip(bt) do
											if _sfi(bC, bD, 1, _T) then
												bB = _T
												break
											end
										end
									end
									if bB and bz.CanTouch then
										if bj.KillPartTouchCache[bz] == nil then
											bj.KillPartTouchCache[bz] = bz.CanTouch
										end
										_pc(function()
											bz.CanTouch = _F
										end)
									end
								end
							end
						end
						function bo.stepAntiFling()
							if not a2("AntiFling", _F) then
								return
							end
							local bx = a4()
							local by = a5()
							if by and not a2("FlingTarget", _F) and not a2("SandboxSpin", _F) then
								local bz = by.AssemblyAngularVelocity
								if bz.Magnitude > 50 then
									by.AssemblyAngularVelocity = _V3.zero
								end
								if not a2("FlyEnabled", _F) and by.AssemblyLinearVelocity.Magnitude > 220 then
									by.AssemblyLinearVelocity = _V3.zero
								end
							end
							if aL then
								for _, bz in _ip(aL:GetPlayers()) do
									if bz ~= aZ and bz.Character and bz.Character ~= bx then
										for _, bA in _ip(bz.Character:GetDescendants()) do
											if bA:IsA("BasePart") then
												if bj.AntiFlingPartCache[bA] == nil then
													bj.AntiFlingPartCache[bA] = bA.CanCollide
												end
												if bA.CanCollide then
													bA.CanCollide = _F
												end
												if bA.AssemblyAngularVelocity.Magnitude > 80 then
													bA.AssemblyAngularVelocity = _V3.zero
												end
											end
										end
									end
								end
							end
						end
						function bo.stepVoidAndRetreat()
							local bx = a5()
							local by = a6()
							local bz = os.clock()
							if bx and by and by.Health > 0 then
								local bA = _tn(a2("SafeCFrameInterval", 0.25)) or 0.25
								if
									by.FloorMaterial ~= Enum.Material.Air
									and bx.Position.Y > -50
									and (bz - bu >= bA)
								then
									bu = bz
									aI.LastSafeCFrame = bx.CFrame
								end
								if a2("AntiVoid", _F) then
									local bB = _tn(a2("VoidThreshold", -200)) or -200
									if bx.Position.Y < bB and aI.LastSafeCFrame then
										bx.AssemblyLinearVelocity = _V3.zero
										bx.AssemblyAngularVelocity = _V3.zero
										bx.CFrame = aI.LastSafeCFrame + _vn(0, 4, 0)
									end
								end
								if a2("AutoRetreat", _F) and aI.RetreatPosition and by.MaxHealth > 0 then
									local bB = (by.Health / by.MaxHealth) * 100
									local bC = _tn(a2("RetreatHP", 25)) or 25
									if bB <= bC then
										bx.AssemblyLinearVelocity = _V3.zero
										bx.CFrame = aI.RetreatPosition
										if bz - bw >= 3.0 then
											bw = bz
											bm(
												"Auto Retreat",
												_sf("HP %.0f%% <= %.0f%% — returned to safe spot", bB, bC),
												3,
												"Warning"
											)
										end
									end
								end
							end
							if a2("AntiKillParts", _F) then
								bo.scanAndDisableKillParts()
							end
						end
						function bq.teleportToPosition(bx)
							local by = a5()
							if not by or _tf(bx) ~= "Vector3" then
								return _F
							end
							by.AssemblyLinearVelocity = _V3.zero
							by.CFrame = _cf(bx + _vn(0, 3, 0))
							return _T
						end
						function bq.teleportToMouse()
							local bx = a5()
							local by = aZ and aZ:GetMouse()
							if bx and by and by.Hit then
								bx.AssemblyLinearVelocity = _V3.zero
								bx.CFrame = _cf(by.Hit.Position + _vn(0, 3, 0))
								return _T
							end
							local bz = workspace.CurrentCamera
							if bx and bz and aN then
								local bA = aN:GetMouseLocation()
								local bB = bz:ViewportPointToRay(bA.X, bA.Y)
								local bC = _tn(a2("ClickTPDistance", 2500)) or 2500
								local bD = _RP.new()
								local bE = a4()
								if bE then
									bD.FilterDescendantsInstances = { bE }
									bD.FilterType = Enum.RaycastFilterType.Exclude
								end
								local bF = workspace:Raycast(bB.Origin, bB.Direction * bC, bD)
								if bF then
									bx.AssemblyLinearVelocity = _V3.zero
									bx.CFrame = _cf(bF.Position + _vn(0, 3, 0))
									return _T
								end
							end
							return _F
						end
						function bq.removeClickTPTool()
							if bj.ClickTPTool and _tf(bj.ClickTPTool) == "Instance" then
								_pc(function()
									bj.ClickTPTool:Destroy()
								end)
							end
							bj.ClickTPTool = nil
						end
						function bq.spawnClickTPTool()
							bq.removeClickTPTool()
							if not aZ then
								return nil
							end
							local bx = aZ:FindFirstChildOfClass("Backpack")
							local by = a4()
							local bz = bx or by
							if not bz then
								bm("Click TP", "No Backpack or Character available", 3, "Warning")
								return nil
							end
							local bA = _iw("Tool")
							bA.Name = "Click TP"
							bA.RequiresHandle = _F
							bA.CanBeDropped = _F
							bA.ToolTip = "Click anywhere to teleport"
							if bA.Activated then
								bk(
									"ClickTPToolActivated",
									bA.Activated:Connect(function()
										bq.teleportToMouse()
									end)
								)
							end
							bA.Parent = bz
							bj.ClickTPTool = bA
							bm("Click TP", "Click TP tool added to Backpack", 3, "Success")
							return bA
						end
						function bq.bindExtendedClickTP(bx)
							bl("ExtendedClickTP")
							local by = _ts(bx or a2("ClickTPMode", "Ctrl + Click"))
							if by == "Click TP Tool" then
								return
							end
							if not aN then
								return
							end
							bk(
								"ExtendedClickTP",
								aN.InputBegan:Connect(function(bz, bA)
									if bA or not a2("ClickTP", _F) then
										return
									end
									local bB = _ts(a2("ClickTPMode", "Ctrl + Click"))
									if bB == "Alt + Click" then
										if
											bz.UserInputType == Enum.UserInputType.MouseButton1
											and (
												aN:IsKeyDown(Enum.KeyCode.LeftAlt) or aN:IsKeyDown(
													Enum.KeyCode.RightAlt
												)
											)
										then
											bq.teleportToMouse()
										end
									elseif bB == "Middle Click" then
										if bz.UserInputType == Enum.UserInputType.MouseButton3 then
											bq.teleportToMouse()
										end
									end
								end)
							)
						end
						if bd then
							local bx = UI.ensureGroupbox(bd, "Watchdogs & Anti-Fling", "shield-alert")
							if bx then
								UI.addToggleSafe(bx, "AntiFling", {
									Text = "Anti Fling",
									Description = "Stop other players from flinging you",
									Default = _F,
									Callback = function(by)
										bn("AntiFling", by)
										if not by then
											bo.restoreAntiFlingParts()
										end
									end,
								})
								UI.addToggleSafe(bx, "AntiKick", {
									Text = "Anti Kick",
									Description = "Blocks kicks the game does on your side",
									Default = _F,
									Callback = function(by)
										br.installAntiKick(by)
									end,
								})
								UI.addToggleSafe(bx, "StaffWatchdog", {
									Text = "Staff / Mod Watchdog",
									Description = "Detects group moderators, developers, and admin attributes",
									Default = _F,
									Callback = function(by)
										bn("StaffWatchdog", by)
										if by and aL then
											for _, bz in _ip(aL:GetPlayers()) do
												br.checkPlayerForStaff(bz)
											end
										end
									end,
								})
								UI.addDropdownSafe(bx, "StaffAction", {
									Text = "Staff Action",
									Description = "What to do when staff is detected",
									Values = { "Notify Only", "Retreat", "Kick Self", "Server Hop" },
									Default = "Notify Only",
									Multi = _F,
									Callback = function(by)
										bn("StaffAction", _ts(by or "Notify Only"))
									end,
								})
								UI.addSliderSafe(bx, "StaffMinRank", {
									Text = "Staff Min Rank",
									Description = "Minimum creator group rank flagged as staff",
									Default = 200,
									Min = 1,
									Max = 255,
									Decimals = 0,
									Callback = function(by)
										bn("StaffMinRank", _tn(by) or 200)
									end,
								})
								UI.addToggleSafe(bx, "ScanAntiCheatScripts", {
									Text = "AC / Admin Script Watchdog",
									Description = "Scans top-level containers for admin or anti-cheat script names",
									Default = _F,
									Callback = function(by)
										bn("ScanAntiCheatScripts", by)
										if by then
											br.runScriptAudit(_F)
										end
									end,
								})
								UI.addButtonSafe(bx, {
									Text = "Run Script Signature Scan",
									Description = "Scan Workspace, ReplicatedStorage, and Players for admin/AC scripts",
									Callback = function()
										br.runScriptAudit(_F)
									end,
								})
								UI.addToggleSafe(bx, "ProximityWatchdog", {
									Text = "Proximity Watchdog",
									Description = "Alerts, retreats, or hops when another player enters Alert Range",
									Default = _F,
									Callback = function(by)
										bn("ProximityWatchdog", by)
									end,
								})
								UI.addDropdownSafe(bx, "ProximityAction", {
									Text = "Proximity Action",
									Values = { "Notify Only", "Auto Retreat", "Kick Self", "Server Hop" },
									Default = "Notify Only",
									Multi = _F,
									Callback = function(by)
										bn("ProximityAction", _ts(by or "Notify Only"))
									end,
								})
								UI.addSliderSafe(bx, "ProximityRange", {
									Text = "Alert Range (Studs)",
									Default = 35,
									Min = 10,
									Max = 250,
									Decimals = 0,
									Callback = function(by)
										bn("ProximityRange", _tn(by) or 35)
									end,
								})
								UI.addToggleSafe(bx, "AntiAFKExtended", {
									Text = "Anti AFK (Enhanced)",
									Description = "Suppresses Idled connections and sends VirtualUser keep-alive",
									Default = _F,
									Callback = function(by)
										br.applyAntiAFK(by, a2("AntiAFKMode", "Both"))
									end,
								})
								UI.addDropdownSafe(bx, "AntiAFKMode", {
									Text = "Anti AFK Mode",
									Values = { "Both", "VirtualUser", "IdleConnections" },
									Default = "Both",
									Multi = _F,
									Callback = function(by)
										bn("AntiAFKMode", _ts(by or "Both"))
										if a2("AntiAFKExtended", _F) then
											br.applyAntiAFK(_T, by)
										end
									end,
								})
							end
							local by = UI.ensureGroupbox(bd, "Void & Click-TP Controls", "navigation")
							if by then
								UI.addToggleSafe(by, "AntiKillParts", {
									Text = "Disable Kill Parts",
									Description = "Sets CanTouch = false on lava/void/kill-tagged workspace parts",
									Default = _F,
									Callback = function(bz)
										bn("AntiKillParts", bz)
										if bz then
											bo.scanAndDisableKillParts()
										else
											bo.restoreKillParts()
										end
									end,
								})
								UI.addSliderSafe(by, "VoidThreshold", {
									Text = "Void Recovery Y",
									Default = -200,
									Min = -2000,
									Max = -25,
									Decimals = 0,
									Callback = function(bz)
										bn("VoidThreshold", _tn(bz) or -200)
									end,
								})
								UI.addSliderSafe(by, "SafeCFrameInterval", {
									Text = "Safe Ground Sample (s)",
									Default = 0.25,
									Min = 0.05,
									Max = 2.0,
									Decimals = 2,
									Callback = function(bz)
										bn("SafeCFrameInterval", _tn(bz) or 0.25)
									end,
								})
								UI.addDropdownSafe(by, "ClickTPMode", {
									Text = "Click TP Trigger",
									Description = "Ctrl + Click is handled by core Click TP; choose extra triggers here",
									Values = { "Ctrl + Click", "Alt + Click", "Middle Click", "Click TP Tool" },
									Default = "Ctrl + Click",
									Multi = _F,
									Callback = function(bz)
										bn("ClickTPMode", _ts(bz or "Ctrl + Click"))
										bq.bindExtendedClickTP(bz)
										if bz == "Click TP Tool" and a2("ClickTP", _F) then
											bq.spawnClickTPTool()
										end
									end,
								})
								UI.addSliderSafe(by, "ClickTPDistance", {
									Text = "Click TP Max Range",
									Default = 2500,
									Min = 100,
									Max = 10000,
									Decimals = 0,
									Callback = function(bz)
										bn("ClickTPDistance", _tn(bz) or 2500)
									end,
								})
								UI.addButtonSafe(by, {
									Text = "Give Click TP Tool",
									Description = "Adds a local Click TP tool into your Backpack",
									Callback = function()
										bq.spawnClickTPTool()
									end,
								})
								UI.addButtonSafe(by, {
									Text = "Teleport To Last Safe Spot",
									Description = "Immediately returns to the last recorded solid ground CFrame",
									Callback = function()
										local bz = a5()
										if bz and aI.LastSafeCFrame then
											bz.AssemblyLinearVelocity = _V3.zero
											bz.CFrame = aI.LastSafeCFrame + _vn(0, 4, 0)
										else
											bm("Safe Spot", "No safe ground position recorded yet", 3, "Warning")
										end
									end,
								})
							end
						end
					end
					do
						local bo = bh.Sandbox
						local UI = bh.UI
						local bq = bh.Utils
						local br = {
							{ "Tung Tung Sahur", "144713363604198" },
							{ "IShowSpeed", "168172198202002" },
							{ "SpongeBob", "202718690054997" },
							{ "Patrick", "226771926641501" },
							{ "Iron Man", "223717938271418" },
							{ "Spider-Man", "24062303475423" },
							{ "Monkey", "163469843310033" },
							{ "Ronaldo", "153743446819771" },
							{ "Sun Man", "191207971903334" },
							{ "Skeleton", "15021396217542" },
							{ "Anime Girl", "159462235373875" },
						}
						local bs = {}
						local bt = {}
						for _, bu in _ip(br) do
							bs[bu[1]] = bu[2]
							_tin(bt, bu[1])
						end
						_tin(bt, "Custom")
						local bu = {
							Head = "Head",
							UpperTorso = "Torso",
							LowerTorso = "Torso",
							LeftUpperArm = "Left Arm",
							LeftLowerArm = "Left Arm",
							LeftHand = "Left Arm",
							RightUpperArm = "Right Arm",
							RightLowerArm = "Right Arm",
							RightHand = "Right Arm",
							LeftUpperLeg = "Left Leg",
							LeftLowerLeg = "Left Leg",
							LeftFoot = "Left Leg",
							RightUpperLeg = "Right Leg",
							RightLowerLeg = "Right Leg",
							RightFoot = "Right Leg",
						}
						local bw = {
							speed = nil,
							freeze = _F,
							noclip = _F,
							spin = _F,
							spinSpeed = 12,
							sit = _F,
							ragdoll = _F,
							invisible = _F,
							bighead = _F,
						}
						bo.State = bw
						function bo.setCharacterInvisible(bx)
							local by = a4()
							if not by then
								return _F, "no character"
							end
							local bz = bx ~= _F
							bw.invisible = bz
							for _, bA in _ip(by:GetDescendants()) do
								if bA:IsA("BasePart") or bA:IsA("Decal") then
									if bz then
										if bA:GetAttribute("_ztrans") == nil then
											bA:SetAttribute("_ztrans", bA.Transparency)
										end
										bA.Transparency = 1
									else
										local bB = bA:GetAttribute("_ztrans")
										if bB ~= nil then
											bA.Transparency = bB
											bA:SetAttribute("_ztrans", nil)
										end
									end
								end
							end
							return _T
						end
						function bo.setCharacterScale(bx)
							local by = a6()
							if not by then
								return _F, "no character"
							end
							local bz = _mc(_tn(bx) or 1, 0.3, 5.0)
							local bA = _F
							for _, bB in _ip({ "BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale" }) do
								local bC = by:FindFirstChild(bB)
								if bC and bC:IsA("NumberValue") then
									bC.Value = bz
									bA = _T
								end
							end
							if not bA then
								return _F, "no scale (R6 avatar)"
							end
							return _T, _sf("Scale set to %.2fx", bz)
						end
						function bo.setBigHead(bx)
							local by = a6()
							if not by then
								return _F, "no character"
							end
							local bz = by:FindFirstChild("HeadScale")
							if bz and bz:IsA("NumberValue") then
								bz.Value = bx and 3 or 1
								bw.bighead = bx
								return _T
							end
							return _F, "no head scale (R6 avatar)"
						end
						function bo.stripAccessories(bx)
							local by = bx or aZ
							local bz = by and by.Character
							if not bz then
								return _F
							end
							if bj.StrippedAccessories[by] and #bj.StrippedAccessories[by] > 0 then
								for _, bA in _ip(bj.StrippedAccessories[by]) do
									if _tf(bA) == "Instance" then
										_pc(function()
											bA.Parent = bz
										end)
									end
								end
								bj.StrippedAccessories[by] = nil
								return _T, "Restored accessories"
							end
							local bA = {}
							for _, bB in _ip(bz:GetChildren()) do
								if bB:IsA("Accessory") then
									_tin(bA, bB)
									_pc(function()
										bB.Parent = nil
									end)
								end
							end
							bj.StrippedAccessories[by] = bA
							return _T, _sf("Stripped %d accessories", #bA)
						end
						function bo.resolveBundleId()
							local bx = _ts(a2("CharacterPick", br[1][1]))
							if bx ~= "Custom" and bs[bx] then
								return bs[bx]
							end
							local by = _ts(a2("CharacterLink", ""))
							local id = by:match("bundles/(%d+)") or by:match("(%d+)")
							return id
						end
						function bo.applyCustomCharacter(bx)
							bn("WearCharacter", bx)
							local by = a4()
							local bz = a6()
							if not by or not bz then
								if bx then
									bm("Custom Character", "You don't have a character right now", 3, "Warning")
								end
								return _F
							end
							if not bx then
								if bj.CustomCharSaved then
									_pc(bz.ApplyDescription, bz, bj.CustomCharSaved)
									bj.CustomCharSaved = nil
								end
								return _T
							end
							if bj.CustomCharBusy then
								return _F
							end
							local bA = bo.resolveBundleId()
							if not bA then
								bm("Custom Character", "Enter a valid bundle link or preset", 3, "Warning")
								return _F
							end
							bj.CustomCharBusy = _T
							_tks(function()
								local bB, bC = _pc(bz.GetAppliedDescription, bz)
								if bB and bC and not bj.CustomCharSaved then
									bj.CustomCharSaved = bC:Clone()
								end
								local bD = _tn(bA)
								if bD and aL and type(aL.GetHumanoidDescriptionFromOutfitId) == "function" then
									local bE, bF = _pc(aL.GetHumanoidDescriptionFromOutfitId, aL, bD)
									if bE and bF then
										local bG = _pc(bz.ApplyDescription, bz, bF)
										if bG then
											bj.CustomCharBusy = _F
											bm("Custom Character", "Applied character look #" .. _ts(bD), 3, "Success")
											return
										end
									end
								end
								local bE = bc()
								if bE and aP then
									local bF = "https://catalog.roblox.com/v1/bundles/" .. _ts(bA) .. "/details"
									local bG, bH = _pc(bE, { Url = bF, Method = "GET" })
									if
										bG
										and type(bH) == "table"
										and bH.StatusCode == 200
										and type(bH.Body) == "string"
									then
										local bI, bJ = _pc(aP.JSONDecode, aP, bH.Body)
										if bI and type(bJ) == "table" and type(bJ.items) == "table" then
											local bK = nil
											for _, bL in _ip(bJ.items) do
												if bL.type == "UserOutfit" and bL.id then
													bK = _tn(bL.id)
													break
												end
											end
											if bK and aL then
												local bL, bM = _pc(aL.GetHumanoidDescriptionFromOutfitId, aL, bK)
												if bL and bM then
													_pc(bz.ApplyDescription, bz, bM)
													bj.CustomCharBusy = _F
													bm("Custom Character", "Applied bundle look", 3, "Success")
													return
												end
											end
										end
									end
								end
								bj.CustomCharBusy = _F
								bm("Custom Character", "Couldn't load that character", 3, "Warning")
							end)
							return _T
						end
						bo.R15ToR6Limb = bu
						bo.Commands = {
							speed = function(bx)
								local on = bx and bx.on ~= _F
								if on then
									local by = _mc(_tn(bx and bx.n) or 50, 0, 500)
									bw.speed = by
									local bz = a6()
									if bz then
										bz.WalkSpeed = by
									end
									return _T, "WalkSpeed set to " .. _ts(by)
								else
									bw.speed = nil
									local by = a6()
									if by then
										by.WalkSpeed = aI.OrigWalkSpeed or 16
									end
									return _T, "WalkSpeed restored"
								end
							end,
							freeze = function(bx)
								local on = bx and bx.on ~= _F
								bw.freeze = on
								bn("SandboxFreeze", on)
								local by = a5()
								if by then
									by.Anchored = on
								end
								return _T, on and "Character anchored" or "Character unanchored"
							end,
							noclip = function(bx)
								local on = bx and bx.on ~= _F
								bw.noclip = on
								if UI.hasControl("Noclip") then
									UI.setControlValue("Noclip", on, _F)
								else
									bn("Noclip", on)
								end
								return _T, on and "Noclip enabled" or "Noclip disabled"
							end,
							jump = function()
								local bx = a5()
								if not bx then
									return _F, "no character"
								end
								bx.AssemblyLinearVelocity = _vn(math.random(-80, 80), 320, math.random(-80, 80))
								return _T, "Launched upward"
							end,
							yeet = function()
								local bx = a5()
								if not bx then
									return _F, "no character"
								end
								bx.AssemblyLinearVelocity = _vn(math.random(-30, 30), 1400, math.random(-30, 30))
								return _T, "Yeeted"
							end,
							spin = function(bx)
								local on = bx and bx.on ~= _F
								bw.spin = on
								if bx and bx.speed then
									bw.spinSpeed = _mc(_tn(bx.speed) or 12, 1, 100)
								end
								bn("SandboxSpin", on)
								return _T, on and "Spin enabled" or "Spin disabled"
							end,
							sit = function(bx)
								local on = bx and bx.on ~= _F
								bw.sit = on
								bn("SandboxForceSit", on)
								local by = a6()
								if by then
									by.Sit = on
								end
								return _T, on and "Forced sit enabled" or "Forced sit disabled"
							end,
							ragdoll = function(bx)
								local on = bx and bx.on ~= _F
								bw.ragdoll = on
								bn("SandboxRagdoll", on)
								local by = a6()
								if by then
									by.PlatformStand = on
								end
								return _T, on and "Ragdoll PlatformStand enabled" or "Ragdoll PlatformStand disabled"
							end,
							size = function(bx)
								return bo.setCharacterScale(bx and bx.scale or 1)
							end,
							invisible = function(bx)
								return bo.setCharacterInvisible(bx and bx.on ~= _F)
							end,
							bighead = function(bx)
								return bo.setBigHead(bx and bx.on ~= _F)
							end,
							notify = function(bx)
								bm("Message", _ts(bx and bx.text or ""), _tn(bx and bx.seconds) or 10, "Info")
								return _T, "Notified"
							end,
							reset = function()
								bw.speed = nil
								bw.freeze = _F
								bw.noclip = _F
								bw.spin = _F
								bw.sit = _F
								bw.ragdoll = _F
								bw.bighead = _F
								bn("SandboxFreeze", _F)
								bn("SandboxSpin", _F)
								bn("SandboxForceSit", _F)
								bn("SandboxRagdoll", _F)
								bn("SandboxBigHead", _F)
								local bx = a5()
								if bx then
									bx.Anchored = _F
								end
								local by = a6()
								if by then
									by.WalkSpeed = aI.OrigWalkSpeed or 16
									by.Sit = _F
									by.PlatformStand = _F
								end
								_pc(bo.setCharacterInvisible, _F)
								_pc(bo.setCharacterScale, 1)
								return _T, "Sandbox character state reset"
							end,
						}
						function bo.runCommand(bx, by)
							local bz = bo.Commands[_slw(_ts(bx or ""))]
							if type(bz) ~= "function" then
								return _F, "Unknown sandbox command: " .. _ts(bx)
							end
							local ok, bA, bB = _pc(bz, by or {})
							if not ok then
								return _F, _ts(bA)
							end
							return bA, bB
						end
						function bo.stepSandbox(dt)
							local bx = a4()
							if not bx then
								return
							end
							local by = bx:FindFirstChildOfClass("Humanoid")
							local bz = bx:FindFirstChild("HumanoidRootPart")
							if bw.speed and by and by.Health > 0 then
								by.WalkSpeed = bw.speed
								if bz and by.MoveDirection.Magnitude > 0 and not a2("WalkSpeedToggle", _F) then
									local bA = _mx(0, bw.speed - by.WalkSpeed)
									if bA > 0 then
										bz.CFrame = bz.CFrame + by.MoveDirection * bA * (dt or 0.016)
									end
								end
							end
							if (bw.freeze or a2("SandboxFreeze", _F)) and bz then
								bz.Anchored = _T
							end
							if (bw.spin or a2("SandboxSpin", _F)) and bz then
								local bA = _tn(a2("SandboxSpinSpeed", bw.spinSpeed)) or 12
								bj.SandboxSpinAngle = (bj.SandboxSpinAngle + (dt or 0.016) * bA) % (math.pi * 2)
								bz.CFrame = _cf(bz.Position) * _ca(0, bj.SandboxSpinAngle, 0)
							end
							if (bw.sit or a2("SandboxForceSit", _F)) and by then
								by.Sit = _T
							end
							if (bw.ragdoll or a2("SandboxRagdoll", _F)) and by then
								by.PlatformStand = _T
							end
						end
						function bo.saveGeneratedScript(bx, by)
							local bz = _ts(bx or "")
							if #bz == 0 then
								return _F, "No script content to save"
							end
							bq.ensureFolders()
							local bA = a_("writefile")
							if not bA then
								return _F, "executor has no file/custom asset api"
							end
							local bB = bq.trimString(by)
							bB = bB:gsub("[^%w%-%_%.]", "_")
							if bB == "" then
								bB = os.date("%Y-%m-%d_%H-%M-%S")
							end
							if not bB:match("%.luau?$") then
								bB = bB .. ".lua"
							end
							local bC = bj.ScriptsFolder .. "/" .. bB
							local ok = _pc(bA, bC, bz)
							if ok then
								bm("Sandbox Script", "Saved it to your workspace: " .. bC, 4, "Success")
								return _T, bC
							end
							bm("Sandbox Script", "Couldn't save it", 4, "Error")
							return _F, "Couldn't save it"
						end
						function bo.runSource(bx)
							local ls = a_("loadstring")
							if not ls then
								return _F, "Executor has no loadstring support"
							end
							local by, bz = ls(_ts(bx or ""))
							if not by then
								return _F, "Compile error: " .. _ts(bz)
							end
							local bA = {
								Zero = {
									run = bo.runCommand,
									notify = function(bB, bC)
										bm("Zero Sandbox", bB, bC or 5, "Info")
									end,
									pos = bq.resolvePosition,
									path = bq.resolveInstancePath,
									root = a5,
									hum = a6,
									char = a4,
								},
							}
							_sm(bA, { __index = _G })
							if type(setfenv) == "function" then
								_pc(setfenv, by, bA)
							end
							local ok, bB = _pc(by)
							if not ok then
								return _F, "It errored: " .. _ts(bB)
							end
							return _T, "Executed cleanly"
						end
						if bd then
							local bx = UI.ensureGroupbox(bd, "Avatar & Sandbox Actions", "sliders")
							if bx then
								UI.addToggleSafe(bx, "SandboxFreeze", {
									Text = "Freeze Character",
									Description = "Anchors your HumanoidRootPart in place",
									Default = _F,
									Callback = function(by)
										bo.runCommand("freeze", { on = by })
									end,
								})
								UI.addToggleSafe(bx, "SandboxSpin", {
									Text = "Spin Character",
									Default = _F,
									Callback = function(by)
										bo.runCommand("spin", { on = by })
									end,
								})
								UI.addSliderSafe(bx, "SandboxSpinSpeed", {
									Text = "Spin Speed",
									Default = 12,
									Min = 1,
									Max = 60,
									Decimals = 0,
									Callback = function(by)
										bw.spinSpeed = _tn(by) or 12
										bn("SandboxSpinSpeed", bw.spinSpeed)
									end,
								})
								UI.addToggleSafe(bx, "SandboxForceSit", {
									Text = "Force Sit",
									Default = _F,
									Callback = function(by)
										bo.runCommand("sit", { on = by })
									end,
								})
								UI.addToggleSafe(bx, "SandboxRagdoll", {
									Text = "Force Ragdoll",
									Default = _F,
									Callback = function(by)
										bo.runCommand("ragdoll", { on = by })
									end,
								})
								UI.addToggleSafe(bx, "SandboxBigHead", {
									Text = "Big Head (R15)",
									Default = _F,
									Callback = function(by)
										local ok, bz = bo.setBigHead(by)
										if not ok and by then
											bm("Big Head", bz, 3, "Warning")
										end
									end,
								})
								UI.addSliderSafe(bx, "SandboxScale", {
									Text = "Character Scale (R15)",
									Default = 1.0,
									Min = 0.3,
									Max = 5.0,
									Decimals = 2,
									Suffix = "x",
									Callback = function(by)
										bn("SandboxScale", _tn(by) or 1.0)
									end,
								})
								UI.addButtonSafe(bx, {
									Text = "Apply Character Scale",
									Callback = function()
										local ok, by = bo.setCharacterScale(a2("SandboxScale", 1.0))
										bm("Character Scale", by or "Updated", 3, ok and "Success" or "Warning")
									end,
								})
								UI.addButtonSafe(bx, {
									Text = "Reset Character Scale",
									Callback = function()
										UI.setControlValue("SandboxScale", 1.0, _F)
										local ok, by = bo.setCharacterScale(1.0)
										bm("Character Scale", by or "Reset to 1.0x", 3, ok and "Info" or "Warning")
									end,
								})
								UI.addButtonSafe(bx, {
									Text = "Strip / Restore Accessories",
									Description = "Toggles local visibility of your worn accessories",
									Callback = function()
										local _, by = bo.stripAccessories(aZ)
										bm("Accessories", by or "Toggled", 3, "Info")
									end,
								})
								UI.addDropdownSafe(bx, "CharacterPick", {
									Text = "Character Morph",
									Description = "Who you turn into",
									Values = bt,
									Default = br[1][1],
									Multi = _F,
									Callback = function(by)
										bn("CharacterPick", _ts(by or br[1][1]))
										if a2("WearCharacter", _F) then
											bo.applyCustomCharacter(_T)
										end
									end,
								})
								UI.addInputSafe(bx, "CharacterLink", {
									Text = "Custom Character",
									Description = "A bundle link, for Custom",
									Default = "",
									Placeholder = "roblox.com/bundles/...",
									Callback = function(by)
										bn("CharacterLink", _ts(by or ""))
										if a2("WearCharacter", _F) and a2("CharacterPick", "") == "Custom" then
											bo.applyCustomCharacter(_T)
										end
									end,
								})
								UI.addToggleSafe(bx, "WearCharacter", {
									Text = "Wear Character",
									Description = "Turns you into them",
									Default = _F,
									Callback = function(by)
										bo.applyCustomCharacter(by)
									end,
								})
							end
						end
					end
					do
						local bo = bh.Target
						local bq = bh.Watchdogs
						local br = bh.Utils
						local UI = bh.UI
						local bs = nil
						local bt = nil
						local bu = nil
						local bw = 0
						function bo.buildDropdownList()
							local bx = { "--" }
							for _, by in _ip(a7(_F)) do
								_tin(bx, by)
							end
							return bx
						end
						function bo.refreshPlayerDropdowns()
							local bx = a7(_F)
							if UI.hasControl("TargetPlayer") then
								UI.setOptionValues("TargetPlayer", bx)
							end
							if UI.hasControl("AttachTargetPlayer") then
								UI.setOptionValues("AttachTargetPlayer", bo.buildDropdownList())
							end
							if UI.hasControl("ESPTargetPlayer") then
								UI.setOptionValues("ESPTargetPlayer", bx)
							end
						end
						function bo.resolveActiveTarget()
							local bx = _ts(a2("AttachTargetPlayer", "--"))
							if bx ~= "" and bx ~= "--" and bx ~= "-- None --" then
								local p = a8(bx)
								if p then
									return p
								end
							end
							local by = _ts(a2("TargetPlayer", ""))
							if by ~= "" and by ~= "--" and by ~= "-- None --" then
								return a8(by)
							end
							return nil
						end
						function bo.inspectPlayer(bx)
							if not bx or _tf(bx) ~= "Instance" or not bx:IsA("Player") then
								return nil
							end
							local by = bx.Character
							local bz = by and by:FindFirstChildOfClass("Humanoid")
							local bA = by and by:FindFirstChild("HumanoidRootPart")
							local bB = a5()
							local bC = by and br.getEquippedTool(by)
							local bD = (bB and bA) and (bA.Position - bB.Position).Magnitude or -1
							local hp = bz and _mf(bz.Health) or 0
							local bE = bz and _mf(_mx(1, bz.MaxHealth)) or 100
							local ws = bz and _mf(bz.WalkSpeed) or 0
							local bF = by and (br.isR15(by) and "R15" or "R6") or "?"
							local bG, bH = bq.getPlayerGroupInfo(bx)
							return {
								player = bx,
								alive = bz ~= nil and bz.Health > 0,
								health = hp,
								maxHealth = bE,
								walkSpeed = ws,
								distance = bD,
								rig = bF,
								tool = bC and bC.Name or "None",
								rank = bG,
								role = bH,
							}
						end
						function bo.computeAttachCFrame(bx)
							local by = _ts(a2("AttachMode", "Behind"))
							local ox = _tn(a2("AttachOffsetX", 0)) or 0
							local oy = _tn(a2("AttachOffsetY", 0)) or 0
							local oz = _tn(a2("AttachOffsetZ", 3)) or 3
							local bz = bx.CFrame
							if by == "Behind" then
								return bz * _cf(ox, oy, _ma(oz))
							elseif by == "Front" then
								return bz * _cf(ox, oy, -_ma(oz)) * _ca(0, math.pi, 0)
							elseif by == "Above" then
								return bz * _cf(ox, _ma(oy) + 4, 0)
							elseif by == "Under" then
								return bz * _cf(ox, -(_ma(oy) + 4.5), 0)
							elseif by == "Right" then
								return bz * _cf(_ma(ox) + 3, oy, 0)
							elseif by == "Left" then
								return bz * _cf(-(_ma(ox) + 3), oy, 0)
							elseif by == "Lock Face" then
								local bA = (bz * _cf(ox, oy, oz)).Position
								return _CF.lookAt(bA, bx.Position)
							end
							return bz * _cf(ox, oy, oz)
						end
						function bo.teleportRelative(bx)
							local by = bo.resolveActiveTarget()
							local bz = by and by.Character and by.Character:FindFirstChild("HumanoidRootPart")
							local bA = a5()
							if not bz or not bA then
								bm("Target", "Pick a valid target player with a character first", 3, "Warning")
								return _F
							end
							bA.AssemblyLinearVelocity = _V3.zero
							if bx == "Behind" then
								bA.CFrame = bz.CFrame * _cf(0, 0, 3.5)
							elseif bx == "Above" then
								bA.CFrame = bz.CFrame * _cf(0, 6, 0)
							elseif bx == "Front" then
								bA.CFrame = bz.CFrame * _cf(0, 0, -3.5) * _ca(0, math.pi, 0)
							else
								bA.CFrame = bz.CFrame * _cf(0, 0, 3)
							end
							return _T
						end
						function bo.bringTargetClient()
							local bx = bo.resolveActiveTarget()
							local by = bx and bx.Character and bx.Character:FindFirstChild("HumanoidRootPart")
							local bz = a5()
							if not by or not bz then
								bm("Target", "Pick a valid target player first", 3, "Warning")
								return _F
							end
							by.AssemblyLinearVelocity = _V3.zero
							by.CFrame = bz.CFrame * _cf(0, 0, -4)
							bm("Target", "Pulled " .. bx.Name .. " (client-side)", 3, "Info")
							return _T
						end
						function bo.stopFling()
							bn("FlingTargetExt", _F)
							local bx = a5()
							if bx then
								local by = bx:FindFirstChild("_KH_TargetFlingThrust")
								if by then
									_pc(by.Destroy, by)
								end
								bx.AssemblyAngularVelocity = _V3.zero
								bx.AssemblyLinearVelocity = _V3.zero
								if bu then
									bx.CFrame = bu
									bu = nil
								end
							end
						end
						function bo.stepTargetActions(dt)
							local bx = a5()
							local by = a6()
							local bz = bo.resolveActiveTarget()
							local bA = bz and bz.Character
							local bB = bA and bA:FindFirstChild("HumanoidRootPart")
							local bC = bA and bA:FindFirstChildOfClass("Humanoid")
							if a2("AttachTarget", _F) and bx and bB then
								bx.AssemblyLinearVelocity = _V3.zero
								bx.CFrame = bo.computeAttachCFrame(bB)
							end
							if a2("OrbitExtEnabled", _F) and bx and bB then
								local bD = _tn(a2("OrbitDistance", 8)) or 8
								local bE = _tn(a2("OrbitSpeed", 3)) or 3
								local bF = _tn(a2("OrbiterHeight", 1.5)) or 1.5
								local bG = _ts(a2("OrbiterAxis", "XZ Horizontal"))
								bw = bw + (dt or 0.016) * bE
								local bH
								if bG == "XY Vertical" then
									bH = _vn(math.cos(bw) * bD, math.sin(bw) * bD + bF, 0)
								elseif bG == "Figure-8" then
									bH = _vn(math.sin(bw) * bD, bF + math.sin(bw * 2) * (bD * 0.35), math.cos(bw) * bD)
								else
									bH = _vn(math.cos(bw) * bD, bF, math.sin(bw) * bD)
								end
								bx.AssemblyLinearVelocity = _V3.zero
								bx.CFrame = _CF.lookAt(bB.Position + bH, bB.Position)
							end
							if a2("FlingTargetExt", _F) and bx and bB then
								if not bu then
									bu = bx.CFrame
								end
								local bD = _ts(a2("FlingMode", "SpinVelocity"))
								local bE = _tn(a2("FlingPower", 12000)) or 12000
								if bD == "BodyThrust" then
									local bF = bx:FindFirstChild("_KH_TargetFlingThrust")
									if not bF then
										bF = _iw("BodyThrust")
										bF.Name = "_KH_TargetFlingThrust"
										bF.Location = _vn(0, 0, 0)
										bF.Parent = bx
									end
									bF.Force = _vn(bE, bE, bE)
									bx.CFrame = bB.CFrame
								elseif bD == "TouchFling" then
									bx.CFrame = bB.CFrame * _cf(math.random(-1, 1) * 0.4, 0, math.random(-1, 1) * 0.4)
									bx.AssemblyLinearVelocity = _vn(bE * 0.25, bE * 0.35, bE * 0.25)
									bx.AssemblyAngularVelocity = _vn(bE, bE, bE)
								else
									bx.CFrame = bB.CFrame
									bx.AssemblyAngularVelocity = _vn(bE, bE, bE)
								end
							elseif bu and not a2("FlingTargetExt", _F) then
								bo.stopFling()
							end
							if a2("SpectatePlayer", _F) then
								local bD = workspace.CurrentCamera
								if bD and (not bC or bC.Health <= 0) and by then
									bD.CameraSubject = by
								end
							end
							if a2("ViewTargetStats", _F) then
								local bD = os.clock()
								if bD - bj.LastTargetStatsAt >= 0.25 then
									bj.LastTargetStatsAt = bD
									local bE = bo.inspectPlayer(bz)
									if bE then
										local bF = _sf(
											"%s | health %d / %d, walk speed %d | %.0fm",
											bE.player.DisplayName,
											bE.health,
											bE.maxHealth,
											bE.walkSpeed,
											_mx(0, bE.distance)
										)
										local bG = bE.rank > 0 and _sf(" | Rank %d (%s)", bE.rank, bE.role) or ""
										local bH = _sf("Rig: %s | Tool: %s%s", bE.rig, bE.tool, bG)
										if bs and type(bs.SetText) == "function" then
											_pc(bs.SetText, bs, bF)
										end
										if bt and type(bt.SetText) == "function" then
											_pc(bt.SetText, bt, bH)
										end
									else
										if bs and type(bs.SetText) == "function" then
											_pc(bs.SetText, bs, "No active target selected")
										end
										if bt and type(bt.SetText) == "function" then
											_pc(bt.SetText, bt, "Rig: -- | Tool: --")
										end
									end
								end
							end
						end
						function bo.sendChatMessage(bx)
							local by = br.trimString(bx)
							if #by == 0 then
								return _F, "Empty message"
							end
							if aT then
								local bz = aT:FindFirstChild("TextChannels")
								local bA = bz and bz:FindFirstChild("RBXGeneral")
								if bA and type(bA.SendAsync) == "function" then
									local ok = _pc(bA.SendAsync, bA, by)
									if ok then
										return _T, "TextChatService"
									end
								end
							end
							if aU then
								local bz = aU:FindFirstChild("DefaultChatSystemChatEvents")
								local bA = bz and bz:FindFirstChild("SayMessageRequest")
								if bA and bA:IsA("RemoteEvent") then
									local ok = _pc(bA.FireServer, bA, by, "All")
									if ok then
										return _T, "LegacyChat"
									end
								end
							end
							return _F, "No chat channel available"
						end
						function bo.recordChatLine(bx, by)
							local bz = _sf("[%s] %s: %s", os.date("%H:%M:%S"), _ts(bx), _ts(by))
							_tin(bj.ChatHistory, bz)
							if #bj.ChatHistory > 250 then
								_trm(bj.ChatHistory, 1)
							end
						end
						function bo.exportChatLogs()
							br.ensureFolders()
							local bx = a_("writefile")
							if not bx then
								bm("Chat Logs", "Executor has no writefile support", 3, "Warning")
								return _F
							end
							local by = _tcc(bj.ChatHistory, "\n")
							if #by == 0 then
								by = "-- No chat messages recorded yet --"
							end
							local ok = _pc(bx, bj.ChatLogFile, by)
							if ok then
								bm(
									"Chat Logs",
									"Saved " .. _ts(#bj.ChatHistory) .. " lines to " .. bj.ChatLogFile,
									4,
									"Success"
								)
								return _T
							end
							return _F
						end
						function bo.bindChatCapture()
							bl("LegacyChatCapture")
							bl("TextChatCapture")
							if aL then
								for _, bx in _ip(aL:GetPlayers()) do
									local by = "PlrChat_" .. _ts(bx.UserId)
									if not bi[by] and bx and bx.Chatted then
										bk(
											by,
											bx.Chatted:Connect(function(bz)
												if a2("CaptureChatLogs", _F) then
													bo.recordChatLine(bx.Name, bz)
												end
											end)
										)
									end
								end
							end
						end
						if aL then
							bk(
								"TargetRefreshJoin",
								aL.PlayerAdded:Connect(function(bx)
									bo.refreshPlayerDropdowns()
									if bx and bx.Chatted then
										bk(
											"PlrChat_" .. _ts(bx.UserId),
											bx.Chatted:Connect(function(by)
												if a2("CaptureChatLogs", _F) then
													bo.recordChatLine(bx.Name, by)
												end
											end)
										)
									end
								end)
							)
							bk(
								"TargetRefreshLeave",
								aL.PlayerRemoving:Connect(function(bx)
									if bx then
										bl("PlrChat_" .. _ts(bx.UserId))
									end
									task.defer(bo.refreshPlayerDropdowns)
								end)
							)
						end
						if be then
							local bx = UI.ensureGroupbox(be, "Attach, Orbit & Inspector", "crosshair")
							if bx then
								UI.addDropdownSafe(bx, "AttachTargetPlayer", {
									Text = "Attach Target",
									Description = "Optional override target for Attach / Orbit / Inspect",
									Values = bo.buildDropdownList(),
									Default = "--",
									Multi = _F,
									Callback = function(by)
										bn("AttachTargetPlayer", _ts(by or "--"))
									end,
								})
								UI.addButtonSafe(bx, {
									Text = "Refresh Target Lists",
									Description = "Refreshes the player list",
									Callback = function()
										bo.refreshPlayerDropdowns()
										bm("Players", "Player dropdowns refreshed", 2, "Info")
									end,
								})
								UI.addDropdownSafe(bx, "AttachMode", {
									Text = "Attach Position",
									Values = { "Behind", "Front", "Above", "Under", "Right", "Left", "Lock Face" },
									Default = "Behind",
									Multi = _F,
									Callback = function(by)
										bn("AttachMode", _ts(by or "Behind"))
									end,
								})
								UI.addToggleSafe(bx, "AttachTarget", {
									Text = "Attach / Stick To Target",
									Description = "Continuously locks your position relative to the target",
									Default = _F,
									Callback = function(by)
										bn("AttachTarget", by)
									end,
								})
								UI.addSliderSafe(bx, "AttachOffsetX", {
									Text = "Attach Offset X",
									Default = 0,
									Min = -25,
									Max = 25,
									Decimals = 1,
									Callback = function(by)
										bn("AttachOffsetX", _tn(by) or 0)
									end,
								})
								UI.addSliderSafe(bx, "AttachOffsetY", {
									Text = "Attach Offset Y",
									Default = 0,
									Min = -25,
									Max = 25,
									Decimals = 1,
									Callback = function(by)
										bn("AttachOffsetY", _tn(by) or 0)
									end,
								})
								UI.addSliderSafe(bx, "AttachOffsetZ", {
									Text = "Attach Offset Z",
									Default = 3,
									Min = 0,
									Max = 25,
									Decimals = 1,
									Callback = function(by)
										bn("AttachOffsetZ", _tn(by) or 3)
									end,
								})
								UI.addButtonSafe(bx, {
									Text = "TP Behind Target",
									Callback = function()
										bo.teleportRelative("Behind")
									end,
								})
								UI.addButtonSafe(bx, {
									Text = "TP Above Target",
									Callback = function()
										bo.teleportRelative("Above")
									end,
								})
								UI.addButtonSafe(bx, {
									Text = "Client Bring Target",
									Description = "Pulls the target character in front of you locally",
									Callback = function()
										bo.bringTargetClient()
									end,
								})
								UI.addToggleSafe(bx, "OrbitExtEnabled", {
									Text = "Multi-Axis Orbiter",
									Description = "Orbits around the target using the selected axis & height",
									Default = _F,
									Callback = function(by)
										bn("OrbitExtEnabled", by)
									end,
								})
								UI.addDropdownSafe(bx, "OrbiterAxis", {
									Text = "Orbiter Axis",
									Values = { "XZ Horizontal", "XY Vertical", "Figure-8" },
									Default = "XZ Horizontal",
									Multi = _F,
									Callback = function(by)
										bn("OrbiterAxis", _ts(by or "XZ Horizontal"))
									end,
								})
								UI.addSliderSafe(bx, "OrbiterHeight", {
									Text = "Orbiter Height Offset",
									Default = 1.5,
									Min = -15,
									Max = 25,
									Decimals = 1,
									Callback = function(by)
										bn("OrbiterHeight", _tn(by) or 1.5)
									end,
								})
								UI.addDropdownSafe(bx, "FlingMode", {
									Text = "Fling Mode",
									Values = { "SpinVelocity", "BodyThrust", "TouchFling" },
									Default = "SpinVelocity",
									Multi = _F,
									Callback = function(by)
										bn("FlingMode", _ts(by or "SpinVelocity"))
									end,
								})
								UI.addSliderSafe(bx, "FlingPower", {
									Text = "Fling Power",
									Default = 12000,
									Min = 1000,
									Max = 30000,
									Decimals = 0,
									Callback = function(by)
										bn("FlingPower", _tn(by) or 12000)
									end,
								})
								UI.addToggleSafe(bx, "FlingTargetExt", {
									Text = "Fling Target (Configurable)",
									Description = "Uses Fling Mode & Fling Power and restores your safe position on stop",
									Default = _F,
									Callback = function(by)
										bn("FlingTargetExt", by)
										if not by then
											bo.stopFling()
										end
									end,
								})
								UI.addToggleSafe(bx, "ViewTargetStats", {
									Text = "Inspect Target Stats",
									Default = _T,
									Callback = function(by)
										bn("ViewTargetStats", by)
									end,
								})
								bs = UI.addLabelSafe(bx, "No active target selected")
								bt = UI.addLabelSafe(bx, "Rig: -- | Tool: --")
							end
							local by = UI.ensureGroupbox(be, "Chat Tools & Logging", "message-circle")
							if by then
								UI.addToggleSafe(by, "CaptureChatLogs", {
									Text = "Capture Chat Logs",
									Description = "Records server chat lines in memory for export",
									Default = _F,
									Callback = function(bz)
										bn("CaptureChatLogs", bz)
										if bz then
											bo.bindChatCapture()
										end
									end,
								})
								UI.addButtonSafe(by, {
									Text = "Send One Chat Message",
									Description = "Sends the Chat Message input once via TextChatService or Legacy Chat",
									Callback = function()
										local ok, bz = bo.sendChatMessage(a2("ChatSpammerMsg", "Katalyst on top"))
										if not ok then
											bm("Chat", bz or "Failed to send", 3, "Warning")
										end
									end,
								})
								UI.addButtonSafe(by, {
									Text = "Export chatlogs.txt",
									Description = "Writes captured chat logs to KatalystHub/Universal/chatlogs.txt",
									Callback = function()
										bo.exportChatLogs()
									end,
								})
							end
						end
					end
					do
						local bo = bh.Assistant
						local bq = bh.Sandbox
						local br = bh.Utils
						local UI = bh.UI
						local bs = nil
						local bt = nil
						local bu = {
							["Pollinations (Free)"] = {
								url = "https://text.pollinations.ai/openai",
								model = "openai",
								needsKey = _F,
							},
							["OpenAI"] = {
								url = "https://api.openai.com/v1/chat/completions",
								model = "gpt-4o-mini",
								needsKey = _T,
							},
							["Groq"] = {
								url = "https://api.groq.com/openai/v1/chat/completions",
								model = "openai/gpt-oss-120b",
								needsKey = _T,
							},
							["OpenRouter"] = {
								url = "https://openrouter.ai/api/v1/chat/completions",
								model = "openai/gpt-4o-mini",
								needsKey = _T,
							},
							["Gemini"] = {
								url = "https://generativelanguage.googleapis.com/v1beta/openai/chat/completions",
								model = "gemini-2.0-flash",
								needsKey = _T,
							},
							["LLM7"] = {
								url = "https://api.llm7.io/v1/chat/completions",
								model = "gpt-4o-mini",
								needsKey = _F,
							},
							["KEPLER"] = {
								url = "https://oai.endpoints.kepler.ai.cloud.ovh.net/v1/chat/completions",
								model = "gpt-oss-120b",
								needsKey = _T,
							},
							["Custom URL"] = { url = "", model = "gpt-4o-mini", needsKey = _F },
						}
						local function bw(bx)
							if bt and type(bt.SetText) == "function" then
								_pc(bt.SetText, bt, "Status: " .. _ts(bx))
							end
						end
						local function bx(by)
							if bs and type(bs.SetText) == "function" then
								local bz = _ts(by or "")
								if #bz > 340 then
									bz = _ssb(bz, 1, 337) .. "..."
								end
								_pc(bs.SetText, bs, bz)
							end
						end
						function bo.inspectTree(by, bz)
							local bA = by or aU or workspace
							if _tf(bA) ~= "Instance" then
								return "Invalid root instance"
							end
							local bB = {}
							local bC = 45
							local bD = _slw(br.trimString(bz or ""))
							local function bE(bF)
								if #bB >= bC then
									return _F
								end
								_tin(bB, bF)
								return _T
							end
							local function bF(bG, bH)
								local bI, bJ = _pc(bG.GetChildren, bG)
								if not bI or type(bJ) ~= "table" then
									return _T
								end
								if #bJ > 80 then
									return bE(_sf("%s: %d things inside", bG:GetFullName(), #bJ))
								end
								for _, bK in _ip(bJ) do
									local bL = bK:GetFullName()
									local bM = (bD == "") or _sfi(_slw(bL), bD, 1, _T) ~= nil
									if bK:IsA("ModuleScript") then
										if bM then
											if not bE(bL .. " (module)") then
												return _F
											end
										end
									elseif bK:IsA("RemoteEvent") or bK:IsA("RemoteFunction") then
										if bM then
											if not bE(bL .. " (" .. bK.ClassName .. ")") then
												return _F
											end
										end
									elseif bK:IsA("Folder") or bK:IsA("Configuration") or bK:IsA("Model") then
										if bM and bD ~= "" then
											if not bE(bL .. " (" .. bK.ClassName .. ")") then
												return _F
											end
										end
										if bH < 3 then
											if not bF(bK, bH + 1) then
												return _F
											end
										end
									elseif bM and bD ~= "" then
										if not bE(bL .. " (" .. bK.ClassName .. ")") then
											return _F
										end
									end
								end
								return _T
							end
							bF(bA, 0)
							if #bB == 0 then
								return "Nothing matched inside " .. bA:GetFullName()
							end
							return _tcc(bB, "\n")
						end
						function bo.readModuleOrData(by)
							local bz = br.resolveInstancePath(by)
							if not bz then
								return "Couldn't find: " .. _ts(by)
							end
							if bz:IsA("ValueBase") then
								return _sf("%s (%s) = %s", bz:GetFullName(), bz.ClassName, _ts(bz.Value))
							elseif bz:IsA("ModuleScript") then
								local bA, bB = _pc(require, bz)
								if not bA then
									return "require() failed: " .. _ts(bB)
								end
								if type(bB) ~= "table" then
									return _ts(bB)
								end
								local bC = {}
								local bD = 0
								for k, v in _pr(bB) do
									bD = bD + 1
									if bD <= 20 then
										_tin(bC, _ts(k) .. " = " .. _ts(v))
									end
								end
								return _sf("%s (%d keys):\n%s", bz:GetFullName(), bD, _tcc(bC, "\n"))
							end
							return bo.inspectTree(bz, "")
						end
						bo.TagHandlers = {
							find = function(by)
								local bz = br.trimString(by)
								local bA = {}
								for _, bB in _ip({ aU, workspace, aL }) do
									if bB then
										_tin(bA, bo.inspectTree(bB, bz))
									end
								end
								return _tcc(bA, "\n")
							end,
							look = function(by)
								local bz = br.trimString(by)
								if bz == "" then
									return bo.inspectTree(workspace, "")
								end
								local bA = br.resolveInstancePath(bz)
								if not bA then
									return "Path not found: " .. bz
								end
								return bo.inspectTree(bA, "")
							end,
							data = function(by)
								return bo.readModuleOrData(by)
							end,
							players = function()
								local by = {}
								if aL then
									for _, bz in _ip(aL:GetPlayers()) do
										local bA = bz.Character
										local bB = bA and bA:FindFirstChildOfClass("Humanoid")
										local bC = bB and _sf("%d/%d", _mf(bB.Health), _mf(bB.MaxHealth)) or "no char"
										_tin(by, _sf("%s (@%s) [%s]", bz.DisplayName, bz.Name, bC))
									end
								end
								return _tcc(by, "\n")
							end,
							stats = function()
								local by = a6()
								local bz = a5()
								local bA = bz and _sf("%.1f, %.1f, %.1f", bz.Position.X, bz.Position.Y, bz.Position.Z)
									or "none"
								local hp = by and _mf(by.Health) or 0
								local bB = by and _mf(by.MaxHealth) or 0
								local ws = by and _mf(by.WalkSpeed) or 0
								return _sf(
									"PlaceId=%d | JobId=%s | health %d / %d, walk speed %d | pos=%s",
									game.PlaceId,
									game.JobId,
									hp,
									bB,
									ws,
									bA
								)
							end,
						}
						function bo.resolveTags(by)
							local bz = {}
							local bA = {}
							for bB, bC in string.gmatch(_ts(by or ""), "%[%[%s*(%a+)%s*:?%s*(.-)%s*%]%]") do
								if #bz >= 3 then
									break
								end
								local fn = bo.TagHandlers[_slw(bB)]
								if fn then
									local ok, bD = _pc(fn, bC)
									local bE = bC ~= "" and (": " .. bC) or ""
									local bF = (ok and bD ~= nil) and _ts(bD) or "couldn't read that"
									_tin(bz, "[[" .. _slw(bB) .. bE .. "]]\n" .. bF)
									_tin(bA, bC ~= "" and bC or "you")
								end
							end
							if #bz == 0 then
								return nil, nil
							end
							return _tcc(bz, "\n\n"), _tcc(bA, ", ")
						end
						function bo.executeSlashOrPrompt(by)
							local bz = br.trimString(by)
							if bz == "" then
								return _F, "Enter a prompt, [[tag]], or /command"
							end
							if _ssb(bz, 1, 1) == "/" then
								local bA, bB = bz:match("^/(%S+)%s*(.-)$")
								bA = _slw(bA or "")
								if bA == "help" then
									local bC =
										"Commands: /speed <n>, /freeze, /noclip, /jump, /yeet, /spin, /sit, /ragdoll, /size <n>, /invisible, /bighead, /tp <x y z>, /reset"
									bx(bC)
									return _T, bC
								elseif bA == "speed" then
									local bC = _tn(bB)
									local ok, bD = bq.runCommand("speed", { on = bC ~= nil, n = bC or 50 })
									bx(bD)
									return ok, bD
								elseif bA == "size" then
									local bC = _tn(bB) or 1
									local ok, bD = bq.runCommand("size", { scale = bC })
									bx(bD)
									return ok, bD
								elseif bA == "tp" then
									local bC = br.parseXYZ(bB)
									if bC then
										bh.Teleport.teleportToPosition(bC)
										local bD = _sf("Teleported to %.1f, %.1f, %.1f", bC.X, bC.Y, bC.Z)
										bx(bD)
										return _T, bD
									end
									return _F, "Usage: /tp x y z"
								elseif bq.Commands[bA] then
									local bC = _T
									if _slw(bB) == "off" or _slw(bB) == "false" then
										bC = _F
									end
									local ok, bD = bq.runCommand(bA, { on = bC, text = bB })
									bx(bD)
									return ok, bD
								end
							end
							local bA = bo.resolveTags(bz)
							if bA and not _sfi(bz, "%s+") or (bA and bz:match("^%[%[.-%]%]$")) then
								bw("Inspected")
								bx(bA)
								bj.AssistantLastScript = bA
								return _T, bA
							end
							if bj.AssistantBusy then
								return _F, "Assistant is busy"
							end
							local bB = bc()
							if not bB or not aP then
								if bA then
									bx(bA)
									return _T, bA
								end
								local bC = "Your executor has no HTTP support."
								bx(bC)
								return _F, bC
							end
							local bC = _ts(a2("ZeroAIProvider", "Pollinations (Free)"))
							local bD = bu[bC] or bu["Pollinations (Free)"]
							local bE = bC == "Custom URL" and br.trimString(a2("ZeroCustomEndpoint", "")) or bD.url
							if bE == "" then
								bm("Zero Assistant", "Enter a Custom URL endpoint first", 3, "Warning")
								return _F, "Missing Custom URL"
							end
							local bF = br.trimString(a2("ZeroAPIKey", ""))
							if bD.needsKey and bF == "" then
								bm(
									"Zero Assistant",
									bC .. " requires an API key (kept local in settings)",
									4,
									"Warning"
								)
								return _F, "Missing API key"
							end
							bj.AssistantBusy = _T
							bj.AssistantTurn = bj.AssistantTurn + 1
							bw("Thinking")
							local bG = bA and (bz .. "\n\nContext:\n" .. bA) or bz
							_tin(bj.AssistantHistory, { role = "user", content = bG })
							if #bj.AssistantHistory > 12 then
								_trm(bj.AssistantHistory, 1)
							end
							local bH = {
								{
									role = "system",
									content = "Yo, I'm Zero. You can read the game like Dex. When the answer depends on this game's details, reply concisely using real instance names.",
								},
							}
							for _, m in _ip(bj.AssistantHistory) do
								_tin(bH, m)
							end
							_tks(function()
								local bI = { ["Content-Type"] = "application/json" }
								if bF ~= "" then
									bI["Authorization"] = "Bearer " .. bF
								end
								local bJ = aP:JSONEncode({ model = bD.model, messages = bH, temperature = 0.4 })
								local bK, bL = _pc(bB, { Url = bE, Method = "POST", Headers = bI, Body = bJ })
								bj.AssistantBusy = _F
								if not bK or type(bL) ~= "table" or (bL.StatusCode and bL.StatusCode >= 400) then
									bw("Error")
									bx("Request failed (" .. _ts(bL and bL.StatusCode or bL) .. ")")
									return
								end
								local bM = _ts(bL.Body or "")
								local bN, bO = _pc(aP.JSONDecode, aP, bM)
								if bN and type(bO) == "table" and type(bO.choices) == "table" and bO.choices[1] then
									local bP = bO.choices[1].message
									if type(bP) == "table" and type(bP.content) == "string" then
										bM = bP.content
									end
								end
								_tin(bj.AssistantHistory, { role = "assistant", content = bM })
								local bP = bM:match("```lua[u]?\n(.-)```") or bM:match("```\n(.-)```")
								if bP and #bP > 0 then
									bj.AssistantLastScript = bP
								else
									bj.AssistantLastScript = bM
								end
								bw("Ready")
								bx(bM)
							end)
							return _T, "Dispatched"
						end
						if be then
							local by = UI.ensureGroupbox(be, "Zero Assistant & Sandbox", "terminal")
							if by then
								UI.addDropdownSafe(by, "ZeroAIProvider", {
									Text = "AI Service",
									Description = "Provider used for Zero Assistant prompts",
									Values = {
										"Pollinations (Free)",
										"OpenAI",
										"Groq",
										"OpenRouter",
										"Gemini",
										"LLM7",
										"KEPLER",
										"Custom URL",
									},
									Default = "Pollinations (Free)",
									Multi = _F,
									Callback = function(bz)
										bn("ZeroAIProvider", _ts(bz or "Pollinations (Free)"))
									end,
								})
								UI.addInputSafe(by, "ZeroCustomEndpoint", {
									Text = "Custom URL",
									Default = "",
									Placeholder = "https://.../v1/chat/completions",
									Callback = function(bz)
										bn("ZeroCustomEndpoint", _ts(bz or ""))
									end,
								})
								UI.addInputSafe(by, "ZeroAPIKey", {
									Text = "API Key (Local Only)",
									Description = "Kept in your settings file and only sent to that service. Don't share your config with it in",
									Default = "",
									Placeholder = "sk-...",
									Callback = function(bz)
										bn("ZeroAPIKey", _ts(bz or ""))
									end,
								})
								UI.addInputSafe(by, "ZeroPromptInput", {
									Text = "Command / Tag / Prompt",
									Default = "",
									Placeholder = "/speed 80 | [[look: Workspace]] | Ask Zero...",
									Callback = function(bz)
										bn("ZeroPromptInput", _ts(bz or ""))
									end,
								})
								UI.addButtonSafe(by, {
									Text = "Run Zero Command / Query",
									Callback = function()
										local ok, bz = bo.executeSlashOrPrompt(a2("ZeroPromptInput", ""))
										if not ok and bz then
											bm("Zero Assistant", bz, 3, "Warning")
										end
									end,
								})
								UI.addButtonSafe(by, {
									Text = "Run Last Code / Output",
									Callback = function()
										local ok, bz = bq.runSource(bj.AssistantLastScript)
										bm("Zero Sandbox", bz or "Done", 3, ok and "Success" or "Warning")
									end,
								})
								UI.addButtonSafe(by, {
									Text = "Save Script To Workspace",
									Callback = function()
										bq.saveGeneratedScript(bj.AssistantLastScript, "")
									end,
								})
								bt = UI.addLabelSafe(by, "Status: Yo, I'm Zero.")
								bs = UI.addLabelSafe(by, "Use /help, [[find: name]], [[look: Workspace]], or [[stats]]")
							end
						end
					end
					do
						local bo = bh.Panels
						local bq = bh.Utils
						local UI = bh.UI
						local br = {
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
						local bs = nil
						local bt = nil
						local bu = nil
						function bo.probeCompatibility()
							local bw = 0
							local bx = {}
							for _, by in _ip(br) do
								if a_(by) ~= nil then
									bw = bw + 1
								else
									_tin(bx, by)
								end
							end
							local by = _pc(function()
								return type(game.HttpGet) == "function"
							end)
							if by then
								bw = bw + 1
							else
								_tin(bx, "HttpGet")
							end
							local bz = #br + 1
							local bA = _mf((bw / bz) * 100)
							local bB = bq.formatExecutorName()
							local bC = { executor = bB, supported = bw, total = bz, percent = bA, missing = bx }
							bj.CompatibilityReport = bC
							return bC
						end
						function bo.loadAnnouncementsSeen()
							local bw = bq.readJsonFile(bj.AnnouncementsFile, {})
							local bx = os.time()
							local by = {}
							if #bw > 0 then
								for _, id in _ip(bw) do
									local bz = _tn(id)
									if bz then
										by[bz] = bx
									end
								end
							else
								for k, v in _pr(bw) do
									local bz = _tn(k)
									if bz then
										by[bz] = _tn(v) or 0
									end
								end
							end
							bj.AnnouncementsSeen = by
							return by
						end
						function bo.saveAnnouncementsSeen()
							local bw = {}
							for k, v in _pr(bj.AnnouncementsSeen) do
								bw[_ts(k)] = v
							end
							return bq.writeJsonFile(bj.AnnouncementsFile, bw)
						end
						function bo.loadCollapsedCards()
							return bq.readJsonFile(bj.CollapseFile, {})
						end
						function bo.saveCollapsedCards(bw)
							return bq.writeJsonFile(bj.CollapseFile, bw or {})
						end
						function bo.loadCardLayout()
							return bq.readJsonFile(bj.LayoutFile, {})
						end
						function bo.saveCardLayout(bw)
							return bq.writeJsonFile(bj.LayoutFile, bw or {})
						end
						function bo.pickShortestColumn(bw)
							if type(bw) ~= "table" or type(bw.Columns) ~= "table" or type(bw.Lists) ~= "table" then
								return nil
							end
							local c1 = bw.Columns[1]
							local c2 = bw.Columns[2]
							if not c1 then
								return c2
							elseif not c2 then
								return c1
							end
							local l1 = bw.Lists[c1]
							local l2 = bw.Lists[c2]
							if l1 and l2 and l1.AbsoluteContentSize.Y <= l2.AbsoluteContentSize.Y then
								return c1
							end
							return c2
						end
						function bo.arrangeHomeColumns(bw, bx)
							local by = aG and aG.Home
							if type(by) ~= "table" or type(by.Groupboxes) ~= "table" or not bx then
								return _F
							end
							for bz, bA in _ip(bw or {}) do
								for _, gb in _ip(by.Groupboxes) do
									if gb.Name == bA and gb.Card then
										gb.HomeColumn = bx
										gb.HomeOrder = bz
										gb.Card.Parent = bx
										gb.Card.LayoutOrder = bz
									end
								end
							end
							return _T
						end
						function bo.resetCardLayout(bw, bx)
							local by = bo.loadCardLayout()
							by[bw] = nil
							bo.saveCardLayout(by)
							if bx and bx.Card and bx.HomeColumn then
								bx.Card.Parent = bx.HomeColumn
								bx.Card.LayoutOrder = bx.HomeOrder or 1
							end
						end
						function bo.resolveAssetUrl(bw, bx)
							local v = bq.trimString(bw)
							if v:match("^%d+$") then
								if bx then
									return "rbxthumb://type=Asset&id=" .. v .. "&w=150&h=150"
								end
								return "rbxassetid://" .. v
							elseif v:match("^https?://") then
								return bo.cacheRemoteImage(v) or v
							end
							return v
						end
						function bo.cacheRemoteImage(bw)
							local bx = a_("isfile")
							local by = a_("writefile")
							local bz = a_("getcustomasset")
							if not bx or not by or not bz then
								return nil
							end
							bq.ensureFolders()
							local bA = 5381
							local s = _ts(bw or "")
							for i = 1, #s do
								bA = (bA * 33 + string.byte(s, i)) % 4294967296
							end
							local bB = _sfi(_slw(s), "%.jpe?g") and "jpg" or "png"
							local bC = _sf("%s/%08x.%s", bj.AssetsFolder, bA, bB)
							local bD, bE = _pc(bx, bC)
							if bD and bE then
								local bF, bG = _pc(bz, bC)
								if bF and bG then
									return bG
								end
							end
							local bF, bG = _pc(game.HttpGet, game, s)
							if bF and type(bG) == "string" and #bG > 0 then
								if _pc(by, bC, bG) then
									local bH, bI = _pc(bz, bC)
									if bH and bI then
										return bI
									end
								end
							end
							return nil
						end
						function bo.getProfileInfo()
							if bj.ProfileCache then
								return bj.ProfileCache
							end
							local bw = aZ and aZ.UserId or 1
							local bx = _sf("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", bw)
							if aL and type(aL.GetUserThumbnailAsync) == "function" then
								local ok, by = _pc(
									aL.GetUserThumbnailAsync,
									aL,
									bw,
									Enum.ThumbnailType.HeadShot,
									Enum.ThumbnailSize.Size48x48
								)
								if ok and type(by) == "string" and #by > 0 then
									bx = by
								end
							end
							local by = bq.maskName(aZ and aZ.Name or "Player")
							bj.ProfileCache = {
								userId = bw,
								name = aZ and aZ.Name or "Player",
								displayName = aZ and aZ.DisplayName or "Player",
								maskedName = by,
								thumbnail = bx,
							}
							return bj.ProfileCache
						end
						function bo.buildPlayerRoster()
							local bw = {}
							if not aL then
								return bw
							end
							for _, bx in _ip(aL:GetPlayers()) do
								if bx ~= aZ then
									local by = (bx.DisplayName ~= bx.Name) and (" (@" .. bx.Name .. ")") or ""
									_tin(bw, bx.DisplayName .. by)
								end
							end
							table.sort(bw)
							return bw
						end
						function bo.submitFeedback(bw, bx)
							local by = bq.trimString(bx)
							if #by < 3 then
								bm("Feedback", "Write at least a few words first", 3, "Warning")
								return _F
							end
							local bz = (bw == "bug") and "bug" or "idea"
							local bA = (bz == "bug") and bj.BugLogFile or bj.SuggestionLogFile
							local bB = bq.readJsonFile(bA, {})
							_tin(
								bB,
								{
									kind = bz,
									message = by,
									placeId = game.PlaceId,
									executor = bq.formatExecutorName(),
									timestamp = os.time(),
								}
							)
							bq.writeJsonFile(bA, bB)
							local bC = bc()
							if not bC or not aP then
								bm(
									"Feedback",
									"Your executor can't send it, post it in the Discord instead (saved locally)",
									4,
									"Warning"
								)
								return _F
							end
							_tks(function()
								local bD = aP:JSONEncode({
									type = bz,
									message = by,
									placeId = game.PlaceId,
									jobId = game.JobId,
									executor = bq.formatExecutorName(),
									version = bj.Version,
								})
								local ok, bE = _pc(
									bC,
									{
										Url = bj.ApiBase .. "/v1/event",
										Method = "POST",
										Headers = { ["Content-Type"] = "application/json" },
										Body = bD,
									}
								)
								if ok and type(bE) == "table" and (not bE.StatusCode or bE.StatusCode < 400) then
									bm(
										"Feedback",
										(bz == "bug" and "Bug report" or "Suggestion") .. " sent to Katalyst team",
										3,
										"Success"
									)
								else
									bm("Feedback", "Saved locally; couldn't reach remote server", 4, "Warning")
								end
							end)
							return _T
						end
						function bo.copyDiscordInvite()
							local bw = a_("setclipboard")
							if bw then
								_pc(bw, bj.DiscordInvite)
								bm("Discord", "Archive link copied: " .. bj.DiscordInvite, 3, "Success")
								return _T
							end
							bm("Discord", bj.DiscordInvite, 5, "Info")
							return _F
						end
						function bo.captureCleanScreenshot()
							if not aY or type(aY.CaptureScreenshot) ~= "function" then
								bm("Screenshot", "Screenshots don't work here", 3, "Warning")
								return _F, "Screenshots don't work here"
							end
							local bw = {}
							if aG and aG.Gui and aG.Gui.Enabled then
								aG.Gui.Enabled = _F
								_tin(bw, aG.Gui)
							end
							if aF and aF.PopupGui and aF.PopupGui.Enabled then
								aF.PopupGui.Enabled = _F
								_tin(bw, aF.PopupGui)
							end
							_tkw(0.05)
							local ok = _pc(aY.CaptureScreenshot, aY, function()
								for _, bx in _ip(bw) do
									if _tf(bx) == "Instance" then
										bx.Enabled = _T
									end
								end
							end)
							if not ok then
								for _, bx in _ip(bw) do
									if _tf(bx) == "Instance" then
										bx.Enabled = _T
									end
								end
								bm("Screenshot", "Screenshots don't work here", 3, "Warning")
								return _F
							end
							return _T
						end
						function bo.stepHomePanels()
							local bw = os.clock()
							if bw - bj.LastStatsTick < 1.0 then
								return
							end
							bj.LastStatsTick = bw
							local bx = aL and #aL:GetPlayers() or 0
							local by = aL and aL.MaxPlayers or 0
							local bz = bq.formatDuration(workspace.DistributedGameTime or (bw - bj.SessionStartedAt))
							local bA, bB = _F, 0
							if aX and type(aX.GetTotalMemoryUsageMb) == "function" then
								bA, bB = _pc(aX.GetTotalMemoryUsageMb, aX)
							end
							local bC = (bA and _tn(bB)) and _mf(_tn(bB)) or 0
							if bs and type(bs.SetText) == "function" then
								_pc(bs.SetText, bs, _sf("Players: %d/%d | Server Age: %s | Mem: %d MB", bx, by, bz, bC))
							end
							if bu and type(bu.SetText) == "function" then
								local bD = bo.buildPlayerRoster()
								local bE = #bD > 0 and _tcc({ bD[1], bD[2], bD[3] }, ", ") or "Only you in server"
								_pc(bu.SetText, bu, _sf("Roster (%d): %s", #bD, bE))
							end
						end
						if bd then
							local bw = UI.ensureGroupbox(bd, "Hub Diagnostics & Feedback", "activity")
							if bw then
								local bx = bo.probeCompatibility()
								bs = UI.addLabelSafe(bw, "Players: -- | Server Age: -- | Mem: -- MB")
								bt = UI.addLabelSafe(
									bw,
									_sf(
										"Executor: %s | Compat: %d%% (%d/%d)",
										bx.executor,
										bx.percent,
										bx.supported,
										bx.total
									)
								)
								bu = UI.addLabelSafe(bw, "Roster: scanning...")
								UI.addButtonSafe(bw, {
									Text = "Re-Run Compatibility Probe",
									Callback = function()
										local r = bo.probeCompatibility()
										local by = #r.missing > 0 and (" | Missing: " .. _tcc(r.missing, ", "))
											or " | All APIs OK"
										local bz = _sf(
											"Executor: %s | Compat: %d%% (%d/%d)%s",
											r.executor,
											r.percent,
											r.supported,
											r.total,
											by
										)
										if bt and type(bt.SetText) == "function" then
											_pc(bt.SetText, bt, bz)
										end
										bm("Compatibility", bz, 4, "Info")
									end,
								})
								UI.addInputSafe(bw, "BugReportInput", {
									Text = "Bug Report",
									Default = "",
									Placeholder = "Describe what broke...",
									Callback = function(by)
										bn("BugReportInput", _ts(by or ""))
									end,
								})
								UI.addButtonSafe(bw, {
									Text = "Submit Bug Report",
									Description = "Write what broke, it goes straight to the Katalyst team",
									Callback = function()
										bo.submitFeedback("bug", a2("BugReportInput", ""))
									end,
								})
								UI.addInputSafe(bw, "SuggestionInput", {
									Text = "Suggestion",
									Default = "",
									Placeholder = "Write your idea...",
									Callback = function(by)
										bn("SuggestionInput", _ts(by or ""))
									end,
								})
								UI.addButtonSafe(bw, {
									Text = "Write a Suggestion",
									Description = "Your idea goes straight to the Katalyst team",
									Callback = function()
										bo.submitFeedback("idea", a2("SuggestionInput", ""))
									end,
								})
								UI.addButtonSafe(bw, {
									Text = "Copy Discord Invite",
									Description = "Copies the server invite",
									Callback = function()
										bo.copyDiscordInvite()
									end,
								})
								UI.addButtonSafe(bw, {
									Text = "Clean Screenshot",
									Description = "Temporarily hides hub UI and captures a screenshot",
									Callback = function()
										bo.captureCleanScreenshot()
									end,
								})
							end
						end
						bo.loadAnnouncementsSeen()
					end
					do
						if aZ and type(bh.Target.bindChatCapture) == "function" then
							bh.Target.bindChatCapture()
						end
						S.StepHooks = S.StepHooks or {}
						_tin(S.StepHooks, {
							name = "SafetyTargetExt_WatchdogsAndSafety",
							fn = function(dt)
								if S.Unloaded or (aF and aF.Unloaded) then
									return
								end
								bh.Watchdogs.stepWatchdogs()
								bh.Safety.stepAntiFling()
								bh.Safety.stepVoidAndRetreat()
								bh.Sandbox.stepSandbox(dt)
								bh.Target.stepTargetActions(dt)
								bh.Panels.stepHomePanels()
							end,
						})
						S.RenderHooks = S.RenderHooks or {}
						_tin(S.RenderHooks, {
							name = "SafetyTargetExt_RenderAttach",
							fn = function()
								if S.Unloaded or (aF and aF.Unloaded) then
									return
								end
								if a2("AttachTarget", _F) then
									local bo = bh.Target.resolveActiveTarget()
									local bq = bo and bo.Character and bo.Character:FindFirstChild("HumanoidRootPart")
									local br = a5()
									if bq and br then
										br.CFrame = bh.Target.computeAttachCFrame(bq)
									end
								end
							end,
						})
						S.UnloadHooks = S.UnloadHooks or {}
						_tin(S.UnloadHooks, function()
							bn("StaffWatchdog", _F)
							bn("ScanAntiCheatScripts", _F)
							bn("ProximityWatchdog", _F)
							bn("AntiFling", _F)
							bn("AntiKick", _F)
							bn("AntiKillParts", _F)
							bn("AntiAFKExtended", _F)
							bn("AttachTarget", _F)
							bn("OrbitExtEnabled", _F)
							bn("FlingTargetExt", _F)
							bn("WearCharacter", _F)
							bh.Safety.restoreAntiFlingParts()
							bh.Safety.restoreKillParts()
							bh.Teleport.removeClickTPTool()
							bh.Target.stopFling()
							_pc(bh.Sandbox.runCommand, "reset", {})
							for bo in _pr(bi) do
								bl(bo)
							end
						end)
					end
				end
			end)()
			if type(aD) == "function" then
				aD(aC)
			end
		end
		do
			local aD = (function()
				return function(aE)
					if type(aE) ~= "table" then
						return
					end
					local aF = aE.Library
					local aG = aE.Window
					local aH = aE.Tabs or {}
					local S = aE.S or {}
					local aI = aE.State or S.State or {}
					local aJ = aE.Connections or S.Connections or {}
					local aK = aE.ESPObjects or {}
					local aL = aE.ServerIdMap or {}
					local aM = aE.HiddenMapCache or {}
					local aN = aE.PromptCache or {}
					local aO = aE.NameCache or {}
					S.State = S.State or aI
					S.Connections = S.Connections or aJ
					S.TempConnections = S.TempConnections or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					local aP = aE.CLEAN_SLUG or "KatalystHub_Universal_Fallback"
					local aQ = aE.VisualsExt or {}
					aE.VisualsExt = aQ
					aQ._RegisteredButtons = aQ._RegisteredButtons or {}
					local aR = {}
					local aS = {}
					local aT = {}
					local aU = {}
					local aV = {}
					local aW = {}
					local aX = {}
					local aY = {
						Unloaded = _F,
						Conns = {},
						StepTimers = { WorldESP = 0, Watchdogs = 0, KickTimer = 0, Ticker = 0, Streamer = 0, Weather = 0 },
						RainbowHue = 0,
						DrawingPool = {},
						DrawingFont = nil,
						DrawingSupported = nil,
						CursorDrawing = nil,
						WorldESPEntries = {},
						WorldESPFolder = nil,
						SmoothCam = {
							Active = _F,
							CFrame = nil,
							TargetCFrame = nil,
							Yaw = 0,
							Pitch = 0,
							OrigCamType = nil,
							OrigSubject = nil,
						},
						GraphicsOrig = {
							Saved = _F,
							Parts = _sm({}, { __mode = "k" }),
							Effects = _sm({}, { __mode = "k" }),
							Lighting = nil,
						},
						No3DRenderActive = _F,
						HideScreenGui = nil,
						TickerGui = nil,
						TickerLabels = {},
						WeatherPart = nil,
						WeatherEmitter = nil,
						WeatherOrigAtmosphere = nil,
						Character = { Active = _F, SavedDesc = nil, BundleCache = {}, Busy = _F, Conn = nil },
						Streamer = {
							Active = _F,
							NameMap = {},
							DisplayMap = {},
							CustomUserMap = {},
							CustomDisplayMap = {},
							SavedTexts = _sm({}, { __mode = "k" }),
							TextConns = _sm({}, { __mode = "k" }),
							HiddenAccessories = {},
							DescAddedConn = nil,
							PlayerAddedConn = nil,
							Counter = 0,
						},
						KickTimer = { Active = _F, Deadline = 0, Label = nil },
						ServerBrowser = {
							FilteredList = {},
							FilteredMap = {},
							RecentList = {},
							RecentMap = {},
							PlaceList = {},
							PlaceMap = {},
							StaffAlerted = {},
							ProximityAlerted = {},
							AntiKickInstalled = _F,
							AntiKickEnabled = _F,
							OrigNamecall = nil,
							RejoinChecked = _F,
						},
						Webhook = {
							UsedTimestamps = {},
							ReadyAt = 0,
							PerMinute = 18,
							DeathConn = nil,
							DeathCharConn = nil,
							JoinConn = nil,
							LeaveConn = nil,
						},
						FpsFrames = 0,
						FpsAccum = 0,
						CurrentFps = 60,
						OrigMinZoom = nil,
					}
					aQ.Util = aR
					aQ.DrawingESP = aS
					aQ.WorldESP = aT
					aQ.World = aU
					aQ.Identity = aV
					aQ.Server = aW
					aQ.Webhook = aX
					aQ.Runtime = aY
					aQ.State = aI
					local aZ = nil
					local a0 = nil
					local a1 = nil
					local a2 = nil
					local a3 = nil
					local a4 = nil
					local a5 = nil
					local a6 = nil
					local a7 = nil
					local a8 = nil
					local a9 = nil
					local a_ = nil
					local ba = nil
					local bc = nil
					local bd = nil
					local be = nil
					do
						local bf = nil
						do
							local gg = (type(getgenv) == "function" and getgenv)
								or (type(_G) == "table" and _rg(_G, "getgenv"))
								or nil
							if type(gg) == "function" then
								local ok, bh = _pc(gg)
								if ok and type(bh) == "table" then
									bf = bh
								end
							end
						end
						function aR.resolveExec(bh)
							if type(bh) ~= "string" or bh == "" then
								return nil
							end
							if type(bf) == "table" then
								local bi = _rg(bf, bh)
								if bi ~= nil then
									return bi
								end
							end
							if type(getfenv) == "function" then
								local bi, bj = _pc(getfenv, 0)
								if bi and type(bj) == "table" then
									local fv = _rg(bj, bh)
									if fv ~= nil then
										return fv
									end
								end
							end
							if type(_G) == "table" then
								return _rg(_G, bh)
							end
							return nil
						end
						function aR.cloneref(bh)
							if _tf(bh) ~= "Instance" then
								return bh
							end
							local cr = aR.resolveExec("cloneref")
							if type(cr) == "function" then
								local ok, bi = _pc(cr, bh)
								if ok and _tf(bi) == "Instance" then
									return bi
								end
							end
							return bh
						end
						function aR.getService(bh)
							if game and type(game.GetService) == "function" then
								local ok, bi = _pc(game.GetService, game, bh)
								if ok and bi then
									return aR.cloneref(bi)
								end
							end
							return nil
						end
						aZ = aE.Players or aR.getService("Players")
						a0 = aE.RunService or aR.getService("RunService")
						a1 = aE.UserInputService or aR.getService("UserInputService")
						a2 = aE.Lighting or aR.getService("Lighting")
						a3 = aE.TeleportService or aR.getService("TeleportService")
						a4 = aE.HttpService or aR.getService("HttpService")
						a5 = aE.TweenService or aR.getService("TweenService")
						a6 = aE.GuiService or aR.getService("GuiService")
						a7 = aR.getService("Stats")
						a8 = aR.getService("MarketplaceService")
						a9 = aR.getService("AssetService")
						a_ = aR.getService("CoreGui")
						ba = aE.LocalPlayer or (aZ and aZ.LocalPlayer) or nil
						bc = aE.safeCall
							or function(bh, fn, ...)
								if type(fn) ~= "function" then
									return _F, "invalid callback"
								end
								local ok, bi, bj = _pc(fn, ...)
								if not ok then
									warn("[KatalystHub:" .. _ts(aP) .. ":M03:" .. _ts(bh) .. "] " .. _ts(bi))
								end
								return ok, bi, bj
							end
						bd = aE.clearConnection
							or function(bh)
								local bi = aJ[bh]
								if
									bi
									and (
										_tf(bi) == "RBXScriptConnection"
										or (type(bi) == "table" and type(bi.Disconnect) == "function")
									)
								then
									_pc(function()
										bi:Disconnect()
									end)
								end
								aJ[bh] = nil
							end
						be = aE.getFlag
							or function(bh, bi)
								if type(aI) == "table" and aI[bh] ~= nil then
									return aI[bh]
								end
								if aF and type(aF.Flags) == "table" and aF.Flags[bh] ~= nil then
									return aF.Flags[bh]
								end
								if aF and type(aF.Options) == "table" then
									local bj = aF.Options[bh]
									if type(bj) == "table" and bj.Value ~= nil then
										return bj.Value
									end
								end
								if aF and type(aF.Toggles) == "table" then
									local bj = aF.Toggles[bh]
									if type(bj) == "table" and bj.Value ~= nil then
										return bj.Value
									end
								end
								return bi
							end
						function aR.isFlagMissing(bh)
							if not aF then
								return _F
							end
							local bi = aF.Options
							local bj = aF.Toggles
							return (bi == nil or bi[bh] == nil) and (bj == nil or bj[bh] == nil)
						end
						function aR.notify(bh, bi, bj, bk)
							if aF and type(aF.Notify) == "function" then
								_pc(
									aF.Notify,
									aF,
									{ Title = _ts(bh or "Katalyst"), Description = _ts(bi or ""), Time = _tn(bj) or 3, Type = bk }
								)
							end
						end
						function aR.trackConn(bh)
							if bh then
								_tin(aY.Conns, bh)
							end
							return bh
						end
						function aR.disconnectAll()
							for i = #aY.Conns, 1, -1 do
								local c = aY.Conns[i]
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
								aY.Conns[i] = nil
							end
						end
						function aR.getWorkspace()
							if workspace ~= nil then
								return workspace
							end
							return aR.getService("Workspace")
						end
						function aR.getCamera()
							local ws = aR.getWorkspace()
							if ws then
								return ws.CurrentCamera
							end
							return nil
						end
						function aR.getGuiParent()
							local bh = aR.resolveExec("gethui")
							if type(bh) == "function" then
								local ok, ui = _pc(bh)
								if ok and _tf(ui) == "Instance" then
									return ui
								end
							end
							if a_ then
								local bi = _pc(function()
									local bj = _iw("Folder")
									bj.Parent = a_
									bj:Destroy()
								end)
								if bi then
									return a_
								end
							end
							if ba then
								local pg = ba:FindFirstChildOfClass("PlayerGui")
								if pg then
									return pg
								end
							end
							return a_
						end
						function aR.getCharacter(bh)
							local bi = bh or ba
							if bi and _tf(bi) == "Instance" then
								return bi.Character
							end
							return nil
						end
						function aR.getRoot(bh)
							local bi = aR.getCharacter(bh)
							if bi then
								return bi:FindFirstChild("HumanoidRootPart")
									or bi:FindFirstChild("Torso")
									or bi:FindFirstChild("UpperTorso")
							end
							return nil
						end
						function aR.getHumanoid(bh)
							local bi = aR.getCharacter(bh)
							if bi then
								return bi:FindFirstChildOfClass("Humanoid")
							end
							return nil
						end
						function aR.getHttpRequestFn()
							local bh = aR.resolveExec("request") or aR.resolveExec("http_request")
							if type(bh) == "function" then
								return bh
							end
							local bi = aR.resolveExec("syn")
							if type(bi) == "table" and type(bi.request) == "function" then
								return bi.request
							end
							local bj = aR.resolveExec("http")
							if type(bj) == "table" and type(bj.request) == "function" then
								return bj.request
							end
							local bk = aR.resolveExec("fluxus")
							if type(bk) == "table" and type(bk.request) == "function" then
								return bk.request
							end
							return nil
						end
						function aR.httpGet(bh)
							if type(bh) ~= "string" or bh == "" then
								return _F, nil
							end
							local bi = aR.getHttpRequestFn()
							if type(bi) == "function" then
								local ok, bj = _pc(bi, { Url = bh, Method = "GET" })
								if
									ok
									and type(bj) == "table"
									and bj.StatusCode == 200
									and type(bj.Body) == "string"
								then
									return _T, bj.Body, bj.StatusCode
								elseif ok and type(bj) == "table" then
									return _F, bj.Body, bj.StatusCode
								end
							end
							if game and type(game.HttpGet) == "function" then
								local ok, bj = _pc(game.HttpGet, game, bh)
								if ok and type(bj) == "string" then
									return _T, bj, 200
								end
							end
							return _F, nil, 0
						end
						function aR.trim(s)
							if type(s) ~= "string" then
								return ""
							end
							local bh = s:gsub("%c", "")
							local bi = bh:match("^%s*(.-)%s*$")
							return bi or ""
						end
						function aR.parseCommaMap(bh)
							local bi = {}
							if type(bh) ~= "string" then
								return bi
							end
							for bj in string.gmatch(bh, "[^,]+") do
								local bk = _slw(aR.trim(bj))
								if #bk > 0 then
									bi[bk] = _T
								end
							end
							return bi
						end
						function aR.formatDuration(bh)
							local bi = _mx(0, _mf(_tn(bh) or 0))
							local bj = _mf(bi / 3600)
							local bk = _mf((bi % 3600) / 60)
							local bl = bi % 60
							if bj > 0 then
								return _sf("%dh %02dm %02ds", bj, bk, bl)
							elseif bk > 0 then
								return _sf("%dm %02ds", bk, bl)
							end
							return _sf("%ds", bl)
						end
						function aR.hasDrawing()
							if aY.DrawingSupported ~= nil then
								return aY.DrawingSupported
							end
							local bh = aR.resolveExec("Drawing")
							if type(bh) == "table" and type(bh.new) == "function" then
								local ok, bi = _pc(bh.new, "Line")
								if ok and bi then
									_pc(function()
										bi.Visible = _F
										bi:Remove()
									end)
									aY.DrawingSupported = _T
									return _T
								end
							end
							aY.DrawingSupported = _F
							return _F
						end
						function aR.newDrawing(bh, bi)
							local bj = aR.resolveExec("Drawing")
							if type(bj) ~= "table" or type(bj.new) ~= "function" then
								return nil
							end
							local ok, bk = _pc(bj.new, bh)
							if not ok or not bk then
								return nil
							end
							if type(bi) == "table" then
								for k, v in _pr(bi) do
									_pc(function()
										bk[k] = v
									end)
								end
							end
							return bk
						end
						function aR.removeDrawing(bh)
							if not bh then
								return
							end
							_pc(function()
								bh.Visible = _F
							end)
							_pc(function()
								if type(bh.Remove) == "function" then
									bh:Remove()
								elseif type(bh.Destroy) == "function" then
									bh:Destroy()
								end
							end)
						end
						function aR.safeWriteJson(bh, bi)
							local bj = aR.resolveExec("writefile")
							local bk = aR.resolveExec("makefolder")
							if type(bj) ~= "function" or not a4 then
								return _F
							end
							local bl, bm = _pc(a4.JSONEncode, a4, bi)
							if not bl or type(bm) ~= "string" then
								return _F
							end
							if type(bk) == "function" then
								_pc(bk, "KatalystHub")
								_pc(bk, "KatalystHub/Universal")
							end
							local bn = _pc(bj, "KatalystHub/Universal/" .. bh, bm)
							return bn
						end
						function aR.safeReadJson(bh)
							local bi = aR.resolveExec("readfile")
							local bj = aR.resolveExec("isfile")
							if type(bi) ~= "function" or not a4 then
								return nil
							end
							local bk = "KatalystHub/Universal/" .. bh
							if type(bj) == "function" then
								local bl, bm = _pc(bj, bk)
								if not bl or not bm then
									return nil
								end
							end
							local bl, bm = _pc(bi, bk)
							if not bl or type(bm) ~= "string" or #bm == 0 then
								return nil
							end
							local bn, bo = _pc(a4.JSONDecode, a4, bm)
							if bn and type(bo) == "table" then
								return bo
							end
							return nil
						end
						function aR.safeDeleteFile(bh)
							local bi = aR.resolveExec("delfile")
							local bj = aR.resolveExec("isfile")
							if type(bi) ~= "function" then
								return _F
							end
							local bk = "KatalystHub/Universal/" .. bh
							if type(bj) == "function" then
								local bl, bm = _pc(bj, bk)
								if not bl or not bm then
									return _F
								end
							end
							return _pc(bi, bk)
						end
					end
					do
						local bf = {
							StreamProofESP = _F,
							ESPBoxes = _T,
							ESPGlow = _T,
							ESPTracers = _F,
							ESPTracerOrigin = "Bottom",
							ESPShowArmor = _T,
							ESPTeamCheck = _F,
							ESPRainbow = _F,
							BoxType = "2D",
							EspFont = "JetBrains Mono",
							ESPFontSize = 13,
							GlowT1 = 0.75,
							GlowT2 = 0.75,
							BoxTopColor = aI.PlayerESPColor or _cr(0, 255, 130),
							BoxBotColor = _cr(255, 255, 255),
							ESPOutlineColor = _cr(0, 0, 0),
							WorldESPEnabled = _F,
							WorldESPPrompts = _T,
							WorldESPSeats = _F,
							WorldESPTools = _T,
							WorldESPModels = _F,
							WorldESPCustomFilter = "",
							WorldESPDist = 1500,
							WorldESPColor = _cr(255, 210, 75),
							SmoothFreeCam = _F,
							CameraMinZoom = _F,
							No3DRender = _F,
							HideScreenAFK = _F,
							GraphicsOptimizer = _F,
							BrightVal = 2,
							WeatherEnabled = _F,
							WeatherMode = "Off",
							WeatherAmount = 100,
							WeatherArea = 45,
							WeatherSize = 100,
							TopBarTicker = _F,
							FollowCursor = _F,
							CursorColor = _cr(0, 220, 255),
							CharacterPick = "Tung Tung Sahur",
							CharacterLink = "",
							WearCharacter = _F,
							StreamerMode = _F,
							StreamerHideHats = _F,
							SelfDisplayName = "",
							SelfUsername = "",
							TargetPlayerRename = "",
							TargetDisplayName = "",
							TargetUsername = "",
							AntiKick = _F,
							StaffAlert = _T,
							StaffAutoHop = _F,
							ProximityAlert = _F,
							KickTimerMins = 30,
							KickTimer = _F,
							ServerLink = "",
							PlacePicker = "",
							RecentServers = "",
							ServerMinPlayers = 0,
							ServerMaxPlayers = 100,
							WebhookURL = "",
							WebhookStaffAlert = _F,
							WebhookProximity = _F,
							WebhookServerHop = _F,
							WebhookJoinLeave = _F,
							WebhookDeath = _F,
						}
						for k, v in _pr(bf) do
							if aI[k] == nil then
								aI[k] = v
							end
						end
					end
					do
						local bf = {
							["JetBrains Mono"] = "Monospace",
							["Roboto"] = "UI",
							["Builder Sans"] = "UI",
							["Gotham"] = "System",
							["Montserrat"] = "UI",
							["Ubuntu"] = "Plex",
							["System"] = "System",
							["Plex"] = "Plex",
							["Monospace"] = "Monospace",
							["UI"] = "UI",
						}
						function aS.resolveFont(bh)
							local bi = aR.resolveExec("Drawing")
							local bj = type(bi) == "table" and bi.Fonts or nil
							if type(bj) ~= "table" then
								return 2
							end
							local bk = bf[_ts(bh or "")] or "Monospace"
							return bj[bk] or bj.Monospace or bj.UI or bj.System or 2
						end
						function aS.getPlayerArmor(bh, bi, bj)
							if not bi then
								return 0, 0
							end
							local bk = bi:GetAttribute("Armor")
								or (bj and bj:GetAttribute("Armor"))
								or (bh and bh:GetAttribute("Armor"))
							local bl = bi:GetAttribute("MaxArmor")
								or (bj and bj:GetAttribute("MaxArmor"))
								or (bh and bh:GetAttribute("MaxArmor"))
							if type(bk) ~= "number" then
								local bm = bi:FindFirstChild("Armor")
									or (bj and bj:FindFirstChild("Armor"))
									or bi:FindFirstChild("Shield")
								if bm and bm:IsA("ValueBase") and type(bm.Value) == "number" then
									bk = bm.Value
								end
							end
							if type(bl) ~= "number" then
								local bm = bi:FindFirstChild("MaxArmor")
									or (bj and bj:FindFirstChild("MaxArmor"))
									or bi:FindFirstChild("MaxShield")
								if bm and bm:IsA("ValueBase") and type(bm.Value) == "number" then
									bl = bm.Value
								end
							end
							if type(bk) == "number" and bk > 0 then
								local bm = (type(bl) == "number" and bl > 0) and bl or _mx(100, bk)
								return _mc(bk, 0, bm), bm
							end
							return 0, 0
						end
						function aS.getBoundingBox2D(bh, bi)
							if not bh or not bi then
								return nil
							end
							local bj = bh:FindFirstChild("HumanoidRootPart")
								or bh:FindFirstChild("Torso")
								or bh:FindFirstChild("UpperTorso")
							if not bj or not bj:IsA("BasePart") then
								return nil
							end
							local bk, cf, bl = _pc(bh.GetBoundingBox, bh)
							if not bk or _tf(cf) ~= "CFrame" or _tf(bl) ~= "Vector3" then
								cf = bj.CFrame
								bl = _vn(4, 5.5, 2)
							end
							bl = _vn(_mc(bl.X, 2.2, 8), _mc(bl.Y, 3.5, 10), _mc(bl.Z, 1.5, 6))
							local hx, hy, hz = bl.X * 0.5, bl.Y * 0.5, bl.Z * 0.5
							local bm, bn = math.huge, math.huge
							local bo, bq = -math.huge, -math.huge
							local br = _F
							for sx = -1, 1, 2 do
								for sy = -1, 1, 2 do
									for sz = -1, 1, 2 do
										local bs = cf:PointToWorldSpace(_vn(hx * sx, hy * sy, hz * sz))
										local vp, bt = bi:WorldToViewportPoint(bs)
										if vp.Z > 0 then
											if bt then
												br = _T
											end
											if vp.X < bm then
												bm = vp.X
											end
											if vp.Y < bn then
												bn = vp.Y
											end
											if vp.X > bo then
												bo = vp.X
											end
											if vp.Y > bq then
												bq = vp.Y
											end
										end
									end
								end
							end
							if not br or bm == math.huge or bo <= bm or bq <= bn then
								return nil
							end
							local bs = _mc(bo - bm, 8, 650)
							local bt = _mc(bq - bn, 12, 950)
							local cx = (bm + bo) * 0.5
							local cy = (bn + bq) * 0.5
							return { x = cx - bs * 0.5, y = cy - bt * 0.5, w = bs, h = bt, cx = cx, cy = cy, rootPos = bj.Position }
						end
						function aS.createEntry(bh)
							local bi = {}
							local bj = {}
							for i = 1, 8 do
								bj[i] = aR.newDrawing(
									"Line",
									{ Visible = _F, Thickness = 3, Color = _cn(0, 0, 0), Transparency = 1, ZIndex = 1 }
								)
								bi[i] = aR.newDrawing(
									"Line",
									{ Visible = _F, Thickness = 1.5, Color = _cn(1, 1, 1), Transparency = 1, ZIndex = 2 }
								)
							end
							local bk = {
								Player = bh,
								GlowTop = aR.newDrawing(
									"Square",
									{ Visible = _F, Filled = _T, Thickness = 0, Transparency = 0.25, ZIndex = 0 }
								),
								GlowBot = aR.newDrawing(
									"Square",
									{ Visible = _F, Filled = _T, Thickness = 0, Transparency = 0.25, ZIndex = 0 }
								),
								BoxOutline = aR.newDrawing(
									"Square",
									{ Visible = _F, Filled = _F, Thickness = 3, Color = _cn(0, 0, 0), Transparency = 1, ZIndex = 1 }
								),
								BoxMain = aR.newDrawing(
									"Square",
									{ Visible = _F, Filled = _F, Thickness = 1.5, Color = _cn(0, 1, 0), Transparency = 1, ZIndex = 2 }
								),
								CornerOutlines = bj,
								Corners = bi,
								HealthOutline = aR.newDrawing(
									"Square",
									{ Visible = _F, Filled = _T, Thickness = 0, Color = _cn(0, 0, 0), Transparency = 0.9, ZIndex = 1 }
								),
								HealthFill = aR.newDrawing(
									"Square",
									{ Visible = _F, Filled = _T, Thickness = 0, Color = _cr(60, 235, 95), Transparency = 1, ZIndex = 2 }
								),
								ArmorOutline = aR.newDrawing(
									"Square",
									{ Visible = _F, Filled = _T, Thickness = 0, Color = _cn(0, 0, 0), Transparency = 0.9, ZIndex = 1 }
								),
								ArmorFill = aR.newDrawing(
									"Square",
									{ Visible = _F, Filled = _T, Thickness = 0, Color = _cr(70, 175, 255), Transparency = 1, ZIndex = 2 }
								),
								TracerOutline = aR.newDrawing(
									"Line",
									{ Visible = _F, Thickness = 3, Color = _cn(0, 0, 0), Transparency = 0.7, ZIndex = 0 }
								),
								Tracer = aR.newDrawing(
									"Line",
									{ Visible = _F, Thickness = 1.4, Color = _cn(0, 1, 0), Transparency = 1, ZIndex = 1 }
								),
								NameText = aR.newDrawing(
									"Text",
									{ Visible = _F, Center = _T, Outline = _T, Size = 13, Color = _cn(1, 1, 1), Transparency = 1, ZIndex = 3 }
								),
								SubText = aR.newDrawing(
									"Text",
									{
										Visible = _F,
										Center = _T,
										Outline = _T,
										Size = 12,
										Color = _cr(215, 215, 225),
										Transparency = 1,
										ZIndex = 3,
									}
								),
							}
							aY.DrawingPool[bh] = bk
							return bk
						end
						function aS.hideEntry(bh)
							if not bh then
								return
							end
							local bi = {
								"GlowTop",
								"GlowBot",
								"BoxOutline",
								"BoxMain",
								"HealthOutline",
								"HealthFill",
								"ArmorOutline",
								"ArmorFill",
								"TracerOutline",
								"Tracer",
								"NameText",
								"SubText",
							}
							for _, k in _ip(bi) do
								local bj = bh[k]
								if bj then
									_pc(function()
										bj.Visible = _F
									end)
								end
							end
							if type(bh.Corners) == "table" then
								for _, bj in _ip(bh.Corners) do
									_pc(function()
										bj.Visible = _F
									end)
								end
							end
							if type(bh.CornerOutlines) == "table" then
								for _, bj in _ip(bh.CornerOutlines) do
									_pc(function()
										bj.Visible = _F
									end)
								end
							end
						end
						function aS.destroyEntry(bh)
							local bi = aY.DrawingPool[bh]
							if not bi then
								return
							end
							local bj = {
								"GlowTop",
								"GlowBot",
								"BoxOutline",
								"BoxMain",
								"HealthOutline",
								"HealthFill",
								"ArmorOutline",
								"ArmorFill",
								"TracerOutline",
								"Tracer",
								"NameText",
								"SubText",
							}
							for _, k in _ip(bj) do
								aR.removeDrawing(bi[k])
								bi[k] = nil
							end
							if type(bi.Corners) == "table" then
								for i, bk in _ip(bi.Corners) do
									aR.removeDrawing(bk)
									bi.Corners[i] = nil
								end
							end
							if type(bi.CornerOutlines) == "table" then
								for i, bk in _ip(bi.CornerOutlines) do
									aR.removeDrawing(bk)
									bi.CornerOutlines[i] = nil
								end
							end
							aY.DrawingPool[bh] = nil
						end
						function aS.clearAll()
							for bh in _pr(aY.DrawingPool) do
								aS.destroyEntry(bh)
							end
						end
						function aS.updateChams(bh, bi, bj, bk, bl, bm)
							if not bi then
								return
							end
							local hl = bi:FindFirstChild("_KH_Uni_HL")
							if not bj then
								if hl then
									_pc(function()
										hl:Destroy()
									end)
								end
								return
							end
							if not hl then
								hl = _iw("Highlight")
								hl.Name = "_KH_Uni_HL"
								hl.Adornee = bi
								hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
								hl.Parent = bi
								aK.Players = aK.Players or {}
								_tin(aK.Players, hl)
							end
							hl.FillColor = bk
							hl.OutlineColor = bl
							hl.FillTransparency = bm
							hl.OutlineTransparency = 0
						end
						function aS.suppressBillboard(bh)
							if not bh then
								return
							end
							local bi = bh:FindFirstChild("HumanoidRootPart")
							if bi then
								local bb = bi:FindFirstChild("_KH_Uni_BB")
								if bb then
									_pc(function()
										bb:Destroy()
									end)
								end
							end
						end
						function aS.drawCornerLines(bh, x, y, w, h, bi, bj)
							local bk = _mx(4, w * 0.28)
							local bl = _mx(4, h * 0.28)
							local x2, y2 = x + w, y + h
							local bm = {
								{ _v2(x, y), _v2(x + bk, y) },
								{ _v2(x, y), _v2(x, y + bl) },
								{ _v2(x2, y), _v2(x2 - bk, y) },
								{ _v2(x2, y), _v2(x2, y + bl) },
								{ _v2(x, y2), _v2(x + bk, y2) },
								{ _v2(x, y2), _v2(x, y2 - bl) },
								{ _v2(x2, y2), _v2(x2 - bk, y2) },
								{ _v2(x2, y2), _v2(x2, y2 - bl) },
							}
							for i = 1, 8 do
								local bn = bh.CornerOutlines[i]
								local bo = bh.Corners[i]
								if bn and bo then
									bn.From = bm[i][1]
									bn.To = bm[i][2]
									bn.Color = bj
									bn.Visible = _T
									bo.From = bm[i][1]
									bo.To = bm[i][2]
									bo.Color = bi
									bo.Visible = _T
								end
							end
						end
						function aS.shouldShowPlayer(bh, bi, bj, bk, bl)
							if not bh or not bh.Character then
								return _F, 0, _F
							end
							if bh == ba and not be("ShowLocalESP", _F) then
								return _F, 0, _F
							end
							if be("ESPTeamCheck", _F) and ba and bh.Team ~= nil and bh.Team == ba.Team and bh ~= ba then
								return _F, 0, _F
							end
							local bm = _ts(be("ESPTargetPlayer", "") or "")
							if be("ESPTargetOnly", _F) and #bm > 0 and bh.Name ~= bm then
								return _F, 0, _F
							end
							if be("ESPNearestOnly", _F) and bh ~= bj then
								return _F, 0, _F
							end
							local bn = bh.Character:FindFirstChild("HumanoidRootPart")
								or bh.Character:FindFirstChild("Torso")
								or bh.Character:FindFirstChild("UpperTorso")
							if not bn or not bn:IsA("BasePart") then
								return _F, 0, _F
							end
							local bo = bi and (bn.Position - bi.Position).Magnitude or 0
							local bq = _tn(be("ESPDist", 5000)) or 5000
							if bo > bq then
								return _F, bo, _F
							end
							local br = bl and (bk[_slw(bh.Name)] == _T or bk[_slw(bh.DisplayName)] == _T)
							return _T, bo, br
						end
						function aS.renderStep(dt)
							if aY.Unloaded then
								return
							end
							local bh = be("PlayerESPEnabled", _F)
							local bi = be("StreamProofESP", _F)
							local bj = be("ESPBoxes", _T)
							local bk = be("ESPTracers", _F)
							local bl = be("ESPShowArmor", _T)
							if not bh or (not bi and not bj and not bk and not bl) then
								for _, bm in _pr(aY.DrawingPool) do
									aS.hideEntry(bm)
								end
								return
							end
							if not aR.hasDrawing() then
								return
							end
							local bm = aR.getCamera()
							if not bm or not aZ then
								return
							end
							if be("ESPRainbow", _F) then
								aY.RainbowHue = (aY.RainbowHue + (dt or 0.016) * 0.25) % 1
							end
							local bn = aR.getRoot(ba)
							local bo = aR.parseCommaMap(be("ESPWhitelist", ""))
							local bq = next(bo) ~= nil
							local br = nil
							local bs = math.huge
							if be("ESPNearestOnly", _F) and bn then
								for _, bt in _ip(aZ:GetPlayers()) do
									if bt ~= ba and bt.Character then
										local r = bt.Character:FindFirstChild("HumanoidRootPart")
										if r and r:IsA("BasePart") then
											local d = (r.Position - bn.Position).Magnitude
											if d < bs then
												bs = d
												br = bt
											end
										end
									end
								end
							end
							local bt = bm.ViewportSize
							local bu = _ts(be("ESPTracerOrigin", "Bottom") or "Bottom")
							local bw = _v2(bt.X * 0.5, bt.Y - 4)
							if bu == "Center" then
								bw = _v2(bt.X * 0.5, bt.Y * 0.5)
							elseif bu == "Mouse" and a1 then
								local bx, by = _pc(a1.GetMouseLocation, a1)
								if bx and _tf(by) == "Vector2" then
									bw = by
								end
							end
							local bx = aS.resolveFont(be("EspFont", "JetBrains Mono"))
							local by = _tn(be("ESPFontSize", 13)) or 13
							local bz = _ts(be("BoxType", "2D") or "2D")
							local bA = be("ESPGlow", _T)
							local bB = _mc(_tn(be("GlowT1", 0.75)) or 0.75, 0, 1)
							local bC = _mc(_tn(be("GlowT2", 0.75)) or 0.75, 0, 1)
							local bD = be("ESPRainbow", _F) and _C3.fromHSV(aY.RainbowHue, 0.85, 1)
								or be("PlayerESPColor", _cr(0, 255, 0))
							local bE = be("BoxTopColor", bD) or bD
							local bF = be("BoxBotColor", _cn(1, 1, 1)) or _cn(1, 1, 1)
							local bG = be("ESPOutlineColor", _cn(0, 0, 0)) or _cn(0, 0, 0)
							local bH = be("ESPChams", _F)
							local bI = be("ChamsColor", _cn(1, 1, 1)) or _cn(1, 1, 1)
							local bJ = _mc(_tn(be("ChamsFillT", 0.5)) or 0.5, 0, 1)
							local bK = {}
							for _, bL in _ip(aZ:GetPlayers()) do
								bK[bL] = _T
								local bM, bN, bO = aS.shouldShowPlayer(bL, bn, br, bo, bq)
								local bP = aY.DrawingPool[bL] or aS.createEntry(bL)
								if not bM then
									aS.hideEntry(bP)
									if bi and bL.Character then
										aS.suppressBillboard(bL.Character)
									end
								else
									local bQ = bL.Character
									local bR = bQ:FindFirstChildOfClass("Humanoid")
									if bR and bR.Health <= 0 then
										aS.hideEntry(bP)
									else
										if bi then
											aS.suppressBillboard(bQ)
										end
										local bS = bO and _cr(255, 220, 60) or bD
										local bT = bO and bS or bE
										if bH and bi then
											aS.updateChams(bL, bQ, _T, bI, bS, bJ)
										elseif bi then
											aS.updateChams(bL, bQ, _F, bI, bS, bJ)
										end
										local bU = aS.getBoundingBox2D(bQ, bm)
										if not bU then
											aS.hideEntry(bP)
										else
											if bj and bA and bP.GlowTop and bP.GlowBot then
												bP.GlowTop.Position = _v2(bU.x, bU.y)
												bP.GlowTop.Size = _v2(bU.w, bU.h * 0.5)
												bP.GlowTop.Color = bT
												bP.GlowTop.Transparency = 1 - bB
												bP.GlowTop.Visible = bB < 0.99
												bP.GlowBot.Position = _v2(bU.x, bU.y + bU.h * 0.5)
												bP.GlowBot.Size = _v2(bU.w, bU.h * 0.5)
												bP.GlowBot.Color = bF
												bP.GlowBot.Transparency = 1 - bC
												bP.GlowBot.Visible = bC < 0.99
											else
												if bP.GlowTop then
													bP.GlowTop.Visible = _F
												end
												if bP.GlowBot then
													bP.GlowBot.Visible = _F
												end
											end
											if bj then
												if bz == "Corner" then
													if bP.BoxOutline then
														bP.BoxOutline.Visible = _F
													end
													if bP.BoxMain then
														bP.BoxMain.Visible = _F
													end
													aS.drawCornerLines(bP, bU.x, bU.y, bU.w, bU.h, bS, bG)
												else
													for i = 1, 8 do
														if bP.Corners[i] then
															bP.Corners[i].Visible = _F
														end
														if bP.CornerOutlines[i] then
															bP.CornerOutlines[i].Visible = _F
														end
													end
													if bP.BoxOutline and bP.BoxMain then
														bP.BoxOutline.Position = _v2(bU.x, bU.y)
														bP.BoxOutline.Size = _v2(bU.w, bU.h)
														bP.BoxOutline.Color = bG
														bP.BoxOutline.Visible = _T
														bP.BoxMain.Position = _v2(bU.x, bU.y)
														bP.BoxMain.Size = _v2(bU.w, bU.h)
														bP.BoxMain.Color = bS
														bP.BoxMain.Visible = _T
													end
												end
											else
												if bP.BoxOutline then
													bP.BoxOutline.Visible = _F
												end
												if bP.BoxMain then
													bP.BoxMain.Visible = _F
												end
												for i = 1, 8 do
													if bP.Corners[i] then
														bP.Corners[i].Visible = _F
													end
													if bP.CornerOutlines[i] then
														bP.CornerOutlines[i].Visible = _F
													end
												end
											end
											if be("ESPShowHP", _T) and bR and bP.HealthOutline and bP.HealthFill then
												local bV = _mc(bR.Health / _mx(1, bR.MaxHealth), 0, 1)
												local bW = 3
												local bX = bU.x - bW - 4
												local bY = _mx(1, bU.h * bV)
												bP.HealthOutline.Position = _v2(bX - 1, bU.y - 1)
												bP.HealthOutline.Size = _v2(bW + 2, bU.h + 2)
												bP.HealthOutline.Visible = _T
												bP.HealthFill.Position = _v2(bX, bU.y + (bU.h - bY))
												bP.HealthFill.Size = _v2(bW, bY)
												bP.HealthFill.Color = _cr(_mf(255 * (1 - bV)), _mf(240 * bV), 60)
												bP.HealthFill.Visible = _T
											else
												if bP.HealthOutline then
													bP.HealthOutline.Visible = _F
												end
												if bP.HealthFill then
													bP.HealthFill.Visible = _F
												end
											end
											local bV, bW = aS.getPlayerArmor(bL, bQ, bR)
											if bl and bV > 0 and bW > 0 and bP.ArmorOutline and bP.ArmorFill then
												local bX = _mc(bV / bW, 0, 1)
												local bY = 3
												local bZ = bU.x + bU.w + 4
												local b0 = _mx(1, bU.h * bX)
												bP.ArmorOutline.Position = _v2(bZ - 1, bU.y - 1)
												bP.ArmorOutline.Size = _v2(bY + 2, bU.h + 2)
												bP.ArmorOutline.Visible = _T
												bP.ArmorFill.Position = _v2(bZ, bU.y + (bU.h - b0))
												bP.ArmorFill.Size = _v2(bY, b0)
												bP.ArmorFill.Visible = _T
											else
												if bP.ArmorOutline then
													bP.ArmorOutline.Visible = _F
												end
												if bP.ArmorFill then
													bP.ArmorFill.Visible = _F
												end
											end
											if bi and bP.NameText and bP.SubText then
												if be("ESPShowName", _T) then
													local bX = aY.Streamer.Active
															and (aY.Streamer.DisplayMap[bL.DisplayName] or "Player")
														or bL.DisplayName
													bP.NameText.Text = bX
													bP.NameText.Font = bx
													bP.NameText.Size = by
													bP.NameText.Color = bS
													bP.NameText.Position = _v2(bU.cx, bU.y - by - 4)
													bP.NameText.Visible = _T
												else
													bP.NameText.Visible = _F
												end
												local bX = {}
												if be("ESPShowHP", _T) and bR then
													_tin(bX, _sf("%d HP", _mf(bR.Health)))
												end
												if be("ESPShowDist", _T) then
													_tin(bX, _sf("%.0fm", bN))
												end
												if be("ESPShowWeapon", _T) then
													local bY = bQ:FindFirstChildOfClass("Tool")
													if bY then
														_tin(bX, "[" .. bY.Name .. "]")
													end
												end
												if #bX > 0 then
													bP.SubText.Text = _tcc(bX, " • ")
													bP.SubText.Font = bx
													bP.SubText.Size = _mx(11, by - 1)
													bP.SubText.Position = _v2(bU.cx, bU.y + bU.h + 3)
													bP.SubText.Visible = _T
												else
													bP.SubText.Visible = _F
												end
											else
												if bP.NameText then
													bP.NameText.Visible = _F
												end
												if bP.SubText then
													bP.SubText.Visible = _F
												end
											end
											if bk and bP.Tracer and bP.TracerOutline then
												local bX = _v2(bU.cx, bU.y + bU.h)
												bP.TracerOutline.From = bw
												bP.TracerOutline.To = bX
												bP.TracerOutline.Color = bG
												bP.TracerOutline.Visible = _T
												bP.Tracer.From = bw
												bP.Tracer.To = bX
												bP.Tracer.Color = bS
												bP.Tracer.Visible = _T
											else
												if bP.Tracer then
													bP.Tracer.Visible = _F
												end
												if bP.TracerOutline then
													bP.TracerOutline.Visible = _F
												end
											end
										end
									end
								end
							end
							for bL in _pr(aY.DrawingPool) do
								if not bK[bL] then
									aS.destroyEntry(bL)
								end
							end
						end
					end
					do
						function aT.clearAll()
							for bf, bh in _pr(aY.WorldESPEntries) do
								if type(bh) == "table" then
									if bh.Billboard then
										_pc(function()
											bh.Billboard:Destroy()
										end)
									end
									if bh.Highlight then
										_pc(function()
											bh.Highlight:Destroy()
										end)
									end
									if bh.DrawingText then
										aR.removeDrawing(bh.DrawingText)
									end
								end
								aY.WorldESPEntries[bf] = nil
							end
							if aY.WorldESPFolder then
								_pc(function()
									aY.WorldESPFolder:Destroy()
								end)
								aY.WorldESPFolder = nil
							end
						end
						function aT.getInstanceWorldPos(bf)
							if not bf or not bf.Parent then
								return nil, nil
							end
							if bf:IsA("BasePart") then
								return bf.Position, bf
							elseif bf:IsA("Attachment") then
								return bf.WorldPosition, bf.Parent
							elseif bf:IsA("Model") then
								local bh, cf = _pc(bf.GetPivot, bf)
								if bh and _tf(cf) == "CFrame" then
									local bi = bf.PrimaryPart or bf:FindFirstChildWhichIsA("BasePart", _T)
									return cf.Position, bi or bf
								end
							elseif bf:IsA("ProximityPrompt") or bf:IsA("Tool") then
								local bh = bf.Parent
								if bh and bh:IsA("BasePart") then
									return bh.Position, bh
								elseif bh and bh:IsA("Attachment") then
									return bh.WorldPosition, bh.Parent
								elseif bh and bh:IsA("Model") then
									local bi = bh.PrimaryPart or bh:FindFirstChildWhichIsA("BasePart", _T)
									if bi then
										return bi.Position, bi
									end
								end
								local bi = bf:FindFirstChild("Handle")
								if bi and bi:IsA("BasePart") then
									return bi.Position, bi
								end
								local bj = bf:FindFirstChildWhichIsA("BasePart", _T)
								if bj then
									return bj.Position, bj
								end
							end
							return nil, nil
						end
						function aT.isPlayerDescendant(bf)
							if not aZ or not bf then
								return _F
							end
							for _, bh in _ip(aZ:GetPlayers()) do
								if bh.Character and bf:IsDescendantOf(bh.Character) then
									return _T
								end
							end
							return _F
						end
						function aT.ensureFolder()
							if aY.WorldESPFolder and aY.WorldESPFolder.Parent then
								return aY.WorldESPFolder
							end
							local bf = aR.getGuiParent()
							if not bf then
								return nil
							end
							local bh = _iw("Folder")
							bh.Name = "_KH_WorldESP"
							bh.Parent = bf
							aY.WorldESPFolder = bh
							return bh
						end
						function aT.scan()
							if aY.Unloaded or not be("WorldESPEnabled", _F) then
								aT.clearAll()
								return
							end
							local ws = aR.getWorkspace()
							if not ws then
								return
							end
							local bf = be("WorldESPPrompts", _T)
							local bh = be("WorldESPSeats", _F)
							local bi = be("WorldESPTools", _T)
							local bj = be("WorldESPModels", _F)
							local bk = aR.parseCommaMap(be("WorldESPCustomFilter", ""))
							local bl = next(bk) ~= nil
							local bm = _tn(be("WorldESPDist", 1500)) or 1500
							local bn = be("WorldESPColor", _cr(255, 210, 75)) or _cr(255, 210, 75)
							local bo = be("StreamProofESP", _F) and aR.hasDrawing()
							local bq = aR.getRoot(ba)
							local br = aR.getCamera()
							local bs = bq and bq.Position or (br and br.CFrame.Position)
							local bt = {}
							local bu = 0
							local bw = 90
							for _, bx in _ip(ws:GetDescendants()) do
								if bu >= bw then
									break
								end
								if not aT.isPlayerDescendant(bx) then
									local by = nil
									if bf and bx:IsA("ProximityPrompt") and bx.Enabled then
										local bz = bx.ActionText ~= "" and bx.ActionText or bx.ObjectText
										by = "[Prompt] " .. (bz ~= "" and bz or bx.Name)
									elseif bh and (bx:IsA("Seat") or bx:IsA("VehicleSeat")) then
										by = "[Seat] " .. bx.Name
									elseif bi and bx:IsA("Tool") then
										by = "[Tool] " .. bx.Name
									elseif (bj or bl) and (bx:IsA("Model") or bx:IsA("BasePart")) then
										local bz = _slw(bx.Name)
										if bl then
											for bA in _pr(bk) do
												if _sfi(bz, bA, 1, _T) then
													by = "[Filter] " .. bx.Name
													break
												end
											end
										elseif bj and bx:IsA("Model") and bx.Parent == ws and bx.PrimaryPart then
											by = "[Model] " .. bx.Name
										end
									end
									if by then
										local bz, bA = aT.getInstanceWorldPos(bx)
										if bz and bA then
											local bB = bs and (bz - bs).Magnitude or 0
											if bB <= bm then
												bt[bx] = _T
												bu = bu + 1
												local bC = aY.WorldESPEntries[bx]
												if not bC then
													bC = { Target = bx, Adornee = bA, LabelText = by, Pos = bz }
													aY.WorldESPEntries[bx] = bC
												end
												bC.Pos = bz
												bC.Adornee = bA
												bC.LabelText = _sf("%s [%.0fm]", by, bB)
												if bo then
													if bC.Billboard then
														_pc(function()
															bC.Billboard:Destroy()
														end)
														bC.Billboard = nil
													end
													if not bC.DrawingText then
														bC.DrawingText = aR.newDrawing(
															"Text",
															{
																Visible = _F,
																Center = _T,
																Outline = _T,
																Size = 12,
																Color = bn,
																Transparency = 1,
																ZIndex = 2,
															}
														)
													end
												else
													if bC.DrawingText then
														aR.removeDrawing(bC.DrawingText)
														bC.DrawingText = nil
													end
													if not bC.Billboard or not bC.Billboard.Parent then
														local bD = aT.ensureFolder()
														if bD then
															local bb = _iw("BillboardGui")
															bb.Name = "_KH_WorldBB"
															bb.Adornee = bA
															bb.AlwaysOnTop = _T
															bb.Size = _uo(180, 26)
															bb.StudsOffset = _vn(0, 2, 0)
															local bE = _iw("TextLabel")
															bE.Name = "Info"
															bE.BackgroundTransparency = 1
															bE.Size = _us(1, 1)
															bE.Font = Enum.Font.RobotoMono
															bE.TextSize = 12
															bE.TextStrokeTransparency = 0.2
															bE.TextColor3 = bn
															bE.Text = bC.LabelText
															bE.Parent = bb
															bb.Parent = bD
															bC.Billboard = bb
														end
													else
														local bD = bC.Billboard:FindFirstChild("Info")
														if bD and bD:IsA("TextLabel") then
															bD.TextColor3 = bn
															bD.Text = bC.LabelText
														end
													end
												end
											end
										end
									end
								end
							end
							for bx, by in _pr(aY.WorldESPEntries) do
								if not bt[bx] or not bx.Parent then
									if by.Billboard then
										_pc(function()
											by.Billboard:Destroy()
										end)
									end
									if by.DrawingText then
										aR.removeDrawing(by.DrawingText)
									end
									aY.WorldESPEntries[bx] = nil
								end
							end
						end
						function aT.renderDrawingStep()
							if aY.Unloaded or not be("WorldESPEnabled", _F) then
								return
							end
							if not be("StreamProofESP", _F) or not aR.hasDrawing() then
								return
							end
							local bf = aR.getCamera()
							if not bf then
								return
							end
							local bh = be("WorldESPColor", _cr(255, 210, 75)) or _cr(255, 210, 75)
							local bi = aS.resolveFont(be("EspFont", "JetBrains Mono"))
							for bj, bk in _pr(aY.WorldESPEntries) do
								if bk.DrawingText then
									if not bj.Parent then
										_pc(function()
											bk.DrawingText.Visible = _F
										end)
									else
										local bl = aT.getInstanceWorldPos(bj)
										if bl then
											local vp, bm = bf:WorldToViewportPoint(bl)
											if bm and vp.Z > 0 then
												bk.DrawingText.Position = _v2(vp.X, vp.Y)
												bk.DrawingText.Text = bk.LabelText or bj.Name
												bk.DrawingText.Color = bh
												bk.DrawingText.Font = bi
												bk.DrawingText.Visible = _T
											else
												bk.DrawingText.Visible = _F
											end
										else
											bk.DrawingText.Visible = _F
										end
									end
								end
							end
						end
					end
					do
						function aU.setSmoothFreeCam(bf)
							aY.SmoothCam.Active = bf == _T
							local bh = aR.getCamera()
							local bi = aR.getRoot(ba)
							local bj = aR.getHumanoid(ba)
							if bf then
								if aI.FreeCam and type(aE.disableFreeCam) == "function" then
									aE.disableFreeCam()
								end
								if bh then
									aY.SmoothCam.OrigCamType = bh.CameraType
									aY.SmoothCam.OrigSubject = bh.CameraSubject
									aY.SmoothCam.CFrame = bh.CFrame
									aY.SmoothCam.TargetCFrame = bh.CFrame
									local rx, ry, _ = bh.CFrame:ToEulerAnglesYXZ()
									aY.SmoothCam.Pitch = rx
									aY.SmoothCam.Yaw = ry
									bh.CameraType = Enum.CameraType.Scriptable
								end
								if bi then
									bi.Anchored = _T
								end
							else
								if bh then
									bh.CameraType = aY.SmoothCam.OrigCamType or Enum.CameraType.Custom
									if bj then
										bh.CameraSubject = bj
									elseif aY.SmoothCam.OrigSubject then
										bh.CameraSubject = aY.SmoothCam.OrigSubject
									end
								end
								if bi then
									bi.Anchored = _F
								end
								aY.SmoothCam.CFrame = nil
								aY.SmoothCam.TargetCFrame = nil
							end
						end
						function aU.stepSmoothFreeCam(dt)
							if not aY.SmoothCam.Active or not be("SmoothFreeCam", _F) then
								return
							end
							local bf = aR.getCamera()
							if not bf or not a1 then
								return
							end
							if not aY.SmoothCam.TargetCFrame then
								aY.SmoothCam.TargetCFrame = bf.CFrame
								aY.SmoothCam.CFrame = bf.CFrame
								local rx, ry, _ = bf.CFrame:ToEulerAnglesYXZ()
								aY.SmoothCam.Pitch = rx
								aY.SmoothCam.Yaw = ry
							end
							local bh = _tn(be("FreeCamSens", 0.5)) or 0.5
							local bi = _tn(be("FreeCamSpeed", 60)) or 60
							if a1:IsKeyDown(Enum.KeyCode.LeftShift) then
								bi = bi * 2.2
							elseif a1:IsKeyDown(Enum.KeyCode.LeftAlt) then
								bi = bi * 0.35
							end
							if a1:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
								local bj = a1:GetMouseDelta()
								aY.SmoothCam.Yaw = aY.SmoothCam.Yaw - bj.X * 0.0035 * bh
								aY.SmoothCam.Pitch = _mc(aY.SmoothCam.Pitch - bj.Y * 0.0035 * bh, -1.52, 1.52)
							end
							local bj = _CF.fromEulerAnglesYXZ(aY.SmoothCam.Pitch, aY.SmoothCam.Yaw, 0)
							local bk = _V3.zero
							if a1:IsKeyDown(Enum.KeyCode.W) then
								bk = bk + bj.LookVector
							end
							if a1:IsKeyDown(Enum.KeyCode.S) then
								bk = bk - bj.LookVector
							end
							if a1:IsKeyDown(Enum.KeyCode.D) then
								bk = bk + bj.RightVector
							end
							if a1:IsKeyDown(Enum.KeyCode.A) then
								bk = bk - bj.RightVector
							end
							if a1:IsKeyDown(Enum.KeyCode.E) or a1:IsKeyDown(Enum.KeyCode.Space) then
								bk = bk + _vn(0, 1, 0)
							end
							if a1:IsKeyDown(Enum.KeyCode.Q) or a1:IsKeyDown(Enum.KeyCode.LeftControl) then
								bk = bk - _vn(0, 1, 0)
							end
							local bl = aY.SmoothCam.TargetCFrame.Position
							if bk.Magnitude > 0 then
								bl = bl + bk.Unit * bi * (dt or 0.016)
							end
							aY.SmoothCam.TargetCFrame = _cf(bl) * bj
							local bm = _mc((dt or 0.016) * 14, 0, 1)
							aY.SmoothCam.CFrame = (aY.SmoothCam.CFrame or aY.SmoothCam.TargetCFrame):Lerp(
								aY.SmoothCam.TargetCFrame,
								bm
							)
							bf.CameraType = Enum.CameraType.Scriptable
							bf.CFrame = aY.SmoothCam.CFrame
						end
						function aU.setCameraMinZoom(bf)
							if not ba then
								return
							end
							if bf then
								if aY.OrigMinZoom == nil then
									aY.OrigMinZoom = ba.CameraMinZoomDistance
								end
								ba.CameraMinZoomDistance = 0
							else
								if aY.OrigMinZoom ~= nil then
									ba.CameraMinZoomDistance = aY.OrigMinZoom
									aY.OrigMinZoom = nil
								end
							end
						end
						function aU.setGraphicsOptimizer(bf)
							local ws = aR.getWorkspace()
							if bf then
								if not aY.GraphicsOrig.Saved and a2 then
									aY.GraphicsOrig.Lighting = {
										GlobalShadows = a2.GlobalShadows,
										ShadowSoftness = a2.ShadowSoftness,
										EnvironmentDiffuseScale = a2.EnvironmentDiffuseScale,
										EnvironmentSpecularScale = a2.EnvironmentSpecularScale,
									}
									aY.GraphicsOrig.Saved = _T
								end
								if a2 then
									_pc(function()
										a2.GlobalShadows = _F
										a2.ShadowSoftness = 0
										a2.EnvironmentDiffuseScale = 0
										a2.EnvironmentSpecularScale = 0
									end)
									for _, bh in _ip(a2:GetChildren()) do
										if bh:IsA("PostEffect") then
											if aY.GraphicsOrig.Effects[bh] == nil then
												aY.GraphicsOrig.Effects[bh] = bh.Enabled
											end
											_pc(function()
												bh.Enabled = _F
											end)
										end
									end
								end
								if ws then
									local bh = aR.getCharacter(ba)
									for _, bi in _ip(ws:GetDescendants()) do
										if not (bh and bi:IsDescendantOf(bh)) then
											if bi:IsA("BasePart") then
												if aY.GraphicsOrig.Parts[bi] == nil then
													aY.GraphicsOrig.Parts[bi] = {
														Material = bi.Material,
														Reflectance = bi.Reflectance,
														CastShadow = bi.CastShadow,
													}
												end
												_pc(function()
													bi.Material = Enum.Material.SmoothPlastic
													bi.Reflectance = 0
													bi.CastShadow = _F
												end)
											elseif
												bi:IsA("ParticleEmitter")
												or bi:IsA("Trail")
												or bi:IsA("Beam")
												or bi:IsA("Smoke")
												or bi:IsA("Fire")
												or bi:IsA("Sparkles")
											then
												if aY.GraphicsOrig.Effects[bi] == nil then
													aY.GraphicsOrig.Effects[bi] = bi.Enabled
												end
												_pc(function()
													bi.Enabled = _F
												end)
											end
										end
									end
								end
								aR.notify("Graphics Optimizer", "Low-spec graphics profile applied", 3)
							else
								if aY.GraphicsOrig.Lighting and a2 then
									local bh = aY.GraphicsOrig.Lighting
									_pc(function()
										a2.GlobalShadows = bh.GlobalShadows
										a2.ShadowSoftness = bh.ShadowSoftness
										a2.EnvironmentDiffuseScale = bh.EnvironmentDiffuseScale
										a2.EnvironmentSpecularScale = bh.EnvironmentSpecularScale
									end)
									aY.GraphicsOrig.Lighting = nil
								end
								for bh, bi in _pr(aY.GraphicsOrig.Parts) do
									if _tf(bh) == "Instance" and bh.Parent and type(bi) == "table" then
										_pc(function()
											bh.Material = bi.Material
											bh.Reflectance = bi.Reflectance
											bh.CastShadow = bi.CastShadow
										end)
									end
								end
								table.clear(aY.GraphicsOrig.Parts)
								for fx, bh in _pr(aY.GraphicsOrig.Effects) do
									if _tf(fx) == "Instance" and fx.Parent then
										_pc(function()
											fx.Enabled = bh
										end)
									end
								end
								table.clear(aY.GraphicsOrig.Effects)
								aY.GraphicsOrig.Saved = _F
							end
						end
						function aU.setNo3DRender(bf)
							if not a0 or type(a0.Set3dRenderingEnabled) ~= "function" then
								if bf then
									aR.notify(
										"3D Rendering",
										"RunService:Set3dRenderingEnabled unavailable on this client",
										3
									)
								end
								return
							end
							aY.No3DRenderActive = bf == _T
							_pc(a0.Set3dRenderingEnabled, a0, not aY.No3DRenderActive)
						end
						function aU.setHideScreen(bf)
							if aY.HideScreenGui then
								_pc(function()
									aY.HideScreenGui:Destroy()
								end)
								aY.HideScreenGui = nil
							end
							if not bf then
								return
							end
							local bh = aR.getGuiParent()
							if not bh then
								return
							end
							local bi = _iw("ScreenGui")
							bi.Name = "_KH_HideScreenGui"
							bi.IgnoreGuiInset = _T
							bi.DisplayOrder = 9999
							bi.ResetOnSpawn = _F
							local bg = _iw("Frame")
							bg.Size = _us(1, 1)
							bg.BackgroundColor3 = _cr(10, 10, 14)
							bg.BorderSizePixel = 0
							bg.Parent = bi
							local bj = _iw("TextLabel")
							bj.BackgroundTransparency = 1
							bj.AnchorPoint = _v2(0.5, 0.5)
							bj.Position = _us(0.5, 0.44)
							bj.Size = _uo(420, 42)
							bj.Font = Enum.Font.GothamBold
							bj.TextSize = 28
							bj.TextColor3 = _cr(240, 240, 245)
							bj.Text = "KATALYST — AFK SCREEN COVER"
							bj.Parent = bg
							local bk = _iw("TextLabel")
							bk.Name = "Sub"
							bk.BackgroundTransparency = 1
							bk.AnchorPoint = _v2(0.5, 0.5)
							bk.Position = _us(0.5, 0.51)
							bk.Size = _uo(420, 26)
							bk.Font = Enum.Font.RobotoMono
							bk.TextSize = 14
							bk.TextColor3 = _cr(155, 160, 175)
							bk.Text = "Rendering minimized for AFK session"
							bk.Parent = bg
							local bl = _iw("TextButton")
							bl.AnchorPoint = _v2(0.5, 0.5)
							bl.Position = _us(0.5, 0.6)
							bl.Size = _uo(170, 34)
							bl.BackgroundColor3 = _cr(32, 34, 42)
							bl.TextColor3 = _cr(235, 235, 240)
							bl.Font = Enum.Font.GothamMedium
							bl.TextSize = 14
							bl.Text = "Restore Screen"
							bl.AutoButtonColor = _T
							bl.Parent = bg
							local bm = _iw("UICorner")
							bm.CornerRadius = UDim.new(0, 8)
							bm.Parent = bl
							bl.MouseButton1Click:Connect(function()
								aI.HideScreenAFK = _F
								if
									aF
									and aF.Options
									and aF.Options.HideScreenAFK
									and type(aF.Options.HideScreenAFK.SetValue) == "function"
								then
									_pc(aF.Options.HideScreenAFK.SetValue, aF.Options.HideScreenAFK, _F)
								else
									aU.setHideScreen(_F)
								end
							end)
							bi.Parent = bh
							aY.HideScreenGui = bi
						end
						function aU.clearWeather()
							if aY.WeatherPart then
								_pc(function()
									aY.WeatherPart:Destroy()
								end)
								aY.WeatherPart = nil
								aY.WeatherEmitter = nil
							end
						end
						function aU.updateWeatherConfig()
							local bf = be("WeatherEnabled", _F)
							local bh = _ts(be("WeatherMode", "Off") or "Off")
							if not bf or bh == "Off" or bh == "Clear" then
								aU.clearWeather()
								return
							end
							local ws = aR.getWorkspace()
							local bi = aR.getCamera()
							if not ws or not bi then
								return
							end
							local bj = _mc(_tn(be("WeatherArea", 45)) or 45, 15, 160)
							local bk = _mc(_tn(be("WeatherAmount", 100)) or 100, 10, 400)
							local bl = _mc(_tn(be("WeatherSize", 100)) or 100, 25, 300) / 100
							if not aY.WeatherPart or not aY.WeatherPart.Parent then
								local p = _iw("Part")
								p.Name = "_ZeroWeatherArea"
								p.Anchored = _T
								p.CanCollide = _F
								p.CanQuery = _F
								p.CanTouch = _F
								p.Transparency = 1
								p.Size = _vn(bj, 2, bj)
								p.Parent = ws
								local em = _iw("ParticleEmitter")
								em.Name = "WeatherLayer"
								em.EmissionDirection = Enum.NormalId.Bottom
								em.LockedToPart = _F
								em.Parent = p
								aY.WeatherPart = p
								aY.WeatherEmitter = em
							end
							local bm = aY.WeatherPart
							local em = aY.WeatherEmitter
							if bm and em then
								bm.Size = _vn(bj, 2, bj)
								bm.CFrame = _cf(bi.CFrame.Position + _vn(0, 22, 0))
								if bh == "Snow" then
									em.Color = ColorSequence.new(_cr(240, 248, 255))
									em.Rate = bk * 1.3
									em.Lifetime = _NR.new(2.2, 3.8)
									em.Speed = _NR.new(8, 16)
									em.SpreadAngle = _v2(18, 18)
									em.Size = NumberSequence.new(0.25 * bl)
									em.Acceleration = _vn(1.5, -4, 0.5)
									em.Squash = NumberSequence.new(0)
								elseif bh == "Storm" then
									em.Color = ColorSequence.new(_cr(165, 200, 255))
									em.Rate = bk * 3.0
									em.Lifetime = _NR.new(0.9, 1.4)
									em.Speed = _NR.new(45, 65)
									em.SpreadAngle = _v2(10, 10)
									em.Size = NumberSequence.new(0.18 * bl)
									em.Acceleration = _vn(8, -45, 2)
									em.Squash = NumberSequence.new(1.4)
								else
									em.Color = ColorSequence.new(_cr(185, 215, 255))
									em.Rate = bk * 2.0
									em.Lifetime = _NR.new(1.1, 1.8)
									em.Speed = _NR.new(32, 46)
									em.SpreadAngle = _v2(5, 5)
									em.Size = NumberSequence.new(0.14 * bl)
									em.Acceleration = _vn(1, -30, 0)
									em.Squash = NumberSequence.new(1.1)
								end
							end
						end
						function aU.setTopBarTicker(bf)
							if aY.TickerGui then
								_pc(function()
									aY.TickerGui:Destroy()
								end)
								aY.TickerGui = nil
								table.clear(aY.TickerLabels)
							end
							if not bf then
								return
							end
							local bh = aR.getGuiParent()
							if not bh then
								return
							end
							local bi = _iw("ScreenGui")
							bi.Name = "_ZeroTicker"
							bi.IgnoreGuiInset = _T
							bi.DisplayOrder = 500
							bi.ResetOnSpawn = _F
							local bj = _iw("Frame")
							bj.AnchorPoint = _v2(0.5, 0)
							bj.Position = _un(0.5, 0, 0, 8)
							bj.Size = _uo(330, 26)
							bj.BackgroundColor3 = _cr(16, 17, 22)
							bj.BackgroundTransparency = 0.15
							bj.Parent = bi
							local c = _iw("UICorner")
							c.CornerRadius = UDim.new(0, 6)
							c.Parent = bj
							local st = _iw("UIStroke")
							st.Color = _cr(58, 62, 76)
							st.Thickness = 1
							st.Parent = bj
							local bk = _iw("TextLabel")
							bk.BackgroundTransparency = 1
							bk.Size = _us(1, 1)
							bk.Font = Enum.Font.RobotoMono
							bk.TextSize = 12
							bk.TextColor3 = _cr(235, 238, 245)
							bk.Text = "KATALYST | -- FPS | -- ms | 0s"
							bk.Parent = bj
							bi.Parent = bh
							aY.TickerGui = bi
							aY.TickerLabels.Main = bk
						end
						function aU.updateTickerText()
							if not aY.TickerGui or not aY.TickerLabels.Main then
								return
							end
							local bf = 0
							if a7 then
								local bh, bi = _pc(function()
									return a7.Network.ServerStatsItem["Data Ping"]
								end)
								if bh and bi and type(bi.GetValue) == "function" then
									local bj, v = _pc(bi.GetValue, bi)
									if bj and type(v) == "number" then
										bf = _mf(v)
									end
								end
							end
							local ws = aR.getWorkspace()
							local bh = ws and ws.DistributedGameTime or 0
							aY.TickerLabels.Main.Text = _sf(
								"KATALYST  |  %d FPS  |  %d ms  |  %s",
								_mf(aY.CurrentFps + 0.5),
								bf,
								aR.formatDuration(bh)
							)
						end
						function aU.setFollowCursor(bf)
							if not bf then
								if aY.CursorDrawing then
									aR.removeDrawing(aY.CursorDrawing)
									aY.CursorDrawing = nil
								end
								return
							end
							if not aR.hasDrawing() then
								return
							end
							if not aY.CursorDrawing then
								aY.CursorDrawing = aR.newDrawing(
									"Circle",
									{
										Visible = _T,
										Radius = 6,
										Thickness = 1.6,
										NumSides = 24,
										Filled = _F,
										Color = be("CursorColor", _cr(0, 220, 255)),
										Transparency = 0.9,
										ZIndex = 10,
									}
								)
							end
						end
						function aU.renderStep(dt)
							if aY.Unloaded then
								return
							end
							aY.FpsFrames = aY.FpsFrames + 1
							aY.FpsAccum = aY.FpsAccum + (dt or 0.016)
							if aY.FpsAccum >= 0.5 then
								aY.CurrentFps = aY.FpsFrames / aY.FpsAccum
								aY.FpsFrames = 0
								aY.FpsAccum = 0
							end
							if be("SmoothFreeCam", _F) then
								aU.stepSmoothFreeCam(dt)
							end
							if be("Fullbright", _F) and a2 then
								local bf = _tn(be("BrightVal", 2)) or 2
								a2.Brightness = bf
							end
							if be("FollowCursor", _F) then
								if not aY.CursorDrawing then
									aU.setFollowCursor(_T)
								end
								if aY.CursorDrawing and a1 then
									local bf, bh = _pc(a1.GetMouseLocation, a1)
									if bf and _tf(bh) == "Vector2" then
										aY.CursorDrawing.Position = bh
										aY.CursorDrawing.Color = be("CursorColor", _cr(0, 220, 255)) or _cr(0, 220, 255)
										aY.CursorDrawing.Visible = _T
									end
								end
							elseif aY.CursorDrawing then
								aU.setFollowCursor(_F)
							end
						end
					end
					do
						local bf = {
							{ "Tung Tung Sahur", "144713363604198" },
							{ "IShowSpeed", "168172198202002" },
							{ "SpongeBob", "202718690054997" },
							{ "Patrick", "226771926641501" },
							{ "Iron Man", "223717938271418" },
							{ "Spider-Man", "24062303475423" },
							{ "Monkey", "163469843310033" },
							{ "Ronaldo", "153743446819771" },
							{ "Sun Man", "191207971903334" },
							{ "Skeleton", "15021396217542" },
							{ "Anime Girl", "159462235373875" },
						}
						local bh = {}
						local bi = {}
						for _, bj in _ip(bf) do
							bh[bj[1]] = bj[2]
							_tin(bi, bj[1])
						end
						_tin(bi, "Custom")
						aV.CharacterNames = bi
						function aV.resolveBundleId()
							local bj = _ts(be("CharacterPick", "Tung Tung Sahur") or "")
							if bj ~= "Custom" and bh[bj] then
								return bh[bj]
							end
							local bk = _ts(be("CharacterLink", "") or "")
							local bl = bk:match("bundles/(%d+)")
							if bl then
								return bl
							end
							local bm = bk:match("(%d+)")
							return bm
						end
						function aV.fetchBundleDetails(bj)
							if not bj or bj == "" then
								return nil
							end
							if aY.Character.BundleCache[bj] then
								return aY.Character.BundleCache[bj]
							end
							local bk = "https://catalog.roblox.com/v1/bundles/" .. _ts(bj) .. "/details"
							for bl = 1, 3 do
								local ok, bm, bn = aR.httpGet(bk)
								if ok and type(bm) == "string" and a4 then
									local bo, bq = _pc(a4.JSONDecode, a4, bm)
									if bo and type(bq) == "table" then
										aY.Character.BundleCache[bj] = bq
										return bq
									end
									return nil
								elseif bn == 429 then
									_tkw(1.5 * bl)
								else
									break
								end
							end
							return nil
						end
						function aV.applyBundleToCharacter(bj)
							if not bj or not be("WearCharacter", _F) then
								return
							end
							local bk = bj:FindFirstChildOfClass("Humanoid")
							if not bk or not aZ then
								return
							end
							if aY.Character.Busy then
								return
							end
							aY.Character.Busy = _T
							_tks(function()
								local bl, bm = _pc(function()
									if not aY.Character.SavedDesc then
										local bn, bo = _pc(bk.GetAppliedDescription, bk)
										if bn and _tf(bo) == "Instance" then
											aY.Character.SavedDesc = bo:Clone()
										end
									end
									local bn = aV.resolveBundleId()
									if not bn then
										aR.notify("Custom Character", "Pick a preset or paste a valid bundle link", 3)
										return
									end
									local bo = aV.fetchBundleDetails(bn)
									if not bo or type(bo.items) ~= "table" then
										aR.notify("Custom Character", "Couldn't load that character bundle", 3)
										return
									end
									local bq = nil
									for _, br in _ip(bo.items) do
										if type(br) == "table" and br.type == "UserOutfit" and br.id then
											bq = br.id
											break
										end
									end
									if bq and type(aZ.GetHumanoidDescriptionFromOutfitId) == "function" then
										local br, bs = _pc(aZ.GetHumanoidDescriptionFromOutfitId, aZ, bq)
										if br and _tf(bs) == "Instance" and bj.Parent and bk.Parent then
											_pc(bk.ApplyDescription, bk, bs)
											return
										end
									end
									aR.notify("Custom Character", "Bundle loaded (" .. _ts(bo.name or bn) .. ")", 2)
								end)
								aY.Character.Busy = _F
								if not bl then
									warn("[KatalystHub:Character] " .. _ts(bm))
								end
							end)
						end
						function aV.restoreCharacterAppearance()
							local bj = aR.getHumanoid(ba)
							if bj and aY.Character.SavedDesc then
								_pc(bj.ApplyDescription, bj, aY.Character.SavedDesc)
							end
							aY.Character.SavedDesc = nil
						end
						function aV.setWearCharacter(bj)
							aY.Character.Active = bj == _T
							if aY.Character.Conn then
								_pc(function()
									aY.Character.Conn:Disconnect()
								end)
								aY.Character.Conn = nil
							end
							if bj and ba then
								if ba.Character then
									aV.applyBundleToCharacter(ba.Character)
								end
								aY.Character.Conn = ba.CharacterAdded:Connect(function(bk)
									bk:WaitForChild("Humanoid", 10)
									_tkw(0.25)
									if be("WearCharacter", _F) then
										aV.applyBundleToCharacter(bk)
									end
								end)
							else
								aV.restoreCharacterAppearance()
							end
						end
						function aV.rebuildMaps()
							table.clear(aY.Streamer.NameMap)
							table.clear(aY.Streamer.DisplayMap)
							if not aZ then
								return
							end
							local bj = aR.trim(be("SelfDisplayName", ""))
							local bk = aR.trim(be("SelfUsername", ""))
							local bl = 0
							for _, bm in _ip(aZ:GetPlayers()) do
								if bm == ba then
									if #bj > 0 then
										aY.Streamer.DisplayMap[bm.DisplayName] = bj
									elseif aY.Streamer.Active then
										aY.Streamer.DisplayMap[bm.DisplayName] = "ZeroUser"
									end
									if #bk > 0 then
										aY.Streamer.NameMap[bm.Name] = bk
									elseif aY.Streamer.Active then
										aY.Streamer.NameMap[bm.Name] = "KatalystHub"
									end
								else
									bl = bl + 1
									local bn = aY.Streamer.CustomDisplayMap[bm.DisplayName]
									local bo = aY.Streamer.CustomUserMap[bm.Name]
									if bn then
										aY.Streamer.DisplayMap[bm.DisplayName] = bn
									elseif aY.Streamer.Active then
										aY.Streamer.DisplayMap[bm.DisplayName] = "Player " .. _ts(bl)
									end
									if bo then
										aY.Streamer.NameMap[bm.Name] = bo
									elseif aY.Streamer.Active then
										aY.Streamer.NameMap[bm.Name] = "player_" .. _ts(bl)
									end
								end
							end
						end
						function aV.maskTextObject(bj)
							if not bj or not bj.Parent then
								return
							end
							if not (bj:IsA("TextLabel") or bj:IsA("TextButton") or bj:IsA("TextBox")) then
								return
							end
							if aY.Streamer.SavedTexts[bj] == nil then
								aY.Streamer.SavedTexts[bj] = bj.Text
							end
							local bk = bj.Text
							if type(bk) ~= "string" or #bk == 0 then
								return
							end
							local bl = bk
							for bm, bn in _pr(aY.Streamer.DisplayMap) do
								if #bm >= 2 and bl == bm then
									bl = bn
									break
								elseif #bm >= 3 then
									local bo = bm:gsub("([%(%)%.%%%+%-%*%?%[%]%^%$])", "%%%1")
									bl = bl:gsub(bo, bn)
								end
							end
							for bm, bn in _pr(aY.Streamer.NameMap) do
								if #bm >= 2 then
									if bl == bm then
										bl = bn
										break
									elseif bl == "@" .. bm then
										bl = "@" .. bn
										break
									elseif #bm >= 3 then
										local bo = bm:gsub("([%(%)%.%%%+%-%*%?%[%]%^%$])", "%%%1")
										bl = bl:gsub("@" .. bo, "@" .. bn)
										bl = bl:gsub(bo, bn)
									end
								end
							end
							if bl ~= bj.Text then
								bj.Text = bl
							end
						end
						function aV.hookTextObject(bj)
							if not bj or aY.Streamer.TextConns[bj] then
								return
							end
							if not (bj:IsA("TextLabel") or bj:IsA("TextButton") or bj:IsA("TextBox")) then
								return
							end
							aV.maskTextObject(bj)
							local bk, bl = _pc(function()
								return bj:GetPropertyChangedSignal("Text"):Connect(function()
									if
										aY.Streamer.Active
										or next(aY.Streamer.CustomDisplayMap) ~= nil
										or next(aY.Streamer.CustomUserMap) ~= nil
									then
										aV.maskTextObject(bj)
									end
								end)
							end)
							if bk and bl then
								aY.Streamer.TextConns[bj] = bl
							end
						end
						function aV.stripPlayerAccessories(bj, bk)
							if not bj or not bj.Character then
								return
							end
							if bk then
								if not aY.Streamer.HiddenAccessories[bj] then
									aY.Streamer.HiddenAccessories[bj] = {}
								end
								for _, bl in _ip(bj.Character:GetChildren()) do
									if bl:IsA("Accessory") then
										_tin(aY.Streamer.HiddenAccessories[bj], bl)
										bl.Parent = nil
									end
								end
							else
								local bl = aY.Streamer.HiddenAccessories[bj]
								if type(bl) == "table" then
									for _, bm in _ip(bl) do
										if _tf(bm) == "Instance" and bm.Parent == nil and bj.Character then
											_pc(function()
												bm.Parent = bj.Character
											end)
										end
									end
									aY.Streamer.HiddenAccessories[bj] = nil
								end
							end
						end
						function aV.applyMaskSweep()
							aV.rebuildMaps()
							local bj = {}
							if ba then
								local pg = ba:FindFirstChildOfClass("PlayerGui")
								if pg then
									_tin(bj, pg)
								end
							end
							if a_ then
								_tin(bj, a_)
							end
							for _, bk in _ip(bj) do
								for _, bl in _ip(bk:GetDescendants()) do
									if bl:IsA("TextLabel") or bl:IsA("TextButton") or bl:IsA("TextBox") then
										aV.hookTextObject(bl)
									end
								end
							end
							if aZ and be("StreamerHideHats", _F) then
								for _, bk in _ip(aZ:GetPlayers()) do
									if bk ~= ba then
										aV.stripPlayerAccessories(bk, _T)
									end
								end
							end
						end
						function aV.restoreAllNames()
							aY.Streamer.Active = _F
							if aY.Streamer.DescAddedConn then
								_pc(function()
									aY.Streamer.DescAddedConn:Disconnect()
								end)
								aY.Streamer.DescAddedConn = nil
							end
							if aY.Streamer.PlayerAddedConn then
								_pc(function()
									aY.Streamer.PlayerAddedConn:Disconnect()
								end)
								aY.Streamer.PlayerAddedConn = nil
							end
							for bj, bk in _pr(aY.Streamer.TextConns) do
								_pc(function()
									bk:Disconnect()
								end)
								aY.Streamer.TextConns[bj] = nil
							end
							for bj, bk in _pr(aY.Streamer.SavedTexts) do
								if _tf(bj) == "Instance" and bj.Parent and type(bk) == "string" then
									_pc(function()
										bj.Text = bk
									end)
								end
								aY.Streamer.SavedTexts[bj] = nil
							end
							if aZ then
								for _, bj in _ip(aZ:GetPlayers()) do
									aV.stripPlayerAccessories(bj, _F)
								end
							end
							table.clear(aY.Streamer.CustomUserMap)
							table.clear(aY.Streamer.CustomDisplayMap)
							table.clear(aY.Streamer.NameMap)
							table.clear(aY.Streamer.DisplayMap)
						end
						function aV.setStreamerMode(bj)
							aY.Streamer.Active = bj == _T
							if not bj then
								if
									next(aY.Streamer.CustomDisplayMap) == nil
									and next(aY.Streamer.CustomUserMap) == nil
								then
									aV.restoreAllNames()
								end
								return
							end
							aV.applyMaskSweep()
							if not aY.Streamer.DescAddedConn and ba then
								local pg = ba:FindFirstChildOfClass("PlayerGui")
								if pg then
									aY.Streamer.DescAddedConn = pg.DescendantAdded:Connect(function(bk)
										if aY.Streamer.Active then
											aV.hookTextObject(bk)
										end
									end)
								end
							end
							if not aY.Streamer.PlayerAddedConn and aZ then
								aY.Streamer.PlayerAddedConn = aZ.PlayerAdded:Connect(function()
									if aY.Streamer.Active then
										_tkd(0.2, aV.applyMaskSweep)
									end
								end)
							end
						end
						function aV.applyTargetRename()
							local bj = _ts(be("TargetPlayerRename", "") or "")
							if bj == "" or bj == "--" then
								aR.notify("Name Spoofer", "Pick a player first", 3)
								return
							end
							local bk = aZ and aZ:FindFirstChild(bj)
							if not bk then
								aR.notify("Name Spoofer", "Player not in server", 3)
								return
							end
							local bl = aR.trim(be("TargetDisplayName", ""))
							local bm = aR.trim(be("TargetUsername", ""))
							if #bl > 0 then
								aY.Streamer.CustomDisplayMap[bk.DisplayName] = bl
								if bk.Character then
									local bn = bk.Character:FindFirstChildOfClass("Humanoid")
									if bn then
										_pc(function()
											bn.DisplayName = bl
										end)
									end
								end
							end
							if #bm > 0 then
								aY.Streamer.CustomUserMap[bk.Name] = bm
							end
							aV.applyMaskSweep()
							aR.notify("Name Spoofer", bk.Name .. " renamed everywhere", 3)
						end
					end
					do
						function aX.isValidUrl(bf)
							if type(bf) ~= "string" or #bf < 20 then
								return _F
							end
							return bf:match("^https://[%w%.%-]*discord[app]*%.com/api/webhooks/%d+/[%w%-%_]+") ~= nil
						end
						function aX.canSendNow(bf)
							local t = bf or os.clock()
							if t < aY.Webhook.ReadyAt then
								return _F
							end
							local bh = aY.Webhook.UsedTimestamps
							for i = #bh, 1, -1 do
								if (t - bh[i]) >= 62 then
									_trm(bh, i)
								end
							end
							return #bh < aY.Webhook.PerMinute
						end
						function aX.send(bf, bh, bi, bj)
							local bk = aR.trim(be("WebhookURL", ""))
							if not aX.isValidUrl(bk) then
								return _F, "Invalid or empty Discord webhook URL"
							end
							local bl = aR.getHttpRequestFn()
							if type(bl) ~= "function" then
								return _F, "Executor has no HTTP request support"
							end
							if not a4 then
								return _F, "HttpService unavailable"
							end
							local bm = os.clock()
							if not aX.canSendNow(bm) then
								return _F, "Rate limit cooldown active"
							end
							_tin(aY.Webhook.UsedTimestamps, bm)
							local bn = {}
							if type(bj) == "table" then
								for _, f in _ip(bj) do
									_tin(bn, f)
								end
							end
							_tin(bn, { name = "PlaceId", value = _ts(game.PlaceId), inline = _T })
							_tin(bn, { name = "Players", value = aZ and _ts(#aZ:GetPlayers()) or "?", inline = _T })
							if ba then
								_tin(bn, { name = "Account", value = ba.Name, inline = _T })
							end
							local bo = {
								username = "Katalyst | " .. aP,
								embeds = {
									{
										title = _ts(bf or "Katalyst Alert"),
										description = _ts(bh or ""),
										color = _tn(bi) or 3447003,
										fields = bn,
										footer = { text = "JobId: " .. _ts(game.JobId) },
										timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"),
									},
								},
							}
							local bq, br = _pc(a4.JSONEncode, a4, bo)
							if not bq or type(br) ~= "string" then
								return _F, "JSON encoding failed"
							end
							local bs, bt = _pc(
								bl,
								{ Url = bk, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = br }
							)
							if not bs then
								return _F, _ts(bt)
							end
							if type(bt) == "table" then
								local bu = _tn(bt.StatusCode) or 0
								if bu == 429 then
									local bw = 5
									if type(bt.Headers) == "table" then
										local ra = bt.Headers["retry-after"] or bt.Headers["Retry-After"]
										if _tn(ra) then
											bw = _mx(1, _tn(ra))
										end
									end
									aY.Webhook.ReadyAt = os.clock() + bw
									return _F, "Discord rate limited (" .. _ts(bw) .. "s)"
								elseif bu >= 200 and bu < 300 then
									return _T, "Sent"
								end
								return _F, "HTTP " .. _ts(bu)
							end
							return _T, "Sent"
						end
						function aX.bindLifecycleEvents()
							if aY.Webhook.JoinConn then
								_pc(function()
									aY.Webhook.JoinConn:Disconnect()
								end)
								aY.Webhook.JoinConn = nil
							end
							if aY.Webhook.LeaveConn then
								_pc(function()
									aY.Webhook.LeaveConn:Disconnect()
								end)
								aY.Webhook.LeaveConn = nil
							end
							if aY.Webhook.DeathConn then
								_pc(function()
									aY.Webhook.DeathConn:Disconnect()
								end)
								aY.Webhook.DeathConn = nil
							end
							if aY.Webhook.DeathCharConn then
								_pc(function()
									aY.Webhook.DeathCharConn:Disconnect()
								end)
								aY.Webhook.DeathCharConn = nil
							end
							if aZ then
								aY.Webhook.JoinConn = aZ.PlayerAdded:Connect(function(bf)
									if be("WebhookJoinLeave", _F) then
										_tks(
											aX.send,
											"Player Joined",
											bf.DisplayName .. " (@" .. bf.Name .. ") joined the server.",
											5763719
										)
									end
								end)
								aY.Webhook.LeaveConn = aZ.PlayerRemoving:Connect(function(bf)
									if be("WebhookJoinLeave", _F) then
										_tks(
											aX.send,
											"Player Left",
											bf.DisplayName .. " (@" .. bf.Name .. ") left the server.",
											15105570
										)
									end
								end)
							end
							local function bf(bh)
								if aY.Webhook.DeathConn then
									_pc(function()
										aY.Webhook.DeathConn:Disconnect()
									end)
									aY.Webhook.DeathConn = nil
								end
								if not bh then
									return
								end
								local bi = bh:FindFirstChildOfClass("Humanoid") or bh:WaitForChild("Humanoid", 5)
								if bi and bi.Died then
									aY.Webhook.DeathConn = bi.Died:Connect(function()
										if be("WebhookDeath", _F) then
											_tks(
												aX.send,
												"Character Died",
												"Local player died in " .. aP .. ".",
												15548997
											)
										end
									end)
								end
							end
							if ba then
								if ba.Character then
									_tks(bf, ba.Character)
								end
								aY.Webhook.DeathCharConn = ba.CharacterAdded:Connect(bf)
							end
						end
					end
					do
						local bf = {
							"admin",
							"mod",
							"moderator",
							"owner",
							"dev",
							"developer",
							"staff",
							"manager",
							"tester",
							"helper",
							"creator",
						}
						function aW.saveRejoinSpotAndTeleport()
							local bh = aR.getRoot(ba)
							if not bh then
								aR.notify("Rejoin Spot", "No character found to save spot", 3)
								return
							end
							local bi = { bh.CFrame:GetComponents() }
							local bj = aR.safeWriteJson(
								"rejoin_spot.json",
								{ place = game.PlaceId, job = game.JobId, at = os.time(), cf = bi }
							)
							if not bj then
								aR.notify("Rejoin Spot", "Executor lacks writefile; rejoining without spot save", 3)
							else
								aR.notify("Rejoin Spot", "Position saved — rejoining server...", 3)
							end
							_tkw(0.2)
							if a3 and ba then
								_pc(a3.TeleportToPlaceInstance, a3, game.PlaceId, game.JobId, ba)
							end
						end
						function aW.checkRejoinSpot()
							if aY.ServerBrowser.RejoinChecked then
								return
							end
							aY.ServerBrowser.RejoinChecked = _T
							local bh = aR.safeReadJson("rejoin_spot.json")
							if
								type(bh) ~= "table"
								or bh.place ~= game.PlaceId
								or type(bh.cf) ~= "table"
								or #bh.cf < 12
							then
								return
							end
							local bi = os.time() - (_tn(bh.at) or 0)
							if bi < 0 or bi > 300 then
								aR.safeDeleteFile("rejoin_spot.json")
								return
							end
							_tks(function()
								local bj = os.clock() + 12
								local bk = aR.getRoot(ba)
								while not bk and os.clock() < bj and not aY.Unloaded do
									_tkw(0.25)
									bk = aR.getRoot(ba)
								end
								if bk and not aY.Unloaded then
									local c = bh.cf
									local bl = _cf(
										_tn(c[1]) or 0,
										_tn(c[2]) or 0,
										_tn(c[3]) or 0,
										_tn(c[4]) or 1,
										_tn(c[5]) or 0,
										_tn(c[6]) or 0,
										_tn(c[7]) or 0,
										_tn(c[8]) or 1,
										_tn(c[9]) or 0,
										_tn(c[10]) or 0,
										_tn(c[11]) or 0,
										_tn(c[12]) or 1
									)
									_tkw(0.25)
									bk.AssemblyLinearVelocity = _V3.zero
									bk.CFrame = bl
									aR.notify("Rejoin Spot", "Restored saved spot from previous server", 3)
								end
								aR.safeDeleteFile("rejoin_spot.json")
							end)
						end
						function aW.recordRecentServer()
							local bh = aR.safeReadJson("servers.json")
							if type(bh) ~= "table" then
								bh = {}
							end
							local bi = {}
							local bj = _ts(game.JobId or "")
							if bj ~= "" then
								_tin(
									bi,
									{ placeId = game.PlaceId, jobId = bj, players = aZ and #aZ:GetPlayers() or 0, at = os.time() }
								)
								for _, bk in _ip(bh) do
									if type(bk) == "table" and bk.jobId and bk.jobId ~= bj and #bi < 15 then
										_tin(bi, bk)
									end
								end
								aR.safeWriteJson("servers.json", bi)
							end
							table.clear(aY.ServerBrowser.RecentList)
							table.clear(aY.ServerBrowser.RecentMap)
							for bk, bl in _ip(bi) do
								if type(bl) == "table" and bl.jobId then
									local bm = _ts(bl.jobId):sub(1, 8)
									local bn = _sf("#%d  %s... (%d plrs)", bk, bm, _tn(bl.players) or 0)
									_tin(aY.ServerBrowser.RecentList, bn)
									aY.ServerBrowser.RecentMap[bn] = bl
								end
							end
							if #aY.ServerBrowser.RecentList == 0 then
								_tin(aY.ServerBrowser.RecentList, "No recent servers")
							end
							if
								aF
								and aF.Options
								and aF.Options.RecentServers
								and type(aF.Options.RecentServers.SetValues) == "function"
							then
								_pc(
									aF.Options.RecentServers.SetValues,
									aF.Options.RecentServers,
									aY.ServerBrowser.RecentList
								)
							end
						end
						function aW.joinByLinkOrId(bh)
							local bi = aR.trim(_ts(bh or be("ServerLink", "") or ""))
							if bi == "" then
								aR.notify("Server Join", "Paste a server link or Job ID first", 3)
								return
							end
							local bj = bi:match("gameInstanceId=([%x%-]+)")
							if not bj then
								bj = bi:match("^%s*(%x+%-%x+%-%x+%-%x+%-%x+)%s*$")
							end
							if not bj then
								aR.notify("Server Join", "That isn't a valid server link or Job ID", 3)
								return
							end
							local bk = _tn(bi:match("placeId=(%d+)")) or game.PlaceId
							if a3 and ba then
								aR.notify("Server Join", "Teleporting to instance " .. bj:sub(1, 8) .. "...", 3)
								_pc(a3.TeleportToPlaceInstance, a3, bk, bj, ba)
							end
						end
						function aW.copyJobId()
							local bh = aR.resolveExec("setclipboard") or aR.resolveExec("toclipboard")
							if type(bh) == "function" then
								local ok = _pc(bh, _ts(game.JobId))
								aR.notify(
									"Server",
									ok and "Job ID copied" or "Couldn't copy Job ID",
									3,
									ok and "Success" or "Error"
								)
							else
								aR.notify("Job ID", _ts(game.JobId), 5)
							end
						end
						function aW.showServerAge()
							local ws = aR.getWorkspace()
							local bh = ws and ws.DistributedGameTime or 0
							aR.notify("Server Age", "Server age: " .. aR.formatDuration(bh), 4)
						end
						function aW.fetchFilteredServers()
							table.clear(aY.ServerBrowser.FilteredList)
							table.clear(aY.ServerBrowser.FilteredMap)
							local bh = _ts(be("HopTo", "Random") or "Random")
							local bi = (bh == "Smallest") and "Asc" or "Desc"
							local bj = _tn(be("ServerMinPlayers", 0)) or 0
							local bk = _tn(be("ServerMaxPlayers", 100)) or 100
							if bk < bj then
								bk = bj
							end
							local bl = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								bi
							)
							local ok, bm = aR.httpGet(bl)
							if ok and type(bm) == "string" and a4 then
								local bn, bo = _pc(a4.JSONDecode, a4, bm)
								if bn and type(bo) == "table" and type(bo.data) == "table" then
									local bq = {}
									for _, br in _ip(bo.data) do
										if type(br) == "table" and br.id and br.id ~= game.JobId then
											local bs = _tn(br.playing) or 0
											local bt = _tn(br.maxPlayers) or 100
											if bs >= bj and bs <= bk and bs < bt then
												_tin(bq, br)
											end
										end
									end
									if bh == "Lowest Ping" then
										table.sort(bq, function(a, b)
											return (a.ping or 9999) < (b.ping or 9999)
										end)
									elseif bh == "Smallest" then
										table.sort(bq, function(a, b)
											return (a.playing or 0) < (b.playing or 0)
										end)
									elseif bh == "Fullest" then
										table.sort(bq, function(a, b)
											return (a.playing or 0) > (b.playing or 0)
										end)
									end
									for br, bs in _ip(bq) do
										local bt = bs.ping and (_ts(bs.ping) .. " ms") or ""
										local bu =
											_sf("#%d  %d/%d players  %s", br, bs.playing or 0, bs.maxPlayers or 0, bt)
										_tin(aY.ServerBrowser.FilteredList, bu)
										aY.ServerBrowser.FilteredMap[bu] = bs.id
										aL[bu] = bs.id
									end
								end
							end
							if #aY.ServerBrowser.FilteredList == 0 then
								_tin(aY.ServerBrowser.FilteredList, "No matching servers")
							end
							if
								aF
								and aF.Options
								and aF.Options.ServerPick
								and type(aF.Options.ServerPick.SetValues) == "function"
							then
								_pc(
									aF.Options.ServerPick.SetValues,
									aF.Options.ServerPick,
									aY.ServerBrowser.FilteredList
								)
							end
							return aY.ServerBrowser.FilteredList
						end
						function aW.hopFiltered()
							if be("WebhookServerHop", _F) then
								_tks(
									aX.send,
									"Server Hop",
									"Initiating filtered server hop from JobId " .. _ts(game.JobId),
									5793266
								)
							end
							local bh = aW.fetchFilteredServers()
							local bi = {}
							for _, bj in _ip(bh) do
								local id = aY.ServerBrowser.FilteredMap[bj]
								if id then
									_tin(bi, id)
								end
							end
							if #bi == 0 then
								aR.notify("Server Hop", "No other matching servers found, rejoining...", 3)
								if a3 and ba then
									_pc(a3.Teleport, a3, game.PlaceId, ba)
								end
								return
							end
							local bj = _ts(be("HopTo", "Random") or "Random")
							local bk = bj == "Random" and bi[math.random(1, #bi)] or bi[1]
							if a3 and ba then
								aR.notify("Server Hop", "Hopping to server " .. bk:sub(1, 8) .. "...", 3)
								_pc(a3.TeleportToPlaceInstance, a3, game.PlaceId, bk, ba)
							end
						end
						function aW.refreshPlaces()
							table.clear(aY.ServerBrowser.PlaceList)
							table.clear(aY.ServerBrowser.PlaceMap)
							if a9 and type(a9.GetGamePlacesAsync) == "function" then
								local bh, bi = _pc(a9.GetGamePlacesAsync, a9)
								if bh and bi then
									local bj = 0
									while bj < 10 do
										bj = bj + 1
										local bk, bl = _pc(bi.GetCurrentPage, bi)
										if bk and type(bl) == "table" then
											for _, bm in _ip(bl) do
												if type(bm) == "table" and bm.PlaceId then
													local bn = _ts(bm.Name or ("Place " .. _ts(bm.PlaceId)))
													if aY.ServerBrowser.PlaceMap[bn] then
														bn = bn .. " (" .. _ts(bm.PlaceId) .. ")"
													end
													_tin(aY.ServerBrowser.PlaceList, bn)
													aY.ServerBrowser.PlaceMap[bn] = bm.PlaceId
												end
											end
										end
										if bi.IsFinished then
											break
										end
										local bm = _pc(bi.AdvanceToNextPageAsync, bi)
										if not bm then
											break
										end
									end
								end
							end
							if #aY.ServerBrowser.PlaceList == 0 then
								local bh = "Current: " .. _ts(game.PlaceId)
								_tin(aY.ServerBrowser.PlaceList, bh)
								aY.ServerBrowser.PlaceMap[bh] = game.PlaceId
							end
							if
								aF
								and aF.Options
								and aF.Options.PlacePicker
								and type(aF.Options.PlacePicker.SetValues) == "function"
							then
								_pc(
									aF.Options.PlacePicker.SetValues,
									aF.Options.PlacePicker,
									aY.ServerBrowser.PlaceList
								)
							end
							return aY.ServerBrowser.PlaceList
						end
						function aW.teleportPickedPlace()
							local bh = _ts(be("PlacePicker", "") or "")
							local bi = aY.ServerBrowser.PlaceMap[bh]
							if not bi then
								aR.notify("Place Picker", "Select a place from the dropdown first", 3)
								return
							end
							aR.notify("Place Picker", "Teleporting to " .. bh, 3)
							_tkw(0.2)
							if a3 and ba then
								_pc(a3.Teleport, a3, bi, ba)
							end
						end
						function aW.setAntiKick(bh)
							aY.ServerBrowser.AntiKickEnabled = bh == _T
							if not bh then
								return
							end
							if aY.ServerBrowser.AntiKickInstalled then
								return
							end
							local bi = aR.resolveExec("hookmetamethod")
							local bj = aR.resolveExec("getnamecallmethod")
							local bk = aR.resolveExec("newcclosure")
							local bl = aR.resolveExec("checkcaller")
							if type(bi) ~= "function" or type(bj) ~= "function" then
								aR.notify("Anti Kick", "Your executor can't block kicks", 4, "Error")
								return
							end
							local bm = type(bk) == "function" and bk or function(fn)
								return fn
							end
							local bn = _pc(function()
								local bo
								bo = bi(
									game,
									"__namecall",
									bm(function(self, ...)
										if aY.ServerBrowser.AntiKickEnabled and not aY.Unloaded and self == ba then
											local bq = type(bl) == "function" and bl()
											if not bq then
												local br = _ts(bj() or ""):lower()
												if br == "kick" then
													task.defer(
														aR.notify,
														"Anti Kick",
														"Blocked a client Kick attempt",
														3
													)
													return
												end
											end
										end
										return bo(self, ...)
									end)
								)
								aY.ServerBrowser.OrigNamecall = bo
								aY.ServerBrowser.AntiKickInstalled = _T
							end)
							if not bn then
								aR.notify("Anti Kick", "Failed to install __namecall hook", 4, "Error")
							else
								aR.notify("Anti Kick", "Client Kick protection active", 3)
							end
						end
						function aW.isPlayerStaff(bh)
							if not bh or bh == ba then
								return _F, ""
							end
							if game.CreatorType == Enum.CreatorType.User and bh.UserId == game.CreatorId then
								return _T, "Game Owner"
							end
							if game.CreatorType == Enum.CreatorType.Group and game.CreatorId > 0 then
								local bi, bj = _pc(bh.GetRankInGroup, bh, game.CreatorId)
								if bi and type(bj) == "number" and bj >= 200 then
									local bk, bl = _pc(bh.GetRoleInGroup, bh, game.CreatorId)
									return _T, (bk and _ts(bl)) or ("Rank " .. _ts(bj))
								end
								local bk, bl = _pc(bh.GetRoleInGroup, bh, game.CreatorId)
								if bk and type(bl) == "string" then
									local bm = _slw(bl)
									for _, kw in _ip(bf) do
										if _sfi(bm, kw, 1, _T) then
											return _T, bl
										end
									end
								end
							end
							return _F, ""
						end
						function aW.stepWatchdogs()
							if aY.Unloaded or not aZ then
								return
							end
							local bh = be("StaffAlert", _F) or be("StaffAutoHop", _F)
							if bh then
								for _, bi in _ip(aZ:GetPlayers()) do
									if bi ~= ba and not aY.ServerBrowser.StaffAlerted[bi.UserId] then
										local bj, bk = aW.isPlayerStaff(bi)
										if bj then
											aY.ServerBrowser.StaffAlerted[bi.UserId] = _T
											local bl = _sf("STAFF DETECTED: %s (@%s) [%s]", bi.DisplayName, bi.Name, bk)
											aR.notify("Staff Watchdog", bl, 6, "Error")
											if be("WebhookStaffAlert", _F) then
												_tks(aX.send, "Staff Detected", bl, 15548997)
											end
											if be("StaffAutoHop", _F) then
												_tks(aW.hopFiltered)
												return
											end
										end
									end
								end
							end
							if be("ProximityAlert", _F) then
								local bi = aR.getRoot(ba)
								local bj = _tn(be("KickNearbyDist", 35)) or 35
								if bi then
									local bk = os.clock()
									for _, bl in _ip(aZ:GetPlayers()) do
										if bl ~= ba and bl.Character then
											local r = bl.Character:FindFirstChild("HumanoidRootPart")
											if r and r:IsA("BasePart") then
												local bm = (r.Position - bi.Position).Magnitude
												if bm <= bj then
													local bn = aY.ServerBrowser.ProximityAlerted[bl.UserId] or 0
													if (bk - bn) >= 10 then
														aY.ServerBrowser.ProximityAlerted[bl.UserId] = bk
														local bo = _sf(
															"%s (@%s) entered %.0fm range",
															bl.DisplayName,
															bl.Name,
															bm
														)
														aR.notify("Nearby Alert", bo, 3)
														if be("WebhookProximity", _F) then
															_tks(aX.send, "Nearby Player Alert", bo, 16776960)
														end
													end
												end
											end
										end
									end
								end
							end
						end
						function aW.setKickTimer(bh)
							aY.KickTimer.Active = bh == _T
							if bh then
								local bi = _mx(1, _tn(be("KickTimerMins", 30)) or 30)
								aY.KickTimer.Deadline = os.clock() + bi * 60
								aR.notify("Kick Timer", "Will leave server in " .. _ts(bi) .. " min", 3)
							else
								if aY.KickTimer.Label then
									_pc(aY.KickTimer.Label.SetText, aY.KickTimer.Label, "Kick timer is off")
								end
							end
						end
						function aW.stepKickTimer()
							if not aY.KickTimer.Active then
								return
							end
							local bh = _mx(0, _mf(aY.KickTimer.Deadline - os.clock()))
							if aY.KickTimer.Label then
								_pc(
									aY.KickTimer.Label.SetText,
									aY.KickTimer.Label,
									_sf("Leaving in %d:%02d", _mf(bh / 60), bh % 60)
								)
							end
							if bh <= 0 then
								aY.KickTimer.Active = _F
								aI.KickTimer = _F
								if ba then
									_pc(ba.Kick, ba, "Katalyst: Kick Timer expired")
								end
							end
						end
					end
					do
						local function bf(bh, bi, bj)
							if not bh or type(bh.AddButton) ~= "function" then
								return nil
							end
							if aQ._RegisteredButtons[bi] then
								return nil
							end
							aQ._RegisteredButtons[bi] = _T
							return bh:AddButton(bj)
						end
						local function bh()
							local bi = { "--" }
							if aZ then
								for _, bj in _ip(aZ:GetPlayers()) do
									if bj ~= ba then
										_tin(bi, bj.Name)
									end
								end
							end
							return bi
						end
						local bi = aH.EspTab or aE.EspTab
						if bi and type(bi.AddGroupbox) == "function" then
							local bj = bi:AddGroupbox("Drawing & Stream-Proof ESP", "scan")
							if aR.isFlagMissing("StreamProofESP") then
								bj:AddToggle("StreamProofESP", {
									Text = "Stream-Proof ESP (Drawing)",
									Description = "Renders ESP via executor Drawing API so screen captures stay clean",
									Default = _F,
									Callback = function(bk)
										if bk and not aR.hasDrawing() then
											aR.notify(
												"Stream-Proof ESP",
												"Executor lacks Drawing API; using standard Billboard ESP",
												4
											)
											aI.StreamProofESP = _F
											return
										end
										aI.StreamProofESP = bk
										if not bk then
											aS.clearAll()
										end
									end,
								})
							end
							if aR.isFlagMissing("ESPBoxes") then
								bj:AddToggle("ESPBoxes", {
									Text = "Boxes",
									Description = "Draw 2D or corner boxes around players",
									Default = _T,
									Callback = function(bk)
										aI.ESPBoxes = bk
									end,
								})
							end
							if aR.isFlagMissing("ESPGlow") then
								bj:AddToggle("ESPGlow", {
									Text = "Box Glow",
									Description = "Add a translucent gradient glow inside boxes",
									Default = _T,
									Callback = function(bk)
										aI.ESPGlow = bk
									end,
								})
							end
							if aR.isFlagMissing("ESPTracers") then
								bj:AddToggle("ESPTracers", {
									Text = "Tracers",
									Description = "Draw lines from screen to each visible player",
									Default = _F,
									Callback = function(bk)
										aI.ESPTracers = bk
									end,
								})
							end
							if aR.isFlagMissing("ESPTracerOrigin") then
								bj:AddDropdown("ESPTracerOrigin", {
									Text = "Tracer Origin",
									Values = { "Bottom", "Center", "Mouse" },
									Default = "Bottom",
									Callback = function(bk)
										aI.ESPTracerOrigin = _ts(bk or "Bottom")
									end,
								})
							end
							if aR.isFlagMissing("ESPShowArmor") then
								bj:AddToggle("ESPShowArmor", {
									Text = "Armor Bar",
									Description = "Show armor/shield bar when the game exposes armor values",
									Default = _T,
									Callback = function(bk)
										aI.ESPShowArmor = bk
									end,
								})
							end
							if aR.isFlagMissing("ESPTeamCheck") then
								bj:AddToggle("ESPTeamCheck", {
									Text = "Team Check",
									Description = "Skip players on your own Roblox Team",
									Default = _F,
									Callback = function(bk)
										aI.ESPTeamCheck = bk
									end,
								})
							end
							if aR.isFlagMissing("ESPRainbow") then
								bj:AddToggle("ESPRainbow", {
									Text = "Rainbow ESP",
									Description = "Cycle ESP colors smoothly across the spectrum",
									Default = _F,
									Callback = function(bk)
										aI.ESPRainbow = bk
									end,
								})
							end
							local bk = bi:AddGroupbox("ESP Overlay Style", "palette")
							if aR.isFlagMissing("BoxType") then
								bk:AddDropdown("BoxType", {
									Text = "Box Type",
									Description = "Choose box rendering style",
									Values = { "2D", "Corner" },
									Default = "2D",
									Callback = function(bl)
										aI.BoxType = _ts(bl or "2D")
									end,
								})
							end
							if aR.isFlagMissing("EspFont") then
								bk:AddDropdown("EspFont", {
									Text = "ESP Font",
									Description = "The font ESP Drawing text uses",
									Values = {
										"JetBrains Mono",
										"Roboto",
										"Builder Sans",
										"Gotham",
										"Montserrat",
										"Ubuntu",
										"System",
										"Plex",
										"Monospace",
									},
									Default = "JetBrains Mono",
									Callback = function(bl)
										aI.EspFont = _ts(bl or "JetBrains Mono")
									end,
								})
							end
							if aR.isFlagMissing("ESPFontSize") then
								bk:AddSlider("ESPFontSize", {
									Text = "ESP Text Size",
									Default = 13,
									Min = 10,
									Max = 22,
									Decimals = 0,
									Callback = function(bl)
										aI.ESPFontSize = _tn(bl) or 13
									end,
								})
							end
							if aR.isFlagMissing("GlowT1") then
								bk:AddSlider("GlowT1", {
									Text = "Glow Top Trans",
									Description = "How see-through the glow's top half is",
									Default = 0.75,
									Min = 0,
									Max = 1,
									Decimals = 2,
									Callback = function(bl)
										aI.GlowT1 = _tn(bl) or 0.75
									end,
								})
							end
							if aR.isFlagMissing("GlowT2") then
								bk:AddSlider("GlowT2", {
									Text = "Glow Bot Trans",
									Description = "How see-through the glow's bottom half is",
									Default = 0.75,
									Min = 0,
									Max = 1,
									Decimals = 2,
									Callback = function(bl)
										aI.GlowT2 = _tn(bl) or 0.75
									end,
								})
							end
							if aR.isFlagMissing("BoxTopColor") then
								bk:AddColorPicker("BoxTopColor", {
									Text = "Box Top",
									Default = _cr(0, 255, 130),
									Callback = function(bl)
										aI.BoxTopColor = bl
									end,
								})
							end
							if aR.isFlagMissing("BoxBotColor") then
								bk:AddColorPicker("BoxBotColor", {
									Text = "Box Bottom",
									Default = _cr(255, 255, 255),
									Callback = function(bl)
										aI.BoxBotColor = bl
									end,
								})
							end
							if aR.isFlagMissing("ESPOutlineColor") then
								bk:AddColorPicker("ESPOutlineColor", {
									Text = "Outline Color",
									Default = _cr(0, 0, 0),
									Callback = function(bl)
										aI.ESPOutlineColor = bl
									end,
								})
							end
							if aR.isFlagMissing("TargetESP") then
								bk:AddToggle("TargetESP", {
									Text = "Target ESP",
									Description = "Highlights your active Target tab player",
									Default = _F,
									Callback = function(v)
										aI.TargetESP = v == _T
									end,
								})
							end
							local bl = bi:AddGroupbox("World & Object ESP", "box-select")
							if aR.isFlagMissing("WorldESPEnabled") then
								bl:AddToggle("WorldESPEnabled", {
									Text = "World ESP",
									Description = "Highlight prompts, pickups, seats, or custom named objects",
									Default = _F,
									Callback = function(bm)
										aI.WorldESPEnabled = bm
										if bm then
											_tks(aT.scan)
										else
											aT.clearAll()
										end
									end,
								})
							end
							if aR.isFlagMissing("WorldESPPrompts") then
								bl:AddToggle("WorldESPPrompts", {
									Text = "ProximityPrompts",
									Default = _T,
									Callback = function(bm)
										aI.WorldESPPrompts = bm
										if be("WorldESPEnabled", _F) then
											_tks(aT.scan)
										end
									end,
								})
							end
							if aR.isFlagMissing("WorldESPTools") then
								bl:AddToggle("WorldESPTools", {
									Text = "Dropped Tools",
									Default = _T,
									Callback = function(bm)
										aI.WorldESPTools = bm
										if be("WorldESPEnabled", _F) then
											_tks(aT.scan)
										end
									end,
								})
							end
							if aR.isFlagMissing("WorldESPSeats") then
								bl:AddToggle("WorldESPSeats", {
									Text = "Seats & Vehicles",
									Default = _F,
									Callback = function(bm)
										aI.WorldESPSeats = bm
										if be("WorldESPEnabled", _F) then
											_tks(aT.scan)
										end
									end,
								})
							end
							if aR.isFlagMissing("WorldESPModels") then
								bl:AddToggle("WorldESPModels", {
									Text = "Top-Level Models",
									Default = _F,
									Callback = function(bm)
										aI.WorldESPModels = bm
										if be("WorldESPEnabled", _F) then
											_tks(aT.scan)
										end
									end,
								})
							end
							if aR.isFlagMissing("WorldESPCustomFilter") then
								bl:AddInput("WorldESPCustomFilter", {
									Text = "Custom Object Filter",
									Placeholder = "chest, crate, door...",
									Default = "",
									Callback = function(bm)
										aI.WorldESPCustomFilter = _ts(bm or "")
										if be("WorldESPEnabled", _F) then
											_tks(aT.scan)
										end
									end,
								})
							end
							if aR.isFlagMissing("WorldESPDist") then
								bl:AddSlider("WorldESPDist", {
									Text = "World ESP Distance",
									Default = 1500,
									Min = 100,
									Max = 10000,
									Decimals = 0,
									Callback = function(bm)
										aI.WorldESPDist = _tn(bm) or 1500
									end,
								})
							end
							if aR.isFlagMissing("WorldESPColor") then
								bl:AddColorPicker("WorldESPColor", {
									Text = "World ESP Color",
									Default = _cr(255, 210, 75),
									Callback = function(bm)
										aI.WorldESPColor = bm
									end,
								})
							end
							bf(bl, "WorldESP_ScanNow", {
								Text = "Scan World Objects",
								Description = "Runs an immediate workspace object ESP scan",
								Callback = function()
									if not be("WorldESPEnabled", _F) then
										aI.WorldESPEnabled = _T
										if
											aF
											and aF.Options
											and aF.Options.WorldESPEnabled
											and type(aF.Options.WorldESPEnabled.SetValue) == "function"
										then
											_pc(aF.Options.WorldESPEnabled.SetValue, aF.Options.WorldESPEnabled, _T)
										end
									end
									aT.scan()
									local bm = 0
									for _ in _pr(aY.WorldESPEntries) do
										bm = bm + 1
									end
									aR.notify("World ESP", "Tracked " .. _ts(bm) .. " world objects", 3)
								end,
							})
							bf(bl, "WorldESP_ClearNow", {
								Text = "Clear World ESP",
								Callback = function()
									aT.clearAll()
									aR.notify("World ESP", "Cleared world ESP overlays", 2)
								end,
							})
						end
						local bj = aH.WorldTab or aE.WorldTab
						if bj and type(bj.AddGroupbox) == "function" then
							local bk = bj:AddGroupbox("Camera & Performance", "sliders")
							if aR.isFlagMissing("SmoothFreeCam") then
								bk:AddToggle("SmoothFreeCam", {
									Text = "Smooth Free Cam",
									Description = "Interpolated freecam with Shift boost & Alt slow-mo",
									Default = _F,
									Callback = function(bl)
										aI.SmoothFreeCam = bl
										aU.setSmoothFreeCam(bl)
									end,
								})
							end
							if aR.isFlagMissing("CameraMinZoom") then
								bk:AddToggle("CameraMinZoom", {
									Text = "Unlock 1st Person Zoom",
									Description = "Sets CameraMinZoomDistance to 0",
									Default = _F,
									Callback = function(bl)
										aI.CameraMinZoom = bl
										aU.setCameraMinZoom(bl)
									end,
								})
							end
							if aR.isFlagMissing("BrightVal") then
								bk:AddSlider("BrightVal", {
									Text = "Fullbright Intensity",
									Description = "How bright Fullbright pushes Lighting.Brightness",
									Default = 2,
									Min = 1,
									Max = 10,
									Decimals = 1,
									Callback = function(bl)
										aI.BrightVal = _tn(bl) or 2
									end,
								})
							end
							if aR.isFlagMissing("GraphicsOptimizer") then
								bk:AddToggle("GraphicsOptimizer", {
									Text = "Graphics Optimizer",
									Description = "Reversible low-spec mode (SmoothPlastic, no shadows/particles)",
									Default = _F,
									Callback = function(bl)
										aI.GraphicsOptimizer = bl
										_tks(aU.setGraphicsOptimizer, bl)
									end,
								})
							end
							if aR.isFlagMissing("No3DRender") then
								bk:AddToggle("No3DRender", {
									Text = "Disable 3D Rendering",
									Description = "Stops world 3D rendering for minimum CPU/GPU usage while AFK",
									Default = _F,
									Callback = function(bl)
										aI.No3DRender = bl
										aU.setNo3DRender(bl)
									end,
								})
							end
							if aR.isFlagMissing("HideScreenAFK") then
								bk:AddToggle("HideScreenAFK", {
									Text = "Hide Screen",
									Description = "Covers your screen with the Katalyst AFK banner",
									Default = _F,
									Callback = function(bl)
										aI.HideScreenAFK = bl
										aU.setHideScreen(bl)
									end,
								})
							end
							local bl = bj:AddGroupbox("Weather & HUD", "cloud-sun-rain")
							if aR.isFlagMissing("WeatherEnabled") then
								bl:AddToggle("WeatherEnabled", {
									Text = "Client Weather",
									Default = _F,
									Callback = function(bm)
										aI.WeatherEnabled = bm
										aU.updateWeatherConfig()
									end,
								})
							end
							if aR.isFlagMissing("WeatherMode") then
								bl:AddDropdown("WeatherMode", {
									Text = "Weather Kind",
									Values = { "Off", "Rain", "Snow", "Storm" },
									Default = "Off",
									Callback = function(bm)
										aI.WeatherMode = _ts(bm or "Off")
										aU.updateWeatherConfig()
									end,
								})
							end
							if aR.isFlagMissing("WeatherAmount") then
								bl:AddSlider("WeatherAmount", {
									Text = "Weather Amount",
									Default = 100,
									Min = 25,
									Max = 250,
									Decimals = 0,
									Suffix = "%",
									Callback = function(bm)
										aI.WeatherAmount = _tn(bm) or 100
										aU.updateWeatherConfig()
									end,
								})
							end
							if aR.isFlagMissing("WeatherArea") then
								bl:AddSlider("WeatherArea", {
									Text = "Weather Area",
									Default = 45,
									Min = 15,
									Max = 140,
									Decimals = 0,
									Callback = function(bm)
										aI.WeatherArea = _tn(bm) or 45
										aU.updateWeatherConfig()
									end,
								})
							end
							if aR.isFlagMissing("WeatherSize") then
								bl:AddSlider("WeatherSize", {
									Text = "Weather Size",
									Default = 100,
									Min = 40,
									Max = 250,
									Decimals = 0,
									Suffix = "%",
									Callback = function(bm)
										aI.WeatherSize = _tn(bm) or 100
										aU.updateWeatherConfig()
									end,
								})
							end
							if aR.isFlagMissing("TopBarTicker") then
								bl:AddToggle("TopBarTicker", {
									Text = "Top Bar Ticker",
									Description = "Shows live FPS, Ping, and Server Age at the top of the screen",
									Default = _F,
									Callback = function(bm)
										aI.TopBarTicker = bm
										aU.setTopBarTicker(bm)
									end,
								})
							end
							if aR.isFlagMissing("FollowCursor") then
								bl:AddToggle("FollowCursor", {
									Text = "Cursor Indicator",
									Description = "Draws a clean accent ring at your mouse pointer",
									Default = _F,
									Callback = function(bm)
										aI.FollowCursor = bm
										aU.setFollowCursor(bm)
									end,
								})
							end
							if aR.isFlagMissing("CursorColor") then
								bl:AddColorPicker("CursorColor", {
									Text = "Cursor Color",
									Default = _cr(0, 220, 255),
									Callback = function(bm)
										aI.CursorColor = bm
									end,
								})
							end
							local bm = bj:AddGroupbox("Character & Streamer Mode", "venetian-mask")
							bm:AddLabel("Welcome — Custom Characters")
							if aR.isFlagMissing("CharacterPick") then
								bm:AddDropdown("CharacterPick", {
									Text = "Preset Character",
									Description = "Who you turn into via Catalog Bundle API",
									Values = aV.CharacterNames,
									Default = "Tung Tung Sahur",
									Callback = function(bn)
										aI.CharacterPick = _ts(bn or "Tung Tung Sahur")
										if be("WearCharacter", _F) and ba and ba.Character then
											aV.applyBundleToCharacter(ba.Character)
										end
									end,
								})
							end
							if aR.isFlagMissing("CharacterLink") then
								bm:AddInput("CharacterLink", {
									Text = "Custom Bundle Link",
									Placeholder = "roblox.com/bundles/...",
									Default = "",
									Callback = function(bn)
										aI.CharacterLink = _ts(bn or "")
										if
											be("WearCharacter", _F)
											and aI.CharacterPick == "Custom"
											and ba
											and ba.Character
										then
											aV.applyBundleToCharacter(ba.Character)
										end
									end,
								})
							end
							if aR.isFlagMissing("WearCharacter") then
								bm:AddToggle("WearCharacter", {
									Text = "Wear Character",
									Description = "Applies the selected Roblox bundle outfit locally",
									Default = _F,
									Callback = function(bn)
										aI.WearCharacter = bn
										aV.setWearCharacter(bn)
									end,
								})
							end
							if aR.isFlagMissing("StreamerMode") then
								bm:AddToggle("StreamerMode", {
									Text = "Streamer Mode",
									Description = "Masks player names & @usernames across game UIs",
									Default = _F,
									Callback = function(bn)
										aI.StreamerMode = bn
										aV.setStreamerMode(bn)
									end,
								})
							end
							if aR.isFlagMissing("StreamerHideHats") then
								bm:AddToggle("StreamerHideHats", {
									Text = "Strip Other Accessories",
									Description = "Hides other players' hats/accessories while Streamer Mode is on",
									Default = _F,
									Callback = function(bn)
										aI.StreamerHideHats = bn
										if aZ then
											for _, bo in _ip(aZ:GetPlayers()) do
												if bo ~= ba then
													aV.stripPlayerAccessories(bo, bn)
												end
											end
										end
									end,
								})
							end
							if aR.isFlagMissing("SelfDisplayName") then
								bm:AddInput("SelfDisplayName", {
									Text = "Your Display Name",
									Placeholder = "New display name...",
									Default = "",
									Callback = function(bn)
										aI.SelfDisplayName = _ts(bn or "")
										if be("StreamerMode", _F) then
											aV.applyMaskSweep()
										end
									end,
								})
							end
							if aR.isFlagMissing("SelfUsername") then
								bm:AddInput("SelfUsername", {
									Text = "Your Username",
									Placeholder = "New username...",
									Default = "",
									Callback = function(bn)
										aI.SelfUsername = _ts(bn or "")
										if be("StreamerMode", _F) then
											aV.applyMaskSweep()
										end
									end,
								})
							end
							if aR.isFlagMissing("TargetPlayerRename") then
								bm:AddDropdown("TargetPlayerRename", {
									Text = "Rename Player",
									Values = bh(),
									Default = "--",
									Callback = function(bn)
										aI.TargetPlayerRename = _ts(bn or "")
									end,
								})
							end
							if aR.isFlagMissing("TargetDisplayName") then
								bm:AddInput("TargetDisplayName", {
									Text = "Target Display Name",
									Placeholder = "Their new display name...",
									Default = "",
									Callback = function(bn)
										aI.TargetDisplayName = _ts(bn or "")
									end,
								})
							end
							if aR.isFlagMissing("TargetUsername") then
								bm:AddInput("TargetUsername", {
									Text = "Target Username",
									Placeholder = "Their new username...",
									Default = "",
									Callback = function(bn)
										aI.TargetUsername = _ts(bn or "")
									end,
								})
							end
							bf(bm, "Identity_RefreshRenameList", {
								Text = "Refresh Rename List",
								Callback = function()
									if
										aF
										and aF.Options
										and aF.Options.TargetPlayerRename
										and type(aF.Options.TargetPlayerRename.SetValues) == "function"
									then
										aF.Options.TargetPlayerRename:SetValues(bh())
									end
								end,
							})
							bf(bm, "Identity_ApplyRename", {
								Text = "Apply Rename",
								Callback = function()
									aV.applyTargetRename()
								end,
							})
							bf(bm, "Identity_ResetNames", {
								Text = "Reset All Names",
								Callback = function()
									aV.restoreAllNames()
									aI.StreamerMode = _F
									if
										aF
										and aF.Options
										and aF.Options.StreamerMode
										and type(aF.Options.StreamerMode.SetValue) == "function"
									then
										_pc(aF.Options.StreamerMode.SetValue, aF.Options.StreamerMode, _F)
									end
									aR.notify("Name Spoofer", "Restored all masked names", 3)
								end,
							})
						end
						local bk = aH.ServerTab or aE.ServerTab
						if bk and type(bk.AddGroupbox) == "function" then
							local bl = bk:AddGroupbox("Watchdogs & Anti-Kick", "shield-alert")
							if aR.isFlagMissing("AntiKick") then
								bl:AddToggle("AntiKick", {
									Text = "Anti Kick",
									Description = "Blocks client-side LocalPlayer:Kick calls via __namecall",
									Default = _F,
									Callback = function(bm)
										aI.AntiKick = bm
										aW.setAntiKick(bm)
									end,
								})
							end
							if aR.isFlagMissing("StaffAlert") then
								bl:AddToggle("StaffAlert", {
									Text = "Staff Alert",
									Description = "Notify when a game admin/staff member is in or joins the server",
									Default = _T,
									Callback = function(bm)
										aI.StaffAlert = bm
									end,
								})
							end
							if aR.isFlagMissing("StaffAutoHop") then
								bl:AddToggle("StaffAutoHop", {
									Text = "Staff Auto Hop",
									Description = "Automatically server hop if staff is detected",
									Default = _F,
									Callback = function(bm)
										aI.StaffAutoHop = bm
									end,
								})
							end
							if aR.isFlagMissing("ProximityAlert") then
								bl:AddToggle("ProximityAlert", {
									Text = "Nearby Player Alert",
									Description = "Notify when another player enters your Alert Range",
									Default = _F,
									Callback = function(bm)
										aI.ProximityAlert = bm
									end,
								})
							end
							if aR.isFlagMissing("KickTimerMins") then
								bl:AddSlider("KickTimerMins", {
									Text = "Kick Timer (Minutes)",
									Description = "Leaves the server after this long",
									Default = 30,
									Min = 1,
									Max = 240,
									Decimals = 0,
									Callback = function(bm)
										aI.KickTimerMins = _tn(bm) or 30
									end,
								})
							end
							aY.KickTimer.Label = bl:AddLabel("Kick timer is off")
							if aR.isFlagMissing("KickTimer") then
								bl:AddToggle("KickTimer", {
									Text = "Kick Timer",
									Description = "Disconnects cleanly when the countdown finishes",
									Default = _F,
									Callback = function(bm)
										aI.KickTimer = bm
										aW.setKickTimer(bm)
									end,
								})
							end
							local bm = bk:AddGroupbox("Server Browser & Places", "server-cog")
							if aR.isFlagMissing("ServerMinPlayers") then
								bm:AddSlider("ServerMinPlayers", {
									Text = "Min Players Filter",
									Default = 0,
									Min = 0,
									Max = 99,
									Decimals = 0,
									Callback = function(bn)
										aI.ServerMinPlayers = _tn(bn) or 0
									end,
								})
							end
							if aR.isFlagMissing("ServerMaxPlayers") then
								bm:AddSlider("ServerMaxPlayers", {
									Text = "Max Players Filter",
									Default = 100,
									Min = 1,
									Max = 100,
									Decimals = 0,
									Callback = function(bn)
										aI.ServerMaxPlayers = _tn(bn) or 100
									end,
								})
							end
							bf(bm, "Server_FilteredRefresh", {
								Text = "Filter & Refresh Servers",
								Description = "Updates the Server List using Min/Max Player filters",
								Callback = function()
									_tks(function()
										local bn = aW.fetchFilteredServers()
										aR.notify("Server Browser", _ts(#bn) .. " entries loaded", 3)
									end)
								end,
							})
							bf(bm, "Server_FilteredHop", {
								Text = "Filtered Server Hop",
								Description = "Hops to a server matching Min/Max Players & Hop To",
								Callback = function()
									_tks(aW.hopFiltered)
								end,
							})
							bf(bm, "Server_RejoinSameSpot", {
								Text = "Rejoin Same Spot",
								Description = "Rejoins this server and puts you back at your current coordinates",
								Callback = function()
									_tks(aW.saveRejoinSpotAndTeleport)
								end,
							})
							bf(bm, "Server_AgeBtn", {
								Text = "Server Age",
								Callback = function()
									aW.showServerAge()
								end,
							})
							bf(bm, "Server_CopyJobId", {
								Text = "Copy Job ID",
								Callback = function()
									aW.copyJobId()
								end,
							})
							if aR.isFlagMissing("ServerLink") then
								bm:AddInput("ServerLink", {
									Text = "Server Link / Job ID",
									Placeholder = "Paste a server link or ID...",
									Default = "",
									Callback = function(bn)
										aI.ServerLink = _ts(bn or "")
									end,
								})
							end
							bf(bm, "Server_JoinLink", {
								Text = "Join Server Link / ID",
								Description = "Joins the server you pasted above",
								Callback = function()
									aW.joinByLinkOrId(aI.ServerLink)
								end,
							})
							if aR.isFlagMissing("RecentServers") then
								bm:AddDropdown("RecentServers", {
									Text = "Recent Servers",
									Description = "Servers of this game you were in",
									Values = { "No recent servers" },
									Default = "No recent servers",
									Callback = function(bn)
										aI.RecentServers = _ts(bn or "")
									end,
								})
							end
							bf(bm, "Server_JoinRecent", {
								Text = "Join Recent Server",
								Callback = function()
									local bn = aY.ServerBrowser.RecentMap[aI.RecentServers]
									if type(bn) == "table" and bn.jobId and a3 and ba then
										a3:TeleportToPlaceInstance(bn.placeId or game.PlaceId, bn.jobId, ba)
									else
										aR.notify("Recent Servers", "Pick a recent server first", 3)
									end
								end,
							})
							if aR.isFlagMissing("PlacePicker") then
								bm:AddDropdown("PlacePicker", {
									Text = "Select Place",
									Description = "Sub-places belonging to this experience",
									Values = { "Current: " .. _ts(game.PlaceId) },
									Default = "Current: " .. _ts(game.PlaceId),
									Callback = function(bn)
										aI.PlacePicker = _ts(bn or "")
									end,
								})
							end
							bf(bm, "Server_RefreshPlaces", {
								Text = "Refresh Places",
								Callback = function()
									_tks(function()
										local bn = aW.refreshPlaces()
										aR.notify("Places", "Loaded " .. _ts(#bn) .. " place(s)", 3)
									end)
								end,
							})
							bf(bm, "Server_TeleportPickedPlace", {
								Text = "Teleport Picked Place",
								Callback = function()
									_tks(aW.teleportPickedPlace)
								end,
							})
							local bn = bk:AddGroupbox("Discord Webhook", "webhook")
							if aR.isFlagMissing("WebhookURL") then
								bn:AddInput("WebhookURL", {
									Text = "Webhook URL",
									Placeholder = "https://discord.com/api/webhooks/...",
									Default = "",
									Callback = function(bo)
										aI.WebhookURL = _ts(bo or "")
									end,
								})
							end
							if aR.isFlagMissing("WebhookStaffAlert") then
								bn:AddToggle("WebhookStaffAlert", {
									Text = "Alert on Staff Detection",
									Default = _F,
									Callback = function(bo)
										aI.WebhookStaffAlert = bo
									end,
								})
							end
							if aR.isFlagMissing("WebhookProximity") then
								bn:AddToggle("WebhookProximity", {
									Text = "Alert on Nearby Player",
									Default = _F,
									Callback = function(bo)
										aI.WebhookProximity = bo
									end,
								})
							end
							if aR.isFlagMissing("WebhookServerHop") then
								bn:AddToggle("WebhookServerHop", {
									Text = "Log Server Hops",
									Default = _F,
									Callback = function(bo)
										aI.WebhookServerHop = bo
									end,
								})
							end
							if aR.isFlagMissing("WebhookJoinLeave") then
								bn:AddToggle("WebhookJoinLeave", {
									Text = "Log Player Join / Leave",
									Default = _F,
									Callback = function(bo)
										aI.WebhookJoinLeave = bo
									end,
								})
							end
							if aR.isFlagMissing("WebhookDeath") then
								bn:AddToggle("WebhookDeath", {
									Text = "Log Local Death",
									Default = _F,
									Callback = function(bo)
										aI.WebhookDeath = bo
									end,
								})
							end
							bf(bn, "Webhook_TestBtn", {
								Text = "Test Webhook",
								Description = "Sends a test embed to verify your Discord webhook URL",
								Callback = function()
									_tks(function()
										local ok, bo = aX.send(
											"Webhook Test",
											"Katalyst Universal Fallback webhook connected.",
											5763719
										)
										aR.notify(
											"Discord Webhook",
											ok and "Test embed sent!" or ("Failed: " .. _ts(bo)),
											4,
											ok and "Success" or "Error"
										)
									end)
								end,
							})
						end
					end
					do
						if aZ then
							aR.trackConn(aZ.PlayerRemoving:Connect(function(bf)
								aS.destroyEntry(bf)
								if bf then
									aY.ServerBrowser.StaffAlerted[bf.UserId] = nil
									aY.ServerBrowser.ProximityAlerted[bf.UserId] = nil
								end
							end))
						end
						_tin(S.RenderHooks, {
							name = "VisualsExt_Render",
							fn = function(dt)
								if aY.Unloaded then
									return
								end
								bc("DrawingESP_Render", aS.renderStep, dt)
								bc("WorldESP_Render", aT.renderDrawingStep)
								bc("World_Render", aU.renderStep, dt)
							end,
						})
						_tin(S.StepHooks, {
							name = "VisualsExt_Step",
							fn = function()
								if aY.Unloaded then
									return
								end
								local bf = os.clock()
								if (bf - aY.StepTimers.WorldESP) >= 1.0 then
									aY.StepTimers.WorldESP = bf
									if be("WorldESPEnabled", _F) then
										bc("WorldESP_Scan", aT.scan)
									end
								end
								if (bf - aY.StepTimers.Weather) >= 0.1 then
									aY.StepTimers.Weather = bf
									if aY.WeatherPart and aY.WeatherPart.Parent then
										local bh = aR.getCamera()
										if bh then
											aY.WeatherPart.CFrame = _cf(bh.CFrame.Position + _vn(0, 22, 0))
										end
									end
								end
								if (bf - aY.StepTimers.Watchdogs) >= 0.75 then
									aY.StepTimers.Watchdogs = bf
									bc("Server_Watchdogs", aW.stepWatchdogs)
								end
								if (bf - aY.StepTimers.KickTimer) >= 0.5 then
									aY.StepTimers.KickTimer = bf
									if aY.KickTimer.Active then
										bc("Server_KickTimer", aW.stepKickTimer)
									end
								end
								if (bf - aY.StepTimers.Ticker) >= 0.5 then
									aY.StepTimers.Ticker = bf
									if aY.TickerGui then
										bc("World_Ticker", aU.updateTickerText)
									end
								end
								if (bf - aY.StepTimers.Streamer) >= 1.5 then
									aY.StepTimers.Streamer = bf
									if aY.Streamer.Active then
										bc("Identity_MaskSweep", aV.applyMaskSweep)
									end
								end
							end,
						})
						_tin(S.UnloadHooks, function()
							aY.Unloaded = _T
							aY.ServerBrowser.AntiKickEnabled = _F
							aY.KickTimer.Active = _F
							aR.disconnectAll()
							aS.clearAll()
							aT.clearAll()
							if aY.SmoothCam.Active then
								aU.setSmoothFreeCam(_F)
							end
							if aY.OrigMinZoom ~= nil then
								aU.setCameraMinZoom(_F)
							end
							if aY.GraphicsOrig.Saved then
								aU.setGraphicsOptimizer(_F)
							end
							if aY.No3DRenderActive then
								aU.setNo3DRender(_F)
							end
							aU.setHideScreen(_F)
							aU.setTopBarTicker(_F)
							aU.setFollowCursor(_F)
							aU.clearWeather()
							if aY.Character.Conn then
								_pc(function()
									aY.Character.Conn:Disconnect()
								end)
								aY.Character.Conn = nil
							end
							if aY.Character.Active or aY.Character.SavedDesc then
								aV.restoreCharacterAppearance()
							end
							aV.restoreAllNames()
							if aY.Webhook.JoinConn then
								_pc(function()
									aY.Webhook.JoinConn:Disconnect()
								end)
								aY.Webhook.JoinConn = nil
							end
							if aY.Webhook.LeaveConn then
								_pc(function()
									aY.Webhook.LeaveConn:Disconnect()
								end)
								aY.Webhook.LeaveConn = nil
							end
							if aY.Webhook.DeathConn then
								_pc(function()
									aY.Webhook.DeathConn:Disconnect()
								end)
								aY.Webhook.DeathConn = nil
							end
							if aY.Webhook.DeathCharConn then
								_pc(function()
									aY.Webhook.DeathCharConn:Disconnect()
								end)
								aY.Webhook.DeathCharConn = nil
							end
						end)
						aX.bindLifecycleEvents()
						_tks(aW.recordRecentServer)
						_tks(aW.checkRejoinSpot)
					end
				end
			end)()
			if type(aD) == "function" then
				aD(aC)
			end
		end
		do
			local aD = (function()
				return function(aE)
					local aF = aE.Library
					local aG = aE.Window
					local S = aE.S
					local aH = aE.safeCall
					local aI = aE.CLEAN_SLUG
					local aJ = aE.RunService
						or (aE.Services and aE.Services.RunService)
						or _pc(function()
							return game:GetService("RunService")
						end) and game:GetService("RunService")
					local aK = {}
					if aJ then
						_tin(
							aK,
							aJ.Heartbeat:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, aL in _ip(S.StepHooks or {}) do
									if type(aL) == "function" then
										aH("StepHook_" .. _ts(i), aL, dt)
									elseif type(aL) == "table" and type(aL.fn) == "function" then
										aH(aL.name or ("StepHook_" .. _ts(i)), aL.fn, dt)
									end
								end
							end)
						)
						_tin(
							aK,
							aJ.RenderStepped:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, aL in _ip(S.RenderHooks or {}) do
									if type(aL) == "function" then
										aH("RenderHook_" .. _ts(i), aL, dt)
									elseif type(aL) == "table" and type(aL.fn) == "function" then
										aH(aL.name or ("RenderHook_" .. _ts(i)), aL.fn, dt)
									end
								end
							end)
						)
					end
					aF:OnUnload(function()
						S.Unloaded = _T
						for _, c in _ip(aK) do
							if c and c.Disconnect then
								_pc(function()
									c:Disconnect()
								end)
							end
						end
						table.clear(aK)
						for _, fn in _ip(S.UnloadHooks or {}) do
							if type(fn) == "function" then
								_pc(fn)
							end
						end
					end)
					aF:CreateSettingsTab(aG)
					aF:TryAutoload("KatalystHub_" .. aI)
				end
			end)()
			if type(aD) == "function" then
				aD(aC)
			end
		end
	end
end
