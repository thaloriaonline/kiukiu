local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)

function onCreatureAppear(cid)				npcHandler:onCreatureAppear(cid) 			end
function onCreatureDisappear(cid) 			npcHandler:onCreatureDisappear(cid) 		end
function onCreatureSay(cid, type, msg) 		npcHandler:onCreatureSay(cid, type, msg) 	end
function onThink() 							npcHandler:onThink() 						end
function onPlayerEndTrade(cid)				npcHandler:onPlayerEndTrade(cid)			end
function onPlayerCloseChannel(cid)			npcHandler:onPlayerCloseChannel(cid)		end
-- OTServ event handling functions end

local talkState = {}
function greetCallback(talkUser)
    if talkState[talkUser] ~= nil then
        talkState[talkUser] = nil
    end
    return true
end


function creatureSayCallback(cid, type, msg)
	if not npcHandler:isFocused(cid) then
		return false
	end
	
	local talkUser = NPCHANDLER_CONVBEHAVIOR == CONVERSATION_DEFAULT and 0 or cid
	
	local bossToken = 8538
	local silverToken = 8757
	local falkorChest = 8758
	local devilChest = 8759
	local azrakChest = 8760
	local nefertumChest = 8761
	local tibaoCoin = 8552
	local casinoCoin = 8537
	
	-- BOSS CHEST --
	if msgcontains(msg:lower(), "falkor") or  msgcontains(msg:lower(), "falkor chest") then
		if getPlayerStorageValue(cid, 548591) >= 1 then
			npcHandler:say("Would you like to exchange 10 Boss Tokens for 1 Falkor Chest?", cid)
			talkState[talkUser] = 1
		else
			npcHandler:say("You need to defeat the Boss Falkor in order to exchange the Boss Tokens for the Falkor Chest.", cid)
			talkState[talkUser] = 0 -- Retorna ao estado inicial
		end
	elseif msgcontains(msg:lower(), "devil") or  msgcontains(msg:lower(), "devil vorga chest") then			
		if getPlayerStorageValue(cid, 648591) >= 2 then
			npcHandler:say("Would you like to exchange 20 Boss Tokens for 1 Devil Vorga Chest?", cid)
			talkState[talkUser] = 2
		else
			npcHandler:say("You need to defeat the Boss Devil Vorga in order to exchange the Boss Tokens for the Devil Vorga Chest.", cid)
			talkState[talkUser] = 0 -- Retorna ao estado inicial
		end
	elseif msgcontains(msg:lower(), "azrak") or  msgcontains(msg:lower(), "azrak kormok chest") then			
		if getPlayerStorageValue(cid, 748591) >= 3 then
			npcHandler:say("Would you like to exchange 30 Boss Tokens for 1 Azrak Kormok Chest?", cid)
			talkState[talkUser] = 3
		else
			npcHandler:say("You need to defeat the Azrak Kormok in order to exchange the Boss Tokens for the Azrak Kormok Chest.", cid)
			talkState[talkUser] = 0 -- Retorna ao estado inicial
		end
	elseif msgcontains(msg:lower(), "nefertum") or  msgcontains(msg:lower(), "nefertum chest") then			
		if getPlayerStorageValue(cid, 848591) >= 3 then
			npcHandler:say("Would you like to exchange 50 Boss Tokens for 1 Nefertum Chest?", cid)
			talkState[talkUser] = 30
		else
			npcHandler:say("You need to defeat the Nefertum in order to exchange the Boss Tokens for the Nefertum Chest.", cid)
			talkState[talkUser] = 0 -- Retorna ao estado inicial
		end
	-- SILVER RAID TOKENS --
	elseif msgcontains(msg:lower(), "thaloria") or  msgcontains(msg:lower(), "thaloria coin") then			
			npcHandler:say("Would you like to exchange 10 Silver Raid Tokens for 1 thaloria Coin?", cid)
			talkState[talkUser] = 4
	elseif msgcontains(msg:lower(), "casino") or  msgcontains(msg:lower(), "casino coin") then			
			npcHandler:say("Would you like to exchange 50 Silver Raid Tokens for 1 Casino Coin?", cid)
			talkState[talkUser] = 5	
	
	-- RESPOSTA YES -- 
	elseif msgcontains(msg:lower(), "yes") then
		if talkState[talkUser] == 1 then
			if getPlayerItemCount(cid, bossToken) >= 10 then
				if doPlayerRemoveItem(cid, bossToken, 10) then
					doPlayerAddItem(cid, falkorChest, 1)
					npcHandler:say("Here is your Falkor Chest.", cid)
					talkState[talkUser] = 0
				end
			else
				npcHandler:say("You don't have enough 10 Boss Tokens.", cid)	
				talkState[talkUser] = 0
			end
			
		elseif talkState[talkUser] == 2 then
			if getPlayerItemCount(cid, bossToken) >= 20 then
				if doPlayerRemoveItem(cid, bossToken, 20) then
					doPlayerAddItem(cid, devilChest, 1)
					npcHandler:say("Here is your Devil Vorga Chest.", cid)
					talkState[talkUser] = 0
				end
			else
				npcHandler:say("You don't have enough 20 Boss Tokens.", cid)
				talkState[talkUser] = 0
			end
			
		elseif talkState[talkUser] == 3 then
			if getPlayerItemCount(cid, bossToken) >= 30 then
				if doPlayerRemoveItem(cid, bossToken, 30) then
					doPlayerAddItem(cid, azrakChest, 1)
					npcHandler:say("Here is your Azrak Kormok Chest.", cid)
					talkState[talkUser] = 0
				end
			else
				npcHandler:say("You don't have enough 30 Boss Tokens.", cid)	
				talkState[talkUser] = 0
			end
			
		elseif talkState[talkUser] == 30 then
			if getPlayerItemCount(cid, bossToken) >= 50 then
				if doPlayerRemoveItem(cid, bossToken, 50) then
					doPlayerAddItem(cid, nefertumChest, 1)
					npcHandler:say("Here is your Nefertum Chest.", cid)
					talkState[talkUser] = 0
				end
			else
				npcHandler:say("You don't have enough 50 Boss Tokens.", cid)	
				talkState[talkUser] = 0
			end

		elseif talkState[talkUser] == 4 then
			if getPlayerItemCount(cid, silverToken) >= 10 then
				if doPlayerRemoveItem(cid, silverToken, 10) then
					doPlayerAddItem(cid, tibaoCoin, 1)
					npcHandler:say("Here is your Thaloria Coin.", cid)
					talkState[talkUser] = 0
				end
			else
				npcHandler:say("You don't have enough 10 Silver Raid Tokens.", cid)	
				talkState[talkUser] = 0
			end
		
		elseif talkState[talkUser] == 5 then
			if getPlayerItemCount(cid, silverToken) >= 50 then
				if doPlayerRemoveItem(cid, silverToken, 50) then
					doPlayerAddItem(cid, casinoCoin, 1)
					npcHandler:say("Here is your Casino Coin.", cid)
					talkState[talkUser] = 0
				end
			else
				npcHandler:say("You don't have enough 50 Silver Raid Tokens.", cid)	
				talkState[talkUser] = 0
			end		
		end
	
	elseif msgcontains(msg:lower(), "no") and talkState[talkUser] ~= 0 then
		npcHandler:say("If you change your mind, feel free to talk to me.", cid)	
		talkState[talkUser] = 0
	end
return true
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())