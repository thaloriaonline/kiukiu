function onStepIn(cid, item, position, fromPosition)
	if not isPlayer(cid) then
		return true
	end

	if getPlayerLevel(cid) >= 50 then
		return true
	else
		doTeleportThing(cid,fromPosition)
		doPlayerSendTextMessage(cid,22,"Only level 50 or above can enter.")
	end
	return true
end
