local positionsDown = {
    {x = 32328, y = 32204, z = 15},
    {x = 32334, y = 32204, z = 15},
	{x = 32346, y = 32204, z = 15},
    {x = 32340, y = 32204, z = 15}
}

local positionsLeft = {
    {x = 32345, y = 32213, z = 15},
	{x = 32346, y = 32213, z = 15},
    {x = 32345, y = 32219, z = 15}
}

local positionsRight = {
    {x = 32323, y = 32213, z = 15},
    {x = 32323, y = 32219, z = 15}
}

function onStepIn(cid, item, position, fromPosition)
    -- Verifica se o script já foi executado (armazenado com um storage value)
    if getGlobalStorageValue(121245) ~= -1 then
        return true
    end

    -- Função para fazer o monstro olhar para a direção correta
    local function setMonsterDirection(monsterPos, direction)
        local topCreature = getTopCreature(monsterPos)
        if topCreature.uid > 0 and isMonster(topCreature.uid) then
            doCreatureSetLookDirection(topCreature.uid, direction)
        end
    end

    -- Ajusta os monstros nas posições para olhar nas direções corretas
    for _, pos in ipairs(positionsDown) do
        setMonsterDirection(pos, 2)  -- Olha para baixo (direção 2)
    end

    for _, pos in ipairs(positionsLeft) do
        setMonsterDirection(pos, 3)  -- Olha para a esquerda (direção 3)
    end

    for _, pos in ipairs(positionsRight) do
        setMonsterDirection(pos, 1)  -- Olha para a direita (direção 1)
    end

    -- Marca que o script foi executado para evitar acionamento múltiplo
    setGlobalStorageValue(121245, os.time())

    return true
end
