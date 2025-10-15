function onUse(cid, item, frompos, item2, topos)
gatepos = {x=32910, y=32196, z=15, stackpos=1}
gatepos1 = {x=32911, y=32196, z=15, stackpos=1}
gatepos2 = {x=32910, y=32197, z=15, stackpos=1}
gatepos3 = {x=32911, y=32197, z=15, stackpos=1}
getgate = getThingfromPos(gatepos)
getgate1 = getThingfromPos(gatepos1)
getgate2 = getThingfromPos(gatepos2)
getgate3 = getThingfromPos(gatepos3)

if item.actionid == 51940 and item.itemid == 1945 then
doCreateItem(1284,1,gatepos)
doCreateItem(1284,1,gatepos1)
doCreateItem(1284,1,gatepos2)
doCreateItem(1284,1,gatepos3)
doRemoveItem(getgate.uid,1)
doRemoveItem(getgate1.uid,1)
doRemoveItem(getgate2.uid,1)
doRemoveItem(getgate3.uid,1)
doTransformItem(item.uid,item.itemid+1)
elseif item.actionid == 51940 and item.itemid == 1946 then
doCreateItem(598,1,gatepos)
doCreateItem(598,1,gatepos1)
doCreateItem(598,1,gatepos2)
doCreateItem(598,1,gatepos3)
doRemoveItem(getgate.uid,1)
doRemoveItem(getgate1.uid,1)
doRemoveItem(getgate2.uid,1)
doRemoveItem(getgate3.uid,1)
doTransformItem(item.uid,item.itemid-1)
else
doPlayerSendCancel(cid,"Sorry not possible.")
end
  return 1
  end