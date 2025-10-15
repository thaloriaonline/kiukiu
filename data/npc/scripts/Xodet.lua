local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)

function onCreatureAppear(cid)        
  npcHandler:onCreatureAppear(cid)        
end

function onCreatureDisappear(cid)    
   npcHandler:onCreatureDisappear(cid)  
end

function onCreatureSay(cid, type, msg)    
   npcHandler:onCreatureSay(cid, type, msg)    
end

function onThink()            
  npcHandler:onThink()                
end

local shopModule = ShopModule:new()
npcHandler:addModule(shopModule)

shopModule:addBuyableItem({'blank rune'}, 2260, 10,'blank rune')
shopModule:addBuyableItem({'mana fluid', 'manafluid'}, 2006, 100, 7, 'mana fluid')
shopModule:addBuyableItem({'life fluid', 'lifefluid'}, 2006, 60, 10, 'life fluid')

-- -- ID DA BP, ID do Item, preço da BP, Cargas das runas ou ID do Fluido
shopModule:addBuyableItemContainer({'backpack mf', 'bp mf', 'backpack of mf', 'bp of mf'}, 2001, 2006, 2020, 7, 'backpack of mana fluids')
shopModule:addBuyableItemContainer({'backpack lf', 'bp lf', 'backpack of lf', 'bp of lf'}, 2000, 2006, 1220, 10, 'backpack of life fluids')
shopModule:addBuyableItemContainer({'bp of blank', 'bp of br', 'bp blank', 'bp br'}, 2003, 2260, 220, 1, 'backpack of blank runes')
-- shopModule:addBuyableItemContainer({'backpack uh', 'backpack of uh', 'bp of uh', 'bp uh'}, 2002, 2273, 4020, 1, 'ultimate healing runes')
-- shopModule:addBuyableItemContainer({'backpack gfb', 'backpack of gfb', 'bp of gfb', 'bp gfb'}, 2000, 2304, 4520, 2, 'great fireball runes')
-- shopModule:addBuyableItemContainer({'backpack hmm', 'backpack of hmm', 'bp of hmm', 'bp hmm'}, 2001, 2311, 3020, 5, 'heavy magic missile runes')
-- shopModule:addBuyableItemContainer({'backpack explosion', 'backpack of explosion', 'bp of explosion', 'bp explosion'}, 2001, 2313, 7020, 3, 'explosion runes')
-- shopModule:addBuyableItemContainer({'backpack sd', 'backpack of sd', 'bp of sd', 'bp sd'}, 2003, 2268, 8020, 1, 'sudden death runes')

local PLAYERSLOT_FIRST = 1
local PLAYERSLOT_LAST = 10
function removePlayerItemsWithCharges(cid, itemid, charges)
    if(isItemRune(itemid) ~= TRUE and isItemFluidContainer(itemid) ~= TRUE) then
        error('[Error] removePlayerItemsWithCharges: Item ' .. itemid .. ' is not a rune or fluid container.', 2)
        return 0
    end
 
    local n = 0
 
    for slot = PLAYERSLOT_FIRST, PLAYERSLOT_LAST, 1 do
        local item = getPlayerSlotItem(cid, slot)
        if(item.itemid > 0) then
            if(item.itemid == itemid and item.type == charges) then
                if(doRemoveItem(item.uid, -1) == LUA_NO_ERROR) then
                    n = n + 1
                else
                    print('[Warning] removePlayerItemsWithCharges: ', 'Could not remove item with uid ' .. item.uid)
                end
            elseif(isContainer(item.uid) == TRUE) then
                n = n + removeContainerItemsWithCharges(item.uid, itemid, charges)
            end
        end
    end
 
    return n
 
end
 
function removeContainerItemsWithCharges(uid, itemid, charges)
    if(isItemRune(itemid) ~= TRUE and isItemFluidContainer(itemid) ~= TRUE) then
        error('[Error] removeContainerItemsWithCharges: Item ' .. itemid .. ' is not a rune or fluid container.', 2)
        return 0
    end
 
    local n = 0
 
    local slot = 0
    local cap = getContainerCap(uid)
    while(slot <= cap) do
        local item = getContainerItem(uid, slot)
        if(item.itemid > 0) then
            if(item.itemid == itemid and item.type == charges) then
                if(doRemoveItem(item.uid, -1) == LUA_NO_ERROR) then
                    n = n+1
                    slot = slot-1
                else
                    print('[Warning] removeContainerItemsWithCharges: ', 'Could not remove item with uid ' .. item.uid)
                end
            elseif(isContainer(item.uid) == TRUE) then
                n = n + removeContainerItemsWithCharges(item.uid, itemid, charges)
            end
        end
        slot = slot+1
    end
 
    return n
end
 
 
function returnVials(cid, message, keywords, parameters, node)
 
    local amount = removePlayerItemsWithCharges(cid, parameters.itemid, parameters.charges)
    if(amount <= 0) then
        npcHandler:say('You do not have any.')
    else
        local price = amount*parameters.cost
        if(doPlayerAddMoney(cid, price) == LUA_NO_ERROR) then
            npcHandler:say('Here are your reward of ' .. price .. ' gold coins. It was a pleasure doing business with you.')
        else
            error('[Error] returnVials:', 'Could not give ' .. price .. ' gold coins to player ' .. getPlayerName(cid))
        end
    end
    npcHandler:resetNpc()
    return true
end



function creatureSayCallback(cid, type, msg)
    -- if(npcHandler.focus ~= cid) then
        -- return FALSE
    -- end
    if msgcontains(msg, 'runes') then
        selfSay("I sell backpack of runes (bp blank, bp uh, bp gfb, bp hmm, bp explosion, bp sd)", cid).
        talk_state = 0
    -- elseif msgcontains(msg, 'heavy magic missile') or msgcontains(msg, 'hmm') and ShopModule:getCount(msg) <= 100 then
        -- charges = ShopModule:getCount(msg)
        -- price = 15*charges
        -- selfSay('Do you want a heavy magic missile rune with '..charges..' charges for '..price..' gold coins?')
        -- talk_state = 1
        -- itemid = 2311
    -- elseif msgcontains(msg, 'great fireball') or msgcontains(msg, 'gfb') and ShopModule:getCount(msg) <= 100 then
        -- charges = ShopModule:getCount(msg)
        -- price = 25*charges
        -- selfSay('Do you want a great fireball rune with '..charges..' charges for '..price..' gold coins?')
        -- talk_state = 1
        -- itemid = 2304
    -- elseif msgcontains(msg, 'great hurball') or msgcontains(msg, 'ghb') and ShopModule:getCount(msg) <= 100 then
        -- charges = ShopModule:getCount(msg)
        -- price = 25*charges
        -- selfSay('Do you want a great fireball rune with '..charges..' charges for '..price..' gold coins?')
        -- talk_state = 1
        -- itemid = 2276
    -- elseif msgcontains(msg, 'explosion') or msgcontains(msg, 'xpl') and ShopModule:getCount(msg) <= 100 then
        -- charges = ShopModule:getCount(msg)
        -- price = 40*charges
        -- selfSay('Do you want an explosion rune with '..charges..' charges for '..price..' gold coins?')
        -- talk_state = 1
        -- itemid = 2313
    -- elseif msgcontains(msg, 'ultimate healing') or msgcontains(msg, 'uh') and ShopModule:getCount(msg) <= 100 then
        -- charges = ShopModule:getCount(msg)
        -- price = 35*charges
        -- selfSay('Do you want an ultimate healing rune with '..charges..' charges for '..price..' gold coins?')
        -- talk_state = 1
        -- itemid = 2273
    -- elseif msgcontains(msg, 'sudden death') or msgcontains(msg, 'sd') and ShopModule:getCount(msg) <= 100 then
        -- charges = ShopModule:getCount(msg)
        -- price = 60*charges
        -- selfSay('Do you want a sudden death rune with '..charges..' charges for '..price..' gold coins?')
        -- talk_state = 1
        -- itemid = 2268
    -- elseif msgcontains(msg, 'yes') and talk_state == 1 then
        -- if doPlayerRemoveMoney(cid, price) == TRUE then
            -- doPlayerGiveItem(cid, itemid, 1, charges)
            -- selfSay("You have bought this rune.")
            -- talk_state = 0
        -- else
            -- selfSay("You don't have enough money.")
            -- talk_state = 0
        -- end
    -- elseif msgcontains(msg, 'no') and talk_state == 1 then
        -- selfSay("Then not.")
        -- talk_state = 0
     end
    return TRUE
end

local node = keywordHandler:addKeyword({'vial'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'Do you wish to return all your empty vials for 5 gold coins each?'})
    node:addChildKeyword({'yes'}, returnVials, {itemid = 2006, charges = 0, cost = 5})
    node:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = 'All right then.'})


npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())
