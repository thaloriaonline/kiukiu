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
			 ["cure poison"] = {price = 150,vocations = {4,8},ml = 2},
			 ["find person"] = {price = 80,vocations = {4,8},ml = 0},
			 ["great light"] = {price =500,vocations = {4,8},ml = 3},
			 ["light"] = {price =100,vocations = {4,8},ml = 0},
			 ["light healing"] = {price =170,vocations = {4,8},ml = 1},
			 ["berserk"] = {price = 2500,vocations = {4,8},ml = 5},
			 ["challenge"] = {price = 2000,vocations = {4,8},ml = 4},
			 ["haste"] = {price =600,vocations = {4,8},ml = 4},
			 ["levitate"] = {price =500,vocations = {4,8},ml = 3},
			 ["magic rope"] = {price =200,vocations = {4,8},ml = 1}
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
			npcHandler:say(" teach spells only to Knight.", cid)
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
