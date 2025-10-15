local keywordHandler = KeywordHandler:new()
        local npcHandler = NpcHandler:new(keywordHandler)
        NpcSystem.parseParameters(npcHandler)
        
        
        
        -- OTServ event handling functions start
        function onCreatureAppear(cid)				npcHandler:onCreatureAppear(cid) end
        function onCreatureDisappear(cid) 			npcHandler:onCreatureDisappear(cid) end
        function onCreatureSay(cid, type, msg) 	npcHandler:onCreatureSay(cid, type, msg) end
        function onThink() 						npcHandler:onThink() end
        -- OTServ event handling functions end
 local function creatureSayCallback(cid, type, msg)
	
	local talkUser = NPCHANDLER_CONVBEHAVIOR == CONVERSATION_DEFAULT and 0 or cid
	
	local storageExhaust = 99922
	
	 if (msgcontains(msg, 'bring me to') and getPlayerStorageValue(cid, storageExhaust) > os.time()) then
		 doPlayerSendCancel(cid, 'You are exausted.')
		 doSendMagicEffect(getThingPos(cid), 2)
         return false
     end  
	
	if (msgcontains(msg, 'bring') and msgcontains(msg, 'me') and msgcontains(msg, 'to') and msgcontains(msg, 'darashia') and (not npcHandler:isFocused(cid))) then
		-- if isPremium(cid) == TRUE then
			local randomDara = math.random(1, 4)
			if randomDara == 1 then
				DaraPosition = {x = 33269, y = 32440, z = 6}
			elseif randomDara == 2 then
				DaraPosition = {x = 33269, y = 32442, z = 6}              ----> Destination from Dara Carpet <---- 
			elseif randomDara == 3 then
				DaraPosition = {x = 33271, y = 32440, z = 6}              ----> Destination from Dara Carpet <---- 
			elseif randomDara == 4 then
				DaraPosition = {x = 33271, y = 32442, z = 6}              ----> Destination from Dara Carpet <---- 
			else
				DaraPosition = {x = 33267, y = 32441, z = 6}              ----> Destination from Dara Carpet <---- 
			end
			doTeleportThing(cid,DaraPosition)
			setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
			-- else
				-- if doPlayerRemoveMoney(cid, 40) == TRUE then
				-- local randomDara = math.random(1, 4)
			-- if randomDara == 1 then
				-- DaraPosition = {x = 33269, y = 32440, z = 6}
			-- elseif randomDara == 2 then
				-- DaraPosition = {x = 33269, y = 32442, z = 6}              ----> Destination from Dara Carpet <---- 
			-- elseif randomDara == 3 then
				-- DaraPosition = {x = 33271, y = 32440, z = 6}              ----> Destination from Dara Carpet <---- 
			-- elseif randomDara == 4 then
				-- DaraPosition = {x = 33271, y = 32442, z = 6}              ----> Destination from Dara Carpet <---- 
			-- else
				-- DaraPosition = {x = 33267, y = 32441, z = 6}              ----> Destination from Dara Carpet <---- 
			-- end
			-- doTeleportThing(cid,DaraPosition)
				-- setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
				-- else 
				 -- selfSay('Sorry, you don\'t have enough money.') 
				-- end
			-- end	
	elseif (msgcontains(msg, 'bring') and msgcontains(msg, 'me') and msgcontains(msg, 'to') and msgcontains(msg, 'femor hills') and (not npcHandler:isFocused(cid))) then
		-- if isPremium(cid) == TRUE then
			local randomHills = math.random(1, 4)
			if randomHills == 1 then
				HillsPosition = {x = 32535, y = 31836, z = 4}
			elseif randomHills == 2 then
				HillsPosition = {x = 32536, y = 31838, z = 4}              ----> Destination from Hills Carpet <---- 
			elseif randomHills == 3 then
				HillsPosition = {x = 32537, y = 31837, z = 4}              ----> Destination from Hills Carpet <---- 
			elseif randomHills == 4 then
				HillsPosition = {x = 32537, y = 31835, z = 4}              ----> Destination from Hills Carpet <---- 
			else
				HillsPosition = {x = 32533, y = 31837, z = 4}              ----> Destination from Hills Carpet <---- 
			end
			doTeleportThing(cid,HillsPosition)
			setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
			-- else
				-- if doPlayerRemoveMoney(cid, 40) == TRUE then
				-- local randomHills = math.random(1, 4)
			-- if randomHills == 1 then
				-- HillsPosition = {x = 32535, y = 31836, z = 4}
			-- elseif randomHills == 2 then
				-- HillsPosition = {x = 32536, y = 31838, z = 4}              ----> Destination from Hills Carpet <---- 
			-- elseif randomHills == 3 then
				-- HillsPosition = {x = 32537, y = 31837, z = 4}              ----> Destination from Hills Carpet <---- 
			-- elseif randomHills == 4 then
				-- HillsPosition = {x = 32537, y = 31835, z = 4}              ----> Destination from Hills Carpet <---- 
			-- else
				-- HillsPosition = {x = 32533, y = 31837, z = 4}              ----> Destination from Hills Carpet <---- 
			-- end
			-- doTeleportThing(cid,HillsPosition)
				-- setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
				-- else 
				 -- selfSay('Sorry, you don\'t have enough money.') 
				-- end
			-- end	
	elseif (msgcontains(msg, 'bring') and msgcontains(msg, 'me') and msgcontains(msg, 'to') and msgcontains(msg, 'hills') and (not npcHandler:isFocused(cid))) then
		-- if isPremium(cid) == TRUE then
			local randomHills = math.random(1, 4)
			if randomHills == 1 then
				HillsPosition = {x = 32535, y = 31836, z = 4}
			elseif randomHills == 2 then
				HillsPosition = {x = 32536, y = 31838, z = 4}              ----> Destination from Hills Carpet <---- 
			elseif randomHills == 3 then
				HillsPosition = {x = 32537, y = 31837, z = 4}              ----> Destination from Hills Carpet <---- 
			elseif randomHills == 4 then
				HillsPosition = {x = 32537, y = 31835, z = 4}              ----> Destination from Hills Carpet <---- 
			else
				HillsPosition = {x = 32533, y = 31837, z = 4}              ----> Destination from Hills Carpet <---- 
			end
			doTeleportThing(cid,HillsPosition)
			setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
			-- else
				-- if doPlayerRemoveMoney(cid, 40) == TRUE then
				-- local randomHills = math.random(1, 4)
			-- if randomHills == 1 then
				-- HillsPosition = {x = 32535, y = 31836, z = 4}
			-- elseif randomHills == 2 then
				-- HillsPosition = {x = 32536, y = 31838, z = 4}              ----> Destination from Hills Carpet <---- 
			-- elseif randomHills == 3 then
				-- HillsPosition = {x = 32537, y = 31837, z = 4}              ----> Destination from Hills Carpet <---- 
			-- elseif randomHills == 4 then
				-- HillsPosition = {x = 32537, y = 31835, z = 4}              ----> Destination from Hills Carpet <---- 
			-- else
				-- HillsPosition = {x = 32533, y = 31837, z = 4}              ----> Destination from Hills Carpet <---- 
			-- end
			-- doTeleportThing(cid,HillsPosition)
				-- setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
				-- else 
				 -- selfSay('Sorry, you don\'t have enough money.') 
				-- end
			-- end	
	elseif (msgcontains(msg, 'bring') and msgcontains(msg, 'me') and msgcontains(msg, 'to') and msgcontains(msg, 'hill') and (not npcHandler:isFocused(cid))) then
		-- if isPremium(cid) == TRUE then
			local randomHills = math.random(1, 4)
			if randomHills == 1 then
				HillsPosition = {x = 32535, y = 31836, z = 4}
			elseif randomHills == 2 then
				HillsPosition = {x = 32536, y = 31838, z = 4}              ----> Destination from Hills Carpet <---- 
			elseif randomHills == 3 then
				HillsPosition = {x = 32537, y = 31837, z = 4}              ----> Destination from Hills Carpet <---- 
			elseif randomHills == 4 then
				HillsPosition = {x = 32537, y = 31835, z = 4}              ----> Destination from Hills Carpet <---- 
			else
				HillsPosition = {x = 32533, y = 31837, z = 4}              ----> Destination from Hills Carpet <---- 
			end
			doTeleportThing(cid,HillsPosition)
			setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
			-- else
				-- if doPlayerRemoveMoney(cid, 40) == TRUE then
				-- local randomHills = math.random(1, 4)
			-- if randomHills == 1 then
				-- HillsPosition = {x = 32535, y = 31836, z = 4}
			-- elseif randomHills == 2 then
				-- HillsPosition = {x = 32536, y = 31838, z = 4}              ----> Destination from Hills Carpet <---- 
			-- elseif randomHills == 3 then
				-- HillsPosition = {x = 32537, y = 31837, z = 4}              ----> Destination from Hills Carpet <---- 
			-- elseif randomHills == 4 then
				-- HillsPosition = {x = 32537, y = 31835, z = 4}              ----> Destination from Hills Carpet <---- 
			-- else
				-- HillsPosition = {x = 32533, y = 31837, z = 4}              ----> Destination from Hills Carpet <---- 
			-- end
			-- doTeleportThing(cid,HillsPosition)
				-- setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
				-- else 
				 -- selfSay('Sorry, you don\'t have enough money.') 
				-- end
			-- end		
	elseif (msgcontains(msg, 'bring') and msgcontains(msg, 'me') and msgcontains(msg, 'to') and msgcontains(msg, 'edron') and (not npcHandler:isFocused(cid))) then
		-- if isPremium(cid) == TRUE then
			local randomEdron = math.random(1, 4)
			if randomEdron == 1 then
				EdronPosition = {x = 33194, y = 31785, z = 3}
			elseif randomEdron == 2 then
				EdronPosition = {x = 33192, y = 31784, z = 3}              ----> Destination from Edron Carpet <---- 
			elseif randomEdron == 3 then
				EdronPosition = {x = 33194, y = 31783, z = 3}              ----> Destination from Edron Carpet <---- 
			elseif randomEdron == 4 then
				EdronPosition = {x = 33191, y = 31782, z = 3}              ----> Destination from Edron Carpet <---- 
			else
				EdronPosition = {x = 33190, y = 31783, z = 3}              ----> Destination from Edron Carpet <---- 
			end
			doTeleportThing(cid,EdronPosition)
			setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
			-- else
				-- if doPlayerRemoveMoney(cid, 60) == TRUE then
				-- local randomEdron = math.random(1, 4)
			-- if randomEdron == 1 then
				-- EdronPosition = {x = 33194, y = 31785, z = 3}
			-- elseif randomEdron == 2 then
				-- EdronPosition = {x = 33192, y = 31784, z = 3}              ----> Destination from Edron Carpet <---- 
			-- elseif randomEdron == 3 then
				-- EdronPosition = {x = 33194, y = 31783, z = 3}              ----> Destination from Edron Carpet <---- 
			-- elseif randomEdron == 4 then
				-- EdronPosition = {x = 33191, y = 31782, z = 3}              ----> Destination from Edron Carpet <---- 
			-- else
				-- EdronPosition = {x = 33190, y = 31783, z = 3}              ----> Destination from Edron Carpet <---- 
			-- end
			-- doTeleportThing(cid,EdronPosition)
				-- setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
				-- else 
				 -- selfSay('Sorry, you don\'t have enough money.') 
				-- end
			-- end
	end
	return true
end	            
        
        -- Don't forget npcHandler = npcHandler in the parameters. It is required for all StdModule functions!
        local travelNode = keywordHandler:addKeyword({'darashia'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'Do you want to fly to darashia'})
        	travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = false, level = 0, cost = 0, destination = {x=33270, y=32441, z=6} })
        	travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = 'Then stay here.'})

        local travelNode = keywordHandler:addKeyword({'edron'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'Do you want to fly to edron?'})
        	travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = false, level = 0, cost = 0, destination = {x = 33193, y = 31783, z = 3} })
        	travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = 'Then stay here.'})
        
        local travelNode = keywordHandler:addKeyword({'femor hills'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'Do you want to fly to femor hills?'})
        	travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = false, level = 0, cost = 0, destination = {x = 32535, y = 31837, z = 4} })
        	travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = 'Then stay here.'})

       local travelNode = keywordHandler:addKeyword({'hills'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'Do you want to fly to fermo hills?'})
        	travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = false, level = 0, cost = 0, destination = {x = 32535, y = 31837, z = 4} })
        	travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = 'Then stay here.'})

        local travelNode = keywordHandler:addKeyword({'hill'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'Do you want to fly to fermo hills?'})
        	travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = false, level = 0, cost = 0, destination = {x = 32535, y = 31837, z = 4} })
        	travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = 'Then stay here.'})
			
        keywordHandler:addKeyword({'fly'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'I can take you to Fermor Hills, Darashia and Edron.'})
        keywordHandler:addKeyword({'travel'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'I only can offer you my services to Fermor Hills, Darashia and Edron.'})
        -- Makes sure the npc reacts when you say hi, bye etc.
		npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback) 
        npcHandler:addModule(FocusModule:new())