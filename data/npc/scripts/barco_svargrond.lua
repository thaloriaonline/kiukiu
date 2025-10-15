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
	
	if (msgcontains(msg, 'bring') and msgcontains(msg, 'me') and msgcontains(msg, 'to') and msgcontains(msg, 'carlin') and (not npcHandler:isFocused(cid))) then
		-- if isPremium(cid) == TRUE then
		local randomCarlin = math.random(1, 4)
			if randomCarlin == 1 then
				CarlinPosition = {x = 32385, y = 31820, z = 7}
			elseif randomCarlin == 2 then
				CarlinPosition = {x = 32389, y = 31822, z = 7}              ----> Destination from Carlin Boat <---- 
			elseif randomCarlin == 3 then
				CarlinPosition = {x = 32387, y = 31820, z = 7}              ----> Destination from Carlin Boat <---- 
			elseif randomCarlin == 4 then
				CarlinPosition = {x = 32388, y = 31822, z = 7}              ----> Destination from Carlin Boat <---- 
			else
				CarlinPosition = {x = 32389, y = 31820, z = 7}              ----> Destination from Carlin Boat <---- 
			end
			doTeleportThing(cid,CarlinPosition)
		setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
		-- else
			-- if doPlayerRemoveMoney(cid, 80) == TRUE then
			-- local randomCarlin = math.random(1, 4)
			-- if randomCarlin == 1 then
				-- CarlinPosition = {x = 32385, y = 31820, z = 7}
			-- elseif randomCarlin == 2 then
				-- CarlinPosition = {x = 32389, y = 31822, z = 7}              ----> Destination from Carlin Boat <---- 
			-- elseif randomCarlin == 3 then
				-- CarlinPosition = {x = 32387, y = 31820, z = 7}              ----> Destination from Carlin Boat <---- 
			-- elseif randomCarlin == 4 then
				-- CarlinPosition = {x = 32388, y = 31822, z = 7}              ----> Destination from Carlin Boat <---- 
			-- else
				-- CarlinPosition = {x = 32389, y = 31820, z = 7}              ----> Destination from Carlin Boat <---- 
			-- end
			-- doTeleportThing(cid,CarlinPosition)
			-- setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
			
			-- else 
			 -- selfSay('Sorry, you don\'t have enough money.') 
			-- end
		-- end	
	elseif (msgcontains(msg, 'bring') and msgcontains(msg, 'me') and msgcontains(msg, 'to') and msgcontains(msg, 'thais') and (not npcHandler:isFocused(cid))) then
		-- if isPremium(cid) == TRUE then
		local randomThais = math.random(1, 4)
			if randomThais == 1 then
				ThaisPosition = {x = 32312, y = 32211, z = 7}
			elseif randomThais == 2 then
				ThaisPosition = {x = 32312, y = 32214, z = 7}              ----> Destination from Thais Boat <---- 
			elseif randomThais == 3 then
				ThaisPosition = {x = 32314, y = 32212, z = 7}              ----> Destination from Thais Boat <---- 
			elseif randomThais == 4 then
				ThaisPosition = {x = 32313, y = 32215, z = 7}              ----> Destination from Thais Boat <---- 
			else
				ThaisPosition = {x = 32313, y = 32213, z = 7}              ----> Destination from Thais Boat <---- 
			end
			doTeleportThing(cid,ThaisPosition)
		setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
		-- else
			-- if doPlayerRemoveMoney(cid, 130) == TRUE then
			-- local randomThais = math.random(1, 4)
			-- if randomThais == 1 then
				-- ThaisPosition = {x = 32312, y = 32211, z = 7}
			-- elseif randomThais == 2 then
				-- ThaisPosition = {x = 32312, y = 32214, z = 7}              ----> Destination from Thais Boat <---- 
			-- elseif randomThais == 3 then
				-- ThaisPosition = {x = 32314, y = 32212, z = 7}              ----> Destination from Thais Boat <---- 
			-- elseif randomThais == 4 then
				-- ThaisPosition = {x = 32313, y = 32215, z = 7}              ----> Destination from Thais Boat <---- 
			-- else
				-- ThaisPosition = {x = 32313, y = 32213, z = 7}              ----> Destination from Thais Boat <---- 
			-- end
			-- doTeleportThing(cid,ThaisPosition)
			-- setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
			
			-- else 
			 -- selfSay('Sorry, you don\'t have enough money.') 
			-- end
		-- end
	elseif (msgcontains(msg, 'bring') and msgcontains(msg, 'me') and msgcontains(msg, 'to') and msgcontains(msg, 'venore') and (not npcHandler:isFocused(cid))) then
		if isPremium(cid) == TRUE then
		local randomVenore = math.random(1, 4)
			if randomVenore == 1 then
				VenorePosition = {x = 32955, y = 32022, z = 7}
			elseif randomVenore == 2 then
				VenorePosition = {x = 32960, y = 32022, z = 7}              ----> Destination from Venore Boat <---- 
			elseif randomVenore == 3 then
				VenorePosition = {x = 32958, y = 32023, z = 7}              ----> Destination from Venore Boat <---- 
			elseif randomVenore == 4 then
				VenorePosition = {x = 32956, y = 32024, z = 7}              ----> Destination from Venore Boat <---- 
			else
				VenorePosition = {x = 32957, y = 32020, z = 7}              ----> Destination from Venore Boat <---- 
			end
			doTeleportThing(cid,VenorePosition)
		setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
		else
			if doPlayerRemoveMoney(cid, 90) == TRUE then
			local randomVenore = math.random(1, 4)
			if randomVenore == 1 then
				VenorePosition = {x = 32955, y = 32022, z = 7}
			elseif randomVenore == 2 then
				VenorePosition = {x = 32960, y = 32022, z = 7}              ----> Destination from Venore Boat <---- 
			elseif randomVenore == 3 then
				VenorePosition = {x = 32958, y = 32023, z = 7}              ----> Destination from Venore Boat <---- 
			elseif randomVenore == 4 then
				VenorePosition = {x = 32956, y = 32024, z = 7}              ----> Destination from Venore Boat <---- 
			else
				VenorePosition = {x = 32957, y = 32020, z = 7}              ----> Destination from Venore Boat <---- 
			end
			doTeleportThing(cid,VenorePosition)
			setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
			
			else 
			 selfSay('Sorry, you don\'t have enough money.') 
			end
		end	
	end
	return true
end	       
        
        -- Don't forget npcHandler = npcHandler in the parameters. It is required for all StdModule functions!
	local travelNode = keywordHandler:addKeyword({'thais'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'Do you seek a passage to Thais for 160 gold coins?'})
        	travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = false, level = 0, cost = 160, destination = {x=32313, y=32212, z=7} })
        	travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = 'We would like to serve you some time.'})

    local travelNode = keywordHandler:addKeyword({'carlin'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'Do you want to sail to Carlin for 110 gold coins?'})
        	travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = false, level = 0, cost = 0, destination = {x=32387, y=31820, z=7} })
        	travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = 'We would like to serve you some time.'})
        
	local travelNode = keywordHandler:addKeyword({'venore'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'Do you want to sail to Venore for 40 gold coins?'})
        	travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = false, level = 0, cost = 40, destination = {x=32954, y=32022, z=7} })
        	travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = 'We would like to serve you some time.'})
       
        keywordHandler:addKeyword({'sail'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'Where do you want to go? To Thais, Carlin, Ab\'Dendriel, Venore, Ankrahmun or the isle Cormaya?'})
        keywordHandler:addKeyword({'job'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'I\'m the captain of this sailing ship.'})
		keywordHandler:addKeyword({'captain'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'I\'m the captain of this sailing ship.'})
       
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
        npcHandler:addModule(FocusModule:new())
