function onStepIn(cid, item, position, lastPosition)
	if(getPlayerStorageValue(cid, 253) < 1 and getPlayerStorageValue(cid, 250) == 1 and getPlayerStorageValue(cid, 252) == 1) then
		setPlayerStorageValue(cid, 253, 1)
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You visited Venore. Now head to Cormaya.")
	end
	return true
end

