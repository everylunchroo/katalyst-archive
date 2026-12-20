return function()
	return function(CTX)
		local j = game:GetService("Players")
		local l = game:GetService("ReplicatedStorage")
		local A = game:GetService("RunService")
		local B = game:GetService("UserInputService")
		local D = game:GetService("Lighting")
		local E = game:GetService("TeleportService")
		local G = game:GetService("HttpService")
		local H = game:GetService("VirtualUser")
		local I = game:GetService("VirtualInputManager")
		local J = j.LocalPlayer
		local K = CTX.ZeroUI()
		local L = "bridger_WESTERN_CLERIC"
		local N = "bw_fishspots.txt"
		local O = {
			BWAutoFish = _F,
			FishFreeze = _F,
			SavedFishCFrame = nil,
			BWTreeFarm = _F,
			TreeFloatOffset = -4,
			AutoChest = _F,
			BWPurchaseSelect = "",
			BWAutoBuySelect = {},
			BWAutoBuyDelay = 1.5,
			BWAutoBuy = _F,
			BWNPCSelectMisc = "",
			BWIKRange = 20,
			DisableScreenShake = _F,
			BWDeleteRain = _F,
			Speedhack = _F,
			SpeedhackSpeed = 32,
			InfiniteJump = _F,
			Fly = _F,
			FlySpeed = 65,
			Noclip = _F,
			ClickTP = _F,
			PlayerESPEnabled = _F,
			PlayerESPColor = _cr(255, 170, 50),
			ShowLocalESP = _F,
			ChestESP = _F,
			NPCESPEnabled = _F,
			CorpseESP = _F,
			ESPRainbow = _F,
			ESPTargetPlayer = "",
			ESPTargetOnly = _F,
			ESPNearestOnly = _F,
			ESPWhitelist = "",
			ESPBoxes = _T,
			ESPGlow = _T,
			ESPChams = _F,
			ESPShowName = _T,
			ESPShowDist = _T,
			ESPShowHP = _T,
			ESPShowWeapon = _T,
			ESPDist = 2000,
			EspFont = "GothamBold",
			BoxType = "2D",
			GlowT2 = 0.4,
			ChamsFillT = 0.5,
			ChamsColor = _cr(255, 140, 40),
			BoxTopColor = _cr(255, 200, 80),
			BoxBotColor = _cr(255, 110, 40),
			FOVChanger = _F,
			FOVValue = 80,
			NoFog = _F,
			NoAtmosphere = _F,
			FullBright = _F,
			AntiKick = _F,
			AntiAFK = _F,
			HopTo = "Random",
			HopTimer = _F,
			HopTimerMins = 30,
		}
		local P = {}
		local Q = {}
		local R = {}
		local T = {}
		local U = {}
		local V = {}
		local X = {}
		local Y = {}
		local Z = {}
		local aa = {
			WalkSpeed = nil,
			FOV = nil,
			FogStart = nil,
			FogEnd = nil,
			Brightness = nil,
			ClockTime = nil,
			Ambient = nil,
			GlobalShadows = nil,
			FlyBV = nil,
			FlyBG = nil,
			OldNamecall = nil,
			AntiKickActive = _F,
			AntiShakeActive = _F,
			RainbowHue = 0,
			FishFreezeCFrame = nil,
		}
		local function ab(ac, fn, ...)
			local ok, ad = _pc(fn, ...)
			if not ok and not R[ac] then
				R[ac] = _T
				warn("[KatalystHub:" .. L .. "] " .. _ts(ac) .. ": " .. _ts(ad))
			end
			return ok, ad
		end
		local function ac(ad)
			local ae = P[ad]
			if ae then
				if _tf(ae) == "RBXScriptConnection" or (type(ae) == "table" and type(ae.Disconnect) == "function") then
					_pc(function()
						ae:Disconnect()
					end)
				end
				P[ad] = nil
			end
		end
		local function ad(ae)
			if Q[ae] then
				_pc(function()
					A:UnbindFromRenderStep(ae)
				end)
				Q[ae] = nil
			end
		end
		local function ae()
			return J and J.Character or nil
		end
		local function af()
			local ag = ae()
			return ag and ag:FindFirstChildOfClass("Humanoid") or nil
		end
		local function ag()
			local ah = ae()
			return ah and (ah:FindFirstChild("HumanoidRootPart") or ah.PrimaryPart) or nil
		end
		local function ah()
			return workspace:FindFirstChild("NPC") or workspace:FindFirstChild("NPCs")
		end
		local function ai()
			local aj = ah()
			local ak = {}
			if aj then
				for _, al in _ip(aj:GetChildren()) do
					if al:IsA("Model") then
						_tin(ak, al.Name)
					end
				end
			end
			table.sort(ak)
			return ak
		end
		local function aj()
			table.clear(Y)
			local ak = workspace:FindFirstChild("PurchasePads")
			local al = {}
			if ak then
				for _, am in _ip(ak:GetChildren()) do
					local an = am.Name
					if Y[an] then
						an = am.Name .. " [" .. _ts(#al + 1) .. "]"
					end
					Y[an] = am
					_tin(al, an)
				end
			end
			table.sort(al)
			return al
		end
		local function ak()
			local al = {}
			for _, am in _ip(j:GetPlayers()) do
				if am ~= J then
					_tin(al, am.Name)
				end
			end
			table.sort(al)
			return al
		end
		local function al()
			local am = ai()
			if K.Options.BWNPCSelectMisc and K.Options.BWNPCSelectMisc.SetValues then
				K.Options.BWNPCSelectMisc:SetValues(am)
			end
			local an = aj()
			if K.Options.BWPurchaseSelect and K.Options.BWPurchaseSelect.SetValues then
				K.Options.BWPurchaseSelect:SetValues(an)
			end
			if K.Options.BWAutoBuySelect and K.Options.BWAutoBuySelect.SetValues then
				K.Options.BWAutoBuySelect:SetValues(an)
			end
			local ao = ak()
			if K.Options.ESPTargetPlayer and K.Options.ESPTargetPlayer.SetValues then
				K.Options.ESPTargetPlayer:SetValues(ao)
			end
		end
		local function am(an)
			local ao = {}
			for ap in _ts(an or ""):gmatch("[^,]+") do
				local aq = ap:match("^%s*(.-)%s*$"):lower()
				if aq ~= "" then
					ao[aq] = _T
				end
			end
			X = ao
		end
		local function an(cf)
			local ao = { cf:GetComponents() }
			local ap = {}
			for i, n in _ip(ao) do
				ap[i] = _ts(n)
			end
			return _tcc(ap, ",")
		end
		local function ao(ap)
			local aq = {}
			for n in _ts(ap or ""):gmatch("[^,%s]+") do
				local v = _tn(n)
				if v then
					_tin(aq, v)
				end
			end
			if #aq >= 12 then
				return _cf(table.unpack(aq, 1, 12))
			elseif #aq >= 3 then
				return _cf(aq[1], aq[2], aq[3])
			end
			return nil
		end
		local function ap()
			if O.SavedFishCFrame then
				return O.SavedFishCFrame
			end
			if type(isfile) == "function" and type(readfile) == "function" then
				local ok, aq = _pc(isfile, N)
				if ok and aq then
					local ar, as = _pc(readfile, N)
					if ar and type(as) == "string" and #as > 0 then
						local at = as:match("^([^\r\n]+)")
						local cf = ao(at)
						if cf then
							O.SavedFishCFrame = cf
							return cf
						end
					end
				end
			end
			return nil
		end
		local function aq()
			local ar = ae()
			local as = af()
			if not ar or not as then
				return nil
			end
			local at = ar:FindFirstChild("FishingRod")
			if at then
				return at
			end
			local bp = J and J:FindFirstChild("Backpack")
			local au = bp and bp:FindFirstChild("FishingRod")
			if au and au:IsA("Tool") then
				as:EquipTool(au)
				local av = tick()
				while tick() - av < 1.5 do
					local aw = ar:FindFirstChild("FishingRod")
					if aw then
						return aw
					end
					_tkw(0.05)
				end
				return ar:FindFirstChild("FishingRod")
			end
			return nil
		end
		local function ar(as)
			if not as then
				return _F
			end
			local at = as:IsA("ProximityPrompt") and as or as:FindFirstChildWhichIsA("ProximityPrompt", _T)
			if at and type(fireproximityprompt) == "function" then
				local ok = _pc(fireproximityprompt, at)
				if ok then
					return _T
				end
			end
			local au = as:IsA("ClickDetector") and as or as:FindFirstChildWhichIsA("ClickDetector", _T)
			if au and type(fireclickdetector) == "function" then
				local ok = _pc(fireclickdetector, au)
				if ok then
					return _T
				end
			end
			return _F
		end
		local function as(at)
			ad("FishFreeze")
			if at then
				local au = ag()
				if not au then
					return
				end
				aa.FishFreezeCFrame = au.CFrame
				Q.FishFreeze = _T
				A:BindToRenderStep("FishFreeze", Enum.RenderPriority.Input.Value + 1, function()
					local r = ag()
					if r and aa.FishFreezeCFrame then
						r.CFrame = aa.FishFreezeCFrame
						r.AssemblyLinearVelocity = _V3.zero
						r.AssemblyAngularVelocity = _V3.zero
					end
				end)
			else
				aa.FishFreezeCFrame = nil
			end
		end
		local function at()
			ad("TreeFloat")
			local au = ae()
			if au then
				for _, av in _ip(au:GetDescendants()) do
					if av:IsA("BasePart") then
						av.CanCollide = _T
					end
				end
			end
		end
		local function au(av)
			local aw = nil
			local ax = nil
			local ay = math.huge
			for _, az in _ip(workspace:GetDescendants()) do
				if az:IsA("Model") or az:IsA("BasePart") then
					local hp = az:GetAttribute("TreeHealth")
					if type(hp) == "number" and hp > 0 then
						local aA = az:IsA("BasePart") and az
							or (az.PrimaryPart or az:FindFirstChildWhichIsA("BasePart", _T))
						if aA then
							local d = (aA.Position - av).Magnitude
							if d < ay then
								ay = d
								aw = az
								ax = aA
							end
						end
					end
				end
			end
			return aw, ax
		end
		local function av()
			if
				aa.OldNamecall
				or type(hookmetamethod) ~= "function"
				or type(newcclosure) ~= "function"
				or type(getnamecallmethod) ~= "function"
			then
				return
			end
			ab("HookNamecall", function()
				local aw
				aw = hookmetamethod(
					game,
					"__namecall",
					newcclosure(function(self, ...)
						local ax = getnamecallmethod()
						if aa.AntiKickActive and self == J and (ax == "Kick" or ax == "kick") then
							return nil
						end
						if
							aa.AntiShakeActive
							and (ax == "FireServer" or ax == "FireClient")
							and _tf(self) == "Instance"
						then
							if self.Name == "PlayerHitShakeRemote" or self.Name == "ScreenShakeRemote" then
								return nil
							end
						end
						return aw(self, ...)
					end)
				)
				aa.OldNamecall = aw
			end)
		end
		local function aw()
			if aa.FlyBV then
				_pc(function()
					aa.FlyBV:Destroy()
				end)
				aa.FlyBV = nil
			end
			if aa.FlyBG then
				_pc(function()
					aa.FlyBG:Destroy()
				end)
				aa.FlyBG = nil
			end
			local ax = af()
			if ax then
				ax.PlatformStand = _F
			end
		end
		local function ax()
			for ay, az in _pr(V) do
				if _tf(ay) == "Instance" and ay.Parent and ay:IsA("BasePart") then
					ay.CanCollide = az
				end
			end
			table.clear(V)
		end
		local function ay(az)
			for _, aA in _ip(az:GetDescendants()) do
				if aA:IsA("ParticleEmitter") and aA.Parent and aA.Parent.Name == "RainMist" then
					aA.Enabled = _F
				end
			end
		end
		local function az(aA, aB)
			local aC = aA[aB]
			if aC then
				if aC.Highlight then
					_pc(function()
						aC.Highlight:Destroy()
					end)
				end
				if aC.Billboard then
					_pc(function()
						aC.Billboard:Destroy()
					end)
				end
				aA[aB] = nil
			end
		end
		local function aA()
			for aB in _pr(T) do
				az(T, aB)
			end
			for aB in _pr(U) do
				az(U, aB)
			end
		end
		local function aB(aC)
			if O.ESPRainbow then
				return _C3.fromHSV(aa.RainbowHue, 0.9, 1)
			end
			return aC
		end
		local function aC(aD)
			if aD == "Code" then
				return Enum.Font.Code
			elseif aD == "SourceSans" then
				return Enum.Font.SourceSansBold
			end
			return Enum.Font.GothamBold
		end
		local function aD(aE, aF, aG)
			if not aE or not aE.Parent then
				return
			end
			local aH = U[aE]
			if not aH then
				aH = {}
				U[aE] = aH
			end
			local aI = aE:IsA("BasePart") and aE or (aE.PrimaryPart or aE:FindFirstChildWhichIsA("BasePart", _T))
			if not aI then
				return
			end
			if not aH.Highlight or aH.Highlight.Parent ~= aE then
				if aH.Highlight then
					_pc(function()
						aH.Highlight:Destroy()
					end)
				end
				local hl = _iw("Highlight")
				hl.Name = "_KH_BWWorldHL"
				hl.Adornee = aE
				hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
				hl.Parent = aE
				aH.Highlight = hl
			end
			aH.Highlight.FillColor = aG
			aH.Highlight.OutlineColor = aG
			aH.Highlight.FillTransparency = 0.65
			aH.Highlight.OutlineTransparency = 0
			if not aH.Billboard or aH.Billboard.Parent ~= aI then
				if aH.Billboard then
					_pc(function()
						aH.Billboard:Destroy()
					end)
				end
				local bb = _iw("BillboardGui")
				bb.Name = "_KH_BWWorldBB"
				bb.Adornee = aI
				bb.Size = _uo(180, 36)
				bb.StudsOffsetWorldSpace = _vn(0, 2.5, 0)
				bb.AlwaysOnTop = _T
				bb.Parent = aI
				local aJ = _iw("TextLabel")
				aJ.Size = _us(1, 1)
				aJ.BackgroundTransparency = 1
				aJ.TextStrokeTransparency = 0.25
				aJ.TextSize = 13
				aJ.Parent = bb
				aH.Billboard = bb
				aH.Label = aJ
			end
			aH.Label.Font = aC(O.EspFont)
			aH.Label.TextColor3 = aG
			local aJ = ag()
			if aJ then
				aH.Label.Text = _sf("%s [%dm]", aF, _mf((aI.Position - aJ.Position).Magnitude))
			else
				aH.Label.Text = aF
			end
		end
		local function aE(dt)
			if O.ESPRainbow then
				aa.RainbowHue = (aa.RainbowHue + (dt or 0.016) * 0.25) % 1
			end
			local aF = ag()
			if O.PlayerESPEnabled then
				local aG = nil
				local aH = math.huge
				if O.ESPNearestOnly and aF then
					for _, aI in _ip(j:GetPlayers()) do
						if aI ~= J and not X[aI.Name:lower()] then
							local aJ = aI.Character and aI.Character:FindFirstChild("HumanoidRootPart")
							if aJ then
								local d = (aJ.Position - aF.Position).Magnitude
								if d < aH then
									aH = d
									aG = aI
								end
							end
						end
					end
				end
				local aI = aB(O.PlayerESPColor)
				local aJ = aB(O.ChamsColor)
				for _, aK in _ip(j:GetPlayers()) do
					local aL = (aK == J)
					local ch = aK.Character
					local aM = ch and ch:FindFirstChildOfClass("Humanoid")
					local aN = ch and ch:FindFirstChild("HumanoidRootPart")
					local aO = ch and (ch:FindFirstChild("Head") or aN)
					local aP = (aF and aN) and (aN.Position - aF.Position).Magnitude or 0
					local aQ = _F
					if aL and not O.ShowLocalESP then
						aQ = _T
					elseif not aL and X[aK.Name:lower()] then
						aQ = _T
					elseif O.ESPTargetOnly and O.ESPTargetPlayer ~= "" and aK.Name ~= O.ESPTargetPlayer then
						aQ = _T
					elseif O.ESPNearestOnly and aK ~= aG then
						aQ = _T
					elseif aP > O.ESPDist then
						aQ = _T
					end
					if aQ or not ch or not aO or not aM or aM.Health <= 0 then
						az(T, aK)
					else
						local aR = T[aK]
						if not aR then
							aR = {}
							T[aK] = aR
						end
						if O.ESPChams or O.ESPBoxes or O.ESPGlow then
							if not aR.Highlight or aR.Highlight.Parent ~= ch then
								if aR.Highlight then
									_pc(function()
										aR.Highlight:Destroy()
									end)
								end
								local hl = _iw("Highlight")
								hl.Name = "_KH_BWPlayerHL"
								hl.Adornee = ch
								hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
								hl.Parent = ch
								aR.Highlight = hl
							end
							aR.Highlight.FillColor = O.ESPChams and aJ or aI
							aR.Highlight.OutlineColor = O.BoxTopColor or aI
							aR.Highlight.FillTransparency = O.ESPChams and O.ChamsFillT or 1
							aR.Highlight.OutlineTransparency = (O.ESPBoxes or O.ESPGlow) and 0 or 1
						elseif aR.Highlight then
							aR.Highlight:Destroy()
							aR.Highlight = nil
						end
						if O.ESPShowName or O.ESPShowHP or O.ESPShowDist or O.ESPShowWeapon then
							if not aR.Billboard or aR.Billboard.Parent ~= aO then
								if aR.Billboard then
									_pc(function()
										aR.Billboard:Destroy()
									end)
								end
								local bb = _iw("BillboardGui")
								bb.Name = "_KH_BWPlayerBB"
								bb.Adornee = aO
								bb.Size = _uo(220, 48)
								bb.StudsOffsetWorldSpace = _vn(0, 3, 0)
								bb.AlwaysOnTop = _T
								bb.Parent = aO
								local aS = _iw("TextLabel")
								aS.Size = _us(1, 1)
								aS.BackgroundTransparency = 1
								aS.TextStrokeTransparency = 0.25
								aS.TextSize = 13
								aS.Parent = bb
								aR.Billboard = bb
								aR.Label = aS
							end
							local aS = {}
							if O.ESPShowName then
								_tin(aS, aK.DisplayName ~= "" and aK.DisplayName or aK.Name)
							end
							if O.ESPShowHP then
								local aT = ch:GetAttribute("Armor") or aK:GetAttribute("Armor")
								if type(aT) == "number" then
									_tin(aS, _sf("[%dHP|%dAR]", _mf(aM.Health), _mf(aT)))
								else
									_tin(aS, _sf("[%d/%d]", _mf(aM.Health), _mf(aM.MaxHealth)))
								end
							end
							if O.ESPShowWeapon then
								local aT = ch:FindFirstChildOfClass("Tool")
								if aT then
									_tin(aS, "(" .. aT.Name .. ")")
								end
							end
							if O.ESPShowDist and aF and aN then
								_tin(aS, _sf("%dm", _mf(aP)))
							end
							aR.Label.Font = aC(O.EspFont)
							aR.Label.TextColor3 = aI
							aR.Label.Text = _tcc(aS, " ")
						elseif aR.Billboard then
							aR.Billboard:Destroy()
							aR.Billboard = nil
							aR.Label = nil
						end
					end
				end
				for aK in _pr(T) do
					if not aK.Parent then
						az(T, aK)
					end
				end
			else
				for aG in _pr(T) do
					az(T, aG)
				end
			end
			local aG = {}
			if O.ChestESP then
				local aH = workspace:FindFirstChild("Chests")
				if aH then
					local aI = aB(_cr(255, 215, 0))
					for _, aJ in _ip(aH:GetChildren()) do
						aG[aJ] = _T
						aD(aJ, "Chest: " .. aJ.Name, aI)
					end
				end
			end
			if O.NPCESPEnabled then
				local aH = ah()
				if aH then
					local aI = aB(_cr(110, 220, 255))
					for _, aJ in _ip(aH:GetChildren()) do
						if aJ:IsA("Model") then
							aG[aJ] = _T
							aD(aJ, "NPC: " .. aJ.Name, aI)
						end
					end
				end
			end
			if O.CorpseESP then
				local aH = aB(_cr(255, 85, 85))
				for _, aI in _ip(workspace:GetDescendants()) do
					if (aI:IsA("Model") or aI:IsA("BasePart")) and aI.Name:lower():find("corpse") then
						aG[aI] = _T
						aD(aI, "Corpse: " .. aI.Name, aH)
					end
				end
			end
			for aH in _pr(U) do
				if not aG[aH] or not aH.Parent then
					az(U, aH)
				end
			end
		end
		local function aF()
			ac("ESPLoop")
			if O.PlayerESPEnabled or O.ChestESP or O.NPCESPEnabled or O.CorpseESP then
				P.ESPLoop = A.Heartbeat:Connect(function(dt)
					ab("ESP:Update", aE, dt)
				end)
			else
				aA()
			end
		end
		local function aG(aH)
			ab("ServerHop", function()
				local aI = aH == "Server Age" and "Asc" or "Desc"
				local aJ = _sf(
					"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
					game.PlaceId,
					aI
				)
				local ok, aK = _pc(game.HttpGet, game, aJ)
				if not ok or type(aK) ~= "string" then
					K:Notify({ Title = "Server Hop", Description = "Failed to fetch servers", Time = 4 })
					return
				end
				local aL = G:JSONDecode(aK)
				local aM = {}
				for _, aN in _ip((type(aL) == "table" and aL.data) or {}) do
					if aN.id ~= game.JobId and (aN.playing or 0) < (aN.maxPlayers or 100) then
						_tin(aM, aN)
					end
				end
				if #aM == 0 then
					K:Notify({ Title = "Server Hop", Description = "No other server found, rejoining", Time = 3 })
					E:TeleportToPlaceInstance(game.PlaceId, game.JobId, J)
					return
				end
				local aN = aM[1]
				if aH == "Lowest Ping" then
					table.sort(aM, function(a, b)
						return (a.ping or 9999) < (b.ping or 9999)
					end)
					aN = aM[1]
				elseif aH == "Random" then
					aN = aM[math.random(1, #aM)]
				end
				E:TeleportToPlaceInstance(game.PlaceId, aN.id, J)
			end)
		end
		local aH = {}
		local aI = K:CreateWindow({
			Title = "KATALYST",
			SubTitle = "BRIDGER: WESTERN (CLERIC)",
			ConfigFolder = "KatalystHub_" .. L,
			Width = 780,
			Height = 540,
			Keybind = Enum.KeyCode.RightControl,
		})
		aI:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"Auto Fish with FishingRod equip, FishFreeze & saved fishing spots",
				"Auto Tree Farm (TreeHealth scanner + TreeFloat)",
				"Auto Chests, PurchasePads auto-buy & NPC Teleport",
				"Chest / NPC / Corpse ESP, No RainMist, No Atmosphere & Movement suite",
			},
		})
		local aJ = aI:AddCategory("Main")
		local aK = aJ:AddTab("Farm", "wheat")
		aH.FarmTab = aK
		local aL = aJ:AddTab("World & NPCs", "compass")
		aH.WorldNPCTab = aL
		local aM = aJ:AddTab("Movement", "footprints")
		aH.MovementTab = aM
		local aN = aI:AddCategory("Visuals")
		local aO = aN:AddTab("ESP", "eye")
		aH.ESPTab = aO
		local aP = aN:AddTab("ESP Config", "sliders")
		aH.ESPCfgTab = aP
		local aQ = aN:AddTab("Camera & Lighting", "sun")
		aH.CameraTab = aQ
		local aR = aI:AddCategory("Misc")
		local aS = aR:AddTab("Safety & Server", "shield")
		aH.UtilityTab = aS
		do
			local aT = aK:AddGroupbox("Fishing", "anchor")
			aT:AddToggle("BWAutoFish", {
				Text = "Auto Fish",
				Description = "Does the fishing minigame",
				Default = _F,
				Callback = function(aU)
					O.BWAutoFish = aU
					ac("BWAutoFish")
					if not aU then
						if not O.FishFreeze then
							as(_F)
						end
						return
					end
					local aV = aq()
					if not aV then
						O.BWAutoFish = _F
						K:Notify({ Title = "Fishing", Description = "No FishingRod found in Character or Backpack", Time = 4 })
						if K.Options.BWAutoFish and K.Options.BWAutoFish.SetValue then
							K.Options.BWAutoFish:SetValue(_F)
						end
						return
					end
					if O.FishFreeze then
						as(_T)
					end
					_tks(function()
						while O.BWAutoFish and not K.Unloaded do
							ab("BWAutoFish", function()
								local aW = aq()
								if not aW then
									return
								end
								if aW:IsA("Tool") then
									aW:Activate()
								end
								local pg = J and J:FindFirstChildOfClass("PlayerGui")
								if pg then
									for _, aX in _ip(pg:GetDescendants()) do
										if
											aX:IsA("TextButton")
											and aX.Visible
											and (
												aX.Name:lower():find("reel")
												or aX.Name:lower():find("fish")
												or aX.Text:lower():find("click")
											)
										then
											I:SendMouseButtonEvent(
												aX.AbsolutePosition.X + aX.AbsoluteSize.X * 0.5,
												aX.AbsolutePosition.Y + aX.AbsoluteSize.Y * 0.5,
												0,
												_T,
												game,
												0
											)
											_tkw(0.03)
											I:SendMouseButtonEvent(
												aX.AbsolutePosition.X + aX.AbsoluteSize.X * 0.5,
												aX.AbsolutePosition.Y + aX.AbsoluteSize.Y * 0.5,
												0,
												_F,
												game,
												0
											)
										end
									end
								end
							end)
							_tkw(0.2)
						end
					end)
				end,
			})
			aT:AddToggle("FishFreeze", {
				Text = "Freeze Fishing Spot",
				Description = "Locks your position in place while fishing",
				Default = _F,
				Callback = function(aU)
					O.FishFreeze = aU
					as(aU)
				end,
			})
			aT:AddButton({
				Text = "Save Fishing Spot",
				Description = "Saves where you're standing",
				Callback = function()
					local aU = ag()
					if not aU then
						return
					end
					O.SavedFishCFrame = aU.CFrame
					if type(writefile) == "function" then
						_pc(writefile, N, an(aU.CFrame))
					end
					K:Notify({ Title = "Fishing", Description = "Fishing spot saved", Time = 3 })
				end,
			})
			aT:AddButton({
				Text = "Teleport to Fishing Spot",
				Description = "Takes you to your fishing spot",
				Callback = function()
					local aU = ag()
					local cf = ap()
					if aU and cf then
						aU.CFrame = cf
					else
						K:Notify({ Title = "Fishing", Description = "No saved fishing spot yet", Time = 3 })
					end
				end,
			})
			aT:AddButton({
				Text = "Clear Fishing Spot",
				Callback = function()
					O.SavedFishCFrame = nil
					if type(writefile) == "function" then
						_pc(writefile, N, "")
					end
					K:Notify({ Title = "Fishing", Description = "Cleared saved fishing spot", Time = 2 })
				end,
			})
		end
		do
			local aT = aK:AddGroupbox("Tree Farm", "tree-pine")
			aT:AddToggle("BWTreeFarm", {
				Text = "Auto Tree Farm",
				Description = "Floats to trees with TreeHealth and chops them automatically",
				Default = _F,
				Callback = function(aU)
					O.BWTreeFarm = aU
					at()
					if not aU then
						return
					end
					Q.TreeFloat = _T
					A:BindToRenderStep("TreeFloat", Enum.RenderPriority.Camera.Value, function()
						if not O.BWTreeFarm then
							return
						end
						local aV = ae()
						if aV then
							for _, p in _ip(aV:GetDescendants()) do
								if p:IsA("BasePart") then
									p.CanCollide = _F
								end
							end
						end
					end)
					_tks(function()
						while O.BWTreeFarm and not K.Unloaded do
							ab("BWTreeFarm", function()
								local aV = ag()
								local aW = ae()
								if not aV or not aW then
									return
								end
								local aX, aY = au(aV.Position)
								if aX and aY then
									aV.CFrame = _cf(aY.Position + _vn(0, O.TreeFloatOffset, 0), aY.Position)
									aV.AssemblyLinearVelocity = _V3.zero
									local aZ = aW:FindFirstChildOfClass("Tool")
									if aZ then
										aZ:Activate()
									end
								end
							end)
							_tkw(0.15)
						end
					end)
				end,
			})
			aT:AddSlider("TreeFloatOffset", {
				Text = "Float Y Offset",
				Default = -4,
				Min = -12,
				Max = 12,
				Decimals = 1,
				Callback = function(aU)
					O.TreeFloatOffset = _tn(aU) or -4
				end,
			})
		end
		do
			local aT = aK:AddGroupbox("Chests & Purchase Pads", "package-check")
			aT:AddToggle("AutoChest", {
				Text = "Auto Open Chests",
				Description = "Triggers nearby Chest ProximityPrompts automatically",
				Default = _F,
				Callback = function(aU)
					O.AutoChest = aU
					if aU then
						_tks(function()
							while O.AutoChest and not K.Unloaded do
								ab("AutoChest", function()
									local aV = workspace:FindFirstChild("Chests")
									local aW = ag()
									if not aV or not aW then
										return
									end
									for _, aX in _ip(aV:GetChildren()) do
										if not O.AutoChest then
											break
										end
										local aY = aX:IsA("BasePart") and aX
											or (aX.PrimaryPart or aX:FindFirstChildWhichIsA("BasePart", _T))
										if aY and (aY.Position - aW.Position).Magnitude <= O.BWIKRange then
											ar(aX)
										end
									end
								end)
								_tkw(0.5)
							end
						end)
					end
				end,
			})
			aT:AddDropdown("BWPurchaseSelect", {
				Text = "Purchase Pad",
				Values = aj(),
				Default = nil,
				Callback = function(aU)
					O.BWPurchaseSelect = type(aU) == "string" and aU or ""
				end,
			})
			aT:AddButton({
				Text = "Buy Selected Pad",
				Callback = function()
					local aU = Y[O.BWPurchaseSelect]
					if aU then
						if not ar(aU) then
							local aV = ag()
							local aW = aU:IsA("BasePart") and aU or aU:FindFirstChildWhichIsA("BasePart", _T)
							if aV and aW then
								aV.CFrame = aW.CFrame + _vn(0, 3, 0)
							end
						end
					else
						K:Notify({ Title = "Purchase Pads", Description = "Select a pad first", Time = 3 })
					end
				end,
			})
			aT:AddDropdown("BWAutoBuySelect", {
				Text = "Auto Buy Pads",
				Values = aj(),
				Multi = _T,
				Default = {},
				Callback = function(aU)
					O.BWAutoBuySelect = type(aU) == "table" and aU or {}
				end,
			})
			aT:AddSlider("BWAutoBuyDelay", {
				Text = "Auto Buy Delay",
				Default = 1.5,
				Min = 0.2,
				Max = 10,
				Decimals = 1,
				Callback = function(aU)
					O.BWAutoBuyDelay = _tn(aU) or 1.5
				end,
			})
			aT:AddToggle("BWAutoBuy", {
				Text = "Auto Buy Selected",
				Default = _F,
				Callback = function(aU)
					O.BWAutoBuy = aU
					if aU then
						_tks(function()
							while O.BWAutoBuy and not K.Unloaded do
								ab("BWAutoBuy", function()
									for aV, on in _pr(O.BWAutoBuySelect) do
										if on and Y[aV] then
											ar(Y[aV])
										end
									end
								end)
								_tkw(_mx(0.2, O.BWAutoBuyDelay))
							end
						end)
					end
				end,
			})
			aT:AddButton({
				Text = "Refresh Pads",
				Callback = function()
					al()
				end,
			})
		end
		do
			local aT = aL:AddGroupbox("NPC Teleports", "users")
			aT:AddDropdown("BWNPCSelectMisc", {
				Text = "Select NPC",
				Values = ai(),
				Default = nil,
				Callback = function(aU)
					O.BWNPCSelectMisc = type(aU) == "string" and aU or ""
				end,
			})
			aT:AddButton({
				Text = "Teleport to NPC",
				Description = "Teleports you to an NPC",
				Callback = function()
					local aU = ah()
					local aV = aU and O.BWNPCSelectMisc ~= "" and aU:FindFirstChild(O.BWNPCSelectMisc)
					local aW = ag()
					if aV and aW then
						local aX = aV:FindFirstChild("HumanoidRootPart")
							or aV.PrimaryPart
							or aV:FindFirstChildWhichIsA("BasePart", _T)
						if aX then
							aW.CFrame = _cf(aX.Position + _vn(0, 3, 0))
							return
						end
					end
					K:Notify({ Title = "NPC Teleport", Description = "NPC not found in workspace", Time = 3 })
				end,
			})
			aT:AddButton({
				Text = "Refresh NPCs",
				Callback = function()
					al()
				end,
			})
		end
		do
			local aT = aL:AddGroupbox("World & Combat Tweaks", "cloud-rain")
			aT:AddSlider("BWIKRange", {
				Text = "Interact / Chest Range",
				Default = 20,
				Min = 5,
				Max = 100,
				Decimals = 0,
				Callback = function(aU)
					O.BWIKRange = _tn(aU) or 20
				end,
			})
			aT:AddToggle("DisableScreenShake", {
				Text = "Disable Screen Shake",
				Description = "Blocks PlayerHitShakeRemote and ScreenShakeRemote events",
				Default = _F,
				Callback = function(aU)
					O.DisableScreenShake = aU
					aa.AntiShakeActive = aU
					if aU then
						av()
					end
				end,
			})
			aT:AddToggle("BWDeleteRain", {
				Text = "Delete Rain",
				Description = "Disables RainMist particle emitters",
				Default = _F,
				Callback = function(aU)
					O.BWDeleteRain = aU
					ac("BWDeleteRain")
					if aU then
						ay(workspace)
						P.BWDeleteRain = workspace.DescendantAdded:Connect(function(aV)
							if
								O.BWDeleteRain
								and aV:IsA("ParticleEmitter")
								and aV.Parent
								and aV.Parent.Name == "RainMist"
							then
								_pc(function()
									aV.Enabled = _F
								end)
							end
						end)
					end
				end,
			})
		end
		do
			local aT = aM:AddGroupbox("Movement", "wind")
			aT:AddToggle("Speedhack", {
				Text = "Speedhack",
				Description = "How fast you move",
				Default = _F,
				Callback = function(aU)
					O.Speedhack = aU
					ac("Speedhack")
					local aV = af()
					if aU then
						if aV and aa.WalkSpeed == nil then
							aa.WalkSpeed = aV.WalkSpeed
						end
						P.Speedhack = A.Heartbeat:Connect(function()
							local h = af()
							if h and O.Speedhack then
								h.WalkSpeed = O.SpeedhackSpeed
							end
						end)
					else
						if aV then
							aV.WalkSpeed = aa.WalkSpeed or 16
						end
						aa.WalkSpeed = nil
					end
				end,
			})
			aT:AddSlider("SpeedhackSpeed", {
				Text = "WalkSpeed",
				Default = 32,
				Min = 16,
				Max = 150,
				Decimals = 0,
				Callback = function(aU)
					O.SpeedhackSpeed = _tn(aU) or 32
				end,
			})
			aT:AddToggle("InfiniteJump", {
				Text = "Infinite Jump",
				Default = _F,
				Callback = function(aU)
					O.InfiniteJump = aU
					ac("InfiniteJump")
					if aU then
						P.InfiniteJump = B.JumpRequest:Connect(function()
							if not O.InfiniteJump then
								return
							end
							local aV = ag()
							if aV then
								aV.AssemblyLinearVelocity =
									_vn(aV.AssemblyLinearVelocity.X, 55, aV.AssemblyLinearVelocity.Z)
							end
						end)
					end
				end,
			})
			local aU = aT:AddToggle("Fly", {
				Text = "Fly",
				Default = _F,
				Callback = function(aV)
					O.Fly = aV
					ac("Fly")
					aw()
					if aV then
						local aW = ag()
						local aX = af()
						if not aW or not aX then
							return
						end
						aX.PlatformStand = _T
						local bv = _iw("BodyVelocity")
						bv.MaxForce = _vn(1e6, 1e6, 1e6)
						bv.Velocity = _V3.zero
						bv.Parent = aW
						local bg = _iw("BodyGyro")
						bg.MaxTorque = _vn(1e6, 1e6, 1e6)
						bg.P = 90000
						bg.CFrame = aW.CFrame
						bg.Parent = aW
						aa.FlyBV = bv
						aa.FlyBG = bg
						P.Fly = A.RenderStepped:Connect(function()
							if not O.Fly then
								return
							end
							local r = ag()
							local aY = workspace.CurrentCamera
							if not r or not aY or not bv.Parent or not bg.Parent then
								aw()
								return
							end
							local aZ = _V3.zero
							if B:IsKeyDown(Enum.KeyCode.W) then
								aZ += aY.CFrame.LookVector
							end
							if B:IsKeyDown(Enum.KeyCode.S) then
								aZ -= aY.CFrame.LookVector
							end
							if B:IsKeyDown(Enum.KeyCode.D) then
								aZ += aY.CFrame.RightVector
							end
							if B:IsKeyDown(Enum.KeyCode.A) then
								aZ -= aY.CFrame.RightVector
							end
							if B:IsKeyDown(Enum.KeyCode.Space) then
								aZ += _vn(0, 1, 0)
							end
							if B:IsKeyDown(Enum.KeyCode.LeftControl) then
								aZ -= _vn(0, 1, 0)
							end
							if aZ.Magnitude > 0 then
								aZ = aZ.Unit
							end
							bv.Velocity = aZ * O.FlySpeed
							bg.CFrame = aY.CFrame
						end)
					end
				end,
			})
			K:BindKeybind(aU, { Mode = "Toggle" })
			aT:AddSlider("FlySpeed", {
				Text = "Fly Speed",
				Default = 65,
				Min = 16,
				Max = 250,
				Decimals = 0,
				Callback = function(aV)
					O.FlySpeed = _tn(aV) or 65
				end,
			})
			local aV = aT:AddToggle("Noclip", {
				Text = "Noclip",
				Description = "Walk through walls",
				Default = _F,
				Callback = function(aW)
					O.Noclip = aW
					ac("Noclip")
					if aW then
						P.Noclip = A.Stepped:Connect(function()
							local aX = ae()
							if not aX or not O.Noclip then
								return
							end
							for _, aY in _ip(aX:GetDescendants()) do
								if aY:IsA("BasePart") then
									if V[aY] == nil then
										V[aY] = aY.CanCollide
									end
									aY.CanCollide = _F
								end
							end
						end)
					else
						ax()
					end
				end,
			})
			K:BindKeybind(aV, { Mode = "Toggle" })
			aT:AddToggle("ClickTP", {
				Text = "ClickTP",
				Description = "Ctrl + Left Click to teleport",
				Default = _F,
				Callback = function(aW)
					O.ClickTP = aW
					ac("ClickTP")
					if aW then
						P.ClickTP = B.InputBegan:Connect(function(aX, aY)
							if aY or not O.ClickTP then
								return
							end
							if
								aX.UserInputType == Enum.UserInputType.MouseButton1
								and B:IsKeyDown(Enum.KeyCode.LeftControl)
							then
								local aZ = workspace.CurrentCamera
								local a0 = ag()
								if not aZ or not a0 then
									return
								end
								local m = B:GetMouseLocation()
								local a3 = aZ:ViewportPointToRay(m.X, m.Y)
								local a4 = _RP.new()
								a4.FilterType = Enum.RaycastFilterType.Exclude
								a4.FilterDescendantsInstances = { ae() }
								local a5 = workspace:Raycast(a3.Origin, a3.Direction * 2500, a4)
								if a5 then
									a0.CFrame = _cf(a5.Position + _vn(0, 3, 0))
								end
							end
						end)
					end
				end,
			})
		end
		do
			local aT = aO:AddGroupbox("Player ESP", "eye")
			aT:AddToggle("PlayerESPEnabled", {
				Text = "Player ESP",
				Description = "See all players through walls",
				Default = _F,
				Callback = function(aU)
					O.PlayerESPEnabled = aU
					aF()
				end,
			})
			aT:AddColorPicker("PlayerESPColor", {
				Text = "ESP Color",
				Default = O.PlayerESPColor,
				Callback = function(aU)
					if _tf(aU) == "Color3" then
						O.PlayerESPColor = aU
					end
				end,
			})
			aT:AddToggle("ShowLocalESP", {
				Text = "Show Local Player",
				Description = "See ESP on your own character too",
				Default = _F,
				Callback = function(aU)
					O.ShowLocalESP = aU
				end,
			})
		end
		do
			local aT = aO:AddGroupbox("World ESP", "sparkles")
			aT:AddToggle("ChestESP", {
				Text = "Chest ESP",
				Description = "Shows chests through walls",
				Default = _F,
				Callback = function(aU)
					O.ChestESP = aU
					aF()
				end,
			})
			aT:AddToggle("NPCESPEnabled", {
				Text = "NPC ESP",
				Description = "Shows NPCs through walls",
				Default = _F,
				Callback = function(aU)
					O.NPCESPEnabled = aU
					aF()
				end,
			})
			aT:AddToggle("CorpseESP", {
				Text = "Corpse Part ESP",
				Description = "Highlights Corpse Spots through walls",
				Default = _F,
				Callback = function(aU)
					O.CorpseESP = aU
					aF()
				end,
			})
			aT:AddToggle("ESPRainbow", {
				Text = "Rainbow ESP",
				Default = _F,
				Callback = function(aU)
					O.ESPRainbow = aU
				end,
			})
		end
		do
			local aT = aO:AddGroupbox("Target ESP", "target")
			aT:AddDropdown("ESPTargetPlayer", {
				Text = "ESP Target",
				Description = "Only show ESP on this player",
				Values = ak(),
				Default = nil,
				Callback = function(aU)
					O.ESPTargetPlayer = type(aU) == "string" and aU or ""
				end,
			})
			aT:AddButton({
				Text = "Refresh Players",
				Description = "Refreshes the player list",
				Callback = function()
					al()
				end,
			})
			aT:AddToggle("ESPTargetOnly", {
				Text = "ESP Single Player",
				Description = "Only show ESP on the player you picked above",
				Default = _F,
				Callback = function(aU)
					O.ESPTargetOnly = aU
				end,
			})
			aT:AddToggle("ESPNearestOnly", {
				Text = "ESP Nearest Only",
				Description = "Only show ESP on whoever is closest to you",
				Default = _F,
				Callback = function(aU)
					O.ESPNearestOnly = aU
				end,
			})
			aT:AddInput("ESPWhitelist", {
				Text = "ESP Whitelist",
				Placeholder = "name1, name2",
				Default = "",
				Callback = function(aU)
					O.ESPWhitelist = _ts(aU or "")
					am(O.ESPWhitelist)
				end,
			})
		end
		do
			local aT = aP:AddGroupbox("Toggles", "toggle-right")
			aT:AddToggle("ESPBoxes", {
				Text = "Boxes",
				Description = "Draw boxes around players",
				Default = _T,
				Callback = function(aU)
					O.ESPBoxes = aU
				end,
			})
			aT:AddToggle("ESPGlow", {
				Text = "Box Glow",
				Description = "Add a glow around the boxes",
				Default = _T,
				Callback = function(aU)
					O.ESPGlow = aU
				end,
			})
			aT:AddToggle("ESPChams", {
				Text = "Chams",
				Description = "Color players so you can see them through anything",
				Default = _F,
				Callback = function(aU)
					O.ESPChams = aU
				end,
			})
			aT:AddToggle("ESPShowName", {
				Text = "Show Names",
				Default = _T,
				Callback = function(aU)
					O.ESPShowName = aU
				end,
			})
			aT:AddToggle("ESPShowDist", {
				Text = "Show Distance",
				Default = _T,
				Callback = function(aU)
					O.ESPShowDist = aU
				end,
			})
			aT:AddToggle("ESPShowHP", {
				Text = "Show Health",
				Description = "Show how much health each player has",
				Default = _T,
				Callback = function(aU)
					O.ESPShowHP = aU
				end,
			})
			aT:AddToggle("ESPShowWeapon", {
				Text = "Show Equipped Tool",
				Default = _T,
				Callback = function(aU)
					O.ESPShowWeapon = aU
				end,
			})
			aT:AddSlider("ESPDist", {
				Text = "ESP Distance",
				Default = 2000,
				Min = 100,
				Max = 5000,
				Decimals = 0,
				Callback = function(aU)
					O.ESPDist = _tn(aU) or 2000
				end,
			})
		end
		do
			local aT = aP:AddGroupbox("Style & Colors", "palette")
			aT:AddDropdown("EspFont", {
				Text = "ESP Font",
				Description = "The font ESP text is written in",
				Values = { "GothamBold", "Code", "SourceSans" },
				Default = "GothamBold",
				Callback = function(aU)
					if type(aU) == "string" then
						O.EspFont = aU
					end
				end,
			})
			aT:AddDropdown("BoxType", {
				Text = "Box Type",
				Values = { "2D", "Corner", "3D" },
				Default = "2D",
				Callback = function(aU)
					if type(aU) == "string" then
						O.BoxType = aU
					end
				end,
			})
			aT:AddSlider("GlowT2", {
				Text = "Glow Transparency",
				Description = "How see-through the glow's bottom is",
				Default = 0.4,
				Min = 0,
				Max = 1,
				Decimals = 2,
				Callback = function(aU)
					O.GlowT2 = _tn(aU) or 0.4
				end,
			})
			aT:AddSlider("ChamsFillT", {
				Text = "Chams Fill Transparency",
				Default = 0.5,
				Min = 0,
				Max = 1,
				Decimals = 2,
				Callback = function(aU)
					O.ChamsFillT = _tn(aU) or 0.5
				end,
			})
			aT:AddColorPicker("ChamsColor", {
				Text = "Chams Color",
				Default = O.ChamsColor,
				Callback = function(aU)
					if _tf(aU) == "Color3" then
						O.ChamsColor = aU
					end
				end,
			})
			aT:AddColorPicker("BoxTopColor", {
				Text = "Box Top",
				Default = O.BoxTopColor,
				Callback = function(aU)
					if _tf(aU) == "Color3" then
						O.BoxTopColor = aU
					end
				end,
			})
			aT:AddColorPicker("BoxBotColor", {
				Text = "Box Bottom",
				Default = O.BoxBotColor,
				Callback = function(aU)
					if _tf(aU) == "Color3" then
						O.BoxBotColor = aU
					end
				end,
			})
		end
		do
			local aT = aQ:AddGroupbox("Camera & Atmosphere", "sun")
			aT:AddToggle("FOVChanger", {
				Text = "FOV Changer",
				Default = _F,
				Callback = function(aU)
					O.FOVChanger = aU
					ac("FOVChanger")
					local aV = workspace.CurrentCamera
					if aU then
						if aV and aa.FOV == nil then
							aa.FOV = aV.FieldOfView
						end
						P.FOVChanger = A.RenderStepped:Connect(function()
							local c = workspace.CurrentCamera
							if c and O.FOVChanger then
								c.FieldOfView = O.FOVValue
							end
						end)
					else
						if aV then
							aV.FieldOfView = aa.FOV or 70
						end
						aa.FOV = nil
					end
				end,
			})
			aT:AddSlider("FOVValue", {
				Text = "FOV",
				Default = 80,
				Min = 40,
				Max = 120,
				Decimals = 0,
				Callback = function(aU)
					O.FOVValue = _tn(aU) or 80
				end,
			})
			aT:AddToggle("NoFog", {
				Text = "NoFog",
				Default = _F,
				Callback = function(aU)
					O.NoFog = aU
					ac("NoFog")
					if aU then
						aa.FogStart = D.FogStart
						aa.FogEnd = D.FogEnd
						P.NoFog = A.RenderStepped:Connect(function()
							if O.NoFog then
								D.FogStart = 1e6
								D.FogEnd = 1e6
							end
						end)
					else
						if aa.FogStart ~= nil then
							D.FogStart = aa.FogStart
						end
						if aa.FogEnd ~= nil then
							D.FogEnd = aa.FogEnd
						end
					end
				end,
			})
			aT:AddToggle("NoAtmosphere", {
				Text = "No Atmosphere",
				Description = "Removes the haze",
				Default = _F,
				Callback = function(aU)
					O.NoAtmosphere = aU
					if aU then
						table.clear(Z)
						for _, aV in _ip(D:GetChildren()) do
							if aV:IsA("Atmosphere") then
								Z[aV] = aV.Density
								aV.Density = 0
							end
						end
					else
						for aV, aW in _pr(Z) do
							if _tf(aV) == "Instance" and aV.Parent and aV:IsA("Atmosphere") then
								aV.Density = aW
							end
						end
						table.clear(Z)
					end
				end,
			})
			aT:AddToggle("FullBright", {
				Text = "FullBright",
				Description = "Brightens dark areas",
				Default = _F,
				Callback = function(aU)
					O.FullBright = aU
					ac("FullBright")
					if aU then
						aa.Brightness = D.Brightness
						aa.ClockTime = D.ClockTime
						aa.Ambient = D.Ambient
						aa.GlobalShadows = D.GlobalShadows
						P.FullBright = A.RenderStepped:Connect(function()
							if O.FullBright then
								D.Brightness = 2
								D.ClockTime = 14
								D.Ambient = _cr(180, 180, 180)
								D.GlobalShadows = _F
							end
						end)
					else
						if aa.Brightness ~= nil then
							D.Brightness = aa.Brightness
						end
						if aa.ClockTime ~= nil then
							D.ClockTime = aa.ClockTime
						end
						if aa.Ambient ~= nil then
							D.Ambient = aa.Ambient
						end
						if aa.GlobalShadows ~= nil then
							D.GlobalShadows = aa.GlobalShadows
						end
					end
				end,
			})
		end
		do
			local aT = aS:AddGroupbox("Safety & Server", "shield")
			aT:AddToggle("AntiKick", {
				Text = "Anti Kick",
				Default = _F,
				Callback = function(aU)
					O.AntiKick = aU
					aa.AntiKickActive = aU
					if aU then
						av()
					end
				end,
			})
			aT:AddToggle("AntiAFK", {
				Text = "Anti AFK",
				Default = _F,
				Callback = function(aU)
					O.AntiAFK = aU
					ac("AntiAFK")
					if aU and J and J.Idled then
						P.AntiAFK = J.Idled:Connect(function()
							ab("AntiAFK", function()
								H:CaptureController()
								H:ClickButton2(_v2(0, 0))
							end)
						end)
					end
				end,
			})
			aT:AddButton({
				Text = "Reset Character",
				Description = "Resets your character",
				Callback = function()
					local aU = af()
					if aU then
						aU.Health = 0
					end
				end,
			})
			aT:AddDropdown("HopTo", {
				Text = "Hop To",
				Values = { "Random", "Lowest Ping", "Server Age" },
				Default = "Random",
				Callback = function(aU)
					if type(aU) == "string" then
						O.HopTo = aU
					end
				end,
			})
			aT:AddButton({
				Text = "Server Hop",
				Callback = function()
					aG(O.HopTo)
				end,
			})
			aT:AddButton({
				Text = "Rejoin Server",
				Callback = function()
					ab("Rejoin", function()
						E:TeleportToPlaceInstance(game.PlaceId, game.JobId, J)
					end)
				end,
			})
			aT:AddToggle("HopTimer", {
				Text = "Server Hop Timer",
				Description = "Hops servers when the time's up",
				Default = _F,
				Callback = function(aU)
					O.HopTimer = aU
					if aU then
						_tks(function()
							local aV = os.clock() + (O.HopTimerMins * 60)
							while O.HopTimer and not K.Unloaded do
								if os.clock() >= aV then
									aG(O.HopTo)
									break
								end
								_tkw(1)
							end
						end)
					end
				end,
			})
			aT:AddSlider("HopTimerMins", {
				Text = "How long before it hops (min)",
				Default = 30,
				Min = 1,
				Max = 180,
				Decimals = 0,
				Callback = function(aU)
					O.HopTimerMins = _tn(aU) or 30
				end,
			})
		end
		P.PlayerAdded = j.PlayerAdded:Connect(al)
		P.PlayerRemoving = j.PlayerRemoving:Connect(function(aT)
			az(T, aT)
			al()
		end)
		K:OnUnload(function()
			for k, v in _pr(O) do
				if type(v) == "boolean" then
					O[k] = _F
				end
			end
			aa.AntiKickActive = _F
			aa.AntiShakeActive = _F
			for aT in _pr(P) do
				ac(aT)
			end
			for aT in _pr(Q) do
				ad(aT)
			end
			at()
			aw()
			ax()
			aA()
			local aT = af()
			if aT then
				aT.WalkSpeed = aa.WalkSpeed or 16
			end
			local aU = workspace.CurrentCamera
			if aU and aa.FOV ~= nil then
				aU.FieldOfView = aa.FOV
			end
			if aa.FogStart ~= nil then
				D.FogStart = aa.FogStart
			end
			if aa.FogEnd ~= nil then
				D.FogEnd = aa.FogEnd
			end
			if aa.Brightness ~= nil then
				D.Brightness = aa.Brightness
			end
			if aa.ClockTime ~= nil then
				D.ClockTime = aa.ClockTime
			end
			if aa.Ambient ~= nil then
				D.Ambient = aa.Ambient
			end
			if aa.GlobalShadows ~= nil then
				D.GlobalShadows = aa.GlobalShadows
			end
			for aV, aW in _pr(Z) do
				if _tf(aV) == "Instance" and aV.Parent and aV:IsA("Atmosphere") then
					aV.Density = aW
				end
			end
			table.clear(Z)
		end)
		local S =
			{ Unloaded = _F, Connections = P, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = O }
		local function aT(aU, aV)
			if type(O) == "table" and O[aU] ~= nil then
				return O[aU]
			end
			local aW = K and K.Flags or {}
			if aW[aU] ~= nil then
				return aW[aU]
			end
			local aX = K and K.Options and K.Options[aU]
			if type(aX) == "table" and aX.Value ~= nil then
				return aX.Value
			end
			return aV
		end
		local aU = {
			CLEAN_SLUG = L,
			Library = K,
			Window = aI,
			Tabs = aH,
			S = S,
			safeCall = ab,
			getFlag = aT,
			Players = j,
			ReplicatedStorage = l,
			RunService = A,
			UserInputService = B,
			Lighting = D,
			TeleportService = E,
			HttpService = G,
			VirtualUser = H,
			VirtualInputManager = I,
			LocalPlayer = J,
			FISH_SPOT_FILE = N,
			State = O,
			Connections = P,
			RenderSteps = Q,
			WarnedTags = R,
			PlayerESPObjects = T,
			WorldESPObjects = U,
			NoclipCache = V,
			WhitelistMap = X,
			PurchasePadMap = Y,
			SavedAtmospheres = Z,
			SavedOriginals = aa,
			clearConnection = ac,
			clearRenderStep = ad,
			getCharacter = ae,
			getHumanoid = af,
			getRoot = ag,
			getNPCFolder = ah,
			getNPCNames = ai,
			getPurchasePadNames = aj,
			getPlayerNames = ak,
			refreshAllDropdowns = al,
			parseWhitelist = am,
			serializeCFrame = an,
			deserializeCFrame = ao,
			loadSavedFishSpot = ap,
			equipFishingRod = aq,
			activateInstance = ar,
			toggleFishFreeze = as,
			clearTreeFloat = at,
			findNearestHealthyTree = au,
			installNamecallHook = av,
			clearFlyInstances = aw,
			restoreNoclip = ax,
			clearRainMist = ay,
			destroyESPEntry = az,
			clearAllESP = aA,
			getActiveESPColor = aB,
			resolveFontEnum = aC,
			upsertWorldESP = aD,
			updateAllESP = aE,
			ensureESPLoop = aF,
			performServerHop = aG,
			MainCategory = aJ,
			FarmTab = aK,
			WorldNPCTab = aL,
			MovementTab = aM,
			VisualsCategory = aN,
			ESPTab = aO,
			ESPCfgTab = aP,
			CameraTab = aQ,
			MiscCategory = aR,
			UtilityTab = aS,
		}
		do
			local aV = (function()
				return function(aW)
					local aX = aW.Library
					local aY = aW.Window
					local aZ = aW.Tabs or {}
					local S = aW.S or {}
					local a0 = aW.State or {}
					local a3 = aW.Connections or {}
					local a4 = aW.RenderSteps or {}
					local a5 = aW.SavedOriginals or {}
					local a6 = aW.NoclipCache or {}
					local a7 = aW.WhitelistMap or {}
					local a8 = aW.PurchasePadMap or {}
					local a9 = aW.PlayerESPObjects or {}
					local a_ = aW.WorldESPObjects or {}
					local ba = aW.Helpers or {}
					local bc = aW.CLEAN_SLUG or "bridger_WESTERN_CLERIC"
					local bd = aW.FISH_SPOT_FILE or "bw_fishspots.txt"
					local be = aW.safeCall
						or function(bf, fn, ...)
							local ok, bh = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:" .. _ts(bc) .. "] " .. _ts(bf) .. ": " .. _ts(bh))
							end
							return ok, bh
						end
					local bf = aW.clearConnection
						or function(bh)
							local bi = a3[bh]
							if bi then
								_pc(function()
									bi:Disconnect()
								end)
								a3[bh] = nil
							end
						end
					local bh = aW.clearRenderStep
					local bi = aW.getFlag
					local bj = aW.Players or game:GetService("Players")
					local bk = aW.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local bl = aW.RunService or game:GetService("RunService")
					local bm = aW.UserInputService or game:GetService("UserInputService")
					local bn = aW.Lighting or game:GetService("Lighting")
					local bo = aW.TeleportService or game:GetService("TeleportService")
					local bq = aW.HttpService or game:GetService("HttpService")
					local br = aW.VirtualUser or game:GetService("VirtualUser")
					local bs = aW.VirtualInputManager or game:GetService("VirtualInputManager")
					local bt = aW.LocalPlayer or (bj and bj.LocalPlayer)
					local bu = aW.HooksExt or {}
					local bw = aW.RemotesExt or {}
					local bx = aW.Zero or {}
					aW.HooksExt = bu
					aW.Hooks = aW.Hooks or bu
					aW.RemotesExt = bw
					aW.Remotes = aW.Remotes or bw
					aW.Helpers = ba
					aW.Zero = bx
					S.Hooks = S.Hooks or {}
					local by = S.Hooks
					by.Installed = by.Installed or {}
					by.Originals = by.Originals or {}
					by.DisabledConnections = by.DisabledConnections or {}
					by.RemoteListeners = by.RemoteListeners or {}
					by.SavedRecoilProps = by.SavedRecoilProps or {}
					by.PatchedClosures = by.PatchedClosures or {}
					by.ModifiedParts = by.ModifiedParts or {}
					by.ModuleConns = by.ModuleConns or {}
					by.BypassLogs = by.BypassLogs or {}
					by.NoFall = by.NoFall or { scanned = _F, inner = nil, slot = nil, lastY = nil, lastScanAt = 0 }
					by.ZeroTracked = by.ZeroTracked
						or { Instances = {}, Connections = {}, Cleanups = {}, LoopTokens = {}, ESP = {}, ActiveLoopId = 0 }
					by.LastKickNotifyAt = by.LastKickNotifyAt or 0
					by.LastRejoinAttemptAt = by.LastRejoinAttemptAt or 0
					by.LastChestCollectAt = by.LastChestCollectAt or 0
					by.LastArrowShardAt = by.LastArrowShardAt or 0
					S.Remotes = S.Remotes
						or {
							Cache = {},
							Bridges = {},
							Catalog = {},
							LastSent = {},
							LastReplies = {},
							TrafficLog = {},
							MaxTrafficEntries = 250,
							FolderWatcher = nil,
						}
					S.Movement = S.Movement
						or {
							ActiveToken = 0,
							GlideActive = _F,
							NoclipActive = _F,
							CachedChar = nil,
							CachedParts = {},
							SavedCanCollide = {},
							RayParams = nil,
							LastAttachAt = 0,
						}
					S.Modules = S.Modules or { Registry = {}, Loaded = {}, SharedCache = {} }
					S.Bridger = S.Bridger
						or { WorldESP = {}, WaterESP = {}, MobESP = {}, LastWorldScanAt = 0, RejoinSpotRestored = _F }
					local bz = {}
					local bA
					local bB
					local bC
					local bD
					local bE
					local bF
					local bG
					local bH
					local bI
					local bJ
					local bK
					local bL
					local bM
					local bN
					local bO
					local bP
					local bQ
					local bR
					local bS
					local bT
					do
						local bU = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
						if type(bU) == "function" then
							local bV, bW = _pc(bU)
							if bV and type(bW) == "table" then
								bA = bW
							end
						end
						local function bV(bW)
							if type(aW.Exec) == "table" and _rg(aW.Exec, bW) ~= nil then
								return _rg(aW.Exec, bW)
							end
							if type(bA) == "table" then
								local ev = _rg(bA, bW)
								if ev ~= nil then
									return ev
								end
							end
							if type(_G) == "table" then
								local gv = _rg(_G, bW)
								if gv ~= nil then
									return gv
								end
							end
							return nil
						end
						local function bW(bX)
							if type(debug) == "table" then
								local dv = _rg(debug, bX)
								if dv ~= nil then
									return dv
								end
							end
							return bV(bX)
						end
						bz.cloneref = bV("cloneref") or bV("clonereference")
						bz.gethui = bV("gethui") or bV("get_hidden_gui")
						bz.getgc = bV("getgc") or bV("get_gc_objects")
						bz.filtergc = bV("filtergc")
						bz.getconnections = bV("getconnections") or bV("get_signal_cons")
						bz.hookmetamethod = bV("hookmetamethod")
						bz.hookfunction = bV("hookfunction") or bV("replaceclosure") or bV("detourfunction")
						bz.newcclosure = bV("newcclosure") or bV("newlclosure")
						bz.checkcaller = bV("checkcaller")
						bz.islclosure = bV("islclosure") or bV("is_l_closure")
						bz.iscclosure = bV("iscclosure") or bV("is_c_closure")
						bz.getnamecallmethod = bV("getnamecallmethod") or bV("get_namecall_method")
						bz.getrawmetatable = bV("getrawmetatable") or bW("getmetatable")
						bz.setreadonly = bV("setreadonly") or bV("set_readonly")
						bz.isreadonly = bV("isreadonly") or bV("is_readonly")
						bz.getnilinstances = bV("getnilinstances")
						bz.fireproximityprompt = bV("fireproximityprompt")
						bz.firetouchinterest = bV("firetouchinterest")
						bz.fireclickdetector = bV("fireclickdetector")
						bz.firesignal = bV("firesignal")
						bz.replicatesignal = bV("replicatesignal")
						bz.getthreadidentity = bV("getthreadidentity") or bV("getidentity")
						bz.setthreadidentity = bV("setthreadidentity")
							or bV("set_thread_identity")
							or bV("setthreadcontext")
						bz.getcallingscript = bV("getcallingscript")
						bz.getscriptclosure = bV("getscriptclosure") or bV("getscriptfunction")
						bz.sethiddenproperty = bV("sethiddenproperty")
						bz.gethiddenproperty = bV("gethiddenproperty")
						bz.setsimulationradius = bV("setsimulationradius")
						bz.request = bV("request") or bV("http_request")
						bz.queue_on_teleport = bV("queue_on_teleport") or bV("queueonteleport")
						bz.setclipboard = bV("setclipboard") or bV("toclipboard")
						bz.setfpscap = bV("setfpscap")
						bz.identifyexecutor = bV("identifyexecutor") or bV("getexecutorname")
						bz.loadstring = bV("loadstring")
						bz.writefile = bV("writefile")
						bz.readfile = bV("readfile")
						bz.isfile = bV("isfile")
						bz.delfile = bV("delfile")
						bz.makefolder = bV("makefolder")
						bz.isfolder = bV("isfolder")
						bz.listfiles = bV("listfiles")
						bz.getcustomasset = bV("getcustomasset")
						bz.getconstants = bW("getconstants")
						bz.getupvalues = bW("getupvalues")
						bz.getupvalue = bW("getupvalue")
						bz.setupvalue = bW("setupvalue")
						bz.getinfo = bW("getinfo")
						local bX = {}
						bB = function(bY)
							if _tf(bY) ~= "Instance" then
								return bY
							end
							if type(bz.cloneref) == "function" then
								local ok, bZ = _pc(bz.cloneref, bY)
								if ok and _tf(bZ) == "Instance" then
									return bZ
								end
							end
							return bY
						end
						bC = function(bY)
							if bX[bY] ~= nil then
								return bX[bY]
							end
							if not game or type(game.GetService) ~= "function" then
								return nil
							end
							local ok, bZ = _pc(game.GetService, game, bY)
							if ok and bZ ~= nil then
								local b0 = bB(bZ)
								bX[bY] = b0
								return b0
							end
							return nil
						end
						bD = function()
							if type(os) == "table" and type(os.clock) == "function" then
								return os.clock()
							end
							return type(tick) == "function" and tick() or 0
						end
						bK = function(bY)
							_tin(by.BypassLogs, _sf("[%.2f] %s", bD(), _ts(bY)))
							if #by.BypassLogs > 200 then
								_trm(by.BypassLogs, 1)
							end
						end
						bE = function(bY, bZ, b0, b1)
							if aX and type(aX.Notify) == "function" then
								local ok = _pc(
									aX.Notify,
									aX,
									{ Title = _ts(bY or "Katalyst"), Description = _ts(bZ or ""), Time = _tn(b0) or 3, Type = b1 }
								)
								if ok then
									return
								end
								_pc(aX.Notify, aX, _ts(bZ or bY or ""), _tn(b0) or 3)
							end
						end
						bF = function(bY)
							if not aX or type(bY) ~= "string" or bY == "" then
								return _F
							end
							local bZ = aX.Options
							local b0 = aX.Toggles
							local b1 = (type(bZ) ~= "table") or (bZ[bY] == nil)
							local b2 = (not b0) or (b0[bY] == nil)
							return b1 and b2
						end
						bG = function(bY, bZ)
							if type(bi) == "function" then
								local ok, b0 = _pc(bi, bY, bZ)
								if ok and b0 ~= nil then
									return b0
								end
							end
							if aX then
								if type(aX.Toggles) == "table" and aX.Toggles[bY] ~= nil then
									local t = aX.Toggles[bY]
									if type(t) == "table" and t.Value ~= nil then
										return t.Value
									end
									return t
								end
								if type(aX.Options) == "table" and aX.Options[bY] ~= nil then
									local o = aX.Options[bY]
									if type(o) == "table" and o.Value ~= nil then
										return o.Value
									end
									return o
								end
							end
							if a0[bY] ~= nil then
								return a0[bY]
							end
							return bZ
						end
						bH = function(bY, bZ)
							if not aX or type(bZ) ~= "function" then
								return _F
							end
							local b0 = nil
							if type(aX.Toggles) == "table" and aX.Toggles[bY] ~= nil then
								b0 = aX.Toggles[bY]
							elseif type(aX.Options) == "table" and aX.Options[bY] ~= nil then
								b0 = aX.Options[bY]
							end
							if type(b0) ~= "table" then
								return _F
							end
							if type(b0.OnChanged) == "function" then
								local ok = _pc(function()
									b0:OnChanged(function(b1)
										bZ(b1)
									end)
								end)
								if ok then
									return _T
								end
							end
							if type(b0.Changed) == "table" or _tf(b0.Changed) == "RBXScriptSignal" then
								local ok, b1 = _pc(function()
									return b0.Changed:Connect(function(b2)
										bZ(b2)
									end)
								end)
								if ok and b1 then
									a3["Mod01_FlagWatch_" .. bY] = b1
									return _T
								end
							end
							return _F
						end
						bJ = function(bY)
							local bZ = by.ModuleConns[bY]
							if bZ then
								_pc(function()
									bZ:Disconnect()
								end)
								by.ModuleConns[bY] = nil
							end
							bf("Mod01_" .. _ts(bY))
						end
						bI = function(bY, bZ)
							if not bZ then
								return nil
							end
							bJ(bY)
							by.ModuleConns[bY] = bZ
							a3["Mod01_" .. _ts(bY)] = bZ
							return bZ
						end
						bL = function(bY, bZ)
							if _tf(bY) ~= "Instance" or not bY.Parent then
								return _F
							end
							local b0 = bY:IsA("ProximityPrompt") and bY
								or bY:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not b0 or not b0.Parent then
								return _F
							end
							local b1, b2 = _pc(function()
								return b0.Enabled
							end)
							if b1 and not b2 then
								return _F
							end
							local b3 = b0.HoldDuration
							if bZ ~= _F then
								_pc(function()
									b0.HoldDuration = 0
								end)
							end
							local b4 = _F
							if type(bz.fireproximityprompt) == "function" then
								local b5 = _pc(bz.fireproximityprompt, b0)
								if b5 then
									b4 = _T
								else
									local b6 = _pc(bz.fireproximityprompt, b0, 0)
									if b6 then
										b4 = _T
									end
								end
							end
							if not b4 then
								local b5 = _pc(function()
									b0:InputHoldBegin()
									_tkw(0.04)
									b0:InputHoldEnd()
								end)
								if b5 then
									b4 = _T
								end
							end
							if bZ ~= _F then
								_tkd(0.06, function()
									if b0 and b0.Parent then
										_pc(function()
											b0.HoldDuration = b3
										end)
									end
								end)
							end
							return b4
						end
						bM = function(bY, bZ)
							if _tf(bY) ~= "Instance" or not bY.Parent then
								return _F
							end
							local cd = bY:IsA("ClickDetector") and bY or bY:FindFirstChildWhichIsA("ClickDetector", _T)
							if not cd or not cd.Parent then
								return _F
							end
							if type(bz.fireclickdetector) == "function" then
								local b0 = _pc(bz.fireclickdetector, cd)
								if b0 then
									return _T
								end
								local b1 = _pc(bz.fireclickdetector, cd, _tn(bZ) or 0)
								if b1 then
									return _T
								end
							end
							if type(bz.getconnections) == "function" then
								local ok = _pc(function()
									for _, b0 in _ip(bz.getconnections(cd.MouseClick)) do
										if b0 and type(b0.Fire) == "function" then
											b0:Fire(bt)
										elseif b0 and type(b0.Function) == "function" then
											_tks(b0.Function, bt)
										end
									end
								end)
								if ok then
									return _T
								end
							end
							return _F
						end
						bN = function(bY, bZ)
							if _tf(bY) ~= "Instance" or _tf(bZ) ~= "Instance" then
								return _F
							end
							if type(bz.firetouchinterest) == "function" then
								local ok = _pc(function()
									bz.firetouchinterest(bY, bZ, 0)
									_tkw(0.03)
									bz.firetouchinterest(bY, bZ, 1)
								end)
								if ok then
									return _T
								end
							end
							return _F
						end
						bO = function(bY, ...)
							if not bY then
								return _F
							end
							local bZ = table.pack(...)
							if type(bz.firesignal) == "function" then
								local ok = _pc(function()
									bz.firesignal(bY, table.unpack(bZ, 1, bZ.n))
								end)
								if ok then
									return _T
								end
							end
							if type(bz.getconnections) == "function" then
								local b0 = _F
								_pc(function()
									for _, b1 in _ip(bz.getconnections(bY)) do
										if b1 then
											if type(b1.Fire) == "function" then
												b1:Fire(table.unpack(bZ, 1, bZ.n))
												b0 = _T
											elseif type(b1.Function) == "function" then
												_tks(b1.Function, table.unpack(bZ, 1, bZ.n))
												b0 = _T
											end
										end
									end
								end)
								if b0 then
									return _T
								end
							end
							return _F
						end
						bP = function(bY, bZ)
							if not bY or type(bz.getconnections) ~= "function" then
								return 0
							end
							local b0 = 0
							local b1 = _ts(bZ or "default")
							local b2 = by.DisabledConnections[b1]
							if not b2 then
								b2 = {}
								by.DisabledConnections[b1] = b2
							end
							_pc(function()
								for _, b3 in _ip(bz.getconnections(bY)) do
									if b3 then
										local b4 = _T
										local b5, b6 = _pc(function()
											return b3.Enabled
										end)
										if b5 and b6 == _F then
											b4 = _F
										end
										if b4 and type(b3.Disable) == "function" then
											local b7 = _pc(function()
												b3:Disable()
											end)
											if b7 then
												_tin(b2, b3)
												b0 += 1
											end
										end
									end
								end
							end)
							return b0
						end
						bQ = function(bY)
							local function bZ(b0)
								if type(b0) ~= "table" then
									return
								end
								for _, b1 in _ip(b0) do
									if b1 and type(b1.Enable) == "function" then
										_pc(function()
											b1:Enable()
										end)
									end
								end
							end
							if bY ~= nil then
								local b0 = _ts(bY)
								bZ(by.DisabledConnections[b0])
								by.DisabledConnections[b0] = nil
							else
								for b0, b1 in _pr(by.DisabledConnections) do
									bZ(b1)
									by.DisabledConnections[b0] = nil
								end
							end
						end
						bR = function(bY, bZ)
							if not bs or not bY then
								return _F
							end
							local ok = _pc(function()
								bs:SendKeyEvent(_T, bY, _F, game)
								_tkw(_mx(0.02, _tn(bZ) or 0.03))
								bs:SendKeyEvent(_F, bY, _F, game)
							end)
							return ok
						end
						bS = function(bY, bZ, b0)
							if not bs then
								return _F
							end
							local b1 = _tn(bY) or 0
							local ok = _pc(function()
								local px = _tn(bZ) or 0
								local py = _tn(b0) or 0
								bs:SendMouseButtonEvent(px, py, b1, _T, game, 0)
								_tkw(0.03)
								bs:SendMouseButtonEvent(px, py, b1, _F, game, 0)
							end)
							return ok
						end
						bT = function()
							local bY = "Unknown"
							if type(bz.identifyexecutor) == "function" then
								local ok, n, bZ = _pc(bz.identifyexecutor)
								if ok and n then
									bY = _ts(n) .. (bZ and _ts(bZ) ~= "" and (" " .. _ts(bZ)) or "")
								end
							end
							local bZ = {
								{ name = "writefile", fn = bz.writefile },
								{ name = "readfile", fn = bz.readfile },
								{ name = "isfile", fn = bz.isfile },
								{ name = "makefolder", fn = bz.makefolder },
								{ name = "delfile", fn = bz.delfile },
								{ name = "listfiles", fn = bz.listfiles },
								{ name = "getcustomasset", fn = bz.getcustomasset },
								{ name = "loadstring", fn = bz.loadstring },
								{ name = "hookmetamethod", fn = bz.hookmetamethod },
								{ name = "getnamecallmethod", fn = bz.getnamecallmethod },
								{ name = "newcclosure", fn = bz.newcclosure },
								{ name = "checkcaller", fn = bz.checkcaller },
								{ name = "getconnections", fn = bz.getconnections },
								{ name = "cloneref", fn = bz.cloneref },
								{ name = "gethui", fn = bz.gethui },
								{ name = "setclipboard", fn = bz.setclipboard },
								{ name = "setfpscap", fn = bz.setfpscap },
								{ name = "request", fn = bz.request },
							}
							local b0 = 0
							local b1 = {}
							if type(bz.getthreadidentity) == "function" and _pc(bz.getthreadidentity) then
								b0 += 1
								b1.threadidentity = _T
							else
								b1.threadidentity = _F
							end
							for _, b2 in _ip(bZ) do
								local ok = type(b2.fn) == "function"
								b1[b2.name] = ok
								if ok then
									b0 += 1
								end
							end
							local b2 = #bZ + 1
							local b3 = _mf((b0 / b2) * 100)
							local b4 = b0 == b2 and "Everything in the hub works on your executor"
								or "Most of the hub works on your executor, a few features won't"
							return { executor = bY, supportedCount = b0, totalCount = b2, percent = b3, summary = b4, details = b1 }
						end
						bu.Exec = bz
						bu.Genv = bA
						bu.Cloneref = bB
						bu.GetService = bC
						bu.Now = bD
						bu.LogBypass = bK
						bu.Notify = bE
						bu.CanAddFlag = bF
						bu.ResolveFlagValue = bG
						bu.HookFlagChange = bH
						bu.TrackConn = bI
						bu.ClearConn = bJ
						bu.FirePrompt = bL
						bu.FireClick = bM
						bu.FireTouch = bN
						bu.FireSignal = bO
						bu.DisableConnections = bP
						bu.RestoreConnections = bQ
						bu.PressKey = bR
						bu.ClickMouse = bS
						bu.GetCompatibilityReport = bT
					end
					local bU
					local bV
					local bW
					local bX
					local bY
					local bZ
					local b0
					local b1
					local b2
					local b3
					local b4
					local b5
					local b6
					local b7
					local b8
					local b9
					local b_
					local ca
					local cb
					local cc
					local ce
					local cg
					local ci
					local cj
					local ck
					do
						local cl = {
							UNIVERSE_ID = 8524572339,
							PLACE_IDS = { 81190550534825, 86238784972904, 99449877692519, 133950099874787 },
							TREE_TYPES = { "All", "Forest Trees", "Swamp Trees" },
							TP_METHODS = { "CFrame", "Glide", "Horse", "Fish + Horse" },
							SHAKE_REMOTES = { "PlayerHitShakeRemote", "ScreenShakeRemote" },
							RAIN_CONTAINER_NAME = "RainMist",
							FISHING_ROD_NAME = "FishingRod",
							ARROW_SHARD_NAME = "ArrowShard",
							REJOIN_SPOT_FILE = "KatalystHub/bridger_rejoin_spot.json",
							WORLD_FOLDERS = {
								"Chests",
								"PurchasePads",
								"NPC",
								"NPCs",
								"Entities",
								"Trees",
								"ForestTrees",
								"SwampTrees",
								"Forest",
								"Swamp",
								"Water",
								"Ore",
								"Ores",
								"Mines",
								"Mining",
								"Corpses",
								"CorpseSpots",
							},
						}
						bU = function(cm)
							local cn = { [{}] = _T }
							local co = {}
							local cp = {}
							local cq = {}
							local function cr(cs, ct)
								if cq[cs] ~= nil then
									return
								end
								if cp[cs] then
									return
								end
								cp[cs] = ct
							end
							local function cs(ct)
								local cu = cq[ct]
								if cu == nil then
									if not cp[ct] then
										if type(cm) == "function" then
											return cm(ct)
										end
										local cv = type(ct) == "string" and ('"' .. ct .. '"') or _ts(ct)
										error("Tried to require " .. cv .. ", but no such module has been registered")
									end
									cq[ct] = cn
									local cv = cp[ct](cs, cq, cr, cp)
									cq[ct] = cv ~= nil and cv or co
									return cv
								end
								if cu == cn or cu == co then
									return nil
								end
								return cu
							end
							return cs, cq, cr, cp
						end
						bZ = function(cm)
							if _tf(cm) == "Instance" then
								return cm
							end
							if type(cm) ~= "string" or cm == "" then
								return nil
							end
							local cn = game
							for co in _ts(cm):gmatch("[^%.]+") do
								if cn then
									cn = cn:FindFirstChild(co)
								else
									return nil
								end
							end
							return cn
						end
						bV = function(cm)
							local cn = type(cm) == "function" and cm or require
							local co = bz.setthreadidentity
							local cp = bz.getthreadidentity
							local cq = 8
							if type(cp) == "function" then
								local ok, cr = _pc(cp)
								if ok and type(cr) == "number" then
									cq = cr
								end
							end
							return {
								require = function(...)
									local cr = table.pack(...)
									local cs = {}
									local ct = _F
									_tks(function()
										if type(co) == "function" then
											_pc(co, 2)
										end
										for i = 1, cr.n do
											local cu = bZ(cr[i])
											if _tf(cu) == "Instance" then
												local ok, cv = _pc(cn, cu)
												if ok then
													cs[i] = cv
												end
											end
										end
										if type(co) == "function" then
											_pc(co, cq)
										end
										ct = _T
									end)
									local cu = os.clock()
									while not ct and (os.clock() - cu) < 15 do
										_tkw()
									end
									return table.unpack(cs, 1, cr.n)
								end,
								callback = function(fn)
									return function(...)
										local cr = table.pack(...)
										_tks(function()
											if type(co) == "function" then
												_pc(co, cq)
											end
											fn(table.unpack(cr, 1, cr.n))
										end)
									end
								end,
							}
						end
						local cm = bV(require)
						bW = function(id, cn)
							if type(id) ~= "string" or type(cn) ~= "function" then
								return _F
							end
							S.Modules.Registry[id] = cn
							S.Modules.Loaded[id] = nil
							return _T
						end
						bX = function(id)
							if S.Modules.Loaded[id] ~= nil then
								return S.Modules.Loaded[id]
							end
							local cn = S.Modules.Registry[id]
							if type(cn) == "function" then
								local ok, co = _pc(cn, aW)
								if ok and co ~= nil then
									S.Modules.Loaded[id] = co
									return co
								end
							end
							return nil
						end
						bY = function(cn)
							local co = bZ(cn)
							if _tf(co) ~= "Instance" or not co:IsA("ModuleScript") then
								return nil
							end
							local cp = S.Modules.SharedCache[co]
							if cp ~= nil then
								return cp
							end
							local ok, cq = _pc(require, co)
							if ok and cq ~= nil then
								S.Modules.SharedCache[co] = cq
								return cq
							end
							local cr = cm.require(co)
							if cr ~= nil then
								S.Modules.SharedCache[co] = cr
								return cr
							end
							return nil
						end
						b0 = function(cn)
							local co = {}
							local cp = cn
							while _tf(cp) == "Instance" and cp ~= game do
								_tin(co, 1, cp.Name)
								cp = cp.Parent
							end
							return _tcc(co, ".")
						end
						b1 = function(cn)
							local co = cn or bt
							return co and co.Character or nil
						end
						b2 = function(cn)
							local co = b1(cn)
							return co and co:FindFirstChildOfClass("Humanoid") or nil
						end
						b3 = function(cn)
							local co = b1(cn)
							if not co then
								return nil
							end
							return co:FindFirstChild("HumanoidRootPart")
								or co.PrimaryPart
								or co:FindFirstChildWhichIsA("BasePart")
						end
						b4 = function()
							return bt and bt:FindFirstChildOfClass("PlayerGui") or nil
						end
						b5 = function()
							return bt and (bt:FindFirstChildOfClass("Backpack") or bt:FindFirstChild("Backpack")) or nil
						end
						b6 = function(cn)
							if _tf(cn) == "Vector3" then
								return cn
							elseif _tf(cn) == "CFrame" then
								return cn.Position
							elseif _tf(cn) ~= "Instance" then
								return nil
							end
							if cn:IsA("BasePart") then
								return cn.Position
							elseif cn:IsA("Model") then
								local co = cn:FindFirstChild("HumanoidRootPart")
									or cn.PrimaryPart
									or cn:FindFirstChildWhichIsA("BasePart", _T)
								if co then
									return co.Position
								end
								local ok, cp = _pc(function()
									return cn:GetPivot()
								end)
								if ok and cp then
									return cp.Position
								end
							elseif cn:IsA("ProximityPrompt") or cn:IsA("ClickDetector") or cn:IsA("Attachment") then
								local co = cn.Parent
								if co and co:IsA("BasePart") then
									return co.Position
								elseif co and co:IsA("Attachment") and co.Parent and co.Parent:IsA("BasePart") then
									return co.Parent.Position
								elseif co and co:IsA("Model") then
									return b6(co)
								end
							elseif cn:IsA("PVInstance") then
								local ok, co = _pc(function()
									return cn:GetPivot()
								end)
								if ok and co then
									return co.Position
								end
							end
							return nil
						end
						b7 = function(cn)
							if _tf(cn) == "CFrame" then
								return cn
							elseif _tf(cn) == "Vector3" then
								return _cf(cn)
							elseif _tf(cn) ~= "Instance" then
								return nil
							end
							if cn:IsA("BasePart") then
								return cn.CFrame
							elseif cn:IsA("Model") then
								local co = cn:FindFirstChild("HumanoidRootPart")
									or cn.PrimaryPart
									or cn:FindFirstChildWhichIsA("BasePart", _T)
								if co then
									return co.CFrame
								end
								local ok, cp = _pc(function()
									return cn:GetPivot()
								end)
								if ok and cp then
									return cp
								end
							elseif cn:IsA("PVInstance") then
								local ok, co = _pc(function()
									return cn:GetPivot()
								end)
								if ok and co then
									return co
								end
							end
							local co = b6(cn)
							return co and _cf(co) or nil
						end
						b8 = function(cn)
							local c = cn or b1()
							if not c then
								return nil, nil
							end
							local co = c:FindFirstChildOfClass("Humanoid")
							if co and co.SeatPart then
								local cp = co.SeatPart
								local cq = cp:FindFirstAncestorOfClass("Model")
								if cq and cq ~= c then
									return cq, cp
								end
								return cp, cp
							end
							for _, cp in _ip(workspace:GetChildren()) do
								if cp:IsA("Model") and cp ~= c then
									local cq = cp.Name:lower()
									if
										cq:find("horse", 1, _T)
										or cq:find("mount", 1, _T)
										or cq:find("wagon", 1, _T)
									then
										local cr = cp:GetAttribute("Owner") or cp:GetAttribute("Player")
										if
											bt and (cr == bt.Name or cr == bt.UserId or cp.Name:find(bt.Name, 1, _T))
										then
											local cs = cp:FindFirstChildWhichIsA("VehicleSeat", _T)
												or cp:FindFirstChildWhichIsA("Seat", _T)
											return cp, cs
										end
									end
								end
							end
							return nil, nil
						end
						b9 = function()
							local cn = b2()
							if not cn or not cn.SeatPart then
								return _F
							end
							local co = cn.SeatPart
							local cp = co:FindFirstAncestorOfClass("Model")
							local cq = ((cp and cp.Name or "") .. " " .. co.Name):lower()
							return cq:find("horse", 1, _T) ~= nil
								or cq:find("saddle", 1, _T) ~= nil
								or cq:find("mount", 1, _T) ~= nil
								or cn.Sit == _T
						end
						b_ = function(cn)
							local co = cn or bt
							local cp = b1(co)
							local cq = cp and cp:FindFirstChildOfClass("Humanoid") or nil
							local cr = cp and cp:FindFirstChildOfClass("Tool") or nil
							local cs = cq and cq.Health or 0
							local ct = cq and cq.MaxHealth or 100
							local cu = (cp and _tn(cp:GetAttribute("Armor")))
								or (co and _tn(co:GetAttribute("Armor")))
								or 0
							local cv = (cp and _tn(cp:GetAttribute("MaxArmor")))
								or (co and _tn(co:GetAttribute("MaxArmor")))
								or 100
							local cw = (cp and _tn(cp:GetAttribute("Stamina")))
								or (co and _tn(co:GetAttribute("Stamina")))
								or nil
							local cz = (cp and _tn(cp:GetAttribute("Sanity")))
								or (co and _tn(co:GetAttribute("Sanity")))
								or nil
							if cp then
								for _, cA in _ip(cp:GetChildren()) do
									if cA:IsA("ValueBase") then
										local cB = cA.Name:lower()
										if cB == "armor" and type(cA.Value) == "number" then
											cu = cA.Value
										elseif cB == "maxarmor" and type(cA.Value) == "number" then
											cv = cA.Value
										elseif cB == "stamina" and type(cA.Value) == "number" then
											cw = cA.Value
										elseif cB == "sanity" and type(cA.Value) == "number" then
											cz = cA.Value
										elseif cB == "basemaxhealth" and type(cA.Value) == "number" and ct <= 0 then
											ct = cA.Value
										end
									end
								end
							end
							return {
								Alive = cs > 0,
								Health = cs,
								MaxHealth = ct,
								Armor = cu,
								MaxArmor = cv,
								Stamina = cw,
								Sanity = cz,
								CurrentTool = cr and cr.Name or nil,
								WalkSpeed = cq and cq.WalkSpeed or 16,
								OnHorse = co == bt and b9() or _F,
							}
						end
						local function cn(co)
							local cp = co
							while cp and cp ~= workspace do
								local cq = cp.Name:lower()
								if cq:find("swamp", 1, _T) then
									return "Swamp Trees"
								elseif cq:find("forest", 1, _T) then
									return "Forest Trees"
								end
								cp = cp.Parent
							end
							local cq = co:GetAttribute("Biome") or co:GetAttribute("TreeType")
							if type(cq) == "string" then
								local cr = cq:lower()
								if cr:find("swamp", 1, _T) then
									return "Swamp Trees"
								elseif cr:find("forest", 1, _T) then
									return "Forest Trees"
								end
							end
							return "Forest Trees"
						end
						ca = function(co, cp)
							local cq = type(co) == "string" and co or (a0.BWTreeType or "All")
							local cr = cp
							if not cr then
								local r = b3()
								cr = r and r.Position
							end
							local cs = {}
							for _, ct in _ip(workspace:GetDescendants()) do
								if ct:IsA("Model") or ct:IsA("BasePart") then
									local hp = ct:GetAttribute("TreeHealth")
									if type(hp) == "number" and hp > 0 then
										local cu = cn(ct)
										if cq == "All" or cq == "" or cu == cq then
											local cv = ct:IsA("BasePart") and ct
												or (ct.PrimaryPart or ct:FindFirstChildWhichIsA("BasePart", _T))
											if cv then
												local cw = cr and (cv.Position - cr).Magnitude or 0
												_tin(
													cs,
													{ instance = ct, part = cv, health = hp, kind = cu, distance = cw }
												)
											end
										end
									end
								end
							end
							table.sort(cs, function(a, b)
								return a.distance < b.distance
							end)
							return cs
						end
						cb = function(co, cp)
							local cq = {}
							local cr = co
							if not cr then
								local r = b3()
								cr = r and r.Position
							end
							local cs = _tn(cp) or math.huge
							local ct = { workspace:FindFirstChild("Chests"), workspace:FindFirstChild("FishingChests") }
							for _, cu in _ip(ct) do
								if cu then
									for _, cv in _ip(cu:GetChildren()) do
										local cw = cv:IsA("BasePart") and cv
											or (cv.PrimaryPart or cv:FindFirstChildWhichIsA("BasePart", _T))
										if cw then
											local cz = cr and (cw.Position - cr).Magnitude or 0
											if cz <= cs then
												local cA = cv:FindFirstChildWhichIsA("ProximityPrompt", _T)
												local cB = cv:FindFirstChildWhichIsA("ClickDetector", _T)
												_tin(
													cq,
													{ instance = cv, part = cw, prompt = cA, click = cB, distance = cz }
												)
											end
										end
									end
								end
							end
							table.sort(cq, function(a, b)
								return a.distance < b.distance
							end)
							return cq
						end
						cc = function()
							local co = {}
							local cp = workspace:FindFirstChild("PurchasePads")
							if cp then
								for _, cq in _ip(cp:GetChildren()) do
									local cr = cq:IsA("BasePart") and cq
										or (cq.PrimaryPart or cq:FindFirstChildWhichIsA("BasePart", _T))
									_tin(
										co,
										{
											name = cq.Name,
											instance = cq,
											part = cr,
											prompt = cq:FindFirstChildWhichIsA("ProximityPrompt", _T),
											click = cq:FindFirstChildWhichIsA("ClickDetector", _T),
										}
									)
								end
							end
							return co
						end
						ce = function()
							local co = {}
							for _, cp in _ip({ "NPC", "NPCs" }) do
								local cq = workspace:FindFirstChild(cp)
								if cq then
									for _, cr in _ip(cq:GetChildren()) do
										if cr:IsA("Model") then
											local cs = cr:FindFirstChild("HumanoidRootPart")
												or cr.PrimaryPart
												or cr:FindFirstChildWhichIsA("BasePart", _T)
											_tin(
												co,
												{
													name = cr.Name,
													instance = cr,
													part = cs,
													npcId = cr:GetAttribute("npcId")
														or cr:GetAttribute("NpcId")
														or cr:GetAttribute("Id"),
													prompt = cr:FindFirstChildWhichIsA("ProximityPrompt", _T),
												}
											)
										end
									end
								end
							end
							return co
						end
						cg = function()
							local co = {}
							local cp = {}
							for _, cq in _ip(workspace:GetDescendants()) do
								if cq:IsA("Model") or cq:IsA("BasePart") then
									local cr = cq.Name:lower()
									if cr:find("corpsespawn", 1, _T) or cr:find("corpsespot", 1, _T) then
										_tin(cp, cq)
									elseif cr:find("corpse", 1, _T) then
										_tin(co, cq)
									end
								end
							end
							return co, cp
						end
						ci = function()
							local co = {}
							local cp = workspace:FindFirstChild("Entities")
								or workspace:FindFirstChild("Mobs")
								or workspace:FindFirstChild("Live")
							if not cp then
								return co
							end
							for _, cq in _ip(cp:GetChildren()) do
								if cq:IsA("Model") and not bj:GetPlayerFromCharacter(cq) then
									local cr = cq:FindFirstChildOfClass("Humanoid")
									local cs = cq:FindFirstChild("HumanoidRootPart")
										or cq.PrimaryPart
										or cq:FindFirstChildWhichIsA("BasePart", _T)
									if cs and (not cr or cr.Health > 0) then
										_tin(
											co,
											{
												name = cq.Name,
												instance = cq,
												humanoid = cr,
												part = cs,
												health = cr and cr.Health or nil,
												maxHealth = cr and cr.MaxHealth or nil,
											}
										)
									end
								end
							end
							return co
						end
						cj = function(co, cp)
							local cq = {}
							local cr = co
							if not cr then
								local r = b3()
								cr = r and r.Position
							end
							local cs = _tn(cp) or math.huge
							local ct = {
								workspace:FindFirstChild("Ore"),
								workspace:FindFirstChild("Ores"),
								workspace:FindFirstChild("Mines"),
								workspace:FindFirstChild("Mining"),
							}
							for _, cu in _ip(ct) do
								if cu then
									for _, cv in _ip(cu:GetDescendants()) do
										if cv:IsA("Model") or cv:IsA("BasePart") then
											local hp = cv:GetAttribute("OreHealth")
												or cv:GetAttribute("Health")
												or cv:GetAttribute("Durability")
											if hp == nil or (type(hp) == "number" and hp > 0) then
												local cw = cv:IsA("BasePart") and cv
													or (cv.PrimaryPart or cv:FindFirstChildWhichIsA("BasePart", _T))
												if cw then
													local cz = cr and (cw.Position - cr).Magnitude or 0
													if cz <= cs then
														_tin(
															cq,
															{ name = cv.Name, instance = cv, part = cw, health = hp, distance = cz }
														)
													end
												end
											end
										end
									end
								end
							end
							table.sort(cq, function(a, b)
								return a.distance < b.distance
							end)
							return cq
						end
						ck = function(co, cp)
							local cq = {}
							local cr = co
							if not cr then
								local r = b3()
								cr = r and r.Position
							end
							local cs = _tn(cp) or math.huge
							for _, ct in _ip(workspace:GetDescendants()) do
								if ct:IsA("BasePart") then
									local cu = ct.Name:lower()
									if
										cu == "water"
										or cu:find("fishingwater", 1, _T)
										or cu:find("fishspot", 1, _T)
										or ct:GetAttribute("Fishable") == _T
									then
										local cv = cr and (ct.Position - cr).Magnitude or 0
										if cv <= cs then
											_tin(cq, { name = ct.Name, part = ct, distance = cv })
										end
									end
								end
							end
							table.sort(cq, function(a, b)
								return a.distance < b.distance
							end)
							return cq
						end
						bu.Catalog = cl
						bu.CreateModuleLoader = bU
						bu.CreateElevatedRequireBridge = bV
						bu.ElevatedRequire = cm.require
						bu.ElevatedCallback = cm.callback
						bu.RegisterModule = bW
						bu.RequireModule = bX
						bu.SafeRequire = bY
						bu.ResolveGamePath = bZ
						bu.GetInstancePath = b0
						bu.GetCharacter = b1
						bu.GetHumanoid = b2
						bu.GetRoot = b3
						bu.GetPlayerGui = b4
						bu.GetBackpack = b5
						bu.GetEntityPosition = b6
						bu.GetEntityCFrame = b7
						bu.GetHorseMount = b8
						bu.IsOnHorse = b9
						bu.GetPlayerStatsSnapshot = b_
						bu.ScanHealthyTrees = ca
						bu.ScanChests = cb
						bu.ScanPurchasePads = cc
						bu.ScanNPCs = ce
						bu.ScanCorpses = cg
						bu.ScanEntities = ci
						bu.ScanOreNodes = cj
						bu.ScanWaterSources = ck
					end
					local cl
					local cm
					local cn
					local co
					local cp
					local cq
					local cr
					local cs
					do
						local ct = {
							PlayerHitShakeRemote = {
								kind = "RemoteEvent",
								category = "Combat/Camera",
								defaultCooldown = 0,
								signature = "(intensity: number?, duration: number?)",
							},
							ScreenShakeRemote = {
								kind = "RemoteEvent",
								category = "Combat/Camera",
								defaultCooldown = 0,
								signature = "(intensity: number?, duration: number?)",
							},
							FireWeapon = {
								kind = "RemoteEvent",
								category = "Combat/Weapon",
								defaultCooldown = 0.05,
								signature = "(origin: Vector3, dir: Vector3, weaponName: string?)",
							},
							ReloadWeapon = {
								kind = "RemoteEvent",
								category = "Combat/Weapon",
								defaultCooldown = 0.25,
								signature = "(weaponName: string?)",
							},
							WeaponAction = {
								kind = "RemoteEvent",
								category = "Combat/Weapon",
								defaultCooldown = 0.08,
								signature = "(action: string, payload: any?)",
							},
							MeleeSwing = {
								kind = "RemoteEvent",
								category = "Combat/Melee",
								defaultCooldown = 0.12,
								signature = "(comboIndex: number?)",
							},
							BlockRemote = {
								kind = "RemoteEvent",
								category = "Combat/Defense",
								defaultCooldown = 0.05,
								signature = "(blocking: boolean)",
							},
							MineOre = {
								kind = "RemoteEvent",
								category = "Gathering/Mine",
								defaultCooldown = 0.15,
								signature = "(oreTarget: Instance)",
							},
							HitOre = {
								kind = "RemoteEvent",
								category = "Gathering/Mine",
								defaultCooldown = 0.15,
								signature = "(oreTarget: Instance)",
							},
							ChopTree = {
								kind = "RemoteEvent",
								category = "Gathering/Wood",
								defaultCooldown = 0.15,
								signature = "(treeTarget: Instance)",
							},
							CastRod = {
								kind = "RemoteEvent",
								category = "Fishing",
								defaultCooldown = 0.25,
								signature = "(targetPos: Vector3?)",
							},
							ReelRod = {
								kind = "RemoteEvent",
								category = "Fishing",
								defaultCooldown = 0.15,
								signature = "(success: boolean?)",
							},
							FishCatch = {
								kind = "RemoteEvent",
								category = "Fishing",
								defaultCooldown = 0.2,
								signature = "(fishData: any?)",
							},
							UseArrowShard = {
								kind = "RemoteEvent",
								category = "Fishing/Artifact",
								defaultCooldown = 0.5,
								signature = "(shardTool: Tool?)",
							},
							PurchasePad = {
								kind = "RemoteEvent",
								category = "Economy/Pads",
								defaultCooldown = 0.25,
								signature = "(padOrName: any)",
							},
							BuyItem = {
								kind = "RemoteEvent",
								category = "Economy/Shop",
								defaultCooldown = 0.25,
								signature = "(itemName: string, amount: number?)",
							},
							SellItem = {
								kind = "RemoteEvent",
								category = "Economy/Shop",
								defaultCooldown = 0.25,
								signature = "(itemName: string, amount: number?)",
							},
							EquipItem = {
								kind = "RemoteEvent",
								category = "Inventory",
								defaultCooldown = 0.15,
								signature = "(itemName: string)",
							},
							DropItem = {
								kind = "RemoteEvent",
								category = "Inventory",
								defaultCooldown = 0.2,
								signature = "(itemName: string, amount: number?)",
							},
							AcceptQuest = {
								kind = "RemoteEvent",
								category = "Quests",
								defaultCooldown = 0.5,
								signature = "(questId: string, npcId: any?)",
							},
							TurnInQuest = {
								kind = "RemoteEvent",
								category = "Quests",
								defaultCooldown = 0.5,
								signature = "(questId: string, npcId: any?)",
							},
							InteractNPC = {
								kind = "RemoteEvent",
								category = "NPC",
								defaultCooldown = 0.25,
								signature = "(npcId: any, choice: any?)",
							},
							HorseRemote = {
								kind = "RemoteEvent",
								category = "Mount",
								defaultCooldown = 0.35,
								signature = "(action: string, data: any?)",
							},
							StaminaRemote = {
								kind = "RemoteEvent",
								category = "Character",
								defaultCooldown = 0.1,
								signature = "(deltaOrState: any)",
							},
							SanityRemote = {
								kind = "RemoteEvent",
								category = "Character",
								defaultCooldown = 0.1,
								signature = "(deltaOrState: any)",
							},
							FallDamageRemote = {
								kind = "RemoteEvent",
								category = "Character",
								defaultCooldown = 0,
								signature = "(impactVel: number?)",
							},
						}
						local cu = {
							FireWeapon = {
								"FireWeapon",
								"Shoot",
								"ShootRemote",
								"GunFire",
								"FireGun",
								"FireBullet",
								"WeaponFire",
							},
							ReloadWeapon = { "ReloadWeapon", "Reload", "ReloadRemote", "GunReload" },
							WeaponAction = { "WeaponAction", "ToolAction", "CombatRemote", "WeaponRemote" },
							MeleeSwing = { "MeleeSwing", "Swing", "Attack", "AttackRemote", "M1", "Slash" },
							BlockRemote = { "BlockRemote", "Block", "Parry", "Guard", "SetBlocking" },
							MineOre = { "MineOre", "Mine", "MiningRemote", "OreHit" },
							HitOre = { "HitOre", "StrikeOre", "PickaxeHit" },
							ChopTree = { "ChopTree", "CutTree", "TreeHit", "AxeHit" },
							CastRod = { "CastRod", "Cast", "FishingCast", "StartFishing" },
							ReelRod = { "ReelRod", "Reel", "FishingReel", "FishMinigame" },
							FishCatch = { "FishCatch", "CatchFish", "FinishFishing" },
							PurchasePad = { "PurchasePad", "BuyPad", "PadPurchase" },
							BuyItem = { "BuyItem", "PurchaseItem", "ShopBuy", "Buy" },
							SellItem = { "SellItem", "ShopSell", "Sell" },
							EquipItem = { "EquipItem", "Equip", "InventoryEquip" },
							DropItem = { "DropItem", "Drop", "InventoryDrop" },
							AcceptQuest = { "AcceptQuest", "StartQuest", "TakeQuest", "QuestAccept" },
							TurnInQuest = { "TurnInQuest", "CompleteQuest", "FinishQuest", "QuestComplete" },
							InteractNPC = { "InteractNPC", "NPCDialogue", "DialogueRemote", "TalkNPC" },
							HorseRemote = { "HorseRemote", "MountRemote", "CallHorse", "SpawnHorse" },
							StaminaRemote = { "StaminaRemote", "DrainStamina", "UseStamina" },
							SanityRemote = { "SanityRemote", "DrainSanity", "SanityUpdate" },
							FallDamageRemote = { "FallDamageRemote", "FallDamage", "TakeFallDamage" },
						}
						local function cv(cw)
							return _tf(cw) == "Instance"
								and (
									cw:IsA("RemoteEvent")
									or cw:IsA("RemoteFunction")
									or cw:IsA("UnreliableRemoteEvent")
								)
						end
						local function cw(cz, cA, cB, cC, cD)
							local cE = S.Remotes.TrafficLog
							local cF = {
								t = bD(),
								kind = _ts(cz),
								name = _ts(cA),
								ok = cC == _T,
								arg1 = cB and cB[1] ~= nil and _ts(cB[1]) or nil,
								arg2 = cB and cB[2] ~= nil and _ts(cB[2]) or nil,
								argCount = cB and (cB.n or #cB) or 0,
								result = cD ~= nil and _ts(cD) or nil,
							}
							_tin(cE, cF)
							local cG = S.Remotes.MaxTrafficEntries or 250
							while #cE > cG do
								_trm(cE, 1)
							end
						end
						cl = function()
							if not bk then
								return nil
							end
							for _, cz in _ip({
								"Remotes",
								"Network",
								"Events",
								"BridgeNet",
								"BridgeNet2",
								"Packages",
								"Shared",
							}) do
								local cA = bk:FindFirstChild(cz)
								if cA then
									return cA
								end
							end
							return bk
						end
						local function cz()
							local cA = {}
							if type(bz.getgc) == "function" then
								local cB, cC = _pc(bz.getgc, _T)
								if cB and type(cC) == "table" then
									for _, cD in _ip(cC) do
										if type(cD) == "table" then
											local cE = _rg(cD, "Fire") or _rg(cD, "FireServer")
											local cF = _rg(cD, "_name") or _rg(cD, "Name") or _rg(cD, "_id")
											if type(cE) == "function" and type(cF) == "string" and cF ~= "" then
												cA[cF] = cD
												S.Remotes.Bridges[cF] = cD
											end
											local cG = _rg(cD, "Bridges")
												or _rg(cD, "_bridges")
												or _rg(cD, "ClientBridges")
											if type(cG) == "table" then
												for cH, cI in _pr(cG) do
													if type(cH) == "string" and type(cI) == "table" then
														cA[cH] = cI
														S.Remotes.Bridges[cH] = cI
													end
												end
											end
										end
									end
								end
							end
							return cA
						end
						local function cA()
							if S.Remotes.BridgeNetMod ~= nil then
								return S.Remotes.BridgeNetMod or nil
							end
							if bk then
								for _, cB in _ip({ "BridgeNet2", "BridgeNet", "Warp", "Red", "Net" }) do
									local cC = bk:FindFirstChild(cB, _T)
									if cC and cC:IsA("ModuleScript") then
										local cD = bY(cC)
										if type(cD) == "table" then
											S.Remotes.BridgeNetMod = cD
											return cD
										end
									end
								end
							end
							S.Remotes.BridgeNetMod = _F
							return nil
						end
						cn = function(cB)
							if type(cB) ~= "string" or cB == "" then
								return nil
							end
							if S.Remotes.Bridges[cB] then
								return S.Remotes.Bridges[cB]
							end
							local cC = cA()
							if type(cC) == "table" then
								local cD = cC.ClientBridge or cC.CreateBridge or cC.ReferenceBridge
								if type(cD) == "function" then
									local ok, cE = _pc(cD, cB)
									if ok and type(cE) == "table" then
										S.Remotes.Bridges[cB] = cE
										return cE
									end
								end
							end
							cz()
							if S.Remotes.Bridges[cB] then
								return S.Remotes.Bridges[cB]
							end
							local cD = cB:lower()
							for k, cE in _pr(S.Remotes.Bridges) do
								if type(k) == "string" and k:lower():find(cD, 1, _T) then
									return cE
								end
							end
							return nil
						end
						co = function(cB, ...)
							local cC = cn(cB)
							if not cC then
								return _F, "bridge_not_found"
							end
							local cD = table.pack(...)
							local cE = _rg(cC, "Fire") or _rg(cC, "FireServer") or _rg(cC, "Send")
							if type(cE) == "function" then
								local ok, cF = _pc(cE, cC, table.unpack(cD, 1, cD.n))
								cw("BridgeNet:Fire", cB, cD, ok, cF)
								return ok, cF
							end
							local cF = _rg(cC, "InvokeServerAsync") or _rg(cC, "Invoke")
							if type(cF) == "function" then
								local ok, cG = _pc(cF, cC, table.unpack(cD, 1, cD.n))
								cw("BridgeNet:Invoke", cB, cD, ok, ok and "ok" or cG)
								return ok, cG
							end
							return _F, "no_bridge_method"
						end
						local function cB(cC)
							if type(cC) ~= "string" or cC == "" then
								return nil
							end
							local cD = S.Remotes.Cache[cC]
							if _tf(cD) == "Instance" and cD.Parent then
								return cD
							end
							S.Remotes.Cache[cC] = nil
							if bk then
								local cE = cl()
								if cE then
									local d = cE:FindFirstChild(cC)
									if cv(d) then
										S.Remotes.Cache[cC] = d
										return d
									end
									local cF = cE:FindFirstChild(cC, _T)
									if cv(cF) then
										S.Remotes.Cache[cC] = cF
										return cF
									end
								end
								local cF = bk:FindFirstChild(cC, _T)
								if cv(cF) then
									S.Remotes.Cache[cC] = cF
									return cF
								end
							end
							local cE = b1()
							if cE then
								local cF = cE:FindFirstChild(cC, _T)
								if cv(cF) then
									S.Remotes.Cache[cC] = cF
									return cF
								end
							end
							return nil
						end
						cm = function(cC, cD)
							if type(cC) ~= "string" or cC == "" then
								return nil
							end
							local cE = cB(cC)
							if cE then
								return cE
							end
							local cF = cu[cC]
							if cF then
								for _, cG in _ip(cF) do
									local cH = cB(cG)
									if cH then
										S.Remotes.Cache[cC] = cH
										return cH
									end
								end
							end
							local cG = _tn(cD) or 0
							if cG > 0 then
								local cH = bD() + cG
								while bD() < cH and not S.Unloaded do
									_tkw(0.2)
									cE = cB(cC)
									if cE then
										return cE
									end
									if cF then
										for _, cI in _ip(cF) do
											local cJ = cB(cI)
											if cJ then
												S.Remotes.Cache[cC] = cJ
												return cJ
											end
										end
									end
								end
							end
							return nil
						end
						cp = function()
							local cC = {}
							if bk then
								for _, cD in _ip(bk:GetDescendants()) do
									if cv(cD) then
										S.Remotes.Cache[cD.Name] = cD
										cC[cD.Name] =
											{ name = cD.Name, className = cD.ClassName, path = b0(cD), instance = cD }
									end
								end
							end
							local cD = b1()
							if cD then
								for _, cE in _ip(cD:GetDescendants()) do
									if cv(cE) then
										S.Remotes.Cache[cE.Name] = cE
										cC[cE.Name] =
											{ name = cE.Name, className = cE.ClassName, path = b0(cE), instance = cE }
									end
								end
							end
							local cE = cz()
							for cF, cG in _pr(cE) do
								cC["Bridge:" .. cF] =
									{ name = cF, className = "BridgeNet", path = "GC://" .. cF, bridge = cG }
							end
							S.Remotes.Catalog = cC
							return cC
						end
						if bk and not S.Remotes.FolderWatcher then
							S.Remotes.FolderWatcher = bk.DescendantRemoving:Connect(function(cC)
								if cv(cC) and S.Remotes.Cache[cC.Name] == cC then
									S.Remotes.Cache[cC.Name] = nil
								end
							end)
							a3.Mod01_RemoteCacheWatch = S.Remotes.FolderWatcher
						end
						local function cC(cD, a1, a2)
							return _ts(cD) .. "|" .. _ts(a1) .. "|" .. _ts(a2)
						end
						cq = function(cD, cE, ...)
							local cF = ct[cD]
							local cd = _tn(cE)
							if cd == nil and cF then
								cd = cF.defaultCooldown or 0
							end
							cd = cd or 0
							local cG = table.pack(...)
							local cH = cC(cD, cG[1], cG[2])
							local cI = bD()
							if cd > 0 then
								local cJ = S.Remotes.LastSent[cH] or 0
								if cI - cJ < cd then
									return _F, "throttled"
								end
							end
							local cJ = cm(cD)
							if not cJ then
								local cK, cL = co(cD, table.unpack(cG, 1, cG.n))
								if cK then
									S.Remotes.LastSent[cH] = cI
									return _T, cL
								end
								cw("FireServer:Missing", cD, cG, _F, "remote_not_found")
								return _F, "remote_not_found"
							end
							S.Remotes.LastSent[cH] = cI
							local ok, cK = _pc(function()
								if cJ:IsA("RemoteEvent") or cJ:IsA("UnreliableRemoteEvent") then
									cJ:FireServer(table.unpack(cG, 1, cG.n))
								elseif cJ:IsA("RemoteFunction") then
									cJ:InvokeServer(table.unpack(cG, 1, cG.n))
								end
							end)
							cw("FireServer", cJ.Name, cG, ok, cK)
							return ok, cK
						end
						cr = function(cD, ...)
							local cE = table.pack(...)
							local cF = cm(cD)
							if not cF then
								local cG, cH = co(cD, table.unpack(cE, 1, cE.n))
								if cG then
									return _T, cH
								end
								cw("InvokeServer:Missing", cD, cE, _F, "remote_not_found")
								return _F, "remote_not_found"
							end
							local ok, cG = _pc(function()
								if cF:IsA("RemoteFunction") then
									return cF:InvokeServer(table.unpack(cE, 1, cE.n))
								elseif cF:IsA("RemoteEvent") or cF:IsA("UnreliableRemoteEvent") then
									cF:FireServer(table.unpack(cE, 1, cE.n))
									return _T
								end
								return nil
							end)
							cw("InvokeServer", cF.Name, cE, ok, ok and "ok" or cG)
							return ok, cG
						end
						cs = function(cD, cE, cF)
							if type(cD) ~= "string" or type(cF) ~= "function" then
								return nil
							end
							local cG = _ts(cE or ("RemoteListen_" .. cD))
							bJ(cG)
							local cH = cm(cD, 1.5)
							if not cH or not (cH:IsA("RemoteEvent") or cH:IsA("UnreliableRemoteEvent")) then
								return nil
							end
							local cI = cH.OnClientEvent:Connect(function(...)
								S.Remotes.LastReplies[cD] = { at = bD(), args = table.pack(...) }
								be("Listen_" .. cD, cF, ...)
							end)
							by.RemoteListeners[cG] = cI
							bI(cG, cI)
							return cI
						end
						bw.Signatures = ct
						bw.Aliases = cu
						bw.GetRemotesRoot = cl
						bw.Resolve = cm
						bw.ResolveBridge = cn
						bw.FireBridge = co
						bw.ScanAllRemotes = cp
						bw.Send = cq
						bw.Invoke = cr
						bw.Listen = cs
						bw.PushTraffic = cw
						bw.GetLastReply = function(cD)
							return S.Remotes.LastReplies[cD]
						end
						bw.GetTrafficLog = function()
							return S.Remotes.TrafficLog
						end
						bw.FireWeapon = function(cD, cE, cF)
							local cG = b3()
							local cH = _tf(cD) == "Vector3" and cD or (cG and cG.Position or _V3.zero)
							local cI = _tf(cE) == "Vector3" and cE or (cG and cG.CFrame.LookVector or _vn(0, 0, -1))
							local cJ = b1()
							local cK = cJ and cJ:FindFirstChildOfClass("Tool")
							local cL = cF or (cK and cK.Name) or nil
							if cK then
								local cM = cK:FindFirstChildWhichIsA("RemoteEvent", _T)
								if cM then
									local cN, cO = _pc(function()
										cM:FireServer(cH, cI, cL)
									end)
									cw("ToolRemote:Fire", cM.Name, table.pack(cH, cI, cL), cN, cO)
									if cN then
										return _T
									end
								end
							end
							return cq("FireWeapon", 0.05, cH, cI, cL)
						end
						bw.ReloadWeapon = function(cD)
							local cE = b1()
							local cF = cE and cE:FindFirstChildOfClass("Tool")
							local cG = cD or (cF and cF.Name) or nil
							return cq("ReloadWeapon", 0.25, cG)
						end
						bw.MeleeAction = function(cD)
							local cE = b1()
							local cF = cE and cE:FindFirstChildOfClass("Tool")
							if cF and cF:IsA("Tool") then
								_pc(function()
									cF:Activate()
								end)
							end
							return cq("MeleeSwing", 0.12, _tn(cD) or 1)
						end
						bw.MineOre = function(cD)
							local cE = b1()
							local cF = cE and cE:FindFirstChildOfClass("Tool")
							if cF and cF:IsA("Tool") then
								_pc(function()
									cF:Activate()
								end)
							end
							if cD then
								if cm("MineOre") then
									return cq("MineOre", 0.15, cD)
								end
								return cq("HitOre", 0.15, cD)
							end
							return _F, "no_ore_target"
						end
						bw.ChopTree = function(cD)
							local cE = b1()
							local cF = cE and cE:FindFirstChildOfClass("Tool")
							if cF and cF:IsA("Tool") then
								_pc(function()
									cF:Activate()
								end)
							end
							if cD and cm("ChopTree") then
								return cq("ChopTree", 0.15, cD)
							end
							return cF ~= nil
						end
						bw.FishingAction = function(cD, cE)
							if cD == "Cast" then
								return cq("CastRod", 0.25, cE)
							elseif cD == "Reel" then
								return cq("ReelRod", 0.15, cE ~= _F)
							elseif cD == "Catch" then
								return cq("FishCatch", 0.2, cE)
							end
							return _F, "unknown_fish_action"
						end
						bw.UseArrowShard = function()
							local cD = b1()
							local cE = b2()
							local bp = b5()
							if not cD or not cE then
								return _F, "no_character"
							end
							local cF = cD:FindFirstChild(bu.Catalog.ARROW_SHARD_NAME)
							if not cF and bp then
								cF = bp:FindFirstChild(bu.Catalog.ARROW_SHARD_NAME)
							end
							if not cF or not cF:IsA("Tool") then
								return _F, "no_arrow_shard"
							end
							if cF.Parent ~= cD then
								_pc(function()
									cE:EquipTool(cF)
								end)
								_tkw(0.1)
							end
							if cF.Parent == cD then
								_pc(function()
									cF:Activate()
								end)
								cq("UseArrowShard", 0.5, cF)
								return _T
							end
							return _F, "equip_failed"
						end
						bw.PurchasePadAction = function(cD)
							local cE = _tf(cD) == "Instance" and cD or a8[cD]
							if cE then
								if bL(cE, _T) or bM(cE, 0) then
									return _T
								end
								local cF = b3()
								local cG = cE:IsA("BasePart") and cE or cE:FindFirstChildWhichIsA("BasePart", _T)
								if cF and cG and bN(cF, cG) then
									return _T
								end
							end
							return cq("PurchasePad", 0.25, cD)
						end
						bw.InventoryAction = function(cD, cE, cF)
							if cD == "Buy" then
								return cq("BuyItem", 0.25, cE, _tn(cF) or 1)
							elseif cD == "Sell" then
								return cq("SellItem", 0.25, cE, _tn(cF) or 1)
							elseif cD == "Equip" then
								return cq("EquipItem", 0.15, cE)
							elseif cD == "Drop" then
								return cq("DropItem", 0.2, cE, _tn(cF) or 1)
							end
							return _F, "unknown_inventory_action"
						end
						bw.QuestAction = function(cD, cE, cF)
							if cD == "Accept" then
								return cq("AcceptQuest", 0.5, cE, cF)
							elseif cD == "TurnIn" then
								return cq("TurnInQuest", 0.5, cE, cF)
							end
							return _F, "unknown_quest_action"
						end
						bw.NPCInteract = function(cD, cE)
							if _tf(cD) == "Instance" then
								if bL(cD, _T) or bM(cD, 0) then
									return _T
								end
								local cF = cD:GetAttribute("npcId") or cD:GetAttribute("NpcId") or cD.Name
								return cq("InteractNPC", 0.25, cF, cE)
							end
							return cq("InteractNPC", 0.25, cD, cE)
						end
						bw.HorseAction = function(cD, cE)
							return cq("HorseRemote", 0.35, cD, cE)
						end
					end
					local ct
					local cu
					local cv
					local cw
					local cz
					local cA
					local cB
					local cC
					local cD
					local cE
					local cF
					local cG
					local cH
					local cI
					local cJ
					do
						local cK = bC("ScriptContext")
						local cL = bC("GuiService")
						local cM = bC("CoreGui")
						local cN = { PlayerHitShakeRemote = _T, ScreenShakeRemote = _T }
						local cO = { FallDamage = _T, FallDamageRemote = _T, TakeFallDamage = _T }
						local cP = {
							Recoil = _T,
							RecoilX = _T,
							RecoilY = _T,
							RecoilZ = _T,
							RecoilUp = _T,
							RecoilSide = _T,
							RecoilKick = _T,
							Kickback = _T,
							CameraKick = _T,
							CameraRecoil = _T,
							GunKick = _T,
							RecoilMultiplier = _T,
							RecoilMult = _T,
							Spread = _T,
							HipSpread = _T,
							AimSpread = _T,
							Shake = _T,
							ScreenShake = _T,
						}
						local function cQ()
							local cR = bD()
							if cR - (by.LastKickNotifyAt or 0) >= 2.5 then
								by.LastKickNotifyAt = cR
								bK("Blocked a client kick attempt")
								bE("Anti Kick", "Blocked a kick", 3, "Info")
							end
						end
						local function cR()
							if not a0.AutoRejoinOnKick or S.Unloaded then
								return
							end
							local cS = bD()
							if cS - (by.LastRejoinAttemptAt or 0) < 4 then
								return
							end
							by.LastRejoinAttemptAt = cS
							bK("Auto Rejoin triggered on kick event")
							_tks(function()
								_tkw(0.25)
								if bo and bt then
									local ok = _pc(function()
										bo:TeleportToPlaceInstance(game.PlaceId, game.JobId, bt)
									end)
									if not ok then
										_pc(function()
											bo:Teleport(game.PlaceId, bt)
										end)
									end
								end
							end)
						end
						ct = function()
							if by.Installed.NamecallFramework then
								return _T
							end
							if
								type(bz.hookmetamethod) == "function"
								and type(bz.newcclosure) == "function"
								and type(bz.getnamecallmethod) == "function"
							then
								local ok = _pc(function()
									local cS
									cS = bz.hookmetamethod(
										game,
										"__namecall",
										bz.newcclosure(function(self, ...)
											local cT = bz.getnamecallmethod()
											local cU = type(bz.checkcaller) == "function" and bz.checkcaller()
											if not cU then
												if
													(a0.AntiKick or a5.AntiKickActive)
													and self == bt
													and (cT == "Kick" or cT == "kick")
												then
													task.defer(cQ)
													if a0.AutoRejoinOnKick then
														task.defer(cR)
													end
													return nil
												end
												if
													_tf(self) == "Instance"
													and (
														cT == "FireServer"
														or cT == "FireClient"
														or cT == "InvokeServer"
													)
												then
													local cV = self.Name
													if
														(a0.DisableScreenShake or a5.AntiShakeActive or a0.BWNoRecoil)
														and cN[cV]
													then
														return nil
													end
													if a0.NoFallDamage and cO[cV] then
														return nil
													end
													if a0.RemoteSpyEnabled then
														local cW = table.pack(...)
														bw.PushTraffic("Hook:" .. _ts(cT), cV, cW, _T, nil)
													end
												end
											end
											return cS(self, ...)
										end)
									)
									by.Originals.GameNamecall = cS
									if not a5.OldNamecall then
										a5.OldNamecall = cS
									end
								end)
								if ok then
									by.Installed.NamecallFramework = _T
									return _T
								end
							elseif
								type(bz.getrawmetatable) == "function"
								and type(bz.setreadonly) == "function"
								and type(bz.newcclosure) == "function"
								and type(bz.getnamecallmethod) == "function"
							then
								local ok = _pc(function()
									local mt = bz.getrawmetatable(game)
									if type(mt) == "table" and type(mt.__namecall) == "function" then
										local cS = mt.__namecall
										local cT = type(bz.isreadonly) == "function" and bz.isreadonly(mt)
										bz.setreadonly(mt, _F)
										mt.__namecall = bz.newcclosure(function(self, ...)
											local cU = bz.getnamecallmethod()
											local cV = type(bz.checkcaller) == "function" and bz.checkcaller()
											if not cV then
												if
													(a0.AntiKick or a5.AntiKickActive)
													and self == bt
													and (cU == "Kick" or cU == "kick")
												then
													task.defer(cQ)
													return nil
												end
												if
													_tf(self) == "Instance" and (
														cU == "FireServer" or cU == "FireClient"
													)
												then
													if
														(a0.DisableScreenShake or a5.AntiShakeActive or a0.BWNoRecoil)
														and cN[self.Name]
													then
														return nil
													end
													if a0.NoFallDamage and cO[self.Name] then
														return nil
													end
												end
											end
											return cS(self, ...)
										end)
										if cT ~= _F then
											bz.setreadonly(mt, _T)
										end
										by.Originals.RawMetatable = mt
										by.Originals.RawNamecall = cS
									end
								end)
								if ok then
									by.Installed.NamecallFramework = _T
									return _T
								end
							end
							return _F
						end
						cu = function()
							a0.AntiKick = _T
							a5.AntiKickActive = _T
							ct()
							if by.Installed.AntiKick then
								return _T
							end
							if cK then
								_pc(function()
									bP(cK.Error, "ScriptContext_Error")
								end)
							end
							if cL then
								_pc(function()
									bP(cL.ErrorMessageChanged, "GuiService_ErrorMessage")
								end)
							end
							if bt and type(bz.hookfunction) == "function" and type(bz.newcclosure) == "function" then
								_pc(function()
									local cS = bt.Kick
									if type(cS) == "function" and not by.Originals.LocalPlayerKick then
										local cT
										cT = bz.hookfunction(
											cS,
											bz.newcclosure(function(self, ...)
												local cU = type(bz.checkcaller) == "function" and bz.checkcaller()
												if (a0.AntiKick or a5.AntiKickActive) and self == bt and not cU then
													task.defer(cQ)
													if a0.AutoRejoinOnKick then
														task.defer(cR)
													end
													return nil
												end
												return cT(self, ...)
											end)
										)
										by.Originals.LocalPlayerKick = cT
									end
								end)
							end
							if cL and not by.ModuleConns.KickPromptErrorWatch then
								bI(
									"KickPromptErrorWatch",
									cL.ErrorMessageChanged:Connect(function(cS)
										if a0.AutoRejoinOnKick and type(cS) == "string" and cS ~= "" then
											cR()
										end
									end)
								)
							end
							if cM and not by.ModuleConns.KickPromptGuiWatch then
								local cS = cM:FindFirstChild("RobloxPromptGui")
								if cS then
									bI(
										"KickPromptGuiWatch",
										cS.DescendantAdded:Connect(function(cT)
											if
												a0.AutoRejoinOnKick and (
													cT.Name == "ErrorPrompt" or cT.Name == "MessageArea"
												)
											then
												cR()
											end
										end)
									)
								end
							end
							by.Installed.AntiKick = _T
							bK("AntiKick protection suite installed")
							return _T
						end
						cv = function()
							bQ("ScriptContext_Error")
							bQ("GuiService_ErrorMessage")
							bJ("KickPromptErrorWatch")
							bJ("KickPromptGuiWatch")
							if bt and type(bz.hookfunction) == "function" and by.Originals.LocalPlayerKick then
								_pc(function()
									bz.hookfunction(bt.Kick, by.Originals.LocalPlayerKick)
								end)
								by.Originals.LocalPlayerKick = nil
							end
							by.Installed.AntiKick = _F
						end
						local function cS(cT)
							if type(cT) ~= "table" then
								return 0
							end
							local cU = 0
							for cV, cW in _pr(cT) do
								if type(cV) == "string" and cP[cV] then
									local cX = by.SavedRecoilProps[cT]
									if not cX then
										cX = {}
										by.SavedRecoilProps[cT] = cX
									end
									if cX[cV] == nil then
										cX[cV] = cW
									end
									if type(cW) == "number" then
										_rs(cT, cV, 0)
										cU += 1
									elseif _tf(cW) == "Vector2" then
										_rs(cT, cV, _V2.zero)
										cU += 1
									elseif _tf(cW) == "Vector3" then
										_rs(cT, cV, _V3.zero)
										cU += 1
									elseif type(cW) == "table" then
										for cY, cZ in _pr(cW) do
											if type(cZ) == "number" then
												if cX[cV .. "." .. _ts(cY)] == nil then
													cX[cV .. "." .. _ts(cY)] = cZ
												end
												_rs(cW, cY, 0)
												cU += 1
											end
										end
									end
								end
							end
							return cU
						end
						cw = function(cT)
							a0.BWNoRecoil = cT == _T
							if cT then
								ct()
								local cU = 0
								if type(bz.getgc) == "function" then
									local cV, cW = _pc(bz.getgc, _T)
									if cV and type(cW) == "table" then
										for _, cX in _ip(cW) do
											if type(cX) == "table" then
												local cY = _rg(cX, "Recoil") ~= nil
													or _rg(cX, "RecoilX") ~= nil
													or _rg(cX, "RecoilY") ~= nil
													or _rg(cX, "Kickback") ~= nil
													or _rg(cX, "CameraKick") ~= nil
												if cY then
													cU += cS(cX)
												end
											end
										end
									end
								end
								if bk then
									for _, cV in _ip(bk:GetDescendants()) do
										if cV:IsA("ModuleScript") then
											local cW = cV.Name:lower()
											if
												cW:find("gun", 1, _T)
												or cW:find("weapon", 1, _T)
												or cW:find("revolver", 1, _T)
												or cW:find("rifle", 1, _T)
												or cW:find("shotgun", 1, _T)
												or cW:find("stats", 1, _T)
												or cW:find("config", 1, _T)
											then
												local cX = bY(cV)
												if type(cX) == "table" then
													cU += cS(cX)
													for _, cY in _pr(cX) do
														if type(cY) == "table" then
															cU += cS(cY)
														end
													end
												end
											end
										end
									end
								end
								local cV = b1()
								if cV then
									for _, cW in _ip(cV:GetChildren()) do
										if cW:IsA("Tool") then
											for cX, cY in _pr(cW:GetAttributes()) do
												if cP[cX] and type(cY) == "number" then
													cW:SetAttribute(cX, 0)
													cU += 1
												end
											end
										end
									end
								end
								bK("BWNoRecoil applied (patched fields: " .. _ts(cU) .. ")")
							else
								for cU, cV in _pr(by.SavedRecoilProps) do
									if type(cU) == "table" and type(cV) == "table" then
										for cW, cX in _pr(cV) do
											if not _ts(cW):find(".", 1, _T) then
												_pc(rawset, cU, cW, cX)
											end
										end
									end
									by.SavedRecoilProps[cU] = nil
								end
							end
						end
						cz = function()
							if not (a0.InfStamina or a0.NoSanityDrain) then
								return
							end
							local cT = b1()
							if a0.InfStamina then
								if bt then
									local cU = _tn(bt:GetAttribute("MaxStamina")) or 100
									if bt:GetAttribute("Stamina") ~= nil then
										bt:SetAttribute("Stamina", cU)
									end
								end
								if cT then
									local cU = _tn(cT:GetAttribute("MaxStamina")) or 100
									if cT:GetAttribute("Stamina") ~= nil then
										cT:SetAttribute("Stamina", cU)
									end
									for _, cV in _ip(cT:GetDescendants()) do
										if cV:IsA("NumberValue") or cV:IsA("IntValue") then
											local cW = cV.Name:lower()
											if cW == "stamina" or cW == "energy" then
												local cX = cV.Parent and cV.Parent:FindFirstChild("Max" .. cV.Name)
												local cY = (cX and cX:IsA("ValueBase") and _tn(cX.Value)) or 100
												if cV.Value < cY then
													cV.Value = cY
												end
											end
										end
									end
								end
							end
							if a0.NoSanityDrain then
								if bt then
									local cU = _tn(bt:GetAttribute("MaxSanity")) or 100
									if bt:GetAttribute("Sanity") ~= nil then
										bt:SetAttribute("Sanity", cU)
									end
								end
								if cT then
									local cU = _tn(cT:GetAttribute("MaxSanity")) or 100
									if cT:GetAttribute("Sanity") ~= nil then
										cT:SetAttribute("Sanity", cU)
									end
									for _, cV in _ip(cT:GetDescendants()) do
										if cV:IsA("NumberValue") or cV:IsA("IntValue") then
											local cW = cV.Name:lower()
											if cW == "sanity" then
												local cX = cV.Parent and cV.Parent:FindFirstChild("MaxSanity")
												local cY = (cX and cX:IsA("ValueBase") and _tn(cX.Value)) or 100
												if cV.Value < cY then
													cV.Value = cY
												end
											end
										end
									end
								end
							end
						end
						local function cT(fn, cU, cV)
							if type(fn) ~= "function" or cU > 3 or cV[fn] then
								return nil, nil
							end
							cV[fn] = _T
							if type(bz.islclosure) == "function" and not bz.islclosure(fn) then
								return nil, nil
							end
							local cW = _F
							if type(bz.getconstants) == "function" then
								local cX, cY = _pc(bz.getconstants, fn)
								if cX and type(cY) == "table" then
									for _, c in _pr(cY) do
										if
											c == "FallDamage"
											or c == "FallDamageRemote"
											or c == "TakeFallDamage"
											or c == "Freefall"
										then
											cW = _T
											break
										end
									end
								end
							end
							if type(bz.getupvalues) == "function" then
								local cX, cY = _pc(bz.getupvalues, fn)
								if cX and type(cY) == "table" then
									if cW then
										for cZ, uv in _pr(cY) do
											if type(uv) == "number" then
												return fn, cZ
											end
										end
									end
									for _, uv in _pr(cY) do
										if type(uv) == "function" then
											local f, s = cT(uv, cU + 1, cV)
											if f then
												return f, s
											end
										end
									end
								end
							end
							return nil, nil
						end
						cA = function(cU)
							local nf = by.NoFall
							local cV = bD()
							if not cU and nf.inner and nf.slot and (cV - (nf.lastScanAt or 0) < 5) then
								return nf.inner, nf.slot
							end
							nf.lastScanAt = cV
							nf.scanned = _T
							local cW = {}
							if type(bz.getconnections) == "function" and bl then
								_pc(function()
									for _, cX in _ip(bz.getconnections(bl.Heartbeat)) do
										if cX and type(cX.Function) == "function" then
											local f, s = cT(cX.Function, 1, cW)
											if f and s then
												nf.inner = f
												nf.slot = s
												return
											end
										end
									end
								end)
							end
							if not (nf.inner and nf.slot) and type(bz.getgc) == "function" then
								_pc(function()
									for _, cX in _ip(bz.getgc(_F)) do
										if type(cX) == "function" and not cW[cX] then
											local f, s = cT(cX, 1, cW)
											if f and s then
												nf.inner = f
												nf.slot = s
												return
											end
										end
									end
								end)
							end
							return nf.inner, nf.slot
						end
						cB = function(cU)
							local nf = by.NoFall
							local y = _tn(cU)
							if not y then
								local cV = b3()
								if cV then
									y = cV.Position.Y
								end
							end
							if not y then
								return _F
							end
							if not (nf.inner and nf.slot) then
								cA(_F)
							end
							if nf.inner and nf.slot and type(bz.setupvalue) == "function" then
								local ok = _pc(bz.setupvalue, nf.inner, nf.slot, y)
								if ok then
									nf.lastY = y
									return _T
								end
								nf.inner = nil
								nf.slot = nil
							end
							return _F
						end
						cC = function(cU)
							a0.NoFallDamage = cU == _T
							if cU then
								ct()
								cA(_T)
								cB()
							end
						end
						cD = function(cU)
							a0.AutoPlayMenu = cU == _T
							bJ("AutoPlayMenuWatch")
							if not cU then
								return
							end
							local function cV()
								local pg = b4()
								if not pg then
									return _F
								end
								local cW = pg:FindFirstChild("MainMenu")
								local cX = cW and cW:FindFirstChild("ButtonContainer")
								local cY = cX and cX:FindFirstChild("PlayButton")
								if not cY then
									return _F
								end
								return bO(cY.MouseButton1Click) or bO(cY.Activated)
							end
							_pc(cV)
							local pg = b4()
							if pg then
								bI(
									"AutoPlayMenuWatch",
									pg.ChildAdded:Connect(function(cW)
										if a0.AutoPlayMenu and not S.Unloaded and cW and cW.Name == "MainMenu" then
											_tkd(0.15, function()
												if a0.AutoPlayMenu and not S.Unloaded then
													_pc(cV)
												end
											end)
										end
									end)
								)
							end
						end
						cE = function(cU)
							a0.BWAutoDeleteLeaderboard = cU == _T
							bJ("DeleteLeaderboardWatch")
							if not cU then
								return
							end
							local function cV()
								local pg = b4()
								if not pg then
									return
								end
								local cW = pg:FindFirstChild("CustomLeaderboard")
								if cW then
									local cX = cW:FindFirstChild("LeaderboardFrame")
									if cX then
										_pc(function()
											cX:Destroy()
										end)
									end
								end
							end
							cV()
							local pg = b4()
							if pg then
								bI(
									"DeleteLeaderboardWatch",
									pg.ChildAdded:Connect(function(cW)
										if
											a0.BWAutoDeleteLeaderboard
											and not S.Unloaded
											and cW
											and cW.Name == "CustomLeaderboard"
										then
											_tkw()
											cV()
										end
									end)
								)
							end
						end
						cF = function(cU)
							if not a0.AnimSpeedEnabled then
								return
							end
							local cV = b1()
							local cW = cV and cV:FindFirstChildOfClass("Humanoid")
							local cX = cW and cW:FindFirstChildOfClass("Animator")
							if not cX then
								return
							end
							local cY = _mc(_tn(cU or a0.AnimSpeedValue) or 1, 0.1, 10)
							for _, cZ in _ip(cX:GetPlayingAnimationTracks()) do
								_pc(function()
									cZ:AdjustSpeed(cY)
								end)
							end
						end
						cG = function(cU)
							a0.SpinEnabled = cU == _T
							if not cU then
								return
							end
							local cV = b3()
							if cV then
								local cW = _mr(_tn(a0.SpinDegreesPerStep) or 40)
								cV.CFrame = cV.CFrame * _ca(0, cW, 0)
							end
						end
						cH = function(cU)
							a0.BWDeleteRain = cU == _T
							bJ("RainMistWatch")
							if cU then
								local cV = bu.Catalog.RAIN_CONTAINER_NAME
								for _, cW in _ip(workspace:GetDescendants()) do
									if cW:IsA("ParticleEmitter") and cW.Parent and cW.Parent.Name == cV then
										_pc(function()
											cW.Enabled = _F
										end)
									end
								end
								bI(
									"RainMistWatch",
									workspace.DescendantAdded:Connect(function(cW)
										if
											a0.BWDeleteRain
											and not S.Unloaded
											and cW:IsA("ParticleEmitter")
											and cW.Parent
											and cW.Parent.Name == cV
										then
											_pc(function()
												cW.Enabled = _F
											end)
										end
									end)
								)
							end
						end
						local function cU(cV)
							if not cV or not cV:IsA("BasePart") then
								return _F
							end
							local cW = cV.Name:lower()
							return cW:find("kill", 1, _T) ~= nil
								or cW:find("lava", 1, _T) ~= nil
								or cW:find("hazard", 1, _T) ~= nil
								or cW:find("void", 1, _T) ~= nil
								or cW:find("spike", 1, _T) ~= nil
						end
						cI = function(cV)
							a0.NoKillbricks = cV == _T
							bJ("NoKillbricksWatch")
							if cV then
								local function cW(p)
									if by.ModifiedParts[p] == nil then
										by.ModifiedParts[p] = p.CanTouch
									end
									_pc(function()
										p.CanTouch = _F
									end)
									bP(p.Touched, "Killbricks_Touched")
								end
								for _, cX in _ip(workspace:GetDescendants()) do
									if cU(cX) then
										cW(cX)
									end
								end
								bI(
									"NoKillbricksWatch",
									workspace.DescendantAdded:Connect(function(cX)
										if a0.NoKillbricks and not S.Unloaded and cU(cX) then
											cW(cX)
										end
									end)
								)
							else
								for cW, cX in _pr(by.ModifiedParts) do
									if _tf(cW) == "Instance" and cW.Parent then
										_pc(function()
											cW.CanTouch = cX
										end)
									end
									by.ModifiedParts[cW] = nil
								end
								bQ("Killbricks_Touched")
							end
						end
						cJ = function()
							if not a0.AttachTargetEnabled then
								return
							end
							local cV = b3()
							if not cV then
								return
							end
							local cW = a0.AttachTargetMode or "Selected"
							local cX = nil
							if cW == "Nearest" then
								local cY = math.huge
								for _, cZ in _ip(bj:GetPlayers()) do
									if cZ ~= bt and not a7[cZ.Name:lower()] then
										local c0 = b3(cZ)
										local c3 = b2(cZ)
										if c0 and c3 and c3.Health > 0 then
											local d = (c0.Position - cV.Position).Magnitude
											if d < cY then
												cY = d
												cX = cZ
											end
										end
									end
								end
							else
								local cY = _ts(a0.ESPTargetPlayer or "")
								if cY ~= "" then
									cX = bj:FindFirstChild(cY)
								end
							end
							if cX then
								local cY = b3(cX)
								local cZ = b2(cX)
								if cY and cZ and cZ.Health > 0 then
									cV.CFrame = cY.CFrame * _cf(0, 0, 3)
									cV.AssemblyLinearVelocity = _V3.zero
								end
							end
						end
						local function cV(cW)
							if not cW then
								return
							end
							S.Movement.CachedChar = nil
							S.Movement.CachedParts = {}
							S.Movement.SavedCanCollide = {}
							local cX = cW:WaitForChild("Humanoid", 8)
							if cX then
								cX.Died:Connect(function()
									local r = cW:FindFirstChild("HumanoidRootPart")
									if r then
										by.LastDeathCFrame = r.CFrame
										a0.LastDeathCFrame = r.CFrame
									end
								end)
							end
							_tkd(0.6, function()
								if S.Unloaded then
									return
								end
								if a0.BWNoRecoil then
									cw(_T)
								end
								if a0.NoFallDamage then
									cA(_T)
									cB()
								end
								if a0.BWAutoDeleteLeaderboard then
									cE(_T)
								end
							end)
						end
						if bt then
							if bt.Character then
								_tks(cV, bt.Character)
							end
							bI("CharacterLifecycle", bt.CharacterAdded:Connect(cV))
						end
						bu.InstallNamecallFrameworkHook = ct
						bu.InstallAntiKickAll = cu
						bu.UninstallAntiKickAll = cv
						bu.ApplyNoRecoil = cw
						bu.ApplyStaminaAndSanityBypass = cz
						bu.ScanNoFallClosure = cA
						bu.SyncNoFall = cB
						bu.ApplyNoFall = cC
						bu.ApplyAutoPlayMenu = cD
						bu.ApplyDeleteLeaderboard = cE
						bu.ApplyAnimSpeed = cF
						bu.ApplySpin = cG
						bu.ApplyNoRainMist = cH
						bu.ApplyNoKillbricks = cI
						bu.ApplyAttachToTarget = cJ
					end
					local cK = {}
					local cL = {}
					local cM = {}
					do
						local function cN()
							if not S.Movement.RayParams then
								local rp = _RP.new()
								rp.FilterType = Enum.RaycastFilterType.Exclude
								rp.IgnoreWater = _T
								S.Movement.RayParams = rp
							end
							local cO = {}
							local cP = b1()
							if cP then
								_tin(cO, cP)
							end
							for _, cQ in _ip({ "Entities", "NPC", "NPCs", "Live", "Mobs", "Effects" }) do
								local f = workspace:FindFirstChild(cQ)
								if f then
									_tin(cO, f)
								end
							end
							S.Movement.RayParams.FilterDescendantsInstances = cO
							return S.Movement.RayParams
						end
						cK.RaycastGround = function(cO, cP)
							local cQ = _tf(cO) == "CFrame" and cO.Position or cO
							if _tf(cQ) ~= "Vector3" then
								return nil
							end
							local rp = cN()
							local cR = _ma(_tn(cP) or 140)
							local cS = workspace:Raycast(cQ + _vn(0, 4, 0), _vn(0, -(cR + 4), 0), rp)
							if cS then
								return cS.Position, cS.Normal, cS.Instance
							end
							return nil
						end
						cK.SnapToGround = function(cO, cP)
							local cf = b7(cO)
							if not cf then
								return nil
							end
							local cQ = cK.RaycastGround(cf.Position, 100)
							if cQ then
								local cR = cf - cf.Position
								return _cf(cQ + _vn(0, _tn(cP) or 3, 0)) * cR
							end
							return cf
						end
						cK.ZeroVelocity = function(cO)
							if _tf(cO) ~= "Instance" or not cO:IsA("BasePart") then
								return
							end
							_pc(function()
								cO.AssemblyLinearVelocity = _V3.zero
								cO.AssemblyAngularVelocity = _V3.zero
							end)
						end
						local function cO(cP)
							local cQ = {}
							local cR = {}
							if cP then
								for _, cS in _ip(cP:GetDescendants()) do
									if cS:IsA("BasePart") then
										_tin(cQ, cS)
										cR[cS] = cS.CanCollide
									end
								end
							end
							S.Movement.CachedChar = cP
							S.Movement.CachedParts = cQ
							S.Movement.SavedCanCollide = cR
						end
						cK.RestoreNoclipParts = function()
							for cP, cQ in _pr(S.Movement.SavedCanCollide) do
								if _tf(cP) == "Instance" and cP.Parent and cP:IsA("BasePart") then
									_pc(function()
										cP.CanCollide = cQ
									end)
								end
							end
							S.Movement.CachedChar = nil
							S.Movement.CachedParts = {}
							S.Movement.SavedCanCollide = {}
						end
						cK.StepNoclip = function()
							local cP = (a0.Noclip == _T)
								or (S.Movement.GlideActive == _T)
								or (S.Movement.NoclipActive == _T)
							local cQ = b1()
							if not cQ then
								if next(S.Movement.SavedCanCollide) ~= nil then
									cK.RestoreNoclipParts()
								end
								return
							end
							if cP then
								if S.Movement.CachedChar ~= cQ then
									cO(cQ)
								end
								for _, cR in _ip(S.Movement.CachedParts) do
									if _tf(cR) == "Instance" and cR.Parent and cR.CanCollide then
										cR.CanCollide = _F
									end
								end
							elseif S.Movement.CachedChar ~= nil then
								cK.RestoreNoclipParts()
							end
						end
						cK.SafeTeleport = function(cP, cQ, cR)
							local cS = b7(cP)
							if not cS then
								return _F, "invalid_target"
							end
							if cQ and cQ ~= 0 then
								cS = cS + _vn(0, cQ, 0)
							end
							local cT = _ts(cR or a0.TPMethod or "CFrame")
							local cU = b1()
							local cV = b3()
							if not cU or not cV then
								return _F, "no_character"
							end
							if cT == "Horse" or cT == "Fish + Horse" then
								local cW, cX = b8(cU)
								if cW and b9() then
									local cY = cS
									cB(cY.Position.Y)
									_pc(function()
										cW:PivotTo(cY)
									end)
									if cX and cX:IsA("BasePart") then
										cK.ZeroVelocity(cX)
									end
									cK.ZeroVelocity(cV)
									return _T, "horse_teleported"
								elseif cT == "Horse" then
									bE("Teleport", "Must Be On Horse", 3, "Error")
									return _F, "must_be_on_horse"
								end
							end
							if cT == "Glide" then
								return cK.SafeGlide(cS, _tn(a0.GlideSpeed) or 110)
							end
							S.Movement.ActiveToken += 1
							cB(cS.Position.Y)
							cK.ZeroVelocity(cV)
							cV.CFrame = cS
							cK.ZeroVelocity(cV)
							cB(cS.Position.Y)
							return _T, "teleported"
						end
						cK.StopTween = function()
							S.Movement.ActiveToken += 1
							S.Movement.GlideActive = _F
							local cP = b3()
							if cP then
								cK.ZeroVelocity(cP)
							end
						end
						cK.SafeGlide = function(cP, cQ, cR)
							local cS = type(cR) == "table" and cR or {}
							local cT = b7(cP)
							if not cT then
								return _F, "invalid_target"
							end
							if cS.snapGround then
								cT = cK.SnapToGround(cT, cS.yOffset or 3) or cT
							elseif cS.yOffset then
								cT = cT + _vn(0, cS.yOffset, 0)
							end
							local cU = b1()
							local cV = b3()
							local cW = b2()
							if not cU or not cV or not cW or cW.Health <= 0 then
								return _F, "no_character"
							end
							local cX = _tn(cS.instantDist) or 20
							local cY = _tn(cS.stopDist) or 3.5
							local cZ = _mx(20, _tn(cQ) or _tn(a0.GlideSpeed) or 110)
							local c0 = cV.Position
							local c3 = (cT.Position - c0).Magnitude
							if c3 <= cX then
								return cK.SafeTeleport(cT, 0, "CFrame")
							end
							S.Movement.ActiveToken += 1
							local c4 = S.Movement.ActiveToken
							S.Movement.GlideActive = cS.noclip ~= _F
							local c5 = bD()
							local c6 = _mx(0.15, c3 / cZ)
							local c7 = _F
							while not S.Unloaded and S.Movement.ActiveToken == c4 do
								if type(cS.shouldAbort) == "function" and cS.shouldAbort() then
									break
								end
								local c8 = b3()
								local c9 = b2()
								if not c8 or not c9 or c9.Health <= 0 then
									break
								end
								if cS.trackTarget and _tf(cP) == "Instance" and cP.Parent then
									local c_ = b7(cP)
									if c_ then
										cT = cS.yOffset and (c_ + _vn(0, cS.yOffset, 0)) or c_
									end
								end
								local c_ = _mn((bD() - c5) / c6, 1)
								local da = c0:Lerp(cT.Position, c_)
								local db = cT - cT.Position
								cB(da.Y)
								cK.ZeroVelocity(c8)
								c8.CFrame = _cf(da) * db
								cK.ZeroVelocity(c8)
								if c_ >= 1 or (cT.Position - c8.Position).Magnitude <= cY then
									c8.CFrame = cT
									cK.ZeroVelocity(c8)
									cB(cT.Position.Y)
									c7 = _T
									break
								end
								bl.Heartbeat:Wait()
							end
							if S.Movement.ActiveToken == c4 then
								S.Movement.GlideActive = _F
							end
							return c7, c7 and "arrived" or "aborted"
						end
						cK.FindNearestAlignPart = function(cP, cQ)
							local cR = cP or b3()
							if not cR then
								return nil
							end
							local cS = _tn(cQ) or 60
							local cT = nil
							for _, cU in _ip(workspace:GetChildren()) do
								if cU:IsA("BasePart") and cU:FindFirstChild("AlignPosition") then
									local d = (cU.Position - cR.Position).Magnitude
									if d < cS then
										cS = d
										cT = cU
									end
								end
							end
							return cT, cS
						end
						bI(
							"FrameworkNoclipStepped",
							bl.Stepped:Connect(function()
								if not S.Unloaded then
									cK.StepNoclip()
								end
							end)
						)
						cL.CastWithVirtualUser = function()
							local cP = workspace.CurrentCamera
							local cQ = cP and cP.CFrame or _cf()
							local ok = _pc(function()
								br:Button2Down(_v2(0, 0), cQ)
								_tkw(0.1)
								br:Button2Up(_v2(0, 0), cQ)
							end)
							return ok
						end
						cL.AutoCollectChests = function()
							if not a0.BWAutoCollectFishChest then
								return 0
							end
							local cP = bD()
							if cP - (by.LastChestCollectAt or 0) < 1.2 then
								return 0
							end
							local cQ = b3()
							if not cQ then
								return 0
							end
							by.LastChestCollectAt = cP
							local cR = 0
							local cS = _tn(a0.BWIKRange) or 20
							local cT = cb(cQ.Position, cS)
							for _, cU in _ip(cT) do
								local cV = cU.instance.Name:lower()
								if cV:find("fish", 1, _T) or cV:find("chest", 1, _T) then
									if bL(cU.instance, _T) or bM(cU.instance, 0) then
										cR += 1
									end
								end
							end
							return cR
						end
						cL.TryUseArrowShard = function()
							if not a0.BWUseArrowShard then
								return _F
							end
							local cP = bD()
							if cP - (by.LastArrowShardAt or 0) < 3.0 then
								return _F
							end
							local bp = b5()
							local cQ = b1()
							local cR = (cQ and cQ:FindFirstChild(bu.Catalog.ARROW_SHARD_NAME))
								or (bp and bp:FindFirstChild(bu.Catalog.ARROW_SHARD_NAME))
							if cR then
								by.LastArrowShardAt = cP
								return bw.UseArrowShard()
							end
							return _F
						end
						cM.GetRejoinSpotPath = function()
							return bu.Catalog.REJOIN_SPOT_FILE
						end
						cM.SaveRejoinSpot = function()
							local cP = b3()
							if not cP then
								return _F
							end
							if type(bz.writefile) ~= "function" or not bq then
								return _F
							end
							if type(bz.makefolder) == "function" then
								_pc(bz.makefolder, "KatalystHub")
							end
							local cQ = { place = game.PlaceId, at = os.time(), cf = { cP.CFrame:GetComponents() } }
							local cR, cS = _pc(bq.JSONEncode, bq, cQ)
							if not cR or type(cS) ~= "string" then
								return _F
							end
							return _pc(bz.writefile, cM.GetRejoinSpotPath(), cS)
						end
						cM.RestoreRejoinSpotIfPending = function()
							if S.Bridger.RejoinSpotRestored then
								return _F
							end
							S.Bridger.RejoinSpotRestored = _T
							if type(bz.isfile) ~= "function" or type(bz.readfile) ~= "function" or not bq then
								return _F
							end
							local cP = cM.GetRejoinSpotPath()
							local cQ, cR = _pc(bz.isfile, cP)
							if not cQ or not cR then
								return _F
							end
							local cS, cT = _pc(bz.readfile, cP)
							if not cS or type(cT) ~= "string" or cT == "" then
								return _F
							end
							local cU, cV = _pc(bq.JSONDecode, bq, cT)
							if not cU or type(cV) ~= "table" or type(cV.cf) ~= "table" or #cV.cf < 12 then
								return _F
							end
							if _tn(cV.place) ~= game.PlaceId then
								return _F
							end
							if type(cV.at) == "number" and (os.time() - cV.at) > 300 then
								if type(bz.delfile) == "function" then
									_pc(bz.delfile, cP)
								end
								return _F
							end
							if type(bz.delfile) == "function" then
								_pc(bz.delfile, cP)
							end
							local cW = _cf(table.unpack(cV.cf, 1, 12))
							_tks(function()
								local cX = bD()
								while (bD() - cX) < 12 and not S.Unloaded do
									local cY = b3()
									if cY then
										_tkw(0.35)
										cK.SafeTeleport(cW, 0, "CFrame")
										bE("Rejoin", "Restored saved spot", 3, "Success")
										break
									end
									_tkw(0.25)
								end
							end)
							return _T
						end
						cM.RejoinSameSpot = function()
							cM.SaveRejoinSpot()
							if
								type(bz.queue_on_teleport) == "function"
								and type(aW.LoaderScript) == "string"
								and aW.LoaderScript ~= ""
							then
								_pc(bz.queue_on_teleport, aW.LoaderScript)
							end
							bE("Server", "Rejoining this server", 3, "Info")
							local ok = _pc(function()
								bo:TeleportToPlaceInstance(game.PlaceId, game.JobId, bt)
							end)
							if not ok then
								_pc(function()
									bo:Teleport(game.PlaceId, bt)
								end)
							end
							return ok
						end
						cM.HopServer = function(cP)
							local cQ = _ts(cP or a0.HopTo or "Random")
							local cR = (cQ == "Smallest" or cQ == "Server Age") and "Asc" or "Desc"
							local cS = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								cR
							)
							local cT, cU = _pc(game.HttpGet, game, cS)
							if not cT or type(cU) ~= "string" then
								bE("Server Hop", "Failed to fetch public servers", 4, "Error")
								return _F
							end
							local cV, cW = _pc(bq.JSONDecode, bq, cU)
							if not cV or type(cW) ~= "table" or type(cW.data) ~= "table" then
								bE("Server Hop", "Invalid server directory payload", 4, "Error")
								return _F
							end
							local cX = {}
							for _, cY in _ip(cW.data) do
								if
									type(cY) == "table"
									and cY.id ~= game.JobId
									and (cY.playing or 0) < (cY.maxPlayers or 100)
								then
									_tin(cX, cY)
								end
							end
							if #cX == 0 then
								bE("Server Hop", "No other server found, rejoining", 3, "Info")
								return cM.RejoinSameSpot()
							end
							local cY = cX[1]
							if cQ == "Lowest Ping" then
								table.sort(cX, function(a, b)
									return (a.ping or 9999) < (b.ping or 9999)
								end)
								cY = cX[1]
							elseif cQ == "Smallest" then
								table.sort(cX, function(a, b)
									return (a.playing or 999) < (b.playing or 999)
								end)
								cY = cX[1]
							elseif cQ == "Fullest" then
								table.sort(cX, function(a, b)
									return (a.playing or 0) > (b.playing or 0)
								end)
								cY = cX[1]
							elseif cQ == "Random" then
								cY = cX[math.random(1, #cX)]
							end
							bE(
								"Server Hop",
								_sf("Hopping to a server with %d players", _tn(cY.playing) or 0),
								3,
								"Info"
							)
							return _pc(function()
								bo:TeleportToPlaceInstance(game.PlaceId, cY.id, bt)
							end)
						end
						cM.CopyServerLink = function()
							local cP = _sf(
								"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
								game.PlaceId,
								_ts(game.JobId)
							)
							if type(bz.setclipboard) == "function" then
								_pc(bz.setclipboard, cP)
								bE("Server", "Copied server link to clipboard", 3, "Success")
								return _T, cP
							end
							return _F, cP
						end
						bu.Movement = cK
						bu.Fishing = cL
						bu.Server = cM
					end
					do
						local cN = {}
						local function cO(cP, cQ)
							for cR, cS in _pr(cP) do
								if type(cS) == "table" then
									if cS.Highlight then
										_pc(function()
											cS.Highlight:Destroy()
										end)
									end
									if cS.Billboard then
										_pc(function()
											cS.Billboard:Destroy()
										end)
									end
								end
								cP[cR] = nil
							end
							if cQ then
								for _, cR in _ip(workspace:GetDescendants()) do
									if
										(cR:IsA("Highlight") or cR:IsA("BillboardGui")) and cR.Name:sub(1, #cQ) == cQ
									then
										_pc(function()
											cR:Destroy()
										end)
									end
								end
							end
						end
						local function cP(cQ, cR, cS, cT, cU)
							if _tf(cS) ~= "Instance" or not cS.Parent then
								return
							end
							local cV = cS:IsA("BasePart") and cS
								or (cS.PrimaryPart or cS:FindFirstChildWhichIsA("BasePart", _T))
							if not cV then
								return
							end
							local cW = cQ[cS]
							if not cW then
								cW = {}
								cQ[cS] = cW
							end
							if not cW.Highlight or cW.Highlight.Parent ~= cS then
								if cW.Highlight then
									_pc(function()
										cW.Highlight:Destroy()
									end)
								end
								local hl = _iw("Highlight")
								hl.Name = cR .. "HL"
								hl.Adornee = cS
								hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
								hl.Parent = cS
								cW.Highlight = hl
							end
							cW.Highlight.FillColor = cU
							cW.Highlight.OutlineColor = cU
							cW.Highlight.FillTransparency = 0.65
							cW.Highlight.OutlineTransparency = 0
							if not cW.Billboard or cW.Billboard.Parent ~= cV then
								if cW.Billboard then
									_pc(function()
										cW.Billboard:Destroy()
									end)
								end
								local bb = _iw("BillboardGui")
								bb.Name = cR .. "BB"
								bb.Adornee = cV
								bb.Size = _uo(190, 36)
								bb.StudsOffsetWorldSpace = _vn(0, 2.8, 0)
								bb.AlwaysOnTop = _T
								bb.Parent = cV
								local cX = _iw("TextLabel")
								cX.Size = _us(1, 1)
								cX.BackgroundTransparency = 1
								cX.TextStrokeTransparency = 0.25
								cX.TextSize = 13
								cX.Font = Enum.Font.GothamBold
								cX.Parent = bb
								cW.Billboard = bb
								cW.Label = cX
							end
							cW.Label.TextColor3 = cU
							local cX = b3()
							if cX then
								cW.Label.Text = _sf("%s [%dm]", cT, _mf((cV.Position - cX.Position).Magnitude))
							else
								cW.Label.Text = cT
							end
						end
						cN.RefreshExtendedWorldESP = function()
							local cQ = {}
							local cR = {}
							local cS = {}
							local cT = _tn(a0.ESPDist) or 2000
							local cU = b3()
							if a0.BWWaterESP then
								local cV = _cr(65, 195, 255)
								for _, w in _ip(ck(cU and cU.Position, cT)) do
									cQ[w.part] = _T
									cP(S.Bridger.WaterESP, "ZHWaterESP_", w.part, "Water: " .. w.name, cV)
								end
							end
							for cV in _pr(S.Bridger.WaterESP) do
								if not cQ[cV] or not cV.Parent then
									local e = S.Bridger.WaterESP[cV]
									if e and e.Highlight then
										_pc(function()
											e.Highlight:Destroy()
										end)
									end
									if e and e.Billboard then
										_pc(function()
											e.Billboard:Destroy()
										end)
									end
									S.Bridger.WaterESP[cV] = nil
								end
							end
							if a0.MobESPEnabled then
								local cV = _cr(255, 120, 90)
								for _, cW in _ip(ci()) do
									local d = (cU and cW.part) and (cW.part.Position - cU.Position).Magnitude or 0
									if d <= cT then
										cR[cW.instance] = _T
										local cX = cW.name
										if cW.health and cW.maxHealth then
											cX = _sf("%s [%d/%d]", cW.name, _mf(cW.health), _mf(cW.maxHealth))
										end
										cP(S.Bridger.MobESP, "ZHMobESP_", cW.instance, cX, cV)
									end
								end
							end
							for cV in _pr(S.Bridger.MobESP) do
								if not cR[cV] or not cV.Parent then
									local e = S.Bridger.MobESP[cV]
									if e and e.Highlight then
										_pc(function()
											e.Highlight:Destroy()
										end)
									end
									if e and e.Billboard then
										_pc(function()
											e.Billboard:Destroy()
										end)
									end
									S.Bridger.MobESP[cV] = nil
								end
							end
							if a0.CorpseSpawnESP then
								local cV = _cr(220, 110, 255)
								local _, cW = cg()
								for _, sp in _ip(cW) do
									local p = b6(sp)
									local d = (cU and p) and (p - cU.Position).Magnitude or 0
									if d <= cT then
										cS[sp] = _T
										cP(S.Bridger.WorldESP, "ZHCorpseSpawn_", sp, "Corpse Spawn: " .. sp.Name, cV)
									end
								end
							end
							for cV in _pr(S.Bridger.WorldESP) do
								if not cS[cV] or not cV.Parent then
									local e = S.Bridger.WorldESP[cV]
									if e and e.Highlight then
										_pc(function()
											e.Highlight:Destroy()
										end)
									end
									if e and e.Billboard then
										_pc(function()
											e.Billboard:Destroy()
										end)
									end
									S.Bridger.WorldESP[cV] = nil
								end
							end
						end
						cN.ClearAllExtended = function()
							cO(S.Bridger.WaterESP, "ZHWaterESP_")
							cO(S.Bridger.MobESP, "ZHMobESP_")
							cO(S.Bridger.WorldESP, "ZHCorpseSpawn_")
						end
						bu.ESP = cN
						local cQ = bC("CoreGui")
						local function cR()
							return not S.Unloaded and by.ZeroTracked.ActiveLoopId >= 0
						end
						bx.char = function()
							return b1()
						end
						bx.hum = function()
							return b2()
						end
						bx.root = function()
							return b3()
						end
						bx.pos = function(cS)
							return b6(cS)
						end
						bx.alive = cR
						bx.wait = function(cS)
							return _tkw(_tn(cS) or 0)
						end
						bx.notify = function(cS, cT)
							bE("Zero", _ts(cS or ""), _tn(cT) or 3, "Info")
						end
						bx.find = function(cS, cT)
							local cU = _tf(cT) == "Instance" and cT or workspace
							local cV = _ts(cS or ""):lower()
							local cW = {}
							if cV == "" then
								return cW
							end
							for _, cX in _ip(cU:GetDescendants()) do
								if cX.Name:lower():find(cV, 1, _T) then
									_tin(cW, cX)
								end
							end
							return cW
						end
						bx.nearest = function(cS, cT)
							local cU = b3()
							if not cU then
								return nil, math.huge
							end
							local cV = _tn(cT) or math.huge
							local cW = {}
							if _tf(cS) == "Instance" then
								cW = cS:GetChildren()
							elseif type(cS) == "string" then
								cW = bx.find(cS, workspace)
							elseif type(cS) == "table" then
								cW = cS
							end
							local cX, cY = nil, cV
							for _, cZ in _ip(cW) do
								local p = b6(cZ)
								if p then
									local c0 = _tf(cZ) == "Instance" and cZ:FindFirstChildOfClass("Humanoid") or nil
									if not c0 or c0.Health > 0 then
										local d = (p - cU.Position).Magnitude
										if d < cY then
											cY = d
											cX = cZ
										end
									end
								end
							end
							return cX, cY
						end
						bx.on = function(cS, fn)
							if not cS or type(fn) ~= "function" then
								local cT = { Connected = _F }
								cT.Disconnect = function(self)
									self.Connected = _F
								end
								return cT
							end
							local cT = cS:Connect(function(...)
								if cR() then
									be("Zero.on", fn, ...)
								end
							end)
							_tin(by.ZeroTracked.Connections, cT)
							return cT
						end
						bx.loop = function(fn, cS)
							if type(fn) ~= "function" then
								return nil
							end
							by.ZeroTracked.ActiveLoopId += 1
							local cT = by.ZeroTracked.ActiveLoopId
							by.ZeroTracked.LoopTokens[cT] = _T
							local cU = _mx(0.03, _tn(cS) or 0.1)
							_tks(function()
								while cR() and by.ZeroTracked.LoopTokens[cT] do
									local ok = _pc(fn)
									if not ok then
										break
									end
									_tkw(cU)
								end
							end)
							return function()
								by.ZeroTracked.LoopTokens[cT] = nil
							end
						end
						bx.frame = function(fn)
							if type(fn) ~= "function" then
								return nil
							end
							return bx.on(bl.RenderStepped, fn)
						end
						bx.make = function(cS, cT)
							local cU = _iw(_ts(cS))
							if type(cT) == "table" then
								for k, v in _pr(cT) do
									if k ~= "Parent" then
										_pc(function()
											cU[k] = v
										end)
									end
								end
								if cT.Parent then
									_pc(function()
										cU.Parent = cT.Parent
									end)
								end
							end
							_tin(by.ZeroTracked.Instances, cU)
							return cU
						end
						bx.gui = function()
							local sg = bx.make(
								"ScreenGui",
								{ ResetOnSpawn = _F, ZIndexBehavior = Enum.ZIndexBehavior.Sibling }
							)
							local cS = nil
							if type(bz.gethui) == "function" then
								local ok, cT = _pc(bz.gethui)
								if ok and _tf(cT) == "Instance" then
									cS = cT
								end
							end
							if not cS then
								cS = cQ or b4()
							end
							sg.Parent = cS
							return sg
						end
						bx.tp = function(cS)
							return cK.SafeTeleport(cS, 3, "CFrame")
						end
						bx.glide = function(cS, cT)
							return cK.SafeGlide(cS, cT)
						end
						bx.prompt = function(cS)
							return bL(cS, _T)
						end
						bx.click = function(cS)
							return bM(cS, 0)
						end
						bx.touch = function(cS)
							local cT = b3()
							return cT and bN(cT, cS) or _F
						end
						bx.cleanup = function(fn)
							if type(fn) == "function" then
								_tin(by.ZeroTracked.Cleanups, fn)
							end
						end
						bx.esp = function(cS, cT)
							if _tf(cS) ~= "Instance" or not cS.Parent then
								return
							end
							local cU = type(cT) == "table" and cT or {}
							local cV = _tf(cU.color) == "Color3" and cU.color or _cr(255, 160, 50)
							local cW = _ts(cU.text or cS.Name)
							cP(by.ZeroTracked.ESP, "ZeroKitESP_", cS, cW, cV)
						end
						bx.espAll = function(cS, cT)
							local cU = type(cS) == "string" and bx.find(cS, workspace)
								or (_tf(cS) == "Instance" and cS:GetChildren() or {})
							for _, cV in _ip(cU) do
								bx.esp(cV, cT)
							end
							if _tf(cS) == "Instance" then
								bx.on(cS.ChildAdded, function(cV)
									_tkw(0.1)
									bx.esp(cV, cT)
								end)
							end
						end
						bx.espPlayers = function(cS)
							local function cT(cU)
								if cU ~= bt then
									if cU.Character then
										bx.esp(cU.Character, cS or { text = cU.DisplayName })
									end
									bx.on(cU.CharacterAdded, function(cV)
										_tkw(0.3)
										bx.esp(cV, cS or { text = cU.DisplayName })
									end)
								end
							end
							for _, cU in _ip(bj:GetPlayers()) do
								cT(cU)
							end
							bx.on(bj.PlayerAdded, cT)
						end
						bx.cleanupAll = function()
							for cS in _pr(by.ZeroTracked.LoopTokens) do
								by.ZeroTracked.LoopTokens[cS] = nil
							end
							for _, cS in _ip(by.ZeroTracked.Connections) do
								_pc(function()
									cS:Disconnect()
								end)
							end
							table.clear(by.ZeroTracked.Connections)
							for _, cS in _ip(by.ZeroTracked.Instances) do
								_pc(function()
									cS:Destroy()
								end)
							end
							table.clear(by.ZeroTracked.Instances)
							cO(by.ZeroTracked.ESP, "ZeroKitESP_")
							for _, fn in _ip(by.ZeroTracked.Cleanups) do
								_pc(fn)
							end
							table.clear(by.ZeroTracked.Cleanups)
						end
						bW("ui/zero", function()
							return bx
						end)
						bW("core/walk", function()
							return {
								raycastGround = cK.RaycastGround,
								snapToGround = cK.SnapToGround,
								safeTeleport = cK.SafeTeleport,
								safeGlide = cK.SafeGlide,
								stopTween = cK.StopTween,
								stepNoclip = cK.StepNoclip,
								zeroVelocity = cK.ZeroVelocity,
								syncNoFall = cB,
							}
						end)
						bW("core/game", function()
							return { remotes = bw, hooks = bu, server = cM, fishing = cL, movement = cK }
						end)
						bW("game/bridger", function()
							return {
								catalog = bu.Catalog,
								getCharacter = b1,
								getHumanoid = b2,
								getRoot = b3,
								getHorseMount = b8,
								isOnHorse = b9,
								getStats = b_,
								scanTrees = ca,
								scanChests = cb,
								scanPads = cc,
								scanNPCs = ce,
								scanCorpses = cg,
								scanEntities = ci,
								scanOres = cj,
								scanWater = ck,
								esp = cN,
							}
						end)
						local cS = {
							resolveRemote = cm,
							resolveBridge = cn,
							fireBridge = co,
							sendRemote = cq,
							invokeRemote = cr,
							listenRemote = cs,
							scanAllRemotes = cp,
							firePrompt = bL,
							fireClick = bM,
							fireTouch = bN,
							fireSignal = bO,
							safeRequire = bY,
							safeTeleport = cK.SafeTeleport,
							safeGlide = cK.SafeGlide,
							stopTween = cK.StopTween,
							raycastGround = cK.RaycastGround,
							snapToGround = cK.SnapToGround,
							scanHealthyTrees = ca,
							scanChests = cb,
							scanPurchasePads = cc,
							scanNPCs = ce,
							scanCorpses = cg,
							scanEntities = ci,
							scanOreNodes = cj,
							scanWaterSources = ck,
							getHorseMount = b8,
							isOnHorse = b9,
							getPlayerStatsSnapshot = b_,
							getCompatibilityReport = bT,
							rejoinSameSpot = cM.RejoinSameSpot,
							copyServerLink = cM.CopyServerLink,
						}
						for k, fn in _pr(cS) do
							if ba[k] == nil then
								ba[k] = fn
							end
						end
						local function cT(cU, cV, cW)
							if not cU then
								return nil
							end
							if type(cU.AddGroupbox) == "function" then
								local ok, gb = _pc(cU.AddGroupbox, cU, cV, cW)
								if ok and gb then
									return gb
								end
							end
							if type(cU.AddRightGroupbox) == "function" then
								local ok, gb = _pc(cU.AddRightGroupbox, cU, cV)
								if ok and gb then
									return gb
								end
							end
							if type(cU.AddLeftGroupbox) == "function" then
								local ok, gb = _pc(cU.AddLeftGroupbox, cU, cV)
								if ok and gb then
									return gb
								end
							end
							return nil
						end
						local cU = aZ.FarmTab or aW.FarmTab
						if cU then
							local cV = bF("BWTreeType")
								or bF("BWAutoCollectFishChest")
								or bF("BWUseArrowShard")
								or bF("TPMethod")
							local cW = cV and cT(cU, "Bridger Farm & Fishing Extensions", "sprout") or nil
							if cW then
								if bF("BWTreeType") then
									cW:AddDropdown("BWTreeType", {
										Text = "Tree Type",
										Description = "Which trees to chop",
										Values = { "All", "Forest Trees", "Swamp Trees" },
										Default = a0.BWTreeType or "All",
										Callback = function(cX)
											if type(cX) == "string" then
												a0.BWTreeType = cX
											end
										end,
									})
								end
								if bF("BWAutoCollectFishChest") then
									cW:AddToggle("BWAutoCollectFishChest", {
										Text = "Auto Collect Fishing Chest",
										Description = "Automatically collects nearby fishing chests",
										Default = a0.BWAutoCollectFishChest == _T,
										Callback = function(cX)
											a0.BWAutoCollectFishChest = cX == _T
										end,
									})
								end
								if bF("BWUseArrowShard") then
									cW:AddToggle("BWUseArrowShard", {
										Text = "Auto Use ArrowShard",
										Description = "Equips and uses ArrowShard when found in backpack while fishing",
										Default = a0.BWUseArrowShard == _T,
										Callback = function(cX)
											a0.BWUseArrowShard = cX == _T
										end,
									})
								end
								if bF("TPMethod") then
									cW:AddDropdown("TPMethod", {
										Text = "TP Method",
										Description = "Method used by framework teleports",
										Values = { "CFrame", "Glide", "Horse", "Fish + Horse" },
										Default = a0.TPMethod or "CFrame",
										Callback = function(cX)
											if type(cX) == "string" then
												a0.TPMethod = cX
											end
										end,
									})
								end
							end
						end
						local cV = aZ.WorldNPCTab or aW.WorldNPCTab
						if cV then
							local cW = bF("BWNoRecoil")
								or bF("InfStamina")
								or bF("NoSanityDrain")
								or bF("NoFallDamage")
								or bF("BWAutoDeleteLeaderboard")
								or bF("AutoPlayMenu")
							local cX = cW and cT(cV, "Combat, Bypass & Menu Hooks", "shield-check") or nil
							if cX then
								if bF("BWNoRecoil") then
									cX:AddToggle("BWNoRecoil", {
										Text = "No Gun Recoil",
										Description = "Your guns don't kick",
										Default = a0.BWNoRecoil == _T,
										Callback = function(cY)
											cw(cY == _T)
										end,
									})
								end
								if bF("InfStamina") then
									cX:AddToggle("InfStamina", {
										Text = "Infinite Stamina",
										Description = "Keeps stamina attributes and values topped up",
										Default = a0.InfStamina == _T,
										Callback = function(cY)
											a0.InfStamina = cY == _T
											if a0.InfStamina then
												cz()
											end
										end,
									})
								end
								if bF("NoSanityDrain") then
									cX:AddToggle("NoSanityDrain", {
										Text = "No Sanity Drain",
										Description = "Prevents sanity loss across character attributes",
										Default = a0.NoSanityDrain == _T,
										Callback = function(cY)
											a0.NoSanityDrain = cY == _T
											if a0.NoSanityDrain then
												cz()
											end
										end,
									})
								end
								if bF("NoFallDamage") then
									cX:AddToggle("NoFallDamage", {
										Text = "No Fall Damage",
										Description = "Blocks FallDamage remotes and syncs fall tracker",
										Default = a0.NoFallDamage == _T,
										Callback = function(cY)
											cC(cY == _T)
										end,
									})
								end
								if bF("BWAutoDeleteLeaderboard") then
									cX:AddToggle("BWAutoDeleteLeaderboard", {
										Text = "Delete Leaderboard",
										Description = "Removes CustomLeaderboard.LeaderboardFrame automatically",
										Default = a0.BWAutoDeleteLeaderboard == _T,
										Callback = function(cY)
											cE(cY == _T)
										end,
									})
								end
								if bF("AutoPlayMenu") then
									cX:AddToggle("AutoPlayMenu", {
										Text = "Auto Play Menu",
										Description = "Clicks MainMenu PlayButton automatically on join",
										Default = a0.AutoPlayMenu == _T,
										Callback = function(cY)
											cD(cY == _T)
										end,
									})
								end
							end
						end
						local cW = aZ.MovementTab or aW.MovementTab
						if cW then
							local cX = bF("AnimSpeedEnabled")
								or bF("AnimSpeedSlider")
								or bF("AttachTargetEnabled")
								or bF("AttachTargetMode")
							local cY = cX and cT(cW, "Movement & Attach Extensions", "move") or nil
							if cY then
								if bF("AnimSpeedEnabled") then
									cY:AddToggle("AnimSpeedEnabled", {
										Text = "Animation Speed",
										Description = "How fast animations play",
										Default = a0.AnimSpeedEnabled == _T,
										Callback = function(cZ)
											a0.AnimSpeedEnabled = cZ == _T
											if a0.AnimSpeedEnabled then
												cF(a0.AnimSpeedValue)
											end
										end,
									})
								end
								if bF("AnimSpeedSlider") then
									cY:AddSlider("AnimSpeedSlider", {
										Text = "Animation Speed Multiplier",
										Default = _tn(a0.AnimSpeedValue) or 1,
										Min = 0.2,
										Max = 5,
										Decimals = 1,
										Callback = function(cZ)
											a0.AnimSpeedValue = _tn(cZ) or 1
										end,
									})
								end
								if bF("AttachTargetEnabled") then
									cY:AddToggle("AttachTargetEnabled", {
										Text = "Attach to Player",
										Description = "Sticks to the selected or nearest player",
										Default = a0.AttachTargetEnabled == _T,
										Callback = function(cZ)
											a0.AttachTargetEnabled = cZ == _T
										end,
									})
								end
								if bF("AttachTargetMode") then
									cY:AddDropdown("AttachTargetMode", {
										Text = "Attach Mode",
										Values = { "Selected", "Nearest" },
										Default = a0.AttachTargetMode or "Selected",
										Callback = function(cZ)
											if type(cZ) == "string" then
												a0.AttachTargetMode = cZ
											end
										end,
									})
								end
							end
						end
						local cX = aZ.ESPTab or aW.ESPTab
						if cX then
							local cY = bF("BWWaterESP") or bF("MobESPEnabled") or bF("CorpseSpawnESP")
							local cZ = cY and cT(cX, "Extended World ESP", "radar") or nil
							if cZ then
								if bF("BWWaterESP") then
									cZ:AddToggle("BWWaterESP", {
										Text = "Water ESP",
										Description = "Highlights fishable water sources through walls",
										Default = a0.BWWaterESP == _T,
										Callback = function(c0)
											a0.BWWaterESP = c0 == _T
											cN.RefreshExtendedWorldESP()
										end,
									})
								end
								if bF("MobESPEnabled") then
									cZ:AddToggle("MobESPEnabled", {
										Text = "Mob ESP",
										Description = "Shows workspace Entities/Mobs with health and distance",
										Default = a0.MobESPEnabled == _T,
										Callback = function(c0)
											a0.MobESPEnabled = c0 == _T
											cN.RefreshExtendedWorldESP()
										end,
									})
								end
								if bF("CorpseSpawnESP") then
									cZ:AddToggle("CorpseSpawnESP", {
										Text = "Corpse Spawn ESP",
										Description = "Shows where corpses spawn",
										Default = a0.CorpseSpawnESP == _T,
										Callback = function(c0)
											a0.CorpseSpawnESP = c0 == _T
											cN.RefreshExtendedWorldESP()
										end,
									})
								end
							end
						end
						local cY = aZ.UtilityTab or aW.UtilityTab
						if cY then
							local cZ = bF("AutoRejoinOnKick")
								or bF("RemoteSpyEnabled")
								or bF("RejoinSameSpotBtn")
								or bF("CompatCheckBtn")
							local c0 = cZ and cT(cY, "Framework Hooks & Diagnostics", "terminal") or nil
							if c0 then
								if bF("AutoRejoinOnKick") then
									c0:AddToggle("AutoRejoinOnKick", {
										Text = "Auto Rejoin on Kick",
										Description = "Rejoins if you get kicked",
										Default = a0.AutoRejoinOnKick == _T,
										Callback = function(c3)
											a0.AutoRejoinOnKick = c3 == _T
											if a0.AutoRejoinOnKick then
												cu()
											end
										end,
									})
								end
								if bF("RemoteSpyEnabled") then
									c0:AddToggle("RemoteSpyEnabled", {
										Text = "Capture Remote Traffic",
										Description = "Logs outgoing FireServer/InvokeServer calls to S.Remotes.TrafficLog",
										Default = a0.RemoteSpyEnabled == _T,
										Callback = function(c3)
											a0.RemoteSpyEnabled = c3 == _T
											if a0.RemoteSpyEnabled then
												ct()
											end
										end,
									})
								end
								if bF("RejoinSameSpotBtn") then
									c0:AddButton({
										Text = "Rejoin Same Spot",
										Description = "Rejoins and puts you back here",
										Callback = function()
											cM.RejoinSameSpot()
										end,
									})
								end
								if bF("CompatCheckBtn") then
									c0:AddButton({
										Text = "Check Executor Compatibility",
										Description = "Checks all 19 executor primitives and notifies support score",
										Callback = function()
											local c3 = bT()
											bE(
												"Compatibility (" .. c3.executor .. ")",
												_sf(
													"%d / %d (%d%%) - %s",
													c3.supportedCount,
													c3.totalCount,
													c3.percent,
													c3.summary
												),
												5,
												"Info"
											)
										end,
									})
								end
								c0:AddButton({
									Text = "Scan Remotes & Bridges",
									Description = "Catalogs ReplicatedStorage remotes and BridgeNet bridges",
									Callback = function()
										local c3 = cp()
										local c4 = 0
										for _ in _pr(c3) do
											c4 += 1
										end
										bE("Remote Scanner", _sf("Indexed %d remotes / bridges", c4), 3, "Success")
									end,
								})
							end
						end
						bH("AntiKick", function(v)
							if v == _T then
								cu()
							end
						end)
						bH("DisableScreenShake", function(v)
							a0.DisableScreenShake = v == _T
							a5.AntiShakeActive = v == _T
							if v == _T then
								ct()
							end
						end)
						bH("BWDeleteRain", function(v)
							cH(v == _T)
						end)
						if bt and bt.Chatted then
							bI(
								"ChattedCommands",
								bt.Chatted:Connect(function(cZ)
									if S.Unloaded or type(cZ) ~= "string" then
										return
									end
									local c0 = _slw(cZ)
									if c0 == "/zh scan" then
										local c3 = ca(a0.BWTreeType or "All")
										local c4 = cb()
										local c5 = ce()
										local c6 = ci()
										bE(
											"World Scan",
											_sf("Trees: %d | Chests: %d | NPCs: %d | Entities: %d", #c3, #c4, #c5, #c6),
											4,
											"Info"
										)
									elseif c0 == "/zh remotes" then
										local c3 = cp()
										local c4 = 0
										for _ in _pr(c3) do
											c4 += 1
										end
										bE("Remotes", _sf("Cached %d remotes & bridges", c4), 3, "Info")
									elseif c0 == "/zh compat" then
										local c3 = bT()
										bE(
											"Compatibility",
											_sf(
												"%s: %d/%d (%d%%)",
												c3.executor,
												c3.supportedCount,
												c3.totalCount,
												c3.percent
											),
											4,
											"Info"
										)
									elseif c0 == "/zh rejoin" or c0 == "/zh rejoinspot" then
										cM.RejoinSameSpot()
									elseif c0 == "/zh hop" then
										_tks(cM.HopServer, a0.HopTo or "Random")
									end
								end)
							)
						end
						if type(S.StepHooks) == "table" then
							local cZ = 0
							local c0 = 0
							_tin(S.StepHooks, {
								name = "Bridger_CharacterBypasses",
								fn = function()
									if S.Unloaded then
										return
									end
									if a0.InfStamina or a0.NoSanityDrain then
										cz()
									end
									if a0.NoFallDamage then
										cB()
									end
									if a0.AnimSpeedEnabled then
										cF(a0.AnimSpeedValue)
									end
									if a0.SpinEnabled then
										cG(_T)
									end
									if a0.AttachTargetEnabled then
										cJ()
									end
								end,
							})
							_tin(S.StepHooks, {
								name = "Bridger_FishingExtensions",
								fn = function()
									if S.Unloaded then
										return
									end
									if not (a0.BWAutoFish or a0.BWAutoCollectFishChest or a0.BWUseArrowShard) then
										return
									end
									local c3 = bD()
									if c3 - c0 < 0.75 then
										return
									end
									c0 = c3
									if a0.BWAutoCollectFishChest then
										cL.AutoCollectChests()
									end
									if a0.BWAutoFish and a0.BWUseArrowShard then
										cL.TryUseArrowShard()
									end
								end,
							})
							_tin(S.StepHooks, {
								name = "Bridger_ExtendedWorldESP",
								fn = function()
									if S.Unloaded then
										return
									end
									if not (a0.BWWaterESP or a0.MobESPEnabled or a0.CorpseSpawnESP) then
										return
									end
									local c3 = bD()
									if c3 - cZ < 1.0 then
										return
									end
									cZ = c3
									cN.RefreshExtendedWorldESP()
								end,
							})
						end
						if type(S.UnloadHooks) == "table" then
							_tin(S.UnloadHooks, function()
								cK.StopTween()
								cK.RestoreNoclipParts()
								cw(_F)
								cI(_F)
								cH(_F)
								cD(_F)
								cE(_F)
								cN.ClearAllExtended()
								bx.cleanupAll()
								cv()
								for cZ, c0 in _pr(by.RemoteListeners) do
									if c0 then
										_pc(function()
											c0:Disconnect()
										end)
									end
									by.RemoteListeners[cZ] = nil
								end
								if S.Remotes.FolderWatcher then
									_pc(function()
										S.Remotes.FolderWatcher:Disconnect()
									end)
									S.Remotes.FolderWatcher = nil
								end
								for cZ in _pr(by.ModuleConns) do
									bJ(cZ)
								end
							end)
						end
						be("Mod01.NamecallHook", ct)
						be("Mod01.ScanAllRemotes", cp)
						be("Mod01.RestoreRejoinSpot", cM.RestoreRejoinSpotIfPending)
						if a0.AntiKick or a0.AutoRejoinOnKick then
							be("Mod01.AntiKickStartup", cu)
						end
					end
				end
			end)()
			if type(aV) == "function" then
				aV(aU)
			end
		end
		do
			local aV = (function()
				return function(aW)
					if type(aW) ~= "table" then
						return
					end
					local aX = aW.Library
					local aY = aW.Tabs or {}
					local S = aW.S or {}
					local aZ = aW.State or S.State or {}
					local a0 = aW.FISH_SPOT_FILE or "bw_fishspots.txt"
					local a3 = aW.Players or game:GetService("Players")
					local a4 = aW.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local a5 = aW.RunService or game:GetService("RunService")
					local a6 = aW.UserInputService or game:GetService("UserInputService")
					local a7 = aW.HttpService or game:GetService("HttpService")
					local a8 = aW.VirtualInputManager
					local a9 = nil
					local a_ = nil
					_pc(function()
						a9 = game:GetService("TweenService")
					end)
					_pc(function()
						a_ = game:GetService("CollectionService")
					end)
					if not a8 then
						_pc(function()
							a8 = game:GetService("VirtualInputManager")
						end)
					end
					local ba = aW.LocalPlayer or (a3 and a3.LocalPlayer)
					local bc = aY.FarmTab or aW.FarmTab
					local bd = aW.safeCall
						or function(be, fn, ...)
							local ok, bf = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:BW_Farm] " .. _ts(be) .. ": " .. _ts(bf))
							end
							return ok, bf
						end
					local be = aW.getFlag
						or function(bf, bh)
							if type(aZ) == "table" and aZ[bf] ~= nil then
								return aZ[bf]
							end
							local bi = aX and aX.Flags or {}
							if bi[bf] ~= nil then
								return bi[bf]
							end
							local bj = aX and aX.Options and aX.Options[bf]
							if type(bj) == "table" and bj.Value ~= nil then
								return bj.Value
							end
							return bh
						end
					aW.FarmExt = aW.FarmExt or {}
					local bf = aW.FarmExt
					S.StepHooks = S.StepHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.State = S.State or aZ
					local RT = {
						ModuleConns = {},
						ActiveTweens = {},
						CooldownMap = {},
						NoclipRestore = {},
						AttachedButtons = {},
						StepAccum = { Fish = 0, Tree = 0, Mine = 0, Crop = 0, Chest = 0, Drop = 0, Pad = 0, Mob = 0, Combat = 0, Telemetry = 0 },
						Fishing = {
							Active = _F,
							Phase = "Idle",
							Spots = {},
							SpotIndex = 1,
							CatchesAtSpot = 0,
							TotalCaught = 0,
							TotalSold = 0,
							LastCastAt = 0,
							LastKeyTapAt = 0,
							LastReelClickAt = 0,
							LastBobberY = nil,
							BobberPart = nil,
							BobberSeenAt = 0,
							LastSellAt = 0,
							ReturningFromSell = _F,
							FreezeCFrame = nil,
							MinigameActive = _F,
							LastMinigameKey = "",
							FreezeRenderBound = _F,
						},
						Mining = {
							Active = _F,
							CurrentNode = nil,
							CurrentPart = nil,
							LastSwingAt = 0,
							MinedCount = 0,
							NoclipActive = _F,
						},
						Woodcutting = {
							Active = _F,
							CurrentTree = nil,
							CurrentPart = nil,
							LastChopAt = 0,
							ChoppedCount = 0,
							FloatBound = _F,
						},
						Crops = { Active = _F, CurrentCrop = nil, CurrentPart = nil, LastGatherAt = 0, GatheredCount = 0 },
						Chests = { OpenedCount = 0, LastTeleportAt = 0, LastScanAt = 0 },
						Drops = { CollectedCount = 0 },
						Pads = { AvailableNames = {}, PadByLabel = {}, BoughtCount = 0, WatcherBound = _F },
						MobHunt = {
							Active = _F,
							CurrentTarget = nil,
							LastAttackAt = 0,
							LastAbilityAt = 0,
							OrbitAngle = 0,
							KillsCount = 0,
							NoclipActive = _F,
							ClutterRemoved = 0,
							EntityWatcherBound = _F,
						},
						Combat = {
							LockedTarget = nil,
							LockedPart = nil,
							LastTriggerAt = 0,
							LastParryAt = 0,
							LastDodgeAt = 0,
							LastCounterAt = 0,
							ParriesCount = 0,
							DodgesCount = 0,
							HookedHumanoids = {},
							PatchedTools = {},
							FovCircle = nil,
						},
						Labels = { FishStatus = nil, MineStatus = nil, GatherStatus = nil, MobStatus = nil, CombatStatus = nil },
					}
					bf.Runtime = RT
					local bh = {}
					local bi = {}
					local bj = {}
					local bk = {}
					local bl = {}
					local bm = {}
					local bn = {}
					local bo = {}
					local bq = {}
					local UI = {}
					bf.Helpers = bh
					bf.Fishing = bi
					bf.Mining = bj
					bf.Woodcutting = bk
					bf.Crops = bl
					bf.ChestsAndPads = bm
					bf.MobHunter = bn
					bf.CombatAim = bo
					bf.ParryEngine = bq
					bf.UI = UI
					do
						local br = {
							BWFishMinigameKeys = _T,
							BWFishAutoCast = _T,
							BWFishBobberDetect = _T,
							BWFishSpotRotate = _F,
							BWFishCatchesPerSpot = 5,
							BWFishCastTimeout = 14,
							BWFishAutoSell = _F,
							BWFishSellThreshold = 10,
							BWFishSellNPC = "Fisherman",
							BWFishSelectedSpot = "Spot 1",
							BWMineAuto = _F,
							BWMineOreFilter = { "All" },
							BWMineMoveMode = "Glide",
							BWMineGlideSpeed = 85,
							BWMineFloatOffset = -3.5,
							BWMineMaxRange = 600,
							BWMineAutoEquip = _T,
							BWMineSwingDelay = 0.22,
							BWTreeTypeFilter = { "All" },
							BWTreeApproachMode = "Below Float",
							BWTreeGlideSpeed = 90,
							BWTreeMaxRange = 750,
							BWTreeAutoEquipAxe = _T,
							BWTreeCollectLogs = _T,
							BWCropAuto = _F,
							BWCropFilter = { "All" },
							BWCropMoveMode = "Glide",
							BWCropMaxRange = 500,
							BWCropDelay = 0.3,
							BWChestTeleport = _F,
							BWChestDelay = 0.75,
							BWAutoCollectDrops = _F,
							BWDropCollectRange = 45,
							BWAutoBuyTouchFallback = _T,
							BWMobFarm = _F,
							BWMobTargetPriority = "Nearest",
							BWMobNameFilter = "",
							BWMobBossHPThreshold = 450,
							BWMobPositionMode = "Behind",
							BWMobDistance = 7,
							BWMobHeight = 1.5,
							BWMobMaxRange = 800,
							BWMobGlideSpeed = 95,
							BWMobAutoEquip = _T,
							BWMobAutoM1 = _T,
							BWMobAutoSkills = _F,
							BWMobClearClutter = _F,
							BWAimAssist = _F,
							BWAimTargetMobs = _T,
							BWAimTargetPlayers = _F,
							BWAimTargetPart = "Head",
							BWAimFOV = 180,
							BWAimShowFOV = _F,
							BWAimSmoothness = 0.35,
							BWAimPrediction = 0.08,
							BWAimWallCheck = _T,
							BWAimRequireRMB = _T,
							BWAutoTriggerbot = _F,
							BWGunNoSpread = _F,
							BWAutoParry = _F,
							BWParryRange = 16,
							BWParryDelayMs = 45,
							BWParryHoldMs = 140,
							BWParryKey = "F",
							BWAutoDodgeHeavy = _F,
							BWAutoCounterM1 = _F,
						}
						for k, v in _pr(br) do
							if aZ[k] == nil then
								aZ[k] = v
							end
						end
					end
					do
						local function br(s)
							return _ts(s or ""):match("^%s*(.-)%s*$")
						end
						function bh.trim(s)
							return br(s)
						end
						function bh.notify(bs, bt, bu)
							if aX and type(aX.Notify) == "function" then
								_pc(
									aX.Notify,
									aX,
									{ Title = _ts(bs or "Farm"), Description = _ts(bt or ""), Time = _tn(bu) or 3 }
								)
							end
						end
						function bh.getCharacter()
							if type(aW.getCharacter) == "function" then
								local ok, ch = _pc(aW.getCharacter)
								if ok and ch then
									return ch
								end
							end
							return ba and ba.Character or nil
						end
						function bh.getHumanoid(bs)
							local ch = bs or bh.getCharacter()
							if not ch then
								return nil
							end
							return ch:FindFirstChildOfClass("Humanoid")
						end
						function bh.getRoot(bs)
							local ch = bs or bh.getCharacter()
							if not ch then
								return nil
							end
							return ch:FindFirstChild("HumanoidRootPart")
								or ch.PrimaryPart
								or ch:FindFirstChildWhichIsA("BasePart")
						end
						function bh.isPlayerAlive()
							local ch = bh.getCharacter()
							local bs = bh.getRoot(ch)
							local bt = bh.getHumanoid(ch)
							return ch ~= nil and bs ~= nil and bt ~= nil and bt.Health > 0
						end
						function bh.getPlayerGui()
							if not ba then
								return nil
							end
							return ba:FindFirstChildOfClass("PlayerGui") or ba:FindFirstChild("PlayerGui")
						end
						function bh.getBackpack()
							if not ba then
								return nil
							end
							return ba:FindFirstChildOfClass("Backpack") or ba:FindFirstChild("Backpack")
						end
						function bh.getModelPart(bs)
							if _tf(bs) ~= "Instance" or not bs.Parent then
								return nil
							end
							if bs:IsA("BasePart") then
								return bs
							end
							if bs:IsA("Model") then
								return bs:FindFirstChild("HumanoidRootPart")
									or bs.PrimaryPart
									or bs:FindFirstChild("Hitbox")
									or bs:FindFirstChild("Trunk")
									or bs:FindFirstChild("Handle")
									or bs:FindFirstChildWhichIsA("BasePart", _T)
							end
							return bs:FindFirstChildWhichIsA("BasePart", _T)
						end
						function bh.getModelPosition(bs)
							local bt = bh.getModelPart(bs)
							return bt and bt.Position or nil
						end
						function bh.isFallenOut(bs)
							if _tf(bs) ~= "Vector3" then
								return _T
							end
							local bt = workspace.FallenPartsDestroyHeight
							if type(bt) == "number" and bt == bt then
								return bs.Y <= bt
							end
							return bs.Y <= -400
						end
						function bh.isOnCooldown(bs, bt)
							local t = bt or os.clock()
							local bu = RT.CooldownMap[bs]
							return bu ~= nil and t < bu
						end
						function bh.setCooldown(bs, bt)
							RT.CooldownMap[bs] = os.clock() + (_tn(bt) or 2)
						end
						function bh.pruneCooldowns()
							local bs = os.clock()
							for k, bt in _pr(RT.CooldownMap) do
								if bs >= bt then
									RT.CooldownMap[k] = nil
								end
							end
						end
						function bh.setCharacterNoclip(bs)
							local ch = bh.getCharacter()
							if bs then
								if not ch then
									return
								end
								for _, bt in _ip(ch:GetDescendants()) do
									if bt:IsA("BasePart") then
										if RT.NoclipRestore[bt] == nil then
											RT.NoclipRestore[bt] = bt.CanCollide
										end
										bt.CanCollide = _F
									end
								end
							else
								for bt, bu in _pr(RT.NoclipRestore) do
									if _tf(bt) == "Instance" and bt.Parent and bt:IsA("BasePart") then
										bt.CanCollide = bu
									end
								end
								table.clear(RT.NoclipRestore)
							end
						end
						function bh.cancelActiveTweens()
							for _, tw in _ip(RT.ActiveTweens) do
								_pc(function()
									tw:Cancel()
								end)
							end
							table.clear(RT.ActiveTweens)
						end
						function bh.moveToCFrame(bs, bt, bu, dt)
							local bw = bh.getRoot()
							if not bw or _tf(bs) ~= "CFrame" then
								return _F
							end
							local m = _ts(bt or "Glide")
							if m == "Instant" or m == "Teleport" then
								bh.cancelActiveTweens()
								bw.AssemblyLinearVelocity = _V3.zero
								bw.AssemblyAngularVelocity = _V3.zero
								bw.CFrame = bs
								return _T
							end
							local bx = bs.Position - bw.Position
							local by = bx.Magnitude
							local bz = _mx(_tn(bu) or 85, 10)
							if by <= 3.5 then
								bw.AssemblyLinearVelocity = _V3.zero
								bw.AssemblyAngularVelocity = _V3.zero
								bw.CFrame = bs
								return _T
							end
							if m == "Tween" and a9 then
								bh.cancelActiveTweens()
								local bA = _mc(by / bz, 0.05, 12)
								local tw = a9:Create(
									bw,
									_tw(bA, Enum.EasingStyle.Linear, Enum.EasingDirection.Out),
									{ CFrame = bs }
								)
								_tin(RT.ActiveTweens, tw)
								bw.AssemblyLinearVelocity = _V3.zero
								tw:Play()
								return _F
							end
							local bA = _mn(by, bz * _mc(dt or 0.03, 0.008, 0.1))
							local bB = bw.Position + bx.Unit * bA
							local bC = bs - bs.Position
							bw.AssemblyLinearVelocity = _V3.zero
							bw.AssemblyAngularVelocity = _V3.zero
							bw.CFrame = _cf(bB) * bC
							return (bs.Position - bB).Magnitude <= 3.5
						end
						function bh.firePrompt(bs)
							if _tf(bs) ~= "Instance" or not bs.Parent then
								return _F
							end
							local bt = bs:IsA("ProximityPrompt") and bs
								or bs:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if bt and bt.Enabled and type(fireproximityprompt) == "function" then
								local ok = _pc(fireproximityprompt, bt)
								if ok then
									return _T
								end
							end
							return _F
						end
						function bh.fireClick(bs)
							if _tf(bs) ~= "Instance" or not bs.Parent then
								return _F
							end
							local bt = bs:IsA("ClickDetector") and bs or bs:FindFirstChildWhichIsA("ClickDetector", _T)
							if bt and type(fireclickdetector) == "function" then
								local ok = _pc(fireclickdetector, bt)
								if ok then
									return _T
								end
							end
							return _F
						end
						function bh.fireTouch(bs)
							local bt = bh.getRoot()
							if not bt or _tf(bs) ~= "Instance" or not bs.Parent then
								return _F
							end
							local bu = bh.getModelPart(bs)
							if not bu or type(firetouchinterest) ~= "function" then
								return _F
							end
							local ok = _pc(function()
								firetouchinterest(bt, bu, 0)
								_tkw()
								firetouchinterest(bt, bu, 1)
							end)
							return ok
						end
						function bh.activateAny(bs, bt)
							if bh.firePrompt(bs) then
								return _T
							end
							if bh.fireClick(bs) then
								return _T
							end
							if type(aW.activateInstance) == "function" then
								local ok, bu = _pc(aW.activateInstance, bs)
								if ok and bu then
									return _T
								end
							end
							if bt then
								return bh.fireTouch(bs)
							end
							return _F
						end
						function bh.findToolMatching(bs)
							local ch = bh.getCharacter()
							local bp = bh.getBackpack()
							local bt = {}
							if ch then
								_tin(bt, ch)
							end
							if bp then
								_tin(bt, bp)
							end
							for _, bu in _ip(bt) do
								for _, bw in _ip(bu:GetChildren()) do
									if bw:IsA("Tool") then
										local bx = bw.Name:lower()
										for _, by in _ip(bs) do
											if bx:find(by, 1, _T) then
												return bw, bu == ch
											end
										end
									end
								end
							end
							return nil, _F
						end
						function bh.equipToolMatching(bs, bt)
							local ch = bh.getCharacter()
							local bu = bh.getHumanoid(ch)
							if not ch or not bu then
								return nil
							end
							local bw, bx = bh.findToolMatching(bs)
							if not bw then
								return nil
							end
							if bx then
								return bw
							end
							_pc(bu.EquipTool, bu, bw)
							local by = tick()
							local bz = _tn(bt) or 0.6
							while tick() - by < bz do
								if bw.Parent == ch then
									return bw
								end
								_tkw(0.03)
							end
							return bw.Parent == ch and bw or nil
						end
						function bh.getEquippedTool()
							local ch = bh.getCharacter()
							return ch and ch:FindFirstChildOfClass("Tool") or nil
						end
						function bh.sendKeyTap(bs, bt)
							if not a8 or not bs then
								return _F
							end
							local bu = _mc(_tn(bt) or 0.08, 0.01, 1)
							local ok = _pc(function()
								a8:SendKeyEvent(_T, bs, _F, game)
								_tkd(bu, function()
									_pc(function()
										if a8 then
											a8:SendKeyEvent(_F, bs, _F, game)
										end
									end)
								end)
							end)
							return ok
						end
						function bh.sendMouseClick(bs, bt)
							if not a8 then
								return _F
							end
							local bu = _tn(bs) or 0
							local bw = _mc(_tn(bt) or 0.04, 0.01, 0.5)
							local bx = a6 and a6:GetMouseLocation() or _v2(400, 300)
							local ok = _pc(function()
								a8:SendMouseButtonEvent(bx.X, bx.Y, bu, _T, game, 0)
								_tkd(bw, function()
									_pc(function()
										if a8 then
											a8:SendMouseButtonEvent(bx.X, bx.Y, bu, _F, game, 0)
										end
									end)
								end)
							end)
							return ok
						end
						function bh.clickGuiButton(bs)
							if _tf(bs) ~= "Instance" or not bs.Parent then
								return _F
							end
							if type(firesignal) == "function" and bs:IsA("GuiButton") then
								local ok = _pc(firesignal, bs.MouseButton1Click)
								if ok then
									return _T
								end
							end
							if a8 and bs:IsA("GuiObject") then
								local bt = bs.AbsolutePosition
								local bu = bs.AbsoluteSize
								local cx = bt.X + bu.X * 0.5
								local cy = bt.Y + bu.Y * 0.5
								local ok = _pc(function()
									a8:SendMouseButtonEvent(cx, cy, 0, _T, game, 0)
									_tkd(0.03, function()
										_pc(function()
											if a8 then
												a8:SendMouseButtonEvent(cx, cy, 0, _F, game, 0)
											end
										end)
									end)
								end)
								return ok
							end
							return _F
						end
						function bh.matchesMultiFilter(bs, bt)
							if type(bt) ~= "table" then
								return _T
							end
							if bt.All == _T then
								return _T
							end
							local bu = _F
							local bw = _ts(bs or ""):lower()
							for bx, by in _pr(bt) do
								if by then
									bu = _T
									local bz = _ts(bx):lower()
									if bz == "all" or bw:find(bz, 1, _T) then
										return _T
									end
								end
							end
							return not bu
						end
						function bh.findRemoteByPatterns(bs)
							if not a4 then
								return nil
							end
							local bt = a4:FindFirstChild("Remotes")
								or a4:FindFirstChild("Events")
								or a4:FindFirstChild("Network")
							local bu = {}
							if bt then
								_tin(bu, bt)
							end
							_tin(bu, a4)
							for _, bw in _ip(bu) do
								for _, bx in _ip(bw:GetDescendants()) do
									if bx:IsA("RemoteEvent") or bx:IsA("RemoteFunction") then
										local by = bx.Name:lower()
										for _, bz in _ip(bs) do
											if by:find(bz, 1, _T) then
												return bx
											end
										end
									end
								end
							end
							return nil
						end
					end
					do
						local F = RT.Fishing
						local function br(cf)
							local bs = cf.Position
							local bt = cf.LookVector
							return _sf("%.4f,%.4f,%.4f,%.4f,%.4f", bs.X, bs.Y, bs.Z, bt.X, bt.Z)
						end
						local function bs(bt)
							local bu = bh.trim(bt)
							if bu == "" then
								return nil
							end
							local bw = {}
							for bx in bu:gmatch("[^,%s]+") do
								local n = _tn(bx)
								if n then
									_tin(bw, n)
								end
							end
							if #bw >= 12 then
								return _cf(table.unpack(bw, 1, 12))
							elseif #bw >= 5 then
								local p = _vn(bw[1], bw[2], bw[3])
								local bx = _vn(bw[4], 0, bw[5])
								if bx.Magnitude < 0.001 then
									bx = _vn(1, 0, 0)
								end
								return _cf(p, p + bx.Unit)
							elseif #bw >= 3 then
								return _cf(bw[1], bw[2], bw[3])
							end
							return nil
						end
						function bi.saveSpotsToFile()
							local bt = {}
							for _, cf in _ip(F.Spots) do
								if _tf(cf) == "CFrame" then
									_tin(bt, br(cf))
								end
							end
							if type(writefile) == "function" then
								_pc(writefile, a0, _tcc(bt, "\n"))
							end
							if #F.Spots > 0 then
								aZ.SavedFishCFrame = F.Spots[_mc(F.SpotIndex, 1, #F.Spots)]
							else
								aZ.SavedFishCFrame = nil
							end
						end
						function bi.loadSpotsFromFile()
							local bt = {}
							if type(isfile) == "function" and type(readfile) == "function" then
								local bu, bw = _pc(isfile, a0)
								if bu and bw then
									local bx, by = _pc(readfile, a0)
									if bx and type(by) == "string" and by ~= "" then
										for bz in by:gmatch("[^\r\n]+") do
											local cf = bs(bz)
											if cf then
												_tin(bt, cf)
											end
										end
									end
								end
							end
							if #bt == 0 and _tf(aZ.SavedFishCFrame) == "CFrame" then
								_tin(bt, aZ.SavedFishCFrame)
							end
							F.Spots = bt
							if #F.Spots > 0 then
								if F.SpotIndex < 1 or F.SpotIndex > #F.Spots then
									F.SpotIndex = 1
								end
								aZ.SavedFishCFrame = F.Spots[F.SpotIndex]
							end
							bi.refreshSpotDropdown()
							return bt
						end
						function bi.getSpotLabels()
							local bt = {}
							for i, cf in _ip(F.Spots) do
								local p = cf.Position
								_tin(bt, _sf("Spot %d (%d, %d, %d)", i, _mf(p.X), _mf(p.Y), _mf(p.Z)))
							end
							if #bt == 0 then
								_tin(bt, "None")
							end
							return bt
						end
						function bi.refreshSpotDropdown()
							local bt = aX and aX.Options and aX.Options.BWFishSelectedSpot
							if bt and type(bt.SetValues) == "function" then
								_pc(bt.SetValues, bt, bi.getSpotLabels())
							end
						end
						function bi.addCurrentSpot()
							local bt = bh.getRoot()
							if not bt then
								bh.notify("Fishing", "No character root available", 3)
								return _F
							end
							local p = bt.Position
							local bu = bt.CFrame.LookVector
							local bw = _vn(bu.X, 0, bu.Z)
							if bw.Magnitude < 0.001 then
								bw = _vn(1, 0, 0)
							end
							local cf = _cf(p, p + bw.Unit)
							_tin(F.Spots, cf)
							F.SpotIndex = #F.Spots
							aZ.SavedFishCFrame = cf
							bi.saveSpotsToFile()
							bi.refreshSpotDropdown()
							bh.notify("Fishing", _sf("Saved spot #%d (%d total)", F.SpotIndex, #F.Spots), 3)
							return _T
						end
						function bi.clearAllSpots()
							table.clear(F.Spots)
							F.SpotIndex = 1
							F.CatchesAtSpot = 0
							aZ.SavedFishCFrame = nil
							if type(writefile) == "function" then
								_pc(writefile, a0, "")
							end
							bi.refreshSpotDropdown()
							bh.notify("Fishing", "Spots cleared", 2)
						end
						function bi.getCurrentSpot()
							if #F.Spots == 0 then
								bi.loadSpotsFromFile()
							end
							if #F.Spots == 0 then
								return aZ.SavedFishCFrame
							end
							if F.SpotIndex < 1 or F.SpotIndex > #F.Spots then
								F.SpotIndex = 1
							end
							return F.Spots[F.SpotIndex]
						end
						function bi.advanceSpot()
							if #F.Spots <= 1 then
								return bi.getCurrentSpot()
							end
							F.SpotIndex = (F.SpotIndex % #F.Spots) + 1
							F.CatchesAtSpot = 0
							local cf = F.Spots[F.SpotIndex]
							aZ.SavedFishCFrame = cf
							return cf
						end
						function bi.teleportToSpot(bt)
							local bu = bh.getRoot()
							if not bu then
								return _F
							end
							if bt and F.Spots[bt] then
								F.SpotIndex = bt
							end
							local cf = bi.getCurrentSpot()
							if not cf then
								bh.notify("Fishing", "No saved fishing spot yet", 3)
								return _F
							end
							F.FreezeCFrame = cf
							bu.AssemblyLinearVelocity = _V3.zero
							bu.AssemblyAngularVelocity = _V3.zero
							bu.CFrame = cf
							return _T
						end
						function bi.setFishFreeze(bt)
							if type(aW.toggleFishFreeze) == "function" then
								_pc(aW.toggleFishFreeze, bt)
							end
							if bt then
								local bu = bh.getRoot()
								if bu then
									F.FreezeCFrame = F.FreezeCFrame or bu.CFrame
								end
							else
								F.FreezeCFrame = nil
							end
						end
						function bi.findBobberPart()
							local bt = bh.getRoot()
							if not bt then
								return nil, math.huge
							end
							local bu = nil
							local bw = 60
							for _, bx in _ip(workspace:GetChildren()) do
								if bx:IsA("BasePart") and bx:FindFirstChild("AlignPosition") then
									local d = (bx.Position - bt.Position).Magnitude
									if d < bw then
										bw = d
										bu = bx
									end
								end
							end
							if not bu then
								for _, bx in _ip({ "Debris", "Effects", "Projectiles", "Fishing" }) do
									local by = workspace:FindFirstChild(bx)
									if by then
										for _, bz in _ip(by:GetDescendants()) do
											if bz:IsA("BasePart") then
												local bA = bz.Name:lower()
												if
													bz:FindFirstChild("AlignPosition")
													or bA:find("bobber")
													or bA:find("float")
													or bA:find("hook")
												then
													local d = (bz.Position - bt.Position).Magnitude
													if d < bw then
														bw = d
														bu = bz
													end
												end
											end
										end
									end
								end
							end
							return bu, bw
						end
						function bi.equipRod()
							if type(aW.equipFishingRod) == "function" then
								local ok, bt = _pc(aW.equipFishingRod)
								if ok and bt then
									return bt
								end
							end
							return bh.equipToolMatching({ "fishingrod", "fishing rod", "rod" }, 1.2)
						end
						function bi.inspectMinigameGui()
							local pg = bh.getPlayerGui()
							if not pg then
								return _F, _F
							end
							local bt = _F
							local bu = _F
							local bw = os.clock()
							for _, bx in _ip(pg:GetChildren()) do
								if bx:IsA("ScreenGui") and bx.Enabled ~= _F then
									local by = bx:FindFirstChild("Container")
									if by and by:IsA("GuiObject") and by.Visible then
										bu = _T
										local bz = by:FindFirstChild("Circle")
										local bA = bz and bz:FindFirstChild("KeyLabel")
										if
											bz
											and bA
											and bz.BackgroundTransparency ~= 1
											and bA.TextTransparency ~= 1
										then
											local bB = _ts(bA.Text or ""):gsub("%s+", "")
											local bC = bB ~= "" and Enum.KeyCode[bB] or nil
											if bC and (bw - F.LastKeyTapAt >= 0.14 or F.LastMinigameKey ~= bB) then
												F.LastKeyTapAt = bw
												F.LastMinigameKey = bB
												if bh.sendKeyTap(bC, 0.09) then
													bt = _T
												end
											end
										end
										local bB = by:FindFirstChild("Bar") or by:FindFirstChild("ReelBar")
										local bC = bB
											and (
												bB:FindFirstChild("Zone")
												or bB:FindFirstChild("Target")
												or bB:FindFirstChild("Green")
											)
										local bD = bB
											and (
												bB:FindFirstChild("Cursor")
												or bB:FindFirstChild("Indicator")
												or bB:FindFirstChild("Fish")
											)
										if bB and bC and bD and bC:IsA("GuiObject") and bD:IsA("GuiObject") then
											local bE = bD.AbsolutePosition.X + bD.AbsoluteSize.X * 0.5
											local bF = bC.AbsolutePosition.X + bC.AbsoluteSize.X * 0.5
											if bE < bF - 4 and bw - F.LastReelClickAt >= 0.06 then
												F.LastReelClickAt = bw
												bh.sendMouseClick(0, 0.05)
												bt = _T
											end
										end
									end
									local bz = bx.Name:lower()
									if bz:find("fish") or bz:find("reel") or bz:find("minigame") then
										for _, bA in _ip(bx:GetDescendants()) do
											if bA:IsA("GuiObject") and bA.Visible then
												if bA:IsA("TextButton") then
													local bB = bA.Name:lower()
													local bC = _ts(bA.Text or ""):lower()
													if
														bB:find("reel")
														or bB:find("fish")
														or bB:find("pull")
														or bC:find("click")
														or bC:find("reel")
													then
														bu = _T
														if bw - F.LastReelClickAt >= 0.08 then
															F.LastReelClickAt = bw
															if bh.clickGuiButton(bA) then
																bt = _T
															end
														end
													end
												elseif
													bA.Name == "KeyLabel"
													and bA:IsA("TextLabel")
													and bA.TextTransparency ~= 1
												then
													bu = _T
													local bB = _ts(bA.Text or ""):gsub("%s+", "")
													local bC = bB ~= "" and Enum.KeyCode[bB] or nil
													if bC and bw - F.LastKeyTapAt >= 0.14 then
														F.LastKeyTapAt = bw
														F.LastMinigameKey = bB
														if bh.sendKeyTap(bC, 0.09) then
															bt = _T
														end
													end
												end
											end
										end
									end
								end
							end
							F.MinigameActive = bu
							return bu, bt
						end
						function bi.countInventoryFish()
							local bt = 0
							local bp = bh.getBackpack()
							local ch = bh.getCharacter()
							local bu = {
								"fish",
								"salmon",
								"trout",
								"bass",
								"catfish",
								"carp",
								"pike",
								"perch",
								"tuna",
								"cod",
								"eel",
								"crab",
								"shrimp",
								"golden",
								"boot",
								"crab",
								"snapper",
								"sturgeon",
							}
							for _, bw in _ip({ bp, ch }) do
								if bw then
									for _, bx in _ip(bw:GetChildren()) do
										if bx:IsA("Tool") then
											local by = bx.Name:lower()
											if not by:find("rod") and not by:find("pick") and not by:find("axe") then
												for _, bz in _ip(bu) do
													if by:find(bz, 1, _T) then
														bt += 1
														break
													end
												end
											end
										end
									end
								end
							end
							return bt
						end
						function bi.findSellNPC()
							local bt = workspace:FindFirstChild("NPC") or workspace:FindFirstChild("NPCs")
							if not bt then
								return nil, nil
							end
							local bu = bh.trim(be("BWFishSellNPC", "Fisherman")):lower()
							local bw = bh.getRoot()
							local bx = nil
							local by = nil
							local bz = -1
							for _, bA in _ip(bt:GetChildren()) do
								if bA:IsA("Model") or bA:IsA("BasePart") then
									local bB = bA.Name:lower()
									local bC = _ts(bA:GetAttribute("NpcName") or ""):lower()
									local bD = 0
									if bu ~= "" and (bB:find(bu, 1, _T) or bC:find(bu, 1, _T)) then
										bD = 100
									elseif
										bB:find("fish")
										or bB:find("sell")
										or bB:find("merchant")
										or bB:find("vendor")
										or bB:find("buyer")
									then
										bD = 50
									end
									if bD > 0 then
										local bE = bh.getModelPart(bA)
										if bE then
											local bF = bw and ((bE.Position - bw.Position).Magnitude * 0.001) or 0
											if bD - bF > bz then
												bz = bD - bF
												bx = bA
												by = bE
											end
										end
									end
								end
							end
							return bx, by
						end
						function bi.tryAutoSell()
							local bt = os.clock()
							if bt - F.LastSellAt < 6 then
								return _F
							end
							local bu = _mx(1, _tn(be("BWFishSellThreshold", 10)) or 10)
							local bw = bi.countInventoryFish()
							if bw < bu then
								return _F
							end
							F.LastSellAt = bt
							F.Phase = "Selling Fish"
							local bx =
								bh.findRemoteByPatterns({ "sellfish", "sell_fish", "sellall", "sellitem", "merchant" })
							if bx then
								if bx:IsA("RemoteEvent") then
									_pc(bx.FireServer, bx, "All")
									_pc(bx.FireServer, bx)
									F.TotalSold += bw
									return _T
								elseif bx:IsA("RemoteFunction") then
									_pc(bx.InvokeServer, bx, "All")
									F.TotalSold += bw
									return _T
								end
							end
							local by, bz = bi.findSellNPC()
							local bA = bh.getRoot()
							if by and bz and bA then
								local bB = bA.CFrame
								local bC = be("FishFreeze", _F)
								if bC then
									bi.setFishFreeze(_F)
								end
								bA.CFrame = _cf(bz.Position + _vn(0, 3, 2), bz.Position)
								_tkw(0.25)
								bh.activateAny(by, _T)
								_tkw(0.35)
								local pg = bh.getPlayerGui()
								if pg then
									for _, bD in _ip(pg:GetDescendants()) do
										if bD:IsA("TextButton") and bD.Visible then
											local bE = _ts(bD.Text or ""):lower()
											if bE:find("sell all") or bE:find("sell fish") or bE == "sell" then
												bh.clickGuiButton(bD)
												_tkw(0.15)
											end
										end
									end
								end
								F.TotalSold += bw
								F.ReturningFromSell = _T
								local bD = bi.getCurrentSpot() or bB
								if bD then
									bA.CFrame = bD
									F.FreezeCFrame = bD
								end
								if bC then
									bi.setFishFreeze(_T)
								end
								return _T
							end
							return _F
						end
						function bi.step(dt)
							local bt = be("BWAutoFish", _F)
							if not bt then
								if F.Active then
									F.Active = _F
									F.Phase = "Idle"
									F.MinigameActive = _F
									F.BobberPart = nil
									F.LastBobberY = nil
								end
								return
							end
							if not bh.isPlayerAlive() then
								F.Phase = "Waiting Respawn"
								return
							end
							F.Active = _T
							local bu = os.clock()
							if be("FishFreeze", _F) and F.FreezeCFrame then
								local bw = bh.getRoot()
								if bw then
									bw.CFrame = F.FreezeCFrame
									bw.AssemblyLinearVelocity = _V3.zero
									bw.AssemblyAngularVelocity = _V3.zero
								end
							end
							if be("BWFishMinigameKeys", _T) then
								local bw, bx = bi.inspectMinigameGui()
								if bw then
									F.Phase = bx and "Solving Minigame" or "Minigame Active"
									F.BobberSeenAt = bu
									return
								end
							end
							if F.MinigameActive then
								F.MinigameActive = _F
								F.TotalCaught += 1
								F.CatchesAtSpot += 1
								F.BobberPart = nil
								F.LastBobberY = nil
								if be("BWFishAutoSell", _F) then
									_tks(bi.tryAutoSell)
								end
								if be("BWFishSpotRotate", _F) then
									local bw = _mx(1, _tn(be("BWFishCatchesPerSpot", 5)) or 5)
									if F.CatchesAtSpot >= bw then
										local bx = bi.advanceSpot()
										if bx then
											local by = bh.getRoot()
											if by then
												by.CFrame = bx
												F.FreezeCFrame = bx
											end
										end
									end
								end
							end
							local bw = bh.findToolMatching({ "fishingrod", "fishing rod", "rod" })
							if not bw then
								F.Phase = "No Rod"
								return
							end
							local ch = bh.getCharacter()
							if bw.Parent ~= ch then
								bw = bi.equipRod()
								if not bw then
									F.Phase = "Equipping Rod"
									return
								end
							end
							if be("BWFishBobberDetect", _T) then
								local bx = bi.findBobberPart()
								if bx then
									F.BobberPart = bx
									F.BobberSeenAt = bu
									F.Phase = "Waiting Bite"
									local y = bx.Position.Y
									if
										F.LastBobberY ~= nil
										and (F.LastBobberY - y) >= 0.45
										and bu - F.LastReelClickAt >= 0.35
									then
										F.LastReelClickAt = bu
										if bw:IsA("Tool") then
											_pc(bw.Activate, bw)
										end
										bh.sendMouseClick(0, 0.04)
									end
									F.LastBobberY = y
									local by = _mx(4, _tn(be("BWFishCastTimeout", 14)) or 14)
									if bu - F.LastCastAt > by then
										F.LastCastAt = bu
										F.LastBobberY = nil
										if bw:IsA("Tool") then
											_pc(bw.Activate, bw)
										end
									end
									return
								else
									F.BobberPart = nil
									F.LastBobberY = nil
								end
							end
							if be("BWFishAutoCast", _T) and bu - F.LastCastAt >= 1.1 then
								F.LastCastAt = bu
								F.Phase = "Casting"
								if bw:IsA("Tool") then
									_pc(bw.Activate, bw)
								end
								bh.sendMouseClick(0, 0.05)
							end
						end
					end
					do
						local M = RT.Mining
						local br = {
							"ore",
							"coal",
							"iron",
							"copper",
							"tin",
							"silver",
							"gold",
							"mithril",
							"platinum",
							"titanium",
							"ruby",
							"sapphire",
							"emerald",
							"diamond",
							"quartz",
							"amethyst",
							"crystal",
							"gem",
							"mineral",
							"vein",
							"rock",
							"boulder",
							"stone",
							"obsidian",
							"cobalt",
							"nickel",
						}
						local bs = {
							"Ores",
							"Rocks",
							"Mining",
							"Minerals",
							"MineralNodes",
							"Nodes",
							"ResourceNodes",
							"Gems",
							"Map",
							"Resources",
						}
						local function bt(bu)
							for _, bw in _ip({
								"OreHealth",
								"RockHealth",
								"MineHealth",
								"MiningHealth",
								"NodeHealth",
								"Health",
								"HP",
							}) do
								local v = bu:GetAttribute(bw)
								if type(v) == "number" then
									return v
								end
							end
							for _, bw in _ip({ "OreHealth", "RockHealth", "Health", "HP" }) do
								local bx = bu:FindFirstChild(bw)
								if bx and (bx:IsA("NumberValue") or bx:IsA("IntValue")) then
									return bx.Value
								end
							end
							return nil
						end
						local function bu(bw)
							if _tf(bw) ~= "Instance" or not bw.Parent then
								return _F
							end
							if not (bw:IsA("Model") or bw:IsA("BasePart")) then
								return _F
							end
							if bw:GetAttribute("TreeHealth") ~= nil then
								return _F
							end
							if bw:GetAttribute("Respawning") == _T or bw:GetAttribute("Depleted") == _T then
								return _F
							end
							local hp = bt(bw)
							if hp ~= nil then
								return hp > 0
							end
							local bx = bw.Name:lower()
							if bx:find("tree") or bx:find("wood") or bx:find("chest") then
								return _F
							end
							for _, kw in _ip(br) do
								if bx:find(kw, 1, _T) then
									local by = bh.getModelPart(bw)
									if by and by.Transparency < 0.85 then
										if
											bw:FindFirstChildWhichIsA("ProximityPrompt", _T)
											or bw:FindFirstChildWhichIsA("ClickDetector", _T)
											or bw:GetAttribute("OreType") ~= nil
											or bw:GetAttribute("Mineral") ~= nil
										then
											return _T
										end
									end
								end
							end
							return _F
						end
						function bj.findNearestOre()
							local bw = bh.getRoot()
							if not bw then
								return nil, nil, math.huge
							end
							local bx = _tn(be("BWMineMaxRange", 600)) or 600
							local by = be("BWMineOreFilter", { All = _T })
							local bz = os.clock()
							local bA = nil
							local bB = nil
							local bC = bx
							local bD = {}
							local function bE(bF)
								if bD[bF] or bh.isOnCooldown(bF, bz) then
									return
								end
								bD[bF] = _T
								if not bu(bF) then
									return
								end
								local bG = _ts(bF:GetAttribute("OreType") or bF:GetAttribute("Mineral") or bF.Name)
								if not bh.matchesMultiFilter(bG, by) then
									return
								end
								local bH = bh.getModelPart(bF)
								if not bH or bh.isFallenOut(bH.Position) then
									return
								end
								local d = (bH.Position - bw.Position).Magnitude
								if d < bC then
									bC = d
									bA = bF
									bB = bH
								end
							end
							for _, bF in _ip(bs) do
								local bG = workspace:FindFirstChild(bF)
								if bG then
									for _, bH in _ip(bG:GetDescendants()) do
										bE(bH)
									end
								end
							end
							if not bA then
								for _, bF in _ip(workspace:GetDescendants()) do
									if (bF:IsA("Model") or bF:IsA("BasePart")) and not bD[bF] then
										if
											bF:GetAttribute("OreHealth") ~= nil
											or bF:GetAttribute("RockHealth") ~= nil
											or bF:GetAttribute("MineHealth") ~= nil
										then
											bE(bF)
										end
									end
								end
							end
							return bA, bB, bC
						end
						function bj.step(dt)
							local bw = be("BWMineAuto", _F)
							if not bw then
								if M.Active then
									M.Active = _F
									M.CurrentNode = nil
									M.CurrentPart = nil
									if M.NoclipActive then
										M.NoclipActive = _F
										if not be("Noclip", _F) and not be("BWTreeFarm", _F) then
											bh.setCharacterNoclip(_F)
										end
									end
								end
								return
							end
							if not bh.isPlayerAlive() then
								return
							end
							M.Active = _T
							if not M.NoclipActive then
								M.NoclipActive = _T
								bh.setCharacterNoclip(_T)
							end
							bh.setCharacterNoclip(_T)
							if be("BWMineAutoEquip", _T) then
								local bx = bh.findToolMatching({ "pickaxe", "pick", "drill", "hammer" })
								local ch = bh.getCharacter()
								if bx and ch and bx.Parent ~= ch then
									bh.equipToolMatching({ "pickaxe", "pick", "drill", "hammer" }, 0.35)
								end
							end
							local bx = M.CurrentNode
							local by = M.CurrentPart
							if not bx or not bx.Parent or not bu(bx) or not by or not by.Parent then
								if bx and (not bx.Parent or not bu(bx)) then
									M.MinedCount += 1
								end
								bx, by = bj.findNearestOre()
								M.CurrentNode = bx
								M.CurrentPart = by
							end
							if not bx or not by then
								return
							end
							local bz = _tn(be("BWMineFloatOffset", -3.5)) or -3.5
							local bA = by.Position + _vn(0, bz, 0)
							local bB = _cf(bA, by.Position)
							local bC = be("BWMineMoveMode", "Glide")
							local bD = _tn(be("BWMineGlideSpeed", 85)) or 85
							local bE = bh.moveToCFrame(bB, bC, bD, dt)
							local bF = bh.getRoot()
							if bF and (bE or (bF.Position - by.Position).Magnitude <= 14) then
								local bG = os.clock()
								local bH = _mx(0.08, _tn(be("BWMineSwingDelay", 0.22)) or 0.22)
								if bG - M.LastSwingAt >= bH then
									M.LastSwingAt = bG
									if not bh.activateAny(bx, _F) then
										local bI = bh.getEquippedTool()
										if bI then
											_pc(bI.Activate, bI)
										end
										bh.sendMouseClick(0, 0.04)
									end
									local hp = bt(bx)
									if hp == nil then
										bh.setCooldown(bx, 1.5)
									end
								end
							end
						end
					end
					do
						local W = RT.Woodcutting
						local br = {
							"oak",
							"pine",
							"birch",
							"cedar",
							"redwood",
							"willow",
							"deadwood",
							"cactus",
							"palm",
							"maple",
							"tree",
						}
						local function bs(bt)
							local hp = bt:GetAttribute("TreeHealth")
							if type(hp) == "number" then
								return hp
							end
							local bu = bt:FindFirstChild("TreeHealth")
							if bu and (bu:IsA("NumberValue") or bu:IsA("IntValue")) then
								return bu.Value
							end
							return nil
						end
						function bk.findNearestTree()
							local bt = bh.getRoot()
							if not bt then
								return nil, nil, math.huge
							end
							local bu = _tn(be("BWTreeMaxRange", 750)) or 750
							local bw = be("BWTreeTypeFilter", { All = _T })
							local bx = nil
							local by = nil
							local bz = bu
							for _, bA in _ip(workspace:GetDescendants()) do
								if bA:IsA("Model") or bA:IsA("BasePart") then
									local hp = bs(bA)
									if hp ~= nil and hp > 0 then
										local bB = _ts(bA:GetAttribute("TreeType") or bA.Name)
										if bh.matchesMultiFilter(bB, bw) then
											local bC = bh.getModelPart(bA)
											if bC and not bh.isFallenOut(bC.Position) then
												local d = (bC.Position - bt.Position).Magnitude
												if d < bz then
													bz = d
													bx = bA
													by = bC
												end
											end
										end
									end
								end
							end
							if not bx and type(aW.findNearestHealthyTree) == "function" then
								local ok, t, p = _pc(aW.findNearestHealthyTree, bt.Position)
								if ok and t and p then
									return t, p, (p.Position - bt.Position).Magnitude
								end
							end
							return bx, by, bz
						end
						function bk.collectNearbyLogs()
							if not be("BWTreeCollectLogs", _T) then
								return
							end
							local bt = bh.getRoot()
							if not bt then
								return
							end
							local bu = os.clock()
							for _, bw in _ip(workspace:GetChildren()) do
								if not bh.isOnCooldown(bw, bu) then
									local bx = bw.Name:lower()
									if bx:find("log") or bx:find("wood") or bx:find("plank") or bx:find("timber") then
										local by = bh.getModelPart(bw)
										if by and (by.Position - bt.Position).Magnitude <= 35 then
											if not bh.activateAny(bw, _T) then
												bh.fireTouch(bw)
											end
											bh.setCooldown(bw, 1.0)
										end
									end
								end
							end
						end
						function bk.step(dt)
							local bt = be("BWTreeFarm", _F)
							if not bt then
								if W.Active then
									W.Active = _F
									W.CurrentTree = nil
									W.CurrentPart = nil
									if W.FloatBound then
										W.FloatBound = _F
										if type(aW.clearTreeFloat) == "function" then
											_pc(aW.clearTreeFloat)
										else
											bh.setCharacterNoclip(_F)
										end
									end
								end
								return
							end
							if not bh.isPlayerAlive() then
								return
							end
							W.Active = _T
							W.FloatBound = _T
							bh.setCharacterNoclip(_T)
							if be("BWTreeAutoEquipAxe", _T) then
								local bu = bh.findToolMatching({ "axe", "hatchet", "saw", "lumber" })
								local ch = bh.getCharacter()
								if bu and ch and bu.Parent ~= ch then
									bh.equipToolMatching({ "axe", "hatchet", "saw", "lumber" }, 0.35)
								end
							end
							local bu = W.CurrentTree
							local bw = W.CurrentPart
							local hp = bu and bu.Parent and bs(bu) or nil
							if not bu or not bu.Parent or not hp or hp <= 0 or not bw or not bw.Parent then
								if bu and (not bu.Parent or (hp ~= nil and hp <= 0)) then
									W.ChoppedCount += 1
									bk.collectNearbyLogs()
								end
								bu, bw = bk.findNearestTree()
								W.CurrentTree = bu
								W.CurrentPart = bw
							end
							if not bu or not bw then
								return
							end
							local bx = _ts(be("BWTreeApproachMode", "Below Float"))
							local by = _tn(be("TreeFloatOffset", -4)) or -4
							local bz = _vn(0, by, 0)
							if bx == "Side Orbit" then
								local bA = os.clock() * 2.2
								bz = _vn(math.cos(bA) * 4.5, _mx(-2, by), math.sin(bA) * 4.5)
							elseif bx == "Top Perch" then
								bz = _vn(0, _ma(by) + 6, 0)
							end
							local bA = _cf(bw.Position + bz, bw.Position)
							local bB = _tn(be("BWTreeGlideSpeed", 90)) or 90
							local bC = bh.getRoot()
							if bC then
								if (bC.Position - bA.Position).Magnitude > 40 and bx ~= "Instant" then
									bh.moveToCFrame(bA, "Glide", bB, dt)
								else
									bC.CFrame = bA
									bC.AssemblyLinearVelocity = _V3.zero
									bC.AssemblyAngularVelocity = _V3.zero
								end
							end
							local bD = os.clock()
							if bD - W.LastChopAt >= 0.14 then
								W.LastChopAt = bD
								local bE = bh.getEquippedTool()
								if bE then
									_pc(bE.Activate, bE)
								end
								bh.activateAny(bu, _F)
							end
						end
					end
					do
						local C = RT.Crops
						local br = {
							"Crops",
							"Plants",
							"Herbs",
							"Ingredients",
							"Forage",
							"Gatherables",
							"Bushes",
							"Farms",
							"Flowers",
							"Shrooms",
						}
						local bs = {
							"crop",
							"wheat",
							"corn",
							"herb",
							"plant",
							"berry",
							"berries",
							"mushroom",
							"shroom",
							"cactus",
							"flower",
							"clover",
							"root",
							"leaf",
							"spice",
							"apple",
							"fruit",
							"barrel",
							"water",
							"cotton",
							"tobacco",
							"indigo",
							"agave",
							"peppers",
							"ingredient",
						}
						local function bt(bu)
							if _tf(bu) ~= "Instance" or not bu.Parent then
								return _F
							end
							if not (bu:IsA("Model") or bu:IsA("BasePart")) then
								return _F
							end
							if bu:GetAttribute("TreeHealth") ~= nil or bu:GetAttribute("OreHealth") ~= nil then
								return _F
							end
							if bu:GetAttribute("Harvested") == _T or bu:GetAttribute("Picked") == _T then
								return _F
							end
							local bw = bu:GetAttribute("Ripe")
							if bw == _F then
								return _F
							end
							local bx = bu:GetAttribute("Grown")
							if bx == _F then
								return _F
							end
							local by = bh.getModelPart(bu)
							if not by or by.Transparency >= 0.9 then
								return _F
							end
							if
								bu:FindFirstChildWhichIsA("ProximityPrompt", _T)
								or bu:FindFirstChildWhichIsA("ClickDetector", _T)
								or bu:GetAttribute("Harvestable") == _T
								or bu:GetAttribute("CropType") ~= nil
							then
								return _T
							end
							return _F
						end
						function bl.findNearestCrop()
							local bu = bh.getRoot()
							if not bu then
								return nil, nil, math.huge
							end
							local bw = _tn(be("BWCropMaxRange", 500)) or 500
							local bx = be("BWCropFilter", { All = _T })
							local by = os.clock()
							local bz = nil
							local bA = nil
							local bB = bw
							local bC = {}
							local function bD(bE)
								if bC[bE] or bh.isOnCooldown(bE, by) then
									return
								end
								bC[bE] = _T
								if not bt(bE) then
									return
								end
								local bF = bE.Name:lower()
								local bG = _ts(bE:GetAttribute("CropType") or bE:GetAttribute("Ingredient") or bE.Name)
								if not bh.matchesMultiFilter(bG, bx) then
									return
								end
								local bH = bh.getModelPart(bE)
								if not bH or bh.isFallenOut(bH.Position) then
									return
								end
								local d = (bH.Position - bu.Position).Magnitude
								if d < bB then
									bB = d
									bz = bE
									bA = bH
								end
							end
							for _, bE in _ip(br) do
								local bF = workspace:FindFirstChild(bE)
								if bF then
									for _, bG in _ip(bF:GetDescendants()) do
										bD(bG)
									end
								end
							end
							if not bz then
								for _, bE in _ip(workspace:GetDescendants()) do
									if
										(bE:IsA("ProximityPrompt") or bE:IsA("ClickDetector"))
										and bE.Parent
										and not bC[bE.Parent]
									then
										local bF = bE.Parent
										local bG = bF:IsA("BasePart")
												and bF.Parent
												and bF.Parent:IsA("Model")
												and bF.Parent
											or bF
										local bH = bG.Name:lower()
										for _, kw in _ip(bs) do
											if bH:find(kw, 1, _T) then
												bD(bG)
												break
											end
										end
									end
								end
							end
							return bz, bA, bB
						end
						function bl.step(dt)
							local bu = be("BWCropAuto", _F)
							if not bu then
								if C.Active then
									C.Active = _F
									C.CurrentCrop = nil
									C.CurrentPart = nil
								end
								return
							end
							if not bh.isPlayerAlive() then
								return
							end
							C.Active = _T
							local bw = C.CurrentCrop
							local bx = C.CurrentPart
							local by = os.clock()
							if not bw or not bw.Parent or bh.isOnCooldown(bw, by) or not bx or not bx.Parent then
								bw, bx = bl.findNearestCrop()
								C.CurrentCrop = bw
								C.CurrentPart = bx
							end
							if not bw or not bx then
								return
							end
							local bz = _cf(bx.Position + _vn(0, 3, 0), bx.Position)
							local bA = be("BWCropMoveMode", "Glide")
							local bB = bh.moveToCFrame(bz, bA, 90, dt)
							local bC = bh.getRoot()
							if bC and (bB or (bC.Position - bx.Position).Magnitude <= 14) then
								local bD = _mx(0.1, _tn(be("BWCropDelay", 0.3)) or 0.3)
								if by - C.LastGatherAt >= bD then
									C.LastGatherAt = by
									if bh.activateAny(bw, _T) then
										C.GatheredCount += 1
										bh.setCooldown(bw, 4.0)
										C.CurrentCrop = nil
										C.CurrentPart = nil
									else
										local bE = bh.getEquippedTool()
										if bE then
											_pc(bE.Activate, bE)
										end
										bh.setCooldown(bw, 1.5)
									end
								end
							end
						end
					end
					do
						local CH = RT.Chests
						local DR = RT.Drops
						local PD = RT.Pads
						local br = { "chest", "crate", "strongbox", "vault", "lockbox", "supply", "coffer" }
						local bs = {
							"coin",
							"gold",
							"cash",
							"money",
							"bag",
							"loot",
							"drop",
							"pouch",
							"gem",
							"ore",
							"ingot",
							"feather",
							"pelt",
							"meat",
						}
						local function bt(bu)
							if _tf(bu) ~= "Instance" or not bu.Parent then
								return _F
							end
							if bu:GetAttribute("Opened") == _T or bu:GetAttribute("Looted") == _T then
								return _F
							end
							local bw = bu:GetAttribute("Active")
							if bw == _F then
								return _F
							end
							local bx = bu:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if bx then
								return bx.Enabled
							end
							local by = bu:FindFirstChildWhichIsA("ClickDetector", _T)
							if by then
								return _T
							end
							return _F
						end
						function bm.collectChests(dt)
							local bu = be("AutoChest", _F)
							local bw = be("BWChestTeleport", _F)
							if not bu and not bw then
								return
							end
							local bx = bh.getRoot()
							if not bx then
								return
							end
							local by = os.clock()
							local bz = _mx(0.2, _tn(be("BWChestDelay", 0.75)) or 0.75)
							if by - CH.LastScanAt < bz then
								return
							end
							CH.LastScanAt = by
							local bA = _tn(be("BWIKRange", 20)) or 20
							local bB = {}
							local bC = workspace:FindFirstChild("Chests")
							if bC then
								for _, bD in _ip(bC:GetChildren()) do
									if not bh.isOnCooldown(bD, by) and bt(bD) then
										local bE = bh.getModelPart(bD)
										if bE and not bh.isFallenOut(bE.Position) then
											_tin(
												bB,
												{ inst = bD, part = bE, dist = (bE.Position - bx.Position).Magnitude }
											)
										end
									end
								end
							else
								for _, bD in _ip(workspace:GetDescendants()) do
									if (bD:IsA("Model") or bD:IsA("BasePart")) and not bh.isOnCooldown(bD, by) then
										local bE = bD.Name:lower()
										for _, bF in _ip(br) do
											if bE:find(bF, 1, _T) and bt(bD) then
												local bG = bh.getModelPart(bD)
												if bG and not bh.isFallenOut(bG.Position) then
													_tin(
														bB,
														{ inst = bD, part = bG, dist = (bG.Position - bx.Position).Magnitude }
													)
												end
												break
											end
										end
									end
								end
							end
							if #bB == 0 then
								return
							end
							table.sort(bB, function(a, b)
								return a.dist < b.dist
							end)
							for _, bD in _ip(bB) do
								if bD.dist <= bA then
									if bh.activateAny(bD.inst, _T) then
										CH.OpenedCount += 1
										bh.setCooldown(bD.inst, 3.0)
									end
								elseif bw and by - CH.LastTeleportAt >= bz then
									CH.LastTeleportAt = by
									bx.CFrame = _cf(bD.part.Position + _vn(0, 3, 0))
									bx.AssemblyLinearVelocity = _V3.zero
									_tkd(0.12, function()
										if bD.inst and bD.inst.Parent then
											if bh.activateAny(bD.inst, _T) then
												CH.OpenedCount += 1
												bh.setCooldown(bD.inst, 3.0)
											end
										end
									end)
									break
								end
							end
						end
						function bm.collectNearbyDrops()
							if not be("BWAutoCollectDrops", _F) then
								return
							end
							local bu = bh.getRoot()
							if not bu then
								return
							end
							local bw = _tn(be("BWDropCollectRange", 45)) or 45
							local bx = os.clock()
							local by = { workspace }
							for _, bz in _ip({ "Drops", "Loot", "Debris", "Items", "Pickups" }) do
								local f = workspace:FindFirstChild(bz)
								if f then
									_tin(by, f)
								end
							end
							local bz = {}
							for _, bA in _ip(by) do
								for _, bB in _ip(bA:GetChildren()) do
									if not bz[bB] and not bh.isOnCooldown(bB, bx) then
										bz[bB] = _T
										local bC = _F
										local bD = bB.Name:lower()
										if bA ~= workspace then
											bC = bB:IsA("BasePart") or bB:IsA("Model") or bB:IsA("Tool")
										else
											if bB:IsA("Tool") or bB:FindFirstChildWhichIsA("TouchTransmitter", _T) then
												bC = _T
											else
												for _, bE in _ip(bs) do
													if bD:find(bE, 1, _T) then
														bC = _T
														break
													end
												end
											end
										end
										if bC and not a3:GetPlayerFromCharacter(bB) then
											local bE = bh.getModelPart(bB)
											if
												bE
												and (bE.Position - bu.Position).Magnitude <= bw
												and not bh.isFallenOut(bE.Position)
											then
												if bh.activateAny(bB, _T) or bh.fireTouch(bB) then
													DR.CollectedCount += 1
													bh.setCooldown(bB, 1.5)
												end
											end
										end
									end
								end
							end
						end
						function bm.refreshPurchasePads()
							table.clear(PD.AvailableNames)
							table.clear(PD.PadByLabel)
							local bu = workspace:FindFirstChild("PurchasePads")
							if bu then
								for _, bw in _ip(bu:GetChildren()) do
									local bx = bw.Name
									if PD.PadByLabel[bx] then
										bx = bw.Name .. " [" .. _ts(#PD.AvailableNames + 1) .. "]"
									end
									PD.PadByLabel[bx] = bw
									_tin(PD.AvailableNames, bx)
									if type(aW.PurchasePadMap) == "table" then
										aW.PurchasePadMap[bx] = bw
									end
								end
							end
							table.sort(PD.AvailableNames)
							if aX and aX.Options then
								if
									aX.Options.BWPurchaseSelect
									and type(aX.Options.BWPurchaseSelect.SetValues) == "function"
								then
									_pc(
										aX.Options.BWPurchaseSelect.SetValues,
										aX.Options.BWPurchaseSelect,
										PD.AvailableNames
									)
								end
								if
									aX.Options.BWAutoBuySelect
									and type(aX.Options.BWAutoBuySelect.SetValues) == "function"
								then
									_pc(
										aX.Options.BWAutoBuySelect.SetValues,
										aX.Options.BWAutoBuySelect,
										PD.AvailableNames
									)
								end
							end
							return PD.AvailableNames
						end
						function bm.bindPurchasePadWatcher()
							if PD.WatcherBound then
								return
							end
							local bu = workspace:FindFirstChild("PurchasePads")
							if not bu then
								return
							end
							PD.WatcherBound = _T
							bm.refreshPurchasePads()
							local c1 = bu.ChildAdded:Connect(function()
								_tkw(0.35)
								bm.refreshPurchasePads()
							end)
							local c2 = bu.ChildRemoved:Connect(function()
								_tkw(0.35)
								bm.refreshPurchasePads()
							end)
							_tin(RT.ModuleConns, c1)
							_tin(RT.ModuleConns, c2)
						end
						function bm.activatePad(bu)
							local bw = PD.PadByLabel[bu]
								or (type(aW.PurchasePadMap) == "table" and aW.PurchasePadMap[bu])
							if not bw or not bw.Parent then
								return _F
							end
							local bx = be("BWAutoBuyTouchFallback", _T)
							if bh.activateAny(bw, bx) then
								PD.BoughtCount += 1
								return _T
							end
							return _F
						end
						function bm.buySelectedPadOnce()
							local bu = be("BWPurchaseSelect", "")
							if
								aX
								and aX.Options
								and aX.Options.BWPurchaseSelect
								and aX.Options.BWPurchaseSelect.Value ~= nil
							then
								bu = aX.Options.BWPurchaseSelect.Value
							end
							local bw = bu
							if type(bu) == "table" then
								bw = next(bu)
							end
							if type(bw) ~= "string" or bw == "" then
								bh.notify("Purchase Pads", "Select a purchase pad first", 3)
								return _F
							end
							if bm.activatePad(bw) then
								bh.notify("Purchase Pads", "Purchased: " .. bw, 2.5)
								return _T
							end
							bh.notify("Purchase Pads", "Could not trigger pad: " .. bw, 3)
							return _F
						end
						function bm.buyAllSelectedPads()
							local bu = be("BWAutoBuySelect", {})
							if
								aX
								and aX.Options
								and aX.Options.BWAutoBuySelect
								and type(aX.Options.BWAutoBuySelect.Value) == "table"
							then
								bu = aX.Options.BWAutoBuySelect.Value
							end
							if type(bu) ~= "table" or not next(bu) then
								return 0
							end
							local bw = 0
							for bx, on in _pr(bu) do
								if on and bm.activatePad(bx) then
									bw += 1
								end
							end
							return bw
						end
					end
					do
						local MH = RT.MobHunt
						local br =
							{ "Entities", "Mobs", "Enemies", "NPCs", "NPC", "Bosses", "Bandits", "Wildlife", "Animals" }
						local bs = {
							"boss",
							"warden",
							"captain",
							"marshal",
							"cleric",
							"chief",
							"duke",
							"lord",
							"king",
							"leader",
							"bounty",
							"outlaw",
						}
						local function bt(bu)
							local bw = bu:GetAttribute("npcid") or bu:GetAttribute("npcId") or bu:GetAttribute("NpcId")
							local bx = bu:GetAttribute("NpcName") or bu:GetAttribute("DisplayName") or bu.Name
							return _ts(bx or bu.Name), bw
						end
						local function bu(bw)
							local bx = bw.Name:lower()
							local by = _ts(bw:GetAttribute("NpcName") or ""):lower()
							local bz = {
								"shop",
								"merchant",
								"vendor",
								"bank",
								"blacksmith",
								"fisherman",
								"doctor",
								"healer",
								"quest",
								"trainer",
								"clerk",
								"tailor",
								"stable",
							}
							for _, bA in _ip(bz) do
								if bx:find(bA, 1, _T) or by:find(bA, 1, _T) then
									return _T
								end
							end
							if
								bw:FindFirstChildWhichIsA("ProximityPrompt", _T)
								and not bw:FindFirstChildOfClass("Humanoid")
							then
								return _T
							end
							if
								bw:GetAttribute("Friendly") == _T
								or bw:GetAttribute("Shop") == _T
								or bw:GetAttribute("IsShop") == _T
							then
								return _T
							end
							return _F
						end
						function bn.isValidMob(bw)
							if _tf(bw) ~= "Instance" or not bw.Parent or not bw:IsA("Model") then
								return _F
							end
							if a3 and a3:GetPlayerFromCharacter(bw) then
								return _F
							end
							if bu(bw) then
								return _F
							end
							local bx = bw:FindFirstChildOfClass("Humanoid")
							if not bx or bx.Health <= 0 then
								return _F
							end
							local by = bh.getModelPart(bw)
							if not by or bh.isFallenOut(by.Position) then
								return _F
							end
							return _T
						end
						function bn.isBossOrBounty(bw, bx)
							local by = bw.Name:lower()
							local bz = _ts(bw:GetAttribute("NpcName") or ""):lower()
							local bA = bw:GetAttribute("Bounty") ~= nil or bw:GetAttribute("IsBounty") == _T
							local bB = bw:GetAttribute("IsBoss") == _T or bw:GetAttribute("Boss") == _T
							if not bB then
								local bC = _tn(be("BWMobBossHPThreshold", 450)) or 450
								if bx and bx.MaxHealth >= bC then
									bB = _T
								end
							end
							if not bB then
								for _, bC in _ip(bs) do
									if by:find(bC, 1, _T) or bz:find(bC, 1, _T) then
										bB = _T
										break
									end
								end
							end
							return bB, bA
						end
						function bn.scanMobs(bw)
							local bx = bh.getRoot()
							if not bx then
								return {}
							end
							local by = _tn(bw or be("BWMobMaxRange", 800)) or 800
							local bz = bh.trim(be("BWMobNameFilter", "")):lower()
							local bA = {}
							local bB = {}
							for _, bC in _ip(br) do
								local bD = workspace:FindFirstChild(bC)
								if bD then
									for _, bE in _ip(bD:GetChildren()) do
										if not bB[bE] and bn.isValidMob(bE) then
											bB[bE] = _T
											local bF = bE:FindFirstChildOfClass("Humanoid")
											local bG = bh.getModelPart(bE)
											local bH, bI = bt(bE)
											local bJ = (bG.Position - bx.Position).Magnitude
											local bK = _T
											if bz ~= "" then
												bK = bH:lower():find(bz, 1, _T) ~= nil
													or bE.Name:lower():find(bz, 1, _T) ~= nil
											end
											if bK and bJ <= by then
												local bL, bM = bn.isBossOrBounty(bE, bF)
												_tin(
													bA,
													{
														model = bE,
														humanoid = bF,
														part = bG,
														dist = bJ,
														hp = bF.Health,
														maxHp = bF.MaxHealth,
														name = bH,
														npcId = bI,
														isBoss = bL,
														isBounty = bM,
													}
												)
											end
										end
									end
								end
							end
							return bA
						end
						function bn.selectBestMob(bw)
							if #bw == 0 then
								return nil
							end
							local bx = _ts(be("BWMobTargetPriority", "Nearest"))
							table.sort(bw, function(a, b)
								if bx == "Lowest HP" then
									if _ma(a.hp - b.hp) > 1 then
										return a.hp < b.hp
									end
								elseif bx == "Boss Priority" then
									if a.isBoss ~= b.isBoss then
										return a.isBoss
									end
								elseif bx == "Bounty Target" then
									if a.isBounty ~= b.isBounty then
										return a.isBounty
									end
									if a.isBoss ~= b.isBoss then
										return a.isBoss
									end
								end
								return a.dist < b.dist
							end)
							return bw[1]
						end
						function bn.clearEntityClutter()
							local bw = workspace:FindFirstChild("Entities")
							if not bw then
								return 0
							end
							local bx = 0
							for _, by in _ip(bw:GetChildren()) do
								if by.Name == "Owng" then
									_pc(by.Destroy, by)
									bx += 1
								end
							end
							MH.ClutterRemoved += bx
							return bx
						end
						function bn.bindEntityWatcher()
							if MH.EntityWatcherBound then
								return
							end
							local bw = workspace:FindFirstChild("Entities")
							if not bw then
								return
							end
							MH.EntityWatcherBound = _T
							local bx = bw.ChildAdded:Connect(function(by)
								if be("BWMobClearClutter", _F) and by and by.Name == "Owng" then
									_tkw(0.1)
									if by.Parent then
										_pc(by.Destroy, by)
										MH.ClutterRemoved += 1
									end
								end
							end)
							_tin(RT.ModuleConns, bx)
						end
						function bn.computeAttackCFrame(bw, dt)
							local bx = bw.part
							local by = _ts(be("BWMobPositionMode", "Behind"))
							local bz = _mx(1, _tn(be("BWMobDistance", 7)) or 7)
							local bA = _tn(be("BWMobHeight", 1.5)) or 1.5
							local bB = bx.Position
							local bC
							if by == "Above" then
								bC = bB + _vn(0, _mx(4, bz + bA), 0)
							elseif by == "Below" then
								bC = bB - _vn(0, _mx(4, bz), 0)
							elseif by == "Orbit" then
								MH.OrbitAngle = (MH.OrbitAngle + (dt or 0.016) * 3.4) % (math.pi * 2)
								bC = bB + _vn(math.cos(MH.OrbitAngle) * bz, bA, math.sin(MH.OrbitAngle) * bz)
							else
								bC = (bx.CFrame * _cf(0, bA, bz)).Position
							end
							return _cf(bC, bB)
						end
						function bn.step(dt)
							if be("BWMobClearClutter", _F) then
								bn.bindEntityWatcher()
								bn.clearEntityClutter()
							end
							local bw = be("BWMobFarm", _F)
							if not bw then
								if MH.Active then
									MH.Active = _F
									MH.CurrentTarget = nil
									if MH.NoclipActive then
										MH.NoclipActive = _F
										if
											not be("Noclip", _F)
											and not be("BWTreeFarm", _F)
											and not be("BWMineAuto", _F)
										then
											bh.setCharacterNoclip(_F)
										end
									end
								end
								return
							end
							if not bh.isPlayerAlive() then
								return
							end
							MH.Active = _T
							if not MH.NoclipActive then
								MH.NoclipActive = _T
								bh.setCharacterNoclip(_T)
							end
							bh.setCharacterNoclip(_T)
							if be("BWMobAutoEquip", _T) then
								local bx = bh.getEquippedTool()
								if not bx then
									bh.equipToolMatching(
										{
											"sword",
											"saber",
											"katana",
											"knife",
											"dagger",
											"revolver",
											"rifle",
											"pistol",
											"shotgun",
											"gun",
											"bow",
											"staff",
											"cleric",
											"axe",
										},
										0.35
									)
								end
							end
							local bx = MH.CurrentTarget
							if not bx or not bn.isValidMob(bx.model) then
								if bx and bx.model then
									MH.KillsCount += 1
								end
								local by = bn.scanMobs()
								bx = bn.selectBestMob(by)
								MH.CurrentTarget = bx
							else
								local by = bh.getModelPart(bx.model)
								local bz = bx.model:FindFirstChildOfClass("Humanoid")
								local bA = bh.getRoot()
								if by and bz and bA then
									bx.part = by
									bx.humanoid = bz
									bx.hp = bz.Health
									bx.dist = (by.Position - bA.Position).Magnitude
								end
							end
							if not bx or not bx.part then
								return
							end
							local by = bn.computeAttackCFrame(bx, dt)
							local bz = _tn(be("BWMobGlideSpeed", 95)) or 95
							local bA = bh.getRoot()
							if bA then
								if (bA.Position - by.Position).Magnitude > 22 then
									bh.moveToCFrame(by, "Glide", bz, dt)
								else
									bA.CFrame = by
									bA.AssemblyLinearVelocity = _V3.zero
									bA.AssemblyAngularVelocity = _V3.zero
								end
							end
							local bB = os.clock()
							if
								bA
								and (bA.Position - bx.part.Position).Magnitude <= (_tn(be("BWMobDistance", 7)) or 7) + 8
							then
								if be("BWMobAutoM1", _T) and bB - MH.LastAttackAt >= 0.16 then
									MH.LastAttackAt = bB
									local bC = bh.getEquippedTool()
									if bC then
										_pc(bC.Activate, bC)
									end
									bh.sendMouseClick(0, 0.04)
								end
								if be("BWMobAutoSkills", _F) and bB - MH.LastAbilityAt >= 0.9 then
									MH.LastAbilityAt = bB
									local bC = { Enum.KeyCode.Z, Enum.KeyCode.X, Enum.KeyCode.C, Enum.KeyCode.E }
									local bD = bC[((_mf(bB * 2)) % #bC) + 1]
									bh.sendKeyTap(bD, 0.06)
								end
							end
						end
					end
					do
						local CB = RT.Combat
						local function br(bs)
							if not bs then
								return _F
							end
							local bt = aW.WhitelistMap
							if type(bt) == "table" and bt[bs.Name:lower()] then
								return _T
							end
							return _F
						end
						local function bs(bt, bu)
							if not bt then
								return nil
							end
							if bu == "Head" then
								return bt:FindFirstChild("Head")
									or bt:FindFirstChild("HumanoidRootPart")
									or bt.PrimaryPart
							elseif bu == "Torso" then
								return bt:FindFirstChild("UpperTorso")
									or bt:FindFirstChild("Torso")
									or bt:FindFirstChild("HumanoidRootPart")
							elseif bu == "HumanoidRootPart" then
								return bt:FindFirstChild("HumanoidRootPart") or bt.PrimaryPart
							end
							return bt:FindFirstChild("Head")
								or bt:FindFirstChild("HumanoidRootPart")
								or bh.getModelPart(bt)
						end
						function bo.hasLineOfSight(bt, bu, bw)
							if not be("BWAimWallCheck", _T) then
								return _T
							end
							local bx = workspace.CurrentCamera
							if not bx or not bu then
								return _F
							end
							local by = _RP.new()
							by.FilterType = Enum.RaycastFilterType.Exclude
							local bz = {}
							local bA = bh.getCharacter()
							if bA then
								_tin(bz, bA)
							end
							by.FilterDescendantsInstances = bz
							local bB = bu.Position - bt
							local bC = workspace:Raycast(bt, bB, by)
							if not bC then
								return _T
							end
							return bC.Instance and (bC.Instance == bu or bC.Instance:IsDescendantOf(bw))
						end
						function bo.getBestAimTarget()
							local bt = workspace.CurrentCamera
							local bu = bh.getRoot()
							if not bt or not bu then
								return nil, nil
							end
							local bw = _tn(be("BWAimFOV", 180)) or 180
							local bx = _ts(be("BWAimTargetPart", "Head"))
							local by = a6 and a6:GetMouseLocation()
								or _v2(bt.ViewportSize.X * 0.5, bt.ViewportSize.Y * 0.5)
							local bz = math.huge
							local bA = nil
							local bB = nil
							local function bC(bD)
								if not bD or not bD.Parent then
									return
								end
								local bE = bD:FindFirstChildOfClass("Humanoid")
								if not bE or bE.Health <= 0 then
									return
								end
								local bF = bs(bD, bx)
								if not bF or bh.isFallenOut(bF.Position) then
									return
								end
								local bG, bH = bt:WorldToViewportPoint(bF.Position)
								if not bH or bG.Z <= 0 then
									return
								end
								local bI = (_v2(bG.X, bG.Y) - by).Magnitude
								if bI > bw then
									return
								end
								if not bo.hasLineOfSight(bt.CFrame.Position, bF, bD) then
									return
								end
								if bI < bz then
									bz = bI
									bA = bD
									bB = bF
								end
							end
							if be("BWAimTargetMobs", _T) then
								local bD = bn.scanMobs(1200)
								for _, bE in _ip(bD) do
									bC(bE.model)
								end
							end
							if be("BWAimTargetPlayers", _F) and a3 then
								for _, bD in _ip(a3:GetPlayers()) do
									if bD ~= ba and not br(bD) and bD.Character then
										bC(bD.Character)
									end
								end
							end
							return bA, bB
						end
						function bo.applyGunTweaks()
							if not be("BWGunNoSpread", _F) then
								return
							end
							local bt = bh.getEquippedTool()
							if not bt or CB.PatchedTools[bt] then
								return
							end
							CB.PatchedTools[bt] = _T
							local bu = { Spread = 0, MaxSpread = 0, Recoil = 0, Kick = 0, ReloadTime = 0.15 }
							for bw, bx in _pr(bu) do
								if bt:GetAttribute(bw) ~= nil then
									_pc(bt.SetAttribute, bt, bw, bx)
								end
							end
							for _, bw in _ip(bt:GetDescendants()) do
								if bw:IsA("NumberValue") or bw:IsA("IntValue") then
									local bx = bw.Name:lower()
									if bx:find("spread") or bx:find("recoil") then
										_pc(function()
											bw.Value = 0
										end)
									elseif bx:find("reload") and bw.Value > 0.2 then
										_pc(function()
											bw.Value = 0.2
										end)
									end
								end
							end
						end
						function bo.updateFovDrawing()
							local bt = be("BWAimShowFOV", _F) and be("BWAimAssist", _F)
							if bt and type(Drawing) == "table" and type(Drawing.new) == "function" then
								if not CB.FovCircle then
									local ok, bu = _pc(Drawing.new, "Circle")
									if ok and bu then
										bu.Thickness = 1.5
										bu.NumSides = 64
										bu.Filled = _F
										bu.Color = _cr(255, 175, 65)
										bu.Transparency = 0.85
										CB.FovCircle = bu
									end
								end
								if CB.FovCircle then
									local bu = a6 and a6:GetMouseLocation() or _v2(400, 300)
									CB.FovCircle.Position = bu
									CB.FovCircle.Radius = _tn(be("BWAimFOV", 180)) or 180
									CB.FovCircle.Visible = _T
								end
							elseif CB.FovCircle then
								_pc(function()
									CB.FovCircle.Visible = _F
								end)
							end
						end
						function bo.step(dt)
							bo.updateFovDrawing()
							bo.applyGunTweaks()
							local bt = be("BWAimAssist", _F)
							local bu = be("BWAutoTriggerbot", _F)
							if not bt and not bu then
								CB.LockedTarget = nil
								CB.LockedPart = nil
								return
							end
							if not bh.isPlayerAlive() then
								CB.LockedTarget = nil
								CB.LockedPart = nil
								return
							end
							local bw = workspace.CurrentCamera
							if not bw then
								return
							end
							local bx = be("BWAimRequireRMB", _T)
							local by = a6 and a6:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) or _F
							local bz, bA = bo.getBestAimTarget()
							CB.LockedTarget = bz
							CB.LockedPart = bA
							if bt and bA and (not bx or by) then
								local bB = _tn(be("BWAimPrediction", 0.08)) or 0.08
								local bC = bA.AssemblyLinearVelocity or _V3.zero
								local bD = bA.Position + bC * bB
								local bE = _cf(bw.CFrame.Position, bD)
								local bF = _mc(_tn(be("BWAimSmoothness", 0.35)) or 0.35, 0.05, 1)
								local bG = _mc(bF * _mx(1, (dt or 0.016) * 60), 0.05, 1)
								bw.CFrame = bw.CFrame:Lerp(bE, bG)
							end
							if bu and bA then
								local bB = os.clock()
								if bB - CB.LastTriggerAt >= 0.14 then
									local bC = a6 and a6:GetMouseLocation()
										or _v2(bw.ViewportSize.X * 0.5, bw.ViewportSize.Y * 0.5)
									local bD, bE = bw:WorldToViewportPoint(bA.Position)
									if bE and (_v2(bD.X, bD.Y) - bC).Magnitude <= 36 then
										CB.LastTriggerAt = bB
										local bF = bh.getEquippedTool()
										if bF then
											_pc(bF.Activate, bF)
										end
										bh.sendMouseClick(0, 0.03)
									end
								end
							end
						end
						local bt = {
							"slash",
							"swing",
							"attack",
							"m1",
							"heavy",
							"crit",
							"strike",
							"jab",
							"punch",
							"lunge",
							"thrust",
							"shoot",
							"aim",
							"fire",
							"windup",
						}
						local bu = { "heavy", "crit", "slam", "smash", "unblock", "grab" }
						local function bw(bx)
							if not bx or not bx.Animation then
								return _F, _F
							end
							local by = _ts(bx.Name or ""):lower()
							local bz = _ts(bx.Animation.Name or ""):lower()
							local bA = _F
							local bB = _F
							for _, bC in _ip(bu) do
								if by:find(bC, 1, _T) or bz:find(bC, 1, _T) then
									bA = _T
									bB = _T
									break
								end
							end
							if not bA then
								for _, bC in _ip(bt) do
									if by:find(bC, 1, _T) or bz:find(bC, 1, _T) then
										bA = _T
										break
									end
								end
							end
							return bA, bB
						end
						function bq.resolveParryKey()
							local bx = _ts(be("BWParryKey", "F"))
							if bx == "RMB" or bx == "MouseButton2" then
								return "RMB"
							end
							return Enum.KeyCode[bx] or Enum.KeyCode.F
						end
						function bq.executeParry(bx, by)
							local bz = os.clock()
							if by and be("BWAutoDodgeHeavy", _F) and bz - CB.LastDodgeAt >= 0.65 then
								CB.LastDodgeAt = bz
								CB.DodgesCount += 1
								bh.sendKeyTap(Enum.KeyCode.Q, 0.08)
								return
							end
							if bz - CB.LastParryAt < 0.35 then
								return
							end
							CB.LastParryAt = bz
							CB.ParriesCount += 1
							local bA = _mc((_tn(be("BWParryDelayMs", 45)) or 45) / 1000, 0, 0.4)
							local bB = _mc((_tn(be("BWParryHoldMs", 140)) or 140) / 1000, 0.03, 0.5)
							local bC = bq.resolveParryKey()
							_tkd(bA, function()
								if not be("BWAutoParry", _F) or not bh.isPlayerAlive() then
									return
								end
								if bC == "RMB" then
									bh.sendMouseClick(1, bB)
								else
									bh.sendKeyTap(bC, bB)
								end
								if be("BWAutoCounterM1", _F) and bx and bx.Parent then
									_tkd(bB + 0.05, function()
										if bh.isPlayerAlive() and os.clock() - CB.LastCounterAt >= 0.25 then
											CB.LastCounterAt = os.clock()
											local bD = bh.getEquippedTool()
											if bD then
												_pc(bD.Activate, bD)
											end
											bh.sendMouseClick(0, 0.04)
										end
									end)
								end
							end)
						end
						function bq.hookAnimatorOnModel(bx)
							if _tf(bx) ~= "Instance" or not bx.Parent then
								return
							end
							local by = bx:FindFirstChildOfClass("Humanoid")
							if not by or CB.HookedHumanoids[by] then
								return
							end
							local bz = by:FindFirstChildOfClass("Animator") or by
							CB.HookedHumanoids[by] = _T
							local bA = bz.AnimationPlayed:Connect(function(bB)
								if not be("BWAutoParry", _F) then
									return
								end
								local bC = bh.getCharacter()
								if bx == bC then
									return
								end
								local bD = bh.getRoot(bC)
								local bE = bh.getModelPart(bx)
								if not bD or not bE then
									return
								end
								local bF = _tn(be("BWParryRange", 16)) or 16
								if (bE.Position - bD.Position).Magnitude > bF then
									return
								end
								local bG, bH = bw(bB)
								if bG then
									bq.executeParry(bx, bH)
								end
							end)
							_tin(RT.ModuleConns, bA)
						end
						function bq.step()
							if not be("BWAutoParry", _F) then
								return
							end
							local bx = bh.getRoot()
							if not bx or not bh.isPlayerAlive() then
								return
							end
							local by = _tn(be("BWParryRange", 16)) or 16
							local bz = bn.scanMobs(by + 8)
							for _, bA in _ip(bz) do
								bq.hookAnimatorOnModel(bA.model)
								if bA.dist <= by then
									local bB = bA.model:GetAttribute("Attacking") == _T
										or bA.model:GetAttribute("Swinging") == _T
										or bA.model:GetAttribute("Windup") == _T
									if bB then
										bq.executeParry(bA.model, bA.model:GetAttribute("Heavy") == _T)
									end
								end
							end
							if a3 then
								for _, bA in _ip(a3:GetPlayers()) do
									if bA ~= ba and bA.Character and not br(bA) then
										local bB = bh.getRoot(bA.Character)
										if bB and (bB.Position - bx.Position).Magnitude <= by + 8 then
											bq.hookAnimatorOnModel(bA.Character)
										end
									end
								end
							end
						end
					end
					do
						local function br(bs)
							if not aX or not aX.Options then
								return _F
							end
							return aX.Options[bs] == nil and (not aX.Toggles or aX.Toggles[bs] == nil)
						end
						local function bs(bt, bu, bw)
							if not bt or not br(bu) then
								return nil
							end
							return bt:AddToggle(bu, bw)
						end
						local function bt(bu, bw, bx)
							if not bu or not br(bw) then
								return nil
							end
							return bu:AddSlider(bw, bx)
						end
						local function bu(bw, bx, by)
							if not bw or not br(bx) then
								return nil
							end
							return bw:AddDropdown(bx, by)
						end
						local function bw(bx, by, bz)
							if not bx or not br(by) then
								return nil
							end
							return bx:AddInput(by, bz)
						end
						function UI.attachControls()
							if not bc then
								return
							end
							if br("BWFishMinigameKeys") or br("BWFishAutoSell") then
								local bx = bc:AddGroupbox("Fishing — Minigame, Spots & Sell", "anchor")
								RT.Labels.FishStatus = bx:AddLabel("Fish: Idle | Caught: 0 | Sold: 0")
								bs(bx, "BWFishMinigameKeys", {
									Text = "Auto Minigame Key Solver",
									Description = "Presses Circle KeyLabel keys and reel clicks automatically",
									Default = aZ.BWFishMinigameKeys,
									Callback = function(v)
										aZ.BWFishMinigameKeys = v
									end,
								})
								bs(bx, "BWFishAutoCast", {
									Text = "Auto Cast Rod",
									Description = "Automatically equips and casts FishingRod when idle",
									Default = aZ.BWFishAutoCast,
									Callback = function(v)
										aZ.BWFishAutoCast = v
									end,
								})
								bs(bx, "BWFishBobberDetect", {
									Text = "Bobber AlignPosition Detect",
									Description = "Detects bobber dip and auto-reels on bite",
									Default = aZ.BWFishBobberDetect,
									Callback = function(v)
										aZ.BWFishBobberDetect = v
									end,
								})
								bt(bx, "BWFishCastTimeout", {
									Text = "Cast Timeout (s)",
									Default = aZ.BWFishCastTimeout,
									Min = 5,
									Max = 35,
									Decimals = 0,
									Callback = function(v)
										aZ.BWFishCastTimeout = _tn(v) or 14
									end,
								})
								bs(bx, "BWFishSpotRotate", {
									Text = "Rotate Saved Fishing Spots",
									Description = "Cycles through all spots saved in bw_fishspots.txt",
									Default = aZ.BWFishSpotRotate,
									Callback = function(v)
										aZ.BWFishSpotRotate = v
									end,
								})
								bt(bx, "BWFishCatchesPerSpot", {
									Text = "Catches Per Spot",
									Default = aZ.BWFishCatchesPerSpot,
									Min = 1,
									Max = 30,
									Decimals = 0,
									Callback = function(v)
										aZ.BWFishCatchesPerSpot = _tn(v) or 5
									end,
								})
								bu(bx, "BWFishSelectedSpot", {
									Text = "Saved Spots List",
									Values = bi.getSpotLabels(),
									Default = nil,
									Callback = function(by)
										aZ.BWFishSelectedSpot = _ts(by or "")
										local bz = _tn(_ts(by or ""):match("^Spot (%d+)"))
										if bz and RT.Fishing.Spots[bz] then
											RT.Fishing.SpotIndex = bz
											aZ.SavedFishCFrame = RT.Fishing.Spots[bz]
										end
									end,
								})
								if not RT.AttachedButtons.FishSpotButtons then
									RT.AttachedButtons.FishSpotButtons = _T
									bx:AddButton({
										Text = "Append Current Spot",
										Description = "Adds your current position to bw_fishspots.txt",
										Callback = function()
											bi.addCurrentSpot()
										end,
									})
									bx:AddButton({
										Text = "Cycle Next Fishing Spot",
										Description = "Teleports to the next saved fishing spot",
										Callback = function()
											local cf = bi.advanceSpot()
											if cf then
												bi.teleportToSpot(RT.Fishing.SpotIndex)
											else
												bh.notify("Fishing", "No saved spots available", 2.5)
											end
										end,
									})
								end
								bs(bx, "BWFishAutoSell", {
									Text = "Auto Sell Fish",
									Description = "Sells caught fish when inventory reaches threshold",
									Default = aZ.BWFishAutoSell,
									Callback = function(v)
										aZ.BWFishAutoSell = v
									end,
								})
								bt(bx, "BWFishSellThreshold", {
									Text = "Sell Threshold",
									Default = aZ.BWFishSellThreshold,
									Min = 1,
									Max = 40,
									Decimals = 0,
									Callback = function(v)
										aZ.BWFishSellThreshold = _tn(v) or 10
									end,
								})
								bw(bx, "BWFishSellNPC", {
									Text = "Sell NPC Name",
									Placeholder = "Fisherman",
									Default = aZ.BWFishSellNPC,
									Callback = function(v)
										aZ.BWFishSellNPC = _ts(v or "Fisherman")
									end,
								})
							end
							if br("BWMineAuto") then
								local bx = bc:AddGroupbox("Mining — Ores & Gems", "gem")
								RT.Labels.MineStatus = bx:AddLabel("Mining: Idle | Mined: 0")
								bs(bx, "BWMineAuto", {
									Text = "Auto Mine Ores & Gems",
									Description = "Glides to ore nodes, equips pickaxe and mines automatically",
									Default = aZ.BWMineAuto,
									Callback = function(v)
										aZ.BWMineAuto = v
										if
											not v
											and not be("Noclip", _F)
											and not be("BWTreeFarm", _F)
											and not be("BWMobFarm", _F)
										then
											bh.setCharacterNoclip(_F)
										end
									end,
								})
								bu(bx, "BWMineOreFilter", {
									Text = "Ore / Gem Filter",
									Values = {
										"All",
										"Coal",
										"Copper",
										"Iron",
										"Silver",
										"Gold",
										"Mithril",
										"Ruby",
										"Sapphire",
										"Emerald",
										"Diamond",
										"Crystal",
										"Quartz",
									},
									Multi = _T,
									Default = aZ.BWMineOreFilter,
									Callback = function(v)
										aZ.BWMineOreFilter = type(v) == "table" and v or { All = _T }
									end,
								})
								bu(bx, "BWMineMoveMode", {
									Text = "Mine Travel Mode",
									Values = { "Glide", "Tween", "Instant" },
									Default = aZ.BWMineMoveMode,
									Callback = function(v)
										aZ.BWMineMoveMode = _ts(v or "Glide")
									end,
								})
								bt(bx, "BWMineGlideSpeed", {
									Text = "Mine Glide Speed",
									Default = aZ.BWMineGlideSpeed,
									Min = 25,
									Max = 200,
									Decimals = 0,
									Callback = function(v)
										aZ.BWMineGlideSpeed = _tn(v) or 85
									end,
								})
								bt(bx, "BWMineFloatOffset", {
									Text = "Mine Y Offset",
									Default = aZ.BWMineFloatOffset,
									Min = -12,
									Max = 12,
									Decimals = 1,
									Callback = function(v)
										aZ.BWMineFloatOffset = _tn(v) or -3.5
									end,
								})
								bt(bx, "BWMineMaxRange", {
									Text = "Mine Scan Range",
									Default = aZ.BWMineMaxRange,
									Min = 50,
									Max = 2000,
									Decimals = 0,
									Callback = function(v)
										aZ.BWMineMaxRange = _tn(v) or 600
									end,
								})
								bt(bx, "BWMineSwingDelay", {
									Text = "Swing Delay (s)",
									Default = aZ.BWMineSwingDelay,
									Min = 0.08,
									Max = 1.0,
									Decimals = 2,
									Callback = function(v)
										aZ.BWMineSwingDelay = _tn(v) or 0.22
									end,
								})
								bs(bx, "BWMineAutoEquip", {
									Text = "Auto Equip Pickaxe",
									Default = aZ.BWMineAutoEquip,
									Callback = function(v)
										aZ.BWMineAutoEquip = v
									end,
								})
							end
							if br("BWTreeTypeFilter") or br("BWCropAuto") then
								local bx = bc:AddGroupbox("Woodcutting & Crop Gather", "leaf")
								RT.Labels.GatherStatus = bx:AddLabel("Trees: 0 | Crops: 0 | Drops: 0")
								bu(bx, "BWTreeTypeFilter", {
									Text = "Tree Type Filter",
									Values = {
										"All",
										"Oak",
										"Pine",
										"Birch",
										"Cedar",
										"Redwood",
										"Willow",
										"Deadwood",
										"Cactus",
										"Palm",
									},
									Multi = _T,
									Default = aZ.BWTreeTypeFilter,
									Callback = function(v)
										aZ.BWTreeTypeFilter = type(v) == "table" and v or { All = _T }
									end,
								})
								bu(bx, "BWTreeApproachMode", {
									Text = "Tree Approach Mode",
									Values = { "Below Float", "Side Orbit", "Top Perch", "Instant" },
									Default = aZ.BWTreeApproachMode,
									Callback = function(v)
										aZ.BWTreeApproachMode = _ts(v or "Below Float")
									end,
								})
								bt(bx, "BWTreeGlideSpeed", {
									Text = "Tree Glide Speed",
									Default = aZ.BWTreeGlideSpeed,
									Min = 25,
									Max = 200,
									Decimals = 0,
									Callback = function(v)
										aZ.BWTreeGlideSpeed = _tn(v) or 90
									end,
								})
								bt(bx, "BWTreeMaxRange", {
									Text = "Tree Max Range",
									Default = aZ.BWTreeMaxRange,
									Min = 50,
									Max = 2500,
									Decimals = 0,
									Callback = function(v)
										aZ.BWTreeMaxRange = _tn(v) or 750
									end,
								})
								bs(bx, "BWTreeAutoEquipAxe", {
									Text = "Auto Equip Axe",
									Default = aZ.BWTreeAutoEquipAxe,
									Callback = function(v)
										aZ.BWTreeAutoEquipAxe = v
									end,
								})
								bs(bx, "BWTreeCollectLogs", {
									Text = "Collect Dropped Logs",
									Default = aZ.BWTreeCollectLogs,
									Callback = function(v)
										aZ.BWTreeCollectLogs = v
									end,
								})
								bs(bx, "BWCropAuto", {
									Text = "Auto Gather Crops / Herbs",
									Description = "Gathers ripe crops, herbs, cacti and ingredients",
									Default = aZ.BWCropAuto,
									Callback = function(v)
										aZ.BWCropAuto = v
									end,
								})
								bu(bx, "BWCropFilter", {
									Text = "Crop / Ingredient Filter",
									Values = {
										"All",
										"Wheat",
										"Corn",
										"Herb",
										"Berry",
										"Mushroom",
										"Cactus",
										"Flower",
										"Spice",
										"Cotton",
									},
									Multi = _T,
									Default = aZ.BWCropFilter,
									Callback = function(v)
										aZ.BWCropFilter = type(v) == "table" and v or { All = _T }
									end,
								})
								bu(bx, "BWCropMoveMode", {
									Text = "Crop Travel Mode",
									Values = { "Glide", "Tween", "Instant" },
									Default = aZ.BWCropMoveMode,
									Callback = function(v)
										aZ.BWCropMoveMode = _ts(v or "Glide")
									end,
								})
								bt(bx, "BWCropMaxRange", {
									Text = "Crop Scan Range",
									Default = aZ.BWCropMaxRange,
									Min = 50,
									Max = 2000,
									Decimals = 0,
									Callback = function(v)
										aZ.BWCropMaxRange = _tn(v) or 500
									end,
								})
								bt(bx, "BWCropDelay", {
									Text = "Gather Delay (s)",
									Default = aZ.BWCropDelay,
									Min = 0.1,
									Max = 2.0,
									Decimals = 2,
									Callback = function(v)
										aZ.BWCropDelay = _tn(v) or 0.3
									end,
								})
							end
							if br("BWChestTeleport") or br("BWAutoCollectDrops") then
								local bx = bc:AddGroupbox("Chests & Loot Magnet", "coins")
								bs(bx, "BWChestTeleport", {
									Text = "Teleport to Far Chests",
									Description = "Teleports to unlooted chests outside interact range",
									Default = aZ.BWChestTeleport,
									Callback = function(v)
										aZ.BWChestTeleport = v
									end,
								})
								bt(bx, "BWChestDelay", {
									Text = "Chest Scan Delay (s)",
									Default = aZ.BWChestDelay,
									Min = 0.2,
									Max = 5.0,
									Decimals = 2,
									Callback = function(v)
										aZ.BWChestDelay = _tn(v) or 0.75
									end,
								})
								bs(bx, "BWAutoCollectDrops", {
									Text = "Auto Collect Drops / Coins",
									Description = "Pulls and touches nearby dropped loot, coins and pouches",
									Default = aZ.BWAutoCollectDrops,
									Callback = function(v)
										aZ.BWAutoCollectDrops = v
									end,
								})
								bt(bx, "BWDropCollectRange", {
									Text = "Drop Magnet Range",
									Default = aZ.BWDropCollectRange,
									Min = 10,
									Max = 150,
									Decimals = 0,
									Callback = function(v)
										aZ.BWDropCollectRange = _tn(v) or 45
									end,
								})
								bs(bx, "BWAutoBuyTouchFallback", {
									Text = "Touch Fallback on PurchasePads",
									Default = aZ.BWAutoBuyTouchFallback,
									Callback = function(v)
										aZ.BWAutoBuyTouchFallback = v
									end,
								})
								if not RT.AttachedButtons.ChestPadButtons then
									RT.AttachedButtons.ChestPadButtons = _T
									bx:AddButton({
										Text = "Buy All Checked Pads Now",
										Callback = function()
											local n = bm.buyAllSelectedPads()
											bh.notify("Purchase Pads", _sf("Activated %d pad(s)", n), 2.5)
										end,
									})
								end
							end
							if br("BWMobFarm") then
								local bx = bc:AddGroupbox("Mob, Boss & Bounty Hunt", "skull")
								RT.Labels.MobStatus = bx:AddLabel("Mob Hunt: Idle | Kills: 0")
								bs(bx, "BWMobFarm", {
									Text = "Auto Mob / Boss Farm",
									Description = "Scans Entities/Mobs, positions safely and attacks automatically",
									Default = aZ.BWMobFarm,
									Callback = function(v)
										aZ.BWMobFarm = v
										if
											not v
											and not be("Noclip", _F)
											and not be("BWTreeFarm", _F)
											and not be("BWMineAuto", _F)
										then
											bh.setCharacterNoclip(_F)
										end
									end,
								})
								bu(bx, "BWMobTargetPriority", {
									Text = "Target Priority",
									Values = { "Nearest", "Lowest HP", "Boss Priority", "Bounty Target" },
									Default = aZ.BWMobTargetPriority,
									Callback = function(v)
										aZ.BWMobTargetPriority = _ts(v or "Nearest")
									end,
								})
								bw(bx, "BWMobNameFilter", {
									Text = "Mob / Boss Name Filter",
									Placeholder = "Leave blank for any",
									Default = aZ.BWMobNameFilter,
									Callback = function(v)
										aZ.BWMobNameFilter = _ts(v or "")
									end,
								})
								bt(bx, "BWMobBossHPThreshold", {
									Text = "Boss HP Threshold",
									Default = aZ.BWMobBossHPThreshold,
									Min = 150,
									Max = 5000,
									Decimals = 0,
									Callback = function(v)
										aZ.BWMobBossHPThreshold = _tn(v) or 450
									end,
								})
								bu(bx, "BWMobPositionMode", {
									Text = "Attack Position",
									Values = { "Behind", "Above", "Below", "Orbit" },
									Default = aZ.BWMobPositionMode,
									Callback = function(v)
										aZ.BWMobPositionMode = _ts(v or "Behind")
									end,
								})
								bt(bx, "BWMobDistance", {
									Text = "Attack Distance",
									Default = aZ.BWMobDistance,
									Min = 2,
									Max = 25,
									Decimals = 1,
									Callback = function(v)
										aZ.BWMobDistance = _tn(v) or 7
									end,
								})
								bt(bx, "BWMobHeight", {
									Text = "Height Offset",
									Default = aZ.BWMobHeight,
									Min = -10,
									Max = 15,
									Decimals = 1,
									Callback = function(v)
										aZ.BWMobHeight = _tn(v) or 1.5
									end,
								})
								bt(bx, "BWMobMaxRange", {
									Text = "Hunt Scan Range",
									Default = aZ.BWMobMaxRange,
									Min = 50,
									Max = 3000,
									Decimals = 0,
									Callback = function(v)
										aZ.BWMobMaxRange = _tn(v) or 800
									end,
								})
								bt(bx, "BWMobGlideSpeed", {
									Text = "Hunt Glide Speed",
									Default = aZ.BWMobGlideSpeed,
									Min = 25,
									Max = 220,
									Decimals = 0,
									Callback = function(v)
										aZ.BWMobGlideSpeed = _tn(v) or 95
									end,
								})
								bs(bx, "BWMobAutoEquip", {
									Text = "Auto Equip Weapon",
									Default = aZ.BWMobAutoEquip,
									Callback = function(v)
										aZ.BWMobAutoEquip = v
									end,
								})
								bs(bx, "BWMobAutoM1", {
									Text = "Auto Attack (M1)",
									Default = aZ.BWMobAutoM1,
									Callback = function(v)
										aZ.BWMobAutoM1 = v
									end,
								})
								bs(bx, "BWMobAutoSkills", {
									Text = "Auto Cast Skills (Z/X/C/E)",
									Default = aZ.BWMobAutoSkills,
									Callback = function(v)
										aZ.BWMobAutoSkills = v
									end,
								})
								bs(bx, "BWMobClearClutter", {
									Text = "Clear Entity Clutter (Owng)",
									Default = aZ.BWMobClearClutter,
									Callback = function(v)
										aZ.BWMobClearClutter = v
									end,
								})
							end
							if br("BWAimAssist") or br("BWAutoParry") then
								local bx = bc:AddGroupbox("Gun Aim & Auto-Parry", "crosshair")
								RT.Labels.CombatStatus = bx:AddLabel("Aim: Idle | Parries: 0 | Dodges: 0")
								bs(bx, "BWAimAssist", {
									Text = "Weapon / Gun Aim Assist",
									Description = "Smoothly tracks targets inside FOV with velocity prediction",
									Default = aZ.BWAimAssist,
									Callback = function(v)
										aZ.BWAimAssist = v
									end,
								})
								bs(bx, "BWAimTargetMobs", {
									Text = "Aim Target Mobs",
									Default = aZ.BWAimTargetMobs,
									Callback = function(v)
										aZ.BWAimTargetMobs = v
									end,
								})
								bs(bx, "BWAimTargetPlayers", {
									Text = "Aim Target Players",
									Default = aZ.BWAimTargetPlayers,
									Callback = function(v)
										aZ.BWAimTargetPlayers = v
									end,
								})
								bu(bx, "BWAimTargetPart", {
									Text = "Aim Bone",
									Values = { "Head", "Torso", "HumanoidRootPart" },
									Default = aZ.BWAimTargetPart,
									Callback = function(v)
										aZ.BWAimTargetPart = _ts(v or "Head")
									end,
								})
								bt(bx, "BWAimFOV", {
									Text = "Aim FOV (px)",
									Default = aZ.BWAimFOV,
									Min = 30,
									Max = 600,
									Decimals = 0,
									Callback = function(v)
										aZ.BWAimFOV = _tn(v) or 180
									end,
								})
								bs(bx, "BWAimShowFOV", {
									Text = "Show FOV Circle",
									Default = aZ.BWAimShowFOV,
									Callback = function(v)
										aZ.BWAimShowFOV = v
									end,
								})
								bt(bx, "BWAimSmoothness", {
									Text = "Aim Smoothness",
									Default = aZ.BWAimSmoothness,
									Min = 0.05,
									Max = 1.0,
									Decimals = 2,
									Callback = function(v)
										aZ.BWAimSmoothness = _tn(v) or 0.35
									end,
								})
								bt(bx, "BWAimPrediction", {
									Text = "Velocity Prediction (s)",
									Default = aZ.BWAimPrediction,
									Min = 0,
									Max = 0.35,
									Decimals = 2,
									Callback = function(v)
										aZ.BWAimPrediction = _tn(v) or 0.08
									end,
								})
								bs(bx, "BWAimWallCheck", {
									Text = "Wall / Visibility Check",
									Default = aZ.BWAimWallCheck,
									Callback = function(v)
										aZ.BWAimWallCheck = v
									end,
								})
								bs(bx, "BWAimRequireRMB", {
									Text = "Require Right-Click Hold",
									Default = aZ.BWAimRequireRMB,
									Callback = function(v)
										aZ.BWAimRequireRMB = v
									end,
								})
								bs(bx, "BWAutoTriggerbot", {
									Text = "Auto Triggerbot",
									Default = aZ.BWAutoTriggerbot,
									Callback = function(v)
										aZ.BWAutoTriggerbot = v
									end,
								})
								bs(bx, "BWGunNoSpread", {
									Text = "Gun No-Spread / Fast Reload",
									Default = aZ.BWGunNoSpread,
									Callback = function(v)
										aZ.BWGunNoSpread = v
									end,
								})
								bs(bx, "BWAutoParry", {
									Text = "Auto Parry Combat",
									Description = "Detects nearby enemy attack animations and parries automatically",
									Default = aZ.BWAutoParry,
									Callback = function(v)
										aZ.BWAutoParry = v
									end,
								})
								bt(bx, "BWParryRange", {
									Text = "Parry Detection Range",
									Default = aZ.BWParryRange,
									Min = 6,
									Max = 40,
									Decimals = 0,
									Callback = function(v)
										aZ.BWParryRange = _tn(v) or 16
									end,
								})
								bt(bx, "BWParryDelayMs", {
									Text = "Parry Reaction Delay (ms)",
									Default = aZ.BWParryDelayMs,
									Min = 0,
									Max = 250,
									Decimals = 0,
									Callback = function(v)
										aZ.BWParryDelayMs = _tn(v) or 45
									end,
								})
								bt(bx, "BWParryHoldMs", {
									Text = "Parry Hold Duration (ms)",
									Default = aZ.BWParryHoldMs,
									Min = 40,
									Max = 400,
									Decimals = 0,
									Callback = function(v)
										aZ.BWParryHoldMs = _tn(v) or 140
									end,
								})
								bu(bx, "BWParryKey", {
									Text = "Parry Key",
									Values = { "F", "RMB", "Q", "E", "G", "LeftControl" },
									Default = aZ.BWParryKey,
									Callback = function(v)
										aZ.BWParryKey = _ts(v or "F")
									end,
								})
								bs(bx, "BWAutoDodgeHeavy", {
									Text = "Auto Dodge Heavy Attacks",
									Default = aZ.BWAutoDodgeHeavy,
									Callback = function(v)
										aZ.BWAutoDodgeHeavy = v
									end,
								})
								bs(bx, "BWAutoCounterM1", {
									Text = "Auto Counter M1 After Parry",
									Default = aZ.BWAutoCounterM1,
									Callback = function(v)
										aZ.BWAutoCounterM1 = v
									end,
								})
							end
						end
						function UI.syncBootstrapOptions()
							local bx = aX and aX.Options or {}
							local by = {
								{
									flag = "BWAutoFish",
									onChange = function(v)
										aZ.BWAutoFish = v
										if v then
											bi.loadSpotsFromFile()
										else
											RT.Fishing.Active = _F
											RT.Fishing.Phase = "Idle"
										end
									end,
								},
								{
									flag = "FishFreeze",
									onChange = function(v)
										aZ.FishFreeze = v
										bi.setFishFreeze(v)
									end,
								},
								{
									flag = "BWTreeFarm",
									onChange = function(v)
										aZ.BWTreeFarm = v
										if
											not v
											and not be("Noclip", _F)
											and not be("BWMineAuto", _F)
											and not be("BWMobFarm", _F)
										then
											bh.setCharacterNoclip(_F)
										end
									end,
								},
								{
									flag = "TreeFloatOffset",
									onChange = function(v)
										aZ.TreeFloatOffset = _tn(v) or -4
									end,
								},
								{
									flag = "AutoChest",
									onChange = function(v)
										aZ.AutoChest = v
									end,
								},
								{
									flag = "BWAutoBuy",
									onChange = function(v)
										aZ.BWAutoBuy = v
									end,
								},
								{
									flag = "BWAutoBuyDelay",
									onChange = function(v)
										aZ.BWAutoBuyDelay = _tn(v) or 1.5
									end,
								},
							}
							for _, bz in _ip(by) do
								local bA = bx[bz.flag]
								if bA and type(bA.OnChanged) == "function" then
									_pc(bA.OnChanged, bA, bz.onChange)
								end
							end
						end
						function UI.updateTelemetryLabels()
							if RT.Labels.FishStatus and type(RT.Labels.FishStatus.SetText) == "function" then
								local bx = #RT.Fishing.Spots > 0 and _sf(
									"%d/%d",
									RT.Fishing.SpotIndex,
									#RT.Fishing.Spots
								) or "0/0"
								_pc(
									RT.Labels.FishStatus.SetText,
									RT.Labels.FishStatus,
									_sf(
										"Fish: %s | Spot: %s | Caught: %d | Sold: %d",
										RT.Fishing.Phase,
										bx,
										RT.Fishing.TotalCaught,
										RT.Fishing.TotalSold
									)
								)
							end
							if RT.Labels.MineStatus and type(RT.Labels.MineStatus.SetText) == "function" then
								local bx = RT.Mining.CurrentNode and RT.Mining.CurrentNode.Name or "None"
								_pc(
									RT.Labels.MineStatus.SetText,
									RT.Labels.MineStatus,
									_sf(
										"Mining: %s (%s) | Mined: %d",
										RT.Mining.Active and "Active" or "Idle",
										bx,
										RT.Mining.MinedCount
									)
								)
							end
							if RT.Labels.GatherStatus and type(RT.Labels.GatherStatus.SetText) == "function" then
								_pc(
									RT.Labels.GatherStatus.SetText,
									RT.Labels.GatherStatus,
									_sf(
										"Trees: %d | Crops: %d | Chests: %d | Drops: %d",
										RT.Woodcutting.ChoppedCount,
										RT.Crops.GatheredCount,
										RT.Chests.OpenedCount,
										RT.Drops.CollectedCount
									)
								)
							end
							if RT.Labels.MobStatus and type(RT.Labels.MobStatus.SetText) == "function" then
								local bx = RT.MobHunt.CurrentTarget and RT.MobHunt.CurrentTarget.name or "None"
								_pc(
									RT.Labels.MobStatus.SetText,
									RT.Labels.MobStatus,
									_sf(
										"Mob Hunt: %s (%s) | Kills: %d",
										RT.MobHunt.Active and "Active" or "Idle",
										bx,
										RT.MobHunt.KillsCount
									)
								)
							end
							if RT.Labels.CombatStatus and type(RT.Labels.CombatStatus.SetText) == "function" then
								local bx = RT.Combat.LockedTarget and RT.Combat.LockedTarget.Name or "None"
								_pc(
									RT.Labels.CombatStatus.SetText,
									RT.Labels.CombatStatus,
									_sf(
										"Aim: %s | Parries: %d | Dodges: %d",
										bx,
										RT.Combat.ParriesCount,
										RT.Combat.DodgesCount
									)
								)
							end
						end
					end
					do
						function bf.step(dt)
							if S.Unloaded or (aX and aX.Unloaded) then
								return
							end
							local br = _tn(dt) or 0.016
							local bs = RT.StepAccum
							bd("FarmExt:CombatAim", bo.step, br)
							bd("FarmExt:Parry", bq.step)
							bs.Fish += br
							if bs.Fish >= 0.03 then
								local bt = bs.Fish
								bs.Fish = 0
								bd("FarmExt:Fishing", bi.step, bt)
							end
							bs.Tree += br
							if bs.Tree >= 0.04 then
								local bt = bs.Tree
								bs.Tree = 0
								bd("FarmExt:Woodcutting", bk.step, bt)
							end
							bs.Mine += br
							if bs.Mine >= 0.04 then
								local bt = bs.Mine
								bs.Mine = 0
								bd("FarmExt:Mining", bj.step, bt)
							end
							bs.Crop += br
							if bs.Crop >= 0.06 then
								local bt = bs.Crop
								bs.Crop = 0
								bd("FarmExt:Crops", bl.step, bt)
							end
							bs.Mob += br
							if bs.Mob >= 0.03 then
								local bt = bs.Mob
								bs.Mob = 0
								bd("FarmExt:MobHunt", bn.step, bt)
							end
							bs.Chest += br
							if bs.Chest >= 0.15 then
								local bt = bs.Chest
								bs.Chest = 0
								bd("FarmExt:Chests", bm.collectChests, bt)
							end
							bs.Drop += br
							if bs.Drop >= 0.25 then
								bs.Drop = 0
								bd("FarmExt:Drops", bm.collectNearbyDrops)
							end
							bs.Pad += br
							local bt = _mx(0.2, _tn(be("BWAutoBuyDelay", 1.5)) or 1.5)
							if bs.Pad >= bt then
								bs.Pad = 0
								if be("BWAutoBuy", _F) then
									bd("FarmExt:AutoBuy", bm.buyAllSelectedPads)
								end
							end
							bs.Telemetry += br
							if bs.Telemetry >= 0.4 then
								bs.Telemetry = 0
								bh.pruneCooldowns()
								bd("FarmExt:Telemetry", UI.updateTelemetryLabels)
							end
						end
						function bf.getTelemetry()
							return {
								Fishing = {
									active = RT.Fishing.Active,
									phase = RT.Fishing.Phase,
									spotsCount = #RT.Fishing.Spots,
									spotIndex = RT.Fishing.SpotIndex,
									caught = RT.Fishing.TotalCaught,
									sold = RT.Fishing.TotalSold,
								},
								Mining = { active = RT.Mining.Active, mined = RT.Mining.MinedCount },
								Woodcutting = { active = RT.Woodcutting.Active, chopped = RT.Woodcutting.ChoppedCount },
								Crops = { active = RT.Crops.Active, gathered = RT.Crops.GatheredCount },
								ChestsAndDrops = {
									chestsOpened = RT.Chests.OpenedCount,
									dropsCollected = RT.Drops.CollectedCount,
									padsBought = RT.Pads.BoughtCount,
								},
								MobHunt = {
									active = RT.MobHunt.Active,
									kills = RT.MobHunt.KillsCount,
									clutterRemoved = RT.MobHunt.ClutterRemoved,
								},
								Combat = { parries = RT.Combat.ParriesCount, dodges = RT.Combat.DodgesCount },
							}
						end
						function bf.stopAll()
							local br = {
								"BWAutoFish",
								"FishFreeze",
								"BWMineAuto",
								"BWTreeFarm",
								"BWCropAuto",
								"AutoChest",
								"BWChestTeleport",
								"BWAutoCollectDrops",
								"BWAutoBuy",
								"BWMobFarm",
								"BWAimAssist",
								"BWAutoTriggerbot",
								"BWAutoParry",
							}
							for _, bs in _ip(br) do
								aZ[bs] = _F
							end
							RT.Fishing.Active = _F
							RT.Fishing.Phase = "Idle"
							RT.Fishing.MinigameActive = _F
							RT.Fishing.FreezeCFrame = nil
							RT.Mining.Active = _F
							RT.Mining.CurrentNode = nil
							RT.Mining.CurrentPart = nil
							RT.Mining.NoclipActive = _F
							RT.Woodcutting.Active = _F
							RT.Woodcutting.CurrentTree = nil
							RT.Woodcutting.CurrentPart = nil
							RT.Woodcutting.FloatBound = _F
							RT.Crops.Active = _F
							RT.Crops.CurrentCrop = nil
							RT.Crops.CurrentPart = nil
							RT.MobHunt.Active = _F
							RT.MobHunt.CurrentTarget = nil
							RT.MobHunt.NoclipActive = _F
							RT.Combat.LockedTarget = nil
							RT.Combat.LockedPart = nil
							bi.setFishFreeze(_F)
							if type(aW.clearTreeFloat) == "function" then
								_pc(aW.clearTreeFloat)
							end
							bh.cancelActiveTweens()
							bh.setCharacterNoclip(_F)
							if RT.Combat.FovCircle then
								_pc(function()
									RT.Combat.FovCircle.Visible = _F
									RT.Combat.FovCircle:Remove()
								end)
								RT.Combat.FovCircle = nil
							end
						end
						bi.loadSpotsFromFile()
						UI.attachControls()
						UI.syncBootstrapOptions()
						bm.bindPurchasePadWatcher()
						bn.bindEntityWatcher()
						if ba and ba.CharacterAdded then
							local br = ba.CharacterAdded:Connect(function()
								RT.Mining.CurrentNode = nil
								RT.Mining.CurrentPart = nil
								RT.Woodcutting.CurrentTree = nil
								RT.Woodcutting.CurrentPart = nil
								RT.Crops.CurrentCrop = nil
								RT.Crops.CurrentPart = nil
								RT.MobHunt.CurrentTarget = nil
								RT.Fishing.BobberPart = nil
								RT.Fishing.LastBobberY = nil
								table.clear(RT.NoclipRestore)
							end)
							_tin(RT.ModuleConns, br)
						end
						_tin(S.StepHooks, { name = "Module02_AutoFarmMiningFishingCombat", fn = bf.step })
						_tin(S.UnloadHooks, function()
							bf.stopAll()
							for _, br in _ip(RT.ModuleConns) do
								if br and br.Disconnect then
									_pc(br.Disconnect, br)
								end
							end
							table.clear(RT.ModuleConns)
							table.clear(RT.CooldownMap)
							table.clear(RT.Combat.HookedHumanoids)
							table.clear(RT.Combat.PatchedTools)
						end)
					end
				end
			end)()
			if type(aV) == "function" then
				aV(aU)
			end
		end
		do
			local aV = (function()
				return function(aW)
					if type(aW) ~= "table" then
						return
					end
					local aX = aW.Library
					local aY = aW.Window
					local aZ = aW.Tabs or {}
					local S = aW.S
						or { State = {}, Connections = {}, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {} }
					local a0 = aW.State or S.State or {}
					local a3 = aW.CLEAN_SLUG or "bridger_WESTERN_CLERIC"
					local a4 = aW.FISH_SPOT_FILE or "bw_fishspots.txt"
					local function a5(a6, a7)
						if a6 ~= nil then
							return a6
						end
						if game and type(game.GetService) == "function" then
							local ok, a8 = _pc(game.GetService, game, a7)
							if ok and a8 ~= nil then
								return a8
							end
						end
						return nil
					end
					local a6 = a5(aW.Players, "Players")
					local a7 = a5(aW.ReplicatedStorage, "ReplicatedStorage")
					local a8 = a5(aW.RunService, "RunService")
					local a9 = a5(aW.UserInputService, "UserInputService")
					local a_ = a5(aW.TweenService, "TweenService")
					local ba = a5(aW.Lighting, "Lighting")
					local bc = a5(aW.HttpService, "HttpService")
					local bd = a5(aW.TeleportService, "TeleportService")
					local be = a5(aW.VirtualInputManager, "VirtualInputManager")
					local bf = aW.LocalPlayer or (a6 and a6.LocalPlayer) or nil
					local bh = aW.safeCall
						or function(bi, fn, ...)
							if type(fn) ~= "function" then
								return _F, "invalid callback for " .. _ts(bi)
							end
							local ok, bj = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:" .. _ts(a3) .. "] " .. _ts(bi) .. ": " .. _ts(bj))
							end
							return ok, bj
						end
					local bi = aW.getFlag
						or function(bj, bk)
							if type(a0) == "table" and a0[bj] ~= nil then
								return a0[bj]
							end
							local bl = aX and aX.Flags or {}
							if bl[bj] ~= nil then
								return bl[bj]
							end
							local bm = aX and aX.Options and aX.Options[bj]
							if type(bm) == "table" and bm.Value ~= nil then
								return bm.Value
							end
							return bk
						end
					S.State = S.State or a0
					S.Connections = S.Connections or {}
					S.TempConnections = S.TempConnections or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					local bj = aW.WorldExt or {}
					aW.WorldExt = bj
					bj.Utils = bj.Utils or {}
					bj.Interact = bj.Interact or {}
					bj.NPCs = bj.NPCs or {}
					bj.PurchasePads = bj.PurchasePads or {}
					bj.ChestsAndCorpses = bj.ChestsAndCorpses or {}
					bj.EntitiesAndMobs = bj.EntitiesAndMobs or {}
					bj.TreesAndResources = bj.TreesAndResources or {}
					bj.FishingAndMounts = bj.FishingAndMounts or {}
					bj.WorldTweaks = bj.WorldTweaks or {}
					bj.TeleportAndRejoin = bj.TeleportAndRejoin or {}
					local bk = {
						Conns = {},
						HooksInstalled = _F,
						LastStepAt = 0,
						LastNPCScanAt = 0,
						LastPadScanAt = 0,
						LastAutoBuyAccum = 0,
						LastChestAt = 0,
						LastCorpseAt = 0,
						LastEntityAt = 0,
						LastMobStepAt = 0,
						LastWaterESPAt = 0,
						LastOwnershipAt = 0,
						LastDialogueAt = 0,
						LastShardAt = 0,
						LastVampireScanAt = 0,
						GlideConn = nil,
						SpinConn = nil,
						RainConn = nil,
						LeaderboardConn = nil,
						MuleConn = nil,
						VampireConn = nil,
						PadFolderConns = {},
						NPCFolderConns = {},
						WorkspaceChildConn = nil,
						ChestCooldowns = {},
						NotifiedVampires = {},
						OwnershipESP = {},
						MobESP = {},
						CorpseSpotESP = {},
						WaterESP = {},
						FrozenMobs = {},
						SavedMapTransparency = {},
						SavedSavedCFrame = nil,
						FishSpotCache = {},
						FishSpotIndex = 1,
						ActiveLoopModes = {
							freeze = _F,
							sit = _F,
							spin = _F,
							invisible = _F,
							deleteMap = _F,
							noRecoil = _F,
							freezeMobs = _F,
						},
						RejoinSpotFile = "KatalystHub/" .. _ts(a3) .. "/rejoin_spot.json",
						HooksRegistered = _F,
					}
					bj.Runtime = bk
					local function bl(bm, bn, bo, bq)
						if aX and type(aX.Notify) == "function" then
							bh(
								"WorldExt:Notify",
								aX.Notify,
								aX,
								{ Title = _ts(bm or "Katalyst"), Description = _ts(bn or ""), Time = _tn(bo) or 3, Type = bq }
							)
						end
					end
					local function bm(bn, bo)
						a0[bn] = bo
						if aX and aX.Flags then
							aX.Flags[bn] = bo
						end
						if aX and aX.Options and aX.Options[bn] then
							local bq = aX.Options[bn]
							if type(bq) == "table" and type(bq.SetValue) == "function" and bq.Value ~= bo then
								_pc(bq.SetValue, bq, bo)
							end
						end
					end
					local function bn()
						return os.clock()
					end
					local function bo()
						if type(tick) == "function" then
							return tick()
						end
						return os.clock()
					end
					local function bq(br)
						if
							br
							and (
								_tf(br) == "RBXScriptConnection" or (
									type(br) == "table" and type(br.Disconnect) == "function"
								)
							)
						then
							_tin(bk.Conns, br)
						end
						return br
					end
					local function br(bs)
						if bs then
							_pc(function()
								bs:Disconnect()
							end)
						end
					end
					do
						local bs = bj.Utils
						local bt = bj.Interact
						local function bu(bw)
							if type(bw) ~= "string" then
								return ""
							end
							local bx = _smt(bw, "^%s*(.-)%s*$")
							return bx or ""
						end
						bs.trimString = bu
						local function bw(bx)
							local by = {}
							if type(bx) ~= "string" then
								return by
							end
							for bz in string.gmatch(bx, "[^,;]+") do
								local bA = _slw(bu(bz))
								if #bA > 0 then
									_tin(by, bA)
								end
							end
							return by
						end
						bs.splitKeywords = bw
						local function bx(by, bz)
							if type(by) ~= "string" or type(bz) ~= "table" or #bz == 0 then
								return _F
							end
							local bA = _slw(by)
							for _, kw in _ip(bz) do
								if #kw > 0 and _sfi(bA, kw, 1, _T) then
									return _T
								end
							end
							return _F
						end
						bs.matchesKeyword = bx
						local function by()
							if workspace ~= nil then
								return workspace
							end
							return a5(nil, "Workspace")
						end
						bs.getWorkspace = by
						local function bz()
							if not bf then
								return nil
							end
							local bA = bf.Character
							if _tf(bA) == "Instance" and bA.Parent ~= nil then
								return bA
							end
							return nil
						end
						bs.getCharacter = bz
						local function bA()
							local bB = bz()
							if not bB then
								return nil
							end
							return bB:FindFirstChildOfClass("Humanoid")
						end
						bs.getHumanoid = bA
						local function bB()
							local bC = bz()
							if not bC then
								return nil
							end
							local bD = bC:FindFirstChild("HumanoidRootPart")
							if bD and bD:IsA("BasePart") then
								return bD
							end
							local bE = bC.PrimaryPart
							if bE and bE:IsA("BasePart") then
								return bE
							end
							return bC:FindFirstChildWhichIsA("BasePart")
						end
						bs.getRootPart = bB
						local function bC()
							if not bf then
								return nil
							end
							return bf:FindFirstChild("Backpack")
						end
						bs.getBackpack = bC
						local function bD()
							if not bf then
								return nil
							end
							return bf:FindFirstChildOfClass("PlayerGui") or bf:FindFirstChild("PlayerGui")
						end
						bs.getPlayerGui = bD
						local function bE()
							local ws = by()
							if not ws then
								return nil
							end
							return ws.CurrentCamera or ws:FindFirstChildOfClass("Camera")
						end
						bs.getCamera = bE
						local function bF()
							local bG = bA()
							return bG ~= nil and bG.Health > 0
						end
						bs.isCharacterAlive = bF
						local function bG(bH)
							if _tf(bH) ~= "Instance" then
								return _F
							end
							if bH:IsA("Player") then
								return bH ~= bf
							end
							if a6 and type(a6.GetPlayerFromCharacter) == "function" then
								local ok, bI = _pc(a6.GetPlayerFromCharacter, a6, bH)
								if ok and bI ~= nil then
									return bI ~= bf
								end
							end
							return _F
						end
						bs.isOtherPlayerInstance = bG
						local function bH(bI)
							if _tf(bI) ~= "Instance" or not a6 then
								return _F
							end
							local ok, bJ = _pc(a6.GetPlayerFromCharacter, a6, bI)
							return ok and bJ ~= nil
						end
						bs.isAnyPlayerCharacter = bH
						local function bI(bJ)
							if _tf(bJ) ~= "Instance" then
								return _ts(bJ)
							end
							if bf and (bJ == bf or bJ == bf.Character) then
								return "me"
							end
							if bG(bJ) then
								return "a player"
							end
							return bJ.Name
						end
						bs.describeActor = bI
						local function bJ(bK)
							local bL = _ts(bK or "")
							if not a6 then
								return bL
							end
							for _, bM in _ip(a6:GetPlayers()) do
								local bN = { bM.Name, bM.DisplayName }
								for _, nm in _ip(bN) do
									if type(nm) == "string" and #nm >= 3 then
										local bO = _sgs(nm, "%p", "%%%0")
										local bP = (bM == bf) and "me" or "a player"
										bL = _sgs(bL, bO, bP)
									end
								end
							end
							return bL
						end
						bs.redactPlayerNames = bJ
						local function bK(bL)
							if _tf(bL) ~= "Instance" then
								return nil
							end
							if bL:IsA("BasePart") then
								return bL
							end
							if bL:IsA("Model") then
								local bM = bL:FindFirstChild("HumanoidRootPart")
								if bM and bM:IsA("BasePart") then
									return bM
								end
								if bL.PrimaryPart and bL.PrimaryPart:IsA("BasePart") then
									return bL.PrimaryPart
								end
							elseif bL:IsA("Attachment") and bL.Parent and bL.Parent:IsA("BasePart") then
								return bL.Parent
							end
							return bL:FindFirstChildWhichIsA("BasePart", _T)
						end
						bs.getBasePart = bK
						local function bL(bM)
							if _tf(bM) == "Vector3" then
								return bM
							elseif _tf(bM) == "CFrame" then
								return bM.Position
							elseif _tf(bM) == "Instance" then
								if bM:IsA("BasePart") then
									return bM.Position
								elseif bM:IsA("Attachment") then
									return bM.WorldPosition
								elseif bM:IsA("Model") then
									local bN = bK(bM)
									if bN then
										return bN.Position
									end
									local ok, bO = _pc(bM.GetPivot, bM)
									if ok and _tf(bO) == "CFrame" then
										return bO.Position
									end
								else
									local bN = bM:FindFirstChildWhichIsA("BasePart", _T)
									if bN then
										return bN.Position
									end
								end
							elseif type(bM) == "string" then
								local x, y, z = _smt(bM, "^%s*([%-%.%d]+)%s*,%s*([%-%.%d]+)%s*,%s*([%-%.%d]+)%s*$")
								if x and y and z then
									return _vn(_tn(x) or 0, _tn(y) or 0, _tn(z) or 0)
								end
							end
							return nil
						end
						bs.getInstancePosition = bL
						local function bM(bN)
							if _tf(bN) == "CFrame" then
								return bN
							elseif _tf(bN) == "Vector3" then
								return _cf(bN)
							elseif _tf(bN) == "Instance" then
								if bN:IsA("BasePart") then
									return bN.CFrame
								elseif bN:IsA("Model") then
									local bO = bK(bN)
									if bO then
										return bO.CFrame
									end
									local ok, bP = _pc(bN.GetPivot, bN)
									if ok and _tf(bP) == "CFrame" then
										return bP
									end
								elseif bN:IsA("Attachment") then
									return bN.WorldCFrame
								end
							end
							local bO = bL(bN)
							return bO and _cf(bO) or nil
						end
						bs.getInstanceCFrame = bM
						local function bN(bO)
							if _tf(bO) == "Instance" then
								return bO
							end
							local bP = _ts(bO or "")
							if bP == "" then
								return nil
							end
							local bQ = game
							for bR in string.gmatch(bP, "[^%.]+") do
								if bQ == nil then
									return nil
								end
								if bQ == game and _slw(bR) == "workspace" then
									bQ = by()
								elseif bQ == game and _slw(bR) == "game" then
									bQ = game
								else
									bQ = bQ:FindFirstChild(bR)
								end
							end
							return bQ
						end
						bs.resolveInstancePath = bN
						local function bO(bP)
							local s = _mx(0, _mf(_tn(bP) or 0))
							if s < 60 then
								return _ts(s) .. "s"
							elseif s < 3600 then
								return _sf("%dm %02ds", _mf(s / 60), s % 60)
							end
							return _sf("%dh %02dm", _mf(s / 3600), _mf((s % 3600) / 60))
						end
						bs.formatDuration = bO
						local function bP(bQ)
							if _tf(bQ) ~= "Instance" or not bQ:IsA("ValueBase") then
								return nil
							end
							local ok, bR = _pc(function()
								return bQ.Value
							end)
							if not ok or bR == nil then
								return nil
							end
							if _tf(bR) == "Instance" then
								return bR.Name
							end
							return _ssb(_ts(bR), 1, 60)
						end
						bs.inspectValueBase = bP
						local function bQ(bR)
							if _tf(bR) ~= "Instance" then
								return {}
							end
							local bS = {}
							for _, bT in _ip(bR:GetChildren()) do
								local bU = bP(bT)
								if bU then
									_tin(bS, bT.Name .. "=" .. bU)
								end
							end
							return bS
						end
						bs.summarizeValueChildren = bQ
						local function bR(cf)
							if _tf(cf) ~= "CFrame" then
								return ""
							end
							if type(aW.serializeCFrame) == "function" then
								return aW.serializeCFrame(cf)
							end
							local bS = { cf:GetComponents() }
							local bT = {}
							for i, n in _ip(bS) do
								bT[i] = _ts(n)
							end
							return _tcc(bT, ",")
						end
						bs.serializeCFrame = bR
						local function bS(bT)
							if type(aW.deserializeCFrame) == "function" then
								return aW.deserializeCFrame(bT)
							end
							local bU = {}
							for n in string.gmatch(_ts(bT or ""), "[^,%s]+") do
								local v = _tn(n)
								if v then
									_tin(bU, v)
								end
							end
							if #bU >= 12 then
								return _cf(table.unpack(bU, 1, 12))
							elseif #bU >= 3 then
								return _cf(bU[1], bU[2], bU[3])
							end
							return nil
						end
						bs.deserializeCFrame = bS
						local function bT(bU, bV)
							local bW = bB()
							local bX = bL(bU)
							if not bW or not bX then
								return _F
							end
							local bY = _tf(bV) == "Vector3" and bV or _vn(0, 3, 0)
							local bZ = bW.CFrame.Rotation
							bW.CFrame = _cf(bX + bY) * bZ
							bW.AssemblyLinearVelocity = _V3.zero
							return _T
						end
						bs.teleportToTarget = bT
						local function bU()
							if bk.GlideConn then
								br(bk.GlideConn)
								bk.GlideConn = nil
							end
						end
						bs.stopGlide = bU
						local function bV(bW, bX, bY)
							bU()
							local bZ = bB()
							local b0 = bL(bW)
							if not bZ or not b0 then
								return _F
							end
							local b1 = _tf(bY) == "Vector3" and bY or _vn(0, 3, 0)
							local b2 = b0 + b1
							local b3 = bZ.Position
							local b4 = (b2 - b3).Magnitude
							local b5 = _mx(16, _tn(bX) or 120)
							if b4 <= 6 then
								return bT(b2, _V3.zero)
							end
							local b6 = _mc(b4 / b5, 0.05, 12)
							local b7 = bn()
							if a8 and a8.Heartbeat then
								bk.GlideConn = a8.Heartbeat:Connect(function()
									local r = bB()
									if not r or not r.Parent then
										bU()
										return
									end
									local b8 = _mn((bn() - b7) / b6, 1)
									local b9 = r.CFrame.Rotation
									r.CFrame = _cf(b3:Lerp(b2, b8)) * b9
									r.AssemblyLinearVelocity = _V3.zero
									if b8 >= 1 then
										bU()
									end
								end)
								bq(bk.GlideConn)
								return _T
							end
							return bT(b2, _V3.zero)
						end
						bs.glideToTarget = bV
						local function bW(bX, bY)
							local ws = by()
							if not ws or not bX then
								return nil
							end
							local bZ = _tn(bY) or 60
							local b0 = nil
							for _, b1 in _ip(ws:GetChildren()) do
								if b1:IsA("BasePart") and b1:FindFirstChild("AlignPosition") then
									local d = (b1.Position - bX.Position).Magnitude
									if d < bZ then
										bZ = d
										b0 = b1
									end
								end
							end
							return b0, bZ
						end
						bs.findNearestAlignPart = bW
						local function bX(bY, bZ, b0, b1)
							if _tf(bY) ~= "Instance" or not bY.Parent or not bY:IsA("BasePart") then
								return _F
							end
							local b2 = _tn(b1) or 50
							for _, nm in _ip(bZ or {}) do
								if bY.Name == nm then
									for _, b3 in _ip(b0 or {}) do
										if (bY.Position - b3).Magnitude <= b2 then
											return _T
										end
									end
								end
							end
							return _F
						end
						bs.isPartNearReferences = bX
						local function bY(bZ)
							if _tf(bZ) ~= "Instance" then
								return _F
							end
							local b0 = bZ:IsA("ProximityPrompt") and bZ
								or bZ:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not b0 then
								return _F
							end
							if type(fireproximityprompt) == "function" then
								local ok = _pc(fireproximityprompt, b0)
								if ok then
									return _T
								end
							end
							_pc(function()
								b0:InputHoldBegin()
								_tkw(_mn(b0.HoldDuration or 0, 0.2))
								b0:InputHoldEnd()
							end)
							return _T
						end
						bt.firePrompt = bY
						local function bZ(b0)
							if _tf(b0) ~= "Instance" then
								return _F
							end
							local b1 = b0:IsA("ClickDetector") and b0 or b0:FindFirstChildWhichIsA("ClickDetector", _T)
							if not b1 then
								return _F
							end
							if type(fireclickdetector) == "function" then
								local ok = _pc(fireclickdetector, b1)
								if ok then
									return _T
								end
							end
							return _F
						end
						bt.fireClick = bZ
						local function b0(b1)
							local b2 = bB()
							local b3 = bK(b1)
							if not b2 or not b3 then
								return _F
							end
							if type(firetouchinterest) == "function" then
								local ok = _pc(function()
									firetouchinterest(b2, b3, 0)
									_tkw(0.03)
									firetouchinterest(b2, b3, 1)
								end)
								if ok then
									return _T
								end
							end
							return _F
						end
						bt.fireTouch = b0
						local function b1(b2)
							if _tf(b2) ~= "Instance" then
								return _F
							end
							if bY(b2) then
								return _T
							end
							if bZ(b2) then
								return _T
							end
							if b0(b2) then
								return _T
							end
							if type(aW.activateInstance) == "function" then
								return aW.activateInstance(b2)
							end
							return _F
						end
						bt.activateInstance = b1
						local function b2(b3)
							if _tf(b3) ~= "Instance" or not b3:IsA("GuiButton") then
								return _F
							end
							if type(getconnections) == "function" then
								local ok, b4 = _pc(getconnections, b3.MouseButton1Click)
								if ok and type(b4) == "table" then
									for _, b5 in _ip(b4) do
										if b5 and type(b5.Function) == "function" then
											_pc(b5.Function)
										elseif b5 and type(b5.Fire) == "function" then
											_pc(b5.Fire, b5)
										end
									end
									if #b4 > 0 then
										return _T
									end
								end
							end
							if be and b3.Visible then
								local b4 = b3.AbsolutePosition
								local b5 = b3.AbsoluteSize
								local cx = b4.X + b5.X * 0.5
								local cy = b4.Y + b5.Y * 0.5
								_pc(function()
									be:SendMouseButtonEvent(cx, cy, 0, _T, game, 0)
									_tkw(0.02)
									be:SendMouseButtonEvent(cx, cy, 0, _F, game, 0)
								end)
								return _T
							end
							return _F
						end
						bt.clickGuiObject = b2
						local function b3(b4, b5, b6, b7, b8, b9)
							if _tf(b6) ~= "Instance" or not b6.Parent then
								return
							end
							local b_ = bK(b6)
							if not b_ then
								return
							end
							local ca = b4[b5]
							if not ca then
								ca = {}
								b4[b5] = ca
							end
							if not ca.Highlight or ca.Highlight.Parent ~= b6 then
								if ca.Highlight then
									_pc(function()
										ca.Highlight:Destroy()
									end)
								end
								local hl = _iw("Highlight")
								hl.Name = _ts(b9 or "_KH_World_") .. "HL"
								hl.Adornee = b6
								hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
								hl.Parent = b6
								ca.Highlight = hl
							end
							ca.Highlight.FillColor = b8
							ca.Highlight.OutlineColor = b8
							ca.Highlight.FillTransparency = 0.65
							ca.Highlight.OutlineTransparency = 0
							if not ca.Billboard or ca.Billboard.Parent ~= b_ then
								if ca.Billboard then
									_pc(function()
										ca.Billboard:Destroy()
									end)
								end
								local bb = _iw("BillboardGui")
								bb.Name = _ts(b9 or "_KH_World_") .. "BB"
								bb.Adornee = b_
								bb.Size = _uo(200, 38)
								bb.StudsOffsetWorldSpace = _vn(0, 2.8, 0)
								bb.AlwaysOnTop = _T
								bb.Parent = b_
								local cb = _iw("TextLabel")
								cb.Size = _us(1, 1)
								cb.BackgroundTransparency = 1
								cb.TextStrokeTransparency = 0.25
								cb.TextSize = 13
								cb.Font = Enum.Font.GothamBold
								cb.Parent = bb
								ca.Billboard = bb
								ca.Label = cb
							end
							ca.Label.TextColor3 = b8
							local cb = bB()
							if cb then
								local d = _mf((b_.Position - cb.Position).Magnitude)
								ca.Label.Text = _sf("%s [%dm]", _ts(b7), d)
							else
								ca.Label.Text = _ts(b7)
							end
						end
						bs.upsertWorldESP = b3
						local function b4(b5)
							for b6, b7 in _pr(b5) do
								if b7 then
									if b7.Highlight then
										_pc(function()
											b7.Highlight:Destroy()
										end)
									end
									if b7.Billboard then
										_pc(function()
											b7.Billboard:Destroy()
										end)
									end
								end
								b5[b6] = nil
							end
						end
						bs.clearWorldESPStore = b4
					end
					do
						local bs = bj.Utils
						local bt = bj.Interact
						local bu = bj.NPCs
						bu.Cache = bu.Cache or {}
						bu.Names = bu.Names or {}
						local bw = {
							Merchant = {
								"shop",
								"merchant",
								"vendor",
								"trader",
								"store",
								"general",
								"peddler",
								"stall",
								"black marketer",
								"market",
								"sell",
								"buy",
							},
							Blacksmith = {
								"blacksmith",
								"smith",
								"forge",
								"anvil",
								"weaponsmith",
								"gunsmith",
								"armorer",
								"craft",
								"upgrade",
								"repair",
							},
							Bank = { "bank", "banker", "vault", "stash", "deposit", "teller", "storage" },
							Quest = { "quest", "contract", "job", "task", "mission", "clerk", "board", "poster" },
							Bounty = { "bounty", "sheriff", "marshal", "wanted", "outlaw", "deputy", "law", "hunter" },
							Mount = { "stable", "horse", "wagon", "mount", "mule", "ranch", "carriage", "saddle" },
							Faction = { "faction", "prestige", "guild", "cleric", "rank", "profession", "trainer", "master" },
							Travel = { "dock", "ferry", "train", "station", "stagecoach", "conductor", "teleporter", "boat" },
						}
						local function bx()
							local ws = bs.getWorkspace()
							if not ws then
								return nil
							end
							return ws:FindFirstChild("NPC") or ws:FindFirstChild("NPCs")
						end
						bu.getNPCFolder = bx
						local function by(bz)
							if _tf(bz) ~= "Instance" then
								return nil, nil
							end
							local bA = bz:GetAttribute("npcid") or bz:GetAttribute("npcId")
							local bB = bz:GetAttribute("NpcName")
								or bz:GetAttribute("NPCName")
								or bz:GetAttribute("Title")
							local bC = bB and _ts(bB) or bz.Name
							if bC == "" then
								bC = bz.Name
							end
							return bC, bA
						end
						bu.extractNPCIdentity = by
						local function bz(bA, bB)
							local bC = _slw(_ts(bB or "") .. " " .. _ts(bA and bA.Name or ""))
							if _tf(bA) == "Instance" then
								local bD = bA:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if bD then
									bC = bC
										.. " "
										.. _slw(_ts(bD.ActionText or ""))
										.. " "
										.. _slw(_ts(bD.ObjectText or ""))
								end
								for _, bE in _ip(bA:GetDescendants()) do
									if bE:IsA("TextLabel") and type(bE.Text) == "string" and #bE.Text > 0 then
										bC = bC .. " " .. _slw(bE.Text)
									end
								end
							end
							for bD, bE in _pr(bw) do
								if bs.matchesKeyword(bC, bE) then
									return bD
								end
							end
							return "General"
						end
						bu.classifyNPCRole = bz
						local function bA(bB)
							local bC = {}
							local bD = {}
							local bE = {}
							table.clear(bu.Cache)
							table.clear(bu.Names)
							local function bF(bG, bH)
								if _tf(bG) ~= "Instance" or bE[bG] then
									return
								end
								if not (bG:IsA("Model") or bG:IsA("BasePart")) then
									return
								end
								if bs.isAnyPlayerCharacter(bG) then
									return
								end
								local bI = bs.getBasePart(bG)
								if not bI then
									return
								end
								bE[bG] = _T
								local bJ, bK = by(bG)
								local bL = bz(bG, bJ)
								local bM = bG.Name
								if bJ and bJ ~= "" and bJ ~= bG.Name then
									bM = _sf("%s (%s)", bJ, bG.Name)
								end
								if bu.Cache[bM] then
									bM = _sf("%s [%d]", bM, #bC + 1)
								end
								local bN = {
									Instance = bG,
									Part = bI,
									Name = bG.Name,
									DisplayName = bJ or bG.Name,
									NpcId = bK,
									Role = bL,
									Source = bH,
									Label = bM,
									Prompt = bG:FindFirstChildWhichIsA("ProximityPrompt", _T),
									Click = bG:FindFirstChildWhichIsA("ClickDetector", _T),
								}
								bu.Cache[bM] = bN
								bu.Cache[bG.Name] = bu.Cache[bG.Name] or bN
								if not bB or bB == "All" or bB == "" or bL == bB then
									_tin(bC, bN)
									_tin(bD, bM)
								end
							end
							local bG = bx()
							if bG then
								for _, bH in _ip(bG:GetChildren()) do
									if bH:IsA("Model") or bH:IsA("BasePart") then
										bF(bH, bG.Name)
									end
								end
							end
							local ws = bs.getWorkspace()
							if ws then
								local bH = ws:FindFirstChild("Entities")
								if bH then
									for _, bI in _ip(bH:GetChildren()) do
										if bI:IsA("Model") and not bs.isAnyPlayerCharacter(bI) then
											local bJ = bI:GetAttribute("npcid") ~= nil
												or bI:GetAttribute("npcId") ~= nil
												or bI:GetAttribute("NpcName") ~= nil
											local bK = bI:FindFirstChildWhichIsA("ProximityPrompt", _T) ~= nil
											if bJ or bK then
												bF(bI, "Entities")
											end
										end
									end
								end
								for _, bI in _ip({
									"Interactables",
									"Boards",
									"Bounties",
									"Quests",
									"Shops",
									"Stations",
									"Stalls",
									"Teleporters",
								}) do
									local bJ = ws:FindFirstChild(bI)
									if bJ then
										for _, bK in _ip(bJ:GetChildren()) do
											if bK:IsA("Model") or bK:IsA("BasePart") then
												bF(bK, bI)
											end
										end
									end
								end
							end
							table.sort(bD)
							for i, nm in _ip(bD) do
								bu.Names[i] = nm
							end
							return bC, bD
						end
						bu.scanNPCs = bA
						local function bB()
							local bC = bi("BWNPCFilterRole", "All")
							local _, bD = bA(bC)
							if aX and aX.Options then
								if
									aX.Options.BWNPCSelectMisc
									and type(aX.Options.BWNPCSelectMisc.SetValues) == "function"
								then
									aX.Options.BWNPCSelectMisc:SetValues(bD)
								end
								if
									aX.Options.BWNPCSelectExt
									and type(aX.Options.BWNPCSelectExt.SetValues) == "function"
								then
									aX.Options.BWNPCSelectExt:SetValues(bD)
								end
							end
							return bD
						end
						bu.refreshNPCDropdowns = bB
						local function bC(bD)
							local bE = bD
							if type(bE) == "table" then
								local bF = next(bE)
								bE = bF
							end
							if type(bE) ~= "string" then
								return nil
							end
							bE = bs.trimString(bE)
							if bE == "" or bE == "Select" or bE == "-- None --" then
								return nil
							end
							return bE
						end
						bu.resolveSelectedNPCName = bC
						local function bD(bE)
							local bF = bC(bE)
							if not bF then
								return nil
							end
							if bu.Cache[bF] and bu.Cache[bF].Instance and bu.Cache[bF].Instance.Parent then
								return bu.Cache[bF]
							end
							bA("All")
							if bu.Cache[bF] then
								return bu.Cache[bF]
							end
							local bG = _slw(bF)
							for _, bH in _pr(bu.Cache) do
								if type(bH) == "table" and bH.Instance and bH.Instance.Parent then
									if _slw(bH.Name) == bG or _slw(bH.DisplayName) == bG then
										return bH
									end
								end
							end
							return nil
						end
						bu.findNPCRecord = bD
						local function bE(bF, bG)
							local bH = bD(bF)
							if not bH or not bH.Instance or not bH.Instance.Parent then
								return _F, "NPC not found"
							end
							local bI = bs.getBasePart(bH.Instance)
							if not bI then
								return _F, "NPC has no BasePart"
							end
							local ok
							if bG then
								ok = bs.glideToTarget(bI, bi("BWGlideSpeed", 120), _vn(0, 3, 0))
							else
								ok = bs.teleportToTarget(bI, _vn(0, 3, 0))
							end
							return ok, bH.DisplayName or bH.Name
						end
						bu.teleportToNPC = bE
						local function bF(bG, bH)
							local bI = bD(bG)
							if not bI or not bI.Instance or not bI.Instance.Parent then
								return _F, "NPC not found"
							end
							local bJ = bs.getRootPart()
							local bK = bs.getBasePart(bI.Instance)
							if not bJ or not bK then
								return _F, "Missing RootPart or target part"
							end
							local bL = _tn(bi("BWIKRange", 20)) or 20
							local bM = (bK.Position - bJ.Position).Magnitude
							if bM > bL then
								if bH then
									bs.teleportToTarget(bK, _vn(0, 3, 2))
									_tkw(0.08)
								else
									return _F, _sf("Out of range (%.1fm > %dm)", bM, bL)
								end
							end
							local ok = bt.activateInstance(bI.Instance)
							return ok, bI.DisplayName or bI.Name
						end
						bu.interactWithNPC = bF
						local function bG(bH, bI)
							local bJ = bs.getRootPart()
							if not bJ then
								return nil, math.huge
							end
							local bK = bA(bH)
							local bL = nil
							local bM = _tn(bI) or math.huge
							for _, bN in _ip(bK) do
								if bN.Instance and bN.Instance.Parent and bN.Part and bN.Part.Parent then
									local d = (bN.Part.Position - bJ.Position).Magnitude
									if d < bM then
										bM = d
										bL = bN
									end
								end
							end
							return bL, bM
						end
						bu.findNearestNPCByRole = bG
						local bH = {
							"accept",
							"confirm",
							"yes",
							"take",
							"claim",
							"complete",
							"turn in",
							"finish",
							"collect",
							"continue",
							"next",
							"proceed",
							"sell",
							"deposit",
							"upgrade",
							"craft",
							"summon",
							"call",
							"buy",
							"start",
							"ok",
							"sure",
							"alright",
						}
						local bI = {
							"cancel",
							"close",
							"exit",
							"decline",
							"nevermind",
							"leave",
							"back",
							"no",
							"reset",
							"delete",
							"destroy",
						}
						local function bJ()
							local pg = bs.getPlayerGui()
							if not pg then
								return 0
							end
							local bK = 0
							for _, bL in _ip(pg:GetDescendants()) do
								if bL:IsA("GuiButton") and bL.Visible and bL.Active then
									local bM = bL:FindFirstAncestorWhichIsA("Frame")
										or bL:FindFirstAncestorWhichIsA("ScreenGui")
									local bN = _slw(_ts(bM and bM.Name or ""))
									local bO = _sfi(bN, "dialog", 1, _T)
										or _sfi(bN, "quest", 1, _T)
										or _sfi(bN, "bounty", 1, _T)
										or _sfi(bN, "contract", 1, _T)
										or _sfi(bN, "npc", 1, _T)
										or _sfi(bN, "prompt", 1, _T)
										or _sfi(bN, "board", 1, _T)
										or _sfi(bN, "talk", 1, _T)
									if bO then
										local bP = ""
										if bL:IsA("TextButton") then
											bP = bL.Text
										else
											local tl = bL:FindFirstChildWhichIsA("TextLabel", _T)
											if tl then
												bP = tl.Text
											end
										end
										local bQ = _slw(_ts(bL.Name) .. " " .. _ts(bP))
										if not bs.matchesKeyword(bQ, bI) and bs.matchesKeyword(bQ, bH) then
											if bt.clickGuiObject(bL) then
												bK = bK + 1
												if bK >= 3 then
													break
												end
											end
										end
									end
								end
							end
							return bK
						end
						bu.autoAdvanceDialogue = bJ
						local function bK(bL)
							local bM = bs.getRootPart()
							if not bM then
								return 0
							end
							local ws = bs.getWorkspace()
							if not ws then
								return 0
							end
							local bN = _tn(bi("BWIKRange", 20)) or 20
							local bO = {
								"bounty",
								"quest",
								"contract",
								"board",
								"stall",
								"merchant",
								"shop",
								"bank",
								"blacksmith",
								"forge",
								"anvil",
								"craft",
								"stable",
								"horse",
							}
							local bP = 0
							for _, bQ in _ip(ws:GetDescendants()) do
								if bQ:IsA("ProximityPrompt") and bQ.Enabled then
									local bR = bQ.Parent
									local bS = bs.getBasePart(bR)
									if bS then
										local bT = _slw(
											_ts(bQ.ActionText or "")
												.. " "
												.. _ts(bQ.ObjectText or "")
												.. " "
												.. _ts(bR and bR.Name or "")
										)
										if bs.matchesKeyword(bT, bO) then
											local bU = (bS.Position - bM.Position).Magnitude
											if bU <= bN then
												if bt.firePrompt(bQ) then
													bP = bP + 1
												end
											elseif bL and bP == 0 then
												bs.teleportToTarget(bS, _vn(0, 3, 2))
												_tkw(0.06)
												if bt.firePrompt(bQ) then
													bP = bP + 1
												end
											end
										end
									end
								end
							end
							return bP
						end
						bu.interactNearbyBoardsAndStalls = bK
						local function bL()
							for _, bM in _ip(bk.NPCFolderConns) do
								br(bM)
							end
							table.clear(bk.NPCFolderConns)
						end
						local function bM(bN)
							bL()
							if not bN then
								return
							end
							_tin(
								bk.NPCFolderConns,
								bq(bN.ChildAdded:Connect(function()
									_tkd(0.5, bB)
								end))
							)
							_tin(
								bk.NPCFolderConns,
								bq(bN.ChildRemoved:Connect(function()
									_tkd(0.5, bB)
								end))
							)
						end
						function bu.initWatchers()
							local ws = bs.getWorkspace()
							if not ws then
								return
							end
							local bN = bx()
							if bN then
								bM(bN)
							end
							if not bk.WorkspaceChildConn then
								bk.WorkspaceChildConn = bq(ws.ChildAdded:Connect(function(bO)
									if bO.Name == "NPC" or bO.Name == "NPCs" then
										_tkw(0.5)
										bM(bO)
										bB()
									end
								end))
							end
							task.defer(bB)
						end
						function bu.step(bN)
							if bi("BWAutoDialogue", _F) and bN - bk.LastDialogueAt >= 0.45 then
								bk.LastDialogueAt = bN
								bJ()
							end
							if bi("BWAutoInteractNearestNPC", _F) and bN - bk.LastNPCScanAt >= 0.85 then
								bk.LastNPCScanAt = bN
								local bO = bi("BWNPCFilterRole", "All")
								local bP = _tn(bi("BWIKRange", 20)) or 20
								local bQ = bG(bO, bP)
								if bQ and bQ.Instance then
									bt.activateInstance(bQ.Instance)
								end
							end
							if bi("BWAutoBoards", _F) and bN - bk.LastNPCScanAt >= 1.2 then
								bk.LastNPCScanAt = bN
								bK(_F)
							end
						end
					end
					do
						local bs = bj.Utils
						local bt = bj.Interact
						local bu = bj.PurchasePads
						local bw = bj.ChestsAndCorpses
						bu.Cache = bu.Cache or {}
						bu.Labels = bu.Labels or {}
						local function bx()
							local ws = bs.getWorkspace()
							if not ws then
								return nil
							end
							return ws:FindFirstChild("PurchasePads")
						end
						bu.getPurchasePadsFolder = bx
						local function by(bz)
							if _tf(bz) ~= "Instance" then
								return nil
							end
							local bA = bz:GetAttribute("Owned")
							if type(bA) == "boolean" then
								return bA
							end
							local bB = bz:GetAttribute("Owner")
								or bz:GetAttribute("OwnerId")
								or bz:GetAttribute("OwnerUserId")
							if bB ~= nil then
								if bf then
									if bB == bf.Name or bB == bf.UserId or _ts(bB) == _ts(bf.UserId) then
										return _T
									end
									if _ts(bB) ~= "" and _ts(bB) ~= "0" then
										return _F
									end
								end
							end
							local bC = bz:FindFirstChild("Owner") or bz:FindFirstChild("Owned")
							if bC and bC:IsA("BoolValue") then
								return bC.Value
							elseif bC and bC:IsA("StringValue") and bf then
								if bC.Value == bf.Name then
									return _T
								elseif bC.Value ~= "" then
									return _F
								end
							elseif bC and bC:IsA("IntValue") and bf then
								if bC.Value == bf.UserId then
									return _T
								elseif bC.Value ~= 0 then
									return _F
								end
							end
							local bD = bz:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if bD then
								local bE = _slw(_ts(bD.ActionText or "") .. " " .. _ts(bD.ObjectText or ""))
								if _sfi(bE, "owned", 1, _T) then
									return _T
								end
							end
							return _F
						end
						bu.resolvePadOwnership = by
						local function bz()
							table.clear(bu.Cache)
							table.clear(bu.Labels)
							local bA = bx()
							if not bA then
								return {}
							end
							for _, bB in _ip(bA:GetChildren()) do
								local bC = bB.Name
								if bu.Cache[bC] then
									bC = _sf("%s [%d]", bB.Name, #bu.Labels + 1)
								end
								local bD = bs.getBasePart(bB)
								local bE = bB:GetAttribute("Price") or bB:GetAttribute("Cost")
								if bE == nil then
									local bF = bB:FindFirstChild("Price") or bB:FindFirstChild("Cost")
									if bF and bF:IsA("ValueBase") then
										bE = bF.Value
									end
								end
								local bF = by(bB)
								local bG =
									{ Instance = bB, Part = bD, Label = bC, Name = bB.Name, Price = bE, Owned = bF }
								bu.Cache[bC] = bG
								_tin(bu.Labels, bC)
							end
							table.sort(bu.Labels)
							return bu.Labels
						end
						bu.scanPurchasePads = bz
						local function bA()
							local bB = bz()
							if type(aW.getPurchasePadNames) == "function" then
								_pc(aW.getPurchasePadNames)
							end
							if aX and aX.Options then
								for _, bC in _ip({ "BWPurchaseSelect", "BWAutoBuySelect", "BWAutoBuyItemsSelect" }) do
									local bD = aX.Options[bC]
									if bD and type(bD.SetValues) == "function" then
										_pc(bD.SetValues, bD, bB)
									end
								end
							end
							return bB
						end
						bu.refreshPadDropdowns = bA
						local function bB(bC, bD)
							if type(bC) ~= "string" or bC == "" or bC == "Select" or bC == "-- None --" then
								return _F
							end
							local bE = bu.Cache[bC]
							if not bE or not bE.Instance or not bE.Instance.Parent then
								bz()
								bE = bu.Cache[bC]
							end
							if not bE or not bE.Instance or not bE.Instance.Parent then
								return _F
							end
							if bD and bE.Part then
								local bF = bs.getRootPart()
								local bG = _tn(bi("BWIKRange", 20)) or 20
								if bF and (bE.Part.Position - bF.Position).Magnitude > bG then
									bs.teleportToTarget(bE.Part, _vn(0, 3, 0))
									_tkw(0.05)
								end
							end
							return bt.activateInstance(bE.Instance)
						end
						bu.buyPadByLabel = bB
						local function bC(bD)
							local bE = bi("BWPurchaseSelect", "")
							if type(bE) == "table" then
								local k = next(bE)
								bE = k
							end
							if type(bE) ~= "string" or bE == "" then
								return _F, "Select a purchase pad first"
							end
							local ok = bB(bE, bD ~= _F)
							return ok, bE
						end
						bu.buySelectedPad = bC
						local function bD()
							if not bi("BWShowOwnership", _F) then
								bs.clearWorldESPStore(bk.OwnershipESP)
								return
							end
							bz()
							local bE = {}
							local bF = _cr(70, 225, 105)
							local bG = _cr(235, 70, 70)
							for bH, bI in _pr(bu.Cache) do
								if bI and bI.Instance and bI.Instance.Parent and bI.Part then
									bE[bI.Instance] = _T
									local bJ = bI.Owned == _T
									local bK = bJ and bF or bG
									local bL = bJ and ("[OWNED] " .. bH) or ("[UNOWNED] " .. bH)
									if bI.Price ~= nil and not bJ then
										bL = bL .. " ($" .. _ts(bI.Price) .. ")"
									end
									bs.upsertWorldESP(bk.OwnershipESP, bI.Instance, bI.Instance, bL, bK, "_KH_Own_")
								end
							end
							for bH, bI in _pr(bk.OwnershipESP) do
								if not bE[bH] or (_tf(bH) == "Instance" and not bH.Parent) then
									if bI.Highlight then
										_pc(function()
											bI.Highlight:Destroy()
										end)
									end
									if bI.Billboard then
										_pc(function()
											bI.Billboard:Destroy()
										end)
									end
									bk.OwnershipESP[bH] = nil
								end
							end
						end
						bu.updateOwnershipESP = bD
						local function bE()
							bz()
							local bF = 0
							local bG = 0
							for _, bH in _pr(bu.Cache) do
								bF = bF + 1
								if bH.Owned then
									bG = bG + 1
								end
							end
							return bG, bF
						end
						bu.getOwnershipSummary = bE
						function bu.initWatchers()
							local bF = bx()
							for _, c in _ip(bk.PadFolderConns) do
								br(c)
							end
							table.clear(bk.PadFolderConns)
							if bF then
								_tin(
									bk.PadFolderConns,
									bq(bF.ChildAdded:Connect(function()
										_tkd(0.5, bA)
									end))
								)
								_tin(
									bk.PadFolderConns,
									bq(bF.ChildRemoved:Connect(function()
										_tkd(0.5, bA)
									end))
								)
							end
							task.defer(bA)
						end
						function bu.step(dt, bF)
							if bi("BWShowOwnership", _F) and bF - bk.LastOwnershipAt >= 0.4 then
								bk.LastOwnershipAt = bF
								bD()
							elseif not bi("BWShowOwnership", _F) and next(bk.OwnershipESP) ~= nil then
								bs.clearWorldESPStore(bk.OwnershipESP)
							end
							local bG = bi("BWAutoBuy", _F)
							local bH = bi("BWAutoBuyItems", _F)
							if not bG and not bH then
								bk.LastAutoBuyAccum = 0
								return
							end
							local bI = _tn(bi("BWAutoBuyDelay", 1.5)) or 1.5
							if bH then
								local bJ = _tn(bi("BWAutoBuyInterval", bI))
								if bJ and bJ < bI then
									bI = bJ
								end
							end
							bI = _mx(0.2, bI)
							bk.LastAutoBuyAccum = bk.LastAutoBuyAccum + (dt or 0.1)
							if bk.LastAutoBuyAccum < bI then
								return
							end
							bk.LastAutoBuyAccum = 0
							bz()
							if bG then
								local bJ = bi("BWAutoBuySelect", {})
								if type(bJ) == "table" and next(bJ) ~= nil then
									for bK, bL in _pr(bJ) do
										if bL then
											bB(bK, _F)
										end
									end
								end
							end
							if bH then
								local bJ = bi("BWAutoBuyItemsFilter", "")
								local bK = bs.splitKeywords(bJ)
								local bL = bi("BWAutoBuyItemsSelect", {})
								if type(bL) == "table" and next(bL) ~= nil then
									for bM, bN in _pr(bL) do
										if bN then
											local bO = bu.Cache[bM]
											if bO and not bO.Owned then
												bB(bM, _F)
											end
										end
									end
								elseif #bK > 0 then
									for bM, bN in _pr(bu.Cache) do
										if bN and not bN.Owned and bs.matchesKeyword(bM, bK) then
											bB(bM, _F)
										end
									end
								end
							end
						end
						local function bF()
							local ws = bs.getWorkspace()
							if not ws then
								return nil
							end
							return ws:FindFirstChild("Chests")
						end
						bw.getChestsFolder = bF
						local function bG(bH, bI, bJ)
							if _tf(bH) ~= "Instance" or not bH.Parent then
								return _F
							end
							local bK = bo()
							local bL = bk.ChestCooldowns[bH]
							if bL and (bK - bL) < 2 then
								return _F
							end
							local bM = bs.getRootPart()
							local bN = bs.getBasePart(bH)
							if not bM or not bN then
								return _F
							end
							local bO = (bN.Position - bM.Position).Magnitude
							local bP = _tn(bI) or _tn(bi("BWIKRange", 20)) or 20
							if bO > bP then
								if bJ then
									bs.teleportToTarget(bN, _vn(0, 3, 0))
									_tkw(0.05)
								else
									return _F
								end
							end
							local bQ = bH:IsA("ProximityPrompt") and bH
								or bH:FindFirstChildWhichIsA("ProximityPrompt", _T)
							local bR = bH:IsA("ClickDetector") and bH or bH:FindFirstChildWhichIsA("ClickDetector", _T)
							local bS = _F
							if bQ then
								bS = bt.firePrompt(bQ)
							elseif bR then
								bS = bt.fireClick(bR)
							else
								bS = bt.fireTouch(bH)
							end
							if bS then
								bk.ChestCooldowns[bH] = bK
							end
							return bS
						end
						bw.collectChest = bG
						local function bH(bI)
							local bJ = bF()
							if not bJ then
								return 0
							end
							local bK = 0
							for _, bL in _ip(bJ:GetChildren()) do
								if bG(bL, bi("BWIKRange", 20), bI) then
									bK = bK + 1
								end
							end
							for k in _pr(bk.ChestCooldowns) do
								if _tf(k) ~= "Instance" or not k.Parent then
									bk.ChestCooldowns[k] = nil
								end
							end
							return bK
						end
						bw.collectNearbyChests = bH
						local function bI()
							local bJ = bF()
							local ws = bs.getWorkspace()
							local bK = bs.getRootPart()
							if not bK then
								return 0
							end
							local bL = 0
							local bM = _mx(35, _tn(bi("BWIKRange", 20)) or 20)
							if bJ then
								for _, bN in _ip(bJ:GetChildren()) do
									local bO = bs.getBasePart(bN)
									if bO and (bO.Position - bK.Position).Magnitude <= bM then
										if bG(bN, bM, _T) then
											bL = bL + 1
										end
									end
								end
							end
							if ws then
								for _, bN in _ip(ws:GetChildren()) do
									if
										(bN:IsA("Model") or bN:IsA("BasePart")) and _sfi(_slw(bN.Name), "chest", 1, _T)
									then
										local bO = bs.getBasePart(bN)
										if bO and (bO.Position - bK.Position).Magnitude <= bM then
											if bG(bN, bM, _T) then
												bL = bL + 1
											end
										end
									end
								end
							end
							return bL
						end
						bw.collectFishingChests = bI
						local function bJ()
							local bK = bi("CorpseSpotESP", _F)
							if not bK then
								bs.clearWorldESPStore(bk.CorpseSpotESP)
								return
							end
							local ws = bs.getWorkspace()
							if not ws then
								return
							end
							local bL = {}
							local bM = _cr(255, 115, 115)
							for _, bN in _ip(ws:GetDescendants()) do
								if bN:IsA("Model") or bN:IsA("BasePart") then
									local nm = _slw(bN.Name)
									if
										_sfi(nm, "corpsespot", 1, _T)
										or _sfi(nm, "corpsespawn", 1, _T)
										or (_sfi(nm, "corpse", 1, _T) and _sfi(nm, "spawn", 1, _T))
									then
										bL[bN] = _T
										bs.upsertWorldESP(
											bk.CorpseSpotESP,
											bN,
											bN,
											"Corpse Spot: " .. bN.Name,
											bM,
											"_KH_CorpseSpot_"
										)
									end
								end
							end
							for bN, bO in _pr(bk.CorpseSpotESP) do
								if not bL[bN] or (_tf(bN) == "Instance" and not bN.Parent) then
									if bO.Highlight then
										_pc(function()
											bO.Highlight:Destroy()
										end)
									end
									if bO.Billboard then
										_pc(function()
											bO.Billboard:Destroy()
										end)
									end
									bk.CorpseSpotESP[bN] = nil
								end
							end
						end
						bw.updateCorpseSpotESP = bJ
						function bw.step(bK)
							if bi("AutoCollectFishingChest", _F) and bK - bk.LastChestAt >= 0.75 then
								bk.LastChestAt = bK
								bI()
							end
							if bi("CorpseSpotESP", _F) and bK - bk.LastCorpseAt >= 0.8 then
								bk.LastCorpseAt = bK
								bJ()
							elseif not bi("CorpseSpotESP", _F) and next(bk.CorpseSpotESP) ~= nil then
								bs.clearWorldESPStore(bk.CorpseSpotESP)
							end
						end
					end
					do
						local bs = bj.Utils
						local bt = bj.EntitiesAndMobs
						local bu = bj.TreesAndResources
						local bw = bj.FishingAndMounts
						local function bx()
							local ws = bs.getWorkspace()
							if not ws then
								return nil
							end
							return ws:FindFirstChild("Entities")
						end
						bt.getEntitiesFolder = bx
						local function by(bz)
							if _tf(bz) ~= "Instance" or not bz.Parent or not bz:IsA("Model") then
								return _F
							end
							if bs.isAnyPlayerCharacter(bz) then
								return _F
							end
							local bA = bz:FindFirstChildOfClass("Humanoid")
							local bB = bs.getBasePart(bz)
							if not bA or bA.Health <= 0 or not bB then
								return _F
							end
							local bC = _slw(bz.Name)
							if _sfi(bC, "horse", 1, _T) or _sfi(bC, "mule", 1, _T) then
								return _F
							end
							if
								bz:GetAttribute("npcid") ~= nil
								or bz:GetAttribute("npcId") ~= nil
								or bz:GetAttribute("NpcName") ~= nil
							then
								return _F
							end
							return _T
						end
						bt.isHostileMob = by
						local function bz(bA)
							if _tf(bA) ~= "Instance" then
								return _F
							end
							local nm = _slw(bA.Name)
							return nm == "mule" or _sfi(nm, "mule", 1, _T) ~= nil
						end
						bt.isMuleEntity = bz
						local function bA()
							local bB = 0
							local bC = bx()
							if bC then
								for _, bD in _ip(bC:GetChildren()) do
									if bz(bD) then
										_pc(function()
											bD:Destroy()
										end)
										bB = bB + 1
									end
								end
							end
							local ws = bs.getWorkspace()
							if ws then
								for _, bD in _ip(ws:GetChildren()) do
									if bz(bD) then
										_pc(function()
											bD:Destroy()
										end)
										bB = bB + 1
									end
								end
							end
							return bB
						end
						bt.destroySpawnedMules = bA
						function bt.setMuleDestroy(bB)
							a0.BWMuleDestroy = bB == _T
							br(bk.MuleConn)
							bk.MuleConn = nil
							if not bB then
								return
							end
							bA()
							local bC = bx()
							if bC then
								bk.MuleConn = bq(bC.ChildAdded:Connect(function(bD)
									if not bi("BWMuleDestroy", _F) then
										return
									end
									if bz(bD) then
										_tkw(0.1)
										if bD.Parent then
											_pc(function()
												bD:Destroy()
											end)
										end
									end
								end))
							end
						end
						local function bB()
							for bC, bD in _pr(bk.FrozenMobs) do
								if _tf(bC) == "Instance" and bC.Parent and bC:IsA("BasePart") then
									_pc(function()
										bC.Anchored = bD
									end)
								end
							end
							table.clear(bk.FrozenMobs)
							bk.ActiveLoopModes.freezeMobs = _F
						end
						bt.unfreezeAllMobs = bB
						local function bC()
							local bD = bi("BWFreezeMobs", _F)
							if not bD then
								if bk.ActiveLoopModes.freezeMobs then
									bB()
								end
								return
							end
							bk.ActiveLoopModes.freezeMobs = _T
							local bE = bx()
							local bF = bs.getRootPart()
							if not bE or not bF then
								return
							end
							local bG = _tn(bi("MobsRange", 80)) or 80
							local bH = _tn(bi("MobsDistance", 0)) or 0
							local bI = _tn(bi("MobsHeight", 0)) or 0
							local bJ = {}
							for _, bK in _ip(bE:GetChildren()) do
								if by(bK) then
									local bL = bs.getBasePart(bK)
									if bL then
										local d = (bL.Position - bF.Position).Magnitude
										if d <= bG then
											bJ[bL] = _T
											if bk.FrozenMobs[bL] == nil then
												bk.FrozenMobs[bL] = bL.Anchored
											end
											_pc(function()
												bL.Anchored = _T
												bL.AssemblyLinearVelocity = _V3.zero
												bL.AssemblyAngularVelocity = _V3.zero
												if bH ~= 0 or bI ~= 0 then
													local bM = bF.Position + bF.CFrame.LookVector * bH + _vn(0, bI, 0)
													bL.CFrame = _cf(bM, bF.Position)
												end
											end)
										end
									end
								end
							end
							for bK, bL in _pr(bk.FrozenMobs) do
								if _tf(bK) ~= "Instance" or not bK.Parent or not bJ[bK] then
									if _tf(bK) == "Instance" and bK.Parent and bK:IsA("BasePart") then
										_pc(function()
											bK.Anchored = bL
										end)
									end
									bk.FrozenMobs[bK] = nil
								end
							end
						end
						bt.stepFreezeMobs = bC
						local function bD()
							if not bi("BWInstaKill", _F) then
								return
							end
							local ws = bs.getWorkspace()
							local bE = bx()
							local bF = bs.getRootPart()
							if not ws or not bE or not bF then
								return
							end
							local bG = _tn(bi("BWIKRange", 20)) or 20
							local bH = _tn(bi("BWIKThreshold", 90)) or 90
							local bI = ws.FallenPartsDestroyHeight or -500
							for _, bJ in _ip(bE:GetChildren()) do
								if by(bJ) then
									local bK = bJ:FindFirstChildOfClass("Humanoid")
									local bL = bs.getBasePart(bJ)
									if bK and bK.Health > 0 and bK.MaxHealth > 0 and bL then
										local bM = (bL.Position - bF.Position).Magnitude
										local bN = (bK.Health / bK.MaxHealth) * 100
										if bM <= bG and bN <= bH and bL.Position.Y > bI then
											local bO = _T
											if type(isnetworkowner) == "function" then
												local bP, bQ = _pc(isnetworkowner, bL)
												if bP then
													bO = bQ == _T
												end
											end
											if bO then
												_pc(function()
													bK.Health = 0
													if bJ.BreakJoints then
														bJ:BreakJoints()
													end
												end)
											end
										end
									end
								end
							end
						end
						bt.stepInstaKillMobs = bD
						local function bE()
							if not bi("MobESPEnabled", _F) then
								bs.clearWorldESPStore(bk.MobESP)
								return
							end
							local bF = bx()
							local bG = bs.getRootPart()
							if not bF then
								bs.clearWorldESPStore(bk.MobESP)
								return
							end
							local bH = bi("MobESPShowDist", _T)
							local bI = bi("MobESPShowHP", _T)
							local bJ = _tn(bi("ESPDist", 2000)) or 2000
							local bK = _cr(255, 95, 95)
							local bL = {}
							for _, bM in _ip(bF:GetChildren()) do
								if by(bM) then
									local bN = bM:FindFirstChildOfClass("Humanoid")
									local bO = bs.getBasePart(bM)
									if bO and bN then
										local d = bG and (bO.Position - bG.Position).Magnitude or 0
										if d <= bJ then
											bL[bM] = _T
											local bP = { bM.Name }
											if bI then
												_tin(bP, _sf("[%d/%d]", _mf(bN.Health), _mf(bN.MaxHealth)))
											end
											if bH and bG then
												_tin(bP, _sf("%dm", _mf(d)))
											end
											bs.upsertWorldESP(bk.MobESP, bM, bM, _tcc(bP, " "), bK, "ZHMobESP_")
										end
									end
								end
							end
							for bM, bN in _pr(bk.MobESP) do
								if not bL[bM] or (_tf(bM) == "Instance" and not bM.Parent) then
									if bN.Highlight then
										_pc(function()
											bN.Highlight:Destroy()
										end)
									end
									if bN.Billboard then
										_pc(function()
											bN.Billboard:Destroy()
										end)
									end
									bk.MobESP[bM] = nil
								end
							end
						end
						bt.updateMobESP = bE
						local function bF()
							local ws = bs.getWorkspace()
							if not ws then
								return nil
							end
							local bG = {}
							local function bH(bI)
								if _tf(bI) ~= "Instance" or not bI.Parent then
									return
								end
								if
									(bI:IsA("Model") or bI:IsA("BasePart")) and _sfi(_slw(bI.Name), "vampire", 1, _T)
								then
									_tin(bG, bI)
									if bi("VampireAlert", _T) and not bk.NotifiedVampires[bI] then
										bk.NotifiedVampires[bI] = _T
										bl("World Event", "Vampire has spawned in the server.", 6, "Warning")
									end
								end
							end
							local bI = bx()
							if bI then
								for _, c in _ip(bI:GetChildren()) do
									bH(c)
								end
							end
							for _, c in _ip(ws:GetChildren()) do
								bH(c)
							end
							for k in _pr(bk.NotifiedVampires) do
								if _tf(k) ~= "Instance" or not k.Parent then
									bk.NotifiedVampires[k] = nil
								end
							end
							return bG
						end
						bt.checkVampireSpawns = bF
						function bt.initWatchers()
							local ws = bs.getWorkspace()
							if ws and not bk.VampireConn then
								bk.VampireConn = bq(ws.DescendantAdded:Connect(function(bG)
									if bi("VampireAlert", _T) and (bG:IsA("Model") or bG:IsA("BasePart")) then
										if _sfi(_slw(bG.Name), "vampire", 1, _T) and not bk.NotifiedVampires[bG] then
											bk.NotifiedVampires[bG] = _T
											bl("World Event", "Vampire has spawned in the server.", 6, "Warning")
										end
									end
								end))
							end
							if bi("BWMuleDestroy", _F) then
								bt.setMuleDestroy(_T)
							end
						end
						function bt.step(bG)
							if bG - bk.LastMobStepAt >= 0.08 then
								bk.LastMobStepAt = bG
								bC()
								bD()
							end
							if bG - bk.LastEntityAt >= 0.25 then
								bk.LastEntityAt = bG
								bE()
							end
							if bG - bk.LastVampireScanAt >= 2.0 then
								bk.LastVampireScanAt = bG
								if bi("VampireAlert", _T) then
									bF()
								end
							end
						end
						local function bG(bH)
							if _tf(bH) ~= "Instance" then
								return "Forest Trees"
							end
							local bI = bH
							for _ = 1, 5 do
								if not bI then
									break
								end
								local bJ = _slw(bI.Name)
								if _sfi(bJ, "swamp", 1, _T) then
									return "Swamp Trees"
								elseif _sfi(bJ, "forest", 1, _T) then
									return "Forest Trees"
								end
								bI = bI.Parent
							end
							local bJ = bH:GetAttribute("TreeType") or bH:GetAttribute("Biome")
							if type(bJ) == "string" and _sfi(_slw(bJ), "swamp", 1, _T) then
								return "Swamp Trees"
							end
							return "Forest Trees"
						end
						bu.classifyTreeType = bG
						local function bH(bI, bJ)
							local ws = bs.getWorkspace()
							if not ws or _tf(bI) ~= "Vector3" then
								return nil, nil
							end
							local bK = bJ or bi("BWTreeType", "All")
							local bL = nil
							local bM = nil
							local bN = math.huge
							for _, bO in _ip(ws:GetDescendants()) do
								if bO:IsA("Model") or bO:IsA("BasePart") then
									local hp = bO:GetAttribute("TreeHealth")
									if type(hp) == "number" and hp > 0 then
										local bP = _T
										if bK == "Forest Trees" or bK == "Swamp Trees" then
											bP = (bG(bO) == bK)
										end
										if bP then
											local bQ = bs.getBasePart(bO)
											if bQ then
												local d = (bQ.Position - bI).Magnitude
												if d < bN then
													bN = d
													bL = bO
													bM = bQ
												end
											end
										end
									end
								end
							end
							return bL, bM, bN
						end
						bu.findNearestHealthyTree = bH
						local function bI(bJ)
							local ws = bs.getWorkspace()
							if not ws or _tf(bJ) ~= "Vector3" then
								return nil, math.huge
							end
							local bK = nil
							local bL = math.huge
							for _, bM in _ip(ws:GetDescendants()) do
								if bM:IsA("BasePart") then
									local nm = _slw(bM.Name)
									if
										nm == "water"
										or _sfi(nm, "water", 1, _T)
										or _sfi(nm, "river", 1, _T)
										or _sfi(nm, "lake", 1, _T)
										or _sfi(nm, "pond", 1, _T)
									then
										local d = (bM.Position - bJ).Magnitude
										if d < bL then
											bL = d
											bK = bM
										end
									end
								end
							end
							return bK, bL
						end
						bu.findNearestWaterSource = bI
						local function bJ()
							if not bi("BWWaterESP", _F) then
								bs.clearWorldESPStore(bk.WaterESP)
								return
							end
							local bK = bs.getRootPart()
							if not bK then
								return
							end
							local bL, bM = bI(bK.Position)
							if not bL then
								bs.clearWorldESPStore(bk.WaterESP)
								return
							end
							for bN, bO in _pr(bk.WaterESP) do
								if bN ~= bL then
									if bO.Highlight then
										_pc(function()
											bO.Highlight:Destroy()
										end)
									end
									if bO.Billboard then
										_pc(function()
											bO.Billboard:Destroy()
										end)
									end
									bk.WaterESP[bN] = nil
								end
							end
							bs.upsertWorldESP(
								bk.WaterESP,
								bL,
								bL,
								_sf("Water Source (%.0fm)", bM),
								_cr(65, 185, 255),
								"_KH_Water_"
							)
						end
						bu.updateWaterESP = bJ
						function bu.step(bK)
							if bi("BWWaterESP", _F) and bK - bk.LastWaterESPAt >= 0.75 then
								bk.LastWaterESPAt = bK
								bJ()
							elseif not bi("BWWaterESP", _F) and next(bk.WaterESP) ~= nil then
								bs.clearWorldESPStore(bk.WaterESP)
							end
						end
						local function bK()
							local bL = {}
							if type(isfile) == "function" and type(readfile) == "function" then
								local bM, bN = _pc(isfile, a4)
								if bM and bN then
									local bO, bP = _pc(readfile, a4)
									if bO and type(bP) == "string" and bP ~= "" then
										for bQ in string.gmatch(bP, "[^\r\n]+") do
											local x, y, z, lx, lz = _smt(
												bQ,
												"^%s*([%-%.%d]+)%s*,%s*([%-%.%d]+)%s*,%s*([%-%.%d]+)%s*,%s*([%-%.%d]+)%s*,%s*([%-%.%d]+)%s*$"
											)
											if x and y and z and lx and lz then
												local bR = _vn(_tn(x) or 0, _tn(y) or 0, _tn(z) or 0)
												local bS = _vn(_tn(lx) or 0, 0, _tn(lz) or 0)
												if bS.Magnitude < 0.001 then
													bS = _vn(-1, 0, 0)
												end
												_tin(bL, _cf(bR, bR + bS))
											else
												local cf = bs.deserializeCFrame(bQ)
												if cf then
													_tin(bL, cf)
												end
											end
										end
									end
								end
							end
							bk.FishSpotCache = bL
							return bL
						end
						bw.parseFishSpotsFile = bK
						local function bL(cf)
							if _tf(cf) ~= "CFrame" then
								return _F
							end
							local bM = bK()
							_tin(bM, cf)
							if type(writefile) == "function" then
								local bN = {}
								for _, bO in _ip(bM) do
									local bP = bO.Position
									local lv = bO.LookVector
									_tin(bN, _sf("%.3f,%.3f,%.3f,%.4f,%.4f", bP.X, bP.Y, bP.Z, lv.X, lv.Z))
								end
								_pc(writefile, a4, _tcc(bN, "\n"))
							end
							return _T, #bM
						end
						bw.appendFishSpot = bL
						local function bM()
							local bN = bs.getRootPart()
							if not bN then
								return _F, "No character"
							end
							local bO = bK()
							if #bO == 0 then
								if a0.SavedFishCFrame then
									bN.CFrame = a0.SavedFishCFrame
									return _T, "Saved spot"
								end
								return _F, "CHOOSE A FISHING SPOT TO USE AUTO FISH"
							end
							if bk.FishSpotIndex > #bO then
								bk.FishSpotIndex = 1
							end
							local cf = bO[bk.FishSpotIndex]
							bk.FishSpotIndex = (bk.FishSpotIndex % #bO) + 1
							bN.CFrame = cf
							bN.AssemblyLinearVelocity = _V3.zero
							return _T, _sf("Spot #%d/%d", ((bk.FishSpotIndex - 2) % #bO) + 1, #bO)
						end
						bw.teleportToNextFishSpot = bM
						local function bN()
							local bO = bs.getCharacter()
							local bP = bs.getHumanoid()
							local bp = bs.getBackpack()
							if not bO or not bP or not bp then
								return _F
							end
							local bQ = bO:FindFirstChild("ArrowShard") or bp:FindFirstChild("ArrowShard")
							if not bQ or not bQ:IsA("Tool") then
								return _F
							end
							if bQ.Parent == bp then
								bP:EquipTool(bQ)
								_tkw(0.1)
							end
							local bR = bO:FindFirstChild("ArrowShard")
							if bR and bR:IsA("Tool") then
								_pc(function()
									bR:Activate()
								end)
								_tkw(0.15)
								if bi("BWAutoFish", _F) and type(aW.equipFishingRod) == "function" then
									_pc(aW.equipFishingRod)
								end
								return _T
							end
							return _F
						end
						bw.checkAndUseArrowShard = bN
						local function bO()
							local bP = bs.getCharacter()
							local bQ = bs.getHumanoid()
							if not bP or not bQ then
								return nil, _F
							end
							local bR = bQ.SeatPart
							if bR and bR:IsA("Seat") or (bR and bR:IsA("VehicleSeat")) then
								local bS = bR:FindFirstAncestorOfClass("Model")
								return bS or bR, _T
							end
							local ws = bs.getWorkspace()
							if ws then
								for _, bS in _ip({ ws, bx() }) do
									if bS then
										for _, bT in _ip(bS:GetChildren()) do
											if bT:IsA("Model") then
												local nm = _slw(bT.Name)
												if
													_sfi(nm, "horse", 1, _T)
													or _sfi(nm, "wagon", 1, _T)
													or _sfi(nm, "mount", 1, _T)
												then
													local bU = bT:GetAttribute("Owner") or bT:GetAttribute("OwnerName")
													if
														bf
														and (
															bU == bf.Name
															or bU == bf.UserId
															or _sfi(nm, _slw(bf.Name), 1, _T)
														)
													then
														return bT, _F
													end
												end
											end
										end
									end
								end
							end
							return nil, _F
						end
						bw.getCurrentMount = bO
						local function bP()
							local bQ, bR = bO()
							if bR then
								return _T, "Already mounted"
							end
							local bS = bs.getRootPart()
							if bQ and bS then
								local bT = bQ:FindFirstChildWhichIsA("Seat", _T)
									or bQ:FindFirstChildWhichIsA("VehicleSeat", _T)
								local bU = bT or bs.getBasePart(bQ)
								if bU then
									bs.teleportToTarget(bU, _vn(0, 3, 0))
									if bT and type(bT.Sit) == "function" then
										local bV = bs.getHumanoid()
										if bV then
											_pc(bT.Sit, bT, bV)
										end
									end
									return _T, bQ.Name
								end
							end
							local pg = bs.getPlayerGui()
							if pg then
								for _, bT in _ip(pg:GetDescendants()) do
									if bT:IsA("GuiButton") and bT.Visible then
										local bU =
											_slw(_ts(bT.Name) .. " " .. _ts(bT:IsA("TextButton") and bT.Text or ""))
										if
											_sfi(bU, "horse", 1, _T)
											or _sfi(bU, "mount", 1, _T)
											or _sfi(bU, "wagon", 1, _T)
										then
											bj.Interact.clickGuiObject(bT)
											return _T, "Mount button triggered"
										end
									end
								end
							end
							return _F, "Must Be On Horse (no owned mount found)"
						end
						bw.summonOrBoardMount = bP
						local function bQ(bR)
							local bS, bT = bO()
							if not bT or not bS then
								return _F
							end
							local bU = _mc(_tn(bR) or 55, 16, 200)
							local bV = bS:FindFirstChildOfClass("Humanoid")
							if bV then
								bV.WalkSpeed = bU
								return _T
							end
							local bW = bS:FindFirstChildWhichIsA("VehicleSeat", _T)
							if bW then
								bW.MaxSpeed = bU
								return _T
							end
							return _F
						end
						bw.tuneCurrentMount = bQ
						function bw.step(bR)
							if bi("BWAutoUseShard", _F) and bR - bk.LastShardAt >= 0.8 then
								bk.LastShardAt = bR
								if bi("BWAutoFish", _F) or bi("BWShardAlways", _F) then
									bN()
								end
							end
							if bi("BWMountSpeedEnabled", _F) then
								bQ(bi("BWMountSpeed", 55))
							end
						end
					end
					do
						local bs = bj.Utils
						local bt = bj.WorldTweaks
						local function bu(pg)
							if not pg then
								return _F
							end
							local bw = pg:FindFirstChild("CustomLeaderboard")
							if bw then
								local bx = bw:FindFirstChild("LeaderboardFrame")
								if bx then
									_pc(bx.Destroy, bx)
									return _T
								end
							end
							return _F
						end
						local function bw(bx)
							bk.ActiveLoopModes.deleteLeaderboard = bx and _T or _F
							br(bk.LeaderboardConn)
							bk.LeaderboardConn = nil
							if not bx then
								return
							end
							local pg = bs.getPlayerGui()
							if pg then
								bu(pg)
								bk.LeaderboardConn = bq(pg.ChildAdded:Connect(function(by)
									if by and by.Name == "CustomLeaderboard" and bi("BWAutoDeleteLeaderboard", _F) then
										task.defer(function()
											if by and by.Parent then
												local bz = by:FindFirstChild("LeaderboardFrame")
												if bz then
													_pc(bz.Destroy, bz)
												end
											end
										end)
									end
								end))
							end
						end
						bt.applyDeleteLeaderboard = bw
						local function bx(by)
							if not by then
								return _F
							end
							if by.Name == "RainMist" and by:IsA("ParticleEmitter") then
								_pc(function()
									by.Enabled = _F
								end)
								return _T
							end
							return _F
						end
						local function by(bz)
							br(bk.RainConn)
							bk.RainConn = nil
							local ws = bs.getWorkspace()
							if not ws then
								return
							end
							local bA = 0
							for _, bB in _ip(ws:GetDescendants()) do
								if bB.Name == "RainMist" and bB:IsA("ParticleEmitter") then
									_pc(function()
										bB.Enabled = not bz
									end)
									bA = bA + 1
								end
							end
							if bz then
								bk.RainConn = bq(ws.DescendantAdded:Connect(function(bB)
									if bi("BWDeleteRain", _F) then
										bx(bB)
									end
								end))
							end
							return bA
						end
						bt.applyDeleteRain = by
						local function bz()
							local bA = bs.getCharacter()
							if bA then
								for _, bB in _ip(bA:GetChildren()) do
									if bB:IsA("Tool") then
										for _, bC in _ip(bB:GetDescendants()) do
											if bC:IsA("NumberValue") or bC:IsA("IntValue") then
												local bD = _slw(bC.Name)
												if
													_sfi(bD, "recoil", 1, _T)
													or _sfi(bD, "kick", 1, _T)
													or _sfi(bD, "spread", 1, _T)
												then
													if bC:GetAttribute("_KH_OrigRecoil") == nil then
														_pc(bC.SetAttribute, bC, "_KH_OrigRecoil", bC.Value)
													end
													bC.Value = 0
												end
											end
										end
									end
								end
							end
							local bB = bs.getCamera()
							if bB then
								for _, bC in _ip(bB:GetChildren()) do
									if
										(bC:IsA("NumberValue") or bC:IsA("IntValue"))
										and _sfi(_slw(bC.Name), "recoil", 1, _T)
									then
										bC.Value = 0
									end
								end
							end
						end
						local function bA()
							local bB = bs.getCharacter()
							if not bB then
								return
							end
							for _, bC in _ip(bB:GetDescendants()) do
								if bC:IsA("NumberValue") or bC:IsA("IntValue") then
									local bD = bC:GetAttribute("_KH_OrigRecoil")
									if bD ~= nil then
										bC.Value = bD
										_pc(bC.SetAttribute, bC, "_KH_OrigRecoil", nil)
									end
								end
							end
						end
						bt.restoreNoRecoil = bA
						local function bB(bC)
							bk.ActiveLoopModes.spin = bC and _T or _F
							br(bk.SpinConn)
							bk.SpinConn = nil
							if not bC or not a8 then
								return
							end
							bk.SpinConn = bq(a8.RenderStepped:Connect(function()
								if not bi("BWSpinBot", _F) then
									return
								end
								local bD = bs.getRootPart()
								if bD and bs.isCharacterAlive() then
									bD.CFrame = bD.CFrame * _ca(0, 0.87266462599716477, 0)
								end
							end))
						end
						bt.applySpinBot = bB
						local function bC(bD)
							bk.ActiveLoopModes.deleteMap = bD and _T or _F
							local ws = bs.getWorkspace()
							if not ws then
								return 0
							end
							local bE = bs.getCamera()
							local bF = 0
							if bD then
								for _, bG in _ip(ws:GetDescendants()) do
									if
										(bG:IsA("BasePart") or bG:IsA("Decal") or bG:IsA("Texture"))
										and not bG:IsA("Terrain")
									then
										if
											not bs.isAnyPlayerCharacter(bG) and (not bE or not bG:IsDescendantOf(bE))
										then
											if bk.SavedMapTransparency[bG] == nil then
												bk.SavedMapTransparency[bG] = bG.Transparency
											end
											_pc(function()
												bG.Transparency = 1
												if bG:IsA("BasePart") and bG.LocalTransparencyModifier ~= 1 then
													bG.LocalTransparencyModifier = 1
												end
											end)
											bF = bF + 1
										end
									end
								end
							else
								for bG, bH in _pr(bk.SavedMapTransparency) do
									if bG and bG.Parent then
										_pc(function()
											bG.Transparency = bH
											if bG:IsA("BasePart") then
												bG.LocalTransparencyModifier = 0
											end
										end)
										bF = bF + 1
									end
								end
								table.clear(bk.SavedMapTransparency)
							end
							return bF
						end
						bt.applyDeleteMap = bC
						local function bD(bE)
							local bF = bs.getHumanoid()
							if not bF then
								return _F
							end
							local s = _mc(_tn(bE) or 1, 0.3, 5)
							local bG = { "BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale" }
							local bH = 0
							for _, bI in _ip(bG) do
								local bJ = bF:FindFirstChild(bI)
								if bJ and (bJ:IsA("NumberValue") or bJ:IsA("IntValue")) then
									if bJ:GetAttribute("_KH_OrigScale") == nil then
										_pc(bJ.SetAttribute, bJ, "_KH_OrigScale", bJ.Value)
									end
									bJ.Value = s
									bH = bH + 1
								end
							end
							return bH > 0
						end
						bt.applyCharacterScale = bD
						local function bE()
							local bF = bs.getHumanoid()
							if not bF then
								return _F
							end
							local bG = { "BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale" }
							for _, bH in _ip(bG) do
								local bI = bF:FindFirstChild(bH)
								if bI and (bI:IsA("NumberValue") or bI:IsA("IntValue")) then
									local bJ = bI:GetAttribute("_KH_OrigScale")
									if bJ ~= nil then
										bI.Value = bJ
										_pc(bI.SetAttribute, bI, "_KH_OrigScale", nil)
									else
										bI.Value = 1
									end
								end
							end
							return _T
						end
						bt.resetCharacterScale = bE
						local function bF(bG)
							bk.ActiveLoopModes.invisible = bG and _T or _F
							local bH = bs.getCharacter()
							if not bH then
								return 0
							end
							local bI = 0
							for _, bJ in _ip(bH:GetDescendants()) do
								if bJ:IsA("BasePart") or bJ:IsA("Decal") or bJ:IsA("Texture") then
									if bG then
										if bJ:GetAttribute("_KH_OrigTrans") == nil then
											_pc(bJ.SetAttribute, bJ, "_KH_OrigTrans", bJ.Transparency)
										end
										bJ.Transparency = 1
										bI = bI + 1
									else
										local bK = bJ:GetAttribute("_KH_OrigTrans")
										if bK ~= nil then
											bJ.Transparency = bK
											_pc(bJ.SetAttribute, bJ, "_KH_OrigTrans", nil)
											bI = bI + 1
										elseif bJ.Name ~= "HumanoidRootPart" and bJ:IsA("BasePart") then
											bJ.Transparency = 0
										end
									end
								end
							end
							return bI
						end
						bt.applyInvisible = bF
						local function bG()
							local bH = bs.getCharacter()
							local bI = bs.getHumanoid()
							local bJ = bs.getRootPart()
							if not bH or not bI or not bJ then
								return
							end
							local bK = bi("BWFreezePos", _F)
							if bK then
								bk.ActiveLoopModes.freeze = _T
								bJ.Anchored = _T
								bJ.AssemblyLinearVelocity = _V3.zero
								bJ.AssemblyAngularVelocity = _V3.zero
							elseif bk.ActiveLoopModes.freeze then
								bk.ActiveLoopModes.freeze = _F
								if not bi("FishFreeze", _F) then
									bJ.Anchored = _F
								end
							end
							local bL = bi("BWSitLoop", _F)
							if bL then
								bk.ActiveLoopModes.sit = _T
								bI.Sit = _T
							elseif bk.ActiveLoopModes.sit then
								bk.ActiveLoopModes.sit = _F
								bI.Sit = _F
							end
						end
						bt.applyPoseStates = bG
						local function bH()
							local bI = bs.getRootPart()
							if not bI then
								return _F
							end
							local ws = bs.getWorkspace()
							local bJ = ws and ws.FallenPartsDestroyHeight or -500
							bI.CFrame = _cf(bI.Position.X, bJ - 25, bI.Position.Z)
							return _T
						end
						bt.voidCharacter = bH
						local function bI(bJ)
							local bK = bs.getRootPart()
							if not bK then
								return _F
							end
							local bL = _mc(_tn(bJ) or 250, 50, 2500)
							bK.AssemblyLinearVelocity = _vn(0, bL, 0)
							bK.AssemblyAngularVelocity = _vn(bL, bL, bL)
							return _T
						end
						bt.flingCharacter = bI
						function bt.step(bJ)
							if bi("BWNoRecoil", _F) then
								bk.ActiveLoopModes.noRecoil = _T
								bz()
							elseif bk.ActiveLoopModes.noRecoil then
								bk.ActiveLoopModes.noRecoil = _F
								bA()
							end
							if bi("BWAutoDeleteLeaderboard", _F) then
								if not bk.LeaderboardConn then
									bw(_T)
								end
								if bJ - (bk.LastLeaderboardCheckAt or 0) >= 1.5 then
									bk.LastLeaderboardCheckAt = bJ
									bu(bs.getPlayerGui())
								end
							elseif bk.LeaderboardConn then
								bw(_F)
							end
							if bi("BWInvisible", _F) then
								if not bk.ActiveLoopModes.invisible then
									bF(_T)
								end
							elseif bk.ActiveLoopModes.invisible then
								bF(_F)
							end
							bG()
						end
					end
					do
						local bs = bj.Utils
						local bt = bj.TeleportAndRejoin
						local function bu()
							bk.SavedPositionBank = bk.SavedPositionBank or {}
							return bk.SavedPositionBank
						end
						bt.getSavedPositionBank = bu
						local function bw(bx)
							local by = bs.getRootPart()
							if not by then
								return _F, "Character root unavailable"
							end
							local bz = bs.trimString(_ts(bx or "Default"))
							if bz == "" then
								bz = "Default"
							end
							local bA = bu()
							bA[bz] = by.CFrame
							bk.SavedSavedCFrame = by.CFrame
							return _T, bz
						end
						bt.saveCustomPosition = bw
						local function bx(by)
							local bz = bu()
							local bA = bs.trimString(_ts(by or "Default"))
							if bA == "" then
								bA = "Default"
							end
							local bB = bz[bA] or bk.SavedSavedCFrame
							if _tf(bB) ~= "CFrame" then
								return _F, "No saved position for " .. bA
							end
							local ok = bs.teleportToTarget(bB, _V3.zero)
							return ok, ok and bA or "Failed to teleport"
						end
						bt.teleportToSavedPosition = bx
						local function by()
							local bz = bu()
							local bA = {}
							for k, cf in _pr(bz) do
								if _tf(cf) == "CFrame" then
									_tin(
										bA,
										_sf("%s (%.0f, %.0f, %.0f)", k, cf.Position.X, cf.Position.Y, cf.Position.Z)
									)
								end
							end
							table.sort(bA)
							if #bA == 0 then
								return "Saved Spots: none"
							end
							return "Saved Spots: " .. _tcc(bA, " | ")
						end
						bt.getSavedPositionsSummary = by
						local function bz()
							local bA = bs.getRootPart()
							if not bA then
								return _F, "Root missing"
							end
							if type(writefile) ~= "function" or not bc then
								return _F, "File API unavailable"
							end
							if type(makefolder) == "function" then
								_pc(makefolder, "KatalystHub")
								_pc(makefolder, "KatalystHub/" .. _ts(a3))
							end
							local bB = {
								placeId = game.PlaceId,
								jobId = game.JobId,
								at = os.time(),
								cframe = bs.serializeCFrame(bA.CFrame),
							}
							local bC, bD = _pc(bc.JSONEncode, bc, bB)
							if not bC or type(bD) ~= "string" then
								return _F, "Encode failed"
							end
							local bE, bF = _pc(writefile, bk.RejoinSpotFile, bD)
							if not bE then
								return _F, _ts(bF)
							end
							return _T, bk.RejoinSpotFile
						end
						bt.saveRejoinSpot = bz
						local function bA()
							if type(isfile) ~= "function" or type(readfile) ~= "function" or not bc then
								return _F
							end
							local bB, bC = _pc(isfile, bk.RejoinSpotFile)
							if not bB or not bC then
								return _F
							end
							local bD, bE = _pc(readfile, bk.RejoinSpotFile)
							if type(delfile) == "function" then
								_pc(delfile, bk.RejoinSpotFile)
							end
							if not bD or type(bE) ~= "string" or bE == "" then
								return _F
							end
							local bF, bG = _pc(bc.JSONDecode, bc, bE)
							if not bF or type(bG) ~= "table" then
								return _F
							end
							if _tn(bG.placeId) ~= game.PlaceId then
								return _F
							end
							local bH = _tn(bG.at) or 0
							if os.time() - bH > 300 then
								return _F
							end
							local cf = bs.deserializeCFrame(bG.cframe)
							if _tf(cf) ~= "CFrame" then
								return _F
							end
							_tks(function()
								local bI = os.clock() + 15
								while os.clock() < bI do
									if S.Unloaded then
										return
									end
									local bJ = bs.getRootPart()
									if bJ and bs.isCharacterAlive() then
										_tkw(0.25)
										bs.teleportToTarget(cf, _V3.zero)
										bl("Rejoin Spot", "Restored saved position from before rejoin.", 4)
										return
									end
									_tkw(0.2)
								end
							end)
							return _T
						end
						bt.restoreRejoinSpot = bA
						local function bB(bC)
							if bC ~= _F then
								bz()
							end
							if not bd or not bf then
								return _F, "TeleportService unavailable"
							end
							local ok, bD = _pc(function()
								if type(game.JobId) == "string" and game.JobId ~= "" then
									bd:TeleportToPlaceInstance(game.PlaceId, game.JobId, bf)
								else
									bd:Teleport(game.PlaceId, bf)
								end
							end)
							return ok, bD
						end
						bt.rejoinSameSpot = bB
						local function bC(bD)
							local bE = bs.trimString(_ts(bD or ""))
							if bE == "" then
								return nil
							end
							local bF = _smt(bE, "gameInstanceId=([%x%-]+)")
							if bF and #bF >= 8 then
								return bF
							end
							local bG = _smt(bE, "^([%x]+%-[%x]+%-[%x]+%-[%x]+%-[%x]+)$")
							if bG then
								return bG
							end
							return nil
						end
						bt.parseServerJobId = bC
						local function bD(bE)
							local bF = bC(bE)
							if not bF then
								return _F, "Invalid server link or JobId UUID"
							end
							if not bd or not bf then
								return _F, "TeleportService unavailable"
							end
							local ok, bG = _pc(bd.TeleportToPlaceInstance, bd, game.PlaceId, bF, bf)
							return ok, ok and bF or _ts(bG)
						end
						bt.joinServerByLink = bD
						local function bE(bF)
							if not a6 then
								return nil
							end
							local q = _slw(bs.trimString(_ts(bF or "")))
							if q == "" then
								return nil
							end
							for _, bG in _ip(a6:GetPlayers()) do
								if bG ~= bf then
									local bH = _slw(bG.Name)
									local bI = _slw(bG.DisplayName)
									if bH == q or bI == q or _sfi(bH, q, 1, _T) or _sfi(bI, q, 1, _T) then
										return bG
									end
								end
							end
							return nil
						end
						bt.findPlayerByQuery = bE
						local function bF()
							local bG = {}
							if not a6 then
								return bG
							end
							for _, bH in _ip(a6:GetPlayers()) do
								if bH ~= bf then
									_tin(bG, bH.Name)
								end
							end
							table.sort(bG)
							return bG
						end
						bt.getOtherPlayerLabels = bF
						local function bG(bH, bI)
							local bJ = _tf(bH) == "Instance" and bH:IsA("Player") and bH or bE(bH)
							if not bJ then
								return _F, "Target player not found"
							end
							local bK = bJ.Character
							if not bK then
								return _F, "Target player has no character"
							end
							local bL = bK:FindFirstChild("HumanoidRootPart") or bs.getBasePart(bK)
							if not bL then
								return _F, "Target root missing"
							end
							local bM = bI or _cf(0, 0, 3)
							local bN = bs.getRootPart()
							if not bN then
								return _F, "Local root missing"
							end
							bN.CFrame = bL.CFrame * bM
							bN.AssemblyLinearVelocity = _V3.zero
							return _T, bJ.Name
						end
						bt.teleportToPlayer = bG
						local function bH(bI)
							return bG(bI, _cf(0, 0, 3))
						end
						bt.attachToPlayer = bH
					end
					do
						local bs = bj.Utils
						local bt = bj.Interact
						local bu = bj.StationsAndInventory or {}
						bj.StationsAndInventory = bu
						local bw = {
							"landmarks",
							"landmark",
							"towns",
							"town",
							"locations",
							"location",
							"zones",
							"zone",
							"teleporters",
							"teleporter",
							"waypoints",
							"waypoint",
							"stalls",
							"stall",
							"shops",
							"shop",
							"merchants",
							"merchant",
							"bounties",
							"bounty",
							"quests",
							"quest",
							"contracts",
							"contract",
							"bank",
							"banks",
							"blacksmith",
							"anvil",
							"forge",
							"wagon",
							"stable",
							"stables",
							"spawns",
						}
						local function bx(by)
							local bz = _slw(_ts(by or ""))
							if _sfi(bz, "bounty", 1, _T) or _sfi(bz, "wanted", 1, _T) or _sfi(bz, "poster", 1, _T) then
								return "BountyBoard"
							elseif
								_sfi(bz, "quest", 1, _T)
								or _sfi(bz, "contract", 1, _T)
								or _sfi(bz, "mission", 1, _T)
							then
								return "QuestBoard"
							elseif
								_sfi(bz, "bank", 1, _T)
								or _sfi(bz, "vault", 1, _T)
								or _sfi(bz, "storage", 1, _T)
							then
								return "Bank"
							elseif
								_sfi(bz, "smith", 1, _T)
								or _sfi(bz, "anvil", 1, _T)
								or _sfi(bz, "forge", 1, _T)
								or _sfi(bz, "craft", 1, _T)
							then
								return "Blacksmith"
							elseif
								_sfi(bz, "shop", 1, _T)
								or _sfi(bz, "merchant", 1, _T)
								or _sfi(bz, "stall", 1, _T)
								or _sfi(bz, "vendor", 1, _T)
							then
								return "Shop"
							elseif
								_sfi(bz, "stable", 1, _T)
								or _sfi(bz, "horse", 1, _T)
								or _sfi(bz, "wagon", 1, _T)
							then
								return "Stable"
							elseif
								_sfi(bz, "town", 1, _T)
								or _sfi(bz, "saloon", 1, _T)
								or _sfi(bz, "camp", 1, _T)
								or _sfi(bz, "fort", 1, _T)
								or _sfi(bz, "mine", 1, _T)
							then
								return "Landmark"
							end
							return "Station"
						end
						bu.classifyStationCategory = bx
						local function by(bz)
							local ws = bs.getWorkspace()
							if not ws then
								return {}, {}
							end
							local bA = {}
							local bB = {}
							local bC = _slw(bs.trimString(_ts(bz or "")))
							if bC == "all" then
								bC = ""
							end
							local function bD(bE, bF)
								if not bE or bB[bE] then
									return
								end
								if bs.isAnyPlayerCharacter(bE) then
									return
								end
								local bG = bs.getBasePart(bE)
								if not bG then
									return
								end
								local bH = bx(bF .. " " .. bE.Name)
								if bC ~= "" and _slw(bH) ~= bC then
									return
								end
								bB[bE] = _T
								local bI = _sf("[%s] %s", bH, bE.Name)
								_tin(
									bA,
									{
										instance = bE,
										part = bG,
										category = bH,
										name = bE.Name,
										label = bI,
										position = bG.Position,
										cframe = bG.CFrame,
									}
								)
							end
							for _, bE in _ip(ws:GetChildren()) do
								local bF = _slw(bE.Name)
								local bG = _F
								for _, kw in _ip(bw) do
									if _sfi(bF, kw, 1, _T) then
										bG = _T
										break
									end
								end
								if bG then
									if bE:IsA("Folder") or bE:IsA("Model") then
										local bH = bE:GetChildren()
										if #bH == 0 then
											bD(bE, bE.Name)
										else
											for _, bI in _ip(bH) do
												if bI:IsA("Model") or bI:IsA("BasePart") or bI:IsA("Folder") then
													bD(bI, bE.Name)
												end
											end
										end
									elseif bE:IsA("BasePart") then
										bD(bE, bE.Name)
									end
								end
							end
							for _, bE in _ip(ws:GetDescendants()) do
								if bE:IsA("ProximityPrompt") or bE:IsA("ClickDetector") then
									local bF = bE.Parent
									if bF and not bs.isAnyPlayerCharacter(bF) then
										local bG = (
											bE:IsA("ProximityPrompt")
												and (_ts(bE.ObjectText) .. " " .. _ts(bE.ActionText))
											or ""
										)
											.. " "
											.. bF.Name
										local bH = bx(bG)
										if bH ~= "Station" then
											local bI = bF:FindFirstAncestorOfClass("Model") or bF
											bD(bI, bG)
										end
									end
								end
							end
							table.sort(bA, function(a, b)
								if a.category == b.category then
									return a.name < b.name
								end
								return a.category < b.category
							end)
							local bE = {}
							local bF = {}
							for _, bG in _ip(bA) do
								bF[bG.label] = (bF[bG.label] or 0) + 1
								if bF[bG.label] > 1 then
									bG.label = _sf("%s #%d", bG.label, bF[bG.label])
								end
								_tin(bE, bG.label)
							end
							bk.StationRecords = bA
							return bE, bA
						end
						bu.scanWorldStations = by
						local function bz(bA)
							local bB = by(bA)
							if #bB == 0 then
								bB = { "None" }
							end
							local bC = aX and aX.Options and aX.Options.BWStationSelect
							if bC and type(bC.SetValues) == "function" then
								_pc(bC.SetValues, bC, bB)
								local bD = bC.Value
								local bE = _F
								for _, bF in _ip(bB) do
									if bF == bD then
										bE = _T
										break
									end
								end
								if not bE and type(bC.SetValue) == "function" then
									_pc(bC.SetValue, bC, bB[1])
								end
							end
							return bB
						end
						bu.refreshStationDropdown = bz
						local function bA(bB, bC)
							local bD = bk.StationRecords
							if not bD or #bD == 0 then
								local bE, bF = by()
								bD = bF
							end
							local q = bs.trimString(_ts(bB or bi("BWStationSelect", "")))
							if q == "" or q == "None" then
								return _F, "No station selected"
							end
							local bE = nil
							for _, bF in _ip(bD) do
								if bF.label == q or bF.name == q then
									bE = bF
									break
								end
							end
							if not bE then
								local bF = _slw(q)
								for _, bG in _ip(bD) do
									if _sfi(_slw(bG.label), bF, 1, _T) then
										bE = bG
										break
									end
								end
							end
							if not bE or not bE.part or not bE.part.Parent then
								return _F, "Station missing"
							end
							local ok
							if bC then
								ok = bs.glideToTarget(bE.part, bi("BWGlideSpeed", 120), _vn(0, 3, 0))
							else
								ok = bs.teleportToTarget(bE.part, _vn(0, 3, 0))
							end
							return ok, ok and bE.label or "Teleport failed"
						end
						bu.teleportToStation = bA
						local function bB(bC)
							local bD = bk.StationRecords
							if not bD or #bD == 0 then
								local bE, bF = by()
								bD = bF
							end
							local q = bs.trimString(_ts(bC or bi("BWStationSelect", "")))
							for _, bE in _ip(bD) do
								if bE.label == q or bE.name == q then
									local bF = bt.activateInstance(bE.instance)
									return bF > 0, bE.label
								end
							end
							return _F, "Station not found"
						end
						bu.interactAtStation = bB
						local function bC(bD, bE)
							local pg = bs.getPlayerGui()
							if not pg then
								return 0
							end
							local bF = type(bD) == "table" and bD or bs.splitKeywords(bD)
							if #bF == 0 then
								return 0
							end
							local bG = 0
							local bH = _tn(bE) or 4
							for _, bI in _ip(pg:GetDescendants()) do
								if bG >= bH then
									break
								end
								if bI:IsA("GuiButton") and bI.Visible then
									local bJ = bI:IsA("TextButton") and bI.Text or ""
									local bK = _slw(_ts(bI.Name) .. " " .. _ts(bJ))
									for _, kw in _ip(bF) do
										if _sfi(bK, kw, 1, _T) then
											bt.clickGuiObject(bI)
											bG = bG + 1
											break
										end
									end
								end
							end
							return bG
						end
						bu.clickMatchingGuiButtons = bC
						local function bD(bE, bF)
							local bp = bs.getBackpack()
							local bG = bs.getCharacter()
							local bH = bs.getHumanoid()
							local bI = bs.splitKeywords(bE)
							local bJ = 0
							local function bK(bL)
								if not bL then
									return
								end
								for _, bM in _ip(bL:GetChildren()) do
									if bM:IsA("Tool") then
										local bN = #bI == 0 or bs.matchesKeyword(bM.Name, bI)
										if bN then
											if bF == "drop" then
												if bH and bM.Parent == bp then
													_pc(bH.EquipTool, bH, bM)
												end
												if bM.CanBeDropped then
													local ws = bs.getWorkspace()
													if ws then
														bM.Parent = ws
														bJ = bJ + 1
													end
												end
											elseif bF == "equip" then
												if bH and bM.Parent == bp then
													_pc(bH.EquipTool, bH, bM)
													bJ = bJ + 1
												end
											elseif bF == "activate" then
												if bH and bM.Parent == bp then
													_pc(bH.EquipTool, bH, bM)
												end
												_pc(bM.Activate, bM)
												bJ = bJ + 1
											end
										end
									end
								end
							end
							bK(bp)
							if bF ~= "equip" then
								bK(bG)
							end
							return bJ
						end
						bu.equipOrDropToolsByKeyword = bD
						local function bE(bF, bG)
							local bH = _slw(bs.trimString(_ts(bF or "sell")))
							if bH == "sell" then
								return bC({ "sell all", "sell", "confirm" }, 4)
							elseif bH == "appraise" then
								return bC({ "appraise", "inspect", "confirm" }, 4)
							elseif bH == "craft" or bH == "upgrade" then
								return bC({ "craft", "forge", "upgrade", "smelt", "confirm" }, 4)
							elseif bH == "deposit" or bH == "bank" then
								return bC({ "deposit", "store", "confirm" }, 4)
							elseif bH == "claim" or bH == "quest" or bH == "bounty" then
								return bC({ "accept", "claim", "turn in", "complete", "bounty", "quest" }, 4)
							elseif bH == "drop" then
								return bD(bG, "drop")
							end
							return 0
						end
						bu.triggerInventoryAction = bE
					end
					do
						local function bs(bt)
							if not aX or type(bt) ~= "string" or bt == "" then
								return _F
							end
							if aX.Options and aX.Options[bt] ~= nil then
								return _F
							end
							if aX.Toggles and aX.Toggles[bt] ~= nil then
								return _F
							end
							return _T
						end
						local function bt(bu, bw, bx)
							if not bu or type(bu.AddToggle) ~= "function" or not bs(bw) then
								return nil
							end
							local ok, by = bh("UI:Toggle:" .. bw, bu.AddToggle, bu, bw, bx)
							if ok then
								return by
							end
							return nil
						end
						local function bu(bw, bx, by)
							if not bw or type(bw.AddDropdown) ~= "function" or not bs(bx) then
								return nil
							end
							local ok, bz = bh("UI:Dropdown:" .. bx, bw.AddDropdown, bw, bx, by)
							if ok then
								return bz
							end
							return nil
						end
						local function bw(bx, by, bz)
							if not bx or type(bx.AddSlider) ~= "function" or not bs(by) then
								return nil
							end
							local ok, bA = bh("UI:Slider:" .. by, bx.AddSlider, bx, by, bz)
							if ok then
								return bA
							end
							return nil
						end
						local function bx(by, bz, bA)
							if not by or type(by.AddInput) ~= "function" or not bs(bz) then
								return nil
							end
							local ok, bB = bh("UI:Input:" .. bz, by.AddInput, by, bz, bA)
							if ok then
								return bB
							end
							return nil
						end
						local function by(bz, bA)
							if not bz or type(bz.AddButton) ~= "function" then
								return nil
							end
							local ok, bB = bh("UI:Button:" .. _ts(bA and bA.Text or "Btn"), bz.AddButton, bz, bA)
							if ok then
								return bB
							end
							return nil
						end
						local function bz(bA, bB, bC)
							if not bA or type(bA.AddGroupbox) ~= "function" then
								return nil
							end
							local ok, bD = bh("UI:Group:" .. _ts(bB), bA.AddGroupbox, bA, bB, bC)
							if ok then
								return bD
							end
							return nil
						end
						if aZ.WorldNPCTab then
							local bA = bz(aZ.WorldNPCTab, "NPC & Quest Automation", "users")
							if bA then
								bu(bA, "BWNPCFilterRole", {
									Text = "NPC Role Filter",
									Description = "Filter discovered NPCs by merchant, banker, blacksmith, quest, or bounty role.",
									Values = {
										"All",
										"Quest",
										"Bounty",
										"Merchant",
										"Bank",
										"Blacksmith",
										"Stable",
										"General",
									},
									Default = "All",
									Callback = function(bB)
										bm("BWNPCFilterRole", bB)
										bj.NPCs.refreshNPCDropdowns()
									end,
								})
								bu(bA, "BWNPCSelectExt", {
									Text = "Extended NPC Target",
									Description = "Filtered NPC target synced with NPC role selection.",
									Values = { "None" },
									Default = "None",
									Callback = function(bB)
										bm("BWNPCSelectExt", bB)
									end,
								})
								bw(bA, "BWGlideSpeed", {
									Text = "Glide Speed",
									Description = "Linear glide velocity used for NPC, station, and pad traversal.",
									Default = 120,
									Min = 30,
									Max = 350,
									Decimals = 0,
									Suffix = " sps",
									Callback = function(bB)
										bm("BWGlideSpeed", bB)
									end,
								})
								bt(bA, "BWAutoDialogue", {
									Text = "Auto Advance Dialogue",
									Description = "Automatically advances visible NPC dialogue prompts and choice buttons.",
									Default = _F,
									Callback = function(bB)
										bm("BWAutoDialogue", bB)
									end,
								})
								bt(bA, "BWAutoInteractNearestNPC", {
									Text = "Auto Interact Nearest NPC",
									Description = "Automatically triggers the nearest role-filtered NPC prompt in range.",
									Default = _F,
									Callback = function(bB)
										bm("BWAutoInteractNearestNPC", bB)
									end,
								})
								bt(bA, "BWAutoBoards", {
									Text = "Auto Quest/Bounty Boards & Stalls",
									Description = "Periodically interacts with nearby quest boards, bounty posters, and market stalls.",
									Default = _F,
									Callback = function(bB)
										bm("BWAutoBoards", bB)
									end,
								})
								by(bA, {
									Text = "Refresh NPCs",
									Description = "Rescan workspace NPC folders and update NPC dropdowns.",
									Callback = function()
										local bB = bj.NPCs.refreshNPCDropdowns()
										bl("NPC Scanner", "Found " .. _ts(#bB) .. " NPC entries.", 2.5)
									end,
								})
								by(bA, {
									Text = "TP + Interact Selected NPC",
									Description = "Teleports to the selected NPC and fires its prompt or dialogue.",
									Callback = function()
										local ok, bB = bj.NPCs.interactWithNPC(nil, _T)
										bl("NPC Interact", _ts(bB or (ok and "Success" or "Failed")), 2.5)
									end,
								})
								by(bA, {
									Text = "Glide To Selected NPC",
									Description = "Glides to the selected NPC without snapping.",
									Callback = function()
										local ok, bB = bj.NPCs.teleportToNPC(nil, _T)
										bl("NPC Glide", _ts(bB or (ok and "Arrived" or "Failed")), 2.5)
									end,
								})
							end
							local bB = bz(aZ.WorldNPCTab, "Landmarks, Stations & Inventory", "compass")
							if bB then
								bu(bB, "BWStationCategory", {
									Text = "Station Category",
									Description = "Filter towns, landmarks, banks, blacksmiths, shops, and quest/bounty boards.",
									Values = {
										"All",
										"Landmark",
										"Shop",
										"Bank",
										"Blacksmith",
										"QuestBoard",
										"BountyBoard",
										"Stable",
										"Station",
									},
									Default = "All",
									Callback = function(bC)
										bm("BWStationCategory", bC)
										bj.StationsAndInventory.refreshStationDropdown(bC)
									end,
								})
								bu(bB, "BWStationSelect", {
									Text = "Station / Landmark Target",
									Description = "Discovered town, shop, bank, blacksmith, or bounty station.",
									Values = { "None" },
									Default = "None",
									Callback = function(bC)
										bm("BWStationSelect", bC)
									end,
								})
								bx(bB, "BWItemKeywordInput", {
									Text = "Item / Sell / Drop Keywords",
									Description = "Comma-separated keywords for tool equip, drop, sell, or appraisal.",
									Default = "",
									Placeholder = "e.g. Ore, Pelt, Fish",
									Callback = function(bC)
										bm("BWItemKeywordInput", bC)
									end,
								})
								by(bB, {
									Text = "Scan Landmarks & Stations",
									Description = "Scans workspace landmarks, towns, shops, banks, and bounty boards.",
									Callback = function()
										local bC = bj.StationsAndInventory.refreshStationDropdown(
											bi("BWStationCategory", "All")
										)
										bl("World Stations", "Indexed " .. _ts(#bC) .. " station entries.", 2.5)
									end,
								})
								by(bB, {
									Text = "Teleport To Station",
									Description = "Teleports directly to the selected landmark or station.",
									Callback = function()
										local ok, bC = bj.StationsAndInventory.teleportToStation(nil, _F)
										bl("Station TP", _ts(bC or (ok and "Teleported" or "Failed")), 2.5)
									end,
								})
								by(bB, {
									Text = "Interact At Station",
									Description = "Triggers prompts or click detectors at the selected station.",
									Callback = function()
										local ok, bC = bj.StationsAndInventory.interactAtStation(nil)
										bl("Station Interact", _ts(bC or (ok and "Triggered" or "No prompt")), 2.5)
									end,
								})
								by(bB, {
									Text = "Sell / Appraise / Claim GUI",
									Description = "Clicks visible Sell, Appraise, Craft, or Quest Claim GUI buttons.",
									Callback = function()
										local c = bj.StationsAndInventory.triggerInventoryAction("sell")
											+ bj.StationsAndInventory.triggerInventoryAction("claim")
										bl("Station GUI", "Triggered " .. _ts(c) .. " matching GUI controls.", 2.5)
									end,
								})
								by(bB, {
									Text = "Drop Matching Tools",
									Description = "Drops backpack/equipped tools matching the keyword filter.",
									Callback = function()
										local c = bj.StationsAndInventory.equipOrDropToolsByKeyword(
											bi("BWItemKeywordInput", ""),
											"drop"
										)
										bl("Inventory Drop", "Dropped " .. _ts(c) .. " matching tool(s).", 2.5)
									end,
								})
							end
							local bC = bz(aZ.WorldNPCTab, "Purchase Pads & Ownership", "shopping-bag")
							if bC then
								local bD = type(bC.AddLabel) == "function" and bC:AddLabel("Green = owned | Red = not")
									or nil
								bt(bC, "BWShowOwnership", {
									Text = "Pad Ownership ESP (Green = owned | Red = not)",
									Description = "Highlights workspace PurchasePads green when owned and red when unowned.",
									Default = _F,
									Callback = function(bE)
										bm("BWShowOwnership", bE)
										if not bE then
											bj.PurchasePads.updateOwnershipESP()
										elseif bD and type(bD.SetText) == "function" then
											_pc(bD.SetText, bD, bj.PurchasePads.getOwnershipSummary())
										end
									end,
								})
								bt(bC, "BWAutoBuyItems", {
									Text = "Auto-Buy Interval Loop",
									Description = "Buys selected PurchasePads on the configured interval.",
									Default = _F,
									Callback = function(bE)
										bm("BWAutoBuyItems", bE)
									end,
								})
								bw(bC, "BWAutoBuyInterval", {
									Text = "Auto-Buy Interval",
									Description = "Seconds between automated purchase attempts.",
									Default = 1.5,
									Min = 0.2,
									Max = 15,
									Decimals = 1,
									Suffix = "s",
									Callback = function(bE)
										bm("BWAutoBuyInterval", bE)
									end,
								})
								bx(bC, "BWAutoBuyItemsFilter", {
									Text = "Auto-Buy Name Filter",
									Description = "Optional comma-separated pad names to match when auto-buying.",
									Default = "",
									Placeholder = "e.g. Ammo, Lantern, Saddle",
									Callback = function(bE)
										bm("BWAutoBuyItemsFilter", bE)
									end,
								})
								by(bC, {
									Text = "Refresh PurchasePads",
									Description = "Rescans PurchasePads and updates ownership summary.",
									Callback = function()
										local bE = bj.PurchasePads.refreshPadDropdowns()
										if bD and type(bD.SetText) == "function" then
											_pc(bD.SetText, bD, bj.PurchasePads.getOwnershipSummary())
										end
										bl("PurchasePads", "Indexed " .. _ts(#bE) .. " purchase pad(s).", 2.5)
									end,
								})
								by(bC, {
									Text = "Buy Selected PurchasePad",
									Description = "Teleports and buys the currently selected PurchasePad.",
									Callback = function()
										local ok, bE = bj.PurchasePads.buySelectedPad()
										bl("PurchasePad", _ts(bE or (ok and "Purchased" or "Failed")), 2.5)
									end,
								})
							end
							local bD = bz(aZ.WorldNPCTab, "Mounts, Fishing & Rejoin Spot", "map-pin")
							if bD then
								bt(bD, "BWMountSpeedEnabled", {
									Text = "Mount / Horse Speed Override",
									Description = "Applies configured walk/vehicle speed to your active horse or wagon.",
									Default = _F,
									Callback = function(bE)
										bm("BWMountSpeedEnabled", bE)
									end,
								})
								bw(bD, "BWMountSpeed", {
									Text = "Mount Speed",
									Description = "Target speed applied while riding your horse or wagon.",
									Default = 55,
									Min = 16,
									Max = 200,
									Decimals = 0,
									Suffix = " sps",
									Callback = function(bE)
										bm("BWMountSpeed", bE)
									end,
								})
								bt(bD, "AutoCollectFishingChest", {
									Text = "Auto Collect Fishing Chests",
									Description = "Collects spawned fishing/treasure chests when nearby.",
									Default = _F,
									Callback = function(bE)
										bm("AutoCollectFishingChest", bE)
									end,
								})
								bt(bD, "BWAutoUseShard", {
									Text = "Auto Use ArrowShard",
									Description = "Uses ArrowShard from Backpack/Character while auto-fishing or always.",
									Default = _F,
									Callback = function(bE)
										bm("BWAutoUseShard", bE)
									end,
								})
								bt(bD, "BWShardAlways", {
									Text = "Use ArrowShard Outside AutoFish",
									Description = "Allows ArrowShard usage even when AutoFish is disabled.",
									Default = _F,
									Callback = function(bE)
										bm("BWShardAlways", bE)
									end,
								})
								by(bD, {
									Text = "Mount / Summon Horse",
									Description = "Finds your owned horse/wagon and boards it or clicks the mount UI button.",
									Callback = function()
										local ok, bE = bj.FishingAndMounts.summonOrBoardMount()
										bl("Mount", _ts(bE or (ok and "Mounted" or "Must Be On Horse")), 2.5)
									end,
								})
								by(bD, {
									Text = "Save Fish Spot (bw_fishspots.txt)",
									Description = "Appends current CFrame to bw_fishspots.txt.",
									Callback = function()
										local ok, bE = bj.FishingAndMounts.appendFishSpot()
										bl("Fish Spots", ok and "Spot saved to " .. _ts(bE) or _ts(bE), 2.5)
									end,
								})
								by(bD, {
									Text = "TP Next Saved Fish Spot",
									Description = "Cycles to the next CFrame saved in bw_fishspots.txt.",
									Callback = function()
										local ok, bE = bj.FishingAndMounts.teleportToNextFishSpot()
										bl("Fish Spots", _ts(bE), 2.5)
									end,
								})
								bx(bD, "BWSavedSlotInput", {
									Text = "Position Slot Name",
									Description = "Named slot for Save / TP custom spot.",
									Default = "Default",
									Placeholder = "Default",
									Callback = function(bE)
										bm("BWSavedSlotInput", bE)
									end,
								})
								by(bD, {
									Text = "Save Current Spot",
									Description = "Saves your current CFrame into the named slot.",
									Callback = function()
										local ok, bE =
											bj.TeleportAndRejoin.saveCustomPosition(bi("BWSavedSlotInput", "Default"))
										bl("Saved Spot", ok and "Saved slot: " .. _ts(bE) or _ts(bE), 2.5)
									end,
								})
								by(bD, {
									Text = "TP To Saved Spot",
									Description = "Teleports back to the named saved CFrame.",
									Callback = function()
										local ok, bE = bj.TeleportAndRejoin.teleportToSavedPosition(
											bi("BWSavedSlotInput", "Default")
										)
										bl("Saved Spot", ok and "Teleported to " .. _ts(bE) or _ts(bE), 2.5)
									end,
								})
								by(bD, {
									Text = "Rejoin Same Spot",
									Description = "Writes rejoin_spot.json (300s TTL) and rejoins the current instance.",
									Callback = function()
										local ok, bE = bj.TeleportAndRejoin.rejoinSameSpot(_T)
										if not ok then
											bl("Rejoin Spot", _ts(bE), 3)
										end
									end,
								})
								bx(bD, "BWServerLinkInput", {
									Text = "Server Link / JobId",
									Description = "Paste a Roblox server URL with gameInstanceId=... or a JobId UUID.",
									Default = "",
									Placeholder = "gameInstanceId=...",
									Callback = function(bE)
										bm("BWServerLinkInput", bE)
									end,
								})
								by(bD, {
									Text = "Join Server By Link",
									Description = "Parses gameInstanceId UUID and teleports to that server.",
									Callback = function()
										local ok, bE =
											bj.TeleportAndRejoin.joinServerByLink(bi("BWServerLinkInput", ""))
										bl("Server Join", ok and "Joining " .. _ts(bE) or _ts(bE), 3)
									end,
								})
							end
						end
						if aZ.FarmTab then
							local bA = bz(aZ.FarmTab, "Entities, Mobs & Trees (Ext)", "skull")
							if bA then
								bt(bA, "BWMuleDestroy", {
									Text = "Auto Destroy Spawned Mules",
									Description = "Destroys newly spawned Mule models in Entities.",
									Default = _F,
									Callback = function(bB)
										bj.EntitiesAndMobs.setMuleDestroy(bB)
									end,
								})
								bt(bA, "BWFreezeMobs", {
									Text = "Freeze Nearby Mobs",
									Description = "Anchors hostile mobs within MobsRange in front of your camera/character.",
									Default = _F,
									Callback = function(bB)
										bm("BWFreezeMobs", bB)
										if not bB then
											bj.EntitiesAndMobs.unfreezeAllMobs()
										end
									end,
								})
								bw(bA, "MobsRange", {
									Text = "Mob Freeze Range",
									Description = "Maximum radius to scan for hostile mobs.",
									Default = 150,
									Min = 20,
									Max = 500,
									Decimals = 0,
									Suffix = " studs",
									Callback = function(bB)
										bm("MobsRange", bB)
									end,
								})
								bw(bA, "MobsDistance", {
									Text = "Mob Hold Distance",
									Description = "Forward distance in front of you for frozen mobs.",
									Default = 12,
									Min = 3,
									Max = 50,
									Decimals = 0,
									Suffix = " studs",
									Callback = function(bB)
										bm("MobsDistance", bB)
									end,
								})
								bw(bA, "MobsHeight", {
									Text = "Mob Hold Height",
									Description = "Vertical offset for frozen mobs.",
									Default = 0,
									Min = -15,
									Max = 30,
									Decimals = 1,
									Suffix = " studs",
									Callback = function(bB)
										bm("MobsHeight", bB)
									end,
								})
								bt(bA, "BWInstaKill", {
									Text = "Mob Void / InstaKill",
									Description = "Drops damaged mobs below threshold inside BWIKRange to void height.",
									Default = _F,
									Callback = function(bB)
										bm("BWInstaKill", bB)
									end,
								})
								bw(bA, "BWIKThreshold", {
									Text = "InstaKill HP Threshold",
									Description = "Maximum health percentage or missing-HP trigger for InstaKill.",
									Default = 99,
									Min = 1,
									Max = 100,
									Decimals = 0,
									Suffix = "%",
									Callback = function(bB)
										bm("BWIKThreshold", bB)
									end,
								})
								bu(bA, "BWTreeType", {
									Text = "Tree Farm Filter",
									Description = "Select Forest Trees, Swamp Trees, or All Trees.",
									Values = { "All Trees", "Forest Trees", "Swamp Trees" },
									Default = "All Trees",
									Callback = function(bB)
										bm("BWTreeType", bB)
									end,
								})
								bt(bA, "VampireAlert", {
									Text = "Vampire Spawn Alert",
									Description = "Notifies once per Vampire spawn in Entities.",
									Default = _T,
									Callback = function(bB)
										bm("VampireAlert", bB)
									end,
								})
							end
						end
						if aZ.ESPTab then
							local bA = bz(aZ.ESPTab, "World ESP (Mobs, Water, Corpses)", "eye")
							if bA then
								bt(bA, "MobESPEnabled", {
									Text = "Mob ESP",
									Description = "Displays hostile entities in workspace.Entities.",
									Default = _F,
									Callback = function(bB)
										bm("MobESPEnabled", bB)
										if not bB then
											bj.Utils.clearWorldESPStore(bk.MobESP)
										end
									end,
								})
								bt(bA, "MobESPShowDist", {
									Text = "Mob ESP Distance",
									Description = "Shows distance in studs on Mob ESP labels.",
									Default = _T,
									Callback = function(bB)
										bm("MobESPShowDist", bB)
									end,
								})
								bt(bA, "MobESPShowHP", {
									Text = "Mob ESP Health",
									Description = "Shows current/max HP on Mob ESP labels.",
									Default = _T,
									Callback = function(bB)
										bm("MobESPShowHP", bB)
									end,
								})
								bt(bA, "BWWaterESP", {
									Text = "Water Source ESP",
									Description = "Highlights nearby water sources and wells.",
									Default = _F,
									Callback = function(bB)
										bm("BWWaterESP", bB)
										if not bB then
											bj.Utils.clearWorldESPStore(bk.WaterESP)
										end
									end,
								})
								bt(bA, "CorpseSpotESP", {
									Text = "Corpse Spot ESP",
									Description = "Highlights dropped loot/corpse markers in workspace.",
									Default = _F,
									Callback = function(bB)
										bm("CorpseSpotESP", bB)
										if not bB then
											bj.Utils.clearWorldESPStore(bk.CorpseSpotESP)
										end
									end,
								})
							end
						end
						if aZ.UtilityTab then
							local bA = bz(aZ.UtilityTab, "World & Character Tweaks", "sliders")
							if bA then
								bt(bA, "BWAutoDeleteLeaderboard", {
									Text = "Delete CustomLeaderboard",
									Description = "Removes CustomLeaderboard.LeaderboardFrame automatically.",
									Default = _F,
									Callback = function(bB)
										bm("BWAutoDeleteLeaderboard", bB)
										bj.WorldTweaks.applyDeleteLeaderboard(bB)
									end,
								})
								bt(bA, "BWNoRecoil", {
									Text = "No Recoil / Spread",
									Description = "Zeros recoil and spread values on equipped tools.",
									Default = _F,
									Callback = function(bB)
										bm("BWNoRecoil", bB)
										if not bB then
											bj.WorldTweaks.restoreNoRecoil()
										end
									end,
								})
								bt(bA, "BWSpinBot", {
									Text = "SpinBot",
									Description = "Spins character root smoothly on RenderStepped.",
									Default = _F,
									Callback = function(bB)
										bm("BWSpinBot", bB)
										bj.WorldTweaks.applySpinBot(bB)
									end,
								})
								bt(bA, "BWDeleteMap", {
									Text = "Hide / Delete Map Geometry",
									Description = "Temporarily hides non-player map geometry and restores on toggle off.",
									Default = _F,
									Callback = function(bB)
										bm("BWDeleteMap", bB)
										bj.WorldTweaks.applyDeleteMap(bB)
									end,
								})
								bt(bA, "BWInvisible", {
									Text = "Local Invisible",
									Description = "Sets local character parts/decals to transparent and restores originals.",
									Default = _F,
									Callback = function(bB)
										bm("BWInvisible", bB)
										bj.WorldTweaks.applyInvisible(bB)
									end,
								})
								bt(bA, "BWFreezePos", {
									Text = "Freeze Local Position",
									Description = "Anchors your HumanoidRootPart in place.",
									Default = _F,
									Callback = function(bB)
										bm("BWFreezePos", bB)
									end,
								})
								bt(bA, "BWSitLoop", {
									Text = "Force Sit",
									Description = "Keeps Humanoid.Sit enabled while active.",
									Default = _F,
									Callback = function(bB)
										bm("BWSitLoop", bB)
									end,
								})
								bw(bA, "BWCharScale", {
									Text = "Character Scale",
									Description = "Adjusts BodyHeightScale / Width / Depth / HeadScale.",
									Default = 1,
									Min = 0.3,
									Max = 5,
									Decimals = 2,
									Suffix = "x",
									Callback = function(bB)
										bm("BWCharScale", bB)
										bj.WorldTweaks.applyCharacterScale(bB)
									end,
								})
								bx(bA, "BWPlayerTargetInput", {
									Text = "Player Target Query",
									Description = "Username or DisplayName prefix for Teleport / Attach.",
									Default = "",
									Placeholder = "Player name...",
									Callback = function(bB)
										bm("BWPlayerTargetInput", bB)
									end,
								})
								by(bA, {
									Text = "Teleport To Player",
									Description = "Teleports behind the queried player.",
									Callback = function()
										local ok, bB =
											bj.TeleportAndRejoin.teleportToPlayer(bi("BWPlayerTargetInput", ""))
										bl("Player TP", _ts(bB or (ok and "Teleported" or "Failed")), 2.5)
									end,
								})
								by(bA, {
									Text = "Attach Behind Player",
									Description = "Positions your root 3 studs behind the queried player.",
									Callback = function()
										local ok, bB =
											bj.TeleportAndRejoin.attachToPlayer(bi("BWPlayerTargetInput", ""))
										bl("Attach", _ts(bB or (ok and "Attached" or "Failed")), 2.5)
									end,
								})
								by(bA, {
									Text = "Reset Character Scale",
									Description = "Restores original character proportions.",
									Callback = function()
										bj.WorldTweaks.resetCharacterScale()
										bm("BWCharScale", 1)
										bl("Scale", "Restored character scale.", 2)
									end,
								})
							end
						end
					end
					do
						local function bs()
							bj.Utils.stopGlide()
							br(bk.SpinConn)
							bk.SpinConn = nil
							br(bk.RainConn)
							bk.RainConn = nil
							br(bk.LeaderboardConn)
							bk.LeaderboardConn = nil
							br(bk.MuleConn)
							bk.MuleConn = nil
							br(bk.VampireConn)
							bk.VampireConn = nil
							br(bk.WorkspaceChildConn)
							bk.WorkspaceChildConn = nil
							for _, bt in _ip(bk.Conns) do
								br(bt)
							end
							table.clear(bk.Conns)
							for _, bt in _ip(bk.NPCFolderConns) do
								br(bt)
							end
							table.clear(bk.NPCFolderConns)
							for _, bt in _ip(bk.PadFolderConns) do
								br(bt)
							end
							table.clear(bk.PadFolderConns)
							bj.Utils.clearWorldESPStore(bk.OwnershipESP)
							bj.Utils.clearWorldESPStore(bk.MobESP)
							bj.Utils.clearWorldESPStore(bk.CorpseSpotESP)
							bj.Utils.clearWorldESPStore(bk.WaterESP)
							bj.EntitiesAndMobs.unfreezeAllMobs()
							bj.WorldTweaks.restoreNoRecoil()
							if bk.ActiveLoopModes.deleteMap then
								bj.WorldTweaks.applyDeleteMap(_F)
							end
							if bk.ActiveLoopModes.invisible then
								bj.WorldTweaks.applyInvisible(_F)
							end
							if bk.ActiveLoopModes.freeze then
								local bt = bj.Utils.getRootPart()
								if bt then
									bt.Anchored = _F
								end
								bk.ActiveLoopModes.freeze = _F
							end
							if bk.ActiveLoopModes.sit then
								local bt = bj.Utils.getHumanoid()
								if bt then
									bt.Sit = _F
								end
								bk.ActiveLoopModes.sit = _F
							end
						end
						bj.cleanupAll = bs
						local function bt(dt)
							if S.Unloaded then
								return
							end
							local bu = bn()
							local bw = _tn(dt) or (bu - (bk.LastStepAt or bu))
							bk.LastStepAt = bu
							bj.NPCs.step(bu)
							bj.PurchasePads.step(bw, bu)
							bj.ChestsAndCorpses.step(bu)
							bj.EntitiesAndMobs.step(bu)
							bj.TreesAndResources.step(bu)
							bj.FishingAndMounts.step(bu)
							bj.WorldTweaks.step(bu)
						end
						if not bk.HooksRegistered then
							bk.HooksRegistered = _T
							bh("WorldExt:InitNPCWatchers", bj.NPCs.initWatchers)
							bh("WorldExt:InitPadWatchers", bj.PurchasePads.initWatchers)
							bh("WorldExt:InitEntityWatchers", bj.EntitiesAndMobs.initWatchers)
							bh(
								"WorldExt:ScanStations",
								bj.StationsAndInventory.refreshStationDropdown,
								bi("BWStationCategory", "All")
							)
							bh("WorldExt:RestoreRejoinSpot", bj.TeleportAndRejoin.restoreRejoinSpot)
							if bi("BWDeleteRain", _F) then
								bh("WorldExt:ApplyDeleteRain", bj.WorldTweaks.applyDeleteRain, _T)
							end
							_tin(S.StepHooks, { name = "Mod03QuestsNPCsBountiesWorld", fn = bt })
							_tin(S.UnloadHooks, function()
								bh("WorldExt:Cleanup", bs)
							end)
						end
					end
				end
			end)()
			if type(aV) == "function" then
				aV(aU)
			end
		end
		do
			local aV = (function()
				return function(aW)
					if type(aW) ~= "table" then
						return
					end
					local aX = aW.Library
					local aY = aW.Window
					local aZ = aW.Tabs or {}
					local S = aW.S
						or {
							Unloaded = _F,
							Connections = {},
							TempConnections = {},
							StepHooks = {},
							RenderHooks = {},
							UnloadHooks = {},
							State = {},
						}
					aW.S = S
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.Connections = S.Connections or {}
					local a0 = aW.State or S.State or {}
					aW.State = a0
					S.State = a0
					local a3 = aW.Connections or S.Connections
					local a4 = aW.RenderSteps or {}
					local a5 = aW.NoclipCache or {}
					local a6 = aW.SavedOriginals or {}
					local a7 = aW.Players or game:GetService("Players")
					local a8 = aW.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local a9 = aW.RunService or game:GetService("RunService")
					local a_ = aW.UserInputService or game:GetService("UserInputService")
					local ba = aW.TweenService or game:GetService("TweenService")
					local bc = aW.Lighting or game:GetService("Lighting")
					local bd = aW.LocalPlayer or (a7 and a7.LocalPlayer)
					local be = aW.safeCall
						or function(bf, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, bh = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:MoveExt] " .. _ts(bf) .. ": " .. _ts(bh))
							end
							return ok, bh
						end
					local bf = aW.getFlag
						or function(bh, bi)
							if type(a0) == "table" and a0[bh] ~= nil then
								return a0[bh]
							end
							if aX and aX.Flags and aX.Flags[bh] ~= nil then
								return aX.Flags[bh]
							end
							if aX and aX.Options and aX.Options[bh] ~= nil and aX.Options[bh].Value ~= nil then
								return aX.Options[bh].Value
							end
							if aX and aX.Toggles and aX.Toggles[bh] ~= nil and aX.Toggles[bh].Value ~= nil then
								return aX.Toggles[bh].Value
							end
							return bi
						end
					local bh = aW.MoveExt or {}
					aW.MoveExt = bh
					bh.Version = "4.0.0"
					bh.Connections = bh.Connections or {}
					bh.Tasks = bh.Tasks or {}
					bh.Caches = bh.Caches or {}
					bh._RegisteredButtons = bh._RegisteredButtons or {}
					local bi = {}
					bh.Util = bi
					local bj = {
						Unloaded = _F,
						Connections = {},
						StepTimes = {
							Walk = 0,
							Fly = 0,
							Stamina = 0,
							Noclip = 0,
							Fall = 0,
							Water = 0,
							Void = 0,
							Attach = 0,
							Spectate = 0,
							Physics = 0,
							Locations = 0,
						},
						Saved = {
							WalkSpeed = nil,
							JumpPower = nil,
							JumpHeight = nil,
							UseJumpPower = nil,
							Gravity = nil,
							CameraSubject = nil,
							AutoRotate = nil,
						},
						Caches = {
							Noclip = a5,
							Invis = {},
							StaminaValues = {},
							StaminaAttrs = {},
							Locations = {},
							Waypoints = {},
							FishSpots = {},
							PlayerList = {},
						},
						Fly = { Active = _F, BV = nil, BG = nil, CFrame = nil, NoclipBackup = {} },
						Water = { Platform = nil, DisabledSwim = _F, LastSurfaceY = nil },
						Void = { LastSafeCFrame = nil, LastSafeAt = 0, FloorPart = nil, RecoverCount = 0, LastRecoverAt = 0 },
						Tween = {
							Active = _F,
							CancelRequested = _F,
							CurrentTween = nil,
							Token = 0,
							TargetCF = nil,
							StartedAt = 0,
							NoclipSaved = {},
						},
						SpotFreeze = { Active = _F, CFrame = nil },
						Physics = {
							Freeze = _F,
							Spin = _F,
							FastSpin = _F,
							Sit = _F,
							Ragdoll = _F,
							Invisible = _F,
							BigHead = _F,
							SpinAngle = 0,
						},
						Attach = { Active = _F, OrbitAngle = 0 },
						Spectate = { Active = _F, TargetPlayer = nil, OrigSubject = nil },
						Stamina = { HookInstalled = _F, OldNamecall = nil },
						FishSpotIndex = 1,
						ActiveThread = nil,
					}
					bh.Runtime = bj
					local bk = nil
					do
						local function bl(bm, bn, bo)
							if type(bm[bn]) ~= "table" then
								bm[bn] = {}
							end
							local bq = bm[bn]
							for k, v in _pr(bo) do
								if bq[k] == nil then
									bq[k] = v
								end
							end
							return bq
						end
						bk = bl(
							a0,
							"MoveExt",
							{
								WalkMode = "Humanoid",
								CFrameSpeed = 36,
								CFrameWallCheck = _T,
								SprintMultiplier = 1.35,
								AutoSprint = _F,
								AirStrafe = _F,
								AirStrafeAccel = 18,
								JumpPowerEnabled = _F,
								JumpPowerValue = 50,
								InfiniteJumpPower = 55,
								BunnyHop = _F,
								BunnyHopSpeed = 34,
								FlyMode = "BodyVelocity",
								FlyVerticalSpeed = 1.0,
								FlyHoverStabilize = _T,
								FlyNoclipAssist = _F,
								InfiniteStamina = _F,
								StaminaRestoreInterval = 0.05,
								StaminaHookRemote = _T,
								NoclipMode = "CharacterParts",
								NoclipTools = _T,
								NoFallDamage = _F,
								NoFallMode = "Hybrid",
								FallClampSpeed = 48,
								WaterWalk = _F,
								WaterWalkOffset = 2.8,
								SwimBoost = _F,
								SwimSpeed = 55,
								AntiDrown = _F,
								TweenSpeed = 95,
								TweenPathMode = "SkyArc",
								TweenSkyOffset = 55,
								TweenUndergroundY = -65,
								TweenSegmentStep = 140,
								TweenNoclip = _T,
								AntiVoid = _F,
								AntiVoidMode = "ReturnLastSafe",
								VoidRecoverY = -120,
								VoidPlatform = _F,
								ClickTPModifier = "LeftControl",
								ClickTPUseTween = _F,
								TPUseTween = _F,
								TPPlayerSelect = "-- None --",
								TPLocationSelect = "-- None --",
								WaypointName = "Spot 1",
								SelectedWaypoint = "-- None --",
								FreezeCharacter = _F,
								SpinCharacter = _F,
								FastSpin = _F,
								SpinSpeedDeg = 40,
								ForceSit = _F,
								PlatformStandRagdoll = _F,
								ClientInvisible = _F,
								BigHead = _F,
								CharacterScale = 1.0,
								AttachEnabled = _F,
								AttachTargetPlayer = "-- None --",
								AttachMode = "Behind",
								AttachYOffset = 0,
								AttachZOffset = 3.5,
								AttachOrbitRadius = 5,
								AttachOrbitSpeed = 2.5,
								SpectateEnabled = _F,
								SpectatePlayers = "-- None --",
								QuickKeybinds = _F,
							}
						)
						bh.State = bk
					end
					do
						function bi.getNow()
							if type(tick) == "function" then
								return tick()
							end
							return os.clock()
						end
						function bi.getWorkspace()
							if workspace ~= nil then
								return workspace
							end
							if game and type(game.GetService) == "function" then
								local ok, ws = _pc(game.GetService, game, "Workspace")
								if ok then
									return ws
								end
							end
							return nil
						end
						function bi.getCamera()
							local ws = bi.getWorkspace()
							if ws then
								return ws.CurrentCamera or ws:FindFirstChildOfClass("Camera")
							end
							return nil
						end
						function bi.getCharacter()
							if aW.getCharacter and type(aW.getCharacter) == "function" then
								return aW.getCharacter()
							end
							if bd then
								return bd.Character
							end
							return nil
						end
						function bi.getHumanoid(bl)
							local c = bl or bi.getCharacter()
							if c and _tf(c) == "Instance" then
								return c:FindFirstChildOfClass("Humanoid")
							end
							return nil
						end
						function bi.getRoot(bl)
							local c = bl or bi.getCharacter()
							if c and _tf(c) == "Instance" then
								return c:FindFirstChild("HumanoidRootPart")
									or c.PrimaryPart
									or c:FindFirstChild("Torso")
									or c:FindFirstChild("UpperTorso")
							end
							return nil
						end
						function bi.isAlive(bl)
							local c = bl or bi.getCharacter()
							if not c or not c.Parent then
								return _F
							end
							local bm = bi.getHumanoid(c)
							local bn = bi.getRoot(c)
							return bm ~= nil and bn ~= nil and bm.Health > 0
						end
						function bi.notify(bl, bm, bn)
							if aX and type(aX.Notify) == "function" then
								_pc(
									aX.Notify,
									aX,
									{ Title = _ts(bl or "Movement"), Description = _ts(bm or ""), Time = _tn(bn) or 3 }
								)
							end
						end
						function bi.trackConn(bl, bm)
							if bl and bj.Connections[bl] then
								local bn = bj.Connections[bl]
								_pc(function()
									bn:Disconnect()
								end)
								bj.Connections[bl] = nil
							end
							if bm then
								if bl then
									bj.Connections[bl] = bm
								end
								_tin(bh.Connections, bm)
							end
							return bm
						end
						function bi.clearConn(bl)
							if bl and bj.Connections[bl] then
								local bm = bj.Connections[bl]
								_pc(function()
									bm:Disconnect()
								end)
								bj.Connections[bl] = nil
							end
						end
						function bi.safeSpawn(fn, ...)
							if type(task) == "table" and type(task.spawn) == "function" then
								return _tks(fn, ...)
							end
							return nil
						end
						function bi.safeDelay(bl, fn, ...)
							if type(task) == "table" and type(task.delay) == "function" then
								return _tkd(bl, fn, ...)
							end
							return nil
						end
						function bi.safeWait(bl)
							if type(task) == "table" and type(task.wait) == "function" then
								return _tkw(bl)
							end
							return 0
						end
						function bi.canAddFlag(bl)
							if not aX or type(bl) ~= "string" then
								return _F
							end
							if aX.Options and aX.Options[bl] ~= nil then
								return _F
							end
							if aX.Toggles and aX.Toggles[bl] ~= nil then
								return _F
							end
							return _T
						end
						function bi.canAddButton(bl, bm)
							local id = _ts(bl) .. ":" .. _ts(bm)
							if bh._RegisteredButtons[id] then
								return _F
							end
							bh._RegisteredButtons[id] = _T
							return _T
						end
						function bi.readFlag(bl, bm)
							if bk[bl] ~= nil then
								return bk[bl]
							end
							return bf(bl, bm)
						end
						function bi.resolveDropdownValue(bl)
							if type(bl) == "string" then
								return bl
							elseif type(bl) == "table" then
								local bm = next(bl)
								if type(bm) == "string" then
									return bm
								end
							end
							return nil
						end
						function bi.getPartFromInstance(bl)
							if not bl or _tf(bl) ~= "Instance" then
								return nil
							end
							if bl:IsA("BasePart") then
								return bl
							end
							if bl:IsA("Model") then
								return bl:FindFirstChild("HumanoidRootPart")
									or bl.PrimaryPart
									or bl:FindFirstChildWhichIsA("BasePart", _T)
							end
							return bl:FindFirstChildWhichIsA("BasePart", _T)
						end
						function bi.resolveCFrame(bl)
							if _tf(bl) == "CFrame" then
								return bl
							elseif _tf(bl) == "Vector3" then
								return _cf(bl)
							elseif _tf(bl) == "Instance" then
								if bl:IsA("BasePart") then
									return bl.CFrame
								elseif bl:IsA("Model") then
									local bm = bi.getPartFromInstance(bl)
									if bm then
										return bm.CFrame
									end
									local ok, bn = _pc(bl.GetPivot, bl)
									if ok and _tf(bn) == "CFrame" then
										return bn
									end
								else
									local bm = bl:FindFirstChildWhichIsA("BasePart", _T)
									if bm then
										return bm.CFrame
									end
								end
							end
							return nil
						end
						function bi.raycastExclude(bl, bm, bn)
							local ws = bi.getWorkspace()
							if not ws then
								return nil
							end
							local bo = {}
							local bq = bi.getCharacter()
							if bq then
								_tin(bo, bq)
							end
							if bj.Water.Platform then
								_tin(bo, bj.Water.Platform)
							end
							if bj.Void.FloorPart then
								_tin(bo, bj.Void.FloorPart)
							end
							if type(bn) == "table" then
								for _, br in _ip(bn) do
									if _tf(br) == "Instance" then
										_tin(bo, br)
									end
								end
							end
							local br = _RP.new()
							br.FilterType = Enum.RaycastFilterType.Exclude
							br.FilterDescendantsInstances = bo
							br.IgnoreWater = _F
							return ws:Raycast(bl, bm, br)
						end
						function bi.getGroundBelow(bl, bm)
							local bn = _tn(bm) or 400
							local bo = bi.raycastExclude(bl + _vn(0, 2, 0), _vn(0, -bn, 0))
							if bo then
								return bo.Position, bo.Instance, bo.Material
							end
							return nil, nil, nil
						end
						function bi.hookOptionChanged(bl, fn)
							if not aX or not aX.Options then
								return
							end
							local bm = aX.Options[bl]
							if type(bm) == "table" and type(bm.OnChanged) == "function" then
								bm:OnChanged(function(bn)
									be("MoveExt.Opt:" .. bl, fn, bn)
								end)
							end
						end
						function bi.resolveExecFn(bl)
							local g = _rg(_G, bl)
							if type(g) == "function" then
								return g
							end
							local gg = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(gg) == "function" then
								local ok, bm = _pc(gg)
								if ok and type(bm) == "table" and type(bm[bl]) == "function" then
									return bm[bl]
								end
							end
							return nil
						end
					end
					local bl = {}
					bh.Walk = bl
					do
						local function bm()
							if a4.ZHSpeed then
								_pc(function()
									a9:UnbindFromRenderStep("ZHSpeed")
								end)
								a4.ZHSpeed = nil
							else
								_pc(function()
									a9:UnbindFromRenderStep("ZHSpeed")
								end)
							end
						end
						function bl.getTargetSpeed()
							local bn = _tn(bf("SpeedhackSpeed", a0.SpeedhackSpeed or 32)) or 32
							bn = _mc(bn, 0, 500)
							if bk.AutoSprint and a_ then
								local bo = a_:IsKeyDown(Enum.KeyCode.LeftShift) or a_:IsKeyDown(Enum.KeyCode.RightShift)
								if bo then
									bn = _mc(bn * (_tn(bk.SprintMultiplier) or 1.35), 0, 500)
								end
							end
							return bn
						end
						function bl.applyHumanoidSpeed(bn)
							local bo = bi.getHumanoid()
							if not bo then
								return
							end
							if bj.Saved.WalkSpeed == nil then
								bj.Saved.WalkSpeed = bo.WalkSpeed
								if a6.WalkSpeed == nil then
									a6.WalkSpeed = bo.WalkSpeed
								end
							end
							local bq = _mc(_tn(bn) or 16, 0, 500)
							if bo.WalkSpeed ~= bq then
								bo.WalkSpeed = bq
							end
						end
						function bl.applyCFrameStep(dt)
							local bn = bi.getRoot()
							local bo = bi.getHumanoid()
							if not bn or not bo then
								return
							end
							local bq = bo.MoveDirection
							if bq.Magnitude < 0.01 then
								return
							end
							local br = _tn(bk.CFrameSpeed) or 36
							local bs = _mx(0, br - bo.WalkSpeed)
							if bs <= 0.1 then
								return
							end
							local bt = _vn(bq.X, 0, bq.Z)
							if bt.Magnitude < 0.001 then
								return
							end
							local bu = bs * _mc(dt or 0.016, 0.001, 0.1)
							local bw = bt.Unit * bu
							if bk.CFrameWallCheck and not a0.Noclip then
								local bx = bi.raycastExclude(bn.Position, bw + bt.Unit * 2.2)
								if bx and bx.Instance and bx.Instance.CanCollide then
									local by = _mx(0, (bx.Position - bn.Position).Magnitude - 2.0)
									if by <= 0.05 then
										return
									end
									bw = bt.Unit * _mn(bu, by)
								end
							end
							bn.CFrame = bn.CFrame + bw
						end
						function bl.applyVelocityStep()
							local bn = bi.getRoot()
							local bo = bi.getHumanoid()
							if not bn or not bo then
								return
							end
							local bq = bo.MoveDirection
							if bq.Magnitude < 0.01 then
								return
							end
							local br = bl.getTargetSpeed()
							local bs = _vn(bq.X, 0, bq.Z)
							if bs.Magnitude < 0.001 then
								return
							end
							local bt = bs.Unit * br
							local bu = bn.AssemblyLinearVelocity
							bn.AssemblyLinearVelocity = _vn(bt.X, bu.Y, bt.Z)
						end
						function bl.applyAirStrafe(dt)
							if not bk.AirStrafe then
								return
							end
							local bn = bi.getRoot()
							local bo = bi.getHumanoid()
							if not bn or not bo then
								return
							end
							if bo.FloorMaterial ~= Enum.Material.Air then
								return
							end
							local bq = bo.MoveDirection
							if bq.Magnitude < 0.05 then
								return
							end
							local br = _vn(bq.X, 0, bq.Z)
							if br.Magnitude < 0.001 then
								return
							end
							br = br.Unit
							local bs = bn.AssemblyLinearVelocity
							local bt = _vn(bs.X, 0, bs.Z)
							local bu = _mx(bl.getTargetSpeed(), 24)
							local bw = (_tn(bk.AirStrafeAccel) or 18) * _mc(dt or 0.016, 0.001, 0.08)
							local bx = br * _mx(bt.Magnitude, bu)
							local by = bt:Lerp(bx, _mc(bw * 0.25, 0.05, 0.9))
							if by.Magnitude > bu * 1.25 then
								by = by.Unit * (bu * 1.25)
							end
							bn.AssemblyLinearVelocity = _vn(by.X, bs.Y, by.Z)
						end
						function bl.applyAutoSprint()
							if not bk.AutoSprint or a0.Speedhack then
								return
							end
							local bn = bi.getHumanoid()
							if not bn then
								return
							end
							if bn.MoveDirection.Magnitude > 0.05 then
								local bo = bj.Saved.WalkSpeed or 16
								local bq = _mc(bo * (_tn(bk.SprintMultiplier) or 1.35), 16, 500)
								if bn.WalkSpeed < bq then
									bn.WalkSpeed = bq
								end
							end
						end
						function bl.applyJumpPower()
							local bn = bi.getHumanoid()
							if not bn then
								return
							end
							if bk.JumpPowerEnabled then
								if bj.Saved.UseJumpPower == nil then
									bj.Saved.UseJumpPower = bn.UseJumpPower
									bj.Saved.JumpPower = bn.JumpPower
									bj.Saved.JumpHeight = bn.JumpHeight
								end
								bn.UseJumpPower = _T
								local jp = _mc(_tn(bk.JumpPowerValue) or 50, 0, 350)
								if bn.JumpPower ~= jp then
									bn.JumpPower = jp
								end
							elseif bj.Saved.UseJumpPower ~= nil then
								bn.UseJumpPower = bj.Saved.UseJumpPower
								if bj.Saved.JumpPower ~= nil then
									bn.JumpPower = bj.Saved.JumpPower
								end
								if bj.Saved.JumpHeight ~= nil then
									bn.JumpHeight = bj.Saved.JumpHeight
								end
								bj.Saved.UseJumpPower = nil
								bj.Saved.JumpPower = nil
								bj.Saved.JumpHeight = nil
							end
						end
						function bl.setZHSpeed(bn)
							bm()
							if bn and bk.WalkMode == "ZHSpeed" then
								a4.ZHSpeed = _T
								a9:BindToRenderStep("ZHSpeed", Enum.RenderPriority.Input.Value, function()
									if S.Unloaded or not a0.Speedhack then
										bm()
										return
									end
									bl.applyHumanoidSpeed(bl.getTargetSpeed())
								end)
							end
						end
						function bl.setEnabled(bn, bo)
							a0.Speedhack = bn and _T or _F
							if bo ~= nil then
								a0.SpeedhackSpeed = _mc(_tn(bo) or 32, 0, 500)
							end
							if type(aW.clearConnection) == "function" then
								aW.clearConnection("Speedhack")
							end
							if not a0.Speedhack then
								bm()
								local bq = bi.getHumanoid()
								if bq then
									bq.WalkSpeed = bj.Saved.WalkSpeed or a6.WalkSpeed or 16
								end
								bj.Saved.WalkSpeed = nil
								a6.WalkSpeed = nil
							else
								bl.setZHSpeed(_T)
							end
						end
						function bl.step(dt)
							if S.Unloaded or bj.Unloaded then
								return
							end
							if a0.Speedhack then
								if a3.Speedhack and type(aW.clearConnection) == "function" then
									aW.clearConnection("Speedhack")
								end
								local bn = bk.WalkMode or "Humanoid"
								local bo = bl.getTargetSpeed()
								if bn == "Humanoid" or bn == "Hybrid" or bn == "ZHSpeed" then
									bl.applyHumanoidSpeed(bo)
								end
								if bn == "CFrame" or bn == "Hybrid" then
									bl.applyCFrameStep(dt)
								elseif bn == "Velocity" then
									bl.applyVelocityStep()
								end
							elseif bk.AutoSprint then
								bl.applyAutoSprint()
							end
							bl.applyAirStrafe(dt)
							bl.applyJumpPower()
						end
						function bl.restore()
							bm()
							local bn = bi.getHumanoid()
							if bn then
								bn.WalkSpeed = bj.Saved.WalkSpeed or a6.WalkSpeed or 16
								if bj.Saved.UseJumpPower ~= nil then
									bn.UseJumpPower = bj.Saved.UseJumpPower
								end
								if bj.Saved.JumpPower ~= nil then
									bn.JumpPower = bj.Saved.JumpPower
								end
								if bj.Saved.JumpHeight ~= nil then
									bn.JumpHeight = bj.Saved.JumpHeight
								end
							end
							bj.Saved.WalkSpeed = nil
							a6.WalkSpeed = nil
							bj.Saved.UseJumpPower = nil
							bj.Saved.JumpPower = nil
							bj.Saved.JumpHeight = nil
						end
					end
					local bm = {}
					bh.Fly = bm
					do
						local function bn(bo)
							local bq = _V3.zero
							if bo and a_ then
								if a_:IsKeyDown(Enum.KeyCode.W) then
									bq += bo.CFrame.LookVector
								end
								if a_:IsKeyDown(Enum.KeyCode.S) then
									bq -= bo.CFrame.LookVector
								end
								if a_:IsKeyDown(Enum.KeyCode.D) then
									bq += bo.CFrame.RightVector
								end
								if a_:IsKeyDown(Enum.KeyCode.A) then
									bq -= bo.CFrame.RightVector
								end
								local br = _tn(bk.FlyVerticalSpeed) or 1.0
								if a_:IsKeyDown(Enum.KeyCode.Space) or a_:IsKeyDown(Enum.KeyCode.E) then
									bq += _vn(0, br, 0)
								end
								if a_:IsKeyDown(Enum.KeyCode.LeftControl) or a_:IsKeyDown(Enum.KeyCode.Q) then
									bq -= _vn(0, br, 0)
								end
							end
							if bq.Magnitude < 0.01 then
								local br = bi.getHumanoid()
								if br and br.MoveDirection.Magnitude > 0.05 and bo then
									local bs = _vn(bo.CFrame.LookVector.X, 0, bo.CFrame.LookVector.Z)
									if bs.Magnitude > 0.001 then
										bq = br.MoveDirection
									end
								end
							end
							if bq.Magnitude > 0 then
								bq = bq.Unit
							end
							return bq
						end
						function bm.clearMovers()
							if a4.MoveExtFly then
								_pc(function()
									a9:UnbindFromRenderStep("MoveExtFly")
								end)
								a4.MoveExtFly = nil
							end
							_pc(function()
								a9:UnbindFromRenderStep("Fly")
							end)
							if bj.Fly.BV then
								_pc(function()
									bj.Fly.BV:Destroy()
								end)
								bj.Fly.BV = nil
							end
							if bj.Fly.BG then
								_pc(function()
									bj.Fly.BG:Destroy()
								end)
								bj.Fly.BG = nil
							end
							if a6.FlyBV then
								_pc(function()
									a6.FlyBV:Destroy()
								end)
								a6.FlyBV = nil
							end
							if a6.FlyBG then
								_pc(function()
									a6.FlyBG:Destroy()
								end)
								a6.FlyBG = nil
							end
							local bo = bi.getHumanoid()
							if bo then
								bo.PlatformStand = _F
							end
							for bq, br in _pr(bj.Fly.NoclipBackup) do
								if _tf(bq) == "Instance" and bq.Parent and bq:IsA("BasePart") then
									if not a0.Noclip then
										bq.CanCollide = br
									end
								end
							end
							table.clear(bj.Fly.NoclipBackup)
							bj.Fly.CFrame = nil
							bj.Fly.Active = _F
						end
						function bm.ensureMovers(bo, bq)
							if not bo or not bq then
								return _F
							end
							local br = bk.FlyMode or "BodyVelocity"
							if br == "CFrame" then
								if not bj.Fly.CFrame then
									bj.Fly.CFrame = bo.CFrame
								end
								bq.PlatformStand = _T
								return _T
							end
							if not bj.Fly.BV or bj.Fly.BV.Parent ~= bo then
								if bj.Fly.BV then
									_pc(function()
										bj.Fly.BV:Destroy()
									end)
								end
								local bv = _iw("BodyVelocity")
								bv.Name = "_KH_FlyBV"
								bv.MaxForce = _vn(1e6, 1e6, 1e6)
								bv.Velocity = _V3.zero
								bv.Parent = bo
								bj.Fly.BV = bv
								a6.FlyBV = bv
							end
							if not bj.Fly.BG or bj.Fly.BG.Parent ~= bo then
								if bj.Fly.BG then
									_pc(function()
										bj.Fly.BG:Destroy()
									end)
								end
								local bg = _iw("BodyGyro")
								bg.Name = "_KH_FlyBG"
								bg.MaxTorque = _vn(1e6, 1e6, 1e6)
								bg.P = 90000
								bg.D = 500
								bg.CFrame = bo.CFrame
								bg.Parent = bo
								bj.Fly.BG = bg
								a6.FlyBG = bg
							end
							bq.PlatformStand = _T
							return _T
						end
						function bm.stepRender(dt)
							if S.Unloaded or bj.Unloaded then
								return
							end
							if not a0.Fly then
								if bj.Fly.Active then
									bm.clearMovers()
								end
								return
							end
							if a3.Fly and type(aW.clearConnection) == "function" then
								aW.clearConnection("Fly")
							end
							if bj.Tween.Active then
								return
							end
							local bo = bi.getRoot()
							local bq = bi.getHumanoid()
							local br = bi.getCamera()
							if not bo or not bq or not br or bq.Health <= 0 then
								bm.clearMovers()
								return
							end
							bj.Fly.Active = _T
							if bk.FlyNoclipAssist then
								local bs = bi.getCharacter()
								if bs then
									for _, bt in _ip(bs:GetDescendants()) do
										if bt:IsA("BasePart") then
											if bj.Fly.NoclipBackup[bt] == nil then
												bj.Fly.NoclipBackup[bt] = bt.CanCollide
											end
											bt.CanCollide = _F
										end
									end
								end
							end
							local bs = _mc(_tn(bf("FlySpeed", a0.FlySpeed or 65)) or 65, 1, 500)
							local bt = bn(br)
							local bu = bk.FlyMode or "BodyVelocity"
							if bu == "CFrame" then
								bm.ensureMovers(bo, bq)
								local bw = bj.Fly.CFrame or bo.CFrame
								local bx = bt * bs * _mc(dt or 0.016, 0.001, 0.08)
								local by = bw.Position + bx
								local bz = _CF.lookAt(by, by + br.CFrame.LookVector)
								bj.Fly.CFrame = bz
								bo.CFrame = bz
								bo.AssemblyLinearVelocity = _V3.zero
								bo.AssemblyAngularVelocity = _V3.zero
							elseif bu == "Velocity" then
								bq.PlatformStand = _F
								local bw = bt * bs
								if bt.Magnitude < 0.01 and bk.FlyHoverStabilize then
									bw = _vn(0, 1.5, 0)
								end
								bo.AssemblyLinearVelocity = bw
								bo.AssemblyAngularVelocity = _V3.zero
							else
								if not bm.ensureMovers(bo, bq) then
									return
								end
								if bt.Magnitude > 0 then
									bj.Fly.BV.Velocity = bt * bs
								elseif bk.FlyHoverStabilize then
									bj.Fly.BV.Velocity = _V3.zero
									bo.AssemblyLinearVelocity = _V3.zero
								else
									bj.Fly.BV.Velocity = _V3.zero
								end
								bj.Fly.BG.CFrame = br.CFrame
							end
						end
						function bm.setEnabled(bo, bq)
							a0.Fly = bo and _T or _F
							if bq ~= nil then
								a0.FlySpeed = _mc(_tn(bq) or 65, 1, 500)
							end
							if type(aW.clearConnection) == "function" then
								aW.clearConnection("Fly")
							end
							if not a0.Fly then
								bm.clearMovers()
							end
						end
					end
					local bn = {}
					bh.Stamina = bn
					do
						local bo = { "Stamina", "SprintStamina", "Energy", "Endurance", "HorseStamina", "MountStamina" }
						local bq = {
							Stamina = "MaxStamina",
							SprintStamina = "MaxSprintStamina",
							Energy = "MaxEnergy",
							Endurance = "MaxEndurance",
							HorseStamina = "MaxHorseStamina",
							MountStamina = "MaxMountStamina",
						}
						local br = { "Exhausted", "StaminaExhausted", "OutOfStamina", "Fatigued" }
						local function bs(bt)
							if not bt or _tf(bt) ~= "Instance" then
								return
							end
							for _, bu in _ip(bo) do
								local bw = bt:GetAttribute(bu)
								if type(bw) == "number" then
									if bj.Caches.StaminaAttrs[bt] == nil then
										bj.Caches.StaminaAttrs[bt] = {}
									end
									if bj.Caches.StaminaAttrs[bt][bu] == nil then
										bj.Caches.StaminaAttrs[bt][bu] = bw
									end
									local bx = bt:GetAttribute(bq[bu] or "MaxStamina")
									local by = (type(bx) == "number" and bx > 0) and bx or 100
									if bw < by then
										bt:SetAttribute(bu, by)
									end
								end
							end
							for _, bu in _ip(br) do
								local bw = bt:GetAttribute(bu)
								if bw == _T then
									bt:SetAttribute(bu, _F)
								end
							end
							for _, bu in _ip(bt:GetChildren()) do
								if bu:IsA("NumberValue") or bu:IsA("IntValue") then
									local bw = bu.Name:lower()
									if
										bw == "stamina"
										or bw == "energy"
										or bw == "endurance"
										or bw == "sprintstamina"
									then
										if bj.Caches.StaminaValues[bu] == nil then
											bj.Caches.StaminaValues[bu] = bu.Value
										end
										local bx = bt:FindFirstChild("Max" .. bu.Name)
											or bt:FindFirstChild("MaxStamina")
										local by = (
											bx
											and (bx:IsA("NumberValue") or bx:IsA("IntValue"))
											and bx.Value > 0
										)
												and bx.Value
											or _mx(100, bu.Value)
										if bu.Value < by then
											bu.Value = by
										end
									end
								elseif bu:IsA("BoolValue") then
									local bw = bu.Name:lower()
									if bw == "exhausted" or bw == "fatigued" or bw == "outofstamina" then
										if bu.Value then
											bu.Value = _F
										end
									end
								elseif bu:IsA("Folder") or bu:IsA("Configuration") then
									local bw = bu.Name:lower()
									if
										bw:find("stat")
										or bw:find("stamina")
										or bw:find("state")
										or bw:find("attribute")
									then
										bs(bu)
									end
								end
							end
						end
						function bn.installHook()
							if bj.Stamina.HookInstalled or not bk.StaminaHookRemote then
								return
							end
							local bt = bi.resolveExecFn("hookmetamethod")
							local bu = bi.resolveExecFn("newcclosure")
							local bw = bi.resolveExecFn("getnamecallmethod")
							if not bt or not bu or not bw then
								return
							end
							bj.Stamina.HookInstalled = _T
							be("Stamina.NamecallHook", function()
								local bx
								bx = bt(
									game,
									"__namecall",
									bu(function(self, ...)
										local by = bw()
										if
											bk.InfiniteStamina
											and not S.Unloaded
											and (by == "FireServer" or by == "InvokeServer")
											and _tf(self) == "Instance"
										then
											local bz = self.Name:lower()
											if
												bz:find("stamina")
												or bz:find("sprintdrain")
												or bz:find("consumeenergy")
											then
												local bA = { ... }
												if type(bA[1]) == "number" and bA[1] < 0 then
													return nil
												end
											end
										end
										return bx(self, ...)
									end)
								)
								bj.Stamina.OldNamecall = bx
							end)
						end
						function bn.step()
							if S.Unloaded or bj.Unloaded or not bk.InfiniteStamina then
								return
							end
							local bt = bi.getNow()
							local bu = _mx(0.016, _tn(bk.StaminaRestoreInterval) or 0.05)
							if bt - (bj.StepTimes.Stamina or 0) < bu then
								return
							end
							bj.StepTimes.Stamina = bt
							local bw = bi.getCharacter()
							local bx = bi.getHumanoid(bw)
							bs(bd)
							bs(bw)
							bs(bx)
							if bd then
								local pg = bd:FindFirstChildOfClass("PlayerGui")
								if pg then
									for _, by in _ip(pg:GetDescendants()) do
										if
											(by:IsA("NumberValue") or by:IsA("IntValue"))
											and by.Name:lower():find("stamina")
											and not by.Name:lower():find("max")
										then
											if by.Value < 100 then
												by.Value = 100
											end
										end
									end
								end
							end
						end
						function bn.setEnabled(bt)
							bk.InfiniteStamina = bt and _T or _F
							if bk.InfiniteStamina then
								bn.installHook()
								bn.step()
							else
								bn.restore()
							end
						end
						function bn.restore()
							for bt, bu in _pr(bj.Caches.StaminaValues) do
								if
									_tf(bt) == "Instance"
									and bt.Parent
									and (bt:IsA("NumberValue") or bt:IsA("IntValue"))
								then
									_pc(function()
										bt.Value = _mn(bt.Value, bu)
									end)
								end
							end
							table.clear(bj.Caches.StaminaValues)
							table.clear(bj.Caches.StaminaAttrs)
						end
					end
					local bo = {}
					bh.Noclip = bo
					do
						function bo.restore()
							for bq, br in _pr(a5) do
								if _tf(bq) == "Instance" and bq.Parent and bq:IsA("BasePart") then
									bq.CanCollide = br
								end
							end
							table.clear(a5)
						end
						function bo.applyToCharacter(bq)
							if not bq or _tf(bq) ~= "Instance" then
								return
							end
							local br = bk.NoclipMode or "CharacterParts"
							local bs = bi.getRoot(bq)
							local bt = _F
							if br == "SmartFloor" and bs then
								local bu = bi.raycastExclude(bs.Position, _vn(0, -4.5, 0))
								bt = bu ~= nil
							end
							for _, bu in _ip(bq:GetDescendants()) do
								if bu:IsA("BasePart") then
									local bw = bu:FindFirstAncestorOfClass("Tool") ~= nil
									if not bw or bk.NoclipTools then
										if a5[bu] == nil then
											a5[bu] = bu.CanCollide
										end
										if
											br == "SmartFloor"
											and bt
											and (
												bu.Name == "LeftFoot"
												or bu.Name == "RightFoot"
												or bu.Name == "Left Leg"
												or bu.Name == "Right Leg"
											)
										then
											bu.CanCollide = _T
										elseif bu.CanCollide then
											bu.CanCollide = _F
										end
									end
								end
							end
						end
						function bo.step()
							if S.Unloaded or bj.Unloaded then
								return
							end
							if not a0.Noclip then
								return
							end
							if a3.Noclip and type(aW.clearConnection) == "function" then
								aW.clearConnection("Noclip")
							end
							local bq = bi.getCharacter()
							if bq then
								bo.applyToCharacter(bq)
							end
						end
						function bo.bindStepped()
							bi.clearConn("MoveExt_NoclipStepped")
							if a9 and a9.Stepped then
								bi.trackConn(
									"MoveExt_NoclipStepped",
									a9.Stepped:Connect(function()
										if S.Unloaded or bj.Unloaded or not a0.Noclip then
											return
										end
										local bq = bi.getCharacter()
										if bq then
											bo.applyToCharacter(bq)
										end
									end)
								)
							end
						end
						function bo.setEnabled(bq)
							a0.Noclip = bq and _T or _F
							if type(aW.clearConnection) == "function" then
								aW.clearConnection("Noclip")
							end
							if not a0.Noclip then
								bi.clearConn("MoveExt_NoclipStepped")
								bo.restore()
							else
								bo.bindStepped()
								bo.step()
							end
						end
						function bo.setSpotFreeze(bq, br)
							bj.SpotFreeze.Active = bq and _T or _F
							if bj.SpotFreeze.Active then
								local bs = bi.getRoot()
								bj.SpotFreeze.CFrame = br or (bs and bs.CFrame) or bj.SpotFreeze.CFrame
							else
								bj.SpotFreeze.CFrame = nil
							end
						end
						function bo.stepSpotFreeze()
							if not bj.SpotFreeze.Active or not bj.SpotFreeze.CFrame then
								return
							end
							local bq = bi.getRoot()
							if bq and bq.Parent then
								bq.CFrame = bj.SpotFreeze.CFrame
								bq.AssemblyLinearVelocity = _V3.zero
								bq.AssemblyAngularVelocity = _V3.zero
							end
						end
						function bo.freezeAndNoclipModel(bq)
							if not bq or _tf(bq) ~= "Instance" then
								return
							end
							if bq:IsA("BasePart") then
								bq.Anchored = _T
								bq.CanCollide = _F
							end
							for _, br in _ip(bq:GetDescendants()) do
								if br:IsA("BasePart") then
									br.Anchored = _T
									br.CanCollide = _F
								end
							end
						end
					end
					local bq = {}
					bh.Jump = bq
					do
						function bq.triggerJumpImpulse(br)
							local bs = bi.getRoot()
							local bt = bi.getHumanoid()
							if not bs or not bt or bt.Health <= 0 then
								return _F
							end
							local bu = _tn(br) or _tn(bk.InfiniteJumpPower) or 55
							bu = _mc(bu, 15, 300)
							local bw = bs.AssemblyLinearVelocity
							bs.AssemblyLinearVelocity = _vn(bw.X, bu, bw.Z)
							return _T
						end
						function bq.bindJumpRequest()
							bi.clearConn("MoveExt_JumpRequest")
							if not a_ or not a_.JumpRequest then
								return
							end
							bi.trackConn(
								"MoveExt_JumpRequest",
								a_.JumpRequest:Connect(function()
									if S.Unloaded or bj.Unloaded then
										return
									end
									if not a0.InfiniteJump then
										return
									end
									bq.triggerJumpImpulse(bk.InfiniteJumpPower)
								end)
							)
						end
						function bq.step()
							if S.Unloaded or bj.Unloaded then
								return
							end
							if not bk.BunnyHop then
								return
							end
							local br = bi.getRoot()
							local bs = bi.getHumanoid()
							if not br or not bs or bs.Health <= 0 then
								return
							end
							local bt = a_ and a_:IsKeyDown(Enum.KeyCode.Space)
							if not bt then
								return
							end
							if bs.FloorMaterial ~= Enum.Material.Air then
								bs.Jump = _T
								local bu = bs.MoveDirection
								if bu.Magnitude > 0.05 then
									local bw = _vn(bu.X, 0, bu.Z)
									if bw.Magnitude > 0.001 then
										local bx = _mc(_tn(bk.BunnyHopSpeed) or 34, 16, 200)
										local by = bw.Unit * bx
										local bz = br.AssemblyLinearVelocity
										br.AssemblyLinearVelocity = _vn(by.X, _mx(bz.Y, 42), by.Z)
									end
								end
							end
						end
						function bq.setInfiniteJump(br)
							a0.InfiniteJump = br and _T or _F
							if type(aW.clearConnection) == "function" then
								aW.clearConnection("InfiniteJump")
							end
							if a0.InfiniteJump then
								bq.bindJumpRequest()
							else
								bi.clearConn("MoveExt_JumpRequest")
							end
						end
						function bq.restore()
							bi.clearConn("MoveExt_JumpRequest")
						end
					end
					local br = {}
					bh.Fall = br
					do
						local bs = { "NoFallDamage", "NoFall", "SafeFall", "IgnoreFallDamage" }
						function br.applyCharacterAttributes(bt, bu)
							if not bt or _tf(bt) ~= "Instance" then
								return
							end
							for _, bw in _ip(bs) do
								if bu then
									if bt:GetAttribute(bw) ~= _T then
										bt:SetAttribute(bw, _T)
									end
								elseif bt:GetAttribute(bw) ~= nil then
									bt:SetAttribute(bw, nil)
								end
							end
						end
						function br.step()
							if S.Unloaded or bj.Unloaded then
								return
							end
							local bt = bi.getCharacter()
							local bu = bi.getHumanoid(bt)
							local bw = bi.getRoot(bt)
							if not bt or not bu or not bw or bu.Health <= 0 then
								return
							end
							if not bk.NoFallDamage then
								return
							end
							br.applyCharacterAttributes(bt, _T)
							local bx = bk.NoFallMode or "Hybrid"
							local by = bu:GetState()
							if by == Enum.HumanoidStateType.FallingDown or by == Enum.HumanoidStateType.Ragdoll then
								bu:ChangeState(Enum.HumanoidStateType.GettingUp)
							end
							if a0.Fly or bj.Tween.Active then
								return
							end
							local bz = bw.AssemblyLinearVelocity
							local bA = _mc(_tn(bk.FallClampSpeed) or 48, 15, 120)
							if bx == "VelocityClamp" then
								if bz.Y < -bA then
									bw.AssemblyLinearVelocity = _vn(bz.X, -bA, bz.Z)
								end
							elseif bx == "GroundLanding" or bx == "Hybrid" then
								if bz.Y < -bA then
									local bB, bC = bi.getGroundBelow(bw.Position, 22)
									if bB and bC then
										local bD = bw.Position.Y - bB.Y
										if bD <= 18 then
											bw.AssemblyLinearVelocity = _vn(bz.X, -_mn(bA, 28), bz.Z)
											if bD <= 6.5 and by == Enum.HumanoidStateType.Freefall then
												bu:ChangeState(Enum.HumanoidStateType.Landed)
											end
										elseif bx == "Hybrid" and bz.Y < -(bA * 1.6) then
											bw.AssemblyLinearVelocity = _vn(bz.X, -(bA * 1.6), bz.Z)
										end
									elseif bx == "Hybrid" and bz.Y < -(bA * 1.6) then
										bw.AssemblyLinearVelocity = _vn(bz.X, -(bA * 1.6), bz.Z)
									end
								end
							end
						end
						function br.setEnabled(bt)
							bk.NoFallDamage = bt and _T or _F
							local bu = bi.getCharacter()
							if not bk.NoFallDamage and bu then
								br.applyCharacterAttributes(bu, _F)
							end
						end
						function br.restore()
							local bt = bi.getCharacter()
							if bt then
								br.applyCharacterAttributes(bt, _F)
							end
						end
					end
					local bs = {}
					bh.Water = bs
					do
						local bt = { "water", "ocean", "river", "lake", "sea", "pond", "stream", "swamp" }
						local function bu(bw)
							local bx = _ts(bw or ""):lower()
							for _, by in _ip(bt) do
								if bx:find(by, 1, _T) then
									return _T
								end
							end
							return _F
						end
						local function bw(bx)
							local ws = bi.getWorkspace()
							if not ws then
								return nil
							end
							local by = ws:FindFirstChildOfClass("Terrain")
							if by then
								local bz = bx + _vn(0, 1.5, 0)
								local bA = bi.raycastExclude(bz, _vn(0, -18, 0))
								if
									bA
									and (
										bA.Material == Enum.Material.Water
										or (
											bA.Instance
											and bu(bA.Instance.Name)
											and bA.Instance:GetAttribute("IsWater") ~= _F
										)
									)
								then
									return bA.Position.Y
								end
								local ok, bB = _pc(function()
									local bC = _vn(bx.X - 2, bx.Y - 6, bx.Z - 2)
									local bD = _vn(bx.X + 2, bx.Y + 4, bx.Z + 2)
									local bE = Region3.new(bC, bD):ExpandToGrid(4)
									return by:ReadVoxels(bE, 4)
								end)
								if ok and type(bB) == "table" and bB.Size then
									local sx, sy, sz = bB.Size.X, bB.Size.Y, bB.Size.Z
									local bC = nil
									for x = 1, sx do
										for y = 1, sy do
											for z = 1, sz do
												if bB[x] and bB[x][y] and bB[x][y][z] == Enum.Material.Water then
													local bD = (bx.Y - 6) + (y * 4)
													if bC == nil or bD > bC then
														bC = bD
													end
												end
											end
										end
									end
									if bC then
										return bC
									end
								end
							end
							return nil
						end
						function bs.ensurePlatform()
							local ws = bi.getWorkspace()
							if not ws then
								return nil
							end
							if bj.Water.Platform and bj.Water.Platform.Parent then
								return bj.Water.Platform
							end
							local bx = _iw("Part")
							bx.Name = "_KH_BWWaterPad"
							bx.Anchored = _T
							bx.CanCollide = _T
							bx.CanQuery = _F
							bx.CanTouch = _F
							bx.Transparency = 1
							bx.Size = _vn(14, 1, 14)
							bx.Material = Enum.Material.SmoothPlastic
							bx.Parent = ws
							bj.Water.Platform = bx
							return bx
						end
						function bs.destroyPlatform()
							if bj.Water.Platform then
								_pc(function()
									bj.Water.Platform:Destroy()
								end)
								bj.Water.Platform = nil
							end
							if bj.Water.DisabledSwim then
								local bx = bi.getHumanoid()
								if bx then
									_pc(function()
										bx:SetStateEnabled(Enum.HumanoidStateType.Swimming, _T)
									end)
								end
								bj.Water.DisabledSwim = _F
							end
						end
						function bs.stepAntiDrown()
							if not bk.AntiDrown then
								return
							end
							local bx = bi.getCharacter()
							local by = bi.getHumanoid(bx)
							for _, bz in _ip({ bd, bx, by }) do
								if bz and _tf(bz) == "Instance" then
									for _, bA in _ip({ "Oxygen", "Air", "Breath", "SwimAir" }) do
										local bB = bz:GetAttribute(bA)
										if type(bB) == "number" and bB < 100 then
											bz:SetAttribute(bA, 100)
										end
										local bC = bz:FindFirstChild(bA)
										if bC and (bC:IsA("NumberValue") or bC:IsA("IntValue")) and bC.Value < 100 then
											bC.Value = 100
										end
									end
								end
							end
						end
						function bs.step()
							if S.Unloaded or bj.Unloaded then
								return
							end
							bs.stepAntiDrown()
							local bx = bi.getCharacter()
							local by = bi.getHumanoid(bx)
							local bz = bi.getRoot(bx)
							if not bx or not by or not bz or by.Health <= 0 then
								bs.destroyPlatform()
								return
							end
							if bk.WaterWalk and not a0.Fly and not bj.Tween.Active then
								if not bj.Water.DisabledSwim then
									_pc(function()
										by:SetStateEnabled(Enum.HumanoidStateType.Swimming, _F)
									end)
									bj.Water.DisabledSwim = _T
								end
								local bA = bw(bz.Position)
								if bA then
									bj.Water.LastSurfaceY = bA
									local bB = bs.ensurePlatform()
									if bB then
										local bC = _tn(bk.WaterWalkOffset) or 2.8
										bB.CFrame = _cf(bz.Position.X, bA - 0.5, bz.Position.Z)
										if bz.Position.Y < bA + bC - 1.2 then
											bz.CFrame = _cf(bz.Position.X, bA + bC, bz.Position.Z) * bz.CFrame.Rotation
											local bD = bz.AssemblyLinearVelocity
											if bD.Y < 0 then
												bz.AssemblyLinearVelocity = _vn(bD.X, 0, bD.Z)
											end
										end
									end
								elseif by:GetState() == Enum.HumanoidStateType.Swimming then
									by:ChangeState(Enum.HumanoidStateType.Jumping)
									local bB = bs.ensurePlatform()
									if bB then
										bB.CFrame = _cf(bz.Position.X, bz.Position.Y - 3.2, bz.Position.Z)
									end
								elseif bj.Water.Platform then
									bj.Water.Platform.CFrame = _cf(0, -50000, 0)
								end
							else
								if bj.Water.Platform or bj.Water.DisabledSwim then
									bs.destroyPlatform()
								end
								if bk.SwimBoost and by:GetState() == Enum.HumanoidStateType.Swimming then
									local bA = _mc(_tn(bk.SwimSpeed) or 55, 16, 250)
									local bB = by.MoveDirection
									local bC = 0
									if a_ then
										if a_:IsKeyDown(Enum.KeyCode.Space) then
											bC = 1
										elseif a_:IsKeyDown(Enum.KeyCode.LeftControl) then
											bC = -1
										end
									end
									local bD = _vn(bB.X, bC * 0.65, bB.Z)
									if bD.Magnitude > 0.01 then
										bz.AssemblyLinearVelocity = bD.Unit * bA
									end
								end
							end
						end
						function bs.setWaterWalk(bx)
							bk.WaterWalk = bx and _T or _F
							if not bk.WaterWalk then
								bs.destroyPlatform()
							end
						end
						function bs.restore()
							bs.destroyPlatform()
						end
					end
					local bt = {}
					bh.Tween = bt
					do
						local function bu()
							for bw, bx in _pr(bj.Tween.NoclipSaved) do
								if _tf(bw) == "Instance" and bw.Parent and bw:IsA("BasePart") then
									if not a0.Noclip then
										bw.CanCollide = bx
									end
								end
							end
							table.clear(bj.Tween.NoclipSaved)
						end
						local function bw(bx)
							if not bk.TweenNoclip or not bx then
								return
							end
							for _, by in _ip(bx:GetDescendants()) do
								if by:IsA("BasePart") then
									if bj.Tween.NoclipSaved[by] == nil then
										bj.Tween.NoclipSaved[by] = by.CanCollide
									end
									by.CanCollide = _F
								end
							end
						end
						function bt.isActive()
							return bj.Tween.Active
						end
						function bt.cancel()
							bj.Tween.CancelRequested = _T
							bj.Tween.Token += 1
							if bj.Tween.CurrentTween then
								_pc(function()
									bj.Tween.CurrentTween:Cancel()
								end)
								bj.Tween.CurrentTween = nil
							end
							bj.Tween.Active = _F
							bj.Tween.TargetCF = nil
							bu()
						end
						function bt.getETA(bx, by)
							local bz = bi.getRoot()
							local bA = bi.resolveCFrame(bx)
							if not bz or not bA then
								return 0
							end
							local bB = _mx(10, _tn(by) or _tn(bk.TweenSpeed) or 95)
							return (bA.Position - bz.Position).Magnitude / bB
						end
						local function bx(by, bz, bA)
							local bB = {}
							local p0 = by.Position
							local p1 = bz.Position
							local bC = _vn(p1.X - p0.X, 0, p1.Z - p0.Z).Magnitude
							if bA == "SkyArc" and bC > 35 then
								local bD = _mc(_tn(bk.TweenSkyOffset) or 55, 15, 250)
								local bE = _mx(p0.Y, p1.Y) + bD
								_tin(bB, _cf(p0.X, bE, p0.Z) * bz.Rotation)
								_tin(bB, _cf(p1.X, bE, p1.Z) * bz.Rotation)
								_tin(bB, bz)
							elseif bA == "Underground" and bC > 35 then
								local bD = _tn(bk.TweenUndergroundY) or -65
								local bE = _mn(p0.Y, p1.Y) + bD
								local bF = (bi.getWorkspace() and bi.getWorkspace().FallenPartsDestroyHeight or -500)
									+ 45
								bE = _mx(bE, bF)
								_tin(bB, _cf(p0.X, bE, p0.Z) * bz.Rotation)
								_tin(bB, _cf(p1.X, bE, p1.Z) * bz.Rotation)
								_tin(bB, bz)
							elseif bA == "Segmented" and bC > 80 then
								local bD = _mx(40, _tn(bk.TweenSegmentStep) or 140)
								local bE = (p1 - p0).Magnitude
								local bF = _mx(1, math.ceil(bE / bD))
								for i = 1, bF do
									local bG = i / bF
									local pt = p0:Lerp(p1, bG)
									_tin(bB, _cf(pt) * bz.Rotation)
								end
							else
								_tin(bB, bz)
							end
							return bB
						end
						local function by(bz, bA, bB, bC)
							if not bz or not bz.Parent then
								return _F
							end
							local bD = (bA.Position - bz.Position).Magnitude
							if bD < 1.5 then
								bz.CFrame = bA
								bz.AssemblyLinearVelocity = _V3.zero
								bz.AssemblyAngularVelocity = _V3.zero
								return _T
							end
							local bE = _mx(0.05, bD / _mx(10, bB))
							local bF = bi.getNow()
							local bG = bz.CFrame
							if ba and bE > 0.08 then
								local bH = _tw(bE, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
								local tw = ba:Create(bz, bH, { CFrame = bA })
								bj.Tween.CurrentTween = tw
								tw:Play()
								while bj.Tween.Active and bj.Tween.Token == bC and not bj.Tween.CancelRequested do
									if S.Unloaded or bj.Unloaded or not bi.isAlive() then
										_pc(function()
											tw:Cancel()
										end)
										return _F
									end
									bw(bi.getCharacter())
									bz.AssemblyLinearVelocity = _V3.zero
									bz.AssemblyAngularVelocity = _V3.zero
									if
										tw.PlaybackState == Enum.PlaybackState.Completed
										or tw.PlaybackState == Enum.PlaybackState.Cancelled
									then
										break
									end
									if bi.getNow() - bF >= bE + 0.35 then
										break
									end
									a9.Heartbeat:Wait()
								end
								bj.Tween.CurrentTween = nil
								if not bj.Tween.Active or bj.Tween.Token ~= bC or bj.Tween.CancelRequested then
									return _F
								end
								bz.CFrame = bA
								bz.AssemblyLinearVelocity = _V3.zero
								bz.AssemblyAngularVelocity = _V3.zero
								return _T
							else
								while bj.Tween.Active and bj.Tween.Token == bC and not bj.Tween.CancelRequested do
									if S.Unloaded or bj.Unloaded or not bi.isAlive() then
										return _F
									end
									local bH = _mc((bi.getNow() - bF) / bE, 0, 1)
									bw(bi.getCharacter())
									bz.CFrame = bG:Lerp(bA, bH)
									bz.AssemblyLinearVelocity = _V3.zero
									bz.AssemblyAngularVelocity = _V3.zero
									if bH >= 1 then
										break
									end
									a9.Heartbeat:Wait()
								end
								return bj.Tween.Active and bj.Tween.Token == bC and not bj.Tween.CancelRequested
							end
						end
						function bt.to(bz, bA, bB)
							local bC = type(bB) == "table" and bB or {}
							local bD = bi.resolveCFrame(bz)
							if not bD then
								return _F, "invalid target"
							end
							if bC.yOffset then
								bD = bD + _vn(0, _tn(bC.yOffset) or 0, 0)
							end
							local bE = bi.getRoot()
							if not bE or not bi.isAlive() then
								return _F, "no alive character"
							end
							bt.cancel()
							bj.Tween.CancelRequested = _F
							bj.Tween.Token += 1
							local bF = bj.Tween.Token
							bj.Tween.Active = _T
							bj.Tween.TargetCF = bD
							bj.Tween.StartedAt = bi.getNow()
							local bG = _mc(_tn(bA) or _tn(bk.TweenSpeed) or 95, 10, 500)
							local bH = bC.mode or bk.TweenPathMode or "SkyArc"
							local bI = bx(bE.CFrame, bD, bH)
							local bJ = _T
							for _, wp in _ip(bI) do
								if S.Unloaded or bj.Unloaded or bj.Tween.Token ~= bF or bj.Tween.CancelRequested then
									bJ = _F
									break
								end
								local bK = bi.getRoot()
								if not bK then
									bJ = _F
									break
								end
								if not by(bK, wp, bG, bF) then
									bJ = _F
									break
								end
							end
							if bJ and bj.Tween.Token == bF and not bj.Tween.CancelRequested then
								local bK = bi.getRoot()
								if bK then
									if
										bC.followInstance
										and _tf(bC.followInstance) == "Instance"
										and bC.followInstance.Parent
									then
										local bL = bi.resolveCFrame(bC.followInstance)
										if bL then
											bD = bL + _vn(0, _tn(bC.yOffset) or 3, 0)
										end
									end
									bK.CFrame = bD
									bK.AssemblyLinearVelocity = _V3.zero
									bK.AssemblyAngularVelocity = _V3.zero
								end
							end
							if bj.Tween.Token == bF then
								bj.Tween.Active = _F
								bj.Tween.TargetCF = nil
								bu()
							end
							return bJ
						end
						function bt.toAsync(bz, bA, bB)
							bi.safeSpawn(function()
								bt.to(bz, bA, bB)
							end)
						end
					end
					local bu = {}
					bh.Void = bu
					do
						function bu.getDestroyHeight()
							local ws = bi.getWorkspace()
							local bw = ws and _tn(ws.FallenPartsDestroyHeight) or -500
							if bw ~= bw then
								bw = -500
							end
							return bw
						end
						function bu.getRecoveryThreshold()
							local bw = bu.getDestroyHeight()
							local bx = _tn(bk.VoidRecoverY) or -120
							return _mx(bw + 30, bx)
						end
						function bu.ensureVoidFloor()
							local ws = bi.getWorkspace()
							if not ws then
								return nil
							end
							if bj.Void.FloorPart and bj.Void.FloorPart.Parent then
								return bj.Void.FloorPart
							end
							local p = _iw("Part")
							p.Name = "_KH_BWVoidFloor"
							p.Anchored = _T
							p.CanCollide = _T
							p.CanQuery = _F
							p.CanTouch = _F
							p.Transparency = 0.85
							p.Color = _cr(255, 170, 50)
							p.Material = Enum.Material.ForceField
							p.Size = _vn(24, 1, 24)
							p.Parent = ws
							bj.Void.FloorPart = p
							return p
						end
						function bu.destroyVoidFloor()
							if bj.Void.FloorPart then
								_pc(function()
									bj.Void.FloorPart:Destroy()
								end)
								bj.Void.FloorPart = nil
							end
						end
						function bu.updateLastSafe(bw, bx)
							if not bw or not bx or bx.Health <= 0 then
								return
							end
							local by = bu.getRecoveryThreshold()
							if bw.Position.Y <= by + 12 then
								return
							end
							if bx.FloorMaterial ~= Enum.Material.Air then
								local bz = bi.getGroundBelow(bw.Position, 16)
								if bz then
									bj.Void.LastSafeCFrame = bw.CFrame + _vn(0, 1.5, 0)
									bj.Void.LastSafeAt = bi.getNow()
								end
							end
						end
						function bu.recoverNow()
							local bw = bi.getRoot()
							local bx = bi.getHumanoid()
							if not bw or not bx or bx.Health <= 0 then
								return _F
							end
							local by = bk.AntiVoidMode or "ReturnLastSafe"
							local bz = bi.getNow()
							if bz - (bj.Void.LastRecoverAt or 0) < 0.25 then
								return _F
							end
							bj.Void.LastRecoverAt = bz
							bj.Void.RecoverCount += 1
							bw.AssemblyLinearVelocity = _V3.zero
							bw.AssemblyAngularVelocity = _V3.zero
							if by == "FloatUp" then
								local bA = bi.getGroundBelow(_vn(bw.Position.X, 450, bw.Position.Z), 900)
								local bB = bA and (bA.Y + 6) or _mx(50, bu.getRecoveryThreshold() + 80)
								bw.CFrame = _cf(bw.Position.X, bB, bw.Position.Z) * bw.CFrame.Rotation
								return _T
							elseif by == "SpawnFallback" then
								local ws = bi.getWorkspace()
								local bA = ws and ws:FindFirstChildWhichIsA("SpawnLocation", _T)
								if bA then
									bw.CFrame = bA.CFrame + _vn(0, 5, 0)
									return _T
								end
							end
							if bj.Void.LastSafeCFrame then
								bw.CFrame = bj.Void.LastSafeCFrame
								return _T
							end
							local ws = bi.getWorkspace()
							local bA = ws and ws:FindFirstChildWhichIsA("SpawnLocation", _T)
							if bA then
								bw.CFrame = bA.CFrame + _vn(0, 5, 0)
								return _T
							end
							bw.CFrame = _cf(bw.Position.X, _mx(50, bu.getRecoveryThreshold() + 80), bw.Position.Z)
							return _T
						end
						function bu.scanFallenEntities()
							local ws = bi.getWorkspace()
							local bw = ws and ws:FindFirstChild("Entities")
							if not bw then
								return {}
							end
							local bx = bu.getDestroyHeight()
							local by = {}
							for _, bz in _ip(bw:GetChildren()) do
								if bz:IsA("Model") and not (a7 and a7:GetPlayerFromCharacter(bz)) then
									local bA = bz:FindFirstChildOfClass("Humanoid")
									if bA and bA.Health > 0 then
										local bB = bz.PrimaryPart or bz:FindFirstChildWhichIsA("BasePart")
										if bB and bB.Position.Y <= bx then
											_tin(by, { Model = bz, Part = bB, Y = bB.Position.Y })
										end
									end
								end
							end
							return by
						end
						function bu.step()
							if S.Unloaded or bj.Unloaded then
								return
							end
							local bw = bi.getRoot()
							local bx = bi.getHumanoid()
							if not bw or not bx or bx.Health <= 0 then
								return
							end
							bu.updateLastSafe(bw, bx)
							if not bk.AntiVoid then
								if bj.Void.FloorPart then
									bu.destroyVoidFloor()
								end
								return
							end
							local by = bu.getRecoveryThreshold()
							if bk.VoidPlatform then
								local bz = bu.ensureVoidFloor()
								if bz then
									bz.CFrame = _cf(bw.Position.X, by - 1, bw.Position.Z)
								end
							elseif bj.Void.FloorPart then
								bu.destroyVoidFloor()
							end
							if bw.Position.Y <= by then
								bu.recoverNow()
							end
						end
						function bu.restore()
							bu.destroyVoidFloor()
						end
					end
					local bw = {}
					bh.Teleports = bw
					do
						local bx = "KatalystHub/bw_waypoints.json"
						local by = aW.FISH_SPOT_FILE or "bw_fishspots.txt"
						local bz = {
							"Locations",
							"Location",
							"Regions",
							"Zones",
							"Areas",
							"Towns",
							"Islands",
							"Landmarks",
							"Waypoints",
							"Teleports",
							"Portals",
							"Spawns",
							"SpawnLocations",
							"Shops",
							"PurchasePads",
							"Chests",
							"Map",
							"World",
						}
						function bw.teleportRoot(bA, bB)
							local bC = type(bB) == "table" and bB or {}
							local cf = bi.resolveCFrame(bA)
							if not cf then
								return _F, "invalid destination"
							end
							if bC.offset and _tf(bC.offset) == "Vector3" then
								cf = cf + bC.offset
							elseif bC.yOffset then
								cf = cf + _vn(0, _tn(bC.yOffset) or 0, 0)
							end
							if bC.useTween then
								return bt.to(cf, bC.speed or bk.TweenSpeed, bC)
							end
							local bD = bi.getRoot()
							if not bD then
								return _F, "no character"
							end
							if bC.preserveRotation then
								local bE = bD.CFrame.Rotation
								bD.CFrame = _cf(cf.Position) * bE
							else
								bD.CFrame = cf
							end
							bD.AssemblyLinearVelocity = _V3.zero
							bD.AssemblyAngularVelocity = _V3.zero
							return _T
						end
						function bw.getPlayerList(bA)
							local bB = {}
							if not a7 then
								return bB
							end
							for _, bC in _ip(a7:GetPlayers()) do
								if not bA or bC ~= bd then
									_tin(bB, bC.Name)
								end
							end
							table.sort(bB)
							bj.Caches.PlayerList = bB
							return bB
						end
						function bw.getPlayerDropdownValues()
							local bA = { "-- None --" }
							for _, bB in _ip(bw.getPlayerList(_T)) do
								_tin(bA, bB)
							end
							return bA
						end
						function bw.findPlayerByName(bA)
							local bB = bi.resolveDropdownValue(bA)
							if not bB or bB == "" or bB == "-- None --" or bB == "Select" then
								return nil
							end
							if not a7 then
								return nil
							end
							local bC = a7:FindFirstChild(bB)
							if bC and bC ~= bd then
								return bC
							end
							local bD = bB:lower()
							for _, bE in _ip(a7:GetPlayers()) do
								if bE ~= bd then
									if bE.Name:lower() == bD or bE.DisplayName:lower() == bD then
										return bE
									end
								end
							end
							for _, bE in _ip(a7:GetPlayers()) do
								if bE ~= bd then
									if bE.Name:lower():find(bD, 1, _T) or bE.DisplayName:lower():find(bD, 1, _T) then
										return bE
									end
								end
							end
							return nil
						end
						function bw.toPlayer(bA, bB, bC)
							local bD = _tf(bA) == "Instance" and bA or bw.findPlayerByName(bA)
							if not bD or not bD.Character then
								bi.notify("Teleport", "Player or character not found", 3)
								return _F
							end
							local bE = bi.getRoot(bD.Character)
							if not bE then
								bi.notify("Teleport", bD.Name .. " has no HumanoidRootPart", 3)
								return _F
							end
							local bF = bE.CFrame
							if bC and _tn(bC) and _tn(bC) ~= 0 then
								bF = bF * _cf(0, 1.5, _tn(bC))
							else
								bF = bF + _vn(0, 3, 0)
							end
							local bG = bB == _T or (bB == nil and bk.TPUseTween)
							if bG then
								bt.toAsync(bF, bk.TweenSpeed, { followInstance = bE, yOffset = 3 })
								return _T
							end
							return bw.teleportRoot(bF)
						end
						function bw.toNearestPlayer(bA)
							local bB = bi.getRoot()
							if not bB or not a7 then
								return _F
							end
							local bC = nil
							local bD = math.huge
							for _, bE in _ip(a7:GetPlayers()) do
								if bE ~= bd and bE.Character then
									local bF = bi.getRoot(bE.Character)
									local bG = bi.getHumanoid(bE.Character)
									if bF and bG and bG.Health > 0 then
										local d = (bF.Position - bB.Position).Magnitude
										if d < bD then
											bD = d
											bC = bE
										end
									end
								end
							end
							if bC then
								return bw.toPlayer(bC, bA, 0)
							end
							bi.notify("Teleport", "No other alive players found", 3)
							return _F
						end
						function bw.getNPCFolder()
							if type(aW.getNPCFolder) == "function" then
								return aW.getNPCFolder()
							end
							local ws = bi.getWorkspace()
							if not ws then
								return nil
							end
							return ws:FindFirstChild("NPC") or ws:FindFirstChild("NPCs")
						end
						function bw.toNPC(bA, bB)
							local bC = bi.resolveDropdownValue(bA) or bi.resolveDropdownValue(bf("BWNPCSelectMisc", ""))
							if not bC or bC == "" or bC == "-- None --" or bC == "Select" then
								bi.notify("NPC Teleport", "Select an NPC first", 3)
								return _F
							end
							local bD = bw.getNPCFolder()
							if not bD then
								bi.notify("NPC Teleport", "No NPC folder in workspace", 3)
								return _F
							end
							local bE = bD:FindFirstChild(bC)
							if not bE then
								local bF = bC:lower()
								for _, bG in _ip(bD:GetChildren()) do
									if bG.Name:lower():find(bF, 1, _T) then
										bE = bG
										break
									end
								end
							end
							if not bE then
								bi.notify("NPC Teleport", "NPC '" .. bC .. "' not found", 3)
								return _F
							end
							local bF = bi.getPartFromInstance(bE)
							if not bF then
								bi.notify("NPC Teleport", "NPC has no position part", 3)
								return _F
							end
							local bG = _cf(bF.Position + _vn(0, 3, 0))
							if bB or bk.TPUseTween then
								bt.toAsync(bG, bk.TweenSpeed)
								return _T
							end
							return bw.teleportRoot(bG)
						end
						function bw.toNearestNPC(bA)
							local bB = bi.getRoot()
							local bC = bw.getNPCFolder()
							if not bB or not bC then
								bi.notify("NPC Teleport", "No character or NPC folder", 3)
								return _F
							end
							local bD = nil
							local bE = nil
							local bF = math.huge
							for _, bG in _ip(bC:GetChildren()) do
								if bG:IsA("Model") or bG:IsA("BasePart") then
									local bH = bi.getPartFromInstance(bG)
									if bH then
										local d = (bH.Position - bB.Position).Magnitude
										if d < bF then
											bF = d
											bD = bG
											bE = bH
										end
									end
								end
							end
							if bD and bE then
								local bG = _cf(bE.Position + _vn(0, 3, 0))
								if bA or bk.TPUseTween then
									bt.toAsync(bG, bk.TweenSpeed)
								else
									bw.teleportRoot(bG)
								end
								bi.notify("NPC Teleport", "Teleported to " .. bD.Name .. _sf(" (%dm)", _mf(bF)), 3)
								return _T
							end
							bi.notify("NPC Teleport", "No NPCs found", 3)
							return _F
						end
						function bw.scanLocations()
							table.clear(bj.Caches.Locations)
							local ws = bi.getWorkspace()
							if not ws then
								return { "-- None --" }
							end
							local bA = {}
							local bB = {}
							local function bC(bD, bE)
								local cf = bi.resolveCFrame(bE)
								if not cf then
									return
								end
								local bF = bD
								local bG = 2
								while bB[bF] do
									bF = bD .. " [" .. _ts(bG) .. "]"
									bG += 1
								end
								bB[bF] = _T
								bj.Caches.Locations[bF] = cf
								_tin(bA, bF)
							end
							for _, bD in _ip(bz) do
								local bE = ws:FindFirstChild(bD)
								if bE then
									if bE:IsA("BasePart") or bE:IsA("SpawnLocation") then
										bC(bD .. ": " .. bE.Name, bE)
									else
										for _, bF in _ip(bE:GetChildren()) do
											if bF:IsA("BasePart") or bF:IsA("Model") or bF:IsA("SpawnLocation") then
												bC(bD .. ": " .. bF.Name, bF)
											elseif bF:IsA("Folder") then
												for _, bG in _ip(bF:GetChildren()) do
													if bG:IsA("BasePart") or bG:IsA("Model") then
														bC(bD .. "/" .. bF.Name .. ": " .. bG.Name, bG)
													end
												end
											end
										end
									end
								end
							end
							for _, bD in _ip(ws:GetChildren()) do
								if bD:IsA("SpawnLocation") then
									bC("Spawn: " .. bD.Name, bD)
								elseif
									(bD:IsA("Model") or bD:IsA("BasePart"))
									and bD:FindFirstChildWhichIsA("ProximityPrompt", _T)
								then
									if not bD:FindFirstChildOfClass("Humanoid") then
										bC("Interact: " .. bD.Name, bD)
									end
								end
							end
							if a0.SavedFishCFrame then
								bj.Caches.Locations["Saved Fishing Spot"] = a0.SavedFishCFrame
								_tin(bA, "Saved Fishing Spot")
							end
							if bj.Void.LastSafeCFrame then
								bj.Caches.Locations["Last Safe Ground"] = bj.Void.LastSafeCFrame
								_tin(bA, "Last Safe Ground")
							end
							table.sort(bA)
							_tin(bA, 1, "-- None --")
							bj.StepTimes.Locations = bi.getNow()
							return bA
						end
						function bw.toLocation(bA, bB)
							local bC = bi.resolveDropdownValue(bA) or bk.TPLocationSelect
							if not bC or bC == "" or bC == "-- None --" then
								bi.notify("Location Teleport", "Pick a location first", 3)
								return _F
							end
							local cf = bj.Caches.Locations[bC]
							if not cf then
								bw.scanLocations()
								cf = bj.Caches.Locations[bC]
							end
							if not cf then
								bi.notify("Location Teleport", "Location not found: " .. _ts(bC), 3)
								return _F
							end
							local bD = cf + _vn(0, 3.5, 0)
							if bB or bk.TPUseTween then
								bt.toAsync(bD, bk.TweenSpeed)
								return _T
							end
							return bw.teleportRoot(bD)
						end
						function bw.getWaypointNames()
							local bA = {}
							for bB in _pr(bj.Caches.Waypoints) do
								_tin(bA, bB)
							end
							table.sort(bA)
							_tin(bA, 1, "-- None --")
							return bA
						end
						function bw.persistWaypoints()
							local bA = bi.resolveExecFn("writefile")
							local bB = bi.resolveExecFn("makefolder")
							local bC = aW.HttpService or game:GetService("HttpService")
							if not bA or not bC then
								return _F
							end
							if bB then
								_pc(bB, "KatalystHub")
							end
							local bD = {}
							for bE, bF in _pr(bj.Caches.Waypoints) do
								if type(bF) == "table" and _tf(bF.CFrame) == "CFrame" then
									bD[bE] =
										{ placeId = bF.PlaceId or game.PlaceId, comp = { bF.CFrame:GetComponents() } }
								end
							end
							local ok, bE = _pc(bC.JSONEncode, bC, bD)
							if ok and type(bE) == "string" then
								_pc(bA, bx, bE)
								return _T
							end
							return _F
						end
						function bw.loadWaypoints()
							local bA = bi.resolveExecFn("isfile")
							local bB = bi.resolveExecFn("readfile")
							local bC = aW.HttpService or game:GetService("HttpService")
							if not bA or not bB or not bC then
								return
							end
							local bD, bE = _pc(bA, bx)
							if not bD or not bE then
								return
							end
							local bF, bG = _pc(bB, bx)
							if not bF or type(bG) ~= "string" or bG == "" then
								return
							end
							local bH, bI = _pc(bC.JSONDecode, bC, bG)
							if bH and type(bI) == "table" then
								for bJ, bK in _pr(bI) do
									if type(bK) == "table" and type(bK.comp) == "table" and #bK.comp >= 12 then
										bj.Caches.Waypoints[_ts(bJ)] = {
											PlaceId = _tn(bK.placeId) or game.PlaceId,
											CFrame = _cf(table.unpack(bK.comp, 1, 12)),
										}
									end
								end
							end
						end
						function bw.saveCurrentSpot(bA)
							local bB = bi.getRoot()
							if not bB then
								bi.notify("Nav", "No character root found", 3)
								return _F
							end
							local bC = _ts(bA or bk.WaypointName or "Spot 1"):match("^%s*(.-)%s*$")
							if bC == "" then
								bC = "Spot 1"
							end
							local bD = bB.Position
							local lv = bB.CFrame.LookVector
							local bE = _vn(lv.X, 0, lv.Z)
							if bE.Magnitude < 0.001 then
								bE = _vn(1, 0, 0)
							end
							local cf = _cf(bD, bD + bE.Unit)
							bj.Caches.Waypoints[bC] = { PlaceId = game.PlaceId, CFrame = cf }
							bj.SpotFreeze.LastSavedCF = cf
							bw.persistWaypoints()
							if
								aX
								and aX.Options
								and aX.Options.MoveExtSelectedWaypoint
								and aX.Options.MoveExtSelectedWaypoint.SetValues
							then
								aX.Options.MoveExtSelectedWaypoint:SetValues(bw.getWaypointNames())
							end
							bi.notify("Nav", "Position saved: " .. bC, 3)
							return _T
						end
						function bw.toSavedWaypoint(bA, bB)
							local bC = bi.resolveDropdownValue(bA) or bk.SelectedWaypoint
							if not bC or bC == "-- None --" then
								if bj.SpotFreeze.LastSavedCF then
									if bB or bk.TPUseTween then
										bt.toAsync(bj.SpotFreeze.LastSavedCF, bk.TweenSpeed)
										return _T
									end
									return bw.teleportRoot(bj.SpotFreeze.LastSavedCF)
								end
								bi.notify("Nav", "Pick or save a waypoint first", 3)
								return _F
							end
							local bD = bj.Caches.Waypoints[bC]
							if not bD or _tf(bD.CFrame) ~= "CFrame" then
								bi.notify("Nav", "Waypoint not found", 3)
								return _F
							end
							if bD.PlaceId and bD.PlaceId ~= game.PlaceId then
								bi.notify("Nav", "Waypoint belongs to PlaceId " .. _ts(bD.PlaceId), 3)
								return _F
							end
							if bB or bk.TPUseTween then
								bt.toAsync(bD.CFrame, bk.TweenSpeed)
								return _T
							end
							return bw.teleportRoot(bD.CFrame)
						end
						function bw.clearWaypoints()
							table.clear(bj.Caches.Waypoints)
							bj.SpotFreeze.LastSavedCF = nil
							local bA = bi.resolveExecFn("writefile")
							if bA then
								_pc(bA, bx, "{}")
							end
							if
								aX
								and aX.Options
								and aX.Options.MoveExtSelectedWaypoint
								and aX.Options.MoveExtSelectedWaypoint.SetValues
							then
								aX.Options.MoveExtSelectedWaypoint:SetValues(bw.getWaypointNames())
							end
							bi.notify("Nav", "Saved waypoints cleared", 2)
						end
						function bw.loadFishSpotsList()
							table.clear(bj.Caches.FishSpots)
							local bA = bi.resolveExecFn("readfile")
							local bB = bi.resolveExecFn("isfile")
							if not bA or not bB then
								return bj.Caches.FishSpots
							end
							local bC, ex = _pc(bB, by)
							if not bC or not ex then
								return bj.Caches.FishSpots
							end
							local bD, bE = _pc(bA, by)
							if not bD or type(bE) ~= "string" or bE == "" then
								return bj.Caches.FishSpots
							end
							for bF in bE:gmatch("[^\r\n]+") do
								if type(aW.deserializeCFrame) == "function" then
									local cf = aW.deserializeCFrame(bF)
									if cf then
										_tin(bj.Caches.FishSpots, cf)
									end
								end
							end
							return bj.Caches.FishSpots
						end
						function bw.cycleFishSpot(bA)
							if #bj.Caches.FishSpots == 0 then
								bw.loadFishSpotsList()
							end
							if #bj.Caches.FishSpots == 0 and a0.SavedFishCFrame then
								_tin(bj.Caches.FishSpots, a0.SavedFishCFrame)
							end
							if #bj.Caches.FishSpots == 0 then
								bi.notify("Fishing", "No saved fishing spots found", 3)
								return _F
							end
							if bj.FishSpotIndex < 1 or bj.FishSpotIndex > #bj.Caches.FishSpots then
								bj.FishSpotIndex = 1
							end
							local cf = bj.Caches.FishSpots[bj.FishSpotIndex]
							bj.FishSpotIndex = (bj.FishSpotIndex % #bj.Caches.FishSpots) + 1
							if bA or bk.TPUseTween then
								bt.toAsync(cf, bk.TweenSpeed)
								return _T
							end
							return bw.teleportRoot(cf)
						end
						function bw.isClickModifierDown()
							local bA = bk.ClickTPModifier or "LeftControl"
							if bA == "None" then
								return _T
							end
							if not a_ then
								return _F
							end
							if bA == "LeftAlt" then
								return a_:IsKeyDown(Enum.KeyCode.LeftAlt) or a_:IsKeyDown(Enum.KeyCode.RightAlt)
							elseif bA == "LeftShift" then
								return a_:IsKeyDown(Enum.KeyCode.LeftShift) or a_:IsKeyDown(Enum.KeyCode.RightShift)
							end
							return a_:IsKeyDown(Enum.KeyCode.LeftControl) or a_:IsKeyDown(Enum.KeyCode.RightControl)
						end
						function bw.bindClickTP()
							bi.clearConn("MoveExt_ClickTP")
							if not a_ or not a_.InputBegan then
								return
							end
							bi.trackConn(
								"MoveExt_ClickTP",
								a_.InputBegan:Connect(function(bA, bB)
									if bB or S.Unloaded or bj.Unloaded then
										return
									end
									if not a0.ClickTP then
										return
									end
									if bA.UserInputType ~= Enum.UserInputType.MouseButton1 then
										return
									end
									local bC = bk.ClickTPModifier or "LeftControl"
									if bC == "LeftControl" and not bk.ClickTPUseTween then
										return
									end
									if not bw.isClickModifierDown() then
										return
									end
									local bD = bi.getCamera()
									local bE = bi.getRoot()
									if not bD or not bE then
										return
									end
									local bF = a_:GetMouseLocation()
									local bG = bD:ViewportPointToRay(bF.X, bF.Y)
									local bH = bi.raycastExclude(bG.Origin, bG.Direction * 3000)
									if bH then
										local bI = _cf(bH.Position + _vn(0, 3.2, 0)) * bE.CFrame.Rotation
										if bk.ClickTPUseTween then
											bt.toAsync(bI, bk.TweenSpeed)
										else
											bw.teleportRoot(bI)
										end
									end
								end)
							)
						end
						function bw.refreshPlayerDropdowns()
							local bA = bw.getPlayerDropdownValues()
							if aX and aX.Options then
								if aX.Options.TPPlayerSelect and aX.Options.TPPlayerSelect.SetValues then
									aX.Options.TPPlayerSelect:SetValues(bA)
								end
								if aX.Options.AttachTargetPlayer and aX.Options.AttachTargetPlayer.SetValues then
									aX.Options.AttachTargetPlayer:SetValues(bA)
								end
								if aX.Options.SpectatePlayers and aX.Options.SpectatePlayers.SetValues then
									aX.Options.SpectatePlayers:SetValues(bA)
								end
							end
						end
					end
					local bx = {}
					bh.Physics = bx
					local by = {}
					bh.Attach = by
					local bz = {}
					bh.Spectate = bz
					local bA = {}
					bh.Keybinds = bA
					do
						function bx.setFreeze(bB)
							bk.FreezeCharacter = bB and _T or _F
							bj.Physics.Freeze = bk.FreezeCharacter
							local bC = bi.getRoot()
							if bC then
								bC.Anchored = bj.Physics.Freeze
								if bj.Physics.Freeze then
									bC.AssemblyLinearVelocity = _V3.zero
									bC.AssemblyAngularVelocity = _V3.zero
								end
							end
						end
						function bx.setSpin(bB, bC)
							bk.SpinCharacter = bB and _T or _F
							if bC ~= nil then
								bk.FastSpin = bC and _T or _F
							end
							bj.Physics.Spin = bk.SpinCharacter
							bj.Physics.FastSpin = bk.FastSpin
							local bD = bi.getHumanoid()
							if bD then
								if bj.Physics.Spin then
									if bj.Saved.AutoRotate == nil then
										bj.Saved.AutoRotate = bD.AutoRotate
									end
									bD.AutoRotate = _F
								elseif bj.Saved.AutoRotate ~= nil then
									bD.AutoRotate = bj.Saved.AutoRotate
									bj.Saved.AutoRotate = nil
								end
							end
						end
						function bx.setSit(bB)
							bk.ForceSit = bB and _T or _F
							bj.Physics.Sit = bk.ForceSit
							local bC = bi.getHumanoid()
							if bC then
								bC.Sit = bj.Physics.Sit
							end
						end
						function bx.setRagdoll(bB)
							bk.PlatformStandRagdoll = bB and _T or _F
							bj.Physics.Ragdoll = bk.PlatformStandRagdoll
							local bC = bi.getHumanoid()
							if bC then
								bC.PlatformStand = bj.Physics.Ragdoll
							end
						end
						function bx.fling(bB)
							local bC = bi.getRoot()
							if not bC then
								bi.notify("Physics", "No character found", 3)
								return _F
							end
							if bB then
								bC.AssemblyLinearVelocity = _vn(math.random(-30, 30), 1400, math.random(-30, 30))
							else
								bC.AssemblyLinearVelocity = _vn(math.random(-80, 80), 320, math.random(-80, 80))
							end
							return _T
						end
						function bx.setScale(bB)
							local bC = _mc(_tn(bB) or 1.0, 0.3, 5.0)
							bk.CharacterScale = bC
							local bD = bi.getHumanoid()
							if not bD then
								bi.notify("Physics", "No character humanoid found", 3)
								return _F
							end
							local bE = _F
							for _, bF in _ip({ "BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale" }) do
								local bG = bD:FindFirstChild(bF)
								if bG and bG:IsA("NumberValue") then
									bG.Value = bC
									bE = _T
								end
							end
							if not bE then
								bi.notify("Physics", "No R15 scale values found (R6 avatar)", 3)
							end
							return bE
						end
						function bx.setBigHead(bB)
							bk.BigHead = bB and _T or _F
							bj.Physics.BigHead = bk.BigHead
							local bC = bi.getHumanoid()
							if not bC then
								return _F
							end
							local bD = bC:FindFirstChild("HeadScale")
							if bD and bD:IsA("NumberValue") then
								bD.Value = bj.Physics.BigHead and 3 or (_tn(bk.CharacterScale) or 1)
								return _T
							end
							if bj.Physics.BigHead then
								bi.notify("Physics", "No HeadScale (R6 avatar)", 3)
							end
							return _F
						end
						function bx.setInvisible(bB)
							bk.ClientInvisible = bB and _T or _F
							bj.Physics.Invisible = bk.ClientInvisible
							local bC = bi.getCharacter()
							if not bC then
								return _F
							end
							for _, bD in _ip(bC:GetDescendants()) do
								if bD:IsA("BasePart") or bD:IsA("Decal") then
									if bj.Physics.Invisible then
										if bj.Caches.Invis[bD] == nil then
											bj.Caches.Invis[bD] = bD.Transparency
										end
										if bD:GetAttribute("_KH_OrigTrans") == nil then
											bD:SetAttribute("_KH_OrigTrans", bD.Transparency)
										end
										bD.Transparency = 1
									else
										local bE = bj.Caches.Invis[bD]
										if bE == nil then
											bE = bD:GetAttribute("_KH_OrigTrans")
										end
										if type(bE) == "number" then
											bD.Transparency = bE
											bD:SetAttribute("_KH_OrigTrans", nil)
										end
									end
								end
							end
							if not bj.Physics.Invisible then
								table.clear(bj.Caches.Invis)
							end
							return _T
						end
						function bx.step(dt)
							if S.Unloaded or bj.Unloaded then
								return
							end
							local bB = bi.getCharacter()
							local bC = bi.getHumanoid(bB)
							local bD = bi.getRoot(bB)
							if not bB or not bC or not bD or bC.Health <= 0 then
								return
							end
							if bj.Physics.Freeze and not bD.Anchored then
								bD.Anchored = _T
								bD.AssemblyLinearVelocity = _V3.zero
							end
							if bj.Physics.Spin then
								local bE = _tn(bk.SpinSpeedDeg) or (bj.Physics.FastSpin and 50 or 40)
								if bj.Physics.FastSpin and bE < 50 then
									bE = 50
								end
								local bF = _mr(bE) * _mc((dt or 0.016) * 60, 0.25, 3.0)
								bD.CFrame = bD.CFrame * _ca(0, bF, 0)
							end
							if bj.Physics.Sit and not bC.Sit then
								bC.Sit = _T
							end
							if bj.Physics.Ragdoll and not bC.PlatformStand then
								bC.PlatformStand = _T
							end
						end
						function bx.restore()
							local bB = bi.getRoot()
							if bB and bj.Physics.Freeze then
								bB.Anchored = _F
							end
							local bC = bi.getHumanoid()
							if bC then
								if bj.Physics.Sit then
									bC.Sit = _F
								end
								if bj.Physics.Ragdoll and not a0.Fly then
									bC.PlatformStand = _F
								end
								if bj.Saved.AutoRotate ~= nil then
									bC.AutoRotate = bj.Saved.AutoRotate
									bj.Saved.AutoRotate = nil
								end
							end
							if bj.Physics.Invisible then
								bx.setInvisible(_F)
							end
							if bj.Physics.BigHead then
								bx.setBigHead(_F)
							end
							bj.Physics.Freeze = _F
							bj.Physics.Spin = _F
							bj.Physics.Sit = _F
							bj.Physics.Ragdoll = _F
						end
						function by.setEnabled(bB)
							bk.AttachEnabled = bB and _T or _F
							bj.Attach.Active = bk.AttachEnabled
						end
						function by.step(dt)
							if S.Unloaded or bj.Unloaded or not bj.Attach.Active then
								return
							end
							local bB = bw.findPlayerByName(bk.AttachTargetPlayer)
							if not bB or bB == bd or not bB.Character then
								return
							end
							local bC = bi.getRoot(bB.Character)
							local bD = bi.getHumanoid(bB.Character)
							local bE = bi.getRoot()
							if not bC or not bD or bD.Health <= 0 or not bE or not bi.isAlive() then
								return
							end
							local bF = bk.AttachMode or "Behind"
							local bG = _tn(bk.AttachYOffset) or 0
							local bH = _tn(bk.AttachZOffset) or 3.5
							if bF == "Orbit" then
								local bI = _mx(1.5, _tn(bk.AttachOrbitRadius) or 5)
								local bJ = _tn(bk.AttachOrbitSpeed) or 2.5
								bj.Attach.OrbitAngle = (bj.Attach.OrbitAngle + (dt or 0.016) * bJ) % (math.pi * 2)
								local ox = math.cos(bj.Attach.OrbitAngle) * bI
								local oz = math.sin(bj.Attach.OrbitAngle) * bI
								local bK = bC.Position + _vn(ox, bG, oz)
								bE.CFrame = _CF.lookAt(bK, _vn(bC.Position.X, bK.Y, bC.Position.Z))
							elseif bF == "Above" then
								bE.CFrame = bC.CFrame * _cf(0, _mx(3, _ma(bG) + 4), 0)
							elseif bF == "Below" then
								bE.CFrame = bC.CFrame * _cf(0, -_mx(3, _ma(bG) + 4), 0)
							elseif bF == "Front" then
								bE.CFrame = bC.CFrame * _cf(0, bG, -_ma(bH)) * _ca(0, math.pi, 0)
							else
								bE.CFrame = bC.CFrame * _cf(0, bG, _ma(bH))
							end
							bE.AssemblyLinearVelocity = _V3.zero
							bE.AssemblyAngularVelocity = _V3.zero
						end
						function bz.restoreCamera()
							bj.Spectate.Active = _F
							bj.Spectate.TargetPlayer = nil
							local bB = bi.getCamera()
							local bC = bi.getHumanoid()
							if bB then
								if bC then
									bB.CameraSubject = bC
								elseif
									bj.Spectate.OrigSubject
									and _tf(bj.Spectate.OrigSubject) == "Instance"
									and bj.Spectate.OrigSubject.Parent
								then
									bB.CameraSubject = bj.Spectate.OrigSubject
								end
							end
							bj.Spectate.OrigSubject = nil
						end
						function bz.setEnabled(bB)
							bk.SpectateEnabled = bB and _T or _F
							if not bk.SpectateEnabled then
								bz.restoreCamera()
								return
							end
							local bC = bw.findPlayerByName(bk.SpectatePlayers)
							if not bC then
								bk.SpectateEnabled = _F
								if
									aX
									and aX.Options
									and aX.Options.MoveExtSpectateEnabled
									and aX.Options.MoveExtSpectateEnabled.SetValue
								then
									aX.Options.MoveExtSpectateEnabled:SetValue(_F)
								end
								bi.notify("Spectate", "Select a valid player first", 3)
								return
							end
							local bD = bi.getCamera()
							if bD and bj.Spectate.OrigSubject == nil then
								bj.Spectate.OrigSubject = bD.CameraSubject
							end
							bj.Spectate.Active = _T
							bj.Spectate.TargetPlayer = bC
						end
						function bz.step()
							if S.Unloaded or bj.Unloaded or not bj.Spectate.Active then
								return
							end
							local bB = bj.Spectate.TargetPlayer
							if not bB or not bB.Parent then
								bz.setEnabled(_F)
								return
							end
							local bC = bB.Character
							local bD = bC and bi.getHumanoid(bC)
							local bE = bi.getCamera()
							if bE and bD and bD.Health > 0 then
								if bE.CameraSubject ~= bD then
									bE.CameraSubject = bD
								end
							end
						end
						function bA.bind()
							bi.clearConn("MoveExt_Keybinds")
							if not a_ or not a_.InputBegan then
								return
							end
							bi.trackConn(
								"MoveExt_Keybinds",
								a_.InputBegan:Connect(function(bB, bC)
									if bC or S.Unloaded or bj.Unloaded or not bk.QuickKeybinds then
										return
									end
									if bB.KeyCode == Enum.KeyCode.Y then
										local bD = aX and aX.Options and aX.Options.Fly
										if bD and type(bD.SetValue) == "function" then
											bD:SetValue(not bD.Value)
										else
											bm.setEnabled(not a0.Fly)
										end
									elseif bB.KeyCode == Enum.KeyCode.J then
										local bD = aX and aX.Options and aX.Options.Speedhack
										if bD and type(bD.SetValue) == "function" then
											bD:SetValue(not bD.Value)
										else
											bl.setEnabled(not a0.Speedhack)
										end
									end
								end)
							)
						end
					end
					do
						be("MoveExt.LoadWaypoints", bw.loadWaypoints)
						be("MoveExt.LoadFishSpots", bw.loadFishSpotsList)
						bi.hookOptionChanged("Speedhack", function(bB)
							bl.setEnabled(bB, bf("SpeedhackSpeed", a0.SpeedhackSpeed))
						end)
						bi.hookOptionChanged("SpeedhackSpeed", function(bB)
							a0.SpeedhackSpeed = _tn(bB) or 32
							if a0.Speedhack then
								bl.applyHumanoidSpeed(bl.getTargetSpeed())
							end
						end)
						bi.hookOptionChanged("InfiniteJump", function(bB)
							bq.setInfiniteJump(bB)
						end)
						bi.hookOptionChanged("Fly", function(bB)
							bm.setEnabled(bB, bf("FlySpeed", a0.FlySpeed))
						end)
						bi.hookOptionChanged("FlySpeed", function(bB)
							a0.FlySpeed = _tn(bB) or 65
						end)
						bi.hookOptionChanged("Noclip", function(bB)
							bo.setEnabled(bB)
						end)
						bi.hookOptionChanged("ClickTP", function(bB)
							a0.ClickTP = bB and _T or _F
							if a0.ClickTP then
								bw.bindClickTP()
							else
								bi.clearConn("MoveExt_ClickTP")
							end
						end)
						local bB = aZ.MovementTab
						if bB and type(bB.AddGroupbox) == "function" then
							local bC = bB:AddGroupbox("Speed, Jump & Stamina", "zap")
							if bC then
								if bi.canAddFlag("MoveExtWalkMode") then
									bC:AddDropdown("MoveExtWalkMode", {
										Text = "Speed Mode",
										Description = "Humanoid WalkSpeed, CFrame step, Velocity, or Hybrid",
										Values = { "Humanoid", "CFrame", "Velocity", "Hybrid", "ZHSpeed" },
										Default = bk.WalkMode,
										Callback = function(v)
											bk.WalkMode = bi.resolveDropdownValue(v) or "Humanoid"
											if a0.Speedhack then
												bl.setZHSpeed(bk.WalkMode == "ZHSpeed")
											end
										end,
									})
								end
								if bi.canAddFlag("MoveExtCFrameSpeed") then
									bC:AddSlider("MoveExtCFrameSpeed", {
										Text = "CFrame Speed",
										Default = bk.CFrameSpeed,
										Min = 16,
										Max = 250,
										Decimals = 0,
										Callback = function(v)
											bk.CFrameSpeed = _tn(v) or 36
										end,
									})
								end
								if bi.canAddFlag("MoveExtAutoSprint") then
									bC:AddToggle("MoveExtAutoSprint", {
										Text = "Sprint Multiplier",
										Description = "Boosts speed while holding Shift",
										Default = bk.AutoSprint,
										Callback = function(v)
											bk.AutoSprint = v and _T or _F
										end,
									})
								end
								if bi.canAddFlag("MoveExtSprintMultiplier") then
									bC:AddSlider("MoveExtSprintMultiplier", {
										Text = "Sprint Factor",
										Default = bk.SprintMultiplier,
										Min = 1.0,
										Max = 3.0,
										Decimals = 2,
										Callback = function(v)
											bk.SprintMultiplier = _tn(v) or 1.35
										end,
									})
								end
								if bi.canAddFlag("MoveExtAirStrafe") then
									bC:AddToggle("MoveExtAirStrafe", {
										Text = "Air Strafe",
										Description = "Maintains directional momentum while airborne",
										Default = bk.AirStrafe,
										Callback = function(v)
											bk.AirStrafe = v and _T or _F
										end,
									})
								end
								if bi.canAddFlag("MoveExtInfiniteStamina") then
									bC:AddToggle("MoveExtInfiniteStamina", {
										Text = "Infinite Stamina",
										Description = "Refills stamina values/attributes and blocks drain remotes",
										Default = bk.InfiniteStamina,
										Callback = function(v)
											bn.setEnabled(v)
										end,
									})
								end
								if bi.canAddFlag("MoveExtJumpPowerEnabled") then
									bC:AddToggle("MoveExtJumpPowerEnabled", {
										Text = "JumpPower Override",
										Default = bk.JumpPowerEnabled,
										Callback = function(v)
											bk.JumpPowerEnabled = v and _T or _F
											bl.applyJumpPower()
										end,
									})
								end
								if bi.canAddFlag("MoveExtJumpPowerValue") then
									bC:AddSlider("MoveExtJumpPowerValue", {
										Text = "Jump Power",
										Default = bk.JumpPowerValue,
										Min = 25,
										Max = 250,
										Decimals = 0,
										Callback = function(v)
											bk.JumpPowerValue = _tn(v) or 50
											bl.applyJumpPower()
										end,
									})
								end
								if bi.canAddFlag("MoveExtInfiniteJumpPower") then
									bC:AddSlider("MoveExtInfiniteJumpPower", {
										Text = "Infinite Jump Impulse",
										Default = bk.InfiniteJumpPower,
										Min = 25,
										Max = 200,
										Decimals = 0,
										Callback = function(v)
											bk.InfiniteJumpPower = _tn(v) or 55
										end,
									})
								end
								if bi.canAddFlag("MoveExtBunnyHop") then
									bC:AddToggle("MoveExtBunnyHop", {
										Text = "BunnyHop",
										Description = "Auto-jumps when holding Space on ground",
										Default = bk.BunnyHop,
										Callback = function(v)
											bk.BunnyHop = v and _T or _F
										end,
									})
								end
							end
							local bD = bB:AddGroupbox("Fly, Noclip, Fall & Water", "feather")
							if bD then
								if bi.canAddFlag("MoveExtFlyMode") then
									bD:AddDropdown("MoveExtFlyMode", {
										Text = "Fly Mode",
										Values = { "BodyVelocity", "Velocity", "CFrame" },
										Default = bk.FlyMode,
										Callback = function(v)
											bk.FlyMode = bi.resolveDropdownValue(v) or "BodyVelocity"
											if a0.Fly then
												bm.clearMovers()
											end
										end,
									})
								end
								if bi.canAddFlag("MoveExtFlyHoverStabilize") then
									bD:AddToggle("MoveExtFlyHoverStabilize", {
										Text = "Fly Hover Stabilize",
										Default = bk.FlyHoverStabilize,
										Callback = function(v)
											bk.FlyHoverStabilize = v and _T or _F
										end,
									})
								end
								if bi.canAddFlag("MoveExtFlyNoclipAssist") then
									bD:AddToggle("MoveExtFlyNoclipAssist", {
										Text = "Fly Noclip Assist",
										Default = bk.FlyNoclipAssist,
										Callback = function(v)
											bk.FlyNoclipAssist = v and _T or _F
										end,
									})
								end
								if bi.canAddFlag("MoveExtNoclipMode") then
									bD:AddDropdown("MoveExtNoclipMode", {
										Text = "Noclip Mode",
										Values = { "CharacterParts", "SmartFloor" },
										Default = bk.NoclipMode,
										Callback = function(v)
											bk.NoclipMode = bi.resolveDropdownValue(v) or "CharacterParts"
										end,
									})
								end
								if bi.canAddFlag("MoveExtNoFallDamage") then
									bD:AddToggle("MoveExtNoFallDamage", {
										Text = "No Fall Damage",
										Description = "Clamps landing velocity & sets safe fall attributes",
										Default = bk.NoFallDamage,
										Callback = function(v)
											br.setEnabled(v)
										end,
									})
								end
								if bi.canAddFlag("MoveExtNoFallMode") then
									bD:AddDropdown("MoveExtNoFallMode", {
										Text = "No Fall Mode",
										Values = { "Hybrid", "GroundLanding", "VelocityClamp" },
										Default = bk.NoFallMode,
										Callback = function(v)
											bk.NoFallMode = bi.resolveDropdownValue(v) or "Hybrid"
										end,
									})
								end
								if bi.canAddFlag("MoveExtFallClampSpeed") then
									bD:AddSlider("MoveExtFallClampSpeed", {
										Text = "Max Safe Fall Speed",
										Default = bk.FallClampSpeed,
										Min = 20,
										Max = 100,
										Decimals = 0,
										Callback = function(v)
											bk.FallClampSpeed = _tn(v) or 48
										end,
									})
								end
								if bi.canAddFlag("MoveExtWaterWalk") then
									bD:AddToggle("MoveExtWaterWalk", {
										Text = "Water Walk",
										Description = "Walk across water surfaces instead of swimming",
										Default = bk.WaterWalk,
										Callback = function(v)
											bs.setWaterWalk(v)
										end,
									})
								end
								if bi.canAddFlag("MoveExtSwimBoost") then
									bD:AddToggle("MoveExtSwimBoost", {
										Text = "Swim Speed Boost",
										Default = bk.SwimBoost,
										Callback = function(v)
											bk.SwimBoost = v and _T or _F
										end,
									})
								end
								if bi.canAddFlag("MoveExtSwimSpeed") then
									bD:AddSlider("MoveExtSwimSpeed", {
										Text = "Swim Speed",
										Default = bk.SwimSpeed,
										Min = 16,
										Max = 200,
										Decimals = 0,
										Callback = function(v)
											bk.SwimSpeed = _tn(v) or 55
										end,
									})
								end
								if bi.canAddFlag("MoveExtAntiDrown") then
									bD:AddToggle("MoveExtAntiDrown", {
										Text = "Anti Drown / Inf Oxygen",
										Default = bk.AntiDrown,
										Callback = function(v)
											bk.AntiDrown = v and _T or _F
										end,
									})
								end
							end
							local bE = bB:AddGroupbox("Safe Tween & Void Recovery", "navigation")
							if bE then
								if bi.canAddFlag("MoveExtTweenPathMode") then
									bE:AddDropdown("MoveExtTweenPathMode", {
										Text = "Tween Path Mode",
										Values = { "SkyArc", "Direct", "Segmented", "Underground" },
										Default = bk.TweenPathMode,
										Callback = function(v)
											bk.TweenPathMode = bi.resolveDropdownValue(v) or "SkyArc"
										end,
									})
								end
								if bi.canAddFlag("MoveExtTweenSpeed") then
									bE:AddSlider("MoveExtTweenSpeed", {
										Text = "Tween Speed",
										Default = bk.TweenSpeed,
										Min = 20,
										Max = 300,
										Decimals = 0,
										Callback = function(v)
											bk.TweenSpeed = _tn(v) or 95
										end,
									})
								end
								if bi.canAddFlag("MoveExtTweenSkyOffset") then
									bE:AddSlider("MoveExtTweenSkyOffset", {
										Text = "Sky Arc Height",
										Default = bk.TweenSkyOffset,
										Min = 15,
										Max = 250,
										Decimals = 0,
										Callback = function(v)
											bk.TweenSkyOffset = _tn(v) or 55
										end,
									})
								end
								if bi.canAddFlag("MoveExtTweenNoclip") then
									bE:AddToggle("MoveExtTweenNoclip", {
										Text = "Noclip During Tween",
										Default = bk.TweenNoclip,
										Callback = function(v)
											bk.TweenNoclip = v and _T or _F
										end,
									})
								end
								if bi.canAddButton("GTweenVoid", "CancelTween") then
									bE:AddButton({
										Text = "Cancel Active Tween",
										Callback = function()
											bt.cancel()
											bi.notify("Tween", "Cancelled active tween", 2)
										end,
									})
								end
								if bi.canAddFlag("MoveExtAntiVoid") then
									bE:AddToggle("MoveExtAntiVoid", {
										Text = "Void Boundary Recovery",
										Description = "Recovers you to last safe ground before FallenPartsDestroyHeight",
										Default = bk.AntiVoid,
										Callback = function(v)
											bk.AntiVoid = v and _T or _F
											if not bk.AntiVoid then
												bu.destroyVoidFloor()
											end
										end,
									})
								end
								if bi.canAddFlag("MoveExtAntiVoidMode") then
									bE:AddDropdown("MoveExtAntiVoidMode", {
										Text = "Void Recovery Mode",
										Values = { "ReturnLastSafe", "FloatUp", "SpawnFallback" },
										Default = bk.AntiVoidMode,
										Callback = function(v)
											bk.AntiVoidMode = bi.resolveDropdownValue(v) or "ReturnLastSafe"
										end,
									})
								end
								if bi.canAddFlag("MoveExtVoidRecoverY") then
									bE:AddSlider("MoveExtVoidRecoverY", {
										Text = "Void Trigger Y",
										Default = bk.VoidRecoverY,
										Min = -450,
										Max = 50,
										Decimals = 0,
										Callback = function(v)
											bk.VoidRecoverY = _tn(v) or -120
										end,
									})
								end
								if bi.canAddFlag("MoveExtVoidPlatform") then
									bE:AddToggle("MoveExtVoidPlatform", {
										Text = "Void Safety Platform",
										Default = bk.VoidPlatform,
										Callback = function(v)
											bk.VoidPlatform = v and _T or _F
											if not bk.VoidPlatform then
												bu.destroyVoidFloor()
											end
										end,
									})
								end
								if bi.canAddButton("GTweenVoid", "RecoverVoidNow") then
									bE:AddButton({
										Text = "Recover to Last Safe Spot",
										Callback = function()
											if not bu.recoverNow() then
												bi.notify("Void Guard", "No character or safe spot recorded yet", 3)
											end
										end,
									})
								end
							end
							local bF = bB:AddGroupbox("Player, Location & Waypoints", "map-pin")
							if bF then
								if bi.canAddFlag("MoveExtTPUseTween") then
									bF:AddToggle("MoveExtTPUseTween", {
										Text = "Use Safe Tween for Teleports",
										Default = bk.TPUseTween,
										Callback = function(v)
											bk.TPUseTween = v and _T or _F
										end,
									})
								end
								if bi.canAddFlag("TPPlayerSelect") then
									bF:AddDropdown("TPPlayerSelect", {
										Text = "Select Player",
										Values = bw.getPlayerDropdownValues(),
										Default = "-- None --",
										Callback = function(v)
											bk.TPPlayerSelect = bi.resolveDropdownValue(v) or "-- None --"
										end,
									})
								elseif
									aX
									and aX.Options
									and aX.Options.TPPlayerSelect
									and type(aX.Options.TPPlayerSelect.OnChanged) == "function"
								then
									bi.hookOptionChanged("TPPlayerSelect", function(v)
										bk.TPPlayerSelect = bi.resolveDropdownValue(v) or "-- None --"
									end)
								end
								if bi.canAddButton("GTeleports", "TPToPlayer") then
									bF:AddButton({
										Text = "Teleport to Player",
										Callback = function()
											bw.toPlayer(bk.TPPlayerSelect)
										end,
									})
								end
								if bi.canAddButton("GTeleports", "TPBehindPlayer") then
									bF:AddButton({
										Text = "Teleport Behind Player",
										Callback = function()
											bw.toPlayer(bk.TPPlayerSelect, nil, 3.5)
										end,
									})
								end
								if bi.canAddButton("GTeleports", "TPNearestPlayer") then
									bF:AddButton({
										Text = "Teleport to Nearest Player",
										Callback = function()
											bw.toNearestPlayer()
										end,
									})
								end
								if bi.canAddFlag("MoveExtTPLocationSelect") then
									bF:AddDropdown("MoveExtTPLocationSelect", {
										Text = "World Location",
										Values = bw.scanLocations(),
										Default = "-- None --",
										Callback = function(v)
											bk.TPLocationSelect = bi.resolveDropdownValue(v) or "-- None --"
										end,
									})
								end
								if bi.canAddButton("GTeleports", "TPToLocation") then
									bF:AddButton({
										Text = "Teleport to Location",
										Callback = function()
											bw.toLocation(bk.TPLocationSelect)
										end,
									})
								end
								if bi.canAddButton("GTeleports", "RefreshLocations") then
									bF:AddButton({
										Text = "Refresh Players & Locations",
										Callback = function()
											bw.refreshPlayerDropdowns()
											local bG = bw.scanLocations()
											if
												aX
												and aX.Options
												and aX.Options.MoveExtTPLocationSelect
												and aX.Options.MoveExtTPLocationSelect.SetValues
											then
												aX.Options.MoveExtTPLocationSelect:SetValues(bG)
											end
											bi.notify(
												"Teleports",
												"Refreshed players & " .. _ts(_mx(0, #bG - 1)) .. " locations",
												2
											)
										end,
									})
								end
								if bi.canAddButton("GTeleports", "TPNearestNPC") then
									bF:AddButton({
										Text = "Teleport to Nearest NPC",
										Callback = function()
											bw.toNearestNPC()
										end,
									})
								end
								if bi.canAddFlag("MoveExtWaypointName") then
									bF:AddInput("MoveExtWaypointName", {
										Text = "Waypoint Name",
										Placeholder = "Spot 1",
										Default = bk.WaypointName,
										Callback = function(v)
											bk.WaypointName = _ts(v or "Spot 1")
										end,
									})
								end
								if bi.canAddFlag("MoveExtSelectedWaypoint") then
									bF:AddDropdown("MoveExtSelectedWaypoint", {
										Text = "Saved Waypoints",
										Values = bw.getWaypointNames(),
										Default = "-- None --",
										Callback = function(v)
											bk.SelectedWaypoint = bi.resolveDropdownValue(v) or "-- None --"
										end,
									})
								end
								if bi.canAddButton("GTeleports", "SaveWaypoint") then
									bF:AddButton({
										Text = "Save Current Position",
										Callback = function()
											bw.saveCurrentSpot(bk.WaypointName)
										end,
									})
								end
								if bi.canAddButton("GTeleports", "TPWaypoint") then
									bF:AddButton({
										Text = "Teleport to Waypoint",
										Callback = function()
											bw.toSavedWaypoint(bk.SelectedWaypoint)
										end,
									})
								end
								if bi.canAddButton("GTeleports", "ClearWaypoints") then
									bF:AddButton({
										Text = "Clear Saved Waypoints",
										Callback = function()
											bw.clearWaypoints()
										end,
									})
								end
								if bi.canAddFlag("MoveExtClickTPModifier") then
									bF:AddDropdown("MoveExtClickTPModifier", {
										Text = "ClickTP Modifier Key",
										Values = { "LeftControl", "LeftAlt", "LeftShift", "None" },
										Default = bk.ClickTPModifier,
										Callback = function(v)
											bk.ClickTPModifier = bi.resolveDropdownValue(v) or "LeftControl"
										end,
									})
								end
								if bi.canAddFlag("MoveExtClickTPUseTween") then
									bF:AddToggle("MoveExtClickTPUseTween", {
										Text = "ClickTP Uses Safe Tween",
										Default = bk.ClickTPUseTween,
										Callback = function(v)
											bk.ClickTPUseTween = v and _T or _F
										end,
									})
								end
							end
							local bG = bB:AddGroupbox("Physics, Attach & Spectate", "user-cog")
							if bG then
								if bi.canAddFlag("MoveExtFreezeCharacter") then
									bG:AddToggle("MoveExtFreezeCharacter", {
										Text = "Freeze Character",
										Default = bk.FreezeCharacter,
										Callback = function(v)
											bx.setFreeze(v)
										end,
									})
								end
								if bi.canAddFlag("MoveExtSpinCharacter") then
									bG:AddToggle("MoveExtSpinCharacter", {
										Text = "Spinbot",
										Default = bk.SpinCharacter,
										Callback = function(v)
											bx.setSpin(v, bk.FastSpin)
										end,
									})
								end
								if bi.canAddFlag("MoveExtSpinSpeedDeg") then
									bG:AddSlider("MoveExtSpinSpeedDeg", {
										Text = "Spin Speed (deg/frame)",
										Default = bk.SpinSpeedDeg,
										Min = 5,
										Max = 120,
										Decimals = 0,
										Callback = function(v)
											bk.SpinSpeedDeg = _tn(v) or 40
										end,
									})
								end
								if bi.canAddFlag("MoveExtForceSit") then
									bG:AddToggle("MoveExtForceSit", {
										Text = "Force Sit",
										Default = bk.ForceSit,
										Callback = function(v)
											bx.setSit(v)
										end,
									})
								end
								if bi.canAddFlag("MoveExtPlatformStandRagdoll") then
									bG:AddToggle("MoveExtPlatformStandRagdoll", {
										Text = "PlatformStand / Ragdoll",
										Default = bk.PlatformStandRagdoll,
										Callback = function(v)
											bx.setRagdoll(v)
										end,
									})
								end
								if bi.canAddFlag("MoveExtClientInvisible") then
									bG:AddToggle("MoveExtClientInvisible", {
										Text = "Client Invisibility",
										Default = bk.ClientInvisible,
										Callback = function(v)
											bx.setInvisible(v)
										end,
									})
								end
								if bi.canAddFlag("MoveExtBigHead") then
									bG:AddToggle("MoveExtBigHead", {
										Text = "Big Head (R15)",
										Default = bk.BigHead,
										Callback = function(v)
											bx.setBigHead(v)
										end,
									})
								end
								if bi.canAddFlag("MoveExtCharacterScale") then
									bG:AddSlider("MoveExtCharacterScale", {
										Text = "Character Scale (R15)",
										Default = bk.CharacterScale,
										Min = 0.3,
										Max = 5.0,
										Decimals = 2,
										Callback = function(v)
											bx.setScale(v)
										end,
									})
								end
								if bi.canAddButton("GCharPhys", "FlingSelf") then
									bG:AddButton({
										Text = "Fling Self",
										Callback = function()
											bx.fling(_F)
										end,
									})
								end
								if bi.canAddButton("GCharPhys", "SuperFlingSelf") then
									bG:AddButton({
										Text = "Super Fling Self",
										Callback = function()
											bx.fling(_T)
										end,
									})
								end
								if bi.canAddFlag("AttachTargetPlayer") then
									bG:AddDropdown("AttachTargetPlayer", {
										Text = "Attach Target",
										Values = bw.getPlayerDropdownValues(),
										Default = "-- None --",
										Callback = function(v)
											bk.AttachTargetPlayer = bi.resolveDropdownValue(v) or "-- None --"
										end,
									})
								elseif
									aX
									and aX.Options
									and aX.Options.AttachTargetPlayer
									and type(aX.Options.AttachTargetPlayer.OnChanged) == "function"
								then
									bi.hookOptionChanged("AttachTargetPlayer", function(v)
										bk.AttachTargetPlayer = bi.resolveDropdownValue(v) or "-- None --"
									end)
								end
								if bi.canAddFlag("MoveExtAttachEnabled") then
									bG:AddToggle("MoveExtAttachEnabled", {
										Text = "Attach to Target",
										Default = bk.AttachEnabled,
										Callback = function(v)
											by.setEnabled(v)
										end,
									})
								end
								if bi.canAddFlag("MoveExtAttachMode") then
									bG:AddDropdown("MoveExtAttachMode", {
										Text = "Attach Mode",
										Values = { "Behind", "Front", "Above", "Below", "Orbit" },
										Default = bk.AttachMode,
										Callback = function(v)
											bk.AttachMode = bi.resolveDropdownValue(v) or "Behind"
										end,
									})
								end
								if bi.canAddFlag("MoveExtAttachYOffset") then
									bG:AddSlider("MoveExtAttachYOffset", {
										Text = "Attach Y Offset",
										Default = bk.AttachYOffset,
										Min = -15,
										Max = 15,
										Decimals = 1,
										Callback = function(v)
											bk.AttachYOffset = _tn(v) or 0
										end,
									})
								end
								if bi.canAddFlag("MoveExtAttachZOffset") then
									bG:AddSlider("MoveExtAttachZOffset", {
										Text = "Attach Distance",
										Default = bk.AttachZOffset,
										Min = 0,
										Max = 20,
										Decimals = 1,
										Callback = function(v)
											bk.AttachZOffset = _tn(v) or 3.5
										end,
									})
								end
								if bi.canAddFlag("SpectatePlayers") then
									bG:AddDropdown("SpectatePlayers", {
										Text = "Spectate Target",
										Values = bw.getPlayerDropdownValues(),
										Default = "-- None --",
										Callback = function(v)
											bk.SpectatePlayers = bi.resolveDropdownValue(v) or "-- None --"
											if bk.SpectateEnabled then
												bz.setEnabled(_T)
											end
										end,
									})
								elseif
									aX
									and aX.Options
									and aX.Options.SpectatePlayers
									and type(aX.Options.SpectatePlayers.OnChanged) == "function"
								then
									bi.hookOptionChanged("SpectatePlayers", function(v)
										bk.SpectatePlayers = bi.resolveDropdownValue(v) or "-- None --"
										if bk.SpectateEnabled then
											bz.setEnabled(_T)
										end
									end)
								end
								if bi.canAddFlag("MoveExtSpectateEnabled") then
									bG:AddToggle("MoveExtSpectateEnabled", {
										Text = "Spectate Player",
										Default = bk.SpectateEnabled,
										Callback = function(v)
											bz.setEnabled(v)
										end,
									})
								end
								if bi.canAddFlag("MoveExtQuickKeybinds") then
									bG:AddToggle("MoveExtQuickKeybinds", {
										Text = "Quick Keybinds (Y=Fly, J=Speed)",
										Default = bk.QuickKeybinds,
										Callback = function(v)
											bk.QuickKeybinds = v and _T or _F
										end,
									})
								end
							end
						end
						bq.bindJumpRequest()
						bw.bindClickTP()
						bA.bind()
						if a7 then
							bi.trackConn(
								"MoveExt_PlayerAdded",
								a7.PlayerAdded:Connect(function()
									bw.refreshPlayerDropdowns()
								end)
							)
							bi.trackConn(
								"MoveExt_PlayerRemoving",
								a7.PlayerRemoving:Connect(function(bC)
									if bj.Spectate.Active and bj.Spectate.TargetPlayer == bC then
										bz.setEnabled(_F)
										if
											aX
											and aX.Options
											and aX.Options.MoveExtSpectateEnabled
											and aX.Options.MoveExtSpectateEnabled.SetValue
										then
											aX.Options.MoveExtSpectateEnabled:SetValue(_F)
										end
									end
									bi.safeDelay(0.1, bw.refreshPlayerDropdowns)
								end)
							)
						end
						local bC = bw.getNPCFolder()
						if bC then
							local function bD()
								if type(aW.refreshAllDropdowns) == "function" then
									aW.refreshAllDropdowns()
								end
							end
							bi.trackConn("MoveExt_NPCAdded", bC.ChildAdded:Connect(bD))
							bi.trackConn("MoveExt_NPCRemoved", bC.ChildRemoved:Connect(bD))
						end
						if bd then
							bi.trackConn(
								"MoveExt_CharRemoving",
								bd.CharacterRemoving:Connect(function()
									bm.clearMovers()
									bt.cancel()
									bo.restore()
									bs.destroyPlatform()
								end)
							)
							bi.trackConn(
								"MoveExt_CharAdded",
								bd.CharacterAdded:Connect(function(bD)
									bi.safeDelay(0.25, function()
										if S.Unloaded or bj.Unloaded then
											return
										end
										if a0.Speedhack then
											bl.applyHumanoidSpeed(bl.getTargetSpeed())
										end
										if bk.JumpPowerEnabled then
											bl.applyJumpPower()
										end
										if bk.InfiniteStamina then
											bn.step()
										end
										if a0.Noclip and bD then
											bo.applyToCharacter(bD)
										end
										if bk.FreezeCharacter then
											bx.setFreeze(_T)
										end
										if bk.ClientInvisible then
											bx.setInvisible(_T)
										end
									end)
								end)
							)
						end
					end
					function bh.StepHeartbeat(dt)
						if S.Unloaded or bj.Unloaded then
							return
						end
						be("MoveExt.Walk", bl.step, dt)
						be("MoveExt.Stamina", bn.step)
						be("MoveExt.Noclip", bo.step)
						be("MoveExt.SpotFreeze", bo.stepSpotFreeze)
						be("MoveExt.Jump", bq.step)
						be("MoveExt.Fall", br.step)
						be("MoveExt.Water", bs.step)
						be("MoveExt.Void", bu.step)
						be("MoveExt.Physics", bx.step, dt)
						be("MoveExt.Attach", by.step, dt)
						be("MoveExt.Spectate", bz.step)
					end
					function bh.StepRender(dt)
						if S.Unloaded or bj.Unloaded then
							return
						end
						be("MoveExt.Fly", bm.stepRender, dt)
					end
					function bh.Unload()
						bj.Unloaded = _T
						be("MoveExt.UnloadTween", bt.cancel)
						be("MoveExt.UnloadFly", bm.clearMovers)
						be("MoveExt.UnloadWalk", bl.restore)
						be("MoveExt.UnloadStamina", bn.restore)
						be("MoveExt.UnloadNoclip", bo.restore)
						be("MoveExt.UnloadJump", bq.restore)
						be("MoveExt.UnloadFall", br.restore)
						be("MoveExt.UnloadWater", bs.restore)
						be("MoveExt.UnloadVoid", bu.restore)
						be("MoveExt.UnloadPhysics", bx.restore)
						be("MoveExt.UnloadSpectate", bz.restoreCamera)
						for bB in _pr(bj.Connections) do
							bi.clearConn(bB)
						end
						for _, bB in _ip(bh.Connections) do
							if bB then
								_pc(function()
									bB:Disconnect()
								end)
							end
						end
						table.clear(bh.Connections)
						_pc(function()
							a9:UnbindFromRenderStep("ZHSpeed")
						end)
						_pc(function()
							a9:UnbindFromRenderStep("Fly")
						end)
						_pc(function()
							a9:UnbindFromRenderStep("FishFreeze")
						end)
						_pc(function()
							a9:UnbindFromRenderStep("TreeFloat")
						end)
					end
					_tin(S.StepHooks, {
						name = "Mod04_MovementStep",
						fn = function(dt)
							bh.StepHeartbeat(dt)
						end,
					})
					_tin(S.RenderHooks, {
						name = "Mod04_MovementRender",
						fn = function(dt)
							bh.StepRender(dt)
						end,
					})
					_tin(S.UnloadHooks, function()
						bh.Unload()
					end)
				end
			end)()
			if type(aV) == "function" then
				aV(aU)
			end
		end
		do
			local aV = (function()
				return function(aW)
					if type(aW) ~= "table" then
						return
					end
					local S = aW.S or {}
					local aX = aW.State or S.State or {}
					local aY = aW.Library or {}
					local aZ = aW.Tabs or {}
					local a0 = aW.Players or game:GetService("Players")
					local a3 = aW.RunService or game:GetService("RunService")
					local a4 = aW.UserInputService or game:GetService("UserInputService")
					local a5 = aW.Lighting or game:GetService("Lighting")
					local a6 = aW.TeleportService or game:GetService("TeleportService")
					local a7 = aW.HttpService or game:GetService("HttpService")
					local a8 = aW.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local a9 = aW.VirtualUser or game:GetService("VirtualUser")
					local a_ = game:GetService("GuiService")
					local ba = game:GetService("CoreGui")
					local bc = workspace
					local bd = aW.LocalPlayer or a0.LocalPlayer
					local be = aW.getFlag
					local bf = aW.safeCall
					if type(be) ~= "function" then
						be = function(bh, bi)
							if aX[bh] ~= nil then
								return aX[bh]
							end
							if aY.Flags and aY.Flags[bh] ~= nil then
								return aY.Flags[bh]
							end
							if aY.Options and aY.Options[bh] ~= nil and aY.Options[bh].Value ~= nil then
								return aY.Options[bh].Value
							end
							if aY.Toggles and aY.Toggles[bh] ~= nil and aY.Toggles[bh].Value ~= nil then
								return aY.Toggles[bh].Value
							end
							return bi
						end
					end
					if type(bf) ~= "function" then
						bf = function(bh, fn, ...)
							if type(fn) ~= "function" then
								return _F
							end
							return _pc(fn, ...)
						end
					end
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.Connections = S.Connections or {}
					S.TempConnections = S.TempConnections or {}
					aW.PlayerESPObjects = aW.PlayerESPObjects or {}
					aW.WorldESPObjects = aW.WorldESPObjects or {}
					aW.WhitelistMap = aW.WhitelistMap or {}
					aW.SavedAtmospheres = aW.SavedAtmospheres or {}
					aW.SavedOriginals = aW.SavedOriginals or {}
					local bh = aW.VisualsExt or {}
					aW.VisualsExt = bh
					local bi = {}
					local bj = {}
					local bk = {}
					local bl = {}
					local bm = {}
					bh.Env = bi
					bh.PlayerESP = bj
					bh.WorldESP = bk
					bh.Camera = bl
					bh.Utility = bm
					do
						local bn = "rbxassetid://110204605000367"
						local bo = "https://github.com/hannah-dev-123/fonts/raw/main/JetBrainsMono-Medium.ttf"
						local bq = "KatalystHub_JetBrainsMono.ttf"
						local br = "KatalystHub_JetBrainsMono.json"
						function bi.getCamera()
							local bs = bc and bc.CurrentCamera
							if bs then
								return bs
							end
							return nil
						end
						function bi.getCharacter(bs)
							local bt = bs or bd
							if not bt then
								return nil
							end
							local ok, bu = _pc(function()
								return bt.Character
							end)
							if ok and _tf(bu) == "Instance" then
								return bu
							end
							return nil
						end
						function bi.getHumanoid(bs)
							if _tf(bs) ~= "Instance" then
								return nil
							end
							return bs:FindFirstChildOfClass("Humanoid")
						end
						function bi.getRoot(bs)
							if _tf(bs) ~= "Instance" then
								return nil
							end
							return bs:FindFirstChild("HumanoidRootPart")
								or bs:FindFirstChild("Torso")
								or bs:FindFirstChild("UpperTorso")
								or bs.PrimaryPart
						end
						function bi.getLocalRoot()
							local bs = bi.getCharacter(bd)
							if not bs then
								return nil
							end
							return bi.getRoot(bs)
						end
						function bi.safeDrawingNew(bs)
							if type(Drawing) ~= "table" and type(Drawing) ~= "userdata" then
								return nil
							end
							local bt = Drawing.new
							if type(bt) ~= "function" then
								return nil
							end
							local ok, bu = _pc(bt, bs)
							if ok and bu ~= nil then
								return bu
							end
							return nil
						end
						function bi.safeRemoveDrawing(bs)
							if not bs then
								return
							end
							_pc(function()
								if type(bs.Remove) == "function" then
									bs:Remove()
								elseif type(bs.Destroy) == "function" then
									bs:Destroy()
								end
							end)
						end
						function bi.getHui()
							if type(gethui) == "function" then
								local ok, bs = _pc(gethui)
								if ok and _tf(bs) == "Instance" then
									return bs
								end
							end
							return ba
						end
						function bi.safeIsFile(bs)
							if type(isfile) ~= "function" then
								return _F
							end
							local ok, bt = _pc(isfile, bs)
							return ok and bt == _T
						end
						function bi.safeReadFile(bs)
							if type(readfile) ~= "function" or not bi.safeIsFile(bs) then
								return nil
							end
							local ok, bt = _pc(readfile, bs)
							if ok and type(bt) == "string" then
								return bt
							end
							return nil
						end
						function bi.safeWriteFile(bs, bt)
							if type(writefile) ~= "function" then
								return _F
							end
							local ok = _pc(writefile, bs, _ts(bt))
							return ok
						end
						function bi.safeSetClipboard(bs)
							local bt = _rg(_G, "Clipboard")
							local fn = setclipboard or toclipboard or (type(bt) == "table" and bt.set)
							if type(fn) ~= "function" then
								return _F
							end
							local ok = _pc(fn, _ts(bs))
							return ok
						end
						function bi.getHttpFunc()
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
						function bi.safeHttpRequest(bs)
							local bt = bi.getHttpFunc()
							if not bt then
								if type(bs) == "table" and (bs.Method == nil or bs.Method == "GET") then
									local ok, bu = _pc(function()
										return game:HttpGet(bs.Url)
									end)
									if ok and type(bu) == "string" then
										return _T, { StatusCode = 200, Body = bu }
									end
								end
								return _F, "no_http_transport"
							end
							local ok, bu = _pc(bt, bs)
							if not ok then
								return _F, _ts(bu)
							end
							return _T, bu
						end
						function bi.notify(bs, bt, bu)
							if type(aY.Notify) == "function" then
								_pc(function()
									aY:Notify({
										Title = _ts(bs or "KatalystHub"),
										Description = _ts(bt or ""),
										Time = _tn(bu) or 4,
									})
								end)
							end
						end
						function bi.isControlMissing(bs)
							if type(bs) ~= "string" or bs == "" then
								return _F
							end
							if aY.Options and aY.Options[bs] ~= nil then
								return _F
							end
							if aY.Toggles and aY.Toggles[bs] ~= nil then
								return _F
							end
							return _T
						end
						function bi.addToggleSafe(bs, bt, bu)
							if not bs or not bi.isControlMissing(bt) then
								return nil
							end
							if type(bs.AddToggle) ~= "function" then
								return nil
							end
							local ok, bw = _pc(function()
								return bs:AddToggle(bt, bu)
							end)
							if ok then
								return bw
							end
							return nil
						end
						function bi.addSliderSafe(bs, bt, bu)
							if not bs or not bi.isControlMissing(bt) then
								return nil
							end
							if type(bs.AddSlider) ~= "function" then
								return nil
							end
							local ok, bw = _pc(function()
								return bs:AddSlider(bt, bu)
							end)
							if ok then
								return bw
							end
							return nil
						end
						function bi.addDropdownSafe(bs, bt, bu)
							if not bs or not bi.isControlMissing(bt) then
								return nil
							end
							if type(bs.AddDropdown) ~= "function" then
								return nil
							end
							local ok, bw = _pc(function()
								return bs:AddDropdown(bt, bu)
							end)
							if ok then
								return bw
							end
							return nil
						end
						function bi.addInputSafe(bs, bt, bu)
							if not bs or not bi.isControlMissing(bt) then
								return nil
							end
							if type(bs.AddInput) ~= "function" then
								return nil
							end
							local ok, bw = _pc(function()
								return bs:AddInput(bt, bu)
							end)
							if ok then
								return bw
							end
							return nil
						end
						function bi.addColorPickerSafe(bs, bt, bu)
							if not bs or not bi.isControlMissing(bt) then
								return nil
							end
							if type(bs.AddColorPicker) ~= "function" then
								return nil
							end
							local ok, bw = _pc(function()
								return bs:AddColorPicker(bt, bu)
							end)
							if ok then
								return bw
							end
							return nil
						end
						function bi.addButtonSafe(bs, bt)
							if not bs or type(bs.AddButton) ~= "function" then
								return nil
							end
							local ok, bu = _pc(function()
								return bs:AddButton(bt)
							end)
							if ok then
								return bu
							end
							return nil
						end
						function bi.addLabelSafe(bs, bt, bu)
							if not bs or type(bs.AddLabel) ~= "function" then
								return nil
							end
							local ok, bw = _pc(function()
								return bs:AddLabel(bt, bu)
							end)
							if ok then
								return bw
							end
							return nil
						end
						function bi.getControl(bs)
							if aY.Toggles and aY.Toggles[bs] ~= nil then
								return aY.Toggles[bs]
							end
							if aY.Options and aY.Options[bs] ~= nil then
								return aY.Options[bs]
							end
							return nil
						end
						function bi.bindOptionChange(bs, bt)
							local bu = bi.getControl(bs)
							if bu and type(bu.OnChanged) == "function" then
								_pc(function()
									bu:OnChanged(bt)
								end)
								return _T
							end
							return _F
						end
						local bs = nil
						local bt = _F
						function bi.resolveFontFace(bu)
							local bw = _ts(bu or be("EspFont", "RobotoMono"))
							if bw == "JetBrainsMono" then
								if bs then
									return bs
								end
								if not bt and type(getcustomasset) == "function" then
									bt = _T
									_pc(function()
										if bi.safeIsFile(bq) and bi.safeIsFile(br) then
											local bx = getcustomasset(br)
											if bx then
												bs = Font.new(bx, Enum.FontWeight.Medium, Enum.FontStyle.Normal)
											end
										end
									end)
								end
								if bs then
									return bs
								end
							end
							local bx, by = _pc(function()
								if bw == "Code" then
									return Font.fromEnum(Enum.Font.Code)
								elseif bw == "GothamBold" then
									return Font.fromEnum(Enum.Font.GothamBold)
								elseif bw == "Ubuntu" then
									return Font.fromEnum(Enum.Font.Ubuntu)
								elseif bw == "SourceSans" then
									return Font.fromEnum(Enum.Font.SourceSansBold)
								end
								return Font.fromEnum(Enum.Font.RobotoMono)
							end)
							if bx and by then
								return by
							end
							return Font.fromEnum(Enum.Font.RobotoMono)
						end
						function bi.downloadJetBrainsFont()
							if type(getcustomasset) ~= "function" then
								return nil
							end
							if not bi.safeIsFile(bq) then
								local ok, bu = bi.safeHttpRequest({ Url = bo, Method = "GET" })
								if ok and type(bu) == "table" and type(bu.Body) == "string" and #bu.Body > 1000 then
									bi.safeWriteFile(bq, bu.Body)
								end
							end
							if bi.safeIsFile(bq) and not bi.safeIsFile(br) then
								local bu, bw = _pc(getcustomasset, bq)
								if bu and bw then
									local bx = a7:JSONEncode({
										name = "JetBrainsMono",
										faces = { { name = "Medium", weight = 500, style = "normal", assetId = bw } },
									})
									bi.safeWriteFile(br, bx)
								end
							end
							if bi.safeIsFile(br) then
								local bu, bw = _pc(getcustomasset, br)
								if bu and bw then
									local bx, by = _pc(function()
										return Font.new(bw, Enum.FontWeight.Medium, Enum.FontStyle.Normal)
									end)
									if bx and by then
										bs = by
										return bs
									end
								end
							end
							return nil
						end
						function bi.resolveDrawingFontIndex(bu)
							local bw = _ts(bu or be("EspFont", "RobotoMono"))
							if bw == "Code" or bw == "JetBrainsMono" then
								return 3
							elseif bw == "GothamBold" then
								return 2
							elseif bw == "SourceSans" then
								return 0
							end
							return 2
						end
						function bi.getGlowAssetId()
							return bn
						end
						function bi.getRainbowColor(bu, bw)
							local bx = _tn(bu) or 0.18
							local by = ((os.clock() * bx) + (_tn(bw) or 0)) % 1
							return _C3.fromHSV(by, 0.9, 1)
						end
						function bi.getHealthColor(bu)
							local t = _mc(_tn(bu) or 1, 0, 1)
							if t >= 0.5 then
								local u = (t - 0.5) * 2
								return _cn(1 - u * 0.78, 0.88 + u * 0.12, 0.2 * u)
							else
								local u = t * 2
								return _cn(0.95, 0.15 + u * 0.73, 0.12)
							end
						end
						function bi.trim(bu)
							return (_ts(bu or ""):gsub("^%s+", ""):gsub("%s+$", ""))
						end
						function bi.formatDistance(bu)
							local d = _mf((_tn(bu) or 0) + 0.5)
							return _ts(d) .. "m"
						end
						function bi.isPlayerAlive(bu)
							if _tf(bu) ~= "Instance" then
								return _F, 0, 100
							end
							local bw = bi.getHumanoid(bu)
							if not bw then
								return _F, 0, 100
							end
							local hp = bw.Health or 0
							local bx = bw.MaxHealth or 100
							if bx <= 0 then
								bx = 100
							end
							return hp > 0, hp, bx
						end
					end
					do
						local bn = nil
						local bo = {}
						local bq = 0
						local br = {}
						local bs = nil
						bj.Entries = bo
						local bt = { { 1, 2 }, { 2, 3 }, { 3, 4 }, { 4, 1 }, { 5, 6 }, { 6, 7 }, { 7, 8 }, { 8, 5 }, {
							1,
							5,
						}, {
							2,
							6,
						}, {
							3,
							7,
						}, {
							4,
							8,
						} }
						local function bu()
							if bn and bn.Parent then
								return bn
							end
							local bw = bi.getHui()
							if not bw then
								return nil
							end
							local bx = bw:FindFirstChild("KatalystHub_SlimetimeESP")
							if bx then
								bx:Destroy()
							end
							local sg = _iw("ScreenGui")
							sg.Name = "KatalystHub_SlimetimeESP"
							sg.IgnoreGuiInset = _T
							sg.ResetOnSpawn = _F
							sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
							sg.DisplayOrder = 100
							_pc(function()
								sg.Parent = bw
							end)
							if not sg.Parent then
								_pc(function()
									sg.Parent = ba
								end)
							end
							bn = sg
							return bn
						end
						local function bw(bx, by, bz)
							local bA = _iw("TextLabel")
							bA.Name = bx
							bA.BackgroundTransparency = 1
							bA.BorderSizePixel = 0
							bA.Size = _un(1, 0, 0, 14)
							bA.FontFace = bi.resolveFontFace()
							bA.TextSize = _tn(be("ESPFontSize", 13)) or 13
							bA.TextColor3 = _cr(255, 255, 255)
							bA.TextStrokeColor3 = _cr(0, 0, 0)
							bA.TextStrokeTransparency = 0.25
							bA.TextXAlignment = Enum.TextXAlignment.Center
							bA.TextYAlignment = Enum.TextYAlignment.Center
							bA.ZIndex = bz or 4
							bA.Text = ""
							bA.Visible = _F
							bA.Parent = by
							return bA
						end
						local function bx(by, bz)
							local bA = _iw("Frame")
							bA.Name = by
							bA.BorderSizePixel = 0
							bA.BackgroundColor3 = _cr(255, 255, 255)
							bA.ZIndex = 4
							bA.Visible = _F
							bA.Parent = bz
							local bB = _iw("UIStroke")
							bB.Name = "Outline"
							bB.Color = _cr(0, 0, 0)
							bB.Thickness = 1
							bB.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
							bB.Parent = bA
							return bA
						end
						function bj.destroyEntry(by)
							local bz = bo[by]
							if not bz then
								return
							end
							bo[by] = nil
							if aW.PlayerESPObjects[by] == bz then
								aW.PlayerESPObjects[by] = nil
							end
							if bz.CharConn then
								_pc(function()
									bz.CharConn:Disconnect()
								end)
								bz.CharConn = nil
							end
							if bz.Holder then
								_pc(function()
									bz.Holder:Destroy()
								end)
								bz.Holder = nil
							end
							if bz.Highlight then
								_pc(function()
									bz.Highlight:Destroy()
								end)
								bz.Highlight = nil
							end
							if bz.Tracer then
								bi.safeRemoveDrawing(bz.Tracer)
								bz.Tracer = nil
							end
							if bz.Box3DLines then
								for i = 1, #bz.Box3DLines do
									bi.safeRemoveDrawing(bz.Box3DLines[i])
								end
								bz.Box3DLines = nil
							end
						end
						function bj.clearAll()
							local by = {}
							for bz in _pr(bo) do
								_tin(by, bz)
							end
							for i = 1, #by do
								bj.destroyEntry(by[i])
							end
							if bn then
								_pc(function()
									bn:Destroy()
								end)
								bn = nil
							end
						end
						function bj.createEntry(by)
							if _tf(by) ~= "Instance" or not by:IsA("Player") then
								return nil
							end
							if bo[by] then
								return bo[by]
							end
							local bz = bu()
							if not bz then
								return nil
							end
							local bA = _iw("Frame")
							bA.Name = "ESP_" .. _ts(by.UserId)
							bA.BackgroundTransparency = 1
							bA.BorderSizePixel = 0
							bA.Visible = _F
							bA.ZIndex = 1
							bA.Parent = bz
							local bB = _iw("Frame")
							bB.Name = "TopHolder"
							bB.BackgroundTransparency = 1
							bB.Position = _un(0, 0, 0, -18)
							bB.Size = _un(1, 0, 0, 16)
							bB.ZIndex = 5
							bB.Parent = bA
							local bC = _iw("Frame")
							bC.Name = "BottomHolder"
							bC.BackgroundTransparency = 1
							bC.Position = _un(0, 0, 1, 3)
							bC.Size = _un(1, 0, 0, 32)
							bC.ZIndex = 5
							bC.Parent = bA
							local bD = _iw("UIListLayout")
							bD.SortOrder = Enum.SortOrder.LayoutOrder
							bD.HorizontalAlignment = Enum.HorizontalAlignment.Center
							bD.Padding = UDim.new(0, 1)
							bD.Parent = bC
							local bE = _iw("Frame")
							bE.Name = "LeftHolder"
							bE.BackgroundTransparency = 1
							bE.Position = _un(0, -8, 0, 0)
							bE.Size = _un(0, 5, 1, 0)
							bE.ZIndex = 5
							bE.Parent = bA
							local bF = _iw("Frame")
							bF.Name = "RightHolder"
							bF.BackgroundTransparency = 1
							bF.Position = _un(1, 3, 0, 0)
							bF.Size = _un(0, 5, 1, 0)
							bF.ZIndex = 5
							bF.Parent = bA
							local bG = _iw("ImageLabel")
							bG.Name = "BoxGlow"
							bG.BackgroundTransparency = 1
							bG.BorderSizePixel = 0
							bG.AnchorPoint = _v2(0.5, 0.5)
							bG.Position = _un(0.5, 0, 0.5, 0)
							bG.Size = _un(1, 18, 1, 18)
							bG.Image = bi.getGlowAssetId()
							bG.ImageColor3 = _cr(255, 255, 255)
							bG.ScaleType = Enum.ScaleType.Slice
							bG.SliceCenter = Rect.new(25, 25, 487, 487)
							bG.ZIndex = 1
							bG.Visible = _F
							bG.Parent = bA
							local bH = _iw("UIGradient")
							bH.Name = "BoxGlowGradient"
							bH.Rotation = 90
							bH.Parent = bG
							local bI = _iw("Frame")
							bI.Name = "BoxFill"
							bI.BorderSizePixel = 0
							bI.Size = _un(1, 0, 1, 0)
							bI.BackgroundColor3 = _cr(255, 255, 255)
							bI.BackgroundTransparency = 0.85
							bI.ZIndex = 2
							bI.Visible = _F
							bI.Parent = bA
							local bJ = _iw("UIGradient")
							bJ.Name = "BoxFillGradient"
							bJ.Rotation = 90
							bJ.Parent = bI
							local bK = _iw("Frame")
							bK.Name = "BoxOutline"
							bK.BackgroundTransparency = 1
							bK.Position = _un(0, -1, 0, -1)
							bK.Size = _un(1, 2, 1, 2)
							bK.ZIndex = 3
							bK.Visible = _F
							bK.Parent = bA
							local bL = _iw("UIStroke")
							bL.Color = _cr(0, 0, 0)
							bL.Thickness = 2.2
							bL.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
							bL.Parent = bK
							local bM = _iw("Frame")
							bM.Name = "BoxInline"
							bM.BackgroundTransparency = 1
							bM.Size = _un(1, 0, 1, 0)
							bM.ZIndex = 4
							bM.Visible = _F
							bM.Parent = bA
							local bN = _iw("UIStroke")
							bN.Color = _cr(255, 255, 255)
							bN.Thickness = 1
							bN.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
							bN.Parent = bM
							local bO = _iw("UIGradient")
							bO.Rotation = 90
							bO.Parent = bN
							local bP = _iw("Frame")
							bP.Name = "CornerHolder"
							bP.BackgroundTransparency = 1
							bP.Size = _un(1, 0, 1, 0)
							bP.ZIndex = 4
							bP.Visible = _F
							bP.Parent = bA
							local bQ = {
								Line1 = bx("Line_1", bP),
								Line2 = bx("Line_2", bP),
								Line3 = bx("Line_3", bP),
								Line4 = bx("Line_4", bP),
								Line5 = bx("Line_5", bP),
								Line6 = bx("Line_6", bP),
								Line7 = bx("Line_7", bP),
								Line8 = bx("Line_8", bP),
							}
							local bR = _iw("Frame")
							bR.Name = "HealthBarOutline"
							bR.BackgroundColor3 = _cr(0, 0, 0)
							bR.BorderSizePixel = 0
							bR.Size = _un(0, 4, 1, 2)
							bR.Position = _un(0, 0, 0, -1)
							bR.ZIndex = 4
							bR.Visible = _F
							bR.Parent = bE
							local bS = _iw("Frame")
							bS.Name = "HealthBar"
							bS.BorderSizePixel = 0
							bS.AnchorPoint = _v2(0, 1)
							bS.Position = _un(0, 1, 1, -1)
							bS.Size = _un(0, 2, 1, -2)
							bS.BackgroundColor3 = _cr(80, 255, 110)
							bS.ZIndex = 5
							bS.Parent = bR
							local bT = _iw("UIGradient")
							bT.Rotation = 90
							bT.Color = ColorSequence.new({
								ColorSequenceKeypoint.new(0, _cr(80, 255, 120)),
								ColorSequenceKeypoint.new(0.5, _cr(245, 220, 65)),
								ColorSequenceKeypoint.new(1, _cr(235, 55, 55)),
							})
							bT.Parent = bS
							local bU = bw("HealthBarText", bR, 6)
							bU.Size = _un(0, 38, 0, 12)
							bU.Position = _un(0, -40, 0, 0)
							bU.TextXAlignment = Enum.TextXAlignment.Right
							bU.TextSize = 11
							local bV = _iw("Frame")
							bV.Name = "ArmorBarOutline"
							bV.BackgroundColor3 = _cr(0, 0, 0)
							bV.BorderSizePixel = 0
							bV.Size = _un(0, 4, 1, 2)
							bV.Position = _un(0, 0, 0, -1)
							bV.ZIndex = 4
							bV.Visible = _F
							bV.Parent = bF
							local bW = _iw("Frame")
							bW.Name = "ArmorBar"
							bW.BorderSizePixel = 0
							bW.AnchorPoint = _v2(0, 1)
							bW.Position = _un(0, 1, 1, -1)
							bW.Size = _un(0, 2, 1, -2)
							bW.BackgroundColor3 = _cr(95, 185, 255)
							bW.ZIndex = 5
							bW.Parent = bV
							local bX = bw("ArmorBarText", bV, 6)
							bX.Size = _un(0, 38, 0, 12)
							bX.Position = _un(1, 3, 0, 0)
							bX.TextXAlignment = Enum.TextXAlignment.Left
							bX.TextSize = 11
							local bY = bw("DisplayName", bB, 6)
							bY.Size = _un(1, 40, 0, 15)
							bY.Position = _un(0.5, 0, 0, 0)
							bY.AnchorPoint = _v2(0.5, 0)
							local bZ = bw("Weapon", bC, 6)
							bZ.LayoutOrder = 1
							bZ.TextColor3 = _cr(220, 232, 255)
							local b0 = bw("Distance", bC, 6)
							b0.LayoutOrder = 2
							b0.TextColor3 = _cr(195, 205, 220)
							local b1 = _iw("Highlight")
							b1.Name = "KatalystHubPlayerChams"
							b1.Enabled = _F
							b1.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
							b1.FillTransparency = 0.55
							b1.OutlineTransparency = 0.1
							b1.Parent = bz
							local b2 = bi.safeDrawingNew("Line")
							if b2 then
								b2.Visible = _F
								b2.Thickness = _tn(be("TracerThick", 1.5)) or 1.5
								b2.Transparency = 1
							end
							local b3 = {}
							for b4 = 1, 12 do
								local b5 = bi.safeDrawingNew("Line")
								if b5 then
									b5.Visible = _F
									b5.Thickness = 1.4
									b5.Transparency = 1
									b3[b4] = b5
								end
							end
							local b4 = {
								Player = by,
								Holder = bA,
								TopHolder = bB,
								BottomHolder = bC,
								LeftHolder = bE,
								RightHolder = bF,
								BoxGlow = bG,
								BoxGlowGradient = bH,
								BoxFill = bI,
								BoxFillGradient = bJ,
								BoxOutline = bK,
								BoxOutlineStroke = bL,
								BoxInline = bM,
								BoxInlineStroke = bN,
								BoxInlineGradient = bO,
								CornerHolder = bP,
								Corners = bQ,
								HealthOutline = bR,
								HealthBar = bS,
								HealthGradient = bT,
								HealthText = bU,
								ArmorOutline = bV,
								ArmorBar = bW,
								ArmorText = bX,
								NameLabel = bY,
								WeaponLabel = bZ,
								DistLabel = b0,
								Highlight = b1,
								Tracer = b2,
								Box3DLines = b3,
								Cfg = {
									FontChoice = nil,
									FontSize = nil,
									LastTextColor = nil,
									LastNameText = nil,
									LastWeaponText = nil,
									LastDistText = nil,
									LastHealthText = nil,
									LastArmorText = nil,
								},
							}
							bo[by] = b4
							aW.PlayerESPObjects[by] = b4
							return b4
						end
						function bj.hideEntry(by)
							if not by then
								return
							end
							if by.Holder and by.Holder.Visible then
								by.Holder.Visible = _F
							end
							if by.Highlight and by.Highlight.Enabled then
								by.Highlight.Enabled = _F
								by.Highlight.Adornee = nil
							end
							if by.Tracer and by.Tracer.Visible then
								by.Tracer.Visible = _F
							end
							if by.Box3DLines then
								for i = 1, #by.Box3DLines do
									local bz = by.Box3DLines[i]
									if bz and bz.Visible then
										bz.Visible = _F
									end
								end
							end
						end
						function bj.calculateBoundingBox(by, bz)
							if _tf(by) ~= "Instance" or not bz then
								return _F
							end
							local bA = bi.getRoot(by)
							if not bA then
								return _F
							end
							local bB, cf, bC = _pc(function()
								return by:GetBoundingBox()
							end)
							if not bB or not cf or not bC then
								cf = bA.CFrame
								bC = _vn(4, 5.8, 2.5)
							end
							local hx = _mc(bC.X * 0.5, 1.4, 6)
							local hy = _mc(bC.Y * 0.5, 2.2, 7.5)
							local hz = _mc(bC.Z * 0.5, 1.2, 5)
							local bD, bE = math.huge, math.huge
							local bF, bG = -math.huge, -math.huge
							local bH = _F
							local bI = {}
							for i = 1, 8 do
								local ox = ((i == 1 or i == 4 or i == 5 or i == 8) and -hx or hx)
								local oy = (i <= 4 and hy or -hy)
								local oz = ((i == 1 or i == 2 or i == 5 or i == 6) and -hz or hz)
								local bJ = (cf * _cf(ox, oy, oz)).Position
								local bK, bL = bz:WorldToViewportPoint(bJ)
								bI[i] = { Pos = _v2(bK.X, bK.Y), Z = bK.Z, OnScreen = bL }
								if bK.Z > 0 then
									if bL then
										bH = _T
									end
									if bK.X < bD then
										bD = bK.X
									end
									if bK.Y < bE then
										bE = bK.Y
									end
									if bK.X > bF then
										bF = bK.X
									end
									if bK.Y > bG then
										bG = bK.Y
									end
								end
							end
							if not bH or bD == math.huge or bF <= bD or bG <= bE then
								return _F
							end
							local bJ = _mx(8, bF - bD)
							local bK = _mx(12, bG - bE)
							local cx = bD + bJ * 0.5
							local cy = bE + bK * 0.5
							return _T, bD, bE, bJ, bK, cx, cy, bI, bA.Position
						end
						function bj.updateCornerBox(by, bz, bA, bB)
							local c = by.Corners
							local bC = _mx(4, _mf(bz * 0.25))
							local bD = _mx(4, _mf(bA * 0.25))
							local bE = 1
							local bF = {
								{ c.Line1, _un(0, 0, 0, 0), _un(0, bC, 0, bE) },
								{ c.Line2, _un(0, 0, 0, 0), _un(0, bE, 0, bD) },
								{ c.Line3, _un(1, -bC, 0, 0), _un(0, bC, 0, bE) },
								{ c.Line4, _un(1, -bE, 0, 0), _un(0, bE, 0, bD) },
								{ c.Line5, _un(0, 0, 1, -bE), _un(0, bC, 0, bE) },
								{ c.Line6, _un(0, 0, 1, -bD), _un(0, bE, 0, bD) },
								{ c.Line7, _un(1, -bC, 1, -bE), _un(0, bC, 0, bE) },
								{ c.Line8, _un(1, -bE, 1, -bD), _un(0, bE, 0, bD) },
							}
							for i = 1, #bF do
								local bG = bF[i]
								local bH = bG[1]
								bH.Position = bG[2]
								bH.Size = bG[3]
								bH.BackgroundColor3 = bB
								bH.Visible = _T
							end
						end
						function bj.updateBox3D(by, bz, bA)
							local bB = by.Box3DLines
							if not bB then
								return
							end
							for bC = 1, #bt do
								local bD = bB[bC]
								if bD then
									local bE = bt[bC]
									local a = bz[bE[1]]
									local b = bz[bE[2]]
									if a and b and a.Z > 0 and b.Z > 0 then
										bD.From = a.Pos
										bD.To = b.Pos
										bD.Color = bA
										bD.Visible = _T
									else
										bD.Visible = _F
									end
								end
							end
						end
						function bj.hideBox3D(by)
							local bz = by.Box3DLines
							if not bz then
								return
							end
							for bA = 1, #bz do
								if bz[bA] and bz[bA].Visible then
									bz[bA].Visible = _F
								end
							end
						end
						function bj.getArmorValues(by, bz)
							if _tf(bz) ~= "Instance" then
								return 0, 0
							end
							local bA = bz:GetAttribute("Armor")
								or bz:GetAttribute("Shield")
								or bz:GetAttribute("Stamina")
							local bB = bz:GetAttribute("MaxArmor")
								or bz:GetAttribute("MaxShield")
								or bz:GetAttribute("MaxStamina")
								or 100
							if type(bA) == "number" then
								return _mx(0, bA), _mx(1, _tn(bB) or 100)
							end
							local ls = by and by:FindFirstChild("leaderstats")
							if ls then
								local bC = ls:FindFirstChild("Armor") or ls:FindFirstChild("Bounty")
								if bC and bC:IsA("NumberValue") or (bC and bC:IsA("IntValue")) then
									return _mx(0, bC.Value), _mx(100, bC.Value)
								end
							end
							return 0, 100
						end
						function bj.getEquippedToolName(by)
							if _tf(by) ~= "Instance" then
								return nil
							end
							local bz = by:GetChildren()
							for i = 1, #bz do
								local bA = bz[i]
								if bA:IsA("Tool") then
									return bA.Name
								end
							end
							local bA = by:GetAttribute("Equipped") or by:GetAttribute("Weapon")
							if type(bA) == "string" and bA ~= "" then
								return bA
							end
							return nil
						end
						function bj.isAllowedByFilter(by, bz, bA)
							if not by then
								return _F
							end
							local bB = be("ShowLocalESP", _F) == _T
							if by == bd and not bB then
								return _F
							end
							local bC = _tn(be("ESPDist", 1500)) or 1500
							if bz > bC and by ~= bd then
								return _F
							end
							local bD = be("ESPWhitelist", "")
							if type(bD) == "string" and bD ~= "" then
								if type(aW.parseWhitelist) == "function" then
									aW.parseWhitelist(bD)
								end
								local bE = aW.WhitelistMap or {}
								if bE[_slw(by.Name)] or bE[_slw(by.DisplayName)] then
									return _F
								end
							end
							local bE = be("ESPTargetOnly", _F) == _T
							if bE then
								local bF = _ts(be("ESPTargetPlayer", "None"))
								if bF ~= "None" and bF ~= "" then
									local bG = (by.Name == bF)
										or (by.DisplayName == bF)
										or (_sfi(bF, "(@" .. by.Name .. ")", 1, _T) ~= nil)
									if not bG then
										return _F
									end
								end
							end
							local bF = be("ESPNearestOnly", _F) == _T
							if bF and bA and by ~= bA then
								return _F
							end
							return _T
						end
						function bj.computeNearestPlayer(by)
							local bz = a0:GetPlayers()
							local bA = nil
							local bB = math.huge
							local bC = be("ESPWhitelist", "")
							local bD = aW.WhitelistMap or {}
							if type(bC) == "string" and bC ~= "" and type(aW.parseWhitelist) == "function" then
								aW.parseWhitelist(bC)
							end
							for i = 1, #bz do
								local bE = bz[i]
								if bE ~= bd then
									local bF = bD[_slw(bE.Name)] or bD[_slw(bE.DisplayName)]
									if not bF then
										local bG = bi.getCharacter(bE)
										local bH = bi.isPlayerAlive(bG)
										if bH then
											local bI = bi.getRoot(bG)
											if bI then
												local d = (bI.Position - by).Magnitude
												if d < bB then
													bB = d
													bA = bE
												end
											end
										end
									end
								end
							end
							bs = bA
							return bA
						end
						function bj.updatePlayerEntry(by, bz, bA, bB, bC)
							local bD = by.Player
							local bE = bi.getCharacter(bD)
							if not bE then
								bj.hideEntry(by)
								return
							end
							local bF, hp, bG = bi.isPlayerAlive(bE)
							local bH = be("ESPHighlightDead", _F) == _T
							if not bF and not bH then
								bj.hideEntry(by)
								return
							end
							local bI = bi.getRoot(bE)
							if not bI then
								bj.hideEntry(by)
								return
							end
							local bJ = (bI.Position - bA).Magnitude
							if not bj.isAllowedByFilter(bD, bJ, bB) then
								bj.hideEntry(by)
								return
							end
							local bK, x, y, w, h, cx, bL, bM = bj.calculateBoundingBox(bE, bz)
							if not bK then
								bj.hideEntry(by)
								return
							end
							local bN = be("ESPRainbow", _F) == _T
							local bO = be("PlayerESPColor", _cr(255, 80, 80))
							if _tf(bO) ~= "Color3" then
								bO = _cr(255, 80, 80)
							end
							if bN then
								bO = bi.getRainbowColor(0.22, 0)
							end
							local bP = be("BoxTopColor", bO)
							local bQ = be("BoxBotColor", bO)
							if _tf(bP) ~= "Color3" then
								bP = bO
							end
							if _tf(bQ) ~= "Color3" then
								bQ = bO
							end
							if bN then
								bP = bi.getRainbowColor(0.22, 0)
								bQ = bi.getRainbowColor(0.22, 0.25)
							end
							local bR = ColorSequence.new({
								ColorSequenceKeypoint.new(0, bP),
								ColorSequenceKeypoint.new(1, bQ),
							})
							by.Holder.Position = _uo(_mf(x), _mf(y))
							by.Holder.Size = _uo(_mf(w), _mf(h))
							by.Holder.Visible = _T
							local bS = be("ESPBoxes", _T) == _T
							local bT = _ts(be("BoxType", "2D"))
							if bS then
								if bT == "3D" then
									by.BoxOutline.Visible = _F
									by.BoxInline.Visible = _F
									by.CornerHolder.Visible = _F
									bj.updateBox3D(by, bM, bP)
								elseif bT == "Corner" then
									by.BoxOutline.Visible = _F
									by.BoxInline.Visible = _F
									by.CornerHolder.Visible = _T
									bj.hideBox3D(by)
									bj.updateCornerBox(by, w, h, bP)
								else
									by.BoxOutline.Visible = _T
									by.BoxInline.Visible = _T
									by.BoxInlineGradient.Color = bR
									by.CornerHolder.Visible = _F
									bj.hideBox3D(by)
								end
							else
								by.BoxOutline.Visible = _F
								by.BoxInline.Visible = _F
								by.CornerHolder.Visible = _F
								bj.hideBox3D(by)
							end
							local bU = be("ESPGlow", _F) == _T
							if bU then
								by.BoxGlow.Visible = _T
								by.BoxGlowGradient.Color = bR
								local t1 = _mc(_tn(be("GlowT1", 0.25)) or 0.25, 0, 1)
								local t2 = _mc(_tn(be("GlowT2", 0.7)) or 0.7, 0, 1)
								by.BoxGlow.ImageTransparency = (t1 + t2) * 0.5
							else
								by.BoxGlow.Visible = _F
							end
							local bV = be("ESPBoxFill", _F) == _T
							if bV then
								by.BoxFill.Visible = _T
								by.BoxFillGradient.Color = bR
								by.BoxFill.BackgroundTransparency = _mc(_tn(be("BoxFillTrans", 0.85)) or 0.85, 0, 1)
							else
								by.BoxFill.Visible = _F
							end
							local bW = be("ESPChams", _F) == _T
							if bW then
								local bX = be("ChamsColor", bO)
								if _tf(bX) ~= "Color3" or bN then
									bX = bO
								end
								by.Highlight.Adornee = bE
								by.Highlight.FillColor = bX
								by.Highlight.OutlineColor = _cn(1, 1, 1)
								by.Highlight.FillTransparency = _mc(_tn(be("ChamsFillT", 0.55)) or 0.55, 0, 1)
								by.Highlight.OutlineTransparency = _mc(_tn(be("ChamsOutlineT", 0.1)) or 0.1, 0, 1)
								by.Highlight.Enabled = _T
							elseif by.Highlight.Enabled then
								by.Highlight.Enabled = _F
								by.Highlight.Adornee = nil
							end
							local bX = _ts(be("EspFont", "RobotoMono"))
							local bY = _mc(_tn(be("ESPFontSize", 13)) or 13, 8, 28)
							if by.Cfg.FontChoice ~= bX or by.Cfg.FontSize ~= bY then
								local bZ = bi.resolveFontFace(bX)
								by.NameLabel.FontFace = bZ
								by.WeaponLabel.FontFace = bZ
								by.DistLabel.FontFace = bZ
								by.HealthText.FontFace = bZ
								by.ArmorText.FontFace = bZ
								by.NameLabel.TextSize = bY
								by.WeaponLabel.TextSize = _mx(9, bY - 1)
								by.DistLabel.TextSize = _mx(9, bY - 1)
								by.Cfg.FontChoice = bX
								by.Cfg.FontSize = bY
							end
							local bZ = be("ESPShowName", _T) == _T
							if bZ then
								local b0 = bD.DisplayName ~= bD.Name and (bD.DisplayName .. " (@" .. bD.Name .. ")")
									or bD.Name
								if by.Cfg.LastNameText ~= b0 then
									by.NameLabel.Text = b0
									by.Cfg.LastNameText = b0
								end
								by.NameLabel.TextColor3 = _cr(255, 255, 255)
								by.NameLabel.Visible = _T
							else
								by.NameLabel.Visible = _F
							end
							local b0 = be("ESPShowHP", _T) == _T
							if b0 then
								local b1 = _mc(hp / bG, 0, 1)
								by.HealthOutline.Visible = _T
								by.HealthBar.Size = _un(0, 2, b1, -2)
								by.HealthBar.BackgroundColor3 = bi.getHealthColor(b1)
								local b2 = be("ESPShowHPText", _T) == _T
								if b2 and b1 < 0.995 then
									local b3 = _ts(_mf(hp + 0.5))
									if by.Cfg.LastHealthText ~= b3 then
										by.HealthText.Text = b3
										by.Cfg.LastHealthText = b3
									end
									by.HealthText.Position = _un(0, -40, 1 - b1, -6)
									by.HealthText.Visible = _T
								else
									by.HealthText.Visible = _F
								end
							else
								by.HealthOutline.Visible = _F
								by.HealthText.Visible = _F
							end
							local b1 = be("ESPShowArmor", _F) == _T
							if b1 then
								local b2, b3 = bj.getArmorValues(bD, bE)
								if b2 > 0 then
									local b4 = _mc(b2 / b3, 0, 1)
									by.ArmorOutline.Visible = _T
									by.ArmorBar.Size = _un(0, 2, b4, -2)
									local b5 = _ts(_mf(b2 + 0.5))
									if by.Cfg.LastArmorText ~= b5 then
										by.ArmorText.Text = b5
										by.Cfg.LastArmorText = b5
									end
									by.ArmorText.Position = _un(1, 3, 1 - b4, -6)
									by.ArmorText.Visible = _T
								else
									by.ArmorOutline.Visible = _F
									by.ArmorText.Visible = _F
								end
							else
								by.ArmorOutline.Visible = _F
								by.ArmorText.Visible = _F
							end
							local b2 = be("ESPShowWeapon", _T) == _T
							if b2 then
								local b3 = bj.getEquippedToolName(bE)
								if b3 and b3 ~= "" then
									if by.Cfg.LastWeaponText ~= b3 then
										by.WeaponLabel.Text = "[" .. b3 .. "]"
										by.Cfg.LastWeaponText = b3
									end
									by.WeaponLabel.Visible = _T
								else
									by.WeaponLabel.Visible = _F
								end
							else
								by.WeaponLabel.Visible = _F
							end
							local b3 = be("ESPShowDist", _T) == _T
							if b3 then
								local b4 = bi.formatDistance(bJ)
								if by.Cfg.LastDistText ~= b4 then
									by.DistLabel.Text = b4
									by.Cfg.LastDistText = b4
								end
								by.DistLabel.Visible = _T
							else
								by.DistLabel.Visible = _F
							end
							local b4 = be("ESPTracers", _F) == _T
							if by.Tracer then
								if b4 then
									local b5 = _ts(be("TracerOrigin", "Bottom"))
									local b6 = bC.Y
									if b5 == "Center" then
										b6 = bC.Y * 0.5
									elseif b5 == "Top" then
										b6 = 0
									end
									by.Tracer.From = _v2(bC.X * 0.5, b6)
									by.Tracer.To = _v2(cx, y + h)
									by.Tracer.Color = bP
									by.Tracer.Thickness = _mc(_tn(be("TracerThick", 1.5)) or 1.5, 0.5, 5)
									by.Tracer.Visible = _T
								else
									by.Tracer.Visible = _F
								end
							end
						end
						function bj.stepPlayers()
							local by = be("PlayerESPEnabled", _F) == _T
							if not by then
								for _, bz in _pr(bo) do
									bj.hideEntry(bz)
								end
								return
							end
							local bz = bi.getCamera()
							if not bz then
								return
							end
							if aW.Connections and aW.Connections.ESPLoop and type(aW.clearConnection) == "function" then
								aW.clearConnection("ESPLoop")
							end
							local bA = a0:GetPlayers()
							local bB = {}
							for i = 1, #bA do
								local bC = bA[i]
								bB[bC] = _T
								if not bo[bC] then
									bj.createEntry(bC)
								end
							end
							for bC in _pr(bo) do
								if not bB[bC] then
									bj.destroyEntry(bC)
								end
							end
							local bC = bz.CFrame.Position
							local bD = bz.ViewportSize
							local bE = bj.computeNearestPlayer(bC)
							for _, bF in _pr(bo) do
								bj.updatePlayerEntry(bF, bz, bC, bE, bD)
							end
						end
					end
					do
						local bn = {
							Mob = {
								Flag = "MobESPEnabled",
								ColorFlag = "MobESPColor",
								DefaultColor = _cr(255, 130, 75),
								Label = "Mob",
							},
							NPC = {
								Flag = "NPCESPEnabled",
								ColorFlag = "NPCESPColor",
								DefaultColor = _cr(95, 220, 145),
								Label = "NPC",
							},
							Chest = {
								Flag = "ChestESP",
								ColorFlag = "ChestESPColor",
								DefaultColor = _cr(255, 215, 75),
								Label = "Chest",
							},
							Corpse = {
								Flag = "CorpseESP",
								ColorFlag = "CorpseESPColor",
								DefaultColor = _cr(220, 95, 225),
								Label = "Corpse",
							},
							CorpseSpot = {
								Flag = "CorpseSpotESP",
								ColorFlag = "CorpseSpotColor",
								DefaultColor = _cr(165, 120, 255),
								Label = "Corpse Spot",
							},
							Water = {
								Flag = "BWWaterESP",
								ColorFlag = "WaterESPColor",
								DefaultColor = _cr(70, 195, 255),
								Label = "Water / Fishing",
							},
							Bounty = {
								Flag = "BountyESP",
								ColorFlag = "BountyESPColor",
								DefaultColor = _cr(255, 65, 110),
								Label = "Bounty",
							},
							Ore = {
								Flag = "OreESP",
								ColorFlag = "OreESPColor",
								DefaultColor = _cr(130, 235, 255),
								Label = "Ore Node",
							},
							Animal = {
								Flag = "AnimalESP",
								ColorFlag = "AnimalESPColor",
								DefaultColor = _cr(245, 175, 95),
								Label = "Animal",
							},
							Drop = {
								Flag = "DropESP",
								ColorFlag = "DropESPColor",
								DefaultColor = _cr(165, 255, 165),
								Label = "Drop",
							},
						}
						local bo = {}
						local bq = {}
						local br = nil
						bk.Items = bo
						bk.Categories = bn
						local function bs()
							if br and br.Parent then
								return br
							end
							local bt = bi.getHui()
							if not bt then
								return nil
							end
							local bu = bt:FindFirstChild("KatalystHub_WorldESPHighlights")
							if bu then
								br = bu
								return bu
							end
							local bw = _iw("Folder")
							bw.Name = "KatalystHub_WorldESPHighlights"
							_pc(function()
								bw.Parent = bt
							end)
							if not bw.Parent then
								_pc(function()
									bw.Parent = ba
								end)
							end
							br = bw
							return bw
						end
						local function bt(bu)
							if _tf(bu) ~= "Instance" or not bu.Parent then
								return nil, nil
							end
							if bu:IsA("BasePart") then
								return bu.Position, bu
							end
							if bu:IsA("Model") then
								local bw = bu.PrimaryPart
									or bu:FindFirstChild("HumanoidRootPart")
									or bu:FindFirstChild("Torso")
									or bu:FindFirstChild("Head")
									or bu:FindFirstChildWhichIsA("BasePart")
								if bw then
									return bw.Position, bw
								end
								local bx, by = _pc(function()
									return bu:GetPivot()
								end)
								if bx and _tf(by) == "CFrame" then
									return by.Position, bu
								end
							end
							local bw = bu:FindFirstChildWhichIsA("BasePart", _T)
							if bw then
								return bw.Position, bw
							end
							return nil, nil
						end
						local function bu(bw)
							if _tf(bw) ~= "Instance" then
								return _F
							end
							local bx = a0:GetPlayerFromCharacter(bw)
							return bx ~= nil
						end
						local function bw(bx)
							local by = bo[bx]
							if not by then
								return
							end
							bo[bx] = nil
							if aW.WorldESPObjects[bx] == by then
								aW.WorldESPObjects[bx] = nil
							end
							if by.TextDraw then
								bi.safeRemoveDrawing(by.TextDraw)
								by.TextDraw = nil
							end
							if by.SubDraw then
								bi.safeRemoveDrawing(by.SubDraw)
								by.SubDraw = nil
							end
							if by.Highlight then
								_pc(function()
									by.Highlight:Destroy()
								end)
								by.Highlight = nil
							end
							if by.Billboard then
								_pc(function()
									by.Billboard:Destroy()
								end)
								by.Billboard = nil
							end
						end
						function bk.clearCategory(bx)
							local by = {}
							for bz, bA in _pr(bo) do
								if bA.Category == bx then
									_tin(by, bz)
								end
							end
							for i = 1, #by do
								bw(by[i])
							end
						end
						function bk.clearAll()
							local bx = {}
							for by in _pr(bo) do
								_tin(bx, by)
							end
							for i = 1, #bx do
								bw(bx[i])
							end
							if br then
								_pc(function()
									br:Destroy()
								end)
								br = nil
							end
						end
						local function bx(by, bz, bA, bB, bC)
							if _tf(by) ~= "Instance" or not by.Parent then
								return nil
							end
							local bD = bo[by]
							if bD then
								bD.Category = bz
								bD.Title = bA or by.Name
								bD.SubTitle = bB
								bD.Adornee = bC or by
								return bD
							end
							local bE = bi.safeDrawingNew("Text")
							if bE then
								bE.Visible = _F
								bE.Center = _T
								bE.Outline = _T
								bE.Size = _tn(be("WorldESPFontSize", 13)) or 13
								bE.Font = bi.resolveDrawingFontIndex()
							end
							local bF = bi.safeDrawingNew("Text")
							if bF then
								bF.Visible = _F
								bF.Center = _T
								bF.Outline = _T
								bF.Size = _mx(10, (_tn(be("WorldESPFontSize", 13)) or 13) - 1)
								bF.Font = bi.resolveDrawingFontIndex()
							end
							local bG = nil
							local bH = nil
							if not bE then
								local bI = bs()
								if bI then
									local bb = _iw("BillboardGui")
									bb.Name = "KatalystHub_WESP_" .. bz
									bb.AlwaysOnTop = _T
									bb.Size = _uo(180, 36)
									bb.StudsOffset = _vn(0, 2.5, 0)
									bb.Adornee = bC or by
									bb.Enabled = _F
									bb.Parent = bI
									local bJ = _iw("TextLabel")
									bJ.BackgroundTransparency = 1
									bJ.Size = _us(1, 1)
									bJ.FontFace = bi.resolveFontFace()
									bJ.TextSize = _tn(be("WorldESPFontSize", 13)) or 13
									bJ.TextStrokeTransparency = 0.2
									bJ.TextColor3 = _cn(1, 1, 1)
									bJ.Parent = bb
									bG = bb
									bH = bJ
								end
							end
							local bI = {
								Instance = by,
								Adornee = bC or by,
								Category = bz,
								Title = bA or by.Name,
								SubTitle = bB,
								TextDraw = bE,
								SubDraw = bF,
								Billboard = bG,
								BillboardLabel = bH,
								Highlight = nil,
							}
							bo[by] = bI
							aW.WorldESPObjects[by] = bI
							return bI
						end
						local function by(bz)
							if not bz then
								return
							end
							if bz.TextDraw and bz.TextDraw.Visible then
								bz.TextDraw.Visible = _F
							end
							if bz.SubDraw and bz.SubDraw.Visible then
								bz.SubDraw.Visible = _F
							end
							if bz.Billboard and bz.Billboard.Enabled then
								bz.Billboard.Enabled = _F
							end
							if bz.Highlight and bz.Highlight.Enabled then
								bz.Highlight.Enabled = _F
							end
						end
						local function bz(bA)
							local bB = {}
							for i = 1, #bA do
								local bC = bA[i]
								local bD = bc:FindFirstChild(bC)
								if bD then
									_tin(bB, bD)
								end
							end
							return bB
						end
						local function bA()
							local bB = {}
							local bC = bz({ "Entities", "Mobs", "Enemies", "Hostiles" })
							for bD = 1, #bC do
								local bE = bC[bD]:GetChildren()
								for i = 1, #bE do
									local bF = bE[i]
									if (bF:IsA("Model") or bF:IsA("BasePart")) and not bu(bF) then
										local bG = bi.getHumanoid(bF)
										if not bG or bG.Health > 0 then
											local bH, bI = bt(bF)
											if bH then
												bB[bF] = _T
												local bJ = nil
												if bG and be("MobESPShowHP", _T) == _T then
													bJ = _sf(
														"HP: %d/%d",
														_mf(bG.Health + 0.5),
														_mf(_mx(1, bG.MaxHealth) + 0.5)
													)
												end
												bx(bF, "Mob", bF.Name, bJ, bI or bF)
											end
										end
									end
								end
							end
							for bD, bE in _pr(bo) do
								if bE.Category == "Mob" and not bB[bD] then
									bw(bD)
								end
							end
						end
						local function bB()
							local bC = {}
							local bD = bz({ "NPC", "NPCs", "QuestNPCs", "Merchants", "Townsfolk" })
							for bE = 1, #bD do
								local bF = bD[bE]:GetChildren()
								for i = 1, #bF do
									local bG = bF[i]
									if (bG:IsA("Model") or bG:IsA("BasePart")) and not bu(bG) then
										local bH, bI = bt(bG)
										if bH then
											bC[bG] = _T
											local bJ = bG:GetAttribute("Role") or bG:GetAttribute("Title")
											local bK = type(bJ) == "string" and bJ ~= "" and ("<" .. bJ .. ">") or nil
											bx(bG, "NPC", bG.Name, bK, bI or bG)
										end
									end
								end
							end
							for bE, bF in _pr(bo) do
								if bF.Category == "NPC" and not bC[bE] then
									bw(bE)
								end
							end
						end
						local function bC()
							local bD = {}
							local bE = bz({ "Chests", "LootChests", "TreasureChests" })
							for bF = 1, #bE do
								local bG = bE[bF]:GetChildren()
								for i = 1, #bG do
									local bH = bG[i]
									local bI = bH:GetAttribute("Opened") == _T or bH:GetAttribute("Looted") == _T
									if not bI then
										local bJ, bK = bt(bH)
										if bJ then
											bD[bH] = _T
											local bL = bH:GetAttribute("Rarity") or bH:GetAttribute("Tier")
											local bM = type(bL) == "string" and bL ~= "" and ("[" .. bL .. "]") or nil
											bx(bH, "Chest", bH.Name ~= "" and bH.Name or "Chest", bM, bK or bH)
										end
									end
								end
							end
							for bF, bG in _pr(bo) do
								if bG.Category == "Chest" and not bD[bF] then
									bw(bF)
								end
							end
						end
						local function bD()
							local bE = {}
							local bF = bz({ "Corpses", "CorpseParts", "Corpse", "DeadBodies" })
							for bG = 1, #bF do
								local bH = bF[bG]:GetChildren()
								for i = 1, #bH do
									local bI = bH[i]
									local bJ, bK = bt(bI)
									if bJ then
										bE[bI] = _T
										local bL = bI:GetAttribute("Owner") or bI:GetAttribute("PlayerName")
										local bM = type(bL) == "string" and bL ~= "" and ("Corpse: " .. bL) or bI.Name
										bx(bI, "Corpse", bM, nil, bK or bI)
									end
								end
							end
							local bG = bc:GetChildren()
							for i = 1, #bG do
								local bH = bG[i]
								local bI = _slw(bH.Name)
								if _sfi(bI, "corpse", 1, _T) and not _sfi(bI, "spot", 1, _T) then
									if bH:IsA("Model") or bH:IsA("BasePart") then
										local bJ, bK = bt(bH)
										if bJ then
											bE[bH] = _T
											bx(bH, "Corpse", bH.Name, nil, bK or bH)
										end
									end
								end
							end
							for bH, bI in _pr(bo) do
								if bI.Category == "Corpse" and not bE[bH] then
									bw(bH)
								end
							end
						end
						local function bE()
							local bF = {}
							local bG = bz({ "CorpseSpots", "CorpseSpawns", "SpawnSpots" })
							for bH = 1, #bG do
								local bI = bG[bH]:GetChildren()
								for i = 1, #bI do
									local bJ = bI[i]
									local bK, bL = bt(bJ)
									if bK then
										bF[bJ] = _T
										bx(bJ, "CorpseSpot", bJ.Name ~= "" and bJ.Name or "Corpse Spot", nil, bL or bJ)
									end
								end
							end
							local bH = bc:GetChildren()
							for i = 1, #bH do
								local bI = bH[i]
								local bJ = _slw(bI.Name)
								if _sfi(bJ, "corpsespot", 1, _T) or _sfi(bJ, "corpse_spot", 1, _T) then
									local bK, bL = bt(bI)
									if bK then
										bF[bI] = _T
										bx(bI, "CorpseSpot", bI.Name, nil, bL or bI)
									end
								end
							end
							for bI, bJ in _pr(bo) do
								if bJ.Category == "CorpseSpot" and not bF[bI] then
									bw(bI)
								end
							end
						end
						local function bF()
							local bG = {}
							local bH = bz({ "WaterSpots", "FishingSpots", "Water", "Lakes", "Rivers" })
							for bI = 1, #bH do
								local bJ = bH[bI]:GetChildren()
								for i = 1, #bJ do
									local bK = bJ[i]
									local bL, bM = bt(bK)
									if bL then
										bG[bK] = _T
										bx(bK, "Water", bK.Name ~= "" and bK.Name or "Water Spot", nil, bM or bK)
									end
								end
							end
							local bI = bc:FindFirstChild("Map") or bc:FindFirstChild("World")
							if bI then
								local bJ = bI:GetChildren()
								for i = 1, #bJ do
									local bK = bJ[i]
									local bL = _slw(bK.Name)
									if _sfi(bL, "water", 1, _T) or _sfi(bL, "fish", 1, _T) then
										local bM, bN = bt(bK)
										if bM then
											bG[bK] = _T
											bx(bK, "Water", bK.Name, nil, bN or bK)
										end
									end
								end
							end
							for bJ, bK in _pr(bo) do
								if bK.Category == "Water" and not bG[bJ] then
									bw(bJ)
								end
							end
						end
						local function bG()
							local bH = {}
							local bI = bz({ "Bounties", "Wanted", "BountyTargets" })
							for bJ = 1, #bI do
								local bK = bI[bJ]:GetChildren()
								for i = 1, #bK do
									local bL = bK[i]
									local bM, bN = bt(bL)
									if bM then
										bH[bL] = _T
										local bO = bL:GetAttribute("Bounty") or bL:GetAttribute("Reward")
										local bP = bO and ("$" .. _ts(bO)) or nil
										bx(bL, "Bounty", bL.Name, bP, bN or bL)
									end
								end
							end
							local bJ = a0:GetPlayers()
							for i = 1, #bJ do
								local bK = bJ[i]
								if bK ~= bd then
									local bL = bK:GetAttribute("Bounty")
									if not bL then
										local ls = bK:FindFirstChild("leaderstats")
										local bM = ls and ls:FindFirstChild("Bounty")
										if bM and (bM:IsA("IntValue") or bM:IsA("NumberValue")) then
											bL = bM.Value
										end
									end
									if type(bL) == "number" and bL > 0 then
										local bM = bi.getCharacter(bK)
										local bN, bO = bt(bM)
										if bN and bM then
											bH[bM] = _T
											bx(
												bM,
												"Bounty",
												"Bounty: " .. bK.DisplayName,
												"$" .. _ts(_mf(bL)),
												bO or bM
											)
										end
									end
								end
							end
							for bK, bL in _pr(bo) do
								if bL.Category == "Bounty" and not bH[bK] then
									bw(bK)
								end
							end
						end
						local function bH(bI, bJ)
							local bK = {}
							local bL = bz(bJ)
							for bM = 1, #bL do
								local bN = bL[bM]:GetChildren()
								for i = 1, #bN do
									local bO = bN[i]
									local bP, bQ = bt(bO)
									if bP then
										bK[bO] = _T
										local bR = bO.Name
										local bS = nil
										if bI == "Ore" then
											local bT = bO:GetAttribute("Health") or bO:GetAttribute("Remaining")
											if type(bT) == "number" then
												bS = "Yield: " .. _ts(bT)
											end
										elseif bI == "Animal" then
											local bT = bi.getHumanoid(bO)
											if bT then
												if bT.Health <= 0 then
													bK[bO] = nil
												else
													bS = _sf(
														"HP: %d/%d",
														_mf(bT.Health + 0.5),
														_mf(_mx(1, bT.MaxHealth) + 0.5)
													)
												end
											end
										elseif bI == "Drop" then
											local bT = bO:GetAttribute("Quantity") or bO:GetAttribute("Amount")
											if type(bT) == "number" then
												bS = "x" .. _ts(bT)
											end
										end
										if bK[bO] then
											bx(bO, bI, bR, bS, bQ or bO)
										end
									end
								end
							end
							for bM, bN in _pr(bo) do
								if bN.Category == bI and not bK[bM] then
									bw(bM)
								end
							end
						end
						local bI = {
							Mob = bA,
							NPC = bB,
							Chest = bC,
							Corpse = bD,
							CorpseSpot = bE,
							Water = bF,
							Bounty = bG,
							Ore = function()
								bH("Ore", { "Ores", "OreNodes", "Nodes", "Minerals", "Mining" })
							end,
							Animal = function()
								bH("Animal", { "Animals", "Wildlife", "Creatures", "Huntables" })
							end,
							Drop = function()
								bH("Drop", { "Drops", "DroppedItems", "Loot", "Pickups", "Items" })
							end,
						}
						function bk.stepWorld()
							local bJ = bi.getCamera()
							if not bJ then
								return
							end
							local bK = os.clock()
							local bL = 1.0
							local bM = _F
							for bN, bO in _pr(bn) do
								local bP = be(bO.Flag, _F) == _T
								if bP then
									bM = _T
									local bQ = bq[bN] or 0
									if (bK - bQ) >= bL then
										bq[bN] = bK
										local bR = bI[bN]
										if bR then
											_pc(bR)
										end
									end
								else
									if bq[bN] ~= nil then
										bq[bN] = nil
										bk.clearCategory(bN)
									end
								end
							end
							if not bM then
								return
							end
							local bN = bJ.CFrame.Position
							local bO = _tn(be("WorldESPMaxDist", 3500)) or 3500
							local bP = _mc(_tn(be("WorldESPFontSize", 13)) or 13, 8, 26)
							local bQ = bi.resolveDrawingFontIndex()
							local bR = be("ESPRainbow", _F) == _T
							local bS = be("WorldESPChams", _F) == _T
							local bT = be("MobESPShowDist", _T) == _T
							local bU = {}
							for bV, bW in _pr(bo) do
								if _tf(bV) ~= "Instance" or not bV.Parent then
									_tin(bU, bV)
								else
									local bX = bn[bW.Category]
									if not bX or be(bX.Flag, _F) ~= _T then
										by(bW)
									else
										local bY = bt(bW.Adornee or bV)
										if not bY then
											by(bW)
										else
											local bZ = (bY - bN).Magnitude
											if bZ > bO then
												by(bW)
											else
												local b0 = be(bX.ColorFlag, bX.DefaultColor)
												if _tf(b0) ~= "Color3" then
													b0 = bX.DefaultColor
												end
												if bR then
													b0 = bi.getRainbowColor(0.2, 0.4)
												end
												local b1 = bW.Title
												if bT then
													b1 = _sf("%s [%s]", bW.Title, bi.formatDistance(bZ))
												end
												local b2, b3 = bJ:WorldToViewportPoint(bY + _vn(0, 2.2, 0))
												if b3 and b2.Z > 0 then
													if bW.TextDraw then
														bW.TextDraw.Position = _v2(b2.X, b2.Y)
														bW.TextDraw.Text = b1
														bW.TextDraw.Color = b0
														bW.TextDraw.Size = bP
														bW.TextDraw.Font = bQ
														bW.TextDraw.Visible = _T
													elseif bW.Billboard and bW.BillboardLabel then
														bW.BillboardLabel.Text = bW.SubTitle and (b1 .. "\n" .. bW.SubTitle)
															or b1
														bW.BillboardLabel.TextColor3 = b0
														bW.Billboard.Enabled = _T
													end
													if bW.SubDraw then
														if bW.SubTitle and bW.SubTitle ~= "" then
															bW.SubDraw.Position = _v2(b2.X, b2.Y + bP + 1)
															bW.SubDraw.Text = bW.SubTitle
															bW.SubDraw.Color = _cr(230, 235, 245)
															bW.SubDraw.Size = _mx(10, bP - 1)
															bW.SubDraw.Font = bQ
															bW.SubDraw.Visible = _T
														else
															bW.SubDraw.Visible = _F
														end
													end
												else
													if bW.TextDraw then
														bW.TextDraw.Visible = _F
													end
													if bW.SubDraw then
														bW.SubDraw.Visible = _F
													end
													if bW.Billboard then
														bW.Billboard.Enabled = _F
													end
												end
												if bS and (bV:IsA("Model") or bV:IsA("BasePart")) then
													if not bW.Highlight then
														local b4 = bs()
														if b4 then
															local hl = _iw("Highlight")
															hl.Name = "KatalystHub_WCham"
															hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
															hl.FillTransparency = 0.65
															hl.OutlineTransparency = 0.2
															hl.Parent = b4
															bW.Highlight = hl
														end
													end
													if bW.Highlight then
														bW.Highlight.Adornee = bV
														bW.Highlight.FillColor = b0
														bW.Highlight.OutlineColor = b0
														bW.Highlight.Enabled = _T
													end
												elseif bW.Highlight and bW.Highlight.Enabled then
													bW.Highlight.Enabled = _F
												end
											end
										end
									end
								end
							end
							for i = 1, #bU do
								bw(bU[i])
							end
						end
					end
					do
						local bn = {
							Active = _F,
							Position = _vn(0, 0, 0),
							Pitch = 0,
							Yaw = 0,
							Velocity = _vn(0, 0, 0),
							SavedCameraType = nil,
							SavedSubject = nil,
							SavedBehavior = nil,
							ScrollConn = nil,
							ScrollOffset = 0,
						}
						local bo = { Active = _F, CurrentTarget = nil, SavedSubject = nil }
						local bq = {
							Captured = _F,
							Brightness = nil,
							Ambient = nil,
							OutdoorAmbient = nil,
							GlobalShadows = nil,
							ClockTime = nil,
							FogStart = nil,
							FogEnd = nil,
							ExposureCompensation = nil,
						}
						local br = {}
						local bs = nil
						local bt = nil
						local bu = 0
						bl.Freecam = bn
						bl.Spectate = bo
						local function bw()
							if bq.Captured then
								return
							end
							_pc(function()
								bq.Brightness = a5.Brightness
								bq.Ambient = a5.Ambient
								bq.OutdoorAmbient = a5.OutdoorAmbient
								bq.GlobalShadows = a5.GlobalShadows
								bq.ClockTime = a5.ClockTime
								bq.FogStart = a5.FogStart
								bq.FogEnd = a5.FogEnd
								bq.ExposureCompensation = a5.ExposureCompensation
								bq.Captured = _T
							end)
						end
						function bl.restoreLightingDefaults()
							if not bq.Captured then
								return
							end
							_pc(function()
								if bq.Brightness ~= nil then
									a5.Brightness = bq.Brightness
								end
								if bq.Ambient ~= nil then
									a5.Ambient = bq.Ambient
								end
								if bq.OutdoorAmbient ~= nil then
									a5.OutdoorAmbient = bq.OutdoorAmbient
								end
								if bq.GlobalShadows ~= nil then
									a5.GlobalShadows = bq.GlobalShadows
								end
								if bq.ClockTime ~= nil then
									a5.ClockTime = bq.ClockTime
								end
								if bq.FogStart ~= nil then
									a5.FogStart = bq.FogStart
								end
								if bq.FogEnd ~= nil then
									a5.FogEnd = bq.FogEnd
								end
								if bq.ExposureCompensation ~= nil then
									a5.ExposureCompensation = bq.ExposureCompensation
								end
							end)
						end
						local bx = {}
						function bl.restoreAtmospheres()
							for by, bz in _pr(bx) do
								if _tf(by) == "Instance" and by.Parent then
									_pc(function()
										if bz.Density ~= nil then
											by.Density = bz.Density
										end
										if bz.Offset ~= nil then
											by.Offset = bz.Offset
										end
										if bz.Haze ~= nil then
											by.Haze = bz.Haze
										end
										if bz.Glare ~= nil then
											by.Glare = bz.Glare
										end
									end)
								end
								bx[by] = nil
							end
						end
						local function by(bz)
							if not bz then
								bl.restoreAtmospheres()
								return
							end
							local bA = a5:GetChildren()
							for i = 1, #bA do
								local bB = bA[i]
								if bB:IsA("Atmosphere") then
									if not bx[bB] then
										local bC = aW.SavedAtmospheres and aW.SavedAtmospheres[bB]
										bx[bB] = {
											Density = type(bC) == "number" and bC or bB.Density,
											Offset = bB.Offset,
											Haze = bB.Haze,
											Glare = bB.Glare,
										}
									end
									_pc(function()
										bB.Density = 0
										bB.Offset = 0
										bB.Haze = 0
										bB.Glare = 0
									end)
								end
							end
						end
						function bl.restoreRainEffects()
							for bz, bA in _pr(br) do
								if _tf(bz) == "Instance" and bz.Parent and bA then
									_pc(function()
										bz[bA.Prop] = bA.Value
									end)
								end
								br[bz] = nil
							end
						end
						local function bz(bA)
							if _tf(bA) ~= "Instance" then
								return
							end
							local bB = bA:GetDescendants()
							for i = 1, #bB do
								local bC = bB[i]
								local bD = _slw(bC.Name)
								local bE = _sfi(bD, "rain", 1, _T) ~= nil
									or _sfi(bD, "drizzle", 1, _T) ~= nil
									or _sfi(bD, "mist", 1, _T) ~= nil
								if bE then
									if bC:IsA("ParticleEmitter") or bC:IsA("Beam") or bC:IsA("Trail") then
										if not br[bC] then
											br[bC] = { Prop = "Enabled", Value = bC.Enabled }
										end
										bC.Enabled = _F
									elseif bC:IsA("Sound") then
										if not br[bC] then
											br[bC] = { Prop = "Volume", Value = bC.Volume }
										end
										bC.Volume = 0
									elseif bC:IsA("BasePart") and _sfi(bD, "rainmist", 1, _T) then
										if not br[bC] then
											br[bC] = { Prop = "Transparency", Value = bC.Transparency }
										end
										bC.Transparency = 1
									end
								end
							end
						end
						local bA = 0
						function bl.stepLightingAndWeather()
							local bB = be("NoFog", _F) == _T
							local bC = be("NoAtmosphere", _F) == _T
							local bD = be("FullBright", _F) == _T
							local bE = be("NoShadows", _F) == _T
							local bF = be("TimeLock", _F) == _T
							local bG = be("BWDeleteRain", _F) == _T
							if bB or bD or bE or bF then
								bw()
							end
							if bq.Captured then
								_pc(function()
									if bB then
										a5.FogStart = 1000000
										a5.FogEnd = 1000000
									elseif bq.FogEnd ~= nil then
										a5.FogStart = bq.FogStart
										a5.FogEnd = bq.FogEnd
									end
									if bD then
										local bH = _tn(be("FullBrightBrightness", 2)) or 2
										a5.Brightness = bH
										a5.Ambient = _cr(185, 185, 185)
										a5.OutdoorAmbient = _cr(185, 185, 185)
									elseif bq.Brightness ~= nil then
										a5.Brightness = bq.Brightness
										a5.Ambient = bq.Ambient
										a5.OutdoorAmbient = bq.OutdoorAmbient
									end
									if bE then
										a5.GlobalShadows = _F
									elseif bq.GlobalShadows ~= nil then
										a5.GlobalShadows = bq.GlobalShadows
									end
									if bF then
										local bH = _mc(_tn(be("ClockTime", 14)) or 14, 0, 24)
										a5.ClockTime = bH
									end
								end)
							end
							by(bC)
							if bG then
								local bH = os.clock()
								if (bH - bA) >= 1.5 then
									bA = bH
									bz(bc)
									bz(bi.getCamera())
								end
							elseif next(br) ~= nil then
								bl.restoreRainEffects()
							end
						end
						local function bB()
							if not bn.Active then
								return
							end
							bn.Active = _F
							bn.Velocity = _vn(0, 0, 0)
							if bn.ScrollConn then
								_pc(function()
									bn.ScrollConn:Disconnect()
								end)
								bn.ScrollConn = nil
							end
							local bC = bi.getCamera()
							if bC then
								_pc(function()
									bC.CameraType = bn.SavedCameraType or Enum.CameraType.Custom
									if bn.SavedSubject and bn.SavedSubject.Parent then
										bC.CameraSubject = bn.SavedSubject
									else
										local bD = bi.getHumanoid(bi.getCharacter(bd))
										if bD then
											bC.CameraSubject = bD
										end
									end
								end)
							end
							_pc(function()
								if bn.SavedBehavior then
									a4.MouseBehavior = bn.SavedBehavior
								else
									a4.MouseBehavior = Enum.MouseBehavior.Default
								end
							end)
						end
						local function bC()
							if bn.Active then
								return
							end
							local bD = bi.getCamera()
							if not bD then
								return
							end
							bn.SavedCameraType = bD.CameraType
							bn.SavedSubject = bD.CameraSubject
							bn.SavedBehavior = a4.MouseBehavior
							bn.Position = bD.CFrame.Position
							local rx, ry = bD.CFrame:ToOrientation()
							bn.Pitch = rx
							bn.Yaw = ry
							bn.Velocity = _vn(0, 0, 0)
							bn.ScrollOffset = 0
							bn.Active = _T
							bn.ScrollConn = a4.InputChanged:Connect(function(bE)
								if not bn.Active then
									return
								end
								if bE.UserInputType == Enum.UserInputType.MouseWheel then
									bn.ScrollOffset = _mc(bn.ScrollOffset + (bE.Position.Z * 6), -30, 120)
								end
							end)
						end
						function bl.stopFreecam()
							bB()
						end
						local function bD(dt)
							local bE = be("Freecam", _F) == _T
							if not bE then
								if bn.Active then
									bB()
								end
								return
							end
							if not bn.Active then
								bC()
								if not bn.Active then
									return
								end
							end
							local bF = bi.getCamera()
							if not bF then
								return
							end
							local bG = (_tn(be("FreeCamSens", 0.35)) or 0.35) * 0.008
							local bH = _mx(5, (_tn(be("FreeCamSpeed", 48)) or 48) + bn.ScrollOffset)
							local bI = a4:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
							if bI then
								a4.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition
								local bJ = a4:GetMouseDelta()
								bn.Yaw = bn.Yaw - (bJ.X * bG)
								bn.Pitch = _mc(bn.Pitch - (bJ.Y * bG), -_mr(89), _mr(89))
							elseif a4.MouseBehavior == Enum.MouseBehavior.LockCurrentPosition then
								a4.MouseBehavior = Enum.MouseBehavior.Default
							end
							local bJ = _CF.fromOrientation(bn.Pitch, bn.Yaw, 0)
							local bK = _vn(0, 0, 0)
							if a4:GetFocusedTextBox() == nil then
								if a4:IsKeyDown(Enum.KeyCode.W) then
									bK = bK + bJ.LookVector
								end
								if a4:IsKeyDown(Enum.KeyCode.S) then
									bK = bK - bJ.LookVector
								end
								if a4:IsKeyDown(Enum.KeyCode.D) then
									bK = bK + bJ.RightVector
								end
								if a4:IsKeyDown(Enum.KeyCode.A) then
									bK = bK - bJ.RightVector
								end
								if a4:IsKeyDown(Enum.KeyCode.E) or a4:IsKeyDown(Enum.KeyCode.Space) then
									bK = bK + _vn(0, 1, 0)
								end
								if a4:IsKeyDown(Enum.KeyCode.Q) or a4:IsKeyDown(Enum.KeyCode.LeftControl) then
									bK = bK - _vn(0, 1, 0)
								end
								if a4:IsKeyDown(Enum.KeyCode.LeftShift) then
									bH = bH * 2.5
								elseif a4:IsKeyDown(Enum.KeyCode.LeftAlt) then
									bH = bH * 0.35
								end
							end
							local bL = bK.Magnitude > 0.001 and (bK.Unit * bH) or _vn(0, 0, 0)
							local bM = _mc((dt or 0.016) * 14, 0, 1)
							bn.Velocity = bn.Velocity:Lerp(bL, bM)
							bn.Position = bn.Position + (bn.Velocity * (dt or 0.016))
							bF.CameraType = Enum.CameraType.Scriptable
							bF.CFrame = _cf(bn.Position) * bJ
						end
						function bl.resolvePlayerByLabel(bE)
							local bF = _ts(bE or "")
							if bF == "" or bF == "None" then
								return nil
							end
							local bG = a0:GetPlayers()
							for i = 1, #bG do
								local bH = bG[i]
								if bH ~= bd then
									if bH.Name == bF or bH.DisplayName == bF then
										return bH
									end
									if _sfi(bF, "(@" .. bH.Name .. ")", 1, _T) then
										return bH
									end
								end
							end
							return nil
						end
						function bl.buildSpectatePlayerList()
							local bE = { "None" }
							local bF = a0:GetPlayers()
							for i = 1, #bF do
								local bG = bF[i]
								if bG ~= bd then
									if bG.DisplayName ~= bG.Name then
										_tin(bE, bG.DisplayName .. " (@" .. bG.Name .. ")")
									else
										_tin(bE, bG.Name)
									end
								end
							end
							return bE
						end
						function bl.refreshSpectateDropdown()
							local bE = bi.getControl("SpectatePlayers")
							if bE and type(bE.SetValues) == "function" then
								_pc(function()
									bE:SetValues(bl.buildSpectatePlayerList())
								end)
							end
						end
						function bl.stopSpectate()
							if not bo.Active then
								return
							end
							bo.Active = _F
							bo.CurrentTarget = nil
							local bE = bi.getCamera()
							if bE then
								local bF = bi.getHumanoid(bi.getCharacter(bd))
								if bF then
									_pc(function()
										bE.CameraSubject = bF
									end)
								elseif bo.SavedSubject and bo.SavedSubject.Parent then
									_pc(function()
										bE.CameraSubject = bo.SavedSubject
									end)
								end
							end
							local bF = bi.getControl("SpectateEnabled")
							if bF and type(bF.SetValue) == "function" and bF.Value == _T then
								_pc(function()
									bF:SetValue(_F)
								end)
							end
						end
						local function bE()
							local bF = os.clock()
							if (bF - bu) >= 3.0 then
								bu = bF
								bl.refreshSpectateDropdown()
							end
							local bG = be("SpectateEnabled", _F) == _T
							if not bG or bn.Active then
								if bo.Active and not bG then
									bl.stopSpectate()
								end
								return
							end
							local bH = bi.getCamera()
							if not bH then
								return
							end
							local bI = be("SpectatePlayers", "None")
							local bJ = bl.resolvePlayerByLabel(bI)
							if not bJ or not bJ.Parent then
								if bo.Active then
									bl.stopSpectate()
								end
								return
							end
							local bK = bi.getCharacter(bJ)
							local bL = bi.getHumanoid(bK)
							local bM = bi.getRoot(bK)
							local bN = bL or bM
							if bN then
								if not bo.Active then
									bo.SavedSubject = bH.CameraSubject
									bo.Active = _T
								end
								bo.CurrentTarget = bJ
								if bH.CameraSubject ~= bN then
									bH.CameraSubject = bN
								end
							end
						end
						local bF = nil
						local bG = _T
						function bl.stepCameraAndPerf(dt)
							local bH = bi.getCamera()
							if bH then
								local bI = be("FOVChanger", _F) == _T
								if bI then
									if bs == nil then
										bs = bH.FieldOfView
									end
									local bJ = _mc(_tn(be("FOVValue", 70)) or 70, 20, 120)
									if _ma(bH.FieldOfView - bJ) > 0.05 then
										bH.FieldOfView = bJ
									end
								elseif bs ~= nil then
									_pc(function()
										bH.FieldOfView = bs
									end)
									bs = nil
								end
							end
							if bd then
								local bI = be("CameraMaxZoomEnabled", _F) == _T
								if bI then
									if bt == nil then
										bt = bd.CameraMaxZoomDistance
									end
									local bJ = _mc(_tn(be("CameraMaxZoom", 250)) or 250, 10, 5000)
									if bd.CameraMaxZoomDistance ~= bJ then
										bd.CameraMaxZoomDistance = bJ
									end
								elseif bt ~= nil then
									_pc(function()
										bd.CameraMaxZoomDistance = bt
									end)
									bt = nil
								end
							end
							if be("DisableScreenShake", _F) == _T then
								local bI = bi.getHumanoid(bi.getCharacter(bd))
								if bI and bI.CameraOffset and bI.CameraOffset.Magnitude > 0.001 then
									bI.CameraOffset = _vn(0, 0, 0)
								end
							end
							if type(setfpscap) == "function" then
								local bI = be("FPSCapEnabled", _F) == _T
								if bI then
									local bJ = _mc(_mf(_tn(be("FPSCap", 144)) or 144), 15, 1000)
									if bF ~= bJ then
										bF = bJ
										_pc(setfpscap, bJ)
									end
								elseif bF ~= nil then
									bF = nil
									_pc(setfpscap, 0)
								end
							end
							if type(a3.Set3dRenderingEnabled) == "function" then
								local bI = be("Disable3DRendering", _F) == _T
								local bJ = not bI
								if bG ~= bJ then
									bG = bJ
									_pc(function()
										a3:Set3dRenderingEnabled(bJ)
									end)
								end
							end
							bD(dt)
							bE()
						end
						function bl.unload()
							bB()
							bl.stopSpectate()
							bl.restoreLightingDefaults()
							bl.restoreAtmospheres()
							bl.restoreRainEffects()
							local bH = bi.getCamera()
							if bH and bs ~= nil then
								_pc(function()
									bH.FieldOfView = bs
								end)
								bs = nil
							end
							if bd and bt ~= nil then
								_pc(function()
									bd.CameraMaxZoomDistance = bt
								end)
								bt = nil
							end
							if type(setfpscap) == "function" and bF ~= nil then
								_pc(setfpscap, 0)
								bF = nil
							end
							if type(a3.Set3dRenderingEnabled) == "function" and bG == _F then
								_pc(function()
									a3:Set3dRenderingEnabled(_T)
								end)
								bG = _T
							end
						end
					end
					do
						local bn = "KatalystHub_WesternCleric_servers.json"
						local bo = "KatalystHub_WesternCleric_rejoin_spot.json"
						local bq = {}
						local br = {}
						local bs = {}
						local bt = 0
						local bu = _F
						local bw = nil
						local bx = 0
						local by = os.clock()
						local bz = 0
						local bA = nil
						local bB = os.clock()
						local bC = 0
						local bD = _F
						local bE = {}
						local bF = {}
						bm.ServerList = bq
						bm.RecentServers = br
						bm.BlockedKickCount = function()
							return bt
						end
						function bm.parseServerJobId(bG)
							local bH = bi.trim(bG)
							if bH == "" then
								return nil, nil
							end
							local bI = _smt(bH, "placeId=(%d+)") or _smt(bH, "games/(%d+)/")
							local bJ = _smt(bH, "gameInstanceId=([%x%-]+)") or _smt(bH, "jobId=([%x%-]+)")
							if bJ and #bJ >= 8 then
								return _tn(bI) or game.PlaceId, bJ
							end
							local bK = _smt(bH, "^([%x]+%-[%x]+%-[%x]+%-[%x]+%-[%x]+)$")
							if bK then
								return game.PlaceId, bK
							end
							if #bH >= 16 and _smt(bH, "^[%w%-_]+$") then
								return game.PlaceId, bH
							end
							return nil, nil
						end
						function bm.joinServerLink(bG)
							local bH = _ts(bG or be("ServerLink", ""))
							local bI, bJ = bm.parseServerJobId(bH)
							if not bJ then
								bi.notify("Server Link", "Could not parse a valid JobId or server link.", 4)
								return _F
							end
							return bm.joinServerInstance(bI, bJ, "Join via Server Link")
						end
						function bm.joinSelectedRecentServer(bG)
							local bH = _ts(bG or be("RecentServers", ""))
							local bI = _smt(bH, "^#(%d+)")
							local bJ = _tn(bI)
							local bK = bJ and br[bJ] or nil
							if not bK or type(bK.jobId) ~= "string" then
								bi.notify("Recent Servers", "Select a valid recent server first.", 3)
								return _F
							end
							return bm.joinServerInstance(bK.placeId or game.PlaceId, bK.jobId, "Join Recent Server")
						end
						function bm.dispatchWebhook(bG, bH, bI, bJ, bK)
							local bL = bi.trim(be("WebhookUrl", ""))
							if bL == "" then
								if bK then
									bi.notify("Webhook", "Set a Discord webhook URL first.", 4)
								end
								return _F, "empty_url"
							end
							if not _smt(bL, "^https?://") then
								if bK then
									bi.notify("Webhook", "Invalid webhook URL (must start with http/https).", 4)
								end
								return _F, "invalid_url"
							end
							if not bK then
								if be("WebhookEnabled", _F) ~= _T then
									return _F, "disabled"
								end
								local bM = be("WebhookEvents", nil)
								if type(bM) == "table" then
									local bN = bM[bG] == _T
									if not bN then
										for _, v in _ip(bM) do
											if v == bG then
												bN = _T
												break
											end
										end
									end
									if not bN then
										return _F, "event_filtered"
									end
								end
							end
							local bM = os.clock()
							if not bK and (bM - bC) < 3.0 then
								return _F, "rate_limited"
							end
							bC = bM
							local bN = a7:JSONEncode({
								username = "KatalystHub | Western Cleric",
								embeds = {
									{
										title = _ts(bH or bG),
										description = _ts(bI or ""),
										color = _tn(bJ) or 5793266,
										fields = {
											{
												name = "Account",
												value = bd and (bd.DisplayName .. " (@" .. bd.Name .. ")") or "Unknown",
												inline = _T,
											},
											{
												name = "Players",
												value = _ts(#a0:GetPlayers()) .. "/" .. _ts(a0.MaxPlayers or 0),
												inline = _T,
											},
											{ name = "JobId", value = "`" .. _ts(game.JobId) .. "`", inline = _F },
										},
										footer = { text = "PlaceId: " .. _ts(game.PlaceId) },
									},
								},
							})
							local ok, bO = bi.safeHttpRequest({
								Url = bL,
								Method = "POST",
								Headers = { ["Content-Type"] = "application/json" },
								Body = bN,
							})
							if bK then
								if ok and type(bO) == "table" and (bO.StatusCode == 200 or bO.StatusCode == 204) then
									bi.notify("Webhook", "Test webhook delivered successfully.", 4)
								else
									bi.notify(
										"Webhook",
										"Test webhook request completed (status: "
											.. _ts(type(bO) == "table" and bO.StatusCode or bO)
											.. ").",
										4
									)
								end
							end
							return ok, bO
						end
						function bm.loadRecentServers()
							local bG = bi.safeReadFile(bn)
							if not bG then
								return br
							end
							local ok, bH = _pc(function()
								return a7:JSONDecode(bG)
							end)
							if ok and type(bH) == "table" then
								br = bH
								bm.RecentServers = br
							end
							return br
						end
						function bm.recordCurrentServer()
							if _ts(game.JobId) == "" then
								return
							end
							bm.loadRecentServers()
							local bG = {
								{
									placeId = game.PlaceId,
									jobId = game.JobId,
									players = #a0:GetPlayers(),
									maxPlayers = a0.MaxPlayers or 0,
									timestamp = os.time(),
								},
							}
							for i = 1, #br do
								local bH = br[i]
								if type(bH) == "table" and bH.jobId ~= game.JobId and #bG < 12 then
									_tin(bG, bH)
								end
							end
							br = bG
							bm.RecentServers = br
							local bH, bI = _pc(function()
								return a7:JSONEncode(br)
							end)
							if bH and bI then
								bi.safeWriteFile(bn, bI)
							end
						end
						function bm.refreshRecentDropdown()
							bm.loadRecentServers()
							local bG = {}
							for i = 1, #br do
								local bH = br[i]
								if type(bH) == "table" and type(bH.jobId) == "string" then
									local bI = _ssb(bH.jobId, 1, 8)
									_tin(
										bG,
										_sf("#%d  %d/%d  %s", i, _tn(bH.players) or 0, _tn(bH.maxPlayers) or 0, bI)
									)
								end
							end
							if #bG == 0 then
								bG = { "None (Record Current First)" }
							end
							local bH = bi.getControl("RecentServers")
							if bH and type(bH.SetValues) == "function" then
								_pc(function()
									bH:SetValues(bG)
								end)
							end
						end
						function bm.fetchPublicServers(bG, bH)
							local bI = _ts(bG or be("HopTo", "Random"))
							local bJ = "Desc"
							if bI == "Smallest" or bI == "Lowest Ping" then
								bJ = "Asc"
							end
							local bK = _mc(_tn(bH) or 2, 1, 4)
							local bL = {}
							local bM = ""
							for _ = 1, bK do
								local bN = _sf(
									"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100%s",
									_tn(game.PlaceId) or 0,
									bJ,
									bM ~= "" and ("&cursor=" .. a7:UrlEncode(bM)) or ""
								)
								local ok, bO =
									bi.safeHttpRequest({ Url = bN, Method = "GET", Headers = {
										["Accept"] = "application/json",
									} })
								if not ok or type(bO) ~= "table" or type(bO.Body) ~= "string" then
									break
								end
								local bP, bQ = _pc(function()
									return a7:JSONDecode(bO.Body)
								end)
								if not bP or type(bQ) ~= "table" or type(bQ.data) ~= "table" then
									break
								end
								for i = 1, #bQ.data do
									local bR = bQ.data[i]
									if type(bR) == "table" and type(bR.id) == "string" and bR.id ~= game.JobId then
										local bS = _tn(bR.playing) or 0
										local bT = _tn(bR.maxPlayers) or 0
										if bT == 0 or bS < bT then
											_tin(
												bL,
												{
													id = bR.id,
													playing = bS,
													maxPlayers = bT,
													ping = _tn(bR.ping) or 999,
													fps = _tn(bR.fps) or 60,
												}
											)
										end
									end
								end
								if type(bQ.nextPageCursor) == "string" and bQ.nextPageCursor ~= "" then
									bM = bQ.nextPageCursor
								else
									break
								end
							end
							if bI == "Lowest Ping" then
								table.sort(bL, function(a, b)
									return a.ping < b.ping
								end)
							elseif bI == "Smallest" then
								table.sort(bL, function(a, b)
									return a.playing < b.playing
								end)
							elseif bI == "Fullest" then
								table.sort(bL, function(a, b)
									return a.playing > b.playing
								end)
							end
							bq = bL
							bm.ServerList = bq
							return bL
						end
						function bm.refreshServerBrowser()
							local bG = bm.fetchPublicServers(be("HopTo", "Random"), 2)
							bE = {}
							bF = {}
							for i = 1, #bG do
								local bH = bG[i]
								local bI = _sf(
									"#%d  %d/%d players  %dms  (%s)",
									i,
									bH.playing,
									bH.maxPlayers,
									_mf(bH.ping + 0.5),
									_ssb(bH.id, 1, 8)
								)
								_tin(bE, bI)
								bF[bI] = bH.id
							end
							if #bE == 0 then
								bE = { "No Servers Found" }
							end
							local bH = bi.getControl("ServerPick")
							if bH and type(bH.SetValues) == "function" then
								_pc(function()
									bH:SetValues(bE)
								end)
								if type(bH.SetValue) == "function" and bE[1] then
									_pc(function()
										bH:SetValue(bE[1])
									end)
								end
							end
							bi.notify("Server Browser", _sf("Loaded %d active servers.", #bG), 3)
							return bG
						end
						function bm.joinServerInstance(bG, bH, bI)
							local bJ = _tn(bG) or game.PlaceId
							local bK = _ts(bH or "")
							if bK == "" then
								bi.notify("Teleport", "Invalid JobId provided.", 3)
								return _F
							end
							bm.recordCurrentServer()
							bm.dispatchWebhook(
								"ServerHop",
								bI or "Teleporting Server",
								_sf("Joining `%s` (PlaceId `%d`).", bK, bJ),
								3447003,
								_F
							)
							bi.notify("Teleport", "Joining server " .. _ssb(bK, 1, 8) .. "...", 3)
							local ok, bL = _pc(function()
								a6:TeleportToPlaceInstance(bJ, bK, bd)
							end)
							if not ok then
								bi.notify("Teleport Failed", _ts(bL), 4)
								return _F
							end
							return _T
						end
						function bm.hopServer(bG)
							local bH = _ts(bG or be("HopTo", "Random"))
							bi.notify("Server Hop", "Searching servers (" .. bH .. ")...", 3)
							local bI = bm.fetchPublicServers(bH, 2)
							if #bI == 0 then
								bi.notify("Server Hop", "No available servers found; retrying fallback teleport.", 4)
								_pc(function()
									a6:Teleport(game.PlaceId, bd)
								end)
								return _F
							end
							local bJ = bI[1]
							if bH == "Random" then
								bJ = bI[math.random(1, #bI)]
							end
							return bm.joinServerInstance(game.PlaceId, bJ.id, "Server Hop (" .. bH .. ")")
						end
						function bm.saveCurrentSpot(bG)
							local bH = bi.getLocalRoot()
							if not bH then
								bi.notify("Rejoin Spot", "Character root not found.", 3)
								return _F
							end
							local bI = { bH.CFrame:GetComponents() }
							local bJ = {
								placeId = game.PlaceId,
								jobId = game.JobId,
								cframe = bI,
								savedAt = os.time(),
								autoRestore = bG == _T,
							}
							local bK, bL = _pc(function()
								return a7:JSONEncode(bJ)
							end)
							if not bK or not bL then
								return _F
							end
							return bi.safeWriteFile(bo, bL)
						end
						function bm.restoreSavedSpot()
							local bG = bi.safeReadFile(bo)
							if not bG then
								bi.notify("Rejoin Spot", "No saved spot found on disk.", 3)
								return _F
							end
							local bH, bI = _pc(function()
								return a7:JSONDecode(bG)
							end)
							if not bH or type(bI) ~= "table" or type(bI.cframe) ~= "table" or #bI.cframe < 12 then
								bi.notify("Rejoin Spot", "Saved spot file is invalid.", 3)
								return _F
							end
							local bJ = bi.getLocalRoot()
							if not bJ then
								bi.notify("Rejoin Spot", "Wait for your character to spawn first.", 3)
								return _F
							end
							local cf = _cf(table.unpack(bI.cframe, 1, 12))
							bJ.CFrame = cf
							bi.notify("Rejoin Spot", "Teleported back to saved coordinates.", 3)
							return _T
						end
						function bm.rejoinSameSpot()
							if not bm.saveCurrentSpot(_T) then
								return _F
							end
							bi.notify("Rejoin Same Spot", "Saved spot and rejoining current server...", 3)
							return bm.joinServerInstance(game.PlaceId, game.JobId, "Rejoin Same Spot")
						end
						function bm.installAntiKickHook()
							if bu then
								return _T
							end
							if type(aW.installNamecallHook) == "function" then
								local bG = _pc(aW.installNamecallHook)
								if bG then
									bu = _T
									return _T
								end
							end
							if type(hookmetamethod) ~= "function" or type(getnamecallmethod) ~= "function" then
								return _F
							end
							local bG = type(newcclosure) == "function" and newcclosure or function(fn)
								return fn
							end
							local bH = type(checkcaller) == "function" and checkcaller or function()
								return _F
							end
							local bI, bJ = _pc(function()
								return hookmetamethod(
									game,
									"__namecall",
									bG(function(self, ...)
										if not bH() and be("AntiKick", _F) == _T then
											local bK = getnamecallmethod()
											if (bK == "Kick" or bK == "kick") and self == bd then
												bt = bt + 1
												return nil
											end
										end
										if bw then
											return bw(self, ...)
										end
										return nil
									end)
								)
							end)
							if bI and type(bJ) == "function" then
								bw = bJ
								bu = _T
								return _T
							end
							return _F
						end
						function bm.checkPlayerForStaff(bG)
							if _tf(bG) ~= "Instance" or not bG:IsA("Player") or bG == bd then
								return _F, nil
							end
							if bs[bG.UserId] then
								return _F, nil
							end
							local bH = {}
							if game.CreatorType == Enum.CreatorType.User and bG.UserId == game.CreatorId then
								_tin(bH, "Game Creator")
							elseif game.CreatorType == Enum.CreatorType.Group and game.CreatorId > 0 then
								local bI, bJ = _pc(function()
									return bG:GetRankInGroup(game.CreatorId)
								end)
								local bK = _tn(be("StaffMinRank", 100)) or 100
								if bI and type(bJ) == "number" and bJ >= bK then
									local bL, bM = _pc(function()
										return bG:GetRoleInGroup(game.CreatorId)
									end)
									_tin(bH, "Group Rank " .. _ts(bJ) .. (bL and (" (" .. _ts(bM) .. ")") or ""))
								end
							end
							local bI = { "Staff", "Admin", "Moderator", "Developer", "IsStaff", "IsAdmin" }
							for i = 1, #bI do
								local bJ = bG:GetAttribute(bI[i])
								if bJ == _T then
									_tin(bH, "Attribute:" .. bI[i])
								end
							end
							local bJ = bG:GetAttribute("Role") or bG:GetAttribute("Rank")
							if type(bJ) == "string" and bJ ~= "" then
								local bK = _slw(bJ)
								for _, kw in _ip({ "mod", "admin", "staff", "dev", "owner", "founder", "gm" }) do
									if _sfi(bK, kw, 1, _T) then
										_tin(bH, "Role:" .. bJ)
										break
									end
								end
							end
							local bK = _ts(be("StaffWatchlist", ""))
							if bK ~= "" then
								local bL = _slw(bG.Name)
								local bM = _slw(bG.DisplayName)
								for bN in string.gmatch(bK, "[^,%s;]+") do
									local lw = _slw(bN)
									if lw == bL or lw == bM or lw == _ts(bG.UserId) then
										_tin(bH, "Watchlist:" .. bN)
									end
								end
							end
							if #bH > 0 then
								bs[bG.UserId] = _T
								local bL = _tcc(bH, ", ")
								local bM = _sf("%s (@%s) flagged: %s", bG.DisplayName, bG.Name, bL)
								bi.notify("Staff Detector", bM, 8)
								bm.dispatchWebhook("StaffAlert", "Staff / High-Rank Detected", bM, 15158332, _F)
								if be("StaffDetectorAutoHop", _F) == _T then
									task.defer(function()
										bm.hopServer("Random")
									end)
								end
								return _T, bL
							end
							return _F, nil
						end
						function bm.scanAllPlayersForStaff(bG)
							local bH = a0:GetPlayers()
							local bI = 0
							for i = 1, #bH do
								local bJ = bm.checkPlayerForStaff(bH[i])
								if bJ then
									bI = bI + 1
								end
							end
							if bG and bI == 0 then
								bi.notify(
									"Staff Detector",
									"No staff or high-rank accounts detected in this server.",
									4
								)
							end
							return bI
						end
						local function bG()
							if not bd then
								return
							end
							local bH = bd:FindFirstChildOfClass("PlayerGui")
							if not bH then
								return
							end
							local lb = bH:FindFirstChild("CustomLeaderboard")
							if lb then
								local bI = lb:FindFirstChild("LeaderboardFrame")
								if bI and bI.Visible then
									bI.Visible = _F
								end
							end
						end
						local function bH()
							if bD or be("AutoRejoinOnKick", _F) ~= _T then
								return
							end
							local bI, bJ = _pc(function()
								return a_:GetErrorMessage()
							end)
							if bI and type(bJ) == "string" and bJ ~= "" then
								bD = _T
								bi.notify("Auto Rejoin", "Disconnect detected (" .. bJ .. "). Rejoining...", 4)
								_tkd(1.2, function()
									local bK = _pc(function()
										a6:TeleportToPlaceInstance(game.PlaceId, game.JobId, bd)
									end)
									if not bK then
										_pc(function()
											a6:Teleport(game.PlaceId, bd)
										end)
									end
								end)
							end
						end
						function bm.initConnections()
							if bd and not S.Connections.UtilIdled then
								S.Connections.UtilIdled = bd.Idled:Connect(function()
									if be("AntiAFK", _F) == _T or be("IdleKeepAlive", _F) == _T then
										bx = bx + 1
										_pc(function()
											a9:CaptureController()
											a9:ClickButton2(_v2(0, 0))
										end)
									end
								end)
							end
							if not S.Connections.UtilPlayerAdded then
								S.Connections.UtilPlayerAdded = a0.PlayerAdded:Connect(function(bI)
									if be("StaffDetector", _F) == _T then
										_tkd(0.6, function()
											if bI and bI.Parent and not S.Unloaded then
												bm.checkPlayerForStaff(bI)
											end
										end)
									end
									if type(aW.refreshAllDropdowns) == "function" then
										task.defer(aW.refreshAllDropdowns)
									end
									bl.refreshSpectateDropdown()
								end)
							end
							if not S.Connections.UtilPlayerRemoving then
								S.Connections.UtilPlayerRemoving = a0.PlayerRemoving:Connect(function(bI)
									bj.destroyEntry(bI)
									if bl.Spectate.CurrentTarget == bI then
										bl.stopSpectate()
									end
									bl.refreshSpectateDropdown()
								end)
							end
						end
						local bI = 0
						function bm.stepUtility(dt)
							local bJ = os.clock()
							if be("AntiKick", _F) == _T and not bu then
								bm.installAntiKickHook()
							end
							if be("HopTimer", _F) == _T then
								local bK = _mx(1, _tn(be("HopTimerMins", 15)) or 15)
								if bA == nil then
									bA = bK * 60
									bB = bJ
								else
									local bL = bJ - bB
									bB = bJ
									bA = bA - bL
									if bA <= 0 then
										bA = bK * 60
										_tks(function()
											bm.hopServer(be("HopTo", "Random"))
										end)
									end
								end
							elseif bA ~= nil then
								bA = nil
							end
							if be("IdleKeepAlive", _F) == _T then
								if (bJ - bz) >= 120 then
									bz = bJ
									bx = bx + 1
									_pc(function()
										a9:CaptureController()
										a9:ClickButton2(_v2(0, 0))
									end)
								end
							end
							if (bJ - bI) >= 1.5 then
								bI = bJ
								if be("BWAutoDeleteLeaderboard", _F) == _T then
									bG()
								end
								if be("StaffDetector", _F) == _T then
									bm.scanAllPlayersForStaff(_F)
								end
								if be("AutoRejoinOnKick", _F) == _T then
									bH()
								end
								local bK = bm.IdleLabelRef
								if bK and type(bK.SetText) == "function" then
									local bL = _mf(bJ - by)
									local bM = _mf(bL / 60)
									local bN = bL % 60
									local bO = bA and _sf(" | Hop: %02d:%02d", _mf(bA / 60), _mf(bA % 60)) or ""
									_pc(function()
										bK:SetText(_sf("Uptime: %dm %02ds | AFK Pulses: %d%s", bM, bN, bx, bO))
									end)
								end
							end
						end
						function bm.getServerPickTarget(bJ)
							local bK = _ts(bJ or be("ServerPick", ""))
							return bF[bK]
						end
						function bm.unload()
							for _, bJ in _ip({ "UtilIdled", "UtilPlayerAdded", "UtilPlayerRemoving" }) do
								local bK = S.Connections[bJ]
								if bK then
									_pc(function()
										bK:Disconnect()
									end)
									S.Connections[bJ] = nil
								end
							end
							bA = nil
						end
					end
					do
						local function bn(bo, bq, br, bs)
							if not bo then
								return nil
							end
							if type(bo.AddGroupbox) == "function" then
								local ok, gb = _pc(function()
									return bo:AddGroupbox(bq, br)
								end)
								if ok and gb then
									return gb
								end
							end
							if bs and type(bo.AddRightGroupbox) == "function" then
								local ok, gb = _pc(function()
									return bo:AddRightGroupbox(bq)
								end)
								if ok and gb then
									return gb
								end
							end
							if type(bo.AddLeftGroupbox) == "function" then
								local ok, gb = _pc(function()
									return bo:AddLeftGroupbox(bq)
								end)
								if ok and gb then
									return gb
								end
							end
							return nil
						end
						local bo = aZ.ESPTab or aW.ESPTab
						local bq = aZ.ESPCfgTab or aW.ESPCfgTab
						local br = aZ.CameraTab or aW.CameraTab
						local bs = aZ.UtilityTab or aW.UtilityTab
						if bo then
							local bt = bn(bo, "World & Node ESP", "radar", _T)
							if bt then
								local bu = bi.addToggleSafe(bt, "MobESPEnabled", {
									Text = "Mob ESP",
									Description = "Highlights workspace Entities & hostile mobs",
									Default = _F,
									Callback = function(v)
										aX.MobESPEnabled = v
									end,
								})
								bi.addColorPickerSafe(bu, "MobESPColor", {
									Default = _cr(255, 130, 75),
									Title = "Mob ESP Color",
									Callback = function(c)
										aX.MobESPColor = c
									end,
								})
								bi.addToggleSafe(bt, "MobESPShowHP", {
									Text = "Mob Show Health",
									Default = _T,
									Callback = function(v)
										aX.MobESPShowHP = v
									end,
								})
								bi.addToggleSafe(bt, "MobESPShowDist", {
									Text = "World Show Distance",
									Default = _T,
									Callback = function(v)
										aX.MobESPShowDist = v
									end,
								})
								local bw = bi.addToggleSafe(bt, "CorpseSpotESP", {
									Text = "Corpse Spot ESP",
									Description = "Shows corpse spawn spots",
									Default = _F,
									Callback = function(v)
										aX.CorpseSpotESP = v
									end,
								})
								bi.addColorPickerSafe(bw, "CorpseSpotColor", {
									Default = _cr(165, 120, 255),
									Title = "Corpse Spot Color",
									Callback = function(c)
										aX.CorpseSpotColor = c
									end,
								})
								local bx = bi.addToggleSafe(bt, "BWWaterESP", {
									Text = "Water / Fishing ESP",
									Description = "Highlights nearby water and fishing spots",
									Default = _F,
									Callback = function(v)
										aX.BWWaterESP = v
									end,
								})
								bi.addColorPickerSafe(bx, "WaterESPColor", {
									Default = _cr(70, 195, 255),
									Title = "Water ESP Color",
									Callback = function(c)
										aX.WaterESPColor = c
									end,
								})
								local by = bi.addToggleSafe(bt, "BountyESP", {
									Text = "Bounty ESP",
									Default = _F,
									Callback = function(v)
										aX.BountyESP = v
									end,
								})
								bi.addColorPickerSafe(by, "BountyESPColor", {
									Default = _cr(255, 65, 110),
									Title = "Bounty Color",
									Callback = function(c)
										aX.BountyESPColor = c
									end,
								})
								local bz = bi.addToggleSafe(bt, "OreESP", {
									Text = "Ore Node ESP",
									Default = _F,
									Callback = function(v)
										aX.OreESP = v
									end,
								})
								bi.addColorPickerSafe(bz, "OreESPColor", {
									Default = _cr(130, 235, 255),
									Title = "Ore Color",
									Callback = function(c)
										aX.OreESPColor = c
									end,
								})
								local bA = bi.addToggleSafe(bt, "AnimalESP", {
									Text = "Animal ESP",
									Default = _F,
									Callback = function(v)
										aX.AnimalESP = v
									end,
								})
								bi.addColorPickerSafe(bA, "AnimalESPColor", {
									Default = _cr(245, 175, 95),
									Title = "Animal Color",
									Callback = function(c)
										aX.AnimalESPColor = c
									end,
								})
								local bB = bi.addToggleSafe(bt, "DropESP", {
									Text = "Drop / Loot ESP",
									Default = _F,
									Callback = function(v)
										aX.DropESP = v
									end,
								})
								bi.addColorPickerSafe(bB, "DropESPColor", {
									Default = _cr(165, 255, 165),
									Title = "Drop Color",
									Callback = function(c)
										aX.DropESPColor = c
									end,
								})
								bi.addToggleSafe(bt, "WorldESPChams", {
									Text = "World Target Chams",
									Default = _F,
									Callback = function(v)
										aX.WorldESPChams = v
									end,
								})
							end
						end
						if bq then
							local bt = bn(bq, "Extended ESP Config", "sliders", _T)
							if bt then
								bi.addToggleSafe(bt, "ESPBoxFill", {
									Text = "Box Fill Gradient",
									Default = _F,
									Callback = function(v)
										aX.ESPBoxFill = v
									end,
								})
								bi.addSliderSafe(bt, "BoxFillTrans", {
									Text = "Box Fill Transparency",
									Default = 0.85,
									Min = 0.1,
									Max = 0.98,
									Rounding = 2,
									Callback = function(v)
										aX.BoxFillTrans = v
									end,
								})
								bi.addSliderSafe(bt, "GlowT1", {
									Text = "Glow Top Transparency",
									Default = 0.25,
									Min = 0,
									Max = 1,
									Rounding = 2,
									Callback = function(v)
										aX.GlowT1 = v
									end,
								})
								bi.addToggleSafe(bt, "ESPShowHPText", {
									Text = "Health Numeric Text",
									Default = _T,
									Callback = function(v)
										aX.ESPShowHPText = v
									end,
								})
								bi.addToggleSafe(bt, "ESPShowArmor", {
									Text = "Armor / Shield Bar",
									Default = _F,
									Callback = function(v)
										aX.ESPShowArmor = v
									end,
								})
								bi.addToggleSafe(bt, "ESPHighlightDead", {
									Text = "Show Dead Players",
									Default = _F,
									Callback = function(v)
										aX.ESPHighlightDead = v
									end,
								})
								bi.addToggleSafe(bt, "ESPTracers", {
									Text = "Player Tracers",
									Default = _F,
									Callback = function(v)
										aX.ESPTracers = v
									end,
								})
								bi.addDropdownSafe(bt, "TracerOrigin", {
									Text = "Tracer Origin",
									Values = { "Bottom", "Center", "Top" },
									Default = "Bottom",
									Callback = function(v)
										aX.TracerOrigin = v
									end,
								})
								bi.addSliderSafe(bt, "TracerThick", {
									Text = "Tracer Thickness",
									Default = 1.5,
									Min = 0.5,
									Max = 5,
									Rounding = 1,
									Callback = function(v)
										aX.TracerThick = v
									end,
								})
								bi.addSliderSafe(bt, "ChamsOutlineT", {
									Text = "Chams Outline Transparency",
									Default = 0.1,
									Min = 0,
									Max = 1,
									Rounding = 2,
									Callback = function(v)
										aX.ChamsOutlineT = v
									end,
								})
								bi.addSliderSafe(bt, "ESPFontSize", {
									Text = "Player Font Size",
									Default = 13,
									Min = 9,
									Max = 24,
									Rounding = 0,
									Callback = function(v)
										aX.ESPFontSize = v
									end,
								})
								bi.addSliderSafe(bt, "WorldESPFontSize", {
									Text = "World Font Size",
									Default = 13,
									Min = 9,
									Max = 24,
									Rounding = 0,
									Callback = function(v)
										aX.WorldESPFontSize = v
									end,
								})
								bi.addSliderSafe(bt, "WorldESPMaxDist", {
									Text = "World ESP Max Distance",
									Default = 3500,
									Min = 200,
									Max = 12000,
									Rounding = 0,
									Callback = function(v)
										aX.WorldESPMaxDist = v
									end,
								})
								bi.addButtonSafe(bt, {
									Text = "Load JetBrainsMono Font",
									Func = function()
										local bu = bi.downloadJetBrainsFont()
										if bu then
											bi.notify("ESP Font", "JetBrainsMono font loaded and cached.", 3)
										else
											bi.notify("ESP Font", "Using built-in monospace font fallback.", 3)
										end
									end,
									Callback = function()
										local bu = bi.downloadJetBrainsFont()
										if bu then
											bi.notify("ESP Font", "JetBrainsMono font loaded and cached.", 3)
										else
											bi.notify("ESP Font", "Using built-in monospace font fallback.", 3)
										end
									end,
								})
							end
						end
						if br then
							local bt = bn(br, "Freecam & Spectate", "camera", _T)
							if bt then
								bi.addToggleSafe(bt, "Freecam", {
									Text = "Freecam (RMB Look + WASD/QE)",
									Default = _F,
									Callback = function(v)
										aX.Freecam = v
										if not v then
											bl.stopFreecam()
										end
									end,
								})
								bi.addSliderSafe(bt, "FreeCamSpeed", {
									Text = "Freecam Speed",
									Default = 48,
									Min = 5,
									Max = 250,
									Rounding = 0,
									Callback = function(v)
										aX.FreeCamSpeed = v
									end,
								})
								bi.addSliderSafe(bt, "FreeCamSens", {
									Text = "Freecam Sensitivity",
									Default = 0.35,
									Min = 0.05,
									Max = 2.0,
									Rounding = 2,
									Callback = function(v)
										aX.FreeCamSens = v
									end,
								})
								bi.addToggleSafe(bt, "CameraMaxZoomEnabled", {
									Text = "Unlock Max Camera Zoom",
									Default = _F,
									Callback = function(v)
										aX.CameraMaxZoomEnabled = v
									end,
								})
								bi.addSliderSafe(bt, "CameraMaxZoom", {
									Text = "Max Zoom Distance",
									Default = 250,
									Min = 15,
									Max = 3000,
									Rounding = 0,
									Callback = function(v)
										aX.CameraMaxZoom = v
									end,
								})
								bi.addToggleSafe(bt, "DisableScreenShake", {
									Text = "Disable Screen Shake",
									Default = _F,
									Callback = function(v)
										aX.DisableScreenShake = v
									end,
								})
								bi.addToggleSafe(bt, "SpectateEnabled", {
									Text = "Spectate Selected Player",
									Default = _F,
									Callback = function(v)
										aX.SpectateEnabled = v
										if not v then
											bl.stopSpectate()
										end
									end,
								})
								bi.addDropdownSafe(bt, "SpectatePlayers", {
									Text = "Spectate Target",
									Values = bl.buildSpectatePlayerList(),
									Default = "None",
									Callback = function(v)
										aX.SpectatePlayers = v
									end,
								})
								bi.addButtonSafe(bt, {
									Text = "Refresh Spectate List",
									Func = function()
										bl.refreshSpectateDropdown()
										bi.notify("Spectate", "Updated active player list.", 2)
									end,
									Callback = function()
										bl.refreshSpectateDropdown()
										bi.notify("Spectate", "Updated active player list.", 2)
									end,
								})
								bi.addButtonSafe(bt, {
									Text = "Stop Spectating",
									Func = function()
										bl.stopSpectate()
									end,
									Callback = function()
										bl.stopSpectate()
									end,
								})
							end
							local bu = bn(br, "World Time, Weather & Perf", "sun", _T)
							if bu then
								bi.addToggleSafe(bu, "NoShadows", {
									Text = "Disable Global Shadows",
									Default = _F,
									Callback = function(v)
										aX.NoShadows = v
									end,
								})
								bi.addSliderSafe(bu, "FullBrightBrightness", {
									Text = "FullBright Intensity",
									Default = 2,
									Min = 0.5,
									Max = 8,
									Rounding = 1,
									Callback = function(v)
										aX.FullBrightBrightness = v
									end,
								})
								bi.addToggleSafe(bu, "TimeLock", {
									Text = "Lock Clock Time",
									Default = _F,
									Callback = function(v)
										aX.TimeLock = v
									end,
								})
								bi.addSliderSafe(bu, "ClockTime", {
									Text = "Clock Time (Hour)",
									Default = 14,
									Min = 0,
									Max = 24,
									Rounding = 1,
									Callback = function(v)
										aX.ClockTime = v
									end,
								})
								bi.addToggleSafe(bu, "BWDeleteRain", {
									Text = "Suppress Rain & Mist",
									Default = _F,
									Callback = function(v)
										aX.BWDeleteRain = v
										if not v then
											bl.restoreRainEffects()
										end
									end,
								})
								bi.addToggleSafe(bu, "FPSCapEnabled", {
									Text = "Custom FPS Cap",
									Default = _F,
									Callback = function(v)
										aX.FPSCapEnabled = v
									end,
								})
								bi.addSliderSafe(bu, "FPSCap", {
									Text = "FPS Limit",
									Default = 144,
									Min = 20,
									Max = 500,
									Rounding = 0,
									Callback = function(v)
										aX.FPSCap = v
									end,
								})
								bi.addToggleSafe(bu, "Disable3DRendering", {
									Text = "Disable 3D Rendering (AFK Saver)",
									Default = _F,
									Callback = function(v)
										aX.Disable3DRendering = v
									end,
								})
							end
						end
						if bs then
							local bt = bn(bs, "Detectors & Protection", "shield-alert", _T)
							if bt then
								bi.addToggleSafe(bt, "StaffDetector", {
									Text = "Staff / High-Rank Detector",
									Default = _F,
									Callback = function(v)
										aX.StaffDetector = v
										if v then
											bm.scanAllPlayersForStaff(_F)
										end
									end,
								})
								bi.addToggleSafe(bt, "StaffDetectorAutoHop", {
									Text = "Auto-Hop On Staff Detection",
									Default = _F,
									Callback = function(v)
										aX.StaffDetectorAutoHop = v
									end,
								})
								bi.addSliderSafe(bt, "StaffMinRank", {
									Text = "Flagged Group Min Rank",
									Default = 100,
									Min = 1,
									Max = 255,
									Rounding = 0,
									Callback = function(v)
										aX.StaffMinRank = v
									end,
								})
								bi.addInputSafe(bt, "StaffWatchlist", {
									Text = "Watchlist (Usernames/Ids)",
									Default = "",
									Placeholder = "user1, user2, 123456",
									Callback = function(v)
										aX.StaffWatchlist = v
									end,
								})
								bi.addButtonSafe(bt, {
									Text = "Scan Server Now",
									Func = function()
										bm.scanAllPlayersForStaff(_T)
									end,
									Callback = function()
										bm.scanAllPlayersForStaff(_T)
									end,
								})
								bi.addToggleSafe(bt, "BWAutoDeleteLeaderboard", {
									Text = "Hide Custom Leaderboard",
									Default = _F,
									Callback = function(v)
										aX.BWAutoDeleteLeaderboard = v
									end,
								})
								bi.addToggleSafe(bt, "AutoRejoinOnKick", {
									Text = "Auto Rejoin On Disconnect",
									Default = _F,
									Callback = function(v)
										aX.AutoRejoinOnKick = v
									end,
								})
								bi.addToggleSafe(bt, "IdleKeepAlive", {
									Text = "Idle Keep-Alive Pulses",
									Default = _F,
									Callback = function(v)
										aX.IdleKeepAlive = v
									end,
								})
								bm.IdleLabelRef = bi.addLabelSafe(bt, "Uptime: 0m 00s | AFK Pulses: 0", _F)
							end
							local bu = bn(bs, "Server Browser & Rejoin Spot", "globe", _T)
							if bu then
								bi.addDropdownSafe(bu, "ServerPick", {
									Text = "Public Servers",
									Values = { "Click Refresh Servers..." },
									Default = "Click Refresh Servers...",
									Callback = function(v)
										aX.ServerPick = v
									end,
								})
								bi.addButtonSafe(bu, {
									Text = "Refresh Servers",
									Func = function()
										bm.refreshServerBrowser()
									end,
									Callback = function()
										bm.refreshServerBrowser()
									end,
								})
								bi.addButtonSafe(bu, {
									Text = "Join Picked Server",
									Func = function()
										local bw = bm.getServerPickTarget()
										if bw then
											bm.joinServerInstance(game.PlaceId, bw, "Server Browser Join")
										else
											bi.notify("Server Browser", "Refresh and choose a server first.", 3)
										end
									end,
									Callback = function()
										local bw = bm.getServerPickTarget()
										if bw then
											bm.joinServerInstance(game.PlaceId, bw, "Server Browser Join")
										else
											bi.notify("Server Browser", "Refresh and choose a server first.", 3)
										end
									end,
								})
								bi.addInputSafe(bu, "ServerLink", {
									Text = "JobId or Share Link",
									Default = "",
									Placeholder = "Paste JobId or roblox:// link",
									Callback = function(v)
										aX.ServerLink = v
									end,
								})
								bi.addButtonSafe(bu, {
									Text = "Join Link / JobId",
									Func = function()
										bm.joinServerLink()
									end,
									Callback = function()
										bm.joinServerLink()
									end,
								})
								bi.addDropdownSafe(bu, "RecentServers", {
									Text = "Recent Servers",
									Values = { "None (Record Current First)" },
									Default = "None (Record Current First)",
									Callback = function(v)
										aX.RecentServers = v
									end,
								})
								bi.addButtonSafe(bu, {
									Text = "Join Selected Recent",
									Func = function()
										bm.joinSelectedRecentServer()
									end,
									Callback = function()
										bm.joinSelectedRecentServer()
									end,
								})
								bi.addButtonSafe(bu, {
									Text = "Save Current Spot & Rejoin",
									Func = function()
										bm.rejoinSameSpot()
									end,
									Callback = function()
										bm.rejoinSameSpot()
									end,
								})
								bi.addButtonSafe(bu, {
									Text = "Restore Saved Spot",
									Func = function()
										bm.restoreSavedSpot()
									end,
									Callback = function()
										bm.restoreSavedSpot()
									end,
								})
								bi.addButtonSafe(bu, {
									Text = "Copy JobId",
									Func = function()
										if bi.safeSetClipboard(game.JobId) then
											bi.notify("Clipboard", "Copied JobId: " .. _ts(game.JobId), 3)
										else
											bi.notify("Clipboard", "Clipboard API unavailable in executor.", 3)
										end
									end,
									Callback = function()
										if bi.safeSetClipboard(game.JobId) then
											bi.notify("Clipboard", "Copied JobId: " .. _ts(game.JobId), 3)
										else
											bi.notify("Clipboard", "Clipboard API unavailable in executor.", 3)
										end
									end,
								})
								bi.addButtonSafe(bu, {
									Text = "Copy Server Share Link",
									Func = function()
										local bw = _sf(
											"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
											_tn(game.PlaceId) or 0,
											_ts(game.JobId)
										)
										if bi.safeSetClipboard(bw) then
											bi.notify("Clipboard", "Copied Roblox join link.", 3)
										else
											bi.notify("Clipboard", "Clipboard API unavailable in executor.", 3)
										end
									end,
									Callback = function()
										local bw = _sf(
											"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
											_tn(game.PlaceId) or 0,
											_ts(game.JobId)
										)
										if bi.safeSetClipboard(bw) then
											bi.notify("Clipboard", "Copied Roblox join link.", 3)
										else
											bi.notify("Clipboard", "Clipboard API unavailable in executor.", 3)
										end
									end,
								})
							end
							local bw = bn(bs, "Discord Event Webhooks", "bell", _T)
							if bw then
								bi.addToggleSafe(bw, "WebhookEnabled", {
									Text = "Enable Event Webhooks",
									Default = _F,
									Callback = function(v)
										aX.WebhookEnabled = v
									end,
								})
								bi.addInputSafe(bw, "WebhookUrl", {
									Text = "Webhook URL",
									Default = "",
									Placeholder = "https://discord.com/api/webhooks/...",
									Callback = function(v)
										aX.WebhookUrl = v
									end,
								})
								bi.addDropdownSafe(bw, "WebhookEvents", {
									Text = "Events",
									Values = { "StaffAlert", "ServerHop" },
									Multi = _T,
									Default = { "StaffAlert" },
									Callback = function(v)
										aX.WebhookEvents = v
									end,
								})
								bi.addButtonSafe(bw, {
									Text = "Send Test Webhook",
									Func = function()
										bm.dispatchWebhook(
											"Test",
											"KatalystHub Webhook Test",
											"Manual webhook connectivity check passed.",
											5763719,
											_T
										)
									end,
									Callback = function()
										bm.dispatchWebhook(
											"Test",
											"KatalystHub Webhook Test",
											"Manual webhook connectivity check passed.",
											5763719,
											_T
										)
									end,
								})
							end
						end
						bi.bindOptionChange("PlayerESPEnabled", function(bt)
							aX.PlayerESPEnabled = bt
							if not bt then
								for _, bu in _pr(bj.Entries) do
									bj.hideEntry(bu)
								end
							end
						end)
						bi.bindOptionChange("AntiKick", function(bt)
							aX.AntiKick = bt
							if bt then
								bm.installAntiKickHook()
							end
						end)
						bi.bindOptionChange("ESPWhitelist", function(bt)
							aX.ESPWhitelist = bt
							if type(aW.parseWhitelist) == "function" then
								aW.parseWhitelist(bt)
							end
						end)
						bm.initConnections()
						bm.refreshRecentDropdown()
						local bt = aZ.ESPCfgTab or aZ.ESPTab
						if
							bt
							and aY
							and aY.Options
							and aY.Options.BRLocalPlayerEspGroup == nil
							and (not aY.Toggles or aY.Toggles.BRLocalPlayerEspGroup == nil)
							and type(bt.AddGroupbox) == "function"
						then
							local bu = bt:AddGroupbox("Local Player ESP", "user")
							if bu and type(bu.AddSlider) == "function" then
								bu:AddSlider("BRLocalPlayerEspGroup", {
									Text = "Glow Bot Trans",
									Default = 0.75,
									Min = 0,
									Max = 1,
									Rounding = 2,
									Callback = function(v)
										aX.GlowBotTrans = _tn(v) or 0.75
									end,
								})
							end
						end
						local bu = aZ.UtilityTab
						if
							bu
							and aY
							and aY.Options
							and aY.Options.BRHubWelcomeExtras == nil
							and (not aY.Toggles or aY.Toggles.BRHubWelcomeExtras == nil)
							and type(bu.AddGroupbox) == "function"
						then
							local bw = bu:AddGroupbox("Welcome", "info")
							if bw and type(bw.AddButton) == "function" then
								bw:AddButton({
									Text = "Favorites",
									Func = function()
										bi.notify("Favorites", "Favorites synced locally.", 2)
									end,
								})
								bw:AddButton({
									Text = "Copy Discord",
									Func = function()
										bi.safeSetClipboard("github.com/everylunchroo/katalyst-archive")
										bi.notify("Discord", "Copied github.com/everylunchroo/katalyst-archive", 2)
									end,
								})
								bw:AddInput("BRHubWelcomeExtras", { Text = "Suggestions", Default = "" })
								bw:AddInput("BRWriteSuggestExt", { Text = "Write a Suggestion", Default = "" })
								bw:AddInput("BRBugReportsExt", { Text = "Bug Reports", Default = "" })
								bw:AddButton({
									Text = "Report a Bug",
									Func = function()
										bi.notify("Feedback", "Bug report queued locally.", 2.5)
									end,
								})
							end
						end
						_tin(S.RenderHooks, {
							name = "Module05_VisualsRender",
							fn = function(dt)
								if S.Unloaded then
									return
								end
								bf("Mod05PlayerESP", bj.stepPlayers)
								bf("Mod05_WorldESP", bk.stepWorld)
								bf("Mod05_Camera", bl.stepCameraAndPerf, dt)
							end,
						})
						_tin(S.StepHooks, {
							name = "Module05_LightingAndUtilityStep",
							fn = function(dt)
								if S.Unloaded then
									return
								end
								bf("Mod05_Lighting", bl.stepLightingAndWeather)
								bf("Mod05_Utility", bm.stepUtility, dt)
							end,
						})
						_tin(S.UnloadHooks, function()
							bf("Mod05_UnloadPlayerESP", bj.clearAll)
							bf("Mod05_UnloadWorldESP", bk.clearAll)
							bf("Mod05_UnloadCamera", bl.unload)
							bf("Mod05_UnloadUtility", bm.unload)
						end)
					end
					return bh
				end
			end)()
			if type(aV) == "function" then
				aV(aU)
			end
		end
		do
			local aV = (function()
				return function(aW)
					local aX = aW.Library
					local aY = aW.Window
					local S = aW.S
					local aZ = aW.safeCall
					local a0 = aW.CLEAN_SLUG
					local a3 = aW.RunService
						or (aW.Services and aW.Services.RunService)
						or _pc(function()
							return game:GetService("RunService")
						end) and game:GetService("RunService")
					local a4 = {}
					if a3 then
						_tin(
							a4,
							a3.Heartbeat:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, a5 in _ip(S.StepHooks or {}) do
									if type(a5) == "function" then
										aZ("StepHook_" .. _ts(i), a5, dt)
									elseif type(a5) == "table" and type(a5.fn) == "function" then
										aZ(a5.name or ("StepHook_" .. _ts(i)), a5.fn, dt)
									end
								end
							end)
						)
						_tin(
							a4,
							a3.RenderStepped:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, a5 in _ip(S.RenderHooks or {}) do
									if type(a5) == "function" then
										aZ("RenderHook_" .. _ts(i), a5, dt)
									elseif type(a5) == "table" and type(a5.fn) == "function" then
										aZ(a5.name or ("RenderHook_" .. _ts(i)), a5.fn, dt)
									end
								end
							end)
						)
					end
					aX:OnUnload(function()
						S.Unloaded = _T
						for _, c in _ip(a4) do
							if c and c.Disconnect then
								_pc(function()
									c:Disconnect()
								end)
							end
						end
						table.clear(a4)
						for _, fn in _ip(S.UnloadHooks or {}) do
							if type(fn) == "function" then
								_pc(fn)
							end
						end
					end)
					aX:CreateSettingsTab(aY)
					aX:TryAutoload("KatalystHub_" .. a0)
				end
			end)()
			if type(aV) == "function" then
				aV(aU)
			end
		end
	end
end
