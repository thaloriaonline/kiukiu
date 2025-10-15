local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)

function onCreatureAppear(cid)			npcHandler:onCreatureAppear(cid)			end
function onCreatureDisappear(cid)		npcHandler:onCreatureDisappear(cid)			end
function onCreatureSay(cid, type, msg)	npcHandler:onCreatureSay(cid, type, msg)	end
function onThink()						npcHandler:onThink()						end

function creatureSayCallback(cid, type, msg)
	-- Place all your code in here. Remember that hi, bye and all that stuff is already handled by the npcsystem, so you do not have to take care of that yourself.
	if not npcHandler:isFocused(cid) then
		return false
	end

		if (msgcontains(msg:lower(), 'hello') or msgcontains(msg:lower(), 'hi')) then
			npcHandler:say('Welcome '.. getPlayerName(cid) ..', student of the arcane arts. I teach the fiercest spells available.', cid)
			talk_state = 1
		elseif (getPlayerStorageValue(cid,6664) == 1 and getPlayerStorageValue(cid,6665) ~= 1) and msgcontains(msg:lower(), 'yenny the gentle') then
            npcHandler:say("Ah, Yenny the Gentle was one of the founders of the druid order called Crunor's Caress, that has been originated in her hometown Carlin.", cid)
			talk_state = 2
		elseif (getPlayerStorageValue(cid,6664) == 1 and getPlayerStorageValue(cid,6665) ~= 1) and (msgcontains(msg:lower(), 'crunors caress') and talk_state == 2) then
            npcHandler:say("A quite undruidic order of druids they were, as far as we know. I have no more enlightening knowledge about them though.", cid)
			setPlayerStorageValue(cid,6665,1)
			talk_state = 0
		elseif msgcontains(msg:lower(), 'no') and (talk_state >= 1 and talk_state <= 3) then
			npcHandler:say('Good Bye. '.. getPlayerName(cid) ..'!')
			talk_state = 0
		elseif msgcontains(msg:lower(), 'ferumbras') or msgcontains(msg:lower(), 'hat') then
        npcHandler:say('I cannot believe my eyes. You retrieved this hat from Ferumbras remains? That is incredible. If you give it to me, I will grant you the right to wear this hat as addon. What do you say?', cid)
        talk_state = 5
		elseif msgcontains(msg:lower(), 'yes') and talk_state == 5 then
			if (getPlayerItemCount(cid, 5806) <= 0) then
					npcHandler:say('Hey'.. getPlayerName(cid) ..', Are you making a joke? First you give me the hat, and then I reward you. Next time, come back with him.', cid)
					talk_state = 0
			elseif (getPlayerStorageValue(cid,8470010) >= 1) then
					npcHandler:say('You already have this addon, I cant buy another hat.')
					talk_State = 0
            elseif getPlayerItemCount(cid, 5806) >= 1 then
                    npcHandler:say('I bow to you '.. getPlayerName(cid) ..', and hereby grant you the right to wear Ferumbras hat as accessory. Congratulations!', cid)
						if doPlayerRemoveItem(cid, 5806, 1) then -- Remove o Ferumbras Hat
							doPlayerAddItem(cid, 8587, 3) -- Mage Outfit Doll
							doPlayerAddItem(cid, 8588, 3) -- Summoner Outfit Doll
							setPlayerStorageValue(cid,8470010, 3)
							talk_State = 0
						end
					
					-- if getPlayerSex(cid) == 0 then
                    -- doPlayerRemoveItem(cid, 5806, 1)
					-- setPlayerStorageValue(cid,8470010, 3)
					-- doPlayerAddOutfit(cid,501, 3)
                    -- talk_state = 0
					
					-- elseif getPlayerSex(cid) == 1 then
					-- doPlayerRemoveItem(cid, 5806, 1)
					-- setPlayerStorageValue(cid,8470010, 3)
					-- doPlayerAddOutfit(cid,496, 3)					
                    -- talk_state = 0
					-- end
                end
            
            end		
	-- Place all your code in here. Remember that hi, bye and all that stuff is already handled by the npcsystem, so you do not have to take care of that yourself.
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())
npcHandler:addModule(FocusModule:new())