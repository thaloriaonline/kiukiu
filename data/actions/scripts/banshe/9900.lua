function onUse(cid, item, frompos, item2, topos)
	if item.actionid == 9900 and getPlayerStorageValue(cid, 20007) >= 1 then
		if(item.itemid == 1223) then
		doTransformItem(item.uid, item.itemid+1)
		topos = {x=topos.x, y=topos.y, z=topos.z}
		doTeleportThing(cid,topos)
		
		elseif(item.itemid == 1225) then
		doTransformItem(item.uid, item.itemid+1)
		topos = {x=topos.x, y=topos.y, z=topos.z}
		doTeleportThing(cid,topos)

		else
			doPlayerSendTextMessage(cid,22,'The door is sealed against unwanted intruders. Talk to The Queen Of The Banshee.')
		end
	else	 
		doPlayerSendTextMessage(cid,22,'The door is sealed against unwanted intruders. Talk to The Queen Of The Banshee.')
	end
	return TRUE
end
