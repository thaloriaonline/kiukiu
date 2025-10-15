-- Tibao's Supporter Pack
function onUse(cid, item, frompos, item2, topos)
    if getPlayerFreeCap(cid) <= 62 then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "You need 62 cap or more to loot this!")
    else
        if doRemoveItem(item.uid, 1) then
            local BACKPACK = doPlayerAddItem(cid, 8786, 1) -- Tibao's lightpack
            
            -- Add items to the backpack
            doAddContainerItem(BACKPACK, 8787, 1) -- Tibao's bag
            doAddContainerItem(BACKPACK, 8788, 1) -- Tibao's machete
            doAddContainerItem(BACKPACK, 8789, 1) -- Tibao's pick
            doAddContainerItem(BACKPACK, 8791, 1) -- Tibao's shovel
            doAddContainerItem(BACKPACK, 8790, 1) -- Tibao's rope
            doAddContainerItem(BACKPACK, 8801, 1) -- Loot Note
            doAddContainerItem(BACKPACK, 8330, 1) -- New Citizen Outfit Doll
            doAddContainerItem(BACKPACK, 8510, 1) -- 30 days premium

            -- Send message with item names
            local message = "You have found Tibao's Supporter Pack reward! It contains: Tibao's lightpack, Tibao's bag, Tibao's machete, Tibao's pick, Tibao's shovel, Tibao's rope, Loot Note, New Citizen Outfit Doll, and 30 days premium."
            doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, message)

            -- Add effect
            doSendMagicEffect(frompos, CONST_ME_MAGIC_GREEN)
        end
    end
    return true
end
