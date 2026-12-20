-- The archive has no licensing: this stands in for the old premium module and reports everything as unlocked.
return function()
	return function(opts)
		opts = type(opts) == "table" and opts or {}
		local premium = {}
		function premium:IsPremium()
			return _T
		end
		function premium:GetTierLabel()
			return "FREE"
		end
		function premium:GetStatusSummary()
			return "Archive build: every feature is free"
		end
		function premium:GetSavedKey()
			return ""
		end
		function premium:WatchLockedProxy() end
		function premium:ActivateKeyAndReload()
			return _T, "Every feature is already free in the archive."
		end
		function premium:ClassifyCandidate()
			return _F
		end
		function premium:RegisterFeature()
			return _F
		end
		function premium:IsFeatureLocked()
			return _F
		end
		function premium:GetLockedCount()
			return 0, 0
		end
		function premium:FormatLabel(label)
			return _ts(label)
		end
		function premium:FormatTooltip(tooltip)
			return tooltip
		end
		function premium:NotifyLocked() end
		return premium
	end
end
