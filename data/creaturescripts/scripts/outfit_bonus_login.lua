local storages = {
    [1] = 995811,
    [2] = 995812,
    [3] = 995813,
    [4] = 995814,
    [5] = 995815,
    totalSpeedBonusStorage = 995801
}

function onLogin(cid)
    if not isCreature(cid) then return true end
    
    local totalSpeedBonus = getPlayerStorageValue(cid, storages.totalSpeedBonusStorage) or 0
    local baseSpeed = getCreatureSpeed(cid)
    if baseSpeed ~= -1 and totalSpeedBonus > 0 then
        doChangeSpeed(cid, totalSpeedBonus)
    end

    local activeBonuses = {}
    for grupo = 1, 5 do
        local bonusReceived = getPlayerStorageValue(cid, storages[grupo])
        if bonusReceived == 1 then
            if grupo == 1 then
                table.insert(activeBonuses, "Group 1: +100 Max Health, +50 Max Mana, +10 Speed, +10% Loot Bonus")
            elseif grupo == 2 then
                table.insert(activeBonuses, "Group 2: +25 Max Health, +20 Max Mana, +5 Speed")
            elseif grupo == 3 then
                table.insert(activeBonuses, "Group 3: +25 Max Health, +20 Max Mana, +5 Speed")
            elseif grupo == 4 then
                table.insert(activeBonuses, "Group 4: +50 Max Health, +30 Max Mana, +10 Speed")
            elseif grupo == 5 then
                table.insert(activeBonuses, "Group 5: +50 Max Health, +30 Max Mana, +10 Speed, +5% Loot Bonus")
            end
        end
    end
    if #activeBonuses > 0 then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Active Outfit Group Bonus:")
        for _, bonus in ipairs(activeBonuses) do
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, bonus)
        end
    else
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "You don't have any active outfit bonus.")
    end

    return true
end