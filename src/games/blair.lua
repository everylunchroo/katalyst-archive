return function()
	return function(CTX)
		local fireproximityprompt = (_tf(fireproximityprompt) == "function" and fireproximityprompt)
			or (_tf(fire_proximity_prompt) == "function" and fire_proximity_prompt)
			or function(aa, ae, af)
				if _tf(aa) == "Instance" and aa:IsA("ProximityPrompt") then
					_tks(function()
						local ag = aa.HoldDuration
						if af ~= _F then
							_pc(function()
								aa.HoldDuration = 0
							end)
						end
						_pc(function()
							aa:InputHoldBegin()
						end)
						_tkw(af ~= _F and 0.05 or _mx(0.05, ag))
						_pc(function()
							aa:InputHoldEnd()
						end)
						if af ~= _F then
							_pc(function()
								aa.HoldDuration = ag
							end)
						end
					end)
				end
			end
		local aa = fireproximityprompt
		local firetouchinterest = (_tf(firetouchinterest) == "function" and firetouchinterest)
			or function(ae, af, ag)
				if
					ag == 0
					and _tf(ae) == "Instance"
					and _tf(af) == "Instance"
					and ae:IsA("BasePart")
					and af:IsA("BasePart")
				then
					_pc(function()
						local ah = af.CFrame
						local ai = af.CanCollide
						af.CanCollide = _F
						af.CFrame = ae.CFrame
						_tkd(0.05, function()
							_pc(function()
								af.CFrame = ah
								af.CanCollide = ai
							end)
						end)
					end)
				end
			end
		local fireclickdetector = (_tf(fireclickdetector) == "function" and fireclickdetector) or function() end
		if _G.Blair_Cleanup then
			_pc(_G.Blair_Cleanup)
		end
		_G.Blair_IsPremium = nil
		_G.VD_IsPremium = nil
		if _G.Blair_ActiveConnections then
			for c, e in _ip(_G.Blair_ActiveConnections) do
				_pc(function()
					e:Disconnect()
				end)
			end
			table.clear(_G.Blair_ActiveConnections)
		else
			_G.Blair_ActiveConnections = {}
		end
		local c = {}
		local e = {
			SMART_ACTIVITY_WINDOW = 90,
			SMART_MAX_SPEED_SAMPLES = 120,
			SMART_OCCUPANCY_SAMPLE_INTERVAL = 0.25,
			SMART_FREEZING_TEST_SECONDS = 5,
			SMART_FREEZING_FLOOR = 0.1,
			SMART_FREEZING_TEST_MAX_TEMP = 0.67,
			SMART_FREEZING_CONFIRM_BELOW = 1,
			SMART_SPIRITBOX_NEGATIVE_ASKS = 10,
			SMART_UV_SALT_NEGATIVE_SECONDS = 5,
			SMART_SPEED_MIN_SAMPLE = 1,
			SMART_SPEED_EMA_ALPHA = 0.25,
			SMART_RECENT_MIN_ACTIVE_SECONDS = 15,
			SMART_EARLY_HUNT_PENALTY = 0.1,
			SMART_SANITY_TOLERANCE = 5,
			NORMAL_GHOST_SPEED = 9.35,
			SPEED_EPSILON = 0.12,
			SALT_NORMAL_MEDIAN = 0.517,
			SALT_FAST_MEDIAN = 0.417,
			SALT_FAST_CUTOFF = 0.455,
			SALT_NORMAL_CUTOFF = 0.485,
			SALT_MIN_INTERVALS = 3,
			HUNT_ALERT_DEFAULT_DURATION = 30,
			ghostNearDistance2D = 10,
		}
		_G.BlairDebug = _T
		c.logErr = function(c, e)
			if _G.BlairDebug == _F then
				return
			end
			warn("[Blair] " .. (_ts(c) .. (": " .. _ts(e))))
		end
		c.safe = function(e, f, ...)
			if type(f) ~= "function" then
				c.logErr(e, "not a function (" .. (type(f) .. ")"))
				return _F
			end
			local g, h, i, j, k = _pc(f, ...)
			if not g then
				c.logErr(e, h)
				return _F
			end
			return _T, h, i, j, k
		end
		c.trackConn = function(c)
			if c and _G.Blair_ActiveConnections then
				_tin(_G.Blair_ActiveConnections, c)
			end
			return c
		end
		c.connectEvent = function(c, e)
			local f = c:Connect(e)
			if _G.Blair_ActiveConnections then
				_tin(_G.Blair_ActiveConnections, f)
			end
			return f
		end
		local f = {
			Players = game:GetService("Players"),
			ReplicatedStorage = game:GetService("ReplicatedStorage"),
			UserInputService = game:GetService("UserInputService"),
			Lighting = game:GetService("Lighting"),
			CoreGui = game:GetService("CoreGui"),
			RunService = game:GetService("RunService"),
			TweenService = game:GetService("TweenService"),
			HttpService = game:GetService("HttpService"),
			SoundService = game:GetService("SoundService"),
		}
		local g = f.CoreGui
		for c, e in _pr(g:GetChildren()) do
			if e.Name == "BlairScreenGui" or (e.Name == "ScreenGui" and e:FindFirstChild("Main")) then
				e:Destroy()
			end
		end
		local h = {}
		c.isInMatch = function()
			return h.Map ~= nil
		end
		local i = { RowTitles = {} }
		local j = {}
		local k = {}
		local l = {}
		local m = {}
		local n = {
			Scores = {},
			Probabilities = {},
			Evidence = {},
			AutoExcludedEvidence = {},
			UI = {
				Tab = nil,
				Section = nil,
				TopLabel = nil,
				ConfidenceLabel = nil,
				EvidenceLabel = nil,
				ActivityLabel = nil,
				SanityLabel = nil,
				HuntLabel = nil,
				BehaviorLabel = nil,
				Labels = {},
				RowCount = 0,
			},
			Stats = {
				EMFCount = 0,
				EMFTimestamps = {},
				HouseOccupancySamples = {},
				HouseOccupiedSeconds = 0,
				RecentHouseOccupiedSeconds = 0,
				LastOccupancyUpdate = tick(),
				HouseCurrentlyOccupied = _F,
				HuntCount = 0,
				HuntStartCount = 0,
				HuntsWhileHouseOccupied = 0,
				HuntsWhileHouseEmpty = 0,
				HuntHouseOccupiedRatio = 0,
				LastHuntStart = 0,
				LastHuntEnd = 0,
				LastHuntDuration = 0,
				MaxHuntStartSanity = nil,
				CurrentSanity = nil,
				SanityFirstValue = nil,
				SanityFirstAt = nil,
				GhostRoomName = nil,
				GhostRoomEnteredAt = nil,
				GhostRoomItemCount = -1,
				GhostRoomItemsCheckedAt = 0,
				GhostRoomCandidate = nil,
				GhostRoomCandidateSince = 0,
				GhostRoomConfidence = 0,
				GhostOrbRoom = nil,
				GhostOrbSeenAt = 0,
				AvgEMFPerMinute = 0,
				RecentEMFPerMinute = 0,
				CurrentActivity = 20,
				ActivityConfidence = 0,
				ReplicatedActivity = nil,
				HuntDurationRemaining = 0,
				LowActivityStart = nil,
				LowActivityDuration = 0,
				LastEMFTime = 0,
				GameStart = tick(),
				TotalInteractions = 0,
				LastHuntingState = _F,
				LastGhostPosition = nil,
				LastGhostSampleTime = nil,
				RoamSpeedSamples = {},
				HuntSpeedSamples = {},
				MaxHuntSpeed = 0,
				AverageHuntSpeed = 0,
				LastHuntAverageSpeed = 0,
				PreviousHuntAverageSpeed = 0,
				CurrentHuntSpeedSamples = {},
				AverageRoamSpeed = 0,
				SpeedRatio = 1,
				SaltStepped = _F,
				SaltStepLastAt = nil,
				SaltStepIntervals = {},
				SaltStepClass = "WAITING",
				SaltStepMedian = nil,
				SaltStepAverage = nil,
				SaltStepCount = 0,
				SaltLockedClass = "WAITING",
				SaltLockedMedian = nil,
				SaltLockedCount = 0,
				LastScoreUpdate = 0,
			},
		}
		m.Emf5 = _F
		m.Freezing = _F
		m.Orb = _F
		m.Writing = _F
		m.Orbs = _F
		m.SLS = _F
		m.SpiritBox = _F
		m.Sls = _F
		m.Box = _F
		m.Uv = _F
		m.EspCoolestRoomEnabled = _F
		m.EspGhostEnabled = _F
		m.LastSmartUIUpdate = 0
		m.EspGhostShowName = _T
		m.EspGhostShowSpeed = _T
		m.EspGhostShowBlink = _T
		m.EspGhostShowShadowy = _T
		m.EspGhostShowHallucination = _T
		m.EspGhostShowSLS = _T
		m.EspCoolestShowTemp = _T
		m.EspCursedShowName = _T
		m.EspGenShowText = _T
		m.EspPlayersShowDistance = _T
		m.EspPlayersShowName = _T
		m.EspCoolestShowTitle = _T
		m.EspCoolestCompact = _T
		m.EspCoolestRoomSource = "Auto (Orb > Temp)"
		m.EspGhostCompact = _T
		m.EspCursedCompact = _T
		m.EspGeneratorCompact = _T
		m.EspPlayersCompact = _T
		m.EspCoolestFillColor = _cr(80, 150, 255)
		m.EspCoolestColor = m.EspCoolestFillColor
		m.EspCoolestTextColor = _cr(255, 255, 255)
		m.EspCoolestOutlineColor = _cr(255, 255, 255)
		m.EspCoolestFillTransparency = 0.5
		m.EspCoolestOutlineTransparency = 0.8
		m.EspCoolestDepthMode = "AlwaysOnTop"
		m.EspCoolestMaterialMap = {}
		m.EspCoolestRenderedZone = nil
		m.EspGhostColor = _cr(255, 30, 30)
		m.EspGhostTextColor = _cr(255, 30, 30)
		m.EspGhostOutlineColor = _cr(255, 255, 255)
		m.EspGhostFillTransparency = 0.4
		m.EspGhostDepthMode = "AlwaysOnTop"
		m.EspCursedColor = _cr(255, 170, 0)
		m.EspCursedTextColor = _cr(255, 170, 0)
		m.EspCursedOutlineColor = _cr(255, 255, 255)
		m.EspCursedFillTransparency = 0.4
		m.EspCursedDepthMode = "AlwaysOnTop"
		m.EspGeneratorColor = _cr(255, 230, 0)
		m.EspGeneratorTextColor = _cr(255, 230, 0)
		m.EspGeneratorOutlineColor = _cr(255, 255, 255)
		m.EspGeneratorFillTransparency = 0.4
		m.EspGeneratorDepthMode = "AlwaysOnTop"
		m.EspPlayersColor = _cr(0, 255, 120)
		m.EspPlayersTextColor = _cr(0, 255, 120)
		m.EspPlayersOutlineColor = _cr(255, 255, 255)
		m.EspPlayersFillTransparency = 0.5
		m.EspPlayersDepthMode = "AlwaysOnTop"
		m.EspEMFEnabled = _F
		m.EspEMFColor = _cr(90, 255, 120)
		m.EspEMFTextColor = _cr(90, 255, 120)
		m.EspEMFOutlineColor = _cr(255, 255, 255)
		m.EspEMFFillTransparency = 0.55
		m.EspEMFDepthMode = "AlwaysOnTop"
		m.EspEMFCompact = _T
		m.EspEMFLabelSize = "Compact"
		m.EspEMFShowText = _T
		m.EspCandlesEnabled = _F
		m.EspCandlesColor = _cr(255, 210, 90)
		m.EspCandlesTextColor = _cr(255, 210, 90)
		m.EspCandlesOutlineColor = _cr(255, 255, 255)
		m.EspCandlesFillTransparency = 0.4
		m.EspCandlesDepthMode = "AlwaysOnTop"
		m.EspCandlesCompact = _T
		m.EspCandlesLabelSize = "Compact"
		m.EspCandlesShowText = _T
		m.EspCursedItemsEnabled = _F
		m.EspGeneratorEnabled = _F
		m.EspPlayersEnabled = _F
		m.DoubleStaminaEnabled = _F
		m.HuntingAlertEnabled = _T
		m.FaejkurSoundDetected = _F
		m.FaejkurSoundDetectedAt = nil
		m.HuntCountdownStartedAt = nil
		m.HuntCountdownTotal = nil
		m.HuntCountdownLastReplicated = nil
		m.InfiniteStaminaEnabled = _F
		m.FreeGamepassesEnabled = _F
		m.SpeedMultiplier = 1
		m.CurrentSpeed = nil
		m.SpeedWasApplied = _F
		m.SpeedBeforeMultiplier = nil
		m.SpeedLastApplied = nil
		m.HuntWasActive = _F
		m.HuntLastReplicatedDuration = nil
		m.HuntFallbackEnded = _F
		m.HuntFallbackSawLowDuration = _F
		m.AutoSelectGhostEnabled = _F
		m.AutoSelectedGhost = nil
		m.AutoSelectGhostThreshold = 80
		m.MatchStartTime = tick()
		m.FreezingAbove5Start = nil
		m.FreezingBelow5Start = nil
		m.BookPlacedTime = nil
		m.LastGhostPos = nil
		m.LastGhostTick = nil
		m.CurrentGhostSpeed = 0
		m.GhostVisible = _F
		m.BlinkCount = 0
		m.BlinkStartTime = nil
		m.CurrentBlinkSpeed = 0
		m.CachedVanDoor = nil
		m.LastHintUpdateTick = 0
		m.OriginalBrightness = f.Lighting.Brightness
		m.OriginalGlobalShadows = f.Lighting.GlobalShadows
		m.OriginalAmbient = f.Lighting.Ambient
		m.OriginalOutdoorAmbient = f.Lighting.OutdoorAmbient
		m.FullbrightEnabled = _F
		m.AutoAskSpiritBox = _F
		m.SpiritBoxQuestionIndex = 1
		m.UnkillablePlatformEnabled = _F
		m.UnkillablePlatform = nil
		m.UnkillablePlatformFollowConnection = nil
		m.UnkillablePlatformHeight = 6
		m.UnkillablePlatformDistance = 10
		m.UnkillablePlatformSize = 12
		m.UnkillableFloatingButton = _F
		m.UnkillableManualActive = _F
		m.UnkillableFloatGui = nil
		m.PlayerIsLifted = _F
		m.FixedGroundY = nil
		m.FixedPlatformY = nil
		m.IsMobile = nil
		m.EspCoolestShowHighlight = _T
		m.AutoEvidenceEliminationEnabled = _T
		m.SafeSmgEnabled = _F
		m.OrbEvidenceCheckStartedAt = nil
		m.FreezingAbove5Since = nil
		m.FreezingBelow5Since = nil
		m.FreezingObservedZone = nil
		m.FreezingPendingZone = nil
		m.FreezingPendingZoneSince = 0
		m.FreezingNegativeSince = nil
		m.ColdestZone = nil
		m.SpiritBoxAsksInRoom = 0
		m.SaltSteppedAt = nil
		m.UVSaltWitnessAt = nil
		m.SaltStepLastAt = nil
		m.SaltStepIntervals = {}
		m.SaltStepClass = "WAITING"
		m.SaltStepMedian = nil
		m.SaltStepAverage = nil
		m.SaltStepCount = 0
		m.SmgWindowEnabled = _F
		m.AutoLoadSelectedProfile = _F
		m.SmgWindowPendingPos = nil
		m.SmgWindowSize = { X = 320, Y = 300 }
		m.SmgWindowVisibility =
			{ Status = _T, Evidence = _T, Activity = _T, Sanity = _T, Hunts = _T, Behaviour = _T, Probabilities = _T }
		local o = f.Players.LocalPlayer
		c.showNotification = function(c, e, f, g) end
		c.autoSaveConfig = function() end
		c.isPremiumActive = function()
			return _T
		end
		m.ActiveProfile = "Default"
		do
			local c = _iw("ScreenGui")
			c.Name = "BlairScreenGui"
			c.DisplayOrder = 9999
			c.ResetOnSpawn = _F
			c.Enabled = _F
			c.Parent = g
			i.Gui = c
			local e = _iw("Frame")
			e.Name = "Main"
			e.ZIndex = 9999
			e.Position = _un(0.453, 0, 0.341, 0)
			e.Size = _un(0, 220, 0, 220)
			e.BackgroundColor3 = _cr(13, 14, 18)
			e.BackgroundTransparency = 0.15
			e.BorderSizePixel = 0
			e.Active = _T
			e.Parent = c
			i.MainFrame = e
			local h = _iw("UICorner")
			h.CornerRadius = UDim.new(0, 8)
			h.Parent = e
			local j = _iw("UIStroke")
			j.Color = _cr(36, 40, 52)
			j.Thickness = 1
			j.Transparency = 0.2
			j.Parent = e
			local k = _iw("TextLabel")
			k.Name = "Top"
			k.ZIndex = 10000
			k.Size = _un(1, 0, 0, 28)
			k.BackgroundColor3 = _cr(18, 20, 26)
			k.BackgroundTransparency = 0.2
			k.Text = "  🧪  EVIDENCES"
			k.TextColor3 = _cr(240, 242, 250)
			k.TextSize = 11.5
			k.Font = Enum.Font.Ubuntu
			k.TextXAlignment = Enum.TextXAlignment.Left
			k.Parent = e
			local l = _iw("UICorner")
			l.CornerRadius = UDim.new(0, 8)
			l.Parent = k
			local m = _iw("Frame")
			m.Size = _un(1, 0, 0, 1)
			m.Position = _un(0, 0, 1, -1)
			m.BackgroundColor3 = _cr(32, 34, 43)
			m.BorderSizePixel = 0
			m.ZIndex = 10001
			m.Parent = k
			local n = _iw("Frame")
			n.Name = "EvidencesList"
			n.ZIndex = 9999
			n.Position = _un(0, 8, 0, 34)
			n.Size = _un(1, -16, 0, 0)
			n.BackgroundTransparency = 1
			n.Parent = e
			local o = _iw("UIListLayout")
			o.Padding = UDim.new(0, 3)
			o.SortOrder = Enum.SortOrder.LayoutOrder
			o.Parent = n
			local function p(c, e, f)
				local g = _iw("Frame")
				g.Name = c .. "Row"
				g.ZIndex = 10000
				g.Size = _un(1, 0, 0, 22)
				g.BackgroundColor3 = _cr(18, 20, 27)
				g.BackgroundTransparency = 0.4
				g.BorderSizePixel = 0
				g.LayoutOrder = f
				g.Parent = n
				local h = _iw("UICorner")
				h.CornerRadius = UDim.new(0, 5)
				h.Parent = g
				local j = _iw("UIStroke")
				j.Color = _cr(28, 30, 40)
				j.Thickness = 0.8
				j.Parent = g
				local k = _iw("TextLabel")
				k.Name = "Title"
				i.RowTitles[c] = k
				k.ZIndex = 10001
				k.Size = _un(1, -70, 1, 0)
				k.Position = _un(0, 8, 0, 0)
				k.BackgroundTransparency = 1
				k.Text = e
				k.TextColor3 = _cr(220, 225, 235)
				k.TextSize = 11
				k.Font = Enum.Font.Ubuntu
				k.TextXAlignment = Enum.TextXAlignment.Left
				k.Parent = g
				local l = _iw("Frame")
				l.Name = "Badge"
				l.ZIndex = 10001
				l.Size = _un(0, 56, 0, 16)
				l.Position = _un(1, -62, 0.5, -8)
				l.BackgroundColor3 = _cr(36, 18, 22)
				l.BorderSizePixel = 0
				l.Parent = g
				local m = _iw("UICorner")
				m.CornerRadius = UDim.new(0, 4)
				m.Parent = l
				local o = _iw("TextLabel")
				o.Name = "BadgeText"
				o.ZIndex = 10002
				o.Size = _un(1, 0, 1, 0)
				o.BackgroundTransparency = 1
				o.Text = "NO"
				o.TextColor3 = _cr(239, 68, 68)
				o.TextSize = 9.5
				o.Font = Enum.Font.Ubuntu
				o.Parent = l
				local p = _iw("TextLabel")
				p.Name = c
				p.Visible = _F
				p.Text = e .. ": No"
				p.Parent = g;
				(p:GetPropertyChangedSignal("Text")):Connect(function()
					local c = p.Text
					if _sfi(c:lower(), "excluded", 1, _T) then
						o.Text = "EXCLUDED"
						o.TextColor3 = _cr(255, 170, 90)
						l.BackgroundColor3 = _cr(46, 30, 18)
						j.Color = _cr(105, 62, 28)
					elseif _sfi(c, ": Yes") or _sfi(c, "CONFIRMED") then
						o.Text = "FOUND"
						o.TextColor3 = _cr(34, 197, 94)
						l.BackgroundColor3 = _cr(18, 38, 26)
						j.Color = _cr(34, 100, 50)
					elseif _sfi(c, "%(") and _sfi(c, "%)") then
						local e = _smt(c, "%((.-)%)") or "NO"
						o.Text = e .. "°"
						o.TextColor3 = _cr(130, 185, 255)
						l.BackgroundColor3 = _cr(18, 26, 42)
						j.Color = _cr(28, 40, 60)
					else
						o.Text = "NO"
						o.TextColor3 = _cr(239, 68, 68)
						l.BackgroundColor3 = _cr(36, 18, 22)
						j.Color = _cr(28, 30, 40)
					end
				end)
				return p
			end
			i.FreezingText = p("freezing", "❄️ Freezing", 1)
			i.OrbText = p("orb", "🔮 Ghost Orbs", 2)
			i.UvText = p("uv", "🖐️ Ultraviolet", 3)
			i.SlsText = p("sls", "📷 SLS Anomaly", 4)
			i.WritingText = p("writing", "📖 Ghost Writing", 5)
			i.BoxText = p("box", "📻 Spirit Box", 6)
			i.EmfText = p("emf", "⚡ EMF Level 5", 7)
			local q = _F
			local r = nil
			local s = nil
			local function t(c)
				local e = c.Position - r
				i.MainFrame.Position = _un(s.X.Scale, s.X.Offset + e.X, s.Y.Scale, s.Y.Offset + e.Y)
			end
			k.InputBegan:Connect(function(c)
				if
					c.UserInputType == Enum.UserInputType.MouseButton1
					or c.UserInputType == Enum.UserInputType.Touch
				then
					q = _T
					r = c.Position
					s = i.MainFrame.Position
					c.Changed:Connect(function()
						if c.UserInputState == Enum.UserInputState.End then
							q = _F
						end
					end)
				end
			end)
			f.UserInputService.InputChanged:Connect(function(c)
				if
					q
					and (
						c.UserInputType == Enum.UserInputType.MouseMovement
						or c.UserInputType == Enum.UserInputType.Touch
					)
				then
					t(c)
				end
			end)
		end
		do
			local c = _iw("ScreenGui")
			c.Name = "BlairHuntGui"
			c.DisplayOrder = 10000
			c.ResetOnSpawn = _F
			c.Enabled = _T
			c.Parent = g
			local e = _iw("Frame")
			e.Name = "AlertFrame"
			e.AnchorPoint = _v2(0.5, 0)
			e.Position = _un(0.5, 0, 0.04, 0)
			e.Size = _un(0, 235, 0, 50)
			e.BackgroundColor3 = _cr(180, 0, 0)
			e.BackgroundTransparency = 0.2
			e.Visible = _F
			e.Parent = c
			j.AlertFrame = e
			local f = _iw("UICorner")
			f.CornerRadius = UDim.new(0, 10)
			f.Parent = e
			local h = _iw("UIStroke")
			h.Color = _cr(255, 80, 80)
			h.Thickness = 2
			h.Parent = e
			local i = _iw("TextLabel")
			i.Size = _un(1, -10, 0, 27)
			i.Position = _un(0, 5, 0, 2)
			i.BackgroundTransparency = 1
			i.Text = "⚠️ GHOST IS HUNTING! ⚠️"
			i.TextColor3 = _cr(255, 255, 255)
			i.TextSize = 14
			i.Font = Enum.Font.Ubuntu
			i.TextStrokeTransparency = 0.5
			i.TextXAlignment = Enum.TextXAlignment.Center
			i.Parent = e
			local k = _iw("TextLabel")
			k.Name = "TimerText"
			k.Size = _un(1, -10, 0, 19)
			k.Position = _un(0, 5, 0, 29)
			k.BackgroundTransparency = 1
			k.Text = ""
			k.Visible = _F
			k.TextColor3 = _cr(255, 230, 230)
			k.TextSize = 12
			k.Font = Enum.Font.Ubuntu
			k.TextStrokeTransparency = 0.65
			k.TextXAlignment = Enum.TextXAlignment.Center
			k.Parent = e
			j.TimerText = k
			e.Visible = _F
			k.Visible = _F
		end
		c.updateWorldRefs = function()
			h.Map = workspace:FindFirstChild("Map")
			if h.Map then
				h.Zones = h.Map:FindFirstChild("Zones")
				h.Items = h.Map:FindFirstChild("Items")
				h.Prints = h.Map:FindFirstChild("Prints")
				h.Orbs = h.Map:FindFirstChild("Orbs")
			else
				h.Zones = nil
				h.Items = nil
				h.Prints = nil
				h.Orbs = nil
			end
			h.WPlr = workspace:FindFirstChild(o.Name)
			h.Doll = workspace:FindFirstChild("BooBooDoll") or (h.Map and h.Map:FindFirstChild("BooBooDoll"))
		end
		c.updateWorldRefs()
		c.connectEvent(workspace.ChildAdded, function(e)
			if e.Name == "Map" or e.Name == o.Name or e.Name == "BooBooDoll" then
				c.updateWorldRefs()
			end
		end)
		c.connectEvent(workspace.ChildRemoved, function(e)
			if e.Name == "Map" or e.Name == o.Name or e.Name == "BooBooDoll" then
				c.updateWorldRefs()
			end
		end)
		c.evidence = function(c, e)
			c.Text = e
			c.TextColor3 = _cr(50, 255, 0)
		end
		e.Ghosts = {
			Banshee = { "EMF 5", "Freezing", "SLS Anomaly" },
			Demon = { "Freezing", "Writing", "Spirit Box" },
			Faejkur = { "EMF 5", "Freezing", "Writing" },
			Harrow = { "Writing", "Ghost Orb", "SLS Anomaly" },
			Jiangshi = { "Freezing", "Ultraviolet", "SLS Anomaly" },
			Krasue = { "EMF 5", "Freezing", "Ultraviolet" },
			Lament = { "EMF 5", "Ghost Orb", "Spirit Box" },
			Mare = { "Freezing", "Spirit Box", "SLS Anomaly" },
			Nook = { "EMF 5", "Freezing", "Ghost Orb" },
			Oni = { "Writing", "Ultraviolet", "SLS Anomaly" },
			Phantom = { "Ultraviolet", "Ghost Orb", "SLS Anomaly" },
			Poltergeist = { "Ultraviolet", "Ghost Orb", "Spirit Box" },
			Revenant = { "EMF 5", "Ultraviolet", "Writing" },
			Shade = { "EMF 5", "Writing", "SLS Anomaly" },
			Spirit = { "Ultraviolet", "Writing", "Spirit Box" },
			Strigoi = { "EMF 5", "Ultraviolet", "Ghost Orb" },
			Vuult = { "EMF 5", "Ghost Orb", "SLS Anomaly" },
			Wraith = { "Freezing", "Ghost Orb", "SLS Anomaly" },
			Yama = { "Writing", "Spirit Box", "SLS Anomaly" },
			Yurei = { "Freezing", "Ultraviolet", "Spirit Box" },
			ZoZo = { "EMF 5", "Ultraviolet", "Spirit Box" },
		}
		e.GhostActivity = {
			Banshee = { activity = 70 },
			Demon = { activity = 85, activityMin = 70, activityMax = 90 },
			Faejkur = { activity = 55, activityMin = 50, activityMax = 60 },
			Harrow = { activity = 60, activityMin = 40, activityMax = 80 },
			Jiangshi = { activity = 55, activityMin = 45, activityMax = 65 },
			Krasue = { activity = 58, activityMin = 45, activityMax = 70 },
			Lament = { activity = 75 },
			Mare = { activity = 65, activityMin = 60, activityMax = 70 },
			Nook = { activity = 45, activityMin = 40, activityMax = 50 },
			Oni = { activity = 80 },
			Phantom = { activity = 65 },
			Poltergeist = { activity = 90, activityMin = 80, activityMax = 95 },
			Revenant = { activity = 50, activityMin = 50, activityMax = 60 },
			Shade = { activity = 20 },
			Spirit = { activity = 50, activityMin = 40, activityMax = 70 },
			Strigoi = { activity = 55 },
			Vuult = { activity = 60, activityMin = 60, activityMax = 80 },
			Wraith = { activity = 60 },
			Yama = { activity = 50 },
			Yurei = { activity = 70 },
			ZoZo = { activity = 85 },
		}
		do
			for c, e in _ip(workspace:GetDescendants()) do
				if
					e:IsA("Highlight") and (e.Name == "CoolestRoomHighlight" or e.Name == "CoolestRoomPartHighlight")
				then
					_pc(function()
						e:Destroy()
					end)
				end
			end
			local c = _iw("Highlight")
			c.Name = "CoolestRoomHighlight"
			c.FillColor = m.EspCoolestFillColor
			c.OutlineColor = m.EspCoolestOutlineColor
			c.FillTransparency = m.EspCoolestFillTransparency
			c.OutlineTransparency = m.EspCoolestOutlineTransparency
			c.DepthMode = Enum.HighlightDepthMode[m.EspCoolestDepthMode] or Enum.HighlightDepthMode.AlwaysOnTop
			c.Enabled = _F
			c.Parent = g
			k.CoolestHighlight = c
			k.CoolestPartHighlights = {}
			local e = _iw("BillboardGui")
			e.Size = _un(0, 150, 0, 34)
			e.AlwaysOnTop = _T
			e.StudsOffset = _vn(0, 2.4, 0)
			e.Enabled = _F
			local f = _iw("TextLabel")
			f.Size = _un(1, 0, 1, 0)
			f.BackgroundTransparency = 1
			f.TextColor3 = m.EspCoolestTextColor
			f.TextStrokeTransparency = 0
			f.TextSize = 12
			f.Font = Enum.Font.Ubuntu
			f.TextStrokeTransparency = 0.5
			f.Parent = e
			e.Parent = g
			k.CoolestBillboard = e
			k.CoolestText = f
		end
		do
			local c = _iw("Highlight")
			c.Name = "GhostHighlight"
			c.FillColor = m.EspGhostColor
			c.OutlineColor = m.EspGhostOutlineColor
			c.FillTransparency = m.EspGhostFillTransparency
			c.OutlineTransparency = 0
			c.DepthMode = Enum.HighlightDepthMode[m.EspGhostDepthMode] or Enum.HighlightDepthMode.AlwaysOnTop
			c.Enabled = _F
			c.Parent = g
			k.GhostHighlight = c
			local e = _iw("BillboardGui")
			e.Size = _un(0, 175, 0, 58)
			e.AlwaysOnTop = _T
			e.StudsOffset = _vn(0, 2.8, 0)
			e.Enabled = _F
			local f = _iw("TextLabel")
			f.Size = _un(1, 0, 1, 0)
			f.BackgroundTransparency = 1
			f.TextColor3 = m.EspGhostTextColor
			f.TextStrokeTransparency = 0
			f.TextSize = 12
			f.Font = Enum.Font.Ubuntu
			f.TextStrokeTransparency = 0.5
			f.Text = "👻 GHOST\n🏃 0.0 studs/s\n👁 Blink: waiting..."
			f.Parent = e
			e.Parent = g
			k.GhostBillboard = e
			k.GhostText = f
		end
		k.CursedItemsMap = {}
		k.ShadowyMap = {}
		k.HallucinationMap = {}
		k.SlsGhostMap = {}
		c.clearCursedESP = function()
			for c, e in _pr(k.CursedItemsMap) do
				if e.Highlight then
					e.Highlight:Destroy()
				end
				if e.Billboard then
					e.Billboard:Destroy()
				end
			end
			table.clear(k.CursedItemsMap)
		end
		c.addCursedESP = function(c)
			if k.CursedItemsMap[c] then
				return
			end
			local e = _iw("Highlight")
			e.Name = "CursedHighlight"
			e.FillColor = m.EspCursedColor
			e.OutlineColor = m.EspCursedOutlineColor
			e.FillTransparency = m.EspCursedFillTransparency
			e.OutlineTransparency = 0
			e.DepthMode = Enum.HighlightDepthMode[m.EspCursedDepthMode] or Enum.HighlightDepthMode.AlwaysOnTop
			e.Adornee = c
			e.Parent = g
			local f = _iw("BillboardGui")
			f.Size = _un(0, 140, 0, 30)
			f.AlwaysOnTop = _T
			f.StudsOffset = _vn(0, 2, 0)
			local h = c:IsA("BasePart") and c or c.PrimaryPart or c:FindFirstChildWhichIsA("BasePart", _T)
			if h then
				f.Adornee = h
			end
			local i = _iw("TextLabel")
			i.Size = _un(1, 0, 1, 0)
			i.BackgroundTransparency = 1
			i.TextColor3 = m.EspCursedTextColor
			i.TextStrokeTransparency = 0
			i.TextSize = 12
			i.Font = Enum.Font.Ubuntu
			i.TextStrokeTransparency = 0.5
			i.Text = ((m.EspCursedCompact and "" or "🔮 ") .. ((m.EspCursedShowName ~= _F) and c.Name or ""))
			i.TextSize = m.EspCursedCompact and 10 or 13
			f.Size = m.EspCursedCompact and _un(0, 120, 0, 24) or _un(0, 165, 0, 34)
			i.Parent = f
			f.Parent = g
			k.CursedItemsMap[c] = { Highlight = e, Billboard = f, Text = i }
		end
		k.CandlesMap = {}
		c.clearCandlesESP = function()
			for c, e in _pr(k.CandlesMap) do
				if e.Highlight then
					e.Highlight:Destroy()
				end
				if e.Billboard then
					e.Billboard:Destroy()
				end
			end
			table.clear(k.CandlesMap)
		end
		c.getCandleHolder = function(c)
			if not c then
				return nil
			end
			return c:FindFirstChild("lightholder", _T)
				or c:FindFirstChild("Light", _T)
				or (c:IsA("BasePart") and c)
				or c:FindFirstChildWhichIsA("BasePart", _T)
		end
		c.addCandleESP = function(e)
			if k.CandlesMap[e] or not e or not e.Parent then
				return
			end
			local f = c.getCandleHolder(e)
			local h = e:IsA("Model") and e or f
			if not h then
				return
			end
			local i = _iw("Highlight")
			i.Name = "CandleHighlight"
			i.FillColor = m.EspCandlesColor
			i.OutlineColor = m.EspCandlesOutlineColor
			i.FillTransparency = m.EspCandlesFillTransparency
			i.OutlineTransparency = 0
			i.DepthMode = Enum.HighlightDepthMode[m.EspCandlesDepthMode] or Enum.HighlightDepthMode.AlwaysOnTop
			i.Adornee = h
			i.Parent = g
			local j = _iw("BillboardGui")
			j.Name = "CandleBillboard"
			j.Size = m.EspCandlesCompact and _un(0, 90, 0, 22) or _un(0, 120, 0, 28)
			j.AlwaysOnTop = _T
			j.Enabled = m.EspCandlesShowText
			j.StudsOffset = _vn(0, 1.8, 0)
			j.Adornee = f or (h:IsA("BasePart") and h)
			local l = _iw("TextLabel")
			l.Size = _un(1, 0, 1, 0)
			l.BackgroundTransparency = 1
			l.TextColor3 = m.EspCandlesTextColor
			l.TextStrokeTransparency = 0.5
			l.TextSize = m.EspCandlesCompact and 10 or 13
			l.Font = Enum.Font.Ubuntu
			l.Text = m.EspCandlesCompact and "Candle" or "🕯 Candle"
			l.Parent = j
			j.Parent = g
			k.CandlesMap[e] = { Highlight = i, Billboard = j, Text = l }
		end
		c.updateCandlesESP = function()
			if not c.isInMatch() then
				c.clearCandlesESP()
				return
			end
			if not m.EspCandlesEnabled then
				if next(k.CandlesMap) then
					c.clearCandlesESP()
				end
				return
			end
			local e = h.Map and h.Map:FindFirstChild("Candles")
			if not e then
				c.clearCandlesESP()
				return
			end
			local f = {}
			for e, g in _ip(e:GetChildren()) do
				f[g] = _T
				c.addCandleESP(g)
			end
			for c, e in _pr(k.CandlesMap) do
				if not f[c] or not c.Parent then
					if e.Highlight then
						e.Highlight:Destroy()
					end
					if e.Billboard then
						e.Billboard:Destroy()
					end
					k.CandlesMap[c] = nil
				end
			end
		end
		c.getLighterIgniteValue = function(c)
			if not c then
				return nil
			end
			local e = c:FindFirstChild("Handle")
			local f = e and e:FindFirstChild("IsIgnited")
			if f and f:IsA("ValueBase") then
				return f
			end
			f = c:FindFirstChild("IsIgnited", _T)
			if f and f:IsA("ValueBase") then
				return f
			end
			return nil
		end
		c.findLighterTool = function()
			local e = o.Character
			local f = o:FindFirstChild("Backpack")
			local g = c.findInventorySlot("Lighter")
			if g and c.selectInventorySlot(g) then
				_tkw(0.3)
				e = o.Character
				f = o:FindFirstChild("Backpack")
			end
			local h = e and e:FindFirstChild("Lighter")
			if h then
				return h, g
			end
			h = f and f:FindFirstChild("Lighter")
			if h then
				return h, g
			end
			return nil, g
		end
		c.ensureLighterIgnited = function(e)
			if not e then
				return _F
			end
			local f = c.getLighterIgniteValue(e)
			if not f then
				return _F
			end
			local g = _F
			_pc(function()
				g = f.Value == _T
			end)
			if g then
				return _T
			end
			_pc(function()
				f.Value = _T
			end)
			_tkw(1)
			local h = _F
			_pc(function()
				h = f.Value == _T
			end)
			return h
		end
		c.igniteAllCandles = function()
			if c.isLocalPlayerDead and c.isLocalPlayerDead() then
				c.showNotification("Candles", "Cannot use while dead.", "warning")
				return
			end
			if not c.isInMatch() then
				c.showNotification("Candles", "Cannot ignite candles in the lobby!", "warning")
				return
			end
			_pc(function()
				local c = f.ReplicatedStorage:FindFirstChild("Remotes")
				local e = c and c:FindFirstChild("LightCandle")
				if e and e:IsA("RemoteEvent") then
					e:FireServer()
				end
			end)
			local e = o.Character
			local g = e and e:FindFirstChildWhichIsA("Humanoid")
			if not e or not g then
				c.showNotification("Candles", "Character is not ready.", "warning")
				return _F
			end
			local h = nil
			local i = o:FindFirstChild("Backpack")
			h = e:FindFirstChild("Lighter") or (i and i:FindFirstChild("Lighter"))
			if not h then
				c.showNotification("Candles", "Lighter not found.", "warning")
				return _F
			end
			if h.Parent ~= e and h:IsA("Tool") then
				_pc(function()
					g:EquipTool(h)
				end)
				_tkw(0.25)
				h = e:FindFirstChild("Lighter") or h
			end
			local j = c.getLighterIgniteValue(h)
			local k = _F
			if j then
				_pc(function()
					k = j.Value == _T
				end)
			end
			if not k then
				_pc(function()
					h:Activate()
				end)
				_tkw(0.35)
				if j then
					_pc(function()
						k = j.Value == _T
					end)
				end
			end
			if j and not k then
				c.showNotification("Candles", "Lighter did not ignite.", "warning")
				return _F
			end
			local l = {}
			local m = {}
			for c, e in _ip(workspace:GetDescendants()) do
				if e.Name:lower() == "lightholder" and (e:IsA("BasePart") and not m[e]) then
					local c = e:FindFirstAncestor("Light")
					local f = e:FindFirstChild("IgniteCandlePrompt", _T)
						or (c and c:FindFirstChild("IgniteCandlePrompt", _T))
					if f and f:IsA("ProximityPrompt") then
						m[e] = _T
						l[#l + 1] = { Part = e, Prompt = f }
					end
				end
			end
			if #l == 0 then
				c.showNotification("Candles", "No Light.lightholder candles found.", "warning")
				return _F
			end
			local n = e:GetPivot()
			local p = 0
			for c, f in _ip(l) do
				local g = _pc(function()
					e:PivotTo(f.Part.CFrame + _vn(0, 1.5, 0))
				end)
				if g then
					_tkw(0.2)
					local c = _pc(function()
						fireproximityprompt(f.Prompt)
					end)
					if c then
						p += 432638572 % 2031167
					end
					_tkw(0.5)
				end
			end
			_pc(function()
				e:PivotTo(n)
			end)
			_tkw(1)
			_pc(function()
				e:PivotTo(n)
			end)
			c.showNotification(
				"Candles",
				"Activated " .. (_ts(p) .. ("/" .. (_ts(#l) .. " candle(s)."))),
				p > 0 and "success" or "warning"
			)
			return p > 0
		end
		c.getTargetBasePart = function(c)
			if not c then
				return nil
			end
			if c:IsA("BasePart") then
				return c
			end
			if c:IsA("Model") then
				if c.PrimaryPart then
					return c.PrimaryPart
				end
				return c:FindFirstChildWhichIsA("BasePart", _T)
			end
			return c:FindFirstChildWhichIsA("BasePart", _T)
		end
		c.getCameraCFrameForTarget = function(c)
			local e = c.Position
			local f = o.Character or workspace:FindFirstChild(o.Name)
			local g = _vn(0, 0.6, 1)
			if f and f:FindFirstChild("HumanoidRootPart") then
				local c = f.HumanoidRootPart.Position - e
				if c.Magnitude > 0.1 then
					g = ((c + _vn(0, 0.8, 0))).Unit
				end
			end
			local h = (e + (g * 2.8)) + _vn(0, 2, 0)
			local i = h - e
			local j = _RP.new()
			j.FilterType = Enum.RaycastFilterType.Exclude
			if f then
				j.FilterDescendantsInstances = { f, c, c.Parent or c }
			end
			local k = workspace:Raycast(e, i, j)
			local l = h
			if k then
				l = e + (i.Unit * _mx(0.8, k.Distance - 0.5))
			end
			return _CF.lookAt(l, e)
		end
		k.GeneratorMap = {}
		c.clearGeneratorESP = function()
			for c, e in _pr(k.GeneratorMap) do
				if e.Highlight then
					e.Highlight:Destroy()
				end
				if e.Billboard then
					e.Billboard:Destroy()
				end
			end
			table.clear(k.GeneratorMap)
		end
		c.addGeneratorESP = function(c)
			if k.GeneratorMap[c] then
				return
			end
			local e = _iw("Highlight")
			e.Name = "GeneratorHighlight"
			e.FillColor = m.EspGeneratorColor
			e.OutlineColor = m.EspGeneratorOutlineColor
			e.FillTransparency = m.EspGeneratorFillTransparency
			e.OutlineTransparency = 0
			e.DepthMode = Enum.HighlightDepthMode[m.EspGeneratorDepthMode] or Enum.HighlightDepthMode.AlwaysOnTop
			e.Adornee = c
			e.Parent = g
			local f = _iw("BillboardGui")
			f.Size = _un(0, 140, 0, 30)
			f.AlwaysOnTop = _T
			f.StudsOffset = _vn(0, 2.5, 0)
			local h = c:IsA("BasePart") and c or c.PrimaryPart or c:FindFirstChildWhichIsA("BasePart")
			if h then
				f.Adornee = h
			end
			local i = _iw("TextLabel")
			i.Size = _un(1, 0, 1, 0)
			i.BackgroundTransparency = 1
			i.TextColor3 = m.EspGeneratorTextColor
			i.TextStrokeTransparency = 0
			i.TextSize = 12
			i.Font = Enum.Font.Ubuntu
			i.TextStrokeTransparency = 0.5
			i.Text = m.EspGeneratorCompact and "Generator" or "⚡ Generator"
			i.TextSize = m.EspGeneratorCompact and 10 or 13
			f.Size = m.EspGeneratorCompact and _un(0, 105, 0, 24) or _un(0, 150, 0, 34)
			i.Parent = f
			f.Enabled = m.EspGenShowText ~= _F
			f.Parent = g
			k.GeneratorMap[c] = { Highlight = e, Billboard = f, Text = i }
		end
		k.PlayersMap = {}
		c.clearPlayerESP = function()
			for c, e in _pr(k.PlayersMap) do
				if e.Highlight then
					e.Highlight:Destroy()
				end
				if e.Billboard then
					e.Billboard:Destroy()
				end
			end
			table.clear(k.PlayersMap)
		end
		c.updatePlayerESP = function()
			if not m.EspPlayersEnabled then
				if next(k.PlayersMap) then
					c.clearPlayerESP()
				end
				return
			end
			local e = o.Character
			local h = e and e:FindFirstChild("HumanoidRootPart")
			for c, e in _ip(f.Players:GetPlayers()) do
				if e ~= o then
					local c = e.Character
					local f = c and c:FindFirstChild("HumanoidRootPart")
					if f then
						local i = k.PlayersMap[e]
						if not i then
							local c = _iw("Highlight")
							c.Name = "BlairPlayerESP"
							c.FillColor = m.EspPlayersColor
							c.OutlineColor = m.EspPlayersOutlineColor
							c.FillTransparency = m.EspPlayersFillTransparency
							c.OutlineTransparency = 0
							c.DepthMode = Enum.HighlightDepthMode[m.EspPlayersDepthMode]
								or Enum.HighlightDepthMode.AlwaysOnTop
							c.Parent = g
							local f = _iw("BillboardGui")
							f.Size = _un(0, 140, 0, 28)
							f.AlwaysOnTop = _T
							f.StudsOffset = _vn(0, 2.5, 0)
							local h = _iw("TextLabel")
							h.Size = _un(1, 0, 1, 0)
							h.BackgroundTransparency = 1
							h.TextColor3 = m.EspPlayersTextColor
							h.TextStrokeTransparency = 0
							h.TextSize = 11
							h.Font = Enum.Font.Ubuntu
							h.TextStrokeTransparency = 0.5
							h.Parent = f
							f.Parent = g
							i = { Highlight = c, Billboard = f, Text = h }
							k.PlayersMap[e] = i
						end
						i.Highlight.Adornee = c
						i.Billboard.Adornee = f
						local j = h and ((f.Position - h.Position)).Magnitude or 0
						i.Text.Text = (
							(m.EspPlayersShowName ~= _F) and ((m.EspPlayersCompact and "" or "👤 ") .. e.DisplayName)
							or ""
						)
							.. (
								(m.EspPlayersShowDistance ~= _F)
									and ((m.EspPlayersShowName ~= _F and " • " or "") .. (_sf("%.0f", j) .. "m"))
								or ""
							)
						i.Text.TextSize = m.EspPlayersCompact and 12 or 15
						i.Billboard.Size = m.EspPlayersCompact and _un(0, 125, 0, 24) or _un(0, 170, 0, 34)
					end
				end
			end
			for c, e in _pr(k.PlayersMap) do
				if not c.Parent or not c.Character then
					if e.Highlight then
						e.Highlight:Destroy()
					end
					if e.Billboard then
						e.Billboard:Destroy()
					end
					k.PlayersMap[c] = nil
				end
			end
		end
		c.restoreCoolestRoomMaterials = function()
			for c, e in _pr(m.EspCoolestMaterialMap or {}) do
				if c and (c.Parent and c:IsA("BasePart")) then
					_pc(function()
						c.Material = e
					end)
				end
			end
			table.clear(m.EspCoolestMaterialMap)
		end
		c.applyCoolestRoomMaterial = function(c)
			if not c then
				return
			end
			if c:IsA("BasePart") then
				if m.EspCoolestMaterialMap[c] == nil then
					m.EspCoolestMaterialMap[c] = c.Material
				end
				_pc(function()
					c.Material = Enum.Material.Glass
					c.Transparency = _mn(c.Transparency, 0.5)
				end)
			end
			for c, e in _ip(c:GetDescendants()) do
				if e:IsA("BasePart") then
					if m.EspCoolestMaterialMap[e] == nil then
						m.EspCoolestMaterialMap[e] = e.Material
					end
					_pc(function()
						e.Material = Enum.Material.Glass
					end)
				end
			end
		end
		c.clearCoolestPartHighlights = function()
			table.clear(k.CoolestPartHighlights or {})
		end
		c.updateCoolestESP = function(e, f)
			if not c.isInMatch() then
				return
			end
			local h = e
			local i = m.EspCoolestRoomSource or "Auto (Orb > Temp)"
			if i ~= "Temperature" then
				local e = c.getGhostOrbZone and c.getGhostOrbZone() or nil
				if e then
					h = e
				elseif i == "Ghost Orb" then
					h = nil
				end
			end
			if not m.EspCoolestRoomEnabled or not h then
				k.CoolestHighlight.Enabled = _F
				k.CoolestHighlight.Adornee = nil
				k.CoolestHighlight.Parent = g
				m.EspCoolestRenderedZone = nil
				k.CoolestBillboard.Enabled = _F
				c.restoreCoolestRoomMaterials()
				return
			end
			local j = m.EspCoolestRenderedZone ~= h
			if j then
				c.restoreCoolestRoomMaterials()
				m.EspCoolestRenderedZone = h
			end
			c.applyCoolestRoomMaterial(h)
			if not k.CoolestHighlight or not k.CoolestHighlight.Parent then
				local c = _iw("Highlight")
				c.Name = "CoolestRoomHighlight"
				c.Parent = g
				k.CoolestHighlight = c
			end
			k.CoolestHighlight.FillColor = m.EspCoolestFillColor or m.EspCoolestColor or _cr(80, 150, 255)
			k.CoolestHighlight.FillTransparency = _mc(_tn(m.EspCoolestFillTransparency) or 0.5, 0, 1)
			k.CoolestHighlight.OutlineColor = m.EspCoolestOutlineColor or _cr(255, 255, 255)
			k.CoolestHighlight.OutlineTransparency = _mc(_tn(m.EspCoolestOutlineTransparency) or 0.8, 0, 1)
			k.CoolestHighlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
			if m.EspCoolestShowHighlight ~= _F and (h:IsA("BasePart") or h:IsA("Model")) then
				_pc(function()
					k.CoolestHighlight.Parent = h
					k.CoolestHighlight.Adornee = h
					k.CoolestHighlight.Enabled = _T
				end)
				c.applyCoolestRoomMaterial(h)
			else
				k.CoolestHighlight.Parent = g
				k.CoolestHighlight.Adornee = nil
				k.CoolestHighlight.Enabled = _F
				if m.EspCoolestShowHighlight == _F then
					c.restoreCoolestRoomMaterials()
				end
			end
			local l = c.getSafeBasePart(h)
			if l then
				k.CoolestBillboard.Adornee = l
				k.CoolestBillboard.Enabled = _T
				local c = h.Name
				local e = m.EspCoolestShowTemp ~= _F and (" " .. (_ts(f or "") .. "°C")) or ""
				if m.EspCoolestShowTitle ~= _F then
					k.CoolestText.Text = m.EspCoolestCompact and ("❄ " .. (c .. e))
						or ("❄️ [Coolest Room]\n" .. (c .. e))
				else
					k.CoolestText.Text = c .. e
				end
				k.CoolestText.TextSize = m.EspCoolestCompact and 13 or 16
				k.CoolestBillboard.Size = m.EspCoolestCompact and _un(0, 145, 0, 28) or _un(0, 190, 0, 46)
			else
				k.CoolestBillboard.Enabled = _F
			end
		end
		c.isGhostModelVisible = function(c)
			if not c then
				return _F
			end
			for c, e in _ip(c:GetDescendants()) do
				if e:IsA("BasePart") and e.Name ~= "HumanoidRootPart" then
					if e.Transparency < 0.5 and e.LocalTransparencyModifier < 0.5 then
						return _T
					end
				end
			end
			return _F
		end
		c.updateGhostBlink = function(e, f)
			if not e or not f then
				m.GhostVisible = _F
				m.BlinkCount = 0
				m.BlinkStartTime = nil
				m.CurrentBlinkSpeed = 0
				return "👁 Blink: waiting..."
			end
			local g = c.isGhostModelVisible(e)
			if g ~= m.GhostVisible then
				m.GhostVisible = g
				if m.GhostVisible then
					local c = tick()
					if not m.BlinkStartTime then
						m.BlinkStartTime = c
						m.BlinkCount = 1
					else
						m.BlinkCount += 79330 + -79329
						local e = c - m.BlinkStartTime
						if e > 0 then
							m.CurrentBlinkSpeed = m.BlinkCount / e
						end
					end
				end
			end
			if m.BlinkStartTime and tick() - m.BlinkStartTime > 120 then
				m.BlinkStartTime = tick()
				m.BlinkCount = 1
			end
			if m.BlinkCount > 1 and m.CurrentBlinkSpeed > 0 then
				return "👁 Blink: " .. _sf("%.2f/s", m.CurrentBlinkSpeed)
			elseif m.BlinkCount == 1 then
				return "👁 Blink: 1 detected"
			end
			return "👁 Blink: waiting..."
		end
		c.ensureGhostESPInstances = function()
			if not k.GhostHighlight or not k.GhostHighlight.Parent then
				local c = _iw("Highlight")
				c.Name = "GhostHighlight"
				c.FillColor = m.EspGhostColor or _cr(255, 30, 30)
				c.OutlineColor = m.EspGhostOutlineColor or _cr(255, 255, 255)
				c.FillTransparency = m.EspGhostFillTransparency or 0.4
				c.OutlineTransparency = 0
				c.DepthMode = Enum.HighlightDepthMode[m.EspGhostDepthMode] or Enum.HighlightDepthMode.AlwaysOnTop
				c.Enabled = _F
				c.Parent = g
				k.GhostHighlight = c
			end
			if not k.GhostBillboard or not k.GhostBillboard.Parent then
				local c = _iw("BillboardGui")
				c.Size = _un(0, 175, 0, 58)
				c.AlwaysOnTop = _T
				c.StudsOffset = _vn(0, 2.8, 0)
				c.Enabled = _F
				local e = _iw("TextLabel")
				e.Size = _un(1, 0, 1, 0)
				e.BackgroundTransparency = 1
				e.TextColor3 = m.EspGhostTextColor or _cr(255, 30, 30)
				e.TextStrokeTransparency = 0.5
				e.TextSize = 12
				e.Font = Enum.Font.Ubuntu
				e.Text = "👻 GHOST"
				e.Parent = c
				c.Parent = g
				k.GhostBillboard = c
				k.GhostText = e
			end
		end
		c.isFigureModelName = function(c)
			if not c then
				return _F
			end
			local e = _slw(_ts(c))
			return e == "shadowyfigure"
				or e == "shadowy figure"
				or e == "hallucinationfigure"
				or e == "hallucination"
				or e == "sls_ghost"
				or e == "slsghost"
				or e == "sls ghost"
		end
		c.findGhostModel = function()
			local function e(e)
				return e and (e.Name == "Ghost" and not c.isFigureModelName(e.Name))
			end
			local f = workspace:FindFirstChild("Ghost")
			if not e(f) and h.Map then
				f = h.Map:FindFirstChild("Ghost")
			end
			if e(f) then
				if m.LastGhostModel and m.LastGhostModel ~= f then
					m.GhostESPWasMissing = _T
				end
				m.LastGhostModel = f
				m.LastGhostSeenAt = tick()
				return f
			end
			local g = m.LastGhostModel
			if g and (g.Parent and (e(g) and (tick() - (m.LastGhostSeenAt or 0)) < 4)) then
				return g
			end
			return nil
		end
		c.cacheGhostModelIfNeeded = function(e)
			if not e then
				return
			end
			local f = nil
			if e.Name == "Ghost" and (e:IsA("Model") or e:IsA("Folder") or e:IsA("BasePart")) then
				f = e:IsA("Model") and e or e.Parent
				if f and f.Name ~= "Ghost" then
					f = e:IsA("Model") and e or nil
				end
				if e:IsA("Model") then
					f = e
				end
			end
			if f and (f.Name == "Ghost" and not (c.isFigureModelName and c.isFigureModelName(f.Name))) then
				m.LastGhostModel = f
				m.LastGhostSeenAt = tick()
				if m.EspGhostEnabled then
					_pc(c.attachGhostHighlightToModel, f)
					task.defer(function()
						if not m.Unloaded then
							_pc(c.refreshGhostESPNow)
						end
					end)
				end
				e = f
				if not m._HuntBoundGhost or m._HuntBoundGhost ~= e then
					m._HuntBoundGhost = e
					for f, g in _ip({ "Hunting", "IsHunting", "InHunt", "IsInHunt" }) do
						local h = e:FindFirstChild(g, _T)
						if h and h:IsA("ValueBase") then
							_pc(function()
								c.connectEvent(h:GetPropertyChangedSignal("Value"), function()
									if m.Unloaded then
										return
									end
									if c.checkHuntingStatus then
										c.checkHuntingStatus()
									end
								end)
							end)
						end
					end
				end
			end
		end
		c.findSlsGhostModel = function()
			local c = { "SLS_GHOST", "SLS_Ghost", "SLSGhost", "Sls_Ghost", "SLS_Sitting", "SLS_Standing" }
			for c, e in _ip(c) do
				local f = workspace:FindFirstChild(e)
				if f then
					return f
				end
			end
			if h.Map then
				for c, e in _ip(c) do
					local f = h.Map:FindFirstChild(e)
					if f then
						return f
					end
				end
			end
			for c, e in _ip(workspace:GetChildren()) do
				local f = e.Name
				if f == "SLS_GHOST" or f == "SLS_Sitting" or f == "SLS_Standing" or f == "SLS_Ghost" then
					return e
				end
			end
			return nil
		end
		c.findAllSlsGhostModels = function()
			local c = {}
			local e = {}
			local f =
				{ SLS_GHOST = _T, SLS_Ghost = _T, SLSGhost = _T, Sls_Ghost = _T, SLS_Sitting = _T, SLS_Standing = _T }
			local function g(g)
				if g and (f[g.Name] and not e[g]) then
					e[g] = _T
					_tin(c, g)
				end
			end
			for c in _pr(f) do
				g(workspace:FindFirstChild(c))
				if h.Map then
					g(h.Map:FindFirstChild(c))
				end
			end
			for a, b in _ip(workspace:GetChildren()) do
				g(b)
			end
			return c
		end
		c.recreateGhostHighlight = function()
			if k.GhostHighlight then
				_pc(function()
					k.GhostHighlight:Destroy()
				end)
				k.GhostHighlight = nil
			end
			local c = _iw("Highlight")
			c.Name = "GhostHighlight"
			c.FillColor = m.EspGhostColor or _cr(255, 30, 30)
			c.OutlineColor = m.EspGhostOutlineColor or _cr(255, 255, 255)
			c.FillTransparency = m.EspGhostFillTransparency or 0.4
			c.OutlineTransparency = 0
			c.DepthMode = Enum.HighlightDepthMode[m.EspGhostDepthMode] or Enum.HighlightDepthMode.AlwaysOnTop
			c.Enabled = _F
			c.Parent = g
			k.GhostHighlight = c
			m.GhostESPBoundModel = nil
		end
		c.attachGhostHighlightToModel = function(e)
			if not e or m.Unloaded then
				return
			end
			if not m.EspGhostEnabled then
				return
			end
			if not c.isInMatch or not c.isInMatch() then
				return
			end
			if e.Name ~= "Ghost" then
				return
			end
			if c.isFigureModelName and c.isFigureModelName(e.Name) then
				return
			end
			local f = e:FindFirstChild("BlairGhostHL")
			if not f or not f:IsA("Highlight") then
				if f then
					_pc(function()
						f:Destroy()
					end)
				end
				f = _iw("Highlight")
				f.Name = "BlairGhostHL"
				f.Parent = e
			end
			_pc(function()
				f.Adornee = e
				f.Enabled = _T
				f.FillColor = m.EspGhostColor or _cr(255, 30, 30)
				f.OutlineColor = m.EspGhostOutlineColor or _cr(255, 255, 255)
				f.FillTransparency = m.EspGhostFillTransparency or 0.4
				f.OutlineTransparency = 0
				f.DepthMode = Enum.HighlightDepthMode[m.EspGhostDepthMode] or Enum.HighlightDepthMode.AlwaysOnTop
			end)
			m.LastGhostModel = e
			m.LastGhostSeenAt = tick()
			m.GhostESPBoundModel = e
			m.GhostESPWasMissing = _F
			if not e:GetAttribute("BlairGhostESPWatch") then
				e:SetAttribute("BlairGhostESPWatch", _T)
				_pc(function()
					c.connectEvent(e.ChildAdded, function()
						if m.Unloaded or not m.EspGhostEnabled then
							return
						end
						if e.Parent then
							_pc(c.attachGhostHighlightToModel, e)
						end
					end)
					c.connectEvent(e.AncestryChanged, function(c, f)
						if f == nil then
							m.GhostESPWasMissing = _T
							if m.GhostESPBoundModel == e then
								m.GhostESPBoundModel = nil
							end
						end
					end)
				end)
			end
		end
		c.stripGhostHighlights = function()
			local function c(c)
				if not c then
					return
				end
				for c, e in _ip(c:GetChildren()) do
					if e.Name == "Ghost" then
						local c = e:FindFirstChild("BlairGhostHL")
						if c then
							_pc(function()
								c:Destroy()
							end)
						end
					end
				end
			end
			c(workspace)
			if h.Map then
				c(h.Map)
			end
		end
		c.applyGhostHighlight = function(e, f)
			if not e then
				return
			end
			c.attachGhostHighlightToModel(e)
			c.ensureGhostESPInstances()
			if f and k.GhostBillboard then
				_pc(function()
					k.GhostBillboard.Adornee = f
					k.GhostBillboard.Enabled = _T
				end)
			end
		end
		c.clearFigureESP = function(c)
			for e, f in _pr(c or {}) do
				if f.Highlight then
					_pc(function()
						f.Highlight:Destroy()
					end)
				end
				if f.Billboard then
					_pc(function()
						f.Billboard:Destroy()
					end)
				end
				c[e] = nil
			end
		end
		c.addFigureESP = function(c, e, f, h)
			if not c or e[c] then
				return
			end
			local i = _iw("Highlight")
			i.Name = "BlairFigureESP"
			i.FillColor = h
			i.OutlineColor = _cr(255, 255, 255)
			i.FillTransparency = 0.45
			i.OutlineTransparency = 0
			i.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
			i.Adornee = c
			i.Parent = g
			local j = c:IsA("BasePart") and c or c:FindFirstChildWhichIsA("BasePart", _T)
			local k, l = nil, nil
			if j then
				k = _iw("BillboardGui")
				k.Size = _un(0, 140, 0, 28)
				k.AlwaysOnTop = _T
				k.StudsOffset = _vn(0, 2.2, 0)
				k.Adornee = j
				k.Parent = g
				l = _iw("TextLabel")
				l.Size = _un(1, 0, 1, 0)
				l.BackgroundTransparency = 1
				l.TextColor3 = h
				l.TextStrokeTransparency = 0.4
				l.TextSize = 13
				l.Font = Enum.Font.Ubuntu
				l.Text = f
				l.Parent = k
			end
			e[c] = { Highlight = i, Billboard = k, Text = l }
		end
		c.updateFigureESP = function()
			if not c.isInMatch() or not m.EspGhostEnabled then
				c.clearFigureESP(k.ShadowyMap)
				c.clearFigureESP(k.HallucinationMap)
				c.clearFigureESP(k.SlsGhostMap)
				return
			end
			local e, f = {}, {}
			local function g(c)
				if not c then
					return
				end
				for c, g in _ip(c:GetChildren()) do
					local h = g.Name
					if h == "ShadowyFigure" or h == "Shadowy Figure" then
						_tin(e, g)
					elseif h == "HallucinationFigure" or h == "Hallucination" then
						_tin(f, g)
					end
				end
			end
			g(workspace)
			if h.Map then
				g(h.Map)
			end
			if m.EspGhostShowShadowy ~= _F then
				for c, f in _pr(k.ShadowyMap) do
					if not _tfd(e, c) or not c.Parent then
						if f.Highlight then
							_pc(function()
								f.Highlight:Destroy()
							end)
						end
						if f.Billboard then
							_pc(function()
								f.Billboard:Destroy()
							end)
						end
						k.ShadowyMap[c] = nil
					end
				end
				for e, f in _ip(e) do
					c.addFigureESP(f, k.ShadowyMap, "👁 Shadowy Figure", _cr(120, 80, 200))
				end
			else
				c.clearFigureESP(k.ShadowyMap)
			end
			if m.EspGhostShowHallucination ~= _F then
				for c, e in _pr(k.HallucinationMap) do
					if not _tfd(f, c) or not c.Parent then
						if e.Highlight then
							_pc(function()
								e.Highlight:Destroy()
							end)
						end
						if e.Billboard then
							_pc(function()
								e.Billboard:Destroy()
							end)
						end
						k.HallucinationMap[c] = nil
					end
				end
				for e, f in _ip(f) do
					c.addFigureESP(f, k.HallucinationMap, "🌀 Hallucination", _cr(180, 100, 255))
				end
			else
				c.clearFigureESP(k.HallucinationMap)
			end
			if m.EspGhostShowSLS ~= _F then
				local e = c.findAllSlsGhostModels and c.findAllSlsGhostModels() or {}
				for c, f in _pr(k.SlsGhostMap) do
					local g = _F
					for e, f in _ip(e) do
						if f == c and c.Parent then
							g = _T
							break
						end
					end
					if not g then
						if f.Highlight then
							_pc(function()
								f.Highlight:Destroy()
							end)
						end
						if f.Billboard then
							_pc(function()
								f.Billboard:Destroy()
							end)
						end
						k.SlsGhostMap[c] = nil
					end
				end
				for e, f in _ip(e) do
					local g = "📹 SLS " .. (f.Name or "Ghost")
					c.addFigureESP(f, k.SlsGhostMap, g, _cr(80, 200, 255))
				end
			else
				c.clearFigureESP(k.SlsGhostMap)
			end
		end
		c.updateGhostESP = function()
			if not c.isInMatch() then
				if k.GhostHighlight then
					k.GhostHighlight.Enabled = _F
					k.GhostHighlight.Adornee = nil
				end
				if k.GhostBillboard then
					k.GhostBillboard.Enabled = _F
					k.GhostBillboard.Adornee = nil
				end
				return
			end
			c.ensureGhostESPInstances()
			if not m.EspGhostEnabled then
				if k.GhostHighlight then
					k.GhostHighlight.Enabled = _F
					k.GhostHighlight.Adornee = nil
				end
				if k.GhostBillboard then
					k.GhostBillboard.Enabled = _F
					k.GhostBillboard.Adornee = nil
				end
				if c.stripGhostHighlights then
					c.stripGhostHighlights()
				end
				if c.clearFigureESP then
					c.clearFigureESP(k.ShadowyMap)
					c.clearFigureESP(k.HallucinationMap)
					c.clearFigureESP(k.SlsGhostMap)
				end
				return
			end
			local e = c.findGhostModel()
			if not e then
				if m.LastGhostSeenAt and (tick() - m.LastGhostSeenAt) < 2.5 then
					return
				end
				if k.GhostHighlight then
					k.GhostHighlight.Enabled = _F
					k.GhostHighlight.Adornee = nil
				end
				if k.GhostBillboard then
					k.GhostBillboard.Enabled = _F
					k.GhostBillboard.Adornee = nil
				end
				m.GhostESPWasMissing = _T
				m.GhostESPBoundModel = nil
				m.LastGhostModel = nil
				m.LastGhostPos = nil
				m.LastGhostTick = nil
				m.GhostVisible = _F
				m.BlinkCount = 0
				m.BlinkStartTime = nil
				m.CurrentBlinkSpeed = 0
				return
			end
			local f = e:FindFirstChild("HumanoidRootPart")
				or e.PrimaryPart
				or e:FindFirstChildWhichIsA("BasePart", _T)
				or m.LastGhostPart
			if not f then
				c.applyGhostHighlight(e, nil)
				return
			end
			m.LastGhostPart = f
			local g = e:FindFirstChildWhichIsA("Humanoid", _T)
			if g and type(g.WalkSpeed) == "number" then
				m.CurrentGhostSpeed = g.WalkSpeed
			else
				local c = tick()
				local e = f.Position
				if m.LastGhostPos and m.LastGhostTick then
					local f = c - m.LastGhostTick
					if f > 0 then
						m.CurrentGhostSpeed = ((e - m.LastGhostPos)).Magnitude / f
					end
				end
				m.LastGhostPos = e
				m.LastGhostTick = c
			end
			local h = "Ghost"
			local i = e:FindFirstChild("OriginalGhostName")
			if i and (i.Value and _ts(i.Value) ~= "") then
				h = _ts(i.Value)
			end
			local j = c.updateGhostBlink(e, f)
			local l = {}
			if m.EspGhostShowName ~= _F then
				_tin(l, "👻 " .. h)
			end
			if m.EspGhostShowSpeed ~= _F then
				_tin(l, "🏃 " .. (_sf("%.2f", m.CurrentGhostSpeed or 0) .. " studs/s"))
			end
			if m.EspGhostShowBlink ~= _F then
				_tin(l, j)
			end
			if m.EspGhostCompact then
				k.GhostText.Text = _tcc(l, " | ")
				k.GhostText.TextSize = 13
				k.GhostBillboard.Size = _un(0, 210, 0, 30)
			else
				k.GhostText.Text = _tcc(l, "\n")
				k.GhostText.TextSize = 16
				k.GhostBillboard.Size = _un(0, 245, 0, 74)
			end
			c.applyGhostHighlight(e, f)
			c.updateFigureESP()
		end
		c.refreshGhostESPNow = function()
			if m.Unloaded or not m.EspGhostEnabled then
				return
			end
			if not c.isInMatch() then
				return
			end
			local e = c.findGhostModel()
			if not e then
				e = workspace:FindFirstChild("Ghost")
				if not e and h.Map then
					e = h.Map:FindFirstChild("Ghost")
				end
			end
			if not e then
				return
			end
			_pc(c.attachGhostHighlightToModel, e)
			local f = e:FindFirstChild("HumanoidRootPart")
				or e.PrimaryPart
				or e:FindFirstChildWhichIsA("BasePart", _T)
				or m.LastGhostPart
			c.ensureGhostESPInstances()
			if f and k.GhostBillboard then
				_pc(function()
					k.GhostBillboard.Adornee = f
					k.GhostBillboard.Enabled = _T
				end)
			end
		end
		c.updateCursedItemsESP = function()
			if not c.isInMatch() then
				c.clearCursedESP()
				return
			end
			if not m.EspCursedItemsEnabled then
				c.clearCursedESP()
				return
			end
			local e = {}
			local f = {
				"Spirit Board",
				"SpiritBoard",
				"Tarot Cards",
				"TarotCards",
				"Music Box",
				"MusicBox",
				"Haunted Mirror",
				"HauntedMirror",
				"Summoning Circle",
				"SummoningCircle",
				"BooBooDoll",
				"BooBoo Doll",
				"Voodoo Doll",
				"VoodooDoll",
			}
			local g = h.Map and h.Map:FindFirstChild("CursedSpawns")
			if g then
				for c, e in _pr(g:GetChildren()) do
					if not _tfd(f, e.Name) then
						_tin(f, e.Name)
					end
				end
			end
			for c, f in _ip(f) do
				local g = workspace:FindFirstChild(f)
					or (h.Map and h.Map:FindFirstChild(f))
					or (h.Items and h.Items:FindFirstChild(f))
				if g then
					_tin(e, g)
				end
			end
			for c, f in _pr(k.CursedItemsMap) do
				if not _tfd(e, c) or not c.Parent then
					if f.Highlight then
						f.Highlight:Destroy()
					end
					if f.Billboard then
						f.Billboard:Destroy()
					end
					k.CursedItemsMap[c] = nil
				end
			end
			for e, f in _ip(e) do
				c.addCursedESP(f)
			end
		end
		c.updateGeneratorESP = function()
			if not c.isInMatch() then
				if c.clearGeneratorESP then
					c.clearGeneratorESP()
				end
				return
			end
			if not m.EspGeneratorEnabled then
				c.clearGeneratorESP()
				return
			end
			local e = h.Map and h.Map:FindFirstChild("Generators")
			local f = {}
			if e then
				for c, e in _pr(e:GetChildren()) do
					if e.Name == "GeneratorMesh" or _sfi(e.Name, "Generator") then
						_tin(f, e)
					end
				end
			end
			for c, e in _pr(k.GeneratorMap) do
				if not _tfd(f, c) or not c.Parent then
					if e.Highlight then
						e.Highlight:Destroy()
					end
					if e.Billboard then
						e.Billboard:Destroy()
					end
					k.GeneratorMap[c] = nil
				end
			end
			for e, f in _ip(f) do
				c.addGeneratorESP(f)
			end
		end
		k.EMFMap = k.EMFMap or {}
		k.EMFConnections = k.EMFConnections or {}
		c.isEMFPartForESP = function(c)
			if not c or not c.Parent then
				return _F
			end
			local e = (c.Name:lower()):gsub("%s+", "")
			return e == "emfpart" or e == "emf_part" or (e:find("emf") and e:find("part"))
		end
		c.setEMFPartVisible = function(c, e)
			if not c then
				return
			end
			local f = k.EMFMap[c]
			for c, g in _ip(c:IsA("BasePart") and { c } or c:GetDescendants()) do
				if g:IsA("BasePart") then
					_pc(function()
						if e then
							if f then
								if f.OriginalLTM[g] == nil then
									f.OriginalLTM[g] = g.LocalTransparencyModifier
								end
								if f.OriginalTransparency[g] == nil then
									f.OriginalTransparency[g] = g.Transparency
								end
							end
							g.LocalTransparencyModifier = 0
							g.Transparency = 0
						elseif f then
							if f.OriginalLTM[g] ~= nil then
								g.LocalTransparencyModifier = f.OriginalLTM[g]
							end
							if f.OriginalTransparency[g] ~= nil then
								g.Transparency = f.OriginalTransparency[g]
							end
						end
					end)
				end
			end
		end
		c.removeEMFESP = function(e)
			local f = k.EMFMap[e]
			if not f then
				return
			end
			c.setEMFPartVisible(e, _F)
			if f.Highlight then
				f.Highlight:Destroy()
			end
			if f.Billboard then
				f.Billboard:Destroy()
			end
			k.EMFMap[e] = nil
		end
		c.addEMFESP = function(e)
			if not m.EspEMFEnabled or not c.isEMFPartForESP(e) or k.EMFMap[e] then
				return
			end
			local f = e:IsA("BasePart") and e or e:FindFirstChildWhichIsA("BasePart", _T)
			if not f then
				return
			end
			local h = _iw("Highlight")
			h.Name = "EMFPartHighlight"
			h.FillColor = m.EspEMFColor
			h.OutlineColor = m.EspEMFOutlineColor
			h.FillTransparency = m.EspEMFFillTransparency
			h.OutlineTransparency = 0
			h.DepthMode = Enum.HighlightDepthMode[m.EspEMFDepthMode] or Enum.HighlightDepthMode.AlwaysOnTop
			h.Adornee = e
			h.Parent = g
			local i = _iw("BillboardGui")
			i.AlwaysOnTop = _T
			i.StudsOffset = _vn(0, 1.5, 0)
			i.Size = _un(0, 120, 0, 26)
			i.Adornee = f
			i.Parent = g
			local j = _iw("TextLabel")
			j.Size = _un(1, 0, 1, 0)
			j.BackgroundTransparency = 1
			j.TextColor3 = m.EspEMFTextColor
			j.TextStrokeTransparency = 0
			j.TextSize = m.EspEMFCompact and 13 or 16
			j.Font = Enum.Font.Ubuntu
			j.TextStrokeTransparency = 0.5
			j.Text = m.EspEMFCompact and "⚡ EMF" or "⚡ EMF Part"
			j.Parent = i
			k.EMFMap[e] = { Highlight = h, Billboard = i, Text = j, OriginalLTM = {}, OriginalTransparency = {} }
			c.setEMFPartVisible(e, _T)
			if not e:IsA("BasePart") then
				e.DescendantAdded:Connect(function(f)
					if m.EspEMFEnabled and (k.EMFMap[e] and f:IsA("BasePart")) then
						c.setEMFPartVisible(e, _T)
					end
				end)
			end
		end
		k.ClearEMF = function()
			for e, f in _pr(k.EMFMap) do
				c.removeEMFESP(e)
			end
		end
		k.UpdateEMF = function() end
		c.updateEMFESPVisuals = function()
			for e, f in _pr(k.EMFMap) do
				if f.Highlight then
					f.Highlight.FillColor = m.EspEMFColor
					f.Highlight.OutlineColor = m.EspEMFOutlineColor
					f.Highlight.FillTransparency = m.EspEMFFillTransparency
					f.Highlight.OutlineTransparency = 0
					f.Highlight.DepthMode = Enum.HighlightDepthMode[m.EspEMFDepthMode]
						or Enum.HighlightDepthMode.AlwaysOnTop
				end
				if f.Text then
					f.Text.TextColor3 = m.EspEMFTextColor
					f.Text.TextSize = m.EspEMFCompact and 13 or 16
					f.Text.Text = m.EspEMFCompact and "⚡ EMF" or "⚡ EMF Part"
					f.Text.Visible = m.EspEMFShowText
					f.Billboard.Enabled = m.EspEMFShowText
				end
				c.setEMFPartVisible(e, _T)
			end
		end
		c.hideHuntAlert = function()
			m.HuntCountdownStartedAt = nil
			m.HuntCountdownTotal = nil
			m.HuntCountdownLastReplicated = nil
			m.HuntLastReplicatedDuration = nil
			m.HuntWasActive = _F
			m.HuntUsedExplicit = _F
			m.HuntFallbackEnded = _T
			n.Stats.HuntDurationRemaining = 0
			if j.AlertFrame then
				j.AlertFrame.Visible = _F
			end
			if j.TimerText then
				j.TimerText.Visible = _F
				j.TimerText.Text = "Time left: 0.0s"
			end
		end
		c.checkHuntingStatus = function()
			if not j.AlertFrame then
				return
			end
			if not m.HuntingAlertEnabled or not c.isInMatch() then
				c.hideHuntAlert()
				return
			end
			local f = workspace:FindFirstChild("Ghost")
			local g = nil
			if f then
				for c, e in _ip(f:GetDescendants()) do
					local f = e.Name:lower()
					if
						(f == "hunting" or f == "ishunting" or f == "inhunt" or f == "isinhunt") and e:IsA("ValueBase")
					then
						g = (e.Value == _T or _tn(e.Value) == 1 or (_ts(e.Value)):lower() == "true")
						break
					end
				end
				if g == nil then
					for c, e in _ip({ "Hunting", "IsHunting", "InHunt", "IsInHunt" }) do
						local h = f:GetAttribute(e)
						if h ~= nil then
							g = (h == _T or h == 1 or (_ts(h)):lower() == "true")
							break
						end
					end
				end
			end
			local h = _tn(c.getReplicatedValue("HuntDuration"))
			if not h or h <= 0 then
				h = (e and e.HUNT_ALERT_DEFAULT_DURATION) or 30
			end
			local i = tick()
			if g == _F then
				c.hideHuntAlert()
				return
			end
			if g == _T then
				if not m.HuntWasActive then
					m.HuntCountdownStartedAt = i
					m.HuntCountdownTotal = h
					m.HuntFallbackEnded = _F
					m.HuntFallbackSawLowDuration = _F
					m.HuntUsedExplicit = _T
				end
				m.HuntWasActive = _T
			elseif m.HuntWasActive and m.HuntUsedExplicit then
				c.hideHuntAlert()
				m.HuntUsedExplicit = _F
				m.HuntEndCooldownUntil = i + 8
				return
			elseif not m.HuntWasActive then
				if m.HuntEndCooldownUntil and i < m.HuntEndCooldownUntil then
					c.hideHuntAlert()
					return
				end
				if h <= 5 then
					m.HuntFallbackSawLowDuration = _T
				elseif m.HuntFallbackSawLowDuration and h > 5 then
					m.HuntCountdownStartedAt = i
					m.HuntCountdownTotal = h
					m.HuntWasActive = _T
					m.HuntUsedExplicit = _F
					m.HuntFallbackEnded = _F
					m.HuntFallbackSawLowDuration = _F
				else
					c.hideHuntAlert()
					return
				end
				if not m.HuntWasActive then
					c.hideHuntAlert()
					return
				end
			end
			local k = _tn(m.HuntCountdownTotal) or h
			local l = _mx(0, k - (i - (m.HuntCountdownStartedAt or i)))
			if l <= 0 then
				n.Stats.HuntDurationRemaining = 0
				if j.AlertFrame then
					j.AlertFrame.Visible = _F
				end
				if j.TimerText then
					j.TimerText.Visible = _F
					j.TimerText.Text = "Time left: 0.0s"
				end
				m.HuntCountdownStartedAt = nil
				m.HuntCountdownTotal = nil
				m.HuntWasActive = _F
				m.HuntUsedExplicit = _F
				m.HuntFallbackEnded = _T
				m.HuntFallbackSawLowDuration = _F
				m.HuntEndCooldownUntil = i + 8
				return
			end
			j.AlertFrame.Visible = _T
			if j.TimerText then
				j.TimerText.Visible = _T
				j.TimerText.Text = "Time left: " .. _sf("%.1fs", l)
			end
			n.Stats.HuntDurationRemaining = l
		end
		m.staminaHooked = _F
		c.hookStaminaController = function()
			if m.staminaHooked then
				return _T
			end
			_pc(function()
				local c = f.ReplicatedStorage:FindFirstChild("ReplicatedModules")
				local e = c and c:FindFirstChild("StaminaController")
				if not e then
					e = f.ReplicatedStorage:FindFirstChild("StaminaController", _T)
				end
				if e and e:IsA("ModuleScript") then
					local ae, c = _pc(require, e)
					if not ae then
						c = nil
					end
					if c and type(c.Update) == "function" then
						local e = c.Update
						c.Update = function(c, f)
							if m.InfiniteStaminaEnabled and f then
								f.BypassLimits = _T
								f.NoDrain = _T
								_pc(function()
									c._bypassLimits = _T
									c._percent = 100
									c._displayPercent = 100
									c._isDepleted = _F
								end)
							end
							return e(c, f)
						end
						m.staminaHooked = _T
					end
				end
			end)
			return m.staminaHooked
		end
		c.hookStaminaController()
		c.updateInfiniteStamina = function()
			if not c.isInMatch() then
				return
			end
			if not m.InfiniteStaminaEnabled then
				return
			end
			if not m.staminaHooked then
				c.hookStaminaController()
			end
		end
		c.checkSaltStepped = function()
			if m.SaltStepped == _T then
				return _T
			end
			local function c(c)
				if not c then
					return _F
				end
				if c:IsA("ValueBase") then
					local e = c.Value
					return e == _T or e == 1 or (_ts(e)):lower() == "true"
				end
				return _F
			end
			local function e(e, f)
				if not e then
					return _F
				end
				local g = e:FindFirstChild("Stepped")
					or e:FindFirstChild("SaltStepped")
					or e:FindFirstChild("SteppedSalt")
				if c(g) then
					return _T
				end
				local h = f and e:GetDescendants() or e:GetChildren()
				for e, f in _ip(h) do
					local g = _slw(f.Name or "")
					if _sfi(g, "step", 1, _T) or _sfi(g, "foot", 1, _T) then
						if c(f) then
							return _T
						end
						if not f:IsA("ValueBase") and (_sfi(g, "stepped", 1, _T) or _sfi(g, "footprint", 1, _T)) then
							return _T
						end
					end
					if f:GetAttribute("Stepped") == _T or f:GetAttribute("SaltStepped") == _T then
						return _T
					end
				end
				if e:GetAttribute("Stepped") == _T or e:GetAttribute("SaltStepped") == _T then
					return _T
				end
				return _F
			end
			for c, f in _ip({ "SaltStepped", "SteppedSalt" }) do
				if e(workspace:FindFirstChild(f), _T) then
					m.SaltStepped = _T
					return _T
				end
			end
			local f = workspace:FindFirstChild("Map") or h.Map
			if f then
				for c, g in _ip({ "SaltStepped", "SteppedSalt" }) do
					if e(f:FindFirstChild(g), _T) then
						m.SaltStepped = _T
						return _T
					end
				end
				local c = f:FindFirstChild("Items")
				if c then
					for c, f in _ip(c:GetChildren()) do
						local g = _slw(f.Name)
						if _sfi(g, "salt", 1, _T) and e(f, _T) then
							m.SaltStepped = _T
							return _T
						end
					end
				end
				for c, f in _ip(f:GetChildren()) do
					local g = _slw(f.Name)
					if _sfi(g, "salt", 1, _T) and e(f, _T) then
						m.SaltStepped = _T
						return _T
					end
				end
			end
			return _F
		end
		c.getZoneTemperatureValue = function(c)
			if not c then
				return nil
			end
			local e = c:FindFirstChild("Temperature") or c:FindFirstChild("_____Temperature")
			if not e then
				e = c:FindFirstChild("Temperature", _T) or c:FindFirstChild("_____Temperature", _T)
			end
			if not e then
				return nil
			end
			local f, g = _pc(function()
				return e.Value
			end)
			if f and type(g) == "number" then
				return g
			end
			if f and type(g) == "string" then
				local c = _tn(((_ts(g)):match("[%d%.%-]+")))
				return c
			end
			return nil
		end
		c.getColdestInsideZone = function()
			local e, f = nil, math.huge
			if not h.Zones then
				return nil, math.huge
			end
			for g, h in _ip(h.Zones:GetChildren()) do
				if h.Name:lower() ~= "outside" then
					local g = c.getZoneTemperatureValue(h)
					if type(g) == "number" and g < f then
						f = g
						e = h
					end
				end
			end
			return e, f
		end
		c.getLocalPlayerZoneTemperature = function()
			local e = o:FindFirstChild("Zone")
			if not e then
				return nil, nil
			end
			local f = nil
			_pc(function()
				f = e.Value
			end)
			if not f then
				return nil, nil
			end
			return f, c.getZoneTemperatureValue(f)
		end
		c.isGhostWritingBookWritten = function()
			local function c(c)
				if not c then
					return _F
				end
				for e, f in _ip({ "IsWritten", "HasWritten", "Written", "GhostWritten" }) do
					local g = c:FindFirstChild(f, _T)
					if g and g:IsA("ValueBase") then
						local c = g.Value
						if c == _T or c == 1 or (_ts(c)):lower() == "true" then
							return _T
						end
					end
					local h = c:GetAttribute(f)
					if h == _T or h == 1 then
						return _T
					end
				end
				return _F
			end
			local e = h.Map and h.Map:FindFirstChild("Items")
			local f = e and e:FindFirstChild("Ghost Writing Book")
			if c(f) then
				return _T
			end
			f = workspace:FindFirstChild("Ghost Writing Book")
			if c(f) then
				return _T
			end
			return _F
		end
		c.hookGameEvidenceRemotes = function()
			if m._EvidenceRemotesHooked then
				return
			end
			m._EvidenceRemotesHooked = _T
			local e = f.ReplicatedStorage:FindFirstChild("Remotes")
			if not e then
				return
			end
			local g = e:FindFirstChild("PlayerDiscoveredGhostOrbs")
			if g and g:IsA("RemoteEvent") then
				c.connectEvent(g.OnClientEvent, function()
					if m.Unloaded then
						return
					end
					m.Orbs = _T
					if i.OrbText then
						c.evidence(i.OrbText, "Ghost Orbs: Yes")
					end
					if c.AddEvidence then
						c.AddEvidence("Ghost Orb")
					end
					c.SetAutoExcludedEvidence("Ghost Orb", _F)
				end)
			end
			local h = e:FindFirstChild("PlayerDiscoveredSLSAnomaly")
			if h and h:IsA("RemoteEvent") then
				c.connectEvent(h.OnClientEvent, function()
					if m.Unloaded then
						return
					end
					m.SLS = _T
					if i.SlsText then
						c.evidence(i.SlsText, "SLS Anomaly: Yes")
					end
					if c.AddEvidence then
						c.AddEvidence("SLS Anomaly")
					end
					c.SetAutoExcludedEvidence("SLS Anomaly", _F)
				end)
			end
			local j = e:FindFirstChild("FreezingTempatureObjective")
			if j and j:IsA("RemoteEvent") then
				_pc(function()
					c.connectEvent(j.OnClientEvent, function()
						if m.Unloaded then
							return
						end
						m.Freezing = _T
						m.FreezingNegativeSince = nil
						c.SetAutoExcludedEvidence("Freezing", _F)
						if i.FreezingText then
							c.evidence(i.FreezingText, "Freezing: Yes")
						end
						if c.AddEvidence then
							c.AddEvidence("Freezing")
						end
					end)
				end)
			end
		end
		c.isBookInCoolestRoom = function()
			local e = c.getColdestInsideZone()
			if not e then
				return _F
			end
			local f = h.Map and h.Map:FindFirstChild("Items")
			if not f then
				return _F
			end
			local g = f:FindFirstChild("Ghost Writing Book")
			if not g then
				return _F
			end
			local i = g:IsA("BasePart") and g or g.PrimaryPart or g:FindFirstChildWhichIsA("BasePart", _T)
			if not i then
				return _F
			end
			local j = i.Position
			local k = e:IsA("BasePart") and e or e.PrimaryPart or e:FindFirstChildWhichIsA("BasePart", _T)
			if not k then
				return _F
			end
			local l = k.Size / 2
			local m = k.Position
			local n = j - m
			if _ma(n.X) <= (l.X + 3) and (_ma(n.Y) <= (l.Y + 5) and _ma(n.Z) <= (l.Z + 3)) then
				return _T
			end
			if ((j - m)).Magnitude <= (_mx(l.X, l.Z) + 1662500106 % 9084700) then
				return _T
			end
			return _F
		end
		c.isVanDoorOpen = function()
			local c = h.Map and h.Map:FindFirstChild("Van")
			if not c then
				return _T
			end
			local e = c:FindFirstChild("CoreElements")
			local f = e and e:FindFirstChild("Door")
			if not f then
				m.CachedVanDoor = nil
				return _T
			end
			local g = f:FindFirstChild("Open") or f:FindFirstChild("IsOpen")
			if g and g:IsA("ValueBase") then
				local c = g.Value
				if c == _T or c == 1 or (_ts(c)):lower() == "true" then
					return _T
				elseif c == _F or c == 0 or (_ts(c)):lower() == "false" then
					return _F
				end
			end
			local i = f:FindFirstChild("Main")
			if not i or not i:IsA("BasePart") then
				m.CachedVanDoor = nil
				return _T
			end
			m.CachedVanDoor = i
			local j = i:GetAttribute("Open")
			if j ~= nil then
				if j == _T or j == 1 or (_ts(j)):lower() == "true" then
					return _T
				end
				if j == _F or j == 0 or (_ts(j)):lower() == "false" then
					return _F
				end
			end
			local k = i.CFrame:ToEulerAnglesYXZ()
			local l = math.deg(k)
			local n = i.Orientation.X
			return _ma(n - -109.733) < 15 or _ma(l - -109.733) < 15 or n < -50
		end
		c.updateHints = function(f)
			local g = tick()
			if g - m.LastHintUpdateTick < 0.5 then
				return
			end
			m.LastHintUpdateTick = g
			local h = c.isVanDoorOpen()
			if not h then
				m.MatchStartTime = nil
				m.FreezingAbove5Start = nil
				m.FreezingBelow5Start = nil
				if l.Wraith then
					_pc(function()
						l.Wraith:Set("⚪ Waiting for Van door to open...")
					end)
				end
				if l.Freezing then
					_pc(function()
						l.Freezing:Set("🚪 Van door closed - Timers paused")
					end)
				end
				if l.Uv then
					_pc(function()
						l.Uv:Set("🚪 Van door closed - Timers paused")
					end)
				end
				if l.Orb then
					_pc(function()
						l.Orb:Set("🚪 Van door closed - Timers paused")
					end)
				end
				if l.Writing then
					_pc(function()
						l.Writing:Set("🚪 Van door closed - Timers paused")
					end)
				end
				if l.Sls then
					_pc(function()
						l.Sls:Set("🚪 Van door closed - Timers paused")
					end)
				end
				return
			end
			if not m.MatchStartTime then
				m.MatchStartTime = g
			end
			local i = g - m.MatchStartTime
			if l.Wraith then
				_pc(function()
					if c.checkSaltStepped() then
						l.Wraith:Set("❌ It is not a Wraith (Salt Stepped)")
					else
						l.Wraith:Set("⚪ Salt not stepped yet")
					end
				end)
			end
			if l.Freezing then
				_pc(function()
					if m.Freezing then
						l.Freezing:Set("✅ Freezing Temps confirmed")
					elseif f then
						if f < 0.1 then
							m.FreezingAbove5Start = nil
							m.FreezingBelow5Start = nil
							l.Freezing:Set("✅ Freezing territory (< 0.10°C)")
						elseif f <= e.SMART_FREEZING_TEST_MAX_TEMP then
							m.FreezingAbove5Start = nil
							if not m.FreezingBelow5Start then
								m.FreezingBelow5Start = g
							end
							local c = g - m.FreezingBelow5Start
							if c >= e.SMART_FREEZING_TEST_SECONDS then
								l.Freezing:Set("⚠️ Freezing can be excluded")
							else
								local f = math.ceil(e.SMART_FREEZING_TEST_SECONDS - c)
								l.Freezing:Set("❄️ 0.10–0.67°C (" .. (f .. "s remaining)"))
							end
						else
							m.FreezingAbove5Start = nil
							m.FreezingBelow5Start = nil
							l.Freezing:Set("🌡️ Temp > 0.67°C — Freezing test reset")
						end
					end
				end)
			end
			if l.Uv then
				_pc(function()
					if m.Uv then
						l.Uv:Set("✅ Ultraviolet / Fingerprints confirmed")
					else
						if i >= 300 then
							l.Uv:Set("⚠️ You can remove Ultraviolet as Evidence, by Right Clicking in the Journal")
						else
							local c = math.ceil(300 - i)
							l.Uv:Set("🖐️ Ultraviolet: Monitoring (" .. (c .. "s remaining)"))
						end
					end
				end)
			end
			if l.Orb then
				_pc(function()
					if m.Orb then
						l.Orb:Set("✅ Ghost Orbs confirmed")
					else
						if i >= 180 then
							l.Orb:Set("⚠️ You can remove Ghost Orbs as Evidence, by Right Clicking in the Journal")
						else
							local c = math.ceil(180 - i)
							l.Orb:Set("🔮 Ghost Orbs: Monitoring (" .. (c .. "s remaining)"))
						end
					end
				end)
			end
			if l.Writing then
				_pc(function()
					if m.Writing then
						l.Writing:Set("✅ Ghost Writing confirmed")
					else
						local e = c.isBookInCoolestRoom()
						if e then
							if not m.BookPlacedTime then
								m.BookPlacedTime = g
							end
							local c = g - m.BookPlacedTime
							if c >= 300 then
								l.Writing:Set(
									"⚠️ You can remove Ghost Writing as Evidence, by Right Clicking in the Journal"
								)
							else
								local e = math.ceil(300 - c)
								l.Writing:Set("📖 Book in coolest room: Monitoring (" .. (e .. "s remaining)"))
							end
						else
							m.BookPlacedTime = nil
							l.Writing:Set("📖 Ghost Writing: Place book in coolest room to start 5m timer")
						end
					end
				end)
			end
			if l.Sls then
				_pc(function()
					if m.Sls then
						l.Sls:Set("✅ SLS confirmed")
					else
						if i >= 300 then
							l.Sls:Set("⚠️ You can remove SLS as Evidence, by Right Clicking in the Journal")
						else
							local c = math.ceil(300 - i)
							l.Sls:Set("📹 SLS: Monitoring (" .. (c .. "s remaining)"))
						end
					end
				end)
			end
		end
		m.emf5WatchedValues = _sm({}, { __mode = "k" })
		c.confirmEMF5 = function()
			if m.Emf5 then
				return
			end
			m.Emf5 = _T
			c.evidence(i.EmfText, "EMF 5: Yes")
			if c.AddEvidence then
				c.AddEvidence("EMF 5")
			end
		end
		c.isEMFContext = function(c)
			local e = c
			for c = 1, 5, 1 do
				if not e then
					break
				end
				if _sfi(_slw(e.Name), "emf", 1, _T) then
					return _T
				end
				e = e.Parent
			end
			return _F
		end
		c.checkEMF5Value = function(e)
			if not e or not e:IsA("ValueBase") then
				return _F
			end
			local f = (_slw(e.Name)):gsub("[%s_%-]", "")
			local g = f == "recentlylevelfive" or f == "levelfive" or f == "level5"
			local h = f == "level" or f == "emflevel" or f == "strength" or f == "emfstrength"
			if not g and not (h and c.isEMFContext(e)) then
				return _F
			end
			local i = e.Value
			if g then
				if i == _T or i == 5 or (_ts(i)):lower() == "true" then
					c.confirmEMF5()
					return _T
				end
			elseif _tn(i) and _tn(i) >= 5 then
				c.confirmEMF5()
				return _T
			end
			return _F
		end
		c.watchEMF5Value = function(e)
			if not e or not e:IsA("ValueBase") or m.emf5WatchedValues[e] then
				return
			end
			local f = (_slw(e.Name)):gsub("[%s_%-]", "")
			local g = f == "recentlylevelfive"
				or f == "levelfive"
				or f == "level5"
				or ((f == "level" or f == "emflevel" or f == "strength" or f == "emfstrength") and c.isEMFContext(e))
			if not g then
				return
			end
			m.emf5WatchedValues[e] = _T
			c.checkEMF5Value(e);
			(e:GetPropertyChangedSignal("Value")):Connect(function()
				c.checkEMF5Value(e)
			end)
		end
		for e, f in _ip({ workspace, f.ReplicatedStorage }) do
			for e, f in _ip(f:GetDescendants()) do
				c.watchEMF5Value(f)
			end
			f.DescendantAdded:Connect(c.watchEMF5Value)
		end
		c.checkItemsAndEvidences = function()
			local e = o.Character or workspace:FindFirstChild(o.Name)
			local f = (h.Map and h.Map:FindFirstChild("Items")) or workspace:FindFirstChild("Items")
			local g = { workspace, h.Map }
			if f then
				_tin(g, f)
			end
			if e then
				_tin(g, e)
			end
			for e, f in _ip(g) do
				for e, f in _ip(f:GetChildren()) do
					local g = f.Name
					if g == "Ghost Writing Book" or _sfi(g:lower(), "writing") then
						local e = f:FindFirstChild("Written", _T)
							or f:FindFirstChild("HasWritten", _T)
							or f:FindFirstChild("IsWritten", _T)
						if e then
							if e:IsA("ValueBase") then
								if e.Value == _T or e.Value == 1 or (_ts(e.Value)):lower() == "true" then
									if not m.Writing then
										m.Writing = _T
										c.evidence(i.WritingText, "Writing: Yes")
										if c.AddEvidence then
											c.AddEvidence("Writing")
										end
									end
								end
							else
								if not m.Writing then
									m.Writing = _T
									c.evidence(i.WritingText, "Writing: Yes")
									if c.AddEvidence then
										c.AddEvidence("Writing")
									end
								end
							end
						end
					elseif g == "EMF Reader" or _sfi(g:lower(), "emf") then
						local e = f:FindFirstChild("RecentlyLevelFive")
							or f:FindFirstChild("LevelFive")
							or f:FindFirstChild("Level5")
						if e and e:IsA("ValueBase") then
							c.watchEMF5Value(e)
							c.checkEMF5Value(e)
						end
					end
				end
			end
		end
		if h.Prints then
			if h.Prints:FindFirstChild("UV_Hand") or h.Prints:FindFirstChild("UV_Fingerprint") then
				m.Uv = _T
				c.evidence(i.UvText, "Ultraviolet: Yes")
			end
		end
		if h.Orbs then
			local e = h.Orbs:FindFirstChild("OrbPart", _T)
			if not e then
				for c, f in _ip(h.Orbs:GetDescendants()) do
					if f.Name:lower() == "orbpart" then
						e = f
						break
					end
				end
			end
			if e then
				m.Orb = _T
				c.evidence(i.OrbText, "Ghost Orbs: Yes")
				if c.AddEvidence then
					c.AddEvidence("Ghost Orb")
				end
			end
		end
		m.spiritBoxKeywords = {
			"GhostTalk1",
			"GhostTalk2",
			"GhostTalk3",
			"GhostTalk4",
			"GhostTalk5",
			"BehindYou",
			"NextToYou",
			"RightByYou",
			"Close",
			"Near",
			"Far",
		}
		c.pollSpiritBoxGhostIcon = function()
			local e = c.findEquippedSpiritBox and c.findEquippedSpiritBox()
				or c.findSpiritBoxObject and c.findSpiritBoxObject()
			if not e then
				return
			end
			local f = e:FindFirstChild("GhostIcon", _T)
			if f and (f:IsA("GuiObject") and f.Visible == _T) then
				if not m.SpiritBox then
					m.SpiritBox = _T
					if i.BoxText then
						c.evidence(i.BoxText, "Spirit Box: Yes")
					end
					if c.AddEvidence then
						c.AddEvidence("Spirit Box")
					end
					c.SetAutoExcludedEvidence("Spirit Box", _F)
				end
			end
		end
		c.checkSpiritBox = function(e)
			if not e or not e:IsA("Sound") then
				return
			end
			local f = e:GetFullName()
			local g = e.Name
			local h = g:lower()
			if _sfi(h, "locker") or _sfi(h, "door") or _sfi(h, "closet") or _sfi(h, "drawer") or _sfi(h, "gate") then
				return
			end
			local j = _sfi(f, "Spirit Box") or _sfi(f, "SpiritBox")
			for e, h in _ip(m.spiritBoxKeywords) do
				local k = _F
				if h == "Close" or h == "Near" or h == "Far" then
					if g == h or (j and _sfi(g, h)) then
						k = _T
					end
				else
					if _sfi(g, h) or (j and _sfi(f, h)) then
						k = _T
					end
				end
				if k then
					if m.Box == _F then
						m.Box = _T
						c.evidence(i.BoxText, "SBox: Yes")
						if c.AddEvidence then
							c.AddEvidence("Spirit Box")
						end
					end
					break
				end
			end
		end
		for e, f in _pr(workspace:GetDescendants()) do
			if f:IsA("Sound") then
				if f.IsPlaying then
					c.checkSpiritBox(f)
				end
				f.Played:Connect(function()
					c.checkSpiritBox(f)
				end)
			end
		end
		c.getInventorySlotItem = function(c)
			local e = o:FindFirstChild("Slot" .. _ts(c))
			if not e or not e:IsA("ValueBase") then
				return nil
			end
			local f, g = _pc(function()
				return e.Value
			end)
			return f and _ts(g) or nil
		end
		c.findInventorySlot = function(e)
			local f = (_ts(e or "")):lower()
			if f == "" then
				return nil
			end
			for e = 1, 5, 1 do
				local g = c.getInventorySlotItem(e)
				if g and g:lower() == f then
					return e
				end
			end
			return nil
		end
		c.getCurrentInventorySlot = function()
			for e = 1, 5, 1 do
				local f = c.getInventorySlotItem(e)
				if f and (f ~= "" and f:lower() ~= "none") then
					local c = o.Character
					local g = c and c:FindFirstChild(f)
					if g then
						return e
					end
				end
			end
			return nil
		end
		c.selectInventorySlot = function(c)
			c = _tn(c)
			if not c or c < 1 or c > 5 then
				return _F
			end
			local e = f.ReplicatedStorage:FindFirstChild("Remotes")
			local g = e and e:FindFirstChild("InventoryRemotes")
			local h = g and g:FindFirstChild("Action")
			if not h or not h:IsA("RemoteEvent") then
				return _F
			end
			local i = _pc(function()
				h:FireServer("Slot", c)
			end)
			if i then
				_tkw(0.15)
			end
			return i
		end
		c.safeTeleport = function(c)
			local e = o.Character or workspace:FindFirstChild(o.Name)
			if not e then
				return
			end
			local f = e:FindFirstChild("HumanoidRootPart")
			if not f then
				return
			end
			_pc(function()
				f.AssemblyLinearVelocity = _V3.zero
				f.AssemblyAngularVelocity = _V3.zero
				if e.PivotTo then
					e:PivotTo(c)
				else
					f.CFrame = c
				end
				f.AssemblyLinearVelocity = _V3.zero
				f.AssemblyAngularVelocity = _V3.zero
			end)
		end
		c.isBookPlacedInWorld = function()
			local c = h.Map and h.Map:FindFirstChild("Items")
			local e = c and c:FindFirstChild("Ghost Writing Book")
			if not e then
				e = workspace:FindFirstChild("Ghost Writing Book")
					or (h.Map and h.Map:FindFirstChild("Ghost Writing Book"))
			end
			if e then
				local c = o.Character
				if c and e:IsDescendantOf(c) then
					return _F
				end
				if o:FindFirstChild("Backpack") and e:IsDescendantOf(o.Backpack) then
					return _F
				end
				return _T
			end
			return _F
		end
		c.placeBookInCoolestRoom = function()
			if c.isLocalPlayerDead and c.isLocalPlayerDead() then
				c.showNotification("Place Book", "Cannot use while dead.", "warning")
				return
			end
			if not c.isPremiumActive() then
				c.showNotification("Premium Feature", "Unlock Premium in Configs tab to use Place Book!", "warning")
				return _F
			end
			if not h.Map then
				c.showNotification("Place Book", "Cannot place items in the lobby!", "warning")
				return _F
			end
			local e = c.getColdestInsideZone()
			if not e then
				print("❌ Coolest room not found!")
				c.showNotification("Place Book", "Ghost room / coolest zone not found yet.", "warning")
				return _F
			end
			local f = o.Character or workspace:FindFirstChild(o.Name)
			if not f then
				c.showNotification("Place Book", "Character not ready.", "warning")
				return _F
			end
			local g = f:FindFirstChild("HumanoidRootPart")
			if not g then
				c.showNotification("Place Book", "HumanoidRootPart not found.", "warning")
				return _F
			end
			local i = g.CFrame
			local j = f:FindFirstChild("Ghost Writing Book")
			if not j and o:FindFirstChild("Backpack") then
				j = o.Backpack:FindFirstChild("Ghost Writing Book")
				if j then
					local c = f:FindFirstChildWhichIsA("Humanoid")
					if c then
						c:EquipTool(j)
						_tkw(0.25)
					end
				end
			end
			if not j then
				print("❌ Ghost Writing Book not found in hands or backpack!")
				c.showNotification("Place Book", "Ghost Writing Book not found in inventory!", "warning")
				return _F
			end
			local k = e:IsA("BasePart") and e or e.PrimaryPart or e:FindFirstChildWhichIsA("BasePart", _T)
			if not k then
				c.showNotification("Place Book", "Failed to target ghost room floor.", "danger")
				return _F
			end
			local l = k.Position + _vn(0, 0.5, 0)
			local n = _cf(l)
			m.BookPlacedTime = tick()
			c.safeTeleport(_cf(l + _vn(0, 3, 0)))
			_tkw(0.35)
			local p = _F
			local q = tick()
			while (tick() - q < 3) and not p do
				_pc(function()
					local c = j:FindFirstChild("Handle")
					if c then
						c.CFrame = n
					end
					local e = j:FindFirstChild("BookRemote")
					if e then
						e:FireServer(n)
					end
					if j:IsA("Tool") then
						_pc(function()
							j:Activate()
						end)
					end
				end)
				_tkw(0.35)
				if c.isBookPlacedInWorld() then
					p = _T
					print("📖 Ghost Writing Book placement VERIFIED in coolest room!")
					break
				end
			end
			_tkw(0.2)
			c.safeTeleport(i)
			if p then
				c.showNotification("Place Book", "Ghost Writing Book placed in " .. (e.Name .. "!"), "success")
			else
				c.showNotification("Place Book", "Failed to place Ghost Writing Book.", "danger")
			end
			return p
		end
		c.isCrucifixLikelyPlaced = function(c)
			if not c then
				return _F
			end
			local e = o.Character
			if e and c:IsDescendantOf(e) then
				return _F
			end
			local f = o:FindFirstChild("Backpack")
			if f and c:IsDescendantOf(f) then
				return _F
			end
			return c.Parent ~= nil
		end
		c.findCrucifixTool = function()
			local e = o.Character
			local f = o:FindFirstChild("Backpack")
			local g = { "Crucifix", "Crucifix Tool", "CrucifixTool" }
			for a, b in _ip(g) do
				local c = e and e:FindFirstChild(b)
				if c then
					return c, nil
				end
			end
			for a, b in _ip(g) do
				local c = f and f:FindFirstChild(b)
				if c then
					return c, nil
				end
			end
			for e = 1, 5, 1 do
				local f = c.getInventorySlotItem(e)
				if f then
					local c = f:lower()
					if c == "crucifix" or c == "crucifix tool" or c == "cruciﬁx" then
						return nil, e
					end
				end
			end
			return nil, nil
		end
		c.placeCrucifixInCoolestRoom = function()
			if c.isLocalPlayerDead and c.isLocalPlayerDead() then
				c.showNotification("Place Crucifix", "Cannot use while dead.", "warning")
				return
			end
			if not c.isPremiumActive() then
				c.showNotification("Premium Feature", "Unlock Premium in Configs tab to use Place Crucifix!", "warning")
				return _F
			end
			if not h.Map then
				c.showNotification("Place Crucifix", "Cannot place items in the lobby!", "warning")
				return _F
			end
			local e = c.getColdestInsideZone()
			if not e then
				c.showNotification("Place Crucifix", "Ghost room / coolest zone not found yet.", "warning")
				return _F
			end
			local f = o.Character or workspace:FindFirstChild(o.Name)
			local g = f and f:FindFirstChild("HumanoidRootPart")
			local i = f and f:FindFirstChildWhichIsA("Humanoid")
			if not f or not g or not i then
				c.showNotification("Place Crucifix", "Character is not ready.", "warning")
				return _F
			end
			local j = c.getCurrentInventorySlot()
			local k, l = c.findCrucifixTool()
			if not k and l then
				c.selectInventorySlot(l)
				_tkw(0.4)
				f = o.Character or workspace:FindFirstChild(o.Name)
				i = f and f:FindFirstChildWhichIsA("Humanoid")
				g = f and f:FindFirstChild("HumanoidRootPart")
				k = f and f:FindFirstChild("Crucifix")
				if not k then
					local c = o:FindFirstChild("Backpack")
					k = c and c:FindFirstChild("Crucifix")
				end
			end
			if not k then
				k = f:FindFirstChild("Crucifix")
					or (o:FindFirstChild("Backpack") and o.Backpack:FindFirstChild("Crucifix"))
					or f:FindFirstChild("Crucifix Tool")
					or (o:FindFirstChild("Backpack") and o.Backpack:FindFirstChild("Crucifix Tool"))
			end
			if not k then
				c.showNotification("Place Crucifix", "Crucifix not found in inventory!", "warning")
				return _F
			end
			if k:IsA("Tool") and k.Parent ~= f then
				i:EquipTool(k)
				_tkw(0.35)
			end
			f = o.Character or workspace:FindFirstChild(o.Name)
			g = f and f:FindFirstChild("HumanoidRootPart")
			i = f and f:FindFirstChildWhichIsA("Humanoid")
			if not f or not g or not i then
				c.showNotification("Place Crucifix", "Character changed while equipping Crucifix.", "warning")
				return _F
			end
			local m = k:FindFirstChild("BookRemote", _T)
			if not m then
				local c = o:FindFirstChild("Backpack")
				local e = { f, c }
				for c, e in _ip(e) do
					if e then
						local c = e:FindFirstChild("BookRemote", _T)
						if c then
							m = c
							break
						end
					end
				end
			end
			if not m then
				local c = h.Map:FindFirstChild("Items")
				local e = c and c:FindFirstChild("Crucifix")
				local f = e and e:FindFirstChild("Remotes")
				m = f and f:FindFirstChild("BookRemote", _T)
			end
			if not m or type(m.FireServer) ~= "function" then
				c.showNotification(
					"Place Crucifix",
					"BookRemote for the Crucifix was not found / not callable.",
					"danger"
				)
				return _F
			end
			local n = e:IsA("BasePart") and e or e.PrimaryPart or e:FindFirstChildWhichIsA("BasePart", _T)
			if not n then
				c.showNotification("Place Crucifix", "Failed to target coolest room floor.", "danger")
				return _F
			end
			local p = g.CFrame
			local q = _RP.new()
			q.FilterType = Enum.RaycastFilterType.Exclude
			q.FilterDescendantsInstances = { f }
			local r = workspace:Raycast(n.Position + _vn(0, 4, 0), _vn(0, -20, 0), q)
			local s = r and (r.Position.Y + 0.15) or ((n.Position.Y - (n.Size.Y / 2)) + 0.15)
			local t = _cf(n.Position.X, s, n.Position.Z)
			c.safeTeleport(t + _vn(0, 1.25, 0))
			_tkw(0.45)
			local u = _F
			for c = 1, 3, 1 do
				local e = _pc(function()
					m:FireServer(t)
				end)
				if e then
					u = _T
					break
				end
				_tkw(0.2)
			end
			_tkw(0.45)
			_tkw(0.35)
			c.safeTeleport(p)
			if j then
				_tkw(0.15)
				c.selectInventorySlot(j)
			end
			if u then
				c.showNotification(
					"Place Crucifix",
					"Crucifix placement request sent in " .. (e.Name .. "."),
					"success"
				)
			else
				c.showNotification("Place Crucifix", "Crucifix remote did not confirm placement.", "warning")
			end
			return u
		end
		c.collectBooBooDoll = function()
			if c.isLocalPlayerDead and c.isLocalPlayerDead() then
				c.showNotification("BooBooDoll", "Cannot collect while dead.", "warning")
				return _F
			end
			if not h.Map then
				c.showNotification("BooBooDoll", "Cannot collect doll in the lobby!", "warning")
				return _F
			end
			local e = { "BooBooDoll", "BooBoo Doll", "Boo-Boo Doll", "VoodooDoll", "Voodoo Doll" }
			local f = nil
			for c, e in _ip(e) do
				f = workspace:FindFirstChild(e)
					or (h.Map and h.Map:FindFirstChild(e))
					or (h.Map and (h.Map:FindFirstChild("Items") and h.Map.Items:FindFirstChild(e)))
				if f then
					break
				end
			end
			if not f then
				print("❌ BooBooDoll not found in workspace or Map.Items!")
				c.showNotification("BooBooDoll", "BooBooDoll not found on map.", "warning")
				return _F
			end
			local g = o.Character or workspace:FindFirstChild(o.Name)
			if not g then
				c.showNotification("BooBooDoll", "Character not ready.", "warning")
				return _F
			end
			local i = g:FindFirstChild("HumanoidRootPart")
			if not i then
				c.showNotification("BooBooDoll", "HumanoidRootPart not found.", "warning")
				return _F
			end
			local j = i.CFrame
			local k = f:IsA("BasePart") and f or f.PrimaryPart or f:FindFirstChildWhichIsA("BasePart", _T)
			if not k then
				c.showNotification("BooBooDoll", "Doll part target not found.", "warning")
				return _F
			end
			local l = k.Position
			c.safeTeleport(_cf(l + _vn(0, 1.5, 0)))
			_tkw(0.35)
			_pc(function()
				local c = f:FindFirstChildWhichIsA("ProximityPrompt", _T)
				if c then
					if fireproximityprompt then
						fireproximityprompt(c)
					else
						c:InputHoldBegin()
						_tkw(c.HoldDuration or 0.15)
						c:InputHoldEnd()
					end
				end
			end)
			_tkw(0.35)
			c.safeTeleport(j)
			c.showNotification("BooBooDoll", "BooBooDoll collected!", "success")
			return _T
		end
		c.hasSaltInInventory = function()
			local c = o.Character or workspace:FindFirstChild(o.Name)
			local e = c and c:FindFirstChild("Salt")
			local f = o:FindFirstChild("Backpack") and o.Backpack:FindFirstChild("Salt")
			return (e or f) ~= nil
		end
		c.placeSaltInCoolestRoom = function()
			if c.isLocalPlayerDead and c.isLocalPlayerDead() then
				c.showNotification("Place Salt", "Cannot use while dead.", "warning")
				return
			end
			if not c.isPremiumActive() then
				c.showNotification("Premium Feature", "Unlock Premium in Configs tab to use Place Salt!", "warning")
				return _F
			end
			if not h.Map then
				c.showNotification("Place Salt", "Cannot place salt in the lobby!", "warning")
				return _F
			end
			local e = c.getColdestInsideZone()
			if not e then
				print("❌ Coolest room not found!")
				c.showNotification("Place Salt", "Ghost room / coolest zone not found yet.", "warning")
				return _F
			end
			local f = o.Character or workspace:FindFirstChild(o.Name)
			if not f then
				c.showNotification("Place Salt", "Character not ready.", "warning")
				return _F
			end
			local g = f:FindFirstChild("HumanoidRootPart")
			if not g then
				c.showNotification("Place Salt", "HumanoidRootPart not found.", "warning")
				return _F
			end
			local i = f:FindFirstChildWhichIsA("Humanoid")
			local j = g.CFrame
			local k = f:FindFirstChild("Salt")
			if not k and o:FindFirstChild("Backpack") then
				k = o.Backpack:FindFirstChild("Salt")
				if k and i then
					i:EquipTool(k)
					_tkw(0.3)
				end
			end
			k = f:FindFirstChild("Salt") or (o:FindFirstChild("Backpack") and o.Backpack:FindFirstChild("Salt"))
			if not k then
				print("❌ Salt tool not found in hands or backpack!")
				c.showNotification("Place Salt", "Salt tool not found in inventory!", "warning")
				return _F
			end
			if i and k.Parent ~= f then
				i:EquipTool(k)
				_tkw(0.25)
			end
			local l = e:IsA("BasePart") and e or e.PrimaryPart or e:FindFirstChildWhichIsA("BasePart", _T)
			if not l then
				c.showNotification("Place Salt", "Failed to target ghost room floor.", "danger")
				return _F
			end
			local m = l.Position + _vn(0, 4, 0)
			local n = _vn(0, -20, 0)
			local p = _RP.new()
			p.FilterType = Enum.RaycastFilterType.Exclude
			p.FilterDescendantsInstances = { f }
			local q = workspace:Raycast(m, n, p)
			local r = q and (q.Position.Y + 0.1) or ((l.Position.Y - (l.Size.Y / 2)) + 0.1)
			local s = _vn(l.Position.X, r, l.Position.Z)
			local t = { _vn(0, 0, 0), _vn(1.8, 0, 0), _vn(-1.8, 0, 0), _vn(0, 0, 1.8) }
			local u = k:FindFirstChild("Drop", _T)
				or (k:FindFirstChild("Remote") and k.Remote:FindFirstChild("Drop"))
				or (
					f:FindFirstChild("Salt") and (
						f.Salt:FindFirstChild("Remote") and f.Salt.Remote:FindFirstChild("Drop")
					)
				)
			local v = k:FindFirstChild("Capacity", _T)
				or (k:FindFirstChild("Ammo") and k.Ammo:FindFirstChild("Capacity"))
			local w = v and (v:IsA("ValueBase") and v.Value or v) or 4
			c.safeTeleport(_cf(s + _vn(0, 1.2, 0)))
			_tkw(0.35)
			_pc(function()
				if u then
					for c = 1, 4, 1 do
						local e = _cf(s + t[c])
						u:FireServer(e, w)
						_tkw(0.2)
					end
				end
			end)
			_tkw(0.35)
			c.safeTeleport(j)
			print("🧂 Salt placed in coolest room (" .. (e.Name .. ")!"))
			c.showNotification("Place Salt", "Salt placed in " .. (e.Name .. "!"), "success")
			return _T
		end
		c.isPhotoInJournal = function(c)
			local e = o:FindFirstChild("PlayerGui") and o.PlayerGui:FindFirstChild("Journal")
			if not e then
				return _F
			end
			local f = nil
			for c, e in _ip(e:GetDescendants()) do
				if e.Name == "Footage" and (e:IsA("Frame") or e:IsA("GuiObject")) then
					f = e
					break
				end
			end
			if not f then
				return _F
			end
			for e, f in _ip(f:GetDescendants()) do
				if f:IsA("TextLabel") and (f.Text and (f.Text ~= "" and f.Visible)) then
					local e = f.Text:lower()
					if f.Name ~= "Title" and (f.Name ~= "Header" and f.Name ~= "Template") then
						local g = f.Parent
						local h = _F
						if g then
							local c = g:FindFirstChildWhichIsA("ImageLabel", _T)
								or (g.Parent and g.Parent:FindFirstChildWhichIsA("ImageLabel", _T))
							if c and (c.Visible and (c.Image and (c.Image ~= "" and c.Image ~= "rbxassetid://0"))) then
								h = _T
							end
							if not h then
								local c = g:FindFirstChild("Stars", _T)
									or (g.Parent and g.Parent:FindFirstChild("Stars", _T))
								if c then
									h = _T
								end
							end
						end
						if h then
							for c, g in _ip(c) do
								if _sfi(e, g:lower()) then
									print(
										"ℹ️ Verified photo in journal: '"
											.. (_ts(f.Text) .. ("' (Keyword: " .. (_ts(g) .. ")")))
									)
									return _T
								end
							end
						end
					end
				end
			end
			return _F
		end
		c.autoTakeAllPhotos = function()
			if not c.isPremiumActive() then
				c.showNotification("Premium Feature", "Unlock Premium in Configs tab to use Auto Photos!", "warning")
				return _F
			end
			if not h.Map then
				c.showNotification("Auto Photos", "Cannot take photos in the lobby!", "warning")
				return _F
			end
			local e = o.Character or workspace:FindFirstChild(o.Name)
			if not e then
				c.showNotification("Auto Photos", "Character not ready.", "warning")
				return _F
			end
			local f = e:FindFirstChildWhichIsA("Humanoid")
			local g = e:FindFirstChild("HumanoidRootPart")
			local i = g and g.CFrame
			local j = e:FindFirstChild("Photo Camera") or e:FindFirstChild("Camera")
			if not j and o:FindFirstChild("Backpack") then
				j = o.Backpack:FindFirstChild("Photo Camera") or o.Backpack:FindFirstChild("Camera")
				if j and f then
					f:EquipTool(j)
					_tkw(0.25)
				end
			end
			j = e:FindFirstChild("Photo Camera")
				or e:FindFirstChild("Camera")
				or (
					o:FindFirstChild("Backpack")
					and (o.Backpack:FindFirstChild("Photo Camera") or o.Backpack:FindFirstChild("Camera"))
				)
			if not j then
				c.showNotification("Auto Photos", "Photo Camera not found in inventory!", "warning")
				return _F
			end
			local k = (game:GetService("ReplicatedStorage")):FindFirstChild("PhotoCameraService")
			local l = k and (k:FindFirstChild("Events") and k.Events:FindFirstChild("TakePhoto"))
			if not l or not l:IsA("RemoteFunction") then
				print("❌ PhotoCameraService TakePhoto Remote not found!")
				c.showNotification("Auto Photos", "PhotoCameraService Remote not found.", "warning")
				return _F
			end
			local m = {}
			local n = {}
			local function p(c)
				if not c or not c.Parent then
					return _F
				end
				if e and c:IsDescendantOf(e) then
					return _F
				end
				if o:FindFirstChild("Backpack") and c:IsDescendantOf(o.Backpack) then
					return _F
				end
				local f = h.Map and h.Map:FindFirstChild("CursedSpawns")
				if f then
					if c:IsDescendantOf(f) or c == f then
						return _F
					end
				end
				return _T
			end
			local function q(c)
				if workspace:FindFirstChild(c) then
					return workspace[c]
				end
				if h.Map and h.Map:FindFirstChild(c) then
					return h.Map[c]
				end
				local e = h.Map and h.Map:FindFirstChild("Items")
				if e then
					local a = e:FindFirstChild(c)
					if a then
						return a
					end
				end
				return nil
			end
			local r = {
				Names = { "BooBooDoll", "BooBoo Doll", "Boo-Boo Doll", "VoodooDoll", "Voodoo Doll" },
				Keywords = { "boo-boo", "booboo", "voodoo", "doll" },
				Label = "Boo-Boo Doll",
			}
			if not c.isPhotoInJournal(r.Keywords) then
				for c, e in _ip(r.Names) do
					local f = q(e)
					if f and (p(f) and not n[f]) then
						n[f] = _T
						_tin(m, { Object = f, Name = r.Label, Keywords = r.Keywords })
						break
					end
				end
			else
				print("ℹ️ Journal already contains photo for: Boo-Boo Doll - Skipping!")
			end
			local s = c.isPhotoInJournal({ "cursed object", "cursed item", "cursed" })
			if not s then
				local c = {
					{ Names = { "MusicBox", "Music Box" }, Label = "Cursed Object (Music Box)" },
					{ Names = { "SummoningCircle", "Summoning Circle" }, Label = "Cursed Object (Summoning Circle)" },
					{
						Names = { "SpiritBoard", "Spirit Board", "OuijaBoard", "Ouija Board" },
						Label = "Cursed Object (Spirit Board)",
					},
					{ Names = { "TarotCards", "Tarot Cards" }, Label = "Cursed Object (Tarot Cards)" },
					{ Names = { "HauntedMirror", "Haunted Mirror" }, Label = "Cursed Object (Haunted Mirror)" },
				}
				for c, e in _ip(c) do
					local f = _F
					for c, g in _ip(e.Names) do
						local h = q(g)
						if h and (p(h) and not n[h]) then
							n[h] = _T
							_tin(
								m,
								{ Object = h, Name = e.Label, Keywords = { "cursed object", "cursed item", "cursed" } }
							)
							f = _T
							break
						end
					end
					if f then
						break
					end
				end
			else
				print("ℹ️ Journal already contains photo for: Cursed Object - Skipping all other cursed items!")
			end
			local t = { "written in book", "written", "ghost writing", "writing", "book" }
			if not c.isPhotoInJournal(t) then
				local c = h.Map and h.Map:FindFirstChild("Items")
				local e = c and c:FindFirstChild("Ghost Writing Book")
				if not e then
					e = workspace:FindFirstChild("Ghost Writing Book")
						or (h.Map and h.Map:FindFirstChild("Ghost Writing Book"))
				end
				if e and p(e) then
					local c = e:FindFirstChild("Written")
						or e:FindFirstChild("HasWritten")
						or e:FindFirstChild("IsWritten")
					local f = _F
					if c then
						if c:IsA("ValueBase") then
							if c.Value == _T or c.Value == 1 or (_ts(c.Value)):lower() == "true" then
								f = _T
							end
						else
							f = _T
						end
					end
					if f then
						_tin(m, { Object = e, Name = "Ghost Writing Book (Written)", Keywords = t })
					else
						print("ℹ️ Ghost Writing Book found, but not written yet. Skipping photo.")
					end
				end
			else
				print("ℹ️ Journal already contains photo for Ghost Writing - Skipping!")
			end
			if not c.isPhotoInJournal({ "disturbed salt", "stepped salt" }) then
				local c = workspace:FindFirstChild("SaltStepped")
					or (h.Map and h.Map:FindFirstChild("SaltStepped"))
					or workspace:FindFirstChild("SteppedSalt")
					or (h.Map and h.Map:FindFirstChild("SteppedSalt"))
				if not c then
					for e, f in _ip(workspace:GetDescendants()) do
						if p(f) then
							local e = f.Name:lower()
							if (_sfi(e, "salt") and _sfi(e, "step")) or e == "saltstepped" or e == "steppedsalt" then
								local e = _F
								local g = f:FindFirstChild("Stepped")
									or f:FindFirstChild("SaltStepped")
									or f:FindFirstChild("SteppedSalt")
								if
									g
									and (
										g:IsA("ValueBase")
										and (g.Value == _T or g.Value == 1 or (_ts(g.Value)):lower() == "true")
									)
								then
									e = _T
								elseif
									f:IsA("ValueBase") and (
										f.Value == _T
										or f.Value == 1
										or (_ts(f.Value)):lower() == "true"
									)
								then
									e = _T
								elseif f:IsA("Model") or f:IsA("BasePart") then
									e = _T
								end
								if e then
									local e = f
									if e:IsA("ValueBase") and e.Parent then
										e = e.Parent
									end
									c = e
									break
								end
							end
						end
					end
				end
				if c and p(c) then
					_tin(m, { Object = c, Name = "Disturbed Salt", Keywords = { "disturbed salt", "stepped salt" } })
				end
			else
				print("ℹ️ Journal already contains photo for Disturbed Salt - Skipping!")
			end
			if not c.isPhotoInJournal({ "dirty water", "dirtywater" }) then
				local c = (h.Map and h.Map:FindFirstChild("Water")) or workspace:FindFirstChild("Water")
				if c and p(c) then
					local e = c:FindFirstChildWhichIsA("ProximityPrompt", _T)
					if e then
						_tin(m, { Object = c, Name = "Dirty Water", Keywords = { "dirty water", "dirtywater" } })
					else
						print("ℹ️ Water found, but no ProximityPrompt (not dirty yet). Skipping photo.")
					end
				end
			else
				print("ℹ️ Journal already contains photo for Dirty Water - Skipping!")
			end
			local u = workspace:FindFirstChild("Ghost")
			if u and p(u) then
				if not c.isPhotoInJournal({ "ghost" }) then
					_tin(m, { Object = u, Name = "Ghost", Keywords = { "ghost" } })
				end
			end
			if #m == 0 then
				print("ℹ️ No new photo targets needed (all already in Journal or unavailable)!")
				c.showNotification("Auto Photos", "No new photo targets needed (all captured).", "info")
				return _F
			end
			print("📸 Found " .. (_ts(#m) .. " photo target(s) to capture! Starting photo sequence..."))
			c.showNotification("Auto Photos", "Capturing " .. (#m .. " photo target(s)..."), "info")
			local v = 0
			for e, f in _ip(m) do
				local h = f.Object
				local j = c.getTargetBasePart(h)
				if j then
					local h = j.Position
					if g and i then
						c.safeTeleport(_cf(h + _vn(0, 2.5, 2)))
						_tkw(0.35)
					end
					local k = c.getCameraCFrameForTarget(j)
					_pc(function()
						l:InvokeServer(o, k)
					end)
					local n = _F
					local p = tick()
					while tick() - p < 2.2 do
						_tkw(0.2)
						if f.Keywords and c.isPhotoInJournal(f.Keywords) then
							n = _T
							v += 1
							print(
								"📸 [" .. (e .. ("/" .. (#m .. ("] Photo VERIFIED in Journal for: " .. _ts(f.Name)))))
							)
							break
						end
					end
					if not n then
						print("⚠️ Photo attempt completed for: " .. _ts(f.Name))
					end
					_tkw(0.2)
					if g and i then
						c.safeTeleport(i)
						_tkw(0.2)
					end
					_tkw(0.3)
				end
			end
			c.showNotification(
				"Auto Photos",
				"Photo sequence finished (" .. (v .. ("/" .. (#m .. " verified)!"))),
				"success"
			)
			return _T
		end
		c.removeBlockedFromHidingSpots = function()
			if not h.Map then
				c.showNotification("Hiding Spots", "Cannot unblock hiding spots in the lobby!", "warning")
				return _F
			end
			local e = h.Map and h.Map:FindFirstChild("HidingSpots")
			if not e then
				c.showNotification("Hiding Spots", "No HidingSpots folder found on map.", "warning")
				return _F
			end
			local f = 0
			for c, e in _pr(e:GetChildren()) do
				local g = e:FindFirstChild("Blocked")
				if g then
					g:Destroy()
					f += 1
				end
			end
			c.showNotification("Hiding Spots", "Unblocked " .. (f .. " hiding spot(s)!"), "success")
			return _T
		end
		c.removeUnkillablePlatform = function()
			if m.UnkillablePlatformFollowConnection then
				_pc(function()
					m.UnkillablePlatformFollowConnection:Disconnect()
				end)
				m.UnkillablePlatformFollowConnection = nil
			end
			if m.UnkillablePlatform then
				_pc(function()
					m.UnkillablePlatform:Destroy()
				end)
				m.UnkillablePlatform = nil
			end
			m.PlayerIsLifted = _F
			m.FixedGroundY = nil
			m.FixedPlatformY = nil
		end
		c.getGhostDistance2D = function()
			local e = o.Character or workspace:FindFirstChild(o.Name)
			if not e then
				return nil
			end
			local f = e:FindFirstChild("HumanoidRootPart")
			if not f then
				return nil
			end
			local g = (c.findGhostModel and c.findGhostModel()) or workspace:FindFirstChild("Ghost")
			if not g or not g.Parent then
				return nil
			end
			local h = g:FindFirstChild("HumanoidRootPart")
				or g.PrimaryPart
				or g:FindFirstChildWhichIsA("BasePart", _T)
				or m.LastGhostPart
			if not h then
				return nil
			end
			local i = h.Position - f.Position
			return (_vn(i.X, 0, i.Z)).Magnitude
		end
		c.updateUnkillablePlatform = function()
			if not m.UnkillablePlatformEnabled then
				return
			end
			if not c.isInMatch() then
				return
			end
			if c.isLocalPlayerDead and c.isLocalPlayerDead() then
				c.forceDropUnkillablePlatform()
				return
			end
			local f = o.Character or workspace:FindFirstChild(o.Name)
			if not f then
				return
			end
			local g = f:FindFirstChild("HumanoidRootPart")
			if not g then
				return
			end
			local h = f:FindFirstChildOfClass("Humanoid")
			if h and h.Health <= 0 then
				c.forceDropUnkillablePlatform()
				return
			end
			local i = _F
			_pc(function()
				if c.getCurrentGhostHuntState then
					i = c.getCurrentGhostHuntState() == _T
				end
			end)
			if not i then
				local e = (c.findGhostModel and c.findGhostModel()) or workspace:FindFirstChild("Ghost")
				if e then
					for c, f in _ip({ "Hunting", "IsHunting", "InHunt", "IsInHunt" }) do
						local g = e:FindFirstChild(f)
						if g and g:IsA("ValueBase") then
							i = (g.Value == _T or _tn(g.Value) == 1 or (_ts(g.Value)):lower() == "true")
							break
						end
						local h = e:GetAttribute(f)
						if h ~= nil then
							i = (h == _T or h == 1 or (_ts(h)):lower() == "true")
							break
						end
					end
				end
			end
			local j = c.getGhostDistance2D()
			local k = _tn(m.UnkillablePlatformDistance) or ((e and e.ghostNearDistance2D) or 10)
			local l = _F
			if m.UnkillableManualActive then
				l = _T
			elseif i then
				if m.PlayerIsLifted then
					if j == nil or j <= k + 5 then
						l = _T
					end
				elseif j and j <= k then
					l = _T
				end
			end
			if l then
				if not m.PlayerIsLifted then
					m.FixedGroundY = g.Position.Y - 3
					local c = _tn(m.UnkillablePlatformHeight) or 6
					m.FixedPlatformY = m.FixedGroundY + c
					m.PlayerIsLifted = _T
				end
				if not m.UnkillablePlatform or not m.UnkillablePlatform.Parent then
					local c = _iw("Part")
					c.Name = "BlairUnkillablePlatform"
					local e = _tn(m.UnkillablePlatformSize) or 12
					c.Size = _vn(e, 1, e)
					c.Anchored = _T
					c.CanCollide = _T
					c.CanTouch = _F
					c.CanQuery = _F
					c.Transparency = 0.35
					c.Material = Enum.Material.SmoothPlastic
					c.Color = _cr(0, 255, 150)
					c.Parent = workspace
					m.UnkillablePlatform = c
				end
				local c = m.FixedPlatformY or (g.Position.Y - 3)
				local e = (c + 0.5) + 3
				_pc(function()
					m.UnkillablePlatform.CFrame = _cf(g.Position.X, c, g.Position.Z)
					g.CFrame = _cf(g.Position.X, e, g.Position.Z)
					g.AssemblyLinearVelocity = _vn(g.AssemblyLinearVelocity.X, 0, g.AssemblyLinearVelocity.Z)
					g.AssemblyAngularVelocity = _V3.zero
				end)
			else
				if m.PlayerIsLifted or m.UnkillablePlatform then
					if m.PlayerIsLifted and m.FixedGroundY then
						_pc(function()
							g.CFrame = _cf(g.Position.X, m.FixedGroundY + 3, g.Position.Z)
							g.AssemblyLinearVelocity = _V3.zero
							g.AssemblyAngularVelocity = _V3.zero
						end)
					end
					m.PlayerIsLifted = _F
					m.FixedGroundY = nil
					m.FixedPlatformY = nil
					if m.UnkillablePlatform then
						_pc(function()
							m.UnkillablePlatform:Destroy()
						end)
						m.UnkillablePlatform = nil
					end
				end
			end
		end
		c.startUnkillableHeartbeat = function()
			if m.UnkillablePlatformFollowConnection then
				_pc(function()
					m.UnkillablePlatformFollowConnection:Disconnect()
				end)
				m.UnkillablePlatformFollowConnection = nil
			end
			m.UnkillablePlatformFollowConnection = f.RunService.Heartbeat:Connect(function()
				if not m.UnkillablePlatformEnabled then
					return
				end
				_pc(function()
					c.updateUnkillablePlatform()
				end)
			end)
			if _G.Blair_ActiveConnections then
				_tin(_G.Blair_ActiveConnections, m.UnkillablePlatformFollowConnection)
			end
		end
		c.toggleUnkillablePlatform = function(e)
			if e and not c.isInMatch() then
				c.showNotification("Unkillable", "Cannot use platform in the lobby!", "warning")
				return
			end
			m.UnkillablePlatformEnabled = e
			if not e then
				m.UnkillableManualActive = _F
				c.removeUnkillablePlatform()
				c.updateUnkillableFloatingButton()
				return
			end
			m.PlayerIsLifted = _F
			m.FixedGroundY = nil
			m.FixedPlatformY = nil
			if m.UnkillablePlatform then
				_pc(function()
					m.UnkillablePlatform:Destroy()
				end)
				m.UnkillablePlatform = nil
			end
			m.UnkillablePlatformEnabled = _T
			c.startUnkillableHeartbeat()
			c.updateUnkillableFloatingButton()
		end
		c.isLocalPlayerDead = function()
			local c, e = _pc(function()
				return o:GetAttribute("HasDied")
			end)
			if c and (e == _T or e == 1 or (_ts(e)):lower() == "true") then
				return _T
			end
			local f = o.Character
			local g = f and f:FindFirstChildOfClass("Humanoid")
			if g and g.Health <= 0 then
				return _T
			end
			return _F
		end
		c.forceDropUnkillablePlatform = function()
			m.UnkillableManualActive = _F
			m.PlayerIsLifted = _F
			m.FixedGroundY = nil
			m.FixedPlatformY = nil
			if m.UnkillablePlatform then
				_pc(function()
					m.UnkillablePlatform:Destroy()
				end)
				m.UnkillablePlatform = nil
			end
		end
		c.toggleUnkillableManual = function()
			if not m.UnkillablePlatformEnabled then
				c.showNotification("Unkillable", "Enable Unkillable (Platform) first.", "warning")
				return
			end
			if not c.isInMatch() then
				c.showNotification("Unkillable", "Cannot use platform in the lobby!", "warning")
				return
			end
			if c.isLocalPlayerDead and c.isLocalPlayerDead() then
				c.showNotification("Unkillable", "Cannot use platform while dead.", "warning")
				c.forceDropUnkillablePlatform()
				return
			end
			m.UnkillableManualActive = not m.UnkillableManualActive
			if not m.UnkillableManualActive then
				c.forceDropUnkillablePlatform()
			end
			if m.UnkillableFloatBtn then
				local c = m.UnkillableManualActive
				m.UnkillableFloatBtn.BackgroundColor3 = c and _cr(80, 200, 140) or _cr(22, 24, 32)
				m.UnkillableFloatBtn.Text = c and "🛡 ON" or "🛡 OFF"
				if m.UnkillableFloatStroke then
					m.UnkillableFloatStroke.Color = c and _cr(160, 255, 200) or _cr(70, 74, 88)
				end
			end
		end
		c.updateUnkillableFloatingButton = function()
			if m.UnkillableFloatGui then
				_pc(function()
					m.UnkillableFloatGui:Destroy()
				end)
				m.UnkillableFloatGui = nil
				m.UnkillableFloatBtn = nil
				m.UnkillableFloatStroke = nil
			end
			if not m.UnkillableFloatingButton then
				return
			end
			if not m.UnkillablePlatformEnabled then
				return
			end
			local e = _iw("ScreenGui")
			e.Name = "BlairUnkillableButton"
			e.ResetOnSpawn = _F
			e.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			e.DisplayOrder = 10050
			e.IgnoreGuiInset = _T
			e.Parent = g
			m.UnkillableFloatGui = e
			local h = _iw("TextButton")
			h.Name = "ForcePlatform"
			h.Size = _un(0, 68, 0, 68)
			h.Position = _un(1, -88, 0.62, 0)
			h.AnchorPoint = _v2(0, 0.5)
			h.BackgroundColor3 = m.UnkillableManualActive and _cr(80, 200, 140) or _cr(22, 24, 32)
			h.BackgroundTransparency = 0.15
			h.TextColor3 = _cr(235, 238, 245)
			h.Font = Enum.Font.Ubuntu
			h.TextSize = 14
			h.Text = m.UnkillableManualActive and "🛡 ON" or "🛡 OFF"
			h.AutoButtonColor = _T
			h.Parent = e;
			(_iw("UICorner", h)).CornerRadius = UDim.new(1, 0)
			local i = _iw("UIStroke", h)
			i.Thickness = 1.2
			i.Transparency = 0.2
			i.Color = m.UnkillableManualActive and _cr(160, 255, 200) or _cr(70, 74, 88)
			m.UnkillableFloatBtn = h
			m.UnkillableFloatStroke = i
			local j, k, l, n = _F, _F, nil, nil
			h.InputBegan:Connect(function(c)
				if
					c.UserInputType == Enum.UserInputType.MouseButton1
					or c.UserInputType == Enum.UserInputType.Touch
				then
					k = _T
					j = _F
					l = c.Position
					n = h.Position
				end
			end)
			h.InputEnded:Connect(function(e)
				if
					e.UserInputType == Enum.UserInputType.MouseButton1
					or e.UserInputType == Enum.UserInputType.Touch
				then
					k = _F
					if not j then
						c.toggleUnkillableManual()
					end
				end
			end)
			f.UserInputService.InputChanged:Connect(function(c)
				if
					k
					and (
						c.UserInputType == Enum.UserInputType.MouseMovement
						or c.UserInputType == Enum.UserInputType.Touch
					)
				then
					local e = c.Position - l
					if _ma(e.X) > 8 or _ma(e.Y) > 8 then
						j = _T
					end
					if j then
						h.Position = _un(n.X.Scale, n.X.Offset + e.X, n.Y.Scale, n.Y.Offset + e.Y)
					end
				end
			end)
		end
		c.removeAllMapDoors = function()
			if not h.Map then
				c.showNotification("Remove Doors", "Cannot remove doors in the lobby!", "warning")
				return _F
			end
			local e = workspace:FindFirstChild("Map")
			local f = e and e:FindFirstChild("Doors")
			if not f then
				c.showNotification("Remove Doors", "Doors folder not found on map.", "warning")
				return _F
			end
			local g = 0
			for c, e in _ip(f:GetChildren()) do
				_pc(function()
					e:Destroy()
					g += 1
				end)
			end
			c.showNotification("Remove Doors", "Removed " .. (g .. " map door(s)!"), "success")
			return _T
		end
		c.toggleFullbright = function(c)
			if c then
				if not m.FullbrightEnabled then
					m.OriginalBrightness = f.Lighting.Brightness
					m.OriginalGlobalShadows = f.Lighting.GlobalShadows
					m.OriginalAmbient = f.Lighting.Ambient
					m.OriginalOutdoorAmbient = f.Lighting.OutdoorAmbient
					m.FullbrightEnabled = _T
				end
				f.Lighting.Brightness = 20
				f.Lighting.GlobalShadows = _F
				f.Lighting.Ambient = _cr(255, 255, 255)
				f.Lighting.OutdoorAmbient = _cr(255, 255, 255)
			else
				if m.OriginalBrightness ~= nil then
					f.Lighting.Brightness = m.OriginalBrightness
				end
				if m.OriginalGlobalShadows ~= nil then
					f.Lighting.GlobalShadows = m.OriginalGlobalShadows
				end
				if m.OriginalAmbient ~= nil then
					f.Lighting.Ambient = m.OriginalAmbient
				end
				if m.OriginalOutdoorAmbient ~= nil then
					f.Lighting.OutdoorAmbient = m.OriginalOutdoorAmbient
				end
				m.FullbrightEnabled = _F
			end
		end
		m.spiritBoxQuestions = { "ButtonA", "ButtonB", "ButtonC" }
		c.setAntiWobbling = function(e)
			e = e == _T
			m.AntiWobblingEnabled = e
			print("[Blair] SmoothCam", e)
			if m._AWConn then
				_pc(function()
					m._AWConn:Disconnect()
				end)
				m._AWConn = nil
			end
			if m._AWCharConn then
				_pc(function()
					m._AWCharConn:Disconnect()
				end)
				m._AWCharConn = nil
			end
			if m._AWExplConn then
				_pc(function()
					m._AWExplConn:Disconnect()
				end)
				m._AWExplConn = nil
			end
			if m._AWBanner and m._AWBanner.Parent then
				_pc(function()
					m._AWBanner:Destroy()
				end)
				m._AWBanner = nil
			end
			if m._AWPart and m._AWPart.Parent then
				_pc(function()
					m._AWPart:Destroy()
				end)
			end
			m._AWPart = nil
			if m._AWOurCam and m._AWOurCam.Parent then
				_pc(function()
					m._AWOurCam:Destroy()
				end)
			end
			m._AWOurCam = nil
			if m._AWDisabledScripts then
				for c, e in _ip(m._AWDisabledScripts) do
					_pc(function()
						if e and e.Parent then
							e.Disabled = _F
						end
					end)
				end
				m._AWDisabledScripts = nil
			end
			if not e then
				m._SmoothCamCF = nil
				m._SmoothTrauma = 0
				return
			end
			local g = workspace.CurrentCamera
			local h = _tn(m.CustomCamSensitivity) and (5 + (m.CustomCamSensitivity or 0.35) * 20) or 15
			local i = _tn(m.SmoothCamSpeed) or 15
			local j = _tn(m.SmoothCamFovSpeed) or 10
			local k = _tn(m.SmoothCamFov) or 70
			local l = 5
			local n = 0
			local p = g and g.CFrame or _cf()
			m._SmoothCamCF = p
			m._SmoothTrauma = 0
			local function q(c)
				n = _mc(n + c, 0, 2)
				m._SmoothTrauma = n
			end
			local function r(c)
				if not c then
					return
				end
				local e = c:FindFirstChildOfClass("Humanoid") or c:WaitForChild("Humanoid", 5)
				if not e then
					return
				end
				e.HealthChanged:Connect(function(c)
					if not m.AntiWobblingEnabled then
						return
					end
					if c < e.MaxHealth then
						q(0.6)
					end
				end)
				e.StateChanged:Connect(function(c, e)
					if not m.AntiWobblingEnabled then
						return
					end
					if e == Enum.HumanoidStateType.Landed then
						q(0.8)
					end
				end)
			end
			if o.Character then
				r(o.Character)
			end
			m._AWCharConn = o.CharacterAdded:Connect(function(c)
				if m.AntiWobblingEnabled then
					r(c)
				end
			end)
			m._AWExplConn = workspace.ChildAdded:Connect(function(c)
				if not m.AntiWobblingEnabled then
					return
				end
				if c:IsA("Explosion") then
					local e = workspace.CurrentCamera
					if e and ((c.Position - e.CFrame.Position)).Magnitude < 40 then
						q(1.2)
					end
				end
			end)
			m._AWConn = f.RunService.RenderStepped:Connect(function(c)
				if not m.AntiWobblingEnabled or m.Unloaded then
					return
				end
				local e = workspace.CurrentCamera
				if not e then
					return
				end
				local f = _tn(m.SmoothCamSpeed) or i
				local g = _mc(f * c, 0, 1)
				local h = e.CFrame
				local o = h.Position
				local q = p.Position
				local r = q.Y + (o.Y - q.Y) * g
				local s = _vn(o.X, r, o.Z)
				local t = (p - p.Position)
				local u = (h - h.Position)
				local v = t:Lerp(u, g)
				p = _cf(s) * v
				if n > 0.01 then
					local e = n * 0.35
					local f = _vn(((math.random() - 0.5) * 2) * e, ((math.random() - 0.5) * 2) * e, 0)
					p = p * _cf(f)
					n = _mx(n - l * c, 0)
					m._SmoothTrauma = n
				end
				local w = _tn(m.SmoothCamFov) or k
				local x = _tn(m.SmoothCamFovSpeed) or j
				e.FieldOfView = e.FieldOfView + (w - e.FieldOfView) * _mc(x * c, 0, 1)
				e.CFrame = p
				m._SmoothCamCF = p
			end)
			print("[Blair] Smooth Camera ON")
			_pc(function()
				if c.showNotification then
					c.showNotification("Smooth Camera", "ON", "success")
				end
			end)
		end
		c.findSpiritBoxObject = function()
			local c = o:FindFirstChild("Backpack")
			local e = o.Character or workspace:FindFirstChild(o.Name)
			local function f(c)
				if not c then
					return nil
				end
				for c, e in _ip(c:GetChildren()) do
					local f = (e.Name:lower()):gsub("%s+", "")
					if f == "spiritbox" then
						return e
					end
				end
				for c, e in _ip(c:GetDescendants()) do
					local f = (e.Name:lower()):gsub("%s+", "")
					if f == "spiritbox" then
						return e
					end
				end
				return nil
			end
			return f(e) or f(c)
		end
		c.findEquippedSpiritBox = function()
			local c = o.Character or workspace:FindFirstChild(o.Name)
			if not c then
				return nil
			end
			for e, f in _ip(c:GetDescendants()) do
				local g = (f.Name:lower()):gsub("%s+", "")
				if g == "spiritbox" and (f:IsA("Tool") or f.Parent == c) then
					return f
				end
			end
			return nil
		end
		c.getSpiritBoxRemote = function()
			local e = c.findSpiritBoxObject()
			if not e then
				return nil, nil
			end
			local f = e:FindFirstChild("AskQuestion", _T)
			if f and (f:IsA("RemoteEvent") or f:IsA("RemoteFunction")) then
				return f, e
			end
			for c, f in _ip(e:GetDescendants()) do
				if f.Name:lower() == "askquestion" and (f:IsA("RemoteEvent") or f:IsA("RemoteFunction")) then
					return f, e
				end
			end
			return nil, e
		end
		c.askSpiritBoxQuestion = function(c, e)
			if not c or not c.Parent then
				return _F
			end
			local f = _F
			if c:IsA("RemoteEvent") then
				f = _pc(function()
					c:FireServer(e)
				end)
			elseif c:IsA("RemoteFunction") then
				f = _pc(function()
					c:InvokeServer(e)
				end)
			end
			return f
		end
		e.GhostMaxHuntSanity = { Demon = 90, ZoZo = 80, Banshee = 100, Vuult = 100 }
		c.getGhostMaxHuntSanity = function(c)
			local g = e.GhostMaxHuntSanity[c]
			if g then
				return g
			end
			if c == "Harrow" then
				return 50 + (10 * _mx(1, #f.Players:GetPlayers()))
			end
			return 50
		end
		c.getHuntSanityWeight = function(f)
			local g = n.Stats.MaxHuntStartSanity
			if not g then
				return 1
			end
			if g <= 50 + e.SMART_SANITY_TOLERANCE then
				return 1
			end
			if f == "ZoZo" then
				if g >= 60 then
					return 2.2
				end
				return 1
			end
			if f == "Demon" then
				if g >= 70 then
					return 2.4
				end
				if g >= 55 then
					return 1.7
				end
			elseif f == "Mare" then
				if g >= 70 then
					return 0.15
				end
				if g >= 55 then
					return 0.4
				end
			end
			if g > c.getGhostMaxHuntSanity(f) then
				return e.SMART_EARLY_HUNT_PENALTY
			end
			return 1
		end
		c.getVuultageWeight = function(c)
			if c ~= "Vuult" then
				return 1
			end
			if (n.Stats.HouseOccupiedSeconds or 0) < 5 then
				return 1
			end
			if not n.Stats.GhostRoomName or (n.Stats.GhostRoomConfidence or 0) < 0.35 then
				return 1
			end
			local e = n.Stats.GhostRoomItemCount or 0
			if e <= 2 then
				return 1
			end
			return 1 + _mn(0.45, (e - 344689138 % 3916922) * 0.07)
		end
		e.SpeedDetection = {
			NormalSpeedGhosts = {
				Banshee = _T,
				Faejkur = _T,
				Jiangshi = _T,
				Krasue = _T,
				Lament = _T,
				Nook = _T,
				Phantom = _T,
				Poltergeist = _T,
				Shade = _T,
				Spirit = _T,
				Wraith = _T,
				Yama = _T,
				Yurei = _T,
				ZoZo = _T,
			},
			DoesNotSpeedUpOnSight = { Lament = _T, Yurei = _T },
			VariableSpeedGhosts = { Demon = _T, Harrow = _T, Revenant = _T, Krasue = _T, Oni = _T, Strigoi = _T, Vuult = _T, Mare = _T },
			AboveNormalSamples = 0,
			BelowNormalSamples = 0,
			MaxObserved = 0,
			MinObserved = math.huge,
			ZoZoSpikeCount = 0,
			ZoZoLastSpike = 0,
			SpeedChangeSamples = 0,
			LastSpeed = nil,
			LastSampleTime = 0,
			CurrentPattern = "Waiting",
		}
		c.isPointInsideBox = function(c, e, f)
			local g = e:PointToObjectSpace(c)
			local h = f / 2
			return _ma(g.X) <= h.X and (_ma(g.Y) <= h.Y and _ma(g.Z) <= h.Z)
		end
		c.getPlayerZoneName = function(c)
			if not c then
				return "Outside"
			end
			local e = c:FindFirstChild("Zone")
			if e and e:IsA("ValueBase") then
				return _ts(e.Value)
			end
			local f, g = _pc(function()
				return c.Zone
			end)
			if f and g ~= nil then
				if _tf(g) == "Instance" and g:IsA("ValueBase") then
					return _ts(g.Value)
				end
				return _ts(g)
			end
			return "Outside"
		end
		c.isPlayerInsideHouse = function(e)
			local f = _slw(c.getPlayerZoneName(e))
			if f == "" then
				return _F
			end
			if _sfi(f, "outside", 1, _T) then
				return _F
			end
			if _sfi(f, "van", 1, _T) then
				return _F
			end
			if _sfi(f, "truck", 1, _T) then
				return _F
			end
			if _sfi(f, "lobby", 1, _T) then
				return _F
			end
			if _sfi(f, "waiting", 1, _T) then
				return _F
			end
			if _sfi(f, "menu", 1, _T) then
				return _F
			end
			if _sfi(f, "spawn", 1, _T) then
				return _F
			end
			return _T
		end
		c.isAnyPlayerInsideHouse = function()
			for e, f in _ip(f.Players:GetPlayers()) do
				if c.isPlayerInsideHouse(f) then
					return _T
				end
			end
			return _F
		end
		c.pruneHouseOccupancySamples = function()
			local c = tick() - e.SMART_ACTIVITY_WINDOW
			while #n.Stats.HouseOccupancySamples > 0 and n.Stats.HouseOccupancySamples[1].Time < c do
				_trm(n.Stats.HouseOccupancySamples, 1)
			end
		end
		c.updateHouseOccupancy = function()
			local f = tick()
			local g = n.Stats.LastOccupancyUpdate or f
			local h = f - g
			if h <= 0 then
				return
			end
			h = _mn(h, 1)
			if f - g >= e.SMART_OCCUPANCY_SAMPLE_INTERVAL or h >= e.SMART_OCCUPANCY_SAMPLE_INTERVAL then
				local e = c.isAnyPlayerInsideHouse()
				n.Stats.HouseCurrentlyOccupied = e
				if e then
					n.Stats.HouseOccupiedSeconds += h
				end
				_tin(n.Stats.HouseOccupancySamples, { Time = f, Duration = h, Occupied = e })
				n.Stats.LastOccupancyUpdate = f
				c.pruneHouseOccupancySamples()
				local g = 0
				for c, e in _ip(n.Stats.HouseOccupancySamples) do
					if e.Occupied then
						g += e.Duration
					end
				end
				n.Stats.RecentHouseOccupiedSeconds = g
			end
		end
		c.pruneSmartTimestamps = function()
			local c = tick()
			local f = c - e.SMART_ACTIVITY_WINDOW
			while #n.Stats.EMFTimestamps > 0 and n.Stats.EMFTimestamps[1] < f do
				_trm(n.Stats.EMFTimestamps, 1)
			end
		end
		c.getReplicatedValue = function(c)
			local e = f.ReplicatedStorage:FindFirstChild("Replicated Values")
				or f.ReplicatedStorage:FindFirstChild("ReplicatedValues")
			local g = e and e:FindFirstChild(c, _T)
			if not g then
				g = f.ReplicatedStorage:FindFirstChild(c, _T)
			end
			if g and g:IsA("ValueBase") then
				return g.Value
			end
			return nil
		end
		m.sanitySourceReported = _F
		c.getAverageSanity = function()
			for e, f in _ip({ "AverageSanity", "AvgSanity", "Sanity" }) do
				local g = _tn(c.getReplicatedValue(f))
				if g then
					if g <= 1 then
						g *= 100
					end
					if not m.sanitySourceReported then
						m.sanitySourceReported = _T
					end
					return g
				end
			end
			local e, g = 0, 0
			for c, f in _ip(f.Players:GetPlayers()) do
				local h = f:FindFirstChild("Sanity")
				if h and h:IsA("ValueBase") then
					local c = _tn(h.Value)
					if c then
						if c <= 1 then
							c *= 100
						end
						e += c
						g += 1
					end
				end
			end
			if g > 0 then
				if not m.sanitySourceReported then
					m.sanitySourceReported = _T
				end
				return e / g
			end
			return nil
		end
		c.updateReplicatedGhostStats = function()
			local e = _tn(c.getReplicatedValue("Activity"))
			local f = _tn(c.getReplicatedValue("HuntDuration"))
			if e then
				n.Stats.ReplicatedActivity = e
				if e <= 3 then
					if not n.Stats.LowActivityStart then
						n.Stats.LowActivityStart = tick()
					end
					n.Stats.LowActivityDuration = tick() - n.Stats.LowActivityStart
				else
					n.Stats.LowActivityStart = nil
					n.Stats.LowActivityDuration = 0
				end
			end
			local g = c.getAverageSanity()
			if g then
				n.Stats.CurrentSanity = g
				if not n.Stats.SanityFirstAt then
					n.Stats.SanityFirstValue = g
					n.Stats.SanityFirstAt = tick()
				end
			end
		end
		c.getCurrentGhostHuntState = function()
			local function c(c)
				return c == _T or c == 1 or (_ts(c)):lower() == "true"
			end
			local function e(e, f)
				if not e then
					return nil
				end
				local g = f and e:GetDescendants() or e:GetChildren()
				for e, f in _ip(g) do
					local g = _slw(f.Name or "")
					if g == "hunting" or g == "ishunting" or g == "inhunt" or g == "isinhunt" then
						if f:IsA("BoolValue") then
							return c(f.Value)
						end
						if f:IsA("NumberValue") then
							return f.Value ~= 0
						end
						if f:IsA("StringValue") then
							return c(f.Value)
						end
					end
				end
				for a, b in _ip({ "Hunting", "IsHunting", "InHunt", "IsInHunt" }) do
					local d = e:GetAttribute(b)
					if d ~= nil then
						return c(d)
					end
				end
				return nil
			end
			local g = workspace:FindFirstChild("Ghost") or (h.Map and h.Map:FindFirstChild("Ghost"))
			local i = e(g, _T)
			if i ~= nil then
				return i
			end
			local j = f.ReplicatedStorage:FindFirstChild("ReplicatedValues")
			local k = e(j, _F)
			if k ~= nil then
				return k
			end
			return _F
		end
		c.getCurrentGhostRoot = function()
			local c = workspace:FindFirstChild("Ghost")
			if not c then
				return nil
			end
			return c:FindFirstChild("HumanoidRootPart") or c.PrimaryPart or c:FindFirstChildWhichIsA("BasePart", _T)
		end
		c.getZoneByName = function(c)
			if not h.Zones then
				return nil
			end
			for e, f in _ip(h.Zones:GetChildren()) do
				if f.Name == c then
					return f
				end
			end
			return nil
		end
		c.getSafeBasePart = function(c)
			if not c then
				return nil
			end
			if c:IsA("BasePart") then
				return c
			end
			if c:IsA("Model") then
				return c.PrimaryPart or c:FindFirstChildWhichIsA("BasePart", _T)
			end
			return c:FindFirstChildWhichIsA("BasePart", _T)
		end
		c.getZoneAtPosition = function(e)
			if not h.Zones then
				return nil
			end
			for f, g in _ip(h.Zones:GetChildren()) do
				local h = c.getSafeBasePart(g)
				if h and c.isPointInsideBox(e, h.CFrame, h.Size) then
					return g
				end
			end
			return nil
		end
		c.getGhostOrbZone = function()
			if not h.Orbs then
				return nil
			end
			for e, f in _ip(h.Orbs:GetDescendants()) do
				if f.Name:lower() == "orbpart" then
					local e = c.getSafeBasePart(f)
					if e then
						local f = c.getZoneAtPosition(e.Position)
						if f and f.Name:lower() ~= "outside" then
							return f
						end
					end
				end
			end
			return nil
		end
		c.getGhostRoomName = function()
			local e = tick()
			local f = c.getCurrentGhostRoot()
			local g = nil
			if f then
				g = c.getZoneAtPosition(f.Position)
				if g and g.Name:lower() == "outside" then
					g = nil
				end
			end
			local h = c.getGhostOrbZone()
			if h then
				n.Stats.GhostOrbRoom = h.Name
				n.Stats.GhostOrbSeenAt = e
			end
			local i = nil
			if g then
				i = g.Name
			elseif h then
				i = h.Name
			else
				local e = c.getColdestInsideZone()
				i = e and e.Name or nil
			end
			if not i then
				return n.Stats.GhostRoomName
			end
			if i ~= n.Stats.GhostRoomCandidate then
				n.Stats.GhostRoomCandidate = i
				n.Stats.GhostRoomCandidateSince = e
				n.Stats.GhostRoomConfidence = 0
			else
				n.Stats.GhostRoomConfidence = _mc((e - (n.Stats.GhostRoomCandidateSince or e)) / 6, 0, 1)
			end
			local j = n.Stats.GhostRoomName
			if not j then
				return i
			end
			if i == j then
				return j
			end
			if (g and i == g.Name) or (h and i == h.Name) then
				if e - (n.Stats.GhostRoomCandidateSince or e) >= 6 then
					return i
				end
			elseif e - (n.Stats.GhostRoomCandidateSince or e) >= 10 then
				return i
			end
			return j
		end
		c.countItemsInZone = function(e)
			if not e or not h.Items then
				return 0
			end
			local f = c.getSafeBasePart(e)
			if not f then
				return 0
			end
			local g = 0
			for e, h in _ip(h.Items:GetChildren()) do
				local i = h:IsA("BasePart") and h or h:FindFirstChildWhichIsA("BasePart", _T)
				if i and c.isPointInsideBox(i.Position, f.CFrame, f.Size) then
					g += 1
				end
			end
			return g
		end
		c.isPlayerInGhostRoom = function()
			local e = o.Character
			local f = e and e:FindFirstChild("HumanoidRootPart")
			if not f then
				return _F
			end
			local g = c.getZoneAtPosition(f.Position)
			if not g or g.Name:lower() == "outside" then
				return _F
			end
			if n.Stats.GhostOrbRoom then
				return g.Name == n.Stats.GhostOrbRoom
			end
			if n.Stats.GhostRoomName then
				return g.Name == n.Stats.GhostRoomName
			end
			local h = m.ColdestZone
			return h ~= nil and g.Name == h.Name
		end
		c.askSpiritBoxOnce = function()
			if not h.Map then
				c.showNotification("Spirit Box", "Cannot use Spirit Box in the lobby!", "warning")
				return _F
			end
			local e, f = c.getSpiritBoxRemote()
			if not e then
				c.showNotification("Spirit Box", "Spirit Box not found in inventory!", "warning")
				return _F
			end
			local g = m.spiritBoxQuestions[m.SpiritBoxQuestionIndex]
			local i = c.askSpiritBoxQuestion(e, g)
			if i then
				c.showNotification("Spirit Box", 'Asked: "' .. (_ts(g) .. '"'), "info")
				m.SpiritBoxQuestionIndex += 1
				if m.SpiritBoxQuestionIndex > #m.spiritBoxQuestions then
					m.SpiritBoxQuestionIndex = 1
				end
				local e = _F
				_pc(function()
					e = c.isPlayerInGhostRoom()
				end)
				if e then
					m.SpiritBoxAsksInRoom += 1
					if c.UpdateGhostScores then
						c.UpdateGhostScores()
					end
				end
			else
				c.showNotification("Spirit Box", "Failed to send Spirit Box question.", "danger")
			end
			return i
		end
		c.getGhostMeasuredSpeed = function(c)
			if not c then
				return 0
			end
			local e = tick()
			local f = c.Position
			local g = 0
			if n.Stats.LastGhostPosition and n.Stats.LastGhostSampleTime then
				local c = e - n.Stats.LastGhostSampleTime
				if c > 0.001 and c < 2 then
					g = ((f - n.Stats.LastGhostPosition)).Magnitude / c
				end
			end
			n.Stats.LastGhostPosition = f
			n.Stats.LastGhostSampleTime = e
			local h = c.Parent and c.Parent:FindFirstChildWhichIsA("Humanoid")
			if h and type(h.WalkSpeed) == "number" then
				g = _mx(g, h.WalkSpeed)
			end
			return g
		end
		c.getActivityFromRecentEMF = function()
			c.updateHouseOccupancy()
			c.pruneSmartTimestamps()
			c.pruneHouseOccupancySamples()
			local f = tick()
			local g = _mx(1, n.Stats.HouseOccupiedSeconds)
			local h = _mx(1, n.Stats.RecentHouseOccupiedSeconds)
			local i = n.Stats.EMFCount / (g / 60)
			local j = #n.Stats.EMFTimestamps
			n.Stats.AvgEMFPerMinute = i
			local k
			if h >= e.SMART_RECENT_MIN_ACTIVE_SECONDS then
				local c = j / (h / 60)
				n.Stats.RecentEMFPerMinute = c
				k = (i * 0.65) + (c * 0.35)
			else
				n.Stats.RecentEMFPerMinute = 0
				k = i
			end
			local l
			if k <= 0.2 then
				l = 20
			elseif k <= 0.5 then
				l = 30
			elseif k <= 1 then
				l = 40
			elseif k <= 1.75 then
				l = 50
			elseif k <= 2.75 then
				l = 60
			elseif k <= 4 then
				l = 70
			elseif k <= 5.5 then
				l = 80
			elseif k <= 7.5 then
				l = 90
			else
				l = 95
			end
			n.Stats.ActivityConfidence = _mc((g - 892136421 % 8337723) / 240, 0, 1)
			n.Stats.CurrentActivity = l
			return l
		end
		c.ClearAutoExcludedEvidence = function()
			table.clear(n.AutoExcludedEvidence)
		end
		c.IsEvidenceConfirmed = function(c)
			return n.Evidence[c] == _T
		end
		c.SetAutoExcludedEvidence = function(e, f)
			if c.IsEvidenceConfirmed(e) then
				n.AutoExcludedEvidence[e] = nil
				return
			end
			if f then
				n.AutoExcludedEvidence[e] = _T
			else
				n.AutoExcludedEvidence[e] = nil
			end
		end
		c.UpdateAutomaticEvidenceElimination = function(f)
			local g = tick()
			if not m.AutoEvidenceEliminationEnabled then
				c.ClearAutoExcludedEvidence()
				m.FreezingAbove5Since = nil
				m.FreezingBelow5Since = nil
				m.FreezingObservedZone = nil
				m.FreezingPendingZone = nil
				m.FreezingPendingZoneSince = 0
				m.OrbEvidenceCheckStartedAt = nil
				m.SpiritBoxAsksInRoom = 0
				return
			end
			local h = c.isVanDoorOpen()
			if not c.IsEvidenceConfirmed("Ghost Orb") then
				if not h then
					c.SetAutoExcludedEvidence("Ghost Orb", _F)
				elseif m.Orb then
					c.SetAutoExcludedEvidence("Ghost Orb", _F)
				else
					c.SetAutoExcludedEvidence("Ghost Orb", _T)
				end
			end
			if not c.IsEvidenceConfirmed("Spirit Box") and not n.AutoExcludedEvidence["Spirit Box"] then
				if c.findEquippedSpiritBox() and (m.SpiritBoxAsksInRoom or 0) >= e.SMART_SPIRITBOX_NEGATIVE_ASKS then
					c.SetAutoExcludedEvidence("Spirit Box", _T)
				end
			end
			if not c.IsEvidenceConfirmed("Writing") then
				local e = c.isBookInCoolestRoom()
				if e then
					if not m.BookPlacedTime then
						m.BookPlacedTime = g
					end
					if g - m.BookPlacedTime >= 300 then
						c.SetAutoExcludedEvidence("Writing", _T)
					end
				else
					m.BookPlacedTime = nil
					c.SetAutoExcludedEvidence("Writing", _F)
				end
			else
				m.BookPlacedTime = nil
				c.SetAutoExcludedEvidence("Writing", _F)
			end
			if
				not c.IsEvidenceConfirmed("Ultraviolet")
				and (m.UVSaltWitnessAt and g - m.UVSaltWitnessAt >= e.SMART_UV_SALT_NEGATIVE_SECONDS)
			then
				c.SetAutoExcludedEvidence("Ultraviolet", _T)
			elseif c.IsEvidenceConfirmed("Ultraviolet") then
				c.SetAutoExcludedEvidence("Ultraviolet", _F)
			end
			if not c.IsEvidenceConfirmed("Freezing") then
				local h = type(f) == "number" and (f > -math.huge and f < math.huge)
				local i = e.SMART_FREEZING_FLOOR or 0.1
				local j = 0.12
				local k = e.SMART_FREEZING_TEST_SECONDS or 5
				local l = h and (_mf((f * 100) + 0.5) / 100) or nil
				if m.Freezing or (l and l < i) then
					m.FreezingNegativeSince = nil
					if n.AutoExcludedEvidence.Freezing then
						c.SetAutoExcludedEvidence("Freezing", _F)
					end
				elseif l and (l >= i and l <= j) then
					if not m.FreezingNegativeSince then
						m.FreezingNegativeSince = g
					end
					if g - m.FreezingNegativeSince >= k then
						if not n.AutoExcludedEvidence.Freezing then
							c.SetAutoExcludedEvidence("Freezing", _T)
							c.UpdateGhostScores()
							c.UpdateSmartGhostUI()
						end
					end
				else
					m.FreezingNegativeSince = nil
				end
			end
		end
		c.ghostHasEvidence = function(c, f)
			local g = e.Ghosts[c]
			if not g then
				return _F
			end
			for a, b in _ip(g) do
				if b == f then
					return _T
				end
			end
			return _F
		end
		m.AllEvidenceNames = { "EMF 5", "Freezing", "Ghost Orb", "Writing", "SLS Anomaly", "Spirit Box", "Ultraviolet" }
		c.GetExcludedEvidenceText = function()
			local e = {}
			for f, g in _ip(m.AllEvidenceNames) do
				if n.AutoExcludedEvidence[g] and not c.IsEvidenceConfirmed(g) then
					_tin(e, g)
				end
			end
			return #e > 0 and _tcc(e, ", ") or "None"
		end
		c.GetDeducedEvidenceText = function()
			local e = {}
			for c, f in _pr(n.Scores) do
				if type(f) == "number" and f > 0 then
					_tin(e, c)
				end
			end
			if #e <= 1 then
				return "—"
			end
			local f = {}
			for g, h in _ip(m.AllEvidenceNames) do
				if not c.IsEvidenceConfirmed(h) and not n.AutoExcludedEvidence[h] then
					local g = _T
					for e, f in _ip(e) do
						if not c.ghostHasEvidence(f, h) then
							g = _F
							break
						end
					end
					if g then
						_tin(f, h)
					end
				end
			end
			return #f > 0 and _tcc(f, ", ") or "None"
		end
		c.SyncSmartEvidenceFromState = function()
			if m.Emf5 then
				n.Evidence["EMF 5"] = _T
			end
			if m.Freezing then
				n.Evidence.Freezing = _T
			end
			if m.Orb then
				n.Evidence["Ghost Orb"] = _T
			end
			if m.Writing then
				n.Evidence.Writing = _T
			end
			if m.Sls then
				n.Evidence["SLS Anomaly"] = _T
			end
			if m.Box then
				n.Evidence["Spirit Box"] = _T
			end
			if m.Uv then
				n.Evidence.Ultraviolet = _T
			end
			for c, e in _pr(n.Evidence) do
				if e then
					n.AutoExcludedEvidence[c] = nil
				end
			end
		end
		c.AddEvidence = function(e)
			if not e or e == "" then
				return
			end
			n.Evidence[e] = _T
			c.UpdateGhostScores()
		end
		c.NormalizeProbabilities = function()
			local c = 0
			for e, f in _pr(n.Scores) do
				if type(f) == "number" and f > 0 then
					c += f
				end
			end
			if c <= 0 then
				for c, e in _pr(e.Ghosts) do
					n.Probabilities[c] = 0
				end
				return
			end
			for e, f in _pr(e.Ghosts) do
				local g = _tn(n.Scores[e]) or 0
				n.Probabilities[e] = g > 0 and ((g / c) * 100) or 0
			end
		end
		c.RemoveGhost = function(e)
			if n.Scores[e] ~= nil then
				n.Scores[e] = 0
				n.Probabilities[e] = 0
				c.NormalizeProbabilities()
			end
		end
		c.UpdateEMFActivity = function()
			local e = _mx(1, tick() - n.Stats.GameStart)
			c.pruneSmartTimestamps()
			n.Stats.AvgEMFPerMinute = n.Stats.EMFCount / (e / 60)
			c.getActivityFromRecentEMF()
		end
		n.IsBloodMoonActive = function()
			local e = c.getReplicatedValue("IsBloodMoon")
			if e == _T or (_ts(e)):lower() == "true" then
				return _T
			end
			local function g(c)
				if not c then
					return _F
				end
				for e, f in _ip({ "BloodMoon", "Blood Moon", "IsBloodMoon", "BloodMoonActive" }) do
					local g = c:FindFirstChild(f, _T)
					if g then
						if g:IsA("BoolValue") and g.Value then
							return _T
						end
						if g:IsA("ValueBase") then
							local c = (_ts(g.Value)):lower()
							if c == "true" or c == "1" or c == "bloodmoon" or c == "blood moon" then
								return _T
							end
						end
					end
				end
				return _F
			end
			return g(workspace) or g(f.ReplicatedStorage)
		end
		c.getActivityWeight = function(c, f)
			if (n.Stats.HouseOccupiedSeconds or 0) < e.SMART_RECENT_MIN_ACTIVE_SECONDS then
				return 1
			end
			local g = c
			local h = nil
			local i = nil
			if type(c) == "table" then
				g = c.activity
				h = _tn(c.activityMin)
				i = _tn(c.activityMax)
			end
			g = _tn(g) or 50
			local j
			if h and (i and i >= h) then
				if f >= h and f <= i then
					j = 1
				else
					local c = f < h and (h - f) or (f - i)
					j = _mx(0, 1 - (c / 100))
				end
			else
				local c = _ma(g - f)
				j = _mx(0, 1 - (c / 100))
			end
			local k = 0.62 + (j * 0.76)
			local l = n.Stats.ActivityConfidence or 0
			local m = n.IsBloodMoonActive() and 0.1 or (0.3 + (l * 0.55))
			local o = 1 + ((k - 1) * m)
			if (n.Stats.HouseOccupiedSeconds or 0) >= 90 and not n.IsBloodMoonActive() then
				local g = nil
				if type(c) == "table" then
					for a, b in _pr(e.GhostActivity) do
						if b == c then
							g = a
							break
						end
					end
				end
				if g == "Demon" or c == e.GhostActivity.Demon then
					if f >= 80 then
						o *= 1.22
					elseif f <= 60 then
						o *= 0.82
					end
				elseif g == "Mare" or c == e.GhostActivity.Mare then
					if f <= 68 and f >= 55 then
						o *= 1.15
					elseif f >= 85 then
						o *= 0.8
					end
				end
			end
			return o
		end
		c.updateSpeedDetection = function(c, f)
			if type(c) ~= "number" or c <= 0 then
				return
			end
			local g = tick()
			local h = e.SpeedDetection.LastSpeed
			e.SpeedDetection.LastSpeed = c
			e.SpeedDetection.LastSampleTime = g
			e.SpeedDetection.MaxObserved = _mx(e.SpeedDetection.MaxObserved, c)
			e.SpeedDetection.MinObserved = _mn(e.SpeedDetection.MinObserved, c)
			if h then
				local f = _ma(c - h)
				if f >= 0.75 then
					e.SpeedDetection.SpeedChangeSamples += 1
				end
			end
			if c >= 12.5 then
				if
					h == nil
					or h <= e.NORMAL_GHOST_SPEED + 1.25
					or (g - (e.SpeedDetection.ZoZoLastSpike or 0) <= 0.35)
				then
					if g - (e.SpeedDetection.ZoZoLastSpike or 0) > 0.35 then
						e.SpeedDetection.ZoZoSpikeCount += 1
					end
					e.SpeedDetection.ZoZoLastSpike = g
				end
			elseif
				e.SpeedDetection.ZoZoLastSpike > 0
				and (g - e.SpeedDetection.ZoZoLastSpike <= 0.75 and c <= e.NORMAL_GHOST_SPEED + 1.25)
			then
				e.SpeedDetection.ZoZoLastSpike = g
			end
			if c > e.NORMAL_GHOST_SPEED + e.SPEED_EPSILON then
				e.SpeedDetection.AboveNormalSamples += 1
			elseif c < e.NORMAL_GHOST_SPEED - e.SPEED_EPSILON then
				e.SpeedDetection.BelowNormalSamples += -1046528 + 1046529
			end
			local i = 0
			if e.SpeedDetection.MinObserved < math.huge then
				i = e.SpeedDetection.MaxObserved - e.SpeedDetection.MinObserved
			end
			if e.SpeedDetection.ZoZoSpikeCount > 0 then
				e.SpeedDetection.CurrentPattern = "ZoZo spike"
			elseif i >= 5 then
				e.SpeedDetection.CurrentPattern = "Highly variable"
			elseif e.SpeedDetection.AboveNormalSamples >= 3 then
				e.SpeedDetection.CurrentPattern = "Above 9.35"
			elseif e.SpeedDetection.BelowNormalSamples >= 3 then
				e.SpeedDetection.CurrentPattern = "Below 9.35"
			else
				e.SpeedDetection.CurrentPattern = "Normal / near 9.35"
			end
		end
		c.getCurrentHuntSpeed = function()
			if n.Stats.AverageHuntSpeed > 0 then
				return n.Stats.AverageHuntSpeed
			end
			return n.Stats.LastHuntAverageSpeed or 0
		end
		n.SaltFastOnlyGhosts = { Harrow = _T, Revenant = _T, Oni = _T }
		n.SaltDualSpeedGhosts = { Demon = _T, Strigoi = _T, Vuult = _T, Mare = _T, Krasue = _T }
		c.getSaltStepBehaviorWeight = function(c)
			local f = n.Stats.SaltLockedClass
			local g = f and f ~= "WAITING"
			local h = (g and n.Stats.SaltLockedMedian) or n.Stats.SaltStepMedian
			local i = (g and n.Stats.SaltLockedCount) or n.Stats.SaltStepCount or 0
			local j = (g and f) or n.Stats.SaltStepClass
			if not h or i < e.SALT_MIN_INTERVALS or j == "WAITING" then
				return 1
			end
			if j == "FAST" or h <= e.SALT_FAST_CUTOFF then
				if n.SaltFastOnlyGhosts[c] or n.SaltDualSpeedGhosts[c] then
					return 8
				end
				return 0.08
			end
			if j == "NORMAL" or h >= e.SALT_NORMAL_CUTOFF then
				if n.SaltFastOnlyGhosts[c] then
					return 0.08
				end
				if n.SaltDualSpeedGhosts[c] then
					return 1
				end
				return 1.6
			end
			if j == "BETWEEN" and i >= e.SALT_MIN_INTERVALS then
				if n.SaltFastOnlyGhosts[c] then
					return 0.35
				end
			end
			return 1
		end
		c.getHuntBehaviorWeight = function(f)
			if n.Stats.HuntCount <= 0 then
				return 1
			end
			if n.Stats.HuntCount >= 2 then
				local c = n.Stats.HuntsWhileHouseOccupied or 0
				local e = n.Stats.HuntsWhileHouseEmpty or 0
				local g = c + e
				if g >= 2 then
					local e = c / g
					n.Stats.HuntHouseOccupiedRatio = e
					if f == "Demon" then
						if e >= 0.75 then
							return 1.55
						end
						if e <= 0.25 and g >= 3 then
							return 0.72
						end
					elseif f == "Mare" then
						if e <= 0.25 and g >= 3 then
							return 1.2
						end
					end
				end
			end
			local g = c.getCurrentHuntSpeed()
			local h = n.Stats.AverageRoamSpeed
			local i = n.Stats.SpeedRatio
			local j = n.Stats.LastHuntDuration
			local k = n.Stats.HuntDurationRemaining
			if f == "Revenant" and g > 0 then
				if h > 0 and i >= 1.7 then
					return 2.2
				end
				if g >= 13 and h <= 7.5 then
					return 2.4
				end
				if h >= 8.5 then
					return 0.7
				end
			end
			if e.SpeedDetection.DoesNotSpeedUpOnSight[f] and g > 0 then
				if _ma(g - e.NORMAL_GHOST_SPEED) <= 0.8 then
					return 1.2
				end
				if g >= e.NORMAL_GHOST_SPEED + 1.75 then
					return 0.72
				end
			end
			if e.SpeedDetection.NormalSpeedGhosts[f] and g > 0 then
				if g >= e.NORMAL_GHOST_SPEED + 1.75 then
					return 0.88
				end
				if _ma(g - e.NORMAL_GHOST_SPEED) <= 0.8 then
					return 1.06
				end
			end
			if f == "Harrow" then
				local c = e.SpeedDetection.MinObserved
				local f = e.SpeedDetection.MaxObserved
				if c < math.huge then
					local a = f - c
					if a >= 5 then
						return 1.65
					end
					if a >= 3 then
						return 1.3
					end
				end
			end
			if f == "Demon" then
				local c = n.Stats.PreviousHuntAverageSpeed or 0
				local e = n.Stats.LastHuntAverageSpeed or g
				if c > 0 and e > c + 0.35 then
					return 1.75
				end
			end
			if f == "Krasue" then
				if
					e.SpeedDetection.MaxObserved >= e.NORMAL_GHOST_SPEED + 2
					or e.SpeedDetection.MinObserved <= e.NORMAL_GHOST_SPEED - 2
				then
					return 1.15
				end
			end
			if f == "Oni" and g > 0 then
				if _ma(g - e.NORMAL_GHOST_SPEED) <= 1 then
					return 1.08
				end
			end
			if f == "ZoZo" and e.SpeedDetection.ZoZoSpikeCount > 0 then
				return 2.5
			end
			if j >= 45 and f == "Poltergeist" then
				return 1.12
			end
			if k >= 45 and f == "Poltergeist" then
				return 1.08
			end
			if f == "Shade" and n.Stats.CurrentActivity >= 70 then
				return 0.75
			end
			return 1
		end
		c.getSpecialBehaviorWeight = function(c)
			if c == "ZoZo" and e.SpeedDetection.ZoZoSpikeCount > 0 then
				return 2.5
			end
			if c == "Wraith" and n.Stats.SaltStepped then
				return 0
			end
			if c == "Demon" and (n.Stats.SanityFirstAt and (n.Stats.SanityFirstValue and n.Stats.CurrentSanity)) then
				local c = _mx((tick() - n.Stats.SanityFirstAt) / 60, 0.05)
				local e = (n.Stats.SanityFirstValue - n.Stats.CurrentSanity) / c
				if e >= 100 then
					return 2.2
				end
				if e >= 60 then
					return 1.65
				end
			end
			if c == "Poltergeist" then
				if not n.Stats.HouseCurrentlyOccupied or (n.Stats.HouseOccupiedSeconds or 0) < 20 then
					return 1
				end
				local c = n.Stats.ReplicatedActivity
				local e = n.Stats.LowActivityDuration or 0
				if c and c <= 3 then
					if e >= 45 then
						return 1.35
					end
					if e >= 20 then
						return 1.18
					end
				elseif c and c >= 7 then
					return 0.94
				end
			end
			return 1
		end
		c.getDemonFaejkurBehaviorWeight = function(f)
			if f ~= "Demon" and f ~= "Faejkur" then
				return 1
			end
			local g = 1
			if f == "Faejkur" and m.FaejkurSoundDetected then
				g *= 4
			elseif f == "Demon" and m.FaejkurSoundDetected then
				g *= 0.3
			end
			local h = _tn(n.Stats.CurrentActivity) or 0
			local i = _tn(n.Stats.ActivityConfidence) or 0
			local j = c.getCurrentHuntSpeed()
			local k = #(n.Stats.CurrentHuntSpeedSamples or {})
			local l = _tn(n.Stats.MaxHuntSpeed) or 0
			local o = _tn(n.Stats.LastHuntAverageSpeed) or 0
			local p = k >= 4 and j > e.NORMAL_GHOST_SPEED + 0.55
				or (o > e.NORMAL_GHOST_SPEED + 0.55 and k >= 4)
				or l > e.NORMAL_GHOST_SPEED + 1.5
			if p then
				if f == "Demon" then
					g *= 2.25
				else
					g *= 0.42
				end
			end
			if l >= e.NORMAL_GHOST_SPEED + 1149729267 % 14553535 then
				if f == "Demon" then
					g *= 1.65
				else
					g *= 0.68
				end
			end
			if k >= 3 then
				local c = _mx(j, o, l)
				if c >= e.NORMAL_GHOST_SPEED + 0.85 then
					if f == "Demon" then
						g *= 3
					else
						g *= 0.3
					end
				elseif c <= e.NORMAL_GHOST_SPEED + 0.35 then
					if f == "Demon" then
						g *= 0.82
					else
						g *= 1.15
					end
				end
			end
			if i >= 0.15 and h >= 80 then
				if f == "Demon" then
					g *= 2.1
				else
					g *= 0.48
				end
			end
			if i >= 0.25 then
				if h >= 80 then
					if f == "Demon" then
						g *= 1.75
					else
						g *= 0.62
					end
				elseif h <= 60 then
					if f == "Demon" then
						g *= 0.92
					else
						g *= 1.03
					end
				end
			end
			if f == "Faejkur" and (not m.FaejkurSoundDetected and k < 3) then
				g = _mn(g, 1.05)
			end
			return g
		end
		c.UpdateGhostScores = function()
			local f = tick()
			if
				n.Stats.LastScoreUpdate and (
					(n.Stats.LastScoreUpdate or 0) > 0 and f - (n.Stats.LastScoreUpdate or 0) < 0.1
				)
			then
				return
			end
			c.SyncSmartEvidenceFromState()
			c.UpdateEMFActivity()
			local g = n.Stats.CurrentActivity
			for f, h in _pr(e.GhostActivity) do
				local i = 1
				local j = _T
				for e, g in _pr(n.Evidence) do
					if g and not c.ghostHasEvidence(f, e) then
						j = _F
						break
					end
				end
				if j then
					local g = n.Stats.MaxHuntStartSanity
					if g and g > (849338150 % 6533370 + e.SMART_SANITY_TOLERANCE) then
						if g > c.getGhostMaxHuntSanity(f) + e.SMART_SANITY_TOLERANCE then
							j = _F
						end
					end
				end
				if j then
					if m.AutoEvidenceEliminationEnabled then
						for e, g in _pr(n.AutoExcludedEvidence) do
							if g and c.ghostHasEvidence(f, e) then
								local c = not m.SafeSmgEnabled
									or e == "Spirit Box"
									or e == "Ghost Orb"
									or (e == "Ultraviolet" and m.SaltSteppedAt ~= nil)
								if c then
									j = _F
									break
								end
							end
						end
					end
				end
				if not j then
					i = 0
				else
					i *= c.getActivityWeight(h, g)
					i *= c.getHuntBehaviorWeight(f)
					i *= c.getDemonFaejkurBehaviorWeight(f)
					i *= c.getSaltStepBehaviorWeight(f)
					i *= c.getHuntSanityWeight(f)
					i *= c.getVuultageWeight(f)
					i *= c.getSpecialBehaviorWeight(f)
				end
				n.Scores[f] = i
			end
			if not n.Evidence["EMF 5"] and not n.Evidence["SLS Anomaly"] then
				local c = n.Scores.Phantom or 0
				local e = n.Scores.Strigoi or 0
				if c > 0 and e > 0 then
					local f = (c + e) / 2
					local g = 0.35
					n.Scores.Phantom = f + ((c - f) * g)
					n.Scores.Strigoi = f + ((e - f) * g)
				end
			end
			c.NormalizeProbabilities()
			n.Stats.LastScoreUpdate = tick()
		end
		c.RegisterHunt = function()
			n.Stats.HuntCount += 1
			c.UpdateGhostScores()
		end
		c.GetGhostProbabilities = function()
			local c = {}
			for e, f in _pr(e.Ghosts) do
				local g = n.Probabilities[e] or 0
				if g > 0.0001 then
					_tin(c, { Name = e, Probability = g })
				end
			end
			table.sort(c, function(c, e)
				if c.Probability == e.Probability then
					return c.Name < e.Name
				end
				return c.Probability > e.Probability
			end)
			return c
		end
		c.GetMostLikelyGhost = function()
			local e = c.GetGhostProbabilities()
			if #e == 0 then
				return nil, 0
			end
			return e[1].Name, e[1].Probability
		end
		c.tryAutoSelectGhost = function()
			if not m.AutoSelectGhostEnabled or not c.isPremiumActive() or m.AutoSelectedGhost then
				return _F
			end
			local e, g = c.GetMostLikelyGhost()
			if not e or g < (m.AutoSelectGhostThreshold or 80) then
				return _F
			end
			local h = c.GetGhostProbabilities()
			local i = h[2] and h[2].Probability or 0
			if g - i < 20 then
				return _F
			end
			local j = f.ReplicatedStorage:FindFirstChild("Remotes")
			local k = j and j:FindFirstChild("SelectGhost1")
			if not k or not k:IsA("RemoteEvent") then
				return _F
			end
			local l = e
			_pc(function()
				local c = j:FindFirstChild("GetGhostInformation")
				if c then
					local f = c:FindFirstChild("GetGhostTypes")
					if f and f:IsA("RemoteFunction") then
						local c = f:InvokeServer()
						if type(c) == "table" then
							for c, f in _ip(c) do
								if type(f) == "string" and _slw(f) == _slw(e) then
									l = f
									break
								end
							end
						end
					end
				end
			end)
			local n = _pc(function()
				k:FireServer(l)
			end)
			if n then
				m.AutoSelectedGhost = l
				c.showNotification("Ghost Selected", l .. (" selected (" .. (_sf("%.1f%%", g) .. ").")), "success")
				return _T
			end
			return _F
		end
		c.getSmartGhostConfidence = function(c)
			if not c or #c == 0 or (c[1].Probability or 0) <= 0 then
				return "No valid candidates"
			end
			local e = c[1].Probability
			local f = c[2] and c[2].Probability or 0
			local g = e - f
			if e >= 70 and g >= 25 then
				return "Very High"
			elseif e >= 50 and g >= 15 then
				return "High"
			elseif e >= 30 and g >= 8 then
				return "Medium"
			elseif e >= 15 then
				return "Low"
			end
			return "Very Low"
		end
		c.getSmartBehaviorText = function()
			local e = {}
			if
				(n.Stats.SaltLockedClass and n.Stats.SaltLockedClass ~= "WAITING")
				or (n.Stats.SaltStepClass and n.Stats.SaltStepClass ~= "WAITING")
			then
				local c = n.Stats.SaltLockedClass ~= "WAITING" and n.Stats.SaltLockedClass or n.Stats.SaltStepClass
				local f = n.Stats.SaltLockedMedian or n.Stats.SaltStepMedian
				_tin(e, f and ("Salt " .. (c .. (" " .. _sf("%.3fs", f)))) or ("Salt " .. c))
			end
			if n.Stats.HuntCount > 0 then
				local f = c.getCurrentHuntSpeed()
				if f > 0 then
					_tin(e, "Hunt " .. _sf("%.1f", f))
				end
			end
			if n.Stats.MaxHuntStartSanity then
				_tin(e, "Hunt@" .. _sf("%.0f%%", n.Stats.MaxHuntStartSanity))
			end
			if (n.Stats.HuntsWhileHouseOccupied or 0) + (n.Stats.HuntsWhileHouseEmpty or 0) >= 2 then
				_tin(e, "Hunts in-house " .. _sf("%.0f%%", (n.Stats.HuntHouseOccupiedRatio or 0) * 100))
			end
			if n.Stats.GhostRoomName then
				_tin(e, "Room " .. n.Stats.GhostRoomName)
			end
			if n.Stats.GhostOrbRoom then
				_tin(e, "Orb " .. n.Stats.GhostOrbRoom)
			end
			if n.Stats.CurrentActivity <= 30 then
				_tin(e, "Low activity")
			elseif n.Stats.CurrentActivity >= 80 then
				_tin(e, "High activity")
			end
			return #e > 0 and _tcc(e, " • ") or "Waiting for observations"
		end
		n.Win = { Rows = {}, Gui = nil, Frame = nil, RowsHolder = nil, Visibility = m.SmgWindowVisibility }
		c.makeWindowLabel = function(c, e, f)
			local g = _iw("Frame")
			g.BackgroundTransparency = 0.45
			g.BackgroundColor3 = _cr(18, 20, 27)
			g.BorderSizePixel = 0
			g.Size = _un(1, 0, 0, 22)
			g.LayoutOrder = e
			g.Parent = c
			local h = _iw("UICorner", g)
			h.CornerRadius = UDim.new(0, 5)
			local i = _iw("UIStroke", g)
			i.Color = _cr(28, 30, 40)
			i.Thickness = 0.8
			local j = _iw("TextLabel")
			j.BackgroundTransparency = 1
			j.Size = _un(1, -12, 1, 0)
			j.Position = _un(0, 6, 0, 0)
			j.TextColor3 = _cr(235, 235, 235)
			j.TextSize = 11
			j.Font = Enum.Font.Ubuntu
			j.TextXAlignment = Enum.TextXAlignment.Left
			j.TextWrapped = _T
			j.TextTruncate = Enum.TextTruncate.None
			j.Text = f
			j.Parent = g
			local function k()
				g.Size = _un(1, 0, 0, _mx(22, j.TextBounds.Y + 6))
			end
			(j:GetPropertyChangedSignal("TextBounds")):Connect(k);
			(j:GetPropertyChangedSignal("AbsoluteSize")):Connect(k)
			k()
			return {
				Set = function(c, e)
					j.Text = e
				end,
				SetVisible = function(c, e)
					g.Visible = e
				end,
				Destroy = function()
					g:Destroy()
				end,
			}
		end
		c.makeWindowSection = function(c, e, f)
			local g = _iw("TextLabel")
			g.BackgroundTransparency = 1
			g.Size = _un(1, 0, 0, 18)
			g.TextColor3 = _cr(123, 126, 140)
			g.TextSize = 10
			g.Font = Enum.Font.Ubuntu
			g.TextXAlignment = Enum.TextXAlignment.Left
			g.Text = "  " .. (_ts(f)):upper()
			g.LayoutOrder = e
			g.Parent = c
			return g
		end
		c.buildSmartGhostWindow = function()
			if n.Win.Gui then
				return
			end
			local e = _iw("ScreenGui")
			e.Name = "BlairSMGWindow"
			e.ResetOnSpawn = _F
			e.DisplayOrder = 9998
			e.Enabled = _F
			e.Parent = g
			local h = _iw("Frame")
			h.Name = "SMGWindow"
			h.Position = _un(0.015, 0, 0.18, 0)
			h.Size = _un(0, 320, 0, 300)
			h.BackgroundColor3 = _cr(13, 14, 18)
			h.BackgroundTransparency = 0.15
			h.BorderSizePixel = 0
			h.Active = _T
			h.Parent = e
			if m.SmgWindowPendingPos then
				local c = m.SmgWindowPendingPos
				h.Position = _un(_tn(c.XS) or 0.015, _tn(c.XO) or 0, _tn(c.YS) or 0.18, _tn(c.YO) or 0)
			end
			local i = _iw("UICorner")
			i.CornerRadius = UDim.new(0, 8)
			i.Parent = h
			local j = _iw("UIStroke")
			j.Color = _cr(36, 40, 52)
			j.Thickness = 1
			j.Transparency = 0.2
			j.Parent = h
			local k = _iw("TextLabel")
			k.Size = _un(1, 0, 0, 28)
			k.BackgroundColor3 = _cr(18, 20, 26)
			k.BackgroundTransparency = 0.2
			k.Text = "  Smart Ghost Guesser"
			k.TextColor3 = _cr(240, 242, 250)
			k.TextSize = 11.5
			k.Font = Enum.Font.Ubuntu
			k.TextXAlignment = Enum.TextXAlignment.Left
			k.Parent = h
			local l = _iw("UICorner")
			l.CornerRadius = UDim.new(0, 8)
			l.Parent = k
			local o = _iw("Frame")
			o.Size = _un(1, 0, 0, 1)
			o.Position = _un(0, 0, 1, -1)
			o.BackgroundColor3 = _cr(32, 34, 43)
			o.BorderSizePixel = 0
			o.Parent = k
			local p = _iw("ScrollingFrame")
			p.Position = _un(0, 6, 0, 30)
			p.Size = _un(1, -12, 1, -36)
			p.BackgroundTransparency = 1
			p.BorderSizePixel = 0
			p.ScrollBarThickness = 3
			p.ScrollBarImageColor3 = _cr(120, 120, 120)
			p.CanvasSize = _un(0, 0, 0, 0)
			p.Parent = h
			local q = _iw("UIListLayout")
			q.Padding = UDim.new(0, 2)
			q.SortOrder = Enum.SortOrder.LayoutOrder
			q.Parent = p;
			(q:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function()
				p.CanvasSize = _un(0, 0, 0, q.AbsoluteContentSize.Y + 8)
			end)
			n.Win.Gui = e
			n.Win.Frame = h
			local r = n.Win
			r.StatusSection = c.makeWindowSection(p, 1, "STATUS")
			r.TopLabel = c.makeWindowLabel(p, 2, "Top: ...")
			r.ConfidenceLabel = c.makeWindowLabel(p, 3, "Confidence: ...")
			r.EvidenceSection = c.makeWindowSection(p, 10, "EVIDENCE")
			r.EvidenceLabel = c.makeWindowLabel(p, 11, "Evidence: ...")
			r.ActivitySection = c.makeWindowSection(p, 20, "ACTIVITY / HUNTS")
			r.ActivityLabel = c.makeWindowLabel(p, 21, "Activity: ...")
			r.SanityLabel = c.makeWindowLabel(p, 22, "Sanity: ...")
			r.HuntLabel = c.makeWindowLabel(p, 23, "Hunts: ...")
			r.BehaviorLabel = c.makeWindowLabel(p, 24, "Behavior: ...")
			local s = _iw("TextButton")
			s.BackgroundTransparency = 1
			s.Size = _un(1, 0, 0, 18)
			s.Text = "PROBABILITIES  [-]"
			s.TextColor3 = _cr(130, 130, 130)
			s.TextSize = 11
			s.Font = Enum.Font.Ubuntu
			s.TextXAlignment = Enum.TextXAlignment.Left
			s.AutoButtonColor = _F
			s.LayoutOrder = 30
			s.Parent = p
			r.ProbHeader = s
			local t = _iw("Frame")
			t.BackgroundTransparency = 1
			t.Size = _un(1, 0, 0, 0)
			t.LayoutOrder = 31
			t.Parent = p
			n.Win.RowsHolder = t
			local u = _iw("UIListLayout")
			u.Padding = UDim.new(0, 2)
			u.SortOrder = Enum.SortOrder.LayoutOrder
			u.Parent = t
			r.Collapsed = _F
			s.MouseButton1Click:Connect(function()
				r.Collapsed = not r.Collapsed
				t.Visible = not r.Collapsed
				s.Text = "PROBABILITIES  " .. (r.Collapsed and "[+]" or "[-]")
			end);
			(u:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function()
				t.Size = _un(1, 0, 0, u.AbsoluteContentSize.Y)
			end)
			local v = m.SmgWindowSize
			if type(v) == "table" then
				local c = _mc(_tn(v.X) or 320, 220, 600)
				local e = _mc(_tn(v.Y) or 300, 180, 700)
				h.Size = _un(0, c, 0, e)
			else
				h.Size = _un(0, 320, 0, 300)
			end
			local w = _iw("TextButton")
			w.Name = "ResizeRight"
			w.BackgroundTransparency = 1
			w.BorderSizePixel = 0
			w.Size = _un(0, 8, 1, -34)
			w.Position = _un(1, -4, 0, 30)
			w.Text = ""
			w.AutoButtonColor = _F
			w.ZIndex = 20
			w.Parent = h
			local x = _iw("TextButton")
			x.Name = "ResizeBottom"
			x.BackgroundTransparency = 1
			x.BorderSizePixel = 0
			x.Size = _un(1, -34, 0, 8)
			x.Position = _un(0, 6, 1, -4)
			x.Text = ""
			x.AutoButtonColor = _F
			x.ZIndex = 20
			x.Parent = h
			local y = _iw("TextButton")
			y.Name = "ResizeCorner"
			y.BackgroundTransparency = 0.15
			y.BackgroundColor3 = _cr(100, 100, 100)
			y.BorderSizePixel = 0
			y.Size = _un(0, 14, 0, 14)
			y.Position = _un(1, -14, 1, -14)
			y.Text = ""
			y.AutoButtonColor = _F
			y.ZIndex = 21
			y.Parent = h
			local z = _F
			local A = nil
			local B = nil
			local C = nil
			local function D(c, e)
				if
					e.UserInputType ~= Enum.UserInputType.MouseButton1
					and e.UserInputType ~= Enum.UserInputType.Touch
				then
					return
				end
				z = _T
				A = c
				B = e.Position
				C = h.AbsoluteSize
				e.Changed:Connect(function()
					if e.UserInputState == Enum.UserInputState.End then
						z = _F
						A = nil
						m.SmgWindowSize = { X = h.AbsoluteSize.X, Y = h.AbsoluteSize.Y }
					end
				end)
			end
			w.InputBegan:Connect(function(c)
				D("right", c)
			end)
			x.InputBegan:Connect(function(c)
				D("bottom", c)
			end)
			y.InputBegan:Connect(function(c)
				D("corner", c)
			end)
			f.UserInputService.InputChanged:Connect(function(c)
				if not z or not B or not C then
					return
				end
				if
					c.UserInputType ~= Enum.UserInputType.MouseMovement
					and c.UserInputType ~= Enum.UserInputType.Touch
				then
					return
				end
				local e = c.Position - B
				local f = C.X
				local g = C.Y
				if A == "right" or A == "corner" then
					f = C.X + e.X
				end
				if A == "bottom" or A == "corner" then
					g = C.Y + e.Y
				end
				f = _mc(f, 220, 600)
				g = _mc(g, 180, 700)
				h.Size = _un(0, f, 0, g)
				m.SmgWindowSize = { X = f, Y = g }
			end)
			local E = _F
			local F = nil
			local G = nil
			k.InputBegan:Connect(function(c)
				if
					c.UserInputType == Enum.UserInputType.MouseButton1
					or c.UserInputType == Enum.UserInputType.Touch
				then
					E = _T
					F = c.Position
					G = h.Position
					c.Changed:Connect(function()
						if c.UserInputState == Enum.UserInputState.End then
							E = _F
						end
					end)
				end
			end)
			f.UserInputService.InputChanged:Connect(function(c)
				if
					E
					and (
						c.UserInputType == Enum.UserInputType.MouseMovement
						or c.UserInputType == Enum.UserInputType.Touch
					)
				then
					local e = c.Position - F
					h.Position = _un(G.X.Scale, G.X.Offset + e.X, G.Y.Scale, G.Y.Offset + e.Y)
				end
			end)
		end
		c.setSmgWindowEnabled = function(e)
			m.SmgWindowEnabled = e
			if e then
				c.buildSmartGhostWindow()
				if n.Win.Gui then
					n.Win.Gui.Enabled = _T
				end
				c.safe("UpdateSmartGhostUI", c.UpdateSmartGhostUI)
			else
				if n.Win.Gui then
					n.Win.Gui.Enabled = _F
				end
			end
		end
		c.SetSmartText = function(c, e)
			local f = n.UI[c]
			if f then
				_pc(function()
					f:Set(e)
				end)
			end
			local g = n.Win[c]
			if g then
				_pc(function()
					g:Set(_ts(e))
				end)
			end
		end
		c.UpdateSmartGhostUI = function()
			local e = tick()
			if (m.LastSmartUIUpdate or 0) > 0 and e - (m.LastSmartUIUpdate or 0) < 0.1 then
				return
			end
			m.LastSmartUIUpdate = e
			local f = c.GetGhostProbabilities()
			local g, h = c.GetMostLikelyGhost()
			local j = 0
			for c, e in _pr(n.Evidence) do
				j += -285160 - -285161
			end
			if c.isPremiumActive() then
				if g and h > 0 then
					c.SetSmartText("TopLabel", "👻 Top: " .. (g .. (" " .. _sf("%.1f%%", h))))
					c.SetSmartText("ConfidenceLabel", "🎯 Confidence: " .. c.getSmartGhostConfidence(f))
				else
					c.SetSmartText("TopLabel", "👻 Top: No valid candidates")
					c.SetSmartText("ConfidenceLabel", "🎯 Confidence: No valid candidates")
				end
			else
				c.SetSmartText("TopLabel", "👻 Top: 👑 Premium Feature")
				c.SetSmartText("ConfidenceLabel", "🎯 Confidence: 👑 Premium Feature")
			end
			c.SetSmartText("EvidenceLabel", "🧪 Evidence: " .. (_ts(j) .. "/3 confirmed"))
			local k = {
				["EMF 5"] = "emf",
				Freezing = "freezing",
				["Ghost Orb"] = "orb",
				Writing = "writing",
				["SLS Anomaly"] = "sls",
				["Spirit Box"] = "box",
				Ultraviolet = "uv",
			}
			for e, f in _pr(k) do
				local g =
					i[f == "emf" and "EmfText" or f == "freezing" and "FreezingText" or f == "orb" and "OrbText" or f == "writing" and "WritingText" or f == "sls" and "SlsText" or f == "box" and "BoxText" or "UvText"]
				if g then
					local f = g.Text:gsub("%s*:%s*excluded%s*$", "")
					if not c.IsEvidenceConfirmed(e) and n.AutoExcludedEvidence[e] then
						g.Text = f .. ": excluded"
					else
						g.Text = f
					end
				end
			end
			local l = n.Stats.HouseCurrentlyOccupied and "Inside" or "Outside"
			c.SetSmartText(
				"ActivityLabel",
				"📊 Activity: "
					.. (
						_ts(n.Stats.CurrentActivity)
						.. (" | EMF/min: " .. (_sf("%.2f", n.Stats.RecentEMFPerMinute) .. (" | " .. l)))
					)
			)
			local o = "waiting"
			if n.Stats.HuntCount > 0 then
				o = _sf("%.2f / %.2f x%.2f", c.getCurrentHuntSpeed(), n.Stats.AverageRoamSpeed, n.Stats.SpeedRatio)
			end
			local p = "?"
			if n.Stats.CurrentSanity then
				p = _sf("%.0f%%", n.Stats.CurrentSanity)
				if n.Stats.SanityFirstAt and n.Stats.SanityFirstValue then
					local c = (tick() - n.Stats.SanityFirstAt) / 60
					if c >= 1 then
						local e = (n.Stats.SanityFirstValue - n.Stats.CurrentSanity) / c
						p = p .. _sf(" | drain %.1f%%/min", e)
					end
				end
			end
			c.SetSmartText("SanityLabel", "🧠 Sanity: " .. p)
			c.SetSmartText(
				"HuntLabel",
				"⚡ Hunts: "
					.. (
						_ts(n.Stats.HuntCount)
						.. (
							" | H/R: "
							.. (
								o
								.. (
									n.Stats.MaxHuntStartSanity
										and (" | Start " .. _sf("%.0f%%", n.Stats.MaxHuntStartSanity))
									or ""
								)
							)
						)
					)
			)
			c.SetSmartText("BehaviorLabel", "🔎 " .. c.getSmartBehaviorText())
			local q = n.Win.Visibility or m.SmgWindowVisibility
			if n.Win.StatusSection then
				n.Win.StatusSection.Visible = q.Status ~= _F
			end
			if n.Win.TopLabel then
				n.Win.TopLabel:SetVisible(q.Status ~= _F)
			end
			if n.Win.ConfidenceLabel then
				n.Win.ConfidenceLabel:SetVisible(q.Status ~= _F)
			end
			if n.Win.EvidenceSection then
				n.Win.EvidenceSection.Visible = q.Evidence ~= _F
			end
			if n.Win.EvidenceLabel then
				n.Win.EvidenceLabel:SetVisible(q.Evidence ~= _F)
			end
			if n.Win.ActivitySection then
				n.Win.ActivitySection.Visible = q.Activity ~= _F or q.Sanity ~= _F or q.Hunts ~= _F or q.Behaviour ~= _F
			end
			if n.Win.ActivityLabel then
				n.Win.ActivityLabel:SetVisible(q.Activity ~= _F)
			end
			if n.Win.SanityLabel then
				n.Win.SanityLabel:SetVisible(q.Sanity ~= _F)
			end
			if n.Win.HuntLabel then
				n.Win.HuntLabel:SetVisible(q.Hunts ~= _F)
			end
			if n.Win.BehaviorLabel then
				n.Win.BehaviorLabel:SetVisible(q.Behaviour ~= _F)
			end
			if n.Win.ProbHeader then
				n.Win.ProbHeader.Visible = q.Probabilities ~= _F
			end
			if n.Win.RowsHolder then
				n.Win.RowsHolder.Visible = q.Probabilities ~= _F and not n.Win.Collapsed
			end
			local r = _mn(#f, n.UI.RowCount)
			if n.UI.Section then
				while #n.UI.Labels < r do
					_tin(n.UI.Labels, n.UI.Section:AddLabel(""))
				end
				while #n.UI.Labels > r do
					local c = _trm(n.UI.Labels)
					local e = _pc(function()
						c:Destroy()
					end)
					if not e then
						_pc(function()
							c:Set("")
						end)
					end
				end
			end
			if n.Win.RowsHolder then
				while #n.Win.Rows < r do
					local e = 100 + #n.Win.Rows
					_tin(n.Win.Rows, c.makeWindowLabel(n.Win.RowsHolder, e, ""))
				end
				while #n.Win.Rows > r do
					local c = _trm(n.Win.Rows)
					_pc(function()
						c.Destroy()
					end)
				end
			end
			for e = 1, r, 1 do
				local g = f[e]
				if g then
					local f = c.isPremiumActive() and (g.Name .. (": " .. _sf("%.2f%%", g.Probability)))
						or (g.Name .. ": 👑 Premium")
					local h = n.UI.Labels[e]
					if h then
						_pc(function()
							h:Set(f)
						end)
					end
					local i = n.Win.Rows[e]
					if i then
						_pc(function()
							i:Set(f)
						end)
					end
				end
			end
			if n.Win.ViewButton and n.Win.ViewMenu then
				local c = n.Win.View
				local e = c == "Top 5" and 5 or (c == "Top 10" and 10 or nil)
				local f = c == "All" or c == "Evidence" or c == "Behaviour"
				local g = c == "All" or c == "Evidence"
				local h = c == "All" or c == "Behaviour"
				local i = c == "All" or c == "Top 5" or c == "Top 10" or c == "Probabilities"
				for c, e in _ip({ "TopLabel", "ConfidenceLabel" }) do
					if n.Win[e] then
						n.Win[e]:SetVisible(f)
					end
				end
				if n.Win.EvidenceLabel then
					n.Win.EvidenceLabel:SetVisible(g)
				end
				for c, e in _ip({ "ActivityLabel", "SanityLabel", "HuntLabel", "BehaviorLabel" }) do
					if n.Win[e] then
						n.Win[e]:SetVisible(h)
					end
				end
				if n.Win.ProbHeader then
					n.Win.ProbHeader.Visible = i
				end
				if n.Win.RowsHolder then
					n.Win.RowsHolder.Visible = i
				end
				for a, b in _ip(n.Win.Rows) do
					b:SetVisible(i and (not e or a <= e))
				end
			end
		end
		c.ResetSmartGhost = function()
			n.Stats.EMFCount = 0
			table.clear(n.Stats.EMFTimestamps)
			table.clear(n.Stats.HouseOccupancySamples)
			n.Stats.HouseOccupiedSeconds = 0
			n.Stats.RecentHouseOccupiedSeconds = 0
			n.Stats.LastOccupancyUpdate = tick()
			n.Stats.HouseCurrentlyOccupied = _F
			n.Stats.HuntCount = 0
			n.Stats.HuntStartCount = 0
			n.Stats.HuntsWhileHouseOccupied = 0
			n.Stats.HuntsWhileHouseEmpty = 0
			n.Stats.HuntHouseOccupiedRatio = 0
			n.Stats.LastHuntStart = 0
			n.Stats.LastHuntEnd = 0
			n.Stats.LastHuntDuration = 0
			n.Stats.MaxHuntStartSanity = nil
			n.Stats.CurrentSanity = nil
			n.Stats.SanityFirstValue = nil
			n.Stats.SanityFirstAt = nil
			n.Stats.GhostRoomName = nil
			n.Stats.GhostRoomEnteredAt = nil
			n.Stats.GhostRoomItemCount = -1
			n.Stats.GhostRoomItemsCheckedAt = 0
			n.Stats.GhostRoomCandidate = nil
			n.Stats.GhostRoomCandidateSince = 0
			n.Stats.GhostRoomConfidence = 0
			n.Stats.GhostOrbRoom = nil
			n.Stats.GhostOrbSeenAt = 0
			n.Stats.AvgEMFPerMinute = 0
			n.Stats.RecentEMFPerMinute = 0
			n.Stats.CurrentActivity = 20
			n.Stats.ActivityConfidence = 0
			n.Stats.ReplicatedActivity = nil
			n.Stats.HuntDurationRemaining = 0
			m.HuntCountdownStartedAt = nil
			m.HuntCountdownTotal = nil
			m.HuntCountdownLastReplicated = nil
			n.Stats.LowActivityStart = nil
			n.Stats.LowActivityDuration = 0
			n.Stats.LastEMFTime = 0
			n.Stats.GameStart = tick()
			n.Stats.TotalInteractions = 0
			n.Stats.LastHuntingState = _F
			n.Stats.LastGhostPosition = nil
			n.Stats.LastGhostSampleTime = nil
			table.clear(n.Stats.RoamSpeedSamples)
			table.clear(n.Stats.HuntSpeedSamples)
			n.Stats.MaxHuntSpeed = 0
			n.Stats.AverageHuntSpeed = 0
			n.Stats.LastHuntAverageSpeed = 0
			n.Stats.PreviousHuntAverageSpeed = 0
			table.clear(n.Stats.CurrentHuntSpeedSamples)
			n.Stats.AverageRoamSpeed = 0
			n.Stats.SpeedRatio = 1
			n.Stats.SaltStepLastAt = nil
			table.clear(n.Stats.SaltStepIntervals)
			n.Stats.SaltStepClass = "WAITING"
			n.Stats.SaltStepMedian = nil
			n.Stats.SaltStepAverage = nil
			n.Stats.SaltStepCount = 0
			n.Stats.SaltLockedClass = "WAITING"
			n.Stats.SaltLockedMedian = nil
			n.Stats.SaltLockedCount = 0
			m.CurrentSpeed = nil
			m.AutoSelectedGhost = nil
			e.SpeedDetection.AboveNormalSamples = 0
			e.SpeedDetection.BelowNormalSamples = 0
			e.SpeedDetection.MaxObserved = 0
			e.SpeedDetection.MinObserved = math.huge
			e.SpeedDetection.ZoZoSpikeCount = 0
			e.SpeedDetection.ZoZoLastSpike = 0
			e.SpeedDetection.SpeedChangeSamples = 0
			e.SpeedDetection.LastSpeed = nil
			e.SpeedDetection.LastSampleTime = 0
			e.SpeedDetection.CurrentPattern = "Waiting"
			n.Evidence = {}
			c.ClearAutoExcludedEvidence()
			m.FreezingAbove5Since = nil
			m.FreezingBelow5Since = nil
			m.FreezingObservedZone = nil
			m.FreezingPendingZone = nil
			m.FreezingPendingZoneSince = 0
			m.OrbEvidenceCheckStartedAt = nil
			m.SpiritBoxAsksInRoom = 0
			m.SaltSteppedAt = nil
			m.UVSaltWitnessAt = nil
			m.SaltStepLastAt = nil
			table.clear(m.SaltStepIntervals)
			m.SaltStepClass = "WAITING"
			m.SaltStepMedian = nil
			m.SaltStepAverage = nil
			m.SaltStepCount = 0
			m.SaltStepped = _F
			n.Stats.SaltStepped = c.checkSaltStepped()
			m.SaltStepped = n.Stats.SaltStepped == _T
			m.SaltSteppedAt = n.Stats.SaltStepped and tick() or nil
			for c, e in _pr(e.GhostActivity) do
				n.Scores[c] = 1
				n.Probabilities[c] = 0
			end
			c.NormalizeProbabilities()
			c.safe("UpdateSmartGhostUI", c.UpdateSmartGhostUI)
		end
		c.UpdateSmartGhostBehavior = function()
			local f = c.isAnyPlayerInsideHouse()
			c.updateReplicatedGhostStats()
			local g = f and c.getCurrentGhostHuntState() or _F
			local i = n.Stats.LastHuntingState
			if g and not i then
				if m.EspGhostEnabled then
					local function e()
						if m.Unloaded then
							return
						end
						local e = workspace:FindFirstChild("Ghost") or (h.Map and h.Map:FindFirstChild("Ghost"))
						if e then
							m.LastGhostModel = e
							m.LastGhostSeenAt = tick()
						end
						c.refreshGhostESPNow()
					end
					task.defer(e)
					_tkd(0.1, e)
					_tkd(0.35, e)
					_tkd(0.8, e)
				end
				n.Stats.HuntCount += 1
				n.Stats.HuntStartCount += 1
				n.Stats.LastHuntStart = tick()
				local e = _F
				_pc(function()
					e = c.isAnyPlayerInsideHouse()
				end)
				if e then
					n.Stats.HuntsWhileHouseOccupied += 1189341289 % 12788616
				else
					n.Stats.HuntsWhileHouseEmpty += 1
				end
				local f = n.Stats.HuntsWhileHouseOccupied + n.Stats.HuntsWhileHouseEmpty
				if f > 0 then
					n.Stats.HuntHouseOccupiedRatio = n.Stats.HuntsWhileHouseOccupied / f
				end
				n.Stats.PreviousHuntAverageSpeed = n.Stats.LastHuntAverageSpeed or 0
				n.Stats.AverageHuntSpeed = 0
				n.Stats.MaxHuntSpeed = 0
				table.clear(n.Stats.CurrentHuntSpeedSamples)
				local g = c.getAverageSanity()
				if g and (not n.Stats.MaxHuntStartSanity or g > n.Stats.MaxHuntStartSanity) then
					n.Stats.MaxHuntStartSanity = g
					print("🧠 Hunt started at ~" .. (_sf("%.0f", g) .. "% average sanity"))
				end
			elseif not g and i then
				n.Stats.LastHuntEnd = tick()
				if n.Stats.LastHuntStart > 0 then
					n.Stats.LastHuntDuration = n.Stats.LastHuntEnd - n.Stats.LastHuntStart
				end
				if n.Stats.AverageHuntSpeed > 0 then
					n.Stats.LastHuntAverageSpeed = n.Stats.AverageHuntSpeed
				end
			end
			n.Stats.LastHuntingState = g
			local j = c.getCurrentGhostRoot()
			local k = 0
			if j then
				k = c.getGhostMeasuredSpeed(j)
			end
			local l = (not g) and (j ~= nil and (j.Parent ~= nil and c.isGhostModelVisible(j.Parent)))
			if k >= e.SMART_SPEED_MIN_SAMPLE and not l then
				c.updateSpeedDetection(k, g)
				if g then
					_tin(n.Stats.CurrentHuntSpeedSamples, k)
					if n.Stats.AverageHuntSpeed <= 0 then
						n.Stats.AverageHuntSpeed = k
					else
						n.Stats.AverageHuntSpeed += (k - n.Stats.AverageHuntSpeed) * e.SMART_SPEED_EMA_ALPHA
					end
					n.Stats.MaxHuntSpeed = _mx(n.Stats.MaxHuntSpeed, k)
				else
					if n.Stats.AverageRoamSpeed <= 0 then
						n.Stats.AverageRoamSpeed = k
					else
						n.Stats.AverageRoamSpeed += (k - n.Stats.AverageRoamSpeed) * e.SMART_SPEED_EMA_ALPHA
					end
				end
			end
			local o = c.getCurrentHuntSpeed()
			if n.Stats.AverageRoamSpeed > 0 and o > 0 then
				n.Stats.SpeedRatio = o / n.Stats.AverageRoamSpeed
			end
			local p = c.getGhostRoomName()
			if p and p ~= n.Stats.GhostRoomName then
				n.Stats.GhostRoomName = p
				n.Stats.GhostRoomEnteredAt = tick()
				m.SpiritBoxAsksInRoom = 0
			end
			if n.Stats.GhostRoomName and tick() - n.Stats.GhostRoomItemsCheckedAt >= 2 then
				n.Stats.GhostRoomItemsCheckedAt = tick()
				n.Stats.GhostRoomItemCount = c.countItemsInZone(c.getZoneByName(n.Stats.GhostRoomName))
			end
			local q = c.checkSaltStepped()
			if q and not n.Stats.SaltStepped then
				n.Stats.SaltStepped = _T
				m.SaltSteppedAt = tick()
			end
			c.UpdateGhostScores()
			c.UpdateSmartGhostUI()
		end
		(function()
			f.UserInputService = game:GetService("UserInputService")
			f.Players = game:GetService("Players")
			local o = f.Players.LocalPlayer or (game:GetService("Players")).LocalPlayer
			local p = {
				-- Archive build: no licence server or saved key; every feature is unlocked.
				isPremiumUser = _T,
				premiumActive = _T,
				registeredPremiumLabels = {},
				keybindActions = {},
				keybindButtons = {},
				isLoadingScreenActive = _T,
			}
			local q = { queue = {}, active = {}, MAX = 4, WIDTH = 280, X = 16, Y = 40, GAP = 8 }
			local r = {
				mainFrame = nil,
				sidebar = nil,
				applyTheme = nil,
				isMenuOpen = nil,
				toggleInProgress = _F,
				savedMouseBehavior = Enum.MouseBehavior.Default,
				savedMouseIconEnabled = _T,
				dragging = _F,
				dragInput = nil,
				dragStart = nil,
				startPos = nil,
				toggleKeycode = Enum.KeyCode.K,
				tabButtons = {},
				tabContainers = {},
				tabScrollByName = {},
				activeTab = nil,
				searchableFeatures = {},
				renderedResultCards = {},
				currentBuildingTabName = "Home",
				currentBuildingSectionName = "General",
				currentThemeName = "Default",
			}
			local s = {}
			local function t()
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
			local u = _F
			m.IsMobile = _F
			do
				local c = t()
				local e = (_ts(c)):lower()
				local g = (e == "real")
					or (e:find("^real%s") ~= nil)
					or (e:find("%sreal$") ~= nil)
					or (e:find("%sreal%s") ~= nil)
				local h = not not (e:find("potassium"))
				local i = not not (e:find("volt"))
				local j = not not (e:find("madium"))
				local k = not not (e:find("xeno"))
				local l = _F
				_pc(function()
					local c = f.UserInputService:GetPlatform()
					if c == Enum.Platform.Android or c == Enum.Platform.IOS then
						l = _T
					end
				end)
				local n = not not (
					e:find("delta")
					or e:find("codex")
					or e:find("arceus")
					or e:find("vega")
					or e:find("hydrogen")
					or e:find("fluxus")
					or e:find("cubix")
					or e:find("cryptic")
					or e:find("appleware")
					or e:find("evon")
					or e:find("trigon")
					or e:find("nebula")
				)
				m.IsMobile = u
				local o = not l
					and (
						g
						or h
						or i
						or j
						or k
						or not not (
							e:find("solara")
							or e:find("wave")
							or e:find("synapse")
							or e:find("electron")
							or e:find("celery")
							or e:find("script-ware")
							or e:find("oxygen")
						)
					)
				local p = workspace.CurrentCamera
				local q = _F
				if p then
					local c = p.ViewportSize
					if c.Y < 600 or c.X < 600 then
						q = _T
					end
				end
				local r = f.UserInputService.TouchEnabled and not f.UserInputService.MouseEnabled
				if l or n or r then
					u = _T
					m.IsMobile = _T
				elseif o then
					u = _F
				else
					u = f.UserInputService.TouchEnabled or q
				end
			end
			local v = {
				["Unkillable (Platform)"] = _T,
				["Infinite Stamina"] = _T,
				["Auto Spirit Box (in ghost room)"] = _T,
				["Auto Evidence Elimination"] = _T,
				["Separate SMG Window"] = _T,
				["Take Auto Photos"] = _T,
				["Place Book in Coolest Room"] = _T,
				["Place Salt in Coolest Room"] = _T,
				["Place Crucifix in Coolest Room"] = _T,
				["Safe SMG (SBox + UV on Salt)"] = _T,
				["Reset Smart Ghost Guesser"] = _T,
			}
			local function w(c)
				if not c then
					return _F
				end
				if v[c] == _T then
					return _T
				end
				local e = (((_ts(c)):gsub("<[^>]+>", "")):gsub("%s*%b()", "")):gsub("^%s*(.-)%s*$", "%1")
				if v[e] == _T then
					return _T
				end
				return _F
			end
			c.isPremiumActive = function(c)
				return p.isPremiumUser == _T or p.premiumActive == _T
			end
			local function C(c)
				if c then
					c(_T, "All features unlocked")
				end
			end
			local Jb
			local gc, hc
			local function D()
				if c.isPremiumActive() then
					return
				end
				if m.UnkillablePlatformEnabled then
					m.UnkillablePlatformEnabled = _F
				end
				if m.InfiniteStaminaEnabled then
					m.InfiniteStaminaEnabled = _F
				end
				if m.FreeGamepassesEnabled then
					if Jb then
						_pc(Jb, _F)
					end
				end
				if m.AutoAskSpiritBox then
					m.AutoAskSpiritBox = _F
				end
				if m.SmgWindowEnabled then
					c.setSmgWindowEnabled(_F)
				end
				if m.AutoEvidenceEliminationEnabled then
					m.AutoEvidenceEliminationEnabled = _F
				end
				if m.SafeSmgEnabled then
					m.SafeSmgEnabled = _F
				end
			end
			local E = {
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
				Radius = 12,
				CardRadius = 8,
				MainW = u and 520 or 720,
				MainH = u and 330 or 470,
				TitleH = 38,
			}
			local F = {
				Default = {
					Bg = _cr(13, 14, 17),
					Sidebar = _cr(10, 11, 14),
					Card = _cr(17, 18, 23),
					Elevated = _cr(22, 23, 29),
					Stroke = _cr(32, 34, 43),
					StrokeDim = _cr(24, 25, 33),
					Accent = _cr(255, 255, 255),
					AccentCyan = _cr(240, 242, 250),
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
				},
				Crimson = {
					Bg = _cr(16, 11, 13),
					Sidebar = _cr(12, 8, 10),
					Card = _cr(24, 15, 18),
					Elevated = _cr(32, 19, 23),
					Stroke = _cr(56, 28, 36),
					StrokeDim = _cr(40, 20, 26),
					Accent = _cr(255, 68, 88),
					AccentCyan = _cr(255, 110, 130),
				},
				Midnight = {
					Bg = _cr(8, 9, 12),
					Sidebar = _cr(6, 7, 9),
					Card = _cr(13, 14, 19),
					Elevated = _cr(18, 20, 26),
					Stroke = _cr(28, 30, 40),
					StrokeDim = _cr(20, 21, 29),
					Accent = _cr(160, 170, 255),
					AccentCyan = _cr(130, 200, 255),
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
				},
			}
			local G = { Keybinds = {}, ShowToggleNotifications = _T }
			local function H(c)
				if not c or c == "" or c == "None" then
					return "None"
				end
				return (_ts(c)):gsub("Enum%.KeyCode%.", "")
			end
			local function I(e, g, h)
				if h and g then
					p.keybindActions[g] = h
				end
				local i = _iw("TextButton", e)
				i.Size = _un(0, 0, 0, 18)
				i.AutomaticSize = Enum.AutomaticSize.X
				i.AnchorPoint = _v2(1, 0.5)
				i.BackgroundColor3 = _cr(20, 21, 28)
				i.BackgroundTransparency = 0.2
				i.Text = ""
				i.TextColor3 = E.Text
				i.Font = Enum.Font.Ubuntu
				i.TextSize = 10
				i.AutoButtonColor = _F;
				(_iw("UICorner", i)).CornerRadius = UDim.new(0, 4)
				local j = _iw("UIStroke", i)
				j.Color = E.StrokeDim
				j.Thickness = 0.8
				local k = _iw("UIPadding", i)
				k.PaddingLeft = UDim.new(0, 6)
				k.PaddingRight = UDim.new(0, 6)
				local function l()
					local c = G.Keybinds and G.Keybinds[g]
					if c and (c ~= "" and c ~= "None") then
						i.Text = (H(c)):upper()
						i.TextColor3 = _cr(240, 242, 250)
						i.Font = Enum.Font.Ubuntu
						i.TextSize = 10
						i.BackgroundColor3 = _cr(26, 28, 38)
						j.Color = _cr(60, 65, 80)
					else
						i.Text = "NONE"
						i.TextColor3 = _cr(115, 120, 135)
						i.Font = Enum.Font.Ubuntu
						i.TextSize = 9.5
						i.BackgroundColor3 = _cr(18, 19, 25)
						j.Color = E.StrokeDim
					end
				end
				p.keybindButtons[g] = l
				i.MouseButton1Click:Connect(function()
					i.Text = "..."
					i.TextColor3 = _cr(160, 165, 180)
					j.Color = _cr(160, 165, 180)
					i.BackgroundColor3 = _cr(30, 32, 42)
					local e
					e = f.UserInputService.InputBegan:Connect(function(f)
						if f.UserInputType == Enum.UserInputType.Keyboard then
							e:Disconnect()
							local h = _ts(f.KeyCode.Name)
							if
								f.KeyCode == Enum.KeyCode.Escape
								or f.KeyCode == Enum.KeyCode.Backspace
								or f.KeyCode == Enum.KeyCode.Delete
							then
								G.Keybinds[g] = "None"
							else
								G.Keybinds[g] = h
							end
							l()
							if c.autoSaveConfig then
								c.autoSaveConfig()
							end
						end
					end)
				end)
				l()
				return i
			end
			local J = _iw("ScreenGui")
			J.Name = "KatalystBlairGui"
			J.Enabled = _F
			J.ResetOnSpawn = _F
			J.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			J.DisplayOrder = 99999
			_pc(function()
				J.Parent = nil
			end)
			if not J.Parent then
				J.Parent = nil
			end
			local function K()
				local c = q.Y
				for e, g in _ip(q.active) do
					g.targetY = c
					if g.frame and g.frame.Parent then
						(f.TweenService:Create(
							g.frame,
							_tw(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
							{ Position = _un(0, q.X, 0, c) }
						)):Play()
					end
					c = (c + (g.height or 46)) + q.GAP
				end
			end
			local function L()
				if #q.queue == 0 or #q.active >= q.MAX then
					return
				end
				local c = _trm(q.queue, 1)
				local e = c.title or "Notice"
				local g = c.message or ""
				local h = c.notifType or "info"
				local i = E.Stroke
				local j = E.AccentCyan
				if h == "warning" or h == "warn" then
					i = _cr(180, 120, 20)
					j = E.Warning
				elseif h == "error" or h == "danger" then
					i = _cr(180, 40, 40)
					j = E.Danger
				elseif h == "success" then
					i = _cr(40, 160, 70)
					j = E.Success
				end
				local k = (#g > 35 or g:find("\n")) and 54 or 46
				local l = q.Y
				for c, e in _ip(q.active) do
					l = (l + (e.height or 46)) + q.GAP
				end
				local m = _iw("Frame")
				m.Name = "Blair_Notif_" .. _ts(tick())
				m.Size = _un(0, q.WIDTH, 0, k)
				m.Position = _un(0, -q.WIDTH - 20, 0, l)
				m.BackgroundColor3 = _cr(15, 16, 21)
				m.BackgroundTransparency = 0.08
				m.BorderSizePixel = 0
				m.ZIndex = 5000
				m.Parent = J;
				(_iw("UICorner", m)).CornerRadius = UDim.new(0, 8)
				local n = _iw("UIStroke", m)
				n.Color = i
				n.Thickness = 1
				local o = _iw("TextLabel", m)
				o.Size = _un(1, -20, 0, 16)
				o.Position = _un(0, 12, 0, 6)
				o.BackgroundTransparency = 1
				o.Text = e
				o.TextColor3 = E.Text
				o.Font = Enum.Font.Ubuntu
				o.TextSize = 11.5
				o.TextXAlignment = Enum.TextXAlignment.Left
				o.ZIndex = 5001
				local p = _iw("TextLabel", m)
				p.Size = _un(1, -24, 0, k - 24)
				p.Position = _un(0, 12, 0, 22)
				p.BackgroundTransparency = 1
				p.Text = g
				p.TextColor3 = E.TextSub
				p.Font = Enum.Font.Ubuntu
				p.TextSize = 11
				p.TextXAlignment = Enum.TextXAlignment.Left
				p.TextWrapped = _T
				p.ZIndex = 5001
				local r = { frame = m, height = k, targetY = l }
				_tin(q.active, r);
				(f.TweenService:Create(
					m,
					_tw(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
					{ Position = _un(0, q.X, 0, l) }
				)):Play()
				_tks(function()
					_tkw(c.duration or 3.2)
					if m and m.Parent then
						local c = r.targetY or l;
						(f.TweenService:Create(
							m,
							_tw(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
							{ Position = _un(0, -q.WIDTH - 30, 0, c), BackgroundTransparency = 1 }
						)):Play()
						_tkw(0.2)
						_pc(function()
							m:Destroy()
						end)
					end
					for c, e in _ip(q.active) do
						if e == r then
							_trm(q.active, c)
							break
						end
					end
					K()
					L()
				end)
			end
			c.showNotification = function(c, e, f, g)
				_tin(q.queue, { title = c, message = e, notifType = f or "info", duration = g })
				while #q.active < q.MAX and #q.queue > 0 do
					L()
				end
			end
			r.isMenuOpen = not u
			local function M()
				_pc(function()
					if not r.isMenuOpen then
						r.savedMouseBehavior = f.UserInputService.MouseBehavior
						r.savedMouseIconEnabled = f.UserInputService.MouseIconEnabled
					end
				end)
			end
			local function N()
				_pc(function()
					f.UserInputService.MouseBehavior = r.savedMouseBehavior
					f.UserInputService.MouseIconEnabled = r.savedMouseIconEnabled
				end)
			end
			r.mainFrame = _iw("Frame")
			r.mainFrame.Name = "KatalystBlairMainFrame"
			r.mainFrame.Size = _un(0, E.MainW, 0, E.MainH)
			r.mainFrame.Position = _un(0.5, -E.MainW / 2, 0.5, -E.MainH / 2)
			r.mainFrame.BackgroundColor3 = E.Bg
			r.mainFrame.BackgroundTransparency = 0.02
			r.mainFrame.BorderSizePixel = 0
			r.mainFrame.ClipsDescendants = _T
			r.mainFrame.Active = _T
			r.mainFrame.Visible = _F
			r.mainFrame.Parent = J;
			(_iw("UICorner", r.mainFrame)).CornerRadius = UDim.new(0, E.Radius)
			local O = _iw("UIStroke", r.mainFrame)
			O.Thickness = 1
			O.Color = E.Stroke
			local function P(c)
				local e = c.Position - r.dragStart
				r.mainFrame.Position =
					_un(r.startPos.X.Scale, r.startPos.X.Offset + e.X, r.startPos.Y.Scale, r.startPos.Y.Offset + e.Y)
			end
			local Q = _iw("Frame")
			Q.Size = _un(1, 0, 0, E.TitleH)
			Q.BackgroundColor3 = E.Sidebar
			Q.BackgroundTransparency = 0.05
			Q.BorderSizePixel = 0
			Q.Parent = r.mainFrame
			local R = _iw("Frame", Q)
			R.Size = _un(1, 0, 0, 1)
			R.Position = _un(0, 0, 1, -1)
			R.BackgroundColor3 = E.StrokeDim
			R.BorderSizePixel = 0
			local S = _iw("TextLabel", Q)
			S.Size = _un(0, 180, 1, 0)
			S.Position = _un(0, 16, 0, 0)
			S.BackgroundTransparency = 1
			S.RichText = _T
			S.Text = "<b>KATALYST BLAIR</b>  <font color='#7b7e8c'><font size='10'>v1.0.4</font></font>"
			S.TextColor3 = E.Text
			S.Font = Enum.Font.Ubuntu
			S.TextSize = 13.5
			S.TextXAlignment = Enum.TextXAlignment.Left
			Q.InputBegan:Connect(function(c)
				if
					c.UserInputType == Enum.UserInputType.MouseButton1
					or c.UserInputType == Enum.UserInputType.Touch
				then
					r.dragging = _T
					r.dragStart = c.Position
					r.startPos = r.mainFrame.Position
					c.Changed:Connect(function()
						if c.UserInputState == Enum.UserInputState.End then
							r.dragging = _F
						end
					end)
				end
			end)
			Q.InputChanged:Connect(function(c)
				if
					c.UserInputType == Enum.UserInputType.MouseMovement
					or c.UserInputType == Enum.UserInputType.Touch
				then
					r.dragInput = c
				end
			end)
			f.UserInputService.InputChanged:Connect(function(c)
				if c == r.dragInput and r.dragging then
					P(c)
				end
			end)
			local function T(c)
				if not r.mainFrame then
					return
				end
				if p.isLoadingScreenActive then
					return
				end
				if r.toggleInProgress then
					return
				end
				local e = (c ~= nil) and c or not r.mainFrame.Visible
				r.mainFrame.ClipsDescendants = _T
				if e then
					M()
					r.toggleInProgress = _T
					r.isMenuOpen = _T
					r.mainFrame.Visible = _T
					_pc(function()
						f.UserInputService.MouseBehavior = Enum.MouseBehavior.Default
						f.UserInputService.MouseIconEnabled = _T
					end)
					r.mainFrame.Size = _un(0, E.MainW * 0.88, 0, E.MainH * 0.88)
					r.mainFrame.Position = _un(0.5, -(E.MainW * 0.88) / 2, 0.5, -(E.MainH * 0.88) / 2)
					r.mainFrame.BackgroundTransparency = 1
					local c = f.TweenService:Create(
						r.mainFrame,
						_tw(0.22, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
						{ Size = _un(0, E.MainW, 0, E.MainH), Position = _un(0.5, -E.MainW / 2, 0.5, -E.MainH / 2) }
					)
					local e = f.TweenService:Create(
						r.mainFrame,
						_tw(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
						{ BackgroundTransparency = 0.02 }
					)
					c:Play()
					e:Play()
					c.Completed:Connect(function()
						r.toggleInProgress = _F
					end)
				else
					r.toggleInProgress = _T
					r.isMenuOpen = _F
					N()
					local c = f.TweenService:Create(
						r.mainFrame,
						_tw(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
						{
							Size = _un(0, E.MainW * 0.88, 0, E.MainH * 0.88),
							Position = _un(0.5, -(E.MainW * 0.88) / 2, 0.5, -(E.MainH * 0.88) / 2),
						}
					)
					local e = f.TweenService:Create(
						r.mainFrame,
						_tw(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
						{ BackgroundTransparency = 1 }
					)
					c:Play()
					e:Play()
					c.Completed:Connect(function()
						r.mainFrame.Visible = _F
						r.toggleInProgress = _F
					end)
				end
			end
			local U = _iw("TextButton", Q)
			U.Size = _un(0, 24, 0, 24)
			U.Position = _un(1, -54, 0.5, -12)
			U.BackgroundTransparency = 1
			U.Text = "—"
			U.TextColor3 = E.TextSub
			U.Font = Enum.Font.Ubuntu
			U.TextSize = 14
			U.AutoButtonColor = _F
			U.MouseButton1Click:Connect(function()
				T(_F)
			end)
			local V = _iw("ImageButton", Q)
			V.Size = _un(0, 20, 0, 20)
			V.Position = _un(1, -24, 0.5, -10)
			V.BackgroundTransparency = 1
			V.Image = "rbxassetid://7743878857"
			V.ImageColor3 = E.TextSub
			V.ScaleType = Enum.ScaleType.Fit
			V.AutoButtonColor = _F
			V.MouseButton1Click:Connect(function()
				_pc(_G.Blair_Cleanup)
			end)
			if u then
				local c = _iw("ImageButton")
				c.Name = "BlairMobileToggleBtn"
				c.Size = _un(0, 42, 0, 42)
				c.Position = _un(0, 16, 0.5, -21)
				c.BackgroundColor3 = _cr(15, 16, 22)
				c.BackgroundTransparency = 0.2
				c.Image = "rbxassetid://7733964719"
				c.ImageColor3 = E.Text
				c.Parent = J;
				(_iw("UICorner", c)).CornerRadius = UDim.new(1, 0)
				local e = _iw("UIStroke", c)
				e.Color = E.Stroke
				e.Thickness = 1.2
				c.MouseButton1Click:Connect(function()
					T()
				end)
			end
			r.applyTheme = function(c)
				r.currentThemeName = c or "Default"
				local e = F[r.currentThemeName] or F.Default
				local f = E.Bg
				local g = E.Sidebar
				local h = E.Card
				local i = E.Elevated
				local j = E.Stroke
				local k = E.StrokeDim
				local l = E.Accent
				local m = E.AccentCyan
				E.Bg = e.Bg
				E.Sidebar = e.Sidebar
				E.Card = e.Card
				E.Elevated = e.Elevated
				E.Stroke = e.Stroke
				E.StrokeDim = e.StrokeDim
				E.Accent = e.Accent
				E.AccentCyan = e.AccentCyan
				if not r.mainFrame then
					return
				end
				r.mainFrame.BackgroundColor3 = E.Bg
				O.Color = E.Stroke
				if r.sidebar then
					r.sidebar.BackgroundColor3 = E.Sidebar
				end
				for c, e in _ip(J:GetDescendants()) do
					if e:IsA("GuiObject") then
						local c = e.Name
						local n = c:lower()
						if e.BackgroundColor3 == f then
							e.BackgroundColor3 = E.Bg
						elseif e.BackgroundColor3 == g then
							e.BackgroundColor3 = E.Sidebar
						elseif e.BackgroundColor3 == h then
							e.BackgroundColor3 = E.Card
						elseif e.BackgroundColor3 == i then
							e.BackgroundColor3 = E.Elevated
						elseif e.BackgroundColor3 == j then
							e.BackgroundColor3 = E.Stroke
						elseif e.BackgroundColor3 == k then
							e.BackgroundColor3 = E.StrokeDim
						end
						local o = e:FindFirstChildOfClass("UIStroke")
						if o then
							if o.Color == j then
								o.Color = E.Stroke
							elseif o.Color == k then
								o.Color = E.StrokeDim
							elseif o.Color == l then
								o.Color = E.Accent
							end
						end
						if (e:IsA("ImageLabel") or e:IsA("ImageButton")) and not n:find("logo") then
							if e.ImageColor3 == l then
								e.ImageColor3 = E.Accent
							elseif e.ImageColor3 == m then
								e.ImageColor3 = E.AccentCyan
							elseif e.ImageColor3 == j then
								e.ImageColor3 = E.Stroke
							elseif e.ImageColor3 == k then
								e.ImageColor3 = E.StrokeDim
							end
						end
						if e:IsA("TextLabel") or e:IsA("TextButton") then
							if e.TextColor3 == l then
								e.TextColor3 = E.Accent
							elseif e.TextColor3 == m then
								e.TextColor3 = E.AccentCyan
							end
						end
					end
				end
			end
			c.connectEvent((game:GetService("RunService")).RenderStepped, function()
				if r.mainFrame and r.mainFrame.Visible then
					_pc(function()
						f.UserInputService.MouseBehavior = Enum.MouseBehavior.Default
						f.UserInputService.MouseIconEnabled = _T
					end)
				end
			end)
			c.connectEvent(f.UserInputService.InputBegan, function(c, e)
				if e then
					return
				end
				if c.KeyCode == r.toggleKeycode then
					T()
					return
				end
				if c.UserInputType == Enum.UserInputType.Keyboard and G.Keybinds then
					local e = c.KeyCode.Name
					for c, f in _pr(G.Keybinds) do
						if f and (f ~= "None" and f == e) then
							local e = p.keybindActions[c]
							if e then
								_tks(function()
									_pc(e)
								end)
							end
						end
					end
				end
			end)
			local W = _iw("Frame", Q)
			W.Size = _un(0, u and 150 or 200, 0, 24)
			W.Position = _un(1, -64, 0.5, 0)
			W.AnchorPoint = _v2(1, 0.5)
			W.BackgroundColor3 = E.Card
			W.BackgroundTransparency = 0.45
			(_iw("UICorner", W)).CornerRadius = UDim.new(0, 6)
			local X = _iw("UIStroke", W)
			X.Color = E.StrokeDim
			X.Thickness = 0.85
			local Y = _iw("ImageLabel", W)
			Y.Size = _un(0, 13, 0, 13)
			Y.Position = _un(0, 7, 0.5, -6.5)
			Y.BackgroundTransparency = 1
			Y.Image = "rbxassetid://7733954760"
			Y.ImageColor3 = E.TextSub
			Y.ScaleType = Enum.ScaleType.Fit
			local Z = _iw("TextBox", W)
			Z.Size = _un(1, -44, 1, 0)
			Z.Position = _un(0, 24, 0, 0)
			Z.BackgroundTransparency = 1
			Z.Text = ""
			Z.PlaceholderText = u and "Search..." or "Search... (Ctrl+F)"
			Z.PlaceholderColor3 = E.Muted
			Z.TextColor3 = E.Text
			Z.Font = Enum.Font.Ubuntu
			Z.TextSize = 11
			Z.TextXAlignment = Enum.TextXAlignment.Left
			Z.ClearTextOnFocus = _F
			local ab = _iw("TextButton", W)
			ab.Size = _un(0, 16, 0, 16)
			ab.Position = _un(1, -19, 0.5, -8)
			ab.BackgroundTransparency = 1
			ab.Text = "×"
			ab.TextColor3 = E.TextSub
			ab.Font = Enum.Font.Ubuntu
			ab.TextSize = 14
			ab.Visible = _F
			local bb = 50
			r.sidebar = _iw("Frame", r.mainFrame)
			r.sidebar.Size = _un(0, bb, 1, -E.TitleH)
			r.sidebar.Position = _un(0, 0, 0, E.TitleH)
			r.sidebar.BackgroundColor3 = E.Sidebar
			r.sidebar.BackgroundTransparency = 0.05
			r.sidebar.BorderSizePixel = 0
			local cb = _iw("Frame", r.sidebar)
			cb.Size = _un(0, 1, 1, 0)
			cb.Position = _un(1, -1, 0, 0)
			cb.BackgroundColor3 = E.StrokeDim
			cb.BorderSizePixel = 0
			local db = _iw("ScrollingFrame", r.sidebar)
			db.Size = _un(1, 0, 1, -8)
			db.Position = _un(0, 0, 0, 4)
			db.BackgroundTransparency = 1
			db.BorderSizePixel = 0
			db.ScrollBarThickness = 0
			db.CanvasSize = _un(0, 0, 0, 0)
			db.AutomaticCanvasSize = Enum.AutomaticSize.Y
			local eb = _iw("UIListLayout", db)
			eb.Padding = UDim.new(0, 6)
			eb.HorizontalAlignment = Enum.HorizontalAlignment.Center
			eb.SortOrder = Enum.SortOrder.LayoutOrder
			local fb = _iw("Frame", r.mainFrame)
			fb.Size = _un(1, -bb - 16, 1, -E.TitleH - 15482865 % 15482853)
			fb.Position = _un(0, bb + 8, 0, E.TitleH + 6)
			fb.BackgroundTransparency = 1
			local gb = _iw("Folder", fb)
			gb.Name = "Tabs"
			local hb = _iw("CanvasGroup", fb)
			hb.Size = _un(1, 0, 1, 0)
			hb.BackgroundTransparency = 1
			hb.Visible = _F
			local ib = _iw("ScrollingFrame", hb)
			ib.Size = _un(1, 0, 1, 0)
			ib.BackgroundTransparency = 1
			ib.BorderSizePixel = 0
			ib.ScrollBarThickness = 2
			ib.ScrollBarImageColor3 = E.Accent
			local jb = _iw("UIPadding", ib)
			jb.PaddingTop = UDim.new(0, 4)
			jb.PaddingBottom = UDim.new(0, 24)
			jb.PaddingRight = UDim.new(0, 4)
			local kb = _iw("UIListLayout", ib)
			kb.Padding = UDim.new(0, 6);
			(kb:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function()
				ib.CanvasSize = _un(0, 0, 0, kb.AbsoluteContentSize.Y + 30)
			end)
			local lb = _iw("TextLabel", ib)
			lb.Size = _un(1, 0, 0, 24)
			lb.BackgroundTransparency = 1
			lb.Text = "Filter features across all tabs."
			lb.TextColor3 = E.TextSub
			lb.Font = Enum.Font.Ubuntu
			lb.TextSize = 11.5
			lb.TextXAlignment = Enum.TextXAlignment.Left
			local mb = _iw("Frame", ib)
			mb.Size = _un(1, 0, 0, 0)
			mb.BackgroundTransparency = 1
			mb.AutomaticSize = Enum.AutomaticSize.Y
			local nb = _iw("UIListLayout", mb)
			nb.Padding = UDim.new(0, 4)
			local function ob(c)
				if not c then
					return ""
				end
				return ((((_ts(c)):gsub("<[^>]+>", "")):gsub("%s*%+", "")):gsub("%s*%b()", "")):gsub(
					"^%s*(.-)%s*$",
					"%1"
				)
			end
			local function pb(c)
				if not c or not c.name or c.name == "" then
					return
				end
				local e = ob(c.name)
				if e == "" then
					return
				end
				_tin(
					r.searchableFeatures,
					{
						name = e,
						rawLabel = c.name,
						tabName = c.tabName or r.currentBuildingTabName or "Home",
						sectionName = c.sectionName or r.currentBuildingSectionName or "General",
						controlType = c.controlType or "Toggle",
						container = c.container,
						isPremium = c.isPremium or w(c.name),
						callback = c.callback,
					}
				)
			end
			local function qb(c)
				if r.activeTab == c and not hb.Visible then
					return
				end
				if hb then
					hb.Visible = _F
				end
				if Z and Z.Text ~= "" then
					Z.Text = ""
					ab.Visible = _F
				end
				for e, g in _pr(r.tabButtons) do
					local h = g:FindFirstChild("Icon")
					local i = g:FindFirstChild("ActiveIndicator")
					local j = g:FindFirstChildOfClass("UIStroke")
					if e == c then
						(f.TweenService:Create(
							g,
							_tw(0.18),
							{ BackgroundColor3 = _cr(18, 20, 26), BackgroundTransparency = 0.1 }
						)):Play()
						if j then
							(f.TweenService:Create(j, _tw(0.18), { Transparency = 0, Color = _cr(255, 255, 255) })):Play()
						end
						if h then
							(f.TweenService:Create(
								h,
								_tw(0.18),
								{ ImageColor3 = _cr(255, 255, 255), ImageTransparency = 0 }
							)):Play()
						end
						if i then
							(f.TweenService:Create(
								i,
								_tw(0.18),
								{ BackgroundTransparency = 0, Size = _un(0, 3, 0.7, 0) }
							)):Play()
						end
					else
						(f.TweenService:Create(
							g,
							_tw(0.18),
							{ BackgroundColor3 = _cr(15, 16, 21), BackgroundTransparency = 1 }
						)):Play()
						if j then
							(f.TweenService:Create(j, _tw(0.18), { Transparency = 1 })):Play()
						end
						if h then
							(f.TweenService:Create(
								h,
								_tw(0.18),
								{ ImageColor3 = _cr(255, 255, 255), ImageTransparency = 0.35 }
							)):Play()
						end
						if i then
							(f.TweenService:Create(
								i,
								_tw(0.18),
								{ BackgroundTransparency = 1, Size = _un(0, 0, 0.7, 0) }
							)):Play()
						end
					end
				end
				for e, g in _pr(r.tabContainers) do
					if e == c then
						g.Visible = _T
						g.GroupTransparency = 1
						(f.TweenService:Create(g, _tw(0.2), { GroupTransparency = 0 })):Play()
					else
						g.Visible = _F
					end
				end
				r.activeTab = c
			end
			local function rb(c)
				if not c then
					return
				end
				if Z then
					Z.Text = ""
					Z:ReleaseFocus()
				end
				if ab then
					ab.Visible = _F
				end
				if hb then
					hb.Visible = _F
				end
				local e = c.tabName or "Home"
				qb(e)
				_tks(function()
					_tkw(0.12)
					local g = r.tabScrollByName[e]
					local h = c.container
					if g and (h and h:IsDescendantOf(g)) then
						_pc(function()
							local c = g.AbsolutePosition.Y
							local e = h.AbsolutePosition.Y
							local f = g.CanvasPosition.Y
							local i = (f + (e - c)) - 50
							g.CanvasPosition = _v2(0, _mx(0, i))
						end)
						_pc(function()
							local c = h:FindFirstChildOfClass("UIStroke")
							if c then
								local e = c.Color
								c.Color = E.AccentCyan
								c.Thickness = 2
								(f.TweenService:Create(c, _tw(1.2), { Color = e, Thickness = 0.9 })):Play()
							end
						end)
					end
				end)
			end
			local function sb(c)
				for c, e in _ip(r.renderedResultCards) do
					if e and e.Parent then
						e:Destroy()
					end
				end
				r.renderedResultCards = {}
				if not c or c == "" then
					return
				end
				local e = {}
				for f, g in _ip(r.searchableFeatures) do
					if
						(g.name:lower()):find(c, 1, _T) or (g.sectionName and (g.sectionName:lower()):find(c, 1, _T))
					then
						_tin(e, g)
					end
				end
				lb.Text = _sf('Found %d feature(s) matching "%s"', #e, c)
				for c, e in _ip(e) do
					local f = _iw("Frame", mb)
					f.Size = _un(1, 0, 0, 36)
					f.BackgroundColor3 = E.Card
					f.BackgroundTransparency = 0.5
					(_iw("UICorner", f)).CornerRadius = UDim.new(0, E.CardRadius)
					local g = _iw("UIStroke", f)
					g.Color = E.StrokeDim
					local h = _iw("TextLabel", f)
					h.Size = _un(1, -90, 1, 0)
					h.Position = _un(0, 10, 0, 0)
					h.BackgroundTransparency = 1
					h.Text = e.tabName:upper() .. (" › " .. (e.name .. (e.isPremium and " [👑]" or "")))
					h.TextColor3 = E.Text
					h.Font = Enum.Font.Ubuntu
					h.TextSize = 12
					h.TextXAlignment = Enum.TextXAlignment.Left
					local i = _iw("TextButton", f)
					i.Size = _un(0, 68, 0, 22)
					i.Position = _un(1, -76, 0.5, -11)
					i.BackgroundColor3 = E.Elevated
					i.Text = "GO TO ➔"
					i.TextColor3 = E.Text
					i.Font = Enum.Font.Ubuntu
					i.TextSize = 10
					(_iw("UICorner", i)).CornerRadius = UDim.new(0, 5)
					i.MouseButton1Click:Connect(function()
						rb(e)
					end)
					_tin(r.renderedResultCards, f)
				end
			end
			(Z:GetPropertyChangedSignal("Text")):Connect(function()
				local c = (Z.Text:gsub("^%s*(.-)%s*$", "%1")):lower()
				if #c == 0 then
					ab.Visible = _F
					hb.Visible = _F
					if r.activeTab and r.tabContainers[r.activeTab] then
						r.tabContainers[r.activeTab].Visible = _T
					end
				else
					ab.Visible = _T
					for c, e in _pr(r.tabContainers) do
						e.Visible = _F
					end
					hb.Visible = _T
					sb(c)
				end
			end)
			ab.MouseButton1Click:Connect(function()
				Z.Text = ""
				ab.Visible = _F
				hb.Visible = _F
				if r.activeTab and r.tabContainers[r.activeTab] then
					r.tabContainers[r.activeTab].Visible = _T
				end
			end)
			_G.Blair_UpdatePremiumUIState = function()
				local e = c.isPremiumActive()
				if hc and hc.Set then
					hc:Set("👑 License Status: " .. (e and "PREMIUM" or "FREE"))
				end
				if gc and gc.Set then
					gc:Set("👑 License Status: " .. (e and "PREMIUM" or "FREE"))
				end
				for c, f in _ip(p.registeredPremiumLabels) do
					_pc(function()
						if f.labelObj and f.labelObj.Parent then
							if e then
								f.labelObj.Text = f.originalText
							else
								if f.isPrem then
									f.labelObj.Text = f.originalText .. " +"
								else
									f.labelObj.Text = f.originalText
								end
							end
						end
					end)
				end
			end
			s.createTab = function(c, e, f, g)
				r.currentBuildingTabName = c
				r.currentBuildingSectionName = "General"
				local h = _iw("TextButton", db)
				h.Name = c .. "TabBtn"
				h.LayoutOrder = g or 0
				h.Size = _un(0, 34, 0, 34)
				h.BackgroundColor3 = _cr(18, 20, 26)
				h.BackgroundTransparency = 1
				h.Text = ""
				h.AutoButtonColor = _F;
				(_iw("UICorner", h)).CornerRadius = UDim.new(0, 7)
				local i = _iw("UIStroke", h)
				i.Color = _cr(255, 255, 255)
				i.Thickness = 1.2
				i.Transparency = 1
				local j = _iw("Frame", h)
				j.Name = "ActiveIndicator"
				j.Size = _un(0, 0, 0.7, 0)
				j.Position = _un(0, -6, 0.15, 0)
				j.BackgroundColor3 = _cr(255, 255, 255)
				j.BorderSizePixel = 0
				j.BackgroundTransparency = 1
				(_iw("UICorner", j)).CornerRadius = UDim.new(1, 0)
				local k = _iw("ImageLabel", h)
				k.Name = "Icon"
				k.Size = _un(0, 20, 0, 20)
				k.Position = _un(0.5, -10, 0.5, -10)
				k.BackgroundTransparency = 1
				k.Image = e or "rbxassetid://7733960981"
				k.ImageColor3 = _cr(255, 255, 255)
				k.ImageTransparency = 0.35
				k.ScaleType = Enum.ScaleType.Fit
				h.MouseButton1Click:Connect(function()
					qb(c)
				end)
				r.tabButtons[c] = h
				local l = _iw("CanvasGroup", gb)
				l.Name = c .. "TabContainer"
				l.Size = _un(1, 0, 1, 0)
				l.BackgroundTransparency = 1
				l.BorderSizePixel = 0
				l.Visible = _F
				local m = _iw("ScrollingFrame", l)
				m.Size = _un(1, 0, 1, 0)
				m.BackgroundTransparency = 1
				m.BorderSizePixel = 0
				m.ScrollBarThickness = 2
				m.ScrollBarImageColor3 = E.Accent
				m.ScrollBarImageTransparency = 0.5
				local n = _iw("UIPadding", m)
				n.PaddingTop = UDim.new(0, 4)
				n.PaddingBottom = UDim.new(0, 30)
				n.PaddingRight = UDim.new(0, 6)
				local o = _iw("UIListLayout", m)
				o.Padding = UDim.new(0, 6)
				o.SortOrder = Enum.SortOrder.LayoutOrder;
				(o:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function()
					m.CanvasSize = _un(0, 0, 0, o.AbsoluteContentSize.Y + 36)
				end)
				local p = _iw("Frame", m)
				p.Size = _un(1, 0, 0, 28)
				p.BackgroundTransparency = 1
				p.LayoutOrder = -100
				local q = _iw("TextLabel", p)
				q.Size = _un(1, 0, 1, 0)
				q.Position = _un(0, 4, 0, 0)
				q.BackgroundTransparency = 1
				q.Text = f or c
				q.TextColor3 = E.Text
				q.Font = Enum.Font.Ubuntu
				q.TextSize = 14
				q.TextXAlignment = Enum.TextXAlignment.Left
				r.tabContainers[c] = l
				r.tabScrollByName[c] = m
				return m
			end
			s.createSection = function(c, e, f)
				r.currentBuildingSectionName = e
				local g = _iw("Frame", c)
				g.Size = _un(1, 0, 0, 22)
				g.BackgroundTransparency = 1
				g.BorderSizePixel = 0
				local h = _iw("TextLabel", g)
				h.Size = _un(1, -8, 1, 0)
				h.Position = _un(0, 4, 0, 0)
				h.BackgroundTransparency = 1
				h.Text = e:upper()
				h.TextColor3 = f or E.TextSub
				h.Font = Enum.Font.Ubuntu
				h.TextSize = 10.5
				h.TextXAlignment = Enum.TextXAlignment.Left
			end
			s.createToggle = function(e, g, h, i, j, k)
				local l = w(g)
				local m = g
				if not c.isPremiumActive() and l then
					m = g .. " +"
				end
				local n = _iw("Frame", e)
				n.Size = _un(1, 0, 0, 32)
				n.BackgroundColor3 = E.Card
				n.BackgroundTransparency = 0.5
				n.BorderSizePixel = 0
				(_iw("UICorner", n)).CornerRadius = UDim.new(0, E.CardRadius)
				local o = _iw("UIStroke", n)
				o.Color = E.StrokeDim
				o.Thickness = 0.9
				local q = h
				if q and (l and not c.isPremiumActive()) then
					q = _F
				end
				local r = _iw("TextButton", n)
				r.Size = _un(0, 16, 0, 16)
				r.Position = _un(0, 10, 0.5, -8)
				r.BackgroundColor3 = q and E.Text or E.Elevated
				r.BackgroundTransparency = q and 0 or 0.6
				r.Text = ""
				r.AutoButtonColor = _F;
				(_iw("UICorner", r)).CornerRadius = UDim.new(0, 4)
				local s = _iw("UIStroke", r)
				s.Color = q and E.Text or E.Stroke
				s.Thickness = 0.8
				local t = _iw("ImageLabel", r)
				t.Size = _un(0, 12, 0, 12)
				t.Position = _un(0.5, -6, 0.5, -6)
				t.BackgroundTransparency = 1
				t.Image = "rbxassetid://7733715400"
				t.ImageColor3 = _cr(15, 16, 21)
				t.ScaleType = Enum.ScaleType.Fit
				t.Visible = not not q
				local u = k ~= nil
				local v = _iw("TextLabel", n)
				v.Size = u and _un(1, -120, 1, 0) or _un(1, -50, 1, 0)
				v.Position = _un(0, 34, 0, 0)
				v.BackgroundTransparency = 1
				v.Text = m
				v.TextColor3 = E.Text
				v.Font = Enum.Font.Ubuntu
				v.TextSize = 12
				v.TextXAlignment = Enum.TextXAlignment.Left
				_tin(p.registeredPremiumLabels, { labelObj = v, originalText = g, isPrem = l })
				local x = q
				local function y(e, g)
					if e and (l and not c.isPremiumActive()) then
						e = _F
					end
					x = e;
					(f.TweenService:Create(
						r,
						_tw(0.15),
						{ BackgroundColor3 = x and E.Text or E.Elevated, BackgroundTransparency = x and 0 or 0.6 }
					)):Play()
					t.Visible = not not x;
					(f.TweenService:Create(s, _tw(0.15), { Color = x and E.Text or E.Stroke })):Play()
					if not g and i then
						_pc(i, e)
					end
					if not g and c.autoSaveConfig then
						c.autoSaveConfig()
					end
				end
				local function z()
					if not c.isPremiumActive() and l then
						c.showNotification(
							"Premium Feature",
							"Unlock Premium in Configs tab to use this feature!",
							"warning"
						)
						y(_F)
						return
					end
					local e = not x
					y(e)
				end
				if k and k ~= "" then
					p.keybindActions[k] = z
				end
				r.MouseButton1Click:Connect(z)
				local A = _iw("TextButton", n)
				A.Size = _un(1, u and -70 or 0, 1, 0)
				A.BackgroundTransparency = 1
				A.Text = ""
				A.MouseButton1Click:Connect(z)
				if u then
					local c = I(n, k, z)
					c.Position = _un(1, -10, 0.5, 0)
				end
				local B = {
					setValue = y,
					Set = function(c, e, f)
						y(e, f)
					end,
					container = n,
				}
				pb({ name = g, controlType = "Toggle", container = n, callback = z })
				return B
			end
			s.createCollapsibleToggle = function(e, g, h, i, j, k)
				local l = w(g)
				local m = g
				if not c.isPremiumActive() and l then
					m = g .. " +"
				end
				local n = _iw("Frame", e)
				n.Size = _un(1, 0, 0, 0)
				n.BackgroundTransparency = 1
				n.AutomaticSize = Enum.AutomaticSize.Y
				local o = _iw("UIListLayout", n)
				o.SortOrder = Enum.SortOrder.LayoutOrder
				o.Padding = UDim.new(0, 4)
				local q = _iw("TextButton", n)
				q.Size = _un(1, 0, 0, 32)
				q.BackgroundTransparency = 1
				q.Text = ""
				q.AutoButtonColor = _F
				q.LayoutOrder = 1
				local r = _iw("Frame", q)
				r.Size = _un(1, 0, 1, 0)
				r.BackgroundColor3 = E.Card
				r.BackgroundTransparency = 0.5
				(_iw("UICorner", r)).CornerRadius = UDim.new(0, E.CardRadius)
				local t = _iw("UIStroke", r)
				t.Color = E.StrokeDim
				t.Thickness = 0.9
				local u = _iw("ImageLabel", r)
				u.Size = _un(0, 14, 0, 14)
				u.Position = _un(0, 10, 0.5, -7)
				u.BackgroundTransparency = 1
				u.Image = "rbxassetid://7733717755"
				u.ImageColor3 = E.TextSub
				u.ScaleType = Enum.ScaleType.Fit
				local v = k ~= nil
				local x = _iw("TextLabel", r)
				x.Size = v and _un(1, -145, 1, 0) or _un(1, -80, 1, 0)
				x.Position = _un(0, 28, 0, 0)
				x.BackgroundTransparency = 1
				x.Text = m
				x.TextColor3 = E.Text
				x.Font = Enum.Font.Ubuntu
				x.TextSize = 12
				x.TextXAlignment = Enum.TextXAlignment.Left
				_tin(p.registeredPremiumLabels, { labelObj = x, originalText = g, isPrem = l })
				local y = _iw("TextButton", r)
				y.Size = _un(0, 32, 0, 16)
				y.Position = _un(1, -42, 0.5, -8)
				y.BackgroundColor3 = h and E.Text or E.Elevated
				y.Text = ""
				y.AutoButtonColor = _F;
				(_iw("UICorner", y)).CornerRadius = UDim.new(1, 0)
				local z = _iw("Frame", y)
				z.Size = _un(0, 12, 0, 12)
				z.Position = h and _un(1, -14, 0.5, -6) or _un(0, 2, 0.5, -6)
				z.BackgroundColor3 = h and _cr(15, 16, 21) or _cr(180, 180, 190);
				(_iw("UICorner", z)).CornerRadius = UDim.new(1, 0)
				local A = _iw("Frame", n)
				A.Size = _un(1, 0, 0, 0)
				A.BackgroundTransparency = 1
				A.ClipsDescendants = _T
				A.LayoutOrder = 2
				local B = _iw("UIListLayout", A)
				B.SortOrder = Enum.SortOrder.LayoutOrder
				B.Padding = UDim.new(0, 4)
				local C = _iw("UIPadding", A)
				C.PaddingLeft = UDim.new(0, 14)
				C.PaddingRight = UDim.new(0, 2)
				local D = _F
				local F = h
				local function G(c)
					if c == nil then
						D = not D
					else
						D = c
					end
					(f.TweenService:Create(u, _tw(0.2), { Rotation = D and 90 or 0 })):Play()
					local e = D and B.AbsoluteContentSize.Y or 0
					(f.TweenService:Create(
						A,
						_tw(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
						{ Size = _un(1, 0, 0, e) }
					)):Play()
				end
				local function H(e, g)
					if e and (l and not c.isPremiumActive()) then
						e = _F
					end
					F = e;
					(f.TweenService:Create(y, _tw(0.15), { BackgroundColor3 = F and E.Text or E.Elevated })):Play();
					(f.TweenService:Create(
						z,
						_tw(0.15),
						{
							Position = F and _un(1, -14, 0.5, -6) or _un(0, 2, 0.5, -6),
							BackgroundColor3 = F and _cr(15, 16, 21) or _cr(180, 180, 190),
						}
					)):Play()
					if not g and i then
						_pc(i, e)
					end
					if not g and c.autoSaveConfig then
						c.autoSaveConfig()
					end
				end
				local function J()
					if not c.isPremiumActive() and l then
						c.showNotification("Premium Feature", "Unlock Premium in Configs tab!", "warning")
						H(_F)
						return
					end
					H(not F)
				end
				if k and k ~= "" then
					p.keybindActions[k] = J
				end
				y.MouseButton1Click:Connect(J)
				if v then
					local c = I(r, k, J)
					c.Position = _un(1, -50, 0.5, 0)
				end
				q.MouseButton1Click:Connect(function()
					G()
				end);
				(B:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function()
					if D then
						A.Size = _un(1, 0, 0, B.AbsoluteContentSize.Y)
					end
				end)
				local K = {
					setValue = H,
					Set = function(c, e, f)
						H(e, f)
					end,
					toggleExpand = G,
					content = A,
					container = n,
					AddToggle = function(c, e)
						return s.createToggle(A, e.Name, e.Default, e.Callback)
					end,
					AddSlider = function(c, e)
						return s.createSlider(
							A,
							e.Name,
							e.Min,
							e.Max,
							e.Default,
							e.Callback,
							nil,
							e.Increment,
							e.ValueName
						)
					end,
					AddColorpicker = function(c, e)
						return s.createColorWheel(A, e.Name, e.Default, e.Callback)
					end,
					AddDropdown = function(c, e)
						return s.createSelector(A, e.Name, e.Options, e.Options, e.Default, e.Callback)
					end,
				}
				pb({
					name = g,
					controlType = "Toggle",
					container = n,
					callback = function()
						H(not F)
					end,
				})
				return K
			end
			s.createSlider = function(e, g, h, i, j, k, l, m, n)
				n = n or ""
				local o = _iw("Frame", e)
				o.Size = _un(1, 0, 0, 38)
				o.BackgroundColor3 = E.Card
				o.BackgroundTransparency = 0.5
				(_iw("UICorner", o)).CornerRadius = UDim.new(0, E.CardRadius)
				local p = _iw("UIStroke", o)
				p.Color = E.StrokeDim
				p.Thickness = 0.9
				local q = _iw("TextLabel", o)
				q.Size = _un(0.6, 0, 0, 18)
				q.Position = _un(0, 10, 0, 4)
				q.BackgroundTransparency = 1
				q.Text = g
				q.TextColor3 = E.Text
				q.Font = Enum.Font.Ubuntu
				q.TextSize = 12
				q.TextXAlignment = Enum.TextXAlignment.Left
				local function r(c)
					local e = _tn(c) or 0
					if type(m) == "number" and (m > 0 and m < 0.1) then
						return _sf("%.2f%s", e, n)
					end
					return _ts(math.round(e * 100) / 100) .. n
				end
				local s = j or h
				local t = _iw("TextBox", o)
				t.Size = _un(0, 100, 0, 18)
				t.Position = _un(1, -110, 0, 4)
				t.BackgroundTransparency = 1
				t.Text = r(s)
				t.TextColor3 = E.TextSub
				t.Font = Enum.Font.Ubuntu
				t.TextSize = 11
				t.TextXAlignment = Enum.TextXAlignment.Right
				t.ClearTextOnFocus = _F
				local u = _iw("TextButton", o)
				u.Size = _un(1, -20, 0, 14)
				u.Position = _un(0, 10, 0, 20)
				u.BackgroundTransparency = 1
				u.Text = ""
				u.AutoButtonColor = _F
				local v = _iw("Frame", u)
				v.Size = _un(1, 0, 0, 3)
				v.Position = _un(0, 0, 0.5, -1.5)
				v.BackgroundColor3 = _cr(32, 34, 43)
				v.BorderSizePixel = 0
				(_iw("UICorner", v)).CornerRadius = UDim.new(1, 0)
				local w = _iw("Frame", v)
				w.Size = _un(0, 0, 1, 0)
				w.BackgroundColor3 = E.Text
				w.BorderSizePixel = 0
				(_iw("UICorner", w)).CornerRadius = UDim.new(1, 0)
				local x = _iw("Frame", v)
				x.Size = _un(0, 10, 0, 10)
				x.Position = _un(0, -5, 0.5, -5)
				x.BackgroundColor3 = _cr(255, 255, 255)
				x.BorderSizePixel = 0
				(_iw("UICorner", x)).CornerRadius = UDim.new(1, 0)
				local function y(e, f)
					s = _mc(_tn(e) or h, h, i)
					local g = _mc((s - h) / (i - h), 0, 1)
					w.Size = _un(g, 0, 1, 0)
					x.Position = _un(g, -5, 0.5, -5)
					if not t:IsFocused() then
						t.Text = r(s)
					end
					if not f and k then
						_pc(k, s)
					end
					if not f and c.autoSaveConfig then
						c.autoSaveConfig()
					end
				end
				local function z(c)
					local e = u.AbsoluteSize.X
					if e <= 0 then
						e = 180
					end
					local f = _mc(c.Position.X - u.AbsolutePosition.X, 0, e)
					local g = f / e
					local j = h + (i - h) * g
					if type(m) == "number" and m > 0 then
						j = math.round(j / m) * m
					else
						j = math.round(j)
					end
					y(j)
				end
				local A = _F
				u.InputBegan:Connect(function(c)
					if
						c.UserInputType == Enum.UserInputType.MouseButton1
						or c.UserInputType == Enum.UserInputType.Touch
					then
						A = _T
						z(c)
					end
				end)
				f.UserInputService.InputChanged:Connect(function(c)
					if
						A
						and (
							c.UserInputType == Enum.UserInputType.MouseMovement
							or c.UserInputType == Enum.UserInputType.Touch
						)
					then
						z(c)
					end
				end)
				f.UserInputService.InputEnded:Connect(function(c)
					if
						c.UserInputType == Enum.UserInputType.MouseButton1
						or c.UserInputType == Enum.UserInputType.Touch
					then
						A = _F
					end
				end)
				y(j or h, _T)
				local B = {
					setValue = y,
					Set = function(c, e)
						y(e)
					end,
					container = o,
				}
				pb({ name = g, controlType = "Slider", container = o, callback = k })
				return B
			end
			s.createSelector = function(e, g, h, i, j, k)
				h = h or {}
				i = i or h
				local l = _iw("Frame", e)
				l.Size = _un(1, 0, 0, 0)
				l.BackgroundTransparency = 1
				l.AutomaticSize = Enum.AutomaticSize.Y
				local m = _iw("UIListLayout", l)
				m.SortOrder = Enum.SortOrder.LayoutOrder
				m.Padding = UDim.new(0, 3)
				local n = _iw("TextButton", l)
				n.Size = _un(1, 0, 0, 32)
				n.BackgroundColor3 = E.Card
				n.BackgroundTransparency = 0.5
				n.Text = ""
				n.AutoButtonColor = _F
				n.LayoutOrder = 1
				(_iw("UICorner", n)).CornerRadius = UDim.new(0, E.CardRadius)
				local o = _iw("UIStroke", n)
				o.Color = E.StrokeDim
				o.Thickness = 0.9
				local p = _iw("TextLabel", n)
				p.Size = _un(1, -155, 1, 0)
				p.Position = _un(0, 10, 0, 0)
				p.BackgroundTransparency = 1
				p.Text = g
				p.TextColor3 = E.Text
				p.Font = Enum.Font.Ubuntu
				p.TextSize = 12
				p.TextXAlignment = Enum.TextXAlignment.Left
				local q = _iw("Frame", n)
				q.Size = _un(0, 130, 0, 22)
				q.Position = _un(1, -138, 0.5, -11)
				q.BackgroundColor3 = E.Elevated;
				(_iw("UICorner", q)).CornerRadius = UDim.new(0, 5)
				local r = _iw("TextLabel", q)
				r.Size = _un(1, -22, 1, 0)
				r.Position = _un(0, 8, 0, 0)
				r.BackgroundTransparency = 1
				r.Text = _ts(j or "None")
				r.TextColor3 = _cr(240, 242, 250)
				r.Font = Enum.Font.Ubuntu
				r.TextSize = 11
				r.TextXAlignment = Enum.TextXAlignment.Left
				local s = _iw("ImageLabel", q)
				s.Size = _un(0, 14, 0, 14)
				s.Position = _un(1, -18, 0.5, -7)
				s.BackgroundTransparency = 1
				s.Image = "rbxassetid://7733717447"
				s.ImageColor3 = E.TextSub
				s.ScaleType = Enum.ScaleType.Fit
				local t = _iw("Frame", l)
				t.Size = _un(1, 0, 0, 0)
				t.BackgroundColor3 = _cr(15, 16, 21)
				t.BackgroundTransparency = 0.15
				t.Visible = _F
				t.AutomaticSize = Enum.AutomaticSize.Y
				t.LayoutOrder = 2
				(_iw("UICorner", t)).CornerRadius = UDim.new(0, E.CardRadius)
				local u = _iw("UIStroke", t)
				u.Color = E.Stroke
				local v = _iw("UIListLayout", t)
				v.Padding = UDim.new(0, 2)
				local w = _iw("UIPadding", t)
				w.PaddingTop = UDim.new(0, 4)
				w.PaddingBottom = UDim.new(0, 4)
				w.PaddingLeft = UDim.new(0, 4)
				w.PaddingRight = UDim.new(0, 4)
				local x = _F
				local y = j
				local function z(c)
					x = (c ~= nil) and c or not x
					t.Visible = x;
					(f.TweenService:Create(s, _tw(0.15), { Rotation = x and 180 or 0 })):Play()
				end
				local A
				A = function()
					for c, e in _ip(t:GetChildren()) do
						if e:IsA("TextButton") then
							e:Destroy()
						end
					end
					for e, f in _ip(h) do
						local g = i[e] or f
						local h = (g == y)
						local j = _iw("TextButton", t)
						j.Size = _un(1, 0, 0, 26)
						j.BackgroundColor3 = h and _cr(28, 30, 40) or _cr(15, 16, 21)
						j.BackgroundTransparency = h and 0 or 1
						j.Text = ""
						j.AutoButtonColor = _F;
						(_iw("UICorner", j)).CornerRadius = UDim.new(0, 5)
						local l = _iw("TextLabel", j)
						l.Size = _un(1, -12, 1, 0)
						l.Position = _un(0, 8, 0, 0)
						l.BackgroundTransparency = 1
						l.Text = _ts(f)
						l.TextColor3 = h and _cr(255, 255, 255) or _cr(160, 165, 180)
						l.Font = Enum.Font.Ubuntu
						l.TextSize = 11.5
						l.TextXAlignment = Enum.TextXAlignment.Left
						j.MouseButton1Click:Connect(function()
							y = g
							r.Text = _ts(f)
							z(_F)
							A()
							if k then
								_pc(k, g)
							end
							if c.autoSaveConfig then
								c.autoSaveConfig()
							end
						end)
					end
				end
				local function B(e, f)
					y = e
					for c, f in _ip(i) do
						if f == e then
							r.Text = _ts(h[c] or e)
							break
						end
					end
					A()
					if not f and k then
						_pc(k, e)
					end
					if not f and c.autoSaveConfig then
						c.autoSaveConfig()
					end
				end
				local function C(c, e, f)
					h = c or {}
					i = e or h
					B(f ~= nil and f or i[1], _T)
				end
				n.MouseButton1Click:Connect(function()
					z()
				end)
				A()
				local D = {
					setValue = B,
					Set = function(c, e)
						B(e)
					end,
					Refresh = function(c, e, f)
						h = e or {}
						i = h
						if f then
							y = nil
							r.Text = "..."
						end
						A()
					end,
					updateOptions = C,
					container = l,
				}
				pb({ name = g, controlType = "Dropdown", container = l, callback = k })
				return D
			end
			s.createButton = function(e, f, g, h, i, j)
				local k = w(f)
				local l = f
				if not c.isPremiumActive() and k then
					l = f .. " +"
				end
				local m = j ~= nil
				local n = _iw("Frame", e)
				n.Size = _un(1, 0, 0, 32)
				n.BackgroundColor3 = E.Card
				n.BackgroundTransparency = 0.5
				(_iw("UICorner", n)).CornerRadius = UDim.new(0, E.CardRadius)
				local o = _iw("UIStroke", n)
				o.Color = E.StrokeDim
				o.Thickness = 0.9
				local q = _iw("TextLabel", n)
				q.Size = m and _un(1, -165, 1, 0) or _un(1, -110, 1, 0)
				q.Position = _un(0, 10, 0, 0)
				q.BackgroundTransparency = 1
				q.Text = l
				q.TextColor3 = E.Text
				q.Font = Enum.Font.Ubuntu
				q.TextSize = 12
				q.TextXAlignment = Enum.TextXAlignment.Left
				_tin(p.registeredPremiumLabels, { labelObj = q, originalText = f, isPrem = k })
				local r = _iw("Frame", n)
				r.Size = _un(0, 90, 0, 20)
				r.Position = _un(1, -98, 0.5, -10)
				r.BackgroundColor3 = E.Elevated;
				(_iw("UICorner", r)).CornerRadius = UDim.new(0, 5)
				local s = _iw("TextButton", r)
				s.Size = _un(1, 0, 1, 0)
				s.BackgroundTransparency = 1
				s.Text = ((g or "TRIGGER")):upper()
				s.TextColor3 = E.Text
				s.Font = Enum.Font.Ubuntu
				s.TextSize = 10.5
				local function t()
					if not c.isPremiumActive() and k then
						c.showNotification("Premium Feature", "Unlock Premium in Configs tab!", "warning")
						return
					end
					if h then
						_pc(h)
					end
				end
				if j and j ~= "" then
					p.keybindActions[j] = t
				end
				s.MouseButton1Click:Connect(t)
				if m then
					local c = I(n, j, t)
					c.Position = _un(1, -105, 0.5, 0)
				end
				local u = { container = n, Set = function() end }
				pb({ name = f, controlType = "Button", container = n, callback = t })
				return u
			end
			s.createColorWheel = function(e, g, h, i)
				if not h or _tf(h) ~= "Color3" then
					h = _cr(255, 255, 255)
				end
				local j, k, l = _C3.toHSV(h)
				local m = _iw("Frame", e)
				m.Size = _un(1, 0, 0, 0)
				m.BackgroundTransparency = 1
				m.AutomaticSize = Enum.AutomaticSize.Y
				local n = _iw("UIListLayout", m)
				n.SortOrder = Enum.SortOrder.LayoutOrder
				n.Padding = UDim.new(0, 4)
				local o = _iw("TextButton", m)
				o.Size = _un(1, 0, 0, 32)
				o.BackgroundColor3 = E.Card
				o.BackgroundTransparency = 0.5
				o.Text = ""
				o.AutoButtonColor = _F
				o.LayoutOrder = 1
				(_iw("UICorner", o)).CornerRadius = UDim.new(0, E.CardRadius)
				local p = _iw("UIStroke", o)
				p.Color = E.StrokeDim
				p.Thickness = 0.9
				local q = _iw("TextLabel", o)
				q.Size = _un(1, -135, 1, 0)
				q.Position = _un(0, 10, 0, 0)
				q.BackgroundTransparency = 1
				q.Text = g
				q.TextColor3 = E.Text
				q.Font = Enum.Font.Ubuntu
				q.TextSize = 12
				q.TextXAlignment = Enum.TextXAlignment.Left
				local r = _iw("TextLabel", o)
				r.Size = _un(0, 60, 1, 0)
				r.Position = _un(1, -125, 0, 0)
				r.BackgroundTransparency = 1
				r.Text = _sf("#%02X%02X%02X", _mf(h.R * 255), _mf(h.G * 255), _mf(h.B * 255))
				r.TextColor3 = E.TextSub
				r.Font = Enum.Font.Code
				r.TextSize = 10.5
				r.TextXAlignment = Enum.TextXAlignment.Right
				local s = _iw("Frame", o)
				s.Size = _un(0, 24, 0, 16)
				s.Position = _un(1, -55, 0.5, -8)
				s.BackgroundColor3 = h;
				(_iw("UICorner", s)).CornerRadius = UDim.new(0, 4)
				local t = _iw("UIStroke", s)
				t.Color = E.Stroke
				t.Thickness = 0.8
				local v = _iw("ImageLabel", o)
				v.Size = _un(0, 14, 0, 14)
				v.Position = _un(1, -22, 0.5, -7)
				v.BackgroundTransparency = 1
				v.Image = "rbxassetid://7733717755"
				v.ImageColor3 = E.TextSub
				v.ScaleType = Enum.ScaleType.Fit
				local w = _iw("Frame", m)
				w.Size = _un(1, 0, 0, 0)
				w.BackgroundColor3 = E.Card
				w.BackgroundTransparency = 0.4
				w.ClipsDescendants = _T
				w.LayoutOrder = 2
				(_iw("UICorner", w)).CornerRadius = UDim.new(0, E.CardRadius)
				local x = _iw("UIStroke", w)
				x.Color = E.StrokeDim
				x.Thickness = 0.8
				local y = _iw("Frame", w)
				y.Size = _un(1, -16, 0, u and 100 or 108)
				y.Position = _un(0, 8, 0, 8)
				y.BackgroundTransparency = 1
				local z = _iw("Frame", y)
				z.Size = _un(1, -50, 1, 0)
				z.BackgroundColor3 = _C3.fromHSV(j, 1, 1)
				z.ClipsDescendants = _T;
				(_iw("UICorner", z)).CornerRadius = UDim.new(0, 5)
				local A = _iw("Frame", z)
				A.Size = _un(1, 0, 1, 0)
				A.BackgroundColor3 = _cr(255, 255, 255)
				local B = _iw("UIGradient", A)
				B.Transparency =
					NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) })
				local C = _iw("Frame", z)
				C.Size = _un(1, 0, 1, 0)
				C.BackgroundColor3 = _cr(0, 0, 0)
				C.ZIndex = 2
				local D = _iw("UIGradient", C)
				D.Rotation = 90
				D.Transparency =
					NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) })
				local F = _iw("Frame", z)
				F.Size = _un(0, 12, 0, 12)
				F.AnchorPoint = _v2(0.5, 0.5)
				F.Position = _un(k, 0, 1 - l, 0)
				F.BackgroundColor3 = _cr(255, 255, 255)
				F.ZIndex = 5
				(_iw("UICorner", F)).CornerRadius = UDim.new(1, 0)
				local G = _iw("TextButton", z)
				G.Size = _un(1, 0, 1, 0)
				G.BackgroundTransparency = 1
				G.Text = ""
				G.ZIndex = 4
				local H = _iw("Frame", y)
				H.Size = _un(0, 42, 1, 0)
				H.Position = _un(1, -42, 0, 0)
				H.BackgroundColor3 = h;
				(_iw("UICorner", H)).CornerRadius = UDim.new(0, 5)
				local I = _iw("Frame", w)
				I.Size = _un(1, -16, 0, 14)
				I.Position = _un(0, 8, 1, -22)
				I.BackgroundColor3 = _cr(255, 255, 255);
				(_iw("UICorner", I)).CornerRadius = UDim.new(0, 4)
				local J = _iw("UIGradient", I)
				J.Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, _C3.fromHSV(0, 1, 1)),
					ColorSequenceKeypoint.new(0.17, _C3.fromHSV(0.17, 1, 1)),
					ColorSequenceKeypoint.new(0.33, _C3.fromHSV(0.33, 1, 1)),
					ColorSequenceKeypoint.new(0.5, _C3.fromHSV(0.5, 1, 1)),
					ColorSequenceKeypoint.new(0.67, _C3.fromHSV(0.67, 1, 1)),
					ColorSequenceKeypoint.new(0.83, _C3.fromHSV(0.83, 1, 1)),
					ColorSequenceKeypoint.new(1, _C3.fromHSV(1, 1, 1)),
				})
				local K = _iw("Frame", I)
				K.Size = _un(0, 8, 0, 18)
				K.AnchorPoint = _v2(0.5, 0.5)
				K.Position = _un(j, 0, 0.5, 0)
				K.BackgroundColor3 = _cr(255, 255, 255)
				K.ZIndex = 5
				(_iw("UICorner", K)).CornerRadius = UDim.new(0, 3)
				local L = _iw("TextButton", I)
				L.Size = _un(1, 0, 1, 0)
				L.BackgroundTransparency = 1
				L.Text = ""
				L.ZIndex = 4
				local M = _F
				local N = u and 145 or 150
				local function O(c)
					M = (c ~= nil) and c or not M;
					(f.TweenService:Create(v, _tw(0.18), { Rotation = M and 90 or 0 })):Play();
					(f.TweenService:Create(
						w,
						_tw(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
						{ Size = _un(1, 0, 0, M and N or 0) }
					)):Play()
				end
				o.MouseButton1Click:Connect(function()
					O()
				end)
				local function P(e)
					local f = _C3.fromHSV(j, k, l)
					z.BackgroundColor3 = _C3.fromHSV(j, 1, 1)
					H.BackgroundColor3 = f
					s.BackgroundColor3 = f
					r.Text = _sf("#%02X%02X%02X", _mf(f.R * 255), _mf(f.G * 255), _mf(f.B * 255))
					F.Position = _un(k, 0, 1 - l, 0)
					K.Position = _un(j, 0, 0.5, 0)
					if e then
						if i then
							_pc(i, f)
						end
						if c.autoSaveConfig then
							c.autoSaveConfig()
						end
					end
				end
				local Q = _F
				G.InputBegan:Connect(function(c)
					if
						c.UserInputType == Enum.UserInputType.MouseButton1
						or c.UserInputType == Enum.UserInputType.Touch
					then
						Q = _T
						k = _mc((c.Position.X - z.AbsolutePosition.X) / _mx(1, z.AbsoluteSize.X), 0, 1)
						l = _mc(1 - (c.Position.Y - z.AbsolutePosition.Y) / _mx(1, z.AbsoluteSize.Y), 0, 1)
						P(_T)
					end
				end)
				f.UserInputService.InputChanged:Connect(function(c)
					if
						Q
						and (
							c.UserInputType == Enum.UserInputType.MouseMovement
							or c.UserInputType == Enum.UserInputType.Touch
						)
					then
						k = _mc((c.Position.X - z.AbsolutePosition.X) / _mx(1, z.AbsoluteSize.X), 0, 1)
						l = _mc(1 - (c.Position.Y - z.AbsolutePosition.Y) / _mx(1, z.AbsoluteSize.Y), 0, 1)
						P(_T)
					end
				end)
				local R = _F
				L.InputBegan:Connect(function(c)
					if
						c.UserInputType == Enum.UserInputType.MouseButton1
						or c.UserInputType == Enum.UserInputType.Touch
					then
						R = _T
						j = _mc((c.Position.X - I.AbsolutePosition.X) / _mx(1, I.AbsoluteSize.X), 0, 1)
						P(_T)
					end
				end)
				f.UserInputService.InputChanged:Connect(function(c)
					if
						R
						and (
							c.UserInputType == Enum.UserInputType.MouseMovement
							or c.UserInputType == Enum.UserInputType.Touch
						)
					then
						j = _mc((c.Position.X - I.AbsolutePosition.X) / _mx(1, I.AbsoluteSize.X), 0, 1)
						P(_T)
					end
				end)
				f.UserInputService.InputEnded:Connect(function(c)
					if
						c.UserInputType == Enum.UserInputType.MouseButton1
						or c.UserInputType == Enum.UserInputType.Touch
					then
						Q = _F
						R = _F
					end
				end)
				local S = {
					setColor = function(c)
						if c and _tf(c) == "Color3" then
							j, k, l = _C3.toHSV(c)
							P(_F)
						end
					end,
					Set = function(c, e)
						if e and _tf(e) == "Color3" then
							j, k, l = _C3.toHSV(e)
							P(_F)
						end
					end,
					toggleExpand = O,
					container = m,
				}
				pb({
					name = g,
					controlType = "ColorPicker",
					container = m,
					callback = function()
						O()
					end,
				})
				return S
			end
			s.createInput = function(c, e, f, g, h)
				local i = _iw("Frame", c)
				i.Size = _un(1, 0, 0, 32)
				i.BackgroundColor3 = E.Card
				i.BackgroundTransparency = 0.5
				(_iw("UICorner", i)).CornerRadius = UDim.new(0, E.CardRadius)
				local j = _iw("UIStroke", i)
				j.Color = E.StrokeDim
				j.Thickness = 0.9
				local k = _iw("TextLabel", i)
				k.Size = _un(0.45, 0, 1, 0)
				k.Position = _un(0, 10, 0, 0)
				k.BackgroundTransparency = 1
				k.Text = e
				k.TextColor3 = E.Text
				k.Font = Enum.Font.Ubuntu
				k.TextSize = 12
				k.TextXAlignment = Enum.TextXAlignment.Left
				local l = _iw("Frame", i)
				l.Size = _un(0.5, 0, 0, 22)
				l.Position = _un(0.5, -10, 0.5, -11)
				l.BackgroundColor3 = E.Elevated;
				(_iw("UICorner", l)).CornerRadius = UDim.new(0, 5)
				local m = _iw("TextBox", l)
				m.Size = _un(1, -10, 1, 0)
				m.Position = _un(0, 5, 0, 0)
				m.BackgroundTransparency = 1
				m.Text = _ts(g or "")
				m.PlaceholderText = f or "Type here..."
				m.PlaceholderColor3 = E.Muted
				m.TextColor3 = E.Text
				m.Font = Enum.Font.Ubuntu
				m.TextSize = 11
				m.ClearTextOnFocus = _F
				m.FocusLost:Connect(function()
					if h then
						_pc(h, m.Text)
					end
				end)
				local n = {
					container = i,
					textBox = m,
					setValue = function(c)
						if not m:IsFocused() then
							m.Text = _ts(c)
						end
					end,
					Set = function(c, e)
						if not m:IsFocused() then
							m.Text = _ts(e)
						end
					end,
				}
				return n
			end
			s.createLabel = function(c, e)
				local f = _iw("Frame", c)
				f.Size = _un(1, 0, 0, 26)
				f.BackgroundColor3 = E.Card
				f.BackgroundTransparency = 0.65
				(_iw("UICorner", f)).CornerRadius = UDim.new(0, 6)
				local g = _iw("UIStroke", f)
				g.Color = E.StrokeDim
				g.Thickness = 0.8
				local h = _iw("TextLabel", f)
				h.Size = _un(1, -16, 1, 0)
				h.Position = _un(0, 8, 0, 0)
				h.BackgroundTransparency = 1
				h.Text = e or ""
				h.TextColor3 = E.Text
				h.Font = Enum.Font.Ubuntu
				h.TextSize = 11.5
				h.TextXAlignment = Enum.TextXAlignment.Left
				local i = {
					container = f,
					labelObj = h,
					Set = function(c, e)
						if h and h.Parent then
							h.Text = _ts(e or "")
						end
					end,
					Destroy = function(c)
						if f and f.Parent then
							f:Destroy()
						end
					end,
				}
				return i
			end
			local function tb(c, e, f)
				local g = writefile and (readfile and (isfile and getcustomasset))
				if not g then
					return f
				end
				if not isfile(e) then
					local g, h = _pc(function()
						local e = (syn and syn.request)
							or (http and http.request)
							or http_request
							or (fluxus and fluxus.request)
							or request
						if e then
							local f = e({ Url = c, Method = "GET", Timeout = 4 })
							if f and f.StatusCode == 200 then
								return f.Body
							end
						end
						return game:HttpGet(c)
					end)
					if g and (h and #h > 500) then
						_pc(writefile, e, h)
					else
						return f
					end
				end
				local h, i = _pc(getcustomasset, e)
				return (h and i) or f
			end
			local function ub()
				local c = _iw("Frame")
				c.Name = "KATALYST_Loader"
				c.Size = _un(0, 360, 0, 160)
				c.Position = _un(0.5, 0, 0.5, 0)
				c.AnchorPoint = _v2(0.5, 0.5)
				c.BackgroundColor3 = _cr(14, 15, 20)
				c.BackgroundTransparency = 1
				c.BorderSizePixel = 0
				c.ZIndex = 200
				c.Parent = J;
				(_iw("UICorner", c)).CornerRadius = UDim.new(0, 12)
				local e = _iw("UIStroke", c)
				e.Color = E.Stroke
				e.Thickness = 1
				e.Transparency = 1
				local g = _iw("TextLabel", c)
				g.Size = _un(1, -40, 0, 24)
				g.Position = _un(0, 20, 0, 22)
				g.BackgroundTransparency = 1
				g.RichText = _T
				g.Text = "<b>KATALYST BLAIR</b>  <font color='#7b7e8c'><font size='11'>v1.0.4</font></font>"
				g.TextColor3 = _cr(255, 255, 255)
				g.Font = Enum.Font.Ubuntu
				g.TextSize = 16
				g.TextXAlignment = Enum.TextXAlignment.Left
				g.TextTransparency = 1
				g.ZIndex = 202
				local h = _iw("TextLabel", c)
				h.Size = _un(1, -100, 0, 18)
				h.Position = _un(0, 20, 0, 68)
				h.BackgroundTransparency = 1
				h.Text = "Initializing core systems..."
				h.TextColor3 = E.TextSub
				h.Font = Enum.Font.Ubuntu
				h.TextSize = 11.5
				h.TextXAlignment = Enum.TextXAlignment.Left
				h.TextTransparency = 1
				h.ZIndex = 202
				local i = _iw("TextLabel", c)
				i.Size = _un(0, 60, 0, 18)
				i.Position = _un(1, -80, 0, 68)
				i.BackgroundTransparency = 1
				i.Text = "0%"
				i.TextColor3 = _cr(240, 242, 250)
				i.Font = Enum.Font.Ubuntu
				i.TextSize = 11.5
				i.TextXAlignment = Enum.TextXAlignment.Right
				i.TextTransparency = 1
				i.ZIndex = 202
				local j = _iw("Frame", c)
				j.Size = _un(1, -40, 0, 4)
				j.Position = _un(0, 20, 0, 96)
				j.BackgroundColor3 = _cr(24, 25, 33)
				j.BackgroundTransparency = 1
				(_iw("UICorner", j)).CornerRadius = UDim.new(1, 0)
				local k = _iw("Frame", j)
				k.Size = _un(0, 0, 1, 0)
				k.BackgroundColor3 = _cr(255, 255, 255)
				k.BackgroundTransparency = 1
				(_iw("UICorner", k)).CornerRadius = UDim.new(1, 0)
				local l = _iw("TextLabel", c)
				l.Size = _un(1, -40, 0, 16)
				l.Position = _un(0, 20, 0, 118)
				l.BackgroundTransparency = 1
				l.Text = "Ready to inject ESP, Evidences & Smart Guesser"
				l.TextColor3 = _cr(80, 83, 96)
				l.Font = Enum.Font.Ubuntu
				l.TextSize = 10.5
				l.TextXAlignment = Enum.TextXAlignment.Left
				l.TextTransparency = 1
				local m = _iw("Sound")
				m.Looped = _T
				m.Parent = game:GetService("SoundService")
				local function n(m, n)
					local o = _tw(n, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
					(f.TweenService:Create(c, o, { BackgroundTransparency = (m == 1) and 1 or 0.05 })):Play();
					(f.TweenService:Create(e, o, { Transparency = m })):Play();
					(f.TweenService:Create(g, o, { TextTransparency = m })):Play();
					(f.TweenService:Create(h, o, { TextTransparency = m })):Play();
					(f.TweenService:Create(i, o, { TextTransparency = m })):Play();
					(f.TweenService:Create(j, o, { BackgroundTransparency = m })):Play();
					(f.TweenService:Create(k, o, { BackgroundTransparency = m })):Play();
					(f.TweenService:Create(l, o, { TextTransparency = m })):Play()
				end
				n(0, 0.4)
				local o = {
					{ pct = 15, text = "Establishing secure environment..." },
					{ pct = 35, text = "Loading features..." },
					{ pct = 55, text = "Mapping Blair ghost & room memory offsets..." },
					{ pct = 75, text = "Injecting Smart Guesser & ESP renderer..." },
					{ pct = 90, text = "Synchronizing configuration profiles..." },
					{ pct = 100, text = "Ready!" },
				}
				_tks(function()
					_tks(function()
						local c = {
							{
								url = "",
								file = "KAT_Loading.mp3",
								fallback = "rbxassetid://107835950539866",
							},
							{
								url = "https://ia600609.us.archive.org/31/items/death3_202607/death3.ogg",
								file = "KAT_Loading_2.ogg",
								fallback = "rbxassetid://107835950539866",
							},
							{
								url = "https://ia601905.us.archive.org/21/items/death4/death4.ogg",
								file = "KAT_Loading_3.ogg",
								fallback = "rbxassetid://107835950539866",
							},
							{
								url = "https://ia802905.us.archive.org/19/items/death5_202607/death5.ogg",
								file = "KAT_Loading_4.ogg",
								fallback = "rbxassetid://107835950539866",
							},
						}
						local e = c[math.random(1, #c)]
						local g = tb(e.url, e.file, e.fallback)
						if g then
							m.SoundId = g
							m:Play();
							(f.TweenService:Create(m, _tw(0.8), { Volume = 0.4 })):Play()
						end
					end)
					local e = 100
					local g = 1
					for c = 1, e, 1 do
						local j = c / e;
						(f.TweenService:Create(k, _tw(0.04, Enum.EasingStyle.Quad), { Size = _un(j, 0, 1, 0) })):Play()
						i.Text = _ts(c) .. "%"
						if g <= #o and c >= o[g].pct then
							h.Text = o[g].text
							g = g + 1
						end
						_tkw(0.035)
					end
					_tkw(0.25)
					n(1, 0.4)
					_pc(function()
						(f.TweenService:Create(
							m,
							_tw(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
							{ Volume = 0 }
						)):Play()
					end)
					_tkw(0.6)
					c:Destroy()
					_pc(function()
						m:Stop()
						m:Destroy()
					end)
					p.isLoadingScreenActive = _F
					T(_T)
				end)
			end
			local function vb()
				local c = o and (o.Character or (workspace:FindFirstChild(o.Name)))
				return c and c:FindFirstChildWhichIsA("Humanoid")
			end
			c.applySpeedMultiplier = function()
				local c = vb()
				if not c then
					return
				end
				if not h.Map then
					return
				end
				if o:GetAttribute("IsSprinting") then
					m.CurrentSpeed = 13
					if not o:GetAttribute("IsMoving") then
						m.CurrentSpeed = 6.5
					end
				else
					m.CurrentSpeed = 6.5
				end
				local e = _mc(_tn(m.SpeedMultiplier) or 1, 1, 3)
				local f = m.CurrentSpeed * e
				if _ma((_tn(c.WalkSpeed) or 0) - f) > 0.05 then
					c.WalkSpeed = f
				end
			end
			c.connectEvent(o.CharacterAdded, function(e)
				task.defer(function()
					local f = e:FindFirstChildWhichIsA("Humanoid") or e:WaitForChild("Humanoid", 5)
					if f then
						c.applySpeedMultiplier()
					end
					if m.UnkillablePlatformEnabled then
						m.PlayerIsLifted = _F
						m.FixedGroundY = nil
						m.FixedPlatformY = nil
						m.UnkillableManualActive = _F
						if m.UnkillablePlatform then
							_pc(function()
								m.UnkillablePlatform:Destroy()
							end)
							m.UnkillablePlatform = nil
						end
						c.startUnkillableHeartbeat()
						c.updateUnkillableFloatingButton()
					end
				end)
			end)
			local function wb(c)
				if i.Gui then
					i.Gui.Enabled = c
				end
			end
			local function xb()
				_pc(function()
					if k.CoolestHighlight then
						k.CoolestHighlight.FillColor = m.EspCoolestFillColor or m.EspCoolestColor
						k.CoolestHighlight.OutlineColor = m.EspCoolestOutlineColor
						k.CoolestHighlight.FillTransparency = _mc(_tn(m.EspCoolestFillTransparency) or 0.5, 0, 1)
						k.CoolestHighlight.OutlineTransparency = _mc(_tn(m.EspCoolestOutlineTransparency) or 0.8, 0, 1)
						k.CoolestHighlight.DepthMode = Enum.HighlightDepthMode[m.EspCoolestDepthMode]
							or Enum.HighlightDepthMode.AlwaysOnTop
					end
					if k.CoolestText then
						k.CoolestText.TextColor3 = m.EspCoolestTextColor
					end
					if k.GhostHighlight then
						k.GhostHighlight.FillColor = m.EspGhostColor
						k.GhostHighlight.OutlineColor = m.EspGhostOutlineColor
						k.GhostHighlight.FillTransparency = m.EspGhostFillTransparency
						k.GhostHighlight.OutlineTransparency = 0
						k.GhostHighlight.DepthMode = Enum.HighlightDepthMode[m.EspGhostDepthMode]
							or Enum.HighlightDepthMode.AlwaysOnTop
					end
					if k.GhostText then
						k.GhostText.TextColor3 = m.EspGhostTextColor
					end
					for c, e in _pr(k.CursedItemsMap) do
						if e.Highlight then
							e.Highlight.FillColor = m.EspCursedColor
							e.Highlight.OutlineColor = m.EspCursedOutlineColor
							e.Highlight.FillTransparency = m.EspCursedFillTransparency
							e.Highlight.OutlineTransparency = 0
							e.Highlight.DepthMode = Enum.HighlightDepthMode[m.EspCursedDepthMode]
								or Enum.HighlightDepthMode.AlwaysOnTop
						end
						if e.Text then
							e.Text.TextColor3 = m.EspCursedTextColor
						end
					end
					for c, e in _pr(k.GeneratorMap) do
						if e.Highlight then
							e.Highlight.FillColor = m.EspGeneratorColor
							e.Highlight.OutlineColor = m.EspGeneratorOutlineColor
							e.Highlight.FillTransparency = m.EspGeneratorFillTransparency
							e.Highlight.OutlineTransparency = 0
							e.Highlight.DepthMode = Enum.HighlightDepthMode[m.EspGeneratorDepthMode]
								or Enum.HighlightDepthMode.AlwaysOnTop
						end
						if e.Text then
							e.Text.TextColor3 = m.EspGeneratorTextColor
						end
					end
					for c, e in _pr(k.CandlesMap) do
						if e.Highlight then
							e.Highlight.FillColor = m.EspCandlesColor
							e.Highlight.OutlineColor = m.EspCandlesOutlineColor
							e.Highlight.FillTransparency = m.EspCandlesFillTransparency
							e.Highlight.OutlineTransparency = 0
							e.Highlight.DepthMode = Enum.HighlightDepthMode[m.EspCandlesDepthMode]
								or Enum.HighlightDepthMode.AlwaysOnTop
						end
						if e.Text then
							e.Text.TextColor3 = m.EspCandlesTextColor
							e.Text.Visible = m.EspCandlesShowText
						end
						if e.Billboard then
							e.Billboard.Enabled = m.EspCandlesShowText
						end
					end
					for c, e in _pr(k.PlayersMap) do
						if e.Highlight then
							e.Highlight.FillColor = m.EspPlayersColor
							e.Highlight.OutlineColor = m.EspPlayersOutlineColor
							e.Highlight.FillTransparency = m.EspPlayersFillTransparency
							e.Highlight.OutlineTransparency = 0
							e.Highlight.DepthMode = Enum.HighlightDepthMode[m.EspPlayersDepthMode]
								or Enum.HighlightDepthMode.AlwaysOnTop
						end
						if e.Text then
							e.Text.TextColor3 = m.EspPlayersTextColor
						end
					end
				end)
			end
			local function yb(e)
				m.EspCoolestRoomEnabled = e
				if not e then
					k.CoolestHighlight.Enabled = _F
					k.CoolestHighlight.Adornee = nil
					c.clearCoolestPartHighlights()
					k.CoolestBillboard.Enabled = _F
					c.restoreCoolestRoomMaterials()
				end
			end
			local function zb(c)
				m.EspGhostEnabled = c
				if not c then
					k.GhostHighlight.Enabled = _F
					k.GhostHighlight.Adornee = nil
					k.GhostBillboard.Enabled = _F
					k.GhostBillboard.Adornee = nil
					m.LastGhostPos = nil
					m.LastGhostTick = nil
				end
			end
			local function Ab(e)
				m.EspCandlesEnabled = e
				if not e then
					c.clearCandlesESP()
				end
			end
			local function Bb(e)
				m.EspCursedItemsEnabled = e
				if not e then
					c.clearCursedESP()
				end
			end
			local function Cb(e)
				m.EspGeneratorEnabled = e
				if not e then
					c.clearGeneratorESP()
				end
			end
			local function Db(e)
				m.EspPlayersEnabled = e
				if not e then
					c.clearPlayerESP()
				end
			end
			local function Eb(c)
				m.HuntingAlertEnabled = c
				if not c and j.AlertFrame then
					j.AlertFrame.Visible = _F
				end
			end
			local function Fb(e)
				c.toggleFullbright(e)
			end
			local function Gb(e)
				if c.setAntiWobbling then
					c.setAntiWobbling(e)
				else
					m.AntiWobblingEnabled = e == _T
				end
			end
			local function Hb(e)
				c.toggleUnkillablePlatform(e)
			end
			local function Ib(c)
				m.InfiniteStaminaEnabled = c
			end
			Jb = function(c)
				m.FreeGamepassesEnabled = c
				local e = o
				if not e then
					return
				end
				_pc(function()
					local f = e:FindFirstChild("NightVision")
					if f and f:IsA("ValueBase") then
						f.Value = c
					end
				end)
				_pc(function()
					local f = e:FindFirstChild("SanityTracker")
					if f and f:IsA("ValueBase") then
						f.Value = c
					end
				end)
			end
			local function Kb(e)
				m.AutoEvidenceEliminationEnabled = e
				_pc(function()
					if not e then
						c.ClearAutoExcludedEvidence()
						m.FreezingAbove5Since = nil
						m.FreezingBelow5Since = nil
						m.FreezingObservedZone = nil
						m.FreezingPendingZone = nil
						m.FreezingPendingZoneSince = 0
						m.OrbEvidenceCheckStartedAt = nil
						m.SpiritBoxAsksInRoom = 0
					end
					c.UpdateGhostScores()
					c.UpdateSmartGhostUI()
				end)
			end
			local function Lb(c)
				if type(c) == "table" and i.MainFrame then
					i.MainFrame.Position = _un(_tn(c.XS) or 0.453, _tn(c.XO) or 0, _tn(c.YS) or 0.341, _tn(c.YO) or 0)
				end
			end
			local Mb = {}
			local Nb = {}
			local Ob = {}
			local Pb = {}
			local function Qb(c)
				return { R = c.R, G = c.G, B = c.B }
			end
			local function Rb(c, e)
				if type(c) == "table" and (_tn(c.R) and (_tn(c.G) and _tn(c.B))) then
					return _cn(_mc(c.R, 0, 1), _mc(c.G, 0, 1), _mc(c.B, 0, 1))
				end
				return e
			end
			local Sb
			local Tb
			local Ub = {
				{
					Key = "EvidencesUI",
					Get = function()
						return i.Gui.Enabled
					end,
					Apply = wb,
				},
				{
					Key = "EspCoolest",
					Get = function()
						return m.EspCoolestRoomEnabled
					end,
					Apply = yb,
				},
				{
					Key = "EspCoolestTextColor",
					Get = function()
						return Qb(m.EspCoolestTextColor)
					end,
					Apply = function(c)
						m.EspCoolestTextColor = Rb(c, m.EspCoolestTextColor)
						xb()
					end,
				},
				{
					Key = "EspCoolestFillColor",
					Get = function()
						return Qb(m.EspCoolestFillColor)
					end,
					Apply = function(c)
						m.EspCoolestFillColor = Rb(c, m.EspCoolestFillColor)
						m.EspCoolestColor = m.EspCoolestFillColor
						xb()
					end,
				},
				{
					Key = "EspGhost",
					Get = function()
						return m.EspGhostEnabled
					end,
					Apply = zb,
				},
				{
					Key = "EspCursed",
					Get = function()
						return m.EspCursedItemsEnabled
					end,
					Apply = Bb,
				},
				{
					Key = "EspGenerator",
					Get = function()
						return m.EspGeneratorEnabled
					end,
					Apply = Cb,
				},
				{
					Key = "EspPlayers",
					Get = function()
						return m.EspPlayersEnabled
					end,
					Apply = Db,
				},
				{
					Key = "EspEMF",
					Get = function()
						return m.EspEMFEnabled
					end,
					Apply = function(c)
						m.EspEMFEnabled = c
						if not c then
							k.ClearEMF()
						end
					end,
				},
				{
					Key = "EspEMFShowText",
					Get = function()
						return m.EspEMFShowText
					end,
					Apply = function(e)
						m.EspEMFShowText = e == _T or _ts(e) == "Enabled"
						c.updateEMFESPVisuals()
					end,
				},
				{
					Key = "EspEMFCompact",
					Get = function()
						return m.EspEMFCompact
					end,
					Apply = function(e)
						m.EspEMFCompact = e == _T
						m.EspEMFLabelSize = m.EspEMFCompact and "Compact" or "Large"
						c.updateEMFESPVisuals()
					end,
				},
				{
					Key = "EspEMFLabelSize",
					Get = function()
						return m.EspEMFLabelSize
					end,
					Apply = function(e)
						m.EspEMFLabelSize = _ts(e)
						m.EspEMFCompact = m.EspEMFLabelSize == "Compact"
						c.updateEMFESPVisuals()
					end,
				},
				{
					Key = "EspEMFColor",
					Get = function()
						return Qb(m.EspEMFColor)
					end,
					Apply = function(e)
						m.EspEMFColor = Rb(e, m.EspEMFColor)
						c.updateEMFESPVisuals()
					end,
				},
				{
					Key = "EspEMFTextColor",
					Get = function()
						return Qb(m.EspEMFTextColor)
					end,
					Apply = function(e)
						m.EspEMFTextColor = Rb(e, m.EspEMFTextColor)
						c.updateEMFESPVisuals()
					end,
				},
				{
					Key = "EspEMFOutlineColor",
					Get = function()
						return Qb(m.EspEMFOutlineColor)
					end,
					Apply = function(e)
						m.EspEMFOutlineColor = Rb(e, m.EspEMFOutlineColor)
						c.updateEMFESPVisuals()
					end,
				},
				{
					Key = "EspEMFFillTransparency",
					Get = function()
						return m.EspEMFFillTransparency
					end,
					Apply = function(e)
						m.EspEMFFillTransparency = _tn(e) or m.EspEMFFillTransparency
						c.updateEMFESPVisuals()
					end,
				},
				{
					Key = "EspEMFDepthMode",
					Get = function()
						return m.EspEMFDepthMode
					end,
					Apply = function(e)
						m.EspEMFDepthMode = _ts(e)
						c.updateEMFESPVisuals()
					end,
				},
				{
					Key = "HuntingAlert",
					Get = function()
						return m.HuntingAlertEnabled
					end,
					Apply = Eb,
				},
				{
					Key = "Fullbright",
					Get = function()
						return m.FullbrightEnabled
					end,
					Apply = Fb,
				},
				{
					Key = "AntiWobbling",
					Get = function()
						return m.AntiWobblingEnabled == _T
					end,
					Apply = Gb,
				},
				{
					Key = "SmoothCamSpeed",
					Get = function()
						return m.SmoothCamSpeed or 15
					end,
					Apply = function(c)
						m.SmoothCamSpeed = _tn(c) or 15
					end,
				},
				{
					Key = "SmoothCamFov",
					Get = function()
						return m.SmoothCamFov or 70
					end,
					Apply = function(c)
						m.SmoothCamFov = _tn(c) or 70
					end,
				},
				{
					Key = "SmoothCamFovSpeed",
					Get = function()
						return m.SmoothCamFovSpeed or 10
					end,
					Apply = function(c)
						m.SmoothCamFovSpeed = _tn(c) or 10
					end,
				},
				{
					Key = "CustomCamHeight",
					Get = function()
						return m.CustomCamHeight or 1.6
					end,
					Apply = function(c)
						m.CustomCamHeight = _tn(c) or 1.6
					end,
				},
				{
					Key = "CustomCamSensitivity",
					Get = function()
						return m.CustomCamSensitivity or 0.2
					end,
					Apply = function(c)
						m.CustomCamSensitivity = _tn(c) or 0.2
					end,
				},
				{
					Key = "Unkillable",
					Get = function()
						return m.UnkillablePlatformEnabled
					end,
					Apply = Hb,
				},
				{
					Key = "UnkillablePlatformHeight",
					Get = function()
						return m.UnkillablePlatformHeight
					end,
					Apply = function(c)
						m.UnkillablePlatformHeight = _tn(c) or 3
					end,
				},
				{
					Key = "UnkillablePlatformDistance",
					Get = function()
						return m.UnkillablePlatformDistance
					end,
					Apply = function(c)
						m.UnkillablePlatformDistance = _tn(c) or 10
					end,
				},
				{
					Key = "UnkillablePlatformSize",
					Get = function()
						return m.UnkillablePlatformSize
					end,
					Apply = function(c)
						m.UnkillablePlatformSize = _tn(c) or 12
					end,
				},
				{
					Key = "EspGhostShowShadowy",
					Get = function()
						return m.EspGhostShowShadowy ~= _F
					end,
					Apply = function(c)
						m.EspGhostShowShadowy = c ~= _F
					end,
				},
				{
					Key = "EspGhostShowSLS",
					Get = function()
						return m.EspGhostShowSLS ~= _F
					end,
					Apply = function(c)
						m.EspGhostShowSLS = c ~= _F
					end,
				},
				{
					Key = "EspGhostShowHallucination",
					Get = function()
						return m.EspGhostShowHallucination ~= _F
					end,
					Apply = function(c)
						m.EspGhostShowHallucination = c ~= _F
					end,
				},
				{
					Key = "UnkillableManualActive",
					Get = function()
						return m.UnkillableManualActive == _T
					end,
					Apply = function(c)
						m.UnkillableManualActive = c == _T
					end,
				},
				{
					Key = "UnkillableFloatingButton",
					Get = function()
						return m.UnkillableFloatingButton == _T
					end,
					Apply = function(e)
						m.UnkillableFloatingButton = e == _T
						c.updateUnkillableFloatingButton()
					end,
				},
				{
					Key = "EspCoolestShowHighlight",
					Get = function()
						return m.EspCoolestShowHighlight ~= _F
					end,
					Apply = function(c)
						m.EspCoolestShowHighlight = c ~= _F
					end,
				},
				{
					Key = "InfiniteStamina",
					Get = function()
						return m.InfiniteStaminaEnabled
					end,
					Apply = Ib,
				},
				{
					Key = "FreeGamepasses",
					Get = function()
						return m.FreeGamepassesEnabled
					end,
					Apply = Jb,
				},
				{
					Key = "DoubleStamina",
					Get = function()
						return m.DoubleStaminaEnabled
					end,
					Apply = function(c)
						m.DoubleStaminaEnabled = c
						local e = o:FindFirstChild("DoubleStamina")
						if e and e:IsA("ValueBase") then
							e.Value = c
						end
					end,
				},
				{
					Key = "AutoSpiritBox",
					Get = function()
						return m.AutoAskSpiritBox
					end,
					Apply = function(c)
						m.AutoAskSpiritBox = c
					end,
				},
				{
					Key = "AutoElimination",
					Get = function()
						return m.AutoEvidenceEliminationEnabled
					end,
					Apply = Kb,
				},
				{
					Key = "AutoSelectGhost",
					Get = function()
						return m.AutoSelectGhostEnabled
					end,
					Apply = function(c)
						m.AutoSelectGhostEnabled = c == _T
					end,
				},
				{
					Key = "SafeSmg",
					Get = function()
						return m.SafeSmgEnabled
					end,
					Apply = function(e)
						m.SafeSmgEnabled = e
						c.UpdateGhostScores()
					end,
				},
				{
					Key = "SpeedMultiplier",
					Get = function()
						return m.SpeedMultiplier
					end,
					Apply = function(e)
						m.SpeedMultiplier = _mc(_tn(e) or 1, 1, 3)
						c.applySpeedMultiplier()
					end,
				},
				{
					Key = "SmgWindow",
					Get = function()
						return m.SmgWindowEnabled
					end,
					Apply = c.setSmgWindowEnabled,
				},
				{
					Key = "AutoLoadSelectedProfile",
					Get = function()
						return m.AutoLoadSelectedProfile
					end,
					Apply = function(c)
						m.AutoLoadSelectedProfile = c == _T
						if m.AutoLoadSelectedProfile then
							Tb(m.ActiveProfile or "Default")
						else
							Tb(nil)
						end
					end,
				},
				{
					Key = "EspCandles",
					Get = function()
						return m.EspCandlesEnabled
					end,
					Apply = Ab,
				},
				{
					Key = "EspCandlesCompact",
					Get = function()
						return m.EspCandlesCompact
					end,
					Apply = function(e)
						m.EspCandlesCompact = e
						m.EspCandlesLabelSize = m.EspCandlesCompact and "Compact" or "Large"
						c.clearCandlesESP()
					end,
				},
				{
					Key = "EspCandlesLabelSize",
					Get = function()
						return m.EspCandlesLabelSize
					end,
					Apply = function(e)
						m.EspCandlesLabelSize = _ts(e)
						m.EspCandlesCompact = m.EspCandlesLabelSize == "Compact"
						c.clearCandlesESP()
					end,
				},
				{
					Key = "EspCandlesShowText",
					Get = function()
						return m.EspCandlesShowText
					end,
					Apply = function(c)
						m.EspCandlesShowText = c == _T or _ts(c) == "Enabled"
						xb()
					end,
				},
				{
					Key = "EspCandlesColor",
					Get = function()
						return Qb(m.EspCandlesColor)
					end,
					Apply = function(c)
						m.EspCandlesColor = Rb(c, m.EspCandlesColor)
						xb()
					end,
				},
				{
					Key = "EspCandlesTextColor",
					Get = function()
						return Qb(m.EspCandlesTextColor)
					end,
					Apply = function(c)
						m.EspCandlesTextColor = Rb(c, m.EspCandlesTextColor)
						xb()
					end,
				},
				{
					Key = "EspCandlesOutlineColor",
					Get = function()
						return Qb(m.EspCandlesOutlineColor)
					end,
					Apply = function(c)
						m.EspCandlesOutlineColor = Rb(c, m.EspCandlesOutlineColor)
						xb()
					end,
				},
				{
					Key = "EspCandlesFillTransparency",
					Get = function()
						return m.EspCandlesFillTransparency
					end,
					Apply = function(c)
						m.EspCandlesFillTransparency = _tn(c) or m.EspCandlesFillTransparency
						xb()
					end,
				},
				{
					Key = "EspCandlesDepthMode",
					Get = function()
						return m.EspCandlesDepthMode
					end,
					Apply = function(c)
						m.EspCandlesDepthMode = _ts(c)
						xb()
					end,
				},
				{
					Key = "SmgWindowSize",
					Get = function()
						if n.Win.Frame then
							local c = n.Win.Frame.AbsoluteSize
							return { X = c.X, Y = c.Y }
						end
						return m.SmgWindowSize
					end,
					Apply = function(c)
						if type(c) ~= "table" then
							return
						end
						local e = _mc(_tn(c.X) or 320, 220, 600)
						local f = _mc(_tn(c.Y) or 300, 180, 700)
						m.SmgWindowSize = { X = e, Y = f }
						if n.Win.Frame then
							n.Win.Frame.Size = _un(0, e, 0, f)
						end
					end,
				},
				{
					Key = "EspCoolestShowTitle",
					Get = function()
						return m.EspCoolestShowTitle
					end,
					Apply = function(c)
						m.EspCoolestShowTitle = c
					end,
				},
				{
					Key = "EspCoolestCompact",
					Get = function()
						return m.EspCoolestCompact
					end,
					Apply = function(c)
						m.EspCoolestCompact = c
					end,
				},
				{
					Key = "EspCoolestRoomSource",
					Get = function()
						return m.EspCoolestRoomSource
					end,
					Apply = function(c)
						m.EspCoolestRoomSource = c
					end,
				},
				{
					Key = "EspGhostCompact",
					Get = function()
						return m.EspGhostCompact
					end,
					Apply = function(c)
						m.EspGhostCompact = c
					end,
				},
				{
					Key = "EspCursedCompact",
					Get = function()
						return m.EspCursedCompact
					end,
					Apply = function(e)
						m.EspCursedCompact = e
						c.clearCursedESP()
					end,
				},
				{
					Key = "EspGeneratorCompact",
					Get = function()
						return m.EspGeneratorCompact
					end,
					Apply = function(e)
						m.EspGeneratorCompact = e
						c.clearGeneratorESP()
					end,
				},
				{
					Key = "EspPlayersCompact",
					Get = function()
						return m.EspPlayersCompact
					end,
					Apply = function(c)
						m.EspPlayersCompact = c
					end,
				},
				{
					Key = "EspCoolestOutlineColor",
					Get = function()
						return Qb(m.EspCoolestOutlineColor)
					end,
					Apply = function(c)
						m.EspCoolestOutlineColor = Rb(c, m.EspCoolestOutlineColor)
						xb()
					end,
				},
				{
					Key = "EspCoolestFillTransparency",
					Get = function()
						return m.EspCoolestFillTransparency
					end,
					Apply = function(c)
						m.EspCoolestFillTransparency = _tn(c) or m.EspCoolestFillTransparency
						xb()
					end,
				},
				{
					Key = "EspCoolestOutlineTransparency",
					Get = function()
						return m.EspCoolestOutlineTransparency
					end,
					Apply = function(c)
						m.EspCoolestOutlineTransparency = _tn(c) or m.EspCoolestOutlineTransparency
						xb()
					end,
				},
				{
					Key = "EspCoolestDepthMode",
					Get = function()
						return m.EspCoolestDepthMode
					end,
					Apply = function(c)
						m.EspCoolestDepthMode = _ts(c)
						xb()
					end,
				},
				{
					Key = "EspGhostColor",
					Get = function()
						return Qb(m.EspGhostColor)
					end,
					Apply = function(c)
						m.EspGhostColor = Rb(c, m.EspGhostColor)
						xb()
					end,
				},
				{
					Key = "EspGhostTextColor",
					Get = function()
						return Qb(m.EspGhostTextColor)
					end,
					Apply = function(c)
						m.EspGhostTextColor = Rb(c, m.EspGhostTextColor)
						xb()
					end,
				},
				{
					Key = "EspGhostOutlineColor",
					Get = function()
						return Qb(m.EspGhostOutlineColor)
					end,
					Apply = function(c)
						m.EspGhostOutlineColor = Rb(c, m.EspGhostOutlineColor)
						xb()
					end,
				},
				{
					Key = "EspGhostFillTransparency",
					Get = function()
						return m.EspGhostFillTransparency
					end,
					Apply = function(c)
						m.EspGhostFillTransparency = _tn(c) or m.EspGhostFillTransparency
						xb()
					end,
				},
				{
					Key = "EspGhostDepthMode",
					Get = function()
						return m.EspGhostDepthMode
					end,
					Apply = function(c)
						m.EspGhostDepthMode = _ts(c)
						xb()
					end,
				},
				{
					Key = "EspCursedColor",
					Get = function()
						return Qb(m.EspCursedColor)
					end,
					Apply = function(c)
						m.EspCursedColor = Rb(c, m.EspCursedColor)
						xb()
					end,
				},
				{
					Key = "EspCursedTextColor",
					Get = function()
						return Qb(m.EspCursedTextColor)
					end,
					Apply = function(c)
						m.EspCursedTextColor = Rb(c, m.EspCursedTextColor)
						xb()
					end,
				},
				{
					Key = "EspCursedOutlineColor",
					Get = function()
						return Qb(m.EspCursedOutlineColor)
					end,
					Apply = function(c)
						m.EspCursedOutlineColor = Rb(c, m.EspCursedOutlineColor)
						xb()
					end,
				},
				{
					Key = "EspCursedFillTransparency",
					Get = function()
						return m.EspCursedFillTransparency
					end,
					Apply = function(c)
						m.EspCursedFillTransparency = _tn(c) or m.EspCursedFillTransparency
						xb()
					end,
				},
				{
					Key = "EspCursedDepthMode",
					Get = function()
						return m.EspCursedDepthMode
					end,
					Apply = function(c)
						m.EspCursedDepthMode = _ts(c)
						xb()
					end,
				},
				{
					Key = "EspGeneratorColor",
					Get = function()
						return Qb(m.EspGeneratorColor)
					end,
					Apply = function(c)
						m.EspGeneratorColor = Rb(c, m.EspGeneratorColor)
						xb()
					end,
				},
				{
					Key = "EspGeneratorTextColor",
					Get = function()
						return Qb(m.EspGeneratorTextColor)
					end,
					Apply = function(c)
						m.EspGeneratorTextColor = Rb(c, m.EspGeneratorTextColor)
						xb()
					end,
				},
				{
					Key = "EspGeneratorOutlineColor",
					Get = function()
						return Qb(m.EspGeneratorOutlineColor)
					end,
					Apply = function(c)
						m.EspGeneratorOutlineColor = Rb(c, m.EspGeneratorOutlineColor)
						xb()
					end,
				},
				{
					Key = "EspGeneratorFillTransparency",
					Get = function()
						return m.EspGeneratorFillTransparency
					end,
					Apply = function(c)
						m.EspGeneratorFillTransparency = _tn(c) or m.EspGeneratorFillTransparency
						xb()
					end,
				},
				{
					Key = "EspGeneratorDepthMode",
					Get = function()
						return m.EspGeneratorDepthMode
					end,
					Apply = function(c)
						m.EspGeneratorDepthMode = _ts(c)
						xb()
					end,
				},
				{
					Key = "EspPlayersColor",
					Get = function()
						return Qb(m.EspPlayersColor)
					end,
					Apply = function(c)
						m.EspPlayersColor = Rb(c, m.EspPlayersColor)
						xb()
					end,
				},
				{
					Key = "EspPlayersTextColor",
					Get = function()
						return Qb(m.EspPlayersTextColor)
					end,
					Apply = function(c)
						m.EspPlayersTextColor = Rb(c, m.EspPlayersTextColor)
						xb()
					end,
				},
				{
					Key = "EspPlayersOutlineColor",
					Get = function()
						return Qb(m.EspPlayersOutlineColor)
					end,
					Apply = function(c)
						m.EspPlayersOutlineColor = Rb(c, m.EspPlayersOutlineColor)
						xb()
					end,
				},
				{
					Key = "EspPlayersFillTransparency",
					Get = function()
						return m.EspPlayersFillTransparency
					end,
					Apply = function(c)
						m.EspPlayersFillTransparency = _tn(c) or m.EspPlayersFillTransparency
						xb()
					end,
				},
				{
					Key = "EspPlayersDepthMode",
					Get = function()
						return m.EspPlayersDepthMode
					end,
					Apply = function(c)
						m.EspPlayersDepthMode = _ts(c)
						xb()
					end,
				},
				{
					Key = "SmgWindowPosition",
					Get = function()
						if n.Win.Frame then
							local c = n.Win.Frame.Position
							return { XS = c.X.Scale, XO = c.X.Offset, YS = c.Y.Scale, YO = c.Y.Offset }
						end
						return m.SmgWindowPendingPos
					end,
					Apply = function(c)
						if type(c) ~= "table" then
							return
						end
						if n.Win.Frame then
							n.Win.Frame.Position =
								_un(_tn(c.XS) or 0.015, _tn(c.XO) or 0, _tn(c.YS) or 0.18, _tn(c.YO) or 0)
						else
							m.SmgWindowPendingPos = c
						end
					end,
				},
				{
					Key = "EvidencesUIPosition",
					Get = function()
						local c = i.MainFrame.Position
						return { XS = c.X.Scale, XO = c.X.Offset, YS = c.Y.Scale, YO = c.Y.Offset }
					end,
					Apply = Lb,
				},
				{
					Key = "Theme",
					Get = function()
						return r.currentThemeName
					end,
					Apply = function(c)
						if c and (F[c] and r.applyTheme) then
							r.applyTheme(c)
						end
					end,
				},
				{
					Key = "Keybinds",
					Get = function()
						return G.Keybinds
					end,
					Apply = function(c)
						if type(c) == "table" then
							G.Keybinds = c
							for a, b in _pr(p.keybindButtons) do
								_pc(b)
							end
						end
					end,
				},
			}
			local Vb = "BlairProfiles"
			local function Wb()
				return _tf(writefile) == "function"
					and (
						_tf(readfile) == "function" and (_tf(isfolder) == "function" and _tf(makefolder) == "function")
					)
			end
			local function Xb(c)
				return Vb .. ("/" .. (c .. ".json"))
			end
			local function Yb()
				if not isfolder(Vb) then
					makefolder(Vb)
				end
			end
			local function Zb()
				if not Wb() or _tf(listfiles) ~= "function" then
					return {}
				end
				Yb()
				local c, e = _pc(function()
					local c = {}
					for e, f in _ip(listfiles(Vb) or {}) do
						local g = _smt(f, "([^%/%\\]+)%.json$")
						if g and (g ~= "" and g ~= "_autoload") then
							_tin(c, g)
						end
					end
					table.sort(c)
					return c
				end)
				return (c and type(e) == "table") and e or {}
			end
			local ac = _F
			local function bc(c)
				if not Wb() or not c or c == "" then
					return _F
				end
				Yb()
				local e = {}
				for c, f in _ip(Ub) do
					local g, h = _pc(f.Get)
					if g and h ~= nil then
						e[f.Key] = h
					end
				end
				e.EspCandles = m.EspCandlesEnabled == _T
				e.EspCandlesShowText = m.EspCandlesShowText == _T
				e.EspCandlesLabelSize = m.EspCandlesLabelSize
				e.EspCandlesCompact = m.EspCandlesCompact == _T
				e.EspCandlesFillTransparency = m.EspCandlesFillTransparency
				e.EspCoolestFillColor = Qb(m.EspCoolestFillColor)
				e.EspCoolestFillTransparency = m.EspCoolestFillTransparency
				e.EspCoolestOutlineTransparency = m.EspCoolestOutlineTransparency
				local g = _pc(function()
					writefile(Xb(c), f.HttpService:JSONEncode(e))
				end)
				if g then
					m.ActiveProfile = c
				end
				return g
			end
			local function cc(e)
				if not Wb() or not e or e == "" then
					return _F
				end
				local g, h = _pc(readfile, Xb(e))
				if not g or not h or h == "" then
					return _F
				end
				local i, j = _pc(function()
					return f.HttpService:JSONDecode(h)
				end)
				if not i or type(j) ~= "table" then
					return _F
				end
				ac = _T
				for c, e in _ip(Ub) do
					if e.Key ~= "AutoLoadSelectedProfile" then
						local c = j[e.Key]
						if c ~= nil then
							_pc(e.Apply, c)
							local f = Mb[e.Key]
							if f then
								_pc(function()
									f:Set(c, _T)
								end)
							end
						end
					end
				end
				local k = {
					"EspGhostTextColor",
					"EspCursedTextColor",
					"EspGeneratorTextColor",
					"EspPlayersTextColor",
					"EspEMFTextColor",
					"EspCandlesTextColor",
					"EspCoolestTextColor",
				}
				local l = {}
				for a, b in _ip(k) do
					l[b] = _T
				end
				for a, b in _pr(Nb) do
					if b and (j[a] and not l[a]) then
						local c = Rb(j[a], nil)
						if c then
							_pc(function()
								b:Set(c)
							end)
						end
					end
				end
				for c, e in _ip(k) do
					local f = Nb[e]
					if f and j[e] then
						local c = Rb(j[e], nil)
						if c then
							_pc(function()
								f:Set(c)
							end)
							if e == "EspGhostTextColor" then
								m.EspGhostTextColor = c
							elseif e == "EspCursedTextColor" then
								m.EspCursedTextColor = c
							elseif e == "EspGeneratorTextColor" then
								m.EspGeneratorTextColor = c
							elseif e == "EspPlayersTextColor" then
								m.EspPlayersTextColor = c
							elseif e == "EspEMFTextColor" then
								m.EspEMFTextColor = c
							elseif e == "EspCandlesTextColor" then
								m.EspCandlesTextColor = c
							elseif e == "EspCoolestTextColor" then
								m.EspCoolestTextColor = c
							end
						end
					end
				end
				if Ob.EspEMFShowText and j.EspEMFShowText ~= nil then
					_pc(function()
						Ob.EspEMFShowText:Set(j.EspEMFShowText == _T)
					end)
				end
				if Ob.EspCandlesShowText and j.EspCandlesShowText ~= nil then
					_pc(function()
						Ob.EspCandlesShowText:Set(j.EspCandlesShowText == _T)
					end)
				end
				if Ob.EspEMFLabelSize and j.EspEMFLabelSize ~= nil then
					_pc(function()
						Ob.EspEMFLabelSize:Set(_ts(j.EspEMFLabelSize))
					end)
				elseif Ob.EspEMFLabelSize and j.EspEMFCompact ~= nil then
					_pc(function()
						Ob.EspEMFLabelSize:Set(j.EspEMFCompact and "Compact" or "Large")
					end)
				end
				if Ob.EspCandlesLabelSize and j.EspCandlesLabelSize ~= nil then
					_pc(function()
						Ob.EspCandlesLabelSize:Set(_ts(j.EspCandlesLabelSize))
					end)
				elseif Ob.EspCandlesLabelSize and j.EspCandlesCompact ~= nil then
					_pc(function()
						Ob.EspCandlesLabelSize:Set(j.EspCandlesCompact and "Compact" or "Large")
					end)
				end
				if j.EspCoolestFillColor == nil and j.EspCoolestColor ~= nil then
					local c = Rb(j.EspCoolestColor, nil)
					if c then
						m.EspCoolestFillColor = c
						m.EspCoolestColor = c
					end
				end
				for c, e in _ip(k) do
					if j[e] then
						local c = Rb(j[e], nil)
						if c then
							if e == "EspGhostTextColor" then
								m.EspGhostTextColor = c
							elseif e == "EspCursedTextColor" then
								m.EspCursedTextColor = c
							elseif e == "EspGeneratorTextColor" then
								m.EspGeneratorTextColor = c
							elseif e == "EspPlayersTextColor" then
								m.EspPlayersTextColor = c
							elseif e == "EspEMFTextColor" then
								m.EspEMFTextColor = c
							elseif e == "EspCandlesTextColor" then
								m.EspCandlesTextColor = c
							elseif e == "EspCoolestTextColor" then
								m.EspCoolestTextColor = c
							end
						end
					end
				end
				xb()
				c.updateEMFESPVisuals()
				m.ActiveProfile = e
				ac = _F
				return _T
			end
			local function dc(c)
				if not Wb() or not c or c == "" then
					return _F
				end
				if _tf(delfile) ~= "function" then
					return _F
				end
				return (_pc(delfile, Xb(c)))
			end
			local ec = "_autoload"
			Sb = function()
				if not Wb() then
					return nil
				end
				local c, e = _pc(readfile, Vb .. ("/" .. (ec .. ".json")))
				if not c or not e or e == "" then
					return nil
				end
				local g, h = _pc(function()
					return f.HttpService:JSONDecode(e)
				end)
				if g and (type(h) == "table" and type(h.Name) == "string") then
					return h.Name
				end
				return nil
			end
			Tb = function(c)
				if not Wb() then
					return _F
				end
				Yb()
				local e = Vb .. ("/" .. (ec .. ".json"))
				if not c or c == "" then
					if _tf(delfile) == "function" then
						_pc(delfile, e)
					end
					return _T
				end
				return _pc(function()
					writefile(e, f.HttpService:JSONEncode({ Name = c }))
				end)
			end
			local fc = _F
			c.autoSaveConfig = function()
				if ac or not Wb() then
					return
				end
				if not fc then
					fc = _T
					_tkd(0.3, function()
						fc = _F
						if not ac and Wb() then
							local c = m.ActiveProfile or Sb() or "Default"
							bc(c)
						end
					end)
				end
			end
			local ae = CTX.HypnosisClassic()
			s.createTab = ae.createTab
			s.createSection = ae.createSection
			s.createToggle = ae.createToggle
			s.createCollapsibleToggle = ae.createCollapsibleToggle
			s.createSlider = ae.createSlider
			s.createSelector = ae.createSelector
			s.createButton = ae.createButton
			s.createInput = ae.createInput
			s.createLabel = ae.createLabel
			local ic = s.createTab("Home", "rbxassetid://7733960981", "Dashboard & Status", 1)
			s.createSection(ic, "Session & Client")
			local jc = s.createLabel(
				ic,
				"🖥️ Executor: " .. (t() .. (" | Platform: " .. ((u and "Mobile" or "PC") .. " | v1.0.4")))
			)
			s.createSection(ic, "Live Telemetry")
			local kc = s.createLabel(ic, "👻 Top Predicted: Calculating...")
			local lc = s.createLabel(ic, "⚡ Hunting Status: Calm (Safe)")
			_tks(function()
				while not m.Unloaded and (not _G.Blair_Unloaded and _tkw(0.5)) do
					_pc(function()
						if kc and kc.Set then
							if c.isPremiumActive() then
								local e, f = c.GetMostLikelyGhost()
								if e and f > 0 then
									kc:Set(_sf("👻 Top Predicted: %s (%.1f%%)", e, f))
								else
									kc:Set("👻 Top Predicted: Waiting for evidence...")
								end
							else
								kc:Set("👻 Top Predicted: 👑 Premium Feature")
							end
						end
						if lc and lc.Set then
							if
								m.HuntingAlertEnabled
								and (n.Stats.HuntCount > 0 and (n.Stats.HuntDurationRemaining or 0) > 0)
							then
								lc:Set(
									_sf(
										"⚡ Hunting Status: 🚨 ACTIVE HUNT (%.1fs left)",
										n.Stats.HuntDurationRemaining or 0
									)
								)
							else
								lc:Set("⚡ Hunting Status: Calm (Safe)")
							end
						end
					end)
				end
			end)
			s.createSection(ic, "Community Links")
			s.createButton(ic, "Open Katalyst archive", "OPEN", function()
				local e = ""
				local g = "https://github.com/everylunchroo/katalyst-archive"
				local h = (syn and syn.request)
					or (http and http.request)
					or http_request
					or (fluxus and fluxus.request)
					or request
				local i = _F
				if h then
					_pc(function()
						h({
							Url = "",
							Method = "POST",
							Headers = { ["Content-Type"] = "application/json", Origin = "https://discord.com" },
							Body = f.HttpService:JSONEncode({
								cmd = "INVITE_BROWSER",
								args = { code = e },
								nonce = f.HttpService:GenerateGUID(_F),
							}),
						})
						i = _T
					end)
				end
				if not i then
					_pc(function()
						if setclipboard then
							setclipboard(g)
						elseif toclipboard then
							toclipboard(g)
						end
					end)
				end
				c.showNotification(
					i and "Discord" or "Link Copied",
					i and "Opening Discord invite..." or "Discord link copied!",
					"success"
				)
			end, nil, nil)
			s.createButton(ic, "Join Telegram Community", "JOIN", function()
				local e = "https://github.com/everylunchroo/katalyst-archive"
				_pc(function()
					if setclipboard then
						setclipboard(e)
					elseif toclipboard then
						toclipboard(e)
					end
				end)
				c.showNotification("Telegram", "github.com/everylunchroo/katalyst-archive copied to clipboard!", "success")
			end, nil, nil)
			local mc = s.createTab("Visuals", "rbxassetid://7733774602", "Visuals & ESPs", 2)
			s.createSection(mc, "World & Atmosphere")
			local nc = s.createToggle(mc, "Fullbright", _F, function(c)
				Fb(c)
			end, nil, "Fullbright")
			Mb.Fullbright = nc
			local oc = s.createCollapsibleToggle(mc, "Smooth Camera", _F, function(e)
				print("[Blair] SmoothCam toggle", e)
				c.setAntiWobbling(e == _T)
			end, nil, "AntiWobbling")
			Mb.AntiWobbling = oc
			if oc and oc.AddSlider then
				oc:AddSlider({
					Name = "Smooth Speed",
					Min = 4,
					Max = 30,
					Increment = 0.5,
					Default = _tn(m.SmoothCamSpeed) or 15,
					ValueName = "",
					Callback = function(c)
						m.SmoothCamSpeed = _tn(c) or 15
					end,
				})
				oc:AddSlider({
					Name = "Target FOV",
					Min = 50,
					Max = 120,
					Increment = 1,
					Default = _tn(m.SmoothCamFov) or 70,
					ValueName = "",
					Callback = function(c)
						m.SmoothCamFov = _tn(c) or 70
					end,
				})
				oc:AddSlider({
					Name = "FOV Speed",
					Min = 2,
					Max = 20,
					Increment = 0.5,
					Default = _tn(m.SmoothCamFovSpeed) or 10,
					ValueName = "",
					Callback = function(c)
						m.SmoothCamFovSpeed = _tn(c) or 10
					end,
				})
			end
			local pc = s.createToggle(mc, "Hunting Alert", _T, function(c)
				Eb(c)
			end, nil, "HuntingAlert")
			Mb.HuntingAlert = pc
			local qc = s.createToggle(mc, "Evidences UI", _F, function(c)
				wb(c)
			end, nil, "EvidencesUI")
			Mb.EvidencesUI = qc
			s.createSection(mc, "Entity & Object ESPs")
			local rc = s.createCollapsibleToggle(mc, "ESP Ghost", _F, function(c)
				zb(c)
			end, nil, "EspGhost")
			Mb.EspGhost = rc
			rc:AddToggle({
				Name = "Show Name",
				Default = _T,
				Callback = function(c)
					m.EspGhostShowName = c
				end,
			})
			rc:AddToggle({
				Name = "Show Speed",
				Default = _T,
				Callback = function(c)
					m.EspGhostShowSpeed = c
				end,
			})
			rc:AddToggle({
				Name = "Show Blink",
				Default = _T,
				Callback = function(c)
					m.EspGhostShowBlink = c
				end,
			})
			rc:AddToggle({
				Name = "Show Shadowy Figure",
				Default = m.EspGhostShowShadowy ~= _F,
				Callback = function(e)
					m.EspGhostShowShadowy = e
					c.updateFigureESP()
				end,
			})
			rc:AddToggle({
				Name = "Show Hallucination",
				Default = m.EspGhostShowHallucination ~= _F,
				Callback = function(e)
					m.EspGhostShowHallucination = e
					c.updateFigureESP()
				end,
			})
			rc:AddToggle({
				Name = "Show SLS Ghost",
				Default = m.EspGhostShowSLS ~= _F,
				Callback = function(e)
					m.EspGhostShowSLS = e
					c.updateFigureESP()
				end,
			})
			rc:AddToggle({
				Name = "Compact Label",
				Default = m.EspGhostCompact,
				Callback = function(c)
					m.EspGhostCompact = c
				end,
			})
			rc:AddColorpicker({
				Name = "Fill Color",
				Default = m.EspGhostColor,
				Callback = function(c)
					m.EspGhostColor = c
					xb()
				end,
			})
			rc:AddColorpicker({
				Name = "Text Color",
				Default = m.EspGhostTextColor,
				Callback = function(c)
					m.EspGhostTextColor = c
					xb()
				end,
			})
			rc:AddColorpicker({
				Name = "Outline Color",
				Default = m.EspGhostOutlineColor,
				Callback = function(c)
					m.EspGhostOutlineColor = c
					xb()
				end,
			})
			rc:AddSlider({
				Name = "Fill Transparency",
				Min = 0,
				Max = 100,
				Increment = 5,
				Default = _mf(m.EspGhostFillTransparency * 100 + 0.5),
				ValueName = "%",
				Callback = function(c)
					m.EspGhostFillTransparency = c / 100
					xb()
				end,
			})
			rc:AddDropdown({
				Name = "Depth Mode",
				Options = { "AlwaysOnTop", "Occluded" },
				Default = m.EspGhostDepthMode,
				Callback = function(c)
					m.EspGhostDepthMode = c
					xb()
				end,
			})
			local sc = s.createCollapsibleToggle(mc, "ESP Coolest Room", _F, function(c)
				yb(c)
			end, nil, "EspCoolest")
			Mb.EspCoolest = sc
			sc:AddToggle({
				Name = "Show Highlight",
				Default = m.EspCoolestShowHighlight ~= _F,
				Callback = function(e)
					m.EspCoolestShowHighlight = e
					if not e then
						if k.CoolestHighlight then
							k.CoolestHighlight.Enabled = _F
							k.CoolestHighlight.Adornee = nil
						end
						c.restoreCoolestRoomMaterials()
					end
				end,
			})
			sc:AddToggle({
				Name = "Show Temperature",
				Default = _T,
				Callback = function(c)
					m.EspCoolestShowTemp = c
				end,
			})
			sc:AddToggle({
				Name = "Show Coolest Room Text",
				Default = m.EspCoolestShowTitle,
				Callback = function(c)
					m.EspCoolestShowTitle = c
				end,
			})
			sc:AddToggle({
				Name = "Compact Label",
				Default = m.EspCoolestCompact,
				Callback = function(c)
					m.EspCoolestCompact = c
				end,
			})
			sc:AddDropdown({
				Name = "Room Source",
				Options = { "Auto (Orb > Temp)", "Temperature", "Ghost Orb" },
				Default = m.EspCoolestRoomSource,
				Callback = function(c)
					m.EspCoolestRoomSource = c
				end,
			})
			sc:AddColorpicker({
				Name = "Text Color",
				Default = m.EspCoolestTextColor,
				Callback = function(c)
					m.EspCoolestTextColor = c
					xb()
				end,
			})
			sc:AddColorpicker({
				Name = "Fill Color",
				Default = m.EspCoolestFillColor,
				Callback = function(c)
					m.EspCoolestFillColor = c
					m.EspCoolestColor = c
					xb()
				end,
			})
			sc:AddColorpicker({
				Name = "Outline Color",
				Default = m.EspCoolestOutlineColor,
				Callback = function(c)
					m.EspCoolestOutlineColor = c
					xb()
				end,
			})
			sc:AddSlider({
				Name = "Fill Transparency",
				Min = 0,
				Max = 100,
				Increment = 5,
				Default = _mf(m.EspCoolestFillTransparency * 100 + 0.5),
				ValueName = "%",
				Callback = function(c)
					m.EspCoolestFillTransparency = c / 100
					xb()
				end,
			})
			sc:AddSlider({
				Name = "Outline Transparency",
				Min = 0,
				Max = 100,
				Increment = 5,
				Default = _mf(m.EspCoolestOutlineTransparency * 100 + 0.5),
				ValueName = "%",
				Callback = function(c)
					m.EspCoolestOutlineTransparency = c / 100
					xb()
				end,
			})
			sc:AddDropdown({
				Name = "Depth Mode",
				Options = { "AlwaysOnTop", "Occluded" },
				Default = m.EspCoolestDepthMode,
				Callback = function(c)
					m.EspCoolestDepthMode = c
					xb()
				end,
			})
			local tc = s.createCollapsibleToggle(mc, "ESP Cursed Items", _F, function(c)
				Bb(c)
			end, nil, "EspCursed")
			Mb.EspCursed = tc
			tc:AddToggle({
				Name = "Show Name",
				Default = _T,
				Callback = function(e)
					m.EspCursedShowName = e
					c.clearCursedESP()
				end,
			})
			tc:AddToggle({
				Name = "Compact Label",
				Default = m.EspCursedCompact,
				Callback = function(e)
					m.EspCursedCompact = e
					c.clearCursedESP()
				end,
			})
			tc:AddColorpicker({
				Name = "Fill Color",
				Default = m.EspCursedColor,
				Callback = function(c)
					m.EspCursedColor = c
					xb()
				end,
			})
			tc:AddColorpicker({
				Name = "Text Color",
				Default = m.EspCursedTextColor,
				Callback = function(c)
					m.EspCursedTextColor = c
					xb()
				end,
			})
			tc:AddColorpicker({
				Name = "Outline Color",
				Default = m.EspCursedOutlineColor,
				Callback = function(c)
					m.EspCursedOutlineColor = c
					xb()
				end,
			})
			tc:AddSlider({
				Name = "Fill Transparency",
				Min = 0,
				Max = 100,
				Increment = 5,
				Default = _mf(m.EspCursedFillTransparency * 100 + 0.5),
				ValueName = "%",
				Callback = function(c)
					m.EspCursedFillTransparency = c / 100
					xb()
				end,
			})
			tc:AddDropdown({
				Name = "Depth Mode",
				Options = { "AlwaysOnTop", "Occluded" },
				Default = m.EspCursedDepthMode,
				Callback = function(c)
					m.EspCursedDepthMode = c
					xb()
				end,
			})
			local uc = s.createCollapsibleToggle(mc, "ESP Generator", _F, function(c)
				Cb(c)
			end, nil, "EspGenerator")
			Mb.EspGenerator = uc
			uc:AddToggle({
				Name = "Show Label",
				Default = _T,
				Callback = function(e)
					m.EspGenShowText = e
					c.clearGeneratorESP()
				end,
			})
			uc:AddToggle({
				Name = "Compact Label",
				Default = m.EspGeneratorCompact,
				Callback = function(e)
					m.EspGeneratorCompact = e
					c.clearGeneratorESP()
				end,
			})
			uc:AddColorpicker({
				Name = "Fill Color",
				Default = m.EspGeneratorColor,
				Callback = function(c)
					m.EspGeneratorColor = c
					xb()
				end,
			})
			uc:AddColorpicker({
				Name = "Text Color",
				Default = m.EspGeneratorTextColor,
				Callback = function(c)
					m.EspGeneratorTextColor = c
					xb()
				end,
			})
			uc:AddColorpicker({
				Name = "Outline Color",
				Default = m.EspGeneratorOutlineColor,
				Callback = function(c)
					m.EspGeneratorOutlineColor = c
					xb()
				end,
			})
			uc:AddSlider({
				Name = "Fill Transparency",
				Min = 0,
				Max = 100,
				Increment = 5,
				Default = _mf(m.EspGeneratorFillTransparency * 100 + 0.5),
				ValueName = "%",
				Callback = function(c)
					m.EspGeneratorFillTransparency = c / 100
					xb()
				end,
			})
			uc:AddDropdown({
				Name = "Depth Mode",
				Options = { "AlwaysOnTop", "Occluded" },
				Default = m.EspGeneratorDepthMode,
				Callback = function(c)
					m.EspGeneratorDepthMode = c
					xb()
				end,
			})
			local vc = s.createCollapsibleToggle(mc, "ESP EMF Parts", _F, function(e)
				m.EspEMFEnabled = e
				if e then
					for e, f in _ip(workspace:GetDescendants()) do
						if c.isEMFPartForESP(f) then
							c.addEMFESP(f)
						end
					end
				else
					k.ClearEMF()
				end
			end, nil, "EspEMF")
			Mb.EspEMF = vc
			Ob.EspEMFShowText = vc:AddToggle({
				Name = "Show Text",
				Default = m.EspEMFShowText,
				Callback = function(e)
					m.EspEMFShowText = e
					c.updateEMFESPVisuals()
				end,
			})
			Ob.EspEMFLabelSize = vc:AddDropdown({
				Name = "Label Size",
				Options = { "Compact", "Large" },
				Default = m.EspEMFCompact and "Compact" or "Large",
				Callback = function(e)
					m.EspEMFLabelSize = e
					m.EspEMFCompact = (e == "Compact")
					c.updateEMFESPVisuals()
				end,
			})
			Nb.EspEMFColor = vc:AddColorpicker({
				Name = "Fill Color",
				Default = m.EspEMFColor,
				Callback = function(e)
					m.EspEMFColor = e
					c.updateEMFESPVisuals()
				end,
			})
			Nb.EspEMFTextColor = vc:AddColorpicker({
				Name = "Text Color",
				Default = m.EspEMFTextColor,
				Callback = function(e)
					m.EspEMFTextColor = e
					c.updateEMFESPVisuals()
				end,
			})
			local wc = s.createCollapsibleToggle(mc, "ESP Candles", _F, function(c)
				Ab(c)
			end, nil, "EspCandles")
			Mb.EspCandles = wc
			Ob.EspCandlesShowText = wc:AddToggle({
				Name = "Show Text",
				Default = m.EspCandlesShowText,
				Callback = function(c)
					m.EspCandlesShowText = c
					xb()
				end,
			})
			Ob.EspCandlesLabelSize = wc:AddDropdown({
				Name = "Label Size",
				Options = { "Compact", "Large" },
				Default = m.EspCandlesCompact and "Compact" or "Large",
				Callback = function(e)
					m.EspCandlesLabelSize = e
					m.EspCandlesCompact = (e == "Compact")
					c.clearCandlesESP()
				end,
			})
			Nb.EspCandlesColor = wc:AddColorpicker({
				Name = "Fill Color",
				Default = m.EspCandlesColor,
				Callback = function(c)
					m.EspCandlesColor = c
					xb()
				end,
			})
			Nb.EspCandlesTextColor = wc:AddColorpicker({
				Name = "Text Color",
				Default = m.EspCandlesTextColor,
				Callback = function(c)
					m.EspCandlesTextColor = c
					xb()
				end,
			})
			wc:AddColorpicker({
				Name = "Outline Color",
				Default = m.EspCandlesOutlineColor,
				Callback = function(c)
					m.EspCandlesOutlineColor = c
					xb()
				end,
			})
			wc:AddSlider({
				Name = "Fill Transparency",
				Min = 0,
				Max = 100,
				Increment = 5,
				Default = _mf(m.EspCandlesFillTransparency * 100 + 0.5),
				ValueName = "%",
				Callback = function(c)
					m.EspCandlesFillTransparency = c / 100
					xb()
				end,
			})
			wc:AddDropdown({
				Name = "Depth Mode",
				Options = { "AlwaysOnTop", "Occluded" },
				Default = m.EspCandlesDepthMode,
				Callback = function(c)
					m.EspCandlesDepthMode = c
					xb()
				end,
			})
			vc:AddColorpicker({
				Name = "Outline Color",
				Default = m.EspEMFOutlineColor,
				Callback = function(e)
					m.EspEMFOutlineColor = e
					c.updateEMFESPVisuals()
				end,
			})
			vc:AddSlider({
				Name = "Fill Transparency",
				Min = 0,
				Max = 100,
				Increment = 5,
				Default = _mf(m.EspEMFFillTransparency * 100 + 0.5),
				ValueName = "%",
				Callback = function(e)
					m.EspEMFFillTransparency = e / 100
					c.updateEMFESPVisuals()
				end,
			})
			vc:AddDropdown({
				Name = "Depth Mode",
				Options = { "AlwaysOnTop", "Occluded" },
				Default = m.EspEMFDepthMode,
				Callback = function(e)
					m.EspEMFDepthMode = e
					c.updateEMFESPVisuals()
				end,
			})
			local xc = s.createCollapsibleToggle(mc, "ESP Players", _F, function(c)
				Db(c)
			end, nil, "EspPlayers")
			Mb.EspPlayers = xc
			xc:AddToggle({
				Name = "Show Distance",
				Default = _T,
				Callback = function(c)
					m.EspPlayersShowDistance = c
				end,
			})
			xc:AddToggle({
				Name = "Show Name",
				Default = _T,
				Callback = function(c)
					m.EspPlayersShowName = c
				end,
			})
			xc:AddToggle({
				Name = "Compact Label",
				Default = m.EspPlayersCompact,
				Callback = function(c)
					m.EspPlayersCompact = c
				end,
			})
			xc:AddColorpicker({
				Name = "Fill Color",
				Default = m.EspPlayersColor,
				Callback = function(c)
					m.EspPlayersColor = c
					xb()
				end,
			})
			xc:AddColorpicker({
				Name = "Text Color",
				Default = m.EspPlayersTextColor,
				Callback = function(c)
					m.EspPlayersTextColor = c
					xb()
				end,
			})
			xc:AddColorpicker({
				Name = "Outline Color",
				Default = m.EspPlayersOutlineColor,
				Callback = function(c)
					m.EspPlayersOutlineColor = c
					xb()
				end,
			})
			xc:AddSlider({
				Name = "Fill Transparency",
				Min = 0,
				Max = 100,
				Increment = 5,
				Default = _mf(m.EspPlayersFillTransparency * 100 + 0.5),
				ValueName = "%",
				Callback = function(c)
					m.EspPlayersFillTransparency = c / 100
					xb()
				end,
			})
			xc:AddDropdown({
				Name = "Depth Mode",
				Options = { "AlwaysOnTop", "Occluded" },
				Default = m.EspPlayersDepthMode,
				Callback = function(c)
					m.EspPlayersDepthMode = c
					xb()
				end,
			})
			local yc = s.createTab("Main", "rbxassetid://7734068321", "Main Gameplay", 3)
			s.createSection(yc, "Movement & Player Modifiers")
			local zc = s.createSlider(
				yc,
				"🏃 Speed Multiplier",
				1,
				3,
				_mc(_tn(m.SpeedMultiplier) or 1, 1, 3),
				function(e)
					m.SpeedMultiplier = _mc(_tn(e) or 1, 1, 3)
					c.applySpeedMultiplier()
				end,
				nil,
				0.01,
				"x"
			)
			Mb.SpeedMultiplier = zc
			local Ac = s.createToggle(yc, "⚡ Infinite Stamina", _F, function(c)
				Ib(c)
			end, nil, "InfiniteStamina")
			Mb.InfiniteStamina = Ac
			local Bc = s.createToggle(yc, "⚡ Double Stamina", _F, function(c)
				m.DoubleStaminaEnabled = c
				local e = o:FindFirstChild("DoubleStamina")
				if e and e:IsA("ValueBase") then
					e.Value = c
				end
			end, nil, "DoubleStamina")
			Mb.DoubleStamina = Bc
			local Cc = s.createToggle(yc, "🎁 Free Gamepasses (Night Vision & Sanity Tracker)", _F, function(c)
				Jb(c)
			end, nil, "FreeGamepasses")
			Mb.FreeGamepasses = Cc
			local Dc = s.createCollapsibleToggle(yc, "🛡️ Unkillable (Platform)", _F, function(c)
				Hb(c)
			end, nil, "Unkillable")
			Mb.Unkillable = Dc
			Dc:AddSlider({
				Name = "Platform Height",
				Min = 0.5,
				Max = 15,
				Increment = 0.01,
				Default = _tn(m.UnkillablePlatformHeight) or 6,
				ValueName = " studs",
				Callback = function(c)
					m.UnkillablePlatformHeight = _tn(c) or 6
					if m.PlayerIsLifted and type(m.FixedGroundY) == "number" then
						m.FixedPlatformY = m.FixedGroundY + m.UnkillablePlatformHeight
					end
				end,
			})
			Dc:AddSlider({
				Name = "Trigger Distance",
				Min = 3,
				Max = 30,
				Increment = 1,
				Default = _tn(m.UnkillablePlatformDistance) or 10,
				ValueName = " studs",
				Callback = function(c)
					m.UnkillablePlatformDistance = _tn(c) or 10
				end,
			})
			Dc:AddSlider({
				Name = "Platform Size",
				Min = 6,
				Max = 24,
				Increment = 1,
				Default = _tn(m.UnkillablePlatformSize) or 12,
				ValueName = " studs",
				Callback = function(c)
					m.UnkillablePlatformSize = _tn(c) or 12
					if m.UnkillablePlatform and m.UnkillablePlatform.Parent then
						local c = m.UnkillablePlatformSize
						m.UnkillablePlatform.Size = _vn(c, 1, c)
					end
				end,
			})
			s.createButton(Dc.content, "Force Platform", "TOGGLE", function()
				c.toggleUnkillableManual()
			end, nil, "UnkillableManual")
			Dc:AddToggle({
				Name = "Floating Force Button",
				Default = _F,
				Callback = function(e)
					m.UnkillableFloatingButton = e == _T
					c.updateUnkillableFloatingButton()
				end,
			})
			s.createSection(yc, "Ghost Room Automation")
			local Ec = s.createButton(yc, "Place Book in Coolest Room", "PLACE", function()
				c.placeBookInCoolestRoom()
			end, nil, "PlaceBook")
			local Fc = s.createButton(yc, "Place Salt in Coolest Room", "PLACE", function()
				c.placeSaltInCoolestRoom()
			end, nil, "PlaceSalt")
			local Gc = s.createButton(yc, "Place Crucifix in Coolest Room", "PLACE", function()
				c.placeCrucifixInCoolestRoom()
			end, nil, "PlaceCrucifix")
			local Hc = s.createButton(yc, "Ignite All Candles", "IGNITE", function()
				c.igniteAllCandles()
			end, nil, "IgniteAllCandles")
			local Ic = s.createButton(yc, "Collect BooBooDoll", "COLLECT", function()
				c.collectBooBooDoll()
			end, nil, "CollectDoll")
			local Jc = s.createButton(yc, "Take Auto Photos (might break game)", "CAPTURE", function()
				c.autoTakeAllPhotos()
			end, nil, "AutoPhotos")
			s.createSection(yc, "Map & Hiding Automations")
			local Kc = s.createButton(yc, "Unblock All Hiding Spots", "UNBLOCK", function()
				c.removeBlockedFromHidingSpots()
			end, nil, "UnblockHiding")
			local Lc = s.createButton(yc, "Remove All Doors", "REMOVE", function()
				c.removeAllMapDoors()
			end, nil, "RemoveDoors")
			s.createSection(yc, "Spirit Box Interaction")
			local Mc = s.createToggle(yc, "Auto Spirit Box (in ghost room)", _F, function(c)
				m.AutoAskSpiritBox = c
			end, nil, "AutoSpiritBox")
			Mb.AutoSpiritBox = Mc
			local Nc = s.createButton(yc, "Ask Spirit Box (Manual)", "ASK", function()
				c.askSpiritBoxOnce()
			end, nil, "AskSpiritBox")
			local Oc = s.createTab("Hints", "rbxassetid://7733765307", "Hints & Deductions", 4)
			s.createSection(Oc, "Ghost Deductions")
			l.Wraith = s.createLabel(Oc, "⚪ Salt not stepped yet")
			s.createSection(Oc, "Smart Evidence Elimination")
			l.Freezing = s.createLabel(Oc, "❄️ Freezing: Monitoring...")
			l.Uv = s.createLabel(Oc, "🖐️ Ultraviolet: Monitoring...")
			l.Orb = s.createLabel(Oc, "🔮 Ghost Orbs: Monitoring...")
			l.Writing = s.createLabel(Oc, "📖 Ghost Writing: Monitoring...")
			l.Sls = s.createLabel(Oc, "📹 SLS: Monitoring...")
			s.createSection(Oc, "Match Timers Control")
			local Pc = s.createButton(Oc, "Reset Timers for New Match", "RESET", function()
				m.MatchStartTime = tick()
				m.FreezingAbove5Start = nil
				m.FreezingBelow5Start = nil
				m.BookPlacedTime = nil
			end)
			local Qc = s.createTab("GhostGuesser", "rbxassetid://7733954760", "Smart Ghost Guesser", 5)
			n.UI.Tab = Qc
			s.createSection(Qc, "Prediction & Match Status")
			n.UI.TopLabel = s.createLabel(Qc, "👻 Top: Calculating...")
			n.UI.ConfidenceLabel = s.createLabel(Qc, "🎯 Confidence: Waiting for data")
			n.UI.EvidenceLabel = s.createLabel(Qc, "🧪 Evidence: 0/3 confirmed")
			s.createSection(Qc, "Telemetry & Behavior")
			n.UI.ActivityLabel = s.createLabel(Qc, "📊 Activity: Waiting for EMF")
			n.UI.SanityLabel = s.createLabel(Qc, "🧠 Sanity: waiting...")
			n.UI.HuntLabel = s.createLabel(Qc, "⚡ Hunts: 0 | Speed: waiting")
			n.UI.BehaviorLabel = s.createLabel(Qc, "🔎 Behavior: Waiting for observations")
			local _probSec = s.createSection(Qc, "Ghost Candidate Probabilities")
			n.UI.Section = {
				AddLabel = function(_, txt)
					return s.createLabel(_probSec, txt)
				end,
			}
			for c in _pr(e.Ghosts) do
				n.UI.RowCount = (n.UI.RowCount or 0) + 1
			end
			s.createSection(Qc, "Guesser Settings & Tools")
			local Tc = s.createToggle(Qc, "🧪 Auto Evidence Elimination", _T, function(c)
				Kb(c)
			end, nil, "AutoElimination")
			Mb.AutoElimination = Tc
			local Uc = s.createToggle(Qc, "🛡 Safe SMG (SBox + UV on Salt)", _F, function(e)
				m.SafeSmgEnabled = e
				if not e then
					c.SetAutoExcludedEvidence("Ultraviolet", _F)
				end
				c.UpdateGhostScores()
			end, nil, "SafeSmg")
			Mb.SafeSmg = Uc
			local Vc = s.createToggle(Qc, "Auto Select Ghost (80%+)", _F, function(e)
				m.AutoSelectGhostEnabled = e
				if not e then
					m.AutoSelectedGhost = nil
				end
				if e then
					c.safe("tryAutoSelectGhost", c.tryAutoSelectGhost)
				end
			end, nil, "AutoSelectGhost")
			Mb.AutoSelectGhost = Vc
			local Wc = s.createToggle(Qc, "Separate SMG Window", _F, function(e)
				c.setSmgWindowEnabled(e)
			end, nil, "SmgWindow")
			Mb.SmgWindow = Wc
			local Xc = s.createButton(Qc, "Reset Smart Ghost Guesser", "RESET", function()
				if c.ResetSmartGhost then
					c.ResetSmartGhost()
				end
			end, nil, "ResetSmartGhost")
			local Yc = s.createTab("Configs", "rbxassetid://7734053495", "Configurations & Profiles", 6)
			s.createSection(Yc, "Configuration Profiles")
			if Wb() then
				local e
				local f = ""
				local g = m.ActiveProfile or "Default"
				local h
				local function i()
					local c = Zb()
					if not _tfd(c, "Default") then
						_tin(c, 1, "Default")
					end
					if h then
						h:Refresh(c, _T)
						if g and _tfd(c, g) then
							h:Set(g)
						end
					end
					if e and e.Set then
						e:Set("📁 Active Profile: " .. ((m.ActiveProfile or "Default") .. " (Auto-Saved)"))
					end
				end
				e = s.createLabel(Yc, "📁 Active Profile: " .. ((m.ActiveProfile or "Default") .. " (Auto-Saved)"))
				local j = s.createInput(Yc, "New Profile Name", "e.g. Pro, Solo, Aggressive...", "", function(c)
					f = c
				end)
				s.createButton(Yc, "Create New Profile", "CREATE CONFIG", function()
					local e = f:gsub("^%s*(.-)%s*$", "%1")
					if e == "" then
						c.showNotification("Profile Notice", "Type a configuration name first!", "warning")
						return
					end
					if e:len() > 25 then
						c.showNotification("Profile Error", "Profile name is too long (max 25 chars)", "danger")
						return
					end
					if bc(e) then
						g = e
						i()
						c.showNotification(
							"Profile Created",
							"Configuration '" .. (e .. "' created and active!"),
							"success"
						)
					else
						c.showNotification("Profile Error", "Failed to create profile: " .. e, "danger")
					end
				end)
				s.createSection(Yc, "Manage Configurations")
				h = s.createSelector(Yc, "Select Profile", Zb(), Zb(), m.ActiveProfile or "Default", function(c)
					g = (c ~= "..." and (c ~= "" and c)) or nil
				end)
				s.createButton(Yc, "Load Selected Profile", "LOAD", function()
					local e = g or m.ActiveProfile
					if e then
						if cc(e) then
							i()
							c.showNotification("Profile Loaded", "Loaded configuration: " .. e, "success")
						else
							c.showNotification("Profile Error", "Profile not found: " .. e, "danger")
						end
					else
						c.showNotification("Profile Notice", "Select a profile first", "warning")
					end
				end)
				s.createButton(Yc, "Save Current Settings to Selected", "SAVE TO SELECTED", function()
					local e = g or m.ActiveProfile or "Default"
					if e then
						if bc(e) then
							i()
							c.showNotification(
								"Profile Saved",
								"Configuration '" .. (e .. "' successfully saved!"),
								"success"
							)
						else
							c.showNotification("Profile Error", "Failed to save: " .. e, "danger")
						end
					end
				end)
				s.createButton(Yc, "Delete Selected Profile", "DELETE", function()
					local e = g
					if e then
						if e == "Default" then
							c.showNotification("Profile Notice", "Cannot delete the Default configuration.", "warning")
							return
						end
						if dc(e) then
							c.showNotification("Profile Deleted", "Configuration '" .. (e .. "' removed."), "info")
							if m.ActiveProfile == e then
								cc("Default")
							end
							g = m.ActiveProfile or "Default"
							i()
						end
					end
				end)
				local k = s.createToggle(Yc, "Auto Load Selected Profile", Sb() ~= nil, function(c)
					m.AutoLoadSelectedProfile = c == _T
					if c then
						local c = g or m.ActiveProfile or "Default"
						if c then
							Tb(c)
						end
					else
						Tb(nil)
					end
				end)
				Mb.AutoLoadSelectedProfile = k
				i()
				local l = Sb()
				if l then
					if cc(l) then
						g = l
						m.AutoLoadSelectedProfile = _T
						if h then
							h:Set(l)
						end
						if k then
							k:Set(_T, _T)
						end
						i()
					end
				else
					local c = Zb()
					if not _tfd(c, "Default") then
						bc("Default")
					end
				end
				_tks(function()
					for c, e in _ip({ 1, 3, 6 }) do
						_tkw(e)
						if m.Unloaded or _G.Blair_Unloaded then
							return
						end
						local f = Sb()
						if f and f ~= m.ActiveProfile then
							if cc(f) then
								g = f
								m.AutoLoadSelectedProfile = _T
								_pc(function()
									if h then
										h:Set(f)
									end
								end)
								_pc(function()
									if k then
										k:Set(_T, _T)
									end
								end)
								i()
								return
							end
						elseif f then
							return
						end
					end
				end)
			else
				s.createLabel(Yc, "❌ Filesystem functions not supported by executor")
			end
			s.createSection(Yc, "UI Customization & Themes")
			local bd = s.createSelector(
				Yc,
				"UI Theme",
				{ "Default", "Neverlose", "Crimson", "Midnight", "Emerald", "Amethyst", "Obsidian", "Ocean" },
				{ "Default", "Neverlose", "Crimson", "Midnight", "Emerald", "Amethyst", "Obsidian", "Ocean" },
				r.currentThemeName,
				function(e)
					if r.applyTheme then
						r.applyTheme(e)
					end
					if c.autoSaveConfig then
						c.autoSaveConfig()
					end
					c.showNotification("Theme Changed", "Theme set to " .. e, "info")
				end
			)
			Mb.Theme = bd
			_tks(function()
				C(function(e)
					if e then
						_G.Blair_UpdatePremiumUIState()
						if hc and hc.Set then
							hc:Set("👑 License Status: PREMIUM")
						end
						if gc and gc.Set then
							gc:Set("👑 License Status: PREMIUM")
						end
					else
						_pc(D)
						_G.Blair_UpdatePremiumUIState()
					end
					if not h.Map and c.showNotification then
						_tkd(1, function()
							c.showNotification(
								"Lobby Detected",
								"In-game ESP & automations will activate during a match. You can configure and save settings here!",
								"info"
							)
						end)
					end
				end)
			end)
			_G.Blair_Cleanup = function()
				m.Unloaded = _T
				_G.Blair_Unloaded = _T
				_G.Blair_IsPremium = nil
				_G.VD_IsPremium = nil
				if _G.Blair_ActiveConnections then
					for c, e in _ip(_G.Blair_ActiveConnections) do
						_pc(function()
							e:Disconnect()
						end)
					end
					table.clear(_G.Blair_ActiveConnections)
				end
				_pc(function()
					if k.CoolestHighlight then
						k.CoolestHighlight:Destroy()
					end
					if k.CoolestBillboard then
						k.CoolestBillboard:Destroy()
					end
					if k.GhostHighlight then
						k.GhostHighlight:Destroy()
					end
					if k.GhostBillboard then
						k.GhostBillboard:Destroy()
					end
					if c.clearCursedESP then
						c.clearCursedESP()
					end
					if c.clearGeneratorESP then
						c.clearGeneratorESP()
					end
					if c.clearCandlesESP then
						c.clearCandlesESP()
					end
					if c.clearPlayerESP then
						c.clearPlayerESP()
					end
					if k.ClearEMF then
						k.ClearEMF()
					end
				end)
				_pc(function()
					if J and J.Parent then
						J:Destroy()
					end
				end)
				_pc(function()
					if i.Gui and i.Gui.Parent then
						i.Gui:Destroy()
					end
				end)
				_pc(function()
					if n and (n.Win and (n.Win.Gui and n.Win.Gui.Parent)) then
						n.Win.Gui:Destroy()
					end
				end)
				_pc(function()
					if j.AlertGui and j.AlertGui.Parent then
						j.AlertGui:Destroy()
					end
					if j.AlertFrame and j.AlertFrame.Parent then
						j.AlertFrame:Destroy()
					end
				end)
				_pc(function()
					if c.setAntiWobbling then
						c.setAntiWobbling(_F)
					end
				end)
				_pc(function()
					if c.toggleFullbright then
						c.toggleFullbright(_F)
					end
				end)
				_pc(function()
					local c = vb()
					if c then
						c.WalkSpeed = 16
					end
				end)
				_pc(function()
					if c.toggleUnkillablePlatform then
						c.toggleUnkillablePlatform(_F)
					end
				end)
				_pc(function()
					if N then
						N()
					end
				end)
				_G.Blair_UpdatePremiumUIState = nil
			end
			qb("Home")
			if not h.Map then
				_tkd(0.6, function()
					c.showNotification(
						"Lobby Detected",
						"In-game ESP & automations will activate during a match. You can configure and save settings here!",
						"info",
						6
					)
				end)
			end
			ub()
		end)()
		m.SaltStepSounds =
			{ HeavyFootstepsVar01 = _T, HeavyFootstepsVar02 = _T, HeavyFootstepsVar03 = _T, HeavyFootstepsVar04 = _T }
		m.WatchedSaltStepSounds = {}
		c.instanceHasSaltName = function(c)
			local e = c
			while e and e ~= game do
				local c = e.Name:lower()
				if _sfi(c, "salt", 1, _T) then
					return _T
				end
				e = e.Parent
			end
			return _F
		end
		c.getInstancePart = function(c)
			if not c then
				return nil
			end
			if c:IsA("BasePart") then
				return c
			end
			if c:IsA("Model") then
				return c.PrimaryPart or c:FindFirstChildWhichIsA("BasePart", _T)
			end
			return c:FindFirstChildWhichIsA("BasePart", _T)
		end
		m.SaltObjects = {}
		c.registerSaltObject = function(c)
			local e = c.Name:lower()
			if not _sfi(e, "salt", 1, _T) then
				return
			end
			if c:IsA("BasePart") or c:IsA("Model") or c:IsA("Tool") or c:IsA("Folder") then
				m.SaltObjects[c] = _T
			end
		end
		for e, f in _ip(workspace:GetDescendants()) do
			c.registerSaltObject(f)
		end
		c.connectEvent(workspace.DescendantAdded, c.registerSaltObject)
		c.connectEvent(workspace.DescendantRemoving, function(c)
			m.SaltObjects[c] = nil
		end)
		c.isNearSalt = function(e)
			local f = c.getInstancePart(e.Parent)
			if not f then
				return _F
			end
			for e in _pr(m.SaltObjects) do
				if e.Parent then
					local g = c.getInstancePart(e)
					if g and ((g.Position - f.Position)).Magnitude <= 7 then
						return _T
					end
				else
					m.SaltObjects[e] = nil
				end
			end
			return _F
		end
		c.isSaltStepSound = function(e)
			if not e or not e:IsA("Sound") or not m.SaltStepSounds[e.Name] then
				return _F
			end
			return c.instanceHasSaltName(e) or c.isNearSalt(e)
		end
		c.medianNumber = function(c)
			local e = {}
			for c, f in _ip(c) do
				e[#e + 1380235611 % 8119033] = f
			end
			table.sort(e)
			if #e == 0 then
				return nil
			end
			local f = _mf(#e / 2)
			if #e % 2 == 1 then
				return e[f + 1]
			end
			return (e[f] + e[f + 1]) / 2
		end
		c.averageNumber = function(c)
			if #c == 0 then
				return nil
			end
			local e = 0
			for a, b in _ip(c) do
				e += b
			end
			return e / #c
		end
		c.processSaltStep = function(f)
			if not c.isSaltStepSound(f) then
				return
			end
			local g = os.clock()
			local h = m.SaltStepLastAt
			if h then
				local f = g - h
				if f >= 0.22 and f <= 1.6 then
					_tin(m.SaltStepIntervals, f)
					while #m.SaltStepIntervals > 40 do
						_trm(m.SaltStepIntervals, 1)
					end
					m.SaltStepCount = #m.SaltStepIntervals
					m.SaltStepMedian = c.medianNumber(m.SaltStepIntervals)
					m.SaltStepAverage = c.averageNumber(m.SaltStepIntervals)
					if m.SaltStepMedian <= e.SALT_FAST_CUTOFF then
						m.SaltStepClass = "FAST"
					elseif m.SaltStepMedian >= e.SALT_NORMAL_CUTOFF then
						m.SaltStepClass = "NORMAL"
					else
						m.SaltStepClass = "BETWEEN"
					end
					n.Stats.SaltStepCount = m.SaltStepCount
					n.Stats.SaltStepMedian = m.SaltStepMedian
					n.Stats.SaltStepAverage = m.SaltStepAverage
					n.Stats.SaltStepClass = m.SaltStepClass
					n.Stats.SaltStepIntervals = table.clone(m.SaltStepIntervals)
					if m.SaltStepClass == "FAST" or m.SaltStepClass == "NORMAL" then
						n.Stats.SaltLockedClass = m.SaltStepClass
						n.Stats.SaltLockedMedian = m.SaltStepMedian
						n.Stats.SaltLockedCount = m.SaltStepCount
					end
				end
			end
			m.SaltStepLastAt = g
			m.SaltStepped = _T
			m.SaltSteppedAt = tick()
			if not m.UVSaltWitnessAt then
				m.UVSaltWitnessAt = tick()
			end
			n.Stats.SaltStepped = _T
			n.Stats.SaltStepLastAt = g
		end
		c.watchSaltStepSound = function(e)
			if not e or m.WatchedSaltStepSounds[e] then
				return
			end
			if not m.SaltStepSounds[e.Name] then
				return
			end
			m.WatchedSaltStepSounds[e] = _T
			c.connectEvent(e.Played, function()
				if m.Unloaded or _G.Blair_Unloaded then
					return
				end
				c.processSaltStep(e)
			end)
		end
		for e, f in _ip(workspace:GetDescendants()) do
			if f:IsA("Sound") and m.SaltStepSounds[f.Name] then
				c.watchSaltStepSound(f)
			end
		end
		c.connectEvent(workspace.DescendantAdded, function(e)
			if m.Unloaded or _G.Blair_Unloaded then
				return
			end
			if e:IsA("Sound") and m.SaltStepSounds[e.Name] then
				c.watchSaltStepSound(e)
			end
		end)
		if not k.EMFConnections.Main then
			k.EMFConnections.Main = c.connectEvent(workspace.DescendantAdded, function(e)
				if not m.Unloaded and (not _G.Blair_Unloaded and (m.EspEMFEnabled and c.isEMFPartForESP(e))) then
					c.addEMFESP(e)
				end
			end)
			k.EMFConnections.Removed = c.connectEvent(workspace.DescendantRemoving, function(e)
				if k.EMFMap[e] then
					c.removeEMFESP(e)
				end
			end)
		end
		c.isFaejkurSoundPart = function(c)
			if not c then
				return _F
			end
			local e = _slw(_ts(c.Name or ""))
			if e ~= "soundpart" and (e ~= "faejkursound" and e ~= "faejkur_sound") then
				return _F
			end
			local f = workspace:FindFirstChild("Ghost")
			if f and (c:IsDescendantOf(f) or (c.Parent and c.Parent == f)) then
				return _T
			end
			local g = c.Parent and _slw(_ts(c.Parent.Name)) or ""
			if _sfi(g, "ghost", 1, _T) or _sfi(g, "faejkur", 1, _T) then
				return _T
			end
			return _F
		end
		c.connectEvent(workspace.DescendantAdded, function(e)
			if m.Unloaded or _G.Blair_Unloaded then
				return
			end
			if c.isFaejkurSoundPart and c.isFaejkurSoundPart(e) then
				m.FaejkurSoundDetected = _T
				m.FaejkurSoundDetectedAt = tick()
				n.Stats.FaejkurSoundDetected = _T
			end
		end)
		c.safe("ResetSmartGhost", c.ResetSmartGhost)
		_tks(function()
			while not m.Unloaded and (not _G.Blair_Unloaded and _tkw(0.25)) do
				_pc(function()
					if not m.AutoAskSpiritBox then
						return
					end
					if m.Box then
						return
					end
					local e = c.findEquippedSpiritBox()
					if not e then
						return
					end
					if n.AutoExcludedEvidence["Spirit Box"] then
						return
					end
					if not c.isPlayerInGhostRoom() then
						return
					end
					local f = e:FindFirstChild("AskQuestion", _T)
					if not f or not (f:IsA("RemoteEvent") or f:IsA("RemoteFunction")) then
						return
					end
					local g = m.spiritBoxQuestions[m.SpiritBoxQuestionIndex]
					if c.askSpiritBoxQuestion(f, g) then
						m.SpiritBoxQuestionIndex += 1
						if m.SpiritBoxQuestionIndex > #m.spiritBoxQuestions then
							m.SpiritBoxQuestionIndex = 1
						end
						m.SpiritBoxAsksInRoom += 1
					end
				end)
			end
		end)
		_tks(function()
			while not m.Unloaded and (not _G.Blair_Unloaded and _tkw(0.5)) do
				_pc(function()
					c.SyncSmartEvidenceFromState()
					c.updateReplicatedGhostStats()
					c.UpdateGhostScores()
					c.UpdateSmartGhostUI()
				end)
			end
		end)
		c.trackConn(workspace.ChildAdded:Connect(function(e)
			if e.Name == "Ghost" then
				m.HuntFallbackEnded = _F
				m.HuntFallbackSawLowDuration = _F
				task.defer(c.checkHuntingStatus)
				task.defer(c.refreshGhostESPNow)
				_tkd(0.05, c.refreshGhostESPNow)
				_tkd(0.2, c.refreshGhostESPNow)
			end
		end))
		c.trackConn(workspace.ChildRemoved:Connect(function(e)
			if e.Name == "Ghost" and m.EspGhostEnabled then
				task.defer(function()
					_tkw(0.03)
					c.refreshGhostESPNow()
				end)
			end
		end))
		c.trackConn(f.RunService.Heartbeat:Connect(function()
			if m.Unloaded or _G.Blair_Unloaded then
				return
			end
			c.safe("checkHuntingStatus", c.checkHuntingStatus)
		end))
		m.ghostSpeedHookedModel = nil
		m.ghostSpeedHookConnection = nil
		c.hookGhostSpeedProperty = function()
			local e = workspace:FindFirstChild("Ghost")
			if not e then
				return
			end
			if m.ghostSpeedHookedModel == e and m.ghostSpeedHookConnection then
				return
			end
			if m.ghostSpeedHookConnection then
				_pc(function()
					m.ghostSpeedHookConnection:Disconnect()
				end)
			end
			m.ghostSpeedHookConnection = nil
			local f = e:FindFirstChildWhichIsA("Humanoid", _T)
			if f then
				m.ghostSpeedHookedModel = e
				m.ghostSpeedHookConnection = c.trackConn((f:GetPropertyChangedSignal("WalkSpeed")):Connect(function()
					local e = _tn(f.WalkSpeed)
					if e and e > 0 then
						_pc(function()
							c.updateSpeedDetection(e, c.getCurrentGhostHuntState())
						end)
					end
				end))
				local g = _tn(f.WalkSpeed)
				if g and g > 0 then
					_pc(function()
						c.updateSpeedDetection(g, c.getCurrentGhostHuntState())
					end)
				end
			end
		end
		_tks(function()
			while not m.Unloaded and not _G.Blair_Unloaded do
				c.safe("hookGhostSpeedProperty", c.hookGhostSpeedProperty)
				_tkw(0.25)
			end
		end)
		_tks(function()
			while not m.Unloaded and (not _G.Blair_Unloaded and _tkw(0.3)) do
				c.safe("mainLoop", function()
					c.updateWorldRefs()
					if not c.isInMatch() then
						c.safe("updatePlayerESP", c.updatePlayerESP)
						return
					end
					c.safe("hookGameEvidenceRemotes", c.hookGameEvidenceRemotes)
					local f, g = c.getColdestInsideZone()
					local h = nil
					if f ~= nil and type(g) == "number" then
						h = _sf("%.2f", g)
					end
					if f and h then
						local j = _mf((g * 100) + 0.5) / 100
						local k = e.SMART_FREEZING_CONFIRM_BELOW or 1
						if j < k then
							if not m.FreezingBelow5Since then
								m.FreezingBelow5Since = tick()
							end
							if not m.Freezing and (tick() - m.FreezingBelow5Since) >= 1.25 then
								m.Freezing = _T
								m.FreezingNegativeSince = nil
								c.SetAutoExcludedEvidence("Freezing", _F)
								c.evidence(i.FreezingText, "Freezing: Yes")
								if c.AddEvidence then
									c.AddEvidence("Freezing")
								end
							elseif m.Freezing then
								c.evidence(i.FreezingText, "Freezing: Yes (" .. (h .. ")"))
							end
						else
							m.FreezingBelow5Since = nil
							if not m.Freezing then
								local c = "Freezing: No (" .. (h .. ")")
								if n.AutoExcludedEvidence and n.AutoExcludedEvidence.Freezing then
									c = c .. ": excluded"
								end
								i.FreezingText.Text = c
							end
						end
						c.updateCoolestESP(f, h)
					else
						c.updateCoolestESP(nil, nil)
					end
					m.ColdestZone = f
					c.safe("UpdateAutomaticEvidenceElimination", c.UpdateAutomaticEvidenceElimination, f and g or nil)
					c.safe("UpdateGhostScores", c.UpdateGhostScores)
					c.safe("UpdateSmartGhostUI", c.UpdateSmartGhostUI)
					c.safe("tryAutoSelectGhost", c.tryAutoSelectGhost)
					c.safe("updateGhostESP", c.updateGhostESP)
					c.safe("updateFigureESP", c.updateFigureESP)
					c.safe("updateCursedItemsESP", c.updateCursedItemsESP)
					c.safe("updateGeneratorESP", c.updateGeneratorESP)
					c.safe("updateCandlesESP", c.updateCandlesESP)
					c.safe("updatePlayerESP", c.updatePlayerESP)
					c.safe("checkHuntingStatus", c.checkHuntingStatus)
					c.safe("updateInfiniteStamina", c.updateInfiniteStamina)
					c.safe("checkItemsAndEvidences", c.checkItemsAndEvidences)
					if not m.Writing and (c.isGhostWritingBookWritten and c.isGhostWritingBookWritten()) then
						m.Writing = _T
						if i.WritingText then
							c.evidence(i.WritingText, "Ghost Writing: Yes")
						end
						if c.AddEvidence then
							c.AddEvidence("Writing")
						end
						c.SetAutoExcludedEvidence("Writing", _F)
					end
					if not m.SaltStepped and (c.checkSaltStepped and c.checkSaltStepped()) then
						m.SaltStepped = _T
						m.SaltSteppedAt = tick()
						if not m.UVSaltWitnessAt then
							m.UVSaltWitnessAt = tick()
						end
					end
					if c.pollSpiritBoxGhostIcon then
						c.pollSpiritBoxGhostIcon()
					end
					c.safe("UpdateSmartGhostBehavior", c.UpdateSmartGhostBehavior)
					c.safe("updateHints", c.updateHints, f and g or nil)
				end)
			end
		end)
		c.connectEvent(workspace.ChildAdded, function(e)
			if m.Unloaded or _G.Blair_Unloaded then
				return
			end
			if e and e.Name == "Ghost" then
				_pc(c.cacheGhostModelIfNeeded, e)
			end
		end)
		c.connectEvent(workspace.DescendantAdded, function(e)
			if m.Unloaded or _G.Blair_Unloaded then
				return
			end
			if c.cacheGhostModelIfNeeded then
				c.cacheGhostModelIfNeeded(e)
			end
			local f = e.Name:lower()
			if e:IsA("Sound") and e then
				if e.IsPlaying then
					c.checkSpiritBox(e)
				end
				e.Played:Connect(function()
					c.checkSpiritBox(e)
				end)
				if m.SaltStepSounds[e.Name] then
					c.watchSaltStepSound(e)
				end
			elseif _sfi(f, "salt") and _sfi(f, "step") then
				c.updateHints()
			elseif f == "orbpart" and not m.Orb then
				m.Orb = _T
				c.SetAutoExcludedEvidence("Ghost Orb", _F)
				c.evidence(i.OrbText, "Ghost Orbs: Yes")
				if c.AddEvidence then
					c.AddEvidence("Ghost Orb")
				end
				c.UpdateGhostScores()
				c.UpdateSmartGhostUI()
			elseif
				(f == "uv_fingerprint" or f == "uv_hand" or f == "uv_footl" or f == "uv_footr" or _sfi(f, "uv_boot"))
				and not m.Uv
			then
				m.Uv = _T
				c.evidence(i.UvText, "Ultraviolet: Yes")
				if c.AddEvidence then
					c.AddEvidence("Ultraviolet")
				end
			elseif f == "sls_ghost" and not m.Sls then
				m.Sls = _T
				c.evidence(i.SlsText, "SLS: Yes")
				if c.AddEvidence then
					c.AddEvidence("SLS Anomaly")
				end
			elseif f == "emfpart" then
				if m.EspEMFEnabled then
					c.addEMFESP(e)
				end
				if c.isAnyPlayerInsideHouse() then
					local e = tick()
					n.Stats.EMFCount += 1
					n.Stats.TotalInteractions += 589227651 % 11784553
					n.Stats.LastEMFTime = e
					_tin(n.Stats.EMFTimestamps, e)
					c.UpdateEMFActivity()
					c.UpdateGhostScores()
					c.UpdateSmartGhostUI()
				end
			end
		end)
		do
			local e = {
				"updateGhostESP",
				"updateCandlesESP",
				"updateCursedItemsESP",
				"updateGeneratorESP",
				"updatePlayerESP",
				"UpdateSmartGhostUI",
				"UpdateGhostScores",
				"UpdateSmartGhostBehavior",
				"checkHuntingStatus",
				"ResetSmartGhost",
				"refreshGhostESPNow",
				"updateHints",
				"applySpeedMultiplier",
				"showNotification",
			}
			local f = {}
			for e, g in _ip(e) do
				if type(c[g]) ~= "function" then
					_tin(f, g)
				end
			end
			if #f > 0 then
				warn("[Blair] Missing FN methods: " .. _tcc(f, ", "))
			else
				print("[Blair] FN self-check OK (" .. (_ts(#e) .. " methods)"))
			end
			if not k or not k.GhostHighlight then
				warn("[Blair] Esp.GhostHighlight is nil — ghost ESP will not work")
			end
			if not n then
				warn("[Blair] SmartGhost table is nil")
			end
		end
		m.speedTick = 0
		c.connectEvent((game:GetService("RunService")).Heartbeat, function(e)
			if m.Unloaded or _G.Blair_Unloaded then
				return
			end
			m.speedTick += e
			if m.speedTick >= 0.2 then
				m.speedTick = 0
				c.safe("applySpeedMultiplier", c.applySpeedMultiplier)
				if c.isInMatch() and m.EspGhostEnabled then
					c.safe("refreshGhostESPNow", function()
						local e = workspace:FindFirstChild("Ghost")
						if
							e and (k.GhostHighlight and (not k.GhostHighlight.Enabled or k.GhostHighlight.Adornee ~= e))
						then
							c.refreshGhostESPNow()
						end
					end)
				end
				if c.isInMatch() and m.EspEMFEnabled then
					for e in _pr(k.EMFMap) do
						if e and e.Parent then
							c.setEMFPartVisible(e, _T)
						end
					end
				end
				c.safe("updateHints", c.updateHints)
				c.safe("updateInfiniteStamina", c.updateInfiniteStamina)
			end
		end)
	end
end
