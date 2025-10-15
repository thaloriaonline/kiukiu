function onUse(cid, item, itemEx, toPosition)
    local pos = getCreaturePosition(cid)

    if (getTilePzInfo(getPlayerPosition(cid)) == TRUE) then
        if(getPlayerStorageValue(cid, 998151) >= 3) then
            doPlayerSendTextMessage(cid, 22, "You already have Full Tasks Access!")
            -- Efeito de POFF (pode ser um efeito como '12' para poof)
            doSendMagicEffect(getCreaturePosition(cid), 2)
        else
            if doRemoveItem(item.uid, 1) then
                setPlayerStorageValue(cid, 998151, 3)
                doPlayerSendTextMessage(cid, 22, "You have become an Elite Hunter and now have access to all tasks!")
                -- Efeito de Brilho (pode ser um efeito como '14' para brilho)
                doSendMagicEffect(getCreaturePosition(cid), 14)
            end
        end
    else
        doPlayerSendTextMessage(cid, 22, "You can only use this item inside protection zone!")
        -- Efeito de POFF se estiver fora da proteção
        doSendMagicEffect(getCreaturePosition(cid), 2)
    end
    return true
end
