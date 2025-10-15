function onStepIn(cid, item, position, lastPosition, fromPosition, toPosition, actor)
	if isMonster(cid) then
		return TRUE
	end

	if not(isPremium(cid) == true) then	
		doPlayerSendCancel(cid, "You need a Premium Account to pass.")	
		doTeleportThing(cid, fromPosition, TRUE)	
	end
	return true
end