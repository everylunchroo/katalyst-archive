return function()
	return function(CTX)
		local g = game:GetService("Players")
		local j = game:GetService("ReplicatedStorage")
		local l = game:GetService("RunService")
		local u = game:GetService("UserInputService")
		local z = game:GetService("Lighting")
		local A = game:GetService("TeleportService")
		local B = game:GetService("HttpService")
		local C = game:GetService("VirtualUser")
		local D = game:GetService("VirtualInputManager")
		local E = g.LocalPlayer
		local F = CTX.ZeroUI()
		local G = "Gakuran"
		local I = {
			AutoParry = _F,
			ParryRange = 18,
			GKFaceLockParryOnly = _F,
			AutoCounter = _F,
			AutoPunish = _F,
			NoParryCooldown = _F,
			NoDodgeCooldown = _F,
			AntiGlassesKnockoff = _F,
			AutoRetreat = _F,
			RetreatHP = 25,
			RetreatCFrame = nil,
			GKHairColor = _F,
			GKHairColorPick = _cr(220, 90, 140),
			AreaSelect = "",
			TargetPlayerTP = "",
			TrickOrTreatFarm = _F,
			BasketballAssist = _F,
			ChessShowBestMove = _F,
			Speedhack = _F,
			SpeedhackValue = 28,
			GKInfJump = _F,
			GKJumpHeight = 55,
			IgnoreJumpLock = _F,
			GKNoclip = _F,
			Fly = _F,
			FlySpeed = 65,
			GKAntiVoid = _F,
			InstantRespawn = _F,
			GKAntiFling = _F,
			PlayerESPEnabled = _F,
			HighlightColor = _cr(165, 110, 255),
			LocalPlayerESP = _F,
			ShowStyleESP = _T,
			ESPTargetPlayer = "",
			ESPTargetOnly = _F,
			GKFreecam = _F,
			GKFreecamSens = 0.5,
			FOVToggle = _F,
			GKFovValue = 75,
			BrightnessToggle = _F,
			GKBrightness = 2,
			GKLowGFX = _F,
			AntiKick = _F,
			GKAntiAfk = _F,
			NearbyAlert = _F,
			GKNearbyRange = 60,
			HopTo = "Random",
			WebhookURL = "",
			JoinLeaveLogger = _F,
			SessionReportEvery = 15,
			SessionReportEnabled = _F,
		}
		local J = {}
		local K = {}
		local L = {}
		local M = {}
		local N = {}
		local O = {}
		local P = {}
		local Q = {}
		local R = {
			WalkSpeed = nil,
			JumpPower = nil,
			UseJumpPower = nil,
			FOV = nil,
			Brightness = nil,
			GlobalShadows = nil,
			CameraType = nil,
			CameraSubject = nil,
			FreeCamCFrame = nil,
			FreeCamPitch = 0,
			FreeCamYaw = 0,
			LastSafeCFrame = nil,
			FlyBV = nil,
			FlyBG = nil,
			OldNamecall = nil,
			AntiKickActive = _F,
			AntiGlassesActive = _F,
			LastParryAt = 0,
			LastCounterAt = 0,
			LastPunishAt = 0,
			SessionStart = os.clock(),
		}
		local T = nil
		local U = nil
		local function V(W, fn, ...)
			local ok, X = _pc(fn, ...)
			if not ok and not K[W] then
				K[W] = _T
				warn("[KatalystHub:" .. G .. "] " .. _ts(W) .. ": " .. _ts(X))
			end
			return ok, X
		end
		local function W(X)
			local Y = J[X]
			if Y then
				if _tf(Y) == "RBXScriptConnection" or (type(Y) == "table" and type(Y.Disconnect) == "function") then
					_pc(function()
						Y:Disconnect()
					end)
				end
				J[X] = nil
			end
		end
		local function X()
			return E and E.Character or nil
		end
		local function Y()
			local Z = X()
			return Z and Z:FindFirstChildOfClass("Humanoid") or nil
		end
		local function Z()
			local aa = X()
			return aa and (aa:FindFirstChild("HumanoidRootPart") or aa.PrimaryPart) or nil
		end
		local function aa()
			for _, ab in _ip(j:GetDescendants()) do
				if ab:IsA("RemoteEvent") and (ab.Name:lower():find("combat") or ab.Name == "Action") then
					return ab
				end
			end
			return nil
		end
		local function ab()
			local ac = aa()
			if ac then
				V(
					"Combat:Block",
					ac.FireServer,
					ac,
					{ Type = "Combat", Func = "Activated", Action = "Block" },
					workspace:GetServerTimeNow()
				)
				return _T
			end
			return _F
		end
		local function ac()
			V("Combat:Attack", function()
				D:SendMouseButtonEvent(0, 0, 0, _T, game, 0)
				_tkw(0.03)
				D:SendMouseButtonEvent(0, 0, 0, _F, game, 0)
			end)
		end
		local function ad()
			table.clear(Q)
			local ae = workspace:FindFirstChild("AreaHitboxes")
			local af = {}
			if ae then
				for _, ag in _ip(ae:GetDescendants()) do
					local ah = nil
					if ag:IsA("BasePart") then
						ah = ag
					elseif ag:IsA("Model") then
						ah = ag.PrimaryPart or ag:FindFirstChildWhichIsA("BasePart", _T)
					end
					if ah then
						local ai = ag.Name
						if not Q[ai] then
							Q[ai] = ah
							_tin(af, ai)
						end
					end
				end
			end
			table.sort(af)
			return af
		end
		local function ae()
			local af = {}
			for _, ag in _ip(g:GetPlayers()) do
				if ag ~= E then
					_tin(af, ag.Name)
				end
			end
			table.sort(af)
			return af
		end
		local function af()
			local ag = ae()
			if F.Options.TargetPlayerTP and F.Options.TargetPlayerTP.SetValues then
				F.Options.TargetPlayerTP:SetValues(ag)
			end
			if F.Options.ESPTargetPlayer and F.Options.ESPTargetPlayer.SetValues then
				F.Options.ESPTargetPlayer:SetValues(ag)
			end
			local ah = ad()
			if F.Options.AreaSelect and F.Options.AreaSelect.SetValues then
				F.Options.AreaSelect:SetValues(ah)
			end
		end
		local function ag()
			if
				R.OldNamecall
				or type(hookmetamethod) ~= "function"
				or type(newcclosure) ~= "function"
				or type(getnamecallmethod) ~= "function"
			then
				return
			end
			V("HookNamecall", function()
				local ah
				ah = hookmetamethod(
					game,
					"__namecall",
					newcclosure(function(self, ...)
						local ai = getnamecallmethod()
						if R.AntiKickActive and self == E and (ai == "Kick" or ai == "kick") then
							return nil
						end
						if R.AntiGlassesActive and ai == "SetAttribute" then
							local aj = X()
							if self == E or (aj and self == aj) then
								local ak, al = _sl(1, ...)
								if ak == "GlassesKnockedOff" and al == _T then
									return nil
								end
							end
						end
						return ah(self, ...)
					end)
				)
				R.OldNamecall = ah
			end)
		end
		local function ah(ai, aj)
			local ak = _ts(I.WebhookURL or "")
			if not ak:match("^https?://") then
				return
			end
			local al = (type(http_request) == "function" and http_request)
				or (type(request) == "function" and request)
				or (syn and syn.request)
			if type(al) ~= "function" then
				return
			end
			V("Webhook:Send", function()
				local am = B:JSONEncode({ embeds = { { title = ai, description = aj, color = 9662683 } } })
				al({ Url = ak, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = am })
			end)
		end
		local function ai(aj, ak)
			local al = X()
			if not al then
				return
			end
			if aj then
				for _, am in _ip(al:GetDescendants()) do
					if
						am.Name == "HairColorTexture"
						or (
							am.Parent
							and am.Parent:IsA("Accessory")
							and am:IsA("BasePart")
							and am.Parent.Name:lower():find("hair")
						)
					then
						if am:IsA("BasePart") then
							if O[am] == nil then
								O[am] = am.Color
							end
							am.Color = ak
						elseif am:IsA("SpecialMesh") or am:IsA("MeshPart") then
							if am:IsA("MeshPart") then
								if O[am] == nil then
									O[am] = am.Color
								end
								am.Color = ak
							end
						elseif am:IsA("Texture") or am:IsA("Decal") then
							if O[am] == nil then
								O[am] = am.Color3
							end
							am.Color3 = ak
						end
					end
				end
			else
				for am, an in _pr(O) do
					if _tf(am) == "Instance" and am.Parent then
						if am:IsA("BasePart") then
							am.Color = an
						elseif am:IsA("Texture") or am:IsA("Decal") then
							am.Color3 = an
						end
					end
				end
				table.clear(O)
			end
		end
		local function aj()
			for ak, al in _pr(M) do
				if _tf(ak) == "Instance" and ak.Parent and ak:IsA("BasePart") then
					ak.CanCollide = al
				end
			end
			table.clear(M)
		end
		local function ak()
			for al, am in _pr(N) do
				if _tf(al) == "Instance" and al.Parent and al:IsA("BasePart") then
					al.Material = am
				end
			end
			table.clear(N)
			if R.GlobalShadows ~= nil then
				z.GlobalShadows = R.GlobalShadows
				R.GlobalShadows = nil
			end
		end
		local function al()
			if R.FlyBV then
				_pc(function()
					R.FlyBV:Destroy()
				end)
				R.FlyBV = nil
			end
			if R.FlyBG then
				_pc(function()
					R.FlyBG:Destroy()
				end)
				R.FlyBG = nil
			end
			local am = Y()
			if am then
				am.PlatformStand = _F
			end
		end
		local function am(an)
			local ao = L[an]
			if ao then
				if ao.Highlight then
					_pc(function()
						ao.Highlight:Destroy()
					end)
				end
				if ao.Billboard then
					_pc(function()
						ao.Billboard:Destroy()
					end)
				end
				L[an] = nil
			end
		end
		local function an()
			for ao in _pr(L) do
				am(ao)
			end
		end
		local function ao()
			if not I.PlayerESPEnabled then
				an()
				return
			end
			local ap = Z()
			for _, aq in _ip(g:GetPlayers()) do
				local ar = (aq == E)
				local as = _F
				if ar and not I.LocalPlayerESP then
					as = _T
				elseif I.ESPTargetOnly and I.ESPTargetPlayer ~= "" and aq.Name ~= I.ESPTargetPlayer then
					as = _T
				end
				local ch = aq.Character
				local at = ch and ch:FindFirstChildOfClass("Humanoid")
				local au = ch and ch:FindFirstChild("HumanoidRootPart")
				local av = ch and (ch:FindFirstChild("Head") or au)
				if as or not ch or not at or not av or at.Health <= 0 then
					am(aq)
				else
					local aw = L[aq]
					if not aw then
						aw = {}
						L[aq] = aw
					end
					if not aw.Highlight or aw.Highlight.Parent ~= ch then
						if aw.Highlight then
							_pc(function()
								aw.Highlight:Destroy()
							end)
						end
						local hl = _iw("Highlight")
						hl.Name = "_KH_GKEspHL"
						hl.Adornee = ch
						hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
						hl.Parent = ch
						aw.Highlight = hl
					end
					aw.Highlight.FillColor = I.HighlightColor
					aw.Highlight.OutlineColor = I.HighlightColor
					aw.Highlight.FillTransparency = 0.55
					aw.Highlight.OutlineTransparency = 0
					if not aw.Billboard or aw.Billboard.Parent ~= av then
						if aw.Billboard then
							_pc(function()
								aw.Billboard:Destroy()
							end)
						end
						local bb = _iw("BillboardGui")
						bb.Name = "_KH_GKEspBB"
						bb.Adornee = av
						bb.Size = _uo(220, 48)
						bb.StudsOffsetWorldSpace = _vn(0, 3, 0)
						bb.AlwaysOnTop = _T
						bb.Parent = av
						local ax = _iw("TextLabel")
						ax.Size = _us(1, 1)
						ax.BackgroundTransparency = 1
						ax.Font = Enum.Font.GothamBold
						ax.TextSize = 13
						ax.TextStrokeTransparency = 0.25
						ax.Parent = bb
						aw.Billboard = bb
						aw.Label = ax
					end
					local ax = { aq.DisplayName ~= "" and aq.DisplayName or aq.Name }
					if I.ShowStyleESP then
						local ay = ch:GetAttribute("Style") or aq:GetAttribute("Style")
						if ay then
							_tin(ax, "[" .. _ts(ay) .. "]")
						end
					end
					_tin(ax, _sf("%d/%dHP", _mf(at.Health), _mf(at.MaxHealth)))
					if ap and au then
						_tin(ax, _sf("%dm", _mf((au.Position - ap.Position).Magnitude)))
					end
					aw.Label.TextColor3 = I.HighlightColor
					aw.Label.Text = _tcc(ax, " ")
				end
			end
			for aq in _pr(L) do
				if not aq.Parent then
					am(aq)
				end
			end
		end
		local function ap(aq, ar)
			local as = (ar.Position - aq.Position)
			if as.Magnitude < 0.01 then
				return _T
			end
			return aq.CFrame.LookVector:Dot(as.Unit) > 0.35
		end
		local function aq(ar)
			local as = ar and ar:FindFirstChildOfClass("Humanoid")
			local at = as and as:FindFirstChildOfClass("Animator")
			if not at then
				return _F
			end
			for _, au in _ip(at:GetPlayingAnimationTracks()) do
				local nm = (au.Name or ""):lower()
				if
					nm:find("m1")
					or nm:find("m2")
					or nm:find("swing")
					or nm:find("punch")
					or nm:find("slash")
					or nm:find("heavy")
					or nm:find("attack")
				then
					return _T
				end
			end
			return _F
		end
		local function ar(as)
			V("ServerHop", function()
				local at = as == "Smallest" and "Asc" or "Desc"
				local au = _sf(
					"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
					game.PlaceId,
					at
				)
				local ok, av = _pc(game.HttpGet, game, au)
				if not ok or type(av) ~= "string" then
					F:Notify({ Title = "Server Hop", Description = "Failed to fetch servers", Time = 4 })
					return
				end
				local aw = B:JSONDecode(av)
				local ax = {}
				for _, ay in _ip((type(aw) == "table" and aw.data) or {}) do
					if ay.id ~= game.JobId and (ay.playing or 0) < (ay.maxPlayers or 100) then
						_tin(ax, ay)
					end
				end
				if #ax == 0 then
					F:Notify({ Title = "Server Hop", Description = "No open server found", Time = 3 })
					return
				end
				local ay = ax[1]
				if as == "Lowest Ping" then
					table.sort(ax, function(a, b)
						return (a.ping or 9999) < (b.ping or 9999)
					end)
					ay = ax[1]
				elseif as == "Random" then
					ay = ax[math.random(1, #ax)]
				end
				A:TeleportToPlaceInstance(game.PlaceId, ay.id, E)
			end)
		end
		local as = {}
		local at = F:CreateWindow({
			Title = "KATALYST",
			SubTitle = "GAKURAN",
			ConfigFolder = "KatalystHub_" .. G,
			Width = 760,
			Height = 530,
			Keybind = Enum.KeyCode.RightControl,
		})
		at:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"Auto Parry / Block via Combat remote + Auto Counter & Auto Punish",
				"Anti Glasses Knockoff, Low HP Auto Retreat & Custom Hair Color",
				"AreaHitboxes teleporter, Trick Or Treat farm & Chess board assistant",
				"Infinite Jump, Ignore Jump Lock, Instant Respawn, Style ESP & Webhooks",
			},
		})
		local au = at:AddCategory("Combat")
		local av = au:AddTab("Parry & Defense", "shield")
		as.ParryTab = av
		local aw = au:AddTab("Style & Reroll", "sparkles")
		as.StyleTab = aw
		local ax = at:AddCategory("World & Minigames")
		local ay = ax:AddTab("Teleports", "map-pin")
		as.TeleportTab = ay
		local az = ax:AddTab("Activities", "gamepad-2")
		as.ActivityTab = az
		local aA = at:AddCategory("Character")
		local aB = aA:AddTab("Movement", "footprints")
		as.MovementTab = aB
		local aC = at:AddCategory("Visuals")
		local aD = aC:AddTab("ESP", "eye")
		as.ESPTab = aD
		local aE = aC:AddTab("Camera & GFX", "sun")
		as.CameraTab = aE
		local aF = at:AddCategory("Misc")
		local aG = aF:AddTab("Safety & Webhook", "settings")
		as.UtilityTab = aG
		do
			local aH = av:AddGroupbox("Auto Parry & Dodge", "shield")
			local aI = aH:AddToggle("AutoParry", {
				Text = "Auto Parry / Block",
				Description = "Blocks and dodges hits for you",
				Default = _F,
				Callback = function(aJ)
					I.AutoParry = aJ
					W("AutoParry")
					if aJ then
						J.AutoParry = l.Heartbeat:Connect(function()
							if not I.AutoParry then
								return
							end
							local aK = Z()
							local aL = X()
							if not aK or not aL then
								return
							end
							local aM = os.clock()
							if aM - R.LastParryAt < 0.25 then
								return
							end
							for _, aN in _ip(g:GetPlayers()) do
								if aN ~= E and aN.Character then
									local aO = aN.Character:FindFirstChild("HumanoidRootPart")
									if aO and (aO.Position - aK.Position).Magnitude <= I.ParryRange then
										if (not I.GKFaceLockParryOnly or ap(aO, aK)) and aq(aN.Character) then
											R.LastParryAt = aM
											ab()
											if I.AutoCounter and (aM - R.LastCounterAt) > 0.35 then
												R.LastCounterAt = aM
												_tkd(0.18, function()
													if I.AutoCounter then
														ac()
													end
												end)
											end
											break
										end
									end
								end
							end
						end)
					end
				end,
			})
			F:BindKeybind(aI, { Mode = "Toggle" })
			aH:AddSlider("ParryRange", {
				Text = "Parry Range",
				Default = 18,
				Min = 6,
				Max = 45,
				Decimals = 0,
				Callback = function(aJ)
					I.ParryRange = _tn(aJ) or 18
				end,
			})
			aH:AddToggle("GKFaceLockParryOnly", {
				Text = "Face Target Only",
				Description = "Only parry enemies facing you",
				Default = _F,
				Callback = function(aJ)
					I.GKFaceLockParryOnly = aJ
				end,
			})
			aH:AddToggle("AutoCounter", {
				Text = "Auto Counter",
				Description = "Hits back after a parry",
				Default = _F,
				Callback = function(aJ)
					I.AutoCounter = aJ
				end,
			})
			aH:AddToggle("AutoPunish", {
				Text = "Auto Punish",
				Description = "Punishes nearby GuardBroken or Downed enemies",
				Default = _F,
				Callback = function(aJ)
					I.AutoPunish = aJ
					W("AutoPunish")
					if aJ then
						J.AutoPunish = l.Heartbeat:Connect(function()
							if not I.AutoPunish then
								return
							end
							local aK = Z()
							if not aK then
								return
							end
							local aL = os.clock()
							if aL - R.LastPunishAt < 0.3 then
								return
							end
							for _, aM in _ip(g:GetPlayers()) do
								if aM ~= E and aM.Character then
									local aN = aM.Character:FindFirstChild("HumanoidRootPart")
									local aO = aM.Character:GetAttribute("GuardBroken") == _T
										or aM.Character:GetAttribute("Downed") == _T
									if aN and aO and (aN.Position - aK.Position).Magnitude <= I.ParryRange then
										R.LastPunishAt = aL
										ac()
										break
									end
								end
							end
						end)
					end
				end,
			})
			aH:AddToggle("NoParryCooldown", {
				Text = "No Parry Cooldown",
				Default = _F,
				Callback = function(aJ)
					I.NoParryCooldown = aJ
					W("NoParryCD")
					if aJ then
						J.NoParryCD = l.Heartbeat:Connect(function()
							local aK = X()
							if aK then
								if aK:GetAttribute("ParryAttackLockout") ~= nil then
									aK:SetAttribute("ParryAttackLockout", _F)
								end
								if aK:GetAttribute("BlockAttackLockout") ~= nil then
									aK:SetAttribute("BlockAttackLockout", _F)
								end
							end
						end)
					end
				end,
			})
			aH:AddToggle("NoDodgeCooldown", {
				Text = "No Dodge Cooldown",
				Default = _F,
				Callback = function(aJ)
					I.NoDodgeCooldown = aJ
					W("NoDodgeCD")
					if aJ then
						J.NoDodgeCD = l.Heartbeat:Connect(function()
							local aK = X()
							if aK and aK:GetAttribute("IFRAMECD") ~= nil then
								aK:SetAttribute("IFRAMECD", 0)
							end
						end)
					end
				end,
			})
		end
		do
			local aH = av:AddGroupbox("Combat Protections", "lock")
			aH:AddToggle("AntiGlassesKnockoff", {
				Text = "Keep Glasses On",
				Description = "Prevents GlassesKnockedOff from being set to true",
				Default = _F,
				Callback = function(aI)
					I.AntiGlassesKnockoff = aI
					R.AntiGlassesActive = aI
					W("AntiGlasses")
					if aI then
						ag()
						J.AntiGlasses = l.Heartbeat:Connect(function()
							if not I.AntiGlassesKnockoff then
								return
							end
							if E and E:GetAttribute("GlassesKnockedOff") == _T then
								E:SetAttribute("GlassesKnockedOff", _F)
							end
							local aJ = X()
							if aJ and aJ:GetAttribute("GlassesKnockedOff") == _T then
								aJ:SetAttribute("GlassesKnockedOff", _F)
							end
						end)
					end
				end,
			})
			T = aH:AddLabel("Combo: 0")
			aH:AddToggle("AutoRetreat", {
				Text = "Auto Retreat (Low HP)",
				Description = "Teleports to your saved spot when health drops below threshold",
				Default = _F,
				Callback = function(aI)
					I.AutoRetreat = aI
					W("AutoRetreat")
					if aI then
						J.AutoRetreat = l.Heartbeat:Connect(function()
							if not I.AutoRetreat or not I.RetreatCFrame then
								return
							end
							local aJ = Y()
							local aK = Z()
							if
								aJ
								and aK
								and aJ.MaxHealth > 0
								and (aJ.Health / aJ.MaxHealth) * 100 <= I.RetreatHP
								and aJ.Health > 0
							then
								aK.CFrame = I.RetreatCFrame
							end
						end)
					end
				end,
			})
			aH:AddSlider("RetreatHP", {
				Text = "Retreat Health %",
				Default = 25,
				Min = 5,
				Max = 75,
				Decimals = 0,
				Callback = function(aI)
					I.RetreatHP = _tn(aI) or 25
				end,
			})
			aH:AddButton({
				Text = "Save Retreat Spot",
				Description = "Saves where you're standing",
				Callback = function()
					local aI = Z()
					if aI then
						I.RetreatCFrame = aI.CFrame
						F:Notify({ Title = "Retreat Spot", Description = "Saved current position", Time = 3 })
					end
				end,
			})
		end
		do
			local aH = aw:AddGroupbox("Hair Color", "palette")
			aH:AddToggle("GKHairColor", {
				Text = "Custom Hair Color",
				Description = "Recolors HairColorTexture / hair accessories on your character",
				Default = _F,
				Callback = function(aI)
					I.GKHairColor = aI
					W("GKHairColor")
					if aI then
						ai(_T, I.GKHairColorPick)
						J.GKHairColor = l.Heartbeat:Connect(function()
							if I.GKHairColor then
								ai(_T, I.GKHairColorPick)
							end
						end)
					else
						ai(_F, I.GKHairColorPick)
					end
				end,
			})
			aH:AddColorPicker("GKHairColorPick", {
				Text = "Hair Color",
				Default = I.GKHairColorPick,
				Callback = function(aI)
					if _tf(aI) == "Color3" then
						I.GKHairColorPick = aI
						if I.GKHairColor then
							ai(_T, aI)
						end
					end
				end,
			})
		end
		do
			local aH = ay:AddGroupbox("Area Teleports", "compass")
			aH:AddDropdown("AreaSelect", {
				Text = "Select Area",
				Values = ad(),
				Default = nil,
				Callback = function(aI)
					I.AreaSelect = type(aI) == "string" and aI or ""
				end,
			})
			aH:AddButton({
				Text = "Teleport to Area",
				Callback = function()
					local aI = Q[I.AreaSelect]
					local aJ = Z()
					if aI and aI.Parent and aJ then
						aJ.CFrame = aI.CFrame + _vn(0, 4, 0)
					else
						F:Notify({ Title = "Area Teleport", Description = "Pick an area first", Time = 3 })
					end
				end,
			})
			aH:AddButton({
				Text = "Refresh Areas",
				Callback = function()
					af()
				end,
			})
		end
		do
			local aH = ay:AddGroupbox("Player Teleports", "users")
			aH:AddDropdown("TargetPlayerTP", {
				Text = "Select Player",
				Values = ae(),
				Default = nil,
				Callback = function(aI)
					I.TargetPlayerTP = type(aI) == "string" and aI or ""
				end,
			})
			aH:AddButton({
				Text = "Teleport to Player",
				Callback = function()
					local aI = I.TargetPlayerTP ~= "" and g:FindFirstChild(I.TargetPlayerTP)
					local aJ = aI and aI.Character and aI.Character:FindFirstChild("HumanoidRootPart")
					local aK = Z()
					if aJ and aK then
						aK.CFrame = aJ.CFrame + _vn(0, 3, 0)
					else
						F:Notify({ Title = "Teleport", Description = "Player not in this server or no character", Time = 3 })
					end
				end,
			})
			aH:AddButton({
				Text = "Refresh Players",
				Description = "Lists the players again",
				Callback = function()
					af()
				end,
			})
		end
		do
			local aH = az:AddGroupbox("Halloween & Basketball", "trophy")
			aH:AddToggle("TrickOrTreatFarm", {
				Text = "Trick Or Treat Farm",
				Description = "Teleports to doors/houses with Trick or Treat prompts",
				Default = _F,
				Callback = function(aI)
					I.TrickOrTreatFarm = aI
					if aI then
						_tks(function()
							while I.TrickOrTreatFarm and not F.Unloaded do
								V("TrickOrTreat", function()
									local aJ = Z()
									if not aJ then
										return
									end
									for _, aK in _ip(workspace:GetDescendants()) do
										if not I.TrickOrTreatFarm then
											break
										end
										if aK:IsA("ProximityPrompt") and aK.Enabled then
											local aL = aK.Parent
											local aM = (aL and aL.Name or aK.ObjectText or ""):lower()
											if
												aM:find("door")
												or aM:find("trick")
												or aM:find("treat")
												or aM:find("candy")
												or (aL and aL:GetAttribute("DoorTag") ~= nil)
											then
												local aN = aL:IsA("BasePart") and aL
													or (aL and aL:FindFirstChildWhichIsA("BasePart", _T))
												if aN then
													aJ.CFrame = aN.CFrame + _vn(0, 3, 0)
													_tkw(0.15)
													if type(fireproximityprompt) == "function" then
														_pc(fireproximityprompt, aK)
													end
													_tkw(0.35)
												end
											end
										end
									end
								end)
								_tkw(0.6)
							end
						end)
					else
						F:Notify({ Title = "Halloween", Description = "Candy farm stopped", Time = 2 })
					end
				end,
			})
			aH:AddToggle("BasketballAssist", {
				Text = "Basketball Assist",
				Description = "Auto-releases when basketball shot meter reaches green window",
				Default = _F,
				Callback = function(aI)
					I.BasketballAssist = aI
					W("BasketballAssist")
					if aI then
						J.BasketballAssist = l.Heartbeat:Connect(function()
							if not I.BasketballAssist then
								return
							end
							local aJ = X()
							if not aJ then
								return
							end
							local aK = aJ:FindFirstChild("Basketball") or aJ:FindFirstChildOfClass("Tool")
							if aK and aK.Name:lower():find("basket") then
								local aL = aK:GetAttribute("MeterTiming") or aJ:GetAttribute("MeterTiming")
								if type(aL) == "number" and aL >= 96 then
									D:SendMouseButtonEvent(0, 0, 0, _F, game, 0)
								end
							end
						end)
					end
				end,
			})
		end
		do
			local aH = az:AddGroupbox("Chess Assistant", "cpu")
			U = aH:AddLabel("Chess: Idle")
			aH:AddToggle("ChessShowBestMove", {
				Text = "Chess Board Monitor",
				Description = "Tracks active ChessEvent board state while seated",
				Default = _F,
				Callback = function(aI)
					I.ChessShowBestMove = aI
					W("ChessMonitor")
					if not aI then
						if U then
							U:SetText("Chess: Idle")
						end
						return
					end
					local aJ = j:FindFirstChild("ChessEvent", _T)
					if not aJ then
						if U then
							U:SetText("Chess: ChessEvent missing")
						end
						return
					end
					if U then
						U:SetText("Chess: Watching ChessEvent")
					end
					if aJ:IsA("RemoteEvent") then
						J.ChessMonitor = aJ.OnClientEvent:Connect(function(...)
							if not I.ChessShowBestMove then
								return
							end
							local a1, a2 = _sl(1, ...)
							local aK = type(a1) == "table" and (a1.fen or a1.turn or a1.action) or _ts(a1)
							if U then
								U:SetText("Chess: " .. _ts(aK) .. (a2 and (" / " .. _ts(a2)) or ""))
							end
						end)
					end
				end,
			})
		end
		do
			local aH = aB:AddGroupbox("Movement & Physics", "wind")
			aH:AddToggle("Speedhack", {
				Text = "Speedhack",
				Default = _F,
				Callback = function(aI)
					I.Speedhack = aI
					W("Speedhack")
					local aJ = Y()
					if aI then
						if aJ and R.WalkSpeed == nil then
							R.WalkSpeed = aJ.WalkSpeed
						end
						J.Speedhack = l.Heartbeat:Connect(function()
							local h = Y()
							if h and I.Speedhack then
								h.WalkSpeed = I.SpeedhackValue
							end
						end)
					else
						if aJ then
							aJ.WalkSpeed = R.WalkSpeed or 16
						end
						R.WalkSpeed = nil
					end
				end,
			})
			aH:AddSlider("SpeedhackValue", {
				Text = "WalkSpeed",
				Default = 28,
				Min = 16,
				Max = 150,
				Decimals = 0,
				Callback = function(aI)
					I.SpeedhackValue = _tn(aI) or 28
				end,
			})
			aH:AddToggle("GKInfJump", {
				Text = "Infinite Jump",
				Description = "Jump again the instant you land",
				Default = _F,
				Callback = function(aI)
					I.GKInfJump = aI
					W("GKInfJump")
					if aI then
						J.GKInfJump = u.JumpRequest:Connect(function()
							if not I.GKInfJump then
								return
							end
							local aJ = Z()
							if aJ then
								aJ.AssemblyLinearVelocity =
									_vn(aJ.AssemblyLinearVelocity.X, I.GKJumpHeight, aJ.AssemblyLinearVelocity.Z)
							end
						end)
					end
				end,
			})
			aH:AddSlider("GKJumpHeight", {
				Text = "Jump Height",
				Description = "How high you jump",
				Default = 55,
				Min = 30,
				Max = 200,
				Decimals = 0,
				Callback = function(aI)
					I.GKJumpHeight = _tn(aI) or 55
				end,
			})
			aH:AddToggle("IgnoreJumpLock", {
				Text = "Ignore Jump Lock",
				Default = _F,
				Callback = function(aI)
					I.IgnoreJumpLock = aI
					W("IgnoreJumpLock")
					if aI then
						J.IgnoreJumpLock = l.Heartbeat:Connect(function()
							local aJ = Y()
							if aJ and I.IgnoreJumpLock then
								aJ:SetStateEnabled(Enum.HumanoidStateType.Jumping, _T)
							end
						end)
					end
				end,
			})
			local aI = aH:AddToggle("GKNoclip", {
				Text = "Noclip",
				Default = _F,
				Callback = function(aJ)
					I.GKNoclip = aJ
					W("GKNoclip")
					if aJ then
						J.GKNoclip = l.Stepped:Connect(function()
							local aK = X()
							if not aK or not I.GKNoclip then
								return
							end
							for _, aL in _ip(aK:GetDescendants()) do
								if aL:IsA("BasePart") then
									if M[aL] == nil then
										M[aL] = aL.CanCollide
									end
									aL.CanCollide = _F
								end
							end
						end)
					else
						aj()
					end
				end,
			})
			F:BindKeybind(aI, { Mode = "Toggle" })
			local aJ = aH:AddToggle("Fly", {
				Text = "Fly",
				Default = _F,
				Callback = function(aK)
					I.Fly = aK
					W("Fly")
					al()
					if aK then
						local aL = Z()
						local aM = Y()
						if not aL or not aM then
							return
						end
						aM.PlatformStand = _T
						local bv = _iw("BodyVelocity")
						bv.MaxForce = _vn(1e6, 1e6, 1e6)
						bv.Velocity = _V3.zero
						bv.Parent = aL
						local bg = _iw("BodyGyro")
						bg.MaxTorque = _vn(1e6, 1e6, 1e6)
						bg.P = 90000
						bg.CFrame = aL.CFrame
						bg.Parent = aL
						R.FlyBV = bv
						R.FlyBG = bg
						J.Fly = l.RenderStepped:Connect(function()
							if not I.Fly then
								return
							end
							local r = Z()
							local aN = workspace.CurrentCamera
							if not r or not aN or not bv.Parent or not bg.Parent then
								al()
								return
							end
							local aO = _V3.zero
							if u:IsKeyDown(Enum.KeyCode.W) then
								aO += aN.CFrame.LookVector
							end
							if u:IsKeyDown(Enum.KeyCode.S) then
								aO -= aN.CFrame.LookVector
							end
							if u:IsKeyDown(Enum.KeyCode.D) then
								aO += aN.CFrame.RightVector
							end
							if u:IsKeyDown(Enum.KeyCode.A) then
								aO -= aN.CFrame.RightVector
							end
							if u:IsKeyDown(Enum.KeyCode.Space) then
								aO += _vn(0, 1, 0)
							end
							if u:IsKeyDown(Enum.KeyCode.LeftControl) then
								aO -= _vn(0, 1, 0)
							end
							if aO.Magnitude > 0 then
								aO = aO.Unit
							end
							bv.Velocity = aO * I.FlySpeed
							bg.CFrame = aN.CFrame
						end)
					end
				end,
			})
			F:BindKeybind(aJ, { Mode = "Toggle" })
			aH:AddSlider("FlySpeed", {
				Text = "Fly Speed",
				Default = 65,
				Min = 16,
				Max = 250,
				Decimals = 0,
				Callback = function(aK)
					I.FlySpeed = _tn(aK) or 65
				end,
			})
		end
		do
			local aH = aB:AddGroupbox("Survivability", "heart-pulse")
			aH:AddToggle("GKAntiVoid", {
				Text = "Anti Void",
				Description = "Teleports back to last safe ground position if you fall into the void",
				Default = _F,
				Callback = function(aI)
					I.GKAntiVoid = aI
					W("GKAntiVoid")
					if aI then
						J.GKAntiVoid = l.Heartbeat:Connect(function()
							if not I.GKAntiVoid then
								return
							end
							local aJ = Z()
							local aK = Y()
							if not aJ or not aK then
								return
							end
							if aJ.Position.Y < -80 and R.LastSafeCFrame then
								aJ.CFrame = R.LastSafeCFrame
								aJ.AssemblyLinearVelocity = _V3.zero
							elseif aK.FloorMaterial ~= Enum.Material.Air and aJ.Position.Y > -20 then
								R.LastSafeCFrame = aJ.CFrame
							end
						end)
					end
				end,
			})
			aH:AddToggle("InstantRespawn", {
				Text = "Instant Respawn",
				Description = "Respawns you the moment you die",
				Default = _F,
				Callback = function(aI)
					I.InstantRespawn = aI
					W("InstantRespawn")
					if aI then
						J.InstantRespawn = l.Heartbeat:Connect(function()
							if not I.InstantRespawn then
								return
							end
							local aJ = Y()
							if aJ and aJ.Health <= 0 then
								local aK = j:FindFirstChild("SpawnRequest", _T) or j:FindFirstChild("Respawn", _T)
								if aK and aK:IsA("RemoteEvent") then
									V("InstantRespawn", aK.FireServer, aK)
								end
							end
						end)
					end
				end,
			})
			aH:AddToggle("GKAntiFling", {
				Text = "Anti Fling",
				Default = _F,
				Callback = function(aI)
					I.GKAntiFling = aI
					W("GKAntiFling")
					if aI then
						J.GKAntiFling = l.Heartbeat:Connect(function()
							if not I.GKAntiFling then
								return
							end
							for _, aJ in _ip(g:GetPlayers()) do
								if aJ ~= E and aJ.Character then
									for _, aK in _ip(aJ.Character:GetDescendants()) do
										if aK:IsA("BasePart") then
											aK.CanCollide = _F
										end
									end
								end
							end
						end)
					end
				end,
			})
		end
		do
			local aH = aD:AddGroupbox("Player ESP", "eye")
			aH:AddToggle("PlayerESPEnabled", {
				Text = "Player ESP",
				Default = _F,
				Callback = function(aI)
					I.PlayerESPEnabled = aI
					W("ESPLoop")
					if aI then
						ao()
						J.ESPLoop = l.Heartbeat:Connect(function()
							V("ESP:Update", ao)
						end)
					else
						an()
					end
				end,
			})
			aH:AddColorPicker("HighlightColor", {
				Text = "Highlight Color",
				Default = I.HighlightColor,
				Callback = function(aI)
					if _tf(aI) == "Color3" then
						I.HighlightColor = aI
					end
				end,
			})
			aH:AddToggle("LocalPlayerESP", {
				Text = "Local Player ESP",
				Default = _F,
				Callback = function(aI)
					I.LocalPlayerESP = aI
				end,
			})
			aH:AddToggle("ShowStyleESP", {
				Text = "Show Style",
				Description = "Displays each player's fighting Style",
				Default = _T,
				Callback = function(aI)
					I.ShowStyleESP = aI
				end,
			})
			aH:AddDropdown("ESPTargetPlayer", {
				Text = "Target Player",
				Values = ae(),
				Default = nil,
				Callback = function(aI)
					I.ESPTargetPlayer = type(aI) == "string" and aI or ""
				end,
			})
			aH:AddToggle("ESPTargetOnly", {
				Text = "Only Show Selected Target",
				Description = "Only show ESP on this player",
				Default = _F,
				Callback = function(aI)
					I.ESPTargetOnly = aI
				end,
			})
		end
		do
			local aH = aE:AddGroupbox("Camera & GFX", "sun")
			local aI = aH:AddToggle("GKFreecam", {
				Text = "Freecam",
				Default = _F,
				Callback = function(aJ)
					I.GKFreecam = aJ
					W("GKFreecam")
					local aK = workspace.CurrentCamera
					local aL = Y()
					if aJ and aK then
						R.CameraType = aK.CameraType
						R.CameraSubject = aK.CameraSubject
						R.FreeCamCFrame = aK.CFrame
						if aL then
							aL.WalkSpeed = 0
						end
						aK.CameraType = Enum.CameraType.Scriptable
						J.GKFreecam = l.RenderStepped:Connect(function(dt)
							if not I.GKFreecam then
								return
							end
							local c = workspace.CurrentCamera
							if not c then
								return
							end
							local cf = R.FreeCamCFrame or c.CFrame
							local aM = _V3.zero
							local aN = 60 * I.GKFreecamSens
							if u:IsKeyDown(Enum.KeyCode.W) then
								aM += cf.LookVector
							end
							if u:IsKeyDown(Enum.KeyCode.S) then
								aM -= cf.LookVector
							end
							if u:IsKeyDown(Enum.KeyCode.D) then
								aM += cf.RightVector
							end
							if u:IsKeyDown(Enum.KeyCode.A) then
								aM -= cf.RightVector
							end
							if u:IsKeyDown(Enum.KeyCode.Space) then
								aM += _vn(0, 1, 0)
							end
							if u:IsKeyDown(Enum.KeyCode.LeftControl) then
								aM -= _vn(0, 1, 0)
							end
							if aM.Magnitude > 0 then
								cf = cf + aM.Unit * aN * dt
							end
							R.FreeCamCFrame = cf
							c.CFrame = cf
						end)
					else
						if aK then
							aK.CameraType = R.CameraType or Enum.CameraType.Custom
							if R.CameraSubject then
								aK.CameraSubject = R.CameraSubject
							elseif aL then
								aK.CameraSubject = aL
							end
						end
						if aL and not I.Speedhack then
							aL.WalkSpeed = R.WalkSpeed or 16
						end
						R.FreeCamCFrame = nil
					end
				end,
			})
			F:BindKeybind(aI, { Mode = "Toggle" })
			aH:AddSlider("GKFreecamSens", {
				Text = "Freecam Speed Multiplier",
				Default = 0.5,
				Min = 0.1,
				Max = 3.0,
				Decimals = 1,
				Callback = function(aJ)
					I.GKFreecamSens = _tn(aJ) or 0.5
				end,
			})
			aH:AddToggle("FOVToggle", {
				Text = "Custom FOV",
				Default = _F,
				Callback = function(aJ)
					I.FOVToggle = aJ
					W("GKFov")
					local aK = workspace.CurrentCamera
					if aJ then
						if aK and R.FOV == nil then
							R.FOV = aK.FieldOfView
						end
						J.GKFov = l.RenderStepped:Connect(function()
							local c = workspace.CurrentCamera
							if c and I.FOVToggle then
								c.FieldOfView = I.GKFovValue
							end
						end)
					else
						if aK then
							aK.FieldOfView = R.FOV or 70
						end
						R.FOV = nil
					end
				end,
			})
			aH:AddSlider("GKFovValue", {
				Text = "FOV Value",
				Default = 75,
				Min = 40,
				Max = 120,
				Decimals = 0,
				Callback = function(aJ)
					I.GKFovValue = _tn(aJ) or 75
				end,
			})
			aH:AddToggle("BrightnessToggle", {
				Text = "Custom Brightness",
				Default = _F,
				Callback = function(aJ)
					I.BrightnessToggle = aJ
					if aJ then
						if R.Brightness == nil then
							R.Brightness = z.Brightness
						end
						z.Brightness = I.GKBrightness
					elseif R.Brightness ~= nil then
						z.Brightness = R.Brightness
						R.Brightness = nil
					end
				end,
			})
			aH:AddSlider("GKBrightness", {
				Text = "Brightness",
				Default = 2,
				Min = 0,
				Max = 8,
				Decimals = 1,
				Callback = function(aJ)
					I.GKBrightness = _tn(aJ) or 2
					if I.BrightnessToggle then
						z.Brightness = I.GKBrightness
					end
				end,
			})
			aH:AddToggle("GKLowGFX", {
				Text = "Low GFX",
				Description = "Smooths world materials and disables shadows for higher FPS",
				Default = _F,
				Callback = function(aJ)
					I.GKLowGFX = aJ
					if aJ then
						if R.GlobalShadows == nil then
							R.GlobalShadows = z.GlobalShadows
						end
						z.GlobalShadows = _F
						for _, aK in _ip(workspace:GetDescendants()) do
							if aK:IsA("BasePart") then
								if N[aK] == nil then
									N[aK] = aK.Material
								end
								aK.Material = Enum.Material.SmoothPlastic
							end
						end
					else
						ak()
					end
				end,
			})
		end
		do
			local aH = aG:AddGroupbox("Safety & Server", "shield")
			aH:AddToggle("AntiKick", {
				Text = "Anti Kick",
				Default = _F,
				Callback = function(aI)
					I.AntiKick = aI
					R.AntiKickActive = aI
					if aI then
						ag()
					end
				end,
			})
			aH:AddToggle("GKAntiAfk", {
				Text = "Anti AFK",
				Default = _F,
				Callback = function(aI)
					I.GKAntiAfk = aI
					W("GKAntiAfk")
					if aI and E and E.Idled then
						J.GKAntiAfk = E.Idled:Connect(function()
							V("GKAntiAfk", function()
								C:CaptureController()
								C:ClickButton2(_v2(0, 0))
							end)
						end)
					end
				end,
			})
			aH:AddToggle("NearbyAlert", {
				Text = "Nearby Player Alert",
				Default = _F,
				Callback = function(aI)
					I.NearbyAlert = aI
					W("NearbyAlert")
					table.clear(P)
					if aI then
						J.NearbyAlert = l.Heartbeat:Connect(function()
							local aJ = Z()
							if not aJ or not I.NearbyAlert then
								return
							end
							local aK = os.clock()
							for _, aL in _ip(g:GetPlayers()) do
								if aL ~= E then
									local aM = aL.Character and aL.Character:FindFirstChild("HumanoidRootPart")
									if aM then
										local d = (aM.Position - aJ.Position).Magnitude
										if d <= I.GKNearbyRange and (aK - (P[aL] or 0)) > 10 then
											P[aL] = aK
											F:Notify({
												Title = "Nearby Player",
												Description = _sf("%s is %d studs away", aL.Name, _mf(d)),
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
			aH:AddSlider("GKNearbyRange", {
				Text = "Nearby Range",
				Default = 60,
				Min = 10,
				Max = 300,
				Decimals = 0,
				Callback = function(aI)
					I.GKNearbyRange = _tn(aI) or 60
				end,
			})
			aH:AddDropdown("HopTo", {
				Text = "Hop Mode",
				Values = { "Random", "Lowest Ping", "Smallest" },
				Default = "Random",
				Callback = function(aI)
					if type(aI) == "string" then
						I.HopTo = aI
					end
				end,
			})
			aH:AddButton({
				Text = "Server Hop",
				Callback = function()
					ar(I.HopTo)
				end,
			})
			aH:AddButton({
				Text = "Rejoin Server",
				Description = "Rejoins this server",
				Callback = function()
					V("Rejoin", function()
						A:TeleportToPlaceInstance(game.PlaceId, game.JobId, E)
					end)
				end,
			})
		end
		do
			local aH = aG:AddGroupbox("Webhook", "send")
			aH:AddInput("WebhookURL", {
				Text = "Webhook URL",
				Placeholder = "https://discord.com/api/webhooks/...",
				Default = "",
				Callback = function(aI)
					I.WebhookURL = _ts(aI or "")
				end,
			})
			aH:AddToggle("JoinLeaveLogger", {
				Text = "Join / Leave Logger",
				Default = _F,
				Callback = function(aI)
					I.JoinLeaveLogger = aI
				end,
			})
			aH:AddSlider("SessionReportEvery", {
				Text = "Session Report Every (min)",
				Default = 15,
				Min = 1,
				Max = 120,
				Decimals = 0,
				Callback = function(aI)
					I.SessionReportEvery = _tn(aI) or 15
				end,
			})
			aH:AddToggle("SessionReportEnabled", {
				Text = "Session Report",
				Default = _F,
				Callback = function(aI)
					I.SessionReportEnabled = aI
					if aI then
						_tks(function()
							while I.SessionReportEnabled and not F.Unloaded do
								_tkw(_mx(60, I.SessionReportEvery * 60))
								if I.SessionReportEnabled and not F.Unloaded then
									local aJ = _mf((os.clock() - R.SessionStart) / 60)
									ah(
										"Gakuran Session Report",
										_sf("Uptime: %dm | Players: %d/%d", aJ, #g:GetPlayers(), g.MaxPlayers)
									)
								end
							end
						end)
					end
				end,
			})
		end
		J.ComboWatcher = l.Heartbeat:Connect(function()
			if T then
				local aH = X()
				local aI = (aH and _tn(aH:GetAttribute("Combo"))) or (E and _tn(E:GetAttribute("Combo"))) or 0
				T:SetText("Combo: " .. _ts(_mf(_mc(aI, 0, 999))))
			end
		end)
		J.PlayerAdded = g.PlayerAdded:Connect(function(aH)
			af()
			if I.JoinLeaveLogger then
				ah("Player Joined", aH.Name .. " joined the server")
			end
		end)
		J.PlayerRemoving = g.PlayerRemoving:Connect(function(aH)
			am(aH)
			af()
			if I.JoinLeaveLogger then
				ah("Player Left", aH.Name .. " left the server")
			end
		end)
		F:OnUnload(function()
			for k, v in _pr(I) do
				if type(v) == "boolean" then
					I[k] = _F
				end
			end
			R.AntiKickActive = _F
			R.AntiGlassesActive = _F
			for aH in _pr(J) do
				W(aH)
			end
			al()
			aj()
			ak()
			ai(_F, I.GKHairColorPick)
			an()
			local aH = Y()
			if aH then
				aH.WalkSpeed = R.WalkSpeed or 16
			end
			local aI = workspace.CurrentCamera
			if aI then
				if R.FOV ~= nil then
					aI.FieldOfView = R.FOV
				end
				if R.CameraType then
					aI.CameraType = R.CameraType
				end
				if R.CameraSubject then
					aI.CameraSubject = R.CameraSubject
				end
			end
			if R.Brightness ~= nil then
				z.Brightness = R.Brightness
			end
		end)
		local S =
			{ Unloaded = _F, Connections = J, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = I }
		local function aH(aI, aJ)
			if type(I) == "table" and I[aI] ~= nil then
				return I[aI]
			end
			local aK = F and F.Flags or {}
			if aK[aI] ~= nil then
				return aK[aI]
			end
			local aL = F and F.Options and F.Options[aI]
			if type(aL) == "table" and aL.Value ~= nil then
				return aL.Value
			end
			return aJ
		end
		local aI = {
			CLEAN_SLUG = G,
			Library = F,
			Window = at,
			Tabs = as,
			S = S,
			safeCall = V,
			getFlag = aH,
			Players = g,
			ReplicatedStorage = j,
			RunService = l,
			UserInputService = u,
			Lighting = z,
			TeleportService = A,
			HttpService = B,
			VirtualUser = C,
			VirtualInputManager = D,
			LocalPlayer = E,
			State = I,
			Connections = J,
			WarnedTags = K,
			ESPObjects = L,
			NoclipCache = M,
			LowGFXCache = N,
			HairColorCache = O,
			NearbyNotified = P,
			AreaPartMap = Q,
			SavedOriginals = R,
			ComboLabelRef = T,
			ChessLabelRef = U,
			clearConnection = W,
			getCharacter = X,
			getHumanoid = Y,
			getRoot = Z,
			findCombatRemote = aa,
			fireBlockRemote = ab,
			fireAttackInput = ac,
			getAreaNames = ad,
			getPlayerNames = ae,
			refreshDropdowns = af,
			installNamecallHook = ag,
			sendWebhook = ah,
			applyHairColor = ai,
			restoreNoclip = aj,
			restoreLowGFX = ak,
			clearFlyInstances = al,
			destroyESPForPlayer = am,
			clearAllESP = an,
			updateESP = ao,
			isEnemyFacingMe = ap,
			isCharacterAttacking = aq,
			performServerHop = ar,
			CombatCategory = au,
			ParryTab = av,
			StyleTab = aw,
			WorldCategory = ax,
			TeleportTab = ay,
			ActivityTab = az,
			CharCategory = aA,
			MovementTab = aB,
			VisualsCategory = aC,
			ESPTab = aD,
			CameraTab = aE,
			MiscCategory = aF,
			UtilityTab = aG,
		}
		do
			local aJ = (function()
				return function(aK)
					assert(type(aK) == "table", "[Gakuran:01] ctx table required")
					local S = aK.S or {}
					local aL = aK.Library
					local aM = aK.Window
					local aN = aK.Tabs or {}
					local aO = aK.State or (S and S.State) or {}
					local aP = aK.Connections or (S and S.Connections) or {}
					local aQ = aK.WarnedTags or {}
					local aR = aK.SavedOriginals or {}
					local aS = aK.HairColorCache or {}
					local aT = aK.AreaPartMap or {}
					local aU = aK.CLEAN_SLUG or "Gakuran"
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					S.State = aO
					S.Connections = aP
					local aV = aK.safeCall
						or function(aW, fn, ...)
							local ok, aX = _pc(fn, ...)
							if not ok and not aQ[aW] then
								aQ[aW] = _T
								warn("[KatalystHub:" .. _ts(aU) .. "] " .. _ts(aW) .. ": " .. _ts(aX))
							end
							return ok, aX
						end
					local aW = aK.getFlag
						or function(aX, aY)
							if type(aO) == "table" and aO[aX] ~= nil then
								return aO[aX]
							end
							if aL and type(aL.Flags) == "table" and aL.Flags[aX] ~= nil then
								return aL.Flags[aX]
							end
							if
								aL
								and type(aL.Options) == "table"
								and type(aL.Options[aX]) == "table"
								and aL.Options[aX].Value ~= nil
							then
								return aL.Options[aX].Value
							end
							if
								aL
								and type(aL.Toggles) == "table"
								and type(aL.Toggles[aX]) == "table"
								and aL.Toggles[aX].Value ~= nil
							then
								return aL.Toggles[aX].Value
							end
							return aY
						end
					local aX = aK.RemotesExt or {}
					local aY = aK.HooksExt or {}
					local aZ = aK.CombatExt or {}
					aK.RemotesExt = aX
					aK.HooksExt = aY
					aK.CombatExt = aZ
					local function a0(a3)
						local a4 = _rg(_G, a3)
						if a4 ~= nil then
							return a4
						end
						local a5 = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
						if type(a5) == "function" then
							local ok, a6 = _pc(a5)
							if ok and type(a6) == "table" then
								local gv = _rg(a6, a3)
								if gv ~= nil then
									return gv
								end
							end
						end
						return nil
					end
					local function a3(a4)
						local cr = a0("cloneref")
						if type(cr) == "function" and _tf(a4) == "Instance" then
							local ok, a5 = _pc(cr, a4)
							if ok and a5 ~= nil then
								return a5
							end
						end
						return a4
					end
					local function a4(a5)
						if not game or type(game.GetService) ~= "function" then
							return nil
						end
						local ok, a6 = _pc(game.GetService, game, a5)
						if ok and a6 ~= nil then
							return a3(a6)
						end
						return nil
					end
					local a5 = aK.Players or a4("Players")
					local a6 = aK.ReplicatedStorage or a4("ReplicatedStorage")
					local a7 = aK.RunService or a4("RunService")
					local a8 = aK.UserInputService or a4("UserInputService")
					local a9 = aK.TweenService or a4("TweenService")
					local a_ = aK.TeleportService or a4("TeleportService")
					local ba = aK.HttpService or a4("HttpService")
					local bc = aK.VirtualUser or a4("VirtualUser")
					local bd = aK.VirtualInputManager or a4("VirtualInputManager")
					local be = a4("GuiService")
					local bf = a4("CoreGui")
					local bh = a4("LogService")
					local bi = a4("Stats")
					local bj = a4("Workspace") or workspace
					local bk = aK.LocalPlayer or (a5 and a5.LocalPlayer) or nil
					local bl = {}
					local function bm(bn, bo)
						if not bo then
							return nil
						end
						if type(bn) == "string" and #bn > 0 then
							local bp = aP[bn]
							if bp and bp ~= bo then
								_pc(function()
									bp:Disconnect()
								end)
							end
							aP[bn] = bo
						end
						_tin(bl, bo)
						return bo
					end
					local function bn(bo)
						local bp = aP[bo]
						if bp then
							if
								_tf(bp) == "RBXScriptConnection" or (
									type(bp) == "table" and type(bp.Disconnect) == "function"
								)
							then
								_pc(function()
									bp:Disconnect()
								end)
							end
							aP[bo] = nil
						end
					end
					local function bo(bp)
						if not aL then
							return _F
						end
						if type(aL.Options) == "table" and aL.Options[bp] ~= nil then
							return _F
						end
						if type(aL.Toggles) == "table" and aL.Toggles[bp] ~= nil then
							return _F
						end
						return _T
					end
					local function bp(bq, br, bs, bt)
						if aL and type(aL.Notify) == "function" then
							_pc(function()
								aL:Notify({ Title = _ts(bq or aU), Description = _ts(br or ""), Time = _tn(bs) or 3, Type = bt })
							end)
						end
					end
					local function bq()
						local br = a0("tick")
						if type(br) == "function" then
							local ok, t = _pc(br)
							if ok and type(t) == "number" then
								return t
							end
						end
						return os.clock()
					end
					do
						local br = {
							GKParryPriority = "Smart",
							GKParryFacing = "Normal",
							GKParryPauseM1 = _T,
							GKPerfectTiming = _T,
							GKParryEvasiveMode = "On Cooldown",
							GKParryEvasiveDir = "Smart",
							GKParryWhitelist = "",
							GKPunishMethod = "Smart",
							GKNoRagdoll = _F,
							GKNoStun = _F,
							GKNoSlow = _F,
							GKAutoRhythm = _F,
							InfiniteStamina = _F,
							GKReroll = _F,
							GKRerollName = "Style",
							GKRerollTarget = "Hakari",
							GKRerollDelay = 0.45,
							GKSpinbot = _F,
							GKSpinSpeed = 720,
							RemoteSpyEnabled = _F,
							GKAnimSpeed = _F,
							GKAnimSpeedValue = 1.0,
						}
						for k, v in _pr(br) do
							if aO[k] == nil then
								aO[k] = v
							end
						end
					end
					local br = {}
					local bs = {}
					local bt = {}
					local bu = {}
					local bw = {}
					do
						local bx = {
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
							"getconnections",
							"get" .. "up" .. "values",
							"set" .. "up" .. "value",
							"getconstants",
							"setconstant",
							"getrenv",
							"getgenv",
							"getcallingscript",
							"cloneref",
							"gethui",
							"fireproximityprompt",
							"firetouchinterest",
							"fireclickdetector",
							"readfile",
							"writefile",
							"isfile",
							"isfolder",
							"makefolder",
							"delfile",
							"listfiles",
							"getcustomasset",
							"loadstring",
							"request",
							"http_request",
							"setclipboard",
							"toclipboard",
							"getclipboard",
							"queue_on_teleport",
							"identifyexecutor",
							"getexecutorname",
							"setfpscap",
							"Drawing",
						}
						for _, by in _ip(bx) do
							br[by] = a0(by)
						end
						if type(br.request) ~= "function" and type(br.http_request) == "function" then
							br.request = br.http_request
						end
						if type(br.request) ~= "function" then
							local by = a0("syn")
							if type(by) == "table" and type(_rg(by, "request")) == "function" then
								br.request = _rg(by, "request")
							end
						end
						if type(br.request) ~= "function" then
							local by = a0("http")
							if type(by) == "table" and type(_rg(by, "request")) == "function" then
								br.request = _rg(by, "request")
							end
						end
						if type(br.setclipboard) ~= "function" and type(br.toclipboard) == "function" then
							br.setclipboard = br.toclipboard
						end
						if type(br.hookfunction) ~= "function" and type(br.replaceclosure) == "function" then
							br.hookfunction = br.replaceclosure
						end
						if type(br.queue_on_teleport) ~= "function" then
							local by = a0("syn")
							if type(by) == "table" and type(_rg(by, "queue_on_teleport")) == "function" then
								br.queue_on_teleport = _rg(by, "queue_on_teleport")
							end
						end
						function br.Resolve(by)
							if br[by] ~= nil then
								return br[by]
							end
							local bz = a0(by)
							br[by] = bz
							return bz
						end
						function br.GetExecutorName()
							if type(br.identifyexecutor) == "function" then
								local ok, by, bz = _pc(br.identifyexecutor)
								if ok and type(by) == "string" and #by > 0 then
									if type(bz) == "string" and #bz > 0 then
										return by .. " " .. bz
									end
									return by
								end
							end
							if type(br.getexecutorname) == "function" then
								local ok, by = _pc(br.getexecutorname)
								if ok and type(by) == "string" and #by > 0 then
									return by
								end
							end
							return "Unknown executor"
						end
						function br.SafeIsFolder(by)
							local fn = br.Resolve("isfolder")
							if type(fn) ~= "function" then
								return _F
							end
							local ok, bz = _pc(fn, by)
							return ok and bz == _T
						end
						function br.SafeMakeFolder(by)
							local fn = br.Resolve("makefolder")
							if type(fn) ~= "function" then
								return _F
							end
							if br.SafeIsFolder(by) then
								return _T
							end
							local ok = _pc(fn, by)
							return ok
						end
						function br.EnsureFolderTree(by)
							local bz = ""
							for bA in _ts(by or ""):gmatch("[^/\\]+") do
								if bz == "" then
									bz = bA
								else
									bz = bz .. "/" .. bA
								end
								br.SafeMakeFolder(bz)
							end
						end
						function br.SafeIsFile(by)
							local fn = br.Resolve("isfile")
							if type(fn) ~= "function" then
								return _F
							end
							local ok, bz = _pc(fn, by)
							return ok and bz == _T
						end
						function br.SafeReadFile(by)
							local fn = br.Resolve("readfile")
							if type(fn) ~= "function" or not br.SafeIsFile(by) then
								return nil
							end
							local ok, bz = _pc(fn, by)
							if ok and type(bz) == "string" then
								return bz
							end
							return nil
						end
						function br.SafeWriteFile(by, bz)
							local fn = br.Resolve("writefile")
							if type(fn) ~= "function" then
								return _F
							end
							local ok = _pc(fn, by, _ts(bz))
							return ok
						end
						function br.SafeHttpRequest(by)
							local bz = br.Resolve("request")
							if type(bz) ~= "function" then
								return _F, "no executor HTTP request function"
							end
							return _pc(bz, by)
						end
						function br.SafeSetClipboard(by)
							local fn = br.Resolve("setclipboard")
							if type(fn) ~= "function" then
								return _F
							end
							return (_pc(fn, _ts(by)))
						end
						function br.GetSafeGuiParent()
							local by = br.Resolve("gethui")
							if type(by) == "function" then
								local ok, bz = _pc(by)
								if ok and _tf(bz) == "Instance" then
									return bz
								end
							end
							if bf then
								return bf
							end
							if bk then
								local ok, pg = _pc(function()
									return bk:FindFirstChildOfClass("PlayerGui")
								end)
								if ok and pg then
									return pg
								end
							end
							return nil
						end
						bs.__index = bs
						function bs.new()
							return _sm({ jobs = {} }, bs)
						end
						local function by(bz)
							local t = _tf(bz)
							if t == "RBXScriptConnection" then
								_pc(function()
									bz:Disconnect()
								end)
							elseif t == "Instance" then
								_pc(function()
									bz:Destroy()
								end)
							elseif t == "thread" then
								if coroutine.status(bz) ~= "dead" then
									_pc(task.cancel, bz)
								end
							elseif t == "function" then
								local ok, bA = _pc(bz)
								if not ok then
									warn("[Katalyst] cleanup failed: " .. _ts(bA))
								end
							elseif t == "table" then
								if type(bz.Destroy) == "function" then
									_pc(bz.Destroy, bz)
								elseif type(bz.Disconnect) == "function" then
									_pc(bz.Disconnect, bz)
								elseif type(bz.Cancel) == "function" then
									_pc(bz.Cancel, bz)
								end
							end
						end
						function bs:Give(bz, bA)
							if bz == nil then
								return nil
							end
							if bA ~= nil then
								self:Drop(bA)
								self.jobs[bA] = bz
								return bz
							end
							_tin(self.jobs, bz)
							return bz
						end
						function bs:Drop(bz)
							local bA = self.jobs[bz]
							if bA ~= nil then
								self.jobs[bz] = nil
								by(bA)
							end
						end
						function bs:Has(bz)
							return self.jobs[bz] ~= nil
						end
						function bs:Clean()
							local bz = self.jobs
							self.jobs = {}
							for _, bA in _pr(bz) do
								by(bA)
							end
						end
						bs.Destroy = bs.Clean
						bt.jobs = {}
						function bt.every(bz, bA, fn)
							if type(bz) ~= "string" or type(fn) ~= "function" then
								return
							end
							local bB = _mx(_tn(bA) or 0.1, 0)
							bt.jobs[bz] = { every = bB, due = os.clock(), busy = _F, warned = _F, fn = fn }
						end
						function bt.stop(bz)
							bt.jobs[bz] = nil
						end
						function bt.clear()
							table.clear(bt.jobs)
						end
						function bt.step(dt)
							local bz = os.clock()
							for bA, bB in _pr(bt.jobs) do
								if bB.due <= bz and not bB.busy then
									bB.due = bz + bB.every
									bB.busy = _T
									local ok, bC = _pc(bB.fn, dt)
									bB.busy = _F
									if not ok and not bB.warned then
										bB.warned = _T
										warn("[KatalystHub:Sched] " .. _ts(bA) .. ": " .. _ts(bC))
									end
								end
							end
						end
						function bu.char(bz)
							local bA = bz or bk
							if not bA or _tf(bA) ~= "Instance" then
								return nil
							end
							local ok, ch = _pc(function()
								return bA.Character
							end)
							if ok and _tf(ch) == "Instance" then
								return ch
							end
							return nil
						end
						function bu.hum(bz)
							local ch = bu.char(bz)
							if not ch or type(ch.FindFirstChildOfClass) ~= "function" then
								return nil
							end
							return ch:FindFirstChildOfClass("Humanoid")
						end
						function bu.root(bz)
							local ch = bu.char(bz)
							if not ch or type(ch.FindFirstChild) ~= "function" then
								return nil
							end
							return ch:FindFirstChild("HumanoidRootPart") or ch.PrimaryPart
						end
						function bu.alive(bz)
							local h = bu.hum(bz)
							if h and h.Health > 0 then
								return bu.root(bz) ~= nil
							end
							return _F
						end
						function bu.pos(bz)
							local r = bu.root(bz)
							return r and r.Position or nil
						end
						function bu.hpPercent(bz)
							local h = bu.hum(bz)
							if not h or h.MaxHealth <= 0 then
								return 0
							end
							return (h.Health / h.MaxHealth) * 100
						end
						function bu.posOf(bz)
							local t = _tf(bz)
							if t == "Vector3" then
								return bz
							elseif t == "CFrame" then
								return bz.Position
							elseif t == "Instance" then
								if bz:IsA("BasePart") then
									return bz.Position
								elseif bz:IsA("Attachment") then
									return bz.WorldPosition
								elseif bz:IsA("Model") then
									local bA = bz:FindFirstChild("HumanoidRootPart") or bz.PrimaryPart
									if bA and bA:IsA("BasePart") then
										return bA.Position
									end
									local ok, bB = _pc(bz.GetPivot, bz)
									if ok and _tf(bB) == "CFrame" then
										return bB.Position
									end
								end
							end
							return nil
						end
						function bu.rootOf(bz)
							if _tf(bz) ~= "Instance" then
								return nil
							end
							if bz:IsA("BasePart") then
								return bz
							end
							return bz:FindFirstChild("HumanoidRootPart") or bz.PrimaryPart
						end
						function bu.dist(a, b)
							return (a - b).Magnitude
						end
						function bu.flat(a, b)
							return _vn(a.X - b.X, 0, a.Z - b.Z).Magnitude
						end
						function bu.away(bz)
							local p = bu.pos()
							local q = bu.posOf(bz)
							if p and q then
								return (p - q).Magnitude
							end
							return math.huge
						end
						function bu.nearest(bz, bA, bB, bC)
							local bD = bB or bu.pos()
							if not bD then
								return nil, math.huge
							end
							local bE = bA or bu.posOf
							local bF = bC or math.huge
							local bG = nil
							for _, bH in _ip(bz or {}) do
								local p = bE(bH)
								if p then
									local d = (p - bD).Magnitude
									if d < bF then
										bF = d
										bG = bH
									end
								end
							end
							return bG, bF
						end
						function bu.byDistance(bz, bA, bB)
							local bC = bB or bu.pos()
							local bD = bA or bu.posOf
							local bE = {}
							if bC then
								for _, bF in _ip(bz or {}) do
									local p = bD(bF)
									if p then
										_tin(bE, { item = bF, d = (p - bC).Magnitude })
									end
								end
								table.sort(bE, function(a, b)
									return a.d < b.d
								end)
							end
							local bF = {}
							for i, e in _ip(bE) do
								bF[i] = e.item
							end
							return bF
						end
						function bu.commas(bz)
							local n = _mf(_tn(bz) or 0)
							local bA = n < 0 and "-" or ""
							local bB = _ts(_ma(n)):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
							return bA .. bB
						end
						function bu.duration(bz)
							local s = _mx(0, _mf(_tn(bz) or 0))
							local h = _mf(s / 3600)
							local m = _mf((s % 3600) / 60)
							local r = s % 60
							if h > 0 then
								return _sf("%dh %02dm", h, m)
							elseif m > 0 then
								return _sf("%dm %02ds", m, r)
							end
							return _sf("%ds", r)
						end
						function bu.studs(d)
							if d == math.huge or type(d) ~= "number" then
								return "-"
							end
							return _sf("%dm", _mf(d + 0.5))
						end
						function bu.hpText(bz)
							if not bz then
								return "-"
							end
							return _sf("%d/%d", _mf(bz.Health + 0.5), _mf(bz.MaxHealth + 0.5))
						end
						function bu.trim(bz)
							return (_ts(bz or ""):gsub("^%s+", ""):gsub("%s+$", ""))
						end
						function bu.keys(bz, bA)
							local bB = {}
							for k in _pr(bz or {}) do
								_tin(bB, k)
							end
							if bA ~= _F then
								table.sort(bB, function(a, b)
									return _ts(a) < _ts(b)
								end)
							end
							return bB
						end
						function bu.contains(bz, bA)
							for _, v in _ip(bz or {}) do
								if v == bA then
									return _T
								end
							end
							return _F
						end
						function bu.asSet(bz)
							local bA = {}
							if type(bz) ~= "table" then
								if bz ~= nil then
									bA[bz] = _T
								end
								return bA
							end
							for k, v in _pr(bz) do
								if type(k) == "number" then
									bA[v] = _T
								elseif v then
									bA[k] = _T
								end
							end
							return bA
						end
						function bu.count(bz)
							local c = 0
							for _ in _pr(bz or {}) do
								c += 1
							end
							return c
						end
						function bu.waitUntil(bz, bA, bB, bC)
							local bD = os.clock()
							local bE = _tn(bA) or 5
							local bF = _tn(bB) or 0.1
							while (os.clock() - bD) < bE do
								if bC and not bC() then
									return nil
								end
								local ok, bG = _pc(bz)
								if ok and bG then
									return bG
								end
								_tkw(bF)
							end
							return nil
						end
						function bu.getComboCount(bz)
							local bA = bz or bu.char()
							local bB = bA and bA:GetAttribute("Combo")
							local n = _tn(bB) or 0
							return _mc(_mf(n), 0, 999)
						end
						function bu.findAreaHitboxPart(bz)
							local bA = bj and bj:FindFirstChild("AreaHitboxes")
							if not bA then
								return nil
							end
							local bB = nil
							for _, bC in _ip(bA:GetDescendants()) do
								if bC.Name == bz then
									if bC:IsA("BasePart") then
										return bC
									end
									if not bB then
										bB = bC:FindFirstChildWhichIsA("BasePart", _T)
									end
								end
							end
							return bB
						end
						local bz = "KatalystHub"
						local bA = bz .. "/" .. aU
						bw.Paths = {
							Base = bz,
							Game = bA,
							Configs = bA .. "/configs",
							Scripts = bA .. "/scripts",
							Favorites = bA .. "/favorites.json",
							RejoinSpot = bA .. "/rejoin_spot.json",
							AnnouncementsSeen = bA .. "/announcements_seen.json",
							PendingEvents = bA .. "/pending_events.json",
							UserThemeFile = bz .. "/themes.json",
							LayoutFile = bz .. "/layout.json",
						}
						function bw.EnsureFolders()
							br.EnsureFolderTree(bw.Paths.Configs)
							br.EnsureFolderTree(bw.Paths.Scripts)
						end
						function bw.ReadJSON(bB, bC)
							local bD = br.SafeReadFile(bB)
							if not bD or not ba then
								return bC
							end
							local ok, bE = _pc(ba.JSONDecode, ba, bD)
							if ok and bE ~= nil then
								return bE
							end
							return bC
						end
						function bw.WriteJSON(bB, bC)
							if not ba then
								return _F
							end
							local ok, bD = _pc(ba.JSONEncode, ba, bC)
							if not ok or type(bD) ~= "string" then
								return _F
							end
							return br.SafeWriteFile(bB, bD)
						end
						bw.EnsureFolders()
					end
					local bx = {}
					local by = {}
					local bz = { activeToken = nil }
					do
						local bA = 250
						local function bB(bC)
							return _tf(bC) == "Instance"
								and (
									bC:IsA("RemoteEvent")
									or bC:IsA("RemoteFunction")
									or bC:IsA("UnreliableRemoteEvent")
									or bC:IsA("BindableEvent")
								)
						end
						local function bC(bD, bE, bF, bG)
							if not aO.RemoteSpyEnabled then
								return
							end
							if #by >= bA then
								_trm(by, 1)
							end
							local bH = _tf(bE) == "Instance" and bE.Name or _ts(bE)
							local bI = _tf(bE) == "Instance" and bE:GetFullName() or bH
							_tin(by, { ts = bq(), dir = bD, name = bH, path = bI, method = bF, args = bG })
						end
						function aX.RecordTraffic(bD, bE, bF, bG)
							bC(bD, bE, bF, bG)
						end
						function aX.GetTrafficLog()
							return by
						end
						function aX.ClearTrafficLog()
							table.clear(by)
						end
						function aX.RegisterRemote(bD)
							if not bB(bD) then
								return nil
							end
							bx[bD.Name] = bD
							bx[bD.Name:lower()] = bD
							return bD
						end
						function aX.ScanRemotes()
							table.clear(bx)
							local bD = {}
							if a6 then
								_tin(bD, a6)
							end
							if bk then
								local ps = bk:FindFirstChild("PlayerScripts")
								if ps then
									_tin(bD, ps)
								end
								local pg = bk:FindFirstChildOfClass("PlayerGui")
								if pg then
									_tin(bD, pg)
								end
							end
							local bE = bu.char()
							if bE then
								_tin(bD, bE)
							end
							local bF = 0
							for _, bG in _ip(bD) do
								for _, bH in _ip(bG:GetDescendants()) do
									if bB(bH) then
										aX.RegisterRemote(bH)
										bF += 1
									end
								end
							end
							return bF
						end
						function aX.Resolve(bD)
							local bE = type(bD) == "table" and bD or { bD }
							for _, bF in _ip(bE) do
								if type(bF) == "string" and #bF > 0 then
									local bG = bx[bF] or bx[bF:lower()]
									if bG and bG.Parent then
										return bG
									end
								end
							end
							local bF = {}
							if a6 then
								_tin(bF, a6)
							end
							local bG = bu.char()
							if bG then
								_tin(bF, bG)
							end
							for _, bH in _ip(bE) do
								if type(bH) == "string" and #bH > 0 then
									local bI = bH:lower()
									for _, bJ in _ip(bF) do
										local bK = bJ:FindFirstChild(bH, _T)
										if bK and bB(bK) then
											return aX.RegisterRemote(bK)
										end
										for _, bL in _ip(bJ:GetDescendants()) do
											if bB(bL) and bL.Name:lower() == bI then
												return aX.RegisterRemote(bL)
											end
										end
									end
								end
							end
							for _, bH in _ip(bE) do
								if type(bH) == "string" and #bH > 0 then
									local bI = bH:lower()
									for _, bJ in _ip(bF) do
										for _, bK in _ip(bJ:GetDescendants()) do
											if bB(bK) and bK.Name:lower():find(bI, 1, _T) then
												return aX.RegisterRemote(bK)
											end
										end
									end
								end
							end
							return nil
						end
						function aX.FindCombatRemote()
							local bD = aX.Resolve({ "Combat", "Action", "CombatRemote", "CombatEvent", "Attack" })
							if bD then
								return bD
							end
							if a6 then
								for _, bE in _ip(a6:GetDescendants()) do
									if bE:IsA("RemoteEvent") then
										local bF = bE.Name:lower()
										if bF:find("combat", 1, _T) or bF == "action" then
											return aX.RegisterRemote(bE)
										end
									end
								end
							end
							return nil
						end
						function aX.FindRerollRemote()
							return aX.Resolve({
								"RerollSpin",
								"Reroll",
								"Spin",
								"StyleReroll",
								"SpinStyle",
								"SpinHair",
								"HairColor",
								"ClanReroll",
							})
						end
						function aX.Fire(bD, ...)
							local bE = _tf(bD) == "Instance" and bD or aX.Resolve(bD)
							if not bE then
								return _F, "remote not found"
							end
							local bF = table.pack(...)
							if bE:IsA("RemoteEvent") or bE:IsA("UnreliableRemoteEvent") then
								bC("OUT", bE, "FireServer", bF)
								local ok, bG = _pc(function()
									bE:FireServer(table.unpack(bF, 1, bF.n))
								end)
								return ok, bG
							elseif bE:IsA("RemoteFunction") then
								bC("OUT", bE, "InvokeServer", bF)
								return _pc(function()
									return bE:InvokeServer(table.unpack(bF, 1, bF.n))
								end)
							elseif bE:IsA("BindableEvent") then
								local ok, bG = _pc(function()
									bE:Fire(table.unpack(bF, 1, bF.n))
								end)
								return ok, bG
							end
							return _F, "unsupported remote class"
						end
						function aX.Invoke(bD, ...)
							local bE = _tf(bD) == "Instance" and bD or aX.Resolve(bD)
							if not bE or not bE:IsA("RemoteFunction") then
								return _F, nil
							end
							local bF = table.pack(...)
							bC("OUT", bE, "InvokeServer", bF)
							return _pc(function()
								return bE:InvokeServer(table.unpack(bF, 1, bF.n))
							end)
						end
						function aX.FireCombatPayload(bD, bE)
							local bF = aX.FindCombatRemote()
							if not bF then
								return _F
							end
							local t = bE
							if t == nil and bj and type(bj.GetServerTimeNow) == "function" then
								local bG, st = _pc(bj.GetServerTimeNow, bj)
								if bG then
									t = st
								end
							end
							t = t or os.clock()
							if bF:IsA("RemoteEvent") then
								bC("OUT", bF, "FireServer", { bD, t })
								local ok = _pc(bF.FireServer, bF, bD, t)
								return ok
							elseif bF:IsA("RemoteFunction") then
								bC("OUT", bF, "InvokeServer", { bD, t })
								local ok = _pc(bF.InvokeServer, bF, bD, t)
								return ok
							end
							return _F
						end
						function aX.FireBlockChain(bD, bE, bF)
							local bG = aX.FindCombatRemote()
							if not bG then
								return _F
							end
							local bH = _mc(_tn(bD) or 4, 1, 6)
							local bI = bF or { cancelled = _F }
							bz.activeToken = bI
							for bJ = 1, bH do
								if bI.cancelled or bz.activeToken ~= bI then
									return _F
								end
								if type(bE) == "function" and not bE() then
									return _F
								end
								aX.FireCombatPayload({ Type = "Combat", Func = "Activated", Action = "Block" })
								if bJ < 4 and bJ < bH then
									_tkw(0.03)
								end
							end
							return _T
						end
						function aX.CancelBlockChain()
							if bz.activeToken then
								bz.activeToken.cancelled = _T
								bz.activeToken = nil
							end
						end
						function aX.FireBlock(bD)
							if bD == _F then
								aX.CancelBlockChain()
								return aX.FireCombatPayload({ Type = "Combat", Func = "Deactivated", Action = "Block" })
							end
							return aX.FireCombatPayload({ Type = "Combat", Func = "Activated", Action = "Block" })
						end
						function aX.FireEvasive(bD)
							local bE = aX.FindCombatRemote()
							if bE then
								local bF = { Type = "Combat", Func = "Activated", Action = "Evasive" }
								if _tf(bD) == "Vector3" then
									bF.Direction = bD
								end
								local ok = aX.FireCombatPayload(bF)
								if ok then
									return _T
								end
							end
							if bd then
								return _pc(function()
									bd:SendKeyEvent(_T, Enum.KeyCode.Q, _F, game)
									_tkw(0.03)
									bd:SendKeyEvent(_F, Enum.KeyCode.Q, _F, game)
								end)
							end
							return _F
						end
						function aX.SendMouseAttack(bD, bE)
							if not bd then
								return _F
							end
							local bF = _tn(bD) or 0
							local bG = _mx(_tn(bE) or 0.03, 0.01)
							local ok = _pc(function()
								bd:SendMouseButtonEvent(0, 0, bF, _T, game, 0)
								_tkw(bG)
								bd:SendMouseButtonEvent(0, 0, bF, _F, game, 0)
							end)
							return ok
						end
						function aX.SendKeyTap(bD, bE)
							if not bd or _tf(bD) ~= "EnumItem" then
								return _F
							end
							local bF = _mx(_tn(bE) or 0.03, 0.01)
							local ok = _pc(function()
								bd:SendKeyEvent(_T, bD, _F, game)
								_tkw(bF)
								bd:SendKeyEvent(_F, bD, _F, game)
							end)
							return ok
						end
						function aX.FireProximityPromptSafe(bD)
							if _tf(bD) ~= "Instance" then
								return _F
							end
							local bE = bD:IsA("ProximityPrompt") and bD
								or bD:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not bE then
								return _F
							end
							local bF = br.Resolve("fireproximityprompt")
							if type(bF) ~= "function" then
								return _F
							end
							return (_pc(bF, bE))
						end
						function aX.FireTouchInterestSafe(bD, bE, bF)
							if _tf(bD) ~= "Instance" or _tf(bE) ~= "Instance" then
								return _F
							end
							local bG = br.Resolve("firetouchinterest")
							if type(bG) ~= "function" then
								return _F
							end
							return (_pc(bG, bD, bE, bF == nil and 0 or bF))
						end
						function aX.FireClickDetectorSafe(bD)
							if _tf(bD) ~= "Instance" then
								return _F
							end
							local cd = bD:IsA("ClickDetector") and bD or bD:FindFirstChildWhichIsA("ClickDetector", _T)
							if not cd then
								return _F
							end
							local bE = br.Resolve("fireclickdetector")
							if type(bE) ~= "function" then
								return _F
							end
							return (_pc(bE, cd))
						end
						aX.ScanRemotes()
						if a6 then
							bm(
								"Gakuran_RSRemoteAdded",
								a6.DescendantAdded:Connect(function(bD)
									if bB(bD) then
										aX.RegisterRemote(bD)
									end
								end)
							)
						end
					end
					local bA = {
						NamecallInstalled = _F,
						OrigNamecall = nil,
						FunctionHooks = {},
						DisabledConnections = {},
						RequireCache = {},
						RequireHooked = _F,
						OrigRequire = nil,
						NamecallHandlers = {},
						BlockedKicks = 0,
						GlassesPreventedCount = 0,
						HoldBlockLock = _F,
						ServerBlocking = _F,
						LastBlockFireAt = 0,
						LastUnblockFireAt = 0,
						LastM1FireAt = 0,
						LastM2FireAt = 0,
						LastEvasiveFireAt = 0,
						CombatModules = { M1Module = nil, M2Module = nil, CombatAnimationUtils = nil, Loaded = _F },
						M1InputGuard = {
							Installed = _F,
							Paused = _F,
							PendingM1 = _F,
							PendingM2 = _F,
							OriginalActivated = nil,
							OriginalHold = nil,
							M1ModuleRef = nil,
						},
						Logs = {},
					}
					aY.State = bA
					do
						local function bB(bC, bD)
							if #bA.Logs >= 150 then
								_trm(bA.Logs, 1)
							end
							_tin(bA.Logs, _sf("[%.2f][%s] %s", bq(), _ts(bC), _ts(bD)))
						end
						function aY.GetLogs()
							return bA.Logs
						end
						function aY.WrapCClosure(fn)
							local bC = br.Resolve("newcclosure")
							if type(bC) == "function" then
								local ok, bD = _pc(bC, fn)
								if ok and type(bD) == "function" then
									return bD
								end
							end
							return fn
						end
						function aY.RegisterNamecallHandler(bC, fn)
							if type(bC) == "string" and type(fn) == "function" then
								bA.NamecallHandlers[bC] = fn
							end
						end
						function aY.UnregisterNamecallHandler(bC)
							bA.NamecallHandlers[bC] = nil
						end
						function aY.HookFunctionSafe(bC, bD, bE)
							if type(bD) ~= "function" or type(bE) ~= "function" then
								return _F, nil
							end
							if bA.FunctionHooks[bC] then
								return _T, bA.FunctionHooks[bC].orig
							end
							local hf = br.Resolve("hookfunction")
							if type(hf) ~= "function" then
								return _F, nil
							end
							local bF
							local bG = aY.WrapCClosure(bE(function(...)
								if bF then
									return bF(...)
								end
							end))
							local ok, bH = _pc(hf, bD, bG)
							if ok and type(bH) == "function" then
								bF = bH
								bA.FunctionHooks[bC] = { target = bD, orig = bH, detour = bG }
								bB("HookFn", "Hooked " .. _ts(bC))
								return _T, bH
							end
							return _F, nil
						end
						function aY.RestoreFunctionHook(bC)
							local bD = bA.FunctionHooks[bC]
							if not bD then
								return _F
							end
							bA.FunctionHooks[bC] = nil
							local bE = br.Resolve("restorefunction")
							local hf = br.Resolve("hookfunction")
							if type(bE) == "function" then
								_pc(bE, bD.target)
							elseif type(hf) == "function" and type(bD.orig) == "function" then
								_pc(hf, bD.target, bD.orig)
							end
							bB("HookFn", "Restored " .. _ts(bC))
							return _T
						end
						function aY.RestoreAllFunctionHooks()
							local bC = {}
							for k in _pr(bA.FunctionHooks) do
								_tin(bC, k)
							end
							for _, k in _ip(bC) do
								aY.RestoreFunctionHook(k)
							end
						end
						function aY.InstallNamecallHook()
							if bA.NamecallInstalled then
								return _T
							end
							local bC = br.Resolve("hookmetamethod")
							local bD = br.Resolve("getnamecallmethod")
							if type(bC) ~= "function" or type(bD) ~= "function" then
								bB("Namecall", "hookmetamethod/getnamecallmethod unavailable")
								return _F
							end
							local bE = br.Resolve("checkcaller")
							local bF = nil
							local function bG(self, ...)
								local bH = bD()
								local bI = type(bE) == "function" and bE() == _T
								local bJ = type(bH) == "string" and bH or _ts(bH)
								local bK = bJ:lower()
								local bL = (aO.AntiKick == _T) or (aR.AntiKickActive == _T)
								if bL and not bI and self == bk and bK == "kick" then
									bA.BlockedKicks += 1
									bB("AntiKick", "Blocked LocalPlayer:Kick() #" .. _ts(bA.BlockedKicks))
									bp("Anti Kick", "Blocked a kick", 3, "Info")
									return nil
								end
								local bM = (aO.AntiGlassesKnockoff == _T) or (aR.AntiGlassesActive == _T)
								if bM and bJ == "SetAttribute" then
									local bN = bu.char()
									if self == bk or (bN and self == bN) then
										local bO, bP = _sl(1, ...)
										if bO == "GlassesKnockedOff" and bP == _T then
											bA.GlassesPreventedCount += 1
											bB("GlassesGuard", "Blocked GlassesKnockedOff=true")
											return nil
										end
									end
								end
								if (bJ == "FireServer" or bJ == "InvokeServer") and _tf(self) == "Instance" then
									local bN = _sl(1, ...)
									if aO.RemoteSpyEnabled then
										aX.RecordTraffic(bI and "EXEC_OUT" or "GAME_OUT", self, bJ, { ... })
									end
									if type(bN) == "table" and bN.Type == "Combat" then
										local bO = _ts(bN.Action or "")
										local bP = _ts(bN.Func or "")
										if bO == "Block" then
											if bP == "Activated" then
												bA.ServerBlocking = _T
												bA.LastBlockFireAt = os.clock()
											elseif bP == "Deactivated" then
												if not bI and bA.HoldBlockLock and aO.AutoParry then
													return nil
												end
												bA.ServerBlocking = _F
												bA.LastUnblockFireAt = os.clock()
											end
										elseif bO == "M1" then
											bA.LastM1FireAt = os.clock()
										elseif bO == "M2" then
											bA.LastM2FireAt = os.clock()
										elseif bO == "Evasive" or bO == "Dodge" then
											bA.LastEvasiveFireAt = os.clock()
										end
									end
								end
								for _, fn in _pr(bA.NamecallHandlers) do
									local bN, bO, r1, r2, r3 = _pc(fn, self, bJ, bI, ...)
									if bN and bO == _T then
										return r1, r2, r3
									end
								end
								return bF(self, ...)
							end
							local ok, bH = _pc(bC, game, "__namecall", aY.WrapCClosure(bG))
							if ok and type(bH) == "function" then
								bF = bH
								bA.OrigNamecall = bH
								bA.NamecallInstalled = _T
								aR.OldNamecall = bH
								bB("Namecall", "Installed unified __namecall hook")
								return _T
							end
							return _F
						end
						function aY.UninstallNamecallHook()
							if not bA.NamecallInstalled or not bA.OrigNamecall then
								return _F
							end
							local bC = br.Resolve("hookmetamethod")
							if type(bC) == "function" then
								_pc(bC, game, "__namecall", bA.OrigNamecall)
							end
							bA.NamecallInstalled = _F
							bA.OrigNamecall = nil
							aR.OldNamecall = nil
							bB("Namecall", "Restored __namecall")
							return _T
						end
						function aY.InstallKickMethodHook()
							if not bk or type(bk.Kick) ~= "function" then
								return _F
							end
							return (
								aY.HookFunctionSafe("LocalPlayer_Kick", bk.Kick, function(bC)
									return function(self, ...)
										if (aO.AntiKick or aR.AntiKickActive) and self == bk then
											bA.BlockedKicks += 1
											bB("AntiKick", "Blocked direct Kick() call")
											return nil
										end
										return bC(self, ...)
									end
								end)
							)
						end
						function aY.FindGCEntry(bC)
							local bD = br.Resolve("getgc")
							if type(bD) ~= "function" or type(bC) ~= "function" then
								return nil
							end
							local ok, bE = _pc(bD, _T)
							if not ok or type(bE) ~= "table" then
								return nil
							end
							for _, bF in _ip(bE) do
								local bG, bH = _pc(bC, bF)
								if bG and bH == _T then
									return bF
								end
							end
							return nil
						end
						function aY.ScanGC(bC, bD)
							local bE = br.Resolve("getgc")
							if type(bE) ~= "function" or type(bC) ~= "function" then
								return {}
							end
							local ok, bF = _pc(bE, _T)
							if not ok or type(bF) ~= "table" then
								return {}
							end
							local bG = _tn(bD) or 32
							local bH = {}
							for bI, bJ in _ip(bF) do
								local bK, bL = _pc(bC, bJ)
								if bK and bL == _T then
									_tin(bH, bJ)
									if #bH >= bG then
										break
									end
								end
								if bI % 3500 == 0 then
									_tkw()
								end
							end
							return bH
						end
						function aY.DisableConnections(bC, bD)
							local bE = br.Resolve("getconnections")
							if type(bE) ~= "function" or bD == nil then
								return 0
							end
							local ok, bF = _pc(bE, bD)
							if not ok or type(bF) ~= "table" then
								return 0
							end
							bA.DisabledConnections[bC] = bA.DisabledConnections[bC] or {}
							local bG = 0
							for _, bH in _ip(bF) do
								if bH and type(bH.Disable) == "function" then
									local bI = _pc(function()
										bH:Disable()
									end)
									if bI then
										_tin(bA.DisabledConnections[bC], bH)
										bG += 1
									end
								end
							end
							return bG
						end
						function aY.RestoreConnections(bC)
							local bD = bA.DisabledConnections[bC]
							if not bD then
								return 0
							end
							local bE = 0
							for _, bF in _ip(bD) do
								if bF and type(bF.Enable) == "function" then
									local bG = _pc(function()
										bF:Enable()
									end)
									if bG then
										bE += 1
									end
								end
							end
							bA.DisabledConnections[bC] = nil
							return bE
						end
						function aY.RestoreAllConnections()
							local bC = {}
							for bD in _pr(bA.DisabledConnections) do
								_tin(bC, bD)
							end
							for _, bD in _ip(bC) do
								aY.RestoreConnections(bD)
							end
						end
						function aY.SafeRequire(bC)
							if _tf(bC) ~= "Instance" or not bC:IsA("ModuleScript") then
								return _F, nil
							end
							if bA.RequireCache[bC] ~= nil then
								return _T, bA.RequireCache[bC]
							end
							local ok, bD = _pc(require, bC)
							if ok then
								bA.RequireCache[bC] = bD
								return _T, bD
							end
							return _F, bD
						end
						function aY.LoadGakuranCombatModules()
							if bA.CombatModules.Loaded then
								return bA.CombatModules
							end
							if not a6 then
								return bA.CombatModules
							end
							local bC = a6:FindFirstChild("CombatSystemClient")
							if bC then
								local bD = bC:FindFirstChild("Combat")
								local bE = bD and bD:FindFirstChild("Base")
								if bE then
									local bF = bE:FindFirstChild("M1")
									local bG = bE:FindFirstChild("M2")
									if bF then
										local bH, bI = aY.SafeRequire(bF)
										if bH and type(bI) == "table" then
											bA.CombatModules.M1Module = bI
										end
									end
									if bG then
										local bH, bI = aY.SafeRequire(bG)
										if bH and type(bI) == "table" then
											bA.CombatModules.M2Module = bI
										end
									end
								end
							end
							local shared = a6:FindFirstChild("Shared")
							local bD = shared and shared:FindFirstChild("Utils")
							local bE = bD and bD:FindFirstChild("CombatAnimationUtils")
							if not bE then
								bE = a6:FindFirstChild("CombatAnimationUtils", _T)
							end
							if bE then
								local bF, bG = aY.SafeRequire(bE)
								if bF and type(bG) == "table" then
									bA.CombatModules.CombatAnimationUtils = bG
								end
							end
							bA.CombatModules.Loaded = _T
							return bA.CombatModules
						end
						function aY.InstallM1InputGuard()
							local bC = aY.LoadGakuranCombatModules()
							local m1 = bC.M1Module
							if type(m1) ~= "table" then
								return _F
							end
							local bD = bA.M1InputGuard
							if bD.Installed and bD.M1ModuleRef == m1 then
								return _T
							end
							bD.M1ModuleRef = m1
							if type(m1.Activated) == "function" and bD.OriginalActivated == nil then
								bD.OriginalActivated = m1.Activated
								m1.Activated = function(...)
									if bD.Paused and aO.AutoParry and aO.GKParryPauseM1 then
										bD.PendingM1 = _T
										return nil
									end
									return bD.OriginalActivated(...)
								end
							end
							if type(m1.Hold) == "function" and bD.OriginalHold == nil then
								bD.OriginalHold = m1.Hold
								m1.Hold = function(...)
									if bD.Paused and aO.AutoParry and aO.GKParryPauseM1 then
										bD.PendingM1 = _T
										return nil
									end
									return bD.OriginalHold(...)
								end
							end
							bD.Installed = _T
							return _T
						end
						function aY.RestoreM1InputGuard()
							local bC = bA.M1InputGuard
							local m1 = bC.M1ModuleRef
							if type(m1) == "table" then
								if type(bC.OriginalActivated) == "function" then
									m1.Activated = bC.OriginalActivated
								end
								if type(bC.OriginalHold) == "function" then
									m1.Hold = bC.OriginalHold
								end
							end
							bC.Installed = _F
							bC.Paused = _F
							bC.PendingM1 = _F
							bC.PendingM2 = _F
							bC.OriginalActivated = nil
							bC.OriginalHold = nil
							bC.M1ModuleRef = nil
						end
						function aY.PauseM1ForParry(bC)
							local bD = bA.M1InputGuard
							if bC and not bD.Installed then
								aY.InstallM1InputGuard()
							end
							bD.Paused = bC == _T
						end
						function aY.ReleaseM1Pause()
							local bC = bA.M1InputGuard
							local bD = bC.PendingM1
							bC.Paused = _F
							bC.PendingM1 = _F
							bC.PendingM2 = _F
							return bD
						end
						function aY.InstallRequireHook(bC)
							if bA.RequireHooked then
								return _T
							end
							local bD = _rg(_G, "require")
							if type(bD) ~= "function" then
								return _F
							end
							local ok, bE = aY.HookFunctionSafe("GlobalRequire", bD, function(bF)
								return function(bG, ...)
									if type(bC) == "function" then
										local bH, bI = bC(bG, ...)
										if bH == _T then
											return bI
										end
									end
									return bF(bG, ...)
								end
							end)
							if ok and bE then
								bA.OrigRequire = bE
								bA.RequireHooked = _T
								return _T
							end
							return _F
						end
					end
					local bB = { UserIds = {}, Names = {} }
					local bC = {
						Enabled = _F,
						Range = 18,
						Priority = "Smart",
						FacingMode = "Normal",
						PauseM1 = _T,
						PerfectTiming = _T,
						EvasiveMode = "On Cooldown",
						EvasiveDir = "Smart",
						PunishMethod = "Smart",
						ActiveReaction = nil,
						PreviousAttackRecord = nil,
						WaitingForTurn = _F,
						ParryBuffered = _F,
						HoldEndTime = 0,
						LatestFreshBlockTime = 0,
						ServerBlockConfirmedTime = 0,
						BlockConfirmRetries = 0,
						CooldownRecoveryActive = _F,
						CooldownRecoveryDeadline = 0,
						LastEvasiveAttemptTime = 0,
						FacingHistory = _sm({}, { __mode = "k" }),
						LastStatusText = "Idle",
						LastStatusPing = 0,
						AutoPunish = {
							Pending = _sm({}, { __mode = "k" }),
							Watched = _sm({}, { __mode = "k" }),
							LastAttackAt = 0,
							LastTarget = nil,
						},
						NoSlowCache = { BaseWalkSpeed = nil },
						StaminaCache = { SeenPositive = _F },
					}
					aZ.ParryRuntime = bC
					aZ.Whitelist = bB
					local bD = nil
					do
						local bE =
							{ "m1", "2ndm1", "3rdm1", "punch", "jab", "slash", "swing", "combo", "attack", "light" }
						local bF = {
							"m2",
							"heavy",
							"hakari",
							"wrestling",
							"grab",
							"lunge",
							"momentum",
							"uppercut",
							"slam",
							"special",
						}
						local bG = { "IsDashActive", "EvasiveCooldownRemaining" }
						local function bH()
							local bI = 45
							if bi then
								local ok, bJ = _pc(function()
									local bK = bi:FindFirstChild("Network")
									local bL = bK and bK:FindFirstChild("ServerStatsItem")
									local bM = bL and bL:FindFirstChild("Data Ping")
									if bM and type(bM.GetValue) == "function" then
										return bM:GetValue()
									end
									return nil
								end)
								if ok and type(bJ) == "number" and bJ >= 0 and bJ < 2000 then
									bI = bJ
								end
							end
							if bk and type(bk.GetNetworkPing) == "function" then
								local bJ, bK = _pc(bk.GetNetworkPing, bk)
								if bJ and type(bK) == "number" and bK > 0 and bK < 2 then
									local bL = bK * 1000
									if bL > bI then
										bI = (bI + bL) * 0.5
									end
								end
							end
							bC.LastStatusPing = bI
							return _mc(bI / 1000, 0.015, 0.45), bI
						end
						function aZ.GetPingSeconds()
							return bH()
						end
						function aZ.RefreshAutoParryWhitelist(bI)
							table.clear(bB.Names)
							table.clear(bB.UserIds)
							local bJ = _ts(bI ~= nil and bI or aO.GKParryWhitelist or "")
							for bK in bJ:gmatch("[^,]+") do
								local bL = bu.trim(bK):lower()
								if #bL > 0 then
									bB.Names[bL] = _T
									local bM = _tn(bL)
									if bM then
										bB.UserIds[bM] = _T
									end
								end
							end
							if a5 then
								for _, bK in _ip(a5:GetPlayers()) do
									if bK ~= bk then
										local nm = bK.Name:lower()
										local dn = bK.DisplayName:lower()
										if bB.Names[nm] or bB.Names[dn] then
											bB.UserIds[bK.UserId] = _T
										end
									end
								end
							end
							return bB
						end
						function aZ.IsWhitelistedPlayer(bI)
							if not bI or _tf(bI) ~= "Instance" or not bI:IsA("Player") then
								return _F
							end
							if bB.UserIds[bI.UserId] then
								return _T
							end
							local nm = bI.Name:lower()
							local dn = bI.DisplayName:lower()
							return bB.Names[nm] == _T or bB.Names[dn] == _T
						end
						function aZ.IsWhitelistedCharacter(bI)
							if not bI or _tf(bI) ~= "Instance" then
								return _F
							end
							if a5 then
								local bJ = a5:GetPlayerFromCharacter(bI)
								if bJ then
									return aZ.IsWhitelistedPlayer(bJ)
								end
							end
							local nm = bI.Name:lower()
							return bB.Names[nm] == _T
						end
						function aZ.GetLocalCarryGripState()
							local bI = bu.char()
							if not bI then
								return _F, nil
							end
							if bI:GetAttribute("CarryingPlayer") ~= nil or bI:GetAttribute("Carry") == _T then
								return _T, "Carrying"
							end
							if bI:GetAttribute("GrippingPlayer") ~= nil or bI:GetAttribute("Grip") == _T then
								return _T, "Gripping"
							end
							if bI:GetAttribute("BeingGripped") == _T then
								return _T, "BeingGripped"
							end
							return _F, nil
						end
						function aZ.GetCombatStyleName(bI)
							local bJ = bI or bu.char()
							if not bJ then
								return nil
							end
							local bK = aY.LoadGakuranCombatModules()
							local bL = bK.CombatAnimationUtils
							if bL and type(bL.GetCombatStyleForCharacter) == "function" then
								local ok, bM = _pc(bL.GetCombatStyleForCharacter, bJ)
								if ok and bM ~= nil then
									return _ts(bM)
								end
							end
							local bM = bJ:GetAttribute("Style")
								or bJ:GetAttribute("FightStyle")
								or bJ:GetAttribute("CombatStyle")
							if bM ~= nil then
								return _ts(bM)
							end
							if a5 then
								local bN = a5:GetPlayerFromCharacter(bJ)
								if bN then
									local bO = bN:GetAttribute("Style") or bN:GetAttribute("FightStyle")
									if bO ~= nil then
										return _ts(bO)
									end
								end
							end
							return nil
						end
						function aZ.GetLocalAttackSpeedMultiplier(bI)
							local bJ = bI or bu.char()
							if not bJ then
								return 1
							end
							local bK = aY.LoadGakuranCombatModules()
							local bL = bK.CombatAnimationUtils
							if
								bL
								and type(bL.GetCharacterHeight) == "function"
								and type(bL.GetAttackSpeedMultiplier) == "function"
							then
								local bM, bN = _pc(bL.GetCharacterHeight, bJ)
								if bM and bN then
									local bO, bP = _pc(bL.GetAttackSpeedMultiplier, bN)
									if bO and type(bP) == "number" and bP > 0 then
										return bP
									end
								end
							end
							local bM = _tn(bJ:GetAttribute("AttackSpeedMultiplier"))
							if bM and bM > 0 then
								return bM
							end
							return 1
						end
						function aZ.GetScaledM2MultiHitDelays(bI, bJ)
							local bK = aY.LoadGakuranCombatModules()
							local bL = bK.CombatAnimationUtils
							if not bL or type(bL.GetStyleM2MultiHitDelays) ~= "function" then
								return nil
							end
							local ok, bM = _pc(bL.GetStyleM2MultiHitDelays, bI)
							if not ok or type(bM) ~= "table" or #bM < 2 then
								return nil
							end
							local bN = {}
							for bO, bP in _ip(bM) do
								local bQ = bP
								if type(bL.GetScaledHitboxDelay) == "function" then
									local bR, bS = _pc(bL.GetScaledHitboxDelay, bP, bJ)
									if bR and type(bS) == "number" then
										bQ = bS
									end
								elseif type(bJ) == "number" and bJ > 0 then
									bQ = bP / bJ
								end
								bN[bO] = bQ
							end
							return bN
						end
						function aZ.GetStyleTimingProfile(bI, bJ)
							local bK = aY.LoadGakuranCombatModules()
							local bL = bK.CombatAnimationUtils
							local bM = aZ.GetCombatStyleName(bI)
							local bN = aZ.GetLocalAttackSpeedMultiplier(bI)
							local bO = bJ == "M2" and 0.42 or 0.22
							local bP = bJ == "M2" and 0.24 or 0.16
							local bQ = 4.5
							local bR = bJ == "M2" and 5.0 or 2.5
							if bL then
								if bJ == "M2" then
									if type(bL.GetStyleM2HitboxDelay) == "function" then
										local ok, d = _pc(bL.GetStyleM2HitboxDelay, bM or bI, bN)
										if ok and type(d) == "number" and d > 0 then
											bO = d
										end
									end
									if type(bL.GetStyleM2HitboxDuration) == "function" then
										local ok, bS = _pc(bL.GetStyleM2HitboxDuration, bM or bI)
										if ok and type(bS) == "number" and bS > 0 then
											bP = bS
										end
									end
									if type(bL.GetStyleM2StepForwardStuds) == "function" then
										local ok, st = _pc(bL.GetStyleM2StepForwardStuds, bM or bI)
										if ok and type(st) == "number" then
											bR = st
										end
									end
								else
									if type(bL.GetScaledStyleM1HitboxDelay) == "function" then
										local ok, d = _pc(bL.GetScaledStyleM1HitboxDelay, bM or bI, bN)
										if ok and type(d) == "number" and d > 0 then
											bO = d
										end
									elseif type(bL.GetStyleM1HitboxDelayOffset) == "function" then
										local ok, bS = _pc(bL.GetStyleM1HitboxDelayOffset, bM or bI)
										if ok and type(bS) == "number" then
											bO = _mx(0.08, bO + bS)
										end
									end
									if type(bL.GetStyleM1StepForwardStuds) == "function" then
										local ok, st = _pc(bL.GetStyleM1StepForwardStuds, bM or bI)
										if ok and type(st) == "number" then
											bR = st
										end
									end
								end
								if type(bL.GetStyleHitboxForwardOffset) == "function" then
									local ok, fo = _pc(bL.GetStyleHitboxForwardOffset, bM or bI)
									if ok and type(fo) == "number" and fo > 0 then
										bQ = fo
									end
								end
							end
							local bS = bJ == "M2" and aZ.GetScaledM2MultiHitDelays(bM or bI, bN) or nil
							return {
								style = bM or "Default",
								speedMult = bN,
								delay = bO,
								duration = bP,
								forwardOffset = bQ,
								stepStuds = bR,
								multiDelays = bS,
							}
						end
						local function bI(bJ, bK)
							if bK == "Loose" then
								return bJ <= 7 and -0.25 or 0.1
							elseif bK == "Strict" or bK == "Face Target Only" then
								return 0.55
							end
							return bJ <= 6.5 and 0.05 or 0.35
						end
						function aZ.EvaluateEnemyFacing(bJ, bK, bL)
							if not bK or not bL then
								return _F, -1, _F
							end
							local bM = bL.Position - bK.Position
							local bN = bM.Magnitude
							if bN < 0.05 then
								return _T, 1.0, _F
							end
							local bO = bK.CFrame.LookVector:Dot(bM.Unit)
							local bP = bC.FacingHistory[bJ]
							local bQ = os.clock()
							if not bP then
								bP = { lastDot = bO, lastTime = bQ, stableSamples = 0, unstableUntil = 0, peakStep = 0 }
								bC.FacingHistory[bJ] = bP
							else
								local bR = _ma(bO - bP.lastDot)
								bP.peakStep = _mx(bP.peakStep * 0.8, bR)
								if bR > 0.45 and (bQ - bP.lastTime) < 0.12 then
									bP.unstableUntil = bQ + 0.14
									bP.stableSamples = 0
								else
									bP.stableSamples += 1
								end
								bP.lastDot = bO
								bP.lastTime = bQ
							end
							local bR = aO.GKFaceLockParryOnly and "Face Target Only"
								or _ts(aO.GKParryFacing or "Normal")
							local bS = bI(bN, bR)
							local bT = bQ < bP.unstableUntil and bP.stableSamples < 2
							return bO >= bS, bO, bT
						end
						function aZ.GetEnemyAttackSignal(bJ)
							if not bJ or _tf(bJ) ~= "Instance" then
								return nil
							end
							local bK = bJ:FindFirstChildOfClass("Humanoid")
							if not bK or bK.Health <= 0 then
								return nil
							end
							local bL = bJ:GetAttribute("WrestlingM2Attempting") == _T
								or bJ:GetAttribute("HakariM2DoubleWindow") == _T
								or bJ:GetAttribute("MomentumM2") == _T
							local bM = bJ:GetAttribute("CombatAttacking") == _T
							local bN = bJ:GetAttribute("CombatActionToken") or bJ:GetAttribute("actionToken")
							local bO = bK:FindFirstChildOfClass("Animator")
							local bP = nil
							local bQ = nil
							local bR = 0
							if bO then
								for _, bS in _ip(bO:GetPlayingAnimationTracks()) do
									local nm = (bS.Name or ""):lower()
									local bT = _F
									for _, bU in _ip(bF) do
										if nm:find(bU, 1, _T) then
											bT = _T
											break
										end
									end
									local bU = _F
									if not bT then
										for _, bV in _ip(bE) do
											if nm:find(bV, 1, _T) then
												bU = _T
												break
											end
										end
									end
									if bT or bU then
										local bV = _mx(bS.Length or 0.4, 0.05)
										local bW = _mc((bS.TimePosition or 0) / bV, 0, 1)
										bP = bS
										bQ = bT and "M2" or "M1"
										bR = bW
										if bT then
											break
										end
									end
								end
							end
							if not bQ and (bM or bL or bN ~= nil) then
								bQ = bL and "M2" or "M1"
							end
							if not bQ then
								return nil
							end
							local bS = aZ.GetStyleTimingProfile(bJ, bQ)
							return {
								kind = bQ,
								track = bP,
								progress = bR,
								token = bN,
								profile = bS,
								omnidirectional = (
									bQ == "M2" and (
										bS.style:lower() == "wrestling"
										or bS.style:lower() == "hakari"
										or bL
									)
								),
							}
						end
						function aZ.SteerEvasive(bJ)
							local bK = bu.root()
							if not bK or not bJ then
								return aX.FireEvasive(nil)
							end
							local bL = bK.Position - bJ.Position
							bL = _vn(bL.X, 0, bL.Z)
							if bL.Magnitude < 0.05 then
								bL = -bK.CFrame.LookVector
							else
								bL = bL.Unit
							end
							local bM = _ts(aO.GKParryEvasiveDir or "Smart")
							local bN = bL
							if bM == "Left" then
								bN = -bK.CFrame.RightVector
							elseif bM == "Right" then
								bN = bK.CFrame.RightVector
							elseif bM == "Back" then
								bN = -bK.CFrame.LookVector
							elseif bM == "Random" then
								local bO = { -bK.CFrame.LookVector, -bK.CFrame.RightVector, bK.CFrame.RightVector }
								bN = bO[math.random(1, #bO)]
							end
							return aX.FireEvasive(bN)
						end
						function aZ.CancelReaction(bJ)
							if not bC.ActiveReaction then
								aY.ReleaseM1Pause()
								return
							end
							bC.ActiveReaction.cancelled = _T
							bC.ActiveReaction.cancelReason = bJ or "cancelled"
							bC.ActiveReaction = nil
							bC.WaitingForTurn = _F
							bC.PreviousAttackRecord = nil
							bC.ParryBuffered = _F
							bA.HoldBlockLock = _F
							aY.ReleaseM1Pause()
							aX.CancelBlockChain()
						end
						local function bJ(bK)
							if not bK then
								return _F, "no character"
							end
							if bK:GetAttribute("ParryWindowDisabled") == _T then
								return _F, "parry window disabled"
							end
							if
								bK:GetAttribute("GuardBroken") == _T
								or bK:GetAttribute("Downed") == _T
								or bK:GetAttribute("Stunned") == _T
							then
								return _F, "status prevented block"
							end
							local bL, bM = aZ.GetLocalCarryGripState()
							if bL then
								return _F, "local interaction: " .. _ts(bM)
							end
							local bN = _tn(bK:GetAttribute("BlockCooldown")) or 0
							if bN > 0 and not aO.NoParryCooldown then
								return _F, "block cooldown active"
							end
							return _T, nil
						end
						local function bK(bL, bM, bN, bO, bP)
							local bQ = bu.char()
							local bR = os.clock()
							local bS = bH()
							local bT = bO.profile
							local bU = _mx(_tn(aO.ParryRange) or 18, bT.forwardOffset + bT.stepStuds + 4)
							if bP > bU then
								return _F
							end
							local bV, bW = bJ(bQ)
							local bX = _ts(aO.GKParryEvasiveMode or "On Cooldown")
							local bY = _ts(aO.GKParryPriority or "Smart")
							local bZ = _F
							if bY == "Evasive" then
								bZ = _T
							elseif bX == "Always" then
								bZ = _T
							elseif bX == "M2 Only" and bO.kind == "M2" then
								bZ = _T
							elseif not bV and (bX == "On Cooldown" or bX == "Fallback") then
								bZ = _T
							end
							if bZ and (bR - bC.LastEvasiveAttemptTime) > 0.35 then
								bC.LastEvasiveAttemptTime = bR
								aR.LastParryAt = bR
								aZ.SteerEvasive(bN)
								bC.LastStatusText = _sf("Evasive -> %s (%s)", bL and bL.Name or bM.Name, bO.kind)
								return _T
							end
							if not bV then
								bC.LastStatusText = "Blocked: " .. _ts(bW)
								return _F
							end
							local b0 = { cancelled = _F, enemy = bM, kind = bO.kind, startedAt = bR }
							bC.ActiveReaction = b0
							bC.ParryBuffered = _T
							aY.PauseM1ForParry(aO.GKParryPauseM1 == _T)
							local b1 = _mx(0, bT.delay * (1 - bO.progress) - bS * 0.85)
							if not aO.GKPerfectTiming then
								b1 = 0
							else
								b1 = _mc(b1, 0, 0.22)
							end
							local b2 = _mc(bT.duration + 0.14, 0.22, 0.55)
							aR.LastParryAt = bR
							bC.LatestFreshBlockTime = bR
							_tks(function()
								if b1 > 0.015 then
									_tkw(b1)
								end
								if b0.cancelled or not aO.AutoParry then
									aY.ReleaseM1Pause()
									return
								end
								bA.HoldBlockLock = _T
								aX.FireBlockChain(3, function()
									return not b0.cancelled and aO.AutoParry == _T
								end, b0)
								if type(bT.multiDelays) == "table" and #bT.multiDelays >= 2 then
									local b3 = _mc((bT.multiDelays[2] - bT.multiDelays[1]), 0.12, 0.65)
									_tkw(b3)
									if not b0.cancelled and aO.AutoParry then
										aX.FireBlock(_T)
									end
								else
									_tkw(b2)
								end
								bA.HoldBlockLock = _F
								if bY == "Parry" or bY == "Smart" then
									aX.FireBlock(_F)
								end
								bC.ParryBuffered = _F
								aY.ReleaseM1Pause()
								if bC.ActiveReaction == b0 then
									bC.ActiveReaction = nil
								end
								if aO.AutoCounter and (os.clock() - (aR.LastCounterAt or 0)) > 0.35 then
									aR.LastCounterAt = os.clock()
									_tkd(0.12, function()
										if aO.AutoCounter and not S.Unloaded then
											aX.SendMouseAttack(0, 0.03)
										end
									end)
								end
							end)
							bC.LastStatusText = _sf("Parry %s (%s | %dms)", bO.kind, bT.style, _mf(bS * 1000))
							return _T
						end
						function aZ.StepAutoParry()
							if not aO.AutoParry then
								return
							end
							local bL = bu.char()
							local bM = bu.root()
							if not bL or not bM then
								return
							end
							local bN = os.clock()
							if (bN - (aR.LastParryAt or 0)) < 0.25 then
								return
							end
							if not a5 then
								return
							end
							local bO = _tn(aO.ParryRange) or 18
							for _, bP in _ip(a5:GetPlayers()) do
								if bP ~= bk and not aZ.IsWhitelistedPlayer(bP) then
									local bQ = bu.char(bP)
									local bR = bQ and bu.rootOf(bQ)
									if bQ and bR then
										local bS = (bR.Position - bM.Position).Magnitude
										if bS <= bO then
											local bT = aZ.GetEnemyAttackSignal(bQ)
											if bT then
												local bU, _, bV = aZ.EvaluateEnemyFacing(bQ, bR, bM)
												if bT.omnidirectional or (bU and not bV) then
													if bK(bP, bQ, bR, bT, bS) then
														break
													end
												end
											end
										end
									end
								end
							end
						end
						function aZ.WatchAutoPunishCharacter(bL)
							if not bL or _tf(bL) ~= "Instance" or bC.AutoPunish.Watched[bL] then
								return
							end
							bC.AutoPunish.Watched[bL] = _T
							local bM = bL:GetAttributeChangedSignal("Downed"):Connect(function()
								if bL:GetAttribute("Downed") == _T then
									bC.AutoPunish.Pending[bL] = nil
								end
							end)
							_tin(bl, bM)
						end
						function aZ.UpdateAutoPunish()
							if not aO.AutoPunish then
								return
							end
							local bL = bu.root()
							if not bL then
								return
							end
							local bM = aZ.GetLocalCarryGripState()
							if bM then
								return
							end
							local bN = os.clock()
							if (bN - (aR.LastPunishAt or 0)) < 0.30 then
								return
							end
							local bO = _tn(aO.ParryRange) or 18
							if not a5 then
								return
							end
							for _, bP in _ip(a5:GetPlayers()) do
								if bP ~= bk and not aZ.IsWhitelistedPlayer(bP) then
									local ch = bu.char(bP)
									local bQ = ch and bu.rootOf(ch)
									if ch and bQ then
										aZ.WatchAutoPunishCharacter(ch)
										local bR = ch:GetAttribute("GuardBroken") == _T
										local bS = ch:GetAttribute("Downed") == _T
										local bT = ch:GetAttribute("Stunned") == _T
										if (bR or bS or bT) and (bQ.Position - bL.Position).Magnitude <= bO then
											aR.LastPunishAt = bN
											bC.AutoPunish.LastAttackAt = bN
											bC.AutoPunish.LastTarget = bP
											local bU = _ts(aO.GKPunishMethod or "Smart")
											if bU == "M2" or (bU == "Smart" and bR) then
												aX.SendMouseAttack(1, 0.04)
											elseif bU == "M1 & M2" then
												aX.SendMouseAttack(0, 0.03)
												_tkd(0.14, function()
													if aO.AutoPunish and not S.Unloaded then
														aX.SendMouseAttack(1, 0.04)
													end
												end)
											else
												aX.SendMouseAttack(0, 0.03)
											end
											break
										end
									end
								end
							end
						end
						function aZ.StepCombatProtections()
							local bL = bu.char()
							local bM = bu.hum()
							if aO.NoParryCooldown and bL then
								if bL:GetAttribute("ParryAttackLockout") ~= nil then
									bL:SetAttribute("ParryAttackLockout", _F)
								end
								if bL:GetAttribute("BlockAttackLockout") ~= nil then
									bL:SetAttribute("BlockAttackLockout", _F)
								end
								if bL:GetAttribute("BlockCooldown") ~= nil then
									bL:SetAttribute("BlockCooldown", 0)
								end
							end
							if aO.NoDodgeCooldown and bL then
								if bL:GetAttribute("IFRAMECD") ~= nil then
									bL:SetAttribute("IFRAMECD", 0)
								end
								if bL:GetAttribute("EvasiveCooldownRemaining") ~= nil then
									bL:SetAttribute("EvasiveCooldownRemaining", 0)
								end
							end
							if aO.AntiGlassesKnockoff then
								if bk and bk:GetAttribute("GlassesKnockedOff") == _T then
									bk:SetAttribute("GlassesKnockedOff", _F)
								end
								if bL and bL:GetAttribute("GlassesKnockedOff") == _T then
									bL:SetAttribute("GlassesKnockedOff", _F)
								end
							end
							if aO.GKNoRagdoll and bL and bM then
								if bL:GetAttribute("Ragdoll") == _T then
									bL:SetAttribute("Ragdoll", _F)
								end
								if bM.PlatformStand and not aO.Fly then
									bM.PlatformStand = _F
								end
								if bM:GetState() == Enum.HumanoidStateType.Physics then
									bM:ChangeState(Enum.HumanoidStateType.GettingUp)
								end
							end
							if aO.GKNoStun and bL then
								for _, bN in _ip({ "Stunned", "GrappleWinnerStun", "RpCombatLocked" }) do
									if bL:GetAttribute(bN) == _T then
										bL:SetAttribute(bN, _F)
									end
								end
							end
							if aO.GKNoSlow and bM and not aO.Speedhack and not aO.GKFreecam then
								local bN = bC.NoSlowCache.BaseWalkSpeed or 16
								if bM.WalkSpeed > 0 and bM.WalkSpeed < bN then
									bM.WalkSpeed = bN
								end
							end
							if aO.InfiniteStamina and bL then
								local bN = bL:GetAttribute("Stamina")
								if type(bN) == "number" then
									if bN > 0 then
										bC.StaminaCache.SeenPositive = _T
									end
									local bO = _tn(bL:GetAttribute("MaxStamina")) or 100
									if bN < bO then
										bL:SetAttribute("Stamina", bO)
									end
								end
								for _, bO in _ip(bL:GetChildren()) do
									if
										(bO:IsA("NumberValue") or bO:IsA("IntValue"))
										and bO.Name:lower():find("stamina", 1, _T)
									then
										if bO.Value < 100 then
											bO.Value = 100
										end
									end
								end
							end
							if aO.GKAutoRhythm and bL then
								local bN = bu.getComboCount(bL)
								if bN >= 1 and bL:GetAttribute("CombatAttacking") == _T then
									local bO = _tn(bL:GetAttribute("M1Index")) or 0
									if bO >= 3 and (os.clock() - (bA.LastM1FireAt or 0)) > 0.25 then
										bA.LastM1FireAt = os.clock()
										aX.SendMouseAttack(0, 0.025)
									end
								end
							end
							if bD and type(bD.SetText) == "function" then
								local bN = bC.LastStatusPing > 0 and _sf("%dms", _mf(bC.LastStatusPing)) or "--ms"
								local bO = aO.AutoParry and bC.LastStatusText or "Idle"
								bD:SetText(_sf("Parry: %s | Ping: %s", bO, bN))
							end
						end
						function aZ.ClearRetreatSpot()
							aO.RetreatCFrame = nil
							bp("Retreat Spot", "Cleared saved retreat position", 2, "Info")
						end
						aK.findCombatRemote = function()
							return aX.FindCombatRemote()
						end
						aK.fireBlockRemote = function()
							return aX.FireBlock(_T)
						end
						aK.fireAttackInput = function()
							return aX.SendMouseAttack(0, 0.03)
						end
						aK.installNamecallHook = function()
							return aY.InstallNamecallHook()
						end
						aK.isEnemyFacingMe = function(bL, bM)
							local bN = bL and bL.Parent
							local ok = aZ.EvaluateEnemyFacing(bN, bL, bM)
							return ok
						end
						aK.isCharacterAttacking = function(bL)
							return aZ.GetEnemyAttackSignal(bL) ~= nil
						end
					end
					local bE = {
						Token = 0,
						RerollRunning = _F,
						RollCount = 0,
						LastStyleText = "Style: ?",
						KnownStyles = {
							"Boxing",
							"Capoeira",
							"Hakari",
							"Karate",
							"MuayThai",
							"Striker",
							"Taekwondo",
							"WingChun",
							"Wrestling",
						},
						HairTiers = { "Natural (95%)", "Unnatural/Vibrant (5%)", "White (0.0001%)" },
					}
					aZ.StyleEngine = bE
					local bF = nil
					do
						local function bG(bH, bI)
							local bJ = bu.char()
							if not bJ then
								return
							end
							if bH then
								local bK = _tf(bI) == "Color3" and bI or aO.GKHairColorPick or _cr(220, 90, 140)
								for _, bL in _ip(bJ:GetDescendants()) do
									local bM = bL.Name == "HairColorTexture"
										or (
											bL.Parent
											and bL.Parent:IsA("Accessory")
											and bL.Parent.Name:lower():find("hair", 1, _T) ~= nil
										)
									if bM then
										if bL:IsA("BasePart") then
											if aS[bL] == nil then
												aS[bL] = bL.Color
											end
											bL.Color = bK
										elseif bL:IsA("Texture") or bL:IsA("Decal") then
											if aS[bL] == nil then
												aS[bL] = bL.Color3
											end
											bL.Color3 = bK
										end
									end
								end
							else
								for bK, bL in _pr(aS) do
									if _tf(bK) == "Instance" and bK.Parent then
										if bK:IsA("BasePart") and _tf(bL) == "Color3" then
											bK.Color = bL
										elseif (bK:IsA("Texture") or bK:IsA("Decal")) and _tf(bL) == "Color3" then
											bK.Color3 = bL
										end
									end
								end
								table.clear(aS)
							end
						end
						function bE.AttachHairDescendantWatcher(bH)
							bn("GKHairDescAdded")
							if not bH or _tf(bH) ~= "Instance" then
								return
							end
							bm(
								"GKHairDescAdded",
								bH.DescendantAdded:Connect(function(bI)
									if not aO.GKHairColor then
										return
									end
									if
										bI.Name ~= "HairColorTexture"
										and not (
											bI.Parent
											and bI.Parent:IsA("Accessory")
											and bI.Parent.Name:lower():find("hair", 1, _T)
										)
									then
										return
									end
									bE.Token += 1
									local bJ = bE.Token
									task.defer(function()
										if bJ ~= bE.Token or not aO.GKHairColor then
											return
										end
										bG(_T, aO.GKHairColorPick)
									end)
								end)
							)
							if aO.GKHairColor then
								task.defer(function()
									bG(_T, aO.GKHairColorPick)
								end)
							end
						end
						aK.applyHairColor = bG
						function bE.ReadStyleSnapshot()
							local bH = bu.char()
							local bI = aZ.GetCombatStyleName(bH) or "-"
							local bJ = aZ.GetLocalAttackSpeedMultiplier(bH)
							local bK = aZ.GetStyleTimingProfile(bH, "M1")
							local bL = aZ.GetStyleTimingProfile(bH, "M2")
							local bM = bu.getComboCount(bH)
							local bN = _sf(
								"Style: %s | Spd: %.2fx | M1: %.2fs | M2: %.2fs | Combo: %d",
								_ts(bI),
								bJ,
								bK.delay,
								bL.delay,
								bM
							)
							bE.LastStyleText = bN
							if bF and type(bF.SetText) == "function" then
								bF:SetText(bN)
							end
							return { style = bI, speedMult = bJ, m1Delay = bK.delay, m2Delay = bL.delay, combo = bM, summary = bN }
						end
						function bE.RollOnce(bH, bI)
							local bJ = _ts(bH or aO.GKRerollName or "Style")
							local bK = aX.FindRerollRemote()
							if not bK then
								return _F, "reroll remote not found"
							end
							bE.RollCount += 1
							if bK:IsA("RemoteFunction") then
								return aX.Invoke(bK, { Type = bJ, Action = "Reroll", Target = bI })
							end
							return aX.Fire(bK, { Type = bJ, Action = "Reroll", Target = bI })
						end
						function bE.StopAllRerolls()
							aO.GKReroll = _F
							bE.RerollRunning = _F
							if aL and aL.Toggles and aL.Toggles.GKReroll and aL.Toggles.GKReroll.SetValue then
								_pc(aL.Toggles.GKReroll.SetValue, aL.Toggles.GKReroll, _F)
							elseif aL and aL.Options and aL.Options.GKReroll and aL.Options.GKReroll.SetValue then
								_pc(aL.Options.GKReroll.SetValue, aL.Options.GKReroll, _F)
							end
							bp("Rerolls", "All rerolls stopped", 3, "Info")
						end
						function bE.StartAutoReroll()
							if bE.RerollRunning then
								return
							end
							bE.RerollRunning = _T
							bE.RollCount = 0
							_tks(function()
								while aO.GKReroll and not S.Unloaded and not (aL and aL.Unloaded) do
									local bH = bu.trim(_ts(aO.GKRerollTarget or "")):lower()
									local bI = bE.ReadStyleSnapshot()
									if #bH > 0 and bI.style:lower():find(bH, 1, _T) then
										bp(
											"Reroll Hit",
											_sf("%s: %s (%d rolls)", _ts(aO.GKRerollName), bI.style, bE.RollCount),
											5,
											"Success"
										)
										aO.GKReroll = _F
										break
									end
									local ok, bJ = bE.RollOnce(aO.GKRerollName, aO.GKRerollTarget)
									if not ok then
										bp("Reroll", "Stopped: " .. _ts(bJ), 3, "Error")
										aO.GKReroll = _F
										break
									end
									_tkw(_mc(_tn(aO.GKRerollDelay) or 0.45, 0.15, 3.0))
								end
								bE.RerollRunning = _F
							end)
						end
						function bE.StepSpinbot(dt)
							if not aO.GKSpinbot then
								return
							end
							local bH = bu.root()
							if bH and bu.alive() then
								local bI = _tn(aO.GKSpinSpeed) or 720
								bH.CFrame = bH.CFrame * _ca(0, _mr(bI * (dt or 0.016)), 0)
							end
						end
						function bE.StepAnimationSpeed()
							if not aO.GKAnimSpeed then
								return
							end
							local bH = bu.hum()
							local bI = bH and bH:FindFirstChildOfClass("Animator")
							if not bI then
								return
							end
							local bJ = _mc(_tn(aO.GKAnimSpeedValue) or 1, 0.1, 5)
							for _, bK in _ip(bI:GetPlayingAnimationTracks()) do
								_pc(bK.AdjustSpeed, bK, bJ)
							end
						end
						if bk then
							if bk.Character then
								bE.AttachHairDescendantWatcher(bk.Character)
							end
							bm(
								"Gakuran_CharAddedStyle",
								bk.CharacterAdded:Connect(function(bH)
									task.defer(function()
										if not S.Unloaded then
											bE.AttachHairDescendantWatcher(bH)
											bE.ReadStyleSnapshot()
										end
									end)
								end)
							)
						end
					end
					do
						local bG = aN.ParryTab
						local bH = aN.StyleTab
						if bG and bo("GKParryPriority") then
							local bI = bG:AddGroupbox("Parry Timing & Evasive", "crosshair")
							bD = bI:AddLabel("Parry: Idle | Ping: --ms")
							bI:AddDropdown("GKParryPriority", {
								Text = "Parry Priority",
								Values = { "Smart", "Parry", "Block", "Evasive" },
								Default = aO.GKParryPriority or "Smart",
								Callback = function(bJ)
									if type(bJ) == "string" then
										aO.GKParryPriority = bJ
										bC.Priority = bJ
									end
								end,
							})
							if bo("GKParryFacing") then
								bI:AddDropdown("GKParryFacing", {
									Text = "Facing Strictness",
									Values = { "Loose", "Normal", "Strict", "Face Target Only" },
									Default = aO.GKParryFacing or "Normal",
									Callback = function(bJ)
										if type(bJ) == "string" then
											aO.GKParryFacing = bJ
											bC.FacingMode = bJ
										end
									end,
								})
							end
							if bo("GKParryPauseM1") then
								bI:AddToggle("GKParryPauseM1", {
									Text = "Pause M1 For Parry",
									Description = "Holds your punches so the parry lands",
									Default = aO.GKParryPauseM1 ~= _F,
									Callback = function(bJ)
										aO.GKParryPauseM1 = bJ == _T
										bC.PauseM1 = bJ == _T
										if bJ then
											aY.InstallM1InputGuard()
										else
											aY.ReleaseM1Pause()
										end
									end,
								})
							end
							if bo("GKPerfectTiming") then
								bI:AddToggle("GKPerfectTiming", {
									Text = "Style & Ping Timing",
									Description = "Compensates M1/M2 hitbox delays with live ping",
									Default = aO.GKPerfectTiming ~= _F,
									Callback = function(bJ)
										aO.GKPerfectTiming = bJ == _T
										bC.PerfectTiming = bJ == _T
									end,
								})
							end
							if bo("GKParryEvasiveMode") then
								bI:AddDropdown("GKParryEvasiveMode", {
									Text = "Evasive Mode",
									Description = "Which hits you dodge",
									Values = { "Off", "On Cooldown", "M2 Only", "Fallback", "Always" },
									Default = aO.GKParryEvasiveMode or "On Cooldown",
									Callback = function(bJ)
										if type(bJ) == "string" then
											aO.GKParryEvasiveMode = bJ
											bC.EvasiveMode = bJ
										end
									end,
								})
							end
							if bo("GKParryEvasiveDir") then
								bI:AddDropdown("GKParryEvasiveDir", {
									Text = "Evasive Direction",
									Description = "Which way you dodge",
									Values = { "Smart", "Back", "Left", "Right", "Random" },
									Default = aO.GKParryEvasiveDir or "Smart",
									Callback = function(bJ)
										if type(bJ) == "string" then
											aO.GKParryEvasiveDir = bJ
											bC.EvasiveDir = bJ
										end
									end,
								})
							end
							if bo("GKPunishMethod") then
								bI:AddDropdown("GKPunishMethod", {
									Text = "Punish With",
									Values = { "Smart", "M1", "M2", "M1 & M2" },
									Default = aO.GKPunishMethod or "Smart",
									Callback = function(bJ)
										if type(bJ) == "string" then
											aO.GKPunishMethod = bJ
											bC.PunishMethod = bJ
										end
									end,
								})
							end
							if bo("GKParryWhitelist") then
								bI:AddInput("GKParryWhitelist", {
									Text = "Parry Whitelist",
									Description = "Comma separated usernames to leave off",
									Placeholder = "player1, player2",
									Default = aO.GKParryWhitelist or "",
									Callback = function(bJ)
										aO.GKParryWhitelist = _ts(bJ or "")
										aZ.RefreshAutoParryWhitelist(aO.GKParryWhitelist)
									end,
								})
							end
						end
						if bG and bo("GKNoRagdoll") then
							local bI = bG:AddGroupbox("Status Guards & Rhythm", "shield-alert")
							bI:AddToggle("GKNoRagdoll", {
								Text = "No Ragdoll",
								Default = _F,
								Callback = function(bJ)
									aO.GKNoRagdoll = bJ == _T
								end,
							})
							if bo("GKNoStun") then
								bI:AddToggle("GKNoStun", {
									Text = "No Stun",
									Default = _F,
									Callback = function(bJ)
										aO.GKNoStun = bJ == _T
									end,
								})
							end
							if bo("GKNoSlow") then
								bI:AddToggle("GKNoSlow", {
									Text = "No Slow",
									Description = "Keep moving at full speed when slowed",
									Default = _F,
									Callback = function(bJ)
										aO.GKNoSlow = bJ == _T
										if bJ then
											local bK = bu.hum()
											if bK and bK.WalkSpeed >= 16 then
												bC.NoSlowCache.BaseWalkSpeed = bK.WalkSpeed
											end
										end
									end,
								})
							end
							if bo("InfiniteStamina") then
								bI:AddToggle("InfiniteStamina", {
									Text = "Infinite Stamina",
									Description = "Your stamina stays full",
									Default = _F,
									Callback = function(bJ)
										aO.InfiniteStamina = bJ == _T
									end,
								})
							end
							if bo("GKAutoRhythm") then
								bI:AddToggle("GKAutoRhythm", {
									Text = "Auto Rhythm",
									Description = "Assists combo continuation timing",
									Default = _F,
									Callback = function(bJ)
										aO.GKAutoRhythm = bJ == _T
									end,
								})
							end
							bI:AddButton({
								Text = "Clear Retreat Spot",
								Description = "Forgets your retreat spot",
								Callback = function()
									aZ.ClearRetreatSpot()
								end,
							})
						end
						if bH and bo("GKReroll") then
							local bI = bH:AddGroupbox("Style Inspector & Reroll", "dice-5")
							bF = bI:AddLabel(bE.LastStyleText)
							if bo("GKRerollName") then
								bI:AddDropdown("GKRerollName", {
									Text = "Reroll Type",
									Values = { "Style", "HairColor", "Clan" },
									Default = aO.GKRerollName or "Style",
									Callback = function(bJ)
										if type(bJ) == "string" then
											aO.GKRerollName = bJ
										end
									end,
								})
							end
							if bo("GKRerollTarget") then
								bI:AddDropdown("GKRerollTarget", {
									Text = "Target Style / Tier",
									Values = {
										"Boxing",
										"Capoeira",
										"Hakari",
										"Karate",
										"MuayThai",
										"Striker",
										"Taekwondo",
										"WingChun",
										"Wrestling",
										"Natural (95%)",
										"Unnatural/Vibrant (5%)",
										"White (0.0001%)",
									},
									Default = aO.GKRerollTarget or "Hakari",
									Callback = function(bJ)
										if type(bJ) == "string" then
											aO.GKRerollTarget = bJ
										end
									end,
								})
							end
							bI:AddToggle("GKReroll", {
								Text = "Auto Reroll",
								Description = "Rolls your fighting style or hair colour until target hits",
								Default = _F,
								Callback = function(bJ)
									aO.GKReroll = bJ == _T
									if bJ then
										bE.StartAutoReroll()
									end
								end,
							})
							if bo("GKRerollDelay") then
								bI:AddSlider("GKRerollDelay", {
									Text = "Reroll Delay (s)",
									Default = 0.45,
									Min = 0.15,
									Max = 2.0,
									Decimals = 2,
									Callback = function(bJ)
										aO.GKRerollDelay = _tn(bJ) or 0.45
									end,
								})
							end
							bI:AddButton({
								Text = "Refresh Style Stats",
								Callback = function()
									local bJ = bE.ReadStyleSnapshot()
									bp("Style", bJ.summary, 3, "Info")
								end,
							})
							bI:AddButton({
								Text = "Roll Once",
								Callback = function()
									local ok, bJ = bE.RollOnce(aO.GKRerollName, aO.GKRerollTarget)
									if not ok then
										bp("Reroll", _ts(bJ), 3, "Error")
									end
								end,
							})
							bI:AddButton({
								Text = "Stop All Rerolls",
								Description = "Stops every reroll",
								Callback = function()
									bE.StopAllRerolls()
								end,
							})
						end
						if bH and bo("GKSpinbot") then
							local bI = bH:AddGroupbox("Spin & Animation Speed", "zap")
							bI:AddToggle("GKSpinbot", {
								Text = "Spinbot",
								Description = "Spins your character around",
								Default = _F,
								Callback = function(bJ)
									aO.GKSpinbot = bJ == _T
								end,
							})
							if bo("GKSpinSpeed") then
								bI:AddSlider("GKSpinSpeed", {
									Text = "Spin Speed",
									Description = "How fast you spin",
									Default = 720,
									Min = 90,
									Max = 2500,
									Decimals = 0,
									Callback = function(bJ)
										aO.GKSpinSpeed = _tn(bJ) or 720
									end,
								})
							end
							if bo("GKAnimSpeed") then
								bI:AddToggle("GKAnimSpeed", {
									Text = "Custom Anim Speed",
									Description = "Plays your animations faster or slower",
									Default = _F,
									Callback = function(bJ)
										aO.GKAnimSpeed = bJ == _T
									end,
								})
							end
							if bo("GKAnimSpeedValue") then
								bI:AddSlider("GKAnimSpeedValue", {
									Text = "Animation Speed",
									Default = 1.0,
									Min = 0.2,
									Max = 3.0,
									Decimals = 1,
									Callback = function(bJ)
										aO.GKAnimSpeedValue = _tn(bJ) or 1.0
									end,
								})
							end
						end
					end
					do
						if bk then
							local bG, bH = _pc(function()
								return bk.Chatted
							end)
							if bG and bH then
								bm(
									"Gakuran_LocalChatted",
									bH:Connect(function(bI)
										if type(bI) ~= "string" then
											return
										end
										local bJ = bu.trim(bI):lower()
										if bJ == "/stopreroll" then
											bE.StopAllRerolls()
										elseif bJ == "/parrystatus" then
											bp("Parry Engine", bC.LastStatusText, 3, "Info")
										elseif bJ == "/retreatspot" then
											local r = bu.root()
											if r then
												aO.RetreatCFrame = r.CFrame
												bp("Retreat Spot", "Saved current position", 3, "Success")
											end
										end
									end)
								)
							end
						end
						if be then
							local bG, bH = _pc(function()
								return be.MenuOpened
							end)
							if bG and bH then
								bm(
									"Gakuran_MenuOpened",
									bH:Connect(function()
										aZ.CancelReaction("menu opened")
										if aO.GKReroll then
											bE.StopAllRerolls()
										end
									end)
								)
							end
						end
					end
					aY.Exec = br
					aY.Maid = bs
					aY.Sched = bt
					aY.Util = bu
					aY.Files = bw
					local bG = bs.new()
					aY.ModuleMaid = bG
					do
						local bH = 0
						_tin(S.StepHooks, {
							name = "GakuranParryCombatAndStyleStep",
							fn = function(dt)
								if S.Unloaded or (aL and aL.Unloaded) then
									return
								end
								bt.step(dt)
								if aO.AntiKick or aO.AntiGlassesKnockoff or aO.RemoteSpyEnabled or aO.AutoParry then
									if not bA.NamecallInstalled then
										aY.InstallNamecallHook()
									end
								end
								if aO.AutoParry and aO.GKPerfectTiming then
									aZ.StepAutoParry()
								end
								if aO.AutoPunish then
									aZ.UpdateAutoPunish()
								end
								aZ.StepCombatProtections()
								bE.StepSpinbot(dt)
								bE.StepAnimationSpeed()
								local bI = os.clock()
								if (bI - bH) >= 1.5 then
									bH = bI
									bE.ReadStyleSnapshot()
								end
							end,
						})
					end
					_tin(S.UnloadHooks, function()
						aO.AutoParry = _F
						aO.AutoPunish = _F
						aO.GKNoRagdoll = _F
						aO.GKNoStun = _F
						aO.GKNoSlow = _F
						aO.InfiniteStamina = _F
						aO.GKAutoRhythm = _F
						aO.GKReroll = _F
						aO.GKSpinbot = _F
						aO.GKAnimSpeed = _F
						aO.RemoteSpyEnabled = _F
						aZ.CancelReaction("unload")
						bE.RerollRunning = _F
						bt.clear()
						_pc(aY.RestoreM1InputGuard)
						_pc(aY.UninstallNamecallHook)
						_pc(aY.RestoreAllFunctionHooks)
						_pc(aY.RestoreAllConnections)
						_pc(aK.applyHairColor, _F, aO.GKHairColorPick)
						for _, c in _ip(bl) do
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
						table.clear(bl)
						bn("Gakuran_RSRemoteAdded")
						bn("Gakuran_GKHairDescAdded")
						bn("Gakuran_CharAddedStyle")
						bn("Gakuran_LocalChatted")
						bn("Gakuran_MenuOpened")
						_pc(function()
							bG:Destroy()
						end)
						table.clear(bx)
						table.clear(by)
					end)
					_tks(function()
						aV("GakuranInitWarmup", function()
							aZ.RefreshAutoParryWhitelist(aO.GKParryWhitelist)
							aY.LoadGakuranCombatModules()
							bE.ReadStyleSnapshot()
							if aO.AntiKick or aO.AntiGlassesKnockoff then
								aY.InstallNamecallHook()
							end
						end)
					end)
				end
			end)()
			if type(aJ) == "function" then
				aJ(aI)
			end
		end
		do
			local aJ = (function()
				return function(aK)
					if type(aK) ~= "table" then
						return
					end
					local aL = aK.Library
					local aM = aK.Window
					local aN = aK.Tabs or {}
					local S = aK.S or {}
					local aO = aK.State or {}
					local aP = aK.Connections or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.State = S.State or aO
					S.Connections = S.Connections or aP
					aK.S = S
					local aQ = aK.MoveExt or {}
					local aR = aK.VisualsExt or {}
					aK.MoveExt = aQ
					aK.VisualsExt = aR
					local aS = aK.CLEAN_SLUG or "Gakuran"
					local aT = aK.WarnedTags or {}
					local aU = aK.safeCall
						or function(aV, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, aW, aX = _pc(fn, ...)
							if not ok and not aT[aV] then
								aT[aV] = _T
								warn("[KatalystHub:" .. _ts(aS) .. ":M02:" .. _ts(aV) .. "] " .. _ts(aW))
							end
							return ok, aW, aX
						end
					local function aV(aW)
						if game and type(game.GetService) == "function" then
							local ok, aX = _pc(game.GetService, game, aW)
							if ok and aX then
								return aX
							end
						end
						return nil
					end
					local aW = {
						Players = aK.Players or aV("Players"),
						ReplicatedStorage = aK.ReplicatedStorage or aV("ReplicatedStorage"),
						RunService = aK.RunService or aV("RunService"),
						UserInputService = aK.UserInputService or aV("UserInputService"),
						Lighting = aK.Lighting or aV("Lighting"),
						TeleportService = aK.TeleportService or aV("TeleportService"),
						HttpService = aK.HttpService or aV("HttpService"),
						VirtualUser = aK.VirtualUser or aV("VirtualUser"),
						VirtualInputManager = aK.VirtualInputManager or aV("VirtualInputManager"),
						TweenService = aK.TweenService or aV("TweenService"),
						GuiService = aV("GuiService"),
						CoreGui = aV("CoreGui"),
						Stats = aV("Stats"),
						GroupService = aV("GroupService"),
						ScriptContext = aV("ScriptContext"),
						LogService = aV("LogService"),
						TextChatService = aV("TextChatService"),
						CollectionService = aV("CollectionService"),
					}
					local aX = aK.LocalPlayer or (aW.Players and aW.Players.LocalPlayer)
					local function aY(aZ)
						if not aL then
							return _F
						end
						local a0 = aL.Options
						local a3 = aL.Toggles
						return (a0 == nil or a0[aZ] == nil) and (a3 == nil or a3[aZ] == nil)
					end
					local function aZ(a0, a3)
						if type(aO) == "table" and aO[a0] ~= nil then
							return aO[a0]
						end
						if aL and aL.Flags and aL.Flags[a0] ~= nil then
							return aL.Flags[a0]
						end
						if aL and aL.Options and type(aL.Options[a0]) == "table" and aL.Options[a0].Value ~= nil then
							return aL.Options[a0].Value
						end
						if aL and aL.Toggles and type(aL.Toggles[a0]) == "table" and aL.Toggles[a0].Value ~= nil then
							return aL.Toggles[a0].Value
						end
						return a3
					end
					local function a0(a3, a4, a5, a6)
						if aL and type(aL.Notify) == "function" then
							_pc(function()
								aL:Notify({
									Title = _ts(a3 or "Gakuran"),
									Description = _ts(a4 or ""),
									Time = _tn(a5) or 3,
									Duration = _tn(a5) or 3,
									Type = a6,
								})
							end)
						end
					end
					local function a3(a4, fn)
						for _, a5 in _ip(S.StepHooks) do
							if type(a5) == "table" and a5.name == a4 then
								a5.fn = fn
								return
							end
						end
						_tin(S.StepHooks, { name = a4, fn = fn })
					end
					local function a4(a5, fn)
						for _, a6 in _ip(S.RenderHooks) do
							if type(a6) == "table" and a6.name == a5 then
								a6.fn = fn
								return
							end
						end
						_tin(S.RenderHooks, { name = a5, fn = fn })
					end
					local function a5(fn)
						if type(fn) == "function" then
							_tin(S.UnloadHooks, fn)
						end
					end
					local H = {}
					local RT = {
						ModConns = {},
						TempConns = {},
						StartTime = os.clock(),
						Sched = { jobs = {} },
						SavedProps = {},
						SavedOriginals = aK.SavedOriginals or {},
						AreaPartMap = aK.AreaPartMap or {},
						AreaMeta = {},
						SavedSpot = nil,
						Spectate = { Active = _F, TargetName = "", OrigSubject = nil, OrigType = nil },
						Teleporting = _F,
						Halloween = {
							Active = _F,
							Counts = { Doors = 0, Prompts = 0 },
							Cooldowns = {},
							StatusLabel = nil,
							LastRunAt = 0,
							Busy = _F,
						},
						Basketball = { LastReleaseAt = 0, StatusLabel = nil, Hoops = {}, LastHoopScan = 0 },
						Chess = {
							TrackedTurn = nil,
							LastFEN = nil,
							LastBoard = nil,
							LastBestMove = nil,
							Thinking = _F,
							LastThoughtAt = 0,
							LastStatus = "Idle",
							StatusLabel = nil,
							BestMoveLabel = nil,
							HighlightParts = {},
							InternalMoveFn = nil,
							EventBound = _F,
						},
						Move = {
							SpinAngle = 0,
							HeadlessSaved = {},
							NoclipSaved = {},
							FrozenCF = nil,
							AntiFlingCleaned = {},
							LastInstantRespawnAt = 0,
							LastFlyMode = "BodyVelocity",
							CFrameFlyPos = nil,
						},
						Esp = {
							Holder = nil,
							Cache = {},
							WorldCache = {},
							CustomCache = {},
							Whitelist = {},
							DrawingAvailable = nil,
							FontCache = {},
							LastScanAt = 0,
							StatusLabel = nil,
						},
						Camera = {
							FreecamActive = _F,
							FreecamCF = nil,
							FreecamYaw = 0,
							FreecamPitch = 0,
							SavedFOV = nil,
							SavedMaxZoom = nil,
							HiddenPlayers = {},
							HideScreenGui = nil,
							HideScreenLabel = nil,
							FPSValue = 60,
							FPSFrames = 0,
							FPSLastAt = os.clock(),
							PerfLabel = nil,
						},
						Utility = {
							AntiKickHooked = _F,
							AntiKickOrig = nil,
							AutoRejoinBound = _F,
							StaffAlerted = {},
							LegacyAlerted = {},
							CombatAlerted = {},
							ChatSpyGui = nil,
							ChatSpyList = nil,
							ChatLines = {},
							ChatBound = _F,
							ServerEntries = {},
							ServerMap = {},
							RecentServers = {},
							RecentMap = {},
							SelectedServer = "",
							SelectedRecent = "",
							HopTimer = { Active = _F, Deadline = 0, Gen = 0, Label = nil },
							WebhookBucket = { Used = {}, PerMinute = 10 },
							IdleLastPulseAt = os.clock(),
							ErrorSuppressed = _F,
						},
					}
					do
						local function a6(a7)
							if type(a7) ~= "string" then
								return nil
							end
							if type(_G) == "table" then
								local a8 = _rg(_G, a7)
								if a8 ~= nil then
									return a8
								end
								local a9 = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
								if type(a9) == "function" then
									local ok, a_ = _pc(a9)
									if ok and type(a_) == "table" then
										local ba = _rg(a_, a7)
										if ba ~= nil then
											return ba
										end
									end
								end
							end
							local a8 = _rg(_G, "getfenv")
							if type(a8) == "function" then
								local a9, a_ = _pc(a8, 0)
								if a9 and type(a_) == "table" then
									local ba = _rg(a_, a7)
									if ba ~= nil then
										return ba
									end
								end
							end
							return nil
						end
						H.resolveExecGlobal = a6
						function H.getExecEnv()
							local a7 = a6("getgenv")
							if type(a7) == "function" then
								local ok, a8 = _pc(a7)
								if ok and type(a8) == "table" then
									return a8
								end
							end
							return _G
						end
						function H.now()
							return os.clock()
						end
						function H.getWorkspace()
							if workspace ~= nil then
								return workspace
							end
							return aV("Workspace")
						end
						function H.getCamera()
							local ws = H.getWorkspace()
							if ws then
								local ok, a7 = _pc(function()
									return ws.CurrentCamera
								end)
								if ok then
									return a7
								end
							end
							return nil
						end
						function H.safeFindFirstChild(a7, a8, a9)
							if _tf(a7) ~= "Instance" or type(a7.FindFirstChild) ~= "function" then
								return nil
							end
							local ok, a_ = _pc(a7.FindFirstChild, a7, a8, a9 == _T)
							if ok then
								return a_
							end
							return nil
						end
						function H.safeFindFirstChildOfClass(a7, a8)
							if _tf(a7) ~= "Instance" or type(a7.FindFirstChildOfClass) ~= "function" then
								return nil
							end
							local ok, a9 = _pc(a7.FindFirstChildOfClass, a7, a8)
							if ok then
								return a9
							end
							return nil
						end
						function H.safeFindFirstChildWhichIsA(a7, a8, a9)
							if _tf(a7) ~= "Instance" or type(a7.FindFirstChildWhichIsA) ~= "function" then
								return nil
							end
							local ok, a_ = _pc(a7.FindFirstChildWhichIsA, a7, a8, a9 == _T)
							if ok then
								return a_
							end
							return nil
						end
						function H.getCharacter(a7)
							local a8 = a7 or aX
							if _tf(a8) ~= "Instance" then
								return nil
							end
							local ok, a9 = _pc(function()
								return a8.Character
							end)
							if ok then
								return a9
							end
							return nil
						end
						function H.getHumanoid(a7)
							local a8 = nil
							if _tf(a7) == "Instance" then
								if a7:IsA("Player") then
									a8 = H.getCharacter(a7)
								else
									a8 = a7
								end
							else
								a8 = H.getCharacter(aX)
							end
							return H.safeFindFirstChildOfClass(a8, "Humanoid")
						end
						function H.getRoot(a7)
							local a8 = nil
							if _tf(a7) == "Instance" then
								if a7:IsA("Player") then
									a8 = H.getCharacter(a7)
								else
									a8 = a7
								end
							else
								a8 = H.getCharacter(aX)
							end
							if not a8 then
								return nil
							end
							return H.safeFindFirstChild(a8, "HumanoidRootPart")
								or H.safeFindFirstChild(a8, "Torso")
								or H.safeFindFirstChild(a8, "UpperTorso")
								or a8.PrimaryPart
						end
						function H.getAnimator(a7)
							local a8 = H.getHumanoid(a7)
							return H.safeFindFirstChildOfClass(a8, "Animator")
						end
						function H.isAlive(a7)
							local a8 = H.getHumanoid(a7)
							return a8 ~= nil and a8.Health > 0
						end
						function H.isSeatedInObject(a7)
							local a8 = H.getHumanoid(aX)
							if not a8 or _tf(a7) ~= "Instance" then
								return _F
							end
							if a7:IsA("Seat") or a7:IsA("VehicleSeat") then
								return a7.Occupant == a8
							end
							local ok, a9 = _pc(a7.GetDescendants, a7)
							if ok and type(a9) == "table" then
								for _, a_ in _ip(a9) do
									if (a_:IsA("Seat") or a_:IsA("VehicleSeat")) and a_.Occupant == a8 then
										return _T
									end
								end
							end
							return _F
						end
						function H.formatEntityName(a7)
							if _tf(a7) ~= "Instance" then
								return _ts(a7)
							end
							if a7 == aX or a7 == H.getCharacter(aX) then
								return "me"
							end
							if aW.Players and type(aW.Players.GetPlayerFromCharacter) == "function" then
								local ok, a8 = _pc(aW.Players.GetPlayerFromCharacter, aW.Players, a7)
								if ok and a8 then
									return a8 == aX and "me" or "a player"
								end
							end
							return a7.Name
						end
						function H.trackConn(a7, a8)
							if a7 and RT.ModConns[a7] then
								local a9 = RT.ModConns[a7]
								_pc(function()
									a9:Disconnect()
								end)
								RT.ModConns[a7] = nil
							end
							if a8 then
								if a7 then
									RT.ModConns[a7] = a8
								else
									_tin(RT.TempConns, a8)
								end
							end
							return a8
						end
						function H.dropConn(a7)
							if a7 and RT.ModConns[a7] then
								local a8 = RT.ModConns[a7]
								RT.ModConns[a7] = nil
								_pc(function()
									a8:Disconnect()
								end)
							end
						end
						function H.ensureFolder(a7)
							local a8 = a6("isfolder")
							local a9 = a6("makefolder")
							if type(a8) ~= "function" or type(a9) ~= "function" then
								return _F
							end
							local a_ = ""
							for ba in _ts(a7 or ""):gmatch("[^/\\]+") do
								a_ = a_ == "" and ba or (a_ .. "/" .. ba)
								_pc(function()
									if not a8(a_) then
										a9(a_)
									end
								end)
							end
							return _T
						end
						function H.readJSON(a7)
							local a8 = a6("isfile")
							local a9 = a6("readfile")
							if type(a9) ~= "function" or not aW.HttpService then
								return nil
							end
							if type(a8) == "function" then
								local a_, ba = _pc(a8, a7)
								if not a_ or not ba then
									return nil
								end
							end
							local a_, ba = _pc(a9, a7)
							if not a_ or type(ba) ~= "string" or ba == "" then
								return nil
							end
							local bc, bd = _pc(aW.HttpService.JSONDecode, aW.HttpService, ba)
							if bc then
								return bd
							end
							return nil
						end
						function H.writeJSON(a7, a8)
							local a9 = a6("writefile")
							if type(a9) ~= "function" or not aW.HttpService then
								return _F
							end
							local a_ = _ts(a7):match("^(.*)[/\\]")
							if a_ and a_ ~= "" then
								H.ensureFolder(a_)
							end
							local ba, bc = _pc(aW.HttpService.JSONEncode, aW.HttpService, a8)
							if not ba or type(bc) ~= "string" then
								return _F
							end
							local bd = _pc(a9, a7, bc)
							return bd
						end
						function H.schedEvery(a7, a8, fn)
							RT.Sched.jobs[a7] = { every = _tn(a8) or 0.25, due = 0, busy = _F, warned = _F, fn = fn }
						end
						function H.schedStop(a7)
							RT.Sched.jobs[a7] = nil
						end
						function H.schedStep(dt)
							local a7 = os.clock()
							for a8, a9 in _pr(RT.Sched.jobs) do
								if a9.due <= a7 and not a9.busy then
									a9.due = a7 + a9.every
									a9.busy = _T
									local ok, a_ = _pc(a9.fn, dt)
									a9.busy = _F
									if not ok and not a9.warned then
										a9.warned = _T
										warn("[KatalystHub:" .. _ts(aS) .. ":Sched:" .. _ts(a8) .. "] " .. _ts(a_))
									end
								end
							end
						end
						function H.saveProp(a7, a8, a9)
							if _tf(a8) ~= "Instance" then
								return
							end
							local a_ = RT.SavedProps[a7]
							if not a_ then
								a_ = {}
								RT.SavedProps[a7] = a_
							end
							local ba = a_[a8]
							if not ba then
								ba = {}
								a_[a8] = ba
							end
							if ba[a9] == nil then
								local ok, bc = _pc(function()
									return a8[a9]
								end)
								if ok then
									ba[a9] = bc
								end
							end
						end
						function H.restoreProps(a7)
							local a8 = H.getCamera()
							for a9, a_ in _pr(RT.SavedProps) do
								if a7 == nil or a9 == a7 then
									for ba, bc in _pr(a_) do
										if _tf(ba) == "Instance" and (ba.Parent ~= nil or ba == a8) then
											for bd, be in _pr(bc) do
												_pc(function()
													ba[bd] = be
												end)
											end
										end
									end
									RT.SavedProps[a9] = nil
								end
							end
						end
						function H.resolveMirrorInstance(a7, a8, a9)
							if a7 == a8 then
								return a9
							end
							if _tf(a7) ~= "Instance" or _tf(a8) ~= "Instance" or _tf(a9) ~= "Instance" then
								return nil
							end
							local a_ = {}
							local ba = a7
							while ba and ba ~= a8 do
								_tin(a_, 1, ba)
								ba = ba.Parent
							end
							if ba ~= a8 then
								return nil
							end
							local bc = a9
							for _, bd in _ip(a_) do
								local be = nil
								for _, bf in _ip(bc:GetChildren()) do
									if bf.Name == bd.Name and bf.ClassName == bd.ClassName then
										be = bf
										break
									end
								end
								if not be then
									return nil
								end
								bc = be
							end
							return bc
						end
						function H.firePrompt(a7)
							if _tf(a7) ~= "Instance" then
								return _F
							end
							local a8 = a7:IsA("ProximityPrompt") and a7
								or H.safeFindFirstChildWhichIsA(a7, "ProximityPrompt", _T)
							if not a8 then
								return _F
							end
							local a9 = a6("fireproximityprompt")
							if type(a9) == "function" then
								local ok = _pc(a9, a8)
								if ok then
									return _T
								end
							end
							if aW.VirtualInputManager then
								local kc = a8.KeyboardKeyCode or Enum.KeyCode.E
								local a_ = _mx(0.05, (a8.HoldDuration or 0) + 0.05)
								_pc(function()
									aW.VirtualInputManager:SendKeyEvent(_T, kc, _F, game)
									_tkw(a_)
									aW.VirtualInputManager:SendKeyEvent(_F, kc, _F, game)
								end)
								return _T
							end
							return _F
						end
						function H.getPlayerNames(a7)
							local a8 = {}
							if not aW.Players then
								return a8
							end
							for _, a9 in _ip(aW.Players:GetPlayers()) do
								if a7 or a9 ~= aX then
									_tin(a8, a9.Name)
								end
							end
							table.sort(a8)
							return a8
						end
						function H.findPlayerByName(a7)
							if not aW.Players or type(a7) ~= "string" or a7 == "" then
								return nil
							end
							local a8 = H.safeFindFirstChild(aW.Players, a7)
							if a8 and a8:IsA("Player") then
								return a8
							end
							local a9 = a7:lower()
							for _, a_ in _ip(aW.Players:GetPlayers()) do
								if a_.Name:lower() == a9 or a_.DisplayName:lower() == a9 then
									return a_
								end
							end
							return nil
						end
						function H.getPingMs()
							if aW.Stats and aW.Stats.Network then
								local ok, a7 = _pc(function()
									local a8 = aW.Stats.Network:FindFirstChild("ServerStatsItem")
									local dp = a8 and a8:FindFirstChild("Data Ping")
									return dp and dp:GetValue() or 0
								end)
								if ok and type(a7) == "number" then
									return _mf(a7 + 0.5)
								end
							end
							return 0
						end
						function H.dumpHierarchySummary()
							local a7 = {}
							local a8 = 0
							local function a9(a_)
								if a8 > 2400 then
									return _F
								end
								a8 = a8 + #a_ + 1
								_tin(a7, a_)
								return _T
							end
							local function a_(ba, bc)
								local ok, bd = _pc(ba.GetChildren, ba)
								if not ok or type(bd) ~= "table" then
									return _T
								end
								if #bd > 80 then
									return a9(ba:GetFullName() .. ": " .. _ts(#bd) .. " things inside")
								end
								for _, be in _ip(bd) do
									if be:IsA("ModuleScript") then
										if not a9(be:GetFullName() .. " (module)") then
											return _F
										end
									elseif (be:IsA("Folder") or be:IsA("Configuration")) and bc < 3 then
										if not a_(be, bc + 1) then
											return _F
										end
									end
								end
								return _T
							end
							if aW.ReplicatedStorage then
								a_(aW.ReplicatedStorage, 1)
							end
							local ws = H.getWorkspace()
							if ws then
								local ba = {}
								local bc = H.getCharacter(aX)
								for _, bd in _ip(ws:GetChildren()) do
									if (bd:IsA("Folder") or bd:IsA("Model")) and bd ~= bc then
										if #ba < 40 then
											_tin(ba, bd.Name)
										end
									end
								end
								a9("Workspace: " .. _tcc(ba, ", "))
							end
							return _tcc(a7, "\n")
						end
						function H.dumpCharacterValues()
							local a7 = H.getCharacter(aX)
							local a8 = {}
							local function a9(a_, ba)
								if _tf(a_) ~= "Instance" then
									return
								end
								local bc, bd = _pc(a_.GetAttributes, a_)
								if bc and type(bd) == "table" then
									local be = {}
									for k, v in _pr(bd) do
										_tin(be, _ts(k) .. "=" .. _ts(v))
									end
									table.sort(be)
									if #be > 0 then
										_tin(a8, ba .. " Attrs: " .. _tcc(be, ", "))
									end
								end
								local be, bf = _pc(a_.GetChildren, a_)
								if be and type(bf) == "table" then
									local bh = {}
									for _, bi in _ip(bf) do
										if bi:IsA("ValueBase") then
											_tin(bh, bi.Name .. "=" .. _ts(bi.Value))
										end
									end
									if #bh > 0 then
										_tin(a8, ba .. " Values: " .. _tcc(bh, ", "))
									end
								end
							end
							a9(aX, "Player")
							a9(a7, "Character")
							if #a8 == 0 then
								return "No attributes or ValueBase children found"
							end
							return _tcc(a8, "\n")
						end
					end
					do
						local a6 = {
							TeleportMode = "Instant",
							TeleportTweenSpeed = 120,
							TeleportOffsetMode = "Above",
							TeleportOffsetStuds = 4,
							AutoReturnSavedSpot = _F,
							LoopTeleportPlayer = _F,
							SpectatePlayer = _F,
							TrickOrTreatMode = "Nearest",
							TrickOrTreatDelay = 0.35,
							TrickOrTreatReturnAfter = _F,
							BasketballGreenWindow = 96,
							BasketballAutoAimHoop = _F,
							ChessSearchDepth = 2,
							ChessAutoHighlight = _T,
							ChessAutoPlay = _F,
							ChessShowEval = _T,
							AntiSlowdown = _F,
							JumpMethod = "Velocity",
							NoJumpCooldown = _F,
							FlyMethod = "BodyVelocity",
							SpinBot = _F,
							SpinSpeed = 360,
							HeadlessChar = _F,
							AnimSpeedEnabled = _F,
							AnimSpeedValue = 1.5,
							FreezeChar = _F,
							SitChar = _F,
							ESPBoxType = "2D",
							ESPGlow = _T,
							ESPTracers = _F,
							ESPArmorBar = _T,
							ESPShowHealthBar = _T,
							ESPMaxDistance = 2500,
							ESPTextSize = 13,
							ESPFontName = "JetBrains Mono",
							ESPBoxTopColor = _cr(165, 110, 255),
							ESPBoxBotColor = _cr(255, 255, 255),
							HalloweenDoorESP = _F,
							HalloweenDoorESPColor = _cr(255, 160, 60),
							BasketballHoopESP = _F,
							BasketballHoopESPColor = _cr(90, 220, 140),
							ChessBoardESP = _F,
							ChessBoardESPColor = _cr(110, 200, 255),
							AreaESP = _F,
							AreaESPColor = _cr(235, 195, 95),
							InfZoom = _F,
							NoBlur = _F,
							FullBright = _F,
							NoFog = _F,
							ForceTime = _F,
							ForceHour = 14,
							WorldAmbientEnabled = _F,
							WorldAmbientColor = _cr(170, 170, 185),
							WeatherPreset = "Default",
							HidePlayers = _F,
							DisableParticles = _F,
							Disable3DRendering = _F,
							HideScreenAFK = _F,
							FPSCapEnabled = _F,
							FPSCapValue = 60,
							IdleKeepAlive = _F,
							IdleInterval = 240,
							AutoRejoinDisconnect = _F,
							StaffWatcher = _F,
							LegacyPlayerAlert = _F,
							StaffAutoHop = _F,
							StaffAutoLeave = _F,
							CombatProximityAlert = _F,
							SuppressErrorPopups = _F,
							ChatSpyEnabled = _F,
							ServerOrder = "Smallest",
							ServerMinPlayers = 0,
							ServerMaxPlayers = 100,
							HopTimerEnabled = _F,
							HopTimerMinutes = 30,
							WebhookStaffAlert = _F,
							WebhookNearbyAlert = _F,
							WebhookServerHop = _F,
							WebhookDeathAlert = _F,
						}
						for k, v in _pr(a6) do
							if aO[k] == nil then
								aO[k] = v
							end
						end
					end
					do
						local a6 = "KatalystHub/rejoin_spot.json"
						function aQ.scanAreas()
							table.clear(RT.AreaPartMap)
							table.clear(RT.AreaMeta)
							local ws = H.getWorkspace()
							local a7 = {}
							if not ws then
								return a7
							end
							local a8 = H.safeFindFirstChild(ws, "AreaHitboxes")
							if not a8 then
								return a7
							end
							local ok, a9 = _pc(a8.GetDescendants, a8)
							if not ok or type(a9) ~= "table" then
								return a7
							end
							for _, a_ in _ip(a9) do
								local ba = nil
								if a_:IsA("BasePart") then
									ba = a_
								elseif a_:IsA("Model") then
									ba = a_.PrimaryPart or H.safeFindFirstChildWhichIsA(a_, "BasePart", _T)
								end
								if ba then
									local bc = a_.Name
									if not RT.AreaPartMap[bc] then
										RT.AreaPartMap[bc] = ba
										RT.AreaMeta[bc] =
											{ part = ba, name = bc, path = a_:GetFullName(), size = ba.Size }
										_tin(a7, bc)
									end
								end
							end
							table.sort(a7)
							if aL and aL.Options and aL.Options.AreaSelect and aL.Options.AreaSelect.SetValues then
								_pc(function()
									aL.Options.AreaSelect:SetValues(a7)
								end)
							end
							return a7
						end
						function aQ.resolveAreaCFrame(a7)
							local a8 = RT.AreaPartMap[a7]
							if not a8 or not a8.Parent then
								aQ.scanAreas()
								a8 = RT.AreaPartMap[a7]
							end
							if a8 and a8.Parent then
								return a8.CFrame + _vn(0, 4, 0)
							end
							return nil
						end
						function aQ.teleportToCFrame(a7, a8)
							if _tf(a7) ~= "CFrame" then
								return _F, "invalid CFrame"
							end
							local a9 = H.getRoot(aX)
							if not a9 then
								return _F, "no root part"
							end
							local a_ = a8 or aZ("TeleportMode", "Instant")
							if a_ == "Instant" or not aW.TweenService then
								a9.AssemblyLinearVelocity = _V3.zero
								a9.AssemblyAngularVelocity = _V3.zero
								a9.CFrame = a7
								return _T
							elseif a_ == "Step" then
								if RT.Teleporting then
									return _F, "teleport in progress"
								end
								RT.Teleporting = _T
								_tks(function()
									local ba = _mx(40, _tn(aZ("TeleportTweenSpeed", 120)) or 120)
									local bc = a9.Position
									local bd = a7.Position
									local be = (bd - bc).Magnitude
									local bf = _mx(1, math.ceil(be / _mx(12, ba * 0.15)))
									for i = 1, bf do
										if S.Unloaded then
											break
										end
										local r = H.getRoot(aX)
										if not r then
											break
										end
										local bh = i / bf
										r.AssemblyLinearVelocity = _V3.zero
										r.CFrame = _cf(bc:Lerp(bd, bh)) * (a7 - a7.Position)
										_tkw(0.05)
									end
									RT.Teleporting = _F
								end)
								return _T
							else
								if RT.Teleporting then
									return _F, "teleport in progress"
								end
								RT.Teleporting = _T
								local ba = _mx(30, _tn(aZ("TeleportTweenSpeed", 120)) or 120)
								local bc = (a7.Position - a9.Position).Magnitude
								local bd = _mc(bc / ba, 0.08, 8)
								local be = aW.TweenService:Create(a9, _tw(bd, Enum.EasingStyle.Linear), { CFrame = a7 })
								be.Completed:Connect(function()
									RT.Teleporting = _F
								end)
								be:Play()
								return _T
							end
						end
						function aQ.getPlayerOffsetCFrame(a7)
							local a8 = aZ("TeleportOffsetMode", "Above")
							local a9 = _tn(aZ("TeleportOffsetStuds", 4)) or 4
							if a8 == "Behind" then
								return a7.CFrame * _cf(0, 0, a9)
							elseif a8 == "Front" then
								return a7.CFrame * _cf(0, 0, -a9)
							else
								return a7.CFrame + _vn(0, a9, 0)
							end
						end
						function aQ.saveRejoinSpot()
							local a7 = H.getRoot(aX)
							if not a7 then
								a0("Saved Spot", "No character root found", 3, "Error")
								return _F
							end
							local cf = a7.CFrame
							RT.SavedSpot = cf
							local c = { cf:GetComponents() }
							H.writeJSON(a6, { placeId = game.PlaceId, cframe = c, savedAt = os.time() })
							a0("Saved Spot", _sf("Saved (%.1f, %.1f, %.1f)", cf.X, cf.Y, cf.Z), 3, "Success")
							return _T
						end
						function aQ.loadRejoinSpot()
							if RT.SavedSpot then
								return RT.SavedSpot
							end
							local a7 = H.readJSON(a6)
							if type(a7) == "table" and type(a7.cframe) == "table" and #a7.cframe >= 12 then
								if a7.placeId == nil or a7.placeId == game.PlaceId then
									local ok, cf = _pc(_CF.new, table.unpack(a7.cframe, 1, 12))
									if ok and _tf(cf) == "CFrame" then
										RT.SavedSpot = cf
										return cf
									end
								end
							end
							return nil
						end
						function aQ.teleportSavedSpot()
							local cf = aQ.loadRejoinSpot()
							if not cf then
								a0("Saved Spot", "No saved spot yet", 3, "Error")
								return _F
							end
							local ok, a7 = aQ.teleportToCFrame(cf)
							if not ok and a7 then
								a0("Saved Spot", _ts(a7), 3, "Error")
							end
							return ok
						end
						function aQ.setSpectate(a7, a8)
							local a9 = H.getCamera()
							if not a9 then
								RT.Spectate.Active = _F
								return
							end
							if not a7 then
								RT.Spectate.Active = _F
								RT.Spectate.TargetName = ""
								local a_ = H.getHumanoid(aX)
								if a_ then
									a9.CameraSubject = a_
								elseif RT.Spectate.OrigSubject and RT.Spectate.OrigSubject.Parent then
									a9.CameraSubject = RT.Spectate.OrigSubject
								end
								a9.CameraType = RT.Spectate.OrigType or Enum.CameraType.Custom
								return
							end
							local a_ = H.findPlayerByName(a8 or aZ("TargetPlayerTP", ""))
							local ba = a_ and H.getHumanoid(a_)
							if not ba then
								RT.Spectate.Active = _F
								a0("Spectate", "Target player not found or dead", 3, "Error")
								return
							end
							if not RT.Spectate.Active then
								RT.Spectate.OrigSubject = a9.CameraSubject
								RT.Spectate.OrigType = a9.CameraType
							end
							RT.Spectate.Active = _T
							RT.Spectate.TargetName = a_.Name
							a9.CameraType = Enum.CameraType.Custom
							a9.CameraSubject = ba
						end
						local a7 = aN.TeleportTab or aK.TeleportTab
						if a7 and type(a7.AddGroupbox) == "function" then
							local a8 = a7:AddGroupbox("Teleport Settings & Saved Spot", "map-pin")
							if aY("TeleportMode") then
								a8:AddDropdown("TeleportMode", {
									Text = "Teleport Mode",
									Values = { "Instant", "Tween", "Step" },
									Default = "Instant",
									Callback = function(a9)
										aO.TeleportMode = type(a9) == "string" and a9 or "Instant"
									end,
								})
							end
							if aY("TeleportTweenSpeed") then
								a8:AddSlider("TeleportTweenSpeed", {
									Text = "Tween / Step Speed",
									Default = 120,
									Min = 30,
									Max = 400,
									Decimals = 0,
									Callback = function(a9)
										aO.TeleportTweenSpeed = _tn(a9) or 120
									end,
								})
							end
							if aY("AutoReturnSavedSpot") then
								a8:AddToggle("AutoReturnSavedSpot", {
									Text = "Auto TP Saved Spot on Spawn",
									Description = "Teleports back to your saved spot when respawning",
									Default = _F,
									Callback = function(a9)
										aO.AutoReturnSavedSpot = a9 == _T
									end,
								})
							end
							a8:AddButtonRow({
								Text = "Save Spot",
								Callback = function()
									aQ.saveRejoinSpot()
								end,
							}, {
								Text = "Go to Spot",
								Callback = function()
									aQ.teleportSavedSpot()
								end,
							})
							a8:AddButton({
								Text = "Smooth TP to Selected Area",
								Callback = function()
									local cf = aQ.resolveAreaCFrame(aZ("AreaSelect", ""))
									if cf then
										aQ.teleportToCFrame(cf)
									else
										a0("Area Teleport", "Pick an area first", 3, "Error")
									end
								end,
							})
							local a9 = a7:AddGroupbox("Player Spectate & Actions", "eye")
							if aY("TeleportOffsetMode") then
								a9:AddDropdown("TeleportOffsetMode", {
									Text = "Player TP Offset",
									Values = { "Above", "Behind", "Front" },
									Default = "Above",
									Callback = function(a_)
										aO.TeleportOffsetMode = type(a_) == "string" and a_ or "Above"
									end,
								})
							end
							if aY("TeleportOffsetStuds") then
								a9:AddSlider("TeleportOffsetStuds", {
									Text = "Offset Distance",
									Default = 4,
									Min = 1,
									Max = 25,
									Decimals = 0,
									Callback = function(a_)
										aO.TeleportOffsetStuds = _tn(a_) or 4
									end,
								})
							end
							if aY("SpectatePlayer") then
								a9:AddToggle("SpectatePlayer", {
									Text = "Spectate / Stop",
									Description = "Locks camera onto the selected target player",
									Default = _F,
									Callback = function(a_)
										aO.SpectatePlayer = a_ == _T
										aQ.setSpectate(aO.SpectatePlayer, aZ("TargetPlayerTP", ""))
									end,
								})
							end
							if aY("LoopTeleportPlayer") then
								a9:AddToggle("LoopTeleportPlayer", {
									Text = "Loop TP to Player",
									Default = _F,
									Callback = function(a_)
										aO.LoopTeleportPlayer = a_ == _T
									end,
								})
							end
							a9:AddButton({
								Text = "Copy My Position",
								Callback = function()
									local a_ = H.getRoot(aX)
									if not a_ then
										return
									end
									local p = a_.Position
									local ba = _sf("Vector3.new(%.2f, %.2f, %.2f)", p.X, p.Y, p.Z)
									local bc = H.resolveExecGlobal("setclipboard")
									if type(bc) == "function" then
										_pc(bc, ba)
										a0("Position Copied", ba, 3, "Success")
									else
										a0("Position", ba, 4)
									end
								end,
							})
						end
						aQ.scanAreas()
					end
					do
						local function a6()
							local ws = H.getWorkspace()
							local a7 = H.getRoot(aX)
							local a8 = {}
							if not ws or not a7 then
								return a8
							end
							local a9 = os.clock()
							local ok, a_ = _pc(ws.GetDescendants, ws)
							if not ok or type(a_) ~= "table" then
								return a8
							end
							for _, ba in _ip(a_) do
								if ba:IsA("ProximityPrompt") and ba.Enabled then
									local bc = ba.Parent
									local bd = bc and bc.Name or ""
									local be = ba.ObjectText or ""
									local bf = ba.ActionText or ""
									local bh = (bd .. " " .. be .. " " .. bf):lower()
									local bi = bc and bc:GetAttribute("DoorTag") ~= nil
									if
										bi
										or bh:find("trick")
										or bh:find("treat")
										or bh:find("candy")
										or bh:find("door")
									then
										local bj = nil
										if bc and bc:IsA("BasePart") then
											bj = bc
										elseif bc then
											bj = H.safeFindFirstChildWhichIsA(bc, "BasePart", _T)
										end
										if bj and (RT.Halloween.Cooldowns[ba] or 0) <= a9 then
											local bk = (bj.Position - a7.Position).Magnitude
											_tin(
												a8,
												{ prompt = ba, part = bj, dist = bk, label = bd ~= "" and bd or be }
											)
										end
									end
								end
							end
							table.sort(a8, function(a, b)
								return a.dist < b.dist
							end)
							return a8
						end
						function aQ.stepHalloween()
							if not aZ("TrickOrTreatFarm", _F) then
								if RT.Halloween.StatusLabel then
									RT.Halloween.StatusLabel:SetText(
										_sf("Halloween: Idle (%d doors)", RT.Halloween.Counts.Doors)
									)
								end
								return
							end
							local a7 = os.clock()
							local a8 = _mx(0.15, _tn(aZ("TrickOrTreatDelay", 0.35)) or 0.35)
							if RT.Halloween.Busy or (a7 - RT.Halloween.LastRunAt) < a8 then
								return
							end
							RT.Halloween.LastRunAt = a7
							local a9 = a6()
							if #a9 == 0 then
								if RT.Halloween.StatusLabel then
									RT.Halloween.StatusLabel:SetText(
										_sf("Halloween: Waiting cooldowns (%d doors)", RT.Halloween.Counts.Doors)
									)
								end
								return
							end
							local a_ = a9[1]
							local ba = aZ("TrickOrTreatMode", "Nearest")
							if ba == "Random" and #a9 > 1 then
								a_ = a9[math.random(1, #a9)]
							end
							RT.Halloween.Busy = _T
							_tks(function()
								local bc = H.getRoot(aX)
								local bd = bc and bc.CFrame or nil
								if bc and a_.part and a_.part.Parent then
									local be = ba == "Tween" and "Tween" or "Instant"
									aQ.teleportToCFrame(a_.part.CFrame + _vn(0, 3, 0), be)
									_tkw(0.15)
									if aZ("TrickOrTreatFarm", _F) and a_.prompt and a_.prompt.Parent then
										if H.firePrompt(a_.prompt) then
											RT.Halloween.Counts.Doors += 1
											RT.Halloween.Counts.Prompts += 1
										end
										RT.Halloween.Cooldowns[a_.prompt] = os.clock() + 12
									end
									if aZ("TrickOrTreatReturnAfter", _F) and bd and H.getRoot(aX) then
										_tkw(0.12)
										aQ.teleportToCFrame(bd, "Instant")
									end
								end
								if RT.Halloween.StatusLabel then
									RT.Halloween.StatusLabel:SetText(
										_sf("Halloween: %s (%d doors)", _ts(a_.label), RT.Halloween.Counts.Doors)
									)
								end
								RT.Halloween.Busy = _F
							end)
						end
						function aQ.scanBasketballHoops()
							local ws = H.getWorkspace()
							table.clear(RT.Basketball.Hoops)
							if not ws then
								return
							end
							local ok, a7 = _pc(ws.GetDescendants, ws)
							if not ok or type(a7) ~= "table" then
								return
							end
							for _, a8 in _ip(a7) do
								if a8:IsA("BasePart") then
									local a9 = a8.Name:lower()
									if
										a9 == "rim"
										or a9 == "hoop"
										or a9:find("basketrim")
										or a9:find("basketballhoop")
									then
										_tin(RT.Basketball.Hoops, a8)
									end
								end
							end
							RT.Basketball.LastHoopScan = os.clock()
						end
						function aQ.stepBasketball()
							if not aZ("BasketballAssist", _F) then
								if RT.Basketball.StatusLabel then
									RT.Basketball.StatusLabel:SetText("Basketball: Off")
								end
								return
							end
							local a7 = H.getCharacter(aX)
							local a8 = H.getRoot(aX)
							if not a7 or not a8 then
								return
							end
							local a9 = H.safeFindFirstChild(a7, "Basketball")
								or H.safeFindFirstChildWhichIsA(a7, "Tool")
							local a_ = a9 and a9.Name:lower():find("basket") ~= nil
							if not a_ then
								if RT.Basketball.StatusLabel then
									RT.Basketball.StatusLabel:SetText("Basketball: Ready (equip ball)")
								end
								return
							end
							if os.clock() - RT.Basketball.LastHoopScan > 8 then
								aQ.scanBasketballHoops()
							end
							if aZ("BasketballAutoAimHoop", _F) and #RT.Basketball.Hoops > 0 then
								local ba, bc = nil, math.huge
								for _, bd in _ip(RT.Basketball.Hoops) do
									if bd and bd.Parent then
										local d = (bd.Position - a8.Position).Magnitude
										if d < bc then
											bc = d
											ba = bd
										end
									end
								end
								if ba and bc < 120 then
									local bd = _vn(ba.Position.X, a8.Position.Y, ba.Position.Z)
									if (bd - a8.Position).Magnitude > 0.5 then
										a8.CFrame = _CF.lookAt(a8.Position, bd)
									end
								end
							end
							local ba = a9:GetAttribute("MeterTiming")
								or a7:GetAttribute("MeterTiming")
								or a9:GetAttribute("ShotMeter")
							local bc = _tn(aZ("BasketballGreenWindow", 96)) or 96
							if type(ba) == "number" then
								if RT.Basketball.StatusLabel then
									RT.Basketball.StatusLabel:SetText(
										_sf("Basketball: Meter %.1f%% (target %d%%)", ba, bc)
									)
								end
								if ba >= bc and (os.clock() - RT.Basketball.LastReleaseAt) > 0.45 then
									RT.Basketball.LastReleaseAt = os.clock()
									if aW.VirtualInputManager then
										_pc(function()
											aW.VirtualInputManager:SendMouseButtonEvent(0, 0, 0, _F, game, 0)
										end)
									end
								end
							elseif RT.Basketball.StatusLabel then
								RT.Basketball.StatusLabel:SetText("Basketball: Holding ball")
							end
						end
						local a7 = {}
						do
							local a8 = "rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1"
							local a9 =
								{ p = 100, n = 320, b = 330, r = 500, q = 900, k = 20000, P = 100, N = 320, B = 330, R = 500, Q = 900, K = 20000 }
							local a_ = { "a", "b", "c", "d", "e", "f", "g", "h" }
							local function ba(ch)
								return ch >= "A" and ch <= "Z"
							end
							local function bc(ch)
								if not ch or ch == "" then
									return nil
								end
								return ba(ch) and "w" or "b"
							end
							function a7.sqToName(r, c)
								return a_[c] .. _ts(9 - r)
							end
							function a7.nameToSq(bd)
								if type(bd) ~= "string" or #bd < 2 then
									return nil, nil
								end
								local f = bd:sub(1, 1):lower()
								local be = _tn(bd:sub(2, 2))
								local c = _tfd(a_, f)
								if not c or not be or be < 1 or be > 8 then
									return nil, nil
								end
								return 9 - be, c
							end
							function a7.parseFEN(bd)
								local be = type(bd) == "string" and bd ~= "" and bd or a8
								local bf = {}
								for bh in be:gmatch("%S+") do
									_tin(bf, bh)
								end
								local bh = bf[1] or "rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR"
								local bi = bf[2] == "b" and "b" or "w"
								local bj = {}
								local r = 1
								for bk in bh:gmatch("[^/]+") do
									if r <= 8 then
										bj[r] = {}
										local c = 1
										for i = 1, #bk do
											local ch = bk:sub(i, i)
											local bl = _tn(ch)
											if bl then
												for _ = 1, bl do
													if c <= 8 then
														bj[r][c] = nil
														c += 1
													end
												end
											else
												if c <= 8 then
													bj[r][c] = ch
													c += 1
												end
											end
										end
										r += 1
									end
								end
								return { grid = bj, turn = bi, castling = bf[3] or "-", ep = bf[4] or "-" }
							end
							function a7.toFEN(bd)
								local be = {}
								for r = 1, 8 do
									local bf = 0
									local bh = {}
									for c = 1, 8 do
										local p = bd.grid[r] and bd.grid[r][c]
										if p then
											if bf > 0 then
												_tin(bh, _ts(bf))
												bf = 0
											end
											_tin(bh, p)
										else
											bf += 1
										end
									end
									if bf > 0 then
										_tin(bh, _ts(bf))
									end
									_tin(be, _tcc(bh))
								end
								return _sf(
									"%s %s %s %s 0 1",
									_tcc(be, "/"),
									bd.turn or "w",
									bd.castling or "-",
									bd.ep or "-"
								)
							end
							function a7.moveOrderScore(bd, be)
								local bf = 0
								local r2, c2 = a7.nameToSq(be.to)
								local r1, c1 = a7.nameToSq(be.from)
								local bh = r2 and bd.grid[r2] and bd.grid[r2][c2]
								local bi = r1 and bd.grid[r1] and bd.grid[r1][c1]
								if bh then
									bf += (a9[bh] or 100) * 10 - (a9[bi] or 100)
								end
								if be.promo then
									bf += 800
								end
								if r2 and c2 and r2 >= 3 and r2 <= 6 and c2 >= 3 and c2 <= 6 then
									bf += 20
								end
								return bf
							end
							local function bd(be, bf, bh)
								table.sort(bf, function(a, b)
									if bh then
										local bi = (a.from == bh.from and a.to == bh.to and a.promo == bh.promo)
										local bj = (b.from == bh.from and b.to == bh.to and b.promo == bh.promo)
										if bi ~= bj then
											return bi
										end
									end
									return a7.moveOrderScore(be, a) > a7.moveOrderScore(be, b)
								end)
							end
							local function be(bf)
								local bh = {}
								for r = 1, 8 do
									bh[r] = {}
									for c = 1, 8 do
										bh[r][c] = bf[r][c]
									end
								end
								return bh
							end
							local function bf(bh)
								local bi = {}
								local bj = bh.turn
								local bk = bh.grid
								local function bl(r1, c1, r2, c2, bm)
									_tin(
										bi,
										{
											from = a7.sqToName(r1, c1),
											to = a7.sqToName(r2, c2),
											r1 = r1,
											c1 = c1,
											r2 = r2,
											c2 = c2,
											promo = bm,
										}
									)
								end
								local function bm(r, c, bn)
									for _, d in _ip(bn) do
										local nr, nc = r + d[1], c + d[2]
										while nr >= 1 and nr <= 8 and nc >= 1 and nc <= 8 do
											local bo = bk[nr][nc]
											if not bo then
												bl(r, c, nr, nc)
											else
												if bc(bo) ~= bj then
													bl(r, c, nr, nc)
												end
												break
											end
											nr += d[1]
											nc += d[2]
										end
									end
								end
								local bn =
									{ { -2, -1 }, { -2, 1 }, { -1, -2 }, { -1, 2 }, { 1, -2 }, { 1, 2 }, { 2, -1 }, {
										2,
										1,
									} }
								local bo = { { -1, -1 }, { -1, 1 }, { 1, -1 }, { 1, 1 } }
								local bp = { { -1, 0 }, { 1, 0 }, { 0, -1 }, { 0, 1 } }
								local bq =
									{ { -1, -1 }, { -1, 1 }, { 1, -1 }, { 1, 1 }, { -1, 0 }, { 1, 0 }, { 0, -1 }, { 0, 1 } }
								for r = 1, 8 do
									for c = 1, 8 do
										local p = bk[r][c]
										if p and bc(p) == bj then
											local br = p:lower()
											if br == "p" then
												local bs = bj == "w" and -1 or 1
												local bt = bj == "w" and 7 or 2
												local bu = bj == "w" and 1 or 8
												local nr = r + bs
												if nr >= 1 and nr <= 8 and not bk[nr][c] then
													if nr == bu then
														bl(r, c, nr, c, bj == "w" and "Q" or "q")
													else
														bl(r, c, nr, c)
														if r == bt and not bk[r + 2 * bs][c] then
															bl(r, c, r + 2 * bs, c)
														end
													end
												end
												for _, dc in _ip({ -1, 1 }) do
													local nc = c + dc
													if nr >= 1 and nr <= 8 and nc >= 1 and nc <= 8 then
														local bw = bk[nr][nc]
														if bw and bc(bw) ~= bj then
															if nr == bu then
																bl(r, c, nr, nc, bj == "w" and "Q" or "q")
															else
																bl(r, c, nr, nc)
															end
														end
													end
												end
											elseif br == "n" then
												for _, o in _ip(bn) do
													local nr, nc = r + o[1], c + o[2]
													if nr >= 1 and nr <= 8 and nc >= 1 and nc <= 8 then
														local bs = bk[nr][nc]
														if not bs or bc(bs) ~= bj then
															bl(r, c, nr, nc)
														end
													end
												end
											elseif br == "b" then
												bm(r, c, bo)
											elseif br == "r" then
												bm(r, c, bp)
											elseif br == "q" then
												bm(r, c, bq)
											elseif br == "k" then
												for _, d in _ip(bq) do
													local nr, nc = r + d[1], c + d[2]
													if nr >= 1 and nr <= 8 and nc >= 1 and nc <= 8 then
														local bs = bk[nr][nc]
														if not bs or bc(bs) ~= bj then
															bl(r, c, nr, nc)
														end
													end
												end
											end
										end
									end
								end
								return bi
							end
							local function bh(bi, mv)
								local ng = be(bi.grid)
								local p = ng[mv.r1][mv.c1]
								ng[mv.r1][mv.c1] = nil
								ng[mv.r2][mv.c2] = mv.promo or p
								return { grid = ng, turn = bi.turn == "w" and "b" or "w", castling = bi.castling, ep = "-" }
							end
							local function bi(bj)
								local bk = 0
								for r = 1, 8 do
									for c = 1, 8 do
										local p = bj.grid[r][c]
										if p then
											local bl = a9[p] or 0
											local bm = (r >= 3 and r <= 6 and c >= 3 and c <= 6) and 15 or 0
											if bc(p) == "w" then
												bk += bl + bm
											else
												bk -= bl + bm
											end
										end
									end
								end
								return bj.turn == "w" and bk or -bk
							end
							local function bj(bk, bl, bm, bn, bo)
								if bl <= 0 then
									return bi(bk), nil
								end
								local bp = bf(bk)
								if #bp == 0 then
									return bi(bk), nil
								end
								bd(bk, bp, bo)
								local bq = bp[1]
								local br = -1e9
								for _, mv in _ip(bp) do
									local bs = bh(bk, mv)
									local bt = -bj(bs, bl - 1, -bn, -bm, nil)
									if bt > br then
										br = bt
										bq = mv
									end
									if br > bm then
										bm = br
									end
									if bm >= bn then
										break
									end
								end
								return br, bq
							end
							function a7.findBestMove(bk, bl)
								local bm = a7.parseFEN(bk)
								local bn, mv = bj(bm, _mc(_tn(bl) or 2, 1, 3), -1e9, 1e9, RT.Chess.LastBestMove)
								return mv, bn, bm.turn
							end
						end
						local function a8()
							for _, a9 in _ip(RT.Chess.HighlightParts) do
								if _tf(a9) == "Instance" and a9.Parent then
									_pc(a9.Destroy, a9)
								end
							end
							table.clear(RT.Chess.HighlightParts)
						end
						local function a9()
							local ws = H.getWorkspace()
							if not ws then
								return nil
							end
							local ok, a_ = _pc(ws.GetDescendants, ws)
							if not ok or type(a_) ~= "table" then
								return nil
							end
							for _, ba in _ip(a_) do
								if ba:IsA("Model") or ba:IsA("Folder") then
									local bc = ba.Name:lower()
									if bc:find("chess") or bc:find("board") then
										if H.isSeatedInObject(ba) then
											return ba
										end
									end
								end
							end
							return nil
						end
						local function a_(ba, mv)
							a8()
							if not ba or not mv or not aZ("ChessAutoHighlight", _T) then
								return
							end
							local bc = { mv.from, mv.to }
							for bd, be in _ip(bc) do
								local bf = H.safeFindFirstChild(ba, be, _T) or H.safeFindFirstChild(ba, be:upper(), _T)
								local bh = bf
									and (bf:IsA("BasePart") and bf or H.safeFindFirstChildWhichIsA(bf, "BasePart", _T))
								if bh then
									local bi = _iw("SelectionBox")
									bi.Name = "_KH_ChessBest_" .. _ts(bd)
									bi.Adornee = bh
									bi.Color3 = bd == 1 and _cr(255, 210, 70) or _cr(85, 255, 145)
									bi.LineThickness = 0.06
									bi.SurfaceTransparency = 0.75
									bi.SurfaceColor3 = bi.Color3
									bi.Parent = bh
									_tin(RT.Chess.HighlightParts, bi)
								end
							end
						end
						function aQ.resolveChessMove(ba)
							if RT.Chess.Thinking then
								return
							end
							RT.Chess.Thinking = _T
							_tks(function()
								local bc = _tn(aZ("ChessSearchDepth", 2)) or 2
								local mv, bd, be = a7.findBestMove(ba, bc)
								RT.Chess.LastBestMove = mv
								RT.Chess.LastFEN = ba
								RT.Chess.TrackedTurn = be
								RT.Chess.LastThoughtAt = os.clock()
								if mv then
									local bf = a9()
									a_(bf, mv)
									local bh = aZ("ChessShowEval", _T) and _sf(" (eval %+d)", _mf(bd or 0)) or ""
									local bi =
										_sf("%s -> %s%s%s", mv.from, mv.to, mv.promo and ("=" .. mv.promo) or "", bh)
									if RT.Chess.BestMoveLabel then
										RT.Chess.BestMoveLabel:SetText("Best Move: " .. bi)
									end
									if aK.ChessLabelRef then
										aK.ChessLabelRef:SetText("Chess: " .. bi)
									end
									if aZ("ChessAutoPlay", _F) then
										local bj = aW.ReplicatedStorage
											and H.safeFindFirstChild(aW.ReplicatedStorage, "ChessEvent", _T)
										if bj and bj:IsA("RemoteEvent") then
											_pc(
												bj.FireServer,
												bj,
												{ action = "move", from = mv.from, to = mv.to, promo = mv.promo }
											)
										end
									end
								end
								RT.Chess.Thinking = _F
							end)
						end
						function aQ.bindChessWatcher()
							if RT.Chess.EventBound or not aW.ReplicatedStorage then
								return
							end
							local ba = H.safeFindFirstChild(aW.ReplicatedStorage, "ChessEvent", _T)
							if ba and ba:IsA("RemoteEvent") then
								RT.Chess.EventBound = _T
								H.trackConn(
									"ChessEventExt",
									ba.OnClientEvent:Connect(function(bc)
										if S.Unloaded or not aZ("ChessShowBestMove", _F) then
											return
										end
										if type(bc) == "table" and type(bc.fen) == "string" then
											aQ.resolveChessMove(bc.fen)
										elseif type(bc) == "string" and bc:find("/") then
											aQ.resolveChessMove(bc)
										end
									end)
								)
							end
						end
						function aQ.stepChess()
							if not aZ("ChessShowBestMove", _F) then
								a8()
								if RT.Chess.StatusLabel then
									RT.Chess.StatusLabel:SetText("Chess Status: Off")
								end
								return
							end
							aQ.bindChessWatcher()
							local ba = a9()
							RT.Chess.LastBoard = ba
							if RT.Chess.StatusLabel then
								if ba then
									RT.Chess.StatusLabel:SetText("Chess Status: Seated @ " .. ba.Name)
								else
									RT.Chess.StatusLabel:SetText("Chess Status: Waiting for seat/board")
								end
							end
						end
						local ba = aN.ActivityTab or aK.ActivityTab
						if ba and type(ba.AddGroupbox) == "function" then
							local bc = ba:AddGroupbox("Activity Settings & Status", "sparkles")
							RT.Halloween.StatusLabel = bc:AddLabel("Halloween: Idle (0 doors)")
							if aY("TrickOrTreatMode") then
								bc:AddDropdown("TrickOrTreatMode", {
									Text = "Candy Farm Mode",
									Values = { "Nearest", "Tween", "Random" },
									Default = "Nearest",
									Callback = function(bd)
										aO.TrickOrTreatMode = type(bd) == "string" and bd or "Nearest"
									end,
								})
							end
							if aY("TrickOrTreatDelay") then
								bc:AddSlider("TrickOrTreatDelay", {
									Text = "Door Farm Delay (s)",
									Default = 0.35,
									Min = 0.15,
									Max = 2.5,
									Decimals = 2,
									Callback = function(bd)
										aO.TrickOrTreatDelay = _tn(bd) or 0.35
									end,
								})
							end
							if aY("TrickOrTreatReturnAfter") then
								bc:AddToggle("TrickOrTreatReturnAfter", {
									Text = "Return After Each Door",
									Default = _F,
									Callback = function(bd)
										aO.TrickOrTreatReturnAfter = bd == _T
									end,
								})
							end
							bc:AddDivider()
							RT.Basketball.StatusLabel = bc:AddLabel("Basketball: Off")
							if aY("BasketballGreenWindow") then
								bc:AddSlider("BasketballGreenWindow", {
									Text = "Shot Release %",
									Default = 96,
									Min = 80,
									Max = 100,
									Decimals = 0,
									Callback = function(bd)
										aO.BasketballGreenWindow = _tn(bd) or 96
									end,
								})
							end
							if aY("BasketballAutoAimHoop") then
								bc:AddToggle("BasketballAutoAimHoop", {
									Text = "Auto Face Nearest Hoop",
									Default = _F,
									Callback = function(bd)
										aO.BasketballAutoAimHoop = bd == _T
									end,
								})
							end
							local bd = ba:AddGroupbox("Chess Engine & Analysis", "cpu")
							RT.Chess.StatusLabel = bd:AddLabel("Chess Status: Off")
							RT.Chess.BestMoveLabel = bd:AddLabel("Best Move: --")
							if aY("ChessSearchDepth") then
								bd:AddSlider("ChessSearchDepth", {
									Text = "Engine Depth",
									Default = 2,
									Min = 1,
									Max = 3,
									Decimals = 0,
									Callback = function(be)
										aO.ChessSearchDepth = _tn(be) or 2
									end,
								})
							end
							if aY("ChessAutoHighlight") then
								bd:AddToggle("ChessAutoHighlight", {
									Text = "Highlight Board Squares",
									Default = _T,
									Callback = function(be)
										aO.ChessAutoHighlight = be == _T
										if not aO.ChessAutoHighlight then
											a8()
										end
									end,
								})
							end
							if aY("ChessShowEval") then
								bd:AddToggle("ChessShowEval", {
									Text = "Show Position Eval",
									Default = _T,
									Callback = function(be)
										aO.ChessShowEval = be == _T
									end,
								})
							end
							if aY("ChessAutoPlay") then
								bd:AddToggle("ChessAutoPlay", {
									Text = "Auto Submit Best Move",
									Description = "Fires ChessEvent when a new FEN turn arrives",
									Default = _F,
									Callback = function(be)
										aO.ChessAutoPlay = be == _T
									end,
								})
							end
							bd:AddButton({
								Text = "Analyze Current / Starting FEN",
								Callback = function()
									aQ.resolveChessMove(RT.Chess.LastFEN)
								end,
							})
						end
					end
					do
						function aQ.applyHeadless(a6)
							local a7 = H.getCharacter(aX)
							if not a6 or not a7 then
								H.restoreProps("character.headless")
								table.clear(RT.Move.HeadlessSaved)
								return
							end
							local a8 = H.safeFindFirstChild(a7, "Head")
							if a8 and a8:IsA("BasePart") then
								H.saveProp("character.headless", a8, "Transparency")
								if a8.Transparency ~= 1 then
									a8.Transparency = 1
								end
								for _, a9 in _ip(a8:GetDescendants()) do
									if a9:IsA("Decal") or a9:IsA("Texture") then
										H.saveProp("character.headless", a9, "Transparency")
										if a9.Transparency ~= 1 then
											a9.Transparency = 1
										end
									end
								end
							end
						end
						function aQ.setFreeze(a6)
							local a7 = H.getRoot(aX)
							if a6 and a7 then
								H.saveProp("character.freeze", a7, "Anchored")
								RT.Move.FrozenCF = a7.CFrame
								a7.Anchored = _T
							else
								H.restoreProps("character.freeze")
								RT.Move.FrozenCF = nil
							end
						end
						function aQ.flingSelf()
							local a6 = H.getRoot(aX)
							if not a6 then
								a0("Fling Self", "No character root found", 3, "Error")
								return
							end
							a6.AssemblyLinearVelocity = _vn(math.random(-80, 80), 320, math.random(-80, 80))
						end
						function aQ.bindInfiniteJump()
							H.dropConn("ExtInfJump")
							if not aW.UserInputService then
								return
							end
							H.trackConn(
								"ExtInfJump",
								aW.UserInputService.InputBegan:Connect(function(a6, a7)
									if S.Unloaded or a7 or not aZ("GKInfJump", _F) then
										return
									end
									if a6.KeyCode ~= Enum.KeyCode.Space then
										return
									end
									local a8 = aZ("JumpMethod", "Velocity")
									if a8 == "Velocity" then
										local a9 = H.getRoot(aX)
										if a9 then
											local a_ = a9.AssemblyLinearVelocity
											local ba = _tn(aZ("GKJumpHeight", 55)) or 55
											a9.AssemblyLinearVelocity = _vn(a_.X, ba, a_.Z)
										end
									else
										local a9 = H.getHumanoid(aX)
										if a9 then
											a9:SetStateEnabled(Enum.HumanoidStateType.Jumping, _T)
											a9:ChangeState(Enum.HumanoidStateType.Jumping)
										end
									end
								end)
							)
						end
						function aQ.stepMovement(dt)
							local a6 = H.getCharacter(aX)
							local a7 = H.getHumanoid(aX)
							local a8 = H.getRoot(aX)
							if not a6 or not a7 or not a8 then
								return
							end
							if aZ("AntiSlowdown", _F) and not aZ("GKFreecam", _F) then
								local a9 = aZ("Speedhack", _F) and (_tn(aZ("SpeedhackValue", 28)) or 28)
									or (RT.SavedOriginals.WalkSpeed or 16)
								if a7.WalkSpeed < a9 then
									a7.WalkSpeed = a9
								end
							end
							if aZ("NoJumpCooldown", _F) or aZ("IgnoreJumpLock", _F) then
								_pc(function()
									a7:SetStateEnabled(Enum.HumanoidStateType.Jumping, _T)
								end)
								if a7.UseJumpPower then
									if a7.JumpPower <= 0 then
										a7.JumpPower = 50
									end
								elseif a7.JumpHeight <= 0 then
									a7.JumpHeight = 7.2
								end
							end
							if aZ("SitChar", _F) then
								if not a7.Sit then
									a7.Sit = _T
								end
							end
							if aZ("FreezeChar", _F) then
								if not a8.Anchored then
									a8.Anchored = _T
								end
								if RT.Move.FrozenCF then
									a8.CFrame = RT.Move.FrozenCF
								end
							end
							if aZ("SpinBot", _F) and a7.Health > 0 then
								local a9 = _tn(aZ("SpinSpeed", 360)) or 360
								a8.CFrame = a8.CFrame * _ca(0, _mr(a9 * (dt or 0.016)), 0)
							end
							if aZ("AnimSpeedEnabled", _F) then
								local a9 = H.getAnimator(a6)
								local a_ = _tn(aZ("AnimSpeedValue", 1.5)) or 1.5
								if a9 then
									for _, ba in _ip(a9:GetPlayingAnimationTracks()) do
										_pc(ba.AdjustSpeed, ba, a_)
									end
								end
							end
							if aZ("Fly", _F) and aZ("FlyMethod", "BodyVelocity") == "CFrame" then
								local a9 = H.getCamera()
								if a9 then
									local a_ = _V3.zero
									if aW.UserInputService then
										if aW.UserInputService:IsKeyDown(Enum.KeyCode.W) then
											a_ += a9.CFrame.LookVector
										end
										if aW.UserInputService:IsKeyDown(Enum.KeyCode.S) then
											a_ -= a9.CFrame.LookVector
										end
										if aW.UserInputService:IsKeyDown(Enum.KeyCode.D) then
											a_ += a9.CFrame.RightVector
										end
										if aW.UserInputService:IsKeyDown(Enum.KeyCode.A) then
											a_ -= a9.CFrame.RightVector
										end
										if aW.UserInputService:IsKeyDown(Enum.KeyCode.Space) then
											a_ += _vn(0, 1, 0)
										end
										if aW.UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
											a_ -= _vn(0, 1, 0)
										end
									end
									local ba = _tn(aZ("FlySpeed", 65)) or 65
									if a_.Magnitude > 0 then
										a8.CFrame = a8.CFrame + a_.Unit * ba * (dt or 0.016)
									end
									a8.AssemblyLinearVelocity = _V3.zero
								end
							end
							if aZ("GKAntiFling", _F) then
								if aW.Players then
									for _, a9 in _ip(aW.Players:GetPlayers()) do
										if a9 ~= aX and a9.Character then
											for _, a_ in _ip(a9.Character:GetDescendants()) do
												if a_:IsA("BasePart") and a_.CanCollide then
													a_.CanCollide = _F
												end
											end
										end
									end
								end
								if a8 and a8.AssemblyAngularVelocity and a8.AssemblyAngularVelocity.Magnitude > 60 then
									a8.AssemblyAngularVelocity = _V3.zero
								end
							end
						end
						local a6 = aN.MovementTab or aK.MovementTab
						if a6 and type(a6.AddGroupbox) == "function" then
							local a7 = a6:AddGroupbox("Extended Physics & Character", "wind")
							if aY("AntiSlowdown") then
								a7:AddToggle("AntiSlowdown", {
									Text = "Anti Slowdown",
									Description = "Prevents stun/combat moves from dropping WalkSpeed",
									Default = _F,
									Callback = function(a8)
										aO.AntiSlowdown = a8 == _T
									end,
								})
							end
							if aY("JumpMethod") then
								a7:AddDropdown("JumpMethod", {
									Text = "Inf Jump Method",
									Values = { "Velocity", "HumanoidState" },
									Default = "Velocity",
									Callback = function(a8)
										aO.JumpMethod = type(a8) == "string" and a8 or "Velocity"
									end,
								})
							end
							if aY("NoJumpCooldown") then
								a7:AddToggle("NoJumpCooldown", {
									Text = "No Jump Cooldown",
									Default = _F,
									Callback = function(a8)
										aO.NoJumpCooldown = a8 == _T
									end,
								})
							end
							if aY("FlyMethod") then
								a7:AddDropdown("FlyMethod", {
									Text = "Fly Mode",
									Values = { "BodyVelocity", "CFrame" },
									Default = "BodyVelocity",
									Callback = function(a8)
										aO.FlyMethod = type(a8) == "string" and a8 or "BodyVelocity"
									end,
								})
							end
							if aY("SpinBot") then
								a7:AddToggle("SpinBot", {
									Text = "SpinBot",
									Default = _F,
									Callback = function(a8)
										aO.SpinBot = a8 == _T
									end,
								})
							end
							if aY("SpinSpeed") then
								a7:AddSlider("SpinSpeed", {
									Text = "Spin Speed (deg/s)",
									Default = 360,
									Min = 60,
									Max = 1800,
									Decimals = 0,
									Callback = function(a8)
										aO.SpinSpeed = _tn(a8) or 360
									end,
								})
							end
							if aY("HeadlessChar") then
								a7:AddToggle("HeadlessChar", {
									Text = "Client Headless",
									Default = _F,
									Callback = function(a8)
										aO.HeadlessChar = a8 == _T
										if aO.HeadlessChar then
											aQ.applyHeadless(_T)
											H.schedEvery("character.headless", 0.5, function()
												if aZ("HeadlessChar", _F) then
													aQ.applyHeadless(_T)
												end
											end)
										else
											H.schedStop("character.headless")
											aQ.applyHeadless(_F)
										end
									end,
								})
							end
							if aY("AnimSpeedEnabled") then
								a7:AddToggle("AnimSpeedEnabled", {
									Text = "Animation Speed Boost",
									Default = _F,
									Callback = function(a8)
										aO.AnimSpeedEnabled = a8 == _T
									end,
								})
							end
							if aY("AnimSpeedValue") then
								a7:AddSlider("AnimSpeedValue", {
									Text = "Animation Speed",
									Default = 1.5,
									Min = 0.2,
									Max = 5.0,
									Decimals = 1,
									Callback = function(a8)
										aO.AnimSpeedValue = _tn(a8) or 1.5
									end,
								})
							end
							if aY("FreezeChar") then
								a7:AddToggle("FreezeChar", {
									Text = "Freeze Character",
									Default = _F,
									Callback = function(a8)
										aO.FreezeChar = a8 == _T
										aQ.setFreeze(aO.FreezeChar)
									end,
								})
							end
							if aY("SitChar") then
								a7:AddToggle("SitChar", {
									Text = "Sit Character",
									Default = _F,
									Callback = function(a8)
										aO.SitChar = a8 == _T
										local a9 = H.getHumanoid(aX)
										if a9 then
											a9.Sit = aO.SitChar
										end
									end,
								})
							end
							a7:AddButton({
								Text = "Launch / Fling Self",
								Callback = function()
									aQ.flingSelf()
								end,
							})
						end
						aQ.bindInfiniteJump()
					end
					do
						local a6 = {
							["JetBrains Mono"] = 0,
							["UI"] = 0,
							["System"] = 1,
							["Plex"] = 2,
							["Monospace"] = 3,
							["Code"] = 3,
						}
						local function a7()
							if RT.Esp.DrawingAvailable == _F then
								return nil
							end
							local a8 = H.resolveExecGlobal("Drawing")
							if type(a8) == "table" and type(a8.new) == "function" then
								local a9, a_ = _pc(a8.new, "Line")
								if a9 and a_ then
									_pc(function()
										a_:Remove()
									end)
									RT.Esp.DrawingAvailable = _T
									return a8
								end
							end
							RT.Esp.DrawingAvailable = _F
							return nil
						end
						local function a8(a9, a_, ba)
							if not a9 then
								return nil
							end
							local ok, bc = _pc(a9.new, a_)
							if not ok or not bc then
								return nil
							end
							if type(ba) == "table" then
								for k, v in _pr(ba) do
									_pc(function()
										bc[k] = v
									end)
								end
							end
							return bc
						end
						local function a9(a_)
							if not a_ then
								return
							end
							_pc(function()
								a_.Visible = _F
								if type(a_.Remove) == "function" then
									a_:Remove()
								elseif type(a_.Destroy) == "function" then
									a_:Destroy()
								end
							end)
						end
						function aR.calculateBox(a_, ba)
							if not a_ or not ba then
								return nil
							end
							local bc = H.safeFindFirstChild(a_, "HumanoidRootPart")
								or H.safeFindFirstChild(a_, "Torso")
								or a_.PrimaryPart
							local bd = H.safeFindFirstChild(a_, "Head") or bc
							if not bc or not bd then
								return nil
							end
							local be = bd.Position + _vn(0, 1.15, 0)
							local bf = bc.Position - _vn(0, 3.1, 0)
							local bh, bi = ba:WorldToViewportPoint(be)
							local bj, bk = ba:WorldToViewportPoint(bf)
							local bl, bm = ba:WorldToViewportPoint(bc.Position)
							if not bm and not bi and not bk then
								return nil
							end
							if bl.Z <= 0 then
								return nil
							end
							local bn = _mx(12, _ma(bj.Y - bh.Y))
							local bo = _mx(8, bn * 0.58)
							local x = bl.X - bo * 0.5
							local y = bh.Y
							return x, y, bo, bn, bl.Z, bc.Position
						end
						function aR.destroyPlayerDrawEntry(a_)
							local ba = RT.Esp.Cache[a_]
							if not ba then
								return
							end
							a9(ba.BoxOutline)
							a9(ba.Box)
							a9(ba.Glow)
							a9(ba.HealthOutline)
							a9(ba.HealthBar)
							a9(ba.ArmorOutline)
							a9(ba.ArmorBar)
							a9(ba.Tracer)
							a9(ba.NameText)
							a9(ba.SubText)
							for _, bc in _ip(ba.Corners or {}) do
								a9(bc)
							end
							if ba.Highlight then
								_pc(function()
									ba.Highlight:Destroy()
								end)
							end
							RT.Esp.Cache[a_] = nil
						end
						function aR.clearAllDrawingESP()
							for a_ in _pr(RT.Esp.Cache) do
								aR.destroyPlayerDrawEntry(a_)
							end
						end
						function aR.setLocalPlayerESP(a_)
							aO.LocalPlayerESP = a_ == _T
							if not aO.LocalPlayerESP and aX then
								aR.destroyPlayerDrawEntry(aX)
							end
						end
						local function a_(ba)
							if not ba then
								return
							end
							local bc = {
								ba.BoxOutline,
								ba.Box,
								ba.Glow,
								ba.HealthOutline,
								ba.HealthBar,
								ba.ArmorOutline,
								ba.ArmorBar,
								ba.Tracer,
								ba.NameText,
								ba.SubText,
							}
							for _, d in _ip(bc) do
								if d then
									d.Visible = _F
								end
							end
							for _, bd in _ip(ba.Corners or {}) do
								bd.Visible = _F
							end
						end
						function aR.renderSlimeTimeESP()
							if not aZ("PlayerESPEnabled", _F) then
								aR.clearAllDrawingESP()
								return
							end
							local ba = a7()
							local bc = H.getCamera()
							if not ba or not bc or not aW.Players then
								return
							end
							local bd = H.getRoot(aX)
							local be = _tn(aZ("ESPMaxDistance", 2500)) or 2500
							local bf = aZ("ESPBoxType", "2D")
							local bh = aZ("ESPGlow", _T)
							local bi = aZ("ESPTracers", _F)
							local bj = aZ("ESPShowHealthBar", _T)
							local bk = aZ("ESPArmorBar", _T)
							local bl = _tn(aZ("ESPTextSize", 13)) or 13
							local bm = a6[aZ("ESPFontName", "JetBrains Mono")] or 3
							local bn = aZ("ESPBoxTopColor", aZ("HighlightColor", _cr(165, 110, 255)))
							local bo = aZ("ESPBoxBotColor", _cr(255, 255, 255))
							local bp = aZ("LocalPlayerESP", _F)
							local bq = aZ("ESPTargetOnly", _F)
							local br = aZ("ESPTargetPlayer", "")
							local bs = aZ("ShowStyleESP", _T)
							local bt = bc.ViewportSize
							for _, bu in _ip(aW.Players:GetPlayers()) do
								local bw = _F
								if bu == aX and not bp then
									bw = _T
								elseif bq and br ~= "" and bu.Name ~= br then
									bw = _T
								end
								local bx = not bw and H.getCharacter(bu) or nil
								local by = bx and H.getHumanoid(bx)
								if bw or not bx or not by or by.Health <= 0 then
									aR.destroyPlayerDrawEntry(bu)
								else
									local x, y, w, h, _, bz = aR.calculateBox(bx, bc)
									local bA = (bd and bz) and (bz - bd.Position).Magnitude or 0
									local bB = RT.Esp.Cache[bu]
									if not bB then
										local bC = {}
										for i = 1, 8 do
											bC[i] = a8(ba, "Line", { Thickness = 1.5, Visible = _F })
										end
										bB = {
											BoxOutline = a8(
												ba,
												"Square",
												{ Thickness = 3, Color = _cn(0, 0, 0), Filled = _F, Visible = _F }
											),
											Box = a8(ba, "Square", { Thickness = 1.2, Filled = _F, Visible = _F }),
											Glow = a8(ba, "Square", { Filled = _T, Transparency = 0.22, Visible = _F }),
											HealthOutline = a8(
												ba,
												"Square",
												{ Filled = _T, Color = _cn(0, 0, 0), Visible = _F }
											),
											HealthBar = a8(ba, "Square", { Filled = _T, Visible = _F }),
											ArmorOutline = a8(
												ba,
												"Square",
												{ Filled = _T, Color = _cn(0, 0, 0), Visible = _F }
											),
											ArmorBar = a8(
												ba,
												"Square",
												{ Filled = _T, Color = _cr(80, 175, 255), Visible = _F }
											),
											Tracer = a8(ba, "Line", { Thickness = 1.2, Visible = _F }),
											NameText = a8(ba, "Text", { Center = _T, Outline = _T, Visible = _F }),
											SubText = a8(ba, "Text", { Center = _T, Outline = _T, Visible = _F }),
											Corners = bC,
										}
										RT.Esp.Cache[bu] = bB
									end
									if not x or bA > be then
										a_(bB)
									else
										if bf == "2D" then
											bB.BoxOutline.Position = _v2(x, y)
											bB.BoxOutline.Size = _v2(w, h)
											bB.BoxOutline.Visible = _T
											bB.Box.Position = _v2(x, y)
											bB.Box.Size = _v2(w, h)
											bB.Box.Color = bn
											bB.Box.Visible = _T
											for _, ln in _ip(bB.Corners) do
												ln.Visible = _F
											end
										elseif bf == "Corner" then
											bB.BoxOutline.Visible = _F
											bB.Box.Visible = _F
											local bC = _mx(4, w * 0.28)
											local bD = _mx(4, h * 0.28)
											local bE = {
												{ _v2(x, y), _v2(x + bC, y) },
												{ _v2(x, y), _v2(x, y + bD) },
												{ _v2(x + w, y), _v2(x + w - bC, y) },
												{ _v2(x + w, y), _v2(x + w, y + bD) },
												{ _v2(x, y + h), _v2(x + bC, y + h) },
												{ _v2(x, y + h), _v2(x, y + h - bD) },
												{ _v2(x + w, y + h), _v2(x + w - bC, y + h) },
												{ _v2(x + w, y + h), _v2(x + w, y + h - bD) },
											}
											for i, ln in _ip(bB.Corners) do
												ln.From = bE[i][1]
												ln.To = bE[i][2]
												ln.Color = bn
												ln.Visible = _T
											end
										else
											bB.BoxOutline.Visible = _F
											bB.Box.Visible = _F
											for _, ln in _ip(bB.Corners) do
												ln.Visible = _F
											end
										end
										if bh and bf ~= "Off" then
											bB.Glow.Position = _v2(x, y)
											bB.Glow.Size = _v2(w, h)
											bB.Glow.Color = bn
											bB.Glow.Visible = _T
										else
											bB.Glow.Visible = _F
										end
										local bC = by.MaxHealth > 0 and _mc(by.Health / by.MaxHealth, 0, 1) or 0
										if bj then
											local bD = _mx(2, h * bC)
											bB.HealthOutline.Position = _v2(x - 6, y - 1)
											bB.HealthOutline.Size = _v2(4, h + 2)
											bB.HealthOutline.Visible = _T
											bB.HealthBar.Position = _v2(x - 5, y + (h - bD))
											bB.HealthBar.Size = _v2(2, bD)
											bB.HealthBar.Color = _cr(_mf(255 * (1 - bC)), _mf(235 * bC), 70)
											bB.HealthBar.Visible = _T
										else
											bB.HealthOutline.Visible = _F
											bB.HealthBar.Visible = _F
										end
										local bD = _tn(bx:GetAttribute("Armor"))
											or _tn(bx:GetAttribute("Posture"))
											or _tn(bx:GetAttribute("BlockHealth"))
										local bE = _tn(bx:GetAttribute("MaxArmor"))
											or _tn(bx:GetAttribute("MaxPosture"))
											or 100
										if bk and bD and bE > 0 then
											local bF = _mc(bD / bE, 0, 1)
											local bG = _mx(2, h * bF)
											bB.ArmorOutline.Position = _v2(x + w + 2, y - 1)
											bB.ArmorOutline.Size = _v2(4, h + 2)
											bB.ArmorOutline.Visible = _T
											bB.ArmorBar.Position = _v2(x + w + 3, y + (h - bG))
											bB.ArmorBar.Size = _v2(2, bG)
											bB.ArmorBar.Visible = _T
										else
											bB.ArmorOutline.Visible = _F
											bB.ArmorBar.Visible = _F
										end
										if bi then
											bB.Tracer.From = _v2(bt.X * 0.5, bt.Y)
											bB.Tracer.To = _v2(x + w * 0.5, y + h)
											bB.Tracer.Color = bn
											bB.Tracer.Visible = _T
										else
											bB.Tracer.Visible = _F
										end
										local bF = (bu.DisplayName ~= "" and bu.DisplayName) or bu.Name
										local bG = ""
										if bs then
											local st = bx:GetAttribute("Style") or bu:GetAttribute("Style")
											if st then
												bG = " [" .. _ts(st) .. "]"
											end
										end
										bB.NameText.Text = bF .. bG
										bB.NameText.Size = bl
										bB.NameText.Font = bm
										bB.NameText.Color = bo
										bB.NameText.Position = _v2(x + w * 0.5, y - bl - 3)
										bB.NameText.Visible = _T
										bB.SubText.Text = _sf("%dHP | %dm", _mf(by.Health), _mf(bA))
										bB.SubText.Size = _mx(11, bl - 1)
										bB.SubText.Font = bm
										bB.SubText.Color = bn
										bB.SubText.Position = _v2(x + w * 0.5, y + h + 2)
										bB.SubText.Visible = _T
									end
								end
							end
							for bu in _pr(RT.Esp.Cache) do
								if not bu.Parent then
									aR.destroyPlayerDrawEntry(bu)
								end
							end
						end
						local function ba(bc, bd)
							local be = bc[bd]
							if not be then
								return
							end
							if be.hl then
								_pc(function()
									be.hl:Destroy()
								end)
							end
							if be.bb then
								_pc(function()
									be.bb:Destroy()
								end)
							end
							bc[bd] = nil
						end
						local function bc(bd, be, bf, bh, bi)
							if _tf(be) ~= "Instance" or not be.Parent then
								ba(bd, be)
								return
							end
							local bj = be:IsA("BasePart") and be or H.safeFindFirstChildWhichIsA(be, "BasePart", _T)
							if not bj then
								return
							end
							local bk = bd[be]
							if not bk then
								local hl = _iw("Highlight")
								hl.Name = "_KH_WorldEspHL"
								hl.Adornee = be
								hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
								hl.FillTransparency = 0.65
								hl.OutlineTransparency = 0
								hl.Parent = be
								local bb = _iw("BillboardGui")
								bb.Name = "_KH_WorldEspBB"
								bb.Adornee = bj
								bb.Size = _uo(200, 36)
								bb.StudsOffsetWorldSpace = _vn(0, 2.5, 0)
								bb.AlwaysOnTop = _T
								bb.Parent = bj
								local bl = _iw("TextLabel")
								bl.Size = _us(1, 1)
								bl.BackgroundTransparency = 1
								bl.Font = Enum.Font.GothamBold
								bl.TextSize = 12
								bl.TextStrokeTransparency = 0.25
								bl.Parent = bb
								bk = { hl = hl, bb = bb, lbl = bl, part = bj }
								bd[be] = bk
							end
							local bl = _tf(bf) == "Color3" and bf or _cr(255, 200, 90)
							bk.hl.FillColor = bl
							bk.hl.OutlineColor = bl
							bk.lbl.TextColor3 = bl
							local bm = ""
							if bi and bk.part and bk.part.Parent then
								bm = _sf(" [%dm]", _mf((bk.part.Position - bi.Position).Magnitude))
							end
							bk.lbl.Text = _ts(bh or be.Name) .. bm
						end
						function aR.AddWorldESP(bd, be)
							be = type(be) == "table" and be or {}
							local bf = H.getRoot(aX)
							bc(
								RT.Esp.CustomCache,
								bd,
								be.color or be.Color,
								be.text or be.Text or (_tf(bd) == "Instance" and bd.Name or "Target"),
								bf
							)
							return function()
								ba(RT.Esp.CustomCache, bd)
							end
						end
						function aR.RemoveWorldESP(bd)
							ba(RT.Esp.CustomCache, bd)
						end
						function aR.clearWorldESP(bd)
							if bd then
								local be = RT.Esp.WorldCache[bd]
								if be then
									for bf in _pr(be) do
										ba(be, bf)
									end
								end
							else
								for _, be in _pr(RT.Esp.WorldCache) do
									for bf in _pr(be) do
										ba(be, bf)
									end
								end
								for be in _pr(RT.Esp.CustomCache) do
									ba(RT.Esp.CustomCache, be)
								end
							end
						end
						function aR.stepWorldESP()
							local ws = H.getWorkspace()
							local bd = H.getRoot(aX)
							if not ws then
								return
							end
							local be = aZ("HalloweenDoorESP", _F)
							local bf = aZ("BasketballHoopESP", _F)
							local bh = aZ("ChessBoardESP", _F)
							local bi = aZ("AreaESP", _F)
							if not be then
								aR.clearWorldESP("Doors")
							end
							if not bf then
								aR.clearWorldESP("Hoops")
							end
							if not bh then
								aR.clearWorldESP("Chess")
							end
							if not bi then
								aR.clearWorldESP("Areas")
							end
							for bj in _pr(RT.Esp.CustomCache) do
								local bk = RT.Esp.CustomCache[bj]
								if _tf(bj) ~= "Instance" or not bj.Parent then
									ba(RT.Esp.CustomCache, bj)
								elseif bk and bd and bk.part and bk.part.Parent then
									local bl = bk.lbl.Text:gsub(" %[%d+m%]$", "")
									bk.lbl.Text = bl .. _sf(" [%dm]", _mf((bk.part.Position - bd.Position).Magnitude))
								end
							end
							if bi then
								RT.Esp.WorldCache.Areas = RT.Esp.WorldCache.Areas or {}
								local bj = aZ("AreaESPColor", _cr(235, 195, 95))
								for bk, bl in _pr(RT.AreaPartMap) do
									if bl and bl.Parent then
										bc(RT.Esp.WorldCache.Areas, bl, bj, bk, bd)
									end
								end
							end
							if not be and not bf and not bh then
								return
							end
							if os.clock() - RT.Esp.LastScanAt < 1.2 then
								return
							end
							RT.Esp.LastScanAt = os.clock()
							local ok, bj = _pc(ws.GetDescendants, ws)
							if not ok or type(bj) ~= "table" then
								return
							end
							RT.Esp.WorldCache.Doors = RT.Esp.WorldCache.Doors or {}
							RT.Esp.WorldCache.Hoops = RT.Esp.WorldCache.Hoops or {}
							RT.Esp.WorldCache.Chess = RT.Esp.WorldCache.Chess or {}
							local bk = aZ("HalloweenDoorESPColor", _cr(255, 160, 60))
							local bl = aZ("BasketballHoopESPColor", _cr(90, 220, 140))
							local bm = aZ("ChessBoardESPColor", _cr(110, 200, 255))
							for _, bn in _ip(bj) do
								if be and bn:IsA("ProximityPrompt") and bn.Enabled then
									local bo = bn.Parent
									local bp = (bo and bo.Name or bn.ObjectText or ""):lower()
									if
										(bo and bo:GetAttribute("DoorTag") ~= nil)
										or bp:find("trick")
										or bp:find("treat")
										or bp:find("candy")
									then
										bc(RT.Esp.WorldCache.Doors, bo or bn, bk, "Candy Door", bd)
									end
								elseif bf and bn:IsA("BasePart") then
									local bo = bn.Name:lower()
									if bo == "rim" or bo == "hoop" or bo:find("basketrim") then
										bc(RT.Esp.WorldCache.Hoops, bn, bl, "Hoop", bd)
									end
								elseif bh and bn:IsA("Model") then
									local bo = bn.Name:lower()
									if bo:find("chess") and H.safeFindFirstChildWhichIsA(bn, "Seat", _T) then
										bc(RT.Esp.WorldCache.Chess, bn, bm, "Chess Table", bd)
									end
								end
							end
						end
						local bd = aN.ESPTab or aK.ESPTab
						if bd and type(bd.AddGroupbox) == "function" then
							local be = bd:AddGroupbox("SlimeTime 2D Boxes & Bars", "layers")
							if aY("ESPBoxType") then
								be:AddDropdown("ESPBoxType", {
									Text = "Box Style",
									Values = { "2D", "Corner", "Off" },
									Default = "2D",
									Callback = function(bf)
										aO.ESPBoxType = type(bf) == "string" and bf or "2D"
									end,
								})
							end
							if aY("ESPGlow") then
								be:AddToggle("ESPGlow", {
									Text = "Box Glow Fill",
									Default = _T,
									Callback = function(bf)
										aO.ESPGlow = bf == _T
									end,
								})
							end
							if aY("ESPTracers") then
								be:AddToggle("ESPTracers", {
									Text = "Tracers",
									Default = _F,
									Callback = function(bf)
										aO.ESPTracers = bf == _T
									end,
								})
							end
							if aY("ESPShowHealthBar") then
								be:AddToggle("ESPShowHealthBar", {
									Text = "Health Bar",
									Default = _T,
									Callback = function(bf)
										aO.ESPShowHealthBar = bf == _T
									end,
								})
							end
							if aY("ESPArmorBar") then
								be:AddToggle("ESPArmorBar", {
									Text = "Armor / Posture Bar",
									Default = _T,
									Callback = function(bf)
										aO.ESPArmorBar = bf == _T
									end,
								})
							end
							if aY("ESPMaxDistance") then
								be:AddSlider("ESPMaxDistance", {
									Text = "Max ESP Distance",
									Default = 2500,
									Min = 100,
									Max = 5000,
									Decimals = 0,
									Callback = function(bf)
										aO.ESPMaxDistance = _tn(bf) or 2500
									end,
								})
							end
							if aY("ESPTextSize") then
								be:AddSlider("ESPTextSize", {
									Text = "ESP Text Size",
									Default = 13,
									Min = 10,
									Max = 22,
									Decimals = 0,
									Callback = function(bf)
										aO.ESPTextSize = _tn(bf) or 13
									end,
								})
							end
							if aY("ESPFontName") then
								be:AddDropdown("ESPFontName", {
									Text = "ESP Font",
									Description = "The font ESP text is written in",
									Values = { "JetBrains Mono", "UI", "System", "Plex", "Monospace", "Code" },
									Default = "JetBrains Mono",
									Callback = function(bf)
										aO.ESPFontName = type(bf) == "string" and bf or "JetBrains Mono"
									end,
								})
							end
							if aY("ESPBoxTopColor") then
								be:AddColorPicker("ESPBoxTopColor", {
									Text = "Box Color",
									Default = aO.ESPBoxTopColor,
									Callback = function(bf)
										if _tf(bf) == "Color3" then
											aO.ESPBoxTopColor = bf
										end
									end,
								})
							end
							if aY("ESPBoxBotColor") then
								be:AddColorPicker("ESPBoxBotColor", {
									Text = "Name Text Color",
									Default = aO.ESPBoxBotColor,
									Callback = function(bf)
										if _tf(bf) == "Color3" then
											aO.ESPBoxBotColor = bf
										end
									end,
								})
							end
							local bf = bd:AddGroupbox("World & Activity ESP", "compass")
							if aY("HalloweenDoorESP") then
								bf:AddToggle("HalloweenDoorESP", {
									Text = "Halloween Candy Door ESP",
									Default = _F,
									Callback = function(bh)
										aO.HalloweenDoorESP = bh == _T
									end,
								})
							end
							if aY("HalloweenDoorESPColor") then
								bf:AddColorPicker("HalloweenDoorESPColor", {
									Text = "Candy Door Color",
									Default = aO.HalloweenDoorESPColor,
									Callback = function(bh)
										if _tf(bh) == "Color3" then
											aO.HalloweenDoorESPColor = bh
										end
									end,
								})
							end
							if aY("BasketballHoopESP") then
								bf:AddToggle("BasketballHoopESP", {
									Text = "Basketball Hoop ESP",
									Default = _F,
									Callback = function(bh)
										aO.BasketballHoopESP = bh == _T
									end,
								})
							end
							if aY("ChessBoardESP") then
								bf:AddToggle("ChessBoardESP", {
									Text = "Chess Table ESP",
									Default = _F,
									Callback = function(bh)
										aO.ChessBoardESP = bh == _T
									end,
								})
							end
							if aY("AreaESP") then
								bf:AddToggle("AreaESP", {
									Text = "Area Hitbox ESP",
									Default = _F,
									Callback = function(bh)
										aO.AreaESP = bh == _T
									end,
								})
							end
						end
					end
					do
						function aR.applyFullBright(a6)
							if not aW.Lighting then
								return
							end
							if a6 then
								H.saveProp("lighting.fullbright", aW.Lighting, "Brightness")
								H.saveProp("lighting.fullbright", aW.Lighting, "ClockTime")
								H.saveProp("lighting.fullbright", aW.Lighting, "Ambient")
								H.saveProp("lighting.fullbright", aW.Lighting, "OutdoorAmbient")
								H.saveProp("lighting.fullbright", aW.Lighting, "GlobalShadows")
								aW.Lighting.Brightness = 2.5
								aW.Lighting.ClockTime = 14
								aW.Lighting.Ambient = _cr(200, 200, 200)
								aW.Lighting.OutdoorAmbient = _cr(200, 200, 200)
								aW.Lighting.GlobalShadows = _F
							else
								H.restoreProps("lighting.fullbright")
							end
						end
						function aR.applyNoFog(a6)
							if not aW.Lighting then
								return
							end
							if a6 then
								H.saveProp("lighting.nofog", aW.Lighting, "FogEnd")
								H.saveProp("lighting.nofog", aW.Lighting, "FogStart")
								aW.Lighting.FogStart = 0
								aW.Lighting.FogEnd = 1e6
								for _, a7 in _ip(aW.Lighting:GetChildren()) do
									if a7:IsA("Atmosphere") then
										H.saveProp("lighting.nofog", a7, "Density")
										H.saveProp("lighting.nofog", a7, "Haze")
										a7.Density = 0
										a7.Haze = 0
									end
								end
							else
								H.restoreProps("lighting.nofog")
							end
						end
						function aR.applyWeatherPreset(a6)
							if not aW.Lighting then
								return
							end
							H.restoreProps("lighting.weather")
							if a6 == "Default" then
								return
							end
							H.saveProp("lighting.weather", aW.Lighting, "ClockTime")
							H.saveProp("lighting.weather", aW.Lighting, "OutdoorAmbient")
							H.saveProp("lighting.weather", aW.Lighting, "FogEnd")
							if a6 == "Night" then
								aW.Lighting.ClockTime = 0
								aW.Lighting.OutdoorAmbient = _cr(55, 65, 95)
							elseif a6 == "Sunset" then
								aW.Lighting.ClockTime = 18.2
								aW.Lighting.OutdoorAmbient = _cr(190, 120, 95)
							elseif a6 == "Rain" then
								aW.Lighting.ClockTime = 11
								aW.Lighting.OutdoorAmbient = _cr(100, 110, 125)
								aW.Lighting.FogEnd = 450
							elseif a6 == "No Atmosphere" then
								for _, a7 in _ip(aW.Lighting:GetChildren()) do
									if a7:IsA("Atmosphere") or a7:IsA("Clouds") then
										H.saveProp("lighting.weather", a7, "Parent")
										if a7:IsA("Atmosphere") then
											H.saveProp("lighting.weather", a7, "Density")
											a7.Density = 0
										else
											H.saveProp("lighting.weather", a7, "Enabled")
											a7.Enabled = _F
										end
									end
								end
							end
						end
						function aR.applyWorldAmbient(a6, a7)
							if not aW.Lighting then
								return
							end
							if a6 and _tf(a7) == "Color3" then
								H.saveProp("lighting.ambient", aW.Lighting, "Ambient")
								H.saveProp("lighting.ambient", aW.Lighting, "OutdoorAmbient")
								aW.Lighting.Ambient = a7
								aW.Lighting.OutdoorAmbient = a7
							else
								H.restoreProps("lighting.ambient")
							end
						end
						function aR.applyHidePlayers(a6)
							if not aW.Players then
								return
							end
							if not a6 then
								H.restoreProps("perf.hideplayers")
								return
							end
							for _, a7 in _ip(aW.Players:GetPlayers()) do
								if a7 ~= aX and a7.Character then
									for _, a8 in _ip(a7.Character:GetDescendants()) do
										if a8:IsA("BasePart") or a8:IsA("Decal") then
											H.saveProp("perf.hideplayers", a8, "LocalTransparencyModifier")
											a8.LocalTransparencyModifier = 1
										end
									end
								end
							end
						end
						function aR.applyDisableParticles(a6)
							local ws = H.getWorkspace()
							if not a6 then
								H.restoreProps("perf.particles")
								return
							end
							if not ws then
								return
							end
							local ok, a7 = _pc(ws.GetDescendants, ws)
							if not ok or type(a7) ~= "table" then
								return
							end
							for _, a8 in _ip(a7) do
								if
									a8:IsA("ParticleEmitter")
									or a8:IsA("Trail")
									or a8:IsA("Beam")
									or a8:IsA("Fire")
									or a8:IsA("Smoke")
								then
									H.saveProp("perf.particles", a8, "Enabled")
									a8.Enabled = _F
								end
							end
						end
						function aR.applyHideScreenAFK(a6)
							if not a6 then
								if RT.Camera.HideScreenGui then
									_pc(function()
										RT.Camera.HideScreenGui:Destroy()
									end)
									RT.Camera.HideScreenGui = nil
									RT.Camera.HideScreenLabel = nil
								end
								return
							end
							if RT.Camera.HideScreenGui and RT.Camera.HideScreenGui.Parent then
								return
							end
							local a7 = H.resolveExecGlobal("gethui")
							local a8 = nil
							if type(a7) == "function" then
								local ok, a9 = _pc(a7)
								if ok and _tf(a9) == "Instance" then
									a8 = a9
								end
							end
							if not a8 then
								a8 = aW.CoreGui or H.safeFindFirstChildOfClass(aX, "PlayerGui")
							end
							if not a8 then
								return
							end
							local sg = _iw("ScreenGui")
							sg.Name = "_KH_GKAfkOverlay"
							sg.IgnoreGuiInset = _T
							sg.DisplayOrder = 999
							sg.ResetOnSpawn = _F
							local bg = _iw("Frame")
							bg.Size = _us(1, 1)
							bg.BackgroundColor3 = _cr(10, 10, 14)
							bg.BorderSizePixel = 0
							bg.Parent = sg
							local a9 = _iw("TextLabel")
							a9.Size = _us(1, 1)
							a9.BackgroundTransparency = 1
							a9.Font = Enum.Font.GothamBold
							a9.TextSize = 18
							a9.TextColor3 = _cr(220, 220, 235)
							a9.Text = "KATALYST — AFK Screen Saver Active"
							a9.Parent = bg
							sg.Parent = a8
							RT.Camera.HideScreenGui = sg
							RT.Camera.HideScreenLabel = a9
						end
						function aR.applyInfZoom(a6)
							if not aX then
								return
							end
							if a6 then
								H.saveProp("camera.zoom", aX, "CameraMaxZoomDistance")
								aX.CameraMaxZoomDistance = 10000
							else
								H.restoreProps("camera.zoom")
							end
						end
						function aR.applyFPSCap(a6, a7)
							local a8 = H.resolveExecGlobal("setfpscap")
							if type(a8) ~= "function" then
								return
							end
							if a6 then
								_pc(a8, _tn(a7) or 60)
							else
								_pc(a8, 0)
							end
						end
						function aR.stepCameraAndLighting(dt)
							RT.Camera.FPSFrames += 1
							local a6 = os.clock()
							if a6 - RT.Camera.FPSLastAt >= 0.5 then
								RT.Camera.FPSValue =
									_mf(RT.Camera.FPSFrames / _mx(0.01, a6 - RT.Camera.FPSLastAt) + 0.5)
								RT.Camera.FPSFrames = 0
								RT.Camera.FPSLastAt = a6
								if RT.Camera.PerfLabel then
									RT.Camera.PerfLabel:SetText(
										_sf("FPS: %d | Ping: %dms", RT.Camera.FPSValue, H.getPingMs())
									)
								end
								if RT.Camera.HideScreenLabel then
									local a7 = _mf((a6 - RT.StartTime) / 60)
									RT.Camera.HideScreenLabel.Text =
										_sf("KATALYST AFK | FPS: %d | Uptime: %dm", RT.Camera.FPSValue, a7)
								end
							end
							if aZ("GKFreecam", _F) then
								local a7 = H.getCamera()
								if a7 and aW.UserInputService then
									if not RT.Camera.FreecamActive then
										RT.Camera.FreecamActive = _T
										local rx, ry = a7.CFrame:ToEulerAnglesYXZ()
										RT.Camera.FreecamPitch = rx
										RT.Camera.FreecamYaw = ry
									end
									if aW.UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
										local a8 = aW.UserInputService:GetMouseDelta()
										local a9 = 0.0035 * (_tn(aZ("GKFreecamSens", 0.5)) or 0.5)
										RT.Camera.FreecamYaw = RT.Camera.FreecamYaw - a8.X * a9
										RT.Camera.FreecamPitch = _mc(RT.Camera.FreecamPitch - a8.Y * a9, -1.48, 1.48)
									end
									local a8 = _CF.fromEulerAnglesYXZ(RT.Camera.FreecamPitch, RT.Camera.FreecamYaw, 0)
									local a9 = (
										RT.SavedOriginals.FreeCamCFrame and RT.SavedOriginals.FreeCamCFrame.Position
									) or a7.CFrame.Position
									local cf = _cf(a9) * a8
									RT.SavedOriginals.FreeCamCFrame = cf
									a7.CFrame = cf
								end
							elseif RT.Camera.FreecamActive then
								RT.Camera.FreecamActive = _F
							end
							if aZ("NoBlur", _F) then
								local a7 = H.getCamera()
								local a8 = { aW.Lighting, a7 }
								for _, a9 in _ip(a8) do
									if a9 then
										for _, a_ in _ip(a9:GetChildren()) do
											if
												a_:IsA("BlurEffect")
												or a_.Name == "HealthServiceBlur"
												or a_.Name == "DownedBlur"
											then
												if a_:IsA("PostEffect") and a_.Enabled then
													H.saveProp("camera.noblur", a_, "Enabled")
													a_.Enabled = _F
												end
											end
										end
									end
								end
							end
							if aZ("ForceTime", _F) and aW.Lighting then
								aW.Lighting.ClockTime = _tn(aZ("ForceHour", 14)) or 14
							end
							local _ = dt
						end
						local a6 = aN.CameraTab or aK.CameraTab
						if a6 and type(a6.AddGroupbox) == "function" then
							local a7 = a6:AddGroupbox("Lighting & Weather", "cloud-moon")
							if aY("InfZoom") then
								a7:AddToggle("InfZoom", {
									Text = "Infinite Camera Zoom",
									Default = _F,
									Callback = function(a8)
										aO.InfZoom = a8 == _T
										aR.applyInfZoom(aO.InfZoom)
									end,
								})
							end
							if aY("NoBlur") then
								a7:AddToggle("NoBlur", {
									Text = "Disable Health / Downed Blur",
									Default = _F,
									Callback = function(a8)
										aO.NoBlur = a8 == _T
										if not aO.NoBlur then
											H.restoreProps("camera.noblur")
										end
									end,
								})
							end
							if aY("FullBright") then
								a7:AddToggle("FullBright", {
									Text = "FullBright",
									Default = _F,
									Callback = function(a8)
										aO.FullBright = a8 == _T
										aR.applyFullBright(aO.FullBright)
									end,
								})
							end
							if aY("NoFog") then
								a7:AddToggle("NoFog", {
									Text = "Remove Fog & Haze",
									Default = _F,
									Callback = function(a8)
										aO.NoFog = a8 == _T
										aR.applyNoFog(aO.NoFog)
									end,
								})
							end
							if aY("ForceTime") then
								a7:AddToggle("ForceTime", {
									Text = "Force Time of Day",
									Default = _F,
									Callback = function(a8)
										aO.ForceTime = a8 == _T
									end,
								})
							end
							if aY("ForceHour") then
								a7:AddSlider("ForceHour", {
									Text = "ClockTime (Hour)",
									Default = 14,
									Min = 0,
									Max = 24,
									Decimals = 1,
									Callback = function(a8)
										aO.ForceHour = _tn(a8) or 14
									end,
								})
							end
							if aY("WorldAmbientEnabled") then
								a7:AddToggle("WorldAmbientEnabled", {
									Text = "Custom World Ambient",
									Description = "The tint World Ambient uses",
									Default = _F,
									Callback = function(a8)
										aO.WorldAmbientEnabled = a8 == _T
										aR.applyWorldAmbient(
											aO.WorldAmbientEnabled,
											aZ("WorldAmbientColor", _cr(170, 170, 185))
										)
									end,
								})
							end
							if aY("WorldAmbientColor") then
								a7:AddColorPicker("WorldAmbientColor", {
									Text = "Ambient Color",
									Default = aO.WorldAmbientColor,
									Callback = function(a8)
										if _tf(a8) == "Color3" then
											aO.WorldAmbientColor = a8
											if aZ("WorldAmbientEnabled", _F) then
												aR.applyWorldAmbient(_T, a8)
											end
										end
									end,
								})
							end
							if aY("WeatherPreset") then
								a7:AddDropdown("WeatherPreset", {
									Text = "Weather Preset",
									Values = { "Default", "Night", "Sunset", "Rain", "No Atmosphere" },
									Default = "Default",
									Callback = function(a8)
										aO.WeatherPreset = type(a8) == "string" and a8 or "Default"
										aR.applyWeatherPreset(aO.WeatherPreset)
									end,
								})
							end
							local a8 = a6:AddGroupbox("Performance & AFK", "zap")
							RT.Camera.PerfLabel = a8:AddLabel("FPS: 60 | Ping: 0ms")
							if aY("HidePlayers") then
								a8:AddToggle("HidePlayers", {
									Text = "Hide Other Players",
									Default = _F,
									Callback = function(a9)
										aO.HidePlayers = a9 == _T
										aR.applyHidePlayers(aO.HidePlayers)
									end,
								})
							end
							if aY("DisableParticles") then
								a8:AddToggle("DisableParticles", {
									Text = "Disable Particles & Trails",
									Default = _F,
									Callback = function(a9)
										aO.DisableParticles = a9 == _T
										aR.applyDisableParticles(aO.DisableParticles)
									end,
								})
							end
							if aY("Disable3DRendering") then
								a8:AddToggle("Disable3DRendering", {
									Text = "Disable 3D Rendering",
									Default = _F,
									Callback = function(a9)
										aO.Disable3DRendering = a9 == _T
										if
											aW.RunService
											and type(aW.RunService.Set3dRenderingEnabled) == "function"
										then
											_pc(
												aW.RunService.Set3dRenderingEnabled,
												aW.RunService,
												not aO.Disable3DRendering
											)
										end
									end,
								})
							end
							if aY("HideScreenAFK") then
								a8:AddToggle("HideScreenAFK", {
									Text = "AFK Black Screen",
									Default = _F,
									Callback = function(a9)
										aO.HideScreenAFK = a9 == _T
										aR.applyHideScreenAFK(aO.HideScreenAFK)
									end,
								})
							end
							if aY("FPSCapEnabled") then
								a8:AddToggle("FPSCapEnabled", {
									Text = "Custom FPS Cap",
									Default = _F,
									Callback = function(a9)
										aO.FPSCapEnabled = a9 == _T
										aR.applyFPSCap(aO.FPSCapEnabled, aZ("FPSCapValue", 60))
									end,
								})
							end
							if aY("FPSCapValue") then
								a8:AddSlider("FPSCapValue", {
									Text = "FPS Cap",
									Default = 60,
									Min = 10,
									Max = 240,
									Decimals = 0,
									Callback = function(a9)
										aO.FPSCapValue = _tn(a9) or 60
										if aZ("FPSCapEnabled", _F) then
											aR.applyFPSCap(_T, aO.FPSCapValue)
										end
									end,
								})
							end
						end
					end
					do
						local a6 = {
							"trial",
							"mod",
							"moderator",
							"admin",
							"head admin",
							"developer",
							"co-creator",
							"owner",
							"staff",
							"helper",
						}
						local function a7(a8, a9, a_)
							local ba = _ts(aZ("WebhookURL", "") or "")
							if not ba:match("^https?://") or not aW.HttpService then
								return _F
							end
							local bc = os.clock()
							local bd = RT.Utility.WebhookBucket
							local be = {}
							for _, ts in _ip(bd.Used) do
								if bc - ts < 60 then
									_tin(be, ts)
								end
							end
							bd.Used = be
							if #bd.Used >= bd.PerMinute then
								return _F
							end
							_tin(bd.Used, bc)
							local bf = H.resolveExecGlobal("http_request") or H.resolveExecGlobal("request")
							if type(bf) ~= "function" then
								local bh = H.resolveExecGlobal("syn")
								if type(bh) == "table" and type(bh.request) == "function" then
									bf = bh.request
								end
							end
							if type(bf) ~= "function" then
								return _F
							end
							local bh, bi = _pc(
								aW.HttpService.JSONEncode,
								aW.HttpService,
								{
									embeds = {
										{
											title = _ts(a8),
											description = _ts(a9),
											color = _tn(a_) or 9662683,
											footer = {
												text = _sf(
													"Gakuran | Place %d | Players %d/%d",
													game.PlaceId,
													aW.Players and #aW.Players:GetPlayers() or 0,
													aW.Players and aW.Players.MaxPlayers or 0
												),
											},
										},
									},
								}
							)
							if not bh then
								return _F
							end
							_tks(function()
								_pc(
									bf,
									{ Url = ba, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = bi }
								)
							end)
							return _T
						end
						aR.sendWebhookEmbed = a7
						function aR.installAntiKickExt()
							if RT.Utility.AntiKickHooked then
								return
							end
							local a8 = H.resolveExecGlobal("hookmetamethod")
							local a9 = H.resolveExecGlobal("newcclosure")
							local a_ = H.resolveExecGlobal("getnamecallmethod")
							local ba = H.resolveExecGlobal("checkcaller")
							if type(a8) ~= "function" or type(a9) ~= "function" or type(a_) ~= "function" then
								return
							end
							RT.Utility.AntiKickHooked = _T
							_pc(function()
								local bc
								bc = a8(
									game,
									"__namecall",
									a9(function(self, ...)
										if aZ("AntiKick", _F) and self == aX then
											local bd = type(ba) == "function" and ba() or _F
											if not bd and _ts(a_()):lower() == "kick" then
												return nil
											end
										end
										return bc(self, ...)
									end)
								)
								RT.Utility.AntiKickOrig = bc
							end)
						end
						function aR.bindAutoRejoin()
							if RT.Utility.AutoRejoinBound then
								return
							end
							RT.Utility.AutoRejoinBound = _T
							if aW.GuiService then
								_pc(function()
									if aW.GuiService.ErrorMessageChanged then
										H.trackConn(
											"AutoRejoinGuiSvc",
											aW.GuiService.ErrorMessageChanged:Connect(function(a8)
												if S.Unloaded or not aZ("AutoRejoinDisconnect", _F) then
													return
												end
												if type(a8) == "string" and a8 ~= "" and aW.TeleportService and aX then
													_tkd(1.5, function()
														if aZ("AutoRejoinDisconnect", _F) then
															_pc(
																aW.TeleportService.TeleportToPlaceInstance,
																aW.TeleportService,
																game.PlaceId,
																game.JobId,
																aX
															)
														end
													end)
												end
											end)
										)
									end
								end)
							end
							if aW.CoreGui then
								_pc(function()
									local a8 = H.safeFindFirstChild(aW.CoreGui, "RobloxPromptGui")
									local a9 = a8 and H.safeFindFirstChild(a8, "promptOverlay")
									if a9 then
										H.trackConn(
											"AutoRejoinOverlay",
											a9.ChildAdded:Connect(function(a_)
												if S.Unloaded or not aZ("AutoRejoinDisconnect", _F) then
													return
												end
												if a_.Name == "ErrorPrompt" and aW.TeleportService and aX then
													_tkd(1.5, function()
														if aZ("AutoRejoinDisconnect", _F) then
															_pc(
																aW.TeleportService.Teleport,
																aW.TeleportService,
																game.PlaceId,
																aX
															)
														end
													end)
												end
											end)
										)
									end
								end)
							end
						end
						local function a8(a9)
							if not a9 or a9 == aX then
								return
							end
							if aZ("LegacyPlayerAlert", _F) and not RT.Utility.LegacyAlerted[a9] then
								local a_ = a9:GetAttribute("Legacy") == _T
									or a9:GetAttribute("isLegacy") == _T
									or (a9.AccountAge or 999) < 7
								if a_ then
									RT.Utility.LegacyAlerted[a9] = _T
									local ba = (a9.AccountAge or 999) < 7
											and _sf("%s is a brand new account (%dd old)", a9.Name, a9.AccountAge or 0)
										or _sf("A Legacy player is in your game: %s", a9.Name)
									a0("Player Alert", ba, 5, "Warning")
								end
							end
							if aZ("StaffWatcher", _F) and not RT.Utility.StaffAlerted[a9] then
								local a_ = game.CreatorId
								local ba = nil
								if game.CreatorType == Enum.CreatorType.Group and a_ > 0 then
									local bc, bd = _pc(a9.GetRoleInGroup, a9, a_)
									if bc and type(bd) == "string" then
										local be = bd:lower()
										for _, kw in _ip(a6) do
											if be:find(kw, 1, _T) then
												ba = bd
												break
											end
										end
									end
								elseif game.CreatorType == Enum.CreatorType.User and a9.UserId == a_ then
									ba = "Game Owner"
								end
								if ba then
									RT.Utility.StaffAlerted[a9] = ba
									local bc = _sf("%s (%s) detected in server", a9.Name, ba)
									a0("Staff Alert", bc, 7, "Warning")
									if aZ("WebhookStaffAlert", _F) then
										a7("Staff Detected", bc, 15158332)
									end
									if aZ("StaffAutoLeave", _F) and aX then
										_pc(aX.Kick, aX, "Katalyst: Staff detected (" .. a9.Name .. ")")
									elseif aZ("StaffAutoHop", _F) then
										aR.hopServer("Smallest")
									end
								end
							end
						end
						function aR.fetchPublicServers(a9)
							if not aW.HttpService then
								return {}
							end
							local a_ = (a9 == "Smallest") and "Asc" or "Desc"
							local ba = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								a_
							)
							local ok, bc = _pc(game.HttpGet, game, ba)
							if not ok or type(bc) ~= "string" then
								a0("Server Browser", "Failed to query Roblox server API", 3, "Error")
								return {}
							end
							local bd, be = _pc(aW.HttpService.JSONDecode, aW.HttpService, bc)
							if not bd or type(be) ~= "table" or type(be.data) ~= "table" then
								return {}
							end
							local bf = _tn(aZ("ServerMinPlayers", 0)) or 0
							local bh = _tn(aZ("ServerMaxPlayers", 100)) or 100
							local bi = {}
							for _, bj in _ip(be.data) do
								local bk = _tn(bj.playing) or 0
								local bl = _tn(bj.maxPlayers) or 100
								if bj.id and bj.id ~= game.JobId and bk < bl and bk >= bf and bk <= bh then
									_tin(bi, bj)
								end
							end
							if a9 == "Lowest Ping" then
								table.sort(bi, function(a, b)
									return (_tn(a.ping) or 9999) < (_tn(b.ping) or 9999)
								end)
							elseif a9 == "Smallest" then
								table.sort(bi, function(a, b)
									return (_tn(a.playing) or 999) < (_tn(b.playing) or 999)
								end)
							end
							table.clear(RT.Utility.ServerEntries)
							table.clear(RT.Utility.ServerMap)
							local bj = {}
							for bk, bl in _ip(bi) do
								local bm = _sf(
									"#%d  %d/%d players  %dms",
									bk,
									bl.playing or 0,
									bl.maxPlayers or 0,
									_mf(bl.ping or 0)
								)
								_tin(bj, bm)
								_tin(RT.Utility.ServerEntries, bl)
								RT.Utility.ServerMap[bm] = bl.id
							end
							if
								aL
								and aL.Options
								and aL.Options.ServerBrowserPick
								and aL.Options.ServerBrowserPick.SetValues
							then
								_pc(function()
									aL.Options.ServerBrowserPick:SetValues(bj)
								end)
							end
							return bj
						end
						function aR.hopServer(a9)
							local a_ = RT.Utility.ServerEntries
							if #a_ == 0 then
								aR.fetchPublicServers(a9 or aZ("ServerOrder", "Smallest"))
								a_ = RT.Utility.ServerEntries
							end
							if #a_ == 0 then
								a0("Server Hop", "No matching open servers found", 3, "Error")
								return _F
							end
							local ba = a_[1]
							if a9 == "Random" then
								ba = a_[math.random(1, #a_)]
							end
							if ba and ba.id and aW.TeleportService and aX then
								if aZ("WebhookServerHop", _F) then
									a7(
										"Server Hopping",
										_sf(
											"Hopping to server `%s` (%d/%d players)",
											_ts(ba.id),
											ba.playing or 0,
											ba.maxPlayers or 0
										),
										3447003
									)
								end
								a0(
									"Server Hop",
									_sf(
										"Hopping to %d/%d (%dms)",
										ba.playing or 0,
										ba.maxPlayers or 0,
										_mf(ba.ping or 0)
									),
									3,
									"Success"
								)
								_pc(
									aW.TeleportService.TeleportToPlaceInstance,
									aW.TeleportService,
									game.PlaceId,
									ba.id,
									aX
								)
								return _T
							end
							return _F
						end
						local function a9(a_, ba)
							if not aZ("ChatSpyEnabled", _F) then
								return
							end
							local bc = _sf("[%s]: %s", _ts(a_), _ts(ba))
							_tin(RT.Utility.ChatLines, bc)
							if #RT.Utility.ChatLines > 30 then
								_trm(RT.Utility.ChatLines, 1)
							end
							if RT.Utility.ChatSpyList then
								RT.Utility.ChatSpyList:SetText(_tcc(RT.Utility.ChatLines, "\n"))
							end
						end
						function aR.bindChatSpy()
							if RT.Utility.ChatBound then
								return
							end
							RT.Utility.ChatBound = _T
							if aW.Players then
								for _, a_ in _ip(aW.Players:GetPlayers()) do
									_pc(function()
										if a_ and a_.Chatted then
											H.trackConn(
												"Chat_" .. _ts(a_.UserId),
												a_.Chatted:Connect(function(ba)
													a9(a_.Name, ba)
												end)
											)
										end
									end)
								end
							end
							if aW.TextChatService then
								_pc(function()
									if aW.TextChatService.MessageReceived then
										H.trackConn(
											"TextChatSpy",
											aW.TextChatService.MessageReceived:Connect(function(a_)
												if a_ and a_.TextSource and a_.Text then
													local ba = a_.TextSource.Name or _ts(a_.TextSource.UserId)
													a9(ba, a_.Text)
												end
											end)
										)
									end
								end)
							end
						end
						function aR.stepUtility()
							if aZ("IdleKeepAlive", _F) and aW.VirtualUser then
								local a_ = os.clock()
								local ba = _tn(aZ("IdleInterval", 240)) or 240
								if a_ - RT.Utility.IdleLastPulseAt >= ba then
									RT.Utility.IdleLastPulseAt = a_
									_pc(function()
										aW.VirtualUser:CaptureController()
										aW.VirtualUser:ClickButton2(_v2(0, 0))
									end)
								end
							end
							if RT.Utility.HopTimer.Active then
								local a_ = _mx(0, math.ceil(RT.Utility.HopTimer.Deadline - os.clock()))
								if RT.Utility.HopTimer.Label then
									local ba = _mf(a_ / 60)
									local bc = a_ % 60
									RT.Utility.HopTimer.Label:SetText(_sf("Hop Timer: %02d:%02d", ba, bc))
								end
								if a_ <= 0 then
									RT.Utility.HopTimer.Active = _F
									a0("Hop Timer", "Time's up, leaving for a fresh server", 3)
									aR.hopServer(aZ("ServerOrder", "Smallest"))
								end
							end
							if aZ("CombatProximityAlert", _F) and aW.Players then
								local a_ = H.getRoot(aX)
								if a_ then
									local ba = _tn(aZ("GKNearbyRange", 60)) or 60
									local bc = os.clock()
									for _, bd in _ip(aW.Players:GetPlayers()) do
										if bd ~= aX and bd.Character then
											local be = H.safeFindFirstChild(bd.Character, "HumanoidRootPart")
											local bf = H.getHumanoid(bd.Character)
											local bh = bf and H.safeFindFirstChildOfClass(bf, "Animator")
											if be and bh and (be.Position - a_.Position).Magnitude <= ba then
												local bi = _F
												for _, tr in _ip(bh:GetPlayingAnimationTracks()) do
													local nm = (tr.Name or ""):lower()
													if
														nm:find("m1")
														or nm:find("m2")
														or nm:find("swing")
														or nm:find("punch")
														or nm:find("attack")
													then
														bi = _T
														break
													end
												end
												if bi and (bc - (RT.Utility.CombatAlerted[bd] or 0)) > 6 then
													RT.Utility.CombatAlerted[bd] = bc
													a0(
														"Combat Proximity",
														_sf("%s is swinging nearby!", bd.Name),
														3,
														"Warning"
													)
												end
											end
										end
									end
								end
							end
						end
						local a_ = aN.UtilityTab or aK.UtilityTab
						if a_ and type(a_.AddGroupbox) == "function" then
							local ba = a_:AddGroupbox("Watchdogs & Auto Rejoin", "shield-alert")
							if aY("IdleKeepAlive") then
								ba:AddToggle("IdleKeepAlive", {
									Text = "Periodic Idle Keep-Alive",
									Default = _F,
									Callback = function(bc)
										aO.IdleKeepAlive = bc == _T
									end,
								})
							end
							if aY("AutoRejoinDisconnect") then
								ba:AddToggle("AutoRejoinDisconnect", {
									Text = "Auto Rejoin on Disconnect",
									Default = _F,
									Callback = function(bc)
										aO.AutoRejoinDisconnect = bc == _T
										if aO.AutoRejoinDisconnect then
											aR.bindAutoRejoin()
										end
									end,
								})
							end
							if aY("StaffWatcher") then
								ba:AddToggle("StaffWatcher", {
									Text = "Staff / Admin Detector",
									Default = _F,
									Callback = function(bc)
										aO.StaffWatcher = bc == _T
										if aO.StaffWatcher and aW.Players then
											for _, bd in _ip(aW.Players:GetPlayers()) do
												a8(bd)
											end
										end
									end,
								})
							end
							if aY("LegacyPlayerAlert") then
								ba:AddToggle("LegacyPlayerAlert", {
									Text = "Legacy / New Account Alert",
									Description = "Alerts on Legacy players or brand-new accounts",
									Default = _F,
									Callback = function(bc)
										aO.LegacyPlayerAlert = bc == _T
										if aO.LegacyPlayerAlert and aW.Players then
											for _, bd in _ip(aW.Players:GetPlayers()) do
												a8(bd)
											end
										end
									end,
								})
							end
							if aY("StaffAutoHop") then
								ba:AddToggle("StaffAutoHop", {
									Text = "Auto Hop on Staff Join",
									Default = _F,
									Callback = function(bc)
										aO.StaffAutoHop = bc == _T
									end,
								})
							end
							if aY("StaffAutoLeave") then
								ba:AddToggle("StaffAutoLeave", {
									Text = "Auto Leave on Staff Join",
									Default = _F,
									Callback = function(bc)
										aO.StaffAutoLeave = bc == _T
									end,
								})
							end
							if aY("CombatProximityAlert") then
								ba:AddToggle("CombatProximityAlert", {
									Text = "Combat Swing Proximity Alert",
									Default = _F,
									Callback = function(bc)
										aO.CombatProximityAlert = bc == _T
									end,
								})
							end
							local bc = a_:AddGroupbox("Server Browser & Hop Timer", "server")
							if aY("ServerOrder") then
								bc:AddDropdown("ServerOrder", {
									Text = "Browser Sort",
									Values = { "Smallest", "Most Players", "Lowest Ping", "Random" },
									Default = "Smallest",
									Callback = function(bd)
										aO.ServerOrder = type(bd) == "string" and bd or "Smallest"
									end,
								})
							end
							if aY("ServerMinPlayers") then
								bc:AddSlider("ServerMinPlayers", {
									Text = "Min Players",
									Default = 0,
									Min = 0,
									Max = 50,
									Decimals = 0,
									Callback = function(bd)
										aO.ServerMinPlayers = _tn(bd) or 0
									end,
								})
							end
							if aY("ServerMaxPlayers") then
								bc:AddSlider("ServerMaxPlayers", {
									Text = "Max Players",
									Default = 100,
									Min = 1,
									Max = 100,
									Decimals = 0,
									Callback = function(bd)
										aO.ServerMaxPlayers = _tn(bd) or 100
									end,
								})
							end
							if aY("ServerBrowserPick") then
								bc:AddDropdown("ServerBrowserPick", {
									Text = "Public Servers",
									Values = {},
									Default = nil,
									Callback = function(bd)
										RT.Utility.SelectedServer = type(bd) == "string" and bd or ""
									end,
								})
							end
							bc:AddButtonRow({
								Text = "Fetch Servers",
								Callback = function()
									local bd = aR.fetchPublicServers(aZ("ServerOrder", "Smallest"))
									a0("Server Browser", _sf("Loaded %d servers", #bd), 3, "Success")
								end,
							}, {
								Text = "Join Selected",
								Callback = function()
									local bd = RT.Utility.ServerMap[RT.Utility.SelectedServer]
									if bd and aW.TeleportService and aX then
										_pc(
											aW.TeleportService.TeleportToPlaceInstance,
											aW.TeleportService,
											game.PlaceId,
											bd,
											aX
										)
									else
										a0("Server Browser", "Fetch and select a server first", 3, "Error")
									end
								end,
							})
							bc:AddButton({
								Text = "Copy Server Invite Link",
								Description = "Copies the server invite",
								Callback = function()
									local bd = _sf(
										"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
										game.PlaceId,
										_ts(game.JobId)
									)
									local be = H.resolveExecGlobal("setclipboard")
									if type(be) == "function" then
										_pc(be, bd)
										a0("Server Invite", "Copied invite link to clipboard", 3, "Success")
									else
										a0("Server Invite", bd, 4)
									end
								end,
							})
							RT.Utility.HopTimer.Label = bc:AddLabel("Hop Timer: Off")
							if aY("HopTimerMinutes") then
								bc:AddSlider("HopTimerMinutes", {
									Text = "Hop Timer (min)",
									Default = 30,
									Min = 1,
									Max = 180,
									Decimals = 0,
									Callback = function(bd)
										aO.HopTimerMinutes = _tn(bd) or 30
									end,
								})
							end
							if aY("HopTimerEnabled") then
								bc:AddToggle("HopTimerEnabled", {
									Text = "Enable Hop Timer",
									Default = _F,
									Callback = function(bd)
										aO.HopTimerEnabled = bd == _T
										RT.Utility.HopTimer.Active = aO.HopTimerEnabled
										if aO.HopTimerEnabled then
											local be = _tn(aZ("HopTimerMinutes", 30)) or 30
											RT.Utility.HopTimer.Deadline = os.clock() + be * 60
										elseif RT.Utility.HopTimer.Label then
											RT.Utility.HopTimer.Label:SetText("Hop Timer: Off")
										end
									end,
								})
							end
							local bd = a_:AddGroupbox("Chat Spy, Webhooks & Diagnostics", "terminal")
							if aY("ChatSpyEnabled") then
								bd:AddToggle("ChatSpyEnabled", {
									Text = "Chat Spy",
									Default = _F,
									Callback = function(be)
										aO.ChatSpyEnabled = be == _T
										if aO.ChatSpyEnabled then
											aR.bindChatSpy()
										end
									end,
								})
							end
							RT.Utility.ChatSpyList = bd:AddLabel("Chat Log: (empty)")
							bd:AddButton({
								Text = "Clear Chat Log",
								Callback = function()
									table.clear(RT.Utility.ChatLines)
									if RT.Utility.ChatSpyList then
										RT.Utility.ChatSpyList:SetText("Chat Log: (empty)")
									end
								end,
							})
							bd:AddDivider()
							if aY("WebhookStaffAlert") then
								bd:AddToggle("WebhookStaffAlert", {
									Text = "Webhook Staff Alerts",
									Default = _F,
									Callback = function(be)
										aO.WebhookStaffAlert = be == _T
									end,
								})
							end
							if aY("WebhookServerHop") then
								bd:AddToggle("WebhookServerHop", {
									Text = "Webhook Server Hops",
									Default = _F,
									Callback = function(be)
										aO.WebhookServerHop = be == _T
									end,
								})
							end
							if aY("WebhookDeathAlert") then
								bd:AddToggle("WebhookDeathAlert", {
									Text = "Webhook Death Alerts",
									Default = _F,
									Callback = function(be)
										aO.WebhookDeathAlert = be == _T
									end,
								})
							end
							bd:AddButton({
								Text = "Send Test Webhook",
								Callback = function()
									if a7("Katalyst Test", "Webhook connection verified for Gakuran.", 5763719) then
										a0("Webhook", "Test embed sent", 3, "Success")
									else
										a0("Webhook", "Set a valid Webhook URL first", 3, "Error")
									end
								end,
							})
							bd:AddButtonRow({
								Text = "Inspect Workspace",
								Callback = function()
									local be = H.dumpHierarchySummary()
									a0("Workspace Summary", be:sub(1, 220), 6)
								end,
							}, {
								Text = "Inspect Char Values",
								Callback = function()
									local be = H.dumpCharacterValues()
									a0("Character Values", be:sub(1, 220), 6)
								end,
							})
						end
						aR.checkPlayerWatchdog = a8
					end
					do
						local a6 = 0
						a3("M02_Scheduler", function(dt)
							if S.Unloaded then
								return
							end
							H.schedStep(dt)
						end)
						a3("M02_Activities", function()
							if S.Unloaded then
								return
							end
							aQ.stepHalloween()
							aQ.stepBasketball()
							aQ.stepChess()
						end)
						a3("M02_MovementAndTP", function(dt)
							if S.Unloaded then
								return
							end
							aQ.stepMovement(dt)
							if aZ("LoopTeleportPlayer", _F) then
								local a7 = os.clock()
								if a7 - a6 >= 0.15 then
									a6 = a7
									local a8 = H.findPlayerByName(aZ("TargetPlayerTP", ""))
									local a9 = a8 and H.getRoot(a8)
									local a_ = H.getRoot(aX)
									if a9 and a_ then
										a_.CFrame = aQ.getPlayerOffsetCFrame(a9)
									end
								end
							end
						end)
						a3("M02_WorldESPAndUtility", function()
							if S.Unloaded then
								return
							end
							aR.stepWorldESP()
							aR.stepUtility()
						end)
						a4("M02_SlimeTimeAndCamera", function(dt)
							if S.Unloaded then
								return
							end
							aR.renderSlimeTimeESP()
							aR.stepCameraAndLighting(dt)
						end)
						if aW.Players then
							H.trackConn(
								"M02_PlayerAdded",
								aW.Players.PlayerAdded:Connect(function(a7)
									if S.Unloaded then
										return
									end
									if aR.checkPlayerWatchdog then
										aR.checkPlayerWatchdog(a7)
									end
									_pc(function()
										if a7 and a7.Chatted then
											H.trackConn(
												"Chat_" .. _ts(a7.UserId),
												a7.Chatted:Connect(function(a8)
													if aZ("ChatSpyEnabled", _F) and RT.Utility.ChatSpyList then
														_tin(RT.Utility.ChatLines, _sf("[%s]: %s", a7.Name, _ts(a8)))
														if #RT.Utility.ChatLines > 30 then
															_trm(RT.Utility.ChatLines, 1)
														end
														RT.Utility.ChatSpyList:SetText(_tcc(RT.Utility.ChatLines, "\n"))
													end
												end)
											)
										end
									end)
								end)
							)
							H.trackConn(
								"M02_PlayerRemoving",
								aW.Players.PlayerRemoving:Connect(function(a7)
									aR.destroyPlayerDrawEntry(a7)
									RT.Utility.StaffAlerted[a7] = nil
									RT.Utility.LegacyAlerted[a7] = nil
									RT.Utility.CombatAlerted[a7] = nil
									H.dropConn("Chat_" .. _ts(a7.UserId))
									if RT.Spectate.Active and a7.Name == RT.Spectate.TargetName then
										aQ.setSpectate(_F)
									end
								end)
							)
						end
						if aX then
							local function a7(a8)
								if S.Unloaded or not a8 then
									return
								end
								if aZ("HeadlessChar", _F) then
									task.defer(function()
										aQ.applyHeadless(_T)
									end)
								end
								if aZ("AutoReturnSavedSpot", _F) then
									_tkd(0.35, function()
										if not S.Unloaded and aZ("AutoReturnSavedSpot", _F) then
											aQ.teleportSavedSpot()
										end
									end)
								end
								local a9 = H.safeFindFirstChildOfClass(a8, "Humanoid") or a8:WaitForChild("Humanoid", 5)
								if a9 then
									H.trackConn(
										"M02_Died",
										a9.Died:Connect(function()
											if S.Unloaded then
												return
											end
											if aZ("WebhookDeathAlert", _F) and aR.sendWebhookEmbed then
												aR.sendWebhookEmbed(
													"Character Died",
													_ts(aX.Name) .. " died in Gakuran.",
													15158332
												)
											end
										end)
									)
								end
							end
							H.trackConn("M02_CharacterAdded", aX.CharacterAdded:Connect(a7))
							if H.getCharacter(aX) then
								a7(H.getCharacter(aX))
							end
						end
						if aL and aL.Options then
							if aL.Options.AntiKick and aL.Options.AntiKick.OnChanged then
								aL.Options.AntiKick:OnChanged(function(a7)
									if a7 then
										aR.installAntiKickExt()
									end
								end)
							end
							if aL.Options.LocalPlayerESP and aL.Options.LocalPlayerESP.OnChanged then
								aL.Options.LocalPlayerESP:OnChanged(function(a7)
									aR.setLocalPlayerESP(a7)
								end)
							end
						end
						a5(function()
							S.Unloaded = _T
							RT.Utility.HopTimer.Active = _F
							RT.Halloween.Busy = _F
							RT.Chess.Thinking = _F
							for k, a7 in _pr(RT.ModConns) do
								_pc(function()
									a7:Disconnect()
								end)
								RT.ModConns[k] = nil
							end
							for _, a7 in _ip(RT.TempConns) do
								_pc(function()
									a7:Disconnect()
								end)
							end
							table.clear(RT.TempConns)
							table.clear(RT.Sched.jobs)
							aQ.setSpectate(_F)
							aQ.setFreeze(_F)
							aQ.applyHeadless(_F)
							aR.clearAllDrawingESP()
							aR.clearWorldESP()
							aR.applyHideScreenAFK(_F)
							aR.applyFPSCap(_F, 0)
							if aW.RunService and type(aW.RunService.Set3dRenderingEnabled) == "function" then
								_pc(aW.RunService.Set3dRenderingEnabled, aW.RunService, _T)
							end
							for _, a7 in _ip(RT.Chess.HighlightParts) do
								if _tf(a7) == "Instance" and a7.Parent then
									_pc(a7.Destroy, a7)
								end
							end
							table.clear(RT.Chess.HighlightParts)
							H.restoreProps(nil)
						end)
					end
				end
			end)()
			if type(aJ) == "function" then
				aJ(aI)
			end
		end
		do
			local aJ = (function()
				return function(aK)
					local aL = aK.Library
					local aM = aK.Window
					local S = aK.S
					local aN = aK.safeCall
					local aO = aK.CLEAN_SLUG
					local aP = aK.RunService
						or (aK.Services and aK.Services.RunService)
						or _pc(function()
							return game:GetService("RunService")
						end) and game:GetService("RunService")
					local aQ = {}
					if aP then
						_tin(
							aQ,
							aP.Heartbeat:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, aR in _ip(S.StepHooks or {}) do
									if type(aR) == "function" then
										aN("StepHook_" .. _ts(i), aR, dt)
									elseif type(aR) == "table" and type(aR.fn) == "function" then
										aN(aR.name or ("StepHook_" .. _ts(i)), aR.fn, dt)
									end
								end
							end)
						)
						_tin(
							aQ,
							aP.RenderStepped:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, aR in _ip(S.RenderHooks or {}) do
									if type(aR) == "function" then
										aN("RenderHook_" .. _ts(i), aR, dt)
									elseif type(aR) == "table" and type(aR.fn) == "function" then
										aN(aR.name or ("RenderHook_" .. _ts(i)), aR.fn, dt)
									end
								end
							end)
						)
					end
					aL:OnUnload(function()
						S.Unloaded = _T
						for _, c in _ip(aQ) do
							if c and c.Disconnect then
								_pc(function()
									c:Disconnect()
								end)
							end
						end
						table.clear(aQ)
						for _, fn in _ip(S.UnloadHooks or {}) do
							if type(fn) == "function" then
								_pc(fn)
							end
						end
					end)
					aL:CreateSettingsTab(aM)
					aL:TryAutoload("KatalystHub_" .. aO)
				end
			end)()
			if type(aJ) == "function" then
				aJ(aI)
			end
		end
	end
end
