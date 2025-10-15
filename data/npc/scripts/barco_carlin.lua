--------------------By Jpkulik!---------------------------- 
local keywordHandler = KeywordHandler:new() 
local npcHandler = NpcHandler:new(keywordHandler) 
NpcSystem.parseParameters(npcHandler) 



-- OTServ event handling functions start 
function onCreatureAppear(cid)                npcHandler:onCreatureAppear(cid) end 
function onCreatureDisappear(cid)             npcHandler:onCreatureDisappear(cid) end 
function onCreatureSay(cid, type, msg)     npcHandler:onCreatureSay(cid, type, msg) end 
-- Set the greeting message. 
npcHandler:setMessage(MESSAGE_GREET, HelloText) 
function onThink()                         npcHandler:onThink() end 
-- OTServ event handling functions end 
local function creatureSayCallback(cid, type, msg)
	
	local talkUser = NPCHANDLER_CONVBEHAVIOR == CONVERSATION_DEFAULT and 0 or cid
	local storageExhaust = 99922
	
	 if (msgcontains(msg, 'bring me to') and getPlayerStorageValue(cid, storageExhaust) > os.time()) then
		 doPlayerSendCancel(cid, 'You are exausted.')
		 doSendMagicEffect(getThingPos(cid), 2)
         return false
     end  
	
	
	if (msgcontains(msg, 'bring') and msgcontains(msg, 'me') and msgcontains(msg, 'to') and msgcontains(msg, 'thais') and (not npcHandler:isFocused(cid))) then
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
	elseif (msgcontains(msg, 'bring') and msgcontains(msg, 'me') and msgcontains(msg, 'to') and msgcontains(msg, 'svargrond') and (not npcHandler:isFocused(cid))) then
		-- if isPremium(cid) == TRUE then
		local randomSvar = math.random(1, 4)
			if randomSvar == 1 then
				SvarPosition = {x = 32959, y = 31035, z = 6}
			elseif randomSvar == 2 then
				SvarPosition = {x = 32958, y = 31037, z = 6}              ----> Destination from Svar Boat <---- 
			elseif randomSvar == 3 then
				SvarPosition = {x = 32960, y = 31036, z = 6}              ----> Destination from Svar Boat <---- 
			elseif randomSvar == 4 then
				SvarPosition = {x = 32960, y = 31034, z = 6}              ----> Destination from Svar Boat <---- 
			else
				SvarPosition = {x = 32959, y = 31037, z = 6}              ----> Destination from Svar Boat <---- 
			end
		doTeleportThing(cid,SvarPosition)
		setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
		-- else
			-- if doPlayerRemoveMoney(cid, 90) == TRUE then
			-- local randomSvar = math.random(1, 4)
			-- if randomSvar == 1 then
				-- SvarPosition = {x = 32959, y = 31035, z = 6}
			-- elseif randomSvar == 2 then
				-- SvarPosition = {x = 32958, y = 31037, z = 6}              ----> Destination from Svar Boat <---- 
			-- elseif randomSvar == 3 then
				-- SvarPosition = {x = 32960, y = 31036, z = 6}              ----> Destination from Svar Boat <---- 
			-- elseif randomSvar == 4 then
				-- SvarPosition = {x = 32960, y = 31034, z = 6}              ----> Destination from Svar Boat <---- 
			-- else
				-- SvarPosition = {x = 32959, y = 31037, z = 6}              ----> Destination from Svar Boat <---- 
			-- end
			-- doTeleportThing(cid,SvarPosition)
			-- setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
			
			-- else 
			 -- selfSay('Sorry, you don\'t have enough money.') 
			-- end
		-- end	
	elseif (msgcontains(msg, 'bring') and msgcontains(msg, 'me') and msgcontains(msg, 'to') and msgcontains(msg, 'yalahar') and (not npcHandler:isFocused(cid))) then
		-- if isPremium(cid) == TRUE then
		local randomYalahar = math.random(1, 4)
			if randomYalahar == 1 then
				YalaharPosition = {x = 31359, y = 31168, z = 6}
			elseif randomYalahar == 2 then
				YalaharPosition = {x = 31361, y = 31170, z = 6}              ----> Destination from Yalahar Boat <---- 
			elseif randomYalahar == 3 then
				YalaharPosition = {x = 31359, y = 31170, z = 6}              ----> Destination from Yalahar Boat <---- 
			elseif randomYalahar == 4 then
				YalaharPosition = {x = 31358, y = 31169, z = 6}              ----> Destination from Yalahar Boat <---- 
			else
				YalaharPosition = {x = 31357, y = 31170, z = 6}              ----> Destination from Yalahar Boat <---- 
			end
		doTeleportThing(cid,YalaharPosition)
		setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
		-- else
			-- if doPlayerRemoveMoney(cid, 90) == TRUE then
			-- local randomYalahar = math.random(1, 4)
			-- if randomYalahar == 1 then
				-- YalaharPosition = {x = 31359, y = 31168, z = 6}
			-- elseif randomYalahar == 2 then
				-- YalaharPosition = {x = 31361, y = 31170, z = 6}              ----> Destination from Yalahar Boat <---- 
			-- elseif randomYalahar == 3 then
				-- YalaharPosition = {x = 31359, y = 31170, z = 6}              ----> Destination from Yalahar Boat <---- 
			-- elseif randomYalahar == 4 then
				-- YalaharPosition = {x = 31358, y = 31169, z = 6}              ----> Destination from Yalahar Boat <---- 
			-- else
				-- YalaharPosition = {x = 31357, y = 31170, z = 6}              ----> Destination from Yalahar Boat <---- 
			-- end
		-- doTeleportThing(cid,YalaharPosition)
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
	-- elseif (msgcontains(msg, 'bring') and msgcontains(msg, 'me') and msgcontains(msg, 'to') and msgcontains(msg, 'nevada') and (not npcHandler:isFocused(cid))) then
		-- if doPlayerRemoveMoney(cid, 130) == TRUE then
		-- doTeleportThing(cid,{x=32088, y=31642, z=6})
		-- 
		-- else 
         -- selfSay('Sorry, you don\'t have enough money.') 
        -- end
	elseif (msgcontains(msg, 'bring') and msgcontains(msg, 'me') and msgcontains(msg, 'to') and msgcontains(msg, 'edron') and (not npcHandler:isFocused(cid))) then
		-- if isPremium(cid) == TRUE then
			local randomEdron = math.random(1, 4)
			if randomEdron == 1 then
				EdronPosition = {x = 33176, y = 31765, z = 7}
			elseif randomEdron == 2 then
				EdronPosition = {x = 33180, y = 31765, z = 7}              ----> Destination from Edron Boat <---- 
			elseif randomEdron == 3 then
				EdronPosition = {x = 33177, y = 31767, z = 7}              ----> Destination from Edron Boat <---- 
			elseif randomEdron == 4 then
				EdronPosition = {x = 33178, y = 31766, z = 7}              ----> Destination from Edron Boat <---- 
			else
				EdronPosition = {x = 33179, y = 31768, z = 7}              ----> Destination from Edron Boat <---- 
			end
			doTeleportThing(cid,EdronPosition)
		setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
		-- else
			-- if doPlayerRemoveMoney(cid, 40) == TRUE then
			-- local randomEdron = math.random(1, 4)
			-- if randomEdron == 1 then
				-- EdronPosition = {x = 33176, y = 31765, z = 7}
			-- elseif randomEdron == 2 then
				-- EdronPosition = {x = 33180, y = 31765, z = 7}              ----> Destination from Edron Boat <---- 
			-- elseif randomEdron == 3 then
				-- EdronPosition = {x = 33177, y = 31767, z = 7}              ----> Destination from Edron Boat <---- 
			-- elseif randomEdron == 4 then
				-- EdronPosition = {x = 33178, y = 31766, z = 7}              ----> Destination from Edron Boat <---- 
			-- else
				-- EdronPosition = {x = 33179, y = 31768, z = 7}              ----> Destination from Edron Boat <---- 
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
---------------------------------------MENSAGES CONFIG-------------------------------------------- 
local HelloText = 'Hello |PLAYERNAME|. Welcome to my Boat!' 
local HelpText = 'Do you need help?I can tell you some {destinations}.' 
local DestinationText = 'I can take you to {Ab\'Dendriel}, {Thais}, {Venore}, {Edron}.'            
local CitysText = 'I can take you to {Ab\'Dendriel}, {Thais}, {Venore}, {Edron}.' 
local JobText = 'Im an Captain, and this is my Boat.'                                                                  
---------------------------------------END MENSAGES CONFIG---------------------------------------- 



---------------------------------------CARLIN CONFIG---------------------------------------------- 
local CarlinPosition = {x=32388, y=31821, z=7}              ----> Destination from Carlin Boat <---- 
local CarlinCost = 0                          ----> Cost to Travel for Carlin    <---- 
carlin = false                                           ---->TRUE:Working/FALSE:Not Working<---- 
---------------------------------------END CARLIN CONFIG------------------------------------------ 



---------------------------------------AB'DENDRIEL CONFIG----------------------------------------- 
local AbDendrielPosition = {x=32734, y=31669, z=7}     ----> Destination from Ab\'Dendriel Boat <---- 
local AbDendrielCost = 0                     ----> Cost to Travel for Ab\'Dendriel    <---- 
AbDendriel = true                                 ----> TRUE:Working/FALSE:Not Working    <---- 
---------------------------------------END AB'DENDRIEL CONFIG------------------------------------- 



---------------------------------------VENORE CONFIG---------------------------------------------- 
local VenorePosition = {x=32954, y=32022, z=7}              ----> Destination from Venore Boat <---- 
local VenoreCost = 0                          ----> Cost to Travel for Venore    <---- 
Venore = true                                          ----> TRUE:Working/FALSE:Not Working<--- 
---------------------------------------END VENORE CONFIG------------------------------------------ 



---------------------------------------THAIS CONFIG----------------------------------------------- 
local ThaisPosition = {x=32313, y=32212, z=7}                ----> Destination from Thais Boat <---- 
local ThaisCost = 0                           ----> Cost to Travel for Thais    <---- 
Thais = true                                           ---->TRUE:Working/FALSE:Not Working<--- 
---------------------------------------END THAIS CONFIG------------------------------------------- 


---------------------------------------EDRON CONFIG----------------------------------------------- 
local EdronPosition = {x=33176, y=31764, z=7}                ----> Destination from Edron Boat <---- 
local EdronCost = 0                                          ----> Cost to Travel for Edron    <---- 
Edron = true                                           ----> TRUE:Working/FALSE:Not Working<-- 
---------------------------------------END EDRON CONFIG------------------------------------------- 


---------------------------------------DARASHIA CONFIG - MUDEI PARA SVARGROND -------------------------------------------- 
local DarashiaPosition = {x = 32959, y = 31036, z = 6}          ----> Destination from Darashia Boat <---- 
local DarashiaCost = 0

                    ----> Cost to Travel for Darashia    <---- 
Darashia = true                                        ----> TRUE:Working/FALSE:Not Working <---- 
---------------------------------------END DARASHIA CONFIG---------------------------------------- 


---------------------------------------PORT HOPE CONFIG------------------------------------------- 
local PortHopePosition = {x=32530, y=32784, z=7}         ----> Destination from Port Hope Boat <---- 
local PortHopeCost = 0                                      ----> Cost to Travel for Port Hope    <---- 
PortHope = false                                      ----> TRUE:Working/FALSE:Not Working  <---- 
---------------------------------------END PORT HOPE CONFIG--------------------------------------- 

---------------------------------------NEVADA CONFIG - MUDEI PARA YALAHAR ------------------------------------------- 
local NevadaPosition = {x = 31359, y = 31169, z = 6}        ----> Destination from Port Hope Boat <---- 
local NevadaCost = 0                                      ----> Cost to Travel for Port Hope    <---- 
Nevada = true                                      ----> TRUE:Working/FALSE:Not Working  <---- 
---------------------------------------END NEVADA CONFIG--------------------------------------- 


---------------------------------------ANKRAHMUN CONFIG------------------------------------------- 
local AnkPosition = {x=33092, y=32884, z=7}              ----> Destination from Ankrahmun Boat <---- 
local AnkCost = 0                                  ----> Cost to Travel for Ankrahmun    <---- 
Ank = false                                       ----> TRUE:Working/FALSE:Not Working  <---- 
---------------------------------------END ANKRAHMUN CONFIG--------------------------------------- 


---CARLIN----------------------------------------------------------------------------------------------------------------------------------------- 
local CarlinText = 'Do you want to Travel to Carlin?' 
local CarlinTextNo = 'Ok, come back when you want then!' 
local NoTravel = 'Sorry, i do not travel to this city..' 
local CarlinLvl = 8 
local CarlinPremium = false --True/false 

--Carlin-- 
if carlin == true then 
local travelNode = keywordHandler:addKeyword({'carlin'},  
StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = CarlinText }) 
travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = CarlinPremium, level = CarlinLvl, cost = CarlinCost, destination = CarlinPosition }) 
travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = CarlinTextNo }) 
else 
local travelNode = keywordHandler:addKeyword({'carlin'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = NoTravel }) 
end 
--End Carlin-- 


--------------------------------------------------------------------------------------------------------------------------------------------------- 



---Venore----------------------------------------------------------------------------------------------------------------------------------------- 
local VenoreText = 'Do you want to Travel to Venore?' 
local VenoreTextNo = 'Ok, come back when you want then!' 
local NoTravel = 'Sorry, i do not travel to this city..' 
local VenoreLvl = 8 
local VenorePremium = false --True/false 

--Venore-- 
if Venore == true then 
local travelNode = keywordHandler:addKeyword({'venore'},  
StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = VenoreText }) 
travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = VenorePremium, level = VenoreLvl, cost = VenoreCost, destination = VenorePosition }) 
travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = VenoreTextNo }) 
else 
local travelNode = keywordHandler:addKeyword({'venore'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = NoTravel }) 
end 
--End Venore-- 


--------------------------------------------------------------------------------------------------------------------------------------------------- 


---Kazordoon----------------------------------------------------------------------------------------------------------------------------------------- 
local KazordoonText = 'Do you want to Travel to Kazordoon?' 
local KazordoonTextNo = 'Ok, come back when you want then!' 
local NoTravel = 'Sorry, i do not travel to this city..' 
local KazordoonLvl = 8 
local KazordoonPremium = false --True/false 

--Kazordoon-- 
if Kazordoon == true then 
local travelNode = keywordHandler:addKeyword({'kazordoon'},  
StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = KazordoonText }) 
travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = KazordoonPremium, level = KazordoonLvl, cost = KazordoonCost, destination = KazordoonPosition }) 
travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = KazordoonTextNo }) 
else 
local travelNode = keywordHandler:addKeyword({'venore'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = NoTravel }) 
end 
--End Venore-- 


--------------------------------------------------------------------------------------------------------------------------------------------------- 


---Thais----------------------------------------------------------------------------------------------------------------------------------------- 
local ThaisText = 'Do you want to Travel to Thais?' 
local ThaisTextNo = 'Ok, come back when you want then!' 
local NoTravel = 'Sorry, i do not travel to this city..' 
local ThaisLvl = 8 
local ThaisPremium = false --True/false 

--Thais-- 
if Thais == true then 
local travelNode = keywordHandler:addKeyword({'thais'},  
StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = ThaisText }) 
travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = ThaisPremium, level = ThaisLvl, cost = ThaisCost, destination = ThaisPosition }) 
travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = ThaisTextNo }) 
else 
local travelNode = keywordHandler:addKeyword({'thais'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = NoTravel }) 
end 
--End Thais-- 


--------------------------------------------------------------------------------------------------------------------------------------------------- 


---AbDendriel----------------------------------------------------------------------------------------------------------------------------------------- 
local AbDendrielText = 'Do you want to Travel to Ab\'Dendriel?' 
local AbDendrielTextNo = 'Ok, come back when you want then!' 
local NoTravel = 'Sorry, i do not travel to this city..' 
local AbDendrielLvl = 8 
local AbDendrielPremium = false --True/false 

--AbDendriel-- 
if AbDendriel == true then 
local travelNode = keywordHandler:addKeyword({'ab\'dendriel'},  
StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = AbDendrielText }) 
travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = AbDendrielPremium, level = AbDendrielLvl, cost = AbDendrielCost, destination = AbDendrielPosition }) 
travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = AbDendrielTextNo }) 
else 
local travelNode = keywordHandler:addKeyword({'ab\'dendriel'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = NoTravel }) 
end 
--End AbDendriel-- 


--------------------------------------------------------------------------------------------------------------------------------------------------- 


---Edron----------------------------------------------------------------------------------------------------------------------------------------- 
local EdronText = 'Do you want to Travel to Edron?' 
local EdronTextNo = 'Ok, come back when you want then!' 
local NoTravel = 'Sorry, i do not travel to this city..' 
local EdronLvl = 8 
local EdronPremium = false --True/false 

--Edron-- 
if Edron == true then 
local travelNode = keywordHandler:addKeyword({'edron'},  
StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = EdronText }) 
travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = EdronPremium, level = EdronLvl, cost = EdronCost, destination = EdronPosition }) 
travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = EdronTextNo }) 
else 
local travelNode = keywordHandler:addKeyword({'edron'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = NoTravel }) 
end 
--End AbDendriel-- 


--------------------------------------------------------------------------------------------------------------------------------------------------- 


---Darashia----------------------------------------------------------------------------------------------------------------------------------------- 
local DarashiaText = 'Do you want to Travel to Svargrond?' 
local DarashiaTextNo = 'Ok, come back when you want then!' 
local NoTravel = 'Sorry, i do not travel to this city..' 
local DarashiaLvl = 8 
local DarashiaPremium = false --True/false 

--Darashia-- 
if Darashia == true then 
local travelNode = keywordHandler:addKeyword({'svargrond'},  
StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = DarashiaText }) 
travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = DarashiaPremium, level = DarashiaLvl, cost = DarashiaCost, destination = DarashiaPosition }) 
travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = DarashiaTextNo }) 
else 
local travelNode = keywordHandler:addKeyword({'svargrond'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = NoTravel }) 
end 
--End Darashia-- 


--------------------------------------------------------------------------------------------------------------------------------------------------- 


---Port Hope----------------------------------------------------------------------------------------------------------------------------------------- 
local PortHopeText = 'Do you want to Travel to Port Hope?' 
local PortHopeTextNo = 'Ok, come back when you want then!' 
local NoTravel = 'Sorry, i do not travel to this city..' 
local PortHopeLvl = 8 
local PortHopePremium = false --True/false 

--Port Hope-- 
if PortHope == true then 
local travelNode = keywordHandler:addKeyword({'port hope'},  
StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = PortHopeText }) 
travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = PortHopePremium, level = PortHopeLvl, cost = PortHopeCost, destination = PortHopePosition }) 
travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = PortHopeTextNo }) 
else 
local travelNode = keywordHandler:addKeyword({'port hope'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = NoTravel }) 
end 
--End Port Hope-- 

---Nevada----------------------------------------------------------------------------------------------------------------------------------------- 
local NevadaText = 'Do you want to Travel to Yalahar?' 
local NevadaTextNo = 'Ok, come back when you want then!' 
local NoTravel = 'Sorry, i do not travel to this city..' 
local NevadaLvl = 8 
local NevadaPremium = false --True/false 

--Nevada-- 
if Nevada == true then 
local travelNode = keywordHandler:addKeyword({'yalahar'},  
StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = NevadaText }) 
travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = NevadaPremium, level = NevadaLvl, cost = NevadaCost, destination = NevadaPosition }) 
travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = NevadaTextNo }) 
else 
local travelNode = keywordHandler:addKeyword({'yalahar'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = NoTravel }) 
end 
--End --Nevada-- 



--------------------------------------------------------------------------------------------------------------------------------------------------- 


---Ankrahmun----------------------------------------------------------------------------------------------------------------------------------------- 
local AnkText = 'Do you want to Travel to Ankrahmun?' 
local AnkTextNo = 'Ok, come back when you want then!' 
local NoTravel = 'Sorry, i do not travel to this city..' 
local AnkLvl = 8 
local AnkPremium = false --True/false 

--Ankrahmun-- 
if Ank == true then 
local travelNode = keywordHandler:addKeyword({'ankrahmun'},  
StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = AnkText }) 
travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = AnkPremium, level = AnkLvl, cost = AnkCost, destination = AnkPosition }) 
travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = AnkTextNo }) 
else 
local travelNode = keywordHandler:addKeyword({'ankrahmun'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = NoTravel }) 
end 
--End Ankrahmun-- 


--------------------------------------------------------------------------------------------------------------------------------------------------- 


---Svargrond----------------------------------------------------------------------------------------------------------------------------------------- 
local SvargrondText = 'Do you want to Travel to Svargrond?' 
local SvargrondTextNo = 'Ok, come back when you want then!' 
local NoTravel = 'Sorry, i do not travel to this city..' 
local SvargrondCost = 10 
local SvargrondPremium = false --True/false 

--Svargrond-- 
if Svargrond == true then 
local travelNode = keywordHandler:addKeyword({'svargrond'},  
StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = SvargrondText }) 
travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = SvargrondPremium, level = SvargrondLvl, cost = SvargrondCost, destination = SvargrondPosition }) 
travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = SvargrondTextNo }) 
else 
local travelNode = keywordHandler:addKeyword({'svargrond'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = NoTravel }) 
end 
--End AbDendriel-- 


--------------------------------------------------------------------------------------------------------------------------------------------------- 



keywordHandler:addKeyword({'destination'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = DestinationText }) 
keywordHandler:addKeyword({'job'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = JobText }) 
keywordHandler:addKeyword({'citys'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = CityText }) 
keywordHandler:addKeyword({'help'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = HelpText }) 

-- Makes sure the npc reacts when you say hi, bye etc.
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback) 
npcHandler:addModule(FocusModule:new())
