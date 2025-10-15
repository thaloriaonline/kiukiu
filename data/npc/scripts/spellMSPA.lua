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
			["destroy field rune"] = {price = 1575, vocations = {1, 5}, ml = 6},
			["energy field rune"] = {price = 1575, vocations = {1, 5}, ml = 5},
			["energy wall rune"] = {price = 5625, vocations = {1, 5}, ml = 18},
			["explosion rune"] = {price = 4050, vocations = {1, 5}, ml = 12},
			["fire field rune"] = {price = 1125, vocations = {1, 5}, ml = 3},
			["fire wall rune"] = {price = 4500, vocations = {1, 5}, ml = 13},
			["fireball rune"] = {price = 1800, vocations = {1, 5}, ml = 5},
			["fire bomb rune"] = {price = 3375, vocations = {1, 5}, ml = 9},
			["heavy magic missile rune"] = {price = 3375, vocations = {1, 5}, ml = 3},
			["great fireball rune"] = {price = 2700, vocations = {1, 5}, ml = 9},
			["light magic missile rune"] = {price = 1125, vocations = {1, 5}, ml = 1},
			["poison field rune"] = {price = 675, vocations = {1, 5}, ml = 2},
			["poison wall rune"] = {price = 3600, vocations = {1, 5}, ml = 11},
			["sudden death rune"] = {price = 6750, vocations = {1, 5}, ml = 25},
			["cure poison"] = {price = 337, vocations = {1, 5}, ml = 2},
			["creature illusion"] = {price = 2250, vocations = {1, 5}, ml = 10},
			["energy beam"] = {price = 2250, vocations = {1, 5}, ml = 10},
			["energy wave"] = {price = 5625, vocations = {1, 5}, ml = 20},
			["find person"] = {price = 90, vocations = {1, 5}, ml = 0},
			["fire wave"] = {price = 1913, vocations = {1, 5}, ml = 7},
			["great energy beam"] = {price = 4050, vocations = {1, 5}, ml = 14},
			["great light"] = {price = 1125, vocations = {1, 5}, ml = 3},
			["intense healing"] = {price = 787, vocations = {1, 5}, ml = 2},
			["invisibility"] = {price = 4500, vocations = {1, 5}, ml = 15},
			["light"] = {price = 225, vocations = {1, 5}, ml = 0},
			["light healing"] = {price = 382, vocations = {1, 5}, ml = 1},
			["magic shield"] = {price = 1013, vocations = {1, 5}, ml = 1},
			["summon creature"] = {price = 4500, vocations = {1, 5}, ml = 16},
			["ultimate healing"] = {price = 2250, vocations = {1, 5}, ml = 8},
			["enchant staff"] = {price = 4950, vocations = {1, 5}, ml = 22},
			["animate dead rune"] = {price = 2700, vocations = {1, 5}, ml = 7},
			["disintegrate rune"] = {price = 2025, vocations = {1, 5}, ml = 8},
			["energy bomb rune"] = {price = 5063, vocations = {1, 5}, ml = 18},
			["magic wall rune"] = {price = 4725, vocations = {1, 5}, ml = 14},
			["soulfire rune"] = {price = 4050, vocations = {1, 5}, ml = 13},
			["envenom rune"] = {price = 2250, vocations = {1, 5}, ml = 3},
			["cancel invisibility"] = {price = 3600, vocations = {1, 5}, ml = 12},
			["energy strike"] = {price = 1800, vocations = {1, 5}, ml = 3},
			["flame strike"] = {price = 1800, vocations = {1, 5}, ml = 3},
			["force strike"] = {price = 1350, vocations = {1, 5}, ml = 2},
			["haste"] = {price = 1350, vocations = {1, 5}, ml = 4},
			["levitate"] = {price = 1125, vocations = {1, 5}, ml = 3},
			["magic rope"] = {price = 450, vocations = {1, 5}, ml = 1},
			["strong haste"] = {price = 2925, vocations = {1, 5}, ml = 8},
			["ultimate explosion"] = {price = 18000, vocations = {1, 5}, ml = 40},
			["ultimate light"] = {price = 3600, vocations = {1, 5}, ml = 12}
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
			npcHandler:say(" teach spells only to Sorcerer.", cid)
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
