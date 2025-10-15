local maxStackpos = 255
local minStackpos = 1

local function doRemoveObject(Itempos)
	local removed = false
    for stack=-maxStackpos,minStackpos do
		Itempos.stackpos = stack*-1
		if Itempos.stackpos == 0 then break end
		local id = getThingfromPos(Itempos)
		if id.itemid > 0 and id.uid > 65535 and id.uid > 0 and not isCreature(id.uid) and not getTileInfo(Itempos).protection then
			if isMoveable(id.uid) then
				doRemoveItem(id.uid,-1)
				removed = true
			end
		end
	end

	if removed then	
	   doSendMagicEffect(Itempos, CONST_ME_BLOCKHIT)
	   return true
	else 
	   doSendMagicEffect(Itempos, CONST_ME_POFF)
	   return true
	end	
end

function onCastSpell(cid, var)
	local pos = variantToPosition(var)
	if(pos.x == CONTAINER_POSITION) then
		pos = getThingPos(cid)
	end

	if(pos.x ~= 0 and pos.y ~= 0) then
		return doRemoveObject(pos)
	end

	doPlayerSendDefaultCancel(cid, RETURNVALUE_NOTPOSSIBLE)
	doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
	return false
end