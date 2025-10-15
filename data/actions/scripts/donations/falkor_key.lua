function onUse(cid, item, fromPosition, itemEx, toPosition)
    local storageValue = getPlayerStorageValue(cid, 1818151) -- Verifica o valor do storage

    if storageValue == 0 or storageValue == nil then
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "The time is already reset.")
        doSendMagicEffect(getThingPosition(cid), CONST_ME_POFF) -- Efeito Poff
    else
		if doRemoveItem(item.uid) then
			-- Define o valor do storage como 0
			setPlayerStorageValue(cid, 1818151, 0)
			doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "The time has been reset. You can now face the boss again.")
			doSendMagicEffect(getThingPosition(cid), 14) -- Efeito de brilho verde
		end
    end

    return true
end