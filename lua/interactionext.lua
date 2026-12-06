if not Network:is_server() then
	return
end

-- Stop bots revive objective if someone else starts reviving
Hooks:PreHook(ReviveInteractionExt, "_at_interact_start", "_at_interact_start_ub", function(self, player)
	self._reviving_unit = player
end)

Hooks:PreHook(ReviveInteractionExt, "_at_interact_interupt", "_at_interact_interupt_ub", function(self, player)
	if self._reviving_unit == player then
		self._reviving_unit = nil
	end
end)

Hooks:PreHook(ReviveInteractionExt, "remove_interact", "remove_interact_ub", function(self)
	UsefulBots:stop_assist_objective(self._unit)
	self._reviving_unit = nil
	self._block_revive_SO = nil
end)

Hooks:PreHook(ReviveInteractionExt, "set_active", "set_active_ub", function(self, active)
	if not active then
		UsefulBots:stop_assist_objective(self._unit)
		self._reviving_unit = nil
		self._block_revive_SO = nil
	end
end)

Hooks:PostHook(ReviveInteractionExt, "set_waypoint_paused", "set_waypoint_paused_ub", function(self, paused)
	if paused then
		self._block_revive_SO = self._block_revive_SO and self._block_revive_SO + 1 or 1
	else
		self._block_revive_SO = self._block_revive_SO and self._block_revive_SO > 1 and self._block_revive_SO - 1 or nil
		return
	end

	local reviving_bot = UsefulBots:get_assigned_bot(self._unit, "revive")
	if reviving_bot and self._reviving_unit ~= reviving_bot then
		UsefulBots:stop_revive_objective(reviving_bot, self._unit)
	end
end)
