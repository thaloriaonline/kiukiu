local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)

function onCreatureAppear(cid)			npcHandler:onCreatureAppear(cid)			end
function onCreatureDisappear(cid)		npcHandler:onCreatureDisappear(cid)			end
function onCreatureSay(cid, type, msg)	npcHandler:onCreatureSay(cid, type, msg)	end
function onThink()						npcHandler:onThink()						end

function creatureSayCallback(cid, type, msg)
	if not npcHandler:isFocused(cid) then
		return false
	end
		
		-- Paradox
		local key = "PD-D-KS-P-PD"
		local queststate1 = getPlayerStorageValue(cid,6667)
		local player = Player(cid)

		if msgcontains(msg:lower(), 'math') and queststate1 == 1 then
        npcHandler:say('My surreal numbers are based on astonishing facts. Are you interested in learning the secret of mathemagics?')
        talk_state = 1
		elseif msgcontains(msg:lower(), 'yes') and talk_state == 1 then
            npcHandler:say('But first tell me your favourite colour please!')
                talk_state = 2
		elseif msgcontains(msg:lower(), 'green') and talk_state == 2 then
            npcHandler:say('Very interesting. So are you ready to proceed in you lesson in mathemagics?')
				doPlayerRemoveMoney(cid,1000)
					talk_state = 3
		elseif msgcontains(msg:lower(), 'yes') and talk_state == 3 then
            npcHandler:say('So know that everthing is based on the simple fact that 1 + 1 = 2!')
				setPlayerStorageValue(cid,6668,1)
                talk_state = 4
		elseif msgcontains(msg:lower(), 'bye') and (talk_state >= 1 and talk_state <= 4) then
			npcHandler:say('Good bye! Dont forget about the secrets of mathemagics..')
			talk_state = 0
		
		-- Hat of the mad		
	elseif getPlayerStorageValue(cid, 95959) == 1 and msgcontains(msg:lower(), "riddle") then
			npcHandler:say("Great riddle, isn´t it? If you can tell me the correct answer, I will give you something. Hehehe!", cid)
			talking = 1
	elseif getPlayerStorageValue(cid, 95959) == 1 and msgcontains(msg:lower(), "pd") then
			npcHandler:say("Hurray! For that I will give you my key for - hmm - let´s say ... some apples. Interested?", cid)
			talking = 2

	elseif getPlayerStorageValue(cid, 95959) == 1 and msgcontains(msg:lower(), "yes") then
		if talking == 2 then
			if doPlayerRemoveItem(cid, 2674, 7) then
				npcHandler:say("Mnjam - excellent apples. Now - about that key. You are sure want it?", cid)
				talking = 3
			else
				npcHandler:say("Get some more apples first!", cid)
				talking = 0
			end
		
		elseif talking == 3 then
			npcHandler:say("Really, really?", cid)
			talking = 4
		elseif talking == 4 then
			npcHandler:say("Really, really, really, really?", cid)
			talking = 5
		elseif talking == 5 then					
			npcHandler:say("Then take it and get happy - or die, hehe.", cid)
			key = doPlayerAddItem(cid, 2088, 1)
			doSetItemActionId(key,3666)
			setPlayerStorageValue(cid, 98989, 1)
			talking = 0
		elseif getPlayerStorageValue(cid, 98989) == 1 and (msgcontains(msg:lower(), 'yes') and talking == 5) then
			npcHandler:say('I already gave you the key.')
			talking = 0
		end
	end	
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())