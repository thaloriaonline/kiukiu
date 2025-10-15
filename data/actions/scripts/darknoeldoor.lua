function onUse(cid, item, frompos, item2, topos)
	if getPlayerStorageValue(cid,151151)  == 1 then
		if (item.itemid == 1223) then
			doTransformItem(item.uid, item.itemid+1)
			topos = {x=topos.x, y=topos.y, z=topos.z}
			doTeleportThing(cid,topos)
			end
	else
		doPlayerSendTextMessage(cid,22,"You do not have permission to open this door.")
	end
return true
end