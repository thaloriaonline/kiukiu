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
	
	if item.itemid == 1945 and getPlayerStorageValue(cid,50551)  == 1 then
		setPlayerStorageValue(cid, 50551, 2)
		doTransformItem(item.uid, item.itemid+1)
	elseif item.itemid == 1945 and getPlayerStorageValue(cid,50551)  ~= 1 then
		setPlayerStorageValue(cid, 50551, 0)
		doRemoveItem(lvgate1.uid,1)
		doRemoveItem(lvgate3.uid,1)
		doRemoveItem(lvgate4.uid,1)
		doRemoveItem(lvgate5.uid,1)		
		local itam1 = doCreateItem(1945,1,leverpos1)
		local itam3 = doCreateItem(1945,1,leverpos3)
		local itam4 = doCreateItem(1945,1,leverpos4)
		local itam5 = doCreateItem(1945,1,leverpos5)		
		doSetItemActionId(itam1,10101)
		doSetItemActionId(itam3,10103)
		doSetItemActionId(itam4,10104)
		doSetItemActionId(itam5,10105)
		doSendMagicEffect(leverpos1, 10)
		doSendMagicEffect(leverpos3, 10)
		doSendMagicEffect(leverpos4, 10)
		doSendMagicEffect(leverpos5, 10)		
	elseif item.itemid == 1946 then
		setPlayerStorageValue(cid, 50551, 0)
		doRemoveItem(lvgate1.uid,1)
		doRemoveItem(lvgate2.uid,1)
		doRemoveItem(lvgate3.uid,1)
		doRemoveItem(lvgate4.uid,1)
		doRemoveItem(lvgate5.uid,1)		
		local itam1 = doCreateItem(1945,1,leverpos1)
		local itam2 = doCreateItem(1945,1,leverpos2)
		local itam3 = doCreateItem(1945,1,leverpos3)
		local itam4 = doCreateItem(1945,1,leverpos4)
		local itam5 = doCreateItem(1945,1,leverpos5)		
		-- doSetItemActionId(itam1,10101)
		-- doSetItemActionId(itam2,10102)
		-- doSetItemActionId(itam3,10103)
		-- doSetItemActionId(itam4,10104)
		-- doSetItemActionId(itam5,10105)
		doSendMagicEffect(leverpos1, 10)
		doSendMagicEffect(leverpos2, 10)
		doSendMagicEffect(leverpos3, 10)
		doSendMagicEffect(leverpos4, 10)
		doSendMagicEffect(leverpos5, 10)
		doTransformItem(item.uid, item.itemid-1)
	else
		doSendMagicEffect(leverpos1, 10)
		doSendMagicEffect(leverpos2, 10)
		doSendMagicEffect(leverpos3, 10)
		doSendMagicEffect(leverpos4, 10)
		doSendMagicEffect(leverpos5, 10)
	end
return true
end



