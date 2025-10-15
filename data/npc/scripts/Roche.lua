local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)

local keyresponde = 0  -- Initialize the keyresponde variable

function onCreatureAppear(cid)             npcHandler:onCreatureAppear(cid)             end
function onCreatureDisappear(cid)          npcHandler:onCreatureDisappear(cid)          end
function onCreatureSay(cid, type, msg)     npcHandler:onCreatureSay(cid, type, msg)     end
function onThink()                         npcHandler:onThink()                         end
function onPlayerEndTrade(cid)             npcHandler:onPlayerEndTrade(cid)             end
function onPlayerCloseChannel(cid)         npcHandler:onPlayerCloseChannel(cid)         end

-- OTServ event handling functions end

function creatureSayCallback(cid, type, msg)

    if not npcHandler:isFocused(cid) then
        return false
    end

    if msgcontains(msg:lower(), "hammer") or msgcontains(msg:lower(), "blacksmith hammer") or msgcontains(msg:lower(), "blacksmith") then
        npcHandler:say("The blacksmith's hammer I have for sale is simple, but functional. You can use it once, and I can sell it to you for 20,000 Gold. I hope you have good luck using it. I can also sell you {Mold} for your items.", cid)

    elseif msgcontains(msg:lower(), "mold") or msgcontains(msg:lower(), "molds") then
        npcHandler:say("The molds are used during the item refinement process, to shape the item into the form of the new item. I have many, if you'd like to know more, ask me about {types}.", cid)
		
	 elseif msgcontains(msg:lower(), "type") or msgcontains(msg:lower(), "types") then
        npcHandler:say("I sell {Sword Mold}, {Club Mold}, {Axe Mold}, {Crossbow Mold}, {Bow Mold}, {Helmet Mold}, {Armor Mold}, {Legs Mold}, {Shield Mold} and {Spellbook Mold},. The price for them is 50,000 Gold.", cid)
		
    end

    return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())
