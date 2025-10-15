function onUse(cid, item, frompos, item2, topos)
local cidPosition = getCreaturePosition(cid)
	if getPlayerStorageValue(cid,7040) >= 1 then
		if cidPosition.y > topos.y then
			doTeleportThing(cid, {x=topos.x,y=topos.y-1,z=topos.z}, TRUE)
		else
			doTeleportThing(cid, {x=topos.x,y=topos.y+1,z=topos.z}, TRUE)
		end
	return TRUE
	else
		doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "The door is sealed against unwanted intruders.")
		return TRUE
	end
return false
end 

