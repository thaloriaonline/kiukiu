local BOSS_NAME = "Oblivion"
local GLOBAL_STORAGE_ID = 838271
local REWARD_STORAGE_ID = 578701
local FIGHTER_STORAGE = 578702

function onDeath(cid, corpse, killer)
    doBroadcastMessage("The Demon Oblivion has been slain!", MESSAGE_EVENT_ADVANCE)
    setGlobalStorageValue(GLOBAL_STORAGE_ID, 1)

    for _, pid in ipairs(getPlayersOnline()) do		
        if getPlayerStorageValue(pid, REWARD_STORAGE_ID) >= 1 then
            doPlayerSendTextMessage(pid, MESSAGE_EVENT_ADVANCE, "Congratulations for helping to kill the Demon Oblivion! Go to Thais Temple and claim your reward from the chest!")
            setPlayerStorageValue(pid, FIGHTER_STORAGE, 1) -- Adiciona o Fighter_storage = 1 ao jogador que participou da luta
            setPlayerStorageValue(pid, REWARD_STORAGE_ID, -1) -- Define o REWARD_STORAGE_ID como -1 para evitar que o jogador receba a recompensa novamente
        end
    end
    
    return true
end