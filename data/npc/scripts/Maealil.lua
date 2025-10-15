local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)

-- OTServ event handling functions start
function onCreatureAppear(cid)              npcHandler:onCreatureAppear(cid) end
function onCreatureDisappear(cid)             npcHandler:onCreatureDisappear(cid) end
function onCreatureSay(cid, type, msg)     npcHandler:onCreatureSay(cid, type, msg)

	if not npcHandler:isFocused(cid) then
		return false
	end

	if msgcontains(msg, 'heal') then
		if hasCondition(cid, CONDITION_FIRE) == TRUE then
			npcHandler:say('You are burning. I will help you.')
			doRemoveCondition(cid, CONDITION_FIRE)
			doSendMagicEffect(getCreaturePosition(cid), 14)
		elseif hasCondition(cid, CONDITION_POISON) == TRUE then
			npcHandler:say('You are poisoned. I will help you.')
			doRemoveCondition(cid, CONDITION_POISON)
			doSendMagicEffect(getCreaturePosition(cid), 13)
		elseif getCreatureHealth(cid) < 65 then
			npcHandler:say('You are looking really bad. Let me heal your wounds.')
			doCreatureAddHealth(cid, 65 - getCreatureHealth(cid))
			doSendMagicEffect(getCreaturePosition(cid), 12)
		else
			npcHandler:say('You aren\'t looking really bad, ' .. getCreatureName(cid) .. '. I can only help in cases of real emergencies. Raise your health simply by eating food.')
		end
		return TRUE
	end
	
	local t = {
			["antidote rune"] = {price = 600, vocations = {2, 6}, ml = 5},
			["chameleon rune"] = {price = 1300, vocations = {2, 6}, ml = 11},
			["convince creature rune"] = {price = 800, vocations = {2, 6}, ml = 10},
			["destroy field rune"] = {price = 700, vocations = {2, 6, 3, 7}, ml = 6},
			["energy field rune"] = {price = 700, vocations = {2, 6, 3, 7}, ml = 5},
			["energy wall rune"] = {price = 2500, vocations = {2, 6}, ml = 7},
			["explosion rune"] = {price = 1800, vocations = {2, 6, 3, 7}, ml = 5},
			["fire field rune"] = {price = 500, vocations = {2, 6, 3, 7}, ml = 3},
			["fire wall rune"] = {price = 2000, vocations = {2, 6, 3, 7}, ml = 7},
			["fireball rune"] = {price = 800, vocations = {2, 6, 3, 7}, ml = 3},
			["fire bomb rune"] = {price = 1500, vocations = {2, 6, 3, 7}, ml = 9},
			["heavy magic missile rune"] = {price = 1500, vocations = {2, 6, 3, 7}, ml = 3},
			["intense healing rune"] = {price = 600, vocations = {2, 6, 3, 7}, ml = 4},
			["great fireball rune"] = {price = 1200, vocations = {2, 6, 3, 7}, ml = 9},
			["light magic missile rune"] = {price = 500, vocations = {2, 6, 3, 7}, ml = 1},
			["poison field rune"] = {price = 300, vocations = {2, 6, 3, 7}, ml = 2},
			["poison wall rune"] = {price = 1600, vocations = {2, 6, 3, 7}, ml = 11},
			["ultimate healing rune"] = {price = 1500, vocations = {2, 6, 3, 7}, ml = 11},
			["conjure food"] = {price = 300, vocations = {2, 6, 3, 7}, ml = 1000},
			["cure poison"] = {price = 150, vocations = {2, 6, 3, 7}, ml = 1000},
			["creature illusion"] = {price = 1000, vocations = {2, 6}, ml = 10},
			["find person"] = {price = 80, vocations = {2, 6, 3, 7}, ml = 1000},
			["great light"] = {price = 500, vocations = {2, 6, 3, 7}, ml = 0},
			["intense healing"] = {price = 350, vocations = {2, 6, 3, 7}, ml = 1000},
			["invisibility"] = {price = 2000, vocations = {2, 6, 3, 7}, ml = 15},
			["light"] = {price = 100, vocations = {2, 6, 3, 7}, ml = 0},
			["light healing"] = {price = 170, vocations = {2, 6, 3, 7}, ml = 1000},
			["magic shield"] = {price = 450, vocations = {2, 6, 3, 7}, ml = 1000},
			["summon creature"] = {price = 2000, vocations = {2, 6}, ml = 16},
			["ultimate healing"] = {price = 1000, vocations = {2, 6, 3, 7}, ml = 8},
			["conjure arrow"] = {price = 450, vocations = {2, 6, 3, 7}, ml = 2},
			["conjure poisoned arrow"] = {price = 700, vocations = {2, 6, 3, 7}, ml = 3}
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
			npcHandler:say(" teach spells only to Knight or Paladin.", cid)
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
function onThink()                         npcHandler:onThink() end
-- OTServ event handling functions end
npcHandler:addModule(FocusModule:new())

