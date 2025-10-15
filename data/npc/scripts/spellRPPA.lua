local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)
local talkState = {}
function onCreatureAppear(cid) npcHandler:onCreatureAppear(cid) end
function onCreatureDisappear(cid) npcHandler:onCreatureDisappear(cid) end
function onCreatureSay(cid, type, msg) npcHandler:onCreatureSay(cid, type, msg) end
function onThink() npcHandler:onThink() end

function creatureSayCallback(cid, type, msg)
	if(not npcHandler:isFocused(cid)) then	
		return false
	end

	local talkUser = NPCHANDLER_CONVbehavior == CONVERSATION_DEFAULT and 0 or cid

	local t = {
			 ["conjure arrow"] = {price = 450,vocations = {3,7},ml = 4},
			 ["conjure bolt"] = {price = 750,vocations = {3,7},ml = 6},
			 ["conjure power bolt"] = {price = 2000,vocations = {3,7},ml = 14},
			 ["conjure poisoned arrow"] = {price = 700,vocations = {3,7},ml = 3},
			 ["destroy field rune"] = {price =700,vocations = {3,7},ml = 5},
			 ["light magic missile rune"] = {price =500,vocations = {3,7},ml = 6},
			 ["cure poison"] = {price =150,vocations = {3,7},ml = 1},
			 ["find person"] = {price =80,vocations = {3,7},ml = 1},
			 ["great light"] = {price =500,vocations = {3,7},ml = 0},
			 ["intense healing"] = {price =350,vocations = {3,7},ml = 2},
			 ["invisibility"] = {price =2000,vocations = {3,7},ml = 15},
			 ["light"] = {price =100,vocations = {3,7},ml = 0},
			 ["magic shield"] = {price =450,vocations = {3,7},ml = 3},
			 ["ultimate healing"] = {price =2000,vocations = {3,7},ml = 3},
			 ["light healing"] = {price =170,vocations = {3,7},ml = 1},			 
			 ["conjure food"] = {price =300,vocations = {3,7},ml = 1},
			 ["conjure explosive arrow"] = {price = 1000,vocations = {3,7},ml = 6},
			 ["fireball rune"] = {price = 1600,vocations = {3,7},ml = 3},
			 ["heavy magic missile rune"] = {price =1500,vocations = {3,7},ml = 4},
			 ["levitate"] = {price =500,vocations = {3,7},ml = 15},
			 ["magic rope"] = {price =200,vocations = {3,7},ml = 1}
			}
	local msg = msg:lower()

	if t[msg] then
		if isInArray(t[msg:lower()].vocations, getPlayerVocation(cid)) then
			if not getPlayerLearnedInstantSpell(cid, msg) then
				npcHandler:say("Do you wish to learn the spell ".. msg .." for the price of "..t[msg].price.." gold?", cid)
				compra = 1
				magia = msg			
			else
				npcHandler:say("You have already learned this spell.", cid)
			end
		else
			npcHandler:say(" teach spells only to Paladin.", cid)
		end

	elseif msgcontains(msg, "yes") and compra ~= nil then
		if not getPlayerLearnedInstantSpell(cid, msg) then
			if getPlayerMoney(cid) >= t[magia].price then
				if doPlayerRemoveMoney(cid, t[magia].price) then
					doPlayerLearnInstantSpell(cid, magia)
					doSendMagicEffect(getPlayerPosition(cid), 12)
					npcHandler:say("You have learned the spell called ".. magia .."!", cid)
					compra = nil
				end
			else
				npcHandler:say("You do not have "..t[magia].price.." gold to buy this spell!", cid)
			end
		else
			doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
			npcHandler:say("You have already learned this spell.", cid)
		end
		
	elseif msgcontains(msg, "no") and compra ~= nil then
		npcHandler:say("No problem, come back whenever you want to learn!", cid)
		compra = nil
	end
return TRUE
end
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())
