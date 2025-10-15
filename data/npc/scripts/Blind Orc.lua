local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
local npcHandlerfocus = NPCHANDLER_CONVBEHAVIOR == CONVERSATION_DEFAULT and 0 or cid
NpcSystem.parseParameters(npcHandler)

npcHandler:setMessage(MESSAGE_FAREWELL, "Futchi.")

function onCreatureAppear(cid)                  npcHandler:onCreatureAppear(cid)                        end
function onCreatureDisappear(cid)               npcHandler:onCreatureDisappear(cid)                     end
function onCreatureSay(cid, type, msg)  npcHandler:onCreatureSay(cid, type, msg)        end
function onThink()                                              npcHandler:onThink()    end

local itemList = {
    [1] = { name = "charcha", id = 2385, price = 25 }, -- Sabre
    [2] = { name = "burka", id = 2406, price = 30 }, -- short sword
	[3] = { name = "burka bata", id = 2376, price = 85 }, -- sword
	[4] = { name = "hakhak", id = 2388, price = 85 }, -- hatchet
	[5] = { name = "aka bora", id = 2467, price = 25 }, -- Leather Armor
	[6] = { name = "tulak bora", id = 2484, price = 90 }, -- Studed Armor
	[7] = { name = "grofa", id = 2482, price = 60 }, -- studded helmet
	[8] = { name = "batuk", id = 2456, price = 400 }, -- bow
}

function UmarGreetCallback(cid)
    npcHandler:say("Ikem Charach maruk.", cid) 
	npcHandlerfocus = 0
 return 1
end
 
function UmarSayCallback (cid, type, msg)
	-- HI Greet
    if (msgcontains(msg:lower(),"charach") and (npcHandlerfocus == 0)) then
           npcHandler:greet(cid)
           UmarGreetCallback(cid)
    elseif (msgcontains(msg:lower(),'charach') and (npcHandlerfocus == 0)) then
           npcHandler:say("Ikem Charach maruk.", cid)
		   npcHandlerfocus = 1
		   
	-- BYE
	elseif msgcontains(msg:lower(),'futchi') then
           npcHandler:say("Futchi.")
           npcHandler:onFarewell(cid)
		   npcHandlerfocus = 0
	
	-- Offer
	elseif msgcontains(msg:lower(),'ikem goshak') then
           npcHandler:say("Ikem pashak porak, bata, dora. Ba goshak maruk?")
		   npcHandlerfocus = 1
		
	-- Buy Weapon
	elseif msgcontains(msg:lower(),'goshak porak') then
           npcHandler:say("Ikem pashak charcha, burka, burka bata, hakhak. Ba goshak maruk?")
		   npcHandlerfocus = 1
	
	-- Buy armor
	elseif msgcontains(msg:lower(),'goshak bata') then
           npcHandler:say("Ikem pashak aka bora, tulak bora, grofa. Ba goshak maruk?")
		   npcHandlerfocus = 1
		   
	-- Buy shield
	elseif msgcontains(msg:lower(),'goshak dora') then
           npcHandler:say("Ikem pashak donga. Ba goshak maruk?")
		   npcHandlerfocus = 1
		   
	-- Arrows Comprar
	elseif msgcontains(msg:lower(),'goshak pixo') then
		if (getPlayerMoney(cid) >= bpreco and getPlayerFreeCap(cid) >= 10) then	
			doPlayerRemoveMoney(cid, 30)
			doPlayerAddItem(cid, 2544, 10)
			npcHandler:say("Maruk rambo zambo!", cid)
		else
			npcHandler:say("Buta maruk klamuk!", cid)
		end
	-- BUY ITENS
	elseif msgcontains(msg:lower(), "goshak") then	
		for i = 1, #itemList, 1 do
			if msgcontains(msg:lower(), "goshak") and msgcontains(msg:lower(), itemList[i].name) then				
				bitem = itemList[i].id
				bnome = itemList[i].name	
				bpreco = itemList[i].price	
				bquantidade = nil	
				--Single					
				if bquantidade == nil and getPlayerMoney(cid) >= bpreco then	
					-- npcHandler:say("Want to buy '" .. bnome .. "' for " .. bpreco .. " gold coins?", cid)
					doPlayerRemoveMoney(cid, bpreco)
					doPlayerAddItem(cid, bitem, 1)
					npcHandler:say("Maruk rambo zambo!", cid)
					break
				elseif bquantidade == nil then
					npcHandler:say("Buta maruk klamuk!") 
					break
				end	 
				break
			end
		end
	end
    return 1
end

npcHandler:setCallback(CALLBACK_GREET, UmarGreetCallback)
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, UmarSayCallback)