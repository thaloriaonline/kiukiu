function onStepIn(cid, item, position, lastPosition, fromPosition, toPosition, actor)
	if item.uniqueid == 5019 then
        local teleportSaida = {x = 33131, y = 32568, z = 8}
        doTeleportThing(cid, teleportSaida, false)
        doSendMagicEffect(teleportSaida, CONST_ME_TELEPORT)
	
	elseif item.uniqueid == 5020 then
        local teleportSaida = {x = 33025, y = 32868, z = 8}
        doTeleportThing(cid, teleportSaida, false)
        doSendMagicEffect(teleportSaida, CONST_ME_TELEPORT)
	
	elseif item.uniqueid == 5021 then
        local teleportSaida = {x = 33132, y = 32641, z = 8}
        doTeleportThing(cid, teleportSaida, false)
        doSendMagicEffect(teleportSaida, CONST_ME_TELEPORT)
	
	elseif item.uniqueid == 5022 then
        local teleportSaida = {x = 33158, y = 32835, z = 7}
        doTeleportThing(cid, teleportSaida, false)
        doSendMagicEffect(teleportSaida, CONST_ME_TELEPORT)
		
	elseif item.uniqueid == 5015 then
        local teleportSaida = {x = 33231, y = 32705, z = 8}
        doTeleportThing(cid, teleportSaida, false)
        doSendMagicEffect(teleportSaida, CONST_ME_TELEPORT)
        
	elseif item.uniqueid == 5016 then
        local teleportSaida = {x = 33254, y = 32835, z = 8}
        doTeleportThing(cid, teleportSaida, false)
        doSendMagicEffect(teleportSaida, CONST_ME_TELEPORT)
	
	elseif item.uniqueid == 5018 then
        local teleportSaida = {x = 33282, y = 32744, z = 8}
        doTeleportThing(cid, teleportSaida, false)
        doSendMagicEffect(teleportSaida, CONST_ME_TELEPORT)
	end
return true
end