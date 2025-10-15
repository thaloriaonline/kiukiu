local anvils = {
    {x = 34308, y = 32149, z = 7},
    {x = 34308, y = 32151, z = 7},
    {x = 34308, y = 32153, z = 7},
    {x = 34308, y = 32155, z = 7},
    {x = 34308, y = 32157, z = 7}
}

local ANVIL_ID = 8854
local PURPLE_COLOR = 35 -- Código da cor roxa

function onThink(interval)
    -- Loop por todas as bigornas
    for _, anvilPos in ipairs(anvils) do
        local anvil = getTileItemById(anvilPos, ANVIL_ID)

        if not anvil or anvil.uid == 0 then
            return true
        end

        -- Verifica se há itens dentro da Anvil
        if getContainerSize(anvil.uid) > 0 then
            -- SQMs ao redor (cima, baixo, esquerda, direita e diagonais)
            local nearbyTiles = {
                {x = anvilPos.x + 1, y = anvilPos.y, z = anvilPos.z}, -- Direita
                {x = anvilPos.x - 1, y = anvilPos.y, z = anvilPos.z}, -- Esquerda
                {x = anvilPos.x, y = anvilPos.y + 1, z = anvilPos.z}, -- Baixo
                {x = anvilPos.x, y = anvilPos.y - 1, z = anvilPos.z}, -- Cima
                {x = anvilPos.x + 1, y = anvilPos.y + 1, z = anvilPos.z}, -- Diagonal inferior direita
                {x = anvilPos.x - 1, y = anvilPos.y + 1, z = anvilPos.z}, -- Diagonal inferior esquerda
                {x = anvilPos.x + 1, y = anvilPos.y - 1, z = anvilPos.z}, -- Diagonal superior direita
                {x = anvilPos.x - 1, y = anvilPos.y - 1, z = anvilPos.z}  -- Diagonal superior esquerda
            }

            -- Verifica se há algum jogador ou criatura nos 8 SQMs ao redor
            local playerFound = false
            for _, tile in ipairs(nearbyTiles) do
                local topCreature = getTopCreature(tile)
                
                -- Se houver uma criatura do tipo jogador (1), não exibe a mensagem
                if topCreature.type == 1 then
                    playerFound = true
                    break
                end
            end

            -- Se não houver jogadores ao redor, exibe a mensagem
            if not playerFound then
                doSendAnimatedText(anvilPos, "Items Inside", PURPLE_COLOR)
            end
        end
    end

    return true
end
