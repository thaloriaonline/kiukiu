local grupos = {
    [1] = { -- Group 1
        male = {540, 496, 502},
        female = {539, 495, 501},
        speedBonus = 10,
        healthBonus = 100,
        manaBonus = 50,
    },
    [2] = {
        male = {491, 494, 498, 500, 504, 508, 510, 512},
        female = {492, 493, 497, 499, 503, 507, 509, 511},
        speedBonus = 5,
        healthBonus = 25,
        manaBonus = 20,
    },
    [3] = {
        male = {541, 514, 506, 516, 518, 520, 524, 530, 532},
        female = {542, 513, 505, 515, 517, 519, 523, 529, 531},
        speedBonus = 5,
        healthBonus = 25,
        manaBonus = 20,
    },
    [4] = {
        male = {572, 574, 578, 592, 526, 528, 534, 536, 538},
        female = {571, 573, 577, 591, 525, 527, 533, 535, 537},
        speedBonus = 10,
        healthBonus = 50,
        manaBonus = 30,
    },
    [5] = {
        male = {552, 554, 558, 560, 580, 588, 598, 600, 632, 634},
        female = {551, 553, 557, 559, 579, 587, 597, 599, 631, 633},
        speedBonus = 10,
        healthBonus = 50,
        manaBonus = 30,
    }
}

local storages = {
    [1] = 995811,
    [2] = 995812,
    [3] = 995813,
    [4] = 995814,
    [5] = 995815,
    totalSpeedBonusStorage = 995801,
    totalHealthBonusStorage = 995802,
    totalManaBonusStorage = 995803
}

function hasAllOutfitsFromGroup(cid, grupo)
    local playerGender = getPlayerSex(cid) == 1 and "male" or "female"
    local outfits = grupos[grupo][playerGender]
    for _, outfit in ipairs(outfits) do
        if not canPlayerWearOutfit(cid, outfit) then
            return false
        end
    end
    return true
end

function onThink(cid, interval)
    if not isCreature(cid) then return true end
    
    local hasNewBonus = false

    for grupo, _ in pairs(grupos) do
        local bonusReceived = getPlayerStorageValue(cid, storages[grupo])
        if bonusReceived == -1 or not bonusReceived then
            if hasAllOutfitsFromGroup(cid, grupo) then
                setPlayerStorageValue(cid, storages[grupo], 1)
                hasNewBonus = true

                local currentTotalHealthBonus = getPlayerStorageValue(cid, storages.totalHealthBonusStorage) or 0
                local currentTotalManaBonus = getPlayerStorageValue(cid, storages.totalManaBonusStorage) or 0
                local currentTotalSpeedBonus = getPlayerStorageValue(cid, storages.totalSpeedBonusStorage) or 0

                local newHealthBonus = grupos[grupo].healthBonus
                local newManaBonus = grupos[grupo].manaBonus
                local newSpeedBonus = grupos[grupo].speedBonus

                setPlayerStorageValue(cid, storages.totalHealthBonusStorage, currentTotalHealthBonus + newHealthBonus)
                setPlayerStorageValue(cid, storages.totalManaBonusStorage, currentTotalManaBonus + newManaBonus)
                setPlayerStorageValue(cid, storages.totalSpeedBonusStorage, currentTotalSpeedBonus + newSpeedBonus)

                local baseMaxHealth = getCreatureMaxHealth(cid, true) - currentTotalHealthBonus
                setCreatureMaxHealth(cid, baseMaxHealth + currentTotalHealthBonus + newHealthBonus)

                local baseMaxMana = getCreatureMaxMana(cid, true) - currentTotalManaBonus
                setCreatureMaxMana(cid, baseMaxMana + currentTotalManaBonus + newManaBonus)

                local baseSpeed = getCreatureSpeed(cid)
                if baseSpeed ~= -1 then
                    doChangeSpeed(cid, newSpeedBonus)
                end

                local bonusMessage = ""
                if grupo == 1 then
                    bonusMessage = "You have completed Outfit Group 1! Gained: +100 Max Health, +50 Max Mana, +10 Speed, +10% Loot Bonus"
                elseif grupo == 2 then
                    bonusMessage = "You have completed Outfit Group 2! Gained: +25 Max Health, +20 Max Mana, +5 Speed"
                elseif grupo == 3 then
                    bonusMessage = "You have completed Outfit Group 3! Gained: +25 Max Health, +20 Max Mana, +5 Speed"
                elseif grupo == 4 then
                    bonusMessage = "You have completed Outfit Group 4! Gained: +50 Max Health, +30 Max Mana, +10 Speed"
                elseif grupo == 5 then
                    bonusMessage = "You have completed Outfit Group 5! Gained: +50 Max Health, +30 Max Mana, +10 Speed, +5% Loot Bonus"
                end
                doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, bonusMessage)

                doSendMagicEffect(getCreaturePosition(cid), 13)
            end
        end
    end

    return true
end