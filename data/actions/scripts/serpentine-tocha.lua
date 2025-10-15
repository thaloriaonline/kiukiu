function onUse(cid, item, frompos, item2, topos)
gatepos = {x=33151, y=32866, z=8, stackpos=1}
getgate = getThingfromPos(gatepos)


if item.actionid == 57941 and item.itemid == 2058 then
doRemoveItem(getgate.uid,1)
doTransformItem(item.uid,item.itemid+1)
elseif item.actionid == 57941 and item.itemid == 2059 then
doCreateItem(1100,1,gatepos)
doTransformItem(item.uid,item.itemid-1)
else
doPlayerSendCancel(cid,"Sorry not possible.")
end
  return 1
  end

