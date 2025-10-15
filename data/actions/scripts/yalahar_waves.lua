function onUse(cid, item, fromPosition, itemEx, toPosition)
	if (YalaharWaves:isRunning()) then
		doPlayerSendCancel(cid, "The waves have already been activated.")
		doSendMagicEffect(getThingPosition(cid), CONST_ME_POFF)
		return true
	end

	if (not YalaharWaves:start()) then
		doPlayerSendCancel(cid, "Unable to start waves.")
		doSendMagicEffect(getThingPosition(cid), CONST_ME_POFF)
		return true
	end
	return true
end
