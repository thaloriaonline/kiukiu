function onUse(cid, item, frompos, item2, topos)
	local dapos = {x = 34119, y = 32234, z = 9, stackpos = 1}
	local prapos = {x = 34119, y = 32223, z = 9}
	
	if getGlobalStorageValue(cid,502536)  == 5 then		
		doTransformItem(item.uid, 1354)
		doSendMagicEffect(frompos,21)
		creature = getTopCreature(dapos)
		if isCreature(creature.uid) then
			doRemoveCreature(creature.uid)
		end
		doCreateMonster("Moloch", prapos)
		setGlobalStorageValue(502536, 6)
	else
		doSendMagicEffect(frompos, CONST_ME_POFF)
		doPlayerSendCancel(cid, "Nothing happened.")
	end
return true
end