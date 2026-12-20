return function()
	return function(CTX)
		local aa = nil
		local ab = nil
		if _G.HypnosisFTF_Cleanup then
			_pc(_G.HypnosisFTF_Cleanup)
		end
		_G.HypnosisFTF_ActiveConnections = _G.HypnosisFTF_ActiveConnections or {}
		for c, e in _ip(_G.HypnosisFTF_ActiveConnections) do
			_pc(function()
				if e and (type(e) ~= "thread" and e.Disconnect) then
					e:Disconnect()
				end
			end)
		end
		table.clear(_G.HypnosisFTF_ActiveConnections)
		local c = {}
		local e = {
			PlayersESP = _F,
			SurvivorsESP = _T,
			BeastESP = _T,
			SurvivorsColor = _cr(40, 255, 80),
			BeastColor = _cr(255, 40, 40),
			CapturedColor = _cr(120, 200, 255),
			PCsESP = _F,
			PCsColor = _cr(0, 95, 255),
			PCsDoneColor = _cr(80, 255, 120),
			PCProgress = _F,
			DoorProgress = _F,
			ProgressESP = _F,
			ProgressPC = _T,
			ProgressDoors = _T,
			ProgressPods = _F,
			PodsESP = _F,
			PodsColor = _cr(0, 220, 255),
			FreezePodSurvivalESP = _F,
			ExitsESP = _F,
			ExitsColor = _cr(255, 230, 0),
			LockersESP = _F,
			LockersColor = _cr(255, 14, 159),
			DoorsESP = _F,
			DoorsColor = _cr(200, 200, 90),
			VentsESP = _F,
			VentsColor = _cr(160, 160, 160),
			ShowName = _T,
			ShowDistance = _F,
			ShowLabels = _T,
			StatusESP = _T,
			TracerColor = _cr(255, 255, 255),
			EspOpts = {
				players = { showName = _T, showDistance = _F, tracers = _F, tracerColor = _cr(40, 255, 80) },
				pcs = { showName = _T, showDistance = _F, tracers = _F, tracerColor = _cr(0, 95, 255) },
				pods = { showName = _T, showDistance = _F, tracers = _F, tracerColor = _cr(0, 220, 255) },
				exits = { showName = _T, showDistance = _F, tracers = _F, tracerColor = _cr(255, 230, 0) },
				lockers = { showName = _T, showDistance = _F, tracers = _F, tracerColor = _cr(255, 14, 159) },
				doors = { showName = _T, showDistance = _F, tracers = _F, tracerColor = _cr(200, 200, 90) },
				vents = { showName = _T, showDistance = _F, tracers = _F, tracerColor = _cr(160, 160, 160) },
			},
			TracerPlayers = _F,
			TracerPCs = _F,
			TracerPods = _F,
			TracerExits = _F,
			TracerLockers = _F,
			TracerDoors = _F,
			TracerVents = _F,
			AntiPCError = _F,
			Fullbright = _F,
			SpeedEnabled = _F,
			SpeedMultiplier = 1,
			JumpBoost = _F,
			JumpBoostPower = 50,
			CapturedBaseSpeed = nil,
			LastAppliedSpeed = nil,
			Noclip = _F,
			Fly = _F,
			AntiFling = _F,
			Freecam = _F,
			FreecamSpeed = 40,
			FreecamSens = 0.004,
			FlySpeed = 50,
			HitboxEnabled = _F,
			HitboxMultiplier = 1,
			HitboxVisible = _T,
			HitboxColor = _cr(255, 60, 60),
			HitboxTransparency = 0.55,
			InfJump = _F,
			PerformanceMode = _F,
			PerfMaterials = _T,
			PerfParticles = _T,
			PerfTextures = _T,
			PerfShadows = _T,
			PerfLowQuality = _T,
			UITheme = "Midnight",
			ThirdPerson = _F,
			ClassicCamera = _F,
			AntiBeastSlowness = _F,
			InstantFree = _F,
			AutoExit = _F,
			AutoTPExit = _F,
			AntiRagdoll = _F,
			BeastCrawl = _F,
			AutoHack = _F,
			NoSkillCheckRepair = _F,
			WalkawayHideAnim = _F,
			MassPCRepair = _F,
			AutoHackRange = 25,
			AutoSaveTeammates = _F,
			AutoSaveRange = 40,
			AutoInteractEnabled = _F,
			AutoInteractDoors = _F,
			AutoInteractPods = _F,
			AutoInteractRange = 40,
			AntiSeerAutoHide = _F,
			HitAura = _F,
			HitAuraRange = 8,
			BeastSilentSwing = _F,
			AutoTie = _F,
			AutoTieRange = 10,
			BeastAutoPod = _F,
			AntiAFK = _F,
			CustomName = "",
			CustomLevel = "",
			HideBars = _F,
			UITheme = "Midnight",
			OriginalBrightness = nil,
			OriginalGlobalShadows = nil,
			OriginalAmbient = nil,
			OriginalOutdoorAmbient = nil,
			OriginalCameraMode = nil,
			OriginalMaxZoom = nil,
		}
		local f = { Maps = {} }
		c.espOpt = function(c, f, g)
			local h = e.EspOpts and e.EspOpts[c]
			if not h then
				return g
			end
			local i = h[f]
			if i == nil then
				return g
			end
			return i
		end
		local g = {}
		local h = _G.HypnosisFTF_ActiveConnections
		local i = {
			antiPCPulse = 0,
			autoHackCd = 0,
			autoIntCd = 0,
			tpExitCd = 0,
			autoPodCd = 0,
			seerCd = 0,
			freeCd = 0,
			exitCd = 0,
			auraCd = 0,
			tieCd = 0,
			afkAccum = 0,
			espTimer = 0,
			doorListAt = 0,
			exitAreaCacheAt = 0,
			pcEventCacheAt = 0,
			streamerLastName = "",
			freecamYaw = 0,
			freecamPitch = 0,
			freecamPos = nil,
			freecamOldType = nil,
			freecamOldSubject = nil,
			freecamSavedSpeed = nil,
			naturalJumpPower = nil,
			naturalJumpHeight = nil,
			naturalJumpChar = nil,
			isGameActive = _F,
			gameStatus = nil,
			oldNamecall = nil,
			autoHackOurs = _F,
			streamerNameTracked = {},
			streamerLevelTracked = {},
			doorCooldown = {},
			doorListCache = nil,
			exitAreaCache = nil,
			pcEventCache = nil,
			HitboxOrig = {},
			PerfMats = {},
			fullbrightConns = {},
			tieDone = {},
			lastFireOpen = 0,
		}
		local j = {
			Players = game:GetService("Players"),
			RunService = game:GetService("RunService"),
			UserInputService = game:GetService("UserInputService"),
			Lighting = game:GetService("Lighting"),
			CoreGui = game:GetService("CoreGui"),
			TweenService = game:GetService("TweenService"),
			CollectionService = game:GetService("CollectionService"),
			ReplicatedStorage = game:GetService("ReplicatedStorage"),
			HttpService = game:GetService("HttpService"),
		}
		local k = j.Players.LocalPlayer
		local l = j.TweenService
		local m = j.CoreGui
		local n = j.UserInputService.TouchEnabled and not j.UserInputService.KeyboardEnabled
		c.track = function(c)
			if c and type(c) == "userdata" then
				local e = _pc(function()
					return c.Disconnect
				end)
				if e and c.Disconnect then
					_tin(h, c)
				end
			elseif c and (type(c) == "table" and type(c.Disconnect) == "function") then
				_tin(h, c)
			end
			return c
		end
		c.safeDisconnect = function(c)
			if not c then
				return
			end
			_pc(function()
				if type(c) == "thread" then
					return
				end
				if c.Disconnect then
					c:Disconnect()
				end
			end)
		end
		for c, e in _pr(m:GetChildren()) do
			if e.Name == "KatalystFTF" or e.Name == "KatalystBlairModernGui" or e.Name == "BlairScreenGui" then
				e:Destroy()
			end
		end
		local o = {
			Green = _cr(40, 255, 80),
			Red = _cr(255, 40, 40),
			Blue = _cr(0, 95, 255),
			Yellow = _cr(255, 230, 0),
			Cyan = _cr(0, 220, 255),
			Pink = _cr(255, 14, 159),
			Orange = _cr(255, 140, 0),
			White = _cr(255, 255, 255),
			Purple = _cr(170, 80, 255),
		}
		o.NAMES = { "Green", "Red", "Blue", "Yellow", "Cyan", "Pink", "Orange", "White", "Purple" }
		c.clearGroup = function(e)
			local g = f.Maps[e]
			if not g then
				return
			end
			for f, g in _pr(g) do
				if g.hl then
					_pc(function()
						g.hl:Destroy()
					end)
				end
				if g.bill then
					_pc(function()
						g.bill:Destroy()
					end)
				end
				if c.clearTracer then
					c.clearTracer(e .. ("_" .. _ts(f)))
				end
			end
			f.Maps[e] = {}
		end
		c.clearAllESP = function()
			for e in _pr(f.Maps) do
				c.clearGroup(e)
			end
		end
		c.distTo = function(c)
			local e = k.Character and k.Character:FindFirstChild("HumanoidRootPart")
			if not e then
				return nil
			end
			local f = c:IsA("BasePart") and c
				or c:FindFirstChild("HumanoidRootPart")
				or c:FindFirstChildWhichIsA("BasePart", _T)
			if not f then
				return nil
			end
			return _mf(((e.Position - f.Position)).Magnitude)
		end
		c.addESP = function(g, h, i, j)
			if not h or not h.Parent then
				return
			end
			f.Maps[g] = f.Maps[g] or {}
			if f.Maps[g][h] then
				return
			end
			local k = _iw("Highlight")
			k.Name = "KatalystESP_" .. g
			k.Adornee = h
			k.FillColor = i
			k.OutlineColor = i
			k.FillTransparency = e.PerformanceMode and 0.85 or 0.55
			k.OutlineTransparency = e.PerformanceMode and 0.6 or 0.2
			k.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
			k.Parent = h
			local l = nil
			local m = c.espOpt(g, "showName", e.ShowName)
			local n = c.espOpt(g, "showDistance", e.ShowDistance)
			local o = e.ShowLabels and ((m or n) and not e.PerformanceMode)
			if o then
				local e = h:IsA("BasePart") and h
					or h:FindFirstChild("HumanoidRootPart")
					or h:FindFirstChild("Head")
					or h:FindFirstChildWhichIsA("BasePart", _T)
				if e then
					local f = {}
					if m and j then
						_tin(f, j)
					end
					if n then
						local e = c.distTo(h)
						if e then
							_tin(f, e .. "m")
						end
					end
					if #f > 0 then
						l = _iw("BillboardGui")
						l.Name = "KatalystESPLabel"
						l.Adornee = e
						l.Size = _un(0, 150, 0, 22)
						l.StudsOffset = _vn(0, 2.6, 0)
						l.AlwaysOnTop = _T
						l.Parent = e
						local c = _iw("TextLabel")
						c.Size = _un(1, 0, 1, 0)
						c.BackgroundTransparency = 1
						c.Text = _tcc(f, " · ")
						c.TextColor3 = i
						c.TextStrokeTransparency = 0.35
						c.Font = Enum.Font.Ubuntu
						c.TextSize = 12
						c.Parent = l
					end
				end
			end
			f.Maps[g][h] = { hl = k, bill = l }
		end
		i.TracerFolder = _iw("Folder")
		i.TracerFolder.Name = "KatalystTracers"
		i.TracerFolder.Parent = workspace
		i.TracerBeams = {}
		c.clearTracer = function(c)
			local e = i.TracerBeams[c]
			if e then
				_pc(function()
					if e.beam then
						e.beam:Destroy()
					end
				end)
				_pc(function()
					if e.a0 then
						e.a0:Destroy()
					end
				end)
				_pc(function()
					if e.a1 then
						e.a1:Destroy()
					end
				end)
			end
			i.TracerBeams[c] = nil
		end
		c.updateTracer = function(f, g, h, j)
			local l = f .. ("_" .. _ts(g))
			if not h or not g or not g.Parent then
				c.clearTracer(l)
				return
			end
			local m = k.Character and k.Character:FindFirstChild("HumanoidRootPart")
			if not m then
				c.clearTracer(l)
				return
			end
			local n = g:IsA("BasePart") and g
				or g:FindFirstChild("HumanoidRootPart")
				or g:FindFirstChildWhichIsA("BasePart", _T)
			if not n then
				c.clearTracer(l)
				return
			end
			local o = i.TracerBeams[l]
			if not o then
				local c = _iw("Attachment")
				c.Name = "H_TR_A0"
				c.Parent = m
				local e = _iw("Attachment")
				e.Name = "H_TR_A1"
				e.Parent = n
				local f = _iw("Beam")
				f.Name = "KatalystTracer"
				f.Attachment0 = c
				f.Attachment1 = e
				f.Width0 = 0.12
				f.Width1 = 0.04
				f.FaceCamera = _T
				f.LightEmission = 0.6
				f.Parent = i.TracerFolder
				o = { beam = f, a0 = c, a1 = e }
				i.TracerBeams[l] = o
			end
			if o.beam then
				local c = j or e.TracerColor or _cn(1, 1, 1)
				o.beam.Color = ColorSequence.new(c)
				o.beam.Enabled = _T
			end
			if o.a0 and o.a0.Parent ~= m then
				o.a0.Parent = m
			end
			if o.a1 and o.a1.Parent ~= n then
				o.a1.Parent = n
			end
		end
		c.getBeast = function()
			for c, e in _ip(j.Players:GetPlayers()) do
				local f = e.Character
				if f and f:FindFirstChild("BeastPowers") then
					return e
				end
			end
		end
		i.progCache = i.progCache or {}
		i.progTrackAt = 0
		c.resolveProgressTarget = function(c)
			if _tf(c) ~= "Instance" then
				return nil, nil
			end
			local e = c.Parent
			if not e then
				return nil, nil
			end
			local f = _slw(e.Name or "")
			if _sfi(f, "computertrigger") then
				local c = e.Parent
				while c and c ~= workspace do
					if c.Name == "ComputerTable" then
						return c, "pc"
					end
					c = c.Parent
				end
				return e.Parent, "pc"
			end
			if _sfi(f, "doortrigger") and not _sfi(f, "exit") then
				return e.Parent or e, "door"
			end
			if _sfi(f, "podtrigger") or _sfi(f, "freezepod") then
				local c = e.Parent
				while c and c ~= workspace do
					if c.Name == "FreezePod" or _sfi(_slw(c.Name or ""), "pod") then
						return c, "pod"
					end
					c = c.Parent
				end
				return e.Parent or e, "pod"
			end
			return nil, nil
		end
		c.tickProgressCache = function()
			local e = os.clock()
			if e - (i.progTrackAt or 0) < 0.25 then
				return
			end
			i.progTrackAt = e
			for f, g in _ip(j.Players:GetPlayers()) do
				local h, j
				_pc(function()
					h = c.getStat(g, "ActionProgress")
					j = c.getStat(g, "ActionEvent")
				end)
				if _tf(h) == "number" and h > 0.02 then
					local f, g = c.resolveProgressTarget(j)
					if f and g then
						local c = _mf(_mc(h, 0, 1) * 100 + 0.5)
						local j = i.progCache[f]
						if not j or c >= (j.pct or 0) or (e - (j.at or 0)) > 8 then
							i.progCache[f] = { pct = c, at = e, kind = g }
						else
							j.at = e
						end
					end
				end
			end
			for c, f in _pr(i.progCache) do
				local g = (f.kind == "door") and 2 or 8
				if not c or not c.Parent or (e - (f.at or 0)) > g then
					i.progCache[c] = nil
				end
			end
		end
		c.getPCProgress = function(c)
			local e = c:FindFirstChild("Screen") or c:FindFirstChild("Screen", _T)
			if e and e:IsA("BasePart") then
				local f = e.Color
				if f.R < 0.25 and (f.G > 0.4 and f.B < 0.35) then
					i.progCache[c] = nil
					return 100, _T
				end
			end
			local f = i.progCache[c]
			if f and (f.kind == "pc" and _tf(f.pct) == "number") then
				return f.pct, _F
			end
			local g = c:FindFirstChild("Progress") or c:FindFirstChild("HackProgress") or c:FindFirstChild("Percent")
			if g and (g:IsA("NumberValue") or g:IsA("IntValue")) then
				local c = g.Value
				if c <= 1 then
					c = c * 100
				end
				return _mf(c), _F
			end
			return nil, _F
		end
		c.getDoorProgress = function(c)
			local e = i.progCache[c]
			if e and (e.kind == "door" and _tf(e.pct) == "number") then
				return e.pct
			end
			local f = c:FindFirstChild("DoorTrigger", _T)
			if f then
				e = i.progCache[f.Parent] or i.progCache[f]
				if e and _tf(e.pct) == "number" then
					return e.pct
				end
			end
			return nil
		end
		c.getPodProgress = function(c)
			local e = i.progCache[c]
			if e and (e.kind == "pod" and _tf(e.pct) == "number") then
				return e.pct
			end
			local f = c:FindFirstChild("PodTrigger", _T) or c:FindFirstChild("FreezePodTrigger", _T)
			if f then
				e = i.progCache[f.Parent] or i.progCache[f]
				if e and _tf(e.pct) == "number" then
					return e.pct
				end
			end
			return nil
		end
		c.wantPCProgress = function()
			return e.PCProgress == _T or (e.ProgressESP == _T and e.ProgressPC == _T)
		end
		c.wantDoorProgress = function()
			return e.DoorProgress == _T or (e.ProgressESP == _T and e.ProgressDoors == _T)
		end
		c.wantPodProgress = function()
			return _F
		end
		local p = { pcs = {}, pods = {}, exits = {}, lockers = {}, doors = {}, vents = {}, lastScan = 0 }
		p._signs = {}
		c.scanWorldObjects = function(c)
			local e = os.clock()
			if not c and (e - (p.lastScan or 0)) < 20 then
				return
			end
			p.lastScan = e
			local f, g, h, i, k = {}, {}, {}, {}, {}
			local l = {}
			local m, n = {}, {}
			for c, e in _ip(workspace:GetDescendants()) do
				local j = e.Name
				if j == "ComputerTable" and e:IsA("Model") then
					_tin(f, e)
				elseif j == "FreezePod" then
					_tin(g, e)
				elseif j == "ExitDoor" then
					_tin(h, e)
				elseif j == "ActionSign" and e:IsA("ValueBase") then
					local c = e.Parent
					local f = c and c:FindFirstChild("Event")
					local g = c and (c:IsA("BasePart") and c or c:FindFirstChildWhichIsA("BasePart", _T))
					if f and g then
						local h = e.Value
						l[h] = l[h] or {}
						_tin(l[h], { event = f, trigger = c, part = g, sign = h })
					end
				elseif j == "SingleDoor" or j == "DoubleDoor" or j == "Door" then
					if not m[e] then
						m[e] = _T
						_tin(i, e)
					end
				elseif _tf(j) == "string" and _sfi(_slw(j), "doortrigger") then
					local c = e.Parent
					if c and not m[c] then
						m[c] = _T
						_tin(i, c)
					end
				elseif _tf(j) == "string" and (_sfi(_slw(j), "vent") and e:IsA("Model")) then
					if not n[e] then
						n[e] = _T
						_tin(k, e)
					end
				elseif _tf(j) == "string" and (_sfi(_slw(j), "vent") and e:IsA("BasePart")) then
					local c = e.Parent
					if c and not n[c] then
						n[c] = _T
						_tin(k, c)
					end
				end
			end
			p.pcs = f
			p.pods = g
			p.exits = h
			p.doors = i
			p.vents = k
			p.lockers = j.CollectionService:GetTagged("LOCKER")
			p._signs = l
		end
		c.pruneESPGroup = function(c, e)
			local g = f.Maps[c]
			if not g then
				return
			end
			for c, f in _pr(g) do
				if not c or not c.Parent or (e and not e[c]) then
					if f.hl then
						_pc(function()
							f.hl:Destroy()
						end)
					end
					if f.bill then
						_pc(function()
							f.bill:Destroy()
						end)
					end
					g[c] = nil
				end
			end
		end
		c.updateESPLabel = function(g, h, i, j)
			local k = f.Maps[g]
			if not k or not k[h] then
				return
			end
			local l = k[h]
			if l.hl then
				l.hl.FillColor = i
				l.hl.OutlineColor = i
			end
			if l.bill then
				local f = l.bill:FindFirstChildOfClass("TextLabel")
				if f then
					local k = c.espOpt(g, "showName", e.ShowName)
					local l = c.espOpt(g, "showDistance", e.ShowDistance)
					local m = {}
					if k and j then
						_tin(m, j)
					end
					if l then
						local e = c.distTo(h)
						if e then
							_tin(m, e .. "m")
						end
					end
					f.Text = _tcc(m, " · ")
					f.TextColor3 = i
				end
			end
		end
		c.reloadESP = function(g)
			if g then
				c.clearAllESP()
				p.lastScan = 0
			end
			c.scanWorldObjects(g)
			if e.PlayersESP then
				local g = c.getBeast()
				local h = {}
				for i, j in _ip(j.Players:GetPlayers()) do
					if j ~= k and j.Character then
						local i = j == g
						local k = j.Character
						local l = c.getPlayerStatusTag and c.getPlayerStatusTag(j) or ""
						local m = c.getStat and c.getStat(j, "Captured") == _T
						if i and e.BeastESP then
							h[k] = _T
							local g = "Beast · " .. (j.DisplayName .. l)
							local i = e.BeastColor
							local m = (e.EspOpts.players and e.EspOpts.players.tracerColor) or e.TracerColor or i
							if not (f.Maps.players and f.Maps.players[k]) then
								c.addESP("players", k, i, g)
							else
								c.updateESPLabel("players", k, i, g)
							end
							c.updateTracer("players", k, c.espOpt("players", "tracers", e.TracerPlayers), m)
						elseif (not i) and e.SurvivorsESP then
							h[k] = _T
							local g = j.DisplayName .. l
							local i = m and e.CapturedColor or e.SurvivorsColor
							local n = (e.EspOpts.players and e.EspOpts.players.tracerColor) or e.TracerColor or i
							if not (f.Maps.players and f.Maps.players[k]) then
								c.addESP("players", k, i, g)
							else
								c.updateESPLabel("players", k, i, g)
							end
							c.updateTracer("players", k, c.espOpt("players", "tracers", e.TracerPlayers), n)
						end
					end
				end
				c.pruneESPGroup("players", h)
			else
				c.clearGroup("players")
			end
			if c.wantPCProgress() or c.wantDoorProgress() or c.wantPodProgress() then
				c.tickProgressCache()
			end
			do
				local g = e.PCsESP == _T
				local h = c.wantPCProgress()
				if g or h then
					local i = {}
					for j, k in _ip(type(p.pcs) == "table" and p.pcs or {}) do
						if k and k.Parent then
							local j, l = c.getPCProgress(k)
							local m = h and (l or j)
							if g or m then
								i[k] = _T
								local m = l and e.PCsDoneColor or e.PCsColor
								local n
								if l then
									n = "Computer Done"
								elseif h and j then
									n = "Computer " .. (_ts(j) .. "%")
								else
									n = "Computer"
								end
								if not (f.Maps.pcs and f.Maps.pcs[k]) then
									c.addESP("pcs", k, m, n)
								else
									c.updateESPLabel("pcs", k, m, n)
								end
								c.updateTracer("pcs", k, g and c.espOpt("pcs", "tracers", e.TracerPCs), m)
							end
						end
					end
					c.pruneESPGroup("pcs", i)
				else
					c.clearGroup("pcs")
				end
			end
			do
				local g = e.PodsESP == _T
				local h = c.wantPodProgress()
				if g or h then
					local i = {}
					local j = _F
					_pc(function()
						local c = k.Character and k.Character:FindFirstChild("CarriedTorso")
						j = c and c.Value ~= nil
					end)
					for k, l in _ip(type(p.pods) == "table" and p.pods or {}) do
						if l and l.Parent then
							local k = h and c.getPodProgress(l) or nil
							if g or k then
								i[l] = _T
								local h = c.podHasCaptive and c.podHasCaptive(l) or _F
								local m = h and "Pod [OCCUPIED]" or (j and "Pod [EMPTY]" or "Pod")
								if k then
									m = m .. (" " .. (_ts(k) .. "%"))
								end
								if e.FreezePodSurvivalESP then
									local c = l:FindFirstChild("Timer")
										or l:FindFirstChild("Time")
										or l:FindFirstChild("Countdown")
									if c and c:IsA("ValueBase") then
										m = m .. (" " .. _ts(c.Value))
									elseif c and c:IsA("TextLabel") then
										m = m .. (" " .. _ts(c.Text))
									end
								end
								if not (f.Maps.pods and f.Maps.pods[l]) then
									c.addESP("pods", l, e.PodsColor, m)
								else
									c.updateESPLabel("pods", l, e.PodsColor, m)
								end
								c.updateTracer("pods", l, g and c.espOpt("pods", "tracers", e.TracerPods), e.PodsColor)
							end
						end
					end
					c.pruneESPGroup("pods", i)
				else
					c.clearGroup("pods")
				end
			end
			if e.ExitsESP then
				local g = {}
				for h, i in _ip(type(p.exits) == "table" and p.exits or {}) do
					if i and i.Parent then
						g[i] = _T
						if not (f.Maps.exits and f.Maps.exits[i]) then
							c.addESP("exits", i, e.ExitsColor, "Exit")
						end
						c.updateTracer("exits", i, c.espOpt("exits", "tracers", e.TracerExits), e.ExitsColor)
					end
				end
				c.pruneESPGroup("exits", g)
			else
				c.clearGroup("exits")
			end
			if e.LockersESP then
				local g = {}
				for h, i in _ip(type(p.lockers) == "table" and p.lockers or {}) do
					if i and i.Parent then
						g[i] = _T
						if not (f.Maps.lockers and f.Maps.lockers[i]) then
							c.addESP("lockers", i, e.LockersColor, "Locker")
						end
						c.updateTracer("lockers", i, c.espOpt("lockers", "tracers", e.TracerLockers), e.LockersColor)
					end
				end
				c.pruneESPGroup("lockers", g)
			else
				c.clearGroup("lockers")
			end
			do
				local g = e.DoorsESP == _T
				local h = c.wantDoorProgress()
				if g or h then
					local i = {}
					local j = 0
					for k, l in _ip(type(p.doors) == "table" and p.doors or {}) do
						if l and l.Parent then
							j = j + 1
							if j > 80 then
								break
							end
							local k = h and c.getDoorProgress(l) or nil
							if g or k then
								i[l] = _T
								local h = k and ("Door " .. (_ts(k) .. "%")) or "Door"
								if not (f.Maps.doors and f.Maps.doors[l]) then
									c.addESP("doors", l, e.DoorsColor, h)
								else
									c.updateESPLabel("doors", l, e.DoorsColor, h)
								end
								c.updateTracer(
									"doors",
									l,
									g and c.espOpt("doors", "tracers", e.TracerDoors),
									e.DoorsColor
								)
							end
						end
					end
					c.pruneESPGroup("doors", i)
				else
					c.clearGroup("doors")
				end
			end
			if e.VentsESP then
				local g = {}
				local h = 0
				for i, j in _ip(type(p.vents) == "table" and p.vents or {}) do
					if j and j.Parent then
						h = h + 1
						if h > 40 then
							break
						end
						g[j] = _T
						if not (f.Maps.vents and f.Maps.vents[j]) then
							c.addESP("vents", j, e.VentsColor, "Vent")
						end
						c.updateTracer("vents", j, c.espOpt("vents", "tracers", e.TracerVents), e.VentsColor)
					end
				end
				c.pruneESPGroup("vents", g)
			else
				c.clearGroup("vents")
			end
		end
		i.antiPCPulse = 0
		c.ensureInputHook = function()
			if i.oldNamecall then
				return
			end
			if type(hookmetamethod) ~= "function" then
				return
			end
			i.oldNamecall = hookmetamethod(game, "__namecall", function(c, ...)
				local f = getnamecallmethod()
				if f == "FireServer" then
					local f = { ... }
					if e.AntiPCError and f[1] == "SetPlayerMinigameResult" then
						f[2] = _T
						return i.oldNamecall(c, table.unpack(f))
					end
					if
						e.AutoHack and (e.AutoHackActive and (f[1] == "Input" and (f[2] == "Trigger" and f[3] == _F)))
					then
						if not i.noScAllowCancel then
							return nil
						end
					end
				end
				return i.oldNamecall(c, ...)
			end)
		end
		c.ensureInputHook()
		c.setupAntiPC = function()
			c.ensureInputHook()
			if i.antiPCGuiConn then
				return
			end
			i.antiPCGuiConn = c.track(j.RunService.Heartbeat:Connect(function(f)
				if not e.AntiPCError then
					return
				end
				i.antiPCPulse = i.antiPCPulse - f
				if i.antiPCPulse > 0 then
					return
				end
				local g = c.getActionProgress and c.getActionProgress() or 0
				local h = g > 0.02
				_pc(function()
					if c.readStatValue and c.readStatValue("CurrentAnimation") == "Typing" then
						h = _T
					end
				end)
				if h then
					c.setMinigameResult(_T)
					i.antiPCPulse = 8
				else
					i.antiPCPulse = 0.5
				end
			end))
		end
		i.fullbrightConns = {}
		c.clearFullbrightHooks = function()
			for c, e in _ip(i.fullbrightConns) do
				_pc(function()
					e:Disconnect()
				end)
			end
			table.clear(i.fullbrightConns)
		end
		c.applyFullbrightLighting = function()
			j.Lighting.Brightness = 2
			j.Lighting.ClockTime = 14
			j.Lighting.FogEnd = 100000
			j.Lighting.FogStart = 0
			j.Lighting.GlobalShadows = _F
			j.Lighting.Ambient = _cr(200, 200, 205)
			j.Lighting.OutdoorAmbient = _cr(200, 200, 205)
		end
		c.toggleFullbright = function(f)
			c.clearFullbrightHooks()
			if f then
				if not e.Fullbright then
					e.OriginalBrightness = j.Lighting.Brightness
					e.OriginalGlobalShadows = j.Lighting.GlobalShadows
					e.OriginalAmbient = j.Lighting.Ambient
					e.OriginalOutdoorAmbient = j.Lighting.OutdoorAmbient
					e.OriginalClockTime = j.Lighting.ClockTime
					e.OriginalFogEnd = j.Lighting.FogEnd
				end
				c.applyFullbrightLighting()
				e.Fullbright = _T
				local function f(f, g)
					_tin(
						i.fullbrightConns,
						c.track((j.Lighting:GetPropertyChangedSignal(f)):Connect(function()
							if not e.Fullbright then
								return
							end
							if j.Lighting[f] ~= g then
								j.Lighting[f] = g
							end
						end))
					)
				end
				f("Brightness", 2)
				f("ClockTime", 14)
				f("FogEnd", 100000)
				f("GlobalShadows", _F)
				f("Ambient", _cr(200, 200, 205))
				f("OutdoorAmbient", _cr(200, 200, 205))
			else
				if e.OriginalBrightness ~= nil then
					j.Lighting.Brightness = e.OriginalBrightness
				end
				if e.OriginalGlobalShadows ~= nil then
					j.Lighting.GlobalShadows = e.OriginalGlobalShadows
				end
				if e.OriginalAmbient ~= nil then
					j.Lighting.Ambient = e.OriginalAmbient
				end
				if e.OriginalOutdoorAmbient ~= nil then
					j.Lighting.OutdoorAmbient = e.OriginalOutdoorAmbient
				end
				if e.OriginalClockTime ~= nil then
					j.Lighting.ClockTime = e.OriginalClockTime
				end
				if e.OriginalFogEnd ~= nil then
					j.Lighting.FogEnd = e.OriginalFogEnd
				end
				e.Fullbright = _F
			end
		end
		c.setSpeedEnabled = function(c)
			e.SpeedEnabled = c
			local f = k.Character
			local g = f and f:FindFirstChildOfClass("Humanoid")
			if not g then
				return
			end
			if c then
				if e.LastAppliedSpeed and _ma(g.WalkSpeed - e.LastAppliedSpeed) < 0.15 then
					e.CapturedBaseSpeed = e.CapturedBaseSpeed or (g.WalkSpeed / _mx(e.SpeedMultiplier, 0.01))
				else
					e.CapturedBaseSpeed = g.WalkSpeed
				end
				local c = _mc(_tn(e.SpeedMultiplier) or 1, 1, 5)
				local f = e.CapturedBaseSpeed * c
				g.WalkSpeed = f
				e.LastAppliedSpeed = f
			else
				if e.CapturedBaseSpeed then
					g.WalkSpeed = e.CapturedBaseSpeed
				end
				e.CapturedBaseSpeed = nil
				e.LastAppliedSpeed = nil
			end
		end
		c.applySpeed = function()
			if not e.SpeedEnabled then
				return
			end
			local c = k.Character
			local f = c and c:FindFirstChildOfClass("Humanoid")
			if not f then
				return
			end
			local g = _mc(_tn(e.SpeedMultiplier) or 1, 1, 5)
			if e.LastAppliedSpeed and _ma(f.WalkSpeed - e.LastAppliedSpeed) > 0.2 then
				e.CapturedBaseSpeed = f.WalkSpeed
			end
			if not e.CapturedBaseSpeed then
				e.CapturedBaseSpeed = f.WalkSpeed
			end
			local h = e.CapturedBaseSpeed * g
			if _ma(f.WalkSpeed - h) > 0.05 then
				f.WalkSpeed = h
			end
			e.LastAppliedSpeed = h
		end
		c.setAntiFling = function(f)
			e.AntiFling = f
			if i.antiFlingConn then
				i.antiFlingConn:Disconnect()
				i.antiFlingConn = nil
			end
			if not f then
				return
			end
			i.antiFlingConn = c.track(j.RunService.Heartbeat:Connect(function()
				if not e.AntiFling then
					return
				end
				local c = k.Character
				local f = c and c:FindFirstChild("HumanoidRootPart")
				if not f then
					return
				end
				if f.AssemblyLinearVelocity.Magnitude > 250 or f.AssemblyAngularVelocity.Magnitude > 40 then
					f.AssemblyLinearVelocity = _V3.zero
					f.AssemblyAngularVelocity = _V3.zero
				end
				for c, e in _ip(j.Players:GetPlayers()) do
					if e ~= k and e.Character then
						for c, e in _ip(e.Character:GetDescendants()) do
							if e:IsA("BasePart") then
								e.CanCollide = _F
							end
						end
					end
				end
			end))
		end
		i.freecamYaw, i.freecamPitch, i.freecamPos = 0, 0, nil
		i.freecamSavedSpeed = nil
		i.freecamRmb = _F
		c.setFreecam = function(f)
			e.Freecam = f
			if i.freecamConn then
				i.freecamConn:Disconnect()
				i.freecamConn = nil
			end
			if i.freecamLookConn then
				i.freecamLookConn:Disconnect()
				i.freecamLookConn = nil
			end
			if i.freecamBtnConn then
				i.freecamBtnConn:Disconnect()
				i.freecamBtnConn = nil
			end
			if i.freecamBtnEndConn then
				i.freecamBtnEndConn:Disconnect()
				i.freecamBtnEndConn = nil
			end
			local g = workspace.CurrentCamera
			local h = k.Character
			local l = h and h:FindFirstChildOfClass("Humanoid")
			i.freecamRmb = _F
			if not f then
				if g then
					if i.freecamOldType then
						g.CameraType = i.freecamOldType
					end
					if i.freecamOldSubject then
						g.CameraSubject = i.freecamOldSubject
					end
				end
				if l and i.freecamSavedSpeed then
					l.WalkSpeed = i.freecamSavedSpeed
				end
				i.freecamSavedSpeed = nil
				i.freecamPos = nil
				_pc(function()
					j.UserInputService.MouseBehavior = Enum.MouseBehavior.Default
					j.UserInputService.MouseIconEnabled = _T
				end)
				return
			end
			if l then
				i.freecamSavedSpeed = l.WalkSpeed
				l.WalkSpeed = 0
			end
			if g then
				i.freecamOldType = g.CameraType
				i.freecamOldSubject = g.CameraSubject
				g.CameraType = Enum.CameraType.Scriptable
				i.freecamPos = g.CFrame.Position
				local c = g.CFrame.LookVector
				i.freecamYaw = math.atan2(-c.X, -c.Z)
				i.freecamPitch = math.asin(_mc(c.Y, -1, 1))
			end
			i.freecamBtnConn = c.track(j.UserInputService.InputBegan:Connect(function(c, f)
				if not e.Freecam then
					return
				end
				if c.UserInputType == Enum.UserInputType.MouseButton2 then
					i.freecamRmb = _T
					_pc(function()
						j.UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
						j.UserInputService.MouseIconEnabled = _F
					end)
				end
			end))
			i.freecamBtnEndConn = c.track(j.UserInputService.InputEnded:Connect(function(c)
				if c.UserInputType == Enum.UserInputType.MouseButton2 then
					i.freecamRmb = _F
					_pc(function()
						j.UserInputService.MouseBehavior = Enum.MouseBehavior.Default
						j.UserInputService.MouseIconEnabled = _T
					end)
				end
			end))
			i.freecamConn = c.track(j.RunService.RenderStepped:Connect(function(c)
				if not e.Freecam then
					return
				end
				local f = workspace.CurrentCamera
				if not f then
					return
				end
				f.CameraType = Enum.CameraType.Scriptable
				local g = k.Character
				local h = g and g:FindFirstChildOfClass("Humanoid")
				local l = g and g:FindFirstChild("HumanoidRootPart")
				if h then
					h.WalkSpeed = 0
				end
				if l then
					l.AssemblyLinearVelocity = _V3.zero
					l.AssemblyAngularVelocity = _V3.zero
				end
				if i.freecamRmb then
					_pc(function()
						if j.UserInputService.MouseBehavior ~= Enum.MouseBehavior.LockCenter then
							j.UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
						end
					end)
					local c, f = _pc(function()
						return j.UserInputService:GetMouseDelta()
					end)
					if c and (f and (f.X ~= 0 or f.Y ~= 0)) then
						local c = _tn(e.FreecamSens) or 0.004
						i.freecamYaw = i.freecamYaw - f.X * c
						i.freecamPitch = _mc(i.freecamPitch - f.Y * c, -1.3, 1.3)
					end
				end
				local m = _tn(e.FreecamSpeed) or 40
				local n = (m * (c * 60)) * 0.035
				if j.UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
					n = n * 2.2
				end
				if j.UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
					n = n * 0.35
				end
				local o = _ca(0, i.freecamYaw, 0) * _ca(i.freecamPitch, 0, 0)
				local p = _V3.zero
				if j.UserInputService:IsKeyDown(Enum.KeyCode.W) then
					p = p + o.LookVector
				end
				if j.UserInputService:IsKeyDown(Enum.KeyCode.S) then
					p = p - o.LookVector
				end
				if j.UserInputService:IsKeyDown(Enum.KeyCode.A) then
					p = p - o.RightVector
				end
				if j.UserInputService:IsKeyDown(Enum.KeyCode.D) then
					p = p + o.RightVector
				end
				if j.UserInputService:IsKeyDown(Enum.KeyCode.E) then
					p = p + _vn(0, 1, 0)
				end
				if j.UserInputService:IsKeyDown(Enum.KeyCode.Q) then
					p = p - _vn(0, 1, 0)
				end
				if p.Magnitude > 0 then
					i.freecamPos = (i.freecamPos or f.CFrame.Position) + p.Unit * n
				end
				f.CFrame = _cf(i.freecamPos or f.CFrame.Position) * o
			end))
		end
		c.setNoclip = function(f)
			e.Noclip = f
			if i.noclipConn then
				i.noclipConn:Disconnect()
				i.noclipConn = nil
			end
			if f then
				i.noclipConn = c.track(j.RunService.Stepped:Connect(function()
					local c = k.Character
					if not c then
						return
					end
					for c, e in _ip(c:GetDescendants()) do
						if e:IsA("BasePart") then
							e.CanCollide = _F
						end
					end
				end))
			end
		end
		c.setFly = function(f)
			e.Fly = f
			if i.flyConn then
				i.flyConn:Disconnect()
				i.flyConn = nil
			end
			if i.flyBV then
				i.flyBV:Destroy()
				i.flyBV = nil
			end
			if i.flyBG then
				i.flyBG:Destroy()
				i.flyBG = nil
			end
			local g = k.Character
			if not g then
				return
			end
			local h = g:FindFirstChild("HumanoidRootPart")
			local l = g:FindFirstChildOfClass("Humanoid")
			if not h or not l then
				return
			end
			if f then
				l.PlatformStand = _T
				i.flyBG = _iw("BodyGyro")
				i.flyBG.P = 90000
				i.flyBG.MaxTorque = _vn(9000000000, 9000000000, 9000000000)
				i.flyBG.CFrame = h.CFrame
				i.flyBG.Parent = h
				i.flyBV = _iw("BodyVelocity")
				i.flyBV.MaxForce = _vn(9000000000, 9000000000, 9000000000)
				i.flyBV.Velocity = _V3.zero
				i.flyBV.Parent = h
				i.flyConn = c.track(j.RunService.RenderStepped:Connect(function()
					if not e.Fly or not h.Parent then
						c.setFly(_F)
						return
					end
					local f = workspace.CurrentCamera
					local g = _V3.zero
					local k = e.FlySpeed or 50
					if j.UserInputService:IsKeyDown(Enum.KeyCode.W) then
						g = g + f.CFrame.LookVector
					end
					if j.UserInputService:IsKeyDown(Enum.KeyCode.S) then
						g = g - f.CFrame.LookVector
					end
					if j.UserInputService:IsKeyDown(Enum.KeyCode.A) then
						g = g - f.CFrame.RightVector
					end
					if j.UserInputService:IsKeyDown(Enum.KeyCode.D) then
						g = g + f.CFrame.RightVector
					end
					if j.UserInputService:IsKeyDown(Enum.KeyCode.Space) then
						g = g + _vn(0, 1, 0)
					end
					if j.UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
						g = g - _vn(0, 1, 0)
					end
					if g.Magnitude > 0 then
						g = g.Unit * k
					end
					i.flyBV.Velocity = g
					i.flyBG.CFrame = f.CFrame
				end))
			else
				if l then
					l.PlatformStand = _F
				end
			end
		end
		i.HitboxOrig = {}
		c.restoreHitboxRoot = function(c)
			local e = i.HitboxOrig[c]
			if not e or not c or not c.Parent then
				i.HitboxOrig[c] = nil
				return
			end
			_pc(function()
				c.Size = e.Size
				c.Transparency = e.Transparency
				c.CanCollide = e.CanCollide
				c.Massless = e.Massless
			end)
			i.HitboxOrig[c] = nil
		end
		c.applyHitbox = function()
			if not e.HitboxEnabled then
				return
			end
			local c = _mc(_tn(e.HitboxMultiplier) or 1, 1, 11)
			local f = _vn(2 * c, 2 * c, 1 * c)
			local g = e.HitboxVisible and (e.HitboxTransparency or 0.55) or 1
			for c, h in _ip(j.Players:GetPlayers()) do
				if h ~= k and h.Character then
					local c = h.Character:FindFirstChild("HumanoidRootPart")
					if c and c:IsA("BasePart") then
						if not i.HitboxOrig[c] then
							i.HitboxOrig[c] = {
								Size = c.Size,
								Transparency = c.Transparency,
								CanCollide = c.CanCollide,
								Massless = c.Massless,
							}
						end
						c.Size = f
						c.CanCollide = _F
						c.Massless = _T
						c.Transparency = g
						if e.HitboxVisible and e.HitboxColor then
							_pc(function()
								c.Color = e.HitboxColor
							end)
						end
					end
				end
			end
		end
		c.setHitboxEnabled = function(f)
			e.HitboxEnabled = f
			if i.hitboxConn then
				i.hitboxConn:Disconnect()
				i.hitboxConn = nil
			end
			if f then
				i.hitboxConn = c.track(j.RunService.Heartbeat:Connect(function()
					if e.HitboxEnabled then
						c.applyHitbox()
					end
				end))
				c.applyHitbox()
			else
				for e in _pr(i.HitboxOrig) do
					c.restoreHitboxRoot(e)
				end
				i.HitboxOrig = {}
				for e, f in _ip(j.Players:GetPlayers()) do
					local g = f.Character and f.Character:FindFirstChild("HumanoidRootPart")
					if g then
						c.restoreHitboxRoot(g)
					end
				end
			end
		end
		c.setThirdPerson = function(c)
			e.ThirdPerson = c
			if c then
				e.OriginalCameraMode = k.CameraMode
				e.OriginalMaxZoom = k.CameraMaxZoomDistance
				k.CameraMode = Enum.CameraMode.Classic
				k.CameraMaxZoomDistance = 400
			else
				if e.OriginalCameraMode ~= nil then
					k.CameraMode = e.OriginalCameraMode
				end
				if e.OriginalMaxZoom ~= nil then
					k.CameraMaxZoomDistance = e.OriginalMaxZoom
				end
			end
		end
		c.setAntiBeastSlowness = function(f)
			e.AntiBeastSlowness = f
			if i.beastSlowConn then
				i.beastSlowConn:Disconnect()
				i.beastSlowConn = nil
			end
			if not f then
				return
			end
			local g = nil
			local h = 0
			i.beastSlowConn = c.track(j.RunService.Heartbeat:Connect(function()
				if not e.AntiBeastSlowness then
					return
				end
				local c = k.Character
				if not c or not c:FindFirstChild("BeastPowers") then
					g = nil
					return
				end
				local f = c:FindFirstChildOfClass("Humanoid")
				if not f then
					return
				end
				local h = f.WalkSpeed
				if h <= 0.05 and (g and g > 0.5) then
					f.WalkSpeed = g
					return
				end
				if not g or h >= (g - 0.5) then
					g = h
				end
				if g and h < g * 0.85 then
					f.WalkSpeed = g
				end
			end))
			local l = k.Character and k.Character:FindFirstChildOfClass("Humanoid")
			if l then
				c.track(l.StateChanged:Connect(function(c, e)
					if e == Enum.HumanoidStateType.Landed then
						h = os.clock()
						task.defer(function()
							local c = k.Character
							if not c or not c:FindFirstChild("BeastPowers") then
								return
							end
							local e = c:FindFirstChildOfClass("Humanoid")
							if e and (g and e.WalkSpeed < g * 0.85) then
								e.WalkSpeed = g
							end
						end)
					end
				end))
			end
			c.track(k.CharacterAdded:Connect(function(e)
				_tkw(0.4)
				local f = e:FindFirstChildOfClass("Humanoid")
				if f then
					c.track(f.StateChanged:Connect(function(c, h)
						if h == Enum.HumanoidStateType.Landed then
							task.defer(function()
								if not e:FindFirstChild("BeastPowers") then
									return
								end
								if g and f.WalkSpeed < g * 0.85 then
									f.WalkSpeed = g
								end
							end)
						end
					end))
				end
			end))
		end
		c.setInfJump = function(f)
			e.InfJump = f
			if i.infJumpConn then
				i.infJumpConn:Disconnect()
				i.infJumpConn = nil
			end
			if f then
				i.infJumpConn = c.track(j.UserInputService.JumpRequest:Connect(function()
					local c = k.Character
					local e = c and c:FindFirstChildOfClass("Humanoid")
					if e then
						e:ChangeState(Enum.HumanoidStateType.Jumping)
					end
				end))
			end
		end
		i.PerfMats = {}
		c.setPerformance = function(f)
			if f ~= nil then
				e.PerformanceMode = f == _T
			end
			for c, e in _pr(i.PerfMats) do
				if c and c.Parent then
					_pc(function()
						if _tf(e) == "EnumItem" then
							c.Material = e
							c.CastShadow = _T
						elseif c:IsA("Decal") or c:IsA("Texture") then
							c.Transparency = 0
						end
					end)
				end
			end
			table.clear(i.PerfMats)
			_pc(function()
				(settings()).Rendering.QualityLevel = Enum.QualityLevel.Automatic
			end)
			if not e.PerformanceMode then
				e.ShowLabels = _T
				c.reloadESP(_F)
				return
			end
			e.ShowLabels = _F
			for c, f in _ip(workspace:GetDescendants()) do
				if e.PerfMaterials and (f:IsA("BasePart") and not f:IsDescendantOf(k.Character or workspace)) then
					if not i.PerfMats[f] then
						i.PerfMats[f] = f.Material
					end
					_pc(function()
						f.Material = Enum.Material.SmoothPlastic
						f.Reflectance = 0
						f.CastShadow = _F
					end)
				end
				if
					e.PerfParticles
					and (
						f:IsA("ParticleEmitter")
						or f:IsA("Trail")
						or f:IsA("Beam")
						or f:IsA("Fire")
						or f:IsA("Smoke")
						or f:IsA("Sparkles")
					)
				then
					_pc(function()
						f.Enabled = _F
					end)
				end
				if e.PerfTextures and (f:IsA("Decal") or f:IsA("Texture")) then
					if not i.PerfMats[f] then
						i.PerfMats[f] = _T
					end
					_pc(function()
						f.Transparency = 1
					end)
				end
			end
			_pc(function()
				if e.PerfShadows then
					j.Lighting.GlobalShadows = _F
				end
				if e.PerfLowQuality then
					(settings()).Rendering.QualityLevel = Enum.QualityLevel.Level01
				end
			end)
		end
		c.track(j.RunService.Heartbeat:Connect(function()
			if e.SpeedEnabled then
				c.applySpeed()
			end
		end))
		i.espTimer = 0
		c.track(j.RunService.Heartbeat:Connect(function(f)
			local g = e.PlayersESP
				or e.PCsESP
				or e.PodsESP
				or e.ExitsESP
				or e.LockersESP
				or e.DoorsESP
				or e.VentsESP
				or e.ProgressESP
			if not g then
				return
			end
			i.espTimer = i.espTimer + f
			local h = e.PerformanceMode and 0.35 or 0.12
			if i.espTimer >= h then
				i.espTimer = 0
				c.reloadESP(_F)
			end
		end))
		onCharacter = function(f)
			_tkw(0.35)
			if e.Noclip then
				c.setNoclip(_T)
			end
			if e.Fly then
				c.setFly(_T)
			end
			if e.SpeedEnabled then
				c.setSpeedEnabled(_T)
			end
			if e.HitboxEnabled then
				c.setHitboxEnabled(_T)
			end
		end
		if k.Character then
			onCharacter(k.Character)
		end
		c.track(k.CharacterAdded:Connect(onCharacter))
		i.isGameActive = j.ReplicatedStorage:FindFirstChild("IsGameActive")
		i.gameStatus = j.ReplicatedStorage:FindFirstChild("GameStatus")
		if i.isGameActive then
			c.track(i.isGameActive.Changed:Connect(function()
				p.lastScan = 0
				task.defer(function()
					c.reloadESP(_F)
				end)
			end))
		end
		if i.gameStatus then
			c.track(i.gameStatus.Changed:Connect(function()
				p.lastScan = 0
				task.defer(function()
					c.reloadESP(_F)
				end)
			end))
		end
		c.fireInput = function(e, f, g)
			local h = c.getRemoteEvent and c.getRemoteEvent() or j.ReplicatedStorage:FindFirstChild("RemoteEvent")
			if not h then
				c.err("fireInput", "RemoteEvent missing")
				return _F
			end
			local i, k = _pc(function()
				if g ~= nil then
					h:FireServer("Input", e, f, g)
				else
					h:FireServer("Input", e, f)
				end
			end)
			if not i then
				c.err("fireInput", e, k)
			end
			return i
		end
		c.setMinigameResult = function(c)
			local e = j.ReplicatedStorage:FindFirstChild("RemoteEvent")
			if not e then
				return
			end
			_pc(function()
				e:FireServer("SetPlayerMinigameResult", c)
			end)
		end
		c.statsModule = function()
			return k:FindFirstChild("TempPlayerStatsModule")
		end
		c.readStatValue = function(e)
			local f = c.statsModule()
			if not f then
				return nil
			end
			local g = f:FindFirstChild(e)
			if g and g:IsA("ValueBase") then
				return g.Value
			end
			return c.getStat and c.getStat(k, e) or nil
		end
		c.channelBusy = function()
			if c.readStatValue("DisableInteraction") == _T then
				return _T
			end
			if c.readStatValue("Captured") == _T then
				return _T
			end
			if c.readStatValue("ActionInput") == _T then
				return _T
			end
			local e = c.readStatValue("ActionProgress")
			if _tf(e) == "number" and e > 0.02 then
				return _T
			end
			local f, g = _pc(function()
				local c = k.PlayerGui:FindFirstChild("ScreenGui")
				local e = c and c:FindFirstChild("ProgressBox")
				return e and e.Visible
			end)
			if f and g then
				return _T
			end
			return _F
		end
		c.isBusy = c.channelBusy
		c.getActionProgress = function()
			local e = c.readStatValue("ActionProgress")
			if _tf(e) == "number" then
				return e
			end
			return 0
		end
		interactLock = _F
		c.autoOnce = function(e, f, g)
			if not e then
				return _F
			end
			if interactLock then
				return _F
			end
			if c.channelBusy and c.channelBusy() then
				return _F
			end
			interactLock = _T
			local h = c.fireOpen(e)
			_tks(function()
				local e = os.clock()
				local g = _tn(f) or 5
				while os.clock() - e < g do
					_tkw(0.12)
					local e = c.getActionProgress and c.getActionProgress() or 0
					if e < 0.02 and not (c.channelBusy and c.channelBusy()) then
						break
					end
				end
				interactLock = _F
			end)
			return h and _T or _F
		end
		c.exitUnlocked = function()
			c.scanWorldObjects(_F)
			for c, e in _ip({ 12, 10 }) do
				local f = p._signs[e] or {}
				for c, e in _ip(f) do
					if e.trigger and e.trigger.Name == "ExitDoorTrigger" then
						return _T
					end
				end
			end
			return _F
		end
		c.fireOpen = function(e)
			if not e then
				return _F
			end
			local f = c.getRemoteEvent and c.getRemoteEvent() or j.ReplicatedStorage:FindFirstChild("RemoteEvent")
			if not f then
				c.err("fireOpen", "RemoteEvent missing")
				return _F
			end
			local g = _pc(function()
				f:FireServer("Input", "Trigger", _T, e)
			end)
			local h = _pc(function()
				f:FireServer("Input", "Action", _T)
			end)
			_tkd(0.1, function()
				_pc(function()
					f:FireServer("Input", "Action", _F)
				end)
			end)
			return g and h
		end
		c.nearestEventByTriggerName = function(e, f)
			local g = k.Character and k.Character:FindFirstChild("HumanoidRootPart")
			if not g then
				return nil
			end
			f = f or 80
			c.scanWorldObjects(_F)
			local h = _slw(_ts(e or ""))
			local i, j
			for c, e in _pr(p._signs) do
				for c, e in _ip(e) do
					local k = e.trigger
					if k and (k.Parent and (e.event and (e.event.Parent and e.part))) then
						local c = _slw(k.Name)
						if _sfi(c, h, 1, _T) then
							local c = ((e.part.Position - g.Position)).Magnitude
							if c <= f and (not j or c < j) then
								i, j = e.event, c
							end
						end
					end
				end
			end
			return i
		end
		c.listEventsByTriggerName = function(e, f, g)
			local h = k.Character and k.Character:FindFirstChild("HumanoidRootPart")
			if not h then
				return {}
			end
			f = f or 80
			c.scanWorldObjects(_F)
			local i = _slw(_ts(e or ""))
			local j = {}
			local function l(c)
				for c, e in _ip(c or {}) do
					local k = e.trigger
					if k and (k.Parent and (e.event and (e.event.Parent and e.part))) then
						local c = _slw(k.Name)
						if _sfi(c, i, 1, _T) then
							local c = ((e.part.Position - h.Position)).Magnitude
							if c <= f then
								local f = e.sign
								if g == nil or f == g then
									j[#j + 1] = { event = e.event, trigger = k, part = e.part, dist = c, sign = f }
								end
							end
						end
					end
				end
			end
			if g ~= nil then
				l(p._signs[g])
			else
				for a, b in _pr(p._signs) do
					l(b)
				end
			end
			table.sort(j, function(c, e)
				return c.dist < e.dist
			end)
			return j
		end
		c.autoInteractHold = function(e, f, g, h, i)
			if interactLock or c.channelBusy() then
				return _F
			end
			local j = c.nearestEventBySign(e, g or 80, h)
			if j and j.event then
				return c.autoOnce(j.event, f or 5, i)
			end
			return _F
		end
		c.pulseTriggerNear = function(e, f)
			if interactLock or c.channelBusy() then
				return _F
			end
			local g = k.Character and k.Character:FindFirstChild("HumanoidRootPart")
			if not g then
				return _F
			end
			f = f or 80
			c.scanWorldObjects(_F)
			local h, i
			for c, j in _pr(p._signs) do
				for c, j in _ip(j) do
					if j.event and (j.part and j.trigger) then
						local c = _slw(j.trigger.Name .. (" " .. (j.trigger.Parent and j.trigger.Parent.Name or "")))
						local k = _F
						for e, f in _ip(e) do
							if _sfi(c, f, 1, _T) then
								k = _T
								break
							end
						end
						if k then
							local c = ((g.Position - j.part.Position)).Magnitude
							if c <= f and (not i or c < i) then
								h, i = j.event, c
							end
						end
					end
				end
			end
			if not h then
				return _F
			end
			return c.autoOnce(h, 5, "pulseNear")
		end
		i.autoHackCd = 0
		i.autoHackOurs = _F
		i.pcEventCache, i.pcEventCacheAt = nil, 0
		c.cachedComputerEvent = function(e)
			local f = os.clock()
			if not i.pcEventCache or (f - i.pcEventCacheAt) > 2.5 then
				local g = c.listEventsByTriggerName("ComputerTrigger", e or 80, 20)
				i.pcEventCache = g[1] and g[1].event or nil
				i.pcEventCacheAt = f
			end
			return i.pcEventCache
		end
		c.setMassPCRepair = function(c)
			e.MassPCRepair = _F
		end
		c.setAutoHack = function(f)
			e.AutoHack = f
			e.AutoHackActive = _F
			c.ensureInputHook()
			if i.autoHackConn then
				i.autoHackConn:Disconnect()
				i.autoHackConn = nil
			end
			i.autoHackCd = 0
			i.autoHackOurs = _F
			i.pcEventCache, i.pcEventCacheAt = nil, 0
			if not f then
				return
			end
			i.autoHackConn = c.track(j.RunService.Heartbeat:Connect(function(f)
				if not e.AutoHack then
					return
				end
				i.autoHackCd = i.autoHackCd - f
				if i.autoHackCd > 0 then
					return
				end
				local g = c.getActionProgress()
				local h = _F
				_pc(function()
					local e = c.readStatValue("ActionEvent")
					if _tf(e) == "Instance" and (e.Parent and _sfi(_slw(e.Parent.Name), "computertrigger")) then
						h = g > 0.02
					elseif g > 0.02 and i.autoHackOurs then
						h = _T
					end
				end)
				if h then
					c.setMinigameResult(_T)
					i.autoHackOurs = _T
					e.AutoHackActive = _T
					i.autoHackCd = 4
					return
				end
				if c.channelBusy() then
					i.autoHackCd = 0.5
					return
				end
				e.AutoHackActive = _F
				i.autoHackOurs = _F
				local j = c.cachedComputerEvent(80)
				if j and os.clock() - i.lastFireOpen >= 3 then
					if c.fireOpen(j) then
						i.autoHackOurs = _T
						e.AutoHackActive = _T
						i.lastFireOpen = os.clock()
					end
				end
				i.autoHackCd = 2
			end))
		end
		i.noScConn, i.noScCd = nil, 0
		i.noScStartedAt = 0
		i.noScBusy = _F
		i.noScLastEv = nil
		i.noScAllowCancel = _F
		c.isOnComputer = function()
			local e = c.getActionProgress and c.getActionProgress() or 0
			local f = c.readStatValue("ActionEvent")
			if _tf(f) == "Instance" and f.Parent then
				local c = _slw(f.Parent.Name or "")
				if _sfi(c, "exit") or (_sfi(c, "doortrigger") and not _sfi(c, "computer")) then
					return _F, nil
				end
				if _sfi(c, "computertrigger") then
					if _tf(e) == "number" and e > 0.02 then
						i.noScLastEv = f
						return _T, f
					end
				end
			end
			local g = c.readStatValue("CurrentAnimation")
			if g == "Typing" and (_tf(e) == "number" and e > 0.02) then
				if _tf(f) == "Instance" and (f.Parent and _sfi(_slw(f.Parent.Name or ""), "computertrigger")) then
					i.noScLastEv = f
					return _T, f
				end
				if _tf(i.noScLastEv) == "Instance" and i.noScLastEv.Parent then
					local c = _slw(i.noScLastEv.Parent and i.noScLastEv.Parent.Name or "")
					if _sfi(c, "computertrigger") then
						return _T, i.noScLastEv
					end
				end
			end
			return _F, nil
		end
		c.setNoSkillCheckRepair = function(f)
			e.NoSkillCheckRepair = f == _T
			if i.noScConn then
				i.noScConn:Disconnect()
				i.noScConn = nil
			end
			i.noScStartedAt = 0
			i.noScBusy = _F
			i.noScAllowCancel = _F
			if not f then
				return
			end
			c.ensureInputHook()
			local g = function()
				return c.getRemoteEvent and c.getRemoteEvent() or j.ReplicatedStorage:FindFirstChild("RemoteEvent")
			end
			i.noScConn = c.track(j.RunService.Heartbeat:Connect(function(f)
				if not e.NoSkillCheckRepair then
					return
				end
				if i.noScBusy then
					return
				end
				i.noScCd = (i.noScCd or 0) - f
				if i.noScCd > 0 then
					return
				end
				local h, j = c.isOnComputer()
				if h and _tf(j) == "Instance" then
					i.noScLastEv = j
				end
				if not h then
					i.noScStartedAt = 0
					i.noScCd = 0.25
					return
				end
				if i.noScStartedAt == 0 then
					i.noScStartedAt = os.clock()
					i.noScCd = 0.35
					return
				end
				local k = os.clock() - i.noScStartedAt
				if k < 6.5 then
					i.noScCd = 0.3
					return
				end
				local l, m = c.isOnComputer()
				if not l then
					i.noScStartedAt = 0
					i.noScCd = 0.3
					return
				end
				local n = g()
				local o = m or i.noScLastEv or j
				if _tf(o) ~= "Instance" or not o.Parent then
					i.noScStartedAt = 0
					i.noScCd = 0.5
					return
				end
				local p = _slw(o.Parent.Name or "")
				if not _sfi(p, "computertrigger") then
					i.noScStartedAt = 0
					i.noScCd = 0.5
					return
				end
				i.noScBusy = _T
				_tks(function()
					i.noScAllowCancel = _T
					_pc(function()
						if n and o then
							n:FireServer("Input", "Trigger", _F, o)
						end
						if n then
							n:FireServer("Input", "Action", _F)
						end
					end)
					_pc(function()
						if n then
							n:FireServer("Input", "Crawl", _T)
						end
					end)
					_tkw(0.3)
					_pc(function()
						if n then
							n:FireServer("Input", "Crawl", _F)
						end
					end)
					i.noScAllowCancel = _F
					_tkw(0.15)
					if _tf(o) == "Instance" and o.Parent then
						c.fireOpen(o)
					end
					i.noScStartedAt = os.clock()
					i.noScBusy = _F
					i.noScCd = 0.6
				end)
				i.noScCd = 1.5
			end))
		end
		i.hideAnimConn = nil
		c.setWalkawayHideAnim = function(f)
			e.WalkawayHideAnim = f == _T
			if i.hideAnimConn then
				i.hideAnimConn:Disconnect()
				i.hideAnimConn = nil
			end
			if not f then
				return
			end
			i.hideAnimConn = c.track(j.RunService.Heartbeat:Connect(function()
				if not e.WalkawayHideAnim then
					return
				end
				_pc(function()
					local c = k:FindFirstChild("TempPlayerStatsModule")
					local e = c and c:FindFirstChild("CurrentAnimation")
					if e and e:IsA("ValueBase") then
						local c = _ts(e.Value or "")
						if
							c ~= ""
							and (
								c == "Typing"
								or c == "Repair"
								or c == "Hacking"
								or _sfi(_slw(c), "typ")
								or _sfi(_slw(c), "repair")
							)
						then
							e.Value = ""
						end
					end
				end)
			end))
		end
		c.podHasCaptive = function(c)
			local e = c
			if e and e.Name == "Event" then
				e = e.Parent
			end
			if not e then
				return _F
			end
			local f = e.Parent or e
			local g = (f and f:FindFirstChild("CapturedTorso", _T))
				or e:FindFirstChild("CapturedTorso")
				or (f and f:FindFirstChild("CapturedTorso"))
			if not g then
				return _F
			end
			if g:IsA("ObjectValue") then
				return g.Value ~= nil
			end
			if g:IsA("ValueBase") then
				return g.Value ~= nil and (g.Value ~= _F and g.Value ~= 0)
			end
			return _F
		end
		c.setAutoSaveTeammates = function(f)
			e.AutoSaveTeammates = f
			if autoSaveTeamConn then
				autoSaveTeamConn:Disconnect()
				autoSaveTeamConn = nil
			end
			autoSaveTeamCd = 0
			if not f then
				return
			end
			autoSaveTeamConn = c.track(j.RunService.Heartbeat:Connect(function(f)
				if not e.AutoSaveTeammates then
					return
				end
				autoSaveTeamCd = (autoSaveTeamCd or 0) - f
				if autoSaveTeamCd > 0 or interactLock or c.channelBusy() then
					return
				end
				if c.readStatValue("IsBeast") == _T then
					return
				end
				local g = _tn(e.AutoSaveRange) or 40
				if e.InstantFree then
					g = _mn(g, 14)
				end
				local h = c.listEventsByTriggerName("PodTrigger", g, 31)
				if #h == 0 then
					h = c.listEventsByTriggerName("PodTrigger", g, nil)
				end
				local i
				for e, f in _ip(h) do
					if f.event and c.podHasCaptive(f.trigger or f.event.Parent) then
						i = f.event
						break
					end
				end
				if not i then
					c.scanWorldObjects(_F)
					local e = k.Character and k.Character:FindFirstChild("HumanoidRootPart")
					if e then
						for f, h in _ip(p.pods or {}) do
							local j = h:FindFirstChild("PodTrigger", _T)
							local k = j and j:FindFirstChild("Event")
							if k and c.podHasCaptive(j) then
								local c = j:IsA("BasePart") and j or j:FindFirstChildWhichIsA("BasePart", _T)
								local f = c and ((e.Position - c.Position)).Magnitude or 999
								if f <= g then
									i = k
									break
								end
							end
						end
					end
				end
				if not i then
					autoSaveTeamCd = 1.5
					return
				end
				local j = c.autoOnce(i, 5, "AutoSaveTeammates")
				autoSaveTeamCd = j and 2.5 or 1.2
			end))
		end
		i.autoIntConn, i.autoIntCd = nil, 0
		i.doorCooldown = {}
		i.doorListCache, i.doorListAt = {}, 0
		c.setAutoInteractLoop = function()
			if i.autoIntConn then
				if not e.AutoInteractEnabled then
					i.autoIntConn:Disconnect()
					i.autoIntConn = nil
				end
				return
			end
			if not e.AutoInteractEnabled then
				return
			end
			i.autoIntConn = c.track(j.RunService.Heartbeat:Connect(function(f)
				if e.AutoInteractEnabled == _F then
					return
				end
				if not e.AutoInteractDoors and not e.AutoInteractPods then
					return
				end
				i.autoIntCd = i.autoIntCd - f
				if i.autoIntCd > 0 then
					return
				end
				if c.channelBusy() or interactLock then
					i.autoIntCd = 0.4
					return
				end
				local g = _tn(e.AutoInteractRange) or 40
				local h = _F
				local j = os.clock()
				if e.AutoInteractDoors then
					if j - i.doorListAt > 1.5 then
						i.doorListCache = c.listEventsByTriggerName("DoorTrigger", g, 10)
						i.doorListAt = j
					end
					for e, f in _ip(i.doorListCache) do
						if f.dist and f.dist > g then
						elseif j >= (i.doorCooldown[f.event] or 0) then
							if c.fireOpen(f.event) then
								i.doorCooldown[f.event] = j + 4
								h = _T
								break
							end
						end
					end
				end
				if (not h) and e.AutoInteractPods then
					local e = c.nearestEventByTriggerName("PodTrigger", g)
					if e then
						h = c.fireOpen(e) and _T or _F
					end
				end
				i.autoIntCd = h and 1.4 or 0.55
			end))
		end
		i.autoTPExitConn, i.tpExitCd = nil, 0
		c.setAutoTPExit = function(c)
			e.AutoTPExit = _F
		end
		c.setBeastSilentSwing = function(c)
			e.BeastSilentSwing = _F
		end
		i.autoPodConn, i.autoPodCd = nil, 0
		c.setBeastAutoPod = function(f)
			e.BeastAutoPod = f
			if i.autoPodConn then
				i.autoPodConn:Disconnect()
				i.autoPodConn = nil
			end
			if not f then
				return
			end
			local g = _F
			i.autoPodConn = c.track(j.RunService.Heartbeat:Connect(function(f)
				if not e.BeastAutoPod or g then
					return
				end
				i.autoPodCd = (i.autoPodCd or 0) - f
				if i.autoPodCd > 0 then
					return
				end
				local h = k.Character
				if not h or not h:FindFirstChild("BeastPowers") then
					return
				end
				local j = h:FindFirstChild("CarriedTorso")
				if not j or not j.Value then
					return
				end
				local l = h:FindFirstChild("HumanoidRootPart")
				if not l then
					return
				end
				local m = c.listEventsByTriggerName("PodTrigger", 200, 30)
				local n, o, p
				for e, f in _ip(m) do
					if f.event and (f.part and not c.podHasCaptive(f.trigger or f.event.Parent)) then
						local c = ((l.Position - f.part.Position)).Magnitude
						if not p or c < p then
							n, o, p = f.event, f.part, c
						end
					end
				end
				if not n or not o then
					i.autoPodCd = 1
					return
				end
				g = _T
				local q = l.CFrame
				_tks(function()
					_pc(function()
						l.CFrame = o.CFrame + _vn(0, 2.5, 0)
						_tkw(0.15)
						c.fireOpen(n)
						_tkw(0.55)
						if l and l.Parent then
							l.CFrame = q
						end
					end)
					g = _F
					i.autoPodCd = 2
				end)
			end))
		end
		i.naturalJumpPower, i.naturalJumpHeight = nil, nil
		i.naturalJumpChar = nil
		c.captureNaturalJump = function(c, f)
			if not c then
				return
			end
			if i.naturalJumpChar ~= f then
				i.naturalJumpPower, i.naturalJumpHeight = nil, nil
				i.naturalJumpChar = f
			end
			if i.naturalJumpPower == nil and not e.JumpBoost then
				i.naturalJumpPower = c.JumpPower
				_pc(function()
					i.naturalJumpHeight = c.JumpHeight
				end)
			end
		end
		c.applyJumpBoostToHumanoid = function(c, f)
			if not c then
				return
			end
			_pc(function()
				if e.JumpBoost then
					if i.naturalJumpChar ~= f then
						i.naturalJumpPower, i.naturalJumpHeight = nil, nil
						i.naturalJumpChar = f
					end
					if i.naturalJumpPower == nil then
						i.naturalJumpPower = c.JumpPower
						_pc(function()
							i.naturalJumpHeight = c.JumpHeight
						end)
					end
					local g = _tn(e.JumpBoostPower) or 50
					c.UseJumpPower = _T
					c.JumpPower = g
					c.JumpHeight = g / 7.5
				else
					if i.naturalJumpPower ~= nil then
						c.UseJumpPower = _T
						c.JumpPower = i.naturalJumpPower
						if i.naturalJumpHeight ~= nil then
							c.JumpHeight = i.naturalJumpHeight
						end
					end
				end
			end)
		end
		if i.moveExtraConn then
			_pc(function()
				i.moveExtraConn:Disconnect()
			end)
			i.moveExtraConn = nil
		end
		i.moveExtraConn = c.track(j.RunService.Stepped:Connect(function()
			local f = k.Character
			local g = f and f:FindFirstChildOfClass("Humanoid")
			if not g then
				return
			end
			if e.JumpBoost then
				c.applyJumpBoostToHumanoid(g, f)
			else
				c.captureNaturalJump(g, f)
			end
		end))
		c.setJumpBoost = function(f)
			e.JumpBoost = f == _T
			local g = k.Character
			local h = g and g:FindFirstChildOfClass("Humanoid")
			c.applyJumpBoostToHumanoid(h, g)
		end
		c.setJumpBoostPower = function(f)
			local g = _tn(f)
			if g then
				e.JumpBoostPower = g
			end
			if e.JumpBoost then
				local e = k.Character
				local f = e and e:FindFirstChildOfClass("Humanoid")
				c.applyJumpBoostToHumanoid(f, e)
			end
		end
		c.setClassicCamera = function(c)
			e.ClassicCamera = c
			if c then
				e.OriginalCameraMode = e.OriginalCameraMode or k.CameraMode
				k.CameraMode = Enum.CameraMode.Classic
				k.CameraMaxZoomDistance = _mx(k.CameraMaxZoomDistance, 120)
			end
		end
		i.afkAccum = 0
		c.setAntiAFK = function(f)
			e.AntiAFK = f == _T
			if i.afkConn then
				c.safeDisconnect(i.afkConn)
				i.afkConn = nil
			end
			i.afkAccum = 0
			if not e.AntiAFK then
				return
			end
			i.afkConn = c.track(j.RunService.Heartbeat:Connect(function(c)
				if not e.AntiAFK then
					return
				end
				i.afkAccum = i.afkAccum + (c or 0)
				if i.afkAccum < 45 then
					return
				end
				i.afkAccum = 0
				_pc(function()
					local c = game:GetService("VirtualUser")
					c:CaptureController()
					c:ClickButton2(_v2())
				end)
			end))
		end
		i.seerConn, i.seerCd = nil, 0
		c.setAntiSeerAutoHide = function(f)
			e.AntiSeerAutoHide = f
			if i.seerConn then
				i.seerConn:Disconnect()
				i.seerConn = nil
			end
			if not f then
				return
			end
			local function g()
				local f = k.Character
				local g = f and f:FindFirstChild("HumanoidRootPart")
				if not g then
					return
				end
				local h = g.CFrame
				c.scanWorldObjects(_F)
				local j, l
				for c, e in _ip(p.lockers or {}) do
					local f = e:IsA("BasePart") and e or e:FindFirstChildWhichIsA("BasePart", _T)
					if f then
						local c = ((g.Position - f.Position)).Magnitude
						if not l or c < l then
							j, l = f, c
						end
					end
				end
				if j then
					g.CFrame = j.CFrame + _vn(0, 1, 0)
					_pc(function()
						c.pulseTriggerNear({ "locker", "cabinet", "closet" }, 12)
					end)
					i.seerCd = 6
					_tkd(5, function()
						if not e.AntiSeerAutoHide then
							return
						end
						local c = k.Character
						local f = c and c:FindFirstChild("HumanoidRootPart")
						if f then
							f.CFrame = h
						end
					end)
				else
					i.seerCd = 2
				end
			end
			local h = j.ReplicatedStorage:FindFirstChild("WarningEvent")
			if h and (h:IsA("RemoteEvent") or h:IsA("BindableEvent")) then
				if h:IsA("RemoteEvent") then
					i.seerConn = c.track(h.OnClientEvent:Connect(function(...)
						if not e.AntiSeerAutoHide then
							return
						end
						if i.seerCd and i.seerCd > 0 then
							return
						end
						g()
					end))
				else
					i.seerConn = c.track(h.Event:Connect(function(...)
						if not e.AntiSeerAutoHide then
							return
						end
						g()
					end))
				end
			else
				i.seerConn = c.track(j.RunService.Heartbeat:Connect(function(f)
					if not e.AntiSeerAutoHide then
						return
					end
					i.seerCd = (i.seerCd or 0) - f
					if (i.seerCd or 0) > 0 then
						return
					end
					local h = j.ReplicatedStorage:FindFirstChild("WarningEvent")
					if h and h:IsA("RemoteEvent") then
						if i.seerConn then
							i.seerConn:Disconnect()
						end
						i.seerConn = c.track(h.OnClientEvent:Connect(function()
							if e.AntiSeerAutoHide then
								g()
							end
						end))
					end
					i.seerCd = 2
				end))
			end
		end
		i.streamerNameTracked = {}
		i.streamerLevelTracked = {}
		i.streamerLastName = nil
		c.applyStreamerSpoof = function()
			_pc(function()
				local f = k:FindFirstChild("PlayerGui")
				if not f then
					return
				end
				local g = f:FindFirstChild("ScreenGui")
				if not g then
					return
				end
				local h = e.CustomName
				local j = e.CustomLevel
				local l = type(h) == "string" and h ~= ""
				if e._StreamerRealName == nil then
					e._StreamerRealName = k.DisplayName or k.Name
				end
				local m = e._StreamerRealName or k.DisplayName or k.Name
				local n = nil
				local o = k:FindFirstChild("SavedPlayerStatsModule")
				local p = o and o:FindFirstChild("Level")
				if p and p:IsA("ValueBase") then
					n = p.Value
					e._StreamerRealLevel = n
				else
					n = e._StreamerRealLevel
				end
				local q = _F
				local r = nil
				if j ~= nil and _ts(j) ~= "" then
					local a = _tn(j)
					r = a ~= nil and _ts(a) or _ts(j)
					q = _T
				end
				local function s(c)
					c = _ts(c or "")
					if c == "" then
						return _F
					end
					if c == k.Name or c == k.DisplayName or c == m then
						return _T
					end
					if i.streamerLastName and c == i.streamerLastName then
						return _T
					end
					if l and c == h then
						return _T
					end
					return _F
				end
				local t = g:FindFirstChild("PlayerNamesFrame")
				if t then
					local c = t:FindFirstChild(k.Name .. "PlayerFrame")
					if not c and k.DisplayName then
						c = t:FindFirstChild(k.DisplayName .. "PlayerFrame")
					end
					if not c then
						for e, f in _ip(t:GetChildren()) do
							if _tf(f.Name) == "string" and _ssb(f.Name, -11) == "PlayerFrame" then
								local e = _ssb(f.Name, 1, #f.Name - 12691021 % 746530)
								if e == k.Name or e == k.DisplayName or e == m then
									c = f
									break
								end
								local g = f:FindFirstChild("NameLabel")
								if g and s(g.Text) then
									c = f
									break
								end
							end
						end
					end
					if c then
						local e = c:FindFirstChild("NameLabel")
						if e and (e:IsA("TextLabel") or e:IsA("TextButton")) then
							e.Text = l and h or m
						end
						local f = c:FindFirstChild("LevelLabel")
						if f and f:IsA("TextLabel") then
							if q then
								f.Text = r
							elseif n ~= nil then
								f.Text = _ts(n)
							end
						end
					end
				end
				local u = g:FindFirstChild("RoundBar")
				local v = u and u:FindFirstChild("StatusBars")
				if v then
					for c = 1, 4, 1 do
						local e = v:FindFirstChild("SurvivorCell" .. c)
						if e then
							local c = e:FindFirstChild("NameLabel")
							if c and (c:IsA("TextLabel") or c:IsA("TextButton")) then
								if s(c.Text) then
									c.Text = l and h or m
								end
							end
						end
					end
				end
				local w = c.readStatValue and c.readStatValue("IsBeast") == _T
				if w and u then
					local c = u:FindFirstChild("RoundInfo")
					local e = c and c:FindFirstChild("BeastCell")
					if e then
						local c = e:FindFirstChild("NameLabel")
						if c and (c:IsA("TextLabel") or c:IsA("TextButton")) then
							c.Text = l and h or m
						end
					end
				end
				i.streamerLastName = l and h or m
				if e.HideBars then
					for c, e in _ip({ "BeastPowerBar", "ProgressBox", "ActionBox" }) do
						local g = f:FindFirstChild(e, _T)
						if g and g:IsA("GuiObject") then
							g.Visible = _F
						end
					end
				end
			end)
		end
		c.setStreamerLoop = function(e)
			if i.streamerConn then
				i.streamerConn:Disconnect()
				i.streamerConn = nil
			end
			if not e then
				return
			end
			i.streamerConn = c.track(j.RunService.Heartbeat:Connect(function()
				c.applyStreamerSpoof()
			end))
			local f = k:FindFirstChild("PlayerGui")
			if f then
				c.track(f.DescendantAdded:Connect(function()
					task.defer(c.applyStreamerSpoof)
				end))
			end
		end
		c.setStreamerLoop(_T)
		c.err = function(...) end
		c.log = function(...) end
		c.getRemoteEvent = function()
			return j.ReplicatedStorage:FindFirstChild("RemoteEvent")
		end
		c.getTempStats = function(c)
			c = c or k
			local e = c and c:FindFirstChild("TempPlayerStatsModule")
			if not e then
				return nil
			end
			local f, g = _pc(require, e)
			if f then
				return g
			end
			return nil
		end
		c.getStat = function(e, f)
			local g = c.getTempStats(e)
			if not g then
				return nil
			end
			local h, i = _pc(function()
				if g.GetValue then
					return g.GetValue(f)
				end
				if g.Get then
					local c = g.Get(f)
					if _tf(c) == "Instance" and c:IsA("ValueBase") then
						return c.Value
					end
					return c
				end
				return nil
			end)
			if h then
				return i
			end
			return nil
		end
		c.getHammerEvent = function()
			local c = k.Character
			if not c then
				return nil
			end
			local e = c:FindFirstChild("Hammer")
			if not e then
				for c, f in _ip(c:GetChildren()) do
					if f:IsA("Tool") and f:FindFirstChild("HammerEvent") then
						e = f
						break
					end
				end
			end
			if not e then
				return nil
			end
			return e:FindFirstChild("HammerEvent"), e
		end
		c.findTriggersBySign = function(e, f)
			local g = k.Character and k.Character:FindFirstChild("HumanoidRootPart")
			if not g then
				return {}
			end
			f = f or 12
			if (not p._signs or not next(p._signs)) or (os.clock() - (p.lastScan or 0)) > 5 then
				c.scanWorldObjects(_T)
			end
			local h = {}
			local i = p._signs[e] or {}
			for c, e in _ip(i) do
				if e.part and (e.part.Parent and (e.event and e.event.Parent)) then
					local c = ((e.part.Position - g.Position)).Magnitude
					if c <= f then
						_tin(h, { trigger = e.trigger, part = e.part, event = e.event, dist = c, sign = e.sign })
					end
				end
			end
			table.sort(h, function(c, e)
				return c.dist < e.dist
			end)
			return h
		end
		c.fireInteract = function(e, f)
			if not e or not e.event then
				return _F
			end
			if c.channelBusy() then
				return _F
			end
			return c.autoOnce(e.event, 5, f)
		end
		i.freeConn, i.freeCd = nil, 0
		c.setInstantFree = function(f)
			e.InstantFree = f
			if i.freeConn then
				i.freeConn:Disconnect()
				i.freeConn = nil
			end
			i.freeCd = 0
			if not f then
				return
			end
			i.freeConn = c.track(j.RunService.Heartbeat:Connect(function(f)
				if not e.InstantFree then
					return
				end
				i.freeCd = i.freeCd - f
				if i.freeCd > 0 or interactLock or c.channelBusy() then
					return
				end
				if c.readStatValue("IsBeast") == _T then
					return
				end
				local g = c.listEventsByTriggerName("PodTrigger", 12, 31)
				local h = g[1] and g[1].event or c.nearestEventByTriggerName("PodTrigger", 12)
				if not h then
					i.freeCd = 0.6
					return
				end
				if not c.podHasCaptive(h.Parent) then
					i.freeCd = 0.6
					return
				end
				local j = c.autoOnce(h, 5, "InstantFree")
				i.freeCd = j and 2 or 0.7
			end))
		end
		i.exitConn, i.exitCd = nil, 0
		i.exitAreaCache, i.exitAreaCacheAt = nil, 0
		c.getExitArea = function(e)
			c.scanWorldObjects(_F)
			local f, g = nil, nil
			for c, h in _ip(p.exits or {}) do
				local i = h:FindFirstChild("ExitArea", _T)
				if i and i:IsA("BasePart") then
					if e then
						local c = ((i.Position - e)).Magnitude
						if not g or c < g then
							f, g = i, c
						end
					else
						return i
					end
				end
			end
			return f
		end
		c.setAutoExit = function(f)
			e.AutoExit = f
			if i.exitConn then
				i.exitConn:Disconnect()
				i.exitConn = nil
			end
			i.exitCd = 0
			local g = nil
			local h = nil
			local l = {}
			if not f then
				return
			end
			i.exitConn = c.track(j.RunService.Heartbeat:Connect(function(f)
				if not e.AutoExit then
					return
				end
				i.exitCd = (i.exitCd or 0) - f
				if i.exitCd > 0 then
					return
				end
				if c.readStatValue("IsBeast") == _T then
					g = nil
					i.exitTriggerGoneAt = nil
					i.exitCd = 1.5
					return
				end
				local j = k.Character and k.Character:FindFirstChild("HumanoidRootPart")
				if not j then
					return
				end
				c.scanWorldObjects(_F)
				local m = _F
				local n, o
				for c, e in _ip({ 12, 10 }) do
					for c, e in _ip(p._signs[e] or {}) do
						if e.trigger and (e.trigger.Name == "ExitDoorTrigger" and e.event) then
							if not l[e.event] then
								m = _T
								n = e.event
								o = e.trigger
								if e.part then
									h = e.part.Position
								end
								break
							end
						end
					end
					if m then
						break
					end
				end
				if m and n then
					if not g then
						c.fireOpen(n)
						g = os.clock()
						i.exitTriggerGoneAt = nil
						i.activeExitEv = n
					elseif (os.clock() - g) > 1.5 then
						c.fireOpen(n)
					end
					if o and o.Parent then
						if o:IsA("BasePart") then
							h = o.Position
						end
					end
					i.exitCd = 0.35
					return
				end
				if g and i.activeExitEv then
					if not i.exitTriggerGoneAt then
						i.exitTriggerGoneAt = os.clock()
					end
					local e = os.clock() - i.exitTriggerGoneAt
					local f = os.clock() - g
					if e >= 2 and f >= 6.5 then
						local e = c.getExitArea(h or j.Position)
						if e then
							j.CFrame = e.CFrame + _vn(0, 2, 0)
							l[i.activeExitEv] = _T
							g = nil
							i.exitTriggerGoneAt = nil
							i.activeExitEv = nil
							i.exitCd = 4
							return
						end
						i.exitCd = 0.4
						return
					end
					i.exitCd = 0.25
					return
				end
				g = nil
				i.exitTriggerGoneAt = nil
				i.activeExitEv = nil
				i.exitCd = 1
			end))
		end
		i.beastCrawlConn = nil
		c.setBeastCrawl = function(f)
			e.BeastCrawl = f == _T
			if i.beastCrawlConn then
				i.beastCrawlConn:Disconnect()
				i.beastCrawlConn = nil
			end
			if not f then
				_pc(function()
					local e = k:FindFirstChild("TempPlayerStatsModule")
					local f = e and e:FindFirstChild("DisableCrawl")
					if f and f:IsA("ValueBase") then
						local e = c.readStatValue and c.readStatValue("IsBeast") == _T
						if e then
							f.Value = _T
						end
					end
				end)
				return
			end
			i.beastCrawlConn = c.track(j.RunService.Heartbeat:Connect(function()
				if not e.BeastCrawl then
					return
				end
				local c = k:FindFirstChild("TempPlayerStatsModule")
				local f = c and c:FindFirstChild("DisableCrawl")
				if f and (f:IsA("ValueBase") and f.Value == _T) then
					_pc(function()
						f.Value = _F
					end)
				end
			end))
		end
		c.setAntiRagdoll = function(f)
			e.AntiRagdoll = f
			if ragdollConn then
				ragdollConn:Disconnect()
				ragdollConn = nil
			end
			if not f then
				return
			end
			local g = 0
			ragdollConn = c.track(j.RunService.Heartbeat:Connect(function()
				if not e.AntiRagdoll then
					return
				end
				local f = k.Character
				local h = f and f:FindFirstChildOfClass("Humanoid")
				if not h then
					return
				end
				local i = c.getStat(k, "Ragdoll")
				if i == nil then
					local c = k:FindFirstChild("TempPlayerStatsModule")
					if c then
						_pc(function()
							local e = require(c)
							if e.Get then
								local c = e.Get("Ragdoll")
								if _tf(c) == "Instance" and c:IsA("ValueBase") then
									i = c.Value
								end
							end
						end)
					end
				end
				local j = h:GetState()
				local l = (i == _T) or j == Enum.HumanoidStateType.Physics or j == Enum.HumanoidStateType.FallingDown
				if l then
					local e, f = _pc(function()
						h.PlatformStand = _F
						h.JumpPower = 36
						h.WalkSpeed = _mx(h.WalkSpeed, 16)
						h:ChangeState(Enum.HumanoidStateType.GettingUp)
						for a, b in _ip(h:GetPlayingAnimationTracks()) do
							b:AdjustSpeed(1)
						end
					end)
					if not e and os.clock() - g > 2 then
						g = os.clock()
						c.err("AntiRagdoll", f)
					end
				end
			end))
		end
		i.auraConn, i.auraCd = nil, 0
		c.setHitAura = function(f)
			e.HitAura = f
			if i.auraConn then
				i.auraConn:Disconnect()
				i.auraConn = nil
			end
			i.auraCd = 0
			if not f then
				return
			end
			local g = 0
			i.auraConn = c.track(j.RunService.Heartbeat:Connect(function(f)
				if not e.HitAura then
					return
				end
				i.auraCd = i.auraCd - f
				if i.auraCd > 0 then
					return
				end
				local h = c.getHammerEvent()
				if not h then
					g = g + f
					if g > 3 then
						g = 0
						c.err("HitAura", "HammerEvent not found (equip Hammer / be beast)")
					end
					return
				end
				g = 0
				local l = k.Character and k.Character:FindFirstChild("HumanoidRootPart")
				if not l then
					return
				end
				local m = _mc(_tn(e.HitAuraRange) or 8, 1, 12)
				local n, o = nil, m + 1
				for e, f in _ip(j.Players:GetPlayers()) do
					if f ~= k and f.Character then
						if c.getStat(f, "Ragdoll") == _T then
						else
							local c = f.Character:FindFirstChild("Left Arm")
								or f.Character:FindFirstChild("Torso")
								or f.Character:FindFirstChild("UpperTorso")
								or f.Character:FindFirstChild("HumanoidRootPart")
							if c then
								local e = ((c.Position - l.Position)).Magnitude
								if e <= m and e < o then
									n, o = c, e
								end
							end
						end
					end
				end
				if n then
					local e, f = _pc(function()
						h:FireServer("HammerClick", _T)
						h:FireServer("HammerHit", n)
					end)
					if not e then
						c.err("HitAura", f)
					end
					i.auraCd = 0.12
				else
					i.auraCd = 0.05
				end
			end))
		end
		i.tieConn, i.tieCd = nil, 0
		i.tieDone = {}
		c.setAutoTie = function(f)
			e.AutoTie = f
			if i.tieConn then
				i.tieConn:Disconnect()
				i.tieConn = nil
			end
			i.tieCd = 0
			table.clear(i.tieDone)
			if not f then
				return
			end
			i.tieConn = c.track(j.RunService.Heartbeat:Connect(function(f)
				if not e.AutoTie then
					return
				end
				i.tieCd = i.tieCd - f
				if i.tieCd > 0 then
					return
				end
				local g = c.getHammerEvent()
				if not g then
					return
				end
				local h = k.Character and k.Character:FindFirstChild("HumanoidRootPart")
				if not h then
					return
				end
				local l = _mc(_tn(e.AutoTieRange) or 10, 1, 30)
				local m = os.clock()
				for e, f in _ip(j.Players:GetPlayers()) do
					if f ~= k and f.Character then
						if i.tieDone[f] and (m - i.tieDone[f]) < 4 then
						else
							local e = c.getStat(f, "Ragdoll")
							local j = c.getStat(f, "Health")
							local k = c.getStat(f, "Captured")
							if k == _T then
								i.tieDone[f] = m
							elseif e == _T and (j == nil or j > 0) then
								local e = f.Character:FindFirstChild("Torso")
									or f.Character:FindFirstChild("UpperTorso")
									or f.Character:FindFirstChild("HumanoidRootPart")
								if e and ((e.Position - h.Position)).Magnitude <= l then
									local h, j = _pc(function()
										g:FireServer("HammerTieUp", e, e.Position)
									end)
									if not h then
										c.err("AutoTie", j)
									end
									i.tieDone[f] = m
									i.tieCd = 1.5
									break
								end
							end
						end
					end
				end
			end))
		end
		c.setNoPostHitRoot = function(f)
			e.NoPostHitRoot = f
			if f and not e.AntiBeastSlowness then
				c.setAntiBeastSlowness(_T)
			end
		end
		c.getPlayerStatusTag = function(f)
			if not e.StatusESP then
				return ""
			end
			local g = {}
			local h = c.getStat(f, "Ragdoll")
			local i = c.getStat(f, "Captured")
			if h == _T then
				_tin(g, "RAGDOLL")
			end
			if i == _T then
				_tin(g, "CAPTURED")
			end
			if #g == 0 then
				return ""
			end
			return " [" .. (_tcc(g, "|") .. "]")
		end
		c.detectExecutor = function()
			local c = (syn and syn.identify_executor) or identify_executor or identifyexecutor or getexecutorname
			if c then
				local e, f = _pc(c)
				if e and (f and f ~= "") then
					return _ts(f)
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
			if script_ware or OW then
				return "Script-Ware"
			end
			if solara then
				return "Solara"
			end
			return "Unknown"
		end
		n = _F
		do
			local e = c.detectExecutor()
			local f = (_ts(e)):lower()
			local g = (f == "real")
				or (f:find("^real%s") ~= nil)
				or (f:find("%sreal$") ~= nil)
				or (f:find("%sreal%s") ~= nil)
			local h = not not (f:find("potassium"))
			local i = not not (f:find("volt"))
			local k = not not (f:find("madium"))
			local l = not not (f:find("xeno"))
			local m = _F
			_pc(function()
				local c = j.UserInputService:GetPlatform()
				if c == Enum.Platform.Android or c == Enum.Platform.IOS then
					m = _T
				end
			end)
			local o = not not (
				f:find("delta")
				or f:find("codex")
				or f:find("arceus")
				or f:find("vega")
				or f:find("hydrogen")
				or f:find("fluxus")
				or f:find("cubix")
				or f:find("cryptic")
				or f:find("appleware")
				or f:find("evon")
				or f:find("trigon")
				or f:find("nebula")
			)
			local p = not m
				and (
					g
					or h
					or i
					or k
					or l
					or not not (
						f:find("solara")
						or f:find("wave")
						or f:find("synapse")
						or f:find("electron")
						or f:find("celery")
						or f:find("script-ware")
						or f:find("oxygen")
					)
				)
			n = m or (o and not p)
			if not n then
				_pc(function()
					n = j.UserInputService.TouchEnabled and not j.UserInputService.KeyboardEnabled
				end)
			end
		end
		local q = {
			Bg = _cr(13, 14, 17),
			Sidebar = _cr(10, 11, 14),
			Card = _cr(17, 18, 23),
			CardHover = _cr(24, 25, 33),
			Elevated = _cr(22, 23, 29),
			HoverCard = _cr(28, 29, 38),
			Accent = _cr(255, 255, 255),
			AccentCyan = _cr(240, 242, 250),
			AccentGreen = _cr(34, 197, 94),
			AccentRed = _cr(239, 68, 68),
			Stroke = _cr(32, 34, 43),
			StrokeDim = _cr(24, 25, 33),
			StrokeActive = _cr(42, 45, 58),
			Text = _cr(255, 255, 255),
			TextSub = _cr(123, 126, 140),
			Muted = _cr(75, 78, 90),
			Danger = _cr(239, 68, 68),
			Success = _cr(34, 197, 94),
			Warning = _cr(245, 158, 11),
			Font = Enum.Font.Ubuntu,
			FontBold = Enum.Font.Ubuntu,
			FontMedium = Enum.Font.Ubuntu,
			Radius = 12,
			CardRadius = 8,
			MainW = n and 520 or 720,
			MainH = n and 330 or 470,
			TitleH = 38,
		}
		local r = { Keybinds = {}, ShowToggleNotifications = _T, MobileButtons = {}, MobileButtonPositions = {} }
		local s = {
			controlRegistry = {},
			registeredPremiumLabels = {},
			keybindActions = {},
			livePremStatusLbl = nil,
			keybindButtons = {},
			keybindSetters = {},
			keybindGetters = {},
			mobileFloatingButtons = {},
			ColorRefs = {},
			InputRefs = {},
			SliderRefs = {},
			SubToggleRefs = {},
			-- Archive build: no licence server, HWID check or saved key; every feature is unlocked.
			premiumActive = _T,
			isPremiumUser = _T,
		}
		local t = s.keybindActions
		local u = s.ColorRefs
		isPremiumActive = function(c)
			return s.isPremiumUser == _T or s.premiumActive == _T
		end
		isFeaturePremium = function(a)
			return _F
		end
		unlockPremium = function(c)
			s.premiumActive = _T
			s.isPremiumUser = _T
		end
		lockPremium = function() end
		loadSavedPremiumKey = function(c)
			if c then
				c(_T, "All features unlocked")
			end
		end
		c.getFriendlyKeyName = function(c)
			if not c or c == "" or c == "None" then
				return "None"
			end
			local e = _ts(c)
			local f = e:gsub("Enum%.KeyCode%.", "")
			return f
		end
		for c, e in _ip({ "KatalystFTF", "KatalystHelperGui", "KatalystBlairModernGui", "BlairScreenGui", "KAT_MobileHUD" }) do
			_pc(function()
				local a = m:FindFirstChild(e)
				if a then
					a:Destroy()
				end
			end)
			_pc(function()
				if k and k:FindFirstChildOfClass("PlayerGui") then
					local c = k.PlayerGui:FindFirstChild(e)
					if c then
						c:Destroy()
					end
				end
			end)
		end
		local v = {}
		v.screenGui = _iw("ScreenGui")
		v.screenGui.Enabled = _F
		v.screenGui.Name = "KatalystFTF"
		v.screenGui.ResetOnSpawn = _F
		v.screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		v.screenGui.DisplayOrder = 99999
		_pc(function()
			v.screenGui.Parent = nil
		end)
		if not v.screenGui.Parent then
			v.screenGui.Parent = nil
		end
		g.Gui = v.screenGui
		local w = { queue = {}, active = {}, MAX = 4, WIDTH = 280, X = 16, Y = 40, GAP = 8 }
		updateNotifPositions = function()
			local c = w.Y
			for e, f in _ip(w.active) do
				f.targetY = c
				if f.frame and f.frame.Parent then
					(l:Create(
						f.frame,
						_tw(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
						{ Position = _un(0, w.X, 0, c) }
					)):Play()
				end
				c = (c + (f.height or 46)) + w.GAP
			end
		end
		spawnNextNotification = function()
			if #w.queue == 0 or #w.active >= w.MAX then
				return
			end
			local c = _trm(w.queue, 1)
			local function e(c)
				if not c then
					return ""
				end
				local e = _ts(c)
				e = e:gsub("[%z\1-\127\194-\244][\128-\191]*", function(c)
					local e = string.byte(c, 1)
					if e >= 240 then
						return ""
					end
					return c
				end)
				e = (e:gsub("%s+", " ")):gsub("^%s*(.-)%s*$", "%1")
				return e
			end
			local f = e(c.title or "Notice")
			local g = e(c.message or "")
			local h = c.notifType or "info"
			local i = c.duration or 3.2
			local j = q.Stroke
			local k = q.Accent
			if h == "warning" or h == "warn" then
				j = _cr(180, 120, 20)
				k = q.Warning
			elseif h == "error" or h == "danger" then
				j = _cr(180, 40, 40)
				k = q.Danger
			elseif h == "success" then
				j = _cr(40, 160, 70)
				k = q.Success
			end
			local m = g
			if not m:find("<font") then
				m = m:gsub("ENABLED", "<font color='#22c55e'><b>ENABLED</b></font>")
				m = m:gsub("DISABLED", "<font color='#ef4444'><b>DISABLED</b></font>")
				m = m:gsub("Active", "<font color='#22c55e'><b>Active</b></font>")
			end
			local n = w.Y
			for c, e in _ip(w.active) do
				n = (n + (e.height or 46)) + w.GAP
			end
			local o = (#g > 35 or g:find("\n")) and 54 or 46
			local p = _iw("Frame")
			p.Name = "Katalyst_Notif_" .. _ts(tick())
			p.Size = _un(0, w.WIDTH, 0, o)
			p.Position = _un(0, -w.WIDTH - 20, 0, n)
			p.BackgroundColor3 = _cr(15, 16, 21)
			p.BackgroundTransparency = 0.08
			p.BorderSizePixel = 0
			p.ZIndex = 5000
			p.Parent = v.screenGui;
			(_iw("UICorner", p)).CornerRadius = UDim.new(0, 8)
			local r = _iw("UIStroke", p)
			r.Color = j
			r.Thickness = 1
			local s = {
				warning = "rbxassetid://7733658504",
				warn = "rbxassetid://7733658504",
				error = "rbxassetid://7743878496",
				danger = "rbxassetid://7743878496",
				success = "rbxassetid://7733715400",
				info = "rbxassetid://7733964719",
			}
			local t = _iw("ImageLabel")
			t.Size = _un(0, 14, 0, 14)
			t.Position = _un(0, 10, 0, 7)
			t.BackgroundTransparency = 1
			t.Image = s[h] or "rbxassetid://7733964719"
			t.ImageColor3 = k
			t.ScaleType = Enum.ScaleType.Fit
			t.ZIndex = 5001
			t.Parent = p
			local u = _iw("TextLabel", p)
			u.Size = _un(1, -34, 0, 16)
			u.Position = _un(0, 28, 0, 6)
			u.BackgroundTransparency = 1
			u.Text = f
			u.TextColor3 = q.Text
			u.Font = Enum.Font.Ubuntu
			u.TextSize = 11.5
			u.TextXAlignment = Enum.TextXAlignment.Left
			u.ZIndex = 5001
			local x = _iw("TextLabel", p)
			x.RichText = _T
			x.Size = _un(1, -20, 0, o - 24)
			x.Position = _un(0, 10, 0, 22)
			x.BackgroundTransparency = 1
			x.Text = m
			x.TextColor3 = q.TextSub
			x.Font = Enum.Font.Ubuntu
			x.TextSize = 11
			x.TextXAlignment = Enum.TextXAlignment.Left
			x.TextWrapped = _T
			x.ZIndex = 5001
			local y = { frame = p, height = o, targetY = n }
			_tin(w.active, y);
			(l:Create(p, _tw(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Position = _un(0, w.X, 0, n) })):Play()
			_tks(function()
				_tkw(i)
				if p and p.Parent then
					local c = y.targetY or n;
					(l:Create(
						p,
						_tw(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
						{ Position = _un(0, -w.WIDTH - 30, 0, c), BackgroundTransparency = 1 }
					)):Play()
					_tkw(0.2)
					_pc(function()
						p:Destroy()
					end)
				end
				for c, e in _ip(w.active) do
					if e == y then
						_trm(w.active, c)
						break
					end
				end
				updateNotifPositions()
				spawnNextNotification()
			end)
		end
		showNotification = function(c, e, f, g)
			_tin(w.queue, { title = c, message = e, notifType = f or "info", duration = g })
			while #w.active < w.MAX and #w.queue > 0 do
				spawnNextNotification()
			end
		end
		c.showNotification = showNotification
		v.mainFrame = _iw("Frame")
		v.mainFrame.Name = "KatalystMainFrame"
		v.mainFrame.Size = _un(0, q.MainW, 0, q.MainH)
		v.mainFrame.Position = _un(0.5, -q.MainW / 2, 0.5, -q.MainH / 2)
		v.mainFrame.BackgroundColor3 = q.Bg
		v.mainFrame.BackgroundTransparency = 0.02
		v.mainFrame.BorderSizePixel = 0
		v.mainFrame.ClipsDescendants = _T
		v.mainFrame.Active = _F
		v.mainFrame.Selectable = _F
		v.mainFrame.Visible = _T
		v.mainFrame.Parent = v.screenGui
		_pc(function()
			j.UserInputService.MouseBehavior = Enum.MouseBehavior.Default
			j.UserInputService.MouseIconEnabled = _T
		end)
		v.mainFrameCorner = _iw("UICorner", v.mainFrame)
		v.mainFrameCorner.CornerRadius = UDim.new(0, q.Radius)
		v.mainStroke = _iw("UIStroke", v.mainFrame)
		v.mainStroke.Thickness = 1
		v.mainStroke.Color = q.Stroke
		g.Main = v.mainFrame
		v.titleBar = _iw("Frame")
		v.titleBar.Name = "TitleBar"
		v.titleBar.Size = _un(1, 0, 0, q.TitleH)
		v.titleBar.BackgroundColor3 = q.Sidebar
		v.titleBar.BackgroundTransparency = 0.05
		v.titleBar.BorderSizePixel = 0
		v.titleBar.Active = _T
		v.titleBar.Parent = v.mainFrame
		v.titleLine = _iw("Frame")
		v.titleLine.Name = "TitleLine"
		v.titleLine.Size = _un(1, 0, 0, 1)
		v.titleLine.Position = _un(0, 0, 1, -1)
		v.titleLine.BackgroundColor3 = q.StrokeDim
		v.titleLine.BorderSizePixel = 0
		v.titleLine.Parent = v.titleBar
		v.titleLogo = _iw("TextLabel")
		v.titleLogo.Name = "TitleLogo"
		v.titleLogo.Size = _un(0, 260, 1, 0)
		v.titleLogo.Position = _un(0, 16, 0, 0)
		v.titleLogo.BackgroundTransparency = 1
		v.titleLogo.RichText = _T
		v.titleLogo.Text =
			"<b>KATALYST</b>  <font color='#7b7e8c'>FTF</font>  <font color='#5c5f6e'><font size='10'>v1.0.2</font></font>"
		v.titleLogo.TextColor3 = q.Text
		v.titleLogo.Font = Enum.Font.Ubuntu
		v.titleLogo.TextSize = 13.5
		v.titleLogo.TextXAlignment = Enum.TextXAlignment.Left
		v.titleLogo.Parent = v.titleBar
		v.minBtn = _iw("TextButton")
		v.minBtn.Name = "MinBtn"
		v.minBtn.Size = _un(0, 24, 0, 24)
		v.minBtn.Position = _un(1, -54, 0.5, -12)
		v.minBtn.BackgroundTransparency = 1
		v.minBtn.Text = "—"
		v.minBtn.TextColor3 = q.TextSub
		v.minBtn.Font = Enum.Font.Ubuntu
		v.minBtn.TextSize = 14
		v.minBtn.AutoButtonColor = _F
		v.minBtn.Parent = v.titleBar
		v.minBtn.MouseEnter:Connect(function()
			(l:Create(v.minBtn, _tw(0.15), { TextColor3 = _cr(255, 255, 255) })):Play()
		end)
		v.minBtn.MouseLeave:Connect(function()
			(l:Create(v.minBtn, _tw(0.15), { TextColor3 = q.TextSub })):Play()
		end)
		v.closeBtn = _iw("ImageButton")
		v.closeBtn.Name = "CloseBtn"
		v.closeBtn.Size = _un(0, 20, 0, 20)
		v.closeBtn.Position = _un(1, -24, 0.5, -10)
		v.closeBtn.BackgroundTransparency = 1
		v.closeBtn.Image = "rbxassetid://7743878857"
		v.closeBtn.ImageColor3 = q.TextSub
		v.closeBtn.ScaleType = Enum.ScaleType.Fit
		v.closeBtn.AutoButtonColor = _F
		v.closeBtn.Parent = v.titleBar
		v.closeBtn.MouseEnter:Connect(function()
			(l:Create(v.closeBtn, _tw(0.15), { ImageColor3 = q.Danger })):Play()
		end)
		v.closeBtn.MouseLeave:Connect(function()
			(l:Create(v.closeBtn, _tw(0.15), { ImageColor3 = q.TextSub })):Play()
		end)
		v.closeBtn.MouseButton1Click:Connect(function()
			if _G.HypnosisFTF_Cleanup then
				_pc(_G.HypnosisFTF_Cleanup)
			end
		end)
		v.searchBarContainer = _iw("Frame")
		v.searchBarContainer.Name = "TitleSearchBar"
		v.searchBarContainer.Size = _un(0, n and 160 or 210, 0, 24)
		v.searchBarContainer.Position = _un(1, -66, 0.5, 0)
		v.searchBarContainer.AnchorPoint = _v2(1, 0.5)
		v.searchBarContainer.BackgroundColor3 = q.Card
		v.searchBarContainer.BackgroundTransparency = 0.45
		v.searchBarContainer.BorderSizePixel = 0
		v.searchBarContainer.Active = _T
		v.searchBarContainer.Parent = v.titleBar;
		(_iw("UICorner", v.searchBarContainer)).CornerRadius = UDim.new(0, 6)
		v.searchStroke = _iw("UIStroke", v.searchBarContainer)
		v.searchStroke.Color = q.StrokeDim
		v.searchStroke.Thickness = 0.85
		v.searchStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		v.searchIconLbl = _iw("ImageLabel")
		v.searchIconLbl.Name = "SearchIcon"
		v.searchIconLbl.Size = _un(0, 13, 0, 13)
		v.searchIconLbl.Position = _un(0, 7, 0.5, -6.5)
		v.searchIconLbl.BackgroundTransparency = 1
		v.searchIconLbl.Image = "rbxassetid://7733954760"
		v.searchIconLbl.ImageColor3 = q.TextSub
		v.searchIconLbl.ImageTransparency = 0.3
		v.searchIconLbl.ScaleType = Enum.ScaleType.Fit
		v.searchIconLbl.Parent = v.searchBarContainer
		v.searchBox = _iw("TextBox")
		v.searchBox.Name = "SearchBox"
		v.searchBox.Size = _un(1, -44, 1, 0)
		v.searchBox.Position = _un(0, 24, 0, 0)
		v.searchBox.BackgroundTransparency = 1
		v.searchBox.PlaceholderText = "Search features..."
		v.searchBox.PlaceholderColor3 = q.Muted
		v.searchBox.Text = ""
		v.searchBox.TextColor3 = q.Text
		v.searchBox.Font = Enum.Font.Ubuntu
		v.searchBox.TextSize = 11
		v.searchBox.TextXAlignment = Enum.TextXAlignment.Left
		v.searchBox.ClearTextOnFocus = _F
		v.searchBox.Parent = v.searchBarContainer
		v.clearSearchBtn = _iw("TextButton")
		v.clearSearchBtn.Name = "ClearSearchBtn"
		v.clearSearchBtn.Size = _un(0, 16, 0, 16)
		v.clearSearchBtn.Position = _un(1, -19, 0.5, -8)
		v.clearSearchBtn.BackgroundTransparency = 1
		v.clearSearchBtn.Text = "×"
		v.clearSearchBtn.TextColor3 = q.TextSub
		v.clearSearchBtn.Font = Enum.Font.Ubuntu
		v.clearSearchBtn.TextSize = 13
		v.clearSearchBtn.Visible = _F
		v.clearSearchBtn.Parent = v.searchBarContainer
		v.clearSearchBtn.MouseEnter:Connect(function()
			(l:Create(v.clearSearchBtn, _tw(0.12), { TextColor3 = _cr(255, 255, 255) })):Play()
		end)
		v.clearSearchBtn.MouseLeave:Connect(function()
			(l:Create(v.clearSearchBtn, _tw(0.12), { TextColor3 = q.TextSub })):Play()
		end)
		v.dragging, v.dragInput, v.dragStart, v.startPos = _F, nil, nil, nil
		updateDrag = function(c)
			local e = c.Position - v.dragStart
			v.mainFrame.Position =
				_un(v.startPos.X.Scale, v.startPos.X.Offset + e.X, v.startPos.Y.Scale, v.startPos.Y.Offset + e.Y)
		end
		v.titleBar.InputBegan:Connect(function(c)
			if c.UserInputType == Enum.UserInputType.MouseButton1 or c.UserInputType == Enum.UserInputType.Touch then
				v.dragging = _T
				v.dragStart = c.Position
				v.startPos = v.mainFrame.Position
				c.Changed:Connect(function()
					if c.UserInputState == Enum.UserInputState.End then
						v.dragging = _F
					end
				end)
			end
		end)
		v.titleBar.InputChanged:Connect(function(c)
			if c.UserInputType == Enum.UserInputType.MouseMovement or c.UserInputType == Enum.UserInputType.Touch then
				v.dragInput = c
			end
		end)
		c.track(j.UserInputService.InputChanged:Connect(function(c)
			if c == v.dragInput and v.dragging then
				updateDrag(c)
			end
		end))
		v.toggleInProgress = _F
		toggleUI = function(c)
			if not v.mainFrame then
				return
			end
			if v.toggleInProgress then
				return
			end
			local e = (c ~= nil) and c or not v.mainFrame.Visible
			v.mainFrame.ClipsDescendants = _T
			if e then
				v.toggleInProgress = _T
				v.mainFrame.Visible = _T
				v.mainFrame.Size = _un(0, q.MainW * 0.85, 0, q.MainH * 0.85)
				v.mainFrame.Position = _un(0.5, -(q.MainW * 0.85) / 2, 0.5, -(q.MainH * 0.85) / 2)
				v.mainFrame.BackgroundTransparency = 1
				local c = l:Create(
					v.mainFrame,
					_tw(0.22, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
					{ Size = _un(0, q.MainW, 0, q.MainH), Position = _un(0.5, -q.MainW / 2, 0.5, -q.MainH / 2) }
				)
				local e = l:Create(
					v.mainFrame,
					_tw(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
					{ BackgroundTransparency = 0.02 }
				)
				c:Play()
				e:Play()
				c.Completed:Connect(function()
					v.toggleInProgress = _F
				end)
			else
				v.toggleInProgress = _T
				local c =
					l:Create(
						v.mainFrame,
						_tw(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
						{
							Size = _un(0, q.MainW * 0.85, 0, q.MainH * 0.85),
							Position = _un(0.5, -(q.MainW * 0.85) / 2, 0.5, -(q.MainH * 0.85) / 2),
						}
					)
				local e = l:Create(
					v.mainFrame,
					_tw(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
					{ BackgroundTransparency = 1 }
				)
				c:Play()
				e:Play()
				c.Completed:Connect(function()
					v.mainFrame.Visible = _F
					v.toggleInProgress = _F
				end)
			end
		end
		v.minBtn.MouseButton1Click:Connect(function()
			toggleUI(_F)
		end)
		v.sidebarWidth = 50
		v.sidebar = _iw("Frame")
		v.sidebar.Name = "Sidebar"
		v.sidebar.Size = _un(0, v.sidebarWidth, 1, -q.TitleH)
		v.sidebar.Position = _un(0, 0, 0, q.TitleH)
		v.sidebar.BackgroundColor3 = q.Sidebar
		v.sidebar.BackgroundTransparency = 0.05
		v.sidebar.BorderSizePixel = 0
		v.sidebar.ClipsDescendants = _T
		v.sidebar.Parent = v.mainFrame
		v.sidebarLine = _iw("Frame")
		v.sidebarLine.Name = "SidebarLine"
		v.sidebarLine.Size = _un(0, 1, 1, 0)
		v.sidebarLine.Position = _un(1, -1, 0, 0)
		v.sidebarLine.BackgroundColor3 = q.StrokeDim
		v.sidebarLine.BorderSizePixel = 0
		v.sidebarLine.Parent = v.sidebar
		v.sidebarScroll = _iw("ScrollingFrame")
		v.sidebarScroll.Name = "SidebarContainer"
		v.sidebarScroll.Size = _un(1, 0, 1, -8)
		v.sidebarScroll.Position = _un(0, 0, 0, 4)
		v.sidebarScroll.BackgroundTransparency = 1
		v.sidebarScroll.BorderSizePixel = 0
		v.sidebarScroll.ScrollBarThickness = n and 2 or 0
		v.sidebarScroll.ScrollBarImageColor3 = q.Accent
		v.sidebarScroll.ScrollBarImageTransparency = 0.4
		v.sidebarScroll.ScrollingDirection = Enum.ScrollingDirection.Y
		v.sidebarScroll.CanvasSize = _un(0, 0, 0, 0)
		v.sidebarScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
		v.sidebarScroll.Parent = v.sidebar
		v.sidebarPadding = _iw("UIPadding")
		v.sidebarPadding.PaddingTop = UDim.new(0, 4)
		v.sidebarPadding.PaddingBottom = UDim.new(0, 14)
		v.sidebarPadding.Parent = v.sidebarScroll
		v.sidebarList = _iw("UIListLayout")
		v.sidebarList.Padding = UDim.new(0, 4)
		v.sidebarList.HorizontalAlignment = Enum.HorizontalAlignment.Center
		v.sidebarList.SortOrder = Enum.SortOrder.LayoutOrder
		v.sidebarList.Parent = v.sidebarScroll;
		(v.sidebarList:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function()
			v.sidebarScroll.CanvasSize = _un(0, 0, 0, v.sidebarList.AbsoluteContentSize.Y + 234832340 % 3261560)
		end)
		v.contentArea = _iw("Frame")
		v.contentArea.Name = "ContentArea"
		v.contentArea.Size = _un(1, -v.sidebarWidth - 16, 1, -q.TitleH - 12)
		v.contentArea.Position = _un(0, v.sidebarWidth + 8, 0, q.TitleH + 6)
		v.contentArea.BackgroundTransparency = 1
		v.contentArea.Parent = v.mainFrame
		v.contentFolder = _iw("Folder")
		v.contentFolder.Name = "Tabs"
		v.contentFolder.Parent = v.contentArea
		v.searchContainer = _iw("CanvasGroup")
		v.searchContainer.Name = "SearchTabContainer"
		v.searchContainer.Size = _un(1, 0, 1, 0)
		v.searchContainer.BackgroundTransparency = 1
		v.searchContainer.BorderSizePixel = 0
		v.searchContainer.Visible = _F
		v.searchContainer.Parent = v.contentArea
		v.searchScroll = _iw("ScrollingFrame")
		v.searchScroll.Name = "SearchScroll"
		v.searchScroll.Size = _un(1, 0, 1, 0)
		v.searchScroll.BackgroundTransparency = 1
		v.searchScroll.BorderSizePixel = 0
		v.searchScroll.ScrollBarThickness = 2
		v.searchScroll.ScrollBarImageColor3 = q.Accent
		v.searchScroll.ScrollBarImageTransparency = 0.4
		v.searchScroll.Parent = v.searchContainer
		v.searchPadding = _iw("UIPadding")
		v.searchPadding.PaddingTop = UDim.new(0, 4)
		v.searchPadding.PaddingBottom = UDim.new(0, 24)
		v.searchPadding.PaddingRight = UDim.new(0, 4)
		v.searchPadding.Parent = v.searchScroll
		v.searchList = _iw("UIListLayout")
		v.searchList.Padding = UDim.new(0, 6)
		v.searchList.SortOrder = Enum.SortOrder.LayoutOrder
		v.searchList.Parent = v.searchScroll;
		(v.searchList:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function()
			v.searchScroll.CanvasSize = _un(0, 0, 0, v.searchList.AbsoluteContentSize.Y + 30)
		end)
		v.searchHeaderBanner = _iw("Frame")
		v.searchHeaderBanner.Name = "SearchHeaderBanner"
		v.searchHeaderBanner.Size = _un(1, 0, 0, 42)
		v.searchHeaderBanner.BackgroundTransparency = 1
		v.searchHeaderBanner.LayoutOrder = -100
		v.searchHeaderBanner.Parent = v.searchScroll
		v.searchIconBox = _iw("Frame")
		v.searchIconBox.Size = _un(0, 32, 0, 32)
		v.searchIconBox.Position = _un(0, 0, 0, 5)
		v.searchIconBox.BackgroundColor3 = q.Card
		v.searchIconBox.BorderSizePixel = 0
		v.searchIconBox.Parent = v.searchHeaderBanner;
		(_iw("UICorner", v.searchIconBox)).CornerRadius = UDim.new(0, 7)
		v.sIconBoxStroke = _iw("UIStroke", v.searchIconBox)
		v.sIconBoxStroke.Color = q.StrokeDim
		v.sIconBoxStroke.Thickness = 0.85
		v.searchHeaderIcon = _iw("ImageLabel")
		v.searchHeaderIcon.Size = _un(0, 16, 0, 16)
		v.searchHeaderIcon.Position = _un(0.5, -8, 0.5, -8)
		v.searchHeaderIcon.BackgroundTransparency = 1
		v.searchHeaderIcon.Image = "rbxassetid://7733954760"
		v.searchHeaderIcon.ImageColor3 = q.Accent
		v.searchHeaderIcon.ScaleType = Enum.ScaleType.Fit
		v.searchHeaderIcon.Parent = v.searchIconBox
		v.searchTitleLbl = _iw("TextLabel")
		v.searchTitleLbl.Size = _un(1, -44, 0, 18)
		v.searchTitleLbl.Position = _un(0, 42, 0, 3)
		v.searchTitleLbl.BackgroundTransparency = 1
		v.searchTitleLbl.Text = "Feature Search"
		v.searchTitleLbl.TextColor3 = q.Text
		v.searchTitleLbl.Font = Enum.Font.Ubuntu
		v.searchTitleLbl.TextSize = 14
		v.searchTitleLbl.TextXAlignment = Enum.TextXAlignment.Left
		v.searchTitleLbl.Parent = v.searchHeaderBanner
		v.searchSubLbl = _iw("TextLabel")
		v.searchSubLbl.Size = _un(1, -44, 0, 16)
		v.searchSubLbl.Position = _un(0, 42, 0, 21)
		v.searchSubLbl.BackgroundTransparency = 1
		v.searchSubLbl.Text = "Type in the search bar above to filter features across all tabs."
		v.searchSubLbl.TextColor3 = q.TextSub
		v.searchSubLbl.Font = Enum.Font.Ubuntu
		v.searchSubLbl.TextSize = 11
		v.searchSubLbl.TextXAlignment = Enum.TextXAlignment.Left
		v.searchSubLbl.Parent = v.searchHeaderBanner
		v.searchBannerLine = _iw("Frame")
		v.searchBannerLine.Size = _un(1, 0, 0, 1)
		v.searchBannerLine.Position = _un(0, 0, 1, -1)
		v.searchBannerLine.BackgroundColor3 = q.StrokeDim
		v.searchBannerLine.BorderSizePixel = 0
		v.searchBannerLine.Parent = v.searchHeaderBanner
		v.resultsFrame = _iw("Frame")
		v.resultsFrame.Name = "ResultsFrame"
		v.resultsFrame.Size = _un(1, 0, 0, 0)
		v.resultsFrame.BackgroundTransparency = 1
		v.resultsFrame.AutomaticSize = Enum.AutomaticSize.Y
		v.resultsFrame.LayoutOrder = 1
		v.resultsFrame.Parent = v.searchScroll
		v.resultsLayout = _iw("UIListLayout")
		v.resultsLayout.Padding = UDim.new(0, 6)
		v.resultsLayout.SortOrder = Enum.SortOrder.LayoutOrder
		v.resultsLayout.Parent = v.resultsFrame
		v.tabButtons = {}
		v.tabContainers = {}
		v.tabScrollByName = {}
		v.tabByScroll = {}
		v.groupInfoByContent = {}
		v.searchableFeatures = {}
		v.renderedResultCards = {}
		v.activeTab = nil
		v.currentBuildingTabName = "Home"
		v.currentBuildingSectionName = "General"
		cleanFeatureName = function(c)
			if not c then
				return ""
			end
			return ((((_ts(c)):gsub("<[^>]+>", "")):gsub("%s*%+", "")):gsub("%s*%b()", "")):gsub("^%s*(.-)%s*$", "%1")
		end
		resolveTabNameFromInstance = function(c)
			local e = c
			while e and (e ~= v.contentFolder and (e ~= v.screenGui and e ~= game)) do
				if v.tabByScroll and v.tabByScroll[e] then
					return v.tabByScroll[e]
				end
				if v.tabContainers then
					for a, b in _pr(v.tabContainers) do
						if e == b then
							return a
						end
					end
				end
				if v.groupInfoByContent and (v.groupInfoByContent[e] and v.groupInfoByContent[e].parentTab) then
					return v.groupInfoByContent[e].parentTab
				end
				e = e.Parent
			end
			return nil
		end
		registerSearchableFeature = function(c)
			if not c or not c.name or c.name == "" then
				return
			end
			local e = cleanFeatureName(c.name)
			if e == "" or e:lower() == "trigger" then
				return
			end
			local f = nil
			if c.container then
				f = resolveTabNameFromInstance(c.container)
			end
			if not f and c.parent then
				f = resolveTabNameFromInstance(c.parent)
			end
			local g = c.tabName or f or v.currentBuildingTabName or "Home"
			local h = c.sectionName or v.currentBuildingSectionName or "General"
			local i = {
				name = e,
				rawLabel = c.name,
				tabName = g,
				sectionName = h,
				controlType = c.controlType or "Toggle",
				container = c.container,
				parent = c.parent,
				parentGroup = c.parentGroup,
				isPremium = c.isPremium,
				keybindName = c.keybindName,
				controlRef = c.controlRef,
				callback = c.callback,
				description = c.description or "",
			}
			_tin(v.searchableFeatures, i)
			return i
		end
		switchTab = function(c)
			if v.activeTab == c and (not v.searchContainer or not v.searchContainer.Visible) then
				if v.tabContainers and (v.tabContainers[c] and not v.tabContainers[c].Visible) then
					v.tabContainers[c].Visible = _T
					v.tabContainers[c].GroupTransparency = 0
				end
				return
			end
			if v.searchContainer then
				v.searchContainer.Visible = _F
			end
			if v.searchBox and v.searchBox.Text ~= "" then
				v.searchBox.Text = ""
				if v.clearSearchBtn then
					v.clearSearchBtn.Visible = _F
				end
			end
			for e, f in _pr(v.tabButtons) do
				local g = f:FindFirstChild("Icon")
				local h = f:FindFirstChild("ActiveIndicator")
				local i = f:FindFirstChildOfClass("UIStroke")
				if e == c then
					(l:Create(f, _tw(0.18), { BackgroundColor3 = _cr(18, 20, 26), BackgroundTransparency = 0.1 })):Play()
					if i then
						(l:Create(i, _tw(0.18), { Transparency = 0, Color = q.Accent })):Play()
					end
					if g then
						(l:Create(g, _tw(0.18), { ImageColor3 = q.Accent, ImageTransparency = 0 })):Play()
					end
					if h then
						(l:Create(
							h,
							_tw(0.18),
							{ BackgroundColor3 = q.Accent, BackgroundTransparency = 0, Size = _un(0, 3, 0.7, 0) }
						)):Play()
					end
				else
					(l:Create(f, _tw(0.18), { BackgroundColor3 = _cr(15, 16, 21), BackgroundTransparency = 1 })):Play()
					if i then
						(l:Create(i, _tw(0.18), { Transparency = 1 })):Play()
					end
					if g then
						(l:Create(g, _tw(0.18), { ImageColor3 = q.TextSub, ImageTransparency = 0.25 })):Play()
					end
					if h then
						(l:Create(h, _tw(0.18), { BackgroundTransparency = 1, Size = _un(0, 0, 0.7, 0) })):Play()
					end
				end
			end
			for e, f in _pr(v.tabContainers) do
				if e == c then
					f.Visible = _T
					f.GroupTransparency = 1
					(l:Create(f, _tw(0.2), { GroupTransparency = 0 })):Play()
				else
					f.Visible = _F
				end
			end
			v.activeTab = c
		end
		jumpToFeature = function(c)
			if not c then
				return
			end
			if v.searchBox then
				v.searchBox.Text = ""
				v.searchBox:ReleaseFocus()
			end
			if v.clearSearchBtn then
				v.clearSearchBtn.Visible = _F
			end
			if v.searchContainer then
				v.searchContainer.Visible = _F
			end
			local e = c.container or (c.parentGroup and c.parentGroup.container)
			local f = nil
			if e then
				f = resolveTabNameFromInstance(e)
			end
			if not f and c.parent then
				f = resolveTabNameFromInstance(c.parent)
			end
			if not f then
				f = c.tabName
			end
			local g = {
				dashboard = "Home",
				home = "Home",
				esp = "ESP",
				farm = "Farm",
				autofarm = "Farm",
				self = "Self",
				modifiers = "Self",
				combat = "Combat",
				tp = "Teleport",
				teleport = "Teleport",
				teleports = "Teleport",
				visual = "Visuals",
				visuals = "Visuals",
				config = "Config",
				configs = "Config",
				community = "Community",
			}
			if f then
				local c = ((_ts(f)):lower()):gsub("%s+", "")
				if g[c] then
					f = g[c]
				end
			end
			if not (f and (v.tabContainers and v.tabContainers[f])) then
				for a, b in _pr(v.tabContainers or {}) do
					if a:lower() == (_ts(f)):lower() then
						f = a
						break
					end
				end
			end
			if not (f and (v.tabContainers and v.tabContainers[f])) then
				f = v.activeTab or "Home"
			end
			if v.activeTab == f then
				if v.tabContainers and v.tabContainers[f] then
					v.tabContainers[f].Visible = _T
					v.tabContainers[f].GroupTransparency = 0
				end
			else
				switchTab(f)
			end
			if e then
				local c = e
				while c and (c ~= v.contentFolder and (c ~= v.screenGui and c ~= game)) do
					if
						v.groupInfoByContent
						and (
							v.groupInfoByContent[c]
							and (v.groupInfoByContent[c].groupObj and v.groupInfoByContent[c].groupObj.toggleExpand)
						)
					then
						_pc(function()
							v.groupInfoByContent[c].groupObj.toggleExpand(_T)
						end)
					end
					c = c.Parent
				end
			end
			_tks(function()
				_tkw(0.12)
				local g = v.tabScrollByName and (v.tabScrollByName[f] or v.tabScrollByName[c.tabName])
				if g and (e and e:IsDescendantOf(g)) then
					_pc(function()
						local c = g.AbsolutePosition.Y
						local f = e.AbsolutePosition.Y
						local h = g.CanvasPosition.Y
						local i = (h + (f - c)) - 50
						g.CanvasPosition = _v2(0, _mx(0, i))
					end)
				end
				if e then
					_pc(function()
						local c = e:FindFirstChildOfClass("UIStroke")
							or (e:FindFirstChild("VisualFrame") and e.VisualFrame:FindFirstChildOfClass("UIStroke"))
							or (
								e:FindFirstChildWhichIsA("Frame")
								and (e:FindFirstChildWhichIsA("Frame")):FindFirstChildOfClass("UIStroke")
							)
						if c then
							local e = c.Color
							local f = c.Thickness
							c.Color = q.AccentCyan or q.Accent
							c.Thickness = 2.2
							(l:Create(
								c,
								_tw(1.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
								{ Color = e, Thickness = f }
							)):Play()
						end
					end)
				end
			end)
		end
		updateSearchResults = function(c)
			for c, e in _ip(v.renderedResultCards) do
				if e and e.Parent then
					e:Destroy()
				end
			end
			v.renderedResultCards = {}
			if not c or c == "" then
				if v.searchSubLbl then
					v.searchSubLbl.Text = "Type in the search bar above to filter features across all tabs."
				end
				return
			end
			local e = {}
			local f = {}
			for g, h in _ip(v.searchableFeatures) do
				local i = h.name:lower()
				local j = ((h.sectionName or "")):lower()
				local k = ((h.tabName or "")):lower()
				local l = ((h.keybindName or "")):lower()
				local m = nil
				if i == c then
					m = 1
				elseif i:sub(1, #c) == c then
					m = 2
				elseif i:find(c, 1, _T) then
					m = 3
				elseif j:find(c, 1, _T) then
					m = 4
				elseif k:find(c, 1, _T) then
					m = 5
				elseif l:find(c, 1, _T) then
					m = 6
				end
				if m and not f[h.name .. (":" .. (h.tabName or ""))] then
					f[h.name .. (":" .. (h.tabName or ""))] = _T
					_tin(e, { feat = h, score = m })
				end
			end
			table.sort(e, function(c, e)
				if c.score ~= e.score then
					return c.score < e.score
				end
				return c.feat.name < e.feat.name
			end)
			if v.searchSubLbl then
				v.searchSubLbl.Text = _sf('Found %d feature(s) matching "%s"', #e, c)
			end
			if #e == 0 then
				local c = _iw("Frame")
				c.Size = _un(1, 0, 0, 70)
				c.BackgroundColor3 = q.Card
				c.BackgroundTransparency = 0.6
				c.BorderSizePixel = 0
				c.Parent = v.resultsFrame;
				(_iw("UICorner", c)).CornerRadius = UDim.new(0, q.CardRadius)
				local e = _iw("UIStroke", c)
				e.Color = q.StrokeDim
				e.Thickness = 0.85
				local f = _iw("TextLabel")
				f.Size = _un(1, 0, 0, 20)
				f.Position = _un(0, 0, 0, 14)
				f.BackgroundTransparency = 1
				f.Text = "No features found"
				f.TextColor3 = q.Text
				f.Font = Enum.Font.Ubuntu
				f.TextSize = 13.5
				f.Parent = c
				local g = _iw("TextLabel")
				g.Size = _un(1, 0, 0, 16)
				g.Position = _un(0, 0, 0, 36)
				g.BackgroundTransparency = 1
				g.Text = "Try searching for: ESP, Speed, Noclip, Fly, Visuals, Config..."
				g.TextColor3 = q.Muted
				g.Font = Enum.Font.Ubuntu
				g.TextSize = 11
				g.Parent = c
				_tin(v.renderedResultCards, c)
				return
			end
			for c, e in _ip(e) do
				local f = e.feat
				local g = _iw("Frame")
				g.Size = _un(1, 0, 0, 42)
				g.BackgroundColor3 = q.Card
				g.BackgroundTransparency = 0.65
				g.BorderSizePixel = 0
				g.LayoutOrder = c
				g.Parent = v.resultsFrame;
				(_iw("UICorner", g)).CornerRadius = UDim.new(0, q.CardRadius)
				local h = _iw("UIStroke", g)
				h.Color = q.StrokeDim
				h.Thickness = 0.85
				g.MouseEnter:Connect(function()
					(l:Create(h, _tw(0.15), { Color = q.Stroke, Thickness = 1 })):Play();
					(l:Create(g, _tw(0.15), { BackgroundTransparency = 0.45 })):Play()
				end)
				g.MouseLeave:Connect(function()
					(l:Create(h, _tw(0.15), { Color = q.StrokeDim, Thickness = 0.85 })):Play();
					(l:Create(g, _tw(0.15), { BackgroundTransparency = 0.65 })):Play()
				end)
				local i = _iw("TextLabel")
				i.Size = _un(1, -165, 0, 13)
				i.Position = _un(0, 12, 0, 5)
				i.BackgroundTransparency = 1
				i.Text = _sf("%s  ›  %s", f.tabName:upper(), (f.sectionName or "General"))
				i.TextColor3 = q.AccentCyan or q.Accent
				i.Font = Enum.Font.Ubuntu
				i.TextSize = 9.5
				i.TextXAlignment = Enum.TextXAlignment.Left
				i.Parent = g
				local j = _iw("TextLabel")
				j.RichText = _T
				j.Size = _un(1, -165, 0, 18)
				j.Position = _un(0, 12, 0, 18)
				j.BackgroundTransparency = 1
				j.Text = f.name
				j.TextColor3 = q.Text
				j.Font = Enum.Font.Ubuntu
				j.TextSize = 12.5
				j.TextXAlignment = Enum.TextXAlignment.Left
				j.Parent = g
				local k = _iw("Frame")
				k.Size = _un(0, 52, 0, 18)
				k.Position = _un(1, -145, 0.5, -9)
				k.BackgroundColor3 = q.Elevated
				k.BorderSizePixel = 0
				k.Parent = g;
				(_iw("UICorner", k)).CornerRadius = UDim.new(0, 4)
				local m = _iw("TextLabel")
				m.Size = _un(1, 0, 1, 0)
				m.BackgroundTransparency = 1
				m.Text = ((f.controlType or "Feature")):upper()
				m.TextColor3 = q.TextSub
				m.Font = Enum.Font.Ubuntu
				m.TextSize = 8.5
				m.Parent = k
				local n = _iw("TextButton")
				n.Size = _un(0, 74, 0, 22)
				n.Position = _un(1, -84, 0.5, -11)
				n.BackgroundColor3 = q.Elevated
				n.BackgroundTransparency = 0.2
				n.Text = "GO TO  ➔"
				n.TextColor3 = q.Text
				n.Font = Enum.Font.Ubuntu
				n.TextSize = 9.5
				n.AutoButtonColor = _F
				n.Parent = g;
				(_iw("UICorner", n)).CornerRadius = UDim.new(0, 5)
				local o = _iw("UIStroke", n)
				o.Color = q.Stroke
				o.Thickness = 0.8
				n.MouseEnter:Connect(function()
					(l:Create(n, _tw(0.15), { BackgroundColor3 = q.Accent, BackgroundTransparency = 0 })):Play();
					(l:Create(n, _tw(0.15), { TextColor3 = _cr(15, 15, 20) })):Play()
				end)
				n.MouseLeave:Connect(function()
					(l:Create(n, _tw(0.15), { BackgroundColor3 = q.Elevated, BackgroundTransparency = 0.2 })):Play();
					(l:Create(n, _tw(0.15), { TextColor3 = q.Text })):Play()
				end)
				local function p()
					jumpToFeature(f)
				end
				n.MouseButton1Click:Connect(p)
				local r = _iw("TextButton")
				r.Size = _un(1, -150, 1, 0)
				r.BackgroundTransparency = 1
				r.Text = ""
				r.Parent = g
				r.MouseButton1Click:Connect(p)
				_tin(v.renderedResultCards, g)
			end
		end
		(v.searchBox:GetPropertyChangedSignal("Text")):Connect(function()
			local c = v.searchBox.Text:gsub("^%s*(.-)%s*$", "%1")
			if c == "" then
				v.clearSearchBtn.Visible = _F
				v.searchContainer.Visible = _F
				if v.activeTab and v.tabContainers[v.activeTab] then
					v.tabContainers[v.activeTab].Visible = _T
				end
			else
				v.clearSearchBtn.Visible = _T
				v.searchContainer.Visible = _T
				for c, e in _pr(v.tabContainers) do
					e.Visible = _F
				end
				updateSearchResults(c:lower())
			end
		end)
		v.clearSearchBtn.MouseButton1Click:Connect(function()
			v.searchBox.Text = ""
			v.clearSearchBtn.Visible = _F
			v.searchContainer.Visible = _F
			if v.activeTab and v.tabContainers[v.activeTab] then
				v.tabContainers[v.activeTab].Visible = _T
			end
		end)
		v.iconCache = {}
		resolveIcon = function(c, e)
			if v.iconCache[c] then
				return v.iconCache[c]
			end
			local f = getcustomasset or (syn and syn.getcustomasset)
			if f and (writefile and (isfile and readfile)) then
				local e = "KAT_Icons"
				if not isfolder or not isfolder(e) then
					_pc(makefolder, e)
				end
				local g = e .. ("/" .. (c .. ".png"))
				if isfile(g) then
					local e, h = _pc(f, g)
					if e and h then
						v.iconCache[c] = h
						return h
					end
				else
					_tks(function()
						_pc(function()
							local e = "https://raw.githubusercontent.com/latte-soft/lucide-roblox/master/icons/compiled/48px/"
								.. (c .. ".png")
							local f = game:HttpGet(e)
							if f and #f > 50 then
								writefile(g, f)
							end
						end)
					end)
				end
			end
			v.iconCache[c] = e
			return e
		end
		createTab = function(c, e, f, g)
			v.currentBuildingTabName = c
			v.currentBuildingSectionName = "General"
			local h = _iw("TextButton")
			h.Name = c .. "TabBtn"
			h.Size = _un(0, 34, 0, 34)
			h.BackgroundColor3 = _cr(18, 20, 26)
			h.BackgroundTransparency = 1
			h.Text = ""
			h.AutoButtonColor = _F
			h.Parent = v.sidebarScroll;
			(_iw("UICorner", h)).CornerRadius = UDim.new(0, 7)
			local i = _iw("UIStroke", h)
			i.Color = _cr(255, 255, 255)
			i.Thickness = 1.2
			i.Transparency = 1
			local j = _iw("Frame")
			j.Name = "ActiveIndicator"
			j.Size = _un(0, 0, 0.7, 0)
			j.Position = _un(0, -6, 0.15, 0)
			j.BackgroundColor3 = _cr(255, 255, 255)
			j.BorderSizePixel = 0
			j.BackgroundTransparency = 1
			j.Parent = h;
			(_iw("UICorner", j)).CornerRadius = UDim.new(1, 0)
			local k = _iw("ImageLabel")
			k.Name = "Icon"
			k.Size = _un(0, 20, 0, 20)
			k.Position = _un(0.5, -10, 0.5, -10)
			k.BackgroundTransparency = 1
			k.Image = e
			k.ImageColor3 = _cr(255, 255, 255)
			k.ImageTransparency = 0.35
			k.ScaleType = Enum.ScaleType.Fit
			k.Parent = h
			h.MouseEnter:Connect(function()
				if v.activeTab ~= c then
					(l:Create(h, _tw(0.15), { BackgroundTransparency = 0.5, BackgroundColor3 = _cr(20, 21, 28) })):Play();
					(l:Create(k, _tw(0.15), { ImageTransparency = 0 })):Play()
				end
			end)
			h.MouseLeave:Connect(function()
				if v.activeTab ~= c then
					(l:Create(h, _tw(0.15), { BackgroundTransparency = 1, BackgroundColor3 = _cr(15, 16, 21) })):Play();
					(l:Create(k, _tw(0.15), { ImageTransparency = 0.35 })):Play()
				end
			end)
			h.MouseButton1Click:Connect(function()
				switchTab(c)
			end)
			v.tabButtons[c] = h
			local m = _iw("CanvasGroup")
			m.Name = c .. "TabContainer"
			m.Size = _un(1, 0, 1, 0)
			m.BackgroundTransparency = 1
			m.BorderSizePixel = 0
			m.Visible = _F
			m.Parent = v.contentFolder
			local n = _iw("ScrollingFrame")
			n.Size = _un(1, 0, 1, 0)
			n.BackgroundTransparency = 1
			n.BorderSizePixel = 0
			n.ScrollBarThickness = 2
			n.ScrollBarImageColor3 = q.Accent
			n.ScrollBarImageTransparency = 0.5
			n.Parent = m
			local o = _iw("UIPadding")
			o.PaddingTop = UDim.new(0, 4)
			o.PaddingBottom = UDim.new(0, 30)
			o.PaddingRight = UDim.new(0, 6)
			o.Parent = n
			local p = _iw("UIListLayout")
			p.Padding = UDim.new(0, 8)
			p.SortOrder = Enum.SortOrder.LayoutOrder
			p.Parent = n;
			(p:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function()
				n.CanvasSize = _un(0, 0, 0, p.AbsoluteContentSize.Y + 36)
			end)
			local r = _iw("Frame")
			r.Name = "HeaderBanner"
			r.Size = _un(1, 0, 0, 32)
			r.BackgroundTransparency = 1
			r.LayoutOrder = -100
			r.Parent = n
			local s = _iw("ImageLabel")
			s.Size = _un(0, 18, 0, 18)
			s.Position = _un(0, 4, 0.5, -9)
			s.BackgroundTransparency = 1
			s.Image = e
			s.ImageColor3 = q.Text
			s.ScaleType = Enum.ScaleType.Fit
			s.Parent = r
			local t = _iw("TextLabel")
			t.Size = _un(1, -30, 1, 0)
			t.Position = _un(0, 28, 0, 0)
			t.BackgroundTransparency = 1
			t.Text = f
			t.TextColor3 = q.Text
			t.Font = Enum.Font.Ubuntu
			t.TextSize = 14
			t.TextXAlignment = Enum.TextXAlignment.Left
			t.Parent = r
			v.tabContainers[c] = m
			v.tabScrollByName[c] = n
			v.tabByScroll[n] = c
			return n
		end
		createSection = function(c, e, f)
			v.currentBuildingSectionName = e
			local g = resolveTabNameFromInstance(c)
			if g then
				v.currentBuildingTabName = g
			end
			local h = q.TextSub
			if f == q.Danger or (e:find("MAINTENANCE") or e:find("EXIT")) then
				h = q.Danger
			end
			local i = _iw("Frame")
			i.Size = _un(1, 0, 0, 22)
			i.BackgroundTransparency = 1
			i.BorderSizePixel = 0
			i.Parent = c
			local j = _iw("TextLabel")
			j.Size = _un(1, -8, 1, 0)
			j.Position = _un(0, 4, 0, 0)
			j.BackgroundTransparency = 1
			j.Text = e:upper()
			j.TextColor3 = h
			j.Font = Enum.Font.Ubuntu
			j.TextSize = 10.5
			j.TextXAlignment = Enum.TextXAlignment.Left
			j.Parent = i
		end
		createKeybindButton = function(e, f, g)
			if g and f then
				t[f] = g
			end
			local h = _iw("TextButton")
			h.Size = _un(0, 0, 0, 18)
			h.AutomaticSize = Enum.AutomaticSize.X
			h.AnchorPoint = _v2(1, 0.5)
			h.BackgroundColor3 = _cr(20, 21, 28)
			h.BackgroundTransparency = 0.2
			h.Text = ""
			h.Font = Enum.Font.Ubuntu
			h.TextSize = 10
			h.TextScaled = _F
			h.AutoButtonColor = _F
			h.Parent = e;
			(_iw("UICorner", h)).CornerRadius = UDim.new(0, 4)
			local i = _iw("UIStroke", h)
			i.Color = q.StrokeDim
			i.Thickness = 0.8
			local k = _iw("UIPadding", h)
			k.PaddingLeft = UDim.new(0, 6)
			k.PaddingRight = UDim.new(0, 6)
			local function l(e)
				local g = r.Keybinds and r.Keybinds[f]
				local j = (c.getFriendlyKeyName(g)):upper()
				local k = (j and (j ~= "" and j ~= "NONE")) and j or "NONE"
				local l = k:sub(1, 6)
				h.Text = l
				h.Font = Enum.Font.Ubuntu
				h.TextScaled = _F
				if l ~= "NONE" then
					h.TextColor3 = _cr(240, 242, 250)
					h.TextSize = 10
					h.BackgroundColor3 = _cr(26, 28, 38)
					i.Color = _cr(60, 65, 80)
				else
					h.TextColor3 = _cr(115, 120, 135)
					h.TextSize = 9.5
					h.BackgroundColor3 = _cr(18, 19, 25)
					i.Color = q.StrokeDim
				end
			end
			s.keybindButtons[f] = function()
				l(_T)
			end
			h.MouseButton1Click:Connect(function()
				h.Text = "..."
				h.TextColor3 = _cr(160, 165, 180)
				i.Color = _cr(160, 165, 180)
				h.BackgroundColor3 = _cr(30, 32, 42)
				local c
				local function e()
					if c then
						c:Disconnect()
						c = nil
					end
				end
				c = j.UserInputService.InputBegan:Connect(function(c)
					local g = c.UserInputType == Enum.UserInputType.Keyboard
					local h = c.UserInputType == Enum.UserInputType.MouseButton2
					local i = c.UserInputType == Enum.UserInputType.MouseButton3
					if g or h or i then
						local i = g and c.KeyCode.Name or c.UserInputType.Name
						e()
						if h or i == "Escape" or i == "Backspace" or i == "Delete" then
							r.Keybinds[f] = "None"
						else
							r.Keybinds[f] = i
						end
						l(_T)
					end
				end)
			end)
			l(_F)
			return h
		end
		createToggle = function(e, f, g, h, i, j)
			local k = _iw("Frame")
			k.Size = _un(1, 0, 0, 32)
			k.BackgroundColor3 = q.Card
			k.BackgroundTransparency = 0.5
			k.BorderSizePixel = 0
			k.Parent = e;
			(_iw("UICorner", k)).CornerRadius = UDim.new(0, q.CardRadius)
			local m = _iw("UIStroke", k)
			m.Color = q.StrokeDim
			m.Thickness = 0.9
			local n = j ~= nil
			local o = not not g
			local p = _iw("TextButton")
			p.Size = _un(0, 16, 0, 16)
			p.Position = _un(0, 10, 0.5, -8)
			p.BackgroundColor3 = o and q.Text or q.Elevated
			p.BackgroundTransparency = o and 0 or 0.6
			p.Text = ""
			p.AutoButtonColor = _F
			p.Parent = k;
			(_iw("UICorner", p)).CornerRadius = UDim.new(0, 4)
			local u = _iw("UIStroke", p)
			u.Color = o and q.Text or q.Stroke
			u.Thickness = 0.8
			local v = _iw("ImageLabel")
			v.Size = _un(0, 12, 0, 12)
			v.Position = _un(0.5, -6, 0.5, -6)
			v.BackgroundTransparency = 1
			v.Image = "rbxassetid://7733715400"
			v.ImageColor3 = _cr(15, 16, 21)
			v.ScaleType = Enum.ScaleType.Fit
			v.Visible = not not o
			v.Parent = p
			local w = _iw("TextLabel")
			w.RichText = _T
			w.Size = n and _un(1, -120, 1, 0) or _un(1, -50, 1, 0)
			w.Position = _un(0, 34, 0, 0)
			w.BackgroundTransparency = 1
			w.Text = f
			w.TextColor3 = q.Text
			w.Font = Enum.Font.Ubuntu
			w.TextSize = 12
			w.TextXAlignment = Enum.TextXAlignment.Left
			w.Parent = k
			local x = o
			local function y(c, e)
				x = not not c;
				(l:Create(
					p,
					_tw(0.15),
					{ BackgroundColor3 = x and q.Text or q.Elevated, BackgroundTransparency = x and 0 or 0.6 }
				)):Play()
				v.Visible = not not x;
				(l:Create(u, _tw(0.15), { Color = x and q.Text or q.Stroke })):Play()
				if e and h then
					_pc(h, x)
				end
			end
			local function z(e, g)
				y(e, _T)
				if g and r.ShowToggleNotifications then
					local c = ((f:gsub("<[^>]+>", "")):gsub("%s*%b()", "")):gsub("^%s*(.-)%s*$", "%1")
					local g = e and "ENABLED" or "DISABLED"
					local h = e and "success" or "warning"
					showNotification(c, g, h)
				end
				if c.autoSaveFTFConfig then
					c.autoSaveFTFConfig()
				end
			end
			local function A()
				z(not x, _T)
			end
			if j and j ~= "" then
				t[j] = A
				s.keybindSetters[j] = function(c)
					z(c, _F)
				end
				s.keybindGetters[j] = function()
					return x
				end
			end
			p.MouseButton1Click:Connect(A)
			local B = _iw("TextButton")
			B.Size = _un(1, n and -70 or 0, 1, 0)
			B.BackgroundTransparency = 1
			B.Text = ""
			B.Parent = k
			B.MouseButton1Click:Connect(A)
			if n then
				local c = createKeybindButton(k, j, A)
				c.Position = _un(1, -10, 0.5, 0)
			end
			k.MouseEnter:Connect(function()
				(l:Create(m, _tw(0.15), { Color = q.Stroke, Thickness = 1 })):Play();
				(l:Create(k, _tw(0.15), { BackgroundTransparency = 0.3 })):Play()
			end)
			k.MouseLeave:Connect(function()
				(l:Create(m, _tw(0.15), { Color = q.StrokeDim, Thickness = 0.9 })):Play();
				(l:Create(k, _tw(0.15), { BackgroundTransparency = 0.5 })):Play()
			end)
			local C = {
				setValue = y,
				Set = function(c, e)
					y(e, _T)
				end,
				Get = function()
					return x
				end,
				container = k,
			}
			registerSearchableFeature({
				name = f,
				parent = e,
				controlType = "Toggle",
				container = k,
				keybindName = j,
				controlRef = C,
				callback = A,
			})
			return C
		end
		createButton = function(c, e, f, g, h, i)
			local j = _iw("Frame")
			j.Size = _un(1, 0, 0, 32)
			j.BackgroundColor3 = q.Card
			j.BackgroundTransparency = 0.5
			j.BorderSizePixel = 0
			j.Parent = c;
			(_iw("UICorner", j)).CornerRadius = UDim.new(0, q.CardRadius)
			local k = _iw("UIStroke", j)
			k.Color = q.StrokeDim
			k.Thickness = 0.9
			local m = i ~= nil
			local n = _iw("TextLabel")
			n.RichText = _T
			n.Size = m and _un(1, -185, 1, 0) or _un(1, -110, 1, 0)
			n.Position = _un(0, 10, 0, 0)
			n.BackgroundTransparency = 1
			n.Text = e
			n.TextColor3 = q.Text
			n.Font = Enum.Font.Ubuntu
			n.TextSize = 12
			n.TextXAlignment = Enum.TextXAlignment.Left
			n.Parent = j
			local o = _iw("Frame")
			o.Size = _un(0, 90, 0, 20)
			o.Position = _un(1, -98, 0.5, -10)
			o.BackgroundColor3 = q.Elevated
			o.BorderSizePixel = 0
			o.Parent = j;
			(_iw("UICorner", o)).CornerRadius = UDim.new(0, 5)
			local p = _iw("UIStroke", o)
			p.Color = q.Stroke
			p.Thickness = 0.8
			local r = _iw("TextButton")
			r.Size = _un(1, 0, 1, 0)
			r.BackgroundTransparency = 1
			r.Text = ((f or "TRIGGER")):upper()
			r.TextColor3 = q.Text
			r.Font = Enum.Font.Ubuntu
			r.TextSize = 10.5
			r.AutoButtonColor = _F
			r.Parent = o
			r.MouseEnter:Connect(function()
				(l:Create(o, _tw(0.15), { BackgroundColor3 = _cr(34, 36, 46) })):Play()
			end)
			r.MouseLeave:Connect(function()
				(l:Create(o, _tw(0.15), { BackgroundColor3 = q.Elevated })):Play()
			end)
			local s = function()
				_pc(g)
			end
			if i and i ~= "" then
				t[i] = s
			end
			r.MouseButton1Click:Connect(s)
			if m then
				local c = createKeybindButton(j, i, s)
				c.Position = _un(1, -105, 0.5, 0)
			end
			registerSearchableFeature({ name = e, parent = c, controlType = "Button", container = j, keybindName = i, callback = s })
			return j
		end
		createSubToggle = function(e, f, g, h)
			local i = _iw("Frame")
			i.Size = _un(1, 0, 0, 24)
			i.BackgroundTransparency = 1
			i.BorderSizePixel = 0
			i.Parent = e
			local j = _iw("TextLabel")
			j.RichText = _T
			j.Size = _un(1, -60, 1, 0)
			j.Position = _un(0, 14, 0, 0)
			j.BackgroundTransparency = 1
			j.Text = f
			j.TextColor3 = q.TextSub
			j.Font = Enum.Font.Ubuntu
			j.TextSize = 11.5
			j.TextXAlignment = Enum.TextXAlignment.Left
			j.Parent = i
			local k = _iw("TextButton")
			k.Size = _un(0, 28, 0, 14)
			k.Position = _un(1, -38, 0.5, -7)
			k.BackgroundColor3 = g and q.Text or q.Elevated
			k.Text = ""
			k.AutoButtonColor = _F
			k.Parent = i;
			(_iw("UICorner", k)).CornerRadius = UDim.new(1, 0)
			local m = _iw("Frame")
			m.Size = _un(0, 10, 0, 10)
			m.Position = g and _un(1, -12, 0.5, -5) or _un(0, 2, 0.5, -5)
			m.BackgroundColor3 = g and _cr(15, 16, 21) or _cr(180, 180, 190)
			m.BorderSizePixel = 0
			m.Parent = k;
			(_iw("UICorner", m)).CornerRadius = UDim.new(1, 0)
			local n = not not g
			local function o(c, e)
				n = not not c;
				(l:Create(k, _tw(0.15), { BackgroundColor3 = n and q.Text or q.Elevated })):Play();
				(l:Create(
					m,
					_tw(0.15),
					{
						Position = n and _un(1, -12, 0.5, -5) or _un(0, 2, 0.5, -5),
						BackgroundColor3 = n and _cr(15, 16, 21) or _cr(180, 180, 190),
					}
				)):Play()
				if e and h then
					_pc(h, n)
				end
			end
			k.MouseButton1Click:Connect(function()
				o(not n, _T)
				if c.autoSaveFTFConfig then
					c.autoSaveFTFConfig()
				end
			end)
			local p = {
				setValue = function(c)
					o(c, _F)
				end,
				Set = function(c, e)
					o(e, _F)
				end,
				Get = function()
					return n
				end,
				container = i,
			}
			registerSearchableFeature({ name = f, parent = e, controlType = "SubToggle", container = i, controlRef = p, callback = h })
			return p
		end
		createCollapsibleGroup = function(c, e, f)
			local g = _iw("Frame")
			g.Size = _un(1, 0, 0, 0)
			g.BackgroundTransparency = 1
			g.AutomaticSize = Enum.AutomaticSize.Y
			g.BorderSizePixel = 0
			g.Parent = c
			local h = _iw("UIListLayout")
			h.SortOrder = Enum.SortOrder.LayoutOrder
			h.Padding = UDim.new(0, 4)
			h.Parent = g
			local i = _iw("TextButton")
			i.Size = _un(1, 0, 0, 32)
			i.BackgroundTransparency = 1
			i.BorderSizePixel = 0
			i.Text = ""
			i.AutoButtonColor = _F
			i.LayoutOrder = 1
			i.Parent = g
			local j = _iw("Frame")
			j.Size = _un(1, 0, 1, 0)
			j.BackgroundColor3 = q.Card
			j.BackgroundTransparency = 0.5
			j.BorderSizePixel = 0
			j.Parent = i;
			(_iw("UICorner", j)).CornerRadius = UDim.new(0, q.CardRadius)
			local k = _iw("UIStroke", j)
			k.Color = q.StrokeDim
			k.Thickness = 0.9
			local m = _iw("ImageLabel")
			m.Size = _un(0, 14, 0, 14)
			m.Position = _un(0, 10, 0.5, -7)
			m.BackgroundTransparency = 1
			m.Image = "rbxassetid://7733717755"
			m.ImageColor3 = q.TextSub
			m.ScaleType = Enum.ScaleType.Fit
			m.Parent = j
			local n = _iw("TextLabel")
			n.RichText = _T
			n.Size = _un(1, -36, 1, 0)
			n.Position = _un(0, 28, 0, 0)
			n.BackgroundTransparency = 1
			n.Text = e
			n.TextColor3 = q.Text
			n.Font = Enum.Font.Ubuntu
			n.TextSize = 12
			n.TextXAlignment = Enum.TextXAlignment.Left
			n.Parent = j
			local o = _iw("Frame")
			o.Size = _un(1, 0, 0, 0)
			o.BackgroundTransparency = 1
			o.BorderSizePixel = 0
			o.ClipsDescendants = _T
			o.LayoutOrder = 2
			o.Parent = g
			local p = _iw("UIListLayout")
			p.SortOrder = Enum.SortOrder.LayoutOrder
			p.Padding = UDim.new(0, 4)
			p.Parent = o
			local r = _iw("UIPadding")
			r.PaddingLeft = UDim.new(0, 12)
			r.PaddingRight = UDim.new(0, 2)
			r.Parent = o
			local s = _F
			local function t(c)
				if c == nil then
					s = not s
				else
					s = c
				end
				(l:Create(m, _tw(0.2), { Rotation = s and 90 or 0, ImageColor3 = s and q.Text or q.TextSub })):Play();
				(l:Create(k, _tw(0.2), { Color = s and q.Stroke or q.StrokeDim, Thickness = s and 1.1 or 0.9 })):Play()
				local e = s and p.AbsoluteContentSize.Y or 0
				(l:Create(o, _tw(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Size = _un(1, 0, 0, e) })):Play()
			end
			(p:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function()
				if s then
					o.Size = _un(1, 0, 0, p.AbsoluteContentSize.Y)
				end
			end)
			i.MouseButton1Click:Connect(function()
				t()
			end)
			local function u(c, e, f)
				return createSubToggle(o, c, e, f)
			end
			local w = { addSubToggle = u, content = o, toggleExpand = t, container = g }
			local x = resolveTabNameFromInstance(c) or v.currentBuildingTabName or "General"
			v.groupInfoByContent[o] = {
				groupObj = w,
				parentTab = x,
				sectionName = v.currentBuildingSectionName,
				groupTitle = cleanFeatureName(e),
			}
			registerSearchableFeature({ name = e, parent = c, controlType = "Group", container = g, parentGroup = w })
			return w
		end
		createColorWheel = function(e, f, g, h)
			if not g or _tf(g) ~= "Color3" then
				g = _cr(255, 255, 255)
			end
			local i, k, m = _C3.toHSV(g)
			local o = n and 150 or 160
			local p = _iw("Frame")
			p.Size = _un(1, 0, 0, 0)
			p.BackgroundTransparency = 1
			p.BorderSizePixel = 0
			p.AutomaticSize = Enum.AutomaticSize.Y
			p.Parent = e
			local r = _iw("UIListLayout")
			r.SortOrder = Enum.SortOrder.LayoutOrder
			r.Padding = UDim.new(0, 4)
			r.Parent = p
			local s = _iw("TextButton")
			s.Size = _un(1, 0, 0, 32)
			s.BackgroundColor3 = q.Card
			s.BackgroundTransparency = 0.5
			s.Text = ""
			s.AutoButtonColor = _F
			s.LayoutOrder = 1
			s.Parent = p;
			(_iw("UICorner", s)).CornerRadius = UDim.new(0, q.CardRadius)
			local t = _iw("UIStroke", s)
			t.Color = q.StrokeDim
			t.Thickness = 0.9
			local u = _iw("TextLabel")
			u.RichText = _T
			u.Size = _un(1, -135, 1, 0)
			u.Position = _un(0, 10, 0, 0)
			u.BackgroundTransparency = 1
			u.Text = f
			u.TextColor3 = q.Text
			u.Font = Enum.Font.Ubuntu
			u.TextSize = 12
			u.TextXAlignment = Enum.TextXAlignment.Left
			u.Parent = s
			local v = _iw("TextLabel")
			v.Size = _un(0, 60, 1, 0)
			v.Position = _un(1, -125, 0, 0)
			v.BackgroundTransparency = 1
			v.Text = _sf("#%02X%02X%02X", _mf(g.R * 255), _mf(g.G * 255), _mf(g.B * 255))
			v.TextColor3 = q.TextSub
			v.Font = Enum.Font.Code
			v.TextSize = 10.5
			v.TextXAlignment = Enum.TextXAlignment.Right
			v.Parent = s
			local w = _iw("Frame")
			w.Size = _un(0, 24, 0, 16)
			w.Position = _un(1, -55, 0.5, -8)
			w.BackgroundColor3 = g
			w.BorderSizePixel = 0
			w.Parent = s;
			(_iw("UICorner", w)).CornerRadius = UDim.new(0, 4)
			local x = _iw("UIStroke", w)
			x.Color = q.Stroke
			x.Thickness = 0.8
			local y = _iw("ImageLabel")
			y.Size = _un(0, 14, 0, 14)
			y.Position = _un(1, -22, 0.5, -7)
			y.BackgroundTransparency = 1
			y.Image = "rbxassetid://7733717755"
			y.ImageColor3 = q.TextSub
			y.ScaleType = Enum.ScaleType.Fit
			y.Parent = s
			local z = _iw("Frame")
			z.Size = _un(1, 0, 0, 0)
			z.BackgroundColor3 = q.Card
			z.BackgroundTransparency = 0.4
			z.BorderSizePixel = 0
			z.ClipsDescendants = _T
			z.LayoutOrder = 2
			z.Parent = p;
			(_iw("UICorner", z)).CornerRadius = UDim.new(0, q.CardRadius)
			local A = _iw("UIStroke", z)
			A.Color = q.StrokeDim
			A.Thickness = 0.8
			local B = _F
			s.MouseButton1Click:Connect(function()
				B = not B;
				(l:Create(y, _tw(0.15), { Rotation = B and 90 or 0 })):Play();
				(l:Create(
					z,
					_tw(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
					{ Size = _un(1, 0, 0, B and o or 0) }
				)):Play()
			end)
			local C = _iw("Frame")
			C.Size = _un(1, -16, 0, n and 110 or 118)
			C.Position = _un(0, 8, 0, 8)
			C.BackgroundTransparency = 1
			C.Parent = z
			local D = _iw("Frame")
			D.Size = _un(1, -54, 1, 0)
			D.Position = _un(0, 0, 0, 0)
			D.BackgroundColor3 = _C3.fromHSV(i, 1, 1)
			D.BorderSizePixel = 0
			D.ClipsDescendants = _T
			D.Parent = C;
			(_iw("UICorner", D)).CornerRadius = UDim.new(0, 5)
			local E = _iw("UIStroke", D)
			E.Color = q.StrokeDim
			E.Thickness = 0.8
			local F = _iw("Frame")
			F.Size = _un(1, 0, 1, 0)
			F.BackgroundColor3 = _cr(255, 255, 255)
			F.BorderSizePixel = 0
			F.Parent = D
			local G = _iw("UIGradient")
			G.Color = ColorSequence.new(_cr(255, 255, 255), _cr(255, 255, 255))
			G.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) })
			G.Rotation = 0
			G.Parent = F
			local H = _iw("Frame")
			H.Size = _un(1, 0, 1, 0)
			H.BackgroundColor3 = _cr(0, 0, 0)
			H.BorderSizePixel = 0
			H.ZIndex = 2
			H.Parent = D
			local I = _iw("UIGradient")
			I.Color = ColorSequence.new(_cr(0, 0, 0), _cr(0, 0, 0))
			I.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) })
			I.Rotation = 90
			I.Parent = H
			local J = _iw("Frame")
			J.Size = _un(0, 12, 0, 12)
			J.AnchorPoint = _v2(0.5, 0.5)
			J.Position = _un(k, 0, 1 - m, 0)
			J.BackgroundColor3 = _cr(255, 255, 255)
			J.BorderSizePixel = 0
			J.ZIndex = 5
			J.Parent = D;
			(_iw("UICorner", J)).CornerRadius = UDim.new(1, 0)
			local K = _iw("UIStroke", J)
			K.Color = _cr(20, 22, 28)
			K.Thickness = 1.8
			local L = _iw("TextButton")
			L.Size = _un(1, 0, 1, 0)
			L.BackgroundTransparency = 1
			L.Text = ""
			L.AutoButtonColor = _F
			L.ZIndex = 4
			L.Parent = D
			local M = _iw("Frame")
			M.Size = _un(0, 44, 1, 0)
			M.Position = _un(1, -44, 0, 0)
			M.BackgroundColor3 = g
			M.BorderSizePixel = 0
			M.Parent = C;
			(_iw("UICorner", M)).CornerRadius = UDim.new(0, 5)
			local N = _iw("UIStroke", M)
			N.Color = q.Stroke
			N.Thickness = 1
			local O = _iw("Frame")
			O.Size = _un(1, -16, 0, 16)
			O.Position = _un(0, 8, 0, 130)
			O.BackgroundColor3 = _cr(255, 255, 255)
			O.BorderSizePixel = 0
			O.Parent = z;
			(_iw("UICorner", O)).CornerRadius = UDim.new(0, 4)
			local P = _iw("UIStroke", O)
			P.Color = q.StrokeDim
			P.Thickness = 0.8
			local Q = _iw("UIGradient")
			Q.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, _C3.fromHSV(0, 1, 1)),
				ColorSequenceKeypoint.new(0.17, _C3.fromHSV(0.17, 1, 1)),
				ColorSequenceKeypoint.new(0.33, _C3.fromHSV(0.33, 1, 1)),
				ColorSequenceKeypoint.new(0.5, _C3.fromHSV(0.5, 1, 1)),
				ColorSequenceKeypoint.new(0.67, _C3.fromHSV(0.67, 1, 1)),
				ColorSequenceKeypoint.new(0.83, _C3.fromHSV(0.83, 1, 1)),
				ColorSequenceKeypoint.new(1, _C3.fromHSV(1, 1, 1)),
			})
			Q.Parent = O
			local R = _iw("Frame")
			R.Size = _un(0, 8, 1, 4)
			R.AnchorPoint = _v2(0.5, 0.5)
			R.Position = _un(i, 0, 0.5, 0)
			R.BackgroundColor3 = _cr(255, 255, 255)
			R.BorderSizePixel = 0
			R.ZIndex = 5
			R.Parent = O;
			(_iw("UICorner", R)).CornerRadius = UDim.new(0, 2)
			local S = _iw("UIStroke", R)
			S.Color = _cr(20, 22, 28)
			S.Thickness = 1.2
			local T = _iw("TextButton")
			T.Size = _un(1, 0, 1, 0)
			T.BackgroundTransparency = 1
			T.Text = ""
			T.AutoButtonColor = _F
			T.ZIndex = 4
			T.Parent = O
			local function U()
				return _C3.fromHSV(i, k, m)
			end
			local function V(c)
				local e = U()
				D.BackgroundColor3 = _C3.fromHSV(i, 1, 1)
				M.BackgroundColor3 = e
				if w then
					w.BackgroundColor3 = e
				end
				v.Text = _sf("#%02X%02X%02X", _mf(e.R * 255), _mf(e.G * 255), _mf(e.B * 255))
				J.Position = _un(k, 0, 1 - m, 0)
				R.Position = _un(i, 0, 0.5, 0)
				if c and h then
					_pc(h, e)
				end
			end
			local W = _F
			local function X(c)
				local e = _mc((c.Position.X - D.AbsolutePosition.X) / D.AbsoluteSize.X, 0, 1)
				local f = _mc((c.Position.Y - D.AbsolutePosition.Y) / D.AbsoluteSize.Y, 0, 1)
				k = e
				m = 1 - f
				V(_T)
			end
			L.InputBegan:Connect(function(c)
				if
					c.UserInputType == Enum.UserInputType.MouseButton1
					or c.UserInputType == Enum.UserInputType.Touch
				then
					W = _T
					X(c)
				end
			end)
			local Y = _F
			local function Z(c)
				local e = _mc((c.Position.X - O.AbsolutePosition.X) / O.AbsoluteSize.X, 0, 1)
				i = e
				V(_T)
			end
			T.InputBegan:Connect(function(c)
				if
					c.UserInputType == Enum.UserInputType.MouseButton1
					or c.UserInputType == Enum.UserInputType.Touch
				then
					Y = _T
					Z(c)
				end
			end)
			c.track(j.UserInputService.InputChanged:Connect(function(c)
				if
					c.UserInputType == Enum.UserInputType.MouseMovement
					or c.UserInputType == Enum.UserInputType.Touch
				then
					if W then
						X(c)
					elseif Y then
						Z(c)
					end
				end
			end))
			c.track(j.UserInputService.InputEnded:Connect(function(c)
				if
					c.UserInputType == Enum.UserInputType.MouseButton1
					or c.UserInputType == Enum.UserInputType.Touch
				then
					W = _F
					Y = _F
				end
			end))
			V(_F)
			registerSearchableFeature({ name = f, parent = e, controlType = "ColorWheel", container = p, callback = h })
			return {
				container = p,
				setColor = function(c, e)
					if _tf(c) ~= "Color3" then
						return
					end
					i, k, m = _C3.toHSV(c)
					V(e == _T)
				end,
				Set = function(c, e)
					if _tf(e) ~= "Color3" then
						return
					end
					i, k, m = _C3.toHSV(e)
					V(_F)
				end,
				Get = function()
					return _C3.fromHSV(i, k, m)
				end,
			}
		end
		createSelector, createSlider, createSliderFloat = nil, nil, nil
		createCollapsibleToggle = function(e, f, g, h, i, j)
			local k = _iw("Frame")
			k.Size = _un(1, 0, 0, 0)
			k.BackgroundTransparency = 1
			k.AutomaticSize = Enum.AutomaticSize.Y
			k.BorderSizePixel = 0
			k.Parent = e
			local m = _iw("UIListLayout")
			m.SortOrder = Enum.SortOrder.LayoutOrder
			m.Padding = UDim.new(0, 4)
			m.Parent = k
			local n = _iw("TextButton")
			n.Size = _un(1, 0, 0, 32)
			n.BackgroundTransparency = 1
			n.BorderSizePixel = 0
			n.Text = ""
			n.AutoButtonColor = _F
			n.LayoutOrder = 1
			n.Parent = k
			local o = _iw("Frame")
			o.Size = _un(1, 0, 1, 0)
			o.BackgroundColor3 = q.Card
			o.BackgroundTransparency = 0.5
			o.BorderSizePixel = 0
			o.Parent = n;
			(_iw("UICorner", o)).CornerRadius = UDim.new(0, q.CardRadius)
			local p = _iw("UIStroke", o)
			p.Color = q.StrokeDim
			p.Thickness = g and 1.1 or 0.9
			local u = _iw("ImageLabel")
			u.Size = _un(0, 14, 0, 14)
			u.Position = _un(0, 10, 0.5, -7)
			u.BackgroundTransparency = 1
			u.Image = "rbxassetid://7733717755"
			u.ImageColor3 = q.TextSub
			u.ScaleType = Enum.ScaleType.Fit
			u.Parent = o
			local w = j ~= nil
			local x = _iw("TextLabel")
			x.RichText = _T
			x.Size = w and _un(1, -145, 1, 0) or _un(1, -80, 1, 0)
			x.Position = _un(0, 28, 0, 0)
			x.BackgroundTransparency = 1
			x.Text = f
			x.TextColor3 = q.Text
			x.Font = Enum.Font.Ubuntu
			x.TextSize = 12
			x.TextXAlignment = Enum.TextXAlignment.Left
			x.Parent = o
			local y = _iw("TextButton")
			y.Size = _un(0, 32, 0, 16)
			y.Position = _un(1, -42, 0.5, -8)
			y.BackgroundColor3 = g and q.Text or q.Elevated
			y.Text = ""
			y.AutoButtonColor = _F
			y.Parent = o;
			(_iw("UICorner", y)).CornerRadius = UDim.new(1, 0)
			local z = _iw("Frame")
			z.Size = _un(0, 12, 0, 12)
			z.Position = g and _un(1, -14, 0.5, -6) or _un(0, 2, 0.5, -6)
			z.BackgroundColor3 = g and _cr(15, 16, 21) or _cr(180, 180, 190)
			z.BorderSizePixel = 0
			z.Parent = y;
			(_iw("UICorner", z)).CornerRadius = UDim.new(1, 0)
			local A = _iw("Frame")
			A.Size = _un(1, 0, 0, 0)
			A.BackgroundTransparency = 1
			A.BorderSizePixel = 0
			A.ClipsDescendants = _T
			A.LayoutOrder = 2
			A.Parent = k
			local B = _iw("UIListLayout")
			B.SortOrder = Enum.SortOrder.LayoutOrder
			B.Padding = UDim.new(0, 4)
			B.Parent = A
			local C = _iw("UIPadding")
			C.PaddingLeft = UDim.new(0, 12)
			C.PaddingRight = UDim.new(0, 2)
			C.Parent = A
			local D = _F
			local E = not not g
			local function F(c)
				if c == nil then
					D = not D
				else
					D = c
				end
				(l:Create(u, _tw(0.2), { Rotation = D and 90 or 0, ImageColor3 = D and q.Text or q.TextSub })):Play()
				local e = D and B.AbsoluteContentSize.Y or 0
				(l:Create(A, _tw(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Size = _un(1, 0, 0, e) })):Play()
			end
			local function G(c, e)
				E = not not c;
				(l:Create(y, _tw(0.15), { BackgroundColor3 = E and q.Text or q.Elevated })):Play();
				(l:Create(
					z,
					_tw(0.15),
					{
						Position = E and _un(1, -14, 0.5, -6) or _un(0, 2, 0.5, -6),
						BackgroundColor3 = E and _cr(15, 16, 21) or _cr(180, 180, 190),
					}
				)):Play();
				(l:Create(p, _tw(0.15), { Color = E and q.Stroke or q.StrokeDim, Thickness = E and 1.1 or 0.9 })):Play()
				if e and h then
					_pc(h, E)
				end
			end
			local function H(e, g)
				G(e, _T)
				if g and r.ShowToggleNotifications then
					local c = ((f:gsub("<[^>]+>", "")):gsub("%s*%b()", "")):gsub("^%s*(.-)%s*$", "%1")
					local g = e and "ENABLED" or "DISABLED"
					local h = e and "success" or "warning"
					showNotification(c, g, h)
				end
				if c.autoSaveFTFConfig then
					c.autoSaveFTFConfig()
				end
			end
			local function I()
				H(not E, _T)
			end
			if j and j ~= "" then
				t[j] = I
				s.keybindSetters[j] = function(c)
					H(c, _F)
				end
				s.keybindGetters[j] = function()
					return E
				end
			end
			y.MouseButton1Click:Connect(I)
			n.MouseButton1Click:Connect(function()
				F()
			end)
			if w then
				local c = createKeybindButton(o, j, I)
				c.Position = _un(1, -50, 0.5, 0)
			end
			(B:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function()
				if D then
					A.Size = _un(1, 0, 0, B.AbsoluteContentSize.Y)
				end
			end)
			local J = {
				setValue = G,
				Set = function(c, e)
					G(e, _T)
				end,
				Get = function()
					return E
				end,
				Content = A,
				content = A,
				container = k,
				toggleExpand = F,
				addSubToggle = function(c, e, f)
					return createSubToggle(A, c, e, f)
				end,
				AddToggle = function(c, e)
					return createToggle(A, e.Name, e.Default, e.Callback, nil, e.Keybind)
				end,
				AddSlider = function(c, e)
					return createSlider(A, e.Name, e.Min, e.Max, e.Default, e.Callback, nil, e.Step, e.Suffix)
				end,
				AddDropdown = function(c, e)
					return createSelector(A, e.Name, e.Options, e.Options, e.Default, e.Callback)
				end,
				AddButton = function(c, e)
					return createButton(A, e.Name, e.ButtonText or "RUN", e.Callback)
				end,
				AddColor = function(c, e)
					return createColorWheel(A, e.Name, e.Default, e.Callback)
				end,
			}
			local K = resolveTabNameFromInstance(e) or v.currentBuildingTabName or "General"
			v.groupInfoByContent[A] = {
				groupObj = J,
				parentTab = K,
				sectionName = v.currentBuildingSectionName,
				groupTitle = cleanFeatureName(f),
			}
			registerSearchableFeature({
				name = f,
				parent = e,
				controlType = "CollapsibleToggle",
				container = k,
				parentGroup = J,
				keybindName = j,
				controlRef = J,
				callback = I,
			})
			return J
		end
		createSelector = function(c, e, f, g, h, i)
			f = f or {}
			g = g or f
			local j = _iw("Frame")
			j.Size = _un(1, 0, 0, 0)
			j.BackgroundTransparency = 1
			j.AutomaticSize = Enum.AutomaticSize.Y
			j.BorderSizePixel = 0
			j.Parent = c
			local k = _iw("UIListLayout")
			k.SortOrder = Enum.SortOrder.LayoutOrder
			k.Padding = UDim.new(0, 3)
			k.Parent = j
			local m = _iw("TextButton")
			m.Size = _un(1, 0, 0, 32)
			m.BackgroundColor3 = q.Card
			m.BackgroundTransparency = 0.5
			m.BorderSizePixel = 0
			m.Text = ""
			m.AutoButtonColor = _F
			m.LayoutOrder = 1
			m.Parent = j;
			(_iw("UICorner", m)).CornerRadius = UDim.new(0, q.CardRadius)
			local n = _iw("UIStroke", m)
			n.Color = q.StrokeDim
			n.Thickness = 0.9
			local o = _iw("TextLabel")
			o.RichText = _T
			o.Size = _un(1, -155, 1, 0)
			o.Position = _un(0, 10, 0, 0)
			o.BackgroundTransparency = 1
			o.Text = e
			o.TextColor3 = q.Text
			o.Font = Enum.Font.Ubuntu
			o.TextSize = 12
			o.TextXAlignment = Enum.TextXAlignment.Left
			o.Parent = m
			local p = _iw("Frame")
			p.Size = _un(0, 130, 0, 22)
			p.Position = _un(1, -138, 0.5, -11)
			p.BackgroundColor3 = q.Elevated
			p.BorderSizePixel = 0
			p.Parent = m;
			(_iw("UICorner", p)).CornerRadius = UDim.new(0, 5)
			local r = _iw("UIStroke", p)
			r.Color = q.Stroke
			r.Thickness = 0.8
			local s = _iw("TextLabel")
			s.Size = _un(1, -22, 1, 0)
			s.Position = _un(0, 8, 0, 0)
			s.BackgroundTransparency = 1
			s.Text = "None"
			s.TextColor3 = _cr(240, 242, 250)
			s.Font = Enum.Font.Ubuntu
			s.TextSize = 11
			s.TextXAlignment = Enum.TextXAlignment.Left
			s.TextTruncate = Enum.TextTruncate.AtEnd
			s.Parent = p
			local t = _iw("ImageLabel")
			t.Size = _un(0, 14, 0, 14)
			t.Position = _un(1, -18, 0.5, -7)
			t.BackgroundTransparency = 1
			t.Image = "rbxassetid://7733717447"
			t.ImageColor3 = q.TextSub
			t.ScaleType = Enum.ScaleType.Fit
			t.Parent = p
			local u = _iw("Frame")
			u.Name = "DropdownMenu"
			u.Size = _un(1, 0, 0, 0)
			u.BackgroundColor3 = _cr(15, 16, 21)
			u.BackgroundTransparency = 0.15
			u.BorderSizePixel = 0
			u.ClipsDescendants = _T
			u.Visible = _F
			u.AutomaticSize = Enum.AutomaticSize.Y
			u.LayoutOrder = 2
			u.Parent = j;
			(_iw("UICorner", u)).CornerRadius = UDim.new(0, q.CardRadius)
			local v = _iw("UIStroke", u)
			v.Color = q.Stroke
			v.Thickness = 0.9
			local w = _iw("UIListLayout")
			w.SortOrder = Enum.SortOrder.LayoutOrder
			w.Padding = UDim.new(0, 2)
			w.Parent = u
			local x = _iw("UIPadding", u)
			x.PaddingTop = UDim.new(0, 4)
			x.PaddingBottom = UDim.new(0, 4)
			x.PaddingLeft = UDim.new(0, 4)
			x.PaddingRight = UDim.new(0, 4)
			local y = _F
			local z = h
			local function A(c)
				y = (c ~= nil) and c or not y
				u.Visible = y;
				(l:Create(t, _tw(0.15), { Rotation = y and 180 or 0 })):Play();
				(l:Create(r, _tw(0.15), { Color = y and q.Accent or q.Stroke })):Play();
				(l:Create(n, _tw(0.15), { Color = y and q.Stroke or q.StrokeDim })):Play()
			end
			local function B()
				for c, e in _ip(u:GetChildren()) do
					if e:IsA("TextButton") then
						e:Destroy()
					end
				end
				for c, e in _ip(f) do
					local f = g[c]
					local h = (f == z)
					local j = _iw("TextButton")
					j.Size = _un(1, 0, 0, 26)
					j.BackgroundColor3 = h and _cr(28, 30, 40) or _cr(15, 16, 21)
					j.BackgroundTransparency = h and 0 or 1
					j.BorderSizePixel = 0
					j.Text = ""
					j.AutoButtonColor = _F
					j.Parent = u;
					(_iw("UICorner", j)).CornerRadius = UDim.new(0, 5)
					local k = _iw("TextLabel")
					k.Size = _un(1, -26, 1, 0)
					k.Position = _un(0, 8, 0, 0)
					k.BackgroundTransparency = 1
					k.Text = _ts(e)
					k.TextColor3 = h and _cr(255, 255, 255) or _cr(160, 165, 180)
					k.Font = Enum.Font.Ubuntu
					k.TextSize = 11.5
					k.TextXAlignment = Enum.TextXAlignment.Left
					k.Parent = j
					local m = _iw("ImageLabel")
					m.Size = _un(0, 14, 0, 14)
					m.Position = _un(1, -20, 0.5, -7)
					m.BackgroundTransparency = 1
					m.Image = "rbxassetid://7733715400"
					m.ImageColor3 = _cr(255, 255, 255)
					m.ScaleType = Enum.ScaleType.Fit
					m.Visible = h
					m.Parent = j
					j.MouseEnter:Connect(function()
						if f ~= z then
							(l:Create(
								j,
								_tw(0.12),
								{ BackgroundTransparency = 0.5, BackgroundColor3 = _cr(24, 25, 34) }
							)):Play();
							(l:Create(k, _tw(0.12), { TextColor3 = _cr(230, 235, 245) })):Play()
						end
					end)
					j.MouseLeave:Connect(function()
						if f ~= z then
							(l:Create(j, _tw(0.12), { BackgroundTransparency = 1 })):Play();
							(l:Create(k, _tw(0.12), { TextColor3 = _cr(160, 165, 180) })):Play()
						end
					end)
					j.MouseButton1Click:Connect(function()
						z = f
						s.Text = _ts(e)
						A(_F)
						B()
						if i then
							_pc(i, f)
						end
					end)
					if h then
						s.Text = _ts(e)
					end
				end
			end
			local function C(c, e)
				z = c
				for e, g in _ip(g) do
					if g == c then
						s.Text = _ts(f[e] or c)
						break
					end
				end
				B()
				if e and i then
					_pc(i, c)
				end
			end
			local function D(c, e, h)
				f = c or {}
				g = e or f
				C(h ~= nil and h or g[1])
			end
			m.MouseButton1Click:Connect(function()
				A()
			end)
			B()
			local E = {
				setValue = C,
				Set = function(c, e)
					C(e, _T)
				end,
				Get = function()
					return z
				end,
				updateOptions = D,
				Refresh = function(c, e, f)
					D(e, e, z)
				end,
				toggleDropdown = A,
				container = j,
			}
			registerSearchableFeature({ name = e, parent = c, controlType = "Selector", container = j, controlRef = E, callback = i })
			return E
		end
		createSlider = function(e, f, g, h, i, k, m, n, o)
			local p = nil
			local r = ""
			if type(n) == "number" then
				p = n
				if type(o) == "string" then
					r = o
				end
			elseif type(n) == "string" then
				r = n
			elseif type(o) == "string" then
				r = o
			end
			local s = _iw("Frame")
			s.Size = _un(1, 0, 0, 38)
			s.BackgroundColor3 = q.Card
			s.BackgroundTransparency = 0.5
			s.BorderSizePixel = 0
			s.Parent = e;
			(_iw("UICorner", s)).CornerRadius = UDim.new(0, q.CardRadius)
			local t = _iw("UIStroke", s)
			t.Color = q.StrokeDim
			t.Thickness = 0.9
			local u = _iw("TextLabel")
			u.RichText = _T
			u.Size = _un(0.6, 0, 0, 18)
			u.Position = _un(0, 10, 0, 4)
			u.BackgroundTransparency = 1
			u.Text = f
			u.TextColor3 = q.Text
			u.Font = Enum.Font.Ubuntu
			u.TextSize = 12
			u.TextXAlignment = Enum.TextXAlignment.Left
			u.Parent = s
			local function v(c)
				local e = _tn(c) or 0
				if type(p) == "number" and (p > 0 and p < 0.1) then
					if h then
						return _sf("%.2f / %.2f%s", e, h, r)
					end
					return _sf("%.2f%s", e, r)
				end
				if h then
					return _ts(math.round(e * 100) / 100) .. (" / " .. (_ts(h) .. r))
				end
				return _ts(math.round(e * 100) / 100) .. r
			end
			local w = i or g
			local x = _iw("TextBox")
			x.Size = _un(0, 100, 0, 18)
			x.Position = _un(1, -110, 0, 4)
			x.BackgroundTransparency = 1
			x.Text = v(w)
			x.TextColor3 = q.TextSub
			x.Font = Enum.Font.Ubuntu
			x.TextSize = 11
			x.TextXAlignment = Enum.TextXAlignment.Right
			x.ClearTextOnFocus = _F
			x.Parent = s
			local y = _iw("TextButton")
			y.Size = _un(1, -20, 0, 3)
			y.Position = _un(0, 10, 0, 26)
			y.BackgroundColor3 = _cr(32, 34, 43)
			y.BorderSizePixel = 0
			y.Text = ""
			y.AutoButtonColor = _F
			y.Parent = s;
			(_iw("UICorner", y)).CornerRadius = UDim.new(1, 0)
			local z = _iw("Frame")
			z.Size = _un(0, 0, 1, 0)
			z.BackgroundColor3 = q.Text
			z.BorderSizePixel = 0
			z.Parent = y;
			(_iw("UICorner", z)).CornerRadius = UDim.new(1, 0)
			local A = _iw("Frame")
			A.Size = _un(0, 9, 0, 9)
			A.Position = _un(0, -4, 0.5, -4)
			A.BackgroundColor3 = _cr(255, 255, 255)
			A.BorderSizePixel = 0
			A.Parent = y;
			(_iw("UICorner", A)).CornerRadius = UDim.new(1, 0)
			local function B(e, f)
				w = e
				local i = _mc((e - g) / (h - g), 0, 1)
				z.Size = _un(i, 0, 1, 0)
				A.Position = _un(i, -4, 0.5, -4)
				if not x:IsFocused() then
					x.Text = v(e)
				end
				if f and k then
					_pc(k, e)
				end
				if f and c.autoSaveFTFConfig then
					c.autoSaveFTFConfig()
				end
			end
			x.FocusLost:Connect(function()
				local c = x.Text:gsub("[^%d%.%-]", "")
				local e = _tn(c)
				if e then
					e = _mc(e, g, h)
					B(e, _T)
				else
					x.Text = v(w)
				end
			end)
			local C = _F
			local function D(c)
				local e = _mc((c.Position.X - y.AbsolutePosition.X) / y.AbsoluteSize.X, 0, 1)
				local f = g + (e * (h - g))
				if p and p > 0 then
					f = math.round((f - g) / p) * p + g
					f = _mc(f, g, h)
				else
					f = math.round(f * 100) / 100
				end
				B(f, _T)
			end
			y.InputBegan:Connect(function(c)
				if
					c.UserInputType == Enum.UserInputType.MouseButton1
					or c.UserInputType == Enum.UserInputType.Touch
				then
					C = _T
					D(c)
				end
			end)
			c.track(j.UserInputService.InputChanged:Connect(function(c)
				if
					C
					and (
						c.UserInputType == Enum.UserInputType.MouseMovement
						or c.UserInputType == Enum.UserInputType.Touch
					)
				then
					D(c)
				end
			end))
			c.track(j.UserInputService.InputEnded:Connect(function(c)
				if
					c.UserInputType == Enum.UserInputType.MouseButton1
					or c.UserInputType == Enum.UserInputType.Touch
				then
					C = _F
				end
			end))
			B(i or g, _F)
			s.MouseEnter:Connect(function()
				(l:Create(t, _tw(0.15), { Color = q.Stroke, Thickness = 1 })):Play();
				(l:Create(s, _tw(0.15), { BackgroundTransparency = 0.3 })):Play()
			end)
			s.MouseLeave:Connect(function()
				(l:Create(t, _tw(0.15), { Color = q.StrokeDim, Thickness = 0.9 })):Play();
				(l:Create(s, _tw(0.15), { BackgroundTransparency = 0.5 })):Play()
			end)
			local E = {
				setValue = B,
				Set = function(c, e)
					B(e, _T)
				end,
				Get = function()
					return w
				end,
				container = s,
			}
			registerSearchableFeature({ name = f, parent = e, controlType = "Slider", container = s, controlRef = E, callback = k })
			return E
		end
		createSliderFloat = function(a, b, c, d, e, f, g, h)
			return createSlider(a, b, c, d, e, f, g, h or 0.01)
		end
		createInput = function(c, e, f, g, h, i, j)
			local k = i ~= nil
			local l = k and 48 or 32
			local m = _iw("Frame")
			m.Size = _un(1, 0, 0, l)
			m.BackgroundColor3 = q.Card
			m.BackgroundTransparency = 0.5
			m.BorderSizePixel = 0
			m.Parent = c;
			(_iw("UICorner", m)).CornerRadius = UDim.new(0, q.CardRadius)
			local n = _iw("UIStroke", m)
			n.Color = q.StrokeDim
			n.Thickness = 0.9
			if k then
				local c = _iw("TextLabel")
				c.RichText = _T
				c.Size = _un(1, -16, 0, 18)
				c.Position = _un(0, 10, 0, 4)
				c.BackgroundTransparency = 1
				c.Text = e
				c.TextColor3 = q.Text
				c.Font = Enum.Font.Ubuntu
				c.TextSize = 12
				c.TextXAlignment = Enum.TextXAlignment.Left
				c.Parent = m
				local k = _iw("Frame")
				k.Size = _un(1, -74, 0, 20)
				k.Position = _un(0, 10, 0, 23)
				k.BackgroundColor3 = q.Elevated
				k.BorderSizePixel = 0
				k.Parent = m;
				(_iw("UICorner", k)).CornerRadius = UDim.new(0, 5)
				local l = _iw("TextBox")
				l.Size = _un(1, -10, 1, 0)
				l.Position = _un(0, 5, 0, 0)
				l.BackgroundTransparency = 1
				l.Text = _ts(g or "")
				l.PlaceholderText = f or "0"
				l.PlaceholderColor3 = q.Muted
				l.TextColor3 = q.Text
				l.Font = Enum.Font.Ubuntu
				l.TextSize = 11
				l.ClearTextOnFocus = _F
				l.Parent = k
				local n = _iw("TextButton")
				n.Size = _un(0, 54, 0, 20)
				n.Position = _un(1, -60, 0, 23)
				n.BackgroundColor3 = q.Text
				n.Text = i or "▶ PLAY"
				n.TextColor3 = _cr(15, 16, 21)
				n.Font = Enum.Font.Ubuntu
				n.TextSize = 10
				n.AutoButtonColor = _T
				n.Parent = m;
				(_iw("UICorner", n)).CornerRadius = UDim.new(0, 5)
				n.MouseButton1Click:Connect(function()
					if j then
						j(l.Text)
					end
				end)
				l.FocusLost:Connect(function()
					if h then
						_pc(h, l.Text)
					end
				end)
				return {
					container = m,
					textBox = l,
					setValue = function(c)
						l.Text = _ts(c)
					end,
				}
			else
				local c = _iw("TextLabel")
				c.RichText = _T
				c.Size = _un(0.55, 0, 1, 0)
				c.Position = _un(0, 10, 0, 0)
				c.BackgroundTransparency = 1
				c.Text = e
				c.TextColor3 = q.Text
				c.Font = Enum.Font.Ubuntu
				c.TextSize = 12
				c.TextXAlignment = Enum.TextXAlignment.Left
				c.Parent = m
				local i = _iw("Frame")
				i.Size = _un(0, 110, 0, 20)
				i.Position = _un(1, -120, 0.5, -10)
				i.BackgroundColor3 = q.Elevated
				i.BorderSizePixel = 0
				i.Parent = m;
				(_iw("UICorner", i)).CornerRadius = UDim.new(0, 5)
				local j = _iw("TextBox")
				j.Size = _un(1, -10, 1, 0)
				j.Position = _un(0, 5, 0, 0)
				j.BackgroundTransparency = 1
				j.Text = _ts(g or "")
				j.PlaceholderText = f or "value"
				j.PlaceholderColor3 = q.Muted
				j.TextColor3 = q.Text
				j.Font = Enum.Font.Ubuntu
				j.TextSize = 11
				j.ClearTextOnFocus = _F
				j.Parent = i
				j.FocusLost:Connect(function()
					if h then
						_pc(h, j.Text)
					end
				end)
				return {
					container = m,
					textBox = j,
					setValue = function(c)
						j.Text = _ts(c)
					end,
				}
			end
		end
		createLabel = function(c, e)
			local f = _iw("Frame")
			f.Size = _un(1, 0, 0, 28)
			f.BackgroundColor3 = q.Card
			f.BackgroundTransparency = 0.5
			f.BorderSizePixel = 0
			f.Parent = c;
			(_iw("UICorner", f)).CornerRadius = UDim.new(0, q.CardRadius)
			local g = _iw("UIStroke", f)
			g.Color = q.StrokeDim
			g.Thickness = 0.9
			local h = _iw("TextLabel", f)
			h.Size = _un(1, -20, 1, 0)
			h.Position = _un(0, 10, 0, 0)
			h.BackgroundTransparency = 1
			h.RichText = _T
			h.Text = _ts(e)
			h.TextColor3 = q.TextSub
			h.Font = Enum.Font.Ubuntu
			h.TextSize = 12
			h.TextXAlignment = Enum.TextXAlignment.Left
			return {
				container = f,
				label = h,
				Set = function(c, e)
					h.Text = _ts(e)
				end,
			}
		end
		if n then
			_pc(function()
				local c = _iw("ScreenGui")
				c.Name = "KAT_MobileHUD"
				c.ResetOnSpawn = _F
				c.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
				c.DisplayOrder = 99997
				c.IgnoreGuiInset = _T
				_pc(function()
					c.Parent = m
				end)
				if not c.Parent then
					c.Parent = k:FindFirstChildOfClass("PlayerGui")
				end
				local e = _iw("TextButton")
				e.Name = "MobileToggleMenu"
				e.Size = _un(0, 44, 0, 44)
				e.Position = _un(0.85, -20, 0.22, 0)
				e.BackgroundColor3 = _cr(18, 20, 26)
				e.BackgroundTransparency = 0.2
				e.Text = "MENU"
				e.TextColor3 = _cr(255, 255, 255)
				e.Font = Enum.Font.Ubuntu
				e.TextSize = 10
				e.ZIndex = 998
				e.Parent = c;
				(_iw("UICorner", e)).CornerRadius = UDim.new(0.5, 0)
				local f = _iw("UIStroke", e)
				f.Color = _cr(240, 242, 250)
				f.Thickness = 1.2
				local g, h = nil, nil
				local i = _F
				e.InputBegan:Connect(function(c)
					if
						c.UserInputType == Enum.UserInputType.Touch
						or c.UserInputType == Enum.UserInputType.MouseButton1
					then
						g = c.Position
						h = e.Position
						i = _F
						local f
						f = c.Changed:Connect(function()
							if c.UserInputState == Enum.UserInputState.End then
								if f then
									f:Disconnect()
								end
								if not i then
									toggleUI()
								end
							end
						end)
					end
				end)
				e.InputChanged:Connect(function(c)
					if
						(
							c.UserInputType == Enum.UserInputType.Touch
							or c.UserInputType == Enum.UserInputType.MouseMovement
						) and g
					then
						local f = c.Position - g
						if f.Magnitude > 5 then
							i = _T
						end
						e.Position = _un(h.X.Scale, h.X.Offset + f.X, h.Y.Scale, h.Y.Offset + f.Y)
					end
				end)
			end)
		end
		local ac = CTX.HypnosisClassic()
		showNotification = ac.showNotification
		switchTab = ac.switchTab
		toggleUI = ac.toggleUI
		createTab = ac.createTab
		createSection = ac.createSection
		createToggle = ac.createToggle
		createSubToggle = ac.createSubToggle
		createCollapsibleToggle = ac.createCollapsibleToggle
		createCollapsibleGroup = ac.createCollapsibleGroup
		createSlider = ac.createSlider
		createSliderFloat = ac.createSliderFloat
		createButton = ac.createButton
		createSelector = ac.createSelector
		createInput = ac.createInput
		createColorWheel = ac.createColorWheel
		createLabel = ac.createLabel
		Tabs = {
			Home = createTab("Home", "rbxassetid://7733960981", "Dashboard"),
			Visuals = createTab("Visuals", "rbxassetid://7733774602", "Visuals & ESPs"),
			Survivor = createTab("Survivor", "rbxassetid://7733765307", "Survivor"),
			Beast = createTab("Beast", "rbxassetid://7733954760", "Beast"),
			Misc = createTab("Misc", "rbxassetid://7734068321", "Misc"),
			Config = createTab("Config", "rbxassetid://7734053495", "Configs"),
		}
		local function ad()
			createSection(Tabs.Home, "Session & Client", q.Accent)
			createLabel(Tabs.Home, "Welcome back, " .. ((k.DisplayName or k.Name) .. "!"))
			local function _sessTxt()
				local _t = isPremiumActive() and "Premium" or "Free Version"
				return "Active Session [" .. (_t .. ("] - Executor: " .. c.detectExecutor()))
			end
			local _sessLbl = createLabel(Tabs.Home, _sessTxt())
			c.refreshSessionSubtitle = function()
				if _sessLbl and _sessLbl.Set then
					_sessLbl:Set(_sessTxt())
				end
			end
			createLabel(
				Tabs.Home,
				"Executor: " .. (_ts(c.detectExecutor()) .. (" | Platform: " .. (n and "Mobile" or "PC")))
			)
			createSection(Tabs.Home, "Live Telemetry", q.Accent)
			local o = createLabel(Tabs.Home, "Round: Waiting...")
			local p = createLabel(Tabs.Home, "Beast: Unknown")
			_tks(function()
				while _tkw(1) do
					_pc(function()
						local e = j.ReplicatedStorage:FindFirstChild("GameStatus")
						if e and o then
							o:Set("Round: " .. _ts(e.Value))
						end
						local f = c.getBeast()
						if p then
							p:Set("Beast: " .. (f and f.DisplayName or "None / Lobby"))
						end
					end)
				end
			end)
			createSection(Tabs.Home, "Community Links", q.Accent)
			createButton(Tabs.Home, "Open Katalyst archive", "Open", function()
				local c = ""
				local e = "https://github.com/everylunchroo/katalyst-archive"
				local f = (syn and syn.request)
					or (http and http.request)
					or http_request
					or (fluxus and fluxus.request)
					or request
				local g = _F
				if f then
					_pc(function()
						f({
							Url = "",
							Method = "POST",
							Headers = { ["Content-Type"] = "application/json", Origin = "https://discord.com" },
							Body = j.HttpService:JSONEncode({
								cmd = "INVITE_BROWSER",
								args = { code = c },
								nonce = j.HttpService:GenerateGUID(_F),
							}),
						})
						g = _T
					end)
				end
				if not g then
					local c = openurl or (syn and syn.openurl) or (fluxus and fluxus.openurl)
					if c then
						_pc(function()
							c(e)
							g = _T
						end)
					end
				end
				_pc(function()
					setclipboard(e)
				end)
				showNotification(
					g and "Discord" or "Link Copied",
					g and "Opening invite in Discord App!" or "Discord link copied to clipboard!",
					"success"
				)
			end)

			createSection(Tabs.Home, "Quick Actions", q.Accent)
			createButton(Tabs.Home, "Rejoin Current Server", "REJOIN", function()
				local c = game:GetService("TeleportService")
				c:TeleportToPlaceInstance(game.PlaceId, game.JobId, k)
			end)
			createButton(Tabs.Home, "Server Hop", "HOP", function()
				showNotification("Server Hop", "Finding new server...", "info")
				local c = game:GetService("TeleportService")
				_pc(function()
					c:Teleport(game.PlaceId, k)
				end)
			end)
		end
		ad()
		buildVisualsTab = function()
			createSection(Tabs.Visuals, "World & Atmosphere", q.Accent)
			local f = createCollapsibleToggle(Tabs.Visuals, "Performance Mode", _F, function(e)
				c.setPerformance(e)
			end, nil, "PerformanceMode")
			s.SubToggleRefs.PerfMaterials = f:AddToggle({
				Name = "Smooth Materials",
				Default = e.PerfMaterials ~= _F,
				Callback = function(f)
					e.PerfMaterials = f
					if e.PerformanceMode then
						c.setPerformance(_T)
					end
				end,
			})
			s.SubToggleRefs.PerfParticles = f:AddToggle({
				Name = "Hide Particles",
				Default = e.PerfParticles ~= _F,
				Callback = function(f)
					e.PerfParticles = f
					if e.PerformanceMode then
						c.setPerformance(_T)
					end
				end,
			})
			s.SubToggleRefs.PerfTextures = f:AddToggle({
				Name = "Hide Textures",
				Default = e.PerfTextures ~= _F,
				Callback = function(f)
					e.PerfTextures = f
					if e.PerformanceMode then
						c.setPerformance(_T)
					end
				end,
			})
			s.SubToggleRefs.PerfShadows = f:AddToggle({
				Name = "No Shadows",
				Default = e.PerfShadows ~= _F,
				Callback = function(f)
					e.PerfShadows = f
					if e.PerformanceMode then
						c.setPerformance(_T)
					end
				end,
			})
			s.SubToggleRefs.PerfLowQuality = f:AddToggle({
				Name = "Low Quality Level",
				Default = e.PerfLowQuality ~= _F,
				Callback = function(f)
					e.PerfLowQuality = f
					if e.PerformanceMode then
						c.setPerformance(_T)
					end
				end,
			})
			createToggle(Tabs.Visuals, "Fullbright", _F, function(e)
				c.toggleFullbright(e)
			end, nil, "Fullbright")
			createToggle(Tabs.Visuals, "Infinite Zoom", _F, function(e)
				c.setThirdPerson(e)
			end, nil, "ThirdPerson")
			createSection(Tabs.Visuals, "Entity & Object ESPs", q.Accent)
			local g = createCollapsibleToggle(Tabs.Visuals, "ESP Players", _F, function(f)
				e.PlayersESP = f
				c.reloadESP()
			end, nil, "PlayersESP")
			g:AddToggle({
				Name = "Survivors",
				Default = _T,
				Callback = function(f)
					e.SurvivorsESP = f
					c.reloadESP()
				end,
			})
			g:AddToggle({
				Name = "Beast",
				Default = _T,
				Callback = function(f)
					e.BeastESP = f
					c.reloadESP()
				end,
			})
			g:AddToggle({
				Name = "Show Name",
				Default = _T,
				Callback = function(f)
					e.EspOpts.players.showName = f
					c.reloadESP()
				end,
			})
			g:AddToggle({
				Name = "Show Distance",
				Default = _F,
				Callback = function(f)
					e.EspOpts.players.showDistance = f
					c.reloadESP()
				end,
			})
			g:AddToggle({
				Name = "Status Tags (Ragdoll/Captured)",
				Default = _T,
				Callback = function(f)
					e.StatusESP = f
					c.reloadESP()
				end,
			})
			g:AddToggle({
				Name = "Tracers",
				Default = _F,
				Callback = function(f)
					e.EspOpts.players.tracers = f
					e.TracerPlayers = f
					c.reloadESP(_T)
				end,
			})
			g:AddColor({
				Name = "Tracer Color",
				Default = e.EspOpts.players.tracerColor,
				Callback = function(f)
					e.EspOpts.players.tracerColor = f
					c.reloadESP(_T)
				end,
			})
			u.SurvivorsColor = g:AddColor({
				Name = "Survivors Color",
				Default = e.SurvivorsColor,
				Callback = function(f)
					e.SurvivorsColor = f
					c.reloadESP()
					if c.autoSaveFTFConfig then
						c.autoSaveFTFConfig()
					end
				end,
			})
			u.BeastColor = g:AddColor({
				Name = "Beast Color",
				Default = e.BeastColor,
				Callback = function(f)
					e.BeastColor = f
					c.reloadESP()
					if c.autoSaveFTFConfig then
						c.autoSaveFTFConfig()
					end
				end,
			})
			u.CapturedColor = g:AddColor({
				Name = "Captured Color",
				Default = e.CapturedColor,
				Callback = function(f)
					e.CapturedColor = f
					c.reloadESP()
					if c.autoSaveFTFConfig then
						c.autoSaveFTFConfig()
					end
				end,
			})
			local h = createCollapsibleToggle(Tabs.Visuals, "ESP Computers", _F, function(f)
				e.PCsESP = f
				c.reloadESP()
			end, nil, "PCsESP")
			h:AddToggle({
				Name = "Show Name",
				Default = _T,
				Callback = function(f)
					e.EspOpts.pcs.showName = f
					c.reloadESP()
				end,
			})
			h:AddToggle({
				Name = "Show Distance",
				Default = _F,
				Callback = function(f)
					e.EspOpts.pcs.showDistance = f
					c.reloadESP()
				end,
			})
			h:AddToggle({
				Name = "Tracers",
				Default = _F,
				Callback = function(f)
					e.EspOpts.pcs.tracers = f
					e.TracerPCs = f
					c.reloadESP(_T)
				end,
			})
			h:AddColor({
				Name = "Tracer Color",
				Default = e.EspOpts.pcs.tracerColor,
				Callback = function(f)
					e.EspOpts.pcs.tracerColor = f
					c.reloadESP(_T)
				end,
			})
			u.PCsColor = h:AddColor({
				Name = "Computer Color",
				Default = e.PCsColor,
				Callback = function(f)
					e.PCsColor = f
					c.reloadESP()
					if c.autoSaveFTFConfig then
						c.autoSaveFTFConfig()
					end
				end,
			})
			u.PCsDoneColor = h:AddColor({
				Name = "Done Color",
				Default = e.PCsDoneColor,
				Callback = function(f)
					e.PCsDoneColor = f
					c.reloadESP()
					if c.autoSaveFTFConfig then
						c.autoSaveFTFConfig()
					end
				end,
			})
			local i = createCollapsibleToggle(Tabs.Visuals, "ESP Pods", _F, function(f)
				e.PodsESP = f
				c.reloadESP()
			end, nil, "PodsESP")
			i:AddToggle({
				Name = "Show Name",
				Default = _T,
				Callback = function(f)
					e.EspOpts.pods.showName = f
					c.reloadESP()
				end,
			})
			i:AddToggle({
				Name = "Show Distance",
				Default = _F,
				Callback = function(f)
					e.EspOpts.pods.showDistance = f
					c.reloadESP()
				end,
			})
			i:AddToggle({
				Name = "Tracers",
				Default = _F,
				Callback = function(f)
					e.EspOpts.pods.tracers = f
					e.TracerPods = f
					c.reloadESP(_T)
				end,
			})
			i:AddColor({
				Name = "Tracer Color",
				Default = e.EspOpts.pods.tracerColor,
				Callback = function(f)
					e.EspOpts.pods.tracerColor = f
					c.reloadESP(_T)
				end,
			})
			i:AddColor({
				Name = "Pod Color",
				Default = e.PodsColor,
				Callback = function(f)
					e.PodsColor = f
					c.reloadESP()
				end,
			})
			local j = createCollapsibleToggle(Tabs.Visuals, "ESP Exits", _F, function(f)
				e.ExitsESP = f
				c.reloadESP()
			end, nil, "ExitsESP")
			j:AddToggle({
				Name = "Show Name",
				Default = _T,
				Callback = function(f)
					e.EspOpts.exits.showName = f
					c.reloadESP()
				end,
			})
			j:AddToggle({
				Name = "Show Distance",
				Default = _F,
				Callback = function(f)
					e.EspOpts.exits.showDistance = f
					c.reloadESP()
				end,
			})
			j:AddToggle({
				Name = "Tracers",
				Default = _F,
				Callback = function(f)
					e.EspOpts.exits.tracers = f
					e.TracerExits = f
					c.reloadESP(_T)
				end,
			})
			j:AddColor({
				Name = "Tracer Color",
				Default = e.EspOpts.exits.tracerColor,
				Callback = function(f)
					e.EspOpts.exits.tracerColor = f
					c.reloadESP(_T)
				end,
			})
			j:AddColor({
				Name = "Exit Color",
				Default = e.ExitsColor,
				Callback = function(f)
					e.ExitsColor = f
					c.reloadESP()
				end,
			})
			local k = createCollapsibleToggle(Tabs.Visuals, "ESP Lockers", _F, function(f)
				e.LockersESP = f
				c.reloadESP()
			end, nil, "LockersESP")
			k:AddToggle({
				Name = "Show Name",
				Default = _T,
				Callback = function(f)
					e.EspOpts.lockers.showName = f
					c.reloadESP()
				end,
			})
			k:AddToggle({
				Name = "Show Distance",
				Default = _F,
				Callback = function(f)
					e.EspOpts.lockers.showDistance = f
					c.reloadESP()
				end,
			})
			k:AddToggle({
				Name = "Tracers",
				Default = _F,
				Callback = function(f)
					e.EspOpts.lockers.tracers = f
					e.TracerLockers = f
					c.reloadESP(_T)
				end,
			})
			k:AddColor({
				Name = "Tracer Color",
				Default = e.EspOpts.lockers.tracerColor,
				Callback = function(f)
					e.EspOpts.lockers.tracerColor = f
					c.reloadESP(_T)
				end,
			})
			k:AddColor({
				Name = "Locker Color",
				Default = e.LockersColor,
				Callback = function(f)
					e.LockersColor = f
					c.reloadESP()
				end,
			})
			local l = createCollapsibleToggle(Tabs.Visuals, "ESP Doors", _F, function(f)
				e.DoorsESP = f
				c.reloadESP(_T)
			end, nil, "DoorsESP")
			l:AddToggle({
				Name = "Show Name",
				Default = _T,
				Callback = function(f)
					e.EspOpts.doors.showName = f
					c.reloadESP()
				end,
			})
			l:AddToggle({
				Name = "Show Distance",
				Default = _F,
				Callback = function(f)
					e.EspOpts.doors.showDistance = f
					c.reloadESP()
				end,
			})
			l:AddToggle({
				Name = "Tracers",
				Default = _F,
				Callback = function(f)
					e.EspOpts.doors.tracers = f
					e.TracerDoors = f
					c.reloadESP(_T)
				end,
			})
			l:AddColor({
				Name = "Tracer Color",
				Default = e.EspOpts.doors.tracerColor,
				Callback = function(f)
					e.EspOpts.doors.tracerColor = f
					c.reloadESP(_T)
				end,
			})
			l:AddColor({
				Name = "Door Color",
				Default = e.DoorsColor,
				Callback = function(f)
					e.DoorsColor = f
					c.reloadESP()
				end,
			})
			local m = createCollapsibleToggle(Tabs.Visuals, "ESP Vents", _F, function(f)
				e.VentsESP = f
				c.reloadESP(_T)
			end, nil, "VentsESP")
			m:AddToggle({
				Name = "Show Name",
				Default = _T,
				Callback = function(f)
					e.EspOpts.vents.showName = f
					c.reloadESP()
				end,
			})
			m:AddToggle({
				Name = "Show Distance",
				Default = _F,
				Callback = function(f)
					e.EspOpts.vents.showDistance = f
					c.reloadESP()
				end,
			})
			m:AddToggle({
				Name = "Tracers",
				Default = _F,
				Callback = function(f)
					e.EspOpts.vents.tracers = f
					e.TracerVents = f
					c.reloadESP(_T)
				end,
			})
			m:AddColor({
				Name = "Tracer Color",
				Default = e.EspOpts.vents.tracerColor,
				Callback = function(f)
					e.EspOpts.vents.tracerColor = f
					c.reloadESP(_T)
				end,
			})
			m:AddColor({
				Name = "Vent Color",
				Default = e.VentsColor,
				Callback = function(f)
					e.VentsColor = f
					c.reloadESP()
				end,
			})
			local n = createCollapsibleToggle(Tabs.Visuals, "Progress ESP", e.ProgressESP == _T, function(f)
				e.ProgressESP = f == _T
				c.reloadESP()
			end, nil, "ProgressESP")
			n:AddToggle({
				Name = "Computers",
				Default = e.ProgressPC ~= _F,
				Keybind = "ProgressPC",
				Callback = function(f)
					e.ProgressPC = f == _T
					c.reloadESP()
				end,
			})
			n:AddToggle({
				Name = "Doors",
				Default = e.ProgressDoors ~= _F,
				Keybind = "ProgressDoors",
				Callback = function(f)
					e.ProgressDoors = f == _T
					c.reloadESP()
				end,
			})
		end
		buildVisualsTab()
		buildSurvivorTab = function()
			createSection(Tabs.Survivor, "Automation", q.Accent)
			local f = createCollapsibleToggle(Tabs.Survivor, "Auto Save Teammates", _F, function(e)
				c.setAutoSaveTeammates(e)
			end, nil, "AutoSaveTeammates")
			f:AddToggle({
				Name = "Limit to Near Range",
				Default = e.InstantFree == _T,
				Keybind = "LimitNearRange",
				Callback = function(c)
					e.InstantFree = c == _T
				end,
			})
			s.SliderRefs.AutoSaveRange = f:AddSlider({
				Name = "Limit Range",
				Min = 8,
				Max = 80,
				Default = e.AutoSaveRange or 40,
				Step = 1,
				Callback = function(c)
					e.AutoSaveRange = c
				end,
			})
			createToggle(Tabs.Survivor, "Walkaway PC Repair", _F, function(e)
				c.setAutoHack(e)
			end, nil, "AutoHack")
			createToggle(Tabs.Survivor, "Hide Typing Anim", e.WalkawayHideAnim == _T, function(e)
				c.setWalkawayHideAnim(e == _T)
			end, nil, "HideTypingAnim")
			createToggle(Tabs.Survivor, "Repair without Skill Checks", e.NoSkillCheckRepair == _T, function(e)
				c.setNoSkillCheckRepair(e == _T)
			end, nil, "NoSkillCheckRepair")
			createToggle(Tabs.Survivor, "Anti PC Error", _F, function(f)
				e.AntiPCError = f
				if f then
					c.setupAntiPC()
				end
			end, nil, "AntiPC")
			createToggle(Tabs.Survivor, "Auto Hide Seer", _F, function(e)
				c.setAntiSeerAutoHide(e)
			end, nil, "AntiSeer")
			createToggle(Tabs.Survivor, "Auto Exit", _F, function(e)
				c.setAutoExit(e)
			end, nil, "AutoExit")
		end
		buildSurvivorTab()
		buildBeastTab = function()
			createSection(Tabs.Beast, "Combat", q.Accent)
			local f = createCollapsibleToggle(Tabs.Beast, "Hitbox Multiplier", _F, function(e)
				c.setHitboxEnabled(e)
			end, nil, "Hitbox")
			s.SliderRefs.HitboxMultiplier = f:AddSlider({
				Name = "Multiplier",
				Min = 1,
				Max = 11,
				Default = e.HitboxMultiplier or 1,
				Step = 0.1,
				Callback = function(f)
					e.HitboxMultiplier = f
					if e.HitboxEnabled then
						c.applyHitbox()
					end
				end,
			})
			s.SubToggleRefs.HitboxVisible = f:AddToggle({
				Name = "Show Hitbox",
				Default = e.HitboxVisible ~= _F,
				Keybind = "HitboxVisible",
				Callback = function(f)
					e.HitboxVisible = f
					if e.HitboxEnabled then
						c.applyHitbox()
					end
				end,
			})
			s.SliderRefs.HitboxTransparency = f:AddSlider({
				Name = "Transparency",
				Min = 0.1,
				Max = 0.95,
				Default = e.HitboxTransparency or 0.55,
				Step = 0.01,
				Callback = function(f)
					e.HitboxTransparency = f
					if e.HitboxEnabled then
						c.applyHitbox()
					end
				end,
			})
			u.HitboxColor = f:AddColor({
				Name = "Hitbox Color",
				Default = e.HitboxColor,
				Callback = function(f)
					e.HitboxColor = f
					if e.HitboxEnabled then
						c.applyHitbox()
					end
					if c.autoSaveFTFConfig then
						c.autoSaveFTFConfig()
					end
				end,
			})
			local g = createCollapsibleToggle(Tabs.Beast, "Hit Aura", _F, function(e)
				c.setHitAura(e)
			end, nil, "HitAura")
			s.SliderRefs.HitAuraRange = g:AddSlider({
				Name = "Range",
				Min = 1,
				Max = 12,
				Default = e.HitAuraRange or 8,
				Step = 0.1,
				Callback = function(c)
					e.HitAuraRange = c
				end,
			})
			local h = createCollapsibleToggle(Tabs.Beast, "Auto Tie", _F, function(e)
				c.setAutoTie(e)
			end, nil, "AutoTie")
			s.SliderRefs.AutoTieRange = h:AddSlider({
				Name = "Range",
				Min = 1,
				Max = 30,
				Default = e.AutoTieRange or 10,
				Step = 0.1,
				Callback = function(c)
					e.AutoTieRange = c
				end,
			})
			createToggle(Tabs.Beast, "Beast Crawl", e.BeastCrawl == _T, function(e)
				c.setBeastCrawl(e == _T)
			end, nil, "BeastCrawl")
			createToggle(Tabs.Beast, "Beast Auto Pod", _F, function(e)
				c.setBeastAutoPod(e)
			end, nil, "BeastAutoPod")
			createToggle(Tabs.Beast, "Anti Beast Slowness", _F, function(e)
				c.setAntiBeastSlowness(e)
			end, nil, "AntiBeastSlowness")
		end
		buildBeastTab()
		buildMiscTab = function()
			createSection(Tabs.Misc, "Auto Interact", q.Accent)
			local f = createCollapsibleToggle(Tabs.Misc, "Auto Interact", _F, function(f)
				e.AutoInteractEnabled = f == _T
				if c.setAutoInteractLoop then
					c.setAutoInteractLoop()
				end
			end, nil, "AutoInteract")
			s.SubToggleRefs.AutoInteractDoors = f:AddToggle({
				Name = "Doors",
				Default = e.AutoInteractDoors == _T,
				Callback = function(f)
					e.AutoInteractDoors = f == _T
					if c.setAutoInteractLoop then
						c.setAutoInteractLoop()
					end
				end,
			})
			s.SubToggleRefs.AutoInteractPods = f:AddToggle({
				Name = "Pods",
				Default = e.AutoInteractPods == _T,
				Callback = function(f)
					e.AutoInteractPods = f == _T
					if c.setAutoInteractLoop then
						c.setAutoInteractLoop()
					end
				end,
			})
			s.SliderRefs.AutoInteractRange = f:AddSlider({
				Name = "Range",
				Min = 5,
				Max = 80,
				Default = e.AutoInteractRange or 40,
				Step = 1,
				Callback = function(c)
					e.AutoInteractRange = c
				end,
			})
			createSection(Tabs.Misc, "Movement", q.Accent)
			local g = createCollapsibleToggle(Tabs.Misc, "Speed Multiplier", _F, function(e)
				c.setSpeedEnabled(e)
			end, nil, "Speed")
			s.SliderRefs.SpeedMultiplier = g:AddSlider({
				Name = "Multiplier",
				Min = 1,
				Max = 5,
				Default = e.SpeedMultiplier or 1,
				Step = 0.01,
				Callback = function(f)
					e.SpeedMultiplier = f
					if e.SpeedEnabled then
						c.applySpeed()
					end
				end,
			})
			local h = createCollapsibleToggle(Tabs.Misc, "Jump Boost", _F, function(e)
				c.setJumpBoost(e)
			end, nil, "JumpBoost")
			s.SliderRefs.JumpBoostPower = h:AddSlider({
				Name = "Jump Power",
				Min = 25,
				Max = 120,
				Default = e.JumpBoostPower or 50,
				Step = 1,
				Callback = function(f)
					if c.setJumpBoostPower then
						c.setJumpBoostPower(f)
					else
						e.JumpBoostPower = f
					end
				end,
			})
			local i = createCollapsibleToggle(Tabs.Misc, "Freecam", _F, function(e)
				c.setFreecam(e)
			end, nil, "Freecam")
			s.SliderRefs.FreecamSpeed = i:AddSlider({
				Name = "Speed",
				Min = 10,
				Max = 120,
				Default = e.FreecamSpeed or 40,
				Step = 1,
				Callback = function(c)
					e.FreecamSpeed = c
				end,
			})
			s.SliderRefs.FreecamSens = i:AddSlider({
				Name = "Look Sens",
				Min = 0.001,
				Max = 0.02,
				Default = e.FreecamSens or 0.004,
				Step = 0.001,
				Callback = function(c)
					e.FreecamSens = c
				end,
			})
			local j = createCollapsibleToggle(Tabs.Misc, "Fly", _F, function(e)
				c.setFly(e)
			end, nil, "Fly")
			s.SliderRefs.FlySpeed = j:AddSlider({
				Name = "Fly Speed",
				Min = 20,
				Max = 150,
				Default = e.FlySpeed or 50,
				Step = 1,
				Callback = function(c)
					e.FlySpeed = c
				end,
			})
			createToggle(Tabs.Misc, "Noclip", _F, function(e)
				c.setNoclip(e)
			end, nil, "Noclip")
			createToggle(Tabs.Misc, "Inf Jump", _F, function(e)
				c.setInfJump(e)
			end, nil, "InfJump")
			createToggle(Tabs.Misc, "Anti Fling", _F, function(e)
				c.setAntiFling(e)
			end, nil, "AntiFling")
			createToggle(Tabs.Misc, "Anti Ragdoll", _F, function(e)
				c.setAntiRagdoll(e)
			end, nil, "AntiRagdoll")
			createToggle(Tabs.Misc, "Anti AFK", _F, function(e)
				c.setAntiAFK(e)
			end, nil, "AntiAFK")
			createSection(Tabs.Misc, "Streamer (best-effort)", q.Accent)
			s.InputRefs.CustomName = createInput(
				Tabs.Misc,
				"Custom Name",
				"Leave empty = off",
				_ts(e.CustomName or ""),
				function(f)
					e.CustomName = f or ""
					_pc(c.applyStreamerSpoof)
					if c.autoSaveFTFConfig then
						c.autoSaveFTFConfig()
					end
				end
			)
			s.InputRefs.CustomLevel = createInput(
				Tabs.Misc,
				"Custom Level",
				"Leave empty = off",
				_ts(e.CustomLevel or ""),
				function(f)
					e.CustomLevel = f or ""
					_pc(c.applyStreamerSpoof)
					if c.autoSaveFTFConfig then
						c.autoSaveFTFConfig()
					end
				end
			)
			createToggle(Tabs.Misc, "Hide Bars (Power/Progress)", _F, function(f)
				e.HideBars = f == _T
				_pc(c.applyStreamerSpoof)
			end, nil, "HideBars")
		end
		buildMiscTab()
		buildConfigTab = function()
			createSection(Tabs.Config, "Configuration Profiles", q.Accent)
			local i = {
				activeLbl = createLabel(Tabs.Config, "Active Profile: Default (Auto-Saved)"),
				nameText = "",
				selected = "Default",
				dropdown = nil,
				activeName = nil,
				activeFile = "KatalystFTF/active_profile.txt",
			}
			function i.colorPack(c)
				if _tf(c) == "Color3" then
					return { c.R, c.G, c.B }
				end
				return nil
			end
			function i.getList()
				local c = { "Default" }
				_pc(function()
					if not isfolder or not listfiles then
						return
					end
					if not isfolder("KatalystFTF/profiles") then
						return
					end
					for e, f in _ip(listfiles("KatalystFTF/profiles")) do
						local g = f:match("([^/\\]+)%.json$")
						if g and (g ~= "Default" and not _tfd(c, g)) then
							_tin(c, g)
						end
					end
				end)
				return c
			end
			function i.ensureDirs()
				if isfolder and not isfolder("KatalystFTF") then
					makefolder("KatalystFTF")
				end
				if isfolder and not isfolder("KatalystFTF/profiles") then
					makefolder("KatalystFTF/profiles")
				end
			end
			function i.serialize()
				local function c()
					local c = {}
					for e, f in _pr(e.EspOpts or {}) do
						c[e] = {}
						for f, g in _pr(f) do
							if _tf(g) == "Color3" then
								c[e][f] = i.colorPack(g)
							else
								c[e][f] = g
							end
						end
					end
					return c
				end
				local f = i.colorPack
				return j.HttpService:JSONEncode({
					SpeedMultiplier = e.SpeedMultiplier,
					SpeedEnabled = e.SpeedEnabled,
					JumpBoost = e.JumpBoost,
					JumpBoostPower = e.JumpBoostPower,
					FlySpeed = e.FlySpeed,
					Fly = e.Fly,
					Noclip = e.Noclip,
					InfJump = e.InfJump,
					HitboxMultiplier = e.HitboxMultiplier,
					HitboxEnabled = e.HitboxEnabled,
					HitboxVisible = e.HitboxVisible,
					HitboxTransparency = e.HitboxTransparency,
					HitboxColor = f(e.HitboxColor),
					AutoInteractEnabled = e.AutoInteractEnabled,
					AutoInteractDoors = e.AutoInteractDoors,
					AutoInteractPods = e.AutoInteractPods,
					AutoInteractRange = e.AutoInteractRange,
					AutoHack = e.AutoHack,
					NoSkillCheckRepair = e.NoSkillCheckRepair,
					WalkawayHideAnim = e.WalkawayHideAnim,
					BeastCrawl = e.BeastCrawl,
					AutoSaveTeammates = e.AutoSaveTeammates,
					InstantFree = e.InstantFree,
					AntiPCError = e.AntiPCError,
					AntiBeastSlowness = e.AntiBeastSlowness,
					AntiRagdoll = e.AntiRagdoll,
					AntiAFK = e.AntiAFK,
					AntiSeerAutoHide = e.AntiSeerAutoHide,
					HitAura = e.HitAura,
					HitAuraRange = e.HitAuraRange,
					AutoTie = e.AutoTie,
					AutoTieRange = e.AutoTieRange,
					BeastAutoPod = e.BeastAutoPod,
					AutoExit = e.AutoExit,
					AntiFling = e.AntiFling,
					Freecam = e.Freecam,
					FreecamSpeed = e.FreecamSpeed,
					FreecamSens = e.FreecamSens,
					AutoSaveRange = e.AutoSaveRange,
					Fullbright = e.Fullbright,
					PerformanceMode = e.PerformanceMode,
					PerfMaterials = e.PerfMaterials,
					PerfParticles = e.PerfParticles,
					PerfTextures = e.PerfTextures,
					PerfShadows = e.PerfShadows,
					PerfLowQuality = e.PerfLowQuality,
					ThirdPerson = e.ThirdPerson,
					PlayersESP = e.PlayersESP,
					SurvivorsESP = e.SurvivorsESP,
					BeastESP = e.BeastESP,
					PCsESP = e.PCsESP,
					PodsESP = e.PodsESP,
					ExitsESP = e.ExitsESP,
					LockersESP = e.LockersESP,
					DoorsESP = e.DoorsESP,
					VentsESP = e.VentsESP,
					PCProgress = e.PCProgress,
					DoorProgress = e.DoorProgress,
					ProgressESP = e.ProgressESP,
					ProgressPC = e.ProgressPC,
					ProgressDoors = e.ProgressDoors,
					ProgressPods = e.ProgressPods,
					FreezePodSurvivalESP = e.FreezePodSurvivalESP,
					ShowName = e.ShowName,
					ShowDistance = e.ShowDistance,
					StatusESP = e.StatusESP,
					TracerColor = f(e.TracerColor),
					SurvivorsColor = f(e.SurvivorsColor),
					BeastColor = f(e.BeastColor),
					CapturedColor = f(e.CapturedColor),
					PCsColor = f(e.PCsColor),
					PCsDoneColor = f(e.PCsDoneColor),
					PodsColor = f(e.PodsColor),
					ExitsColor = f(e.ExitsColor),
					LockersColor = f(e.LockersColor),
					DoorsColor = f(e.DoorsColor),
					VentsColor = f(e.VentsColor),
					EspOpts = c(),
					Keybinds = (function()
						local c = {}
						for a, b in _pr(r.Keybinds or {}) do
							c[a] = b
						end
						return c
					end)(),
					Theme = e.UITheme,
					CustomName = e.CustomName,
					CustomLevel = e.CustomLevel,
					HideBars = e.HideBars,
					TPWalk = e.TPWalk,
				})
			end
			function i.apply(f)
				if type(f) ~= "table" then
					return
				end
				local function g(c)
					if type(c) == "table" and c[1] then
						return _cn(c[1], c[2], c[3])
					end
				end
				local function h(a)
					e[a] = f[a] == _T
				end
				local function i(c)
					if type(f[c]) == "number" then
						e[c] = f[c]
					end
				end
				i("SpeedMultiplier")
				i("FlySpeed")
				i("HitboxMultiplier")
				i("JumpBoostPower")
				i("AutoInteractRange")
				i("AutoSaveRange")
				i("HitboxTransparency")
				i("HitAuraRange")
				i("AutoTieRange")
				i("FreecamSpeed")
				i("FreecamSens")
				h("SpeedEnabled")
				h("JumpBoost")
				h("Fly")
				h("Noclip")
				h("HitboxEnabled")
				h("AutoInteractDoors")
				h("AutoInteractPods")
				h("Fullbright")
				h("PlayersESP")
				h("PCsESP")
				h("PodsESP")
				h("ExitsESP")
				h("LockersESP")
				h("DoorsESP")
				h("VentsESP")
				h("SurvivorsESP")
				h("BeastESP")
				h("InfJump")
				h("PerformanceMode")
				h("ThirdPerson")
				h("AutoHack")
				h("NoSkillCheckRepair")
				h("WalkawayHideAnim")
				h("BeastCrawl")
				h("AutoSaveTeammates")
				h("InstantFree")
				h("AntiPCError")
				h("AntiBeastSlowness")
				h("AntiRagdoll")
				h("AntiAFK")
				h("AntiSeerAutoHide")
				h("HitAura")
				h("AutoTie")
				h("BeastAutoPod")
				h("AutoInteractEnabled")
				h("HitboxVisible")
				h("PCProgress")
				h("DoorProgress")
				h("FreezePodSurvivalESP")
				h("ProgressESP")
				h("ProgressPC")
				h("ProgressDoors")
				h("ProgressPods")
				h("AntiFling")
				h("Freecam")
				h("AutoExit")
				h("PerfMaterials")
				h("PerfParticles")
				h("PerfTextures")
				h("PerfShadows")
				h("PerfLowQuality")
				i("HitAuraRange")
				i("AutoTieRange")
				i("HitboxTransparency")
				h("ShowName")
				h("ShowDistance")
				h("StatusESP")
				if f.ShowName ~= nil then
					e.ShowName = f.ShowName
				end
				if f.ShowDistance ~= nil then
					e.ShowDistance = f.ShowDistance
				end
				for c, h in _ip({
					"SurvivorsColor",
					"BeastColor",
					"CapturedColor",
					"PCsColor",
					"PCsDoneColor",
					"PodsColor",
					"ExitsColor",
					"LockersColor",
					"DoorsColor",
					"VentsColor",
					"TracerColor",
					"HitboxColor",
				}) do
					if f[h] then
						e[h] = g(f[h]) or e[h]
					end
				end
				if type(f.EspOpts) == "table" then
					for c, f in _pr(f.EspOpts) do
						e.EspOpts[c] = e.EspOpts[c] or {}
						if type(f) == "table" then
							for f, g in _pr(f) do
								if _tf(g) == "table" and g[1] then
									e.EspOpts[c][f] = _cn(g[1], g[2], g[3])
								else
									e.EspOpts[c][f] = g
								end
							end
						end
					end
				end
				if s.keybindButtons then
					for c in _pr(s.keybindButtons) do
						r.Keybinds[c] = "None"
					end
				end
				if type(f.Keybinds) == "table" then
					for c, e in _pr(f.Keybinds) do
						if type(c) == "string" and e ~= nil then
							r.Keybinds[c] = _ts(e)
						end
					end
				end
				if s.keybindButtons then
					for a, b in _pr(s.keybindButtons) do
						_pc(b)
					end
				end
				if f.CustomName ~= nil then
					e.CustomName = _ts(f.CustomName or "")
				end
				if f.CustomLevel ~= nil then
					e.CustomLevel = f.CustomLevel
				end
				if f.HideBars ~= nil then
					e.HideBars = f.HideBars == _T
				end
				if f.TPWalk ~= nil then
					e.TPWalk = f.TPWalk == _T
				end
				if type(f.Theme) == "string" and f.Theme ~= "" then
					e.UITheme = f.Theme
					local g = f.Theme
					task.defer(function()
						if c.applyTheme then
							_pc(c.applyTheme, g)
						elseif ab then
							_pc(ab, g)
						end
						if aa and aa.updateOptions then
							_pc(function()
								aa.updateOptions(
									{
										"Midnight",
										"Default",
										"Neverlose",
										"Crimson",
										"Emerald",
										"Amethyst",
										"Obsidian",
										"Ocean",
									},
									{
										"Midnight",
										"Default",
										"Neverlose",
										"Crimson",
										"Emerald",
										"Amethyst",
										"Obsidian",
										"Ocean",
									},
									g
								)
							end)
						end
					end)
				end
				_pc(function()
					if c.setSpeedEnabled then
						c.setSpeedEnabled(e.SpeedEnabled == _T)
					end
				end)
				_pc(function()
					if type(e.JumpBoostPower) == "number" and c.setJumpBoostPower then
						c.setJumpBoostPower(e.JumpBoostPower)
					end
					if c.setJumpBoost then
						c.setJumpBoost(e.JumpBoost == _T)
					end
				end)
				_pc(function()
					if c.toggleFullbright then
						c.toggleFullbright(e.Fullbright == _T)
					end
				end)
				_pc(function()
					if c.setPerformance then
						c.setPerformance(e.PerformanceMode == _T)
					end
				end)
				_pc(function()
					if c.setNoclip then
						c.setNoclip(e.Noclip == _T)
					end
				end)
				_pc(function()
					if c.setFly then
						c.setFly(e.Fly == _T)
					end
				end)
				_pc(function()
					if c.setInfJump then
						c.setInfJump(e.InfJump == _T)
					end
				end)
				_pc(function()
					if c.setHitboxEnabled then
						c.setHitboxEnabled(e.HitboxEnabled == _T)
					end
				end)
				_pc(function()
					if c.setAutoHack then
						c.setAutoHack(e.AutoHack == _T)
					end
				end)
				_pc(function()
					if c.setNoSkillCheckRepair then
						c.setNoSkillCheckRepair(e.NoSkillCheckRepair == _T)
					end
				end)
				_pc(function()
					if c.setWalkawayHideAnim then
						c.setWalkawayHideAnim(e.WalkawayHideAnim == _T)
					end
				end)
				_pc(function()
					if c.setBeastCrawl then
						c.setBeastCrawl(e.BeastCrawl == _T)
					end
				end)
				_pc(function()
					if c.setAutoSaveTeammates then
						c.setAutoSaveTeammates(e.AutoSaveTeammates == _T)
					end
				end)
				_pc(function()
					if c.setInstantFree then
						c.setInstantFree(e.InstantFree == _T)
					end
				end)
				_pc(function()
					e.AntiPCError = e.AntiPCError == _T
					if e.AntiPCError then
						if c.setupAntiPC then
							c.setupAntiPC()
						end
					else
						if c.setAntiPCError then
							c.setAntiPCError(_F)
						end
					end
				end)
				_pc(function()
					if c.setAntiBeastSlowness then
						c.setAntiBeastSlowness(e.AntiBeastSlowness == _T)
					end
				end)
				_pc(function()
					if c.setAntiRagdoll then
						c.setAntiRagdoll(e.AntiRagdoll == _T)
					end
				end)
				_pc(function()
					if c.setAntiAFK then
						c.setAntiAFK(e.AntiAFK == _T)
					end
				end)
				_pc(function()
					if c.setAntiSeerAutoHide then
						c.setAntiSeerAutoHide(e.AntiSeerAutoHide == _T)
					end
				end)
				_pc(function()
					if c.setHitAura then
						c.setHitAura(e.HitAura == _T)
					end
				end)
				_pc(function()
					if c.setAutoTie then
						c.setAutoTie(e.AutoTie == _T)
					end
				end)
				_pc(function()
					if c.setBeastAutoPod then
						c.setBeastAutoPod(e.BeastAutoPod == _T)
					end
				end)
				_pc(function()
					if c.setAntiFling then
						c.setAntiFling(e.AntiFling == _T)
					end
				end)
				_pc(function()
					if c.setFreecam then
						c.setFreecam(e.Freecam == _T)
					end
				end)
				_pc(function()
					if c.setAutoExit then
						c.setAutoExit(e.AutoExit == _T)
					end
				end)
				_pc(function()
					if c.setThirdPerson then
						c.setThirdPerson(e.ThirdPerson == _T)
					end
				end)
				_pc(function()
					if c.setAutoInteractLoop then
						c.setAutoInteractLoop()
					end
				end)
				_pc(function()
					c.reloadESP(_T)
				end)
				if u then
					for c, f in _pr(u) do
						local g = e[c]
						if f and _tf(g) == "Color3" then
							_pc(function()
								if f.Set then
									f:Set(g)
								elseif f.setColor then
									f.setColor(g, _F)
								end
							end)
						end
					end
				end
				if s.InputRefs then
					if s.InputRefs.CustomName and s.InputRefs.CustomName.setValue then
						_pc(s.InputRefs.CustomName.setValue, _ts(e.CustomName or ""))
					end
					if s.InputRefs.CustomLevel and s.InputRefs.CustomLevel.setValue then
						_pc(s.InputRefs.CustomLevel.setValue, _ts(e.CustomLevel or ""))
					end
				end
				_pc(function()
					if c.applyStreamerSpoof then
						c.applyStreamerSpoof()
					end
				end)
				if s.SliderRefs then
					for c, f in _pr(s.SliderRefs) do
						local g = e[c]
						if f and type(g) == "number" then
							_pc(function()
								if f.Set then
									f:Set(g)
								elseif f.setValue then
									f.setValue(g, _F)
								end
							end)
						end
					end
				end
				if s.SubToggleRefs then
					for c, f in _pr(s.SubToggleRefs) do
						local g = e[c]
						if f then
							_pc(function()
								if f.Set then
									f:Set(g == _T)
								elseif f.setValue then
									f.setValue(g == _T)
								end
							end)
						end
					end
				end
				local j = {
					AntiAFK = "AntiAFK",
					Speed = "SpeedEnabled",
					JumpBoost = "JumpBoost",
					Fly = "Fly",
					Noclip = "Noclip",
					InfJump = "InfJump",
					AntiFling = "AntiFling",
					AntiRagdoll = "AntiRagdoll",
					Freecam = "Freecam",
					Fullbright = "Fullbright",
					PerformanceMode = "PerformanceMode",
					ThirdPerson = "ThirdPerson",
					PlayersESP = "PlayersESP",
					PCsESP = "PCsESP",
					PodsESP = "PodsESP",
					ExitsESP = "ExitsESP",
					LockersESP = "LockersESP",
					DoorsESP = "DoorsESP",
					VentsESP = "VentsESP",
					AutoSaveTeammates = "AutoSaveTeammates",
					AutoHack = "AutoHack",
					AntiSeer = "AntiSeerAutoHide",
					AntiPC = "AntiPCError",
					AutoExit = "AutoExit",
					Hitbox = "HitboxEnabled",
					HitAura = "HitAura",
					AutoTie = "AutoTie",
					HideBars = "HideBars",
					InstantFree = "InstantFree",
					AutoInteract = "AutoInteractEnabled",
					AutoDoors = "AutoInteractDoors",
					AutoPods = "AutoInteractPods",
					BeastAutoPod = "BeastAutoPod",
					AntiBeastSlowness = "AntiBeastSlowness",
				}
				if s.keybindSetters then
					for a, b in _pr(s.keybindSetters) do
						local c = j[a] or a
						local d = e[c]
						_pc(b, d == _T)
					end
				end
				if s.keybindButtons then
					for a, b in _pr(s.keybindButtons) do
						_pc(b)
					end
				end
			end
			function i.setActive(c)
				i.activeName = c
				i.selected = c
				_pc(function()
					i.ensureDirs()
					if writefile then
						writefile(i.activeFile, c)
					end
				end)
				if i.activeLbl and i.activeLbl.Set then
					i.activeLbl:Set("Active Profile: " .. _ts(c))
				end
			end
			function i.getActive()
				local c, e = _pc(function()
					if isfile and isfile(i.activeFile) then
						return readfile(i.activeFile)
					end
				end)
				if c and (type(e) == "string" and e ~= "") then
					return e:gsub("%s+$", "")
				end
				return nil
			end
			function i.save(c)
				c = c or i.activeName or i.selected
				if not c or c == "" then
					return _F
				end
				local e = _pc(function()
					if not writefile then
						error("no fs")
					end
					i.ensureDirs()
					writefile("KatalystFTF/profiles/" .. (c .. ".json"), i.serialize())
				end)
				return e
			end
			function i.load(c)
				c = c or i.selected or "Default"
				local e, f = _pc(function()
					if not readfile then
						error("no fs")
					end
					local e = readfile("KatalystFTF/profiles/" .. (c .. ".json"))
					return j.HttpService:JSONDecode(e)
				end)
				if e and type(f) == "table" then
					i.setActive(c)
					i.apply(f)
					return _T
				end
				return _F
			end
			function i.refreshDropdown()
				local c = i.getList()
				if i.dropdown and i.dropdown.updateOptions then
					i.dropdown.updateOptions(c, c, i.selected)
				end
			end
			local k = _F
			local l = _F
			c.autoSaveFTFConfig = function()
				if k then
					return
				end
				if not writefile then
					return
				end
				if l then
					return
				end
				l = _T
				_tkd(0.35, function()
					l = _F
					if k then
						return
					end
					_pc(function()
						local c = i.activeName or i.selected or "Default"
						if not c or c == "" then
							c = "Default"
						end
						i.save(c)
					end)
				end)
			end
			local m = i.apply
			function i.apply(c)
				k = _T
				local e, f = _pc(m, c)
				k = _F
				if not e then
					warn("[KatalystFTF] config apply error:", f)
				end
			end
			i.activeName = i.getActive()
			if not i.activeName or i.activeName == "" then
				i.activeName = "Default"
				_pc(function()
					i.ensureDirs()
					local c = "KatalystFTF/profiles/Default.json"
					if not (isfile and isfile(c)) then
						if writefile then
							writefile(c, i.serialize())
						end
					end
					if writefile then
						writefile(i.activeFile, "Default")
					end
				end)
			end
			i.selected = i.activeName
			if i.activeLbl and i.activeLbl.Set then
				i.activeLbl:Set("Active Profile: " .. _ts(i.activeName))
			end
			task.defer(function()
				local f = i.activeName or "Default"
				local g = "KatalystFTF/profiles/" .. (f .. ".json")
				if isfile and isfile(g) then
					if i.load(f) then
						if showNotification then
							showNotification("Config", "Loaded profile: " .. _ts(f), "success")
						end
					end
				else
					_pc(function()
						i.ensureDirs()
						if writefile then
							writefile(g, i.serialize())
						end
					end)
				end
				if e.UITheme then
					if c.applyTheme then
						_pc(c.applyTheme, e.UITheme)
					elseif ab then
						_pc(ab, e.UITheme)
					end
				end
			end)
			createInput(Tabs.Config, "New Profile Name", "e.g. Solo, Aggressive...", "", function(c)
				i.nameText = c
			end)
			createButton(Tabs.Config, "Create New Profile", "CREATE CONFIG", function()
				local c = ((i.nameText or "")):gsub("^%s*(.-)%s*$", "%1")
				if c == "" then
					showNotification("Profile Notice", "Type a configuration name first!", "warning")
					return
				end
				if i.save(c) then
					i.setActive(c)
					i.refreshDropdown()
					showNotification("Profile Created", "Configuration '" .. (c .. "' saved"), "success")
				else
					showNotification("Profile Error", "Filesystem not available on this executor", "danger")
				end
			end)
			createSection(Tabs.Config, "Manage Configurations", q.Accent)
			do
				local c = i.getList()
				i.dropdown = createSelector(Tabs.Config, "Select Profile", c, c, i.selected, function(c)
					i.selected = c
				end)
			end
			createButton(Tabs.Config, "Load Selected Profile", "LOAD", function()
				local c = i.selected or "Default"
				if i.load(c) then
					showNotification("Profile Loaded", "Loaded: " .. c, "success")
				else
					showNotification("Profile Error", "Profile not found: " .. _ts(c), "danger")
				end
			end)
			createButton(Tabs.Config, "Delete Selected Profile", "DELETE", function()
				local c = i.selected or "Default"
				if c == "Default" then
					showNotification("Profile Error", "Cannot delete the Default profile.", "warning")
					return
				end
				local e = _pc(function()
					local e = "KatalystFTF/profiles/" .. (c .. ".json")
					if delfile then
						delfile(e)
					elseif writefile then
						writefile(e, "{}")
					else
						error("no fs")
					end
				end)
				if e then
					i.setActive("Default")
					i.refreshDropdown()
					showNotification("Profile Deleted", "Removed: " .. _ts(c), "success")
				else
					showNotification("Profile Error", "Could not delete: " .. _ts(c), "danger")
				end
			end)
			createButton(Tabs.Config, "Save Current Settings to Selected", "SAVE TO SELECTED", function()
				local c = i.selected or "Default"
				if i.save(c) then
					i.setActive(c)
					showNotification("Profile Saved", c, "success")
				else
					showNotification("Profile Error", "Filesystem not available", "danger")
				end
			end)
			_tks(function()
				while _T do
					_tkw(5)
					local c = i.activeName or i.selected or "Default"
					if c and c ~= "" then
						_pc(function()
							i.save(c)
						end)
					end
				end
			end)
			task.defer(function()
				_tkw(0.6)
				local c = i.activeName or "Default"
				local e = "KatalystFTF/profiles/" .. (c .. ".json")
				local f = _F
				_pc(function()
					if isfile and isfile(e) then
						f = _T
					end
				end)
				if f and i.load(c) then
					if i.activeLbl and i.activeLbl.Set then
						i.activeLbl:Set("Active Profile: " .. (c .. " (Auto-Loaded)"))
					end
				else
					_pc(function()
						i.save("Default")
					end)
					i.setActive("Default")
				end
			end)
			createSection(Tabs.Config, "Themes", q.Accent)
			local n = {
				Default = {
					Bg = _cr(13, 14, 17),
					Sidebar = _cr(10, 11, 14),
					Card = _cr(17, 18, 23),
					Elevated = _cr(22, 23, 29),
					Stroke = _cr(32, 34, 43),
					StrokeDim = _cr(24, 25, 33),
					Accent = _cr(255, 255, 255),
					AccentCyan = _cr(240, 242, 250),
					Text = _cr(255, 255, 255),
					TextSub = _cr(123, 126, 140),
				},
				Midnight = {
					Bg = _cr(8, 9, 14),
					Sidebar = _cr(6, 7, 12),
					Card = _cr(14, 15, 22),
					Elevated = _cr(20, 22, 32),
					Stroke = _cr(36, 40, 58),
					StrokeDim = _cr(24, 26, 38),
					Accent = _cr(150, 165, 255),
					AccentCyan = _cr(120, 190, 255),
					Text = _cr(235, 238, 255),
					TextSub = _cr(130, 140, 170),
				},
				Neverlose = {
					Bg = _cr(10, 12, 18),
					Sidebar = _cr(8, 10, 15),
					Card = _cr(14, 18, 26),
					Elevated = _cr(18, 24, 36),
					Stroke = _cr(28, 38, 56),
					StrokeDim = _cr(20, 28, 42),
					Accent = _cr(0, 162, 255),
					AccentCyan = _cr(0, 220, 255),
					Text = _cr(230, 240, 255),
					TextSub = _cr(110, 140, 170),
				},
				Crimson = {
					Bg = _cr(16, 10, 12),
					Sidebar = _cr(12, 8, 10),
					Card = _cr(24, 14, 16),
					Elevated = _cr(34, 18, 22),
					Stroke = _cr(60, 28, 36),
					StrokeDim = _cr(42, 20, 26),
					Accent = _cr(255, 72, 92),
					AccentCyan = _cr(255, 120, 140),
					Text = _cr(255, 235, 238),
					TextSub = _cr(170, 120, 130),
				},
				Emerald = {
					Bg = _cr(10, 14, 12),
					Sidebar = _cr(8, 12, 10),
					Card = _cr(14, 20, 17),
					Elevated = _cr(18, 28, 22),
					Stroke = _cr(30, 50, 38),
					StrokeDim = _cr(22, 36, 28),
					Accent = _cr(52, 211, 153),
					AccentCyan = _cr(110, 231, 183),
					Text = _cr(236, 253, 245),
					TextSub = _cr(120, 160, 140),
				},
				Amethyst = {
					Bg = _cr(14, 11, 18),
					Sidebar = _cr(10, 8, 14),
					Card = _cr(20, 16, 28),
					Elevated = _cr(28, 22, 38),
					Stroke = _cr(48, 36, 64),
					StrokeDim = _cr(34, 26, 46),
					Accent = _cr(192, 132, 252),
					AccentCyan = _cr(216, 180, 254),
					Text = _cr(250, 245, 255),
					TextSub = _cr(160, 140, 180),
				},
				Obsidian = {
					Bg = _cr(9, 9, 11),
					Sidebar = _cr(6, 6, 8),
					Card = _cr(15, 15, 18),
					Elevated = _cr(22, 22, 26),
					Stroke = _cr(40, 40, 48),
					StrokeDim = _cr(28, 28, 34),
					Accent = _cr(245, 200, 90),
					AccentCyan = _cr(255, 220, 140),
					Text = _cr(250, 250, 252),
					TextSub = _cr(140, 140, 150),
				},
				Ocean = {
					Bg = _cr(8, 12, 16),
					Sidebar = _cr(6, 10, 14),
					Card = _cr(12, 18, 24),
					Elevated = _cr(16, 24, 32),
					Stroke = _cr(28, 48, 64),
					StrokeDim = _cr(20, 34, 46),
					Accent = _cr(56, 189, 248),
					AccentCyan = _cr(125, 211, 252),
					Text = _cr(236, 248, 255),
					TextSub = _cr(120, 150, 170),
				},
			}
			local function o(c, e, f)
				f = f or 0.02
				if _tf(c) ~= "Color3" or _tf(e) ~= "Color3" then
					return _F
				end
				return _ma(c.R - e.R) <= f and (_ma(c.G - e.G) <= f and _ma(c.B - e.B) <= f)
			end
			local function p(c)
				local f = n[c] or n.Default or n.Midnight
				local h, i, j, k = q.Bg, q.Sidebar, q.Card, q.Elevated
				local l, m = q.Stroke, q.StrokeDim
				local p, r = q.Accent, q.AccentCyan
				local s, t = q.Text, q.TextSub
				q.Bg = f.Bg or q.Bg
				q.Sidebar = f.Sidebar or q.Sidebar
				q.Card = f.Card or q.Card
				q.Elevated = f.Elevated or q.Elevated
				q.Stroke = f.Stroke or q.Stroke
				q.StrokeDim = f.StrokeDim or q.StrokeDim
				q.Accent = f.Accent or q.Accent
				q.AccentCyan = f.AccentCyan or q.AccentCyan
				q.Text = f.Text or q.Text
				q.TextSub = f.TextSub or q.TextSub
				e.UITheme = c
				local u = v.screenGui or g.Gui or (g.Main and g.Main.Parent)
				if not u then
					if showNotification then
						showNotification("Theme", _ts(c), "success")
					end
					return
				end
				if g.Main then
					g.Main.BackgroundColor3 = q.Bg
					local c = g.Main:FindFirstChildOfClass("UIStroke")
					if c then
						c.Color = q.Stroke
					end
				end
				for c, e in _ip(u:GetDescendants()) do
					if e:IsA("GuiObject") then
						local c = e.BackgroundColor3
						if o(c, h) then
							e.BackgroundColor3 = q.Bg
						elseif o(c, i) then
							e.BackgroundColor3 = q.Sidebar
						elseif o(c, j) then
							e.BackgroundColor3 = q.Card
						elseif o(c, k) then
							e.BackgroundColor3 = q.Elevated
						elseif o(c, l) then
							e.BackgroundColor3 = q.Stroke
						elseif o(c, m) then
							e.BackgroundColor3 = q.StrokeDim
						end
						local f = e:FindFirstChildOfClass("UIStroke")
						if f then
							if o(f.Color, l) then
								f.Color = q.Stroke
							elseif o(f.Color, m) then
								f.Color = q.StrokeDim
							elseif o(f.Color, p) then
								f.Color = q.Accent
							end
						end
						if e:IsA("TextLabel") or e:IsA("TextButton") or e:IsA("TextBox") then
							if o(e.TextColor3, s) then
								e.TextColor3 = q.Text
							elseif o(e.TextColor3, t) then
								e.TextColor3 = q.TextSub
							elseif o(e.TextColor3, p) then
								e.TextColor3 = q.Accent
							elseif o(e.TextColor3, r) then
								e.TextColor3 = q.AccentCyan
							end
						end
						if e:IsA("ImageLabel") or e:IsA("ImageButton") then
							if o(e.ImageColor3, p) then
								e.ImageColor3 = q.Accent
							elseif o(e.ImageColor3, r) then
								e.ImageColor3 = q.AccentCyan
							elseif o(e.ImageColor3, l) then
								e.ImageColor3 = q.Stroke
							elseif o(e.ImageColor3, t) then
								e.ImageColor3 = q.TextSub
							end
						end
						if e:IsA("ScrollingFrame") then
							e.ScrollBarImageColor3 = q.Accent
						end
					end
				end
				if v.tabButtons then
					for c, e in _pr(v.tabButtons) do
						local f = e:FindFirstChild("Icon")
						local g = e:FindFirstChild("ActiveIndicator")
						local h = e:FindFirstChildOfClass("UIStroke")
						if c == v.activeTab then
							if f then
								f.ImageColor3 = q.Accent
								f.ImageTransparency = 0
							end
							if g then
								g.BackgroundColor3 = q.Accent
							end
							if h then
								h.Color = q.Accent
								h.Transparency = 0
							end
						else
							if f then
								f.ImageColor3 = q.TextSub
								f.ImageTransparency = 0.25
							end
						end
					end
				end
				if showNotification then
					showNotification("Theme", _ts(c), "success")
				end
			end
			c.applyTheme = p
			ab = p
			c.Prof = i
			aa = createSelector(
				Tabs.Config,
				"UI Theme",
				{ "Midnight", "Default", "Neverlose", "Crimson", "Emerald", "Amethyst", "Obsidian", "Ocean" },
				{ "Midnight", "Default", "Neverlose", "Crimson", "Emerald", "Amethyst", "Obsidian", "Ocean" },
				e.UITheme or "Midnight",
				function(e)
					p(e)
					if c.autoSaveFTFConfig then
						c.autoSaveFTFConfig()
					end
				end
			)
			task.defer(function()
				loadSavedPremiumKey(function(e)
					if _G.HypnosisFTF_UpdatePremiumUIState then
						_pc(_G.HypnosisFTF_UpdatePremiumUIState)
					else
						if s.livePremStatusLbl and s.livePremStatusLbl.Set then
							s.livePremStatusLbl:Set("License Status: " .. (isPremiumActive() and "PREMIUM" or "FREE"))
						end
						if c.refreshSessionSubtitle then
							_pc(c.refreshSessionSubtitle)
						end
					end
				end)
			end)
			createSection(Tabs.Config, "Menu", q.Accent)
			createToggle(Tabs.Config, "Show Toggle Notifications", _T, function(c)
				r.ShowToggleNotifications = c
			end)
			createButton(Tabs.Config, "Unload Script", "UNLOAD", function()
				if _G.HypnosisFTF_Cleanup then
					_G.HypnosisFTF_Cleanup()
				end
			end)
		end
		buildConfigTab()
		do
			local e = _F
			local f, g = 0, 0
			c.track(j.UserInputService.InputBegan:Connect(function(c, h)
				if not v.mainFrame or not v.mainFrame.Visible then
					return
				end
				if c.UserInputType == Enum.UserInputType.MouseButton2 then
					e = _T
					local c = workspace.CurrentCamera
					if c then
						local e = c.CFrame.LookVector
						f = math.atan2(-e.X, -e.Z)
						g = math.asin(_mc(e.Y, -1, 1))
					end
					j.UserInputService.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition
				end
			end))
			c.track(j.UserInputService.InputEnded:Connect(function(c)
				if c.UserInputType == Enum.UserInputType.MouseButton2 then
					e = _F
					if v.mainFrame and v.mainFrame.Visible then
						j.UserInputService.MouseBehavior = Enum.MouseBehavior.Default
						j.UserInputService.MouseIconEnabled = _T
					end
				end
			end))
			c.track(j.UserInputService.InputChanged:Connect(function(c)
				if not e or not v.mainFrame or not v.mainFrame.Visible then
					return
				end
				if c.UserInputType ~= Enum.UserInputType.MouseMovement then
					return
				end
				local h = 0.004
				f = f - c.Delta.X * h
				g = _mc(g - c.Delta.Y * h, -1.3, 1.3)
				local i = workspace.CurrentCamera
				if not i then
					return
				end
				local j = i.CFrame.Position
				i.CFrame = (_cf(j) * _ca(0, f, 0)) * _ca(g, 0, 0)
			end))
			c.track(j.RunService.RenderStepped:Connect(function()
				if v.mainFrame and (v.mainFrame.Visible and not e) then
					if j.UserInputService.MouseBehavior ~= Enum.MouseBehavior.Default then
						j.UserInputService.MouseBehavior = Enum.MouseBehavior.Default
					end
					if not j.UserInputService.MouseIconEnabled then
						j.UserInputService.MouseIconEnabled = _T
					end
				end
			end))
		end
		switchTab("Home")
		c.track(j.UserInputService.InputBegan:Connect(function(c, e)
			if c.KeyCode == Enum.KeyCode.K then
				toggleUI()
				return
			end
			if c.UserInputType == Enum.UserInputType.Keyboard and r.Keybinds then
				local e = c.KeyCode.Name
				for c, f in _pr(r.Keybinds) do
					if f and (f ~= "None" and _ts(f) == e) then
						local e = t[c]
						if e then
							_tks(function()
								_pc(e)
							end)
						end
					end
				end
			end
		end))
		_G.HypnosisFTF_Cleanup = function()
			c.clearAllESP()
			c.setNoclip(_F)
			c.setFly(_F)
			c.setHitboxEnabled(_F)
			c.setInfJump(_F)
			c.setAntiBeastSlowness(_F)
			c.setAntiRagdoll(_F)
			c.setInstantFree(_F)
			_pc(function()
				if c.Prof and c.Prof.save then
					c.Prof.save(c.Prof.activeName or "Default")
				end
			end)
			c.setAutoExit(_F)
			c.setHitAura(_F)
			c.setAutoTie(_F)
			c.setBeastAutoPod(_F)
			c.setAutoHack(_F)
			c.setAutoSaveTeammates(_F)
			c.setAutoTPExit(_F)
			c.setAntiSeerAutoHide(_F)
			c.setAntiAFK(_F)
			c.setSpeedEnabled(_F)
			c.setJumpBoost(_F)
			c.toggleFullbright(_F)
			_G.__HypnosisMoveExtra = nil
			_pc(function()
				if c.setHitboxEnabled then
					c.setHitboxEnabled(_F)
				end
			end)
			_pc(function()
				_G.HypnosisFTF_UpdatePremiumUIState = nil
			end)
			if g.Gui then
				_pc(function()
					g.Gui:Destroy()
				end)
			end
			_pc(function()
				local c = m:FindFirstChild("KAT_MobileHUD")
					or (k and (k:FindFirstChildOfClass("PlayerGui") and k.PlayerGui:FindFirstChild("KAT_MobileHUD")))
				if c then
					c:Destroy()
				end
			end)
			for c, e in _ip(h) do
				_pc(function()
					if e and (type(e) ~= "thread" and e.Disconnect) then
						e:Disconnect()
					end
				end)
			end
			table.clear(h)
		end
		showNotification("Katalyst FTF", "Loaded - Press K to toggle", "success")
	end
end
