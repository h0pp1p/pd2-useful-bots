if not Network:is_server() then
	return
end

-- Stop bots revive objective if someone else starts reviving
Hooks:PostHook(PlayerDamage, "pause_downed_timer", "pause_downed_timer_ub", function(self, timer, peer_id)
	if not peer_id then
		return
	end

	local reviving_bot = UsefulBots:get_assigned_bot(self._unit, "revive")
	if reviving_bot then
		UsefulBots:stop_revive_objective(reviving_bot, self._unit)
	end
end)

Hooks:PostHook(PlayerDamage, "revive", "revive_ub", function(self)
	UsefulBots:stop_assist_objective(self._unit)
end)

Hooks:PostHook(PlayerDamage, "pre_destroy", "pre_destroy_ub", function(self)
	UsefulBots:stop_assist_objective(self._unit)
end)
