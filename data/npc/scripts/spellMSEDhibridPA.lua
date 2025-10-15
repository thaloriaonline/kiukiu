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
			["antidote rune"] = {price = 600, vocations = {2, 6}, ml = 5},
			["avalanche rune"] = {price = 1200, vocations = {2, 6}, ml = 9},
			["chameleon rune"] = {price = 1300, vocations = {2, 6}, ml = 11},
			["convince creature rune"] = {price = 800, vocations = {2, 6}, ml = 10},
			["destroy field rune"] = {price = 700, vocations = {2, 6, 1, 5}, ml = 6},
			["energy field rune"] = {price = 700, vocations = {2, 6, 1, 5}, ml = 5},
			["energy wall rune"] = {price = 2500, vocations = {2, 6}, ml = 7},
			["explosion rune"] = {price = 1800, vocations = {2, 6}, ml = 5},
			["fire field rune"] = {price = 500, vocations = {2, 6, 1, 5}, ml = 3},
			["fire wall rune"] = {price = 2000, vocations = {2, 6, 1, 5}, ml = 7},
			["fireball rune"] = {price = 800, vocations = {2, 6, 1, 5}, ml = 3},
			["fire bomb rune"] = {price = 1500, vocations = {2, 6}, ml = 9},
			["heavy magic missile rune"] = {price = 1500, vocations = {2, 6, 1, 5}, ml = 3},
			["intense healing rune"] = {price = 600, vocations = {2, 6}, ml = 4},
			["great fireball rune"] = {price = 1200, vocations = {2, 6}, ml = 9},
			["light magic missile rune"] = {price = 500, vocations = {2, 6, 1, 5}, ml = 1},
			["poison field rune"] = {price = 300, vocations = {2, 6, 1, 5}, ml = 2},
			["poison wall rune"] = {price = 1600, vocations = {2, 6, 1, 5}, ml = 11},
			["ultimate healing rune"] = {price = 1500, vocations = {2, 6, 1, 5}, ml = 11},
			["conjure food"] = {price = 300, vocations = {2, 6}, ml = 1},
			["cure poison"] = {price = 150, vocations = {2, 6, 1, 5}, ml = 1},
			["creature illusion"] = {price = 1000, vocations = {2, 6}, ml = 10},
			["find person"] = {price = 80, vocations = {2, 6, 1, 5}, ml = 1},
			["great light"] = {price = 500, vocations = {2, 6, 1, 5}, ml = 3},
			["intense healing"] = {price = 350, vocations = {2, 6}, ml = 1},
			["invisibility"] = {price = 2000, vocations = {2, 6}, ml = 15},
			["light"] = {price = 100, vocations = {2, 6, 1, 5}, ml = 1},
			["light healing"] = {price = 170, vocations = {2, 6, 1, 5}, ml = 1},
			["magic shield"] = {price = 450, vocations = {2, 6, 1, 5}, ml = 1},
			["summon creature"] = {price = 2000, vocations = {2, 6}, ml = 16},
			["ultimate healing"] = {price = 1000, vocations = {2, 6, 1, 5}, ml = 8},
			["animate dead rune"] = {price = 1200, vocations = {2, 6}, ml = 7},
			["disintegrate rune"] = {price = 900, vocations = {2, 6}, ml = 8},
			["paralyze rune"] = {price = 1900, vocations = {2, 6}, ml = 35},
			["soulfire rune"] = {price = 1800, vocations = {2, 6}, ml = 13},
			["envenom rune"] = {price = 1000, vocations = {2, 6, 1, 5}, ml = 3},
			["poison bomb rune"] = {price = 1000, vocations = {2, 6}, ml = 8},
			["energy strike"] = {price = 800, vocations = {2, 6, 1, 5}, ml = 3},
			["flame strike"] = {price = 800, vocations = {2, 6, 1, 5}, ml = 3},
			["force strike"] = {price = 600, vocations = {2, 6, 1, 5}, ml = 2},
			["haste"] = {price = 1300, vocations = {2, 6, 1, 5}, ml = 4},
			["heal friend"] = {price = 800, vocations = {2, 6, 1, 5}, ml = 7},
			["levitate"] = {price = 500, vocations = {2, 6, 1, 5}, ml = 3},
			["magic rope"] = {price = 200, vocations = {2, 6, 1, 5}, ml = 1},
			["mass healing"] = {price = 2200, vocations = {2, 6}, ml = 19},
			["poison storm"] = {price = 6000, vocations = {2, 6}, ml = 28},
			["strong haste"] = {price = 1300, vocations = {2, 6, 1, 5}, ml = 8},
			["ultimate light"] = {price = 3600, vocations = {1, 5}, ml = 12},
			["wild growth"] = {price = 2000, vocations = {2, 6}, ml = 13},
			["undead legion"] = {price = 2000, vocations = {2, 6}, ml = 15},
			["energy wave"] = {price = 5625, vocations = {1, 5}, ml = 20},
			["find person"] = {price = 90, vocations = {1, 5}, ml = 0},
			["fire wave"] = {price = 1913, vocations = {1, 5}, ml = 7},
			["great energy beam"] = {price = 4050, vocations = {1, 5}, ml = 14},
			["enchant staff"] = {price = 4950, vocations = {1, 5}, ml = 22},
			["energy bomb rune"] = {price = 5063, vocations = {1, 5}, ml = 18},
			["magic wall rune"] = {price = 4725, vocations = {1, 5}, ml = 14},
			["light heal friend"] = {price = 400, vocations = {2, 6}, ml = 2},
			["ultimate explosion"] = {price = 18000, vocations = {1, 5}, ml = 40}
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
			npcHandler:say(" teach spells only to Sorcerer e Druid.", cid)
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
