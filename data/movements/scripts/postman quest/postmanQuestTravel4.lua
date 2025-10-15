function onStepIn(cid, item, position, lastPosition)
	if(getPlayerStorageValue(cid, 254) < 1 and getPlayerStorageValue(cid, 250) == 1 and getPlayerStorageValue(cid, 253) == 1) then
		setPlayerStorageValue(cid, 254, 1)
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You visited Cormaya. Now head to the Kevin's Post Office.")
	end
	return true
end