function onStepIn(cid, item, position, lastPosition, fromPosition, toPosition, actor)
	if isMonster(cid) then
		doTeleportThing(cid, {x = 33255, y = 32329, z = 7}, true)
		doSendMagicEffect(getThingPos(cid), CONST_ME_MAGIC_RED)
		return true
	end

	local requiredStorage = 548751
	local playerStorage = getPlayerStorageValue(cid, requiredStorage)

	if playerStorage == nil or playerStorage <= 0 then
		doTeleportThing(cid, {x = 33255, y = 32329, z = 7}, true)
		doSendMagicEffect(getThingPos(cid), CONST_ME_MAGIC_RED)
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "An elemental magic is blocking the passage.")
	end

	return true
end
