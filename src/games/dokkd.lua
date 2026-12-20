return function()
	return function(CTX)
		local e = game:GetService("Players")
		local j = game:GetService("ReplicatedStorage")
		local l = game:GetService("RunService")
		local o = game:GetService("UserInputService")
		local u = game:GetService("TweenService")
		local A = game:GetService("Lighting")
		local B = game:GetService("TeleportService")
		local C = game:GetService("HttpService")
		local D = game:GetService("VirtualUser")
		local E = game:GetService("VirtualInputManager")
		local F = e.LocalPlayer
		local G = CTX.ZeroUI()
		local H = "Dokkd"
		local I = {
			"Soul Society",
			"Soul Society Outskirts",
			"The Marsh",
			"The Dangai",
			"Las Noches",
			"Arctic Plains",
			"Arctic Plain (OLD)",
			"Arctic Cave",
			"Valley of Screams",
			"Snow Encampment",
			"Inner World",
			"Torii",
		}
		local J = { "Goku", "Gojo", "Toji", "Luffy", "Naruto", "Guts", "Yoruichi", "Aizen", "Zero Two", "Vasto Lorde" }
		local K = {
			AutoM1 = _F,
			AutoCrit = _F,
			AutoGuard = _F,
			AutoEquip = _F,
			EquipSelect = "",
			AutoDash = _F,
			AimbotPlayers = _F,
			AimbotKeyHeld = _F,
			AimbotMode = "Hold",
			AimbotMethod = "Camera",
			AimPart = "Head",
			TeamCheck = _F,
			VisibleOnly = _F,
			ShowFOV = _F,
			AimbotFOV = 150,
			AimbotSens = 0.35,
			AimbotXOffset = 0,
			AimbotYOffset = 0,
			AutoFarmMobs = _F,
			MobSelect = "Any (Closest)",
			MobHPThreshold = 0,
			AutoFarmPlrs = _F,
			PlrSelect = "",
			FarmMode = "Above",
			FarmOffsetX = 0,
			FarmOffsetY = 6,
			FarmOffsetZ = 3,
			TweenSpeed = 120,
			AutoTPSafe = _T,
			SafeModeHeight = 80,
			AutoTPHP = _F,
			HPThreshold = 25,
			TPOnDeath = _F,
			SavedSpot = nil,
			DeathSpot = nil,
			ActiveTween = nil,
			MobBreaker = _F,
			InstaKill = _F,
			IKRange = 45,
			IKThreshold = 0,
			FreezeMobEnabled = _F,
			FreezeRange = 50,
			BringMobEnabled = _F,
			BringRange = 60,
			TravelArea = "Soul Society",
			TravelDest = "Entrance",
			AreaDestinations = {},
			Spectating = _F,
			StatsTarget = "",
			MorphSelect = "Gojo",
			OrigAppearance = nil,
			PlayerESPEnabled = _F,
			PlayerESPColor = _cr(0, 220, 255),
			ShowLocalESP = _F,
			ESPTargetPlayer = "",
			ESPTargetOnly = _F,
			ESPNearestOnly = _F,
			ESPWhitelist = "",
			ESPBoxes = _T,
			ESPChams = _F,
			ESPShowName = _T,
			ESPShowDist = _T,
			ESPShowHP = _T,
			ESPShowWeapon = _T,
			ESPDist = 5000,
			MobESPEnabled = _F,
			MobESPColor = _cr(255, 90, 90),
			MobESPRainbow = _F,
			MobESPShowName = _T,
			MobESPShowDist = _T,
			MobESPShowHP = _T,
			ShowOwnership = _F,
			ESPAntiLag = _F,
			FOVChanger = _F,
			CameraFOV = 90,
			OrigFOV = nil,
			FreeCam = _F,
			FreeCamSpeed = 60,
			FreeCamSens = 0.25,
			FreeCamCFrame = nil,
			FullBright = _F,
			NoFog = _F,
			NoAtmosphere = _F,
			CustomAmbient = _F,
			WorldAmbient = _cr(160, 160, 160),
			OrigLighting = nil,
			CustomCrosshair = _F,
			CustomCursor = _F,
			CursorSize = 8,
			CursorRingSize = 18,
			CursorFilled = _T,
			Speedhack = _F,
			SpeedhackSpeed = 40,
			OrigWalkSpeed = nil,
			FlyEnabled = _F,
			FlySpeed = 70,
			FlyMode = "Camera LookVector",
			InfiniteJump = _F,
			InfiniteJumpHeight = 50,
			OrigJumpPower = nil,
			Noclip = _F,
			OrigCollide = {},
			NoFallDmg = _F,
			NoSlow = _F,
			NoAnims = _F,
			AnimSpeedEnabled = _F,
			AnimSpeed = 1.0,
			StreamerMode = _F,
			OrigGuiNames = {},
			FakeLag = _F,
			FakeLagMs = 200,
			RaknetDesync = _F,
			AntiLag = _F,
			AntiLagFPSCap = 0,
			NearbyNotifier = _F,
			AlertRange = 200,
			AlertedNearby = {},
			AntiAfk = _F,
			AntiKick = _F,
			HookInstalled = _F,
			HopMode = "Random",
			JobIdInput = "",
		}
		local L = {}
		local M = {}
		local N = {}
		local O = {}
		local P = nil
		local Q = nil
		local R = nil
		local T = nil
		local U = 0
		local V = 0
		local W = 0
		local function X(Y, fn, ...)
			local ok, Z = _pc(fn, ...)
			if not ok and not M[Y] then
				M[Y] = _T
				warn("[KatalystHub:" .. H .. "] " .. _ts(Y) .. ": " .. _ts(Z))
			end
			return ok, Z
		end
		local function Y(Z)
			local aa = L[Z]
			if aa then
				if _tf(aa) == "RBXScriptConnection" or (type(aa) == "table" and type(aa.Disconnect) == "function") then
					_pc(function()
						aa:Disconnect()
					end)
				end
				L[Z] = nil
			end
		end
		local function Z(aa, ab, fn)
			Y(aa)
			K[aa] = _T
			_tks(function()
				while K[aa] and not G.Unloaded do
					X("Loop:" .. aa, fn)
					_tkw(ab)
				end
			end)
		end
		local function aa(ab)
			local p = ab or F
			return p and p.Character or nil
		end
		local function ab(ac)
			local ad = aa(ac)
			return ad and ad:FindFirstChild("HumanoidRootPart") or nil
		end
		local function ac(ad)
			local ae = aa(ad)
			return ae and ae:FindFirstChildOfClass("Humanoid") or nil
		end
		local function ad(ae)
			if type(ae) ~= "string" or #ae == 0 then
				return nil
			end
			local af = j:FindFirstChild("Remotes")
			if af then
				local ag = af:FindFirstChild(ae, _T)
				if ag and (ag:IsA("RemoteEvent") or ag:IsA("RemoteFunction")) then
					return ag
				end
			end
			local ag = j:FindFirstChild(ae, _T)
			if ag and (ag:IsA("RemoteEvent") or ag:IsA("RemoteFunction")) then
				return ag
			end
			return nil
		end
		local function ae(af, ...)
			local ag = ad(af)
			if ag and ag:IsA("RemoteEvent") then
				X("Remote:" .. af, ag.FireServer, ag, ...)
				return _T
			elseif ag and ag:IsA("RemoteFunction") then
				local ah = { ... }
				local ok, ai = X("RemoteFn:" .. af, function()
					return ag:InvokeServer(table.unpack(ah))
				end)
				return ok, ai
			end
			return _F
		end
		local function af(...)
			local ag = { ... }
			local ah = j:FindFirstChild("Remotes")
			if ah then
				for _, ai in _ip(ah:GetChildren()) do
					if
						ai:IsA("RemoteEvent") and (
							ai.Name == "Communication"
							or ai.Name == "Combat"
							or ai.Name == "Main"
						)
					then
						X("PrimaryRemote:" .. ai.Name, ai.FireServer, ai, table.unpack(ag))
						return _T
					end
				end
			end
			return ae("Communication", table.unpack(ag))
		end
		local function ag()
			if K.ActiveTween then
				_pc(function()
					K.ActiveTween:Cancel()
				end)
				K.ActiveTween = nil
			end
		end
		local function ah(ai)
			local aj = ab(F)
			if not aj or not ai then
				return
			end
			ag()
			local ak = (ai.Position - aj.Position).Magnitude
			if ak <= 12 then
				aj.CFrame = ai
				return
			end
			if K.AutoTPSafe and ak > 45 then
				aj.CFrame = _cf(aj.Position.X, _mx(aj.Position.Y, K.SafeModeHeight), aj.Position.Z)
				local al = _cf(ai.Position.X, _mx(ai.Position.Y, K.SafeModeHeight), ai.Position.Z)
				local am = _mc((al.Position - aj.Position).Magnitude / _mx(K.TweenSpeed, 20), 0.05, 8)
				local tw = u:Create(aj, _tw(am, Enum.EasingStyle.Linear), { CFrame = al })
				K.ActiveTween = tw
				tw:Play()
				tw.Completed:Wait()
				K.ActiveTween = nil
				if not G.Unloaded then
					aj.CFrame = ai
				end
				return
			end
			local al = _mc(ak / _mx(K.TweenSpeed, 20), 0.05, 8)
			local tw = u:Create(aj, _tw(al, Enum.EasingStyle.Linear), { CFrame = ai })
			K.ActiveTween = tw
			tw:Play()
			tw.Completed:Wait()
			K.ActiveTween = nil
		end
		local function ai(aj)
			if K.FarmMode == "Below" then
				return aj.CFrame * _cf(K.FarmOffsetX, -_ma(K.FarmOffsetY), K.FarmOffsetZ) * _ca(_mr(90), 0, 0)
			elseif K.FarmMode == "Behind" then
				return aj.CFrame * _cf(K.FarmOffsetX, 0, _ma(K.FarmOffsetZ))
			elseif K.FarmMode == "In Front" then
				return aj.CFrame * _cf(K.FarmOffsetX, 0, -_ma(K.FarmOffsetZ)) * _ca(0, math.pi, 0)
			end
			return aj.CFrame * _cf(K.FarmOffsetX, _ma(K.FarmOffsetY), K.FarmOffsetZ) * _ca(_mr(-90), 0, 0)
		end
		local function aj()
			local ak = {}
			local al = {}
			for _, am in _ip({ "Humanoids", "Mobs", "Entities", "Enemies", "NPCs", "Live" }) do
				local an = workspace:FindFirstChild(am)
				if an then
					for _, m in _ip(an:GetChildren()) do
						if m:IsA("Model") and not e:GetPlayerFromCharacter(m) and not al[m] then
							local ao = m:FindFirstChildOfClass("Humanoid")
							local r = m:FindFirstChild("HumanoidRootPart")
							if ao and r and ao.Health > 0 then
								al[m] = _T
								_tin(ak, m)
							end
						end
					end
				end
			end
			return ak
		end
		local function ak()
			local al = { "Any (Closest)" }
			local am = { ["Any (Closest)"] = _T }
			for _, m in _ip(aj()) do
				if not am[m.Name] then
					am[m.Name] = _T
					_tin(al, m.Name)
				end
			end
			return al
		end
		local function al()
			local am = {}
			for _, p in _ip(e:GetPlayers()) do
				if p ~= F then
					_tin(am, p.Name)
				end
			end
			table.sort(am)
			return am
		end
		local function am()
			local an = {}
			local ao = {}
			if F then
				for _, ap in _ip({ aa(F), F:FindFirstChild("Backpack") }) do
					if ap then
						for _, aq in _ip(ap:GetChildren()) do
							if aq:IsA("Tool") and not ao[aq.Name] then
								ao[aq.Name] = _T
								_tin(an, aq.Name)
							end
						end
					end
				end
			end
			if #an == 0 then
				_tin(an, "Zanpakuto")
			end
			return an
		end
		local function an()
			local ao = {}
			local ap = {}
			local aq = j:FindFirstChild("Remotes")
			local ar = aq and aq:FindFirstChild("Areas")
			if ar then
				for k in _pr(ar:GetAttributes()) do
					if not ap[k] then
						ap[k] = _T
						_tin(ao, k)
					end
				end
				for _, c in _ip(ar:GetChildren()) do
					if not ap[c.Name] then
						ap[c.Name] = _T
						_tin(ao, c.Name)
					end
				end
			end
			for _, as in _ip(I) do
				if not ap[as] then
					ap[as] = _T
					_tin(ao, as)
				end
			end
			return ao
		end
		local function ao()
			if P then
				_pc(function()
					P:Destroy()
				end)
				P = nil
			end
			if Q then
				_pc(function()
					Q:Destroy()
				end)
				Q = nil
			end
			local ap = ac(F)
			if ap then
				ap.PlatformStand = _F
			end
		end
		local function ap()
			local aq = workspace.CurrentCamera
			if aq then
				aq.CameraType = Enum.CameraType.Custom
				local ar = ac(F)
				if ar then
					aq.CameraSubject = ar
				end
			end
			K.FreeCamCFrame = nil
		end
		local function aq()
			for ar, as in _pr(K.OrigCollide) do
				if ar and ar.Parent then
					_pc(function()
						ar.CanCollide = as
					end)
				end
			end
			K.OrigCollide = {}
		end
		local function ar()
			if K.FullBright or K.NoFog or K.NoAtmosphere or K.CustomAmbient then
				if not K.OrigLighting then
					K.OrigLighting = {
						Brightness = A.Brightness,
						ClockTime = A.ClockTime,
						GlobalShadows = A.GlobalShadows,
						FogEnd = A.FogEnd,
						FogStart = A.FogStart,
						Ambient = A.Ambient,
						OutdoorAmbient = A.OutdoorAmbient,
					}
				end
				if K.FullBright then
					A.Brightness = 2
					A.ClockTime = 14
					A.GlobalShadows = _F
				end
				if K.NoFog then
					A.FogStart = 1e6
					A.FogEnd = 1e6
				end
				if K.CustomAmbient then
					A.Ambient = K.WorldAmbient
					A.OutdoorAmbient = K.WorldAmbient
				end
				if K.NoAtmosphere then
					for _, as in _ip(A:GetChildren()) do
						if
							as:IsA("Atmosphere")
							or as:IsA("BlurEffect")
							or as:IsA("SunRaysEffect")
							or as:IsA("DepthOfFieldEffect")
							or as:IsA("BloomEffect")
						then
							if as:GetAttribute("_OrigEnabled") == nil and as:IsA("PostEffect") then
								as:SetAttribute("_OrigEnabled", as.Enabled)
							end
							if as:IsA("PostEffect") then
								as.Enabled = _F
							end
						end
					end
				end
			elseif K.OrigLighting then
				A.Brightness = K.OrigLighting.Brightness
				A.ClockTime = K.OrigLighting.ClockTime
				A.GlobalShadows = K.OrigLighting.GlobalShadows
				A.FogEnd = K.OrigLighting.FogEnd
				A.FogStart = K.OrigLighting.FogStart
				A.Ambient = K.OrigLighting.Ambient
				A.OutdoorAmbient = K.OrigLighting.OutdoorAmbient
				K.OrigLighting = nil
				for _, as in _ip(A:GetChildren()) do
					if as:IsA("PostEffect") and as:GetAttribute("_OrigEnabled") ~= nil then
						as.Enabled = as:GetAttribute("_OrigEnabled")
						as:SetAttribute("_OrigEnabled", nil)
					end
				end
			end
		end
		local function as()
			if R then
				_pc(function()
					R:Destroy()
				end)
				R = nil
			end
			if not K.CustomCrosshair and not K.CustomCursor then
				return
			end
			local pg = F and F:FindFirstChild("PlayerGui")
			if not pg then
				return
			end
			R = _iw("ScreenGui")
			R.Name = "KatalystDokkodoCrosshair"
			R.IgnoreGuiInset = _T
			R.ResetOnSpawn = _F
			R.Parent = pg
			if K.CustomCursor then
				local at = _iw("Frame")
				at.AnchorPoint = _v2(0.5, 0.5)
				at.Position = _us(0.5, 0.5)
				at.Size = _uo(K.CursorSize, K.CursorSize)
				at.BackgroundColor3 = _cr(255, 255, 255)
				at.BackgroundTransparency = K.CursorFilled and 0 or 1
				at.BorderSizePixel = 0
				at.Parent = R
				local au = _iw("UICorner")
				au.CornerRadius = UDim.new(1, 0)
				au.Parent = at
				local av = _iw("Frame")
				av.AnchorPoint = _v2(0.5, 0.5)
				av.Position = _us(0.5, 0.5)
				av.Size = _uo(K.CursorRingSize, K.CursorRingSize)
				av.BackgroundTransparency = 1
				av.Parent = R
				local rc = _iw("UICorner")
				rc.CornerRadius = UDim.new(1, 0)
				rc.Parent = av
				local rs = _iw("UIStroke")
				rs.Thickness = 1.2
				rs.Color = _cr(0, 220, 255)
				rs.Parent = av
			end
			if K.CustomCrosshair then
				local h = _iw("Frame")
				h.AnchorPoint = _v2(0.5, 0.5)
				h.Position = _us(0.5, 0.5)
				h.Size = _uo(18, 2)
				h.BackgroundColor3 = _cr(0, 220, 255)
				h.BorderSizePixel = 0
				h.Parent = R
				local v = _iw("Frame")
				v.AnchorPoint = _v2(0.5, 0.5)
				v.Position = _us(0.5, 0.5)
				v.Size = _uo(2, 18)
				v.BackgroundColor3 = _cr(0, 220, 255)
				v.BorderSizePixel = 0
				v.Parent = R
			end
		end
		local function at()
			if not K.ShowFOV or not K.AimbotPlayers then
				if T then
					_pc(function()
						T.Visible = _F
					end)
				end
				return
			end
			if not T and type(Drawing) == "table" and type(Drawing.new) == "function" then
				local ok, c = _pc(Drawing.new, "Circle")
				if ok and c then
					c.Thickness = 1.5
					c.NumSides = 48
					c.Filled = _F
					c.Color = _cr(0, 220, 255)
					T = c
				end
			end
			if T then
				local au = workspace.CurrentCamera
				if au then
					T.Position = _v2(au.ViewportSize.X * 0.5, au.ViewportSize.Y * 0.5)
					T.Radius = K.AimbotFOV
					T.Visible = _T
				end
			end
		end
		local function au(av)
			local pg = F and F:FindFirstChild("PlayerGui")
			if not pg then
				return
			end
			if av then
				for _, aw in _ip(pg:GetDescendants()) do
					if (aw:IsA("TextLabel") or aw:IsA("TextButton")) and F then
						if aw.Text:find(F.Name, 1, _T) or aw.Text:find(F.DisplayName, 1, _T) then
							if K.OrigGuiNames[aw] == nil then
								K.OrigGuiNames[aw] = aw.Text
							end
							aw.Text = aw.Text:gsub(F.Name, "ZeroPlayer"):gsub(F.DisplayName, "ZeroPlayer")
						end
					end
				end
			else
				for aw, ax in _pr(K.OrigGuiNames) do
					if aw and aw.Parent then
						_pc(function()
							aw.Text = ax
						end)
					end
				end
				K.OrigGuiNames = {}
			end
		end
		local function av(aw)
			local ax = aa(F)
			if not ax then
				return
			end
			if not K.OrigAppearance then
				local ay = ax:FindFirstChildOfClass("Shirt")
				local az = ax:FindFirstChildOfClass("Pants")
				K.OrigAppearance =
					{ ShirtTemplate = ay and ay.ShirtTemplate or "", PantsTemplate = az and az.PantsTemplate or "" }
			end
			local ay = ax:FindFirstChildOfClass("Shirt") or _iw("Shirt", ax)
			local az = ax:FindFirstChildOfClass("Pants") or _iw("Pants", ax)
			local aA = aw:lower()
			if aA:find("gojo", 1, _T) or aA:find("toji", 1, _T) or aA:find("aizen", 1, _T) then
				ay.ShirtTemplate = "rbxassetid://14321102147"
				az.PantsTemplate = "rbxassetid://14219489601"
			else
				ay.ShirtTemplate = "rbxassetid://14218523102"
				az.PantsTemplate = "rbxassetid://14219489601"
			end
			G:Notify({ Title = "Morph", Description = "Applied local morph: " .. aw, Time = 2 })
		end
		local function aw()
			local ax = aa(F)
			if ax and K.OrigAppearance then
				local ay = ax:FindFirstChildOfClass("Shirt")
				local az = ax:FindFirstChildOfClass("Pants")
				if ay then
					ay.ShirtTemplate = K.OrigAppearance.ShirtTemplate
				end
				if az then
					az.PantsTemplate = K.OrigAppearance.PantsTemplate
				end
				K.OrigAppearance = nil
				G:Notify({ Title = "Morph", Description = "Morph reset", Time = 2 })
			end
		end
		local function ax(ay, az)
			local aA = ay[az]
			if aA then
				if aA.Billboard then
					_pc(function()
						aA.Billboard:Destroy()
					end)
				end
				if aA.Highlight then
					_pc(function()
						aA.Highlight:Destroy()
					end)
				end
				ay[az] = nil
			end
		end
		local function ay()
			for k in _pr(N) do
				ax(N, k)
			end
			for k in _pr(O) do
				ax(O, k)
			end
		end
		local function az(dt)
			local aA = dt > 0 and (1 / dt) or 60
			if K.ESPAntiLag and aA < 30 then
				ay()
				return
			end
			local aB = ab(F)
			if not K.PlayerESPEnabled then
				for k in _pr(N) do
					ax(N, k)
				end
			else
				local aC, aD = nil, math.huge
				if K.ESPNearestOnly and aB then
					for _, p in _ip(e:GetPlayers()) do
						if p ~= F then
							local r = ab(p)
							if r then
								local d = (r.Position - aB.Position).Magnitude
								if d < aD then
									aD = d
									aC = p
								end
							end
						end
					end
				end
				for _, p in _ip(e:GetPlayers()) do
					local aE = _T
					if p == F and not K.ShowLocalESP then
						aE = _F
					elseif K.ESPTargetOnly and #K.ESPTargetPlayer > 0 and p.Name ~= K.ESPTargetPlayer then
						aE = _F
					elseif K.ESPNearestOnly and p ~= aC then
						aE = _F
					elseif #K.ESPWhitelist > 0 and K.ESPWhitelist:lower():find(p.Name:lower(), 1, _T) then
						aE = _F
					end
					local aF = aa(p)
					local aG = ab(p)
					local aH = ac(p)
					local aI = (aB and aG) and (aG.Position - aB.Position).Magnitude or 0
					if not aE or not aF or not aG or aI > K.ESPDist then
						ax(N, p)
					else
						local aJ = N[p]
						if not aJ then
							local bb = _iw("BillboardGui")
							bb.Name = "KatalystDokkESP"
							bb.AlwaysOnTop = _T
							bb.Size = _uo(170, 54)
							bb.StudsOffsetWorldSpace = _vn(0, 3, 0)
							local aK = _iw("TextLabel")
							aK.Size = _us(1, 1)
							aK.BackgroundTransparency = 1
							aK.TextStrokeTransparency = 0.35
							aK.Font = Enum.Font.Code
							aK.TextSize = 13
							aK.Parent = bb
							local hl = _iw("Highlight")
							hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
							aJ = { Billboard = bb, Label = aK, Highlight = hl }
							N[p] = aJ
						end
						aJ.Billboard.Adornee = aG
						aJ.Billboard.Parent = aG
						aJ.Label.TextColor3 = K.PlayerESPColor
						local aK = {}
						if K.ESPShowName then
							_tin(aK, p.DisplayName)
						end
						if K.ESPShowHP and aH then
							_tin(aK, _sf("%d/%d HP", _mf(aH.Health), _mf(aH.MaxHealth)))
						end
						if K.ESPShowDist then
							_tin(aK, _sf("[%.0fm]", aI))
						end
						if K.ESPShowWeapon then
							local aL = aF:FindFirstChildOfClass("Tool")
							if aL then
								_tin(aK, aL.Name)
							end
						end
						aJ.Label.Text = _tcc(aK, "\n")
						aJ.Highlight.Enabled = K.ESPChams or K.ESPBoxes
						aJ.Highlight.OutlineColor = K.PlayerESPColor
						aJ.Highlight.FillColor = K.PlayerESPColor
						aJ.Highlight.FillTransparency = K.ESPChams and 0.55 or 0.92
						aJ.Highlight.Adornee = aF
						aJ.Highlight.Parent = aF
					end
				end
			end
			if not K.MobESPEnabled then
				for k in _pr(O) do
					ax(O, k)
				end
			else
				local aC = {}
				local aD = K.MobESPRainbow and _C3.fromHSV((os.clock() * 0.25) % 1, 0.85, 1) or K.MobESPColor
				for _, m in _ip(aj()) do
					local r = m:FindFirstChild("HumanoidRootPart")
					local aE = m:FindFirstChildOfClass("Humanoid")
					local aF = (aB and r) and (r.Position - aB.Position).Magnitude or 0
					if r and aE and aF <= K.ESPDist then
						aC[m] = _T
						local aG = O[m]
						if not aG then
							local bb = _iw("BillboardGui")
							bb.Name = "KatalystDokkMobESP"
							bb.AlwaysOnTop = _T
							bb.Size = _uo(160, 44)
							bb.StudsOffsetWorldSpace = _vn(0, 3, 0)
							local aH = _iw("TextLabel")
							aH.Size = _us(1, 1)
							aH.BackgroundTransparency = 1
							aH.TextStrokeTransparency = 0.35
							aH.Font = Enum.Font.Code
							aH.TextSize = 13
							aH.Parent = bb
							local hl = _iw("Highlight")
							hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
							aG = { Billboard = bb, Label = aH, Highlight = hl }
							O[m] = aG
						end
						local aH = aD
						if K.ShowOwnership and type(isnetworkowner) == "function" then
							local ok, aI = _pc(isnetworkowner, r)
							if ok then
								aH = aI and _cr(80, 255, 120) or _cr(255, 80, 80)
							end
						end
						aG.Billboard.Adornee = r
						aG.Billboard.Parent = r
						aG.Label.TextColor3 = aH
						local aI = {}
						if K.MobESPShowName then
							_tin(aI, m.Name)
						end
						if K.MobESPShowHP then
							_tin(aI, _sf("%d/%d", _mf(aE.Health), _mf(aE.MaxHealth)))
						end
						if K.MobESPShowDist then
							_tin(aI, _sf("[%.0fm]", aF))
						end
						aG.Label.Text = _tcc(aI, " ")
						aG.Highlight.FillColor = aH
						aG.Highlight.OutlineColor = aH
						aG.Highlight.FillTransparency = 0.7
						aG.Highlight.Adornee = m
						aG.Highlight.Parent = m
					end
				end
				for m in _pr(O) do
					if not aC[m] or not m.Parent then
						ax(O, m)
					end
				end
			end
		end
		local function aA()
			if K.HookInstalled then
				return
			end
			if type(hookmetamethod) ~= "function" or type(getnamecallmethod) ~= "function" then
				return
			end
			K.HookInstalled = _T
			X("InstallHooks", function()
				local aB
				aB = hookmetamethod(game, "__namecall", function(self, ...)
					if K.AntiKick and getnamecallmethod() == "Kick" and self == F then
						return nil
					end
					return aB(self, ...)
				end)
			end)
		end
		local function aB(aC)
			if not aC then
				return { "Select a player first" }
			end
			local aD = {
				"Rank",
				"Division",
				"Race",
				"HollowType",
				"ZanpakutoState",
				"ElementLevel",
				"ElementMastery",
				"Reiatsu",
				"Prestige",
				"Kills",
				"Deaths",
				"KillStreak",
				"Wins",
				"RaidWins",
				"RaidLosses",
				"RaidStreak",
				"RaidKills",
				"RaidExperience",
				"RaidLevel",
				"RaidRank",
			}
			local aE = {}
			for _, k in _ip(aD) do
				local v = aC:GetAttribute(k)
				if v == nil and aC.Character then
					v = aC.Character:GetAttribute(k)
				end
				if v == nil then
					for _, f in _ip({ "leaderstats", "Data", "Stats" }) do
						local aF = aC:FindFirstChild(f)
						local aG = aF and aF:FindFirstChild(k, _T)
						if aG and aG:IsA("ValueBase") then
							v = aG.Value
							break
						end
					end
				end
				if v ~= nil then
					_tin(aE, k .. ": " .. _ts(v))
				end
			end
			if #aE == 0 then
				_tin(aE, "No attributes found for " .. aC.Name)
			end
			return aE
		end
		local aC = {}
		local aD = G:CreateWindow({
			Title = "KATALYST",
			SubTitle = "DOKKODO",
			ConfigFolder = "KatalystHub_Dokkd",
			Width = 740,
			Height = 500,
			Keybind = Enum.KeyCode.RightControl,
		})
		aD:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"Complete Luau reconstruction for Dokkodo",
				"Combat: Auto M1, Auto Critical, Auto Guard, Auto Equip, Auto Dash & Aimbot",
				"Farm: Mob & Player Autofarm, Mob Breaker, Insta Kill, Freeze & Bring Mobs",
				"Travel: Area Travel, Entrance TP, Saved Spot, Player Stats & Local Morphs",
				"Visuals & Misc: Player/Mob ESP, FreeCam, Lighting, Speed, Fly, Anti-Lag & Server Tools",
			},
		})
		local aE = aD:AddCategory("Main")
		local aF = aE:AddTab("Combat", "swords")
		aC.CombatTab = aF
		local aG = aE:AddTab("Farm", "skull")
		aC.FarmTab = aG
		local aH = aE:AddTab("Travel", "compass")
		aC.TravelTab = aH
		local aI = aE:AddTab("Players", "users")
		aC.PlayersTab = aI
		local aJ = aD:AddCategory("Visuals")
		local aK = aJ:AddTab("ESP & Camera", "eye")
		aC.VisualsTab = aK
		local aL = aK:AddSubTab("ESP Config", "sliders")
		aC.ESPCfgSub = aL
		local aM = aD:AddCategory("Misc")
		local aN = aM:AddTab("Movement", "footprints")
		aC.MoveTab = aN
		local aO = aM:AddTab("Server", "server")
		aC.ServerTab = aO
		do
			local aP = aF:AddGroupbox("Combat Automation", "swords")
			aP:AddToggle("AutoM1", {
				Text = "Auto M1",
				Description = "Attacks on its own, non-stop",
				Default = _F,
				Callback = function(aQ)
					K.AutoM1 = aQ
				end,
			})
			aP:AddToggle("AutoCrit", {
				Text = "Auto Critical",
				Description = "Throws heavy attacks on its own",
				Default = _F,
				Callback = function(aQ)
					if aQ then
						Z("AutoCrit", 0.45, function()
							af("MouseButton2", _T)
							af("Critical")
						end)
					else
						K.AutoCrit = _F
						Y("AutoCrit")
					end
				end,
			})
			aP:AddToggle("AutoGuard", {
				Text = "Auto Guard",
				Description = "Keeps your guard up",
				Default = _F,
				Callback = function(aQ)
					if aQ then
						Z("AutoGuard", 0.3, function()
							af("Guard", "Start", _T)
						end)
					else
						K.AutoGuard = _F
						Y("AutoGuard")
						af("Guard", "Stop")
					end
				end,
			})
			aP:AddToggle("AutoDash", {
				Text = "Auto Dash",
				Description = "Dashes non-stop so mobs lose track of you",
				Default = _F,
				Callback = function(aQ)
					K.AutoDash = aQ
				end,
			})
			aP:AddDropdown("EquipSelect", {
				Text = "Weapon",
				Description = "The weapon Auto Equip keeps out",
				Values = am(),
				Default = am()[1],
				Callback = function(aQ)
					K.EquipSelect = _ts(aQ or "")
				end,
			})
			aP:AddToggle("AutoEquip", {
				Text = "Auto Equip",
				Default = _F,
				Callback = function(aQ)
					if aQ then
						Z("AutoEquip", 0.4, function()
							local aR = aa(F)
							local aS = ac(F)
							local bp = F and F:FindFirstChild("Backpack")
							if not aR or not aS or not bp then
								return
							end
							if not aR:FindFirstChildOfClass("Tool") then
								local aT = #K.EquipSelect > 0 and bp:FindFirstChild(K.EquipSelect)
									or bp:FindFirstChildOfClass("Tool")
								if aT then
									aS:EquipTool(aT)
									af("Equip", aT.Name)
								end
							end
						end)
					else
						K.AutoEquip = _F
						Y("AutoEquip")
					end
				end,
			})
		end
		do
			local aP = aF:AddGroupbox("Aimbot", "crosshair")
			local aQ = aP:AddToggle("AimbotPlayers", {
				Text = "Aimbot",
				Description = "Locks onto players. Hold mode uses its key, right mouse until you bind one",
				Default = _F,
				Callback = function(aR)
					K.AimbotPlayers = aR
					if not aR and T then
						_pc(function()
							T.Visible = _F
						end)
					end
				end,
			})
			G:BindKeybind(aQ, {
				Default = Enum.UserInputType.MouseButton2,
				Mode = "Hold",
				Callback = function(aR)
					K.AimbotKeyHeld = aR
				end,
			})
			aP:AddDropdown("AimbotMode", {
				Text = "Aimbot Mode",
				Values = { "Hold", "Always" },
				Default = "Hold",
				Callback = function(aR)
					K.AimbotMode = aR or "Hold"
				end,
			})
			aP:AddDropdown("AimbotMethod", {
				Text = "Aimbot Method",
				Description = "Turns your camera or moves your mouse",
				Values = { "Camera", "Mouse" },
				Default = "Camera",
				Callback = function(aR)
					K.AimbotMethod = aR or "Camera"
				end,
			})
			aP:AddDropdown("AimPart", {
				Text = "Aim Part",
				Description = "The body part it aims at",
				Values = { "Head", "HumanoidRootPart", "Torso" },
				Default = "Head",
				Callback = function(aR)
					K.AimPart = aR or "Head"
				end,
			})
			aP:AddToggle("TeamCheck", {
				Text = "Team Check",
				Default = _F,
				Callback = function(aR)
					K.TeamCheck = aR
				end,
			})
			aP:AddToggle("VisibleOnly", {
				Text = "Visible Only",
				Description = "Skips players behind walls",
				Default = _F,
				Callback = function(aR)
					K.VisibleOnly = aR
				end,
			})
			aP:AddToggle("ShowFOV", {
				Text = "Show FOV",
				Description = "Draws the circle targets have to be inside",
				Default = _F,
				Callback = function(aR)
					K.ShowFOV = aR
					if not aR and T then
						_pc(function()
							T.Visible = _F
						end)
					end
				end,
			})
			aP:AddSlider("AimbotFOV", {
				Text = "FOV",
				Description = "How close to your crosshair a target has to be",
				Default = 150,
				Min = 20,
				Max = 500,
				Decimals = 0,
				Callback = function(aR)
					K.AimbotFOV = _tn(aR) or 150
				end,
			})
			aP:AddSlider("AimbotSens", {
				Text = "Lock Strength",
				Description = "How hard it pulls onto the target",
				Default = 0.35,
				Min = 0.05,
				Max = 1.0,
				Decimals = 2,
				Callback = function(aR)
					K.AimbotSens = _tn(aR) or 0.35
				end,
			})
			aP:AddSlider("AimbotXOffset", {
				Text = "X Offset",
				Description = "Aims left or right of the target",
				Default = 0,
				Min = -20,
				Max = 20,
				Decimals = 1,
				Callback = function(aR)
					K.AimbotXOffset = _tn(aR) or 0
				end,
			})
			aP:AddSlider("AimbotYOffset", {
				Text = "Y Offset",
				Description = "Aims above or below the target",
				Default = 0,
				Min = -20,
				Max = 20,
				Decimals = 1,
				Callback = function(aR)
					K.AimbotYOffset = _tn(aR) or 0
				end,
			})
		end
		do
			local aP = aG:AddGroupbox("Autofarm", "skull")
			aP:AddDropdown("MobSelect", {
				Text = "Target Mob",
				Description = "Which mob to farm, or whichever is closest",
				Values = ak(),
				Default = "Any (Closest)",
				Callback = function(aQ)
					K.MobSelect = aQ or "Any (Closest)"
				end,
			})
			aP:AddButton({
				Text = "Refresh Mobs",
				Callback = function()
					if G.Options.MobSelect and G.Options.MobSelect.SetValues then
						G.Options.MobSelect:SetValues(ak())
					end
				end,
			})
			aP:AddSlider("MobHPThreshold", {
				Text = "HP Threshold",
				Description = "Only mobs at or under this health, 0 for any",
				Default = 0,
				Min = 0,
				Max = 5000,
				Decimals = 0,
				Callback = function(aQ)
					K.MobHPThreshold = _tn(aQ) or 0
				end,
			})
			aP:AddToggle("AutoFarmMobs", {
				Text = "Autofarm Mobs",
				Default = _F,
				Callback = function(aQ)
					if aQ then
						Z("AutoFarmMobs", 0.25, function()
							local aR = ab(F)
							if not aR then
								return
							end
							local aS, aT = nil, math.huge
							for _, m in _ip(aj()) do
								local aU = m:FindFirstChildOfClass("Humanoid")
								local r = m:FindFirstChild("HumanoidRootPart")
								if aU and r and aU.Health > 0 then
									local aV = K.MobSelect == "Any (Closest)" or m.Name == K.MobSelect
									local aW = K.MobHPThreshold <= 0 or aU.Health <= K.MobHPThreshold
									if aV and aW then
										local d = (r.Position - aR.Position).Magnitude
										if d < aT then
											aT = d
											aS = m
										end
									end
								end
							end
							if aS then
								local r = aS:FindFirstChild("HumanoidRootPart")
								if r then
									ah(ai(r))
								end
							end
						end)
					else
						K.AutoFarmMobs = _F
						Y("AutoFarmMobs")
						ag()
					end
				end,
			})
			aP:AddDropdown("PlrSelect", {
				Text = "Target Players",
				Description = "Who to farm, or whoever is closest",
				Values = al(),
				Default = nil,
				Callback = function(aQ)
					K.PlrSelect = _ts(aQ or "")
				end,
			})
			aP:AddToggle("AutoFarmPlrs", {
				Text = "Farm Players",
				Description = "Sticks to the target player and attacks",
				Default = _F,
				Callback = function(aQ)
					if aQ then
						Z("AutoFarmPlrs", 0.2, function()
							local aR = ab(F)
							if not aR then
								return
							end
							local aS = #K.PlrSelect > 0 and e:FindFirstChild(K.PlrSelect) or nil
							if not aS then
								local aT = math.huge
								for _, p in _ip(e:GetPlayers()) do
									if p ~= F then
										local r = ab(p)
										local h = ac(p)
										if r and h and h.Health > 0 then
											local d = (r.Position - aR.Position).Magnitude
											if d < aT then
												aT = d
												aS = p
											end
										end
									end
								end
							end
							if aS then
								local tr = ab(aS)
								local th = ac(aS)
								if tr and th and th.Health > 0 then
									ah(ai(tr))
								end
							end
						end)
					else
						K.AutoFarmPlrs = _F
						Y("AutoFarmPlrs")
						ag()
					end
				end,
			})
		end
		do
			local aP = aG:AddGroupbox("Positioning & Safety", "sliders")
			aP:AddDropdown("FarmMode", {
				Text = "Attach Mode",
				Description = "Where you stand next to the target",
				Values = { "Above", "Below", "Behind", "In Front" },
				Default = "Above",
				Callback = function(aQ)
					K.FarmMode = aQ or "Above"
				end,
			})
			aP:AddSlider("FarmOffsetX", {
				Text = "X Offset",
				Default = 0,
				Min = -20,
				Max = 20,
				Decimals = 1,
				Callback = function(v)
					K.FarmOffsetX = _tn(v) or 0
				end,
			})
			aP:AddSlider("FarmOffsetY", {
				Text = "Y Offset",
				Description = "Shifts you up or down from that spot",
				Default = 6,
				Min = -20,
				Max = 20,
				Decimals = 1,
				Callback = function(v)
					K.FarmOffsetY = _tn(v) or 6
				end,
			})
			aP:AddSlider("FarmOffsetZ", {
				Text = "Z Offset",
				Description = "How far you stay from the target",
				Default = 3,
				Min = -20,
				Max = 20,
				Decimals = 1,
				Callback = function(v)
					K.FarmOffsetZ = _tn(v) or 3
				end,
			})
			aP:AddSlider("tweenSpeed", {
				Text = "Tween Speed",
				Default = 120,
				Min = 20,
				Max = 300,
				Decimals = 0,
				Callback = function(v)
					K.TweenSpeed = _tn(v) or 120
				end,
			})
			aP:AddToggle("AutoTPSafe", {
				Text = "Safe Mode",
				Default = _T,
				Callback = function(aQ)
					K.AutoTPSafe = aQ
				end,
			})
			aP:AddSlider("SafeModeHeight", {
				Text = "Safe Height",
				Default = 80,
				Min = 20,
				Max = 300,
				Decimals = 0,
				Callback = function(v)
					K.SafeModeHeight = _tn(v) or 80
				end,
			})
			aP:AddToggle("AutoTPHP", {
				Text = "Auto TP Low HP",
				Description = "Goes to the saved spot when your health is low",
				Default = _F,
				Callback = function(aQ)
					K.AutoTPHP = aQ
				end,
			})
			aP:AddSlider("HPThreshold", {
				Text = "Low HP (%)",
				Default = 25,
				Min = 5,
				Max = 90,
				Decimals = 0,
				Callback = function(v)
					K.HPThreshold = _tn(v) or 25
				end,
			})
			aP:AddToggle("TPOnDeath", {
				Text = "TP on Death",
				Default = _F,
				Callback = function(aQ)
					K.TPOnDeath = aQ
				end,
			})
		end
		do
			local aP = aG:AddGroupbox("Mob Control", "zap")
			aP:AddToggle("MobBreaker", {
				Text = "Mob Breaker",
				Description = "Kills mobs near you outright",
				Default = _F,
				Callback = function(aQ)
					K.MobBreaker = aQ
				end,
			})
			aP:AddToggle("InstaKill", {
				Text = "Insta Kill",
				Default = _F,
				Callback = function(aQ)
					K.InstaKill = aQ
				end,
			})
			aP:AddSlider("IKRange", {
				Text = "IK Range",
				Description = "How close a mob has to be",
				Default = 45,
				Min = 10,
				Max = 150,
				Decimals = 0,
				Callback = function(v)
					K.IKRange = _tn(v) or 45
				end,
			})
			aP:AddSlider("IKThreshold", {
				Text = "IK Threshold",
				Default = 0,
				Min = 0,
				Max = 5000,
				Decimals = 0,
				Callback = function(v)
					K.IKThreshold = _tn(v) or 0
				end,
			})
			aP:AddToggle("FreezeMobEnabled", {
				Text = "Freeze Mobs",
				Default = _F,
				Callback = function(aQ)
					K.FreezeMobEnabled = aQ
				end,
			})
			aP:AddSlider("FreezeRange", {
				Text = "Freeze Range",
				Description = "How close a mob has to be to freeze",
				Default = 50,
				Min = 10,
				Max = 150,
				Decimals = 0,
				Callback = function(v)
					K.FreezeRange = _tn(v) or 50
				end,
			})
			aP:AddToggle("BringMobEnabled", {
				Text = "Bring Mobs",
				Description = "Pulls nearby mobs in front of you",
				Default = _F,
				Callback = function(aQ)
					K.BringMobEnabled = aQ
				end,
			})
			aP:AddSlider("BringRange", {
				Text = "Bring Range",
				Default = 60,
				Min = 10,
				Max = 150,
				Decimals = 0,
				Callback = function(v)
					K.BringRange = _tn(v) or 60
				end,
			})
		end
		do
			local aP = aH:AddGroupbox("Area Travel", "compass")
			aP:AddDropdown("TravelArea", {
				Text = "Areas",
				Description = "The area to travel in",
				Values = an(),
				Default = "Soul Society",
				Callback = function(aQ)
					K.TravelArea = aQ or "Soul Society"
				end,
			})
			aP:AddDropdown("TravelDest", {
				Text = "Destination",
				Values = { "Entrance", "Spawn", "Center" },
				Default = "Entrance",
				Callback = function(aQ)
					K.TravelDest = aQ or "Entrance"
				end,
			})
			aP:AddButton({
				Text = "Refresh Areas",
				Callback = function()
					local aQ = an()
					if G.Options.TravelArea and G.Options.TravelArea.SetValues then
						G.Options.TravelArea:SetValues(aQ)
					end
					G:Notify({ Title = "Travel", Description = "Areas refreshed", Time = 2 })
				end,
			})
			aP:AddButton({
				Text = "Travel",
				Description = "Sends you to the destination",
				Callback = function()
					ae("Travel", { Area = K.TravelArea, Destination = K.TravelDest })
					G:Notify({ Title = "Travel", Description = "Traveling to " .. K.TravelArea, Time = 3 })
				end,
			})
			aP:AddButton({
				Text = "TP to Area Entrance",
				Description = "Teleports you to that area's entrance",
				Callback = function()
					ae("Travel", { Area = K.TravelArea, Destination = "Entrance" })
				end,
			})
			aP:AddButton({
				Text = "Cancel Tween",
				Description = "Stops the trip you're on",
				Callback = function()
					ag()
					G:Notify({ Title = "Travel", Description = "Tween cancelled", Time = 2 })
				end,
			})
			local aQ = aH:AddGroupbox("Saved Position", "map-pin")
			aQ:AddButton({
				Text = "Save Position",
				Description = "Remembers where you're standing",
				Callback = function()
					local aR = ab(F)
					if aR then
						K.SavedSpot = aR.CFrame
						G:Notify({ Title = "Saved", Description = "Position saved", Time = 2 })
					end
				end,
			})
			aQ:AddButton({
				Text = "TP to Saved",
				Description = "Takes you back to the saved spot",
				Callback = function()
					local aR = ab(F)
					if aR and K.SavedSpot then
						aR.CFrame = K.SavedSpot
					else
						G:Notify({ Title = "TP", Description = "No saved position", Time = 2 })
					end
				end,
			})
			aQ:AddButton({
				Text = "Copy Coordinates",
				Description = "Copies where you're standing",
				Callback = function()
					local aR = ab(F)
					if aR and type(setclipboard) == "function" then
						local p = aR.Position
						setclipboard(_sf("%.2f, %.2f, %.2f", p.X, p.Y, p.Z))
						G:Notify({ Title = "Copied", Description = "Coordinates copied", Time = 2 })
					end
				end,
			})
		end
		do
			local aP = aI:AddGroupbox("Player Inspector", "users")
			local aQ = aP:AddLabel("Select a player to inspect stats")
			aP:AddDropdown("StatsTarget", {
				Text = "Select Player",
				Description = "Whose stats to show",
				Values = al(),
				Default = nil,
				Callback = function(aR)
					K.StatsTarget = _ts(aR or "")
					local aS = e:FindFirstChild(K.StatsTarget)
					aQ:SetText(_tcc(aB(aS), " | "))
				end,
			})
			aP:AddButton({
				Text = "Refresh Players",
				Description = "Reloads the list of players",
				Callback = function()
					local aR = al()
					if G.Options.StatsTarget and G.Options.StatsTarget.SetValues then
						G.Options.StatsTarget:SetValues(aR)
					end
					if G.Options.PlrSelect and G.Options.PlrSelect.SetValues then
						G.Options.PlrSelect:SetValues(aR)
					end
					if G.Options.ESPTargetPlayer and G.Options.ESPTargetPlayer.SetValues then
						G.Options.ESPTargetPlayer:SetValues(aR)
					end
					G:Notify({ Title = "Players", Description = "Player list refreshed", Time = 2 })
				end,
			})
			aP:AddButton({
				Text = "Refresh Stats",
				Description = "Reads their stats again",
				Callback = function()
					local aR = e:FindFirstChild(K.StatsTarget)
					aQ:SetText(_tcc(aB(aR), " | "))
				end,
			})
			aP:AddButton({
				Text = "Spectate / Stop",
				Description = "Watches that player, press again to stop",
				Callback = function()
					local aR = workspace.CurrentCamera
					if not aR then
						return
					end
					if K.Spectating then
						K.Spectating = _F
						local aS = ac(F)
						if aS then
							aR.CameraSubject = aS
						end
						return
					end
					local aS = e:FindFirstChild(K.StatsTarget)
					local aT = aS and ac(aS)
					if aT then
						K.Spectating = _T
						aR.CameraSubject = aT
					else
						G:Notify({ Title = "Spectate", Description = "Select a player first", Time = 2 })
					end
				end,
			})
			aP:AddButton({
				Text = "TP to Player",
				Callback = function()
					local aR = e:FindFirstChild(K.StatsTarget)
					local r = aR and ab(aR)
					if r then
						ah(r.CFrame * _cf(0, 0, 3))
					else
						G:Notify({ Title = "TP", Description = "Select a player first", Time = 2 })
					end
				end,
			})
			local aR = aI:AddGroupbox("Morphs", "user-check")
			aR:AddDropdown("MorphSelect", {
				Text = "Morph",
				Description = "Dress up as a character, on your screen only",
				Values = J,
				Default = "Gojo",
				Callback = function(aS)
					K.MorphSelect = aS or "Gojo"
				end,
			})
			aR:AddButton({
				Text = "Apply Morph",
				Callback = function()
					av(K.MorphSelect)
				end,
			})
			aR:AddButton({
				Text = "Reset Morph",
				Description = "Takes the morph off",
				Callback = function()
					aw()
				end,
			})
		end
		do
			local aP = aK:AddGroupbox("Player & Mob ESP", "eye")
			aP:AddToggle("PlayerESPEnabled", {
				Text = "Player ESP",
				Description = "See all players through walls",
				Default = _F,
				Callback = function(aQ)
					K.PlayerESPEnabled = aQ
				end,
			})
			aP:AddColorPicker("PlayerESPColor", {
				Text = "Player Color",
				Default = K.PlayerESPColor,
				Callback = function(c)
					K.PlayerESPColor = c
				end,
			})
			aP:AddToggle("MobESPEnabled", {
				Text = "Mob ESP",
				Description = "Shows mobs through walls",
				Default = _F,
				Callback = function(aQ)
					K.MobESPEnabled = aQ
				end,
			})
			aP:AddColorPicker("MobESPColor2", {
				Text = "Mob Color",
				Default = K.MobESPColor,
				Callback = function(c)
					K.MobESPColor = c
				end,
			})
			aP:AddToggle("MobESPRainbow2", {
				Text = "Rainbow Mob ESP",
				Default = _F,
				Callback = function(aQ)
					K.MobESPRainbow = aQ
				end,
			})
			aP:AddToggle("ShowOwnership", {
				Text = "Show Ownership",
				Description = "Colours mobs by whether you control them",
				Default = _F,
				Callback = function(aQ)
					K.ShowOwnership = aQ
				end,
			})
			aP:AddToggle("espAntiLag", {
				Text = "ESP Anti-Lag",
				Description = "Disables ESP when FPS < 30",
				Default = _F,
				Callback = function(aQ)
					K.ESPAntiLag = aQ
				end,
			})
			local aQ = aK:AddGroupbox("Camera & Lighting", "sun")
			aQ:AddToggle("FOVChanger", {
				Text = "Custom FOV",
				Default = _F,
				Callback = function(aR)
					K.FOVChanger = aR
					local aS = workspace.CurrentCamera
					if aS then
						if aR then
							if K.OrigFOV == nil then
								K.OrigFOV = aS.FieldOfView
							end
							aS.FieldOfView = K.CameraFOV
						elseif K.OrigFOV ~= nil then
							aS.FieldOfView = K.OrigFOV
							K.OrigFOV = nil
						end
					end
				end,
			})
			aQ:AddSlider("fovVal", {
				Text = "Camera FOV",
				Default = 90,
				Min = 40,
				Max = 120,
				Decimals = 0,
				Callback = function(v)
					K.CameraFOV = _tn(v) or 90
				end,
			})
			aQ:AddToggle("FreeCam", {
				Text = "Free Cam",
				Description = "Fly the camera around on its own",
				Default = _F,
				Callback = function(aR)
					K.FreeCam = aR
					local aS = workspace.CurrentCamera
					if aR and aS then
						K.FreeCamCFrame = aS.CFrame
						aS.CameraType = Enum.CameraType.Scriptable
					else
						ap()
					end
				end,
			})
			aQ:AddSlider("FreeCamSpeed", {
				Text = "Free Cam Speed",
				Default = 60,
				Min = 10,
				Max = 200,
				Decimals = 0,
				Callback = function(v)
					K.FreeCamSpeed = _tn(v) or 60
				end,
			})
			aQ:AddToggle("FullBright", {
				Text = "FullBright",
				Default = _F,
				Callback = function(v)
					K.FullBright = v
					ar()
				end,
			})
			aQ:AddToggle("NoFog", {
				Text = "No Fog",
				Description = "Clears the fog",
				Default = _F,
				Callback = function(v)
					K.NoFog = v
					ar()
				end,
			})
			aQ:AddToggle("NoAtmosphere", {
				Text = "No Atmosphere",
				Default = _F,
				Callback = function(v)
					K.NoAtmosphere = v
					ar()
				end,
			})
			aQ:AddToggle("CustomAmbient", {
				Text = "World Ambient",
				Description = "Tints the world's lighting",
				Default = _F,
				Callback = function(v)
					K.CustomAmbient = v
					ar()
				end,
			})
			aQ:AddColorPicker("WorldAmbient", {
				Text = "Ambient Color",
				Default = K.WorldAmbient,
				Callback = function(c)
					K.WorldAmbient = c
					ar()
				end,
			})
			aQ:AddToggle("CustomCrosshair", {
				Text = "Crosshair",
				Description = "Draws a crosshair in the middle of your screen",
				Default = _F,
				Callback = function(v)
					K.CustomCrosshair = v
					as()
				end,
			})
			aQ:AddToggle("CustomCursor", {
				Text = "Dot Cursor",
				Description = "Swaps your cursor for a dot",
				Default = _F,
				Callback = function(v)
					K.CustomCursor = v
					as()
				end,
			})
			aQ:AddSlider("CursorSize", {
				Text = "Cursor Size",
				Default = 8,
				Min = 2,
				Max = 24,
				Decimals = 0,
				Callback = function(v)
					K.CursorSize = _tn(v) or 8
					as()
				end,
			})
			aQ:AddSlider("CursorRingSize", {
				Text = "Ring Size",
				Default = 18,
				Min = 6,
				Max = 48,
				Decimals = 0,
				Callback = function(v)
					K.CursorRingSize = _tn(v) or 18
					as()
				end,
			})
		end
		do
			local aP = aL:AddGroupbox("ESP Options", "sliders")
			aP:AddToggle("ShowLocalESP", {
				Text = "Show Local Player",
				Default = _F,
				Callback = function(v)
					K.ShowLocalESP = v
				end,
			})
			aP:AddDropdown("ESPTargetPlayer", {
				Text = "ESP Target",
				Values = al(),
				Default = nil,
				Callback = function(v)
					K.ESPTargetPlayer = _ts(v or "")
				end,
			})
			aP:AddToggle("ESPTargetOnly", {
				Text = "ESP Single Player",
				Default = _F,
				Callback = function(v)
					K.ESPTargetOnly = v
				end,
			})
			aP:AddToggle("ESPNearestOnly", {
				Text = "ESP Nearest Only",
				Default = _F,
				Callback = function(v)
					K.ESPNearestOnly = v
				end,
			})
			aP:AddInput("ESPWhitelist", {
				Text = "ESP Whitelist",
				Default = "",
				Placeholder = "Names to skip",
				Callback = function(v)
					K.ESPWhitelist = _ts(v or "")
				end,
			})
			aP:AddToggle("ESPBoxes", {
				Text = "Boxes",
				Default = _T,
				Callback = function(v)
					K.ESPBoxes = v
				end,
			})
			aP:AddToggle("ESPChams", {
				Text = "Chams",
				Default = _F,
				Callback = function(v)
					K.ESPChams = v
				end,
			})
			aP:AddToggle("ESPShowName", {
				Text = "Name",
				Default = _T,
				Callback = function(v)
					K.ESPShowName = v
				end,
			})
			aP:AddToggle("ESPShowDist", {
				Text = "Distance",
				Default = _T,
				Callback = function(v)
					K.ESPShowDist = v
				end,
			})
			aP:AddToggle("ESPShowHP", {
				Text = "Health Bar",
				Default = _T,
				Callback = function(v)
					K.ESPShowHP = v
				end,
			})
			aP:AddToggle("ESPShowWeapon", {
				Text = "Weapon",
				Default = _T,
				Callback = function(v)
					K.ESPShowWeapon = v
				end,
			})
			aP:AddSlider("ESPDist", {
				Text = "Max Distance",
				Default = 5000,
				Min = 100,
				Max = 15000,
				Decimals = 0,
				Callback = function(v)
					K.ESPDist = _tn(v) or 5000
				end,
			})
		end
		do
			local aP = aN:AddGroupbox("Movement & Physics", "footprints")
			aP:AddToggle("DKDSpeed", {
				Text = "Speedhack",
				Default = _F,
				Callback = function(aQ)
					K.Speedhack = aQ
					local aR = ac(F)
					if aQ and aR then
						if K.OrigWalkSpeed == nil then
							K.OrigWalkSpeed = aR.WalkSpeed
						end
					elseif not aQ and aR and K.OrigWalkSpeed ~= nil then
						aR.WalkSpeed = K.OrigWalkSpeed
						K.OrigWalkSpeed = nil
					end
				end,
			})
			aP:AddSlider("SpeedhackSpeed", {
				Text = "Speedhack Speed",
				Default = 40,
				Min = 16,
				Max = 200,
				Decimals = 0,
				Callback = function(v)
					K.SpeedhackSpeed = _tn(v) or 40
				end,
			})
			aP:AddToggle("DKDFly", {
				Text = "Fly",
				Default = _F,
				Callback = function(aQ)
					K.FlyEnabled = aQ
					if not aQ then
						ao()
					end
				end,
			})
			aP:AddSlider("FlySpeed", {
				Text = "Fly Speed",
				Default = 70,
				Min = 20,
				Max = 250,
				Decimals = 0,
				Callback = function(v)
					K.FlySpeed = _tn(v) or 70
				end,
			})
			aP:AddToggle("InfiniteJump", {
				Text = "Infinite Jump",
				Description = "Jump again in mid-air",
				Default = _F,
				Callback = function(aQ)
					K.InfiniteJump = aQ
					local aR = ac(F)
					if not aQ and aR and K.OrigJumpPower ~= nil then
						aR.JumpPower = K.OrigJumpPower
						K.OrigJumpPower = nil
					end
				end,
			})
			aP:AddSlider("InfiniteJumpHeight", {
				Text = "Jump Height",
				Default = 50,
				Min = 20,
				Max = 200,
				Decimals = 0,
				Callback = function(v)
					K.InfiniteJumpHeight = _tn(v) or 50
				end,
			})
			aP:AddToggle("Noclip", {
				Text = "Noclip",
				Description = "Walk through walls",
				Default = _F,
				Callback = function(aQ)
					K.Noclip = aQ
					if not aQ then
						aq()
					end
				end,
			})
			aP:AddToggle("NoFallDmg", {
				Text = "No Fall Damage",
				Description = "Falling never hurts you",
				Default = _F,
				Callback = function(aQ)
					K.NoFallDmg = aQ
				end,
			})
			aP:AddToggle("NoSlow", {
				Text = "No Slow",
				Description = "Slows and stuns don't hold you",
				Default = _F,
				Callback = function(aQ)
					K.NoSlow = aQ
				end,
			})
			aP:AddToggle("NoAnims", {
				Text = "No Anims",
				Default = _F,
				Callback = function(aQ)
					K.NoAnims = aQ
				end,
			})
			aP:AddToggle("AnimSpeed", {
				Text = "Anim Speed",
				Description = "Plays your animations at the speed below",
				Default = _F,
				Callback = function(aQ)
					K.AnimSpeedEnabled = aQ
				end,
			})
			aP:AddSlider("AnimSpeedSlider", {
				Text = "Animation Speed",
				Default = 1.0,
				Min = 0.2,
				Max = 4.0,
				Decimals = 2,
				Callback = function(v)
					K.AnimSpeed = _tn(v) or 1.0
				end,
			})
		end
		do
			local aP = aO:AddGroupbox("Performance & Server", "server")
			aP:AddToggle("StreamerMode", {
				Text = "Streamer Mode",
				Description = "Hides your name on screen and on chests",
				Default = _F,
				Callback = function(aQ)
					K.StreamerMode = aQ
					au(aQ)
				end,
			})
			aP:AddToggle("AntiLag", {
				Text = "FPS Boost / Anti-Lag",
				Description = "Uncaps FPS and turns off shadows and effects",
				Default = _F,
				Callback = function(aQ)
					K.AntiLag = aQ
					if aQ then
						A.GlobalShadows = _F
						if type(setfpscap) == "function" and K.AntiLagFPSCap > 0 then
							_pc(setfpscap, K.AntiLagFPSCap)
						end
					else
						A.GlobalShadows = _T
					end
				end,
			})
			aP:AddSlider("AntiLagFPSCap", {
				Text = "FPS Cap",
				Description = "Your FPS limit, 0 for none",
				Default = 0,
				Min = 0,
				Max = 240,
				Decimals = 0,
				Callback = function(aQ)
					K.AntiLagFPSCap = _tn(aQ) or 0
					if K.AntiLag and type(setfpscap) == "function" then
						_pc(setfpscap, K.AntiLagFPSCap)
					end
				end,
			})
			aP:AddToggle("NearbyNotifier", {
				Text = "Nearby Alert",
				Description = "Tells you when a player comes close",
				Default = _F,
				Callback = function(aQ)
					K.NearbyNotifier = aQ
					if not aQ then
						K.AlertedNearby = {}
					end
				end,
			})
			aP:AddSlider("AlertRange", {
				Text = "Alert Range",
				Default = 200,
				Min = 30,
				Max = 1000,
				Decimals = 0,
				Callback = function(v)
					K.AlertRange = _tn(v) or 200
				end,
			})
			aP:AddToggle("AntiAFK", {
				Text = "Anti AFK",
				Description = "Keeps you from being kicked for idling",
				Default = _F,
				Callback = function(aQ)
					K.AntiAfk = aQ
					Y("AntiAfk")
					if aQ and F and F.Idled then
						L.AntiAfk = F.Idled:Connect(function()
							X("AntiAfk", function()
								D:CaptureController()
								D:ClickButton2(_v2(0, 0))
							end)
						end)
					end
				end,
			})
			aP:AddToggle("AntiKick", {
				Text = "Anti Kick",
				Default = _F,
				Callback = function(aQ)
					K.AntiKick = aQ
					if aQ then
						aA()
					end
				end,
			})
			aP:AddButton({
				Text = "Rejoin Server",
				Callback = function()
					X("Rejoin", function()
						B:TeleportToPlaceInstance(game.PlaceId, game.JobId, F)
					end)
				end,
			})
			aP:AddButton({
				Text = "Server Hop",
				Callback = function()
					X("ServerHop", function()
						local aQ = _sf(
							"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&excludeFullGames=true&limit=100",
							game.PlaceId
						)
						local ok, aR = _pc(game.HttpGet, game, aQ)
						if ok and type(aR) == "string" then
							local aS = C:JSONDecode(aR)
							for _, aT in _ip((type(aS) == "table" and aS.data) or {}) do
								if aT.id ~= game.JobId and (aT.playing or 0) < (aT.maxPlayers or 100) then
									B:TeleportToPlaceInstance(game.PlaceId, aT.id, F)
									return
								end
							end
						end
						G:Notify({ Title = "Server Hop", Description = "No server found", Time = 4 })
					end)
				end,
			})
			aP:AddInput("JobIdInput", {
				Text = "Join by Job ID",
				Default = "",
				Placeholder = "paste job id",
				Callback = function(aQ)
					K.JobIdInput = _ts(aQ or "")
				end,
			})
			aP:AddButton({
				Text = "Join Job ID",
				Callback = function()
					if #K.JobIdInput > 8 then
						X("JoinJobId", function()
							B:TeleportToPlaceInstance(game.PlaceId, K.JobIdInput, F)
						end)
					end
				end,
			})
			aP:AddButton({
				Text = "Kill Self",
				Description = "Resets your character",
				Callback = function()
					local aQ = ac(F)
					if aQ then
						aQ.Health = 0
					end
				end,
			})
		end
		L.Heartbeat = l.Heartbeat:Connect(function(dt)
			if G.Unloaded then
				return
			end
			local aP = aa(F)
			local aQ = ab(F)
			local aR = ac(F)
			local aS = os.clock()
			if K.AutoM1 and (aS - U) >= 0.14 then
				U = aS
				af("MouseButton1", _T)
				if E and type(E.SendMouseButtonEvent) == "function" then
					_pc(function()
						E:SendMouseButtonEvent(0, 0, 0, _T, game, 1)
						E:SendMouseButtonEvent(0, 0, 0, _F, game, 1)
					end)
				end
			end
			if K.AutoDash and (aS - V) >= 1.1 then
				V = aS
				af("Dash", "Initiate", "Front", _F)
			end
			if K.Speedhack and aR then
				aR.WalkSpeed = K.SpeedhackSpeed
			end
			if K.NoSlow and aR then
				if aR.PlatformStand then
					aR.PlatformStand = _F
				end
				if aR.WalkSpeed < 16 then
					aR.WalkSpeed = 16
				end
			end
			if K.NoFallDmg and aR and aQ and aQ.AssemblyLinearVelocity.Y < -65 then
				ae("Humanoid.StateChanged", nil, "Landed", { Previous = 0, Current = 0 })
			end
			if (K.NoAnims or K.AnimSpeedEnabled) and aR then
				local aT = aR:FindFirstChildOfClass("Animator")
				if aT then
					for _, aU in _ip(aT:GetPlayingAnimationTracks()) do
						if K.NoAnims then
							aU:Stop(0)
						elseif K.AnimSpeedEnabled then
							aU:AdjustSpeed(K.AnimSpeed)
						end
					end
				end
			end
			if K.AutoTPHP and aR and aQ and K.SavedSpot and aR.MaxHealth > 0 then
				if (aR.Health / aR.MaxHealth) * 100 <= K.HPThreshold and (aS - W) > 2 then
					W = aS
					aQ.CFrame = K.SavedSpot
				end
			end
			if (K.MobBreaker or K.InstaKill or K.FreezeMobEnabled or K.BringMobEnabled) and aQ then
				for _, m in _ip(aj()) do
					local r = m:FindFirstChild("HumanoidRootPart")
					local mh = m:FindFirstChildOfClass("Humanoid")
					if r and mh and mh.Health > 0 then
						local d = (r.Position - aQ.Position).Magnitude
						if K.FreezeMobEnabled and d <= K.FreezeRange then
							r.AssemblyLinearVelocity = _V3.zero
							mh.WalkSpeed = 0
						end
						if K.BringMobEnabled and d <= K.BringRange then
							r.CFrame = aQ.CFrame * _cf(0, 0, -5)
						end
						if (K.MobBreaker or K.InstaKill) and d <= K.IKRange then
							if K.MobBreaker or K.IKThreshold <= 0 or mh.Health <= K.IKThreshold then
								if type(isnetworkowner) ~= "function" or _pc(isnetworkowner, r) then
									_pc(function()
										mh.Health = 0
									end)
								end
							end
						end
					end
				end
			end
			if K.NearbyNotifier and aQ then
				for _, p in _ip(e:GetPlayers()) do
					if p ~= F then
						local pr = ab(p)
						if pr then
							local d = (pr.Position - aQ.Position).Magnitude
							if d <= K.AlertRange and not K.AlertedNearby[p.UserId] then
								K.AlertedNearby[p.UserId] = _T
								G:Notify({
									Title = "Nearby Alert",
									Description = _sf("%s is nearby [%.0fm]", p.DisplayName, d),
									Time = 4,
								})
							elseif d > K.AlertRange + 40 then
								K.AlertedNearby[p.UserId] = nil
							end
						end
					end
				end
			end
			if K.Noclip and aP then
				for _, p in _ip(aP:GetDescendants()) do
					if p:IsA("BasePart") then
						if K.OrigCollide[p] == nil then
							K.OrigCollide[p] = p.CanCollide
						end
						p.CanCollide = _F
					end
				end
			end
			if K.FlyEnabled and aQ and aR then
				if not P or P.Parent ~= aQ then
					ao()
					P = _iw("BodyVelocity")
					P.MaxForce = _vn(1e5, 1e5, 1e5)
					P.Parent = aQ
					Q = _iw("BodyGyro")
					Q.MaxTorque = _vn(1e5, 1e5, 1e5)
					Q.P = 9e4
					Q.Parent = aQ
					aR.PlatformStand = _T
				end
				local aT = workspace.CurrentCamera
				local aU = _V3.zero
				if aT then
					if o:IsKeyDown(Enum.KeyCode.W) then
						aU += aT.CFrame.LookVector
					end
					if o:IsKeyDown(Enum.KeyCode.S) then
						aU -= aT.CFrame.LookVector
					end
					if o:IsKeyDown(Enum.KeyCode.D) then
						aU += aT.CFrame.RightVector
					end
					if o:IsKeyDown(Enum.KeyCode.A) then
						aU -= aT.CFrame.RightVector
					end
					if o:IsKeyDown(Enum.KeyCode.Space) then
						aU += _V3.yAxis
					end
					if o:IsKeyDown(Enum.KeyCode.LeftControl) then
						aU -= _V3.yAxis
					end
					Q.CFrame = aT.CFrame
				end
				P.Velocity = aU.Magnitude > 0 and aU.Unit * K.FlySpeed or _V3.zero
			end
			if K.FreeCam and K.FreeCamCFrame then
				local aT = workspace.CurrentCamera
				if aT then
					local aU = _V3.zero
					if o:IsKeyDown(Enum.KeyCode.W) then
						aU += K.FreeCamCFrame.LookVector
					end
					if o:IsKeyDown(Enum.KeyCode.S) then
						aU -= K.FreeCamCFrame.LookVector
					end
					if o:IsKeyDown(Enum.KeyCode.D) then
						aU += K.FreeCamCFrame.RightVector
					end
					if o:IsKeyDown(Enum.KeyCode.A) then
						aU -= K.FreeCamCFrame.RightVector
					end
					if o:IsKeyDown(Enum.KeyCode.E) then
						aU += _V3.yAxis
					end
					if o:IsKeyDown(Enum.KeyCode.Q) then
						aU -= _V3.yAxis
					end
					K.FreeCamCFrame = K.FreeCamCFrame + (aU.Magnitude > 0 and aU.Unit * K.FreeCamSpeed * dt or _V3.zero)
					aT.CFrame = K.FreeCamCFrame
				end
			end
			if K.AimbotPlayers and (K.AimbotMode == "Always" or K.AimbotKeyHeld) then
				local aT = workspace.CurrentCamera
				if aT then
					local aU = _v2(aT.ViewportSize.X * 0.5, aT.ViewportSize.Y * 0.5)
					local aV, aW = nil, K.AimbotFOV
					for _, p in _ip(e:GetPlayers()) do
						if p ~= F and (not K.TeamCheck or p.Team ~= F.Team) then
							local tc = aa(p)
							local th = ac(p)
							local aX = tc and (tc:FindFirstChild(K.AimPart) or tc:FindFirstChild("HumanoidRootPart"))
							if aX and th and th.Health > 0 then
								local aY, aZ = aT:WorldToViewportPoint(aX.Position)
								if aZ then
									local a0 = (_v2(aY.X, aY.Y) - aU).Magnitude
									if a0 < aW then
										aW = a0
										aV = aX
									end
								end
							end
						end
					end
					if aV then
						local aX = aV.Position + _vn(K.AimbotXOffset * 0.1, K.AimbotYOffset * 0.1, 0)
						if K.AimbotMethod == "Mouse" and type(mousemoverel) == "function" then
							local sp = aT:WorldToViewportPoint(aX)
							mousemoverel((sp.X - aU.X) * K.AimbotSens, (sp.Y - aU.Y) * K.AimbotSens)
						else
							aT.CFrame = aT.CFrame:Lerp(_CF.lookAt(aT.CFrame.Position, aX), K.AimbotSens)
						end
					end
				end
			end
			if K.FOVChanger then
				local aT = workspace.CurrentCamera
				if aT then
					aT.FieldOfView = K.CameraFOV
				end
			end
			at()
			X("UpdateESP", az, dt)
		end)
		L.InfJump = o.JumpRequest:Connect(function()
			if G.Unloaded or not K.InfiniteJump then
				return
			end
			local aP = ac(F)
			if aP then
				if K.OrigJumpPower == nil then
					K.OrigJumpPower = aP.JumpPower
				end
				aP.JumpPower = K.InfiniteJumpHeight
				aP:ChangeState(Enum.HumanoidStateType.Jumping)
			end
		end)
		if F then
			L.CharAdded = F.CharacterAdded:Connect(function(aP)
				if K.TPOnDeath and K.DeathSpot and not G.Unloaded then
					local aQ = aP:WaitForChild("HumanoidRootPart", 5)
					if aQ then
						_tkw(0.25)
						aQ.CFrame = K.DeathSpot
					end
				end
				local aQ = aP:WaitForChildOfClass("Humanoid")
				if aQ then
					L.Died = aQ.Died:Connect(function()
						local r = ab(F)
						if r then
							K.DeathSpot = r.CFrame
						end
					end)
				end
			end)
		end
		G:OnUnload(function()
			for k in _pr(K) do
				if type(K[k]) == "boolean" then
					K[k] = _F
				end
			end
			for aP in _pr(L) do
				Y(aP)
			end
			ag()
			ay()
			ar()
			as()
			au(_F)
			aw()
			aq()
			ao()
			ap()
			if T then
				_pc(function()
					T:Remove()
				end)
				T = nil
			end
			local aP = workspace.CurrentCamera
			if aP and K.OrigFOV ~= nil then
				aP.FieldOfView = K.OrigFOV
				K.OrigFOV = nil
			end
			local aQ = ac(F)
			if aQ then
				if K.OrigWalkSpeed ~= nil then
					aQ.WalkSpeed = K.OrigWalkSpeed
					K.OrigWalkSpeed = nil
				end
				if K.OrigJumpPower ~= nil then
					aQ.JumpPower = K.OrigJumpPower
					K.OrigJumpPower = nil
				end
			end
			af("Guard", "Stop")
		end)
		local S =
			{ Unloaded = _F, Connections = L, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = K }
		local function aP(aQ, aR)
			if type(K) == "table" and K[aQ] ~= nil then
				return K[aQ]
			end
			local aS = G and G.Flags or {}
			if aS[aQ] ~= nil then
				return aS[aQ]
			end
			local aT = G and G.Options and G.Options[aQ]
			if type(aT) == "table" and aT.Value ~= nil then
				return aT.Value
			end
			return aR
		end
		local aQ = {
			CLEAN_SLUG = H,
			Library = G,
			Window = aD,
			Tabs = aC,
			S = S,
			safeCall = X,
			getFlag = aP,
			Players = e,
			ReplicatedStorage = j,
			RunService = l,
			UserInputService = o,
			TweenService = u,
			Lighting = A,
			TeleportService = B,
			HttpService = C,
			VirtualUser = D,
			VirtualInputManager = E,
			LocalPlayer = F,
			DEFAULT_AREAS = I,
			MORPH_PRESETS = J,
			State = K,
			Connections = L,
			WarnedTags = M,
			PlayerESPObjects = N,
			MobESPObjects = O,
			ActiveFlyBV = P,
			ActiveFlyBG = Q,
			CrosshairGui = R,
			FOVCircle = T,
			LastM1At = U,
			LastDashAt = V,
			LastSafeTPAt = W,
			clearConnection = Y,
			startWorkerLoop = Z,
			getCharacter = aa,
			getRoot = ab,
			getHumanoid = ac,
			findRemote = ad,
			fireRemote = ae,
			firePrimaryRemotes = af,
			cancelTween = ag,
			travelToCFrame = ah,
			computeAttachCFrame = ai,
			getMobModels = aj,
			getMobNames = ak,
			getPlayerList = al,
			getWeaponNames = am,
			getAreasList = an,
			stopFly = ao,
			stopFreeCam = ap,
			restoreNoclip = aq,
			applyLightingState = ar,
			updateCrosshairUI = as,
			updateFOVCircle = at,
			setStreamerMode = au,
			applyMorph = av,
			resetMorph = aw,
			clearESPEntry = ax,
			clearAllESP = ay,
			updateESP = az,
			installHooks = aA,
			readStatsLinesForPlayer = aB,
			MainCategory = aE,
			CombatTab = aF,
			FarmTab = aG,
			TravelTab = aH,
			PlayersTab = aI,
			VisualCategory = aJ,
			VisualsTab = aK,
			ESPCfgSub = aL,
			MiscCategory = aM,
			MoveTab = aN,
			ServerTab = aO,
		}
		do
			local aR = (function()
				return function(aS)
					assert(type(aS) == "table", "[Dokkd:01] ctx table required")
					local aT = aS.Library
					local aU = aS.Window
					local aV = aS.Tabs or {}
					local S = aS.S or {}
					local aW = aS.State or {}
					local aX = aS.Connections or {}
					local aY = aS.CLEAN_SLUG or "Dokkd"
					local aZ = aS.safeCall
						or function(a0, fn, ...)
							local ok, a4 = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:" .. aY .. "] " .. _ts(a0) .. ": " .. _ts(a4))
							end
							return ok, a4
						end
					local a0 = aS.getFlag
						or function(a4, a5)
							if type(aW) == "table" and aW[a4] ~= nil then
								return aW[a4]
							end
							if aT and aT.Options and aT.Options[a4] ~= nil then
								local a6 = aT.Options[a4]
								if type(a6) == "table" and a6.Value ~= nil then
									return a6.Value
								end
							end
							if aT and aT.Toggles and aT.Toggles[a4] ~= nil then
								local a6 = aT.Toggles[a4]
								if type(a6) == "table" and a6.Value ~= nil then
									return a6.Value
								end
							end
							return a5
						end
					local a4 = aS.clearConnection
						or function(a5)
							local a6 = aX[a5]
							if a6 then
								if
									_tf(a6) == "RBXScriptConnection"
									or (type(a6) == "table" and type(a6.Disconnect) == "function")
								then
									_pc(a6.Disconnect, a6)
								end
								aX[a5] = nil
							end
						end
					local a5 = aS.Players or game:GetService("Players")
					local a6 = aS.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local a7 = aS.RunService or game:GetService("RunService")
					local a8 = aS.UserInputService or game:GetService("UserInputService")
					local a9 = aS.TweenService or game:GetService("TweenService")
					local a_ = aS.Lighting or game:GetService("Lighting")
					local ba = aS.TeleportService or game:GetService("TeleportService")
					local bc = aS.HttpService or game:GetService("HttpService")
					local bd = aS.VirtualUser or game:GetService("VirtualUser")
					local be = aS.VirtualInputManager
						or _pc(function()
							return game:GetService("VirtualInputManager")
						end) and game:GetService("VirtualInputManager")
						or nil
					local bf = aS.LocalPlayer or (a5 and a5.LocalPlayer)
					local bh = aV.CombatTab or aS.CombatTab
					local bi = aV.FarmTab or aS.FarmTab
					local bj = aV.TravelTab or aS.TravelTab
					local bk = aV.PlayersTab or aS.PlayersTab
					local bl = aV.VisualsTab or aS.VisualsTab
					local bm = aV.ESPCfgSub or aS.ESPCfgSub
					local bn = aV.MoveTab or aS.MoveTab
					local bo = aV.ServerTab or aS.ServerTab
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					S.Hooks = S.Hooks or {}
					S.Combat = S.Combat or {}
					S.Framework = S.Framework or {}
					local bq = aS.RemotesExt or {}
					local bs = aS.HooksExt or {}
					local bt = aS.CombatExt or {}
					local bu = aS.Framework or {}
					local bw = aS.ExecBridge or {}
					aS.RemotesExt = bq
					aS.HooksExt = bs
					aS.CombatExt = bt
					aS.Framework = bu
					aS.ExecBridge = bw
					local function bx(by)
						if not aT or type(by) ~= "string" or by == "" then
							return _F
						end
						local bz = aT.Options ~= nil and aT.Options[by] ~= nil
						local bA = aT.Toggles ~= nil and aT.Toggles[by] ~= nil
						return (not bz) and not bA
					end
					local function by(bz)
						if bz then
							_tin(S.TempConnections, bz)
						end
						return bz
					end
					do
						local bz = type(aS.Exec) == "table" and aS.Exec or nil
						local bA = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
						local bB = nil
						if type(bA) == "function" then
							local bC, bD = _pc(bA)
							if bC and type(bD) == "table" then
								bB = bD
							end
						end
						local function bC(bD)
							if bz and bz[bD] ~= nil then
								return bz[bD]
							end
							if type(bB) == "table" then
								local gv = _rg(bB, bD)
								if gv ~= nil then
									return gv
								end
							end
							if type(_G) == "table" then
								local g = _rg(_G, bD)
								if g ~= nil then
									return g
								end
							end
							return nil
						end
						bw.resolveExec = bC
						bw.gEnv = bB
						local bD = {
							"hookmetamethod",
							"hookfunction",
							"replaceclosure",
							"restorefunction",
							"getnamecallmethod",
							"checkcaller",
							"islclosure",
							"iscclosure",
							"newcclosure",
							"getrawmetatable",
							"setreadonly",
							"isreadonly",
							"make_writeable",
							"getgc",
							"filtergc",
							"getconnections",
							"getnilinstances",
							"getcallingscript",
							"getthreadidentity",
							"setthreadidentity",
							"set_thread_identity",
							"setthreadcontext",
							"getidentity",
							"getrenv",
							"getsenv",
							"cloneref",
							"clonereference",
							"firetouchinterest",
							"fireproximityprompt",
							"fireclickdetector",
							"firesignal",
							"replicatesignal",
							"gethiddenproperty",
							"sethiddenproperty",
							"isnetworkowner",
							"setfpscap",
							"mousemoverel",
							"identifyexecutor",
							"decompile",
							"loadstring",
							"isfile",
							"readfile",
							"writefile",
							"delfile",
							"isfolder",
							"makefolder",
							"listfiles",
							"request",
							"http_request",
							"setclipboard",
							"toclipboard",
							"queue_on_teleport",
							"queueonteleport",
							"Drawing",
							"raknet",
						}
						for _, bE in _ip(bD) do
							if bw[bE] == nil then
								bw[bE] = bC(bE)
							end
						end
						if not bw.hookfunction and type(bw.replaceclosure) == "function" then
							bw.hookfunction = bw.replaceclosure
						end
						if not bw.setthreadidentity then
							bw.setthreadidentity = bw.set_thread_identity or bw.setthreadcontext
						end
						if not bw.getthreadidentity then
							bw.getthreadidentity = bw.getidentity
						end
						if not bw.cloneref then
							bw.cloneref = bw.clonereference or function(bE)
								return bE
							end
						end
						if not bw.newcclosure then
							bw.newcclosure = function(fn)
								return fn
							end
						end
						if not bw.checkcaller then
							bw.checkcaller = function()
								return _F
							end
						end
						if not bw.islclosure then
							bw.islclosure = function()
								return _T
							end
						end
						if not bw.iscclosure then
							bw.iscclosure = function()
								return _F
							end
						end
						if not bw.setclipboard and type(bw.toclipboard) == "function" then
							bw.setclipboard = bw.toclipboard
						end
						if not bw.queue_on_teleport and type(bw.queueonteleport) == "function" then
							bw.queue_on_teleport = bw.queueonteleport
						end
						local bE = bC("syn")
						local bF = bC("http")
						local bG = bC("fluxus")
						if not bw.request then
							bw.request = bw.http_request
								or (type(bE) == "table" and _rg(bE, "request"))
								or (type(bF) == "table" and _rg(bF, "request"))
								or (type(bG) == "table" and _rg(bG, "request"))
						end
						if
							not bw.queue_on_teleport
							and type(bE) == "table"
							and type(_rg(bE, "queue_on_teleport")) == "function"
						then
							bw.queue_on_teleport = _rg(bE, "queue_on_teleport")
						end
						bw.getinfo = (type(debug) == "table" and type(debug.getinfo) == "function" and debug.getinfo)
							or bC("getinfo")
						bw.getconstants = (
							type(debug) == "table"
							and type(debug.getconstants) == "function"
							and debug.getconstants
						) or bC("getconstants")
						bw.getupvalues = (
							type(debug) == "table"
							and type(debug.getupvalues) == "function"
							and debug.getupvalues
						) or bC("getupvalues")
						bw.setupvalue = (
							type(debug) == "table"
							and type(debug.setupvalue) == "function"
							and debug.setupvalue
						) or bC("setupvalue")
						bw.setconstant = (
							type(debug) == "table"
							and type(debug.setconstant) == "function"
							and debug.setconstant
						) or bC("setconstant")
						function bw.now()
							if type(os) == "table" and type(os.clock) == "function" then
								return os.clock()
							end
							return tick()
						end
						function bw.clonerefSafe(bH)
							if _tf(bH) ~= "Instance" then
								return bH
							end
							if type(bw.cloneref) == "function" then
								local ok, bI = _pc(bw.cloneref, bH)
								if ok and _tf(bI) == "Instance" then
									return bI
								end
							end
							return bH
						end
						function bw.getServiceSafe(bH)
							if not game or type(game.GetService) ~= "function" then
								return nil
							end
							local ok, bI = _pc(game.GetService, game, bH)
							if ok and bI ~= nil then
								return bw.clonerefSafe(bI)
							end
							return nil
						end
						function bw.getExecutorName()
							if type(bw.identifyexecutor) == "function" then
								local ok, bH, bI = _pc(bw.identifyexecutor)
								if ok and bH ~= nil then
									local bJ = _ts(bH)
									if bI ~= nil and _ts(bI) ~= "" then
										bJ = bJ .. " " .. _ts(bI)
									end
									return bJ
								end
							end
							return "Unknown Executor"
						end
						function bw.notify(bH, bI, bJ, bK)
							if aT and type(aT.Notify) == "function" then
								_pc(
									aT.Notify,
									aT,
									{ Title = _ts(bH or "Katalyst"), Description = _ts(bI or ""), Time = _tn(bJ) or 3, Type = bK }
								)
							end
						end
						function bw.safeSetOption(bH, bI)
							if not aT then
								return _F
							end
							local bJ = aT.Options and aT.Options[bH]
							if type(bJ) == "table" and type(bJ.SetValue) == "function" then
								_pc(bJ.SetValue, bJ, bI)
								return _T
							end
							local bK = aT.Toggles and aT.Toggles[bH]
							if type(bK) == "table" and type(bK.SetValue) == "function" then
								_pc(bK.SetValue, bK, bI)
								return _T
							end
							return _F
						end
						function bw.ensureFolderPath(bH)
							if type(bw.makefolder) ~= "function" or type(bH) ~= "string" or bH == "" then
								return _F
							end
							local bI = string.split(bH, "/")
							local bJ = ""
							for _, bK in _ip(bI) do
								if bK ~= "" then
									bJ = bJ == "" and bK or (bJ .. "/" .. bK)
									local bL = _F
									if type(bw.isfolder) == "function" then
										local bM, bN = _pc(bw.isfolder, bJ)
										bL = bM and bN == _T
									end
									if not bL then
										_pc(bw.makefolder, bJ)
									end
								end
							end
							return _T
						end
						function bw.safeIsFile(bH)
							if type(bw.isfile) ~= "function" or type(bH) ~= "string" then
								return _F
							end
							local ok, bI = _pc(bw.isfile, bH)
							return ok and bI == _T
						end
						function bw.safeReadFile(bH)
							if type(bw.readfile) ~= "function" or not bw.safeIsFile(bH) then
								return nil
							end
							local ok, bI = _pc(bw.readfile, bH)
							if ok and type(bI) == "string" then
								return bI
							end
							return nil
						end
						function bw.safeWriteFile(bH, bI)
							if type(bw.writefile) ~= "function" or type(bH) ~= "string" then
								return _F
							end
							local bJ = _smt(bH, "^(.*)/[^/]+$")
							if bJ and bJ ~= "" then
								bw.ensureFolderPath(bJ)
							end
							local ok = _pc(bw.writefile, bH, _ts(bI))
							return ok == _T
						end
						function bw.safeDelFile(bH)
							if type(bw.delfile) ~= "function" or not bw.safeIsFile(bH) then
								return _F
							end
							local ok = _pc(bw.delfile, bH)
							return ok == _T
						end
						function bw.safeListFiles(bH)
							if type(bw.listfiles) ~= "function" then
								return {}
							end
							if type(bw.isfolder) == "function" then
								local bI, bJ = _pc(bw.isfolder, bH)
								if not bI or not bJ then
									return {}
								end
							end
							local ok, bI = _pc(bw.listfiles, bH)
							if ok and type(bI) == "table" then
								return bI
							end
							return {}
						end
						function bw.readJsonFile(bH, bI)
							local bJ = bw.safeReadFile(bH)
							if type(bJ) ~= "string" or bJ == "" or not bc then
								return bI
							end
							local bK, bL = _pc(bc.JSONDecode, bc, bJ)
							if bK and type(bL) == "table" then
								return bL
							end
							return bI
						end
						function bw.writeJsonFile(bH, bI)
							if not bc then
								return _F
							end
							local bJ, bK = _pc(bc.JSONEncode, bc, bI)
							if not bJ or type(bK) ~= "string" then
								return _F
							end
							return bw.safeWriteFile(bH, bK)
						end
						function bw.safeHttpRequest(bH)
							if type(bw.request) ~= "function" then
								return _F, "Your executor can't send web requests"
							end
							local ok, bI = _pc(bw.request, bH)
							return ok, bI
						end
						function bw.safeCopy(bH)
							if type(bw.setclipboard) ~= "function" then
								return _F
							end
							local ok = _pc(bw.setclipboard, _ts(bH or ""))
							return ok == _T
						end
						function bw.syncDkdGlobals()
							if type(bB) ~= "table" then
								return
							end
							_rs(bB, "_DKD_autoM1", a0("AutoM1", aW.AutoM1 == _T) == _T)
							_rs(bB, "_DKD_autoCrit", a0("AutoCrit", aW.AutoCrit == _T) == _T)
							_rs(bB, "_DKD_autoGuard", a0("AutoGuard", aW.AutoGuard == _T) == _T)
							_rs(bB, "_DKD_autoEquip", a0("AutoEquip", aW.AutoEquip == _T) == _T)
						end
					end
					local bz = {}
					do
						bz.ClassName = "Maid"
						function bz.new()
							return _sm({ _tasks = {} }, bz)
						end
						function bz:__index(bA)
							if bz[bA] ~= nil then
								return bz[bA]
							end
							return _rg(self, "_tasks")[bA]
						end
						local function bA(bB)
							if bB == nil then
								return
							end
							local t = type(bB)
							if t == "function" then
								_pc(bB)
							elseif t == "thread" then
								_pc(task.cancel, bB)
							elseif _tf(bB) == "RBXScriptConnection" then
								_pc(function()
									if bB.Connected then
										bB:Disconnect()
									end
								end)
							elseif t == "table" then
								if type(bB.Destroy) == "function" then
									_pc(bB.Destroy, bB)
								elseif type(bB.Disconnect) == "function" then
									_pc(bB.Disconnect, bB)
								elseif type(bB.DoCleaning) == "function" then
									_pc(bB.DoCleaning, bB)
								elseif type(bB.Remove) == "function" then
									_pc(bB.Remove, bB)
								end
							elseif _tf(bB) == "Instance" then
								_pc(bB.Destroy, bB)
							end
						end
						function bz:__newindex(bB, bC)
							if bz[bB] ~= nil then
								error(_sf("[Maid] '%s' is reserved", _ts(bB)), 2)
							end
							local bD = _rg(self, "_tasks")
							local bE = bD[bB]
							if bE == bC then
								return
							end
							bD[bB] = bC
							if bE ~= nil then
								bA(bE)
							end
						end
						function bz:GiveTask(bB)
							if not bB then
								return nil
							end
							local bC = _rg(self, "_tasks")
							local bD = #bC + 1
							bC[bD] = bB
							return bD
						end
						function bz:DoCleaning()
							local bB = _rg(self, "_tasks")
							for bC, bD in _pr(bB) do
								if _tf(bD) == "RBXScriptConnection" then
									bB[bC] = nil
									bA(bD)
								end
							end
							local bC, bD = next(bB)
							while bD ~= nil do
								bB[bC] = nil
								bA(bD)
								bC, bD = next(bB)
							end
						end
						bz.Destroy = bz.DoCleaning
					end
					local bA = bz.new()
					bu.Maid = bz
					bu.RootMaid = bA
					local bB = S.Hooks
					bB.Originals = bB.Originals or {}
					bB.Installed = bB.Installed or {}
					bB.DisabledConnections = bB.DisabledConnections or {}
					bB.PatchedTables = bB.PatchedTables or {}
					bB.PatchedFunctions = bB.PatchedFunctions or {}
					bB.RegisteredModules = bB.RegisteredModules or {}
					bB.ModuleCache = bB.ModuleCache or {}
					bB.SendTaps = bB.SendTaps or {}
					bB.BypassLogs = bB.BypassLogs or {}
					bB.RaknetQueue = bB.RaknetQueue or {}
					bB.BlockedKicks = bB.BlockedKicks or 0
					bB.BlockedFallSignals = bB.BlockedFallSignals or 0
					bB.NamecallHooked = bB.NamecallHooked == _T
					bB.RequireHooked = bB.RequireHooked == _T
					bB.FakeLagActive = bB.FakeLagActive == _T
					bB.DesyncActive = bB.DesyncActive == _T
					bB.SpyEnabled = bB.SpyEnabled == _T
					local bC = S.Combat
					bC.LastM1At = bC.LastM1At or 0
					bC.LastCritAt = bC.LastCritAt or 0
					bC.LastSkillAt = bC.LastSkillAt or 0
					bC.LastParryAt = bC.LastParryAt or 0
					bC.LastDodgeAt = bC.LastDodgeAt or 0
					bC.LastGuardAt = bC.LastGuardAt or 0
					bC.LastEquipAt = bC.LastEquipAt or 0
					bC.SkillIndex = bC.SkillIndex or 1
					bC.ParryActiveUntil = bC.ParryActiveUntil or 0
					bC.GuardHolding = bC.GuardHolding == _T
					bC.LockedTarget = bC.LockedTarget or nil
					bC.TargetLockIndicator = bC.TargetLockIndicator or nil
					bC.ExpandedHitboxes = bC.ExpandedHitboxes or {}
					bC.ModifiedToolParts = bC.ModifiedToolParts or {}
					bC.ThreatSeenAt = bC.ThreatSeenAt or {}
					local bD = S.Framework
					bD.BaseDir = "KatalystHub/dokkodo"
					bD.RejoinSpotFile = "KatalystHub/dokkodo/rejoin_spot.json"
					bD.ScriptsDir = "KatalystHub/dokkodo/scripts"
					bD.AnnouncementsSeenFile = "KatalystHub/dokkodo/announcements_seen.json"
					bD.PlaceName = bD.PlaceName or ""
					bD.ZeroInstances = bD.ZeroInstances or {}
					bD.ZeroCleanups = bD.ZeroCleanups or {}
					bD.ZeroLoops = bD.ZeroLoops or {}
					bD.ZeroESPEntries = bD.ZeroESPEntries or {}
					local function bE(bF)
						_tin(bB.BypassLogs, _sf("[%.2f] %s", bw.now(), _ts(bF)))
						if #bB.BypassLogs > 200 then
							_trm(bB.BypassLogs, 1)
						end
					end
					bs.logHook = bE
					do
						local bF = bw.getServiceSafe("Workspace") or workspace
						local bG = bw.getServiceSafe("MarketplaceService")
						local bH = bw.getServiceSafe("GuiService")
						local bI = bw.getServiceSafe("CaptureService")
						local bJ = bw.getServiceSafe("LogService")
						local bK = bw.getServiceSafe("CollectionService")
						local bL = bw.getServiceSafe("CoreGui")
						bu.Workspace = bF
						bu.MarketplaceService = bG
						bu.GuiService = bH
						bu.CaptureService = bI
						bu.LogService = bJ
						bu.CollectionService = bK
						bu.CoreGui = bL
						local bM = { "Humanoids", "Mobs", "Entities", "Enemies", "NPCs", "Live" }
						function bu.getCharacter(bN)
							local p = bN or bf
							if not p then
								return nil
							end
							local ok, bO = _pc(function()
								return p.Character
							end)
							if ok and _tf(bO) == "Instance" then
								return bO
							end
							return nil
						end
						function bu.getRoot(bN)
							if _tf(bN) == "Instance" then
								if bN:IsA("BasePart") then
									return bN
								end
								if bN:IsA("Player") then
									local c = bu.getCharacter(bN)
									return c
											and (c:FindFirstChild("HumanoidRootPart") or c:FindFirstChildWhichIsA(
												"BasePart"
											))
										or nil
								end
								if bN:IsA("Model") then
									return bN:FindFirstChild("HumanoidRootPart")
										or bN.PrimaryPart
										or bN:FindFirstChildWhichIsA("BasePart")
								end
							end
							local bO = bu.getCharacter(bf)
							return bO
									and (bO:FindFirstChild("HumanoidRootPart") or bO:FindFirstChild("Torso") or bO:FindFirstChildWhichIsA(
										"BasePart"
									))
								or nil
						end
						function bu.getHumanoid(bN)
							local bO = nil
							if _tf(bN) == "Instance" then
								if bN:IsA("Player") then
									bO = bu.getCharacter(bN)
								elseif bN:IsA("Model") then
									bO = bN
								end
							else
								bO = bu.getCharacter(bf)
							end
							if not bO then
								return nil
							end
							return bO:FindFirstChildOfClass("Humanoid")
						end
						function bu.getBackpack()
							if not bf then
								return nil
							end
							return bf:FindFirstChild("Backpack")
						end
						function bu.getPosition(bN)
							if _tf(bN) == "Vector3" then
								return bN
							elseif _tf(bN) == "CFrame" then
								return bN.Position
							elseif _tf(bN) == "Instance" then
								if bN:IsA("BasePart") then
									return bN.Position
								elseif bN:IsA("Player") then
									local bO = bu.getRoot(bN)
									return bO and bO.Position or nil
								elseif bN:IsA("Model") then
									local bO = bu.getRoot(bN)
									if bO then
										return bO.Position
									end
									local bP, cf = _pc(bN.GetPivot, bN)
									if bP and _tf(cf) == "CFrame" then
										return cf.Position
									end
								end
							end
							return nil
						end
						function bu.getEntityLabel(bN)
							if _tf(bN) ~= "Instance" then
								return _ts(bN)
							end
							if bN == bf or (bf and bN == bu.getCharacter(bf)) then
								return "me"
							end
							if a5 and a5:GetPlayerFromCharacter(bN) then
								return "a player"
							end
							local bO = bN:GetAttribute("HollowType")
							if bO ~= nil and _ts(bO) ~= "" then
								return _ts(bO)
							end
							return bN.Name
						end
						function bu.getLiveContainers()
							local bN = {}
							if not bF then
								return bN
							end
							for _, bO in _ip(bM) do
								local bP = bF:FindFirstChild(bO)
								if bP then
									_tin(bN, bP)
								end
							end
							return bN
						end
						function bu.getMobModels(bN)
							local bO = {}
							local bP = {}
							for _, bQ in _ip(bu.getLiveContainers()) do
								for _, m in _ip(bQ:GetChildren()) do
									if m:IsA("Model") and not bP[m] then
										local bR = a5 and a5:GetPlayerFromCharacter(m) ~= nil
										if not bR then
											local bS = m:FindFirstChildOfClass("Humanoid")
											local bT = m:FindFirstChild("HumanoidRootPart")
												or m:FindFirstChildWhichIsA("BasePart")
											if bS and bT and (bN or bS.Health > 0) then
												bP[m] = _T
												_tin(bO, m)
											end
										end
									end
								end
							end
							return bO
						end
						function bu.getPlayerModels(bN, bO)
							local bP = {}
							if not a5 then
								return bP
							end
							local bQ = bf and bf:GetAttribute("Paei")
							local bR = bf and bf.Team
							for _, bS in _ip(a5:GetPlayers()) do
								if bO or bS ~= bf then
									local bT = bu.getCharacter(bS)
									if bT then
										local bU = _F
										if bN and bf then
											if bR ~= nil and bS.Team ~= nil and bS.Team == bR then
												bU = _T
											elseif bQ ~= nil and bS:GetAttribute("Paei") == bQ then
												bU = _T
											end
										end
										if not bU then
											_tin(bP, bT)
										end
									end
								end
							end
							return bP
						end
						function bu.findInstancePath(bN)
							if _tf(bN) == "Instance" then
								return bN, bN.Name
							end
							local bO = _ts(bN or "")
							if bO == "" then
								return nil, ""
							end
							local bP = game
							for bQ in string.gmatch(bO, "[^%./\\]+") do
								if bQ == "game" and bP == game then
								elseif bQ == "workspace" and bP == game then
									bP = bF
								else
									bP = bP and bP:FindFirstChild(bQ) or nil
								end
								if not bP then
									break
								end
							end
							return bP, bO
						end
						function bu.getInstanceBreadcrumb(bN, bO)
							local bP = {}
							local bQ = bN
							while bQ and bQ ~= (bO or game) do
								_tin(bP, 1, bQ.Name)
								bQ = bQ.Parent
							end
							return _tcc(bP, ".")
						end
						function bu.getInstanceClassBreadcrumb(bN, bO)
							local bP = {}
							local bQ = bN
							while bQ and bQ ~= (bO or game) do
								_tin(bP, 1, bQ.Name .. ":" .. bQ.ClassName)
								bQ = bQ.Parent
							end
							return _tcc(bP, "/")
						end
						function bu.isInternalGui(bN)
							if _tf(bN) ~= "Instance" then
								return _F
							end
							if bL and (bN == bL or bN:IsDescendantOf(bL)) then
								return _T
							end
							if aT and aT.ScreenGui and (bN == aT.ScreenGui or bN:IsDescendantOf(aT.ScreenGui)) then
								return _T
							end
							return _F
						end
						function bu.decompileScriptAt(bN)
							local bO, bP = bu.findInstancePath(bN)
							if not bO or not bO:IsA("LuaSourceContainer") then
								return nil, "No script at " .. _ts(bP)
							end
							if bu.isInternalGui(bO) then
								return nil, "No script at " .. _ts(bP)
							end
							if type(bw.decompile) ~= "function" then
								return nil, "Decompiler not available on this executor"
							end
							local ok, bQ = _pc(bw.decompile, bO)
							if not ok or type(bQ) ~= "string" or bQ == "" then
								return nil, "Couldn't read that script"
							end
							return bQ, bO
						end
						function bu.saveDecompiledScript(bN, bO)
							local bP = _ts(bN or os.date("%Y-%m-%d_%H-%M-%S")):gsub("[^%w_%-]", "_")
							local bQ = bD.ScriptsDir .. "/" .. bP .. ".lua"
							local ok = bw.safeWriteFile(bQ, _ts(bO or ""))
							if ok then
								return _T, "Saved it to your workspace: " .. bQ
							end
							return _F, "Couldn't save it"
						end
						function bu.formatDuration(bN)
							local bO = _mx(0, _mf(_tn(bN) or 0))
							if bO < 60 then
								return _ts(bO) .. "s"
							elseif bO < 3600 then
								return _sf("%dm %02ds", _mf(bO / 60), bO % 60)
							end
							return _sf("%dh %02dm", _mf(bO / 3600), _mf((bO % 3600) / 60))
						end
						function bu.fetchPlaceName()
							if bD.PlaceName ~= "" then
								return bD.PlaceName
							end
							if bG then
								local ok, bN = _pc(bG.GetProductInfo, bG, game.PlaceId)
								if ok and type(bN) == "table" and bN.Name then
									bD.PlaceName = _ts(bN.Name)
									return bD.PlaceName
								end
							end
							bD.PlaceName = "Dokkodo"
							return bD.PlaceName
						end
						function bu.captureCleanScreenshot()
							if not bI or type(bI.CaptureScreenshot) ~= "function" then
								return _F, "Screenshots don't work here"
							end
							local bN = {}
							local bO = {}
							if aT and aT.ScreenGui then
								_tin(bO, aT.ScreenGui)
							end
							if aU and aU.Gui then
								_tin(bO, aU.Gui)
							end
							for _, g in _ip(bO) do
								if _tf(g) == "Instance" and g:IsA("LayerCollector") and g.Enabled then
									g.Enabled = _F
									_tin(bN, g)
								end
							end
							local function bP()
								for _, g in _ip(bN) do
									_pc(function()
										g.Enabled = _T
									end)
								end
							end
							local ok, bQ = _pc(function()
								bI:CaptureScreenshot(function()
									bP()
								end)
							end)
							bP()
							if not ok then
								return _F, _ts(bQ or "Screenshot failed")
							end
							return _T
						end
						function bu.parseServerLink(bN)
							local bO = _ts(bN or "")
							local bP = bO:match("gameInstanceId=([%x%-]+)")
							if not bP then
								bP = bO:match("([%x]+%-[%x]+%-[%x]+%-[%x]+%-[%x]+)")
							end
							if not bP then
								return nil, nil, "That isn't a server link"
							end
							local bQ = _tn(bO:match("placeId=(%d+)")) or game.PlaceId
							return bQ, bP, nil
						end
						function bu.saveRejoinSpot()
							local bN = bu.getRoot(bf)
							if not bN then
								return _F
							end
							return bw.writeJsonFile(
								bD.RejoinSpotFile,
								{ place = game.PlaceId, at = os.time(), cf = { bN.CFrame:GetComponents() } }
							)
						end
						function bu.restoreRejoinSpot()
							local bN = bw.readJsonFile(bD.RejoinSpotFile, nil)
							if type(bN) ~= "table" or type(bN.cf) ~= "table" or #bN.cf < 12 then
								return _F
							end
							if bN.place and _tn(bN.place) ~= game.PlaceId then
								return _F
							end
							local bO = bu.getRoot(bf)
							if not bO then
								return _F
							end
							local bP, cf = _pc(_CF.new, table.unpack(bN.cf))
							if bP and _tf(cf) == "CFrame" then
								bO.CFrame = cf
								bw.safeDelFile(bD.RejoinSpotFile)
								return _T
							end
							return _F
						end
						local bN = {}
						bu.Zero = bN
						function bN.cleanup(fn)
							if type(fn) == "function" then
								_tin(bD.ZeroCleanups, fn)
							end
						end
						function bN.make(bO, bP)
							local bQ = _iw(bO)
							if type(bP) == "table" then
								for k, v in _pr(bP) do
									if k ~= "Parent" then
										_pc(function()
											bQ[k] = v
										end)
									end
								end
								if bP.Parent ~= nil then
									_pc(function()
										bQ.Parent = bP.Parent
									end)
								end
							end
							_tin(bD.ZeroInstances, bQ)
							return bQ
						end
						function bN.gui(bO)
							local pg = bf and bf:FindFirstChild("PlayerGui")
							local bP = bL or pg
							local sg = bN.make(
								"ScreenGui",
								{
									Name = _ts(bO or "ZeroRuntimeGui"),
									ResetOnSpawn = _F,
									ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
									Parent = bP,
								}
							)
							return sg
						end
						function bN.tp(bO, bP)
							local bQ = bu.getRoot(bf)
							local bR = bu.getPosition(bO)
							if not bQ or not bR then
								return _F
							end
							local bS = _tf(bP) == "Vector3" and bP or _vn(0, 3, 0)
							bQ.CFrame = _cf(bR + bS) * bQ.CFrame.Rotation
							bQ.AssemblyLinearVelocity = _V3.zero
							return _T
						end
						function bN.glide(bO, bP)
							local bQ = bu.getPosition(bO)
							if not bQ then
								return _F
							end
							if type(aS.travelToCFrame) == "function" then
								local bR = aW.TweenSpeed
								if _tn(bP) then
									aW.TweenSpeed = _tn(bP)
								end
								aS.travelToCFrame(_cf(bQ))
								aW.TweenSpeed = bR
								return _T
							end
							return bN.tp(bQ)
						end
						function bN.prompt(bO)
							return bq.fireProximityPrompt and bq.fireProximityPrompt(bO) or _F
						end
						function bN.loop(fn, bO)
							if type(fn) ~= "function" then
								return nil
							end
							local bP = _T
							local bQ = _tn(bO) or 0.1
							local bR = _tks(function()
								while bP and not S.Unloaded do
									local ok, bS = _pc(fn)
									if not ok and _ts(bS):find("zero script stopped", 1, _T) then
										break
									end
									_tkw(bQ)
								end
							end)
							local bS = {
								stop = function()
									bP = _F
									_pc(task.cancel, bR)
								end,
							}
							_tin(bD.ZeroLoops, bS)
							return bS
						end
						function bN.frame(fn)
							if type(fn) ~= "function" or not a7 then
								return nil
							end
							local bO = a7.RenderStepped:Connect(function(dt)
								if S.Unloaded then
									return
								end
								_pc(fn, dt)
							end)
							by(bO)
							return bO
						end
						function bN.find(bO)
							local q = _slw(_ts(bO or ""))
							if q == "" then
								return {}
							end
							local bP = {}
							if bF then
								for _, bQ in _ip(bF:GetDescendants()) do
									if _sfi(_slw(bQ.Name), q, 1, _T) then
										_tin(bP, bQ)
										if #bP >= 40 then
											break
										end
									end
								end
							end
							return bP
						end
						function bN.look(bO)
							local bP = bu.findInstancePath(bO)
							if not bP then
								return "Nothing at " .. _ts(bO)
							end
							local bQ = {}
							for k, v in _pr(bP:GetAttributes()) do
								_tin(bQ, _sf("%s=%s", _ts(k), _ts(v):sub(1, 40)))
							end
							table.sort(bQ)
							local bR = {}
							for i, bS in _ip(bP:GetChildren()) do
								if i > 12 then
									_tin(bR, _sf("...(+%d)", #bP:GetChildren() - 12))
									break
								end
								_tin(bR, _sf("%s(%s)", bS.Name, bS.ClassName))
							end
							return _sf(
								"%s [%s] | attrs: {%s} | children: [%s]",
								bP:GetFullName(),
								bP.ClassName,
								_tcc(bQ, ", "),
								_tcc(bR, ", ")
							)
						end
						function bN.esp(bO, bP)
							if _tf(bO) ~= "Instance" then
								return nil
							end
							local bQ = type(bP) == "table" and bP or {}
							local bR = _tf(bQ.color) == "Color3" and bQ.color or _cr(255, 80, 80)
							local bS = _ts(bQ.text or bO.Name)
							local bT = bO:IsA("Model")
									and (bO:FindFirstChild("HumanoidRootPart") or bO:FindFirstChildWhichIsA("BasePart") or bO)
								or bO
							local hl = _iw("Highlight")
							hl.Name = "_ZeroRuntimeESP_HL"
							hl.FillColor = bR
							hl.OutlineColor = bR
							hl.FillTransparency = 0.65
							hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
							hl.Adornee = bO
							hl.Parent = bO
							local bb = _iw("BillboardGui")
							bb.Name = "_ZeroRuntimeESP_BB"
							bb.AlwaysOnTop = _T
							bb.Size = _uo(170, 44)
							bb.StudsOffsetWorldSpace = _vn(0, 3, 0)
							bb.Adornee = bT
							bb.Parent = bT
							local bU = _iw("TextLabel")
							bU.Size = _us(1, 1)
							bU.BackgroundTransparency = 1
							bU.TextStrokeTransparency = 0.35
							bU.Font = Enum.Font.Code
							bU.TextSize = 13
							bU.TextColor3 = bR
							bU.Text = bS
							bU.Parent = bb
							local bV = { Highlight = hl, Billboard = bb, Label = bU, Target = bO }
							bD.ZeroESPEntries[bO] = bV
							return bV
						end
						function bN.clearAll()
							for _, h in _ip(bD.ZeroLoops) do
								if type(h.stop) == "function" then
									_pc(h.stop)
								end
							end
							table.clear(bD.ZeroLoops)
							for _, fn in _ip(bD.ZeroCleanups) do
								_pc(fn)
							end
							table.clear(bD.ZeroCleanups)
							for _, bO in _ip(bD.ZeroInstances) do
								if _tf(bO) == "Instance" then
									_pc(bO.Destroy, bO)
								end
							end
							table.clear(bD.ZeroInstances)
							for k, bO in _pr(bD.ZeroESPEntries) do
								if bO.Highlight then
									_pc(bO.Highlight.Destroy, bO.Highlight)
								end
								if bO.Billboard then
									_pc(bO.Billboard.Destroy, bO.Billboard)
								end
								bD.ZeroESPEntries[k] = nil
							end
						end
						function bu.parseAssistantTags(bO)
							local bP = {
								find = function(bQ)
									local bR = bN.find(bQ)
									local bS = {}
									for i = 1, _mn(#bR, 10) do
										_tin(bS, bR[i]:GetFullName())
									end
									return _tcc(bS, ", ")
								end,
								look = function(bQ)
									return bN.look(bQ)
								end,
							}
							local bQ = {}
							local bR = {}
							for bS, bT in _ts(bO or ""):gmatch("%[%[%s*(%a+)%s*:?%s*(.-)%s*%]%]") do
								local bU = bP[_slw(bS)]
								if bU and #bQ < 3 then
									local ok, bV = _pc(bU, bT)
									if ok and bV then
										_tin(bQ, _sf("[%s] %s", bS, _ts(bV)))
										_tin(bR, bT ~= "" and (bS .. ":" .. bT) or bS)
									end
								end
							end
							if #bQ == 0 then
								return nil, nil
							end
							return _tcc(bQ, "\n"), _tcc(bR, ", ")
						end
						if bf then
							local bO, bP = _pc(function()
								return bf.Chatted
							end)
							if bO and bP and type(bP.Connect) == "function" then
								by(bP:Connect(function(bQ)
									if S.Unloaded or type(bQ) ~= "string" then
										return
									end
									local bR = _slw(bQ)
									if bR == "/rejoin" then
										if ba then
											_pc(ba.TeleportToPlaceInstance, ba, game.PlaceId, game.JobId, bf)
										end
									elseif bR == "/savespot" then
										if bu.saveRejoinSpot() then
											bw.notify("Saved", "Rejoin spot saved", 2, "Info")
										end
									end
								end))
							end
						end
					end
					do
						local bF = 200
						local bG = {}
						local bH = _F
						local bI = {}
						local bJ = {}
						bq.Cache = bI
						bq.CommCache = bJ
						local function bK(bL, bM, bN)
							if not bH then
								return
							end
							local bO = {}
							if type(bN) == "table" then
								local bP = _mn(bN.n or #bN, 4)
								for i = 1, bP do
									_tin(bO, _ts(bN[i]))
								end
							end
							_tin(
								bG,
								{
									time = bw.now(),
									channel = _ts(bL),
									name = _ts(bM),
									argCount = type(bN) == "table" and (bN.n or #bN) or 0,
									preview = _tcc(bO, ", "),
								}
							)
							if #bG > bF then
								_trm(bG, 1)
							end
						end
						function bq.setLogEnabled(bL)
							bH = bL == _T
						end
						function bq.isLogEnabled()
							return bH
						end
						function bq.getTrafficLog()
							return bG
						end
						function bq.clearTrafficLog()
							table.clear(bG)
						end
						function bq.getCommunicationFolder()
							if not a6 then
								return nil
							end
							local bL = bJ._Folder
							if bL and bL.Parent then
								return bL
							end
							local bM = a6:FindFirstChild("Communication")
							if bM then
								bJ._Folder = bM
							end
							return bM
						end
						function bq.getRemotesFolder()
							if not a6 then
								return nil
							end
							local bL = bI._Folder
							if bL and bL.Parent then
								return bL
							end
							local bM = a6:FindFirstChild("Remotes")
								or a6:FindFirstChild("Events")
								or bq.getCommunicationFolder()
							if bM then
								bI._Folder = bM
							end
							return bM
						end
						function bq.getCommChannel(bL)
							if type(bL) ~= "string" or bL == "" then
								return nil
							end
							local bM = bJ[bL]
							if bM and bM.Parent then
								return bM
							end
							local bN = bq.getCommunicationFolder()
							if bN then
								local bO = bN:FindFirstChild(bL) or bN:FindFirstChild(bL, _T)
								if
									bO
									and (
										bO:IsA("RemoteEvent")
										or bO:IsA("RemoteFunction")
										or bO:IsA("UnreliableRemoteEvent")
									)
								then
									bJ[bL] = bO
									return bO
								end
							end
							local bO = a6 and a6:FindFirstChild("Remotes")
							if bO then
								local bP = bO:FindFirstChild(bL, _T)
								if
									bP
									and (
										bP:IsA("RemoteEvent")
										or bP:IsA("RemoteFunction")
										or bP:IsA("UnreliableRemoteEvent")
									)
								then
									bJ[bL] = bP
									return bP
								end
							end
							return nil
						end
						function bq.getKisucRemote()
							return bq.getCommChannel("Kisuc")
						end
						function bq.getAbilitiesRemote()
							return bq.getCommChannel("Abilities")
						end
						function bq.getCharacterRemote()
							return bq.getCommChannel("Character")
						end
						function bq.getInputRemote()
							return bq.getCommChannel("Input")
						end
						function bq.getToolsRemote()
							return bq.getCommChannel("Tools")
						end
						function bq.resolveNamedRemote(bL)
							if type(bL) ~= "string" or bL == "" then
								return nil
							end
							local bM = bI[bL]
							if bM and bM.Parent then
								return bM
							end
							local bN = bq.getCommChannel(bL)
							if bN then
								bI[bL] = bN
								return bN
							end
							if not a6 then
								return nil
							end
							local bO = a6:FindFirstChild("Remotes")
							if bO then
								local bP = bO:FindFirstChild(bL, _T)
								if
									bP
									and (
										bP:IsA("RemoteEvent")
										or bP:IsA("RemoteFunction")
										or bP:IsA("UnreliableRemoteEvent")
									)
								then
									bI[bL] = bP
									return bP
								end
							end
							local bP = a6:FindFirstChild(bL, _T)
							if
								bP
								and (
									bP:IsA("RemoteEvent")
									or bP:IsA("RemoteFunction")
									or bP:IsA("UnreliableRemoteEvent")
								)
							then
								bI[bL] = bP
								return bP
							end
							return nil
						end
						function bq.refreshAllChannels()
							table.clear(bJ)
							table.clear(bI)
							local bL = {}
							for _, bM in _ip({ "Input", "Abilities", "Kisuc", "Character", "Tools" }) do
								local bN = bq.getCommChannel(bM)
								bL[bM] = bN ~= nil
							end
							bL.Travel = bq.resolveNamedRemote("Travel") ~= nil
							bL.Areas = (
								a6
								and a6:FindFirstChild("Remotes")
								and a6.Remotes:FindFirstChild("Areas") ~= nil
							) or _F
							return bL
						end
						function bq.getSnapshot()
							local bL = {}
							for _, bM in _ip({
								"Input",
								"Abilities",
								"Kisuc",
								"Character",
								"Tools",
								"Travel",
								"Communication",
								"Combat",
								"Main",
							}) do
								local bN = bq.resolveNamedRemote(bM)
								if bN then
									_tin(bL, { name = bM, className = bN.ClassName, path = bN:GetFullName() })
								end
							end
							return bL
						end
						local function bL(bM, bN, bO)
							if not bM or not bM.Parent then
								return _F, nil
							end
							if bM:IsA("RemoteEvent") or bM:IsA("UnreliableRemoteEvent") then
								local ok, bP = aZ(bN, bM.FireServer, bM, table.unpack(bO, 1, bO.n))
								return ok == _T, bP
							elseif bM:IsA("RemoteFunction") then
								local ok, bP = aZ(bN, bM.InvokeServer, bM, table.unpack(bO, 1, bO.n))
								return ok == _T, bP
							end
							return _F, nil
						end
						function bq.fireChannel(bM, ...)
							local bN = table.pack(...)
							bK("Comm:" .. _ts(bM), _ts(bN[1] or ""), bN)
							local bO = bq.getCommChannel(bM)
							if bO then
								return bL(bO, "Comm:" .. _ts(bM), bN)
							end
							return _F, nil
						end
						function bq.fireInput(...)
							return bq.fireChannel("Input", ...)
						end
						function bq.fireAbilities(...)
							return bq.fireChannel("Abilities", ...)
						end
						function bq.fireKisuc(...)
							return bq.fireChannel("Kisuc", ...)
						end
						function bq.fireCharacter(...)
							return bq.fireChannel("Character", ...)
						end
						function bq.fireTools(...)
							return bq.fireChannel("Tools", ...)
						end
						function bq.fireNamed(bM, ...)
							local bN = table.pack(...)
							bK("Named", _ts(bM), bN)
							local bO = bq.resolveNamedRemote(bM)
							if bO then
								return bL(bO, "Remote:" .. _ts(bM), bN)
							end
							return _F, nil
						end
						function bq.firePrimary(...)
							local bM = table.pack(...)
							bK("Primary", _ts(bM[1] or ""), bM)
							local bN = a6 and a6:FindFirstChild("Remotes")
							if bN then
								for _, bO in _ip({ "Communication", "Combat", "Main" }) do
									local bP = bN:FindFirstChild(bO)
									if bP and (bP:IsA("RemoteEvent") or bP:IsA("UnreliableRemoteEvent")) then
										local ok = bL(bP, "Primary:" .. bO, bM)
										if ok then
											return _T
										end
									end
								end
							end
							local bO = bq.getInputRemote()
							if bO then
								local ok = bL(bO, "Comm:Input", bM)
								if ok then
									return _T
								end
							end
							return bq.fireNamed("Communication", table.unpack(bM, 1, bM.n))
						end
						function bq.fireM1(bM)
							local bN = bM ~= _F
							local bO = bq.fireInput("MouseButton1", bN)
							if not bO then
								bO = bq.firePrimary("MouseButton1", bN)
							end
							return bO
						end
						function bq.fireM2(bM)
							local bN = bM ~= _F
							local bO = bq.fireInput("MouseButton2", bN)
							if not bO then
								bO = bq.firePrimary("MouseButton2", bN)
							end
							return bO
						end
						function bq.fireCritical()
							local bM = bq.fireAbilities("Critical")
							local bN = bq.fireInput("MouseButton2", _T)
							if not bM and not bN then
								return bq.firePrimary("Critical")
							end
							return bM or bN
						end
						function bq.fireGuardStart(bM)
							local bN = bM == _T
							local bO = bq.fireInput("Guard", "Start", bN)
							if not bO then
								bO = bq.firePrimary("Guard", "Start", bN)
							end
							return bO
						end
						function bq.fireGuardStop()
							local bM = bq.fireInput("Guard", "Stop")
							if not bM then
								bM = bq.firePrimary("Guard", "Stop")
							end
							return bM
						end
						function bq.fireDash(bM, bN)
							local bO = bM or "Front"
							local bP = bN == _T
							local bQ = bq.fireInput("Dash", "Initiate", bO, bP)
							if not bQ then
								bQ = bq.firePrimary("Dash", "Initiate", bO, bP)
							end
							return bQ
						end
						function bq.fireEquip(bM)
							local bN = _ts(bM or "")
							if bN == "" then
								return _F
							end
							local bO = bq.fireTools("Equip", bN)
							if not bO then
								bO = bq.firePrimary("Equip", bN)
							end
							return bO
						end
						function bq.fireAbilityKey(bM, bN)
							local bO = _ts(bM or "")
							if bO == "" then
								return _F
							end
							local bP = bq.fireAbilities(bO, bN)
							if not bP then
								bP = bq.fireInput(bO, _T)
							end
							return bP
						end
						function bq.fireLandedState(bM, bN)
							local bO = { Previous = _tn(bM) or 0, Current = _tn(bN) or 0 }
							local bP = bq.fireKisuc("Humanoid.StateChanged", nil, "Landed", bO)
							if not bP then
								bP = bq.fireNamed("Humanoid.StateChanged", nil, "Landed", bO)
							end
							return bP
						end
						local bM = bu.Workspace or workspace
						function bq.fireDexUpdate(bN)
							local bO = bM and bM.CurrentCamera
							local cf = bN or (bO and (bO.CFrame + bO.CFrame.LookVector * 60))
							if not cf then
								return _F
							end
							return bq.fireKisuc("Update", { Dex = cf })
						end
						function bq.fireTravel(bN, bO)
							local bP = {
								Area = _ts(bN or aW.TravelArea or "Soul Society"),
								Destination = _ts(bO or aW.TravelDest or "Entrance"),
							}
							bK("Travel", bP.Area .. " -> " .. bP.Destination, { bP, n = 1 })
							local ok = bq.fireNamed("Travel", bP)
							if not ok then
								ok = bq.fireCharacter("Travel", bP)
							end
							return ok
						end
						function bq.fireTouchPart(bN)
							if _tf(bN) ~= "Instance" then
								return _F
							end
							local bO = bu.getRoot(bf)
							local bP = bN:IsA("BasePart") and bN or bN:FindFirstChildWhichIsA("BasePart", _T)
							if not bO or not bP then
								return _F
							end
							if type(bw.firetouchinterest) ~= "function" then
								return _F
							end
							local bQ = _pc(bw.firetouchinterest, bO, bP, 0)
							_tkw()
							local bR = _pc(bw.firetouchinterest, bO, bP, 1)
							return bQ or bR
						end
						function bq.fireProximityPrompt(bN)
							if _tf(bN) ~= "Instance" then
								return _F
							end
							local bO = bN:IsA("ProximityPrompt") and bN
								or bN:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not bO then
								return _F
							end
							if type(bw.fireproximityprompt) == "function" then
								local ok = _pc(bw.fireproximityprompt, bO)
								if ok then
									return _T
								end
							end
							return _F
						end
						function bq.fireClickDetector(bN)
							if _tf(bN) ~= "Instance" then
								return _F
							end
							local cd = bN:IsA("ClickDetector") and bN or bN:FindFirstChildWhichIsA("ClickDetector", _T)
							if not cd then
								return _F
							end
							if type(bw.fireclickdetector) == "function" then
								local ok = _pc(bw.fireclickdetector, cd)
								if ok then
									return _T
								end
							end
							return _F
						end
						function bq.getAreasList()
							local bN = {}
							local bO = {}
							local bP = bM and bM:FindFirstChild("Areas")
							if bP then
								for _, bQ in _ip(bP:GetChildren()) do
									if not bO[bQ.Name] then
										bO[bQ.Name] = _T
										_tin(bN, bQ.Name)
									end
								end
							end
							local bQ = a6 and a6:FindFirstChild("Remotes")
							local bR = bQ and bQ:FindFirstChild("Areas")
							if bR then
								for k in _pr(bR:GetAttributes()) do
									if not bO[k] then
										bO[k] = _T
										_tin(bN, k)
									end
								end
								for _, c in _ip(bR:GetChildren()) do
									if not bO[c.Name] then
										bO[c.Name] = _T
										_tin(bN, c.Name)
									end
								end
							end
							for _, bS in _ip(aS.DEFAULT_AREAS or {}) do
								if not bO[bS] then
									bO[bS] = _T
									_tin(bN, bS)
								end
							end
							table.sort(bN)
							return bN
						end
					end
					do
						local bF = {
							"kick",
							"ban",
							"anticheat",
							"anti_cheat",
							"cheat",
							"exploit",
							"tamper",
							"violation",
							"integrity",
							"security",
							"flagplayer",
							"logban",
							"staffkick",
							"detected",
						}
						local function bG(bH)
							if type(bH) ~= "string" then
								return _F
							end
							local bI = _slw(bH)
							for _, bJ in _ip(bF) do
								if _sfi(bI, bJ, 1, _T) then
									return _T
								end
							end
							return _F
						end
						bs.isSuspiciousBanName = bG
						function bs.addSendTap(bH, fn)
							if type(bH) ~= "string" or type(fn) ~= "function" then
								return _F
							end
							bB.SendTaps[bH] = fn
							return _T
						end
						function bs.removeSendTap(bH)
							bB.SendTaps[bH] = nil
						end
						function bs.installNamecallHook()
							if bB.NamecallHooked then
								return _T
							end
							if type(bw.hookmetamethod) ~= "function" or type(bw.getnamecallmethod) ~= "function" then
								bE("hookmetamethod/getnamecallmethod unavailable")
								return _F
							end
							local bH = bw.getnamecallmethod
							local bI = bw.checkcaller
							local bJ = bw.newcclosure
							local bK = nil
							local bL, bM = _pc(
								bw.hookmetamethod,
								game,
								"__namecall",
								bJ(function(self, ...)
									local bN = _F
									if type(bI) == "function" then
										local bO, bP = _pc(bI)
										if bO and bP == _T then
											bN = _T
										end
									end
									local bO = ""
									local bP, bQ = _pc(bH)
									if bP and type(bQ) == "string" then
										bO = bQ
									end
									local bR = _slw(bO)
									if not bN then
										if bR == "kick" and self == bf and a0("AntiKick", _F) then
											bB.BlockedKicks += 1
											bE("Blocked LocalPlayer:Kick() via __namecall")
											return nil
										end
										if bR == "fireserver" or bR == "invokeserver" then
											local bS = _sl(1, ...)
											if a0("AntiKick", _F) then
												if _tf(self) == "Instance" and bG(self.Name) then
													bB.BlockedKicks += 1
													bE("Blocked suspicious remote: " .. self.Name)
													return nil
												end
												if type(bS) == "string" and bG(bS) then
													bB.BlockedKicks += 1
													bE("Blocked suspicious signal arg: " .. bS)
													return nil
												end
											end
											if a0("NoFallDmg", _F) then
												if bS == "Humanoid.StateChanged" then
													local bT = _sl(3, ...)
													if bT == "Freefall" or bT == "Landed" then
														local bU = _sl(4, ...)
														if
															type(bU) == "table"
															and _tn(bU.Previous)
															and _tn(bU.Previous) < -50
														then
															bB.BlockedFallSignals += 1
															return bK(
																self,
																"Humanoid.StateChanged",
																nil,
																"Landed",
																{ Previous = 0, Current = 0 }
															)
														end
													end
												elseif
													type(bS) == "string"
													and (_sfi(_slw(bS), "falldamage", 1, _T) or bS == "FallDmg")
												then
													bB.BlockedFallSignals += 1
													return nil
												end
											end
											if bB.SpyEnabled then
												for _, bT in _pr(bB.SendTaps) do
													_pc(bT, self, bO, ...)
												end
											end
										end
									end
									return bK(self, ...)
								end)
							)
							if bL and type(bM) == "function" then
								bK = bM
								bB.Originals.Namecall = bM
								bB.NamecallHooked = _T
								bB.Installed.Namecall = _T
								aW.HookInstalled = _T
								bE("Master __namecall hook installed")
								return _T
							end
							return _F
						end
						function bs.setAntiKick(bH)
							aW.AntiKick = bH == _T
							if bH then
								bs.installNamecallHook()
								bs.installLogGuard()
							end
						end
						local bH = _rg(_G, "newproxy")
						local bI = type(bH) == "function" and bH(_F) or {}
						local bJ = type(bH) == "function" and bH(_F) or {}
						function bs.registerModule(bK, bL)
							if bK == nil then
								return _F
							end
							bB.RegisteredModules[bK] = _T
							bB.ModuleCache[bK] = bL == nil and bI or bL
							return _T
						end
						function bs.unregisterModule(bK)
							bB.RegisteredModules[bK] = nil
							bB.ModuleCache[bK] = nil
						end
						function bs.getRegisteredModule(bK)
							local bL = bB.ModuleCache[bK]
							if bL == bI or bL == bJ then
								return nil
							end
							return bL
						end
						function bs.safeRequire(bK, bL)
							if _tf(bK) ~= "Instance" or not bK:IsA("ModuleScript") then
								return nil
							end
							local bM = bB.ModuleCache[bK]
							if bM ~= nil then
								if bM == bI or bM == bJ then
									return nil
								end
								return bM
							end
							local bN = nil
							if
								bL
								and type(bw.getthreadidentity) == "function"
								and type(bw.setthreadidentity) == "function"
							then
								local bO, bP = _pc(bw.getthreadidentity)
								if bO and type(bP) == "number" then
									bN = bP
									_pc(bw.setthreadidentity, 2)
								end
							end
							bB.ModuleCache[bK] = bJ
							local bO = bB.Originals.Require or _rg(_G, "require") or require
							local ok, bP = _pc(bO, bK)
							if bN ~= nil and type(bw.setthreadidentity) == "function" then
								_pc(bw.setthreadidentity, bN)
							end
							if ok then
								bB.ModuleCache[bK] = bP == nil and bI or bP
								return bP
							end
							bB.ModuleCache[bK] = bI
							return nil
						end
						function bs.installRequireHook()
							if bB.RequireHooked then
								return _T
							end
							if type(bw.hookfunction) ~= "function" then
								return _F
							end
							local bK = _rg(_G, "require") or require
							if type(bK) ~= "function" then
								return _F
							end
							local bL = nil
							local bM = bw.newcclosure
							local ok, bN = _pc(
								bw.hookfunction,
								bK,
								bM(function(bO)
									local bP = bB.ModuleCache[bO]
									if bP ~= nil then
										if bP == bI or bP == bJ then
											return nil
										end
										return bP
									end
									if bB.RegisteredModules[bO] then
										bB.ModuleCache[bO] = bI
										local bQ = type(bO) == "string" and ('"' .. bO .. '"') or _ts(bO)
										error("Tried to require " .. bQ .. ", but no such module has been registered")
									end
									if bL then
										return bL(bO)
									end
									return nil
								end)
							)
							if ok and type(bN) == "function" then
								bL = bN
								bB.Originals.Require = bN
								bB.RequireHooked = _T
								bB.Installed.Require = _T
								bE("Hooked require module registry")
								return _T
							end
							return _F
						end
						function bs.hookTargetFunction(bK, bL, bM)
							if
								type(bw.hookfunction) ~= "function"
								or type(bL) ~= "function"
								or type(bM) ~= "function"
							then
								return _F
							end
							if bB.PatchedFunctions[bL] then
								return _T
							end
							local bN = nil
							local bO = bM(function(...)
								if bN then
									return bN(...)
								end
								return nil
							end)
							local ok, bP = _pc(bw.hookfunction, bL, bw.newcclosure(bO))
							if ok and type(bP) == "function" then
								bN = bP
								bB.PatchedFunctions[bL] = { tag = _ts(bK), original = bP }
								bE("Hooked function: " .. _ts(bK))
								return _T
							end
							return _F
						end
						function bs.restoreAllHookedFunctions()
							if type(bw.restorefunction) == "function" then
								for fn, bK in _pr(bB.PatchedFunctions) do
									_pc(bw.restorefunction, fn)
									bB.PatchedFunctions[fn] = nil
									bE("Restored hooked function: " .. _ts(bK.tag))
								end
								if bB.RequireHooked then
									local bK = _rg(_G, "require") or require
									if type(bK) == "function" then
										_pc(bw.restorefunction, bK)
									end
									bB.RequireHooked = _F
								end
							else
								table.clear(bB.PatchedFunctions)
							end
						end
					end
					do
						local bF = bu.LogService
						local bG = bu.GuiService
						local function bH(bI, bJ, bK)
							if type(bI) ~= "table" then
								return _F
							end
							local bL, bM = _pc(rawget, bI, bJ)
							if not bL or bM == nil then
								return _F
							end
							local bN = bB.PatchedTables[bI]
							if not bN then
								bN = {}
								bB.PatchedTables[bI] = bN
							end
							if bN[bJ] == nil then
								bN[bJ] = bM
							end
							local bO = _pc(rawset, bI, bJ, bK)
							return bO == _T
						end
						function bs.restorePatchedTables()
							for bI, bJ in _pr(bB.PatchedTables) do
								if type(bI) == "table" and type(bJ) == "table" then
									for k, bK in _pr(bJ) do
										_pc(rawset, bI, k, bK)
									end
								end
							end
							table.clear(bB.PatchedTables)
						end
						function bs.scanCombatTables()
							local bI = { dash = {}, combat = {}, stamina = {} }
							if type(bw.getgc) ~= "function" then
								return bI
							end
							local bJ, bK = _pc(bw.getgc, _T)
							if not bJ or type(bK) ~= "table" then
								return bI
							end
							for _, bL in _ip(bK) do
								if type(bL) == "table" then
									local bM, bN = _pc(rawget, bL, "DashCooldown")
									if bM and type(bN) == "number" then
										_tin(bI.dash, bL)
									end
									local bO, bP = _pc(rawget, bL, "Stamina")
									local bQ, bR = _pc(rawget, bL, "MaxStamina")
									if bO and type(bP) == "number" and bQ and type(bR) == "number" then
										_tin(bI.stamina, bL)
									end
									local bS, bT = _pc(rawget, bL, "SwingSpeed")
									local bU, bV = _pc(rawget, bL, "Reiatsu")
									if (bS and type(bT) == "number") or (bU and type(bV) == "number") then
										_tin(bI.combat, bL)
									end
								end
							end
							return bI
						end
						function bs.applyNoDashCooldown(bI)
							aW.NoDashCooldown = bI == _T
							if bf then
								_pc(bf.SetAttribute, bf, "NoDashCooldown", bI == _T)
							end
							local bJ = bu.getCharacter(bf)
							if bJ and bI then
								for _, bK in _ip({ "DashCooldown", "DashCD", "FlashstepCD" }) do
									local bL = bJ:GetAttribute(bK)
									if bL ~= nil then
										bJ:SetAttribute(bK, _F)
									end
									local bM = bJ:FindFirstChild(bK)
									if bM and bM:IsA("BoolValue") then
										bM.Value = _F
									end
								end
							end
							if type(bw.getgc) == "function" then
								local bK = bs.scanCombatTables()
								if bI then
									for _, bL in _ip(bK.dash) do
										bH(bL, "DashCooldown", 0)
									end
								else
									for _, bL in _ip(bK.dash) do
										local bM = bB.PatchedTables[bL]
										if bM and bM.DashCooldown ~= nil then
											_pc(rawset, bL, "DashCooldown", bM.DashCooldown)
											bM.DashCooldown = nil
										end
									end
								end
							end
						end
						function bs.scanGCClosuresByName(bI)
							local bJ = {}
							if type(bw.getgc) ~= "function" or type(bw.getinfo) ~= "function" then
								return bJ
							end
							local bK = {}
							for _, n in _ip(bI) do
								bK[n] = _T
							end
							local bL, bM = _pc(bw.getgc, _F)
							if not bL or type(bM) ~= "table" then
								return bJ
							end
							for _, bN in _ip(bM) do
								if type(bN) == "function" then
									local bO = _T
									if type(bw.islclosure) == "function" then
										local bP, bQ = _pc(bw.islclosure, bN)
										bO = bP and bQ == _T
									end
									if bO then
										local bP, bQ = _pc(bw.getinfo, bN)
										if bP and type(bQ) == "table" and bQ.name and bK[bQ.name] then
											bJ[bQ.name] = bJ[bQ.name] or {}
											_tin(bJ[bQ.name], bN)
										end
									end
								end
							end
							return bJ
						end
						function bs.disableSignalConnections(bI, bJ)
							local bK = 0
							if not bI or type(bw.getconnections) ~= "function" then
								return bK
							end
							local bL, bM = _pc(bw.getconnections, bI)
							if not bL or type(bM) ~= "table" then
								return bK
							end
							for _, bN in _ip(bM) do
								local bO = _F
								if type(bJ) == "function" then
									local bP, bQ = _pc(bJ, bN)
									if bP and bQ == _T then
										bO = _T
									end
								end
								if not bO and (type(bN) == "table" or _tf(bN) == "userdata") then
									_pc(function()
										if type(bN.Disable) == "function" then
											bN:Disable()
											_tin(bB.DisabledConnections, bN)
											bK += 1
										end
									end)
								end
							end
							return bK
						end
						function bs.restoreDisabledConnections()
							for _, bI in _ip(bB.DisabledConnections) do
								_pc(function()
									if type(bI.Enable) == "function" then
										bI:Enable()
									end
								end)
							end
							table.clear(bB.DisabledConnections)
						end
						function bs.installLogGuard()
							if bB.Installed.LogGuard then
								return _T
							end
							if not bF then
								return _F
							end
							local bI, bJ = _pc(function()
								return bF.MessageOut
							end)
							if not bI or not bJ then
								return _F
							end
							local bK = bs.disableSignalConnections(bJ, function(bL)
								local fn = bL and bL.Function
								if type(fn) == "function" and type(bw.getinfo) == "function" then
									local bM, bN = _pc(bw.getinfo, fn)
									if bM and type(bN) == "table" then
										local bO = _ts(bN.source or bN.short_src or "")
										if _sfi(bO, "KatalystHub", 1, _T) then
											return _T
										end
									end
								end
								return _F
							end)
							bB.Installed.LogGuard = _T
							if bK > 0 then
								bE("Disabled " .. _ts(bK) .. " LogService.MessageOut listener(s)")
							end
							return _T
						end
						function bs.installAntiAFK(bI)
							aW.AntiAfk = bI == _T
							a4("AntiAfkExt")
							if not bI then
								return
							end
							if bf then
								local bJ, bK = _pc(function()
									return bf.Idled
								end)
								if bJ and bK then
									bs.disableSignalConnections(bK)
									aX.AntiAfkExt = bK:Connect(function()
										if S.Unloaded or not aW.AntiAfk then
											return
										end
										if bd then
											_pc(function()
												bd:CaptureController()
												bd:ClickButton2(_v2(0, 0))
											end)
										end
									end)
								end
							end
						end
						function bs.installGuiErrorWatcher()
							if bB.Installed.GuiErrorWatcher then
								return _T
							end
							if not bG then
								return _F
							end
							local bI, bJ = _pc(function()
								return bG.ErrorMessageChanged
							end)
							if bI and bJ and type(bJ.Connect) == "function" then
								by(bJ:Connect(function()
									if S.Unloaded or not a0("AutoRejoin", _F) then
										return
									end
									local bK, bL = _pc(bG.GetErrorCode, bG)
									if bK and bL and bL ~= Enum.ConnectionError.OK then
										bu.saveRejoinSpot()
										_tkd(1.5, function()
											if not S.Unloaded and ba and bf then
												_pc(ba.TeleportToPlaceInstance, ba, game.PlaceId, game.JobId, bf)
											end
										end)
									end
								end))
								bB.Installed.GuiErrorWatcher = _T
								return _T
							end
							return _F
						end
						local bI = { "Stun", "Stunned", "Slow", "Slowed", "BlockBroken", "Ragdoll", "Knocked" }
						function bs.applyCombatStatusBypasses()
							local bJ = bu.getCharacter(bf)
							local bK = bu.getHumanoid(bf)
							if not bJ or not bK or bK.Health <= 0 then
								return
							end
							local bL = a0("NoSlow", aW.NoSlow == _T)
							local bM = a0("AntiStun", aW.AntiStun == _T)
							if bL or bM then
								if bK.PlatformStand and not aW.FlyEnabled then
									bK.PlatformStand = _F
								end
								local bN = a0("Speedhack", aW.Speedhack == _T) and (_tn(a0("SpeedhackSpeed", 40)) or 40)
									or 16
								if bK.WalkSpeed < bN then
									bK.WalkSpeed = bN
								end
								for _, bO in _ip(bI) do
									if bM or bO == "Slow" or bO == "Slowed" then
										if bJ:GetAttribute(bO) == _T then
											bJ:SetAttribute(bO, _F)
										end
										local bP = bJ:FindFirstChild(bO)
										if bP and bP:IsA("BoolValue") and bP.Value then
											bP.Value = _F
										end
									end
								end
								if bM then
									local st = bK:GetState()
									if
										st == Enum.HumanoidStateType.FallingDown
										or st == Enum.HumanoidStateType.Ragdoll
										or st == Enum.HumanoidStateType.PlatformStanding
									then
										_pc(bK.ChangeState, bK, Enum.HumanoidStateType.Running)
									end
								end
							end
							if a0("NoFallDmg", aW.NoFallDmg == _T) then
								local bN = bu.getRoot(bf)
								if bN and bN.AssemblyLinearVelocity.Y < -65 then
									bq.fireLandedState(0, 0)
								end
							end
							if a0("NoDashCooldown", aW.NoDashCooldown == _T) then
								bs.applyNoDashCooldown(_T)
							end
						end
						function bs.applyAnimationControls()
							local bJ = bu.getHumanoid(bf)
							if not bJ then
								return
							end
							local bK = a0("NoAnims", aW.NoAnims == _T)
							local bL = a0("AnimSpeed", aW.AnimSpeedEnabled == _T)
							if not bK and not bL then
								return
							end
							local bM = bJ:FindFirstChildOfClass("Animator")
							if not bM then
								return
							end
							local bN = _tn(a0("AnimSpeedSlider", aW.AnimSpeed or 1.0)) or 1.0
							for _, bO in _ip(bM:GetPlayingAnimationTracks()) do
								if bK then
									_pc(bO.Stop, bO, 0)
								elseif bL then
									_pc(bO.AdjustSpeed, bO, bN)
								end
							end
						end
					end
					do
						local function bF()
							local rk = bw.resolveExec("raknet")
							if type(rk) == "table" then
								return rk
							end
							return nil
						end
						function bs.flushFakeLagQueue(bG)
							local rk = bF()
							if #bB.RaknetQueue == 0 then
								return 0
							end
							local bH = tick()
							local bI = 0
							local bJ = 1
							while bJ <= #bB.RaknetQueue do
								local bK = bB.RaknetQueue[bJ]
								if bG or bH >= (bK.sendAt or 0) then
									_trm(bB.RaknetQueue, bJ)
									if rk then
										local bL = rk.send or rk.send_raw or rk.send_buffer
										if type(bL) == "function" and bK.buf ~= nil then
											_pc(bL, bK.buf, bK.pri, bK.rel, bK.ord)
										end
									end
									bI += 1
								else
									bJ += 1
								end
							end
							return bI
						end
						function bs.setFakeLag(bG)
							local rk = bF()
							local bH = bw.resolveExec("shared")
							local bI = type(bH) == "table" and bH or {}
							if bG then
								if not rk or type(rk.add_send_hook) ~= "function" then
									aW.FakeLag = _F
									bw.safeSetOption("FakeLag", _F)
									bw.notify("Fake Lag", "raknet not available on this executor", 3, "Warning")
									return _F
								end
								if bI._zh_fakelag then
									_pc(function()
										if type(rk.remove_send_hook) == "function" then
											rk.remove_send_hook(bI._zh_fakelag)
										end
									end)
									bI._zh_fakelag = nil
								end
								local bJ = function(bK)
									if S.Unloaded or not aW.FakeLag then
										return
									end
									local bL = _tn(a0("FakeLagMs", aW.FakeLagMs or 200)) or 200
									if type(bK) == "table" or _tf(bK) == "userdata" then
										_tin(
											bB.RaknetQueue,
											{
												buf = bK.AsBuffer,
												pri = bK.Priority,
												rel = bK.Reliability,
												ord = bK.OrderingChannel,
												sendAt = tick() + (bL / 1000),
											}
										)
										if type(bK.Block) == "function" then
											_pc(bK.Block, bK)
										end
									end
								end
								local ok, bK = _pc(rk.add_send_hook, bJ)
								if ok then
									bI._zh_fakelag = bK or bJ
									aW.FakeLag = _T
									bB.FakeLagActive = _T
									bE("FakeLag enabled (" .. _ts(a0("FakeLagMs", aW.FakeLagMs or 200)) .. "ms)")
									return _T
								end
								return _F
							else
								aW.FakeLag = _F
								bB.FakeLagActive = _F
								if bI._zh_fakelag and rk and type(rk.remove_send_hook) == "function" then
									_pc(rk.remove_send_hook, bI._zh_fakelag)
								end
								bI._zh_fakelag = nil
								bs.flushFakeLagQueue(_T)
								return _T
							end
						end
						function bs.setRaknetDesync(bG)
							local rk = bF()
							local bH = bw.resolveExec("shared")
							local bI = type(bH) == "table" and bH or {}
							if bG then
								if not rk or type(rk.add_send_hook) ~= "function" then
									aW.RaknetDesync = _F
									bw.safeSetOption("RaknetDesync", _F)
									bw.notify("Desync", "raknet not available on this executor", 3, "Warning")
									return _F
								end
								if bI._zh_desync and type(rk.remove_send_hook) == "function" then
									_pc(rk.remove_send_hook, bI._zh_desync)
									bI._zh_desync = nil
								end
								local bJ = function(bK)
									if S.Unloaded or not aW.RaknetDesync then
										return
									end
									if type(bK) == "table" or _tf(bK) == "userdata" then
										if type(bK.Block) == "function" then
											_pc(bK.Block, bK)
										end
									end
								end
								local ok, bK = _pc(rk.add_send_hook, bJ)
								if ok then
									bI._zh_desync = bK or bJ
									aW.RaknetDesync = _T
									bB.DesyncActive = _T
									bE("RakNet Desync ON")
									return _T
								end
								return _F
							else
								aW.RaknetDesync = _F
								bB.DesyncActive = _F
								if bI._zh_desync and rk and type(rk.remove_send_hook) == "function" then
									_pc(rk.remove_send_hook, bI._zh_desync)
								end
								bI._zh_desync = nil
								return _T
							end
						end
					end
					do
						local bF = {
							Z = Enum.KeyCode.Z,
							X = Enum.KeyCode.X,
							C = Enum.KeyCode.C,
							V = Enum.KeyCode.V,
							R = Enum.KeyCode.R,
							T = Enum.KeyCode.T,
							F = Enum.KeyCode.F,
							G = Enum.KeyCode.G,
							E = Enum.KeyCode.E,
							Q = Enum.KeyCode.Q,
							ONE = Enum.KeyCode.One,
							TWO = Enum.KeyCode.Two,
							THREE = Enum.KeyCode.Three,
							FOUR = Enum.KeyCode.Four,
							["1"] = Enum.KeyCode.One,
							["2"] = Enum.KeyCode.Two,
							["3"] = Enum.KeyCode.Three,
							["4"] = Enum.KeyCode.Four,
						}
						function bt.getWeaponNames()
							local bG = { "None" }
							local bH = { None = _T }
							local bI = bu.getCharacter(bf)
							local bp = bu.getBackpack()
							for _, bJ in _ip({ bI, bp }) do
								if bJ then
									for _, bK in _ip(bJ:GetChildren()) do
										if bK:IsA("Tool") and not bH[bK.Name] then
											bH[bK.Name] = _T
											_tin(bG, bK.Name)
										end
									end
								end
							end
							return bG
						end
						function bt.getEquippedTool()
							local bG = bu.getCharacter(bf)
							if not bG then
								return nil
							end
							return bG:FindFirstChildOfClass("Tool")
						end
						function bt.sendKeyTap(bG, bH)
							if not be or type(be.SendKeyEvent) ~= "function" then
								return _F
							end
							if _tf(bG) ~= "EnumItem" then
								return _F
							end
							local bI = _pc(be.SendKeyEvent, be, _T, bG, _F, game)
							if bH and bH > 0 then
								_tkw(bH)
							end
							local bJ = _pc(be.SendKeyEvent, be, _F, bG, _F, game)
							return bI and bJ
						end
						function bt.sendMouseTap(bG)
							if not be or type(be.SendMouseButtonEvent) ~= "function" then
								return _F
							end
							local bH = _tn(bG) or 0
							local bI = _pc(be.SendMouseButtonEvent, be, 0, 0, bH, _T, game, 1)
							local bJ = _pc(be.SendMouseButtonEvent, be, 0, 0, bH, _F, game, 1)
							return bI and bJ
						end
						function bt.parseSkillKeys(bG)
							local bH = {}
							local bI = _ts(bG or "Z,X,C,V")
							for bJ in string.gmatch(bI, "[^,%s]+") do
								local bK = string.upper(bJ)
								if bF[bK] or #bK == 1 then
									_tin(bH, bK)
								end
							end
							if #bH == 0 then
								return { "Z", "X", "C", "V" }
							end
							return bH
						end
						function bt.performM1Attack()
							local bG = bw.now()
							bC.LastM1At = bG
							if a0("FaceTargetOnAttack", _F) and bt.faceNearestTarget then
								bt.faceNearestTarget()
							end
							bq.fireM1(_T)
							bt.sendMouseTap(0)
							if a0("WeaponReach", _F) and bt.triggerReachHit then
								bt.triggerReachHit()
							end
						end
						function bt.performCriticalAttack()
							local bG = bw.now()
							bC.LastCritAt = bG
							if a0("FaceTargetOnAttack", _F) and bt.faceNearestTarget then
								bt.faceNearestTarget()
							end
							bq.fireCritical()
							bt.sendKeyTap(Enum.KeyCode.R, 0.02)
						end
						function bt.stepAutoEquip(bG)
							local bH = a0("AutoEquip", aW.AutoEquip == _T)
							if not bH then
								return
							end
							local bI = 0.35
							if (bG - bC.LastEquipAt) < bI then
								return
							end
							local bJ = bu.getCharacter(bf)
							local bK = bu.getHumanoid(bf)
							local bp = bu.getBackpack()
							if not bJ or not bK or bK.Health <= 0 or not bp then
								return
							end
							local bL = _ts(a0("EquipSelect", aW.EquipSelect or "") or "")
							if bL == "None" then
								return
							end
							local bM = bJ:FindFirstChildOfClass("Tool")
							if bM and (bL == "" or bM.Name == bL) then
								return
							end
							local bN = bL ~= "" and bp:FindFirstChild(bL) or bp:FindFirstChildOfClass("Tool")
							if bN and bN:IsA("Tool") then
								bC.LastEquipAt = bG
								_pc(bK.EquipTool, bK, bN)
								bq.fireEquip(bN.Name)
							end
						end
						function bt.stepAutoM1AndCrit(bG)
							if bG < bC.ParryActiveUntil then
								return
							end
							local bH = bu.getHumanoid(bf)
							if not bH or bH.Health <= 0 then
								return
							end
							if a0("AutoM1", aW.AutoM1 == _T) then
								local bI = _mc(_tn(a0("M1Delay", 0.14)) or 0.14, 0.05, 1.5)
								if (bG - bC.LastM1At) >= bI then
									bt.performM1Attack()
								end
							end
							if a0("AutoCrit", aW.AutoCrit == _T) then
								local bI = _mc(_tn(a0("CritDelay", 0.45)) or 0.45, 0.15, 5.0)
								if (bG - bC.LastCritAt) >= bI then
									bt.performCriticalAttack()
								end
							end
						end
						function bt.stepSkillRotation(bG)
							if not a0("AutoSkillRotation", _F) then
								return
							end
							if bG < bC.ParryActiveUntil then
								return
							end
							local bH = bu.getHumanoid(bf)
							local bI = bu.getRoot(bf)
							if not bH or bH.Health <= 0 or not bI then
								return
							end
							local bJ = _mc(_tn(a0("SkillDelay", 1.25)) or 1.25, 0.25, 10.0)
							if (bG - bC.LastSkillAt) < bJ then
								return
							end
							local bK = _tn(a0("TargetLockRange", 65)) or 65
							local bL = bt.findClosestHostile and bt.findClosestHostile(bK, a0("TargetLockMobs", _T))
							if not bL then
								return
							end
							local bM = bt.parseSkillKeys(a0("SkillKeysInput", "Z,X,C,V"))
							if bC.SkillIndex > #bM then
								bC.SkillIndex = 1
							end
							local bN = bM[bC.SkillIndex]
							bC.SkillIndex = (bC.SkillIndex % #bM) + 1
							bC.LastSkillAt = bG
							if a0("FaceTargetOnAttack", _F) and bt.faceTarget then
								bt.faceTarget(bL)
							end
							bq.fireAbilityKey(bN, { Target = bL, Position = bu.getPosition(bL) })
							local kc = bF[bN]
							if kc then
								bt.sendKeyTap(kc, 0.03)
							end
						end
					end
					do
						local bF = {
							"slash",
							"swing",
							"m1",
							"combo",
							"heavy",
							"crit",
							"critical",
							"strike",
							"lunge",
							"attack",
							"punch",
							"kick",
							"slice",
							"cero",
							"getsuga",
							"skill",
							"zanpakuto",
						}
						local bG = {
							"Attacking",
							"Swinging",
							"HeavyAttack",
							"UsingSkill",
							"Casting",
							"M1",
							"Crit",
							"Critical",
							"RedFlash",
							"Parryable",
						}
						local bH = bw.getServiceSafe("Stats")
						function bt.isAirborne(bI)
							local bJ = bu.getHumanoid(bI or bf)
							if not bJ then
								return _F
							end
							local st = bJ:GetState()
							return st == Enum.HumanoidStateType.Jumping or st == Enum.HumanoidStateType.Freefall
						end
						function bt.getMoveDashDirection()
							local bI = bu.getRoot(bf)
							local bJ = bu.getHumanoid(bf)
							if not bI or not bJ then
								return "Front"
							end
							local bK = bJ.MoveDirection
							if bK.Magnitude < 0.05 then
								return "Front"
							end
							local bL = bI.CFrame:VectorToObjectSpace(bK).Unit
							local rx = math.round(bL.X)
							local rz = math.round(bL.Z)
							if _ma(rx) >= _ma(rz) then
								if rx > 0 then
									return "Right"
								elseif rx < 0 then
									return "Left"
								end
							else
								if rz > 0 then
									return "Back"
								elseif rz < 0 then
									return "Front"
								end
							end
							return "Front"
						end
						function bt.getPingSeconds()
							if bf and type(bf.GetNetworkPing) == "function" then
								local ok, bI = _pc(bf.GetNetworkPing, bf)
								if ok and type(bI) == "number" and bI >= 0 then
									return bI
								end
							end
							if bH then
								local bI, ms = _pc(function()
									return bH.Network.ServerStatsItem["Data Ping"]:GetValue()
								end)
								if bI and type(ms) == "number" and ms >= 0 then
									return ms / 1000
								end
							end
							return 0.06
						end
						local function bI(bJ)
							if not bJ then
								return _F, nil
							end
							local bK = bJ:FindFirstChildOfClass("Animator")
							if not bK then
								return _F, nil
							end
							for _, bL in _ip(bK:GetPlayingAnimationTracks()) do
								local bM = _slw(_ts(bL.Name or ""))
								local bN = bL.Animation
								local bO = bN and _ts(bN.AnimationId or "") or ""
								local bP = _tn(bL.TimePosition) or 0
								local bQ = _tn(bL.Length) or 0
								if bQ <= 0 or bP <= (bQ * 0.85) then
									for _, kw in _ip(bF) do
										if _sfi(bM, kw, 1, _T) then
											return _T, bL
										end
									end
									if bN and bN:GetAttribute("Attack") == _T then
										return _T, bL
									end
									if bO ~= "" and bL.Priority == Enum.AnimationPriority.Action and bP < 0.45 then
										return _T, bL
									end
								end
							end
							return _F, nil
						end
						local function bJ(bK, bL)
							if not bK then
								return _F
							end
							for _, bM in _ip(bG) do
								if bK:GetAttribute(bM) == _T then
									return _T
								end
							end
							local bM = bK:FindFirstChild("Status") or bK:FindFirstChild("States")
							if bM then
								for _, bN in _ip(bG) do
									if bM:GetAttribute(bN) == _T or bM:FindFirstChild(bN) then
										return _T
									end
								end
							end
							local bN = bI(bL)
							return bN
						end
						function bt.detectIncomingThreat(bK)
							local bL = bu.getRoot(bf)
							local bM = bu.getHumanoid(bf)
							if not bL or not bM or bM.Health <= 0 then
								return nil, math.huge
							end
							local bN = _tn(bK) or 18
							local bO = nil
							local bP = bN
							local bQ = {}
							for _, bR in _ip(bu.getPlayerModels(a0("TeamCheck", aW.TeamCheck == _T), _F)) do
								_tin(bQ, bR)
							end
							for _, bR in _ip(bu.getMobModels(_F)) do
								_tin(bQ, bR)
							end
							for _, bR in _ip(bQ) do
								local bS = bu.getRoot(bR)
								local bT = bu.getHumanoid(bR)
								if bS and bT and bT.Health > 0 then
									local bU = bL.Position - bS.Position
									local bV = bU.Magnitude
									if bV <= bP and bV > 0.01 then
										local bW = bU.Unit:Dot(bS.CFrame.LookVector)
										if bW >= 0.25 or bV <= 7 then
											if bJ(bR, bT) then
												bP = bV
												bO = bR
											end
										end
									end
								end
							end
							return bO, bP
						end
						function bt.triggerParryPulse(bK)
							local bL = bw.now()
							local bM = _mc((_tn(bK) or 220) / 1000, 0.06, 0.6)
							bC.LastParryAt = bL
							bC.ParryActiveUntil = bL + bM
							local bN = bt.isAirborne(bf)
							bq.fireGuardStart(bN)
							if be and type(be.SendKeyEvent) == "function" then
								_pc(be.SendKeyEvent, be, _T, Enum.KeyCode.F, _F, game)
							end
							_tkd(bM, function()
								if S.Unloaded then
									return
								end
								if not a0("AutoGuard", aW.AutoGuard == _T) then
									bq.fireGuardStop()
								end
								if be and type(be.SendKeyEvent) == "function" then
									_pc(be.SendKeyEvent, be, _F, Enum.KeyCode.F, _F, game)
								end
							end)
						end
						function bt.stepAutoParryAndGuard(bK)
							local bL = bu.getHumanoid(bf)
							if not bL or bL.Health <= 0 then
								return
							end
							local bM = a0("AutoParry", _F)
							if bM then
								local bN = _mc(_tn(a0("ParryRange", 18)) or 18, 6, 45)
								local bO = _mc((_tn(a0("ParryReactionMs", 90)) or 90) / 1000, 0.02, 0.45)
								local bP = a0("PingCompensation", _T) and bt.getPingSeconds() or 0
								local bQ = _mx(0.28, bO + 0.25 - _mn(bP, 0.15))
								if (bK - bC.LastParryAt) >= bQ and bK >= bC.ParryActiveUntil then
									local bR = bt.detectIncomingThreat(bN)
									if bR then
										local bS = bC.ThreatSeenAt[bR]
										if not bS then
											bC.ThreatSeenAt[bR] = bK
											bS = bK
										end
										local bT = _mx(0, bO - _mn(bP, bO))
										if (bK - bS) >= bT then
											bC.ThreatSeenAt[bR] = nil
											local bU = _tn(a0("ParryHoldMs", 220)) or 220
											bt.triggerParryPulse(bU)
										end
									end
								end
							end
							local bN = a0("AutoGuard", aW.AutoGuard == _T)
							if bN then
								if (bK - bC.LastGuardAt) >= 0.12 then
									bC.LastGuardAt = bK
									bC.GuardHolding = _T
									bq.fireGuardStart(bt.isAirborne(bf))
								end
							elseif bC.GuardHolding and bK >= bC.ParryActiveUntil then
								bC.GuardHolding = _F
								bq.fireGuardStop()
							end
						end
						function bt.stepAutoDodge(bK)
							local bL = bu.getHumanoid(bf)
							local bM = bu.getRoot(bf)
							if not bL or bL.Health <= 0 or not bM then
								return
							end
							local bN = a0("SmartAutoDodge", _F)
							local bO = a0("AutoDash", aW.AutoDash == _T)
							local bP = _mc(_tn(a0("DodgeCooldown", 0.9)) or 0.9, 0.2, 4.0)
							if bN then
								if (bK - bC.LastDodgeAt) >= bP then
									local bQ, bR = bt.detectIncomingThreat(_tn(a0("ParryRange", 18)) or 18)
									if bQ and bR <= 16 then
										bC.LastDodgeAt = bK
										local bS = bt.getMoveDashDirection()
										if bS == "Front" then
											local bT = bu.getRoot(bQ)
											if bT then
												local bU = bM.CFrame:PointToObjectSpace(bT.Position)
												if bU.Z < 0 then
													bS = (_ma(bU.X) > 1.5 and (bU.X > 0 and "Left" or "Right"))
														or "Back"
												end
											end
										end
										bq.fireDash(bS, _F)
										return
									end
								end
							end
							if bO and (bK - bC.LastDodgeAt) >= _mx(bP, 1.0) then
								bC.LastDodgeAt = bK
								bq.fireDash(bt.getMoveDashDirection(), _F)
							end
						end
					end
					do
						local bF = bu.Workspace
						local bG = bw.mousemoverel
						local function bH(bI, bJ, bK)
							if not bF or not bK then
								return _T
							end
							local bL = bu.getCharacter(bf)
							local bM = _RP.new()
							bM.FilterType = Enum.RaycastFilterType.Exclude
							local bN = {}
							if bL then
								_tin(bN, bL)
							end
							if bJ then
								_tin(bN, bJ)
							end
							bM.FilterDescendantsInstances = bN
							bM.IgnoreWater = _T
							local bO = bK.Position - bI
							local bP = bF:Raycast(bI, bO, bM)
							return bP == nil
						end
						function bt.getTargetCandidates(bI, bJ)
							local bK = bu.getRoot(bf)
							if not bK then
								return {}
							end
							local bL = _tn(bJ) or math.huge
							local bM = a0("TeamCheck", aW.TeamCheck == _T)
							local bN = {}
							for _, bO in _ip(bu.getPlayerModels(bM, _F)) do
								local r = bu.getRoot(bO)
								local h = bu.getHumanoid(bO)
								if r and h and h.Health > 0 then
									local d = (r.Position - bK.Position).Magnitude
									if d <= bL then
										_tin(bN, { model = bO, root = r, humanoid = h, distance = d, isPlayer = _T })
									end
								end
							end
							if bI then
								for _, bO in _ip(bu.getMobModels(_F)) do
									local r = bu.getRoot(bO)
									local h = bu.getHumanoid(bO)
									if r and h and h.Health > 0 then
										local d = (r.Position - bK.Position).Magnitude
										if d <= bL then
											_tin(
												bN,
												{ model = bO, root = r, humanoid = h, distance = d, isPlayer = _F }
											)
										end
									end
								end
							end
							return bN
						end
						function bt.findClosestHostile(bI, bJ)
							local bK = bt.getTargetCandidates(bJ == _T, bI)
							local bL = nil
							local bM = math.huge
							for _, bN in _ip(bK) do
								if bN.distance < bM then
									bM = bN.distance
									bL = bN.model
								end
							end
							return bL, bM
						end
						function bt.faceTarget(bI)
							local bJ = bu.getRoot(bf)
							local bK = bu.getRoot(bI)
							if not bJ or not bK then
								return _F
							end
							local bL = _vn(bK.Position.X, bJ.Position.Y, bK.Position.Z)
							if (bL - bJ.Position).Magnitude > 0.05 then
								bJ.CFrame = _CF.lookAt(bJ.Position, bL)
								return _T
							end
							return _F
						end
						function bt.faceNearestTarget()
							local bI = _tn(a0("TargetLockRange", 65)) or 65
							local bJ = bC.LockedTarget
							if bJ and bJ.Parent then
								local h = bu.getHumanoid(bJ)
								local r = bu.getRoot(bJ)
								local bK = bu.getRoot(bf)
								if h and h.Health > 0 and r and bK and (r.Position - bK.Position).Magnitude <= bI then
									return bt.faceTarget(bJ)
								end
							end
							local bK = bt.findClosestHostile(bI, a0("TargetLockMobs", _T))
							if bK then
								bC.LockedTarget = bK
								return bt.faceTarget(bK)
							end
							return _F
						end
						function bt.computePredictedAimPoint(bI, bJ)
							local bK = bu.getRoot(bI)
							local bL = bJ or bK
							if not bL then
								return nil
							end
							local bM = _tn(a0("TargetPrediction", 0.08)) or 0
							local bN = bK and bK.AssemblyLinearVelocity or bL.AssemblyLinearVelocity or _V3.zero
							local bO = _tn(a0("AimbotXOffset", aW.AimbotXOffset or 0)) or 0
							local bP = _tn(a0("AimbotYOffset", aW.AimbotYOffset or 0)) or 0
							return bL.Position + (bN * bM) + _vn(bO * 0.1, bP * 0.1, 0)
						end
						function bt.selectBestAimbotTarget(bI, bJ, bK)
							local bL = bF and bF.CurrentCamera
							if not bL then
								return nil, nil
							end
							local bM = _v2(bL.ViewportSize.X * 0.5, bL.ViewportSize.Y * 0.5)
							local bN = _ts(a0("AimPart", aW.AimPart or "Head"))
							local bO = a0("VisibleOnly", aW.VisibleOnly == _T)
							local bP, bQ, bR = nil, nil, _tn(bJ) or 150
							for _, bS in _ip(bt.getTargetCandidates(bI, bK)) do
								local tc = bS.model
								local bT = tc:FindFirstChild(bN) or tc:FindFirstChild("UpperTorso") or bS.root
								if bT then
									local bU, bV = bL:WorldToViewportPoint(bT.Position)
									if bV and bU.Z > 0 then
										local bW = (_v2(bU.X, bU.Y) - bM).Magnitude
										if bW < bR then
											if not bO or bH(bL.CFrame.Position, tc, bT) then
												bR = bW
												bP = bT
												bQ = tc
											end
										end
									end
								end
							end
							return bQ, bP
						end
						function bt.stepTargetLock()
							local bI = a0("TargetLock", _F)
							local bJ = a0("AimbotPlayers", aW.AimbotPlayers == _T)
							local bK = (aW.AimbotMode == "Always") or (aW.AimbotKeyHeld == _T)
							if bI then
								local bL = _tn(a0("TargetLockRange", 65)) or 65
								local bM = a0("TargetLockMobs", _T)
								local bN, bO = bt.selectBestAimbotTarget(bM, 500, bL)
								if not bN then
									bN = bt.findClosestHostile(bL, bM)
									bO = bN and (bN:FindFirstChild(_ts(a0("AimPart", "Head"))) or bu.getRoot(bN))
								end
								bC.LockedTarget = bN
								if bN and bO then
									local bP = bF and bF.CurrentCamera
									local bQ = bt.computePredictedAimPoint(bN, bO)
									if bP and bQ then
										local bR = _mc(_tn(a0("AimbotSens", aW.AimbotSens or 0.35)) or 0.35, 0.05, 1.0)
										bP.CFrame = bP.CFrame:Lerp(_CF.lookAt(bP.CFrame.Position, bQ), bR)
									end
									bt.faceTarget(bN)
								end
								return
							end
							if bJ and bK and a0("VisibleOnly", aW.VisibleOnly == _T) then
								local bL = bF and bF.CurrentCamera
								if bL then
									local bM = _tn(a0("AimbotFOV", aW.AimbotFOV or 150)) or 150
									local bN, bO = bt.selectBestAimbotTarget(_F, bM, 2000)
									if bN and bO then
										local bP = bt.computePredictedAimPoint(bN, bO)
										local bQ = _mc(_tn(a0("AimbotSens", aW.AimbotSens or 0.35)) or 0.35, 0.05, 1.0)
										if bP then
											if
												a0("AimbotMethod", aW.AimbotMethod) == "Mouse"
												and type(bG) == "function"
											then
												local sp = bL:WorldToViewportPoint(bP)
												local bR = _v2(bL.ViewportSize.X * 0.5, bL.ViewportSize.Y * 0.5)
												_pc(bG, (sp.X - bR.X) * bQ, (sp.Y - bR.Y) * bQ)
											else
												bL.CFrame = bL.CFrame:Lerp(_CF.lookAt(bL.CFrame.Position, bP), bQ)
											end
										end
									end
								end
							end
						end
						function bt.restoreAllHitboxes()
							for bI, bJ in _pr(bC.ExpandedHitboxes) do
								if bI and bI.Parent and type(bJ) == "table" then
									_pc(function()
										bI.Size = bJ.Size
										bI.Transparency = bJ.Transparency
										bI.CanCollide = bJ.CanCollide
										bI.Massless = bJ.Massless
									end)
								end
								bC.ExpandedHitboxes[bI] = nil
							end
						end
						function bt.stepHitboxExpander()
							if not a0("HitboxExpander", _F) then
								if next(bC.ExpandedHitboxes) ~= nil then
									bt.restoreAllHitboxes()
								end
								return
							end
							local bI = _mc(_tn(a0("HitboxSize", 10)) or 10, 2, 40)
							local bJ = _mc(_tn(a0("HitboxTransparency", 0.7)) or 0.7, 0, 1)
							local bK = _vn(bI, bI, bI)
							local bL = {}
							for _, bM in _ip(bt.getTargetCandidates(_T, 180)) do
								local r = bM.root
								if r and r:IsA("BasePart") then
									bL[r] = _T
									if not bC.ExpandedHitboxes[r] then
										bC.ExpandedHitboxes[r] = {
											Size = r.Size,
											Transparency = r.Transparency,
											CanCollide = r.CanCollide,
											Massless = r.Massless,
										}
									end
									if r.Size ~= bK then
										_pc(function()
											r.Size = bK
											r.Transparency = bJ
											r.CanCollide = _F
											r.Massless = _T
										end)
									end
								end
							end
							for bM, bN in _pr(bC.ExpandedHitboxes) do
								if not bL[bM] or not bM.Parent then
									if bM and bM.Parent and type(bN) == "table" then
										_pc(function()
											bM.Size = bN.Size
											bM.Transparency = bN.Transparency
											bM.CanCollide = bN.CanCollide
											bM.Massless = bN.Massless
										end)
									end
									bC.ExpandedHitboxes[bM] = nil
								end
							end
						end
						function bt.restoreAllWeaponParts()
							for bI, bJ in _pr(bC.ModifiedToolParts) do
								if bI and bI.Parent then
									_pc(function()
										bI.Size = bJ
									end)
								end
								bC.ModifiedToolParts[bI] = nil
							end
						end
						function bt.stepWeaponReach()
							if not a0("WeaponReach", _F) then
								if next(bC.ModifiedToolParts) ~= nil then
									bt.restoreAllWeaponParts()
								end
								return
							end
							local bI = bt.getEquippedTool()
							if not bI then
								return
							end
							local bJ = _mc(_tn(a0("ReachDistance", 16)) or 16, 4, 45)
							for _, bK in _ip(bI:GetDescendants()) do
								if bK:IsA("BasePart") then
									local bL = _slw(bK.Name)
									if bL == "handle" or _sfi(bL, "blade", 1, _T) or _sfi(bL, "hitbox", 1, _T) then
										if not bC.ModifiedToolParts[bK] then
											bC.ModifiedToolParts[bK] = bK.Size
										end
										local bM = bC.ModifiedToolParts[bK]
										local bN = _vn(_mx(bM.X, 2), _mx(bM.Y, bJ), _mx(bM.Z, bJ))
										if bK.Size ~= bN then
											_pc(function()
												bK.Size = bN
												bK.Massless = _T
											end)
										end
									end
								end
							end
						end
						function bt.triggerReachHit()
							local bI = bu.getRoot(bf)
							if not bI or type(bw.firetouchinterest) ~= "function" then
								return 0
							end
							local bJ = bt.getEquippedTool()
							local bK = (bJ and (bJ:FindFirstChild("Handle") or bJ:FindFirstChildWhichIsA("BasePart")))
								or bI
							local bL = _mc(_tn(a0("ReachDistance", 16)) or 16, 4, 45)
							local bM = 0
							for _, bN in _ip(bt.getTargetCandidates(_T, bL)) do
								local bO = bN.root
								if bO and bO:IsA("BasePart") then
									_pc(bw.firetouchinterest, bK, bO, 0)
									_pc(bw.firetouchinterest, bK, bO, 1)
									bM += 1
								end
							end
							return bM
						end
						function bt.isNetworkOwnerSafe(bI)
							if _tf(bI) ~= "Instance" or not bI:IsA("BasePart") then
								return _F
							end
							if type(bw.isnetworkowner) == "function" then
								local ok, bJ = _pc(bw.isnetworkowner, bI)
								if ok then
									return bJ == _T
								end
							end
							local bJ, bK = _pc(function()
								return bI.ReceiveAge
							end)
							if bJ and type(bK) == "number" then
								return bK == 0
							end
							return _F
						end
					end
					do
						if bh then
							local bF = bh:AddGroupbox("Auto Parry & Skill Timing", "shield")
							if bx("AutoParry") then
								bF:AddToggle("AutoParry", {
									Text = "Auto Parry",
									Description = "Detects incoming enemy swings/skills and pulses Guard",
									Default = _F,
									Callback = function(v)
										aW.AutoParry = v == _T
										if not v then
											bC.ParryActiveUntil = 0
											table.clear(bC.ThreatSeenAt)
										end
									end,
								})
							end
							if bx("ParryRange") then
								bF:AddSlider("ParryRange", {
									Text = "Parry Range",
									Description = "Maximum threat detection distance in studs",
									Default = 18,
									Min = 6,
									Max = 45,
									Decimals = 0,
									Callback = function(v)
										aW.ParryRange = _tn(v) or 18
									end,
								})
							end
							if bx("ParryReactionMs") then
								bF:AddSlider("ParryReactionMs", {
									Text = "Parry Reaction (ms)",
									Description = "Reaction delay before firing Guard",
									Default = 90,
									Min = 20,
									Max = 350,
									Decimals = 0,
									Callback = function(v)
										aW.ParryReactionMs = _tn(v) or 90
									end,
								})
							end
							if bx("ParryHoldMs") then
								bF:AddSlider("ParryHoldMs", {
									Text = "Parry Hold (ms)",
									Description = "How long Guard stays held per parry pulse",
									Default = 220,
									Min = 80,
									Max = 500,
									Decimals = 0,
									Callback = function(v)
										aW.ParryHoldMs = _tn(v) or 220
									end,
								})
							end
							if bx("PingCompensation") then
								bF:AddToggle("PingCompensation", {
									Text = "Ping Compensation",
									Description = "Subtracts network latency from parry reaction delay",
									Default = _T,
									Callback = function(v)
										aW.PingCompensation = v == _T
									end,
								})
							end
							if bx("SmartAutoDodge") then
								bF:AddToggle("SmartAutoDodge", {
									Text = "Smart Auto Dodge",
									Description = "Dashes away directionally when an enemy attacks nearby",
									Default = _F,
									Callback = function(v)
										aW.SmartAutoDodge = v == _T
									end,
								})
							end
							if bx("DodgeCooldown") then
								bF:AddSlider("DodgeCooldown", {
									Text = "Dodge Cooldown (s)",
									Default = 0.9,
									Min = 0.2,
									Max = 3.5,
									Decimals = 2,
									Callback = function(v)
										aW.DodgeCooldown = _tn(v) or 0.9
									end,
								})
							end
							if bx("AutoSkillRotation") then
								bF:AddToggle("AutoSkillRotation", {
									Text = "Auto Skill Rotation",
									Description = "Cycles ability keys when a target is inside lock range",
									Default = _F,
									Callback = function(v)
										aW.AutoSkillRotation = v == _T
										if not v then
											bC.SkillIndex = 1
										end
									end,
								})
							end
							if bx("SkillKeysInput") and type(bF.AddInput) == "function" then
								bF:AddInput("SkillKeysInput", {
									Text = "Skill Keys",
									Default = "Z,X,C,V",
									Placeholder = "Z,X,C,V,R",
									Callback = function(v)
										aW.SkillKeysInput = _ts(v or "Z,X,C,V")
									end,
								})
							end
							if bx("SkillDelay") then
								bF:AddSlider("SkillDelay", {
									Text = "Skill Delay (s)",
									Default = 1.25,
									Min = 0.25,
									Max = 6.0,
									Decimals = 2,
									Callback = function(v)
										aW.SkillDelay = _tn(v) or 1.25
									end,
								})
							end
							if bx("M1Delay") then
								bF:AddSlider("M1Delay", {
									Text = "M1 Interval (s)",
									Default = 0.14,
									Min = 0.05,
									Max = 0.8,
									Decimals = 2,
									Callback = function(v)
										aW.M1Delay = _tn(v) or 0.14
									end,
								})
							end
							if bx("CritDelay") then
								bF:AddSlider("CritDelay", {
									Text = "Crit Interval (s)",
									Default = 0.45,
									Min = 0.15,
									Max = 2.5,
									Decimals = 2,
									Callback = function(v)
										aW.CritDelay = _tn(v) or 0.45
									end,
								})
							end
							local bG = bh:AddGroupbox("Target Lock & Hitbox", "target")
							if bx("TargetLock") then
								bG:AddToggle("TargetLock", {
									Text = "Target Lock",
									Description = "Locks camera and character facing onto closest hostile",
									Default = _F,
									Callback = function(v)
										aW.TargetLock = v == _T
										if not v then
											bC.LockedTarget = nil
										end
									end,
								})
							end
							if bx("TargetLockMobs") then
								bG:AddToggle("TargetLockMobs", {
									Text = "Include Mobs in Lock",
									Default = _T,
									Callback = function(v)
										aW.TargetLockMobs = v == _T
									end,
								})
							end
							if bx("TargetLockRange") then
								bG:AddSlider("TargetLockRange", {
									Text = "Target Lock Range",
									Default = 65,
									Min = 15,
									Max = 200,
									Decimals = 0,
									Callback = function(v)
										aW.TargetLockRange = _tn(v) or 65
									end,
								})
							end
							if bx("FaceTargetOnAttack") then
								bG:AddToggle("FaceTargetOnAttack", {
									Text = "Face Target on Attack",
									Description = "Snaps character orientation toward target on M1/Crit/Skill",
									Default = _F,
									Callback = function(v)
										aW.FaceTargetOnAttack = v == _T
									end,
								})
							end
							if bx("TargetPrediction") then
								bG:AddSlider("TargetPrediction", {
									Text = "Velocity Prediction",
									Default = 0.08,
									Min = 0,
									Max = 0.4,
									Decimals = 2,
									Callback = function(v)
										aW.TargetPrediction = _tn(v) or 0.08
									end,
								})
							end
							if bx("HitboxExpander") then
								bG:AddToggle("HitboxExpander", {
									Text = "Hitbox Expander",
									Description = "Expands enemy HumanoidRootPart size for easier hits",
									Default = _F,
									Callback = function(v)
										aW.HitboxExpander = v == _T
										if not v then
											bt.restoreAllHitboxes()
										end
									end,
								})
							end
							if bx("HitboxSize") then
								bG:AddSlider("HitboxSize", {
									Text = "Hitbox Size",
									Default = 10,
									Min = 2,
									Max = 35,
									Decimals = 0,
									Callback = function(v)
										aW.HitboxSize = _tn(v) or 10
									end,
								})
							end
							if bx("HitboxTransparency") then
								bG:AddSlider("HitboxTransparency", {
									Text = "Hitbox Transparency",
									Default = 0.7,
									Min = 0.1,
									Max = 1.0,
									Decimals = 1,
									Callback = function(v)
										aW.HitboxTransparency = _tn(v) or 0.7
									end,
								})
							end
							if bx("WeaponReach") then
								bG:AddToggle("WeaponReach", {
									Text = "Weapon Reach",
									Description = "Extends equipped weapon touch reach and firetouchinterest hits",
									Default = _F,
									Callback = function(v)
										aW.WeaponReach = v == _T
										if not v then
											bt.restoreAllWeaponParts()
										end
									end,
								})
							end
							if bx("ReachDistance") then
								bG:AddSlider("ReachDistance", {
									Text = "Reach Distance",
									Default = 16,
									Min = 4,
									Max = 45,
									Decimals = 0,
									Callback = function(v)
										aW.ReachDistance = _tn(v) or 16
									end,
								})
							end
						end
						if bn then
							local bF = bn:AddGroupbox("Combat Mobility & Stun", "zap")
							if bx("AntiStun") then
								bF:AddToggle("AntiStun", {
									Text = "Anti Stun / Ragdoll",
									Description = "Clears stun, block-break, and ragdoll states automatically",
									Default = _F,
									Callback = function(v)
										aW.AntiStun = v == _T
									end,
								})
							end
							if bx("NoDashCooldown") then
								bF:AddToggle("NoDashCooldown", {
									Text = "No Dash Cooldown",
									Description = "Resets client dash cooldown attributes and GC tables",
									Default = _F,
									Callback = function(v)
										bs.applyNoDashCooldown(v == _T)
									end,
								})
							end
						end
						if bo then
							local bF = bo:AddGroupbox("Network & Hook Engine", "activity")
							if bx("FakeLag") then
								bF:AddToggle("FakeLag", {
									Text = "Fake Lag (RakNet)",
									Description = "Delays outgoing RakNet packets by FakeLagMs",
									Default = _F,
									Callback = function(v)
										bs.setFakeLag(v == _T)
									end,
								})
							end
							if bx("FakeLagMs") then
								bF:AddSlider("FakeLagMs", {
									Text = "Fake Lag (ms)",
									Default = 200,
									Min = 20,
									Max = 1500,
									Decimals = 0,
									Callback = function(v)
										aW.FakeLagMs = _tn(v) or 200
									end,
								})
							end
							if bx("RaknetDesync") then
								bF:AddToggle("RaknetDesync", {
									Text = "RakNet Desync",
									Description = "Blocks outgoing RakNet packets while active",
									Default = _F,
									Callback = function(v)
										bs.setRaknetDesync(v == _T)
									end,
								})
							end
							if bx("AutoRejoin") then
								bF:AddToggle("AutoRejoin", {
									Text = "Auto Rejoin",
									Description = "Automatically rejoins if disconnected",
									Default = _F,
									Callback = function(v)
										aW.AutoRejoin = v == _T
										if v then
											bs.installGuiErrorWatcher()
										end
									end,
								})
							end
							if bx("RemoteTrafficLog") then
								bF:AddToggle("RemoteTrafficLog", {
									Text = "Remote Traffic Logger",
									Description = "Records dispatched Communication and Remotes calls",
									Default = _F,
									Callback = function(v)
										bq.setLogEnabled(v == _T)
									end,
								})
							end
							if bx("RefreshRemotesBtn") then
								bF:AddButton({
									Text = "Refresh Dokkodo Remotes",
									Description = "Re-scans ReplicatedStorage.Communication and Remotes",
									Callback = function()
										local bG = bq.refreshAllChannels()
										local bH = 0
										for _, bI in _pr(bG) do
											if bI then
												bH += 1
											end
										end
										bw.notify("Remotes", "Verified " .. _ts(bH) .. " remote channels", 2, "Info")
									end,
								})
							end
						end
						aZ("InitDokkdRemotes", bq.refreshAllChannels)
						aZ("InitNamecallHook", bs.installNamecallHook)
						aZ("InitGuiErrorWatcher", bs.installGuiErrorWatcher)
						aZ("FetchPlaceName", bu.fetchPlaceName)
						aZ("RestoreRejoinSpot", bu.restoreRejoinSpot)
						aZ("SyncDkdGlobals", bw.syncDkdGlobals)
						if bf and bf.CharacterAdded then
							by(bf.CharacterAdded:Connect(function(bF)
								if S.Unloaded then
									return
								end
								_tkw(0.35)
								if S.Unloaded or not bF or not bF.Parent then
									return
								end
								bC.GuardHolding = _F
								bC.ParryActiveUntil = 0
								if a0("NoDashCooldown", _F) then
									bs.applyNoDashCooldown(_T)
								end
								if a0("AntiKick", aW.AntiKick == _T) then
									bs.installNamecallHook()
								end
							end))
						end
						local bF = 0
						_tin(S.StepHooks, {
							name = "Dokkd_RemotesHooksCombat_Step",
							fn = function()
								if S.Unloaded then
									return
								end
								local bG = bw.now()
								bt.stepAutoEquip(bG)
								bt.stepAutoParryAndGuard(bG)
								bt.stepAutoDodge(bG)
								bt.stepAutoM1AndCrit(bG)
								bt.stepSkillRotation(bG)
								bt.stepHitboxExpander()
								bt.stepWeaponReach()
								bs.applyCombatStatusBypasses()
								bs.applyAnimationControls()
								if bB.FakeLagActive and #bB.RaknetQueue > 0 then
									bs.flushFakeLagQueue(_F)
								end
								if (bG - bF) >= 0.4 then
									bF = bG
									bw.syncDkdGlobals()
									for bH in _pr(bC.ThreatSeenAt) do
										if not bH or not bH.Parent then
											bC.ThreatSeenAt[bH] = nil
										end
									end
								end
							end,
						})
						_tin(S.RenderHooks, {
							name = "Dokkd_TargetLock_Render",
							fn = function()
								if S.Unloaded then
									return
								end
								bt.stepTargetLock()
							end,
						})
						_tin(S.UnloadHooks, function()
							if bC.GuardHolding then
								bC.GuardHolding = _F
								bq.fireGuardStop()
							end
							bC.ParryActiveUntil = 0
							bC.LockedTarget = nil
							table.clear(bC.ThreatSeenAt)
							bt.restoreAllHitboxes()
							bt.restoreAllWeaponParts()
							if bB.FakeLagActive then
								bs.setFakeLag(_F)
							end
							if bB.DesyncActive then
								bs.setRaknetDesync(_F)
							end
							bs.applyNoDashCooldown(_F)
							bs.restorePatchedTables()
							bs.restoreDisabledConnections()
							bs.restoreAllHookedFunctions()
							a4("AntiAfkExt")
							bu.Zero.clearAll()
							bA:DoCleaning()
							if type(bw.gEnv) == "table" then
								_rs(bw.gEnv, "_DKD_autoM1", _F)
								_rs(bw.gEnv, "_DKD_autoCrit", _F)
								_rs(bw.gEnv, "_DKD_autoGuard", _F)
								_rs(bw.gEnv, "_DKD_autoEquip", _F)
							end
							for _, bG in _ip(S.TempConnections) do
								_pc(function()
									if bG and type(bG.Disconnect) == "function" then
										bG:Disconnect()
									end
								end)
							end
							table.clear(S.TempConnections)
						end)
					end
				end
			end)()
			if type(aR) == "function" then
				aR(aQ)
			end
		end
		do
			local aR = (function()
				return function(aS)
					if type(aS) ~= "table" then
						return
					end
					local aT = aS.Library
					local aU = aS.Window
					local aV = aS.Tabs or {}
					local S = aS.S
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
					aS.S = S
					local aW = aS.State or S.State
					local aX = _ts(aS.CLEAN_SLUG or "Dokkd")
					local aY = aS.safeCall
						or function(aZ, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, a0, a4 = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:" .. aX .. ":Mod02] " .. _ts(aZ) .. ": " .. _ts(a0))
							end
							return ok, a0, a4
						end
					local function aZ(a0)
						if game and type(game.GetService) == "function" then
							local ok, a4 = _pc(game.GetService, game, a0)
							if ok then
								return a4
							end
						end
						return nil
					end
					local a0 = aS.Players or aZ("Players")
					local a4 = aS.ReplicatedStorage or aZ("ReplicatedStorage")
					local a5 = aS.RunService or aZ("RunService")
					local a6 = aS.TweenService or aZ("TweenService")
					local a7 = aS.UserInputService or aZ("UserInputService")
					local a8 = aS.HttpService or aZ("HttpService")
					local a9 = aS.VirtualInputManager or aZ("VirtualInputManager")
					local a_ = aZ("GuiService")
					local ba = aZ("LocalizationService")
					local bc = aZ("Stats")
					local bd = aS.LocalPlayer or (a0 and a0.LocalPlayer)
					local be = aS.DEFAULT_AREAS
						or {
							"Soul Society",
							"Soul Society Outskirts",
							"The Marsh",
							"The Dangai",
							"Las Noches",
							"Arctic Plains",
							"Arctic Plain (OLD)",
							"Arctic Cave",
							"Valley of Screams",
							"Snow Encampment",
							"Inner World",
							"Torii",
						}
					local bf = aS.FarmTravelExt or {}
					aS.FarmTravelExt = bf
					local M2 = S.State.Mod02
					if type(M2) ~= "table" then
						M2 = {}
						S.State.Mod02 = M2
					end
					M2.Unloaded = _F
					M2.Connections = M2.Connections or {}
					M2.RemoteCache = M2.RemoteCache or {}
					M2.ActiveTween = M2.ActiveTween or nil
					M2.ActiveTweenOwner = M2.ActiveTweenOwner or nil
					M2.TempNoclipCollide = M2.TempNoclipCollide or {}
					M2.FrozenMobs = M2.FrozenMobs or {}
					M2.VisitedLoot = M2.VisitedLoot or {}
					M2.SavedSlots = M2.SavedSlots or {}
					M2.SavedCollide = M2.SavedCollide or {}
					M2.SavedTransparency = M2.SavedTransparency or {}
					M2.SavedBodyScales = M2.SavedBodyScales or {}
					M2.OrigMorphBackup = M2.OrigMorphBackup or nil
					M2.OrigHeadScale = M2.OrigHeadScale
					M2.LastSafeGroundCF = M2.LastSafeGroundCF or nil
					M2.LowHPTriggered = M2.LowHPTriggered or _F
					M2.ReturnSpotCF = M2.ReturnSpotCF or nil
					M2.PendingRespawnCF = M2.PendingRespawnCF or nil
					M2.SpectatingTarget = M2.SpectatingTarget or nil
					M2.SpectateCharConn = M2.SpectateCharConn or nil
					M2.OwnedAutoM1 = M2.OwnedAutoM1 or _F
					M2.OwnedAutoEquip = M2.OwnedAutoEquip or _F
					M2.NPCIndex = M2.NPCIndex or {}
					M2.BossCache = M2.BossCache or {}
					M2.QuestState = M2.QuestState
						or {
							ActiveTitle = "None",
							ProgressText = "",
							CurrentCount = 0,
							RequiredCount = 0,
							IsComplete = _F,
							TargetKeyword = "",
							LastCheckAt = 0,
						}
					M2.Status = M2.Status or { Farm = "Idle", Loot = "Idle", Quest = "Idle", Travel = "Idle", Player = "Idle" }
					M2.Timers = M2.Timers
						or {
							MobFarm = 0,
							BossFarm = 0,
							PlrFarm = 0,
							MobControl = 0,
							Quest = 0,
							Train = 0,
							SkillSpam = 0,
							Loot = 0,
							Safety = 0,
							AttachPlr = 0,
							Stats = 0,
							DropdownSync = 0,
							Attack = 0,
							Equip = 0,
							Execute = 0,
						}
					M2.SpinAngle = M2.SpinAngle or 0
					M2.RegisteredControls = M2.RegisteredControls or {}
					M2.HookedOptions = M2.HookedOptions or {}
					M2.StatsPreviewLabel = M2.StatsPreviewLabel or nil
					M2.FarmStatusLabel = M2.FarmStatusLabel or nil
					local bh = {}
					local bi = {}
					local bj = {}
					local bk = {}
					local bl = {}
					local bm = {}
					local bn = {}
					local bo = {}
					local bq = {}
					local bs = {}
					bf.Runtime = M2
					bf.Exec = bh
					bf.Data = bi
					bf.Nav = bj
					bf.MobControl = bk
					bf.MobBossFarm = bl
					bf.QuestTrain = bm
					bf.LootCollector = bn
					bf.WorldTeleports = bo
					bf.PlayerOps = bq
					bf.UI = bs
					do
						local bt = {
							MobSelect = "Any (Closest)",
							MobHPThreshold = 0,
							PlrSelect = "",
							FarmMode = "Above",
							FarmOffsetX = 0,
							FarmOffsetY = 6,
							FarmOffsetZ = 3,
							TweenSpeed = 120,
							AutoTPSafe = _T,
							SafeModeHeight = 80,
							AutoTPHP = _F,
							HPThreshold = 25,
							TPOnDeath = _F,
							MobBreaker = _F,
							InstaKill = _F,
							IKRange = 45,
							IKThreshold = 0,
							FreezeMobEnabled = _F,
							FreezeRange = 50,
							BringMobEnabled = _F,
							BringRange = 60,
							TravelArea = "Soul Society",
							TravelDest = "Entrance",
							StatsTarget = "",
							MorphSelect = "Gojo",
							BossFarmEnabled = _F,
							BossSelect = "Any (Closest Boss)",
							PrioritizeBosses = _T,
							SyncCombatOnFarm = _T,
							FarmAutoAttack = _T,
							FarmAutoSkill = _F,
							FarmSkillKeys = "Z, X, C",
							FarmMethod = "Safe High",
							FarmTweenNoclip = _T,
							MobVoidKill = _F,
							AutoQuest = _F,
							QuestSelect = "Nearest Available",
							AutoTurnInQuest = _T,
							QuestTargetPriority = _T,
							AutoMeditateTrain = _F,
							AutoExecuteDowned = _F,
							AutoChests = _F,
							DKDChestTween = _T,
							AutoCollectDrops = _F,
							LootRange = 350,
							ChestDelay = 0.65,
							ChestPauseFarm = _T,
							ReturnAfterHeal = _F,
							HealReturnThreshold = 85,
							AntiVoid = _F,
							VoidFloorY = -120,
							AutoRejoinSpot = _F,
							TravelUseTween = _T,
							NPCSelect = "",
							SavedSlotSelect = "Slot 1",
							AttachPlayerEnabled = _F,
							AttachPlayerMode = "Behind",
							AttachPlayerDist = 4,
							AutoRefreshStats = _F,
							CharScaleEnabled = _F,
							CharScaleValue = 1.0,
							CharBigHead = _F,
							CharInvisible = _F,
							CharFreeze = _F,
							CharSit = _F,
							CharRagdoll = _F,
							CharSpin = _F,
							CharSpinSpeed = 24,
						}
						for k, v in _pr(bt) do
							if aW[k] == nil then
								aW[k] = v
							end
							if S[k] == nil then
								S[k] = v
							end
						end
						local function bu(bw)
							if type(bw) ~= "string" or #bw == 0 then
								return nil
							end
							local bx = _rg(_G, bw)
							if bx ~= nil then
								return bx
							end
							local by = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(by) == "function" then
								local ok, bz = _pc(by)
								if ok and type(bz) == "table" then
									local bA = _rg(bz, bw)
									if bA ~= nil then
										return bA
									end
								end
							end
							return nil
						end
						function bh.Resolve(bw)
							return bu(bw)
						end
						function bh.GetEnvTable()
							local bw = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(bw) == "function" then
								local ok, bx = _pc(bw)
								if ok and type(bx) == "table" then
									return bx
								end
							end
							return _G
						end
						function bh.SetEnvFlag(bw, bx)
							local by = bh.GetEnvTable()
							if type(by) == "table" then
								_rs(by, bw, bx)
								return _T
							end
							return _F
						end
						function bh.GetEnvFlag(bw, bx)
							local by = bu(bw)
							if by ~= nil then
								return by
							end
							return bx
						end
						function bh.IsNetworkOwner(bw)
							if _tf(bw) ~= "Instance" or not bw:IsA("BasePart") then
								return _F
							end
							local bx = bu("isnetworkowner")
							if type(bx) == "function" then
								local ok, by = _pc(bx, bw)
								if ok then
									return by == _T
								end
							end
							local by = bu("gethiddenproperty")
							if type(by) == "function" then
								local bz = bi.GetRoot(bd)
								if bz then
									local bA, bB = _pc(by, bz, "NetworkOwnershipRule")
									local bC, bD = _pc(by, bw, "NetworkOwnershipRule")
									if bA and bC and bB ~= nil and bB == bD then
										return _T
									end
								end
							end
							local bz = bi.GetRoot(bd)
							if bz and (bw.Position - bz.Position).Magnitude <= 35 then
								return _T
							end
							return _F
						end
						function bh.FireProximityPrompt(bw)
							if _tf(bw) ~= "Instance" then
								return _F
							end
							local bx = bw:IsA("ProximityPrompt") and bw
								or bw:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not bx or not bx.Enabled then
								return _F
							end
							local fn = bu("fireproximityprompt")
							if type(fn) == "function" then
								local ok = _pc(fn, bx)
								if ok then
									return _T
								end
							end
							if type(aS.firePrompt) == "function" then
								local ok = _pc(aS.firePrompt, bx)
								if ok then
									return _T
								end
							end
							if a9 and type(a9.SendKeyEvent) == "function" then
								local by = bx.KeyboardKeyCode or Enum.KeyCode.E
								_pc(function()
									a9:SendKeyEvent(_T, by, _F, game)
									_tkd(0.05, function()
										_pc(a9.SendKeyEvent, a9, _F, by, _F, game)
									end)
								end)
								return _T
							end
							return _F
						end
						function bh.FireClickDetector(bw)
							if _tf(bw) ~= "Instance" then
								return _F
							end
							local bx = bw:IsA("ClickDetector") and bw or bw:FindFirstChildWhichIsA("ClickDetector", _T)
							if not bx then
								return _F
							end
							local fn = bu("fireclickdetector")
							if type(fn) == "function" then
								local ok = _pc(fn, bx)
								if ok then
									return _T
								end
							end
							return _F
						end
						function bh.FireTouchInterest(bw, bx)
							if _tf(bw) ~= "Instance" or not bw:IsA("BasePart") then
								return _F
							end
							local by = bx or bi.GetRoot(bd)
							if not by then
								return _F
							end
							local fn = bu("firetouchinterest")
							if type(fn) == "function" then
								local ok = _pc(function()
									fn(by, bw, 0)
									_tkd(0.03, function()
										_pc(fn, by, bw, 1)
									end)
								end)
								if ok then
									return _T
								end
							end
							return _F
						end
						function bh.GetConnections(bw)
							if bw == nil then
								return {}
							end
							local fn = bu("getconnections")
							if type(fn) == "function" then
								local ok, bx = _pc(fn, bw)
								if ok and type(bx) == "table" then
									return bx
								end
							end
							return {}
						end
						function bh.SetClipboard(bw)
							local fn = bu("setclipboard") or bu("toclipboard")
							if type(fn) == "function" then
								local ok = _pc(fn, _ts(bw or ""))
								return ok
							end
							return _F
						end
						function bh.ReadFile(bw)
							local fn = bu("readfile")
							if type(fn) == "function" then
								local ok, bx = _pc(fn, bw)
								if ok and type(bx) == "string" then
									return bx
								end
							end
							return nil
						end
						function bh.WriteFile(bw, bx)
							local by = bu("makefolder")
							local bz = bu("writefile")
							if type(by) == "function" then
								_pc(by, "KatalystHub")
								_pc(by, "KatalystHub/dokkodo")
							end
							if type(bz) == "function" then
								local ok = _pc(bz, bw, _ts(bx or ""))
								return ok
							end
							return _F
						end
						function bh.IsFile(bw)
							local fn = bu("isfile")
							if type(fn) == "function" then
								local ok, bx = _pc(fn, bw)
								return ok and bx == _T
							end
							return _F
						end
						function bh.DeleteFile(bw)
							local fn = bu("delfile")
							if type(fn) == "function" then
								local ok = _pc(fn, bw)
								return ok
							end
							return _F
						end
						function bi.Now()
							if type(os) == "table" and type(os.clock) == "function" then
								return os.clock()
							end
							if type(tick) == "function" then
								return tick()
							end
							return 0
						end
						function bi.Trim(s)
							return _ts(s or ""):match("^%s*(.-)%s*$") or ""
						end
						function bi.GetWorkspace()
							if workspace ~= nil then
								return workspace
							end
							return aZ("Workspace")
						end
						function bi.GetCamera()
							local ws = bi.GetWorkspace()
							return ws and ws.CurrentCamera or nil
						end
						function bi.GetChar(bw)
							local bx = bw or bd
							if not bx then
								return nil
							end
							return bx.Character
						end
						function bi.GetRoot(bw)
							local ch = bi.GetChar(bw)
							if not ch or type(ch.FindFirstChild) ~= "function" then
								return nil
							end
							return ch:FindFirstChild("HumanoidRootPart") or ch.PrimaryPart or ch:FindFirstChild("Torso")
						end
						function bi.GetHum(bw)
							local ch = bi.GetChar(bw)
							if not ch or type(ch.FindFirstChildOfClass) ~= "function" then
								return nil
							end
							return ch:FindFirstChildOfClass("Humanoid")
						end
						function bi.GetAnimator(bw)
							local bx = bi.GetHum(bw)
							if not bx or type(bx.FindFirstChildOfClass) ~= "function" then
								return nil
							end
							return bx:FindFirstChildOfClass("Animator")
						end
						function bi.GetBackpack(bw)
							local bx = bw or bd
							if not bx or type(bx.FindFirstChild) ~= "function" then
								return nil
							end
							return bx:FindFirstChild("Backpack")
						end
						function bi.GetPlayerGui(bw)
							local bx = bw or bd
							if not bx or type(bx.FindFirstChild) ~= "function" then
								return nil
							end
							return bx:FindFirstChild("PlayerGui")
						end
						function bi.Notify(bw, bx, by)
							if aT and type(aT.Notify) == "function" then
								_pc(
									aT.Notify,
									aT,
									{ Title = _ts(bw or "Dokkodo"), Description = _ts(bx or ""), Time = _tn(by) or 3 }
								)
							end
						end
						function bi.GetFlag(bw, bx)
							if type(aS.getFlag) == "function" then
								local by = aS.getFlag(bw, nil)
								if by ~= nil then
									return by
								end
							end
							if type(aW) == "table" and aW[bw] ~= nil then
								return aW[bw]
							end
							if aT and type(aT.Options) == "table" then
								local by = aT.Options[bw]
								if type(by) == "table" and by.Value ~= nil then
									return by.Value
								end
							end
							if aT and type(aT.Flags) == "table" and aT.Flags[bw] ~= nil then
								return aT.Flags[bw]
							end
							return bx
						end
						function bi.SetFlag(bw, bx)
							if type(aW) == "table" then
								aW[bw] = bx
							end
							if type(S) == "table" then
								S[bw] = bx
							end
							if aT and type(aT.Options) == "table" then
								local by = aT.Options[bw]
								if type(by) == "table" and type(by.SetValue) == "function" then
									_pc(by.SetValue, by, bx)
								end
							end
						end
						function bi.ConnectSignal(bw, fn)
							if bw == nil or type(fn) ~= "function" then
								return nil
							end
							if type(bw.Connect) ~= "function" and _tf(bw) ~= "RBXScriptSignal" then
								return nil
							end
							local ok, bx = _pc(bw.Connect, bw, fn)
							if ok and bx then
								_tin(M2.Connections, bx)
								return bx
							end
							return nil
						end
						function bi.DisconnectAll()
							for i = #M2.Connections, 1, -1 do
								local bw = M2.Connections[i]
								if bw and type(bw.Disconnect) == "function" then
									_pc(bw.Disconnect, bw)
								end
								M2.Connections[i] = nil
							end
						end
					end
					do
						local bt = { "Humanoids", "Mobs", "Entities", "Enemies", "NPCs", "Live" }
						local bu = {
							"boss",
							"vasto",
							"aizen",
							"ulquiorra",
							"grimmjow",
							"kenpachi",
							"byakuya",
							"yamamoto",
							"yhwach",
							"ichigo",
							"hollow king",
							"menos",
							"adjuchas",
							"raid",
							"yagyu",
							"captain",
							"espada",
							"commander",
							"worldboss",
						}
						local bw = {
							"quest",
							"mission",
							"division",
							"bounty",
							"task",
							"contract",
							"board",
							"sensei",
							"instructor",
						}
						function bi.GetCommunicationFolder()
							if not a4 or type(a4.FindFirstChild) ~= "function" then
								return nil
							end
							return a4:FindFirstChild("Communication")
						end
						function bi.GetCommRemote(bx)
							if type(bx) ~= "string" or #bx == 0 then
								return nil
							end
							local by = "Comm:" .. bx
							local bz = M2.RemoteCache[by]
							if bz and bz.Parent then
								return bz
							end
							local bA = bi.GetCommunicationFolder()
							if bA and type(bA.FindFirstChild) == "function" then
								local bB = bA:FindFirstChild(bx, _T)
								if bB and (bB:IsA("RemoteEvent") or bB:IsA("RemoteFunction")) then
									M2.RemoteCache[by] = bB
									return bB
								end
							end
							if a4 and type(a4.FindFirstChild) == "function" then
								local bB = a4:FindFirstChild(bx, _T)
								if bB and (bB:IsA("RemoteEvent") or bB:IsA("RemoteFunction")) then
									M2.RemoteCache[by] = bB
									return bB
								end
							end
							return nil
						end
						function bi.FindRemote(bx)
							if type(aS.findRemote) == "function" then
								local ok, by = _pc(aS.findRemote, bx)
								if ok and by then
									return by
								end
							end
							if not a4 or type(a4.FindFirstChild) ~= "function" then
								return nil
							end
							local by = a4:FindFirstChild("Remotes")
							if by and type(by.FindFirstChild) == "function" then
								local bz = by:FindFirstChild(bx, _T)
								if bz and (bz:IsA("RemoteEvent") or bz:IsA("RemoteFunction")) then
									return bz
								end
							end
							return bi.GetCommRemote(bx)
						end
						function bi.FireComm(bx, ...)
							local by = bi.GetCommRemote(bx)
							if not by then
								return _F
							end
							local bz = { ... }
							if by:IsA("RemoteEvent") then
								return aY("CommEvent:" .. bx, function()
									by:FireServer(table.unpack(bz))
								end)
							elseif by:IsA("RemoteFunction") then
								return aY("CommFn:" .. bx, function()
									return by:InvokeServer(table.unpack(bz))
								end)
							end
							return _F
						end
						function bi.FireRemote(bx, ...)
							if type(aS.fireRemote) == "function" then
								local ok, by = _pc(aS.fireRemote, bx, ...)
								if ok and by then
									return _T, by
								end
							end
							local by = bi.FindRemote(bx)
							if not by then
								return _F
							end
							local bz = { ... }
							if by:IsA("RemoteEvent") then
								return aY("Rem:" .. bx, function()
									by:FireServer(table.unpack(bz))
								end)
							elseif by:IsA("RemoteFunction") then
								return aY("RemFn:" .. bx, function()
									return by:InvokeServer(table.unpack(bz))
								end)
							end
							return _F
						end
						function bi.FirePrimary(...)
							if type(aS.firePrimaryRemotes) == "function" then
								local ok, bx = _pc(aS.firePrimaryRemotes, ...)
								if ok and bx then
									return _T
								end
							end
							local bx = { ... }
							if bi.FireComm("Input", table.unpack(bx)) then
								return _T
							end
							if bi.FireComm("Character", table.unpack(bx)) then
								return _T
							end
							return bi.FireRemote("Communication", table.unpack(bx))
						end
						function bi.GetInstancePosition(bx)
							if _tf(bx) ~= "Instance" then
								return nil
							end
							if bx:IsA("BasePart") then
								return bx.Position
							elseif bx:IsA("Model") then
								local ok, by = _pc(bx.GetPivot, bx)
								if ok and _tf(by) == "CFrame" then
									return by.Position
								end
								local bz = bx:FindFirstChild("HumanoidRootPart")
									or bx:FindFirstChildWhichIsA("BasePart", _T)
								return bz and bz.Position or nil
							elseif bx:IsA("Attachment") then
								return bx.WorldPosition
							end
							local by = bx:FindFirstChildWhichIsA("BasePart", _T)
							return by and by.Position or nil
						end
						function bi.GetInstanceCFrame(bx)
							if _tf(bx) == "CFrame" then
								return bx
							elseif _tf(bx) == "Vector3" then
								return _cf(bx)
							elseif _tf(bx) ~= "Instance" then
								return nil
							end
							if bx:IsA("BasePart") then
								return bx.CFrame
							elseif bx:IsA("Model") then
								local by = bx:FindFirstChild("HumanoidRootPart")
								if by and by:IsA("BasePart") then
									return by.CFrame
								end
								local ok, bz = _pc(bx.GetPivot, bx)
								if ok and _tf(bz) == "CFrame" then
									return bz
								end
								local bA = bx:FindFirstChildWhichIsA("BasePart", _T)
								return bA and bA.CFrame or nil
							elseif bx:IsA("Attachment") then
								return bx.WorldCFrame
							end
							local by = bx:FindFirstChildWhichIsA("BasePart", _T)
							return by and by.CFrame or nil
						end
						function bi.GetMobLabel(bx)
							if _tf(bx) ~= "Instance" then
								return "Unknown"
							end
							local by = bx:GetAttribute("HollowType")
							if by ~= nil and _ts(by) ~= "" then
								return _ts(by)
							end
							local bz = bx:GetAttribute("NpcName")
							if bz ~= nil and _ts(bz) ~= "" then
								return _ts(bz)
							end
							local bA = bx.Name:match("^(.-)%s*%b[]%s*$")
							if bA and #bA > 0 then
								return bA
							end
							return bx.Name
						end
						function bi.IsMobAlive(bx)
							if _tf(bx) ~= "Instance" or not bx.Parent then
								return _F
							end
							if a0 and a0:GetPlayerFromCharacter(bx) then
								return _F
							end
							local by = bx:FindFirstChildOfClass("Humanoid")
							local bz = bx:FindFirstChild("HumanoidRootPart")
								or bx:FindFirstChild("Torso")
								or bx.PrimaryPart
							if not by or not bz or not bz:IsA("BasePart") then
								return _F
							end
							if by.Health <= 0 then
								return _F
							end
							if bx:GetAttribute("Dead") == _T or bx:GetAttribute("IsDead") == _T then
								return _F
							end
							return _T
						end
						function bi.IsNPCModel(bx)
							if _tf(bx) ~= "Instance" then
								return _F
							end
							if bx:GetAttribute("npcId") ~= nil or bx:GetAttribute("NpcName") ~= nil then
								return _T
							end
							if
								bx:FindFirstChildWhichIsA("ProximityPrompt", _T)
								or bx:FindFirstChildWhichIsA("ClickDetector", _T)
							then
								local by = bx:FindFirstChildOfClass("Humanoid")
								if not by or by.MaxHealth <= 0 or bx:GetAttribute("Friendly") == _T then
									return _T
								end
							end
							return _F
						end
						function bi.IsBossModel(bx)
							if _tf(bx) ~= "Instance" then
								return _F
							end
							if
								bx:GetAttribute("IsBoss") == _T
								or bx:GetAttribute("Boss") == _T
								or bx:GetAttribute("WorldBoss") == _T
								or bx:GetAttribute("RaidBoss") == _T
							then
								return _T
							end
							local by = bi.GetMobLabel(bx):lower()
							local bz = bx.Name:lower()
							for _, kw in _ip(bu) do
								if by:find(kw, 1, _T) or bz:find(kw, 1, _T) then
									return _T
								end
							end
							local bA = bx:FindFirstChildOfClass("Humanoid")
							if bA and bA.MaxHealth >= 2500 then
								return _T
							end
							return _F
						end
						function bi.GetMobModels(bx)
							local by = type(bx) == "table" and bx or {}
							local ws = bi.GetWorkspace()
							if not ws then
								return {}
							end
							local bz = {}
							local bA = {}
							local bB = by.Name
							local bC = by.BossOnly == _T
							local bD = _tn(by.MaxHP) or 0
							local bE = _tn(by.MaxDistance) or 0
							local bF = by.OriginRoot or bi.GetRoot(bd)
							for _, bG in _ip(bt) do
								local bH = ws:FindFirstChild(bG)
								if bH then
									for _, bI in _ip(bH:GetChildren()) do
										if bI:IsA("Model") and not bA[bI] and bi.IsMobAlive(bI) then
											bA[bI] = _T
											if not (bG == "NPCs" and bi.IsNPCModel(bI)) then
												local bJ = bI:FindFirstChildOfClass("Humanoid")
												local bK = bI:FindFirstChild("HumanoidRootPart") or bI.PrimaryPart
												if bJ and bK then
													local bL = bi.GetMobLabel(bI)
													local bM = not bB
														or bB == ""
														or bB == "Any (Closest)"
														or bB == "Any (Closest Boss)"
														or bI.Name == bB
														or bL == bB
													local bN = not bC or bi.IsBossModel(bI)
													local bO = bD <= 0 or bJ.Health <= bD
													local bP = _T
													if bE > 0 and bF then
														bP = (bK.Position - bF.Position).Magnitude <= bE
													end
													if bM and bN and bO and bP then
														_tin(bz, bI)
													end
												end
											end
										end
									end
								end
							end
							return bz
						end
						function bi.GetMobNames()
							local bx = { "Any (Closest)" }
							local by = { ["Any (Closest)"] = _T }
							local bz = {}
							for _, m in _ip(bi.GetMobModels()) do
								local bA = bi.GetMobLabel(m)
								if not by[m.Name] then
									by[m.Name] = _T
									_tin(bz, m.Name)
								end
								if bA ~= m.Name and not by[bA] then
									by[bA] = _T
									_tin(bz, bA)
								end
							end
							table.sort(bz)
							for _, n in _ip(bz) do
								_tin(bx, n)
							end
							return bx
						end
						function bi.GetBossNames()
							local bx = { "Any (Closest Boss)" }
							local by = { ["Any (Closest Boss)"] = _T }
							local bz = {}
							for _, m in _ip(bi.GetMobModels({ BossOnly = _T })) do
								local bA = bi.GetMobLabel(m)
								if not by[bA] then
									by[bA] = _T
									_tin(bz, bA)
								end
							end
							table.sort(bz)
							for _, n in _ip(bz) do
								_tin(bx, n)
							end
							return bx
						end
						function bi.GetNPCIdentifier(bx)
							if _tf(bx) ~= "Instance" then
								return nil
							end
							local a1 = bx:GetAttribute("iwdnc")
							if a1 ~= nil and _ts(a1) ~= "" then
								return _ts(a1)
							end
							local a2 = bx:GetAttribute("npcId")
							if a2 ~= nil and _ts(a2) ~= "" then
								return _ts(a2)
							end
							local a3 = bx:GetAttribute("NpcName")
							if a3 ~= nil and _ts(a3) ~= "" then
								return _ts(a3)
							end
							return bx.Name
						end
						function bi.GetNPCModels()
							local ws = bi.GetWorkspace()
							if not ws then
								return {}
							end
							local bx = {}
							local by = {}
							M2.NPCIndex = {}
							local function bz(bA)
								if not bA then
									return
								end
								for _, bB in _ip(bA:GetDescendants()) do
									if (bB:IsA("Model") or bB:IsA("BasePart")) and not by[bB] then
										local bC = bB:IsA("Model") and a0 and a0:GetPlayerFromCharacter(bB)
										if not bC then
											local bD = bB:FindFirstChildWhichIsA("ProximityPrompt", _T) ~= nil
											local bE = bB:FindFirstChildWhichIsA("ClickDetector", _T) ~= nil
											local bF = bB:GetAttribute("npcId") ~= nil
												or bB:GetAttribute("NpcName") ~= nil
												or bB:GetAttribute("Quest") ~= nil
											local bG = bB.Parent
												and (
													bB.Parent.Name == "NPCs"
													or bB.Parent.Name == "Trainers"
													or bB.Parent.Name == "Quests"
													or bB.Parent.Name == "Shops"
												)
											if bF or (bG and (bD or bE or bB:IsA("Model"))) then
												local cf = bi.GetInstanceCFrame(bB)
												if cf then
													by[bB] = _T
													local bH = bi.GetNPCIdentifier(bB) or bB.Name
													local bI = ""
													local bJ = (bH .. " " .. bB.Name):lower()
													for _, kw in _ip(bw) do
														if bJ:find(kw, 1, _T) then
															bI = " [Quest]"
															break
														end
													end
													if
														bI == "" and (
															bJ:find("trainer", 1, _T) or bJ:find("sensei", 1, _T)
														)
													then
														bI = " [Trainer]"
													end
													local bK = bH .. bI
													local bL = 2
													while M2.NPCIndex[bK] do
														bK = bH .. bI .. " #" .. _ts(bL)
														bL += 1
													end
													M2.NPCIndex[bK] = bB
													_tin(bx, { Key = bK, Name = bH, Instance = bB, CFrame = cf })
												end
											end
										end
									end
								end
							end
							for _, bA in _ip({ "NPCs", "Quests", "Trainers", "Shops", "Interactables", "Dialogue" }) do
								bz(ws:FindFirstChild(bA))
							end
							local bA = ws:FindFirstChild("Areas")
							if bA then
								for _, bB in _ip(bA:GetChildren()) do
									bz(bB:FindFirstChild("NPCs"))
								end
							end
							table.sort(bx, function(a, b)
								return a.Key < b.Key
							end)
							return bx
						end
						function bi.GetNPCNames()
							local bx = {}
							for _, by in _ip(bi.GetNPCModels()) do
								_tin(bx, by.Key)
							end
							if #bx == 0 then
								_tin(bx, "-- No NPCs Found --")
							end
							return bx
						end
						function bi.GetAreasList()
							if type(aS.getAreasList) == "function" then
								local ok, bx = _pc(aS.getAreasList)
								if ok and type(bx) == "table" and #bx > 0 then
									local by = {}
									local bz = {}
									for _, bA in _ip(bx) do
										if not bz[bA] then
											bz[bA] = _T
											_tin(by, bA)
										end
									end
									local ws = bi.GetWorkspace()
									local bA = ws and ws:FindFirstChild("Areas")
									if bA then
										for _, bB in _ip(bA:GetChildren()) do
											if not bz[bB.Name] then
												bz[bB.Name] = _T
												_tin(by, bB.Name)
											end
										end
									end
									return by
								end
							end
							local bx = {}
							local by = {}
							local ws = bi.GetWorkspace()
							local bz = ws and ws:FindFirstChild("Areas")
							if bz then
								for _, c in _ip(bz:GetChildren()) do
									if not by[c.Name] then
										by[c.Name] = _T
										_tin(bx, c.Name)
									end
								end
							end
							local bA = a4 and a4:FindFirstChild("Remotes")
							local bB = bA and bA:FindFirstChild("Areas")
							if bB then
								for k in _pr(bB:GetAttributes()) do
									if not by[k] then
										by[k] = _T
										_tin(bx, k)
									end
								end
								for _, c in _ip(bB:GetChildren()) do
									if not by[c.Name] then
										by[c.Name] = _T
										_tin(bx, c.Name)
									end
								end
							end
							for _, bC in _ip(be) do
								if not by[bC] then
									by[bC] = _T
									_tin(bx, bC)
								end
							end
							return bx
						end
						function bi.GetAreaDestinations(bx)
							local by = {}
							local bz = {}
							local function bA(bB)
								if type(bB) == "string" and #bB > 0 and not bz[bB] then
									bz[bB] = _T
									_tin(by, bB)
								end
							end
							local ws = bi.GetWorkspace()
							local bB = ws and ws:FindFirstChild("Areas")
							local bC = bB and type(bx) == "string" and bB:FindFirstChild(bx)
							if bC then
								local bD = bC:FindFirstChild("Paths")
								if bD then
									if bD:FindFirstChild("Entrance") then
										bA("Entrance")
									end
									if bD:FindFirstChild("Spawn") then
										bA("Spawn")
									end
									local bE = bD:FindFirstChild("Torii")
									if bE then
										local bF = {}
										for _, bG in _ip(bE:GetChildren()) do
											_tin(bF, bG.Name)
										end
										table.sort(bF)
										for _, bG in _ip(bF) do
											bA(bG)
										end
									end
									for _, bF in _ip(bD:GetChildren()) do
										if bF.Name ~= "Torii" then
											bA(bF.Name)
										end
									end
								end
							end
							bA("Entrance")
							bA("Spawn")
							bA("Center")
							return by
						end
						function bi.GetPlayerList(bx)
							local by = {}
							if bx then
								_tin(by, "Any (Closest)")
							end
							if a0 then
								local bz = {}
								for _, p in _ip(a0:GetPlayers()) do
									if p ~= bd then
										_tin(bz, p.Name)
									end
								end
								table.sort(bz)
								for _, n in _ip(bz) do
									_tin(by, n)
								end
							end
							return by
						end
						function bi.FindPlayerByQuery(bx)
							if not a0 then
								return nil
							end
							local q = bi.Trim(bx)
							if #q == 0 or q == "Any (Closest)" or q == "-- None --" or q == "-- Select --" then
								return nil
							end
							local by = a0:FindFirstChild(q)
							if by and by ~= bd then
								return by
							end
							local bz = q:lower()
							for _, p in _ip(a0:GetPlayers()) do
								if p ~= bd then
									if p.Name:lower() == bz or p.DisplayName:lower() == bz then
										return p
									end
								end
							end
							for _, p in _ip(a0:GetPlayers()) do
								if p ~= bd then
									if p.Name:lower():find(bz, 1, _T) or p.DisplayName:lower():find(bz, 1, _T) then
										return p
									end
								end
							end
							return nil
						end
					end
					do
						local bt = "KatalystHub/dokkodo/rejoin_spot.json"
						function bj.SetTempNoclip(bu)
							local bw = bi.GetChar(bd)
							if bu then
								if not bw then
									return
								end
								for _, bx in _ip(bw:GetDescendants()) do
									if bx:IsA("BasePart") then
										if M2.TempNoclipCollide[bx] == nil then
											M2.TempNoclipCollide[bx] = bx.CanCollide
										end
										bx.CanCollide = _F
									end
								end
							else
								for bx, by in _pr(M2.TempNoclipCollide) do
									if bx and bx.Parent then
										_pc(function()
											bx.CanCollide = by
										end)
									end
								end
								table.clear(M2.TempNoclipCollide)
							end
						end
						function bj.CancelTween()
							if M2.ActiveTween then
								_pc(function()
									M2.ActiveTween:Cancel()
								end)
								M2.ActiveTween = nil
								M2.ActiveTweenOwner = nil
							end
							if type(aS.cancelTween) == "function" then
								_pc(aS.cancelTween)
							end
							bh.SetEnvFlag("DKDTween", _F)
							bj.SetTempNoclip(_F)
						end
						function bj.ComputeAttachCFrame(bu, bw, bx, by, bz, bA)
							if not bu then
								return nil
							end
							local m = _ts(bw or bi.GetFlag("FarmMode", "Above"))
							local x = _tn(bx)
							if x == nil then
								x = _tn(bi.GetFlag("FarmOffsetX", 0)) or 0
							end
							local y = _tn(by)
							if y == nil then
								y = _tn(bi.GetFlag("FarmOffsetY", 6)) or 6
							end
							local z = _tn(bz)
							if z == nil then
								z = _tn(bi.GetFlag("FarmOffsetZ", 3)) or 3
							end
							if m == "Below" then
								return bu.CFrame * _cf(x, -_ma(y), z) * _ca(_mr(90), 0, 0)
							elseif m == "Behind" then
								return bu.CFrame * _cf(x, 0, _ma(z))
							elseif m == "In Front" then
								return bu.CFrame * _cf(x, 0, -_ma(z)) * _ca(0, math.pi, 0)
							elseif m == "Orbit" then
								local bB = _tn(bA) or (bi.Now() * 3.2)
								local bC = _mx(_ma(z), 4)
								local ox = math.cos(bB) * bC
								local oz = math.sin(bB) * bC
								local bD = bu.Position + _vn(ox, y * 0.4, oz)
								return _CF.lookAt(bD, bu.Position)
							end
							return bu.CFrame * _cf(x, _ma(y), z) * _ca(_mr(-90), 0, 0)
						end
						function bj.StepGlideTo(bu, bw, dt)
							local bx = bi.GetRoot(bd)
							if not bx or _tf(bu) ~= "CFrame" then
								return _F
							end
							local by = _mc(_tn(bw) or _tn(bi.GetFlag("tweenSpeed", 120)) or 120, 20, 400)
							local bz = _mc(_tn(dt) or 0.016, 0.004, 0.1)
							local bA = bu.Position - bx.Position
							local bB = bA.Magnitude
							bx.AssemblyLinearVelocity = _V3.zero
							bx.AssemblyAngularVelocity = _V3.zero
							if bB <= 3.5 then
								bx.CFrame = bu
								return _T
							end
							if bi.GetFlag("FarmTweenNoclip", _T) then
								bj.SetTempNoclip(_T)
							end
							local bC = bi.GetFlag("AutoTPSafe", _T)
							local bD = _tn(bi.GetFlag("SafeModeHeight", 80)) or 80
							local bE = by * bz
							if bC and bB > 45 and bx.Position.Y < bD - 4 then
								local bF = _mn(bD - bx.Position.Y, bE)
								bx.CFrame = _cf(bx.Position + _vn(0, bF, 0)) * bu.Rotation
								return _F
							end
							local bF = bu.Position
							if bC and bB > 20 then
								bF = _vn(bu.Position.X, _mx(bu.Position.Y, bD), bu.Position.Z)
							end
							local bG = bF - bx.Position
							local bH = bG.Magnitude
							if bH <= bE then
								bx.CFrame = _cf(bF) * bu.Rotation
							else
								bx.CFrame = _cf(bx.Position + bG.Unit * bE) * bu.Rotation
							end
							return _F
						end
						function bj.TravelToCFrame(bu, bw)
							local bx = type(bw) == "table" and bw or {}
							local by = bi.GetRoot(bd)
							if not by or _tf(bu) ~= "CFrame" then
								return _F
							end
							if aW.ActiveTween ~= nil and not bx.Force then
								return _F
							end
							bj.CancelTween()
							local bz = _ts(bx.Method or bi.GetFlag("FarmMethod", "Safe High"))
							local bA = _mc(_tn(bx.Speed or bi.GetFlag("tweenSpeed", 120)) or 120, 20, 400)
							local bB = (bu.Position - by.Position).Magnitude
							if bz == "Instant" or bB <= 12 then
								by.AssemblyLinearVelocity = _V3.zero
								by.CFrame = bu
								return _T
							end
							if bz == "Step Glide" then
								bj.StepGlideTo(bu, bA, 0.05)
								return (bu.Position - by.Position).Magnitude <= 6
							end
							if not a6 then
								by.CFrame = bu
								return _T
							end
							local bC = (bz == "Safe High") and bi.GetFlag("AutoTPSafe", _T)
							local bD = _tn(bi.GetFlag("SafeModeHeight", 80)) or 80
							if bi.GetFlag("FarmTweenNoclip", _T) then
								bj.SetTempNoclip(_T)
							end
							bh.SetEnvFlag("DKDTween", _T)
							local function bE(bF)
								if M2.Unloaded or S.Unloaded or (aT and aT.Unloaded) then
									return _F
								end
								local bG = bi.GetRoot(bd)
								if not bG then
									return _F
								end
								local d = (bF.Position - bG.Position).Magnitude
								if d <= 4 then
									bG.CFrame = bF
									return _T
								end
								local bH = _mc(d / bA, 0.05, 10)
								local tw = a6:Create(bG, _tw(bH, Enum.EasingStyle.Linear), { CFrame = bF })
								M2.ActiveTween = tw
								M2.ActiveTweenOwner = bx.Owner or "Nav"
								tw:Play()
								tw.Completed:Wait()
								if M2.ActiveTween == tw then
									M2.ActiveTween = nil
									M2.ActiveTweenOwner = nil
								end
								return not M2.Unloaded and not S.Unloaded
							end
							if bC and bB > 45 then
								local bF = _mx(by.Position.Y, bD)
								by.AssemblyLinearVelocity = _V3.zero
								by.CFrame = _cf(by.Position.X, bF, by.Position.Z)
								local bG = _cf(bu.Position.X, _mx(bu.Position.Y, bD), bu.Position.Z)
								local ok = bE(bG)
								if ok then
									local bH = bi.GetRoot(bd)
									if bH then
										bH.AssemblyLinearVelocity = _V3.zero
										bH.CFrame = bu
									end
								end
								bh.SetEnvFlag("DKDTween", _F)
								bj.SetTempNoclip(_F)
								return ok
							end
							local ok = bE(bu)
							bh.SetEnvFlag("DKDTween", _F)
							bj.SetTempNoclip(_F)
							return ok
						end
						function bj.SaveSpot(bu, bw)
							local bx = bi.GetRoot(bd)
							if not bx then
								bi.Notify("Saved Spot", "You don't have a character right now", 2)
								return _F
							end
							local cf = bx.CFrame
							if bu == nil or bu == "Default" then
								aW.SavedSpot = cf
							else
								M2.SavedSlots[_ts(bu)] = cf
							end
							bi.Notify("Saved Spot", _ts(bw or ("Saved " .. _ts(bu or "spot"))), 2)
							return _T
						end
						function bj.TeleportToSavedSpot(bu, bw)
							local bx = bi.GetRoot(bd)
							if not bx then
								bi.Notify("TP", "You don't have a character right now", 2)
								return _F
							end
							local cf = (bu == nil or bu == "Default") and aW.SavedSpot or M2.SavedSlots[_ts(bu)]
							if _tf(cf) ~= "CFrame" then
								bi.Notify("TP", "No saved position in " .. _ts(bu or "Default"), 2)
								return _F
							end
							if bw then
								_tks(function()
									bj.TravelToCFrame(cf, { Method = "Safe High", Owner = "SavedSpot" })
								end)
							else
								bx.AssemblyLinearVelocity = _V3.zero
								bx.CFrame = cf
							end
							return _T
						end
						function bj.CopyCoords()
							local bu = bi.GetRoot(bd)
							if not bu then
								bi.Notify("Coordinates", "You don't have a character right now", 2)
								return _F
							end
							local p = bu.Position
							local bw = _sf("%.2f, %.2f, %.2f", p.X, p.Y, p.Z)
							if bh.SetClipboard(bw) then
								bi.Notify("Copied", "Coordinates copied: " .. bw, 2)
								return _T
							end
							bi.Notify("Coordinates", bw, 3)
							return _F
						end
						function bj.SaveRejoinSpot()
							local bu = bi.GetRoot(bd)
							if not bu or not a8 then
								return _F
							end
							local bw = { place = game.PlaceId, at = os.time(), cf = { bu.CFrame:GetComponents() } }
							local ok, bx = _pc(a8.JSONEncode, a8, bw)
							if ok and type(bx) == "string" then
								local by = bh.WriteFile(bt, bx)
								if by then
									bi.Notify("Rejoin Spot", "Saved current spot for rejoin", 2)
								end
								return by
							end
							return _F
						end
						function bj.LoadRejoinSpot(bu)
							if not a8 then
								return _F
							end
							local bw = bh.ReadFile(bt)
							if not bw or #bw == 0 then
								if not bu then
									bi.Notify("Rejoin Spot", "No saved rejoin spot found", 2)
								end
								return _F
							end
							local ok, bx = _pc(a8.JSONDecode, a8, bw)
							if not ok or type(bx) ~= "table" or type(bx.cf) ~= "table" or #bx.cf < 12 then
								return _F
							end
							if bx.place and _tn(bx.place) ~= game.PlaceId then
								if not bu then
									bi.Notify("Rejoin Spot", "Saved spot belongs to another PlaceId", 2)
								end
								return _F
							end
							local by = bi.GetRoot(bd)
							if not by then
								return _F
							end
							local bz, cf = _pc(_CF.new, table.unpack(bx.cf, 1, 12))
							if bz and _tf(cf) == "CFrame" then
								by.AssemblyLinearVelocity = _V3.zero
								by.CFrame = cf
								if not bu then
									bi.Notify("Rejoin Spot", "Restored saved rejoin spot", 2)
								end
								return _T
							end
							return _F
						end
						function bj.ClearRejoinSpot()
							bh.DeleteFile(bt)
							bi.Notify("Rejoin Spot", "Cleared saved rejoin spot", 2)
						end
						function bj.StepSafety(bu)
							if (bu - M2.Timers.Safety) < 0.15 then
								return
							end
							M2.Timers.Safety = bu
							local bw = bi.GetRoot(bd)
							local bx = bi.GetHum(bd)
							if not bw or not bx then
								return
							end
							if
								bx.Health > 0
								and bx.FloorMaterial ~= Enum.Material.Air
								and bw.Position.Y > (_tn(bi.GetFlag("VoidFloorY", -120)) or -120) + 20
							then
								M2.LastSafeGroundCF = bw.CFrame
							end
							if bi.GetFlag("AntiVoid", _F) then
								local by = _tn(bi.GetFlag("VoidFloorY", -120)) or -120
								if bw.Position.Y < by and M2.LastSafeGroundCF then
									bw.AssemblyLinearVelocity = _V3.zero
									bw.CFrame = M2.LastSafeGroundCF + _vn(0, 4, 0)
									bi.Notify("Anti-Void", "Returned to last safe ground", 2)
								end
							end
							if bi.GetFlag("AutoTPHP", _F) and bx.MaxHealth > 0 and bx.Health > 0 then
								local by = (bx.Health / bx.MaxHealth) * 100
								local bz = _tn(bi.GetFlag("HPThreshold", 25)) or 25
								local bA = _tn(bi.GetFlag("HealReturnThreshold", 85)) or 85
								local bB = aW.SavedSpot or M2.SavedSlots["Slot 1"] or M2.LastSafeGroundCF
								if by <= bz and bB and not M2.LowHPTriggered then
									M2.LowHPTriggered = _T
									M2.ReturnSpotCF = bw.CFrame
									bj.CancelTween()
									bw.AssemblyLinearVelocity = _V3.zero
									bw.CFrame = bB
									bi.Notify(
										"Low HP Safety",
										_sf("HP %.0f%% <= %.0f%%, retreated to safe spot", by, bz),
										2
									)
								elseif M2.LowHPTriggered and bi.GetFlag("ReturnAfterHeal", _F) and by >= bA then
									M2.LowHPTriggered = _F
									if M2.ReturnSpotCF then
										bw.AssemblyLinearVelocity = _V3.zero
										bw.CFrame = M2.ReturnSpotCF
										M2.ReturnSpotCF = nil
										bi.Notify("Recovered", "Returned to farm spot", 2)
									end
								elseif M2.LowHPTriggered and by >= _mx(bz + 15, bA) then
									M2.LowHPTriggered = _F
								end
							else
								M2.LowHPTriggered = _F
							end
						end
					end
					do
						function bk.FreezeMob(bt, bu)
							if _tf(bt) ~= "Instance" or not bt.Parent then
								return
							end
							local bw = bt:FindFirstChild("HumanoidRootPart") or bt.PrimaryPart
							local bx = bt:FindFirstChildOfClass("Humanoid")
							if not bw or not bx then
								return
							end
							if bu then
								if not M2.FrozenMobs[bt] then
									M2.FrozenMobs[bt] = { WalkSpeed = bx.WalkSpeed, JumpPower = bx.JumpPower }
								end
								bw.AssemblyLinearVelocity = _V3.zero
								bw.AssemblyAngularVelocity = _V3.zero
								bx.WalkSpeed = 0
								bx.JumpPower = 0
								if bh.IsNetworkOwner(bw) then
									bw.Anchored = _F
								end
							elseif M2.FrozenMobs[bt] then
								local by = M2.FrozenMobs[bt]
								_pc(function()
									bx.WalkSpeed = by.WalkSpeed or 16
									bx.JumpPower = by.JumpPower or 50
								end)
								M2.FrozenMobs[bt] = nil
							end
						end
						function bk.UnfreezeAll()
							for bt, bu in _pr(M2.FrozenMobs) do
								if bt and bt.Parent then
									local bw = bt:FindFirstChildOfClass("Humanoid")
									local bx = bt:FindFirstChild("HumanoidRootPart") or bt.PrimaryPart
									if bw then
										_pc(function()
											bw.WalkSpeed = bu.WalkSpeed or 16
											bw.JumpPower = bu.JumpPower or 50
										end)
									end
									if bx and bx:IsA("BasePart") then
										_pc(function()
											bx.Anchored = _F
										end)
									end
								end
							end
							table.clear(M2.FrozenMobs)
							bh.SetEnvFlag("xDKDFreeze", _F)
						end
						function bk.BringMob(bt, bu, bw)
							if _tf(bt) ~= "Instance" or not bu then
								return _F
							end
							local bx = bt:FindFirstChild("HumanoidRootPart") or bt.PrimaryPart
							if not bx or not bx:IsA("BasePart") then
								return _F
							end
							if not bh.IsNetworkOwner(bx) then
								return _F
							end
							local d = _tn(bw) or 5
							bx.AssemblyLinearVelocity = _V3.zero
							bx.AssemblyAngularVelocity = _V3.zero
							bx.CFrame = bu.CFrame * _cf(0, 0, -d)
							return _T
						end
						function bk.KillMob(bt, bu)
							if _tf(bt) ~= "Instance" or not bt.Parent then
								return _F
							end
							local bw = bt:FindFirstChildOfClass("Humanoid")
							local bx = bt:FindFirstChild("HumanoidRootPart") or bt.PrimaryPart
							if not bw or not bx or bw.Health <= 0 then
								return _F
							end
							if not bh.IsNetworkOwner(bx) then
								return _F
							end
							_pc(function()
								bw.Health = 0
							end)
							if bi.GetFlag("MobVoidKill", _F) then
								local ws = bi.GetWorkspace()
								local by = (ws and ws.FallenPartsDestroyHeight) or -500
								_pc(function()
									bt:PivotTo(_cf(bx.Position.X, by - 100, bx.Position.Z))
								end)
							end
							return _T
						end
						function bk.Step(bt)
							if (bt - M2.Timers.MobControl) < 0.08 then
								return
							end
							M2.Timers.MobControl = bt
							local bu = bi.GetFlag("FreezeMobEnabled", _F)
							local bw = bi.GetFlag("BringMobEnabled", _F)
							local bx = bi.GetFlag("MobBreaker", _F)
							local by = bi.GetFlag("InstaKill", _F)
							bh.SetEnvFlag("xDKDFreeze", bu)
							if not (bu or bw or bx or by) then
								if next(M2.FrozenMobs) ~= nil then
									bk.UnfreezeAll()
								end
								return
							end
							local bz = bi.GetRoot(bd)
							if not bz then
								return
							end
							local bA = _tn(bi.GetFlag("FreezeRange", 50)) or 50
							local bB = _tn(bi.GetFlag("BringRange", 60)) or 60
							local bC = _tn(bi.GetFlag("IKRange", 45)) or 45
							local bD = _tn(bi.GetFlag("IKThreshold", 0)) or 0
							local bE = {}
							for _, m in _ip(bi.GetMobModels()) do
								local r = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart
								local mh = m:FindFirstChildOfClass("Humanoid")
								if r and mh and mh.Health > 0 then
									local d = (r.Position - bz.Position).Magnitude
									if bu and d <= bA then
										bE[m] = _T
										bk.FreezeMob(m, _T)
									elseif M2.FrozenMobs[m] then
										bk.FreezeMob(m, _F)
									end
									if bw and d <= bB then
										bk.BringMob(m, bz, 5)
									end
									if (bx or by) and d <= bC then
										if bx or bD <= 0 or mh.Health <= bD then
											bk.KillMob(m, bz)
										end
									end
								end
							end
							for m in _pr(M2.FrozenMobs) do
								if not bE[m] or not m.Parent then
									bk.FreezeMob(m, _F)
								end
							end
						end
					end
					do
						function bl.SyncCombatFlags(bt)
							if not bi.GetFlag("SyncCombatOnFarm", _T) then
								return
							end
							if bt then
								if not M2.OwnedAutoM1 then
									M2.OwnedAutoM1 = _T
									bh.SetEnvFlag("_DKD_autoM1", _T)
								end
								if not M2.OwnedAutoEquip then
									M2.OwnedAutoEquip = _T
									bh.SetEnvFlag("_DKD_autoEquip", _T)
								end
							else
								if M2.OwnedAutoM1 then
									M2.OwnedAutoM1 = _F
									if not bi.GetFlag("AutoM1", _F) then
										bh.SetEnvFlag("_DKD_autoM1", _F)
									end
								end
								if M2.OwnedAutoEquip then
									M2.OwnedAutoEquip = _F
									if not bi.GetFlag("AutoEquip", _F) then
										bh.SetEnvFlag("_DKD_autoEquip", _F)
									end
								end
							end
						end
						function bl.EquipSelectedWeapon()
							local bt = bi.GetChar(bd)
							local bu = bi.GetHum(bd)
							local bp = bi.GetBackpack(bd)
							if not bt or not bu or not bp then
								return _F
							end
							local bw = bt:FindFirstChildOfClass("Tool")
							if bw then
								return _T
							end
							local bx = _ts(bi.GetFlag("EquipSelect", ""))
							local by = (#bx > 0 and bp:FindFirstChild(bx)) or bp:FindFirstChildOfClass("Tool")
							if by then
								_pc(function()
									bu:EquipTool(by)
								end)
								bi.FireComm("Tools", "Equip", by.Name)
								bi.FirePrimary("Equip", by.Name)
								return _T
							end
							return _F
						end
						function bl.TriggerAttack(bt)
							if (bt - M2.Timers.Attack) < 0.14 then
								return
							end
							M2.Timers.Attack = bt
							if (bt - M2.Timers.Equip) >= 0.45 then
								M2.Timers.Equip = bt
								bl.EquipSelectedWeapon()
							end
							if bi.GetFlag("FarmAutoAttack", _T) then
								bi.FirePrimary("MouseButton1", _T)
								bi.FireComm("Input", "MouseButton1", _T)
								local bu = bi.GetChar(bd)
								local bw = bu and bu:FindFirstChildOfClass("Tool")
								if bw and type(bw.Activate) == "function" then
									_pc(bw.Activate, bw)
								end
							end
							if bi.GetFlag("FarmAutoSkill", _F) and (bt - M2.Timers.SkillSpam) >= 0.9 then
								M2.Timers.SkillSpam = bt
								local bu = _ts(bi.GetFlag("FarmSkillKeys", "Z, X, C"))
								for bw in bu:gmatch("[^,%s]+") do
									local bx = bw:upper()
									bi.FireComm("Abilities", bx)
									bi.FireComm("Input", bx, _T)
									if a9 and type(a9.SendKeyEvent) == "function" then
										local kc = Enum.KeyCode[bx]
										if kc then
											_pc(function()
												a9:SendKeyEvent(_T, kc, _F, game)
												a9:SendKeyEvent(_F, kc, _F, game)
											end)
										end
									end
								end
							end
						end
						function bl.PickBestMob(bt, bu)
							local bw = type(bu) == "table" and bu or {}
							local bx = bw.BossOnly == _T
							local by = bx and _ts(bi.GetFlag("BossSelect", "Any (Closest Boss)"))
								or _ts(bi.GetFlag("MobSelect", "Any (Closest)"))
							local bz = _tn(bi.GetFlag("MobHPThreshold", 0)) or 0
							local bA = bi.GetFlag("PrioritizeBosses", _T)
							local bB = bi.GetFlag("QuestTargetPriority", _T) and M2.QuestState.TargetKeyword ~= ""
							local bC = M2.QuestState.TargetKeyword:lower()
							local bD, bE = nil, math.huge
							for _, m in _ip(bi.GetMobModels({ BossOnly = bx, MaxHP = bz })) do
								local r = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart
								local bF = bi.GetMobLabel(m)
								if r then
									local bG = bx and (by == "Any (Closest Boss)" or bF == by or m.Name == by)
										or (by == "Any (Closest)" or m.Name == by or bF == by)
									if bG then
										local bH = (r.Position - bt.Position).Magnitude
										local bI = bH
										if bA and bi.IsBossModel(m) then
											bI = bI - 5000
										end
										if bB and (m.Name:lower():find(bC, 1, _T) or bF:lower():find(bC, 1, _T)) then
											bI = bI - 2500
										end
										if bI < bE then
											bE = bI
											bD = m
										end
									end
								end
							end
							return bD
						end
						function bl.StepFarm(bt, dt)
							local bu = bi.GetFlag("BossFarmEnabled", _F)
							local bw = bi.GetFlag("AutoFarmMobs", _F)
							local bx = bi.GetFlag("AutoFarmPlrs", _F)
							local by = bi.GetFlag("AttachPlayerEnabled", _F)
							if not (bu or bw or bx or by) then
								bl.SyncCombatFlags(_F)
								M2.Status.Farm = "Idle"
								return
							end
							if M2.LowHPTriggered then
								M2.Status.Farm = "Paused (Low HP Safe)"
								return
							end
							if bi.GetFlag("ChestPauseFarm", _T) and M2.Status.Loot == "Collecting" then
								return
							end
							local bz = bi.GetRoot(bd)
							local bA = bi.GetHum(bd)
							if not bz or not bA or bA.Health <= 0 then
								return
							end
							if aW.ActiveTween ~= nil then
								bl.TriggerAttack(bt)
								return
							end
							if bu then
								bl.SyncCombatFlags(_T)
								local bB = bl.PickBestMob(bz, { BossOnly = _T })
								if bB then
									local br = bB:FindFirstChild("HumanoidRootPart") or bB.PrimaryPart
									local bC = bj.ComputeAttachCFrame(br)
									if bC then
										M2.Status.Farm = "Boss: " .. bi.GetMobLabel(bB)
										bj.StepGlideTo(bC, bi.GetFlag("tweenSpeed", 120), dt)
										bl.TriggerAttack(bt)
										return
									end
								end
								M2.Status.Farm = "Boss: Waiting for spawn"
							end
							if bw then
								bl.SyncCombatFlags(_T)
								local bB = bl.PickBestMob(bz, { BossOnly = _F })
								if bB then
									local mr = bB:FindFirstChild("HumanoidRootPart") or bB.PrimaryPart
									local bC = bj.ComputeAttachCFrame(mr)
									if bC then
										M2.Status.Farm = "Mob: " .. bi.GetMobLabel(bB)
										if
											bi.GetFlag("FarmMethod", "Safe High") == "Step Glide"
											or (bC.Position - bz.Position).Magnitude <= 35
										then
											bj.StepGlideTo(bC, bi.GetFlag("tweenSpeed", 120), dt)
										end
										bl.TriggerAttack(bt)
										return
									end
								end
							end
							if bx then
								bl.SyncCombatFlags(_T)
								local bB = bi.FindPlayerByQuery(bi.GetFlag("PlrSelect", ""))
								if not bB and a0 then
									local bC = math.huge
									for _, p in _ip(a0:GetPlayers()) do
										if p ~= bd then
											local pr = bi.GetRoot(p)
											local ph = bi.GetHum(p)
											if pr and ph and ph.Health > 0 then
												local d = (pr.Position - bz.Position).Magnitude
												if d < bC then
													bC = d
													bB = p
												end
											end
										end
									end
								end
								if bB then
									local tr = bi.GetRoot(bB)
									local th = bi.GetHum(bB)
									if tr and th and th.Health > 0 then
										M2.Status.Farm = "Player: " .. bB.Name
										local bC = bj.ComputeAttachCFrame(tr)
										if bC and (bC.Position - bz.Position).Magnitude <= 35 then
											bj.StepGlideTo(bC, bi.GetFlag("tweenSpeed", 120), dt)
										end
										bl.TriggerAttack(bt)
										return
									end
								end
							end
						end
					end
					do
						local bt = { "quest", "mission", "task", "objective", "bounty" }
						function bm.GetQuestUIState()
							local st = M2.QuestState
							st.ActiveTitle = "None"
							st.ProgressText = ""
							st.CurrentCount = 0
							st.RequiredCount = 0
							st.IsComplete = _F
							st.TargetKeyword = ""
							local pg = bi.GetPlayerGui(bd)
							if not pg then
								return st
							end
							for _, bu in _ip(pg:GetChildren()) do
								if bu:IsA("ScreenGui") and bu.Enabled then
									local bw = bu.Name:lower()
									local bx = _F
									for _, by in _ip(bt) do
										if bw:find(by, 1, _T) then
											bx = _T
											break
										end
									end
									if bx or bu.Name == "HUD" or bu.Name == "MainGui" then
										for _, by in _ip(bu:GetDescendants()) do
											if
												(by:IsA("TextLabel") or by:IsA("TextButton"))
												and by.Visible
												and #by.Text > 0
											then
												local t = by.Text
												local bz = t:lower()
												if
													bz:find("quest", 1, _T)
													or bz:find("defeat", 1, _T)
													or bz:find("kill", 1, _T)
													or bz:find("eliminate", 1, _T)
													or bz:find("hollow", 1, _T)
												then
													if st.ActiveTitle == "None" then
														st.ActiveTitle = t
													end
													local kw = t:match("[Dd]efeat%s+%d+%s+([%a%s]+)")
														or t:match("[Kk]ill%s+%d+%s+([%a%s]+)")
														or t:match("[Ee]liminate%s+%d+%s+([%a%s]+)")
													if kw and #kw > 2 then
														st.TargetKeyword = bi.Trim(kw)
													end
												end
												local bA, bB = t:match("(%d+)%s*/%s*(%d+)")
												if bA and bB then
													st.CurrentCount = _tn(bA) or 0
													st.RequiredCount = _tn(bB) or 0
													st.ProgressText = bA .. "/" .. bB
													if st.RequiredCount > 0 and st.CurrentCount >= st.RequiredCount then
														st.IsComplete = _T
													end
												end
												if
													bz:find("completed", 1, _T)
													or bz:find("turn in", 1, _T)
													or bz:find("return to", 1, _T)
												then
													st.IsComplete = _T
												end
											end
										end
									end
								end
							end
							return st
						end
						function bm.FindQuestNPC(bu)
							local bw = bi.GetNPCModels()
							local bx = bi.GetRoot(bd)
							local by, bz = nil, math.huge
							local bA = bi.Trim(bu):lower()
							for _, bB in _ip(bw) do
								local bC = bB.Key:lower()
								local bD = (#bA > 0 and bA ~= "nearest available" and bC:find(bA, 1, _T) ~= nil)
								local bE = bC:find("[quest]", 1, _T) ~= nil
									or bC:find("mission", 1, _T) ~= nil
									or bC:find("board", 1, _T) ~= nil
								if bD or ((#bA == 0 or bA == "nearest available") and bE) then
									local d = bx and (bB.CFrame.Position - bx.Position).Magnitude or 0
									if d < bz then
										bz = d
										by = bB
									end
								end
							end
							return by
						end
						function bm.InteractWithNPCEntry(bu)
							if not bu or not bu.Instance then
								return _F
							end
							local bw = bu.Instance
							local bx = bw:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if bx then
								bh.FireProximityPrompt(bx)
							end
							local by = bw:FindFirstChildWhichIsA("ClickDetector", _T)
							if by then
								bh.FireClickDetector(by)
							end
							local bz = bi.GetNPCIdentifier(bw)
							if bz then
								bi.FireRemote("Quest", "Accept", bz)
								bi.FireComm("Character", "Interact", bz)
							end
							return _T
						end
						function bm.StepAutoQuest(bu)
							if not bi.GetFlag("AutoQuest", _F) then
								M2.Status.Quest = "Idle"
								return
							end
							if (bu - M2.Timers.Quest) < 1.25 then
								return
							end
							M2.Timers.Quest = bu
							local st = bm.GetQuestUIState()
							local bw = bi.GetRoot(bd)
							if not bw then
								return
							end
							if st.ActiveTitle == "None" or (st.IsComplete and bi.GetFlag("AutoTurnInQuest", _T)) then
								local bx = bm.FindQuestNPC(bi.GetFlag("QuestSelect", "Nearest Available"))
								if bx then
									M2.Status.Quest = st.IsComplete and ("Turning in: " .. bx.Name)
										or ("Taking: " .. bx.Name)
									local d = (bx.CFrame.Position - bw.Position).Magnitude
									if d > 10 then
										bj.StepGlideTo(bx.CFrame * _cf(0, 0, 4), bi.GetFlag("tweenSpeed", 120), 0.25)
									else
										bm.InteractWithNPCEntry(bx)
									end
								else
									M2.Status.Quest = "No quest NPC nearby"
								end
							else
								M2.Status.Quest = st.ActiveTitle
									.. (st.ProgressText ~= "" and (" (" .. st.ProgressText .. ")") or "")
							end
						end
						function bm.StepTrainingAndExecute(bu)
							if bi.GetFlag("AutoMeditateTrain", _F) and (bu - M2.Timers.Train) >= 1.5 then
								M2.Timers.Train = bu
								bi.FireComm("Character", "Meditate", _T)
								bi.FireComm("Kisuc", "Train")
								bi.FireRemote("Train", "Reiatsu")
								if a9 and type(a9.SendKeyEvent) == "function" then
									_pc(function()
										a9:SendKeyEvent(_T, Enum.KeyCode.N, _F, game)
										_tkd(0.04, function()
											_pc(a9.SendKeyEvent, a9, _F, Enum.KeyCode.N, _F, game)
										end)
									end)
								end
							end
							if bi.GetFlag("AutoExecuteDowned", _F) and (bu - M2.Timers.Execute) >= 0.45 then
								M2.Timers.Execute = bu
								local bw = bi.GetRoot(bd)
								if bw then
									for _, m in _ip(bi.GetMobModels()) do
										local r = m:FindFirstChild("HumanoidRootPart")
										local h = m:FindFirstChildOfClass("Humanoid")
										if r and h and (r.Position - bw.Position).Magnitude <= 14 then
											if
												h.Health <= h.MaxHealth * 0.15
												or m:GetAttribute("Downed") == _T
												or m:GetAttribute("Knocked") == _T
											then
												bi.FireComm("Input", "Execute")
												bi.FireComm("Character", "Execute")
												if a9 and type(a9.SendKeyEvent) == "function" then
													_pc(function()
														a9:SendKeyEvent(_T, Enum.KeyCode.B, _F, game)
														a9:SendKeyEvent(_F, Enum.KeyCode.B, _F, game)
													end)
												end
												break
											end
										end
									end
								end
							end
						end
					end
					do
						local bt = {
							"chest",
							"crate",
							"drop",
							"loot",
							"hogyoku",
							"orb",
							"scroll",
							"relic",
							"gift",
							"bag",
							"fragment",
						}
						function bn.ApplyStreamerChestMask(bu)
							local pg = bi.GetPlayerGui(bd)
							if not pg then
								return
							end
							local bw = pg:FindFirstChild("ChestUI")
							if bw then
								local bx = bw:FindFirstChild("Container")
								local by = bx and bx:FindFirstChild("PlayerName")
								if by and by:IsA("GuiObject") then
									by.Visible = not bu
								end
							end
						end
						function bn.MatchesLootFilter(bu, bw, bx)
							if _tf(bu) ~= "Instance" or not bu.Parent then
								return _F
							end
							if
								bu:GetAttribute("Opened") == _T
								or bu:GetAttribute("Claimed") == _T
								or bu:GetAttribute("Collected") == _T
							then
								return _F
							end
							local by = bu.Name:lower()
							local bz = by:find("chest", 1, _T) ~= nil or by:find("crate", 1, _T) ~= nil
							if bz and bw then
								return _T
							end
							if bx then
								for _, kw in _ip(bt) do
									if kw ~= "chest" and kw ~= "crate" and by:find(kw, 1, _T) then
										return _T
									end
								end
							end
							return _F
						end
						function bn.ScanLootTargets(bu)
							local ws = bi.GetWorkspace()
							if not ws or not bu then
								return {}
							end
							local bw = bi.GetFlag("AutoChests", _F)
							local bx = bi.GetFlag("AutoCollectDrops", _F)
							local by = _tn(bi.GetFlag("LootRange", 350)) or 350
							local bz = bi.Now()
							local bA = {}
							local bB = {}
							local function bC(bD)
								if bB[bD] then
									return
								end
								if M2.VisitedLoot[bD] and (bz - M2.VisitedLoot[bD]) < 15 then
									return
								end
								if not bn.MatchesLootFilter(bD, bw, bx) then
									return
								end
								local cf = bi.GetInstanceCFrame(bD)
								if not cf then
									return
								end
								local bE = (cf.Position - bu.Position).Magnitude
								if bE <= by then
									bB[bD] = _T
									_tin(bA, { Instance = bD, CFrame = cf, Distance = bE })
								end
							end
							for _, bD in _ip({ "Chests", "Drops", "Loot", "Items", "WorldDrops", "Spawns", "Effects" }) do
								local bE = ws:FindFirstChild(bD)
								if bE then
									for _, bF in _ip(bE:GetChildren()) do
										bC(bF)
									end
								end
							end
							for _, bD in _ip(ws:GetChildren()) do
								if bD:IsA("Model") or bD:IsA("BasePart") then
									bC(bD)
								end
							end
							table.sort(bA, function(a, b)
								return a.Distance < b.Distance
							end)
							return bA
						end
						function bn.CollectItem(bu, bw)
							if not bu or not bu.Instance or not bu.Instance.Parent then
								return _F
							end
							local bx = bu.Instance
							local cf = bu.CFrame
							local by = bw and (cf.Position - bw.Position).Magnitude or 0
							if by > 10 then
								if bi.GetFlag("DKDChestTween", _T) then
									bj.StepGlideTo(cf * _cf(0, 3, 0), bi.GetFlag("tweenSpeed", 120), 0.12)
									return _F
								elseif bw then
									bw.AssemblyLinearVelocity = _V3.zero
									bw.CFrame = cf * _cf(0, 3, 0)
								end
							end
							local bz = _F
							local bA = bx:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if bA then
								bz = bh.FireProximityPrompt(bA) or bz
							end
							local bB = bx:FindFirstChildWhichIsA("ClickDetector", _T)
							if bB then
								bz = bh.FireClickDetector(bB) or bz
							end
							local bC = bx:IsA("BasePart") and bx or bx:FindFirstChildWhichIsA("BasePart", _T)
							if bC and bC:FindFirstChildOfClass("TouchTransmitter") then
								bz = bh.FireTouchInterest(bC, bw) or bz
							end
							if bz then
								M2.VisitedLoot[bx] = bi.Now()
							end
							return bz
						end
						function bn.CollectNow()
							local bu = bi.GetRoot(bd)
							if not bu then
								bi.Notify("Loot", "You don't have a character right now", 2)
								return 0
							end
							local bw = 0
							for _, bx in _ip(bn.ScanLootTargets(bu)) do
								if bn.CollectItem(bx, bu) then
									bw += 1
									_tkw(0.15)
								end
							end
							bi.Notify("Loot", "Interacted with " .. _ts(bw) .. " loot targets", 2)
							return bw
						end
						function bn.Step(bu)
							local bw = bi.GetFlag("AutoChests", _F)
							local bx = bi.GetFlag("AutoCollectDrops", _F)
							bh.SetEnvFlag("DKDChestTween", bi.GetFlag("DKDChestTween", _T))
							if not (bw or bx) then
								M2.Status.Loot = "Idle"
								return
							end
							local by = _mx(_tn(bi.GetFlag("ChestDelay", 0.65)) or 0.65, 0.15)
							if (bu - M2.Timers.Loot) < by then
								return
							end
							M2.Timers.Loot = bu
							local bz = bi.GetRoot(bd)
							if not bz then
								M2.Status.Loot = "Waiting for character"
								return
							end
							local bA = bn.ScanLootTargets(bz)
							if #bA == 0 then
								M2.Status.Loot = "Scanning (0 nearby)"
								return
							end
							M2.Status.Loot = "Collecting"
							bn.CollectItem(bA[1], bz)
						end
					end
					do
						function bo.RefreshAreasAndDests(bt)
							local bu = bi.GetAreasList()
							if aT and type(aT.Options) == "table" then
								local bw = aT.Options.TravelArea
								if bw and type(bw.SetValues) == "function" then
									_pc(bw.SetValues, bw, bu)
								end
								local bx = _ts(bi.GetFlag("TravelArea", bu[1] or "Soul Society"))
								local by = bi.GetAreaDestinations(bx)
								aW.AreaDestinations[bx] = by
								local bz = aT.Options.TravelDest
								if bz and type(bz.SetValues) == "function" then
									_pc(bz.SetValues, bz, by)
									if #by > 0 and not _tfd(by, _ts(bz.Value or "")) then
										_pc(bz.SetValue, bz, by[1], _T)
										aW.TravelDest = by[1]
									end
								end
							end
							if bt then
								bi.Notify("Travel", "Areas & Torii destinations refreshed", 2)
							end
						end
						function bo.ResolveDestinationCFrame(bt, bu)
							local ws = bi.GetWorkspace()
							local bw = ws and ws:FindFirstChild("Areas")
							local bx = bw and type(bt) == "string" and bw:FindFirstChild(bt)
							if not bx then
								return nil
							end
							local by = bx:FindFirstChild("Paths")
							if by and type(bu) == "string" and #bu > 0 then
								local bz = by:FindFirstChild(bu)
								if bz then
									return bi.GetInstanceCFrame(bz)
								end
								local bA = by:FindFirstChild("Torii")
								if bA then
									local bB = bA:FindFirstChild(bu)
									if bB then
										return bi.GetInstanceCFrame(bB)
									end
								end
							end
							if by and by:FindFirstChild("Entrance") then
								return bi.GetInstanceCFrame(by:FindFirstChild("Entrance"))
							end
							return bi.GetInstanceCFrame(bx)
						end
						function bo.TeleportToEntrance(bt)
							local bu = _ts(bt or bi.GetFlag("TravelArea", "Soul Society"))
							local cf = bo.ResolveDestinationCFrame(bu, "Entrance")
							local bw = bi.GetRoot(bd)
							if cf and bw then
								bj.CancelTween()
								bw.AssemblyLinearVelocity = _V3.zero
								bw.CFrame = cf + _vn(0, 3, 0)
								bi.Notify("Travel", "Teleported to " .. bu .. " entrance", 2)
								return _T
							end
							bi.FireRemote("Travel", { Area = bu, Destination = "Entrance" })
							bi.Notify("Travel", "Requested entrance travel to " .. bu, 2)
							return _F
						end
						function bo.TravelToArea(bt, bu, bw)
							local bx = _ts(bt or bi.GetFlag("TravelArea", "Soul Society"))
							local by = _ts(bu or bi.GetFlag("TravelDest", "Entrance"))
							if #bx == 0 then
								bi.Notify("Travel", "Select area first", 2)
								return _F
							end
							local cf = bo.ResolveDestinationCFrame(bx, by)
							if cf then
								local bz = bw
								if bz == nil then
									bz = bi.GetFlag("TravelUseTween", _T)
								end
								if bz then
									_tks(function()
										bj.TravelToCFrame(
											cf + _vn(0, 3, 0),
											{ Method = "Safe High", Owner = "AreaTravel" }
										)
									end)
								else
									local bA = bi.GetRoot(bd)
									if bA then
										bA.AssemblyLinearVelocity = _V3.zero
										bA.CFrame = cf + _vn(0, 3, 0)
									end
								end
							end
							bi.FireRemote("Travel", { Area = bx, Destination = by })
							bi.Notify("Travel", "Traveling to " .. bx .. " (" .. by .. ")", 3)
							return _T
						end
						function bo.RefreshNPCList(bt)
							local bu = bi.GetNPCNames()
							if aT and type(aT.Options) == "table" then
								local bw = aT.Options.NPCSelect
								if bw and type(bw.SetValues) == "function" then
									_pc(bw.SetValues, bw, bu)
									if #bu > 0 and (not bw.Value or bw.Value == "") then
										_pc(bw.SetValue, bw, bu[1], _T)
										aW.NPCSelect = bu[1]
									end
								end
							end
							if bt then
								bi.Notify("NPCs", "Found " .. _ts(#bu) .. " NPCs", 2)
							end
							return bu
						end
						function bo.TeleportToNPC(bt, bu)
							local bw = _ts(bt or bi.GetFlag("NPCSelect", ""))
							if #bw == 0 or bw == "-- No NPCs Found --" then
								bi.Notify("NPC", "Select an NPC first", 2)
								return _F
							end
							if not M2.NPCIndex[bw] then
								bi.GetNPCModels()
							end
							local bx = M2.NPCIndex[bw]
							if not bx or not bx.Parent then
								bi.Notify("NPC", "NPC not loaded right now", 2)
								return _F
							end
							local cf = bi.GetInstanceCFrame(bx)
							if not cf then
								return _F
							end
							local by = cf * _cf(0, 2, 4)
							local bz = bi.GetFlag("TravelUseTween", _T)
							_tks(function()
								if bz then
									bj.TravelToCFrame(by, { Method = "Safe High", Owner = "NPCTP" })
								else
									local bA = bi.GetRoot(bd)
									if bA then
										bA.AssemblyLinearVelocity = _V3.zero
										bA.CFrame = by
									end
								end
								if bu then
									_tkw(0.15)
									bm.InteractWithNPCEntry({ Instance = bx, Name = bw })
								end
							end)
							bi.Notify("NPC", "Going to " .. bw, 2)
							return _T
						end
					end
					do
						local bt = {
							"Rank",
							"Division",
							"Race",
							"HollowType",
							"ZanpakutoState",
							"ElementLevel",
							"ElementMastery",
							"Reiatsu",
							"Prestige",
							"Kills",
							"Deaths",
							"KillStreak",
							"Wins",
							"MissionExperience",
							"RankExperience",
							"HogyokuFragments",
							"RaidWins",
							"RaidLosses",
							"RaidStreak",
							"RaidKills",
							"RaidExperience",
							"RaidLevel",
							"RaidRank",
						}
						local bu = {
							["goku"] = {
								Shirt = "rbxassetid://14218523102",
								Pants = "rbxassetid://14219489601",
								Color = _cr(255, 145, 45),
							},
							["gojo"] = {
								Shirt = "rbxassetid://14321102147",
								Pants = "rbxassetid://14219489601",
								Color = _cr(60, 170, 255),
							},
							["toji"] = {
								Shirt = "rbxassetid://14321102147",
								Pants = "rbxassetid://14219489601",
								Color = _cr(45, 45, 55),
							},
							["luffy"] = {
								Shirt = "rbxassetid://14218523102",
								Pants = "rbxassetid://14219489601",
								Color = _cr(230, 65, 65),
							},
							["naruto"] = {
								Shirt = "rbxassetid://14218523102",
								Pants = "rbxassetid://14219489601",
								Color = _cr(255, 165, 35),
							},
							["guts"] = {
								Shirt = "rbxassetid://14321102147",
								Pants = "rbxassetid://14219489601",
								Color = _cr(35, 35, 40),
							},
							["yoruichi"] = {
								Shirt = "rbxassetid://14218523102",
								Pants = "rbxassetid://14219489601",
								Color = _cr(190, 95, 255),
							},
							["aizen"] = {
								Shirt = "rbxassetid://14321102147",
								Pants = "rbxassetid://14219489601",
								Color = _cr(165, 95, 255),
							},
							["zero two"] = {
								Shirt = "rbxassetid://14218523102",
								Pants = "rbxassetid://14219489601",
								Color = _cr(255, 110, 155),
							},
							["vasto lorde"] = {
								Shirt = "rbxassetid://14321102147",
								Pants = "rbxassetid://14219489601",
								Color = _cr(235, 235, 245),
							},
						}
						function bq.ReadDetailedStats(bw)
							if not bw then
								return { "Select a player first" }
							end
							local bx = {}
							_tin(bx, _sf("Player: %s (@%s)", bw.DisplayName, bw.Name))
							local by = bi.GetChar(bw)
							local bz = bi.GetHum(bw)
							local bA = bi.GetRoot(bw)
							local bB = bi.GetRoot(bd)
							if bz then
								_tin(bx, _sf("HP: %d/%d", _mf(bz.Health), _mf(bz.MaxHealth)))
							end
							if bA and bB then
								_tin(bx, _sf("Dist: %.0fm", (bA.Position - bB.Position).Magnitude))
							end
							if by then
								local bC = by:FindFirstChildOfClass("Tool")
								if bC then
									_tin(bx, "Weapon: " .. bC.Name)
								end
							end
							for _, k in _ip(bt) do
								local v = bw:GetAttribute(k)
								if v == nil and by then
									v = by:GetAttribute(k)
								end
								if v == nil then
									for _, bC in _ip({ "leaderstats", "Data", "Stats" }) do
										local bD = bw:FindFirstChild(bC)
										local bE = bD and bD:FindFirstChild(k, _T)
										if bE and bE:IsA("ValueBase") then
											v = bE.Value
											break
										end
									end
								end
								if v ~= nil and _ts(v) ~= "" then
									_tin(bx, k .. ": " .. _ts(v))
								end
							end
							if ba and type(ba.GetCountryRegionForPlayerAsync) == "function" then
								local bC, bD = _pc(ba.GetCountryRegionForPlayerAsync, ba, bw)
								if bC and type(bD) == "string" and #bD > 0 then
									_tin(bx, "Region: " .. bD)
								end
							end
							return bx
						end
						function bq.UpdateStatsDisplay(bw)
							local bx = bw or bi.FindPlayerByQuery(bi.GetFlag("StatsTarget", ""))
							local by = bq.ReadDetailedStats(bx)
							if M2.StatsPreviewLabel and type(M2.StatsPreviewLabel.SetText) == "function" then
								_pc(M2.StatsPreviewLabel.SetText, M2.StatsPreviewLabel, _tcc(by, " | "))
							end
							return by
						end
						function bq.SetSpectate(bw, bx)
							local by = bi.GetCamera()
							if not by then
								return _F
							end
							if M2.SpectateCharConn then
								_pc(function()
									M2.SpectateCharConn:Disconnect()
								end)
								M2.SpectateCharConn = nil
							end
							if not bw then
								aW.Spectating = _F
								M2.SpectatingTarget = nil
								local bz = bi.GetHum(bd)
								if bz then
									by.CameraSubject = bz
									by.CameraType = Enum.CameraType.Custom
								end
								return _T
							end
							local bz = bx or bi.FindPlayerByQuery(bi.GetFlag("StatsTarget", ""))
							if not bz then
								bi.Notify("Spectate", "Select a player first", 2)
								return _F
							end
							local bA = bi.GetHum(bz)
							if not bA then
								bi.Notify("Spectate", "Target has no active character", 2)
								return _F
							end
							aW.Spectating = _T
							M2.SpectatingTarget = bz
							by.CameraSubject = bA
							by.CameraType = Enum.CameraType.Custom
							if bz.CharacterAdded then
								M2.SpectateCharConn = bz.CharacterAdded:Connect(function(bB)
									if not aW.Spectating or M2.SpectatingTarget ~= bz or M2.Unloaded or S.Unloaded then
										return
									end
									_tkw(0.2)
									local bC = bB and bB:FindFirstChildOfClass("Humanoid")
									local bD = bi.GetCamera()
									if bC and bD and aW.Spectating and M2.SpectatingTarget == bz then
										bD.CameraSubject = bC
										bD.CameraType = Enum.CameraType.Custom
									end
								end)
							end
							bi.Notify("Spectate", "Watching " .. bz.DisplayName, 2)
							return _T
						end
						function bq.TeleportToPlayer(bw, bx)
							local by = bw or bi.FindPlayerByQuery(bi.GetFlag("StatsTarget", ""))
							if not by then
								bi.Notify("TP", "Select a player first", 2)
								return _F
							end
							local tr = bi.GetRoot(by)
							if not tr then
								bi.Notify("TP", "Player not spawned right now", 2)
								return _F
							end
							local bz = tr.CFrame * _cf(0, 0, 3)
							if bx then
								_tks(function()
									bj.TravelToCFrame(bz, { Method = "Safe High", Owner = "PlayerTP" })
								end)
							else
								local bA = bi.GetRoot(bd)
								if bA then
									bA.AssemblyLinearVelocity = _V3.zero
									bA.CFrame = bz
								end
							end
							bi.Notify("TP", "TP'd to " .. by.DisplayName, 2)
							return _T
						end
						function bq.ApplyMorph(bw)
							local bx = _ts(bw or bi.GetFlag("MorphSelect", "Gojo"))
							if bx == "None" or #bx == 0 then
								bq.ResetMorph()
								return _F
							end
							local by = bi.GetChar(bd)
							if not by then
								bi.Notify("Morph", "You don't have a character right now", 2)
								return _F
							end
							if not M2.OrigMorphBackup then
								local bz = by:FindFirstChildOfClass("Shirt")
								local bA = by:FindFirstChildOfClass("Pants")
								M2.OrigMorphBackup = {
									ShirtTemplate = bz and bz.ShirtTemplate or "",
									PantsTemplate = bA and bA.PantsTemplate or "",
									HadShirt = bz ~= nil,
									HadPants = bA ~= nil,
								}
							end
							local bz = by:FindFirstChildOfClass("Shirt") or _iw("Shirt", by)
							local bA = by:FindFirstChildOfClass("Pants") or _iw("Pants", by)
							local bB = bu[bx:lower()] or bu["gojo"]
							bz.ShirtTemplate = bB.Shirt
							bA.PantsTemplate = bB.Pants
							local hl = by:FindFirstChild("ZeroMorphHighlight")
							if not hl then
								hl = _iw("Highlight")
								hl.Name = "ZeroMorphHighlight"
								hl.Parent = by
							end
							hl.FillColor = bB.Color
							hl.OutlineColor = bB.Color
							hl.FillTransparency = 0.85
							hl.OutlineTransparency = 0.35
							hl.Adornee = by
							bi.Notify("Morph", "Applied local morph: " .. bx, 2)
							return _T
						end
						function bq.ResetMorph()
							local bw = bi.GetChar(bd)
							if bw then
								local hl = bw:FindFirstChild("ZeroMorphHighlight")
								if hl then
									_pc(hl.Destroy, hl)
								end
								if M2.OrigMorphBackup then
									local bx = bw:FindFirstChildOfClass("Shirt")
									local by = bw:FindFirstChildOfClass("Pants")
									if bx then
										if M2.OrigMorphBackup.HadShirt then
											bx.ShirtTemplate = M2.OrigMorphBackup.ShirtTemplate
										else
											_pc(bx.Destroy, bx)
										end
									end
									if by then
										if M2.OrigMorphBackup.HadPants then
											by.PantsTemplate = M2.OrigMorphBackup.PantsTemplate
										else
											_pc(by.Destroy, by)
										end
									end
								end
							end
							M2.OrigMorphBackup = nil
							if aW.OrigAppearance and type(aS.resetMorph) == "function" then
								_pc(aS.resetMorph)
							end
						end
						function bq.SetScale(bw, bx)
							local by = bi.GetChar(bd)
							if not by then
								return _F
							end
							local bz = _mc(_tn(bx) or 1, 0.3, 5)
							for _, bA in _ip({ "BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale" }) do
								local nv = by:FindFirstChild(bA)
								if nv and nv:IsA("NumberValue") then
									if M2.SavedBodyScales[bA] == nil then
										M2.SavedBodyScales[bA] = nv.Value
									end
									nv.Value = bw and bz or (M2.SavedBodyScales[bA] or 1)
								end
							end
							if not bw then
								table.clear(M2.SavedBodyScales)
							end
							return _T
						end
						function bq.SetBigHead(bw)
							local bx = bi.GetChar(bd)
							if not bx then
								return _F
							end
							local hs = bx:FindFirstChild("HeadScale")
							if hs and hs:IsA("NumberValue") then
								if M2.OrigHeadScale == nil then
									M2.OrigHeadScale = hs.Value
								end
								hs.Value = bw and 3 or (M2.OrigHeadScale or 1)
								if not bw then
									M2.OrigHeadScale = nil
								end
								return _T
							end
							return _F
						end
						function bq.SetInvisible(bw)
							local bx = bi.GetChar(bd)
							if not bx then
								return _F
							end
							if bw then
								for _, d in _ip(bx:GetDescendants()) do
									if (d:IsA("BasePart") or d:IsA("Decal")) and d.Name ~= "HumanoidRootPart" then
										if M2.SavedTransparency[d] == nil then
											M2.SavedTransparency[d] = d.Transparency
										end
										d.Transparency = 1
									end
								end
							else
								for by, bz in _pr(M2.SavedTransparency) do
									if by and by.Parent then
										_pc(function()
											by.Transparency = bz
										end)
									end
								end
								table.clear(M2.SavedTransparency)
							end
							return _T
						end
						function bq.SetFreeze(bw)
							local bx = bi.GetRoot(bd)
							if bx then
								_pc(function()
									bx.Anchored = bw == _T
								end)
							end
						end
						function bq.SetSit(bw)
							local bx = bi.GetHum(bd)
							if bx then
								_pc(function()
									bx.Sit = bw == _T
								end)
							end
						end
						function bq.SetRagdoll(bw)
							local bx = bi.GetHum(bd)
							if bx then
								_pc(function()
									bx.PlatformStand = bw == _T
								end)
							end
						end
						function bq.LaunchSelf(bw)
							local bx = bi.GetRoot(bd)
							if not bx then
								bi.Notify("Launch", "You don't have a character right now", 2)
								return _F
							end
							local up = bw and 1400 or 320
							local by = bw and 30 or 80
							bx.AssemblyLinearVelocity = _vn(math.random(-by, by), up, math.random(-by, by))
							return _T
						end
						function bq.VoidReset()
							local bw = bi.GetChar(bd)
							local bx = bi.GetHum(bd)
							local by = bi.GetRoot(bd)
							local ws = bi.GetWorkspace()
							local bz = (ws and ws.FallenPartsDestroyHeight) or -500
							if bx then
								bx.Health = 0
							end
							if bw and by then
								_pc(function()
									bw:PivotTo(_cf(by.Position.X, bz - 100, by.Position.Z))
								end)
							end
						end
						function bq.Step(bw, dt)
							local bx = bi.GetRoot(bd)
							local by = bi.GetHum(bd)
							if bi.GetFlag("CharFreeze", _F) and bx and not bx.Anchored then
								bx.Anchored = _T
							end
							if bi.GetFlag("CharSit", _F) and by and not by.Sit then
								by.Sit = _T
							end
							if bi.GetFlag("CharRagdoll", _F) and by and not by.PlatformStand then
								by.PlatformStand = _T
							end
							if bi.GetFlag("CharSpin", _F) and bx then
								local bz = _tn(bi.GetFlag("CharSpinSpeed", 24)) or 24
								M2.SpinAngle = (M2.SpinAngle + bz * (dt or 0.016)) % (math.pi * 2)
								bx.CFrame = _cf(bx.Position) * _ca(0, M2.SpinAngle, 0)
							end
							if bi.GetFlag("AttachPlayerEnabled", _F) and bx then
								local bz = bi.FindPlayerByQuery(bi.GetFlag("StatsTarget", ""))
									or bi.FindPlayerByQuery(bi.GetFlag("PlrSelect", ""))
								if bz then
									local tr = bi.GetRoot(bz)
									local th = bi.GetHum(bz)
									if tr and th and th.Health > 0 then
										local bA = _ts(bi.GetFlag("AttachPlayerMode", "Behind"))
										local bB = _tn(bi.GetFlag("AttachPlayerDist", 4)) or 4
										local cf = bj.ComputeAttachCFrame(tr, bA, 0, bB, bB)
										if cf then
											bj.StepGlideTo(cf, bi.GetFlag("tweenSpeed", 160), dt)
											M2.Status.Player = "Attached: " .. bz.Name
										end
									end
								else
									M2.Status.Player = "No target selected"
								end
							else
								M2.Status.Player = "Idle"
							end
							if bi.GetFlag("AutoRefreshStats", _F) and (bw - M2.Timers.Stats) >= 1.5 then
								M2.Timers.Stats = bw
								bq.UpdateStatsDisplay()
							end
						end
					end
					do
						function bs.IsMissingControl(bt)
							if not aT then
								return _F
							end
							local bu = aT.Options
							local bw = aT.Toggles
							return (type(bu) ~= "table" or bu[bt] == nil) and (type(bw) ~= "table" or bw[bt] == nil)
						end
						function bs.SafeAddToggle(bt, bu, bw)
							if bt and bs.IsMissingControl(bu) and type(bt.AddToggle) == "function" then
								_tin(M2.RegisteredControls, bu)
								return bt:AddToggle(bu, bw)
							end
							return nil
						end
						function bs.SafeAddDropdown(bt, bu, bw)
							if bt and bs.IsMissingControl(bu) and type(bt.AddDropdown) == "function" then
								_tin(M2.RegisteredControls, bu)
								return bt:AddDropdown(bu, bw)
							end
							return nil
						end
						function bs.SafeAddSlider(bt, bu, bw)
							if bt and bs.IsMissingControl(bu) and type(bt.AddSlider) == "function" then
								_tin(M2.RegisteredControls, bu)
								return bt:AddSlider(bu, bw)
							end
							return nil
						end
						function bs.SafeAddInput(bt, bu, bw)
							if bt and bs.IsMissingControl(bu) and type(bt.AddInput) == "function" then
								_tin(M2.RegisteredControls, bu)
								return bt:AddInput(bu, bw)
							end
							return nil
						end
						if aV.FarmTab then
							local bt = bs.IsMissingControl("BossFarmEnabled")
								or bs.IsMissingControl("AutoQuest")
								or bs.IsMissingControl("AutoMeditateTrain")
								or bs.IsMissingControl("FarmMethod")
							if bt then
								local bu = aV.FarmTab:AddGroupbox("Boss, Quest & Training", "crown")
								M2.FarmStatusLabel = bu:AddLabel("Farm: Idle | Quest: Idle")
								bs.SafeAddToggle(bu, "BossFarmEnabled", {
									Text = "Autofarm Bosses",
									Description = "Targets loaded world/raid bosses automatically",
									Default = _F,
									Callback = function(v)
										aW.BossFarmEnabled = v
										S.BossFarmEnabled = v
										if not v then
											bj.CancelTween()
										end
									end,
								})
								bs.SafeAddDropdown(bu, "BossSelect", {
									Text = "Target Boss",
									Values = bi.GetBossNames(),
									Default = "Any (Closest Boss)",
									Callback = function(v)
										aW.BossSelect = _ts(v or "Any (Closest Boss)")
										S.BossSelect = aW.BossSelect
									end,
								})
								if type(bu.AddButton) == "function" then
									bu:AddButton({
										Text = "Refresh Bosses",
										Callback = function()
											if
												aT
												and aT.Options
												and aT.Options.BossSelect
												and aT.Options.BossSelect.SetValues
											then
												aT.Options.BossSelect:SetValues(bi.GetBossNames())
											end
										end,
									})
								end
								bs.SafeAddToggle(bu, "PrioritizeBosses", {
									Text = "Prioritize Bosses",
									Default = _T,
									Callback = function(v)
										aW.PrioritizeBosses = v
										S.PrioritizeBosses = v
									end,
								})
								bs.SafeAddDropdown(bu, "FarmMethod", {
									Text = "Traversal Method",
									Description = "How farm movement travels between targets",
									Values = { "Safe High", "Linear", "Step Glide", "Instant" },
									Default = "Safe High",
									Callback = function(v)
										aW.FarmMethod = _ts(v or "Safe High")
										S.FarmMethod = aW.FarmMethod
									end,
								})
								bs.SafeAddToggle(bu, "FarmAutoSkill", {
									Text = "Auto Farm Skills",
									Description = "Casts skills listed below while farming",
									Default = _F,
									Callback = function(v)
										aW.FarmAutoSkill = v
										S.FarmAutoSkill = v
									end,
								})
								bs.SafeAddInput(bu, "FarmSkillKeys", {
									Text = "Skill Keys",
									Default = "Z, X, C",
									Placeholder = "Z, X, C, V",
									Callback = function(v)
										aW.FarmSkillKeys = _ts(v or "Z, X, C")
										S.FarmSkillKeys = aW.FarmSkillKeys
									end,
								})
								bs.SafeAddToggle(bu, "AutoQuest", {
									Text = "Auto Quest",
									Description = "Accepts, prioritizes targets, and turns in quests",
									Default = _F,
									Callback = function(v)
										aW.AutoQuest = v
										S.AutoQuest = v
									end,
								})
								bs.SafeAddInput(bu, "QuestSelect", {
									Text = "Quest NPC Filter",
									Default = "Nearest Available",
									Placeholder = "Nearest Available",
									Callback = function(v)
										aW.QuestSelect = _ts(v or "Nearest Available")
										S.QuestSelect = aW.QuestSelect
									end,
								})
								bs.SafeAddToggle(bu, "AutoMeditateTrain", {
									Text = "Auto Meditate / Train",
									Description = "Triggers Reiatsu / meditation training on loop",
									Default = _F,
									Callback = function(v)
										aW.AutoMeditateTrain = v
										S.AutoMeditateTrain = v
									end,
								})
								bs.SafeAddToggle(bu, "AutoExecuteDowned", {
									Text = "Auto Execute Downed",
									Default = _F,
									Callback = function(v)
										aW.AutoExecuteDowned = v
										S.AutoExecuteDowned = v
									end,
								})
							end
							local bu = bs.IsMissingControl("AutoChests")
								or bs.IsMissingControl("DKDChestTween")
								or bs.IsMissingControl("AutoCollectDrops")
							if bu then
								local bw = aV.FarmTab:AddGroupbox("Chests & World Loot", "package")
								bs.SafeAddToggle(bw, "AutoChests", {
									Text = "Auto Chests",
									Description = "Travels to and opens nearby chests & crates",
									Default = _F,
									Callback = function(v)
										aW.AutoChests = v
										S.AutoChests = v
									end,
								})
								bs.SafeAddToggle(bw, "DKDChestTween", {
									Text = "Tween to Chests",
									Default = _T,
									Callback = function(v)
										aW.DKDChestTween = v
										S.DKDChestTween = v
									end,
								})
								bs.SafeAddToggle(bw, "AutoCollectDrops", {
									Text = "Auto Collect Drops",
									Description = "Picks up Hogyoku fragments, orbs, scrolls & drops",
									Default = _F,
									Callback = function(v)
										aW.AutoCollectDrops = v
										S.AutoCollectDrops = v
									end,
								})
								bs.SafeAddSlider(bw, "LootRange", {
									Text = "Loot Scan Range",
									Default = 350,
									Min = 50,
									Max = 2500,
									Decimals = 0,
									Callback = function(v)
										aW.LootRange = _tn(v) or 350
										S.LootRange = aW.LootRange
									end,
								})
								bs.SafeAddSlider(bw, "ChestDelay", {
									Text = "Loot Delay (s)",
									Default = 0.65,
									Min = 0.2,
									Max = 3.0,
									Decimals = 2,
									Callback = function(v)
										aW.ChestDelay = _tn(v) or 0.65
										S.ChestDelay = aW.ChestDelay
									end,
								})
								if type(bw.AddButton) == "function" then
									bw:AddButton({
										Text = "Collect Nearby Loot Now",
										Callback = function()
											_tks(bn.CollectNow)
										end,
									})
								end
							end
							local bw = bs.IsMissingControl("ReturnAfterHeal")
								or bs.IsMissingControl("AntiVoid")
								or bs.IsMissingControl("AutoRejoinSpot")
							if bw then
								local bx = aV.FarmTab:AddGroupbox("Safety & Rejoin Recovery", "shield")
								bs.SafeAddToggle(bx, "ReturnAfterHeal", {
									Text = "Return After Healing",
									Description = "Returns to your farm spot after Low HP recovery",
									Default = _F,
									Callback = function(v)
										aW.ReturnAfterHeal = v
										S.ReturnAfterHeal = v
									end,
								})
								bs.SafeAddSlider(bx, "HealReturnThreshold", {
									Text = "Return HP (%)",
									Default = 85,
									Min = 40,
									Max = 100,
									Decimals = 0,
									Callback = function(v)
										aW.HealReturnThreshold = _tn(v) or 85
										S.HealReturnThreshold = aW.HealReturnThreshold
									end,
								})
								bs.SafeAddToggle(bx, "AntiVoid", {
									Text = "Anti Void",
									Description = "Teleports back to last safe ground if falling under floor",
									Default = _F,
									Callback = function(v)
										aW.AntiVoid = v
										S.AntiVoid = v
									end,
								})
								bs.SafeAddSlider(bx, "VoidFloorY", {
									Text = "Void Floor Y",
									Default = -120,
									Min = -500,
									Max = 0,
									Decimals = 0,
									Callback = function(v)
										aW.VoidFloorY = _tn(v) or -120
										S.VoidFloorY = aW.VoidFloorY
									end,
								})
								bs.SafeAddToggle(bx, "MobVoidKill", {
									Text = "Void Kill Owned Mobs",
									Description = "Pivots network-owned mobs into void on InstaKill",
									Default = _F,
									Callback = function(v)
										aW.MobVoidKill = v
										S.MobVoidKill = v
									end,
								})
								bs.SafeAddToggle(bx, "AutoRejoinSpot", {
									Text = "Auto Load Rejoin Spot",
									Default = _F,
									Callback = function(v)
										aW.AutoRejoinSpot = v
										S.AutoRejoinSpot = v
									end,
								})
								if type(bx.AddButton) == "function" then
									bx:AddButton({
										Text = "Save Rejoin Spot",
										Callback = function()
											bj.SaveRejoinSpot()
										end,
									})
									bx:AddButton({
										Text = "Load Rejoin Spot",
										Callback = function()
											bj.LoadRejoinSpot(_F)
										end,
									})
								end
							end
						end
						if aV.TravelTab then
							local bt = bs.IsMissingControl("TravelUseTween")
								or bs.IsMissingControl("NPCSelect")
								or bs.IsMissingControl("SavedSlotSelect")
							if bt then
								local bu = aV.TravelTab:AddGroupbox("NPCs, Trainers & Waypoints", "map-pin")
								bs.SafeAddToggle(bu, "TravelUseTween", {
									Text = "Safe Tween Travel",
									Description = "Glides safely to NPCs, Torii gates & waypoints",
									Default = _T,
									Callback = function(v)
										aW.TravelUseTween = v
										S.TravelUseTween = v
									end,
								})
								bs.SafeAddDropdown(bu, "NPCSelect", {
									Text = "NPC / Trainer / Quest",
									Values = bi.GetNPCNames(),
									Default = bi.GetNPCNames()[1],
									Callback = function(v)
										aW.NPCSelect = _ts(v or "")
										S.NPCSelect = aW.NPCSelect
									end,
								})
								if type(bu.AddButton) == "function" then
									bu:AddButton({
										Text = "Refresh NPCs",
										Callback = function()
											bo.RefreshNPCList(_T)
										end,
									})
									bu:AddButton({
										Text = "TP to NPC",
										Callback = function()
											bo.TeleportToNPC(aW.NPCSelect, _F)
										end,
									})
									bu:AddButton({
										Text = "TP & Interact NPC",
										Callback = function()
											bo.TeleportToNPC(aW.NPCSelect, _T)
										end,
									})
									bu:AddButton({
										Text = "Smart Area Travel (Torii/Path)",
										Callback = function()
											bo.TravelToArea(
												bi.GetFlag("TravelArea", "Soul Society"),
												bi.GetFlag("TravelDest", "Entrance"),
												bi.GetFlag("TravelUseTween", _T)
											)
										end,
									})
								end
								bs.SafeAddDropdown(bu, "SavedSlotSelect", {
									Text = "Saved Spot Slot",
									Values = { "Slot 1", "Slot 2", "Slot 3" },
									Default = "Slot 1",
									Callback = function(v)
										aW.SavedSlotSelect = _ts(v or "Slot 1")
										S.SavedSlotSelect = aW.SavedSlotSelect
									end,
								})
								if type(bu.AddButton) == "function" then
									bu:AddButton({
										Text = "Save to Slot",
										Callback = function()
											bj.SaveSpot(bi.GetFlag("SavedSlotSelect", "Slot 1"))
										end,
									})
									bu:AddButton({
										Text = "TP to Slot",
										Callback = function()
											bj.TeleportToSavedSpot(
												bi.GetFlag("SavedSlotSelect", "Slot 1"),
												bi.GetFlag("TravelUseTween", _T)
											)
										end,
									})
								end
							end
						end
						if aV.PlayersTab then
							local bt = bs.IsMissingControl("AttachPlayerEnabled")
								or bs.IsMissingControl("AutoRefreshStats")
							if bt then
								local bu = aV.PlayersTab:AddGroupbox("Target Attach & Extended Stats", "target")
								M2.StatsPreviewLabel =
									bu:AddLabel("Select a player in Inspector to view full Dokkodo stats")
								bs.SafeAddToggle(bu, "AttachPlayerEnabled", {
									Text = "Attach / Follow Target Player",
									Default = _F,
									Callback = function(v)
										aW.AttachPlayerEnabled = v
										S.AttachPlayerEnabled = v
									end,
								})
								bs.SafeAddDropdown(bu, "AttachPlayerMode", {
									Text = "Attach Position",
									Values = { "Behind", "Above", "Below", "In Front", "Orbit" },
									Default = "Behind",
									Callback = function(v)
										aW.AttachPlayerMode = _ts(v or "Behind")
										S.AttachPlayerMode = aW.AttachPlayerMode
									end,
								})
								bs.SafeAddSlider(bu, "AttachPlayerDist", {
									Text = "Attach Distance",
									Default = 4,
									Min = 1,
									Max = 25,
									Decimals = 1,
									Callback = function(v)
										aW.AttachPlayerDist = _tn(v) or 4
										S.AttachPlayerDist = aW.AttachPlayerDist
									end,
								})
								bs.SafeAddToggle(bu, "AutoRefreshStats", {
									Text = "Live Refresh Stats",
									Default = _F,
									Callback = function(v)
										aW.AutoRefreshStats = v
										S.AutoRefreshStats = v
									end,
								})
								if type(bu.AddButton) == "function" then
									bu:AddButton({
										Text = "Read Full Dokkodo Stats",
										Callback = function()
											local bw = bq.UpdateStatsDisplay()
											bi.Notify("Player Stats", _tcc(bw, " | "), 5)
										end,
									})
									bu:AddButton({
										Text = "Copy Player Stats",
										Callback = function()
											local bw = bq.UpdateStatsDisplay()
											if bh.SetClipboard(_tcc(bw, "\n")) then
												bi.Notify("Copied", "Player stats copied to clipboard", 2)
											end
										end,
									})
								end
							end
							local bu = bs.IsMissingControl("CharScaleEnabled")
								or bs.IsMissingControl("CharInvisible")
								or bs.IsMissingControl("CharSpin")
							if bu then
								local bw = aV.PlayersTab:AddGroupbox("Character Tuning & Self", "user")
								bs.SafeAddToggle(bw, "CharScaleEnabled", {
									Text = "Custom Scale (R15)",
									Default = _F,
									Callback = function(v)
										aW.CharScaleEnabled = v
										S.CharScaleEnabled = v
										bq.SetScale(v, bi.GetFlag("CharScaleValue", 1))
									end,
								})
								bs.SafeAddSlider(bw, "CharScaleValue", {
									Text = "Scale Factor",
									Default = 1.0,
									Min = 0.3,
									Max = 4.0,
									Decimals = 2,
									Callback = function(v)
										aW.CharScaleValue = _tn(v) or 1.0
										S.CharScaleValue = aW.CharScaleValue
										if bi.GetFlag("CharScaleEnabled", _F) then
											bq.SetScale(_T, aW.CharScaleValue)
										end
									end,
								})
								bs.SafeAddToggle(bw, "CharBigHead", {
									Text = "Big Head",
									Default = _F,
									Callback = function(v)
										aW.CharBigHead = v
										S.CharBigHead = v
										bq.SetBigHead(v)
									end,
								})
								bs.SafeAddToggle(bw, "CharInvisible", {
									Text = "Client Invisible",
									Default = _F,
									Callback = function(v)
										aW.CharInvisible = v
										S.CharInvisible = v
										bq.SetInvisible(v)
									end,
								})
								bs.SafeAddToggle(bw, "CharFreeze", {
									Text = "Freeze Self",
									Default = _F,
									Callback = function(v)
										aW.CharFreeze = v
										S.CharFreeze = v
										bq.SetFreeze(v)
									end,
								})
								bs.SafeAddToggle(bw, "CharSit", {
									Text = "Force Sit",
									Default = _F,
									Callback = function(v)
										aW.CharSit = v
										S.CharSit = v
										bq.SetSit(v)
									end,
								})
								bs.SafeAddToggle(bw, "CharRagdoll", {
									Text = "Ragdoll (PlatformStand)",
									Default = _F,
									Callback = function(v)
										aW.CharRagdoll = v
										S.CharRagdoll = v
										bq.SetRagdoll(v)
									end,
								})
								bs.SafeAddToggle(bw, "CharSpin", {
									Text = "Spin Character",
									Default = _F,
									Callback = function(v)
										aW.CharSpin = v
										S.CharSpin = v
									end,
								})
								bs.SafeAddSlider(bw, "CharSpinSpeed", {
									Text = "Spin Speed",
									Default = 24,
									Min = 2,
									Max = 120,
									Decimals = 0,
									Callback = function(v)
										aW.CharSpinSpeed = _tn(v) or 24
										S.CharSpinSpeed = aW.CharSpinSpeed
									end,
								})
								if type(bw.AddButton) == "function" then
									bw:AddButton({
										Text = "Launch Upward",
										Callback = function()
											bq.LaunchSelf(_F)
										end,
									})
									bw:AddButton({
										Text = "Super Launch",
										Callback = function()
											bq.LaunchSelf(_T)
										end,
									})
									bw:AddButton({
										Text = "Void Reset",
										Callback = function()
											bq.VoidReset()
										end,
									})
								end
							end
						end
						if aT and type(aT.Options) == "table" then
							local bt = aT.Options.TravelArea
							if bt and type(bt.OnChanged) == "function" and not M2.HookedOptions.TravelArea then
								M2.HookedOptions.TravelArea = _T
								_pc(bt.OnChanged, bt, function(bu)
									local bw = _ts(bu or "Soul Society")
									local bx = bi.GetAreaDestinations(bw)
									aW.AreaDestinations[bw] = bx
									local by = aT.Options.TravelDest
									if by and type(by.SetValues) == "function" then
										_pc(by.SetValues, by, bx)
										if #bx > 0 then
											_pc(by.SetValue, by, bx[1], _T)
											aW.TravelDest = bx[1]
										end
									end
								end)
							end
							local bu = aT.Options.StatsTarget
							if bu and type(bu.OnChanged) == "function" and not M2.HookedOptions.StatsTarget then
								M2.HookedOptions.StatsTarget = _T
								_pc(bu.OnChanged, bu, function(bw)
									aW.StatsTarget = _ts(bw or "")
									bq.UpdateStatsDisplay()
								end)
							end
							local bw = aT.Options.StreamerMode
							if bw and type(bw.OnChanged) == "function" and not M2.HookedOptions.StreamerMode then
								M2.HookedOptions.StreamerMode = _T
								_pc(bw.OnChanged, bw, function(bx)
									bn.ApplyStreamerChestMask(bx == _T)
								end)
							end
						end
						bo.RefreshAreasAndDests(_F)
						if a0 then
							local function bt()
								if M2.Unloaded or S.Unloaded then
									return
								end
								local bu = bi.GetPlayerList(_F)
								if aT and type(aT.Options) == "table" then
									for _, bw in _ip({ "StatsTarget", "PlrSelect", "ESPTargetPlayer" }) do
										local bx = aT.Options[bw]
										if bx and type(bx.SetValues) == "function" then
											_pc(bx.SetValues, bx, bu)
										end
									end
								end
							end
							bi.ConnectSignal(a0.PlayerAdded, function()
								task.defer(bt)
							end)
							bi.ConnectSignal(a0.PlayerRemoving, function(bu)
								if bu == M2.SpectatingTarget then
									bq.SetSpectate(_F)
								end
								task.defer(bt)
							end)
						end
						local pg = bi.GetPlayerGui(bd)
						if pg and pg.ChildAdded then
							bi.ConnectSignal(pg.ChildAdded, function(bt)
								if bt and bt.Name == "ChestUI" and bi.GetFlag("StreamerMode", _F) then
									task.defer(function()
										bn.ApplyStreamerChestMask(_T)
									end)
								end
							end)
						end
						if bd and bd.CharacterAdded then
							bi.ConnectSignal(bd.CharacterAdded, function()
								if M2.Unloaded or S.Unloaded then
									return
								end
								table.clear(M2.SavedTransparency)
								table.clear(M2.SavedBodyScales)
								table.clear(M2.TempNoclipCollide)
								_tkw(0.3)
								if M2.Unloaded or S.Unloaded then
									return
								end
								if bi.GetFlag("CharScaleEnabled", _F) then
									bq.SetScale(_T, bi.GetFlag("CharScaleValue", 1))
								end
								if bi.GetFlag("CharBigHead", _F) then
									bq.SetBigHead(_T)
								end
								if bi.GetFlag("CharInvisible", _F) then
									bq.SetInvisible(_T)
								end
								if bi.GetFlag("AutoRejoinSpot", _F) then
									bj.LoadRejoinSpot(_T)
								end
							end)
						end
						if not M2.HooksRegistered then
							M2.HooksRegistered = _T
							_tin(S.StepHooks, {
								name = "Dokkd_FarmTravelPlayers",
								fn = function(dt)
									if M2.Unloaded or S.Unloaded or (aT and aT.Unloaded) then
										return
									end
									local bt = bi.Now()
									aY("Mod02.Safety", bj.StepSafety, bt)
									aY("Mod02.MobControl", bk.Step, bt)
									aY("Mod02.Quests", bm.StepAutoQuest, bt)
									aY("Mod02.Training", bm.StepTrainingAndExecute, bt)
									aY("Mod02.Loot", bn.Step, bt)
									aY("Mod02.Farm", bl.StepFarm, bt, dt)
									aY("Mod02.Players", bq.Step, bt, dt)
									if M2.FarmStatusLabel and (bt - M2.Timers.DropdownSync) >= 0.6 then
										M2.Timers.DropdownSync = bt
										_pc(function()
											M2.FarmStatusLabel:SetText(
												_sf(
													"Farm: %s | Quest: %s | Loot: %s",
													_ts(M2.Status.Farm),
													_ts(M2.Status.Quest),
													_ts(M2.Status.Loot)
												)
											)
										end)
									end
								end,
							})
							_tin(S.UnloadHooks, function()
								M2.Unloaded = _T
								M2.HooksRegistered = _F
								bj.CancelTween()
								bl.SyncCombatFlags(_F)
								bk.UnfreezeAll()
								bq.SetSpectate(_F)
								bq.ResetMorph()
								bq.SetScale(_F)
								bq.SetBigHead(_F)
								bq.SetInvisible(_F)
								bq.SetFreeze(_F)
								bq.SetSit(_F)
								bq.SetRagdoll(_F)
								bn.ApplyStreamerChestMask(_F)
								bi.DisconnectAll()
								bh.SetEnvFlag("DKDChestTween", _F)
								bh.SetEnvFlag("xDKDFreeze", _F)
								bh.SetEnvFlag("DKDTween", _F)
							end)
						end
					end
				end
			end)()
			if type(aR) == "function" then
				aR(aQ)
			end
		end
		do
			local aR = (function()
				return function(aS)
					if type(aS) ~= "table" then
						return
					end
					local aT = aS.Library
					local aU = aS.Window
					local aV = aS.Tabs or {}
					local S = aS.S or {}
					local aW = aS.State or {}
					local aX = aS.Connections or {}
					local aY = aS.PlayerESPObjects or {}
					local aZ = aS.MobESPObjects or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.State = S.State or aW
					S.Connections = S.Connections or aX
					local function a0(a4)
						if type(a4) ~= "string" then
							return nil
						end
						if type(_G) == "table" then
							local a5 = _rg(_G, a4)
							if a5 ~= nil then
								return a5
							end
							local a6 = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(a6) == "function" then
								local ok, a7 = _pc(a6)
								if ok and type(a7) == "table" then
									local a8 = _rg(a7, a4)
									if a8 ~= nil then
										return a8
									end
								end
							end
						end
						return nil
					end
					local function a4()
						local a5 = a0("getgenv")
						if type(a5) == "function" then
							local ok, a6 = _pc(a5)
							if ok and type(a6) == "table" then
								return a6
							end
						end
						return _G
					end
					local function a5(a6)
						if game and type(game.GetService) == "function" then
							local ok, a7 = _pc(game.GetService, game, a6)
							if ok and a7 then
								return a7
							end
						end
						return nil
					end
					local a6 = aS.Players or a5("Players")
					local a7 = aS.ReplicatedStorage or a5("ReplicatedStorage")
					local a8 = aS.RunService or a5("RunService")
					local a9 = aS.UserInputService or a5("UserInputService")
					local a_ = aS.TweenService or a5("TweenService")
					local ba = aS.Lighting or a5("Lighting")
					local bc = aS.TeleportService or a5("TeleportService")
					local bd = aS.HttpService or a5("HttpService")
					local be = aS.VirtualUser or a5("VirtualUser")
					local bf = aS.VirtualInputManager or a5("VirtualInputManager")
					local bh = a5("GuiService")
					local bi = a5("Stats")
					local bj = a5("CoreGui")
					local bk = a5("ScriptContext")
					local bl = a5("MarketplaceService")
					local bm = aS.LocalPlayer or (a6 and a6.LocalPlayer)
					local bn = aS.CLEAN_SLUG or "Dokkd"
					local bo = aS.safeCall
						or function(bq, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, bs, bt = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:" .. _ts(bn) .. ":M03:" .. _ts(bq) .. "] " .. _ts(bs))
							end
							return ok, bs, bt
						end
					local bq = aS.clearConnection
						or function(bs)
							local bt = aX[bs]
							if
								bt
								and (
									_tf(bt) == "RBXScriptConnection"
									or (type(bt) == "table" and type(bt.Disconnect) == "function")
								)
							then
								_pc(function()
									bt:Disconnect()
								end)
							end
							aX[bs] = nil
						end
					local bs = aS.getFlag
						or function(bt, bu)
							if type(aW) == "table" and aW[bt] ~= nil then
								return aW[bt]
							end
							if aT and aT.Flags and aT.Flags[bt] ~= nil then
								return aT.Flags[bt]
							end
							if
								aT
								and aT.Options
								and type(aT.Options[bt]) == "table"
								and aT.Options[bt].Value ~= nil
							then
								return aT.Options[bt].Value
							end
							if
								aT
								and aT.Toggles
								and type(aT.Toggles[bt]) == "table"
								and aT.Toggles[bt].Value ~= nil
							then
								return aT.Toggles[bt].Value
							end
							return bu
						end
					local function bt(bu)
						if not aT then
							return _F
						end
						local bw = aT.Options
						local bx = aT.Toggles
						return (bw == nil or bw[bu] == nil) and (bx == nil or bx[bu] == nil)
					end
					local function bu(bw, bx, by, bz)
						if aT and type(aT.Notify) == "function" then
							_pc(
								aT.Notify,
								aT,
								{ Title = _ts(bw or "Katalyst"), Description = _ts(bx or ""), Time = _tn(by) or 3, Type = bz }
							)
						end
					end
					local function bw()
						local bx = a0("request") or a0("http_request")
						if type(bx) == "function" then
							return bx
						end
						local by = a0("syn")
						if type(by) == "table" and type(by.request) == "function" then
							return by.request
						end
						local bz = a0("http")
						if type(bz) == "table" and type(bz.request) == "function" then
							return bz.request
						end
						local bA = a0("fluxus")
						if type(bA) == "table" and type(bA.request) == "function" then
							return bA.request
						end
						return nil
					end
					local function bx(by, fn)
						_tin(S.StepHooks, { name = by, fn = fn })
					end
					local function by(bz, fn)
						_tin(S.RenderHooks, { name = bz, fn = fn })
					end
					local function bz(fn)
						_tin(S.UnloadHooks, fn)
					end
					local bA = {
						SlimetimeEnabled = _T,
						StreamProofESP = _F,
						ESPGlow = _T,
						ESPTracers = _F,
						TracerThick = 1.4,
						BoxType = "2D",
						GlowT1 = 0.72,
						GlowT2 = 0.72,
						BoxTopColor = aW.PlayerESPColor or _cr(0, 220, 255),
						BoxBotColor = _cr(255, 255, 255),
						ChamsColor = _cr(255, 255, 255),
						ChamsFillT = 0.55,
						ESPOutlineColor = _cr(0, 0, 0),
						ESPShowArmor = _T,
						ESPShowInfo = _T,
						EspFont = "JetBrains Mono",
						ESPFontSize = 13,
						ESPThrottle = 0,
						ItemESP = _F,
						ItemESPColor = _cr(255, 215, 85),
						ChestESP = _F,
						ChestESPColor = _cr(255, 165, 65),
						AreaESP = _F,
						AreaESPColor = _cr(130, 220, 255),
						NpcESP = _F,
						NpcESPColor = _cr(145, 255, 165),
						WorldESPDist = 3500,
						BrightVal = 2,
						ForceTime = _F,
						ForceHour = 14,
						InfZoom = _F,
						FreeCamSens = 0.25,
						FollowCursor = _F,
						CursorColor = _cr(0, 220, 255),
						GraphicsOptimizer = _F,
						HidePlayers = _F,
						Disable3DRendering = _F,
						HideScreenAFK = _F,
						FPSCapEnabled = _F,
						FPSCap = 60,
						FreezeChar = _F,
						SitChar = _F,
						SpinChar = _F,
						SpinSpeed = 24,
						StaffAlert = _T,
						StaffAutoHop = _F,
						StaffAutoLeave = _F,
						CombatProximityAlert = _F,
						ProximityDist = 65,
						IdleKeepAlive = _F,
						IdleInterval = 120,
						AutoRejoinDisconnect = _F,
						ServerBrowserOrder = "Smallest",
						ServerMinPlayers = 0,
						ServerMaxPlayers = 100,
						HopTo = "Smallest",
						HopTimer = _F,
						HopTimerMinutes = 30,
						ServerLink = "",
						WebhookURL = "",
						WebhookStaffAlert = _F,
						WebhookProximity = _F,
						WebhookServerHop = _F,
						WebhookDeath = _F,
					}
					for k, v in _pr(bA) do
						if aW[k] == nil then
							aW[k] = v
						end
					end
					local bB = aS.STAFF_ROLES
						or {
							"Trial",
							"Moderator",
							"Mod",
							"Junior Mod",
							"Senior Mod",
							"Head Admin",
							"HeadAdmin",
							"Admin",
							"Developer",
							"Developers",
							"Co-Creator",
							"Creator",
							"Owner",
							"Staff",
							"Tester",
						}
					local M3 = {
						Slimetime = {
							Holder = nil,
							Cache = {},
							WhitelistMap = {},
							HidePredicates = {},
							FilterActive = _F,
							EspFontEnum = Enum.Font.Code,
							EspFontFace = nil,
							LastUpdateAt = 0,
						},
						MobESP = { Cache = {}, Hue = 0 },
						WorldESP = { Items = {}, Chests = {}, Areas = {}, NPCs = {}, DrawingVisible = _F },
						Lighting = {
							Saved = nil,
							SavedPostEffects = {},
							SavedTerrainWave = nil,
							OrigDisabledEffects = {},
							SavedParticles = {},
						},
						Camera = {
							SavedFOV = nil,
							SavedMaxZoom = nil,
							FreecamYaw = 0,
							FreecamPitch = 0,
							FreecamCF = nil,
							SavedCamType = nil,
							SavedSubject = nil,
							LastCamRef = nil,
						},
						Crosshair = {
							Gui = nil,
							CursorFrame = nil,
							Dot = nil,
							Ring = nil,
							Horiz = nil,
							Vert = nil,
							WasMouseIconEnabled = _T,
							HidMouseIcon = _F,
						},
						Movement = {
							FlyBV = nil,
							FlyBG = nil,
							FlyRoot = nil,
							LastFallFireAt = 0,
							LastSpeedBindActive = _F,
							LastFlyBindActive = _F,
							LastNoclipAt = 0,
							SpinAngle = 0,
						},
						Raknet = { FakeLagHook = nil, DesyncHook = nil, FakeLagQueue = {}, FakeLagRunning = _F, DesyncActive = _F },
						Streamer = { OrigGuiText = {}, OrigChestNameVisible = nil, OrigDialogueText = {}, DescendantConn = nil },
						Staff = { FlaggedUserIds = {}, LastAutoActionAt = 0, JoinConn = nil },
						Proximity = { AlertedCombat = {}, LastAlertAt = {} },
						Idle = { LastPulseAt = 0, IdledConn = nil, LoopRunning = _F },
						Rejoin = { ErrorConn = nil, TpFailConn = nil, SpotRestored = _F, LastRejoinAt = 0 },
						ServerBrowser = {
							PublicServers = {},
							ServerLabelMap = {},
							SelectedServerLabel = nil,
							RecentServers = {},
							RecentLabelMap = {},
							SelectedRecentLabel = nil,
							PlaceName = "Dokkodo",
							HopTargetAt = 0,
							LastHopTick = 0,
						},
						Webhook = { LastSentAt = {}, DeathConn = nil, CharConn = nil, LastDeathAt = 0 },
						AfkBanner = { Gui = nil },
						HidePlayers = { HiddenParts = {} },
						Labels = {},
						StepAcc = { WorldEsp = 0, MobEsp = 0, Staff = 0, Proximity = 0, Perf = 0, Status = 0, Idle = 0, HopTimer = 0 },
					}
					local bC = aS.VisualsExt or {}
					local bD = aS.MoveExt or {}
					local function bE()
						if type(os) == "table" and type(os.clock) == "function" then
							return os.clock()
						end
						return tick()
					end
					local function bF()
						return workspace and workspace.CurrentCamera or nil
					end
					local function bG(bH)
						if _tf(bH) == "Instance" then
							if bH:IsA("Player") then
								return bH.Character
							elseif bH:IsA("Model") then
								return bH
							end
						end
						return bm and bm.Character or nil
					end
					local function bH(bI)
						local bJ = bG(bI)
						if not bJ then
							return nil
						end
						return bJ:FindFirstChild("HumanoidRootPart")
							or bJ.PrimaryPart
							or bJ:FindFirstChildWhichIsA("BasePart")
					end
					local function bI(bJ)
						local bK = bG(bJ)
						if not bK then
							return nil
						end
						return bK:FindFirstChildOfClass("Humanoid")
					end
					local function bJ()
						local bK = a0("gethui")
						if type(bK) == "function" then
							local ok, ui = _pc(bK)
							if ok and _tf(ui) == "Instance" then
								return ui
							end
						end
						if bj then
							return bj
						end
						if bm then
							return bm:FindFirstChild("PlayerGui")
						end
						return nil
					end
					local function bK(bL)
						local n = _tn(bL) or 0
						local bM = _ma(n)
						if bM >= 1e9 then
							return _sf("%.2fB", n / 1e9)
						elseif bM >= 1e6 then
							return _sf("%.2fM", n / 1e6)
						elseif bM >= 1e3 then
							return _sf("%.1fK", n / 1e3)
						end
						return _ts(_mf(n))
					end
					local function bL(bM)
						local s = _mx(0, _mf(_tn(bM) or 0))
						if s >= 3600 then
							return _sf("%dh %02dm", _mf(s / 3600), _mf((s % 3600) / 60))
						elseif s >= 60 then
							return _sf("%dm %02ds", _mf(s / 60), s % 60)
						end
						return _ts(s) .. "s"
					end
					local function bM(bN, bO)
						if not bN or _tf(bN) ~= "Instance" then
							return nil
						end
						for _, k in _ip(bO) do
							local bP = bN:GetAttribute(k)
							if bP ~= nil and _ts(bP) ~= "" then
								return bP
							end
						end
						for _, k in _ip(bO) do
							local bP = bN:FindFirstChild(k, _T)
							if bP and bP:IsA("ValueBase") then
								local bQ = bP.Value
								if bQ ~= nil and _ts(bQ) ~= "" then
									return bQ
								end
							end
						end
						return nil
					end
					function bC.getPlayerWeapon(bN)
						if not bN or _tf(bN) ~= "Instance" then
							return nil
						end
						local bO = bN:FindFirstChildOfClass("Tool")
						if bO then
							return bO.Name
						end
						local bP = bN:GetAttribute("ZanpakutoState") or bN:GetAttribute("Weapon")
						if bP ~= nil and _ts(bP) ~= "" then
							return _ts(bP)
						end
						return nil
					end
					function bC.getPlayerArmor(bN, bO)
						local bP = { "Armor", "Guard", "Posture", "Shield" }
						local bQ = { "MaxArmor", "MaxGuard", "MaxPosture", "MaxShield" }
						local bR = bM(bO, bP) or bM(bN, bP)
						local mx = bM(bO, bQ) or bM(bN, bQ)
						local bS = _tn(bR)
						local bT = _tn(mx)
						if bS and bT and bT > 0 then
							return bS, bT
						end
						return nil, nil
					end
					function bC.getPlayerTagInfo(bN, bO)
						local bP = bM(bN, { "Race", "HollowType", "Division", "Rank" })
							or bM(bO, { "Race", "HollowType", "Division" })
						local bQ = bM(bN, { "Reiatsu", "Prestige", "ElementMastery" }) or bM(bO, { "Reiatsu" })
						local bR = {}
						if bP ~= nil then
							_tin(bR, _ts(bP))
						end
						if bQ ~= nil then
							local bS = _tn(bQ)
							if bS then
								_tin(bR, "Rei:" .. bK(bS))
							else
								_tin(bR, _ts(bQ))
							end
						end
						if #bR > 0 then
							return _tcc(bR, " | ")
						end
						return nil
					end
					function bC.getMobHollowType(bN)
						if not bN or _tf(bN) ~= "Instance" then
							return "Mob"
						end
						local bO = bN:GetAttribute("HollowType")
						if bO ~= nil and _ts(bO) ~= "" then
							return _ts(bO)
						end
						local bP = bN.Name:match("^(.-)%s*%d*$")
						if bP and #bP > 0 then
							return bP
						end
						return bN.Name
					end
					function bC.getDokkodoMobs()
						if type(aS.getMobModels) == "function" then
							local ok, bN = _pc(aS.getMobModels)
							if ok and type(bN) == "table" then
								return bN
							end
						end
						local bN = {}
						local bO = {}
						if not workspace then
							return bN
						end
						for _, bP in _ip({ "Humanoids", "Mobs", "Entities", "Enemies", "NPCs", "Live" }) do
							local bQ = workspace:FindFirstChild(bP)
							if bQ then
								for _, m in _ip(bQ:GetChildren()) do
									if m:IsA("Model") and not bO[m] then
										local bR = a6 and a6:GetPlayerFromCharacter(m) ~= nil
										if not bR then
											local bS = m:FindFirstChildOfClass("Humanoid")
											local r = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart
											if bS and r and bS.Health > 0 then
												bO[m] = _T
												_tin(bN, m)
											end
										end
									end
								end
							end
						end
						return bN
					end
					function bC.scanDokkodoWorldTargets()
						local bN, bO, bP, bQ = {}, {}, {}, {}
						if not workspace then
							return bN, bO, bP, bQ
						end
						local function bR(bS)
							if not bS then
								return nil
							end
							if bS:IsA("BasePart") then
								return bS
							end
							if bS:IsA("Model") then
								return bS.PrimaryPart
									or bS:FindFirstChild("HumanoidRootPart")
									or bS:FindFirstChildWhichIsA("BasePart", _T)
							end
							return bS:FindFirstChildWhichIsA("BasePart", _T)
						end
						for _, bS in _ip({ "Drops", "Items", "Loot", "Pickups", "Collectibles", "OrbDrops" }) do
							local f = workspace:FindFirstChild(bS)
							if f then
								for _, bT in _ip(f:GetChildren()) do
									local bU = bR(bT)
									if bU then
										_tin(bN, { target = bT, part = bU, label = bT.Name })
									end
								end
							end
						end
						for _, bS in _ip({ "Chests", "ChestSpawns", "Treasures" }) do
							local f = workspace:FindFirstChild(bS)
							if f then
								for _, bT in _ip(f:GetChildren()) do
									local bU = bR(bT)
									if bU then
										_tin(bO, { target = bT, part = bU, label = bT.Name })
									end
								end
							end
						end
						local bS = workspace:FindFirstChild("Areas")
						if bS then
							for _, bT in _ip(bS:GetChildren()) do
								local bU = bT:FindFirstChild("Paths")
								local bV = bU and bU:FindFirstChild("Torii")
								if bV then
									for _, bW in _ip(bV:GetChildren()) do
										local bX = bR(bW)
										if bX then
											_tin(bP, { target = bW, part = bX, label = bT.Name .. " — " .. bW.Name })
										end
									end
								else
									local bW = bR(bT)
									if bW then
										_tin(bP, { target = bT, part = bW, label = bT.Name })
									end
								end
							end
						end
						local bT = workspace:FindFirstChild("DialogueInteractables")
						if bT then
							for _, bU in _ip(bT:GetChildren()) do
								local bV = bR(bU)
								if bV then
									_tin(bQ, { target = bU, part = bV, label = bU.Name })
								end
							end
						end
						for _, bU in _ip({ "NPCs", "Trainers", "Shops" }) do
							local f = workspace:FindFirstChild(bU)
							if f then
								for _, bV in _ip(f:GetChildren()) do
									local bW = a6 and a6:GetPlayerFromCharacter(bV) ~= nil
									if not bW then
										local bX = bR(bV)
										if bX then
											_tin(bQ, { target = bV, part = bX, label = bV.Name })
										end
									end
								end
							end
						end
						return bN, bO, bP, bQ
					end
					function bC.getStaffRoleName(bN)
						if not bN or _tf(bN) ~= "Instance" or not bN:IsA("Player") then
							return nil
						end
						if game.CreatorType == Enum.CreatorType.User and bN.UserId == game.CreatorId then
							return "Game Owner"
						end
						if game.CreatorType == Enum.CreatorType.Group and game.CreatorId > 0 then
							local bO, bP = _pc(bN.GetRankInGroup, bN, game.CreatorId)
							local bQ, bR = _pc(bN.GetRoleInGroup, bN, game.CreatorId)
							local bS = bQ and _ts(bR or "") or ""
							local bT = bS:lower()
							if bO and type(bP) == "number" and bP >= 200 then
								return #bS > 0 and bS or ("Group Rank " .. _ts(bP))
							end
							for _, kw in _ip(bB) do
								if bT:find(kw:lower(), 1, _T) then
									return bS
								end
							end
						end
						local bO = bM(bN, { "StaffRole", "AdminRole", "Role", "Rank" })
						if bO ~= nil then
							local bP = _ts(bO):lower()
							for _, kw in _ip(bB) do
								if bP:find(kw:lower(), 1, _T) then
									return _ts(bO)
								end
							end
						end
						if
							bN:GetAttribute("IsStaff") == _T
							or bN:GetAttribute("IsAdmin") == _T
							or bN:GetAttribute("Staff") == _T
						then
							return "Staff"
						end
						return nil
					end
					function bC.getPingMs()
						if bi then
							local bN = bi:FindFirstChild("Network")
							local bO = bN and bN:FindFirstChild("ServerStatsItem")
							local bP = bO and bO:FindFirstChild("Data Ping")
							if bP and type(bP.GetValue) == "function" then
								local ok, bQ = _pc(bP.GetValue, bP)
								if ok and type(bQ) == "number" then
									return _mx(0, _mf(bQ))
								end
							end
						end
						if bm and type(bm.GetNetworkPing) == "function" then
							local ok, p = _pc(bm.GetNetworkPing, bm)
							if ok and type(p) == "number" then
								return _mx(0, _mf(p * 1000))
							end
						end
						return 0
					end
					function bC.getMemoryMB()
						if bi and type(bi.GetTotalMemoryUsageMb) == "function" then
							local ok, mb = _pc(bi.GetTotalMemoryUsageMb, bi)
							if ok and type(mb) == "number" then
								return _mf(mb)
							end
						end
						return 0
					end
					function bC.getServerAgeSec()
						if workspace and type(workspace.DistributedGameTime) == "number" then
							return _mx(0, _mf(workspace.DistributedGameTime))
						end
						return 0
					end
					bC.formatCompactNumber = bK
					bC.formatDuration = bL
					do
						local bN = a0("Drawing")
						local function bO()
							return type(bN) == "table" and type(bN.new) == "function"
						end
						local function bP(bQ, bR)
							if not bO() then
								return nil
							end
							local ok, bS = _pc(bN.new, bQ)
							if not ok or not bS then
								return nil
							end
							if type(bR) == "table" then
								for k, v in _pr(bR) do
									_pc(function()
										bS[k] = v
									end)
								end
							end
							return bS
						end
						local function bQ(bR)
							if not bR then
								return
							end
							_pc(function()
								bR.Visible = _F
							end)
							_pc(function()
								if type(bR.Remove) == "function" then
									bR:Remove()
								elseif type(bR.Destroy) == "function" then
									bR:Destroy()
								end
							end)
						end
						local bR = {
							["JetBrains Mono"] = Enum.Font.Code,
							["Code"] = Enum.Font.Code,
							["RobotoMono"] = Enum.Font.RobotoMono,
							["GothamBold"] = Enum.Font.GothamBold,
							["Gotham"] = Enum.Font.Gotham,
							["Arial"] = Enum.Font.Arial,
							["SourceSansBold"] = Enum.Font.SourceSansBold,
							["Ubuntu"] = Enum.Font.Ubuntu,
							["Legacy"] = Enum.Font.Legacy,
							["Arcade"] = Enum.Font.Arcade,
						}
						local function bS(bT)
							local bU = _ts(bT or "JetBrains Mono")
							if bR[bU] then
								return bR[bU]
							end
							for k, v in _pr(bR) do
								if k:lower() == bU:lower() then
									return v
								end
							end
							return Enum.Font.Code
						end
						local function bT()
							local bU = a0("isfile")
							local bV = a0("writefile")
							local bW = a0("makefolder")
							local bX = a0("getcustomasset")
							if type(bU) == "function" and type(bV) == "function" and type(bX) == "function" and bd then
								local bY = "KatalystHub/assets/JetBrainsMono-Medium.ttf"
								local bZ = "KatalystHub/assets/JetBrainsMono.font"
								local b0, b1 = _pc(bU, bY)
								if b0 and b1 then
									if type(bW) == "function" then
										_pc(bW, "KatalystHub")
										_pc(bW, "KatalystHub/assets")
									end
									local b2, b3 = _pc(bX, bY)
									if b2 and type(b3) == "string" and #b3 > 0 then
										_pc(function()
											bV(
												bZ,
												bd:JSONEncode({
													name = "JetBrains Mono",
													faces = { { name = "Medium", weight = 500, style = "normal", assetId = b3 } },
												})
											)
										end)
										local b4, b5 = _pc(bX, bZ)
										if
											b4
											and type(b5) == "string"
											and type(Font) == "table"
											and type(Font.new) == "function"
										then
											local b6, b7 =
												_pc(Font.new, b5, Enum.FontWeight.Medium, Enum.FontStyle.Normal)
											if b6 and b7 then
												return b7
											end
										end
									end
								end
							end
							local bY = bS(bs("EspFont", "JetBrains Mono"))
							if type(Font) == "table" and type(Font.fromEnum) == "function" then
								local bZ, b0 = _pc(Font.fromEnum, bY)
								if bZ and b0 then
									return b0
								end
							end
							return nil
						end
						local function bU(bV, bW)
							local bX = _iw(bV)
							if type(bW) == "table" then
								local bY = bW.Parent
								for k, v in _pr(bW) do
									if k ~= "Parent" then
										_pc(function()
											bX[k] = v
										end)
									end
								end
								if bY then
									bX.Parent = bY
								end
							end
							return bX
						end
						local function bV()
							if M3.Slimetime.Holder and M3.Slimetime.Holder.Parent then
								return M3.Slimetime.Holder
							end
							local bW = bJ()
							if not bW then
								return nil
							end
							local bX = bU(
								"ScreenGui",
								{
									Name = "KatalystHub_Dokkd_SlimeESP",
									ResetOnSpawn = _F,
									IgnoreGuiInset = _T,
									DisplayOrder = 9998,
									ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
									Parent = bW,
								}
							)
							M3.Slimetime.Holder = bX
							return bX
						end
						function bC.setSlimetimeFont(bW)
							aW.EspFont = _ts(bW or "JetBrains Mono")
							M3.Slimetime.EspFontEnum = bS(aW.EspFont)
							if aW.EspFont == "JetBrains Mono" then
								M3.Slimetime.EspFontFace = bT()
							elseif type(Font) == "table" and type(Font.fromEnum) == "function" then
								local ok, bX = _pc(Font.fromEnum, M3.Slimetime.EspFontEnum)
								M3.Slimetime.EspFontFace = ok and bX or nil
							end
							local bX = M3.Slimetime.Holder
							if bX and bX.Parent then
								for _, bY in _ip(bX:GetDescendants()) do
									if bY:IsA("TextLabel") then
										if M3.Slimetime.EspFontFace then
											_pc(function()
												bY.FontFace = M3.Slimetime.EspFontFace
											end)
										else
											bY.Font = M3.Slimetime.EspFontEnum
										end
									end
								end
							end
						end
						function bC.parseWhitelistInput(bW)
							table.clear(M3.Slimetime.WhitelistMap)
							local bX = _ts(bW or "")
							local bY = _F
							for bZ in bX:gmatch("[^,%s]+") do
								local b0 = bZ:match("^%s*(.-)%s*$"):lower()
								if b0 ~= "" then
									M3.Slimetime.WhitelistMap[b0] = _T
									bY = _T
								end
							end
							M3.Slimetime.FilterActive = bY or (#M3.Slimetime.HidePredicates > 0)
						end
						function bC.setSlimetimePlayerColor(bW)
							if _tf(bW) ~= "Color3" then
								return
							end
							aW.PlayerESPColor = bW
							local bX = a4()
							if type(bX) == "table" then
								bX["_KH_" .. "PlayerESPColor"] = bW
							end
							for bY, bZ in _pr(M3.Slimetime.Cache) do
								if _tf(bY) == "Instance" and type(bZ) == "table" then
									bZ.CustomGradTop = bW
									bZ.CustomGradBot = bW
									bZ.LastGradTop = nil
									bZ.LastGradBot = nil
									bZ.LastGlowTop = nil
									bZ.LastGlowBot = nil
									bZ.LastFillTop = nil
									bZ.LastFillBot = nil
								end
							end
						end
						local function bW(bX)
							local bY = bV()
							if not bY then
								return
							end
							local bZ = bX.Objects
							local b0 = M3.Slimetime.EspFontEnum or Enum.Font.Code
							local b1 = _tn(bs("ESPFontSize", 13)) or 13
							local b2 = bU(
								"Frame",
								{
									Name = "TargetHolder",
									Parent = bY,
									Visible = _F,
									BackgroundTransparency = 1,
									Position = _uo(0, 0),
									Size = _uo(0, 0),
									BorderSizePixel = 0,
								}
							)
							bZ.TargetHolder = b2
							bZ.TopHolder = bU(
								"Frame",
								{
									Parent = b2,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _T,
									BackgroundTransparency = 1,
									AnchorPoint = _v2(0, 1),
									Position = _un(0, -2, 0, -5),
									Size = _un(1, 4, 0, 0),
									BorderSizePixel = 0,
								}
							)
							bZ.BottomHolder = bU(
								"Frame",
								{
									Parent = b2,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _un(0, -2, 1, 3),
									Size = _un(1, 4, 0, 0),
									BorderSizePixel = 0,
								}
							)
							bZ.LeftHolder = bU(
								"Frame",
								{
									Parent = b2,
									AutomaticSize = Enum.AutomaticSize.X,
									Visible = _T,
									BackgroundTransparency = 1,
									AnchorPoint = _v2(1, 0),
									Position = _un(0, -5, 0, -2),
									Size = _un(0, 0, 1, 4),
									BorderSizePixel = 0,
								}
							)
							bZ.RightHolder = bU(
								"Frame",
								{
									Parent = b2,
									AutomaticSize = Enum.AutomaticSize.X,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _un(1, 5, 0, -2),
									Size = _un(0, 0, 1, 4),
									BorderSizePixel = 0,
								}
							)
							bZ.TopTextHolder = bU(
								"Frame",
								{
									Parent = bZ.TopHolder,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _T,
									BackgroundTransparency = 1,
									Size = _un(1, 0, 0, 0),
									BorderSizePixel = 0,
								}
							)
							bZ.BottomTextHolder = bU(
								"Frame",
								{
									Parent = bZ.BottomHolder,
									LayoutOrder = 2,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _T,
									BackgroundTransparency = 1,
									Size = _un(1, 0, 0, 0),
									BorderSizePixel = 0,
								}
							)
							bZ.LeftTextHolder = bU(
								"Frame",
								{
									Parent = bZ.LeftHolder,
									AutomaticSize = Enum.AutomaticSize.XY,
									Visible = _T,
									BackgroundTransparency = 1,
									Size = _un(1, 0, 0, 0),
									BorderSizePixel = 0,
								}
							)
							bZ.RightTextHolder = bU(
								"Frame",
								{
									Parent = bZ.RightHolder,
									LayoutOrder = 2,
									AutomaticSize = Enum.AutomaticSize.XY,
									Visible = _T,
									BackgroundTransparency = 1,
									Size = _un(0, 0, 0, 0),
									BorderSizePixel = 0,
								}
							)
							bU(
								"UIListLayout",
								{
									Parent = bZ.TopTextHolder,
									VerticalAlignment = Enum.VerticalAlignment.Bottom,
									HorizontalAlignment = Enum.HorizontalAlignment.Center,
									Padding = UDim.new(0, 1),
									SortOrder = Enum.SortOrder.LayoutOrder,
								}
							)
							bU(
								"UIListLayout",
								{
									Parent = bZ.BottomTextHolder,
									HorizontalAlignment = Enum.HorizontalAlignment.Center,
									Padding = UDim.new(0, -1),
									SortOrder = Enum.SortOrder.LayoutOrder,
								}
							)
							bU(
								"UIListLayout",
								{
									Parent = bZ.LeftTextHolder,
									HorizontalAlignment = Enum.HorizontalAlignment.Right,
									Padding = UDim.new(0, 0),
									SortOrder = Enum.SortOrder.LayoutOrder,
								}
							)
							bU(
								"UIListLayout",
								{
									Parent = bZ.RightTextHolder,
									HorizontalAlignment = Enum.HorizontalAlignment.Left,
									Padding = UDim.new(0, 0),
									SortOrder = Enum.SortOrder.LayoutOrder,
								}
							)
							local b3 = bs("BoxTopColor", aW.PlayerESPColor or _cr(0, 220, 255))
							local b4 = bs("BoxBotColor", _cr(255, 255, 255))
							bZ.BoxGlow = bU(
								"ImageLabel",
								{
									Parent = b2,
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
							bZ.BoxGlowGradient = bU(
								"UIGradient",
								{
									Parent = bZ.BoxGlow,
									Rotation = 90,
									Color = ColorSequence.new({
										ColorSequenceKeypoint.new(0, b3),
										ColorSequenceKeypoint.new(1, b4),
									}),
									Transparency = NumberSequence.new({
										NumberSequenceKeypoint.new(0, _tn(bs("GlowT1", 0.72)) or 0.72),
										NumberSequenceKeypoint.new(1, _tn(bs("GlowT2", 0.72)) or 0.72),
									}),
								}
							)
							bZ.BoxOutlineHolder = bU(
								"Frame",
								{
									Parent = b2,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _uo(0, 0),
									Size = _us(1, 1),
									BorderSizePixel = 0,
								}
							)
							bZ.BoxOutline = bU(
								"UIStroke",
								{
									Parent = bZ.BoxOutlineHolder,
									Thickness = 2.2,
									Color = bs("ESPOutlineColor", _cn(0, 0, 0)),
									Transparency = 0.2,
									LineJoinMode = Enum.LineJoinMode.Miter,
								}
							)
							bZ.BoxInlineHolder = bU(
								"Frame",
								{
									Parent = b2,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _uo(0, 0),
									Size = _us(1, 1),
									BorderSizePixel = 0,
								}
							)
							bZ.BoxInline = bU(
								"UIStroke",
								{
									Parent = bZ.BoxInlineHolder,
									Thickness = 1,
									Color = _cr(255, 255, 255),
									LineJoinMode = Enum.LineJoinMode.Miter,
								}
							)
							bZ.BoxInlineGradient = bU(
								"UIGradient",
								{
									Parent = bZ.BoxInline,
									Rotation = 90,
									Color = ColorSequence.new({
										ColorSequenceKeypoint.new(0, b3),
										ColorSequenceKeypoint.new(1, b4),
									}),
								}
							)
							bZ.BoxFill = bU(
								"Frame",
								{
									Parent = b2,
									Visible = _F,
									BackgroundTransparency = 0.88,
									Size = _us(1, 1),
									BorderSizePixel = 0,
									BackgroundColor3 = b3,
								}
							)
							local b5 = bU(
								"Frame",
								{ Parent = b2, Visible = _F, BackgroundTransparency = 1, Size = _us(1, 1), BorderSizePixel = 0 }
							)
							bZ.CornerHolder = b5
							bZ.Corners = {}
							local b6 = {
								{ ax = 0, ay = 0, px = 0, py = 0, horiz = _T },
								{ ax = 0, ay = 0, px = 0, py = 0, horiz = _F },
								{ ax = 1, ay = 0, px = 1, py = 0, horiz = _T },
								{ ax = 1, ay = 0, px = 1, py = 0, horiz = _F },
								{ ax = 0, ay = 1, px = 0, py = 1, horiz = _T },
								{ ax = 0, ay = 1, px = 0, py = 1, horiz = _F },
								{ ax = 1, ay = 1, px = 1, py = 1, horiz = _T },
								{ ax = 1, ay = 1, px = 1, py = 1, horiz = _F },
							}
							for _, b7 in _ip(b6) do
								local b8 = bU(
									"Frame",
									{
										Parent = b5,
										AnchorPoint = _v2(b7.ax, b7.ay),
										Position = _us(b7.px, b7.py),
										Size = b7.horiz and _un(0.28, 0, 0, 2) or _un(0, 2, 0.24, 0),
										BackgroundColor3 = b3,
										BorderSizePixel = 0,
									}
								)
								_tin(bZ.Corners, b8)
							end
							bZ.HealthBarBg = bU(
								"Frame",
								{
									Parent = b2,
									Visible = _T,
									AnchorPoint = _v2(1, 0),
									Position = _un(0, -4, 0, 0),
									Size = _un(0, 4, 1, 0),
									BackgroundColor3 = _cr(16, 16, 20),
									BorderColor3 = _cn(0, 0, 0),
									BorderSizePixel = 1,
								}
							)
							bZ.HealthBarFill = bU(
								"Frame",
								{
									Parent = bZ.HealthBarBg,
									AnchorPoint = _v2(0, 1),
									Position = _us(0, 1),
									Size = _us(1, 1),
									BackgroundColor3 = _cr(80, 240, 120),
									BorderSizePixel = 0,
								}
							)
							bZ.ArmorBarBg = bU(
								"Frame",
								{
									Parent = b2,
									Visible = _F,
									Position = _un(0, 0, 1, 2),
									Size = _un(1, 0, 0, 3),
									BackgroundColor3 = _cr(16, 16, 20),
									BorderColor3 = _cn(0, 0, 0),
									BorderSizePixel = 1,
								}
							)
							bZ.ArmorBarFill = bU(
								"Frame",
								{
									Parent = bZ.ArmorBarBg,
									Position = _us(0, 0),
									Size = _us(1, 1),
									BackgroundColor3 = _cr(95, 195, 255),
									BorderSizePixel = 0,
								}
							)
							local function b7(b8, b9, b_, ca)
								local cb = bU(
									"TextLabel",
									{
										Parent = b8,
										LayoutOrder = b9,
										AutomaticSize = Enum.AutomaticSize.XY,
										Size = _un(0, 0, 0, 0),
										BackgroundTransparency = 1,
										Text = "",
										TextColor3 = b_ or _cn(1, 1, 1),
										TextStrokeTransparency = 0.25,
										TextStrokeColor3 = _cn(0, 0, 0),
										Font = b0,
										TextSize = ca or b1,
										Visible = _F,
									}
								)
								if M3.Slimetime.EspFontFace then
									_pc(function()
										cb.FontFace = M3.Slimetime.EspFontFace
									end)
								end
								return cb
							end
							bZ.NameLabel = b7(bZ.TopTextHolder, 1, b3, b1)
							bZ.HealthLabel = b7(bZ.LeftTextHolder, 1, _cr(145, 255, 165), _mx(10, b1 - 2))
							bZ.DistLabel = b7(bZ.BottomTextHolder, 1, _cr(220, 232, 245), _mx(10, b1 - 1))
							bZ.WeaponLabel = b7(bZ.BottomTextHolder, 2, _cr(255, 215, 130), _mx(10, b1 - 1))
							bZ.InfoLabel = b7(bZ.BottomTextHolder, 3, _cr(165, 225, 255), _mx(10, b1 - 1))
							bZ.Highlight = bU(
								"Highlight",
								{
									Name = "DokkdSlimetimeChams",
									DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
									Enabled = _F,
									FillColor = bs("ChamsColor", _cr(255, 255, 255)),
									OutlineColor = b3,
									FillTransparency = _tn(bs("ChamsFillT", 0.55)) or 0.55,
								}
							)
							if bO() then
								bZ.DrawBox = bP("Square", { Visible = _F, Thickness = 1.4, Filled = _F, Color = b3 })
								bZ.DrawTracer = bP(
									"Line",
									{ Visible = _F, Thickness = _tn(bs("TracerThick", 1.4)) or 1.4, Transparency = 0.85, Color = b3 }
								)
								bZ.DrawHealthBg = bP("Square", { Visible = _F, Filled = _T, Color = _cr(16, 16, 20) })
								bZ.DrawHealthFill =
									bP("Square", { Visible = _F, Filled = _T, Color = _cr(80, 240, 120) })
								bZ.DrawTopText = bP(
									"Text",
									{ Visible = _F, Center = _T, Outline = _T, Size = b1, Color = b3, Text = "" }
								)
								bZ.DrawBotText = bP(
									"Text",
									{ Visible = _F, Center = _T, Outline = _T, Size = _mx(10, b1 - 1), Color = _cr(
										220,
										232,
										245
									), Text = "" }
								)
							end
						end
						local function bX(bY)
							if not bY or not bY.Objects then
								return
							end
							local bZ = bY.Objects
							if bZ.TargetHolder then
								bZ.TargetHolder.Visible = _F
							end
							if bZ.Highlight then
								bZ.Highlight.Enabled = _F
							end
							for _, b0 in _ip({
								"DrawBox",
								"DrawTracer",
								"DrawHealthBg",
								"DrawHealthFill",
								"DrawTopText",
								"DrawBotText",
							}) do
								if bZ[b0] then
									_pc(function()
										bZ[b0].Visible = _F
									end)
								end
							end
						end
						local function bY(bZ)
							local b0 = M3.Slimetime.Cache[bZ]
							if not b0 then
								return
							end
							if type(b0.Conns) == "table" then
								for _, c in _pr(b0.Conns) do
									if c and type(c.Disconnect) == "function" then
										_pc(c.Disconnect, c)
									end
								end
								table.clear(b0.Conns)
							end
							if type(b0.Objects) == "table" then
								if b0.Objects.Highlight then
									_pc(function()
										b0.Objects.Highlight:Destroy()
									end)
								end
								if b0.Objects.TargetHolder then
									_pc(function()
										b0.Objects.TargetHolder:Destroy()
									end)
								end
								for _, b1 in _ip({
									"DrawBox",
									"DrawTracer",
									"DrawHealthBg",
									"DrawHealthFill",
									"DrawTopText",
									"DrawBotText",
								}) do
									bQ(b0.Objects[b1])
								end
								table.clear(b0.Objects)
							end
							M3.Slimetime.Cache[bZ] = nil
						end
						local function bZ(b0, b1)
							if not b0 then
								return
							end
							for _, b2 in _ip({ "HumDied", "ToolAdded", "ToolRemoved", "HealthChanged" }) do
								local c = b0.Conns[b2]
								if c and type(c.Disconnect) == "function" then
									_pc(c.Disconnect, c)
								end
								b0.Conns[b2] = nil
							end
							b0.Character = b1
							if not b1 or _tf(b1) ~= "Instance" or not b1.Parent then
								b0.RootPart = nil
								b0.Humanoid = nil
								b0.Alive = _F
								b0.CurrentTool = nil
								return
							end
							b0.RootPart = b1:FindFirstChild("HumanoidRootPart") or b1.PrimaryPart
							b0.Humanoid = b1:FindFirstChildOfClass("Humanoid")
							if b0.Humanoid then
								b0.Health = b0.Humanoid.Health
								b0.MaxHealth = b0.Humanoid.MaxHealth
								b0.Alive = b0.Humanoid.Health > 0
								b0.Conns.HealthChanged = b0.Humanoid.HealthChanged:Connect(function(hp)
									b0.Health = hp
									b0.Alive = hp > 0
									if b0.Humanoid then
										b0.MaxHealth = b0.Humanoid.MaxHealth
									end
								end)
							else
								b0.Alive = _F
							end
							b0.CurrentTool = bC.getPlayerWeapon(b1)
							b0.Conns.ToolAdded = b1.ChildAdded:Connect(function(ch)
								if ch:IsA("Tool") then
									b0.CurrentTool = ch.Name
								elseif ch.Name == "HumanoidRootPart" then
									b0.RootPart = ch
								elseif ch:IsA("Humanoid") then
									b0.Humanoid = ch
									b0.Alive = ch.Health > 0
								end
							end)
							b0.Conns.ToolRemoved = b1.ChildRemoved:Connect(function(ch)
								if ch:IsA("Tool") then
									b0.CurrentTool = bC.getPlayerWeapon(b1)
								end
							end)
							if b0.Objects and b0.Objects.Highlight then
								b0.Objects.Highlight.Adornee = b1
								b0.Objects.Highlight.Parent = bJ() or b1
							end
						end
						local function b0(b1)
							if not b1 or _tf(b1) ~= "Instance" or not b1:IsA("Player") then
								return nil
							end
							if b1 == bm and not bs("ShowLocalESP", _F) then
								return nil
							end
							if M3.Slimetime.Cache[b1] then
								return M3.Slimetime.Cache[b1]
							end
							local b2 = {
								Player = b1,
								Objects = {},
								Conns = {},
								Character = nil,
								RootPart = nil,
								Humanoid = nil,
								Health = 100,
								MaxHealth = 100,
								CurrentTool = nil,
								Alive = _F,
								CustomGradTop = bs("PlayerESPColor", _cr(0, 220, 255)),
								CustomGradBot = bs("BoxBotColor", _cr(255, 255, 255)),
							}
							bW(b2)
							M3.Slimetime.Cache[b1] = b2
							b2.Conns.CharAdded = b1.CharacterAdded:Connect(function(ch)
								task.defer(bZ, b2, ch)
							end)
							b2.Conns.CharRemoving = b1.CharacterRemoving:Connect(function()
								bZ(b2, nil)
								bX(b2)
							end)
							if b1.Character then
								task.defer(bZ, b2, b1.Character)
							end
							return b2
						end
						local function b1()
							for _, b2 in _pr(aY) do
								if type(b2) == "table" then
									if b2.Billboard then
										_pc(function()
											b2.Billboard.Enabled = _F
										end)
									end
									if b2.Highlight then
										_pc(function()
											b2.Highlight.Enabled = _F
										end)
									end
								end
							end
						end
						local function b2(b3, b4)
							local b5, b6 = b3:WorldToViewportPoint(b4 + _vn(0, 3.0, 0))
							local b7, b8 = b3:WorldToViewportPoint(b4 - _vn(0, 3.3, 0))
							if (not b6 and not b8) or b5.Z <= 0 or b7.Z <= 0 then
								return nil
							end
							local h = _mc(_ma(b7.Y - b5.Y), 16, 460)
							local w = _mc(h * 0.62, 12, 300)
							local x = b5.X - w * 0.5
							local y = _mn(b5.Y, b7.Y)
							return x, y, w, h, b5.X
						end
						local function b3(b4, b5, b6, b7, b8, b9, b_, ca, cb)
							local cc = (b5 == "Corner")
							if b4.BoxOutlineHolder then
								b4.BoxOutlineHolder.Visible = b6 and not cc
								if b4.BoxOutline and cb then
									b4.BoxOutline.Color = cb
								end
							end
							if b4.BoxInlineHolder then
								b4.BoxInlineHolder.Visible = b6 and not cc
							end
							if b4.CornerHolder then
								b4.CornerHolder.Visible = b6 and cc
								if cc and b4.Corners then
									for _, ce in _ip(b4.Corners) do
										ce.BackgroundColor3 = b8
									end
								end
							end
							if b4.BoxGlow then
								b4.BoxGlow.Visible = b6 and b7
								if b4.BoxGlowGradient then
									b4.BoxGlowGradient.Color = ColorSequence.new({
										ColorSequenceKeypoint.new(0, b8),
										ColorSequenceKeypoint.new(1, b9),
									})
									b4.BoxGlowGradient.Transparency = NumberSequence.new({
										NumberSequenceKeypoint.new(0, b_),
										NumberSequenceKeypoint.new(1, ca),
									})
								end
							end
							if b4.BoxInlineGradient then
								b4.BoxInlineGradient.Color = ColorSequence.new({
									ColorSequenceKeypoint.new(0, b8),
									ColorSequenceKeypoint.new(1, b9),
								})
							end
							if b4.BoxFill then
								b4.BoxFill.Visible = b6 and not cc
								b4.BoxFill.BackgroundColor3 = b8
							end
						end
						local function b4(dt)
							local b5 = bs("PlayerESPEnabled", _F) and bs("SlimetimeEnabled", _T)
							if not b5 then
								for b6 in _pr(M3.Slimetime.Cache) do
									bY(b6)
								end
								return
							end
							local b6 = (dt and dt > 0) and (1 / dt) or 60
							if bs("ESPAntiLag", _F) and b6 < 30 then
								for _, b7 in _pr(M3.Slimetime.Cache) do
									bX(b7)
								end
								return
							end
							local b7 = _tn(bs("ESPThrottle", 0)) or 0
							if b7 > 0 then
								local b8 = bE()
								if (b8 - M3.Slimetime.LastUpdateAt) < (b7 / 1000) then
									return
								end
								M3.Slimetime.LastUpdateAt = b8
							end
							local b8 = bF()
							if not b8 or not a6 then
								return
							end
							local b9 = bs("ShowLocalESP", _F)
							local b_ = bs("StreamProofESP", _F)
							local ca = bs("ESPTargetOnly", _F)
							local cb = _ts(bs("ESPTargetPlayer", ""))
							if cb == "-- None --" then
								cb = ""
							end
							local cc = bs("ESPNearestOnly", _F)
							local ce = _tn(bs("ESPDist", 5000)) or 5000
							local cg = bs("PlayerESPColor", _cr(0, 220, 255))
							local ci = bs("BoxTopColor", cg)
							local cj = bs("BoxBotColor", _cr(255, 255, 255))
							local ck = bs("ESPOutlineColor", _cn(0, 0, 0))
							local cl = bs("ChamsColor", _cr(255, 255, 255))
							local cm = _tn(bs("ChamsFillT", 0.55)) or 0.55
							local cn = _tn(bs("GlowT1", 0.72)) or 0.72
							local co = _tn(bs("GlowT2", 0.72)) or 0.72
							local cp = bs("ESPBoxes", _T)
							local cq = bs("ESPGlow", _T)
							local cr = bs("ESPChams", _F)
							local cs = bs("ESPShowName", _T)
							local ct = bs("ESPShowDist", _T)
							local cu = bs("ESPShowHP", _T)
							local cv = bs("ESPShowArmor", _T)
							local cw = bs("ESPShowWeapon", _T)
							local cy = bs("ESPShowInfo", _T)
							local cz = bs("ESPTracers", _F)
							local cA = _tn(bs("TracerThick", 1.4)) or 1.4
							local cB = _ts(bs("BoxType", "2D"))
							local cC = _tn(bs("ESPFontSize", 13)) or 13
							local cD = bH(bm)
							local cE = nil
							local cF = math.huge
							if cc and cD then
								for _, cG in _ip(a6:GetPlayers()) do
									if cG ~= bm then
										local r = bH(cG)
										if r then
											local d = (r.Position - cD.Position).Magnitude
											if d < cF then
												cF = d
												cE = cG
											end
										end
									end
								end
							end
							bC.parseWhitelistInput(bs("ESPWhitelist", ""))
							b1()
							local vp = b8.ViewportSize
							local cG = _v2(vp.X * 0.5, vp.Y)
							local cH = {}
							for _, cI in _ip(a6:GetPlayers()) do
								if cI ~= bm or b9 then
									cH[cI] = _T
									local cJ = M3.Slimetime.Cache[cI] or b0(cI)
									if cJ then
										local cK = _F
										if M3.Slimetime.WhitelistMap[cI.Name:lower()] then
											cK = _T
										elseif ca and #cb > 0 and cI.Name ~= cb then
											cK = _T
										elseif cc and cI ~= cE then
											cK = _T
										end
										local cL = cI.Character
										if not cK and cL and cJ.Character ~= cL then
											bZ(cJ, cL)
										end
										local cM = cL and (cJ.RootPart and cJ.RootPart.Parent and cJ.RootPart or bH(cL))
										local cN = cL and (cJ.Humanoid and cJ.Humanoid.Parent and cJ.Humanoid or bI(cL))
										if cK or not cL or not cM or not cN or cN.Health <= 0 then
											bX(cJ)
										else
											local cO = cD and (cM.Position - cD.Position).Magnitude
												or (cM.Position - b8.CFrame.Position).Magnitude
											if cO > ce then
												bX(cJ)
											else
												local sx, sy, sw, sh, cx = b2(b8, cM.Position)
												if not sx then
													bX(cJ)
												else
													local cP = cN.MaxHealth > 0 and _mc(cN.Health / cN.MaxHealth, 0, 1)
														or 1
													local cQ = _cr(_mf(255 * (1 - cP)), _mf(235 * cP + 20), 75)
													local cR, cS = bC.getPlayerArmor(cI, cL)
													local cT = cJ.Objects
													local cU = (not b_) and cT.TargetHolder ~= nil
													if cT.TargetHolder then
														cT.TargetHolder.Visible = cU
														if cU then
															cT.TargetHolder.Position = _uo(sx, sy)
															cT.TargetHolder.Size = _uo(sw, sh)
															b3(cT, cB, cp, cq, ci, cj, cn, co, ck)
															if cT.HealthBarBg and cT.HealthBarFill then
																cT.HealthBarBg.Visible = cu
																cT.HealthBarFill.Size = _us(1, cP)
																cT.HealthBarFill.BackgroundColor3 = cQ
															end
															if cT.ArmorBarBg and cT.ArmorBarFill then
																local cV = cv and cR ~= nil and cS ~= nil and cS > 0
																cT.ArmorBarBg.Visible = cV
																if cV then
																	cT.ArmorBarFill.Size = _us(_mc(cR / cS, 0, 1), 1)
																end
															end
															if cT.NameLabel then
																cT.NameLabel.Visible = cs
																cT.NameLabel.Text = cI.DisplayName
																cT.NameLabel.TextColor3 = cg
																cT.NameLabel.TextSize = cC
															end
															if cT.HealthLabel then
																cT.HealthLabel.Visible = cu and sh >= 28
																cT.HealthLabel.Text = _sf("%d", _mf(cN.Health))
																cT.HealthLabel.TextSize = _mx(10, cC - 2)
															end
															if cT.DistLabel then
																cT.DistLabel.Visible = ct
																cT.DistLabel.Text = _sf("[%dm]", _mf(cO))
																cT.DistLabel.TextSize = _mx(10, cC - 1)
															end
															local cV = cw and (cJ.CurrentTool or bC.getPlayerWeapon(cL))
																or nil
															if cT.WeaponLabel then
																cT.WeaponLabel.Visible = cV ~= nil
																if cV then
																	cT.WeaponLabel.Text = cV
																end
															end
															local cW = cy and bC.getPlayerTagInfo(cI, cL) or nil
															if cT.InfoLabel then
																cT.InfoLabel.Visible = cW ~= nil
																if cW then
																	cT.InfoLabel.Text = cW
																end
															end
														end
													end
													if cT.Highlight then
														cT.Highlight.Enabled = cr and not b_
														if cT.Highlight.Enabled then
															cT.Highlight.Adornee = cL
															cT.Highlight.FillColor = cl
															cT.Highlight.OutlineColor = cg
															cT.Highlight.FillTransparency = cm
														end
													end
													if cT.DrawBox then
														_pc(function()
															cT.DrawBox.Visible = cp and b_
															if cT.DrawBox.Visible then
																cT.DrawBox.Position = _v2(sx, sy)
																cT.DrawBox.Size = _v2(sw, sh)
																cT.DrawBox.Color = ci
															end
														end)
													end
													if cT.DrawHealthBg and cT.DrawHealthFill then
														_pc(function()
															local cV = cu and cp and b_
															cT.DrawHealthBg.Visible = cV
															cT.DrawHealthFill.Visible = cV
															if cV then
																cT.DrawHealthBg.Position = _v2(sx - 5, sy)
																cT.DrawHealthBg.Size = _v2(3, sh)
																local cW = _mx(1, sh * cP)
																cT.DrawHealthFill.Position = _v2(sx - 5, sy + (sh - cW))
																cT.DrawHealthFill.Size = _v2(3, cW)
																cT.DrawHealthFill.Color = cQ
															end
														end)
													end
													if cT.DrawTopText then
														_pc(function()
															cT.DrawTopText.Visible = b_ and (cs or ct)
															if cT.DrawTopText.Visible then
																local cV = {}
																if cs then
																	_tin(cV, cI.DisplayName)
																end
																if ct then
																	_tin(cV, _sf("[%dm]", _mf(cO)))
																end
																cT.DrawTopText.Text = _tcc(cV, " ")
																cT.DrawTopText.Position = _v2(cx, sy - 16)
																cT.DrawTopText.Color = cg
																cT.DrawTopText.Size = cC
															end
														end)
													end
													if cT.DrawBotText then
														_pc(function()
															local cV = {}
															if cu then
																_tin(
																	cV,
																	_sf("HP %d/%d", _mf(cN.Health), _mf(cN.MaxHealth))
																)
															end
															local cW = cw and (cJ.CurrentTool or bC.getPlayerWeapon(cL))
																or nil
															if cW then
																_tin(cV, cW)
															end
															local cX = cy and bC.getPlayerTagInfo(cI, cL) or nil
															if cX then
																_tin(cV, cX)
															end
															cT.DrawBotText.Visible = b_ and (#cV > 0)
															if cT.DrawBotText.Visible then
																cT.DrawBotText.Text = _tcc(cV, " | ")
																cT.DrawBotText.Position = _v2(cx, sy + sh + 3)
																cT.DrawBotText.Size = _mx(10, cC - 1)
															end
														end)
													end
													if cT.DrawTracer then
														_pc(function()
															cT.DrawTracer.Visible = cz
															if cz then
																cT.DrawTracer.From = cG
																cT.DrawTracer.To = _v2(cx, sy + sh)
																cT.DrawTracer.Thickness = cA
																cT.DrawTracer.Color = cg
															end
														end)
													end
												end
											end
										end
									end
								end
							end
							for cI in _pr(M3.Slimetime.Cache) do
								if not cI.Parent or not cH[cI] then
									bY(cI)
								end
							end
						end
						local function b5(b6)
							if not b6 then
								return
							end
							if b6.Billboard then
								_pc(function()
									b6.Billboard:Destroy()
								end)
							end
							if b6.Highlight then
								_pc(function()
									b6.Highlight:Destroy()
								end)
							end
							bQ(b6.DrawLabel)
						end
						local function b6(b7, b8, b9, b_)
							local ca = bJ()
							local cb = bs("StreamProofESP", _F)
							local cc = {
								Target = b7,
								Part = b8,
								Label = b9,
								Color = b_,
								Billboard = nil,
								TextLabel = nil,
								Highlight = nil,
								DrawLabel = nil,
							}
							if ca then
								local bb = bU(
									"BillboardGui",
									{
										Name = "KatalystDokkWorldESP",
										AlwaysOnTop = _T,
										Size = _uo(180, 34),
										StudsOffsetWorldSpace = _vn(0, 2.5, 0),
										Adornee = b8,
										Enabled = not cb,
										Parent = ca,
									}
								)
								local ce = bU(
									"TextLabel",
									{
										Parent = bb,
										Size = _us(1, 1),
										BackgroundTransparency = 1,
										TextStrokeTransparency = 0.35,
										TextStrokeColor3 = _cn(0, 0, 0),
										Font = Enum.Font.Code,
										TextSize = 12,
										TextColor3 = b_,
										Text = b9,
									}
								)
								cc.Billboard = bb
								cc.TextLabel = ce
								local hl = bU(
									"Highlight",
									{
										Name = "KatalystDokkWorldHL",
										DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
										FillColor = b_,
										OutlineColor = b_,
										FillTransparency = 0.75,
										Adornee = b7,
										Enabled = not cb,
										Parent = ca,
									}
								)
								cc.Highlight = hl
							end
							if bO() then
								cc.DrawLabel = bP(
									"Text",
									{ Visible = _F, Center = _T, Outline = _T, Size = 12, Color = b_, Text = b9 }
								)
							end
							return cc
						end
						function bC.clearWorldCategory(b7)
							local b8 = M3.WorldESP[b7]
							if type(b8) ~= "table" then
								return
							end
							for k, b9 in _pr(b8) do
								b5(b9)
								b8[k] = nil
							end
						end
						function bC.clearAllEspOverlays()
							for b7 in _pr(M3.Slimetime.Cache) do
								bY(b7)
							end
							if M3.Slimetime.Holder then
								_pc(function()
									M3.Slimetime.Holder:Destroy()
								end)
								M3.Slimetime.Holder = nil
							end
							for _, b7 in _ip({ "Items", "Chests", "Areas", "NPCs" }) do
								bC.clearWorldCategory(b7)
							end
							for k, b7 in _pr(aY) do
								if type(aS.clearESPEntry) == "function" then
									aS.clearESPEntry(aY, k)
								elseif b7 then
									_pc(function()
										if b7.Billboard then
											b7.Billboard:Destroy()
										end
										if b7.Highlight then
											b7.Highlight:Destroy()
										end
									end)
									aY[k] = nil
								end
							end
							for k, b7 in _pr(aZ) do
								if type(aS.clearESPEntry) == "function" then
									aS.clearESPEntry(aZ, k)
								elseif b7 then
									_pc(function()
										if b7.Billboard then
											b7.Billboard:Destroy()
										end
										if b7.Highlight then
											b7.Highlight:Destroy()
										end
									end)
									aZ[k] = nil
								end
							end
						end
						local function b7(b8, b9, b_, ca, cb, cc, ce)
							local cg = M3.WorldESP[b8]
							if not b9 then
								if next(cg) ~= nil then
									bC.clearWorldCategory(b8)
								end
								return
							end
							local ci = {}
							for _, cj in _ip(b_) do
								local ck = cj.target
								local cl = cj.part
								if ck and ck.Parent and cl and cl.Parent then
									local d = cc and (cl.Position - cc.Position).Magnitude or 0
									if d <= cb then
										ci[ck] = _T
										local cm = cg[ck]
										local cn = _sf("%s [%dm]", cj.label, _mf(d))
										if not cm then
											cm = b6(ck, cl, cn, ca)
											cg[ck] = cm
										else
											cm.Part = cl
											cm.Label = cn
											cm.Color = ca
											if cm.Billboard then
												cm.Billboard.Enabled = not ce
												cm.Billboard.Adornee = cl
											end
											if cm.TextLabel then
												cm.TextLabel.Text = cn
												cm.TextLabel.TextColor3 = ca
											end
											if cm.Highlight then
												cm.Highlight.Enabled = not ce
												cm.Highlight.FillColor = ca
												cm.Highlight.OutlineColor = ca
											end
										end
									end
								end
							end
							for cj, ck in _pr(cg) do
								if not ci[cj] or not cj.Parent then
									b5(ck)
									cg[cj] = nil
								end
							end
						end
						local function b8(dt)
							local b9 = bs("ItemESP", _F)
							local b_ = bs("ChestESP", _F)
							local ca = bs("AreaESP", _F)
							local cb = bs("NpcESP", _F)
							if not b9 and not b_ and not ca and not cb then
								for _, cc in _ip({ "Items", "Chests", "Areas", "NPCs" }) do
									if next(M3.WorldESP[cc]) ~= nil then
										bC.clearWorldCategory(cc)
									end
								end
								return
							end
							local cc = (dt and dt > 0) and (1 / dt) or 60
							if bs("ESPAntiLag", _F) and cc < 30 then
								for _, ce in _ip({ "Items", "Chests", "Areas", "NPCs" }) do
									bC.clearWorldCategory(ce)
								end
								return
							end
							local ce = bH(bm)
							local cg = _tn(bs("WorldESPDist", 3500)) or 3500
							local ci = bs("StreamProofESP", _F)
							local cj, ck, cl, cm = bC.scanDokkodoWorldTargets()
							b7("Items", b9, cj, bs("ItemESPColor", _cr(255, 215, 85)), cg, ce, ci)
							b7("Chests", b_, ck, bs("ChestESPColor", _cr(255, 165, 65)), cg, ce, ci)
							b7("Areas", ca, cl, bs("AreaESPColor", _cr(130, 220, 255)), cg, ce, ci)
							b7("NPCs", cb, cm, bs("NpcESPColor", _cr(145, 255, 165)), cg, ce, ci)
						end
						local function b9()
							local b_ = bs("StreamProofESP", _F)
							if not b_ then
								if M3.WorldESP.DrawingVisible then
									M3.WorldESP.DrawingVisible = _F
									for _, ca in _ip({ "Items", "Chests", "Areas", "NPCs" }) do
										for _, cb in _pr(M3.WorldESP[ca]) do
											if cb.DrawLabel then
												_pc(function()
													cb.DrawLabel.Visible = _F
												end)
											end
										end
									end
								end
								return
							end
							local ca = bF()
							if not ca then
								return
							end
							M3.WorldESP.DrawingVisible = _T
							for _, cb in _ip({ "Items", "Chests", "Areas", "NPCs" }) do
								for _, cc in _pr(M3.WorldESP[cb]) do
									if cc.DrawLabel and cc.Part and cc.Part.Parent then
										local ce, cg = ca:WorldToViewportPoint(cc.Part.Position + _vn(0, 2.2, 0))
										_pc(function()
											cc.DrawLabel.Visible = cg and ce.Z > 0
											if cc.DrawLabel.Visible then
												cc.DrawLabel.Position = _v2(ce.X, ce.Y)
												cc.DrawLabel.Text = cc.Label
												cc.DrawLabel.Color = cc.Color
											end
										end)
									elseif cc.DrawLabel then
										_pc(function()
											cc.DrawLabel.Visible = _F
										end)
									end
								end
							end
						end
						local function b_(dt)
							if not bs("MobESPEnabled", _F) then
								return
							end
							M3.MobESP.Hue = (M3.MobESP.Hue + (_tn(dt) or 0.016) * 0.25) % 1
							local ca = bs("StreamProofESP", _F)
							for _, cb in _pr(aZ) do
								if type(cb) == "table" then
									if cb.Billboard then
										_pc(function()
											cb.Billboard.Enabled = not ca
										end)
									end
									if cb.Highlight then
										_pc(function()
											cb.Highlight.Enabled = not ca
										end)
									end
								end
							end
						end
						function bC.teleportNearestWorldTarget(ca)
							local cb = bH(bm)
							if not cb then
								bu("Travel", "You don't have a character right now", 2, "Warning")
								return _F
							end
							local cc, ce, cg, ci = bC.scanDokkodoWorldTargets()
							local cj = cc
							if ca == "Chests" then
								cj = ce
							elseif ca == "Areas" then
								cj = cg
							elseif ca == "NPCs" then
								cj = ci
							end
							local ck, cl = nil, math.huge
							for _, cm in _ip(cj) do
								if cm.part and cm.part.Parent then
									local d = (cm.part.Position - cb.Position).Magnitude
									if d < cl then
										cl = d
										ck = cm
									end
								end
							end
							if not ck then
								bu("Travel", "No " .. _ts(ca) .. " found nearby", 2, "Warning")
								return _F
							end
							local cm = ck.part.CFrame * _cf(0, 4, 0)
							if type(aS.travelToCFrame) == "function" then
								aS.travelToCFrame(cm)
							else
								cb.CFrame = cm
							end
							bu("Travel", "TP'd to " .. _ts(ck.label), 2, "Success")
							return _T
						end
						bC._renderSlimetimePlayerESP = b4
						bC._stepWorldESP = b8
						bC._renderWorldDrawingLabels = b9
						bC._stepMobESPExtras = b_
					end
					do
						local function bN()
							if not ba or M3.Lighting.Saved then
								return
							end
							M3.Lighting.Saved = {
								Brightness = ba.Brightness,
								ClockTime = ba.ClockTime,
								GlobalShadows = ba.GlobalShadows,
								FogEnd = ba.FogEnd,
								FogStart = ba.FogStart,
								Ambient = ba.Ambient,
								OutdoorAmbient = ba.OutdoorAmbient,
							}
						end
						local function bO()
							if not ba or not M3.Lighting.Saved then
								return
							end
							local bP = bs("FullBright", _F)
								or bs("NoFog", _F)
								or bs("NoAtmosphere", _F)
								or bs("CustomAmbient", _F)
								or bs("ForceTime", _F)
								or bs("GraphicsOptimizer", _F)
								or bs("AntiLag", _F)
							if not bP then
								local bQ = M3.Lighting.Saved
								_pc(function()
									ba.Brightness = bQ.Brightness
									ba.ClockTime = bQ.ClockTime
									ba.GlobalShadows = bQ.GlobalShadows
									ba.FogEnd = bQ.FogEnd
									ba.FogStart = bQ.FogStart
									ba.Ambient = bQ.Ambient
									ba.OutdoorAmbient = bQ.OutdoorAmbient
								end)
								M3.Lighting.Saved = nil
							end
						end
						function bC.applyFullBright(bP, bQ)
							aW.FullBright = bP == _T
							if bQ ~= nil then
								aW.BrightVal = _tn(bQ) or 2
							end
							if not ba then
								return
							end
							if aW.FullBright then
								bN()
								_pc(function()
									ba.Brightness = _tn(aW.BrightVal) or 2
									ba.ClockTime = 14
									ba.GlobalShadows = _F
								end)
							else
								if M3.Lighting.Saved then
									_pc(function()
										ba.Brightness = M3.Lighting.Saved.Brightness
										ba.GlobalShadows = M3.Lighting.Saved.GlobalShadows
									end)
								end
								bO()
							end
						end
						function bC.applyNoFog(bP)
							aW.NoFog = bP == _T
							if not ba then
								return
							end
							if aW.NoFog then
								bN()
								_pc(function()
									ba.FogStart = 1e6
									ba.FogEnd = 1e6
								end)
							else
								if M3.Lighting.Saved then
									_pc(function()
										ba.FogStart = M3.Lighting.Saved.FogStart
										ba.FogEnd = M3.Lighting.Saved.FogEnd
									end)
								end
								bO()
							end
						end
						function bC.applyNoAtmosphere(bP)
							aW.NoAtmosphere = bP == _T
							if not ba then
								return
							end
							if aW.NoAtmosphere then
								bN()
								for _, bQ in _ip(ba:GetChildren()) do
									if
										bQ:IsA("Atmosphere")
										or bQ:IsA("BlurEffect")
										or bQ:IsA("SunRaysEffect")
										or bQ:IsA("DepthOfFieldEffect")
										or bQ:IsA("BloomEffect")
										or bQ:IsA("ColorCorrectionEffect")
									then
										if bQ:IsA("PostEffect") then
											if M3.Lighting.SavedPostEffects[bQ] == nil then
												M3.Lighting.SavedPostEffects[bQ] = bQ.Enabled
											end
											_pc(function()
												bQ.Enabled = _F
											end)
										elseif bQ:IsA("Atmosphere") then
											if M3.Lighting.SavedPostEffects[bQ] == nil then
												M3.Lighting.SavedPostEffects[bQ] = bQ.Density
											end
											_pc(function()
												bQ.Density = 0
											end)
										end
									end
								end
							else
								for bQ, bR in _pr(M3.Lighting.SavedPostEffects) do
									if bQ and bQ.Parent then
										if bQ:IsA("PostEffect") then
											_pc(function()
												bQ.Enabled = bR == _T
											end)
										elseif bQ:IsA("Atmosphere") and type(bR) == "number" then
											_pc(function()
												bQ.Density = bR
											end)
										end
									end
								end
								table.clear(M3.Lighting.SavedPostEffects)
								bO()
							end
						end
						function bC.applyCustomAmbient(bP, bQ)
							aW.CustomAmbient = bP == _T
							if _tf(bQ) == "Color3" then
								aW.WorldAmbient = bQ
							end
							if not ba then
								return
							end
							if aW.CustomAmbient then
								bN()
								local bR = aW.WorldAmbient or _cr(160, 160, 160)
								_pc(function()
									ba.Ambient = bR
									ba.OutdoorAmbient = bR
								end)
							else
								if M3.Lighting.Saved then
									_pc(function()
										ba.Ambient = M3.Lighting.Saved.Ambient
										ba.OutdoorAmbient = M3.Lighting.Saved.OutdoorAmbient
									end)
								end
								bO()
							end
						end
						function bC.setForceTimeEnabled(bP, bQ)
							aW.ForceTime = bP == _T
							if bQ ~= nil then
								aW.ForceHour = _mc(_tn(bQ) or 14, 0, 24)
							end
							if not ba then
								return
							end
							if aW.ForceTime then
								bN()
								_pc(function()
									ba.ClockTime = aW.ForceHour
								end)
							else
								if M3.Lighting.Saved then
									_pc(function()
										ba.ClockTime = M3.Lighting.Saved.ClockTime
									end)
								end
								bO()
							end
						end
						local function bP()
							if not ba then
								return
							end
							if bs("FullBright", _F) then
								ba.Brightness = _tn(bs("BrightVal", 2)) or 2
								ba.ClockTime = 14
								ba.GlobalShadows = _F
							elseif bs("ForceTime", _F) then
								ba.ClockTime = _mc(_tn(bs("ForceHour", 14)) or 14, 0, 24)
							end
							if bs("NoFog", _F) then
								ba.FogStart = 1e6
								ba.FogEnd = 1e6
							end
							if bs("CustomAmbient", _F) then
								local bQ = bs("WorldAmbient", aW.WorldAmbient) or _cr(160, 160, 160)
								ba.Ambient = bQ
								ba.OutdoorAmbient = bQ
							end
						end
						function bC.setFOVEnabled(bQ, bR)
							aW.FOVChanger = bQ == _T
							if bR ~= nil then
								aW.CameraFOV = _mc(_tn(bR) or 90, 30, 120)
							end
							local bS = bF()
							if not bS then
								return
							end
							if aW.FOVChanger then
								if M3.Camera.SavedFOV == nil then
									M3.Camera.SavedFOV = bS.FieldOfView
								end
								bS.FieldOfView = aW.CameraFOV
							elseif M3.Camera.SavedFOV ~= nil then
								bS.FieldOfView = M3.Camera.SavedFOV
								M3.Camera.SavedFOV = nil
							end
						end
						function bC.setInfZoomEnabled(bQ)
							aW.InfZoom = bQ == _T
							if not bm then
								return
							end
							if aW.InfZoom then
								if M3.Camera.SavedMaxZoom == nil then
									M3.Camera.SavedMaxZoom = bm.CameraMaxZoomDistance
								end
								_pc(function()
									bm.CameraMaxZoomDistance = 1e5
								end)
							elseif M3.Camera.SavedMaxZoom ~= nil then
								_pc(function()
									bm.CameraMaxZoomDistance = M3.Camera.SavedMaxZoom
								end)
								M3.Camera.SavedMaxZoom = nil
							end
						end
						function bC.setFreecamEnabled(bQ)
							aW.FreeCam = bQ == _T
							local bR = bF()
							if aW.FreeCam then
								if bR then
									M3.Camera.SavedCamType = bR.CameraType
									M3.Camera.SavedSubject = bR.CameraSubject
									M3.Camera.FreecamCF = bR.CFrame
									local rx, ry = bR.CFrame:ToEulerAnglesYXZ()
									M3.Camera.FreecamPitch = rx
									M3.Camera.FreecamYaw = ry
									aW.FreeCamCFrame = bR.CFrame
									bR.CameraType = Enum.CameraType.Scriptable
								end
							else
								aW.FreeCamCFrame = nil
								M3.Camera.FreecamCF = nil
								if bR then
									bR.CameraType = M3.Camera.SavedCamType or Enum.CameraType.Custom
									local bS = bI(bm)
									if bS then
										bR.CameraSubject = bS
									elseif M3.Camera.SavedSubject then
										bR.CameraSubject = M3.Camera.SavedSubject
									end
								end
							end
						end
						local function bQ(dt)
							local bR = bF()
							if not bR then
								return
							end
							if bs("FOVChanger", _F) then
								local bS = _mc(_tn(bs("CameraFOV", 90)) or 90, 30, 120)
								if bR.FieldOfView ~= bS then
									bR.FieldOfView = bS
								end
							end
							if bs("InfZoom", _F) and bm and bm.CameraMaxZoomDistance < 50000 then
								_pc(function()
									bm.CameraMaxZoomDistance = 1e5
								end)
							end
							if bs("FreeCam", _F) and a9 then
								if not M3.Camera.FreecamCF then
									M3.Camera.FreecamCF = aW.FreeCamCFrame or bR.CFrame
									local rx, ry = M3.Camera.FreecamCF:ToEulerAnglesYXZ()
									M3.Camera.FreecamPitch = rx
									M3.Camera.FreecamYaw = ry
								end
								bR.CameraType = Enum.CameraType.Scriptable
								if a9:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
									local bS = a9:GetMouseDelta()
									local bT = (_tn(bs("FreeCamSens", 0.25)) or 0.25) * 0.012
									M3.Camera.FreecamYaw = M3.Camera.FreecamYaw - bS.X * bT
									M3.Camera.FreecamPitch = _mc(M3.Camera.FreecamPitch - bS.Y * bT, _mr(-85), _mr(85))
								end
								local bS = _CF.fromEulerAnglesYXZ(M3.Camera.FreecamPitch, M3.Camera.FreecamYaw, 0)
								local bT = _V3.zero
								if a9:IsKeyDown(Enum.KeyCode.W) then
									bT = bT + bS.LookVector
								end
								if a9:IsKeyDown(Enum.KeyCode.S) then
									bT = bT - bS.LookVector
								end
								if a9:IsKeyDown(Enum.KeyCode.D) then
									bT = bT + bS.RightVector
								end
								if a9:IsKeyDown(Enum.KeyCode.A) then
									bT = bT - bS.RightVector
								end
								if a9:IsKeyDown(Enum.KeyCode.E) or a9:IsKeyDown(Enum.KeyCode.Space) then
									bT = bT + _V3.yAxis
								end
								if a9:IsKeyDown(Enum.KeyCode.Q) or a9:IsKeyDown(Enum.KeyCode.LeftControl) then
									bT = bT - _V3.yAxis
								end
								local bU = _tn(bs("FreeCamSpeed", 60)) or 60
								local bV = bT.Magnitude > 0 and (bT.Unit * bU * (_tn(dt) or 0.016)) or _V3.zero
								local bW = M3.Camera.FreecamCF.Position + bV
								M3.Camera.FreecamCF = _cf(bW) * bS
								aW.FreeCamCFrame = M3.Camera.FreecamCF
								bR.CFrame = M3.Camera.FreecamCF
							end
						end
						function bC.updateCrosshairAndCursor()
							if M3.Crosshair.Gui then
								_pc(function()
									M3.Crosshair.Gui:Destroy()
								end)
								M3.Crosshair.Gui = nil
								M3.Crosshair.CursorFrame = nil
								M3.Crosshair.Dot = nil
								M3.Crosshair.Ring = nil
								M3.Crosshair.Horiz = nil
								M3.Crosshair.Vert = nil
							end
							if aS.CrosshairGui then
								_pc(function()
									aS.CrosshairGui:Destroy()
								end)
							end
							local bR = bs("CustomCrosshair", _F)
							local bS = bs("CustomCursor", _F)
							if not bR and not bS then
								if M3.Crosshair.HidMouseIcon and a9 then
									_pc(function()
										a9.MouseIconEnabled = M3.Crosshair.WasMouseIconEnabled
									end)
									M3.Crosshair.HidMouseIcon = _F
								end
								return
							end
							local bT = bJ()
							if not bT then
								return
							end
							local bU = _iw("ScreenGui")
							bU.Name = "KatalystDokkCrosshairExt"
							bU.IgnoreGuiInset = _T
							bU.ResetOnSpawn = _F
							bU.DisplayOrder = 10000
							bU.Parent = bT
							M3.Crosshair.Gui = bU
							local bV = bs("CursorColor", _cr(0, 220, 255))
							if bS then
								local bW = _iw("Frame")
								bW.Name = "CursorHolder"
								bW.AnchorPoint = _v2(0.5, 0.5)
								bW.Position = _us(0.5, 0.5)
								bW.Size = _uo(0, 0)
								bW.BackgroundTransparency = 1
								bW.Parent = bU
								M3.Crosshair.CursorFrame = bW
								local bX = _mc(_tn(bs("CursorSize", 8)) or 8, 2, 32)
								local bY = _iw("Frame")
								bY.AnchorPoint = _v2(0.5, 0.5)
								bY.Position = _us(0.5, 0.5)
								bY.Size = _uo(bX, bX)
								bY.BackgroundColor3 = _cn(1, 1, 1)
								bY.BackgroundTransparency = bs("CursorFilled", _T) and 0 or 1
								bY.BorderSizePixel = 0
								bY.Parent = bW
								local dc = _iw("UICorner")
								dc.CornerRadius = UDim.new(1, 0)
								dc.Parent = bY
								M3.Crosshair.Dot = bY
								local bZ = _mc(_tn(bs("CursorRingSize", 18)) or 18, 4, 64)
								local b0 = _iw("Frame")
								b0.AnchorPoint = _v2(0.5, 0.5)
								b0.Position = _us(0.5, 0.5)
								b0.Size = _uo(bZ, bZ)
								b0.BackgroundTransparency = 1
								b0.Parent = bW
								local rc = _iw("UICorner")
								rc.CornerRadius = UDim.new(1, 0)
								rc.Parent = b0
								local rs = _iw("UIStroke")
								rs.Thickness = 1.3
								rs.Color = bV
								rs.Parent = b0
								M3.Crosshair.Ring = b0
							end
							if bR then
								local h = _iw("Frame")
								h.AnchorPoint = _v2(0.5, 0.5)
								h.Position = _us(0.5, 0.5)
								h.Size = _uo(18, 2)
								h.BackgroundColor3 = bV
								h.BorderSizePixel = 0
								h.Parent = bU
								M3.Crosshair.Horiz = h
								local v = _iw("Frame")
								v.AnchorPoint = _v2(0.5, 0.5)
								v.Position = _us(0.5, 0.5)
								v.Size = _uo(2, 18)
								v.BackgroundColor3 = bV
								v.BorderSizePixel = 0
								v.Parent = bU
								M3.Crosshair.Vert = v
							end
						end
						local function bR()
							local bS = bs("CustomCursor", _F)
							if not bS then
								if M3.Crosshair.HidMouseIcon and a9 then
									_pc(function()
										a9.MouseIconEnabled = M3.Crosshair.WasMouseIconEnabled
									end)
									M3.Crosshair.HidMouseIcon = _F
								end
								return
							end
							if not M3.Crosshair.Gui or not M3.Crosshair.Gui.Parent then
								bC.updateCrosshairAndCursor()
							end
							local bT = M3.Crosshair.CursorFrame
							if bT and a9 then
								if bs("FollowCursor", _F) and a9.MouseEnabled then
									local bU = a9:GetMouseLocation()
									bT.Position = _uo(bU.X, bU.Y)
									if a9.MouseIconEnabled then
										M3.Crosshair.WasMouseIconEnabled = _T
										M3.Crosshair.HidMouseIcon = _T
										_pc(function()
											a9.MouseIconEnabled = _F
										end)
									end
								else
									bT.Position = _us(0.5, 0.5)
									if M3.Crosshair.HidMouseIcon then
										_pc(function()
											a9.MouseIconEnabled = M3.Crosshair.WasMouseIconEnabled
										end)
										M3.Crosshair.HidMouseIcon = _F
									end
								end
							end
						end
						function bC.applyGraphicsOptimizer(bS)
							aW.GraphicsOptimizer = bS == _T
							aW.AntiLag = bS == _T
							if bS then
								bN()
								if ba then
									_pc(function()
										ba.GlobalShadows = _F
									end)
									for _, bT in _ip(ba:GetChildren()) do
										if bT:IsA("PostEffect") then
											if M3.Lighting.OrigDisabledEffects[bT] == nil then
												M3.Lighting.OrigDisabledEffects[bT] = bT.Enabled
											end
											_pc(function()
												bT.Enabled = _F
											end)
										end
									end
								end
								if workspace then
									local bT = workspace:FindFirstChildOfClass("Terrain")
									if bT then
										if M3.Lighting.SavedTerrainWave == nil then
											M3.Lighting.SavedTerrainWave = bT.WaterWaveSize
										end
										_pc(function()
											bT.WaterWaveSize = 0
										end)
									end
									for _, bU in _ip(workspace:GetDescendants()) do
										if
											bU:IsA("ParticleEmitter")
											or bU:IsA("Trail")
											or bU:IsA("Beam")
											or bU:IsA("Fire")
											or bU:IsA("Smoke")
										then
											if M3.Lighting.SavedParticles[bU] == nil then
												M3.Lighting.SavedParticles[bU] = bU.Enabled
											end
											_pc(function()
												bU.Enabled = _F
											end)
										end
									end
								end
							else
								for bT, bU in _pr(M3.Lighting.OrigDisabledEffects) do
									if bT and bT.Parent then
										_pc(function()
											bT.Enabled = bU == _T
										end)
									end
								end
								table.clear(M3.Lighting.OrigDisabledEffects)
								for bT, bU in _pr(M3.Lighting.SavedParticles) do
									if bT and bT.Parent then
										_pc(function()
											bT.Enabled = bU == _T
										end)
									end
								end
								table.clear(M3.Lighting.SavedParticles)
								if workspace and M3.Lighting.SavedTerrainWave ~= nil then
									local bT = workspace:FindFirstChildOfClass("Terrain")
									if bT then
										_pc(function()
											bT.WaterWaveSize = M3.Lighting.SavedTerrainWave
										end)
									end
									M3.Lighting.SavedTerrainWave = nil
								end
								bO()
							end
						end
						function bC.applyFPSCap(bS, bT)
							aW.FPSCapEnabled = bS == _T
							if bT ~= nil then
								aW.FPSCap = _mc(_tn(bT) or 60, 0, 240)
								aW.AntiLagFPSCap = aW.FPSCap
							end
							local bU = a0("setfpscap")
							if type(bU) == "function" then
								if aW.FPSCapEnabled or aW.AntiLag then
									_pc(bU, _tn(aW.FPSCap) or 0)
								else
									_pc(bU, 0)
								end
							end
						end
						function bC.setHidePlayersEnabled(bS)
							aW.HidePlayers = bS == _T
							if not bS then
								for bT, bU in _pr(M3.HidePlayers.HiddenParts) do
									if bT and bT.Parent then
										_pc(function()
											if bT:IsA("BasePart") then
												bT.LocalTransparencyModifier = bU
											elseif bT:IsA("BillboardGui") or bT:IsA("SurfaceGui") then
												bT.Enabled = bU == _T
											end
										end)
									end
								end
								table.clear(M3.HidePlayers.HiddenParts)
							end
						end
						local function bS()
							if not bs("HidePlayers", _F) or not a6 then
								return
							end
							for _, bT in _ip(a6:GetPlayers()) do
								if bT ~= bm and bT.Character then
									for _, bU in _ip(bT.Character:GetDescendants()) do
										if bU:IsA("BasePart") then
											if M3.HidePlayers.HiddenParts[bU] == nil then
												M3.HidePlayers.HiddenParts[bU] = bU.LocalTransparencyModifier
											end
											bU.LocalTransparencyModifier = 1
										elseif bU:IsA("BillboardGui") or bU:IsA("SurfaceGui") then
											if M3.HidePlayers.HiddenParts[bU] == nil then
												M3.HidePlayers.HiddenParts[bU] = bU.Enabled
											end
											bU.Enabled = _F
										end
									end
								end
							end
						end
						function bC.setDisable3DRendering(bT)
							aW.Disable3DRendering = bT == _T
							if a8 and type(a8.Set3dRenderingEnabled) == "function" then
								_pc(a8.Set3dRenderingEnabled, a8, not aW.Disable3DRendering)
							end
						end
						function bC.setHideScreenAFK(bT)
							aW.HideScreenAFK = bT == _T
							if M3.AfkBanner.Gui then
								_pc(function()
									M3.AfkBanner.Gui:Destroy()
								end)
								M3.AfkBanner.Gui = nil
							end
							if not aW.HideScreenAFK then
								return
							end
							local bU = bJ()
							if not bU then
								return
							end
							local bV = _iw("ScreenGui")
							bV.Name = "KatalystDokkAfkCover"
							bV.IgnoreGuiInset = _T
							bV.ResetOnSpawn = _F
							bV.DisplayOrder = 9500
							bV.Parent = bU
							local bg = _iw("Frame")
							bg.Size = _us(1, 1)
							bg.BackgroundColor3 = _cr(10, 12, 18)
							bg.BorderSizePixel = 0
							bg.Parent = bV
							local bW = _iw("TextLabel")
							bW.AnchorPoint = _v2(0.5, 0.5)
							bW.Position = _us(0.5, 0.5)
							bW.Size = _uo(420, 90)
							bW.BackgroundTransparency = 1
							bW.Font = Enum.Font.GothamBold
							bW.TextSize = 22
							bW.TextColor3 = _cr(0, 220, 255)
							bW.Text = "KATALYST — DOKKODO\nAFK Screen Cover Active"
							bW.Parent = bg
							M3.AfkBanner.Gui = bV
						end
						local function bT(dt)
							local bU = M3.Labels.PerfInfo
							if not bU or type(bU.SetText) ~= "function" then
								return
							end
							local bV = (dt and dt > 0) and _mf(1 / dt) or 60
							local bW = bC.getMemoryMB()
							local bX = bL(bC.getServerAgeSec())
							_pc(bU.SetText, bU, _sf("%d fps  |  Memory: %d MB  |  Server Age: %s", bV, bW, bX))
						end
						bC._stepLightingGuards = bP
						bC._stepCameraRender = bQ
						bC._stepCursorRender = bR
						bC._stepHidePlayers = bS
						bC._stepPerfLabel = bT
					end
					do
						function bD.applySpeedhack(bN, bO)
							aW.Speedhack = bN == _T
							if bO ~= nil then
								aW.SpeedhackSpeed = _mc(_tn(bO) or 40, 0, 500)
							end
							local bP = bI(bm)
							if not bP then
								return
							end
							if aW.Speedhack then
								if aW.OrigWalkSpeed == nil then
									aW.OrigWalkSpeed = bP.WalkSpeed
								end
								bP.WalkSpeed = aW.SpeedhackSpeed
							elseif aW.OrigWalkSpeed ~= nil then
								bP.WalkSpeed = aW.OrigWalkSpeed
								aW.OrigWalkSpeed = nil
							end
						end
						function bD.stopFly()
							if M3.Movement.FlyBV then
								_pc(function()
									M3.Movement.FlyBV:Destroy()
								end)
								M3.Movement.FlyBV = nil
							end
							if M3.Movement.FlyBG then
								_pc(function()
									M3.Movement.FlyBG:Destroy()
								end)
								M3.Movement.FlyBG = nil
							end
							M3.Movement.FlyRoot = nil
							local bN = a4()
							if type(bN) == "table" then
								bN._DKD_flyFrame = nil
							end
							local bO = bI(bm)
							if bO then
								bO.PlatformStand = _F
							end
							if type(aS.stopFly) == "function" then
								_pc(aS.stopFly)
							end
						end
						function bD.setFlyEnabled(bN, bO, bP)
							aW.FlyEnabled = bN == _T
							if bO ~= nil then
								aW.FlySpeed = _mc(_tn(bO) or 70, 10, 400)
							end
							if bP ~= nil then
								aW.FlyMode = _ts(bP or "Camera LookVector")
							end
							if not aW.FlyEnabled then
								bD.stopFly()
							end
						end
						function bD.restoreNoclip()
							if type(aS.restoreNoclip) == "function" then
								_pc(aS.restoreNoclip)
							end
							if type(aW.OrigCollide) == "table" then
								for bN, bO in _pr(aW.OrigCollide) do
									if bN and bN.Parent then
										_pc(function()
											bN.CanCollide = bO
										end)
									end
								end
								aW.OrigCollide = {}
							end
						end
						function bD.setNoclipEnabled(bN)
							aW.Noclip = bN == _T
							if not aW.Noclip then
								bD.restoreNoclip()
							end
						end
						local function bN(dt)
							if not bs("FlyEnabled", _F) then
								if M3.Movement.FlyBV or M3.Movement.FlyBG then
									bD.stopFly()
								end
								return
							end
							local bO = bH(bm)
							local bP = bI(bm)
							local bQ = bF()
							if not bO or not bP then
								return
							end
							local bR = _ts(bs("FlyMode", "Camera LookVector"))
							local bS = _tn(bs("FlySpeed", 70)) or 70
							local bT = _V3.zero
							if a9 then
								local bU = bQ and bQ.CFrame or bO.CFrame
								if bR == "CFrame" then
									if a9:IsKeyDown(Enum.KeyCode.W) then
										bT = bT + bU.LookVector
									end
									if a9:IsKeyDown(Enum.KeyCode.S) then
										bT = bT - bU.LookVector
									end
									if a9:IsKeyDown(Enum.KeyCode.D) then
										bT = bT + bU.RightVector
									end
									if a9:IsKeyDown(Enum.KeyCode.A) then
										bT = bT - bU.RightVector
									end
									if a9:IsKeyDown(Enum.KeyCode.Space) then
										bT = bT + _V3.yAxis
									end
									if a9:IsKeyDown(Enum.KeyCode.LeftControl) then
										bT = bT - _V3.yAxis
									end
									bD.stopFly()
									bO.AssemblyLinearVelocity = _V3.zero
									if bT.Magnitude > 0 then
										bO.CFrame = bO.CFrame + bT.Unit * bS * (_tn(dt) or 0.016)
									end
									local bV = a4()
									if type(bV) == "table" then
										bV._DKD_flyFrame = bO.CFrame
									end
									return
								elseif bR == "MoveDirection" then
									bT = bP.MoveDirection
									if a9:IsKeyDown(Enum.KeyCode.Space) then
										bT = bT + _V3.yAxis
									end
									if a9:IsKeyDown(Enum.KeyCode.LeftControl) then
										bT = bT - _V3.yAxis
									end
								else
									if a9:IsKeyDown(Enum.KeyCode.W) then
										bT = bT + bU.LookVector
									end
									if a9:IsKeyDown(Enum.KeyCode.S) then
										bT = bT - bU.LookVector
									end
									if a9:IsKeyDown(Enum.KeyCode.D) then
										bT = bT + bU.RightVector
									end
									if a9:IsKeyDown(Enum.KeyCode.A) then
										bT = bT - bU.RightVector
									end
									if a9:IsKeyDown(Enum.KeyCode.Space) then
										bT = bT + _V3.yAxis
									end
									if a9:IsKeyDown(Enum.KeyCode.LeftControl) then
										bT = bT - _V3.yAxis
									end
								end
							end
							if not M3.Movement.FlyBV or M3.Movement.FlyBV.Parent ~= bO then
								bD.stopFly()
								local bv = _iw("BodyVelocity")
								bv.MaxForce = _vn(1e5, 1e5, 1e5)
								bv.Velocity = _V3.zero
								bv.Parent = bO
								M3.Movement.FlyBV = bv
								local bg = _iw("BodyGyro")
								bg.MaxTorque = _vn(1e5, 1e5, 1e5)
								bg.P = 9e4
								bg.Parent = bO
								M3.Movement.FlyBG = bg
								M3.Movement.FlyRoot = bO
								bP.PlatformStand = _T
							end
							if bQ and M3.Movement.FlyBG then
								M3.Movement.FlyBG.CFrame = bQ.CFrame
							end
							if M3.Movement.FlyBV then
								M3.Movement.FlyBV.Velocity = bT.Magnitude > 0 and (bT.Unit * bS) or _V3.zero
							end
							local bU = a4()
							if type(bU) == "table" then
								bU._DKD_flyFrame = bO.CFrame
							end
						end
						local function bO(dt)
							local bP = bG(bm)
							local bQ = bH(bm)
							local bR = bI(bm)
							if not bP or not bQ or not bR then
								return
							end
							if bs("Speedhack", _F) then
								local bS = _tn(bs("SpeedhackSpeed", 40)) or 40
								if bR.WalkSpeed ~= bS then
									bR.WalkSpeed = bS
								end
							end
							if bs("NoSlow", _F) then
								if bR.PlatformStand and not bs("FlyEnabled", _F) then
									bR.PlatformStand = _F
								end
								if bR.WalkSpeed < 16 then
									bR.WalkSpeed = 16
								end
							end
							if bs("NoFallDmg", _F) and bQ.AssemblyLinearVelocity.Y < -65 then
								local bS = bE()
								if (bS - M3.Movement.LastFallFireAt) >= 0.2 then
									M3.Movement.LastFallFireAt = bS
									if type(aS.fireRemote) == "function" then
										aS.fireRemote(
											"Humanoid.StateChanged",
											nil,
											"Landed",
											{ Previous = 0, Current = 0 }
										)
									end
								end
							end
							if bs("NoAnims", _F) or bs("AnimSpeedEnabled", _F) then
								local bS = bR:FindFirstChildOfClass("Animator")
								if bS then
									local bT = _tn(bs("AnimSpeed", 1.0)) or 1.0
									for _, bU in _ip(bS:GetPlayingAnimationTracks()) do
										if bs("NoAnims", _F) then
											_pc(bU.Stop, bU, 0)
										elseif bs("AnimSpeedEnabled", _F) then
											_pc(bU.AdjustSpeed, bU, bT)
										end
									end
								end
							end
							if bs("Noclip", _F) then
								for _, bS in _ip(bP:GetDescendants()) do
									if bS:IsA("BasePart") then
										if aW.OrigCollide[bS] == nil then
											aW.OrigCollide[bS] = bS.CanCollide
										end
										if bS.CanCollide then
											bS.CanCollide = _F
										end
									end
								end
							end
							if bs("FreezeChar", _F) then
								bQ.Anchored = _T
							elseif bQ.Anchored and not bs("AutoFarmMobs", _F) and not bs("AutoFarmPlrs", _F) then
								bQ.Anchored = _F
							end
							if bs("SitChar", _F) and not bR.Sit then
								bR.Sit = _T
							end
							if bs("SpinChar", _F) then
								local bS = _tn(bs("SpinSpeed", 24)) or 24
								M3.Movement.SpinAngle = (M3.Movement.SpinAngle + bS * (_tn(dt) or 0.016))
									% (math.pi * 2)
								local bT = bQ.Position
								bQ.CFrame = _cf(bT) * _ca(0, M3.Movement.SpinAngle, 0)
							end
						end
						local function bP()
							local rn = a0("raknet")
							if type(rn) == "table" then
								return rn
							end
							return nil
						end
						local function bQ()
							local sh = a0("shared")
							if type(sh) == "table" then
								return sh
							end
							return nil
						end
						function bD.setFakeLagEnabled(bR, bS)
							aW.FakeLag = bR == _T
							if bS ~= nil then
								aW.FakeLagMs = _mc(_tn(bS) or 200, 20, 2500)
							end
							local rn = bP()
							local sh = bQ()
							if not aW.FakeLag then
								M3.Raknet.FakeLagRunning = _F
								if M3.Raknet.FakeLagHook and rn and type(rn.remove_send_hook) == "function" then
									_pc(rn.remove_send_hook, M3.Raknet.FakeLagHook)
								end
								if sh and sh._zh_fakelag and rn and type(rn.remove_send_hook) == "function" then
									_pc(rn.remove_send_hook, sh._zh_fakelag)
								end
								M3.Raknet.FakeLagHook = nil
								if sh then
									sh._zh_fakelag = nil
								end
								for _, bT in _ip(M3.Raknet.FakeLagQueue) do
									if rn and type(rn.send) == "function" and bT.buf then
										_pc(rn.send, bT.buf, bT.pri, bT.rel, bT.ord)
									end
								end
								table.clear(M3.Raknet.FakeLagQueue)
								return
							end
							if not rn or type(rn.add_send_hook) ~= "function" then
								aW.FakeLag = _F
								if aT and aT.Toggles and aT.Toggles.FakeLag and aT.Toggles.FakeLag.SetValue then
									_pc(aT.Toggles.FakeLag.SetValue, aT.Toggles.FakeLag, _F)
								elseif aT and aT.Options and aT.Options.FakeLag and aT.Options.FakeLag.SetValue then
									_pc(aT.Options.FakeLag.SetValue, aT.Options.FakeLag, _F)
								end
								bu("RakNet", "raknet not available in this executor", 3, "Warning")
								return
							end
							if sh and sh._zh_fakelag and type(rn.remove_send_hook) == "function" then
								_pc(rn.remove_send_hook, sh._zh_fakelag)
								sh._zh_fakelag = nil
							end
							local bT = function(bU)
								local ms = _tn(bs("FakeLagMs", 200)) or 200
								_tin(
									M3.Raknet.FakeLagQueue,
									{
										buf = bU.AsBuffer,
										pri = bU.Priority,
										rel = bU.Reliability,
										ord = bU.OrderingChannel,
										sendAt = tick() + (ms / 1000),
									}
								)
								if type(bU.Block) == "function" then
									bU:Block()
								end
							end
							local bU, bV = _pc(rn.add_send_hook, bT)
							if bU then
								M3.Raknet.FakeLagHook = bV or bT
								if sh then
									sh._zh_fakelag = M3.Raknet.FakeLagHook
								end
							end
							if not M3.Raknet.FakeLagRunning then
								M3.Raknet.FakeLagRunning = _T
								_tks(function()
									while aW.FakeLag and not S.Unloaded do
										local bW = tick()
										for i = #M3.Raknet.FakeLagQueue, 1, -1 do
											local bX = M3.Raknet.FakeLagQueue[i]
											if bX and bX.sendAt <= bW then
												_trm(M3.Raknet.FakeLagQueue, i)
												if type(rn.send) == "function" and bX.buf then
													_pc(rn.send, bX.buf, bX.pri, bX.rel, bX.ord)
												end
											end
										end
										_tkw(0.016)
									end
									M3.Raknet.FakeLagRunning = _F
								end)
							end
							bu("Fake Lag", _sf("Fake Lag ON (%dms)", aW.FakeLagMs), 2, "Info")
						end
						function bD.setRaknetDesyncEnabled(bR)
							aW.RaknetDesync = bR == _T
							local rn = bP()
							local sh = bQ()
							if not aW.RaknetDesync then
								M3.Raknet.DesyncActive = _F
								if M3.Raknet.DesyncHook and rn and type(rn.remove_send_hook) == "function" then
									_pc(rn.remove_send_hook, M3.Raknet.DesyncHook)
								end
								if sh and sh._zh_desync and rn and type(rn.remove_send_hook) == "function" then
									_pc(rn.remove_send_hook, sh._zh_desync)
								end
								M3.Raknet.DesyncHook = nil
								if sh then
									sh._zh_desync = nil
								end
								bu("Desync", "Desync OFF", 2, "Info")
								return
							end
							if not rn or type(rn.add_send_hook) ~= "function" then
								aW.RaknetDesync = _F
								if
									aT
									and aT.Toggles
									and aT.Toggles.RaknetDesync
									and aT.Toggles.RaknetDesync.SetValue
								then
									_pc(aT.Toggles.RaknetDesync.SetValue, aT.Toggles.RaknetDesync, _F)
								elseif
									aT
									and aT.Options
									and aT.Options.RaknetDesync
									and aT.Options.RaknetDesync.SetValue
								then
									_pc(aT.Options.RaknetDesync.SetValue, aT.Options.RaknetDesync, _F)
								end
								bu("RakNet", "raknet not available in this executor", 3, "Warning")
								return
							end
							if sh and sh._zh_desync and type(rn.remove_send_hook) == "function" then
								_pc(rn.remove_send_hook, sh._zh_desync)
								sh._zh_desync = nil
							end
							local bS = function(bT)
								if aW.RaknetDesync and type(bT.Block) == "function" then
									bT:Block()
								end
							end
							local bT, bU = _pc(rn.add_send_hook, bS)
							if bT then
								M3.Raknet.DesyncHook = bU or bS
								if sh then
									sh._zh_desync = M3.Raknet.DesyncHook
								end
								M3.Raknet.DesyncActive = _T
								bu("Desync", "Desync ON", 2, "Info")
							end
						end
						bD._stepFly = bN
						bD._stepMovementPhysics = bO
					end
					do
						local bN = "KatalystHub/dokkodo/rejoin_spot.json"
						local function bO(bP)
							if type(bP) ~= "string" or not a6 then
								return bP
							end
							local bQ = bP
							if bm then
								local n = bm.Name
								local d = bm.DisplayName
								if #n >= 2 then
									local bR = n:gsub("%p", "%%%1")
									bQ = bQ:gsub(bR, "ZeroPlayer")
								end
								if #d >= 2 and d ~= n then
									local bR = d:gsub("%p", "%%%1")
									bQ = bQ:gsub(bR, "ZeroPlayer")
								end
							end
							return bQ
						end
						local function bP(bQ)
							if not bm or not bQ or not bQ.Parent then
								return
							end
							if bQ:IsA("TextLabel") or bQ:IsA("TextButton") then
								local bR = bQ.Text
								if
									type(bR) == "string" and (bR:find(bm.Name, 1, _T) or bR:find(bm.DisplayName, 1, _T))
								then
									if M3.Streamer.OrigGuiText[bQ] == nil then
										M3.Streamer.OrigGuiText[bQ] = bR
									end
									bQ.Text = bO(bR)
								end
							end
						end
						function bC.setStreamerModeEnabled(bQ)
							aW.StreamerMode = bQ == _T
							local pg = bm and bm:FindFirstChild("PlayerGui")
							if M3.Streamer.DescendantConn then
								_pc(function()
									M3.Streamer.DescendantConn:Disconnect()
								end)
								M3.Streamer.DescendantConn = nil
							end
							if aW.StreamerMode then
								if pg then
									for _, bR in _ip(pg:GetDescendants()) do
										bP(bR)
									end
									local bR = pg:FindFirstChild("ChestUI")
									local bS = bR and bR:FindFirstChild("Container")
									local bT = bS and bS:FindFirstChild("PlayerName")
									if bT and bT:IsA("GuiObject") then
										if M3.Streamer.OrigChestNameVisible == nil then
											M3.Streamer.OrigChestNameVisible = bT.Visible
										end
										bT.Visible = _F
									end
									M3.Streamer.DescendantConn = pg.DescendantAdded:Connect(function(bU)
										if aW.StreamerMode then
											task.defer(bP, bU)
										end
									end)
								end
								if workspace then
									local bR = workspace:FindFirstChild("DialogueInteractables")
									if bR then
										for _, bS in _ip(bR:GetDescendants()) do
											if bS:IsA("TextLabel") and bm and bS.Text:find(bm.Name, 1, _T) then
												if M3.Streamer.OrigDialogueText[bS] == nil then
													M3.Streamer.OrigDialogueText[bS] = bS.Text
												end
												bS.Text = bO(bS.Text)
											end
										end
									end
								end
							else
								for bR, bS in _pr(M3.Streamer.OrigGuiText) do
									if bR and bR.Parent then
										_pc(function()
											bR.Text = bS
										end)
									end
								end
								table.clear(M3.Streamer.OrigGuiText)
								for bR, bS in _pr(M3.Streamer.OrigDialogueText) do
									if bR and bR.Parent then
										_pc(function()
											bR.Text = bS
										end)
									end
								end
								table.clear(M3.Streamer.OrigDialogueText)
								if pg and M3.Streamer.OrigChestNameVisible ~= nil then
									local bR = pg:FindFirstChild("ChestUI")
									local bS = bR and bR:FindFirstChild("Container")
									local bT = bS and bS:FindFirstChild("PlayerName")
									if bT and bT:IsA("GuiObject") then
										bT.Visible = M3.Streamer.OrigChestNameVisible == _T
									end
									M3.Streamer.OrigChestNameVisible = nil
								end
							end
						end
						function bC.getValidWebhookURL()
							local bQ = _ts(bs("WebhookURL", "")):match("^%s*(.-)%s*$") or ""
							if bQ == "" then
								return nil
							end
							if
								bQ:find("^https://discord%.com/api/webhooks/")
								or bQ:find("^https://discordapp%.com/api/webhooks/")
							then
								return bQ
							end
							return nil
						end
						function bC.sendEventWebhook(bQ, bR, bS, bT)
							local bU = bC.getValidWebhookURL()
							if not bU then
								return _F
							end
							local bV = bw()
							if not bV or not bd then
								return _F
							end
							local bW = bE()
							local bX = M3.Webhook.LastSentAt[bQ] or 0
							if bQ ~= "Test" and (bW - bX) < 12 then
								return _F
							end
							M3.Webhook.LastSentAt[bQ] = bW
							local bY = {
								username = "Katalyst — Dokkodo",
								embeds = {
									{
										title = _ts(bR or "Dokkodo Event"),
										description = _ts(bS or ""),
										color = _tn(bT) or 5793266,
										fields = {
											{ name = "Player", value = bm and bm.Name or "Unknown", inline = _T },
											{ name = "PlaceId", value = _ts(game.PlaceId), inline = _T },
											{ name = "JobId", value = _ts(game.JobId), inline = _F },
										},
										footer = { text = "Katalyst • " .. os.date("!%Y-%m-%d %H:%M:%S UTC") },
									},
								},
							}
							_tks(function()
								_pc(
									bV,
									{
										Url = bU,
										Method = "POST",
										Headers = { ["Content-Type"] = "application/json" },
										Body = bd:JSONEncode(bY),
									}
								)
							end)
							return _T
						end
						function bC.scanStaffWatchdog(bQ)
							if not a6 then
								return {}
							end
							local bR = {}
							for _, bS in _ip(a6:GetPlayers()) do
								if bS ~= bm then
									local bT = bC.getStaffRoleName(bS)
									if bT then
										_tin(bR, { player = bS, role = bT })
										if bQ or not M3.Staff.FlaggedUserIds[bS.UserId] then
											M3.Staff.FlaggedUserIds[bS.UserId] = bT
											bu(
												"Staff Watchdog",
												_sf("%s (%s) detected in server!", bS.Name, bT),
												6,
												"Warning"
											)
											if bs("WebhookStaffAlert", _F) then
												bC.sendEventWebhook(
													"Staff_" .. _ts(bS.UserId),
													"Staff Detected in Server",
													_sf("**%s** (@%s) — Role: `%s`", bS.DisplayName, bS.Name, bT),
													15548997
												)
											end
											local bU = bE()
											if (bU - M3.Staff.LastAutoActionAt) > 10 then
												if bs("StaffAutoLeave", _F) and bm then
													M3.Staff.LastAutoActionAt = bU
													_pc(
														bm.Kick,
														bm,
														"Katalyst Staff Watchdog: " .. bS.Name .. " (" .. bT .. ")"
													)
													return bR
												elseif bs("StaffAutoHop", _F) and type(bC.hopServer) == "function" then
													M3.Staff.LastAutoActionAt = bU
													_tks(bC.hopServer, bs("HopTo", "Smallest"))
													return bR
												end
											end
										end
									end
								end
							end
							return bR
						end
						function bC.setStaffWatchdogEnabled(bQ)
							aW.StaffAlert = bQ == _T
							if M3.Staff.JoinConn then
								_pc(function()
									M3.Staff.JoinConn:Disconnect()
								end)
								M3.Staff.JoinConn = nil
							end
							if aW.StaffAlert and a6 then
								M3.Staff.JoinConn = a6.PlayerAdded:Connect(function()
									if aW.StaffAlert and not S.Unloaded then
										_tkd(1.0, function()
											bC.scanStaffWatchdog(_F)
										end)
									end
								end)
								_tks(bC.scanStaffWatchdog, _F)
							end
						end
						local function bQ()
							local bR = bs("NearbyNotifier", _F)
							local bS = bs("CombatProximityAlert", _F)
							if not bR and not bS then
								return
							end
							local bT = bH(bm)
							if not bT or not a6 then
								return
							end
							local bU = bS and (_tn(bs("ProximityDist", 65)) or 65)
								or (_tn(bs("AlertRange", 200)) or 200)
							local bV = bE()
							for _, bW in _ip(a6:GetPlayers()) do
								if bW ~= bm then
									local pr = bH(bW)
									local ch = bW.Character
									if pr then
										local bX = (pr.Position - bT.Position).Magnitude
										if bX <= bU then
											local bY = _F
											if bS and ch then
												local bZ = ch:FindFirstChildOfClass("Tool")
												local b0 = ch:FindFirstChildOfClass("Humanoid")
												local b1 = b0 and b0:FindFirstChildOfClass("Animator")
												if bZ or (b1 and #b1:GetPlayingAnimationTracks() > 1) then
													bY = _T
												end
											end
											if
												(not bS or bY)
												and (bV - (M3.Proximity.LastAlertAt[bW.UserId] or 0)) > 12
											then
												M3.Proximity.LastAlertAt[bW.UserId] = bV
												if bS then
													bu(
														"Combat Proximity",
														_sf("%s is attacking nearby [%.0fm]", bW.DisplayName, bX),
														4,
														"Warning"
													)
												end
												if bs("WebhookProximity", _F) then
													bC.sendEventWebhook(
														"Prox_" .. _ts(bW.UserId),
														"Player Proximity Alert",
														_sf(
															"**%s** (@%s) came within `%.0fm`",
															bW.DisplayName,
															bW.Name,
															bX
														),
														16753920
													)
												end
											end
										end
									end
								end
							end
						end
						local function bR()
							if be then
								_pc(function()
									be:CaptureController()
									be:ClickButton2(_v2(0, 0))
								end)
							end
							if bf and type(bf.SendKeyEvent) == "function" then
								_pc(function()
									bf:SendKeyEvent(_T, Enum.KeyCode.Unknown, _F, game)
									bf:SendKeyEvent(_F, Enum.KeyCode.Unknown, _F, game)
								end)
							end
						end
						function bC.setIdleKeepAliveEnabled(bS)
							aW.IdleKeepAlive = bS == _T
							aW.AntiAfk = aW.AntiAfk or bS == _T
							if M3.Idle.IdledConn then
								_pc(function()
									M3.Idle.IdledConn:Disconnect()
								end)
								M3.Idle.IdledConn = nil
							end
							if bS and bm and bm.Idled then
								M3.Idle.IdledConn = bm.Idled:Connect(bR)
							end
						end
						local function bS()
							if not bs("IdleKeepAlive", _F) and not bs("AntiAfk", _F) then
								return
							end
							local bT = bE()
							local bU = _mx(30, _tn(bs("IdleInterval", 120)) or 120)
							if (bT - M3.Idle.LastPulseAt) >= bU then
								M3.Idle.LastPulseAt = bT
								bR()
							end
						end
						function bC.disableErrorConnections()
							local bT = a0("getconnections")
							if type(bT) ~= "function" then
								return 0
							end
							local bU = 0
							if bk then
								local ok, bV = _pc(bT, bk.Error)
								if ok and type(bV) == "table" then
									for _, bW in _ip(bV) do
										if bW and type(bW.Disable) == "function" then
											_pc(bW.Disable, bW)
											bU = bU + 1
										end
									end
								end
							end
							return bU
						end
						function bC.saveRejoinSpot()
							local bT = bH(bm)
							if not bT or not bd then
								return _F
							end
							local bU = a0("writefile")
							local bV = a0("makefolder")
							if type(bU) ~= "function" then
								return _F
							end
							if type(bV) == "function" then
								_pc(bV, "KatalystHub")
								_pc(bV, "KatalystHub/dokkodo")
							end
							local bW = { bT.CFrame:GetComponents() }
							local ok = _pc(bU, bN, bd:JSONEncode({ place = game.PlaceId, at = os.time(), cf = bW }))
							return ok
						end
						function bC.rejoinSameSpot()
							bC.saveRejoinSpot()
							bu("Rejoin", "Saving position & rejoining this server", 3, "Info")
							if bc and bm then
								task.defer(pcall, bc.TeleportToPlaceInstance, bc, game.PlaceId, game.JobId, bm)
							end
						end
						function bC.tryRestoreRejoinSpot()
							if M3.Rejoin.SpotRestored then
								return
							end
							M3.Rejoin.SpotRestored = _T
							local bT = a0("isfile")
							local bU = a0("readfile")
							local bV = a0("delfile")
							if type(bT) ~= "function" or type(bU) ~= "function" or not bd then
								return
							end
							local bW, bX = _pc(bT, bN)
							if not bW or not bX then
								return
							end
							local bY, bZ = _pc(bU, bN)
							if type(bV) == "function" then
								_pc(bV, bN)
							end
							if not bY or type(bZ) ~= "string" then
								return
							end
							local b0, b1 = _pc(bd.JSONDecode, bd, bZ)
							if not b0 or type(b1) ~= "table" or _tn(b1.place) ~= game.PlaceId then
								return
							end
							if type(b1.at) == "number" and (os.time() - b1.at) > 180 then
								return
							end
							if type(b1.cf) == "table" and #b1.cf >= 12 then
								_tks(function()
									local b2 = bH(bm)
									if not b2 and bm then
										local ch = bm.Character or bm.CharacterAdded:Wait()
										b2 = ch and ch:WaitForChild("HumanoidRootPart", 8)
									end
									if b2 then
										_tkw(0.35)
										local b3 = _cf(table.unpack(b1.cf, 1, 12))
										b2.CFrame = b3
										bu("Rejoin", "Restored saved spot", 3, "Success")
									end
								end)
							end
						end
						function bC.setAutoRejoinDisconnect(bT)
							aW.AutoRejoinDisconnect = bT == _T
							if M3.Rejoin.ErrorConn then
								_pc(function()
									M3.Rejoin.ErrorConn:Disconnect()
								end)
								M3.Rejoin.ErrorConn = nil
							end
							if M3.Rejoin.TpFailConn then
								_pc(function()
									M3.Rejoin.TpFailConn:Disconnect()
								end)
								M3.Rejoin.TpFailConn = nil
							end
							if not aW.AutoRejoinDisconnect then
								return
							end
							local function bU()
								local bV = bE()
								if (bV - M3.Rejoin.LastRejoinAt) < 5 or S.Unloaded then
									return
								end
								M3.Rejoin.LastRejoinAt = bV
								bC.saveRejoinSpot()
								if bc and bm then
									_tkd(1.2, function()
										local ok = _pc(bc.TeleportToPlaceInstance, bc, game.PlaceId, game.JobId, bm)
										if not ok then
											_pc(bc.Teleport, bc, game.PlaceId, bm)
										end
									end)
								end
							end
							if bh and bh.ErrorMessageChanged then
								M3.Rejoin.ErrorConn = bh.ErrorMessageChanged:Connect(function(bV)
									if aW.AutoRejoinDisconnect and type(bV) == "string" and #bV > 0 then
										bU()
									end
								end)
							end
							if bc and bc.TeleportInitFailed then
								M3.Rejoin.TpFailConn = bc.TeleportInitFailed:Connect(function()
									if aW.AutoRejoinDisconnect then
										bU()
									end
								end)
							end
						end
						bC._stepProximityWatchdog = bQ
						bC._stepIdleKeepAlive = bS
					end
					do
						local bN = "KatalystHub/dokkodo/servers.json"
						local function bO()
							local bP = a0("isfile")
							local bQ = a0("readfile")
							if type(bP) ~= "function" or type(bQ) ~= "function" or not bd then
								return {}
							end
							local bR, bS = _pc(bP, bN)
							if not bR or not bS then
								return {}
							end
							local bT, bU = _pc(bQ, bN)
							if not bT or type(bU) ~= "string" then
								return {}
							end
							local bV, bW = _pc(bd.JSONDecode, bd, bU)
							if bV and type(bW) == "table" then
								return bW
							end
							return {}
						end
						local function bP(bQ)
							local bR = a0("writefile")
							local bS = a0("makefolder")
							if type(bR) ~= "function" or not bd then
								return
							end
							if type(bS) == "function" then
								_pc(bS, "KatalystHub")
								_pc(bS, "KatalystHub/dokkodo")
							end
							_pc(bR, bN, bd:JSONEncode(bQ))
						end
						function bC.recordCurrentServer()
							if not game.JobId or #game.JobId == 0 then
								return
							end
							local bQ = bO()
							local bR = {
								{ id = game.JobId, placeId = game.PlaceId, players = a6 and #a6:GetPlayers() or 1, at = os.time() },
							}
							for _, bS in _ip(bQ) do
								if type(bS) == "table" and bS.id and bS.id ~= game.JobId and #bR < 12 then
									_tin(bR, bS)
								end
							end
							M3.ServerBrowser.RecentServers = bR
							bP(bR)
						end
						function bC.getRecentServerDropdownValues()
							local bQ = bO()
							M3.ServerBrowser.RecentServers = bQ
							table.clear(M3.ServerBrowser.RecentLabelMap)
							local bR = {}
							for i, bS in _ip(bQ) do
								if type(bS) == "table" and bS.id then
									local bT = _ts(bS.id):sub(1, 8)
									local bU = _sf("#%d  %s... (%d plrs)", i, bT, _tn(bS.players) or 0)
									M3.ServerBrowser.RecentLabelMap[bU] = bS
									_tin(bR, bU)
								end
							end
							if #bR == 0 then
								_tin(bR, "No recent servers")
							end
							return bR
						end
						function bC.fetchPublicServers(bQ)
							if not bd then
								return {}
							end
							local bR = (_ts(bQ or "Smallest") == "Fullest") and "Desc" or "Asc"
							local bS = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								bR
							)
							local bT = nil
							local bU = bw()
							if bU then
								local bV, bW = _pc(bU, { Url = bS, Method = "GET" })
								if bV and type(bW) == "table" and type(bW.Body) == "string" then
									bT = bW.Body
								end
							end
							if not bT and game and type(game.HttpGet) == "function" then
								local bV, bW = _pc(game.HttpGet, game, bS)
								if bV and type(bW) == "string" then
									bT = bW
								end
							end
							if type(bT) ~= "string" then
								return {}
							end
							local bV, bW = _pc(bd.JSONDecode, bd, bT)
							if not bV or type(bW) ~= "table" or type(bW.data) ~= "table" then
								return {}
							end
							local bX = _tn(bs("ServerMinPlayers", 0)) or 0
							local bY = _tn(bs("ServerMaxPlayers", 100)) or 100
							local bZ = {}
							for _, b0 in _ip(bW.data) do
								if type(b0) == "table" and b0.id and b0.id ~= game.JobId then
									local b1 = _tn(b0.playing) or 0
									local b2 = _tn(b0.maxPlayers) or 100
									if b1 < b2 and b1 >= bX and b1 <= bY then
										_tin(
											bZ,
											{ id = b0.id, playing = b1, maxPlayers = b2, ping = _tn(b0.ping) or 999 }
										)
									end
								end
							end
							if _ts(bQ) == "Lowest Ping" then
								table.sort(bZ, function(a, b)
									return a.ping < b.ping
								end)
							end
							M3.ServerBrowser.PublicServers = bZ
							return bZ
						end
						function bC.getPublicServerDropdownValues(bQ)
							local bR = bC.fetchPublicServers(bQ)
							table.clear(M3.ServerBrowser.ServerLabelMap)
							local bS = {}
							for i, bT in _ip(bR) do
								local bU = (bT.ping and bT.ping < 999) and _sf("%dms", _mf(bT.ping)) or "--ms"
								local bV = _sf("#%d  %d/%d players  %s", i, bT.playing, bT.maxPlayers, bU)
								M3.ServerBrowser.ServerLabelMap[bV] = bT.id
								_tin(bS, bV)
							end
							if #bS == 0 then
								_tin(bS, "No servers found")
							end
							return bS
						end
						function bC.joinServerById(bQ, bR)
							local bS = _tn(bQ) or game.PlaceId
							local bT = _ts(bR or ""):match("^%s*(.-)%s*$") or ""
							if #bT < 8 then
								bu("Server", "Enter a valid Job ID", 2, "Warning")
								return _F
							end
							if bc and bm then
								local ok = _pc(bc.TeleportToPlaceInstance, bc, bS, bT, bm)
								if not ok then
									bu("Server", "Couldn't join that server", 3, "Error")
									return _F
								end
								return _T
							end
							return _F
						end
						function bC.parseAndJoinServerLink(bQ)
							local bR = _ts(bQ or ""):match("^%s*(.-)%s*$") or ""
							if bR == "" then
								bu("Server Link", "Paste a server link or Job ID first", 2, "Warning")
								return _F
							end
							local bS = bR:match("gameInstanceId=([%x%-]+)")
							local bT = _tn(bR:match("placeId=(%d+)")) or game.PlaceId
							if not bS then
								bS = bR:match("([%x]+%-[%x]+%-[%x]+%-[%x]+%-[%x]+)")
							end
							if not bS then
								bu("Server Link", "That isn't a valid server link or Job ID", 3, "Error")
								return _F
							end
							return bC.joinServerById(bT, bS)
						end
						function bC.hopServer(bQ)
							local bR = _ts(bQ or bs("HopTo", "Smallest"))
							local bS = bC.fetchPublicServers(bR)
							if #bS == 0 then
								bu("Server Hop", "No other server found, rejoining", 3, "Warning")
								if bc and bm then
									_pc(bc.TeleportToPlaceInstance, bc, game.PlaceId, game.JobId, bm)
								end
								return _F
							end
							local bT = bS[1]
							if bR == "Random" then
								bT = bS[math.random(1, #bS)]
							end
							if bs("WebhookServerHop", _F) then
								bC.sendEventWebhook(
									"ServerHop",
									"Server Hopping",
									_sf(
										"Mode: `%s` | Target: `%d/%d` players (`%s`)",
										bR,
										bT.playing,
										bT.maxPlayers,
										_ts(bT.id)
									),
									3447003
								)
							end
							bu("Server Hop", _sf("Hopping to a server with %d players", bT.playing), 3, "Info")
							return bC.joinServerById(game.PlaceId, bT.id)
						end
						function bC.setHopTimerEnabled(bQ, bR)
							aW.HopTimer = bQ == _T
							if bR ~= nil then
								aW.HopTimerMinutes = _mc(_tn(bR) or 30, 1, 240)
							end
							if aW.HopTimer then
								M3.ServerBrowser.HopTargetAt = bE() + (aW.HopTimerMinutes * 60)
							else
								M3.ServerBrowser.HopTargetAt = 0
								if M3.Labels.HopTimer and type(M3.Labels.HopTimer.SetText) == "function" then
									_pc(M3.Labels.HopTimer.SetText, M3.Labels.HopTimer, "Timer is off")
								end
							end
						end
						local function bQ()
							if not bs("HopTimer", _F) then
								return
							end
							local bR = bE()
							if M3.ServerBrowser.HopTargetAt <= 0 then
								M3.ServerBrowser.HopTargetAt = bR + ((_tn(bs("HopTimerMinutes", 30)) or 30) * 60)
							end
							local bS = _mx(0, math.ceil(M3.ServerBrowser.HopTargetAt - bR))
							if M3.Labels.HopTimer and type(M3.Labels.HopTimer.SetText) == "function" then
								local bT = _mf(bS / 60)
								local bU = bS % 60
								_pc(M3.Labels.HopTimer.SetText, M3.Labels.HopTimer, _sf("Hopping in %d:%02d", bT, bU))
							end
							if bS <= 0 and (bR - M3.ServerBrowser.LastHopTick) > 15 then
								M3.ServerBrowser.LastHopTick = bR
								M3.ServerBrowser.HopTargetAt = bR + ((_tn(bs("HopTimerMinutes", 30)) or 30) * 60)
								bu("Hop Timer", "Time's up, hopping servers", 3, "Info")
								_tks(bC.hopServer, bs("HopTo", "Smallest"))
							end
						end
						function bC.copyServerLink()
							local bR = a0("setclipboard")
							local bS = _sf(
								"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
								game.PlaceId,
								game.JobId
							)
							if type(bR) == "function" and _pc(bR, bS) then
								bu("Server", "Server link copied", 2, "Success")
								return _T
							end
							bu("Server", "Couldn't copy server link", 2, "Error")
							return _F
						end
						function bC.copyJobId()
							local bR = a0("setclipboard")
							if type(bR) == "function" and _pc(bR, _ts(game.JobId)) then
								bu("Server", "Job ID copied", 2, "Success")
								return _T
							end
							bu("Server", "Couldn't copy Job ID", 2, "Error")
							return _F
						end
						function bC.fetchPlaceName()
							if not bl then
								return M3.ServerBrowser.PlaceName
							end
							_tks(function()
								local ok, bR = _pc(bl.GetProductInfo, bl, game.PlaceId)
								if ok and type(bR) == "table" and bR.Name then
									M3.ServerBrowser.PlaceName = _ts(bR.Name)
									if M3.Labels.GameName and type(M3.Labels.GameName.SetText) == "function" then
										_pc(M3.Labels.GameName.SetText, M3.Labels.GameName, M3.ServerBrowser.PlaceName)
									end
								end
							end)
							return M3.ServerBrowser.PlaceName
						end
						local function bR()
							local bS = M3.Labels.ServerInfo
							if not bS or type(bS.SetText) ~= "function" then
								return
							end
							local bT = a6 and #a6:GetPlayers() or 1
							local bU = a6 and a6.MaxPlayers or 0
							local bV = bC.getPingMs()
							local bW = bL(bC.getServerAgeSec())
							_pc(
								bS.SetText,
								bS,
								_sf(
									"%s | Players: %d/%d | Ping: %d ms | Age: %s",
									M3.ServerBrowser.PlaceName,
									bT,
									bU,
									bV,
									bW
								)
							)
						end
						local function bS()
							if M3.Webhook.CharConn or not bm then
								return
							end
							local function bT(ch)
								if M3.Webhook.DeathConn then
									_pc(function()
										M3.Webhook.DeathConn:Disconnect()
									end)
									M3.Webhook.DeathConn = nil
								end
								if not ch then
									return
								end
								local bU = ch:FindFirstChildOfClass("Humanoid") or ch:WaitForChild("Humanoid", 5)
								if bU then
									M3.Webhook.DeathConn = bU.Died:Connect(function()
										if bs("WebhookDeath", _F) then
											local bV = bE()
											if (bV - M3.Webhook.LastDeathAt) > 4 then
												M3.Webhook.LastDeathAt = bV
												bC.sendEventWebhook(
													"Death",
													"Character Died",
													"Your character died in Dokkodo.",
													15158332
												)
											end
										end
									end)
								end
							end
							M3.Webhook.CharConn = bm.CharacterAdded:Connect(bT)
							if bm.Character then
								task.defer(bT, bm.Character)
							end
						end
						bC._stepHopTimer = bQ
						bC._stepServerStatusLabel = bR
						bC._bindDeathWebhookWatcher = bS
					end
					do
						local function bN(bO, bP, bQ)
							if not bO or type(bO.AddToggle) ~= "function" or not bt(bP) then
								return nil
							end
							return bO:AddToggle(bP, bQ)
						end
						local function bO(bP, bQ, bR)
							if not bP or type(bP.AddSlider) ~= "function" or not bt(bQ) then
								return nil
							end
							return bP:AddSlider(bQ, bR)
						end
						local function bP(bQ, bR, bS)
							if not bQ or type(bQ.AddDropdown) ~= "function" or not bt(bR) then
								return nil
							end
							return bQ:AddDropdown(bR, bS)
						end
						local function bQ(bR, bS, bT)
							if not bR or type(bR.AddInput) ~= "function" or not bt(bS) then
								return nil
							end
							return bR:AddInput(bS, bT)
						end
						local function bR(bS, bT, bU)
							if not bS or type(bS.AddColorPicker) ~= "function" or not bt(bT) then
								return nil
							end
							return bS:AddColorPicker(bT, bU)
						end
						local bS = aV.VisualsTab
						local bT = aV.ESPCfgSub
						local bU = aV.MoveTab
						local bV = aV.ServerTab
						if bS and type(bS.AddGroupbox) == "function" then
							local bW = bS:AddGroupbox("World & Interactable ESP", "compass")
							bN(bW, "ItemESP", {
								Text = "Item & Drop ESP",
								Description = "Highlights dropped items and pickups",
								Default = _F,
								Callback = function(v)
									aW.ItemESP = v == _T
									if not aW.ItemESP then
										bC.clearWorldCategory("Items")
									end
								end,
							})
							bR(bW, "ItemESPColor", {
								Text = "Item ESP Color",
								Default = aW.ItemESPColor,
								Callback = function(c)
									aW.ItemESPColor = c
								end,
							})
							bN(bW, "ChestESP", {
								Text = "Chest ESP",
								Description = "Highlights chests and treasure spawns",
								Default = _F,
								Callback = function(v)
									aW.ChestESP = v == _T
									if not aW.ChestESP then
										bC.clearWorldCategory("Chests")
									end
								end,
							})
							bR(bW, "ChestESPColor", {
								Text = "Chest ESP Color",
								Default = aW.ChestESPColor,
								Callback = function(c)
									aW.ChestESPColor = c
								end,
							})
							bN(bW, "AreaESP", {
								Text = "Area & Torii ESP",
								Description = "Highlights area gates and Torii portals",
								Default = _F,
								Callback = function(v)
									aW.AreaESP = v == _T
									if not aW.AreaESP then
										bC.clearWorldCategory("Areas")
									end
								end,
							})
							bR(bW, "AreaESPColor", {
								Text = "Area ESP Color",
								Default = aW.AreaESPColor,
								Callback = function(c)
									aW.AreaESPColor = c
								end,
							})
							bN(bW, "NpcESP", {
								Text = "NPC & Dialogue ESP",
								Description = "Highlights NPCs and dialogue interactables",
								Default = _F,
								Callback = function(v)
									aW.NpcESP = v == _T
									if not aW.NpcESP then
										bC.clearWorldCategory("NPCs")
									end
								end,
							})
							bR(bW, "NpcESPColor", {
								Text = "NPC ESP Color",
								Default = aW.NpcESPColor,
								Callback = function(c)
									aW.NpcESPColor = c
								end,
							})
							bO(bW, "WorldESPDist", {
								Text = "World ESP Distance",
								Default = 3500,
								Min = 200,
								Max = 15000,
								Decimals = 0,
								Callback = function(v)
									aW.WorldESPDist = _tn(v) or 3500
								end,
							})
							bW:AddButton({
								Text = "TP Nearest Item",
								Callback = function()
									bC.teleportNearestWorldTarget("Items")
								end,
							})
							bW:AddButton({
								Text = "TP Nearest Chest",
								Callback = function()
									bC.teleportNearestWorldTarget("Chests")
								end,
							})
							bW:AddButton({
								Text = "TP Nearest Area Gate",
								Callback = function()
									bC.teleportNearestWorldTarget("Areas")
								end,
							})
							bW:AddButton({
								Text = "Clear All ESP Overlays",
								Callback = function()
									bC.clearAllEspOverlays()
									bu("ESP", "Cleared all ESP overlays", 2, "Info")
								end,
							})
							local bX = bS:AddGroupbox("Camera & Lighting Extras", "camera")
							bO(bX, "BrightVal", {
								Text = "FullBright Intensity",
								Description = "How bright FullBright is",
								Default = 2,
								Min = 1,
								Max = 8,
								Decimals = 1,
								Callback = function(v)
									aW.BrightVal = _tn(v) or 2
									if aW.FullBright then
										bC.applyFullBright(_T, aW.BrightVal)
									end
								end,
							})
							bN(bX, "ForceTime", {
								Text = "Force Clock Time",
								Default = _F,
								Callback = function(v)
									bC.setForceTimeEnabled(v, aW.ForceHour)
								end,
							})
							bO(bX, "ForceHour", {
								Text = "Clock Hour",
								Default = 14,
								Min = 0,
								Max = 24,
								Decimals = 1,
								Callback = function(v)
									bC.setForceTimeEnabled(aW.ForceTime, v)
								end,
							})
							bN(bX, "InfZoom", {
								Text = "Infinite Camera Zoom",
								Default = _F,
								Callback = function(v)
									bC.setInfZoomEnabled(v)
								end,
							})
							bO(bX, "FreeCamSens", {
								Text = "FreeCam Look Sensitivity",
								Description = "How fast the free camera turns",
								Default = 0.25,
								Min = 0.05,
								Max = 1.5,
								Decimals = 2,
								Callback = function(v)
									aW.FreeCamSens = _tn(v) or 0.25
								end,
							})
							bN(bX, "CursorFilled", {
								Text = "Cursor Dot Filled",
								Default = _T,
								Callback = function(v)
									aW.CursorFilled = v == _T
									bC.updateCrosshairAndCursor()
								end,
							})
							bN(bX, "FollowCursor", {
								Text = "Follow Mouse Cursor",
								Default = _F,
								Callback = function(v)
									aW.FollowCursor = v == _T
								end,
							})
							bR(bX, "CursorColor", {
								Text = "Crosshair / Cursor Color",
								Default = aW.CursorColor,
								Callback = function(c)
									aW.CursorColor = c
									bC.updateCrosshairAndCursor()
								end,
							})
							local bY = bS:AddGroupbox("Performance & AFK Render", "cpu")
							M3.Labels.PerfInfo = bY:AddLabel("60 fps  |  Memory: -- MB  |  Server Age: 0s")
							bN(bY, "GraphicsOptimizer", {
								Text = "Boost FPS (Graphics Optimizer)",
								Description = "Turns off particles, water waves, shadows and post effects",
								Default = _F,
								Callback = function(v)
									bC.applyGraphicsOptimizer(v)
								end,
							})
							bN(bY, "HidePlayers", {
								Text = "Hide Other Players",
								Default = _F,
								Callback = function(v)
									bC.setHidePlayersEnabled(v)
								end,
							})
							bN(bY, "Disable3DRendering", {
								Text = "Disable 3D Rendering (AFK)",
								Default = _F,
								Callback = function(v)
									bC.setDisable3DRendering(v)
								end,
							})
							bN(bY, "HideScreenAFK", {
								Text = "Hide Screen (AFK)",
								Default = _F,
								Callback = function(v)
									bC.setHideScreenAFK(v)
								end,
							})
							bN(bY, "FPSCapEnabled", {
								Text = "Custom FPS Cap",
								Default = _F,
								Callback = function(v)
									bC.applyFPSCap(v, aW.FPSCap)
								end,
							})
							bO(bY, "FPSCap", {
								Text = "FPS Limit",
								Default = 60,
								Min = 15,
								Max = 240,
								Decimals = 0,
								Callback = function(v)
									bC.applyFPSCap(aW.FPSCapEnabled, v)
								end,
							})
						end
						if bT and type(bT.AddGroupbox) == "function" then
							local bW = bT:AddGroupbox("SlimeTime Style & Stream-Proof", "brush")
							bN(bW, "SlimetimeEnabled", {
								Text = "SlimeTime HUD Boxes",
								Description = "Renders 2D/Corner boxes, glow gradients and health bars",
								Default = _T,
								Callback = function(v)
									aW.SlimetimeEnabled = v == _T
								end,
							})
							bN(bW, "StreamProofESP", {
								Text = "Stream-Proof ESP (Drawing Only)",
								Description = "Hides Roblox BillboardGui/Highlight and draws via Drawing API",
								Default = _F,
								Callback = function(v)
									aW.StreamProofESP = v == _T
								end,
							})
							bP(bW, "BoxType", {
								Text = "Box Type",
								Description = "Choose box rendering style",
								Values = { "2D", "Corner" },
								Default = "2D",
								Callback = function(v)
									aW.BoxType = _ts(v or "2D")
								end,
							})
							bN(bW, "ESPGlow", {
								Text = "Box Glow",
								Description = "Add a glow around the boxes",
								Default = _T,
								Callback = function(v)
									aW.ESPGlow = v == _T
								end,
							})
							bO(bW, "GlowT1", {
								Text = "Glow Top Trans",
								Default = 0.72,
								Min = 0,
								Max = 1,
								Decimals = 2,
								Callback = function(v)
									aW.GlowT1 = _tn(v) or 0.72
								end,
							})
							bO(bW, "GlowT2", {
								Text = "Glow Bot Trans",
								Default = 0.72,
								Min = 0,
								Max = 1,
								Decimals = 2,
								Callback = function(v)
									aW.GlowT2 = _tn(v) or 0.72
								end,
							})
							bR(bW, "BoxTopColor", {
								Text = "Box Top",
								Default = aW.BoxTopColor,
								Callback = function(c)
									aW.BoxTopColor = c
								end,
							})
							bR(bW, "BoxBotColor", {
								Text = "Box Bottom",
								Default = aW.BoxBotColor,
								Callback = function(c)
									aW.BoxBotColor = c
								end,
							})
							bR(bW, "ChamsColor", {
								Text = "Chams Color",
								Default = aW.ChamsColor,
								Callback = function(c)
									aW.ChamsColor = c
								end,
							})
							bO(bW, "ChamsFillT", {
								Text = "Chams Fill Trans",
								Description = "How see-through chams are",
								Default = 0.55,
								Min = 0,
								Max = 1,
								Decimals = 2,
								Callback = function(v)
									aW.ChamsFillT = _tn(v) or 0.55
								end,
							})
							bN(bW, "ESPTracers", {
								Text = "Player Tracers",
								Default = _F,
								Callback = function(v)
									aW.ESPTracers = v == _T
								end,
							})
							bO(bW, "TracerThick", {
								Text = "Tracer Thickness",
								Description = "How thick tracer lines are",
								Default = 1.4,
								Min = 0.5,
								Max = 5,
								Decimals = 1,
								Callback = function(v)
									aW.TracerThick = _tn(v) or 1.4
								end,
							})
							bP(bW, "EspFont", {
								Text = "ESP Font",
								Description = "The font ESP text is written in",
								Values = {
									"JetBrains Mono",
									"Code",
									"RobotoMono",
									"GothamBold",
									"Gotham",
									"Ubuntu",
									"Arial",
									"SourceSansBold",
								},
								Default = "JetBrains Mono",
								Callback = function(v)
									bC.setSlimetimeFont(v)
								end,
							})
							bO(bW, "ESPFontSize", {
								Text = "ESP Font Size",
								Default = 13,
								Min = 10,
								Max = 22,
								Decimals = 0,
								Callback = function(v)
									aW.ESPFontSize = _tn(v) or 13
								end,
							})
							bN(bW, "ESPShowArmor", {
								Text = "Armor / Guard Bar",
								Default = _T,
								Callback = function(v)
									aW.ESPShowArmor = v == _T
								end,
							})
							bN(bW, "ESPShowInfo", {
								Text = "Race & Reiatsu Tag",
								Default = _T,
								Callback = function(v)
									aW.ESPShowInfo = v == _T
								end,
							})
							bO(bW, "ESPThrottle", {
								Text = "ESP Throttle (ms)",
								Default = 0,
								Min = 0,
								Max = 200,
								Decimals = 0,
								Callback = function(v)
									aW.ESPThrottle = _tn(v) or 0
								end,
							})
							local bX = bT:AddGroupbox("Mob ESP Options", "skull")
							bN(bX, "MobESPShowName", {
								Text = "Mob Name",
								Description = "Shows each mob's name",
								Default = _T,
								Callback = function(v)
									aW.MobESPShowName = v == _T
								end,
							})
							bN(bX, "MobESPShowHP", {
								Text = "Mob Health",
								Description = "Shows each mob's health",
								Default = _T,
								Callback = function(v)
									aW.MobESPShowHP = v == _T
								end,
							})
							bN(bX, "MobESPShowDist", {
								Text = "Mob Distance",
								Default = _T,
								Callback = function(v)
									aW.MobESPShowDist = v == _T
								end,
							})
							bN(bX, "LocalPlayerESP", {
								Text = "Local Player ESP",
								Description = "Includes local player in ESP overlays",
								Default = _F,
								Callback = function(v)
									aW.LocalPlayerESP = v == _T
								end,
							})
							bN(bX, "TargetESP", {
								Text = "Target ESP",
								Description = "Highlights your active combat target",
								Default = _F,
								Callback = function(v)
									aW.TargetESP = v == _T
								end,
							})
						end
						if bU and type(bU.AddGroupbox) == "function" then
							local bW = bU:AddGroupbox("Flight & Character Extras", "wind")
							bP(bW, "FlyMode", {
								Text = "Fly Mode",
								Description = "How flying is steered",
								Values = { "Camera LookVector", "MoveDirection", "CFrame" },
								Default = "Camera LookVector",
								Callback = function(v)
									aW.FlyMode = _ts(v or "Camera LookVector")
								end,
							})
							bN(bW, "FreezeChar", {
								Text = "Freeze Character",
								Default = _F,
								Callback = function(v)
									aW.FreezeChar = v == _T
								end,
							})
							bN(bW, "SitChar", {
								Text = "Force Sit",
								Default = _F,
								Callback = function(v)
									aW.SitChar = v == _T
								end,
							})
							bN(bW, "SpinChar", {
								Text = "Spin Character",
								Default = _F,
								Callback = function(v)
									aW.SpinChar = v == _T
								end,
							})
							bO(bW, "SpinSpeed", {
								Text = "Spin Speed",
								Default = 24,
								Min = 2,
								Max = 80,
								Decimals = 0,
								Callback = function(v)
									aW.SpinSpeed = _tn(v) or 24
								end,
							})
							local bX = bU:AddGroupbox("RakNet Network Controls", "wifi")
							bN(bX, "FakeLag", {
								Text = "Fake Lag",
								Description = "Delays outgoing packets via RakNet send hook",
								Default = _F,
								Callback = function(v)
									bD.setFakeLagEnabled(v, aW.FakeLagMs)
								end,
							})
							bO(bX, "FakeLagMs", {
								Text = "Lag (ms)",
								Default = 200,
								Min = 20,
								Max = 2000,
								Decimals = 0,
								Callback = function(v)
									aW.FakeLagMs = _tn(v) or 200
								end,
							})
							bN(bX, "RaknetDesync", {
								Text = "Raknet Desync",
								Description = "Freezes outgoing position packets while enabled",
								Default = _F,
								Callback = function(v)
									bD.setRaknetDesyncEnabled(v)
								end,
							})
						end
						if bV and type(bV.AddGroupbox) == "function" then
							local bW = bV:AddGroupbox("Watchdogs & Protection", "shield-alert")
							bN(bW, "StaffAlert", {
								Text = "Staff / Mod Watchdog",
								Description = "Alerts when a developer, moderator or group staff joins",
								Default = _T,
								Callback = function(v)
									bC.setStaffWatchdogEnabled(v)
								end,
							})
							bN(bW, "StaffAutoHop", {
								Text = "Auto-Hop on Staff",
								Default = _F,
								Callback = function(v)
									aW.StaffAutoHop = v == _T
								end,
							})
							bN(bW, "StaffAutoLeave", {
								Text = "Auto-Leave on Staff",
								Default = _F,
								Callback = function(v)
									aW.StaffAutoLeave = v == _T
								end,
							})
							bN(bW, "CombatProximityAlert", {
								Text = "Combat Proximity Alert",
								Description = "Notifies when nearby players equip or swing weapons",
								Default = _F,
								Callback = function(v)
									aW.CombatProximityAlert = v == _T
								end,
							})
							bO(bW, "ProximityDist", {
								Text = "Combat Alert Range",
								Default = 65,
								Min = 15,
								Max = 250,
								Decimals = 0,
								Callback = function(v)
									aW.ProximityDist = _tn(v) or 65
								end,
							})
							bN(bW, "IdleKeepAlive", {
								Text = "Idle Keep-Alive",
								Description = "Periodic anti-AFK input pulse",
								Default = _F,
								Callback = function(v)
									bC.setIdleKeepAliveEnabled(v)
								end,
							})
							bO(bW, "IdleInterval", {
								Text = "Keep-Alive Interval (s)",
								Default = 120,
								Min = 30,
								Max = 600,
								Decimals = 0,
								Callback = function(v)
									aW.IdleInterval = _tn(v) or 120
								end,
							})
							bN(bW, "AutoRejoinDisconnect", {
								Text = "Auto Rejoin on Disconnect",
								Default = _F,
								Callback = function(v)
									bC.setAutoRejoinDisconnect(v)
								end,
							})
							bW:AddButton({
								Text = "Rejoin Same Spot",
								Description = "Rejoins and puts you back here",
								Callback = function()
									bC.rejoinSameSpot()
								end,
							})
							bW:AddButton({
								Text = "Scan Staff Now",
								Callback = function()
									local bX = bC.scanStaffWatchdog(_T)
									if #bX == 0 then
										bu("Staff Watchdog", "No staff detected in this server", 2, "Success")
									end
								end,
							})
							bW:AddButton({
								Text = "Suppress Error Logs",
								Callback = function()
									local n = bC.disableErrorConnections()
									bu(
										"Protection",
										"Disabled " .. _ts(n) .. " ScriptContext.Error listeners",
										3,
										"Info"
									)
								end,
							})
							local bX = bV:AddGroupbox("Server Browser & Hop Timer", "list")
							M3.Labels.GameName = bX:AddLabel("Dokkodo")
							M3.Labels.ServerInfo = bX:AddLabel("Dokkodo | Players: -- | Ping: -- ms | Age: 0s")
							bP(bX, "HopTo", {
								Text = "Hop To",
								Description = "Which server a hop picks",
								Values = { "Smallest", "Fullest", "Lowest Ping", "Random" },
								Default = "Smallest",
								Callback = function(v)
									aW.HopTo = _ts(v or "Smallest")
								end,
							})
							bP(bX, "ServerBrowserOrder", {
								Text = "Browser Order",
								Values = { "Smallest", "Fullest", "Lowest Ping" },
								Default = "Smallest",
								Callback = function(v)
									aW.ServerBrowserOrder = _ts(v or "Smallest")
								end,
							})
							bO(bX, "ServerMinPlayers", {
								Text = "Min Players",
								Default = 0,
								Min = 0,
								Max = 50,
								Decimals = 0,
								Callback = function(v)
									aW.ServerMinPlayers = _tn(v) or 0
								end,
							})
							bO(bX, "ServerMaxPlayers", {
								Text = "Max Players",
								Default = 100,
								Min = 1,
								Max = 100,
								Decimals = 0,
								Callback = function(v)
									aW.ServerMaxPlayers = _tn(v) or 100
								end,
							})
							bP(bX, "ServerPick", {
								Text = "Servers",
								Description = "Other servers of this game",
								Values = { "Press Refresh" },
								Default = "Press Refresh",
								Callback = function(v)
									M3.ServerBrowser.SelectedServerLabel = v
								end,
							})
							bX:AddButton({
								Text = "Refresh Servers",
								Description = "Lists the servers with room",
								Callback = function()
									_tks(function()
										local bY = bC.getPublicServerDropdownValues(aW.ServerBrowserOrder)
										if
											aT
											and aT.Options
											and aT.Options.ServerPick
											and aT.Options.ServerPick.SetValues
										then
											aT.Options.ServerPick:SetValues(bY)
										end
										bu(
											"Server Browser",
											_sf("%d servers found", #M3.ServerBrowser.PublicServers),
											3,
											"Info"
										)
									end)
								end,
							})
							bX:AddButton({
								Text = "Join Selected Server",
								Description = "Joins the one you picked",
								Callback = function()
									local bY = M3.ServerBrowser.ServerLabelMap[M3.ServerBrowser.SelectedServerLabel]
									if not bY then
										bu("Server Browser", "Pick a server first", 2, "Warning")
										return
									end
									bC.joinServerById(game.PlaceId, bY)
								end,
							})
							bX:AddButton({
								Text = "Smart Server Hop",
								Description = "Moves you to another server using Hop To",
								Callback = function()
									_tks(bC.hopServer, aW.HopTo)
								end,
							})
							bP(bX, "RecentServersList", {
								Text = "Recent Servers",
								Description = "Servers of this game you were in",
								Values = bC.getRecentServerDropdownValues(),
								Default = "",
								Callback = function(v)
									M3.ServerBrowser.SelectedRecentLabel = v
								end,
							})
							bX:AddButton({
								Text = "Join Recent Server",
								Description = "Hops back to the one you picked",
								Callback = function()
									local bY = M3.ServerBrowser.RecentLabelMap[M3.ServerBrowser.SelectedRecentLabel]
									if not bY or not bY.id then
										bu("Recent Servers", "Pick a server first", 2, "Warning")
										return
									end
									bC.joinServerById(bY.placeId, bY.id)
								end,
							})
							bQ(bX, "ServerLink", {
								Text = "Server Link / ID",
								Default = "",
								Placeholder = "Paste a server link or ID",
								Callback = function(v)
									aW.ServerLink = _ts(v or "")
								end,
							})
							bX:AddButton({
								Text = "Join Server Link",
								Callback = function()
									bC.parseAndJoinServerLink(aW.ServerLink)
								end,
							})
							bX:AddButton({
								Text = "Copy Server Link",
								Description = "A link straight into this server",
								Callback = function()
									bC.copyServerLink()
								end,
							})
							bX:AddButton({
								Text = "Copy Job ID",
								Callback = function()
									bC.copyJobId()
								end,
							})
							bX:AddDivider()
							bN(bX, "HopTimer", {
								Text = "Server Hop Timer",
								Description = "Hops servers when the time's up",
								Default = _F,
								Callback = function(v)
									bC.setHopTimerEnabled(v, aW.HopTimerMinutes)
								end,
							})
							bO(bX, "HopTimerMinutes", {
								Text = "Hop Timer (min)",
								Description = "How long before it hops",
								Default = 30,
								Min = 1,
								Max = 180,
								Decimals = 0,
								Callback = function(v)
									aW.HopTimerMinutes = _tn(v) or 30
									if aW.HopTimer then
										bC.setHopTimerEnabled(_T, aW.HopTimerMinutes)
									end
								end,
							})
							M3.Labels.HopTimer = bX:AddLabel("Timer is off")
							local bY = bV:AddGroupbox("Discord Webhooks", "bell")
							bQ(bY, "WebhookURL", {
								Text = "Webhook URL",
								Default = "",
								Placeholder = "https://discord.com/api/webhooks/...",
								Callback = function(v)
									aW.WebhookURL = _ts(v or "")
								end,
							})
							bN(bY, "WebhookStaffAlert", {
								Text = "Webhook on Staff Join",
								Default = _F,
								Callback = function(v)
									aW.WebhookStaffAlert = v == _T
								end,
							})
							bN(bY, "WebhookProximity", {
								Text = "Webhook on Proximity Alert",
								Default = _F,
								Callback = function(v)
									aW.WebhookProximity = v == _T
								end,
							})
							bN(bY, "WebhookServerHop", {
								Text = "Webhook on Server Hop",
								Default = _F,
								Callback = function(v)
									aW.WebhookServerHop = v == _T
								end,
							})
							bN(bY, "WebhookDeath", {
								Text = "Webhook on Death",
								Default = _F,
								Callback = function(v)
									aW.WebhookDeath = v == _T
								end,
							})
							bY:AddButton({
								Text = "Test Webhook",
								Callback = function()
									if not bC.getValidWebhookURL() then
										bu("Webhook", "Set a valid Discord Webhook URL first", 3, "Warning")
										return
									end
									bC.sendEventWebhook(
										"Test",
										"Katalyst — Dokkodo",
										"Webhook test succeeded!",
										5763719
									)
									bu("Webhook", "Test payload queued", 3, "Success")
								end,
							})
							bY:AddLabel("Welcome to KatalystHub")
							bY:AddButton({
								Text = "Compatibility",
								Description = "Check executor API compatibility",
								Callback = function()
									local bZ = type(request) == "function" or type(http_request) == "function"
									bu(
										"Compatibility",
										bZ and "Executor APIs supported" or "Standard compatibility mode",
										3
									)
								end,
							})
						end
						local function bW(bX, fn)
							if
								aT
								and aT.Options
								and aT.Options[bX]
								and type(aT.Options[bX].OnChanged) == "function"
							then
								_pc(function()
									aT.Options[bX]:OnChanged(fn)
								end)
							elseif
								aT
								and aT.Toggles
								and aT.Toggles[bX]
								and type(aT.Toggles[bX].OnChanged) == "function"
							then
								_pc(function()
									aT.Toggles[bX]:OnChanged(fn)
								end)
							end
						end
						bW("PlayerESPColor", function(c)
							bC.setSlimetimePlayerColor(c)
						end)
						bW("FullBright", function(v)
							bC.applyFullBright(v, aW.BrightVal)
						end)
						bW("NoFog", function(v)
							bC.applyNoFog(v)
						end)
						bW("NoAtmosphere", function(v)
							bC.applyNoAtmosphere(v)
						end)
						bW("CustomAmbient", function(v)
							bC.applyCustomAmbient(v, aW.WorldAmbient)
						end)
						bW("WorldAmbient", function(c)
							bC.applyCustomAmbient(aW.CustomAmbient, c)
						end)
						bW("FOVChanger", function(v)
							bC.setFOVEnabled(v, aW.CameraFOV)
						end)
						bW("fovVal", function(v)
							bC.setFOVEnabled(aW.FOVChanger, v)
						end)
						bW("FreeCam", function(v)
							bC.setFreecamEnabled(v)
						end)
						bW("CustomCrosshair", function()
							bC.updateCrosshairAndCursor()
						end)
						bW("CustomCursor", function()
							bC.updateCrosshairAndCursor()
						end)
						bW("CursorSize", function()
							bC.updateCrosshairAndCursor()
						end)
						bW("CursorRingSize", function()
							bC.updateCrosshairAndCursor()
						end)
						bW("StreamerMode", function(v)
							bC.setStreamerModeEnabled(v)
						end)
						bW("DKDFly", function(v)
							bD.setFlyEnabled(v, aW.FlySpeed, aW.FlyMode)
						end)
						bW("DKDSpeed", function(v)
							bD.applySpeedhack(v, aW.SpeedhackSpeed)
						end)
						bW("Noclip", function(v)
							bD.setNoclipEnabled(v)
						end)
						bW("AntiLag", function(v)
							bC.applyGraphicsOptimizer(v)
						end)
						bW("AntiAFK", function(v)
							bC.setIdleKeepAliveEnabled(v)
						end)
						bC.setSlimetimeFont(aW.EspFont)
						bC.fetchPlaceName()
						bC.recordCurrentServer()
						bC.tryRestoreRejoinSpot()
						bC._bindDeathWebhookWatcher()
						if aW.StaffAlert then
							bC.setStaffWatchdogEnabled(_T)
						end
						by("Mod03_VisualsRender", function(dt)
							bC._renderSlimetimePlayerESP(dt)
							bC._renderWorldDrawingLabels()
							bC._stepCameraRender(dt)
							bC._stepCursorRender()
							bD._stepFly(dt)
						end)
						bx("Mod03_VisualsMoveServerStep", function(dt)
							local bX = _tn(dt) or 0.016
							bC._stepLightingGuards()
							bD._stepMovementPhysics(bX)
							M3.StepAcc.MobEsp = M3.StepAcc.MobEsp + bX
							if M3.StepAcc.MobEsp >= 0.25 then
								M3.StepAcc.MobEsp = 0
								bC._stepMobESPExtras(bX)
							end
							M3.StepAcc.WorldEsp = M3.StepAcc.WorldEsp + bX
							if M3.StepAcc.WorldEsp >= 0.45 then
								M3.StepAcc.WorldEsp = 0
								bC._stepWorldESP(bX)
								bC._stepHidePlayers()
							end
							M3.StepAcc.Staff = M3.StepAcc.Staff + bX
							if M3.StepAcc.Staff >= 5.0 then
								M3.StepAcc.Staff = 0
								if bs("StaffAlert", _F) then
									bC.scanStaffWatchdog(_F)
								end
							end
							M3.StepAcc.Proximity = M3.StepAcc.Proximity + bX
							if M3.StepAcc.Proximity >= 0.5 then
								M3.StepAcc.Proximity = 0
								bC._stepProximityWatchdog()
							end
							M3.StepAcc.Perf = M3.StepAcc.Perf + bX
							if M3.StepAcc.Perf >= 1.0 then
								M3.StepAcc.Perf = 0
								bC._stepPerfLabel(bX)
							end
							M3.StepAcc.Status = M3.StepAcc.Status + bX
							if M3.StepAcc.Status >= 2.0 then
								M3.StepAcc.Status = 0
								bC._stepServerStatusLabel()
							end
							M3.StepAcc.Idle = M3.StepAcc.Idle + bX
							if M3.StepAcc.Idle >= 5.0 then
								M3.StepAcc.Idle = 0
								bC._stepIdleKeepAlive()
							end
							M3.StepAcc.HopTimer = M3.StepAcc.HopTimer + bX
							if M3.StepAcc.HopTimer >= 1.0 then
								M3.StepAcc.HopTimer = 0
								bC._stepHopTimer()
							end
						end)
						bz(function()
							bD.setFakeLagEnabled(_F)
							bD.setRaknetDesyncEnabled(_F)
							bD.setFlyEnabled(_F)
							bD.applySpeedhack(_F)
							bD.setNoclipEnabled(_F)
							aW.FreezeChar = _F
							aW.SitChar = _F
							aW.SpinChar = _F
							local bX = bH(bm)
							if bX and bX.Anchored then
								bX.Anchored = _F
							end
							bC.setHopTimerEnabled(_F)
							bC.setFreecamEnabled(_F)
							bC.setFOVEnabled(_F)
							bC.setInfZoomEnabled(_F)
							bC.setHidePlayersEnabled(_F)
							bC.setDisable3DRendering(_F)
							bC.setHideScreenAFK(_F)
							bC.applyFPSCap(_F)
							bC.applyGraphicsOptimizer(_F)
							bC.applyNoAtmosphere(_F)
							bC.applyCustomAmbient(_F)
							bC.applyNoFog(_F)
							bC.applyFullBright(_F)
							bC.setForceTimeEnabled(_F)
							bC.setStreamerModeEnabled(_F)
							bC.setStaffWatchdogEnabled(_F)
							bC.setIdleKeepAliveEnabled(_F)
							bC.setAutoRejoinDisconnect(_F)
							bC.clearAllEspOverlays()
							if M3.Crosshair.Gui then
								_pc(function()
									M3.Crosshair.Gui:Destroy()
								end)
								M3.Crosshair.Gui = nil
							end
							if M3.Crosshair.HidMouseIcon and a9 then
								_pc(function()
									a9.MouseIconEnabled = M3.Crosshair.WasMouseIconEnabled
								end)
								M3.Crosshair.HidMouseIcon = _F
							end
							if M3.Webhook.DeathConn then
								_pc(function()
									M3.Webhook.DeathConn:Disconnect()
								end)
								M3.Webhook.DeathConn = nil
							end
							if M3.Webhook.CharConn then
								_pc(function()
									M3.Webhook.CharConn:Disconnect()
								end)
								M3.Webhook.CharConn = nil
							end
						end)
					end
					aS.VisualsExt = bC
					aS.MoveExt = bD
				end
			end)()
			if type(aR) == "function" then
				aR(aQ)
			end
		end
		do
			local aR = (function()
				return function(aS)
					local aT = aS.Library
					local aU = aS.Window
					local S = aS.S
					local aV = aS.safeCall
					local aW = aS.CLEAN_SLUG
					local aX = aS.RunService
						or (aS.Services and aS.Services.RunService)
						or _pc(function()
							return game:GetService("RunService")
						end) and game:GetService("RunService")
					local aY = {}
					if aX then
						_tin(
							aY,
							aX.Heartbeat:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, aZ in _ip(S.StepHooks or {}) do
									if type(aZ) == "function" then
										aV("StepHook_" .. _ts(i), aZ, dt)
									elseif type(aZ) == "table" and type(aZ.fn) == "function" then
										aV(aZ.name or ("StepHook_" .. _ts(i)), aZ.fn, dt)
									end
								end
							end)
						)
						_tin(
							aY,
							aX.RenderStepped:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, aZ in _ip(S.RenderHooks or {}) do
									if type(aZ) == "function" then
										aV("RenderHook_" .. _ts(i), aZ, dt)
									elseif type(aZ) == "table" and type(aZ.fn) == "function" then
										aV(aZ.name or ("RenderHook_" .. _ts(i)), aZ.fn, dt)
									end
								end
							end)
						)
					end
					aT:OnUnload(function()
						S.Unloaded = _T
						for _, c in _ip(aY) do
							if c and c.Disconnect then
								_pc(function()
									c:Disconnect()
								end)
							end
						end
						table.clear(aY)
						for _, fn in _ip(S.UnloadHooks or {}) do
							if type(fn) == "function" then
								_pc(fn)
							end
						end
					end)
					aT:CreateSettingsTab(aU)
					aT:TryAutoload("KatalystHub_" .. aW)
				end
			end)()
			if type(aR) == "function" then
				aR(aQ)
			end
		end
	end
end
