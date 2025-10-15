function onUse(cid, item, frompos, item2, topos)
if item.actionid == 10055 then
	if getPlayerStorageValue(cid,798999) <= 0 then
		doPlayerSendTextMessage(cid,22,"You have found a Demon legs.")
		doPlayerAddItem(cid, 2495, 1)
		setPlayerStorageValue(cid,798999,1)
    else		
		doPlayerSendTextMessage(cid,22,"it's empty.")
	end
elseif item.actionid == 10056 then
	if getPlayerStorageValue(cid,798999) <= 0 then
		doPlayerSendTextMessage(cid,22,"You have found a Rainbow shield.")
		doPlayerAddItem(cid, 8169, 1)
		setPlayerStorageValue(cid,798999,1)
    else		
		doPlayerSendTextMessage(cid,22,"it's empty.")
	end	
elseif item.actionid == 10057 then
	if getPlayerStorageValue(cid,798999) <= 0 then
		doPlayerSendTextMessage(cid,22,"You have found a Thorn Spitter.")
		doPlayerAddItem(cid, 8524, 1)
		setPlayerStorageValue(cid,798999,1)
    else		
		doPlayerSendTextMessage(cid,22,"it's empty.")
	end
elseif item.actionid == 10058 then
	if getPlayerStorageValue(cid,798999) <= 0 then
		doPlayerSendTextMessage(cid,22,"You have found a Spellbook of Ancient Arcana.")
		doPlayerAddItem(cid, 5812, 1)
		setPlayerStorageValue(cid,798999,1)
    else		
		doPlayerSendTextMessage(cid,22,"it's empty.")
	end
end	
return true	
end	