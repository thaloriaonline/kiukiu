 local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)
local talkState = {}

function onCreatureAppear(cid)    npcHandler:onCreatureAppear(cid)   end
function onCreatureDisappear(cid)   npcHandler:onCreatureDisappear(cid)   end
function onCreatureSay(cid, type, msg)   npcHandler:onCreatureSay(cid, type, msg)  end
function onThink()     npcHandler:onThink()     end


function creatureSayCallback(cid, type, msg)

    if(not npcHandler:isFocused(cid)) then
         return false
    end
    local talkUser = NPCHANDLER_CONVBEHAVIOR == CONVERSATION_DEFAULT and 0 or cid
	
	if candys == 0 or candys == nil and msgcontains(msg:lower(), 'present') then
		npcHandler:say("I was coming to the city of Thais, and something hit me, when I looked I saw that it was a person just like me but all in black and with a demonic look...", cid)
		npcHandler:say("He stole my Magical Gift Bag, and without it I can't create new gifts, and so we won't have Christmas this year...", cid, 3000)
		npcHandler:say("I followed him to Vega, and saw him entering a dark cave and locking himself inside a secret room. I can craft the key to this room but I need to eat 25 Candy Canes to get the magic to craft it...", cid, 6000)
		npcHandler:say("On the way I enchanted some monsters to drop Candy Canes in case anyone can help me... If you bring it I'll give you the Magical Santa Key... To face Dark Noel and recover my Magical Bag of Gifts...", cid, 9000)
		npcHandler:say("Bring me 25 Candy Canes and I'll give you the key!!!", cid, 12000)
		candys = 1
		setPlayerStorageValue(cid, 151151, 1)
		
	elseif (candys ~= nil and candys == 1) and msgcontains(msg:lower(), 'present') or (msgcontains(msg:lower(), 'candy') or msgcontains(msg:lower(), 'candys')) then
		npcHandler:say("You brought me 25 Candy Canes?", cid)
		trouxe = 1
		setPlayerStorageValue(cid, 151151, 1)
		
	elseif (trouxe ~= nil and trouxe == 1) and msgcontains(msg:lower(), 'no') then
		npcHandler:say("Ho Ho Ho... Keep looking, and come back when you have all 25 Candy Canes.", cid)
		trouxe = 0
	
	elseif (trouxe ~= nil and trouxe == 1) and msgcontains(msg:lower(), 'yes') then
		if getPlayerItemCount(cid, 2688) >= 25 then
			npcHandler:say("Ho Ho Ho... Here is the Magical Santa Key, now go to VEGA and defeat Dark Noel and bring me my Magic Gift Bag, I will give you a good gift.", cid)
			if doPlayerRemoveItem(cid, 2688, 25) then
				doPlayerAddItem(cid, 8525, 1)
			end
		else
			npcHandler:say("You don't have 25 candy canes.", cid)
		end		
		trouxe = 0
		
	elseif (trouxe ~= nil and trouxe == 1) and msgcontains(msg:lower(), 'yes') and getPlayerItemCount(cid, 2688) < 25 then
		npcHandler:say("Ho Ho Ho... Ho Ho Ho... You still don't have 25 candy canes.", cid)
		trouxe = 0
	
	elseif (msgcontains(msg:lower(), 'bag') or msgcontains(msg:lower(), 'magical') or msgcontains(msg:lower(), 'reward')) then	
		if getPlayerItemCount(cid, 8526) >= 1 then
			if doPlayerRemoveItem(cid, 8526, 1) then
				local chance = math.random(1, 100)
				if chance >= 98 then
					doPlayerAddItem(cid, 8534, 1)
				elseif chance >= 71 and chance < 98 then
					doPlayerAddItem(cid, 8533, 1)
				elseif chance < 70 then
					doPlayerAddItem(cid, 8535, 1)
				end
				npcHandler:say("Ho Ho Ho... Thanks so much for your help, and here's your present... Merry Christmas!!!", cid)			
			end
		else
			npcHandler:say("I can only give you a gift if you bring me my Magical Bag of Gifts.", cid)
		end
	
	elseif (candys ~= nil and candys == 1) and getPlayerItemCount(cid, 8526) < 1 and (msgcontains(msg:lower(), 'bag') or msgcontains(msg:lower(), 'magical') or msgcontains(msg:lower(), 'reward')) then	
		npcHandler:say("Ho Ho Ho... Sorry but I can only create a new gift if you bring me the magic bag as a gift.", cid)
	
	end

     return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())
