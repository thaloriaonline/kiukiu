local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)

local soulOrbId = 8635 -- ID do Soul Orb (ajuste se necessário)
local infernalBoltId = 8170 -- ID do Infernal Bolt (ajuste se necessário)
local maxOrbs = 500 -- Limite máximo de Soul Orbs por troca
local exchangeRate = 3 -- Taxa de troca: 1 Soul Orb = 3 Infernal Bolts

local talkState = {}

function onCreatureAppear(cid) npcHandler:onCreatureAppear(cid) end
function onCreatureDisappear(cid) npcHandler:onCreatureDisappear(cid) end
function onCreatureSay(cid, type, msg) npcHandler:onCreatureSay(cid, type, msg) end
function onThink() npcHandler:onThink() end

function creatureSayCallback(cid, type, msg)
    if not npcHandler:isFocused(cid) then
        return false
    end

    local player = cid
    local talkUser = NPCHANDLER_CONVBEHAVIOR == CONVERSATION_DEFAULT and 0 or cid
    talkState[talkUser] = talkState[talkUser] or 0

    -- Normaliza a mensagem para minúsculas e remove espaços extras
    msg = string.lower(msg):trim()

    -- Verifica se a mensagem contém "soul orb" ou "soul orbs"
    if msg:match("soul orb") or msg:match("soul orbs") then
        -- Extrai o número antes de "soul orb" ou "soul orbs", se houver
        local quantity = 1 -- Padrão é 1 se não especificar quantidade
        local numberPattern = "^(%d+)%D*soul orb" -- Pega apenas dígitos antes de "soul orb" ou "soul orbs"
        local extractedNumber = msg:match(numberPattern)

        if extractedNumber then
            -- Converte para número, ignorando caracteres especiais
            quantity = tonumber(extractedNumber) or 1
        end

        -- Limita a quantidade entre 1 e 500
        if quantity > maxOrbs then
            quantity = maxOrbs
        elseif quantity < 1 then
            quantity = 1
        end

        -- Calcula a quantidade de Infernal Bolts
        local bolts = quantity * exchangeRate

        -- Armazena os valores no estado da conversa
        talkState[talkUser] = 1
        talkState[talkUser .. "_orbs"] = quantity
        talkState[talkUser .. "_bolts"] = bolts

        -- Pergunta ao jogador
        npcHandler:say("Do you want to exchange " .. quantity .. " Soul Orb" .. (quantity > 1 and "s" or "") .. " for " .. bolts .. " Infernal Bolts? Say 'yes' or 'no'.", cid)
        return true
    end

    -- Verifica resposta "yes" ou "no"
    if talkState[talkUser] == 1 then
        if msg == "yes" then
            local orbsToExchange = talkState[talkUser .. "_orbs"]
            local boltsToGive = talkState[talkUser .. "_bolts"]

            -- Verifica se o jogador tem Soul Orbs suficientes
            if getPlayerItemCount(cid, soulOrbId) >= orbsToExchange then
                -- Remove os Soul Orbs
                doPlayerRemoveItem(cid, soulOrbId, orbsToExchange)
                -- Adiciona os Infernal Bolts
                doPlayerAddItem(cid, infernalBoltId, boltsToGive)
                npcHandler:say("Here are your " .. boltsToGive .. " Infernal Bolts!", cid)
            else
                npcHandler:say("You don't have enough Soul Orbs for this exchange.", cid)
            end
            talkState[talkUser] = 0
            return true
        elseif msg == "no" then
            npcHandler:say("Alright, let me know if you change your mind.", cid)
            talkState[talkUser] = 0
            return true
        end
    end

    return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())