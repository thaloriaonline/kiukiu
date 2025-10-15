function onUse(cid, item, frompos, item2, topos)
    local alavancas = {
        {x = 32961, y = 32400, z = 9},
        {x = 32947, y = 32410, z = 9},
        {x = 32934, y = 32411, z = 9},
        {x = 32919, y = 32397, z = 9},
        {x = 32923, y = 32377, z = 9},
        {x = 32940, y = 32364, z = 9},
        {x = 32955, y = 32361, z = 9},
        {x = 32972, y = 32368, z = 9}
    }

    local pos = {
        [1] = {x = 32921, y = 32426, z = 10},
        [2] = {x = 32921, y = 32427, z = 10},
    }

    -- Função para verificar se uma alavanca está puxada
    local function isAlavancaPuxada(alavanca)
        for stackpos = 0, 255 do -- Pode ser necessário ajustar o limite máximo de stackpos
            local tile = getThingfromPos({x = alavanca.x, y = alavanca.y, z = alavanca.z, stackpos = stackpos})
            if tile and tile.itemid == 1946 then
                return true
            end
        end
        return false
    end

    -- Função para verificar se todas as alavancas estão puxadas
    local function areAllAlavancasPuxadas()
        for _, alavanca in ipairs(alavancas) do
            if not isAlavancaPuxada(alavanca) then
                return false
            end
        end
        return true
    end

    if item.itemid == 1945 then
        -- Verificar se todas as alavancas estão puxadas
        if areAllAlavancasPuxadas() then
            for i = 1, 2 do
                doCreateItem(1284, 1, pos[1])
                doCreateItem(1284, 1, pos[2])
            end
            doTransformItem(item.uid, item.itemid + 1)
        else
            doSendMagicEffect(topos, CONST_ME_POFF)
            doPlayerSendCancel(cid, "Not all levers are pulled.")
        end
    else
        doSendMagicEffect(topos, CONST_ME_POFF)
        doPlayerSendCancel(cid, "Not all levers are pulled.")
    end
    return true
end
