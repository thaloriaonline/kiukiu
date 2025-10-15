local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)

function onCreatureAppear(cid)				npcHandler:onCreatureAppear(cid) 			end
function onCreatureDisappear(cid) 			npcHandler:onCreatureDisappear(cid) 		end
function onCreatureSay(cid, type, msg) 		npcHandler:onCreatureSay(cid, type, msg) 	end
function onThink() 							npcHandler:onThink() 						end
function onPlayerEndTrade(cid)				npcHandler:onPlayerEndTrade(cid)			end
function onPlayerCloseChannel(cid)			npcHandler:onPlayerCloseChannel(cid)		end


local talkState     = {}
local talkMoney     = {}
local typemoney     = {1,2,3,4} 
local goldcoins     = 2148
local platinumcoins = 2152
local cystalcoins   = 2160
local strExhaust    = 9446
local strType       = 9447
local limitgold     = 20000
local moneytype     = 0
local gold          = 0
local tempo         = 5


function returnQtdeMoney(AType, AQuant)
   if ((AType == typemoney[1]) or (AType == typemoney[2]) or (AType == typemoney[3]) or (AType == typemoney[4])) then 
      local quant = AQuant * 100
      return quant
   end
   return 0
end   

function addMoney(cid, Amoney, Atype)

   if Atype <= 0 then 
      return false 
   end   

   local gold  = 0
   local count = 0 
   gold = tonumber(Amoney) 

   if gold > 0 then 
      if ((Atype == typemoney[1]) and (getPlayerItemCount(cid, goldcoins) >= gold)) then 
            if gold < 100 then 
               return false 
            end   

            if doPlayerRemoveItem(cid, goldcoins, gold) then
               count = (gold / 100)
               doPlayerAddItem(cid, platinumcoins, count)
               setPlayerStorageValue(cid, strType, 0)
               setPlayerStorageValue(cid, strExhaust, os.time()+tempo)
               return true
            else 
               return false
            end 

      elseif ((Atype == typemoney[3]) and (getPlayerItemCount(cid, platinumcoins) >= gold)) then 
         if gold < 100 then 
            return false 
         end 

         if doPlayerRemoveItem(cid, platinumcoins, gold) then
            count = (gold / 100)
            doPlayerAddItem(cid, cystalcoins, count)
            setPlayerStorageValue(cid, strType, 0)
            setPlayerStorageValue(cid, strExhaust, os.time()+tempo)
            return true
         else 
            return false
         end   

      elseif ((Atype == typemoney[4]) and (getPlayerItemCount(cid, cystalcoins) >= gold)) then 

         if gold < 1 then 
            return false 
         end 

         if doPlayerRemoveItem(cid, cystalcoins, gold) then
            count = (gold * 100)
            doPlayerAddItem(cid, platinumcoins, count)
            setPlayerStorageValue(cid, strType, 0)
            setPlayerStorageValue(cid, strExhaust, os.time()+tempo)
            return true
         else 
            return false
         end      


      elseif ((Atype == typemoney[2]) and (getPlayerItemCount(cid, platinumcoins) >= gold)) then 

         if gold < 1 then 
            return false 
         end 

         if doPlayerRemoveItem(cid, platinumcoins, gold) then
            count = (gold * 100)
            doPlayerAddItem(cid, goldcoins, count)
            setPlayerStorageValue(cid, strType, 0)
            setPlayerStorageValue(cid, strExhaust, os.time()+tempo)
            return true
         else 
            return false
         end        
      end   
   else
      return false 
   end    
end                  

function creatureSayCallback(cid, type, msg)	
	if not npcHandler:isFocused(cid) then
	  return false
	end


   if getPlayerStorageValue(cid, strExhaust) >= os.time() then 
      npcHandler:say('wait a moment...', cid)
      setPlayerStorageValue(cid, strType, 0)
      talkState[cid] = 0
      return false 
   end 


   local result = false
	if msgcontains(msg:lower(), "change gold") then
      setPlayerStorageValue(cid, strType, typemoney[1])
      npcHandler:say('How many platinum coins would you like to get?', cid)
      talkState[cid] = 1

   elseif msgcontains(msg:lower(), "change platinum") then
      setPlayerStorageValue(cid, strType, typemoney[2])
      npcHandler:say('Would you like to change your platinum coins into gold or crystal?', cid)
      talkState[cid] = 5

   elseif msgcontains(msg:lower(), "change crystal") then
      setPlayerStorageValue(cid, strType, typemoney[4])
      npcHandler:say('How many crystal coins would you like to change into platinum?', cid)
      talkState[cid] = 15   
         
   elseif ((talkState[cid] == 1) and (tonumber(msg) > 0)) then

      if limitgold < tonumber(msg) then 
         npcHandler:say('Hmm, can I help you with something else?', cid)
         talkMoney[cid] = 0 
         talkState[cid] = 0
         return false 
      end   

      moneytype  = getPlayerStorageValue(cid, strType)
      local qtde = 0
      qtde       = returnQtdeMoney(moneytype, tonumber(msg))

      if moneytype == 1 then 
        npcHandler:say('So you would like me to change '..tostring(qtde)..' of your gold coins into '..msg..' platinum coins?', cid)
        talkMoney[cid] = qtde 
        talkState[cid] = 2
      end
      
   elseif ((talkState[cid] == 2) and (msgcontains(msg:lower(), "yes"))) then
      moneytype = getPlayerStorageValue(cid, strType)
      result    = addMoney(cid, tonumber(talkMoney[cid]), moneytype) 

      if result then 
         npcHandler:say('Here you are.', cid)
         talkMoney[cid] = 0 
         talkState[cid] = 0
      else 
         npcHandler:say('Unable to complete this request.', cid)
      end   
      
      
   elseif ((msgcontains(msg:lower(), "crystal")) and (talkState[cid] == 5)) then
      setPlayerStorageValue(cid, strType, typemoney[3])
      npcHandler:say('How many crystal coins would you like to get?', cid) 
      talkState[cid] = 6

   elseif ((msgcontains(msg:lower(), "gold")) and (talkState[cid] == 5)) then
      setPlayerStorageValue(cid, strType, typemoney[2])
      npcHandler:say('How many platinum coins would you like to change into gold?', cid) 
      talkState[cid] = 10   


   elseif ((talkState[cid] == 6) and (tonumber(msg) > 0)) then
      if limitgold < tonumber(msg) then 
         npcHandler:say('Hmm, can I help you with something else?', cid)
         talkMoney[cid] = 0 
         talkState[cid] = 0
         return false 
      end 

      moneytype  = getPlayerStorageValue(cid, strType)
      local qtde = 0
      qtde       = returnQtdeMoney(moneytype, tonumber(msg))   

      npcHandler:say('So you would like me to change '..tostring(qtde)..' of your platinum coins into '..msg..' crystal coins?', cid)
      talkMoney[cid] = qtde 
      talkState[cid] = 7

   elseif ((msgcontains(msg:lower(), "yes")) and (talkState[cid] == 7)) then
      moneytype  = getPlayerStorageValue(cid, strType)
      result     = addMoney(cid, tonumber(talkMoney[cid]), moneytype) 
      if result then 
         npcHandler:say('Here you are.', cid)
         talkMoney[cid] = 0 
         talkState[cid] = 0
      else 
         npcHandler:say('Unable to complete this request.', cid)
      end    


   elseif ((talkState[cid] == 10) and (tonumber(msg) > 0)) then
      if limitgold < tonumber(msg) then 
         npcHandler:say('Hmm, can I help you with something else?', cid)
         talkMoney[cid] = 0 
         talkState[cid] = 0
         return false 
      end 
      moneytype  = getPlayerStorageValue(cid, strType)
      local qtde = 0
      qtde       = returnQtdeMoney(moneytype, tonumber(msg))   

      npcHandler:say('So you would like me to change '..msg..' of your platinum coins into '..tostring(qtde)..' gold coins?', cid)
      talkMoney[cid] = msg 
      talkState[cid] = 11

   elseif ((msgcontains(msg:lower(), "yes")) and (talkState[cid] == 11)) then
      moneytype  = getPlayerStorageValue(cid, strType)
      result     = addMoney(cid, tonumber(talkMoney[cid]), moneytype) 
      if result then 
         npcHandler:say('Here you are.', cid)
         talkMoney[cid] = 0 
         talkState[cid] = 0
      else 
         npcHandler:say('Unable to complete this request.', cid)
      end       


   elseif ((talkState[cid] == 15) and (tonumber(msg) > 0)) then
      if limitgold < tonumber(msg) then 
         npcHandler:say('Hmm, can I help you with something else?', cid)
         talkMoney[cid] = 0 
         talkState[cid] = 0
         return false 
      end 
      moneytype  = getPlayerStorageValue(cid, strType)
      local qtde = 0
      qtde       = returnQtdeMoney(moneytype, tonumber(msg))   

      npcHandler:say('So you would like me to change '..msg..' of your crystal coins into '..tostring(qtde)..' platinum coins?', cid)
      talkMoney[cid] = msg 
      talkState[cid] = 16

   elseif ((msgcontains(msg:lower(), "yes")) and (talkState[cid] == 16)) then
      moneytype  = getPlayerStorageValue(cid, strType)
      result     = addMoney(cid, tonumber(talkMoney[cid]), moneytype) 

      if result then 
         npcHandler:say('Here you are.', cid)
         talkMoney[cid] = 0 
         talkState[cid] = 0
      else 
         npcHandler:say('Unable to complete this request.', cid)
      end          
   end      
   return true
end


npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())