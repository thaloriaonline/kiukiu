function onStepIn(cid, item, position, lastPosition, fromPosition, toPosition, actor)
    -- Check if cid (creature ID) is valid first
    if not cid or not isPlayer(cid) then
        return false
    end
    
    -- Get storage value and handle nil case
    local storage = getPlayerStorageValue(cid, 548751)
	local posicao = getPlayerPosition(cid)
    if storage == -1 or storage < 1 then
        doPlayerSendCancel(cid, "You need to have access to Dark Darashia.")
        doTeleportThing(cid, fromPosition, TRUE)
		doSendMagicEffect(fromPosition, 10)
    end
    
    return true
end