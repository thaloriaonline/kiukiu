function onUse(cid, item, frompos, item2, topos)
gatepos = {x=32225, y=32276, z=8, stackpos=1}
getgate = getThingfromPos(gatepos)

if item.actionid == 44480 and item.itemid == 1945 then
doCreateItem(410,1,{x=32225, y=32276, z=8}) 
doTransformItem(item.uid,item.itemid+1)
elseif item.actionid == 44480 and item.itemid == 1946 then
doRemoveItem(getTileItemById({x=32225, y=32276, z=8}, 410).uid, 1)
-- doRemoveItem(getTileItemById({x=32225, y=32276, z=9}, 410).uid, 1)
-- doRemoveItem(getTileItemById({x=32225, y=32276, z=10}, 351).uid, 1)
doCreateItem(351,1,{x=32225, y=32276, z=8})
-- doCreateItem(351,1,{x=32225, y=32276, z=9})
-- doCreateItem(424,1,{x=32225, y=32276, z=10})    
doTransformItem(item.uid,item.itemid-1)
else
doPlayerSendCancel(cid,"Sorry not possible.")
end
  return 1
  end