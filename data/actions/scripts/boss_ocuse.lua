function onUse(cid, item, fromPosition, itemEx, toPosition, isHotkey)
	-- Arvore
	if (item.actionid == 13192) then
		if getGlobalStorageValue(251884) >= 1 then
			doPlayerSendCancel(cid, "Tree alredy used.")
			doSendMagicEffect(fromPosition, CONST_ME_POFF)
			return true
		else
			doSendMagicEffect(fromPosition, 12)
			doCreateMonster("Azrak Kormok", {x = 33071, y = 31922, z = 9})
			setGlobalStorageValue(251884, 1)
			doSendMagicEffect({x = 33071, y = 31922, z = 9}, 36)
		end
	end
	return true
end
