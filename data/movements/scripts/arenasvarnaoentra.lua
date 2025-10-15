function onStepIn(cid, item, position, fromPosition)
	if not isPlayer(cid) then
		return true
	end

	if getPlayerStorageValue(cid,42351) == 1 then 
		return true
	elseif getPlayerStorageValue(cid,42355) >= 1 then 
		return true
	elseif getPlayerStorageValue(cid,42355) >= 2 then 
		return true
	elseif getPlayerStorageValue(cid,42355) == 3 then 
		return true
	else
		doTeleportThing(cid,fromPosition)
		doPlayerSendTextMessage(cid,22,"You do not have permission to open this door.")
	end
	return true
end
