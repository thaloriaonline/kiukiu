-- Script de Action para sistema de refinação na Anvil no TFS 0.4

local anvilId = 8854
local hammers = {
    [8855] = {name = "Blacksmith Hammer", bonus = 0}, -- Martelo Comum
    [8066] = {name = "Rare Blacksmith Hammer", bonus = 20}, -- Martelo Raro
    [8065] = {name = "Legendary Blacksmith Hammer", bonus = 40}  -- Martelo Lendário
}

local molds = {
    [8862] = "Helmet Mold", -- Molde de Capacete
    [8863] = "Armor Mold", -- Molde de Armadura
    [8864] = "Legs Mold", -- Molde de Calca
    [8865] = "Sword Mold", -- Molde de Espada
    [8866] = "Club Mold", -- Molde de Martelo
    [8867] = "Axe Mold", -- Molde de Machado
    [8868] = "Bow Mold", -- Molde de Arco
    [8869] = "Crossbow Mold", -- Molde de Besta
	[8870] = "Shield Mold", -- Molde de Escudo
	[8871] = "Spellbook Mold" -- Molde de Escudo
}

local recipes = {
	[8834] = {newItem = 8892, mold = 8865, chance = 60}, -- Espada -> Espada+1
    [8892] = {newItem = 8893, mold = 8865, chance = 40}, -- Espada+1 -> Espada+2
    [8893] = {newItem = 8894, mold = 8865, chance = 20}, -- Espada+2 -> Espada+3		
    [8820] = {newItem = 8895, mold = 8866, chance = 60}, -- Club -> Club+1
    [8895] = {newItem = 8896, mold = 8866, chance = 40}, -- Club+1 -> Club+2
    [8896] = {newItem = 8897, mold = 8866, chance = 20}, -- Club+2 -> Club+3		
    [8821] = {newItem = 8889, mold = 8867, chance = 60}, -- Axe -> Axe+1
    [8889] = {newItem = 8890, mold = 8867, chance = 40}, -- Axe+1 -> Axe+2
    [8890] = {newItem = 8891, mold = 8867, chance = 20}, -- Axe+2 -> Axe+3		
    [8842] = {newItem = 8883, mold = 8869, chance = 60}, -- Crossbow -> Crossbow+1
    [8883] = {newItem = 8884, mold = 8869, chance = 40}, -- Crossbow+1 -> Crossbow+2
    [8884] = {newItem = 8885, mold = 8869, chance = 20}, -- Crossbow+2 -> Crossbow+3	
    [8849] = {newItem = 8886, mold = 8868, chance = 60}, -- Bow -> Bow+1
    [8886] = {newItem = 8887, mold = 8868, chance = 40}, -- Bow+1 -> Bow+2
    [8887] = {newItem = 8888, mold = 8868, chance = 20}, -- Bow+2 -> Bow+3
    [8828] = {newItem = 8904, mold = 8865, chance = 60}, -- Espada -> Espada+1
    [8904] = {newItem = 8905, mold = 8865, chance = 40}, -- Espada+1 -> Espada+2
    [8905] = {newItem = 8906, mold = 8865, chance = 20}, -- Espada+2 -> Espada+3	
    [8851] = {newItem = 8907, mold = 8866, chance = 60}, -- Club -> Club+1
    [8907] = {newItem = 8908, mold = 8866, chance = 40}, -- Club+1 -> Club+2
    [8908] = {newItem = 8909, mold = 8866, chance = 20}, -- Club+2 -> Club+3	
    [8852] = {newItem = 8898, mold = 8867, chance = 60}, -- Axe -> Axe+1
    [8898] = {newItem = 8899, mold = 8867, chance = 40}, -- Axe+1 -> Axe+2
    [8899] = {newItem = 8900, mold = 8867, chance = 20}, -- Axe+2 -> Axe+3	
    [8836] = {newItem = 8910, mold = 8869, chance = 60}, -- Crossbow -> Crossbow+1
    [8910] = {newItem = 8911, mold = 8869, chance = 40}, -- Crossbow+1 -> Crossbow+2
    [8911] = {newItem = 8912, mold = 8869, chance = 20}, -- Crossbow+2 -> Crossbow+3	
    [8829] = {newItem = 8901, mold = 8868, chance = 60}, -- Bow -> Bow+1
    [8901] = {newItem = 8902, mold = 8868, chance = 40}, -- Bow+1 -> Bow+2
    [8902] = {newItem = 8903, mold = 8868, chance = 20}, -- Bow+2 -> Bow+3
    [8823] = {newItem = 8877, mold = 8863, chance = 60}, -- Capa -> Capa+1
    [8877] = {newItem = 8878, mold = 8863, chance = 40}, -- Capa+1 -> Capa+2
    [8878] = {newItem = 8879, mold = 8863, chance = 20}, -- Capa+2 -> Capa+3	
    [8872] = {newItem = 8874, mold = 8862, chance = 60}, -- Helmet -> Helmet+1
    [8874] = {newItem = 8875, mold = 8862, chance = 40}, -- Helmet+1 -> Helmet+2
    [8875] = {newItem = 8876, mold = 8862, chance = 20}, -- Helmet+2 -> Helmet+3	
    [8873] = {newItem = 8880, mold = 8864, chance = 60}, -- Legs -> Legs+1
    [8880] = {newItem = 8881, mold = 8864, chance = 40}, -- Legs+1 -> Legs+2
    [8881] = {newItem = 8882, mold = 8864, chance = 20},  -- Legs+2 -> Legs+3	
	[8853] = {newItem = 8913, mold = 8870, chance = 60}, -- Shield -> Shield+1
    [8913] = {newItem = 8914, mold = 8870, chance = 40}, -- Shield+1 -> Shield+2
    [8914] = {newItem = 8915, mold = 8870, chance = 20},  -- Shield+2 -> Shield+3	
	[8856] = {newItem = 8916, mold = 8871, chance = 60}, -- Spellbook -> Spellbook+1
    [8916] = {newItem = 8917, mold = 8871, chance = 40}, -- Spellbook+1 -> Spellbook+2
    [8917] = {newItem = 8918, mold = 8871, chance = 20}  -- Spellbook+2 -> Spellbook+3
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
    if itemEx.itemid ~= anvilId then
        return false
    end
    
    local hammerData = hammers[item.itemid]
    if not hammerData then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_WARNING, "You need a valid hammer to use the anvil.")
        return true
    end
    
    local itemsOnAnvil = {}
    local containerSize = getContainerSize(itemEx.uid)
    
    if containerSize == -1 then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_WARNING, "The anvil must be open to work.")
        return true
    end
    
    for i = 0, containerSize - 1 do
        local containerItem = getContainerItem(itemEx.uid, i)
        if containerItem.itemid > 0 then
            table.insert(itemsOnAnvil, {id = containerItem.itemid, uid = containerItem.uid})
        end
    end
    
    if #itemsOnAnvil == 0 then
        doSendMagicEffect(toPosition, CONST_ME_POFF)
        doCreatureSay(cid, "*Plok*", TALKTYPE_MONSTER_SAY, false, cid, toPosition)
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "There are no items in the anvil.")
        return true
    end
    
    for baseItem, recipe in pairs(recipes) do
        local countBase = 0
        local hasMold = false
        
        for _, itemData in ipairs(itemsOnAnvil) do
            if itemData.id == baseItem then
                countBase = countBase + 1
            elseif itemData.id == recipe.mold then
                hasMold = true
            end
        end
        
        -- Verificar se tem 2 itens base e 1 molde
        if countBase == 2 and hasMold then
            -- Verificar antes da remoção
            local moldName = molds[recipe.mold]
            local baseItemName = getItemNameById(baseItem)
            
            local successChance = recipe.chance + hammerData.bonus
            
            -- Tentativa de sucesso
            if math.random(100) <= successChance then
                -- Remover todos os itens da bigorna
                for _, itemData in ipairs(itemsOnAnvil) do
                    doRemoveItem(itemData.uid, 1)
                end
                
                -- Criar o novo item
                local newItemUid = doCreateItem(recipe.newItem, 1, toPosition)
                
                -- Adicionar a descrição especial com o nome do jogador que criou o item
                local playerName = getCreatureName(cid)
                local currentTime = os.date("%m/%d/%Y")  -- Data e hora no formato dos EUA (MM/DD/YYYY)
                doSetItemSpecialDescription(newItemUid, "Created by: " .. playerName .. " on " .. currentTime)
                
                -- Informar sucesso
                doSendMagicEffect(toPosition, 38)  -- Efeito de sucesso
                doSendMagicEffect(toPosition, 41)  -- Efeito de sucesso
                doCreatureSay(cid, "*Plink*", TALKTYPE_MONSTER_SAY, false, cid, toPosition)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Congratulations! You created a " .. getItemNameById(recipe.newItem) .. ".")
            else
                -- Falha: Remover 1 Molde e 1 item base
                local removedItems = 0
                for _, itemData in ipairs(itemsOnAnvil) do
                    if removedItems < 1 and itemData.id == recipe.mold then
                        doRemoveItem(itemData.uid, 1)
                        removedItems = removedItems + 1
                    end
                end
                
                -- Remover 1 item base
                for _, itemData in ipairs(itemsOnAnvil) do
                    if removedItems < 2 and itemData.id == baseItem then
                        doRemoveItem(itemData.uid, 1)
                        removedItems = removedItems + 1
                    end
                end
                
                -- Efeito de falha
                doSendMagicEffect(toPosition, 3)  -- Efeito de falha (alterado para 3)
                doCreatureSay(cid, "*Plok*", TALKTYPE_MONSTER_SAY, false, cid, toPosition)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Refinement failed. Lost a " .. molds[recipe.mold] .. " and a " .. getItemNameById(baseItem) .. ".")
            end
            
            -- Remover o martelo usado
            doRemoveItem(item.uid, 1)
            return true
        end
    end
    
    doSendMagicEffect(toPosition, CONST_ME_POFF)
    doCreatureSay(cid, "*Plok*", TALKTYPE_MONSTER_SAY, false, cid, toPosition)
    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "No valid items for refinement.")
    return true
end
