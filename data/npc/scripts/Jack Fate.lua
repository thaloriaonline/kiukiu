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
	
	if (msgcontains(msg, 'bring') and msgcontains(msg, 'me') and msgcontains(msg, 'to') and msgcontains(msg, 'darashia') and (not npcHandler:isFocused(cid))) then
		-- if isPremium(cid) == TRUE then
		local randomDara = math.random(1, 4)
			if randomDara == 1 then
				DaraPosition = {x = 33293, y = 32480, z = 7}
			elseif randomDara == 2 then
				DaraPosition = {x = 33291, y = 32479, z = 7}              ----> Destination from Dara Boat <---- 
			elseif randomDara == 3 then
				DaraPosition = {x = 33289, y = 32479, z = 7}              ----> Destination from Dara Boat <---- 
			elseif randomDara == 4 then
				DaraPosition = {x = 33291, y = 32482, z = 7}              ----> Destination from Dara Boat <---- 
			else
				DaraPosition = {x = 33287, y = 32480, z = 7}              ----> Destination from Dara Boat <---- 
			end
			doTeleportThing(cid,DaraPosition)
		setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
		-- else
			-- if doPlayerRemoveMoney(cid, 60) == TRUE then
			-- local randomDara = math.random(1, 4)
			-- if randomDara == 1 then
				-- DaraPosition = {x = 33293, y = 32480, z = 7}
			-- elseif randomDara == 2 then
				-- DaraPosition = {x = 33291, y = 32479, z = 7}              ----> Destination from Dara Boat <---- 
			-- elseif randomDara == 3 then
				-- DaraPosition = {x = 33289, y = 32479, z = 7}              ----> Destination from Dara Boat <---- 
			-- elseif randomDara == 4 then
				-- DaraPosition = {x = 33291, y = 32482, z = 7}              ----> Destination from Dara Boat <---- 
			-- else
				-- DaraPosition = {x = 33287, y = 32480, z = 7}              ----> Destination from Dara Boat <---- 
			-- end
			-- doTeleportThing(cid,DaraPosition)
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
	elseif (msgcontains(msg, 'bring') and msgcontains(msg, 'me') and msgcontains(msg, 'to') and msgcontains(msg, 'goroma') and (not npcHandler:isFocused(cid))) then
		-- if isPremium(cid) == TRUE then
			local randomGoroma = math.random(1, 4)
			if randomGoroma == 1 then
				GoromaPosition = {x = 31782, y = 32491, z = 6}
			elseif randomGoroma == 2 then
				GoromaPosition = {x = 31779, y = 32491, z = 6}              ----> Destination from Goroma Boat <---- 
			elseif randomGoroma == 3 then
				GoromaPosition = {x = 31781, y = 32492, z = 6}              ----> Destination from Goroma Boat <---- 
			elseif randomGoroma == 4 then
				GoromaPosition = {x = 31781, y = 32489, z = 6}              ----> Destination from Goroma Boat <---- 
			else
				GoromaPosition = {x = 31780, y = 32489, z = 6}              ----> Destination from Goroma Boat <---- 
			end
			doTeleportThing(cid,GoromaPosition)
		setPlayerStorageValue(cid, storageExhaust, os.time()+3) -- 3 seconds
		-- else
			-- if doPlayerRemoveMoney(cid, 40) == TRUE then
			-- local randomGoroma = math.random(1, 4)
			-- if randomGoroma == 1 then
				-- GoromaPosition = {x = 31782, y = 32491, z = 6}
			-- elseif randomGoroma == 2 then
				-- GoromaPosition = {x = 31779, y = 32491, z = 6}              ----> Destination from Goroma Boat <---- 
			-- elseif randomGoroma == 3 then
				-- GoromaPosition = {x = 31781, y = 32492, z = 6}              ----> Destination from Goroma Boat <---- 
			-- elseif randomGoroma == 4 then
				-- GoromaPosition = {x = 31781, y = 32489, z = 6}              ----> Destination from Goroma Boat <---- 
			-- else
				-- GoromaPosition = {x = 31780, y = 32489, z = 6}              ----> Destination from Goroma Boat <---- 
			-- end
			-- doTeleportThing(cid,GoromaPosition)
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
local CarlinCost = 130                          ----> Cost to Travel for Carlin    <---- 
carlin = false                                           ---->TRUE:Working/FALSE:Not Working<---- 
---------------------------------------END CARLIN CONFIG------------------------------------------ 



---------------------------------------AB'DENDRIEL CONFIG----------------------------------------- 
local AbDendrielPosition = {x=32734, y=31669, z=7}     ----> Destination from Ab\'Dendriel Boat <---- 
local AbDendrielCost = 80                     ----> Cost to Travel for Ab\'Dendriel    <---- 
AbDendriel = false                                 ----> TRUE:Working/FALSE:Not Working    <---- 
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


---------------------------------------DARASHIA CONFIG-------------------------------------------- 
local DarashiaPosition = {x=33290, y=32481, z=7}          ----> Destination from Darashia Boat <---- 
local DarashiaCost = 0

                    ----> Cost to Travel for Darashia    <---- 
Darashia = true                                        ----> TRUE:Working/FALSE:Not Working <---- 
---------------------------------------END DARASHIA CONFIG---------------------------------------- 


---------------------------------------YALAHAR CONFIG------------------------------------------- 
local YalaharPosition = {x=31359, y=31170, z=6}         ----> Destination from YALAHAR Boat <---- 
local YalaharCost = 0                                      ----> Cost to Travel for YALAHAR    <---- 
Yalahar = true                                     ----> TRUE:Working/FALSE:Not Working  <---- 
---------------------------------------END YALAHAR CONFIG--------------------------------------- 


---------------------------------------PORT HOPE CONFIG------------------------------------------- 
local PortHopePosition = {x=32530, y=32784, z=7}         ----> Destination from Port Hope Boat <---- 
local PortHopeCost = 0                                      ----> Cost to Travel for Port Hope    <---- 
PortHope = true                                      ----> TRUE:Working/FALSE:Not Working  <---- 
---------------------------------------END PORT HOPE CONFIG--------------------------------------- 

---------------------------------------NEVADA CONFIG- SENDO USADA COMO GOROMA------------------------------------------ 
local NevadaPosition = {x = 31781, y = 32492, z = 6}         ----> Destination from Port Hope Boat <---- 
local NevadaCost = 0                                      ----> Cost to Travel for Port Hope    <---- 
Nevada = true                                      ----> TRUE:Working/FALSE:Not Working  <---- 
---------------------------------------END NEVADA CONFIG--------------------------------------- 


---------------------------------------ANKRAHMUN CONFIG------------------------------------------- 
local AnkPosition = {x=33092, y=32884, z=7}              ----> Destination from Ankrahmun Boat <---- 
local AnkCost = 0                                  ----> Cost to Travel for Ankrahmun    <---- 
Ank = true                                       ----> TRUE:Working/FALSE:Not Working  <---- 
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

---Yalahar----------------------------------------------------------------------------------------------------------------------------------------- 
local YalaharText = 'Do you want to Travel to Yalahar?' 
local YalaharTextNo = 'Ok, come back when you want then!' 
local NoTravel = 'Sorry, i do not travel to this city..' 
local YalaharLvl = 8 
local YalaharPremium = false --True/false 

--Yalahar-- 
if Yalahar == true then 
local travelNode = keywordHandler:addKeyword({'yalahar'},  
StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = YalaharText }) 
travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = YalaharPremium, level = YalaharLvl, cost = YalaharCost, destination = YalaharPosition }) 
travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = YalaharTextNo }) 
else 
local travelNode = keywordHandler:addKeyword({'yalahar'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = NoTravel }) 
end 
--End Yalahar-- 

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
local DarashiaText = 'Do you want to Travel to Darashia?' 
local DarashiaTextNo = 'Ok, come back when you want then!' 
local NoTravel = 'Sorry, i do not travel to this city..' 
local DarashiaLvl = 8 
local DarashiaPremium = false --True/false 

--Darashia-- 
if Darashia == true then 
local travelNode = keywordHandler:addKeyword({'darashia'},  
StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = DarashiaText }) 
travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = DarashiaPremium, level = DarashiaLvl, cost = DarashiaCost, destination = DarashiaPosition }) 
travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = DarashiaTextNo }) 
else 
local travelNode = keywordHandler:addKeyword({'darashia'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = NoTravel }) 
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
local NevadaText = 'Do you want to Travel to Goroma?' 
local NevadaTextNo = 'Ok, come back when you want then!' 
local NoTravel = 'Sorry, i do not travel to this city..' 
local NevadaLvl = 8 
local NevadaPremium = false --True/false 

--Nevada-- 
if Nevada == true then 
local travelNode = keywordHandler:addKeyword({'goroma'},  
StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = NevadaText }) 
travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = NevadaPremium, level = NevadaLvl, cost = NevadaCost, destination = NevadaPosition }) 
travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = NevadaTextNo }) 
else 
local travelNode = keywordHandler:addKeyword({'goroma'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = NoTravel }) 
end 
--End Nevada-- 



--------------------------------------------------------------------------------------------------------------------------------------------------- 


---Liberty Bay----------------------------------------------------------------------------------------------------------------------------------------- 
local LibertyBayText = 'Do you want to Travel to Liberty Bay?' 
local LibertyBayTextNo = 'Ok, come back when you want then!' 
local NoTravel = 'Sorry, i do not travel to this city..' 
local LibertyBayLvl = 8 
local LibertyBayPremium = false --True/false 

--Liberty Bay-- 
if LibertyBay == true then 
local travelNode = keywordHandler:addKeyword({'liberty bay'},  
StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = LibertyBayText }) 
travelNode:addChildKeyword({'yes'}, StdModule.travel, {npcHandler = npcHandler, premium = LibertyBayPremium, level = LibertyBayLvl, cost = LibertyBayCost, destination = LibertyBayPosition }) 
travelNode:addChildKeyword({'no'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, reset = true, text = LibertyBayTextNo }) 
else 
local travelNode = keywordHandler:addKeyword({'liberty bay'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = NoTravel }) 
end 
--End Liberty Bay-- 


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
local SvargrondCost = 0 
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
