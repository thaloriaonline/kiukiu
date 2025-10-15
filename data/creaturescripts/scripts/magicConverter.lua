function transformCoins(cid)
    -- Verifica se o jogador possui o Magic Gold Converter ativo (ID 8816)
    if getPlayerItemCount(cid, 8816) == 0 then
        return true
    end

    -- Função auxiliar para transformar moedas
    local function processContainer(uid)
        local size = getContainerSize(uid)
        for i = 0, size - 1 do
            local item = getContainerItem(uid, i)

            -- Se o item existir
            if item and item.uid > 0 then
                -- Se for um container, processa recursivamente
                if isContainer(item.uid) then
                    processContainer(item.uid)
                else
                    -- Se for 100 Gold Coins, remove e adiciona 1 Platinum Coin
                    if item.itemid == 2148 and item.type == 100 then
                        if doRemoveItem(item.uid, 100) then
                            doPlayerAddItem(cid, 2152, 1) -- Adiciona Platinum Coin
                        end
                    -- Se for 100 Platinum Coins, remove e adiciona 1 Crystal Coin
                    elseif item.itemid == 2152 and item.type == 100 then
                        if doRemoveItem(item.uid, 100) then
                            doPlayerAddItem(cid, 2160, 1) -- Adiciona Crystal Coin
                        end
                    end
                end
            end
        end
    end

    -- Pega os slots que o jogador pode ter itens
    local inventorySlots = {CONST_SLOT_HEAD, CONST_SLOT_NECKLACE, CONST_SLOT_BACKPACK, CONST_SLOT_ARMOR, CONST_SLOT_RIGHT, CONST_SLOT_LEFT, CONST_SLOT_LEGS, CONST_SLOT_FEET, CONST_SLOT_RING, CONST_SLOT_AMMO}
    for _, slot in pairs(inventorySlots) do
        local item = getPlayerSlotItem(cid, slot)

        -- Verifica se o item existe e se é um container
        if item and item.uid > 0 then
            if isContainer(item.uid) then
                processContainer(item.uid)
            else
                -- Verifica e transforma moedas nos slots de mão, flecha, etc.
                if item.itemid == 2148 and item.type == 100 then
                    if doRemoveItem(item.uid, 100) then
                        doPlayerAddItem(cid, 2152, 1) -- Adiciona Platinum Coin
                    end
                elseif item.itemid == 2152 and item.type == 100 then
                    if doRemoveItem(item.uid, 100) then
                        doPlayerAddItem(cid, 2160, 1) -- Adiciona Crystal Coin
                    end
                end
            end
        end
    end

    return true
end

-- Chamado a cada 2 segundos pelo creaturescript.xml
function onThink(cid, interval)
	-- Verifica se o cid é um jogador válido antes de prosseguir
    if not isPlayer(cid) then
        return false  -- Sai do código se o jogador não for encontrado
    end
	
    transformCoins(cid)
    return true
end
