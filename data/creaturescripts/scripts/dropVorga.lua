-- Crie um arquivo com o nome "event_natal.lua" no diretório "data/creaturescripts/scripts/"

-- Lista de monstros do evento de Natal
local participatingMonsters = {
    "Devil Eye",
 	"Black Knight", 
	"Hero", 
	"Dragon", 
	"Dragon Lord",
	"Frost Dragon",
	"Hydra",
	"Sea Serpent",
	"Giant Spider"
}

-- Chance de drop (5%)
local dropChance = 5

-- Função para processar o drop de itens de Natal
function onKill(cid, target)
	if getPlayerLevel(cid) >= 75 then
		if getPlayerStorageValue(cid, 161161) >= 1 then
			-- local isEventActive = getGlobalStorageValue(515110) -- Use o número 515110 como variável global
			local monsterName = getCreatureName(target)
			
			-- Verifique se o evento está ativo e se o monstro morto está na lista de monstros participantes
			if isInArray(participatingMonsters, monsterName) then
				-- Gere um número aleatório de 1 a 100
				local randomNumber = math.random(1, 100)

				-- Verifique se o número aleatório está dentro da chance de drop
				if randomNumber <= dropChance then
					-- Defina o ID do item de Natal
					local itemId = 8545 -- ID do item Elemental Earth Token

					-- Determine a quantidade aleatória de itens (de 1 a 3)
					local itemCount = 1

					-- Adicione a quantidade especificada do item de Natal ao inventário do jogador
					doPlayerAddItem(cid, itemId, itemCount)
				end
			end
		end
	end
    return true
end
