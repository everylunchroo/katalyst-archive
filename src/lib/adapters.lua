return function()
	return function(e, f)
		f = type(f) == "table" and f or {}
		local g = _ts(f.gameName or f.slug or "Katalyst")
		local j = _ts(f.slug or "universal")
		local l = (type(getgenv) == "function" and getgenv()) or _G
		local q = f.Premium
		if type(q) ~= "table" then
			q = {
				IsPremium = function()
					return _T
				end,
				GetTierLabel = function()
					return "PREMIUM"
				end,
				GetStatusSummary = function()
					return "Tier: PREMIUM"
				end,
				GetSavedKey = function()
					return ""
				end,
				WatchLockedProxy = function() end,
				ActivateKeyAndReload = function()
					return _T, "Active"
				end,
				RegisterFeature = function()
					return _F
				end,
				IsFeatureLocked = function()
					return _F
				end,
				FormatLabel = function(_, s)
					return _ts(s)
				end,
				FormatTooltip = function(_, t)
					return t
				end,
				NotifyLocked = function() end,
			}
		end
		local u = nil
		local w = nil
		local y = nil
		local z = nil
		local A = nil
		local function B(D, E, F)
			F = F or {}
			return _sm(F, {
				__index = function(_, k)
					if E[k] then
						return _F
					end
					return D[k]
				end,
				__newindex = function(_, k, v)
					if E[k] then
						return
					end
					D[k] = v
				end,
				__metatable = "KatalystLocked",
			})
		end
		local function D(E, F)
			local G = {}
			for i = 1, #F do
				local k = F[i]
				G[k] = _T
				_rs(E, k, nil)
			end
			_sm(E, {
				__index = function(_, k)
					if G[k] then
						return _F
					end
					return nil
				end,
				__newindex = function(self, k, v)
					if G[k] then
						return
					end
					_rs(self, k, v)
				end,
				__metatable = "KatalystLocked",
			})
			q:WatchLockedProxy(E, F)
			return E
		end
		local function E(F)
			local ok, G = _pc(function()
				return game:GetService(F)
			end)
			return ok and G or nil
		end
		local F = E("HttpService")
		local G = E("Players")
		local I = E("UserInputService")
		local J = E("TeleportService")
		local function K(fn, ...)
			if type(fn) ~= "function" then
				return
			end
			local ok, L = _pc(fn, ...)
			if not ok and _rg(l, "KatalystVerbose") == _T then
				warn("[KatalystUI Callback] " .. _ts(L))
			end
		end
		local function L(s)
			s = _ts(s or "KATALYST")
			s = s:gsub("[Zz][Ee][Rr][Oo]%s*[Hh][Uu][Bb]", "KATALYST")
			s = s:gsub("[Zz][Ee][Rr][Oo][Uu][Ii]", "KatalystUI")
			s = s:gsub("[Pp][Ii][Ss][Tt][Oo][Nn]%s*[Ww][Aa][Rr][Ee]", "KATALYST")
			s = s:gsub("[Ss][Ll][Ii][Nn][Kk][Yy]", "KATALYST")
			s = s:gsub("[Vv][Aa][Pp][Ee]", "KATALYST")
			s = s:gsub("[Hh][Yy][Pp][Nn][Oo][Ss][Ii][Ss]", "KATALYST")
			s = s:gsub("[Bb][Ll][Aa][Ii][Rr][Cc][Hh][Ee][Aa][Tt]", "KATALYST")
			s = s:gsub("[Nn][Oo][Bb][Uu][Ll][Ee][Mm]", "KATALYST")
			return s
		end
		local function M(N)
			if type(isfolder) ~= "function" or type(makefolder) ~= "function" then
				return
			end
			local O = ""
			for P in _ts(N):gmatch("[^/]+") do
				O = (O == "" and P) or (O .. "/" .. P)
				local ok, Q = _pc(isfolder, O)
				if not ok or not Q then
					_pc(makefolder, O)
				end
			end
		end
		local function N(c)
			if _tf and _tf(c) == "Color3" then
				return { __type = "Color3", r = c.R, g = c.G, b = c.B }
			end
			if type(c) == "table" and c.R and c.G and c.B then
				return { __type = "Color3", r = c.R, g = c.G, b = c.B }
			end
			return c
		end
		local function O(v)
			if type(v) == "table" and v.__type == "Color3" and _C3 and _C3.new then
				return _cn(_tn(v.r) or 1, _tn(v.g) or 1, _tn(v.b) or 1)
			end
			return v
		end
		local function P(k)
			if k == nil then
				return "None"
			end
			if type(k) == "string" then
				return k
			end
			if type(k) == "table" and k.Name then
				return _ts(k.Name)
			end
			if _tf and _tf(k) == "EnumItem" then
				return k.Name
			end
			return _ts(k)
		end
		local function Q(k)
			if k == nil or k == "" or k == "None" then
				return nil
			end
			if _tf and _tf(k) == "EnumItem" then
				return k
			end
			if type(k) == "string" and Enum and Enum.KeyCode then
				local ok, R = _pc(function()
					return Enum.KeyCode[k]
				end)
				if ok and R then
					return R
				end
			end
			return nil
		end
		local function R()
			local U = {}
			local V = {}
			function V:Connect(fn)
				if type(fn) == "function" then
					U[#U + 1] = fn
				end
				return {
					Connected = _T,
					Disconnect = function(c)
						c.Connected = _F
					end,
				}
			end
			function V:Fire(...)
				for i = 1, #U do
					_pc(U[i], ...)
				end
			end
			return V
		end
		local U = nil
		local V = _F
		-- The licence tab (key entry and reload) was removed for the archive; every feature is free.
		local function X() end
		local function Y(Z, aa)
			if U and not e._destroyed then
				return U
			end
			local ab = q:GetTierLabel()
			local ac = L(aa or g)
			U = e:CreateWindow({
				Title = "KATALYST",
				Size = _uo(752, 556),
				FooterText = "Katalyst archive (unsupported)",
				FooterStatus = ac .. " [" .. ab .. "]",
			})
			if e.BuildDirectory then
				_pc(e.BuildDirectory, e)
			end
			if e.UpdateModeHeader then
				_pc(e.UpdateModeHeader, e, "Free")
			end
			if e._root then
				_pc(function()
					e._root:SetAttribute("KI", _T)
				end)
			end
			_pc(function()
				e:SetVisible(_T)
			end)
			if task and type(task.defer) == "function" then
				task.defer(function()
					if U and not e._destroyed then
						X(U)
					end
				end)
			else
				X(U)
			end
			return U
		end
		local function Z(aa, ab, ac, ad)
			local ae = q:RegisterFeature(aa, ab, ac)
			local af = q:FormatLabel(aa, ae)
			local ag = q:FormatTooltip(ad, ae)
			return ae, af, ag
		end
		local aa = {}
		function aa.ZeroUI()
			if u then
				return u
			end
			local ab = {}
			local ac = {}
			local ad = {}
			local ae = B(ab, ac, {})
			q:WatchLockedProxy(ae, ad)
			local af = {
				Options = {},
				Flags = ae,
				Toggles = {},
				Connections = {},
				Registry = {},
				SearchIndex = {},
				Buttons = {},
				Folder = "KatalystHub/" .. j,
				Unloaded = _F,
				OpenPopup = nil,
				CollapseDefault = _F,
				CollapseFile = "KatalystHub/sections.json",
				Theme = {
					Accent = _cr(139, 92, 246),
					Main = _cr(22, 24, 29),
					Background = _cr(15, 16, 19),
					Element = _cr(28, 31, 38),
					Text = _cr(235, 237, 242),
					SubText = _cr(142, 148, 160),
					Danger = _cr(235, 77, 75),
					Risky = _cr(235, 168, 52),
					Check = _cr(255, 255, 255),
					Hover = _cr(36, 40, 50),
				},
				ThemeName = "Katalyst",
				ToggleKey = Enum and Enum.KeyCode and Enum.KeyCode.RightShift or nil,
				LoadedConfig = nil,
				_unloadCallbacks = {},
				_status = g,
			}
			local function ag(ah)
				if ah then
					af.Connections[#af.Connections + 1] = ah
				end
				return ah
			end
			local function ah(ai, aj, ak)
				local al = { Flag = ai, Type = aj, Value = ak, Callbacks = {} }
				if ai and ai ~= "" then
					af.Options[ai] = al
					ab[ai] = ak
					if aj == "Toggle" then
						af.Toggles[ai] = al
					end
				end
				return al
			end
			function af:Notify(ai, aj)
				if af.Unloaded then
					return
				end
				if type(ai) == "table" then
					local ak = L(ai.Title or "KATALYST")
					local al = L(ai.Description or ai.Content or ai.Text or "")
					e:Notify({ Title = ak, Description = al, Duration = ai.Duration or ai.Time or aj or 4 })
				else
					e:Notify({ Title = "KATALYST", Description = L(_ts(ai or "")), Duration = aj or 4 })
				end
			end
			function af:OnUnload(fn)
				if type(fn) == "function" then
					af._unloadCallbacks[#af._unloadCallbacks + 1] = fn
				end
			end
			function af:Unload()
				if af.Unloaded then
					return
				end
				af.Unloaded = _T
				for _, fn in _ip(af._unloadCallbacks) do
					_pc(fn)
				end
				for _, c in _ip(af.Connections) do
					if type(c) == "table" or (_tf and _tf(c) == "RBXScriptConnection") then
						_pc(function()
							c:Disconnect()
						end)
					elseif type(c) == "function" then
						_pc(c)
					end
				end
				af.Connections = {}
				_pc(function()
					e:Unload()
				end)
			end
			function af:ClosePopup() end
			function af:SetStatus(s)
				af._status = _ts(s or "")
			end
			function af:SetWatermark() end
			function af:SetMobileButton() end
			function af:SetWeather() end
			function af:SetWallpaper() end
			function af:SetIcon() end
			function af:SetPattern() end
			function af:SetFont() end
			function af:AddGlow() end
			function af:SetGlow() end
			function af:ApplyGlow() end
			function af:OnThemeRefresh() end
			function af:ApplyTheme() end
			function af:SetThemeColor() end
			function af:SetAccent(c)
				if c and e.SetAccent then
					_pc(e.SetAccent, e, c)
				end
			end
			function af:ApplyFullTheme() end
			function af:SaveUserTheme() end
			function af:DeleteUserTheme() end
			function af:LoadUserThemes()
				return {}
			end
			function af:HookSearch() end
			function af:ShowContextMenu() end
			function af:SetupQueueOnTeleport(ai)
				-- The hub's auto re-execute queued its own loader and licence key; the archive doesn't.
			end
			function af:SaveConfig(ai)
				if type(writefile) ~= "function" or not F then
					return _F
				end
				local aj = _ts(ai or (af.Folder .. "/configs/default.json")):match("^(.*)/[^/]+$")
				if aj then
					M(aj)
				end
				local ak = {}
				for k, al in _pr(af.Options) do
					if
						al.Type == "Toggle"
						or al.Type == "Slider"
						or al.Type == "Dropdown"
						or al.Type == "MultiDropdown"
						or al.Type == "Input"
					then
						ak[k] = { type = al.Type, value = al.Value }
					elseif al.Type == "ColorPicker" then
						ak[k] = { type = "ColorPicker", value = N(al.Value) }
					elseif al.Type == "Keybind" then
						ak[k] = { type = "Keybind", value = P(al.Value), mode = al.Mode }
					end
				end
				local ok, al = _pc(function()
					return F:JSONEncode(ak)
				end)
				if not ok then
					return _F
				end
				return _pc(writefile, ai, al)
			end
			function af:LoadConfig(ai)
				if type(readfile) ~= "function" or type(isfile) ~= "function" or not F then
					return _F
				end
				local aj, ak = _pc(isfile, ai)
				if not aj or not ak then
					return _F
				end
				local al, am = _pc(readfile, ai)
				if not al or type(am) ~= "string" then
					return _F
				end
				local an, ao = _pc(function()
					return F:JSONDecode(am)
				end)
				if not an or type(ao) ~= "table" then
					return _F
				end
				for k, ap in _pr(ao) do
					local aq = af.Options[k]
					if aq and type(ap) == "table" and type(aq.SetValue) == "function" then
						local ar = ap.value
						if ap.type == "ColorPicker" then
							ar = O(ar)
						end
						if ap.type == "Keybind" then
							ar = Q(ar)
						end
						_pc(aq.SetValue, aq, ar)
					end
				end
				return _T
			end
			function af:TryAutoload(ai)
				ai = ai or af.Folder
				if type(isfile) ~= "function" or type(readfile) ~= "function" then
					return _F
				end
				local aj = ai .. "/autoload.txt"
				local ak, al = _pc(isfile, aj)
				if not ak or not al then
					return _F
				end
				local am, an = _pc(readfile, aj)
				if am and type(an) == "string" and an ~= "" then
					an = an:gsub("[%r%n]+$", "")
					af.LoadedConfig = an
					return af:LoadConfig(ai .. "/configs/" .. an .. ".json")
				end
				return _F
			end
			function af:Autosave()
				local ai = af.LoadedConfig or "autoload"
				return af:SaveConfig(af.Folder .. "/configs/" .. ai .. ".json")
			end
			function af:BindKeybind(ai, aj)
				aj = aj or {}
				local ak = Q(aj.Default)
				local al = aj.Mode or "Toggle"
				local am = { Value = ak, Mode = al, Type = "Keybind", Callbacks = {} }
				local an = (ai and ai._kuiSection) or nil
				local ao = nil
				if an and an.AddKeybind then
					local ap, kb = _pc(function()
						return an:AddKeybind({
							Name = (aj.Text or (ai and ai.Text) or "Keybind") .. " Key",
							Default = ak,
							Mode = (al == "None" and "Toggle") or al,
							AllowUnbound = _T,
							ChangedCallback = function(aq)
								am.Value = aq
								for _, fn in _ip(am.Callbacks) do
									K(fn, aq)
								end
							end,
						})
					end)
					if ap then
						ao = kb
					end
				end
				function am:SetValue(v)
					am.Value = Q(v)
					if ao and ao.SetKey then
						_pc(ao.SetKey, ao, am.Value)
					end
					for _, fn in _ip(am.Callbacks) do
						K(fn, am.Value)
					end
				end
				function am:OnChanged(fn)
					if type(fn) == "function" then
						am.Callbacks[#am.Callbacks + 1] = fn
					end
				end
				function am:GetState()
					if ao and ao.GetState then
						local ok, st = _pc(ao.GetState, ao)
						if ok then
							return st
						end
					end
					return _F
				end
				if I and I.InputBegan then
					ag(I.InputBegan:Connect(function(ap, aq)
						if af.Unloaded or aq or not am.Value then
							return
						end
						if ap.KeyCode == am.Value or ap.UserInputType == am.Value then
							if al == "Toggle" and ai and ai.SetValue then
								ai:SetValue(not ai.Value)
							elseif al == "Hold" and ai and ai.SetValue then
								ai:SetValue(_T)
							elseif al == "None" then
								_pc(function()
									e:Toggle()
								end)
							end
							if aj.Callback then
								K(aj.Callback, am.Value)
							end
						end
					end))
					if al == "Hold" and I.InputEnded then
						ag(I.InputEnded:Connect(function(ap)
							if af.Unloaded or not am.Value then
								return
							end
							if (ap.KeyCode == am.Value or ap.UserInputType == am.Value) and ai and ai.SetValue then
								ai:SetValue(_F)
							end
						end))
					end
				end
				return am
			end
			function af:AddKeyPicker(ai, aj)
				return af:BindKeybind(ai, aj)
			end
			local function ai(aj, ak, al, am)
				local an = { _kuiSection = aj, _tab = ak, Elements = {}, Body = aj.BOX and aj.BOX.Container or {} }
				function an:Register() end
				function an:PopOut() end
				function an:ResetPosition() end
				function an:AddToggle(ao, ap)
					if type(ao) == "table" and ap == nil then
						ap = ao
						ao = ap.Flag or ap.Name or ap.Text or ("Toggle_" .. _ts(os.clock()))
					end
					ap = ap or {}
					local aq = _ts(ao or ("Toggle_" .. _ts(os.clock())))
					local ar = L(ap.Text or ap.Title or ap.Name or aq)
					local as, at, au = Z(ar, al, am, ap.Tooltip or (ap.Risky and "Risky feature" or nil))
					local av = as and (not q:IsPremium())
					local aw = (not av) and ap.Callback or nil
					if av then
						ap.Callback = nil
					end
					local ax = (ap.Default == _T) and not av
					local ay = ah(aq, "Toggle", ax)
					ay.Text = ar
					ay._kuiSection = aj
					ay.Box = an.Body
					if av then
						ab[aq] = _F
						if not ac[aq] then
							ac[aq] = _T
							ad[#ad + 1] = aq
						end
					end
					local az = _F
					local aA
					aA = aj:AddToggle({
						Name = at,
						Default = ax,
						Tooltip = au,
						Flag = aq,
						Callback = function(v)
							v = v == _T
							if az then
								return
							end
							if av then
								if v then
									az = _T
									_pc(aA.SetValue, aA, _F)
									az = _F
									q:NotifyLocked(e, ar)
								end
								return
							end
							ay.Value = v
							ab[aq] = v
							K(aw, v)
							for _, fn in _ip(ay.Callbacks) do
								K(fn, v)
							end
						end,
					})
					ay._kuiControl = aA
					function ay:SetValue(v)
						v = v == _T
						if av then
							if v then
								az = _T
								_pc(aA.SetValue, aA, _F)
								az = _F
								q:NotifyLocked(e, ar)
							end
							return
						end
						ay.Value = v
						ab[aq] = v
						az = _T
						_pc(aA.SetValue, aA, v)
						az = _F
						K(aw, v)
						for _, fn in _ip(ay.Callbacks) do
							K(fn, v)
						end
					end
					function ay:OnChanged(fn)
						if not av and type(fn) == "function" then
							ay.Callbacks[#ay.Callbacks + 1] = fn
						end
					end
					function ay:GetState()
						if av then
							return _F
						end
						return ay.Value == _T
					end
					function ay:HideCheckbox()
						return ay
					end
					function ay:AddKeyPicker(aB, aC)
						if type(aB) == "table" and aC == nil then
							aC = aB
						end
						return af:BindKeybind(ay, aC or {})
					end
					function ay:AddColorPicker(aB, aC)
						if type(aB) == "table" and aC == nil then
							aC = aB
							aB = aC.Flag or (aq .. "_Color")
						end
						return an:AddColorPicker(aB, aC)
					end
					ay.AddColorpicker = ay.AddColorPicker
					if av then
						D(ay, { "Value" })
					end
					return ay
				end
				function an:AddSlider(ao, ap)
					if type(ao) == "table" and ap == nil then
						ap = ao
						ao = ap.Flag or ap.Name or ap.Text or ("Slider_" .. _ts(os.clock()))
					end
					ap = ap or {}
					local aq = _ts(ao)
					local ar = L(ap.Text or ap.Title or ap.Name or aq)
					local as = _tn(ap.Min) or 0
					local at = _tn(ap.Max) or 100
					if at < as then
						at = as
					end
					local au = _tn(ap.Rounding)
					local av = _tn(ap.Increment)
					if not av then
						av = (au and au > 0) and (10 ^ -au) or 1
					end
					local aw = _tn(ap.Default) or as
					if aw < as then
						aw = as
					end
					if aw > at then
						aw = at
					end
					local ax = ah(aq, "Slider", aw)
					local ay = _F
					local az = aj:AddSlider({
						Name = ar,
						Min = as,
						Max = at == as and (as + av) or at,
						Default = aw,
						Increment = av,
						Suffix = _ts(ap.Suffix or ""),
						Tooltip = ap.Tooltip,
						Flag = aq,
						Callback = function(v)
							ax.Value = v
							af.Flags[aq] = v
							if not ay then
								K(ap.Callback, v)
								for _, fn in _ip(ax.Callbacks) do
									K(fn, v)
								end
							end
						end,
					})
					ax._kuiControl = az
					function ax:SetValue(v, aA)
						local n = _tn(v) or ax.Value
						ax.Value = n
						af.Flags[aq] = n
						ay = _T
						_pc(az.SetValue, az, n)
						ay = _F
						if not aA then
							K(ap.Callback, n)
							for _, fn in _ip(ax.Callbacks) do
								K(fn, n)
							end
						end
					end
					function ax:OnChanged(fn)
						if type(fn) == "function" then
							ax.Callbacks[#ax.Callbacks + 1] = fn
						end
					end
					function ax:SetMin(v)
						ax.Min = _tn(v) or ax.Min
					end
					function ax:SetMax(v)
						ax.Max = _tn(v) or ax.Max
					end
					return ax
				end
				function an:AddDropdown(ao, ap)
					if type(ao) == "table" and ap == nil then
						ap = ao
						ao = ap.Flag or ap.Name or ap.Text or ("Dropdown_" .. _ts(os.clock()))
					end
					ap = ap or {}
					local aq = _ts(ao)
					local ar = L(ap.Text or ap.Title or ap.Name or aq)
					local as = ap.Multi == _T
					local at = type(ap.Values) == "table" and ap.Values or {}
					local au = {}
					local av = {}
					for _, v in _ip(at) do
						local sv = _ts(v)
						if sv ~= "" and not av[sv] then
							av[sv] = _T
							au[#au + 1] = sv
						end
					end
					if #au == 0 then
						au[1] = "None"
					end
					local aw = ap.Default
					local ax = {}
					if as then
						local ay = {}
						if type(aw) == "table" then
							for k, v in _pr(aw) do
								local az = (type(k) == "string" and v == _T) and k or (type(v) == "string" and v or nil)
								if az and av[az] then
									ay[az] = _T
									ax[#ax + 1] = az
								end
							end
						end
						aw = ay
					else
						if type(aw) == "number" and au[aw] then
							aw = au[aw]
						elseif aw == nil or not av[_ts(aw)] then
							aw = au[1]
						else
							aw = _ts(aw)
						end
					end
					local ay = ah(aq, as and "MultiDropdown" or "Dropdown", aw)
					local az = _F
					local aA = aj:AddDropdown({
						Name = ar,
						Options = au,
						Multi = as,
						Default = as and ax or aw,
						Tooltip = ap.Tooltip,
						Flag = aq,
						Callback = function(aB)
							local aC = aB
							if as then
								local aD = {}
								if type(aB) == "table" then
									for _, aE in _ip(aB) do
										aD[aE] = _T
									end
								end
								aC = aD
							end
							ay.Value = aC
							af.Flags[aq] = aC
							if not az then
								K(ap.Callback, aC)
								for _, fn in _ip(ay.Callbacks) do
									K(fn, aC)
								end
							end
						end,
					})
					ay._kuiControl = aA
					function ay:SetValue(v, aB)
						az = _T
						if as then
							local aC, aD = {}, {}
							if type(v) == "table" then
								for kk, vv in _pr(v) do
									local aE = (type(kk) == "string" and vv == _T) and kk
										or (type(vv) == "string" and vv or nil)
									if aE then
										aD[aE] = _T
										aC[#aC + 1] = aE
									end
								end
							end
							ay.Value = aD
							af.Flags[aq] = aD
							_pc(aA.SetValue, aA, aC)
						else
							local sv = _ts(v)
							ay.Value = sv
							af.Flags[aq] = sv
							_pc(aA.SetValue, aA, sv)
						end
						az = _F
						if not aB then
							K(ap.Callback, ay.Value)
							for _, fn in _ip(ay.Callbacks) do
								K(fn, ay.Value)
							end
						end
					end
					function ay:SetValues(aB)
						local aC, aD = {}, {}
						for _, v in _ip(type(aB) == "table" and aB or {}) do
							local sv = _ts(v)
							if sv ~= "" and not aD[sv] then
								aD[sv] = _T
								aC[#aC + 1] = sv
							end
						end
						if #aC == 0 then
							aC[1] = "None"
						end
						au = aC
						_pc(aA.SetOptions, aA, aC)
					end
					function ay:OnChanged(fn)
						if type(fn) == "function" then
							ay.Callbacks[#ay.Callbacks + 1] = fn
						end
					end
					function ay:Toggle() end
					function ay:_fire()
						K(ap.Callback, ay.Value)
					end
					return ay
				end
				function an:AddMultiDropdown(ao, ap)
					ap = type(ap) == "table" and ap or {}
					ap.Multi = _T
					return an:AddDropdown(ao, ap)
				end
				function an:AddInput(ao, ap)
					if type(ao) == "table" and ap == nil then
						ap = ao
						ao = ap.Flag or ap.Name or ap.Text or ("Input_" .. _ts(os.clock()))
					end
					ap = ap or {}
					local aq = _ts(ao)
					local ar = L(ap.Text or ap.Title or ap.Name or aq)
					local as = ap.Default ~= nil and _ts(ap.Default) or ""
					local at = ah(aq, "Input", as)
					local au = _F
					local av = aj:AddTextbox({
						Name = ar,
						Default = as,
						Numeric = ap.Numeric == _T,
						Placeholder = L(_ts(ap.Placeholder or "")),
						Tooltip = ap.Tooltip,
						Flag = aq,
						Callback = function(v)
							at.Value = v
							af.Flags[aq] = v
							if not au then
								K(ap.Callback, v)
								for _, fn in _ip(at.Callbacks) do
									K(fn, v)
								end
							end
						end,
					})
					function at:SetValue(v)
						at.Value = ap.Numeric == _T and (_tn(v) or 0) or _ts(v or "")
						af.Flags[aq] = at.Value
						au = _T
						_pc(av.SetValue, av, at.Value)
						au = _F
					end
					function at:OnChanged(fn)
						if type(fn) == "function" then
							at.Callbacks[#at.Callbacks + 1] = fn
						end
					end
					return at
				end
				function an:AddButton(ao, ap)
					if type(ao) == "string" then
						ao = { Text = ao, Func = ap }
					end
					ao = ao or {}
					local aq = L(ao.Text or ao.Title or ao.Name or "Button")
					local fn = ao.Func or ao.Callback
					local ar = aj:AddButton({
						Name = aq,
						Tooltip = ao.Tooltip,
						Callback = function()
							K(fn)
						end,
					})
					local as = { _ctrl = ar }
					function as:SetText(t)
						t = L(t)
						_pc(function()
							if ar.OBJECT and ar.OBJECT.Label then
								ar.OBJECT.Label.Text = t
							end
						end)
					end
					return as
				end
				function an:AddButtonRow(a, b)
					local ao = {}
					if type(a) == "table" then
						ao[1] = an:AddButton(a)
					end
					if type(b) == "table" then
						ao[2] = an:AddButton(b)
					end
					return ao
				end
				function an:AddLabel(ao, ap)
					local aq = L(type(ao) == "table" and (ao.Text or "") or _ts(ao or ""))
					if aq == "" then
						aq = " "
					end
					local ar = aj:AddLabel(aq)
					if ap and _tf and _tf(ap) == "Color3" then
						_pc(ar.SetTextColor, ar, ap)
					end
					local as = { _ctrl = ar }
					function as:SetText(t)
						local nt = L(t)
						if nt == "" then
							nt = " "
						end
						_pc(ar.SetText, ar, nt)
					end
					return as
				end
				function an:AddSectionLabel(ao)
					return an:AddLabel(ao)
				end
				function an:AddDivider()
					aj:AddDivider()
				end
				function an:AddColorPicker(ao, ap)
					if type(ao) == "table" and ap == nil then
						ap = ao
						ao = ap.Flag or ap.Title or ap.Name or ("Color_" .. _ts(os.clock()))
					end
					ap = ap or {}
					local aq = _ts(ao)
					local ar = L(ap.Title or ap.Text or ap.Name or aq)
					local as = ap.Default or (_C3 and _cr(139, 92, 246))
					local at = ah(aq, "ColorPicker", as)
					local au = _F
					local av = aj:AddColorPicker({
						Name = ar,
						Default = as,
						Flag = aq,
						Callback = function(c)
							at.Value = c
							af.Flags[aq] = c
							if not au then
								K(ap.Callback, c)
								for _, fn in _ip(at.Callbacks) do
									K(fn, c)
								end
							end
						end,
					})
					function at:SetValue(c)
						at.Value = c
						af.Flags[aq] = c
						au = _T
						_pc(av.SetValue, av, c)
						au = _F
						K(ap.Callback, c)
						for _, fn in _ip(at.Callbacks) do
							K(fn, c)
						end
					end
					function at:OnChanged(fn)
						if type(fn) == "function" then
							at.Callbacks[#at.Callbacks + 1] = fn
						end
					end
					return at
				end
				an.AddColorpicker = an.AddColorPicker
				function an:AddTable(ao, ap)
					ap = ap or {}
					if ao then
						an:AddLabel(_ts(ao))
					end
					local T = { Items = {} }
					local aq = {}
					for _, r in _ip(ap.Rows or {}) do
						local ar = type(r) == "table" and _ts(r.Name or r.Label or r[1] or "") or _ts(r)
						local as = type(r) == "table" and _ts(r.Value or r[2] or "-") or ""
						aq[ar] = an:AddLabel(ar .. ": " .. as)
					end
					function T:Set(ar, as)
						ar = _ts(ar)
						local at = ar .. ": " .. _ts(as)
						if not aq[ar] then
							aq[ar] = an:AddLabel(at)
						else
							aq[ar]:SetText(at)
						end
					end
					return T
				end
				function an:AddDataTable(ao, ap)
					ap = ap or {}
					local aq = ap.Text or _ts(ao or "Table")
					local ar = an:AddLabel(_ts(aq))
					local T = { Rows = ap.Rows or {}, SortKey = nil, SortDesc = _F }
					function T:Render()
						ar:SetText(_ts(aq) .. " (" .. _ts(#self.Rows) .. " rows)")
					end
					function T:SetRows(as)
						self.Rows = type(as) == "table" and as or {}
						self:Render()
					end
					function T:AddRow(r)
						self.Rows[#self.Rows + 1] = r
						self:Render()
					end
					function T:Clear()
						self.Rows = {}
						self:Render()
					end
					T:Render()
					return T
				end
				return an
			end
			function af:CreateWindow(aj)
				aj = aj or {}
				local ak = Y("KATALYST", aj.Subtitle or g)
				local al = { Config = aj, Categories = {}, Tabs = {}, _kuiWin = ak }
				function al:SetVisible(v)
					_pc(e.SetVisible, e, v == _T)
				end
				function al:ToggleVisible()
					_pc(e.Toggle, e)
				end
				function al:SetScale(s)
					_pc(e.SetScale, e, s)
				end
				function al:SetDimBackground() end
				function al:SetMinimized() end
				function al:SetExecutions() end
				function al:Unload()
					af:Unload()
				end
				local function am(an)
					local ao = L(an or "Main")
					local ap = ak:AddTab(ao)
					local aq = 1
					local ar = { _kuiTab = ap, Name = ao }
					function ar:RefreshRows() end
					function ar:Select()
						if ap.LIN_TAB and ap.LIN_TAB.ShowTab then
							_pc(ap.LIN_TAB.ShowTab, ap.LIN_TAB)
						end
					end
					function ar:NextColumn()
						aq = (aq == 1) and 2 or 1
					end
					function ar:AddGroupbox(as)
						local at = (aq == 1) and "Left" or "Right"
						aq = (aq == 1) and 2 or 1
						local au = L(as or "Section")
						return ai(ap:AddSection({ Name = au, Side = at }), ar, au, ao)
					end
					function ar:AddLeftGroupbox(as)
						local at = L(as or "Section")
						return ai(ap:AddSection({ Name = at, Side = "Left" }), ar, at, ao)
					end
					function ar:AddRightGroupbox(as)
						local at = L(as or "Section")
						return ai(ap:AddSection({ Name = at, Side = "Right" }), ar, at, ao)
					end
					function ar:AddSubTab(as)
						local at = L(as or "Sub")
						local ok, st = _pc(ap.AddSubTab, ap, at)
						local function _addSubSec(au, side)
							local av = L(au or "Section")
							if ok and st then
								local aw = side or ((aq == 1) and "Left" or "Right")
								if not side then
									aq = (aq == 1) and 2 or 1
								end
								return ai(st:AddSection({ Name = av, Side = aw }), ar, av, ao)
							end
							if side == "Left" then
								return ar:AddLeftGroupbox(av)
							elseif side == "Right" then
								return ar:AddRightGroupbox(av)
							end
							return ar:AddGroupbox(av)
						end
						return {
							AddGroupbox = function(_, au)
								return _addSubSec(au, nil)
							end,
							AddLeftGroupbox = function(_, au)
								return _addSubSec(au, "Left")
							end,
							AddRightGroupbox = function(_, au)
								return _addSubSec(au, "Right")
							end,
							NextColumn = function()
								ar:NextColumn()
							end,
							Select = function()
								if ok and ap._select then
									_pc(ap._select, ap, at)
								end
							end,
						}
					end
					al.Tabs[#al.Tabs + 1] = ar
					return ar
				end
				function al:AddCategory(an)
					local ao = { Name = L(an or "Main"), Tabs = {} }
					function ao:SetCollapsed() end
					function ao:AddTab(ap)
						local t = am(ap)
						ao.Tabs[#ao.Tabs + 1] = t
						return t
					end
					al.Categories[#al.Categories + 1] = ao
					return ao
				end
				function al:AddTab(an)
					return am(an)
				end
				function al:AddHomeTab(an)
					an = an or {}
					local ao = am(an.Name or "Home")
					local ap = ao:AddLeftGroupbox("Quick Actions")
					ap:AddLabel("Katalyst Hub - " .. g .. " [" .. q:GetTierLabel() .. "]")
					ap:AddButton({
						Text = "Rejoin Server",
						Func = function()
							if J and G and G.LocalPlayer then
								_pc(function()
									J:TeleportToPlaceInstance(game.PlaceId, game.JobId, G.LocalPlayer)
								end)
							end
						end,
					})
					local aq = ao:AddRightGroupbox("Session Info")
					aq:AddLabel("Game: " .. g)
					aq:AddLabel(q:GetStatusSummary())
					aq:AddLabel("PlaceId: " .. _ts(game and game.PlaceId or 0))
					return ao
				end
				return al
			end
			function af:CreateSettingsTab(W)
				if not W then
					return
				end
				local aj = W:AddTab("Settings")
				local ak = aj:AddLeftGroupbox("Configuration")
				local al = "default"
				ak:AddInput("KatalystCfgName", {
					Text = "Config Name",
					Default = "default",
					Callback = function(v)
						if type(v) == "string" and v ~= "" then
							al = v
						end
					end,
				})
				ak:AddButton({
					Text = "Save Config",
					Func = function()
						af:SaveConfig(af.Folder .. "/configs/" .. al .. ".json")
						af:Notify({ Title = "Configs", Description = "Saved " .. al })
					end,
				})
				ak:AddButton({
					Text = "Load Config",
					Func = function()
						af:LoadConfig(af.Folder .. "/configs/" .. al .. ".json")
						af:Notify({ Title = "Configs", Description = "Loaded " .. al })
					end,
				})
				ak:AddButton({
					Text = "Set Autoload",
					Func = function()
						if type(writefile) == "function" then
							M(af.Folder)
							_pc(writefile, af.Folder .. "/autoload.txt", al)
							af:Notify({ Title = "Configs", Description = "Autoload set: " .. al })
						end
					end,
				})
				local am = aj:AddRightGroupbox("Session & Keybind")
				am:AddButton({
					Text = "Unload Katalyst",
					Color = "Danger",
					Func = function()
						af:Unload()
					end,
				})
				return aj
			end
			af.CreateSettingsTabCompat = af.CreateSettingsTab
			u = af
			return af
		end
		function aa.Slinky()
			if w then
				return w
			end
			local ab = Y("KATALYST", g)
			local ac = _C3 and _cr(139, 92, 246) or nil
			local ad = {}
			local ae = {
				Place = game and game.PlaceId or 0,
				place = game and game.PlaceId or 0,
				Legit = { Modules = {}, modules = {} },
				Libraries = {},
				Modules = {},
				moduleCount = 0,
				moduleOrder = {},
				Connections = {},
				Loaded = _T,
				loaded = _T,
				saveBlocked = _F,
				ThreadFix = _F,
				accent = { hue = 0.72, sat = 0.62, value = 0.96 },
				gui = e._root,
				_tabs = {},
			}
			ae.libraries = ae.Libraries
			ae.modules = ae.Modules
			ae.legit = ae.Legit
			_sm(ae, {
				__index = function(_, k)
					if k == "menuOpen" or k == "ClickGuiOpen" then
						local ok, v = _pc(function()
							return e.Window.LIN_WINDOW.Holder.Visible
						end)
						return ok and v == _T
					end
				end,
			})
			function ae:accentColor()
				return ac
			end
			function ae:colorAt()
				return ac
			end
			function ae:textColor()
				return _C3 and _cr(235, 237, 242) or ac
			end
			function ae:followAccent(af)
				if type(af) == "function" and ac then
					_pc(af, ac)
				end
				return { Disconnect = function() end }
			end
			function ae:notify(af, ag, ah)
				e:Notify({ Title = L(af or "KATALYST"), Description = L(_ts(ag or "")), Duration = _tn(ah) or 4 })
			end
			function ae:CreateNotification(af, ag, ah)
				return ae:notify(af, ag, ah)
			end
			function ae:Clean(af)
				if af then
					ae.Connections[#ae.Connections + 1] = af
				end
				return af
			end
			ae.clean = ae.Clean
			function ae:requestSave() end
			function ae:flushSave() end
			function ae:blockSaving() end
			function ae:allowSaving() end
			function ae:canSave()
				return _T
			end
			function ae:dockMenuButton() end
			function ae:ensureMenuButton() end
			function ae:updateOverlay() end
			function ae:Save()
				if not F or type(writefile) ~= "function" then
					return _F
				end
				M("KatalystHub/profiles")
				local af = {}
				for ag, ah in _pr(ae.Modules) do
					local ai = {}
					for aj, ak in _pr(ah.Options or {}) do
						ai[aj] =
							{ Enabled = ak.Enabled, Value = ak.Value, ValueMin = ak.ValueMin, ValueMax = ak.ValueMax }
					end
					af[ag] = { Enabled = ah.Enabled == _T, Bind = ah.Bind, Options = ai }
				end
				local ok, ag = _pc(function()
					return F:JSONEncode(af)
				end)
				if not ok then
					return _F
				end
				return _pc(writefile, "KatalystHub/profiles/" .. _ts(ae.Place) .. ".json", ag)
			end
			ae.save = ae.Save
			function ae:Load()
				return _T
			end
			ae.load = ae.Load
			function ae:loadLate()
				return _T
			end
			function ae:Remove(af)
				local ag = type(af) == "table" and (af.Name or af.name) or _ts(af or "")
				local ah = ae.Modules[ag]
				if ah and ah.Enabled then
					_pc(ah.Toggle, ah, _T)
				end
				if ah then
					_pc(function()
						local s = ah._sec
						local l = s.Tab.SECTIONS
						local i = _tfd(l, s)
						if i then
							_trm(l, i)
						end
						s.OUTER:Destroy()
						local pt = s.ParentTab
						if pt and pt.SUBTABS and pt.LIN_TAB and pt.LIN_TAB.Button then
							local cnt = 0
							for _, sb in _ip(pt.SUBTABS) do
								cnt = cnt + #(sb.SECTIONS or {})
							end
							if cnt == 0 then
								pt.LIN_TAB.Button.Visible = _F
								if pt.LIN_TAB.Frame and pt.LIN_TAB.Frame.Visible then
									pt.LIN_TAB:HideTab()
									for _, ot in _ip(ab.TABS or {}) do
										if ot.LIN_TAB and ot.LIN_TAB.Button and ot.LIN_TAB.Button.Visible then
											ot.LIN_TAB:ShowTab()
											break
										end
									end
								end
							end
						end
					end)
					ae.Modules[ah.name or ag] = nil
					ae.Modules[ah.Name or ag] = nil
				end
				ae.Modules[ag] = nil
			end
			ae.remove = ae.Remove
			function ae:Uninject()
				ae.Loaded = _F
				ae.loaded = _F
				for _, af in _pr(ae.Modules) do
					if af.Enabled then
						_pc(af.Toggle, af, _T)
					end
					for _, c in _ip(af.Connections or {}) do
						if type(c) == "function" then
							_pc(c)
						elseif type(c) == "table" or (_tf and _tf(c) == "RBXScriptConnection") then
							_pc(function()
								c:Disconnect()
							end)
						end
					end
				end
				for _, c in _ip(ae.Connections) do
					if type(c) == "function" then
						_pc(c)
					elseif type(c) == "table" or (_tf and _tf(c) == "RBXScriptConnection") then
						_pc(function()
							c:Disconnect()
						end)
					end
				end
				_pc(function()
					e:Unload()
				end)
			end
			ae.unload = ae.Uninject
			function ae:eachModule(fn)
				if type(fn) == "function" then
					for _, af in _pr(ae.Modules) do
						K(fn, af)
					end
				end
				return ae.moduleOrder
			end
			local function _kcd(c)
				if type(c) == "function" then
					return c()
				end
				if _tf(c) == "Instance" then
					return c:Destroy()
				end
				if c.Disconnect then
					return c:Disconnect()
				end
				if c.Destroy then
					return c:Destroy()
				end
				if c.Remove then
					return c:Remove()
				end
			end
			local function _kcm(m)
				local cs = m.Connections
				if type(cs) ~= "table" then
					return
				end
				local cp = table.clone(cs)
				table.clear(cs)
				for _, c in _ip(cp) do
					_pc(_kcd, c)
				end
			end
			local function af(ag, ah)
				ag.Options = ag.Options or {}
				ag.options = ag.Options
				ag.Connections = ag.Connections or {}
				function ag:Clean(c)
					if c then
						ag.Connections[#ag.Connections + 1] = c
					end
					return c
				end
				ag.clean = ag.Clean
				function ag:divider(ai)
					ah:AddDivider()
					if type(ai) == "string" and ai ~= "" then
						ah:AddLabel(L(ai))
					end
				end
				function ag:CreateToggle(o, p2)
					if type(o) == "string" then
						local p = type(p2) == "table" and p2 or {}
						p.Name = p.label or o
						p._key = o
						p.Default = p.default
						p.Tooltip = p.about or p.Tooltip
						p.Function = p.changed or p.Function
						o = p
					end
					o = type(o) == "table" and o or {}
					local ai = _ts(o._key or o.Name or "Toggle")
					local n = L(o.Name or ai)
					local aj = o.Default == _T or o.default == _T
					local fn = o.Function or o.changed
					local ak = { Name = n, name = ai, Enabled = aj, enabled = aj, Object = { Visible = _T }, row = {
						Visible = _T,
					} }
					local al = _F
					local tc = ah:AddToggle({
						Name = n,
						Default = aj,
						Tooltip = o.Tooltip or o.about,
						Callback = function(v)
							v = v == _T
							ak.Enabled = v
							ak.enabled = v
							if not al then
								K(fn, v)
							end
						end,
					})
					function ak:Toggle(v)
						local nv = v ~= nil and (v == _T) or not ak.Enabled
						ak.Enabled = nv
						ak.enabled = nv
						al = _T
						_pc(tc.SetValue, tc, nv)
						al = _F
						K(fn, nv)
					end
					function ak:flip()
						ak:Toggle()
					end
					function ak:set(v)
						ak:Toggle(v == _T)
					end
					ag.Options[ai] = ak
					ag.Options[n] = ak
					if aj and type(fn) == "function" then
						task.defer(function()
							K(fn, _T)
						end)
					end
					return ak
				end
				ag.toggle = ag.CreateToggle
				ag.imageToggle = ag.CreateToggle
				function ag:CreateSlider(o, p2)
					if type(o) == "string" then
						local p = type(p2) == "table" and p2 or {}
						p.Name = p.label or o
						p._key = o
						p.Min = p.min
						p.Max = p.max
						p.Default = p.default
						p.Decimal = p.decimal
						p.Suffix = p.suffix
						p.Tooltip = p.about
						p.Function = p.changed or p.Function
						o = p
					end
					o = type(o) == "table" and o or {}
					local ai = _ts(o._key or o.Name or "Slider")
					local n = L(o.Name or ai)
					local aj = _tn(o.Min or o.min) or 0
					local ak = _tn(o.Max or o.max) or 100
					if ak < aj then
						ak = aj
					end
					local al = _tn(o.Decimal or o.decimal) or 1
					local am = (al > 1) and (1 / al) or 1
					local an = _tn(o.Default or o.default) or aj
					if an < aj then
						an = aj
					end
					if an > ak then
						an = ak
					end
					local fn = o.Function or o.changed
					local ao = type(o.Suffix or o.suffix) == "string" and (o.Suffix or o.suffix) or ""
					local ap =
						{ Value = an, value = an, Min = aj, min = aj, Max = ak, max = ak, Object = { Visible = _T }, row = {
							Visible = _T,
						} }
					local aq = _F
					local sc = ah:AddSlider({
						Name = n,
						Min = aj,
						Max = ak == aj and (aj + am) or ak,
						Default = an,
						Increment = am,
						Suffix = ao,
						Tooltip = o.Tooltip or o.about,
						Callback = function(v)
							ap.Value = v
							ap.value = v
							if not aq then
								K(fn, v)
							end
						end,
					})
					function ap:SetValue(v)
						local nv = _tn(v) or ap.Value
						ap.Value = nv
						ap.value = nv
						aq = _T
						_pc(sc.SetValue, sc, nv)
						aq = _F
						K(fn, nv)
					end
					ap.set = ap.SetValue
					ag.Options[ai] = ap
					ag.Options[n] = ap
					return ap
				end
				ag.slider = ag.CreateSlider
				ag.guiSlider = ag.CreateSlider
				function ag:CreateTwoSlider(o, p2)
					if type(o) == "string" then
						local p = type(p2) == "table" and p2 or {}
						p.Name = p.label or o
						p._key = o
						p.Min = p.min
						p.Max = p.max
						p.DefaultMin = p.defaultMin
						p.DefaultMax = p.defaultMax
						p.Function = p.changed or p.Function
						o = p
					end
					o = type(o) == "table" and o or {}
					local ai = _ts(o._key or o.Name or "Range")
					local n = L(o.Name or ai)
					local aj = _tn(o.Min or o.min) or 0
					local ak = _tn(o.Max or o.max) or 100
					if ak < aj then
						ak = aj
					end
					local al = _tn(o.DefaultMin or o.defaultMin) or aj
					local am = _tn(o.DefaultMax or o.defaultMax) or ak
					local fn = o.Function or o.changed
					local an = { ValueMin = al, ValueMax = am, min = al, max = am, Object = { Visible = _T }, row = {
						Visible = _T,
					} }
					function an.random()
						local lo, hi = an.min, an.max
						if lo > hi then
							lo, hi = hi, lo
						end
						return lo + math.random() * (hi - lo)
					end
					function an:set(ao, ap)
						local nv = _tn(ap) or (ao and an.max or an.min)
						if ao then
							an.max = nv
							an.ValueMax = nv
						else
							an.min = nv
							an.ValueMin = nv
						end
						K(fn, an.min, an.max, ao)
					end
					ah:AddSlider({
						Name = n .. " Min",
						Min = aj,
						Max = ak == aj and (aj + 1) or ak,
						Default = al,
						Increment = 1,
						Callback = function(v)
							an.ValueMin = v
							an.min = v
							K(fn, an.min, an.max, _F)
						end,
					})
					ah:AddSlider({
						Name = n .. " Max",
						Min = aj,
						Max = ak == aj and (aj + 1) or ak,
						Default = am,
						Increment = 1,
						Callback = function(v)
							an.ValueMax = v
							an.max = v
							K(fn, an.min, an.max, _T)
						end,
					})
					ag.Options[ai] = an
					ag.Options[n] = an
					return an
				end
				ag.range = ag.CreateTwoSlider
				function ag:CreateDropdown(o, p2)
					if type(o) == "string" then
						local p = type(p2) == "table" and p2 or {}
						p.Name = p.label or o
						p._key = o
						p.List = p.list or p.options or p.choices
						p.Default = p.default
						p.Function = p.changed or p.Function
						o = p
					end
					o = type(o) == "table" and o or {}
					local ai = _ts(o._key or o.Name or "Dropdown")
					local n = L(o.Name or ai)
					local aj = type(o.List) == "table" and o.List or { "Default" }
					if #aj == 0 then
						aj = { "Default" }
					end
					local ak = {}
					for _, x in _ip(aj) do
						ak[#ak + 1] = _ts(x)
					end
					local al = o.Default and _ts(o.Default) or ak[1]
					local fn = o.Function or o.changed
					local am = { Value = al, value = al, List = ak, list = ak, Object = { Visible = _T }, row = {
						Visible = _T,
					} }
					local dc = ah:AddDropdown({
						Name = n,
						Options = ak,
						Default = al,
						Tooltip = o.Tooltip or o.about,
						Callback = function(v)
							am.Value = v
							am.value = v
							K(fn, v)
						end,
					})
					function am:SetValue(v)
						am.Value = _ts(v)
						am.value = am.Value
						_pc(dc.SetValue, dc, am.Value)
						K(fn, am.Value)
					end
					am.set = am.SetValue
					function am:setChoices(nl)
						local cl = {}
						for _, x in _ip(type(nl) == "table" and nl or {}) do
							cl[#cl + 1] = _ts(x)
						end
						if #cl == 0 then
							cl[1] = "Default"
						end
						am.List = cl
						am.list = cl
						_pc(dc.SetOptions, dc, cl)
					end
					ag.Options[ai] = am
					ag.Options[n] = am
					return am
				end
				ag.dropdown = ag.CreateDropdown
				function ag:chips(ai, p)
					p = type(p) == "table" and p or {}
					local aj = type(p.list or p.options or p.choices) == "table" and (p.list or p.options or p.choices)
						or {}
					local ak = {}
					for _, x in _ip(aj) do
						ak[#ak + 1] = _ts(x)
					end
					if #ak == 0 then
						ak[1] = "None"
					end
					local al = {}
					local am = {}
					if type(p.default) == "table" then
						for k, v in _pr(p.default) do
							local nm = (type(k) == "string" and v == _T) and k or (type(v) == "string" and v or nil)
							if nm then
								al[nm] = _T
								am[#am + 1] = nm
							end
						end
					end
					local an = { options = {}, enabled = al, row = { Visible = _T } }
					for _, nm in _ip(ak) do
						an.options[nm] = { enabled = al[nm] == _T }
					end
					ah:AddDropdown({
						Name = L(p.label or ai or "Options"),
						Options = ak,
						Multi = _T,
						Default = am,
						Callback = function(ao)
							for k in _pr(al) do
								al[k] = nil
							end
							for _, nm in _ip(ak) do
								an.options[nm].enabled = _F
							end
							if type(ao) == "table" then
								for _, nm in _ip(ao) do
									al[nm] = _T
									if an.options[nm] then
										an.options[nm].enabled = _T
									end
								end
							end
							K(p.changed, al)
						end,
					})
					ag.Options[_ts(ai or "Chips")] = an
					return an
				end
				function ag:CreateColorSlider(o, p2)
					if type(o) == "string" then
						local p = type(p2) == "table" and p2 or {}
						p.Name = p.label or o
						p._key = o
						p.DefaultHue = p.hue
						p.DefaultSat = p.sat
						p.DefaultValue = p.value
						p.DefaultOpacity = p.opacity
						p.Function = p.changed or p.Function
						o = p
					end
					o = type(o) == "table" and o or {}
					local ai = _ts(o._key or o.Name or "Color")
					local n = L(o.Name or ai)
					local h = _tn(o.DefaultHue or o.hue) or 0.72
					local s = _tn(o.DefaultSat or o.sat) or 0.62
					local aj = _tn(o.DefaultValue or o.value) or 0.96
					local op = _tn(o.DefaultOpacity or o.opacity) or 1
					local ak = _C3 and _C3.fromHSV(h, s, aj) or nil
					local fn = o.Function or o.changed
					local al = {
						Hue = h,
						Sat = s,
						Value = aj,
						Opacity = op,
						hue = h,
						sat = s,
						value = aj,
						opacity = op,
						RainbowValue = _F,
						rainbow = _F,
						Object = { Visible = _T },
						row = { Visible = _T },
					}
					ah:AddColorPicker({
						Name = n,
						Default = ak,
						Callback = function(c)
							if c and _C3 and _C3.toHSV then
								local ch, cs, cv = _C3.toHSV(c)
								al.Hue, al.Sat, al.Value = ch, cs, cv
								al.hue, al.sat, al.value = ch, cs, cv
							end
							K(fn, al.hue, al.sat, al.value, al.opacity)
						end,
					})
					ag.Options[ai] = al
					ag.Options[n] = al
					return al
				end
				ag.color = ag.CreateColorSlider
				function ag:CreateTextBox(o, p2)
					if type(o) == "string" then
						local p = type(p2) == "table" and p2 or {}
						p.Name = p.label or o
						p._key = o
						p.Default = p.default
						p.Placeholder = p.placeholder
						p.Function = p.changed or p.Function
						o = p
					end
					o = type(o) == "table" and o or {}
					local ai = _ts(o._key or o.Name or "Input")
					local n = L(o.Name or ai)
					local aj = _ts(o.Default or o.default or "")
					local fn = o.Function or o.changed
					local ak = { Value = aj, value = aj, Object = { Visible = _T }, row = { Visible = _T } }
					local tb = ah:AddTextbox({
						Name = n,
						Default = aj,
						Placeholder = L(_ts(o.Placeholder or o.placeholder or "")),
						Callback = function(v)
							ak.Value = _ts(v)
							ak.value = ak.Value
							K(fn, ak.Value)
						end,
					})
					function ak:SetValue(v)
						ak.Value = _ts(v or "")
						ak.value = ak.Value
						_pc(tb.SetValue, tb, ak.Value)
					end
					ak.set = ak.SetValue
					ag.Options[ai] = ak
					ag.Options[n] = ak
					return ak
				end
				ag.textbox = ag.CreateTextBox
				ag.font = ag.CreateTextBox
				function ag:CreateTextList(o, p2)
					if type(o) == "string" then
						local p = type(p2) == "table" and p2 or {}
						p.Name = p.label or o
						p._key = o
						p.Function = p.changed or p.Function
						o = p
					end
					o = type(o) == "table" and o or {}
					local ai = _ts(o._key or o.Name or "List")
					local n = L(o.Name or ai)
					local fn = o.Function or o.changed
					local aj = {
						ListValues = {},
						values = {},
						items = {},
						active = {},
						Object = { Visible = _T },
						row = { Visible = _T },
						update = { Event = R() },
					}
					ah:AddTextbox({
						Name = n,
						Default = "",
						Placeholder = "Comma-separated entries",
						Callback = function(v)
							local ak = {}
							for al in _ts(v):gmatch("[^,]+") do
								local t = al:match("^%s*(.-)%s*$")
								if t ~= "" then
									ak[#ak + 1] = t
								end
							end
							aj.ListValues = ak
							aj.values = ak
							aj.items = ak
							aj.active = ak
							aj.update.Event:Fire(ak)
							K(fn, ak)
						end,
					})
					ag.Options[ai] = aj
					ag.Options[n] = aj
					return aj
				end
				ag.list = ag.CreateTextList
				ag.itemList = ag.CreateTextList
				function ag:CreateTargets(o)
					o = type(o) == "table" and o or {}
					local ai = (o.Players ~= _F) and (o.players ~= _F)
					local aj = (o.NPCs == _T) or (o.npcs == _T)
					local ak = (o.Walls == _T) or (o.walls == _T)
					local al = (o.Invisible == _T) or (o.invisible == _T)
					local tP, tN, tW, tI =
						{ Enabled = ai, enabled = ai },
						{ Enabled = aj, enabled = aj },
						{ Enabled = ak, enabled = ak },
						{ Enabled = al, enabled = al }
					local am = {
						Players = tP,
						NPCs = tN,
						Walls = tW,
						Invisible = tI,
						players = tP,
						npcs = tN,
						walls = tW,
						invisible = tI,
						Object = { Visible = _T },
						row = { Visible = _T },
					}
					ah:AddToggle({
						Name = "Target Players",
						Default = ai,
						Callback = function(v)
							v = v == _T
							tP.Enabled = v
							tP.enabled = v
						end,
					})
					if o.NPCs ~= nil or o.npcs ~= nil then
						ah:AddToggle({
							Name = "Target NPCs",
							Default = aj,
							Callback = function(v)
								v = v == _T
								tN.Enabled = v
								tN.enabled = v
							end,
						})
					end
					if o.Walls ~= nil or o.walls ~= nil then
						ah:AddToggle({
							Name = "Ignore Walls",
							Default = ak,
							Callback = function(v)
								v = v == _T
								tW.Enabled = v
								tW.enabled = v
							end,
						})
					end
					ag.Options["Targets"] = am
					return am
				end
				ag.targets = ag.CreateTargets
				function ag:CreateButton(o, p2)
					if type(o) == "string" then
						local p = type(p2) == "table" and p2 or {}
						p.Name = p.label or o
						p.Function = p.clicked or p.changed or p.Function
						o = p
					end
					o = type(o) == "table" and o or {}
					local fn = o.Function or o.clicked
					return ah:AddButton({
						Name = L(o.Name or "Action"),
						Callback = function()
							K(fn)
						end,
					})
				end
				ag.button = ag.CreateButton
				ag.guiButton = ag.CreateButton
				for k, ai in _pr(ad) do
					_rs(ag, k, function(_, aj, ak)
						return ai(ak or {}, ah, ag, aj)
					end)
				end
			end
			local ag = {}
			local function ah(ai)
				local aj = _ts(ai or "Misc")
				local ak = L(aj)
				if ae._tabs[aj] then
					return ae._tabs[aj]
				end
				local _kc = ({ Main = "Left", Friends = "Right", Targets = "Right" })[aj]
				local al = _kc and ae._ktab or nil
				ag[aj] = 0
				local am = R()
				local an
				local function _ensureTab()
					if al then
						return al
					end
					if _kc then
						al = ae._ktab or ab:AddTab("Players")
						ae._ktab = al
						_pc(function()
							if al.LIN_TAB and al.LIN_TAB.SetLayoutOrder then
								al.LIN_TAB:SetLayoutOrder(90)
							end
						end)
					else
						al = ab:AddTab(ak)
						if not ae._kfirstTab then
							ae._kfirstTab = al
							_pc(function()
								if al.LIN_TAB and al.LIN_TAB.ShowTab then
									al.LIN_TAB:ShowTab()
								end
							end)
						end
					end
					if an then
						an._kuiTab = al
					end
					return al
				end
				if _kc then
					_ensureTab()
				end
				an = {
					Name = ak,
					name = aj,
					Modules = {},
					modules = {},
					Options = _sm({}, {
						__index = function(self, k)
							local ao =
								{ enabled = _F, Enabled = _F, value = 1, Value = 1, hue = 0.72, sat = 0.6, Opacity = 1, opacity = 1 }
							_rs(self, k, ao)
							return ao
						end,
					}),
					update = { Event = am },
					_kuiTab = al,
					_ensureTab = _ensureTab,
				}
				an.options = an.Options
				function an:CreateModule(ao, ap)
					local aq
					if type(ao) == "string" then
						aq = type(ap) == "table" and ap or {}
						aq.Name = ao
						aq.Function = aq.toggled or aq.Function
						aq.Tooltip = aq.about or aq.Tooltip
					else
						aq = type(ao) == "table" and ao or {}
					end
					local ar = _ts(aq.Name or ("Module_" .. _ts(ae.moduleCount + 1)))
					if ae.Modules[ar] then
						ae:Remove(ar)
					end
					local as = L(ar)
					local at, au, av = Z(as, as, ak, aq.Tooltip)
					local aw = at and (not q:IsPremium())
					local ax = (not aw) and aq.Function or nil
					if aw then
						aq.Function = nil
						aq.toggled = nil
					end
					ag[aj] = (ag[aj] or 0) + 1
					local ay = (ag[aj] % 2 == 1) and "Left" or "Right"
					local _tTab = _ensureTab()
					if _tTab.LIN_TAB and _tTab.LIN_TAB.Button then
						_tTab.LIN_TAB.Button.Visible = _T
					end
					local az = _tTab:AddSection({ Name = au, Side = ay })
					local aA = {
						Name = as,
						name = ar,
						Enabled = _F,
						enabled = _F,
						Bind = type(aq.Bind) == "table" and aq.Bind or {},
						Connections = {},
						Options = {},
						_sec = az,
					}
					af(aA, az)
					local aB = _F
					local aC
					aC = az:AddToggle({
						Name = aw and "Enabled [PREMIUM]" or "Enabled",
						Default = _F,
						Tooltip = av,
						Callback = function(aD)
							aD = aD == _T
							if aB then
								return
							end
							if aw then
								if aD then
									aB = _T
									_pc(aC.SetValue, aC, _F)
									aB = _F
									q:NotifyLocked(e, as)
								end
								return
							end
							if aD == aA.Enabled then
								return
							end
							aA.Enabled = aD
							aA.enabled = aD
							if not aD then
								_kcm(aA)
							end
							if type(ax) == "function" then
								_tks(K, ax, aD)
							end
						end,
					})
					function aA:Toggle(aD)
						if aw then
							aB = _T
							_pc(aC.SetValue, aC, _F)
							aB = _F
							q:NotifyLocked(e, as)
							return
						end
						local aE = not aA.Enabled
						aA.Enabled = aE
						aA.enabled = aE
						aB = _T
						_pc(aC.SetValue, aC, aE)
						aB = _F
						if not aE then
							_kcm(aA)
						end
						if type(ax) == "function" then
							_tks(K, ax, aE)
						end
					end
					aA.flip = aA.Toggle
					function aA:enable()
						if not aA.Enabled then
							aA:Toggle()
						end
					end
					function aA:disable()
						if aA.Enabled then
							aA:Toggle()
						end
					end
					if aw then
						D(aA, { "Enabled", "enabled" })
					end
					ae.moduleCount = ae.moduleCount + 1
					ae.moduleOrder[ae.moduleCount] = aA
					ae.Modules[ar] = aA
					ae.Modules[as] = aA
					an.Modules[ar] = aA
					an.modules[ar] = aA
					return aA
				end
				an.module = an.CreateModule
				an.legitModule = an.CreateModule
				ae._tabs[aj] = an
				ae._tabs[ak] = an
				if _kc then
					an._sec = al:AddSection({ Name = L(aj), Side = _kc })
					af(an, an._sec)
					an.colorUpdate = { Event = R() }
					an.active = {}
					if aj == "Main" then
						an:CreateToggle({
							Name = "Teams by server",
							Default = _T,
							Tooltip = "Players on your team are not targeted.",
						})
						an:CreateToggle({
							Name = "Use team color",
							Default = _T,
							Tooltip = "ESP, chams, tags and radar use each player's team color.",
						})
					elseif aj == "Friends" then
						an:CreateToggle({
							Name = "Use friends",
							Default = _T,
							Tooltip = "Players in Friend names are never targeted.",
						})
						an:CreateToggle({
							Name = "Recolor visuals",
							Default = _T,
							Tooltip = "Draw friends in the friends color.",
						})
						an:CreateColorSlider({
							Name = "Friends color",
							DefaultHue = 0.44,
							DefaultSat = 0.7,
							DefaultValue = 1,
							Function = function()
								an.colorUpdate.Event:Fire()
							end,
						})
					end
					if aj ~= "Main" then
						an:CreateTextList({
							Name = aj == "Friends" and "Friend names" or "Target names",
							Function = function(l)
								an.active = l
								an.update.Event:Fire()
							end,
						})
					end
				end
				return an
			end
			ae.Categories = _sm({}, {
				__index = function(self, k)
					local c = ah(k)
					_rs(self, k, c)
					return c
				end,
			})
			ae.categories = ae.Categories
			local function _kdrag(f)
				local U = game:GetService("UserInputService")
				if not U then
					return
				end
				local d, s, p
				ae:Clean(U.InputBegan:Connect(function(i)
					if i.UserInputType ~= Enum.UserInputType.MouseButton1 or not f.Visible or not ae.menuOpen then
						return
					end
					local m, a, z = i.Position, f.AbsolutePosition, f.AbsoluteSize
					if m.X >= a.X and m.Y >= a.Y and m.X <= a.X + z.X and m.Y <= a.Y + z.Y then
						d, s, p = _T, m, f.Position
					end
				end))
				ae:Clean(U.InputEnded:Connect(function(i)
					if i.UserInputType == Enum.UserInputType.MouseButton1 then
						d = _F
					end
				end))
				ae:Clean(U.InputChanged:Connect(function(i)
					if d and i.UserInputType == Enum.UserInputType.MouseMovement then
						local dl = i.Position - s
						f.Position = _un(p.X.Scale, p.X.Offset + dl.X, p.Y.Scale, p.Y.Offset + dl.Y)
					end
				end))
			end
			function ae:overlay(ai, aj)
				aj = type(aj) == "table" and aj or {}
				local n = ae._kov or 0
				ae._kov = n + 1
				local f = _iw("Frame")
				f.Name = _ts(ai)
				f.BackgroundTransparency = 1
				f.Size = _uo(220, 220)
				f.Position = _uo(16, 96 + n * 236)
				f.Visible = _F
				f.Parent = e._root
				_kdrag(f)
				local fn = aj.toggled or aj.Function
				aj.toggled = nil
				aj.Function = function(on)
					f.Visible = on == _T
					if type(fn) == "function" then
						return fn(on)
					end
				end
				local m = ah("Overlay"):CreateModule(ai, aj)
				m.frame = f
				m.switch = m
				return m
			end
			function ae:categoryWindow(ai, aj)
				local c = ah(ai)
				if not c._sec then
					local _tTab = c._ensureTab and c._ensureTab() or c._kuiTab
					if _tTab and _tTab.LIN_TAB and _tTab.LIN_TAB.Button then
						_tTab.LIN_TAB.Button.Visible = _T
					end
					c._sec = _tTab:AddSection({ Name = L(ai), Side = "Left" })
					af(c, c._sec)
				end
				return c
			end
			ae.categoryList = ae.categoryWindow
			ae.components = _sm(ad, {
				__newindex = function(self, k, fn)
					_rs(self, k, fn)
				end,
			})
			w = ae
			return ae
		end
		function aa.Hypnosis()
			if y then
				return y
			end
			local ab = Y("KATALYST", g)
			local H = {
				_win = ab,
				_tabs = {},
				Settings = {},
				Notify = function(_, ac, ad, ae)
					if ad == nil then
						e:Notify({ Title = "KATALYST", Description = L(_ts(ac or "")), Duration = 4 })
					else
						e:Notify({ Title = L(_ts(ac)), Description = L(_ts(ad)), Duration = ae or 4 })
					end
				end,
			}
			function H:Tab(ac)
				ac = L(_ts(ac or "Main"))
				if H._tabs[ac] then
					return H._tabs[ac]
				end
				local ad = ab:AddTab(ac)
				local ae = 1
				local T = {
					_kuiTab = ad,
					_nextCol = function()
						local af = (ae % 2 == 1) and "Left" or "Right"
						ae = ae + 1
						return af
					end,
				}
				function T:Section(af, ag)
					local ah = ag or T._nextCol()
					local ai = L(af or "General")
					local aj = ad:AddSection({ Name = ai, Side = ah })
					local S = { _sec = aj }
					function S:AddToggle(ak)
						ak = type(ak) == "table" and ak or {}
						local al = L(ak.Name or ak.Text or ak.Title or "Toggle")
						local am, an, ao = Z(al, ai, ac, ak.Tooltip)
						local ap = am and (not q:IsPremium())
						local aq = (not ap) and ak.Callback or nil
						if ap then
							ak.Callback = nil
						end
						local ar = _F
						local kt
						kt = aj:AddToggle({
							Name = an,
							Default = (ak.Default == _T) and not ap,
							Tooltip = ao,
							Callback = function(v)
								if ar then
									return
								end
								if ap then
									if v then
										ar = _T
										_pc(kt.SetValue, kt, _F)
										ar = _F
										q:NotifyLocked(e, al)
									end
									return
								end
								K(aq, v)
							end,
						})
						return kt
					end
					function S:AddSlider(ak)
						ak = type(ak) == "table" and ak or {}
						local mn = _tn(ak.Min) or 0
						local mx = _tn(ak.Max) or 100
						if mx < mn then
							mx = mn
						end
						local al = _tn(ak.Increment) or (ak.Float and 0.1 or 1)
						return aj:AddSlider({
							Name = L(ak.Name or ak.Text or "Slider"),
							Min = mn,
							Max = mx == mn and (mn + al) or mx,
							Default = _tn(ak.Default) or mn,
							Increment = al,
							Suffix = _ts(ak.Suffix or ""),
							Callback = function(v)
								K(ak.Callback, v)
							end,
						})
					end
					function S:AddDropdown(ak)
						ak = type(ak) == "table" and ak or {}
						local al = type(ak.Options or ak.List or ak.Values) == "table"
								and (ak.Options or ak.List or ak.Values)
							or { "None" }
						if #al == 0 then
							al = { "None" }
						end
						return aj:AddDropdown({
							Name = L(ak.Name or ak.Text or "Dropdown"),
							Options = al,
							Default = ak.Default or al[1],
							Multi = ak.Multi == _T,
							Callback = function(v)
								K(ak.Callback, v)
							end,
						})
					end
					function S:AddButton(ak)
						if type(ak) == "string" then
							ak = { Name = ak }
						end
						ak = ak or {}
						return aj:AddButton({
							Name = L(ak.Name or ak.Text or "Button"),
							Callback = function()
								K(ak.Callback or ak.Func)
							end,
						})
					end
					function S:AddInput(ak)
						ak = type(ak) == "table" and ak or {}
						return aj:AddTextbox({
							Name = L(ak.Name or ak.Text or "Input"),
							Default = _ts(ak.Default or ""),
							Placeholder = L(_ts(ak.Placeholder or "")),
							Numeric = ak.Numeric == _T,
							Callback = function(v)
								K(ak.Callback, v)
							end,
						})
					end
					function S:AddColorPicker(ak)
						ak = type(ak) == "table" and ak or {}
						return aj:AddColorPicker({
							Name = L(ak.Name or ak.Text or "Color"),
							Default = ak.Default or (_C3 and _cr(139, 92, 246)),
							Callback = function(c)
								K(ak.Callback, c)
							end,
						})
					end
					function S:AddKeybind(ak)
						ak = type(ak) == "table" and ak or {}
						return aj:AddKeybind({
							Name = L(ak.Name or ak.Text or "Keybind"),
							Default = Q(ak.Default),
							AllowUnbound = _T,
							ChangedCallback = function(k)
								K(ak.Callback or ak.ChangedCallback, k)
							end,
						})
					end
					function S:AddLabel(ak)
						return aj:AddLabel(L(_ts(ak or " ")))
					end
					return S
				end
				H._tabs[ac] = T
				return T
			end
			y = H
			return H
		end
		function aa.HypnosisV2(ab, ac)
			if z then
				return z
			end
			local ad = Y("KATALYST", g)
			ab = type(ab) == "table" and ab or {}
			local ae = {}
			if type(ab.Settings) == "table" then
				for k, v in _pr(ab.Settings) do
					ae[k] = v
				end
			end
			local af = {}
			local ag = {}
			ab.Settings = B(ae, af, {})
			q:WatchLockedProxy(ab.Settings, ag)
			ab.IsPremium = q:IsPremium()
			local ah = {}
			local function ai(aj)
				aj = L(_ts(aj or "Main"))
				if ah[aj] then
					return ah[aj], aj
				end
				local t = ad:AddTab(aj)
				ah[aj] = t
				return t, aj
			end
			ab.Notify = function(aj, a, b, c)
				local ak, al, am = a, b, c
				if aj ~= ab then
					ak, al, am = aj, a, b
				end
				if al == nil then
					e:Notify({ Title = "KATALYST", Description = L(_ts(ak or "")), Duration = 4 })
				else
					e:Notify({ Title = L(_ts(ak or "KATALYST")), Description = L(_ts(al)), Duration = _tn(am) or 4 })
				end
			end
			ab.TabPages = _sm({}, {
				__index = function(self, aj)
					local ak, al = ai(aj)
					local am = {
						_kuiTab = ak,
						_tabName = al,
						FindFirstChild = function()
							return nil
						end,
						FindFirstChildOfClass = function()
							return nil
						end,
						GetChildren = function()
							return {}
						end,
					}
					local an = {
						_kuiTab = ak,
						_tabName = al,
						FindFirstChild = function(_, ao)
							if ao == "Scroll" then
								return am
							end
							return nil
						end,
						FindFirstChildOfClass = function()
							return nil
						end,
						GetChildren = function()
							return {}
						end,
					}
					_rs(self, aj, an)
					return an
				end,
			})
			local function aj()
				return _sm({ Visible = _T, Size = _U2 and _un() or {} }, {
					__index = function()
						return function()
							return aj()
						end
					end,
				})
			end
			local UI = {}
			function UI.createTwoColumnLayout(ak)
				local kt = (type(ak) == "table" and ak._kuiTab) or ai("Main")
				local tn = (type(ak) == "table" and ak._tabName) or "Main"
				return { _kuiTab = kt, _tabName = tn, _side = "Left" }, { _kuiTab = kt, _tabName = tn, _side = "Right" }
			end
			function UI.createCard(ak, al, am)
				local kt = (type(ak) == "table" and ak._kuiTab) or ai("Main")
				local tn = (type(ak) == "table" and ak._tabName) or "Main"
				local an = (type(ak) == "table" and ak._side) or "Left"
				local ao = L(_ts(al or "Section"))
				local ap = kt:AddSection({ Name = ao, Side = an })
				return { _kuiTab = kt, _tabName = tn, _secName = ao, _sec = ap, _side = an }
			end
			function UI.createCategory(ak, al)
				local am = type(ak) == "table" and ak._sec or nil
				if am then
					am:AddDivider()
					am:AddLabel(L(_ts(al or "")))
				end
				return ak
			end
			function UI._SetupKeybindButton()
				return aj()
			end
			local function ak(al)
				if type(al) == "table" and al._sec then
					return al._sec, al._secName or "Controls", al._tabName or "Main"
				end
				local kt, tn = ai("Main")
				if type(al) == "table" and al._kuiTab then
					kt = al._kuiTab
					tn = al._tabName or "Main"
				end
				local am = kt:AddSection({ Name = "Controls", Side = (type(al) == "table" and al._side) or "Left" })
				if type(al) == "table" then
					al._sec = am
					al._secName = "Controls"
				end
				return am, "Controls", tn
			end
			local function al(am, an, ao)
				if am and type(ac) == "function" then
					_pc(ac, am, an, ao)
				elseif am then
					ab.Settings[am] = an
				end
			end
			local function _v2Key(am, rawName, explicitKey, suffix)
				if type(explicitKey) == "string" and explicitKey ~= "" then
					return explicitKey
				end
				local mn = type(am) == "table" and am._modName or nil
				local rn = _ts(rawName or "")
				local sf = suffix or ""
				if mn and mn ~= "" then
					return mn .. "_" .. rn .. sf
				end
				return rn .. sf
			end
			function UI.addLabel(am, an)
				local sec = ak(am)
				local lb = sec:AddLabel(L(_ts(an or " ")))
				local w = { _ctrl = lb }
				local function setT(a, b)
					local txt = (a == w) and b or a
					local nt = L(_ts(txt or " "))
					if nt == "" then
						nt = " "
					end
					_pc(lb.SetText, lb, nt)
				end
				w.Set = setT
				w.SetText = setT
				w.setValue = setT
				return w
			end
			function UI.createFunctionModule(am, an, ao, ap, aq, ar, as)
				local kt = (type(am) == "table" and am._kuiTab) or ai("Main")
				local tn = (type(am) == "table" and am._tabName) or "Main"
				local at = (type(am) == "table" and am._side) or "Left"
				local rawMod = _ts(an or "Feature")
				local au = L(rawMod)
				local av, aw, ax = Z(au, au, tn, nil)
				local ay = av and (not q:IsPremium())
				local az = (not ay) and ap or nil
				ap = nil
				local aA = (type(am) == "table" and am._sec) or kt:AddSection({ Name = au, Side = at })
				local aB = rawMod .. "_Enabled"
				local st = (as == _T) and not ay
				if ay then
					ae[aB] = _F
					if not af[aB] then
						af[aB] = _T
						ag[#ag + 1] = aB
					end
				end
				local aC = _F
				local aD
				aD = aA:AddToggle({
					Name = aw,
					Default = st,
					Tooltip = ax,
					Callback = function(v)
						v = v == _T
						if aC then
							return
						end
						if ay then
							if v then
								aC = _T
								_pc(aD.SetValue, aD, _F)
								aC = _F
								q:NotifyLocked(e, au)
							end
							return
						end
						ae[aB] = v
						K(az, v)
					end,
				})
				al(aB, st, function(v)
					v = v == _T
					if ay then
						if v then
							aC = _T
							_pc(aD.SetValue, aD, _F)
							aC = _F
							q:NotifyLocked(e, au)
						end
						return
					end
					ae[aB] = v
					aC = _T
					_pc(aD.SetValue, aD, v)
					aC = _F
					K(az, v)
				end)
				if ao and _ts(ao) ~= "None" and aA.AddKeybind then
					local kc = Q(ao)
					if kc then
						_pc(aA.AddKeybind, aA, {
							Name = au .. " Bind",
							Default = kc,
							AllowUnbound = _T,
							ChangedCallback = function(aE)
								K(aq, aE and aE.Name or "None")
							end,
						})
					end
				end
				local aE = {
					_sec = aA,
					_secName = au,
					_modName = rawMod,
					_tabName = tn,
					_kuiTab = kt,
					_side = at,
					_toggle = aD,
					SetState = function(_, v)
						v = v == _T
						if ay then
							if v then
								aC = _T
								_pc(aD.SetValue, aD, _F)
								aC = _F
								q:NotifyLocked(e, au)
							end
							return
						end
						ae[aB] = v
						aC = _T
						_pc(aD.SetValue, aD, v)
						aC = _F
						K(az, v)
					end,
				}
				return aE
			end
			function UI.addTextToggle(am, an, ao, ap, aq, ar)
				local as, at, au = ak(am)
				local rawName = _ts(an or "Toggle")
				local av = L(rawName)
				local aw, ax, ay = Z(av, at, au, nil)
				local az = aw and (not q:IsPremium())
				local aA = (not az) and ap or nil
				ap = nil
				local aB = _v2Key(am, rawName, aq)
				local st = (ao == _T) and not az
				if az then
					ae[aB] = _F
					if not af[aB] then
						af[aB] = _T
						ag[#ag + 1] = aB
					end
				elseif ae[rawName] == nil then
					ae[rawName] = st
				end
				local aC = _F
				local t
				t = as:AddToggle({
					Name = ax,
					Default = st,
					Tooltip = ay,
					Callback = function(v)
						v = v == _T
						if aC then
							return
						end
						if az then
							if v then
								aC = _T
								_pc(t.SetValue, t, _F)
								aC = _F
								q:NotifyLocked(e, av)
							end
							return
						end
						ae[aB] = v
						if rawName ~= aB and not af[rawName] then
							ae[rawName] = v
						end
						if
							v
							and type(am) == "table"
							and am._modName
							and am._modName ~= "GUI Changer"
							and am.SetState
							and ae[am._modName .. "_Enabled"] == _F
						then
							_pc(am.SetState, am, _T)
						end
						K(aA, v)
					end,
				})
				al(aB, st, function(v)
					v = v == _T
					if az then
						if v then
							aC = _T
							_pc(t.SetValue, t, _F)
							aC = _F
							q:NotifyLocked(e, av)
						end
						return
					end
					ae[aB] = v
					if rawName ~= aB and not af[rawName] then
						ae[rawName] = v
					end
					aC = _T
					_pc(t.SetValue, t, v)
					aC = _F
					K(aA, v)
				end)
				return {
					Set = function(_, v)
						v = v == _T
						if az then
							if v then
								aC = _T
								_pc(t.SetValue, t, _F)
								aC = _F
								q:NotifyLocked(e, av)
							end
							return
						end
						_pc(t.SetValue, t, v)
					end,
					Get = function()
						if az then
							return _F
						end
						return t:GetValue()
					end,
				}
			end
			function UI.addInlineChoices(am, an, ao, ap, aq)
				local ar = ak(am)
				an = type(an) == "table" and an or { "Default" }
				if #an == 0 then
					an = { "Default" }
				end
				local as = {}
				for _, v in _ip(an) do
					as[#as + 1] = _ts(v)
				end
				local at = _tn(ao) or 1
				local au = as[at] or as[1]
				local av = _v2Key(am, "Choice_" .. _ts(as[1]), aq)
				local aw = _F
				local d = ar:AddDropdown({
					Name = L(_ts(aq or "Mode")),
					Options = as,
					Default = au,
					Callback = function(ax)
						local ay = 1
						for i, az in _ip(as) do
							if az == ax then
								ay = i
								break
							end
						end
						ab.Settings[av] = ax
						if not aw then
							K(ap, ax, ay)
						end
					end,
				})
				al(av, au, function(v)
					ab.Settings[av] = v
					aw = _T
					_pc(d.SetValue, d, _ts(v))
					aw = _F
					K(ap, v)
				end)
				return d
			end
			function UI.addSlider(am, an, ao, ap, aq, ar, as, at, au)
				local av = ak(am)
				au = type(au) == "table" and au or {}
				local rawName = _ts(an or "Slider")
				local aw = L(rawName)
				local ax = _v2Key(am, rawName, at)
				local mn = _tn(ao) or 0
				local mx = _tn(ap) or 100
				if mx < mn then
					mx = mn
				end
				local ay = _tn(au.Increment or au.Step or au.step) or (ar and 0.1 or 1)
				if ay <= 0 then
					ay = ar and 0.1 or 1
				end
				local az = _tn(aq) or mn
				if az < mn then
					az = mn
				end
				if az > mx then
					az = mx
				end
				local aA = _F
				local s = av:AddSlider({
					Name = aw,
					Min = mn,
					Max = mx == mn and (mn + ay) or mx,
					Default = az,
					Increment = ay,
					Suffix = _ts(au.Suffix or ""),
					Callback = function(v)
						ab.Settings[ax] = v
						if rawName ~= ax then
							ab.Settings[rawName] = v
						end
						if not aA then
							K(as, v)
						end
					end,
				})
				al(ax, az, function(v)
					local n = _tn(v) or az
					ab.Settings[ax] = n
					if rawName ~= ax then
						ab.Settings[rawName] = n
					end
					aA = _T
					_pc(s.SetValue, s, n)
					aA = _F
					K(as, n)
				end)
				return {
					Set = function(_, v)
						_pc(s.SetValue, s, v)
					end,
					Get = function()
						return s:GetValue()
					end,
				}
			end
			function UI.addColorOption(am, an, ao, ap, aq)
				local ar = ak(am)
				local rawName = _ts(an or "Color")
				local as = L(rawName)
				local at = _v2Key(am, rawName, aq, "_Color")
				local au = ao or (_C3 and _cr(139, 92, 246))
				local function _toCol(c)
					if _tf and _tf(c) == "Color3" then
						return c
					end
					if type(c) == "table" and #c >= 3 and _C3 and _C3.new then
						return _cn(_tn(c[1]) or 1, _tn(c[2]) or 1, _tn(c[3]) or 1)
					end
					return au
				end
				local function _toArr(c)
					local col = _toCol(c)
					return col and { col.R, col.G, col.B } or { 1, 1, 1 }
				end
				local cp = ar:AddColorPicker({
					Name = as,
					Default = au,
					Callback = function(c)
						ab.Settings[at] = _toArr(c)
						K(ap, c, _T)
					end,
				})
				al(at, _toArr(au), function(c)
					local col = _toCol(c)
					ab.Settings[at] = _toArr(col)
					_pc(cp.SetValue, cp, col)
					K(ap, col, _F)
				end)
				return cp
			end
			function UI.addButton(am, an, ao)
				local ap = ak(am)
				return ap:AddButton({
					Name = L(_ts(an or "Action")),
					Callback = function()
						K(ao)
					end,
				})
			end
			function UI.addDropdown(am, an, ao, ap, aq, ar)
				local as = ak(am)
				local rawName = _ts(an or "Dropdown")
				local at = L(rawName)
				local au = _v2Key(am, rawName, ar)
				local function _buildList(src)
					local av = type(src) == "function" and src() or src
					if type(av) ~= "table" or #av == 0 then
						av = { _ts(ap or "None") }
					end
					local aw, seen = {}, {}
					for _, v in _ip(av) do
						local sv = _ts(v)
						if sv ~= "" and not seen[sv] then
							seen[sv] = _T
							aw[#aw + 1] = sv
						end
					end
					if #aw == 0 then
						aw[1] = "None"
					end
					return aw
				end
				local aw = _buildList(ao)
				local ax = _ts(ap or aw[1])
				local ay = _F
				local d = as:AddDropdown({
					Name = at,
					Options = aw,
					Default = ax,
					Callback = function(v)
						ab.Settings[au] = v
						if not ay then
							K(aq, v, _T)
						end
					end,
				})
				al(au, ax, function(v)
					ab.Settings[au] = v
					ay = _T
					_pc(d.SetValue, d, _ts(v))
					ay = _F
					K(aq, v, _F)
				end)
				local dw = {
					_ctrl = d,
					SetValue = function(_, v)
						ay = _T
						ab.Settings[au] = _ts(v)
						_pc(d.SetValue, d, _ts(v))
						ay = _F
					end,
					GetValue = function()
						return d:GetValue()
					end,
					Refresh = function(_, nl)
						local list = _buildList(nl ~= nil and nl or ao)
						_pc(d.SetOptions, d, list)
						return list
					end,
				}
				dw.SetOptions = dw.Refresh
				return dw
			end
			function UI.addInput(am, an, ao, ap, aq)
				local ar = ak(am)
				local rawName = _ts(an or "CustomName")
				local as = _v2Key(am, rawName, aq)
				local at = _ts(ao or "")
				local au = _F
				local tb = ar:AddTextbox({
					Name = L(_ts(an or "Input")),
					Default = at,
					Placeholder = L(_ts(an or "")),
					Callback = function(v)
						ab.Settings[as] = v
						if not au then
							K(ap, v, _T)
						end
					end,
				})
				al(as, at, function(v)
					ab.Settings[as] = _ts(v or "")
					au = _T
					_pc(tb.SetValue, tb, _ts(v or ""))
					au = _F
					K(ap, _ts(v or ""), _F)
				end)
				return tb
			end
			function UI.addCustomNameInput(am, an, ao, ap, aq)
				return UI.addInput(am, an, ao, ap, aq)
			end
			local am = { UI = UI, Win = ad, Notify = ab.Notify }
			z = am
			return am
		end
		function aa.HypnosisClassic()
			if A then
				return A
			end
			local ab = Y("KATALYST", g)
			local C = {}
			local ac = {}
			local function ad(ae)
				if type(ae) == "table" and ae._kuiTab then
					return ae
				end
				local af = L(_ts(ae or "Main"))
				if ac[af] then
					return ac[af]
				end
				local kt = ab:AddTab(af)
				local ag = {
					Name = af,
					_kuiTab = kt,
					_lastSec = nil,
					_col = 1,
					_GetSection = function(self, ah)
						if self._lastSec then
							return self._lastSec
						end
						return C.createSection(self, ah or af)
					end,
					_rawParent = function(self)
						if self._rawHost and self._rawHost.Parent then
							return self._rawHost
						end
						local ah = self._kuiTab:AddSection({ Name = af .. " Info", Side = "Left" })
						local ai = ah.BOX and ah.BOX.Container
						if ai then
							ai.ChildAdded:Connect(function(ch)
								if ah.BOX and ah.BOX.Resize then
									_pc(ah.BOX.Resize, ah.BOX)
								end
								if ch and ch.GetPropertyChangedSignal then
									ch:GetPropertyChangedSignal("Size"):Connect(function()
										if ah.BOX and ah.BOX.Resize then
											_pc(ah.BOX.Resize, ah.BOX)
										end
									end)
								end
							end)
						end
						self._rawHost = ai
						return ai
					end,
				}
				ac[af] = ag
				return ag
			end
			local function ae(af)
				if type(af) == "table" then
					if af._kuiSec then
						return af._kuiSec, af.Name or "Section", af._tabName or "Main"
					end
					if af._kuiTab then
						local s = af:_GetSection(af.Name or "General")
						return s._kuiSec, s.Name or "General", af.Name or "Main"
					end
				end
				local t = ad("Main")
				local s = t:_GetSection("General")
				return s._kuiSec, "General", "Main"
			end
			function C.switchTab(af) end
			function C.toggleUI(af)
				if af == nil then
					_pc(e.Toggle, e)
				else
					_pc(e.SetVisible, e, af == _T)
				end
			end
			function C.showNotification(af, ag, ah)
				if ag == nil then
					e:Notify({ Title = "KATALYST", Description = L(_ts(af or "")), Duration = 4 })
				else
					e:Notify({ Title = L(_ts(af)), Description = L(_ts(ag)), Duration = _tn(ah) or 4 })
				end
			end
			function C.createTab(af, ag, ah, ai)
				return ad(af)
			end
			function C.createSection(af, ag, ah)
				local t = ad(af)
				t._col = (t._col or 0) + 1
				local ai = (t._col % 2 == 1) and "Left" or "Right"
				local aj = L(_ts(ag or "Section"))
				local ak = t._kuiTab:AddSection({ Name = aj, Side = ai })
				local al = { _kuiSec = ak, _kuiTab = t._kuiTab, Name = aj, _tabName = t.Name }
				t._lastSec = al
				return al
			end
			function C.createToggle(af, ag, ah, ai, aj, ak)
				local al, am, an = ae(af)
				local ao = L(_ts(ag or "Toggle"))
				local ap, aq, ar = Z(ao, am, an, nil)
				local as = ap and (not q:IsPremium())
				local at = (not as) and ai or nil
				ai = nil
				local au = (ah == _T) and not as
				local av = { Value = au }
				local aw = _F
				local kt
				kt = al:AddToggle({
					Name = aq,
					Default = au,
					Tooltip = ar,
					Callback = function(v)
						v = v == _T
						if aw then
							return
						end
						if as then
							if v then
								aw = _T
								_pc(kt.SetValue, kt, _F)
								aw = _F
								q:NotifyLocked(e, ao)
							end
							return
						end
						av.Value = v
						K(at, v)
					end,
				})
				local function ax(a, b, c)
					local v, fireCb
					if a == av then
						v, fireCb = b, c
					else
						v, fireCb = a, b
					end
					v = v == _T
					if as then
						if v then
							aw = _T
							_pc(kt.SetValue, kt, _F)
							aw = _F
							q:NotifyLocked(e, ao)
						end
						return
					end
					local prev = av.Value
					av.Value = v
					aw = _T
					_pc(kt.SetValue, kt, v)
					aw = _F
					if fireCb ~= _F and v ~= prev then
						K(at, v)
					end
				end
				av.Set = ax
				av.setValue = ax
				av.SetValue = ax
				function av:Get()
					if as then
						return _F
					end
					return av.Value
				end
				av.addSubToggle = function(a, b, c, d)
					if a == av then
						return C.createToggle(af, b, c, d)
					end
					return C.createToggle(af, a, b, c)
				end
				if as then
					D(av, { "Value" })
				end
				return av
			end
			function C.createSubToggle(af, ag, ah, ai)
				return C.createToggle(af, "  " .. _ts(ag or "Option"), ah, ai)
			end
			function C.createCollapsibleToggle(af, ag, ah, ai)
				local aj, ak, al = ae(af)
				local am = (type(af) == "table" and af._kuiSec) and af or { _kuiSec = aj, Name = ak, _tabName = al }
				local an = C.createToggle(am, ag, ah, ai)
				an.content = am
				function an:AddToggle(ao)
					ao = ao or {}
					return C.createToggle(am, ao.Name or ao.Text or "Option", ao.Default, ao.Callback)
				end
				function an:AddSlider(ao)
					ao = ao or {}
					return C.createSlider(
						am,
						ao.Name or ao.Text or "Slider",
						ao.Min or 0,
						ao.Max or 100,
						ao.Default or 0,
						ao.Callback,
						nil,
						ao.Increment or ao.Step,
						ao.Suffix or ao.ValueSuffix or ao.ValueName
					)
				end
				function an:AddDropdown(ao)
					ao = ao or {}
					return C.createSelector(
						am,
						ao.Name or ao.Text or "Select",
						ao.Options or ao.List or {},
						ao.Default,
						ao.Callback
					)
				end
				function an:AddButton(ao)
					ao = ao or {}
					return C.createButton(am, ao.Name or ao.Text or "Action", ao.ButtonText or "RUN", ao.Callback)
				end
				function an:AddColor(ao)
					ao = ao or {}
					return C.createColorWheel(am, ao.Name or ao.Text or "Color", ao.Default, ao.Callback)
				end
				an.AddColorpicker = an.AddColor
				an.AddColorPicker = an.AddColor
				an.addSubToggle = function(a, b, c, d)
					if a == an then
						return C.createToggle(am, b, c, d)
					end
					return C.createToggle(am, a, b, c)
				end
				return an
			end
			function C.createCollapsibleGroup(af, ag)
				local ah = C.createSection(type(af) == "table" and af._kuiTab and af or ad("Main"), ag)
				ah.content = ah
				function ah:AddToggle(ai)
					ai = ai or {}
					return C.createToggle(ah, ai.Name or "Option", ai.Default, ai.Callback)
				end
				function ah:AddSlider(ai)
					ai = ai or {}
					return C.createSlider(
						ah,
						ai.Name or "Slider",
						ai.Min or 0,
						ai.Max or 100,
						ai.Default or 0,
						ai.Callback,
						nil,
						ai.Increment or ai.Step,
						ai.Suffix or ai.ValueSuffix or ai.ValueName
					)
				end
				function ah:AddDropdown(ai)
					ai = ai or {}
					return C.createSelector(
						ah,
						ai.Name or "Select",
						ai.Options or ai.List or {},
						ai.Default,
						ai.Callback
					)
				end
				function ah:AddButton(ai)
					ai = ai or {}
					return C.createButton(ah, ai.Name or "Action", ai.ButtonText or "RUN", ai.Callback)
				end
				function ah:AddColor(ai)
					ai = ai or {}
					return C.createColorWheel(ah, ai.Name or "Color", ai.Default, ai.Callback)
				end
				ah.AddColorpicker = ah.AddColor
				ah.AddColorPicker = ah.AddColor
				ah.addSubToggle = function(a, b, c, d)
					if a == ah then
						return C.createToggle(ah, b, c, d)
					end
					return C.createToggle(ah, a, b, c)
				end
				return ah
			end
			function C.createSlider(af, ag, ah, ai, aj, ak, al, am, an)
				local ao = ae(af)
				local mn = _tn(ah) or 0
				local mx = _tn(ai) or 100
				if mx < mn then
					mx = mn
				end
				local ap = _tn(am) or 1
				local aq = _tn(aj) or mn
				if aq < mn then
					aq = mn
				end
				if aq > mx then
					aq = mx
				end
				local ar = { Value = aq }
				local ks = ao:AddSlider({
					Name = L(_ts(ag or "Slider")),
					Min = mn,
					Max = mx == mn and (mn + ap) or mx,
					Default = aq,
					Increment = ap,
					Suffix = _ts(an or ""),
					Callback = function(v)
						ar.Value = v
						K(ak, v)
					end,
				})
				local function as(a, b)
					local v = (a == ar) and b or a
					ar.Value = _tn(v) or ar.Value
					_pc(ks.SetValue, ks, ar.Value)
				end
				ar.Set = as
				ar.setValue = as
				ar.SetValue = as
				function ar:Get()
					return ar.Value
				end
				return ar
			end
			function C.createSliderFloat(af, ag, ah, ai, aj, ak, al, am)
				return C.createSlider(af, ag, ah, ai, aj, ak, nil, al or 0.1, am)
			end
			function C.createButton(af, ag, ah, ai)
				local aj = ae(af)
				local fn = type(ah) == "function" and ah or ai
				local ak = L(_ts(ag or ah or "Button"))
				return aj:AddButton({
					Name = ak,
					Callback = function()
						K(fn)
					end,
				})
			end
			function C.createSelector(af, ag, ah, ai, aj, ak)
				local al = ae(af)
				local _hasVals = type(ai) == "table" and (type(ak) == "function" or aj ~= nil)
				local _vals = _hasVals and ai or nil
				local an, ao
				if _hasVals then
					an = aj
					ao = ak
				elseif type(ak) == "function" then
					an = aj
					ao = ak
				elseif type(aj) == "function" then
					an = ai
					ao = aj
				else
					an = aj ~= nil and aj or ai
					ao = ak
				end
				local _l2v, _v2l = {}, {}
				local function _rebuildMaps(lbs, vls)
					local out, seen = {}, {}
					_l2v, _v2l = {}, {}
					lbs = type(lbs) == "table" and lbs or {}
					for i, v in _ip(lbs) do
						local lb = _ts(v)
						if lb ~= "" and not seen[lb] then
							seen[lb] = _T
							out[#out + 1] = lb
							local rv = (type(vls) == "table" and vls[i] ~= nil) and vls[i] or lb
							_l2v[lb] = rv
							_v2l[rv] = lb
							_v2l[_ts(rv)] = lb
						end
					end
					if #out == 0 then
						out[1] = "None"
						_l2v["None"] = "None"
						_v2l["None"] = "None"
					end
					return out
				end
				local am = _rebuildMaps(ah, _vals)
				local _dispDef = (_v2l[an] or (an ~= nil and _v2l[_ts(an)])) or am[1]
				local _initVal = _l2v[_dispDef]
				if _initVal == nil then
					_initVal = _dispDef
				end
				local aq = { Value = _initVal }
				local _sil = _F
				local kd = al:AddDropdown({
					Name = L(_ts(ag or "Select")),
					Options = am,
					Default = _dispDef,
					Callback = function(v)
						local rv = _l2v[v]
						if rv == nil then
							rv = v
						end
						aq.Value = rv
						if not _sil then
							K(ao, rv)
						end
					end,
				})
				local function ar(a, b)
					local v = (a == aq) and b or a
					local lb = _v2l[v] or (v ~= nil and _v2l[_ts(v)]) or (_l2v[v] ~= nil and v) or _ts(v or am[1])
					local rv = _l2v[lb]
					aq.Value = rv ~= nil and rv or v
					_sil = _T
					_pc(kd.SetValue, kd, lb)
					_sil = _F
				end
				aq.Set = ar
				aq.setValue = ar
				aq.SetValue = ar
				function aq:Get()
					return aq.Value
				end
				local function _ref(a, b, c, d)
					local nl, nv, ns
					if a == aq then
						nl, nv, ns = b, c, d
					else
						nl, nv, ns = a, b, c
					end
					if type(nv) ~= "table" then
						ns = nv
						nv = nil
					end
					am = _rebuildMaps(nl, nv)
					_pc(kd.SetOptions, kd, am)
					if ns ~= nil and type(ns) ~= "boolean" then
						ar(ns)
					end
				end
				aq.Refresh = _ref
				aq.refreshOptions = _ref
				aq.updateOptions = _ref
				return aq
			end
			function C.createMultiSelector(af, ag, ah, ai, aj)
				local ak = ae(af)
				ah = type(ah) == "table" and ah or { "None" }
				local al = {}
				for _, v in _ip(ah) do
					al[#al + 1] = _ts(v)
				end
				if #al == 0 then
					al[1] = "None"
				end
				local am = {}
				local an = {}
				if type(ai) == "table" then
					for k, v in _pr(ai) do
						local ao = (type(k) == "string" and v == _T) and k or (type(v) == "string" and v or nil)
						if ao then
							an[ao] = _T
							am[#am + 1] = ao
						end
					end
				end
				local ao = { Value = an }
				local kd = ak:AddDropdown({
					Name = L(_ts(ag or "Multi Select")),
					Options = al,
					Multi = _T,
					Default = am,
					Callback = function(ap)
						local m = {}
						if type(ap) == "table" then
							for _, aq in _ip(ap) do
								m[aq] = _T
							end
						end
						ao.Value = m
						K(aj, m)
					end,
				})
				local function ap(a, b)
					local v = (a == ao) and b or a
					local aq, m = {}, {}
					if type(v) == "table" then
						for kk, vv in _pr(v) do
							local ar = (type(kk) == "string" and vv == _T) and kk or (
									type(vv) == "string" and vv or nil
								)
							if ar then
								m[ar] = _T
								aq[#aq + 1] = ar
							end
						end
					end
					ao.Value = m
					_pc(kd.SetValue, kd, aq)
				end
				ao.Set = ap
				ao.setValue = ap
				ao.SetValue = ap
				function ao:Get()
					return ao.Value
				end
				local function _refM(a, b)
					local aq = (a == ao) and b or a
					local nl = {}
					for _, x in _ip(type(aq) == "table" and aq or {}) do
						nl[#nl + 1] = _ts(x)
					end
					if #nl == 0 then
						nl[1] = "None"
					end
					_pc(kd.SetOptions, kd, nl)
				end
				ao.Refresh = _refM
				ao.refreshOptions = _refM
				ao.updateOptions = _refM
				return ao
			end
			function C.createCollapsibleHeader(af, ag, ah)
				return C.createCollapsibleGroup(af, ag, ah)
			end
			function C.createHueSlider(af, ag, ah, ai)
				return C.createColorWheel(af, ag, ah, ai)
			end
			function C.createDropdown(af, ag, ah, ai, aj)
				return C.createSelector(af, ag, ah, ai, aj)
			end
			function C.createInput(af, ag, ah, ai, aj)
				local ak = ae(af)
				if type(ai) == "function" and aj == nil then
					aj = ai
					ai = ah
					ah = ""
				end
				local al = { Value = _ts(ah or "") }
				local tb = ak:AddTextbox({
					Name = L(_ts(ag or "Input")),
					Default = al.Value,
					Placeholder = L(_ts(ai or "")),
					Callback = function(v)
						al.Value = v
						K(aj, v)
					end,
				})
				local function _setIn(a, b)
					local v = (a == al) and b or a
					al.Value = _ts(v or "")
					_pc(tb.SetValue, tb, al.Value)
				end
				al.Set = _setIn
				al.setValue = _setIn
				al.SetValue = _setIn
				function al:Get()
					return al.Value
				end
				return al
			end
			function C.createColorWheel(af, ag, ah, ai)
				local aj = ae(af)
				local ak = ah or (_C3 and _cr(139, 92, 246))
				local al = { Value = ak }
				local cp = aj:AddColorPicker({
					Name = L(_ts(ag or "Color")),
					Default = ak,
					Callback = function(c)
						al.Value = c
						K(ai, c)
					end,
				})
				local function _setCol(a, b)
					local c = (a == al) and b or a
					if c ~= nil then
						al.Value = c
						_pc(cp.SetValue, cp, c)
					end
				end
				al.Set = _setCol
				al.setValue = _setCol
				al.SetValue = _setCol
				function al:Get()
					return al.Value
				end
				return al
			end
			function C.createLabel(af, ag)
				local ah = ae(af)
				local ai = ah:AddLabel(L(_ts(ag or " ")))
				local aj = {}
				local function _setLb(a, b)
					local t = (a == aj) and b or a
					_pc(ai.SetText, ai, L(_ts(t or " ")))
				end
				aj.Set = _setLb
				aj.SetText = _setLb
				aj.setValue = _setLb
				return aj
			end
			function C.createKeybindButton(af, ag, ah)
				local ai = ae(af)
				return ai:AddKeybind({
					Name = "Keybind",
					Default = Q(ag),
					AllowUnbound = _T,
					ChangedCallback = function(k)
						K(ah, k)
					end,
				})
			end
			A = C
			return C
		end
		return aa
	end
end
