function onUse(cid, item, frompos, item2, topos)
	
	-- if getPlayerStorageValue(cid, 49742) > 0 then	
	
		if item.itemid == 2148 and item.type < 100 then
			return false
		end
		
		if item.itemid == 2148 and item.type == 100 then
			if doRemoveItem(item.uid,100) then
				doPlayerAddItem(cid,2152,1)
				doPlayerSendTextMessage(cid,22,"You have changed 100 gold to 1 platinum coin")
			end
			
		elseif item.itemid == 2152 and item.type == 100 then
			if doRemoveItem(item.uid,100) then
				doPlayerAddItem(cid,2160,1)
				doPlayerSendTextMessage(cid,22,"You have changed 100 platinum to 1 crystal coin")
			end
			
		elseif item.itemid == 2160 then
			if doRemoveItem(item.uid,1) then
				doPlayerAddItem(cid,2152,100)
				doPlayerSendTextMessage(cid,22,"You have changed 1 crystal to 100 platinum coin")
			end
			
		elseif item.itemid == 2152 and item.type < 100 then
			if doRemoveItem(item.uid,1) then
				doPlayerAddItem(cid,2148,100)
				doPlayerSendTextMessage(cid,22,"You have changed 1 platinum to 100 gold coin")
			end
			
		end
	-- else
		-- doPlayerSendCancel(cid, "You cannot use this object.")
	-- end
	
	return true
end
