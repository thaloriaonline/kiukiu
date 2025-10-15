domodlib('task_func')

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)

local talkState = {}
local tasksPlayer = {}

function onCreatureAppear(cid) npcHandler:onCreatureAppear(cid) end
function onCreatureDisappear(cid) npcHandler:onCreatureDisappear(cid) end
function onCreatureSay(cid, type, msg) npcHandler:onCreatureSay(cid, type, msg) end
function onThink() npcHandler:onThink() end

function greetCallback(talkUser)
    if talkState[talkUser] ~= nil then
        talkState[talkUser] = nil
    end
    if tasksPlayer[talkUser] ~= nil then
        tasksPlayer[talkUser] = nil
    end
    return true
end



function creatureSayCallback(cid, type, msg)
    if(not npcHandler:isFocused(cid)) then
        return false
    end
	local talkUser = NPCHANDLER_CONVBEHAVIOR == CONVERSATION_DEFAULT and 0 or cid
    local msg = string.lower(msg)
	
    -- if isInArray({"task"}, msg) then
        -- npcHandler:say("Which mode are you interested on: {easy}, {medium}, {hard} or {very hard}", cid)
        -- talkState[talkUser] = 1
    -- elseif isInArray({"easy"}, msg) then
        -- npcHandler:say("Tell me the name of the monster you want to make the task: {Bugs}, {Snakes}, {Wasps}, {Dwarfs}, {Ghouls}, {Tortoise}, {Gladiator}, {Wild Warrior}, {Valkyrie}, {Amazon}, {Dark Magician}, {Crocodile}, {Elfs}, {Dark Apprentice}, {Mad Scientist}, {Goblins}, {Larvas}, {Minotaurs}, {Rotworms}, {Orcs}, {Scarabs}, {Tarantulas} and {Trolls} ", cid)
        -- talkState[talkUser] = 1
    -- elseif isInArray({"medium"}, msg) then
        -- npcHandler:say("Tell me the name of the monster you want to make the task: {Ancient Scarabs}, {Undeads}, {Djinns}, {Young Sea Serpent}, {Blood Crab}, {Beholders}, {Banshees}, {Barbarians}, {Quaras}, {Pirates}, {Mammoth}, {Ice Golem}, {Frost Giants}, {Crystal Spider}, {War Golems}, {Lizards}, {Cultists}, {Nightmare Scion}, {Mutateds}, {Earth Elemental}, {Hatchlings}, {Bog Raider}, {Apes}, {Black Knights}, {Cyclops}, {Demon Skeletons}, {Dragons}, {Carniphilas}, {Dwarf Guards}, {Fire Elementals}, {Giant Spiders}, {Heros}, {Necromancers}, {Orc Warlords}, {Terror Birds} and {Vampires}", cid)
        -- talkState[talkUser] = 1
    -- elseif isInArray({"hard"}, msg) then
        -- npcHandler:say("Tell me the name of the monster you want to make the task: {Behemoths}, {Hellspawn}, {Orclops}, {Orclops Berserker}, {Orclops Rockthrower}, {Devil Eye}, {Skull Demon}, {Infernalist}, {Medusa}, {Sea Serpent}, {Dragon Lords}, {Demons}, {Frost Dragons}, {Hydras}, {Serpent Spawns} and {Warlocks}!", cid)
        -- talkState[talkUser] = 1
    -- elseif isInArray({"very hard"}, msg) then
        -- npcHandler:say("Tell me the name of the monster you want to make the task: {Betrayed Wraiths}, {Blightwalkers}, {Grim Reaper}, {Dark Torturers}, {Phantasms}, {Defilers}, {Destroyers}, {Diabolic Imps}, {Hand of Cursed Fates}, {Hellhounds}, {Hellfire Fighters}, {Juggernauts}, {Lost Souls}, {Nightmares}, {Plaguesmiths}, {Son of Verminors} and {Undead Dragons} ", cid)
        -- talkState[talkUser] = 1
		
	if isInArray({"task"}, msg) and getPlayerStorageValue(cid, 998151) <= 0 then
		npcHandler:say("Which mode are you interested on: {easy}.", cid)
		talkState[talkUser] = 1
	
	elseif isInArray({"task"}, msg) and getPlayerStorageValue(cid, 998151) == 1 then
		npcHandler:say("Which mode are you interested on: {easy} or {medium}.", cid)
		talkState[talkUser] = 1
	
	elseif isInArray({"task"}, msg) and getPlayerStorageValue(cid, 998151) == 2 then
		npcHandler:say("Which mode are you interested on: {easy}, {medium} or {hard}", cid)
		talkState[talkUser] = 1
	
	elseif isInArray({"task"}, msg) and getPlayerStorageValue(cid, 998151) >= 3 then
		npcHandler:say("Which mode are you interested on: {easy}, {medium}, {hard} or {very hard}", cid)
		talkState[talkUser] = 1
		
	elseif isInArray({"advance", "proximo", "next", "avancar", "advanced"}, msg) then
		local playerNivel = getPlayerStorageValue(cid, 998151) -- Pegar o nível do jogador do storage 998151
		local playerPoints = getPlayerStorageValue(cid, 935157) -- Pegar os pontos do jogador do storage 935157

		if playerNivel == -1 then
			playerNivel = 0 -- Se o nível não estiver definido, inicializa como Beginner
			setPlayerStorageValue(cid, 998151, 0)
		end
		
		if playerNivel == 0 then
			if playerPoints < 6 then
				npcHandler:say("Your current level is Beginner and you have {" .. playerPoints .. " points}. To advance to the next level, you need {6 points} or more.", cid)
			else
				npcHandler:say("Your current level is Beginner and you have {" .. playerPoints .. " points}. Do you want to advance to Huntsman?", cid)
				talkState[talkUser] = 20 -- Mudar para um novo estado para capturar a resposta
			end
		elseif playerNivel == 1 then
			if playerPoints < 20 then
				npcHandler:say("Your current level is Huntsman and you have {" .. playerPoints .. " points}. To advance to the next level, you need {20 points} or more.", cid)
			else
				npcHandler:say("Your current level is Huntsman and you have {" .. playerPoints .. " points}. Do you want to advance to Big Game Hunter?", cid)
				talkState[talkUser] = 21 -- Mudar para um novo estado para capturar a resposta
			end
		elseif playerNivel == 2 then
			if playerPoints < 50 then
				npcHandler:say("Your current level is Big Game Hunter and you have {" .. playerPoints .. " points}. To advance to the next level, you need {50 points} or more.", cid)
			else
				npcHandler:say("Your current level is Big Game Hunter and you have {" .. playerPoints .. " points}. Do you want to advance to Elite Hunter?", cid)
				talkState[talkUser] = 22 -- Mudar para um novo estado para capturar a resposta
			end
		end
	elseif talkState[talkUser] == 20 then
		if msg == "yes" then
			setPlayerStorageValue(cid, 998151, 1) -- Aumenta o nível para Huntsman
			npcHandler:say("Congratulations! You have advanced to Huntsman!", cid)
			doSendMagicEffect(getCreaturePosition(cid), 13) -- Adiciona o efeito de brilho (13 é um efeito de brilho)
		elseif msg == "no" then
			npcHandler:say("Alright! Let me know if you change your mind.", cid)
		else
			npcHandler:say("Please answer with 'yes' or 'no'.", cid)
		end
		talkState[talkUser] = 0 -- Retorna ao estado inicial
	
	elseif talkState[talkUser] == 21 then
		if msg == "yes" then
			setPlayerStorageValue(cid, 998151, 2) -- Aumenta o nível para Big Game Hunter
			npcHandler:say("Congratulations! You have advanced to Big Game Hunter!", cid)
			doSendMagicEffect(getCreaturePosition(cid), 13) -- Adiciona o efeito de brilho (13 é um efeito de brilho)
		elseif msg == "no" then
			npcHandler:say("Alright! Let me know if you change your mind.", cid)
		else
			npcHandler:say("Please answer with 'yes' or 'no'.", cid)
		end
		talkState[talkUser] = 0 -- Retorna ao estado inicial
	
	elseif talkState[talkUser] == 22 then
			if msg == "yes" then
				setPlayerStorageValue(cid, 998151, 3) -- Aumenta o nível para Elite Hunter
				npcHandler:say("Congratulations! You have advanced to Elite Hunter!", cid)
				doSendMagicEffect(getCreaturePosition(cid), 13) -- Adiciona o efeito de brilho (13 é um efeito de brilho)
			elseif msg == "no" then
				npcHandler:say("Alright! Let me know if you change your mind.", cid)
			else
				npcHandler:say("Please answer with 'yes' or 'no'.", cid)
			end
			talkState[talkUser] = 0 -- Retorna ao estado inicial	
	elseif isInArray({"skill", "skills", "skill bonus", "magic level", "magic"}, msg) then
    local playerLevel = getPlayerStorageValue(cid, 998251) or 0  -- Inicializa como 0 se nulo
    local points = getPlayerStorageValue(cid, 935157) or 0       -- Inicializa como 0 se nulo
    local vocation = getPlayerVocation(cid)

    -- Verifica o nível e os pontos do jogador
    if playerLevel < 0 then
        playerLevel = 0
    end

    if points < 0 then
        points = 0
    end

    -- Verifica os pontos e pergunta se o jogador quer receber a recompensa
    if playerLevel == 0 and points >= 25 then
        talkState[talkUser] = 30
		if (getPlayerVocation(cid) == 1 or getPlayerVocation(cid) == 5 or getPlayerVocation(cid) == 2 or getPlayerVocation(cid) == 6) then 
			npcHandler:say("You have a reward of Skill Beginner to receive. You will gain {1 of Magic Level}?{Yes}?", cid)
		elseif (getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7) then
			npcHandler:say("You have a reward of Skill Beginner to receive. You will gain {1 of Distance Fighting}. Do you want to receive your skill bonus?{Yes}?", cid)
		else
			npcHandler:say("You have a reward of Skill Beginner to receive. You will gain {1} skill of {Sword Fighting}, {Club Fighting}, {Axe Fighting}. Do you want to receive your skill bonus?{Yes}?", cid)
		end
    elseif playerLevel == 1 and points >= 75 then
        talkState[talkUser] = 30
        if (getPlayerVocation(cid) == 1 or getPlayerVocation(cid) == 5 or getPlayerVocation(cid) == 2 or getPlayerVocation(cid) == 6) then 
			npcHandler:say("You have a reward of Skill Beginner to receive. You will gain {2 of Magic Level}?{Yes}?", cid)
		elseif (getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7) then
			npcHandler:say("You have a reward of Skill Beginner to receive. You will gain {2 of Distance Fighting}. Do you want to receive your skill bonus?{Yes}?", cid)
		else
			npcHandler:say("You have a reward of Skill Beginner to receive. You will gain {2} skill of {Sword Fighting}, {Club Fighting}, {Axe Fighting}. Do you want to receive your skill bonus?{Yes}?", cid)
		end
    elseif playerLevel == 2 and points >= 150 then
        talkState[talkUser] = 30
        if (getPlayerVocation(cid) == 1 or getPlayerVocation(cid) == 5 or getPlayerVocation(cid) == 2 or getPlayerVocation(cid) == 6) then 
			npcHandler:say("You have a reward of Skill Beginner to receive. You will gain {3 of Magic Level}?{Yes}?", cid)
		elseif (getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7) then
			npcHandler:say("You have a reward of Skill Beginner to receive. You will gain {3 of Distance Fighting}. Do you want to receive your skill bonus?{Yes}?", cid)
		else
			npcHandler:say("You have a reward of Skill Beginner to receive. You will gain {3} skill of {Sword Fighting}, {Club Fighting}, {Axe Fighting}. Do you want to receive your skill bonus?{Yes}?", cid)
		end
    elseif playerLevel == 3 and points >= 258 then
        talkState[talkUser] = 30
        if (getPlayerVocation(cid) == 1 or getPlayerVocation(cid) == 5 or getPlayerVocation(cid) == 2 or getPlayerVocation(cid) == 6) then 
			npcHandler:say("You have a reward of Skill Beginner to receive. You will gain {4 of Magic Level}?{Yes}?", cid)
		elseif (getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7) then
			npcHandler:say("You have a reward of Skill Beginner to receive. You will gain {4 of Distance Fighting}. Do you want to receive your skill bonus?{Yes}?", cid)
		else
			npcHandler:say("You have a reward of Skill Beginner to receive. You will gain {4} skill of {Sword Fighting}, {Club Fighting}, {Axe Fighting}. Do you want to receive your skill bonus?{Yes}?", cid)
		end
    else
        npcHandler:say("You do not have enough points to receive a skill reward.", cid)
    end
	
---------------------------------------------------------------------------------------------------------------------------

elseif talkState[talkUser] == 30 then
	if msg == "yes" then
		-- Adaptando para o trecho do NPC
		if getPlayerStorageValue(cid, 998251) == 0 and getPlayerStorageValue(cid, 935157) >= 25 then
			setPlayerStorageValue(cid, 998251, 1)
			setPlayerStorageValue(cid, 998252, 1)
			if (getPlayerVocation(cid) == 1 or getPlayerVocation(cid) == 5 or getPlayerVocation(cid) == 2 or getPlayerVocation(cid) == 6) then 
				npcHandler:say("Congratulations, you have received {1 of Magic Level}!", cid)
				doSendMagicEffect(getCreaturePosition(cid), 13) -- Adiciona o efeito de brilho (13 é um efeito de brilho)
			elseif (getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7) then
				npcHandler:say("Congratulations, you have received {1 of Distance Fighting}!", cid)
				doSendMagicEffect(getCreaturePosition(cid), 13) -- Adiciona o efeito de brilho (13 é um efeito de brilho)
			else
				npcHandler:say("Congratulations, you have received {1 of Sword Fighting}, {1 of Club Fighting} and {1 of Axe Fighting}!", cid)
				doSendMagicEffect(getCreaturePosition(cid), 13) -- Adiciona o efeito de brilho (13 é um efeito de brilho)
			end
		elseif getPlayerStorageValue(cid, 998251) == 1 and getPlayerStorageValue(cid, 935157) >= 75 then
			setPlayerStorageValue(cid, 998251, 2)
			setPlayerStorageValue(cid, 998252, 2)
			if (getPlayerVocation(cid) == 1 or getPlayerVocation(cid) == 5 or getPlayerVocation(cid) == 2 or getPlayerVocation(cid) == 6) then 
				npcHandler:say("Congratulations, you have received {2 of Magic Level}!", cid)
				doSendMagicEffect(getCreaturePosition(cid), 13) -- Adiciona o efeito de brilho (13 é um efeito de brilho)
			elseif (getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7) then
				npcHandler:say("Congratulations, you have received {2 of Distance Fighting}!", cid)
				doSendMagicEffect(getCreaturePosition(cid), 13) -- Adiciona o efeito de brilho (13 é um efeito de brilho)
			else
				npcHandler:say("Congratulations, you have received {2 of Sword Fighting}, {2 of Club Fighting} and {2 of Axe Fighting}!", cid)
				doSendMagicEffect(getCreaturePosition(cid), 13) -- Adiciona o efeito de brilho (13 é um efeito de brilho)
			end
		elseif getPlayerStorageValue(cid, 998251) == 2 and getPlayerStorageValue(cid, 935157) >= 150 then
			setPlayerStorageValue(cid, 998251, 3)
			setPlayerStorageValue(cid, 998252, 3)
			if (getPlayerVocation(cid) == 1 or getPlayerVocation(cid) == 5 or getPlayerVocation(cid) == 2 or getPlayerVocation(cid) == 6) then 
				npcHandler:say("Congratulations, you have received {3 of Magic Level}!", cid)
				doSendMagicEffect(getCreaturePosition(cid), 13) -- Adiciona o efeito de brilho (13 é um efeito de brilho)
			elseif (getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7) then
				npcHandler:say("Congratulations, you have received {3 of Distance Fighting}!", cid)
				doSendMagicEffect(getCreaturePosition(cid), 13) -- Adiciona o efeito de brilho (13 é um efeito de brilho)
			else
				npcHandler:say("Congratulations, you have received {3 of Sword Fighting}, {3 of Club Fighting} and {3 of Axe Fighting}!", cid)
				doSendMagicEffect(getCreaturePosition(cid), 13) -- Adiciona o efeito de brilho (13 é um efeito de brilho)
			end
		elseif getPlayerStorageValue(cid, 998251) == 3 and getPlayerStorageValue(cid, 935157) >= 258 then
			setPlayerStorageValue(cid, 998251, 4)
			setPlayerStorageValue(cid, 998252, 4)
			if (getPlayerVocation(cid) == 1 or getPlayerVocation(cid) == 5 or getPlayerVocation(cid) == 2 or getPlayerVocation(cid) == 6) then 
				npcHandler:say("Congratulations, you have received {4 of Magic Level}!", cid)
				doSendMagicEffect(getCreaturePosition(cid), 13) -- Adiciona o efeito de brilho (13 é um efeito de brilho)
			elseif (getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7) then
				npcHandler:say("Congratulations, you have received {4 of Distance Fighting}!", cid)
				doSendMagicEffect(getCreaturePosition(cid), 13) -- Adiciona o efeito de brilho (13 é um efeito de brilho)
			else
				npcHandler:say("Congratulations, you have received {4 of Sword Fighting}, {4 of Club Fighting} and {4 of Axe Fighting}!", cid)
				doSendMagicEffect(getCreaturePosition(cid), 13) -- Adiciona o efeito de brilho (13 é um efeito de brilho)
			end
		else
			npcHandler:say("You do not meet the requirements for this skill reward.", cid)
		end

        talkState[talkUser] = 0
    else
        npcHandler:say("You need to answer with 'yes' or 'no'.", cid)
    end
	
--------------------------------------------------------------------------------------------------------------------------------------------	
	
	elseif isInArray({"easy"}, msg) then
		npcHandler:say("Tell me the name of the monster you want to make the task: {Bugs}, {Snakes}, {Wasps}, {Dwarfs}, {Ghouls}, {Tortoise}, {Gladiator}, {Wild Warrior}, {Valkyrie}, {Amazon}, {Dark Magician}, {Crocodile}, {Elfs}, {Dark Apprentice}, {Mad Scientist}, {Goblins}, {Larvas}, {Minotaurs}, {Rotworms}, {Orcs}, {Scarabs}, {Tarantulas} and {Trolls}", cid)
		talkState[talkUser] = 1
	elseif isInArray({"medium"}, msg) then
		local playerNivel = getPlayerStorageValue(cid, 998151) -- Pegar o nível do jogador do storage 998151
		if playerNivel == -1 then
			playerNivel = 0
			setPlayerStorageValue(cid, 998151, 0) -- Inicializar o storage para Beginner
		end

		if playerNivel >= 1 then -- Verifica se o jogador é pelo menos nível 1
			npcHandler:say("Tell me the name of the monster you want to make the task: {Ancient Scarabs}, {blood bugs}, {Undeads}, {Djinns}, {Young Sea Serpent}, {Blood Crab}, {Beholders}, {Banshees}, {Barbarians}, {Quaras}, {Pirates}, {Mammoth}, {Ice Golem}, {Frost Giants}, {Crystal Spider}, {War Golems}, {Lizards}, {Cultists}, {Nightmare Scion}, {Mutateds}, {Earth Elemental}, {Hatchlings}, {Bog Raider}, {Apes}, {Black Knights}, {Cyclops}, {Demon Skeletons}, {Dragons}, {Carniphilas}, {Dwarf Guards}, {Fire Elementals}, {Giant Spiders}, {Heros}, {Necromancers}, {Orc Warlords}, {Terror Birds} and {Vampires}", cid)
			talkState[talkUser] = 1
		else
			npcHandler:say("You are not high enough level to access medium tasks.", cid)
			talkState[talkUser] = 0
		end
	elseif isInArray({"hard"}, msg) then
		local playerNivel = getPlayerStorageValue(cid, 998151)
		if playerNivel == -1 then
			playerNivel = 0
			setPlayerStorageValue(cid, 998151, 0)
		end

		if playerNivel >= 2 then -- Verifica se o jogador é pelo menos nível 2
			npcHandler:say("Tell me the name of the monster you want to make the task: {Behemoths}, {Darkworms}, {Dogros}, {Hellspawn}, {Orclops}, {Orclops Berserker}, {Orclops Rockthrower}, {Devil Eye}, {Lotus Spiders}, {Skull Demon}, {Infernalist}, {Medusa}, {Sea Serpent}, {Dragon Lords}, {Minohorns}, {Spithis}, {Demons}, {Frost Dragons}, {Hydras}, {Serpent Spawns} and {Warlocks}!", cid)
			talkState[talkUser] = 1
		else
			npcHandler:say("You are not high enough level to access hard tasks.", cid)
			talkState[talkUser] = 0
		end
	elseif isInArray({"very hard"}, msg) then
		local playerNivel = getPlayerStorageValue(cid, 998151)
		if playerNivel == -1 then
			playerNivel = 0
			setPlayerStorageValue(cid, 998151, 0)
		end

		if playerNivel >= 3 then -- Verifica se o jogador é pelo menos nível 3
			npcHandler:say("Tell me the name of the monster you want to make the task: {Albino Dragons}, {Betrayed Wraiths}, {Black Dragons}, {Blightwalkers}, {Bruxas}, {Desert Spiders}, {Grim Reaper}, {Dark Torturers}, {Phantasms}, {Defilers}, {Destroyers}, {Diabolic Imps}, {Hand of Cursed Fates}, {Hellhounds}, {Hellfire Fighters},  {Juggernauts}, {Lathus}, {Lost Souls}, {Lorecros}, {Nightmares}, {Plaguesmiths}, {Son of Verminors} and {Undead Dragons}", cid)
			talkState[talkUser] = 1
		else
			npcHandler:say("You are not high enough level to access very hard tasks.", cid)
			talkState[talkUser] = 0
		end

	
	elseif talkState[talkUser] == 1 then
		if tasktabble[msg] then		
		-- Verificar o nível da task
		local taskNivel = tasktabble[msg].nivel
		local playerNivel = getPlayerStorageValue(cid, 998151) -- Pegar o nível do jogador do storage 998151
		-- Se o playerNivel for -1, significa que ele nunca teve esse storage definido. Definimos para 0.
		if playerNivel == -1 then
			playerNivel = 0
			setPlayerStorageValue(cid, 998151, 0) -- Inicializar o storage para Beginner
		end


			-- Verificações por nível:
			-- Nível 0 ou sem storage: apenas tasks de nível 0
			if playerNivel == 0 and taskNivel > 0 then
				npcHandler:say("You are a Beginner and to do this task you must be at least Huntsman level or higher.", cid)
				talkState[talkUser] = 0
				return true
			end

			-- Nível 1 (Huntsman): apenas tasks de nível 1 ou inferior
			if playerNivel == 1 and taskNivel > 1 then
				npcHandler:say("You are a Huntsman and to do this task you must be at least Big Game Hunter level or higher.", cid)
				talkState[talkUser] = 0
				return true
			end

			-- Nível 2 (Big Game Hunter): apenas tasks de nível 2 ou inferior
			if playerNivel == 2 and taskNivel > 2 then
				npcHandler:say("You are a Big Game Hunter and to do this task you must be at least Elite Hunter level.", cid)
				talkState[talkUser] = 0
				return true
			end

			-- Nível 3 (Elite Hunter): permite tasks até nível 3 (todas)
			-- Se o jogador pode fazer a task, prosseguir com as verificações padrão
			local tasks, count = checkTasks(cid)
			if (#tasks < max_task_per_time) then
				local contagem = getPlayerStorageValue(cid, tasktabble[msg].storage)
				if (contagem == -1) then contagem = 1 end
				if not tonumber(contagem) then 
					return npcHandler:say('You already finished the '..msg..' task.', cid) 
				end -- AQUI VERIFICA SE JA FEZ A TASK

				if contagem ~= "Finished" then
					-- A tarefa ainda não foi concluída, o jogador pode iniciá-la
					setPlayerStorageValue(cid, tasktabble[msg].storage_start, 1)
					npcHandler:say("Great! Come back once you've killed "..string.sub(((contagem)-1)-tasktabble[msg].count, 2).." "..msg..".", cid)
					talkState[talkUser] = 0
				else
					-- A tarefa já foi concluída
					npcHandler:say('You already finished the '..msg..' task.', cid)
					talkState[talkUser] = 0
				end
			else
				npcHandler:say('You can only have '..max_task_per_time..' tasks per time.', cid)
				talkState[talkUser] = 0
			end



	
    -- elseif talkState[talkUser] == 1 then
        -- if tasktabble[msg] then
            -- local tasks, count = checkTasks(cid)
            -- if (#tasks < max_task_per_time) then
                -- local contagem = getPlayerStorageValue(cid, tasktabble[msg].storage)
                -- if (contagem == -1) then contagem = 1 end
                -- if not tonumber(contagem) then return npcHandler:say('You already finished the '..msg..' task.', cid) end -- AQUI VERIFICA SE JA FEZ A TASK
				-- if contagem ~= "Finished" then
					-- --A tarefa ainda não foi concluída, o jogador pode iniciá-la novamente
					-- setPlayerStorageValue(cid, tasktabble[msg].storage_start, 1)
					-- npcHandler:say("Great! Come back once you've killed "..string.sub(((contagem)-1)-tasktabble[msg].count, 2).." "..msg..".", cid)
					-- talkState[talkUser] = 0
				-- else
					-- --A tarefa já foi concluída, informe o jogador
					-- npcHandler:say('You already finished the '..msg..' task.', cid)
					-- talkState[talkUser] = 0
				-- end

                -- setPlayerStorageValue(cid, tasktabble[msg].storage_start, 1)
                -- npcHandler:say("Great! Come back once you killed "..string.sub(((contagem)-1)-tasktabble[msg].count, 2).." "..msg..".", cid)
                -- talkState[talkUser] = 0
            -- else
                -- npcHandler:say('You can only have '..max_task_per_time..' tasks per time.', cid)
                -- talkState[talkUser] = 0
            -- end
			
	elseif isInArray({"receber","reward","recompensa","report","reportar","receiver"}, msg) then
        local tasks = checkTasks(cid)
        if #tasks > 0 then
            local task = {}
            for i = 1, #tasks do task[#task + 1] = tasks[i][1] end
			npcHandler:say('Which task reward would you like to get: {' .. table.concat(task, "}, {") .. '}', cid)
            talkState[talkUser] = 3
            tasksPlayer[talkUser] = task
        else
            talkState[talkUser] = 0
            npcHandler:say("You dont have any task mission.", cid)
        end
    elseif talkState[talkUser] == 3 and isInArray(tasksPlayer[talkUser], msg) then
        local tasks = checkTasks(cid)
        for i = 1, #tasks do
            local k, v = tasks[i][1], tasks[i][2]
            if (k == msg) then
                local contagem = getPlayerStorageValue(cid, v.storage)
                if (contagem == -1) then contagem = 1 end

                if (((contagem) - 1) >= v.count) then
                    local reward = {}
                    if (v.exp) then doPlayerAddExp(cid, v.exp) reward[#reward + 1] = v.exp.." experience points" end
                    if (v.money) then doPlayerAddMoney(cid, v.money) reward[#reward + 1] = v.money.." gold coins" end
                    if (v.reward) then
                        for j = 1, #v.reward do
                            reward[#reward + 1] = (v.reward[j][2] > 1 and v.reward[j][2].." " or "") .. getItemNameById(v.reward[j][1]):lower()
                            doPlayerAddItem(cid, v.reward[j][1], v.reward[j][2])
                        end
                    end
                    npcHandler:say("Congratulations! You have finished "..k.." task and your reward is "..table.concat(reward, ", "):gsub("(.*),", "%1 and")..".", cid)
                    setPlayerStorageValue(cid, v.storage, "Finished")
                    setPlayerStorageValue(cid, v.storage_start, 0)
                    setPlayerStorageValue(cid, v.storage_site, 1)
					if (getPlayerStorageValue(cid, v.storage) == "Finished") then
						setPlayerStorageValue(cid, 935157, math.max(0, tonumber(getPlayerStorageValue(cid, 935157))) + v.point)
						setPlayerStorageValue(cid, 521456, math.max(0, tonumber(getPlayerStorageValue(cid, 521456))) + 1)
					end
                    finisheAllTask(cid)
                    talkState[talkUser] = 0
                    break
                else
                    npcHandler:say('Your '..k..' task is not completed yet, you just killed '..((contagem)-1)..'/'..v.count..' '..k..'.', cid)
                end
            end
        end
    elseif isInArray({"cancel","sair","leave","exit"}, msg) then
        local tasks = checkTasks(cid)
        if #tasks > 0 then
            local task = {}
            for i = 1, #tasks do task[#task + 1] = tasks[i][1] end
            npcHandler:say('Which task would you like to cancel: {'..table.concat(task, "}, {")..'}', cid)
            talkState[talkUser] = 2
            tasksPlayer[talkUser] = task
        else
            talkState[talkUser] = 0
            npcHandler:say("You dont have any task mission.", cid)
        end
	elseif isInArray({"status", "stat"}, msg) then
		local tasks = checkTasks(cid)
        if #tasks > 0 then
            local task = {}
            for i = 1, #tasks do task[#task + 1] = tasks[i][1] end
            npcHandler:say('What task status would you like to know: '..table.concat(task, ", "), cid)
            talkState[talkUser] = 9
            tasksPlayer[talkUser] = task
        else
            talkState[talkUser] = 0
            npcHandler:say("You dont have any task mission.", cid)
        end		
	elseif talkState[talkUser] == 9 and isInArray(tasksPlayer[talkUser], msg) then
        local tasks = checkTasks(cid)
        for i = 1, #tasks do
            local k, v = tasks[i][1], tasks[i][2]
            if (k == msg) then
                local contagem = getPlayerStorageValue(cid, v.storage)
                if (((contagem) - 1) >= v.count) then
					npcHandler:say("Congratulations! You have finished "..k.." task.", cid)                
				else
                    npcHandler:say('Your '..k..' task is not completed yet, you just killed '..((contagem)-1)..'/'..v.count..' '..k..'.', cid)
				end
            end
        end
		talkState[talkUser] = 0
    elseif talkState[talkUser] == 2 and isInArray(tasksPlayer[talkUser], msg) then
        local tasks = checkTasks(cid)
        for i = 1, #tasks do
            local k, v = tasks[i][1], tasks[i][2]
            if (k == msg) then
                setPlayerStorageValue(cid, v.storage_start, 0)
                setPlayerStorageValue(cid, v.storage, 1)
                npcHandler:say("Your "..k.." task has been canceled.", cid)
                talkState[talkUser] = 0
                break
            end
        end
    elseif (msg == "no") then
        selfSay(((talkState[talkUser] and talkState[talkUser] > 0) and "Alright then." or "No what?"), cid)
        talkState[talkUser] = 0  
        else
            npcHandler:say('This task name does not exist, please try again.', cid)
            talkState[talkUser] = 1
        end
    elseif isInArray({"receber","reward","recompensa","report","reportar","receiver"}, msg) then
        local tasks = checkTasks(cid)
        if #tasks > 0 then
            local task = {}
            for i = 1, #tasks do task[#task + 1] = tasks[i][1] end
            npcHandler:say('Which task reward would you like to get: {' .. table.concat(task, "}, {") .. '}', cid)
            talkState[talkUser] = 3
            tasksPlayer[talkUser] = task
        else
            talkState[talkUser] = 0
            npcHandler:say("You dont have any task mission.", cid)
        end		
    elseif talkState[talkUser] == 3 and isInArray(tasksPlayer[talkUser], msg) then
        local tasks = checkTasks(cid)
        for i = 1, #tasks do
            local k, v = tasks[i][1], tasks[i][2]
            if (k == msg) then
                local contagem = getPlayerStorageValue(cid, v.storage)
                if (contagem == -1) then contagem = 1 end

                if (((contagem) - 1) >= v.count) then
                    local reward = {}
                    if (v.exp) then doPlayerAddExp(cid, v.exp) reward[#reward + 1] = v.exp.." experience points" end
                    if (v.money) then doPlayerAddMoney(cid, v.money) reward[#reward + 1] = v.money.." gold coins" end
                    if (v.reward) then
                        for j = 1, #v.reward do
                            reward[#reward + 1] = (v.reward[j][2] > 1 and v.reward[j][2].." " or "") .. getItemNameById(v.reward[j][1]):lower()
                            doPlayerAddItem(cid, v.reward[j][1], v.reward[j][2])
                        end
                    end
                    npcHandler:say("Congratulations! You have finished "..k.." task and your reward is "..table.concat(reward, ", "):gsub("(.*),", "%1 and")..".", cid)
                    setPlayerStorageValue(cid, v.storage, "Finished")
                    setPlayerStorageValue(cid, v.storage_start, 0)
                    setPlayerStorageValue(cid, v.storage_site, 1)
					setPlayerStorageValue(cid, 935157, math.max(0, tonumber(getPlayerStorageValue(cid, 935157))) + v.point)
                    setPlayerStorageValue(cid, 521456, math.max(0, tonumber(getPlayerStorageValue(cid, 521456))) + 1)
                    finisheAllTask(cid)
                    talkState[talkUser] = 0
                    break
                else
                    npcHandler:say('Your '..k..' task is not completed yet, you just killed '..((contagem)-1)..'/'..v.count..' '..k..'.', cid)
                end
            end
        end
    elseif isInArray({"cancel","sair","leave","exit"}, msg) then
        local tasks = checkTasks(cid)
        if #tasks > 0 then
            local task = {}
            for i = 1, #tasks do task[#task + 1] = tasks[i][1] end
            npcHandler:say('Which task would you like to cancel: {'..table.concat(task, "}, {")..'}', cid)

            talkState[talkUser] = 2
            tasksPlayer[talkUser] = task
        else
            talkState[talkUser] = 0
            npcHandler:say("You dont have any task mission.", cid)
        end
	elseif isInArray({"status", "stat"}, msg) then
		local tasks = checkTasks(cid)
        if #tasks > 0 then
            local task = {}
            for i = 1, #tasks do task[#task + 1] = tasks[i][1] end
            npcHandler:say('What task status would you like to know: '..table.concat(task, ", "), cid)
            talkState[talkUser] = 9
            tasksPlayer[talkUser] = task
        else
            talkState[talkUser] = 0
            npcHandler:say("You dont have any task mission.", cid)
        end		
	elseif talkState[talkUser] == 9 and isInArray(tasksPlayer[talkUser], msg) then
        local tasks = checkTasks(cid)
        for i = 1, #tasks do
            local k, v = tasks[i][1], tasks[i][2]
            if (k == msg) then
                local contagem = getPlayerStorageValue(cid, v.storage)
                if (((contagem) - 1) >= v.count) then
					npcHandler:say("Congratulations! You have finished "..k.." task.", cid)                
				else
                    npcHandler:say('Your '..k..' task is not completed yet, you just killed '..((contagem)-1)..'/'..v.count..' '..k..'.', cid)
				end
            end
        end
		talkState[talkUser] = 0		
    elseif talkState[talkUser] == 2 and isInArray(tasksPlayer[talkUser], msg) then
        local tasks = checkTasks(cid)
        for i = 1, #tasks do
            local k, v = tasks[i][1], tasks[i][2]
            if (k == msg) then
                setPlayerStorageValue(cid, v.storage_start, 0)
                setPlayerStorageValue(cid, v.storage, 1)
                npcHandler:say("Your "..k.." task has been canceled.", cid)
                talkState[talkUser] = 0
                break
            end
        end
    elseif (msg == "no") then
        selfSay(((talkState[talkUser] and talkState[talkUser] > 0) and "Alright then." or "No what?"), cid)
        talkState[talkUser] = 0  
    end
    return true
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())