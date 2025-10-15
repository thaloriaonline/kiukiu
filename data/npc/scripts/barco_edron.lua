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
	elseif (msgcontains(msg, 'bring') and msgcontains(msg, 'me') and msgcontains(msg, 'to') and msgcontains(msg, 'ab\'dendriel') and (not npcHandler:isFocused(cid))) then
		-- if isPremium(cid) == TRUE then
			local randomAb = math.random(1, 4)
			if randomAb == 1 then
				AbPosition = {x = 32734, y = 31665, z = 7}
			elseif randomAb == 2 then
				AbPosition = {x = 32733, y = 31667, z = 7}              ----> Destination from Ab Boat <---- 
			elseif randomAb == 3 then
				AbPosition = {x = 32734, y = 31669, z = 7}              ----> Destination from Ab Boat <---- 
			elseif randomAb == 4 then
				AbPosition = {x = 32732, y = 31669, z = 7}              ----> Destination from Ab Boat <---- 
			else
				AbPosition = {x = 32731, y = 31667, z = 7}              ----> Destination from Ab Boat <---- 
			end
			doTeleportThing(cid,AbPosition)
		setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
		-- else
			-- if doPlayerRemoveMoney(cid, 90) == TRUE then
			-- local randomAb = math.random(1, 4)
			-- if randomAb == 1 then
				-- AbPosition = {x = 32734, y = 31665, z = 7}
			-- elseif randomAb == 2 then
				-- AbPosition = {x = 32733, y = 31667, z = 7}              ----> Destination from Ab Boat <---- 
			-- elseif randomAb == 3 then
				-- AbPosition = {x = 32734, y = 31669, z = 7}              ----> Destination from Ab Boat <---- 
			-- elseif randomAb == 4 then
				-- AbPosition = {x = 32732, y = 31669, z = 7}              ----> Destination from Ab Boat <---- 
			-- else
				-- AbPosition = {x = 32731, y = 31667, z = 7}              ----> Destination from Ab Boat <---- 
			-- end
			-- doTeleportThing(cid,AbPosition)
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
	elseif (msgcontains(msg, 'bring') and msgcontains(msg, 'me') and msgcontains(msg, 'to') and msgcontains(msg, 'liberty') and msgcontains(msg, 'bay') and (not npcHandler:isFocused(cid))) then
		-- if isPremium(cid) == TRUE then
		local randomLiberty = math.random(1, 4)
			if randomLiberty == 1 then
				LibertyPosition = {x = 31905, y = 32823, z = 6}
			elseif randomLiberty == 2 then
				LibertyPosition = {x = 31907, y = 32825, z = 6}              ----> Destination from liberty Boat <---- 
			elseif randomLiberty == 3 then
				LibertyPosition = {x = 31905, y = 32825, z = 6}              ----> Destination from liberty Boat <---- 
			elseif randomLiberty == 4 then
				LibertyPosition = {x = 31903, y = 32826, z = 6}              ----> Destination from liberty Boat <---- 
			else
				LibertyPosition = {x = 31903, y = 32824, z = 6}              ----> Destination from liberty Boat <---- 
			end
		doTeleportThing(cid,LibertyPosition)
		setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
		-- else
			-- if doPlayerRemoveMoney(cid, 90) == TRUE then
			-- local randomSvar = math.random(1, 4)
			-- local randomLiberty = math.random(1, 4)
			-- if randomLiberty == 1 then
				-- LibertyPosition = {x = 31905, y = 32823, z = 6}
			-- elseif randomLiberty == 2 then
				-- LibertyPosition = {x = 31907, y = 32825, z = 6}              ----> Destination from liberty Boat <---- 
			-- elseif randomLiberty == 3 then
				-- LibertyPosition = {x = 31905, y = 32825, z = 6}              ----> Destination from liberty Boat <---- 
			-- elseif randomLiberty == 4 then
				-- LibertyPosition = {x = 31903, y = 32826, z = 6}              ----> Destination from liberty Boat <---- 
			-- else
				-- LibertyPosition = {x = 31903, y = 32824, z = 6}              ----> Destination from liberty Boat <---- 
			-- end
			-- doTeleportThing(cid,LibertyPosition)
			-- setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
			
			-- else 
			 -- selfSay('Sorry, you don\'t have enough money.') 
			-- end
		-- end
	elseif (msgcontains(msg, 'bring') and msgcontains(msg, 'me') and msgcontains(msg, 'to') and msgcontains(msg, 'venore') and (not npcHandler:isFocused(cid))) then
		-- if isPremium(cid) == TRUE then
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
		-- else
			-- if doPlayerRemoveMoney(cid, 90) == TRUE then
			-- local randomVenore = math.random(1, 4)
			-- if randomVenore == 1 then
				-- VenorePosition = {x = 32955, y = 32022, z = 7}
			-- elseif randomVenore == 2 then
				-- VenorePosition = {x = 32960, y = 32022, z = 7}              ----> Destination from Venore Boat <---- 
			-- elseif randomVenore == 3 then
				-- VenorePosition = {x = 32958, y = 32023, z = 7}              ----> Destination from Venore Boat <---- 
			-- elseif randomVenore == 4 then
				-- VenorePosition = {x = 32956, y = 32024, z = 7}              ----> Destination from Venore Boat <---- 
			-- else
				-- VenorePosition = {x = 32957, y = 32020, z = 7}              ----> Destination from Venore Boat <---- 
			-- end
			-- doTeleportThing(cid,VenorePosition)
			-- setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
			
			-- else 
			 -- selfSay('Sorry, you don\'t have enough money.') 
			-- end
		-- end	
	elseif (msgcontains(msg, 'bring') and msgcontains(msg, 'me') and msgcontains(msg, 'to') and msgcontains(msg, 'ankrahmun') and (not npcHandler:isFocused(cid))) then
		-- if isPremium(cid) == TRUE then
			local randomAnk = math.random(1, 4)
			if randomAnk == 1 then
				AnkPosition = {x = 33092, y = 32884, z = 7}
			elseif randomAnk == 2 then
				AnkPosition = {x = 33090, y = 32886, z = 7}              ----> Destination from Ank Boat <---- 
			elseif randomAnk == 3 then
				AnkPosition = {x = 33092, y = 32886, z = 7}              ----> Destination from Ank Boat <---- 
			elseif randomAnk == 4 then
				AnkPosition = {x = 33090, y = 32884, z = 7}              ----> Destination from Ank Boat <---- 
			else
				AnkPosition = {x = 33092, y = 32887, z = 7}              ----> Destination from Ank Boat <---- 
			end
			doTeleportThing(cid,AnkPosition)
		setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
		-- else
			-- if doPlayerRemoveMoney(cid, 150) == TRUE then
			-- local randomAnk = math.random(1, 4)
			-- if randomAnk == 1 then
				-- AnkPosition = {x = 33092, y = 32884, z = 7}
			-- elseif randomAnk == 2 then
				-- AnkPosition = {x = 33090, y = 32886, z = 7}              ----> Destination from Ank Boat <---- 
			-- elseif randomAnk == 3 then
				-- AnkPosition = {x = 33092, y = 32886, z = 7}              ----> Destination from Ank Boat <---- 
			-- elseif randomAnk == 4 then
				-- AnkPosition = {x = 33090, y = 32884, z = 7}              ----> Destination from Ank Boat <---- 
			-- else
				-- AnkPosition = {x = 33092, y = 32887, z = 7}              ----> Destination from Ank Boat <---- 
			-- end
			-- doTeleportThing(cid,AnkPosition)
			-- setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
			
			-- else 
			 -- selfSay('Sorry, you don\'t have enough money.') 
			-- end
		-- end
	elseif (msgcontains(msg, 'bring') and msgcontains(msg, 'me') and msgcontains(msg, 'to') and msgcontains(msg, 'cormaya') and (not npcHandler:isFocused(cid))) then
		-- if isPremium(cid) == TRUE then
			local randomCor = math.random(1, 4)
			if randomCor == 1 then
				CorPosition = {x = 33288, y = 31956, z = 7}
			elseif randomCor == 2 then
				CorPosition = {x = 33288, y = 31958, z = 7}              ----> Destination from Cormaya Boat <---- 
			elseif randomCor == 3 then
				CorPosition = {x = 33292, y = 31955, z = 7}              ----> Destination from Cormaya Boat <---- 
			elseif randomCor == 4 then
				CorPosition = {x = 33293, y = 31957, z = 7}              ----> Destination from Cormaya Boat <---- 
			else
				CorPosition = {x = 33288, y = 31955, z = 7}              ----> Destination from Cormaya Boat <---- 
			end
			doTeleportThing(cid,CorPosition)
			setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
		-- else
			-- if doPlayerRemoveMoney(cid, 20) == TRUE then
			-- local randomCor = math.random(1, 4)
			-- if randomCor == 1 then
				-- CorPosition = {x = 33288, y = 31956, z = 7}
			-- elseif randomCor == 2 then
				-- CorPosition = {x = 33288, y = 31958, z = 7}              ----> Destination from Cormaya Boat <---- 
			-- elseif randomCor == 3 then
				-- CorPosition = {x = 33292, y = 31955, z = 7}              ----> Destination from Cormaya Boat <---- 
			-- elseif randomCor == 4 then
				-- CorPosition = {x = 33293, y = 31957, z = 7}              ----> Destination from Cormaya Boat <---- 
			-- else
				-- CorPosition = {x = 33288, y = 31955, z = 7}              ----> Destination from Cormaya Boat <---- 
			-- end
			-- doTeleportThing(cid,CorPosition)
			-- setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
			-- npcHandler:addFocus(cid)
			-- else 
			 -- selfSay('Sorry, you don\'t have enough money.') 
			-- end
		-- end		
	elseif (msgcontains(msg, 'bring') and msgcontains(msg, 'me') and msgcontains(msg, 'to') and msgcontains(msg, 'port') and msgcontains(msg, 'hope') and (not npcHandler:isFocused(cid))) then
		-- if isPremium(cid) == TRUE then
			local randomPh = math.random(1, 4)
			if randomPh == 1 then
				PhPosition = {x = 32528, y = 32782, z = 7}
			elseif randomPh == 2 then
				PhPosition = {x = 32532, y = 32782, z = 7}              ----> Destination from ph Boat <---- 
			elseif randomPh == 3 then
				PhPosition = {x = 32531, y = 32783, z = 7}              ----> Destination from ph Boat <---- 
			elseif randomPh == 4 then
				PhPosition = {x = 32533, y = 32784, z = 7}              ----> Destination from ph Boat <---- 
			else
				PhPosition = {x = 32532, y = 32782, z = 7}              ----> Destination from ph Boat <---- 
			end
			doTeleportThing(cid,PhPosition)
			setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
		-- else
			-- if doPlayerRemoveMoney(cid, 180) == TRUE then
			-- local randomPh = math.random(1, 4)
			-- if randomPh == 1 then
				-- PhPosition = {x = 32528, y = 32782, z = 7}
			-- elseif randomPh == 2 then
				-- PhPosition = {x = 32532, y = 32782, z = 7}              ----> Destination from ph Boat <---- 
			-- elseif randomPh == 3 then
				-- PhPosition = {x = 32531, y = 32783, z = 7}              ----> Destination from ph Boat <---- 
			-- elseif randomPh == 4 then
				-- PhPosition = {x = 32533, y = 32784, z = 7}              ----> Destination from ph Boat <---- 
			-- else
				-- PhPosition = {x = 32532, y = 32782, z = 7}              ----> Destination from ph Boat <---- 
			-- end
			-- doTeleportThing(cid,PhPosition)
			-- setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
			
			-- else 
			 -- selfSay('Sorry, you don\'t have enough money.') 
			-- end
       -- end	
	end
	return true
end	       
        
        -- Don't forget npcHandler = npcHandler in the parameters. It is required for all StdModule functions!
	local travelNode = keywordHandler:addKeyword({'thais'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'Do you seek a passage to Thais?'})
        	travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = false, level = 0, cost = 0, destination = {x=32313, y=32212, z=7} })
        	travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = 'We would like to serve you some time.'})

    local travelNode = keywordHandler:addKeyword({'carlin'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'Do you want to sail to Carlin?'})
        	travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = false, level = 0, cost = 0, destination = {x=32387, y=31820, z=7} })
        	travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = 'We would like to serve you some time.'})
        
	local travelNode = keywordHandler:addKeyword({'ab\'dendriel'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'Do you want to sail to Ab\'dendriel?'})
        	travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = false, level = 0, cost = 0, destination = {x=32734, y=31668, z=7} })
        	travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = 'We would like to serve you some time.'})
        			
	local travelNode = keywordHandler:addKeyword({'venore'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'Do you want to sail to Venore?'})
        	travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = false, level = 0, cost = 0, destination = {x=32954, y=32022, z=7} })
        	travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = 'We would like to serve you some time.'})
       
	local travelNode = keywordHandler:addKeyword({'ankrahmun'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'Do you seek a passage to Ankrahmun?'})
        	travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = false, level = 0, cost = 0, destination = {x=33092, y=32883, z=7} })
        	travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = 'We would like to serve you some time.'})
	
	local travelNode = keywordHandler:addKeyword({'cormaya'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'Do you seek a passage to Cormaya?'})
        	travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = false, level = 0, cost = 0, destination = {x=33288, y=31956, z=7} })
        	travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = 'We would like to serve you some time.'})
			
	local travelNode = keywordHandler:addKeyword({'port hope'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'Do you seek a passage to port hope?'})
        	travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = false, level = 0, cost = 0, destination = {x=32532, y=32784, z=7} })
        	travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = 'We would like to serve you some time.'})
	
	local travelNode = keywordHandler:addKeyword({'liberty bay'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'Do you seek a passage to liberty bay?'})
        	travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = false, level = 0, cost = 0, destination = {x = 31905, y = 32825, z = 6} })
        	travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = 'We would like to serve you some time.'})

        keywordHandler:addKeyword({'sail'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'Where do you want to go? To Thais, Carlin, Ab\'Dendriel, Venore, Liberty Bay, Ankrahmun or the isle Cormaya?'})
        keywordHandler:addKeyword({'job'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'I\'m the captain of this sailing ship.'})
		keywordHandler:addKeyword({'captain'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'I\'m the captain of this sailing ship.'})
       
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
        npcHandler:addModule(FocusModule:new())
