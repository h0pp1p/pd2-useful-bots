local _chk_wants_to_take_cover_original = CopLogicAttack._chk_wants_to_take_cover
function CopLogicAttack._chk_wants_to_take_cover(data, ...)
	if data.is_team_ai then
		if data.unit:movement()._should_stay then
			return false
		elseif data.unit:character_damage():health_ratio() < 0.5 then
			return true
		end
	end
	return _chk_wants_to_take_cover_original(data, ...)
end
