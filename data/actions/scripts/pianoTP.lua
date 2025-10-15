function onUse(cid, item, fromPosition, item2, toPosition)

local teleport = {x = 32023, y = 32728, z = 9} -- Coordenadas para onde o player irá ser teleportado.

doTeleportThing(cid, teleport)

doSendMagicEffect(getPlayerPosition(cid), 10)

end