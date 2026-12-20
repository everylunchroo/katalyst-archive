return function()
	return function(CTX)
		local j = game:GetService("Players")
		local o = game:GetService("ReplicatedStorage")
		local u = game:GetService("RunService")
		local A = game:GetService("Lighting")
		local B = game:GetService("UserInputService")
		local C = game:GetService("TeleportService")
		local D = game:GetService("HttpService")
		local E = game:GetService("TweenService")
		local F = game:GetService("VirtualUser")
		local G = j.LocalPlayer
		local I = CTX.ZeroUI()
		local J = "Devil_Hunter"
		local K = {
			["Yakuza HQ"] = _cf(-1134, 6, -995),
			["Commercial District"] = _cf(-420, 18, -310),
			["Residential Area"] = _cf(280, 18, -220),
			["Outskirts"] = _cf(820, 24, 410),
			["Outskirts (Far)"] = _cf(1320, 28, 860),
		}
		local L =
			{ "Contract NPC", "Vault Door 1", "Vault Door 2", "Vault Door 3", "Yakuza Leader", "Yakuza Assistant" }
		local M = {
			AutoM1 = _F,
			AutoCrit = _F,
			KillAura = _F,
			AutoEquip = _F,
			NoSlow = _F,
			NoAnims = _F,
			AnimSpeed = 1.0,
			AimbotEnabled = _F,
			AimbotMethod = "Camera",
			AimbotMode = "Hold",
			AimPart = "Head",
			AimbotPlayers = _T,
			AimbotFOV = 140,
			ShowFOV = _F,
			AimbotSens = 0.45,
			AimbotXOffset = 0,
			AimbotYOffset = 0,
			TeamCheck = _F,
			VisibleOnly = _F,
			FaceLockEnabled = _F,
			FaceLockSticky = _T,
			FaceLockVert = _F,
			FaceLockSmooth = 0.35,
			AutoFarmMobs = _F,
			AutoFarmPlrs = _F,
			FarmMode = "Behind",
			TargetMob = "Any (Closest)",
			MobsRange = 300,
			MobsDistance = 4,
			MobsHeight = 0,
			FarmOffsetX = 0,
			FarmOffsetY = 0,
			FarmOffsetZ = 4,
			TweenMode = "Instant",
			TweenSpeed = 120,
			FreezeMobs = _F,
			FreezeRange = 60,
			BringMobs = _F,
			BringRange = 80,
			MobBreaker = _F,
			InstaKill = _F,
			IKRange = 60,
			IKHealthThreshold = 0,
			MissionFarmEnabled = _F,
			CleanupDuty = _F,
			Speedhack = _F,
			SpeedhackSpeed = 36,
			Fly = _F,
			FlyMode = "BodyVelocity",
			FlySpeed = 75,
			InfiniteJump = _F,
			InfiniteJumpHeight = 55,
			InfClimb = _F,
			Noclip = _F,
			NoDrown = _F,
			TPOnDeath = _F,
			AutoTPSafe = _F,
			SafeModeHeight = 60,
			RetreatHP = 25,
			SavedSpot = nil,
			DeathSpot = nil,
			SelectedArea = "Yakuza HQ",
			SelectedNPC = "Contract NPC",
			SelectedPlayer = "",
			AttachSelected = _F,
			AttachNearby = _F,
			NavAttachR = 4,
			NavAttachY = 0,
			NavAttachZ = 4,
			Spectating = _F,
			PlayerESP = _F,
			PlayerESPColor = _cr(0, 210, 255),
			ESPShowName = _T,
			ESPShowDist = _T,
			ESPShowHP = _T,
			ESPShowFaction = _F,
			ESPShowRank = _F,
			ESPNearestOnly = _F,
			ESPDist = 1500,
			ESPFontSize = 13,
			ESPWhitelist = "",
			MobESPEnabled = _F,
			MobESPColor = _cr(255, 95, 85),
			MobESPShowName = _T,
			MobESPShowDist = _T,
			MobESPShowHP = _T,
			NPCESPEnabled = _F,
			NPCESPColor = _cr(115, 240, 145),
			NpcESPShowName = _T,
			NpcESPShowDist = _T,
			HLFillTrans = 0.65,
			HLOutlineTrans = 0.15,
			FOVChanger = _F,
			CameraFOV = 80,
			FreeCam = _F,
			FreeCamSpeed = 60,
			FreeCamSens = 0.35,
			FullBright = _F,
			NoAtmosphere = _F,
			BoostFPS = _F,
			StatsTarget = "",
			AntiAFK = _F,
			AutoRejoin = _F,
			MinPlayers = 1,
			HopTo = "Random",
			OrigLighting = nil,
			OrigFOV = nil,
			OrigAtmosphere = {},
		}
		local N = {}
		local O = {}
		local P = {}
		local Q = {}
		local R = {}
		local T = nil
		local U = nil
		local function V(W, fn, ...)
			local ok, X = _pc(fn, ...)
			if not ok and not O[W] then
				O[W] = _T
				warn("[KatalystHub:" .. J .. "] " .. _ts(W) .. ": " .. _ts(X))
			end
			return ok, X
		end
		local function W(X)
			local Y = N[X]
			if Y then
				if _tf(Y) == "RBXScriptConnection" or (type(Y) == "table" and type(Y.Disconnect) == "function") then
					_pc(function()
						Y:Disconnect()
					end)
				end
				N[X] = nil
			end
		end
		local function X(Y)
			local p = Y or G
			return p and p.Character
		end
		local function Y(Z)
			local c = Z or X()
			return c and (c:FindFirstChild("HumanoidRootPart") or c:FindFirstChildWhichIsA("BasePart"))
		end
		local function Z(aa)
			local c = aa or X()
			return c and c:FindFirstChildOfClass("Humanoid")
		end
		local function aa()
			local ab = o:FindFirstChild("Files")
			local ac = ab and ab:FindFirstChild("Modules")
			local ad = ac and ac:FindFirstChild("Shared")
			local ae = ad and ad:FindFirstChild("Packet")
			if ae then
				local af = ae:FindFirstChild("RemoteEvent")
				if af and af:IsA("RemoteEvent") then
					return af
				end
			end
			return o:FindFirstChild("RemoteEvent", _T)
		end
		local function ab()
			local ac = aa()
			if ac and ac:IsA("RemoteEvent") then
				V("ToolMouse", ac.FireServer, ac, "Tool_Mouse", "Down", _V3.zero)
				task.defer(function()
					_pc(ac.FireServer, ac, "Tool_Mouse", "Up", _V3.zero)
				end)
				return _T
			end
			V("VirtualM1", function()
				F:CaptureController()
				F:Button1Down(_v2(0, 0))
				_tkw(0.02)
				F:Button1Up(_v2(0, 0))
			end)
			return _T
		end
		local function ac()
			local ad = aa()
			if ad and ad:IsA("RemoteEvent") and buffer and type(buffer.fromstring) == "function" then
				V("Critical", ad.FireServer, ad, buffer.fromstring("'!aRAJP8/ jEIA/*sAETKJmJPAVEGP$"))
				return _T
			end
			return _F
		end
		local function ad(ae, af, fn)
			W(ae)
			M[ae] = _T
			_tks(function()
				while M[ae] and not I.Unloaded do
					V("Loop:" .. ae, fn)
					_tkw(af)
				end
			end)
		end
		local function ae()
			local af = {}
			for _, ag in _ip(j:GetPlayers()) do
				if ag ~= G then
					_tin(af, ag.Name)
				end
			end
			table.sort(af)
			return af
		end
		local function af(ag)
			if type(ag) ~= "string" or #ag == 0 then
				return nil
			end
			local ah = _slw(ag)
			for _, ai in _ip(j:GetPlayers()) do
				if _slw(ai.Name) == ah or _slw(ai.DisplayName) == ah then
					return ai
				end
			end
			return nil
		end
		local function ag(ah)
			if not ah then
				return ""
			end
			local ai = ah:GetAttribute("HollowType")
			if ai and ai ~= "" then
				return _ts(ai)
			end
			local aj = ah:GetAttribute("HollowSpawnPreset")
			if aj and aj ~= "" then
				return _ts(aj)
			end
			local ak = ah:GetAttribute("NpcName")
			if ak and ak ~= "" then
				return _ts(ak)
			end
			return ah.Name
		end
		local function ah()
			local ai = {}
			local aj = X()
			for _, ak in _ip({ "Entities", "Mobs", "Enemies", "Living", "Live" }) do
				local al = workspace:FindFirstChild(ak)
				if al then
					for _, m in _ip(al:GetChildren()) do
						if m:IsA("Model") and m ~= aj and not j:GetPlayerFromCharacter(m) then
							local am = Z(m)
							local an = Y(m)
							if am and am.Health > 0 and an then
								_tin(ai, m)
							end
						end
					end
				end
			end
			if #ai == 0 then
				for _, m in _ip(workspace:GetChildren()) do
					if m:IsA("Model") and m ~= aj and not j:GetPlayerFromCharacter(m) then
						local ak = Z(m)
						local al = Y(m)
						if ak and ak.Health > 0 and al then
							_tin(ai, m)
						end
					end
				end
			end
			return ai
		end
		local function ai()
			local aj = {}
			local ak = workspace:FindFirstChild("World")
			local al = ak and ak:FindFirstChild("Dialog")
			local am = workspace:FindFirstChild("NPCs") or (ak and ak:FindFirstChild("NPCs")) or al
			if am then
				for _, an in _ip(am:GetChildren()) do
					if an:IsA("Model") or an:IsA("BasePart") then
						_tin(aj, an)
					end
				end
			end
			return aj
		end
		local function aj(ak)
			local al = Y()
			if not al or not ak then
				return
			end
			if M.TweenMode == "Tween" then
				local am = (al.Position - ak.Position).Magnitude
				local an = _mx(0.05, am / _mx(M.TweenSpeed, 15))
				local tw = E:Create(al, _tw(an, Enum.EasingStyle.Linear), { CFrame = ak })
				tw:Play()
			else
				al.CFrame = ak
			end
			al.AssemblyLinearVelocity = _V3.zero
		end
		local function ak(al)
			local am = al.CFrame
			if M.FarmMode == "Above" then
				return _cf(al.Position + _vn(M.FarmOffsetX, _ma(M.MobsDistance) + 4 + M.FarmOffsetY, M.FarmOffsetZ))
					* _ca(-math.pi / 2, 0, 0)
			elseif M.FarmMode == "Below" then
				return _cf(al.Position + _vn(M.FarmOffsetX, -(_ma(M.MobsDistance) + 4) + M.FarmOffsetY, M.FarmOffsetZ))
					* _ca(math.pi / 2, 0, 0)
			elseif M.FarmMode == "In Front" then
				return am * _cf(M.FarmOffsetX, M.MobsHeight + M.FarmOffsetY, -M.MobsDistance) * _ca(0, math.pi, 0)
			end
			return am * _cf(M.FarmOffsetX, M.MobsHeight + M.FarmOffsetY, M.MobsDistance)
		end
		local function al(am)
			if not am or #M.ESPWhitelist == 0 then
				return _F
			end
			local an = _slw(am.Name)
			for ao in string.gmatch(M.ESPWhitelist, "[^,]+") do
				local ap = _slw((_sgs(ao, "^%s*(.-)%s*$", "%1")))
				if ap ~= "" and ap == an then
					return _T
				end
			end
			return _F
		end
		local function am(an)
			for id, ao in _pr(P) do
				if _ssb(id, 1, #an) == an then
					_pc(function()
						if ao and ao.Destroy then
							ao:Destroy()
						end
					end)
					P[id] = nil
				end
			end
		end
		local function an(id, ao, ap, aq)
			if not ao or not ao.Parent then
				return
			end
			local hl = P[id]
			if not hl or not hl.Parent then
				hl = _iw("Highlight")
				hl.Name = "_KH_HL_" .. id
				hl.Adornee = ao
				hl.Parent = ao
				P[id] = hl
			end
			hl.FillColor = ap
			hl.OutlineColor = _cn(1, 1, 1)
			hl.FillTransparency = M.HLFillTrans
			hl.OutlineTransparency = M.HLOutlineTrans
			local ar = ao:IsA("BasePart") and ao or ao:FindFirstChildWhichIsA("BasePart", _T)
			if ar and aq then
				local as = id .. "_BB"
				local bb = P[as]
				if not bb or not bb.Parent then
					bb = _iw("BillboardGui")
					bb.Name = "_KH_BB_" .. id
					bb.AlwaysOnTop = _T
					bb.Size = _uo(220, 40)
					bb.StudsOffset = _vn(0, 3.2, 0)
					bb.Adornee = ar
					local at = _iw("TextLabel")
					at.Name = "Info"
					at.Size = _us(1, 1)
					at.BackgroundTransparency = 1
					at.Font = Enum.Font.GothamBold
					at.TextStrokeTransparency = 0.35
					at.Parent = bb
					bb.Parent = ar
					P[as] = bb
				end
				local at = bb:FindFirstChild("Info")
				if at and at:IsA("TextLabel") then
					at.TextSize = M.ESPFontSize
					at.TextColor3 = ap
					at.Text = aq
				end
			end
		end
		local function ao()
			local ap = Y()
			if not M.PlayerESP then
				am("P_")
			else
				am("P_")
				local aq, ar = nil, math.huge
				local as = {}
				for _, at in _ip(j:GetPlayers()) do
					if at ~= G and at.Character and not al(at) then
						local r = Y(at.Character)
						local h = Z(at.Character)
						if r and h and h.Health > 0 then
							local d = ap and (ap.Position - r.Position).Magnitude or 0
							if d <= M.ESPDist then
								if M.ESPNearestOnly then
									if d < ar then
										ar = d
										aq = at
									end
								else
									_tin(as, { plr = at, dist = d, hum = h })
								end
							end
						end
					end
				end
				if M.ESPNearestOnly and aq then
					local h = Z(aq.Character)
					_tin(as, { plr = aq, dist = ar, hum = h })
				end
				for _, at in _ip(as) do
					local au = at.plr
					local av = {}
					if M.ESPShowName then
						_tin(av, au:GetAttribute("CharacterName") or au.Name)
					end
					if M.ESPShowHP and at.hum then
						_tin(av, _sf("%.0f/%.0f HP", at.hum.Health, at.hum.MaxHealth))
					end
					if M.ESPShowDist then
						_tin(av, _sf("[%.0fm]", at.dist))
					end
					if M.ESPShowFaction then
						local aw = au:GetAttribute("Team") or au:GetAttribute("Division")
						if aw then
							_tin(av, _ts(aw))
						end
					end
					if M.ESPShowRank then
						local rk = au:GetAttribute("Rank")
						if rk then
							_tin(av, _ts(rk))
						end
					end
					an("P_" .. _ts(au.UserId), au.Character, M.PlayerESPColor, _tcc(av, " | "))
				end
			end
			if not M.MobESPEnabled then
				am("M_")
			else
				am("M_")
				for aq, m in _ip(ah()) do
					local r = Y(m)
					local h = Z(m)
					if r and h then
						local d = ap and (ap.Position - r.Position).Magnitude or 0
						if d <= M.ESPDist then
							local ar = {}
							if M.MobESPShowName then
								_tin(ar, ag(m))
							end
							if M.MobESPShowHP then
								_tin(ar, _sf("%.0f HP", h.Health))
							end
							if M.MobESPShowDist then
								_tin(ar, _sf("[%.0fm]", d))
							end
							an("M_" .. _ts(aq), m, M.MobESPColor, _tcc(ar, " | "))
						end
					end
				end
			end
			if not M.NPCESPEnabled then
				am("N_")
			else
				am("N_")
				for aq, n in _ip(ai()) do
					local r = n:IsA("BasePart") and n or Y(n)
					if r then
						local d = ap and (ap.Position - r.Position).Magnitude or 0
						if d <= M.ESPDist then
							local ar = {}
							if M.NpcESPShowName then
								_tin(ar, ag(n))
							end
							if M.NpcESPShowDist then
								_tin(ar, _sf("[%.0fm]", d))
							end
							an("N_" .. _ts(aq), n, M.NPCESPColor, _tcc(ar, " | "))
						end
					end
				end
			end
		end
		local function ap()
			local aq = workspace.CurrentCamera
			if not aq then
				return nil
			end
			local ar = B:GetMouseLocation()
			local as, at = nil, M.AimbotFOV
			local function au(av)
				local aw = av:FindFirstChild(M.AimPart) or Y(av)
				local ax = Z(av)
				if aw and aw:IsA("BasePart") and ax and ax.Health > 0 then
					local vp, ay = aq:WorldToViewportPoint(aw.Position)
					if ay then
						local az = (_v2(vp.X, vp.Y) - ar).Magnitude
						if az <= at then
							at = az
							as = aw
						end
					end
				end
			end
			if M.AimbotPlayers then
				for _, av in _ip(j:GetPlayers()) do
					if av ~= G and av.Character then
						if not (M.TeamCheck and av.Team == G.Team) then
							au(av.Character)
						end
					end
				end
			else
				for _, m in _ip(ah()) do
					au(m)
				end
			end
			return as
		end
		local function aq()
			local ar = Z()
			if ar then
				ar.WalkSpeed = 16
				ar.JumpPower = 50
				ar.AutoRotate = _T
			end
			local as = Y()
			if as then
				local bv = as:FindFirstChild("_KH_FlyBV")
				if bv then
					bv:Destroy()
				end
				local bg = as:FindFirstChild("_KH_FlyBG")
				if bg then
					bg:Destroy()
				end
			end
			local at = workspace.CurrentCamera
			if at then
				if M.OrigFOV then
					at.FieldOfView = M.OrigFOV
				end
				at.CameraType = Enum.CameraType.Custom
				if ar then
					at.CameraSubject = ar
				end
			end
			if M.OrigLighting then
				A.Brightness = M.OrigLighting.Brightness
				A.Ambient = M.OrigLighting.Ambient
				A.OutdoorAmbient = M.OrigLighting.OutdoorAmbient
				A.FogEnd = M.OrigLighting.FogEnd
			end
			for au, av in _pr(M.OrigAtmosphere) do
				if au and au.Parent then
					au.Density = av
				end
			end
			table.clear(M.OrigAtmosphere)
			for au, av in _pr(Q) do
				if au and au.Parent then
					au.WalkSpeed = av
				end
			end
			table.clear(Q)
			for pe, au in _pr(R) do
				if pe and pe.Parent then
					pe.Enabled = au
				end
			end
			table.clear(R)
			if T then
				_pc(function()
					T:Remove()
				end)
				T = nil
			end
		end
		local ar = {}
		local as = I:CreateWindow({
			Title = "KATALYST",
			SubTitle = "DEVIL HUNTER",
			ConfigFolder = "KatalystHub_" .. J,
			Width = 720,
			Height = 480,
			Keybind = Enum.KeyCode.RightControl,
		})
		as:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"Clean Luau rewrite over shared KatalystUI module",
				"Auto M1, Critical Aura, Aimbot & Face Lock",
				"Mob/Player Farm, Freeze/Bring Mobs, Insta Kill & Cleanup Duty",
				"Yakuza HQ, Temptation Door, Contracts, ESP & Server Browser",
			},
		})
		local at = as:AddCategory("Combat")
		local au = at:AddTab("Combat", "swords")
		ar.CombatTab = au
		local av = at:AddTab("Aimbot & Lock", "crosshair")
		ar.AimbotTab = av
		local aw = as:AddCategory("Farming")
		local ax = aw:AddTab("Auto Farm", "target")
		ar.FarmTab = ax
		local ay = aw:AddTab("Contracts", "file-badge")
		ar.ContractTab = ay
		local az = as:AddCategory("World")
		local aA = az:AddTab("Movement", "wind")
		ar.MoveTab = aA
		local aB = az:AddTab("Teleports", "map-pin")
		ar.TeleportTab = aB
		local aC = az:AddTab("Visuals", "eye")
		ar.VisualsTab = aC
		local aD = as:AddCategory("Misc")
		local aE = aD:AddTab("Utility & Server", "server")
		ar.UtilityTab = aE
		do
			local aF = au:AddGroupbox("Melee & Aura", "swords")
			local aG = aF:AddToggle("AutoM1", {
				Text = "Auto M1",
				Description = "Keeps swinging your weapon",
				Default = _F,
				Callback = function(aH)
					if aH then
						ad("AutoM1", 0.14, ab)
					else
						M.AutoM1 = _F
						W("AutoM1")
					end
				end,
			})
			I:BindKeybind(aG, { Default = Enum.KeyCode.J, Mode = "Toggle" })
			aF:AddToggle("AutoCrit", {
				Text = "Auto Critical Aura",
				Description = "Keeps using your critical",
				Default = _F,
				Callback = function(aH)
					if aH then
						ad("AutoCrit", 0.35, ac)
					else
						M.AutoCrit = _F
						W("AutoCrit")
					end
				end,
			})
			aF:AddToggle("KillAura", {
				Text = "Kill Aura",
				Description = "Swings automatically when a mob is within range",
				Default = _F,
				Callback = function(aH)
					if aH then
						ad("KillAura", 0.16, function()
							local aI = Y()
							if not aI then
								return
							end
							for _, m in _ip(ah()) do
								local r = Y(m)
								if r and (aI.Position - r.Position).Magnitude <= 22 then
									ab()
									break
								end
							end
						end)
					else
						M.KillAura = _F
						W("KillAura")
					end
				end,
			})
			aF:AddToggle("AutoEquip", {
				Text = "Auto Equip",
				Description = "Draws your weapon when it's sheathed",
				Default = _F,
				Callback = function(aH)
					if aH then
						ad("AutoEquip", 0.6, function()
							local aI = X()
							local aJ = Z(aI)
							if aI and aJ and not aI:FindFirstChildOfClass("Tool") and G and G.Backpack then
								local aK = G.Backpack:FindFirstChildOfClass("Tool")
								if aK then
									aJ:EquipTool(aK)
								end
							end
						end)
					else
						M.AutoEquip = _F
						W("AutoEquip")
					end
				end,
			})
			aF:AddToggle("NoSlow", {
				Text = "No Slow",
				Description = "Keeps you moving through stuns and ragdolls",
				Default = _F,
				Callback = function(aH)
					M.NoSlow = aH
					W("NoSlow")
					if aH then
						N.NoSlow = u.Heartbeat:Connect(function()
							local aI = Z()
							if aI and aI.WalkSpeed < 16 then
								aI.WalkSpeed = M.Speedhack and M.SpeedhackSpeed or 16
							end
						end)
					end
				end,
			})
			aF:AddToggle("NoAnims", {
				Text = "No Animations",
				Description = "Stops your animations",
				Default = _F,
				Callback = function(aH)
					M.NoAnims = aH
					W("NoAnims")
					if aH then
						N.NoAnims = u.Heartbeat:Connect(function()
							local aI = Z()
							local aJ = aI and aI:FindFirstChildOfClass("Animator")
							if aJ then
								for _, aK in _ip(aJ:GetPlayingAnimationTracks()) do
									aK:Stop(0)
								end
							end
						end)
					end
				end,
			})
			aF:AddSlider("AnimSpeed", {
				Text = "Animation Speed",
				Default = 1.0,
				Min = 0.2,
				Max = 5.0,
				Decimals = 1,
				Suffix = "x",
				Callback = function(v)
					M.AnimSpeed = _tn(v) or 1.0
					local aH = Z()
					local aI = aH and aH:FindFirstChildOfClass("Animator")
					if aI then
						for _, aJ in _ip(aI:GetPlayingAnimationTracks()) do
							aJ:AdjustSpeed(M.AnimSpeed)
						end
					end
				end,
			})
		end
		do
			local aF = av:AddGroupbox("Aimbot & Face Lock", "crosshair")
			local aG = aF:AddToggle("AimbotEnabled", {
				Text = "Aimbot",
				Description = "Locks your aim onto players or mobs",
				Default = _F,
				Callback = function(aH)
					M.AimbotEnabled = aH
					W("Aimbot")
					if not aH then
						if T then
							T.Visible = _F
						end
						return
					end
					N.Aimbot = u.RenderStepped:Connect(function()
						local aI = workspace.CurrentCamera
						if T then
							T.Visible = M.ShowFOV
							T.Radius = M.AimbotFOV
							T.Position = B:GetMouseLocation()
						end
						local aJ = (M.AimbotMode == "Toggle") or B:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
						if not aJ or not aI then
							return
						end
						local aK = ap()
						if aK then
							local aL = aK.Position + _vn(M.AimbotXOffset, M.AimbotYOffset, 0)
							if M.AimbotMethod == "Mouse" and type(mousemoverel) == "function" then
								local vp = aI:WorldToViewportPoint(aL)
								local m = B:GetMouseLocation()
								mousemoverel((vp.X - m.X) * M.AimbotSens, (vp.Y - m.Y) * M.AimbotSens)
							else
								aI.CFrame =
									aI.CFrame:Lerp(_CF.lookAt(aI.CFrame.Position, aL), _mc(M.AimbotSens, 0.05, 1))
							end
						end
					end)
				end,
			})
			I:BindKeybind(aG, { Default = Enum.KeyCode.Q, Mode = "Toggle" })
			aF:AddDropdown("AimbotMethod", {
				Text = "Aimbot Method",
				Values = { "Camera", "Mouse" },
				Default = "Camera",
				Callback = function(v)
					M.AimbotMethod = v
				end,
			})
			aF:AddDropdown("AimbotMode", {
				Text = "Aimbot Mode",
				Values = { "Hold", "Toggle" },
				Default = "Hold",
				Callback = function(v)
					M.AimbotMode = v
				end,
			})
			aF:AddDropdown("AimPart", {
				Text = "Aim Part",
				Values = { "Head", "HumanoidRootPart", "Torso" },
				Default = "Head",
				Callback = function(v)
					M.AimPart = v
				end,
			})
			aF:AddToggle("AimbotPlayers", {
				Text = "Target Players",
				Default = _T,
				Callback = function(v)
					M.AimbotPlayers = v
				end,
			})
			aF:AddToggle("TeamCheck", {
				Text = "Team Check",
				Default = _F,
				Callback = function(v)
					M.TeamCheck = v
				end,
			})
			aF:AddToggle("ShowFOV", {
				Text = "Show FOV",
				Default = _F,
				Callback = function(aH)
					M.ShowFOV = aH
					if aH and not T and type(Drawing) == "table" and type(Drawing.new) == "function" then
						V("FovDrawing", function()
							T = Drawing.new("Circle")
							T.Thickness = 1.5
							T.Color = _cr(0, 210, 255)
							T.Filled = _F
							T.NumSides = 64
						end)
					elseif T then
						T.Visible = aH
					end
				end,
			})
			aF:AddSlider("AimbotFOV", {
				Text = "Aimbot FOV",
				Default = 140,
				Min = 30,
				Max = 500,
				Decimals = 0,
				Callback = function(v)
					M.AimbotFOV = _tn(v) or 140
				end,
			})
			aF:AddSlider("AimbotSens", {
				Text = "Sensitivity",
				Default = 0.45,
				Min = 0.05,
				Max = 1.0,
				Decimals = 2,
				Callback = function(v)
					M.AimbotSens = _tn(v) or 0.45
				end,
			})
			aF:AddToggle("FaceLockEnabled", {
				Text = "Face Lock",
				Description = "Keeps you facing the nearest enemy",
				Default = _F,
				Callback = function(aH)
					M.FaceLockEnabled = aH
					W("FaceLock")
					if aH then
						N.FaceLock = u.RenderStepped:Connect(function()
							local aI = Y()
							if not aI then
								return
							end
							local aJ, aK = nil, 120
							for _, aL in _ip(j:GetPlayers()) do
								if aL ~= G and aL.Character then
									local r = Y(aL.Character)
									local h = Z(aL.Character)
									if r and h and h.Health > 0 then
										local d = (aI.Position - r.Position).Magnitude
										if d < aK then
											aK = d
											aJ = r
										end
									end
								end
							end
							if aJ then
								local aL = M.FaceLockVert and aJ.Position
									or _vn(aJ.Position.X, aI.Position.Y, aJ.Position.Z)
								aI.CFrame = aI.CFrame:Lerp(_CF.lookAt(aI.Position, aL), M.FaceLockSmooth)
							end
						end)
					end
				end,
			})
			aF:AddSlider("FaceLockSmooth", {
				Text = "Smooth Factor",
				Default = 0.35,
				Min = 0.05,
				Max = 1.0,
				Decimals = 2,
				Callback = function(v)
					M.FaceLockSmooth = _tn(v) or 0.35
				end,
			})
		end
		do
			local aF = ax:AddGroupbox("Auto Farm & Mob Control", "target")
			aF:AddToggle("AutoFarmMobs", {
				Text = "Autofarm Mobs",
				Default = _F,
				Callback = function(aG)
					if aG then
						ad("AutoFarmMobs", 0.08, function()
							local aH = Y()
							if not aH then
								return
							end
							local aI, aJ = nil, M.MobsRange
							for _, m in _ip(ah()) do
								local r = Y(m)
								local aK = ag(m)
								if
									r and (M.TargetMob == "Any (Closest)" or _sfi(_slw(aK), _slw(M.TargetMob), 1, _T))
								then
									local d = (aH.Position - r.Position).Magnitude
									if d < aJ then
										aJ = d
										aI = m
									end
								end
							end
							if aI then
								local aK = Y(aI)
								if aK then
									aj(ak(aK))
									ab()
								end
							end
						end)
					else
						M.AutoFarmMobs = _F
						W("AutoFarmMobs")
					end
				end,
			})
			aF:AddDropdown("FarmMode", {
				Text = "Position Mode",
				Values = { "Behind", "Above", "Below", "In Front" },
				Default = "Behind",
				Callback = function(v)
					M.FarmMode = v
				end,
			})
			aF:AddDropdown("TweenMode", {
				Text = "Tween Mode",
				Values = { "Instant", "Tween" },
				Default = "Instant",
				Callback = function(v)
					M.TweenMode = v
				end,
			})
			aF:AddSlider("MobsDistance", {
				Text = "Distance",
				Default = 4,
				Min = 1,
				Max = 25,
				Decimals = 0,
				Callback = function(v)
					M.MobsDistance = _tn(v) or 4
				end,
			})
			aF:AddSlider("MobsRange", {
				Text = "Max Range",
				Default = 300,
				Min = 30,
				Max = 1500,
				Decimals = 0,
				Callback = function(v)
					M.MobsRange = _tn(v) or 300
				end,
			})
			aF:AddToggle("FreezeMobs", {
				Text = "Freeze Mob",
				Default = _F,
				Callback = function(aG)
					if aG then
						ad("FreezeMobs", 0.25, function()
							local aH = Y()
							if not aH then
								return
							end
							for _, m in _ip(ah()) do
								local r = Y(m)
								local h = Z(m)
								if r and h and (aH.Position - r.Position).Magnitude <= M.FreezeRange then
									if not Q[h] then
										Q[h] = h.WalkSpeed
									end
									h.WalkSpeed = 0
									r.AssemblyLinearVelocity = _V3.zero
								end
							end
						end)
					else
						M.FreezeMobs = _F
						W("FreezeMobs")
						for h, aH in _pr(Q) do
							if h and h.Parent then
								h.WalkSpeed = aH
							end
						end
						table.clear(Q)
					end
				end,
			})
			aF:AddToggle("BringMobs", {
				Text = "Bring Mobs",
				Description = "Pulls nearby mobs to you",
				Default = _F,
				Callback = function(aG)
					if aG then
						ad("BringMobs", 0.15, function()
							local aH = Y()
							if not aH then
								return
							end
							for _, m in _ip(ah()) do
								local r = Y(m)
								if r and (aH.Position - r.Position).Magnitude <= M.BringRange then
									r.CFrame = aH.CFrame * _cf(0, 0, -5)
									r.AssemblyLinearVelocity = _V3.zero
								end
							end
						end)
					else
						M.BringMobs = _F
						W("BringMobs")
					end
				end,
			})
			aF:AddToggle("InstaKill", {
				Text = "Insta Kill",
				Description = "Kills mobs near you below the HP threshold",
				Default = _F,
				Callback = function(aG)
					if aG then
						ad("InstaKill", 0.2, function()
							local aH = Y()
							if not aH then
								return
							end
							for _, m in _ip(ah()) do
								local r = Y(m)
								local h = Z(m)
								if r and h and (aH.Position - r.Position).Magnitude <= M.IKRange then
									if M.IKHealthThreshold == 0 or h.Health <= M.IKHealthThreshold then
										h.Health = 0
									end
								end
							end
						end)
					else
						M.InstaKill = _F
						W("InstaKill")
					end
				end,
			})
			aF:AddSlider("IKHealthThreshold", {
				Text = "HP Threshold",
				Description = "Only kills mobs at or under this HP, 0 for any",
				Default = 0,
				Min = 0,
				Max = 5000,
				Decimals = 0,
				Callback = function(v)
					M.IKHealthThreshold = _tn(v) or 0
				end,
			})
		end
		do
			local aF = ay:AddGroupbox("Contracts & Doors", "file-badge")
			aF:AddToggle("CleanupDuty", {
				Text = "Cleanup Duty",
				Description = "Takes Cleanup Duty missions and completes prompts",
				Default = _F,
				Callback = function(aG)
					if aG then
						ad("CleanupDuty", 0.6, function()
							local aH = Y()
							if not aH then
								return
							end
							for _, aI in _ip(workspace:GetDescendants()) do
								if aI:IsA("ProximityPrompt") and aI.Enabled then
									local p = aI.Parent
									local aJ = p
										and (p:IsA("BasePart") and p or p:FindFirstChildWhichIsA("BasePart", _T))
									if
										aJ
										and (
											_sfi(_slw(p.Name), "clean", 1, _T)
											or _sfi(_slw(aI.ObjectText or ""), "clean", 1, _T)
										)
									then
										aH.CFrame = aJ.CFrame * _cf(0, 0, 3)
										if type(fireproximityprompt) == "function" then
											_pc(fireproximityprompt, aI)
										end
									end
								end
							end
						end)
					else
						M.CleanupDuty = _F
						W("CleanupDuty")
					end
				end,
			})
			aF:AddButton({
				Text = "TP to Yakuza HQ",
				Description = "Teleports you to the Yakuza HQ",
				Func = function()
					aj(K["Yakuza HQ"] * _cf(0, 0, 4))
				end,
			})
			aF:AddButton({
				Text = "TP to Temptation Door",
				Description = "Teleports you to the Temptation Door when it's out",
				Func = function()
					local aG = workspace:FindFirstChild("World")
					local aH = aG and aG:FindFirstChild("Dialog")
					local aI = aH and aH:FindFirstChild("TemptationModel")
					local aJ = aI and aI:FindFirstChildWhichIsA("BasePart", _T)
					if aJ then
						aj(_cf(aJ.Position) * _cf(0, 0, 4))
						I:Notify({ Title = "Devil Hunter", Description = "TP'd to Temptation Door", Time = 2 })
					else
						I:Notify({ Title = "Devil Hunter", Description = "No Temptation Door found", Time = 2 })
					end
				end,
			})
			aF:AddDropdown("ContractPick", {
				Text = "Contracts",
				Description = "The contract NPC or vault door to go to",
				Values = L,
				Default = L[1],
				Callback = function(v)
					M.SelectedNPC = v
				end,
			})
			aF:AddButton({
				Text = "Teleport to Contract NPC",
				Func = function()
					for _, aG in _ip(workspace:GetDescendants()) do
						if aG.Name == M.SelectedNPC and (aG:IsA("Model") or aG:IsA("BasePart")) then
							local aH = aG:IsA("BasePart") and aG or aG:FindFirstChildWhichIsA("BasePart", _T)
							if aH then
								aj(aH.CFrame * _cf(0, 0, 4))
								return
							end
						end
					end
					I:Notify({ Title = "Contracts", Description = "Not found: " .. _ts(M.SelectedNPC), Time = 2 })
				end,
			})
		end
		do
			local aF = aA:AddGroupbox("Movement & Survival", "wind")
			aF:AddToggle("Speedhack", {
				Text = "Speedhack",
				Default = _F,
				Callback = function(aG)
					M.Speedhack = aG
					W("Speedhack")
					if aG then
						N.Speedhack = u.Heartbeat:Connect(function()
							local aH = Z()
							if aH then
								aH.WalkSpeed = M.SpeedhackSpeed
							end
						end)
					else
						local aH = Z()
						if aH then
							aH.WalkSpeed = 16
						end
					end
				end,
			})
			aF:AddSlider("SpeedhackSpeed", {
				Text = "WalkSpeed",
				Default = 36,
				Min = 16,
				Max = 150,
				Decimals = 0,
				Callback = function(v)
					M.SpeedhackSpeed = _tn(v) or 36
				end,
			})
			local aG = aF:AddToggle("Fly", {
				Text = "Fly",
				Description = "Fly with WASD, Space and Ctrl",
				Default = _F,
				Callback = function(aH)
					M.Fly = aH
					W("Fly")
					local aI = Y()
					if not aH then
						if aI then
							local bv = aI:FindFirstChild("_KH_FlyBV")
							if bv then
								bv:Destroy()
							end
							local bg = aI:FindFirstChild("_KH_FlyBG")
							if bg then
								bg:Destroy()
							end
						end
						return
					end
					N.Fly = u.RenderStepped:Connect(function()
						local r = Y()
						local aJ = workspace.CurrentCamera
						if not r or not aJ then
							return
						end
						local bv = r:FindFirstChild("_KH_FlyBV") or _iw("BodyVelocity")
						bv.Name = "_KH_FlyBV"
						bv.MaxForce = _vn(1e5, 1e5, 1e5)
						bv.Parent = r
						local bg = r:FindFirstChild("_KH_FlyBG") or _iw("BodyGyro")
						bg.Name = "_KH_FlyBG"
						bg.MaxTorque = _vn(1e5, 1e5, 1e5)
						bg.P = 9000
						bg.CFrame = aJ.CFrame
						bg.Parent = r
						local aK = _V3.zero
						if B:IsKeyDown(Enum.KeyCode.W) then
							aK += aJ.CFrame.LookVector
						end
						if B:IsKeyDown(Enum.KeyCode.S) then
							aK -= aJ.CFrame.LookVector
						end
						if B:IsKeyDown(Enum.KeyCode.D) then
							aK += aJ.CFrame.RightVector
						end
						if B:IsKeyDown(Enum.KeyCode.A) then
							aK -= aJ.CFrame.RightVector
						end
						if B:IsKeyDown(Enum.KeyCode.Space) then
							aK += _V3.yAxis
						end
						if B:IsKeyDown(Enum.KeyCode.LeftControl) then
							aK -= _V3.yAxis
						end
						bv.Velocity = aK.Magnitude > 0 and aK.Unit * M.FlySpeed or _V3.zero
					end)
				end,
			})
			I:BindKeybind(aG, { Default = Enum.KeyCode.F2, Mode = "Toggle" })
			aF:AddSlider("FlySpeed", {
				Text = "Fly Speed",
				Default = 75,
				Min = 20,
				Max = 250,
				Decimals = 0,
				Callback = function(v)
					M.FlySpeed = _tn(v) or 75
				end,
			})
			aF:AddToggle("InfiniteJump", {
				Text = "Infinite Jump",
				Default = _F,
				Callback = function(aH)
					M.InfiniteJump = aH
					W("InfiniteJump")
					if aH then
						N.InfiniteJump = B.JumpRequest:Connect(function()
							local r = Y()
							if r then
								r.AssemblyLinearVelocity =
									_vn(r.AssemblyLinearVelocity.X, M.InfiniteJumpHeight, r.AssemblyLinearVelocity.Z)
							end
						end)
					end
				end,
			})
			aF:AddSlider("InfiniteJumpHeight", {
				Text = "Jump Height",
				Default = 55,
				Min = 30,
				Max = 150,
				Decimals = 0,
				Callback = function(v)
					M.InfiniteJumpHeight = _tn(v) or 55
				end,
			})
			aF:AddToggle("Noclip", {
				Text = "Noclip",
				Default = _F,
				Callback = function(aH)
					M.Noclip = aH
					W("Noclip")
					if aH then
						N.Noclip = u.Stepped:Connect(function()
							local aI = X()
							if aI then
								for _, p in _ip(aI:GetDescendants()) do
									if p:IsA("BasePart") then
										p.CanCollide = _F
									end
								end
							end
						end)
					end
				end,
			})
			aF:AddToggle("TPOnDeath", {
				Text = "TP Back on Death",
				Description = "Spawn back where you died instead of the lobby",
				Default = _F,
				Callback = function(aH)
					M.TPOnDeath = aH
					W("TPOnDeathAdded")
					if aH and G then
						local function aI(aJ)
							local aK = Z(aJ)
							if aK then
								aK.Died:Connect(function()
									local r = Y(aJ)
									if r then
										M.DeathSpot = r.CFrame
									end
								end)
							end
							if M.DeathSpot then
								_tkw(0.6)
								local r = Y(aJ)
								if r and M.TPOnDeath then
									r.CFrame = M.DeathSpot
								end
							end
						end
						if G.Character then
							aI(G.Character)
						end
						N.TPOnDeathAdded = G.CharacterAdded:Connect(aI)
					end
				end,
			})
			aF:AddToggle("AutoTPSafe", {
				Text = "Auto TP on Low HP",
				Default = _F,
				Callback = function(aH)
					if aH then
						ad("AutoTPSafe", 0.2, function()
							local aI = Z()
							local aJ = Y()
							if aI and aJ and aI.MaxHealth > 0 and (aI.Health / aI.MaxHealth) * 100 <= M.RetreatHP then
								if M.SavedSpot then
									aJ.CFrame = M.SavedSpot
								else
									aJ.CFrame = aJ.CFrame + _vn(0, M.SafeModeHeight, 0)
								end
								aJ.AssemblyLinearVelocity = _V3.zero
							end
						end)
					else
						M.AutoTPSafe = _F
						W("AutoTPSafe")
					end
				end,
			})
			aF:AddSlider("RetreatHP", {
				Text = "HP Threshold",
				Default = 25,
				Min = 5,
				Max = 80,
				Decimals = 0,
				Suffix = "%",
				Callback = function(v)
					M.RetreatHP = _tn(v) or 25
				end,
			})
		end
		do
			local aF = aB:AddGroupbox("Area & Player Teleports", "map-pin")
			local aG = {}
			for k in _pr(K) do
				_tin(aG, k)
			end
			table.sort(aG)
			aF:AddDropdown("AreaSelect", {
				Text = "Teleport to Area",
				Values = aG,
				Default = aG[1],
				Callback = function(v)
					M.SelectedArea = v
				end,
			})
			aF:AddButton({
				Text = "Go to Area",
				Func = function()
					local cf = K[M.SelectedArea]
					if cf then
						aj(cf)
					end
				end,
			})
			aF:AddDropdown("PlrSelect", {
				Text = "Select Player",
				Values = ae(),
				Default = nil,
				Callback = function(v)
					M.SelectedPlayer = v
				end,
			})
			aF:AddButton({
				Text = "Refresh Players",
				Func = function()
					if I.Options.PlrSelect then
						I.Options.PlrSelect:SetValues(ae())
					end
					I:Notify({ Title = "Players", Description = "Player list refreshed", Time = 2 })
				end,
			})
			aF:AddButton({
				Text = "Teleport to Player",
				Func = function()
					local aH = af(M.SelectedPlayer)
					local aI = aH and Y(aH.Character)
					if aI then
						aj(aI.CFrame * _cf(0, 0, 4))
					else
						I:Notify({ Title = "Teleport", Description = "Player not found", Time = 2 })
					end
				end,
			})
			aF:AddToggle("AttachSelected", {
				Text = "Attach to Player",
				Description = "Sticks to the selected player",
				Default = _F,
				Callback = function(aH)
					M.AttachSelected = aH
					W("AttachSelected")
					if aH then
						N.AttachSelected = u.Heartbeat:Connect(function()
							local aI = af(M.SelectedPlayer)
							local aJ = aI and Y(aI.Character)
							local aK = Y()
							if aJ and aK then
								aK.CFrame = aJ.CFrame * _cf(M.NavAttachR, M.NavAttachY, M.NavAttachZ)
								aK.AssemblyLinearVelocity = _V3.zero
							end
						end)
					end
				end,
			})
			aF:AddButton({
				Text = "Spectate / Stop",
				Func = function()
					local aH = workspace.CurrentCamera
					if not aH then
						return
					end
					if M.Spectating then
						M.Spectating = _F
						local aI = Z()
						if aI then
							aH.CameraSubject = aI
						end
						I:Notify({ Title = "Spectate", Description = "Stopped spectating", Time = 2 })
					else
						local aI = af(M.SelectedPlayer)
						local aJ = aI and Z(aI.Character)
						if aJ then
							M.Spectating = _T
							aH.CameraSubject = aJ
						else
							I:Notify({ Title = "Spectate", Description = "Select a player first", Time = 2 })
						end
					end
				end,
			})
			aF:AddButton({
				Text = "Save Current Position",
				Func = function()
					local r = Y()
					if r then
						M.SavedSpot = r.CFrame
						I:Notify({
							Title = "Spot",
							Description = _sf("Saved: %.0f, %.0f, %.0f", r.Position.X, r.Position.Y, r.Position.Z),
							Time = 2,
						})
					end
				end,
			})
			aF:AddButton({
				Text = "Teleport to Saved",
				Func = function()
					if M.SavedSpot then
						aj(M.SavedSpot)
					else
						I:Notify({ Title = "Spot", Description = "No saved spot yet", Time = 2 })
					end
				end,
			})
		end
		do
			local aF = aC:AddGroupbox("ESP & Camera", "eye")
			aF:AddToggle("PlayerESP", {
				Text = "Player ESP",
				Default = _F,
				Callback = function(v)
					M.PlayerESP = v
					if v or M.MobESPEnabled or M.NPCESPEnabled then
						ad("ESPLoop", 0.5, ao)
					else
						M.ESPLoop = _F
						W("ESPLoop")
						am("")
					end
				end,
			})
			aF:AddColorPicker("PlayerESPColor", {
				Text = "Player Color",
				Default = M.PlayerESPColor,
				Callback = function(c)
					M.PlayerESPColor = c
				end,
			})
			aF:AddToggle("MobESPEnabled", {
				Text = "Mob ESP",
				Default = _F,
				Callback = function(v)
					M.MobESPEnabled = v
					if v or M.PlayerESP or M.NPCESPEnabled then
						ad("ESPLoop", 0.5, ao)
					else
						M.ESPLoop = _F
						W("ESPLoop")
						am("")
					end
				end,
			})
			aF:AddToggle("NPCESPEnabled", {
				Text = "NPC ESP",
				Default = _F,
				Callback = function(v)
					M.NPCESPEnabled = v
					if v or M.PlayerESP or M.MobESPEnabled then
						ad("ESPLoop", 0.5, ao)
					else
						M.ESPLoop = _F
						W("ESPLoop")
						am("")
					end
				end,
			})
			aF:AddInput("ESPWhitelist", {
				Text = "ESP Whitelist",
				Default = "",
				Placeholder = "name1, name2",
				Callback = function(v)
					M.ESPWhitelist = v
				end,
			})
			aF:AddSlider("ESPDist", {
				Text = "Max Distance",
				Default = 1500,
				Min = 100,
				Max = 5000,
				Decimals = 0,
				Callback = function(v)
					M.ESPDist = _tn(v) or 1500
				end,
			})
			aF:AddToggle("FullBright", {
				Text = "Full Bright",
				Default = _F,
				Callback = function(aG)
					M.FullBright = aG
					if aG then
						if not M.OrigLighting then
							M.OrigLighting = {
								Brightness = A.Brightness,
								Ambient = A.Ambient,
								OutdoorAmbient = A.OutdoorAmbient,
								FogEnd = A.FogEnd,
							}
						end
						A.Brightness = 2.5
						A.Ambient = _cr(220, 220, 220)
						A.OutdoorAmbient = _cr(220, 220, 220)
					elseif M.OrigLighting then
						A.Brightness = M.OrigLighting.Brightness
						A.Ambient = M.OrigLighting.Ambient
						A.OutdoorAmbient = M.OrigLighting.OutdoorAmbient
					end
				end,
			})
			aF:AddToggle("NoAtmosphere", {
				Text = "No Atmosphere",
				Default = _F,
				Callback = function(aG)
					M.NoAtmosphere = aG
					if aG then
						for _, aH in _ip(A:GetChildren()) do
							if aH:IsA("Atmosphere") then
								M.OrigAtmosphere[aH] = aH.Density
								aH.Density = 0
							end
						end
					else
						for aH, aI in _pr(M.OrigAtmosphere) do
							if aH and aH.Parent then
								aH.Density = aI
							end
						end
						table.clear(M.OrigAtmosphere)
					end
				end,
			})
			aF:AddToggle("BoostFPS", {
				Text = "Boost FPS",
				Description = "Turns off particles, effects and shadows",
				Default = _F,
				Callback = function(aG)
					M.BoostFPS = aG
					if aG then
						A.GlobalShadows = _F
						for _, aH in _ip(workspace:GetDescendants()) do
							if aH:IsA("ParticleEmitter") or aH:IsA("Trail") then
								R[aH] = aH.Enabled
								aH.Enabled = _F
							end
						end
					else
						A.GlobalShadows = _T
						for aH, aI in _pr(R) do
							if aH and aH.Parent then
								aH.Enabled = aI
							end
						end
						table.clear(R)
					end
				end,
			})
		end
		do
			local aF = aE:AddGroupbox("Player Stats & Server", "server")
			U = aF:AddLabel("Stats: pick a player")
			aF:AddButton({
				Text = "Refresh Selected Stats",
				Func = function()
					local aG = af(M.SelectedPlayer) or G
					if aG and U then
						local aH = aG:GetAttribute("Rank") or "?"
						local aI = aG:GetAttribute("Prestige") or 0
						local aJ = aG:GetAttribute("KillStreak") or 0
						local aK = aG:GetAttribute("Division") or "None"
						U:SetText(
							_sf(
								"%s | Rank: %s | Prestige: %s | Streak: %s | Div: %s",
								aG.Name,
								_ts(aH),
								_ts(aI),
								_ts(aJ),
								_ts(aK)
							)
						)
					end
				end,
			})
			aF:AddToggle("AntiAFK", {
				Text = "Anti AFK",
				Default = _F,
				Callback = function(aG)
					M.AntiAFK = aG
					W("AntiAFK")
					if aG and G and G.Idled then
						N.AntiAFK = G.Idled:Connect(function()
							V("AntiAFK", function()
								F:CaptureController()
								F:ClickButton2(_v2(0, 0))
							end)
						end)
					end
				end,
			})
			aF:AddButton({
				Text = "Rejoin Server",
				Func = function()
					V("Rejoin", function()
						C:TeleportToPlaceInstance(game.PlaceId, game.JobId, G)
					end)
				end,
			})
			aF:AddDropdown("HopTo", {
				Text = "Hop To",
				Values = { "Random", "Smallest", "Fullest", "Lowest Ping" },
				Default = "Random",
				Callback = function(v)
					M.HopTo = v
				end,
			})
			aF:AddButton({
				Text = "Server Hop",
				Func = function()
					V("ServerHop", function()
						local aG = (M.HopTo == "Fullest") and "Desc" or "Asc"
						local aH = _sf(
							"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
							game.PlaceId,
							aG
						)
						local ok, aI = _pc(game.HttpGet, game, aH)
						if ok and type(aI) == "string" then
							local aJ = D:JSONDecode(aI)
							for _, aK in _ip((type(aJ) == "table" and aJ.data) or {}) do
								if aK.id ~= game.JobId and (aK.playing or 0) < (aK.maxPlayers or 100) then
									C:TeleportToPlaceInstance(game.PlaceId, aK.id, G)
									return
								end
							end
						end
						I:Notify({ Title = "Server Hop", Description = "No other server found", Time = 3 })
					end)
				end,
			})
		end
		I:OnUnload(function()
			for k in _pr(M) do
				if type(M[k]) == "boolean" then
					M[k] = _F
				end
			end
			for aF in _pr(N) do
				W(aF)
			end
			am("")
			aq()
		end)
		local S =
			{ Unloaded = _F, Connections = N, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = M }
		local function aF(aG, aH)
			if type(M) == "table" and M[aG] ~= nil then
				return M[aG]
			end
			local aI = I and I.Flags or {}
			if aI[aG] ~= nil then
				return aI[aG]
			end
			local aJ = I and I.Options and I.Options[aG]
			if type(aJ) == "table" and aJ.Value ~= nil then
				return aJ.Value
			end
			return aH
		end
		local aG = {
			CLEAN_SLUG = J,
			Library = I,
			Window = as,
			Tabs = ar,
			S = S,
			safeCall = V,
			getFlag = aF,
			Players = j,
			ReplicatedStorage = o,
			RunService = u,
			Lighting = A,
			UserInputService = B,
			TeleportService = C,
			HttpService = D,
			TweenService = E,
			VirtualUser = F,
			LocalPlayer = G,
			AREAS = K,
			CONTRACTS = L,
			State = M,
			Connections = N,
			WarnedTags = O,
			ESPObjects = P,
			FrozenMobs = Q,
			DisabledParticles = R,
			FovCircle = T,
			StatsLabel = U,
			clearConnection = W,
			getCharacter = X,
			getRoot = Y,
			getHumanoid = Z,
			getPacketRemote = aa,
			fireToolMouse = ab,
			fireCritical = ac,
			startWorkerLoop = ad,
			getPlayerNames = ae,
			findPlayerByName = af,
			getMobLabel = ag,
			getAllMobs = ah,
			getAllNPCs = ai,
			moveRootTo = aj,
			computeFarmCF = ak,
			isWhitelisted = al,
			clearESPPrefix = am,
			setESPAdornment = an,
			refreshESP = ao,
			findAimbotTarget = ap,
			restoreAllState = aq,
			CombatCategory = at,
			CombatTab = au,
			AimbotTab = av,
			FarmCategory = aw,
			FarmTab = ax,
			ContractTab = ay,
			WorldCategory = az,
			MoveTab = aA,
			TeleportTab = aB,
			VisualsTab = aC,
			MiscCategory = aD,
			UtilityTab = aE,
		}
		do
			local aH = (function()
				return function(aI)
					local aJ = aI.Library
					local aK = aI.Window
					local aL = aI.Tabs or {}
					local S = aI.S or {}
					local aM = aI.State or (S and S.State) or {}
					local aN = aI.Connections or (S and S.Connections) or {}
					local aO = aI.safeCall or function(_, fn, ...)
						return _pc(fn, ...)
					end
					local aP = aI.getFlag
						or function(aQ, aR)
							if type(aM) == "table" and aM[aQ] ~= nil then
								return aM[aQ]
							end
							local aS = aJ and aJ.Flags
							if type(aS) == "table" and aS[aQ] ~= nil then
								return aS[aQ]
							end
							local aT = aJ and aJ.Options and aJ.Options[aQ]
							if type(aT) == "table" and aT.Value ~= nil then
								return aT.Value
							end
							return aR
						end
					local aQ = aI.clearConnection
						or function(aR)
							local aS = aN[aR]
							if aS then
								if
									_tf(aS) == "RBXScriptConnection"
									or (type(aS) == "table" and type(aS.Disconnect) == "function")
								then
									_pc(aS.Disconnect, aS)
								end
								aN[aR] = nil
							end
						end
					local aR = aI.CLEAN_SLUG or "Devil_Hunter"
					local aS = aI.AREAS
						or {
							["Yakuza HQ"] = _cf(-1134, 6, -995),
							["Commercial District"] = _cf(-420, 18, -310),
							["Residential Area"] = _cf(280, 18, -220),
							["Outskirts"] = _cf(820, 24, 410),
							["Outskirts (Far)"] = _cf(1320, 28, 860),
						}
					local aT = aI.CONTRACTS
						or {
							"Contract NPC",
							"Vault Door 1",
							"Vault Door 2",
							"Vault Door 3",
							"Yakuza Leader",
							"Yakuza Assistant",
						}
					local aU = aI.Players
					local aV = aI.ReplicatedStorage
					local aW = aI.RunService
					local aX = aI.Lighting
					local aY = aI.UserInputService
					local aZ = aI.TeleportService
					local a0 = aI.HttpService
					local a1 = aI.TweenService
					local a2 = aI.VirtualUser
					local a3 = aI.LocalPlayer or (aU and aU.LocalPlayer)
					local a4 = aL.CombatTab or aI.CombatTab
					local a5 = aL.AimbotTab or aI.AimbotTab
					local a6 = aL.FarmTab or aI.FarmTab
					local a7 = aL.ContractTab or aI.ContractTab
					local a8 = aL.MoveTab or aI.MoveTab
					local a9 = aL.TeleportTab or aI.TeleportTab
					local a_ = aL.VisualsTab or aI.VisualsTab
					local ba = aL.UtilityTab or aI.UtilityTab
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					S.Hooks = S.Hooks or {}
					local bc = aI.RemotesExt or {}
					local bd = aI.HooksExt or {}
					local be = aI.Framework or {}
					aI.RemotesExt = bc
					aI.HooksExt = bd
					aI.Hooks = aI.Hooks or bd
					aI.Framework = be
					local bf = be.ExecBridge or {}
					local bi = be.ModuleRegistry or {}
					local bj = be.AssistantBridge or {}
					local bk = be.ServerBrowser or {}
					local bl = be.UIHelpers or {}
					local bm = be.ESPBridge or {}
					be.ExecBridge = bf
					be.ModuleRegistry = bi
					be.AssistantBridge = bj
					be.ServerBrowser = bk
					be.UIHelpers = bl
					be.ESPBridge = bm
					local function bn(bo)
						if not aJ or type(bo) ~= "string" then
							return _F
						end
						local bq = aJ.Options
						local br = aJ.Toggles
						return (not bq or bq[bo] == nil) and (not br or br[bo] == nil)
					end
					local function bo(bq, br)
						if not br then
							return nil
						end
						aQ(bq)
						aN[bq] = br
						return br
					end
					do
						local bq = type(aI.Exec) == "table" and aI.Exec or nil
						local br = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
						local bs = nil
						if type(br) == "function" then
							local bt, bu = _pc(br)
							if bt and type(bu) == "table" then
								bs = bu
							end
						end
						local function bt(bu)
							if bq and bq[bu] ~= nil then
								return bq[bu]
							end
							if type(bs) == "table" then
								local gv = _rg(bs, bu)
								if gv ~= nil then
									return gv
								end
							end
							if type(_G) == "table" then
								local g = _rg(_G, bu)
								if g ~= nil then
									return g
								end
							end
							return nil
						end
						bf.resolveExec = bt
						bf.gEnv = bs
						bf.getgenv = br
						bf.hookmetamethod = bt("hookmetamethod")
						bf.hookfunction = bt("hookfunction") or bt("replaceclosure")
						bf.getgc = bt("getgc")
						bf.filtergc = bt("filtergc")
						bf.getconnections = bt("getconnections")
						bf.newcclosure = bt("newcclosure") or function(fn)
							return fn
						end
						bf.checkcaller = bt("checkcaller") or function()
							return _F
						end
						bf.islclosure = bt("islclosure") or function()
							return _T
						end
						bf.iscclosure = bt("iscclosure") or function()
							return _F
						end
						bf.getnamecallmethod = bt("getnamecallmethod")
						bf.getrawmetatable = bt("getrawmetatable")
						bf.setreadonly = bt("setreadonly")
						bf.getnilinstances = bt("getnilinstances")
						bf.gethiddenproperty = bt("gethiddenproperty")
						bf.sethiddenproperty = bt("sethiddenproperty")
						bf.fireproximityprompt = bt("fireproximityprompt")
						bf.firetouchinterest = bt("firetouchinterest")
						bf.fireclickdetector = bt("fireclickdetector")
						bf.firesignal = bt("firesignal")
						bf.replicatesignal = bt("replicatesignal")
						bf.getthreadidentity = bt("getthreadidentity") or bt("getidentity")
						bf.setthreadidentity = bt("setthreadidentity")
							or bt("set_thread_identity")
							or bt("setthreadcontext")
						bf.getcallingscript = bt("getcallingscript")
						bf.cloneref = bt("cloneref") or bt("clonereference") or function(bu)
							return bu
						end
						bf.getrenv = bt("getrenv")
						bf.getsenv = bt("getsenv")
						bf.gethui = bt("gethui")
						bf.isfile = bt("isfile")
						bf.readfile = bt("readfile")
						bf.writefile = bt("writefile")
						bf.delfile = bt("delfile")
						bf.listfiles = bt("listfiles")
						bf.makefolder = bt("makefolder")
						bf.isfolder = bt("isfolder")
						bf.getcustomasset = bt("getcustomasset") or bt("getsynasset")
						bf.loadstring = bt("loadstring")
						bf.queue_on_teleport = bt("queue_on_teleport") or bt("queueonteleport")
						bf.setclipboard = bt("setclipboard") or bt("toclipboard")
						bf.setfpscap = bt("setfpscap")
						bf.mousemoverel = bt("mousemoverel")
						bf.Drawing = bt("Drawing")
						local bu = bt("syn")
						local bz = bt("http")
						local bA = bt("fluxus")
						bf.request = bt("request")
							or (type(bu) == "table" and bu.request)
							or (type(bz) == "table" and bz.request)
							or bt("http_request")
							or (type(bA) == "table" and bA.request)
						if
							type(bu) == "table"
							and type(bu.queue_on_teleport) == "function"
							and not bf.queue_on_teleport
						then
							bf.queue_on_teleport = bu.queue_on_teleport
						end
						bf.getinfo = (type(debug) == "table" and type(debug.getinfo) == "function" and debug.getinfo)
							or bt("getinfo")
						bf.getconstants = (
							type(debug) == "table"
							and type(debug.getconstants) == "function"
							and debug.getconstants
						) or bt("getconstants")
						bf.getupvalues = (
							type(debug) == "table"
							and type(debug.getupvalues) == "function"
							and debug.getupvalues
						) or bt("getupvalues")
						function bf.clonerefSafe(bB)
							if _tf(bB) ~= "Instance" then
								return bB
							end
							local ok, bC = _pc(bf.cloneref, bB)
							if ok and _tf(bC) == "Instance" then
								return bC
							end
							return bB
						end
						function bf.getServiceSafe(bB)
							if not game or type(game.GetService) ~= "function" then
								return nil
							end
							local ok, bC = _pc(game.GetService, game, bB)
							if ok and bC ~= nil then
								return bf.clonerefSafe(bC)
							end
							return nil
						end
						function bf.now()
							if type(os) == "table" and type(os.clock) == "function" then
								return os.clock()
							end
							return tick()
						end
						function bf.notify(bB, bC, bD, bE)
							if aJ and type(aJ.Notify) == "function" then
								_pc(
									aJ.Notify,
									aJ,
									{ Title = _ts(bB or "Katalyst"), Description = _ts(bC or ""), Time = _tn(bD) or 3, Type = bE }
								)
							end
						end
						function bf.notifyBroadcast(bB)
							if type(bB) ~= "table" then
								return
							end
							bf.notify("Message", _ts(bB.text or ""), _tn(bB.duration) or 10, "Info")
						end
						function bf.withThreadIdentity(bB, fn, ...)
							if type(fn) ~= "function" then
								return _F, "invalid callback"
							end
							local bC = nil
							if type(bf.getthreadidentity) == "function" then
								local bD, id = _pc(bf.getthreadidentity)
								if bD then
									bC = id
								end
							end
							if type(bf.setthreadidentity) == "function" and type(bB) == "number" then
								_pc(bf.setthreadidentity, bB)
							end
							local bD = table.pack(_pc(fn, ...))
							if type(bf.setthreadidentity) == "function" and bC ~= nil then
								_pc(bf.setthreadidentity, bC)
							end
							return table.unpack(bD, 1, bD.n)
						end
						function bf.restoreThreadIdentity(bB)
							if bB ~= nil and type(bf.setthreadidentity) == "function" then
								_pc(bf.setthreadidentity, bB)
							end
						end
						function bf.getGuiParent()
							if type(bf.gethui) == "function" then
								local bB, bC = _pc(bf.gethui)
								if bB and _tf(bC) == "Instance" then
									return bC
								end
							end
							local bB = bf.getServiceSafe("CoreGui")
							if bB then
								return bB
							end
							if a3 then
								return a3:FindFirstChildOfClass("PlayerGui")
							end
							return nil
						end
						function bf.copyToClipboard(bB, bC)
							if type(bf.setclipboard) ~= "function" then
								bf.notify(bC or "Clipboard", "Executor missing setclipboard", 2, "Error")
								return _F
							end
							local ok = _pc(bf.setclipboard, _ts(bB or ""))
							if ok then
								bf.notify(bC or "Clipboard", "Copied: " .. _ts(bB or ""), 2, "Success")
							else
								bf.notify(bC or "Clipboard", "Couldn't copy it", 2, "Error")
							end
							return ok
						end
						function bf.ensureFolder(bB)
							if type(bf.makefolder) ~= "function" then
								return _F
							end
							_pc(bf.makefolder, "KatalystHub")
							if type(bB) == "string" and #bB > 0 then
								_pc(bf.makefolder, bB)
							end
							return _T
						end
						function bf.readJsonFile(bB, bC)
							if type(bf.isfile) ~= "function" or type(bf.readfile) ~= "function" or not a0 then
								return bC
							end
							local bD, bE = _pc(bf.isfile, bB)
							if not bD or not bE then
								return bC
							end
							local bF, bG = _pc(bf.readfile, bB)
							if not bF or type(bG) ~= "string" or #bG == 0 then
								return bC
							end
							local bH, bI = _pc(a0.JSONDecode, a0, bG)
							if bH and type(bI) == "table" then
								return bI
							end
							return bC
						end
						function bf.writeJsonFile(bB, bC)
							if type(bf.writefile) ~= "function" or not a0 then
								return _F
							end
							local bD, bE = _pc(a0.JSONEncode, a0, bC)
							if not bD or type(bE) ~= "string" then
								return _F
							end
							local bF = _pc(bf.writefile, bB, bE)
							return bF
						end
						function bf.listConfigNames(bB)
							local bC = {}
							if type(bf.listfiles) ~= "function" then
								return bC
							end
							local bD = (bB or ("KatalystHub/" .. aR)) .. "/configs"
							if type(bf.isfolder) == "function" then
								local bE, bF = _pc(bf.isfolder, bD)
								if not bE or not bF then
									return bC
								end
							end
							local bE, bF = _pc(bf.listfiles, bD)
							if not bE or type(bF) ~= "table" then
								return bC
							end
							for _, bG in _ip(bF) do
								if type(bG) == "string" then
									local bH = bG:match("([^/\\]+)%.json$")
									if bH and bH ~= "_share" then
										_tin(bC, bH)
									end
								end
							end
							table.sort(bC)
							return bC
						end
						function bf.getAutoloadPath(bB, bC)
							local bD = bB or ("KatalystHub/" .. aR)
							if bC and a3 then
								return bD .. "/autoload_" .. _ts(a3.UserId) .. ".txt"
							end
							return bD .. "/autoload.txt"
						end
						function bf.readAutoloadName(bB)
							if type(bf.readfile) ~= "function" then
								return nil, _F
							end
							for _, bC in _ip({ _T, _F }) do
								local bD = bf.getAutoloadPath(bB, bC)
								local bE, bF = _pc(bf.readfile, bD)
								if bE and type(bF) == "string" then
									local bG = bF:match("^%s*(.-)%s*$")
									if bG and bG ~= "" then
										return bG, bC
									end
								end
							end
							return nil, _F
						end
						function bf.filterConfigKey(bB)
							if type(bB) ~= "string" then
								return _F
							end
							if bB == "" then
								return _F
							end
							if bB:find("^_ZeroColor_") or bB:find("^_ZeroFav") then
								return _F
							end
							if bB:sub(1, 2) == "__" then
								return _F
							end
							return _T
						end
						function bf.loadImageAsset(bB, bC, bD)
							if
								type(bf.request) ~= "function"
								or type(bf.writefile) ~= "function"
								or type(bf.getcustomasset) ~= "function"
							then
								return nil
							end
							local bE, bF = _pc(bf.request, { Url = bB, Method = "GET" })
							if not bE or type(bF) ~= "table" or bF.StatusCode ~= 200 or type(bF.Body) ~= "string" then
								return nil
							end
							local bG = bD or ("KatalystHub/" .. aR)
							bf.ensureFolder(bG)
							local bH = bG .. "/" .. _ts(bC or "image") .. ".png"
							local bI = _pc(bf.writefile, bH, bF.Body)
							if not bI then
								return nil
							end
							local bJ, bK = _pc(bf.getcustomasset, bH)
							if bJ and bK then
								return bK
							end
							return nil
						end
						function bf.getCompatibilityMatrix()
							local bB = {
								{ name = "writefile", fn = bf.writefile },
								{ name = "readfile", fn = bf.readfile },
								{ name = "isfile", fn = bf.isfile },
								{ name = "makefolder", fn = bf.makefolder },
								{ name = "delfile", fn = bf.delfile },
								{ name = "listfiles", fn = bf.listfiles },
								{ name = "getcustomasset", fn = bf.getcustomasset },
								{ name = "loadstring", fn = bf.loadstring },
								{ name = "hookmetamethod", fn = bf.hookmetamethod },
								{ name = "getnamecallmethod", fn = bf.getnamecallmethod },
								{ name = "newcclosure", fn = bf.newcclosure },
								{ name = "checkcaller", fn = bf.checkcaller },
								{ name = "getconnections", fn = bf.getconnections },
								{ name = "cloneref", fn = bt("cloneref") },
								{ name = "gethui", fn = bf.gethui },
								{ name = "setclipboard", fn = bf.setclipboard },
								{ name = "setfpscap", fn = bf.setfpscap },
								{ name = "request", fn = bf.request },
							}
							local bC = 0
							local bD = {}
							local bE = {}
							for _, bF in _ip(bB) do
								local ok = type(bF.fn) == "function"
								if ok then
									bC += 1
								else
									_tin(bD, bF.name)
								end
								bE[bF.name] = ok
							end
							local bF
							if bC == #bB then
								bF = "Full executor support (" .. _ts(bC) .. "/" .. _ts(#bB) .. ")"
							elseif bC >= 12 then
								bF = "Most of the hub works on your executor, a few features won't ("
									.. _ts(bC)
									.. "/"
									.. _ts(#bB)
									.. ")"
							else
								bF = "Limited executor support (" .. _ts(bC) .. "/" .. _ts(#bB) .. ")"
							end
							return { passed = bC, total = #bB, missing = bD, details = bE, summary = bF }
						end
						function bf.httpGetJson(bB)
							if type(bf.request) == "function" and a0 then
								local bC, bD = _pc(bf.request, { Url = bB, Method = "GET" })
								if
									bC
									and type(bD) == "table"
									and _tn(bD.StatusCode) == 200
									and type(bD.Body) == "string"
								then
									local bE, bF = _pc(a0.JSONDecode, a0, bD.Body)
									if bE then
										return _T, bF
									end
								end
							end
							if game and type(game.HttpGet) == "function" and a0 then
								local bC, bD = _pc(game.HttpGet, game, bB)
								if bC and type(bD) == "string" then
									local bE, bF = _pc(a0.JSONDecode, a0, bD)
									if bE then
										return _T, bF
									end
								end
							end
							return _F, nil
						end
					end
					do
						local bq = newproxy and newproxy(_F) or {}
						local br = newproxy and newproxy(_F) or {}
						bi.Cache = bi.Cache or {}
						bi.Loaders = bi.Loaders or {}
						bi.Fallback = bi.Fallback or nil
						function bi.Register(bs, bt)
							if type(bs) ~= "string" or type(bt) ~= "function" then
								return _F
							end
							bi.Loaders[bs] = bt
							return _T
						end
						function bi.Require(bs)
							local bt = bi.Cache[bs]
							if bt ~= nil then
								if bt == bq or bt == br then
									return nil
								end
								return bt
							end
							local bu = bi.Loaders[bs]
							if not bu then
								if type(bi.Fallback) == "function" then
									return bi.Fallback(bs)
								end
								local bz = type(bs) == "string" and ('"' .. bs .. '"') or _ts(bs)
								error("Tried to require " .. bz .. ", but no such module has been registered")
							end
							bi.Cache[bs] = bq
							local bz = bu(bi.Require, bi.Cache, bi, bi.Loaders)
							bi.Cache[bs] = (bz ~= nil) and bz or br
							return bz
						end
						function bi.RequireGameModule(bs)
							if not aV then
								return nil
							end
							local bt = aV
							if type(bs) == "string" then
								for bu in string.gmatch(bs, "[^%.]+") do
									bt = bt and bt:FindFirstChild(bu)
								end
							elseif type(bs) == "table" then
								for _, bu in _ip(bs) do
									bt = bt and bt:FindFirstChild(bu)
								end
							end
							if bt and bt:IsA("ModuleScript") then
								local ok, bu = _pc(require, bt)
								if ok then
									return bu
								end
							end
							return nil
						end
						local bs = { mod = 7919, mul = 137, seed = 42, inc = 19, step = 1 }
						function be.nextRandomRange(bt, bu)
							local lo = _mf(_tn(bt) or 1)
							local hi = _mf(_tn(bu) or lo)
							if hi < lo then
								lo, hi = hi, lo
							end
							local bz = bs.mul * bs.seed + bs.inc
							local bA = (bz % bs.mod) + bs.step
							bs.step += 1
							bs.seed = bA
							bs.inc = ((bz % 4859) * bs.mod) % 5781
							local bB = _mx(1, hi - lo + 1)
							return lo + (bA % bB)
						end
						function be.mixKey(bt)
							local n = _tn(bt) or 1
							for _ = 1, 2 do
								local a = n % 9915 + 4
								local b = 0
								local c = 1
								for bu = 1, 3 do
									b = n % 4155 + 3
									if bu % 2 == 1 then
										b += 522
									end
									c = n % 9996 + 1
									if c % 2 ~= 1 then
										c *= 3
									end
								end
								local d = (n % 9999995) + 12477
								local e = n % 1000
								local f = _mf((n - e) / 1000) % 1000
								local g = (n % (a * b + 9999)) + 12476
								n = (
									e * f
									+ d
									+ (n % _mx(1, 419824125 - d + e))
									+ ((g + e * b + f) % 999999) * (d + (g % c))
								) % 99999999999
							end
							return n
						end
						function be.stripRichTextAndTrim(bt)
							if type(bt) ~= "string" then
								return ""
							end
							local bu = bt:gsub("<[^>]->", "")
							return bu:match("^%s*(.-)%s*$") or ""
						end
						function be.formatDuration(bt)
							local bu = _mx(0, _mf(_tn(bt) or 0))
							if bu < 60 then
								return _ts(bu) .. "s"
							elseif bu < 3600 then
								return _sf("%dm %02ds", _mf(bu / 60), bu % 60)
							end
							return _sf("%dh %02dm", _mf(bu / 3600), _mf((bu % 3600) / 60))
						end
						function be.formatUptime(bt)
							local bu = _mx(0, _mf(bf.now() - (_tn(bt) or bf.now())))
							local bz = _mf(bu / 3600)
							local bA = _mf((bu % 3600) / 60)
							if bz > 0 then
								return _sf("%dh %02dm up", bz, bA)
							elseif bA > 0 then
								return _sf("%dm %02ds up", bA, bu % 60)
							end
							return _sf("%ds up", bu)
						end
						function be.formatTier(bt, bu)
							if bt ~= _T then
								return "Free"
							end
							local bz = _tn(bu)
							if not bz or bz == math.huge or bz <= 0 then
								return "Lifetime"
							end
							local bA = _mx(0, bz - os.time())
							local bB = _mf(bA / 86400)
							if bB >= 1 then
								return _ts(bB) .. "d left"
							end
							local bC = _mf(bA / 3600)
							return _ts(_mx(1, bC)) .. "h left"
						end
						function be.isFeatureVisible(bt, bu)
							if type(bt) ~= "table" then
								return _T
							end
							local bz = aP("IsPremium", _T)
							if bt.audience == "premium" and not bz then
								return _F
							end
							if bt.audience == "free" and bz then
								return _F
							end
							if type(bt.mpgv) == "table" then
								local bA = _ts(bu or game.PlaceId)
								for _, bB in _ip(bt.mpgv) do
									if bB == "all" or _ts(bB) == bA then
										return _T
									end
								end
								return _F
							end
							return _T
						end
						local bt = {}
						bt.__index = bt
						function bt.new(bu, bz, bA, bB)
							return _sm(
								{
									perMinute = _tn(bu) or 10,
									readyAt = 0,
									used = {},
									url = bz,
									model = bA or "gpt-4o-mini",
									key = bB,
									lastErrorWarnAt = -1e9,
								},
								bt
							)
						end
						function bt:canUse(bu)
							local bz = bu or bf.now()
							if bz < self.readyAt then
								return _F
							end
							for i = #self.used, 1, -1 do
								if (bz - self.used[i]) >= 62 then
									_trm(self.used, i)
								end
							end
							return #self.used < self.perMinute
						end
						function bt:markUsed(bu)
							_tin(self.used, bu or bf.now())
						end
						bj.History = bj.History or {}
						bj.CustomProvider = bj.CustomProvider or bt.new(20, nil, "gpt-4o-mini", nil)
						bj.Providers = bj.Providers
							or {
								bt.new(6, "https://api.llm7.io/v1/chat/completions", "gpt-4o-mini", nil),
								bt.new(6, "https://text.pollinations.ai/openai", "openai", nil),
							}
						function bj.configureCustom(bu, bz, bA, bB)
							local bC = {
								OpenAI = { "https://api.openai.com/v1/chat/completions", "gpt-4o-mini" },
								Groq = { "https://api.groq.com/openai/v1/chat/completions", "openai/gpt-oss-120b" },
								OpenRouter = { "https://openrouter.ai/api/v1/chat/completions", "openai/gpt-4o-mini" },
								Gemini = {
									"https://generativelanguage.googleapis.com/v1beta/openai/chat/completions",
									"gemini-2.0-flash",
								},
							}
							local bD = bC[bu]
							local bE = nil
							if bD and bD[1] then
								bE = bD[1]
							elseif bu == "Custom" then
								local bF = be.stripRichTextAndTrim(bz)
								if bF ~= "" then
									bE = bF
								end
							end
							local bF = be.stripRichTextAndTrim(bA)
							local bG = (bF ~= "" and bF) or (bD and bD[2]) or "gpt-4o-mini"
							local bH = be.stripRichTextAndTrim(bB)
							local bI = (bE and bH ~= "") and bH or nil
							bj.CustomProvider.url = bE
							bj.CustomProvider.model = bG
							bj.CustomProvider.key = bI
							bj.CustomProvider.used = {}
							bj.CustomProvider.readyAt = 0
						end
						function bj.resetChat(bu)
							table.clear(bj.History)
							if type(bu) == "function" then
								bu("Yo, I'm Zero. Ask me anything about the game or the hub, or just talk.", _F)
							end
						end
						function bj.sendPrompt(bu, bz, bA)
							if type(bf.request) ~= "function" or not a0 then
								return nil, "Your executor can't send web requests"
							end
							local bB = { { role = "system", content = _ts(bA or "Katalyst Devil Hunter Assistant") } }
							local bC = bj.History
							local bD = _mx(1, #bC - 11)
							for i = bD, #bC do
								_tin(bB, bC[i])
							end
							if type(bz) == "table" then
								for _, bE in _ip(bz) do
									_tin(bB, bE)
								end
							end
							local bE = {}
							if bj.CustomProvider.key and bj.CustomProvider.url then
								_tin(bE, bj.CustomProvider)
							end
							for _, bF in _ip(bj.Providers) do
								_tin(bE, bF)
							end
							local bF = bf.now()
							for _, bG in _ip(bE) do
								if bF > (bu or (bF + 20)) then
									return nil, "The AI isn't answering right now, try again in a bit"
								end
								if bG:canUse(bF) then
									bG:markUsed(bF)
									local bH = { ["Content-Type"] = "application/json" }
									if bG == bj.CustomProvider and bG.key then
										bH["Authorization"] = "Bearer " .. bG.key
									end
									local bI = a0:JSONEncode({ model = bG.model, messages = bB })
									local bJ, bK =
										_pc(bf.request, { Url = bG.url, Method = "POST", Headers = bH, Body = bI })
									if
										bJ
										and type(bK) == "table"
										and _tn(bK.StatusCode) == 200
										and type(bK.Body) == "string"
									then
										local bL, bM = _pc(a0.JSONDecode, a0, bK.Body)
										local bN = bL
											and type(bM) == "table"
											and type(bM.choices) == "table"
											and type(bM.choices[1]) == "table"
											and type(bM.choices[1].message) == "table"
											and bM.choices[1].message.content
										if type(bN) == "string" and #bN > 0 then
											return bN
										end
									end
									bG.readyAt = bf.now() + 30
									if bG == bj.CustomProvider and (bf.now() - bG.lastErrorWarnAt) > 300 then
										bG.lastErrorWarnAt = bf.now()
										bf.notify(
											"Zero Assistant",
											"Your AI service didn't answer (check the key and model), the free ones are answering",
											5,
											"Warning"
										)
									end
								end
							end
							return nil, "The AI is busy, try again in a bit", 15
						end
					end
					do
						local bq = {}
						bc.Cache = bq
						function bc.getPacketRemote()
							local br = bq.PacketRemote
							if br and br.Parent then
								return br
							end
							if aV then
								local bs = aV:FindFirstChild("Files")
								local bt = bs and bs:FindFirstChild("Modules")
								local bu = bt and bt:FindFirstChild("Shared")
								local bz = bu and bu:FindFirstChild("Packet")
								local bA = bz and bz:FindFirstChild("RemoteEvent")
								if bA and bA:IsA("RemoteEvent") then
									bq.PacketRemote = bA
									return bA
								end
								local bB = aV:FindFirstChild("RemoteEvent", _T)
								if bB and bB:IsA("RemoteEvent") then
									bq.PacketRemote = bB
									return bB
								end
							end
							return nil
						end
						function bc.getUnreliableRemote()
							local br = bq.UnreliableRemote
							if br and br.Parent then
								return br
							end
							if aV then
								local bs = aV:FindFirstChild("Files")
								local fw = bs and bs:FindFirstChild("Framework")
								local bt = fw and fw:FindFirstChild("Network")
								local bu = bt and bt:FindFirstChild("UnreliableRemoteEvent")
								if bu and bu:IsA("UnreliableRemoteEvent") then
									bq.UnreliableRemote = bu
									return bu
								end
								local bz = aV:FindFirstChild("UnreliableRemoteEvent", _T)
								if bz and bz:IsA("UnreliableRemoteEvent") then
									bq.UnreliableRemote = bz
									return bz
								end
							end
							return nil
						end
						function bc.findRemote(br, bs)
							if type(br) ~= "string" or #br == 0 then
								return nil
							end
							local bt = _ts(bs or "Any") .. ":" .. br
							local bu = bq[bt]
							if bu and bu.Parent then
								return bu
							end
							if not aV then
								return nil
							end
							local bz = _slw(br)
							for _, bA in _ip(aV:GetDescendants()) do
								local bB = (
									not bs
									and (
										bA:IsA("RemoteEvent")
										or bA:IsA("RemoteFunction")
										or bA:IsA("UnreliableRemoteEvent")
									)
								) or (bs and bA:IsA(bs))
								if bB and _slw(bA.Name) == bz then
									bq[bt] = bA
									return bA
								end
							end
							return nil
						end
						function bc.getRequestLocationRemote()
							return bc.findRemote("RequestLocationData")
						end
						function bc.getTurnInRemote()
							return bc.findRemote("TurnIn")
						end
						function bc.listAllRemotes()
							local br = {}
							if not aV then
								return br
							end
							for _, bs in _ip(aV:GetDescendants()) do
								if
									bs:IsA("RemoteEvent")
									or bs:IsA("RemoteFunction")
									or bs:IsA("UnreliableRemoteEvent")
								then
									_tin(
										br,
										{ name = bs.Name, className = bs.ClassName, path = bs:GetFullName(), instance = bs }
									)
								end
							end
							return br
						end
						function bc.fireServerSafe(br, ...)
							if _tf(br) ~= "Instance" then
								return _F, "invalid remote"
							end
							if br:IsA("RemoteEvent") or br:IsA("UnreliableRemoteEvent") then
								return aO("FireServer:" .. br.Name, br.FireServer, br, ...)
							end
							return _F, "not a RemoteEvent"
						end
						function bc.invokeServerSafe(br, ...)
							if _tf(br) ~= "Instance" or not br:IsA("RemoteFunction") then
								return _F, "not a RemoteFunction"
							end
							return aO("InvokeServer:" .. br.Name, br.InvokeServer, br, ...)
						end
						function bc.firePacket(br, ...)
							local bs = bc.getPacketRemote()
							if not bs then
								return _F
							end
							return bc.fireServerSafe(bs, br, ...)
						end
						function bc.firePacketBuffer(br)
							local bs = bc.getPacketRemote()
							if not bs or type(br) ~= "string" then
								return _F
							end
							if type(buffer) == "table" and type(buffer.fromstring) == "function" then
								local bt, bu = _pc(buffer.fromstring, br)
								if bt and bu then
									return bc.fireServerSafe(bs, bu)
								end
							end
							return _F
						end
						function bc.fireUnreliable(...)
							local br = bc.getUnreliableRemote()
							if not br then
								return _F
							end
							return bc.fireServerSafe(br, ...)
						end
						function bc.fireToolMouse(br)
							local bs = bc.getPacketRemote()
							if bs then
								bc.fireServerSafe(bs, "Tool_Mouse", "Down", _V3.zero)
								local bt = _tn(br) or 0
								if bt > 0 then
									_tkd(bt, function()
										if bs.Parent then
											_pc(bs.FireServer, bs, "Tool_Mouse", "Up", _V3.zero)
										end
									end)
								else
									task.defer(function()
										if bs.Parent then
											_pc(bs.FireServer, bs, "Tool_Mouse", "Up", _V3.zero)
										end
									end)
								end
								return _T
							end
							if a2 then
								aO("VirtualToolMouse", function()
									a2:CaptureController()
									a2:Button1Down(_v2(0, 0))
									_tkw(0.02)
									a2:Button1Up(_v2(0, 0))
								end)
								return _T
							end
							return _F
						end
						function bc.fireCritical()
							return bc.firePacketBuffer("'!aRAJP8/ jEIA/*sAETKJmJPAVEGP$")
						end
						function bc.fireQuickPacket6J()
							local br = bc.getPacketRemote()
							if not br then
								return _F
							end
							return bc.fireServerSafe(br, "6J")
						end
						function bc.fireTwoStepSequence(br, bs, bt, bu)
							local bz = br or bc.getPacketRemote()
							if not bz then
								return _F
							end
							local bA = bc.fireServerSafe(bz, bs)
							_tkw(_tn(bu) or 0.2)
							local bB = bc.fireServerSafe(bz, bt)
							return bA and bB
						end
						function bc.getCharacter(br)
							local p = br or a3
							return p and p.Character or nil
						end
						function bc.getRoot(br)
							local c = br or bc.getCharacter()
							if not c then
								return nil
							end
							return c:FindFirstChild("HumanoidRootPart") or c:FindFirstChildWhichIsA("BasePart")
						end
						function bc.getHumanoid(br)
							local c = br or bc.getCharacter()
							if not c then
								return nil
							end
							return c:FindFirstChildOfClass("Humanoid")
						end
						function bc.getAnimator(br)
							local bs = bc.getHumanoid(br)
							return bs and bs:FindFirstChildOfClass("Animator") or nil
						end
						function bc.getAttributeSafe(br, bs)
							if _tf(br) ~= "Instance" or type(bs) ~= "string" then
								return nil
							end
							local ok, bt = _pc(br.GetAttribute, br, bs)
							if ok and bt ~= nil and bt ~= "" then
								return _ts(bt)
							end
							return nil
						end
						function bc.getRawAttribute(br, bs)
							if _tf(br) ~= "Instance" or type(bs) ~= "string" then
								return nil
							end
							local ok, bt = _pc(br.GetAttribute, br, bs)
							if ok then
								return bt
							end
							return nil
						end
						function bc.inspectAttributes(br, bs)
							local bt = {}
							if _tf(br) ~= "Instance" then
								return bt
							end
							local ok, bu = _pc(br.GetAttributes, br)
							if not ok or type(bu) ~= "table" then
								return bt
							end
							for k, v in _pr(bu) do
								_tin(bt, _ts(k) .. "=" .. _ts(v):sub(1, 40))
							end
							table.sort(bt)
							local bz = _tn(bs) or 12
							while #bt > bz do
								_trm(bt)
							end
							return bt
						end
						function bc.inspectChildrenValues(br)
							local bs = {}
							if _tf(br) ~= "Instance" then
								return bs
							end
							for _, bt in _ip(br:GetChildren()) do
								if bt:IsA("ValueBase") then
									local bu, bz = _pc(function()
										return bt.Value
									end)
									if bu then
										_tin(bs, bt.Name .. "=" .. _ts(bz))
									end
								end
							end
							return bs
						end
						function bc.getInstancePath(br, bs)
							local bt = {}
							local bu = br
							while bu and bu ~= bs do
								_tin(bt, 1, bu.Name .. ":" .. bu.ClassName)
								bu = bu.Parent
							end
							return _tcc(bt, "/")
						end
						function bc.getNpcId(br)
							if _tf(br) ~= "Instance" then
								return nil
							end
							return bc.getAttributeSafe(br, "kufla")
								or bc.getAttributeSafe(br, "npcId")
								or bc.getAttributeSafe(br, "NpcName")
						end
						function bc.getEntityLabel(br)
							if _tf(br) ~= "Instance" then
								return ""
							end
							return bc.getAttributeSafe(br, "HollowType")
								or bc.getAttributeSafe(br, "HollowSpawnPreset")
								or bc.getAttributeSafe(br, "GenericHollowSpawn")
								or bc.getAttributeSafe(br, "NpcName")
								or bc.getAttributeSafe(br, "CharacterName")
								or br.Name
						end
						function bc.getPlayerStats(br)
							local p = br or a3
							if not p then
								return {}
							end
							local bs = p.Character
							local bt = bc.getHumanoid(bs)
							return {
								Name = p.Name,
								DisplayName = p.DisplayName,
								CharacterName = bc.getAttributeSafe(p, "CharacterName") or p.Name,
								Rank = bc.getAttributeSafe(p, "Rank") or "?",
								RankExperience = bc.getRawAttribute(p, "RankExperience") or 0,
								Prestige = bc.getRawAttribute(p, "Prestige") or 0,
								KillStreak = bc.getRawAttribute(p, "KillStreak") or 0,
								Division = bc.getAttributeSafe(p, "Division") or "None",
								Team = bc.getAttributeSafe(p, "Team") or (p.Team and p.Team.Name) or "None",
								SubRace = bc.getAttributeSafe(p, "SubRace") or "None",
								ZanpakutoState = bc.getAttributeSafe(p, "ZanpakutoState") or "None",
								InMission = bc.getRawAttribute(p, "InMission") == _T
									or bc.getRawAttribute(bs, "InMission") == _T,
								MissionExperience = bc.getRawAttribute(p, "MissionExperience") or 0,
								RaidLevel = bc.getRawAttribute(p, "RaidLevel") or 0,
								RaidKills = bc.getRawAttribute(p, "RaidKills") or 0,
								RaidLosses = bc.getRawAttribute(p, "RaidLosses") or 0,
								RaidStreak = bc.getRawAttribute(p, "RaidStreak") or 0,
								RaidExperience = bc.getRawAttribute(p, "RaidExperience") or 0,
								BaseMaxHealth = bc.getRawAttribute(p, "BaseMaxHealth") or (bt and bt.MaxHealth) or 100,
								Health = bt and bt.Health or 0,
								MaxHealth = bt and bt.MaxHealth or 100,
							}
						end
						function bc.getWorldFolder()
							return workspace:FindFirstChild("World")
						end
						function bc.getEntitiesFolder()
							local br = bc.getWorldFolder()
							return (br and br:FindFirstChild("Entities"))
								or workspace:FindFirstChild("Entities")
								or workspace:FindFirstChild("Mobs")
								or workspace:FindFirstChild("Enemies")
						end
						function bc.getDialogFolder()
							local br = bc.getWorldFolder()
							return (br and br:FindFirstChild("Dialog")) or workspace:FindFirstChild("NPCs")
						end
						function bc.getTemptationDoor()
							local br = bc.getDialogFolder()
							if not br then
								return nil
							end
							return br:FindFirstChild("TemptationModel")
						end
						function bc.isGunDevilSpawned()
							local br = bc.getEntitiesFolder()
							if not br then
								return _F, nil
							end
							local gd = br:FindFirstChild("Gun Devil")
							return gd ~= nil, gd
						end
						function bc.resolveEntityByName(br)
							if type(br) ~= "string" or br == "" or br == "-- none --" then
								return nil
							end
							local bs = bc.getEntitiesFolder()
							if bs then
								local bt = bs:FindFirstChild(br)
								if bt then
									return bt
								end
								if aU then
									for _, bu in _ip(aU:GetPlayers()) do
										if bu.Name == br and bu.Character then
											local bz = bs:FindFirstChild(bu.Character.Name)
											if bz then
												return bz
											end
											return bu.Character
										end
									end
								end
							end
							return nil
						end
						function bc.scanDialogNPCs()
							local br = {}
							local bs = bc.getDialogFolder()
							if not bs then
								return br
							end
							for _, bt in _ip(bs:GetChildren()) do
								if bt:IsA("Model") or bt:IsA("BasePart") then
									_tin(br, { instance = bt, name = bt.Name, npcId = bc.getNpcId(bt) })
								end
							end
							return br
						end
						function bc.findContractTarget(br)
							if type(br) ~= "string" or br == "" then
								return nil
							end
							local bs = bc.getDialogFolder()
							if bs then
								local bt = bs:FindFirstChild(br, _T)
								if bt and (bt:IsA("Model") or bt:IsA("BasePart")) then
									return bt
								end
							end
							for _, bt in _ip(workspace:GetDescendants()) do
								if bt.Name == br and (bt:IsA("Model") or bt:IsA("BasePart")) then
									return bt
								end
							end
							return nil
						end
						function bc.findNearestInList(br, bs)
							local bt = bc.getRoot()
							if not bt or type(br) ~= "table" then
								return nil, math.huge
							end
							local bu = _tn(bs) or math.huge
							local bz, bA = nil, bu
							for _, bB in _ip(br) do
								if _tf(bB) == "Instance" and bB.Parent then
									local bC = bB:IsA("BasePart") and bB
										or bB:FindFirstChild("HumanoidRootPart")
										or bB:FindFirstChildWhichIsA("BasePart", _T)
									if bC then
										local d = (bt.Position - bC.Position).Magnitude
										if d < bA then
											bA = d
											bz = bB
										end
									end
								end
							end
							return bz, bA
						end
						function bc.formatTargetRelation(br)
							if not br then
								return "unknown"
							end
							local bs = bc.getCharacter()
							if br == a3 or br == bs then
								return "me"
							end
							if aU and _tf(br) == "Instance" and aU:GetPlayerFromCharacter(br) then
								return "a player"
							end
							return _ts(br.Name)
						end
						function bc.sortMobNames(a, b)
							if a == "Any (Closest)" then
								return _T
							elseif b == "Any (Closest)" then
								return _F
							end
							return _ts(a) < _ts(b)
						end
						function bc.fireProximityPromptSafe(br)
							if _tf(br) ~= "Instance" then
								return _F
							end
							local bs = br:IsA("ProximityPrompt") and br
								or br:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not bs then
								return _F
							end
							if type(bf.fireproximityprompt) == "function" then
								local ok = _pc(bf.fireproximityprompt, bs)
								if ok then
									return _T
								end
							end
							local bt = bs.HoldDuration
							_pc(function()
								bs.HoldDuration = 0
								bs:InputHoldBegin()
								_tkw(0.05)
								bs:InputHoldEnd()
								bs.HoldDuration = bt
							end)
							return _T
						end
						function bc.fireTouchInterestSafe(br)
							local bs = bc.getRoot()
							if not bs or _tf(br) ~= "Instance" then
								return _F
							end
							local bt = br:IsA("BasePart") and br or br:FindFirstChildWhichIsA("BasePart", _T)
							if not bt or type(bf.firetouchinterest) ~= "function" then
								return _F
							end
							_pc(bf.firetouchinterest, bs, bt, 0)
							_tkw()
							_pc(bf.firetouchinterest, bs, bt, 1)
							return _T
						end
						function bc.fireClickDetectorSafe(br)
							if _tf(br) ~= "Instance" then
								return _F
							end
							local cd = br:IsA("ClickDetector") and br or br:FindFirstChildWhichIsA("ClickDetector", _T)
							if not cd or type(bf.fireclickdetector) ~= "function" then
								return _F
							end
							return _pc(bf.fireclickdetector, cd)
						end
						function bc.interactTarget(br)
							if bc.fireProximityPromptSafe(br) then
								return _T
							end
							if bc.fireClickDetectorSafe(br) then
								return _T
							end
							return bc.fireTouchInterestSafe(br)
						end
					end
					do
						local bq = S.Hooks
						bq.Originals = bq.Originals or {}
						bq.Installed = bq.Installed or {}
						bq.SendHooks = bq.SendHooks or {}
						bq.BlockedRemotes = bq.BlockedRemotes or {}
						bq.TrafficLog = bq.TrafficLog or {}
						bq.DisabledConnections = bq.DisabledConnections or {}
						bq.TrackedEntities = bq.TrackedEntities or {}
						bq.KickBlockedCount = bq.KickBlockedCount or 0
						bq.GunDevilNotified = bq.GunDevilNotified or _F
						bq.LastGunDevilScan = bq.LastGunDevilScan or 0
						bq.HealthTracker = bq.HealthTracker or { Alive = _T, Health = 100, MaxHealth = 100 }
						bq.NamecallActive = bq.NamecallActive or _F
						bd.State = bq
						function bd.addSendHook(id, fn)
							if type(id) ~= "string" or type(fn) ~= "function" then
								return _F
							end
							bq.SendHooks[id] = fn
							return _T
						end
						function bd.removeSendHook(id)
							if type(id) ~= "string" then
								return _F
							end
							bq.SendHooks[id] = nil
							return _T
						end
						function bd.setRemoteBlocked(br, bs)
							if type(br) ~= "string" then
								return
							end
							bq.BlockedRemotes[_slw(br)] = bs and _T or nil
						end
						function bd.getTrafficLog()
							return bq.TrafficLog
						end
						function bd.clearTrafficLog()
							table.clear(bq.TrafficLog)
						end
						function bd.installNamecallHook()
							if bq.Installed.Namecall then
								return _T
							end
							if type(bf.hookmetamethod) ~= "function" or type(bf.getnamecallmethod) ~= "function" then
								return _F, "Executor missing hookmetamethod/getnamecallmethod"
							end
							bq.NamecallActive = _T
							local br = nil
							local bs = bf.newcclosure(function(self, ...)
								if bq.NamecallActive and _tf(self) == "Instance" then
									local bt, bu = _pc(bf.getnamecallmethod)
									local bz = bt and _ts(bu or "") or ""
									local bA = _slw(bz)
									if aP("AntiKick", _F) and self == a3 and not bf.checkcaller() then
										if bA == "kick" then
											bq.KickBlockedCount += 1
											task.defer(function()
												bf.notify(
													"Anti Kick",
													"Blocked a kick (" .. _ts(bq.KickBlockedCount) .. ")",
													3,
													"Info"
												)
											end)
											return nil
										end
									end
									if (bA == "fireserver" or bA == "invokeserver") and not bf.checkcaller() then
										local bB = self.Name
										if bq.BlockedRemotes[_slw(bB)] then
											return nil
										end
										if aP("NetSpy", _F) then
											_tin(
												bq.TrafficLog,
												{ t = bf.now(), remote = bB, method = bz, args = table.pack(...) }
											)
											if #bq.TrafficLog > 120 then
												_trm(bq.TrafficLog, 1)
											end
										end
										for _, bC in _pr(bq.SendHooks) do
											if type(bC) == "function" then
												local bD, bE = _pc(bC, self, bz, ...)
												if bD and bE == _F then
													return nil
												end
											end
										end
									end
								end
								if br then
									return br(self, ...)
								end
								return nil
							end)
							local bt, bu = _pc(bf.hookmetamethod, game, "__namecall", bs)
							if not bt or type(bu) ~= "function" then
								bq.NamecallActive = _F
								return _F, _ts(bu)
							end
							br = bu
							bq.Originals.Namecall = bu
							bq.Installed.Namecall = _T
							return _T
						end
						function bd.disableIdleConnections()
							if not a3 or not a3.Idled or type(bf.getconnections) ~= "function" then
								return 0
							end
							local br = 0
							local bs, bt = _pc(bf.getconnections, a3.Idled)
							if bs and type(bt) == "table" then
								for _, bu in _ip(bt) do
									if bu and type(bu.Disable) == "function" then
										local bz = _pc(bu.Disable, bu)
										if bz then
											_tin(bq.DisabledConnections, bu)
											br += 1
										end
									end
								end
							end
							return br
						end
						function bd.restoreDisabledConnections()
							for _, br in _ip(bq.DisabledConnections) do
								if br and type(br.Enable) == "function" then
									_pc(br.Enable, br)
								end
							end
							table.clear(bq.DisabledConnections)
						end
						function bd.scanGCTables(br)
							local bs = {}
							if type(br) ~= "function" then
								return bs
							end
							if type(bf.filtergc) == "function" then
								local bt, bu = _pc(bf.filtergc, "table", {})
								if bt and type(bu) == "table" then
									for _, bz in _ip(bu) do
										if type(bz) == "table" and br(bz) then
											_tin(bs, bz)
										end
									end
									return bs
								end
							end
							if type(bf.getgc) == "function" then
								local bt, bu = _pc(bf.getgc, _T)
								if bt and type(bu) == "table" then
									for _, bz in _ip(bu) do
										if type(bz) == "table" and br(bz) then
											_tin(bs, bz)
										end
									end
								end
							end
							return bs
						end
						function bd.scanGCFunctions(br)
							local bs = {}
							if type(br) ~= "string" then
								return bs
							end
							if type(bf.getgc) ~= "function" or type(bf.getconstants) ~= "function" then
								return bs
							end
							local bt, bu = _pc(bf.getgc, _F)
							if not bt or type(bu) ~= "table" then
								return bs
							end
							for _, fn in _ip(bu) do
								if type(fn) == "function" and bf.islclosure(fn) then
									local bz, bA = _pc(bf.getconstants, fn)
									if bz and type(bA) == "table" then
										for _, c in _pr(bA) do
											if c == br then
												_tin(bs, fn)
												break
											end
										end
									end
								end
							end
							return bs
						end
						function bd.setFallingDownEnabled(br)
							local bs = bc.getHumanoid()
							if bs then
								_pc(bs.SetStateEnabled, bs, Enum.HumanoidStateType.FallingDown, br == _T)
								return _T
							end
							return _F
						end
						function bd.isRootNetworkOwned()
							local br = bc.getRoot()
							if not br or type(bf.gethiddenproperty) ~= "function" or not a3 then
								return _F
							end
							local bs, bt = _pc(bf.gethiddenproperty, br, "NetworkOwnerV3")
							local bu, bz = _pc(bf.gethiddenproperty, a3, "NetworkOwnerV3")
							if bs and bu and bt ~= nil then
								return bt == bz
							end
							return _F
						end
						function bd.watchWorldEntities(br)
							aQ("Mod01_EntityWatcher")
							local bs = bc.getEntitiesFolder()
							if not bs then
								return nil
							end
							for _, bt in _ip(bs:GetChildren()) do
								local bu = bt:FindFirstChild("HumanoidRootPart")
								if bu then
									bq.TrackedEntities[bt] = bu
									if type(br) == "function" then
										aO("EntityInit", br, bu, bt)
									end
								end
							end
							local bt = bs.DescendantAdded:Connect(function(bu)
								if bu.Name == "HumanoidRootPart" and bu:IsA("BasePart") then
									local bz = bu.Parent
									if bz then
										bq.TrackedEntities[bz] = bu
										if type(br) == "function" then
											aO("EntityAdded", br, bu, bz)
										end
									end
								end
							end)
							return bo("Mod01_EntityWatcher", bt)
						end
						function bd.bindLocalCharacterLifecycle()
							aQ("Mod01_CharAdded")
							aQ("Mod01_HumHealth")
							if not a3 then
								return
							end
							local function br(bs)
								if not bs then
									return
								end
								_tks(function()
									local bt = bs:FindFirstChildOfClass("Humanoid") or bs:WaitForChild("Humanoid", 5)
									if not bt then
										return
									end
									if aP("NoFallDown", _F) then
										_pc(bt.SetStateEnabled, bt, Enum.HumanoidStateType.FallingDown, _F)
									end
									local bu = workspace.CurrentCamera
									if bu and not aM.Spectating and not aM.FreeCam then
										_tkw(0.25)
										if bt.Parent and workspace.CurrentCamera then
											workspace.CurrentCamera.CameraSubject = bt
										end
									end
									local function bz(hp)
										bq.HealthTracker.Alive = hp > 0
										bq.HealthTracker.Health = hp
										bq.HealthTracker.MaxHealth = bt.MaxHealth
									end
									bz(bt.Health)
									bo("Mod01_HumHealth", bt.HealthChanged:Connect(bz))
								end)
							end
							if a3.Character then
								br(a3.Character)
							end
							bo("Mod01_CharAdded", a3.CharacterAdded:Connect(br))
						end
						function bd.uninstallAll()
							bq.NamecallActive = _F
							bd.restoreDisabledConnections()
							table.clear(bq.SendHooks)
							table.clear(bq.BlockedRemotes)
							table.clear(bq.TrackedEntities)
						end
					end
					do
						function be.moveRootTo(bq, br)
							local bs = bc.getRoot()
							if not bs or _tf(bq) ~= "CFrame" then
								return _F
							end
							local bt = br and "Instant" or aP("TweenMode", "Instant")
							if bt == "Tween" and a1 then
								local bu = _mx(_tn(aP("TweenSpeed", 120)) or 120, 15)
								local bz = (bs.Position - bq.Position).Magnitude
								local bA = _mx(0.05, bz / bu)
								local tw = a1:Create(bs, _tw(bA, Enum.EasingStyle.Linear), { CFrame = bq })
								tw:Play()
							else
								bs.CFrame = bq
							end
							bs.AssemblyLinearVelocity = _V3.zero
							return _T
						end
						function be.teleportToPartOffset(bq, br, bs, bt)
							local bu = bc.getRoot()
							if not bu or _tf(bq) ~= "Instance" or not bq.Parent then
								return _F
							end
							local bz = bq:IsA("BasePart") and bq or bq:FindFirstChildWhichIsA("BasePart", _T)
							if not bz then
								return _F
							end
							bu.CFrame = _cf(bz.Position) * _cf(br or 0, bs or 0, bt or 3)
							bu.AssemblyLinearVelocity = _V3.zero
							return _T
						end
						function be.teleportToYakuzaHQ()
							local cf = aS["Yakuza HQ"] or _cf(-1134, 6, -995)
							return be.moveRootTo(cf * _cf(0, 0, 4), _T)
						end
						function be.teleportToTemptationDoor()
							local bq = bc.getTemptationDoor()
							local br = bq and bq:FindFirstChildWhichIsA("BasePart", _T)
							if br then
								be.moveRootTo(_cf(br.Position) * _cf(0, 0, 4), _T)
								bf.notify("Devil Hunter", "TP'd to Temptation Door", 2, "Success")
								return _T
							end
							bf.notify("Devil Hunter", "No Temptation Door found", 2, "Info")
							return _F
						end
						function be.teleportToContract(bq)
							local br = bq or aP("SelectedNPC", aT[1])
							local bs = bc.findContractTarget(br)
							if bs then
								local bt = bs:IsA("BasePart") and bs or bs:FindFirstChildWhichIsA("BasePart", _T)
								if bt then
									be.moveRootTo(bt.CFrame * _cf(0, 0, 4), _T)
									return _T
								end
							end
							bf.notify("Contracts", "Not found: " .. _ts(br), 2, "Error")
							return _F
						end
						function be.saveCurrentSpot()
							local bq = bc.getRoot()
							if not bq then
								return nil
							end
							aM.SavedSpot = bq.CFrame
							bf.notify(
								"Spot",
								_sf("Saved: %.0f, %.0f, %.0f", bq.Position.X, bq.Position.Y, bq.Position.Z),
								2,
								"Success"
							)
							return aM.SavedSpot
						end
						function be.toObjectSpaceSafe(bq, br)
							if _tf(bq) ~= "Instance" or not bq:IsA("BasePart") then
								return _V3.zero
							end
							if _tf(br) == "Instance" and br:IsA("BasePart") then
								return br.CFrame:PointToObjectSpace(bq.Position)
							end
							return bq.Position
						end
						function be.setCharacterScale(bq)
							local br = bc.getCharacter()
							if not br then
								return _F, "no character"
							end
							local s = _mc(_tn(bq) or 1, 0.3, 5)
							local bs = _F
							for _, bt in _ip({ "BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale" }) do
								local bu = br:FindFirstChild(bt)
								if bu and bu:IsA("NumberValue") then
									bu.Value = s
									bs = _T
								end
							end
							if not bs then
								return _F, "no scale (R6 avatar)"
							end
							return _T
						end
						function be.setBigHead(bq)
							local br = bc.getCharacter()
							if not br then
								return _F, "no character"
							end
							local bs = br:FindFirstChild("HeadScale")
							if bs and bs:IsA("NumberValue") then
								bs.Value = (bq ~= _F) and 3 or 1
								return _T
							end
							return _F, "no head scale (R6 avatar)"
						end
						function be.setRagdoll(bq)
							aM.Ragdoll = bq == _T
							if not aM.Ragdoll then
								local br = bc.getHumanoid()
								if br then
									br.PlatformStand = _F
								end
							end
						end
						function be.launchUpward()
							local bq = bc.getRoot()
							if not bq then
								return _F
							end
							bq.AssemblyLinearVelocity = _vn(math.random(-30, 30), 1400, math.random(-30, 30))
							return _T
						end
						function be.voidResetCharacter()
							local bq = bc.getCharacter()
							local br = bc.getHumanoid(bq)
							local bs = bc.getRoot(bq)
							if bq and br and bs then
								br.Health = 0
								bq:PivotTo(
									_cf(bs.Position.X, (workspace.FallenPartsDestroyHeight or -500) - 50, bs.Position.Z)
								)
								return _T
							end
							return _F
						end
						function be.pinPartToCFrame(bq, br)
							aQ("Mod01_AnchorPart")
							if _tf(bq) ~= "Instance" or not bq:IsA("BasePart") or _tf(br) ~= "CFrame" then
								return nil
							end
							local bs = nil
							bs = aW.Heartbeat:Connect(function()
								if not bq or not bq.Parent then
									if bs then
										bs:Disconnect()
									end
									return
								end
								bq.AssemblyLinearVelocity = _V3.zero
								bq.AssemblyAngularVelocity = _V3.zero
								bq.CFrame = br
							end)
							return bo("Mod01_AnchorPart", bs)
						end
						function be.checkAutoTPSafe()
							local bq = bc.getHumanoid()
							local br = bc.getRoot()
							if not bq or not br or bq.Health <= 0 or bq.MaxHealth <= 0 then
								return _F
							end
							local bs = _tn(aP("RetreatHP", 25)) or 25
							local bt = (bq.Health / bq.MaxHealth) * 100
							if bt <= bs then
								if aM.SavedSpot then
									br.CFrame = aM.SavedSpot
								else
									br.CFrame = br.CFrame + _vn(0, _tn(aP("SafeModeHeight", 60)) or 60, 0)
								end
								br.AssemblyLinearVelocity = _V3.zero
								return _T
							end
							return _F
						end
					end
					do
						bk.Servers = bk.Servers or {}
						bk.ServerLabels = bk.ServerLabels or {}
						bk.SelectedJobId = bk.SelectedJobId or nil
						bk.SortKey = bk.SortKey or "playing"
						bk.SortDesc = bk.SortDesc == _T
						function bk.compareServers(a, b)
							local bq = bk.SortKey or "playing"
							local va = a[bq]
							local vb = b[bq]
							local na = _tn(va)
							local nb = _tn(vb)
							local br, bs
							if na and nb then
								br, bs = na, nb
							else
								br = _ts(va or "")
								bs = _ts(vb or "")
							end
							if bk.SortDesc then
								return br > bs
							end
							return br < bs
						end
						function bk.fetchServers(bq)
							local br = bq or aP("HopTo", "Random")
							local bs = (br == "Fullest") and "Desc" or "Asc"
							local bt = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								bs
							)
							local ok, bu = bf.httpGetJson(bt)
							if not ok or type(bu) ~= "table" or type(bu.data) ~= "table" then
								return {}
							end
							local bz = {}
							local bA = _tn(aP("MinPlayers", 1)) or 1
							for _, bB in _ip(bu.data) do
								local bC = _tn(bB.playing) or 0
								local bD = _tn(bB.maxPlayers) or 100
								if bB.id and bB.id ~= game.JobId and bC < bD and bC >= bA then
									_tin(
										bz,
										{
											id = bB.id,
											playing = bC,
											maxPlayers = bD,
											ping = _tn(bB.ping) or 999,
											fps = _tn(bB.fps) or 60,
										}
									)
								end
							end
							if br == "Lowest Ping" then
								bk.SortKey = "ping"
								bk.SortDesc = _F
								table.sort(bz, bk.compareServers)
							elseif br == "Smallest" then
								bk.SortKey = "playing"
								bk.SortDesc = _F
								table.sort(bz, bk.compareServers)
							elseif br == "Fullest" then
								bk.SortKey = "playing"
								bk.SortDesc = _T
								table.sort(bz, bk.compareServers)
							end
							bk.Servers = bz
							local bB = {}
							for bC, bD in _ip(bz) do
								local bE = _sf(
									"#%d  %d/%d players  %dms | %s",
									bC,
									bD.playing,
									bD.maxPlayers,
									bD.ping,
									_ssb(bD.id, 1, 8)
								)
								_tin(bB, bE)
							end
							bk.ServerLabels = bB
							return bz, bB
						end
						function bk.pickByLabel(bq)
							if type(bq) ~= "string" then
								return nil
							end
							for br, bs in _ip(bk.ServerLabels) do
								if bs == bq and bk.Servers[br] then
									bk.SelectedJobId = bk.Servers[br].id
									return bk.SelectedJobId
								end
							end
							return nil
						end
						function bk.joinJobId(bq)
							local br = bq or bk.SelectedJobId
							if not br or br == "" then
								bf.notify("Servers", "Pick a server first", 2, "Info")
								return _F
							end
							if not aZ or not a3 then
								return _F
							end
							return aO("JoinServer", aZ.TeleportToPlaceInstance, aZ, game.PlaceId, br, a3)
						end
						function bk.hop(bq)
							local br = bk.fetchServers(bq)
							if #br == 0 then
								bf.notify("Server Hop", "No other server found, rejoining", 3, "Info")
								return bk.rejoin()
							end
							local bs = bq or aP("HopTo", "Random")
							local bt = (bs == "Random") and br[math.random(1, #br)] or br[1]
							if bt and bt.id then
								return bk.joinJobId(bt.id)
							end
							return _F
						end
						function bk.rejoin()
							if not aZ or not a3 then
								return _F
							end
							return aO("RejoinServer", aZ.TeleportToPlaceInstance, aZ, game.PlaceId, game.JobId, a3)
						end
						function bk.copyServerLink()
							local bq = _sf(
								"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
								game.PlaceId,
								_ts(game.JobId)
							)
							return bf.copyToClipboard(bq, "Server Link")
						end
						function bk.copyJobId()
							return bf.copyToClipboard(_ts(game.JobId), "Server")
						end
						function bk.saveRejoinSpot(cf)
							local bq = cf or aM.SavedSpot
							if not bq then
								local br = bc.getRoot()
								bq = br and br.CFrame
							end
							if not bq then
								return _F
							end
							local br = "KatalystHub/" .. aR
							bf.ensureFolder(br)
							return bf.writeJsonFile(
								br .. "/rejoin_spot.json",
								{ placeId = game.PlaceId, pos = { bq.Position.X, bq.Position.Y, bq.Position.Z } }
							)
						end
						function bk.setupQueueOnTeleport(bq)
							if type(bf.queue_on_teleport) ~= "function" then
								return _F
							end
							if type(bq) == "string" and #bq > 0 then
								return _pc(bf.queue_on_teleport, bq)
							end
							return _F
						end
						function bk.installAutoRejoin()
							aQ("Mod01_GuiErrorRejoin")
							aQ("Mod01_TeleportInit")
							local bq = bf.getServiceSafe("GuiService")
							if bq and bq.ErrorMessageChanged then
								local br, bs = _pc(function()
									return bq.ErrorMessageChanged:Connect(function(bt)
										if not aP("AutoRejoin", _F) then
											return
										end
										if type(bt) == "string" and #bt > 0 then
											bk.saveRejoinSpot()
											_tkd(1.2, function()
												if aP("AutoRejoin", _F) then
													bk.rejoin()
												end
											end)
										end
									end)
								end)
								if br and bs then
									bo("Mod01_GuiErrorRejoin", bs)
								end
							end
						end
						function bk.getGameInfo()
							local bq = {
								PlaceId = game.PlaceId,
								JobId = game.JobId,
								PlayerCount = aU and #aU:GetPlayers() or 0,
								MaxPlayers = aU and aU.MaxPlayers or 0,
								ServerAgeSeconds = _mf(workspace.DistributedGameTime or 0),
								GameName = "Devil Hunter",
							}
							local br = bf.getServiceSafe("MarketplaceService")
							if br then
								local bs, bt = _pc(br.GetProductInfo, br, game.PlaceId)
								if bs and type(bt) == "table" and type(bt.Name) == "string" then
									bq.GameName = bt.Name
								end
							end
							return bq
						end
						function bk.installChatCommands()
							aQ("Mod01_ChatCommands")
							if not a3 or not a3.Chatted then
								return nil
							end
							local bq, br = _pc(function()
								return a3.Chatted:Connect(function(bs)
									if type(bs) ~= "string" or bs:sub(1, 1) ~= "!" then
										return
									end
									local bt, bu = bs:match("^!(%S+)%s*(.*)$")
									if not bt then
										return
									end
									bt = _slw(bt)
									if bt == "rejoin" or bt == "rj" then
										bk.rejoin()
									elseif bt == "hop" then
										bk.hop()
									elseif bt == "yakuza" then
										be.teleportToYakuzaHQ()
									elseif bt == "temptation" or bt == "door" then
										be.teleportToTemptationDoor()
									elseif bt == "spot" then
										be.saveCurrentSpot()
									elseif bt == "tp" and bu ~= "" and aI.findPlayerByName then
										local bz = aI.findPlayerByName(bu)
										local r = bz and bc.getRoot(bz.Character)
										if r then
											be.moveRootTo(r.CFrame * _cf(0, 0, 4), _T)
										end
									elseif bt == "info" then
										local bz = bc.getPlayerStats()
										bf.notify(
											"Devil Hunter",
											_sf(
												"%s | Rank: %s | Div: %s | Prestige: %s",
												bz.CharacterName,
												bz.Rank,
												bz.Division,
												_ts(bz.Prestige)
											),
											4,
											"Info"
										)
									end
								end)
							end)
							if bq and br then
								return bo("Mod01_ChatCommands", br)
							end
							return nil
						end
					end
					do
						local bq = bf.getServiceSafe("TextService")
						bl.Registry = bl.Registry or {}
						bl.Glows = bl.Glows or {}
						bl.AccentWorn = bl.AccentWorn or {}
						bl.Presets = bl.Presets or {}
						bl.PresetNames = bl.PresetNames or {}
						bl.Refreshers = bl.Refreshers or {}
						bl.Theme = bl.Theme
							or {
								Accent = _cr(0, 210, 255),
								Element = _cr(28, 30, 38),
								Hover = _cr(38, 42, 54),
								Check = _cr(255, 255, 255),
								Divider = _cr(52, 56, 70),
								TextBright = _cr(245, 247, 255),
								SubText = _cr(165, 170, 185),
								Panel = _cr(20, 22, 28),
							}
						bl.Opacity = bl.Opacity or { Window = 0.95, Card = 0.92 }
						bl.Glow = bl.Glow or { Window = _T, Element = _T }
						function bl.createInstance(br, bs, bt, bu)
							local bz = _iw(br)
							local bA = nil
							if type(bs) == "table" then
								for k, v in _pr(bs) do
									if k == "Parent" then
										bA = v
									elseif k ~= "Theme" then
										_pc(function()
											bz[k] = v
										end)
									end
								end
								if type(bs.Theme) == "table" then
									bl.bindThemeRegistry(bz, bs.Theme)
								end
							end
							if type(bt) == "table" then
								for _, bB in _ip(bt) do
									if _tf(bB) == "Instance" then
										bB.Parent = bz
									end
								end
							end
							if type(bu) == "table" then
								_tin(bu, bz)
							end
							if bA then
								bz.Parent = bA
							end
							return bz
						end
						function bl.bindThemeRegistry(br, bs)
							if _tf(br) ~= "Instance" or type(bs) ~= "table" then
								return br
							end
							bl.Registry[br] = bs
							for bt, bu in _pr(bs) do
								local bz = bl.Theme[bu]
								if bz ~= nil then
									_pc(function()
										br[bt] = bz
									end)
								end
							end
							return br
						end
						function bl.loadThemePresets(br)
							if type(br) ~= "table" then
								return
							end
							for bs, bt in _pr(br) do
								if type(bt) == "table" then
									local bu = {}
									for bz, bA in _pr(bt) do
										if _tf(bA) == "Color3" then
											bu[bz] = bA
										elseif type(bA) == "table" and bA[1] and bA[2] and bA[3] then
											bu[bz] = _cn(bA[1], bA[2], bA[3])
										end
									end
									bl.Presets[bs] = bu
									if not _tfd(bl.PresetNames, bs) then
										_tin(bl.PresetNames, bs)
									end
								end
							end
						end
						function bl.applyTheme(br)
							local bs = nil
							if type(br) == "string" then
								bl.ThemeName = br
								bs = bl.Presets[br]
							elseif type(br) == "table" then
								bs = br
							end
							if type(bs) ~= "table" then
								return _F
							end
							for k, v in _pr(bs) do
								bl.Theme[k] = v
							end
							for bt, bu in _pr(bl.Registry) do
								if bt and bt.Parent then
									for bz, bA in _pr(bu) do
										if bl.Theme[bA] ~= nil then
											_pc(function()
												bt[bz] = bl.Theme[bA]
											end)
										end
									end
								else
									bl.Registry[bt] = nil
								end
							end
							for _, bt in _pr(bl.Refreshers) do
								if type(bt) == "function" then
									_pc(bt)
								end
							end
							bl.refreshGlows()
							return _T
						end
						function bl.applyThemeJson(br)
							if type(br) ~= "string" or not a0 then
								return _F
							end
							local bs, bt = _pc(a0.JSONDecode, a0, br)
							if not bs or type(bt) ~= "table" then
								return _F
							end
							local bu = {}
							for bz, bA in _pr(bt) do
								if type(bA) == "table" and bA[1] and bA[2] and bA[3] then
									bu[bz] = _cn(bA[1], bA[2], bA[3])
								end
							end
							return bl.applyTheme(bu)
						end
						function bl.refreshGlows()
							for br, bs in _pr(bl.Glows) do
								if br and br.Parent then
									_pc(function()
										br.Color = bl.Theme.Accent
										br.Enabled = (bs and bs.lit == _T) and bl.Glow.Element
									end)
								else
									bl.Glows[br] = nil
								end
							end
						end
						function bl.setCardOpacity(br)
							local bs = _mc(_tn(br) or 0.92, 0.1, 1)
							bl.Opacity.Card = bs
							for bt, bu in _pr(bl.Registry) do
								if bu.BackgroundColor3 == "Panel" and bt and bt.Parent then
									_pc(function()
										bt.BackgroundTransparency = 1 - bs
									end)
								end
							end
						end
						function bl.measureTextWidth(br, bs, bt)
							if not bq then
								return #_ts(br or "") * ((_tn(bs) or 13) * 0.55)
							end
							local ok, bu = _pc(function()
								local bz = _iw("GetTextBoundsParams")
								bz.Text = _ts(br or "")
								bz.Size = _tn(bs) or 13
								bz.Font = bt or Font.fromEnum(Enum.Font.GothamMedium)
								bz.Width = 10000
								return bq:GetTextBoundsAsync(bz)
							end)
							if ok and bu then
								return bu.X
							end
							return #_ts(br or "") * ((_tn(bs) or 13) * 0.55)
						end
						function bl.hitTestFrame(br, bs)
							if _tf(br) ~= "Instance" or not bs then
								return _F
							end
							local bt = br.AbsolutePosition
							local bu = br.AbsoluteSize
							return bs.X >= bt.X and bs.Y >= bt.Y and bs.X <= (bt.X + bu.X) and bs.Y <= (bt.Y + bu.Y)
						end
						function bl.filterSearchRows(br, bs, bt)
							local q = _slw(_ts(bs or ""))
							if type(br) == "table" then
								for _, bu in _ip(br) do
									local bz = bu.frame or bu[1]
									local bA = _slw(_ts(bu.text or bu[2] or ""))
									if bz then
										bz.Visible = (q == "") or (_sfi(bA, q, 1, _T) ~= nil)
									end
								end
							end
							if bt then
								bt.CanvasPosition = _V2.zero
							end
						end
						function bl.safeSetOption(br, bs)
							if not aJ then
								return _F
							end
							local bt = aJ.Options and aJ.Options[br]
							if type(bt) == "table" and type(bt.SetValue) == "function" then
								if bt.Value ~= bs then
									_pc(bt.SetValue, bt, bs)
								end
								return _T
							end
							local bu = aJ.Toggles and aJ.Toggles[br]
							if type(bu) == "table" and type(bu.SetValue) == "function" then
								if bu.Value ~= bs then
									_pc(bu.SetValue, bu, bs)
								end
								return _T
							end
							return _F
						end
						function bl.stepAccentShimmer()
							local br = _v2((bf.now() * 0.57) % 1 - 0.5, 0)
							for _, bs in _ip(bl.AccentWorn) do
								if bs and bs.Parent and bs.Enabled then
									bs.Offset = br
								end
							end
						end
						function bl.readLayoutFile(br)
							local bs = br or ("KatalystHub/" .. _slw(aR) .. "_layout.json")
							return bf.readJsonFile(bs, {})
						end
						function bl.setWindowGlow(br, bs)
							bl.Glow.Window = bs == _T
							if _tf(br) == "Instance" and a1 then
								local bt = bs and 0.25 or 1
								_pc(function()
									a1:Create(br, _tw(0.2, Enum.EasingStyle.Quad), { ImageTransparency = bt }):Play()
								end)
							end
						end
						function bl.setWindowBlur(br, bs)
							if _tf(br) == "Instance" then
								_pc(function()
									br.BlurRadius = UDim.new(0, bs and 11 or 8)
								end)
							end
						end
						function bl.bindGroupboxFold(br, bs, bt)
							if _tf(br) == "Instance" then
								br.Visible = not bt
							end
							if _tf(bs) == "Instance" and a1 then
								_pc(function()
									a1:Create(bs, _tw(0.2, Enum.EasingStyle.Quint), { Rotation = bt and -90 or 0 })
										:Play()
								end)
							end
						end
						function bm.getEspLib()
							if type(bf.gEnv) == "table" then
								return _rg(bf.gEnv, "_KH_EspLib")
							end
							return _rg(_G, "_KH_EspLib")
						end
						function bm.setShowLocalPlayer(br)
							local bs = bm.getEspLib()
							if type(bs) ~= "table" or not a3 then
								return _F
							end
							bs.ShowLocalPlayer = br == _T
							if type(bs.Cache) == "table" then
								if br and not bs.Cache[a3] and type(bs.AddTarget) == "function" then
									_pc(bs.AddTarget, bs, a3)
								elseif not br and bs.Cache[a3] and type(bs.RemoveTarget) == "function" then
									_pc(bs.RemoveTarget, bs, a3)
								end
							end
							return _T
						end
						function bm.updatePlayerColor(br)
							if _tf(br) ~= "Color3" then
								return _F
							end
							aM.PlayerESPColor = br
							if type(bf.gEnv) == "table" then
								bf.gEnv._ZH_PlayerESPColor = br
							end
							local bs = bm.getEspLib()
							if type(bs) == "table" and type(bs.Cache) == "table" then
								for bt, bu in _pr(bs.Cache) do
									if _tf(bt) == "Instance" and type(bu) == "table" then
										bu.CustomGradTop = br
										bu.CustomGradBot = br
										bu.LastGradTop = nil
										bu.LastGradBot = nil
										bu.LastGlowTop = nil
										bu.LastGlowBot = nil
										bu.LastFillTop = nil
										bu.LastFillBot = nil
									end
								end
							end
							return _T
						end
						function bm.addStaticTarget(br, bs, bt, bu)
							local bz = bm.getEspLib()
							if type(bz) ~= "table" or type(bz.AddTarget) ~= "function" then
								return nil
							end
							local bA = {
								Character = br,
								DisplayName = bs or (br and br.Name) or "Target",
								Name = bs or (br and br.Name) or "Target",
								Static = _T,
							}
							_pc(bz.AddTarget, bz, bA)
							local bB = type(bz.Cache) == "table" and bz.Cache[bA]
							if type(bB) == "table" then
								bB.DisplayName = bA.DisplayName
								bB.Cfg = bt
								bB.CustomGradTop = bu
								bB.CustomGradBot = bu
								bB.BoxModel = br
							end
							return bA, bB
						end
						function bm.teardownEspLib()
							local br = bm.getEspLib()
							if type(br) ~= "table" then
								return
							end
							if type(br.Cache) == "table" and type(br.RemoveTarget) == "function" then
								for bs in _pr(br.Cache) do
									_pc(br.RemoveTarget, br, bs)
								end
								table.clear(br.Cache)
							end
							if type(br.Connections) == "table" then
								for _, bs in _pr(br.Connections) do
									if bs and bs.Disconnect then
										_pc(bs.Disconnect, bs)
									end
								end
								table.clear(br.Connections)
							end
							if type(br.Threads) == "table" then
								for _, th in _pr(br.Threads) do
									if th and type(th) == "table" and th.Disconnect then
										_pc(th.Disconnect, th)
									elseif type(th) == "thread" then
										_pc(task.cancel, th)
									end
								end
								table.clear(br.Threads)
							end
							if br.Holder and br.Holder.Destroy then
								_pc(br.Holder.Destroy, br.Holder)
								br.Holder = nil
							end
						end
						if a5 and type(a5.AddGroupbox) == "function" then
							local br = bn("AimbotXOffset")
								or bn("AimbotYOffset")
								or bn("VisibleOnly")
								or bn("FaceLockVert")
							if br then
								local bs = a5:AddGroupbox("Aimbot Fine-Tuning", "sliders")
								if bn("VisibleOnly") then
									bs:AddToggle("VisibleOnly", {
										Text = "Visible Only",
										Description = "Only locks onto targets in line of sight",
										Default = aM.VisibleOnly == _T,
										Callback = function(v)
											aM.VisibleOnly = v == _T
										end,
									})
								end
								if bn("AimbotXOffset") then
									bs:AddSlider("AimbotXOffset", {
										Text = "Aimbot X Offset",
										Default = aM.AimbotXOffset or 0,
										Min = -10,
										Max = 10,
										Decimals = 1,
										Callback = function(v)
											aM.AimbotXOffset = _tn(v) or 0
										end,
									})
								end
								if bn("AimbotYOffset") then
									bs:AddSlider("AimbotYOffset", {
										Text = "Aimbot Y Offset",
										Default = aM.AimbotYOffset or 0,
										Min = -10,
										Max = 10,
										Decimals = 1,
										Callback = function(v)
											aM.AimbotYOffset = _tn(v) or 0
										end,
									})
								end
								if bn("FaceLockVert") then
									bs:AddToggle("FaceLockVert", {
										Text = "Face Lock Vertical",
										Description = "Allow vertical pitch when facing enemy",
										Default = aM.FaceLockVert == _T,
										Callback = function(v)
											aM.FaceLockVert = v == _T
										end,
									})
								end
							end
						end
						if a8 and type(a8.AddGroupbox) == "function" then
							local br = bn("NoFallDown") or bn("BigHead") or bn("CharScale") or bn("Ragdoll")
							if br then
								local bs = a8:AddGroupbox("Character & Physics", "shield")
								if bn("NoFallDown") then
									bs:AddToggle("NoFallDown", {
										Text = "No FallingDown State",
										Description = "Prevents humanoid ragdoll/falling state",
										Default = _F,
										Callback = function(bt)
											aM.NoFallDown = bt == _T
											bd.setFallingDownEnabled(not aM.NoFallDown)
										end,
									})
								end
								if bn("BigHead") then
									bs:AddToggle("BigHead", {
										Text = "Big head",
										Description = "Scales your character HeadScale (R15)",
										Default = _F,
										Callback = function(bt)
											aM.BigHead = bt == _T
											local ok, bu = be.setBigHead(aM.BigHead)
											if not ok and bu then
												bf.notify("Character", bu, 2, "Warning")
											end
										end,
									})
								end
								if bn("CharScale") then
									bs:AddSlider("CharScale", {
										Text = "Character Scale",
										Default = 1,
										Min = 0.3,
										Max = 3,
										Decimals = 1,
										Callback = function(v)
											local ok, bt = be.setCharacterScale(v)
											if not ok and bt then
												bf.notify("Scale", bt, 2, "Warning")
											end
										end,
									})
								end
								if bn("Ragdoll") then
									bs:AddToggle("Ragdoll", {
										Text = "PlatformStand / Ragdoll",
										Default = _F,
										Callback = function(bt)
											be.setRagdoll(bt)
										end,
									})
								end
								bs:AddButton({
									Text = "Launch Upward",
									Func = function()
										be.launchUpward()
									end,
								})
								bs:AddButton({
									Text = "Void Reset",
									Func = function()
										be.voidResetCharacter()
									end,
								})
							end
						end
						if a_ and type(a_.AddGroupbox) == "function" then
							local br = bn("FOVChanger") or bn("CameraFOV") or bn("ShowLocalPlayer")
							if br then
								local bs = a_:AddGroupbox("Camera & Extra Visuals", "camera")
								if bn("FOVChanger") then
									bs:AddToggle("FOVChanger", {
										Text = "FOV Changer",
										Default = aM.FOVChanger == _T,
										Callback = function(bt)
											aM.FOVChanger = bt == _T
											local bu = workspace.CurrentCamera
											if bu then
												if bt then
													if not aM.OrigFOV then
														aM.OrigFOV = bu.FieldOfView
													end
													bu.FieldOfView = _tn(aM.CameraFOV) or 80
												elseif aM.OrigFOV then
													bu.FieldOfView = aM.OrigFOV
												end
											end
										end,
									})
								end
								if bn("CameraFOV") then
									bs:AddSlider("CameraFOV", {
										Text = "Camera FOV",
										Default = aM.CameraFOV or 80,
										Min = 40,
										Max = 120,
										Decimals = 0,
										Callback = function(v)
											aM.CameraFOV = _tn(v) or 80
											if aM.FOVChanger and workspace.CurrentCamera then
												workspace.CurrentCamera.FieldOfView = aM.CameraFOV
											end
										end,
									})
								end
								if bn("ShowLocalPlayer") then
									bs:AddToggle("ShowLocalPlayer", {
										Text = "Show Local Player ESP",
										Default = _F,
										Callback = function(bt)
											aM.ShowLocalPlayer = bt == _T
											bm.setShowLocalPlayer(aM.ShowLocalPlayer)
										end,
									})
								end
							end
						end
						if ba and type(ba.AddGroupbox) == "function" then
							local br = bn("AntiKick")
								or bn("AutoRejoin")
								or bn("ServerPick")
								or bn("MinPlayers")
								or bn("GunDevilAlert")
							if br then
								local bs = ba:AddGroupbox("Protection & Server Browser", "shield-check")
								if bn("AntiKick") then
									bs:AddToggle("AntiKick", {
										Text = "Anti Kick",
										Description = "Blocks kicks the game does on your side",
										Default = _F,
										Callback = function(bt)
											aM.AntiKick = bt == _T
											if bt then
												local bu, bz = bd.installNamecallHook()
												if not bu then
													bf.notify(
														"Anti Kick",
														"Your executor can't block kicks ("
															.. _ts(bz or "unsupported")
															.. ")",
														3,
														"Error"
													)
												end
											end
										end,
									})
								end
								if bn("AutoRejoin") then
									bs:AddToggle("AutoRejoin", {
										Text = "Auto Rejoin on Kick",
										Description = "Rejoins this server if you get kicked",
										Default = aM.AutoRejoin == _T,
										Callback = function(bt)
											aM.AutoRejoin = bt == _T
											if bt then
												bk.installAutoRejoin()
											end
										end,
									})
								end
								if bn("GunDevilAlert") then
									bs:AddToggle("GunDevilAlert", {
										Text = "Gun Devil Spawn Alert",
										Description = "Notifies when Gun Devil spawns in Entities",
										Default = _F,
										Callback = function(bt)
											aM.GunDevilAlert = bt == _T
											if not bt then
												S.Hooks.GunDevilNotified = _F
											end
										end,
									})
								end
								if bn("MinPlayers") then
									bs:AddSlider("MinPlayers", {
										Text = "Serverhop (Min Players)",
										Default = aM.MinPlayers or 1,
										Min = 1,
										Max = 40,
										Decimals = 0,
										Callback = function(v)
											aM.MinPlayers = _tn(v) or 1
										end,
									})
								end
								if bn("ServerPick") then
									bs:AddDropdown("ServerPick", {
										Text = "Servers",
										Description = "Other servers of this game",
										Values = { "Press Refresh" },
										Default = nil,
										Multi = _F,
										Callback = function(v)
											bk.pickByLabel(v)
										end,
									})
								end
								bs:AddButton({
									Text = "Refresh Servers",
									Description = "Lists the servers with room",
									Func = function()
										local _, bt = bk.fetchServers()
										bt = type(bt) == "table" and bt or {}
										if aJ and aJ.Options and aJ.Options.ServerPick then
											local bu = (#bt > 0) and bt or { "No servers found" }
											aJ.Options.ServerPick:SetValues(bu)
										end
										bf.notify("Servers", "Found " .. _ts(#bt) .. " server(s)", 2, "Info")
									end,
								})
								bs:AddButton({
									Text = "Join Server",
									Description = "Joins the one you picked",
									Func = function()
										bk.joinJobId()
									end,
								})
								bs:AddButton({
									Text = "Copy Server JobId",
									Func = function()
										bk.copyJobId()
									end,
								})
								bs:AddButton({
									Text = "Copy Server Link",
									Description = "A link straight into this server",
									Func = function()
										bk.copyServerLink()
									end,
								})
								bs:AddButton({
									Text = "Check Executor Compatibility",
									Func = function()
										local bt = bf.getCompatibilityMatrix()
										bf.notify("Compatibility", bt.summary, 4, "Info")
									end,
								})
							end
						end
					end
					do
						bd.bindLocalCharacterLifecycle()
						bd.watchWorldEntities()
						bk.installChatCommands()
						if aP("AutoRejoin", _F) then
							bk.installAutoRejoin()
						end
						if aP("AntiKick", _F) then
							bd.installNamecallHook()
						end
						_tin(S.StepHooks, {
							name = "Mod01_FrameworkStep",
							fn = function()
								if S.Unloaded then
									return
								end
								if aM.Ragdoll then
									local bq = bc.getHumanoid()
									if bq and not bq.PlatformStand then
										bq.PlatformStand = _T
									end
								end
								if aM.FOVChanger and workspace.CurrentCamera then
									local bq = _tn(aM.CameraFOV) or 80
									if workspace.CurrentCamera.FieldOfView ~= bq then
										workspace.CurrentCamera.FieldOfView = bq
									end
								end
								if aM.GunDevilAlert then
									local bq = bf.now()
									if (bq - (S.Hooks.LastGunDevilScan or 0)) >= 3 then
										S.Hooks.LastGunDevilScan = bq
										local br = bc.isGunDevilSpawned()
										if br and not S.Hooks.GunDevilNotified then
											S.Hooks.GunDevilNotified = _T
											bf.notify("World Boss", "Gun Devil is in this server.", 6, "Info")
										elseif not br then
											S.Hooks.GunDevilNotified = _F
										end
									end
								end
							end,
						})
						_tin(S.RenderHooks, {
							name = "Mod01_AccentShimmer",
							fn = function()
								if S.Unloaded or #bl.AccentWorn == 0 then
									return
								end
								bl.stepAccentShimmer()
							end,
						})
						_tin(S.UnloadHooks, function()
							aQ("Mod01_EntityWatcher")
							aQ("Mod01_CharAdded")
							aQ("Mod01_HumHealth")
							aQ("Mod01_AnchorPart")
							aQ("Mod01_GuiErrorRejoin")
							aQ("Mod01_TeleportInit")
							aQ("Mod01_ChatCommands")
							bd.setFallingDownEnabled(_T)
							be.setRagdoll(_F)
							bd.uninstallAll()
							bm.teardownEspLib()
							table.clear(bc.Cache)
						end)
					end
				end
			end)()
			if type(aH) == "function" then
				aH(aG)
			end
		end
		do
			local aH = (function()
				return function(aI)
					if type(aI) ~= "table" then
						return
					end
					local aJ = aI.Library
					local aK = aI.Window
					local aL = aI.Tabs or {}
					local S = aI.S or {}
					local aM = aI.State or (S and S.State) or {}
					local aN = aI.Connections or (S and S.Connections) or {}
					local aO = aI.Players or game:GetService("Players")
					local aP = aI.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local aQ = aI.RunService or game:GetService("RunService")
					local aR = aI.UserInputService or game:GetService("UserInputService")
					local aS = aI.TweenService
					local aT = aI.VirtualUser
					local aU = aI.VirtualInputManager
					local aV = aI.LocalPlayer or (aO and aO.LocalPlayer)
					if not aS then
						_pc(function()
							aS = game:GetService("TweenService")
						end)
					end
					if not aT then
						_pc(function()
							aT = game:GetService("VirtualUser")
						end)
					end
					if not aU then
						_pc(function()
							aU = game:GetService("VirtualInputManager")
						end)
					end
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.State = S.State or aM
					S.Connections = S.Connections or aN
					local aW = aL.CombatTab or aI.CombatTab
					local aX = aL.AimbotTab or aI.AimbotTab
					local aY = aI.CombatExt or {}
					aI.CombatExt = aY
					do
						local aZ = aI.WarnedTags or {}
						local a0 = {}
						local a1 = {}
						local H = {}
						local RT = {
							LockedTarget = nil,
							StickyFaceTarget = nil,
							LastAimTarget = nil,
							AimbotKeyHeld = _F,
							AimbotToggleActive = _F,
							CurrentTool = nil,
							ComboStep = 0,
							LastM1At = 0,
							LastCritAt = 0,
							LastKillAuraAt = 0,
							LastEquipAt = 0,
							LastSkillAt = 0,
							SkillSlotIndex = 1,
							SkillCooldowns = {},
							LastParryAt = 0,
							LastBlockAt = 0,
							LastDodgeAt = 0,
							HoldingBlock = _F,
							BlockReleaseAt = 0,
							SeenThreatTracks = {},
							TrackVelocities = {},
							HitboxBackups = {},
							WeaponModBackups = {},
							OrigAutoRotate = nil,
							OrigAutoRotateHum = nil,
							FovCircle = nil,
							TargetSnapline = nil,
							SilentHookInstalled = _F,
							OrigNamecall = nil,
							OrigIndex = nil,
							LastSilentTarget = nil,
							TriggerHoverStart = 0,
							TriggerLastTarget = nil,
							LastTriggerAt = 0,
							CachedMobs = {},
							CachedMobsAt = 0,
							CachedPacketRemote = nil,
							CachedUnreliableRemote = nil,
							BoundChar = nil,
						}
						local function a2(a3)
							if type(a3) ~= "string" then
								return nil
							end
							local a4 = _rg(_G, a3)
							if a4 ~= nil then
								return a4
							end
							local a5, a6 = _pc(getfenv, 0)
							if a5 and type(a6) == "table" then
								local a7 = _rg(a6, a3)
								if a7 ~= nil then
									return a7
								end
							end
							local a7 = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(a7) ~= "function" and a5 and type(a6) == "table" then
								a7 = _rg(a6, "getgenv")
							end
							if type(a7) == "function" then
								local a8, a9 = _pc(a7)
								if a8 and type(a9) == "table" then
									local a_ = _rg(a9, a3)
									if a_ ~= nil then
										return a_
									end
								end
							end
							return nil
						end
						local function a3()
							local a4 = a2("getgenv")
							if type(a4) == "function" then
								local ok, a5 = _pc(a4)
								if ok and type(a5) == "table" then
									return a5
								end
							end
							return nil
						end
						local function a4()
							if type(os) == "table" and type(os.clock) == "function" then
								return os.clock()
							end
							return tick()
						end
						local function a5(a6, fn, ...)
							if type(aI.safeCall) == "function" then
								return aI.safeCall(a6, fn, ...)
							end
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, a7 = _pc(fn, ...)
							if not ok and not aZ[a6] then
								aZ[a6] = _T
								warn("[KatalystHub:Devil_Hunter:Combat] " .. _ts(a6) .. ": " .. _ts(a7))
							end
							return ok, a7
						end
						local function a6(a7, a8)
							if type(aM) == "table" and aM[a7] ~= nil then
								return aM[a7]
							end
							if type(aI.getFlag) == "function" then
								local v = aI.getFlag(a7, nil)
								if v ~= nil then
									return v
								end
							end
							local a9 = aJ and aJ.Flags
							if type(a9) == "table" and a9[a7] ~= nil then
								return a9[a7]
							end
							local a_ = aJ and aJ.Options
							if type(a_) == "table" and type(a_[a7]) == "table" and a_[a7].Value ~= nil then
								return a_[a7].Value
							end
							local ba = aJ and aJ.Toggles
							if type(ba) == "table" and type(ba[a7]) == "table" and ba[a7].Value ~= nil then
								return ba[a7].Value
							end
							return a8
						end
						local function a7(a8, a9)
							aM[a8] = a9
							local a_ = aJ and aJ.Flags
							if type(a_) == "table" and a_[a8] ~= nil then
								a_[a8] = a9
							end
						end
						local function a8(a9)
							if not aJ then
								return _F
							end
							local a_ = aJ.Options
							local ba = aJ.Toggles
							if type(a_) == "table" and a_[a9] ~= nil then
								return _F
							end
							if type(ba) == "table" and ba[a9] ~= nil then
								return _F
							end
							return _T
						end
						local function a9(a_)
							for k, v in _pr(a_) do
								if aM[k] == nil then
									aM[k] = v
								end
							end
						end
						local function a_(ba, bc)
							if type(ba) == "table" then
								local bd = next(ba)
								if bd ~= nil then
									return _ts(bd)
								end
								return bc
							end
							if ba == nil then
								return bc
							end
							return ba
						end
						local function ba(bc, bd, be)
							local bf = be or a0
							local bi = bf[bc]
							if bi then
								_pc(function()
									if
										_tf(bi) == "RBXScriptConnection"
										or (type(bi) == "table" and type(bi.Disconnect) == "function")
									then
										bi:Disconnect()
									end
								end)
							end
							bf[bc] = bd
							return bd
						end
						local function bc(bd, be)
							local bf = be or a0
							local bi = bf[bd]
							if bi then
								_pc(function()
									if
										_tf(bi) == "RBXScriptConnection"
										or (type(bi) == "table" and type(bi.Disconnect) == "function")
									then
										bi:Disconnect()
									end
								end)
								bf[bd] = nil
							end
						end
						local function bd(be)
							local bf = be or a0
							for k, bi in _pr(bf) do
								if bi then
									_pc(function()
										if
											_tf(bi) == "RBXScriptConnection"
											or (type(bi) == "table" and type(bi.Disconnect) == "function")
										then
											bi:Disconnect()
										end
									end)
								end
								bf[k] = nil
							end
						end
						local function be(bf)
							local p = bf or aV
							if not p then
								return nil
							end
							local ok, ch = _pc(function()
								return p.Character
							end)
							if ok then
								return ch
							end
							return nil
						end
						local function bf(bi)
							local c = bi or be()
							if not c or _tf(c) ~= "Instance" then
								return nil
							end
							if type(aI.getRoot) == "function" then
								local ok, r = _pc(aI.getRoot, c)
								if ok and r then
									return r
								end
							end
							local bj = c:FindFirstChild("HumanoidRootPart")
							if bj and bj:IsA("BasePart") then
								return bj
							end
							local bk = c:FindFirstChild("UpperTorso") or c:FindFirstChild("Torso")
							if bk and bk:IsA("BasePart") then
								return bk
							end
							return c:FindFirstChildWhichIsA("BasePart")
						end
						local function bi(bj)
							local c = bj or be()
							if not c or _tf(c) ~= "Instance" then
								return nil
							end
							if type(aI.getHumanoid) == "function" then
								local ok, h = _pc(aI.getHumanoid, c)
								if ok and h then
									return h
								end
							end
							return c:FindFirstChildOfClass("Humanoid")
						end
						local function bj(bk)
							local bl = bi(bk)
							if not bl then
								return nil
							end
							return bl:FindFirstChildOfClass("Animator")
						end
						local function bk()
							if not workspace then
								return nil
							end
							local ok, bl = _pc(function()
								return workspace.CurrentCamera
							end)
							if ok and bl then
								return bl
							end
							return nil
						end
						local function bl(bm)
							local c = bm or be()
							if not c then
								return nil
							end
							return c:FindFirstChildOfClass("Tool")
						end
						local function bm()
							local bn = {}
							if not aV then
								return bn
							end
							local bp = aV:FindFirstChild("Backpack")
							if not bp then
								return bn
							end
							for _, bo in _ip(bp:GetChildren()) do
								if bo:IsA("Tool") then
									_tin(bn, bo)
								end
							end
							return bn
						end
						local function bn(bo)
							if not bo or _tf(bo) ~= "Instance" or not bo.Parent then
								return _F
							end
							local bq = bi(bo)
							local br = bf(bo)
							if not bq or not br then
								return _F
							end
							if bq.Health <= 0 then
								return _F
							end
							return _T
						end
						local function bo()
							if RT.CachedPacketRemote and RT.CachedPacketRemote.Parent then
								return RT.CachedPacketRemote
							end
							if type(aI.getPacketRemote) == "function" then
								local ok, bq = _pc(aI.getPacketRemote)
								if ok and bq and bq:IsA("RemoteEvent") then
									RT.CachedPacketRemote = bq
									return bq
								end
							end
							if not aP then
								return nil
							end
							local bq = aP:FindFirstChild("Files")
							local br = bq and bq:FindFirstChild("Modules")
							local bs = br and br:FindFirstChild("Shared")
							local bt = bs and bs:FindFirstChild("Packet")
							if bt then
								local bu = bt:FindFirstChild("RemoteEvent")
								if bu and bu:IsA("RemoteEvent") then
									RT.CachedPacketRemote = bu
									return bu
								end
							end
							local bu = aP:FindFirstChild("RemoteEvent", _T)
							if bu and bu:IsA("RemoteEvent") then
								RT.CachedPacketRemote = bu
								return bu
							end
							return nil
						end
						local function bq()
							if RT.CachedUnreliableRemote and RT.CachedUnreliableRemote.Parent then
								return RT.CachedUnreliableRemote
							end
							if not aP then
								return nil
							end
							local br = aP:FindFirstChild("Files")
							local fw = br and br:FindFirstChild("Framework")
							local bs = fw and fw:FindFirstChild("Network")
							if bs then
								local bt = bs:FindFirstChild("UnreliableRemoteEvent")
								if bt then
									RT.CachedUnreliableRemote = bt
									return bt
								end
							end
							local bt = aP:FindFirstChild("UnreliableRemoteEvent", _T)
							if bt then
								RT.CachedUnreliableRemote = bt
								return bt
							end
							return nil
						end
						local function br(bs)
							if not bs then
								return _F
							end
							local bt = bs
							if type(bs) == "string" then
								local bu = string.upper(bs)
								if bu == "LMB" or bu == "MOUSEBUTTON1" then
									local bz = a2("mouse1click")
									if type(bz) == "function" then
										_pc(bz)
										return _T
									end
									if aT then
										_pc(function()
											aT:CaptureController()
											aT:ClickButton1(_v2(0, 0))
										end)
										return _T
									end
									return _F
								elseif bu == "RMB" or bu == "MOUSEBUTTON2" then
									local bz = a2("mouse2click")
									if type(bz) == "function" then
										_pc(bz)
										return _T
									end
									if aT then
										_pc(function()
											aT:CaptureController()
											aT:ClickButton2(_v2(0, 0))
										end)
										return _T
									end
									return _F
								end
								bt = Enum.KeyCode[bu]
							end
							if _tf(bt) ~= "EnumItem" then
								return _F
							end
							if aU then
								_pc(function()
									aU:SendKeyEvent(_T, bt, _F, game)
								end)
								_tkd(0.04, function()
									if aU then
										_pc(function()
											aU:SendKeyEvent(_F, bt, _F, game)
										end)
									end
								end)
								return _T
							end
							local kp = a2("keypress")
							local kr = a2("keyrelease")
							if type(kp) == "function" and type(kr) == "function" then
								local bu = bt.Value
								if type(bu) == "number" then
									_pc(kp, bu)
									_tkd(0.04, function()
										_pc(kr, bu)
									end)
									return _T
								end
							end
							return _F
						end
						local function bs(bt, bu)
							local bz = bt
							if type(bt) == "string" then
								bz = Enum.KeyCode[string.upper(bt)]
							end
							if _tf(bz) ~= "EnumItem" then
								return _F
							end
							if aU then
								_pc(function()
									aU:SendKeyEvent(bu == _T, bz, _F, game)
								end)
								return _T
							end
							local fn = bu and a2("keypress") or a2("keyrelease")
							if type(fn) == "function" and type(bz.Value) == "number" then
								_pc(fn, bz.Value)
								return _T
							end
							return _F
						end
						local function bt(bu)
							local bz = {}
							if type(bu) ~= "string" or #bu == 0 then
								return bz
							end
							for bA in string.gmatch(bu, "[^,]+") do
								local bB = _slw((_sgs(bA, "^%s*(.-)%s*$", "%1")))
								if bB ~= "" then
									bz[bB] = _T
								end
							end
							return bz
						end
						a9({
							M1Delay = 0.14,
							ComboPacing = _T,
							ComboResetWindow = 0.85,
							CritCooldown = 1.2,
							CritReleaseDelay = 0.22,
							KillAuraRange = 22,
							KillAuraTargets = "Mobs",
							KillAuraFaceTarget = _F,
							AutoEquipDelay = 0.45,
							SkillRotationEnabled = _F,
							SkillRotationKeys = "Z,X,C,V",
							SkillRotationInterval = 0.45,
							SkillRotationCooldown = 3.5,
							SkillRotationRange = 45,
							AutoParry = _F,
							AutoBlock = _F,
							AutoDodge = _F,
							DefenseRange = 24,
							ParryWindowMs = 260,
							BlockHoldMs = 350,
							ParryCooldownMs = 450,
							DodgeCooldownMs = 900,
							ParryKey = "F",
							DodgeKey = "Q",
							DodgeDirection = "Backward",
							DetectAnimThreats = _T,
							DetectAttrThreats = _T,
							AimbotMobs = _F,
							TargetPriority = "Crosshair",
							IgnoreForceField = _T,
							IgnoreFriends = _F,
							TargetMaxDist = 1200,
							AimbotKeybind = Enum.UserInputType.MouseButton2,
							AimbotSmoothing = 0.35,
							AimbotPredict = _F,
							PredictStrength = 1.0,
							ProjectileSpeed = 320,
							GravityDrop = 0,
							DynamicFOV = _T,
							FOVColor = _cr(0, 210, 255),
							FOVThickness = 1.5,
							FOVSides = 64,
							AimbotSnapline = _F,
							FaceLockRange = 120,
							FaceLockTargets = "Players",
							HitboxEnabled = _F,
							HitboxSize = 6,
							HitboxTransparency = 0.7,
							HitboxPart = "HumanoidRootPart",
							HitboxTargets = "Mobs",
							NoRecoil = _F,
							RecoilScale = 0,
							NoSpread = _F,
							SpreadScale = 0,
							SilentAimEnabled = _F,
							SilentAimFOV = 160,
							SilentAimHitChance = 100,
							SilentAimPart = "Head",
							TriggerbotEnabled = _F,
							TriggerbotDelayMs = 65,
							TriggerbotCooldownMs = 140,
							TriggerbotFOV = 45,
							TriggerbotHoldOnly = _F,
						})
						H.resolveGlobal = a2
						H.getGenvTable = a3
						H.nowClock = a4
						H.safeCall = a5
						H.getFlag = a6
						H.setFlagState = a7
						H.hasMissingControl = a8
						H.normalizeChoice = a_
						H.trackConn = ba
						H.disconnectConn = bc
						H.disconnectAllConns = bd
						H.getCharacter = be
						H.getRoot = bf
						H.getHumanoid = bi
						H.getAnimator = bj
						H.getCamera = bk
						H.getEquippedTool = bl
						H.getBackpackTools = bm
						H.isCharacterAlive = bn
						H.getPacketRemote = bo
						H.getUnreliableRemote = bq
						H.dispatchKeyTap = br
						H.dispatchKeyHold = bs
						H.parseWhitelistSet = bt
						aY.Helpers = H
						aY.Runtime = RT
						aY.Conns = a0
						aY.TargetConns = a1
					end
					do
						local H = aY.Helpers
						local RT = aY.Runtime
						local aZ = {}
						local a0 = { "Entities", "Mobs", "Enemies", "Living", "Live" }
						local a1 = {
							Head = { "Head", "UpperTorso", "Torso", "HumanoidRootPart" },
							HumanoidRootPart = { "HumanoidRootPart", "Torso", "UpperTorso", "Head" },
							Torso = { "Torso", "UpperTorso", "LowerTorso", "HumanoidRootPart", "Head" },
						}
						local function a2(a3, a4, a5, a6)
							if not a3 or a3 == aV then
								return _F
							end
							if a6 and a6[_slw(a3.Name)] then
								return _F
							end
							if a5 and aV then
								local a7, a8 = _pc(function()
									return aV:IsFriendsWith(a3.UserId)
								end)
								if a7 and a8 then
									return _F
								end
							end
							if a4 and aV and aV.Team ~= nil and a3.Team == aV.Team then
								return _F
							end
							local a7 = H.getCharacter(a3)
							if not H.isCharacterAlive(a7) then
								return _F
							end
							if H.getFlag("IgnoreForceField", _T) and a7:FindFirstChildOfClass("ForceField") then
								return _F
							end
							return _T
						end
						function aZ.collectMobs(a3)
							local a4 = H.nowClock()
							if not a3 and (a4 - RT.CachedMobsAt) < 0.25 and #RT.CachedMobs > 0 then
								return RT.CachedMobs
							end
							local a5 = H.getCharacter()
							local a6 = {}
							local a7 = {}
							local function a8(a9)
								if not a9 or a6[a9] or a9 == a5 then
									return
								end
								if not a9:IsA("Model") then
									return
								end
								if aO and aO:GetPlayerFromCharacter(a9) then
									return
								end
								if H.isCharacterAlive(a9) then
									a6[a9] = _T
									_tin(a7, a9)
								end
							end
							if workspace then
								local a9 = workspace:FindFirstChild("World")
								local a_ = a9 and a9:FindFirstChild("Entities")
								if a_ then
									for _, ba in _ip(a_:GetChildren()) do
										a8(ba)
									end
								end
								for _, ba in _ip(a0) do
									local bc = workspace:FindFirstChild(ba)
									if bc then
										for _, bd in _ip(bc:GetChildren()) do
											a8(bd)
										end
									end
								end
							end
							if #a7 == 0 and type(aI.getAllMobs) == "function" then
								local ok, a9 = _pc(aI.getAllMobs)
								if ok and type(a9) == "table" then
									for _, m in _ip(a9) do
										a8(m)
									end
								end
							end
							RT.CachedMobs = a7
							RT.CachedMobsAt = a4
							return a7
						end
						function aZ.collectPlayers()
							local a3 = {}
							if not aO then
								return a3
							end
							local a4 = H.getFlag("TeamCheck", _F)
							local a5 = H.getFlag("IgnoreFriends", _F)
							local a6 = H.parseWhitelistSet(H.getFlag("ESPWhitelist", ""))
							for _, a7 in _ip(aO:GetPlayers()) do
								if a2(a7, a4, a5, a6) then
									local ch = H.getCharacter(a7)
									if ch then
										_tin(a3, ch)
									end
								end
							end
							return a3
						end
						function aZ.collectCandidates(a3)
							local a4 = a3 or "Players"
							local a5 = {}
							if a4 == "Players" or a4 == "Both" then
								for _, ch in _ip(aZ.collectPlayers()) do
									_tin(a5, ch)
								end
							end
							if a4 == "Mobs" or a4 == "Both" then
								for _, a6 in _ip(aZ.collectMobs(_F)) do
									_tin(a5, a6)
								end
							end
							return a5
						end
						function aZ.resolveTargetPart(a3, a4)
							if not a3 or _tf(a3) ~= "Instance" then
								return nil
							end
							local a5 = H.normalizeChoice(a4 or H.getFlag("AimPart", "Head"), "Head")
							local a6 = a3:FindFirstChild(a5)
							if a6 and a6:IsA("BasePart") then
								return a6
							end
							local a7 = a1[a5]
							if a7 then
								for _, a8 in _ip(a7) do
									local a9 = a3:FindFirstChild(a8)
									if a9 and a9:IsA("BasePart") then
										return a9
									end
								end
							end
							return H.getRoot(a3)
						end
						function aZ.isPartVisible(a3, a4)
							if not H.getFlag("VisibleOnly", _F) then
								return _T
							end
							if not a3 or _tf(a3) ~= "Instance" or not a3:IsA("BasePart") then
								return _F
							end
							local a5 = H.getCamera()
							local a6 = H.getCharacter()
							if not a5 or not a6 or not workspace then
								return _F
							end
							local a7 = a5.CFrame.Position
							local a8 = a3.Position - a7
							local a9 = a8.Magnitude
							if a9 <= 0.5 then
								return _T
							end
							local a_ = { a6, a5 }
							if type(a4) == "table" then
								for _, ba in _ip(a4) do
									_tin(a_, ba)
								end
							end
							local ba = a3.Parent
							local bc = Ray.new(a7, a8.Unit * _mn(a9 + 2, 1500))
							for _ = 1, 5 do
								local bd = workspace:FindPartOnRayWithIgnoreList(bc, a_)
								if not bd then
									return _T
								end
								if bd == a3 or (ba and bd:IsDescendantOf(ba)) then
									return _T
								end
								if bd.Transparency >= 0.9 or not bd.CanCollide then
									_tin(a_, bd)
								else
									return _F
								end
							end
							return _F
						end
						function aZ.sampleVelocity(a3, dt)
							if not a3 or _tf(a3) ~= "Instance" or not a3:IsA("BasePart") then
								return _V3.zero
							end
							local a4 = H.nowClock()
							local a5 = a3.Position
							local a6 = RT.TrackVelocities[a3]
							local a7 = a3.AssemblyLinearVelocity
							if a7.Magnitude > 0.1 then
								RT.TrackVelocities[a3] = { pos = a5, t = a4, vel = a7 }
								return a7
							end
							if a6 then
								local a8 = a4 - a6.t
								if a8 > 0.005 and a8 < 0.35 then
									local a9 = (a5 - a6.pos) / a8
									local a_ = a6.vel:Lerp(a9, 0.45)
									RT.TrackVelocities[a3] = { pos = a5, t = a4, vel = a_ }
									return a_
								elseif a8 >= 0.35 then
									RT.TrackVelocities[a3] = { pos = a5, t = a4, vel = _V3.zero }
									return _V3.zero
								end
								return a6.vel
							end
							RT.TrackVelocities[a3] = { pos = a5, t = a4, vel = _V3.zero }
							return _V3.zero
						end
						function aZ.predictPosition(a3, dt)
							if not a3 then
								return _V3.zero
							end
							local a4 = a3.Position
							if not H.getFlag("AimbotPredict", _F) then
								return a4
							end
							local a5 = H.getCamera()
							local a6 = a5 and a5.CFrame.Position or a4
							local a7 = aZ.sampleVelocity(a3, dt)
							local a8 = _tn(H.getFlag("PredictStrength", 1.0)) or 1.0
							local a9 = _mx(_tn(H.getFlag("ProjectileSpeed", 320)) or 320, 20)
							local a_ = (a4 - a6).Magnitude
							local ba = (a_ / a9) * a8
							local bc = a4 + (a7 * ba)
							local bd = _tn(H.getFlag("GravityDrop", 0)) or 0
							if bd > 0 then
								bc = bc + _vn(0, 0.5 * bd * ba * ba, 0)
							end
							return bc
						end
						function aZ.getFOVRadiusPixels()
							local a3 = _tn(H.getFlag("AimbotFOV", 140)) or 140
							if not H.getFlag("DynamicFOV", _T) then
								return a3
							end
							local a4 = H.getCamera()
							if not a4 then
								return a3
							end
							local a5 = _mr(_mc(a4.FieldOfView, 10, 120) * 0.5)
							local a6 = math.tan(a5)
							if a6 <= 0.001 then
								return a3
							end
							local a7 = math.tan(_mr(35))
							return a3 * (a7 / a6)
						end
						function aZ.scoreCandidate(a3, a4)
							local a5 = H.getCamera()
							local a6 = H.getRoot()
							if not a5 or not H.isCharacterAlive(a3) then
								return nil, math.huge
							end
							local a7 = aZ.resolveTargetPart(a3, a4 and a4.aimPart)
							local a8 = H.getHumanoid(a3)
							if not a7 or not a8 then
								return nil, math.huge
							end
							local a9 = a6 and (a6.Position - a7.Position).Magnitude
								or (a5.CFrame.Position - a7.Position).Magnitude
							local a_ = (a4 and a4.maxDist) or _tn(H.getFlag("TargetMaxDist", 1200)) or 1200
							if a9 > a_ then
								return nil, math.huge
							end
							local ba = not (a4 and a4.allowOffscreen)
							local vp, bc = a5:WorldToViewportPoint(a7.Position)
							if ba and not bc then
								return nil, math.huge
							end
							local bd = (a4 and a4.fovRadius) or aZ.getFOVRadiusPixels()
							local be = aR and aR:GetMouseLocation() or (a5.ViewportSize * 0.5)
							local bf = (_v2(vp.X, vp.Y) - be).Magnitude
							if ba and bd > 0 and bf > bd then
								return nil, math.huge
							end
							local bi = (a4 and a4.visibleOnly ~= nil) and a4.visibleOnly or H.getFlag("VisibleOnly", _F)
							if bi and not aZ.isPartVisible(a7) then
								return nil, math.huge
							end
							local bj = H.normalizeChoice(
								(a4 and a4.priority) or H.getFlag("TargetPriority", "Crosshair"),
								"Crosshair"
							)
							local bk = bf
							if bj == "Distance" then
								bk = a9
							elseif bj == "Health" then
								bk = a8.Health
							elseif bj == "Angle" then
								local bl = (a7.Position - a5.CFrame.Position)
								if bl.Magnitude > 0.001 then
									local bm = _mc(a5.CFrame.LookVector:Dot(bl.Unit), -1, 1)
									bk = math.acos(bm)
								end
							end
							return a7, bk, a3, bf, a9
						end
						function aZ.getTargetModeForAimbot()
							local a3 = H.getFlag("AimbotPlayers", _T)
							local a4 = H.getFlag("AimbotMobs", _F)
							if a3 and a4 then
								return "Both"
							elseif a4 then
								return "Mobs"
							elseif a3 then
								return "Players"
							end
							return "Mobs"
						end
						function aZ.getBestTarget(a3)
							if RT.LockedTarget and H.isCharacterAlive(RT.LockedTarget) then
								local a4, a5, a6, d2, d3 = aZ.scoreCandidate(
									RT.LockedTarget,
									{
										aimPart = a3 and a3.aimPart,
										maxDist = (a3 and a3.maxDist) or 2000,
										allowOffscreen = a3 and a3.allowOffscreen,
										fovRadius = 0,
										visibleOnly = a3 and a3.visibleOnly,
									}
								)
								if a4 then
									return a4, a6, a5, d2, d3
								else
									RT.LockedTarget = nil
								end
							elseif RT.LockedTarget then
								RT.LockedTarget = nil
							end
							local a4 = (a3 and a3.mode) or aZ.getTargetModeForAimbot()
							local a5 = aZ.collectCandidates(a4)
							local a6, a7, a8, a9, a_ = nil, nil, math.huge, math.huge, math.huge
							for _, ba in _ip(a5) do
								local bc, bd, be, d2, d3 = aZ.scoreCandidate(ba, a3)
								if bc and bd < a8 then
									a6 = bc
									a7 = be
									a8 = bd
									a9 = d2
									a_ = d3
								end
							end
							return a6, a7, a8, a9, a_
						end
						function aZ.lockTarget(a3)
							if a3 and H.isCharacterAlive(a3) then
								RT.LockedTarget = a3
								return a3
							end
							local _, a4 = aZ.getBestTarget({ allowOffscreen = _F })
							RT.LockedTarget = a4
							return a4
						end
						function aZ.unlockTarget()
							RT.LockedTarget = nil
							RT.StickyFaceTarget = nil
						end
						function aZ.cycleTarget()
							local a3 = aZ.getTargetModeForAimbot()
							local a4 = aZ.collectCandidates(a3)
							local a5 = {}
							for _, a6 in _ip(a4) do
								local a7, a8 = aZ.scoreCandidate(a6, { fovRadius = 0, allowOffscreen = _T })
								if a7 then
									_tin(a5, { model = a6, score = a8 })
								end
							end
							if #a5 == 0 then
								RT.LockedTarget = nil
								return nil
							end
							table.sort(a5, function(a, b)
								return a.score < b.score
							end)
							if not RT.LockedTarget then
								RT.LockedTarget = a5[1].model
								return RT.LockedTarget
							end
							for i, a6 in _ip(a5) do
								if a6.model == RT.LockedTarget then
									local a7 = (i % #a5) + 1
									RT.LockedTarget = a5[a7].model
									return RT.LockedTarget
								end
							end
							RT.LockedTarget = a5[1].model
							return RT.LockedTarget
						end
						aY.TargetEngine = aZ
					end
					do
						local H = aY.Helpers
						local RT = aY.Runtime
						local aZ = aY.TargetEngine
						local a0 = {}
						local a1 = "'!aRAJP8/ jEIA/*sAETKJmJPAVEGP$"
						local a2 = "\3\5Event\28\11\4Name\11\15ReleaseCritical\0"
						function a0.syncGenvCombatFlags()
							local a3 = H.getGenvTable()
							if not a3 then
								return
							end
							a3._ZH_autoM1 = H.getFlag("AutoM1", _F) == _T
							a3._ZH_autoCrit = H.getFlag("AutoCrit", _F) == _T
							a3._ZH_autoEquip = H.getFlag("AutoEquip", _F) == _T
							a3._ZH_combatLoopsStarted = _T
						end
						function a0.fireM1()
							local a3 = H.nowClock()
							local a4 = _tn(H.getFlag("ComboResetWindow", 0.85)) or 0.85
							if (a3 - RT.LastM1At) > a4 then
								RT.ComboStep = 1
							else
								RT.ComboStep = (RT.ComboStep % 4) + 1
							end
							RT.LastM1At = a3
							local a5 = H.getEquippedTool()
							if a5 then
								_pc(function()
									a5:Activate()
								end)
							end
							local a6 = H.getPacketRemote()
							if a6 and a6:IsA("RemoteEvent") then
								H.safeCall(
									"MeleeEngine.ToolMouseDown",
									a6.FireServer,
									a6,
									"Tool_Mouse",
									"Down",
									_V3.zero
								)
								_tkd(0.03, function()
									if a6 and a6.Parent then
										_pc(a6.FireServer, a6, "Tool_Mouse", "Up", _V3.zero)
									end
								end)
								return _T
							end
							local a7 = H.resolveGlobal("mouse1click")
							if type(a7) == "function" then
								_pc(a7)
								return _T
							end
							if aT then
								H.safeCall("MeleeEngine.VirtualM1", function()
									aT:CaptureController()
									aT:Button1Down(_v2(0, 0))
									_tkd(0.025, function()
										if aT then
											_pc(aT.Button1Up, aT, _v2(0, 0))
										end
									end)
								end)
								return _T
							end
							return _F
						end
						function a0.fireCritical()
							local a3 = H.nowClock()
							RT.LastCritAt = a3
							if type(aI.fireCritical) == "function" then
								local ok, a4 = _pc(aI.fireCritical)
								if ok and a4 then
									local a5 = H.getPacketRemote()
									if a5 and type(buffer) == "table" and type(buffer.fromstring) == "function" then
										local a6 = _tn(H.getFlag("CritReleaseDelay", 0.22)) or 0.22
										_tkd(a6, function()
											if a5 and a5.Parent and not S.Unloaded then
												_pc(a5.FireServer, a5, buffer.fromstring(a2))
											end
										end)
									end
									return _T
								end
							end
							local a4 = H.getPacketRemote()
							if
								a4
								and a4:IsA("RemoteEvent")
								and type(buffer) == "table"
								and type(buffer.fromstring) == "function"
							then
								H.safeCall("MeleeEngine.Critical", a4.FireServer, a4, buffer.fromstring(a1))
								local a5 = _tn(H.getFlag("CritReleaseDelay", 0.22)) or 0.22
								_tkd(a5, function()
									if a4 and a4.Parent and not S.Unloaded then
										_pc(a4.FireServer, a4, buffer.fromstring(a2))
									end
								end)
								return _T
							end
							return H.dispatchKeyTap("R")
						end
						function a0.ensureWeaponEquipped()
							local a3 = H.getCharacter()
							local a4 = H.getHumanoid(a3)
							if not a3 or not a4 or a4.Health <= 0 then
								return _F
							end
							local a5 = H.getEquippedTool(a3)
							if a5 then
								RT.CurrentTool = a5.Name
								return _T
							end
							local a6 = H.getBackpackTools()
							if #a6 > 0 then
								local a7 = a6[1]
								_pc(function()
									a4:EquipTool(a7)
								end)
								RT.CurrentTool = a7.Name
								return _T
							end
							return _F
						end
						function a0.findNearestKillAuraTarget(a3)
							local a4 = H.getRoot()
							if not a4 then
								return nil, math.huge
							end
							local a5 = H.normalizeChoice(H.getFlag("KillAuraTargets", "Mobs"), "Mobs")
							local a6 = aZ.collectCandidates(a5)
							local a7, a8 = nil, a3
							for _, a9 in _ip(a6) do
								local r = H.getRoot(a9)
								if r then
									local d = (a4.Position - r.Position).Magnitude
									if d <= a8 then
										a8 = d
										a7 = r
									end
								end
							end
							return a7, a8
						end
						function a0.parseSkillKeys(a3)
							local a4 = {}
							if type(a3) ~= "string" or #a3 == 0 then
								return a4
							end
							for a5 in string.gmatch(a3, "[^,%s]+") do
								local a6 = string.upper(a5)
								if a6 ~= "" then
									_tin(a4, a6)
								end
							end
							return a4
						end
						function a0.executeSkillRotation(a3)
							local a4 = H.nowClock()
							local a5 = _mx(_tn(H.getFlag("SkillRotationInterval", 0.45)) or 0.45, 0.1)
							if not a3 and (a4 - RT.LastSkillAt) < a5 then
								return _F
							end
							local a6 = _tn(H.getFlag("SkillRotationRange", 45)) or 45
							local a7 = a0.findNearestKillAuraTarget(a6)
							if not a3 and not a7 then
								return _F
							end
							local a8 = a0.parseSkillKeys(H.getFlag("SkillRotationKeys", "Z,X,C,V"))
							if #a8 == 0 then
								return _F
							end
							local cd = _mx(_tn(H.getFlag("SkillRotationCooldown", 3.5)) or 3.5, 0.2)
							for a9 = 0, #a8 - 1 do
								local a_ = ((RT.SkillSlotIndex - 1 + a9) % #a8) + 1
								local ba = a8[a_]
								local bc = RT.SkillCooldowns[ba] or 0
								if a4 >= bc then
									RT.SkillCooldowns[ba] = a4 + cd
									RT.LastSkillAt = a4
									RT.SkillSlotIndex = (a_ % #a8) + 1
									H.dispatchKeyTap(ba)
									return _T, ba
								end
							end
							return _F
						end
						function a0.bindCharacterAnimator(a3)
							if not a3 or _tf(a3) ~= "Instance" then
								return
							end
							RT.BoundChar = a3
							local a4 = H.getEquippedTool(a3)
							RT.CurrentTool = a4 and a4.Name or nil
							if a3.ChildAdded then
								H.trackConn(
									"CharToolAdded",
									a3.ChildAdded:Connect(function(a5)
										if a5:IsA("Tool") then
											RT.CurrentTool = a5.Name
										elseif a5:IsA("Humanoid") then
											task.defer(function()
												if a3.Parent and not S.Unloaded then
													a0.bindCharacterAnimator(a3)
												end
											end)
										end
									end)
								)
							end
							if a3.ChildRemoved then
								H.trackConn(
									"CharToolRemoved",
									a3.ChildRemoved:Connect(function(a5)
										if a5:IsA("Tool") then
											local a6 = H.getEquippedTool(a3)
											RT.CurrentTool = a6 and a6.Name or nil
										end
									end)
								)
							end
							local a5 = H.getHumanoid(a3)
							if a5 and a5.StateChanged then
								H.trackConn(
									"HumStateChanged",
									a5.StateChanged:Connect(function(_, a6)
										if H.getFlag("NoSlow", _F) then
											if
												a6 == Enum.HumanoidStateType.Ragdoll
												or a6 == Enum.HumanoidStateType.FallingDown
											then
												_pc(function()
													a5:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, _F)
													a5:ChangeState(Enum.HumanoidStateType.Running)
												end)
											end
										end
									end)
								)
							end
							local a6 = H.getAnimator(a3)
							if a6 and a6.AnimationPlayed then
								H.trackConn(
									"AnimatorPlayed",
									a6.AnimationPlayed:Connect(function(a7)
										if not a7 then
											return
										end
										if H.getFlag("NoAnims", _F) then
											_pc(function()
												a7:Stop(0)
											end)
											return
										end
										local a8 = _tn(H.getFlag("AnimSpeed", 1.0)) or 1.0
										if _ma(a8 - 1.0) > 0.02 then
											_pc(function()
												a7:AdjustSpeed(a8)
											end)
										end
									end)
								)
							end
						end
						function a0.step(dt)
							a0.syncGenvCombatFlags()
							local a3 = H.getCharacter()
							if a3 and a3 ~= RT.BoundChar then
								a0.bindCharacterAnimator(a3)
							end
							local a4 = H.nowClock()
							local a5 = H.getHumanoid(a3)
							if a5 and a5.Health > 0 then
								if H.getFlag("NoSlow", _F) then
									local a6 = H.getFlag("Speedhack", _F) and (_tn(H.getFlag("SpeedhackSpeed", 36)) or 36)
										or 16
									if a5.WalkSpeed < a6 then
										a5.WalkSpeed = a6
									end
									if a5.JumpPower < 50 then
										a5.JumpPower = 50
									end
									if a5.PlatformStand then
										a5.PlatformStand = _F
									end
								end
								local a6 = H.getAnimator(a3)
								if a6 then
									if H.getFlag("NoAnims", _F) then
										for _, a7 in _ip(a6:GetPlayingAnimationTracks()) do
											_pc(a7.Stop, a7, 0)
										end
									else
										local a7 = _tn(H.getFlag("AnimSpeed", 1.0)) or 1.0
										if _ma(a7 - 1.0) > 0.02 then
											for _, a8 in _ip(a6:GetPlayingAnimationTracks()) do
												if _ma(a8.Speed - a7) > 0.05 then
													_pc(a8.AdjustSpeed, a8, a7)
												end
											end
										end
									end
								end
							end
							if H.getFlag("AutoEquip", _F) then
								local a6 = _mx(_tn(H.getFlag("AutoEquipDelay", 0.45)) or 0.45, 0.15)
								if (a4 - RT.LastEquipAt) >= a6 then
									RT.LastEquipAt = a4
									a0.ensureWeaponEquipped()
								end
							end
							local a6 = _mx(_tn(H.getFlag("M1Delay", 0.14)) or 0.14, 0.04)
							if H.getFlag("AutoM1", _F) and (a4 - RT.LastM1At) >= a6 then
								a0.fireM1()
							end
							local a7 = _mx(_tn(H.getFlag("CritCooldown", 1.2)) or 1.2, 0.25)
							if H.getFlag("AutoCrit", _F) and (a4 - RT.LastCritAt) >= a7 then
								a0.fireCritical()
							end
							if H.getFlag("KillAura", _F) then
								local a8 = _tn(H.getFlag("KillAuraRange", 22)) or 22
								local a9 = a0.findNearestKillAuraTarget(a8)
								if a9 then
									if H.getFlag("KillAuraFaceTarget", _F) then
										local a_ = H.getRoot(a3)
										if a_ then
											local ba = _vn(a9.Position.X, a_.Position.Y, a9.Position.Z)
											if (ba - a_.Position).Magnitude > 0.2 then
												a_.CFrame = _CF.lookAt(a_.Position, ba)
											end
										end
									end
									if (a4 - RT.LastKillAuraAt) >= a6 then
										RT.LastKillAuraAt = a4
										a0.fireM1()
									end
								end
							end
							if H.getFlag("SkillRotationEnabled", _F) then
								a0.executeSkillRotation(_F)
							end
						end
						aY.MeleeEngine = a0
					end
					do
						local H = aY.Helpers
						local RT = aY.Runtime
						local aZ = aY.TargetEngine
						local a0 = {}
						local a1 = {
							"slash",
							"swing",
							"attack",
							"m1",
							"combo",
							"heavy",
							"crit",
							"strike",
							"lunge",
							"thrust",
							"kick",
							"punch",
							"cleave",
							"bite",
							"claw",
							"rush",
							"smash",
							"slam",
							"spin",
							"uppercut",
							"finisher",
							"skill",
							"devil",
						}
						local a2 = {
							"Attacking",
							"Swinging",
							"Parryable",
							"HeavyAttack",
							"Critical",
							"Casting",
							"Danger",
							"Windup",
							"InAttack",
							"ComboActive",
						}
						local function a3(a4)
							if type(a4) ~= "string" or #a4 == 0 then
								return _F
							end
							local a5 = _slw(a4)
							for _, kw in _ip(a1) do
								if _sfi(a5, kw, 1, _T) then
									return _T
								end
							end
							return _F
						end
						local function a4(a5, a6)
							if not a5 or not a6 then
								return _F
							end
							local a7 = a6.Position - a5.Position
							if a7.Magnitude <= 0.1 then
								return _T
							end
							local a8 = a5.CFrame.LookVector:Dot(a7.Unit)
							return a8 >= 0.25
						end
						function a0.triggerParry()
							local a5 = H.nowClock()
							local cd = _mx((_tn(H.getFlag("ParryCooldownMs", 450)) or 450) / 1000, 0.1)
							if (a5 - RT.LastParryAt) < cd then
								return _F
							end
							RT.LastParryAt = a5
							local a6 = H.getPacketRemote()
							if a6 and a6:IsA("RemoteEvent") then
								_pc(a6.FireServer, a6, "Parry")
							end
							local a7 = H.getFlag("ParryKey", "F")
							return H.dispatchKeyTap(a7)
						end
						function a0.setBlockState(a5)
							local a6 = H.getFlag("ParryKey", "F")
							if a5 and not RT.HoldingBlock then
								RT.HoldingBlock = _T
								RT.LastBlockAt = H.nowClock()
								local a7 = _mx((_tn(H.getFlag("BlockHoldMs", 350)) or 350) / 1000, 0.08)
								RT.BlockReleaseAt = RT.LastBlockAt + a7
								H.dispatchKeyHold(a6, _T)
								return _T
							elseif not a5 and RT.HoldingBlock then
								RT.HoldingBlock = _F
								RT.BlockReleaseAt = 0
								H.dispatchKeyHold(a6, _F)
								return _T
							end
							return _F
						end
						function a0.triggerDodge(a5)
							local a6 = H.nowClock()
							local cd = _mx((_tn(H.getFlag("DodgeCooldownMs", 900)) or 900) / 1000, 0.2)
							if (a6 - RT.LastDodgeAt) < cd then
								return _F
							end
							RT.LastDodgeAt = a6
							local a7 = H.getRoot()
							if a7 and a5 then
								local a8 = H.normalizeChoice(H.getFlag("DodgeDirection", "Backward"), "Backward")
								local a9 = -a7.CFrame.LookVector
								if a8 == "Away" then
									local a_ = a7.Position - a5.Position
									if a_.Magnitude > 0.2 then
										a9 = _vn(a_.X, 0, a_.Z).Unit
									end
								elseif a8 == "Left" then
									a9 = -a7.CFrame.RightVector
								elseif a8 == "Right" then
									a9 = a7.CFrame.RightVector
								end
								_pc(function()
									a7.CFrame = a7.CFrame + a9 * 4.5
								end)
							end
							local a8 = H.getFlag("DodgeKey", "Q")
							return H.dispatchKeyTap(a8)
						end
						function a0.scanIncomingThreats()
							local a5 = H.getCharacter()
							local a6 = H.getRoot(a5)
							if not a6 then
								return nil, nil
							end
							local a7 = _tn(H.getFlag("DefenseRange", 24)) or 24
							local a8 = H.getFlag("DetectAnimThreats", _T)
							local a9 = H.getFlag("DetectAttrThreats", _T)
							local a_ = _mx((_tn(H.getFlag("ParryWindowMs", 260)) or 260) / 1000, 0.05)
							local ba = H.nowClock()
							local bc = aZ.collectCandidates("Both")
							for _, bd in _ip(bc) do
								local be = H.getRoot(bd)
								if be then
									local bf = (a6.Position - be.Position).Magnitude
									if bf <= a7 and a4(be, a6) then
										if a9 then
											for _, bi in _ip(a2) do
												local bj = bd:GetAttribute(bi)
												if bj == _T or (type(bj) == "string" and bj ~= "" and bj ~= "Idle") then
													return bd, be, "Attribute:" .. bi
												end
											end
										end
										if a8 then
											local bi = H.getAnimator(bd)
											if bi then
												for _, bj in _ip(bi:GetPlayingAnimationTracks()) do
													local bk = bj.Animation
													local bl = (bk and bk.Name) or bj.Name or ""
													if
														a3(bl)
														or (
															bj.Priority == Enum.AnimationPriority.Action
															or bj.Priority == Enum.AnimationPriority.Action2
															or bj.Priority == Enum.AnimationPriority.Action3
															or bj.Priority == Enum.AnimationPriority.Action4
														)
													then
														local bm = bj.TimePosition
														if bm >= 0.01 and bm <= a_ then
															local bn = RT.SeenThreatTracks[bj]
															if not bn or (ba - bn) > 0.65 then
																RT.SeenThreatTracks[bj] = ba
																return bd, be, "Anim:" .. _ts(bl)
															end
														end
													end
												end
											end
										end
									end
								end
							end
							return nil, nil, nil
						end
						function a0.step()
							local a5 = H.nowClock()
							if RT.HoldingBlock and a5 >= RT.BlockReleaseAt then
								a0.setBlockState(_F)
							end
							local a6 = H.getFlag("AutoParry", _F)
							local a7 = H.getFlag("AutoBlock", _F)
							local a8 = H.getFlag("AutoDodge", _F)
							if not a6 and not a7 and not a8 then
								return
							end
							local a9, a_ = a0.scanIncomingThreats()
							if not a9 or not a_ then
								return
							end
							if a6 and a0.triggerParry() then
								return
							end
							if a8 and a0.triggerDodge(a_) then
								return
							end
							if a7 then
								a0.setBlockState(_T)
							end
						end
						aY.DefenseEngine = a0
					end
					do
						local H = aY.Helpers
						local RT = aY.Runtime
						local aZ = aY.TargetEngine
						local a0 = {}
						local function a1(a2, a3)
							if not a2 then
								return _F
							end
							local a4 = H.getFlag("AimbotKeybind", nil)
							local a5 = aJ and aJ.Options
							if a5 and type(a5.AimbotKeybind) == "table" and a5.AimbotKeybind.Value ~= nil then
								a4 = a5.AimbotKeybind.Value
							end
							if _tf(a4) == "EnumItem" then
								return a2.KeyCode == a4 or a2.UserInputType == a4
							end
							if type(a4) == "string" and a4 ~= "" then
								local kc = Enum.KeyCode[a4]
								local a6 = Enum.UserInputType[a4]
								if kc and a2.KeyCode == kc then
									return _T
								end
								if a6 and a2.UserInputType == a6 then
									return _T
								end
							end
							if a3 then
								return a2.UserInputType == Enum.UserInputType.MouseButton2
							end
							return _F
						end
						function a0.bindInputListeners()
							if not aR then
								return
							end
							H.trackConn(
								"AimbotInputBegan",
								aR.InputBegan:Connect(function(a2, a3)
									if a3 or (aJ and aJ.Binding) then
										return
									end
									local a4 = H.normalizeChoice(H.getFlag("AimbotMode", "Hold"), "Hold")
									if a4 == "Hold" then
										if a1(a2, _T) then
											RT.AimbotKeyHeld = _T
										end
									elseif a4 == "Toggle" then
										if a1(a2, _F) then
											RT.AimbotToggleActive = not RT.AimbotToggleActive
										end
									end
								end)
							)
							H.trackConn(
								"AimbotInputEnded",
								aR.InputEnded:Connect(function(a2)
									local a3 = H.normalizeChoice(H.getFlag("AimbotMode", "Hold"), "Hold")
									if a3 == "Hold" and a1(a2, _T) then
										RT.AimbotKeyHeld = _F
									end
								end)
							)
						end
						function a0.isAimbotActiveNow()
							if not H.getFlag("AimbotEnabled", _F) then
								return _F
							end
							local a2 = H.normalizeChoice(H.getFlag("AimbotMode", "Hold"), "Hold")
							if a2 == "Always" then
								return _T
							elseif a2 == "Toggle" then
								return RT.AimbotToggleActive
							end
							if RT.AimbotKeyHeld then
								return _T
							end
							if aR then
								local ok, a3 = _pc(aR.IsMouseButtonPressed, aR, Enum.UserInputType.MouseButton2)
								if ok and a3 then
									return _T
								end
							end
							return _F
						end
						function a0.ensureDrawings()
							local a2 = H.resolveGlobal("Drawing")
							if
								not a2
								or (type(a2) ~= "table" and type(a2) ~= "userdata")
								or type(a2.new) ~= "function"
							then
								return nil, nil
							end
							if not RT.FovCircle then
								H.safeCall("AimEngine.CreateFOVCircle", function()
									local c = a2.new("Circle")
									c.Thickness = _tn(H.getFlag("FOVThickness", 1.5)) or 1.5
									c.Color = H.getFlag("FOVColor", _cr(0, 210, 255))
									c.Filled = _F
									c.NumSides = _tn(H.getFlag("FOVSides", 64)) or 64
									c.Visible = _F
									RT.FovCircle = c
								end)
							end
							if not RT.TargetSnapline and H.getFlag("AimbotSnapline", _F) then
								H.safeCall("AimEngine.CreateSnapline", function()
									local l = a2.new("Line")
									l.Thickness = 1.2
									l.Color = H.getFlag("FOVColor", _cr(0, 210, 255))
									l.Visible = _F
									RT.TargetSnapline = l
								end)
							end
							return RT.FovCircle, RT.TargetSnapline
						end
						function a0.destroyDrawings()
							if RT.FovCircle then
								_pc(function()
									RT.FovCircle:Remove()
								end)
								RT.FovCircle = nil
							end
							if RT.TargetSnapline then
								_pc(function()
									RT.TargetSnapline:Remove()
								end)
								RT.TargetSnapline = nil
							end
						end
						function a0.restoreAutoRotate()
							if RT.OrigAutoRotateHum and RT.OrigAutoRotateHum.Parent and RT.OrigAutoRotate ~= nil then
								_pc(function()
									RT.OrigAutoRotateHum.AutoRotate = RT.OrigAutoRotate
								end)
							end
							RT.OrigAutoRotate = nil
							RT.OrigAutoRotateHum = nil
						end
						function a0.stepAimbot(dt)
							local a2 = H.getCamera()
							local a3 = H.getFlag("ShowFOV", _F)
							local a4 = H.getFlag("AimbotSnapline", _F)
							local a5 = H.getFlag("AimbotEnabled", _F)
							if a3 or a4 then
								a0.ensureDrawings()
							end
							local a6 = aR and aR:GetMouseLocation() or (a2 and a2.ViewportSize * 0.5) or _V2.zero
							local a7 = aZ.getFOVRadiusPixels()
							if RT.FovCircle then
								RT.FovCircle.Visible = (a5 and a3) == _T
								RT.FovCircle.Radius = a7
								RT.FovCircle.Position = a6
								RT.FovCircle.Color = H.getFlag("FOVColor", _cr(0, 210, 255))
								RT.FovCircle.Thickness = _tn(H.getFlag("FOVThickness", 1.5)) or 1.5
							end
							if not a5 or not a2 then
								if RT.TargetSnapline then
									RT.TargetSnapline.Visible = _F
								end
								return
							end
							local a8, a9 = aZ.getBestTarget({ fovRadius = a7, aimPart = H.getFlag("AimPart", "Head") })
							RT.LastAimTarget = a9
							if RT.TargetSnapline then
								if a4 and a8 then
									local vp, a_ = a2:WorldToViewportPoint(a8.Position)
									if a_ then
										RT.TargetSnapline.From = a6
										RT.TargetSnapline.To = _v2(vp.X, vp.Y)
										RT.TargetSnapline.Color = H.getFlag("FOVColor", _cr(0, 210, 255))
										RT.TargetSnapline.Visible = _T
									else
										RT.TargetSnapline.Visible = _F
									end
								else
									RT.TargetSnapline.Visible = _F
								end
							end
							if not a0.isAimbotActiveNow() or not a8 then
								return
							end
							local a_ = _tn(H.getFlag("AimbotXOffset", 0)) or 0
							local ba = _tn(H.getFlag("AimbotYOffset", 0)) or 0
							local bc = aZ.predictPosition(a8, dt)
							local bd = bc + _vn(a_, ba, 0)
							local be = H.normalizeChoice(H.getFlag("AimbotMethod", "Camera"), "Camera")
							local bf = _mc(_tn(H.getFlag("AimbotSens", 0.45)) or 0.45, 0.02, 1.0)
							local bi = _mc(_tn(H.getFlag("AimbotSmoothing", 0.35)) or 0.35, 0.0, 0.95)
							local bj = H.resolveGlobal("mousemoverel")
							if be == "Mouse" and type(bj) == "function" then
								local vp, bk = a2:WorldToViewportPoint(bd)
								if bk then
									local bl = _mc(bf * (1 - bi * 0.65), 0.03, 1.0)
									local dx = (vp.X - a6.X) * bl
									local dy = (vp.Y - a6.Y) * bl
									_pc(bj, dx, dy)
								end
							else
								local bk = _CF.lookAt(a2.CFrame.Position, bd)
								local bl = _mc(bf * (1 - bi * 0.5), 0.04, 1.0)
								if dt and dt > 0 and bi > 0.01 then
									local bm = (1 - bi) * 24
									bl = _mc(1 - math.exp(-bm * dt) * (1 - bf * 0.5), 0.04, 1.0)
								end
								a2.CFrame = a2.CFrame:Lerp(bk, bl)
							end
						end
						function a0.stepFaceLock()
							if not H.getFlag("FaceLockEnabled", _F) then
								a0.restoreAutoRotate()
								RT.StickyFaceTarget = nil
								return
							end
							local a2 = H.getCharacter()
							local a3 = H.getRoot(a2)
							local a4 = H.getHumanoid(a2)
							if not a3 or not a4 or a4.Health <= 0 then
								a0.restoreAutoRotate()
								return
							end
							if RT.OrigAutoRotateHum ~= a4 then
								RT.OrigAutoRotateHum = a4
								RT.OrigAutoRotate = a4.AutoRotate
							end
							a4.AutoRotate = _F
							local a5 = _tn(H.getFlag("FaceLockRange", 120)) or 120
							local a6 = H.getFlag("FaceLockSticky", _T)
							local a7 = nil
							if a6 and RT.StickyFaceTarget and H.isCharacterAlive(RT.StickyFaceTarget) then
								local sr = H.getRoot(RT.StickyFaceTarget)
								if sr and (a3.Position - sr.Position).Magnitude <= a5 * 1.25 then
									a7 = RT.StickyFaceTarget
								else
									RT.StickyFaceTarget = nil
								end
							end
							if not a7 then
								local a8 = H.normalizeChoice(H.getFlag("FaceLockTargets", "Players"), "Players")
								local a9 = aZ.collectCandidates(a8)
								local a_ = a5
								for _, ba in _ip(a9) do
									local r = H.getRoot(ba)
									if r then
										local d = (a3.Position - r.Position).Magnitude
										if d < a_ then
											a_ = d
											a7 = ba
										end
									end
								end
								if a6 then
									RT.StickyFaceTarget = a7
								end
							end
							if a7 then
								local a8 = H.getRoot(a7)
								if a8 then
									local a9 = H.getFlag("FaceLockVert", _F)
									local a_ = a9 and a8.Position or _vn(a8.Position.X, a3.Position.Y, a8.Position.Z)
									if (a_ - a3.Position).Magnitude > 0.1 then
										local ba = _mc(_tn(H.getFlag("FaceLockSmooth", 0.35)) or 0.35, 0.05, 1.0)
										a3.CFrame = a3.CFrame:Lerp(_CF.lookAt(a3.Position, a_), ba)
									end
								end
							end
						end
						aY.AimEngine = a0
					end
					do
						local H = aY.Helpers
						local RT = aY.Runtime
						local aZ = aY.TargetEngine
						local a0 = aY.MeleeEngine
						local a1 = {}
						local a2 = { "Recoil", "Kick", "Shake", "Sway", "CameraKick", "CameraRecoil" }
						local a3 = { "Spread", "Bloom", "Deviation", "Inaccuracy", "PelletSpread" }
						local function a4(a5, a6, a7)
							if not a5 or not a5:IsA("BasePart") then
								return
							end
							if not RT.HitboxBackups[a5] then
								RT.HitboxBackups[a5] = {
									Size = a5.Size,
									Transparency = a5.Transparency,
									CanCollide = a5.CanCollide,
									Massless = a5.Massless,
								}
							end
							a5.Size = _vn(a6, a6, a6)
							a5.Transparency = a7
							a5.CanCollide = _F
							a5.Massless = _T
						end
						function a1.restoreHitboxes()
							for a5, a6 in _pr(RT.HitboxBackups) do
								if a5 and a5.Parent then
									_pc(function()
										a5.Size = a6.Size
										a5.Transparency = a6.Transparency
										a5.CanCollide = a6.CanCollide
										a5.Massless = a6.Massless
									end)
								end
								RT.HitboxBackups[a5] = nil
							end
						end
						function a1.updateHitboxes()
							if not H.getFlag("HitboxEnabled", _F) then
								if next(RT.HitboxBackups) ~= nil then
									a1.restoreHitboxes()
								end
								return
							end
							local a5 = _mc(_tn(H.getFlag("HitboxSize", 6)) or 6, 2, 40)
							local a6 = _mc(_tn(H.getFlag("HitboxTransparency", 0.7)) or 0.7, 0, 1)
							local a7 =
								H.normalizeChoice(H.getFlag("HitboxPart", "HumanoidRootPart"), "HumanoidRootPart")
							local a8 = H.normalizeChoice(H.getFlag("HitboxTargets", "Mobs"), "Mobs")
							local a9 = aZ.collectCandidates(a8)
							local a_ = {}
							for _, ba in _ip(a9) do
								local bc = aZ.resolveTargetPart(ba, a7)
								if bc then
									a_[bc] = _T
									a4(bc, a5, a6)
								end
							end
							for ba, bc in _pr(RT.HitboxBackups) do
								if not a_[ba] or not ba.Parent then
									if ba and ba.Parent then
										_pc(function()
											ba.Size = bc.Size
											ba.Transparency = bc.Transparency
											ba.CanCollide = bc.CanCollide
											ba.Massless = bc.Massless
										end)
									end
									RT.HitboxBackups[ba] = nil
								end
							end
						end
						local function a5(a6, a7)
							local a8 = _slw(_ts(a6))
							for _, kw in _ip(a7) do
								if _sfi(a8, _slw(kw), 1, _T) then
									return _T
								end
							end
							return _F
						end
						function a1.restoreWeaponMods()
							for a6, a7 in _pr(RT.WeaponModBackups) do
								if type(a7) == "table" then
									if a7.kind == "Attr" then
										local a8 = a7.obj
										if a8 and a8.Parent then
											_pc(function()
												a8:SetAttribute(a7.attr, a7.orig)
											end)
										end
									elseif a7.kind == "Value" then
										if a6 and _tf(a6) == "Instance" and a6.Parent then
											_pc(function()
												a6.Value = a7.orig
											end)
										end
									end
								end
								RT.WeaponModBackups[a6] = nil
							end
						end
						function a1.applyWeaponModifiers()
							local a6 = H.getFlag("NoRecoil", _F)
							local a7 = H.getFlag("NoSpread", _F)
							if not a6 and not a7 then
								if next(RT.WeaponModBackups) ~= nil then
									a1.restoreWeaponMods()
								end
								return
							end
							local a8 = H.getEquippedTool()
							if not a8 then
								return
							end
							local a9 = _mc(_tn(H.getFlag("RecoilScale", 0)) or 0, 0, 1)
							local a_ = _mc(_tn(H.getFlag("SpreadScale", 0)) or 0, 0, 1)
							for ba, bc in _pr(a8:GetAttributes()) do
								if type(bc) == "number" then
									local bd = nil
									if a6 and a5(ba, a2) then
										bd = a9
									elseif a7 and a5(ba, a3) then
										bd = a_
									end
									if bd ~= nil then
										local be, bf = _pc(a8.GetDebugId, a8)
										local bi = (be and bf and _ts(bf) or _ts(a8)) .. ":" .. ba
										if not RT.WeaponModBackups[bi] then
											RT.WeaponModBackups[bi] = { kind = "Attr", obj = a8, attr = ba, orig = bc }
										end
										local bj = RT.WeaponModBackups[bi].orig
										_pc(function()
											a8:SetAttribute(ba, bj * bd)
										end)
									end
								end
							end
							for _, ba in _ip(a8:GetDescendants()) do
								if ba:IsA("NumberValue") or ba:IsA("IntValue") then
									local bc = nil
									if a6 and a5(ba.Name, a2) then
										bc = a9
									elseif a7 and a5(ba.Name, a3) then
										bc = a_
									end
									if bc ~= nil then
										if not RT.WeaponModBackups[ba] then
											RT.WeaponModBackups[ba] = { kind = "Value", orig = ba.Value }
										end
										local bd = RT.WeaponModBackups[ba].orig
										if ba:IsA("IntValue") then
											ba.Value = _mf(bd * bc)
										else
											ba.Value = bd * bc
										end
									end
								end
							end
						end
						function a1.getSilentAimHit()
							if not H.getFlag("SilentAimEnabled", _F) then
								RT.LastSilentTarget = nil
								return nil, nil
							end
							local a6 = _mc(_tn(H.getFlag("SilentAimHitChance", 100)) or 100, 1, 100)
							if a6 < 100 and math.random(1, 100) > a6 then
								return nil, nil
							end
							local a7 = _tn(H.getFlag("SilentAimFOV", 160)) or 160
							local a8 = H.normalizeChoice(H.getFlag("SilentAimPart", "Head"), "Head")
							local a9, a_ = aZ.getBestTarget({ fovRadius = a7, aimPart = a8 })
							RT.LastSilentTarget = a_
							if not a9 then
								return nil, nil
							end
							local ba = aZ.predictPosition(a9, 0)
							return a9, ba
						end
						function a1.installSilentAimHook()
							if RT.SilentHookInstalled then
								return _T
							end
							local a6 = H.resolveGlobal("hookmetamethod")
							local a7 = H.resolveGlobal("getnamecallmethod")
							local a8 = H.resolveGlobal("checkcaller")
							local a9 = H.resolveGlobal("newcclosure")
							if type(a6) ~= "function" or type(a7) ~= "function" then
								return _F
							end
							local a_ = type(a9) == "function" and a9 or function(f)
								return f
							end
							local ok, ba = _pc(function()
								return a6(
									game,
									"__namecall",
									a_(function(self, ...)
										local bc = type(a8) == "function" and a8()
										if not bc and not S.Unloaded and H.getFlag("SilentAimEnabled", _F) then
											local bd = _ts(a7())
											if
												self == workspace
												and (
													bd == "FindPartOnRayWithIgnoreList"
													or bd == "FindPartOnRay"
													or bd == "Raycast"
												)
											then
												local be, bf = a1.getSilentAimHit()
												if be and bf then
													if bd == "Raycast" then
														local bi, _, bj = ...
														if _tf(bi) == "Vector3" then
															local bk = (bf - bi)
															if bk.Magnitude > 0.05 then
																return RT.OrigNamecall(
																	self,
																	bi,
																	bk.Unit * (bk.Magnitude + 4),
																	bj
																)
															end
														end
													else
														local bi = ...
														if _tf(bi) == "Ray" then
															local bj = bf - bi.Origin
															if bj.Magnitude > 0.05 then
																local bk = { ... }
																bk[1] = Ray.new(bi.Origin, bj.Unit * (bj.Magnitude + 4))
																return RT.OrigNamecall(self, table.unpack(bk))
															end
														end
													end
												end
											end
										end
										return RT.OrigNamecall(self, ...)
									end)
								)
							end)
							if ok and type(ba) == "function" then
								RT.OrigNamecall = ba
								RT.SilentHookInstalled = _T
								return _T
							end
							return _F
						end
						function a1.uninstallSilentAimHook()
							if not RT.SilentHookInstalled then
								return
							end
							local a6 = H.resolveGlobal("hookmetamethod")
							if type(a6) == "function" and type(RT.OrigNamecall) == "function" then
								_pc(a6, game, "__namecall", RT.OrigNamecall)
							end
							RT.OrigNamecall = nil
							RT.SilentHookInstalled = _F
						end
						function a1.stepTriggerbot()
							if not H.getFlag("TriggerbotEnabled", _F) then
								RT.TriggerHoverStart = 0
								RT.TriggerLastTarget = nil
								return
							end
							if H.getFlag("TriggerbotHoldOnly", _F) then
								local a6 = RT.AimbotKeyHeld
								if not a6 and aR then
									local ok, a7 = _pc(aR.IsMouseButtonPressed, aR, Enum.UserInputType.MouseButton2)
									a6 = ok and a7
								end
								if not a6 then
									RT.TriggerHoverStart = 0
									RT.TriggerLastTarget = nil
									return
								end
							end
							local a6 = H.getCamera()
							local a7 = H.getCharacter()
							if not a6 or not a7 or not workspace then
								return
							end
							local a8 = aR and aR:GetMouseLocation() or (a6.ViewportSize * 0.5)
							local a9 = a6:ViewportPointToRay(a8.X, a8.Y)
							local a_ = _RP.new()
							a_.FilterType = Enum.RaycastFilterType.Exclude
							a_.FilterDescendantsInstances = { a7, a6 }
							local ba = nil
							local bc = workspace:Raycast(a9.Origin, a9.Direction * 1000, a_)
							if bc and bc.Instance then
								local bd = bc.Instance:FindFirstAncestorOfClass("Model")
								if bd and H.isCharacterAlive(bd) then
									local be = aO and aO:GetPlayerFromCharacter(bd)
									if be then
										local bf = H.getFlag("TeamCheck", _F)
										if be ~= aV and not (bf and aV and aV.Team and be.Team == aV.Team) then
											ba = bd
										end
									elseif not H.getFlag("AimbotPlayers", _T) or H.getFlag("AimbotMobs", _F) then
										ba = bd
									end
								end
							end
							if not ba then
								local bd = _tn(H.getFlag("TriggerbotFOV", 45)) or 45
								local _, be = aZ.getBestTarget({ fovRadius = bd, visibleOnly = _T })
								ba = be
							end
							local bd = H.nowClock()
							if not ba then
								RT.TriggerHoverStart = 0
								RT.TriggerLastTarget = nil
								return
							end
							if RT.TriggerLastTarget ~= ba then
								RT.TriggerLastTarget = ba
								RT.TriggerHoverStart = bd
								return
							end
							local be = _mx((_tn(H.getFlag("TriggerbotDelayMs", 65)) or 65) / 1000, 0)
							local bf = _mx((_tn(H.getFlag("TriggerbotCooldownMs", 140)) or 140) / 1000, 0.04)
							if (bd - RT.TriggerHoverStart) >= be and (bd - RT.LastTriggerAt) >= bf then
								RT.LastTriggerAt = bd
								a0.fireM1()
							end
						end
						function a1.step()
							a1.updateHitboxes()
							a1.applyWeaponModifiers()
							if H.getFlag("SilentAimEnabled", _F) and not RT.SilentHookInstalled then
								a1.installSilentAimHook()
							end
							a1.stepTriggerbot()
						end
						aY.WeaponEngine = a1
					end
					do
						local H = aY.Helpers
						local RT = aY.Runtime
						local aZ = aY.TargetEngine
						local a0 = aY.MeleeEngine
						local a1 = aY.DefenseEngine
						local a2 = aY.WeaponEngine
						if aW then
							local a3 = H.hasMissingControl("M1Delay")
								or H.hasMissingControl("KillAuraRange")
								or H.hasMissingControl("SkillRotationEnabled")
							if a3 then
								local a4 = aW:AddGroupbox("Combo, Aura & Skill Rotation", "zap")
								if H.hasMissingControl("M1Delay") then
									a4:AddSlider("M1Delay", {
										Text = "M1 Swing Delay",
										Description = "Delay between automatic melee swings",
										Default = 0.14,
										Min = 0.05,
										Max = 0.60,
										Decimals = 2,
										Suffix = "s",
										Callback = function(v)
											H.setFlagState("M1Delay", _tn(v) or 0.14)
										end,
									})
								end
								if H.hasMissingControl("KillAuraRange") then
									a4:AddSlider("KillAuraRange", {
										Text = "Kill Aura Range",
										Description = "Maximum melee detection range",
										Default = 22,
										Min = 5,
										Max = 65,
										Decimals = 0,
										Suffix = "m",
										Callback = function(v)
											H.setFlagState("KillAuraRange", _tn(v) or 22)
										end,
									})
								end
								if H.hasMissingControl("KillAuraTargets") then
									a4:AddDropdown("KillAuraTargets", {
										Text = "Kill Aura Targets",
										Values = { "Mobs", "Players", "Both" },
										Default = "Mobs",
										Callback = function(v)
											H.setFlagState("KillAuraTargets", H.normalizeChoice(v, "Mobs"))
										end,
									})
								end
								if H.hasMissingControl("KillAuraFaceTarget") then
									a4:AddToggle("KillAuraFaceTarget", {
										Text = "Face Aura Target",
										Description = "Turns toward the nearest Kill Aura target",
										Default = _F,
										Callback = function(v)
											H.setFlagState("KillAuraFaceTarget", v == _T)
										end,
									})
								end
								if H.hasMissingControl("SkillRotationEnabled") then
									a4:AddToggle("SkillRotationEnabled", {
										Text = "Auto Skill Rotation",
										Description = "Cycles skill hotkeys when enemies are nearby",
										Default = _F,
										Callback = function(v)
											H.setFlagState("SkillRotationEnabled", v == _T)
										end,
									})
								end
								if H.hasMissingControl("SkillRotationKeys") then
									a4:AddInput("SkillRotationKeys", {
										Text = "Rotation Keys",
										Default = "Z,X,C,V",
										Placeholder = "Z,X,C,V",
										Callback = function(v)
											H.setFlagState("SkillRotationKeys", _ts(v or "Z,X,C,V"))
										end,
									})
								end
								if H.hasMissingControl("SkillRotationInterval") then
									a4:AddSlider("SkillRotationInterval", {
										Text = "Rotation Interval",
										Default = 0.45,
										Min = 0.15,
										Max = 3.00,
										Decimals = 2,
										Suffix = "s",
										Callback = function(v)
											H.setFlagState("SkillRotationInterval", _tn(v) or 0.45)
										end,
									})
								end
								if H.hasMissingControl("SkillRotationCooldown") then
									a4:AddSlider("SkillRotationCooldown", {
										Text = "Per-Skill Cooldown",
										Default = 3.5,
										Min = 0.5,
										Max = 15.0,
										Decimals = 1,
										Suffix = "s",
										Callback = function(v)
											H.setFlagState("SkillRotationCooldown", _tn(v) or 3.5)
										end,
									})
								end
								if H.hasMissingControl("SkillRotationRange") then
									a4:AddSlider("SkillRotationRange", {
										Text = "Skill Trigger Range",
										Default = 45,
										Min = 10,
										Max = 120,
										Decimals = 0,
										Suffix = "m",
										Callback = function(v)
											H.setFlagState("SkillRotationRange", _tn(v) or 45)
										end,
									})
								end
							end
							local a4 = H.hasMissingControl("AutoParry")
								or H.hasMissingControl("AutoBlock")
								or H.hasMissingControl("AutoDodge")
							if a4 then
								local a5 = aW:AddGroupbox("Parry, Block & Dodge Detection", "shield")
								if H.hasMissingControl("AutoParry") then
									a5:AddToggle("AutoParry", {
										Text = "Auto Parry",
										Description = "Parries incoming melee windups and danger states",
										Default = _F,
										Callback = function(v)
											H.setFlagState("AutoParry", v == _T)
										end,
									})
								end
								if H.hasMissingControl("AutoBlock") then
									a5:AddToggle("AutoBlock", {
										Text = "Auto Block",
										Description = "Holds block against nearby attack windups",
										Default = _F,
										Callback = function(v)
											H.setFlagState("AutoBlock", v == _T)
											if not v then
												a1.setBlockState(_F)
											end
										end,
									})
								end
								if H.hasMissingControl("AutoDodge") then
									a5:AddToggle("AutoDodge", {
										Text = "Auto Dodge",
										Description = "Dashes away when an attack windup is detected",
										Default = _F,
										Callback = function(v)
											H.setFlagState("AutoDodge", v == _T)
										end,
									})
								end
								if H.hasMissingControl("DefenseRange") then
									a5:AddSlider("DefenseRange", {
										Text = "Detection Range",
										Default = 24,
										Min = 8,
										Max = 60,
										Decimals = 0,
										Suffix = "m",
										Callback = function(v)
											H.setFlagState("DefenseRange", _tn(v) or 24)
										end,
									})
								end
								if H.hasMissingControl("ParryWindowMs") then
									a5:AddSlider("ParryWindowMs", {
										Text = "Parry Timing Window",
										Default = 260,
										Min = 80,
										Max = 600,
										Decimals = 0,
										Suffix = "ms",
										Callback = function(v)
											H.setFlagState("ParryWindowMs", _tn(v) or 260)
										end,
									})
								end
								if H.hasMissingControl("BlockHoldMs") then
									a5:AddSlider("BlockHoldMs", {
										Text = "Block Hold Duration",
										Default = 350,
										Min = 100,
										Max = 1200,
										Decimals = 0,
										Suffix = "ms",
										Callback = function(v)
											H.setFlagState("BlockHoldMs", _tn(v) or 350)
										end,
									})
								end
								if H.hasMissingControl("ParryKey") then
									a5:AddDropdown("ParryKey", {
										Text = "Parry / Block Key",
										Values = { "F", "G", "C", "RMB" },
										Default = "F",
										Callback = function(v)
											H.setFlagState("ParryKey", H.normalizeChoice(v, "F"))
										end,
									})
								end
								if H.hasMissingControl("DodgeKey") then
									a5:AddDropdown("DodgeKey", {
										Text = "Dodge Key",
										Values = { "Q", "LeftShift", "LeftControl", "E" },
										Default = "Q",
										Callback = function(v)
											H.setFlagState("DodgeKey", H.normalizeChoice(v, "Q"))
										end,
									})
								end
								if H.hasMissingControl("DodgeDirection") then
									a5:AddDropdown("DodgeDirection", {
										Text = "Dodge Direction",
										Values = { "Backward", "Away", "Left", "Right" },
										Default = "Backward",
										Callback = function(v)
											H.setFlagState("DodgeDirection", H.normalizeChoice(v, "Backward"))
										end,
									})
								end
							end
							local a5 = H.hasMissingControl("HitboxEnabled")
								or H.hasMissingControl("NoRecoil")
								or H.hasMissingControl("NoSpread")
							if a5 then
								local a6 = aW:AddGroupbox("Hitbox & Weapon Modifiers", "box")
								if H.hasMissingControl("HitboxEnabled") then
									a6:AddToggle("HitboxEnabled", {
										Text = "Hitbox Expander",
										Description = "Expands enemy target hitboxes for easier hits",
										Default = _F,
										Callback = function(v)
											H.setFlagState("HitboxEnabled", v == _T)
											if not v then
												a2.restoreHitboxes()
											end
										end,
									})
								end
								if H.hasMissingControl("HitboxSize") then
									a6:AddSlider("HitboxSize", {
										Text = "Hitbox Size",
										Default = 6,
										Min = 2,
										Max = 30,
										Decimals = 1,
										Callback = function(v)
											H.setFlagState("HitboxSize", _tn(v) or 6)
										end,
									})
								end
								if H.hasMissingControl("HitboxTransparency") then
									a6:AddSlider("HitboxTransparency", {
										Text = "Hitbox Transparency",
										Default = 0.7,
										Min = 0,
										Max = 1,
										Decimals = 2,
										Callback = function(v)
											H.setFlagState("HitboxTransparency", _tn(v) or 0.7)
										end,
									})
								end
								if H.hasMissingControl("HitboxPart") then
									a6:AddDropdown("HitboxPart", {
										Text = "Hitbox Part",
										Values = { "HumanoidRootPart", "Head", "Torso" },
										Default = "HumanoidRootPart",
										Callback = function(v)
											H.setFlagState("HitboxPart", H.normalizeChoice(v, "HumanoidRootPart"))
										end,
									})
								end
								if H.hasMissingControl("HitboxTargets") then
									a6:AddDropdown("HitboxTargets", {
										Text = "Hitbox Targets",
										Values = { "Mobs", "Players", "Both" },
										Default = "Mobs",
										Callback = function(v)
											H.setFlagState("HitboxTargets", H.normalizeChoice(v, "Mobs"))
										end,
									})
								end
								if H.hasMissingControl("NoRecoil") then
									a6:AddToggle("NoRecoil", {
										Text = "Recoil Modifier",
										Description = "Scales or removes weapon recoil attributes",
										Default = _F,
										Callback = function(v)
											H.setFlagState("NoRecoil", v == _T)
											if not v and not H.getFlag("NoSpread", _F) then
												a2.restoreWeaponMods()
											end
										end,
									})
								end
								if H.hasMissingControl("RecoilScale") then
									a6:AddSlider("RecoilScale", {
										Text = "Recoil Multiplier",
										Default = 0,
										Min = 0,
										Max = 1,
										Decimals = 2,
										Callback = function(v)
											H.setFlagState("RecoilScale", _tn(v) or 0)
										end,
									})
								end
								if H.hasMissingControl("NoSpread") then
									a6:AddToggle("NoSpread", {
										Text = "Spread Modifier",
										Description = "Scales or removes weapon spread/bloom values",
										Default = _F,
										Callback = function(v)
											H.setFlagState("NoSpread", v == _T)
											if not v and not H.getFlag("NoRecoil", _F) then
												a2.restoreWeaponMods()
											end
										end,
									})
								end
								if H.hasMissingControl("SpreadScale") then
									a6:AddSlider("SpreadScale", {
										Text = "Spread Multiplier",
										Default = 0,
										Min = 0,
										Max = 1,
										Decimals = 2,
										Callback = function(v)
											H.setFlagState("SpreadScale", _tn(v) or 0)
										end,
									})
								end
							end
						end
						if aX then
							local a3 = H.hasMissingControl("VisibleOnly")
								or H.hasMissingControl("AimbotXOffset")
								or H.hasMissingControl("AimbotYOffset")
								or H.hasMissingControl("AimbotPredict")
							if a3 then
								local a4 = aX:AddGroupbox("Precision, Prediction & Visibility", "sliders")
								if H.hasMissingControl("VisibleOnly") then
									a4:AddToggle("VisibleOnly", {
										Text = "Visible Only",
										Description = "Only targets enemies in direct line of sight",
										Default = _F,
										Callback = function(v)
											H.setFlagState("VisibleOnly", v == _T)
										end,
									})
								end
								if H.hasMissingControl("AimbotMobs") then
									a4:AddToggle("AimbotMobs", {
										Text = "Target Mobs",
										Description = "Includes NPCs and Hollows in aimbot targeting",
										Default = _F,
										Callback = function(v)
											H.setFlagState("AimbotMobs", v == _T)
										end,
									})
								end
								if H.hasMissingControl("TargetPriority") then
									a4:AddDropdown("TargetPriority", {
										Text = "Target Priority",
										Values = { "Crosshair", "Distance", "Health", "Angle" },
										Default = "Crosshair",
										Callback = function(v)
											H.setFlagState("TargetPriority", H.normalizeChoice(v, "Crosshair"))
										end,
									})
								end
								if H.hasMissingControl("AimbotXOffset") then
									a4:AddSlider("AimbotXOffset", {
										Text = "X Offset",
										Description = "Shifts the aim point sideways",
										Default = 0,
										Min = -5,
										Max = 5,
										Decimals = 2,
										Callback = function(v)
											H.setFlagState("AimbotXOffset", _tn(v) or 0)
										end,
									})
								end
								if H.hasMissingControl("AimbotYOffset") then
									a4:AddSlider("AimbotYOffset", {
										Text = "Y Offset",
										Description = "Shifts the aim point vertically",
										Default = 0,
										Min = -5,
										Max = 5,
										Decimals = 2,
										Callback = function(v)
											H.setFlagState("AimbotYOffset", _tn(v) or 0)
										end,
									})
								end
								if H.hasMissingControl("AimbotSmoothing") then
									a4:AddSlider("AimbotSmoothing", {
										Text = "Smoothing",
										Description = "Turns smoothly instead of snapping",
										Default = 0.35,
										Min = 0,
										Max = 0.95,
										Decimals = 2,
										Callback = function(v)
											H.setFlagState("AimbotSmoothing", _tn(v) or 0.35)
										end,
									})
								end
								if H.hasMissingControl("AimbotPredict") then
									a4:AddToggle("AimbotPredict", {
										Text = "Velocity Prediction",
										Description = "Leads moving targets based on velocity",
										Default = _F,
										Callback = function(v)
											H.setFlagState("AimbotPredict", v == _T)
										end,
									})
								end
								if H.hasMissingControl("PredictStrength") then
									a4:AddSlider("PredictStrength", {
										Text = "Prediction Scale",
										Default = 1.0,
										Min = 0.1,
										Max = 2.5,
										Decimals = 2,
										Callback = function(v)
											H.setFlagState("PredictStrength", _tn(v) or 1.0)
										end,
									})
								end
								if H.hasMissingControl("ProjectileSpeed") then
									a4:AddSlider("ProjectileSpeed", {
										Text = "Projectile Speed",
										Default = 320,
										Min = 40,
										Max = 1500,
										Decimals = 0,
										Callback = function(v)
											H.setFlagState("ProjectileSpeed", _tn(v) or 320)
										end,
									})
								end
								if H.hasMissingControl("DynamicFOV") then
									a4:AddToggle("DynamicFOV", {
										Text = "Dynamic FOV Scale",
										Default = _T,
										Callback = function(v)
											H.setFlagState("DynamicFOV", v == _T)
										end,
									})
								end
								if H.hasMissingControl("AimbotSnapline") then
									a4:AddToggle("AimbotSnapline", {
										Text = "Target Snapline",
										Default = _F,
										Callback = function(v)
											H.setFlagState("AimbotSnapline", v == _T)
											if not v and RT.TargetSnapline then
												RT.TargetSnapline.Visible = _F
											end
										end,
									})
								end
								if H.hasMissingControl("FOVColor") then
									a4:AddColorPicker("FOVColor", {
										Text = "FOV Circle Color",
										Default = _cr(0, 210, 255),
										Callback = function(c)
											H.setFlagState("FOVColor", c)
										end,
									})
								end
							end
							local a4 = H.hasMissingControl("FaceLockSticky")
								or H.hasMissingControl("FaceLockVert")
								or H.hasMissingControl("FaceLockRange")
							if a4 then
								local a5 = aX:AddGroupbox("Face Lock & Target Lock", "lock")
								if H.hasMissingControl("FaceLockSticky") then
									a5:AddToggle("FaceLockSticky", {
										Text = "Sticky Target",
										Description = "Stays on one target until it's gone",
										Default = _T,
										Callback = function(v)
											H.setFlagState("FaceLockSticky", v == _T)
											RT.StickyFaceTarget = nil
										end,
									})
								end
								if H.hasMissingControl("FaceLockVert") then
									a5:AddToggle("FaceLockVert", {
										Text = "Vertical Tilt",
										Description = "Also tilts you up and down at the target",
										Default = _F,
										Callback = function(v)
											H.setFlagState("FaceLockVert", v == _T)
										end,
									})
								end
								if H.hasMissingControl("FaceLockRange") then
									a5:AddSlider("FaceLockRange", {
										Text = "Face Lock Range",
										Default = 120,
										Min = 20,
										Max = 400,
										Decimals = 0,
										Suffix = "m",
										Callback = function(v)
											H.setFlagState("FaceLockRange", _tn(v) or 120)
										end,
									})
								end
								if H.hasMissingControl("FaceLockTargets") then
									a5:AddDropdown("FaceLockTargets", {
										Text = "Face Lock Targets",
										Values = { "Players", "Mobs", "Both" },
										Default = "Players",
										Callback = function(v)
											H.setFlagState("FaceLockTargets", H.normalizeChoice(v, "Players"))
											RT.StickyFaceTarget = nil
										end,
									})
								end
								a5:AddButton({
									Text = "Lock Crosshair Target",
									Func = function()
										local a6 = aZ.lockTarget(nil)
										if aJ and type(aJ.Notify) == "function" then
											aJ:Notify({
												Title = "Target Lock",
												Description = a6 and ("Locked: " .. _ts(a6.Name))
													or "No valid target in FOV",
												Time = 2,
											})
										end
									end,
								})
								a5:AddButton({
									Text = "Cycle Locked Target",
									Func = function()
										local a6 = aZ.cycleTarget()
										if aJ and type(aJ.Notify) == "function" then
											aJ:Notify({
												Title = "Target Lock",
												Description = a6 and ("Cycled to: " .. _ts(a6.Name))
													or "No targets available",
												Time = 2,
											})
										end
									end,
								})
								a5:AddButton({
									Text = "Clear Target Lock",
									Func = function()
										aZ.unlockTarget()
										if aJ and type(aJ.Notify) == "function" then
											aJ:Notify({ Title = "Target Lock", Description = "Unlocked target", Time = 2 })
										end
									end,
								})
							end
							local a5 = H.hasMissingControl("SilentAimEnabled")
								or H.hasMissingControl("TriggerbotEnabled")
							if a5 then
								local a6 = aX:AddGroupbox("Silent Aim & Triggerbot", "crosshair")
								if H.hasMissingControl("SilentAimEnabled") then
									a6:AddToggle("SilentAimEnabled", {
										Text = "Silent Aim",
										Description = "Redirects projectile and raycast checks to target",
										Default = _F,
										Callback = function(v)
											H.setFlagState("SilentAimEnabled", v == _T)
											if v then
												a2.installSilentAimHook()
											else
												a2.uninstallSilentAimHook()
											end
										end,
									})
								end
								if H.hasMissingControl("SilentAimFOV") then
									a6:AddSlider("SilentAimFOV", {
										Text = "Silent Aim FOV",
										Default = 160,
										Min = 30,
										Max = 500,
										Decimals = 0,
										Callback = function(v)
											H.setFlagState("SilentAimFOV", _tn(v) or 160)
										end,
									})
								end
								if H.hasMissingControl("SilentAimHitChance") then
									a6:AddSlider("SilentAimHitChance", {
										Text = "Hit Chance",
										Default = 100,
										Min = 10,
										Max = 100,
										Decimals = 0,
										Suffix = "%",
										Callback = function(v)
											H.setFlagState("SilentAimHitChance", _tn(v) or 100)
										end,
									})
								end
								if H.hasMissingControl("SilentAimPart") then
									a6:AddDropdown("SilentAimPart", {
										Text = "Silent Aim Part",
										Values = { "Head", "HumanoidRootPart", "Torso" },
										Default = "Head",
										Callback = function(v)
											H.setFlagState("SilentAimPart", H.normalizeChoice(v, "Head"))
										end,
									})
								end
								if H.hasMissingControl("TriggerbotEnabled") then
									a6:AddToggle("TriggerbotEnabled", {
										Text = "Triggerbot",
										Description = "Fires automatically when aiming at an enemy",
										Default = _F,
										Callback = function(v)
											H.setFlagState("TriggerbotEnabled", v == _T)
										end,
									})
								end
								if H.hasMissingControl("TriggerbotDelayMs") then
									a6:AddSlider("TriggerbotDelayMs", {
										Text = "Reaction Delay",
										Default = 65,
										Min = 0,
										Max = 400,
										Decimals = 0,
										Suffix = "ms",
										Callback = function(v)
											H.setFlagState("TriggerbotDelayMs", _tn(v) or 65)
										end,
									})
								end
								if H.hasMissingControl("TriggerbotCooldownMs") then
									a6:AddSlider("TriggerbotCooldownMs", {
										Text = "Shot Cooldown",
										Default = 140,
										Min = 40,
										Max = 600,
										Decimals = 0,
										Suffix = "ms",
										Callback = function(v)
											H.setFlagState("TriggerbotCooldownMs", _tn(v) or 140)
										end,
									})
								end
								if H.hasMissingControl("TriggerbotFOV") then
									a6:AddSlider("TriggerbotFOV", {
										Text = "Triggerbot Cone",
										Default = 45,
										Min = 10,
										Max = 150,
										Decimals = 0,
										Callback = function(v)
											H.setFlagState("TriggerbotFOV", _tn(v) or 45)
										end,
									})
								end
								if H.hasMissingControl("TriggerbotHoldOnly") then
									a6:AddToggle("TriggerbotHoldOnly", {
										Text = "Only While Aiming",
										Default = _F,
										Callback = function(v)
											H.setFlagState("TriggerbotHoldOnly", v == _T)
										end,
									})
								end
							end
						end
					end
					do
						local H = aY.Helpers
						local RT = aY.Runtime
						local aZ = aY.TargetEngine
						local a0 = aY.MeleeEngine
						local a1 = aY.DefenseEngine
						local a2 = aY.AimEngine
						local a3 = aY.WeaponEngine
						a2.bindInputListeners()
						local a4 = H.getCharacter()
						if a4 then
							a0.bindCharacterAnimator(a4)
						end
						if aV then
							H.trackConn(
								"CombatLocalCharAdded",
								aV.CharacterAdded:Connect(function(a5)
									RT.StickyFaceTarget = nil
									RT.CurrentTool = nil
									RT.OrigAutoRotate = nil
									RT.OrigAutoRotateHum = nil
									a1.setBlockState(_F)
									task.defer(function()
										if a5 and a5.Parent and not S.Unloaded then
											a0.bindCharacterAnimator(a5)
										end
									end)
								end)
							)
						end
						_tin(S.StepHooks, {
							name = "CombatExt.MeleeAndSkills",
							fn = function(dt)
								a0.step(dt)
							end,
						})
						_tin(S.StepHooks, {
							name = "CombatExt.DefenseParryDodge",
							fn = function()
								a1.step()
							end,
						})
						_tin(S.StepHooks, {
							name = "CombatExt.HitboxAndWeapon",
							fn = function()
								a3.step()
							end,
						})
						_tin(S.RenderHooks, {
							name = "CombatExt.AimbotAndOverlay",
							fn = function(dt)
								a2.stepAimbot(dt)
							end,
						})
						_tin(S.RenderHooks, {
							name = "CombatExt.FaceLock",
							fn = function()
								a2.stepFaceLock()
							end,
						})
						local function a5()
							RT.LockedTarget = nil
							RT.StickyFaceTarget = nil
							RT.LastAimTarget = nil
							RT.LastSilentTarget = nil
							RT.AimbotKeyHeld = _F
							RT.AimbotToggleActive = _F
							a1.setBlockState(_F)
							a2.restoreAutoRotate()
							a2.destroyDrawings()
							a3.restoreHitboxes()
							a3.restoreWeaponMods()
							a3.uninstallSilentAimHook()
							local a6 = H.getGenvTable()
							if a6 then
								a6._ZH_autoM1 = _F
								a6._ZH_autoCrit = _F
								a6._ZH_autoEquip = _F
							end
							H.disconnectAllConns(aY.Conns)
							H.disconnectAllConns(aY.TargetConns)
							table.clear(RT.SeenThreatTracks)
							table.clear(RT.TrackVelocities)
							table.clear(RT.SkillCooldowns)
							table.clear(RT.CachedMobs)
						end
						_tin(S.UnloadHooks, a5)
						aY.GetBestAimTarget = function(a6)
							return aZ.getBestTarget(a6)
						end
						aY.LockTarget = function(a6)
							return aZ.lockTarget(a6)
						end
						aY.UnlockTarget = function()
							aZ.unlockTarget()
						end
						aY.CycleTarget = function()
							return aZ.cycleTarget()
						end
						aY.GetLockedTarget = function()
							return RT.LockedTarget
						end
						aY.IsPartVisible = function(a6, a7)
							return aZ.isPartVisible(a6, a7)
						end
						aY.PredictPosition = function(a6, dt)
							return aZ.predictPosition(a6, dt)
						end
						aY.GetFOVRadiusPixels = function()
							return aZ.getFOVRadiusPixels()
						end
						aY.FireM1 = function()
							return a0.fireM1()
						end
						aY.FireCritical = function()
							return a0.fireCritical()
						end
						aY.ExecuteSkillRotation = function(a6)
							return a0.executeSkillRotation(a6)
						end
						aY.TriggerParry = function()
							return a1.triggerParry()
						end
						aY.TriggerDodge = function(a6)
							return a1.triggerDodge(a6)
						end
						aY.SetBlockState = function(a6)
							return a1.setBlockState(a6)
						end
						aY.UpdateHitboxes = function()
							a3.updateHitboxes()
						end
						aY.RestoreHitboxes = function()
							a3.restoreHitboxes()
						end
						aY.RestoreWeaponMods = function()
							a3.restoreWeaponMods()
						end
						aY.GetSilentAimHit = function()
							return a3.getSilentAimHit()
						end
						aY.GetState = function()
							return aM
						end
						aY.Cleanup = a5
					end
				end
			end)()
			if type(aH) == "function" then
				aH(aG)
			end
		end
		do
			local aH = (function()
				return function(aI)
					if type(aI) ~= "table" then
						return
					end
					local aJ = aI.Players or game:GetService("Players")
					local aK = aI.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local aL = aI.RunService or game:GetService("RunService")
					local aM = aI.TweenService or game:GetService("TweenService")
					local aN = aI.HttpService or game:GetService("HttpService")
					local aO = aI.TeleportService or game:GetService("TeleportService")
					local aP = aI.UserInputService or game:GetService("UserInputService")
					local aQ = aI.VirtualUser or game:GetService("VirtualUser")
					local aR = game:GetService("Workspace")
					local aS = aI.LocalPlayer or (aJ and aJ.LocalPlayer)
					local aT = aI.Library
					local aU = aI.Tabs or {}
					local S = aI.S or {}
					local aV = aI.State or S.State or {}
					local aW = aI.Connections or S.Connections or {}
					local aX = aI.FrozenMobs or {}
					S.State = aV
					S.Connections = aW
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					local aY = aI.CLEAN_SLUG or "Devil_Hunter"
					local aZ = aI.safeCall
						or function(a0, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, a1 = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:" .. _ts(aY) .. ":Module03] " .. _ts(a0) .. ": " .. _ts(a1))
							end
							return ok, a1
						end
					local a0 = aI.getFlag
						or function(a1, a2)
							if aV[a1] ~= nil then
								return aV[a1]
							end
							local a3 = aT and aT.Flags or {}
							if a3[a1] ~= nil then
								return a3[a1]
							end
							local a4 = aT and aT.Options and aT.Options[a1]
							if type(a4) == "table" and a4.Value ~= nil then
								return a4.Value
							end
							local a5 = aT and aT.Toggles and aT.Toggles[a1]
							if type(a5) == "table" and a5.Value ~= nil then
								return a5.Value
							end
							return a2
						end
					local function a1(a2, a3, a4)
						if aT and type(aT.Notify) == "function" then
							_pc(
								aT.Notify,
								aT,
								{ Title = _ts(a2 or "Devil Hunter"), Description = _ts(a3 or ""), Time = a4 or 3 }
							)
						end
					end
					local a2 = aI.FarmContractExt or {}
					aI.FarmContractExt = a2
					local a3 = a2.Runtime
						or {
							Unloaded = _F,
							ActiveTween = nil,
							ActiveTweenGoal = nil,
							LastMobSwingAt = 0,
							LastCritAt = 0,
							LastEquipAt = 0,
							LastLootAt = 0,
							LastChestAt = 0,
							LastCleanupAt = 0,
							LastContractAt = 0,
							LastVaultAt = 0,
							LastGunDevilScanAt = 0,
							GunDevilNotified = _F,
							Retreating = _F,
							OrbitAngle = 0,
							LastStepClock = os.clock(),
							HookClocks = { Farm = 0, MobControl = 0, Loot = 0, Contracts = 0, Teleports = 0 },
							Conns = {},
							PromptCooldowns = {},
							LootCooldowns = {},
							NPCMap = {},
							MobNames = { "Any (Closest)" },
							SavedSpots = {},
							RejoinSpotRestored = _F,
							DeathCharHooked = nil,
							ButtonsAttached = {},
							Stats = {
								MobsTargeted = 0,
								MobsInstaKilled = 0,
								DropsCollected = 0,
								ChestsOpened = 0,
								CleanupPromptsFired = 0,
								ContractsAccepted = 0,
								ContractsTurnedIn = 0,
								TeleportsExecuted = 0,
							},
						}
					a2.Runtime = a3
					do
						local a4 = {
							AutoFarmMobs = _F,
							AutoFarmPlrs = _F,
							FarmMode = "Behind",
							TargetMob = "Any (Closest)",
							TargetPlayerFarm = "Any (Closest)",
							MobsRange = 300,
							MobsDistance = 4,
							MobsHeight = 0,
							FarmOffsetX = 0,
							FarmOffsetY = 0,
							FarmOffsetZ = 4,
							FarmOrbitSpeed = 2.2,
							FarmOrbitRadius = 6,
							TweenMode = "Instant",
							TweenSpeed = 120,
							FreezeMobs = _F,
							FreezeRange = 60,
							BringMobs = _F,
							BringRange = 80,
							BringMaxCount = 12,
							MobBreaker = _F,
							MobBreakerRange = 85,
							InstaKill = _F,
							IKRange = 60,
							IKHealthThreshold = 0,
							InstaKillMode = "Hybrid",
							AutoLootDrops = _F,
							LootRange = 180,
							AutoOpenChests = _F,
							ChestRange = 200,
							AutoGunDevil = _F,
							GunDevilAlert = _T,
							AutoFarmGunDevil = _F,
							FarmAutoAttack = _T,
							FarmAutoCrit = _F,
							FarmAutoEquip = _T,
							FarmSafeRetreat = _F,
							SafeModeHeight = 60,
							RetreatHP = 25,
							CleanupDuty = _F,
							MissionFarmEnabled = _F,
							AutoContracts = _F,
							AutoAcceptContracts = _F,
							AutoTurnInContracts = _F,
							AutoOverworldMissions = _F,
							AutoVaultDoors = _F,
							VaultDoorPick = "Vault Door 1",
							YakuzaContractAction = "Yakuza Contract Swapper",
							ContractCombatAssist = _T,
							ContractStepDelay = 0.45,
							SelectedNPC = "Contract NPC",
							SelectedArea = "Yakuza HQ",
							NavNPCSelect = "-- none --",
							SelectedPlayer = "",
							AttachSelected = _F,
							AttachNearby = _F,
							NavAttachR = 4,
							NavAttachY = 0,
							NavAttachZ = 4,
							CoordInput = "",
							SavedSpotName = "Spot 1",
							SelectedSavedSpot = "",
							SpotOffsetStep = 5,
							RejoinSameSpot = _F,
						}
						for a5, a6 in _pr(a4) do
							if aV[a5] == nil then
								aV[a5] = a6
							end
						end
						a2.DefaultFlags = a4
						local a5 = aI.AREAS
							or {
								["Yakuza HQ"] = _cf(-1134, 6, -995),
								["Commercial District"] = _cf(-420, 18, -310),
								["Residential Area"] = _cf(280, 18, -220),
								["Outskirts"] = _cf(820, 24, 410),
								["Outskirts (Far)"] = _cf(1320, 28, 860),
							}
						a2.Areas = a5
						local a6 = {}
						local a7 = {}
						if type(aI.CONTRACTS) == "table" then
							for _, a8 in _ip(aI.CONTRACTS) do
								if type(a8) == "string" and a8 ~= "" and not a7[a8] then
									a7[a8] = _T
									_tin(a6, a8)
								end
							end
						end
						local a8 = {
							"Contract NPC",
							"Vault Door 1",
							"Vault Door 2",
							"Vault Door 3",
							"Yakuza Leader",
							"Yakuza Assistant",
							"Yakuza Contract Swapper",
							"Yakuza Contract Debuff Spinner",
							"Yakuza Contract Terminator",
							"[Underground] Contract Swapper",
							"[Underground] Contract Debuff Spinner",
						}
						for _, a9 in _ip(a8) do
							if not a7[a9] then
								a7[a9] = _T
								_tin(a6, a9)
							end
						end
						a2.Contracts = a6
						a2.YakuzaServices = {
							"Yakuza Contract Swapper",
							"Yakuza Contract Debuff Spinner",
							"Yakuza Contract Terminator",
							"[Underground] Contract Swapper",
							"[Underground] Contract Debuff Spinner",
						}
						a2.VaultDoors = { "Vault Door 1", "Vault Door 2", "Vault Door 3" }
						local function a9(a_)
							if type(a_) ~= "string" or a_ == "" then
								return nil
							end
							local ba, bc = _pc(rawget, _G, a_)
							if ba and bc ~= nil then
								return bc
							end
							if type(getfenv) == "function" then
								local bd, be = _pc(getfenv, 0)
								if bd and type(be) == "table" then
									local bf, bi = _pc(rawget, be, a_)
									if bf and bi ~= nil then
										return bi
									end
								end
							end
							return nil
						end
						local function a_()
							local ba = a9("getgenv")
							if type(ba) == "function" then
								local ok, bc = _pc(ba)
								if ok and type(bc) == "table" then
									return bc
								end
							end
							return _G
						end
						a2.Exec = {
							resolve = a9,
							getEnv = a_,
							folder = "KatalystHub/" .. _ts(aY),
							rejoinSpotFile = "KatalystHub/" .. _ts(aY) .. "/rejoin_spot.json",
							savedSpotsFile = "KatalystHub/" .. _ts(aY) .. "/saved_spots.json",
						}
					end
					do
						local a4 = {}
						a2.Util = a4
						function a4.trim(s)
							return (_ts(s or ""):gsub("^%s*(.-)%s*$", "%1"))
						end
						function a4.unwrapSelection(a5)
							if type(a5) == "table" then
								local a6 = next(a5)
								if a6 ~= nil then
									if type(a6) == "string" then
										return a6
									end
									if a5[a6] ~= nil then
										return a5[a6]
									end
								end
							end
							return a5
						end
						function a4.getCharacter(a5)
							local a6 = a5 or aS
							if not a6 then
								return nil
							end
							local a7 = a6.Character
							if a7 and a7.Parent then
								return a7
							end
							return nil
						end
						function a4.getRoot(a5)
							local a6 = a5 or a4.getCharacter()
							if not a6 or not a6.Parent then
								return nil
							end
							local a7 = a6:FindFirstChild("HumanoidRootPart")
							if a7 and a7:IsA("BasePart") then
								return a7
							end
							if a6:IsA("Model") and a6.PrimaryPart then
								return a6.PrimaryPart
							end
							return a6:FindFirstChildWhichIsA("BasePart")
						end
						function a4.getHumanoid(a5)
							local a6 = a5 or a4.getCharacter()
							if not a6 or not a6.Parent then
								return nil
							end
							return a6:FindFirstChildOfClass("Humanoid")
						end
						function a4.isAlive(a5)
							local a6 = a5 or a4.getCharacter()
							if not a6 or not a6.Parent then
								return _F
							end
							local a7 = a4.getHumanoid(a6)
							local a8 = a4.getRoot(a6)
							return a7 ~= nil and a7.Health > 0 and a8 ~= nil
						end
						function a4.getHealthPct(a5)
							local a6 = a4.getHumanoid(a5)
							if not a6 or a6.MaxHealth <= 0 then
								return 100
							end
							return (a6.Health / a6.MaxHealth) * 100
						end
						function a4.findByPath(a5)
							if _tf(a5) == "Instance" then
								return a5
							end
							if type(a5) ~= "string" or a5 == "" then
								return nil
							end
							local a6 = a4.trim(a5)
							a6 = a6:gsub("^game%.", ""):gsub("^Workspace%.", "workspace.")
							local a7 = game
							local a8 = _T
							for a9 in a6:gmatch("[^%.]+") do
								if a8 then
									a8 = _F
									if a9 == "workspace" or a9 == "Workspace" then
										a7 = aR
										continue
									end
									local a_, ba = _pc(game.GetService, game, a9)
									if a_ and ba then
										a7 = ba
										continue
									end
								end
								if not a7 then
									return nil
								end
								a7 = a7:FindFirstChild(a9)
								if not a7 then
									return nil
								end
							end
							return a7
						end
						function a4.resolvePosition(a5)
							local t = _tf(a5)
							if t == "Vector3" then
								return a5
							elseif t == "CFrame" then
								return a5.Position
							elseif t == "Instance" then
								if a5:IsA("Player") then
									local a6 = a5.Character
									if a6 then
										local a7 = a4.getRoot(a6)
										if a7 then
											return a7.Position
										end
										local a8, a9 = _pc(a6.GetPivot, a6)
										if a8 and _tf(a9) == "CFrame" then
											return a9.Position
										end
									end
									return nil
								elseif a5:IsA("BasePart") then
									return a5.Position
								elseif a5:IsA("Attachment") then
									return a5.WorldPosition
								elseif a5:IsA("Model") then
									local a6 = a4.getRoot(a5)
									if a6 then
										return a6.Position
									end
									local a7, a8 = _pc(a5.GetPivot, a5)
									if a7 and _tf(a8) == "CFrame" then
										return a8.Position
									end
								else
									local a6 = a5:FindFirstChildWhichIsA("BasePart", _T)
									if a6 then
										return a6.Position
									end
								end
							end
							return nil
						end
						function a4.resolveCFrame(a5)
							local t = _tf(a5)
							if t == "CFrame" then
								return a5
							elseif t == "Vector3" then
								return _cf(a5)
							elseif t == "Instance" then
								if a5:IsA("Player") then
									local a6 = a5.Character and a4.getRoot(a5.Character)
									return a6 and a6.CFrame or nil
								elseif a5:IsA("BasePart") then
									return a5.CFrame
								elseif a5:IsA("Attachment") then
									return a5.WorldCFrame
								elseif a5:IsA("Model") then
									local a6 = a4.getRoot(a5)
									if a6 then
										return a6.CFrame
									end
									local a7, a8 = _pc(a5.GetPivot, a5)
									if a7 and _tf(a8) == "CFrame" then
										return a8
									end
								else
									local a6 = a5:FindFirstChildWhichIsA("BasePart", _T)
									if a6 then
										return a6.CFrame
									end
								end
							end
							return nil
						end
						function a4.parseCoordOrInstance(a5)
							local a6 = a4.trim(a5)
							if a6 == "" then
								return nil
							end
							local a7, a8, a9 = a6:match("^([%-%d%.]+)%s*,%s*([%-%d%.]+)%s*,%s*([%-%d%.]+)$")
							if a7 and a8 and a9 then
								local x, y, z = _tn(a7), _tn(a8), _tn(a9)
								if x and y and z then
									return _vn(x, y, z)
								end
							end
							local sx, sy, sz = a6:match("^([%-%d%.]+)%s+([%-%d%.]+)%s+([%-%d%.]+)$")
							if sx and sy and sz then
								local x, y, z = _tn(sx), _tn(sy), _tn(sz)
								if x and y and z then
									return _vn(x, y, z)
								end
							end
							local a_ = a4.findByPath(a6)
							if a_ then
								return a4.resolvePosition(a_)
							end
							return nil
						end
						function a4.formatCoords(a5)
							if _tf(a5) ~= "Vector3" then
								return "0, 0, 0"
							end
							local rx = math.round(a5.X * 100) / 100
							local ry = math.round(a5.Y * 100) / 100
							local rz = math.round(a5.Z * 100) / 100
							return _sf("%s, %s, %s", _ts(rx), _ts(ry), _ts(rz))
						end
						function a4.getPacketRemote()
							if type(aI.getPacketRemote) == "function" then
								local ok, a5 = _pc(aI.getPacketRemote)
								if ok and a5 then
									return a5
								end
							end
							local a5 = aK and aK:FindFirstChild("Files")
							local a6 = a5 and a5:FindFirstChild("Modules")
							local a7 = a6 and a6:FindFirstChild("Shared")
							local a8 = a7 and a7:FindFirstChild("Packet")
							if a8 then
								local a9 = a8:FindFirstChild("RemoteEvent")
								if a9 and a9:IsA("RemoteEvent") then
									return a9
								end
							end
							return aK and aK:FindFirstChild("RemoteEvent", _T)
						end
						function a4.getUnreliableRemote()
							local a5 = aK and aK:FindFirstChild("Files")
							local a6 = a5 and a5:FindFirstChild("Framework")
							local a7 = a6 and a6:FindFirstChild("Network")
							if a7 then
								local a8 = a7:FindFirstChild("UnreliableRemoteEvent")
								if a8 and a8:IsA("UnreliableRemoteEvent") then
									return a8
								end
							end
							return aK and aK:FindFirstChild("UnreliableRemoteEvent", _T)
						end
						function a4.fireM1()
							if type(aI.fireToolMouse) == "function" then
								local ok = _pc(aI.fireToolMouse)
								if ok then
									return _T
								end
							end
							local a5 = a4.getPacketRemote()
							if a5 and a5:IsA("RemoteEvent") then
								aZ("ToolMouseDown", a5.FireServer, a5, "Tool_Mouse", "Down", _V3.zero)
								task.defer(function()
									if a5 and a5.Parent then
										_pc(a5.FireServer, a5, "Tool_Mouse", "Up", _V3.zero)
									end
								end)
								return _T
							end
							local a6 = a4.getCharacter()
							local a7 = a6 and a6:FindFirstChildOfClass("Tool")
							if a7 then
								aZ("ToolActivate", a7.Activate, a7)
								return _T
							end
							if aQ then
								aZ("VirtualM1", function()
									aQ:CaptureController()
									aQ:Button1Down(_v2(0, 0))
									_tkw(0.02)
									aQ:Button1Up(_v2(0, 0))
								end)
								return _T
							end
							return _F
						end
						function a4.fireCritical()
							if type(aI.fireCritical) == "function" then
								local ok, a5 = _pc(aI.fireCritical)
								if ok and a5 then
									return _T
								end
							end
							local a5 = a4.getPacketRemote()
							local a6 = _rg(_G, "buffer") or buffer
							if a5 and a5:IsA("RemoteEvent") and a6 and type(a6.fromstring) == "function" then
								aZ(
									"FireCriticalPacket",
									a5.FireServer,
									a5,
									a6.fromstring("'!aRAJP8/ jEIA/*sAETKJmJPAVEGP$")
								)
								return _T
							end
							return _F
						end
						function a4.ensureWeaponEquipped()
							local a5 = a4.getCharacter()
							local a6 = a4.getHumanoid(a5)
							if not a5 or not a6 or a6.Health <= 0 then
								return _F
							end
							if a5:FindFirstChildOfClass("Tool") then
								return _T
							end
							local a7 = aS and aS:FindFirstChildOfClass("Backpack")
							if a7 then
								local a8 = a7:FindFirstChildOfClass("Tool")
								if a8 then
									aZ("AutoEquipTool", a6.EquipTool, a6, a8)
									return _T
								end
							end
							return _F
						end
						function a4.hasNetworkOwnership(a5)
							if not a5 or not a5:IsA("BasePart") or not aS then
								return _F
							end
							local a6 = a2.Exec.resolve("gethiddenproperty")
							if type(a6) ~= "function" then
								return _T
							end
							local a7, a8 = _pc(a6, a5, "NetworkOwnerV3")
							local a9, a_ = _pc(a6, aS, "NetworkOwnerV3")
							if a7 and a9 and a_ ~= nil then
								return a8 == a_
							end
							return _T
						end
						function a4.claimSimulationOwnership(a5)
							if not a5 or not a5:IsA("BasePart") or not aS then
								return
							end
							local a6 = a2.Exec.resolve("sethiddenproperty")
							if type(a6) == "function" then
								_pc(a6, aS, "SimulationRadius", 1000)
								_pc(a6, aS, "MaxSimulationRadius", 1000)
							end
						end
						function a4.firePrompt(a5)
							if _tf(a5) ~= "Instance" then
								return _F
							end
							local a6 = a5:IsA("ProximityPrompt") and a5
								or a5:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not a6 or not a6.Enabled then
								return _F
							end
							local a7 = a2.Exec.resolve("fireproximityprompt")
							if type(a7) == "function" then
								local ok = _pc(a7, a6)
								if ok then
									return _T
								end
							end
							local a8 = _pc(function()
								a6:InputHoldBegin()
								_tkw(_mn(a6.HoldDuration or 0.05, 0.25))
								a6:InputHoldEnd()
							end)
							return a8
						end
						function a4.fireClick(a5)
							if _tf(a5) ~= "Instance" then
								return _F
							end
							local cd = a5:IsA("ClickDetector") and a5 or a5:FindFirstChildWhichIsA("ClickDetector", _T)
							if not cd then
								return _F
							end
							local a6 = a2.Exec.resolve("fireclickdetector")
							if type(a6) == "function" then
								local ok = _pc(a6, cd)
								if ok then
									return _T
								end
							end
							return _F
						end
						function a4.touchPart(a5)
							if _tf(a5) ~= "Instance" then
								return _F
							end
							local a6 = a4.getRoot()
							if not a6 then
								return _F
							end
							local a7 = a5:IsA("BasePart") and a5 or a5:FindFirstChildWhichIsA("BasePart", _T)
							if not a7 then
								return _F
							end
							local a8 = a2.Exec.resolve("firetouchinterest")
							if type(a8) == "function" then
								local ok = _pc(function()
									a8(a6, a7, 0)
									task.defer(function()
										if a6 and a6.Parent and a7 and a7.Parent then
											_pc(a8, a6, a7, 1)
										end
									end)
								end)
								if ok then
									return _T
								end
							end
							return _F
						end
						function a4.cancelActiveTween()
							if a3.ActiveTween then
								_pc(function()
									a3.ActiveTween:Cancel()
								end)
								a3.ActiveTween = nil
								a3.ActiveTweenGoal = nil
							end
						end
						function a4.moveToCFrame(a5, a6)
							local a7 = a4.getRoot()
							if not a7 or _tf(a5) ~= "CFrame" then
								return _F
							end
							local a8 = (type(a6) == "table" and a6.mode) or a0("TweenMode", "Instant")
							local a9 = _mx(_tn((type(a6) == "table" and a6.speed) or a0("TweenSpeed", 120)) or 120, 15)
							local a_ = (a7.Position - a5.Position).Magnitude
							if a8 == "Tween" and aM and a_ > 2.5 then
								if
									a3.ActiveTween
									and a3.ActiveTweenGoal
									and (a3.ActiveTweenGoal.Position - a5.Position).Magnitude <= 3
								then
									return _T
								end
								a4.cancelActiveTween()
								local ba = _mc(a_ / a9, 0.05, 8.0)
								local tw = aM:Create(a7, _tw(ba, Enum.EasingStyle.Linear), { CFrame = a5 })
								a3.ActiveTween = tw
								a3.ActiveTweenGoal = a5
								tw:Play()
								a7.AssemblyLinearVelocity = _V3.zero
								return _T
							elseif a8 == "Glide" and a_ > 4 then
								a4.cancelActiveTween()
								local ba = _mn(a_, a9 * 0.08)
								local bc = (a5.Position - a7.Position).Unit
								local bd = a7.Position + bc * ba
								local be = a5 - a5.Position
								a7.CFrame = _cf(bd) * be
								a7.AssemblyLinearVelocity = _V3.zero
								return _T
							else
								a4.cancelActiveTween()
								a7.CFrame = a5
								a7.AssemblyLinearVelocity = _V3.zero
								return _T
							end
						end
						function a4.moveKeepRotation(a5, a6)
							local a7 = a4.getRoot()
							if not a7 or _tf(a5) ~= "Vector3" then
								return _F
							end
							local a8 = a6 or _vn(0, 3, 0)
							local a9 = a7.CFrame.Rotation
							return a4.moveToCFrame(_cf(a5 + a8) * a9)
						end
						function a4.writeFileSafe(a5, a6)
							local a7 = a2.Exec.resolve("writefile")
							local a8 = a2.Exec.resolve("makefolder")
							if type(a7) ~= "function" then
								return _F
							end
							if type(a8) == "function" then
								_pc(a8, "KatalystHub")
								_pc(a8, a2.Exec.folder)
							end
							return _pc(a7, a5, a6)
						end
						function a4.readFileSafe(a5)
							local a6 = a2.Exec.resolve("isfile")
							local a7 = a2.Exec.resolve("readfile")
							if type(a7) ~= "function" then
								return nil
							end
							if type(a6) == "function" then
								local a8, a9 = _pc(a6, a5)
								if not a8 or not a9 then
									return nil
								end
							end
							local ok, a8 = _pc(a7, a5)
							if ok and type(a8) == "string" then
								return a8
							end
							return nil
						end
						function a4.copyToClipboard(a5)
							local a6 = a2.Exec.resolve("setclipboard")
							if type(a6) == "function" then
								return _pc(a6, _ts(a5))
							end
							return _F
						end
					end
					do
						local a4 = {}
						a2.Entities = a4
						local a5 = a2.Util
						function a4.getMobLabel(a6)
							if not a6 then
								return ""
							end
							local a7 = a6:GetAttribute("HollowType")
							if a7 ~= nil and a7 ~= "" then
								return _ts(a7)
							end
							local a8 = a6:GetAttribute("HollowSpawnPreset")
							if a8 ~= nil and a8 ~= "" then
								return _ts(a8)
							end
							local a9 = a6:GetAttribute("GenericHollowSpawn")
							if a9 then
								return "Hollow"
							end
							local a_ = a6:GetAttribute("NpcName")
							if a_ ~= nil and a_ ~= "" then
								return _ts(a_)
							end
							local ba = a6:GetAttribute("Team")
							if ba ~= nil and ba ~= "" then
								return _ts(ba)
							end
							if a6.Name ~= "" then
								return a6.Name
							end
							return "Mob"
						end
						function a4.getWorldEntitiesFolder()
							local a6 = aR:FindFirstChild("World")
							if a6 then
								local a7 = a6:FindFirstChild("Entities")
								if a7 then
									return a7
								end
							end
							return nil
						end
						function a4.getAllMobs()
							local a6 = {}
							local a7 = {}
							local a8 = a5.getCharacter()
							local function a9(a_)
								if not a_ then
									return
								end
								for _, m in _ip(a_:GetChildren()) do
									if
										not a7[m]
										and m:IsA("Model")
										and m ~= a8
										and not aJ:GetPlayerFromCharacter(m)
									then
										local ba = a5.getHumanoid(m)
										local bc = a5.getRoot(m)
										if ba and ba.Health > 0 and bc then
											a7[m] = _T
											_tin(a6, m)
										end
									end
								end
							end
							a9(a4.getWorldEntitiesFolder())
							for _, a_ in _ip({ "Entities", "Mobs", "Enemies", "Living", "Live" }) do
								a9(aR:FindFirstChild(a_))
							end
							if #a6 == 0 then
								for _, m in _ip(aR:GetChildren()) do
									if
										not a7[m]
										and m:IsA("Model")
										and m ~= a8
										and not aJ:GetPlayerFromCharacter(m)
									then
										local a_ = a5.getHumanoid(m)
										local ba = a5.getRoot(m)
										if a_ and a_.Health > 0 and ba then
											a7[m] = _T
											_tin(a6, m)
										end
									end
								end
							end
							return a6
						end
						function a4.getUniqueMobNames()
							local a6 = { "Any (Closest)" }
							local a7 = { ["Any (Closest)"] = _T }
							for _, m in _ip(a4.getAllMobs()) do
								local a8 = a4.getMobLabel(m)
								if a8 ~= "" and not a7[a8] then
									a7[a8] = _T
									_tin(a6, a8)
								end
							end
							local a8 = aR:FindFirstChild("World")
							local a9 = a8 and a8:FindFirstChild("Entities")
							if a9 then
								for _, m in _ip(a9:GetChildren()) do
									if m:IsA("Model") and not aJ:GetPlayerFromCharacter(m) then
										local a_ = a4.getMobLabel(m)
										if a_ ~= "" and not a7[a_] then
											a7[a_] = _T
											_tin(a6, a_)
										end
									end
								end
							end
							table.sort(a6, function(a, b)
								if a == "Any (Closest)" then
									return _T
								end
								if b == "Any (Closest)" then
									return _F
								end
								return a < b
							end)
							a3.MobNames = a6
							return a6
						end
						function a4.findEntityByName(a6)
							if type(a6) ~= "string" or a6 == "" then
								return nil
							end
							local a7 = a4.getWorldEntitiesFolder()
							if a7 then
								local a8 = a7:FindFirstChild(a6)
								if a8 then
									return a8
								end
								for _, a9 in _ip(aJ:GetPlayers()) do
									if a9.Name == a6 and a9.Character then
										local a_ = a7:FindFirstChild(a9.Character.Name)
										if a_ then
											return a_
										end
									end
								end
							end
							for _, m in _ip(a4.getAllMobs()) do
								if m.Name == a6 or a4.getMobLabel(m) == a6 then
									return m
								end
							end
							return nil
						end
						function a4.getAllDialogNPCs()
							local a6 = {}
							local a7 = {}
							local a8 = {}
							local function a9(a_)
								if not a_ or not a_.Parent then
									return
								end
								if not (a_:IsA("Model") or a_:IsA("BasePart")) then
									return
								end
								local ba = a_:GetAttribute("NpcName") or a_.Name
								if type(ba) ~= "string" or ba == "" then
									return
								end
								if not a8[ba] then
									a8[ba] = _T
									a7[ba] = a_
									_tin(a6, ba)
								end
							end
							local a_ = aR:FindFirstChild("World")
							local ba = a_ and a_:FindFirstChild("Dialog")
							if ba then
								for _, bc in _ip(ba:GetChildren()) do
									a9(bc)
								end
							end
							local bc = a_ and a_:FindFirstChild("NPCs")
							if bc then
								for _, bd in _ip(bc:GetChildren()) do
									a9(bd)
								end
							end
							local bd = aR:FindFirstChild("NPCs")
							if bd then
								for _, be in _ip(bd:GetChildren()) do
									a9(be)
								end
							end
							table.sort(a6)
							if #a6 == 0 then
								_tin(a6, "-- none --")
							end
							a3.NPCMap = a7
							return a6, a7
						end
						function a4.getPlayerChoices(a6)
							local a7 = {}
							if a6 then
								_tin(a7, "Any (Closest)")
							end
							local a8 = {}
							for _, a9 in _ip(aJ:GetPlayers()) do
								if a9 ~= aS then
									_tin(a8, a9.Name)
								end
							end
							table.sort(a8)
							for _, n in _ip(a8) do
								_tin(a7, n)
							end
							return a7
						end
						function a4.findPlayerByName(a6)
							if type(a6) ~= "string" or a6 == "" then
								return nil
							end
							local a7 = _slw(a6)
							for _, a8 in _ip(aJ:GetPlayers()) do
								if a8 ~= aS then
									if _slw(a8.Name) == a7 or _slw(a8.DisplayName) == a7 then
										return a8
									end
								end
							end
							return nil
						end
						function a4.findGunDevil()
							local a6 = a4.getWorldEntitiesFolder()
							if a6 then
								local gd = a6:FindFirstChild("Gun Devil")
								if gd and gd:IsA("Model") then
									local a7 = a5.getHumanoid(gd)
									if not a7 or a7.Health > 0 then
										return gd
									end
								end
							end
							for _, m in _ip(a4.getAllMobs()) do
								local a7 = _slw(a4.getMobLabel(m))
								if _sfi(a7, "gun devil", 1, _T) then
									return m
								end
							end
							return nil
						end
						function a4.stepGunDevilMonitor()
							local a6 = os.clock()
							if (a6 - a3.LastGunDevilScanAt) < 3.0 then
								return
							end
							a3.LastGunDevilScanAt = a6
							local gd = a4.findGunDevil()
							if gd then
								if not a3.GunDevilNotified and a0("GunDevilAlert", _T) then
									a3.GunDevilNotified = _T
									a1("Gun Devil", "Gun Devil is in this server.", 6)
								end
							else
								a3.GunDevilNotified = _F
							end
						end
					end
					do
						local a4 = {}
						a2.Farm = a4
						local a5 = a2.Util
						local a6 = a2.Entities
						function a4.computePositionCFrame(a7, dt)
							if not a7 then
								return nil
							end
							local a8 = a0("FarmMode", "Behind")
							local a9 = _tn(a0("MobsDistance", 4)) or 4
							local a_ = _tn(a0("MobsHeight", 0)) or 0
							local ba = _tn(a0("FarmOffsetX", 0)) or 0
							local bc = _tn(a0("FarmOffsetY", 0)) or 0
							local bd = _tn(a0("FarmOffsetZ", 4)) or 4
							if a8 == "Above" then
								local be = a7.Position + _vn(ba, _ma(a9) + 4 + a_ + bc, bd)
								return _cf(be) * _ca(-math.pi / 2, 0, 0)
							elseif a8 == "Below" then
								local be = a7.Position + _vn(ba, -(_ma(a9) + 4) + a_ + bc, bd)
								return _cf(be) * _ca(math.pi / 2, 0, 0)
							elseif a8 == "In Front" then
								return a7.CFrame * _cf(ba, a_ + bc, -a9) * _ca(0, math.pi, 0)
							elseif a8 == "Orbit" then
								local be = _tn(a0("FarmOrbitSpeed", 2.2)) or 2.2
								local bf = _tn(a0("FarmOrbitRadius", a9)) or a9
								a3.OrbitAngle = (a3.OrbitAngle + (dt or 0.05) * be) % (math.pi * 2)
								local ox = math.cos(a3.OrbitAngle) * bf + ba
								local oz = math.sin(a3.OrbitAngle) * bf + bd
								local bi = a7.Position + _vn(ox, a_ + bc, oz)
								return _CF.lookAt(bi, a7.Position)
							end
							return a7.CFrame * _cf(ba, a_ + bc, a9)
						end
						function a4.selectMobTarget(a7)
							local a8 = a5.getRoot()
							if not a8 then
								return nil
							end
							local a9 = _tn(a0("MobsRange", 300)) or 300
							local a_ = a5.unwrapSelection(a0("TargetMob", "Any (Closest)"))
							if type(a_) ~= "string" or a_ == "" then
								a_ = "Any (Closest)"
							end
							local ba = _slw(a_)
							if a0("AutoFarmGunDevil", _F) then
								local gd = a6.findGunDevil()
								local bc = gd and a5.getRoot(gd)
								if gd and bc and (a8.Position - bc.Position).Magnitude <= _mx(a9, 2500) then
									return gd
								end
							end
							local bc, bd = nil, a9
							for _, m in _ip(a6.getAllMobs()) do
								local r = a5.getRoot(m)
								local be = a5.getHumanoid(m)
								if r and be and be.Health > 0 then
									local bf = a6.getMobLabel(m)
									local bi = _T
									if type(a7) == "function" then
										bi = a7(m, bf) == _T
									elseif a_ ~= "Any (Closest)" then
										bi = _sfi(_slw(bf), ba, 1, _T) ~= nil or _sfi(_slw(m.Name), ba, 1, _T) ~= nil
									end
									if bi then
										local d = (a8.Position - r.Position).Magnitude
										if d < bd then
											bd = d
											bc = m
										end
									end
								end
							end
							return bc
						end
						function a4.selectPlayerTarget()
							local a7 = a5.getRoot()
							if not a7 then
								return nil
							end
							local a8 = _tn(a0("MobsRange", 300)) or 300
							local a9 = a5.unwrapSelection(a0("TargetPlayerFarm", "Any (Closest)"))
							local a_ = a0("TeamCheck", _F)
							if type(a9) == "string" and a9 ~= "" and a9 ~= "Any (Closest)" and a9 ~= "-- None --" then
								local ba = a6.findPlayerByName(a9)
								if ba and ba.Character and a5.isAlive(ba.Character) then
									if not (a_ and aS and ba.Team ~= nil and ba.Team == aS.Team) then
										return ba.Character
									end
								end
								return nil
							end
							local ba, bc = nil, a8
							for _, bd in _ip(aJ:GetPlayers()) do
								if bd ~= aS and bd.Character and a5.isAlive(bd.Character) then
									if not (a_ and aS and bd.Team ~= nil and bd.Team == aS.Team) then
										local r = a5.getRoot(bd.Character)
										if r then
											local d = (a7.Position - r.Position).Magnitude
											if d < bc then
												bc = d
												ba = bd.Character
											end
										end
									end
								end
							end
							return ba
						end
						function a4.performFarmAttack()
							local a7 = os.clock()
							if a0("FarmAutoEquip", _T) and (a7 - a3.LastEquipAt) >= 0.6 then
								a3.LastEquipAt = a7
								a5.ensureWeaponEquipped()
							end
							if a0("FarmAutoAttack", _T) and (a7 - a3.LastMobSwingAt) >= 0.14 then
								a3.LastMobSwingAt = a7
								a5.fireM1()
							end
							if a0("FarmAutoCrit", _F) and (a7 - a3.LastCritAt) >= 0.55 then
								a3.LastCritAt = a7
								a5.fireCritical()
							end
						end
						function a4.stepSafetyRetreat()
							if not a0("FarmSafeRetreat", _F) then
								a3.Retreating = _F
								return _F
							end
							local a7 = a5.getCharacter()
							local a8 = a5.getRoot(a7)
							local a9 = a5.getHumanoid(a7)
							if not a8 or not a9 or a9.Health <= 0 then
								return _F
							end
							local a_ = a5.getHealthPct(a7)
							local ba = _tn(a0("RetreatHP", 25)) or 25
							if a3.Retreating then
								if a_ >= _mn(95, ba + 20) then
									a3.Retreating = _F
									return _F
								end
							elseif a_ <= ba then
								a3.Retreating = _T
							end
							if a3.Retreating then
								if _tf(aV.SavedSpot) == "CFrame" then
									a5.moveToCFrame(aV.SavedSpot)
								else
									local bc = _tn(a0("SafeModeHeight", 60)) or 60
									a5.moveToCFrame(_cf(a8.Position + _vn(0, bc, 0)) * a8.CFrame.Rotation)
								end
								return _T
							end
							return _F
						end
						function a4.engageTargetModel(a7, dt)
							if not a7 or not a7.Parent then
								return _F
							end
							local a8 = a5.getRoot(a7)
							if not a8 then
								return _F
							end
							local a9 = a4.computePositionCFrame(a8, dt)
							if a9 then
								a5.moveToCFrame(a9)
								a4.performFarmAttack()
								a3.Stats.MobsTargeted += 1
								return _T
							end
							return _F
						end
						function a4.restoreFrozenMobs()
							for a7, a8 in _pr(aX) do
								if a7 and a7.Parent then
									_pc(function()
										a7.WalkSpeed = a8
									end)
								end
							end
							table.clear(aX)
						end
						function a4.stepFreezeMobs()
							if not a0("FreezeMobs", _F) then
								if next(aX) ~= nil then
									a4.restoreFrozenMobs()
								end
								return
							end
							local a7 = a5.getRoot()
							if not a7 then
								return
							end
							local a8 = _tn(a0("FreezeRange", 60)) or 60
							for _, m in _ip(a6.getAllMobs()) do
								local r = a5.getRoot(m)
								local h = a5.getHumanoid(m)
								if r and h and (a7.Position - r.Position).Magnitude <= a8 then
									if aX[h] == nil then
										aX[h] = h.WalkSpeed
									end
									h.WalkSpeed = 0
									r.AssemblyLinearVelocity = _V3.zero
									r.AssemblyAngularVelocity = _V3.zero
								end
							end
						end
						function a4.stepBringMobs()
							if not a0("BringMobs", _F) then
								return
							end
							local a7 = a5.getRoot()
							if not a7 then
								return
							end
							local a8 = _tn(a0("BringRange", 80)) or 80
							local a9 = _mx(1, _tn(a0("BringMaxCount", 12)) or 12)
							local a_ = 0
							local ba = a7.CFrame * _cf(0, 0, -5)
							for _, m in _ip(a6.getAllMobs()) do
								if a_ >= a9 then
									break
								end
								local r = a5.getRoot(m)
								if r and (a7.Position - r.Position).Magnitude <= a8 then
									a5.claimSimulationOwnership(r)
									if a5.hasNetworkOwnership(r) then
										local bc = (a_ * 0.55)
										local bd = _vn(math.cos(bc) * 1.4, 0, math.sin(bc) * 1.4)
										_pc(function()
											m:PivotTo(_cf(ba.Position + bd) * ba.Rotation)
										end)
										r.AssemblyLinearVelocity = _V3.zero
										r.AssemblyAngularVelocity = _V3.zero
										a_ += 1
									end
								end
							end
						end
						function a4.stepMobBreaker()
							if not a0("MobBreaker", _F) then
								return
							end
							local a7 = a5.getRoot()
							if not a7 then
								return
							end
							local a8 = _tn(a0("MobBreakerRange", 85)) or 85
							for _, m in _ip(a6.getAllMobs()) do
								local r = a5.getRoot(m)
								local h = a5.getHumanoid(m)
								if r and h and (a7.Position - r.Position).Magnitude <= a8 then
									h.PlatformStand = _T
									for _, a9 in _ip(m:GetDescendants()) do
										if
											a9:IsA("BodyMover")
											or a9:IsA("AlignPosition")
											or a9:IsA("AlignOrientation")
										then
											_pc(a9.Destroy, a9)
										elseif a9:IsA("BasePart") then
											a9.CanCollide = _F
										end
									end
									r.AssemblyLinearVelocity = _V3.zero
									r.AssemblyAngularVelocity = _V3.zero
								end
							end
						end
						function a4.stepInstaKill()
							if not a0("InstaKill", _F) then
								return
							end
							local a7 = a5.getRoot()
							if not a7 then
								return
							end
							local a8 = _tn(a0("IKRange", 60)) or 60
							local a9 = _tn(a0("IKHealthThreshold", 0)) or 0
							local a_ = a5.unwrapSelection(a0("InstaKillMode", "Hybrid"))
							for _, m in _ip(a6.getAllMobs()) do
								local r = a5.getRoot(m)
								local h = a5.getHumanoid(m)
								if r and h and h.Health > 0 and (a7.Position - r.Position).Magnitude <= a8 then
									if a9 == 0 or h.Health <= a9 then
										a5.claimSimulationOwnership(r)
										if a_ == "Void" or a_ == "Hybrid" then
											local ba = aR.FallenPartsDestroyHeight or -500
											_pc(function()
												m:PivotTo(_cf(r.Position.X, ba - 100, r.Position.Z))
											end)
										end
										h.Health = 0
										a3.Stats.MobsInstaKilled += 1
									end
								end
							end
						end
						function a4.stepMainFarm(dt)
							if a4.stepSafetyRetreat() then
								return _T
							end
							if a0("AutoFarmPlrs", _F) then
								local a7 = a4.selectPlayerTarget()
								if a7 then
									return a4.engageTargetModel(a7, dt)
								end
							end
							if a0("AutoFarmMobs", _F) or a0("AutoGunDevil", _F) then
								local a7 = a4.selectMobTarget()
								if a7 then
									return a4.engageTargetModel(a7, dt)
								end
							end
							return _F
						end
					end
					do
						local a4 = {}
						a2.Loot = a4
						local a5 = a2.Util
						local a6 = { "Drops", "Loot", "Items", "Pickups", "DroppedItems", "Chests" }
						function a4.isCollectibleCandidate(a7)
							if not a7 or not a7.Parent then
								return _F
							end
							if a7:IsA("ProximityPrompt") or a7:IsA("ClickDetector") then
								return _T
							end
							local a8 = _slw(a7.Name)
							if
								_sfi(a8, "chest", 1, _T)
								or _sfi(a8, "drop", 1, _T)
								or _sfi(a8, "loot", 1, _T)
								or _sfi(a8, "yen", 1, _T)
								or _sfi(a8, "bag", 1, _T)
								or _sfi(a8, "crate", 1, _T)
							then
								return _T
							end
							return _F
						end
						function a4.collectNearestItem(a7)
							local a8 = a5.getRoot()
							if not a8 then
								return _F
							end
							local a9 = os.clock()
							local a_ = _tn(a7 and a0("ChestRange", 200) or a0("LootRange", 180)) or 180
							local ba, bc, bd = nil, nil, a_
							local function be(bf)
								if not bf then
									return
								end
								for _, bi in _ip(bf:GetDescendants()) do
									local bj = a3.LootCooldowns[bi]
									if not bj or a9 >= bj then
										local bk = _sfi(_slw(bi.Name), "chest", 1, _T) ~= nil
										local bl = a7 and bk or (not a7 and a4.isCollectibleCandidate(bi) and not bk)
										if bl then
											local bm = bi:IsA("ProximityPrompt")
												or bi:IsA("ClickDetector")
												or bi:FindFirstChildWhichIsA("ProximityPrompt", _T) ~= nil
												or bi:FindFirstChildWhichIsA("ClickDetector", _T) ~= nil
												or bi:FindFirstChildWhichIsA("TouchTransmitter", _T) ~= nil
											if bm then
												local bn = (bi:IsA("ProximityPrompt") or bi:IsA("ClickDetector"))
														and bi.Parent
													or bi
												local bo = a5.resolvePosition(bn)
												if bo then
													local d = (a8.Position - bo).Magnitude
													if d < bd then
														bd = d
														ba = bi
														bc = bo
													end
												end
											end
										end
									end
								end
							end
							for _, bf in _ip(a6) do
								be(aR:FindFirstChild(bf))
								local bi = aR:FindFirstChild("World")
								if bi then
									be(bi:FindFirstChild(bf))
								end
							end
							if not ba or not bc then
								return _F
							end
							a3.LootCooldowns[ba] = a9 + 2.0
							if bd > 9 then
								a5.moveKeepRotation(bc, _vn(0, 2.5, 0))
							end
							local bf = a5.firePrompt(ba) or a5.fireClick(ba) or a5.touchPart(ba)
							if bf then
								if a7 then
									a3.Stats.ChestsOpened += 1
								else
									a3.Stats.DropsCollected += 1
								end
							end
							return bf
						end
						function a4.stepLootAndChests()
							local a7 = os.clock()
							if a0("AutoLootDrops", _F) and (a7 - a3.LastLootAt) >= 0.4 then
								a3.LastLootAt = a7
								if a4.collectNearestItem(_F) then
									return _T
								end
							end
							if a0("AutoOpenChests", _F) and (a7 - a3.LastChestAt) >= 0.55 then
								a3.LastChestAt = a7
								if a4.collectNearestItem(_T) then
									return _T
								end
							end
							return _F
						end
					end
					do
						local a4 = {}
						a2.Contracts = a2.Contracts or {}
						a2.ContractSys = a4
						local a5 = a2.Util
						local a6 = a2.Entities
						local a7 = a2.Farm
						function a4.isInMission()
							if not aS then
								return _F
							end
							local a8 = aS:GetAttribute("InMission")
							if a8 == _T then
								return _T
							end
							local a9 = a5.getCharacter()
							if a9 and a9:GetAttribute("InMission") == _T then
								return _T
							end
							return _F
						end
						function a4.findTemptationDoor()
							local a8 = aR:FindFirstChild("World")
							local a9 = a8 and a8:FindFirstChild("Dialog")
							local a_ = a9 and a9:FindFirstChild("TemptationModel")
							if a_ then
								local ba = a_:FindFirstChildWhichIsA("BasePart", _T)
								if ba then
									return a_, ba
								end
							end
							return nil, nil
						end
						function a4.teleportToTemptationDoor()
							local _, a8 = a4.findTemptationDoor()
							if a8 then
								a5.moveToCFrame(_cf(a8.Position) * _cf(0, 0, 4))
								a1("Devil Hunter", "TP'd to Temptation Door", 2)
								return _T
							end
							a1("Devil Hunter", "No Temptation Door found", 2)
							return _F
						end
						function a4.teleportToYakuzaHQ()
							local a8 = a2.Areas["Yakuza HQ"] or _cf(-1134, 6, -995)
							local ok = a5.moveToCFrame(a8 * _cf(0, 0, 4))
							if ok then
								a3.Stats.TeleportsExecuted += 1
								a1("Devil Hunter", "TP'd to Yakuza HQ", 2)
							end
							return ok
						end
						function a4.findContractTarget(a8)
							if type(a8) ~= "string" or a8 == "" then
								return nil
							end
							local a9 = _slw(a8)
							local a_ = aR:FindFirstChild("World")
							local ba = {
								a_ and a_:FindFirstChild("Dialog"),
								a_ and a_:FindFirstChild("NPCs"),
								aR:FindFirstChild("NPCs"),
								a_,
								aR,
							}
							for _, bc in _ip(ba) do
								if bc then
									local bd = bc:FindFirstChild(a8)
									if bd and (bd:IsA("Model") or bd:IsA("BasePart")) then
										return bd
									end
								end
							end
							for _, bc in _ip(aR:GetDescendants()) do
								if bc:IsA("Model") or bc:IsA("BasePart") then
									local bd = bc:GetAttribute("NpcName")
									if
										bc.Name == a8
										or (type(bd) == "string" and _slw(bd) == a9)
										or _sfi(_slw(bc.Name), a9, 1, _T)
									then
										local be = bc:IsA("BasePart") and bc
											or bc:FindFirstChildWhichIsA("BasePart", _T)
										if be then
											return bc
										end
									end
								end
							end
							return nil
						end
						function a4.teleportToContractTarget(a8)
							local a9 = a5.unwrapSelection(a8 or a0("ContractPick", aV.SelectedNPC or "Contract NPC"))
							local a_ = a4.findContractTarget(a9)
							if a_ then
								local cf = a5.resolveCFrame(a_)
								if cf then
									a5.moveToCFrame(cf * _cf(0, 0, 4))
									a3.Stats.TeleportsExecuted += 1
									a1("Contracts", "TP'd to " .. _ts(a9), 2)
									return _T
								end
							end
							a1("Contracts", "Not found: " .. _ts(a9), 2)
							return _F
						end
						function a4.interactYakuzaService(a8)
							local a9 = a5.unwrapSelection(a8 or a0("YakuzaContractAction", "Yakuza Contract Swapper"))
							local a_ = a4.findContractTarget(a9)
							if not a_ then
								a1("Contracts", "Service NPC not found: " .. _ts(a9), 2)
								return _F
							end
							local cf = a5.resolveCFrame(a_)
							if cf then
								a5.moveToCFrame(cf * _cf(0, 0, 4))
								_tkw(0.12)
								local ba = a5.firePrompt(a_) or a5.fireClick(a_)
								a1("Contracts", (ba and "Interacted with " or "TP'd to ") .. _ts(a9), 2)
								return _T
							end
							return _F
						end
						function a4.stepCleanupDuty()
							if not a0("CleanupDuty", _F) then
								return _F
							end
							local a8 = a5.getRoot()
							if not a8 then
								return _F
							end
							local a9 = os.clock()
							if (a9 - a3.LastCleanupAt) < (_tn(a0("ContractStepDelay", 0.45)) or 0.45) then
								return _F
							end
							a3.LastCleanupAt = a9
							local a_, ba, bc = nil, nil, math.huge
							local bd = aR:FindFirstChild("World")
							local be = {
								bd and bd:FindFirstChild("OverworldMissions"),
								aR:FindFirstChild("OverworldMissions"),
								bd and bd:FindFirstChild("Dialog"),
								aR,
							}
							local bf = _F
							for _, bi in _ip(be) do
								if bi and not bf then
									for _, bj in _ip(bi:GetDescendants()) do
										if bj:IsA("ProximityPrompt") and bj.Enabled then
											local bk = a3.PromptCooldowns[bj]
											if not bk or a9 >= bk then
												local p = bj.Parent
												local bl = _slw(p and p.Name or "")
												local bm = _slw(bj.ObjectText or "")
												local bn = _slw(bj.ActionText or "")
												local bo = _sfi(bl, "clean", 1, _T)
													or _sfi(bm, "clean", 1, _T)
													or _sfi(bn, "clean", 1, _T)
													or _sfi(bl, "trash", 1, _T)
													or _sfi(bl, "debris", 1, _T)
													or _sfi(bl, "corpse", 1, _T)
													or _sfi(bl, "mop", 1, _T)
												if bo and p then
													local bq = p:IsA("BasePart") and p
														or p:FindFirstChildWhichIsA("BasePart", _T)
													if bq then
														local d = (a8.Position - bq.Position).Magnitude
														if d < bc then
															bc = d
															a_ = bj
															ba = bq
														end
													end
												end
											end
										end
									end
									if bi == aR then
										bf = _T
									end
								end
							end
							if a_ and ba then
								a3.PromptCooldowns[a_] = a9 + 1.5
								a5.moveToCFrame(ba.CFrame * _cf(0, 0, 3))
								if a5.firePrompt(a_) then
									a3.Stats.CleanupPromptsFired += 1
								end
								return _T
							end
							return _F
						end
						function a4.stepVaultDoors()
							if not a0("AutoVaultDoors", _F) then
								return _F
							end
							local a8 = os.clock()
							if (a8 - a3.LastVaultAt) < 1.0 then
								return _F
							end
							a3.LastVaultAt = a8
							local a9 = a5.unwrapSelection(a0("VaultDoorPick", "Vault Door 1"))
							local a_ = a4.findContractTarget(a9)
							if not a_ then
								return _F
							end
							local cf = a5.resolveCFrame(a_)
							if cf then
								local ba = a5.getRoot()
								if ba and (ba.Position - cf.Position).Magnitude > 10 then
									a5.moveToCFrame(cf * _cf(0, 0, 4))
								end
								return a5.firePrompt(a_) or a5.fireClick(a_)
							end
							return _F
						end
						function a4.findOverworldMissionObjective()
							local a8 = a5.getRoot()
							if not a8 then
								return nil, nil
							end
							local a9, a_ = nil, math.huge
							local ba = aR:FindFirstChild("World")
							local bc = {
								aR:FindFirstChild("OverworldMissions"),
								ba and ba:FindFirstChild("OverworldMissions"),
								aR:FindFirstChild("Missions"),
								ba and ba:FindFirstChild("Missions"),
							}
							for _, bd in _ip(bc) do
								if bd then
									for _, be in _ip(bd:GetDescendants()) do
										if be:IsA("ProximityPrompt") and be.Enabled then
											local bf = a3.PromptCooldowns[be]
											if not bf or os.clock() >= bf then
												local bi = a5.resolvePosition(be.Parent)
												if bi then
													local d = (a8.Position - bi).Magnitude
													if d < a_ then
														a_ = d
														a9 = be
													end
												end
											end
										end
									end
								end
							end
							return a9, a_
						end
						function a4.tryTriggerContractTurnIn()
							local a8 = a5.getPacketRemote()
							if a8 and a8:IsA("RemoteEvent") then
								_pc(a8.FireServer, a8, "TurnIn")
							end
							local a9 = a4.findContractTarget("Contract NPC")
								or a4.findContractTarget("Yakuza Assistant")
								or a4.findContractTarget("Yakuza Leader")
							if a9 then
								local cf = a5.resolveCFrame(a9)
								if cf then
									a5.moveToCFrame(cf * _cf(0, 0, 4))
									if a5.firePrompt(a9) or a5.fireClick(a9) then
										a3.Stats.ContractsTurnedIn += 1
										return _T
									end
								end
							end
							return _F
						end
						function a4.tryAcceptContractOrMission()
							local a8 = a5.unwrapSelection(a0("ContractPick", aV.SelectedNPC or "Contract NPC"))
							local a9 = a4.findContractTarget(a8)
								or a4.findContractTarget("Contract NPC")
								or a4.findContractTarget("Yakuza Assistant")
							if a9 then
								local cf = a5.resolveCFrame(a9)
								if cf then
									a5.moveToCFrame(cf * _cf(0, 0, 4))
									if a5.firePrompt(a9) or a5.fireClick(a9) then
										a3.Stats.ContractsAccepted += 1
										return _T
									end
								end
							end
							return _F
						end
						function a4.stepContractsAndMissions(dt)
							if a4.stepCleanupDuty() then
								return _T
							end
							if a4.stepVaultDoors() then
								return _T
							end
							local a8 = a0("MissionFarmEnabled", _F)
							local a9 = a0("AutoContracts", _F)
							local a_ = a0("AutoOverworldMissions", _F)
							if not a8 and not a9 and not a_ then
								return _F
							end
							local ba = os.clock()
							local bc = _tn(a0("ContractStepDelay", 0.45)) or 0.45
							if (ba - a3.LastContractAt) < bc then
								return _F
							end
							a3.LastContractAt = ba
							if a_ or a8 then
								local bd = a4.findOverworldMissionObjective()
								if bd and bd.Parent then
									local cf = a5.resolveCFrame(bd.Parent)
									if cf then
										a3.PromptCooldowns[bd] = ba + 1.5
										a5.moveToCFrame(cf * _cf(0, 0, 3))
										a5.firePrompt(bd)
										return _T
									end
								end
							end
							local bd = a4.isInMission()
							if not bd then
								if a0("AutoAcceptContracts", _F) or a9 or a8 then
									if a4.tryAcceptContractOrMission() then
										return _T
									end
								end
							else
								if a0("ContractCombatAssist", _T) then
									local be = a7.selectMobTarget()
									if be then
										return a7.engageTargetModel(be, dt)
									end
								end
								if a0("AutoTurnInContracts", _F) then
									if a4.tryTriggerContractTurnIn() then
										return _T
									end
								end
							end
							return _F
						end
					end
					do
						local a4 = {}
						local a5 = {}
						a2.Teleports = a4
						a2.Spots = a5
						local a6 = a2.Util
						local a7 = a2.Entities
						function a4.teleportToArea(a8)
							local a9 = a6.unwrapSelection(a8 or a0("AreaSelect", aV.SelectedArea or "Yakuza HQ"))
							local cf = a2.Areas[a9]
							if cf then
								a6.moveToCFrame(cf * _cf(0, 3, 0))
								a3.Stats.TeleportsExecuted += 1
								a1("Teleport", "TP'd to " .. _ts(a9), 2)
								return _T
							end
							a1("Teleport", "Unknown area: " .. _ts(a9), 2)
							return _F
						end
						function a4.refreshNPCs()
							local a8 = a7.getAllDialogNPCs()
							if
								aT
								and aT.Options
								and aT.Options.NavNPCSelect
								and type(aT.Options.NavNPCSelect.SetValues) == "function"
							then
								_pc(aT.Options.NavNPCSelect.SetValues, aT.Options.NavNPCSelect, a8)
							end
							return a8
						end
						function a4.teleportToNPC(a8)
							local a9 = a6.unwrapSelection(a8 or a0("NavNPCSelect", aV.NavNPCSelect or "-- none --"))
							if not a9 or a9 == "-- none --" then
								a1("Teleport", "Select an NPC first", 2)
								return _F
							end
							local a_ = a3.NPCMap[a9]
							if not a_ or not a_.Parent then
								a7.getAllDialogNPCs()
								a_ = a3.NPCMap[a9]
							end
							if a_ and a_.Parent then
								local cf = a6.resolveCFrame(a_)
								if cf then
									a6.moveToCFrame(cf * _cf(0, 0, 4))
									a3.Stats.TeleportsExecuted += 1
									a1("Teleport", "TP'd to " .. _ts(a9), 2)
									return _T
								end
							end
							a1("Teleport", "NPC no longer available", 2)
							return _F
						end
						function a4.teleportToCoordinates(a8)
							local a9 = a8 or a0("CoordInput", aV.CoordInput or "")
							local a_ = a6.parseCoordOrInstance(a9)
							if a_ then
								a6.moveKeepRotation(a_, _vn(0, 3, 0))
								a3.Stats.TeleportsExecuted += 1
								a1("Teleport", "TP'd to " .. a6.formatCoords(a_), 2)
								return _T
							end
							a1("Teleport", "Invalid coordinates or instance path", 2)
							return _F
						end
						function a4.copyCurrentCoords()
							local a8 = a6.getRoot()
							if not a8 then
								a1("Teleport", "No character root found", 2)
								return _F
							end
							local a9 = a6.formatCoords(a8.Position)
							if a6.copyToClipboard(a9) then
								a1("Teleport", "Copied: " .. a9, 2)
							else
								a1("Teleport", "Coords: " .. a9, 3)
							end
							return _T
						end
						function a4.stepAttachNearby()
							if not a0("AttachNearby", _F) then
								return
							end
							local a8 = a6.getRoot()
							if not a8 then
								return
							end
							local a9, a_ = nil, math.huge
							for _, ba in _ip(aJ:GetPlayers()) do
								if ba ~= aS and ba.Character and a6.isAlive(ba.Character) then
									local r = a6.getRoot(ba.Character)
									if r then
										local d = (a8.Position - r.Position).Magnitude
										if d < a_ then
											a_ = d
											a9 = r
										end
									end
								end
							end
							if a9 then
								local ba = _tn(a0("NavAttachR", 4)) or 4
								local bc = _tn(a0("NavAttachY", 0)) or 0
								local bd = _tn(a0("NavAttachZ", 4)) or 4
								a8.CFrame = a9.CFrame * _cf(ba, bc, bd)
								a8.AssemblyLinearVelocity = _V3.zero
							end
						end
						function a5.loadFromDisk()
							local a8 = a6.readFileSafe(a2.Exec.savedSpotsFile)
							if not a8 or not aN then
								return
							end
							local ok, a9 = _pc(aN.JSONDecode, aN, a8)
							if ok and type(a9) == "table" then
								for a_, ba in _pr(a9) do
									if type(a_) == "string" and type(ba) == "table" and #ba == 12 then
										a3.SavedSpots[a_] = _cf(table.unpack(ba))
									end
								end
							end
						end
						function a5.saveToDisk()
							if not aN then
								return
							end
							local a8 = {}
							for a9, cf in _pr(a3.SavedSpots) do
								if _tf(cf) == "CFrame" then
									a8[a9] = { cf:GetComponents() }
								end
							end
							local ok, a9 = _pc(aN.JSONEncode, aN, a8)
							if ok and type(a9) == "string" then
								a6.writeFileSafe(a2.Exec.savedSpotsFile, a9)
							end
						end
						function a5.getSpotNames()
							local a8 = {}
							for a9 in _pr(a3.SavedSpots) do
								_tin(a8, a9)
							end
							table.sort(a8)
							if #a8 == 0 then
								_tin(a8, "-- none --")
							end
							return a8
						end
						function a5.refreshDropdown()
							if
								aT
								and aT.Options
								and aT.Options.SavedSpotList
								and type(aT.Options.SavedSpotList.SetValues) == "function"
							then
								_pc(aT.Options.SavedSpotList.SetValues, aT.Options.SavedSpotList, a5.getSpotNames())
							end
						end
						function a5.saveNamedSpot(a8)
							local a9 = a6.getRoot()
							if not a9 then
								a1("Saved Spots", "No character found", 2)
								return _F
							end
							local a_ = a6.trim(a8 or a0("SavedSpotName", "Spot 1"))
							if a_ == "" then
								a_ = "Spot " .. _ts(#a5.getSpotNames() + 1)
							end
							a3.SavedSpots[a_] = a9.CFrame
							aV.SavedSpot = a9.CFrame
							aV.SelectedSavedSpot = a_
							a5.saveToDisk()
							a5.refreshDropdown()
							a1("Saved Spots", "Saved '" .. a_ .. "'", 2)
							return _T
						end
						function a5.teleportToNamedSpot(a8)
							local a9 = a6.unwrapSelection(a8 or a0("SelectedSavedSpot", aV.SelectedSavedSpot))
							local cf = a9 and a3.SavedSpots[a9]
							if _tf(cf) == "CFrame" then
								a6.moveToCFrame(cf)
								a3.Stats.TeleportsExecuted += 1
								a1("Saved Spots", "TP'd to '" .. _ts(a9) .. "'", 2)
								return _T
							end
							a1("Saved Spots", "Spot not found", 2)
							return _F
						end
						function a5.deleteNamedSpot(a8)
							local a9 = a6.unwrapSelection(a8 or a0("SelectedSavedSpot", aV.SelectedSavedSpot))
							if a9 and a3.SavedSpots[a9] then
								a3.SavedSpots[a9] = nil
								a5.saveToDisk()
								a5.refreshDropdown()
								a1("Saved Spots", "Forgot '" .. _ts(a9) .. "'", 2)
								return _T
							end
							a1("Saved Spots", "No spot selected", 2)
							return _F
						end
						function a5.nudgePlayer(a8)
							local a9 = a6.getRoot()
							if not a9 then
								return _F
							end
							a6.moveToCFrame(a9.CFrame * _cf(a8))
							return _T
						end
						function a5.saveRejoinSpot()
							local a8 = a6.getRoot()
							if not a8 or not aN then
								return _F
							end
							local a9 = { place = game.PlaceId, at = os.time(), cf = { a8.CFrame:GetComponents() } }
							local ok, a_ = _pc(aN.JSONEncode, aN, a9)
							if ok and type(a_) == "string" then
								return a6.writeFileSafe(a2.Exec.rejoinSpotFile, a_)
							end
							return _F
						end
						function a5.restoreRejoinSpot()
							local a8 = a6.readFileSafe(a2.Exec.rejoinSpotFile)
							if not a8 or not aN then
								return _F
							end
							local ok, a9 = _pc(aN.JSONDecode, aN, a8)
							if not ok or type(a9) ~= "table" then
								return _F
							end
							if a9.place ~= game.PlaceId or type(a9.cf) ~= "table" or #a9.cf ~= 12 then
								return _F
							end
							if type(a9.at) == "number" and (os.time() - a9.at) > 600 then
								return _F
							end
							local a_ = a6.getRoot()
							if not a_ then
								return _F
							end
							local ba = _cf(table.unpack(a9.cf))
							a6.moveToCFrame(ba)
							local bc = a2.Exec.resolve("delfile")
							if type(bc) == "function" then
								_pc(bc, a2.Exec.rejoinSpotFile)
							end
							a1("Rejoin Spot", "Restored previous server spot", 2)
							return _T
						end
						function a5.saveSpotAndRejoin()
							a5.saveRejoinSpot()
							if aO and aS then
								aZ("RejoinWithSpot", aO.TeleportToPlaceInstance, aO, game.PlaceId, game.JobId, aS)
							end
						end
						a5.loadFromDisk()
					end
					do
						local function a4(a5)
							if aT and aT.Options and aT.Options[a5] ~= nil then
								return _T
							end
							if aT and aT.Toggles and aT.Toggles[a5] ~= nil then
								return _T
							end
							return _F
						end
						local a5 = aU.FarmTab or aI.FarmTab
						if a5 and type(a5.AddGroupbox) == "function" then
							local a6 = a5:AddGroupbox("Target & Positioning", "crosshair")
							if not a4("TargetMob") then
								a6:AddDropdown("TargetMob", {
									Text = "Target Mob",
									Description = "Which mob Autofarm Mobs goes after",
									Values = a2.Entities.getUniqueMobNames(),
									Default = aV.TargetMob or "Any (Closest)",
									Callback = function(v)
										local a7 = a2.Util.unwrapSelection(v)
										aV.TargetMob = (a7 and a7 ~= "") and _ts(a7) or "Any (Closest)"
									end,
								})
							end
							if not a3.ButtonsAttached.RefreshMobsBtn and type(a6.AddButton) == "function" then
								a3.ButtonsAttached.RefreshMobsBtn = _T
								a6:AddButton({
									Text = "Refresh Mob List",
									Func = function()
										local a7 = a2.Entities.getUniqueMobNames()
										if
											aT
											and aT.Options
											and aT.Options.TargetMob
											and type(aT.Options.TargetMob.SetValues) == "function"
										then
											_pc(aT.Options.TargetMob.SetValues, aT.Options.TargetMob, a7)
										end
										a1("Farm", "Found " .. _ts(_mx(0, #a7 - 1)) .. " mob types", 2)
									end,
								})
							end
							if not a4("MobsHeight") then
								a6:AddSlider("MobsHeight", {
									Text = "Height Offset",
									Default = aV.MobsHeight or 0,
									Min = -25,
									Max = 25,
									Decimals = 1,
									Callback = function(v)
										aV.MobsHeight = _tn(v) or 0
									end,
								})
							end
							if not a4("FarmOffsetX") then
								a6:AddSlider("FarmOffsetX", {
									Text = "Offset X",
									Default = aV.FarmOffsetX or 0,
									Min = -20,
									Max = 20,
									Decimals = 1,
									Callback = function(v)
										aV.FarmOffsetX = _tn(v) or 0
									end,
								})
							end
							if not a4("FarmOffsetY") then
								a6:AddSlider("FarmOffsetY", {
									Text = "Offset Y",
									Default = aV.FarmOffsetY or 0,
									Min = -20,
									Max = 20,
									Decimals = 1,
									Callback = function(v)
										aV.FarmOffsetY = _tn(v) or 0
									end,
								})
							end
							if not a4("FarmOffsetZ") then
								a6:AddSlider("FarmOffsetZ", {
									Text = "Offset Z",
									Default = aV.FarmOffsetZ or 4,
									Min = -20,
									Max = 20,
									Decimals = 1,
									Callback = function(v)
										aV.FarmOffsetZ = _tn(v) or 4
									end,
								})
							end
							if not a4("FarmOrbitSpeed") then
								a6:AddSlider("FarmOrbitSpeed", {
									Text = "Orbit Speed",
									Default = aV.FarmOrbitSpeed or 2.2,
									Min = 0.2,
									Max = 10.0,
									Decimals = 1,
									Callback = function(v)
										aV.FarmOrbitSpeed = _tn(v) or 2.2
									end,
								})
							end
							if not a4("FarmOrbitRadius") then
								a6:AddSlider("FarmOrbitRadius", {
									Text = "Orbit Radius",
									Default = aV.FarmOrbitRadius or 6,
									Min = 2,
									Max = 25,
									Decimals = 1,
									Callback = function(v)
										aV.FarmOrbitRadius = _tn(v) or 6
									end,
								})
							end
							if not a4("TweenSpeed") then
								a6:AddSlider("TweenSpeed", {
									Text = "Tween Speed",
									Default = aV.TweenSpeed or 120,
									Min = 20,
									Max = 400,
									Decimals = 0,
									Callback = function(v)
										aV.TweenSpeed = _tn(v) or 120
									end,
								})
							end
							local a7 = a5:AddGroupbox("Player Farm & Bosses", "swords")
							if not a4("AutoFarmPlrs") then
								a7:AddToggle("AutoFarmPlrs", {
									Text = "Farm Players",
									Description = "Sticks to players and attacks them",
									Default = aV.AutoFarmPlrs == _T,
									Callback = function(v)
										aV.AutoFarmPlrs = v
									end,
								})
							end
							if not a4("TargetPlayerFarm") then
								a7:AddDropdown("TargetPlayerFarm", {
									Text = "Player Target",
									Description = "Who Farm Players goes after",
									Values = a2.Entities.getPlayerChoices(_T),
									Default = aV.TargetPlayerFarm or "Any (Closest)",
									Callback = function(v)
										local a8 = a2.Util.unwrapSelection(v)
										aV.TargetPlayerFarm = (a8 and a8 ~= "") and _ts(a8) or "Any (Closest)"
									end,
								})
							end
							if not a4("GunDevilAlert") then
								a7:AddToggle("GunDevilAlert", {
									Text = "Gun Devil Alert",
									Description = "Notifies when Gun Devil spawns in Entities",
									Default = aV.GunDevilAlert ~= _F,
									Callback = function(v)
										aV.GunDevilAlert = v
									end,
								})
							end
							if not a4("AutoFarmGunDevil") then
								a7:AddToggle("AutoFarmGunDevil", {
									Text = "Prioritize Gun Devil",
									Description = "Focuses Gun Devil whenever active",
									Default = aV.AutoFarmGunDevil == _T,
									Callback = function(v)
										aV.AutoFarmGunDevil = v
									end,
								})
							end
							if not a3.ButtonsAttached.TpGunDevilBtn and type(a7.AddButton) == "function" then
								a3.ButtonsAttached.TpGunDevilBtn = _T
								a7:AddButton({
									Text = "Teleport to Gun Devil",
									Func = function()
										local gd = a2.Entities.findGunDevil()
										local cf = gd and a2.Util.resolveCFrame(gd)
										if cf then
											a2.Util.moveToCFrame(cf * _cf(0, 0, 6))
											a3.Stats.TeleportsExecuted += 1
											a1("Gun Devil", "TP'd to Gun Devil", 2)
										else
											a1("Gun Devil", "Gun Devil not found in Entities", 2)
										end
									end,
								})
							end
							if not a4("FarmAutoAttack") then
								a7:AddToggle("FarmAutoAttack", {
									Text = "Farm Auto M1",
									Default = aV.FarmAutoAttack ~= _F,
									Callback = function(v)
										aV.FarmAutoAttack = v
									end,
								})
							end
							if not a4("FarmAutoCrit") then
								a7:AddToggle("FarmAutoCrit", {
									Text = "Farm Auto Crit",
									Default = aV.FarmAutoCrit == _T,
									Callback = function(v)
										aV.FarmAutoCrit = v
									end,
								})
							end
							if not a4("FarmAutoEquip") then
								a7:AddToggle("FarmAutoEquip", {
									Text = "Farm Auto Equip",
									Default = aV.FarmAutoEquip ~= _F,
									Callback = function(v)
										aV.FarmAutoEquip = v
									end,
								})
							end
							if not a4("FarmSafeRetreat") then
								a7:AddToggle("FarmSafeRetreat", {
									Text = "Farm Low-HP Retreat",
									Description = "Pauses farm and retreats to safety on low HP",
									Default = aV.FarmSafeRetreat == _T,
									Callback = function(v)
										aV.FarmSafeRetreat = v
										if not v then
											a3.Retreating = _F
										end
									end,
								})
							end
							if not a4("SafeModeHeight") then
								a7:AddSlider("SafeModeHeight", {
									Text = "Safe Height",
									Default = aV.SafeModeHeight or 60,
									Min = 20,
									Max = 250,
									Decimals = 0,
									Callback = function(v)
										aV.SafeModeHeight = _tn(v) or 60
									end,
								})
							end
							local a8 = a5:AddGroupbox("Mob Control & Loot", "package")
							if not a4("FreezeRange") then
								a8:AddSlider("FreezeRange", {
									Text = "Freeze Range",
									Default = aV.FreezeRange or 60,
									Min = 15,
									Max = 300,
									Decimals = 0,
									Callback = function(v)
										aV.FreezeRange = _tn(v) or 60
									end,
								})
							end
							if not a4("BringRange") then
								a8:AddSlider("BringRange", {
									Text = "Bring Range",
									Default = aV.BringRange or 80,
									Min = 15,
									Max = 400,
									Decimals = 0,
									Callback = function(v)
										aV.BringRange = _tn(v) or 80
									end,
								})
							end
							if not a4("BringMaxCount") then
								a8:AddSlider("BringMaxCount", {
									Text = "Bring Max Mobs",
									Default = aV.BringMaxCount or 12,
									Min = 1,
									Max = 30,
									Decimals = 0,
									Callback = function(v)
										aV.BringMaxCount = _tn(v) or 12
									end,
								})
							end
							if not a4("MobBreaker") then
								a8:AddToggle("MobBreaker", {
									Text = "Mob Breaker",
									Description = "Strips mob collision and body movers nearby",
									Default = aV.MobBreaker == _T,
									Callback = function(v)
										aV.MobBreaker = v
									end,
								})
							end
							if not a4("MobBreakerRange") then
								a8:AddSlider("MobBreakerRange", {
									Text = "Mob Breaker Range",
									Default = aV.MobBreakerRange or 85,
									Min = 15,
									Max = 300,
									Decimals = 0,
									Callback = function(v)
										aV.MobBreakerRange = _tn(v) or 85
									end,
								})
							end
							if not a4("IKRange") then
								a8:AddSlider("IKRange", {
									Text = "Insta Kill Range",
									Description = "How far Insta Kill reaches",
									Default = aV.IKRange or 60,
									Min = 10,
									Max = 300,
									Decimals = 0,
									Callback = function(v)
										aV.IKRange = _tn(v) or 60
									end,
								})
							end
							if not a4("InstaKillMode") then
								a8:AddDropdown("InstaKillMode", {
									Text = "Insta Kill Mode",
									Values = { "Hybrid", "HealthZero", "Void" },
									Default = aV.InstaKillMode or "Hybrid",
									Callback = function(v)
										aV.InstaKillMode = _ts(a2.Util.unwrapSelection(v) or "Hybrid")
									end,
								})
							end
							if not a4("AutoLootDrops") then
								a8:AddToggle("AutoLootDrops", {
									Text = "Auto Loot Drops",
									Default = aV.AutoLootDrops == _T,
									Callback = function(v)
										aV.AutoLootDrops = v
									end,
								})
							end
							if not a4("LootRange") then
								a8:AddSlider("LootRange", {
									Text = "Loot Range",
									Default = aV.LootRange or 180,
									Min = 20,
									Max = 600,
									Decimals = 0,
									Callback = function(v)
										aV.LootRange = _tn(v) or 180
									end,
								})
							end
							if not a4("AutoOpenChests") then
								a8:AddToggle("AutoOpenChests", {
									Text = "Auto Open Chests",
									Default = aV.AutoOpenChests == _T,
									Callback = function(v)
										aV.AutoOpenChests = v
									end,
								})
							end
							if not a4("ChestRange") then
								a8:AddSlider("ChestRange", {
									Text = "Chest Range",
									Default = aV.ChestRange or 200,
									Min = 20,
									Max = 600,
									Decimals = 0,
									Callback = function(v)
										aV.ChestRange = _tn(v) or 200
									end,
								})
							end
						end
						local a6 = aU.ContractTab or aI.ContractTab
						if a6 and type(a6.AddGroupbox) == "function" then
							local a7 = a6:AddGroupbox("Missions & Contract Loops", "clipboard-check")
							if not a4("MissionFarmEnabled") then
								a7:AddToggle("MissionFarmEnabled", {
									Text = "Mission Farm",
									Description = "Accepts and clears active missions",
									Default = aV.MissionFarmEnabled == _T,
									Callback = function(v)
										aV.MissionFarmEnabled = v
									end,
								})
							end
							if not a4("AutoContracts") then
								a7:AddToggle("AutoContracts", {
									Text = "Auto Contracts",
									Description = "Runs contract acceptance, combat assist and turn-in",
									Default = aV.AutoContracts == _T,
									Callback = function(v)
										aV.AutoContracts = v
									end,
								})
							end
							if not a4("AutoAcceptContracts") then
								a7:AddToggle("AutoAcceptContracts", {
									Text = "Auto Accept Contracts",
									Default = aV.AutoAcceptContracts == _T,
									Callback = function(v)
										aV.AutoAcceptContracts = v
									end,
								})
							end
							if not a4("AutoTurnInContracts") then
								a7:AddToggle("AutoTurnInContracts", {
									Text = "Auto Turn-In Contracts",
									Default = aV.AutoTurnInContracts == _T,
									Callback = function(v)
										aV.AutoTurnInContracts = v
									end,
								})
							end
							if not a4("AutoOverworldMissions") then
								a7:AddToggle("AutoOverworldMissions", {
									Text = "Auto Overworld Missions",
									Default = aV.AutoOverworldMissions == _T,
									Callback = function(v)
										aV.AutoOverworldMissions = v
									end,
								})
							end
							if not a4("ContractCombatAssist") then
								a7:AddToggle("ContractCombatAssist", {
									Text = "Contract Combat Assist",
									Default = aV.ContractCombatAssist ~= _F,
									Callback = function(v)
										aV.ContractCombatAssist = v
									end,
								})
							end
							if not a4("ContractStepDelay") then
								a7:AddSlider("ContractStepDelay", {
									Text = "Step Delay",
									Default = aV.ContractStepDelay or 0.45,
									Min = 0.15,
									Max = 2.5,
									Decimals = 2,
									Suffix = "s",
									Callback = function(v)
										aV.ContractStepDelay = _tn(v) or 0.45
									end,
								})
							end
							local a8 = a6:AddGroupbox("Vault Doors & Yakuza Services", "door-open")
							if not a4("VaultDoorPick") then
								a8:AddDropdown("VaultDoorPick", {
									Text = "Vault Door",
									Values = a2.VaultDoors,
									Default = aV.VaultDoorPick or "Vault Door 1",
									Callback = function(v)
										aV.VaultDoorPick = _ts(a2.Util.unwrapSelection(v) or "Vault Door 1")
									end,
								})
							end
							if not a4("AutoVaultDoors") then
								a8:AddToggle("AutoVaultDoors", {
									Text = "Auto Vault Door Prompt",
									Default = aV.AutoVaultDoors == _T,
									Callback = function(v)
										aV.AutoVaultDoors = v
									end,
								})
							end
							if not a3.ButtonsAttached.GoVaultBtn and type(a8.AddButton) == "function" then
								a3.ButtonsAttached.GoVaultBtn = _T
								a8:AddButton({
									Text = "Teleport to Vault Door",
									Func = function()
										a2.ContractSys.teleportToContractTarget(a0("VaultDoorPick", "Vault Door 1"))
									end,
								})
							end
							if not a4("YakuzaContractAction") then
								a8:AddDropdown("YakuzaContractAction", {
									Text = "Yakuza / Underground NPC",
									Values = a2.YakuzaServices,
									Default = aV.YakuzaContractAction or a2.YakuzaServices[1],
									Callback = function(v)
										aV.YakuzaContractAction =
											_ts(a2.Util.unwrapSelection(v) or a2.YakuzaServices[1])
									end,
								})
							end
							if not a3.ButtonsAttached.UseYakuzaServiceBtn and type(a8.AddButton) == "function" then
								a3.ButtonsAttached.UseYakuzaServiceBtn = _T
								a8:AddButton({
									Text = "TP & Interact Yakuza Service",
									Func = function()
										a2.ContractSys.interactYakuzaService(
											a0("YakuzaContractAction", a2.YakuzaServices[1])
										)
									end,
								})
							end
						end
						local a7 = aU.TeleportTab or aI.TeleportTab
						if a7 and type(a7.AddGroupbox) == "function" then
							local a8 = a7:AddGroupbox("NPC & Coordinate Teleports", "compass")
							if not a4("NavNPCSelect") then
								a8:AddDropdown("NavNPCSelect", {
									Text = "NPC Select",
									Description = "NPCs in World.Dialog & NPCs",
									Values = a2.Entities.getAllDialogNPCs(),
									Default = aV.NavNPCSelect or "-- none --",
									Callback = function(v)
										aV.NavNPCSelect = _ts(a2.Util.unwrapSelection(v) or "-- none --")
									end,
								})
							end
							if not a3.ButtonsAttached.RefreshNpcsBtn and type(a8.AddButton) == "function" then
								a3.ButtonsAttached.RefreshNpcsBtn = _T
								a8:AddButton({
									Text = "Refresh NPCs",
									Func = function()
										local a9 = a2.Teleports.refreshNPCs()
										a1("NPCs", "Refreshed (" .. _ts(#a9) .. " entries)", 2)
									end,
								})
								a8:AddButton({
									Text = "Teleport to NPC",
									Func = function()
										a2.Teleports.teleportToNPC()
									end,
								})
							end
							if not a4("CoordInput") then
								a8:AddInput("CoordInput", {
									Text = "Coordinates / Path",
									Default = aV.CoordInput or "",
									Placeholder = "x, y, z or Workspace.World...",
									Callback = function(v)
										aV.CoordInput = _ts(v or "")
									end,
								})
							end
							if not a3.ButtonsAttached.CoordTpBtn and type(a8.AddButton) == "function" then
								a3.ButtonsAttached.CoordTpBtn = _T
								a8:AddButton({
									Text = "TP to Coordinates",
									Func = function()
										a2.Teleports.teleportToCoordinates()
									end,
								})
								a8:AddButton({
									Text = "Copy Current Coords",
									Func = function()
										a2.Teleports.copyCurrentCoords()
									end,
								})
							end
							local a9 = a7:AddGroupbox("Attach & Saved Spots", "bookmark")
							if not a4("AttachNearby") then
								a9:AddToggle("AttachNearby", {
									Text = "Attach to Nearest",
									Description = "Sticks to the closest player",
									Default = aV.AttachNearby == _T,
									Callback = function(v)
										aV.AttachNearby = v
									end,
								})
							end
							if not a4("NavAttachR") then
								a9:AddSlider("NavAttachR", {
									Text = "Attach Offset X",
									Default = aV.NavAttachR or 4,
									Min = -20,
									Max = 20,
									Decimals = 1,
									Callback = function(v)
										aV.NavAttachR = _tn(v) or 4
									end,
								})
							end
							if not a4("NavAttachY") then
								a9:AddSlider("NavAttachY", {
									Text = "Attach Offset Y",
									Default = aV.NavAttachY or 0,
									Min = -20,
									Max = 20,
									Decimals = 1,
									Callback = function(v)
										aV.NavAttachY = _tn(v) or 0
									end,
								})
							end
							if not a4("NavAttachZ") then
								a9:AddSlider("NavAttachZ", {
									Text = "Attach Offset Z",
									Default = aV.NavAttachZ or 4,
									Min = -20,
									Max = 20,
									Decimals = 1,
									Callback = function(v)
										aV.NavAttachZ = _tn(v) or 4
									end,
								})
							end
							if not a4("SavedSpotName") then
								a9:AddInput("SavedSpotName", {
									Text = "Spot Name",
									Default = aV.SavedSpotName or "Spot 1",
									Placeholder = "Spot name...",
									Callback = function(v)
										aV.SavedSpotName = _ts(v or "Spot 1")
									end,
								})
							end
							if not a4("SavedSpotList") then
								a9:AddDropdown("SavedSpotList", {
									Text = "Your Saved Spots",
									Values = a2.Spots.getSpotNames(),
									Default = aV.SelectedSavedSpot or "-- none --",
									Callback = function(v)
										aV.SelectedSavedSpot = _ts(a2.Util.unwrapSelection(v) or "")
									end,
								})
							end
							if not a4("RejoinSameSpot") then
								a9:AddToggle("RejoinSameSpot", {
									Text = "Rejoin Same Spot",
									Description = "Restores your saved rejoin spot on load",
									Default = aV.RejoinSameSpot == _T,
									Callback = function(v)
										aV.RejoinSameSpot = v
									end,
								})
							end
							if not a4("SpotOffsetStep") then
								a9:AddSlider("SpotOffsetStep", {
									Text = "Nudge Step",
									Default = aV.SpotOffsetStep or 5,
									Min = 1,
									Max = 50,
									Decimals = 0,
									Callback = function(v)
										aV.SpotOffsetStep = _tn(v) or 5
									end,
								})
							end
							if not a3.ButtonsAttached.SpotBtns and type(a9.AddButton) == "function" then
								a3.ButtonsAttached.SpotBtns = _T
								a9:AddButton({
									Text = "Save Named Spot",
									Func = function()
										a2.Spots.saveNamedSpot()
									end,
								})
								a9:AddButton({
									Text = "TP to Named Spot",
									Func = function()
										a2.Spots.teleportToNamedSpot()
									end,
								})
								a9:AddButton({
									Text = "Forget Named Spot",
									Func = function()
										a2.Spots.deleteNamedSpot()
									end,
								})
								a9:AddButton({
									Text = "Nudge Up",
									Func = function()
										local a_ = _tn(a0("SpotOffsetStep", 5)) or 5
										a2.Spots.nudgePlayer(_vn(0, a_, 0))
									end,
								})
								a9:AddButton({
									Text = "Nudge Down",
									Func = function()
										local a_ = _tn(a0("SpotOffsetStep", 5)) or 5
										a2.Spots.nudgePlayer(_vn(0, -a_, 0))
									end,
								})
								a9:AddButton({
									Text = "Nudge Right",
									Func = function()
										local a_ = _tn(a0("SpotOffsetStep", 5)) or 5
										a2.Spots.nudgePlayer(_vn(a_, 0, 0))
									end,
								})
								a9:AddButton({
									Text = "Nudge Left",
									Func = function()
										local a_ = _tn(a0("SpotOffsetStep", 5)) or 5
										a2.Spots.nudgePlayer(_vn(-a_, 0, 0))
									end,
								})
								a9:AddButton({
									Text = "Save Spot & Rejoin",
									Func = function()
										a2.Spots.saveSpotAndRejoin()
									end,
								})
							end
						end
					end
					do
						local function a4(a5, a6, fn)
							if a3.Conns[a5] and _tf(a3.Conns[a5]) == "RBXScriptConnection" then
								_pc(function()
									a3.Conns[a5]:Disconnect()
								end)
								a3.Conns[a5] = nil
							end
							if a6 and type(a6.Connect) == "function" then
								local ok, a7 = _pc(a6.Connect, a6, fn)
								if ok and a7 then
									a3.Conns[a5] = a7
								end
							end
						end
						local function a5()
							if
								aT
								and aT.Options
								and aT.Options.TargetPlayerFarm
								and type(aT.Options.TargetPlayerFarm.SetValues) == "function"
							then
								_pc(
									aT.Options.TargetPlayerFarm.SetValues,
									aT.Options.TargetPlayerFarm,
									a2.Entities.getPlayerChoices(_T)
								)
							end
						end
						if aJ then
							a4("PlayerAddedRefresh", aJ.PlayerAdded, a5)
							a4("PlayerRemovingRefresh", aJ.PlayerRemoving, a5)
						end
						_tin(S.StepHooks, {
							name = "DevilHunter_FarmStep",
							fn = function(dt)
								if a3.Unloaded or S.Unloaded then
									return
								end
								local a6 = os.clock()
								if (a6 - a3.HookClocks.Farm) < 0.06 then
									return
								end
								a3.HookClocks.Farm = a6
								a2.Farm.stepMainFarm(dt)
							end,
						})
						_tin(S.StepHooks, {
							name = "DevilHunter_MobControlAndLootStep",
							fn = function()
								if a3.Unloaded or S.Unloaded then
									return
								end
								local a6 = os.clock()
								if (a6 - a3.HookClocks.MobControl) >= 0.14 then
									a3.HookClocks.MobControl = a6
									a2.Farm.stepFreezeMobs()
									a2.Farm.stepBringMobs()
									a2.Farm.stepMobBreaker()
									a2.Farm.stepInstaKill()
								end
								if (a6 - a3.HookClocks.Loot) >= 0.2 then
									a3.HookClocks.Loot = a6
									a2.Loot.stepLootAndChests()
								end
							end,
						})
						_tin(S.StepHooks, {
							name = "DevilHunter_ContractsAndMonitorStep",
							fn = function(dt)
								if a3.Unloaded or S.Unloaded then
									return
								end
								local a6 = os.clock()
								if (a6 - a3.HookClocks.Contracts) < 0.15 then
									return
								end
								a3.HookClocks.Contracts = a6
								a2.Entities.stepGunDevilMonitor()
								a2.ContractSys.stepContractsAndMissions(dt)
							end,
						})
						_tin(S.StepHooks, {
							name = "DevilHunter_TeleportAndAttachStep",
							fn = function()
								if a3.Unloaded or S.Unloaded then
									return
								end
								a2.Teleports.stepAttachNearby()
								if not a3.RejoinSpotRestored then
									local a6 = os.clock()
									if (a6 - a3.HookClocks.Teleports) >= 0.8 then
										a3.HookClocks.Teleports = a6
										if a0("RejoinSameSpot", _F) and a2.Util.isAlive() then
											a3.RejoinSpotRestored = _T
											a2.Spots.restoreRejoinSpot()
										end
									end
								end
							end,
						})
						_tin(S.UnloadHooks, function()
							a3.Unloaded = _T
							a3.Retreating = _F
							a2.Util.cancelActiveTween()
							a2.Farm.restoreFrozenMobs()
							for k, a6 in _pr(a3.Conns) do
								if _tf(a6) == "RBXScriptConnection" then
									_pc(function()
										a6:Disconnect()
									end)
								end
								a3.Conns[k] = nil
							end
							table.clear(a3.PromptCooldowns)
							table.clear(a3.LootCooldowns)
						end)
					end
				end
			end)()
			if type(aH) == "function" then
				aH(aG)
			end
		end
		do
			local aH = (function()
				return function(aI)
					if type(aI) ~= "table" then
						return
					end
					local aJ = aI.Library
					local aK = aI.Window
					local aL = aI.Tabs or {}
					local S = aI.S or {}
					local aM = aI.State or S.State or {}
					local aN = aI.Connections or S.Connections or {}
					local aO = aI.ESPObjects or {}
					local aP = aI.DisabledParticles or {}
					local aQ = aI.AREAS or {}
					local aR = aI.CONTRACTS or {}
					S.State = S.State or aM
					S.Connections = S.Connections or aN
					S.TempConnections = S.TempConnections or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					local aS = aI.CLEAN_SLUG or "Devil_Hunter"
					local aT = aI.MoveExt or {}
					local aU = aI.VisualsExt or {}
					aI.MoveExt = aT
					aI.VisualsExt = aU
					aT._RegisteredButtons = aT._RegisteredButtons or {}
					aU._RegisteredButtons = aU._RegisteredButtons or {}
					local aV = {}
					local aW = {}
					local aX = {}
					local aY = {}
					local aZ = {}
					local a0 = {}
					local a1 = {}
					local a2 = {}
					local a3 = {
						Unloaded = _F,
						Conns = {},
						StepTimes = {
							Move = 0,
							Travel = 0,
							Esp = 0,
							EspLines = 0,
							Whitelist = 0,
							World = 0,
							Stats = 0,
							Alerts = 0,
							Streamer = 0,
						},
						Fly = { Active = _F, CFrame = nil },
						Freecam = { Active = _F, CFrame = nil, Yaw = 0, Pitch = 0, AnchoredRoot = _F },
						AirWalkPart = nil,
						ActiveTween = nil,
						LastClickTpAt = 0,
						LastVoidCheckAt = 0,
						Attach = { Angle = 0 },
						EspFont = nil,
						EspFontAttempted = _F,
						RainbowHue = 0,
						WhitelistSet = {},
						WhitelistPredicates = {},
						WhitelistActive = _F,
						WhitelistCache = {},
						Drawings = { Supported = nil, Players = {}, Mobs = {}, NPCs = {}, Custom = {} },
						EspBuckets = { Players = {}, Mobs = {}, NPCs = {}, Custom = {} },
						EspGui = { Holder = nil, Cache = {}, Threads = {}, Connections = {}, ShowLocalPlayer = _F },
						OrigLighting = nil,
						OrigCam = { FOV = nil, MaxZoom = nil, MinZoom = nil },
						OrigQuality = nil,
						Caches = {
							Noclip = {},
							Atmosphere = {},
							Effects = {},
							PotatoParts = {},
							StreamerText = {},
							AlertedBosses = {},
							AlertedDoors = {},
							AlertedStaff = {},
							Waypoints = {},
							ServerList = {},
							ServerRaw = {},
							ChatLines = {},
						},
						Chat = {
							Gui = nil,
							MainFrame = nil,
							Scroll = nil,
							StatusLabel = nil,
							Dragging = _F,
							DragStart = nil,
							StartPos = nil,
							MinMaxOpen = _T,
							HookedPlayers = {},
						},
						Webhook = { UsedTimestamps = {}, ReadyAt = 0, LastSentAt = 0, LowHpAlerted = _F },
						AntiKickInstalled = _F,
						RejoinTriggered = _F,
						HopBusy = _F,
						PoseOriginal = {},
					}
					aT.Runtime = a3
					aT.Util = aV
					aT.Movement = aW
					aT.Travel = aX
					aU.Runtime = a3
					aU.Util = aV
					aU.Movement = aW
					aU.Travel = aX
					aU.ESP = aY
					aU.World = aZ
					aU.Utility = a0
					aU.Server = a1
					aU.Webhook = a2
					do
						local a4 = nil
						do
							local gg = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(gg) == "function" then
								local ok, a5 = _pc(gg)
								if ok and type(a5) == "table" then
									a4 = a5
								end
							end
						end
						function aV.resolveExec(a5)
							if type(a5) ~= "string" then
								return nil
							end
							if type(a4) == "table" then
								local v = _rg(a4, a5)
								if v ~= nil then
									return v
								end
							end
							return _rg(_G, a5)
						end
						function aV.cloneref(a5)
							if _tf(a5) ~= "Instance" then
								return a5
							end
							local cr = aV.resolveExec("cloneref")
							if type(cr) == "function" then
								local ok, a6 = _pc(cr, a5)
								if ok and _tf(a6) == "Instance" then
									return a6
								end
							end
							return a5
						end
						function aV.getService(a5)
							if game and type(game.GetService) == "function" then
								local ok, a6 = _pc(game.GetService, game, a5)
								if ok and a6 then
									return aV.cloneref(a6)
								end
							end
							return nil
						end
						local a5 = aI.Players or aV.getService("Players")
						local a6 = aI.ReplicatedStorage or aV.getService("ReplicatedStorage")
						local a7 = aI.RunService or aV.getService("RunService")
						local a8 = aI.Lighting or aV.getService("Lighting")
						local a9 = aI.UserInputService or aV.getService("UserInputService")
						local a_ = aI.TeleportService or aV.getService("TeleportService")
						local ba = aI.HttpService or aV.getService("HttpService")
						local bc = aI.TweenService or aV.getService("TweenService")
						local bd = aI.VirtualUser or aV.getService("VirtualUser")
						local be = aV.getService("GuiService")
						local bf = aV.getService("CoreGui")
						local bi = aV.getService("Stats")
						local bj = aV.getService("MarketplaceService")
						local bk = aV.getService("VirtualInputManager")
						local bl = aV.getService("TextChatService")
						local bm = aV.getService("SoundService")
						aV.Services = {
							Players = a5,
							ReplicatedStorage = a6,
							RunService = a7,
							Lighting = a8,
							UserInputService = a9,
							TeleportService = a_,
							HttpService = ba,
							TweenService = bc,
							VirtualUser = bd,
							GuiService = be,
							CoreGui = bf,
							Stats = bi,
							MarketplaceService = bj,
							VirtualInputManager = bk,
							TextChatService = bl,
							SoundService = bm,
						}
						function aV.getLocalPlayer()
							if aI.LocalPlayer then
								return aI.LocalPlayer
							end
							if a5 then
								return a5.LocalPlayer
							end
							return nil
						end
						function aV.getWorkspace()
							if workspace ~= nil then
								return workspace
							end
							return aV.getService("Workspace")
						end
						function aV.getCamera()
							local ws = aV.getWorkspace()
							if ws and _tf(ws) == "Instance" then
								local ok, bn = _pc(function()
									return ws.CurrentCamera
								end)
								if ok and bn then
									return bn
								end
							end
							return nil
						end
						function aV.safeCall(bn, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							if type(aI.safeCall) == "function" then
								return aI.safeCall(bn, fn, ...)
							end
							local ok, bo, bq = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:" .. _ts(aS) .. ":M04:" .. _ts(bn) .. "] " .. _ts(bo))
							end
							return ok, bo, bq
						end
						function aV.notify(bn, bo, bq)
							if aJ and type(aJ.Notify) == "function" then
								_pc(function()
									aJ:Notify({ Title = _ts(bn or "Katalyst"), Description = _ts(bo or ""), Time = _tn(
										bq
									) or 3 })
								end)
							end
						end
						function aV.isUnloaded()
							return a3.Unloaded == _T or S.Unloaded == _T or (aJ and aJ.Unloaded == _T)
						end
						function aV.canAddControl(bn)
							if type(bn) ~= "string" or #bn == 0 then
								return _F
							end
							if not aJ or type(aJ.Options) ~= "table" then
								return _F
							end
							return aJ.Options[bn] == nil and (not aJ.Toggles or aJ.Toggles[bn] == nil)
						end
						function aV.canAddButton(bn)
							if type(bn) ~= "string" or #bn == 0 then
								return _F
							end
							if aU._RegisteredButtons[bn] then
								return _F
							end
							aU._RegisteredButtons[bn] = _T
							return _T
						end
						function aV.readFlag(bn, bo)
							if type(aM) == "table" and aM[bn] ~= nil then
								return aM[bn]
							end
							if aJ and type(aJ.Flags) == "table" and aJ.Flags[bn] ~= nil then
								return aJ.Flags[bn]
							end
							if
								aJ
								and type(aJ.Options) == "table"
								and type(aJ.Options[bn]) == "table"
								and aJ.Options[bn].Value ~= nil
							then
								return aJ.Options[bn].Value
							end
							if
								aJ
								and type(aJ.Toggles) == "table"
								and type(aJ.Toggles[bn]) == "table"
								and aJ.Toggles[bn].Value ~= nil
							then
								return aJ.Toggles[bn].Value
							end
							return bo
						end
						function aV.setFlag(bn, bo)
							if type(aM) == "table" then
								aM[bn] = bo
							end
							if
								aJ
								and type(aJ.Options) == "table"
								and type(aJ.Options[bn]) == "table"
								and type(aJ.Options[bn].SetValue) == "function"
							then
								_pc(function()
									aJ.Options[bn]:SetValue(bo)
								end)
							elseif
								aJ
								and type(aJ.Toggles) == "table"
								and type(aJ.Toggles[bn]) == "table"
								and type(aJ.Toggles[bn].SetValue) == "function"
							then
								_pc(function()
									aJ.Toggles[bn]:SetValue(bo)
								end)
							end
						end
						function aV.trackConn(bn, bo)
							if not bo then
								return nil
							end
							aV.clearConn(bn)
							a3.Conns[bn] = bo
							aN["M04_" .. _ts(bn)] = bo
							return bo
						end
						function aV.clearConn(bn)
							local c = a3.Conns[bn] or aN["M04_" .. _ts(bn)]
							if c then
								if
									_tf(c) == "RBXScriptConnection"
									or (type(c) == "table" and type(c.Disconnect) == "function")
								then
									_pc(function()
										c:Disconnect()
									end)
								end
							end
							a3.Conns[bn] = nil
							aN["M04_" .. _ts(bn)] = nil
						end
						function aV.getNow()
							local bn = aV.resolveExec("tick")
							if type(bn) == "function" then
								local ok, bo = _pc(bn)
								if ok and type(bo) == "number" then
									return bo
								end
							end
							return os.clock()
						end
						function aV.trim(s)
							if type(s) ~= "string" then
								return ""
							end
							return (_sgs(s, "^%s*(.-)%s*$", "%1"))
						end
						function aV.splitCsv(s)
							local bn = {}
							if type(s) ~= "string" then
								return bn
							end
							for bo in string.gmatch(s, "[^,]+") do
								local bq = aV.trim(bo):lower()
								if bq ~= "" then
									_tin(bn, bq)
								end
							end
							return bn
						end
						function aV.formatDuration(bn)
							local bo = _mx(0, _mf(_tn(bn) or 0))
							if bo >= 3600 then
								return _sf("%dh %02dm", _mf(bo / 3600), _mf((bo % 3600) / 60))
							elseif bo >= 60 then
								return _ts(_mf(bo / 60)) .. "m"
							end
							return _ts(bo) .. "s"
						end
						function aV.getCharacter(bn)
							local p = bn or aV.getLocalPlayer()
							if p and _tf(p) == "Instance" then
								local ok, ch = _pc(function()
									return p.Character
								end)
								if ok and ch then
									return ch
								end
							end
							return nil
						end
						function aV.getRoot(bn)
							local bo = bn
							if _tf(bn) == "Instance" and bn:IsA("Player") then
								bo = aV.getCharacter(bn)
							elseif not bn then
								bo = aV.getCharacter()
							end
							if _tf(bo) ~= "Instance" then
								return nil
							end
							if bo:IsA("BasePart") then
								return bo
							end
							return bo:FindFirstChild("HumanoidRootPart")
								or bo:FindFirstChild("Torso")
								or bo:FindFirstChild("UpperTorso")
								or bo:FindFirstChildWhichIsA("BasePart")
						end
						function aV.getHumanoid(bn)
							local bo = bn
							if _tf(bn) == "Instance" and bn:IsA("Player") then
								bo = aV.getCharacter(bn)
							elseif not bn then
								bo = aV.getCharacter()
							end
							if _tf(bo) ~= "Instance" then
								return nil
							end
							return bo:FindFirstChildOfClass("Humanoid")
						end
						function aV.isAlive(bn)
							local bo = aV.getCharacter(bn)
							if not bo then
								return _F
							end
							local bq = aV.getHumanoid(bo)
							local br = aV.getRoot(bo)
							return bq ~= nil and br ~= nil and bq.Health > 0
						end
						function aV.isTyping()
							if not a9 then
								return _F
							end
							local ok, tb = _pc(function()
								return a9:GetFocusedTextBox()
							end)
							return ok and tb ~= nil
						end
						function aV.getAttr(bn, bo)
							if _tf(bn) ~= "Instance" or type(bo) ~= "string" then
								return nil
							end
							local ok, bq = _pc(function()
								return bn:GetAttribute(bo)
							end)
							if ok and bq ~= nil and bq ~= "" then
								return _ts(bq)
							end
							return nil
						end
						function aV.getAttrsSorted(bn, bo)
							local bq = {}
							if _tf(bn) ~= "Instance" then
								return bq
							end
							local ok, br = _pc(function()
								return bn:GetAttributes()
							end)
							if not ok or type(br) ~= "table" then
								return bq
							end
							for k, v in _pr(br) do
								_tin(bq, _ts(k) .. "=" .. _ssb(_ts(v), 1, 40))
							end
							table.sort(bq)
							local bs = _tn(bo) or 12
							while #bq > bs do
								_trm(bq)
							end
							return bq
						end
						function aV.resolveInstancePath(bn)
							if _tf(bn) == "Instance" then
								return bn
							end
							if type(bn) ~= "string" or #bn == 0 then
								return nil
							end
							local bo = game
							for bq in string.gmatch(bn, "[^%./\\]+") do
								if not bo then
									return nil
								end
								if bq == "game" and bo == game then
									bo = game
								elseif bq == "workspace" and bo == game then
									bo = aV.getWorkspace()
								else
									bo = bo:FindFirstChild(bq)
								end
							end
							return bo
						end
						function aV.getWorldPos(bn)
							if _tf(bn) == "Vector3" then
								return bn
							elseif _tf(bn) == "CFrame" then
								return bn.Position
							end
							if type(bn) == "string" then
								local x, y, z = _smt(bn, "^%s*([%-%.%d]+)%s*,%s*([%-%.%d]+)%s*,%s*([%-%.%d]+)%s*$")
								if x and y and z then
									return _vn(_tn(x) or 0, _tn(y) or 0, _tn(z) or 0)
								end
								bn = aV.resolveInstancePath(bn)
							end
							if _tf(bn) ~= "Instance" then
								return nil
							end
							if bn:IsA("BasePart") then
								return bn.Position
							elseif bn:IsA("Model") then
								local ok, cf = _pc(function()
									return bn:GetPivot()
								end)
								if ok and _tf(cf) == "CFrame" then
									return cf.Position
								end
								local bp = bn:FindFirstChildWhichIsA("BasePart", _T)
								return bp and bp.Position or nil
							elseif bn:IsA("Attachment") then
								return bn.WorldPosition
							end
							local bp = bn:FindFirstChildWhichIsA("BasePart", _T)
							return bp and bp.Position or nil
						end
						function aV.getObjectCFrame(bn)
							if _tf(bn) == "CFrame" then
								return bn
							elseif _tf(bn) == "Vector3" then
								return _cf(bn)
							elseif _tf(bn) ~= "Instance" then
								return nil
							end
							if bn:IsA("BasePart") then
								return bn.CFrame
							elseif bn:IsA("Model") then
								local r = bn:FindFirstChild("HumanoidRootPart")
									or bn.PrimaryPart
									or bn:FindFirstChildWhichIsA("BasePart", _T)
								if r then
									return r.CFrame
								end
								local ok, cf = _pc(function()
									return bn:GetPivot()
								end)
								if ok and _tf(cf) == "CFrame" then
									return cf
								end
							end
							local bp = bn:FindFirstChildWhichIsA("BasePart", _T)
							return bp and bp.CFrame or nil
						end
						function aV.createInstance(bn, bo)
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
								if br ~= nil then
									_pc(function()
										bq.Parent = br
									end)
								end
							end
							return bq
						end
						function aV.isPlayerCharacter(bn)
							if _tf(bn) ~= "Instance" or not a5 then
								return _F
							end
							local lp = aV.getLocalPlayer()
							if bn:IsA("Player") then
								return bn ~= lp
							end
							local ok, bo = _pc(function()
								return a5:GetPlayerFromCharacter(bn)
							end)
							if ok and bo then
								return bo ~= lp
							end
							return _F
						end
						function aV.findPlayerEntity(bn)
							if type(bn) ~= "string" or #bn == 0 then
								return nil
							end
							local ws = aV.getWorkspace()
							local bo = ws and ws:FindFirstChild("World")
							local bq = bo and bo:FindFirstChild("Entities")
							if bq then
								local br = bq:FindFirstChild(bn)
								if br then
									return br
								end
								if a5 then
									for _, bs in _ip(a5:GetPlayers()) do
										if bs.Name == bn and bs.Character then
											local bt = bq:FindFirstChild(bs.Character.Name)
											if bt then
												return bt
											end
										end
									end
								end
							end
							return nil
						end
						function aV.ensureFolders()
							local bn = aV.resolveExec("isfolder")
							local bo = aV.resolveExec("makefolder")
							if type(bo) ~= "function" then
								return _F
							end
							for _, bq in _ip({
								"KatalystHub",
								"KatalystHub/assets",
								"KatalystHub/assets/fonts",
								"KatalystHub/logs",
							}) do
								local br = _F
								if type(bn) == "function" then
									local ok, bs = _pc(bn, bq)
									br = ok and bs == _T
								end
								if not br then
									_pc(bo, bq)
								end
							end
							return _T
						end
						function aV.readFileSafe(bn)
							local bo = aV.resolveExec("isfile")
							local bq = aV.resolveExec("readfile")
							if type(bo) ~= "function" or type(bq) ~= "function" then
								return nil
							end
							local br, bs = _pc(bo, bn)
							if not br or not bs then
								return nil
							end
							local bt, bu = _pc(bq, bn)
							if bt and type(bu) == "string" then
								return bu
							end
							return nil
						end
						function aV.writeFileSafe(bn, bo)
							local bq = aV.resolveExec("writefile")
							if type(bq) ~= "function" then
								return _F
							end
							aV.ensureFolders()
							local ok = _pc(bq, bn, _ts(bo))
							return ok
						end
						function aV.readJsonSafe(bn)
							local bo = aV.readFileSafe(bn)
							if not bo or not ba then
								return nil
							end
							local ok, bq = _pc(function()
								return ba:JSONDecode(bo)
							end)
							if ok and type(bq) == "table" then
								return bq
							end
							return nil
						end
						function aV.writeJsonSafe(bn, bo)
							if not ba or type(bo) ~= "table" then
								return _F
							end
							local ok, bq = _pc(function()
								return ba:JSONEncode(bo)
							end)
							if ok and type(bq) == "string" then
								return aV.writeFileSafe(bn, bq)
							end
							return _F
						end
						function aV.httpRequest(bn)
							if type(bn) ~= "table" then
								return nil
							end
							local bo = aV.resolveExec("request") or aV.resolveExec("http_request")
							if type(bo) ~= "function" then
								local bq = aV.resolveExec("syn")
								if type(bq) == "table" and type(bq.request) == "function" then
									bo = bq.request
								end
							end
							if type(bo) ~= "function" then
								local bq = aV.resolveExec("fluxus")
								if type(bq) == "table" and type(bq.request) == "function" then
									bo = bq.request
								end
							end
							if type(bo) ~= "function" then
								local bq = aV.resolveExec("http")
								if type(bq) == "table" and type(bq.request) == "function" then
									bo = bq.request
								end
							end
							if type(bo) == "function" then
								local ok, bq = _pc(bo, bn)
								if ok then
									return bq
								end
								return nil
							end
							if
								(bn.Method == nil or string.upper(_ts(bn.Method)) == "GET")
								and type(bn.Url) == "string"
							then
								local ok, bq = _pc(function()
									return game:HttpGet(bn.Url)
								end)
								if ok and type(bq) == "string" then
									return { Success = _T, StatusCode = 200, Body = bq }
								end
							end
							return nil
						end
						function aV.copyToClipboard(bn, bo)
							local bq = _ts(bn or "")
							local br = aV.resolveExec("setclipboard") or aV.resolveExec("toclipboard")
							if type(br) ~= "function" then
								local bs = aV.resolveExec("syn")
								if type(bs) == "table" and type(bs.write_clipboard) == "function" then
									br = bs.write_clipboard
								end
							end
							if type(br) == "function" then
								local ok = _pc(br, bq)
								if ok then
									aV.notify(bo or "Clipboard", "Copied: " .. bq, 2.5)
									return _T
								end
							end
							aV.notify(bo or "Clipboard", "Clipboard API unavailable on this executor", 2.5)
							return _F
						end
						function aV.registerStepHook(bn, fn)
							for _, bo in _ip(S.StepHooks) do
								if type(bo) == "table" and bo.name == bn then
									bo.fn = fn
									return
								end
							end
							_tin(S.StepHooks, { name = bn, fn = fn })
						end
						function aV.registerRenderHook(bn, fn)
							for _, bo in _ip(S.RenderHooks) do
								if type(bo) == "table" and bo.name == bn then
									bo.fn = fn
									return
								end
							end
							_tin(S.RenderHooks, { name = bn, fn = fn })
						end
						function aV.registerUnloadHook(fn)
							_tin(S.UnloadHooks, fn)
						end
						local bn = {
							FlyMode = "BodyVelocity",
							InfClimb = _F,
							InfClimbSpeed = 42,
							NoDrown = _F,
							InfStamina = _F,
							AirWalk = _F,
							NoFallDamage = _F,
							ClickTP = _F,
							SpinBot = _F,
							SpinSpeed = 12,
							PosePreset = "None",
							SafeModeHeight = 60,
							AttachNearby = _F,
							NavAttachR = 4,
							NavAttachY = 0,
							NavAttachZ = 4,
							SelectedDialogNPC = "-- none --",
							WaypointName = "",
							SelectedWaypoint = "",
							SaveRejoinSpot = _F,
							ESPBoxes = _F,
							ESPBoxOutline = _T,
							ESPTracers = _F,
							ESPTracerOrigin = "Bottom",
							ESPHealthBar = _T,
							ESPArmorBar = _F,
							ESPChams = _T,
							ESPRainbow = _F,
							ESPShowLocalPlayer = _F,
							ESPShowWeapon = _F,
							ESPUseDrawing = _T,
							ESPUseJetBrainsFont = _F,
							MobESPColor = _cr(255, 95, 85),
							MobESPShowName = _T,
							MobESPShowDist = _T,
							MobESPShowHP = _T,
							NPCESPColor = _cr(115, 240, 145),
							NpcESPShowName = _T,
							NpcESPShowDist = _T,
							HLFillTrans = 0.65,
							HLOutlineTrans = 0.15,
							FOVChanger = _F,
							CameraFOV = 80,
							UnlockZoom = _F,
							MaxZoomDistance = 400,
							FreeCam = _F,
							FreeCamSpeed = 60,
							FreeCamSens = 0.35,
							NoFog = _F,
							ClockTimeEnabled = _F,
							ClockTime = 14,
							FPSCapEnabled = _F,
							FPSCap = 120,
							Disable3DRendering = _F,
							StreamerMode = _F,
							StatsTarget = "-- Select --",
							AutoRefreshStats = _F,
							AntiKick = _F,
							AutoRejoin = _F,
							MinPlayers = 1,
							SelectedServer = "",
							ServerLinkInput = "",
							NotifyGunDevil = _F,
							NotifyTemptation = _F,
							ChatLogger = _F,
							WebhookURL = "",
							WebhookEnabled = _F,
							WebhookBoss = _F,
							WebhookLowHP = _F,
							WebhookLowHPThreshold = 25,
						}
						for k, v in _pr(bn) do
							if aM[k] == nil then
								aM[k] = v
							end
						end
					end
					do
						local a4 = aV.Services.UserInputService
						local a5 = aV.Services.TweenService
						local function a6(a7)
							if not a4 or not a7 then
								return _V3.zero
							end
							local a8 = _V3.zero
							if a4:IsKeyDown(Enum.KeyCode.W) then
								a8 += a7.CFrame.LookVector
							end
							if a4:IsKeyDown(Enum.KeyCode.S) then
								a8 -= a7.CFrame.LookVector
							end
							if a4:IsKeyDown(Enum.KeyCode.D) then
								a8 += a7.CFrame.RightVector
							end
							if a4:IsKeyDown(Enum.KeyCode.A) then
								a8 -= a7.CFrame.RightVector
							end
							if a4:IsKeyDown(Enum.KeyCode.Space) or a4:IsKeyDown(Enum.KeyCode.E) then
								a8 += _V3.yAxis
							end
							if a4:IsKeyDown(Enum.KeyCode.LeftControl) or a4:IsKeyDown(Enum.KeyCode.Q) then
								a8 -= _V3.yAxis
							end
							return a8
						end
						function aW.stopFly()
							a3.Fly.Active = _F
							a3.Fly.CFrame = nil
							local a7 = aV.getRoot()
							if a7 then
								local bv = a7:FindFirstChild("_KH_FlyBV")
								if bv then
									bv:Destroy()
								end
								local bg = a7:FindFirstChild("_KH_FlyBG")
								if bg then
									bg:Destroy()
								end
								local lv = a7:FindFirstChild("_KH_FlyLV")
								if lv then
									lv:Destroy()
								end
								local a8 = a7:FindFirstChild("_KH_FlyAtt")
								if a8 then
									a8:Destroy()
								end
								a7.AssemblyLinearVelocity = _V3.zero
							end
							local a8 = aV.getHumanoid()
							if a8 then
								a8.PlatformStand = _F
							end
						end
						function aW.stepFly(dt)
							local a7 = aV.readFlag("Fly", _F)
							local a8 = _ts(aV.readFlag("FlyMode", "BodyVelocity"))
							if not a7 or a8 == "BodyVelocity" then
								if a3.Fly.Active and (not a7 or a8 == "BodyVelocity") then
									a3.Fly.Active = _F
									a3.Fly.CFrame = nil
									local a9 = aV.getRoot()
									if a9 then
										local lv = a9:FindFirstChild("_KH_FlyLV")
										if lv then
											lv:Destroy()
										end
										local a_ = a9:FindFirstChild("_KH_FlyAtt")
										if a_ then
											a_:Destroy()
										end
									end
									local a_ = aV.getHumanoid()
									if a_ and not a7 then
										a_.PlatformStand = _F
									end
								end
								return
							end
							local a9 = aV.getRoot()
							local a_ = aV.getHumanoid()
							local ba = aV.getCamera()
							if not a9 or not ba then
								return
							end
							a3.Fly.Active = _T
							local bc = _tn(aV.readFlag("FlySpeed", 75)) or 75
							if a4 and a4:IsKeyDown(Enum.KeyCode.LeftShift) then
								bc = bc * 1.5
							end
							local bd = aV.isTyping() and _V3.zero or a6(ba)
							if a8 == "CFrame" then
								local bv = a9:FindFirstChild("_KH_FlyBV")
								if bv then
									bv:Destroy()
								end
								local bg = a9:FindFirstChild("_KH_FlyBG")
								if bg then
									bg:Destroy()
								end
								if a_ then
									a_.PlatformStand = _T
								end
								if not a3.Fly.CFrame then
									a3.Fly.CFrame = a9.CFrame
								end
								local be = a3.Fly.CFrame.Position
								if bd.Magnitude > 0 then
									be += bd.Unit * bc * _mc(dt or 0.016, 0.001, 0.1)
								end
								local bf = ba.CFrame.LookVector
								local bi = _CF.lookAt(be, be + bf)
								a3.Fly.CFrame = bi
								a9.CFrame = bi
								a9.AssemblyLinearVelocity = _V3.zero
								a9.AssemblyAngularVelocity = _V3.zero
							elseif a8 == "Velocity" then
								local bv = a9:FindFirstChild("_KH_FlyBV")
								if bv then
									bv:Destroy()
								end
								local bg = a9:FindFirstChild("_KH_FlyBG")
								if bg then
									bg:Destroy()
								end
								if a_ then
									a_.PlatformStand = _T
								end
								local be = bd.Magnitude > 0 and (bd.Unit * bc) or _vn(0, 1.75, 0)
								a9.AssemblyLinearVelocity = be
								a9.CFrame = _CF.lookAt(
									a9.Position,
									a9.Position + _vn(ba.CFrame.LookVector.X, 0, ba.CFrame.LookVector.Z)
								)
							end
						end
						function aW.restoreNoclip()
							for a7, a8 in _pr(a3.Caches.Noclip) do
								if a7 and a7.Parent and a7:IsA("BasePart") then
									_pc(function()
										a7.CanCollide = a8
									end)
								end
							end
							table.clear(a3.Caches.Noclip)
						end
						function aW.stepNoclip()
							if not aV.readFlag("Noclip", _F) then
								if next(a3.Caches.Noclip) ~= nil then
									aW.restoreNoclip()
								end
								return
							end
							local a7 = aV.getCharacter()
							if not a7 then
								return
							end
							for _, a8 in _ip(a7:GetDescendants()) do
								if a8:IsA("BasePart") then
									if a3.Caches.Noclip[a8] == nil then
										a3.Caches.Noclip[a8] = a8.CanCollide
									end
									if a8.CanCollide then
										a8.CanCollide = _F
									end
								end
							end
						end
						function aW.destroyAirWalk()
							if a3.AirWalkPart then
								_pc(function()
									a3.AirWalkPart:Destroy()
								end)
								a3.AirWalkPart = nil
							end
						end
						function aW.stepAirWalk()
							if not aV.readFlag("AirWalk", _F) then
								aW.destroyAirWalk()
								return
							end
							local a7 = aV.getRoot()
							local ws = aV.getWorkspace()
							if not a7 or not ws then
								return
							end
							local a8 = a3.AirWalkPart
							if not a8 or not a8.Parent then
								a8 = _iw("Part")
								a8.Name = "_KH_AirWalkPad"
								a8.Anchored = _T
								a8.CanCollide = _T
								a8.Transparency = 1
								a8.Size = _vn(12, 1, 12)
								a8.Parent = ws
								a3.AirWalkPart = a8
							end
							local a9 = -3.4
							if a4 and a4:IsKeyDown(Enum.KeyCode.LeftControl) and not aV.isTyping() then
								a9 = -5.2
							end
							a8.CFrame = _cf(a7.Position.X, a7.Position.Y + a9, a7.Position.Z)
						end
						function aW.stepInfClimb()
							if not aV.readFlag("InfClimb", _F) then
								return
							end
							local a7 = aV.getCharacter()
							local a8 = aV.getHumanoid(a7)
							local a9 = aV.getRoot(a7)
							if not a7 or not a8 or not a9 then
								return
							end
							for _, a_ in _ip({ a7, aV.getLocalPlayer() }) do
								if a_ then
									for _, ba in _ip({ "ClimbStamina", "WallClimbStamina", "ClimbTimer", "Stamina" }) do
										local bc = a_:GetAttribute(ba)
										if type(bc) == "number" and bc < 100 then
											_pc(function()
												a_:SetAttribute(ba, 100)
											end)
										end
									end
								end
							end
							local st = a8:GetState()
							if
								st == Enum.HumanoidStateType.Climbing
								or (a4 and a4:IsKeyDown(Enum.KeyCode.Space) and not aV.isTyping())
							then
								local ws = aV.getWorkspace()
								if ws then
									local a_ = _RP.new()
									a_.FilterType = Enum.RaycastFilterType.Exclude
									a_.FilterDescendantsInstances = { a7 }
									local ba = ws:Raycast(a9.Position, a9.CFrame.LookVector * 3.2, a_)
									if ba then
										local bc = _tn(aV.readFlag("InfClimbSpeed", 42)) or 42
										a9.AssemblyLinearVelocity =
											_vn(a9.AssemblyLinearVelocity.X, bc, a9.AssemblyLinearVelocity.Z)
									end
								end
							end
						end
						function aW.stepNoDrown()
							if not aV.readFlag("NoDrown", _F) then
								return
							end
							local a7 = aV.getCharacter()
							local a8 = aV.getHumanoid(a7)
							local a9 = aV.getRoot(a7)
							local lp = aV.getLocalPlayer()
							if not a7 or not a8 or not a9 then
								return
							end
							for _, a_ in _ip({ a7, lp }) do
								if a_ then
									for _, ba in _ip({ "Oxygen", "Breath", "Air", "WaterTimer", "DrownTimer" }) do
										local bc = a_:GetAttribute(ba)
										if type(bc) == "number" then
											_pc(function()
												a_:SetAttribute(ba, ba == "DrownTimer" and 0 or 100)
											end)
										end
									end
									for _, ba in _ip({ "Oxygen", "Breath", "Air" }) do
										local nv = a_:FindFirstChild(ba)
										if nv and (nv:IsA("NumberValue") or nv:IsA("IntValue")) then
											nv.Value = 100
										end
									end
								end
							end
							if a8:GetState() == Enum.HumanoidStateType.Swimming then
								if a4 and a4:IsKeyDown(Enum.KeyCode.Space) and not aV.isTyping() then
									a9.AssemblyLinearVelocity =
										_vn(a9.AssemblyLinearVelocity.X, 32, a9.AssemblyLinearVelocity.Z)
								end
							end
						end
						function aW.stepInfStamina()
							if not aV.readFlag("InfStamina", _F) then
								return
							end
							local a7 = aV.getCharacter()
							local lp = aV.getLocalPlayer()
							for _, a8 in _ip({ a7, lp }) do
								if a8 then
									for _, a9 in _ip({ "Stamina", "MaxStamina", "Energy", "Posture", "DashStamina" }) do
										local a_ = a8:GetAttribute(a9)
										if type(a_) == "number" then
											if a9 == "Posture" then
												_pc(function()
													a8:SetAttribute(a9, 0)
												end)
											elseif a9 ~= "MaxStamina" then
												local ba = a8:GetAttribute("MaxStamina")
												local bc = (type(ba) == "number" and ba > 0) and ba or 100
												if a_ < bc then
													_pc(function()
														a8:SetAttribute(a9, bc)
													end)
												end
											end
										end
									end
									for _, a9 in _ip({ "Stamina", "Energy" }) do
										local nv = a8:FindFirstChild(a9)
										if nv and (nv:IsA("NumberValue") or nv:IsA("IntValue")) and nv.Value < 100 then
											nv.Value = 100
										end
									end
								end
							end
						end
						function aW.stepNoFallDamage()
							if not aV.readFlag("NoFallDamage", _F) then
								return
							end
							local a7 = aV.getRoot()
							local a8 = aV.getHumanoid()
							if not a7 or not a8 then
								return
							end
							local a9 = a7.AssemblyLinearVelocity
							if a9.Y < -55 and a8:GetState() == Enum.HumanoidStateType.Freefall then
								local a_ = aV.getNow()
								if a_ - a3.LastVoidCheckAt > 0.08 then
									a3.LastVoidCheckAt = a_
									a7.AssemblyLinearVelocity = _vn(a9.X, -40, a9.Z)
								end
							end
							if a7.Position.Y < -350 then
								local a_ = aM.SavedSpot or aM.DeathSpot or _cf(0, 50, 0)
								a7.CFrame = a_
								a7.AssemblyLinearVelocity = _V3.zero
							end
						end
						function aW.stepSpinBot(dt)
							if not aV.readFlag("SpinBot", _F) then
								return
							end
							local a7 = aV.getRoot()
							if not a7 then
								return
							end
							local a8 = _tn(aV.readFlag("SpinSpeed", 12)) or 12
							a7.CFrame = a7.CFrame * _ca(0, a8 * (dt or 0.016), 0)
						end
						local a7 = {
							["Floating"] = { pos = _vn(0, 2.3, 0), rot = _V3.zero },
							["Prone"] = { pos = _vn(0, 1.8, 0), rot = _vn(0, -90, 0) },
							["Hover"] = { pos = _vn(0, 1.7, 0), rot = _V3.zero },
							["Low Hover"] = { pos = _vn(0, 1.5, 0), rot = _V3.zero },
						}
						function aW.applyPosePreset(a8)
							if type(a8) == "table" then
								a8 = next(a8) or "None"
							end
							a8 = _ts(a8 or "None")
							local a9 = aV.getCharacter()
							if not a9 then
								aV.notify("Pose", "Character not found", 2)
								return
							end
							local a_ = a9:FindFirstChild("HumanoidRootPart")
							local ba = a_ and (a_:FindFirstChild("RootJoint") or a_:FindFirstChildOfClass("Motor6D"))
							if not ba then
								local bc = a9:FindFirstChild("LowerTorso")
								ba = bc and bc:FindFirstChild("Root")
							end
							if not ba or not ba:IsA("Motor6D") then
								return
							end
							if not a3.PoseOriginal[ba] then
								a3.PoseOriginal[ba] = ba.C0
							end
							if a8 == "None" then
								ba.C0 = a3.PoseOriginal[ba]
								return
							end
							local bc = a7[a8]
							if bc then
								local bd = a3.PoseOriginal[ba]
								ba.C0 = bd * _cf(bc.pos) * _ca(_mr(bc.rot.X), _mr(bc.rot.Y), _mr(bc.rot.Z))
								aV.notify("Pose", "Applied: " .. a8, 2)
							end
						end
						function aW.resetSpeed()
							aV.setFlag("Speedhack", _F)
							if type(aI.clearConnection) == "function" then
								aI.clearConnection("Speedhack")
							end
							local a8 = aV.getHumanoid()
							if a8 then
								a8.WalkSpeed = 16
								a8.JumpPower = 50
							end
							aV.notify("Movement", "WalkSpeed reset to 16", 2)
						end
						function aW.handleClickTeleport(a8, a9)
							if a9 or aV.isUnloaded() then
								return
							end
							if not aV.readFlag("ClickTP", _F) then
								return
							end
							if not a4 or a8.UserInputType ~= Enum.UserInputType.MouseButton1 then
								return
							end
							if not a4:IsKeyDown(Enum.KeyCode.LeftControl) then
								return
							end
							local a_ = aV.getNow()
							if a_ - a3.LastClickTpAt < 0.12 then
								return
							end
							a3.LastClickTpAt = a_
							local ba = aV.getCamera()
							local bc = aV.getRoot()
							local bd = aV.getCharacter()
							local ws = aV.getWorkspace()
							if not ba or not bc or not bd or not ws then
								return
							end
							local be = a4:GetMouseLocation()
							local bf = ba:ViewportPointToRay(be.X, be.Y)
							local bi = _RP.new()
							bi.FilterType = Enum.RaycastFilterType.Exclude
							bi.FilterDescendantsInstances = { bd }
							local bj = ws:Raycast(bf.Origin, bf.Direction * 1500, bi)
							if bj and bj.Position then
								local bk = _cf(bj.Position + _vn(0, 3.2, 0))
								if aM.TweenMode == "Tween" and a5 then
									local bl = (bc.Position - bk.Position).Magnitude
									local bm = _mx(0.05, bl / _mx(_tn(aM.TweenSpeed) or 120, 15))
									local tw = a5:Create(bc, _tw(bm, Enum.EasingStyle.Linear), { CFrame = bk })
									tw:Play()
								else
									bc.CFrame = bk
								end
								bc.AssemblyLinearVelocity = _V3.zero
							end
						end
						function aW.step(dt)
							aW.stepNoclip()
							aW.stepAirWalk()
							aW.stepInfClimb()
							aW.stepNoDrown()
							aW.stepInfStamina()
							aW.stepNoFallDamage()
						end
						function aW.renderStep(dt)
							aW.stepFly(dt)
							aW.stepSpinBot(dt)
						end
					end
					do
						local a4 = aV.Services.Players
						local a5 = aV.Services.TweenService
						local a6 = "KatalystHub/rejoin_spot.json"
						local a7 = "KatalystHub/devilhunter_waypoints.json"
						function aX.cancelTween()
							if a3.ActiveTween then
								_pc(function()
									a3.ActiveTween:Cancel()
								end)
								a3.ActiveTween = nil
							end
						end
						function aX.teleportToCFrame(a8, a9)
							local a_ = aV.getRoot()
							if not a_ or _tf(a8) ~= "CFrame" then
								return _F
							end
							aX.cancelTween()
							local ba = a9 or _ts(aV.readFlag("TweenMode", "Instant"))
							if ba == "Tween" and a5 then
								local bc = _mx(_tn(aV.readFlag("TweenSpeed", 120)) or 120, 15)
								local bd = (a_.Position - a8.Position).Magnitude
								local be = _mx(0.05, bd / bc)
								local tw = a5:Create(a_, _tw(be, Enum.EasingStyle.Linear), { CFrame = a8 })
								a3.ActiveTween = tw
								tw:Play()
							else
								a_.CFrame = a8
							end
							a_.AssemblyLinearVelocity = _V3.zero
							return _T
						end
						function aX.getDialogNpcMap()
							local a8 = {}
							local a9 = { "-- none --" }
							local ws = aV.getWorkspace()
							local a_ = ws and ws:FindFirstChild("World")
							local ba = a_ and a_:FindFirstChild("Dialog")
							if ba then
								for _, bc in _ip(ba:GetChildren()) do
									if bc:IsA("Model") or bc:IsA("BasePart") then
										local bd = bc.Name
										if not a8[bd] then
											a8[bd] = bc
											_tin(a9, bd)
										end
									end
								end
							end
							local bc = ws and (ws:FindFirstChild("NPCs") or (a_ and a_:FindFirstChild("NPCs")))
							if bc then
								for _, bd in _ip(bc:GetChildren()) do
									if bd:IsA("Model") or bd:IsA("BasePart") then
										local be = bd.Name
										if not a8[be] then
											a8[be] = bd
											_tin(a9, be)
										end
									end
								end
							end
							table.sort(a9, function(a, b)
								if a == "-- none --" then
									return _T
								end
								if b == "-- none --" then
									return _F
								end
								return a < b
							end)
							return a8, a9
						end
						function aX.teleportToDialogNpc(a8)
							local a9 = _ts(a8 or aV.readFlag("SelectedDialogNPC", "-- none --"))
							if a9 == "" or a9 == "-- none --" then
								return _F
							end
							local a_ = aX.getDialogNpcMap()
							local ba = a_[a9]
							if not ba or not ba.Parent then
								aV.notify("Teleports", "NPC not found: " .. a9, 2)
								return _F
							end
							local bc = ba:IsA("BasePart") and ba
								or (ba:FindFirstChild("HumanoidRootPart") or ba:FindFirstChildWhichIsA("BasePart", _T))
							if not bc then
								aV.notify("Teleports", "NPC has no part: " .. a9, 2)
								return _F
							end
							aX.teleportToCFrame(bc.CFrame * _cf(0, 0, 4))
							aV.notify("Teleports", "TP'd to " .. a9, 2)
							return _T
						end
						function aX.teleportToTemptationDoor()
							local ws = aV.getWorkspace()
							local a8 = ws and ws:FindFirstChild("World")
							local a9 = a8 and a8:FindFirstChild("Dialog")
							local a_ = a9 and a9:FindFirstChild("TemptationModel")
							local ba = a_ and (a_:IsA("BasePart") and a_ or a_:FindFirstChildWhichIsA("BasePart", _T))
							if ba then
								aX.teleportToCFrame(_cf(ba.Position) * _cf(0, 0, 4))
								aV.notify("Devil Hunter", "TP'd to Temptation Door", 2)
								return _T
							end
							aV.notify("Devil Hunter", "No Temptation Door found", 2)
							return _F
						end
						function aX.teleportToYakuzaHQ()
							local cf = aQ["Yakuza HQ"] or _cf(-1134, 6, -995)
							aX.teleportToCFrame(cf * _cf(0, 0, 4))
							aV.notify("Devil Hunter", "TP'd to Yakuza HQ", 2)
							return _T
						end
						function aX.findTargetPlayer(a8)
							if type(aI.findPlayerByName) == "function" then
								local a9 = aI.findPlayerByName(a8)
								if a9 then
									return a9
								end
							end
							if type(a8) ~= "string" or #a8 == 0 or not a4 then
								return nil
							end
							local a9 = a8:match("^(.-)%s*%(@") or a8
							a9 = aV.trim(a9)
							local a_ = _slw(a9)
							for _, ba in _ip(a4:GetPlayers()) do
								if _slw(ba.Name) == a_ or _slw(ba.DisplayName) == a_ then
									return ba
								end
							end
							return nil
						end
						function aX.findNearestPlayerRoot()
							local a8 = aV.getRoot()
							local lp = aV.getLocalPlayer()
							if not a8 or not a4 then
								return nil, nil
							end
							local a9, a_, ba = nil, nil, math.huge
							for _, bc in _ip(a4:GetPlayers()) do
								if bc ~= lp and bc.Character then
									local r = bc.Character:FindFirstChild("HumanoidRootPart")
									local h = bc.Character:FindFirstChildOfClass("Humanoid")
									if r and h and h.Health > 0 then
										local d = (a8.Position - r.Position).Magnitude
										if d < ba then
											ba = d
											a_ = r
											a9 = bc
										end
									end
								end
							end
							return a_, a9
						end
						function aX.stepAttach(dt)
							if not aV.readFlag("AttachNearby", _F) then
								return
							end
							local a8 = aV.getRoot()
							if not a8 then
								return
							end
							local a9 = aX.findNearestPlayerRoot()
							if a9 then
								local rx = _tn(aV.readFlag("NavAttachR", 4)) or 4
								local ry = _tn(aV.readFlag("NavAttachY", 0)) or 0
								local rz = _tn(aV.readFlag("NavAttachZ", 4)) or 4
								a8.CFrame = a9.CFrame * _cf(rx, ry, rz)
								a8.AssemblyLinearVelocity = _V3.zero
							end
						end
						function aX.setSpectate(a8, a9)
							local a_ = aV.getCamera()
							if not a_ then
								return _F
							end
							if not a8 then
								aM.Spectating = _F
								local ba = aV.getHumanoid()
								if ba then
									a_.CameraSubject = ba
								end
								return _T
							end
							local ba = aX.findTargetPlayer(a9 or aV.readFlag("SelectedPlayer", ""))
							local bc = ba and aV.getHumanoid(ba.Character)
							if bc then
								aM.Spectating = _T
								a_.CameraSubject = bc
								return _T
							end
							aV.notify("Spectate", "Target player character not found", 2)
							return _F
						end
						function aX.copyCurrentPosition()
							local a8 = aV.getRoot()
							if not a8 then
								aV.notify("Position", "Character root not found", 2)
								return nil
							end
							local p = a8.Position
							local x = math.round(p.X * 100) / 100
							local y = math.round(p.Y * 100) / 100
							local z = math.round(p.Z * 100) / 100
							local a9 = _sf("%s, %s, %s", _ts(x), _ts(y), _ts(z))
							aV.copyToClipboard(a9, "Position")
							return a9
						end
						function aX.loadWaypoints()
							local a8 = aV.readJsonSafe(a7)
							if type(a8) == "table" then
								a3.Caches.Waypoints = a8
							end
							return a3.Caches.Waypoints
						end
						function aX.getWaypointNames()
							local a8 = {}
							for k in _pr(a3.Caches.Waypoints) do
								_tin(a8, k)
							end
							table.sort(a8)
							return a8
						end
						function aX.saveWaypoint(a8)
							local a9 = aV.trim(_ts(a8 or ""))
							if a9 == "" then
								a9 = "Spot_" .. os.date("%H%M%S")
							end
							local a_ = aV.getRoot()
							if not a_ then
								aV.notify("Waypoints", "Character root not found", 2)
								return _F
							end
							local ba = a_.Position
							a3.Caches.Waypoints[a9] = {
								x = math.round(ba.X * 100) / 100,
								y = math.round(ba.Y * 100) / 100,
								z = math.round(ba.Z * 100) / 100,
								placeId = game.PlaceId,
							}
							aV.writeJsonSafe(a7, a3.Caches.Waypoints)
							aV.notify("Waypoints", "Saved as " .. a9, 2)
							return _T
						end
						function aX.teleportToWaypoint(a8)
							local a9 = a3.Caches.Waypoints[_ts(a8 or "")]
							if type(a9) ~= "table" then
								aV.notify("Waypoints", "Waypoint not found", 2)
								return _F
							end
							aX.teleportToCFrame(_cf(_tn(a9.x) or 0, _tn(a9.y) or 0, _tn(a9.z) or 0))
							return _T
						end
						function aX.deleteWaypoint(a8)
							local a9 = _ts(a8 or "")
							if a3.Caches.Waypoints[a9] then
								a3.Caches.Waypoints[a9] = nil
								aV.writeJsonSafe(a7, a3.Caches.Waypoints)
								aV.notify("Waypoints", "Removed " .. a9, 2)
								return _T
							end
							return _F
						end
						function aX.saveRejoinSpot()
							local a8 = aV.getRoot()
							if not a8 then
								return _F
							end
							local p = a8.Position
							return aV.writeJsonSafe(
								a6,
								{ placeId = game.PlaceId, x = p.X, y = p.Y, z = p.Z, savedAt = os.time() }
							)
						end
						function aX.restoreRejoinSpotIfRecent()
							local a8 = aV.readJsonSafe(a6)
							if type(a8) ~= "table" or _tn(a8.placeId) ~= game.PlaceId then
								return _F
							end
							local a9 = os.time() - (_tn(a8.savedAt) or 0)
							if a9 > 180 then
								return _F
							end
							local a_ = aV.resolveExec("delfile")
							if type(a_) == "function" then
								_pc(a_, a6)
							end
							_tks(function()
								for _ = 1, 30 do
									if aV.isUnloaded() then
										return
									end
									local ba = aV.getRoot()
									if ba then
										ba.CFrame = _cf(_tn(a8.x) or 0, _tn(a8.y) or 0, _tn(a8.z) or 0)
										ba.AssemblyLinearVelocity = _V3.zero
										aV.notify("Rejoin Spot", "Restored saved position", 2.5)
										return
									end
									_tkw(0.25)
								end
							end)
							return _T
						end
						aX.loadWaypoints()
					end
					do
						local a4 = aV.Services.Players
						local a5 = aV.Services.CoreGui
						local a6 = aV.Services.HttpService
						local a7 =
							"https://raw.githubusercontent.com/JetBrains/JetBrainsMono/master/fonts/ttf/JetBrainsMono-Medium.ttf"
						local a8 = "KatalystHub/assets/JetBrainsMono-Medium.ttf"
						local a9 = "KatalystHub/assets/JetBrainsMono.font"
						local function a_()
							if a3.Drawings.Supported ~= nil then
								return a3.Drawings.Supported
							end
							local ba = aV.resolveExec("Drawing")
							if type(ba) ~= "table" or type(ba.new) ~= "function" then
								a3.Drawings.Supported = _F
								return _F
							end
							local ok, bc = _pc(ba.new, "Line")
							if ok and bc then
								_pc(function()
									if type(bc.Remove) == "function" then
										bc:Remove()
									elseif type(bc.Destroy) == "function" then
										bc:Destroy()
									end
								end)
								a3.Drawings.Supported = _T
								return _T
							end
							a3.Drawings.Supported = _F
							return _F
						end
						local function ba(bc)
							if not a_() then
								return nil
							end
							local bd = aV.resolveExec("Drawing")
							if type(bd) ~= "table" or type(bd.new) ~= "function" then
								return nil
							end
							local ok, be = _pc(bd.new, bc)
							if ok and be then
								return be
							end
							return nil
						end
						local function bc(bd)
							if type(bd) ~= "table" then
								return
							end
							for _, be in _ip({
								"BoxOutline",
								"Box",
								"HealthBg",
								"HealthBar",
								"ArmorBg",
								"ArmorBar",
								"Tracer",
								"NameText",
								"InfoText",
							}) do
								local d = bd[be]
								if d then
									_pc(function()
										d.Visible = _F
									end)
								end
							end
						end
						local function bd(be)
							if type(be) ~= "table" then
								return
							end
							for _, bf in _ip({
								"BoxOutline",
								"Box",
								"HealthBg",
								"HealthBar",
								"ArmorBg",
								"ArmorBar",
								"Tracer",
								"NameText",
								"InfoText",
							}) do
								local d = be[bf]
								if d then
									_pc(function()
										if type(d.Remove) == "function" then
											d:Remove()
										elseif type(d.Destroy) == "function" then
											d:Destroy()
										end
									end)
									be[bf] = nil
								end
							end
						end
						function aY.loadJetBrainsFont()
							if a3.EspFont then
								return a3.EspFont
							end
							if a3.EspFontAttempted then
								return nil
							end
							a3.EspFontAttempted = _T
							local be = aV.resolveExec("isfile")
							local bf = aV.resolveExec("getcustomasset") or aV.resolveExec("getsynasset")
							if type(bf) ~= "function" or not a6 then
								return nil
							end
							aV.ensureFolders()
							local bi = type(be) == "function" and _pc(be, a8) and be(a8)
							if not bi then
								local bj = aV.httpRequest({ Url = a7, Method = "GET" })
								if bj and type(bj.Body) == "string" and #bj.Body > 1000 then
									bi = aV.writeFileSafe(a8, bj.Body)
								end
							end
							if not bi then
								return nil
							end
							local bj, bk = _pc(bf, a8)
							if not bj or type(bk) ~= "string" then
								return nil
							end
							local bl = {
								name = "JetBrains Mono",
								faces = { { name = "Medium", weight = 500, style = "normal", assetId = bk } },
							}
							local bm, bn = _pc(function()
								return a6:JSONEncode(bl)
							end)
							if bm and type(bn) == "string" and aV.writeFileSafe(a9, bn) then
								local bo, bq = _pc(bf, a9)
								if bo and type(bq) == "string" and Font and type(Font.new) == "function" then
									local br, bs = _pc(Font.new, bq, Enum.FontWeight.Medium, Enum.FontStyle.Normal)
									if br and bs then
										a3.EspFont = bs
										return bs
									end
								end
							end
							return nil
						end
						function aY.parseWhitelist(be)
							local bf = {}
							local bi = type(be) == "string" and be or _ts(aV.readFlag("ESPWhitelist", ""))
							for _, bj in _ip(aV.splitCsv(bi)) do
								bf[bj] = _T
							end
							a3.WhitelistSet = bf
							a3.WhitelistActive = (next(bf) ~= nil) or (#a3.WhitelistPredicates > 0)
							return bf
						end
						function aY.isPlayerWhitelisted(be)
							if _tf(be) ~= "Instance" then
								return _F
							end
							local bf = _slw(be.Name)
							if a3.WhitelistSet[bf] == _T then
								return _T
							end
							for _, bi in _ip(a3.WhitelistPredicates) do
								if type(bi) == "function" then
									local ok, bj = _pc(bi, be)
									if ok and bj == _T then
										return _T
									end
								end
							end
							return _F
						end
						function aY.stepWhitelistOverrides()
							aY.parseWhitelist()
							if not a3.WhitelistActive or not a4 then
								table.clear(a3.WhitelistCache)
								return
							end
							for _, be in _ip(a4:GetPlayers()) do
								local bf = aY.isPlayerWhitelisted(be)
								a3.WhitelistCache[be] = bf and { Color = _cr(120, 255, 160), Tag = "[FRIEND]" } or nil
							end
						end
						local function be(bf, bi)
							local bj = a3.Drawings[bf]
							if not bj then
								bj = {}
								a3.Drawings[bf] = bj
							end
							if bj[bi] then
								return bj[bi]
							end
							local bk = ba("Square")
							local bl = ba("Square")
							local bm = ba("Square")
							local bn = ba("Square")
							local bo = ba("Square")
							local bq = ba("Square")
							local br = ba("Line")
							local bs = ba("Text")
							local bt = ba("Text")
							if bk then
								bk.Filled = _F
								bk.Thickness = 3
								bk.Color = _cn(0, 0, 0)
								bk.Visible = _F
							end
							if bl then
								bl.Filled = _F
								bl.Thickness = 1.5
								bl.Visible = _F
							end
							if bm then
								bm.Filled = _T
								bm.Color = _cr(15, 15, 15)
								bm.Transparency = 0.75
								bm.Visible = _F
							end
							if bn then
								bn.Filled = _T
								bn.Visible = _F
							end
							if bo then
								bo.Filled = _T
								bo.Color = _cr(15, 15, 15)
								bo.Transparency = 0.75
								bo.Visible = _F
							end
							if bq then
								bq.Filled = _T
								bq.Color = _cr(80, 175, 255)
								bq.Visible = _F
							end
							if br then
								br.Thickness = 1.25
								br.Visible = _F
							end
							for _, bu in _ip({ bs, bt }) do
								if bu then
									bu.Center = _T
									bu.Outline = _T
									bu.Size = _tn(aV.readFlag("ESPFontSize", 13)) or 13
									bu.Visible = _F
								end
							end
							local bu = {
								BoxOutline = bk,
								Box = bl,
								HealthBg = bm,
								HealthBar = bn,
								ArmorBg = bo,
								ArmorBar = bq,
								Tracer = br,
								NameText = bs,
								InfoText = bt,
							}
							bj[bi] = bu
							return bu
						end
						function aY.clearDrawingBucket(bf)
							local bi = a3.Drawings[bf]
							if type(bi) ~= "table" then
								return
							end
							for k, bj in _pr(bi) do
								bd(bj)
								bi[k] = nil
							end
						end
						function aY.clearInstanceBucket(bf)
							local bi = a3.EspBuckets[bf]
							if type(bi) ~= "table" then
								return
							end
							for k, bj in _pr(bi) do
								if type(bj) == "table" then
									if bj.Highlight and bj.Highlight.Destroy then
										_pc(function()
											bj.Highlight:Destroy()
										end)
									end
									if bj.Billboard and bj.Billboard.Destroy then
										_pc(function()
											bj.Billboard:Destroy()
										end)
									end
								end
								bi[k] = nil
							end
						end
						function aY.clearAll()
							for _, bf in _ip({ "Players", "Mobs", "NPCs", "Custom" }) do
								aY.clearDrawingBucket(bf)
								aY.clearInstanceBucket(bf)
							end
							for id, bf in _pr(aO) do
								_pc(function()
									if bf and bf.Destroy then
										bf:Destroy()
									end
								end)
								aO[id] = nil
							end
							if a3.EspGui.Holder then
								_pc(function()
									a3.EspGui.Holder:Destroy()
								end)
								a3.EspGui.Holder = nil
							end
							table.clear(a3.EspGui.Cache)
						end
						function aY.calculateBox(bf, bi, bj)
							if not bf or not bj then
								return _F
							end
							local cf, bk
							if _tf(bi) == "Instance" and bi:IsA("Model") then
								local ok, bl, bm = _pc(function()
									return bi:GetBoundingBox()
								end)
								if ok and _tf(bl) == "CFrame" and _tf(bm) == "Vector3" then
									cf = bl
									bk = _vn(_mc(bm.X, 2, 10), _mc(bm.Y, 3, 12), _mc(bm.Z, 2, 10))
								end
							end
							if not cf then
								cf = bj.CFrame
								bk = _vn(4, 6, 3)
							end
							local hx, hy, hz = bk.X * 0.5, bk.Y * 0.5, bk.Z * 0.5
							local bl, bm = math.huge, math.huge
							local bn, bo = -math.huge, -math.huge
							local bq = _F
							for sx = -1, 1, 2 do
								for sy = -1, 1, 2 do
									for sz = -1, 1, 2 do
										local br = cf:PointToWorldSpace(_vn(hx * sx, hy * sy, hz * sz))
										local vp, bs = bf:WorldToViewportPoint(br)
										if vp.Z > 0 then
											if bs then
												bq = _T
											end
											if vp.X < bl then
												bl = vp.X
											end
											if vp.Y < bm then
												bm = vp.Y
											end
											if vp.X > bn then
												bn = vp.X
											end
											if vp.Y > bo then
												bo = vp.Y
											end
										end
									end
								end
							end
							if not bq or bl == math.huge then
								return _F
							end
							local w = _mx(8, bn - bl)
							local h = _mx(12, bo - bm)
							return _T, bl, bm, w, h
						end
						local function bf(bi, bj, bk, bl, bm, bn, bo, bq, br)
							if not bk or not bk.Parent then
								return
							end
							local bs = a3.EspBuckets[bi]
							if not bs then
								bs = {}
								a3.EspBuckets[bi] = bs
							end
							local bt = bs[bj]
							if not bt then
								bt = {}
								bs[bj] = bt
							end
							if bq then
								local hl = bt.Highlight
								if not hl or not hl.Parent then
									hl = _iw("Highlight")
									hl.Name = "_KH_M04_HL_" .. _ts(bj)
									hl.Adornee = bk
									hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
									hl.Parent = bk
									bt.Highlight = hl
								end
								hl.Adornee = bk
								hl.FillColor = bm
								hl.OutlineColor = _cn(1, 1, 1)
								hl.FillTransparency = _tn(aV.readFlag("HLFillTrans", 0.65)) or 0.65
								hl.OutlineTransparency = _tn(aV.readFlag("HLOutlineTrans", 0.15)) or 0.15
								hl.Enabled = _T
							elseif bt.Highlight then
								_pc(function()
									bt.Highlight:Destroy()
								end)
								bt.Highlight = nil
							end
							local bu = (bk:IsA("BasePart") and bk) or bl or bk:FindFirstChildWhichIsA("BasePart", _T)
							if bu and (bn ~= "" or bo ~= "") then
								local bb = bt.Billboard
								if not bb or not bb.Parent then
									bb = _iw("BillboardGui")
									bb.Name = "_KH_M04_BB_" .. _ts(bj)
									bb.AlwaysOnTop = _T
									bb.Size = _uo(240, 44)
									bb.StudsOffset = _vn(0, 3.6, 0)
									bb.Adornee = bu
									local bz = _iw("TextLabel")
									bz.Name = "Title"
									bz.Size = _un(1, 0, 0.55, 0)
									bz.BackgroundTransparency = 1
									bz.Font = Enum.Font.GothamBold
									bz.TextStrokeTransparency = 0.35
									bz.Parent = bb
									local bA = _iw("TextLabel")
									bA.Name = "Info"
									bA.Size = _un(1, 0, 0.45, 0)
									bA.Position = _un(0, 0, 0.55, 0)
									bA.BackgroundTransparency = 1
									bA.Font = Enum.Font.Gotham
									bA.TextStrokeTransparency = 0.45
									bA.Parent = bb
									bb.Parent = bu
									bt.Billboard = bb
								end
								bb.Adornee = bu
								local bz = bb:FindFirstChild("Title")
								local bA = bb:FindFirstChild("Info")
								local bB = aV.readFlag("ESPUseJetBrainsFont", _F) and aY.loadJetBrainsFont() or nil
								if bz and bz:IsA("TextLabel") then
									if bB then
										bz.FontFace = bB
									end
									bz.TextSize = br
									bz.TextColor3 = bm
									bz.Text = bn
								end
								if bA and bA:IsA("TextLabel") then
									if bB then
										bA.FontFace = bB
									end
									bA.TextSize = _mx(10, br - 2)
									bA.TextColor3 = _cr(230, 235, 245)
									bA.Text = bo
								end
							elseif bt.Billboard then
								_pc(function()
									bt.Billboard:Destroy()
								end)
								bt.Billboard = nil
							end
						end
						local function bi(bj, bk, bl, bm, bn, bo, bq, br, bs, bt, bu)
							local bz = be(bj, bk)
							local bA, bx, by, bw, bh = aY.calculateBox(bl, bm, bn)
							if not bA then
								bc(bz)
								return
							end
							if bu.boxes then
								if bz.BoxOutline then
									bz.BoxOutline.Visible = bu.boxOutline
									bz.BoxOutline.Position = _v2(bx, by)
									bz.BoxOutline.Size = _v2(bw, bh)
								end
								if bz.Box then
									bz.Box.Visible = _T
									bz.Box.Color = bo
									bz.Box.Position = _v2(bx, by)
									bz.Box.Size = _v2(bw, bh)
								end
							else
								if bz.BoxOutline then
									bz.BoxOutline.Visible = _F
								end
								if bz.Box then
									bz.Box.Visible = _F
								end
							end
							if bu.healthBar and bs ~= nil then
								local bB = _mc(bs, 0, 1)
								local bC = 3
								local bD = bx - 6
								if bz.HealthBg then
									bz.HealthBg.Visible = _T
									bz.HealthBg.Position = _v2(bD - 1, by - 1)
									bz.HealthBg.Size = _v2(bC + 2, bh + 2)
								end
								if bz.HealthBar then
									local bE = _mx(1, bh * bB)
									bz.HealthBar.Visible = _T
									bz.HealthBar.Color = _cr(_mf(255 * (1 - bB)), _mf(255 * bB), 65)
									bz.HealthBar.Position = _v2(bD, by + (bh - bE))
									bz.HealthBar.Size = _v2(bC, bE)
								end
							else
								if bz.HealthBg then
									bz.HealthBg.Visible = _F
								end
								if bz.HealthBar then
									bz.HealthBar.Visible = _F
								end
							end
							if bu.armorBar and bt ~= nil then
								local bB = _mc(bt, 0, 1)
								local bC = 3
								local bD = bx + bw + 3
								if bz.ArmorBg then
									bz.ArmorBg.Visible = _T
									bz.ArmorBg.Position = _v2(bD - 1, by - 1)
									bz.ArmorBg.Size = _v2(bC + 2, bh + 2)
								end
								if bz.ArmorBar then
									local bE = _mx(1, bh * bB)
									bz.ArmorBar.Visible = _T
									bz.ArmorBar.Position = _v2(bD, by + (bh - bE))
									bz.ArmorBar.Size = _v2(bC, bE)
								end
							else
								if bz.ArmorBg then
									bz.ArmorBg.Visible = _F
								end
								if bz.ArmorBar then
									bz.ArmorBar.Visible = _F
								end
							end
							if bu.tracers and bz.Tracer then
								local vp = bl.ViewportSize
								local bB = bu.tracerOrigin or "Bottom"
								local bC = _v2(vp.X * 0.5, vp.Y)
								if bB == "Center" then
									bC = _v2(vp.X * 0.5, vp.Y * 0.5)
								elseif bB == "Top" then
									bC = _v2(vp.X * 0.5, 0)
								end
								bz.Tracer.Visible = _T
								bz.Tracer.Color = bo
								bz.Tracer.From = bC
								bz.Tracer.To = _v2(bx + bw * 0.5, by + bh)
							elseif bz.Tracer then
								bz.Tracer.Visible = _F
							end
							if bz.NameText then
								if bq ~= "" then
									bz.NameText.Visible = _T
									bz.NameText.Text = bq
									bz.NameText.Color = bo
									bz.NameText.Size = bu.fontSize
									bz.NameText.Position = _v2(bx + bw * 0.5, by - bu.fontSize - 4)
								else
									bz.NameText.Visible = _F
								end
							end
							if bz.InfoText then
								if br ~= "" then
									bz.InfoText.Visible = _T
									bz.InfoText.Text = br
									bz.InfoText.Color = _cr(235, 240, 250)
									bz.InfoText.Size = _mx(11, bu.fontSize - 1)
									bz.InfoText.Position = _v2(bx + bw * 0.5, by + bh + 3)
								else
									bz.InfoText.Visible = _F
								end
							end
						end
						function aY.getMobLabel(bj)
							if type(aI.getMobLabel) == "function" then
								return aI.getMobLabel(bj)
							end
							if _tf(bj) ~= "Instance" then
								return ""
							end
							return aV.getAttr(bj, "HollowType")
								or aV.getAttr(bj, "HollowSpawnPreset")
								or aV.getAttr(bj, "NpcName")
								or bj.Name
						end
						function aY.scanWorldMobs()
							if type(aI.getAllMobs) == "function" then
								local bj = aI.getAllMobs()
								if type(bj) == "table" and #bj > 0 then
									return bj
								end
							end
							local bj = {}
							local bk = aV.getCharacter()
							local ws = aV.getWorkspace()
							if not ws then
								return bj
							end
							local bl = ws:FindFirstChild("World")
							local bm = bl and bl:FindFirstChild("Entities")
							local bn = {}
							if bm then
								_tin(bn, bm)
							end
							for _, bo in _ip({ "Entities", "Mobs", "Enemies", "Living", "Live" }) do
								local f = ws:FindFirstChild(bo)
								if f and f ~= bm then
									_tin(bn, f)
								end
							end
							for _, bo in _ip(bn) do
								for _, m in _ip(bo:GetChildren()) do
									if m:IsA("Model") and m ~= bk and (not a4 or not a4:GetPlayerFromCharacter(m)) then
										local bq = aV.getHumanoid(m)
										local br = aV.getRoot(m)
										if bq and bq.Health > 0 and br then
											_tin(bj, m)
										end
									end
								end
							end
							return bj
						end
						function aY.scanWorldNPCs()
							local bj = {}
							local bk = {}
							local ws = aV.getWorkspace()
							if not ws then
								return bj
							end
							local bl = ws:FindFirstChild("World")
							local bm = bl and bl:FindFirstChild("Dialog")
							for _, bn in _ip({ bm, ws:FindFirstChild("NPCs"), bl and bl:FindFirstChild("NPCs") }) do
								if bn then
									for _, bo in _ip(bn:GetChildren()) do
										if (bo:IsA("Model") or bo:IsA("BasePart")) and not bk[bo] then
											bk[bo] = _T
											_tin(bj, bo)
										end
									end
								end
							end
							return bj
						end
						function aY.addCustomTarget(bj, bk, bl, bm)
							if not bj or _tf(bk) ~= "Instance" then
								return _F
							end
							local bn = a3.EspBuckets.Custom
							bn[bj] = bn[bj] or {}
							bn[bj].Model = bk
							bn[bj].DisplayName = _ts(bl or bk.Name)
							bn[bj].Color = bm or _cr(255, 210, 80)
							return _T
						end
						function aY.removeCustomTarget(bj)
							local bk = a3.EspBuckets.Custom[bj]
							if bk then
								if bk.Highlight and bk.Highlight.Destroy then
									_pc(function()
										bk.Highlight:Destroy()
									end)
								end
								if bk.Billboard and bk.Billboard.Destroy then
									_pc(function()
										bk.Billboard:Destroy()
									end)
								end
								a3.EspBuckets.Custom[bj] = nil
							end
							local db = a3.Drawings.Custom[bj]
							if db then
								bd(db)
								a3.Drawings.Custom[bj] = nil
							end
						end
						function aY.updatePlayerESPColor(bj)
							if _tf(bj) ~= "Color3" then
								return
							end
							aM.PlayerESPColor = bj
							local gg = aV.resolveExec("getgenv")
							if type(gg) == "function" then
								local ok, bk = _pc(gg)
								if ok and type(bk) == "table" then
									bk["_KH_" .. "PlayerESPColor"] = bj
								end
							end
						end
						function aY.stepRender(dt)
							if aV.isUnloaded() then
								return
							end
							if aV.readFlag("ESPRainbow", _F) then
								a3.RainbowHue = (a3.RainbowHue + (dt or 0.016) * 0.25) % 1
							end
							local bj = aV.readFlag("PlayerESP", _F)
							local bk = aV.readFlag("MobESPEnabled", _F)
							local bl = aV.readFlag("NPCESPEnabled", _F)
							local bm = next(a3.EspBuckets.Custom) ~= nil
							if not bj and not bk and not bl and not bm then
								if next(a3.Drawings.Players) ~= nil or next(a3.EspBuckets.Players) ~= nil then
									aY.clearDrawingBucket("Players")
									aY.clearInstanceBucket("Players")
								end
								if next(a3.Drawings.Mobs) ~= nil or next(a3.EspBuckets.Mobs) ~= nil then
									aY.clearDrawingBucket("Mobs")
									aY.clearInstanceBucket("Mobs")
								end
								if next(a3.Drawings.NPCs) ~= nil or next(a3.EspBuckets.NPCs) ~= nil then
									aY.clearDrawingBucket("NPCs")
									aY.clearInstanceBucket("NPCs")
								end
								return
							end
							local bn = aV.getCamera()
							local bo = aV.getRoot()
							if not bn then
								return
							end
							local bq = _tn(aV.readFlag("ESPDist", 1500)) or 1500
							local br = _tn(aV.readFlag("ESPFontSize", 13)) or 13
							local bs = aV.readFlag("ESPUseDrawing", _T) and a_()
							local bt = aV.readFlag("ESPChams", _T)
							local bu = aV.readFlag("ESPRainbow", _F) and _C3.fromHSV(a3.RainbowHue, 1, 1) or nil
							local bz = {
								boxes = aV.readFlag("ESPBoxes", _F),
								boxOutline = aV.readFlag("ESPBoxOutline", _T),
								tracers = aV.readFlag("ESPTracers", _F),
								tracerOrigin = _ts(aV.readFlag("ESPTracerOrigin", "Bottom")),
								healthBar = aV.readFlag("ESPHealthBar", _T),
								armorBar = aV.readFlag("ESPArmorBar", _F),
								fontSize = br,
							}
							if bj and a4 then
								local lp = aV.getLocalPlayer()
								local bA = aV.readFlag("ESPShowLocalPlayer", _F)
								local bB = aV.readFlag("ESPNearestOnly", _F)
								local bC = bu or aV.readFlag("PlayerESPColor", _cr(0, 210, 255))
								if _tf(bC) ~= "Color3" then
									bC = _cr(0, 210, 255)
								end
								local bD = {}
								local bE, bF = nil, math.huge
								for _, bG in _ip(a4:GetPlayers()) do
									if (bG ~= lp or bA) and bG.Character then
										local r = aV.getRoot(bG.Character)
										local h = aV.getHumanoid(bG.Character)
										if r and h and h.Health > 0 then
											local d = bo and (bo.Position - r.Position).Magnitude or 0
											if d <= bq then
												if bB then
													if d < bF then
														bF = d
														bE = bG
													end
												else
													_tin(bD, { plr = bG, root = r, hum = h, dist = d })
												end
											end
										end
									end
								end
								if bB and bE and bE.Character then
									_tin(
										bD,
										{
											plr = bE,
											root = aV.getRoot(bE.Character),
											hum = aV.getHumanoid(bE.Character),
											dist = bF,
										}
									)
								end
								local bG = {}
								for _, bH in _ip(bD) do
									local bI = bH.plr
									local bJ = _ts(bI.UserId)
									bG[bJ] = _T
									local bK = a3.WhitelistCache[bI]
									local bL = (bK and bK.Color) or bC
									local bM = {}
									if bK and bK.Tag then
										_tin(bM, bK.Tag)
									end
									if aV.readFlag("ESPShowName", _T) then
										local bN = aV.getAttr(bI, "CharacterName") or bI.DisplayName or bI.Name
										_tin(bM, bN)
									end
									if aV.readFlag("ESPShowRank", _F) then
										local rk = aV.getAttr(bI, "Rank")
										if rk then
											_tin(bM, "[" .. rk .. "]")
										end
									end
									local bN = {}
									if aV.readFlag("ESPShowHP", _T) then
										_tin(bN, _sf("%.0f/%.0f HP", bH.hum.Health, bH.hum.MaxHealth))
									end
									if aV.readFlag("ESPShowDist", _T) then
										_tin(bN, _sf("%.0fm", bH.dist))
									end
									if aV.readFlag("ESPShowFaction", _F) then
										local bO = aV.getAttr(bI, "Team") or aV.getAttr(bI, "Division")
										if bO then
											_tin(bN, bO)
										end
									end
									if aV.readFlag("ESPShowWeapon", _F) then
										local bO = bI.Character:FindFirstChildOfClass("Tool")
										if bO then
											_tin(bN, bO.Name)
										end
									end
									local bO = _tcc(bM, " ")
									local bP = _tcc(bN, " | ")
									if bs and (bz.boxes or bz.tracers or bz.healthBar or bz.armorBar) then
										local bQ = bH.hum.MaxHealth > 0 and (bH.hum.Health / bH.hum.MaxHealth) or 1
										local bR = bI:GetAttribute("Armor") or bI.Character:GetAttribute("Armor")
										local bS = bI:GetAttribute("MaxArmor")
											or bI.Character:GetAttribute("MaxArmor")
											or 100
										local bT = (type(bR) == "number" and bS > 0) and (bR / bS) or nil
										bi("Players", bJ, bn, bI.Character, bH.root, bL, bO, bP, bQ, bT, bz)
									elseif a3.Drawings.Players[bJ] then
										bc(a3.Drawings.Players[bJ])
									end
									if bt or not bs then
										bf("Players", bJ, bI.Character, bH.root, bL, bO, bP, bt, br)
									end
								end
								for k, bH in _pr(a3.Drawings.Players) do
									if not bG[k] then
										bd(bH)
										a3.Drawings.Players[k] = nil
									end
								end
								for k, bH in _pr(a3.EspBuckets.Players) do
									if not bG[k] then
										if bH.Highlight and bH.Highlight.Destroy then
											_pc(function()
												bH.Highlight:Destroy()
											end)
										end
										if bH.Billboard and bH.Billboard.Destroy then
											_pc(function()
												bH.Billboard:Destroy()
											end)
										end
										a3.EspBuckets.Players[k] = nil
									end
								end
							else
								if next(a3.Drawings.Players) ~= nil then
									aY.clearDrawingBucket("Players")
								end
								if next(a3.EspBuckets.Players) ~= nil then
									aY.clearInstanceBucket("Players")
								end
							end
							if bk then
								local bA = bu or aV.readFlag("MobESPColor", _cr(255, 95, 85))
								if _tf(bA) ~= "Color3" then
									bA = _cr(255, 95, 85)
								end
								local bB = {}
								for bC, m in _ip(aY.scanWorldMobs()) do
									local r = aV.getRoot(m)
									local h = aV.getHumanoid(m)
									if r and h then
										local d = bo and (bo.Position - r.Position).Magnitude or 0
										if d <= bq then
											local bD = "M_" .. _ts(bC)
											bB[bD] = _T
											local bE = aV.readFlag("MobESPShowName", _T) and aY.getMobLabel(m) or ""
											local bF = {}
											if aV.readFlag("MobESPShowHP", _T) then
												_tin(bF, _sf("%.0f/%.0f HP", h.Health, h.MaxHealth))
											end
											if aV.readFlag("MobESPShowDist", _T) then
												_tin(bF, _sf("%.0fm", d))
											end
											local bG = _tcc(bF, " | ")
											if bs and (bz.boxes or bz.tracers or bz.healthBar) then
												local bH = h.MaxHealth > 0 and (h.Health / h.MaxHealth) or 1
												bi("Mobs", bD, bn, m, r, bA, bE, bG, bH, nil, bz)
											elseif a3.Drawings.Mobs[bD] then
												bc(a3.Drawings.Mobs[bD])
											end
											if bt or not bs then
												bf("Mobs", bD, m, r, bA, bE, bG, bt, br)
											end
										end
									end
								end
								for k, bC in _pr(a3.Drawings.Mobs) do
									if not bB[k] then
										bd(bC)
										a3.Drawings.Mobs[k] = nil
									end
								end
								for k, bC in _pr(a3.EspBuckets.Mobs) do
									if not bB[k] then
										if bC.Highlight and bC.Highlight.Destroy then
											_pc(function()
												bC.Highlight:Destroy()
											end)
										end
										if bC.Billboard and bC.Billboard.Destroy then
											_pc(function()
												bC.Billboard:Destroy()
											end)
										end
										a3.EspBuckets.Mobs[k] = nil
									end
								end
							else
								if next(a3.Drawings.Mobs) ~= nil then
									aY.clearDrawingBucket("Mobs")
								end
								if next(a3.EspBuckets.Mobs) ~= nil then
									aY.clearInstanceBucket("Mobs")
								end
							end
							if bl then
								local bA = bu or aV.readFlag("NPCESPColor", _cr(115, 240, 145))
								if _tf(bA) ~= "Color3" then
									bA = _cr(115, 240, 145)
								end
								local bB = {}
								for bC, bD in _ip(aY.scanWorldNPCs()) do
									local r = bD:IsA("BasePart") and bD or aV.getRoot(bD)
									if r then
										local d = bo and (bo.Position - r.Position).Magnitude or 0
										if d <= bq then
											local bE = "N_" .. _ts(bC)
											bB[bE] = _T
											local bF = bD.Name == "TemptationModel"
											local bG = bF and _cr(255, 215, 70) or bA
											local bH = aV.readFlag("NpcESPShowName", _T)
													and (bF and "Temptation Door" or aY.getMobLabel(bD))
												or ""
											local bI = aV.readFlag("NpcESPShowDist", _T) and _sf("%.0fm", d) or ""
											if bt or not bs then
												bf("NPCs", bE, bD, r, bG, bH, bI, bt, br)
											end
											if bs and bz.tracers then
												bi("NPCs", bE, bn, bD, r, bG, bH, bI, nil, nil, bz)
											elseif a3.Drawings.NPCs[bE] then
												bc(a3.Drawings.NPCs[bE])
											end
										end
									end
								end
								for k, bC in _pr(a3.Drawings.NPCs) do
									if not bB[k] then
										bd(bC)
										a3.Drawings.NPCs[k] = nil
									end
								end
								for k, bC in _pr(a3.EspBuckets.NPCs) do
									if not bB[k] then
										if bC.Highlight and bC.Highlight.Destroy then
											_pc(function()
												bC.Highlight:Destroy()
											end)
										end
										if bC.Billboard and bC.Billboard.Destroy then
											_pc(function()
												bC.Billboard:Destroy()
											end)
										end
										a3.EspBuckets.NPCs[k] = nil
									end
								end
							else
								if next(a3.Drawings.NPCs) ~= nil then
									aY.clearDrawingBucket("NPCs")
								end
								if next(a3.EspBuckets.NPCs) ~= nil then
									aY.clearInstanceBucket("NPCs")
								end
							end
							for bA, bB in _pr(a3.EspBuckets.Custom) do
								local bC = bB.Model
								if not bC or not bC.Parent then
									aY.removeCustomTarget(bA)
								else
									local r = bC:IsA("BasePart") and bC or aV.getRoot(bC)
									if r then
										local d = bo and (bo.Position - r.Position).Magnitude or 0
										bf(
											"Custom",
											bA,
											bC,
											r,
											bB.Color,
											bB.DisplayName or bC.Name,
											_sf("%.0fm", d),
											_T,
											br
										)
									end
								end
							end
						end
					end
					do
						local a4 = aV.Services.Lighting
						local a5 = aV.Services.RunService
						local a6 = aV.Services.UserInputService
						local a7 = aV.Services.Players
						local function a8()
							if not a4 or a3.OrigLighting then
								return
							end
							a3.OrigLighting = {
								Brightness = a4.Brightness,
								Ambient = a4.Ambient,
								OutdoorAmbient = a4.OutdoorAmbient,
								ColorShift_Top = a4.ColorShift_Top,
								FogEnd = a4.FogEnd,
								FogStart = a4.FogStart,
								ClockTime = a4.ClockTime,
								GlobalShadows = a4.GlobalShadows,
							}
						end
						function aZ.restoreLighting()
							if not a4 then
								return
							end
							if a3.OrigLighting then
								a4.Brightness = a3.OrigLighting.Brightness
								a4.Ambient = a3.OrigLighting.Ambient
								a4.OutdoorAmbient = a3.OrigLighting.OutdoorAmbient
								a4.ColorShift_Top = a3.OrigLighting.ColorShift_Top
								a4.FogEnd = a3.OrigLighting.FogEnd
								a4.FogStart = a3.OrigLighting.FogStart
								a4.ClockTime = a3.OrigLighting.ClockTime
								a4.GlobalShadows = a3.OrigLighting.GlobalShadows
							end
							for a9, a_ in _pr(a3.Caches.Atmosphere) do
								if a9 and a9.Parent then
									_pc(function()
										a9.Density = a_.Density
										a9.Haze = a_.Haze
										a9.Glare = a_.Glare
									end)
								end
							end
							table.clear(a3.Caches.Atmosphere)
							for fx, a9 in _pr(a3.Caches.Effects) do
								if fx and fx.Parent then
									_pc(function()
										fx.Enabled = a9
									end)
								end
							end
							table.clear(a3.Caches.Effects)
						end
						function aZ.stepLighting()
							if not a4 then
								return
							end
							local fb = aV.readFlag("FullBright", _F)
							local a9 = aV.readFlag("NoFog", _F)
							local a_ = aV.readFlag("NoAtmosphere", _F)
							local ba = aV.readFlag("ClockTimeEnabled", _F)
							local bc = aV.readFlag("BoostFPS", _F)
							if fb or a9 or a_ or ba or bc then
								a8()
							end
							if fb then
								a4.Brightness = 2.5
								a4.Ambient = _cr(220, 220, 220)
								a4.OutdoorAmbient = _cr(220, 220, 220)
								a4.ColorShift_Top = _cr(220, 220, 220)
							elseif a3.OrigLighting and not bc then
								a4.Brightness = a3.OrigLighting.Brightness
								a4.Ambient = a3.OrigLighting.Ambient
								a4.OutdoorAmbient = a3.OrigLighting.OutdoorAmbient
								a4.ColorShift_Top = a3.OrigLighting.ColorShift_Top
							end
							if a9 then
								a4.FogEnd = 1e6
								a4.FogStart = 1e6
							elseif a3.OrigLighting then
								a4.FogEnd = a3.OrigLighting.FogEnd
								a4.FogStart = a3.OrigLighting.FogStart
							end
							if ba then
								a4.ClockTime = _tn(aV.readFlag("ClockTime", 14)) or 14
							elseif a3.OrigLighting then
								a4.ClockTime = a3.OrigLighting.ClockTime
							end
							if a_ then
								for _, bd in _ip(a4:GetChildren()) do
									if bd:IsA("Atmosphere") then
										if not a3.Caches.Atmosphere[bd] then
											a3.Caches.Atmosphere[bd] =
												{ Density = bd.Density, Haze = bd.Haze, Glare = bd.Glare }
										end
										bd.Density = 0
										bd.Haze = 0
										bd.Glare = 0
									elseif
										bd:IsA("BloomEffect")
										or bd:IsA("BlurEffect")
										or bd:IsA("DepthOfFieldEffect")
										or bd:IsA("SunRaysEffect")
									then
										if a3.Caches.Effects[bd] == nil then
											a3.Caches.Effects[bd] = bd.Enabled
										end
										bd.Enabled = _F
									end
								end
							elseif next(a3.Caches.Atmosphere) ~= nil or next(a3.Caches.Effects) ~= nil then
								for bd, be in _pr(a3.Caches.Atmosphere) do
									if bd and bd.Parent then
										_pc(function()
											bd.Density = be.Density
											bd.Haze = be.Haze
											bd.Glare = be.Glare
										end)
									end
								end
								table.clear(a3.Caches.Atmosphere)
								for fx, bd in _pr(a3.Caches.Effects) do
									if fx and fx.Parent then
										_pc(function()
											fx.Enabled = bd
										end)
									end
								end
								table.clear(a3.Caches.Effects)
							end
						end
						function aZ.applyFpsBoost(a9)
							local ws = aV.getWorkspace()
							if a4 then
								a8()
								a4.GlobalShadows = not a9 and (a3.OrigLighting and a3.OrigLighting.GlobalShadows or _T)
									or _F
							end
							if a9 then
								if ws then
									for _, a_ in _ip(ws:GetDescendants()) do
										if
											a_:IsA("ParticleEmitter")
											or a_:IsA("Trail")
											or a_:IsA("Beam")
											or a_:IsA("Sparkles")
											or a_:IsA("Fire")
											or a_:IsA("Smoke")
										then
											if aP[a_] == nil then
												aP[a_] = a_.Enabled
											end
											a_.Enabled = _F
										elseif a_:IsA("BasePart") and a_.CastShadow then
											if a3.Caches.PotatoParts[a_] == nil then
												a3.Caches.PotatoParts[a_] = a_.CastShadow
											end
											a_.CastShadow = _F
										end
									end
								end
							else
								for a_, ba in _pr(aP) do
									if a_ and a_.Parent then
										_pc(function()
											a_.Enabled = ba
										end)
									end
								end
								table.clear(aP)
								for a_, ba in _pr(a3.Caches.PotatoParts) do
									if a_ and a_.Parent and a_:IsA("BasePart") then
										_pc(function()
											a_.CastShadow = ba
										end)
									end
								end
								table.clear(a3.Caches.PotatoParts)
							end
						end
						function aZ.applyFpsCap(a9, a_)
							local ba = aV.resolveExec("setfpscap")
							if type(ba) ~= "function" then
								return _F
							end
							if a9 then
								local bc = _mc(_tn(a_) or 120, 15, 360)
								return _pc(ba, bc)
							else
								return _pc(ba, 0)
							end
						end
						function aZ.set3DRendering(a9)
							if not a5 or type(a5.Set3dRenderingEnabled) ~= "function" then
								return _F
							end
							return _pc(a5.Set3dRenderingEnabled, a5, not a9)
						end
						function aZ.stopFreecam()
							if not a3.Freecam.Active then
								return
							end
							a3.Freecam.Active = _F
							a3.Freecam.CFrame = nil
							local a9 = aV.getCamera()
							local a_ = aV.getHumanoid()
							if a9 then
								a9.CameraType = Enum.CameraType.Custom
								if a_ then
									a9.CameraSubject = a_
								end
							end
							if a6 then
								_pc(function()
									a6.MouseBehavior = Enum.MouseBehavior.Default
								end)
							end
							local ba = aV.getRoot()
							if ba and a3.Freecam.AnchoredRoot then
								ba.Anchored = _F
								a3.Freecam.AnchoredRoot = _F
							end
						end
						function aZ.stepFreecam(dt)
							if not aV.readFlag("FreeCam", _F) then
								if a3.Freecam.Active then
									aZ.stopFreecam()
								end
								return
							end
							local a9 = aV.getCamera()
							if not a9 then
								return
							end
							if not a3.Freecam.Active then
								a3.Freecam.Active = _T
								local cf = a9.CFrame
								a3.Freecam.CFrame = cf
								local rx, ry = cf:ToOrientation()
								a3.Freecam.Pitch = rx
								a3.Freecam.Yaw = ry
								local a_ = aV.getRoot()
								if a_ and not a_.Anchored then
									a_.Anchored = _T
									a3.Freecam.AnchoredRoot = _T
								end
							end
							a9.CameraType = Enum.CameraType.Scriptable
							local a_ = _tn(aV.readFlag("FreeCamSens", 0.35)) or 0.35
							local ba = _tn(aV.readFlag("FreeCamSpeed", 60)) or 60
							if a6 then
								if a6:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
									a6.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition
									local bc = a6:GetMouseDelta()
									a3.Freecam.Yaw -= bc.X * a_ * 0.008
									a3.Freecam.Pitch = _mc(a3.Freecam.Pitch - bc.Y * a_ * 0.008, -_mr(85), _mr(85))
								else
									a6.MouseBehavior = Enum.MouseBehavior.Default
								end
								if a6:IsKeyDown(Enum.KeyCode.LeftShift) then
									ba = ba * 2.2
								end
							end
							local bc = _CF.fromOrientation(a3.Freecam.Pitch, a3.Freecam.Yaw, 0)
							local bd = _V3.zero
							if a6 and not aV.isTyping() then
								if a6:IsKeyDown(Enum.KeyCode.W) then
									bd += bc.LookVector
								end
								if a6:IsKeyDown(Enum.KeyCode.S) then
									bd -= bc.LookVector
								end
								if a6:IsKeyDown(Enum.KeyCode.D) then
									bd += bc.RightVector
								end
								if a6:IsKeyDown(Enum.KeyCode.A) then
									bd -= bc.RightVector
								end
								if a6:IsKeyDown(Enum.KeyCode.Space) or a6:IsKeyDown(Enum.KeyCode.E) then
									bd += _V3.yAxis
								end
								if a6:IsKeyDown(Enum.KeyCode.LeftControl) or a6:IsKeyDown(Enum.KeyCode.Q) then
									bd -= _V3.yAxis
								end
							end
							local be = a3.Freecam.CFrame.Position
							if bd.Magnitude > 0 then
								be += bd.Unit * ba * _mc(dt or 0.016, 0.001, 0.1)
							end
							a3.Freecam.CFrame = _cf(be) * bc
							a9.CFrame = a3.Freecam.CFrame
						end
						function aZ.stepCamera(dt)
							local a9 = aV.getCamera()
							local lp = aV.getLocalPlayer()
							if a9 then
								if aV.readFlag("FOVChanger", _F) then
									if a3.OrigCam.FOV == nil then
										a3.OrigCam.FOV = a9.FieldOfView
									end
									a9.FieldOfView = _mc(_tn(aV.readFlag("CameraFOV", 80)) or 80, 30, 120)
								elseif a3.OrigCam.FOV ~= nil then
									a9.FieldOfView = a3.OrigCam.FOV
									a3.OrigCam.FOV = nil
								end
							end
							if lp then
								if aV.readFlag("UnlockZoom", _F) then
									if a3.OrigCam.MaxZoom == nil then
										a3.OrigCam.MaxZoom = lp.CameraMaxZoomDistance
									end
									lp.CameraMaxZoomDistance = _tn(aV.readFlag("MaxZoomDistance", 400)) or 400
								elseif a3.OrigCam.MaxZoom ~= nil then
									lp.CameraMaxZoomDistance = a3.OrigCam.MaxZoom
									a3.OrigCam.MaxZoom = nil
								end
							end
							aZ.stepFreecam(dt)
						end
						function aZ.restoreStreamerText()
							for a9, a_ in _pr(a3.Caches.StreamerText) do
								if a9 and a9.Parent then
									_pc(function()
										a9.Text = a_
									end)
								end
							end
							table.clear(a3.Caches.StreamerText)
						end
						function aZ.stepStreamerMode()
							if not aV.readFlag("StreamerMode", _F) then
								if next(a3.Caches.StreamerText) ~= nil then
									aZ.restoreStreamerText()
								end
								return
							end
							local lp = aV.getLocalPlayer()
							if not lp then
								return
							end
							local pg = lp:FindFirstChildOfClass("PlayerGui")
							if not pg then
								return
							end
							local a9 = lp.Name
							local a_ = lp.DisplayName
							for _, ba in _ip(pg:GetDescendants()) do
								if
									(ba:IsA("TextLabel") or ba:IsA("TextButton"))
									and type(ba.Text) == "string"
									and #ba.Text > 0
								then
									local bc = _sfi(ba.Text, a9, 1, _T) ~= nil
									local bd = (#a_ >= 3) and (_sfi(ba.Text, a_, 1, _T) ~= nil)
									if bc or bd then
										if a3.Caches.StreamerText[ba] == nil then
											a3.Caches.StreamerText[ba] = ba.Text
										end
										local be = _sgs(ba.Text, a9, "ZeroUser")
										if #a_ >= 3 then
											be = _sgs(be, a_, "ZeroUser")
										end
										ba.Text = be
									end
								end
							end
						end
						function aZ.restoreAllVisuals()
							aZ.stopFreecam()
							aZ.restoreLighting()
							aZ.applyFpsBoost(_F)
							aZ.applyFpsCap(_F)
							aZ.set3DRendering(_F)
							aZ.restoreStreamerText()
							local a9 = aV.getCamera()
							if a9 and a3.OrigCam.FOV ~= nil then
								a9.FieldOfView = a3.OrigCam.FOV
								a3.OrigCam.FOV = nil
							end
							local lp = aV.getLocalPlayer()
							if lp and a3.OrigCam.MaxZoom ~= nil then
								lp.CameraMaxZoomDistance = a3.OrigCam.MaxZoom
								a3.OrigCam.MaxZoom = nil
							end
						end
					end
					do
						local a4 = aV.Services.Players
						local a5 = aV.Services.HttpService
						local a6 = aV.Services.TeleportService
						local a7 = aV.Services.VirtualUser
						local a8 = aV.Services.GuiService
						local a9 = aV.Services.CoreGui
						local a_ = aV.Services.Stats
						local ba = "KatalystHub/servers.json"
						local function bc(bd)
							local be = aV.getNow()
							if be < a3.Webhook.ReadyAt then
								return _F
							end
							local bf = a3.Webhook.UsedTimestamps
							for i = #bf, 1, -1 do
								if be - bf[i] >= 60 then
									_trm(bf, i)
								end
							end
							return #bf < (bd or 4)
						end
						function a2.send(bd, be, bf, bi, bj)
							local bk = bj or aV.readFlag("WebhookEnabled", _F)
							local bl = aV.trim(_ts(aV.readFlag("WebhookURL", "")))
							if not bk or bl == "" then
								return _F, "Webhook disabled or URL empty"
							end
							if
								not _smt(bl, "^https://discord%.com/api/webhooks/")
								and not _smt(bl, "^https://discordapp%.com/api/webhooks/")
							then
								return _F, "Invalid Discord webhook URL"
							end
							if not bj and not bc(4) then
								return _F, "Rate limited"
							end
							if not a5 then
								return _F, "HttpService missing"
							end
							local lp = aV.getLocalPlayer()
							local bm = {
								title = _ts(bd or "Katalyst — Devil Hunter"),
								description = _ts(be or ""),
								color = _tn(bf) or 0x00D2FF,
								fields = type(bi) == "table" and bi or {},
								footer = {
									text = _sf("Katalyst | %s | Place %d", lp and lp.Name or "Player", game.PlaceId),
								},
							}
							local bn = {
								username = "Katalyst",
								avatar_url = "https://cdn.discordapp.com/embed/avatars/0.png",
								embeds = { bm },
							}
							local bo, bq = _pc(function()
								return a5:JSONEncode(bn)
							end)
							if not bo or type(bq) ~= "string" then
								return _F, "JSON encode failed"
							end
							_tin(a3.Webhook.UsedTimestamps, aV.getNow())
							a3.Webhook.LastSentAt = aV.getNow()
							local br = aV.httpRequest({
								Url = bl,
								Method = "POST",
								Headers = { ["Content-Type"] = "application/json" },
								Body = bq,
							})
							if
								br and (
									br.Success or (_tn(br.StatusCode) or 0) >= 200 and (_tn(br.StatusCode) or 0) < 300
								)
							then
								return _T
							end
							return _F, "HTTP request failed"
						end
						function a0.getStatsTargetList()
							local lp = aV.getLocalPlayer()
							local bd = { "-- Select --" }
							if lp then
								_tin(bd, lp.Name)
							end
							if a4 then
								local be = {}
								for _, bf in _ip(a4:GetPlayers()) do
									if bf ~= lp then
										_tin(be, bf.Name)
									end
								end
								table.sort(be)
								for _, n in _ip(be) do
									_tin(bd, n)
								end
							end
							return bd
						end
						function a0.inspectPlayerStats(bd)
							local be = _ts(bd or aV.readFlag("StatsTarget", "-- Select --"))
							local bf = nil
							if be == "" or be == "-- Select --" then
								bf = aX.findTargetPlayer(aV.readFlag("SelectedPlayer", "")) or aV.getLocalPlayer()
							else
								bf = aX.findTargetPlayer(be) or aV.getLocalPlayer()
							end
							if not bf then
								return "Stats: no player selected"
							end
							local bi = aV.getAttr(bf, "Rank") or "?"
							local bj = aV.getAttr(bf, "Prestige") or "0"
							local bk = aV.getAttr(bf, "KillStreak") or "0"
							local bl = aV.getAttr(bf, "Division") or "None"
							local bm = aV.getAttr(bf, "SubRace") or "?"
							local bn = aV.getHumanoid(bf.Character)
							local bo = bn and _sf("%.0f/%.0f HP | WS %.0f", bn.Health, bn.MaxHealth, bn.WalkSpeed)
								or "No Char"
							local bq = _sf(
								"%s | Rank: %s | Prestige: %s | Streak: %s | Div: %s | SubRace: %s | %s",
								bf.Name,
								bi,
								bj,
								bk,
								bl,
								bm,
								bo
							)
							if aI.StatsLabel and type(aI.StatsLabel.SetText) == "function" then
								_pc(function()
									aI.StatsLabel:SetText(bq)
								end)
							end
							return bq
						end
						function a0.installAntiKick()
							if a3.AntiKickInstalled then
								return _T
							end
							local bd = aV.resolveExec("hookmetamethod")
							local be = aV.resolveExec("getnamecallmethod")
							local bf = aV.resolveExec("checkcaller")
							local bi = aV.resolveExec("newcclosure")
							if type(bd) ~= "function" or type(be) ~= "function" then
								aV.notify("Anti Kick", "Your executor can't block kicks", 3)
								aV.setFlag("AntiKick", _F)
								return _F
							end
							local lp = aV.getLocalPlayer()
							local bj = type(bi) == "function" and bi or function(fn)
								return fn
							end
							local ok = _pc(function()
								local bk
								bk = bd(
									game,
									"__namecall",
									bj(function(self, ...)
										if aV.readFlag("AntiKick", _F) and not aV.isUnloaded() then
											local bl = type(bf) == "function" and bf()
											if not bl and self == lp then
												local bm = be()
												if bm == "Kick" or bm == "kick" then
													return nil
												end
											end
										end
										return bk(self, ...)
									end)
								)
							end)
							if ok then
								a3.AntiKickInstalled = _T
								aV.notify("Anti Kick", "Kick metamethod protection active", 2.5)
								return _T
							end
							aV.notify("Anti Kick", "Your executor can't block kicks", 3)
							aV.setFlag("AntiKick", _F)
							return _F
						end
						function a0.triggerRejoinSequence()
							if a3.RejoinTriggered or aV.isUnloaded() then
								return
							end
							a3.RejoinTriggered = _T
							if aV.readFlag("SaveRejoinSpot", _F) then
								aX.saveRejoinSpot()
							end
							local bd = aV.resolveExec("queue_on_teleport") or aV.resolveExec("queueonteleport")
							if type(bd) == "function" then
								_pc(bd, "-- KatalystHub Devil_Hunter auto-rejoin placeholder")
							end
							local lp = aV.getLocalPlayer()
							if a6 and lp then
								_tkd(0.5, function()
									local ok = _pc(function()
										a6:TeleportToPlaceInstance(game.PlaceId, game.JobId, lp)
									end)
									if not ok then
										_pc(function()
											a6:Teleport(game.PlaceId, lp)
										end)
									end
								end)
							end
						end
						function a0.bindAutoRejoinHooks()
							if a8 then
								local ok, bd = _pc(function()
									return a8.ErrorMessageChanged
								end)
								if ok and bd then
									aV.trackConn(
										"AutoRejoinGuiErr",
										bd:Connect(function()
											if aV.readFlag("AutoRejoin", _F) then
												a0.triggerRejoinSequence()
											end
										end)
									)
								end
							end
							if a6 then
								local ok, bd = _pc(function()
									return a6.TeleportInitFailed
								end)
								if ok and bd then
									aV.trackConn(
										"AutoRejoinTpFail",
										bd:Connect(function()
											if aV.readFlag("AutoRejoin", _F) then
												_tkw(1.5)
												a3.RejoinTriggered = _F
												a1.hopServer("Random")
											end
										end)
									)
								end
							end
						end
						function a0.stepAlerts()
							if aV.isUnloaded() then
								return
							end
							local ws = aV.getWorkspace()
							if not ws then
								return
							end
							if aV.readFlag("NotifyGunDevil", _F) or aV.readFlag("WebhookBoss", _F) then
								local bd = ws:FindFirstChild("World")
								local be = bd and bd:FindFirstChild("Entities")
								local bf = { be, ws }
								for _, bi in _ip(bf) do
									if bi then
										for _, bj in _ip(bi:GetChildren()) do
											if bj:IsA("Model") and _sfi(_slw(bj.Name), "gun devil", 1, _T) then
												if not a3.Caches.AlertedBosses[bj] then
													a3.Caches.AlertedBosses[bj] = _T
													if aV.readFlag("NotifyGunDevil", _F) then
														aV.notify("Boss Alert", "Gun Devil is in this server.", 6)
													end
													if aV.readFlag("WebhookBoss", _F) then
														a2.send(
															"Boss Spawned",
															"Gun Devil is in this server.",
															0xFF4444,
															{
																{ name = "JobId", value = _ts(game.JobId), inline = _T },
																{
																	name = "Players",
																	value = a4 and _ts(#a4:GetPlayers()) or "?",
																	inline = _T,
																},
															}
														)
													end
												end
											end
										end
									end
								end
							end
							if aV.readFlag("NotifyTemptation", _F) then
								local bd = ws:FindFirstChild("World")
								local be = bd and bd:FindFirstChild("Dialog")
								local bf = be and be:FindFirstChild("TemptationModel")
								if bf and not a3.Caches.AlertedDoors[bf] then
									a3.Caches.AlertedDoors[bf] = _T
									aV.notify("Temptation Door", "Temptation Door spawned in this server!", 5)
									if aV.readFlag("WebhookBoss", _F) then
										a2.send(
											"Temptation Door",
											"TemptationModel spawned in workspace.World.Dialog",
											0xFFD040,
											{ { name = "JobId", value = _ts(game.JobId), inline = _T } }
										)
									end
								end
							end
							if aV.readFlag("WebhookLowHP", _F) then
								local bd = aV.getHumanoid()
								if bd and bd.MaxHealth > 0 then
									local be = (bd.Health / bd.MaxHealth) * 100
									local bf = _tn(aV.readFlag("WebhookLowHPThreshold", 25)) or 25
									if be <= bf and bd.Health > 0 and not a3.Webhook.LowHpAlerted then
										a3.Webhook.LowHpAlerted = _T
										a2.send(
											"Low HP Alert",
											_sf("Health dropped to %.0f%% (%.0f/%.0f)", be, bd.Health, bd.MaxHealth),
											0xFF8800
										)
									elseif be > bf + 15 then
										a3.Webhook.LowHpAlerted = _F
									end
								end
							end
						end
						function a0.appendChatLine(bd, be)
							local bf = _sf("[%s] %s: %s", os.date("%H:%M:%S"), _ts(bd), _ts(be))
							_tin(a3.Caches.ChatLines, bf)
							if #a3.Caches.ChatLines > 120 then
								_trm(a3.Caches.ChatLines, 1)
							end
							if a3.Chat.Scroll and a3.Chat.Scroll.Parent then
								local bi = _iw("TextLabel")
								bi.Size = _un(1, -8, 0, 18)
								bi.BackgroundTransparency = 1
								bi.Font = Enum.Font.Code
								bi.TextSize = 13
								bi.TextXAlignment = Enum.TextXAlignment.Left
								bi.TextColor3 = _cr(225, 232, 245)
								bi.TextWrapped = _T
								bi.AutomaticSize = Enum.AutomaticSize.Y
								bi.Text = bf
								bi.Parent = a3.Chat.Scroll
								a3.Chat.Scroll.CanvasPosition = _v2(0, 99999)
							end
						end
						function a0.destroyChatGui()
							if a3.Chat.Gui then
								_pc(function()
									a3.Chat.Gui:Destroy()
								end)
								a3.Chat.Gui = nil
								a3.Chat.MainFrame = nil
								a3.Chat.Scroll = nil
							end
						end
						function a0.setChatLoggerGui(bd)
							if not bd then
								a0.destroyChatGui()
								return
							end
							if a3.Chat.Gui and a3.Chat.Gui.Parent then
								a3.Chat.Gui.Enabled = _T
								return
							end
							local lp = aV.getLocalPlayer()
							local be = a9 or (lp and lp:FindFirstChildOfClass("PlayerGui"))
							if not be then
								return
							end
							local sg = _iw("ScreenGui")
							sg.Name = "_KH_DevilHunter_ChatLogger"
							sg.ResetOnSpawn = _F
							sg.IgnoreGuiInset = _T
							local bf = _iw("Frame")
							bf.Size = _uo(420, 220)
							bf.Position = _un(0, 20, 1, -240)
							bf.BackgroundColor3 = _cr(16, 18, 24)
							bf.BackgroundTransparency = 0.12
							bf.BorderSizePixel = 0
							bf.Parent = sg
							_iw("UICorner", bf).CornerRadius = UDim.new(0, 8)
							local bi = _iw("TextLabel")
							bi.Size = _un(1, -16, 0, 26)
							bi.Position = _uo(10, 4)
							bi.BackgroundTransparency = 1
							bi.Font = Enum.Font.GothamBold
							bi.TextSize = 13
							bi.TextXAlignment = Enum.TextXAlignment.Left
							bi.TextColor3 = _cr(0, 210, 255)
							bi.Text = "Katalyst — Chat Logger"
							bi.Parent = bf
							local bj = _iw("ScrollingFrame")
							bj.Size = _un(1, -16, 1, -36)
							bj.Position = _uo(8, 30)
							bj.BackgroundTransparency = 1
							bj.BorderSizePixel = 0
							bj.AutomaticCanvasSize = Enum.AutomaticSize.Y
							bj.CanvasSize = _un(0, 0, 0, 0)
							bj.ScrollBarThickness = 4
							bj.Parent = bf
							local bk = _iw("UIListLayout", bj)
							bk.Padding = UDim.new(0, 2)
							sg.Parent = be
							a3.Chat.Gui = sg
							a3.Chat.MainFrame = bf
							a3.Chat.Scroll = bj
							for _, bl in _ip(a3.Caches.ChatLines) do
								local bm = _iw("TextLabel")
								bm.Size = _un(1, -8, 0, 18)
								bm.BackgroundTransparency = 1
								bm.Font = Enum.Font.Code
								bm.TextSize = 13
								bm.TextXAlignment = Enum.TextXAlignment.Left
								bm.TextColor3 = _cr(225, 232, 245)
								bm.TextWrapped = _T
								bm.AutomaticSize = Enum.AutomaticSize.Y
								bm.Text = bl
								bm.Parent = bj
							end
						end
						function a0.bindChatListener(bd)
							if _tf(bd) ~= "Instance" or a3.Chat.HookedPlayers[bd] then
								return
							end
							local ok, be = _pc(function()
								return bd.Chatted
							end)
							if ok and be then
								a3.Chat.HookedPlayers[bd] = _T
								aV.trackConn(
									"Chat_" .. _ts(bd.UserId),
									be:Connect(function(bf)
										if aV.readFlag("ChatLogger", _F) then
											a0.appendChatLine(bd.Name, bf)
										end
									end)
								)
							end
						end
						function a0.saveChatLogs()
							if #a3.Caches.ChatLines == 0 then
								aV.notify("Chat Logger", "No chat lines recorded yet", 2)
								return _F
							end
							local bd = "KatalystHub/logs/chat_" .. os.date("%Y-%m-%d_%H-%M-%S") .. ".txt"
							if aV.writeFileSafe(bd, _tcc(a3.Caches.ChatLines, "\n")) then
								aV.notify("Chat Logger", "Saved to " .. bd, 3)
								return _T
							end
							return _F
						end
						function a1.fetchPublicServers(bd, be)
							if not a5 then
								return {}, {}
							end
							local bf = (bd == "Desc" or bd == "Asc") and bd or "Asc"
							local bi = _mc(_tn(be) or 2, 1, 5)
							local bj = ""
							local bk = {}
							local bl = _tn(aV.readFlag("MinPlayers", 1)) or 1
							for _ = 1, bi do
								local bm = _sf(
									"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100%s",
									game.PlaceId,
									bf,
									bj ~= "" and ("&cursor=" .. a5:UrlEncode(bj)) or ""
								)
								local bn = aV.httpRequest({ Url = bm, Method = "GET" })
								if not bn or type(bn.Body) ~= "string" then
									break
								end
								local bo, bq = _pc(function()
									return a5:JSONDecode(bn.Body)
								end)
								if not bo or type(bq) ~= "table" or type(bq.data) ~= "table" then
									break
								end
								for _, br in _ip(bq.data) do
									if type(br) == "table" and br.id and br.id ~= game.JobId then
										local bs = _tn(br.playing) or 0
										local bt = _tn(br.maxPlayers) or 100
										if bs >= bl and bs < bt then
											_tin(bk, br)
										end
									end
								end
								if type(bq.nextPageCursor) == "string" and #bq.nextPageCursor > 0 then
									bj = bq.nextPageCursor
								else
									break
								end
							end
							aV.writeJsonSafe(ba, { placeId = game.PlaceId, fetchedAt = os.time(), servers = bk })
							local bm = {}
							local bn = {}
							for bo, bq in _ip(bk) do
								local br = bq.ping and (_ts(bq.ping) .. "ms") or "?ms"
								local bs =
									_sf("#%d  %d/%d players  %s", bo, _tn(bq.playing) or 0, _tn(bq.maxPlayers) or 0, br)
								_tin(bm, bs)
								bn[bs] = bq
							end
							a3.Caches.ServerList = bm
							a3.Caches.ServerRaw = bn
							return bm, bn
						end
						function a1.teleportToInstance(bd, be)
							local lp = aV.getLocalPlayer()
							if not a6 or not lp then
								aV.notify("Server", "TeleportService unavailable", 3)
								return _F
							end
							if aV.readFlag("SaveRejoinSpot", _F) then
								aX.saveRejoinSpot()
							end
							local bf = _tn(bd) or game.PlaceId
							local bi = _ts(be or "")
							if bi == "" then
								return _F
							end
							local ok, bj = _pc(function()
								a6:TeleportToPlaceInstance(bf, bi, lp)
							end)
							if not ok then
								aV.notify("Server", "Teleport failed: " .. _ts(bj), 3)
								return _F
							end
							return _T
						end
						function a1.hopServer(bd)
							if a3.HopBusy then
								return _F
							end
							a3.HopBusy = _T
							local be = _ts(bd or aV.readFlag("HopTo", "Random"))
							local bf = (be == "Fullest") and "Desc" or "Asc"
							local _, bi = a1.fetchPublicServers(bf, 2)
							local bj = {}
							for _, bk in _pr(bi) do
								_tin(bj, bk)
							end
							if #bj == 0 then
								a3.HopBusy = _F
								aV.notify("Server Hop", "No other server found, rejoining", 3)
								return a1.teleportToInstance(game.PlaceId, game.JobId)
							end
							local bk = nil
							if be == "Lowest Ping" then
								table.sort(bj, function(a, b)
									return (_tn(a.ping) or 9999) < (_tn(b.ping) or 9999)
								end)
								bk = bj[1]
							elseif be == "Smallest" then
								table.sort(bj, function(a, b)
									return (_tn(a.playing) or 999) < (_tn(b.playing) or 999)
								end)
								bk = bj[1]
							elseif be == "Fullest" then
								table.sort(bj, function(a, b)
									return (_tn(a.playing) or 0) > (_tn(b.playing) or 0)
								end)
								bk = bj[1]
							else
								bk = bj[math.random(1, #bj)]
							end
							a3.HopBusy = _F
							if bk and bk.id then
								return a1.teleportToInstance(game.PlaceId, bk.id)
							end
							return _F
						end
						function a1.joinServerFromText(bd)
							local be = _ts(bd or aV.readFlag("ServerLinkInput", ""))
							local bf = _smt(be, "gameInstanceId=([%x%-]+)")
							if not bf then
								bf = _smt(be, "^%s*(%x+%-%x+%-%x+%-%x+%-%x+)%s*$")
							end
							if not bf then
								aV.notify("Server Join", "That isn't a server link", 3)
								return _F
							end
							local bi = _tn(_smt(be, "placeId=(%d+)")) or game.PlaceId
							return a1.teleportToInstance(bi, bf)
						end
						function a1.copyJobId()
							aV.copyToClipboard(_ts(game.JobId), "Job ID copied")
						end
						function a1.copyServerLink()
							local bd = _sf(
								"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
								game.PlaceId,
								_ts(game.JobId)
							)
							aV.copyToClipboard(bd, "Server Link")
						end
						function a1.getServerInfoSummary()
							local ws = aV.getWorkspace()
							local bd = ws and ws.DistributedGameTime or 0
							local be = a4 and #a4:GetPlayers() or 0
							local bf = a4 and a4.MaxPlayers or 0
							local bi = 0
							if a_ then
								_pc(function()
									local bj = a_:FindFirstChild("Network")
									local bk = bj and bj:FindFirstChild("ServerStatsItem")
									local bl = bk and bk:FindFirstChild("Data Ping")
									if bl then
										bi = _mf(bl:GetValue())
									end
								end)
							end
							return _sf("Players: %d/%d | Ping: %dms | Age: %s", be, bf, bi, aV.formatDuration(bd))
						end
					end
					do
						local a4 = aL.MoveTab or aI.MoveTab
						if a4 and type(a4.AddGroupbox) == "function" then
							local a5 = a4:AddGroupbox("Extended Movement & Physics", "wind")
							if aV.canAddControl("FlyMode") then
								a5:AddDropdown("FlyMode", {
									Text = "Fly Mode",
									Description = "BodyVelocity, CFrame, or Velocity flight engine",
									Values = { "BodyVelocity", "CFrame", "Velocity" },
									Default = aM.FlyMode or "BodyVelocity",
									Callback = function(v)
										aM.FlyMode = type(v) == "table" and (next(v) or "BodyVelocity") or _ts(v)
										if aM.FlyMode ~= "BodyVelocity" then
											local a6 = aV.getRoot()
											if a6 then
												local bv = a6:FindFirstChild("_KH_FlyBV")
												if bv then
													bv:Destroy()
												end
												local bg = a6:FindFirstChild("_KH_FlyBG")
												if bg then
													bg:Destroy()
												end
											end
										end
									end,
								})
							end
							if aV.canAddControl("InfClimb") then
								a5:AddToggle("InfClimb", {
									Text = "Infinite Climb",
									Description = "Keeps climb stamina full and boosts wall climbs",
									Default = _F,
									Callback = function(v)
										aM.InfClimb = v
									end,
								})
							end
							if aV.canAddControl("InfClimbSpeed") then
								a5:AddSlider("InfClimbSpeed", {
									Text = "Climb Speed",
									Default = 42,
									Min = 15,
									Max = 120,
									Decimals = 0,
									Callback = function(v)
										aM.InfClimbSpeed = _tn(v) or 42
									end,
								})
							end
							if aV.canAddControl("NoDrown") then
								a5:AddToggle("NoDrown", {
									Text = "No Drown",
									Description = "Prevents water drowning and maintains oxygen",
									Default = _F,
									Callback = function(v)
										aM.NoDrown = v
									end,
								})
							end
							if aV.canAddControl("InfStamina") then
								a5:AddToggle("InfStamina", {
									Text = "Infinite Stamina",
									Description = "Maintains stamina and clears posture buildup",
									Default = _F,
									Callback = function(v)
										aM.InfStamina = v
									end,
								})
							end
							if aV.canAddControl("AirWalk") then
								a5:AddToggle("AirWalk", {
									Text = "Air Walk",
									Description = "Spawns an invisible platform under your feet (Ctrl to descend)",
									Default = _F,
									Callback = function(v)
										aM.AirWalk = v
										if not v then
											aW.destroyAirWalk()
										end
									end,
								})
							end
							if aV.canAddControl("NoFallDamage") then
								a5:AddToggle("NoFallDamage", {
									Text = "No Fall / Anti Void",
									Description = "Clamps high fall velocity and rescues from void",
									Default = _F,
									Callback = function(v)
										aM.NoFallDamage = v
									end,
								})
							end
							if aV.canAddControl("ClickTP") then
								a5:AddToggle("ClickTP", {
									Text = "Ctrl + Click Teleport",
									Description = "Hold Left Ctrl and click anywhere to teleport",
									Default = _F,
									Callback = function(v)
										aM.ClickTP = v
									end,
								})
							end
							if aV.canAddControl("SpinBot") then
								a5:AddToggle("SpinBot", {
									Text = "Spin Bot",
									Default = _F,
									Callback = function(v)
										aM.SpinBot = v
									end,
								})
							end
							if aV.canAddControl("SpinSpeed") then
								a5:AddSlider("SpinSpeed", {
									Text = "Spin Speed",
									Default = 12,
									Min = 1,
									Max = 45,
									Decimals = 0,
									Callback = function(v)
										aM.SpinSpeed = _tn(v) or 12
									end,
								})
							end
							if aV.canAddControl("SafeModeHeight") then
								a5:AddSlider("SafeModeHeight", {
									Text = "Safe Retreat Height",
									Description = "Studs upward when Auto TP on Low HP has no Saved Spot",
									Default = aM.SafeModeHeight or 60,
									Min = 20,
									Max = 300,
									Decimals = 0,
									Callback = function(v)
										aM.SafeModeHeight = _tn(v) or 60
									end,
								})
							end
							if aV.canAddControl("PosePreset") then
								a5:AddDropdown("PosePreset", {
									Text = "Character Pose",
									Values = { "None", "Floating", "Prone", "Hover", "Low Hover" },
									Default = "None",
									Callback = function(v)
										aM.PosePreset = type(v) == "table" and (next(v) or "None") or _ts(v)
										aW.applyPosePreset(aM.PosePreset)
									end,
								})
							end
							if aV.canAddButton("ResetSpeedBtn") then
								a5:AddButton({
									Text = "Reset Speed",
									Func = function()
										aW.resetSpeed()
									end,
								})
							end
						end
					end
					do
						local a4 = aL.TeleportTab or aI.TeleportTab
						if a4 and type(a4.AddGroupbox) == "function" then
							local a5 = a4:AddGroupbox("Dialog NPCs, Attach & Waypoints", "compass")
							if aV.canAddControl("SelectedDialogNPC") then
								local _, a6 = aX.getDialogNpcMap()
								a5:AddDropdown("SelectedDialogNPC", {
									Text = "Dialog NPCs",
									Values = a6,
									Default = a6[1] or "-- none --",
									Callback = function(v)
										aM.SelectedDialogNPC = type(v) == "table" and (next(v) or "-- none --")
											or _ts(v)
									end,
								})
							end
							if aV.canAddButton("RefreshDialogNPCs") then
								a5:AddButton({
									Text = "Refresh Dialog NPCs",
									Func = function()
										local _, a6 = aX.getDialogNpcMap()
										if
											aJ
											and aJ.Options
											and aJ.Options.SelectedDialogNPC
											and type(aJ.Options.SelectedDialogNPC.SetValues) == "function"
										then
											aJ.Options.SelectedDialogNPC:SetValues(a6)
										end
										aV.notify("Teleports", "Refreshed " .. _ts(_mx(0, #a6 - 1)) .. " NPCs", 2)
									end,
								})
							end
							if aV.canAddButton("TpDialogNpcBtn") then
								a5:AddButton({
									Text = "TP to Dialog NPC",
									Func = function()
										aX.teleportToDialogNpc(aM.SelectedDialogNPC)
									end,
								})
							end
							if aV.canAddControl("AttachNearby") then
								a5:AddToggle("AttachNearby", {
									Text = "Attach to Nearest",
									Description = "Sticks to the nearest alive player",
									Default = _F,
									Callback = function(v)
										aM.AttachNearby = v
									end,
								})
							end
							if aV.canAddControl("NavAttachR") then
								a5:AddSlider("NavAttachR", {
									Text = "Attach Offset X",
									Default = aM.NavAttachR or 4,
									Min = -15,
									Max = 15,
									Decimals = 1,
									Callback = function(v)
										aM.NavAttachR = _tn(v) or 4
									end,
								})
							end
							if aV.canAddControl("NavAttachY") then
								a5:AddSlider("NavAttachY", {
									Text = "Attach Offset Y",
									Default = aM.NavAttachY or 0,
									Min = -15,
									Max = 15,
									Decimals = 1,
									Callback = function(v)
										aM.NavAttachY = _tn(v) or 0
									end,
								})
							end
							if aV.canAddControl("NavAttachZ") then
								a5:AddSlider("NavAttachZ", {
									Text = "Attach Offset Z",
									Default = aM.NavAttachZ or 4,
									Min = -15,
									Max = 15,
									Decimals = 1,
									Callback = function(v)
										aM.NavAttachZ = _tn(v) or 4
									end,
								})
							end
							if aV.canAddControl("WaypointName") then
								a5:AddInput("WaypointName", {
									Text = "Waypoint Name",
									Default = "",
									Placeholder = "e.g. BossSpawn",
									Callback = function(v)
										aM.WaypointName = _ts(v or "")
									end,
								})
							end
							if aV.canAddButton("SaveWaypointBtn") then
								a5:AddButton({
									Text = "Save Waypoint",
									Func = function()
										aX.saveWaypoint(aM.WaypointName)
										if
											aJ
											and aJ.Options
											and aJ.Options.SelectedWaypoint
											and type(aJ.Options.SelectedWaypoint.SetValues) == "function"
										then
											aJ.Options.SelectedWaypoint:SetValues(aX.getWaypointNames())
										end
									end,
								})
							end
							if aV.canAddControl("SelectedWaypoint") then
								local a6 = aX.getWaypointNames()
								a5:AddDropdown("SelectedWaypoint", {
									Text = "Your Saved Spots",
									Values = #a6 > 0 and a6 or { "-- none --" },
									Default = a6[1] or "-- none --",
									Callback = function(v)
										aM.SelectedWaypoint = type(v) == "table" and (next(v) or "") or _ts(v)
									end,
								})
							end
							if aV.canAddButton("TpWaypointBtn") then
								a5:AddButton({
									Text = "TP to Waypoint",
									Func = function()
										aX.teleportToWaypoint(aM.SelectedWaypoint)
									end,
								})
							end
							if aV.canAddButton("DelWaypointBtn") then
								a5:AddButton({
									Text = "Delete Waypoint",
									Func = function()
										aX.deleteWaypoint(aM.SelectedWaypoint)
										local a6 = aX.getWaypointNames()
										if
											aJ
											and aJ.Options
											and aJ.Options.SelectedWaypoint
											and type(aJ.Options.SelectedWaypoint.SetValues) == "function"
										then
											aJ.Options.SelectedWaypoint:SetValues(#a6 > 0 and a6 or { "-- none --" })
										end
									end,
								})
							end
							if aV.canAddButton("CopyPosBtn") then
								a5:AddButton({
									Text = "Copy Position",
									Func = function()
										aX.copyCurrentPosition()
									end,
								})
							end
						end
					end
					do
						local a4 = aL.VisualsTab or aI.VisualsTab
						if a4 and type(a4.AddGroupbox) == "function" then
							local a5 = a4:AddGroupbox("ESP Details, Boxes & Chams", "layers")
							if aV.canAddControl("ESPBoxes") then
								a5:AddToggle("ESPBoxes", {
									Text = "2D Boxes",
									Description = "Draws projected 2D bounding boxes (Drawing API)",
									Default = _F,
									Callback = function(v)
										aM.ESPBoxes = v
									end,
								})
							end
							if aV.canAddControl("ESPTracers") then
								a5:AddToggle("ESPTracers", {
									Text = "Tracers",
									Default = _F,
									Callback = function(v)
										aM.ESPTracers = v
									end,
								})
							end
							if aV.canAddControl("ESPTracerOrigin") then
								a5:AddDropdown("ESPTracerOrigin", {
									Text = "Tracer Origin",
									Values = { "Bottom", "Center", "Top" },
									Default = "Bottom",
									Callback = function(v)
										aM.ESPTracerOrigin = type(v) == "table" and (next(v) or "Bottom") or _ts(v)
									end,
								})
							end
							if aV.canAddControl("ESPHealthBar") then
								a5:AddToggle("ESPHealthBar", {
									Text = "Health Bar",
									Default = _T,
									Callback = function(v)
										aM.ESPHealthBar = v
									end,
								})
							end
							if aV.canAddControl("ESPArmorBar") then
								a5:AddToggle("ESPArmorBar", {
									Text = "Armor Bar",
									Default = _F,
									Callback = function(v)
										aM.ESPArmorBar = v
									end,
								})
							end
							if aV.canAddControl("ESPChams") then
								a5:AddToggle("ESPChams", {
									Text = "Highlight Chams",
									Default = _T,
									Callback = function(v)
										aM.ESPChams = v
									end,
								})
							end
							if aV.canAddControl("ESPRainbow") then
								a5:AddToggle("ESPRainbow", {
									Text = "Rainbow ESP",
									Default = _F,
									Callback = function(v)
										aM.ESPRainbow = v
									end,
								})
							end
							if aV.canAddControl("ESPShowName") then
								a5:AddToggle("ESPShowName", {
									Text = "Show Player Name",
									Default = _T,
									Callback = function(v)
										aM.ESPShowName = v
									end,
								})
							end
							if aV.canAddControl("ESPShowHP") then
								a5:AddToggle("ESPShowHP", {
									Text = "Show Player HP",
									Description = "Show how much health each player has",
									Default = _T,
									Callback = function(v)
										aM.ESPShowHP = v
									end,
								})
							end
							if aV.canAddControl("ESPShowDist") then
								a5:AddToggle("ESPShowDist", {
									Text = "Show Player Distance",
									Default = _T,
									Callback = function(v)
										aM.ESPShowDist = v
									end,
								})
							end
							if aV.canAddControl("ESPShowFaction") then
								a5:AddToggle("ESPShowFaction", {
									Text = "Show Division / Team",
									Default = _F,
									Callback = function(v)
										aM.ESPShowFaction = v
									end,
								})
							end
							if aV.canAddControl("ESPShowRank") then
								a5:AddToggle("ESPShowRank", {
									Text = "Show Rank",
									Default = _F,
									Callback = function(v)
										aM.ESPShowRank = v
									end,
								})
							end
							if aV.canAddControl("ESPShowWeapon") then
								a5:AddToggle("ESPShowWeapon", {
									Text = "Show Weapon",
									Description = "Show what weapon each player is holding",
									Default = _F,
									Callback = function(v)
										aM.ESPShowWeapon = v
									end,
								})
							end
							if aV.canAddControl("ESPNearestOnly") then
								a5:AddToggle("ESPNearestOnly", {
									Text = "Nearest Player Only",
									Default = _F,
									Callback = function(v)
										aM.ESPNearestOnly = v
									end,
								})
							end
							if aV.canAddControl("ESPShowLocalPlayer") then
								a5:AddToggle("ESPShowLocalPlayer", {
									Text = "Show Local Player",
									Default = _F,
									Callback = function(v)
										aM.ESPShowLocalPlayer = v
									end,
								})
							end
							if aV.canAddControl("ESPFontSize") then
								a5:AddSlider("ESPFontSize", {
									Text = "ESP Font Size",
									Description = "Size of the ESP text",
									Default = 13,
									Min = 10,
									Max = 24,
									Decimals = 0,
									Callback = function(v)
										aM.ESPFontSize = _tn(v) or 13
									end,
								})
							end
							if aV.canAddControl("HLFillTrans") then
								a5:AddSlider("HLFillTrans", {
									Text = "Chams Fill Transparency",
									Default = 0.65,
									Min = 0,
									Max = 1,
									Decimals = 2,
									Callback = function(v)
										aM.HLFillTrans = _tn(v) or 0.65
									end,
								})
							end
							if aV.canAddControl("HLOutlineTrans") then
								a5:AddSlider("HLOutlineTrans", {
									Text = "Chams Outline Transparency",
									Default = 0.15,
									Min = 0,
									Max = 1,
									Decimals = 2,
									Callback = function(v)
										aM.HLOutlineTrans = _tn(v) or 0.15
									end,
								})
							end
							if aV.canAddControl("MobESPColor") then
								a5:AddColorPicker("MobESPColor", {
									Text = "Mob Color",
									Default = aM.MobESPColor or _cr(255, 95, 85),
									Callback = function(c)
										aM.MobESPColor = c
									end,
								})
							end
							if aV.canAddControl("NPCESPColor") then
								a5:AddColorPicker("NPCESPColor", {
									Text = "NPC Color",
									Default = aM.NPCESPColor or _cr(115, 240, 145),
									Callback = function(c)
										aM.NPCESPColor = c
									end,
								})
							end
							if aV.canAddControl("MobESPShowName") then
								a5:AddToggle("MobESPShowName", {
									Text = "Mob Show Name",
									Default = _T,
									Callback = function(v)
										aM.MobESPShowName = v
									end,
								})
							end
							if aV.canAddControl("MobESPShowHP") then
								a5:AddToggle("MobESPShowHP", {
									Text = "Mob Show HP",
									Default = _T,
									Callback = function(v)
										aM.MobESPShowHP = v
									end,
								})
							end
							if aV.canAddControl("MobESPShowDist") then
								a5:AddToggle("MobESPShowDist", {
									Text = "Mob Show Distance",
									Default = _T,
									Callback = function(v)
										aM.MobESPShowDist = v
									end,
								})
							end
							if aV.canAddControl("NpcESPShowName") then
								a5:AddToggle("NpcESPShowName", {
									Text = "NPC Show Name",
									Default = _T,
									Callback = function(v)
										aM.NpcESPShowName = v
									end,
								})
							end
							if aV.canAddControl("NpcESPShowDist") then
								a5:AddToggle("NpcESPShowDist", {
									Text = "NPC Show Distance",
									Default = _T,
									Callback = function(v)
										aM.NpcESPShowDist = v
									end,
								})
							end
							if aV.canAddButton("ClearEspCacheBtn") then
								a5:AddButton({
									Text = "Clear ESP Cache",
									Func = function()
										aY.clearAll()
										aV.notify("ESP", "Cleared ESP overlays", 2)
									end,
								})
							end
							local a6 = a4:AddGroupbox("Camera, Lighting & Performance", "sun")
							if aV.canAddControl("FOVChanger") then
								a6:AddToggle("FOVChanger", {
									Text = "FOV Changer",
									Default = _F,
									Callback = function(v)
										aM.FOVChanger = v
									end,
								})
							end
							if aV.canAddControl("CameraFOV") then
								a6:AddSlider("CameraFOV", {
									Text = "Camera FOV",
									Default = 80,
									Min = 30,
									Max = 120,
									Decimals = 0,
									Callback = function(v)
										aM.CameraFOV = _tn(v) or 80
									end,
								})
							end
							if aV.canAddControl("UnlockZoom") then
								a6:AddToggle("UnlockZoom", {
									Text = "Unlock Max Zoom",
									Default = _F,
									Callback = function(v)
										aM.UnlockZoom = v
									end,
								})
							end
							if aV.canAddControl("MaxZoomDistance") then
								a6:AddSlider("MaxZoomDistance", {
									Text = "Max Zoom Distance",
									Default = 400,
									Min = 50,
									Max = 2000,
									Decimals = 0,
									Callback = function(v)
										aM.MaxZoomDistance = _tn(v) or 400
									end,
								})
							end
							if aV.canAddControl("FreeCam") then
								a6:AddToggle("FreeCam", {
									Text = "FreeCam",
									Description = "WASD + Space/Ctrl to fly camera, hold RMB to look",
									Default = _F,
									Callback = function(v)
										aM.FreeCam = v
										if not v then
											aZ.stopFreecam()
										end
									end,
								})
							end
							if aV.canAddControl("FreeCamSpeed") then
								a6:AddSlider("FreeCamSpeed", {
									Text = "FreeCam Speed",
									Default = 60,
									Min = 10,
									Max = 250,
									Decimals = 0,
									Callback = function(v)
										aM.FreeCamSpeed = _tn(v) or 60
									end,
								})
							end
							if aV.canAddControl("FreeCamSens") then
								a6:AddSlider("FreeCamSens", {
									Text = "FreeCam Sensitivity",
									Default = 0.35,
									Min = 0.05,
									Max = 1.5,
									Decimals = 2,
									Callback = function(v)
										aM.FreeCamSens = _tn(v) or 0.35
									end,
								})
							end
							if aV.canAddControl("NoFog") then
								a6:AddToggle("NoFog", {
									Text = "No Fog",
									Default = _F,
									Callback = function(v)
										aM.NoFog = v
									end,
								})
							end
							if aV.canAddControl("ClockTimeEnabled") then
								a6:AddToggle("ClockTimeEnabled", {
									Text = "Custom Time of Day",
									Default = _F,
									Callback = function(v)
										aM.ClockTimeEnabled = v
									end,
								})
							end
							if aV.canAddControl("ClockTime") then
								a6:AddSlider("ClockTime", {
									Text = "Clock Time",
									Default = 14,
									Min = 0,
									Max = 24,
									Decimals = 1,
									Callback = function(v)
										aM.ClockTime = _tn(v) or 14
									end,
								})
							end
							if aV.canAddControl("FPSCapEnabled") then
								a6:AddToggle("FPSCapEnabled", {
									Text = "FPS Cap",
									Default = _F,
									Callback = function(v)
										aM.FPSCapEnabled = v
										aZ.applyFpsCap(v, aM.FPSCap)
									end,
								})
							end
							if aV.canAddControl("FPSCap") then
								a6:AddSlider("FPSCap", {
									Text = "Target FPS",
									Default = 120,
									Min = 15,
									Max = 360,
									Decimals = 0,
									Callback = function(v)
										aM.FPSCap = _tn(v) or 120
										if aM.FPSCapEnabled then
											aZ.applyFpsCap(_T, aM.FPSCap)
										end
									end,
								})
							end
							if aV.canAddControl("Disable3DRendering") then
								a6:AddToggle("Disable3DRendering", {
									Text = "Disable 3D Rendering",
									Description = "Saves GPU while AFK farming",
									Default = _F,
									Callback = function(v)
										aM.Disable3DRendering = v
										aZ.set3DRendering(v)
									end,
								})
							end
							if aV.canAddControl("StreamerMode") then
								a6:AddToggle("StreamerMode", {
									Text = "Streamer Mode",
									Description = "Hides your username across local UI labels",
									Default = _F,
									Callback = function(v)
										aM.StreamerMode = v
										if not v then
											aZ.restoreStreamerText()
										end
									end,
								})
							end
							if aV.canAddButton("RestoreVisualsBtn") then
								a6:AddButton({
									Text = "Restore Default Visuals",
									Func = function()
										aZ.restoreAllVisuals()
										aV.notify("Visuals", "Restored camera, lighting & particles", 2)
									end,
								})
							end
						end
					end
					do
						local a4 = aL.UtilityTab or aI.UtilityTab
						if a4 and type(a4.AddGroupbox) == "function" then
							local a5 = a4:AddGroupbox("Protections, Alerts & Webhooks", "shield")
							if aV.canAddControl("StatsTarget") then
								local a6 = a0.getStatsTargetList()
								a5:AddDropdown("StatsTarget", {
									Text = "Stats Target",
									Values = a6,
									Default = a6[1] or "-- Select --",
									Callback = function(v)
										aM.StatsTarget = type(v) == "table" and (next(v) or "-- Select --") or _ts(v)
										a0.inspectPlayerStats(aM.StatsTarget)
									end,
								})
							end
							if aV.canAddControl("AutoRefreshStats") then
								a5:AddToggle("AutoRefreshStats", {
									Text = "Auto Refresh Stats",
									Default = _F,
									Callback = function(v)
										aM.AutoRefreshStats = v
									end,
								})
							end
							if aV.canAddControl("AntiKick") then
								a5:AddToggle("AntiKick", {
									Text = "Anti Kick",
									Description = "Blocks client-side LocalPlayer:Kick calls",
									Default = _F,
									Callback = function(v)
										aM.AntiKick = v
										if v then
											a0.installAntiKick()
										end
									end,
								})
							end
							if aV.canAddControl("AutoRejoin") then
								a5:AddToggle("AutoRejoin", {
									Text = "Auto Rejoin on Kick",
									Default = _F,
									Callback = function(v)
										aM.AutoRejoin = v
										if v then
											a0.bindAutoRejoinHooks()
										end
									end,
								})
							end
							if aV.canAddControl("SaveRejoinSpot") then
								a5:AddToggle("SaveRejoinSpot", {
									Text = "Save Position on Hop/Rejoin",
									Default = _F,
									Callback = function(v)
										aM.SaveRejoinSpot = v
									end,
								})
							end
							if aV.canAddControl("NotifyGunDevil") then
								a5:AddToggle("NotifyGunDevil", {
									Text = "Gun Devil Alert",
									Default = _F,
									Callback = function(v)
										aM.NotifyGunDevil = v
									end,
								})
							end
							if aV.canAddControl("NotifyTemptation") then
								a5:AddToggle("NotifyTemptation", {
									Text = "Temptation Door Alert",
									Default = _F,
									Callback = function(v)
										aM.NotifyTemptation = v
									end,
								})
							end
							if aV.canAddControl("ChatLogger") then
								a5:AddToggle("ChatLogger", {
									Text = "Chat Logger",
									Default = _F,
									Callback = function(v)
										aM.ChatLogger = v
										a0.setChatLoggerGui(v)
									end,
								})
							end
							if aV.canAddButton("SaveChatLogsBtn") then
								a5:AddButton({
									Text = "Save Chat Logs",
									Func = function()
										a0.saveChatLogs()
									end,
								})
							end
							if aV.canAddControl("WebhookURL") then
								a5:AddInput("WebhookURL", {
									Text = "Discord Webhook URL",
									Default = "",
									Placeholder = "https://discord.com/api/webhooks/...",
									Callback = function(v)
										aM.WebhookURL = aV.trim(_ts(v or ""))
									end,
								})
							end
							if aV.canAddControl("WebhookEnabled") then
								a5:AddToggle("WebhookEnabled", {
									Text = "Enable Webhooks",
									Default = _F,
									Callback = function(v)
										aM.WebhookEnabled = v
									end,
								})
							end
							if aV.canAddControl("WebhookBoss") then
								a5:AddToggle("WebhookBoss", {
									Text = "Webhook Boss / Door Alerts",
									Default = _F,
									Callback = function(v)
										aM.WebhookBoss = v
									end,
								})
							end
							if aV.canAddControl("WebhookLowHP") then
								a5:AddToggle("WebhookLowHP", {
									Text = "Webhook Low HP Alert",
									Default = _F,
									Callback = function(v)
										aM.WebhookLowHP = v
									end,
								})
							end
							if aV.canAddButton("TestWebhookBtn") then
								a5:AddButton({
									Text = "Test Webhook",
									Func = function()
										local ok, a6 = a2.send(
											"Webhook Test",
											"Katalyst — Devil Hunter connected successfully.",
											0x00D2FF,
											{ { name = "Server Info", value = a1.getServerInfoSummary(), inline = _F } },
											_T
										)
										aV.notify("Webhook", ok and "Test message sent" or ("Failed: " .. _ts(a6)), 3)
									end,
								})
							end
							local a6 = a4:AddGroupbox("Server Browser & Join Tools", "globe")
							if aV.canAddControl("MinPlayers") then
								a6:AddSlider("MinPlayers", {
									Text = "Serverhop (Min Players)",
									Default = aM.MinPlayers or 1,
									Min = 1,
									Max = 40,
									Decimals = 0,
									Callback = function(v)
										aM.MinPlayers = _tn(v) or 1
									end,
								})
							end
							if aV.canAddControl("SelectedServer") then
								a6:AddDropdown("SelectedServer", {
									Text = "Public Servers",
									Values = { "-- Click Refresh Servers --" },
									Default = "-- Click Refresh Servers --",
									Callback = function(v)
										aM.SelectedServer = type(v) == "table" and (next(v) or "") or _ts(v)
									end,
								})
							end
							if aV.canAddButton("RefreshServersBtn") then
								a6:AddButton({
									Text = "Refresh Servers",
									Func = function()
										local _, a7 = a1.fetchPublicServers("Asc", 2)
										a7 = type(a7) == "table" and a7 or {}
										if
											aJ
											and aJ.Options
											and aJ.Options.SelectedServer
											and type(aJ.Options.SelectedServer.SetValues) == "function"
										then
											aJ.Options.SelectedServer:SetValues(
												#a7 > 0 and a7 or { "-- No Servers Found --" }
											)
										end
										aV.notify("Servers", "Loaded " .. _ts(#a7) .. " servers", 2.5)
									end,
								})
							end
							if aV.canAddButton("JoinSelectedServerBtn") then
								a6:AddButton({
									Text = "Join Selected Server",
									Func = function()
										local a7 = a3.Caches.ServerRaw[_ts(aM.SelectedServer or "")]
										if a7 and a7.id then
											a1.teleportToInstance(game.PlaceId, a7.id)
										else
											aV.notify("Servers", "Refresh and pick a server first", 2.5)
										end
									end,
								})
							end
							if aV.canAddControl("ServerLinkInput") then
								a6:AddInput("ServerLinkInput", {
									Text = "Server Link or JobId",
									Default = "",
									Placeholder = "Paste JobId or roblox.com/games/start?...",
									Callback = function(v)
										aM.ServerLinkInput = _ts(v or "")
									end,
								})
							end
							if aV.canAddButton("JoinServerLinkBtn") then
								a6:AddButton({
									Text = "Join Server Link",
									Func = function()
										a1.joinServerFromText(aM.ServerLinkInput)
									end,
								})
							end
							if aV.canAddButton("CopyJobIdBtn") then
								a6:AddButton({
									Text = "Copy Server JobId",
									Func = function()
										a1.copyJobId()
									end,
								})
							end
							if aV.canAddButton("CopyServerLinkBtn") then
								a6:AddButton({
									Text = "Copy Server Link",
									Func = function()
										a1.copyServerLink()
									end,
								})
							end
							if aV.canAddButton("ServerInfoBtn") then
								a6:AddButton({
									Text = "Show Server Info",
									Func = function()
										aV.notify("Server Info", a1.getServerInfoSummary(), 4)
									end,
								})
							end
							if
								aJ
								and aJ.Options
								and aJ.Options.DHRecentServersExt == nil
								and (not aJ.Toggles or aJ.Toggles.DHRecentServersExt == nil)
							then
								a6:AddDropdown("DHRecentServersExt", {
									Text = "Recent Servers",
									Values = { "None" },
									Default = "None",
									Callback = function(v)
										aM.SelectedRecentServer = _ts(v or "None")
									end,
								})
							end
							if
								aL.UtilityTab
								and type(aL.UtilityTab.AddGroupbox) == "function"
								and aJ
								and aJ.Options
								and aJ.Options.DHHubWelcomeNote == nil
								and (not aJ.Toggles or aJ.Toggles.DHHubWelcomeNote == nil)
							then
								local a7 = aL.UtilityTab:AddGroupbox("Welcome", "home")
								if a7 and type(a7.AddLabel) == "function" then
									a7:AddLabel("DHHubWelcomeNote", { Text = "Devil Hunter Hub Ready" })
								end
							end
						end
					end
					do
						local a4 = aV.Services.Players
						local a5 = aV.Services.UserInputService
						if a5 then
							aV.trackConn(
								"ClickTPInput",
								a5.InputBegan:Connect(function(a6, gp)
									aW.handleClickTeleport(a6, gp)
								end)
							)
						end
						if a4 then
							for _, a6 in _ip(a4:GetPlayers()) do
								a0.bindChatListener(a6)
							end
							aV.trackConn(
								"PlayerAddedM04",
								a4.PlayerAdded:Connect(function(a6)
									a0.bindChatListener(a6)
									if
										aJ
										and aJ.Options
										and aJ.Options.StatsTarget
										and type(aJ.Options.StatsTarget.SetValues) == "function"
									then
										_pc(function()
											aJ.Options.StatsTarget:SetValues(a0.getStatsTargetList())
										end)
									end
								end)
							)
							aV.trackConn(
								"PlayerRemovingM04",
								a4.PlayerRemoving:Connect(function(a6)
									a3.Chat.HookedPlayers[a6] = nil
									a3.WhitelistCache[a6] = nil
									local a7 = _ts(a6.UserId)
									if a3.Drawings.Players[a7] then
										local a8 = a3.Drawings.Players[a7]
										for _, a9 in _ip({
											"BoxOutline",
											"Box",
											"HealthBg",
											"HealthBar",
											"ArmorBg",
											"ArmorBar",
											"Tracer",
											"NameText",
											"InfoText",
										}) do
											if a8[a9] then
												_pc(function()
													if type(a8[a9].Remove) == "function" then
														a8[a9]:Remove()
													end
												end)
											end
										end
										a3.Drawings.Players[a7] = nil
									end
									if a3.EspBuckets.Players[a7] then
										local a8 = a3.EspBuckets.Players[a7]
										if a8.Highlight and a8.Highlight.Destroy then
											_pc(function()
												a8.Highlight:Destroy()
											end)
										end
										if a8.Billboard and a8.Billboard.Destroy then
											_pc(function()
												a8.Billboard:Destroy()
											end)
										end
										a3.EspBuckets.Players[a7] = nil
									end
								end)
							)
						end
						if aV.readFlag("AutoRejoin", _F) then
							a0.bindAutoRejoinHooks()
						end
						aX.restoreRejoinSpotIfRecent()
						aV.registerStepHook("M04_Step", function(dt)
							if aV.isUnloaded() then
								return
							end
							local a6 = aV.getNow()
							aW.step(dt)
							aX.stepAttach(dt)
							if a6 - a3.StepTimes.World >= 0.25 then
								a3.StepTimes.World = a6
								aZ.stepLighting()
							end
							if a6 - a3.StepTimes.Whitelist >= 0.5 then
								a3.StepTimes.Whitelist = a6
								aY.stepWhitelistOverrides()
							end
							if a6 - a3.StepTimes.Alerts >= 1.5 then
								a3.StepTimes.Alerts = a6
								a0.stepAlerts()
							end
							if a6 - a3.StepTimes.Stats >= 1.0 then
								a3.StepTimes.Stats = a6
								if aV.readFlag("AutoRefreshStats", _F) then
									a0.inspectPlayerStats()
								end
							end
							if a6 - a3.StepTimes.Streamer >= 0.75 then
								a3.StepTimes.Streamer = a6
								aZ.stepStreamerMode()
							end
						end)
						aV.registerRenderHook("M04_Render", function(dt)
							if aV.isUnloaded() then
								return
							end
							aW.renderStep(dt)
							aZ.stepCamera(dt)
							aY.stepRender(dt)
						end)
						aV.registerUnloadHook(function()
							a3.Unloaded = _T
							for a6 in _pr(a3.Conns) do
								aV.clearConn(a6)
							end
							aW.stopFly()
							aW.restoreNoclip()
							aW.destroyAirWalk()
							aW.applyPosePreset("None")
							aX.cancelTween()
							aX.setSpectate(_F)
							aY.clearAll()
							aZ.restoreAllVisuals()
							a0.destroyChatGui()
						end)
						aU.AddCustomESP = aY.addCustomTarget
						aU.RemoveCustomESP = aY.removeCustomTarget
						aU.ClearAllESP = aY.clearAll
						aU.CalculateBox = aY.calculateBox
						aU.UpdatePlayerESPColor = aY.updatePlayerESPColor
						aU.TeleportToCFrame = aX.teleportToCFrame
						aU.TeleportToDialogNPC = aX.teleportToDialogNpc
						aU.TeleportToTemptationDoor = aX.teleportToTemptationDoor
						aU.TeleportToYakuzaHQ = aX.teleportToYakuzaHQ
						aU.SetSpectate = aX.setSpectate
						aU.CopyPosition = aX.copyCurrentPosition
						aU.StopFly = aW.stopFly
						aU.ResetSpeed = aW.resetSpeed
						aU.ApplyPose = aW.applyPosePreset
						aU.RestoreVisuals = aZ.restoreAllVisuals
						aU.SendWebhook = a2.send
						aU.InspectStats = a0.inspectPlayerStats
						aU.InstallAntiKick = a0.installAntiKick
						aU.FetchPublicServers = a1.fetchPublicServers
						aU.HopServer = a1.hopServer
						aU.JoinServerFromText = a1.joinServerFromText
						aU.CopyJobId = a1.copyJobId
						aU.CopyServerLink = a1.copyServerLink
						aU.GetServerInfo = a1.getServerInfoSummary
					end
				end
			end)()
			if type(aH) == "function" then
				aH(aG)
			end
		end
		do
			local aH = (function()
				return function(aI)
					local aJ = aI.Library
					local aK = aI.Window
					local S = aI.S
					local aL = aI.safeCall
					local aM = aI.CLEAN_SLUG
					local aN = aI.RunService
						or (aI.Services and aI.Services.RunService)
						or _pc(function()
							return game:GetService("RunService")
						end) and game:GetService("RunService")
					local aO = {}
					if aN then
						_tin(
							aO,
							aN.Heartbeat:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, aP in _ip(S.StepHooks or {}) do
									if type(aP) == "function" then
										aL("StepHook_" .. _ts(i), aP, dt)
									elseif type(aP) == "table" and type(aP.fn) == "function" then
										aL(aP.name or ("StepHook_" .. _ts(i)), aP.fn, dt)
									end
								end
							end)
						)
						_tin(
							aO,
							aN.RenderStepped:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, aP in _ip(S.RenderHooks or {}) do
									if type(aP) == "function" then
										aL("RenderHook_" .. _ts(i), aP, dt)
									elseif type(aP) == "table" and type(aP.fn) == "function" then
										aL(aP.name or ("RenderHook_" .. _ts(i)), aP.fn, dt)
									end
								end
							end)
						)
					end
					aJ:OnUnload(function()
						S.Unloaded = _T
						for _, c in _ip(aO) do
							if c and c.Disconnect then
								_pc(function()
									c:Disconnect()
								end)
							end
						end
						table.clear(aO)
						for _, fn in _ip(S.UnloadHooks or {}) do
							if type(fn) == "function" then
								_pc(fn)
							end
						end
					end)
					aJ:CreateSettingsTab(aK)
					aJ:TryAutoload("KatalystHub_" .. aM)
				end
			end)()
			if type(aH) == "function" then
				aH(aG)
			end
		end
	end
end
