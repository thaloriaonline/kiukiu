function onUse(cid, item, fromPosition, itemEx, toPosition)
npos = {x=toPosition.x, y=toPosition.y, z=toPosition.z, stackpos=1} 
dooritem = getThingfromPos(npos)

if(itemEx.actionid == 7815) then
		if(getPlayerStorageValue(cid, 250) == 3) then
			doSendMagicEffect(fromPosition, CONST_ME_SOUND_GREEN)
			setPlayerStorageValue(cid, 250, 4)
		end
	elseif(itemEx.uid == 3074) then
		if(getPlayerStorageValue(cid, 29) < 1) then
			doSetMonsterOutfit(cid, "bog raider", 5 * 1000)
			doSendMagicEffect(fromPosition, CONST_ME_SOUND_GREEN)
			setPlayerStorageValue(cid, 29, 1)
		end
	elseif dooritem.itemid == 1209 and dooritem.actionid == 44491 then
		doRemoveItem(dooritem.uid,1)	
		doCreateItem(1211,1,npos)
	end
	return true
end