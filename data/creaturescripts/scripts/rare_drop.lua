RARE_ITEMS = {
    2475, 2491, 2497, 3972, 8691, 8692, 3982, 8690, 2477, 2488, 
    2507, 8694, 2476, 2486, 2487, 2505, 2656, 3968, 8622, 8695, 
    8693, 2515, 2516, 2517, 2518, 2519, 2524, 2527, 2528, 2533, 
    2534, 2536, 8673, 8699, 2392, 2393, 2407, 2438, 5421, 8602, 
    8603, 8610, 8611, 8608, 8615, 8607, 8688, 8681, 8680, 2391, 
    2424, 2434, 2436, 2445, 2452, 5420, 8599, 8601, 8619, 8614, 
    8617, 8618, 8620, 8687, 8683, 8685, 8684, 8682, 8714, 2426, 
    2427, 2430, 2432, 2435, 2447, 2454, 3962, 5416, 8621, 8613, 
    8689, 8686, 5751, 2179, 2130, 2131, 2133, 2171, 8834, 8892, 
	8849, 8886, 8821, 8889, 8873, 8880, 8823, 8877, 8872, 8874, 
	8851, 8907, 8828, 8904, 8829, 8901, 8852, 8898, 8842, 8883, 
	8820, 8895, 8836, 8910, 8853, 8913, 8856, 8916, 8893, 8894, 
	8887, 8888, 8890, 8891, 8881, 8882, 8878, 8879, 8875, 8876, 
	8908, 8909, 8905, 8906, 8902, 8903, 8899, 8900, 8884, 8885, 
	8896, 8897, 8911, 8912, 8914, 8915, 8917, 8918
}

EPIC_ITEMS = {
    2323, 2493, 2498, 8604, 8701, 2195, 2641, 2645, 8702, 2470, 
    2466, 2492, 8624, 8623, 8698, 2514, 2520, 2538, 2539, 8700, 
    2446, 2451, 5756, 5417, 5419, 2444, 8145, 5422, 5423, 2414, 
    2443, 8154, 5418, 5424, 8600, 8612, 8616, 8606, 5793, 5795, 
    2123, 2357, 2136, 2138, 2173, 2196, 2361, 8170
}

LEGENDARY_ITEMS = {
    2342, 2343, 8671, 2471, 2474, 2496, 2499, 2502, 2506, 5776, 
    5806, 5809, 2358, 2640, 8474, 2644, 2646, 5770, 2469, 2495, 
    2504, 5774, 5810, 2472, 2494, 2500, 2503, 5775, 5779, 5783, 
    5811, 8130, 2522, 2523, 2537, 2542, 5773, 8115, 8169, 8712, 
    8719, 8711, 8720, 8709, 8722, 8710, 8721, 5805, 5812, 2390, 
    2400, 2408, 8754, 5518, 2421, 2453, 8755, 8715, 2415, 2431, 
    8752, 8753, 8756, 5519, 8524, 8716, 8717
}


function isInArray(array, value)
    for _, v in ipairs(array) do
        if v == value then
            return true
        end
    end
    return false
end

-- Função para encontrar o corpo no topo da posição
function getTopCorpse(pos)
    for i = 255, 1, -1 do
        local item = getThingFromPos({x = pos.x, y = pos.y, z = pos.z, stackpos = i})
        if item.itemid > 0 and isCorpse(item.uid) and isContainer(item.uid) then
            return item.uid -- Retorna o ID do corpo encontrado
        end
    end
    return nil -- Se nenhum corpo foi encontrado
end

-- Função para escanear o loot no corpo
function scanCorpseLoot(cid, pos)
    local topCorpseId = getTopCorpse(pos)

    if topCorpseId then
        -- Verifica itens no corpo (container)
        local containerSize = getContainerSize(topCorpseId)
        if containerSize then
            for n = 0, containerSize - 1 do
                local item = getContainerItem(topCorpseId, n)
                if item and item.itemid > 0 then -- Verifique se o item existe
                    local itemId = item.itemid
                    
                    if isInArray(RARE_ITEMS, itemId) then
                        warningRareLoot(pos, "RARE")
                        return
                    elseif isInArray(EPIC_ITEMS, itemId) then
                        warningRareLoot(pos, "EPIC")
                        return
                    elseif isInArray(LEGENDARY_ITEMS, itemId) then
                        warningRareLoot(pos, "LEGENDARY")
                        return
                    end
                    
                    -- Verifica itens dentro de containers
                    if item.itemid == 1987 then -- ID da bag
                        for i = 0, getContainerSize(item.uid) - 1 do
                            local innerItem = getContainerItem(item.uid, i)
                            if innerItem and innerItem.itemid > 0 then
                                local innerItemId = innerItem.itemid

                                if isInArray(RARE_ITEMS, innerItemId) then
                                    warningRareLoot(pos, "RARE")
                                    return
                                elseif isInArray(EPIC_ITEMS, innerItemId) then
                                    warningRareLoot(pos, "EPIC")
                                    return
                                elseif isInArray(LEGENDARY_ITEMS, innerItemId) then
                                    warningRareLoot(pos, "LEGENDARY")
                                    return
                                end
                            end
                        end
                    end
                end
            end
        end
    end
end


-- Função para mostrar o loot raro
function warningRareLoot(pos, rarity)
    if rarity == "RARE" then
        addEvent(doSendAnimatedText, 100, pos, "CHECK", 68)
        addEvent(doSendMagicEffect, 100, pos, 14)
        addEvent(doSendAnimatedText, 2000, pos, "CHECK", 68)
        addEvent(doSendMagicEffect, 2000, pos, 14)
        addEvent(doSendAnimatedText, 4000, pos, "CHECK", 68)
        addEvent(doSendMagicEffect, 4000, pos, 14)
    elseif rarity == "EPIC" then
        addEvent(doSendAnimatedText, 100, pos, "CHECK", 185)
        addEvent(doSendMagicEffect, 100, pos, 12)
        addEvent(doSendAnimatedText, 2000, pos, "CHECK", 185)
        addEvent(doSendMagicEffect, 2000, pos, 12)
        addEvent(doSendAnimatedText, 4000, pos, "CHECK", 185)
        addEvent(doSendMagicEffect, 4000, pos, 12)
    elseif rarity == "LEGENDARY" then
        addEvent(doSendAnimatedText, 100, pos, "CHECK", 198)
        addEvent(doSendMagicEffect, 100, pos, 13)
        addEvent(doSendAnimatedText, 2000, pos, "CHECK", 198)
        addEvent(doSendMagicEffect, 2000, pos, 13)
        addEvent(doSendAnimatedText, 4000, pos, "CHECK", 198)
        addEvent(doSendMagicEffect, 4000, pos, 13)
    end
end

-- Função disparada ao matar uma criatura
function onKill(cid, target, lastHit)
    if isMonster(target) then
        addEvent(scanCorpseLoot, 150, cid, getThingPos(target))
    end
    return true
end
