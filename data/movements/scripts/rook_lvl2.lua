function onStepIn(cid, item, position, lastPosition, fromPosition, toPosition, actor)
    local level = 1
    
    if not(getPlayerLevel(cid) > level) then
        doPlayerSendCancel(cid, "You need to be a higher level than " .. level .. " to pass.")
        doTeleportThing(cid, fromPosition, TRUE)
    end
    
    return true
end