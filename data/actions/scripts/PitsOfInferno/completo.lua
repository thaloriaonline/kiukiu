function onUse(cid, item, frompos, item2, topos)
	if (getPlayerStorageValue(cid,10274)  == 1 or getPlayerStorageValue(cid,10275)  == 1 or getPlayerStorageValue(cid,10276)  == 1 or getPlayerStorageValue(cid,10277)  == 1 or getPlayerStorageValue(cid,10278)  == 1 or getPlayerStorageValue(cid,10279)  == 1 or getPlayerStorageValue(cid,10280)  == 1) then
		if (item.itemid == 1223) then
			doTransformItem(item.uid, item.itemid+1)
			topos = {x=topos.x, y=topos.y, z=topos.z}
			doTeleportThing(cid,topos)
			end
	else
		doPlayerSendTextMessage(cid,22,"You need to complete at least one throne from the Pits of Inferno Quest.")
	end
return true
end