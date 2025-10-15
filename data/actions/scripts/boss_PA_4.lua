function onUse(cid, item, frompos, item2, topos)
	local dapos = {x = 34108, y = 32223, z = 9, stackpos = 1}
	local prapos = {x = 34119, y = 32223, z = 9}
	
	if getGlobalStorageValue(cid,502536)  == 7 then		
		doTransformItem(item.uid, 1354)
		doSendMagicEffect(frompos,21)
		creature = getTopCreature(dapos)
		if isCreature(creature.uid) then
			doRemoveCreature(creature.uid)
		end
		doCreateMonster("Nefertum", prapos)
		setGlobalStorageValue(502536, 8)
	else
		doSendMagicEffect(frompos, CONST_ME_POFF)
		doPlayerSendCancel(cid, "Nothing happened.")
	end
return true
end