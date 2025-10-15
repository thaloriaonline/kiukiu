function onUse(cid, item, frompos, item2, topos)
-- Ponte cima
gatepos = {x=32410, y=32231, z=10, stackpos=0}
gatepos1 = {x=32411, y=32231, z=10, stackpos=0}
gatepos2 = {x=32412, y=32231, z=10, stackpos=0}
getgate = getThingfromPos(gatepos)
getgate1 = getThingfromPos(gatepos1)
getgate2 = getThingfromPos(gatepos2)
-- Ponte Baixo
gatepos3 = {x=32410, y=32232, z=10, stackpos=0}
gatepos4 = {x=32411, y=32232, z=10, stackpos=0}
gatepos5 = {x=32412, y=32232, z=10, stackpos=0}
getgate3 = getThingfromPos(gatepos3)
getgate4 = getThingfromPos(gatepos3)
getgate5 = getThingfromPos(gatepos3)

if item.itemid == 1945 and item.actionid == 63633 then	
	if getgate.itemid == 493 and getgate1.itemid == 493 and getgate2.itemid == 493 then		
		doRemoveItem(getgate.uid,1)
		doRemoveItem(getgate1.uid,1)
		doRemoveItem(getgate2.uid,1)
		doCreateItem(1284,1,gatepos)
		doCreateItem(1284,1,gatepos1)
		doCreateItem(1284,1,gatepos2)
		doRemoveItem(getgate3.uid,1)
		doCreateItem(1284,1,gatepos3)
		doCreateItem(1284,1,gatepos4)
		doCreateItem(1284,1,gatepos5)
	elseif getgate.itemid == 1284 and getgate1.itemid == 1284 and getgate2.itemid == 1284 then
		doRemoveItem(getgate.uid,1)
		doRemoveItem(getgate1.uid,1)
		doRemoveItem(getgate2.uid,1)
		doCreateItem(493,1,gatepos)
		doCreateItem(4799,1,gatepos)
		doCreateItem(493,1,gatepos1)
		doCreateItem(493,1,gatepos2)
		doCreateItem(493,1,gatepos3)
		doCreateItem(4799,1,gatepos3)
		doCreateItem(493,1,gatepos4)
		doCreateItem(493,1,gatepos5)
	end
doTransformItem(item.uid,item.itemid+1)
elseif item.itemid == 1946 and item.actionid == 63633 then	
	if getgate.itemid == 493 and getgate1.itemid == 493 and getgate2.itemid == 493 then		
		doRemoveItem(getgate.uid,1)
		doRemoveItem(getgate1.uid,1)
		doRemoveItem(getgate2.uid,1)
		doCreateItem(1284,1,gatepos)
		doCreateItem(1284,1,gatepos1)
		doCreateItem(1284,1,gatepos2)
		doRemoveItem(getgate3.uid,1)
		doCreateItem(1284,1,gatepos3)
		doCreateItem(1284,1,gatepos4)
		doCreateItem(1284,1,gatepos5)
	elseif getgate.itemid == 1284 and getgate1.itemid == 1284 and getgate2.itemid == 1284 then
		doRemoveItem(getgate.uid,1)
		doRemoveItem(getgate1.uid,1)
		doRemoveItem(getgate2.uid,1)
		doCreateItem(493,1,gatepos)
		doCreateItem(4799,1,gatepos)
		doCreateItem(493,1,gatepos1)
		doCreateItem(493,1,gatepos2)
		doCreateItem(493,1,gatepos3)
		doCreateItem(4799,1,gatepos3)
		doCreateItem(493,1,gatepos4)
		doCreateItem(493,1,gatepos5)
	end
doTransformItem(item.uid,item.itemid-1)
else
	doPlayerSendCancel(cid,"Sorry not possible.")
end
  return 1
  end