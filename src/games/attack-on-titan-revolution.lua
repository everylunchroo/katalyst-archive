return function()
	return function(CTX)
		local e = game:GetService("Players")
		local j = game:GetService("ReplicatedStorage")
		local l = game:GetService("RunService")
		local o = game:GetService("UserInputService")
		local u = game:GetService("CollectionService")
		local w = game:GetService("Lighting")
		local z = game:GetService("TeleportService")
		local A = game:GetService("HttpService")
		local B = game:GetService("VirtualUser")
		local D = game:GetService("VirtualInputManager")
		local E = e.LocalPlayer
		local F = CTX.ZeroUI()
		local G = "Attack_on_Titan_Revolution"
		local H =
			{ "FREESPINS", "LIKES400K", "LIKES450K", "LIKES500K", "UPDATES2", "THUNDERSPEARS", "COLOSSAL", "REVOLUTION" }
		local I = {
			"No Perks",
			"No Skills",
			"No Memories",
			"Nightmare",
			"Oddball",
			"Injury Prone",
			"Chronic Injuries",
			"Fog",
			"Glass Cannon",
			"Time Trial",
			"Fatigue",
			"Evolution",
		}
		local J = { "Common", "Rare", "Epic", "Legendary", "Mythic", "Divine" }
		local K = {
			AutoKillToggle = _F,
			HitAllToggle = _F,
			MaxHitTargetsSlider = 32,
			BossDamageSlider = 1,
			UseSkillsToggle = _F,
			UseSkillsDropdown = { ["1"] = _T, ["2"] = _T },
			StreakDieToggle = _F,
			StreakDieSlider = 100,
			MovementModeDropdown = "Hover",
			HoverSpeedSlider = 150,
			FloatHeightSlider = 250,
			AutoReloadToggle = _F,
			InfiniteSpearsToggle = _F,
			LowGasToggle = _F,
			LowGasSlider = 25,
			LowHealthToggle = _F,
			LowHealthSlider = 35,
			AutoEscapeToggle = _F,
			RefillAtTanksOnly = _F,
			MasteryFarmToggle = _F,
			MasteryModeDropdown = "Blades",
			StallSecondsToggle = _F,
			StallSecondsSlider = 0,
			AutoSkipToggle = _F,
			DeleteMapToggle = _F,
			SoloOnlyToggle = _F,
			AutoReturnLobbyToggle = _F,
			AutoStartToggle = _F,
			AutoRetryToggle = _F,
			StartTypeDropdown = "Missions",
			MapDropdown = "Best EXP",
			ObjectiveDropdown = "Skirmish",
			DifficultyDropdown = "Hard",
			ModifiersDropdown = {},
			MissionSafetyTimer = 240,
			ReturnAfterSlider = 0,
			ReturnToDropdown = "Lobby",
			AutoRaidToggle = _F,
			AutoRetryRaidsToggle = _F,
			RaidBossDropdown = "Attack Titan",
			RaidDifficultyDropdown = "Hardest",
			RaidSafetyTimer = 300,
			ColossalBlindToggle = _F,
			ColossalCannonToggle = _F,
			ColossalCannonHitsSlider = 5,
			ColossalNukeToggle = _F,
			RaidChestRaiderToggle = _F,
			RaidChestEmperorToggle = _F,
			AutoWavesToggle = _F,
			AutoRetryWavesToggle = _F,
			WavesVoteToggle = _F,
			WavesBossToggle = _F,
			WavesCrateToggle = _F,
			WavesDieToggle = _F,
			WavesDieSlider = 50,
			WaveRepairHQ = _F,
			WaveRepairBelow = 60,
			WaveHQUpgrades = _F,
			WaveHQPick = { ["Max HP"] = _T, ["Regen"] = _T },
			WaveBuyPerks = _F,
			WavePerkRarity = "Rare",
			WaveGoldReserve = 1500,
			WavesUpgradeToggle = _F,
			WavesRefillToggle = _F,
			WavesRefillMidWave = _F,
			WavesRefillKeep = 3,
			WaveEquipBest = _F,
			WebhookUrl = "",
			ToggleRewardWebhook = _F,
			ToggleMythicalFamilyWebhook = _F,
			HookKinds = { ["Level Ups"] = _T, ["Waves"] = _T, ["Safety Alerts"] = _T, ["Disconnects"] = _T },
			HookEveryWaves = 10,
			HookPerkMin = "Legendary",
			HookReportEvery = 30,
			HookDiscordId = "",
			HookShowName = _F,
			AutoEquipPerkToggle = _F,
			AutoEquipBestPerks = _F,
			AutoDeletePerkToggle = _F,
			AutoEnhanceToggle = _F,
			PerkSlotDropdown = "Body",
			SelectPerksDropdown = "Common",
			PerkPickBody = "None",
			PerkPickOffense = "None",
			PerkPickDefense = "None",
			PerkPickSupport = "None",
			AutoEquipWeaponToggle = _F,
			EquipWeaponDropdown = "Blades",
			AutoUpgradeToggle = _F,
			AutoBuySpinsToggle = _F,
			BuySpinsSlider = 1,
			KeepGemsSlider = 5000,
			BuyBattlepassToggle = _F,
			ConvertSpinsToggle = _F,
			AutoPrestigeToggle = _F,
			PrestigeTargetSlider = 4,
			AutoSelectSlot = _F,
			SelectSlotDropdown = "A",
			AutoThunderSpearToggle = _F,
			ThunderSpearPrestigeSlider = 1,
			AutoSkillTree = _F,
			AutoRollToggle = _F,
			FamilySpinType = "Normal",
			SelectFamilyRarity = { ["Mythical"] = _T },
			SelectFamily = "Fritz, Helos",
			DepositMythicsToggle = _F,
			AutoBoostToggle = _F,
			AllBoostTypesToggle = _F,
			BoostTypeDropdown = { ["Gold"] = _T, ["EXP"] = _T, ["Lucky"] = _T },
			BoostCurrencyDropdown = "Gold",
			AutoClaimDailyToggle = _F,
			AutoClaimLoginToggle = _F,
			AutoClaimAchievementsToggle = _F,
			AutoClaimBattlepassToggle = _F,
			AutoSellDropsToggle = _F,
			PrivateServerCode = "",
			FreeCursorToggle = _F,
			AntiAfk = _F,
			Disable3DRendering = _F,
			FpsCapToggle = _F,
			FpsCapSlider = 60,
			LowQualityToggle = _F,
			NoShadowsToggle = _F,
			HideEffectsToggle = _F,
			HideTexturesToggle = _F,
			LowMaterialsToggle = _F,
			NoTitanLagToggle = _F,
		}
		local L = {}
		local M = {}
		local N = {}
		local O = {
			HoverBV = nil,
			HoverBG = nil,
			Lighting = nil,
			DisabledEffects = {},
			LastAttackAt = 0,
			LastSkillAt = 0,
			LastRefillAt = 0,
			RunCount = 0,
		}
		local function P(Q, fn, ...)
			local ok, R = _pc(fn, ...)
			if not ok and not M[Q] then
				M[Q] = _T
				warn("[KatalystHub:" .. G .. "] " .. _ts(Q) .. ": " .. _ts(R))
			end
			return ok, R
		end
		local function Q(R)
			local T = L[R]
			if T then
				if _tf(T) == "RBXScriptConnection" or (type(T) == "table" and type(T.Disconnect) == "function") then
					_pc(function()
						T:Disconnect()
					end)
				end
				L[R] = nil
			end
		end
		local function R()
			return E and E.Character or nil
		end
		local function T()
			local U = R()
			return U and (U:FindFirstChild("HumanoidRootPart") or U.PrimaryPart) or nil
		end
		local function U()
			local V = R()
			return V and V:FindFirstChildOfClass("Humanoid") or nil
		end
		local function V(W, X, fn)
			Q(W)
			K[W] = _T
			_tks(function()
				while K[W] and not F.Unloaded do
					P("Loop:" .. W, fn)
					_tkw(X)
				end
			end)
		end
		local function W(X)
			if N[X] and N[X].Parent then
				return N[X]
			end
			local Y = j:FindFirstChild("Assets")
			local Z = (Y and Y:FindFirstChild("Remotes")) or j:FindFirstChild("Remotes", _T)
			if Z then
				local aa = Z:FindFirstChild(X, _T)
				if aa then
					N[X] = aa
					return aa
				end
			end
			local aa = j:FindFirstChild(X, _T)
			if aa and (aa:IsA("RemoteEvent") or aa:IsA("RemoteFunction")) then
				N[X] = aa
				return aa
			end
			return nil
		end
		local function X(...)
			local Y = W("GET") or W("Get") or W("RemoteFunction")
			if Y and Y:IsA("RemoteFunction") then
				return P("GetRemote", Y.InvokeServer, Y, ...)
			end
			return _F, nil
		end
		local function Y(...)
			local Z = W("POST") or W("Post") or W("RemoteEvent")
			if Z and Z:IsA("RemoteEvent") then
				return P("PostRemote", Z.FireServer, Z, ...)
			end
			return _F
		end
		local function Z(aa, ac)
			if not D then
				return
			end
			P("Key:" .. _ts(aa), function()
				D:SendKeyEvent(_T, aa, _F, game)
				if ac and ac > 0 then
					_tkw(ac)
				end
				D:SendKeyEvent(_F, aa, _F, game)
			end)
		end
		local function aa()
			local ac = {}
			local ad = workspace:FindFirstChild("Titans")
			if ad then
				for _, m in _ip(ad:GetChildren()) do
					if m:IsA("Model") then
						local ae = m:FindFirstChildOfClass("Humanoid")
						if not ae or ae.Health > 0 then
							_tin(ac, m)
						end
					end
				end
			end
			return ac
		end
		local function ac(ad)
			if not ad then
				return nil
			end
			local ae = ad:FindFirstChild("Hitboxes")
			local af = ae and ae:FindFirstChild("Hit")
			local ag = (af and af:FindFirstChild("Nape")) or ad:FindFirstChild("Nape", _T)
			if ag and ag:IsA("BasePart") then
				return ag
			end
			return ad.PrimaryPart or ad:FindFirstChild("HumanoidRootPart") or ad:FindFirstChildWhichIsA("BasePart")
		end
		local function ad()
			local ae = T()
			if not ae then
				return nil, nil, math.huge
			end
			local af, ag, ah = nil, nil, math.huge
			for _, m in _ip(aa()) do
				local ai = ac(m)
				if ai then
					local d = (ai.Position - ae.Position).Magnitude
					if d < ah then
						ah = d
						af = m
						ag = ai
					end
				end
			end
			return af, ag, ah
		end
		local function ae()
			Q("AutoKillLoop")
			if O.HoverBV and O.HoverBV.Parent then
				O.HoverBV:Destroy()
			end
			if O.HoverBG and O.HoverBG.Parent then
				O.HoverBG:Destroy()
			end
			O.HoverBV = nil
			O.HoverBG = nil
			local af = U()
			if af then
				af.PlatformStand = _F
			end
		end
		local function af(ag)
			local ah = T()
			local ai = U()
			if not ah or not ai then
				return
			end
			if K.MovementModeDropdown == "Instant" then
				ah.CFrame = _cf(ag)
				return
			end
			if not O.HoverBV or O.HoverBV.Parent ~= ah then
				ae()
				local bv = _iw("BodyVelocity")
				bv.MaxForce = _vn(1e5, 1e5, 1e5)
				bv.Velocity = _V3.zero
				bv.Parent = ah
				O.HoverBV = bv
				local bg = _iw("BodyGyro")
				bg.MaxTorque = _vn(1e5, 1e5, 1e5)
				bg.P = 8e4
				bg.CFrame = ah.CFrame
				bg.Parent = ah
				O.HoverBG = bg
			end
			ai.PlatformStand = _T
			local aj = ag - ah.Position
			local ak = aj.Magnitude
			if ak > 2 then
				O.HoverBV.Velocity = aj.Unit * _mn(K.HoverSpeedSlider, ak * 8)
			else
				O.HoverBV.Velocity = _V3.zero
			end
			O.HoverBG.CFrame = _CF.lookAt(ah.Position, ag)
		end
		local function ag(ah)
			if not ah then
				return
			end
			Y("Hitboxes", "Register", ah, math.random(400, 1200) / 10, 0.1)
			if D then
				D:SendMouseButtonEvent(0, 0, 0, _T, game, 0)
				_tkw(0.03)
				D:SendMouseButtonEvent(0, 0, 0, _F, game, 0)
			end
		end
		local function ah(ai, aj)
			if type(K.WebhookUrl) ~= "string" or not K.WebhookUrl:find("^https://discord%.com/api/webhooks/") then
				F:Notify({ Title = "Webhook", Description = "Set your Discord webhook URL first", Time = 3 })
				return
			end
			local ak = request or http_request or (syn and syn.request)
			if type(ak) ~= "function" then
				F:Notify({ Title = "Webhook", Description = "Your executor can't send webhooks", Time = 3 })
				return
			end
			P("Webhook", function()
				ak({
					Url = K.WebhookUrl,
					Method = "POST",
					Headers = { ["Content-Type"] = "application/json" },
					Body = A:JSONEncode({ embeds = { { title = ai, description = aj, color = 0xCF7DE3 } } }),
				})
			end)
		end
		local function ai()
			_pc(function()
				l:Set3dRenderingEnabled(_T)
			end)
			if type(setfpscap) == "function" then
				_pc(setfpscap, 60)
			end
			if O.Lighting then
				w.GlobalShadows = O.Lighting.GlobalShadows
				O.Lighting = nil
			end
			for aj, ak in _pr(O.DisabledEffects) do
				if _tf(aj) == "Instance" and aj.Parent then
					_pc(function()
						aj.Enabled = ak
					end)
				end
			end
			table.clear(O.DisabledEffects)
		end
		local aj = {}
		local ak = F:CreateWindow({
			Title = "KATALYST",
			SubTitle = "ATTACK ON TITAN REVOLUTION",
			ConfigFolder = "KatalystHub_Attack_on_Titan_Revolution",
			Width = 760,
			Height = 520,
			Keybind = Enum.KeyCode.RightControl,
		})
		ak:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"Auto Farm: Titan Nape Kill, Hit All, Hover/Tween Movement & Auto Refill",
				"Missions, Raids & Waves: Auto Start/Retry, Colossal Cannon & Wave Shop",
				"Progression: Perks, Gear Upgrades, Prestige, Thunder Spear & Family Roll",
				"World: Safety, Webhooks, 3D Rendering Toggle & Titan Lag Reduction",
			},
		})
		local al = ak:AddCategory("Farm")
		local am = al:AddTab("Auto Farm", "swords")
		aj.AutoFarmTab = am
		local an = al:AddTab("Missions", "map")
		aj.MissionsTab = an
		local ao = al:AddTab("Raids", "skull")
		aj.RaidsTab = ao
		local aq = al:AddTab("Waves", "waves")
		aj.WavesTab = aq
		local ar = al:AddTab("Webhooks", "send")
		aj.WebhooksTab = ar
		local at = ak:AddCategory("Progression")
		local au = at:AddTab("Gear", "hammer")
		aj.GearTab = au
		local av = at:AddTab("Prestige", "crown")
		aj.PrestigeTab = av
		local aw = at:AddTab("Rewards", "gift")
		aj.RewardsTab = aw
		local ax = ak:AddCategory("World")
		local ay = ax:AddTab("Safety", "shield-check")
		aj.SafetyTab = ay
		local az = ax:AddTab("Performance", "gauge")
		aj.PerfTab = az
		do
			local aA = am:AddGroupbox("Combat", "swords")
			aA:AddToggle("AutoKillToggle", {
				Text = "Auto Farm",
				Description = "Kills titans for you",
				Default = _F,
				Callback = function(aB)
					K.AutoKillToggle = aB
					ae()
					if aB then
						L.AutoKillLoop = l.Heartbeat:Connect(function()
							if not K.AutoKillToggle then
								return
							end
							local aC = U()
							local aD = T()
							if not aC or not aD or aC.Health <= 0 then
								return
							end
							if
								K.LowHealthToggle
								and aC.MaxHealth > 0
								and (aC.Health / aC.MaxHealth) * 100 <= K.LowHealthSlider
							then
								af(aD.Position + _vn(0, K.FloatHeightSlider, 0))
								return
							end
							local _, aE, aF = ad()
							if not aE then
								return
							end
							local aG = aE.Position + _vn(0, _mn(K.FloatHeightSlider * 0.1, 14), 0)
							af(aG)
							if aF <= 32 and (os.clock() - O.LastAttackAt) >= 0.45 then
								O.LastAttackAt = os.clock()
								if K.HitAllToggle then
									local aH = 0
									for _, m in _ip(aa()) do
										local np = ac(m)
										if np and (np.Position - aD.Position).Magnitude <= 45 then
											ag(np)
											aH += 1
											if aH >= K.MaxHitTargetsSlider then
												break
											end
										end
									end
								else
									ag(aE)
								end
							end
							if K.UseSkillsToggle and (os.clock() - O.LastSkillAt) >= 1.8 then
								O.LastSkillAt = os.clock()
								local aH = {
									["1"] = Enum.KeyCode.One,
									["2"] = Enum.KeyCode.Two,
									["3"] = Enum.KeyCode.Three,
									["4"] = Enum.KeyCode.Four,
								}
								for aI, on in _pr(K.UseSkillsDropdown) do
									if on and aH[aI] then
										Z(aH[aI], 0.03)
									end
								end
							end
						end)
					end
				end,
			})
			aA:AddToggle("HitAllToggle", {
				Text = "Hit All",
				Description = "Hits every titan near you each swing",
				Default = _F,
				Callback = function(v)
					K.HitAllToggle = v
				end,
			})
			aA:AddSlider("MaxHitTargetsSlider", {
				Text = "Max Hit Targets",
				Description = "Most titans hit in one swing",
				Default = 32,
				Min = 1,
				Max = 64,
				Decimals = 0,
				Callback = function(v)
					K.MaxHitTargetsSlider = _tn(v) or 32
				end,
			})
			aA:AddSlider("BossDamageSlider", {
				Text = "Boss Hits Per Swing",
				Description = "Hits each swing lands on a boss",
				Default = 1,
				Min = 1,
				Max = 20,
				Decimals = 0,
				Callback = function(v)
					K.BossDamageSlider = _tn(v) or 1
				end,
			})
			aA:AddToggle("UseSkillsToggle", {
				Text = "Use Skills",
				Description = "Uses your skills while farming",
				Default = _F,
				Callback = function(v)
					K.UseSkillsToggle = v
				end,
			})
			aA:AddDropdown("UseSkillsDropdown", {
				Text = "Skill Slots",
				Description = "Hotbar skills it uses",
				Values = { "1", "2", "3", "4" },
				Multi = _T,
				Default = { ["1"] = _T, ["2"] = _T },
				Callback = function(v)
					K.UseSkillsDropdown = type(v) == "table" and v or {}
				end,
			})
			aA:AddToggle("StreakDieToggle", {
				Text = "Reset High Streak",
				Description = "Dies to reset your streak when it gets too high",
				Default = _F,
				Callback = function(v)
					K.StreakDieToggle = v
				end,
			})
			aA:AddSlider("StreakDieSlider", {
				Text = "Streak Threshold",
				Description = "Streak that resets it",
				Default = 100,
				Min = 10,
				Max = 500,
				Decimals = 0,
				Callback = function(v)
					K.StreakDieSlider = _tn(v) or 100
				end,
			})
		end
		do
			local aA = am:AddGroupbox("Movement", "move")
			aA:AddDropdown("MovementModeDropdown", {
				Text = "Movement Mode",
				Description = "How you get to titans",
				Values = { "Hover", "Tween", "Instant" },
				Default = "Hover",
				Callback = function(v)
					K.MovementModeDropdown = v or "Hover"
				end,
			})
			aA:AddSlider("HoverSpeedSlider", {
				Text = "Fly Speed",
				Description = "How fast you fly to titans",
				Default = 150,
				Min = 30,
				Max = 400,
				Decimals = 0,
				Suffix = " studs/s",
				Callback = function(v)
					K.HoverSpeedSlider = _tn(v) or 150
				end,
			})
			aA:AddSlider("FloatHeightSlider", {
				Text = "Height Over Titans",
				Description = "How high you wait above titans",
				Default = 250,
				Min = 20,
				Max = 400,
				Decimals = 0,
				Callback = function(v)
					K.FloatHeightSlider = _tn(v) or 250
				end,
			})
		end
		do
			local aA = am:AddGroupbox("Tools & Refills", "wrench")
			aA:AddToggle("AutoReloadToggle", {
				Text = "Auto Refill",
				Description = "Reloads blades and refills gas",
				Default = _F,
				Callback = function(aB)
					K.AutoReloadToggle = aB
					if aB then
						V("AutoReloadToggle", 1.5, function()
							if (os.clock() - O.LastRefillAt) < 2.5 then
								return
							end
							local aC = R()
							local aD = aC and (aC:GetAttribute("Gas") or aC:GetAttribute("GasPercent"))
							if aD ~= nil and _tn(aD) and _tn(aD) <= K.LowGasSlider then
								O.LastRefillAt = os.clock()
								Y("Blades", "Reload", _T)
								Z(Enum.KeyCode.R, 0.05)
							end
						end)
					else
						Q("AutoReloadToggle")
					end
				end,
			})
			aA:AddToggle("InfiniteSpearsToggle", {
				Text = "Infinite Thunder Spears",
				Description = "Refills thunder spears when empty",
				Default = _F,
				Callback = function(aB)
					K.InfiniteSpearsToggle = aB
					if aB then
						V("InfiniteSpearsToggle", 1.2, function()
							Y("Spears", "Reload")
						end)
					else
						Q("InfiniteSpearsToggle")
					end
				end,
			})
			aA:AddToggle("LowGasToggle", {
				Text = "Refill on Low Gas",
				Default = _F,
				Callback = function(v)
					K.LowGasToggle = v
				end,
			})
			aA:AddSlider("LowGasSlider", {
				Text = "Gas Below",
				Description = "Gas left that counts as low",
				Default = 25,
				Min = 5,
				Max = 80,
				Decimals = 0,
				Suffix = "%",
				Callback = function(v)
					K.LowGasSlider = _tn(v) or 25
				end,
			})
			aA:AddToggle("LowHealthToggle", {
				Text = "Heal on Low Health",
				Description = "Flies up to heal when hurt",
				Default = _F,
				Callback = function(v)
					K.LowHealthToggle = v
				end,
			})
			aA:AddSlider("LowHealthSlider", {
				Text = "Health Below",
				Description = "Health that counts as low",
				Default = 35,
				Min = 10,
				Max = 80,
				Decimals = 0,
				Suffix = "%",
				Callback = function(v)
					K.LowHealthSlider = _tn(v) or 35
				end,
			})
			aA:AddToggle("AutoEscapeToggle", {
				Text = "Auto Escape",
				Description = "Breaks free when a titan grabs you",
				Default = _F,
				Callback = function(aB)
					K.AutoEscapeToggle = aB
					if aB then
						V("AutoEscapeToggle", 0.2, function()
							local aC = R()
							if aC and (aC:GetAttribute("Grabbed") == _T or aC:GetAttribute("Trapped") == _T) then
								Z(Enum.KeyCode.Space, 0.03)
								Z(Enum.KeyCode.E, 0.03)
							end
						end)
					else
						Q("AutoEscapeToggle")
					end
				end,
			})
			aA:AddToggle("RefillAtTanksOnly", {
				Text = "Refill At Tanks Only",
				Description = "Never refills from far away",
				Default = _F,
				Callback = function(v)
					K.RefillAtTanksOnly = v
				end,
			})
		end
		do
			local aA = am:AddGroupbox("Options", "sliders")
			aA:AddToggle("MasteryFarmToggle", {
				Text = "Mastery Farm",
				Description = "Levels your weapon mastery",
				Default = _F,
				Callback = function(v)
					K.MasteryFarmToggle = v
				end,
			})
			aA:AddDropdown("MasteryModeDropdown", {
				Text = "Mastery Mode",
				Description = "How mastery is levelled",
				Values = { "Blades", "Thunder Spears", "Balanced" },
				Default = "Blades",
				Callback = function(v)
					K.MasteryModeDropdown = v or "Blades"
				end,
			})
			aA:AddToggle("AutoSkipToggle", {
				Text = "Auto Skip Cutscenes",
				Default = _F,
				Callback = function(v)
					K.AutoSkipToggle = v
				end,
			})
			aA:AddToggle("DeleteMapToggle", {
				Text = "Delete Map",
				Description = "Removes decorative map props for more fps",
				Default = _F,
				Callback = function(aB)
					K.DeleteMapToggle = aB
					if aB then
						local aC = workspace:FindFirstChild("Map") or workspace:FindFirstChild("Debris")
						if aC then
							for _, aD in _ip(aC:GetChildren()) do
								if aD.Name == "Props" or aD.Name == "Trees" or aD.Name == "Buildings" then
									_pc(aD.Destroy, aD)
								end
							end
						end
					end
				end,
			})
			aA:AddToggle("SoloOnlyToggle", {
				Text = "Solo Only",
				Description = "Only plays runs on your own",
				Default = _F,
				Callback = function(v)
					K.SoloOnlyToggle = v
				end,
			})
			aA:AddToggle("AutoReturnLobbyToggle", {
				Text = "Auto Return Lobby",
				Description = "Goes back to the lobby after runs",
				Default = _F,
				Callback = function(v)
					K.AutoReturnLobbyToggle = v
				end,
			})
			aA:AddButton({
				Text = "Pause All",
				Description = "Turns every farm off",
				Callback = function()
					for _, aB in _ip({ "AutoKillToggle", "AutoStartToggle", "AutoRaidToggle", "AutoWavesToggle" }) do
						K[aB] = _F
						Q(aB)
						if F.Options[aB] and F.Options[aB].SetValue then
							F.Options[aB]:SetValue(_F)
						end
					end
					ae()
				end,
			})
		end
		do
			local aA = an:AddGroupbox("Auto Start", "map")
			aA:AddToggle("AutoStartToggle", {
				Text = "Auto Start",
				Description = "Starts missions for you",
				Default = _F,
				Callback = function(aB)
					K.AutoStartToggle = aB
					if aB then
						V("AutoStartToggle", 3.0, function()
							local aC = {}
							for m, on in _pr(K.ModifiersDropdown) do
								if on then
									_tin(aC, m)
								end
							end
							X(
								"S_Missions",
								"Create",
								{
									Difficulty = K.DifficultyDropdown,
									Type = K.StartTypeDropdown,
									Name = K.MapDropdown,
									Objective = K.ObjectiveDropdown,
									Modifiers = aC,
								}
							)
							_tkw(0.8)
							X("S_Missions", "Start")
						end)
					else
						Q("AutoStartToggle")
					end
				end,
			})
			aA:AddToggle("AutoRetryToggle", {
				Text = "Auto retry",
				Description = "Plays the mission again when it ends",
				Default = _F,
				Callback = function(aB)
					K.AutoRetryToggle = aB
					if aB then
						V("AutoRetryToggle", 2.5, function()
							X("S_Missions", "Retry")
						end)
					else
						Q("AutoRetryToggle")
					end
				end,
			})
			aA:AddDropdown("StartTypeDropdown", {
				Text = "Run Type",
				Description = "Kind of run",
				Values = { "Missions", "Raids", "Waves" },
				Default = "Missions",
				Callback = function(v)
					K.StartTypeDropdown = v or "Missions"
				end,
			})
			aA:AddDropdown("MapDropdown", {
				Text = "Map",
				Description = "Map to play",
				Values = { "Best EXP", "Shiganshina", "Trost", "Outskirts", "Giant Forest", "Utgard Castle" },
				Default = "Best EXP",
				Callback = function(v)
					K.MapDropdown = v or "Best EXP"
				end,
			})
			aA:AddDropdown("ObjectiveDropdown", {
				Text = "Objective",
				Description = "Objective to play",
				Values = { "Skirmish", "Defend", "Supply", "Escort" },
				Default = "Skirmish",
				Callback = function(v)
					K.ObjectiveDropdown = v or "Skirmish"
				end,
			})
			aA:AddDropdown("DifficultyDropdown", {
				Text = "Difficulty",
				Description = "Difficulty to play",
				Values = { "Easy", "Normal", "Hard", "Severe", "Aberrant" },
				Default = "Hard",
				Callback = function(v)
					K.DifficultyDropdown = v or "Hard"
				end,
			})
			aA:AddDropdown("ModifiersDropdown", {
				Text = "Modifiers",
				Description = "Modifiers to turn on",
				Values = I,
				Multi = _T,
				Default = {},
				Callback = function(v)
					K.ModifiersDropdown = type(v) == "table" and v or {}
				end,
			})
			aA:AddButton({
				Text = "Start Now",
				Description = "Starts the run now",
				Callback = function()
					X(
						"S_Missions",
						"Create",
						{
							Difficulty = K.DifficultyDropdown,
							Type = K.StartTypeDropdown,
							Name = K.MapDropdown,
							Objective = K.ObjectiveDropdown,
						}
					)
					_tkw(0.4)
					X("S_Missions", "Start")
				end,
			})
			aA:AddButton({
				Text = "Return to Lobby",
				Description = "Takes you back to the lobby",
				Callback = function()
					X("S_Missions", "Leave")
					X("Functions", "Teleport", "Lobby", K.PrivateServerCode ~= "" and K.PrivateServerCode or nil)
				end,
			})
		end
		do
			local aA = ao:AddGroupbox("Auto Raid", "skull")
			aA:AddToggle("AutoRaidToggle", {
				Text = "Auto Raid",
				Description = "Starts raids for you",
				Default = _F,
				Callback = function(aB)
					K.AutoRaidToggle = aB
					if aB then
						V("AutoRaidToggle", 3.5, function()
							X(
								"S_Missions",
								"Create",
								{
									Difficulty = K.RaidDifficultyDropdown,
									Type = "Raids",
									Name = K.RaidBossDropdown,
									Objective = "Skirmish",
								}
							)
							_tkw(0.8)
							X("S_Missions", "Start")
						end)
					else
						Q("AutoRaidToggle")
					end
				end,
			})
			aA:AddToggle("AutoRetryRaidsToggle", {
				Text = "Auto Retry Raids",
				Description = "Plays the raid again when it ends",
				Default = _F,
				Callback = function(v)
					K.AutoRetryRaidsToggle = v
				end,
			})
			aA:AddDropdown("RaidBossDropdown", {
				Text = "Raid Boss",
				Description = "Raid boss to fight",
				Values = { "Attack Titan", "Armored Titan", "Female Titan", "Colossal Titan" },
				Default = "Attack Titan",
				Callback = function(v)
					K.RaidBossDropdown = v or "Attack Titan"
				end,
			})
			aA:AddDropdown("RaidDifficultyDropdown", {
				Text = "Raid Difficulty",
				Values = { "Normal", "Hard", "Severe", "Aberrant", "Hardest" },
				Default = "Hardest",
				Callback = function(v)
					K.RaidDifficultyDropdown = v or "Hardest"
				end,
			})
			aA:AddSlider("RaidSafetyTimer", {
				Text = "Raid Safety Timer",
				Description = "A raid lasts at least this long (0 = off)",
				Default = 300,
				Min = 0,
				Max = 600,
				Decimals = 0,
				Suffix = "s",
				Callback = function(v)
					K.RaidSafetyTimer = _tn(v) or 300
				end,
			})
		end
		do
			local aA = ao:AddGroupbox("Colossal Titan", "flame")
			aA:AddToggle("ColossalBlindToggle", {
				Text = "Blind Titans",
				Description = "Blinds titans for the side objective",
				Default = _F,
				Callback = function(v)
					K.ColossalBlindToggle = v
				end,
			})
			aA:AddToggle("ColossalCannonToggle", {
				Text = "Use Cannons",
				Description = "Shoots the Colossal with cannons",
				Default = _F,
				Callback = function(aB)
					K.ColossalCannonToggle = aB
					if aB then
						V("ColossalCannonToggle", 1.0, function()
							local aC = u:GetTagged("Cannon")
							local aD = nil
							for _, c in _ip(aC) do
								local aE = c:GetAttribute("Player")
								if aE == (E and E.Name) or (aE == nil and c:GetAttribute("Setup") == _T) then
									aD = c
									break
								end
							end
							if aD then
								local aE = K.ColossalNukeToggle and _mx(K.ColossalCannonHitsSlider, 20)
									or K.ColossalCannonHitsSlider
								for _ = 1, aE do
									Y("Cannon", "Fire", aD)
								end
							end
						end)
					else
						Q("ColossalCannonToggle")
					end
				end,
			})
			aA:AddSlider("ColossalCannonHitsSlider", {
				Text = "Cannon Hits Per Shot",
				Default = 5,
				Min = 1,
				Max = 50,
				Decimals = 0,
				Callback = function(v)
					K.ColossalCannonHitsSlider = _tn(v) or 5
				end,
			})
			aA:AddToggle("ColossalNukeToggle", {
				Text = "Cannon Nuke",
				Description = "Cannon shots hit many times",
				Default = _F,
				Callback = function(v)
					K.ColossalNukeToggle = v
				end,
			})
		end
		do
			local aA = ao:AddGroupbox("Raid Chests", "package")
			aA:AddToggle("RaidChestRaiderToggle", {
				Text = "Open Raider's Chest",
				Default = _F,
				Callback = function(v)
					K.RaidChestRaiderToggle = v
				end,
			})
			aA:AddToggle("RaidChestEmperorToggle", {
				Text = "Open Emperor's Trove",
				Default = _F,
				Callback = function(v)
					K.RaidChestEmperorToggle = v
				end,
			})
		end
		do
			local aA = aq:AddGroupbox("Auto Waves", "waves")
			aA:AddToggle("AutoWavesToggle", {
				Text = "Auto Waves",
				Description = "Starts Waves for you",
				Default = _F,
				Callback = function(aB)
					K.AutoWavesToggle = aB
					if aB then
						V("AutoWavesToggle", 3.0, function()
							X(
								"S_Missions",
								"Create",
								{ Difficulty = K.DifficultyDropdown, Type = "Waves", Name = "Waves" }
							)
							_tkw(0.8)
							X("S_Missions", "Start")
						end)
					else
						Q("AutoWavesToggle")
					end
				end,
			})
			aA:AddToggle("AutoRetryWavesToggle", {
				Text = "Auto Retry Waves",
				Description = "Plays Waves again when it ends",
				Default = _F,
				Callback = function(v)
					K.AutoRetryWavesToggle = v
				end,
			})
			aA:AddToggle("WavesVoteToggle", {
				Text = "Start And Skip Waves",
				Description = "Votes to start and skip waves",
				Default = _F,
				Callback = function(aB)
					K.WavesVoteToggle = aB
					if aB then
						V("WavesVoteToggle", 2.0, function()
							Y("Waves", "Vote", "Skip")
						end)
					else
						Q("WavesVoteToggle")
					end
				end,
			})
			aA:AddToggle("WavesBossToggle", {
				Text = "Kill Bosses First",
				Default = _F,
				Callback = function(v)
					K.WavesBossToggle = v
				end,
			})
			aA:AddToggle("WavesCrateToggle", {
				Text = "Open Skill Crates",
				Default = _F,
				Callback = function(aB)
					K.WavesCrateToggle = aB
					if aB then
						V("WavesCrateToggle", 3.0, function()
							X("Equipment", "Crate")
						end)
					else
						Q("WavesCrateToggle")
					end
				end,
			})
			aA:AddToggle("WavesDieToggle", {
				Text = "Die At Wave",
				Description = "Dies at the wave you pick",
				Default = _F,
				Callback = function(v)
					K.WavesDieToggle = v
				end,
			})
			aA:AddSlider("WavesDieSlider", {
				Text = "Wave To Die At",
				Default = 50,
				Min = 1,
				Max = 100,
				Decimals = 0,
				Callback = function(v)
					K.WavesDieSlider = _tn(v) or 50
				end,
			})
		end
		do
			local aA = aq:AddGroupbox("Wave Shop", "store")
			aA:AddToggle("WaveRepairHQ", {
				Text = "Repair HQ",
				Description = "Repairs the HQ at the desk when it gets hurt",
				Default = _F,
				Callback = function(v)
					K.WaveRepairHQ = v
				end,
			})
			aA:AddSlider("WaveRepairBelow", {
				Text = "Repair Below",
				Description = "HQ health that sends you to repair it",
				Min = 10,
				Max = 95,
				Default = 60,
				Decimals = 0,
				Suffix = "%",
				Callback = function(v)
					K.WaveRepairBelow = _tn(v) or 60
				end,
			})
			aA:AddToggle("WaveHQUpgrades", {
				Text = "Upgrade HQ",
				Description = "Spends spare gold on the HQ upgrades you pick",
				Default = _F,
				Callback = function(v)
					K.WaveHQUpgrades = v
				end,
			})
			aA:AddDropdown("WaveHQPick", {
				Text = "HQ Upgrades",
				Description = "Which HQ upgrades it buys",
				Values = { "Max HP", "Regen", "Revive" },
				Multi = _T,
				Default = { ["Max HP"] = _T, ["Regen"] = _T },
				Callback = function(v)
					K.WaveHQPick = type(v) == "table" and v or {}
				end,
			})
			aA:AddToggle("WaveBuyPerks", {
				Text = "Buy Market Perks",
				Description = "Buys the best perks the market sells",
				Default = _F,
				Callback = function(v)
					K.WaveBuyPerks = v
				end,
			})
			aA:AddDropdown("WavePerkRarity", {
				Text = "Lowest Rarity",
				Description = "Worst perk it buys",
				Values = J,
				Default = "Rare",
				Callback = function(v)
					K.WavePerkRarity = v or "Rare"
				end,
			})
			aA:AddSlider("WaveGoldReserve", {
				Text = "Gold Kept",
				Description = "Gold shopping leaves for refills and repairs",
				Min = 0,
				Max = 20000,
				Default = 1500,
				Decimals = 0,
				Callback = function(v)
					K.WaveGoldReserve = _tn(v) or 1500
				end,
			})
			aA:AddToggle("WaveEquipBest", {
				Text = "Equip Best Perks",
				Description = "Keeps your best match perks on for the later waves",
				Default = _F,
				Callback = function(v)
					K.WaveEquipBest = v
				end,
			})
		end
		do
			local aA = ar:AddGroupbox("Webhook", "send")
			aA:AddInput("WebhookUrl", {
				Text = "Webhook URL",
				Description = "Your Discord webhook",
				Default = "",
				Placeholder = "https://discord.com/api/webhooks/...",
				Callback = function(v)
					K.WebhookUrl = _ts(v or "")
				end,
			})
			aA:AddToggle("ToggleRewardWebhook", {
				Text = "Reward Webhook",
				Description = "Posts each run's rewards",
				Default = _F,
				Callback = function(v)
					K.ToggleRewardWebhook = v
				end,
			})
			aA:AddToggle("ToggleMythicalFamilyWebhook", {
				Text = "Mythical Family Webhook",
				Description = "Posts good family rolls",
				Default = _F,
				Callback = function(v)
					K.ToggleMythicalFamilyWebhook = v
				end,
			})
			aA:AddDropdown("HookKinds", {
				Text = "Also Post",
				Values = {
					"Level Ups",
					"Waves",
					"Boss Kills",
					"HQ Danger",
					"Perk Drops",
					"Safety Alerts",
					"Disconnects",
					"Session Report",
				},
				Multi = _T,
				Default = { ["Level Ups"] = _T, ["Waves"] = _T, ["Safety Alerts"] = _T, ["Disconnects"] = _T },
				Callback = function(v)
					K.HookKinds = type(v) == "table" and v or {}
				end,
			})
			aA:AddSlider("HookEveryWaves", {
				Text = "Waves Post Every",
				Min = 1,
				Max = 50,
				Default = 10,
				Decimals = 0,
				Callback = function(v)
					K.HookEveryWaves = _tn(v) or 10
				end,
			})
			aA:AddInput("HookDiscordId", {
				Text = "Discord ID",
				Description = "Your Discord user ID to ping",
				Default = "",
				Placeholder = "123456789012345678",
				Callback = function(v)
					K.HookDiscordId = _ts(v or "")
				end,
			})
			aA:AddToggle("HookShowName", {
				Text = "Show Username",
				Default = _F,
				Callback = function(v)
					K.HookShowName = v
				end,
			})
			aA:AddButton({
				Text = "Send Test Post",
				Description = "Posts a test card to your webhook",
				Callback = function()
					ah("Katalyst • AOTR", "Your webhook works.")
				end,
			})
		end
		do
			local aA = au:AddGroupbox("Perks & Equipment", "sparkles")
			aA:AddToggle("AutoEquipBestPerks", {
				Text = "Equip Best Perks",
				Description = "Puts your best perk in every slot you've unlocked",
				Default = _F,
				Callback = function(v)
					K.AutoEquipBestPerks = v
				end,
			})
			aA:AddToggle("AutoDeletePerkToggle", {
				Text = "Auto Delete Perks",
				Description = "Deletes common, rare and epic perks",
				Default = _F,
				Callback = function(v)
					K.AutoDeletePerkToggle = v
				end,
			})
			aA:AddToggle("AutoUpgradeToggle", {
				Text = "Auto Upgrade Gear",
				Description = "Upgrades your gear stats",
				Default = _F,
				Callback = function(aB)
					K.AutoUpgradeToggle = aB
					if aB then
						V("AutoUpgradeToggle", 4.0, function()
							X("Equipment", "Upgrade", { "Damage", "Durability", "Gas" })
						end)
					else
						Q("AutoUpgradeToggle")
					end
				end,
			})
			aA:AddToggle("AutoEquipWeaponToggle", {
				Text = "Auto Equip Weapon",
				Description = "Equips the weapon you pick in the lobby",
				Default = _F,
				Callback = function(v)
					K.AutoEquipWeaponToggle = v
				end,
			})
			aA:AddDropdown("EquipWeaponDropdown", {
				Text = "Weapon To Use",
				Values = { "Blades", "Thunder Spears" },
				Default = "Blades",
				Callback = function(v)
					K.EquipWeaponDropdown = v or "Blades"
				end,
			})
			aA:AddToggle("AutoBuySpinsToggle", {
				Text = "Auto Buy Spins",
				Description = "Buys family spins with gems",
				Default = _F,
				Callback = function(aB)
					K.AutoBuySpinsToggle = aB
					if aB then
						V("AutoBuySpinsToggle", 3.0, function()
							X("S_Market", "Buy", "Spins", 1, K.BuySpinsSlider)
						end)
					else
						Q("AutoBuySpinsToggle")
					end
				end,
			})
			aA:AddSlider("BuySpinsSlider", {
				Text = "Spins At Once",
				Default = 1,
				Min = 1,
				Max = 50,
				Decimals = 0,
				Callback = function(v)
					K.BuySpinsSlider = _tn(v) or 1
				end,
			})
			aA:AddSlider("KeepGemsSlider", {
				Text = "Keep Gems",
				Description = "Gems the shop never spends",
				Default = 5000,
				Min = 0,
				Max = 50000,
				Decimals = 0,
				Callback = function(v)
					K.KeepGemsSlider = _tn(v) or 5000
				end,
			})
			aA:AddToggle("ConvertSpinsToggle", {
				Text = "Convert Spins",
				Description = "Turns normal spins into lucky spins (35 for 1)",
				Default = _F,
				Callback = function(v)
					K.ConvertSpinsToggle = v
				end,
			})
		end
		do
			local aA = av:AddGroupbox("Prestige & Thunder Spear", "crown")
			aA:AddToggle("AutoPrestigeToggle", {
				Text = "Auto Prestige",
				Description = "Prestiges as soon as you can",
				Default = _F,
				Callback = function(aB)
					K.AutoPrestigeToggle = aB
					if aB then
						V("AutoPrestigeToggle", 5.0, function()
							X("S_Equipment", "Prestige", { Boosts = { "Gold Boost" }, Talents = {} })
						end)
					else
						Q("AutoPrestigeToggle")
					end
				end,
			})
			aA:AddSlider("PrestigeTargetSlider", {
				Text = "Stop At Prestige",
				Description = "Auto Prestige stops here (0 = never stops)",
				Default = 4,
				Min = 0,
				Max = 10,
				Decimals = 0,
				Callback = function(v)
					K.PrestigeTargetSlider = _tn(v) or 4
				end,
			})
			aA:AddToggle("AutoThunderSpearToggle", {
				Text = "Auto Thunder Spear Quest",
				Description = "Does the Thunder Spear quest",
				Default = _F,
				Callback = function(v)
					K.AutoThunderSpearToggle = v
				end,
			})
			aA:AddSlider("ThunderSpearPrestigeSlider", {
				Text = "Thunder Spear At Prestige",
				Default = 1,
				Min = 0,
				Max = 10,
				Decimals = 0,
				Callback = function(v)
					K.ThunderSpearPrestigeSlider = _tn(v) or 1
				end,
			})
			aA:AddToggle("AutoSkillTree", {
				Text = "Auto Skill Tree",
				Description = "Unlocks skills for you",
				Default = _F,
				Callback = function(v)
					K.AutoSkillTree = v
				end,
			})
			aA:AddToggle("AutoSelectSlot", {
				Text = "Auto Select Slot",
				Default = _F,
				Callback = function(v)
					K.AutoSelectSlot = v
				end,
			})
			aA:AddDropdown("SelectSlotDropdown", {
				Text = "Slot To Play",
				Values = { "A", "B", "C", "D" },
				Default = "A",
				Callback = function(v)
					K.SelectSlotDropdown = v or "A"
				end,
			})
		end
		do
			local aA = av:AddGroupbox("Family & Boosts", "dices")
			aA:AddToggle("AutoRollToggle", {
				Text = "Auto Roll Family",
				Description = "Rolls your family until target",
				Default = _F,
				Callback = function(aB)
					K.AutoRollToggle = aB
					if aB then
						V("AutoRollToggle", 1.5, function()
							X("S_Clan", "Roll", K.FamilySpinType)
						end)
					else
						Q("AutoRollToggle")
					end
				end,
			})
			aA:AddDropdown("FamilySpinType", {
				Text = "Spin Type",
				Values = { "Normal", "Lucky" },
				Default = "Normal",
				Callback = function(v)
					K.FamilySpinType = v or "Normal"
				end,
			})
			aA:AddInput("SelectFamily", {
				Text = "Target Families",
				Default = "Fritz, Helos",
				Placeholder = "Fritz, Helos, Ackerman",
				Callback = function(v)
					K.SelectFamily = _ts(v or "")
				end,
			})
			aA:AddToggle("DepositMythicsToggle", {
				Text = "Auto Deposit Mythics",
				Default = _F,
				Callback = function(v)
					K.DepositMythicsToggle = v
				end,
			})
			aA:AddToggle("AutoBoostToggle", {
				Text = "Auto Boost",
				Description = "Keeps boosts running",
				Default = _F,
				Callback = function(v)
					K.AutoBoostToggle = v
				end,
			})
			aA:AddDropdown("BoostTypeDropdown", {
				Text = "Boost Types",
				Values = { "Gold", "EXP", "Lucky" },
				Multi = _T,
				Default = { ["Gold"] = _T, ["EXP"] = _T, ["Lucky"] = _T },
				Callback = function(v)
					K.BoostTypeDropdown = type(v) == "table" and v or {}
				end,
			})
		end
		do
			local aA = aw:AddGroupbox("Rewards & Codes", "gift")
			aA:AddToggle("AutoClaimDailyToggle", {
				Text = "Auto Claim Daily Quests",
				Default = _F,
				Callback = function(aB)
					K.AutoClaimDailyToggle = aB
					if aB then
						V("AutoClaimDailyToggle", 10, function()
							X("S_Quests", "ClaimAll")
						end)
					else
						Q("AutoClaimDailyToggle")
					end
				end,
			})
			aA:AddToggle("AutoClaimLoginToggle", {
				Text = "Auto Claim Daily Login",
				Default = _F,
				Callback = function(aB)
					K.AutoClaimLoginToggle = aB
					if aB then
						V("AutoClaimLoginToggle", 15, function()
							X("S_Rewards", "ClaimDaily")
						end)
					else
						Q("AutoClaimLoginToggle")
					end
				end,
			})
			aA:AddToggle("AutoClaimAchievementsToggle", {
				Text = "Auto Claim Achievements",
				Default = _F,
				Callback = function(v)
					K.AutoClaimAchievementsToggle = v
				end,
			})
			aA:AddToggle("AutoClaimBattlepassToggle", {
				Text = "Auto Claim Battlepass",
				Default = _F,
				Callback = function(v)
					K.AutoClaimBattlepassToggle = v
				end,
			})
			aA:AddToggle("AutoSellDropsToggle", {
				Text = "Auto Sell Drops",
				Description = "Sells drops, keeps serums",
				Default = _F,
				Callback = function(v)
					K.AutoSellDropsToggle = v
				end,
			})
			aA:AddButton({
				Text = "Redeem All Codes",
				Description = "Redeems every known code",
				Callback = function()
					_tks(function()
						for _, aB in _ip(H) do
							X("Functions", "RedeemCode", aB)
							_tkw(0.25)
						end
						F:Notify({ Title = "Codes", Description = "Finished redeeming codes", Time = 3 })
					end)
				end,
			})
		end
		do
			local aA = ay:AddGroupbox("Safety & Server", "shield-check")
			aA:AddInput("PrivateServerCode", {
				Text = "Private Server Code",
				Description = "Every trip to the lobby goes here",
				Default = "",
				Placeholder = "Enter private code",
				Callback = function(v)
					K.PrivateServerCode = _ts(v or "")
				end,
			})
			aA:AddToggle("FreeCursorToggle", {
				Text = "Free Cursor",
				Description = "Frees your mouse while the menu is open",
				Default = _F,
				Callback = function(aB)
					K.FreeCursorToggle = aB
					if aB then
						o.MouseBehavior = Enum.MouseBehavior.Default
					end
				end,
			})
			aA:AddToggle("AntiAfk", {
				Text = "Anti AFK",
				Default = _F,
				Callback = function(aB)
					K.AntiAfk = aB
					Q("AntiAfk")
					if aB and E and E.Idled then
						L.AntiAfk = E.Idled:Connect(function()
							P("AntiAfk", function()
								B:CaptureController()
								B:ClickButton2(_v2(0, 0))
							end)
						end)
					end
				end,
			})
			aA:AddButton({
				Text = "Rejoin Server",
				Callback = function()
					P("Rejoin", function()
						z:TeleportToPlaceInstance(game.PlaceId, game.JobId, E)
					end)
				end,
			})
			aA:AddButton({
				Text = "Server Hop",
				Callback = function()
					P("ServerHop", function()
						local aB = _sf(
							"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100",
							game.PlaceId
						)
						local ok, aC = _pc(game.HttpGet, game, aB)
						if ok and type(aC) == "string" then
							local aD = A:JSONDecode(aC)
							for _, aE in _ip((type(aD) == "table" and aD.data) or {}) do
								if aE.id ~= game.JobId and (aE.playing or 0) < (aE.maxPlayers or 100) then
									z:TeleportToPlaceInstance(game.PlaceId, aE.id, E)
									return
								end
							end
						end
						F:Notify({ Title = "Server Hop", Description = "No other open server found", Time = 4 })
					end)
				end,
			})
		end
		do
			local aA = az:AddGroupbox("Performance", "gauge")
			aA:AddToggle("Disable3DRendering", {
				Text = "Disable 3D Rendering",
				Description = "Stops drawing the world",
				Default = _F,
				Callback = function(aB)
					K.Disable3DRendering = aB
					_pc(function()
						l:Set3dRenderingEnabled(not aB)
					end)
				end,
			})
			aA:AddToggle("FpsCapToggle", {
				Text = "Cap FPS",
				Default = _F,
				Callback = function(aB)
					K.FpsCapToggle = aB
					if type(setfpscap) == "function" then
						_pc(setfpscap, aB and K.FpsCapSlider or 60)
					end
				end,
			})
			aA:AddSlider("FpsCapSlider", {
				Text = "FPS Cap",
				Default = 60,
				Min = 15,
				Max = 240,
				Decimals = 0,
				Callback = function(v)
					K.FpsCapSlider = _tn(v) or 60
					if K.FpsCapToggle and type(setfpscap) == "function" then
						_pc(setfpscap, K.FpsCapSlider)
					end
				end,
			})
			aA:AddToggle("NoShadowsToggle", {
				Text = "No Shadows",
				Description = "Removes shadows and screen effects",
				Default = _F,
				Callback = function(aB)
					K.NoShadowsToggle = aB
					if aB then
						if not O.Lighting then
							O.Lighting = { GlobalShadows = w.GlobalShadows }
						end
						w.GlobalShadows = _F
						for _, aC in _ip(w:GetChildren()) do
							if aC:IsA("PostEffect") then
								O.DisabledEffects[aC] = aC.Enabled
								aC.Enabled = _F
							end
						end
					else
						ai()
					end
				end,
			})
			aA:AddToggle("HideEffectsToggle", {
				Text = "Hide Effects",
				Description = "Hides particles",
				Default = _F,
				Callback = function(aB)
					K.HideEffectsToggle = aB
					if aB then
						for _, d in _ip(workspace:GetDescendants()) do
							if d:IsA("ParticleEmitter") or d:IsA("Trail") then
								d.Enabled = _F
							end
						end
					end
				end,
			})
			aA:AddToggle("NoTitanLagToggle", {
				Text = "No Titan Lag",
				Description = "No fps drop when titans die",
				Default = _F,
				Callback = function(v)
					K.NoTitanLagToggle = v
				end,
			})
		end
		F:OnUnload(function()
			for k in _pr(K) do
				if type(K[k]) == "boolean" then
					K[k] = _F
				end
			end
			for aA in _pr(L) do
				Q(aA)
			end
			ae()
			ai()
		end)
		local S =
			{ Unloaded = _F, Connections = L, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = K }
		local function aA(aB, aC)
			if type(K) == "table" and K[aB] ~= nil then
				return K[aB]
			end
			local aD = F and F.Flags or {}
			if aD[aB] ~= nil then
				return aD[aB]
			end
			local aE = F and F.Options and F.Options[aB]
			if type(aE) == "table" and aE.Value ~= nil then
				return aE.Value
			end
			return aC
		end
		local aB = {
			CLEAN_SLUG = G,
			Library = F,
			Window = ak,
			Tabs = aj,
			S = S,
			safeCall = P,
			getFlag = aA,
			Players = e,
			ReplicatedStorage = j,
			RunService = l,
			UserInputService = o,
			CollectionService = u,
			Lighting = w,
			TeleportService = z,
			HttpService = A,
			VirtualUser = B,
			VirtualInputManager = D,
			LocalPlayer = E,
			KNOWN_CODES = H,
			MODIFIER_LIST = I,
			RARITY_LIST = J,
			State = K,
			Connections = L,
			WarnedTags = M,
			RemoteCache = N,
			SavedOriginals = O,
			clearConnection = Q,
			getCharacter = R,
			getRoot = T,
			getHumanoid = U,
			startWorkerLoop = V,
			findRemoteByName = W,
			getRemote = X,
			postRemote = Y,
			tapKey = Z,
			getTitanModels = aa,
			getNapePart = ac,
			findNearestTitan = ad,
			cleanupHover = ae,
			moveTowardsTarget = af,
			performSlash = ag,
			sendWebhook = ah,
			restorePerformanceAndWorld = ai,
			FarmCategory = al,
			AutoFarmTab = am,
			MissionsTab = an,
			RaidsTab = ao,
			WavesTab = aq,
			WebhooksTab = ar,
			ProgressionCategory = at,
			GearTab = au,
			PrestigeTab = av,
			RewardsTab = aw,
			WorldCategory = ax,
			SafetyTab = ay,
			PerfTab = az,
		}
		do
			local aC = (function()
				return function(aD)
					local aE = aD.Library
					local aF = aD.Window
					local aG = aD.Tabs or {}
					local S = aD.S or {}
					local aH = aD.State or {}
					local aI = aD.Connections or S.Connections or {}
					local aJ = aD.RemoteCache or {}
					local aK = aD.SavedOriginals or {}
					local aL = aD.KNOWN_CODES or {}
					local aM = aD.MODIFIER_LIST or {}
					local aN = aD.RARITY_LIST or { "Common", "Rare", "Epic", "Legendary", "Mythic", "Divine" }
					local aO = aD.safeCall
						or function(aP, fn, ...)
							local ok, aQ = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:AOTR] " .. _ts(aP) .. ": " .. _ts(aQ))
							end
							return ok, aQ
						end
					local aP = aD.getFlag
						or function(aQ, aR)
							if type(aH) == "table" and aH[aQ] ~= nil then
								return aH[aQ]
							end
							local aS = aE and aE.Flags or {}
							if aS[aQ] ~= nil then
								return aS[aQ]
							end
							local aT = aE and aE.Options and aE.Options[aQ]
							if type(aT) == "table" and aT.Value ~= nil then
								return aT.Value
							end
							return aR
						end
					local aQ = aD.clearConnection
						or function(aR)
							local aS = aI[aR]
							if aS then
								if
									_tf(aS) == "RBXScriptConnection"
									or (type(aS) == "table" and type(aS.Disconnect) == "function")
								then
									_pc(function()
										aS:Disconnect()
									end)
								end
								aI[aR] = nil
							end
						end
					local aR = aD.Players
					local aS = aD.ReplicatedStorage
					local aT = aD.RunService
					local aU = aD.UserInputService
					local aV = aD.CollectionService
					local aW = aD.Lighting
					local aX = aD.TeleportService
					local aY = aD.HttpService
					local aZ = aD.VirtualUser
					local a0 = aD.VirtualInputManager
					local a1 = aD.LocalPlayer
					local a2 = aD.HooksExt or {}
					local a3 = aD.RemotesExt or {}
					aD.HooksExt = a2
					aD.RemotesExt = a3
					aD.Hooks = aD.Hooks or a2
					local a4
					local a5
					local a6
					local a7
					local a8
					local a9
					local a_
					local ba
					local bc
					local bd
					local be
					local bf
					local bh
					local bi
					local bj
					local bk
					local bl
					local bm
					local bn
					local bo
					local bq
					local br
					local bs
					local bt
					local bu
					local bw
					local bx
					local by
					local bz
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
					local bU
					local bV
					local bW
					local bX
					local bY
					local bZ
					do
						local b0 = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
						if type(b0) == "function" then
							local ok, b1 = _pc(b0)
							if ok and type(b1) == "table" then
								a5 = b1
							end
						end
						if type(a5) ~= "table" then
							a5 = _G
						end
						a4 = function(b1)
							if type(aD.Exec) == "table" and aD.Exec[b1] ~= nil then
								return aD.Exec[b1]
							end
							if type(a5) == "table" then
								local gv = _rg(a5, b1)
								if gv ~= nil then
									return gv
								end
							end
							if type(_G) == "table" then
								local g = _rg(_G, b1)
								if g ~= nil then
									return g
								end
							end
							return nil
						end
						bi = a4("hookmetamethod")
						bj = a4("hookfunction")
						bk = a4("getgc")
						bl = a4("filtergc")
						bm = a4("getconnections")
						bn = a4("newcclosure") or function(fn)
							return fn
						end
						bo = a4("checkcaller") or function()
							return _F
						end
						bq = a4("islclosure") or function()
							return _T
						end
						br = a4("getnamecallmethod")
						bs = a4("getcallingscript")
						bt = a4("getrawmetatable")
						bu = a4("setreadonly")
						bw = a4("getnilinstances")
						bx = a4("fireproximityprompt")
						by = a4("firetouchinterest")
						bz = a4("fireclickdetector")
						bA = a4("firesignal")
						bB = a4("run_on_actor") or a4("runonactor")
						bC = a4("create_comm_channel")
						bD = a4("getactors")
						bF = a4("queue_on_teleport") or a4("queueonteleport")
						bG = a4("isfile")
						bH = a4("readfile")
						bI = a4("writefile")
						bJ = a4("delfile")
						bK = a4("makefolder")
						bL = a4("isfolder")
						bM = a4("listfiles")
						bN = a4("setfpscap")
						bO = a4("iswindowactive")
						bP = a4("identifyexecutor")
						bQ = a4("setclipboard")
						bR = (debug and type(debug.getconstants) == "function" and debug.getconstants)
							or a4("getconstants")
							or a4("get_constants")
						bS = (debug and type(debug.getinfo) == "function" and debug.getinfo)
							or a4("getinfo")
							or a4("get_info")
						do
							local b1 = a4("request") or a4("http_request")
							if type(b1) ~= "function" then
								local b2 = a4("syn")
								if type(b2) == "table" and type(b2.request) == "function" then
									b1 = b2.request
								end
							end
							if type(b1) ~= "function" then
								local b2 = a4("http")
								if type(b2) == "table" and type(b2.request) == "function" then
									b1 = b2.request
								end
							end
							if type(b1) ~= "function" then
								local b2 = a4("fluxus")
								if type(b2) == "table" and type(b2.request) == "function" then
									b1 = b2.request
								end
							end
							bE = b1
						end
						local b1 = a4("cloneref") or a4("clonereference") or function(b2)
							return b2
						end
						a6 = function(b2)
							if _tf(b2) ~= "Instance" then
								return b2
							end
							local ok, b3 = _pc(b1, b2)
							if ok and _tf(b3) == "Instance" then
								return b3
							end
							return b2
						end
						a7 = function(b2)
							if not game or type(game.GetService) ~= "function" then
								return nil
							end
							local ok, b3 = _pc(game.GetService, game, b2)
							if ok and b3 ~= nil then
								return a6(b3)
							end
							return nil
						end
						bT = a7("GuiService")
						bU = a7("TweenService")
						bV = a7("MarketplaceService")
						bW = a7("SoundService")
						bX = a7("CoreGui")
						bY = a7("StarterPlayer")
						bZ = a7("Debris")
						a8 = function()
							if type(os) == "table" and type(os.clock) == "function" then
								return os.clock()
							end
							return tick()
						end
						a9 = function(b2, b3, b4, b5)
							if aE and type(aE.Notify) == "function" then
								_pc(
									aE.Notify,
									aE,
									{ Title = _ts(b2 or "Katalyst"), Description = _ts(b3 or ""), Time = _tn(b4) or 3, Type = b5 }
								)
							end
						end
						S.Hooks = S.Hooks or {}
						bh = S.Hooks
						bh.Originals = bh.Originals or {}
						bh.Installed = bh.Installed or {}
						bh.DisabledConnections = bh.DisabledConnections or {}
						bh.BypassLogs = bh.BypassLogs or {}
						bh.BanRemotes = bh.BanRemotes or {}
						bh.RemoteCache = bh.RemoteCache or {}
						bh.ModuleConns = bh.ModuleConns or {}
						bh.ActiveThreads = bh.ActiveThreads or {}
						bh.NoclipParts = bh.NoclipParts or {}
						bh.NoclipOrigCollide = bh.NoclipOrigCollide or {}
						bh.NoclipChar = bh.NoclipChar or nil
						bh.NoclipScannedAt = bh.NoclipScannedAt or 0
						bh.StaffCache = bh.StaffCache or {}
						bh.ServerBlacklist = bh.ServerBlacklist or {}
						bh.KicksBlocked = bh.KicksBlocked or 0
						bh.BansBlocked = bh.BansBlocked or 0
						bh.LastBanFlag = bh.LastBanFlag or "clean"
						bh.MovingRoot = bh.MovingRoot or nil
						bh.OrigNameDisplay = bh.OrigNameDisplay or nil
						bh.OrigVolume = bh.OrigVolume or nil
						bh.OrigQualityLevel = bh.OrigQualityLevel or nil
						bh.OrigShadows = bh.OrigShadows or nil
						bh.WindowFocused = bh.WindowFocused ~= _F
						bh.RemoteSwing = bh.RemoteSwing or _F
						bh.RemoteSwingReason = bh.RemoteSwingReason or ""
						bh.AirRefillWorks = bh.AirRefillWorks
						bh.AirRefillFails = bh.AirRefillFails or 0
						bh.LastReloadAt = bh.LastReloadAt or 0
						bh.LastSpearReloadAt = bh.LastSpearReloadAt or 0
						bh.LastEscapeAt = bh.LastEscapeAt or 0
						bh.LastInjuryCleanAt = bh.LastInjuryCleanAt or 0
						bh.DebugLogs = bh.DebugLogs or {}
						bh.ActorBridge = bh.ActorBridge
							or {
								data = nil,
								at = 0,
								actor = nil,
								chan = nil,
								readChan = nil,
								pending = {},
								nextId = 0,
								lastAttemptAt = 0,
								bridgeWorked = _F,
							}
						bh.WebhookSession = bh.WebhookSession
							or {
								startedAt = os.time(),
								lastReportAt = a8(),
								lastLevel = nil,
								lastPrestige = nil,
								golds = {},
								runs = {},
								pendingEvents = {},
								address = "",
								status = "Enter a valid Discord webhook URL",
								discordId = "",
								showName = _F,
								everyWaves = 10,
								perkMin = "Legendary",
								reportMinutes = 30,
							}
						bh.REFILL_HOLD = bh.REFILL_HOLD or { Blades = 0.65, Spears = 0.75, Gas = 0.60 }
						bh.GearStats = bh.GearStats
							or { Blades = { Damage = 100, Durability = 100, Gas = 100 }, Spears = {
								Damage = 100,
								Ammo = 4,
								Gas = 100,
							} }
						bh.PerksCatalog = bh.PerksCatalog or nil
						bh.FamiliesCatalog = bh.FamiliesCatalog or nil
						bh.ThunderSpearPieces = bh.ThunderSpearPieces
							or { "Thunder Spear - Barrel", "Thunder Spear - Warhead", "Thunder Spear - Thruster" }
						bh.ThunderSpearQuests = bh.ThunderSpearQuests
							or {
								{ Tag = "Kill_Titans", Map = "Shiganshina", Amount = 250, Piece = "Thunder Spear - Barrel" },
								{ Tag = "Complete_Missions", Map = "Trost", Amount = 50, Piece = "Thunder Spear - Warhead" },
								{ Tag = "Defeat_Bosses", Map = "Giant Forest", Amount = 25, Piece = "Thunder Spear - Thruster" },
							}
						a_ = function(b2)
							local b3 = _sf("[%.2f] %s", a8(), _ts(b2))
							_tin(bh.DebugLogs, b3)
							if #bh.DebugLogs > 300 then
								_trm(bh.DebugLogs, 1)
							end
						end
						bf = function(b2)
							_tin(bh.BypassLogs, _sf("[%.2f] %s", a8(), _ts(b2)))
							if #bh.BypassLogs > 250 then
								_trm(bh.BypassLogs, 1)
							end
						end
						bd = function(b2, b3)
							if not b3 then
								return nil
							end
							local b4 = bh.ModuleConns[b2]
							if b4 then
								_pc(function()
									b4:Disconnect()
								end)
							end
							bh.ModuleConns[b2] = b3
							return b3
						end
						be = function(b2)
							local b3 = bh.ModuleConns[b2]
							if b3 then
								_pc(function()
									b3:Disconnect()
								end)
								bh.ModuleConns[b2] = nil
							end
						end
						ba = function(b2)
							if not aE then
								return _F
							end
							if type(aE.Options) == "table" and aE.Options[b2] ~= nil then
								return _F
							end
							if type(aE.Toggles) == "table" and aE.Toggles[b2] ~= nil then
								return _F
							end
							return _T
						end
						bc = function(b2, fn)
							if not aE or type(fn) ~= "function" then
								return _F
							end
							local b3 = (type(aE.Toggles) == "table" and aE.Toggles[b2])
								or (type(aE.Options) == "table" and aE.Options[b2])
							if type(b3) ~= "table" then
								return _F
							end
							if type(b3.OnChanged) == "function" then
								_pc(b3.OnChanged, b3, fn)
								return _T
							end
							if type(b3.Callback) == "function" then
								local b4 = b3.Callback
								b3.Callback = function(b5, ...)
									local b6 = b4(b5, ...)
									aO("HookFlag:" .. _ts(b2), fn, b5)
									return b6
								end
								return _T
							end
							return _F
						end
						a2.resolveExec = a4
						a2.clonerefSafe = a6
						a2.getServiceSafe = a7
						a2.HState = bh
						a2.logBypass = bf
						a2.dbgLog = a_
						a2.canAddFlag = ba
						a2.hookFlagChange = bc
						a2.trackModConn = bd
						a2.clearModConn = be
					end
					local b0 = {}
					a3.GameData = b0
					do
						local b1 = {
							Lobby = 13379208636,
							Menu = 13379349730,
							LobbyAlt = 14916516914,
							SidePlaces = { [13379208636] = _T, [13379349730] = _T, [14916516914] = _T },
						}
						local b2 = {
							Missions = { { "Easy", 1 }, { "Normal", 15 }, { "Hard", 35 }, { "Severe", 60 }, {
								"Aberrant",
								85,
							} },
							Raids = { { "Normal", 50 }, { "Hard", 75 }, { "Severe", 100 }, { "Aberrant", 125 }, {
								"Hardest",
								150,
							} },
							Waves = { { "Easy", 1 }, { "Normal", 20 }, { "Hard", 45 }, { "Severe", 75 }, {
								"Aberrant",
								100,
							} },
						}
						local b3 = {}
						for b4, b5 in _ip(aN) do
							b3[b5] = b4
						end
						local function b4()
							return type(bB) == "function" and type(bC) == "function" and type(bD) == "function"
						end
						local function b5()
							if not a1 then
								return nil
							end
							local b6 = a1.Character
							if _tf(b6) == "Instance" and b6.Parent then
								return b6
							end
							return nil
						end
						local function b6()
							local b7 = b5()
							if not b7 then
								return nil
							end
							return b7:FindFirstChild("HumanoidRootPart") or b7.PrimaryPart
						end
						local function b7()
							local b8 = b5()
							if not b8 then
								return nil
							end
							return b8:FindFirstChildOfClass("Humanoid")
						end
						local function b8()
							if not b4() or not a1 then
								return nil
							end
							local ok, b9 = _pc(bD)
							if not ok or type(b9) ~= "table" then
								return nil
							end
							local ps = a1:FindFirstChild("PlayerScripts")
							local b_ = b5()
							local ca = nil
							for _, cb in _ip(b9) do
								if _tf(cb) == "Instance" then
									if b_ and cb:IsDescendantOf(b_) then
										return cb
									end
									if cb.Name == "Actor" and ps and cb:IsDescendantOf(ps) then
										ca = cb
									elseif not ca then
										ca = cb
									end
								end
							end
							return ca
						end
						local function b9(b_)
							if type(b_) ~= "table" then
								return _F
							end
							if type(_rg(b_, "Modules")) ~= "table" or type(_rg(b_, "Cache")) ~= "table" then
								return _F
							end
							local ca = _rg(b_, "Cache")
							local cb = _rg(ca, "Character")
							local cc = b5()
							return cb == nil or cb == cc
						end
						local function b_(ca)
							local cb = _rg(a5, "ZeroGameHost")
							if not ca and b9(cb) then
								return cb
							end
							if type(bk) ~= "function" then
								return nil
							end
							local ok, cc = _pc(bk, _T)
							if not ok or type(cc) ~= "table" then
								return nil
							end
							for _, v in _ip(cc) do
								if b9(v) then
									local ce = type(_rg(v, "Loadout")) == "table"
									local cg = _rg(v, "Cache")
									local ch = type(cg) == "table" and type(_rg(cg, "Data")) == "table"
									if ce or ch then
										_rs(a5, "ZeroGameHost", v)
										bh.GameHost = v
										return v
									end
								end
							end
							return nil
						end
						local function ca(cb)
							if type(cb) ~= "table" or not aY then
								return nil
							end
							local cc = {}
							local i = 1
							while cb[i] ~= nil do
								cc[i] = _ts(cb[i])
								i += 1
							end
							if #cc == 0 then
								return nil
							end
							local ce = _tcc(cc)
							local ok, cg = _pc(aY.JSONDecode, aY, ce)
							if ok then
								return cg
							end
							return nil
						end
						local function cb()
							local ab = bh.ActorBridge
							if ab.readChan then
								return _T
							end
							if (a8() - (ab.lastAttemptAt or 0)) < 5 then
								return _F
							end
							ab.lastAttemptAt = a8()
							if not b4() then
								return _F
							end
							local cc = b8()
							if not cc then
								return _F
							end
							local ce = b5()
							if ce and cc:IsDescendantOf(ce) then
								return _F
							end
							_pc(function()
								local cg = _rg(a5, "ZeroAOTRDataStop")
								if type(cg) == "function" then
									cg()
								end
							end)
							local cg, ch, ci = _pc(bC)
							if not cg or not ci then
								return _F
							end
							local cj = {}
							local ck = nil
							local cl = 0
							ci.Event:Connect(function(cm, cn, co, cp, cq)
								if cm ~= "part" then
									return
								end
								if cn ~= ck then
									ck = cn
									cj = {}
									cl = 0
								end
								if cj[co] == nil then
									cj[co] = cq
									cl += 1
								end
								if cl == cp then
									local cr = ca(cj)
									cj = {}
									cl = 0
									if type(cr) == "table" and type(cr.Slots) == "table" then
										ab.data = cr
										ab.at = a8()
										ab.bridgeWorked = _T
									end
								end
							end)
							local cm = [[
				local LP = game:GetService("Players").LocalPlayer
				local function current(h)
					if type(h) ~= "table" or type(rawget(h, "Modules")) ~= "table" or type(rawget(h, "Cache")) ~= "table" then
						return false
					end
					local char = rawget(rawget(h, "Cache"), "Character")
					return char == nil or char == LP.Character
				end
				local function host()
					local g = (type(getgenv) == "function" and getgenv()) or _G
					local h = rawget(g, "ZeroGameHost")
					if current(h) then return h end
					if type(getgc) ~= "function" then return nil end
					for _, v in ipairs(getgc(true)) do
						if current(v) and (type(rawget(v, "Loadout")) == "table" or type(rawget(rawget(v, "Cache"), "Data")) == "table") then
							rawset(g, "ZeroGameHost", v)
							return v
						end
					end
				end
				local function send(chan, kind, seq, json)
					local n = math.max(1, math.ceil(#json / 3000))
					for i = 1, n do
						chan:Fire(kind, seq, i, n, json:sub((i - 1) * 3000 + 1, i * 3000))
					end
				end
				local id = ...
				local chan = get_comm_channel(id)
				local HttpService = game:GetService("HttpService")
				local alive, last, seq = true, nil, 0
				chan.Event:Connect(function(kind)
					if kind == "stop" then
						alive = false
					elseif kind == "want" then
						last = nil
					end
				end)
				while alive do
					local h = host()
					local data = h and h.Cache and h.Cache.Data
					if type(data) == "table" and data ~= last then
						local ok, json = pcall(HttpService.JSONEncode, HttpService, data)
						if ok then
							seq += 1
							send(chan, "part", seq, json)
							last = data
						end
					end
					task.wait(h and 0.4 or 2)
				end
			]]
							local cn = _pc(bB, cc, cm, ch)
							if cn then
								ab.actor = cc
								ab.readChan = ci
								_rs(a5, "ZeroAOTRDataStop", function()
									if ab.readChan then
										_pc(ab.readChan.Fire, ab.readChan, "stop")
									end
								end)
								return _T
							end
							return _F
						end
						local function cc()
							local ab = bh.ActorBridge
							local ce = b8()
							if not ce then
								return nil
							end
							if ab.actor == ce and ab.chan then
								return ab.chan
							end
							if not b4() then
								return nil
							end
							local cg, ch, ci = _pc(bC)
							if not cg or not ci then
								return nil
							end
							ci.Event:Connect(function(cj, ck, cl, cm, cn)
								if cj ~= "done" then
									return
								end
								local co = ab.pending[ck]
								if not co then
									return
								end
								if co.parts[cl] == nil then
									co.parts[cl] = cn
									co.have += 1
								end
								if co.have == cm then
									co.reply = ca(co.parts) or { ok = _F, result = "bad answer" }
								end
							end)
							local cj = [[
				local LP = game:GetService("Players").LocalPlayer
				local HttpService = game:GetService("HttpService")
				local id = ...
				local chan = get_comm_channel(id)
				local function host()
					local g = (type(getgenv) == "function" and getgenv()) or _G
					local h = rawget(g, "ZeroGameHost")
					if type(h) == "table" and type(rawget(h, "Modules")) == "table" and type(rawget(h, "Cache")) == "table" then
						return h
					end
					if type(getgc) ~= "function" then return nil end
					for _, v in ipairs(getgc(true)) do
						if type(v) == "table" and type(rawget(v, "Modules")) == "table" and type(rawget(v, "Cache")) == "table" then
							rawset(g, "ZeroGameHost", v)
							return v
						end
					end
					return nil
				end
				local function send(callId, json)
					local n = math.max(1, math.ceil(#json / 3000))
					for i = 1, n do
						chan:Fire("done", callId, i, n, json:sub((i - 1) * 3000 + 1, i * 3000))
					end
				end
				chan.Event:Connect(function(kind, callId, src, argsJson)
					if kind ~= "call" then return end
					local h = host()
					if not h then
						send(callId, HttpService:JSONEncode({ ok = false, result = "no game client to run in" }))
						return
					end
					local fnLoader = loadstring(src)
					if type(fnLoader) ~= "function" then
						send(callId, HttpService:JSONEncode({ ok = false, result = "compile error" }))
						return
					end
					local okArgs, args = pcall(HttpService.JSONDecode, HttpService, argsJson or "{}")
					local okFn, fn = pcall(fnLoader)
					if not okFn or type(fn) ~= "function" then
						send(callId, HttpService:JSONEncode({ ok = false, result = "loader failed" }))
						return
					end
					local okExec, res = pcall(fn, h, okArgs and args or {})
					local okEnc, json = pcall(HttpService.JSONEncode, HttpService, { ok = okExec, result = res })
					if okEnc then
						send(callId, json)
					else
						send(callId, HttpService:JSONEncode({ ok = okExec, result = tostring(res) }))
					end
				end)
			]]
							local ck = _pc(bB, ce, cj, ch)
							if ck then
								ab.actor = ce
								ab.chan = ci
								return ci
							end
							return nil
						end
						function b0.call(ce, cg, ch)
							if b4() then
								local ci = cc()
								if ci and aY then
									local ab = bh.ActorBridge
									local cj, ck = _pc(aY.JSONEncode, aY, cg or {})
									ab.nextId += 1
									local cl = ab.nextId
									local cm = { parts = {}, have = 0, reply = nil }
									ab.pending[cl] = cm
									_pc(ci.Fire, ci, "call", cl, ce, cj and ck or "{}")
									local cn = a8() + (_tn(ch) or 6)
									while not cm.reply and a8() < cn do
										_tkw(0.03)
									end
									ab.pending[cl] = nil
									if type(cm.reply) ~= "table" then
										return _F, "no answer"
									end
									return cm.reply.ok == _T, cm.reply.result
								end
							end
							local ci = b_(_F)
							if ci then
								local ls = a4("loadstring") or loadstring
								if type(ls) == "function" then
									local cj, ck = _pc(ls, ce)
									if cj and type(ck) == "function" then
										local cl, fn = _pc(ck)
										if cl and type(fn) == "function" then
											local cm, cn = _pc(fn, ci, cg or {})
											return cm, cn
										end
									end
								end
							end
							return _F, "no game client to run in"
						end
						function b0.fetchData(ce)
							local cg = b_(_F)
							if cg and type(cg.Cache) == "table" and type(cg.Cache.Data) == "table" then
								bh.ActorBridge.data = cg.Cache.Data
								bh.ActorBridge.at = a8()
								return _T, cg.Cache.Data
							end
							if cb() and ce and not bh.ActorBridge.data then
								local ch = a8() + 3
								while not bh.ActorBridge.data and a8() < ch do
									_tkw(0.05)
								end
							end
							if type(bh.ActorBridge.data) == "table" then
								return _T, bh.ActorBridge.data
							end
							return _F, nil
						end
						function b0.activeSlotKey()
							if a1 then
								local ce = a1:GetAttribute("Slot") or a1:GetAttribute("ActiveSlot")
								if ce ~= nil then
									return _ts(ce)
								end
							end
							return _ts(aH.SelectSlotDropdown or "A")
						end
						function b0.getCurrentSlotData(ce)
							local ok, cg = b0.fetchData(not ce)
							if type(cg) ~= "table" then
								return nil
							end
							if type(cg.Slots) == "table" then
								local ch = b0.activeSlotKey()
								return cg.Slots[ch] or cg.Slots.A or cg.Slots[1] or _sl(2, next(cg.Slots))
							end
							return cg
						end
						function b0.storage(ce)
							if not aS then
								return nil
							end
							local cg = aS:FindFirstChild("Modules")
							local ch = cg and cg:FindFirstChild("Storage")
							local ci = ch and ch:FindFirstChild(ce)
							if ci and ci:IsA("ModuleScript") then
								local ok, cj = _pc(require, ci)
								if ok and type(cj) == "table" then
									return cj
								end
							end
							local cj = b_(_F)
							if cj and type(cj.Modules) == "table" and type(cj.Modules.Storage) == "table" then
								local ck = cj.Modules.Storage[ce]
								if _tf(ck) == "Instance" and ck:IsA("ModuleScript") then
									local ok, cl = _pc(require, ck)
									if ok then
										return cl
									end
								elseif type(ck) == "table" then
									return ck
								end
							end
							return nil
						end
						function b0.getPerksMap()
							if bh.PerksCatalog then
								return bh.PerksCatalog
							end
							local ce = {}
							local cg = b0.storage("Perks")
							if type(cg) == "table" then
								for ch, ci in _pr(cg) do
									if type(ci) == "table" then
										for cj, ck in _pr(ci) do
											ce[cj] = { rarity = ch, type = type(ck) == "table" and ck.Type or nil }
										end
									end
								end
							end
							bh.PerksCatalog = ce
							return ce
						end
						function b0.getFamilyRarity(ce)
							if type(ce) ~= "string" then
								return "?"
							end
							local cg = bh.FamiliesCatalog or b0.storage("Families")
							if type(cg) ~= "table" then
								return "?"
							end
							bh.FamiliesCatalog = cg
							local ch = _slw(ce)
							for ci, cj in _pr(cg) do
								if type(cj) == "table" then
									for ck in _pr(cj) do
										if _slw(_ts(ck)) == ch then
											return _slw(_ts(ci))
										end
									end
								end
							end
							return "?"
						end
						function b0.inMenu()
							return game.PlaceId == b1.Menu
						end
						function b0.inLobby()
							return game.PlaceId == b1.Lobby or game.PlaceId == b1.LobbyAlt
						end
						function b0.inMission()
							return not b0.inLobby() and not b0.inMenu() and not b1.SidePlaces[game.PlaceId]
						end
						function b0.inWaves()
							return workspace:GetAttribute("Type") == "Waves"
						end
						function b0.inRaids()
							return workspace:GetAttribute("Type") == "Raids"
						end
						function b0.inColossalRaid()
							if workspace:GetAttribute("InColossalRaid") == _T then
								return _T
							end
							local ce = workspace:GetAttribute("Map") or workspace:GetAttribute("Name")
							return type(ce) == "string" and _sfi(ce, "Colossal", 1, _T) ~= nil
						end
						function b0.getMissionMap()
							local m = workspace:GetAttribute("Map")
							if type(m) == "string" and m ~= "" then
								return m
							end
							return aH.MapDropdown or "Shiganshina"
						end
						function b0.getMissionObjective()
							local ce = workspace:GetAttribute("Objective")
							if type(ce) == "string" and ce ~= "" then
								return ce
							end
							return aH.ObjectiveDropdown or "Skirmish"
						end
						function b0.readCurrencyFromUI()
							if not a1 then
								return nil, nil
							end
							local ce = a1:FindFirstChildOfClass("PlayerGui")
							if not ce then
								return nil, nil
							end
							local cg = ce:FindFirstChild("Interface")
							local ch = cg and cg:FindFirstChild("HUD")
							local ci = ch and ch:FindFirstChild("Main")
							local cj = ci and ci:FindFirstChild("Currencies")
							if not cj then
								return nil, nil
							end
							local ck, cl = nil, nil
							local cm = cj:FindFirstChild("Gold")
							local cn = cm and cm:FindFirstChild("Amount")
							if cn and cn:IsA("TextLabel") and cn.Text ~= "" then
								ck = _tn((cn.Text:gsub("[^%d%.%-]", "")))
							end
							local co = cj:FindFirstChild("Gems")
							local cp = co and co:FindFirstChild("Amount")
							if cp and cp:IsA("TextLabel") and cp.Text ~= "" then
								cl = _tn((cp.Text:gsub("[^%d%.%-]", "")))
							end
							return ck, cl
						end
						function b0.getGems()
							local ce = b0.getCurrentSlotData(_T)
							local cg = ce and type(ce.Currency) == "table" and _tn(ce.Currency.Gems)
							if cg then
								return cg
							end
							local _, ch = b0.readCurrencyFromUI()
							return ch or 0
						end
						function b0.getGold()
							local ce = b0.getCurrentSlotData(_T)
							local cg = ce and type(ce.Currency) == "table" and _tn(ce.Currency.Gold)
							if cg then
								return cg
							end
							local ch = b0.readCurrencyFromUI()
							return ch or 0
						end
						function b0.getDifficultyTable(ce)
							local cg = b0.storage("Values")
							if type(cg) == "table" and type(cg.Difficulty_Potential) == "table" then
								local ch = cg.Difficulty_Potential[ce]
								if type(ch) == "table" and #ch > 0 then
									return ch
								end
							end
							return b2[ce] or b2.Missions
						end
						function b0.itemCount(ce)
							if type(ce) == "number" then
								return ce
							end
							if type(ce) == "table" then
								return _tn(ce.Amount or ce.Count or ce.Quantity) or 0
							end
							return 0
						end
						function b0.getThunderSpearPieceCount()
							local ce = b0.getCurrentSlotData(_T)
							local cg = ce and ce.Inventory
							if type(cg) ~= "table" then
								return 0
							end
							local ch = 0
							for _, ci in _ip(bh.ThunderSpearPieces) do
								local cj = _F
								if type(cg.Items) == "table" and b0.itemCount(cg.Items[ci]) >= 1 then
									cj = _T
								else
									for _, ck in _pr(cg) do
										if type(ck) == "table" and b0.itemCount(ck[ci]) >= 1 then
											cj = _T
											break
										end
									end
								end
								if cj then
									ch += 1
								end
							end
							return ch
						end
						function b0.getSpearQuestProgress(ce)
							local cg = b0.getCurrentSlotData(_T)
							local ch = cg and cg.Quests and cg.Quests.Spears
							if type(ch) ~= "table" then
								return 0, _F
							end
							local ci = ch[ce]
							if type(ci) == "table" then
								local cj = _tn(ci.Progress or ci.Current or ci[1]) or 0
								local ck = ci.Completed == _T or ci.Done == _T
								return cj, ck
							elseif type(ci) == "number" then
								return ci, _F
							end
							return 0, _F
						end
						function b0.isThunderSpearComplete()
							if b0.getThunderSpearPieceCount() >= #bh.ThunderSpearPieces then
								return _T
							end
							local ce = 0
							for _, q in _ip(bh.ThunderSpearQuests) do
								local _, cg = b0.getSpearQuestProgress(q.Tag)
								if cg then
									ce += 1
								end
							end
							return ce >= #bh.ThunderSpearPieces
						end
						function b0.createModuleLoader(ce)
							local cg = {}
							local ch = {}
							local ci = {}
							local cj = {}
							local function ck(cl)
								local cm = cg[cl]
								if cm ~= nil then
									if cm == ch or cm == ci then
										return nil
									end
									return cm
								end
								if not cj[cl] then
									if type(ce) == "function" then
										return ce(cl)
									end
									local cn = type(cl) == "string" and ('"' .. cl .. '"') or _ts(cl)
									error("Tried to require " .. cn .. ", but no such module has been registered")
								end
								cg[cl] = ch
								local cn = cj[cl](ck, cg, nil, cj)
								cg[cl] = cn ~= nil and cn or ci
								return cn
							end
							return ck, cg, cj
						end
						b0.getLocalCharacter = b5
						b0.getLocalRoot = b6
						b0.getLocalHumanoid = b7
						b0.findClientActor = b8
						b0.scanZeroGameHost = b_
						b0.startActorDataBridge = cb
						b0.RARITY_RANK = b3
						b0.PLACES = b1
					end
					do
						local b1 = {}
						local function b2(b3)
							return _tf(b3) == "Instance"
								and (
									b3:IsA("RemoteEvent")
									or b3:IsA("RemoteFunction")
									or b3:IsA("UnreliableRemoteEvent")
								)
						end
						local function b3()
							if not aS then
								return nil
							end
							local b4 = aS:FindFirstChild("Assets")
							local b5 = b4 and b4:FindFirstChild("Remotes")
							if b5 then
								return b5
							end
							return aS:FindFirstChild("Remotes", _T)
						end
						function a3.scanAllRemotes(b4)
							local b5 = b3()
							local b6 = bh.RemoteCache
							if not b4 and next(b6) ~= nil then
								local b7 = 0
								for k, v in _pr(b6) do
									if _tf(v) == "Instance" and v.Parent then
										b7 += 1
									else
										b6[k] = nil
									end
								end
								if b7 > 0 then
									return b6
								end
							end
							if b5 then
								for _, b7 in _ip(b5:GetDescendants()) do
									if b2(b7) then
										b6[b7.Name] = b7
										aJ[b7.Name] = b7
									end
								end
							end
							if aS then
								for _, b7 in _ip({
									"GET",
									"POST",
									"Get",
									"Post",
									"Functions",
									"RemoteEvent",
									"RemoteFunction",
								}) do
									if not b6[b7] then
										local b8 = aS:FindFirstChild(b7, _T)
										if b2(b8) then
											b6[b7] = b8
											aJ[b7] = b8
										end
									end
								end
							end
							return b6
						end
						function a3.resolveRemote(b4, b5)
							if type(b4) ~= "string" or b4 == "" then
								return nil
							end
							local b6 = bh.RemoteCache[b4] or aJ[b4]
							if _tf(b6) == "Instance" and b6.Parent then
								if not b5 or b6:IsA(b5) then
									return b6
								end
							end
							local b7 = b3()
							if b7 then
								local b8 = b7:FindFirstChild(b4)
								if b2(b8) and (not b5 or b8:IsA(b5)) then
									bh.RemoteCache[b4] = b8
									aJ[b4] = b8
									return b8
								end
								local b9 = b7:FindFirstChild(b4, _T)
								if b2(b9) and (not b5 or b9:IsA(b5)) then
									bh.RemoteCache[b4] = b9
									aJ[b4] = b9
									return b9
								end
							end
							if aS then
								local b8 = aS:FindFirstChild(b4, _T)
								if b2(b8) and (not b5 or b8:IsA(b5)) then
									bh.RemoteCache[b4] = b8
									aJ[b4] = b8
									return b8
								end
							end
							return nil
						end
						function a3.resolveGetRemote()
							return a3.resolveRemote("GET", "RemoteFunction")
								or a3.resolveRemote("Get", "RemoteFunction")
								or a3.resolveRemote("RemoteFunction", "RemoteFunction")
						end
						function a3.resolvePostRemote()
							return a3.resolveRemote("POST", "RemoteEvent")
								or a3.resolveRemote("Post", "RemoteEvent")
								or a3.resolveRemote("RemoteEvent", "RemoteEvent")
						end
						function a3.hasRemotesReady()
							if not aS then
								return _F
							end
							local b4 = aS:FindFirstChild("Assets")
							local b5 = aS:FindFirstChild("Modules")
							if b4 and b4:FindFirstChild("Remotes") and b5 then
								return _T
							end
							return a3.resolveGetRemote() ~= nil or a3.resolvePostRemote() ~= nil
						end
						local function b4(b5, b6)
							if not b6 or b6 <= 0 then
								return _T
							end
							local b7 = a8()
							local b8 = b1[b5] or 0
							if (b7 - b8) < b6 then
								return _F
							end
							b1[b5] = b7
							return _T
						end
						function a3.getRemote(...)
							local b5 = a3.resolveGetRemote()
							if b5 and b5:IsA("RemoteFunction") then
								return aO("RemotesExt.GET", b5.InvokeServer, b5, ...)
							end
							return _F, nil
						end
						function a3.postRemote(...)
							local b5 = a3.resolvePostRemote()
							if b5 and b5:IsA("RemoteEvent") then
								return aO("RemotesExt.POST", b5.FireServer, b5, ...)
							end
							return _F
						end
						function a3.invokeNamed(b5, ...)
							local b6 = a3.resolveRemote(b5, "RemoteFunction")
							if b6 then
								return aO("Invoke:" .. b5, b6.InvokeServer, b6, ...)
							end
							return a3.getRemote(b5, ...)
						end
						function a3.fireNamed(b5, ...)
							local b6 = a3.resolveRemote(b5, "RemoteEvent")
							if b6 then
								return aO("Fire:" .. b5, b6.FireServer, b6, ...)
							end
							return a3.postRemote(b5, ...)
						end
						function a3.markRemoteSwing(b5)
							bh.RemoteSwing = _T
							bh.RemoteSwingReason = _ts(b5 or "")
						end
						function a3.registerSlashHit(b5, b6, b7)
							if _tf(b5) ~= "Instance" or not b5.Parent then
								return _F
							end
							local b8 = _tn(b6) or (math.random(400, 1200) / 10)
							local dt = _tn(b7) or 0.1
							return a3.postRemote("Hitboxes", "Register", b5, b8, dt)
						end
						function a3.reloadBlades(b5)
							if not b5 and not b4("ReloadBlades", 0.35) then
								return _F
							end
							bh.LastReloadAt = a8()
							return a3.postRemote("Blades", "Reload", _T)
						end
						function a3.reloadSpears(b5)
							if not b5 and not b4("ReloadSpears", 0.35) then
								return _F
							end
							bh.LastSpearReloadAt = a8()
							return a3.postRemote("Spears", "Reload")
						end
						function a3.replenishGas(b5)
							if not b5 and not b4("ReplenishGas", 0.35) then
								return _F
							end
							bh.LastReloadAt = a8()
							local ok = a3.postRemote("Blades", "Reload", _T)
							if not ok then
								ok = a3.postRemote("ODM", "Replenish")
							end
							return ok
						end
						function a3.fireEscapeGrab()
							if not b4("EscapeGrab", 0.15) then
								return _F
							end
							bh.LastEscapeAt = a8()
							a3.postRemote("Titans", "Escape")
							a3.postRemote("Character", "Escape")
							return _T
						end
						function a3.fireFlare(b5)
							return a3.postRemote("Flares", "Fire", _ts(b5 or "Green"))
						end
						function a3.fireCannon(b5, b6)
							if _tf(b5) ~= "Instance" or not b5.Parent then
								return _F
							end
							local b7 = _mx(1, _mf(_tn(b6) or 1))
							local b8 = _F
							for _ = 1, b7 do
								if a3.postRemote("Cannon", "Fire", b5) then
									b8 = _T
								end
							end
							return b8
						end
						function a3.createMission(b5)
							if type(b5) ~= "table" then
								return _F, "invalid options"
							end
							return a3.getRemote("S_Missions", "Create", b5)
						end
						function a3.startMission()
							return a3.getRemote("S_Missions", "Start")
						end
						function a3.retryMission()
							return a3.getRemote("S_Missions", "Retry")
						end
						function a3.leaveMission()
							return a3.getRemote("S_Missions", "Leave")
						end
						function a3.teleportLobby(b5)
							local b6 = b5
							if b6 == nil then
								local b7 = _ts(aH.PrivateServerCode or "")
								b6 = b7 ~= "" and b7 or nil
							end
							return a3.getRemote("Functions", "Teleport", "Lobby", b6)
						end
						function a3.validatePrivateServerCode(b5)
							local b6 = _ts(b5 or ""):gsub("%s+", "")
							if b6 == "" then
								return _F, _F
							end
							return a3.getRemote("Functions", "Teleport", nil, b6)
						end
						function a3.voteWavesSkip()
							return a3.postRemote("Waves", "Vote", "Skip")
						end
						function a3.buyWaveItem(b5, b6, b7)
							local b8 = _mx(1, _mf(_tn(b7) or 1))
							local ok, b9 = b0.call(
								[[return function(h, a)
				local ok, items = h:Invoke("Waves", "Item", "Buy", a.category, a.id, a.qty)
				if ok ~= true or type(items) ~= "table" then
					return false
				end
				for _, item in pairs(items) do
					if h.Modules and h.Modules.Stats and type(h.Modules.Stats.Add_Item) == "function" then
						h.Modules.Stats.Add_Item(h, h.Cache.Player, h.Loadout, a.category, nil, item)
					end
				end
				return true
			end]],
								{ category = b5, id = b6, qty = b8 },
								5
							)
							if ok then
								return b9 == _T
							end
							local b_, ca = a3.getRemote("Waves", "Item", "Buy", b5, b6, b8)
							return b_ and ca ~= nil
						end
						function a3.openSkillCrate()
							local ok, b5 = b0.call(
								[[return function(h)
				local capacity, skills, changes = h:Invoke("Equipment", "Crate")
				if capacity == nil or skills == nil then
					return false
				end
				local M = h.Modules
				h.Loadout.Capacity = capacity
				h.Loadout.Skills = skills
				if changes ~= nil and M then
					if changes.Hotbar == true and M.HUD and type(M.HUD.Skills) == "function" then
						pcall(M.HUD.Skills, h, h.Cache.Interface.HUD.Main, h.Loadout, M.Shift and M.Shift.Shifter ~= nil, h.Cache.Player, true)
						changes.Hotbar = nil
					end
					if M.Stats and type(M.Stats.Changes) == "function" then
						M.Stats.Changes(h, M, h.Loadout, changes)
					end
				end
				return true
			end]],
								{},
								5
							)
							if not ok and b5 == "no game client to run in" then
								local b6, b7 = a3.getRemote("Equipment", "Crate")
								return b6 and b7 ~= nil
							end
							return ok and b5 == _T
						end
						function a3.deletePerk(b5)
							return a3.getRemote("S_Equipment", "Delete", "Perk", b5)
						end
						function a3.enhancePerk(b5, b6)
							return a3.getRemote("S_Equipment", "Enhance", b5, b6)
						end
						function a3.fetchTalents()
							return a3.getRemote("S_Equipment", "Talents")
						end
						function a3.equipWeapon(b5)
							return a3.getRemote("S_Equipment", "Weapon", b5 or "Blades")
						end
						function a3.upgradeGear(b5)
							return a3.getRemote("Equipment", "Upgrade", b5 or { "Damage", "Durability", "Gas" })
						end
						function a3.prestige(b5, b6)
							return a3.getRemote(
								"S_Equipment",
								"Prestige",
								{ Boosts = b5 or { "Gold Boost" }, Talents = b6 or {} }
							)
						end
						function a3.buySpins(b5, b6)
							return a3.getRemote("S_Market", "Buy", "Spins", _tn(b5) or 1, _tn(b6) or 1)
						end
						function a3.rollFamily(b5)
							return a3.getRemote("S_Clan", "Roll", b5 or "Normal")
						end
						function a3.claimAllQuests()
							return a3.getRemote("S_Quests", "ClaimAll")
						end
						function a3.claimDailyReward()
							return a3.getRemote("S_Rewards", "ClaimDaily")
						end
						function a3.redeemCode(b5)
							return a3.getRemote("Functions", "RedeemCode", _ts(b5 or ""))
						end
						function a3.fetchStats(b5)
							return a3.getRemote("Stats", b5 or a1)
						end
						function a3.copyLoadout()
							return a3.getRemote("S_Equipment", "Copy")
						end
					end
					do
						local b1 = {
							"ban",
							"exploit",
							"cheat",
							"anticheat",
							"anti_cheat",
							"violation",
							"integrity",
							"security",
							"flag",
							"detect",
							"report",
							"tamper",
							"logban",
							"kickplayer",
							"punish",
							"moderation",
							"telemetry",
							"ac_",
							"ac-",
						}
						local b2 = {
							"Injured",
							"Injury",
							"Bleeding",
							"BrokenLeg",
							"BrokenArm",
							"Concussed",
							"Stunned",
							"Ragdoll",
							"Disabled",
						}
						local b3 = { "Grabbed", "Trapped", "Caught", "TitanGrab", "Held" }
						local function b4(b5)
							if type(b5) ~= "string" then
								return _F
							end
							local b6 = _slw(b5)
							for _, b7 in _ip(b1) do
								if _sfi(b6, b7, 1, _T) then
									return _T
								end
							end
							return _F
						end
						local function b5()
							if type(bo) == "function" then
								local ok, b6 = _pc(bo)
								if ok then
									return b6 == _T
								end
							end
							return _F
						end
						local function b6()
							if type(bs) == "function" then
								local ok, b7 = _pc(bs)
								if ok and _tf(b7) == "Instance" then
									return b7.Name
								end
							end
							return nil
						end
						function a2.scanBanRemotes()
							local b7 = {}
							local b8 = {}
							local b9 = {}
							if aS then
								_tin(b9, aS)
							end
							local sg = a7("StarterGui")
							if sg then
								_tin(b9, sg)
							end
							for _, b_ in _ip(b9) do
								for _, ca in _ip(b_:GetDescendants()) do
									if
										(
											ca:IsA("RemoteEvent")
											or ca:IsA("RemoteFunction")
											or ca:IsA("UnreliableRemoteEvent")
										) and b4(ca.Name)
									then
										bh.BanRemotes[ca] = ca.Name
										if not b8[ca] then
											b8[ca] = _T
											_tin(b7, ca)
										end
									end
								end
							end
							return b7
						end
						function a2.disableKickConnections()
							if type(bm) ~= "function" then
								return 0
							end
							local b7 = 0
							local b8 = {}
							if bT and bT.ErrorMessageChanged then
								_tin(b8, bT.ErrorMessageChanged)
							end
							local sc = a7("ScriptContext")
							if sc and sc.Error then
								_tin(b8, sc.Error)
							end
							for _, b9 in _ip(b8) do
								local ok, b_ = _pc(bm, b9)
								if ok and type(b_) == "table" then
									for _, ca in _ip(b_) do
										local fn = ca and ca.Function
										if type(fn) == "function" and type(bq) == "function" then
											local cb, cc = _pc(bq, fn)
											if cb and cc and type(bR) == "function" then
												local ce, cg = _pc(bR, fn)
												if ce and type(cg) == "table" then
													for _, c in _ip(cg) do
														if type(c) == "string" and b4(c) then
															_pc(function()
																ca:Disable()
															end)
															_tin(bh.DisabledConnections, ca)
															b7 += 1
															break
														end
													end
												end
											end
										end
									end
								end
							end
							if b7 > 0 then
								bf("Disabled " .. _ts(b7) .. " anticheat/kick connections")
							end
							return b7
						end
						local function b7(b8, self, b9, b_)
							if bh.BanRemotes[self] then
								return _T, bh.BanRemotes[self]
							end
							if b4(self.Name) then
								bh.BanRemotes[self] = self.Name
								return _T, self.Name
							end
							if (self.Name == "POST" or self.Name == "GET") and type(b9) == "string" then
								if b4(b9) or (type(b_) == "string" and b4(b_)) then
									return _T, _ts(b9) .. ":" .. _ts(b_ or "")
								end
							end
							return _F, nil
						end
						function a2.installNamecallHook()
							if bh.Installed.Namecall then
								return _T
							end
							if _rg(a5, "__HB_NamecallHooked") or _rg(a5, "__ZeroAOTR_NamecallHooked") then
								bh.Installed.Namecall = _T
								return _T
							end
							if type(bi) ~= "function" then
								return _F, "Your executor can't hook metamethods"
							end
							if type(br) ~= "function" then
								return _F, "getnamecallmethod missing"
							end
							a2.scanBanRemotes()
							_rs(a5, "__HB_NamecallHooked", _T)
							_rs(a5, "__ZeroAOTR_NamecallHooked", _T)
							local b8 = nil
							local b9 = bn(function(self, ...)
								if b5() then
									return b8(self, ...)
								end
								local b_ = _ts(br() or "")
								local ca = _slw(b_)
								if aP("AntiKickToggle", _T) or aP("BanGuardToggle", _T) then
									if a1 and self == a1 and ca == "kick" then
										bh.KicksBlocked += 1
										bf("Blocked LocalPlayer:Kick() from " .. _ts(b6() or "game"))
										_tks(a9, "Anti-Kick", "Blocked a kick", 3)
										return nil
									end
								end
								if _tf(self) == "Instance" and (ca == "fireserver" or ca == "invokeserver") then
									local cb, cc, ce = ...
									if aP("BanGuardToggle", _T) then
										local cg, ch = b7(ca, self, cb, cc)
										if cg then
											bh.BansBlocked += 1
											bf("Blocked anticheat remote: " .. _ts(ch))
											return nil
										end
									end
									if aP("AntiInjuryToggle", _F) and type(cb) == "string" then
										local cg = _slw(cb)
										local ch = type(cc) == "string" and _slw(cc) or ""
										if
											_sfi(cg, "injur", 1, _T)
											or _sfi(ch, "injur", 1, _T)
											or _sfi(cg, "falldamage", 1, _T)
										then
											bf("Blocked injury remote: " .. _ts(cb) .. " / " .. _ts(cc))
											return nil
										end
									end
									if type(cb) == "string" then
										if aP("InfGasToggle", _F) and (cb == "Gas" or cb == "ODM") and cc == "Use" then
											return nil
										end
										if
											aP("InfBladesToggle", _F)
											and cb == "Blades"
											and (cc == "Break" or cc == "UseDurability")
										then
											return nil
										end
										if cb == "Hitboxes" and cc == "Register" and ce ~= nil then
											bh.LastObservedSlashTarget = ce
										end
									end
								end
								return b8(self, ...)
							end)
							local ok, b_ = _pc(bi, game, "__namecall", b9)
							if ok and type(b_) == "function" then
								b8 = b_
								bh.Originals.Namecall = b_
								bh.Installed.Namecall = _T
								bf("Installed AOTR __namecall hook")
								return _T
							end
							_rs(a5, "__HB_NamecallHooked", nil)
							_rs(a5, "__ZeroAOTR_NamecallHooked", nil)
							return _F, "hookmetamethod failed"
						end
						function a2.installKickHook()
							if bh.Installed.KickFn then
								return _T
							end
							if type(bj) ~= "function" or not a1 then
								return _F
							end
							local b8 = a1.Kick
							if type(b8) ~= "function" then
								return _F
							end
							local b9 = nil
							local ok, b_ = _pc(
								bj,
								b8,
								bn(function(self, ...)
									if
										not b5()
										and self == a1
										and (aP("AntiKickToggle", _T) or aP("BanGuardToggle", _T))
									then
										bh.KicksBlocked += 1
										bf("Blocked direct Kick function call")
										_tks(a9, "Anti-Kick", "Blocked a kick", 3)
										return nil
									end
									return b9(self, ...)
								end)
							)
							if ok and type(b_) == "function" then
								b9 = b_
								bh.Originals.KickFn = b_
								bh.Installed.KickFn = _T
								bf("Installed LocalPlayer.Kick function hook")
								return _T
							end
							return _F
						end
						function a2.scanNilAnticheatModules()
							if type(bw) ~= "function" then
								return 0
							end
							local ok, b8 = _pc(bw)
							if not ok or type(b8) ~= "table" then
								return 0
							end
							local b9 = 0
							for _, b_ in _ip(b8) do
								if _tf(b_) == "Instance" and (b_:IsA("LocalScript") or b_:IsA("ModuleScript")) then
									if b4(b_.Name) then
										b9 += 1
										_pc(function()
											if b_:IsA("LocalScript") then
												b_.Disabled = _T
											end
										end)
									end
								end
							end
							if b9 > 0 then
								bf("Neutralized " .. _ts(b9) .. " nil anticheat scripts")
							end
							return b9
						end
						function a2.scanAndHookODM(b8)
							local b9 = a8()
							if not b8 and bh.ODMTable and (b9 - (bh.ODMScannedAt or 0)) < 5 then
								return bh.ODMTable
							end
							bh.ODMScannedAt = b9
							local b_ = b0.scanZeroGameHost(b8)
							if b_ and type(b_.Cache) == "table" then
								local ca = _rg(b_.Cache, "ODM") or _rg(b_.Cache, "Gear") or _rg(b_.Cache, "Stats")
								if type(ca) == "table" then
									bh.ODMTable = ca
								end
							end
							if type(bk) == "function" then
								local ok, ca = _pc(bk, _T)
								if ok and type(ca) == "table" then
									for _, cb in _ip(ca) do
										if type(cb) == "table" then
											local cc = _rg(cb, "Gas") ~= nil and _rg(cb, "MaxGas") ~= nil
											local ce = _rg(cb, "Blades") ~= nil or _rg(cb, "BladeDurability") ~= nil
											if cc or ce then
												bh.ODMTable = cb
												if aP("InfGasToggle", _F) and type(_rg(cb, "MaxGas")) == "number" then
													_rs(cb, "Gas", _rg(cb, "MaxGas"))
												end
												if aP("InfBladesToggle", _F) then
													if type(_rg(cb, "MaxBlades")) == "number" then
														_rs(cb, "Blades", _rg(cb, "MaxBlades"))
													end
													if type(_rg(cb, "MaxBladeDurability")) == "number" then
														_rs(cb, "BladeDurability", _rg(cb, "MaxBladeDurability"))
													end
												end
												break
											end
										end
									end
								end
							end
							return bh.ODMTable
						end
						function a2.banMarker()
							if a1 then
								for _, b8 in _ip({
									"Flagged",
									"Banned",
									"BanReason",
									"Violation",
									"Blacklist",
									"Blacklisted",
								}) do
									local b9 = a1:GetAttribute(b8)
									if
										b9 == _T
										or (
											type(b9) == "string"
											and b9 ~= ""
											and _slw(b9) ~= "none"
											and _slw(b9) ~= "clean"
										)
									then
										bh.LastBanFlag = _ts(b8) .. "=" .. _ts(b9)
										return bh.LastBanFlag
									end
								end
							end
							local b8 = b0.getCurrentSlotData(_T)
							if type(b8) == "table" then
								if b8.Blacklisted == _T or b8.TradeLocked == _T then
									bh.LastBanFlag = "blacklisted (trading/gifting locked)"
									return bh.LastBanFlag
								end
								if type(b8.BanFlag) == "string" and b8.BanFlag ~= "" then
									bh.LastBanFlag = b8.BanFlag
									return bh.LastBanFlag
								end
							end
							if bh.BansBlocked > 0 then
								bh.LastBanFlag = "guarded (" .. _ts(bh.BansBlocked) .. " blocked)"
								return bh.LastBanFlag
							end
							bh.LastBanFlag = "clean"
							return "clean"
						end
						function a2.applyHideName(b8)
							bh.HideNameActive = b8 == _T
							local b9 = b0.getLocalCharacter()
							if b9 then
								local b_ = b9:FindFirstChildOfClass("Humanoid")
								if b_ then
									if bh.HideNameActive then
										if bh.OrigNameDisplay == nil then
											bh.OrigNameDisplay = b_.DisplayDistanceType
										end
										b_.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
									elseif bh.OrigNameDisplay ~= nil then
										b_.DisplayDistanceType = bh.OrigNameDisplay
									else
										b_.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.Viewer
									end
								end
							end
						end
						function a2.installCharacterHooks()
							if not a1 then
								return _F
							end
							local function b8(b9)
								if _tf(b9) ~= "Instance" then
									return
								end
								_tks(function()
									local b_ = b9:WaitForChild("Humanoid", 5)
									if b_ and bh.HideNameActive then
										if bh.OrigNameDisplay == nil then
											bh.OrigNameDisplay = b_.DisplayDistanceType
										end
										b_.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
									end
									if b_ and aP("WalkSpeedToggle", _F) then
										b_.WalkSpeed = _mc(_tn(aP("WalkSpeedSlider", 16)) or 16, 1, 500)
									end
								end)
								for _, b_ in _ip(b2) do
									b9:GetAttributeChangedSignal(b_):Connect(function()
										if aP("AntiInjuryToggle", _F) and b9:GetAttribute(b_) == _T then
											_pc(b9.SetAttribute, b9, b_, _F)
										end
									end)
								end
								for _, b_ in _ip(b3) do
									b9:GetAttributeChangedSignal(b_):Connect(function()
										if
											(aP("AutoEscapeToggle", _F) or aP("AntiGrabToggle", _F))
											and b9:GetAttribute(b_) == _T
										then
											a3.fireEscapeGrab()
										end
									end)
								end
							end
							if a1.Character then
								b8(a1.Character)
							end
							bd("CharacterAdded", a1.CharacterAdded:Connect(b8))
							return _T
						end
						function a2.restoreAll()
							if type(bi) == "function" and type(bh.Originals.Namecall) == "function" then
								_pc(bi, game, "__namecall", bh.Originals.Namecall)
								bh.Originals.Namecall = nil
								bh.Installed.Namecall = _F
							end
							if type(bj) == "function" and type(bh.Originals.KickFn) == "function" and a1 then
								_pc(bj, a1.Kick, bh.Originals.KickFn)
								bh.Originals.KickFn = nil
								bh.Installed.KickFn = _F
							end
							_rs(a5, "__HB_NamecallHooked", nil)
							_rs(a5, "__ZeroAOTR_NamecallHooked", nil)
							for _, b8 in _ip(bh.DisabledConnections) do
								_pc(function()
									b8:Enable()
								end)
							end
							table.clear(bh.DisabledConnections)
							for b8 in _pr(bh.ModuleConns) do
								be(b8)
							end
							if bh.HideNameActive then
								a2.applyHideName(_F)
							end
							local b8 = _rg(a5, "ZeroAOTRDataStop")
							if type(b8) == "function" then
								_pc(b8)
							end
						end
					end
					local b1 = {}
					a2.ODM = b1
					do
						local b2 = {
							"Injured",
							"Injury",
							"Bleeding",
							"BrokenLeg",
							"BrokenArm",
							"Concussed",
							"Stunned",
							"Ragdoll",
							"Disabled",
						}
						local b3 = { "Grabbed", "Trapped", "Caught", "TitanGrab", "Held" }
						function b1.gasPercent()
							local b4 = b0.getLocalCharacter()
							if not b4 then
								return nil
							end
							local b5 = _tn(b4:GetAttribute("GasPercent") or b4:GetAttribute("Gas"))
							if b5 then
								local b6 = _tn(b4:GetAttribute("MaxGas"))
								if b6 and b6 > 0 and b5 <= b6 and b4:GetAttribute("GasPercent") == nil then
									return _mc((b5 / b6) * 100, 0, 100)
								end
								return _mc(b5, 0, 100)
							end
							local b6 = a1 and b4:FindFirstChild("Rig_" .. a1.Name)
							if b6 then
								local b7 = _tn(b6:GetAttribute("GasPercent") or b6:GetAttribute("Gas"))
								if b7 then
									return _mc(b7, 0, 100)
								end
							end
							return nil
						end
						function b1.getBladeCount()
							local b4 = b0.getLocalCharacter()
							if not b4 then
								return nil
							end
							local b5 = _tn(b4:GetAttribute("Blades") or b4:GetAttribute("BladeCount"))
							if b5 then
								return b5
							end
							local b6 = a1 and b4:FindFirstChild("Rig_" .. a1.Name) or b4
							local b7 = nil
							for _, b8 in _ip({ "LeftHand", "RightLowerArm", "LeftLowerArm" }) do
								local b9 = b6:FindFirstChild(b8, _T)
								local b_ = b9 and b9:FindFirstChild("Blades")
								if b_ then
									for _, b in _ip(b_:GetChildren()) do
										local ca = _tn(b.Name)
										local cb = b:GetAttribute("Used")
										if ca and (cb == nil or cb == _F) then
											if not b7 or ca < b7 then
												b7 = ca
											end
										end
									end
								end
							end
							return b7
						end
						function b1.getSpearCount()
							local b4 = b0.getLocalCharacter()
							if not b4 then
								return nil
							end
							local b5 = _tn(b4:GetAttribute("Spears") or b4:GetAttribute("ThunderSpears"))
							if b5 then
								return b5
							end
							local b6 = a1 and b4:FindFirstChild("Rig_" .. a1.Name)
							if b6 then
								local b7 = b6:FindFirstChild("Spears", _T)
								if b7 then
									local b8 = 0
									for _, c in _ip(b7:GetChildren()) do
										if c:GetAttribute("Used") ~= _T then
											b8 += 1
										end
									end
									return b8
								end
							end
							return nil
						end
						function b1.tryRefill(b4, b5, b6)
							local b7 = _ts(b4 or "Blades")
							local b8 = type(b5) == "function" and b5() or nil
							local b9 = bh.REFILL_HOLD[b7] or bh.REFILL_HOLD.Spears or 0.75
							if b7 == "Spears" then
								a3.reloadSpears(_T)
							else
								a3.reloadBlades(_T)
							end
							local b_ = a8() + b9 + 0.65
							local ca = _F
							while a8() < b_ do
								_tkw(0.1)
								local cb = type(b5) == "function" and b5() or nil
								if b8 ~= nil and cb ~= nil and cb > b8 then
									ca = _T
									break
								end
							end
							if not ca and b8 ~= nil then
								bh.AirRefillFails = (bh.AirRefillFails or 0) + 1
								if bh.AirRefillFails >= 3 then
									bh.AirRefillWorks = _F
									if not b6 then
										a_("[Reload] refill from the air didn't work - using stations")
									end
								end
							elseif ca then
								bh.AirRefillWorks = _T
								bh.AirRefillFails = 0
							end
							return ca
						end
						function b1.handleLowGas()
							if not aP("LowGasToggle", _F) then
								return _F
							end
							if bh.Refilling or bh.OnCannon or bh.WavesBusy then
								return _F
							end
							if b0.inLobby() then
								return _F
							end
							local b4 = b1.gasPercent()
							local b5 = _tn(aP("LowGasSlider", 25)) or 25
							if not b4 or b4 >= b5 then
								return _F
							end
							if aP("RefillAtTanksOnly", _F) then
								return _F
							end
							local b6 = b0.getCurrentSlotData(_T)
							local b7 = (b6 and b6.Weapon) or aH.EquipWeaponDropdown or "Blades"
							bh.Refilling = _T
							local ok = b1.tryRefill(b7, b1.gasPercent, _T)
							bh.Refilling = _F
							return ok
						end
						function b1.applyInfiniteGas()
							if not aP("InfGasToggle", _F) then
								return
							end
							local b4 = b0.getLocalCharacter()
							if b4 then
								local b5 = _tn(b4:GetAttribute("MaxGas")) or 100
								if b4:GetAttribute("Gas") ~= nil and _tn(b4:GetAttribute("Gas")) ~= b5 then
									_pc(b4.SetAttribute, b4, "Gas", b5)
								end
								if
									b4:GetAttribute("GasPercent") ~= nil
									and _tn(b4:GetAttribute("GasPercent")) ~= 100
								then
									_pc(b4.SetAttribute, b4, "GasPercent", 100)
								end
							end
							local b5 = bh.ODMTable
							if type(b5) == "table" then
								local b6 = _rg(b5, "MaxGas")
								if type(b6) == "number" then
									_rs(b5, "Gas", b6)
								end
							end
						end
						function b1.applyInfiniteBlades()
							if not aP("InfBladesToggle", _F) then
								return
							end
							local b4 = b0.getLocalCharacter()
							if b4 then
								local b5 = _tn(b4:GetAttribute("MaxBlades")) or 8
								if b4:GetAttribute("Blades") ~= nil and _tn(b4:GetAttribute("Blades")) ~= b5 then
									_pc(b4.SetAttribute, b4, "Blades", b5)
								end
								if b4:GetAttribute("BladeDurability") ~= nil then
									local b6 = _tn(b4:GetAttribute("MaxBladeDurability")) or 100
									if _tn(b4:GetAttribute("BladeDurability")) ~= b6 then
										_pc(b4.SetAttribute, b4, "BladeDurability", b6)
									end
								end
							end
							local b5 = bh.ODMTable
							if type(b5) == "table" then
								local b6 = _rg(b5, "MaxBlades")
								if type(b6) == "number" then
									_rs(b5, "Blades", b6)
								end
								local b7 = _rg(b5, "MaxBladeDurability")
								if type(b7) == "number" then
									_rs(b5, "BladeDurability", b7)
								end
							end
						end
						function b1.applyAntiInjuryAndGrab()
							local b4 = b0.getLocalCharacter()
							if not b4 then
								return
							end
							if aP("AntiInjuryToggle", _F) then
								for _, b5 in _ip(b2) do
									if b4:GetAttribute(b5) == _T then
										_pc(b4.SetAttribute, b4, b5, _F)
									end
								end
								local b5 = b0.getLocalHumanoid()
								if b5 and b5.Health > 0 then
									local st = b5:GetState()
									if
										st == Enum.HumanoidStateType.Ragdoll
										or st == Enum.HumanoidStateType.FallingDown
									then
										_pc(b5.ChangeState, b5, Enum.HumanoidStateType.GettingUp)
									end
								end
							end
							if aP("AutoEscapeToggle", _F) or aP("AntiGrabToggle", _F) then
								local b5 = _F
								for _, b6 in _ip(b3) do
									if b4:GetAttribute(b6) == _T then
										b5 = _T
										_pc(b4.SetAttribute, b4, b6, _F)
									end
								end
								if b5 then
									a3.fireEscapeGrab()
									if a0 then
										_pc(a0.SendKeyEvent, a0, _T, Enum.KeyCode.Space, _F, game)
										_pc(a0.SendKeyEvent, a0, _F, Enum.KeyCode.Space, _F, game)
										_pc(a0.SendKeyEvent, a0, _T, Enum.KeyCode.E, _F, game)
										_pc(a0.SendKeyEvent, a0, _F, Enum.KeyCode.E, _F, game)
									end
								end
							end
							if aP("NoRagdollToggle", _F) then
								local b5 = b0.getLocalHumanoid()
								if b5 and b5.PlatformStand and not aH.AutoKillToggle then
									b5.PlatformStand = _F
								end
							end
						end
						function b1.setNoclip(b4)
							local b5 = b0.getLocalCharacter()
							if not b4 then
								for b6, b7 in _pr(bh.NoclipOrigCollide) do
									if _tf(b6) == "Instance" and b6.Parent and b6:IsA("BasePart") then
										_pc(function()
											b6.CanCollide = b7
										end)
									end
								end
								table.clear(bh.NoclipOrigCollide)
								table.clear(bh.NoclipParts)
								bh.NoclipChar = nil
								return
							end
							if not b5 then
								return
							end
							local b6 = a8()
							if bh.NoclipChar ~= b5 or (b6 - (bh.NoclipScannedAt or 0)) > 1.5 then
								bh.NoclipChar = b5
								bh.NoclipScannedAt = b6
								table.clear(bh.NoclipParts)
								for _, b7 in _ip(b5:GetDescendants()) do
									if b7:IsA("BasePart") then
										if bh.NoclipOrigCollide[b7] == nil then
											bh.NoclipOrigCollide[b7] = b7.CanCollide
										end
										_tin(bh.NoclipParts, b7)
									end
								end
							end
							for _, b7 in _ip(bh.NoclipParts) do
								if _tf(b7) == "Instance" and b7.Parent and b7.CanCollide then
									b7.CanCollide = _F
								end
							end
						end
						function b1.stepWalkSpeed()
							if not aP("WalkSpeedToggle", _F) then
								return
							end
							local b4 = b0.getLocalHumanoid()
							if b4 and b4.Health > 0 then
								local b5 = _mc(_tn(aP("WalkSpeedSlider", 16)) or 16, 1, 500)
								if b4.WalkSpeed ~= b5 then
									b4.WalkSpeed = b5
								end
							end
						end
						function b1.stopMovement()
							if bh.MovingRoot and _tf(bh.MovingRoot) == "Instance" and bh.MovingRoot.Parent then
								_pc(function()
									bh.MovingRoot.AssemblyLinearVelocity = _V3.zero
								end)
							end
							bh.MovingRoot = nil
						end
						function b1.getOccupiedCannon()
							local b4 = b0.getLocalRoot()
							if not b4 then
								return nil
							end
							local b5 = b4:FindFirstChild("Cannon")
							if not b5 or not b5:IsA("Weld") or not b5.Part1 then
								return nil
							end
							local b6 = b5.Part1.Parent
							while b6 do
								if b6:IsA("Model") and b6:HasTag("Cannon") then
									return b6
								end
								b6 = b6.Parent
							end
							return nil
						end
						function b1.napeOf(b4)
							if _tf(b4) ~= "Instance" then
								return nil
							end
							local b5 = b4:FindFirstChild("Hitboxes")
							local b6 = b5 and b5:FindFirstChild("Hit")
							local b7 = (b6 and b6:FindFirstChild("Nape")) or b4:FindFirstChild("Nape", _T)
							if b7 and b7:IsA("BasePart") and b7.Parent then
								return b7
							end
							return b4.PrimaryPart
								or b4:FindFirstChild("HumanoidRootPart")
								or b4:FindFirstChildWhichIsA("BasePart")
						end
						function b1.bossWeakPoints(b4)
							local b5 = {}
							if _tf(b4) ~= "Instance" then
								return b5
							end
							local b6 = b4:FindFirstChild("Hitboxes")
							local b7 = b6 and b6:FindFirstChild("Hit")
							if b7 then
								for _, b8 in _ip(b7:GetChildren()) do
									if b8:IsA("BasePart") and b8.Parent then
										_tin(b5, b8)
									end
								end
							end
							return b5
						end
						function b1.getColossalNape()
							local b4 = workspace:FindFirstChild("Titans")
							local b5 = b4 and b4:FindFirstChild("Colossal_Titan")
							if not b5 then
								return nil
							end
							return b1.napeOf(b5)
						end
						function b1.getAttackTitanTarget()
							local b4 = workspace:FindFirstChild("Titans")
							local b5 = b4 and b4:FindFirstChild("Attack_Titan")
							if not b5 then
								return nil
							end
							local b6 = b5:GetAttribute("State")
							if b6 == "Dead" or b6 == "Down" then
								return nil
							end
							local b7 = b5:FindFirstChildOfClass("Humanoid")
							if b7 and b7.Health <= 0 then
								return nil
							end
							local b8 = b1.bossWeakPoints(b5)
							return b8[1] or b1.napeOf(b5)
						end
						function b1.getWaveHQHealthPercent()
							local b4 = workspace:FindFirstChild("Unclimbable")
							local b5 = b4 and b4:FindFirstChild("Objective")
							local b6 = b5 and b5:FindFirstChild("Waves")
							local b7 = b6 and b6:FindFirstChild("Health")
							if b7 then
								local b8 = _mx(_tn(b7:GetAttribute("Max_Health")) or 100, 1)
								return (_tn(b7.Value) or 0) / b8 * 100
							end
							return nil
						end
						function b1.stepAll(dt)
							b1.applyInfiniteGas()
							b1.applyInfiniteBlades()
							b1.applyAntiInjuryAndGrab()
							b1.stepWalkSpeed()
							if aP("NoclipToggle", _F) then
								b1.setNoclip(_T)
							end
						end
					end
					local b2 = {}
					a2.Interact = b2
					do
						function b2.isOwnCharacterDescendant(b3)
							if _tf(b3) ~= "Instance" then
								return _F
							end
							local b4 = b0.getLocalCharacter()
							if not b4 then
								return _F
							end
							return b3 == b4 or b3:IsDescendantOf(b4)
						end
						function b2.findPath(b3, ...)
							local b4 = b3
							local n = _sl("#", ...)
							for i = 1, n do
								if _tf(b4) ~= "Instance" then
									return nil
								end
								b4 = b4:FindFirstChild(_sl(i, ...))
							end
							return b4
						end
						function b2.posOf(b3)
							if _tf(b3) == "Vector3" then
								return b3
							elseif _tf(b3) == "CFrame" then
								return b3.Position
							elseif _tf(b3) == "Instance" then
								if b2.isOwnCharacterDescendant(b3) then
									return nil
								end
								if b3:IsA("BasePart") then
									return b3.Position
								elseif b3:IsA("Model") then
									local ok, cf = _pc(b3.GetPivot, b3)
									if ok and _tf(cf) == "CFrame" then
										return cf.Position
									end
									return nil
								elseif b3:IsA("Attachment") then
									return b3.WorldPosition
								else
									local bp = b3:FindFirstChildWhichIsA("BasePart", _T)
									if bp then
										return bp.Position
									end
								end
							end
							return nil
						end
						function b2.fireTouchPart(b3)
							local b4 = b0.getLocalRoot()
							if not b4 or _tf(b3) ~= "Instance" then
								return _F
							end
							local b5 = b3:IsA("BasePart") and b3 or b3:FindFirstChildWhichIsA("BasePart", _T)
							if not b5 or type(by) ~= "function" then
								return _F
							end
							_pc(by, b4, b5, 0)
							_tkw()
							_pc(by, b4, b5, 1)
							return _T
						end
						function b2.mountCannonPart(b3, b4)
							local b5 = b0.getLocalRoot()
							if not b5 or _tf(b3) ~= "Instance" then
								return _F
							end
							local b6 = b3:FindFirstChildWhichIsA("BasePart", _T)
							if b6 and type(by) == "function" then
								_pc(by, b5, b6, 0)
								_pc(by, b5, b6, 1)
							end
							local b7 = a8()
							while (a8() - b7) < 1.5 do
								if not b3.Parent or b3:GetAttribute("Occupied") ~= nil then
									break
								end
								b5.AssemblyLinearVelocity = _V3.zero
								if _tf(b4) == "CFrame" then
									b5.CFrame = b4
								elseif b6 then
									b5.CFrame = b6.CFrame
								end
								_tkw()
							end
							return _T
						end
						function b2.fireClickPart(b3)
							if _tf(b3) ~= "Instance" or type(bz) ~= "function" then
								return _F
							end
							local cd = b3:IsA("ClickDetector") and b3 or b3:FindFirstChildWhichIsA("ClickDetector", _T)
							if not cd then
								return _F
							end
							return _pc(bz, cd)
						end
						function b2.firePromptPart(b3)
							if _tf(b3) ~= "Instance" or type(bx) ~= "function" then
								return _F
							end
							local pp = b3:IsA("ProximityPrompt") and b3
								or b3:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not pp then
								return _F
							end
							return _pc(bx, pp)
						end
						function b2.fireButtonSafe(b3)
							if _tf(b3) ~= "Instance" then
								return _F
							end
							local b4, b5 = _pc(function()
								return b3.MouseButton1Click
							end)
							if not b4 or not b5 then
								return _F
							end
							if type(bA) == "function" then
								local b6 = _pc(bA, b5)
								if b6 then
									return _T
								end
							end
							if type(bm) == "function" then
								local b6, b7 = _pc(bm, b5)
								if b6 and type(b7) == "table" and #b7 > 0 then
									for _, b8 in _ip(b7) do
										if b8 and type(b8.Fire) == "function" then
											_pc(b8.Fire, b8)
											return _T
										elseif b8 and type(b8.Function) == "function" then
											_pc(b8.Function)
											return _T
										end
									end
								end
							end
							return _F
						end
						function b2.resolveInterface()
							if not a1 then
								return nil
							end
							local b3 = a1:FindFirstChildOfClass("PlayerGui")
							if b3 then
								local b4 = b3:FindFirstChild("Interface")
								if b4 then
									return b4
								end
							end
							local b4 = b0.getLocalCharacter()
							local b5 = b4 and b4:FindFirstChild("Actor")
							if b5 then
								local b6 = b5:FindFirstChild("Interface", _T)
								if b6 then
									return b6
								end
							end
							return nil
						end
						function b2.visibleScreen(b3)
							local b4 = {}
							local b5 = {}
							local b6 = b2.resolveInterface()
							if b6 then
								_tin(b4, b6)
							end
							if a1 then
								local b7 = a1:FindFirstChildOfClass("PlayerGui")
								if b7 then
									for _, b8 in _ip(b7:GetChildren()) do
										if b8.Name == "Interface" then
											_tin(b4, b8)
										end
									end
								end
							end
							for _, b7 in _ip(b4) do
								if not b5[b7] then
									b5[b7] = _T
									local b8 = b7:FindFirstChild(b3)
									if b8 and b8:IsA("GuiObject") and b8.Visible then
										return b8
									end
								end
							end
							return nil
						end
						function b2.nearestIn(b3, b4)
							local b5 = b0.getLocalRoot()
							if not b5 then
								return nil, math.huge
							end
							local b6 = _tn(b4) or math.huge
							local b7 = nil
							local b8 = {}
							if _tf(b3) == "Instance" then
								b8 = b3:GetChildren()
							elseif type(b3) == "table" then
								b8 = b3
							end
							for _, b9 in _ip(b8) do
								if _tf(b9) == "Instance" and not b2.isOwnCharacterDescendant(b9) then
									local b_ = b9:FindFirstChildOfClass("Humanoid")
									local ca = b_ and b_.Health <= 0
									if not ca then
										local p = b2.posOf(b9)
										if p then
											local d = (p - b5.Position).Magnitude
											if d < b6 then
												b6 = d
												b7 = b9
											end
										end
									end
								end
							end
							return b7, b6
						end
						function b2.bindChattedCommands()
							if not a1 or not a1.Chatted then
								return _F
							end
							bd(
								"LocalChatted",
								a1.Chatted:Connect(function(b3)
									if S.Unloaded or type(b3) ~= "string" then
										return
									end
									local b4 = b3:match("^%s*(.-)%s*$")
									if not b4 or b4:sub(1, 1) ~= "." then
										return
									end
									local b5 = {}
									for b6 in b4:sub(2):gmatch("%S+") do
										_tin(b5, b6)
									end
									local b6 = b5[1] and _slw(b5[1]) or ""
									if b6 == "rejoin" then
										if a2.Server then
											a2.Server.rejoin()
										end
									elseif b6 == "hop" then
										if a2.Server then
											a2.Server.hopSmart(b5[2] or aH.HopTo)
										end
									elseif b6 == "lobby" then
										a3.leaveMission()
										a3.teleportLobby()
									elseif b6 == "pause" then
										for _, b7 in _ip({
											"AutoKillToggle",
											"AutoStartToggle",
											"AutoRaidToggle",
											"AutoWavesToggle",
										}) do
											aH[b7] = _F
											aQ(b7)
											if aE and aE.Options and aE.Options[b7] and aE.Options[b7].SetValue then
												_pc(aE.Options[b7].SetValue, aE.Options[b7], _F)
											end
										end
										b1.stopMovement()
										a9("Katalyst", "Paused all farming loops", 3)
									elseif b6 == "hooks" then
										a2.scanBanRemotes()
										a2.installNamecallHook()
										a2.installKickHook()
										a2.scanAndHookODM(_T)
										a9("Hooks", "Refreshed AOTR hooks & GC scan", 3)
									elseif b6 == "banflag" then
										local b7 = a2.banMarker()
										a9("Ban Flag", "Current status: " .. _ts(b7), 4)
									elseif b6 == "refill" then
										a3.reloadBlades(_T)
										a3.reloadSpears(_T)
									elseif b6 == "status" then
										local b7 = b1.gasPercent()
										local b8 = a2.banMarker()
										a9(
											"AOTR Status",
											_sf(
												"Gas: %s%% | Kicks blocked: %d | Bans blocked: %d | Flag: %s",
												b7 and _ts(_mf(b7)) or "-",
												bh.KicksBlocked,
												bh.BansBlocked,
												_ts(b8)
											),
											5
										)
									end
								end)
							)
							return _T
						end
					end
					local b3 = {}
					local b4 = {}
					local b5 = {}
					a2.Server = b3
					a2.Webhook = b4
					a2.Perf = b5
					do
						local b6 = 17347863
						local b7 = "KatalystHub/AOTR/webhook.txt"
						local b8 = "KatalystHub/AOTR/noreload.txt"
						local b9 = [[
task.spawn(function()
	local g = (type(getgenv) == "function" and getgenv()) or _G
	local loader = rawget(g, "KatalystHubAOTR_Loader")
	if type(loader) == "string" and #loader > 0 then
		local ls = loadstring
		if type(ls) == "function" then
			local fn = ls(loader)
			if type(fn) == "function" then pcall(fn) end
		end
	end
end)
]]
						local function b_(ca)
							if type(bL) == "function" and type(bK) == "function" then
								local ok, cb = _pc(bL, ca)
								if not ok or not cb then
									_pc(bK, ca)
								end
							elseif type(bK) == "function" then
								_pc(bK, ca)
							end
						end
						function b3.syncQueueOnTeleport(ca, cb)
							if ca == _F then
								b_("KatalystHub")
								b_("KatalystHub/AOTR")
								if type(bI) == "function" then
									_pc(bI, b8, "Reload After Teleport is off")
								end
								_rs(a5, "KatalystHubAOTR_Loader", nil)
								bh.LastQueuedLoader = nil
								return _F
							end
							if type(bG) == "function" and type(bJ) == "function" then
								local ok, cc = _pc(bG, b8)
								if ok and cc then
									_pc(bJ, b8)
								end
							end
							local cc = _ts(cb or "")
							if cc:match("^%s*$") then
								return _F
							end
							if type(bF) == "function" and bh.LastQueuedLoader ~= cc then
								_rs(a5, "KatalystHubAOTR_Loader", cc)
								local ce = _sf("getgenv().KatalystHubAOTR_Loader = %q\n", cc) .. b9
								if _pc(bF, ce) then
									bh.LastQueuedLoader = cc
									return _T
								end
							end
							return _F
						end
						function b3.rejoin()
							if not aX or not a1 then
								return _F
							end
							return _pc(aX.TeleportToPlaceInstance, aX, game.PlaceId, game.JobId, a1)
						end
						function b3.hopSmart(ca)
							if not aX or not aY or not a1 then
								return _F
							end
							local cb = (ca == "Fullest" or ca == "Best") and "Desc" or "Asc"
							local cc = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								cb
							)
							local ce = nil
							if type(bE) == "function" then
								local ok, cg = _pc(bE, { Url = cc, Method = "GET" })
								if ok and type(cg) == "table" and type(cg.Body) == "string" then
									ce = cg.Body
								end
							end
							if not ce then
								local ok, cg = _pc(game.HttpGet, game, cc)
								if ok and type(cg) == "string" then
									ce = cg
								end
							end
							if type(ce) ~= "string" then
								a9("Server Hop", "Couldn't fetch server list", 4)
								return _F
							end
							local cg, ch = _pc(aY.JSONDecode, aY, ce)
							if not cg or type(ch) ~= "table" or type(ch.data) ~= "table" then
								a9("Server Hop", "Invalid server response", 4)
								return _F
							end
							local ci = nil
							for _, cj in _ip(ch.data) do
								if
									type(cj) == "table"
									and cj.id ~= game.JobId
									and not bh.ServerBlacklist[cj.id]
									and (_tn(cj.playing) or 0) < (_tn(cj.maxPlayers) or 100)
								then
									if ca == "Lowest Ping" then
										if not ci or (_tn(cj.ping) or 9999) < (_tn(ci.ping) or 9999) then
											ci = cj
										end
									else
										ci = cj
										break
									end
								end
							end
							if ci and ci.id then
								local cj = _pc(aX.TeleportToPlaceInstance, aX, game.PlaceId, ci.id, a1)
								if cj then
									return _T
								end
								bh.ServerBlacklist[ci.id] = _T
							end
							a9("Server Hop", "No other open server found", 4)
							return _F
						end
						function b3.checkPlayerStaffRank(ca)
							if not ca or ca == a1 then
								return 0
							end
							if bh.StaffCache[ca] ~= nil then
								return bh.StaffCache[ca]
							end
							local ok, cb = _pc(ca.GetRankInGroup, ca, b6)
							local cc = (ok and _tn(cb)) or 0
							bh.StaffCache[ca] = cc
							return cc
						end
						function b3.getStaffPresent()
							local ca = {}
							if not aR then
								return ca
							end
							for _, cb in _ip(aR:GetPlayers()) do
								if cb ~= a1 then
									local cc = bh.StaffCache[cb]
									if cc and cc >= 100 then
										_tin(ca, cb.Name)
									end
								end
							end
							return ca
						end
						function b3.setupStaffWatcher()
							if not aR then
								return _F
							end
							local function ca(cb, cc)
								if not cb or cb == a1 then
									return
								end
								_tks(function()
									local ce = b3.checkPlayerStaffRank(cb)
									if ce >= 100 and cc and aP("StaffDetectToggle", _T) then
										local cg = "Staff detected in server: "
											.. cb.Name
											.. " (rank "
											.. _ts(ce)
											.. ")"
										bf(cg)
										a9("Safety Alert", cg, 6)
										b4.queue("Safety Alerts", "Staff Alert", cg, 0xE74C3C)
									end
								end)
							end
							for _, cb in _ip(aR:GetPlayers()) do
								ca(cb, _F)
							end
							bd(
								"StaffAdded",
								aR.PlayerAdded:Connect(function(cb)
									ca(cb, _T)
								end)
							)
							bd(
								"StaffRemoving",
								aR.PlayerRemoving:Connect(function(cb)
									bh.StaffCache[cb] = nil
								end)
							)
							return _T
						end
						function b3.setupTeleportAndErrorWatchers()
							if aX and aX.TeleportInitFailed then
								bd(
									"TeleportFailed",
									aX.TeleportInitFailed:Connect(function(ca, cb, cc)
										if ca == a1 then
											a_("[Teleport] failed: " .. _ts(cb) .. " - " .. _ts(cc))
										end
									end)
								)
							end
							if bT and bT.ErrorMessageChanged then
								bd(
									"GuiErrorWatch",
									bT.ErrorMessageChanged:Connect(function()
										local ca, cb = _pc(function()
											return bT:GetErrorMessage()
										end)
										if ca and type(cb) == "string" and #cb > 0 then
											a_("[Disconnect/Error] " .. cb)
											local cc = aH.HookKinds or {}
											if cc["Disconnects"] then
												b4.queue("Disconnects", "Client Disconnected", cb, 0xE67E22)
											end
										end
									end)
								)
							end
							return _T
						end
						function b4.isValidUrl(ca)
							if type(ca) ~= "string" then
								return _F
							end
							local cb = ca:match("^%s*(.-)%s*$")
							return cb:find("^https://discord%.com/api/webhooks/") ~= nil
								or cb:find("^https://discordapp%.com/api/webhooks/") ~= nil
						end
						function b4.maskName(ca)
							local s = _ts(ca or "")
							if #s <= 2 then
								return s
							end
							return s:sub(1, 2) .. string.rep("*", #s - 2)
						end
						function b4.shownName()
							if not a1 then
								return "Unknown"
							end
							if aH.HookShowName then
								return a1.Name
							end
							return b4.maskName(a1.Name)
						end
						function b4.formatDuration(ca)
							local s = _mx(0, _mf(_tn(ca) or 0))
							local h = _mf(s / 3600)
							local m = _mf((s % 3600) / 60)
							if h > 0 then
								return _sf("%dh %02dm", h, m)
							end
							return _sf("%dm %02ds", m, s % 60)
						end
						function b4.saveAddress(ca)
							local cb = _ts(ca or ""):match("^%s*(.-)%s*$") or ""
							bh.WebhookSession.address = cb
							bh.WebhookSession.status = b4.isValidUrl(cb) and "Ready"
								or "Enter a valid Discord webhook URL"
							b_("KatalystHub")
							b_("KatalystHub/AOTR")
							if type(bI) == "function" then
								_pc(bI, b7, cb)
							end
						end
						function b4.loadSavedAddress()
							if type(bG) == "function" and type(bH) == "function" then
								local ok, ca = _pc(bG, b7)
								if ok and ca then
									local cb, cc = _pc(bH, b7)
									if cb and type(cc) == "string" and b4.isValidUrl(cc) then
										local ce = cc:match("^%s*(.-)%s*$")
										bh.WebhookSession.address = ce
										bh.WebhookSession.status = "Ready"
										if (aH.WebhookUrl or "") == "" then
											aH.WebhookUrl = ce
										end
										return ce
									end
								end
							end
							return nil
						end
						function b4.send(ca, cb, cc, ce)
							local cg = _ts(aH.WebhookUrl or bh.WebhookSession.address or ""):match("^%s*(.-)%s*$")
							if not b4.isValidUrl(cg) or type(bE) ~= "function" or not aY then
								return _F
							end
							local ch = nil
							local ci = _ts(aH.HookDiscordId or ""):match("%d+")
							if ce and ci then
								ch = "<@" .. ci .. ">"
							end
							local cj = {
								content = ch,
								embeds = {
									{
										title = _ts(ca or "Katalyst • AOTR"),
										description = _ts(cb or ""),
										color = _tn(cc) or 0xCF7DE3,
										footer = {
											text = _sf(
												"%s | Uptime %s",
												b4.shownName(),
												b4.formatDuration(os.time() - bh.WebhookSession.startedAt)
											),
										},
									},
								},
							}
							local ck, cl = _pc(aY.JSONEncode, aY, cj)
							if not ck then
								return _F
							end
							local cm = _pc(
								bE,
								{ Url = cg, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = cl }
							)
							return cm
						end
						function b4.queue(ca, cb, cc, ce, cg)
							local ch = aH.HookKinds or {}
							if ca and not ch[ca] and ca ~= "Test" then
								return _F
							end
							_tin(
								bh.WebhookSession.pendingEvents,
								{ title = cb, desc = cc, color = ce or 0xCF7DE3, ping = cg == _T }
							)
							return _T
						end
						function b4.stepPeriodic()
							local ca = bh.WebhookSession
							if #ca.pendingEvents > 0 and (a8() - (ca.lastSentAt or 0)) >= 1.25 then
								local ev = _trm(ca.pendingEvents, 1)
								ca.lastSentAt = a8()
								_tks(b4.send, ev.title, ev.desc, ev.color, ev.ping)
							end
							if a1 then
								local cb = _tn(a1:GetAttribute("Level"))
								if cb and ca.lastLevel and cb > ca.lastLevel then
									local cc = aH.HookKinds or {}
									if cc["Level Ups"] then
										b4.queue("Level Ups", "Level Up!", _sf("Reached Level **%d**", cb), 0x2ECC71)
									end
								end
								if cb then
									ca.lastLevel = cb
								end
							end
							local cb = aH.HookKinds or {}
							local cc = _mx(5, _tn(aH.HookReportEvery) or ca.reportMinutes or 30)
							if cb["Session Report"] and (a8() - (ca.lastReportAt or 0)) >= (cc * 60) then
								ca.lastReportAt = a8()
								local ce = b0.getGold()
								local cg = b0.getGems()
								b4.queue(
									"Session Report",
									"Session Report",
									_sf(
										"Gold: **%s** | Gems: **%s** | Uptime: **%s**",
										_ts(ce),
										_ts(cg),
										b4.formatDuration(os.time() - ca.startedAt)
									),
									0x3498DB
								)
							end
						end
						function b5.applyFocusFps()
							if type(bN) ~= "function" then
								return
							end
							if aP("FpsCapToggle", _F) then
								local ca = _tn(aP("FpsCapSlider", 60)) or 60
								local cb = bh.WindowFocused
								if type(bO) == "function" then
									local ok, cc = _pc(bO)
									if ok then
										cb = cc == _T
									end
								end
								_pc(bN, cb and ca or _mn(ca, 30))
							end
						end
						function b5.setMuteGame(ca)
							if not bW then
								return
							end
							if ca then
								if bh.OrigVolume == nil then
									local ok, cb = _pc(function()
										return bW.RespectFilteringEnabled
									end)
									if ok then
										bh.OrigVolume = cb
									end
								end
								for _, cb in _ip(bW:GetDescendants()) do
									if cb:IsA("Sound") and cb.Playing then
										_pc(function()
											cb.Volume = 0
										end)
									end
								end
							end
						end
						function b5.bindWindowFocusHooks()
							if not aU then
								return _F
							end
							bd(
								"WinFocusGain",
								aU.WindowFocused:Connect(function()
									bh.WindowFocused = _T
									b5.applyFocusFps()
								end)
							)
							bd(
								"WinFocusLoss",
								aU.WindowFocusReleased:Connect(function()
									bh.WindowFocused = _F
									b5.applyFocusFps()
								end)
							)
							return _T
						end
					end
					do
						local b6 = nil
						local b7 = a8()
						local b8 = 0
						local b9 = 0
						if aG and aG.GearTab and type(aG.GearTab.AddGroupbox) == "function" then
							local b_ = ba("InfGasToggle")
								or ba("InfBladesToggle")
								or ba("AntiInjuryToggle")
								or ba("AntiGrabToggle")
								or ba("NoRagdollToggle")
								or ba("NoclipToggle")
								or ba("WalkSpeedToggle")
							if b_ then
								local ca = aG.GearTab:AddGroupbox("ODM Physics & Overrides", "wind")
								if ba("InfGasToggle") then
									ca:AddToggle("InfGasToggle", {
										Text = "Infinite Gas",
										Description = "Keeps ODM gas topped up and blocks gas drain remotes",
										Default = _F,
										Callback = function(v)
											aH.InfGasToggle = v
											if v then
												a2.installNamecallHook()
												a2.scanAndHookODM(_T)
											end
										end,
									})
								end
								if ba("InfBladesToggle") then
									ca:AddToggle("InfBladesToggle", {
										Text = "Infinite Blades",
										Description = "Maintains blade count and durability",
										Default = _F,
										Callback = function(v)
											aH.InfBladesToggle = v
											if v then
												a2.installNamecallHook()
												a2.scanAndHookODM(_T)
											end
										end,
									})
								end
								if ba("AntiInjuryToggle") then
									ca:AddToggle("AntiInjuryToggle", {
										Text = "Anti Injury",
										Description = "Clears injuries and blocks injury remotes",
										Default = _F,
										Callback = function(v)
											aH.AntiInjuryToggle = v
											if v then
												a2.installNamecallHook()
											end
										end,
									})
								end
								if ba("AntiGrabToggle") then
									ca:AddToggle("AntiGrabToggle", {
										Text = "Anti Grab",
										Description = "Immediately breaks titan grabs",
										Default = _F,
										Callback = function(v)
											aH.AntiGrabToggle = v
										end,
									})
								end
								if ba("NoRagdollToggle") then
									ca:AddToggle("NoRagdollToggle", {
										Text = "No Ragdoll",
										Description = "Prevents unintended ragdoll/platform stand lockups",
										Default = _F,
										Callback = function(v)
											aH.NoRagdollToggle = v
										end,
									})
								end
								if ba("NoclipToggle") then
									ca:AddToggle("NoclipToggle", {
										Text = "Noclip",
										Description = "Disables character collision",
										Default = _F,
										Callback = function(v)
											aH.NoclipToggle = v
											if not v then
												b1.setNoclip(_F)
											end
										end,
									})
								end
								if ba("WalkSpeedToggle") then
									ca:AddToggle("WalkSpeedToggle", {
										Text = "Override WalkSpeed",
										Default = _F,
										Callback = function(v)
											aH.WalkSpeedToggle = v
											if not v then
												local cb = b0.getLocalHumanoid()
												if cb then
													cb.WalkSpeed = 16
												end
											end
										end,
									})
								end
								if ba("WalkSpeedSlider") then
									ca:AddSlider("WalkSpeedSlider", {
										Text = "WalkSpeed",
										Default = 32,
										Min = 16,
										Max = 250,
										Decimals = 0,
										Callback = function(v)
											aH.WalkSpeedSlider = _tn(v) or 32
										end,
									})
								end
							end
						end
						if aG and aG.SafetyTab and type(aG.SafetyTab.AddGroupbox) == "function" then
							local b_ = ba("AntiKickToggle")
								or ba("BanGuardToggle")
								or ba("HideNameToggle")
								or ba("StaffDetectToggle")
								or ba("AutoFailsafeToggle")
							if b_ then
								local ca = aG.SafetyTab:AddGroupbox("Hooks, Anti-Kick & Safety", "lock")
								if ba("AntiKickToggle") then
									ca:AddToggle("AntiKickToggle", {
										Text = "Anti Kick",
										Description = "Blocks client-side kick attempts",
										Default = _T,
										Callback = function(v)
											aH.AntiKickToggle = v
											if v then
												a2.installNamecallHook()
												a2.installKickHook()
												a2.disableKickConnections()
											end
										end,
									})
								end
								if ba("BanGuardToggle") then
									ca:AddToggle("BanGuardToggle", {
										Text = "Ban & Anticheat Guard",
										Description = "Filters anticheat telemetry remotes and nil detectors",
										Default = _T,
										Callback = function(v)
											aH.BanGuardToggle = v
											if v then
												a2.scanBanRemotes()
												a2.installNamecallHook()
												a2.scanNilAnticheatModules()
											end
										end,
									})
								end
								if ba("HideNameToggle") then
									ca:AddToggle("HideNameToggle", {
										Text = "Hide Nameplate",
										Default = _F,
										Callback = function(v)
											aH.HideNameToggle = v
											a2.applyHideName(v)
										end,
									})
								end
								if ba("StaffDetectToggle") then
									ca:AddToggle("StaffDetectToggle", {
										Text = "Staff Detection Alerts",
										Default = _T,
										Callback = function(v)
											aH.StaffDetectToggle = v
										end,
									})
								end
								if ba("AutoFailsafeToggle") then
									ca:AddToggle("AutoFailsafeToggle", {
										Text = "Mission Stuck Failsafe",
										Description = "Returns to lobby if mission makes no progress",
										Default = _F,
										Callback = function(v)
											aH.AutoFailsafeToggle = v
											b7 = a8()
										end,
									})
								end
								if ba("FailsafeMinutesSlider") then
									ca:AddSlider("FailsafeMinutesSlider", {
										Text = "Failsafe Timeout (Min)",
										Default = 4,
										Min = 1,
										Max = 15,
										Decimals = 0,
										Callback = function(v)
											aH.FailsafeMinutesSlider = _tn(v) or 4
										end,
									})
								end
								ca:AddButton({
									Text = "Refresh GC & Remote Hooks",
									Callback = function()
										local cb = 0
										for _ in _pr(a3.scanAllRemotes(_T)) do
											cb += 1
										end
										local cc = #a2.scanBanRemotes()
										a2.installNamecallHook()
										a2.installKickHook()
										a2.scanAndHookODM(_T)
										a9("Hooks Refreshed", _sf("Cached %d remotes (%d guarded)", cb, cc), 3)
									end,
								})
								ca:AddButton({
									Text = "Check Ban Flag",
									Callback = function()
										local cb = a2.banMarker()
										a9("Ban Flag", "Status: " .. _ts(cb), 4)
									end,
								})
							end
						end
						bc("AutoReloadToggle", function(v)
							if v then
								a2.scanAndHookODM(_T)
							end
						end)
						bc("InfiniteSpearsToggle", function(v)
							if v then
								a3.reloadSpears(_T)
							end
						end)
						bc("LowGasToggle", function(v)
							if v then
								a2.scanAndHookODM(_F)
							end
						end)
						bc("AutoEscapeToggle", function(v)
							if v then
								a2.installCharacterHooks()
							end
						end)
						bc("WebhookUrl", function(v)
							b4.saveAddress(v)
						end)
						if type(S.StepHooks) == "table" then
							_tin(S.StepHooks, {
								name = "AOTR_Mod01_ODMPhysics",
								fn = function(dt)
									if S.Unloaded then
										return
									end
									b1.stepAll(dt)
								end,
							})
							_tin(S.StepHooks, {
								name = "AOTR_Mod01_PeriodicGuards",
								fn = function()
									if S.Unloaded then
										return
									end
									local b_ = a8()
									if (b_ - b8) >= 0.6 then
										b8 = b_
										if aP("LowGasToggle", _F) then
											aO("LowGas", b1.handleLowGas)
										end
									end
									if (b_ - b9) < 1.0 then
										return
									end
									b9 = b_
									b4.stepPeriodic()
									if aP("AutoFailsafeToggle", _F) and b0.inMission() then
										local ca = workspace:FindFirstChild("Titans")
												and #workspace.Titans:GetChildren()
											or 0
										local cb = _ts(workspace:GetAttribute("Wave") or "")
										local cc = _ts(ca) .. ":" .. cb
										if cc ~= b6 then
											b6 = cc
											b7 = b_
										else
											local ce = _mx(1, _tn(aP("FailsafeMinutesSlider", 4)) or 4)
											if (b_ - b7) >= (ce * 60) then
												b7 = b_
												warn(
													"[Katalyst] no progress in the mission for "
														.. _ts(ce)
														.. " min - returning to Lobby"
												)
												a3.leaveMission()
												a3.teleportLobby()
											end
										end
									else
										b6 = nil
										b7 = b_
									end
								end,
							})
						end
						if type(S.UnloadHooks) == "table" then
							_tin(S.UnloadHooks, function()
								b1.setNoclip(_F)
								b1.stopMovement()
								a2.restoreAll()
							end)
						end
						aO("Mod01.ScanRemotes", function()
							a3.scanAllRemotes(_T)
						end)
						aO("Mod01.BanRemotes", a2.scanBanRemotes)
						aO("Mod01.Namecall", function()
							if aP("AntiKickToggle", _T) or aP("BanGuardToggle", _T) then
								a2.installNamecallHook()
								a2.installKickHook()
							end
						end)
						aO("Mod01.CharHooks", a2.installCharacterHooks)
						aO("Mod01.Chatted", b2.bindChattedCommands)
						aO("Mod01.StaffWatcher", b3.setupStaffWatcher)
						aO("Mod01.ErrorWatchers", b3.setupTeleportAndErrorWatchers)
						aO("Mod01.WindowFocus", b5.bindWindowFocusHooks)
						aO("Mod01.LoadWebhook", b4.loadSavedAddress)
						aO("Mod01.ActorBridge", function()
							_tks(b0.startActorDataBridge)
						end)
					end
				end
			end)()
			if type(aC) == "function" then
				aC(aB)
			end
		end
		do
			local aC = (function()
				return function(aD)
					local aE = aD.Library
					local aF = aD.Window
					local aG = aD.Tabs or {}
					local S = aD.S or {}
					local aH = aD.State or {}
					local aI = aD.Connections or S.Connections or {}
					local aJ = aD.SavedOriginals or {}
					local function aK(aL)
						local ok, aM = _pc(game.GetService, game, aL)
						return ok and aM or nil
					end
					local aL = aD.Players or aK("Players")
					local aM = aD.ReplicatedStorage or aK("ReplicatedStorage")
					local aN = aD.RunService or aK("RunService")
					local aO = aD.UserInputService or aK("UserInputService")
					local aP = aD.CollectionService or aK("CollectionService")
					local aQ = aK("TweenService")
					local aR = aK("GuiService")
					local aS = aD.VirtualUser or aK("VirtualUser")
					local aT = aD.VirtualInputManager or aK("VirtualInputManager")
					local aU = aK("CoreGui")
					local aV = aD.LocalPlayer or (aL and aL.LocalPlayer)
					local aW = aD.safeCall
						or function(aX, fn, ...)
							local ok, aY = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:AOTR:Mod02] " .. _ts(aX) .. ": " .. _ts(aY))
							end
							return ok, aY
						end
					local aX = aD.getFlag
						or function(aY, aZ)
							if type(aH) == "table" and aH[aY] ~= nil then
								return aH[aY]
							end
							local a0 = aE and aE.Flags or {}
							if a0[aY] ~= nil then
								return a0[aY]
							end
							local a1 = aE and aE.Options and aE.Options[aY]
							if type(a1) == "table" and a1.Value ~= nil then
								return a1.Value
							end
							local a2 = aE and aE.Toggles and aE.Toggles[aY]
							if type(a2) == "table" and a2.Value ~= nil then
								return a2.Value
							end
							return aZ
						end
					local aY = aD.clearConnection
						or function(aZ)
							local a0 = aI[aZ]
							if a0 then
								if
									_tf(a0) == "RBXScriptConnection"
									or (type(a0) == "table" and type(a0.Disconnect) == "function")
								then
									_pc(function()
										a0:Disconnect()
									end)
								end
								aI[aZ] = nil
							end
						end
					local function aZ(a0)
						local g = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
						if type(g) == "function" then
							local ok, a1 = _pc(g)
							if ok and type(a1) == "table" and a1[a0] ~= nil then
								return a1[a0]
							end
						end
						local a1 = _rg(_G, a0)
						if a1 ~= nil then
							return a1
						end
						return nil
					end
					local a0 = aD.HooksExt or {}
					local a1 = aD.RemotesExt or {}
					local a2 = a1.GameData
					local a3 = a0.ODM
					local a4 = a0.HState
					local a5 = aD.TitanFarmExt or {}
					aD.TitanFarmExt = a5
					local a6 = {}
					local function a7(a8)
						if a8 then
							_tin(a6, a8)
						end
						return a8
					end
					local function a8(a9)
						local a_ = aE and aE.Options
						local ba = aE and aE.Toggles
						if a_ and a_[a9] ~= nil then
							return _F
						end
						if ba and ba[a9] ~= nil then
							return _F
						end
						return _T
					end
					local function a9()
						return os.clock()
					end
					local function a_()
						if aV and _tf(aV.Character) == "Instance" and aV.Character.Parent then
							return aV.Character
						end
						return nil
					end
					local function ba()
						local bc = a_()
						if not bc then
							return nil
						end
						local bd = bc:FindFirstChild("HumanoidRootPart")
						if bd and bd:IsA("BasePart") then
							return bd
						end
						local be = bc.PrimaryPart
						if be and be:IsA("BasePart") then
							return be
						end
						return nil
					end
					local function bc()
						local bd = a_()
						if not bd then
							return nil
						end
						return bd:FindFirstChildOfClass("Humanoid")
					end
					local function bd(be)
						local bf = be or a_()
						if _tf(bf) ~= "Instance" or not bf.Parent then
							return nil
						end
						local bh = bf:FindFirstChildOfClass("Humanoid")
						if not bh or bh.Health <= 0 then
							return nil
						end
						local bi = bf:FindFirstChild("HumanoidRootPart") or bf.PrimaryPart
						if bi and bi:IsA("BasePart") and bi.Parent then
							return bi
						end
						return nil
					end
					local function be(...)
						if type(a1.postRemote) == "function" then
							return a1.postRemote(...)
						elseif type(aD.postRemote) == "function" then
							return aD.postRemote(...)
						end
						return _F
					end
					local function bf(...)
						if type(a1.getRemote) == "function" then
							return a1.getRemote(...)
						elseif type(aD.getRemote) == "function" then
							return aD.getRemote(...)
						end
						return _F, nil
					end
					local function bh(bi, bj)
						if not aT then
							return _F
						end
						local ok = aW("Mod02.TapKey." .. _ts(bi), function()
							aT:SendKeyEvent(_T, bi, _F, game)
							if bj and bj > 0 then
								_tkw(bj)
							end
							aT:SendKeyEvent(_F, bi, _F, game)
						end)
						return ok
					end
					local bi = {
						Running = _F,
						Alive = _T,
						AutoFarmConfig = {
							HitAll = _F,
							MaxHitTargets = 32,
							BossDamage = 1,
							HeightOffset = 14,
							FloatHeight = 250,
							MoveSpeed = 150,
							MovementMode = "Hover",
							AttackCooldown = 0.85,
							BladeSwingTime = 0.1,
							TitanScanInterval = 0.05,
							TargetPriority = "Nearest",
							HumanizedTiming = _F,
						},
						MasteryFarmConfig = { Enabled = _F, Mode = "Blades", LastSwitchAt = 0 },
						Stall = { UseMinutes = _F, Minutes = 0, UseSeconds = _F, Seconds = 0, StartedAt = nil, Wave = nil },
						Retreat = { Gas = _F, GasAt = 25, Health = _F, HealthAt = 35, Active = _F, Reason = nil },
						Refill = {
							Refilling = _F,
							AirRefillWorks = nil,
							AirRefillFails = 0,
							RefillResultsUp = _F,
							LastRefillAt = 0,
							LastStationScanAt = 0,
							CachedStations = {},
							ActiveStation = nil,
							REFILL_HOLD = { Blades = 0.75, Spears = 0.85, Gas = 0.75 },
						},
						NativeSwing = {
							RemoteSwing = _F,
							RemoteSwingReason = "",
							InputSwingWorks = nil,
							InputSwingFails = 0,
							LastSwingAt = 0,
							SwingGap = 0.45,
							LastProbeAt = 0,
						},
						Spear = {
							SpearExtra = 0,
							LastBossHP = nil,
							LastBossModel = nil,
							LastSpearAt = 0,
							SafeDistance = 18,
							SpearSkillSwap = { ["1"] = "1", ["2"] = "2", ["3"] = "3", ["4"] = "4" },
						},
						Shifter = {
							ActiveForm = nil,
							TransformedAt = 0,
							LastAttemptAt = 0,
							LastSkillAt = 0,
							SkillIndex = 1,
							FormCooldown = 45,
						},
						Hitbox = { OriginalProps = {}, ModifiedParts = {}, LastApplyAt = 0 },
						Movement = {
							BodyVelocity = nil,
							BodyGyro = nil,
							ActiveTween = nil,
							MovingRoot = nil,
							OrbitAngle = 0,
							LastMoveAt = 0,
							LastTargetPos = nil,
						},
						Escape = { LastEscapeAt = 0, EscapeCount = 0, LastLaunchAt = 0 },
						Streak = { LastResetAt = 0, LastStreakVal = 0 },
						World = {
							KeptMap = {},
							KeepMap = {
								Refill = _T,
								Supply = _T,
								Station = _T,
								Floor = _T,
								Ground = _T,
								Baseplate = _T,
								Terrain = _T,
								HQ = _T,
								Cannon = _T,
								Cannons = _T,
							},
							LastMapSweepAt = 0,
							LastSkipAt = 0,
						},
						Stats = {
							StartedAt = a9(),
							Swings = 0,
							HitsPerSwing = 0,
							KillsEstimate = 0,
							LastTitanCount = 0,
							SpearsFired = 0,
							Refills = 0,
							Escapes = 0,
							LastTargetName = "None",
							LastTargetDist = 0,
							LastAction = "Idle",
						},
						StatusGui = nil,
						StatusLabels = {},
						LastTargetModel = nil,
						LastTargetPart = nil,
						LastScanAt = 0,
						LastSkillAt = 0,
						LastStatusTickAt = 0,
						LastStreakCheckAt = 0,
						LastMasteryCheckAt = 0,
					}
					a5.TFState = bi
					a5.getCharacter = a_
					a5.getRoot = ba
					a5.getHumanoid = bc
					a5.livingRoot = bd
					do
						local bj = nil
						local bk = nil
						local bl = _F
						local bm = 0
						local bn = 0
						function a5.inLobby()
							if a2 and type(a2.inLobby) == "function" then
								return a2.inLobby()
							end
							return game.PlaceId == 13379208636 or game.PlaceId == 14916516914
						end
						function a5.inMenu()
							if a2 and type(a2.inMenu) == "function" then
								return a2.inMenu()
							end
							return game.PlaceId == 13379208636
						end
						function a5.inMission()
							if a2 and type(a2.inMission) == "function" then
								return a2.inMission()
							end
							return not a5.inLobby() and not a5.inMenu()
						end
						function a5.inWaves()
							if a2 and type(a2.inWaves) == "function" then
								return a2.inWaves()
							end
							return _ts(workspace:GetAttribute("Gamemode") or "") == "Waves"
						end
						function a5.inRaids()
							if a2 and type(a2.inRaids) == "function" then
								return a2.inRaids()
							end
							return _ts(workspace:GetAttribute("Gamemode") or "") == "Raids"
						end
						function a5.getNativeActor()
							if a4 and _tf(a4.NativeActor) == "Instance" and a4.NativeActor.Parent then
								return a4.NativeActor
							end
							local bo = aZ("getactors")
							if type(bo) == "function" then
								local ok, bq = _pc(bo)
								if ok and type(bq) == "table" then
									local br = a_()
									local ps = aV and aV:FindFirstChild("PlayerScripts")
									for _, bs in _ip(bq) do
										if _tf(bs) == "Instance" and bs.Parent then
											if br and bs:IsDescendantOf(br) then
												return bs
											end
											if ps and bs.Name == "Actor" and bs:IsDescendantOf(ps) then
												return bs
											end
										end
									end
								end
							end
							return nil
						end
						function a5.getLoadoutStats()
							local bo = a_()
							if not bo then
								return nil
							end
							if bk == bo and type(bj) == "table" then
								return bj
							end
							if not bl and a9() >= bm and bn < 4 then
								if a2 and type(a2.call) == "function" then
									bl = _T
									bn += 1
									local ok, bq = _pc(
										a2.call,
										[[return function(h)
						local L = h.Loadout
						if type(L) ~= "table" then return nil end
						local out = {}
						out.Weapon = L.Weapon
						if type(L.Stats) == "table" then
							for k, v in pairs(L.Stats) do
								out[k] = v
							end
						end
						if type(h.ODM) == "table" then
							out.Blast_Radius = out.Blast_Radius or h.ODM.Blast_Radius
							out.ODM_Range = out.ODM_Range or h.ODM.Range or h.ODM.ODM_Range
						end
						return out
					end]],
										{},
										3
									)
									bl = _F
									if ok and type(bq) == "table" then
										bk = bo
										bj = bq
										bn = 0
										return bj
									end
									bm = a9() + 2.0
								end
							end
							local bq = {
								Weapon = aH.EquipWeaponDropdown or "Blades",
								Blast_Radius = _tn(bo:GetAttribute("Blast_Radius")) or 30,
								ODM_Range = _tn(bo:GetAttribute("ODM_Range")) or 200,
							}
							return bq
						end
						function a5.getBlastAndODMRange()
							local bo = a5.getNativeActor()
							local bq = nil
							local br = nil
							if bo then
								local bs = _tn(bo:GetAttribute("__HB_BlastRadius"))
									or _tn(bo:GetAttribute("Blast_Radius"))
								local bt = _tn(bo:GetAttribute("__HB_ODMRange")) or _tn(bo:GetAttribute("ODM_Range"))
								if bs and bs > 0 then
									bq = bs
								end
								if bt and bt > 0 then
									br = bt
								end
							end
							if not bq or not br then
								local bs = a5.getLoadoutStats()
								if type(bs) == "table" then
									if not bq then
										local b = _tn(bs.Blast_Radius)
										if b and b > 0 then
											bq = b
										end
									end
									if not br then
										local r = _tn(bs.ODM_Range)
										if r and r > 0 then
											br = r
										end
									end
								end
							end
							return bq or 30, br or 200
						end
						function a5.getRigPartsAndAnimator()
							local bo = a_()
							if not bo then
								return nil, nil, {}
							end
							local bq = aV and bo:FindFirstChild("Rig_" .. aV.Name)
							if not bq then
								for _, br in _ip(bo:GetChildren()) do
									if br:IsA("Model") and br.Name:find("^Rig_") then
										bq = br
										break
									end
								end
							end
							local br = nil
							if bq then
								local bs = bq:FindFirstChild("LeftHand", _T)
								if bs then
									local bt = bs:FindFirstChildWhichIsA("Beam", _T) or bs:FindFirstChild("Blades", _T)
									if bt and (bt:IsA("Beam") or bt:IsA("BasePart") or bt:IsA("Folder")) then
										br = bt
									end
								end
							end
							local bs = bo:FindFirstChildOfClass("Humanoid")
							local bt = bs and bs:FindFirstChildOfClass("Animator") or nil
							local bu = {}
							if bt then
								local ok, bw = _pc(bt.GetPlayingAnimationTracks, bt)
								if ok and type(bw) == "table" then
									for _, bx in _ip(bw) do
										bu[bx] = _T
									end
								end
							end
							return br, bt, bu
						end
						function a5.resolveInterface()
							if a0 and a0.Interact and type(a0.Interact.resolveInterface) == "function" then
								return a0.Interact.resolveInterface()
							end
							local pg = aV and aV:FindFirstChild("PlayerGui")
							if pg then
								local bo = pg:FindFirstChild("Interface")
								if bo then
									return bo
								end
							end
							local bo = a_()
							local bq = bo and bo:FindFirstChild("Actor")
							if bq then
								local br = bq:FindFirstChild("Interface", _T)
								if br then
									return br
								end
							end
							return pg and pg:FindFirstChild("Interface", _T) or nil
						end
						function a5.getHUDMain()
							local bo = a5.resolveInterface()
							local bq = bo and bo:FindFirstChild("HUD")
							return bq and bq:FindFirstChild("Main") or nil
						end
						function a5.getRefillResultsUI()
							local bo = a5.resolveInterface()
							if not bo then
								return nil
							end
							local bq = bo:FindFirstChild("Refill") or bo:FindFirstChild("Results")
							if bq and bq:IsA("GuiObject") then
								return bq
							end
							return nil
						end
						function a5.getWeaponType()
							if bi.MasteryFarmConfig.Enabled then
								local bo = _ts(aX("MasteryModeDropdown", bi.MasteryFarmConfig.Mode or "Blades"))
								if bo == "Thunder Spears" then
									return "Spears"
								elseif bo == "Blades" then
									return "Blades"
								elseif bo == "Balanced" then
									local bq = a2
										and type(a2.getCurrentSlotData) == "function"
										and a2.getCurrentSlotData(_T)
									if type(bq) == "table" and bq.Weapon then
										return bq.Weapon == "Thunder Spears" and "Spears" or _ts(bq.Weapon)
									end
									if (bi.Stats.Swings % 20) >= 10 then
										return "Spears"
									end
									return "Blades"
								end
							end
							local bo = a_()
							if bo then
								local bq = bo:GetAttribute("Weapon")
								if type(bq) == "string" and bq ~= "" then
									if bq:lower():find("spear") then
										return "Spears"
									end
									return "Blades"
								end
								if bo:FindFirstChild("Spears", _T) and not bo:FindFirstChild("Blades", _T) then
									return "Spears"
								end
							end
							local bq = _ts(aX("EquipWeaponDropdown", "Blades"))
							if bq:lower():find("spear") then
								return "Spears"
							end
							return "Blades"
						end
						function a5.getGasPercent()
							if a3 and type(a3.gasPercent) == "function" then
								local bo = a3.gasPercent()
								if bo ~= nil then
									return bo
								end
							end
							local bo = a_()
							if not bo then
								return nil
							end
							local bq = _tn(bo:GetAttribute("GasPercent") or bo:GetAttribute("Gas"))
							if bq then
								local br = _tn(bo:GetAttribute("MaxGas"))
								if br and br > 0 and bq <= br and bo:GetAttribute("GasPercent") == nil then
									return _mc((bq / br) * 100, 0, 100)
								end
								return _mc(bq, 0, 100)
							end
							local br = a5.getHUDMain()
							local bs = br and br:FindFirstChild("Gas", _T)
							if bs and bs:IsA("GuiObject") then
								return _mc(bs.Size.X.Scale * 100, 0, 100)
							end
							return nil
						end
						function a5.getBladeCount()
							if a3 and type(a3.getBladeCount) == "function" then
								local bo = a3.getBladeCount()
								if bo ~= nil then
									return bo
								end
							end
							local bo = a_()
							if not bo then
								return nil
							end
							local bq = _tn(bo:GetAttribute("Blades") or bo:GetAttribute("BladeCount"))
							if bq then
								return bq
							end
							local br = aV and bo:FindFirstChild("Rig_" .. aV.Name) or bo
							local bs = nil
							for _, bt in _ip({ "LeftHand", "RightLowerArm", "LeftLowerArm" }) do
								local bu = br:FindFirstChild(bt, _T)
								local bw = bu and bu:FindFirstChild("Blades")
								if bw then
									for _, b in _ip(bw:GetChildren()) do
										local bx = _tn(b.Name)
										local by = b:GetAttribute("Used")
										if bx and (by == nil or by == _F) then
											if not bs or bx < bs then
												bs = bx
											end
										end
									end
								end
							end
							return bs
						end
						function a5.getBladeDurability()
							local bo = a_()
							if not bo then
								return nil
							end
							local bq = _tn(bo:GetAttribute("BladeDurability") or bo:GetAttribute("Durability"))
							if bq then
								local br = _tn(bo:GetAttribute("MaxBladeDurability")) or 100
								if br > 0 and bq <= br then
									return _mc((bq / br) * 100, 0, 100)
								end
								return _mc(bq, 0, 100)
							end
							return nil
						end
						function a5.getSpearCount()
							if a3 and type(a3.getSpearCount) == "function" then
								local bo = a3.getSpearCount()
								if bo ~= nil then
									return bo
								end
							end
							local bo = a_()
							if not bo then
								return nil
							end
							local bq = _tn(bo:GetAttribute("Spears") or bo:GetAttribute("ThunderSpears"))
							if bq then
								return bq
							end
							local br = a5.getHUDMain()
							local bs = br and br:FindFirstChild("Top")
							local bt = (bs and bs:FindFirstChild("Spears", _T))
								or (br and br:FindFirstChild("Spears", _T))
							if bt and bt:IsA("TextLabel") then
								local n = _tn(bt.Text:match("(%d+)"))
								if n then
									return n
								end
							end
							return nil
						end
						function a5.getCurrentStreak()
							local bo = a_()
							if bo then
								local bq = _tn(
									bo:GetAttribute("Streak")
										or bo:GetAttribute("KillStreak")
										or bo:GetAttribute("Combo")
								)
								if bq then
									return bq
								end
							end
							if aV then
								local bq = _tn(aV:GetAttribute("Streak") or aV:GetAttribute("KillStreak"))
								if bq then
									return bq
								end
							end
							local bq = a5.getHUDMain()
							if bq then
								for _, br in _ip(bq:GetDescendants()) do
									if
										br:IsA("TextLabel")
										and (br.Name:lower():find("streak") or br.Name:lower():find("combo"))
									then
										local n = _tn(br.Text:match("(%d+)"))
										if n then
											return n
										end
									end
								end
							end
							return 0
						end
					end
					do
						local bj = {
							["Nearest"] = {
								Colossal = 0,
								AttackTitan = 0,
								FemaleTitan = 0,
								ArmoredTitan = 0,
								Boss = 0,
								Abnormal = 0,
								Crawler = 0,
								Normal = 0,
							},
							["Bosses First"] = {
								Colossal = -5000,
								AttackTitan = -4500,
								FemaleTitan = -4500,
								ArmoredTitan = -4500,
								Boss = -4000,
								Abnormal = -50,
								Crawler = -25,
								Normal = 0,
							},
							["Abnormals First"] = {
								Colossal = -200,
								AttackTitan = -200,
								FemaleTitan = -200,
								ArmoredTitan = -200,
								Boss = -150,
								Abnormal = -1000,
								Crawler = -200,
								Normal = 0,
							},
							["Crawlers First"] = {
								Colossal = -100,
								AttackTitan = -100,
								FemaleTitan = -100,
								ArmoredTitan = -100,
								Boss = -80,
								Abnormal = -50,
								Crawler = -1000,
								Normal = 0,
							},
							["Lowest HP"] = {
								Colossal = 0,
								AttackTitan = 0,
								FemaleTitan = 0,
								ArmoredTitan = 0,
								Boss = 0,
								Abnormal = 0,
								Crawler = 0,
								Normal = 0,
							},
						}
						local bk = {
							Colossal = 12,
							AttackTitan = 10,
							FemaleTitan = 8,
							ArmoredTitan = 8,
							Boss = 8,
							Abnormal = 4,
							Crawler = -4,
							Normal = 0,
						}
						function a5.isTitanAlive(bl)
							if _tf(bl) ~= "Instance" or not bl.Parent or not bl:IsA("Model") then
								return _F
							end
							local bm = _ts(bl:GetAttribute("State") or "")
							if bm == "Dead" or bm == "Down" or bl:GetAttribute("Dead") == _T then
								return _F
							end
							local bn = bl:FindFirstChildOfClass("Humanoid")
							if bn and bn.Health <= 0 then
								return _F
							end
							return _T
						end
						function a5.classifyTitan(bl)
							if _tf(bl) ~= "Instance" then
								return "Normal"
							end
							local bm = bl.Name:lower()
							local bn = _ts(
								bl:GetAttribute("Type")
									or bl:GetAttribute("TitanType")
									or bl:GetAttribute("Variant")
									or ""
							):lower()
							if bm:find("colossal") or bn:find("colossal") then
								return "Colossal"
							end
							if bm:find("attack") or bn:find("attack") then
								return "AttackTitan"
							end
							if bm:find("female") or bn:find("female") then
								return "FemaleTitan"
							end
							if bm:find("armored") or bn:find("armored") then
								return "ArmoredTitan"
							end
							if bl:GetAttribute("Boss") == _T or bm:find("boss") or bn:find("boss") then
								return "Boss"
							end
							if bl:GetAttribute("Crawler") == _T or bm:find("crawler") or bn:find("crawler") then
								return "Crawler"
							end
							if bl:GetAttribute("Abnormal") == _T or bm:find("abnormal") or bn:find("abnormal") then
								return "Abnormal"
							end
							local bo = bl:FindFirstChildOfClass("Humanoid")
							if bo then
								if bo.WalkSpeed >= 26 then
									return "Abnormal"
								end
								if bo.HipHeight > 0 and bo.HipHeight < 4.5 then
									return "Crawler"
								end
							end
							return "Normal"
						end
						function a5.getNapePart(bl)
							if _tf(bl) ~= "Instance" or not bl.Parent then
								return nil
							end
							local bm = bl:FindFirstChild("Hitboxes")
							local bn = bm and bm:FindFirstChild("Hit")
							local bo = (bn and bn:FindFirstChild("Nape")) or bl:FindFirstChild("Nape", _T)
							if bo and bo:IsA("BasePart") and bo.Parent then
								return bo
							end
							if bl.PrimaryPart and bl.PrimaryPart:IsA("BasePart") then
								return bl.PrimaryPart
							end
							local bq = bl:FindFirstChild("HumanoidRootPart")
							if bq and bq:IsA("BasePart") then
								return bq
							end
							return bl:FindFirstChildWhichIsA("BasePart")
						end
						function a5.getBossWeakPoints(bl)
							local bm = {}
							if _tf(bl) ~= "Instance" or not bl.Parent then
								return bm
							end
							local bn = bl:FindFirstChild("Hitboxes")
							local bo = bn and bn:FindFirstChild("Hit")
							if bo then
								for _, bq in _ip(bo:GetChildren()) do
									if bq:IsA("BasePart") and bq.Parent then
										if bq:GetAttribute("Broken") ~= _T and bq:GetAttribute("Destroyed") ~= _T then
											_tin(bm, bq)
										end
									end
								end
							end
							if #bm == 0 then
								for _, bq in _ip({ "Nape", "Eyes", "LeftAnkle", "RightAnkle", "Tendon", "Weakpoint" }) do
									local br = bl:FindFirstChild(bq, _T)
									if br and br:IsA("BasePart") and br.Parent then
										_tin(bm, br)
									end
								end
							end
							return bm
						end
						function a5.getEyeParts(bl)
							local bm = {}
							if _tf(bl) ~= "Instance" then
								return bm
							end
							local bn = bl:FindFirstChild("Hitboxes")
							local bo = bn and bn:FindFirstChild("Hit")
							if bo then
								for _, bq in _ip(bo:GetChildren()) do
									if bq:IsA("BasePart") and bq.Name:lower():find("eye") then
										_tin(bm, bq)
									end
								end
							end
							return bm
						end
						function a5.collectTitanModels()
							local bl = {}
							local bm = {}
							for _, bn in _ip({ "Titans", "Enemies", "NPCs" }) do
								local bo = workspace:FindFirstChild(bn)
								if bo then
									for _, bq in _ip(bo:GetChildren()) do
										if bq:IsA("Model") and not bm[bq] and a5.isTitanAlive(bq) then
											if
												bn == "Titans"
												or bq:FindFirstChild("Hitboxes")
												or bq:FindFirstChild("Nape", _T)
											then
												bm[bq] = _T
												_tin(bl, bq)
											end
										end
									end
								end
							end
							return bl
						end
						function a5.countTouchableTitans()
							local bl = workspace:FindFirstChild("Titans")
							if not bl then
								return 0
							end
							local bm = 0
							for _, bn in _ip(bl:GetChildren()) do
								if bn:IsA("Model") then
									local bo = bn:FindFirstChildOfClass("Humanoid")
									local bq = bn:FindFirstChild("Hitboxes")
									local br = bq and bq:FindFirstChild("Hit")
									local bs = br and br:FindFirstChild("Nape")
									if bo and bo.Health > 0 and bs and bs:IsA("BasePart") and bs.CanTouch then
										bm += 1
									end
								end
							end
							return bm
						end
						function a5.selectTarget(bl)
							local bm = ba()
							if not bm then
								return nil, nil, math.huge, "Normal", {}
							end
							local bn = a5.collectTitanModels()
							local bo =
								_ts(bl or aX("TargetPriorityDropdown", bi.AutoFarmConfig.TargetPriority or "Nearest"))
							if aX("WavesBossToggle", _F) then
								bo = "Bosses First"
							end
							local bq = bj[bo] or bj.Nearest
							local br = nil
							local bs = nil
							local bt = math.huge
							local bu = math.huge
							local bw = "Normal"
							local bx = {}
							for _, by in _ip(bn) do
								local bz = a5.classifyTitan(by)
								local bA = (
									bz == "Boss"
									or bz == "Colossal"
									or bz == "AttackTitan"
									or bz == "FemaleTitan"
									or bz == "ArmoredTitan"
								)
								local bB = bA and a5.getBossWeakPoints(by) or {}
								local bC = bB[1] or a5.getNapePart(by)
								if aX("ColossalBlindToggle", _F) and not bA then
									local bD = a5.getEyeParts(by)
									if bD[1] then
										bC = bD[1]
									end
								end
								if bC and bC:IsA("BasePart") then
									local bD = (bC.Position - bm.Position).Magnitude
									local bE = (bC.CanTouch == _F) and 120 or 0
									local bF = bD + (bq[bz] or 0) + bE
									if bo == "Lowest HP" then
										local bG = by:FindFirstChildOfClass("Humanoid")
										if bG and bG.MaxHealth > 0 then
											bF = (bG.Health / bG.MaxHealth) * 500 + bD * 0.25 + bE
										end
									end
									if by == bi.LastTargetModel then
										bF -= 8
									end
									if bF < bu then
										bu = bF
										bt = bD
										br = by
										bs = bC
										bw = bz
										bx = bB
									end
								end
							end
							bi.LastTargetModel = br
							bi.LastTargetPart = bs
							return br, bs, bt, bw, bx
						end
						function a5.getVariantHeightBonus(bl)
							return bk[bl] or 0
						end
						function a5.restoreAllHitboxes()
							for bl, bm in _pr(bi.Hitbox.OriginalProps) do
								if _tf(bl) == "Instance" and bl.Parent and bl:IsA("BasePart") then
									_pc(function()
										bl.Size = bm.Size
										bl.Transparency = bm.Transparency
										bl.CanCollide = bm.CanCollide
										bl.Massless = bm.Massless
									end)
								end
							end
							table.clear(bi.Hitbox.OriginalProps)
							table.clear(bi.Hitbox.ModifiedParts)
						end
						function a5.applyHitboxModifier(bl, bm, bn)
							if not aX("NapeExpandToggle", _F) then
								if next(bi.Hitbox.OriginalProps) ~= nil then
									a5.restoreAllHitboxes()
								end
								return
							end
							local bo = _mc(_tn(aX("NapeExpandSlider", 2.0)) or 2.0, 1.0, 8.0)
							if
								bn == "Boss"
								or bn == "Colossal"
								or bn == "AttackTitan"
								or bn == "FemaleTitan"
								or bn == "ArmoredTitan"
							then
								local bq = _tn(aX("BossWeakpointScaleSlider", bo)) or bo
								bo = _mc(bq, 1.0, 8.0)
							end
							local bq = {}
							if bm and bm:IsA("BasePart") then
								_tin(bq, bm)
							end
							if bl then
								local br = a5.getNapePart(bl)
								if br and br ~= bm then
									_tin(bq, br)
								end
							end
							for _, br in _ip(bq) do
								if _tf(br) == "Instance" and br.Parent then
									local bs = bi.Hitbox.OriginalProps[br]
									if not bs then
										bs = {
											Size = br.Size,
											Transparency = br.Transparency,
											CanCollide = br.CanCollide,
											Massless = br.Massless,
										}
										bi.Hitbox.OriginalProps[br] = bs
									end
									local bt = _vn(
										_mc(bs.Size.X * bo, bs.Size.X, 45),
										_mc(bs.Size.Y * bo, bs.Size.Y, 45),
										_mc(bs.Size.Z * bo, bs.Size.Z, 45)
									)
									if (br.Size - bt).Magnitude > 0.05 then
										_pc(function()
											br.Size = bt
											br.CanCollide = _F
											br.Massless = _T
										end)
									end
									bi.Hitbox.ModifiedParts[br] = _T
								end
							end
						end
					end
					do
						function a5.cleanupMovement()
							aY("AutoKillLoop")
							local mv = bi.Movement
							if mv.ActiveTween then
								_pc(function()
									mv.ActiveTween:Cancel()
								end)
								mv.ActiveTween = nil
							end
							if mv.BodyVelocity and _tf(mv.BodyVelocity) == "Instance" and mv.BodyVelocity.Parent then
								_pc(mv.BodyVelocity.Destroy, mv.BodyVelocity)
							end
							if mv.BodyGyro and _tf(mv.BodyGyro) == "Instance" and mv.BodyGyro.Parent then
								_pc(mv.BodyGyro.Destroy, mv.BodyGyro)
							end
							mv.BodyVelocity = nil
							mv.BodyGyro = nil
							if aJ.HoverBV and _tf(aJ.HoverBV) == "Instance" and aJ.HoverBV.Parent then
								_pc(aJ.HoverBV.Destroy, aJ.HoverBV)
							end
							if aJ.HoverBG and _tf(aJ.HoverBG) == "Instance" and aJ.HoverBG.Parent then
								_pc(aJ.HoverBG.Destroy, aJ.HoverBG)
							end
							aJ.HoverBV = nil
							aJ.HoverBG = nil
							if mv.MovingRoot and _tf(mv.MovingRoot) == "Instance" and mv.MovingRoot.Parent then
								_pc(function()
									mv.MovingRoot.AssemblyLinearVelocity = _V3.zero
								end)
							end
							mv.MovingRoot = nil
							if a3 and type(a3.stopMovement) == "function" then
								_pc(a3.stopMovement)
							end
							if a3 and type(a3.setNoclip) == "function" and not aX("NoclipToggle", _F) then
								_pc(a3.setNoclip, _F)
							end
							local bj = bc()
							if bj then
								bj.PlatformStand = _F
							end
						end
						function a5.ensureHoverPhysics(bj)
							local mv = bi.Movement
							if not mv.BodyVelocity or mv.BodyVelocity.Parent ~= bj then
								if mv.BodyVelocity and mv.BodyVelocity.Parent then
									_pc(mv.BodyVelocity.Destroy, mv.BodyVelocity)
								end
								local bv = _iw("BodyVelocity")
								bv.Name = "ZeroHoverBV"
								bv.MaxForce = _vn(1e5, 1e5, 1e5)
								bv.P = 12500
								bv.Velocity = _V3.zero
								bv.Parent = bj
								mv.BodyVelocity = bv
								aJ.HoverBV = bv
							end
							if not mv.BodyGyro or mv.BodyGyro.Parent ~= bj then
								if mv.BodyGyro and mv.BodyGyro.Parent then
									_pc(mv.BodyGyro.Destroy, mv.BodyGyro)
								end
								local bg = _iw("BodyGyro")
								bg.Name = "ZeroHoverBG"
								bg.MaxTorque = _vn(1e5, 1e5, 1e5)
								bg.P = 8e4
								bg.D = 1200
								bg.CFrame = bj.CFrame
								bg.Parent = bj
								mv.BodyGyro = bg
								aJ.HoverBG = bg
							end
							mv.MovingRoot = bj
						end
						function a5.computeApproachPoint(bj, bk, bl, dt)
							local bm = bk.Position
							local bn = _tn(aX("FloatHeightSlider", 250)) or 250
							local bo = _mc(bn * 0.055, 6, 22) + a5.getVariantHeightBonus(bl)
							if bl == "Crawler" then
								bo = _mx(5, bo)
							end
							local bq = -bk.CFrame.LookVector * 6.5
							if aX("OrbitTargetToggle", _F) then
								local br = _mc(_tn(aX("OrbitRadiusSlider", 12)) or 12, 4, 40)
								local bs = _mc(_tn(aX("OrbitSpeedSlider", 3.5)) or 3.5, 0.5, 12)
								bi.Movement.OrbitAngle = (bi.Movement.OrbitAngle + (dt or 0.016) * bs) % (math.pi * 2)
								local a = bi.Movement.OrbitAngle
								bq = _vn(math.cos(a) * br, 0, math.sin(a) * br)
							end
							local br = bm + _vn(bq.X, bo, bq.Z)
							if bl ~= "Colossal" and br.Y < bm.Y + 3.5 then
								br = _vn(br.X, bm.Y + 3.5, br.Z)
							end
							return br
						end
						function a5.fireODMGrappleAssist(bj)
							if _tf(bj) ~= "Instance" or not bj.Parent then
								return
							end
							local bk = ba()
							if not bk then
								return
							end
							local _, bl = a5.getBlastAndODMRange()
							local bm = (bj.Position - bk.Position).Magnitude
							if bm > bl or bm < 12 then
								return
							end
							if (a9() - (bi.Movement.LastMoveAt or 0)) < 0.75 then
								return
							end
							bi.Movement.LastMoveAt = a9()
							be("ODM", "Hook", bj.Position, bj)
						end
						function a5.moveTowards(bj, bk, bl, bm)
							local bn = bd()
							local bo = bc()
							if not bn or not bo then
								return _F
							end
							local bq = _ts(bl or aX("MovementModeDropdown", bi.AutoFarmConfig.MovementMode or "Hover"))
							local br = _mc(
								_tn(bm or aX("HoverSpeedSlider", bi.AutoFarmConfig.MoveSpeed or 150)) or 150,
								20,
								500
							)
							local bs = bk or (bj + bn.CFrame.LookVector * 10)
							local bt = bs - bn.Position
							local bu = bt.Magnitude > 0.1 and _CF.lookAt(bj, bs) or _cf(bj)
							if a3 and type(a3.setNoclip) == "function" then
								_pc(a3.setNoclip, _T)
							end
							if bq == "Instant" then
								local mv = bi.Movement
								if mv.ActiveTween then
									_pc(function()
										mv.ActiveTween:Cancel()
									end)
									mv.ActiveTween = nil
								end
								if mv.BodyVelocity and mv.BodyVelocity.Parent then
									mv.BodyVelocity.Velocity = _V3.zero
								end
								bo.PlatformStand = _F
								bn.AssemblyLinearVelocity = _V3.zero
								bn.CFrame = bu
								mv.MovingRoot = bn
								return _T
							end
							if bq == "Tween" and aQ then
								bo.PlatformStand = _T
								if bi.Movement.BodyVelocity and bi.Movement.BodyVelocity.Parent then
									bi.Movement.BodyVelocity.Velocity = _V3.zero
								end
								local bw = bj - bn.Position
								local bx = bw.Magnitude
								if bx <= 3.0 then
									if bi.Movement.ActiveTween then
										_pc(function()
											bi.Movement.ActiveTween:Cancel()
										end)
										bi.Movement.ActiveTween = nil
									end
									bn.AssemblyLinearVelocity = _V3.zero
									bn.CFrame = bu
									return _T
								end
								local by = not bi.Movement.ActiveTween
									or not bi.Movement.LastTargetPos
									or (bi.Movement.LastTargetPos - bj).Magnitude > 6
								if by then
									if bi.Movement.ActiveTween then
										_pc(function()
											bi.Movement.ActiveTween:Cancel()
										end)
									end
									local bz = _mc(bx / _mx(br, 20), 0.04, 8.0)
									local ok, tw = _pc(function()
										return aQ:Create(
											bn,
											_tw(bz, Enum.EasingStyle.Linear, Enum.EasingDirection.Out),
											{ CFrame = bu }
										)
									end)
									if ok and tw then
										bi.Movement.ActiveTween = tw
										bi.Movement.LastTargetPos = bj
										bi.Movement.MovingRoot = bn
										tw:Play()
									end
								end
								return _T
							end
							if bi.Movement.ActiveTween then
								_pc(function()
									bi.Movement.ActiveTween:Cancel()
								end)
								bi.Movement.ActiveTween = nil
							end
							a5.ensureHoverPhysics(bn)
							bo.PlatformStand = _T
							local bw = bj - bn.Position
							local bx = bw.Magnitude
							if bx > 2.2 then
								local by = bw.Unit * _mn(br, bx * 8)
								bi.Movement.BodyVelocity.Velocity = by
							else
								bi.Movement.BodyVelocity.Velocity = _V3.zero
							end
							if (bs - bn.Position).Magnitude > 0.25 then
								bi.Movement.BodyGyro.CFrame = _CF.lookAt(bn.Position, bs)
							end
							return _T
						end
						function a5.checkLowHealthRetreat()
							if not aX("LowHealthToggle", _F) then
								bi.Retreat.Active = _F
								bi.Retreat.Reason = nil
								return _F
							end
							local bj = bc()
							local bk = ba()
							if not bj or not bk or bj.Health <= 0 or bj.MaxHealth <= 0 then
								return _F
							end
							local bl = (bj.Health / bj.MaxHealth) * 100
							local bm = _mc(_tn(aX("LowHealthSlider", 35)) or 35, 5, 95)
							local bn = _mn(bm + 20, 95)
							if bl <= bm then
								bi.Retreat.Active = _T
								bi.Retreat.Reason = _sf("Low HP (%.0f%%)", bl)
							elseif bi.Retreat.Active and bl >= bn then
								bi.Retreat.Active = _F
								bi.Retreat.Reason = nil
							end
							if bi.Retreat.Active then
								local bo = _mc(_tn(aX("FloatHeightSlider", 250)) or 250, 40, 450)
								local bq = _vn(bk.Position.X, _mx(bk.Position.Y, bo), bk.Position.Z)
								a5.moveTowards(bq, bq + bk.CFrame.LookVector * 10)
								bi.Stats.LastAction = bi.Retreat.Reason or "Retreating"
								return _T
							end
							return _F
						end
						function a5.launchUpwardBoost(bj)
							local bk = bd()
							if not bk then
								return _F
							end
							if (a9() - bi.Escape.LastLaunchAt) < 0.8 then
								return _F
							end
							bi.Escape.LastLaunchAt = a9()
							local bl = bj and 1400 or 320
							local bm = bj and math.random(-30, 30) or math.random(-80, 80)
							local bn = bj and math.random(-30, 30) or math.random(-80, 80)
							bk.AssemblyLinearVelocity = _vn(bm, bl, bn)
							return _T
						end
					end
					do
						function a5.findRefillStations(bj)
							local bk = a9()
							if not bj and #bi.Refill.CachedStations > 0 and (bk - bi.Refill.LastStationScanAt) < 8 then
								local bl = {}
								for _, bm in _ip(bi.Refill.CachedStations) do
									if _tf(bm) == "Instance" and bm.Parent then
										_tin(bl, bm)
									end
								end
								if #bl > 0 then
									bi.Refill.CachedStations = bl
									return bl
								end
							end
							local bl = {}
							local bm = {}
							for _, bn in _ip({ "Climbable", "Unclimbable", "Map" }) do
								local bo = workspace:FindFirstChild(bn)
								if bo then
									for _, bq in _ip(bo:GetDescendants()) do
										if bq:IsA("BasePart") and not bm[bq] then
											local n = bq.Name
											if
												n == "Refill"
												or n == "Supply"
												or n == "GasRefill"
												or n == "BladeRefill"
											then
												bm[bq] = _T
												_tin(bl, bq)
											elseif
												bq.Parent
												and (bq.Parent.Name == "Refill" or bq.Parent.Name:find("Refill"))
												and bq.Parent:IsA("Model")
											then
												if
													bq == bq.Parent.PrimaryPart
													or bq.Name == "Hitbox"
													or bq.Name == "Main"
													or bq.Name == "Part"
												then
													bm[bq] = _T
													_tin(bl, bq)
												end
											end
										end
									end
								end
							end
							if #bl == 0 then
								local bn = workspace:FindFirstChild("Refill", _T)
								if bn then
									if bn:IsA("BasePart") then
										_tin(bl, bn)
									elseif bn:IsA("Model") then
										local p = bn.PrimaryPart or bn:FindFirstChildWhichIsA("BasePart")
										if p then
											_tin(bl, p)
										end
									end
								end
							end
							local bn = ba()
							if bn and #bl > 1 then
								table.sort(bl, function(a, b)
									return (a.Position - bn.Position).Magnitude < (b.Position - bn.Position).Magnitude
								end)
							end
							bi.Refill.CachedStations = bl
							bi.Refill.LastStationScanAt = bk
							return bl
						end
						function a5.getNearestRefillStation()
							local bj = a5.findRefillStations(_F)
							local bk = ba()
							if not bk or #bj == 0 then
								return nil, math.huge
							end
							local bl, bm = nil, math.huge
							for _, st in _ip(bj) do
								if _tf(st) == "Instance" and st.Parent then
									local d = (st.Position - bk.Position).Magnitude
									if d < bm then
										bm = d
										bl = st
									end
								end
							end
							return bl, bm
						end
						function a5.checkRefillResultsUI()
							local ui = a5.getRefillResultsUI()
							local bj = ui ~= nil and ui.Parent ~= nil and ui.Visible == _T
							if bi.Refill.RefillResultsUp and not bj then
								bi.Refill.AirRefillWorks = nil
								bi.Refill.AirRefillFails = 0
							end
							bi.Refill.RefillResultsUp = bj
							return bj
						end
						function a5.tryAirRefill(bj, bk, bl)
							local bm = _ts(bj or "Blades")
							local bn = type(bk) == "function" and bk() or nil
							local bo = bi.Refill.REFILL_HOLD[bm] or bi.Refill.REFILL_HOLD.Spears or 0.75
							if bm == "Spears" then
								if type(a1.reloadSpears) == "function" then
									a1.reloadSpears(_T)
								else
									be("Spears", "Reload", _T)
								end
							elseif bm == "Gas" then
								if type(a1.replenishGas) == "function" then
									a1.replenishGas(_T)
								else
									be("Gas", "Reload", _T)
									be("Blades", "Reload", _T)
								end
							else
								if type(a1.reloadBlades) == "function" then
									a1.reloadBlades(_T)
								else
									be("Blades", "Reload", _T)
								end
								bh(Enum.KeyCode.R, 0.04)
							end
							local bq = a9() + bo + 0.55
							local br = _F
							while a9() < bq and not S.Unloaded do
								_tkw(0.1)
								local bs = type(bk) == "function" and bk() or nil
								if bn ~= nil and bs ~= nil and bs > bn then
									br = _T
									break
								end
							end
							if not br and bn ~= nil then
								bi.Refill.AirRefillFails += 1
								if bi.Refill.AirRefillFails >= 3 then
									bi.Refill.AirRefillWorks = _F
									if not bl then
										warn(
											"[KatalystHub:AOTR] [Reload] refill from the air didn't work - using stations"
										)
									end
								end
							elseif br then
								bi.Refill.AirRefillWorks = _T
								bi.Refill.AirRefillFails = 0
								bi.Stats.Refills += 1
							end
							return br
						end
						function a5.triggerStationInteraction(bj)
							if _tf(bj) ~= "Instance" or not bj.Parent then
								return
							end
							local bk = ba()
							local bl = aZ("firetouchinterest")
							if bk and type(bl) == "function" then
								_pc(bl, bk, bj, 0)
								_tkw(0.05)
								_pc(bl, bk, bj, 1)
							end
							local bm = bj:FindFirstChildWhichIsA("ProximityPrompt", _T)
								or (bj.Parent and bj.Parent:FindFirstChildWhichIsA("ProximityPrompt", _T))
							if bm then
								local bn = aZ("fireproximityprompt")
								if type(bn) == "function" then
									_pc(bn, bm)
								end
							end
							bh(Enum.KeyCode.E, 0.08)
							bh(Enum.KeyCode.R, 0.05)
							be("Blades", "Reload", _T)
							be("Gas", "Refill", bj)
							be("Refill", bj)
						end
						function a5.refillAtNearestStation(bj, bk)
							local bl, bm = a5.getNearestRefillStation()
							if not bl then
								return _F
							end
							local bn = bd()
							if not bn then
								return _F
							end
							local bo = type(bk) == "function" and bk() or nil
							bi.Refill.Refilling = _T
							bi.Refill.ActiveStation = bl
							bi.Stats.LastAction = "Flying to Refill Tank"
							local bq = bl.Position + _vn(0, 4, 0)
							if bm > 10 then
								local br = a9() + 6.0
								while a9() < br and not S.Unloaded and aX("AutoKillToggle", _F) do
									local bs = bd()
									if not bs or not bl.Parent then
										break
									end
									if (bl.Position - bs.Position).Magnitude <= 9.5 then
										break
									end
									a5.moveTowards(bq, bl.Position)
									_tkw(0.05)
								end
							end
							a5.triggerStationInteraction(bl)
							local br = a9() + 1.4
							local ok = _F
							while a9() < br and not S.Unloaded do
								_tkw(0.1)
								local bs = type(bk) == "function" and bk() or nil
								if bo ~= nil and bs ~= nil and bs > bo then
									ok = _T
									break
								end
							end
							bi.Refill.Refilling = _F
							bi.Refill.ActiveStation = nil
							bi.Refill.LastRefillAt = a9()
							if ok then
								bi.Stats.Refills += 1
							end
							return ok
						end
						function a5.handleWeaponReload()
							if bi.Refill.Refilling or a4 and (a4.Refilling or a4.OnCannon or a4.WavesBusy) then
								return _F
							end
							if a5.inLobby() then
								return _F
							end
							if (a9() - bi.Refill.LastRefillAt) < 2.2 then
								return _F
							end
							local bj = a5.getWeaponType()
							local bk = aX("AutoReloadToggle", _F)
							local bl = aX("InfiniteSpearsToggle", _F)
							if bj == "Spears" then
								local bm = a5.getSpearCount()
								if (bl or bk) and bm ~= nil and bm <= 0 then
									bi.Refill.LastRefillAt = a9()
									if aX("RefillAtTanksOnly", _F) then
										return a5.refillAtNearestStation("Spears", a5.getSpearCount)
									end
									if bi.Refill.AirRefillWorks == _F and aX("AirRefillFallbackToggle", _T) then
										return a5.refillAtNearestStation("Spears", a5.getSpearCount)
									end
									bi.Refill.Refilling = _T
									local ok = a5.tryAirRefill("Spears", a5.getSpearCount, _F)
									bi.Refill.Refilling = _F
									if not ok and aX("AirRefillFallbackToggle", _T) then
										return a5.refillAtNearestStation("Spears", a5.getSpearCount)
									end
									return ok
								end
								return _F
							end
							if not bk then
								return _F
							end
							local bm = a5.getBladeCount()
							local bn = a5.getBladeDurability()
							local bo = (bm ~= nil and bm <= 1) or (bn ~= nil and bn <= 12)
							if not bo then
								return _F
							end
							bi.Refill.LastRefillAt = a9()
							if aX("RefillAtTanksOnly", _F) then
								return a5.refillAtNearestStation("Blades", a5.getBladeCount)
							end
							if bi.Refill.AirRefillWorks == _F and aX("AirRefillFallbackToggle", _T) then
								return a5.refillAtNearestStation("Blades", a5.getBladeCount)
							end
							bi.Refill.Refilling = _T
							local ok = a5.tryAirRefill("Blades", a5.getBladeCount, _F)
							bi.Refill.Refilling = _F
							if not ok and aX("AirRefillFallbackToggle", _T) then
								return a5.refillAtNearestStation("Blades", a5.getBladeCount)
							end
							return ok
						end
						function a5.handleLowGas()
							if not aX("LowGasToggle", _F) and not aX("AutoReloadToggle", _F) then
								return _F
							end
							if bi.Refill.Refilling or (a4 and (a4.Refilling or a4.OnCannon or a4.WavesBusy)) then
								return _F
							end
							if a5.inLobby() then
								return _F
							end
							if (a9() - bi.Refill.LastRefillAt) < 2.2 then
								return _F
							end
							local bj = a5.getGasPercent()
							local bk = _mc(_tn(aX("LowGasSlider", 25)) or 25, 5, 85)
							if not bj or bj > bk then
								return _F
							end
							bi.Refill.LastRefillAt = a9()
							if
								aX("RefillAtTanksOnly", _F)
								or (bi.Refill.AirRefillWorks == _F and aX("AirRefillFallbackToggle", _T))
							then
								return a5.refillAtNearestStation("Gas", a5.getGasPercent)
							end
							bi.Refill.Refilling = _T
							local ok = a5.tryAirRefill("Gas", a5.getGasPercent, _T)
							bi.Refill.Refilling = _F
							if not ok and aX("AirRefillFallbackToggle", _T) then
								return a5.refillAtNearestStation("Gas", a5.getGasPercent)
							end
							return ok
						end
						function a5.stepMasterySwap()
							local bj = aX("MasteryFarmToggle", _F)
							bi.MasteryFarmConfig.Enabled = bj
							bi.MasteryFarmConfig.Mode = _ts(aX("MasteryModeDropdown", "Blades"))
							if not bj then
								return
							end
							if (a9() - bi.LastMasteryCheckAt) < 4.0 then
								return
							end
							bi.LastMasteryCheckAt = a9()
							if not a5.inLobby() then
								return
							end
							local bk = bi.MasteryFarmConfig.Mode
							if bk == "Balanced" then
								local bl = a2
									and type(a2.getCurrentSlotData) == "function"
									and a2.getCurrentSlotData(_T)
								local bm = type(bl) == "table" and bl.Weapon or "Blades"
								if (a9() - bi.MasteryFarmConfig.LastSwitchAt) >= 120 then
									bi.MasteryFarmConfig.LastSwitchAt = a9()
									bk = (bm == "Blades") and "Thunder Spears" or "Blades"
								else
									return
								end
							end
							if type(a1.equipWeapon) == "function" then
								a1.equipWeapon(bk)
							else
								bf("S_Equipment", "EquipWeapon", bk)
							end
						end
					end
					do
						local bj = { "Grabbed", "Trapped", "Caught", "TitanGrab", "Held", "Pinned", "Bite" }
						function a5.isCharacterGrabbed(bk)
							if _tf(bk) ~= "Instance" or not bk.Parent then
								return _F
							end
							for _, bl in _ip(bj) do
								if bk:GetAttribute(bl) == _T then
									return _T
								end
							end
							local bl = workspace:FindFirstChild("Titans")
							local bm = bk:FindFirstChild("HumanoidRootPart")
							if bl and bm then
								for _, bn in _ip(bm:GetChildren()) do
									if
										(bn:IsA("Weld") or bn:IsA("WeldConstraint") or bn:IsA("Motor6D"))
										and bn.Name ~= "Cannon"
									then
										local bo = (bn.Part0 == bm) and bn.Part1 or bn.Part0
										if bo and bo:IsDescendantOf(bl) then
											return _T
										end
									end
								end
							end
							local bn = a5.resolveInterface()
							if bn then
								local bo = bn:FindFirstChild("Escape", _T) or bn:FindFirstChild("Grab", _T)
								if bo and bo:IsA("GuiObject") and bo.Visible then
									return _T
								end
							end
							return _F
						end
						function a5.handleEscapeSequence()
							if not aX("AutoEscapeToggle", _F) then
								return _F
							end
							local bk = a_()
							if not bk or not a5.isCharacterGrabbed(bk) then
								return _F
							end
							if (a9() - bi.Escape.LastEscapeAt) < 0.16 then
								return _T
							end
							bi.Escape.LastEscapeAt = a9()
							bi.Escape.EscapeCount += 1
							bi.Stats.Escapes += 1
							bi.Stats.LastAction = "Escaping Titan Grab"
							for _, bl in _ip(bj) do
								if bk:GetAttribute(bl) == _T then
									_pc(bk.SetAttribute, bk, bl, _F)
								end
							end
							if type(a1.fireEscapeGrab) == "function" then
								a1.fireEscapeGrab()
							else
								be("Titans", "Escape")
								be("Escape")
							end
							bh(Enum.KeyCode.Space, 0.02)
							bh(Enum.KeyCode.E, 0.02)
							bh(Enum.KeyCode.Q, 0.02)
							local bl = bc()
							if bl then
								_pc(bl.ChangeState, bl, Enum.HumanoidStateType.GettingUp)
							end
							if not a5.isCharacterGrabbed(bk) then
								a5.launchUpwardBoost(_F)
							end
							return _T
						end
						function a5.stepStreakReset()
							if not aX("StreakDieToggle", _F) then
								return _F
							end
							if a5.inLobby() then
								return _F
							end
							if (a9() - bi.LastStreakCheckAt) < 1.0 then
								return _F
							end
							bi.LastStreakCheckAt = a9()
							local bk = _mc(_tn(aX("StreakDieSlider", 100)) or 100, 10, 500)
							local bl = a5.getCurrentStreak()
							bi.Streak.LastStreakVal = bl
							if bl < bk then
								return _F
							end
							if (a9() - bi.Streak.LastResetAt) < 10.0 then
								return _F
							end
							local bm = bc()
							if not bm or bm.Health <= 0 then
								return _F
							end
							bi.Streak.LastResetAt = a9()
							bi.Stats.LastAction = _sf("Resetting Streak (%d/%d)", bl, bk)
							a5.cleanupMovement()
							_pc(function()
								bm.Health = 0
							end)
							return _T
						end
					end
					do
						local bj = {
							["1"] = Enum.KeyCode.One,
							["2"] = Enum.KeyCode.Two,
							["3"] = Enum.KeyCode.Three,
							["4"] = Enum.KeyCode.Four,
						}
						function a5.getSpearStats()
							local bk, bl = a5.getBlastAndODMRange()
							local bm = a_()
							local bn = _tn(bm and bm:GetAttribute("SpearRange")) or _mx(bk * 2.2, 65)
							local bo = _tn(bm and bm:GetAttribute("SpearSpeed")) or 220
							return bn, bo, bl
						end
						function a5.getSpearSafeDistance()
							local bk = a5.getBlastAndODMRange()
							local bl = _tn(aX("SpearSafeDistanceSlider", bi.Spear.SafeDistance or 18)) or 18
							return _mx(bl, bk * 0.45)
						end
						function a5.getSpearHeight()
							local bk = a5.getSpearStats()
							return 0.69 * bk + 16 + (bi.Spear.SpearExtra or 0)
						end
						function a5.isSpearTargetInRange(bk, bl, bm)
							if not bk or not bl then
								return _F
							end
							local bn, bo = a5.getSpearStats()
							local bq = (bk.Position - bl.Position).Magnitude
							if bq < (a5.getSpearSafeDistance() + 3) then
								return _F
							end
							local br = _mx(bn, a5.getSpearHeight()) + 0.5 * bo
							if bq <= br then
								return _T
							end
							if bm ~= nil then
								return (bk.Position - bm).Magnitude <= 70
							end
							return _F
						end
						function a5.updateSpearExtra(bk)
							if _tf(bk) ~= "Instance" or not bk.Parent then
								return
							end
							local bl = bk:FindFirstChildOfClass("Humanoid")
							if not bl or bl.Health <= 0 or bl.MaxHealth <= 0 then
								return
							end
							if bi.Spear.LastBossModel ~= bk then
								bi.Spear.LastBossModel = bk
								bi.Spear.LastBossHP = bl.Health
								return
							end
							local bm = bi.Spear.LastBossHP
							if bm and bl.Health > 0 and bl.Health < (bm - bl.MaxHealth * 0.02) then
								bi.Spear.SpearExtra = _mn((bi.Spear.SpearExtra or 0) + 8, 40)
							end
							bi.Spear.LastBossHP = bl.Health
						end
						function a5.remapSkillSlotsForWeapon(bk, bl)
							if type(bk) ~= "table" or bl ~= "Spears" then
								return bk
							end
							local bm = {}
							for bn, bo in _ip(bk) do
								bm[bn] = bi.Spear.SpearSkillSwap[bo] or bo
							end
							return bm
						end
						function a5.fireThunderSpearAt(bk, bl)
							local bm = bd()
							if not bm or not bk or not bk.Parent then
								return _F
							end
							if (a9() - bi.Spear.LastSpearAt) < 0.75 then
								return _F
							end
							local bn = a5.getSpearCount()
							if bn ~= nil and bn <= 0 then
								a5.handleWeaponReload()
								return _F
							end
							local bo = a5.getSpearSafeDistance() + 6
							local bq = bm.Position - bk.Position
							local br = bk.Position + (bq.Magnitude > 1 and bq.Unit or _vn(0, 1, 0)) * bo + _vn(0, 8, 0)
							a5.moveTowards(br, bk.Position)
							if not a5.isSpearTargetInRange(bm, bk, br) then
								return _F
							end
							bi.Spear.LastSpearAt = a9()
							bi.Stats.SpearsFired += 1
							bi.Stats.LastAction = "Firing Thunder Spear"
							local bs = _CF.lookAt(bm.Position, bk.Position)
							be("Spears", "Fire", bk, bs.LookVector, bk.Position)
							be("Hitboxes", "Spear", bk, bk.Position)
							a5.updateSpearExtra(bl)
							return _T
						end
						function a5.stepSkills(bk)
							if not aX("UseSkillsToggle", _F) then
								return
							end
							if (a9() - bi.LastSkillAt) < 1.8 then
								return
							end
							if not bk or not bk.Parent then
								return
							end
							local bl = ba()
							if not bl or (bk.Position - bl.Position).Magnitude > 65 then
								return
							end
							bi.LastSkillAt = a9()
							local bm = aX("UseSkillsDropdown", aH.UseSkillsDropdown or {})
							if type(bm) ~= "table" then
								return
							end
							local bn = {}
							for bo, on in _pr(bm) do
								if on then
									_tin(bn, _ts(bo))
								end
							end
							table.sort(bn)
							bn = a5.remapSkillSlotsForWeapon(bn, a5.getWeaponType())
							for _, bo in _ip(bn) do
								local kc = bj[bo]
								if kc then
									bh(kc, 0.03)
									be("Skills", "Use", _tn(bo) or bo, bk)
								end
							end
						end
						function a5.isShifterTransformed()
							local bk = a_()
							if not bk then
								return _F, nil
							end
							local bl = bk:GetAttribute("Shifter")
								or bk:GetAttribute("TitanForm")
								or bk:GetAttribute("Transformed")
							if type(bl) == "string" and bl ~= "" and bl ~= "None" then
								return _T, bl
							end
							if bl == _T or bk:GetAttribute("Shifted") == _T then
								return _T, _ts(aX("TransformFormDropdown", "Attack"))
							end
							if bk:FindFirstChild("ShifterRig") or bk:FindFirstChild("TitanRig") then
								return _T, _ts(aX("TransformFormDropdown", "Attack"))
							end
							return _F, nil
						end
						function a5.getShifterCharge()
							local bk = a_()
							if bk then
								if bk:GetAttribute("ShiftReady") == _T or bk:GetAttribute("CanShift") == _T then
									return 100
								end
								local bl = _tn(
									bk:GetAttribute("ShiftCharge")
										or bk:GetAttribute("ShifterCharge")
										or bk:GetAttribute("Rage")
								)
								if bl then
									return _mc(bl, 0, 100)
								end
							end
							local bl = a5.getHUDMain()
							if bl then
								for _, bm in _ip(bl:GetDescendants()) do
									if
										bm:IsA("TextLabel")
										and (bm.Name:lower():find("shift") or bm.Name:lower():find("titan"))
									then
										local bn = _tn(bm.Text:match("(%d+)%%"))
										if bn then
											return _mc(bn, 0, 100)
										end
									end
								end
							end
							return 0
						end
						function a5.stepTransformationAutomation(bk, bl, bm)
							if not aX("AutoTransformToggle", _F) then
								return _F
							end
							if a5.inLobby() then
								return _F
							end
							local bn, bo = a5.isShifterTransformed()
							bi.Shifter.ActiveForm = bo
							if bn then
								if aX("TransformSkillsToggle", _T) and bm and bm.Parent then
									local bq = ba()
									if bq and (bm.Position - bq.Position).Magnitude <= 55 then
										if (a9() - bi.Shifter.LastSkillAt) >= 1.4 then
											bi.Shifter.LastSkillAt = a9()
											local br = bi.Shifter.SkillIndex
											bi.Shifter.SkillIndex = (br % 4) + 1
											local kc = bj[_ts(br)]
											if kc then
												bh(kc, 0.04)
											end
											be("Shift", "Skill", br, bm)
										end
									end
								end
								return _T
							end
							local bq = aX("TransformOnBossToggle", _F)
							local br = (
								bl == "Boss"
								or bl == "AttackTitan"
								or bl == "FemaleTitan"
								or bl == "ArmoredTitan"
								or bl == "Colossal"
							)
							if bq and not br then
								return _F
							end
							local cd = _mc(_tn(aX("TransformCooldownSlider", 45)) or 45, 5, 180)
							if (a9() - bi.Shifter.LastAttemptAt) < cd then
								return _F
							end
							local bs = a5.getShifterCharge()
							if bs < 100 and bs > 0 then
								return _F
							end
							bi.Shifter.LastAttemptAt = a9()
							bi.Shifter.TransformedAt = a9()
							local bt = _ts(aX("TransformFormDropdown", "Auto"))
							if bt == "Auto" then
								bt = "Attack"
							end
							bi.Stats.LastAction = "Transforming (" .. bt .. ")"
							be("Shift", "Transform", bt)
							bf("S_Skills", "Shift", bt)
							bh(Enum.KeyCode.G, 0.05)
							return _T
						end
					end
					do
						local bj = {
							["Strike"] = { 1, 0.25 },
							["Multi-Strike"] = { 1, 0.5 },
							["Omnislash"] = { 2, 0.5 },
							["Tempest"] = { 2, 0.35 },
							["Blitzblade"] = { 1, 0.35 },
							["Overslash"] = { 2, 0.4 },
						}
						local bk = 0
						local bl = 1
						local bm = { target = nil, since = 0, lastHP = nil }
						function a5.getStrikePerSwingCount()
							if (a9() - bk) < 5.0 then
								return bl
							end
							bk = a9()
							local bn = 1
							local bo = a2 and type(a2.getCurrentSlotData) == "function" and a2.getCurrentSlotData(_T)
							local bq = type(bo) == "table" and bo.Perks
							local br = type(bq) == "table" and bq.Storage or {}
							local bs = type(bq) == "table" and bq.Equipped or {}
							if type(bs) == "table" and type(br) == "table" then
								for _, bt in _pr(bs) do
									local bu = bt and br[bt]
									if type(bu) == "table" then
										local bw = bj[bu.Name]
										if bw then
											local bx = _mx((_tn(bu.Level) or 1) - 1, 0)
											bn += _mf(bw[1] + bw[2] * bx)
										end
									end
								end
							end
							bl = _mx(1, bn)
							bi.Stats.HitsPerSwing = bl
							return bl
						end
						function a5.markRemoteSwing(bn)
							bi.NativeSwing.RemoteSwing = _T
							bi.NativeSwing.RemoteSwingReason = _ts(bn or "")
							if type(a1.markRemoteSwing) == "function" then
								_pc(a1.markRemoteSwing, bn)
							end
						end
						function a5.isNativeSwingUnsupported(bn)
							if type(bn) ~= "string" then
								return _F
							end
							local bo = bn:lower()
							return bo:find("unfocused") ~= nil
								or bo:find("window") ~= nil
								or bo:find("no input") ~= nil
								or bo:find("unsupported") ~= nil
						end
						function a5.ensureNativeSwing()
							if bi.NativeSwing.InputSwingWorks == _F then
								return _F, "disabled_after_fails"
							end
							local bn = aZ("iswindowactive")
							if type(bn) == "function" then
								local ok, bo = _pc(bn)
								if ok and bo == _F then
									return _F, "window_unfocused"
								end
							end
							if aT or type(aZ("mouse1press")) == "function" then
								return _T, "ok"
							end
							return _F, "no_input_api"
						end
						function a5.sendMouseSwing(x, y)
							local bn = aZ("iswindowactive")
							if type(bn) == "function" then
								local ok, bo = _pc(bn)
								if ok and bo == _F then
									return _F
								end
							end
							local bo = aZ("mouse1press")
							local bq = aZ("mouse1release")
							if aT then
								local ok = _pc(function()
									aT:SendMouseButtonEvent(x or 0, y or 0, 0, _T, game, 0)
									_tkw(0.02)
									aT:SendMouseButtonEvent(x or 0, y or 0, 0, _F, game, 0)
								end)
								return ok
							elseif type(bo) == "function" and type(bq) == "function" then
								local ok = _pc(function()
									bo()
									_tkw(0.02)
									bq()
								end)
								return ok
							end
							return _F
						end
						function a5.sendSingleSlash(bn, bo)
							if _tf(bn) ~= "Instance" or not bn.Parent then
								return _F
							end
							local bq = math.random(420, 1180) / 10
							local br = _mc(_tn(bo) or bi.AutoFarmConfig.BladeSwingTime or 0.1, 0.03, 0.6)
							if type(a1.registerSlashHit) == "function" then
								a1.registerSlashHit(bn, bq, br)
							else
								be("Hitboxes", "Register", bn, bq, br)
							end
							return _T
						end
						function a5.getEffectiveAttackCooldown()
							local bn = _tn(aX("AttackCooldownSlider", bi.AutoFarmConfig.AttackCooldown or 0.45)) or 0.45
							if aX("HumanizedTimingToggle", bi.AutoFarmConfig.HumanizedTiming) then
								local bo = 0.85 + math.random() * 0.35
								return _mx(0.35, bn * bo)
							end
							return _mx(0.12, bn)
						end
						function a5.updateStuckTracker(bn)
							if _tf(bn) ~= "Instance" or not bn.Parent then
								bm.target = nil
								bm.since = 0
								bm.lastHP = nil
								return _F
							end
							local bo = bn:FindFirstChildOfClass("Humanoid")
							local bq = bo and bo.Health or nil
							if bm.target ~= bn then
								bm.target = bn
								bm.since = a9()
								bm.lastHP = bq
								return _F
							end
							if bq and bm.lastHP and bq < (bm.lastHP - 0.5) then
								bm.since = a9()
								bm.lastHP = bq
								return _F
							end
							if (a9() - bm.since) >= 6.5 then
								bm.since = a9()
								return _T
							end
							return _F
						end
						function a5.performStrike(bn, bo, bq, br)
							if _tf(bn) ~= "Instance" or not bn.Parent then
								return _F
							end
							local bs = bd()
							if not bs then
								return _F
							end
							local _, bt = a5.getBlastAndODMRange()
							local bu = _mx(36, _mn(bt * 0.45, 75))
							local bw = (bn.Position - bs.Position).Magnitude
							if bw > bu then
								return _F
							end
							local cd = a5.getEffectiveAttackCooldown()
							if (a9() - bi.NativeSwing.LastSwingAt) < cd then
								return _F
							end
							bi.NativeSwing.LastSwingAt = a9()
							local bx = _tn(aX("BladeSwingTimeSlider", bi.AutoFarmConfig.BladeSwingTime or 0.1)) or 0.1
							local by = (
								bq == "Boss"
								or bq == "Colossal"
								or bq == "AttackTitan"
								or bq == "FemaleTitan"
								or bq == "ArmoredTitan"
							)
							local bz = _mc(_tn(aX("BossDamageSlider", bi.AutoFarmConfig.BossDamage or 1)) or 1, 1, 20)
							local bA = aX("HitAllToggle", bi.AutoFarmConfig.HitAll)
							local bB =
								_mc(_tn(aX("MaxHitTargetsSlider", bi.AutoFarmConfig.MaxHitTargets or 32)) or 32, 1, 64)
							local bC = 0
							if bA then
								local bD = a5.collectTitanModels()
								for _, bE in _ip(bD) do
									local np = a5.getNapePart(bE)
									if np and (np.Position - bs.Position).Magnitude <= (bu + 12) then
										a5.sendSingleSlash(np, bx)
										bC += 1
										if bC >= bB then
											break
										end
									end
								end
							elseif by then
								local bD = (type(br) == "table" and #br > 0) and br or { bn }
								for i = 1, bz do
									local bE = bD[((i - 1) % #bD) + 1]
									if bE and bE.Parent then
										a5.sendSingleSlash(bE, bx)
										bC += 1
									end
								end
							else
								a5.sendSingleSlash(bn, bx)
								bC = 1
							end
							local bD, bE, bF = _pc(a5.ensureNativeSwing)
							if bD and bE then
								if (a9() - bi.NativeSwing.LastProbeAt) >= 0.35 then
									bi.NativeSwing.LastProbeAt = a9()
									local bG = a5.sendMouseSwing(0, 0)
									if not bG then
										bi.NativeSwing.InputSwingFails += 1
										if bi.NativeSwing.InputSwingFails >= 4 then
											bi.NativeSwing.InputSwingWorks = _F
											a5.markRemoteSwing("mouse_send_failed")
										end
									else
										bi.NativeSwing.InputSwingWorks = _T
										bi.NativeSwing.InputSwingFails = 0
									end
								end
							elseif bD and a5.isNativeSwingUnsupported(bF) then
								a5.markRemoteSwing(bF)
							end
							if a5.updateStuckTracker(bo) then
								bi.Movement.OrbitAngle = (bi.Movement.OrbitAngle + math.pi * 0.75) % (math.pi * 2)
								a5.launchUpwardBoost(_F)
							end
							bi.Stats.Swings += 1
							bi.Stats.HitsPerSwing = bA and bC or a5.getStrikePerSwingCount()
							bi.Stats.LastAction = by and ("Striking Boss (" .. _ts(bq) .. ")") or "Slashing Titan"
							return bC > 0
						end
					end
					do
						local bj = { "skip", "continue", "close" }
						function a5.getWavesCleared()
							local bk = _tn(workspace:GetAttribute("Wave") or workspace:GetAttribute("WavesCleared"))
							if bk then
								return bk
							end
							return nil
						end
						function a5.getConfiguredStallSeconds()
							local bk = 0
							if aX("StallSecondsToggle", _F) then
								bk += _mx(0, _tn(aX("StallSecondsSlider", 0)) or 0)
							end
							if aX("StallMinutesToggle", _F) then
								bk += _mx(0, _tn(aX("StallMinutesSlider", 0)) or 0) * 60
							end
							return bk
						end
						function a5.getStallRemaining(bk)
							local bl = a5.getConfiguredStallSeconds()
							if bl <= 0 then
								bi.Stall.StartedAt = nil
								return 0
							end
							local bm = #a5.collectTitanModels()
							if bm > 2 then
								bi.Stall.StartedAt = nil
								return 0
							end
							local bn = bi.Stall
							local bo = _ts(workspace:GetAttribute("Gamemode") or "")
							if bo == "Waves" then
								local bq = a5.getWavesCleared()
								if bq ~= bn.Wave then
									bn.Wave = bq
									bn.StartedAt = nil
								end
							end
							if not bn.StartedAt then
								if not bk then
									return 0
								end
								bn.StartedAt = a9()
							end
							return _mx(0, bl - (a9() - bn.StartedAt))
						end
						function a5.shouldKeepMapInstance(bk)
							if _tf(bk) ~= "Instance" or not bk.Parent then
								return _T
							end
							local bl = bi.World.KeptMap[bk]
							if bl ~= nil then
								return bl
							end
							if bi.World.KeepMap[bk.Name] == _T then
								bi.World.KeptMap[bk] = _T
								return _T
							end
							if bk:FindFirstChild("Refill", _T) ~= nil then
								bi.World.KeptMap[bk] = _T
								return _T
							end
							for _, bm in _ip(bk:GetDescendants()) do
								if bm:IsA("BasePart") then
									local bn = bm.Name:lower()
									if bn == "floor" or bn == "ground" or bn == "baseplate" or bn == "refill" then
										bi.World.KeptMap[bk] = _T
										return _T
									end
								end
							end
							bi.World.KeptMap[bk] = _F
							return _F
						end
						function a5.sweepDeleteMap()
							if not aX("DeleteMapToggle", _F) then
								return
							end
							if a5.inLobby() then
								return
							end
							if (a9() - bi.World.LastMapSweepAt) < 3.5 then
								return
							end
							bi.World.LastMapSweepAt = a9()
							for _, bk in _ip({ "Map", "Debris", "Props", "Trees", "Buildings", "Foliage" }) do
								local bl = workspace:FindFirstChild(bk)
								if bl then
									for _, bm in _ip(bl:GetChildren()) do
										if not a5.shouldKeepMapInstance(bm) then
											if bm:IsA("Model") or bm:IsA("Folder") or bm:IsA("BasePart") then
												local bn = bm.Name:lower()
												if
													bn:find("prop")
													or bn:find("tree")
													or bn:find("building")
													or bn:find("rock")
													or bn:find("bush")
													or bn:find("debris")
													or bk ~= "Map"
												then
													_pc(bm.Destroy, bm)
												end
											end
										end
									end
								end
							end
						end
						function a5.stepAutoSkipCutscenes()
							if not aX("AutoSkipToggle", _F) then
								return
							end
							if (a9() - bi.World.LastSkipAt) < 0.75 then
								return
							end
							bi.World.LastSkipAt = a9()
							local pg = aV and aV:FindFirstChild("PlayerGui")
							if not pg then
								return
							end
							for _, bk in _ip(pg:GetChildren()) do
								if bk:IsA("ScreenGui") and bk.Enabled then
									for _, bl in _ip(bk:GetDescendants()) do
										if (bl:IsA("TextButton") or bl:IsA("ImageButton")) and bl.Visible then
											local bm = bl.Name:lower()
											local bn = bl:IsA("TextButton") and bl.Text:lower() or ""
											local bo = bm:find("skip") or bn:find("skip")
											if not bo and bk.Name:lower():find("cutscene") then
												for _, kw in _ip(bj) do
													if bm:find(kw) or bn:find(kw) then
														bo = _T
														break
													end
												end
											end
											if bo then
												local bq = aZ("firesignal")
												if type(bq) == "function" then
													_pc(bq, bl.MouseButton1Click)
													_pc(bq, bl.Activated)
												elseif aT then
													local ap = bl.AbsolutePosition
													local as = bl.AbsoluteSize
													local cx = ap.X + as.X * 0.5
													local cy = ap.Y + as.Y * 0.5
													_pc(function()
														aT:SendMouseButtonEvent(cx, cy, 0, _T, game, 0)
														_tkw(0.02)
														aT:SendMouseButtonEvent(cx, cy, 0, _F, game, 0)
													end)
												end
												be("Cutscene", "Skip")
												be("S_Missions", "Skip")
												return
											end
										end
									end
								end
							end
						end
					end
					do
						local bj = nil
						local bk = nil
						local bl = nil
						function a5.getBossSpecificTarget(bm, bn)
							if _tf(bm) ~= "Instance" or not bm.Parent then
								return nil
							end
							if bn == "Colossal" then
								local bo = bm:GetAttribute("Steam") or bm:GetAttribute("Steaming")
								if bo == _T then
									local bq = a5.getEyeParts(bm)
									if bq[1] and bq[1].Parent then
										return bq[1], "Colossal_SteamAvoid"
									end
								end
								return a5.getNapePart(bm), "Colossal_Nape"
							end
							if bn == "AttackTitan" then
								local bo = _ts(bm:GetAttribute("State") or "")
								if bo == "Down" or bo == "Staggered" then
									return a5.getNapePart(bm), "AttackTitan_DownNape"
								end
								local bq = a5.getBossWeakPoints(bm)
								return bq[1] or a5.getNapePart(bm), "AttackTitan_Weakpoint"
							end
							if bn == "FemaleTitan" then
								local bo = bm:GetAttribute("Hardened") or bm:GetAttribute("Crystal")
								local bq = a5.getBossWeakPoints(bm)
								if bo == _T then
									for _, wp in _ip(bq) do
										local br = wp.Name:lower()
										if not br:find("nape") and wp:GetAttribute("Hardened") ~= _T then
											return wp, "FemaleTitan_UnarmoredPart"
										end
									end
								end
								return bq[1] or a5.getNapePart(bm), "FemaleTitan_Nape"
							end
							if bn == "ArmoredTitan" then
								local bo = a5.getBossWeakPoints(bm)
								for _, wp in _ip(bo) do
									if wp:GetAttribute("Armor") ~= _T and wp:GetAttribute("Hardened") ~= _T then
										return wp, "ArmoredTitan_Exposed"
									end
								end
								return bo[1] or a5.getNapePart(bm), "ArmoredTitan_Weakpoint"
							end
							return a5.getNapePart(bm), "Boss_Default"
						end
						function a5.bindTitanFolderWatcher()
							local bm = workspace:FindFirstChild("Titans")
							if not bm or bm == bj then
								return
							end
							if bk then
								_pc(function()
									bk:Disconnect()
								end)
								bk = nil
							end
							if bl then
								_pc(function()
									bl:Disconnect()
								end)
								bl = nil
							end
							bj = bm
							bi.Stats.LastTitanCount = #bm:GetChildren()
							bk = a7(bm.ChildAdded:Connect(function(bn)
								if S.Unloaded then
									return
								end
								if bn:IsA("Model") then
									bi.Stats.LastTitanCount = #bm:GetChildren()
								end
							end))
							bl = a7(bm.ChildRemoved:Connect(function(bn)
								if S.Unloaded then
									return
								end
								if bn:IsA("Model") then
									if aX("AutoKillToggle", _F) and a5.inMission() then
										bi.Stats.KillsEstimate += 1
									end
									if bi.LastTargetModel == bn then
										bi.LastTargetModel = nil
										bi.LastTargetPart = nil
									end
									for bo in _pr(bi.Hitbox.OriginalProps) do
										if _tf(bo) ~= "Instance" or not bo.Parent or bo:IsDescendantOf(bn) then
											bi.Hitbox.OriginalProps[bo] = nil
											bi.Hitbox.ModifiedParts[bo] = nil
										end
									end
									bi.Stats.LastTitanCount = #bm:GetChildren()
								end
							end))
						end
						local function bm()
							local bn = aZ("gethui")
							if type(bn) == "function" then
								local ok, ui = _pc(bn)
								if ok and _tf(ui) == "Instance" then
									return ui
								end
							end
							if aU then
								return aU
							end
							return aV and aV:FindFirstChild("PlayerGui") or nil
						end
						function a5.destroyStatusWindow()
							if bi.StatusGui and _tf(bi.StatusGui) == "Instance" and bi.StatusGui.Parent then
								_pc(bi.StatusGui.Destroy, bi.StatusGui)
							end
							bi.StatusGui = nil
							table.clear(bi.StatusLabels)
						end
						function a5.ensureStatusWindow()
							if bi.StatusGui and bi.StatusGui.Parent then
								return bi.StatusGui
							end
							local bn = bm()
							if not bn then
								return nil
							end
							local bo = _iw("ScreenGui")
							bo.Name = "KatalystHubAOTRFarmStatus"
							bo.ResetOnSpawn = _F
							bo.DisplayOrder = 999990
							bo.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
							bo.Enabled = _F
							local bq = _iw("Frame")
							bq.Name = "Card"
							bq.Size = _uo(290, 152)
							bq.Position = _un(0, 20, 0.5, -76)
							bq.BackgroundColor3 = _cr(18, 18, 24)
							bq.BackgroundTransparency = 0.08
							bq.BorderSizePixel = 0
							bq.Active = _T
							bq.Draggable = _T
							bq.Parent = bo
							local br = _iw("UICorner")
							br.CornerRadius = UDim.new(0, 8)
							br.Parent = bq
							local bs = _iw("UIStroke")
							bs.Color = _cr(207, 125, 227)
							bs.Thickness = 1.2
							bs.Transparency = 0.25
							bs.Parent = bq
							local bt = _iw("UIPadding")
							bt.PaddingLeft = UDim.new(0, 10)
							bt.PaddingRight = UDim.new(0, 10)
							bt.PaddingTop = UDim.new(0, 8)
							bt.PaddingBottom = UDim.new(0, 8)
							bt.Parent = bq
							local bu = _iw("UIListLayout")
							bu.SortOrder = Enum.SortOrder.LayoutOrder
							bu.Padding = UDim.new(0, 4)
							bu.Parent = bq
							local function bw(bx, by, bz, bA, bB)
								local bC = _iw("TextLabel")
								bC.Name = bx
								bC.LayoutOrder = bz
								bC.Size = _un(1, 0, 0, 18)
								bC.BackgroundTransparency = 1
								bC.Font = Enum.Font.GothamMedium
								bC.TextSize = bB or 12
								bC.TextXAlignment = Enum.TextXAlignment.Left
								bC.TextColor3 = bA or _cr(235, 235, 242)
								bC.TextTruncate = Enum.TextTruncate.AtEnd
								bC.Text = by
								bC.Parent = bq
								return bC
							end
							bi.StatusLabels.Header = bw("Header", "KATALYST • TITAN FARM", 1, _cr(207, 125, 227), 13)
							bi.StatusLabels.Action = bw("Action", "Status: Idle", 2, _cr(240, 240, 245), 12)
							bi.StatusLabels.Target = bw("Target", "Target: None", 3, _cr(190, 195, 210), 12)
							bi.StatusLabels.Strike =
								bw("Strike", "Hits per swing: - (Strike)", 4, _cr(170, 220, 255), 12)
							bi.StatusLabels.Resources =
								bw("Resources", "Gas: - | Blades: - | Spears: -", 5, _cr(185, 225, 185), 11)
							bi.StatusLabels.Session =
								bw("Session", "Swings: 0 | Kills: 0 | Escapes: 0", 6, _cr(170, 175, 190), 11)
							bo.Parent = bn
							bi.StatusGui = bo
							return bo
						end
						function a5.updateStatusWindow()
							if (a9() - bi.LastStatusTickAt) < 0.25 then
								return
							end
							bi.LastStatusTickAt = a9()
							local bn = aX("StatusWindowToggle", _F) and aX("AutoKillToggle", _F) and a5.inMission()
							if not bn then
								if bi.StatusGui then
									bi.StatusGui.Enabled = _F
								end
								return
							end
							local bo = a5.ensureStatusWindow()
							if not bo then
								return
							end
							bo.Enabled = _T
							local bq = bi.StatusLabels
							if bq.Action then
								local br = a5.getStallRemaining(_F)
								if br > 0 then
									bq.Action.Text = _sf("Status: Stalling (%.1fs)", br)
								else
									bq.Action.Text = "Status: " .. _ts(bi.Stats.LastAction or "Idle")
								end
							end
							if bq.Target then
								bq.Target.Text = _sf(
									"Target: %s (%.0f studs)",
									_ts(bi.Stats.LastTargetName or "None"),
									_tn(bi.Stats.LastTargetDist) or 0
								)
							end
							if bq.Strike then
								if aX("HitAllToggle", _F) then
									local br = _tn(aX("MaxHitTargetsSlider", 32)) or 32
									bq.Strike.Text = "Hits per swing: up to " .. _ts(br) .. " (Hit all)"
								else
									local br = a5.getStrikePerSwingCount()
									if br and br > 0 then
										bq.Strike.Text = "Hits per swing: " .. _ts(br) .. " (Strike)"
									else
										bq.Strike.Text = "Hits per swing: - (Strike)"
									end
								end
							end
							if bq.Resources then
								local br = a5.getGasPercent()
								local bs = a5.getBladeCount()
								local bt = a5.getSpearCount()
								bq.Resources.Text = _sf(
									"Gas: %s | Blades: %s | Spears: %s",
									br and (_ts(_mf(br + 0.5)) .. "%") or "-",
									bs and _ts(bs) or "-",
									bt and _ts(bt) or "-"
								)
							end
							if bq.Session then
								bq.Session.Text = _sf(
									"Swings: %d | Kills: %d | Escapes: %d",
									bi.Stats.Swings,
									bi.Stats.KillsEstimate,
									bi.Stats.Escapes
								)
							end
						end
					end
					do
						function a5.startAutoFarm()
							if bi.Running then
								return
							end
							bi.Running = _T
							bi.Stats.StartedAt = a9()
							bi.Stall.StartedAt = nil
							aY("AutoKillLoop")
							aY("AutoReloadToggle")
							aY("InfiniteSpearsToggle")
							aY("AutoEscapeToggle")
							a5.bindTitanFolderWatcher()
							a5.findRefillStations(_T)
							bi.Stats.LastAction = "Scanning Titans"
						end
						function a5.stopAutoFarm()
							bi.Running = _F
							bi.Retreat.Active = _F
							bi.Refill.Refilling = _F
							bi.Stall.StartedAt = nil
							bi.Stats.LastAction = "Idle"
							bi.Stats.LastTargetName = "None"
							bi.Stats.LastTargetDist = 0
							a5.cleanupMovement()
							a5.restoreAllHitboxes()
							if bi.StatusGui then
								bi.StatusGui.Enabled = _F
							end
						end
						function a5.stepAutoFarm(dt)
							if S.Unloaded then
								return
							end
							local bj = aX("AutoKillToggle", _F)
							if not bj then
								if bi.Running then
									a5.stopAutoFarm()
								end
								return
							end
							if not bi.Running then
								a5.startAutoFarm()
							end
							if aI.AutoKillLoop then
								aY("AutoKillLoop")
							end
							a5.bindTitanFolderWatcher()
							if a5.handleEscapeSequence() then
								return
							end
							if a5.stepStreakReset() then
								return
							end
							local bk = bd()
							if not bk then
								bi.Stats.LastAction = "Waiting for Character"
								return
							end
							if a5.checkLowHealthRetreat() then
								return
							end
							a5.checkRefillResultsUI()
							if bi.Refill.Refilling then
								return
							end
							if a5.handleLowGas() then
								return
							end
							if a5.handleWeaponReload() then
								return
							end
							local bl, bm, bn, bo, bq = a5.selectTarget()
							if not bl or not bm then
								bi.Stats.LastTargetName = "None"
								bi.Stats.LastTargetDist = 0
								bi.Stats.LastAction = "No Alive Titans"
								if bi.Movement.BodyVelocity and bi.Movement.BodyVelocity.Parent then
									bi.Movement.BodyVelocity.Velocity = _V3.zero
								end
								return
							end
							local br = (
								bo == "Boss"
								or bo == "Colossal"
								or bo == "AttackTitan"
								or bo == "FemaleTitan"
								or bo == "ArmoredTitan"
							)
							if br then
								local bs = a5.getBossSpecificTarget(bl, bo)
								if bs and bs:IsA("BasePart") then
									bm = bs
									bn = (bm.Position - bk.Position).Magnitude
								end
							end
							bi.Stats.LastTargetName = bl.Name .. " [" .. bo .. "]"
							bi.Stats.LastTargetDist = bn
							a5.applyHitboxModifier(bl, bm, bo)
							a5.stepTransformationAutomation(bl, bo, bm)
							local bs = a5.getStallRemaining(_T)
							if bs > 0 then
								local bt = _mc(_tn(aX("FloatHeightSlider", 250)) or 250, 30, 450)
								local bu = bm.Position + _vn(0, _mn(bt, 160), 0)
								a5.moveTowards(bu, bm.Position)
								bi.Stats.LastAction = _sf("Stalling (%.1fs)", bs)
								return
							end
							local bt = a5.getWeaponType()
							local bu = (bt == "Spears") or (
									aX("AutoUseSpearsToggle", _F) and (a5.getSpearCount() or 0) > 0
								)
							if bu then
								a5.stepSkills(bm)
								if a5.fireThunderSpearAt(bm, bl) then
									return
								end
							end
							local bw = a5.computeApproachPoint(bl, bm, bo, dt)
							a5.moveTowards(bw, bm.Position)
							a5.fireODMGrappleAssist(bm)
							a5.stepSkills(bm)
							a5.performStrike(bm, bl, bo, bq)
						end
						function a5.stepBackgroundRoutines()
							if S.Unloaded then
								return
							end
							a5.sweepDeleteMap()
							a5.stepAutoSkipCutscenes()
							a5.stepMasterySwap()
							a5.updateStatusWindow()
							if not aX("AutoKillToggle", _F) then
								if aI.AutoReloadToggle then
									aY("AutoReloadToggle")
								end
								if aI.InfiniteSpearsToggle then
									aY("InfiniteSpearsToggle")
								end
								if aI.AutoEscapeToggle then
									aY("AutoEscapeToggle")
								end
								a5.handleEscapeSequence()
								a5.handleLowGas()
								a5.handleWeaponReload()
							end
						end
						aD.getTitanModels = a5.collectTitanModels
						aD.getNapePart = a5.getNapePart
						aD.findNearestTitan = function()
							local m, p, d = a5.selectTarget()
							return m, p, d
						end
						aD.cleanupHover = a5.cleanupMovement
						aD.moveTowardsTarget = function(bj)
							return a5.moveTowards(bj)
						end
						aD.performSlash = function(bj)
							return a5.sendSingleSlash(bj)
						end
						local bj = aG.AutoFarmTab
						if bj then
							local bk = a8("StatusWindowToggle")
								or a8("StallSecondsToggle")
								or a8("StallSecondsSlider")
								or a8("StallMinutesToggle")
								or a8("StallMinutesSlider")
							if bk then
								local bl = bj:AddGroupbox("Status & Stall", "clock")
								if a8("StatusWindowToggle") then
									bl:AddToggle("StatusWindowToggle", {
										Text = "Farm Status Window",
										Description = "Shows what your farm is doing",
										Default = _F,
										Callback = function(v)
											aH.StatusWindowToggle = v
											a5.updateStatusWindow()
										end,
									})
								end
								if a8("StallSecondsToggle") then
									bl:AddToggle("StallSecondsToggle", {
										Text = "Stall Seconds",
										Description = "Holds the last titans a few seconds",
										Default = aH.StallSecondsToggle == _T,
										Callback = function(v)
											aH.StallSecondsToggle = v
											bi.Stall.UseSeconds = v
										end,
									})
								end
								if a8("StallSecondsSlider") then
									bl:AddSlider("StallSecondsSlider", {
										Text = "Stall Duration (Seconds)",
										Description = "Seconds to hold them",
										Default = _tn(aH.StallSecondsSlider) or 0,
										Min = 0,
										Max = 120,
										Decimals = 0,
										Suffix = "s",
										Callback = function(v)
											local bm = _tn(v) or 0
											aH.StallSecondsSlider = bm
											bi.Stall.Seconds = bm
										end,
									})
								end
								if a8("StallMinutesToggle") then
									bl:AddToggle("StallMinutesToggle", {
										Text = "Stall Minutes",
										Description = "Holds the last titans a few minutes",
										Default = _F,
										Callback = function(v)
											aH.StallMinutesToggle = v
											bi.Stall.UseMinutes = v
										end,
									})
								end
								if a8("StallMinutesSlider") then
									bl:AddSlider("StallMinutesSlider", {
										Text = "Stall Duration (Minutes)",
										Description = "Minutes to hold them",
										Default = 0,
										Min = 0,
										Max = 15,
										Decimals = 0,
										Suffix = "m",
										Callback = function(v)
											local bm = _tn(v) or 0
											aH.StallMinutesSlider = bm
											bi.Stall.Minutes = bm
										end,
									})
								end
							end
							local bl = a8("TargetPriorityDropdown")
								or a8("NapeExpandToggle")
								or a8("NapeExpandSlider")
								or a8("BossWeakpointScaleSlider")
								or a8("OrbitTargetToggle")
								or a8("OrbitRadiusSlider")
								or a8("OrbitSpeedSlider")
							if bl then
								local bm = bj:AddGroupbox("Targeting & Hitboxes", "crosshair")
								if a8("TargetPriorityDropdown") then
									bm:AddDropdown("TargetPriorityDropdown", {
										Text = "Target Priority",
										Description = "How the scanner picks titans",
										Values = {
											"Nearest",
											"Bosses First",
											"Abnormals First",
											"Crawlers First",
											"Lowest HP",
										},
										Default = "Nearest",
										Callback = function(v)
											local bn = v or "Nearest"
											aH.TargetPriorityDropdown = bn
											bi.AutoFarmConfig.TargetPriority = bn
										end,
									})
								end
								if a8("NapeExpandToggle") then
									bm:AddToggle("NapeExpandToggle", {
										Text = "Expand Weakpoints",
										Description = "Scales titan nape and weakpoint hitboxes",
										Default = _F,
										Callback = function(v)
											aH.NapeExpandToggle = v
											if not v then
												a5.restoreAllHitboxes()
											end
										end,
									})
								end
								if a8("NapeExpandSlider") then
									bm:AddSlider("NapeExpandSlider", {
										Text = "Nape Size Scale",
										Default = 2.0,
										Min = 1.0,
										Max = 6.0,
										Decimals = 1,
										Suffix = "x",
										Callback = function(v)
											aH.NapeExpandSlider = _tn(v) or 2.0
										end,
									})
								end
								if a8("BossWeakpointScaleSlider") then
									bm:AddSlider("BossWeakpointScaleSlider", {
										Text = "Boss Weakpoint Scale",
										Default = 2.5,
										Min = 1.0,
										Max = 8.0,
										Decimals = 1,
										Suffix = "x",
										Callback = function(v)
											aH.BossWeakpointScaleSlider = _tn(v) or 2.5
										end,
									})
								end
								if a8("OrbitTargetToggle") then
									bm:AddToggle("OrbitTargetToggle", {
										Text = "Orbit Around Nape",
										Description = "Strafes around titan weakpoints while hovering",
										Default = _F,
										Callback = function(v)
											aH.OrbitTargetToggle = v
										end,
									})
								end
								if a8("OrbitRadiusSlider") then
									bm:AddSlider("OrbitRadiusSlider", {
										Text = "Orbit Radius",
										Default = 12,
										Min = 4,
										Max = 35,
										Decimals = 0,
										Callback = function(v)
											aH.OrbitRadiusSlider = _tn(v) or 12
										end,
									})
								end
								if a8("OrbitSpeedSlider") then
									bm:AddSlider("OrbitSpeedSlider", {
										Text = "Orbit Speed",
										Default = 3.5,
										Min = 0.5,
										Max = 10.0,
										Decimals = 1,
										Callback = function(v)
											aH.OrbitSpeedSlider = _tn(v) or 3.5
										end,
									})
								end
							end
							local bm = a8("AutoTransformToggle")
								or a8("TransformFormDropdown")
								or a8("TransformOnBossToggle")
								or a8("TransformSkillsToggle")
								or a8("TransformCooldownSlider")
								or a8("AutoUseSpearsToggle")
								or a8("SpearSafeDistanceSlider")
							if bm then
								local bn = bj:AddGroupbox("Shifter & Thunder Spears", "flame")
								if a8("AutoTransformToggle") then
									bn:AddToggle("AutoTransformToggle", {
										Text = "Auto Transform",
										Description = "Shifts into Titan form when charge is ready",
										Default = _F,
										Callback = function(v)
											aH.AutoTransformToggle = v
										end,
									})
								end
								if a8("TransformFormDropdown") then
									bn:AddDropdown("TransformFormDropdown", {
										Text = "Shifter Form",
										Values = { "Auto", "Attack", "Female", "Armored" },
										Default = "Auto",
										Callback = function(v)
											aH.TransformFormDropdown = v or "Auto"
										end,
									})
								end
								if a8("TransformOnBossToggle") then
									bn:AddToggle("TransformOnBossToggle", {
										Text = "Transform On Boss Only",
										Default = _F,
										Callback = function(v)
											aH.TransformOnBossToggle = v
										end,
									})
								end
								if a8("TransformSkillsToggle") then
									bn:AddToggle("TransformSkillsToggle", {
										Text = "Cast Shifter Skills",
										Default = _T,
										Callback = function(v)
											aH.TransformSkillsToggle = v
										end,
									})
								end
								if a8("TransformCooldownSlider") then
									bn:AddSlider("TransformCooldownSlider", {
										Text = "Transform Check Interval",
										Default = 45,
										Min = 5,
										Max = 180,
										Decimals = 0,
										Suffix = "s",
										Callback = function(v)
											aH.TransformCooldownSlider = _tn(v) or 45
										end,
									})
								end
								if a8("AutoUseSpearsToggle") then
									bn:AddToggle("AutoUseSpearsToggle", {
										Text = "Auto Fire Thunder Spears",
										Description = "Launches spears from safe standoff range",
										Default = _F,
										Callback = function(v)
											aH.AutoUseSpearsToggle = v
										end,
									})
								end
								if a8("SpearSafeDistanceSlider") then
									bn:AddSlider("SpearSafeDistanceSlider", {
										Text = "Spear Safe Distance",
										Default = 18,
										Min = 8,
										Max = 60,
										Decimals = 0,
										Callback = function(v)
											local n = _tn(v) or 18
											aH.SpearSafeDistanceSlider = n
											bi.Spear.SafeDistance = n
										end,
									})
								end
							end
							local bn = a8("AttackCooldownSlider")
								or a8("BladeSwingTimeSlider")
								or a8("AirRefillFallbackToggle")
								or a8("HumanizedTimingToggle")
							if bn then
								local bo = bj:AddGroupbox("Combat Tuning", "sliders")
								if a8("AttackCooldownSlider") then
									bo:AddSlider("AttackCooldownSlider", {
										Text = "Swing Cooldown",
										Default = 0.45,
										Min = 0.15,
										Max = 2.0,
										Decimals = 2,
										Suffix = "s",
										Callback = function(v)
											local n = _tn(v) or 0.45
											aH.AttackCooldownSlider = n
											bi.AutoFarmConfig.AttackCooldown = n
										end,
									})
								end
								if a8("BladeSwingTimeSlider") then
									bo:AddSlider("BladeSwingTimeSlider", {
										Text = "Blade Swing Time",
										Default = 0.10,
										Min = 0.03,
										Max = 0.50,
										Decimals = 2,
										Suffix = "s",
										Callback = function(v)
											local n = _tn(v) or 0.10
											aH.BladeSwingTimeSlider = n
											bi.AutoFarmConfig.BladeSwingTime = n
										end,
									})
								end
								if a8("AirRefillFallbackToggle") then
									bo:AddToggle("AirRefillFallbackToggle", {
										Text = "Station Fallback On Air Fail",
										Description = "Flies to supply tanks if mid-air reload fails",
										Default = _T,
										Callback = function(v)
											aH.AirRefillFallbackToggle = v
										end,
									})
								end
								if a8("HumanizedTimingToggle") then
									bo:AddToggle("HumanizedTimingToggle", {
										Text = "Humanized Swing Jitter",
										Default = _F,
										Callback = function(v)
											aH.HumanizedTimingToggle = v
											bi.AutoFarmConfig.HumanizedTiming = v
										end,
									})
								end
							end
						end
						local function bk(bl, fn)
							if type(a0.hookFlagChange) == "function" then
								a0.hookFlagChange(bl, fn)
							else
								local bm = aE and aE.Options and aE.Options[bl]
								local bn = aE and aE.Toggles and aE.Toggles[bl]
								local bo = bm or bn
								if type(bo) == "table" and type(bo.OnChanged) == "function" then
									_pc(bo.OnChanged, bo, fn)
								end
							end
						end
						bk("AutoKillToggle", function(v)
							aH.AutoKillToggle = v
							aY("AutoKillLoop")
							if v then
								a5.startAutoFarm()
							else
								a5.stopAutoFarm()
							end
						end)
						bk("HitAllToggle", function(v)
							bi.AutoFarmConfig.HitAll = v == _T
						end)
						bk("MaxHitTargetsSlider", function(v)
							bi.AutoFarmConfig.MaxHitTargets = _tn(v) or 32
						end)
						bk("BossDamageSlider", function(v)
							bi.AutoFarmConfig.BossDamage = _tn(v) or 1
						end)
						bk("MovementModeDropdown", function(v)
							bi.AutoFarmConfig.MovementMode = _ts(v or "Hover")
						end)
						bk("HoverSpeedSlider", function(v)
							bi.AutoFarmConfig.MoveSpeed = _tn(v) or 150
						end)
						bk("FloatHeightSlider", function(v)
							bi.AutoFarmConfig.FloatHeight = _tn(v) or 250
						end)
						bk("AutoReloadToggle", function(v)
							aY("AutoReloadToggle")
							bi.Refill.AirRefillWorks = nil
							bi.Refill.AirRefillFails = 0
						end)
						bk("InfiniteSpearsToggle", function()
							aY("InfiniteSpearsToggle")
						end)
						bk("AutoEscapeToggle", function()
							aY("AutoEscapeToggle")
						end)
						bk("LowGasToggle", function(v)
							bi.Retreat.Gas = v == _T
						end)
						bk("LowGasSlider", function(v)
							bi.Retreat.GasAt = _tn(v) or 25
						end)
						bk("LowHealthToggle", function(v)
							bi.Retreat.Health = v == _T
						end)
						bk("LowHealthSlider", function(v)
							bi.Retreat.HealthAt = _tn(v) or 35
						end)
						bk("MasteryFarmToggle", function(v)
							bi.MasteryFarmConfig.Enabled = v == _T
							if v and not aX("AutoKillToggle", _F) then
								local bl = (aE and aE.Options and aE.Options.AutoKillToggle)
									or (aE and aE.Toggles and aE.Toggles.AutoKillToggle)
								if bl and type(bl.SetValue) == "function" then
									_pc(bl.SetValue, bl, _T)
								end
							end
						end)
						bk("MasteryModeDropdown", function(v)
							bi.MasteryFarmConfig.Mode = _ts(v or "Blades")
						end)
						bk("DeleteMapToggle", function(v)
							if v then
								bi.World.LastMapSweepAt = 0
								a5.sweepDeleteMap()
							end
						end)
						if type(S.StepHooks) == "table" then
							_tin(S.StepHooks, {
								name = "AOTR_Mod02_AutoFarmMain",
								fn = function(dt)
									if S.Unloaded then
										return
									end
									a5.stepAutoFarm(dt)
								end,
							})
							_tin(S.StepHooks, {
								name = "AOTR_Mod02_WorldAndStatus",
								fn = function()
									if S.Unloaded then
										return
									end
									a5.stepBackgroundRoutines()
								end,
							})
						end
						if type(S.UnloadHooks) == "table" then
							_tin(S.UnloadHooks, function()
								bi.Alive = _F
								a5.stopAutoFarm()
								a5.destroyStatusWindow()
								for _, bl in _ip(a6) do
									if
										_tf(bl) == "RBXScriptConnection"
										or (type(bl) == "table" and type(bl.Disconnect) == "function")
									then
										_pc(function()
											bl:Disconnect()
										end)
									end
								end
								table.clear(a6)
							end)
						end
						aW("Mod02.InitWatcher", a5.bindTitanFolderWatcher)
						if aX("AutoKillToggle", _F) then
							aW("Mod02.AutoStart", a5.startAutoFarm)
						end
					end
				end
			end)()
			if type(aC) == "function" then
				aC(aB)
			end
		end
		do
			local aC = (function()
				return function(aD)
					if type(aD) ~= "table" then
						return
					end
					local aE = aD.Library
					local aF = aD.Tabs or {}
					local S = aD.S
						or { State = {}, Connections = {}, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {} }
					local aG = aD.State or S.State or {}
					local aH = aD.Connections or S.Connections or {}
					local aI = aD.SavedOriginals or {}
					S.State = S.State or aG
					S.Connections = S.Connections or aH
					S.TempConnections = S.TempConnections or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					local aJ = aD.Players
					local aK = aD.ReplicatedStorage
					local aL = aD.RunService
					local aM = aD.UserInputService
					local aN = aD.CollectionService
					local aO = aD.TeleportService
					local aP = aD.HttpService
					local aQ = aD.VirtualInputManager
					local aR = aD.LocalPlayer or (aJ and aJ.LocalPlayer)
					local aS = aD.MODIFIER_LIST
						or {
							"No Perks",
							"No Skills",
							"No Memories",
							"Nightmare",
							"Oddball",
							"Injury Prone",
							"Chronic Injuries",
							"Fog",
							"Glass Cannon",
							"Time Trial",
							"Fatigue",
							"Evolution",
						}
					local aT = aD.RARITY_LIST or { "Common", "Rare", "Epic", "Legendary", "Mythic", "Divine" }
					local aU = aD.safeCall
						or function(_, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							return _pc(fn, ...)
						end
					local aV = aD.getFlag
						or function(aW, aX)
							if aG[aW] ~= nil then
								return aG[aW]
							end
							local aY = aE and aE.Options
							if type(aY) == "table" and type(aY[aW]) == "table" and aY[aW].Value ~= nil then
								return aY[aW].Value
							end
							local aZ = aE and aE.Toggles
							if type(aZ) == "table" and type(aZ[aW]) == "table" and aZ[aW].Value ~= nil then
								return aZ[aW].Value
							end
							return aX
						end
					local aW = aD.clearConnection
						or function(aX)
							local aY = aH[aX]
							if aY then
								if
									_tf(aY) == "RBXScriptConnection"
									or (type(aY) == "table" and type(aY.Disconnect) == "function")
								then
									_pc(function()
										aY:Disconnect()
									end)
								end
								aH[aX] = nil
							end
						end
					local aX = aD.getCharacter or function()
						return aR and aR.Character or nil
					end
					local aY = aD.getRoot
						or function()
							local aZ = aX()
							return aZ and (aZ:FindFirstChild("HumanoidRootPart") or aZ.PrimaryPart) or nil
						end
					local aZ = aD.getHumanoid
						or function()
							local a0 = aX()
							return a0 and a0:FindFirstChildOfClass("Humanoid") or nil
						end
					local a0 = aD.findRemoteByName
						or function(a1)
							if not aK then
								return nil
							end
							local a2 = aK:FindFirstChild("Assets")
							local a3 = (a2 and a2:FindFirstChild("Remotes")) or aK:FindFirstChild("Remotes", _T)
							if a3 then
								local a4 = a3:FindFirstChild(a1, _T)
								if a4 then
									return a4
								end
							end
							local a4 = aK:FindFirstChild(a1, _T)
							if a4 and (a4:IsA("RemoteEvent") or a4:IsA("RemoteFunction")) then
								return a4
							end
							return nil
						end
					local a1 = aD.getRemote
						or function(...)
							local a2 = a0("GET") or a0("Get") or a0("RemoteFunction")
							if a2 and a2:IsA("RemoteFunction") then
								return aU("GetRemote", a2.InvokeServer, a2, ...)
							end
							return _F, nil
						end
					local a2 = aD.postRemote
						or function(...)
							local a3 = a0("POST") or a0("Post") or a0("RemoteEvent")
							if a3 and a3:IsA("RemoteEvent") then
								return aU("PostRemote", a3.FireServer, a3, ...)
							end
							return _F
						end
					local a3 = aD.tapKey
						or function(a4, a5)
							if not aQ then
								return
							end
							aU("TapKey", function()
								aQ:SendKeyEvent(_T, a4, _F, game)
								if a5 and a5 > 0 then
									_tkw(a5)
								end
								aQ:SendKeyEvent(_F, a4, _F, game)
							end)
						end
					local a4 = aD.getTitanModels
						or function()
							local a5 = {}
							local a6 = workspace and workspace:FindFirstChild("Titans")
							if a6 then
								for _, m in _ip(a6:GetChildren()) do
									if m:IsA("Model") then
										local a7 = m:FindFirstChildOfClass("Humanoid")
										if not a7 or a7.Health > 0 then
											_tin(a5, m)
										end
									end
								end
							end
							return a5
						end
					local a5 = aD.getNapePart
						or function(a6)
							if not a6 then
								return nil
							end
							local a7 = a6:FindFirstChild("Hitboxes")
							local a8 = a7 and a7:FindFirstChild("Hit")
							local a9 = (a8 and a8:FindFirstChild("Nape")) or a6:FindFirstChild("Nape", _T)
							if a9 and a9:IsA("BasePart") then
								return a9
							end
							return a6.PrimaryPart
								or a6:FindFirstChild("HumanoidRootPart")
								or a6:FindFirstChildWhichIsA("BasePart")
						end
					local a6 = aD.moveTowardsTarget
						or function(a7)
							local a8 = aY()
							if a8 and a7 then
								a8.CFrame = _cf(a7)
							end
						end
					local a7 = aD.cleanupHover or function()
						local a8 = aZ()
						if a8 then
							a8.PlatformStand = _F
						end
					end
					local a8 = aD.performSlash
						or function(a9)
							if a9 then
								a2("Hitboxes", "Register", a9, math.random(400, 1200) / 10, 0.1)
							end
						end
					local a9 = aD.sendWebhook
						or function(a_, ba)
							if aE and type(aE.Notify) == "function" then
								aE:Notify({ Title = _ts(a_ or "Webhook"), Description = _ts(ba or ""), Time = 3 })
							end
						end
					aD.ModeExt = aD.ModeExt or {}
					local a_ = aD.ModeExt
					a_.Constants = a_.Constants or {}
					a_.Runtime = a_.Runtime or {}
					a_.Common = a_.Common or {}
					a_.Missions = a_.Missions or {}
					a_.Raids = a_.Raids or {}
					a_.Waves = a_.Waves or {}
					a_.UI = a_.UI or {}
					local C = a_.Constants
					local RT = a_.Runtime
					local ba = a_.Common
					local bc = a_.Missions
					local bd = a_.Raids
					local be = a_.Waves
					local bf = a_.UI
					do
						local bh = {
							StallMinutesToggle = _F,
							StallMinutesSlider = 0,
							StallSecondsToggle = _F,
							StallSecondsSlider = 0,
							MissionFailsafeToggle = _T,
							EscortFocusToggle = _T,
							DefenseFocusToggle = _T,
							SupplyAutoCollectToggle = _T,
							AutoNextObjectiveToggle = _T,
							RaidObjectiveDropdown = "Skirmish",
							RaidWeakspotPriorityToggle = _T,
							RaidCrystalBreakerToggle = _T,
							RaidLimbTargetToggle = _T,
							RaidAberrantModeToggle = _F,
							RaidMinCreditSlider = 5,
							WavesAutoSkipToggle = _F,
							WavesTurretPriorityToggle = _T,
							WavesSupplyPriorityToggle = _T,
							WavesUpgradeToggle = _F,
							WavesRefillToggle = _F,
							WavesRefillMidWave = _F,
							WavesRefillKeep = 3,
						}
						for k, v in _pr(bh) do
							if aG[k] == nil then
								aG[k] = v
							end
						end
					end
					do
						C.PrimaryPlaceId = 13379208636
						C.MenuPlaceId = 14916516914
						C.AllPlaceIds = {
							13379208636,
							13379349730,
							13904207646,
							14012874501,
							14638336319,
							14916516914,
							14932214603,
							15030367419,
							15220308770,
							15374465998,
							15824912319,
							17688739434,
							112374853034490,
							126678335159530,
						}
						C.SidePlaces = { [13379208636] = _T, [14916516914] = _T }
						C.MODE_NAMES = { "Missions", "Raids", "Waves" }
						C.BEST_EXP = "Best EXP"
						C.DISPLAY_TO_INTERNAL_MAP = {
							["Shiganshina"] = "Shiganshina",
							["Trost"] = "Trost",
							["Outskirts"] = "Outskirts",
							["Giant Forest"] = "Giant_Forest",
							["Utgard Castle"] = "Utgard_Castle",
							["Attack Titan"] = "Attack_Titan",
							["Armored Titan"] = "Armored_Titan",
							["Female Titan"] = "Female_Titan",
							["Colossal Titan"] = "Colossal_Titan",
							["Waves"] = "Waves",
						}
						C.INTERNAL_TO_DISPLAY_MAP = {
							["Shiganshina"] = "Shiganshina",
							["Trost"] = "Trost",
							["Outskirts"] = "Outskirts",
							["Giant_Forest"] = "Giant Forest",
							["Giant Forest"] = "Giant Forest",
							["Utgard_Castle"] = "Utgard Castle",
							["Utgard Castle"] = "Utgard Castle",
							["Attack_Titan"] = "Attack Titan",
							["Attack Titan"] = "Attack Titan",
							["Armored_Titan"] = "Armored Titan",
							["Armored Titan"] = "Armored Titan",
							["Female_Titan"] = "Female Titan",
							["Female Titan"] = "Female Titan",
							["Colossal_Titan"] = "Colossal Titan",
							["Colossal Titan"] = "Colossal Titan",
							["Waves"] = "Waves",
						}
						C.MAP_ORDER = {
							Missions = { "Shiganshina", "Trost", "Outskirts", "Giant_Forest", "Utgard_Castle" },
							Raids = { "Attack_Titan", "Armored_Titan", "Female_Titan", "Colossal_Titan" },
							Waves = { "Waves" },
						}
						C.FALLBACK_OBJECTIVES = {
							Missions = {
								Shiganshina = { "Skirmish", "Defend", "Supply", "Escort" },
								Trost = { "Skirmish", "Defend", "Supply", "Escort" },
								Outskirts = { "Skirmish", "Supply", "Escort" },
								Giant_Forest = { "Skirmish", "Escort", "Supply" },
								Utgard_Castle = { "Skirmish", "Defend" },
							},
							Raids = {
								Attack_Titan = { "Attack Titan" },
								Armored_Titan = { "Armored Titan" },
								Female_Titan = { "Female Titan" },
								Colossal_Titan = { "Colossal Titan" },
							},
							Waves = { Waves = { "Waves" } },
						}
						C.FALLBACK_DIFFICULTY = {
							Missions = { "Easy", "Normal", "Hard", "Severe", "Aberrant" },
							Raids = { "Normal", "Hard", "Severe", "Aberrant", "Hardest" },
							Waves = { "Easy", "Normal", "Hard", "Severe", "Aberrant" },
						}
						C.FALLBACK_EXP = {
							Map = { Shiganshina = 0, Trost = 15, Outskirts = 30, Giant_Forest = 45, Utgard_Castle = 60 },
							Objective = { Skirmish = 0, Supply = 10, Defend = 15, Escort = 20 },
							Boost = 25,
						}
						C.ALL_MODIFIERS = {
							"No Perks",
							"No Skills",
							"No Memories",
							"Nightmare",
							"Oddball",
							"Injury Prone",
							"Chronic Injuries",
							"Fog",
							"Glass Cannon",
							"Time Trial",
							"Fatigue",
							"Evolution",
							"Boring",
							"Simple",
						}
						C.RARITY_RANK = {}
						for bh, bi in _ip(aT) do
							C.RARITY_RANK[bi] = bh
							C.RARITY_RANK[_slw(bi)] = bh
						end
						C.HQ_UPGRADE_MAP = { ["Max HP"] = "Max", ["Regen"] = "Regen", ["Revive"] = "Revive" }
						C.RAID_CONFIGS = {
							["Attack Titan"] = {
								InternalName = "Attack_Titan",
								ModelNames = { "Attack_Titan", "Attack Titan", "Eren_Titan", "Eren" },
								WeakspotNames = { "WeakPoint", "WeakSpot", "Jaw", "Chest", "Heart", "Spine", "Eyes", "Nape" },
								LimbNames = {
									"LeftArm",
									"RightArm",
									"LeftLeg",
									"RightLeg",
									"Arm",
									"Leg",
									"Shoulder",
									"Knee",
									"Ankle",
								},
								CrystalNames = {},
								HoverOffset = _vn(0, 14, 0),
								SafeOrbitRadius = 22,
								UseNukePhase = _T,
								HasCannons = _F,
								DamageCreditMin = 5,
							},
							["Armored Titan"] = {
								InternalName = "Armored_Titan",
								ModelNames = { "Armored_Titan", "Armored Titan", "Reiner_Titan", "Armored" },
								WeakspotNames = {
									"Armor",
									"Plate",
									"ChestPlate",
									"ShoulderPlate",
									"Joint",
									"WeakPoint",
									"WeakSpot",
									"Nape",
								},
								LimbNames = {
									"LeftKnee",
									"RightKnee",
									"LeftAnkle",
									"RightAnkle",
									"Knee",
									"Ankle",
									"LeftArm",
									"RightArm",
								},
								CrystalNames = { "ArmorCrystal", "PlateCrystal" },
								HoverOffset = _vn(0, 12, 0),
								SafeOrbitRadius = 24,
								UseNukePhase = _F,
								HasCannons = _F,
								DamageCreditMin = 5,
							},
							["Female Titan"] = {
								InternalName = "Female_Titan",
								ModelNames = { "Female_Titan", "Female Titan", "Annie_Titan", "Female" },
								WeakspotNames = { "Eyes", "Eye", "WeakPoint", "WeakSpot", "Tendon", "Ankle", "Nape" },
								LimbNames = {
									"LeftAnkle",
									"RightAnkle",
									"Ankle",
									"LeftArm",
									"RightArm",
									"LeftLeg",
									"RightLeg",
									"Hamstring",
								},
								CrystalNames = { "Crystal", "Hardening", "IceCrystal", "CrystalShield" },
								HoverOffset = _vn(0, 13, 0),
								SafeOrbitRadius = 20,
								UseNukePhase = _F,
								HasCannons = _F,
								DamageCreditMin = 5,
							},
							["Colossal Titan"] = {
								InternalName = "Colossal_Titan",
								ModelNames = { "Colossal_Titan", "Colossal Titan", "Bertholdt_Titan", "Colossal" },
								WeakspotNames = { "Nape", "Head", "Eyes", "WeakPoint", "WeakSpot", "SteamVent", "Neck" },
								LimbNames = { "LeftArm", "RightArm", "Shoulder", "Hand" },
								CrystalNames = {},
								HoverOffset = _vn(0, 18, 0),
								SafeOrbitRadius = 32,
								UseNukePhase = _T,
								HasCannons = _T,
								DamageCreditMin = 5,
							},
						}
						C.WAVE_ZONE_CANDIDATES = {
							Replenish = { "Replenish", "Repair", "HQRepair", "Desk", "CommandDesk" },
							HQUpgrade = { "Upgrades", "HQUpgrades", "Max", "Regen", "Revive", "HQ" },
							Market = { "Market", "Shop", "Perks", "PerkShop", "Merchant" },
							Refills = { "Refills", "Refill", "Supply", "Supplies", "Blades", "Gas" },
							GearUpgrade = { "Upgrade", "GearUpgrade", "Blacksmith", "Forge" },
							Crates = { "Crate", "Crates", "SkillCrate", "Skills" },
						}
					end
					do
						RT.StorageModules = RT.StorageModules or {}
						RT.Data = RT.Data or nil
						RT.Revision = RT.Revision or 0
						RT.StartBusy = RT.StartBusy or nil
						RT.StartBusyOwner = RT.StartBusyOwner or nil
						RT.StartSource = RT.StartSource or nil
						RT.AutoStart = RT.AutoStart or _F
						RT.AutoSkip = RT.AutoSkip or _F
						RT.AutoRetry = RT.AutoRetry or _F
						RT.AutoReturnLobby = RT.AutoReturnLobby or _F
						RT.ReturnAfter = RT.ReturnAfter or 0
						RT.ReturnTo = RT.ReturnTo or "Lobby"
						RT.SessionRuns = RT.SessionRuns or 0
						RT.Retry = RT.Retry or { Missions = _F, Raids = _F, Waves = _F }
						RT.Mods = RT.Mods or {}
						RT.ModsSteered = RT.ModsSteered or _F
						RT.Stall = RT.Stall
							or { UseMinutes = _F, Minutes = 0, UseSeconds = _F, Seconds = 0, StartedAt = nil, Wave = nil }
						RT.Failsafe = RT.Failsafe or { LastProgress = nil, LastProgressAt = os.clock(), Triggered = _F }
						RT.Colossal = RT.Colossal or { BlindTitans = _F, Cannons = _F, CannonHits = 5, Nuke = _F }
						RT.OnCannon = RT.OnCannon or _F
						RT.LastCannonAt = RT.LastCannonAt or 0
						RT.LastBlindAt = RT.LastBlindAt or 0
						RT.Raid = RT.Raid
							or {
								Phase = "Idle",
								LastBossSeenAt = 0,
								ChestsClaimedRun = nil,
								LastChestAttemptAt = 0,
								RunStartAt = 0,
								ReplayAt = 0,
							}
						RT.RaidChests = RT.RaidChests or { Raider = _F, Emperor = _F }
						RT.Waves = RT.Waves
							or {
								Vote = _F,
								Bosses = _F,
								Crates = _F,
								DieAt = _F,
								DieWave = 50,
								Repair = _F,
								RepairBelow = 60,
								HQUpgrades = _F,
								HQPick = { ["Max HP"] = _T, ["Regen"] = _T },
								BuyPerks = _F,
								PerkRarity = "Rare",
								Reserve = 1500,
								EquipBest = _F,
								Upgrade = _F,
								BuyRefills = _F,
								MidWaveRefills = _F,
								KeepRefills = 3,
								AutoSkip = _F,
								TurretPriority = _T,
								SupplyPriority = _T,
							}
						RT.WaveState = RT.WaveState
							or {
								RunId = nil,
								Shopped = _F,
								DiedAt = 0,
								LastVoteAt = 0,
								LastRepairAt = 0,
								LastHQUpgradeAt = 0,
								LastMarketAt = 0,
								LastRefillBuyAt = 0,
								LastGearUpgradeAt = 0,
								LastCrateAt = 0,
								LastEquipAt = 0,
								LastWebhookWave = 0,
								BoughtMarketItems = {},
								MaxedHQUpgrades = {},
							}
						RT.WavesBusy = RT.WavesBusy or _F
						RT.WaveGold = RT.WaveGold or nil
						RT.RefreshQueued = RT.RefreshQueued or _F
						RT.LoadingConfigUntil = RT.LoadingConfigUntil or 0
						RT.UI = RT.UI or {}
						RT.LastStepTimes = RT.LastStepTimes or { Missions = 0, Raids = 0, Waves = 0, Monitor = 0 }
						RT.LastObjectiveActionAt = RT.LastObjectiveActionAt or 0
						RT.LastRetryAt = RT.LastRetryAt or 0
						RT.LastSkipAt = RT.LastSkipAt or 0
					end
					do
						function ba.formatNumber(bh)
							local n = _tn(bh)
							if not n then
								return "-"
							end
							local s = _ts(_mf(n + 0.5))
							local bi, bj = s:match("^(-?)(%d+)$")
							if bj then
								return bi .. bj:reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
							end
							return s
						end
						function ba.inMenu()
							if game.PlaceId == C.MenuPlaceId then
								return _T
							end
							local pg = aR and aR:FindFirstChild("PlayerGui")
							if pg then
								local bh = pg:FindFirstChild("Menu")
									or pg:FindFirstChild("MainMenu")
									or pg:FindFirstChild("Slots")
								if bh and bh:IsA("ScreenGui") and bh.Enabled then
									return _T
								end
							end
							return _F
						end
						function ba.inLobby()
							if game.PlaceId == C.PrimaryPlaceId then
								return _T
							end
							if workspace then
								local bh = workspace:GetAttribute("Type")
								if bh == "Lobby" then
									return _T
								end
								if workspace:FindFirstChild("Missions") and not workspace:FindFirstChild("Titans") then
									return _T
								end
							end
							return _F
						end
						function ba.inMission()
							if ba.inLobby() or ba.inMenu() then
								return _F
							end
							if C.SidePlaces[game.PlaceId] then
								return _F
							end
							return _T
						end
						function ba.currentModeType()
							if ba.inMenu() then
								return "Menu"
							end
							if ba.inLobby() then
								return "Lobby"
							end
							local bh = workspace and workspace:GetAttribute("Type")
							if bh then
								return _ts(bh)
							end
							return "Missions"
						end
						function ba.inWaves()
							return workspace ~= nil and workspace:GetAttribute("Type") == "Waves"
						end
						function ba.inRaids()
							return workspace ~= nil and workspace:GetAttribute("Type") == "Raids"
						end
						function ba.resolveInterface()
							local pg = aR and aR:FindFirstChild("PlayerGui")
							if not pg then
								return nil
							end
							return pg:FindFirstChild("Interface") or pg:FindFirstChild("HUD") or pg
						end
						function ba.findPath(bh, ...)
							local bi = bh
							for i = 1, _sl("#", ...) do
								if not bi then
									return nil
								end
								local bj = _sl(i, ...)
								if type(bj) == "string" then
									bi = bi:FindFirstChild(bj)
								end
							end
							return bi
						end
						function ba.getHudTop()
							local bh = ba.resolveInterface()
							if not bh then
								return nil
							end
							return ba.findPath(bh, "HUD", "Main", "Top") or bh:FindFirstChild("Top", _T)
						end
						function ba.getStorageModule(bh)
							if RT.StorageModules[bh] then
								return RT.StorageModules[bh]
							end
							if not aK then
								return nil
							end
							local bi = aK:FindFirstChild("Modules")
							local bj = bi and bi:FindFirstChild("Storage")
							local bk = bj and bj:FindFirstChild(bh)
							if not bk then
								local bl = aK:FindFirstChild("Assets")
								local bm = bl and bl:FindFirstChild("Modules")
								local bn = bm and bm:FindFirstChild("Storage")
								bk = bn and bn:FindFirstChild(bh)
							end
							if bk and bk:IsA("ModuleScript") and type(require) == "function" then
								local ok, bl = _pc(require, bk)
								if ok and type(bl) == "table" then
									RT.StorageModules[bh] = bl
									return bl
								end
							end
							return nil
						end
						function ba.fetchData(bh)
							local bi = os.clock()
							if not bh and type(RT.Data) == "table" and (bi - (RT.LastDataFetch or 0)) < 2.0 then
								return RT.Data
							end
							RT.LastDataFetch = bi
							local ok, bj = a1("Functions", "Copy")
							if not ok or type(bj) ~= "table" then
								ok, bj = a1("S_Data", "Copy")
							end
							if ok and type(bj) == "table" and type(bj.Slots) == "table" then
								RT.Data = bj
								RT.Revision += 1
								return RT.Data
							end
							return RT.Data
						end
						function ba.getSlotData(bh)
							local d = bh or RT.Data
							if type(d) ~= "table" or type(d.Slots) ~= "table" then
								return nil
							end
							local bi = d.ActiveSlot or d.Slot or aG.SelectSlotDropdown or "A"
							if type(d.Slots[bi]) == "table" then
								return d.Slots[bi]
							end
							for _, bj in _pr(d.Slots) do
								if type(bj) == "table" then
									return bj
								end
							end
							return nil
						end
						function ba.inventoryCount(bh, bi)
							local bj = type(bh) == "table" and bh.Inventory
							if type(bj) ~= "table" then
								return 0
							end
							for _, bk in _pr(bj) do
								if type(bk) == "table" and bk[bi] ~= nil then
									local bl = bk[bi]
									if type(bl) == "number" then
										return _mx(0, _mf(bl))
									elseif type(bl) == "table" then
										local q = _tn(bl.Quantity or bl.Count or bl.Amount) or 0
										return _mx(0, _mf(q))
									end
								end
							end
							return 0
						end
						function ba.getPerkRarity(bh)
							if type(bh) ~= "string" then
								return "Common"
							end
							local bi = ba.getStorageModule("Perks")
							if type(bi) == "table" then
								if not RT.PerkRarityCache then
									RT.PerkRarityCache = {}
									for bj, bk in _pr(bi) do
										if type(bk) == "table" then
											for bl in _pr(bk) do
												RT.PerkRarityCache[bl] = bj == "Secret" and "Mythic" or _ts(bj)
											end
										end
									end
								end
								if RT.PerkRarityCache[bh] then
									return RT.PerkRarityCache[bh]
								end
							end
							return "Common"
						end
						function ba.livingRoot(bh)
							local c = bh or aX()
							if not c then
								return nil
							end
							local bi = c:FindFirstChildOfClass("Humanoid")
							if not bi or bi.Health <= 0 then
								return nil
							end
							return c:FindFirstChild("HumanoidRootPart") or c.PrimaryPart
						end
						function ba.getPosition(bh)
							if _tf(bh) == "Vector3" then
								return bh
							elseif _tf(bh) == "CFrame" then
								return bh.Position
							elseif _tf(bh) == "Instance" then
								if bh:IsA("Player") then
									local c = bh.Character
									local r = c and (c:FindFirstChild("HumanoidRootPart") or c.PrimaryPart)
									return r and r.Position or nil
								elseif bh:IsA("BasePart") then
									return bh.Position
								elseif bh:IsA("Model") then
									local ok, bi = _pc(bh.GetPivot, bh)
									if ok and bi then
										return bi.Position
									end
									local bp = bh:FindFirstChildWhichIsA("BasePart", _T)
									return bp and bp.Position or nil
								elseif bh:IsA("Attachment") then
									return bh.WorldPosition
								else
									local bp = bh:FindFirstChildWhichIsA("BasePart", _T)
									return bp and bp.Position or nil
								end
							end
							return nil
						end
						function ba.aimRotation(bh, bi)
							local bj = ba.getPosition(bi)
							if not bh or not bj then
								return nil
							end
							local bk = bj - bh.Position
							if bk.Magnitude < 0.05 then
								return nil
							end
							local cf = _CF.lookAt(bh.Position, bj)
							return cf.Rotation
						end
						function ba.travelTo(bh, bi)
							local bj = ba.livingRoot()
							if not bj or not bh then
								return _F
							end
							local bk = aV("MovementModeDropdown", "Hover")
							local bl = (bh - bj.Position).Magnitude
							if bk == "Instant" or bl <= 4 then
								bj.AssemblyLinearVelocity = _V3.zero
								bj.CFrame = _cf(bh)
								return _T
							end
							local bm = _tn(bi) or _tn(aV("HoverSpeedSlider", 150)) or 150
							a6(bh)
							if (bh - bj.Position).Magnitude <= _mx(8, bm * 0.08) then
								return _T
							end
							return _F
						end
						function ba.getTitanHealth(bh)
							if not bh then
								return 0, 0
							end
							local bi = bh:FindFirstChildOfClass("Humanoid")
							if bi then
								return bi.Health, bi.MaxHealth
							end
							local hp = _tn(bh:GetAttribute("Health")) or 0
							local bj = _tn(bh:GetAttribute("MaxHealth") or bh:GetAttribute("Max_Health")) or _mx(hp, 1)
							return hp, bj
						end
						function ba.isTitanAlive(bh)
							if not bh or not bh.Parent then
								return _F
							end
							local bi = bh:GetAttribute("State")
							if bi == "Dead" or bi == "Dying" or bh:GetAttribute("Dead") == _T then
								return _F
							end
							local hp = ba.getTitanHealth(bh)
							if hp <= 0 then
								local bj = bh:FindFirstChildOfClass("Humanoid")
								if bj then
									return _F
								end
							end
							local bj = a5(bh)
							if bj and bj:IsA("BasePart") and bj.Parent then
								return _T
							end
							return _F
						end
						function ba.isBossTitan(bh)
							if not bh then
								return _F
							end
							if bh:GetAttribute("Boss") == _T or bh:GetAttribute("IsBoss") == _T then
								return _T
							end
							local bi = bh.Name
							if
								bi == "Attack_Titan"
								or bi == "Armored_Titan"
								or bi == "Female_Titan"
								or bi == "Colossal_Titan"
							then
								return _T
							end
							if bi:find("Boss") or bi:find("Abnormal") or bi:find("Aberrant") or bi:find("Shifter") then
								return _T
							end
							return _F
						end
						function ba.hasModifier(bh, bi)
							local bj = bh or workspace
							if not bj then
								return _F
							end
							local bk = bj:GetAttribute("Modifiers")
							if type(bk) == "string" then
								return _sfi(bk, bi, 1, _T) ~= nil
							end
							return _F
						end
						function ba.getRefillStationPart()
							if not workspace then
								return nil
							end
							for _, bh in _ip({ "Climbable", "Unclimbable" }) do
								local bi = workspace:FindFirstChild(bh)
								if bi then
									for _, bj in _ip(bi:GetDescendants()) do
										if bj.Name == "Refill" and bj:IsA("BasePart") then
											return bj
										end
									end
								end
							end
							local bh = workspace:FindFirstChild("Refill", _T)
							if bh and bh:IsA("BasePart") then
								return bh
							end
							return nil
						end
						function ba.triggerPromptOrClick(bh)
							if not bh then
								return _F
							end
							local bi = bh:IsA("ProximityPrompt") and bh
								or bh:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if bi and bi.Enabled then
								if type(fireproximityprompt) == "function" then
									local ok = _pc(fireproximityprompt, bi)
									if ok then
										return _T
									end
								end
								_pc(function()
									bi:InputHoldBegin()
									_tkw(_mn(bi.HoldDuration or 0.1, 0.35))
									bi:InputHoldEnd()
								end)
								return _T
							end
							local cd = bh:IsA("ClickDetector") and bh or bh:FindFirstChildWhichIsA("ClickDetector", _T)
							if cd and type(fireclickdetector) == "function" then
								_pc(fireclickdetector, cd)
								return _T
							end
							return _F
						end
						function ba.leaveToLobby()
							_pc(function()
								a1("S_Missions", "Leave")
							end)
							local bh = _ts(aV("PrivateServerCode", "") or "")
							if bh == "" then
								bh = nil
							end
							_pc(function()
								a1("Functions", "Teleport", "Lobby", bh)
							end)
							_tkd(2.5, function()
								if S.Unloaded then
									return
								end
								if not ba.inLobby() and aO and aR then
									local bi = (RT.ReturnTo == "Menu") and C.MenuPlaceId or C.PrimaryPlaceId
									_pc(aO.Teleport, aO, bi, aR)
								end
							end)
						end
					end
					do
						function bc.toInternalMap(bh)
							local s = _ts(bh or "")
							return C.DISPLAY_TO_INTERNAL_MAP[s] or (s:gsub(" ", "_"))
						end
						function bc.toDisplayMap(bh)
							local s = _ts(bh or "")
							return C.INTERNAL_TO_DISPLAY_MAP[s] or (s:gsub("_", " "))
						end
						function bc.ObjectiveTable(bh)
							local m = bh or "Missions"
							local bi = ba.getStorageModule("Objectives")
							local bj = type(bi) == "table" and bi[m]
							if type(bj) == "table" and next(bj) ~= nil then
								return bj
							end
							return C.FALLBACK_OBJECTIVES[m] or {}
						end
						function bc.MapsFor(bh)
							local m = bh or "Missions"
							local bi = bc.ObjectiveTable(m)
							local bj = {}
							local bk = {}
							for _, bl in _ip(C.MAP_ORDER[m] or {}) do
								if bi[bl] then
									_tin(bj, bc.toDisplayMap(bl))
									bk[bl] = _T
								end
							end
							local bl = {}
							for bm in _pr(bi) do
								if not bk[bm] then
									_tin(bl, bc.toDisplayMap(bm))
								end
							end
							table.sort(bl)
							for _, bm in _ip(bl) do
								_tin(bj, bm)
							end
							if m == "Missions" and #bj > 1 then
								_tin(bj, 1, C.BEST_EXP)
							end
							return bj
						end
						function bc.ObjectivesFor(bh, bi)
							local m = bh or "Missions"
							if bi == C.BEST_EXP then
								local bj = {}
								local bk = {}
								for _, bl in _ip(bc.MapsFor(m)) do
									if bl ~= C.BEST_EXP then
										for _, bm in _ip(bc.ObjectivesFor(m, bl)) do
											if not bk[bm] then
												bk[bm] = _T
												_tin(bj, bm)
											end
										end
									end
								end
								return bj
							end
							local bj = bc.ObjectiveTable(m)
							local bk = bc.toInternalMap(bi)
							local bl = bj[bk] or bj[bi]
							if type(bl) == "table" then
								return table.clone(bl)
							end
							return { "Skirmish" }
						end
						function bc.DifficultyTable(bh)
							local m = bh or "Missions"
							local bi = ba.getStorageModule("Values")
							local bj = type(bi) == "table"
								and type(bi["Difficulty_" .. "Potential"]) == "table"
								and bi["Difficulty_" .. "Potential"][m]
							if type(bj) == "table" and #bj > 0 then
								return bj
							end
							return C.FALLBACK_DIFFICULTY[m] or { "Easy", "Normal", "Hard", "Severe", "Aberrant" }
						end
						function bc.MinimumFor(bh, bi, bj)
							if bh ~= "Raids" then
								return 1
							end
							local bk = bc.ObjectivesFor(bh, bi)
							local bl = _tfd(bk, bj)
							if bl and bl >= 2 then
								return 3
							end
							return 1
						end
						function bc.DifficultiesFor(bh, bi, bj)
							local m = bh or "Missions"
							local bk = bc.DifficultyTable(m)
							local bl = bc.MinimumFor(m, bi, bj)
							local bm = {}
							for i, bn in _ip(bk) do
								if i >= bl then
									local bo = type(bn) == "table" and bn[1] or bn
									if type(bo) == "string" then
										_tin(bm, bo)
									end
								end
							end
							if #bm == 0 then
								bm = table.clone(C.FALLBACK_DIFFICULTY[m] or { "Hard" })
							end
							if m == "Raids" and not _tfd(bm, "Hardest") then
								_tin(bm, "Hardest")
							end
							return bm
						end
						function bc.ExpTables()
							local bh = ba.getStorageModule("RewardsUI")
							local bi = {
								Map = C.FALLBACK_EXP.Map,
								Objective = C.FALLBACK_EXP.Objective,
								Boost = C.FALLBACK_EXP.Boost,
							}
							if type(bh) == "table" then
								if type(bh.Map_Multipliers) == "table" then
									bi.Map = bh.Map_Multipliers
								end
								if type(bh.Objective_Multipliers) == "table" then
									bi.Objective = bh.Objective_Multipliers
								end
								if type(bh.Boost_Multipliers) == "table" and _tn(bh.Boost_Multipliers.Mission) then
									bi.Boost = _tn(bh.Boost_Multipliers.Mission)
								end
							end
							return bi
						end
						function bc.MissionExp(bh, bi)
							local bj = bc.ExpTables()
							local bk = _tn(bj.Objective[bi]) or _tn(bj.Map[bh]) or 0
							if bj.Objective[bi] and bj.Map[bh] then
								bk = _tn(bj.Map[bh]) + _tn(bj.Objective[bi])
							end
							local bl = workspace and workspace:GetAttribute("Boosted_Mission")
							local bm = _F
							if bl ~= nil then
								if bl == bh or bc.toInternalMap(bl) == bc.toInternalMap(bh) then
									bm = _T
									bk += bj.Boost
								end
							end
							return bk, bm
						end
						function bc.BestExpMap(bh)
							local bi = bh or "Skirmish"
							local bj, bk, bl = nil, nil, _F
							for _, bm in _ip(bc.MapsFor("Missions")) do
								if bm ~= C.BEST_EXP then
									local bn = bc.ObjectivesFor("Missions", bm)
									if _tfd(bn, bi) then
										local bo = bc.toInternalMap(bm)
										local xp, bq = bc.MissionExp(bo, bi)
										if not bj or xp > bj then
											bj = xp
											bk = bo
											bl = bq
										end
									end
								end
							end
							return bk or "Utgard_Castle", bj or 0, bl
						end
						function bc.ModifierNames(bh)
							local bi = ba.getStorageModule("Modifiers")
							local bj = type(bi) == "table" and bi.Gamemodes
							local bk = type(bj) == "table" and (bj[bh or "Missions"] or bj.Other)
							local bl = {}
							if type(bk) == "table" then
								for _, bm in _ip(bk) do
									if type(bm) == "table" and type(bm.Tag) == "string" then
										_tin(bl, bm.Tag)
									elseif type(bm) == "string" then
										_tin(bl, bm)
									end
								end
							end
							if #bl == 0 then
								return table.clone(aS)
							end
							return bl
						end
						function bc.keepOrFirst(bh, bi, bj)
							if not bh or type(bi) ~= "table" or #bi == 0 then
								return
							end
							_pc(function()
								if type(bh.SetValues) == "function" then
									bh:SetValues(bi)
								end
								local bk = bj
								if bk ~= nil and _tfd(bi, bk) then
									bh:SetValue(bk)
									return
								end
								local bl = bh.Value
								if bl ~= nil and _tfd(bi, bl) then
									bh:SetValue(bl)
									return
								end
								bh:SetValue(bi[1])
							end)
						end
						function bc.UpdateExpPickLabel()
							local bh = RT.UI.ExpPick
							if not bh or type(bh.SetText) ~= "function" then
								return
							end
							local bi = aV("StartTypeDropdown", "Missions")
							local bj = aV("MapDropdown", C.BEST_EXP)
							local bk = aV("ObjectiveDropdown", "Skirmish")
							if bi ~= "Missions" then
								_pc(bh.SetText, bh, _sf("Mode: %s | %s", _ts(bi), _ts(bj)))
								return
							end
							if bj == C.BEST_EXP then
								local bl, bm, bn = bc.BestExpMap(bk)
								if bl then
									local bo = bn and " (boosted)" or ""
									_pc(
										bh.SetText,
										bh,
										_sf("EXP pick: %s +%s%% EXP%s", bc.toDisplayMap(bl), _ts(bm), bo)
									)
								else
									_pc(bh.SetText, bh, "EXP pick: no map offers this objective")
								end
							else
								local bl = bc.toInternalMap(bj)
								local bm, bn = bc.MissionExp(bl, bk)
								local bo = bn and " (boosted)" or ""
								_pc(bh.SetText, bh, _sf("Map EXP: %s +%s%% EXP%s", _ts(bj), _ts(bm), bo))
							end
						end
						function bc.RefreshObjectives(bh)
							local bi = aE and aE.Options or {}
							local bj = bi.ObjectiveDropdown
							if not bj then
								return
							end
							local bk = aV("StartTypeDropdown", "Missions")
							local bl = aV("MapDropdown", C.BEST_EXP)
							local bm = bc.ObjectivesFor(bk, bl)
							bc.keepOrFirst(bj, bm, bh)
							bc.UpdateExpPickLabel()
						end
						function bc.RefreshDifficulties(bh)
							local bi = aE and aE.Options or {}
							local bj = bi.DifficultyDropdown
							if not bj then
								return
							end
							local bk = aV("StartTypeDropdown", "Missions")
							local bl = aV("MapDropdown", C.BEST_EXP)
							local bm = aV("ObjectiveDropdown", "Skirmish")
							local bn = bc.DifficultiesFor(bk, bl, bm)
							local bo = bh
							if not bo or not _tfd(bn, bo) then
								bo = _tfd(bn, "Hardest") and "Hardest" or bn[1]
							end
							bc.keepOrFirst(bj, bn, bo)
						end
						function bc.RefreshMode(bh, bi, bj)
							if os.clock() < (RT.LoadingConfigUntil or 0) then
								RT.RefreshQueued = _T
								return
							end
							local bk = aE and aE.Options or {}
							local bl = aV("StartTypeDropdown", "Missions")
							if bk.MapDropdown then
								bc.keepOrFirst(bk.MapDropdown, bc.MapsFor(bl), bh)
							end
							bc.RefreshObjectives(bi)
							bc.RefreshDifficulties(bj)
							if bk.ModifiersDropdown and type(bk.ModifiersDropdown.SetValues) == "function" then
								_pc(bk.ModifiersDropdown.SetValues, bk.ModifiersDropdown, bc.ModifierNames(bl))
							end
							bc.UpdateExpPickLabel()
						end
						function bc.MyMission()
							if not workspace then
								return nil
							end
							local bh = workspace:FindFirstChild("Missions")
							if not bh then
								return nil
							end
							local bi = aR and aR.Name
							if not bi then
								return nil
							end
							for _, bj in _ip(bh:GetChildren()) do
								local bk = bj:FindFirstChild("Leader")
								if bk and bk.Value == bi then
									return bj
								end
							end
							return nil
						end
						function bc.WaitMyMission(bh)
							local bi = os.clock() + (bh or 2.5)
							while os.clock() <= bi do
								local m = bc.MyMission()
								if m then
									return m
								end
								_tkw(0.05)
							end
							return nil
						end
						function bc.LeaveRun(bh)
							_pc(function()
								a1("S_Missions", "Leave")
							end)
							local bi = os.clock() + (bh or 3)
							while bc.MyMission() and os.clock() < bi do
								_tkw(0.05)
							end
							_tkw(0.15)
						end
						function bc.buildModifiersArray(bh)
							local bi = {}
							if type(bh) == "table" then
								for bj, bk in _pr(bh) do
									if bk == _T then
										_tin(bi, bj)
									end
								end
							end
							table.sort(bi)
							return bi
						end
						function bc.startNowBlocked(bh)
							local bi = nil
							if not ba.inLobby() then
								bi = "Go to the lobby first"
							elseif aG.AutoThunderSpearToggle and RT.ThunderSpearActive then
								bi = "Thunder Spear quest is picking missions right now"
							elseif RT.StartBusy and (os.clock() - RT.StartBusy) < 30 then
								bi = "Already starting a run - wait a moment"
							end
							if bi then
								if aE and type(aE.Notify) == "function" then
									aE:Notify({ Title = _ts(bh or "Run"), Description = bi, Time = 4 })
								end
								return _T
							end
							return _F
						end
						function bc.StartRunInner(bh, bi)
							if not ba.inLobby() then
								return _F, "not in lobby"
							end
							local bj = bi or aV("StartTypeDropdown", "Missions")
							local bk = { Type = bj, Solo = aV("SoloOnlyToggle", _F) == _T }
							if bj == "Raids" then
								local bl = aV("RaidBossDropdown", "Attack Titan")
								local bm = aV("RaidDifficultyDropdown", "Hardest")
								local bn = bd.RaidMapFor(bl) or bc.toInternalMap(bl)
								bk.Name = bc.toInternalMap(bn)
								bk.Difficulty = bm
								bk.Objective = bl
							elseif bj == "Waves" then
								bk.Name = "Waves"
								bk.Difficulty = aV("DifficultyDropdown", "Hard")
								bk.Objective = "Waves"
								bk.Modifiers = bc.buildModifiersArray(aV("ModifiersDropdown", {}))
							else
								local bl = aV("MapDropdown", C.BEST_EXP)
								local bm = aV("ObjectiveDropdown", "Skirmish")
								local bn = aV("DifficultyDropdown", "Hard")
								local bo = bl
								if bl == C.BEST_EXP then
									bo = bc.BestExpMap(bm)
								else
									bo = bc.toInternalMap(bl)
								end
								bk.Name = bo
								bk.Objective = bm
								bk.Difficulty = bn
								bk.Modifiers = bc.buildModifiersArray(aV("ModifiersDropdown", {}))
							end
							if bc.MyMission() then
								bc.LeaveRun(2.5)
							end
							local ok, bl = a1("S_Missions", "Create", bk)
							if not ok then
								return _F, _ts(bl or "create failed")
							end
							bc.WaitMyMission(2.5)
							if bh then
								_tkw(0.35)
								local bm, bn = a1("S_Missions", "Start")
								if not bm then
									return _F, _ts(bn or "start failed")
								end
							end
							RT.SessionRuns = (RT.SessionRuns or 0) + 1
							RT.Failsafe.LastProgressAt = os.clock()
							RT.Failsafe.Triggered = _F
							return _T, bk
						end
						function bc.StartRun(bh, bi)
							if RT.StartBusy and (os.clock() - RT.StartBusy) < 30 then
								return _F, "already starting a mission"
							end
							RT.StartBusy = os.clock()
							RT.StartBusyOwner = coroutine.running()
							local ok, bj, bk = _pc(bc.StartRunInner, bh, bi)
							RT.StartBusy = nil
							RT.StartBusyOwner = nil
							if ok then
								return bj, bk
							end
							return _F, _ts(bj)
						end
						function bc.setAutoStart(bh, bi)
							if RT.SyncingStartToggles then
								return
							end
							local bj =
								{ Missions = "AutoStartToggle", Raids = "AutoRaidToggle", Waves = "AutoWavesToggle" }
							if bi then
								RT.StartSource = bh
								RT.AutoStart = _T
								RT.SyncingStartToggles = _T
								local bk = aE and aE.Options or {}
								local bl = aE and aE.Toggles or {}
								for bm, bn in _pr(bj) do
									if bm ~= bh then
										aG[bn] = _F
										local bo = bl[bn] or bk[bn]
										if
											type(bo) == "table"
											and bo.Value == _T
											and type(bo.SetValue) == "function"
										then
											_pc(bo.SetValue, bo, _F)
										end
									end
								end
								RT.SyncingStartToggles = _F
							else
								if RT.StartSource == bh then
									RT.AutoStart = _F
								end
							end
						end
						function bc.StallSeconds()
							local bh = 0
							if aV("StallMinutesToggle", _F) then
								bh += (_tn(aV("StallMinutesSlider", 0)) or 0) * 60
							end
							if aV("StallSecondsToggle", _F) then
								bh += (_tn(aV("StallSecondsSlider", 0)) or 0)
							end
							return _mx(0, bh)
						end
						function bc.StallRemaining(bh)
							local bi = bc.StallSeconds()
							if bi <= 0 then
								return 0
							end
							local st = RT.Stall
							if ba.inWaves() then
								local bj = be.WavesCleared()
								if bj ~= st.Wave then
									st.Wave = bj
									st.StartedAt = nil
								end
							end
							if not st.StartedAt then
								if not bh then
									return 0
								end
								st.StartedAt = os.clock()
							end
							return _mx(0, bi - (os.clock() - st.StartedAt))
						end
						function bc.runProgress()
							local bh = #a4()
							local bi = ba.inWaves() and be.WavesCleared() or 0
							local bj = workspace and workspace:FindFirstChild("Objectives")
							local bk = bj and #bj:GetChildren() or 0
							local bl = 0
							for _, t in _ip(a4()) do
								if ba.isBossTitan(t) then
									local hp = ba.getTitanHealth(t)
									bl += _mf(hp)
								end
							end
							return _sf("%d:%d:%d:%d", bh, bi, bk, bl)
						end
						function bc.currentObjective()
							if workspace then
								local bh = workspace:GetAttribute("Objective")
								if bh then
									return _ts(bh)
								end
							end
							return _ts(aV("ObjectiveDropdown", "Skirmish"))
						end
						function bc.findObjectiveTargets()
							local bh = { EscortTargets = {}, DefenseTargets = {}, SupplyCrates = {} }
							if not workspace then
								return bh
							end
							local bi = workspace:FindFirstChild("Objectives")
							if bi then
								for _, bj in _ip(bi:GetChildren()) do
									local bk = bj.Name:lower()
									if
										bk:find("escort")
										or bk:find("cart")
										or bk:find("wagon")
										or bk:find("carriage")
									then
										_tin(bh.EscortTargets, bj)
									elseif
										bk:find("defend")
										or bk:find("wall")
										or bk:find("gate")
										or bk:find("hq")
										or bk:find("tower")
									then
										_tin(bh.DefenseTargets, bj)
									elseif
										bk:find("supply")
										or bk:find("crate")
										or bk:find("barrel")
										or bk:find("gas")
										or bk:find("ammo")
									then
										_tin(bh.SupplyCrates, bj)
									end
								end
							end
							local bj = workspace:FindFirstChild("Unclimbable")
							local bk = bj and bj:FindFirstChild("Objective")
							if bk then
								for _, bl in _ip(bk:GetChildren()) do
									local bm = bl:FindFirstChild("Health")
									if bm and bm:IsA("ValueBase") and bm.Value > 0 then
										local bn = bl.Name:lower()
										if bn:find("escort") or bn:find("cart") or bn:find("wagon") then
											_tin(bh.EscortTargets, bl)
										else
											_tin(bh.DefenseTargets, bl)
										end
									end
								end
							end
							if aN then
								for _, bl in _ip({ "Supply", "SupplyCrate", "Escort", "DefenseObjective" }) do
									for _, bm in _ip(aN:GetTagged(bl)) do
										if bm and bm.Parent then
											if bl == "Escort" then
												_tin(bh.EscortTargets, bm)
											elseif bl == "DefenseObjective" then
												_tin(bh.DefenseTargets, bm)
											else
												_tin(bh.SupplyCrates, bm)
											end
										end
									end
								end
							end
							return bh
						end
						function bc.pickObjectivePriorityTitan(bh)
							local bi = a4()
							if #bi == 0 then
								return nil, nil
							end
							local bj = bc.findObjectiveTargets()
							local bk = {}
							if bh == "Escort" and aV("EscortFocusToggle", _T) then
								bk = bj.EscortTargets
							elseif bh == "Defend" and aV("DefenseFocusToggle", _T) then
								bk = bj.DefenseTargets
							end
							if #bk == 0 then
								return nil, nil
							end
							local bl, bm, bn = nil, nil, math.huge
							for _, t in _ip(bi) do
								if ba.isTitanAlive(t) then
									local bo = a5(t)
									if bo then
										for _, bq in _ip(bk) do
											local br = ba.getPosition(bq)
											if br then
												local d = (bo.Position - br).Magnitude
												if d < bn then
													bn = d
													bl = t
													bm = bo
												end
											end
										end
									end
								end
							end
							return bl, bm, bn
						end
						function bc.handleSupplyObjective()
							if not aV("SupplyAutoCollectToggle", _T) then
								return _F
							end
							local bh = os.clock()
							if (bh - (RT.LastObjectiveActionAt or 0)) < 0.75 then
								return _F
							end
							local bi = bc.findObjectiveTargets()
							local bj = ba.livingRoot()
							if not bj or #bi.SupplyCrates == 0 then
								return _F
							end
							local bk, bl = nil, math.huge
							for _, bm in _ip(bi.SupplyCrates) do
								local bn = ba.getPosition(bm)
								if bn then
									local d = (bn - bj.Position).Magnitude
									if d < bl then
										bl = d
										bk = bm
									end
								end
							end
							if bk then
								local bm = ba.getPosition(bk)
								if bm then
									RT.LastObjectiveActionAt = bh
									if bl > 14 then
										ba.travelTo(bm + _vn(0, 4, 0))
									end
									ba.triggerPromptOrClick(bk)
									a2("Objectives", "Supply", bk)
									return _T
								end
							end
							return _F
						end
						function bc.handleSkipAndRetry()
							local bh = os.clock()
							local bi = aV("AutoSkipToggle", _F)
							if bi and (bh - (RT.LastSkipAt or 0)) >= 1.2 then
								local pg = aR and aR:FindFirstChild("PlayerGui")
								if pg then
									for _, bj in _ip(pg:GetDescendants()) do
										if (bj:IsA("TextButton") or bj:IsA("ImageButton")) and bj.Visible then
											local bk = bj:IsA("TextButton") and bj.Text or bj.Name
											local bl = _ts(bk):lower()
											if bl == "skip" or bl:find("skip cutscene") or bj.Name == "SkipButton" then
												RT.LastSkipAt = bh
												a2("Cutscenes", "Skip")
												_pc(function()
													bj.MouseButton1Click:Fire()
												end)
												a3(Enum.KeyCode.Space, 0.02)
												break
											end
										end
									end
								end
							end
							local bj = ba.currentModeType()
							local bk = _F
							if bj == "Raids" then
								bk = aV("AutoRetryRaidsToggle", _F)
							elseif bj == "Waves" then
								bk = aV("AutoRetryWavesToggle", _F)
							else
								bk = aV("AutoRetryToggle", _F)
							end
							if bk and (bh - (RT.LastRetryAt or 0)) >= 2.2 then
								local bl = ba.resolveInterface()
								local bm = _F
								if bl then
									local bn = bl:FindFirstChild("Results", _T)
										or bl:FindFirstChild("MissionResults", _T)
									if bn and bn:IsA("GuiObject") and bn.Visible then
										bm = _T
									end
								end
								if bm or (workspace and workspace:GetAttribute("MissionEnded") == _T) then
									RT.LastRetryAt = bh
									local bn = _tn(aV("ReturnAfterSlider", 0)) or 0
									if bn > 0 and (RT.SessionRuns or 0) >= bn then
										RT.SessionRuns = 0
										ba.leaveToLobby()
										return
									end
									if aV("AutoReturnLobbyToggle", _F) then
										ba.leaveToLobby()
										return
									end
									a1("S_Missions", "Retry")
									a2("Missions", "Retry")
								end
							end
						end
						function bc.stepMissionsRunner()
							bc.UpdateExpPickLabel()
							local bh = os.clock()
							if ba.inLobby() then
								RT.Stall.StartedAt = nil
								RT.Stall.Wave = nil
								if aV("AutoStartToggle", _F) and not bc.startNowBlocked("Auto Start") then
									local bi = aV("StartTypeDropdown", "Missions")
									bc.StartRun(_T, bi)
								end
								return
							end
							if not ba.inMission() then
								return
							end
							bc.handleSkipAndRetry()
							local bi = ba.currentModeType()
							if bi == "Missions" then
								local bj = bc.currentObjective()
								if bj == "Supply" then
									bc.handleSupplyObjective()
								elseif bj == "Escort" or bj == "Defend" then
									if aV("AutoKillToggle", _F) and #a4() > 0 then
										local bk, bl = bc.pickObjectivePriorityTitan(bj)
										if bk and bl then
											RT.ActiveObjectiveTitan = bk
											if aV("AutoNextObjectiveToggle", _T) then
												local bm = ba.livingRoot()
												if bm then
													local bn = bl.Position
														+ _vn(
															0,
															_mn((aV("FloatHeightSlider", 250) or 250) * 0.08, 14),
															0
														)
													ba.travelTo(bn)
													if
														(bl.Position - bm.Position).Magnitude <= 34
														and (bh - (RT.LastObjSlashAt or 0)) >= 0.45
													then
														RT.LastObjSlashAt = bh
														a8(bl)
													end
												end
											end
										end
									end
								end
							end
							local bj = bc.StallRemaining(#a4() <= 1)
							if bj > 0 then
								if RT.UI.MissionStatus and type(RT.UI.MissionStatus.SetText) == "function" then
									_pc(
										RT.UI.MissionStatus.SetText,
										RT.UI.MissionStatus,
										_sf("Stalling final titan: %.0fs", bj)
									)
								end
							end
							if aV("MissionFailsafeToggle", _T) then
								local bk = _tn(aV("MissionSafetyTimer", 240)) or 240
								if bi == "Raids" then
									bk = _tn(aV("RaidSafetyTimer", 300)) or 300
								end
								if bk > 0 then
									local bl = bc.runProgress()
									if bl ~= RT.Failsafe.LastProgress then
										RT.Failsafe.LastProgress = bl
										RT.Failsafe.LastProgressAt = bh
										RT.Failsafe.Triggered = _F
									elseif
										(bh - (RT.Failsafe.LastProgressAt or bh)) >= bk and not RT.Failsafe.Triggered
									then
										RT.Failsafe.Triggered = _T
										warn(
											_sf(
												"[Katalyst] no progress in the mission for %ds - returning to Lobby",
												bk
											)
										)
										if aE and type(aE.Notify) == "function" then
											aE:Notify({
												Title = "Safety Failsafe",
												Description = "No progress detected - returning to Lobby",
												Time = 5,
											})
										end
										local bm = aV("HookKinds", {})
										if type(bm) == "table" and bm["Safety Alerts"] then
											a9(
												"Safety Alert",
												_sf("No progress for %ds in %s; returning to Lobby.", bk, bi)
											)
										end
										ba.leaveToLobby()
									end
								end
							end
						end
					end
					do
						function bd.RaidMapFor(bh)
							for _, bi in _ip(bc.MapsFor("Raids")) do
								local bj = bc.ObjectivesFor("Raids", bi)
								if _tfd(bj, bh) then
									return bi
								end
							end
							local bi = C.RAID_CONFIGS[bh]
							return bi and bi.InternalName or bc.toInternalMap(bh)
						end
						function bd.RaidBosses()
							local bh = {}
							for _, bi in _ip(bc.MapsFor("Raids")) do
								for _, bj in _ip(bc.ObjectivesFor("Raids", bi)) do
									if not _tfd(bh, bj) then
										_tin(bh, bj)
									end
								end
							end
							if #bh == 0 then
								return { "Attack Titan", "Armored Titan", "Female Titan", "Colossal Titan" }
							end
							return bh
						end
						function bd.raidDifficulties()
							local bh = aV("RaidBossDropdown", "Attack Titan")
							local bi = bd.RaidMapFor(bh)
							local bj = bc.DifficultiesFor("Raids", bi, bh)
							if not _tfd(bj, "Hardest") then
								_tin(bj, "Hardest")
							end
							return bj
						end
						function bd.RefreshRaidDifficulties()
							local bh = aE and aE.Options or {}
							local dd = bh.RaidDifficultyDropdown
							if not dd then
								return
							end
							local bi = bd.raidDifficulties()
							local bj = dd.Value
							if not _tfd(bi, bj) then
								bj = "Hardest"
							end
							bc.keepOrFirst(dd, bi, bj)
						end
						function bd.InColossalRaid()
							if not workspace then
								return _F
							end
							if workspace:GetAttribute("InColossalRaid") == _T then
								return _T
							end
							local bh = workspace:FindFirstChild("Titans")
							if bh and (bh:FindFirstChild("Colossal_Titan") or bh:FindFirstChild("Colossal Titan")) then
								return _T
							end
							local bi = _ts(workspace:GetAttribute("Boss") or workspace:GetAttribute("Objective") or "")
							return bi:find("Colossal") ~= nil
						end
						function bd.NukePhase()
							if not workspace then
								return _F
							end
							if workspace:GetAttribute("NukePhase") == _T then
								return _T
							end
							local bh = workspace:FindFirstChild("Titans")
							local bi = bh and (bh:FindFirstChild("Attack_Titan") or bh:FindFirstChild("Colossal_Titan"))
							if bi and (bi:GetAttribute("NukePhase") == _T or bi:GetAttribute("Phase") == "Nuke") then
								return _T
							end
							return _F
						end
						function bd.findActiveRaidBoss()
							local bh = workspace and workspace:FindFirstChild("Titans")
							if not bh then
								return nil, nil
							end
							local bi = aV("RaidBossDropdown", "Attack Titan")
							local bj = C.RAID_CONFIGS[bi]
							if bj then
								for _, bk in _ip(bj.ModelNames) do
									local bl = bh:FindFirstChild(bk)
									if bl and bl:IsA("Model") and ba.isTitanAlive(bl) then
										return bl, bj
									end
								end
							end
							for bk, bl in _pr(C.RAID_CONFIGS) do
								for _, bm in _ip(bl.ModelNames) do
									local bn = bh:FindFirstChild(bm)
									if bn and bn:IsA("Model") and ba.isTitanAlive(bn) then
										return bn, bl, bk
									end
								end
							end
							for _, m in _ip(a4()) do
								if ba.isBossTitan(m) and ba.isTitanAlive(m) then
									return m, C.RAID_CONFIGS["Attack Titan"]
								end
							end
							return nil, nil
						end
						function bd.collectNamedHitboxes(bh, bi)
							local bj = {}
							if not bh or type(bi) ~= "table" then
								return bj
							end
							local bk = {}
							for _, bl in _ip(bi) do
								bk[_slw(bl)] = _T
							end
							local bl = bh:FindFirstChild("Hitboxes")
							local bm = {}
							if bl then
								_tin(bm, bl)
							end
							_tin(bm, bh)
							local bn = {}
							for _, bo in _ip(bm) do
								for _, bq in _ip(bo:GetDescendants()) do
									if bq:IsA("BasePart") and not bn[bq] then
										local br = bq.Name:lower()
										local bs = bk[br] == _T
										if not bs then
											for bt in _pr(bk) do
												if br:find(bt, 1, _T) then
													bs = _T
													break
												end
											end
										end
										if bs and bq.CanTouch ~= _F then
											bn[bq] = _T
											_tin(bj, bq)
										end
									end
								end
							end
							return bj
						end
						function bd.BossWeakPoints(bh, bi)
							local c = bi or C.RAID_CONFIGS["Attack Titan"]
							local bj = {}
							local bk = aV("RaidCrystalBreakerToggle", _T) and bd.collectNamedHitboxes(
								bh,
								c.CrystalNames
							) or {}
							local bl = aV("RaidWeakspotPriorityToggle", _T)
									and bd.collectNamedHitboxes(bh, c.WeakspotNames)
								or {}
							local bm = aV("RaidLimbTargetToggle", _T) and bd.collectNamedHitboxes(bh, c.LimbNames) or {}
							for _, p in _ip(bk) do
								if p:GetAttribute("Broken") ~= _T then
									_tin(bj, p)
								end
							end
							for _, p in _ip(bl) do
								if p.Name:lower() ~= "nape" and p:GetAttribute("Broken") ~= _T then
									_tin(bj, p)
								end
							end
							for _, p in _ip(bm) do
								if p:GetAttribute("Broken") ~= _T and p:GetAttribute("Disabled") ~= _T then
									_tin(bj, p)
								end
							end
							local bn = a5(bh)
							if bn then
								_tin(bj, bn)
							end
							return bj
						end
						function bd.ErenPosition()
							local bh = workspace and workspace:FindFirstChild("Titans")
							local bi = bh and bh:FindFirstChild("Attack_Titan")
							if bi and ba.isTitanAlive(bi) then
								return ba.getPosition(bi)
							end
							return nil
						end
						function bd.ColossalNape()
							local bh = workspace and workspace:FindFirstChild("Titans")
							local bi = bh
								and (bh:FindFirstChild("Colossal_Titan") or bh:FindFirstChild("Colossal Titan"))
							if bi then
								local bj = bi:FindFirstChild("Hitboxes")
								local bk = bj and bj:FindFirstChild("Hit")
								local bl = bk and bk:FindFirstChild("Nape")
								if bl and bl:IsA("BasePart") and bl.Parent then
									return bl
								end
								return a5(bi)
							end
							return nil
						end
						function bd.getCurrentCannon()
							local bh = ba.livingRoot()
							if not bh then
								return nil
							end
							local bi = bh:FindFirstChild("Cannon")
							if bi and bi:IsA("Weld") and bi.Part1 then
								local bj = bi.Part1.Parent
								while bj do
									if bj:IsA("Model") and (not aN or bj:HasTag("Cannon")) then
										return bj
									end
									bj = bj.Parent
								end
							end
							return nil
						end
						function bd.isOnCannon(bh)
							local bi = ba.livingRoot()
							if not bi or not bh then
								return _F
							end
							local bj = aR and aR.Name
							return bh:GetAttribute("Player") == bj and bi:FindFirstChild("Cannon") ~= nil
						end
						function bd.findCannon()
							if not aN then
								return nil
							end
							local bh = aR and aR.Name
							local bi, bj = nil, nil
							for _, bk in _ip(aN:GetTagged("Cannon")) do
								local bl = bk:GetAttribute("Player")
								if bl == bh then
									return bk
								elseif bl == nil and bk:GetAttribute("Setup") == _T then
									local bm = bk:GetAttribute("Spawn")
									if bm == bh then
										bi = bk
									elseif bm == nil and not bj then
										bj = bk
									end
								end
							end
							return bi or bj
						end
						function bd.mountAndFireCannon()
							local bh = bd.getCurrentCannon() or bd.findCannon()
							if not bh then
								RT.OnCannon = _F
								return _F
							end
							local bi = ba.livingRoot()
							if not bi then
								return _F
							end
							local bj = ba.getPosition(bh)
							if not bd.isOnCannon(bh) then
								if bj and (bj - bi.Position).Magnitude > 14 then
									ba.travelTo(bj + _vn(0, 4, 0))
								end
								ba.triggerPromptOrClick(bh)
								a2("Cannon", "Mount", bh)
								RT.OnCannon = bd.isOnCannon(bh)
							else
								RT.OnCannon = _T
							end
							local bk = os.clock()
							if (bk - (RT.LastCannonAt or 0)) >= 0.45 then
								RT.LastCannonAt = bk
								local bl = _tn(aV("ColossalCannonHitsSlider", 5)) or 5
								if aV("ColossalNukeToggle", _F) then
									bl = _mx(bl, 25)
								end
								for _ = 1, bl do
									a2("Cannon", "Fire", bh)
								end
								return _T
							end
							return _F
						end
						function bd.handleColossalBlindObjective()
							if not aV("ColossalBlindToggle", _F) then
								return _F
							end
							local bh = os.clock()
							if (bh - (RT.LastBlindAt or 0)) < 1.0 then
								return _F
							end
							local bi = ba.livingRoot()
							if not bi then
								return _F
							end
							for _, bj in _ip(a4()) do
								if not ba.isBossTitan(bj) and ba.isTitanAlive(bj) then
									local bk = bj:FindFirstChild("Eyes", _T) or a5(bj)
									if bk and bk:IsA("BasePart") then
										RT.LastBlindAt = bh
										if (bk.Position - bi.Position).Magnitude > 28 then
											ba.travelTo(bk.Position + _vn(0, 8, 0))
										end
										a2("Hitboxes", "Register", bk, math.random(300, 900) / 10, 0.1)
										return _T
									end
								end
							end
							return _F
						end
						function bd.getDamageCreditPercent()
							if aR then
								local bh = _tn(
									aR:GetAttribute("DamagePercent")
										or aR:GetAttribute("BossDamagePercent")
										or aR:GetAttribute("RaidCredit")
								)
								if bh then
									return bh
								end
							end
							local bh = ba.resolveInterface()
							if bh then
								for _, bi in _ip(bh:GetDescendants()) do
									if bi:IsA("TextLabel") and bi.Visible then
										local bj = bi.Text:match("(%d+%.?%d*)%%")
										if
											bj
											and (
												bi.Name:lower():find("damage")
												or bi.Name:lower():find("credit")
												or bi.Text:lower():find("damage")
											)
										then
											return _tn(bj)
										end
									end
								end
							end
							return 100
						end
						function bd.claimChestByKind(bh)
							local bi = bh == "Emperor" and "Emperor's Trove" or "Raider's Chest"
							local bj = _tn(aV("RaidMinCreditSlider", 5)) or 5
							local bk = bd.getDamageCreditPercent()
							if bk < bj then
								if aE and type(aE.Notify) == "function" then
									aE:Notify({
										Title = "Raid Chests",
										Description = _sf("%s needs %d%% damage credit (you have %.1f%%)", bi, bj, bk),
										Time = 5,
									})
								end
								return _F
							end
							local bl = nil
							if workspace then
								for _, bm in _ip(workspace:GetDescendants()) do
									if bm:IsA("Model") or bm:IsA("BasePart") then
										local bn = bm.Name:lower()
										if
											(bh == "Emperor" and bn:find("emperor"))
											or (bh == "Raider" and bn:find("raider"))
										then
											bl = bm
											break
										end
									end
								end
							end
							if bl then
								local bm = ba.getPosition(bl)
								local bn = ba.livingRoot()
								if bm and bn and (bm - bn.Position).Magnitude > 14 then
									ba.travelTo(bm + _vn(0, 4, 0))
								end
								ba.triggerPromptOrClick(bl)
							end
							local ok = a1("S_Raids", "ClaimChest", bh)
							if not ok then
								ok = a1("S_Missions", "ClaimChest", bh)
							end
							if ok then
								if aE and type(aE.Notify) == "function" then
									aE:Notify({ Title = "Raid Chests", Description = "Opened " .. bi, Time = 4 })
								end
								return _T
							end
							return _F
						end
						function bd.claimEligibleRaidChests()
							local bh = os.clock()
							if (bh - (RT.Raid.LastChestAttemptAt or 0)) < 3.0 then
								return
							end
							RT.Raid.LastChestAttemptAt = bh
							if aV("RaidChestRaiderToggle", _F) then
								bd.claimChestByKind("Raider")
							end
							if aV("RaidChestEmperorToggle", _F) then
								bd.claimChestByKind("Emperor")
							end
						end
						function bd.stepRaidsRunner()
							local bh = os.clock()
							if ba.inLobby() then
								RT.OnCannon = _F
								RT.Raid.Phase = "Lobby"
								RT.Raid.ChestsClaimedRun = nil
								if aV("AutoRaidToggle", _F) and not bc.startNowBlocked("Auto Raid") then
									bc.StartRun(_T, "Raids")
								end
								return
							end
							if not ba.inRaids() and not bd.InColossalRaid() then
								return
							end
							if bd.InColossalRaid() then
								if aV("ColossalBlindToggle", _F) then
									bd.handleColossalBlindObjective()
								end
								if aV("ColossalCannonToggle", _F) or aV("ColossalNukeToggle", _F) then
									bd.mountAndFireCannon()
								else
									RT.OnCannon = _F
								end
							end
							local bi, bj, bk = bd.findActiveRaidBoss()
							if bi and bj then
								RT.Raid.LastBossSeenAt = bh
								local bl = bd.BossWeakPoints(bi, bj)
								local bm = bl[1] or a5(bi)
								if bd.NukePhase() and bj.UseNukePhase then
									RT.Raid.Phase = "NukePhase"
									local bn = bd.ColossalNape()
									if bn and (bk == "Colossal Titan" or bd.InColossalRaid()) then
										bm = bn
									end
								else
									RT.Raid.Phase = bm and bm.Name or "Engage"
								end
								if bm and aV("AutoKillToggle", _F) and not RT.OnCannon then
									local bn = ba.livingRoot()
									if bn then
										local bo = bj.HoverOffset or _vn(0, 14, 0)
										ba.travelTo(bm.Position + bo)
										if
											(bm.Position - bn.Position).Magnitude <= 38
											and (bh - (RT.Raid.LastBossSlashAt or 0)) >= 0.42
										then
											RT.Raid.LastBossSlashAt = bh
											local bq = _mx(1, _tn(aV("BossDamageSlider", 1)) or 1)
											for _ = 1, bq do
												a8(bm)
											end
										end
									end
								end
							else
								RT.Raid.Phase = "Cleared/Waiting"
								local bl = workspace and (workspace:GetAttribute("RunId") or game.JobId)
								if RT.Raid.ChestsClaimedRun ~= bl then
									local bm = aV("RaidChestRaiderToggle", _F) or aV("RaidChestEmperorToggle", _F)
									if bm then
										bd.claimEligibleRaidChests()
										RT.Raid.ChestsClaimedRun = bl
									end
								end
							end
							if RT.UI.RaidStatus and type(RT.UI.RaidStatus.SetText) == "function" then
								_pc(
									RT.UI.RaidStatus.SetText,
									RT.UI.RaidStatus,
									_sf("Raid: %s | Credit: %.1f%%", _ts(RT.Raid.Phase), bd.getDamageCreditPercent())
								)
							end
						end
					end
					do
						function be.WavesFolder()
							if not workspace then
								return nil
							end
							local bh = workspace:FindFirstChild("Unclimbable")
							if bh then
								local bi = bh:FindFirstChild("Objective")
								if bi and bi:FindFirstChild("Waves") then
									return bi:FindFirstChild("Waves")
								end
								if bh:FindFirstChild("Waves") then
									return bh:FindFirstChild("Waves")
								end
							end
							return workspace:FindFirstChild("Waves")
						end
						function be.WavesCleared()
							if not workspace then
								return 0
							end
							local bh = _tn(workspace:GetAttribute("WavesCleared") or workspace:GetAttribute("Wave"))
							if bh then
								return bh
							end
							local bi = workspace:FindFirstChild("Waves")
							local bj = bi and (bi:FindFirstChild("Wave") or bi:FindFirstChild("WavesCleared"))
							if bj and bj:IsA("ValueBase") then
								return _tn(bj.Value) or 0
							end
							return 0
						end
						function be.HQHealthPercent()
							if not workspace then
								return nil
							end
							local bh = workspace:FindFirstChild("Unclimbable")
							local bi = bh and bh:FindFirstChild("Objective")
							local bj = bi and bi:FindFirstChild("Waves")
							local hp = bj and bj:FindFirstChild("Health")
							if hp and hp:IsA("ValueBase") then
								local bk = _mx(_tn(hp:GetAttribute("Max_Health")) or 100, 1)
								return (_tn(hp.Value) or 0) / bk * 100
							end
							return nil
						end
						function be.getWaveGold()
							if RT.WaveGold ~= nil then
								return RT.WaveGold
							end
							local bh = ba.resolveInterface()
							if bh then
								local bi = ba.findPath(bh, "Waves", "Upgrade", "Gold", "Title")
									or ba.findPath(bh, "Upgrade", "Gold", "Title")
								if bi and bi:IsA("TextLabel") then
									local bj = bi.Text:gsub("[^%d%.%-]", "")
									local bk = _tn(bj)
									if bk then
										return bk
									end
								end
							end
							return 0
						end
						function be.WavesRefillInfo()
							if not workspace then
								return nil
							end
							local bh = workspace:FindFirstChild("Waves")
							local bi = bh and bh:FindFirstChild("Upgrades")
							local bj = bi and bi:FindFirstChild("Refills")
							if bj and bj:IsA("ValueBase") then
								local bk = (_tn(bj.Value) or 0) + (_tn(aR and aR:GetAttribute("Refills")) or 0)
								local bl = 15 + (_tn(aR and aR:GetAttribute("MaxRefills")) or 0)
								local bm = _tn(bj:GetAttribute("Cost")) or 500
								return bk, bl, bm
							end
							return nil
						end
						function be.waveZone(bh)
							local bi = be.WavesFolder() or (workspace and workspace:FindFirstChild("Waves"))
							if not bi then
								return nil
							end
							local bj = C.WAVE_ZONE_CANDIDATES[bh] or { bh }
							for _, bk in _ip(bj) do
								local bl = bi:FindFirstChild(bk, _T)
								if bl then
									return bl
								end
							end
							if workspace then
								for _, bk in _ip(bj) do
									local bl = workspace:FindFirstChild(bk, _T)
									if bl and (bl:IsA("BasePart") or bl:IsA("Model")) then
										return bl
									end
								end
							end
							return nil
						end
						function be.waveVisit(bh, bi, fn)
							if not ba.livingRoot() then
								return nil
							end
							if RT.WavesBusy or RT.Refilling then
								return nil
							end
							RT.WavesBusy = bh
							local ok, bj = _pc(function()
								if bi then
									ba.travelTo(bi.Position + _vn(0, 4, 0))
									_tkw(0.15)
								end
								if type(fn) == "function" then
									return fn()
								end
								return _T
							end)
							RT.WavesBusy = _F
							if ok then
								return bj
							end
							return nil
						end
						function be.findTurretsAndSupplies()
							local bh, bi = {}, {}
							if not workspace then
								return bh, bi
							end
							for _, bj in _ip(workspace:GetDescendants()) do
								if bj:IsA("Model") or bj:IsA("BasePart") then
									local bk = bj.Name:lower()
									if bk:find("turret") or bk:find("cannon") then
										_tin(bh, bj)
									elseif bk:find("supply") or bk:find("refill") or bk:find("station") then
										_tin(bi, bj)
									end
								end
							end
							return bh, bi
						end
						function be.prioritizeWaveTitan()
							local bh = a4()
							if #bh == 0 then
								return nil, nil
							end
							local bi = ba.livingRoot()
							if not bi then
								return nil, nil
							end
							local bj = aV("WavesBossToggle", _F)
							local bk = aV("WavesTurretPriorityToggle", _T)
							local bl = aV("WavesSupplyPriorityToggle", _T)
							local bm, bn = {}, {}
							if bk or bl then
								bm, bn = be.findTurretsAndSupplies()
							end
							local bo = be.waveZone("Replenish")
							local bq = bo and ba.getPosition(bo) or nil
							local br, bs, bt = nil, nil, math.huge
							for _, t in _ip(bh) do
								if ba.isTitanAlive(t) then
									local bu = a5(t)
									if bu then
										local bw = (bu.Position - bi.Position).Magnitude
										if bj and ba.isBossTitan(t) then
											bw -= 5000
										end
										if bq and (bu.Position - bq).Magnitude < 65 then
											bw -= 1200
										end
										if bk then
											for _, bx in _ip(bm) do
												local tp = ba.getPosition(bx)
												if tp and (bu.Position - tp).Magnitude < 45 then
													bw -= 700
													break
												end
											end
										end
										if bl then
											for _, bx in _ip(bn) do
												local sp = ba.getPosition(bx)
												if sp and (bu.Position - sp).Magnitude < 45 then
													bw -= 500
													break
												end
											end
										end
										if bw < bt then
											bt = bw
											br = t
											bs = bu
										end
									end
								end
							end
							return br, bs
						end
						function be.attemptHQRepair()
							if not aV("WaveRepairHQ", _F) then
								return _F
							end
							local bh = be.HQHealthPercent()
							local bi = _tn(aV("WaveRepairBelow", 60)) or 60
							if not bh or bh >= bi then
								return _F
							end
							local bj = os.clock()
							if (bj - (RT.WaveState.LastRepairAt or 0)) < 4.0 then
								return _F
							end
							local bk = be.waveZone("Replenish")
							local bl = bk and _tn(bk:GetAttribute("Cost")) or 0
							local bm = be.getWaveGold()
							if bm < bl then
								return _F
							end
							RT.WaveState.LastRepairAt = bj
							local bn = bk and ba.getPosition(bk)
							return be.waveVisit("HQRepair", bn and _cf(bn) or nil, function()
								local bo = 0
								for _ = 1, 5 do
									local bq = be.HQHealthPercent()
									if bq and bq >= 98 then
										break
									end
									local ok = a1("Waves", "HQ", "Replenish")
									if not ok then
										a2("Waves", "Replenish")
									end
									bo += 1
									_tkw(0.25)
								end
								return bo > 0
							end) == _T
						end
						function be.pickBestHQUpgrade()
							local bh = aV("WaveHQPick", { ["Max HP"] = _T, ["Regen"] = _T })
							if type(bh) ~= "table" then
								return nil
							end
							local bi = _F
							if aJ then
								for _, bj in _ip(aJ:GetPlayers()) do
									if bj ~= aR and bj.Character and bj.Character:GetAttribute("Downed") == _T then
										bi = _T
										break
									end
								end
							end
							local bj = nil
							for bk, bl in _pr(C.HQ_UPGRADE_MAP) do
								if bh[bk] and not RT.WaveState.MaxedHQUpgrades[bl] then
									if bl ~= "Revive" or bi then
										local bm = be.waveZone(bl)
										local bn = bm and _tn(bm:GetAttribute("Cost")) or 500
										if bn > 0 and (not bj or bn < bj.cost) then
											bj = { name = bl, cost = bn, zone = bm }
										end
									end
								end
							end
							return bj
						end
						function be.attemptHQUpgrade()
							if not aV("WaveHQUpgrades", _F) then
								return _F
							end
							local bh = os.clock()
							if (bh - (RT.WaveState.LastHQUpgradeAt or 0)) < 4.5 then
								return _F
							end
							local bi = be.pickBestHQUpgrade()
							if not bi then
								return _F
							end
							local bj = _tn(aV("WaveGoldReserve", 1500)) or 1500
							local bk = be.getWaveGold()
							if (bk - bi.cost) < bj then
								return _F
							end
							RT.WaveState.LastHQUpgradeAt = bh
							local bl = bi.zone and ba.getPosition(bi.zone)
							return be.waveVisit("HQUpgrade", bl and _cf(bl) or nil, function()
								local ok, bm = a1("Waves", "HQ", "Upgrade", bi.name)
								if not ok then
									a2("Waves", "Upgrade", bi.name)
								elseif bm == "Maxed" then
									RT.WaveState.MaxedHQUpgrades[bi.name] = _T
								end
								return _T
							end) == _T
						end
						function be.attemptWaveMarketPerks()
							if not aV("WaveBuyPerks", _F) then
								return _F
							end
							local bh = os.clock()
							if (bh - (RT.WaveState.LastMarketAt or 0)) < 5.0 then
								return _F
							end
							local bi = _ts(aV("WavePerkRarity", "Rare"))
							local bj = C.RARITY_RANK[bi] or 2
							local bk = _tn(aV("WaveGoldReserve", 1500)) or 1500
							local bl = be.getWaveGold()
							local bm = be.waveZone("Market")
							if not bm then
								return _F
							end
							local bn = {}
							for _, bo in _ip(bm:GetDescendants()) do
								local bq = bo:GetAttribute("ID")
								local br = bo:GetAttribute("Name") or (bo:IsA("ValueBase") and _ts(bo.Value)) or bo.Name
								local bs = _tn(bo:GetAttribute("Cost"))
								if bq and bs and not RT.WaveState.BoughtMarketItems[br] then
									local bt = ba.getPerkRarity(br)
									local bu = C.RARITY_RANK[bt] or 1
									if bu >= bj and (bl - bs) >= bk then
										_tin(bn, { id = bq, name = br, cost = bs, rank = bu, inst = bo })
									end
								end
							end
							if #bn == 0 then
								return _F
							end
							table.sort(bn, function(a, b)
								if a.rank ~= b.rank then
									return a.rank > b.rank
								end
								return a.cost < b.cost
							end)
							RT.WaveState.LastMarketAt = bh
							local bo = ba.getPosition(bm)
							return be.waveVisit("MarketPerks", bo and _cf(bo) or nil, function()
								local bq = 0
								for _, br in _ip(bn) do
									if bq >= 3 then
										break
									end
									if (be.getWaveGold() - br.cost) < bk then
										break
									end
									local ok = a1("Waves", "Item", "Buy", "Perks", br.id, 1)
									if ok then
										RT.WaveState.BoughtMarketItems[br.name] = _T
										if RT.WaveGold then
											RT.WaveGold = _mx(0, RT.WaveGold - br.cost)
										end
										bq += 1
										_tkw(0.35)
									end
								end
								return bq > 0
							end) == _T
						end
						function be.attemptWaveRefillPurchase()
							if not aV("WavesRefillToggle", _F) then
								return _F
							end
							local bh = os.clock()
							if (bh - (RT.WaveState.LastRefillBuyAt or 0)) < 4.0 then
								return _F
							end
							local bi, bj, bk = be.WavesRefillInfo()
							if not bi then
								return _F
							end
							local bl = _tn(aV("WavesRefillKeep", 3)) or 3
							local bm = aV("WavesRefillMidWave", _F)
							local bn = #a4()
							if bi > bl then
								return _F
							end
							if bn > 0 and not (bm and bi <= 0) then
								return _F
							end
							if bi >= bj then
								return _F
							end
							if be.getWaveGold() < bk then
								return _F
							end
							RT.WaveState.LastRefillBuyAt = bh
							local bo = be.waveZone("Refills")
							local bq = bo and ba.getPosition(bo)
							return be.waveVisit("WaveRefills", bq and _cf(bq) or nil, function()
								local ok = a1("Waves", "Item", "Buy", "Refills", 1)
								if not ok then
									a2("Waves", "BuyRefills")
								end
								return _T
							end) == _T
						end
						function be.attemptWaveGearUpgrade()
							if not aV("WavesUpgradeToggle", _F) then
								return _F
							end
							if #a4() > 0 then
								return _F
							end
							local bh = os.clock()
							if (bh - (RT.WaveState.LastGearUpgradeAt or 0)) < 5.0 then
								return _F
							end
							local bi = _tn(aV("WaveGoldReserve", 1500)) or 1500
							if be.getWaveGold() <= bi then
								return _F
							end
							RT.WaveState.LastGearUpgradeAt = bh
							local bj = be.waveZone("GearUpgrade")
							local bk = bj and ba.getPosition(bj)
							return be.waveVisit("WaveGearUpgrade", bk and _cf(bk) or nil, function()
								local ok = a1("Waves", "Upgrade", "Weapon")
								if not ok then
									a1("Equipment", "Upgrade", { "Damage", "Durability", "Gas" })
								end
								return _T
							end) == _T
						end
						function be.attemptWaveSkillCrates()
							if not aV("WavesCrateToggle", _F) then
								return _F
							end
							local bh = os.clock()
							if (bh - (RT.WaveState.LastCrateAt or 0)) < 4.0 then
								return _F
							end
							RT.WaveState.LastCrateAt = bh
							local ok = a1("Equipment", "Crate")
							return ok == _T
						end
						function be.attemptWaveEquipBestPerks()
							if not aV("WaveEquipBest", _F) then
								return _F
							end
							local bh = os.clock()
							if (bh - (RT.WaveState.LastEquipAt or 0)) < 6.0 then
								return _F
							end
							RT.WaveState.LastEquipAt = bh
							local bi = ba.getSlotData(ba.fetchData(_F))
							local bj = bi and bi.Perks
							local bk = type(bj) == "table" and type(bj.Active) == "table" and #bj.Active or 0
							local bl = type(bj) == "table" and type(bj.Storage) == "table" and #bj.Storage or 0
							a1("S_Equipment", "EquipBest", "Perks")
							if RT.UI.WavePerksLabel and type(RT.UI.WavePerksLabel.SetText) == "function" then
								_pc(
									RT.UI.WavePerksLabel.SetText,
									RT.UI.WavePerksLabel,
									_sf("Perks on: %d / %d, %d in storage", bk, _mx(bk, 4), bl)
								)
							end
							return _T
						end
						function be.attemptWaveVoteOrSkip()
							local bh = aV("WavesVoteToggle", _F) or aV("WavesAutoSkipToggle", _F)
							if not bh then
								return _F
							end
							local bi = os.clock()
							if (bi - (RT.WaveState.LastVoteAt or 0)) < 2.0 then
								return _F
							end
							RT.WaveState.LastVoteAt = bi
							a2("Waves", "Vote", "Skip")
							a2("Waves", "Vote", "Start")
							if RT.UI.WavesStatus and type(RT.UI.WavesStatus.SetText) == "function" then
								_pc(
									RT.UI.WavesStatus.SetText,
									RT.UI.WavesStatus,
									_sf("Status: Wave %d | Auto-Vote Active", be.WavesCleared() + 1)
								)
							end
							return _T
						end
						function be.attemptWaveDieReset()
							if not aV("WavesDieToggle", _F) then
								return _F
							end
							local bh = _tn(aV("WavesDieSlider", 50)) or 50
							local bi = be.WavesCleared() + 1
							if bi < bh then
								return _F
							end
							local bj = os.clock()
							if (bj - (RT.WaveState.DiedAt or 0)) < 6.0 then
								return _F
							end
							local bk = aX()
							if bk and bk:GetAttribute("Dead") == _T then
								return _F
							end
							RT.WaveState.DiedAt = bj
							local bl = aZ()
							if bl and bl.Health > 0 then
								bl.Health = 0
								return _T
							end
							return _F
						end
						function be.stepWavesRunner()
							if ba.inLobby() then
								RT.WaveState.RunId = nil
								RT.WaveState.Shopped = _F
								table.clear(RT.WaveState.BoughtMarketItems)
								table.clear(RT.WaveState.MaxedHQUpgrades)
								if RT.UI.WavesStatus and type(RT.UI.WavesStatus.SetText) == "function" then
									_pc(RT.UI.WavesStatus.SetText, RT.UI.WavesStatus, "Status: Idle (Lobby)")
								end
								if aV("AutoWavesToggle", _F) and not bc.startNowBlocked("Auto Waves") then
									bc.StartRun(_T, "Waves")
								end
								return
							end
							if not ba.inWaves() then
								return
							end
							local bh = workspace and (workspace:GetAttribute("RunId") or game.JobId)
							if RT.WaveState.RunId ~= bh then
								RT.WaveState.RunId = bh
								RT.WaveState.Shopped = _F
								RT.WaveState.LastWebhookWave = 0
								table.clear(RT.WaveState.BoughtMarketItems)
								table.clear(RT.WaveState.MaxedHQUpgrades)
							end
							local bi = be.WavesCleared() + 1
							local bj = aV("HookKinds", {})
							local bk = _mx(1, _tn(aV("HookEveryWaves", 10)) or 10)
							if
								type(bj) == "table"
								and bj.Waves
								and bi > 1
								and (bi % bk) == 0
								and RT.WaveState.LastWebhookWave ~= bi
							then
								RT.WaveState.LastWebhookWave = bi
								a9(
									"Katalyst • Waves",
									_sf("Reached Wave %d (Gold: %s)", bi, ba.formatNumber(be.getWaveGold()))
								)
							end
							if be.attemptWaveDieReset() then
								return
							end
							be.attemptWaveVoteOrSkip()
							be.attemptHQRepair()
							be.attemptWaveRefillPurchase()
							be.attemptHQUpgrade()
							be.attemptWaveMarketPerks()
							be.attemptWaveGearUpgrade()
							be.attemptWaveSkillCrates()
							be.attemptWaveEquipBestPerks()
							if aV("AutoKillToggle", _F) and not RT.WavesBusy then
								local bl, bm = be.prioritizeWaveTitan()
								if bl and bm then
									local bn = ba.livingRoot()
									if bn then
										local bo = os.clock()
										local bq = _mn((_tn(aV("FloatHeightSlider", 250)) or 250) * 0.09, 14)
										ba.travelTo(bm.Position + _vn(0, bq, 0))
										if
											(bm.Position - bn.Position).Magnitude <= 35
											and (bo - (RT.WaveState.LastWaveSlashAt or 0)) >= 0.44
										then
											RT.WaveState.LastWaveSlashAt = bo
											a8(bm)
										end
									end
								end
							end
							if RT.UI.WavesStatus and type(RT.UI.WavesStatus.SetText) == "function" then
								local bl = be.HQHealthPercent()
								local bm = bl and _sf("%.0f%%", bl) or "-"
								_pc(
									RT.UI.WavesStatus.SetText,
									RT.UI.WavesStatus,
									_sf("Status: Wave %d | HQ %s | Gold %s", bi, bm, ba.formatNumber(be.getWaveGold()))
								)
							end
						end
					end
					do
						local function bh(bi)
							if not aE then
								return _T
							end
							if type(aE.Options) == "table" and aE.Options[bi] ~= nil then
								return _T
							end
							if type(aE.Toggles) == "table" and aE.Toggles[bi] ~= nil then
								return _T
							end
							return _F
						end
						local function bi(bj, fn)
							if not aE then
								return
							end
							local bk = (type(aE.Toggles) == "table" and aE.Toggles[bj])
								or (type(aE.Options) == "table" and aE.Options[bj])
							if type(bk) == "table" and type(bk.OnChanged) == "function" then
								bk:OnChanged(fn)
							end
						end
						bi("StartTypeDropdown", function()
							aG.StartTypeDropdown = aV("StartTypeDropdown", "Missions")
							bc.RefreshMode()
						end)
						bi("MapDropdown", function()
							aG.MapDropdown = aV("MapDropdown", C.BEST_EXP)
							bc.RefreshObjectives()
							bc.RefreshDifficulties()
						end)
						bi("ObjectiveDropdown", function()
							aG.ObjectiveDropdown = aV("ObjectiveDropdown", "Skirmish")
							bc.RefreshDifficulties()
							bc.UpdateExpPickLabel()
						end)
						bi("AutoStartToggle", function(v)
							aG.AutoStartToggle = v == _T
							bc.setAutoStart("Missions", aG.AutoStartToggle)
						end)
						bi("AutoRetryToggle", function(v)
							aG.AutoRetryToggle = v == _T
							RT.Retry.Missions = aG.AutoRetryToggle
							RT.AutoRetry = RT.Retry.Missions or RT.Retry.Raids or RT.Retry.Waves
						end)
						bi("AutoRaidToggle", function(v)
							aG.AutoRaidToggle = v == _T
							bc.setAutoStart("Raids", aG.AutoRaidToggle)
						end)
						bi("AutoRetryRaidsToggle", function(v)
							aG.AutoRetryRaidsToggle = v == _T
							RT.Retry.Raids = aG.AutoRetryRaidsToggle
							RT.AutoRetry = RT.Retry.Missions or RT.Retry.Raids or RT.Retry.Waves
						end)
						bi("RaidBossDropdown", function()
							aG.RaidBossDropdown = aV("RaidBossDropdown", "Attack Titan")
							bd.RefreshRaidDifficulties()
						end)
						bi("AutoWavesToggle", function(v)
							aG.AutoWavesToggle = v == _T
							bc.setAutoStart("Waves", aG.AutoWavesToggle)
						end)
						bi("AutoRetryWavesToggle", function(v)
							aG.AutoRetryWavesToggle = v == _T
							RT.Retry.Waves = aG.AutoRetryWavesToggle
							RT.AutoRetry = RT.Retry.Missions or RT.Retry.Raids or RT.Retry.Waves
						end)
						bi("ColossalBlindToggle", function(v)
							RT.Colossal.BlindTitans = v == _T
						end)
						bi("ColossalCannonToggle", function(v)
							RT.Colossal.Cannons = v == _T
						end)
						bi("ColossalCannonHitsSlider", function(v)
							RT.Colossal.CannonHits = _tn(v) or 5
						end)
						bi("ColossalNukeToggle", function(v)
							RT.Colossal.Nuke = v == _T
						end)
						bi("RaidChestRaiderToggle", function(v)
							RT.RaidChests.Raider = v == _T
						end)
						bi("RaidChestEmperorToggle", function(v)
							RT.RaidChests.Emperor = v == _T
						end)
						local bj = aF.MissionsTab
						if bj and type(bj.AddGroupbox) == "function" then
							local bk = bj:AddGroupbox("Objectives, Stall & Return", "compass")
							RT.UI.ExpPick = bk:AddLabel("EXP pick: -")
							RT.UI.MissionStatus = bk:AddLabel("Status: Idle")
							if not bh("MissionSafetyTimer") then
								bk:AddSlider("MissionSafetyTimer", {
									Text = "Mission Safety Timer",
									Description = "A mission lasts at most this long without progress (0 = off)",
									Default = aG.MissionSafetyTimer or 240,
									Min = 0,
									Max = 600,
									Decimals = 0,
									Suffix = "s",
									Callback = function(v)
										aG.MissionSafetyTimer = _tn(v) or 240
									end,
								})
							end
							if not bh("ReturnAfterSlider") then
								bk:AddSlider("ReturnAfterSlider", {
									Text = "Return After Runs",
									Description = "Runs before it goes back (0 = never)",
									Default = aG.ReturnAfterSlider or 0,
									Min = 0,
									Max = 50,
									Decimals = 0,
									Callback = function(v)
										aG.ReturnAfterSlider = _tn(v) or 0
										RT.ReturnAfter = aG.ReturnAfterSlider
									end,
								})
							end
							if not bh("ReturnToDropdown") then
								bk:AddDropdown("ReturnToDropdown", {
									Text = "Return To",
									Description = "Where it goes back to",
									Values = { "Lobby", "Menu" },
									Default = aG.ReturnToDropdown or "Lobby",
									Callback = function(v)
										aG.ReturnToDropdown = v or "Lobby"
										RT.ReturnTo = aG.ReturnToDropdown
									end,
								})
							end
							if not bh("StallMinutesToggle") then
								bk:AddToggle("StallMinutesToggle", {
									Text = "Stall Minutes",
									Description = "Holds the last titans a few minutes",
									Default = _F,
									Callback = function(v)
										aG.StallMinutesToggle = v == _T
										RT.Stall.UseMinutes = aG.StallMinutesToggle
									end,
								})
							end
							if not bh("StallMinutesSlider") then
								bk:AddSlider("StallMinutesSlider", {
									Text = "Minutes To Hold",
									Default = 0,
									Min = 0,
									Max = 15,
									Decimals = 0,
									Suffix = "m",
									Callback = function(v)
										aG.StallMinutesSlider = _tn(v) or 0
										RT.Stall.Minutes = aG.StallMinutesSlider
									end,
								})
							end
							if not bh("StallSecondsToggle") then
								bk:AddToggle("StallSecondsToggle", {
									Text = "Stall Seconds",
									Description = "Holds the last titans a few seconds",
									Default = _F,
									Callback = function(v)
										aG.StallSecondsToggle = v == _T
										RT.Stall.UseSeconds = aG.StallSecondsToggle
									end,
								})
							end
							if not bh("StallSecondsSlider") then
								bk:AddSlider("StallSecondsSlider", {
									Text = "Seconds To Hold",
									Default = aG.StallSecondsSlider or 0,
									Min = 0,
									Max = 59,
									Decimals = 0,
									Suffix = "s",
									Callback = function(v)
										aG.StallSecondsSlider = _tn(v) or 0
										RT.Stall.Seconds = aG.StallSecondsSlider
									end,
								})
							end
							if not bh("EscortFocusToggle") then
								bk:AddToggle("EscortFocusToggle", {
									Text = "Escort Threat Priority",
									Description = "Prioritizes titans near the escort target",
									Default = _T,
									Callback = function(v)
										aG.EscortFocusToggle = v == _T
									end,
								})
							end
							if not bh("DefenseFocusToggle") then
								bk:AddToggle("DefenseFocusToggle", {
									Text = "Defense Threat Priority",
									Description = "Prioritizes titans attacking defense objectives",
									Default = _T,
									Callback = function(v)
										aG.DefenseFocusToggle = v == _T
									end,
								})
							end
							if not bh("SupplyAutoCollectToggle") then
								bk:AddToggle("SupplyAutoCollectToggle", {
									Text = "Auto Supply Objective",
									Description = "Collects and delivers supply crates automatically",
									Default = _T,
									Callback = function(v)
										aG.SupplyAutoCollectToggle = v == _T
									end,
								})
							end
						end
						local bk = aF.RaidsTab
						if bk and type(bk.AddGroupbox) == "function" then
							local bl = bk:AddGroupbox("Raid Phases & Actions", "target")
							RT.UI.RaidStatus = bl:AddLabel("Raid: Idle")
							if not bh("RaidWeakspotPriorityToggle") then
								bl:AddToggle("RaidWeakspotPriorityToggle", {
									Text = "Target Boss Weakspots",
									Description = "Breaks boss weakspots before targeting the nape",
									Default = _T,
									Callback = function(v)
										aG.RaidWeakspotPriorityToggle = v == _T
									end,
								})
							end
							if not bh("RaidCrystalBreakerToggle") then
								bl:AddToggle("RaidCrystalBreakerToggle", {
									Text = "Break Hardening Crystals",
									Description = "Targets Female/Armored hardening crystals first",
									Default = _T,
									Callback = function(v)
										aG.RaidCrystalBreakerToggle = v == _T
									end,
								})
							end
							if not bh("RaidLimbTargetToggle") then
								bl:AddToggle("RaidLimbTargetToggle", {
									Text = "Target Boss Limbs",
									Description = "Cuts boss ankles/arms to stagger phases",
									Default = _T,
									Callback = function(v)
										aG.RaidLimbTargetToggle = v == _T
									end,
								})
							end
							if not bh("RaidMinCreditSlider") then
								bl:AddSlider("RaidMinCreditSlider", {
									Text = "Min Chest Damage %",
									Description = "Minimum damage credit required before claiming chests",
									Default = 5,
									Min = 0,
									Max = 50,
									Decimals = 0,
									Suffix = "%",
									Callback = function(v)
										aG.RaidMinCreditSlider = _tn(v) or 5
									end,
								})
							end
							bl:AddButton({
								Text = "Start Raid Now",
								Description = "Creates and starts the selected raid from the lobby",
								Callback = function()
									if not bc.startNowBlocked("Raids") then
										_tks(bc.StartRun, _T, "Raids")
									end
								end,
							})
							bl:AddButton({
								Text = "Claim Raid Chests Now",
								Description = "Attempts to open Raider's Chest & Emperor's Trove",
								Callback = function()
									_tks(bd.claimEligibleRaidChests)
								end,
							})
						end
						local bl = aF.WavesTab
						if bl and type(bl.AddGroupbox) == "function" then
							local bm = bl:AddGroupbox("Wave Refills, Upgrades & Priority", "shield")
							RT.UI.WavesStatus = bm:AddLabel("Status: Idle")
							RT.UI.WavePerksLabel = bm:AddLabel("Perks on: -")
							if not bh("WavesUpgradeToggle") then
								bm:AddToggle("WavesUpgradeToggle", {
									Text = "Upgrade Gear Between Waves",
									Description = "Upgrades your gear stats between waves",
									Default = _F,
									Callback = function(v)
										aG.WavesUpgradeToggle = v == _T
										RT.Waves.Upgrade = aG.WavesUpgradeToggle
									end,
								})
							end
							if not bh("WavesRefillToggle") then
								bm:AddToggle("WavesRefillToggle", {
									Text = "Buy Wave Refills",
									Description = "Buys refills at the HQ when you run low",
									Default = _F,
									Callback = function(v)
										aG.WavesRefillToggle = v == _T
										RT.Waves.BuyRefills = aG.WavesRefillToggle
									end,
								})
							end
							if not bh("WavesRefillMidWave") then
								bm:AddToggle("WavesRefillMidWave", {
									Text = "Mid-Wave Refills",
									Description = "Also buys mid wave once you run out",
									Default = _F,
									Callback = function(v)
										aG.WavesRefillMidWave = v == _T
										RT.Waves.MidWaveRefills = aG.WavesRefillMidWave
									end,
								})
							end
							if not bh("WavesRefillKeep") then
								bm:AddSlider("WavesRefillKeep", {
									Text = "Keep Refills",
									Description = "Buys more once you're down to this many",
									Default = aG.WavesRefillKeep or 3,
									Min = 0,
									Max = 15,
									Decimals = 0,
									Callback = function(v)
										aG.WavesRefillKeep = _tn(v) or 3
										RT.Waves.KeepRefills = aG.WavesRefillKeep
									end,
								})
							end
							if not bh("WavesAutoSkipToggle") then
								bm:AddToggle("WavesAutoSkipToggle", {
									Text = "Auto Skip Wave Intermission",
									Description = "Immediately votes to skip wave countdowns",
									Default = _F,
									Callback = function(v)
										aG.WavesAutoSkipToggle = v == _T
										RT.Waves.AutoSkip = aG.WavesAutoSkipToggle
									end,
								})
							end
							if not bh("WavesTurretPriorityToggle") then
								bm:AddToggle("WavesTurretPriorityToggle", {
									Text = "Defend Turrets First",
									Description = "Prioritizes titans threatening wave turrets",
									Default = _T,
									Callback = function(v)
										aG.WavesTurretPriorityToggle = v == _T
										RT.Waves.TurretPriority = aG.WavesTurretPriorityToggle
									end,
								})
							end
							if not bh("WavesSupplyPriorityToggle") then
								bm:AddToggle("WavesSupplyPriorityToggle", {
									Text = "Defend Supply Stations",
									Description = "Prioritizes titans near supply & refill desks",
									Default = _T,
									Callback = function(v)
										aG.WavesSupplyPriorityToggle = v == _T
										RT.Waves.SupplyPriority = aG.WavesSupplyPriorityToggle
									end,
								})
							end
							bm:AddButton({
								Text = "Start Waves Now",
								Description = "Creates and starts a Waves match from the lobby",
								Callback = function()
									if not bc.startNowBlocked("Auto Waves") then
										_tks(bc.StartRun, _T, "Waves")
									end
								end,
							})
							bm:AddButton({
								Text = "Vote / Skip Wave",
								Description = "Sends a start/skip vote immediately",
								Callback = function()
									a2("Waves", "Vote", "Skip")
								end,
							})
						end
						bc.UpdateExpPickLabel()
						_tin(S.StepHooks, {
							name = "AOTR_MissionsRunner",
							fn = function()
								local bm = os.clock()
								if (bm - (RT.LastStepTimes.Missions or 0)) < 0.35 then
									return
								end
								RT.LastStepTimes.Missions = bm
								bc.stepMissionsRunner()
							end,
						})
						_tin(S.StepHooks, {
							name = "AOTR_RaidsRunner",
							fn = function()
								local bm = os.clock()
								if (bm - (RT.LastStepTimes.Raids or 0)) < 0.25 then
									return
								end
								RT.LastStepTimes.Raids = bm
								bd.stepRaidsRunner()
							end,
						})
						_tin(S.StepHooks, {
							name = "AOTR_WavesRunner",
							fn = function()
								local bm = os.clock()
								if (bm - (RT.LastStepTimes.Waves or 0)) < 0.25 then
									return
								end
								RT.LastStepTimes.Waves = bm
								be.stepWavesRunner()
							end,
						})
						_tin(S.StepHooks, {
							name = "AOTR_ModeMonitor",
							fn = function()
								local bm = os.clock()
								if (bm - (RT.LastStepTimes.Monitor or 0)) < 1.5 then
									return
								end
								RT.LastStepTimes.Monitor = bm
								if RT.RefreshQueued and bm >= (RT.LoadingConfigUntil or 0) then
									RT.RefreshQueued = _F
									bc.RefreshMode()
								end
							end,
						})
						_tin(S.UnloadHooks, function()
							RT.AutoStart = _F
							RT.AutoRetry = _F
							RT.WavesBusy = _F
							RT.OnCannon = _F
							RT.StartBusy = nil
							RT.StartBusyOwner = nil
							RT.Stall.StartedAt = nil
							RT.Failsafe.Triggered = _F
							for _, bm in _ip({
								"AutoStartToggle",
								"AutoRetryToggle",
								"AutoRaidToggle",
								"AutoRetryRaidsToggle",
								"AutoWavesToggle",
								"AutoRetryWavesToggle",
								"ColossalCannonToggle",
								"WavesVoteToggle",
								"WavesCrateToggle",
							}) do
								aG[bm] = _F
								aW(bm)
							end
							a7()
						end)
					end
				end
			end)()
			if type(aC) == "function" then
				aC(aB)
			end
		end
		do
			local aC = (function()
				return function(aD)
					local aE = aD.Library
					local aF = aD.Window
					local aG = aD.Tabs or {}
					local S = aD.S or {}
					local aH = aD.State or {}
					local aI = aD.Connections or S.Connections or {}
					local aJ = aD.RemoteCache or {}
					local aK = aD.SavedOriginals or {}
					local aL = aD.KNOWN_CODES
						or {
							"FREESPINS",
							"LIKES400K",
							"LIKES450K",
							"LIKES500K",
							"UPDATES2",
							"THUNDERSPEARS",
							"COLOSSAL",
							"REVOLUTION",
						}
					local aM = aD.RARITY_LIST or { "Common", "Rare", "Epic", "Legendary", "Mythic", "Divine" }
					local aN = aD.safeCall
						or function(aO, fn, ...)
							local ok, aP = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:AOTR] " .. _ts(aO) .. ": " .. _ts(aP))
							end
							return ok, aP
						end
					local aO = aD.getFlag
						or function(aP, aQ)
							if type(aH) == "table" and aH[aP] ~= nil then
								return aH[aP]
							end
							local aR = aE and aE.Flags or {}
							if aR[aP] ~= nil then
								return aR[aP]
							end
							local aS = aE and aE.Options and aE.Options[aP]
							if type(aS) == "table" and aS.Value ~= nil then
								return aS.Value
							end
							return aQ
						end
					local aP = aD.clearConnection
						or function(aQ)
							local aR = aI[aQ]
							if aR then
								if
									_tf(aR) == "RBXScriptConnection"
									or (type(aR) == "table" and type(aR.Disconnect) == "function")
								then
									_pc(function()
										aR:Disconnect()
									end)
								end
								aI[aQ] = nil
							end
						end
					local aQ = aD.Players or game:GetService("Players")
					local aR = aD.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local aS = aD.RunService or game:GetService("RunService")
					local aT = aD.HttpService or game:GetService("HttpService")
					local aU = aD.LocalPlayer or (aQ and aQ.LocalPlayer)
					local aV = aD.GearTab or aG.GearTab
					local aW = aD.PrestigeTab or aG.PrestigeTab
					local aX = aD.RewardsTab or aG.RewardsTab
					local aY = aD.RemotesExt
					local aZ = aD.HooksExt
					local a0 = aY and aY.GameData
					local a1 = aD.ProgExt or {}
					aD.ProgExt = a1
					local a2 = a1.State
						or {
							Alive = _T,
							ActiveSlot = nil,
							CachedData = nil,
							CachedDataAt = 0,
							CachedSlot = nil,
							CachedSlotAt = 0,
							CachedPotential = nil,
							PotentialWeapon = nil,
							PerksMetaCache = nil,
							FamiliesCatalog = nil,
							InterfaceRef = nil,
							ActorBridge = { actor = nil, chan = nil, data = nil, at = 0, lastPollAt = 0 },
							NextLoginAt = 0,
							NextDailyAt = 0,
							NextAchievementsAt = 0,
							NextBattlepassAt = 0,
							BattlepassClaims = 0,
							LastRewardsAt = 0,
							BoostGeneration = 0,
							BoostRefreshBuffer = 90,
							BoostExpUntilPrestige = 3,
							LastBoostCheckAt = 0,
							PrestigeBackoffUntil = 0,
							PrestigeFailCount = 0,
							PrestigeReleasedAt = 0,
							PrestigeWaiting = _F,
							NextTalents = nil,
							AutoRollRunning = _F,
							SpinClanPlaceId = nil,
							SpinClanName = "-",
							SpinClanRarity = "-",
							LastRollAt = 0,
							RollCooldown = 1.25,
							SlotDelay = 1.5,
							LastSlotTryAt = 0,
							LastEquipWeaponAt = 0,
							LastUpgradeAt = 0,
							LastSkillTreeAt = 0,
							LastPerksAt = 0,
							LastMemoriesAt = 0,
							LastMasteryAt = 0,
							LastSellAt = 0,
							LastBuySpinsAt = 0,
							LastConvertSpinsAt = 0,
							LastBattlepassBuyAt = 0,
							BattlepassOwned = _F,
							RedeemingCodes = _F,
							ThunderSpearActive = _F,
							ThunderSpearLastQuest = nil,
							ThunderSpearFailCount = 0,
							LastThunderSpearAt = 0,
							StatsTries = 0,
							StatsRetryAt = 0,
							LastStatAllocAt = 0,
							StepAccumulator = 0,
							StepConns = {},
							FlagHooks = {},
							OwnedBoostCache = {},
						}
					a1.State = a2
					a2.Alive = not S.Unloaded
					local a3 = {
						Menu = 13379208636,
						Lobby = 14916516914,
						Trading = 14932214603,
						SidePlaces = { [14932214603] = _T, [15030367419] = _T, [15220308770] = _T },
					}
					local a4 = {}
					for a5, a6 in _ip(aM) do
						a4[a6] = a5
						a4[_slw(a6)] = a5
					end
					a4["Mythical"] = a4["Mythic"] or 5
					a4["mythical"] = a4["Mythic"] or 5
					a4["Secret"] = a4["Mythic"] or 5
					a4["secret"] = a4["Mythic"] or 5
					local a5 = {}
					do
						local a6 = {}
						local a7 = {
							"FREESPINS",
							"LIKES400K",
							"LIKES450K",
							"LIKES500K",
							"LIKES1M400K",
							"UPDATES2",
							"UPDATE5",
							"THUNDERSPEARS",
							"COLOSSAL",
							"REVOLUTION",
							"FREECODE8",
							"FREECODE9",
							"FREECODE10",
							"FREECODE11",
						}
						for _, c in _ip(aL) do
							if type(c) == "string" and c ~= "" and not a6[c] then
								a6[c] = _T
								_tin(a5, c)
							end
						end
						for _, c in _ip(a7) do
							if not a6[c] then
								a6[c] = _T
								_tin(a5, c)
							end
						end
					end
					local a6
					local a7
					local a8
					local a9
					local a_
					local ba
					local bc
					local bd
					local be
					local bf
					local bh
					local bi
					local bj
					local bk
					local bl
					local bm
					local bn
					local bo
					local bq
					local br
					local bs
					local bt
					local bu
					local bw
					local bx
					local by
					local bz
					local bA
					local bB
					local bC
					local bD
					local bE
					local bF
					do
						local function bG()
							if type(getgenv) == "function" then
								local ok, g = _pc(getgenv)
								if ok and type(g) == "table" then
									return g
								end
							end
							return _G
						end
						function a6(bH)
							if not aE then
								return _F
							end
							if type(bH) ~= "string" or bH == "" then
								return _T
							end
							if aE.Options and aE.Options[bH] ~= nil then
								return _F
							end
							if aE.Toggles and aE.Toggles[bH] ~= nil then
								return _F
							end
							return _T
						end
						function a7(bH, bI)
							if not aE or type(bH) ~= "string" or type(bI) ~= "function" then
								return
							end
							if a2.FlagHooks[bH] then
								return
							end
							local bJ = (aE.Options and aE.Options[bH]) or (aE.Toggles and aE.Toggles[bH])
							if type(bJ) == "table" and type(bJ.OnChanged) == "function" then
								a2.FlagHooks[bH] = _T
								aN("HookFlag:" .. bH, function()
									bJ:OnChanged(function(bK)
										bI(bK)
									end)
								end)
							end
						end
						function a8(bH, bI, bJ, bK)
							if aE and type(aE.Notify) == "function" and not S.Unloaded then
								_pc(
									aE.Notify,
									aE,
									{ Title = _ts(bH or "Katalyst"), Description = _ts(bI or ""), Time = _tn(bJ) or 4, Type = bK }
								)
							end
						end
						function a9(bH)
							if aZ and type(aZ.dbgLog) == "function" then
								_pc(aZ.dbgLog, bH)
							end
						end
						function a_(bH)
							local s = _ts(bH or "")
							local bI = s:match("^%s*(.-)%s*$")
							return bI or ""
						end
						function ba(bH)
							local bI = {}
							local bJ = _ts(bH or "")
							for bK in bJ:gmatch("[^,]+") do
								local bL = a_(bK):lower()
								if bL ~= "" then
									_tin(bI, bL)
								end
							end
							return bI
						end
						function bc(bH)
							local n = _tn(bH)
							if not n then
								return "-"
							end
							local s = _ts(_mf(n + 0.5))
							local bI, bJ = s:match("^(-?)(%d+)$")
							if bJ then
								local bK = bJ:reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
								return bI .. bK
							end
							return s
						end
						function bd(bH)
							local bI = _mx(0, _mf(_tn(bH) or 0))
							if bI >= 3600 then
								return _sf("%dh %02dm", _mf(bI / 3600), _mf((bI % 3600) / 60))
							elseif bI >= 60 then
								return _sf("%dm %02ds", _mf(bI / 60), bI % 60)
							end
							return _ts(bI) .. "s"
						end
						function be(...)
							if aY and type(aY.getRemote) == "function" then
								return aY.getRemote(...)
							end
							if type(aD.getRemote) == "function" then
								return aD.getRemote(...)
							end
							local bH = nil
							if aR then
								local bI = aR:FindFirstChild("Assets")
								local bJ = (bI and bI:FindFirstChild("Remotes")) or aR:FindFirstChild("Remotes", _T)
								if bJ then
									bH = bJ:FindFirstChild("GET", _T) or bJ:FindFirstChild("Get", _T)
								end
							end
							if bH and bH:IsA("RemoteFunction") then
								return aN("ProgGetRemote", bH.InvokeServer, bH, ...)
							end
							return _F, nil
						end
						function bf(...)
							if aY and type(aY.postRemote) == "function" then
								return aY.postRemote(...)
							end
							if type(aD.postRemote) == "function" then
								return aD.postRemote(...)
							end
							local bH = nil
							if aR then
								local bI = aR:FindFirstChild("Assets")
								local bJ = (bI and bI:FindFirstChild("Remotes")) or aR:FindFirstChild("Remotes", _T)
								if bJ then
									bH = bJ:FindFirstChild("POST", _T) or bJ:FindFirstChild("Post", _T)
								end
							end
							if bH and bH:IsA("RemoteEvent") then
								return aN("ProgPostRemote", bH.FireServer, bH, ...)
							end
							return _F
						end
						function bh()
							if a0 and type(a0.inMenu) == "function" then
								local ok, bH = _pc(a0.inMenu)
								if ok then
									return bH == _T
								end
							end
							return game.PlaceId == a3.Menu
						end
						function bi()
							if a0 and type(a0.inLobby) == "function" then
								local ok, bH = _pc(a0.inLobby)
								if ok then
									return bH == _T
								end
							end
							return game.PlaceId == a3.Lobby
						end
						function bj()
							if a0 and type(a0.inMission) == "function" then
								local ok, bH = _pc(a0.inMission)
								if ok then
									return bH == _T
								end
							end
							return not bi() and not bh() and not a3.SidePlaces[game.PlaceId]
						end
						function bk()
							if a0 and type(a0.inWaves) == "function" then
								local ok, bH = _pc(a0.inWaves)
								if ok then
									return bH == _T
								end
							end
							return workspace:GetAttribute("Type") == "Waves"
						end
						function bl()
							if a0 and type(a0.inRaids) == "function" then
								local ok, bH = _pc(a0.inRaids)
								if ok then
									return bH == _T
								end
							end
							return workspace:GetAttribute("Type") == "Raids"
						end
						function bm()
							local bH = aU and aU.UserId or 0
							return "KatalystHub/AOTR/" .. _ts(bH)
						end
						function bn()
							if type(isfolder) ~= "function" or type(makefolder) ~= "function" then
								return _F
							end
							local bH = { "KatalystHub", "KatalystHub/AOTR", bm() }
							for _, bI in _ip(bH) do
								local bJ, bK = _pc(isfolder, bI)
								if not bJ or not bK then
									_pc(makefolder, bI)
								end
							end
							return _T
						end
						function bo(bH)
							local p = _tn(bH) or 0
							if p >= 15 then
								return "S+"
							elseif p >= 13 then
								return "S"
							elseif p >= 11 then
								return "A+"
							elseif p >= 9 then
								return "A"
							elseif p >= 7 then
								return "B+"
							elseif p >= 5 then
								return "B"
							elseif p >= 3 then
								return "C"
							end
							return "D"
						end
						function bq(bH, bI)
							if type(writefile) ~= "function" then
								return
							end
							_pc(function()
								bn()
								local bJ = bm() .. "/potential_cache.txt"
								writefile(bJ, _ts(bH) .. "|" .. _ts(bI or "Blades"))
							end)
						end
						function br()
							if type(isfile) ~= "function" or type(readfile) ~= "function" then
								return nil, nil
							end
							local bH = bm() .. "/potential_cache.txt"
							local bI, bJ = _pc(isfile, bH)
							if not bI or not bJ then
								return nil, nil
							end
							local bK, bL = _pc(readfile, bH)
							if not bK or type(bL) ~= "string" then
								return nil, nil
							end
							local bM, bN = bL:match("^([^|]+)|?(.*)$")
							local bO = _tn(bM)
							if bO then
								a2.CachedPotential = bO
								a2.PotentialWeapon = (bN and bN ~= "") and bN or "Blades"
							end
							return a2.CachedPotential, a2.PotentialWeapon
						end
						function bs()
							if a2.InterfaceRef and a2.InterfaceRef.Parent then
								return a2.InterfaceRef
							end
							local bH = aU and aU:FindFirstChildOfClass("PlayerGui")
							if bH then
								local bI = bH:FindFirstChild("Interface")
								if bI then
									a2.InterfaceRef = bI
									return bI
								end
								for _, bJ in _ip(bH:GetChildren()) do
									if bJ.Name == "Interface" then
										a2.InterfaceRef = bJ
										return bJ
									end
								end
							end
							local bI = aU and aU.Character
							if bI then
								local bJ = bI:FindFirstChild("Actor")
								if bJ then
									local bK = bJ:FindFirstChild("Interface", _T)
									if bK then
										a2.InterfaceRef = bK
										return bK
									end
								end
							end
							if bH then
								local bJ = bH:FindFirstChild("Interface", _T)
								if bJ then
									a2.InterfaceRef = bJ
									return bJ
								end
							end
							return nil
						end
						function bt(bH, ...)
							local bI = bH
							local bJ = _sl("#", ...)
							for i = 1, bJ do
								if not bI then
									return nil
								end
								local bK = _sl(i, ...)
								bI = bI:FindFirstChild(bK)
							end
							return bI
						end
						function bu()
							if a0 and type(a0.readCurrencyFromUI) == "function" then
								local ok, g, bH = _pc(a0.readCurrencyFromUI)
								if ok and (g ~= nil or bH ~= nil) then
									return g, bH
								end
							end
							local bH = bs()
							if not bH then
								return nil, nil
							end
							local bI = bt(bH, "HUD", "Main", "Currencies") or bH:FindFirstChild("Currencies", _T)
							if not bI then
								return nil, nil
							end
							local bJ = bt(bI, "Gold", "Amount")
							local bK = bt(bI, "Gems", "Amount")
							local bL, bM = nil, nil
							if bJ and bJ:IsA("TextLabel") and bJ.Text ~= "" then
								bL = _tn((bJ.Text:gsub("[^%d%.%-]", "")))
							end
							if bK and bK:IsA("TextLabel") and bK.Text ~= "" then
								bM = _tn((bK.Text:gsub("[^%d%.%-]", "")))
							end
							return bL, bM
						end
						function bw(bH)
							if a0 and type(a0.storage) == "function" then
								local ok, bI = _pc(a0.storage, bH)
								if ok and type(bI) == "table" then
									return bI
								end
							end
							if not aR then
								return nil
							end
							local bI = aR:FindFirstChild("Modules")
							local bJ = bI and bI:FindFirstChild("Storage")
							local bK = bJ and bJ:FindFirstChild(bH)
							if bK and bK:IsA("ModuleScript") then
								local ok, bL = _pc(require, bK)
								if ok and type(bL) == "table" then
									return bL
								end
							end
							return nil
						end
						local function bH()
							local bI = a2.ActorBridge
							if bI.data and (os.clock() - bI.at) < 2.0 then
								return bI.data
							end
							if (os.clock() - bI.lastPollAt) < 1.5 then
								return bI.data
							end
							bI.lastPollAt = os.clock()
							local bJ = bG()
							local bK = (type(bJ) == "table" and _rg(bJ, "run_on_actor")) or _rg(_G, "run_on_actor")
							local bL = (type(bJ) == "table" and _rg(bJ, "create_comm_channel"))
								or _rg(_G, "create_comm_channel")
							local bM = (type(bJ) == "table" and _rg(bJ, "getactors")) or _rg(_G, "getactors")
							if type(bK) ~= "function" or type(bL) ~= "function" or type(bM) ~= "function" then
								return bI.data
							end
							local bN = aU and aU:FindFirstChild("PlayerScripts")
							local bO = aU and aU.Character
							local bP = nil
							local bQ, bR = _pc(bM)
							if bQ and type(bR) == "table" then
								for _, bS in _ip(bR) do
									if bO and bS:IsDescendantOf(bO) then
										bP = bS
										break
									end
									if bS.Name == "Actor" and bN and bS:IsDescendantOf(bN) then
										bP = bS
									end
								end
							end
							if not bP then
								return bI.data
							end
							if bO and bP:IsDescendantOf(bO) then
								return bI.data
							end
							if type(bJ.ZeroAOTRDataStop) == "function" then
								_pc(bJ.ZeroAOTRDataStop)
							end
							local bS, bT, bU = _pc(bL)
							if not bS or not bT or not bU then
								return bI.data
							end
							local bV = {}
							local bW = nil
							local bX = 0
							bU.Event:Connect(function(bY, bZ, b0, b1, b2)
								if bY ~= "part" then
									return
								end
								if bZ ~= bW then
									bW = bZ
									bV = {}
									bX = 0
								end
								if bV[b0] == nil then
									bV[b0] = b2
									bX += 1
								end
								if bX == b1 then
									local b3 = _tcc(bV)
									bV = {}
									bX = 0
									local b4, b5 = _pc(aT.JSONDecode, aT, b3)
									if b4 and type(b5) == "table" and type(b5.Slots) == "table" then
										bI.data = b5
										bI.at = os.clock()
									end
								end
							end)
							local bY = [[
local LP = game:GetService("Players").LocalPlayer
local function current(h)
	if type(h) ~= "table" or type(rawget(h, "Modules")) ~= "table" or type(rawget(h, "Cache")) ~= "table" then
		return false
	end
	local char = rawget(rawget(h, "Cache"), "Character")
	return char == nil or char == LP.Character
end
local function host()
	local h = getgenv().ZeroGameHost
	if current(h) then return h end
	for _, v in ipairs(getgc(true)) do
		if current(v) and (type(rawget(v, "Loadout")) == "table" or type(rawget(rawget(v, "Cache"), "Data")) == "table") then
			getgenv().ZeroGameHost = v
			return v
		end
	end
end
local function send(chan, kind, seq, json)
	local n = math.max(1, math.ceil(#json / 3000))
	for i = 1, n do
		chan:Fire(kind, seq, i, n, json:sub((i - 1) * 3000 + 1, i * 3000))
	end
end
local id = ...
local chan = get_comm_channel(id)
local HttpService = game:GetService("HttpService")
local alive, last, seq = true, nil, 0
chan.Event:Connect(function(kind)
	if kind == "stop" then alive = false elseif kind == "want" then last = nil end
end)
while alive do
	local h = host()
	local data = h and h.Cache and h.Cache.Data
	if type(data) == "table" and data ~= last then
		local ok, json = pcall(HttpService.JSONEncode, HttpService, data)
		if ok then
			seq += 1
			send(chan, "part", seq, json)
			last = data
		end
	end
	task.wait(h and 0.4 or 2)
end
]]
							local bZ = _pc(bK, bP, bY, bT)
							if bZ then
								bI.actor = bP
								bI.chan = bU
								bJ.ZeroAOTRDataStop = function()
									_pc(function()
										bU:Fire("stop")
									end)
								end
							end
							return bI.data
						end
						function bx(bI)
							if not bI and a2.CachedData and (os.clock() - a2.CachedDataAt) < 1.5 then
								return _T, a2.CachedData
							end
							if a0 and type(a0.fetchData) == "function" then
								local ok, bJ = _pc(a0.fetchData, bI == _T)
								if ok and type(bJ) == "table" then
									a2.CachedData = bJ
									a2.CachedDataAt = os.clock()
									if type(bJ.Next_Talents) == "table" then
										a2.NextTalents = bJ.Next_Talents
									end
									return _T, bJ
								end
							end
							local bJ = bH()
							if type(bJ) == "table" then
								a2.CachedData = bJ
								a2.CachedDataAt = os.clock()
								return _T, bJ
							end
							local bK, bL = be("S_Equipment", "Talents")
							if bK and type(bL) == "table" then
								if type(bL.Slots) == "table" then
									a2.CachedData = bL
									a2.CachedDataAt = os.clock()
								elseif bL.Progression or bL.Perks or bL.Upgrades then
									local bM = by()
									a2.CachedData = { Slots = { [bM] = bL } }
									a2.CachedDataAt = os.clock()
								end
								if type(bL.Next_Talents) == "table" then
									a2.NextTalents = bL.Next_Talents
								end
								return _T, a2.CachedData
							end
							return _F, a2.CachedData
						end
						function by()
							if a0 and type(a0.activeSlotKey) == "function" then
								local ok, k = _pc(a0.activeSlotKey)
								if ok and type(k) == "string" and k ~= "" then
									a2.ActiveSlot = k
									return k
								end
							end
							if aU then
								local bI = aU:GetAttribute("CurrentSlot") or aU:GetAttribute("Slot")
								if type(bI) == "string" and bI ~= "" then
									a2.ActiveSlot = bI
									return bI
								end
							end
							local bI = aO("SelectSlotDropdown", "A")
							if type(bI) == "string" and bI ~= "" then
								return bI
							end
							return a2.ActiveSlot or "A"
						end
						function bz(bI)
							if bI and a2.CachedSlot and (os.clock() - a2.CachedSlotAt) < 1.5 then
								return a2.CachedSlot
							end
							if a0 and type(a0.getCurrentSlotData) == "function" then
								local ok, bJ = _pc(a0.getCurrentSlotData, bI == _T)
								if ok and type(bJ) == "table" then
									a2.CachedSlot = bJ
									a2.CachedSlotAt = os.clock()
									if type(bJ.Next_Talents) == "table" then
										a2.NextTalents = bJ.Next_Talents
									end
									return bJ
								end
							end
							local _, bJ = bx(not bI)
							if type(bJ) ~= "table" then
								return a2.CachedSlot
							end
							local bK = bJ.Slots
							if type(bK) ~= "table" then
								return a2.CachedSlot
							end
							local bL = by()
							local bM = bK[bL] or bK.A or bK.B or bK.C or bK.D
							if type(bM) == "table" then
								a2.CachedSlot = bM
								a2.CachedSlotAt = os.clock()
								if type(bM.Next_Talents) == "table" then
									a2.NextTalents = bM.Next_Talents
								end
								return bM
							end
							return a2.CachedSlot
						end
						function bA()
							local bI = bz(_T)
							local g = bI and bI.Currency and _tn(bI.Currency.Gold)
							if g then
								return g
							end
							local bJ = bu()
							return _tn(bJ) or 0
						end
						function bB()
							local bI = bz(_T)
							local gm = bI and bI.Currency and _tn(bI.Currency.Gems)
							if gm then
								return gm
							end
							local _, bJ = bu()
							return _tn(bJ) or 0
						end
						function bC(bI)
							if type(bI) == "number" then
								return bI
							elseif type(bI) == "table" then
								return _tn(bI.Amount or bI.Count or bI.Quantity or bI.Value or bI[1]) or 0
							elseif bI == _T then
								return 1
							end
							return 0
						end
						function bD(bI, bJ)
							if aU then
								local v = aU:GetAttribute(bI)
								if _tn(v) then
									return _tn(v)
								end
								local ls = aU:FindFirstChild("leaderstats")
								if ls then
									local bK = ls:FindFirstChild(bI)
									if bK and _tn(bK.Value) then
										return _tn(bK.Value)
									end
								end
							end
							return bJ
						end
						function bE()
							local bI = bD("Prestige", nil)
							if bI ~= nil then
								return bI
							end
							local bJ = bz(_T)
							local p = bJ and bJ.Progression and _tn(bJ.Progression.Prestige)
							return p or 0
						end
						function bF()
							local bI = bD("Level", nil)
							if bI ~= nil then
								return bI
							end
							local bJ = bz(_T)
							local lv = bJ and bJ.Progression and _tn(bJ.Progression.Level)
							return lv or 1
						end
					end
					a1.fetchData = bx
					a1.activeSlotKey = by
					a1.getCurrentSlotData = bz
					a1.getGold = bA
					a1.getGems = bB
					a1.gradeTag = bo
					a1.savePotentialCache = bq
					a1.loadPotentialCache = br
					a1.getPlayerPrestige = bE
					a1.getPlayerLevel = bF
					a1.itemCount = bC
					a1.formatCommas = bc
					a1.formatDuration = bd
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
					do
						local bS = {
							Blades = {
								"ODM_Damage",
								"ODM_Range",
								"ODM_Control",
								"ODM_Speed",
								"ODM_Gas",
								"Blade_Durability",
								"Crit_Chance",
								"Crit_Damage",
							},
							Spears = {
								"Spears_Damage",
								"Blast_Radius",
								"TS_Range",
								"TS_Control",
								"TS_Speed",
								"Spears_Critical",
							},
						}
						local bT =
							{ 250, 500, 1000, 2000, 3500, 5500, 8000, 11000, 15000, 20000, 26000, 33000, 42000, 55000, 75000 }
						local bU = {
							Left = {
								{ id = "ODM_Damage", branch = "Offense", req = nil, cost = 1 },
								{ id = "Crit_Chance", branch = "Offense", req = "ODM_Damage", cost = 1 },
								{ id = "Crit_Damage", branch = "Offense", req = "Crit_Chance", cost = 2 },
								{ id = "Blades_Critical", branch = "Offense", req = "Crit_Damage", cost = 2 },
								{ id = "Spears_Damage", branch = "Offense", req = "ODM_Damage", cost = 2 },
								{ id = "Spears_Critical", branch = "Offense", req = "Spears_Damage", cost = 2 },
								{ id = "Blast_Radius", branch = "Offense", req = "Spears_Damage", cost = 2 },
							},
							Middle = {
								{ id = "ODM_Speed", branch = "Mobility", req = nil, cost = 1 },
								{ id = "ODM_Range", branch = "Mobility", req = "ODM_Speed", cost = 1 },
								{ id = "ODM_Control", branch = "Mobility", req = "ODM_Range", cost = 1 },
								{ id = "ODM_Gas", branch = "Mobility", req = "ODM_Control", cost = 2 },
								{ id = "Blade_Durability", branch = "Mobility", req = "ODM_Gas", cost = 2 },
								{ id = "TS_Speed", branch = "Mobility", req = "ODM_Speed", cost = 2 },
								{ id = "TS_Range", branch = "Mobility", req = "TS_Speed", cost = 2 },
								{ id = "TS_Control", branch = "Mobility", req = "TS_Range", cost = 2 },
							},
							Right = {
								{ id = "Defense_Health", branch = "Defense", req = nil, cost = 1 },
								{ id = "Defense_Damage_Reduction", branch = "Defense", req = "Defense_Health", cost = 2 },
								{ id = "Support_Cooldown_Reduction", branch = "Support", req = "Defense_Health", cost = 2 },
								{ id = "First_Aid", branch = "Support", req = "Support_Cooldown_Reduction", cost = 2 },
								{ id = "Enhanced_Metabolism", branch = "Support", req = "First_Aid", cost = 3 },
							},
						}
						local bV = { Mythic = 600, Divine = 700, Legendary = 400, Epic = 250, Rare = 150, Common = 50 }
						function bG(bW)
							local bX = bW or bz(_T)
							if type(bX) ~= "table" or type(bX.Upgrades) ~= "table" then
								return a2.CachedPotential, a2.PotentialWeapon
							end
							local bY = bX.Weapon or "Blades"
							local bZ = bX.Upgrades[bY]
							if type(bZ) ~= "table" then
								return a2.CachedPotential, bY
							end
							local b0 = 0
							local b1 = 0
							for _, b2 in _pr(bZ) do
								local n = _tn(b2)
								if n then
									b0 += n
									b1 += 1
								end
							end
							if b1 > 0 then
								local b2 = _mf(b0 / b1)
								a2.CachedPotential = b2
								a2.PotentialWeapon = bY
								bq(b2, bY)
								return b2, bY
							end
							return a2.CachedPotential, bY
						end
						function bH(bW, bX, bY)
							local bZ = bW or bz(_T)
							local b0 = (bZ and bZ.Weapon) or "Blades"
							local b1 = bS[b0] or bS.Blades
							local b2 = (bZ and bZ.Upgrades and bZ.Upgrades[b0]) or {}
							local b3 = bw("Values")
							local b4 = (type(b3) == "table" and type(b3.Upgrade_Costs) == "table" and b3.Upgrade_Costs)
								or bT
							local b5 = (type(b3) == "table" and _tn(b3.Maximum_Upgrades)) or 15
							local b6 = {}
							if type(bY) == "table" then
								for b7, b8 in _ip(bY) do
									b6[b8] = b7
								end
							end
							local b7 = 0
							local b8 = 0
							for _, v in _pr(b2) do
								b7 += _tn(v) or 0
								b8 += 1
							end
							local b9 = _mf(b7 / _mx(b8, 1))
							local b_ = {}
							for ca, cb in _ip(b1) do
								local cc = _tn(b2[cb]) or 0
								if cc < b5 and cc <= b9 + 2 then
									local ce = _tn(b4[cc + 1]) or 50000
									_tin(b_, { stat = cb, level = cc, cost = ce, orderIdx = b6[cb] or (100 + ca) })
								end
							end
							table.sort(b_, function(a, b)
								if a.level ~= b.level then
									return a.level < b.level
								end
								return a.orderIdx < b.orderIdx
							end)
							local ca = {}
							local cb = _tn(bX)
							for _, cc in _ip(b_) do
								if not cb or cc.cost <= cb then
									_tin(ca, cc.stat)
									if cb then
										cb -= cc.cost
									end
								end
							end
							return ca, b_, b9
						end
						function bI(bW)
							if not bi() then
								return _F, "not in lobby"
							end
							local bX = bz(_F)
							local bY = (bX and bX.Weapon) or "Blades"
							local bZ = bS[bY] or bS.Blades
							local b0 = bW and 0 or (_tn(aO("GearKeepGoldSlider", 0)) or 0)
							local b1 = bA()
							local b2 = _mx(0, b1 - b0)
							local b3 = aO("GearUpgradeOrderDropdown", "Balanced")
							local b4 = nil
							if b3 == "Damage First" then
								b4 = {
									"ODM_Damage",
									"Spears_Damage",
									"Crit_Damage",
									"Crit_Chance",
									"Spears_Critical",
									"Blast_Radius",
								}
							elseif b3 == "Mobility First" then
								b4 = { "ODM_Speed", "TS_Speed", "ODM_Range", "TS_Range", "ODM_Control", "TS_Control" }
							elseif b3 == "Gas & Durability" then
								b4 = { "ODM_Gas", "Blade_Durability", "ODM_Control", "TS_Control" }
							end
							local b5 = bH(bX, b2 > 0 and b2 or nil, b4)
							if #b5 == 0 then
								return _F, "short"
							end
							if a0 and type(a0.call) == "function" then
								local b6, b7 = _pc(
									a0.call,
									[[return function(h, a)
					local pickStats = a.stats
					local V = h.Modules and h.Modules.Values
					local ups = h.Loadout and h.Loadout.Upgrades and h.Loadout.Upgrades[h.Loadout.Weapon]
					if a.budget and type(V) == "table" and type(V.Upgrade_Costs) == "table" and type(ups) == "table" then
						local order = {}
						for i, stat in ipairs(a.stats) do
							local level = tonumber(ups[stat]) or 0
							if level < (tonumber(V.Maximum_Upgrades) or 15) then
								order[#order + 1] = { stat = stat, level = level, i = i, cost = tonumber(V.Upgrade_Costs[level + 1]) or math.huge }
							end
						end
						table.sort(order, function(x, y)
							if x.level ~= y.level then return x.level < y.level end
							return x.i < y.i
						end)
						pickStats = {}
						local left = a.budget
						for _, s in ipairs(order) do
							if s.cost <= left then
								pickStats[#pickStats + 1] = s.stat
								left -= s.cost
							end
						end
						if #pickStats == 0 then return "short" end
					end
					local done, changes = h:Invoke("Equipment", "Upgrade", pickStats)
					if done == nil or changes == nil then return false end
					local M = h.Modules
					if type(M.Equipment) ~= "table" then M.Equipment = require(M.Equipment) end
					h.Loadout.Upgrades = done
					M.Equipment.Capacities = M.Shared.Get_Capacity(h, h.Loadout)
					local gold = changes.Gold
					M.HUD.Display(h, gold)
					changes.Gold = nil
					M.Stats.Changes(h, M, h.Loadout, changes)
					return tonumber(gold) or true
				end]],
									{ stats = b5, budget = b2 > 0 and b2 or nil },
									5
								)
								if b6 and b7 ~= _F and b7 ~= nil then
									if b7 == "short" then
										return _F, "short"
									end
									bG(bz(_F))
									return _T, b5
								end
							end
							local b6, b7 = be("S_Equipment", "Upgrade", b5)
							if not b6 or b7 == nil then
								b6, b7 = be("Equipment", "Upgrade", b5)
							end
							if b6 and b7 ~= nil then
								bG(bz(_F))
								return _T, b5
							end
							return _F, "upgrade failed"
						end
						function bJ(bW)
							if not bi() then
								return _F
							end
							local bX = bW or aO("EquipWeaponDropdown", "Blades")
							local bY = (bX == "Thunder Spears" or bX == "Spears") and "Spears" or "Blades"
							local bZ = bz(_T)
							if bZ and bZ.Weapon == bY then
								return _T
							end
							if aY and type(aY.equipWeapon) == "function" then
								local b0 = _pc(aY.equipWeapon, bY)
								if b0 then
									a2.CachedSlotAt = 0
									return _T
								end
							end
							local b0 = be("S_Equipment", "Weapon", bY)
							if not b0 then
								b0 = be("Equipment", "Weapon", bY)
							end
							if b0 then
								a2.CachedSlotAt = 0
							end
							return b0
						end
						function bK()
							local bW = bz(_T)
							local bX = (bW and type(bW.Mastery) == "table" and bW.Mastery) or {}
							local bY = _tn(bX.Blades or bX.ODM or bD("BladesMastery", 0)) or 0
							local bZ = _tn(bX.Spears or bX.ThunderSpears or bD("SpearsMastery", 0)) or 0
							local b0 = (bW and bW.Weapon) or "Blades"
							return { Blades = bY, Spears = bZ, CurrentWeapon = b0 }
						end
						function bL()
							if not aO("MasteryFarmToggle", _F) then
								return
							end
							if not bi() then
								return
							end
							local bW = aO("MasteryModeDropdown", "Blades")
							local st = bK()
							local bX = nil
							if bW == "Blades" then
								bX = "Blades"
							elseif bW == "Thunder Spears" then
								bX = "Spears"
							elseif bW == "Balanced" then
								bX = (st.Spears < st.Blades) and "Spears" or "Blades"
							end
							if bX and st.CurrentWeapon ~= bX then
								bJ(bX)
							end
						end
						function bM()
							local bW = bw("Skills") or bw("SkillTree")
							if type(bW) == "table" and type(bW.Tree) == "table" then
								return bW.Tree
							end
							return bU
						end
						function bN()
							local p1 = aO("Priority1Dropdown", "Offense")
							local p2 = aO("Priority2Dropdown", "Mobility")
							local p3 = aO("Priority3Dropdown", "Defense")
							local bW = aO("LeftPathDropdown", "All")
							local bX = aO("MiddlePathDropdown", "All")
							local bY = aO("RightPathDropdown", "All")
							local bZ = {
								Offense = "Left",
								Left = "Left",
								Blades = "Left",
								Spears = "Left",
								Mobility = "Middle",
								Middle = "Middle",
								ODM = "Middle",
								Defense = "Right",
								Support = "Right",
								Right = "Right",
							}
							local b0 = { Left = bW, Middle = bX, Right = bY }
							local b1 = {}
							local b2 = {}
							for _, p in _ip({ p1, p2, p3, "Left", "Middle", "Right" }) do
								local b3 = bZ[p] or p
								if bU[b3] and not b2[b3] then
									b2[b3] = _T
									_tin(b1, b3)
								end
							end
							local b3 = {}
							for _, b4 in _ip(b1) do
								local b5 = b0[b4]
								for _, b6 in _ip(bU[b4]) do
									if b5 == nil or b5 == "All" or b5 == "None" or b5 == b6.id or b5 == b6.branch then
										_tin(b3, b6)
									end
								end
							end
							return b3
						end
						function bO()
							if not bi() then
								return 0
							end
							local bW = bz(_F)
							if type(bW) ~= "table" then
								return 0
							end
							local bX = (type(bW.Skills) == "table" and bW.Skills)
								or (type(bW.SkillTree) == "table" and bW.SkillTree)
								or {}
							local bY = _tn(
								bW.SkillPoints
									or (bW.Progression and bW.Progression.SkillPoints)
									or bD("SkillPoints", 0)
							) or 0
							if bY <= 0 then
								return 0
							end
							local bZ = bN()
							local b0 = 0
							for _, b1 in _ip(bZ) do
								if bY <= 0 then
									break
								end
								local b2 = bX[b1.id] == _T or (type(bX[b1.id]) == "number" and bX[b1.id] > 0)
								local b3 = (b1.req == nil) or (bX[b1.req] ~= nil and bX[b1.req] ~= _F)
								if not b2 and b3 and bY >= b1.cost then
									local b4, b5 = be("S_Equipment", "SkillTree", b1.id)
									if not b4 or b5 == nil then
										b4, b5 = be("S_Equipment", "Unlock", b1.id)
									end
									if b4 and b5 ~= _F then
										bX[b1.id] = _T
										bY -= b1.cost
										b0 += 1
										_tkw(0.15)
									end
								end
							end
							if b0 > 0 then
								a2.CachedSlotAt = 0
								a9("[SkillTree] Unlocked " .. _ts(b0) .. " skills")
							end
							return b0
						end
						function bP()
							if not aO("AutoAllocateStatsToggle", _F) then
								return 0
							end
							if not bi() then
								return 0
							end
							local bW = bz(_T)
							local bX = _tn((bW and bW.Progression and bW.Progression.StatPoints) or bD("StatPoints", 0))
								or 0
							if bX <= 0 then
								return 0
							end
							local bY = aO("StatPriorityDropdown", "Power")
							local bZ = _mn(bX, 10)
							local b0 = be("S_Equipment", "SetStat", bY, bZ)
							if not b0 then
								b0 = be("Equipment", "SetStat", bY, bZ)
							end
							if b0 then
								a2.CachedSlotAt = 0
								return bZ
							end
							return 0
						end
						function bQ()
							local bW = bw("Memories")
							if type(bW) == "table" then
								return bW
							end
							return {}
						end
						function bR()
							if not bi() then
								return _F
							end
							local bW = bz(_F)
							if type(bW) ~= "table" or type(bW.Memories) ~= "table" then
								return _F
							end
							local bX = bW.Memories
							local bY = type(bX.Storage) == "table" and bX.Storage or bX
							local bZ = type(bX.Equipped) == "table" and bX.Equipped or {}
							local b0 = bQ()
							local b1 = aO("MemoryPriorityDropdown", "Highest Rarity")
							local b2, b3 = nil, -1
							for b4, b5 in _pr(bY) do
								if type(b5) == "table" and b5.Name then
									local b6 = b0[b5.Name]
									local b7 = (type(b6) == "table" and b6.Rarity) or b5.Rarity or "Common"
									local b8 = (bV[b7] or 50) + (_tn(b5.Level) or 1) * 15
									if b1 == "Damage" and _ts(b5.Stat or ""):find("Damage") then
										b8 += 200
									elseif b1 == "Crit" and _ts(b5.Stat or ""):find("Crit") then
										b8 += 200
									elseif
										b1 == "Utility"
										and (_ts(b5.Stat or ""):find("Cooldown") or _ts(b5.Stat or ""):find("Gas"))
									then
										b8 += 200
									end
									if b8 > b3 then
										b3 = b8
										b2 = b4
									end
								end
							end
							if b2 and not bZ[b2] then
								local b4 = be("S_Equipment", "Equip", "Memories", b2)
								if not b4 then
									b4 = be("Equipment", "Memories", "Equip", b2)
								end
								if b4 then
									a2.CachedSlotAt = 0
									return _T
								end
							end
							return _F
						end
					end
					a1.computeSlotPotential = bG
					a1.getGearUpgradePlan = bH
					a1.runUpgradeGear = bI
					a1.runEquipWeapon = bJ
					a1.getMasteryStatus = bK
					a1.runSkillTreeUnlock = bO
					a1.runStatAllocator = bP
					a1.runMemoriesManager = bR
					local bS = {
						["Quakestrike"] = { base = 1, perLevel = 0.25, category = "Offense", weight = 100 },
						["Art of War"] = { base = 1, perLevel = 0.2, category = "Offense", weight = 98 },
						["Unparalleled Strength"] = { base = 1, perLevel = 0.2, category = "Body", weight = 95 },
						["Blitzblade"] = { base = 1, perLevel = 0.15, category = "Offense", weight = 92 },
						["Stalwart Durability"] = { base = 0, perLevel = 0, category = "Defense", weight = 80 },
						["Enhanced Metabolism"] = { base = 0, perLevel = 0, category = "Support", weight = 78 },
						["Omnirange"] = { base = 0, perLevel = 0, category = "Body", weight = 75 },
						["Speedy"] = { base = 0, perLevel = 0, category = "Support", weight = 72 },
						["First Aid"] = { base = 0, perLevel = 0, category = "Support", weight = 70 },
						["Immortal"] = { base = 0, perLevel = 0, category = "Defense", weight = 85 },
					}
					local bT = {
						["Quakestrike"] = "Mythic",
						["Art of War"] = "Mythic",
						["Unparalleled Strength"] = "Legendary",
						["Blitzblade"] = "Legendary",
						["Immortal"] = "Mythic",
						["Stalwart Durability"] = "Epic",
						["Enhanced Metabolism"] = "Epic",
						["Omnirange"] = "Epic",
						["Speedy"] = "Rare",
						["First Aid"] = "Rare",
					}
					local bU = { Common = 100, Rare = 250, Epic = 600, Legendary = 1500, Mythic = 4000, Divine = 6000 }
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
					do
						local b6 = { "Body", "Offense", "Defense", "Support" }
						function bV()
							if a2.PerksMetaCache then
								return a2.PerksMetaCache
							end
							local b7 = {}
							local b8 = bw("Perks")
							if type(b8) == "table" then
								for b9, b_ in _pr(b8) do
									if type(b_) == "table" then
										for ca, cb in _pr(b_) do
											local cc = (b9 == "Secret") and "Mythic" or b9
											b7[ca] = { rarity = cc, type = (type(cb) == "table" and cb.Type) or nil }
										end
									end
								end
							end
							for b9, b_ in _pr(bT) do
								if not b7[b9] then
									local sp = bS[b9]
									b7[b9] = { rarity = b_, type = sp and sp.category or nil }
								end
							end
							a2.PerksMetaCache = b7
							return b7
						end
						function bW(b7)
							if type(b7) ~= "string" then
								return "Common"
							end
							local b8 = bV()
							local b9 = b8[b7]
							if b9 and b9.rarity then
								return (b9.rarity == "Secret") and "Mythic" or b9.rarity
							end
							local b_ = bT[b7]
							if b_ then
								return (b_ == "Secret") and "Mythic" or b_
							end
							return "Common"
						end
						function bX(b7, b8)
							local b9 = bW(b7)
							local b_ = bU[b9] or 100
							return b_ * _mx(_tn(b8) or 1, 1)
						end
						function bY(b7)
							local b8 = b7 or bz(_T)
							local b9 = b8 and b8.Perks
							if type(b9) ~= "table" then
								return 1
							end
							local b_ = type(b9.Storage) == "table" and b9.Storage or {}
							local ca = type(b9.Equipped) == "table" and b9.Equipped or {}
							local cb = type(b9.Active) == "table" and b9.Active or ca
							local cc = 1
							for _, ce in _pr(cb) do
								local cg = type(ce) == "table" and ce or b_[ce]
								if type(cg) == "table" then
									local ch = bS[cg.Name]
									if ch then
										local ci = _mx((_tn(cg.Level) or 1) - 1, 0)
										cc += ch.base + ch.perLevel * ci
									end
								end
							end
							return cc
						end
						function bZ()
							if a0 and type(a0.call) == "function" then
								local b7, b8 = _pc(
									a0.call,
									[[return function(h)
					local L = h.Loadout
					if type(L) ~= "table" or type(L.Perks) ~= "table" then return nil end
					local E = h.Modules.Equipment
					if type(E) ~= "table" then
						E = require(E)
						h.Modules.Equipment = E
					end
					local function list(t)
						local out = {}
						for id, p in pairs(t or {}) do
							if type(p) == "table" then
								out[#out + 1] = { id = tostring(id), name = p.Name, level = tonumber(p.Level) or 0, type = p.Type }
							end
						end
						return out
					end
					local caps = type(E.Capacities) == "table" and E.Capacities or {}
					return { active = list(L.Perks.Active), storage = list(L.Perks.Storage), cap = tonumber(caps.Perks) or 0 }
				end]],
									{},
									4
								)
								if b7 and type(b8) == "table" then
									return b8
								end
							end
							local b7 = bz(_T)
							local b8 = b7 and b7.Perks
							if type(b8) ~= "table" then
								return { active = {}, storage = {}, cap = 4 }
							end
							local function b9(b_)
								local ca = {}
								for id, p in _pr(type(b_) == "table" and b_ or {}) do
									if type(p) == "table" then
										_tin(
											ca,
											{ id = _ts(id), name = p.Name, level = _tn(p.Level) or 0, type = p.Type }
										)
									elseif
										type(p) == "string"
										and type(b8.Storage) == "table"
										and type(b8.Storage[p]) == "table"
									then
										local s = b8.Storage[p]
										_tin(
											ca,
											{ id = _ts(p), name = s.Name, level = _tn(s.Level) or 0, type = s.Type }
										)
									end
								end
								return ca
							end
							return { active = b9(b8.Active or b8.Equipped), storage = b9(b8.Storage), cap = 4 }
						end
						local function b7(b8, b9)
							local b_ = b8.name or b8.Name or ""
							local ca = _tn(b8.level or b8.Level) or 1
							local cb = bW(b_)
							local cc = a4[cb] or 1
							local ce = bS[b_]
							local cg = 0
							if ce then
								cg = ce.weight + ce.base * 250 + ce.perLevel * ca * 50
							end
							if b9 then
								return cg * 10 + cc * 100 + ca
							end
							return cc * 1000 + ca * 25 + cg
						end
						function b0(b8)
							local b9 = bZ()
							local b_ = bV()
							local ca = b9.storage or {}
							local cb = {}
							for _, cc in _ip(b9.active or {}) do
								cb[cc.id] = cc
							end
							local cc = {
								Body = aO("PerkPickBody", "None"),
								Offense = aO("PerkPickOffense", "None"),
								Defense = aO("PerkPickDefense", "None"),
								Support = aO("PerkPickSupport", "None"),
							}
							local ce = {}
							for _, cg in _ip(ca) do
								local m = b_[cg.name]
								local ch = cg.type or (m and m.type) or (bS[cg.name] and bS[cg.name].category) or "Body"
								local ci = cc[ch]
								local cj = (type(ci) == "string" and ci ~= "None" and ci == cg.name)
								local sc = b7(cg, b8) + (cj and 1000000 or 0)
								if not ce[ch] or sc > ce[ch].score then
									ce[ch] = { entry = cg, category = ch, score = sc, alreadyActive = cb[cg.id] ~= nil }
								end
							end
							return ce, b9
						end
						function b1(b8)
							if type(b8) ~= "table" or not b8.id then
								return _F
							end
							if a0 and type(a0.call) == "function" then
								local b9, b_ = _pc(
									a0.call,
									[[return function(h, a)
					local M = h.Modules
					for _, name in ipairs({ "Equipment", "Info" }) do
						if type(M[name]) ~= "table" then
							M[name] = require(M[name])
						end
					end
					return M.Info.Change(h, nil, nil, { Category = "Perks", Item_Info = { ID = a.id, Tag = a.name, Type = a.type } }) == true
				end]],
									{ id = b8.id, name = b8.name, type = b8.type },
									5
								)
								if b9 and b_ == _T then
									return _T
								end
							end
							local b9 = be("S_Equipment", "Equip", "Perk", b8.id)
							if not b9 then
								b9 = be("Equipment", "Equip", "Perk", b8.id)
							end
							return b9
						end
						function b2(b8)
							if not bi() and not bk() then
								return 0
							end
							local b9, b_ = b0(b8)
							local ca = 0
							for _, cb in _ip(b6) do
								local cc = b9[cb]
								if cc and not cc.alreadyActive then
									if b1(cc.entry) then
										ca += 1
										_tkw(0.15)
									end
								end
							end
							if
								aE
								and aE.Options
								and aE.Options.PerksOnLabel
								and type(aE.Options.PerksOnLabel.SetText) == "function"
							then
								local cb = #(b_.active or {})
								local cc = _tn(b_.cap) or 4
								local ce = #(b_.storage or {})
								_pc(
									aE.Options.PerksOnLabel.SetText,
									aE.Options.PerksOnLabel,
									_sf("Perks on: %d / %d, %d in storage", cb, cc, ce)
								)
							end
							return ca
						end
						function b3()
							if not bi() then
								return _F, "not in lobby"
							end
							local b8 = bZ()
							local b9 = bV()
							local b_ = aO("PerkSlotDropdown", "Body")
							local ca = aO("SelectPerksDropdown", "Common")
							local cb = nil
							for _, cc in _ip(b8.active or {}) do
								local m = b9[cc.name]
								local ce = cc.type or (m and m.type) or "Body"
								if ce == b_ then
									cb = cc
									break
								end
							end
							if not cb then
								return _F, "No perk equipped in " .. _ts(b_) .. " slot."
							end
							local cc = {
								[aO("PerkPickBody", "None")] = _T,
								[aO("PerkPickOffense", "None")] = _T,
								[aO("PerkPickDefense", "None")] = _T,
								[aO("PerkPickSupport", "None")] = _T,
							}
							local ce = {}
							for _, cg in _ip(b8.active or {}) do
								ce[cg.id] = _T
							end
							local cg = {}
							if type(ca) == "table" then
								for k, v in _pr(ca) do
									if v then
										cg[k] = _T
									end
								end
							elseif type(ca) == "string" then
								local ch = a4[ca] or 1
								for _, ci in _ip(aM) do
									if (a4[ci] or 1) <= ch then
										cg[ci] = _T
									end
								end
							end
							local ch = {}
							local ci = 0
							for _, p in _ip(b8.storage or {}) do
								if p.id ~= cb.id and not ce[p.id] and not cc[p.name] then
									local cj = bW(p.name)
									if cg[cj] then
										ch[p.id] = 1
										ci += 1
										if ci >= 10 then
											break
										end
									end
								end
							end
							if ci == 0 then
								return _F, "No more food perks found."
							end
							local cj, ck = be("S_Equipment", "Enhance", cb.id, ch)
							if cj and (type(ck) == "table" or ck == _T) then
								a2.CachedSlotAt = 0
								a9("Enhanced: " .. _ts(cb.name) .. " with " .. _ts(ci) .. " perks")
								return _T, ci
							end
							return _F, "enhance rejected"
						end
						function b4()
							if not bi() then
								return 0
							end
							local b8 = bZ()
							local b9 = {}
							for _, b_ in _ip(b8.active or {}) do
								b9[b_.id] = _T
							end
							local b_ = {
								[aO("PerkPickBody", "None")] = _T,
								[aO("PerkPickOffense", "None")] = _T,
								[aO("PerkPickDefense", "None")] = _T,
								[aO("PerkPickSupport", "None")] = _T,
							}
							local ca = aO("DeleteRaritiesDropdown", nil)
							local cb = {}
							if type(ca) == "table" then
								for k, v in _pr(ca) do
									if v then
										cb[k] = _T
									end
								end
							else
								cb = { Common = _T, Rare = _T, Epic = _T }
							end
							local cc = 0
							for _, p in _ip(b8.storage or {}) do
								if not b9[p.id] and not b_[p.name] then
									local ce = bW(p.name)
									if cb[ce] then
										local cg = be("S_Equipment", "Delete", "Perk", p.id)
										if cg then
											cc += 1
											_tkw(0.1)
										end
										if cc >= 15 then
											break
										end
									end
								end
							end
							if cc > 0 then
								a2.CachedSlotAt = 0
								a9("[Auto Delete Perk] Deleted " .. _ts(cc) .. " perks")
							end
							return cc
						end
						function b5()
							if not aE or not aE.Options then
								return
							end
							local b8 = bV()
							local b9 = bZ()
							local b_ =
								{ Body = { "None" }, Offense = { "None" }, Defense = { "None" }, Support = { "None" } }
							local ca = { Body = {}, Offense = {}, Defense = {}, Support = {} }
							for _, p in _ip(b9.storage or {}) do
								local m = b8[p.name]
								local cb = p.type or (m and m.type) or (bS[p.name] and bS[p.name].category)
								if cb and b_[cb] and not ca[cb][p.name] then
									ca[cb][p.name] = _T
									_tin(b_[cb], p.name)
								end
							end
							for cb, m in _pr(b8) do
								local cc = m.type
								if cc and b_[cc] and not ca[cc][cb] then
									ca[cc][cb] = _T
									_tin(b_[cc], cb)
								end
							end
							for _, cb in _ip(b6) do
								local cc = aE.Options["PerkPick" .. cb]
								if cc and type(cc.SetValues) == "function" then
									_pc(cc.SetValues, cc, b_[cb])
								end
							end
						end
					end
					a1.STRIKE_PERK_STATS = bS
					a1.getPerkMetaMap = bV
					a1.getPerkRarity = bW
					a1.getPerkXP = bX
					a1.estimateStrike = bY
					a1.inspectLoadoutPerks = bZ
					a1.planBestPerks = b0
					a1.runEquipBestPerks = b2
					a1.runAutoEnhancePerk = b3
					a1.runAutoDeletePerks = b4
					a1.refreshPerkPickDropdowns = b5
					if aV then
						do
							local b6 = aV:AddGroupbox("Perk Filters & Enhance", "sparkles")
							if a6("AutoEquipPerkToggle") then
								b6:AddToggle("AutoEquipPerkToggle", {
									Text = "Equip Strike Perks",
									Description = "Equips strike perks for more hits per swing",
									Default = aH.AutoEquipPerkToggle == _T,
									Callback = function(v)
										aH.AutoEquipPerkToggle = v
									end,
								})
							end
							if a6("AutoEnhanceToggle") then
								b6:AddToggle("AutoEnhanceToggle", {
									Text = "Auto Enhance",
									Description = "Levels a perk by feeding it others",
									Default = aH.AutoEnhanceToggle == _T,
									Callback = function(v)
										aH.AutoEnhanceToggle = v
									end,
								})
							end
							if a6("PerkSlotDropdown") then
								b6:AddDropdown("PerkSlotDropdown", {
									Text = "Perk Slot",
									Description = "Perk to level",
									Values = { "Body", "Offense", "Defense", "Support" },
									Default = aH.PerkSlotDropdown or "Body",
									Callback = function(v)
										aH.PerkSlotDropdown = v or "Body"
									end,
								})
							end
							if a6("SelectPerksDropdown") then
								b6:AddDropdown("SelectPerksDropdown", {
									Text = "Perks to use (Food)",
									Description = "Perks used as food",
									Values = aM,
									Default = aH.SelectPerksDropdown or "Common",
									Callback = function(v)
										aH.SelectPerksDropdown = v or "Common"
									end,
								})
							end
							if a6("DeleteRaritiesDropdown") then
								b6:AddDropdown("DeleteRaritiesDropdown", {
									Text = "Rarities to delete",
									Description = "Perk rarities that get deleted (your picks are kept)",
									Values = aM,
									Multi = _T,
									Default = { Common = _T, Rare = _T, Epic = _T },
									Callback = function(v)
										aH.DeleteRaritiesDropdown = type(v) == "table" and v or {}
									end,
								})
							end
							for _, b7 in _ip({ "Body", "Offense", "Defense", "Support" }) do
								local b8 = "PerkPick" .. b7
								if a6(b8) then
									b6:AddDropdown(b8, {
										Text = b7 .. " perk",
										Description = "Your pick for the " .. b7 .. " slot, tried before the best one",
										Values = { "None" },
										Default = aH[b8] or "None",
										Callback = function(v)
											aH[b8] = v or "None"
										end,
									})
								end
							end
							if a6("PerksOnLabel") then
								b6:AddLabel("Perks on: -")
							end
							b6:AddButton({
								Text = "Equip Best Perks Now",
								Description = "Equips your best perks immediately",
								Callback = function()
									local n = b2(aO("AutoEquipPerkToggle", _F))
									a8("Perks", "Equipped " .. _ts(n) .. " perk(s)", 3)
								end,
							})
							b6:AddButton({
								Text = "Enhance Selected Perk",
								Description = "Feeds matching food perks into your selected slot",
								Callback = function()
									local ok, b7 = b3()
									a8("Enhance", ok and ("Enhanced with " .. _ts(b7) .. " perks") or _ts(b7), 3)
								end,
							})
						end
						do
							local b6 = aV:AddGroupbox("Skill Tree & Mastery", "git-branch")
							if a6("AutoSkillTree") then
								b6:AddToggle("AutoSkillTree", {
									Text = "Auto Skill Tree",
									Description = "Unlocks skills for you",
									Default = aH.AutoSkillTree == _T,
									Callback = function(v)
										aH.AutoSkillTree = v
									end,
								})
							end
							if a6("LeftPathDropdown") then
								b6:AddDropdown("LeftPathDropdown", {
									Text = "Left Path",
									Description = "Left path to take",
									Values = {
										"All",
										"Offense",
										"ODM_Damage",
										"Crit_Chance",
										"Crit_Damage",
										"Blades_Critical",
										"Spears_Damage",
										"Spears_Critical",
										"Blast_Radius",
									},
									Default = "All",
									Callback = function(v)
										aH.LeftPathDropdown = v or "All"
									end,
								})
							end
							if a6("MiddlePathDropdown") then
								b6:AddDropdown("MiddlePathDropdown", {
									Text = "Middle Path",
									Description = "Middle path to take",
									Values = {
										"All",
										"Mobility",
										"ODM_Speed",
										"ODM_Range",
										"ODM_Control",
										"ODM_Gas",
										"Blade_Durability",
										"TS_Speed",
										"TS_Range",
										"TS_Control",
									},
									Default = "All",
									Callback = function(v)
										aH.MiddlePathDropdown = v or "All"
									end,
								})
							end
							if a6("RightPathDropdown") then
								b6:AddDropdown("RightPathDropdown", {
									Text = "Right Path",
									Description = "Right path to take",
									Values = {
										"All",
										"Defense",
										"Support",
										"Defense_Health",
										"Defense_Damage_Reduction",
										"Support_Cooldown_Reduction",
										"First_Aid",
										"Enhanced_Metabolism",
									},
									Default = "All",
									Callback = function(v)
										aH.RightPathDropdown = v or "All"
									end,
								})
							end
							if a6("Priority1Dropdown") then
								b6:AddDropdown("Priority1Dropdown", {
									Text = "Priority 1",
									Description = "Path unlocked first",
									Values = { "Offense", "Mobility", "Defense", "Support" },
									Default = "Offense",
									Callback = function(v)
										aH.Priority1Dropdown = v or "Offense"
									end,
								})
							end
							if a6("Priority2Dropdown") then
								b6:AddDropdown("Priority2Dropdown", {
									Text = "Priority 2",
									Description = "Path unlocked second",
									Values = { "Offense", "Mobility", "Defense", "Support" },
									Default = "Mobility",
									Callback = function(v)
										aH.Priority2Dropdown = v or "Mobility"
									end,
								})
							end
							if a6("Priority3Dropdown") then
								b6:AddDropdown("Priority3Dropdown", {
									Text = "Priority 3",
									Description = "Path unlocked third",
									Values = { "Offense", "Mobility", "Defense", "Support" },
									Default = "Defense",
									Callback = function(v)
										aH.Priority3Dropdown = v or "Defense"
									end,
								})
							end
							if a6("GearUpgradeOrderDropdown") then
								b6:AddDropdown("GearUpgradeOrderDropdown", {
									Text = "Gear Upgrade Order",
									Description = "Stat priority when upgrading gear",
									Values = { "Balanced", "Damage First", "Mobility First", "Gas & Durability" },
									Default = "Balanced",
									Callback = function(v)
										aH.GearUpgradeOrderDropdown = v or "Balanced"
									end,
								})
							end
							if a6("GearKeepGoldSlider") then
								b6:AddSlider("GearKeepGoldSlider", {
									Text = "Keep Gold",
									Description = "Gold upgrades leave untouched",
									Default = 0,
									Min = 0,
									Max = 100000,
									Decimals = 0,
									Callback = function(v)
										aH.GearKeepGoldSlider = _tn(v) or 0
									end,
								})
							end
							if a6("AutoEquipMemoriesToggle") then
								b6:AddToggle("AutoEquipMemoriesToggle", {
									Text = "Auto Equip Memories",
									Description = "Equips your best Memory automatically",
									Default = _F,
									Callback = function(v)
										aH.AutoEquipMemoriesToggle = v
									end,
								})
							end
							if a6("MemoryPriorityDropdown") then
								b6:AddDropdown("MemoryPriorityDropdown", {
									Text = "Memory Priority",
									Values = { "Highest Rarity", "Damage", "Crit", "Utility" },
									Default = "Highest Rarity",
									Callback = function(v)
										aH.MemoryPriorityDropdown = v or "Highest Rarity"
									end,
								})
							end
							b6:AddButton({
								Text = "Upgrade Gear Now",
								Description = "Upgrades your lowest gear stats above gold reserve",
								Callback = function()
									local ok, b7 = bI(_F)
									a8("Gear", ok and ("Upgraded: " .. _tcc(b7, ", ")) or _ts(b7), 3)
								end,
							})
							b6:AddButton({
								Text = "Unlock Skills Now",
								Description = "Spends available skill points along your priority paths",
								Callback = function()
									local b7 = bO()
									a8("Skills", "Unlocked " .. _ts(b7) .. " skill node(s)", 3)
								end,
							})
						end
					end
					local b6 = { "Thunder Spear - Base", "Thunder Spear - Thruster", "Thunder Spear - Handle" }
					local b7 = {
						{
							Tag = "ThunderSpear_Towers",
							Map = "Shiganshina",
							Objective = "Skirmish",
							Amount = 3,
							Piece = "Thunder Spear - Base",
							PreReq = nil,
						},
						{
							Tag = "ThunderSpear_Supplies",
							Map = "Trost",
							Objective = "Supply",
							Amount = 3,
							Piece = "Thunder Spear - Thruster",
							PreReq = "ThunderSpear_Towers",
						},
						{
							Tag = "ThunderSpear_DefendSupplies",
							Map = "Outskirts",
							Objective = "Defend",
							Amount = 2,
							Piece = nil,
							PreReq = "ThunderSpear_Supplies",
						},
						{
							Tag = "ThunderSpear_Escort",
							Map = "Giant Forest",
							Objective = "Escort",
							Amount = 2,
							Piece = nil,
							PreReq = "ThunderSpear_DefendSupplies",
						},
						{
							Tag = "ThunderSpear_IceBurst",
							Map = "Utgard Castle",
							Objective = "Skirmish",
							Amount = 3,
							Piece = "Thunder Spear - Handle",
							PreReq = "ThunderSpear_Escort",
						},
					}
					local b8 = {
						P1 = { Boost = "Gold Boost", Gold = 0 },
						P2 = { Boost = "EXP Boost", Gold = 0 },
						P3 = { Boost = "EXP Boost", Gold = 0 },
						P4 = { Boost = "Gold Boost", Gold = 0 },
						P5 = { Boost = "Gold Boost", Gold = 600 },
					}
					local b9
					local b_
					local ca
					local cb
					local cc
					local ce
					local cg
					local ch
					local ci
					local cj
					local ck
					local cl
					local cm
					local cn
					do
						local function co(cp, cq)
							local cr = bw("Values")
							if type(cr) == "table" and type(cr.Level_XP) == "function" then
								local ok, v = _pc(cr.Level_XP, cp, cq)
								if ok and type(v) == "number" then
									return v
								end
							end
							local cs = 1 - (_tn(cq) or 0) * 0.0023
							local ct = 0
							for i = 1, _mx(_tn(cp) or 1, 1) do
								ct = _mf((ct + _mf((i + 9) / 10) * 100) * cs)
							end
							return ct
						end
						local function cp(cq, cr, cs)
							if type(cq) ~= "table" then
								return _F
							end
							local ct = _tn(cq.Level)
							local xp = _tn(cq.XP)
							if not ct or not xp then
								return _F
							end
							if ct < cs then
								return _F
							end
							local cu = 0
							for i = 1, ct do
								if i < ct then
									cu += co(i, cr)
								else
									cu += xp
								end
							end
							local cv = 0
							for i = 1, cs do
								cv += co(i, cr)
							end
							return cu >= cv
						end
						function b9()
							local cq = bz(_T)
							if cq and type(cq.Quests) == "table" and type(cq.Quests.Spears) == "table" then
								return cq.Quests.Spears
							end
							return nil
						end
						function b_(cq)
							local cr = b9()
							if type(cr) ~= "table" then
								return 0, _F, _F
							end
							for _, q in _pr(cr) do
								if type(q) == "table" and q.Tag == cq then
									return _tn(q.Current) or 0, q.Rewarded == _T, _T
								end
							end
							return 0, _F, _F
						end
						function ca()
							if a0 and type(a0.getThunderSpearPieceCount) == "function" then
								local ok, c = _pc(a0.getThunderSpearPieceCount)
								if ok and type(c) == "number" then
									return c
								end
							end
							local cq = bz(_T)
							local cr = cq and cq.Inventory
							if type(cr) ~= "table" then
								return 0
							end
							local cs = 0
							for _, ct in _ip(b6) do
								if type(cr.Items) == "table" and bC(cr.Items[ct]) >= 1 then
									cs += 1
								else
									for _, cu in _pr(cr) do
										if type(cu) == "table" and bC(cu[ct]) >= 1 then
											cs += 1
											break
										end
									end
								end
							end
							return cs
						end
						function cb()
							if ca() >= #b6 then
								return _T
							end
							local cq = 0
							for _, q in _ip(b7) do
								if q.Piece then
									local _, cr = b_(q.Tag)
									if cr then
										cq += 1
									end
								end
							end
							return cq >= #b6
						end
						function cc(cq)
							if not cq or not cq.PreReq then
								return _T
							end
							for _, q in _ip(b7) do
								if q.Tag == cq.PreReq then
									local cr, cs = b_(q.Tag)
									if cs then
										return _T
									end
									return cr >= (_tn(q.Amount) or 1)
								end
							end
							return _T
						end
						function ce()
							for _, q in _ip(b7) do
								local cq, cr, cs = b_(q.Tag)
								if not cr and cc(q) then
									return q, cq, cs
								end
							end
							return nil
						end
						function cg()
							if not ch() then
								return nil
							end
							local cq = (a0 and type(a0.getMissionMap) == "function" and a0.getMissionMap())
								or workspace:GetAttribute("Map")
							if not cq then
								return nil
							end
							for _, q in _ip(b7) do
								if q.Map == cq then
									local cr, cs = b_(q.Tag)
									if not cs and cr < q.Amount and cc(q) then
										return q, cr
									end
								end
							end
							return nil
						end
						function ch()
							if not aO("AutoThunderSpearToggle", _F) then
								return _F
							end
							if cb() then
								return _F
							end
							local cq = bE()
							local cr = _tn(aO("ThunderSpearPrestigeSlider", 1)) or 1
							return cq >= cr
						end
						function ci()
							local cq = 0
							for _, q in _ip(b7) do
								local cr, cs = b_(q.Tag)
								if not cs and cr >= (_tn(q.Amount) or 1) then
									local ct = be("S_Quests", "Claim", q.Tag)
									if not ct then
										ct = be("S_Quests", "Complete", q.Tag)
									end
									if ct then
										cq += 1
										a9("[ThunderSpear] Claimed: " .. _ts(q.Tag))
										_tkw(0.2)
									end
								end
							end
							if cq > 0 then
								a2.CachedSlotAt = 0
							end
							return cq
						end
						function cj()
							if not bi() then
								return _F, "not in lobby"
							end
							if not ch() then
								return _F, "inactive"
							end
							ci()
							local cq, cr = ce()
							if not cq then
								return _F, "complete"
							end
							a2.ThunderSpearActive = _T
							a2.ThunderSpearLastQuest = cq.Tag
							if not aO("AutoStartToggle", _F) then
								return _F, "turn on Auto Start"
							end
							local cs = aO("DifficultyDropdown", "Hard")
							local ct = be(
								"S_Missions",
								"Create",
								{ Difficulty = cs, Type = "Missions", Name = cq.Map, Objective = cq.Objective }
							)
							if ct then
								_tkw(0.6)
								be("S_Missions", "Start")
								a9(
									_sf(
										"[ThunderSpear] Start mission %s (%d/%d @%s)",
										cq.Tag,
										cr or 0,
										cq.Amount,
										cq.Map
									)
								)
								return _T, cq.Tag
							end
							a2.ThunderSpearFailCount += 1
							return _F, "mission create failed"
						end
						local function cq()
							if not aE or not aE.Options or not aE.Options.ThunderSpearStatusLabel then
								return
							end
							local cr = aE.Options.ThunderSpearStatusLabel
							if type(cr.SetText) ~= "function" then
								return
							end
							local cs = ca()
							if cb() then
								_pc(cr.SetText, cr, "Thunder Spear: complete (3/3)")
								return
							end
							local ct = bE()
							local cu = _tn(aO("ThunderSpearPrestigeSlider", 1)) or 1
							if ct < cu then
								_pc(cr.SetText, cr, "Thunder Spear: waiting for P" .. _ts(cu))
								return
							end
							local cv, cw = ce()
							if cv then
								_pc(
									cr.SetText,
									cr,
									_sf(
										"Thunder Spear: %s %d/%d @%s",
										_ts(cv.Tag),
										_tn(cw) or 0,
										_tn(cv.Amount) or 1,
										_ts(cv.Map)
									)
								)
							else
								_pc(cr.SetText, cr, _sf("Thunder Spear: %d/%d pieces", cs, #b6))
							end
						end
						function ck()
							local cr = bz(_T)
							local cs = (cr and cr.Progression) or {}
							local ct = bE()
							local cu = bF()
							local cv = 10
							local cw = _tn(aO("PrestigeTargetSlider", 4)) or 4
							local cz = 100 + ct * 25
							local cA = bw("Values")
							if type(cA) == "table" and _tn(cA.Maximum_Prestige) then
								cv = _tn(cA.Maximum_Prestige)
							end
							if type(cA) == "table" and type(cA.Level_Caps) == "table" and _tn(cA.Level_Caps[ct]) then
								cz = _tn(cA.Level_Caps[ct])
							end
							local cB = cp(cs, ct, cz) or cu >= cz
							local cC = (cw > 0 and ct >= cw) or ct >= cv
							return {
								prestige = ct,
								level = cu,
								levelCap = cz,
								xpFull = cB,
								maxPrestige = cv,
								targetPrestige = cw,
								reachedTarget = cC,
								ready = (not cC) and cB and (cu >= cz),
							}
						end
						local function cr(cs)
							local ct = "P" .. _ts(_mc(cs, 1, 5))
							local cu = b8[ct] or { Boost = "Gold Boost", Gold = 0 }
							local cv = aO(ct .. "BoostDropdown", cu.Boost)
							local cw = _tn(aO(ct .. "GoldSlider", cu.Gold)) or cu.Gold
							return cv, cw * 1000000
						end
						function cl(cs)
							if not bi() then
								return _F, "not in lobby"
							end
							if os.clock() < a2.PrestigeBackoffUntil then
								return _F, "backoff"
							end
							local st = ck()
							if not cs then
								if st.reachedTarget then
									return _F, "target reached"
								end
								if not st.ready then
									return _F, "not level capped"
								end
								if
									aO("AutoThunderSpearToggle", _F)
									and not cb()
									and st.prestige >= (_tn(aO("ThunderSpearPrestigeSlider", 1)) or 1)
								then
									return _F, "doing thunder spear first"
								end
							end
							local ct = st.prestige + 1
							local cu, cv = cr(ct)
							if not cs and cv > 0 then
								local cw = bA()
								if cw < cv then
									return _F, _sf("need gold (%s / %s)", bc(cw), bc(cv))
								end
							end
							local cw, cz = be("S_Equipment", "Talents")
							if cw and type(cz) == "table" and type(cz.Next_Talents) == "table" then
								a2.NextTalents = cz.Next_Talents
							end
							local cA = {}
							if type(a2.NextTalents) == "table" then
								for k, v in _pr(a2.NextTalents) do
									cA[k] = v
								end
							end
							local cB = { cu or "Gold Boost" }
							local cC, cD = be("S_Equipment", "Prestige", { Boosts = cB, Talents = cA })
							if cC and cD ~= _F then
								a2.PrestigeFailCount = 0
								a2.PrestigeWaiting = _F
								a2.PrestigeReleasedAt = os.clock()
								a2.CachedSlotAt = 0
								a8("Prestige", "Prestiged to P" .. _ts(ct) .. " (" .. _ts(cB[1]) .. ")", 5)
								return _T, ct
							end
							a2.PrestigeFailCount += 1
							if a2.PrestigeFailCount >= 3 then
								a2.PrestigeBackoffUntil = os.clock() + 30
								a9("Prestige Failed x3 - backing off 30s")
							else
								a2.PrestigeBackoffUntil = os.clock() + 5
							end
							return _F, "Prestige Failed (" .. _ts(a2.PrestigeFailCount) .. ")"
						end
						function cm()
							if not aO("AutoSelectSlot", _F) then
								return _F
							end
							if not bh() then
								return _F
							end
							local cs = _tn(aO("SlotDelaySlider", a2.SlotDelay)) or a2.SlotDelay
							if (os.clock() - a2.LastSlotTryAt) < _mx(cs, 0.8) then
								return _F
							end
							a2.LastSlotTryAt = os.clock()
							local ct = aO("SelectSlotDropdown", "A")
							local cu = be("S_Slots", "Select", ct)
							if not cu then
								cu = be("Functions", "SelectSlot", ct)
							end
							if not cu then
								cu = be("S_Equipment", "Slot", ct)
							end
							return cu
						end
						function cn()
							cq()
							local cs = aO("AutoPrestigeToggle", _F)
							local ct = aO("AutoAscendToggle", _F)
							if not cs and not ct then
								return
							end
							if not bi() then
								return
							end
							if ct then
								bP()
								bO()
							end
							cl(_F)
						end
					end
					a1.THUNDER_SPEAR_PIECES = b6
					a1.THUNDER_SPEAR_QUESTS = b7
					a1.getSpearsQuests = b9
					a1.getSpearQuestProgress = b_
					a1.getThunderSpearPieceCount = ca
					a1.isThunderSpearComplete = cb
					a1.getNextThunderSpearQuest = ce
					a1.getThunderSpearQuestForCurrentMap = cg
					a1.isThunderSpearActive = ch
					a1.claimReadyThunderSpearQuests = ci
					a1.tryForceThunderSpearQuest = cj
					a1.getPrestigeStatus = ck
					a1.executePrestige = cl
					a1.runAutoSelectSlot = cm
					if aW then
						do
							local co = aW:AddGroupbox("Slot & Stat Allocator", "user")
							if a6("SlotDelaySlider") then
								co:AddSlider("SlotDelaySlider", {
									Text = "Slot delay",
									Description = "Seconds before it picks your slot",
									Default = 1.5,
									Min = 0.5,
									Max = 10,
									Decimals = 1,
									Suffix = "s",
									Callback = function(v)
										a2.SlotDelay = _tn(v) or 1.5
										aH.SlotDelaySlider = a2.SlotDelay
									end,
								})
							end
							if a6("AutoAllocateStatsToggle") then
								co:AddToggle("AutoAllocateStatsToggle", {
									Text = "Auto Allocate Stats",
									Description = "Spends unallocated stat points automatically",
									Default = _F,
									Callback = function(v)
										aH.AutoAllocateStatsToggle = v
									end,
								})
							end
							if a6("StatPriorityDropdown") then
								co:AddDropdown("StatPriorityDropdown", {
									Text = "Stat Priority",
									Values = { "Power", "Defense", "Agility", "Control" },
									Default = "Power",
									Callback = function(v)
										aH.StatPriorityDropdown = v or "Power"
									end,
								})
							end
						end
						do
							local co = aW:AddGroupbox("Prestige & Auto-Ascend (P1-P5)", "crown")
							if a6("AutoAscendToggle") then
								co:AddToggle("AutoAscendToggle", {
									Text = "Auto Ascend",
									Description = "Allocates stats, unlocks skills, and prestiges automatically",
									Default = _F,
									Callback = function(v)
										aH.AutoAscendToggle = v
									end,
								})
							end
							local cp = { "Gold Boost", "EXP Boost", "Luck Boost", "Damage Boost", "Cooldown Boost" }
							for cq = 1, 5 do
								local cr = "P" .. _ts(cq)
								local cs = b8[cr]
								local ct = cr .. "BoostDropdown"
								local cu = cr .. "GoldSlider"
								if a6(ct) then
									co:AddDropdown(ct, {
										Text = "P" .. _ts(cq) .. " Boost",
										Description = "Boost you pick at prestige " .. _ts(cq),
										Values = cp,
										Default = cs.Boost,
										Callback = function(v)
											aH[ct] = v or cs.Boost
										end,
									})
								end
								if a6(cu) then
									co:AddSlider(cu, {
										Text = "P" .. _ts(cq) .. " Min Gold (M)",
										Description = "Gold you need before prestige " .. _ts(cq),
										Default = cs.Gold,
										Min = 0,
										Max = 1000,
										Decimals = 0,
										Suffix = "M",
										Callback = function(v)
											aH[cu] = _tn(v) or cs.Gold
										end,
									})
								end
							end
							if a6("ThunderSpearStatusLabel") then
								co:AddLabel("Thunder Spear: Idle")
							end
							co:AddButton({
								Text = "Prestige Now",
								Description = "Attempts prestige with your configured boost & talents",
								Callback = function()
									local ok, cq = cl(_F)
									a8("Prestige", ok and ("Prestiged to P" .. _ts(cq)) or _ts(cq), 4)
								end,
							})
							co:AddButton({
								Text = "Claim Thunder Spear Quests",
								Description = "Claims any completed Thunder Spear quest stages",
								Callback = function()
									local n = ci()
									a8("Thunder Spear", "Claimed " .. _ts(n) .. " stage(s)", 3)
								end,
							})
						end
					end
					local co = {
						Mythical = { Fritz = _T, Helos = _T, Ackerman = _T, Yeager = _T, Reiss = _T, Tybur = _T },
						Legendary = { Arlert = _T, Braun = _T, Leonhart = _T, Zoe = _T, Smith = _T, Galliard = _T },
						Epic = { Kirstein = _T, Springer = _T, Azumabito = _T, Grice = _T, Finger = _T, Hoover = _T },
						Rare = { Bodt = _T, Ral = _T, Lenz = _T, Blouse = _T, Zackly = _T, Pixis = _T },
						Common = { Hannes = _T, Nile = _T, Kitz = _T, Moses = _T, Daz = _T, Franz = _T },
					}
					local cp = { common = 5, rare = 4, epic = 3, legendary = 2, mythical = 1, mythic = 1, divine = 1 }
					local cq
					local cr
					local cs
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
					do
						function cq(cG)
							if type(cG) ~= "string" or cG == "" then
								return "?"
							end
							local cH = _slw(cG)
							local cI = bw("Families")
							if type(cI) == "table" then
								for cJ, cK in _pr(cI) do
									if type(cK) == "table" then
										for cL in _pr(cK) do
											if _slw(_ts(cL)) == cH then
												return _ts(cJ)
											end
										end
									end
								end
							end
							for cJ, cK in _pr(co) do
								for cL in _pr(cK) do
									if _slw(cL) == cH then
										return cJ
									end
								end
							end
							return "?"
						end
						function cr(cG)
							local cH = nil
							for _, r in _ip(cG or {}) do
								local rk = cp[_slw(_ts(r))]
								if rk and (not cH or rk < cH) then
									cH = rk
								end
							end
							return cH
						end
						function cs(cG, cH)
							local cI = cH
							if type(cI) ~= "table" then
								local _, cJ = bx(_F)
								cI = type(cJ) == "table" and cJ.Spins or nil
							end
							local cJ = type(cI) == "table" and cI[cG]
							if type(cJ) ~= "table" then
								return nil
							end
							return (_tn(cJ.Amount) or 0) + (_tn(cJ.Free) or 0)
						end
						function ct()
							local _, cG = bx(_T)
							local cH = by()
							local cI = (type(cG) == "table" and type(cG.Slots) == "table") and (cG.Slots[cH] or cG.Slots.A)
								or bz(_T)
							local cJ = cI and cI.Avatar and cI.Avatar.Family
							if cJ and cJ ~= "" then
								local cK = cq(cJ)
								a2.SpinClanName = _ts(cJ)
								a2.SpinClanRarity = _ts(cK)
								return _ts(cJ), _ts(cK)
							end
							return nil, "?"
						end
						function cu()
							local cG, cH = ct()
							local cI = cG and (cG .. " (" .. cH .. ")") or "-"
							local cJ = aO("AutoRollToggle", _F) and "ON" or "OFF"
							if
								aE
								and aE.Options
								and aE.Options.SpinClanStatusLabel
								and type(aE.Options.SpinClanStatusLabel.SetText) == "function"
							then
								_pc(
									aE.Options.SpinClanStatusLabel.SetText,
									aE.Options.SpinClanStatusLabel,
									_sf("Spin: %s | Clan: %s", cJ, cI)
								)
							end
						end
						function cv(cG)
							aH.AutoRollToggle = _F
							a2.AutoRollRunning = _F
							if
								aE
								and aE.Options
								and aE.Options.AutoRollToggle
								and type(aE.Options.AutoRollToggle.SetValue) == "function"
							then
								_pc(aE.Options.AutoRollToggle.SetValue, aE.Options.AutoRollToggle, _F)
							end
							if
								aE
								and aE.Toggles
								and aE.Toggles.AutoRollToggle
								and type(aE.Toggles.AutoRollToggle.SetValue) == "function"
							then
								_pc(aE.Toggles.AutoRollToggle.SetValue, aE.Toggles.AutoRollToggle, _F)
							end
							if cG then
								a8("Family", _ts(cG), 5)
							end
							cu()
						end
						local function cG(cH, cI)
							if not cH or cH == "" then
								return _F
							end
							local cJ = _slw(cH)
							local cK = ba(aO("SelectFamily", "Fritz, Helos"))
							for _, cL in _ip(cK) do
								if cL == cJ then
									return _T
								end
							end
							local cL = aO("SelectFamilyRarity", {})
							if type(cL) == "table" then
								for cM, on in _pr(cL) do
									if on and _slw(_ts(cM)) == _slw(_ts(cI)) then
										return _T
									end
								end
							end
							return _F
						end
						local function cH(cI, cJ)
							if not aO("DepositMythicsToggle", _F) then
								return _F
							end
							local rk = cp[_slw(_ts(cJ))]
							if rk ~= 1 then
								return _F
							end
							local cK, cL = be("S_Clan", "Deposit")
							if not cK or cL == _F then
								cK, cL = be("S_Clan", "Store")
							end
							if cK and cL ~= _F then
								a8("Family", "Stored " .. _ts(cI) .. " (" .. _ts(cJ) .. "), rolling on", 5)
								return _T
							end
							return _F
						end
						function cw()
							if not bh() then
								return _F, "Rolling starts when you're in the main menu"
							end
							local cI = aO("FamilySpinType", "Normal")
							local _, cJ = bx(_T)
							local cK = cs(cI, type(cJ) == "table" and cJ.Spins or nil)
							if cK ~= nil and cK <= 0 then
								return _F, "no spins left"
							end
							local cL, cM = be("S_Clan", "Roll", cI)
							if not cL or cM == _F then
								return _F, "the game refused the roll"
							end
							a2.CachedDataAt = 0
							a2.CachedSlotAt = 0
							local cN, cO = ct()
							cu()
							a9("[SpinClan] roll: " .. _ts(cN) .. " (" .. _ts(cO) .. ")")
							return _T, cN, cO
						end
						function cz()
							if not aO("AutoRollToggle", _F) then
								a2.AutoRollRunning = _F
								return
							end
							if not bh() then
								return
							end
							local cd = _tn(aO("RollCooldownSlider", a2.RollCooldown)) or a2.RollCooldown
							if (os.clock() - a2.LastRollAt) < _mx(cd, 0.35) then
								return
							end
							a2.LastRollAt = os.clock()
							a2.AutoRollRunning = _T
							local cI, cJ = ct()
							if cI and cG(cI, cJ) then
								if aO("ToggleMythicalFamilyWebhook", _F) and type(aD.sendWebhook) == "function" then
									aD.sendWebhook(
										"Katalyst • Family Roll",
										"Rolled target family: **" .. cI .. "** (" .. cJ .. ")"
									)
								end
								cv("Rolled " .. cI .. " (" .. cJ .. ")")
								return
							end
							if cI then
								cH(cI, cJ)
							end
							local ok, cK, cL = cw()
							if not ok then
								if cK == "no spins left" then
									cv("Out of spins - stopped on " .. _ts(cI or "-"))
								end
								return
							end
							if cK and cG(cK, cL) then
								if aO("ToggleMythicalFamilyWebhook", _F) and type(aD.sendWebhook) == "function" then
									aD.sendWebhook(
										"Katalyst • Family Roll",
										"Rolled target family: **" .. cK .. "** (" .. _ts(cL) .. ")"
									)
								end
								cv("Rolled " .. cK .. " (" .. _ts(cL) .. ")")
							end
						end
						function cA()
							if not aO("ConvertSpinsToggle", _F) then
								return _F
							end
							if not bh() then
								return _F
							end
							local _, cI = bx(_F)
							local cJ = cs("Normal", type(cI) == "table" and cI.Spins or nil)
							if cJ and cJ < 35 then
								return _F
							end
							local cK, cL = be("S_Clan", "Convert")
							if not cK or cL == _F then
								cK, cL = be("S_Market", "Convert", "Spins")
							end
							if cK and cL ~= _F then
								a2.CachedDataAt = 0
								a9("[SpinClan] Converted 35 Normal -> 1 Lucky spin")
								return _T
							end
							return _F
						end
						function cB()
							if not aO("AutoBuySpinsToggle", _F) then
								return 0
							end
							if not bi() and not bh() then
								return 0
							end
							local cI = bw("Shop")
							local cJ = {}
							if type(cI) == "table" and type(cI.Spins) == "table" then
								for cK, cL in _ip(cI.Spins) do
									if
										type(cL) == "table"
										and cL.Currency == "Gems"
										and _tn(cL.Amount)
										and _tn(cL.Cost)
									then
										_tin(cJ, { index = cK, amount = _tn(cL.Amount), cost = _tn(cL.Cost) })
									end
								end
							end
							if #cJ == 0 then
								cJ = { { index = 1, amount = _tn(aO("BuySpinsSlider", 1)) or 1, cost = 50 } }
							end
							table.sort(cJ, function(a, b)
								return (a.cost / _mx(a.amount, 1)) < (b.cost / _mx(b.amount, 1))
							end)
							local cK = _tn(aO("KeepGemsSlider", 5000)) or 5000
							local cL = _tn(aO("BuySpinsSlider", 1)) or 1
							local cM = bB()
							local cN = 0
							for _, cO in _ip(cJ) do
								if cM - cO.cost >= cK then
									local cP = _mx(1, _mn(cL, _mf((cM - cK) / _mx(cO.cost, 1))))
									local cQ, cR = be("S_Market", "Buy", "Spins", cO.index, cP)
									if cQ and cR ~= _F then
										cN += cP
										a2.CachedSlotAt = 0
										break
									end
								end
							end
							return cN
						end
						function cC(cI)
							if not aU then
								return 0
							end
							local cJ = aU:FindFirstChild("Boosts")
							if not cJ then
								return 0
							end
							local cK = cJ:FindFirstChild(cI) or cJ:FindFirstChild(cI .. "_Boost")
							if cK and (cK:IsA("IntValue") or cK:IsA("NumberValue")) then
								return _mx(0, _tn(cK.Value) or 0)
							end
							return 0
						end
						function cD(cI, cJ)
							local cK = cI or bz(_T)
							local cL = cK and cK.Inventory
							if type(cL) ~= "table" then
								return nil
							end
							local cM, cN = nil, nil
							for _, cO in _pr(cL) do
								if type(cO) == "table" then
									for cP, cQ in _pr(cO) do
										if type(cP) == "string" and bC(cQ) > 0 then
											local cR, cS = cP:match("^2x (.+) Boost %[(.-)%]$")
											if cR and _slw(cR) == _slw(cJ) then
												local cT, cU = cS:match("^(%d+)([mh])$")
												local cV = (_tn(cT) or 1) * (cU == "h" and 3600 or 60)
												if not cN or cV < cN then
													cN = cV
													cM = cP
												end
											end
										end
									end
								end
							end
							return cM
						end
						function cE(cI)
							if type(cI) ~= "table" or #cI == 0 then
								return nil
							end
							local cJ = bz(_T)
							local cK = aO("BoostCurrencyDropdown", "Gold")
							for _, cL in _ip(cI) do
								if type(cL) == "table" and cL.currency == cK then
									local cM = (cJ and cJ.Currency and _tn(cJ.Currency[cL.currency])) or 0
									if cM >= (_tn(cL.cost) or 0) then
										return cL
									end
								end
							end
							for _, cL in _ip(cI) do
								if type(cL) == "table" then
									local cM = (cJ and cJ.Currency and _tn(cJ.Currency[cL.currency])) or 0
									if cM >= (_tn(cL.cost) or 0) then
										return cL
									end
								end
							end
							return cI[1]
						end
						function cF()
							if not aO("AutoBoostToggle", _F) then
								return 0
							end
							if not bi() then
								return 0
							end
							local cI = aO("AllBoostTypesToggle", _F)
							local cJ = aO("BoostTypeDropdown", { Gold = _T, EXP = _T, Lucky = _T })
							local cK = _tn(aO("BoostRefreshBufferSlider", a2.BoostRefreshBuffer))
								or a2.BoostRefreshBuffer
							local cL = _tn(aO("BoostExpUntilPrestigeSlider", a2.BoostExpUntilPrestige))
								or a2.BoostExpUntilPrestige
							local cM = bE()
							local cN = bz(_T)
							local cO = aO("BoostCurrencyDropdown", "Gold")
							local cP = { "Gold", "EXP", "Lucky" }
							local cQ = 0
							for _, cR in _ip(cP) do
								local cS = cI or (type(cJ) == "table" and cJ[cR] == _T)
								if cR == "EXP" and not cI and cM >= cL and cL > 0 then
									cS = _F
								end
								if cS then
									local cT = (cR == "Lucky") and "Luck" or cR
									local cU = cC(cT)
									if cU <= cK then
										local cV = cD(cN, cR)
										if cV then
											local cW = be("S_Inventory", "Use", cV, 1)
											if not cW then
												cW = be("S_Equipment", "Boost", cV)
											end
											if cW then
												cQ += 1
												a9("[Boost] Used owned " .. _ts(cV))
											end
										else
											local cW = be("S_Market", "Buy", "Boosts", cT .. " Boost", cO)
											if cW then
												cQ += 1
												a9("[Boost] Bought " .. _ts(cT) .. " Boost with " .. _ts(cO))
											end
										end
										_tkw(0.2)
									end
								end
							end
							return cQ
						end
					end
					a1.FAMILY_CATALOG = co
					a1.FAMILY_RANK = cp
					a1.getFamilyRarity = cq
					a1.minFamilyRank = cr
					a1.spinsLeft = cs
					a1.readCurrentFamily = ct
					a1.runFamilyRollOnce = cw
					a1.runConvertSpinsTick = cA
					a1.runBuySpinsTick = cB
					a1.readBoostSeconds = cC
					a1.findOwnedBoostItem = cD
					a1.pickBoostOffer = cE
					a1.runMaintainBoosts = cF
					if aW then
						do
							local cG = aW:AddGroupbox("Family Roll & Boost Shop", "dices")
							if a6("SelectFamilyRarity") then
								cG:AddDropdown("SelectFamilyRarity", {
									Text = "Target Rarities",
									Description = "Rarities to stop on",
									Values = { "Mythical", "Legendary", "Epic", "Rare", "Common" },
									Multi = _T,
									Default = { Mythical = _T },
									Callback = function(v)
										aH.SelectFamilyRarity = type(v) == "table" and v or {}
									end,
								})
							end
							if a6("RollCooldownSlider") then
								cG:AddSlider("RollCooldownSlider", {
									Text = "Roll cooldown",
									Description = "Seconds between rolls",
									Default = 1.25,
									Min = 0.35,
									Max = 5,
									Decimals = 2,
									Suffix = "s",
									Callback = function(v)
										a2.RollCooldown = _tn(v) or 1.25
										aH.RollCooldownSlider = a2.RollCooldown
									end,
								})
							end
							if a6("SpinClanStatusLabel") then
								cG:AddLabel("Spin: OFF | Clan: -")
							end
							if a6("AllBoostTypesToggle") then
								cG:AddToggle("AllBoostTypesToggle", {
									Text = "All Boost Types",
									Description = "Keeps every boost running",
									Default = _F,
									Callback = function(v)
										aH.AllBoostTypesToggle = v
									end,
								})
							end
							if a6("BoostCurrencyDropdown") then
								cG:AddDropdown("BoostCurrencyDropdown", {
									Text = "Boost Currency",
									Description = "What boosts are paid with",
									Values = { "Gold", "Gems" },
									Default = "Gold",
									Callback = function(v)
										aH.BoostCurrencyDropdown = v or "Gold"
									end,
								})
							end
							if a6("BoostExpUntilPrestigeSlider") then
								cG:AddSlider("BoostExpUntilPrestigeSlider", {
									Text = "EXP Boost Until Prestige",
									Default = 3,
									Min = 0,
									Max = 10,
									Decimals = 0,
									Callback = function(v)
										a2.BoostExpUntilPrestige = _tn(v) or 3
										aH.BoostExpUntilPrestigeSlider = a2.BoostExpUntilPrestige
									end,
								})
							end
							if a6("BoostRefreshBufferSlider") then
								cG:AddSlider("BoostRefreshBufferSlider", {
									Text = "Boost Refresh Buffer",
									Default = 90,
									Min = 10,
									Max = 300,
									Decimals = 0,
									Suffix = "s",
									Callback = function(v)
										a2.BoostRefreshBuffer = _tn(v) or 90
										aH.BoostRefreshBufferSlider = a2.BoostRefreshBuffer
									end,
								})
							end
							cG:AddButton({
								Text = "Roll Family Once",
								Description = "Performs one family spin in the main menu",
								Callback = function()
									local ok, cH, cI = cw()
									a8("Family", ok and ("Rolled " .. _ts(cH) .. " (" .. _ts(cI) .. ")") or _ts(cH), 4)
								end,
							})
							cG:AddButton({
								Text = "Maintain Boosts Now",
								Description = "Uses owned boosts or buys active boost types",
								Callback = function()
									local n = cF()
									a8("Boosts", "Activated " .. _ts(n) .. " boost(s)", 3)
								end,
							})
						end
					end
					do
						local cG = { "Main", "Daily", "Weekly", "Side" }
						local cH = {
							["Attack Serum"] = _T,
							["Armored Serum"] = _T,
							["Female Serum"] = _T,
							["Colossal Serum"] = _T,
							["Jaw Serum"] = _T,
							["Cart Serum"] = _T,
							["Beast Serum"] = _T,
							["War Hammer Serum"] = _T,
							["Warhammer Serum"] = _T,
							["Titan Serum"] = _T,
							["Pure Serum"] = _T,
							["Shifter Serum"] = _T,
						}
						local cI = {
							["Thunder Spear - Base"] = _T,
							["Thunder Spear - Thruster"] = _T,
							["Thunder Spear - Handle"] = _T,
							["Thunder Spear Base"] = _T,
							["Thunder Spear Thruster"] = _T,
							["Thunder Spear Handle"] = _T,
						}
						local cJ = {
							["Attack Serum"] = "Mythic",
							["Armored Serum"] = "Mythic",
							["Female Serum"] = "Mythic",
							["Colossal Serum"] = "Divine",
							["Titan Serum"] = "Mythic",
							["Pure Serum"] = "Legendary",
							["Thunder Spear - Base"] = "Mythic",
							["Thunder Spear - Thruster"] = "Mythic",
							["Thunder Spear - Handle"] = "Mythic",
							["Skill Crate"] = "Legendary",
							["Mythic Perk"] = "Mythic",
							["Perk Crate"] = "Epic",
							["Prestige Scroll"] = "Mythic",
							["Memory Crystal"] = "Legendary",
							["Titan Fang"] = "Rare",
							["Titan Bone"] = "Common",
							["Titan Flesh"] = "Common",
							["Steel Scrap"] = "Common",
							["Gas Canister"] = "Common",
							["Blade Shard"] = "Rare",
							["Scout Emblem"] = "Epic",
							["Royal Crest"] = "Legendary",
							["Scarf"] = "Mythic",
							["Yeager Scarf"] = "Mythic",
							["Ackerman Scarf"] = "Divine",
						}
						local cK
						local cL
						local cM
						local cN
						local cO
						local cP
						local cQ
						local cR
						local cS
						local cT
						local cU
						local cV
						local cW
						local cX
						local cY
						local cZ
						local c0
						local c1
						local c2
						local c3
						local c4
						local c5
						local c6
						local c7 = nil
						function cX(c8)
							if type(c8) ~= "string" or c8 == "" then
								return _F
							end
							if cH[c8] then
								return _T
							end
							local c9 = _slw(c8)
							for c_, _ in _pr(cH) do
								if _slw(c_) == c9 then
									return _T
								end
							end
							if _sfi(c9, "serum", 1, _T) then
								return _T
							end
							return _F
						end
						function cY(c8)
							if type(c8) ~= "string" or c8 == "" then
								return _F
							end
							if cI[c8] then
								return _T
							end
							local c9 = _slw(c8)
							for c_, _ in _pr(cI) do
								if _slw(c_) == c9 then
									return _T
								end
							end
							if _sfi(c9, "thunder spear", 1, _T) then
								return _T
							end
							return _F
						end
						function cZ()
							if type(c7) == "table" then
								return c7
							end
							local c8 = {}
							local c9 = bw("Items")
							if type(c9) == "table" then
								for c_, da in _pr(c9) do
									if type(da) == "table" then
										local db = da.Name or da.DisplayName or da.Id or _ts(c_)
										c8[_ts(c_)] = da
										c8[_ts(db)] = da
										c8[_slw(_ts(db))] = da
									elseif type(c_) == "string" then
										c8[c_] = { Name = c_, Rarity = _ts(da) }
										c8[_slw(c_)] = c8[c_]
									end
								end
							end
							local c_ = bw("Materials")
							if type(c_) == "table" then
								for da, db in _pr(c_) do
									if type(db) == "table" and not c8[_ts(da)] then
										local dc = db.Name or db.DisplayName or _ts(da)
										c8[_ts(da)] = db
										c8[_ts(dc)] = db
										c8[_slw(_ts(dc))] = db
									end
								end
							end
							c7 = c8
							return c8
						end
						function c0(c8, c9)
							if type(c9) == "table" and type(c9.Rarity) == "string" and c9.Rarity ~= "" then
								return c9.Rarity
							end
							local c_ = _ts(c8 or "")
							if c_ == "" then
								return "Common"
							end
							local da = cZ()
							local db = da[c_] or da[_slw(c_)]
							if type(db) == "table" and type(db.Rarity) == "string" and db.Rarity ~= "" then
								return db.Rarity
							end
							if cJ[c_] then
								return cJ[c_]
							end
							local dc = _slw(c_)
							if cX(c_) or cY(c_) or _sfi(dc, "mythic", 1, _T) then
								return "Mythic"
							elseif _sfi(dc, "divine", 1, _T) or _sfi(dc, "ackerman", 1, _T) then
								return "Divine"
							elseif _sfi(dc, "legend", 1, _T) or _sfi(dc, "crate", 1, _T) then
								return "Legendary"
							elseif _sfi(dc, "epic", 1, _T) or _sfi(dc, "crest", 1, _T) then
								return "Epic"
							elseif _sfi(dc, "rare", 1, _T) or _sfi(dc, "fang", 1, _T) then
								return "Rare"
							end
							return "Common"
						end
						function c1(c8, c9)
							if type(c9) == "table" then
								local c_ = _tn(c9.Sell_Price or c9.SellPrice or c9.SellValue or c9.Price or c9.Value)
								if c_ and c_ >= 0 then
									return c_
								end
							end
							local c_ = _ts(c8 or "")
							local da = cZ()
							local db = da[c_] or da[_slw(c_)]
							if type(db) == "table" then
								local p = _tn(db.Sell_Price or db.SellPrice or db.SellValue or db.Price or db.Value)
								if p and p >= 0 then
									return p
								end
							end
							local dc = c0(c8, c9)
							local de =
								{ Common = 25, Rare = 100, Epic = 350, Legendary = 1200, Mythic = 5000, Divine = 15000 }
							return de[dc] or 25
						end
						local function c8(c9)
							if type(c9) ~= "table" then
								return {}
							end
							local c_ = {}
							for da, db in _pr(c9) do
								if type(db) == "table" then
									local dc = _ts(db.Name or db.Title or db.Id or da)
									local de = _tn(db.Progress or db.Current or db.Amount or db.Count or 0) or 0
									local df = _tn(db.Target or db.Goal or db.Required or db.Max or 1) or 1
									local dg = (db.Claimed == _T or db.Redeemed == _T or db.Collected == _T)
									local dh = (db.Completed == _T or db.Done == _T or db.Finished == _T or de >= df)
									_tin(
										c_,
										{
											id = db.Id or db.Key or da,
											name = dc,
											progress = de,
											goal = df,
											claimed = dg,
											done = dh,
											ready = dh and not dg,
											raw = db,
										}
									)
								end
							end
							return c_
						end
						function cK()
							local c9 = bz(_T)
							local c_ = type(c9) == "table" and (c9.Quests or c9.QuestData) or nil
							local da = bw("Quests")
							local db =
								{ total = 0, completed = 0, claimed = 0, ready = 0, byCategory = {}, readyItems = {} }
							for _, dc in _ip(cG) do
								db.byCategory[dc] = { total = 0, completed = 0, claimed = 0, ready = 0, entries = {} }
							end
							if type(c_) == "table" then
								for _, dc in _ip(cG) do
									local de = c_[dc] or c_[_slw(dc)] or c_[dc .. "Quests"]
									if type(de) == "table" then
										local df = c8(de)
										local dg = db.byCategory[dc]
										for _, dh in _ip(df) do
											dg.total = dg.total + 1
											db.total = db.total + 1
											if dh.done then
												dg.completed = dg.completed + 1
												db.completed = db.completed + 1
											end
											if dh.claimed then
												dg.claimed = dg.claimed + 1
												db.claimed = db.claimed + 1
											end
											if dh.ready then
												dg.ready = dg.ready + 1
												db.ready = db.ready + 1
												_tin(db.readyItems, { category = dc, id = dh.id, name = dh.name })
											end
											_tin(dg.entries, dh)
										end
									end
								end
								for dc, de in _pr(c_) do
									local df = _ts(dc)
									local dg = _F
									for _, dh in _ip(cG) do
										if df == dh or df == _slw(dh) or df == (dh .. "Quests") then
											dg = _T
											break
										end
									end
									if not dg and type(de) == "table" then
										local dh = _ts(de.Category or de.Type or "Side")
										if not db.byCategory[dh] then
											dh = "Side"
										end
										local di = _tn(de.Progress or de.Current or de.Amount or 0) or 0
										local dj = _tn(de.Target or de.Goal or de.Required or de.Max or 1) or 1
										local dk = (de.Claimed == _T or de.Redeemed == _T)
										local dl = (de.Completed == _T or de.Done == _T or di >= dj)
										local dm = db.byCategory[dh]
										dm.total = dm.total + 1
										db.total = db.total + 1
										if dl then
											dm.completed = dm.completed + 1
											db.completed = db.completed + 1
										end
										if dk then
											dm.claimed = dm.claimed + 1
											db.claimed = db.claimed + 1
										end
										if dl and not dk then
											dm.ready = dm.ready + 1
											db.ready = db.ready + 1
											_tin(
												db.readyItems,
												{ category = dh, id = de.Id or dc, name = _ts(de.Name or de.Title or dc) }
											)
										end
									end
								end
							end
							if db.total == 0 and type(da) == "table" then
								for _, dc in _ip(cG) do
									local de = da[dc]
									if type(de) == "table" then
										for _ in _pr(de) do
											db.byCategory[dc].total = db.byCategory[dc].total + 1
											db.total = db.total + 1
										end
									end
								end
							end
							return db
						end
						function cL(c9)
							local c_ = _ts(c9 or "Daily")
							local da = cK()
							local db = da.byCategory[c_]
							local dc = 0
							if db and db.ready == 0 then
								return 0, "No ready quests in " .. c_
							end
							if aY and type(aY.claimAllQuests) == "function" then
								local ok, de = _pc(aY.claimAllQuests, c_)
								if ok and de ~= _F then
									dc = db and _mx(1, db.ready) or 1
								end
							end
							if dc == 0 then
								local de, df = be("S_Quests", "ClaimAll", c_)
								if de and df ~= _F then
									dc = db and _mx(1, db.ready) or 1
								end
							end
							if dc == 0 and db then
								for _, de in _ip(db.entries) do
									if de.ready then
										local df, dg = be("S_Quests", "Claim", c_, de.id)
										if not df or dg == _F then
											df, dg = be("S_Quests", "Claim", de.id)
										end
										if df and dg ~= _F then
											dc = dc + 1
										end
									end
								end
							end
							if dc > 0 then
								a2.CachedSlotAt = 0
								a2.LastRewardsAt = os.clock()
								a9("[Quests] Claimed " .. _ts(dc) .. " quest(s) in " .. c_)
							end
							return dc, c_
						end
						function cM(c9)
							if bh() then
								return 0, {}
							end
							local c_ = os.clock()
							if not c9 and c_ < (a2.NextDailyAt or 0) then
								return 0, {}
							end
							a2.NextDailyAt = c_ + (c9 and 2 or 20)
							local da = cK()
							if da.ready == 0 and not c9 then
								return 0, da.byCategory
							end
							local db = 0
							if aY and type(aY.claimAllQuests) == "function" then
								local ok, dc = _pc(aY.claimAllQuests)
								if ok and dc ~= _F then
									db = _mx(db, da.ready)
								end
							end
							for _, dc in _ip(cG) do
								local de = da.byCategory[dc]
								if (de and de.ready > 0) or c9 then
									local n = cL(dc)
									db = db + n
								end
							end
							if db == 0 and c9 then
								local dc, de = be("S_Quests", "ClaimAll")
								if dc and de ~= _F then
									db = _mx(1, da.ready)
								end
							end
							if db > 0 then
								a2.CachedSlotAt = 0
								a2.LastRewardsAt = os.clock()
							end
							return db, da.byCategory
						end
						function cN()
							if bh() then
								return _F, "In menu"
							end
							local c9 = os.clock()
							if c9 < (a2.NextLoginAt or 0) then
								return _F, "Cooldown"
							end
							local c_ = bz(_T)
							local da = type(c_) == "table"
									and (c_.DailyLogin or c_.DailyRewards or c_.LoginRewards or c_.Daily)
								or nil
							local db = _F
							if type(da) == "table" then
								if da.ClaimedToday == _T or da.Claimed == _T or da.CanClaim == _F then
									db = _T
								end
							end
							if db then
								a2.NextLoginAt = c9 + 90
								return _F, "Already claimed today"
							end
							local dc = _F
							if aY and type(aY.claimDailyReward) == "function" then
								local ok, de = _pc(aY.claimDailyReward)
								if ok and de ~= _F then
									dc = _T
								end
							end
							if not dc then
								local de = {
									{ "S_Rewards", "ClaimDaily" },
									{ "S_Rewards", "ClaimLogin" },
									{ "S_Rewards", "DailyLogin" },
									{ "S_Quests", "ClaimDaily" },
								}
								for _, df in _ip(de) do
									local ok, dg = be(df[1], df[2])
									if ok and dg ~= _F then
										dc = _T
										break
									end
								end
							end
							if dc then
								a2.NextLoginAt = c9 + 120
								a2.CachedSlotAt = 0
								a2.LastRewardsAt = c9
								a9("[Rewards] Claimed daily login reward")
								return _T, "Claimed daily login"
							end
							a2.NextLoginAt = c9 + 60
							return _F, "No login reward available"
						end
						function cO()
							if bh() then
								return 0, "In menu"
							end
							local c9 = os.clock()
							if c9 < (a2.NextAchievementsAt or 0) then
								return 0, "Cooldown"
							end
							a2.NextAchievementsAt = c9 + 35
							local c_ = bz(_T)
							if type(c_) ~= "table" then
								return 0, "Slot data unavailable"
							end
							local da = bw("Titles")
							local db = bw("Achievements")
							if
								not da
								and not db
								and type(c_.Titles) ~= "table"
								and type(c_.Achievements) ~= "table"
							then
								return 0, "Titles module not loaded"
							end
							local dc = 0
							local de = {
								{ data = c_.Achievements, remote = "S_Rewards", action = "ClaimAchievement" },
								{ data = c_.Titles, remote = "S_Rewards", action = "ClaimTitle" },
							}
							for _, b in _ip(de) do
								if type(b.data) == "table" then
									for id, df in _pr(b.data) do
										if type(df) == "table" then
											local dg = (df.Unlocked == _T or df.Completed == _T or df.Done == _T)
											local dh = _tn(df.Progress or df.Current or 0) or 0
											local di = _tn(df.Goal or df.Target or df.Required or 0) or 0
											if not dg and di > 0 and dh >= di then
												dg = _T
											end
											local dj = (df.Claimed == _T or df.Collected == _T)
											if dg and not dj then
												local ok, dk = be(b.remote, b.action, id)
												if not ok or dk == _F then
													ok, dk = be("S_Quests", "ClaimAchievement", id)
												end
												if ok and dk ~= _F then
													dc = dc + 1
												end
											end
										end
									end
								end
							end
							if dc == 0 then
								local df, dg = be("S_Rewards", "ClaimAllAchievements")
								if df and type(dg) == "number" and dg > 0 then
									dc = dg
								elseif df and dg == _T then
									dc = 1
								end
							end
							if dc > 0 then
								a2.CachedSlotAt = 0
								a2.LastRewardsAt = c9
								a9("[Achievements] Claimed " .. _ts(dc) .. " achievement(s)/title(s)")
							end
							return dc, dc > 0 and "Claimed" or "None ready"
						end
						function cP()
							local c9 = bz(_T)
							local c_ = bw("Battlepass")
							local bp = type(c9) == "table" and (c9.Battlepass or c9.BattlePass) or nil
							local da = {
								tier = 0,
								xp = 0,
								owned = a2.BattlepassOwned == _T,
								claimableFree = {},
								claimablePrem = {},
								totalClaimable = 0,
							}
							if type(bp) ~= "table" then
								return da
							end
							da.tier = _mx(0, _mf(_tn(bp.Tier or bp.Level or bp.Rank or 0) or 0))
							da.xp = _mx(0, _tn(bp.XP or bp.Exp or 0) or 0)
							if bp.Premium == _T or bp.Owned == _T or bp.HasPremium == _T or bp.VIP == _T then
								da.owned = _T
								a2.BattlepassOwned = _T
							end
							local db = type(bp.FreeClaimed) == "table" and bp.FreeClaimed
								or (type(bp.ClaimedFree) == "table" and bp.ClaimedFree or {})
							local dc = type(bp.PremiumClaimed) == "table" and bp.PremiumClaimed
								or (type(bp.ClaimedPremium) == "table" and bp.ClaimedPremium or {})
							local de = (type(c_) == "table" and (c_.Tiers or c_.Rewards or c_)) or nil
							local df = da.tier
							if type(de) == "table" then
								for dg = 1, df do
									local dh = de[dg] or de[_ts(dg)]
									if type(dh) == "table" then
										local di = db[dg] == _T or db[_ts(dg)] == _T
										if (dh.Free or dh.FreeReward) and not di then
											_tin(da.claimableFree, dg)
										end
										if da.owned then
											local dj = dc[dg] == _T or dc[_ts(dg)] == _T
											if (dh.Premium or dh.Paid or dh.PremiumReward) and not dj then
												_tin(da.claimablePrem, dg)
											end
										end
									end
								end
							else
								for dg = 1, df do
									if db[dg] ~= _T and db[_ts(dg)] ~= _T then
										_tin(da.claimableFree, dg)
									end
									if da.owned and dc[dg] ~= _T and dc[_ts(dg)] ~= _T then
										_tin(da.claimablePrem, dg)
									end
								end
							end
							da.totalClaimable = #da.claimableFree + #da.claimablePrem
							return da
						end
						function cQ()
							if bh() then
								return 0, "In menu"
							end
							local c9 = os.clock()
							if c9 < (a2.NextBattlepassAt or 0) then
								return 0, "Cooldown"
							end
							a2.NextBattlepassAt = c9 + 25
							local c_ = cP()
							if c_.totalClaimable <= 0 then
								return 0, "No tiers ready"
							end
							local da = 0
							local db = {
								{ "S_Battlepass", "ClaimAll" },
								{ "S_Rewards", "ClaimBattlepass" },
								{ "S_Battlepass", "Claim" },
							}
							for _, dc in _ip(db) do
								local ok, de = be(dc[1], dc[2])
								if ok and de ~= _F then
									if type(de) == "number" and de > 0 then
										da = de
									else
										da = c_.totalClaimable
									end
									break
								end
							end
							if da == 0 then
								for _, dc in _ip(c_.claimableFree) do
									local ok, de = be("S_Battlepass", "ClaimTier", dc, "Free")
									if ok and de ~= _F then
										da = da + 1
									end
								end
								for _, dc in _ip(c_.claimablePrem) do
									local ok, de = be("S_Battlepass", "ClaimTier", dc, "Premium")
									if ok and de ~= _F then
										da = da + 1
									end
								end
							end
							if da > 0 then
								a2.BattlepassClaims = (a2.BattlepassClaims or 0) + da
								a2.CachedSlotAt = 0
								a2.LastRewardsAt = c9
								a9("[Battlepass] Claimed batch of " .. _ts(da) .. " reward(s)")
							end
							return da, da > 0 and ("Claimed " .. _ts(da)) or "No response"
						end
						function cR(c9)
							if not bi() then
								return _F, "Must be in Lobby"
							end
							local c_ = os.clock()
							if not c9 and (c_ - (a2.LastBattlepassBuyAt or 0)) < 15 then
								return _F, "Cooldown"
							end
							local da = cP()
							if da.owned or a2.BattlepassOwned then
								a2.BattlepassOwned = _T
								if c9 then
									a8("Shop", "Shop: you have the premium battlepass", 4)
								end
								if aH.BuyBattlepassToggle ~= nil then
									aH.BuyBattlepassToggle = _F
								end
								if aE and aE.Toggles and aE.Toggles.BuyBattlepassToggle then
									_pc(function()
										aE.Toggles.BuyBattlepassToggle:SetValue(_F)
									end)
								end
								return _T, "Already owned"
							end
							local db = 25000
							local dc = _mx(0, _tn(aO("KeepGemsSlider", 0)) or 0)
							local de = bB()
							if de < db or (de - db) < dc then
								if c9 then
									a8("Shop", "Shop: the battlepass needs 25,000 gems", 4, "warning")
								end
								a2.LastBattlepassBuyAt = c_
								return _F, "Need 25,000 gems"
							end
							a2.LastBattlepassBuyAt = c_
							local df = {
								{ "S_Battlepass", "BuyPremium" },
								{ "S_Battlepass", "Purchase" },
								{ "S_Shop", "BuyBattlepass" },
								{ "Functions", "BuyBattlepass" },
							}
							for _, dg in _ip(df) do
								local ok, dh = be(dg[1], dg[2])
								if ok and dh == _T then
									a2.BattlepassOwned = _T
									a2.CachedSlotAt = 0
									a8("Shop", "Shop: bought the premium battlepass", 4)
									if aH.BuyBattlepassToggle ~= nil then
										aH.BuyBattlepassToggle = _F
									end
									if aE and aE.Toggles and aE.Toggles.BuyBattlepassToggle then
										_pc(function()
											aE.Toggles.BuyBattlepassToggle:SetValue(_F)
										end)
									end
									return _T, "Purchased"
								elseif ok and type(dh) == "string" then
									local di = _slw(dh)
									if _sfi(di, "already", 1, _T) or _sfi(di, "owned", 1, _T) then
										a2.BattlepassOwned = _T
										a8("Shop", "Shop: you have the premium battlepass", 4)
										return _T, "Already owned"
									end
								end
							end
							a8("Shop", "Shop: the game turned the battlepass down", 4, "warning")
							return _F, "Declined"
						end
						function cS()
							local c9 = bz(_T)
							if type(c9) ~= "table" then
								return 0
							end
							local c_ = 0
							local da = { c9.Inventory, c9.Items, c9.Drops, c9.Crates }
							for _, db in _ip(da) do
								if type(db) == "table" then
									for k, v in _pr(db) do
										local dc = (type(v) == "table" and _ts(v.Name or v.Id or k)) or _ts(k)
										if _sfi(_slw(dc), "skill crate", 1, _T) or dc == "Crate" then
											c_ = c_ + bC(v)
										end
									end
								end
							end
							if c_ == 0 and _tn(c9.SkillCrates) then
								c_ = _mx(0, _mf(_tn(c9.SkillCrates) or 0))
							end
							return c_
						end
						function cT(c9)
							if bh() then
								return 0, { "Cannot open crates in main menu" }
							end
							local c_ = _mx(1, _mn(25, _mf(_tn(c9) or 1)))
							local da = 0
							local db = {}
							for dc = 1, c_ do
								if not a2.Alive or S.Unloaded then
									break
								end
								local ok, de = _F, nil
								if aY and type(aY.openSkillCrate) == "function" then
									ok, de = _pc(aY.openSkillCrate)
								elseif a0 and type(a0.call) == "function" then
									ok, de = _pc(a0.call, "Equipment", { "Crate" }, 8)
								else
									ok, de = be("Equipment", "Crate")
								end
								if ok and de ~= _F then
									da = da + 1
									if type(de) == "table" then
										local df = de.Skill or de.Name or de.Reward or de.Item
										local dg = de.Capacity or (type(de.Loadout) == "table" and de.Loadout.Capacity)
										if df then
											_tin(db, _ts(df))
										elseif dg then
											_tin(db, "Loadout Cap " .. _ts(dg))
										end
									elseif type(de) == "string" and de ~= "" then
										_tin(db, de)
									end
								else
									if type(de) == "string" and de ~= "" then
										_tin(db, de)
									end
									break
								end
								if dc < c_ then
									_tkw(0.25)
								end
							end
							if da > 0 then
								a2.CachedSlotAt = 0
								a2.LastRewardsAt = os.clock()
								a9("[Crates] Opened " .. _ts(da) .. " crate(s)")
							end
							return da, db
						end
						function cU()
							local c9 = bF()
							local c_ = bE()
							if c_ > 0 then
								return _F
							end
							return c9 > 0 and c9 < 25
						end
						function cV(c9, c_)
							local da = a_(_ts(c9 or ""))
							if da == "" then
								return _F, "Empty code"
							end
							a2.RedeemedCodes = a2.RedeemedCodes or {}
							if a2.RedeemedCodes[da] == _T and not c_ then
								return _F, "Already cached"
							end
							local ok, db = _F, nil
							if aY and type(aY.redeemCode) == "function" then
								ok, db = _pc(aY.redeemCode, da)
							else
								ok, db = be("Functions", "RedeemCode", da)
								if not ok then
									ok, db = be("S_Codes", "Redeem", da)
								end
							end
							if not ok then
								return _F, _ts(db or "Invoke error")
							end
							if db == _T then
								a2.RedeemedCodes[da] = _T
								return _T, "Redeemed"
							elseif type(db) == "table" then
								local dc = (db.Success == _T or db.Valid == _T or db.Redeemed == _T or db.Ok == _T)
								local de = _ts(db.Message or db.Reason or db.Error or (dc and "Redeemed" or "Rejected"))
								if dc then
									a2.RedeemedCodes[da] = _T
									return _T, de
								end
								return _F, de
							elseif type(db) == "string" then
								local dc = _slw(db)
								if
									_sfi(dc, "redeem", 1, _T)
									and not _sfi(dc, "already", 1, _T)
									and not _sfi(dc, "not", 1, _T)
								then
									a2.RedeemedCodes[da] = _T
									return _T, db
								end
								if _sfi(dc, "success", 1, _T) or _sfi(dc, "reward", 1, _T) then
									a2.RedeemedCodes[da] = _T
									return _T, db
								end
								return _F, db
							end
							return _F, "Expired or already used"
						end
						function cW(c9)
							if a2.RedeemingCodes then
								a8("Codes", "Code redemption already in progress", 3, "warning")
								return 0, 0
							end
							if cU() then
								a8("Codes", "Nothing new to redeem (used, expired, or level under 25)", 4, "warning")
								return 0, #a5
							end
							a2.RedeemingCodes = _T
							local c_ = 0
							local da = 0
							local db, dc = _pc(function()
								local de = {}
								local df = {}
								if type(c9) == "table" then
									for _, c in _ip(c9) do
										local tc = a_(_ts(c or ""))
										if tc ~= "" and not df[tc] then
											df[tc] = _T
											_tin(de, tc)
										end
									end
								end
								local dg = aO("CustomCodeInput", "")
								for _, dh in _ip(ba(dg)) do
									if not df[dh] then
										df[dh] = _T
										_tin(de, dh)
									end
								end
								for _, c in _ip(a5) do
									local tc = a_(_ts(c or ""))
									if tc ~= "" and not df[tc] then
										df[tc] = _T
										_tin(de, tc)
									end
								end
								for _, dh in _ip(de) do
									if not a2.Alive or S.Unloaded then
										break
									end
									local di, dj = cV(dh, _F)
									if di then
										c_ = c_ + 1
										a8("Codes", "Redeemed " .. dh, 3)
									else
										da = da + 1
										if type(dj) == "string" and _sfi(_slw(dj), "level", 1, _T) then
											break
										end
									end
									_tkw(0.18)
								end
							end)
							a2.RedeemingCodes = _F
							if not db then
								a9("[Codes] Redemption aborted: " .. _ts(dc))
							end
							if c_ == 0 then
								a8("Codes", "Nothing new to redeem (used, expired, or level under 25)", 4)
							else
								a2.CachedSlotAt = 0
								a8("Codes", _sf("Codes: %d redeemed, %d skipped", c_, da), 5)
							end
							return c_, da
						end
						function c2(c9, c_, da, db)
							local dc = _ts(c9 or (type(c_) == "table" and (c_.Name or c_.Id)) or da or "")
							if dc == "" then
								return _T, "Unknown item"
							end
							if aO("KeepSerumsToggle", _T) and cX(dc) then
								return _T, "Serum protected"
							end
							if aO("KeepThunderSpearPartsToggle", _T) and cY(dc) then
								return _T, "Thunder Spear part"
							end
							local de = _slw(dc)
							if _sfi(de, "crate", 1, _T) or _sfi(de, "scroll", 1, _T) or _sfi(de, "key", 1, _T) then
								return _T, "Utility/crate item"
							end
							a2.LockedDrops = a2.LockedDrops or {}
							if a2.LockedDrops[_ts(da)] or a2.LockedDrops[dc] then
								return _T, "Manually locked"
							end
							if type(c_) == "table" and (c_.Locked == _T or c_.Favorite == _T or c_.Protected == _T) then
								return _T, "Item locked"
							end
							if type(db) == "table" and type(db.LockedItems) == "table" then
								if db.LockedItems[da] or db.LockedItems[dc] then
									return _T, "Slot locked"
								end
							end
							local df = aO("KeepDropNamesInput", "")
							for _, dg in _ip(ba(df)) do
								local dh = _slw(dg)
								if dh ~= "" and (de == dh or _sfi(de, dh, 1, _T)) then
									return _T, "Keep filter (" .. dg .. ")"
								end
							end
							local dg = c0(dc, c_)
							local dh = a4[dg] or a4[_slw(dg)] or 1
							local di = _ts(aO("DropSellMaxRarityDropdown", "Rare") or "Rare")
							local dj = a4[di] or a4[_slw(di)] or 2
							if dh > dj then
								return _T, "Rarity " .. dg .. " > " .. di
							end
							return _F, dg
						end
						function c3(c9, c_)
							local da = _ts(c9 or "")
							if da == "" then
								return _F
							end
							a2.LockedDrops = a2.LockedDrops or {}
							a2.LockedDrops[da] = c_ and _T or nil
							local db = c_ and "Lock" or "Unlock"
							local ok = be("S_Inventory", db, da)
							if not ok then
								ok = be("S_Equipment", db, da)
							end
							return ok or _T
						end
						function c4()
							if not aO("AutoLockHighRarityDropsToggle", _T) then
								return 0
							end
							local c9 = bz(_T)
							if type(c9) ~= "table" then
								return 0
							end
							local c_ = _ts(aO("AutoLockMinRarityDropdown", "Mythic") or "Mythic")
							local da = a4[c_] or a4[_slw(c_)] or 5
							local db = 0
							a2.LockedDrops = a2.LockedDrops or {}
							local dc = { c9.Inventory, c9.Drops, c9.Items }
							for _, de in _ip(dc) do
								if type(de) == "table" then
									for k, v in _pr(de) do
										local df = (type(v) == "table" and _ts(v.Name or v.Id or k)) or _ts(k)
										local dg = bC(v)
										if dg > 0 then
											local dh = c0(df, type(v) == "table" and v or nil)
											local di = a4[dh] or 1
											local dj = (type(v) == "table" and v.Locked == _T)
												or a2.LockedDrops[_ts(k)]
												or a2.LockedDrops[df]
											if di >= da and not dj then
												a2.LockedDrops[_ts(k)] = _T
												a2.LockedDrops[df] = _T
												be("S_Inventory", "Lock", k)
												db = db + 1
											end
										end
									end
								end
							end
							return db
						end
						function c5()
							local c9 = bz(_T)
							local c_ = {}
							local da = 0
							local db = 0
							if type(c9) ~= "table" then
								return c_, da, db
							end
							local dc = {
								{ tbl = c9.Inventory, source = "Inventory" },
								{ tbl = c9.Drops, source = "Drops" },
								{ tbl = c9.Items, source = "Items" },
							}
							local de = {}
							for _, df in _ip(dc) do
								if type(df.tbl) == "table" then
									for k, v in _pr(df.tbl) do
										local dg = df.source .. ":" .. _ts(k)
										if not de[dg] then
											de[dg] = _T
											local dh = bC(v)
											if dh > 0 then
												local di = type(v) == "table" and v or nil
												local dj = (di and _ts(di.Name or di.Item or di.Id or k)) or _ts(k)
												local dk = c1(dj, di)
												local dl, _ = c2(dj, di, k, c9)
												if dl or dk <= 0 then
													da = da + 1
												else
													local dm = dk * dh
													db = db + dm
													_tin(
														c_,
														{
															key = k,
															name = dj,
															source = df.source,
															qty = dh,
															rarity = c0(dj, di),
															unitPrice = dk,
															totalGold = dm,
															raw = v,
														}
													)
												end
											end
										end
									end
								end
							end
							table.sort(c_, function(a, b)
								if a.totalGold ~= b.totalGold then
									return a.totalGold < b.totalGold
								end
								return a.name < b.name
							end)
							return c_, da, db
						end
						function c6(c9)
							if not bi() then
								return 0, 0, 0, "Only runs in Lobby"
							end
							local c_ = os.clock()
							local da = _mx(2, _tn(aO("SellDropsIntervalSlider", 8)) or 8)
							if not c9 and (c_ - (a2.LastSellAt or 0)) < da then
								return 0, 0, 0, "Cooldown"
							end
							c4()
							local db, _, _ = c5()
							if #db == 0 then
								a2.LastSellAt = c_
								return 0, 0, 0, "No matching drops"
							end
							a2.LastSellAt = c_
							local dc = 0
							local de = 0
							local df = 0
							for _, dg in _ip(db) do
								if not a2.Alive or S.Unloaded then
									break
								end
								local ok, dh = be("S_Inventory", "Sell", dg.key, dg.qty)
								if not ok or dh == _F then
									ok, dh = be("S_Equipment", "Sell", dg.name, dg.qty)
								end
								if not ok or dh == _F then
									ok, dh = be("Functions", "SellItem", dg.key, dg.qty)
								end
								if ok and dh ~= _F then
									dc = dc + 1
									de = de + dg.qty
									df = df + dg.totalGold
								end
							end
							if dc > 0 then
								a2.CachedSlotAt = 0
								a9(_sf("[SellDrops] Sold %d stack(s) (%d item(s), ~%s Gold)", dc, de, bc(df)))
							end
							return dc, de, df, dc > 0 and "Sold" or "Remote rejected"
						end
						if aX and type(aX.AddLeftGroupbox) == "function" then
							local c9 = aX:AddLeftGroupbox("Codes, Crates & Battlepass")
							if a6("BuyBattlepassToggle") then
								c9:AddToggle("BuyBattlepassToggle", {
									Text = "Auto Buy Battlepass (25k Gems)",
									Default = _F,
									Tooltip = "Purchases premium battlepass once in Lobby while honoring Keep Gems",
									Callback = function(v)
										aH.BuyBattlepassToggle = v
									end,
								})
							end
							if a6("AutoOpenCratesToggle") then
								c9:AddToggle("AutoOpenCratesToggle", {
									Text = "Auto Open Skill Crates",
									Default = _F,
									Tooltip = "Automatically opens owned Skill Crates while in Lobby",
									Callback = function(v)
										aH.AutoOpenCratesToggle = v
									end,
								})
							end
							if a6("CustomCodeInput") then
								c9:AddInput("CustomCodeInput", {
									Text = "Custom Codes (CSV)",
									Default = "",
									Placeholder = "NEWCODE1,NEWCODE2",
									Callback = function(v)
										aH.CustomCodeInput = _ts(v or "")
									end,
								})
							end
							c9:AddButton({
								Text = "Redeem Custom Code",
								Description = "Redeems codes entered in the Custom Codes input",
								Callback = function()
									local c_ = ba(aO("CustomCodeInput", ""))
									if #c_ == 0 then
										a8("Codes", "Enter at least one code first", 3, "warning")
										return
									end
									_tks(function()
										local da = 0
										for _, c in _ip(c_) do
											local ok, db = cV(c, _T)
											if ok then
												da = da + 1
												a8("Codes", "Redeemed " .. c, 3)
											else
												a8("Codes", c .. ": " .. _ts(db), 3, "warning")
											end
											_tkw(0.15)
										end
										if da > 0 then
											a2.CachedSlotAt = 0
										end
									end)
								end,
							})
							c9:AddButton({
								Text = "Redeem All Known Codes",
								Description = "Iterates merged known codes and custom codes (requires Lv 25+)",
								Callback = function()
									_tks(function()
										cW()
									end)
								end,
							})
							c9:AddButton({
								Text = "Open Skill Crate (x1)",
								Description = "Opens one Skill Crate and refreshes loadout capacity",
								Callback = function()
									_tks(function()
										local n, c_ = cT(1)
										local da = n > 0 and ("Opened crate: " .. (#c_ > 0 and _tcc(c_, ", ") or "OK"))
											or "No crate opened"
										a8("Crates", da, 4)
									end)
								end,
							})
							c9:AddButton({
								Text = "Claim All Quests & Rewards",
								Description = "Claims ready Quests, Daily Login, Achievements, and Battlepass tiers",
								Callback = function()
									_tks(function()
										local q = cM(_T)
										local c_ = cN()
										local da = cO()
										local db = cQ()
										a8(
											"Rewards",
											_sf(
												"Quests: %d | Login: %s | Ach: %d | BP: %d",
												q,
												c_ and "Yes" or "No",
												da,
												db
											),
											4
										)
									end)
								end,
							})
							if a6("KnownCodesLabel") then
								c9:AddLabel("KnownCodesLabel", { Text = "Known Codes: " .. _ts(#a5) .. " loaded" })
							end
							if a6("RewardsStatusLabel") then
								c9:AddLabel("RewardsStatusLabel", { Text = "Rewards: Quests - | BP Tier - | Crates -" })
							end
						end
						if aX and type(aX.AddRightGroupbox) == "function" then
							local c9 = aX:AddRightGroupbox("Drop Sell & Lock Filters")
							if a6("KeepSerumsToggle") then
								c9:AddToggle("KeepSerumsToggle", {
									Text = "Protect All Serums",
									Default = _T,
									Tooltip = "Never auto-sells Attack/Armored/Female/Colossal/Pure Serums",
									Callback = function(v)
										aH.KeepSerumsToggle = v
									end,
								})
							end
							if a6("KeepThunderSpearPartsToggle") then
								c9:AddToggle("KeepThunderSpearPartsToggle", {
									Text = "Protect Thunder Spear Parts",
									Default = _T,
									Tooltip = "Protects Thunder Spear Base, Thruster, and Handle components",
									Callback = function(v)
										aH.KeepThunderSpearPartsToggle = v
									end,
								})
							end
							if a6("AutoLockHighRarityDropsToggle") then
								c9:AddToggle("AutoLockHighRarityDropsToggle", {
									Text = "Auto Lock High-Rarity Drops",
									Default = _T,
									Tooltip = "Locks inventory drops meeting or exceeding the lock rarity",
									Callback = function(v)
										aH.AutoLockHighRarityDropsToggle = v
									end,
								})
							end
							if a6("AutoLockMinRarityDropdown") then
								c9:AddDropdown("AutoLockMinRarityDropdown", {
									Text = "Auto Lock Min Rarity",
									Values = aM,
									Default = "Mythic",
									Callback = function(v)
										aH.AutoLockMinRarityDropdown = v
									end,
								})
							end
							if a6("DropSellMaxRarityDropdown") then
								c9:AddDropdown("DropSellMaxRarityDropdown", {
									Text = "Auto Sell Max Rarity",
									Values = aM,
									Default = "Rare",
									Tooltip = "Items above this rarity are protected from Auto Sell",
									Callback = function(v)
										aH.DropSellMaxRarityDropdown = v
									end,
								})
							end
							if a6("KeepDropNamesInput") then
								c9:AddInput("KeepDropNamesInput", {
									Text = "Protected Drop Names (CSV)",
									Default = "",
									Placeholder = "Scarf,Crest,Fang",
									Callback = function(v)
										aH.KeepDropNamesInput = _ts(v or "")
									end,
								})
							end
							if a6("SellDropsIntervalSlider") then
								c9:AddSlider("SellDropsIntervalSlider", {
									Text = "Auto Sell Interval",
									Default = 8,
									Min = 2,
									Max = 60,
									Decimals = 0,
									Suffix = "s",
									Callback = function(v)
										aH.SellDropsIntervalSlider = _tn(v) or 8
									end,
								})
							end
							c9:AddButton({
								Text = "Sell Matching Drops Now",
								Description = "Runs drop lock filters then sells eligible items in Lobby",
								Callback = function()
									local c_, da, db, dc = c6(_T)
									if c_ > 0 then
										a8("Sell Drops", _sf("Sold %d stack(s) (%d items, ~%sG)", c_, da, bc(db)), 4)
									else
										a8("Sell Drops", _ts(dc), 3)
									end
								end,
							})
							c9:AddButton({
								Text = "Inspect Drops Preview",
								Description = "Counts sellable vs protected drops without selling anything",
								Callback = function()
									local c_, da, db = c5()
									a8("Drop Preview", _sf("Sellable: %d (~%sG) | Protected: %d", #c_, bc(db), da), 5)
								end,
							})
							if a6("DropFilterStatusLabel") then
								c9:AddLabel("DropFilterStatusLabel", { Text = "Drops: - sellable | - protected" })
							end
						end
						a1.QUEST_CATEGORIES = cG
						a1.SERUM_ITEMS = cH
						a1.THUNDER_SPEAR_PART_ITEMS = cI
						a1.buildQuestAmounts = cK
						a1.claimQuestCategory = cL
						a1.claimAllQuests = cM
						a1.runClaimDailyLogin = cN
						a1.runClaimAchievements = cO
						a1.inspectBattlepassState = cP
						a1.runClaimBattlepass = cQ
						a1.runBuyBattlepass = cR
						a1.countSkillCrates = cS
						a1.openSkillCrate = cT
						a1.redeemSingleCode = cV
						a1.redeemAllCodes = cW
						a1.isSerumItem = cX
						a1.isThunderSpearPart = cY
						a1.getItemRarity = c0
						a1.getItemSellPrice = c1
						a1.isProtectedDrop = c2
						a1.lockDrop = c3
						a1.autoLockHighRarityDrops = c4
						a1.getSellableDropsList = c5
						a1.runSellDrops = c6
					end
					do
						local cG
						local cH
						local cI
						local cJ
						local cK = 0
						local cL = 0
						function cG()
							local cM = aE and aE.Labels and aE.Labels.KnownCodesLabel
							if cM and type(cM.SetText) == "function" then
								local cN = {}
								for i = 1, _mn(4, #a5) do
									_tin(cN, a5[i])
								end
								_pc(function()
									cM:SetText(_sf("Known Codes (%d): %s...", #a5, _tcc(cN, ", ")))
								end)
							end
							local cN = aE and aE.Labels and aE.Labels.RewardsStatusLabel
							if cN and type(cN.SetText) == "function" then
								local cO = a1.buildQuestAmounts()
								local cP = a1.inspectBattlepassState()
								local cQ = a1.countSkillCrates()
								_pc(function()
									cN:SetText(
										_sf(
											"Quests Ready: %d/%d | BP Tier %d%s | Crates: %d",
											cO.ready,
											cO.total,
											cP.tier,
											cP.owned and " (Prem)" or "",
											cQ
										)
									)
								end)
							end
							local cO = aE and aE.Labels and aE.Labels.DropFilterStatusLabel
							if cO and type(cO.SetText) == "function" then
								local cP, cQ, cR = a1.getSellableDropsList()
								_pc(function()
									cO:SetText(_sf("Drops: %d sellable (~%sG) | %d protected", #cP, bc(cR), cQ))
								end)
							end
						end
						function cH()
							local cM = bz(_T)
							local cN, cO = bG(cM)
							local cP, cQ = bY(cM)
							local cR, cS = ct()
							local cT, cU = ca()
							local cV = ce()
							local cW = a1.buildQuestAmounts()
							local cX = a1.inspectBattlepassState()
							local cY = ck()
							local cZ = bK()
							local c0, c1, c2 = a1.getSellableDropsList()
							return {
								placeId = game.PlaceId,
								inMenu = bh(),
								inLobby = bi(),
								inMission = bj(),
								inWaves = bk(),
								inRaids = bl(),
								slot = by(),
								level = bF(),
								prestige = bE(),
								gold = bA(),
								gems = bB(),
								family = cR,
								familyRarity = cS,
								normalSpins = cs("Normal"),
								luckySpins = cs("Lucky"),
								gearPotential = cN,
								gearGrade = cO,
								strikeEstimate = cP,
								perkStrikeBonus = cQ,
								thunderSpearPieces = cT,
								thunderSpearDone = cU,
								thunderSpearNextQuest = cV and cV.Name or nil,
								canPrestige = cY.canPrestige,
								nextPrestige = cY.nextPrestige,
								masteryMode = cZ.mode,
								masteryLevel = cZ.level,
								questsReady = cW.ready,
								questsTotal = cW.total,
								battlepassTier = cX.tier,
								battlepassOwned = cX.owned,
								skillCrates = a1.countSkillCrates(),
								sellableDrops = #c0,
								sellableGold = c2,
								protectedDrops = c1,
								boosts = {
									expSeconds = cC("EXP"),
									luckSeconds = cC("Luck"),
									goldSeconds = cC("Gold"),
									dropsSeconds = cC("Drops"),
								},
							}
						end
						a7("AutoRollToggle", function(cM)
							if not cM then
								cv("Toggle off")
							else
								a2.LastRollAt = 0
								cu()
							end
						end)
						a7("PauseToggles", function(cM)
							if cM then
								cv("Paused")
							end
						end)
						a7("SelectFamily", function()
							cu()
						end)
						a7("FamilySpinType", function()
							cu()
						end)
						a7("DepositMythicsToggle", function()
							cu()
						end)
						a7("AutoPrestigeToggle", function()
							a2.PrestigeBackoffUntil = 0
						end)
						a7("PrestigeTargetSlider", function()
							a2.PrestigeBackoffUntil = 0
						end)
						a7("AutoThunderSpearToggle", function()
							a2.LastThunderSpearAt = 0
						end)
						a7("AutoEquipBestPerks", function(cM)
							if cM then
								a2.LastPerksAt = 0
							end
						end)
						a7("StrikePriorityPerksToggle", function()
							a2.LastPerksAt = 0
							b5()
						end)
						a7("AutoUpgradeToggle", function(cM)
							if cM then
								a2.LastUpgradeAt = 0
							end
						end)
						a7("GoldReserveSlider", function()
							a2.LastUpgradeAt = 0
						end)
						a7("UpgradeStatOrderInput", function()
							a2.LastUpgradeAt = 0
						end)
						a7("AutoSellDropsToggle", function(cM)
							if cM then
								a2.LastSellAt = 0
							end
						end)
						a7("KeepSerumsToggle", function()
							a2.LastSellAt = 0
						end)
						a7("KeepThunderSpearPartsToggle", function()
							a2.LastSellAt = 0
						end)
						a7("DropSellMaxRarityDropdown", function()
							a2.LastSellAt = 0
						end)
						a7("KeepDropNamesInput", function()
							a2.LastSellAt = 0
						end)
						a7("AutoClaimDailyToggle", function()
							a2.NextDailyAt = 0
						end)
						a7("AutoClaimLoginToggle", function()
							a2.NextLoginAt = 0
						end)
						a7("AutoClaimAchievementsToggle", function()
							a2.NextAchievementsAt = 0
						end)
						a7("AutoClaimBattlepassToggle", function()
							a2.NextBattlepassAt = 0
						end)
						function cI(dt)
							if not a2.Alive or S.Unloaded then
								return
							end
							a2.StepAccumulator = (a2.StepAccumulator or 0) + (_tn(dt) or 0)
							if a2.StepAccumulator < 0.25 then
								return
							end
							a2.StepAccumulator = 0
							local cM = aU
							if cM and cM.Character then
								local cN, _ = bG(bz(_T))
								if cN and cN > 0 and cN ~= a2.CachedPotential then
									local cO = aO("EquipWeaponDropdown", "Blades")
									bq(cN, cO)
								end
							end
							if aO("PauseToggles", _F) then
								return
							end
							if bh() then
								if aO("AutoSelectSlot", _F) then
									aN("Prog_AutoSelectSlot", cm)
								end
								if aO("AutoRollToggle", _F) then
									aN("Prog_AutoRoll", cz)
								end
								if aO("ConvertSpinsToggle", _F) then
									aN("Prog_ConvertSpins", cA)
								end
								if aO("AutoBuySpinsToggle", _F) then
									aN("Prog_BuySpinsMenu", cB)
								end
							else
								if aO("MasteryFarmToggle", _F) then
									aN("Prog_MasteryTick", bL)
								end
								if aO("AutoPrestigeToggle", _F) or aO("AutoThunderSpearToggle", _F) then
									aN("Prog_PrestigeAndAscend", cn)
								end
								if aO("AutoStatAllocatorToggle", _F) or aO("StatsOnPrestigeToggle", _T) then
									if (os.clock() - (a2.LastStatAllocAt or 0)) >= 4.0 then
										a2.LastStatAllocAt = os.clock()
										aN("Prog_StatAllocator", bP)
									end
								end
								if aO("AutoSkillTree", _F) then
									aN("Prog_SkillTree", bO)
								end
								if aO("AutoMemoriesToggle", _F) then
									aN("Prog_Memories", bR)
								end
								if aO("AutoEquipWeaponToggle", _F) then
									aN("Prog_EquipWeapon", bJ)
								end
								if aO("AutoUpgradeToggle", _F) then
									aN("Prog_UpgradeGear", bI, _F)
								end
								if aO("AutoEquipBestPerks", _F) then
									aN("Prog_EquipBestPerks", b2, aO("StrikePriorityPerksToggle", _F))
								end
								if aO("AutoEnhancePerkToggle", _F) then
									aN("Prog_EnhancePerk", b3)
								end
								if aO("AutoDeletePerkToggle", _F) then
									aN("Prog_DeletePerks", b4)
								end
								if aO("AutoBuySpinsToggle", _F) then
									aN("Prog_BuySpinsLobby", cB)
								end
								if aO("AutoBoostToggle", _F) then
									aN("Prog_MaintainBoosts", cF)
								end
								if aO("AutoClaimDailyToggle", _F) then
									aN("Prog_ClaimQuests", a1.claimAllQuests, _F)
								end
								if aO("AutoClaimLoginToggle", _F) then
									aN("Prog_ClaimLogin", a1.runClaimDailyLogin)
								end
								if aO("AutoClaimAchievementsToggle", _F) then
									aN("Prog_ClaimAchievements", a1.runClaimAchievements)
								end
								if aO("AutoClaimBattlepassToggle", _F) then
									aN("Prog_ClaimBattlepass", a1.runClaimBattlepass)
								end
								if aO("BuyBattlepassToggle", _F) then
									aN("Prog_BuyBattlepass", a1.runBuyBattlepass, _F)
								end
								if aO("AutoOpenCratesToggle", _F) and bi() then
									local cN = os.clock()
									if (cN - cL) >= 4.0 then
										cL = cN
										if a1.countSkillCrates() > 0 then
											aN("Prog_OpenSkillCrate", a1.openSkillCrate, 1)
										end
									end
								end
								if aO("AutoSellDropsToggle", _F) then
									aN("Prog_SellDrops", a1.runSellDrops, _F)
								end
							end
							local cN = os.clock()
							if (cN - cK) >= 3.5 then
								cK = cN
								aN("Prog_SpinClanLabel", cu)
								aN("Prog_RewardsLabels", cG)
							end
						end
						function cJ()
							a2.Alive = _F
							a2.AutoRollRunning = _F
							a2.RedeemingCodes = _F
							a2.ThunderSpearActive = _F
							a2.BoostGeneration = (a2.BoostGeneration or 0) + 1
							for _, cM in _ip(a2.StepConns or {}) do
								if cM and type(cM) == "table" and type(cM.Disconnect) == "function" then
									_pc(function()
										cM:Disconnect()
									end)
								elseif _tf(cM) == "RBXScriptConnection" then
									_pc(function()
										cM:Disconnect()
									end)
								end
							end
							a2.StepConns = {}
							aP("Module04_Progression")
						end
						aN("Prog_InitFolders", bn)
						aN("Prog_LoadPotentialCache", br)
						aN("Prog_InitPerkDropdowns", b5)
						aN("Prog_InitLabels", function()
							cu()
							cG()
						end)
						local cM = aG.WavesTab
						if cM and type(cM.AddGroupbox) == "function" and a6("AOTRWavePerksNote") then
							local cN = cM:AddGroupbox("Wave Perks", "sparkles")
							if cN and type(cN.AddLabel) == "function" then
								cN:AddLabel("AOTRWavePerksNote", { Text = "Wave Perks auto-priority active" })
							end
						end
						local cN = aG.SafetyTab
						if cN and type(cN.AddGroupbox) == "function" and a6("AOTRHubExtrasFlag") then
							local cO = cN:AddGroupbox("Suggestions", "info")
							if cO and type(cO.AddInput) == "function" then
								cO:AddInput("AOTRHubExtrasFlag", { Text = "Write a Suggestion", Default = "" })
								cO:AddInput("AOTRBugReportInput", { Text = "Bug Reports", Default = "" })
								cO:AddButton({
									Text = "Report a Bug",
									Callback = function()
										a8("Feedback", "Bug report queued locally.", 2.5)
									end,
								})
								cO:AddButton({
									Text = "Copy Discord",
									Callback = function()
										local fn = _rg(_G, "setclipboard")
										if type(fn) == "function" then
											_pc(fn, "github.com/everylunchroo/katalyst-archive")
										end
									end,
								})
							end
						end
						S.StepHooks = S.StepHooks or {}
						_tin(S.StepHooks, { name = "Module04_ProgressionStep", fn = cI })
						S.UnloadHooks = S.UnloadHooks or {}
						_tin(S.UnloadHooks, cJ)
						a1.updateRewardsStatusLabels = cG
						a1.getSnapshot = cH
						a1.runStep = cI
						a1.unload = cJ
					end
					a1.runMasteryTick = bL
					a1.runPrestigeAndAscendTick = cn
					a1.runAutoRollTick = cz
				end
			end)()
			if type(aC) == "function" then
				aC(aB)
			end
		end
		do
			local aC = (function()
				return function(aD)
					local aE = aD.Library
					local aF = aD.Window
					local aG = aD.Tabs or {}
					local S = aD.S or {}
					local aH = aD.State or {}
					local aI = aD.Connections or {}
					local aJ = aD.SavedOriginals or {}
					local aK = aD.Players or game:GetService("Players")
					local aL = aD.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local aM = aD.RunService or game:GetService("RunService")
					local aN = aD.UserInputService or game:GetService("UserInputService")
					local aO = aD.CollectionService or game:GetService("CollectionService")
					local aP = aD.Lighting or game:GetService("Lighting")
					local aQ = aD.TeleportService or game:GetService("TeleportService")
					local aR = aD.HttpService or game:GetService("HttpService")
					local aS = aD.VirtualUser
					local aT = aD.VirtualInputManager
					local aU = aD.LocalPlayer or (aK and aK.LocalPlayer)
					local function aV(aW)
						local ok, aX = _pc(game.GetService, game, aW)
						return ok and aX or nil
					end
					local aW = aV("GuiService")
					local aX = aV("MarketplaceService")
					local aY = aV("SoundService")
					local aZ = aV("CoreGui")
					local a0 = aD.safeCall
						or function(a1, fn, ...)
							local ok, a2 = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:AOTR:Mod05] " .. _ts(a1) .. ": " .. _ts(a2))
							end
							return ok, a2
						end
					local a1 = aD.getFlag
						or function(a2, a3)
							if type(aH) == "table" and aH[a2] ~= nil then
								return aH[a2]
							end
							local a4 = aE and aE.Flags or {}
							if a4[a2] ~= nil then
								return a4[a2]
							end
							local a5 = aE and aE.Options and aE.Options[a2]
							if type(a5) == "table" and a5.Value ~= nil then
								return a5.Value
							end
							local a6 = aE and aE.Toggles and aE.Toggles[a2]
							if type(a6) == "table" and a6.Value ~= nil then
								return a6.Value
							end
							return a3
						end
					local a2 = aD.clearConnection
						or function(a3)
							local a4 = aI[a3]
							if a4 then
								if
									_tf(a4) == "RBXScriptConnection"
									or (type(a4) == "table" and type(a4.Disconnect) == "function")
								then
									_pc(function()
										a4:Disconnect()
									end)
								end
								aI[a3] = nil
							end
						end
					local a3 = aD.getCharacter or function()
						return aU and aU.Character or nil
					end
					local a4 = aD.getRoot
						or function()
							local a5 = a3()
							if not a5 then
								return nil
							end
							return a5:FindFirstChild("HumanoidRootPart") or a5.PrimaryPart
						end
					local a5 = aD.getHumanoid
						or function()
							local a6 = a3()
							if not a6 then
								return nil
							end
							return a6:FindFirstChildOfClass("Humanoid")
						end
					local a6 = aD.getRemote
					local a7 = aD.postRemote
					local a8 = aD.getTitanModels
					local a9 = aD.getNapePart
					local a_ = aD.findNearestTitan
					local ba = aD.cleanupHover
					local bc = aD.moveTowardsTarget
					local bd = aD.restorePerformanceAndWorld
					local be = aD.RARITY_LIST or { "Common", "Rare", "Epic", "Legendary", "Mythic", "Divine" }
					local bf = {}
					for bh, bi in _ip(be) do
						bf[bi] = bh
					end
					local bh = aG.WebhooksTab or aD.WebhooksTab
					local bi = aG.SafetyTab or aD.SafetyTab
					local bj = aG.PerfTab or aD.PerfTab
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					local bk = aD.VisualsExt or {}
					aD.VisualsExt = bk
					S.VisualsExt = bk
					local bl = 13379208636
					local bm = 14916516914
					local bn = 17347863
					local function bo()
						return (S and S.Unloaded == _T) or (aE and aE.Unloaded == _T)
					end
					local function bq(br, bs, bt)
						if aE and type(aE.Notify) == "function" then
							_pc(
								aE.Notify,
								aE,
								{ Title = br or "Katalyst", Description = _ts(bs or ""), Time = _tn(bt) or 4 }
							)
						end
					end
					local function br(bs, bt)
						if bt then
							_tin(bs, bt)
							_tin(S.TempConnections, bt)
						end
						return bt
					end
					local function bs(bt)
						for i = #bt, 1, -1 do
							local bu = bt[i]
							bt[i] = nil
							if bu then
								_pc(function()
									bu:Disconnect()
								end)
							end
						end
					end
					local function bt(bu, fn)
						_tin(S.StepHooks, { name = bu, fn = fn })
					end
					local function bu(bw, fn)
						_tin(S.RenderHooks, { name = bw, fn = fn })
					end
					local function bw(fn)
						_tin(S.UnloadHooks, fn)
					end
					local function bx(by)
						if type(by) ~= "string" or by == "" then
							return _T
						end
						if aE and type(aE.Options) == "table" and aE.Options[by] ~= nil then
							return _T
						end
						if aE and type(aE.Toggles) == "table" and aE.Toggles[by] ~= nil then
							return _T
						end
						return _F
					end
					local function by(bz)
						if aE and type(aE.Options) == "table" and aE.Options[bz] ~= nil then
							return aE.Options[bz]
						end
						if aE and type(aE.Toggles) == "table" and aE.Toggles[bz] ~= nil then
							return aE.Toggles[bz]
						end
						return nil
					end
					local function bz(bA, bB)
						local bC = by(bA)
						if bC and type(bC.SetValue) == "function" then
							_pc(bC.SetValue, bC, bB)
						end
						aH[bA] = bB
					end
					local function bA(bB, fn)
						local bC = by(bB)
						if bC and type(bC.OnChanged) == "function" then
							_pc(bC.OnChanged, bC, function(bD)
								if not bo() then
									a0("OnChanged:" .. bB, fn, bD)
								end
							end)
						end
					end
					local function bB(bC, bD, bE)
						if not bC or type(bC.AddToggle) ~= "function" then
							return nil
						end
						if bx(bD) then
							return by(bD)
						end
						if aH[bD] == nil and bE and bE.Default ~= nil then
							aH[bD] = bE.Default
						end
						local ok, bF = _pc(bC.AddToggle, bC, bD, bE)
						return ok and bF or nil
					end
					local function bC(bD, bE, bF)
						if not bD or type(bD.AddSlider) ~= "function" then
							return nil
						end
						if bx(bE) then
							return by(bE)
						end
						if aH[bE] == nil and bF and bF.Default ~= nil then
							aH[bE] = bF.Default
						end
						local ok, bG = _pc(bD.AddSlider, bD, bE, bF)
						return ok and bG or nil
					end
					local function bD(bE, bF, bG)
						if not bE or type(bE.AddDropdown) ~= "function" then
							return nil
						end
						if bx(bF) then
							return by(bF)
						end
						if aH[bF] == nil and bG and bG.Default ~= nil then
							aH[bF] = bG.Default
						end
						local ok, bH = _pc(bE.AddDropdown, bE, bF, bG)
						return ok and bH or nil
					end
					local function bE(bF, bG, bH)
						if not bF or type(bF.AddInput) ~= "function" then
							return nil
						end
						if bx(bG) then
							return by(bG)
						end
						if aH[bG] == nil and bH and bH.Default ~= nil then
							aH[bG] = bH.Default
						end
						local ok, bI = _pc(bF.AddInput, bF, bG, bH)
						return ok and bI or nil
					end
					local function bF(bG, bH)
						if not bG or type(bG.AddButton) ~= "function" then
							return nil
						end
						local ok, bI = _pc(bG.AddButton, bG, bH)
						return ok and bI or nil
					end
					local function bG(bH, bI)
						if not bH or type(bH.AddLabel) ~= "function" then
							return nil
						end
						local ok, bJ = _pc(bH.AddLabel, bH, _ts(bI or ""))
						return ok and bJ or nil
					end
					local function bH(bI, bJ)
						if not bI then
							return
						end
						if type(bI.SetText) == "function" then
							_pc(bI.SetText, bI, _ts(bJ or ""))
						elseif type(bI) == "table" and bI.TextLabel then
							_pc(function()
								bI.TextLabel.Text = _ts(bJ or "")
							end)
						end
					end
					local function bI()
						if type(request) == "function" then
							return request
						end
						if type(http_request) == "function" then
							return http_request
						end
						if type(http) == "table" and type(http.request) == "function" then
							return http.request
						end
						if type(syn) == "table" and type(syn.request) == "function" then
							return syn.request
						end
						return nil
					end
					local function bJ()
						if type(queue_on_teleport) == "function" then
							return queue_on_teleport
						end
						if type(queueonteleport) == "function" then
							return queueonteleport
						end
						if type(syn) == "table" and type(syn.queue_on_teleport) == "function" then
							return syn.queue_on_teleport
						end
						return nil
					end
					local function bK()
						return type(readfile) == "function"
							and type(writefile) == "function"
							and type(isfile) == "function"
					end
					local function bL(bM)
						if type(makefolder) ~= "function" then
							return
						end
						if type(isfolder) == "function" then
							local ok, bN = _pc(isfolder, bM)
							if ok and bN then
								return
							end
						end
						_pc(makefolder, bM)
					end
					local function bM(s)
						return _ts(s or ""):match("^%s*(.-)%s*$")
					end
					local function bN(bO)
						local n = _tn(bO)
						if not n then
							return "-"
						end
						local bP = _ts(_mf(n + 0.5))
						local bQ, bR = bP:match("^(-?)(%d+)$")
						if bR then
							return bQ .. bR:reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
						end
						return bP
					end
					local function bO(bP, bQ)
						local s = _mx(0, _mf(_tn(bP) or 0))
						if bQ then
							return _sf("%d:%02d", _mf(s / 60), s % 60)
						end
						local h = _mf(s / 3600)
						local m = _mf((s % 3600) / 60)
						if h > 0 then
							return _sf("%dh %02dm", h, m)
						end
						if m > 0 then
							return _sf("%dm %02ds", m, s % 60)
						end
						return _sf("%ds", s)
					end
					local function bP(bQ)
						local bR = {}
						for bS in _ts(bQ or ""):gmatch("[^,]+") do
							local bT = bM(bS):lower()
							if bT ~= "" then
								_tin(bR, bT)
							end
						end
						return bR
					end
					local function bQ()
						return game.PlaceId == bl
					end
					local function bR()
						if game.PlaceId == bm then
							return _T
						end
						local bS = workspace:GetAttribute("Location") or workspace:GetAttribute("Mode")
						if type(bS) == "string" and bS:lower() == "lobby" then
							return _T
						end
						return _F
					end
					local function bS()
						local bT = workspace:GetAttribute("Type")
						if type(bT) == "string" and bT:lower():find("wave") then
							return _T
						end
						local bU = workspace:FindFirstChild("Objective")
						if bU and bU:FindFirstChild("Waves") then
							return _T
						end
						return _F
					end
					local function bT()
						local bU = workspace:GetAttribute("Type")
						if type(bU) == "string" and bU:lower():find("raid") then
							return _T
						end
						if
							workspace:GetAttribute("InColossalRaid") == _T
							or workspace:GetAttribute("RaidBoss") ~= nil
						then
							return _T
						end
						return _F
					end
					local function bU()
						return not bQ() and not bR()
					end
					local function bV()
						if bQ() then
							return "Menu"
						end
						if bR() then
							return "Lobby"
						end
						local bW = workspace:GetAttribute("Type")
						if bW ~= nil and _ts(bW) ~= "" then
							return _ts(bW)
						end
						if bS() then
							return "Waves"
						end
						if bT() then
							return "Raids"
						end
						return "Mission"
					end
					local function bW()
						local bX, bY = nil, nil
						if not aU then
							return nil, nil
						end
						local bZ = aU:FindFirstChildOfClass("PlayerGui")
						if not bZ then
							return nil, nil
						end
						local b0 = bZ:FindFirstChild("Interface")
						local b1 = b0 and b0:FindFirstChild("Main")
						local b2 = b1 and b1:FindFirstChild("Currencies")
						if not b2 then
							b2 = bZ:FindFirstChild("Currencies", _T)
						end
						if b2 then
							local b3 = b2:FindFirstChild("Gold")
							local b4 = b3 and (b3:FindFirstChild("Amount") or b3:FindFirstChildWhichIsA("TextLabel"))
							if b4 and b4:IsA("TextLabel") and b4.Text ~= "" then
								bX = _tn(b4.Text:gsub("[^%d%.%-]", ""))
							end
							local b5 = b2:FindFirstChild("Gems")
							local b6 = b5 and (b5:FindFirstChild("Amount") or b5:FindFirstChildWhichIsA("TextLabel"))
							if b6 and b6:IsA("TextLabel") and b6.Text ~= "" then
								bY = _tn(b6.Text:gsub("[^%d%.%-]", ""))
							end
						end
						return bX, bY
					end
					local function bX()
						local bY, bZ = bW()
						local b0 = aU and _tn(aU:GetAttribute("Level")) or nil
						local b1 = aU and _tn(aU:GetAttribute("Prestige")) or nil
						local b2 = aU and _tn(aU:GetAttribute("Clears") or aU:GetAttribute("MissionsCleared")) or nil
						local b3 = aU and _tn(aU:GetAttribute("XP") or aU:GetAttribute("EXP")) or nil
						local b4 = aU and (aU:GetAttribute("Family") or aU:GetAttribute("Clan")) or nil
						if aU then
							local ls = aU:FindFirstChild("leaderstats")
							if ls then
								if not bY and ls:FindFirstChild("Gold") then
									bY = _tn(ls.Gold.Value)
								end
								if not bZ and ls:FindFirstChild("Gems") then
									bZ = _tn(ls.Gems.Value)
								end
								if not b0 and ls:FindFirstChild("Level") then
									b0 = _tn(ls.Level.Value)
								end
								if not b1 and ls:FindFirstChild("Prestige") then
									b1 = _tn(ls.Prestige.Value)
								end
							end
						end
						return {
							gold = bY or 0,
							gems = bZ or 0,
							level = b0 or 0,
							prestige = b1 or 0,
							clears = b2 or 0,
							exp = b3 or 0,
							family = b4 and _ts(b4) or nil,
						}
					end
					local function bY()
						local bZ = workspace:FindFirstChild("Objective")
						local b0 = bZ and bZ:FindFirstChild("Waves")
						local b1 = _tn(workspace:GetAttribute("Wave") or workspace:GetAttribute("CurrentWave"))
						if not b1 and b0 then
							local b2 = b0:FindFirstChild("Wave") or b0:FindFirstChild("CurrentWave")
							if b2 and (b2:IsA("IntValue") or b2:IsA("NumberValue")) then
								b1 = _tn(b2.Value)
							end
						end
						local b2 = nil
						if b0 then
							local b3 = b0:FindFirstChild("Health")
							if b3 and (b3:IsA("NumberValue") or b3:IsA("IntValue")) then
								local b4 = _mx(_tn(b3:GetAttribute("Max_Health")) or 100, 1)
								b2 = (b3.Value / b4) * 100
							end
						end
						return b1 or 0, b2
					end
					local function bZ()
						if not aU then
							return "clean"
						end
						local b0 =
							{ "Flagged", "Banned", "Blacklisted", "BanMarker", "Strike", "Warning", "ShadowBanned" }
						for _, b1 in _ip(b0) do
							local v = aU:GetAttribute(b1)
							if
								v == _T
								or (type(v) == "string" and v ~= "" and v:lower() ~= "clean" and v:lower() ~= "none")
								or (type(v) == "number" and v > 0)
							then
								return b1 .. "=" .. _ts(v)
							end
						end
						local b1 = a3()
						if b1 then
							for _, b2 in _ip(b0) do
								local v = b1:GetAttribute(b2)
								if v == _T or (type(v) == "string" and v ~= "" and v:lower() ~= "clean") then
									return b2 .. "=" .. _ts(v)
								end
							end
						end
						return "clean"
					end
					local function b0(b1)
						local b2 = a3()
						if not b2 or not b1 then
							return _F
						end
						return b1 == b2 or b1:IsDescendantOf(b2)
					end
					bk.Utils = {
						formatCommas = bN,
						formatDuration = bO,
						parseCsvLower = bP,
						inMenu = bQ,
						inLobby = bR,
						inWaves = bS,
						inRaid = bT,
						inMission = bU,
						getRunTypeLabel = bV,
						readCurrencyFromUI = bW,
						readPlayerStats = bX,
						getWavesProgress = bY,
						getBanMarker = bZ,
					}
					do
						local b1 = "KatalystHub/AOTR/webhook.txt"
						local b2 = 0xCF7DE3
						local b3 = 0x4CD964
						local b4 = 0xF5B942
						local b5 = 0xFF4D6D
						local b6 = 0x4ECDC4
						local b7 = 0xFF4444
						local b8 = 0x8B7FE8
						local b9 = {
							Common = 0x95A5A6,
							Rare = 0x3498DB,
							Epic = 0x9B59B6,
							Legendary = 0xF1C40F,
							Mythic = 0xFF4D6D,
							Divine = 0xFF2E93,
						}
						local b_ = {
							"Level Ups",
							"Waves",
							"Boss Kills",
							"HQ Danger",
							"Perk Drops",
							"Safety Alerts",
							"Disconnects",
							"Session Report",
						}
						local ca =
							{ "Rare Drops", "Perk Drops", "Family Rolls", "Safety Alerts", "Disconnects", "Waves" }
						local cb = {}
						local cc = {}
						local ce = 40
						local cg = _F
						local ch = 0
						local ci = 1.6
						local cj = 0
						local ck = 0
						local cl = os.clock()
						local cm = nil
						local cn =
							{ startedAt = os.time(), gold = nil, gems = nil, level = nil, prestige = nil, clears = nil }
						if type(aH.HookPingFor) ~= "table" then
							aH.HookPingFor = { ["Rare Drops"] = _T, ["Family Rolls"] = _T, ["Safety Alerts"] = _T }
						end
						if aH.HookSerumToggle == nil then
							aH.HookSerumToggle = _T
						end
						if aH.HookLegendaryDropToggle == nil then
							aH.HookLegendaryDropToggle = _T
						end
						if aH.HookClearEmbedToggle == nil then
							aH.HookClearEmbedToggle = _T
						end
						local function co(cp)
							if type(cp) ~= "string" then
								return _F
							end
							local cq = bM(cp)
							if cq == "" then
								return _F
							end
							if cq:find("^https://discord%.com/api/webhooks/%d+/[%w%-%_]+") then
								return _T
							end
							if cq:find("^https://discordapp%.com/api/webhooks/%d+/[%w%-%_]+") then
								return _T
							end
							return _F
						end
						local function cp(cq)
							if not bK() then
								return
							end
							_pc(function()
								bL("KatalystHub")
								bL("KatalystHub/AOTR")
								writefile(b1, bM(cq))
							end)
						end
						local function cq()
							if not bK() then
								return ""
							end
							local ok, cr = _pc(function()
								if isfile(b1) then
									return readfile(b1)
								end
								return ""
							end)
							if ok and type(cr) == "string" then
								return bM(cr)
							end
							return ""
						end
						local function cr()
							local cs = bM(a1("WebhookUrl", aH.WebhookUrl or ""))
							if cs == "" then
								cs = cq()
								if cs ~= "" then
									aH.WebhookUrl = cs
									bz("WebhookUrl", cs)
								end
							end
							return cs
						end
						local function cs()
							local ct = cr()
							local cu = co(ct)
							local cv
							if cu then
								cv = _sf("Webhook: Ready (Queue: %d)", #cc)
							elseif ct == "" then
								cv = "Webhook: Not configured"
							else
								cv = "Webhook: Enter a valid Discord webhook URL"
							end
							aH.WebhookStatus = cv
							bH(cm, cv)
						end
						local function ct()
							if not aU then
								return "Unknown"
							end
							if a1("HookShowName", aH.HookShowName == _T) then
								return aU.Name
							end
							local cu = aU.Name or "Player"
							local cv = cu:sub(1, 2)
							local cw = _mx(#cu - 2, 3)
							return cv .. string.rep("*", cw)
						end
						local function cu(cv)
							if not cv then
								return nil
							end
							local cw = a1("HookPingFor", aH.HookPingFor)
							if type(cw) ~= "table" or not cw[cv] then
								return nil
							end
							local cz = _ts(a1("HookDiscordId", aH.HookDiscordId or ""))
							local cA = cz:match("%d+")
							if cA and #cA >= 15 then
								return cA
							end
							return nil
						end
						local function cv(cw, cz, cA, cB, cC)
							cC = type(cC) == "table" and cC or {}
							local cD = cC.color or (cB and b7 or b2)
							local cE = bX()
							local cF = ct()
							local cG = bV()
							local cH = nil
							if aU and aU.UserId and aU.UserId > 0 then
								cH = _sf(
									"https://www.roblox.com/headshot-thumbnail/image?userId=%d&width=150&height=150&format=png",
									aU.UserId
								)
							end
							local cI = {}
							if type(cA) == "table" then
								for _, f in _ip(cA) do
									if type(f) == "table" and f.name ~= nil and f.value ~= nil then
										_tin(cI, { name = _ts(f.name), value = _ts(f.value), inline = f.inline ~= _F })
									end
								end
							end
							if cC.includeAccountField ~= _F then
								_tin(
									cI,
									{
										name = "Account",
										value = _sf("%s | P%d Lv.%d | %s", cF, cE.prestige, cE.level, cG),
										inline = _F,
									}
								)
							end
							local cJ = {
								title = _ts(cw or "Katalyst • AOTR"),
								description = _ts(cz or ""),
								color = cD,
								fields = cI,
								footer = { text = _sf("Katalyst • Attack on Titan Revolution • %s", cF) },
								timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"),
							}
							if cH and a1("HookShowName", _F) then
								cJ.thumbnail = { url = cH }
							end
							local cK = { username = "Katalyst • AOTR", embeds = { cJ } }
							local cL = cu(cC.ping)
							if cL then
								cK.content = _sf("<@%s>", cL)
								cK.allowed_mentions = { users = { cL } }
							end
							return cK
						end
						local function cw(cz)
							local cA = cr()
							if not co(cA) then
								return _F, "Invalid or missing Discord webhook URL"
							end
							local cB = bI()
							if type(cB) ~= "function" then
								return _F, "Executor HTTP request API unavailable"
							end
							local cC, cD = _pc(aR.JSONEncode, aR, cz)
							if not cC or type(cD) ~= "string" then
								return _F, "JSON encoding failed"
							end
							local cE, cF = _pc(
								cB,
								{ Url = cA, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = cD }
							)
							if not cE then
								return _F, _ts(cF)
							end
							if type(cF) == "table" then
								local cG = _tn(cF.StatusCode)
								if cG == 429 then
									local cH = 3
									if type(cF.Body) == "string" then
										local cI, cJ = _pc(aR.JSONDecode, aR, cF.Body)
										if cI and type(cJ) == "table" and _tn(cJ.retry_after) then
											cH = _mc(_tn(cJ.retry_after), 1, 15)
										end
									end
									return _F, "RATE_LIMIT:" .. _ts(cH)
								end
								if cG and (cG < 200 or cG >= 300) then
									return _F, "HTTP " .. _ts(cG)
								end
							end
							return _T, nil
						end
						local function cz()
							if cg or bo() then
								return
							end
							if #cc == 0 then
								return
							end
							cg = _T
							_tks(function()
								while #cc > 0 and not bo() do
									local cA = os.clock() - ch
									if cA < ci then
										_tkw(ci - cA)
									end
									if bo() then
										break
									end
									local cB = _trm(cc, 1)
									cs()
									if cB then
										local ok, cC = cw(cB.payload)
										ch = os.clock()
										if not ok and type(cC) == "string" and cC:find("^RATE_LIMIT:") then
											local cD = _tn(cC:match("RATE_LIMIT:([%d%.]+)")) or 3
											if (cB.attempts or 0) < 3 then
												cB.attempts = (cB.attempts or 0) + 1
												_tin(cc, 1, cB)
											end
											_tkw(cD)
										end
									end
								end
								cg = _F
								cs()
							end)
						end
						local function cA(cB)
							local cC = cr()
							if not co(cC) then
								cs()
								return _F
							end
							if #cc >= ce then
								_trm(cc, 1)
							end
							_tin(cc, { payload = cB, queuedAt = os.clock(), attempts = 0 })
							cs()
							cz()
							return _T
						end
						local function cB(cC)
							local cD = a1("HookKinds", aH.HookKinds)
							return type(cD) == "table" and cD[cC] == _T
						end
						local function cC(cD, cE, cF, cG, cH, cI, cJ)
							if not cJ and cD and not cB(cD) then
								return _F
							end
							local cK = (cH == b7)
							local cL = cv(cE, cF, cG, cK, { color = cH, ping = cI or cD })
							return cA(cL)
						end
						local function cD(cE, cF)
							local cG = bf[_ts(cE or "")] or 0
							local cH = bf[_ts(cF or "Legendary")] or 4
							return cG >= cH
						end
						local function cE(cF, cG, cH)
							if not a1("HookSerumToggle", _T) and not a1("ToggleRewardWebhook", _F) then
								return _F
							end
							local cI = {
								{ name = "Serum", value = _ts(cF or "Titan Serum"), inline = _T },
								{ name = "Source", value = _ts(cG or bV()), inline = _T },
							}
							if cH and _ts(cH) ~= "" then
								_tin(cI, { name = "Details", value = _ts(cH), inline = _F })
							end
							return cC(
								nil,
								"Titan Serum Obtained!",
								"A titan shifter serum dropped!",
								cI,
								b6,
								"Rare Drops",
								_T
							)
						end
						local function cF(cG, cH, cI)
							if not a1("HookLegendaryDropToggle", _T) and not a1("ToggleRewardWebhook", _F) then
								return _F
							end
							local cJ = {
								{ name = "Item", value = _ts(cG or "Legendary Drop"), inline = _T },
								{ name = "Rarity", value = "Legendary", inline = _T },
								{ name = "Source", value = _ts(cI or bV()), inline = _T },
							}
							if cH and _ts(cH) ~= "" then
								_tin(cJ, { name = "Stats", value = _ts(cH), inline = _F })
							end
							return cC(
								nil,
								"Legendary Drop!",
								"Received a Legendary reward.",
								cJ,
								b9.Legendary,
								"Rare Drops",
								_T
							)
						end
						local function cG(cH, cI, cJ)
							if not a1("ToggleMythicalFamilyWebhook", _F) and not a1("HookLegendaryDropToggle", _T) then
								return _F
							end
							local cK = _ts(cI or ""):lower():find("family") ~= nil
								or _ts(cI or ""):lower():find("clan") ~= nil
							local cL = cK and "Mythical Family Rolled!" or "Mythic Drop!"
							local cM = cK and "Family Rolls" or "Rare Drops"
							local cN = {
								{ name = cK and "Family" or "Item", value = _ts(cH or "Mythic"), inline = _T },
								{ name = "Rarity", value = "Mythic", inline = _T },
							}
							if cJ and _ts(cJ) ~= "" then
								_tin(cN, { name = "Details", value = _ts(cJ), inline = _F })
							end
							return cC(nil, cL, "Mythic-tier roll/drop recorded.", cN, b9.Mythic, cM, _T)
						end
						local function cH(cI, cJ, cK, cL)
							local cM = _ts(cJ or "Common")
							local cN = _ts(cI or ""):lower()
							if cN:find("serum") then
								return cE(cI, cK, cL and ("x" .. _ts(cL)) or nil)
							end
							if cM == "Mythic" or cM == "Divine" then
								return cG(cI, "Drop", cL and ("x" .. _ts(cL) .. " from " .. _ts(cK or bV())) or nil)
							end
							if cM == "Legendary" then
								return cF(cI, cL and ("Quantity: x" .. _ts(cL)) or nil, cK)
							end
							if not a1("ToggleRewardWebhook", _F) then
								return _F
							end
							local cO = {
								{ name = "Drop", value = _ts(cI or "Item"), inline = _T },
								{ name = "Rarity", value = cM, inline = _T },
								{ name = "Quantity", value = _ts(cL or 1), inline = _T },
								{ name = "Source", value = _ts(cK or bV()), inline = _T },
							}
							local cP = b9[cM] or b8
							local cQ = cD(cM, "Legendary") and "Rare Drops" or nil
							return cC(nil, "Drop Received", "Looted an item.", cO, cP, cQ, _T)
						end
						local function cI(cJ)
							if not a1("ToggleRewardWebhook", _F) and not a1("HookClearEmbedToggle", _T) then
								return _F
							end
							if type(cJ) ~= "table" then
								cJ = {}
							end
							local cK = cJ.drops
							local cL = "None"
							if type(cK) == "table" and #cK > 0 then
								local cM = {}
								for _, d in _ip(cK) do
									if type(d) == "table" then
										_tin(
											cM,
											_sf(
												"%s (%s) x%s",
												_ts(d.name or "?"),
												_ts(d.rarity or "Common"),
												_ts(d.qty or 1)
											)
										)
									else
										_tin(cM, _ts(d))
									end
								end
								cL = _tcc(cM, "\n")
							elseif type(cK) == "string" and cK ~= "" then
								cL = cK
							end
							local cM = {
								{
									name = "Mode / Map",
									value = _sf("%s — %s", _ts(cJ.mode or bV()), _ts(cJ.map or "Unknown")),
									inline = _T,
								},
								{
									name = "Difficulty",
									value = _ts(cJ.difficulty or aH.DifficultyDropdown or "Normal"),
									inline = _T,
								},
								{ name = "Clear Time", value = bO(cJ.duration or 0, _T), inline = _T },
								{ name = "Gold Earned", value = bN(cJ.gold or 0), inline = _T },
								{ name = "EXP Earned", value = bN(cJ.exp or 0), inline = _T },
								{ name = "Gems Earned", value = bN(cJ.gems or 0), inline = _T },
								{ name = "Drops", value = cL:sub(1, 900), inline = _F },
							}
							return cC(nil, "Run Cleared!", cJ.note or "Mission/Raid completed.", cM, b3, nil, _T)
						end
						local function cJ(cK, cL, cM, cN)
							if not cB("Perk Drops") then
								return _F
							end
							local cO = a1("HookPerkMin", aH.HookPerkMin or "Legendary")
							if not cD(cL, cO) then
								return _F
							end
							local cP = {
								{ name = "Perk", value = _ts(cK or "Perk"), inline = _T },
								{ name = "Rarity", value = _ts(cL or "Legendary"), inline = _T },
								{ name = "Slot", value = _ts(cM or "Unknown"), inline = _T },
							}
							if cN and _ts(cN) ~= "" then
								_tin(cP, { name = "Effect", value = _ts(cN), inline = _F })
							end
							return cC(
								"Perk Drops",
								"Perk Dropped!",
								"New perk meets minimum webhook rarity (" .. _ts(cO) .. ").",
								cP,
								b9[cL] or b4,
								"Perk Drops"
							)
						end
						local function cK(cL, cM, cN)
							local cO = {
								{ name = "Level", value = _sf("%s -> %s", _ts(cL or "?"), _ts(cM or "?")), inline = _T },
								{ name = "Prestige", value = _ts(cN or 0), inline = _T },
							}
							return cC("Level Ups", "Level Up!", "Character leveled up.", cO, b3, nil)
						end
						local function cL(cM, cN, cO)
							local cP = {
								{ name = "Wave", value = _ts(cM), inline = _T },
								{ name = "HQ Health", value = cN and _sf("%.0f%%", cN) or "-", inline = _T },
								{ name = "Gold", value = bN(cO or 0), inline = _T },
							}
							return cC("Waves", "Waves Progress", _sf("Reached Wave %d.", cM), cP, b8, "Waves")
						end
						local function cM(cN, cO, cP)
							local cQ = {
								{ name = "Boss", value = _ts(cN or "Titan Boss"), inline = _T },
								{ name = "Difficulty", value = _ts(cO or aH.RaidDifficultyDropdown or "Hard"), inline = _T },
								{ name = "Time", value = bO(cP or 0, _T), inline = _T },
							}
							return cC("Boss Kills", "Boss Defeated!", "Boss encounter cleared.", cQ, b4, nil)
						end
						local function cN(cO, cP)
							if (os.clock() - cj) < 45 then
								return _F
							end
							cj = os.clock()
							local cQ = {
								{ name = "HQ Health", value = _sf("%.0f%%", _tn(cO) or 0), inline = _T },
								{ name = "Wave", value = _ts(cP or 0), inline = _T },
							}
							return cC(
								"HQ Danger",
								"HQ In Danger!",
								"HQ health dropped below threshold!",
								cQ,
								b7,
								"Safety Alerts"
							)
						end
						local function cO(cP, cQ)
							local cR = {
								{ name = "Reason", value = _ts(cP or "Safety Alert"), inline = _F },
								{ name = "Location", value = bV(), inline = _T },
								{ name = "Flag", value = bZ(), inline = _T },
							}
							if cQ and _ts(cQ) ~= "" then
								_tin(cR, { name = "Details", value = _ts(cQ), inline = _F })
							end
							return cC(
								"Safety Alerts",
								"Safety Alert",
								_ts(cP or "Triggered safety guard."),
								cR,
								b7,
								"Safety Alerts"
							)
						end
						local function cP(cQ)
							if type(cQ) ~= "string" or cQ == "" then
								return _F
							end
							local cR = {
								{ name = "Where", value = bV(), inline = _T },
								{ name = "PlaceId", value = _ts(game.PlaceId), inline = _T },
							}
							return cC("Disconnects", "Disconnected", cQ, cR, b7, "Disconnects")
						end
						local function cQ()
							local cR = bX()
							if cn.gold == nil then
								cn.gold = cR.gold
								cn.gems = cR.gems
								cn.level = cR.level
								cn.prestige = cR.prestige
								cn.clears = cR.clears
							end
							return cR
						end
						local function cR()
							local cS = cQ()
							local cT = _mx(1, os.time() - cn.startedAt)
							local cU = cS.gold - (cn.gold or cS.gold)
							local cV = cS.gems - (cn.gems or cS.gems)
							local cW = cS.level - (cn.level or cS.level)
							local cX = cS.clears - (cn.clears or cS.clears)
							local cY = _mf((cU / cT) * 3600)
							local cZ = {
								{ name = "Session Uptime", value = bO(cT, _F), inline = _T },
								{ name = "Gold Gained", value = _sf("%s (%s/hr)", bN(cU), bN(cY)), inline = _T },
								{ name = "Gems Gained", value = bN(cV), inline = _T },
								{
									name = "Levels Gained",
									value = _sf("+%d (Lv.%d P%d)", _mx(0, cW), cS.level, cS.prestige),
									inline = _T,
								},
								{ name = "Clears", value = _ts(_mx(0, cX)), inline = _T },
								{
									name = "Current Wallet",
									value = _sf("%s Gold | %s Gems", bN(cS.gold), bN(cS.gems)),
									inline = _F,
								},
							}
							return cC("Session Report", "Session Report", "Periodic farming summary.", cZ, b8, nil)
						end
						aD.sendWebhook = function(cS, cT, cU, cV)
							local ok = cC(nil, cS or "Katalyst • AOTR", cT or "", cU, cV or b2, nil, _T)
							if not ok then
								bq("Webhook", aH.WebhookStatus or "Set your Discord webhook URL first", 3)
							end
							return ok
						end
						if bh and type(bh.AddGroupbox) == "function" then
							local cS = bh:AddGroupbox("Filters & Pings", "bell")
							bD(cS, "HookPerkMin", {
								Text = "Perk Drops From",
								Description = "Lowest rarity of a new perk that gets posted",
								Values = be,
								Default = aH.HookPerkMin or "Legendary",
								Callback = function(v)
									aH.HookPerkMin = v or "Legendary"
								end,
							})
							bC(cS, "HookReportEvery", {
								Text = "Report Every",
								Description = "Minutes between session reports",
								Min = 5,
								Max = 240,
								Default = aH.HookReportEvery or 30,
								Decimals = 0,
								Suffix = " min",
								Callback = function(v)
									aH.HookReportEvery = _tn(v) or 30
								end,
							})
							bD(cS, "HookPingFor", {
								Text = "Ping For",
								Description = "Posts that mention your Discord ID",
								Values = ca,
								Multi = _T,
								Default = aH.HookPingFor,
								Callback = function(v)
									aH.HookPingFor = type(v) == "table" and v or {}
								end,
							})
							bB(cS, "HookSerumToggle", {
								Text = "Serum Drop Alerts",
								Description = "Always posts and pings when a serum drops",
								Default = _T,
								Callback = function(v)
									aH.HookSerumToggle = v == _T
								end,
							})
							bB(cS, "HookLegendaryDropToggle", {
								Text = "Legendary / Mythic Drops",
								Description = "Posts Legendary, Mythic, and Divine drops",
								Default = _T,
								Callback = function(v)
									aH.HookLegendaryDropToggle = v == _T
								end,
							})
							bB(cS, "HookClearEmbedToggle", {
								Text = "Clear Summary Embeds",
								Description = "Posts detailed mission/raid clear embeds when Reward Webhook is on",
								Default = _T,
								Callback = function(v)
									aH.HookClearEmbedToggle = v == _T
								end,
							})
							bF(cS, {
								Text = "Post Session Report Now",
								Description = "Queues a live session stats report to your webhook",
								Callback = function()
									if not co(cr()) then
										bq("Webhook", "Set a valid Discord webhook URL first", 4)
										return
									end
									cC(
										nil,
										"Session Report",
										"Manual session report.",
										{
											{ name = "Gold", value = bN(bX().gold), inline = _T },
											{ name = "Gems", value = bN(bX().gems), inline = _T },
											{ name = "Uptime", value = bO(os.time() - cn.startedAt, _F), inline = _T },
										},
										b8,
										nil,
										_T
									)
									bq("Webhook", "Session report queued", 3)
								end,
							})
							bF(cS, {
								Text = "Clear Webhook Queue",
								Description = "Drops any pending unsent webhook messages",
								Callback = function()
									table.clear(cc)
									cs()
									bq("Webhook", "Queue cleared", 2)
								end,
							})
							cm = bG(cS, "Webhook: Not configured")
						end
						bA("WebhookUrl", function(v)
							local cS = bM(v)
							aH.WebhookUrl = cS
							cp(cS)
							cs()
						end)
						bA("HookKinds", function(v)
							aH.HookKinds = type(v) == "table" and v or {}
						end)
						bA("HookEveryWaves", function(v)
							aH.HookEveryWaves = _tn(v) or 10
						end)
						bA("HookDiscordId", function(v)
							aH.HookDiscordId = _ts(v or "")
						end)
						bA("HookShowName", function(v)
							aH.HookShowName = v == _T
						end)
						local cS = cq()
						if cS ~= "" and bM(aH.WebhookUrl) == "" then
							aH.WebhookUrl = cS
							bz("WebhookUrl", cS)
						end
						cs()
						if aU then
							local cT = _tn(aU:GetAttribute("Level"))
							local cU = _tn(aU:GetAttribute("Prestige"))
							br(
								cb,
								aU:GetAttributeChangedSignal("Level"):Connect(function()
									if bo() then
										return
									end
									local cV = _tn(aU:GetAttribute("Level"))
									if cV and cT and cV > cT then
										cK(cT, cV, aU:GetAttribute("Prestige"))
									end
									cT = cV
								end)
							)
							br(
								cb,
								aU:GetAttributeChangedSignal("Prestige"):Connect(function()
									if bo() then
										return
									end
									local cV = _tn(aU:GetAttribute("Prestige"))
									if cV and cU and cV > cU then
										cC(
											"Level Ups",
											"Prestige Up!",
											_sf("Prestiged: %d -> %d", cU, cV),
											{ { name = "Prestige", value = _sf("%d -> %d", cU, cV), inline = _T } },
											b4,
											nil
										)
									end
									cU = cV
								end)
							)
						end
						if aW and aW.ErrorMessageChanged then
							br(
								cb,
								aW.ErrorMessageChanged:Connect(function(cT)
									if bo() then
										return
									end
									if type(cT) == "string" and cT ~= "" then
										cP(cT)
									end
								end)
							)
						end
						local cT = 0
						bt("WebhookMonitor", function()
							local cU = os.clock()
							if (cU - cT) < 2.0 then
								return
							end
							cT = cU
							if not bR() and not bQ() then
								cQ()
								if bS() then
									local cV, cW = bY()
									local cX = _mx(1, _tn(a1("HookEveryWaves", 10)) or 10)
									if cV > 0 and cV > ck and (cV % cX == 0) then
										ck = cV
										local cY = bX()
										cL(cV, cW, cY.gold)
									end
									if cW and cW > 0 and cW <= 35 then
										cN(cW, cV)
									end
								else
									ck = 0
								end
								local cV = _mx(5, _tn(a1("HookReportEvery", 30)) or 30)
								if cB("Session Report") and (cU - cl) >= (cV * 60) then
									cl = cU
									cR()
								end
							end
						end)
						bw(function()
							bs(cb)
							table.clear(cc)
							cg = _F
						end)
						bk.Webhooks = {
							validateUrl = co,
							getShownName = ct,
							buildEmbedPayload = cv,
							queueWebhook = cA,
							dispatchHook = cC,
							reportSerum = cE,
							reportLegendary = cF,
							reportMythic = cG,
							reportDrop = cH,
							reportClear = cI,
							reportPerkDrop = cJ,
							reportLevelUp = cK,
							reportWaveMilestone = cL,
							reportBossKill = cM,
							reportHqDanger = cN,
							reportSafetyAlert = cO,
							reportDisconnect = cP,
							reportSessionSummary = cR,
							getQueueLength = function()
								return #cc
							end,
						}
					end
					do
						local b1 = {}
						local b2 = {}
						local b3 = {}
						local b4 = "clean"
						local b5 = 0
						local b6 = os.clock()
						local b7 = _F
						local b8 = nil
						local b9 = nil
						local b_ = nil
						local ca = nil
						local cb = _F
						local cc = nil
						local ce = nil
						local cg = nil
						if aH.StaffWatchToggle == nil then
							aH.StaffWatchToggle = _T
						end
						if type(aH.StaffRolesDropdown) ~= "table" then
							aH.StaffRolesDropdown = { Moderators = _T, Developers = _T, Helpers = _T, Testers = _T }
						end
						if aH.StaffActionDropdown == nil then
							aH.StaffActionDropdown = "Pause Farm"
						end
						if aH.BanFlagCheckToggle == nil then
							aH.BanFlagCheckToggle = _T
						end
						if aH.SafetyHideNameToggle == nil then
							aH.SafetyHideNameToggle = _F
						end
						if aH.BlockClientKicksToggle == nil then
							aH.BlockClientKicksToggle = _F
						end
						local function ch(ci)
							local r = _tn(ci) or 0
							if r <= 0 then
								return _F, nil
							end
							local cj = a1("StaffRolesDropdown", aH.StaffRolesDropdown)
							if type(cj) ~= "table" then
								cj = {}
							end
							if cj.Developers and r >= 252 then
								return _T, "Developer"
							end
							if cj.Moderators and r >= 249 and r <= 251 then
								return _T, "Moderator"
							end
							if cj.Helpers and r == 14 then
								return _T, "Helper"
							end
							if cj.Testers and r == 10 then
								return _T, "Tester"
							end
							return _F, nil
						end
						local function ci()
							local cj = {
								"AutoKillToggle",
								"AutoStartToggle",
								"AutoRaidToggle",
								"AutoWavesToggle",
								"UseSkillsToggle",
								"StreakDieToggle",
								"AutoEquipWeaponToggle",
								"AutoBuySpinsToggle",
								"BuyBattlepassToggle",
								"ConvertSpinsToggle",
								"AutoEquipBestPerks",
								"WaveRepairHQ",
								"WaveHQUpgrades",
								"WaveBuyPerks",
								"WaveEquipBest",
							}
							for _, ck in _ip(cj) do
								if aH[ck] == _T then
									aH[ck] = _F
									a2(ck)
									bz(ck, _F)
								end
							end
							if type(ba) == "function" then
								_pc(ba)
							end
						end
						local function cj(ck, cl)
							local cm = _ts(ck or "Notify Only")
							bq("Safety", cl, 8)
							if bk.Webhooks and type(bk.Webhooks.reportSafetyAlert) == "function" then
								bk.Webhooks.reportSafetyAlert(cl, "Action: " .. cm)
							end
							if cm == "Pause Farm" then
								ci()
							elseif cm == "Return Lobby" then
								ci()
								if bk.Teleports and type(bk.Teleports.toLobby) == "function" then
									bk.Teleports.toLobby()
								elseif type(a6) == "function" then
									_pc(
										a6,
										"Functions",
										"Teleport",
										"Lobby",
										aH.PrivateServerCode ~= "" and aH.PrivateServerCode or nil
									)
								end
							elseif cm == "Server Hop" then
								ci()
								if bk.Servers and type(bk.Servers.hop) == "function" then
									_tks(bk.Servers.hop)
								end
							elseif cm == "Leave Game" then
								ci()
								if aU then
									_pc(function()
										aU:Kick("[Katalyst Safety] " .. _ts(cl))
									end)
								end
							end
						end
						local function ck(cl, cm)
							if not cl or cl == aU then
								return
							end
							_tks(function()
								if bo() then
									return
								end
								if b2[cl] == nil then
									local ok, cn = _pc(cl.GetRankInGroup, cl, bn)
									b2[cl] = (ok and _tn(cn)) or 0
								end
								if bo() or not cl.Parent then
									return
								end
								if a1("StaffWatchToggle", _T) then
									local cn, co = ch(b2[cl])
									if cn and cm and not b3[cl] then
										b3[cl] = _T
										local cp = _sf("Staff detected (%s): %s [Rank %d]", _ts(co), cl.Name, b2[cl])
										cj(a1("StaffActionDropdown", "Pause Farm"), cp)
									end
								end
							end)
						end
						local function cl()
							local cm = {}
							if not aK then
								return cm
							end
							for _, cn in _ip(aK:GetPlayers()) do
								if cn ~= aU and cn.Parent then
									local co = b2[cn]
									if co ~= nil then
										local cp, cq = ch(co)
										if cp then
											_tin(cm, _sf("%s (%s)", cn.Name, _ts(cq)))
										end
									end
								end
							end
							table.sort(cm)
							return cm
						end
						local function cm(cn)
							if not aK then
								return
							end
							for _, co in _ip(aK:GetPlayers()) do
								if co ~= aU then
									ck(co, cn)
								end
							end
						end
						local function cn(co)
							aH.SafetyHideNameToggle = co == _T
							local cp = a3()
							local cq = cp and cp:FindFirstChildOfClass("Humanoid")
							if cq then
								if co then
									if ca == nil then
										ca = cq.DisplayDistanceType
									end
									_pc(function()
										cq.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
									end)
								else
									_pc(function()
										cq.DisplayDistanceType = ca or Enum.HumanoidDisplayDistanceType.Viewer
									end)
								end
							end
						end
						local function co()
							if cb then
								return _T
							end
							if
								type(hookmetamethod) ~= "function"
								or type(getnamecallmethod) ~= "function"
								or type(checkcaller) ~= "function"
							then
								bq("Safety", "Your executor can't block kicks", 5)
								return _F
							end
							local ok = _pc(function()
								local cp
								cp = hookmetamethod(game, "__namecall", function(self, ...)
									local cq = getnamecallmethod()
									if not checkcaller() and a1("BlockClientKicksToggle", _F) then
										if self == aU and (cq == "Kick" or cq == "kick") then
											bq("Safety", "Blocked a client-side kick attempt", 4)
											return nil
										end
									end
									return cp(self, ...)
								end)
							end)
							if ok then
								cb = _T
							else
								bq("Safety", "Your executor can't block kicks", 5)
							end
							return cb
						end
						local function cp()
							if not aU then
								return nil
							end
							local cq = aU:FindFirstChildOfClass("PlayerGui")
							if not cq then
								return nil
							end
							local cr = cq:FindFirstChild("Interface")
							if cr then
								local c = cr:FindFirstChild("Cursor")
								if c then
									return c
								end
							end
							return cq:FindFirstChild("Cursor", _T)
						end
						local function cq(cr)
							local cs = cp()
							if cs ~= b9 then
								if b_ then
									_pc(function()
										b_:Destroy()
									end)
									b_ = nil
								end
								b9 = cs
							end
							if cr and cs and cs:IsA("GuiObject") then
								if not b_ or not b_.Parent then
									local ct = _iw("UIScale")
									ct.Name = "KatalystHubHidden"
									ct.Scale = 0
									ct.Parent = cs
									b_ = ct
								end
							elseif not cr and b_ then
								_pc(function()
									b_:Destroy()
								end)
								b_ = nil
							end
						end
						local function cr()
							if b7 then
								return
							end
							b7 = _T
							if aN then
								b8 = {
									MouseBehavior = aN.MouseBehavior,
									MouseIconEnabled = aN.MouseIconEnabled,
									MouseIcon = aN.MouseIcon,
								}
							end
						end
						local function cs()
							if not b7 then
								cq(_F)
								return
							end
							b7 = _F
							cq(_F)
							if aN and b8 then
								_pc(function()
									aN.MouseBehavior = b8.MouseBehavior or Enum.MouseBehavior.Default
									aN.MouseIconEnabled = b8.MouseIconEnabled ~= _F
									if b8.MouseIcon ~= nil then
										aN.MouseIcon = b8.MouseIcon
									end
								end)
							end
							b8 = nil
						end
						local function ct()
							if not aS then
								return
							end
							_pc(function()
								aS:CaptureController()
								aS:ClickButton2(_v2(0, 0))
							end)
							if aT and a1("AntiAfk", _F) then
								_pc(function()
									aT:SendMouseMoveEvent(0, 0, game)
								end)
							end
						end
						bu("FreeCursorRender", function()
							if bo() then
								cs()
								return
							end
							if a1("FreeCursorToggle", _F) then
								if not b7 then
									cr()
								end
								if aN then
									if aN.MouseBehavior ~= Enum.MouseBehavior.Default then
										aN.MouseBehavior = Enum.MouseBehavior.Default
									end
									if not aN.MouseIconEnabled then
										aN.MouseIconEnabled = _T
									end
								end
								cq(_T)
							elseif b7 then
								cs()
							end
						end)
						if bi and type(bi.AddGroupbox) == "function" then
							local cu = bi:AddGroupbox("Staff & Anti-Detection", "eye")
							bB(cu, "StaffWatchToggle", {
								Text = "Mod / Staff Detector",
								Description = "Watches group 17347863 ranks in your server",
								Default = _T,
								Callback = function(v)
									aH.StaffWatchToggle = v == _T
									if aH.StaffWatchToggle then
										cm(_T)
									end
								end,
							})
							bD(cu, "StaffRolesDropdown", {
								Text = "Detect Roles",
								Description = "Group roles treated as staff",
								Values = { "Moderators", "Developers", "Helpers", "Testers" },
								Multi = _T,
								Default = aH.StaffRolesDropdown,
								Callback = function(v)
									aH.StaffRolesDropdown = type(v) == "table" and v or {}
								end,
							})
							bD(cu, "StaffActionDropdown", {
								Text = "On Staff / Flag",
								Description = "Action taken when staff or ban flag triggers",
								Values = { "Notify Only", "Pause Farm", "Return Lobby", "Server Hop", "Leave Game" },
								Default = "Pause Farm",
								Callback = function(v)
									aH.StaffActionDropdown = v or "Pause Farm"
								end,
							})
							bB(cu, "BanFlagCheckToggle", {
								Text = "Monitor Account Flag",
								Description = "Watches player attributes for moderation flags",
								Default = _T,
								Callback = function(v)
									aH.BanFlagCheckToggle = v == _T
								end,
							})
							bB(cu, "SafetyHideNameToggle", {
								Text = "Hide Overhead Name",
								Description = "Sets Humanoid DisplayDistanceType to None",
								Default = _F,
								Callback = function(v)
									cn(v)
								end,
							})
							bB(cu, "BlockClientKicksToggle", {
								Text = "Block Client Kicks",
								Description = "Hooks local Player:Kick calls if supported",
								Default = _F,
								Callback = function(v)
									aH.BlockClientKicksToggle = v == _T
									if aH.BlockClientKicksToggle then
										co()
									end
								end,
							})
							bF(cu, {
								Text = "Pause All Farms",
								Description = "Immediately halts every active farm loop",
								Callback = function()
									ci()
									bq("Safety", "Paused all active farm loops", 3)
								end,
							})
							cc = bG(cu, "Staff here: none")
							ce = bG(cu, "Flag: clean")
							cg = bG(cu, "Pace: idle")
						end
						bA("FreeCursorToggle", function(v)
							aH.FreeCursorToggle = v == _T
							if aH.FreeCursorToggle then
								cr()
							else
								cs()
							end
						end)
						bA("AntiAfk", function(v)
							aH.AntiAfk = v == _T
							b5 += 1
							if aH.AntiAfk then
								b6 = os.clock()
								ct()
							end
						end)
						if aK then
							br(
								b1,
								aK.PlayerAdded:Connect(function(cu)
									if not bo() then
										ck(cu, _T)
									end
								end)
							)
							br(
								b1,
								aK.PlayerRemoving:Connect(function(cu)
									b2[cu] = nil
									b3[cu] = nil
								end)
							)
						end
						if aU then
							br(
								b1,
								aU.CharacterAdded:Connect(function()
									if not bo() and a1("SafetyHideNameToggle", _F) then
										task.defer(cn, _T)
									end
								end)
							)
						end
						if a1("StaffWatchToggle", _T) then
							cm(_F)
						end
						local cu = 0
						bt("SafetyMonitor", function()
							local cv = os.clock()
							if (cv - cu) < 1.0 then
								return
							end
							cu = cv
							if a1("AntiAfk", _F) and (cv - b6) >= 60 then
								b6 = cv
								ct()
							end
							local cw = cl()
							local cz = (#cw > 0) and _tcc(cw, ", ") or "none"
							bH(cc, "Staff here: " .. cz)
							local cA = bZ()
							bH(ce, "Flag: " .. cA)
							if cA ~= b4 then
								if cA ~= "clean" and a1("BanFlagCheckToggle", _T) then
									cj(a1("StaffActionDropdown", "Pause Farm"), "Account flagged (" .. cA .. ")")
								end
								b4 = cA
							end
						end)
						bw(function()
							b5 += 1
							bs(b1)
							cs()
							cn(_F)
							table.clear(b2)
							table.clear(b3)
						end)
						bk.Safety = {
							isStaffRank = ch,
							getDetectedStaffNames = cl,
							scanAllPlayersForStaff = cm,
							pauseAllFarms = ci,
							executeSafetyAction = cj,
							applyHideName = cn,
							enableFreeCursor = cr,
							disableFreeCursor = cs,
							pulseAntiAfk = ct,
							getBanMarker = bZ,
							setPaceLabel = function(cv)
								bH(cg, cv)
							end,
						}
					end
					do
						local b1 = {}
						local b2 = _sf("KatalystHub/AOTR/pace_%s.json", _ts(aU and aU.UserId or 0))
						local b3 = {
							session = os.time(),
							runs = {},
							golds = {},
							breakUntil = 0,
							lastBreak = os.time(),
							stopped = _F,
							saved = os.time(),
						}
						local b4 = 0
						if aH.LegitFarmToggle == nil then
							aH.LegitFarmToggle = _F
						end
						if aH.LegitMaxFlySpeed == nil then
							aH.LegitMaxFlySpeed = 120
						end
						if aH.LegitMaxHeight == nil then
							aH.LegitMaxHeight = 160
						end
						if aH.LegitSwingGap == nil then
							aH.LegitSwingGap = 1.05
						end
						if aH.LegitHumanizeToggle == nil then
							aH.LegitHumanizeToggle = _T
						end
						if aH.SafetyMaxRunsHour == nil then
							aH.SafetyMaxRunsHour = 0
						end
						if aH.SafetyMaxGoldHour == nil then
							aH.SafetyMaxGoldHour = 0
						end
						if aH.SafetyBreakEvery == nil then
							aH.SafetyBreakEvery = 0
						end
						if aH.SafetyBreakFor == nil then
							aH.SafetyBreakFor = 5
						end
						if aH.SafetyStopAfter == nil then
							aH.SafetyStopAfter = 0
						end
						if aH.SafetyWaitBefore == nil then
							aH.SafetyWaitBefore = 0
						end
						local function b5()
							if not bK() then
								return
							end
							local ok, b6 = _pc(function()
								if isfile(b2) then
									return readfile(b2)
								end
								return nil
							end)
							if not ok or type(b6) ~= "string" or b6 == "" then
								return
							end
							local b7, b8 = _pc(aR.JSONDecode, aR, b6)
							if b7 and type(b8) == "table" and _tn(b8.saved) then
								if (os.time() - _tn(b8.saved)) < 21600 then
									b3.session = _tn(b8.session) or os.time()
									b3.runs = type(b8.runs) == "table" and b8.runs or {}
									b3.golds = type(b8.golds) == "table" and b8.golds or {}
									b3.breakUntil = _tn(b8.breakUntil) or 0
									b3.lastBreak = _tn(b8.lastBreak) or os.time()
									b3.stopped = b8.stopped == _T
								end
							end
						end
						local function b6()
							if not bK() then
								return
							end
							b3.saved = os.time()
							_pc(function()
								bL("KatalystHub")
								bL("KatalystHub/AOTR")
								writefile(b2, aR:JSONEncode(b3))
							end)
						end
						local function b7(b8)
							for i = #b3.runs, 1, -1 do
								if (b8 - (_tn(b3.runs[i]) or 0)) > 3600 then
									_trm(b3.runs, i)
								end
							end
							for i = #b3.golds, 1, -1 do
								local b9 = b3.golds[i]
								if type(b9) ~= "table" or (b8 - (_tn(b9[1]) or 0)) > 3600 then
									_trm(b3.golds, i)
								end
							end
						end
						local function b8()
							local b9 = bX()
							local b_ = _tn(b9.gold)
							if not b_ then
								return
							end
							local ca = os.time()
							local cb = #b3.golds
							if cb == 0 or (ca - (_tn(b3.golds[cb][1]) or 0)) >= 30 then
								_tin(b3.golds, { ca, b_ })
							end
							b7(ca)
						end
						local function b9()
							if #b3.golds < 2 then
								return 0
							end
							local b_ = _tn(b3.golds[1][2]) or 0
							local ca = _tn(b3.golds[#b3.golds][2]) or 0
							return _mx(0, ca - b_)
						end
						local function b_(ca)
							local cb = os.time()
							b7(cb)
							local cc = _tn(a1("SafetyStopAfter", 0)) or 0
							if cc > 0 and (cb - b3.session) >= (cc * 60) then
								b3.stopped = _T
								return _F, "session limit reached"
							end
							if b3.breakUntil and cb < b3.breakUntil then
								local ce = b3.breakUntil - cb
								return _F, _sf("on break (%s left)", bO(ce, _F))
							end
							local ce = _tn(a1("SafetyBreakEvery", 0)) or 0
							local cg = _mx(1, _tn(a1("SafetyBreakFor", 5)) or 5)
							if ce > 0 and (cb - (b3.lastBreak or cb)) >= (ce * 60) then
								if not ca then
									b3.breakUntil = cb + (cg * 60)
									b3.lastBreak = b3.breakUntil
									b6()
								end
								return _F, _sf("taking %dm break", cg)
							end
							local ch = _tn(a1("SafetyMaxRunsHour", 0)) or 0
							if ch > 0 and #b3.runs >= ch then
								return _F, _sf("hourly run cap (%d/%d)", #b3.runs, ch)
							end
							local ci = _tn(a1("SafetyMaxGoldHour", 0)) or 0
							if ci > 0 and b9() >= ci then
								return _F, _sf("hourly gold cap (%s)", bN(ci))
							end
							local cj = _tn(a1("SafetyWaitBefore", 0)) or 0
							if cj > 0 and os.clock() < b4 then
								return _F, _sf("waiting %ds", math.ceil(b4 - os.clock()))
							end
							return _T, _sf("%d runs this hour", #b3.runs)
						end
						local function ca()
							local cb = os.time()
							_tin(b3.runs, cb)
							local cc = _tn(a1("SafetyWaitBefore", 0)) or 0
							if cc > 0 then
								b4 = os.clock() + cc
							end
							b6()
						end
						local function cb()
							b3.session = os.time()
							b3.runs = {}
							b3.golds = {}
							b3.breakUntil = 0
							b3.lastBreak = os.time()
							b3.stopped = _F
							b4 = 0
							b6()
							bq("Safety", "New session: pace counts reset", 4)
						end
						local function cc()
							if not a1("LegitFarmToggle", _F) then
								return
							end
							if aH.HitAllToggle then
								aH.HitAllToggle = _F
								bz("HitAllToggle", _F)
							end
							local ce = _tn(a1("LegitMaxHeight", 160)) or 160
							if (_tn(aH.FloatHeightSlider) or 250) > ce then
								aH.FloatHeightSlider = ce
								bz("FloatHeightSlider", ce)
							end
							local cg = _tn(a1("LegitMaxFlySpeed", 120)) or 120
							if (_tn(aH.HoverSpeedSlider) or 150) > cg then
								aH.HoverSpeedSlider = cg
								bz("HoverSpeedSlider", cg)
							end
							if aH.MovementModeDropdown ~= "Hover" then
								aH.MovementModeDropdown = "Hover"
								bz("MovementModeDropdown", "Hover")
							end
							if aH.BossDamageSlider and aH.BossDamageSlider > 1 then
								aH.BossDamageSlider = 1
								bz("BossDamageSlider", 1)
							end
							aH.RefillAtTanksOnly = _T
							bz("RefillAtTanksOnly", _T)
							local ch = type(getgenv) == "function" and getgenv().AutoFarmConfig
							if type(ch) == "table" then
								ch.HitAll = _F
								ch.HeightOffset = _mn(_tn(ch.HeightOffset) or ce, ce)
								ch.MoveSpeed = _mn(_tn(ch.MoveSpeed) or cg, cg)
								ch.MovementMode = "Hover"
								local ci = _tn(a1("LegitSwingGap", 1.05)) or 1.05
								local cj = a1("LegitHumanizeToggle", _T) and (0.85 + math.random() * 0.35) or 1
								ch.AttackCooldown = _mx(0.85, ci * cj)
							end
						end
						if bi and type(bi.AddGroupbox) == "function" then
							local ce = bi:AddGroupbox("Pace & Legit Guard", "clock")
							bB(ce, "LegitFarmToggle", {
								Text = "Legit / Safe Farm Mode",
								Description = "Disables Hit All, caps fly speed & height, refills at tanks only",
								Default = _F,
								Callback = function(v)
									aH.LegitFarmToggle = v == _T
									if aH.LegitFarmToggle then
										cc()
									end
								end,
							})
							bC(ce, "LegitMaxFlySpeed", {
								Text = "Max Safe Fly Speed",
								Min = 40,
								Max = 250,
								Default = 120,
								Decimals = 0,
								Suffix = " studs/s",
								Callback = function(v)
									aH.LegitMaxFlySpeed = _tn(v) or 120
								end,
							})
							bC(ce, "LegitMaxHeight", {
								Text = "Max Safe Height",
								Min = 30,
								Max = 300,
								Default = 160,
								Decimals = 0,
								Callback = function(v)
									aH.LegitMaxHeight = _tn(v) or 160
								end,
							})
							bC(ce, "SafetyMaxRunsHour", {
								Text = "Max Runs / Hour",
								Description = "0 = unlimited",
								Min = 0,
								Max = 120,
								Default = 0,
								Decimals = 0,
								Callback = function(v)
									aH.SafetyMaxRunsHour = _tn(v) or 0
								end,
							})
							bC(ce, "SafetyBreakEvery", {
								Text = "Break Every (min)",
								Description = "0 = never",
								Min = 0,
								Max = 240,
								Default = 0,
								Decimals = 0,
								Callback = function(v)
									aH.SafetyBreakEvery = _tn(v) or 0
								end,
							})
							bC(ce, "SafetyBreakFor", {
								Text = "Break Duration (min)",
								Min = 1,
								Max = 60,
								Default = 5,
								Decimals = 0,
								Callback = function(v)
									aH.SafetyBreakFor = _tn(v) or 5
								end,
							})
							bC(ce, "SafetyStopAfter", {
								Text = "Stop Farm After (min)",
								Description = "0 = unlimited",
								Min = 0,
								Max = 600,
								Default = 0,
								Decimals = 0,
								Callback = function(v)
									aH.SafetyStopAfter = _tn(v) or 0
								end,
							})
							bF(
								ce,
								{
									Text = "Reset Session Pace",
									Description = "Clears hourly run/gold counters and break timers",
									Callback = cb,
								}
							)
						end
						b5()
						local ce = 0
						local cg = 0
						bt("PaceAndLegitGuard", function()
							local ch = os.clock()
							if (ch - ce) < 1.0 then
								return
							end
							ce = ch
							cc()
							b8()
							local ok, ci = b_(_T)
							if bk.Safety and type(bk.Safety.setPaceLabel) == "function" then
								bk.Safety.setPaceLabel("Pace: " .. _ts(ci))
							end
							if not ok and b3.stopped then
								if bk.Safety and type(bk.Safety.pauseAllFarms) == "function" then
									bk.Safety.pauseAllFarms()
								end
							end
							if (ch - cg) >= 120 then
								cg = ch
								b6()
							end
						end)
						bw(function()
							bs(b1)
							b6()
						end)
						bk.Pace = {
							canStartNextRun = b_,
							recordRunCompleted = ca,
							resetSessionPace = cb,
							getHourlyGoldEarned = b9,
							getRunsThisHour = function()
								b7(os.time())
								return #b3.runs
							end,
						}
					end
					do
						local b1 = "KatalystHub/AOTR/noreload.txt"
						local b2 = {}
						local b3 = nil
						local b4 = nil
						if aH.ServerHopMode == nil then
							aH.ServerHopMode = "Smallest"
						end
						if aH.ServerPick == nil then
							aH.ServerPick = ""
						end
						if aH.QueueOnTeleport == nil then
							aH.QueueOnTeleport = _T
						end
						if aH.LoaderScript == nil then
							aH.LoaderScript = ""
						end
						local function b5(b6)
							local b7 = (b6 == "Desc" or b6 == "Asc") and b6 or "Asc"
							local b8 = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								b7
							)
							local b9 = nil
							local b_ = bI()
							if type(b_) == "function" then
								local ok, ca = _pc(b_, { Url = b8, Method = "GET" })
								if ok and type(ca) == "table" and type(ca.Body) == "string" then
									b9 = ca.Body
								end
							end
							if not b9 then
								local ok, ca = _pc(game.HttpGet, game, b8)
								if ok and type(ca) == "string" then
									b9 = ca
								end
							end
							if type(b9) ~= "string" or b9 == "" then
								return {}
							end
							local ca, cb = _pc(aR.JSONDecode, aR, b9)
							if not ca or type(cb) ~= "table" or type(cb.data) ~= "table" then
								return {}
							end
							local cc = {}
							for _, ce in _ip(cb.data) do
								if type(ce) == "table" and type(ce.id) == "string" and ce.id ~= game.JobId then
									local cg = _tn(ce.playing) or 0
									local ch = _tn(ce.maxPlayers) or 100
									if cg < ch then
										_tin(cc, ce)
									end
								end
							end
							return cc
						end
						local function b6(b7, b8)
							if not aQ or not aU then
								bq("Server", "TeleportService unavailable", 3)
								return _F
							end
							local ok, b9 = _pc(aQ.TeleportToPlaceInstance, aQ, b7, b8, aU)
							if not ok then
								bq("Server", "Couldn't join that server: " .. _ts(b9), 4)
								return _F
							end
							return _T
						end
						local function b7(b8)
							local b9 = b8 or a1("ServerHopMode", "Smallest")
							local b_ = (b9 == "Fullest") and "Desc" or "Asc"
							local ca = b5(b_)
							if #ca == 0 then
								bq("Server Hop", "No other open server found", 4)
								return _F
							end
							if b9 == "Lowest Ping" then
								table.sort(ca, function(a, b)
									return (_tn(a.ping) or 9999) < (_tn(b.ping) or 9999)
								end)
							elseif b9 == "Fullest" then
								table.sort(ca, function(a, b)
									return (_tn(a.playing) or 0) > (_tn(b.playing) or 0)
								end)
							else
								table.sort(ca, function(a, b)
									return (_tn(a.playing) or 999) < (_tn(b.playing) or 999)
								end)
							end
							local cb = ca[1]
							if cb and cb.id then
								bq(
									"Server Hop",
									_sf(
										"Hopping (%s): %d/%d players",
										b9,
										_tn(cb.playing) or 0,
										_tn(cb.maxPlayers) or 0
									),
									4
								)
								return b6(game.PlaceId, cb.id)
							end
							return _F
						end
						local function b8()
							local b9 = a1("ServerHopMode", "Smallest")
							local b_ = (b9 == "Fullest") and "Desc" or "Asc"
							local ca = b5(b_)
							table.clear(b2)
							local cb = {}
							for cc, ce in _ip(ca) do
								local cg = ce.ping and (_ts(ce.ping) .. " ms") or ""
								local ch =
									_sf("#%d  %d/%d players  %s", cc, _tn(ce.playing) or 0, _tn(ce.maxPlayers) or 0, cg)
								_tin(cb, ch)
								b2[ch] = ce.id
							end
							if #cb == 0 then
								cb[1] = "No other servers"
							end
							if b3 and type(b3.SetValues) == "function" then
								_pc(b3.SetValues, b3, cb)
								if type(b3.SetValue) == "function" then
									_pc(b3.SetValue, b3, cb[1])
								end
							end
							bq("Servers", _sf("Found %d servers", #ca), 3)
							return cb
						end
						local function b9()
							local b_ = a1("QueueOnTeleport", _T)
							local ca = bM(a1("LoaderScript", ""))
							if b_ then
								if bK() and type(delfile) == "function" then
									_pc(function()
										if isfile(b1) then
											delfile(b1)
										end
									end)
								end
								if ca == "" then
									return
								end
								local cb = bJ()
								if type(cb) == "function" and b4 ~= ca then
									if type(getgenv) == "function" then
										getgenv().ZeroHubAOTR_Loader = ca
									end
									local cc = _sf("getgenv().KatalystHubAOTR_Loader = %q\n%s", ca, ca)
									local ok = _pc(cb, cc)
									if ok then
										b4 = ca
									end
								end
							else
								if bK() then
									_pc(function()
										bL("KatalystHub")
										bL("KatalystHub/AOTR")
										writefile(b1, "Reload After Teleport is off")
									end)
								end
								if type(getgenv) == "function" then
									getgenv().ZeroHubAOTR_Loader = nil
								end
								b4 = nil
							end
						end
						if bi and type(bi.AddGroupbox) == "function" then
							local b_ = bi:AddGroupbox("Server Browser & Teleport", "server")
							bD(b_, "ServerHopMode", {
								Text = "Hop To",
								Description = "Target server preference for Server Hop",
								Values = { "Smallest", "Fullest", "Lowest Ping" },
								Default = "Smallest",
								Callback = function(v)
									aH.ServerHopMode = v or "Smallest"
								end,
							})
							b3 = bD(b_, "ServerPick", {
								Text = "Server List",
								Description = "Click Refresh Servers to populate",
								Values = { "Click Refresh" },
								Default = "Click Refresh",
								Callback = function(v)
									aH.ServerPick = _ts(v or "")
								end,
							})
							bF(b_, {
								Text = "Refresh Servers",
								Description = "Loads public servers for this place",
								Callback = function()
									_tks(b8)
								end,
							})
							bF(b_, {
								Text = "Join Selected Server",
								Description = "Teleports to the server picked above",
								Callback = function()
									local ca = a1("ServerPick", "")
									local cb = b2[ca]
									if cb then
										b6(game.PlaceId, cb)
									else
										bq("Server", "Pick a refreshed server first", 3)
									end
								end,
							})
							bF(b_, {
								Text = "Smart Server Hop",
								Description = "Hops using the Hop To preference above",
								Callback = function()
									_tks(b7)
								end,
							})
							bF(b_, {
								Text = "Copy Job ID",
								Description = "Copies current server JobId to clipboard",
								Callback = function()
									if type(setclipboard) == "function" then
										local ok = _pc(setclipboard, game.JobId)
										bq("Server", ok and "Job ID copied" or "Couldn't copy Job ID", 3)
									else
										bq("Server", "Clipboard API unavailable", 3)
									end
								end,
							})
							bF(b_, {
								Text = "Copy Server Link",
								Description = "Copies Roblox deep-join URL to clipboard",
								Callback = function()
									if type(setclipboard) == "function" then
										local ca = _sf(
											"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
											game.PlaceId,
											game.JobId
										)
										_pc(setclipboard, ca)
										bq("Server", "Server link copied", 3)
									else
										bq("Server", "Clipboard API unavailable", 3)
									end
								end,
							})
							bE(b_, "LoaderScript", {
								Text = "Loader Script",
								Description = "Your Katalyst loader for auto-reload",
								Default = "",
								Placeholder = "loadstring(game:HttpGet(...))()",
								Callback = function(v)
									aH.LoaderScript = _ts(v or "")
									b9()
								end,
							})
							bB(b_, "QueueOnTeleport", {
								Text = "Reload After Teleport",
								Description = "Queues the hub loader across teleports",
								Default = _T,
								Callback = function(v)
									aH.QueueOnTeleport = v == _T
									b9()
								end,
							})
						end
						bk.Servers = { fetch = b5, refresh = b8, join = b6, hop = b7, syncQueueOnTeleport = b9 }
					end
					do
						local b1 = {}
						local b2 = {
							On = { Effects = _F, Textures = _F, Materials = _F, Shadows = _F, Fog = _F },
							Saved = { Effects = {}, Textures = {}, Materials = {}, Shadows = {}, Fog = {} },
							Watch = { Effects = {}, Textures = {}, Materials = {}, Shadows = {}, Fog = {} },
							DescendantConn = nil,
							LightingConn = nil,
							OldShadows = nil,
							OldFogStart = nil,
							OldFogEnd = nil,
							OldQualityLevel = nil,
							OldVolume = nil,
							CapSet = _F,
							CapBefore = 60,
							LowQualityActive = _F,
							AudioMuted = _F,
							WindowFocused = _T,
							MeasuredFps = 60,
							MeasuringFps = _F,
						}
						local b3 = nil
						if aH.LowQualityToggle == nil then
							aH.LowQualityToggle = _F
						end
						if aH.HideTexturesToggle == nil then
							aH.HideTexturesToggle = _F
						end
						if aH.LowMaterialsToggle == nil then
							aH.LowMaterialsToggle = _F
						end
						if aH.RemoveFogToggle == nil then
							aH.RemoveFogToggle = _F
						end
						if aH.MuteAudioToggle == nil then
							aH.MuteAudioToggle = _F
						end
						if aH.BgFpsCapToggle == nil then
							aH.BgFpsCapToggle = _F
						end
						if aH.BgFpsCapSlider == nil then
							aH.BgFpsCapSlider = 15
						end
						if aH.BgDisable3DToggle == nil then
							aH.BgDisable3DToggle = _F
						end
						local function b4(b5)
							return b5:IsA("ParticleEmitter")
								or b5:IsA("Trail")
								or b5:IsA("Beam")
								or b5:IsA("Smoke")
								or b5:IsA("Fire")
								or b5:IsA("Sparkles")
						end
						local function b5(b6)
							return b6:IsA("Decal") or b6:IsA("Texture")
						end
						local function b6(b7)
							return b7:IsA("BasePart") and not b7:IsA("Terrain")
						end
						local function b7(b8)
							return b8:IsA("BasePart")
						end
						local function b8(b9)
							return b9:IsA("Atmosphere") or b9:IsA("Clouds")
						end
						local b9 = {
							Effects = { match = b4, skipSelf = _T, props = { Enabled = _F }, watch = "Enabled" },
							Textures = { match = b5, skipSelf = _T, props = { Transparency = 1 }, watch = "Transparency" },
							Materials = {
								match = b6,
								skipSelf = _T,
								props = { Material = Enum.Material.SmoothPlastic, Reflectance = 0 },
								watch = "Material",
							},
							Shadows = { match = b7, skipSelf = _T, props = { CastShadow = _F }, watch = nil },
							Fog = {
								match = function(b_)
									return b8(b_)
								end,
								skipSelf = _F,
								props = {},
								watch = nil,
							},
						}
						local function b_(ca, cb)
							if not b2.On[ca] or not cb or not cb.Parent then
								return
							end
							local cc = b9[ca]
							if not cc then
								return
							end
							if cc.skipSelf and b0(cb) then
								return
							end
							if not cc.match(cb) then
								return
							end
							local ce = b2.Saved[ca]
							local cg = b2.Watch[ca]
							if ca == "Fog" then
								if ce[cb] == nil then
									if cb:IsA("Atmosphere") then
										ce[cb] = { Density = cb.Density, Haze = cb.Haze, Glare = cb.Glare }
									elseif cb:IsA("Clouds") then
										ce[cb] = { Enabled = cb.Enabled }
									end
								end
								_pc(function()
									if cb:IsA("Atmosphere") then
										cb.Density = 0
										cb.Haze = 0
										cb.Glare = 0
									elseif cb:IsA("Clouds") then
										cb.Enabled = _F
									end
								end)
								return
							end
							if ce[cb] == nil then
								local ch = {}
								for ci in _pr(cc.props) do
									local ok, cj = _pc(function()
										return cb[ci]
									end)
									if ok then
										ch[ci] = cj
									end
								end
								ce[cb] = ch
								if cc.watch and not cg[cb] then
									local ci, cj = _pc(cb.GetPropertyChangedSignal, cb, cc.watch)
									if ci and cj then
										cg[cb] = cj:Connect(function()
											if b2.On[ca] and not bo() then
												_pc(function()
													cb[cc.watch] = cc.props[cc.watch]
												end)
											end
										end)
									end
								end
							end
							for ch, ci in _pr(cc.props) do
								_pc(function()
									cb[ch] = ci
								end)
							end
						end
						local function ca(cb)
							b2.On[cb] = _F
							local cc = b2.Watch[cb]
							if type(cc) == "table" then
								for _, ce in _pr(cc) do
									if ce then
										_pc(function()
											ce:Disconnect()
										end)
									end
								end
								b2.Watch[cb] = {}
							end
							local ce = b2.Saved[cb]
							if type(ce) == "table" then
								for cg, ch in _pr(ce) do
									if _tf(cg) == "Instance" and cg.Parent and type(ch) == "table" then
										for ci, cj in _pr(ch) do
											_pc(function()
												cg[ci] = cj
											end)
										end
									end
								end
								b2.Saved[cb] = {}
							end
						end
						local function cb()
							for _, cc in _pr(b2.On) do
								if cc then
									return _T
								end
							end
							return _F
						end
						local function cc()
							if not cb() then
								if b2.DescendantConn then
									_pc(function()
										b2.DescendantConn:Disconnect()
									end)
									b2.DescendantConn = nil
								end
								if b2.LightingConn then
									_pc(function()
										b2.LightingConn:Disconnect()
									end)
									b2.LightingConn = nil
								end
								return
							end
							if not b2.DescendantConn then
								b2.DescendantConn = workspace.DescendantAdded:Connect(function(ce)
									if bo() then
										return
									end
									for cg, ch in _pr(b2.On) do
										if ch then
											b_(cg, ce)
										end
									end
								end)
							end
							if not b2.LightingConn and aP then
								b2.LightingConn = aP.ChildAdded:Connect(function(ce)
									if bo() then
										return
									end
									if b2.On.Fog then
										b_("Fog", ce)
									end
									if b2.On.Shadows and ce:IsA("PostEffect") then
										aJ.DisabledEffects = aJ.DisabledEffects or {}
										if aJ.DisabledEffects[ce] == nil then
											aJ.DisabledEffects[ce] = ce.Enabled
										end
										_pc(function()
											ce.Enabled = _F
										end)
									end
								end)
							end
						end
						local function ce(cg)
							if b2.On[cg] then
								return
							end
							b2.On[cg] = _T
							cc()
							_tks(function()
								local ch = workspace:GetDescendants()
								for ci, cj in _ip(ch) do
									if not b2.On[cg] or bo() then
										return
									end
									b_(cg, cj)
									if ci % 350 == 0 then
										_tkw()
									end
								end
								if cg == "Fog" and aP then
									for _, ci in _ip(aP:GetChildren()) do
										if not b2.On[cg] or bo() then
											return
										end
										b_("Fog", ci)
									end
								end
							end)
						end
						local function cg(ch)
							aH.RemoveFogToggle = ch == _T
							if ch then
								if aP then
									if b2.OldFogStart == nil then
										b2.OldFogStart = aP.FogStart
									end
									if b2.OldFogEnd == nil then
										b2.OldFogEnd = aP.FogEnd
									end
									_pc(function()
										aP.FogStart = 1e6
										aP.FogEnd = 1e6
									end)
								end
								ce("Fog")
							else
								ca("Fog")
								if aP then
									if b2.OldFogStart ~= nil then
										_pc(function()
											aP.FogStart = b2.OldFogStart
										end)
										b2.OldFogStart = nil
									end
									if b2.OldFogEnd ~= nil then
										_pc(function()
											aP.FogEnd = b2.OldFogEnd
										end)
										b2.OldFogEnd = nil
									end
								end
								cc()
							end
						end
						local function ch(ci)
							aH.NoShadowsToggle = ci == _T
							if ci then
								if aP then
									if b2.OldShadows == nil then
										b2.OldShadows = aP.GlobalShadows
									end
									_pc(function()
										aP.GlobalShadows = _F
									end)
									aJ.DisabledEffects = aJ.DisabledEffects or {}
									for _, cj in _ip(aP:GetChildren()) do
										if cj:IsA("PostEffect") then
											if aJ.DisabledEffects[cj] == nil then
												aJ.DisabledEffects[cj] = cj.Enabled
											end
											_pc(function()
												cj.Enabled = _F
											end)
										end
									end
								end
								ce("Shadows")
							else
								ca("Shadows")
								if aP and b2.OldShadows ~= nil then
									_pc(function()
										aP.GlobalShadows = b2.OldShadows
									end)
									b2.OldShadows = nil
								end
								if aJ and type(aJ.DisabledEffects) == "table" then
									for cj, ck in _pr(aJ.DisabledEffects) do
										if _tf(cj) == "Instance" and cj.Parent then
											_pc(function()
												cj.Enabled = ck
											end)
										end
									end
									table.clear(aJ.DisabledEffects)
								end
								cc()
							end
						end
						local function ci(cj)
							aH.LowQualityToggle = cj == _T
							local ck, cl = _pc(function()
								return UserSettings():GetService("UserGameSettings")
							end)
							if cj then
								if not b2.LowQualityActive then
									b2.LowQualityActive = _T
									if ck and cl then
										_pc(function()
											if b2.OldQualityLevel == nil then
												b2.OldQualityLevel = cl.SavedQualityLevel
											end
											cl.SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel1
										end)
									end
									if aP then
										if b2.OldShadows == nil then
											b2.OldShadows = aP.GlobalShadows
										end
										_pc(function()
											aP.GlobalShadows = _F
										end)
									end
								end
							elseif b2.LowQualityActive then
								b2.LowQualityActive = _F
								if ck and cl and b2.OldQualityLevel ~= nil then
									_pc(function()
										cl.SavedQualityLevel = b2.OldQualityLevel
									end)
									b2.OldQualityLevel = nil
								end
								if aP and not a1("NoShadowsToggle", _F) and b2.OldShadows ~= nil then
									_pc(function()
										aP.GlobalShadows = b2.OldShadows
									end)
									b2.OldShadows = nil
								end
							end
						end
						local function cj(ck)
							aH.MuteAudioToggle = ck == _T
							local cl, cm = _pc(function()
								return UserSettings():GetService("UserGameSettings")
							end)
							if ck then
								if not b2.AudioMuted then
									b2.AudioMuted = _T
									if cl and cm then
										_pc(function()
											if b2.OldVolume == nil then
												b2.OldVolume = cm.MasterVolume
											end
											cm.MasterVolume = 0
										end)
									end
								end
							elseif b2.AudioMuted then
								b2.AudioMuted = _F
								if cl and cm and b2.OldVolume ~= nil then
									_pc(function()
										cm.MasterVolume = b2.OldVolume
									end)
									b2.OldVolume = nil
								end
							end
						end
						local function ck()
							if bo() then
								return
							end
							if b2.WindowFocused then
								local cl = not a1("Disable3DRendering", _F)
								_pc(function()
									aM:Set3dRenderingEnabled(cl)
								end)
								if type(setfpscap) == "function" then
									if a1("FpsCapToggle", _F) then
										b2.CapSet = _T
										_pc(setfpscap, _tn(a1("FpsCapSlider", 60)) or 60)
									elseif b2.CapSet then
										b2.CapSet = _F
										_pc(setfpscap, b2.CapBefore or 60)
									end
								end
							else
								if a1("BgDisable3DToggle", _F) then
									_pc(function()
										aM:Set3dRenderingEnabled(_F)
									end)
								end
								if a1("BgFpsCapToggle", _F) and type(setfpscap) == "function" then
									b2.CapSet = _T
									_pc(setfpscap, _mx(5, _tn(a1("BgFpsCapSlider", 15)) or 15))
								end
							end
						end
						local function cl(cm)
							if not cm or not cm.Parent then
								return
							end
							if b4(cm) then
								_pc(function()
									cm.Enabled = _F
								end)
							elseif cm:IsA("Sound") and cm.Name:lower():find("death") then
								_pc(function()
									cm.Volume = 0
								end)
							end
						end
						local function cm()
							local cn = workspace:FindFirstChild("Titans")
							if cn then
								for _, t in _ip(cn:GetChildren()) do
									local co = t:FindFirstChildOfClass("Humanoid")
									if co and co.Health <= 0 then
										for _, d in _ip(t:GetDescendants()) do
											cl(d)
										end
									else
										for _, d in _ip(t:GetDescendants()) do
											if b4(d) then
												_pc(function()
													d.Enabled = _F
												end)
											end
										end
									end
								end
							end
							local co = workspace:FindFirstChild("Debris")
							if co then
								for _, cp in _ip(co:GetChildren()) do
									_pc(cp.Destroy, cp)
								end
							end
							local cp = a3()
							if cp then
								local cq = cp:FindFirstChild("Nimrunbt")
								if cq then
									for _, cr in _ip(cq:GetChildren()) do
										_pc(cr.Destroy, cr)
									end
								end
							end
						end
						local function cn()
							if b2.MeasuringFps or bo() or not aM then
								return
							end
							b2.MeasuringFps = _T
							_tks(function()
								local co = os.clock()
								for _ = 1, 5 do
									if bo() then
										b2.MeasuringFps = _F
										return
									end
									aM.RenderStepped:Wait()
								end
								local dt = os.clock() - co
								if dt > 0 then
									b2.MeasuredFps = _mf(5 / dt + 0.5)
								end
								b2.MeasuringFps = _F
								bH(
									b3,
									_sf(
										"FPS: %d | Window: %s",
										b2.MeasuredFps,
										b2.WindowFocused and "Focused" or "Unfocused"
									)
								)
							end)
						end
						local function co()
							for cp in _pr(b9) do
								ca(cp)
							end
							if b2.DescendantConn then
								_pc(function()
									b2.DescendantConn:Disconnect()
								end)
								b2.DescendantConn = nil
							end
							if b2.LightingConn then
								_pc(function()
									b2.LightingConn:Disconnect()
								end)
								b2.LightingConn = nil
							end
							ci(_F)
							cj(_F)
							cg(_F)
							ch(_F)
							_pc(function()
								aM:Set3dRenderingEnabled(_T)
							end)
							if b2.CapSet and type(setfpscap) == "function" then
								_pc(setfpscap, b2.CapBefore or 60)
								b2.CapSet = _F
							end
						end
						if bj and type(bj.AddGroupbox) == "function" then
							local cp = bj:AddGroupbox("Graphics & World", "sparkles")
							bB(
								cp,
								"LowQualityToggle",
								{
									Text = "Low Graphics Quality",
									Description = "Drops Roblox quality level to minimum",
									Default = _F,
									Callback = ci,
								}
							)
							bB(
								cp,
								"RemoveFogToggle",
								{
									Text = "Remove Fog & Atmosphere",
									Description = "Clears Lighting fog, Atmosphere haze, and clouds",
									Default = _F,
									Callback = cg,
								}
							)
							bB(cp, "HideTexturesToggle", {
								Text = "Hide Textures",
								Description = "Hides Decals and Textures across the map",
								Default = _F,
								Callback = function(v)
									aH.HideTexturesToggle = v == _T
									if aH.HideTexturesToggle then
										ce("Textures")
									else
										ca("Textures")
										cc()
									end
								end,
							})
							bB(cp, "LowMaterialsToggle", {
								Text = "Plain Materials",
								Description = "Sets parts to SmoothPlastic and zero reflectance",
								Default = _F,
								Callback = function(v)
									aH.LowMaterialsToggle = v == _T
									if aH.LowMaterialsToggle then
										ce("Materials")
									else
										ca("Materials")
										cc()
									end
								end,
							})
							bB(
								cp,
								"MuteAudioToggle",
								{
									Text = "Mute Game Audio",
									Description = "Sets MasterVolume to 0 while enabled",
									Default = _F,
									Callback = cj,
								}
							)
							local cq = bj:AddGroupbox("Background & FPS", "cpu")
							bB(cq, "BgFpsCapToggle", {
								Text = "Cap FPS When Unfocused",
								Description = "Lowers FPS cap while Roblox is in the background",
								Default = _F,
								Callback = function(v)
									aH.BgFpsCapToggle = v == _T
									ck()
								end,
							})
							bC(cq, "BgFpsCapSlider", {
								Text = "Background FPS Cap",
								Min = 5,
								Max = 60,
								Default = 15,
								Decimals = 0,
								Callback = function(v)
									aH.BgFpsCapSlider = _tn(v) or 15
									ck()
								end,
							})
							bB(cq, "BgDisable3DToggle", {
								Text = "Disable 3D Unfocused",
								Description = "Turns off 3D rendering whenever window loses focus",
								Default = _F,
								Callback = function(v)
									aH.BgDisable3DToggle = v == _T
									ck()
								end,
							})
							bF(cq, {
								Text = "Clear Debris & Ragdolls Now",
								Description = "Clears workspace Debris and dead titan particles",
								Callback = function()
									cm()
									bq("Performance", "Cleared debris and effects", 2)
								end,
							})
							b3 = bG(cq, "FPS: 60 | Window: Focused")
						end
						bA("HideEffectsToggle", function(v)
							aH.HideEffectsToggle = v == _T
							if aH.HideEffectsToggle then
								ce("Effects")
							else
								ca("Effects")
								cc()
							end
						end)
						bA("NoShadowsToggle", function(v)
							ch(v == _T)
						end)
						bA("Disable3DRendering", function()
							ck()
						end)
						bA("FpsCapToggle", function()
							ck()
						end)
						bA("FpsCapSlider", function()
							ck()
						end)
						if aN then
							br(
								b1,
								aN.WindowFocused:Connect(function()
									b2.WindowFocused = _T
									ck()
								end)
							)
							br(
								b1,
								aN.WindowFocusReleased:Connect(function()
									b2.WindowFocused = _F
									ck()
								end)
							)
						end
						local cp = workspace:FindFirstChild("Titans")
						if cp then
							br(
								b1,
								cp.ChildAdded:Connect(function(cq)
									if not bo() and a1("NoTitanLagToggle", _F) then
										task.defer(function()
											if cq and cq.Parent then
												for _, d in _ip(cq:GetDescendants()) do
													cl(d)
												end
											end
										end)
									end
								end)
							)
						end
						local cq = 0
						local cr = 0
						local cs = 0
						bt("PerformanceMonitor", function()
							local ct = os.clock()
							if a1("NoTitanLagToggle", _F) and (ct - cq) >= 1.5 then
								cq = ct
								cm()
							end
							if (ct - cs) >= 3.0 then
								cs = ct
								cn()
							end
							if (ct - cr) >= 30.0 then
								cr = ct
								for cu, cv in _pr(b2.Saved) do
									local cw = b2.Watch[cu]
									for cz in _pr(cv) do
										if _tf(cz) ~= "Instance" or not cz:IsDescendantOf(game) then
											cv[cz] = nil
											if cw and cw[cz] then
												_pc(function()
													cw[cz]:Disconnect()
												end)
												cw[cz] = nil
											end
										end
									end
								end
							end
						end)
						bw(function()
							bs(b1)
							co()
						end)
						bk.Perf = {
							enableCategory = ce,
							restoreCategory = ca,
							restoreAll = co,
							applyLowQuality = ci,
							applyRemoveFog = cg,
							applyShadows = ch,
							applyMuteAudio = cj,
							sweepTitanDebris = cm,
							getFps = function()
								return b2.MeasuredFps
							end,
						}
					end
					do
						local b1 = {}
						local b2 = {}
						local b3 = {}
						local b4 = {}
						local b5 = {}
						local b6 = {}
						local b7 = 0
						local b8 = {}
						local b9 = _cr(255, 110, 90)
						local b_ = _cr(255, 200, 60)
						local ca = _cr(90, 255, 150)
						local cb = _cr(255, 70, 110)
						local cc = _cr(115, 200, 255)
						local ce = _cr(255, 65, 65)
						local cg = _cr(80, 235, 255)
						local ch = _cr(255, 165, 65)
						local ci = _cr(205, 130, 255)
						if aH.EspMasterToggle == nil then
							aH.EspMasterToggle = _F
						end
						if aH.EspTitansToggle == nil then
							aH.EspTitansToggle = _T
						end
						if aH.EspNapeToggle == nil then
							aH.EspNapeToggle = _T
						end
						if aH.EspShiftersToggle == nil then
							aH.EspShiftersToggle = _T
						end
						if aH.EspPlayersToggle == nil then
							aH.EspPlayersToggle = _F
						end
						if aH.EspObjectivesToggle == nil then
							aH.EspObjectivesToggle = _F
						end
						if aH.EspTracersToggle == nil then
							aH.EspTracersToggle = _F
						end
						if aH.EspHighlightToggle == nil then
							aH.EspHighlightToggle = _T
						end
						if aH.EspHealthBarToggle == nil then
							aH.EspHealthBarToggle = _T
						end
						if aH.EspMaxDistSlider == nil then
							aH.EspMaxDistSlider = 2000
						end
						local function cj()
							if type(Drawing) ~= "table" and type(Drawing) ~= "userdata" then
								return _F
							end
							local ok, fn = _pc(function()
								return Drawing.new
							end)
							return ok and type(fn) == "function"
						end
						local ck = cj()
						local function cl(cm, cn)
							if not ck then
								return nil
							end
							local ok, co = _pc(Drawing.new, cm)
							if not ok or not co then
								return nil
							end
							if type(cn) == "table" then
								for k, v in _pr(cn) do
									_pc(function()
										co[k] = v
									end)
								end
							end
							return co
						end
						local function cm(cn)
							if not cn then
								return
							end
							_pc(function()
								cn.Visible = _F
							end)
							_pc(function()
								if type(cn.Remove) == "function" then
									cn:Remove()
								elseif type(cn.Destroy) == "function" then
									cn:Destroy()
								end
							end)
						end
						local function cn(co, cp)
							if co then
								_pc(function()
									co.Visible = cp
								end)
							end
						end
						local function co(cp)
							local hl = b5[cp]
							if hl then
								b5[cp] = nil
								_pc(function()
									hl:Destroy()
								end)
							end
						end
						local function cp(cq, cr, cs)
							if not cq or not cq.Parent then
								return nil
							end
							local hl = b5[cq]
							if not hl or not hl.Parent then
								hl = _iw("Highlight")
								hl.Name = "KatalystHubESP_HL"
								hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
								hl.FillTransparency = 0.72
								hl.OutlineTransparency = 0.15
								hl.Adornee = cq
								hl.Parent = aZ or cq
								b5[cq] = hl
							end
							_pc(function()
								hl.FillColor = cr
								hl.OutlineColor = cs or _cn(1, 1, 1)
								hl.Enabled = _T
							end)
							return hl
						end
						local function cq(cr)
							local bb = b6[cr]
							if bb then
								b6[cr] = nil
								_pc(function()
									bb:Destroy()
								end)
							end
						end
						local function cr(cs, ct, cu)
							if not cs or not cs.Parent then
								return nil
							end
							local bb = b6[cs]
							if not bb or not bb.Parent then
								bb = _iw("BillboardGui")
								bb.Name = "KatalystHubESP_BB"
								bb.AlwaysOnTop = _T
								bb.Size = _uo(180, 36)
								bb.StudsOffset = _vn(0, 3, 0)
								bb.Adornee = cs
								local cv = _iw("TextLabel")
								cv.Name = "Label"
								cv.BackgroundTransparency = 1
								cv.Size = _us(1, 1)
								cv.Font = Enum.Font.GothamBold
								cv.TextSize = 13
								cv.TextStrokeTransparency = 0.35
								cv.Parent = bb
								bb.Parent = aZ or cs
								b6[cs] = bb
							end
							local cv = bb:FindFirstChild("Label")
							if cv and cv:IsA("TextLabel") then
								cv.Text = ct
								cv.TextColor3 = cu
							end
							bb.Enabled = _T
							return bb
						end
						local function cs(ct)
							if b2[ct] then
								return b2[ct]
							end
							local cu = {
								frame = cl("Square", { Visible = _F, Thickness = 1.5, Filled = _F, Color = b9 }),
								frameOutline = cl(
									"Square",
									{ Visible = _F, Thickness = 3, Filled = _F, Color = _cn(0, 0, 0) }
								),
								hpBg = cl("Line", { Visible = _F, Thickness = 4, Color = _cn(0, 0, 0) }),
								hpFill = cl("Line", { Visible = _F, Thickness = 2, Color = _cr(90, 255, 110) }),
								label = cl("Text", { Visible = _F, Size = 14, Center = _T, Outline = _T, Color = b9 }),
								napeCircle = cl(
									"Circle",
									{ Visible = _F, Thickness = 2, NumSides = 18, Radius = 7, Filled = _F, Color = ca }
								),
								napeLabel = cl(
									"Text",
									{ Visible = _F, Size = 12, Center = _T, Outline = _T, Color = ca }
								),
								tracer = cl("Line", { Visible = _F, Thickness = 1.2, Color = b9 }),
							}
							b2[ct] = cu
							return cu
						end
						local function ct(cu)
							if not cu then
								return
							end
							cn(cu.frame, _F)
							cn(cu.frameOutline, _F)
							cn(cu.hpBg, _F)
							cn(cu.hpFill, _F)
							cn(cu.label, _F)
							cn(cu.napeCircle, _F)
							cn(cu.napeLabel, _F)
							cn(cu.tracer, _F)
						end
						local function cu(cv)
							local cw = b2[cv]
							if cw then
								b2[cv] = nil
								cm(cw.frame)
								cm(cw.frameOutline)
								cm(cw.hpBg)
								cm(cw.hpFill)
								cm(cw.label)
								cm(cw.napeCircle)
								cm(cw.napeLabel)
								cm(cw.tracer)
							end
							co(cv)
							cq(cv)
						end
						local function cv(cw)
							if b3[cw] then
								return b3[cw]
							end
							local cz = {
								frame = cl("Square", { Visible = _F, Thickness = 1.5, Filled = _F, Color = cc }),
								label = cl("Text", { Visible = _F, Size = 13, Center = _T, Outline = _T, Color = cc }),
								tracer = cl("Line", { Visible = _F, Thickness = 1, Color = cc }),
							}
							b3[cw] = cz
							return cz
						end
						local function cw(cz)
							if not cz then
								return
							end
							cn(cz.frame, _F)
							cn(cz.label, _F)
							cn(cz.tracer, _F)
						end
						local function cz(cA)
							local cB = b3[cA]
							if cB then
								b3[cA] = nil
								cm(cB.frame)
								cm(cB.label)
								cm(cB.tracer)
							end
							if cA and cA.Character then
								co(cA.Character)
								cq(cA.Character)
							end
						end
						local function cA(cB)
							if b4[cB] then
								return b4[cB]
							end
							local cC = {
								dot = cl(
									"Circle",
									{ Visible = _F, Thickness = 2, NumSides = 12, Radius = 5, Filled = _T, Color = cg }
								),
								label = cl("Text", { Visible = _F, Size = 12, Center = _T, Outline = _T, Color = cg }),
							}
							b4[cB] = cC
							return cC
						end
						local function cB(cC)
							if not cC then
								return
							end
							cn(cC.dot, _F)
							cn(cC.label, _F)
						end
						local function cC(cD)
							local cE = b4[cD]
							if cE then
								b4[cD] = nil
								cm(cE.dot)
								cm(cE.label)
							end
							cq(cD)
						end
						local function cD(cE)
							if not cE then
								return "Titan", _F
							end
							local cF = cE.Name:lower()
							local cG = _ts(cE:GetAttribute("Type") or cE:GetAttribute("TitanType") or ""):lower()
							local cH = cE:GetAttribute("Boss") == _T
								or cE:GetAttribute("Shifter") == _T
								or cF:find("attack") ~= nil
								or cF:find("armored") ~= nil
								or cF:find("female") ~= nil
								or cF:find("colossal") ~= nil
								or cF:find("warhammer") ~= nil
								or cF:find("beast") ~= nil
								or cF:find("jaw") ~= nil
								or cG:find("shifter") ~= nil
								or cG:find("boss") ~= nil
							local cI = cE:GetAttribute("DisplayName") or cE:GetAttribute("TitanName") or cE.Name
							return _ts(cI), cH
						end
						local function cE(cF)
							if not cF then
								return nil, nil
							end
							local cG = cF:FindFirstChildOfClass("Humanoid")
							if cG then
								return cG.Health, cG.MaxHealth
							end
							local hp = _tn(cF:GetAttribute("Health") or cF:GetAttribute("HP"))
							local cH = _tn(
								cF:GetAttribute("MaxHealth")
									or cF:GetAttribute("Max_Health")
									or cF:GetAttribute("MaxHP")
							)
							if hp then
								return hp, _mx(cH or hp, 1)
							end
							return nil, nil
						end
						local function cF()
							local cG = {}
							for _, cH in _ip({ "Climbable", "Unclimbable" }) do
								local cI = workspace:FindFirstChild(cH)
								if cI then
									for _, cJ in _ip(cI:GetDescendants()) do
										if cJ.Name == "Refill" and cJ:IsA("BasePart") then
											_tin(cG, { inst = cJ, kind = "Refill", color = cg })
										end
									end
								end
							end
							if aO then
								for _, cH in _ip(aO:GetTagged("Cannon")) do
									local cI = cH:IsA("BasePart") and cH
										or (
											cH:IsA("Model") and (
												cH.PrimaryPart or cH:FindFirstChildWhichIsA("BasePart")
											)
										)
									if cI then
										_tin(cG, { inst = cI, kind = "Cannon", color = ch })
									end
								end
							end
							local cH = workspace:FindFirstChild("Crates") or workspace:FindFirstChild("SupplyCrates")
							if cH then
								for _, cI in _ip(cH:GetChildren()) do
									local cJ = cI:IsA("BasePart") and cI
										or (
											cI:IsA("Model") and (
												cI.PrimaryPart or cI:FindFirstChildWhichIsA("BasePart")
											)
										)
									if cJ then
										_tin(cG, { inst = cJ, kind = "Crate", color = ci })
									end
								end
							end
							return cG
						end
						local function cG()
							for _, cH in _pr(b2) do
								ct(cH)
							end
							for _, cH in _pr(b3) do
								cw(cH)
							end
							for _, cH in _pr(b4) do
								cB(cH)
							end
							for cH in _pr(b5) do
								co(cH)
							end
							for cH in _pr(b6) do
								cq(cH)
							end
						end
						local function cH()
							for cI in _pr(b2) do
								cu(cI)
							end
							for cI in _pr(b3) do
								cz(cI)
							end
							for cI in _pr(b4) do
								cC(cI)
							end
							cG()
						end
						local function cI()
							if bo() or not a1("EspMasterToggle", _F) then
								cG()
								return
							end
							local cJ = workspace and workspace.CurrentCamera
							if not cJ then
								cG()
								return
							end
							local vp = cJ.ViewportSize
							local cK = _v2(vp.X * 0.5, vp.Y - 4)
							local cL = a4()
							local cM = cL and cL.Position or cJ.CFrame.Position
							local cN = _tn(a1("EspMaxDistSlider", 2000)) or 2000
							local cO = a1("EspHighlightToggle", _T)
							local cP = a1("EspTracersToggle", _F)
							local cQ = a1("EspHealthBarToggle", _T)
							local cR = a1("EspTitansToggle", _T)
							local cS = a1("EspNapeToggle", _T)
							local cT = a1("EspShiftersToggle", _T)
							local cU = {}
							if cR or cS or cT then
								local cV = workspace:FindFirstChild("Titans")
								local cW = cV and cV:GetChildren() or (type(a8) == "function" and a8() or {})
								for _, cX in _ip(cW) do
									if cX:IsA("Model") and cX.Parent then
										local hp, cY = cE(cX)
										if not hp or hp > 0 then
											local cZ, c0 = cD(cX)
											if (c0 and cT) or (not c0 and cR) or cS then
												local c1 = cX.PrimaryPart
													or cX:FindFirstChild("HumanoidRootPart")
													or cX:FindFirstChildWhichIsA("BasePart")
												if c1 then
													local c2 = (c1.Position - cM).Magnitude
													if c2 <= cN then
														cU[cX] = _T
														local c3 = c0 and b_ or b9
														local c4 = type(a9) == "function" and a9(cX)
															or cX:FindFirstChild("Nape", _T)
														if cO then
															cp(cX, c3, _cn(1, 1, 1))
														else
															co(cX)
														end
														if ck then
															local c5 = cs(cX)
															local c6 = c1.Position + _vn(0, c0 and 18 or 12, 0)
															local c7 = c1.Position - _vn(0, c0 and 12 or 8, 0)
															local c8, c9 = cJ:WorldToViewportPoint(c6)
															local c_, da = cJ:WorldToViewportPoint(c7)
															local db, dc = cJ:WorldToViewportPoint(c1.Position)
															if
																(c9 or da or dc)
																and db.Z > 0
																and ((c0 and cT) or (not c0 and cR))
															then
																local de = _mc(_ma(c_.Y - c8.Y), 18, vp.Y * 0.85)
																local df = _mc(de * 0.62, 12, vp.X * 0.5)
																local dg = _v2(db.X - df * 0.5, db.Y - de * 0.5)
																if c5.frameOutline then
																	c5.frameOutline.Position = dg
																	c5.frameOutline.Size = _v2(df, de)
																	c5.frameOutline.Visible = _T
																end
																if c5.frame then
																	c5.frame.Position = dg
																	c5.frame.Size = _v2(df, de)
																	c5.frame.Color = c3
																	c5.frame.Visible = _T
																end
																if c5.label then
																	local dh = (hp and cY and cY > 0)
																			and _sf(" [%.0f/%.0f]", hp, cY)
																		or ""
																	c5.label.Text = _sf("%s%s [%.0fm]", cZ, dh, c2)
																	c5.label.Position = _v2(db.X, dg.Y - 16)
																	c5.label.Color = c3
																	c5.label.Visible = _T
																end
																if
																	cQ
																	and hp
																	and cY
																	and cY > 0
																	and c5.hpBg
																	and c5.hpFill
																then
																	local dh = _mc(hp / cY, 0, 1)
																	local di = dg.X - 5
																	local dj = dg.Y + de
																	c5.hpBg.From = _v2(di, dg.Y)
																	c5.hpBg.To = _v2(di, dj)
																	c5.hpBg.Visible = _T
																	c5.hpFill.From = _v2(di, dj - (de * dh))
																	c5.hpFill.To = _v2(di, dj)
																	c5.hpFill.Color =
																		_cr(_mf(255 * (1 - dh)), _mf(255 * dh), 75)
																	c5.hpFill.Visible = _T
																else
																	cn(c5.hpBg, _F)
																	cn(c5.hpFill, _F)
																end
																if cP and c5.tracer then
																	c5.tracer.From = cK
																	c5.tracer.To = _v2(db.X, dg.Y + de)
																	c5.tracer.Color = c3
																	c5.tracer.Visible = _T
																else
																	cn(c5.tracer, _F)
																end
															else
																cn(c5.frame, _F)
																cn(c5.frameOutline, _F)
																cn(c5.hpBg, _F)
																cn(c5.hpFill, _F)
																cn(c5.label, _F)
																cn(c5.tracer, _F)
															end
															if cS and c4 and c4:IsA("BasePart") then
																local de = (c4.Position - cM).Magnitude
																local df, dg = cJ:WorldToViewportPoint(c4.Position)
																if dg and df.Z > 0 then
																	local dh = (de <= 35) and cb or ca
																	if c5.napeCircle then
																		c5.napeCircle.Position = _v2(df.X, df.Y)
																		c5.napeCircle.Color = dh
																		c5.napeCircle.Radius =
																			_mc(160 / _mx(df.Z, 10), 4, 14)
																		c5.napeCircle.Visible = _T
																	end
																	if c5.napeLabel then
																		c5.napeLabel.Text = _sf("NAPE %.0fm", de)
																		c5.napeLabel.Position = _v2(df.X, df.Y + 11)
																		c5.napeLabel.Color = dh
																		c5.napeLabel.Visible = _T
																	end
																else
																	cn(c5.napeCircle, _F)
																	cn(c5.napeLabel, _F)
																end
															else
																cn(c5.napeCircle, _F)
																cn(c5.napeLabel, _F)
															end
														else
															local c5 = (hp and cY and cY > 0)
																	and _sf(" [%.0f/%.0f]", hp, cY)
																or ""
															cr(c4 or c1, _sf("%s%s [%.0fm]", cZ, c5, c2), c3)
														end
													end
												end
											end
										end
									end
								end
							end
							for cV in _pr(b2) do
								if not cU[cV] then
									cu(cV)
								end
							end
							local cV = a1("EspPlayersToggle", _F)
							local cW = {}
							if cV and aK then
								local cX = bk.Safety
										and bk.Safety.getDetectedStaffNames
										and bk.Safety.getDetectedStaffNames()
									or {}
								local cY = {}
								for _, cZ in _ip(cX) do
									local c0 = cZ:match("^([^%s%(]+)")
									if c0 then
										cY[c0] = _T
									end
								end
								for _, cZ in _ip(aK:GetPlayers()) do
									if cZ ~= aU and cZ.Parent and cZ.Character then
										local c0 = cZ.Character
										local c1 = c0:FindFirstChild("HumanoidRootPart") or c0.PrimaryPart
										local c2 = c0:FindFirstChildOfClass("Humanoid")
										if c1 and (not c2 or c2.Health > 0) then
											local c3 = (c1.Position - cM).Magnitude
											if c3 <= cN then
												cW[cZ] = _T
												local c4 = cY[cZ.Name] == _T
												local c5 = c4 and ce or cc
												if cO then
													cp(c0, c5, _cn(1, 1, 1))
												else
													co(c0)
												end
												if ck then
													local c6 = cv(cZ)
													local c7, c8 = cJ:WorldToViewportPoint(c1.Position)
													local c9 = cJ:WorldToViewportPoint(c1.Position + _vn(0, 3.2, 0))
													local c_ = cJ:WorldToViewportPoint(c1.Position - _vn(0, 3.2, 0))
													if c8 and c7.Z > 0 then
														local da = _mc(_ma(c_.Y - c9.Y), 14, vp.Y * 0.6)
														local db = _mc(da * 0.58, 10, vp.X * 0.35)
														local dc = _v2(c7.X - db * 0.5, c7.Y - da * 0.5)
														if c6.frame then
															c6.frame.Position = dc
															c6.frame.Size = _v2(db, da)
															c6.frame.Color = c5
															c6.frame.Visible = _T
														end
														if c6.label then
															local de = c4 and "[STAFF] " or ""
															local df = c2 and _sf(" (%.0f HP)", c2.Health) or ""
															c6.label.Text = _sf("%s%s%s [%.0fm]", de, cZ.Name, df, c3)
															c6.label.Position = _v2(c7.X, dc.Y - 15)
															c6.label.Color = c5
															c6.label.Visible = _T
														end
														if cP and c6.tracer then
															c6.tracer.From = cK
															c6.tracer.To = _v2(c7.X, dc.Y + da)
															c6.tracer.Color = c5
															c6.tracer.Visible = _T
														else
															cn(c6.tracer, _F)
														end
													else
														cw(c6)
													end
												else
													local c6 = c4 and "[STAFF] " or ""
													cr(c1, _sf("%s%s [%.0fm]", c6, cZ.Name, c3), c5)
												end
											end
										end
									end
								end
							end
							for cX in _pr(b3) do
								if not cW[cX] then
									cz(cX)
								end
							end
							local cX = a1("EspObjectivesToggle", _F)
							local cY = {}
							if cX then
								local cZ = os.clock()
								if (cZ - b7) >= 2.5 then
									b7 = cZ
									b8 = cF()
								end
								for _, c0 in _ip(b8) do
									local c1 = c0.inst
									if c1 and c1.Parent then
										local c2 = (c1.Position - cM).Magnitude
										if c2 <= cN then
											cY[c1] = _T
											if ck then
												local c3 = cA(c1)
												local c4, c5 = cJ:WorldToViewportPoint(c1.Position)
												if c5 and c4.Z > 0 then
													if c3.dot then
														c3.dot.Position = _v2(c4.X, c4.Y)
														c3.dot.Color = c0.color
														c3.dot.Visible = _T
													end
													if c3.label then
														c3.label.Text = _sf("[%s] %.0fm", c0.kind, c2)
														c3.label.Position = _v2(c4.X, c4.Y + 8)
														c3.label.Color = c0.color
														c3.label.Visible = _T
													end
												else
													cB(c3)
												end
											else
												cr(c1, _sf("[%s] %.0fm", c0.kind, c2), c0.color)
											end
										end
									end
								end
							end
							for cZ in _pr(b4) do
								if not cY[cZ] then
									cC(cZ)
								end
							end
						end
						if bj and type(bj.AddGroupbox) == "function" then
							local cJ = bj:AddGroupbox("ESP & Visuals", "scan")
							bB(cJ, "EspMasterToggle", {
								Text = "Enable ESP",
								Description = "Draws Titan, Nape, Shifter, Player, and Refill overlays",
								Default = _F,
								Callback = function(v)
									aH.EspMasterToggle = v == _T
									if not aH.EspMasterToggle then
										cG()
									end
								end,
							})
							bB(cJ, "EspTitansToggle", {
								Text = "Titan ESP",
								Default = _T,
								Callback = function(v)
									aH.EspTitansToggle = v == _T
								end,
							})
							bB(cJ, "EspNapeToggle", {
								Text = "Nape Hitbox ESP",
								Default = _T,
								Callback = function(v)
									aH.EspNapeToggle = v == _T
								end,
							})
							bB(cJ, "EspShiftersToggle", {
								Text = "Shifter / Boss ESP",
								Default = _T,
								Callback = function(v)
									aH.EspShiftersToggle = v == _T
								end,
							})
							bB(cJ, "EspPlayersToggle", {
								Text = "Player & Staff ESP",
								Default = _F,
								Callback = function(v)
									aH.EspPlayersToggle = v == _T
								end,
							})
							bB(cJ, "EspObjectivesToggle", {
								Text = "Refill Tanks & Cannons ESP",
								Default = _F,
								Callback = function(v)
									aH.EspObjectivesToggle = v == _T
								end,
							})
							bB(cJ, "EspHighlightToggle", {
								Text = "3D Chams / Highlights",
								Default = _T,
								Callback = function(v)
									aH.EspHighlightToggle = v == _T
									if not aH.EspHighlightToggle then
										for cK in _pr(b5) do
											co(cK)
										end
									end
								end,
							})
							bB(cJ, "EspTracersToggle", {
								Text = "Tracers",
								Default = _F,
								Callback = function(v)
									aH.EspTracersToggle = v == _T
								end,
							})
							bB(cJ, "EspHealthBarToggle", {
								Text = "Titan Health Bars",
								Default = _T,
								Callback = function(v)
									aH.EspHealthBarToggle = v == _T
								end,
							})
							bC(cJ, "EspMaxDistSlider", {
								Text = "Max ESP Distance",
								Min = 100,
								Max = 5000,
								Default = 2000,
								Decimals = 0,
								Suffix = " studs",
								Callback = function(v)
									aH.EspMaxDistSlider = _tn(v) or 2000
								end,
							})
						end
						if aK then
							br(
								b1,
								aK.PlayerRemoving:Connect(function(cJ)
									cz(cJ)
								end)
							)
						end
						bu("EspRender", cI)
						bw(function()
							bs(b1)
							cH()
						end)
						bk.ESP = {
							clearAll = cH,
							hideAll = cG,
							isDrawingAvailable = function()
								return ck
							end,
							classifyTitan = cD,
						}
					end
					do
						local b1 = {}
						local b2 = nil
						local b3 = nil
						local b4 = _F
						local b5 = {}
						local b6 = 0
						local b7 = nil
						if aH.ManualFlyToggle == nil then
							aH.ManualFlyToggle = _F
						end
						if aH.ManualFlySpeedSlider == nil then
							aH.ManualFlySpeedSlider = 140
						end
						if aH.WalkSpeedToggle == nil then
							aH.WalkSpeedToggle = _F
						end
						if aH.WalkSpeedSlider == nil then
							aH.WalkSpeedSlider = 45
						end
						if aH.NoclipToggle == nil then
							aH.NoclipToggle = _F
						end
						if aH.InfiniteJumpToggle == nil then
							aH.InfiniteJumpToggle = _F
						end
						local function b8()
							b4 = _F
							if b2 and b2.Parent then
								_pc(function()
									b2:Destroy()
								end)
							end
							if b3 and b3.Parent then
								_pc(function()
									b3:Destroy()
								end)
							end
							b2 = nil
							b3 = nil
							local b9 = a5()
							if b9 and not a1("AutoKillToggle", _F) then
								_pc(function()
									b9.PlatformStand = _F
								end)
							end
						end
						local function b9()
							for b_, ca in _pr(b5) do
								if _tf(b_) == "Instance" and b_.Parent and b_:IsA("BasePart") then
									_pc(function()
										b_.CanCollide = ca
									end)
								end
							end
							table.clear(b5)
						end
						local function b_()
							local ca = a3()
							if not ca then
								return
							end
							for _, cb in _ip(ca:GetDescendants()) do
								if cb:IsA("BasePart") then
									if b5[cb] == nil then
										b5[cb] = cb.CanCollide
									end
									if cb.CanCollide then
										cb.CanCollide = _F
									end
								end
							end
						end
						local function ca(cb)
							aH.WalkSpeedToggle = cb == _T
							local cc = a5()
							if not cc then
								return
							end
							if aH.WalkSpeedToggle then
								local ce = _mc(_tn(a1("WalkSpeedSlider", 45)) or 45, 16, 350)
								_pc(function()
									cc.WalkSpeed = ce
								end)
							else
								_pc(function()
									cc.WalkSpeed = 16
								end)
							end
						end
						local function cb(dt)
							if bo() or not a1("ManualFlyToggle", _F) then
								if b4 then
									b8()
								end
								return
							end
							local cc = a4()
							local ce = a5()
							local cg = workspace and workspace.CurrentCamera
							if not cc or not ce or not cg or ce.Health <= 0 then
								if b4 then
									b8()
								end
								return
							end
							if not b2 or b2.Parent ~= cc then
								b8()
								local bv = _iw("BodyVelocity")
								bv.Name = "KatalystHubFlyBV"
								bv.MaxForce = _vn(1e5, 1e5, 1e5)
								bv.Velocity = _V3.zero
								bv.Parent = cc
								b2 = bv
								local bg = _iw("BodyGyro")
								bg.Name = "KatalystHubFlyBG"
								bg.MaxTorque = _vn(1e5, 1e5, 1e5)
								bg.P = 6e4
								bg.CFrame = cg.CFrame
								bg.Parent = cc
								b3 = bg
								b4 = _T
							end
							ce.PlatformStand = _T
							local ch = _V3.zero
							if aN and not aN:GetFocusedTextBox() then
								if aN:IsKeyDown(Enum.KeyCode.W) then
									ch += cg.CFrame.LookVector
								end
								if aN:IsKeyDown(Enum.KeyCode.S) then
									ch -= cg.CFrame.LookVector
								end
								if aN:IsKeyDown(Enum.KeyCode.D) then
									ch += cg.CFrame.RightVector
								end
								if aN:IsKeyDown(Enum.KeyCode.A) then
									ch -= cg.CFrame.RightVector
								end
								if aN:IsKeyDown(Enum.KeyCode.Space) then
									ch += _vn(0, 1, 0)
								end
								if aN:IsKeyDown(Enum.KeyCode.LeftControl) or aN:IsKeyDown(Enum.KeyCode.LeftShift) then
									ch -= _vn(0, 1, 0)
								end
							end
							local ci = _mc(_tn(a1("ManualFlySpeedSlider", 140)) or 140, 20, 400)
							if a1("LegitFarmToggle", _F) then
								ci = _mn(ci, _tn(a1("LegitMaxFlySpeed", 120)) or 120)
							end
							if ch.Magnitude > 0 then
								b2.Velocity = ch.Unit * ci
							else
								b2.Velocity = _V3.zero
							end
							b3.CFrame = cg.CFrame
							local _ = dt
						end
						local function cc(ce)
							local cg = a4()
							if not cg then
								return _F, "No character root"
							end
							local cf = nil
							if _tf(ce) == "CFrame" then
								cf = ce
							elseif _tf(ce) == "Vector3" then
								cf = _cf(ce)
							elseif _tf(ce) == "Instance" then
								if ce:IsA("BasePart") then
									cf = ce.CFrame + _vn(0, 4, 0)
								elseif ce:IsA("Model") then
									local ok, ch = _pc(ce.GetPivot, ce)
									if ok and _tf(ch) == "CFrame" then
										cf = ch + _vn(0, 4, 0)
									end
								end
							end
							if not cf then
								return _F, "Invalid teleport destination"
							end
							cg.AssemblyLinearVelocity = _V3.zero
							cg.CFrame = cf
							return _T, nil
						end
						local function ce()
							local cg = a4()
							local ch = cg and cg.Position or _V3.zero
							local ci, cj = nil, math.huge
							for _, ck in _ip({ "Climbable", "Unclimbable" }) do
								local cl = workspace:FindFirstChild(ck)
								if cl then
									for _, cm in _ip(cl:GetDescendants()) do
										if cm.Name == "Refill" and cm:IsA("BasePart") then
											local d = (cm.Position - ch).Magnitude
											if d < cj then
												cj = d
												ci = cm
											end
										end
									end
								end
							end
							if ci then
								return ci
							end
							local ck = workspace:FindFirstChild("Refill", _T)
							if ck and ck:IsA("BasePart") then
								return ck
							end
							return nil
						end
						local function cg()
							local ch = workspace:FindFirstChild("Objective")
							local ci = ch and ch:FindFirstChild("Waves")
							if ci then
								for _, cj in _ip({ "Desk", "Shop", "Replenish", "HQ", "Station" }) do
									local ck = ci:FindFirstChild(cj, _T)
									if ck then
										if ck:IsA("BasePart") then
											return ck
										elseif ck:IsA("Model") then
											return ck.PrimaryPart or ck:FindFirstChildWhichIsA("BasePart")
										end
									end
								end
							end
							for _, cj in _ip({ "HQ", "SupplyStation", "Replenish" }) do
								local ck = workspace:FindFirstChild(cj, _T)
								if ck then
									if ck:IsA("BasePart") then
										return ck
									elseif ck:IsA("Model") then
										return ck.PrimaryPart or ck:FindFirstChildWhichIsA("BasePart")
									end
								end
							end
							return nil
						end
						local function ch()
							if not aO then
								return nil
							end
							local ci = a4()
							local cj = ci and ci.Position or _V3.zero
							local ck, cl = nil, math.huge
							for _, c in _ip(aO:GetTagged("Cannon")) do
								local cm = c:IsA("BasePart") and c
									or (c:IsA("Model") and (c.PrimaryPart or c:FindFirstChildWhichIsA("BasePart")))
								if cm and cm.Parent then
									local d = (cm.Position - cj).Magnitude
									if d < cl then
										cl = d
										ck = cm
									end
								end
							end
							return ck
						end
						local function ci()
							local cj = bM(a1("PrivateServerCode", aH.PrivateServerCode or ""))
							if type(a6) == "function" then
								_pc(a6, "Functions", "Teleport", "Lobby", cj ~= "" and cj or nil)
							end
							if aQ and aU and game.PlaceId ~= bm then
								_tkd(1.2, function()
									if not bo() and game.PlaceId ~= bm then
										_pc(aQ.Teleport, aQ, bm, aU)
									end
								end)
							end
						end
						local function cj()
							if aQ and aU then
								_pc(aQ.Teleport, aQ, bl, aU)
							end
						end
						if bi and type(bi.AddGroupbox) == "function" then
							local ck = bi:AddGroupbox("Movement & Utility", "wind")
							bB(ck, "ManualFlyToggle", {
								Text = "Free Fly (WASD)",
								Description = "Camera-relative flight (Space up, Shift/Ctrl down)",
								Default = _F,
								Callback = function(v)
									aH.ManualFlyToggle = v == _T
									if not aH.ManualFlyToggle then
										b8()
									end
								end,
							})
							bC(ck, "ManualFlySpeedSlider", {
								Text = "Free Fly Speed",
								Min = 20,
								Max = 400,
								Default = 140,
								Decimals = 0,
								Suffix = " studs/s",
								Callback = function(v)
									aH.ManualFlySpeedSlider = _tn(v) or 140
								end,
							})
							bB(
								ck,
								"WalkSpeedToggle",
								{
									Text = "WalkSpeed Override",
									Description = "Overrides Humanoid WalkSpeed",
									Default = _F,
									Callback = ca,
								}
							)
							bC(ck, "WalkSpeedSlider", {
								Text = "WalkSpeed",
								Min = 16,
								Max = 300,
								Default = 45,
								Decimals = 0,
								Callback = function(v)
									aH.WalkSpeedSlider = _tn(v) or 45
									if a1("WalkSpeedToggle", _F) then
										ca(_T)
									end
								end,
							})
							bB(ck, "NoclipToggle", {
								Text = "Noclip",
								Description = "Disables character collision while active",
								Default = _F,
								Callback = function(v)
									aH.NoclipToggle = v == _T
									if not aH.NoclipToggle then
										b9()
									end
								end,
							})
							bB(ck, "InfiniteJumpToggle", {
								Text = "Infinite Jump",
								Description = "Allows jumping in mid-air",
								Default = _F,
								Callback = function(v)
									aH.InfiniteJumpToggle = v == _T
								end,
							})
							b7 = bG(ck, "Speed: 0 studs/s")
							local cl = bi:AddGroupbox("Quick Teleports", "navigation")
							bF(cl, {
								Text = "Teleport to Refill Station",
								Description = "Teleports to the nearest gas/blade refill tank",
								Callback = function()
									local cm = ce()
									if cm then
										cc(cm.CFrame + _vn(0, 4, 0))
									else
										bq("Teleport", "No refill station found on this map", 3)
									end
								end,
							})
							bF(cl, {
								Text = "Teleport to Nearest Titan Nape",
								Description = "Teleports right above the nearest titan nape",
								Callback = function()
									if type(a_) == "function" then
										local _, cm = a_()
										if cm then
											cc(cm.CFrame + _vn(0, 6, 0))
											return
										end
									end
									bq("Teleport", "No active titan found", 3)
								end,
							})
							bF(cl, {
								Text = "Teleport to Waves HQ Desk",
								Description = "Teleports to the Waves HQ / repair desk",
								Callback = function()
									local cm = cg()
									if cm then
										cc(cm.CFrame + _vn(0, 4, 0))
									else
										bq("Teleport", "No HQ desk found in this mode", 3)
									end
								end,
							})
							bF(cl, {
								Text = "Teleport to Nearest Cannon",
								Description = "Teleports to the closest Colossal raid cannon",
								Callback = function()
									local cm = ch()
									if cm then
										cc(cm.CFrame + _vn(0, 4, 0))
									else
										bq("Teleport", "No cannon found on this map", 3)
									end
								end,
							})
							bF(cl, {
								Text = "Safe Sky Hover",
								Description = "Teleports 220 studs straight up to safety",
								Callback = function()
									local cm = a4()
									if cm then
										cc(cm.CFrame + _vn(0, 220, 0))
									else
										bq("Teleport", "Character unavailable", 3)
									end
								end,
							})
							bF(
								cl,
								{
									Text = "Return to Lobby",
									Description = "Teleports back to Lobby (honors Private Server Code)",
									Callback = ci,
								}
							)
							bF(
								cl,
								{
									Text = "Return to Main Menu",
									Description = "Teleports back to AOTR main menu place",
									Callback = cj,
								}
							)
						end
						if aN then
							br(
								b1,
								aN.JumpRequest:Connect(function()
									if bo() or not a1("InfiniteJumpToggle", _F) then
										return
									end
									local ck = a5()
									if ck and ck.Health > 0 then
										_pc(function()
											ck:ChangeState(Enum.HumanoidStateType.Jumping)
										end)
									end
								end)
							)
						end
						if aM then
							br(
								b1,
								aM.Stepped:Connect(function()
									if bo() then
										return
									end
									if a1("NoclipToggle", _F) then
										b_()
									elseif next(b5) ~= nil then
										b9()
									end
								end)
							)
						end
						bu("ManualFlyRender", cb)
						bt("MovementMonitor", function()
							local ck = os.clock()
							if (ck - b6) < 0.2 then
								return
							end
							b6 = ck
							local cl = a4()
							if cl then
								bH(b7, _sf("Speed: %d studs/s", _mf(cl.AssemblyLinearVelocity.Magnitude)))
							else
								bH(b7, "Speed: 0 studs/s")
							end
							if a1("WalkSpeedToggle", _F) then
								local cm = a5()
								local cn = _mc(_tn(a1("WalkSpeedSlider", 45)) or 45, 16, 350)
								if cm and cm.WalkSpeed ~= cn then
									_pc(function()
										cm.WalkSpeed = cn
									end)
								end
							end
						end)
						bw(function()
							bs(b1)
							b8()
							b9()
							ca(_F)
						end)
						bk.Movement = {
							cleanupFly = b8,
							applyWalkSpeed = ca,
							restoreNoclip = b9,
							moveTowardsTarget = bc,
							instantTeleportTo = cc,
						}
						bk.Teleports = {
							instantTo = cc,
							findRefillStation = ce,
							findHQDesk = cg,
							findNearestCannon = ch,
							toRefillStation = function()
								local ck = ce()
								return ck and cc(ck.CFrame + _vn(0, 4, 0)) or _F
							end,
							toNearestNape = function()
								if type(a_) == "function" then
									local _, ck = a_()
									if ck then
										return cc(ck.CFrame + _vn(0, 6, 0))
									end
								end
								return _F
							end,
							toHQDesk = function()
								local ck = cg()
								return ck and cc(ck.CFrame + _vn(0, 4, 0)) or _F
							end,
							toNearestCannon = function()
								local ck = ch()
								return ck and cc(ck.CFrame + _vn(0, 4, 0)) or _F
							end,
							toLobby = ci,
							toMenu = cj,
						}
					end
				end
			end)()
			if type(aC) == "function" then
				aC(aB)
			end
		end
		do
			local aC = (function()
				return function(aD)
					local aE = aD.Library
					local aF = aD.Window
					local S = aD.S
					local aG = aD.safeCall
					local aH = aD.CLEAN_SLUG
					local aI = aD.RunService
						or (aD.Services and aD.Services.RunService)
						or _pc(function()
							return game:GetService("RunService")
						end) and game:GetService("RunService")
					local aJ = {}
					if aI then
						_tin(
							aJ,
							aI.Heartbeat:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, aK in _ip(S.StepHooks or {}) do
									if type(aK) == "function" then
										aG("StepHook_" .. _ts(i), aK, dt)
									elseif type(aK) == "table" and type(aK.fn) == "function" then
										aG(aK.name or ("StepHook_" .. _ts(i)), aK.fn, dt)
									end
								end
							end)
						)
						_tin(
							aJ,
							aI.RenderStepped:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, aK in _ip(S.RenderHooks or {}) do
									if type(aK) == "function" then
										aG("RenderHook_" .. _ts(i), aK, dt)
									elseif type(aK) == "table" and type(aK.fn) == "function" then
										aG(aK.name or ("RenderHook_" .. _ts(i)), aK.fn, dt)
									end
								end
							end)
						)
					end
					aE:OnUnload(function()
						S.Unloaded = _T
						for _, c in _ip(aJ) do
							if c and c.Disconnect then
								_pc(function()
									c:Disconnect()
								end)
							end
						end
						table.clear(aJ)
						for _, fn in _ip(S.UnloadHooks or {}) do
							if type(fn) == "function" then
								_pc(fn)
							end
						end
					end)
					aE:CreateSettingsTab(aF)
					aE:TryAutoload("KatalystHub_" .. aH)
				end
			end)()
			if type(aC) == "function" then
				aC(aB)
			end
		end
	end
end
