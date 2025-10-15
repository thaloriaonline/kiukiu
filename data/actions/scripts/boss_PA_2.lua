function onUse(cid, item, frompos, item2, topos)
	local dapos = {x = 34130, y = 32223, z = 9, stackpos = 1}
	local prapos = {x = 34119, y = 32223, z = 9}
	
	if getGlobalStorageValue(cid,502536)  == 3 then		
		doTransformItem(item.uid, 1354)
		doSendMagicEffect(frompos,21)
		creature = getTopCreature(dapos)
		if isCreature(creature.uid) then
			doRemoveCreature(creature.uid)
		end
		doCreateMonster("Zephyr", prapos)
		setGlobalStorageValue(502536, 4)
	else
		doSendMagicEffect(frompos, CONST_ME_POFF)
		doPlayerSendCancel(cid, "Nothing happened.")
	end
return true
end