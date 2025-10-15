function onStepIn(cid, item, position, fromPosition)
	if not isPlayer(cid) then
		return true
	end

	if (getPlayerStorageValue(cid,10274)  == 1 or getPlayerStorageValue(cid,10275)  == 1 or getPlayerStorageValue(cid,10276)  == 1 or getPlayerStorageValue(cid,10277)  == 1 or getPlayerStorageValue(cid,10278)  == 1 or getPlayerStorageValue(cid,10279)  == 1 or getPlayerStorageValue(cid,10280)  == 1) then
		doPlayerSendTextMessage(cid,19,'This path will take you to the dreaded pits of hell room.')
	else
		doTeleportThing(cid,fromPosition)
		doPlayerSendTextMessage(cid,22,"You need to complete at least one throne from the Pits of Inferno Quest.")
	end
	return true
end
