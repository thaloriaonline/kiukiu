function onUse(cid, item, fromPosition, itemEx, toPosition)
    local storage = 946562
    local bossHubPos = {x = 32334, y = 32216, z = 15} -- Posição do Boss Hub
    
    if getPlayerStorageValue(cid, storage) ~= nil and getPlayerStorageValue(cid, storage) > 0 then
        doTeleportThing(cid, bossHubPos)
        doSendMagicEffect(bossHubPos, CONST_ME_TELEPORT)
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You have been teleported to the Boss Hub.")
    else
        doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You do not have access to the Boss Hub.")
    end
    return true
end
