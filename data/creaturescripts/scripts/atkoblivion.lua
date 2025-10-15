local BOSS_NAME = "Oblivion"
local STORAGE_ID = 578701

function onCombat(cid, target)
    local player = Player(cid)
    local monsterName = getCreatureName(target)
    if not player or not target then
        return false
    end

    if monsterName == BOSS_NAME and not isPlayer(target) then
		local time = os.time() + 20 -- Adicionando 20 segundos ao tempo atual
		local removetempo = 0
		local quaseAcabando = os.time() + 5
		
        if getPlayerStorageValue(cid, STORAGE_ID) <= 0 then
			setPlayerStorageValue(cid, STORAGE_ID, time) -- Adiciona 20 segundos no storage (Não cumulativo)
			
			addEvent(function()
                if getPlayerStorageValue(cid, STORAGE_ID) < os.time() then
                    setPlayerStorageValue(cid, STORAGE_ID, -1)
                end
            end, 21 * 1000) -- Removendo o storage após 21 segundos
            
			
			-- controle para adicionar apenas 1x para depois de 3 horas resetar o valor do storage do player
			if removetempo <= 0 then
				addEvent(function()
					if isPlayer(cid) then
						setPlayerStorageValue(cid, STORAGE_ID, -1)
					end
				end, 3 * 60 * 1000) -- Removendo o storage após 3 horas (Caso o player nao pegue a recompensa.
			end
		
		else
			-- verifica se tem menos de 5 segundos se tiver vai colocar 20 segundos na variavel (pra nao ficar adicionando toda hora) - Pra evitar de zerar bem quando o boss morrer.
			if getPlayerStorageValue(cid, STORAGE_ID) <= quaseAcabando then
				setPlayerStorageValue(cid, STORAGE_ID, time) -- Adiciona 20 segundos no storage (Não cumulativo)
				addEvent(function()
					if getPlayerStorageValue(cid, STORAGE_ID) < os.time() then
						setPlayerStorageValue(cid, STORAGE_ID, -1)
					end
				end, 21 * 1000) -- Removendo o storage após 21 segundos
				return true
			end
        end
    end
    return true
end