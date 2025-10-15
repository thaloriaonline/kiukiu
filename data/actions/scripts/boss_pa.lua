function onUse(cid, item, fromPosition, itemEx, toPosition, isHotkey)
	doTransformItem(getThingFromPos({x = 33420, y = 32405, z = 6, stackpos = 1}).uid, 1355)
	doTransformItem(getThingFromPos({x = 33424, y = 32409, z = 6, stackpos = 1}).uid, 1355)
	doTransformItem(getThingFromPos({x = 33420, y = 32413, z = 6, stackpos = 1}).uid, 1355)
	doTransformItem(getThingFromPos({x = 33416, y = 32409, z = 6, stackpos = 1}).uid, 1355)
	return BossPA:onUse(cid, item, fromPosition, itemEx, toPosition, isHotkey)
end
