-- Arquivo: invasion.lua

-- Lista de invasões disponíveis
local invasions = {
    -- Ab Dendriel
    ["badgerab"] = 275001,    
    ["bearwaspab"] = 275002,
    ["wolfab"] = 275003,
    -- Carlin
    ["orcCarlin"] = 275004,
    ["amazonCarlin"] = 275005,
    ["trollCarlin"] = 275006,
    -- Thais
    ["orcfarolThais"] = 275007,
    ["waspThais"] = 275008,
    ["orcThais"] = 275009,
    -- Venore
    ["elfVenore"] = 275010,
    -- Ankrahmun
    ["nomadAnkrahmun"] = 275011,
    ["scarabAnkrahmun"] = 275012,
    ["undeadAnkrahmun"] = 275013,
    -- Darashia
    ["undeadDarashia"] = 275014,
    ["minotaurDarashia"] = 275015,
    -- Bosses
    ["thehornedfox"] = 275016,
    ["Demodras"] = 275017,
    ["theoldwidow"] = 275018,
    ["oldOrc"] = 275019,
    -- Rookgaard
    ["rats"] = 275020,
}

local chanceOfInvasion = 20 -- Defina a porcentagem de chance de ocorrer a invasão (20% neste caso)
local lastRaidTime = {} -- Tabela para armazenar o tempo da última raid

function onThink(interval)
    local availableInvasions = {}
    local currentTime = os.time()

    for invasionName, storageId in pairs(invasions) do
        local lastTime = lastRaidTime[invasionName] or 0
        -- Verifica se a invasão pode ocorrer (20 horas)
        if (currentTime - lastTime) >= 72000 then
            table.insert(availableInvasions, invasionName)
        end
    end

    local chance = math.random(1, 100)
    if chance <= chanceOfInvasion then
        if #availableInvasions > 0 then
            local chosenInvasion = availableInvasions[math.random(1, #availableInvasions)]
            executeRaid(chosenInvasion)
            lastRaidTime[chosenInvasion] = os.time() -- Atualiza o tempo da última invasão
            print("A Raid " .. chosenInvasion .. " está começando!") -- Log de aviso
        else
            print("Nenhuma invasão disponível.")
        end
    else
        print("Não ocorreu a invasão.")
    end

    return true
end
