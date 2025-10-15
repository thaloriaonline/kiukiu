function onStepIn(cid, item, position, lastPosition, fromPosition, toPosition, actor)
	local entradaboss = {x = 32670, y = 32052, z = 13}
    if getPlayerLevel(cid) >= 125 then
		doTeleportThing(cid, entradaboss, false)
		doSendMagicEffect(getPlayerPosition(cid), CONST_ME_TELEPORT)
	else
		doTeleportThing(cid, fromPosition, false)
        doPlayerSendCancel(cid, "Only for level 125 or more.")
		doSendMagicEffect(getPlayerPosition(cid), CONST_ME_TELEPORT)	
    return true
    end    
return true
end