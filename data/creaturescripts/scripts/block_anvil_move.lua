function onMoveItem(moveItem, frompos, topos, cid)
    -- Definindo as posições das anvils
    local anvils = {
        {x = 34308, y = 32149, z = 7},
        {x = 34308, y = 32151, z = 7},
        {x = 34308, y = 32153, z = 7},
        {x = 34308, y = 32155, z = 7},
        {x = 34308, y = 32157, z = 7}
    }
    
    -- Verifica se o jogador está tentando mover o item para cima de alguma anvil
    for _, anvil in ipairs(anvils) do
        -- Verifica se a posição de destino (topos) é a posição exata da anvil
        if topos.x == anvil.x and topos.y == anvil.y and topos.z == anvil.z then
            -- Aqui, checamos se o item está sendo colocado **em cima** da anvil (não dentro)
            -- Impedindo o jogador de colocar o item em cima da anvil
            doPlayerSendCancel(cid, "Sorry, you cannot place items on top of the anvil.")
            return false
        end
    end
    
    -- Permite mover o item para outras posições, incluindo para dentro da anvil
    return true
end
