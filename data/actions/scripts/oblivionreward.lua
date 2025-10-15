local rewardStorage = 578702 -- Storage do boss "Oblivion"
local GLOBAL_STORAGE_ID = 838271
local maxRewardItems = 3 -- Quantidade máxima de itens que o jogador pode receber
local minCapacityRequired = 100 -- Capacidade mínima necessária para receber a recompensa
local rewardItems = {
    {itemid = 2160, min = 1, max = 5, chance = 95},  --OK 1x~5x - Crystal Coin -OK
    {itemid = 8552, min = 1, max = 5, chance = 30},  --OK 1x~5x - Tibao Coin -OK
    {itemid = 8537, min = 1, max = 5, chance = 5},   --OK 1x    - Casino Coin -OK
	{itemid = 8540, min = 1, max = 5, chance = 50},  -- 1x    - Casino Ticket -OK
    {itemid = 8742, min = 1, max = 1, chance = 10},  --OK 1x    - Eye Backpack -OK
	{itemid = 8743, min = 1, max = 1, chance = 10},  --OK 1x    - devil backpack-OK
	{itemid = 8748, min = 1, max = 1, chance = 10},  --OK 1x    - nike backpack-OK
	{itemid = 8745, min = 1, max = 1, chance = 5},   --OK 1x    - angel backpack-OK
	{itemid = 8751, min = 1, max = 1, chance = 10},  --OK 1x    - spider backpack-OK
	{itemid = 8746, min = 1, max = 1, chance = 10},  --OK 1x    - ice backpack-OK
	{itemid = 8747, min = 1, max = 1, chance = 10},  --OK 1x    - frozen backpack-OK
	{itemid = 8513, min = 1, max = 1, chance = 3},   --OK 1x    - Green Djinn Scroll-OK
	{itemid = 8514, min = 1, max = 1, chance = 3},   --OK 1x    - Blue Djinn Scroll-OK
	{itemid = 8515, min = 1, max = 1, chance = 3},   --OK 1x    - Postman Rashid Scroll-OK
	{itemid = 8814, min = 1, max = 1, chance = 3},   -- 1x    - Avar Tar BOOK-OK
	{itemid = 8801, min = 1, max = 1, chance = 3},   -- 1x    - Loot Note
	{itemid = 8670, min = 1, max = 1, chance = 2},   --OK 1x    - Red Skull Remover- OK
	{itemid = 8555, min = 1, max = 1, chance = 2},   --OK 1x    - 25% Exp Scroll-OK
	{itemid = 8554, min = 1, max = 1, chance = 2},   --OK 1x    - 50% Exp Scroll-OK
	{itemid = 8095, min = 1, max = 1, chance = 1},   -- 1x    - Tibao Boots-
	{itemid = 5772, min = 1, max = 1, chance = 1},   -- 1x    - Tibao Ring-
	{itemid = 8725, min = 1, max = 1, chance = 1},   -- 1x    - Tibao necklace-
	{itemid = 8718, min = 1, max = 1, chance = 10},  --OK 1x    - Key Ring-OK
	{itemid = 8557, min = 1, max = 1, chance = 10},  --OK 1x    - Scroll of New Nobleman -OK
	{itemid = 8558, min = 1, max = 1, chance = 10},  --OK 1x    - Scroll of New Warrior -OK
	{itemid = 8559, min = 1, max = 1, chance = 10},  --OK 1x    - Scroll of barbarian -OK
	{itemid = 8560, min = 1, max = 1, chance = 10},  --OK 1x    - Scroll of wizzard -OK
	{itemid = 8519, min = 1, max = 1, chance = 5},   --OK 1x    - Falkor Boss Key-
	{itemid = 8520, min = 1, max = 1, chance = 5},   --OK 1x    - Devil Vorga Boss Key-
	{itemid = 8521, min = 1, max = 1, chance = 5},   --OK 1x    - Azrak Kormok Boss Key-
    -- Adicione mais itens aqui com suas respectivas chances e quantidades mínimas e máximas
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
    -- Verifica se o jogador tem o storage do boss
    if getPlayerStorageValue(cid, rewardStorage) <= 0 then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have any reward to claim.")
		doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
        return true
    end

    -- Verifica se o Storage Global do Boss morto está ativo
    if getGlobalStorageValue(GLOBAL_STORAGE_ID) <= 0 then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have any reward to claim.")
		doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
        return true
    end

    -- Verifica se o jogador tem pelo menos 100 de cap
    if getPlayerFreeCap(cid) < minCapacityRequired then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You need at least 100 capacity to claim the reward.")
		doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
        return true
    end

    -- Remove o storage do boss para evitar que o jogador receba a recompensa novamente
    if getPlayerStorageValue(cid, rewardStorage) >= 1 then
        setPlayerStorageValue(cid, rewardStorage, -1)
		doSendMagicEffect(getPlayerPosition(cid), 12)
    end

    -- Gera a quantidade de itens aleatórios que o jogador vai receber
    local numItems = math.random(1, maxRewardItems)

    -- Lista os itens que serão entregues ao jogador
    local itemsToGive = {}

    -- Adiciona os Crystal Coins (sempre ganha)
    local crystalCoinsToGive = math.random(1, 5)
    doPlayerAddItem(cid, 2160, crystalCoinsToGive)
	local crystalCoinsName = getItemNameById(2160)
	doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You received " .. crystalCoinsToGive .. " " .. crystalCoinsName .. (crystalCoinsToGive > 1 and "s" or "") .. "!")

    -- Remove os Crystal Coins da quantidade restante de itens a serem dados
    numItems = numItems - crystalCoinsToGive

    -- Adiciona os itens com chance menor
    for _, itemInfo in ipairs(rewardItems) do
        for i = 1, numItems do
            local rand = math.random(1, 100)
            if rand <= itemInfo.chance and (not itemsToGive[itemInfo.itemid] or itemsToGive[itemInfo.itemid] < itemInfo.max) then
                itemsToGive[itemInfo.itemid] = (itemsToGive[itemInfo.itemid] or 0) + 1
            end
        end
    end

    -- Calcula quantos itens o jogador irá receber
    local totalItemsToGive = 0
    for _, count in pairs(itemsToGive) do
        totalItemsToGive = totalItemsToGive + count
    end

    -- Verifica quantos itens o jogador vai receber (de 2 a 4)
    local numItemsToReceive = math.random(2, 4)
    if numItemsToReceive > totalItemsToGive then
        numItemsToReceive = totalItemsToGive
    end

    -- Adiciona os itens no inventário do jogador
    local itemsGiven = 0
    for itemid, count in pairs(itemsToGive) do
        local itemsToAdd = math.min(count, numItemsToReceive - itemsGiven)
        if itemsToAdd > 0 then
            doPlayerAddItem(cid, itemid, itemsToAdd)
			local itemName = getItemNameById(itemid)
			doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You received " .. itemsToAdd .. " " .. itemName .. (itemsToAdd > 1 and "s" or "") .. "!")
            itemsGiven = itemsGiven + itemsToAdd
        end
    end

    --doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You received a reward!")

    return true
end