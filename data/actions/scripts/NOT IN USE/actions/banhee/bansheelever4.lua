function onUse(cid, item, frompos, item2, topos)
leverpos1 = {x=32910, y=32196, z=15, stackpos=1}
leverpos2 = {x=32911, y=32196, z=15, stackpos=1}
leverpos3 = {x=32910, y=32197, z=15, stackpos=1}
leverpos4 = {x=32911, y=32197, z=15, stackpos=1}
leverpos5 = {x=32911, y=32197, z=15, stackpos=1}

lvgate1 = getThingfromPos(leverpos1)
lvgate2 = getThingfromPos(leverpos2)
lvgate3 = getThingfromPos(leverpos3)
lvgate4 = getThingfromPos(leverpos4)
lvgate5 = getThingfromPos(leverpos5)
	
	if item.itemid == 1945 then
		setPlayerStorageValue(cid, 50551, 1)
		doTransformItem(item.uid, item.itemid+1)
	elseif item.itemid == 1946 then
		setPlayerStorageValue(cid, 50551, 0)
		doTransformItem(item.uid, item.itemid-1)
	end
return true
end



