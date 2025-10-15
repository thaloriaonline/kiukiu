function onLogin(cid)
    local temple = { x =32369, y = 32241, z = 7}
    local rooktemple = { x =32097, y = 32219, z = 7}
        if getPlayerVocation(cid) ~= 0 then
            if isPremium(cid) == true then
                if getPlayerStorageValue(cid,55855) ~= 1 then
                setPlayerStorageValue(cid,55855,1)
                end
            else    
                if getPlayerStorageValue(cid,55855) == 1 then
                doTeleportThing(cid, temple)
                doPlayerSetTown(cid, 3)
                doPlayerSendTextMessage(cid, 22, "Your Premium Time over!")
                setPlayerStorageValue(cid, 55855, 0)
                end
            end
        else
            if isPremium(cid) == true then
                if getPlayerStorageValue(cid,55855) ~= 1 then
                setPlayerStorageValue(cid,55855,1)
                end
            else    
                if getPlayerStorageValue(cid,55855) == 1 then
                doTeleportThing(cid, rooktemple)
                doPlayerSetTown(cid, 12)
                doPlayerSendTextMessage(cid, 22, "Your Premium Time over!")
                setPlayerStorageValue(cid, 55855, 0)
                end
            end
        end    
    return true
    end