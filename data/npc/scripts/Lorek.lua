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
	 
	 
	   if (msgcontains(msg, 'bring') and msgcontains(msg, 'me') and msgcontains(msg, 'to') and msgcontains(msg, 'east') and (not npcHandler:isFocused(cid))) then
			-- if isPremium(cid) == TRUE then
			doTeleportThing(cid,{x=32679, y=32776, z=7})
			setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
			-- else
				-- if doPlayerRemoveMoney(cid, 7) == TRUE then
				  -- doTeleportThing(cid,{x=32679, y=32776, z=7})
				  -- setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
				-- else 
				 -- selfSay('Sorry, you don\'t have enough money.') 
				-- end
			-- end	
		elseif (msgcontains(msg, 'bring') and msgcontains(msg, 'me') and msgcontains(msg, 'to') and msgcontains(msg, 'west') and (not npcHandler:isFocused(cid))) then
			-- if isPremium(cid) == TRUE then
			doTeleportThing(cid,{x=32558, y=32780, z=7})
			setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
			-- else
				-- if doPlayerRemoveMoney(cid, 70) == TRUE then
				  -- doTeleportThing(cid,{x=32558, y=32780, z=7})
				  -- setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
				-- else 
				 -- selfSay('Sorry, you don\'t have enough money.') 
				-- end
			-- end
			
		elseif (msgcontains(msg, 'bring') and msgcontains(msg, 'me') and msgcontains(msg, 'to') and msgcontains(msg, 'centre') and (not npcHandler:isFocused(cid))) then
			-- if isPremium(cid) == TRUE then
			doTeleportThing(cid,{x=32628, y=32771, z=7})
			setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
				-- if doPlayerRemoveMoney(cid, 70) == TRUE then
				  -- doTeleportThing(cid,{x=32628, y=32771, z=7})
				  -- setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
				-- else 
				 -- selfSay('Sorry, you don\'t have enough money.') 
				-- end
			-- end
		elseif (msgcontains(msg, 'bring') and msgcontains(msg, 'me') and msgcontains(msg, 'to') and msgcontains(msg, 'center') and (not npcHandler:isFocused(cid))) then
			-- if isPremium(cid) == TRUE then
			doTeleportThing(cid,{x=32628, y=32771, z=7})
			setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
			
			return true
		end	 
end		
        
        -- Don't forget npcHandler = npcHandler in the parameters. It is required for all StdModule functions!
        local travelNode = keywordHandler:addKeyword({'east'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'Do you want to travel to east?'})
        	travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = false, level = 8, cost = 0, destination = {x=32679, y=32776, z=7} })
        	travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = 'Then stay here.'})

        local travelNode = keywordHandler:addKeyword({'west'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'Do you want to travel to west?'})
        	travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = false, level = 8, cost = 0, destination = {x=32558, y=32780, z=7} })
        	travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = 'Then stay here.'})
			
		local travelNode = keywordHandler:addKeyword({'centre'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'Do you want to travel to centre?'})
        	travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = false, level = 8, cost = 0, destination = {x=32628, y=32771, z=7} })
        	travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = 'Then stay here.'})	
		
		local travelNode = keywordHandler:addKeyword({'center'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'Do you want to travel to center?'})
        	travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = false, level = 8, cost = 0, destination = {x=32628, y=32771, z=7} })
        	travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = 'Then stay here.'})	
			
		local travelNode = keywordHandler:addKeyword({'chor'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'Do you want to travel to chor?'})
        	travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = false, level = 8, cost = 0, destination = {x=32973, y=32798, z=7} })
        	travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = 'Then stay here.'})
			
		local travelNode = keywordHandler:addKeyword({'banuta'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'Do you want to travel to banuta?'})
        	travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = false, level = 8, cost = 0, destination = {x=32824, y=32632, z=7} })
        	travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = 'Then stay here.'})
		
		local travelNode = keywordHandler:addKeyword({'mountain'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'Do you want to travel to mountain?'})
        	travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = false, level = 8, cost = 0, destination = {x=32985, y=32730, z=7} })
        	travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = 'Then stay here.'})
        
			
        keywordHandler:addKeyword({'passage'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'I can take you to east, west, center, banuta, mountain.'})
        keywordHandler:addKeyword({'travel'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'I only can offer you my services to east, west, center, banuta, mountain.'})
        -- Makes sure the npc reacts when you say hi, bye etc.
		npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback) 
        npcHandler:addModule(FocusModule:new())