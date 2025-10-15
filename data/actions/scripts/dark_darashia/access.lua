local elementalStone = 8835 -- ID da Elemental Stone
local storageKey = 548751 -- Storage que controla se o jogador já tem a magia dos elementos

function onUse(cid, item, fromPosition, itemEx, toPosition)
    -- Verifica se o jogador já tem o storage maior ou igual a 1
    if getPlayerStorageValue(cid, storageKey) >= 1 then
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You already have the magic of the elements in your body.")
        doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF) -- Efeito de POFF
        return true
    end

    -- Remove a Elemental Stone e adiciona o storage
    if doPlayerRemoveItem(cid, elementalStone, 1) then
        setPlayerStorageValue(cid, storageKey, 1) -- Define o storage como 1
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You have received the magic of the elements in your body. You can now enter Dark Darashia.")
        doSendMagicEffect(getPlayerPosition(cid), 41) -- Efeito 41
    else
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You do not have the Elemental Stone.")
    end

    return true
end