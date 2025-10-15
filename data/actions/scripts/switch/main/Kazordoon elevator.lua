function onUse(cid, item, frompos, item2, topos)
  local config = {
	LPossUp   = {x=32636, y=31881, z=2},
    LPossDown = {x=32636, y=31881, z=7},
    LIdLever  = {1945, 1946},
  }	
  
  if getTileInfo(config.LPossDown).creatures >= 1 and item.itemid == config.LIdLever[1] then
    doTeleportThing(cid, config.LPossUp)
	doSendMagicEffect(getThingPos(cid), 10)
	doTransformItem(item.uid, item.itemid+1)
	return true
	
  elseif getTileInfo(config.LPossDown).creatures >= 1 and item.itemid == config.LIdLever[2] then	
    doTeleportThing(cid, config.LPossUp)
	doSendMagicEffect(getThingPos(cid), 10)
	doTransformItem(item.uid, item.itemid-1)
	return true
  end	
  

  if getTileInfo(config.LPossUp).creatures >= 1 and item.itemid == config.LIdLever[1] then
    doTeleportThing(cid, config.LPossDown)
	doSendMagicEffect(getThingPos(cid), 10)
	doTransformItem(item.uid, item.itemid+1)
	return true
	
  elseif getTileInfo(config.LPossUp).creatures >= 1 and item.itemid == config.LIdLever[2] then	
    doTeleportThing(cid, config.LPossDown)
	doSendMagicEffect(getThingPos(cid), 10)
	doTransformItem(item.uid, item.itemid-1)
	return true
  end	
end
  