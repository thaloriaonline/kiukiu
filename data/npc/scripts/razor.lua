local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)

function onCreatureAppear(cid) npcHandler:onCreatureAppear(cid) end
function onCreatureDisappear(cid) npcHandler:onCreatureDisappear(cid) end
function onCreatureSay(cid, type, msg) npcHandler:onCreatureSay(cid, type, msg) end
function onThink() npcHandler:onThink() end

local elementalStone = 8835
local fireStone = 8841
local waterStone = 8838
local airStone = 8840
local earthStone = 8839

local function creatureSayCallback(cid, type, msg)
    if not npcHandler:isFocused(cid) then
        return false
    end
    
    local player = Player(cid)
    if not player then
        return false
    end
    
    msg = msg:lower()
    
    -- Inicialize o tópico para o jogador se ele ainda não tiver
    if not npcHandler.topic then
        npcHandler.topic = {}
    end
    if not npcHandler.topic[cid] then
        npcHandler.topic[cid] = 0
    end
    
    if msg:find("elemental") or msg:find("stone") or msg:find("elemental stone") or msg:find("elemental stones") then
        npcHandler:say("Do you wish to exchange the stones of the four elements for the Elemental Stone?", cid)
        npcHandler.topic[cid] = 1
    elseif msg:find("yes") and npcHandler.topic[cid] == 1 then
        local missingStones = {}
        if getPlayerItemCount(cid, fireStone) == 0 then table.insert(missingStones, "{Elemental Fire Stone}") end
        if getPlayerItemCount(cid, waterStone) == 0 then table.insert(missingStones, "{Elemental Water Stone}") end
        if getPlayerItemCount(cid, airStone) == 0 then table.insert(missingStones, "{Elemental Air Stone}") end
        if getPlayerItemCount(cid, earthStone) == 0 then table.insert(missingStones, "{Elemental Earth Stone}") end
        
        if #missingStones == 0 then
            -- Verifica se todas as pedras podem ser removidas
            if doPlayerRemoveItem(cid, fireStone, 1) and
               doPlayerRemoveItem(cid, waterStone, 1) and
               doPlayerRemoveItem(cid, airStone, 1) and
               doPlayerRemoveItem(cid, earthStone, 1) then
                doPlayerAddItem(cid, elementalStone, 1)
                npcHandler:say("Now you can use this Elemental Stone, which will grant you the power to pass through Ferumbras' Barrier and enter Dark Darashia.", cid)
            else
                npcHandler:say("Something went wrong. Please make sure you have all the required stones.", cid)
            end
        else
            npcHandler:say("You are missing the following stones: " .. table.concat(missingStones, ", ") .. ". You can obtain these stones by defeating the bosses of the elemental dungeons.", cid)
        end
        npcHandler.topic[cid] = 0
    elseif msg:find("no") and npcHandler.topic[cid] == 1 then
        npcHandler:say("You can obtain the Elemental Stones in the elemental dungeons. Come back when you have all of them.", cid)
        npcHandler.topic[cid] = 0
    elseif msg:find("rare") or msg:find("rare items") then
        npcHandler:say("I buy {Titans Crossbow}, {Bow of Relic}, {Basher Hammer}, {Claymore Sword}, {Skull Chopper Axe}.", cid)
    end
    return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())