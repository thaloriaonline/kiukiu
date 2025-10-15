function onUse(cid, item, fromPosition, itemEx, toPosition)
	if item.actionid >= 42361 and item.actionid <= 42365 and getPlayerStorageValue(cid, 42361) ~= 1 then
		local reward = 0
		
			
		if item.actionid == 42361 then
			reward = doCreateItemEx(1990,1) -- present
			doAddContainerItem(reward, 8535, 1) -- christmas souvenir
			doAddContainerItem(reward, 2687, 100) -- 100x cookies 
			doAddContainerItem(reward, 2114, 1) -- pig bank OK
			doSendMagicEffect(getCreaturePosition(cid), 38)
			doSendMagicEffect(getCreaturePosition(cid), 21)
		elseif item.actionid == 42362 then
			reward = doCreateItemEx(5420,1) -- Orcish Maul
			doSendMagicEffect(getCreaturePosition(cid), 38)
			doSendMagicEffect(getCreaturePosition(cid), 21)
		elseif item.actionid == 42363 then
			reward = doCreateItemEx(5421,1) -- Headchopper,
			doSendMagicEffect(getCreaturePosition(cid), 38)
			doSendMagicEffect(getCreaturePosition(cid), 21)
		elseif item.actionid == 42364 then
			reward = doCreateItemEx(5416,1) -- Blacksteel Sword
			doSendMagicEffect(getCreaturePosition(cid), 38)
			doSendMagicEffect(getCreaturePosition(cid), 21)
		elseif item.actionid == 42365 then
			reward = doCreateItemEx(1988,1) -- Backpack
			doAddContainerItem(reward, 2543, 100) -- 100x Bolt
			doAddContainerItem(reward, 2546, 100) -- 100x burst arrows
			doSendMagicEffect(getCreaturePosition(cid), 38)
			doSendMagicEffect(getCreaturePosition(cid), 21)
		end
		if doPlayerAddItemEx(cid, reward, 0) == RETURNVALUE_NOERROR then
			doPlayerSendTextMessage(cid,MESSAGE_INFO_DESCR,'You found ' .. getItemName(getThing(reward).uid) .. '.')
			setPlayerStorageValue(cid, 42361, 1)
		else
			doPlayerSendTextMessage(cid,MESSAGE_INFO_DESCR,'You do not have enought capacity or place in backpack.')
		end
	elseif item.actionid >= 42371 and item.actionid <= 42375 and getPlayerStorageValue(cid, 42371) ~= 1 then
		local reward = 0
		if item.actionid == 42371 then
			reward = doCreateItemEx(1990,1) -- present
			doAddContainerItem(reward, 8533, 1) -- christmas gift
			doAddContainerItem(reward, 2687, 100) -- 100x cookies
			doAddContainerItem(reward, 2114, 1) -- pig bank OK
			doSendMagicEffect(getCreaturePosition(cid), 38)
			doSendMagicEffect(getCreaturePosition(cid), 21)
		elseif item.actionid == 42372 then
			reward = doCreateItemEx(5422,1) -- Cranial Basher
			doSendMagicEffect(getCreaturePosition(cid), 38)
			doSendMagicEffect(getCreaturePosition(cid), 21)
		elseif item.actionid == 42373 then
			reward = doCreateItemEx(5418,1) -- Heroic Axe
			doSendMagicEffect(getCreaturePosition(cid), 38)
			doSendMagicEffect(getCreaturePosition(cid), 21)
		elseif item.actionid == 42374 then
			reward = doCreateItemEx(5417,1) -- Mystic Blade
			doSendMagicEffect(getCreaturePosition(cid), 38)
			doSendMagicEffect(getCreaturePosition(cid), 21)
		elseif item.actionid == 42375 then
			reward = doCreateItemEx(8676,1) -- Pirate Backpack
			doAddContainerItem(reward, 2546, 100) -- 100 Burst Arrow
			doAddContainerItem(reward, 2547, 100) -- 100 Power Bolt
			doAddContainerItem(reward, 2547, 100) -- 100 Power Bolt
			doAddContainerItem(reward, 2311, 50) -- 50x HMM
			doAddContainerItem(reward, 2304, 50) -- 50x GFB
			doSendMagicEffect(getCreaturePosition(cid), 38)
			doSendMagicEffect(getCreaturePosition(cid), 21)
		end
		if doPlayerAddItemEx(cid, reward, 0) == RETURNVALUE_NOERROR then
			doPlayerSendTextMessage(cid,MESSAGE_INFO_DESCR,'You found ' .. getItemName(getThing(reward).uid) .. '.')
			setPlayerStorageValue(cid, 42371, 1)
		else
			doPlayerSendTextMessage(cid,MESSAGE_INFO_DESCR,'You do not have enought capacity or place in backpack.')
		end
	elseif item.actionid >= 42381 and item.actionid <= 42385 and getPlayerStorageValue(cid, 42381) ~= 1 then
		local reward = 0
		if item.actionid == 42381 then
			reward = doCreateItemEx(1990,1) -- Present
			doAddContainerItem(reward, 2112, 1) -- Teddy Bear
			doAddContainerItem(reward, 8534, 1) -- big christmas present
			doAddContainerItem(reward, 2687, 100) -- 100x cookies
			doAddContainerItem(reward, 2114, 1) -- pig bank OK
			doSendMagicEffect(getCreaturePosition(cid), 38)
			doSendMagicEffect(getCreaturePosition(cid), 21)
		elseif item.actionid == 42382 then
			reward = doCreateItemEx(5423,1) -- Blessed Sceptre
			doSendMagicEffect(getCreaturePosition(cid), 38)
			doSendMagicEffect(getCreaturePosition(cid), 21)
		elseif item.actionid == 42383 then
			reward = doCreateItemEx(5424,1) -- Royal Axe
			doSendMagicEffect(getCreaturePosition(cid), 38)
			doSendMagicEffect(getCreaturePosition(cid), 21)
		elseif item.actionid == 42384 then
			reward = doCreateItemEx(5419,1) -- The Justice Seeker
			doSendMagicEffect(getCreaturePosition(cid), 38)
			doSendMagicEffect(getCreaturePosition(cid), 21)
		elseif item.actionid == 42385 then
			reward = doCreateItemEx(5786,1) -- backpack of sky
			doAddContainerItem(reward, 2273, 50) -- 50x UH
			doAddContainerItem(reward, 2268, 50) -- 50x SD
			doAddContainerItem(reward, 8170, 100) -- 100x Infernal Bolt
			doSendMagicEffect(getCreaturePosition(cid), 38)
			doSendMagicEffect(getCreaturePosition(cid), 21)
		end
		if doPlayerAddItemEx(cid, reward, 0) == RETURNVALUE_NOERROR then
			doPlayerSendTextMessage(cid,MESSAGE_INFO_DESCR,'You found ' .. getItemName(getThing(reward).uid) .. '.')
			setPlayerStorageValue(cid, 42381, 1)
		else
			doPlayerSendTextMessage(cid,MESSAGE_INFO_DESCR,'You do not have enought capacity or place in backpack.')
		end
	else
		doSendMagicEffect(getCreaturePosition(cid), 2)
		doPlayerSendTextMessage(cid,22,"it's empty.")		
	end
	return TRUE
end