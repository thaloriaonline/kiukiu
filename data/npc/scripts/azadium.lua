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


function creatureSayCallback(cid, type, msg)
	
	local falkortoken = 8538
	
	if not npcHandler:isFocused(cid) then
	return false
	end


	if msgcontains(msg:lower(), "offer") then			
		npcHandler:say("I sell Boss Key for 25000 gold. Buy his {Rare Items} for Gold.", cid)
	elseif (msgcontains(msg:lower(), "rare") or msgcontains(msg:lower(), "rare items")) then		 
		npcHandler:say("I buy {Titans Crossbow}, {Bow of Relic}, {Basher Hammer}, {Claymore Sword}, {Skull Chopper Axe}.", cid)	
	end
return true
end


npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())