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
	 
	if (msgcontains(msg, 'bring') and msgcontains(msg, 'me') and msgcontains(msg, 'to') and msgcontains(msg, 'edron') and (not npcHandler:isFocused(cid))) then
		if isPremium(cid) == TRUE then
			doTeleportThing(cid,{x=33178, y=31766, z=7})
			setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
		else
			if doPlayerRemoveMoney(cid, 10) == TRUE then
			doTeleportThing(cid,{x=33178, y=31766, z=7})
			setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
		--	npcHandler:addFocus(cid)
			else 
			 selfSay('Sorry, you don\'t have enough money.') 
			end
		end
	elseif (msgcontains(msg, 'bring') and msgcontains(msg, 'me') and msgcontains(msg, 'to') and msgcontains(msg, 'eremo') and (not npcHandler:isFocused(cid))) then
		if isPremium(cid) == TRUE then
			doTeleportThing(cid,{x = 33316, y = 31883, z = 7})
			setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
		else
			if doPlayerRemoveMoney(cid, 10) == TRUE then
			doTeleportThing(cid,{x = 33316, y = 31883, z = 7})
			setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
		--	npcHandler:addFocus(cid)
			else 
			 selfSay('Sorry, you don\'t have enough money.') 
			end
		end
	end
	return true
end	       
        
        -- Don't forget npcHandler = npcHandler in the parameters. It is required for all StdModule functions!
	local travelNode = keywordHandler:addKeyword({'edron'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'Do you want to get to Edron for 10 Golds?'})
        	travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = false, level = 0, cost = 10, destination = {x=33178, y=31766, z=7} })
        	travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = 'Then stay here.'})

        local travelNode = keywordHandler:addKeyword({'eremo'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'Do you want me to take you to Eremo\'s Isle for 10 Golds?'})
        	travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = false, level = 0, cost = 10, destination = {x = 33316, y = 31883, z = 7} })
        	travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = 'Then stay here.'})
        
        keywordHandler:addKeyword({'sail'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'I can take you to Edron and to Eremo.'})
        keywordHandler:addKeyword({'job'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'I\'m the captain of this sailing ship.'})
		keywordHandler:addKeyword({'captain'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'I\'m the captain of this sailing ship.'})
       
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
        npcHandler:addModule(FocusModule:new())