local OPENED_HOLE = {294, 383, 469, 470, 482, 482, 485, 489, 430}
local OPENED_TRAP = {462}
local DOWN_LADDER = {369, 370, 408, 409, 427, 428, 3135, 3136, 5545, 5763}
local ROPE_SPOT = {384,418}
local POOLS = {2016, 2017, 2018, 2019, 2020, 2019, 2020, 2021, 2025, 2026, 2027}
local allowed_items_inway = {2016, 2017, 2018, 2019, 2020, 2021, 1903, 1904, 1905}
local controller = false

function onUse(cid, item, frompos, item2, topos)
    local newPos = {x = topos.x, y = topos.y, z = topos.z, stackpos = 0}
	
	
	if ((item2.itemid ~= item)) then
	  if ((not isInArray(POOLS, item2.itemid)) and (not controller)) then
		controller = false
	  else
		controller = true
	  end	
	
	  if ((not isInArray(ROPE_SPOT, item2.itemid)) and (not controller)) then
		controller = false
	  else
		controller = true
	  end
	
	  if ((not isInArray(OPENED_TRAP, item2.itemid)) and (not controller)) then
		controller = false
	  else
		controller = true
	  end
	
	  if ((not isInArray(OPENED_HOLE, item2.itemid)) and (not controller)) then
	 	controller = false
	  else
		controller = true
	  end
	  
	  if ((not isInArray(allowed_items_inway, item2.itemid)) and (not controller)) then
	 	controller = false
	  else
		controller = true
	  end
  end
  
	
	if not controller then
	  return false
	end  
	
    local groundItem = getThingfromPos(newPos)
    local blockingItem = getThingfromPos({x = topos.x, y = topos.y, z = topos.z, stackpos = 1})
	local blockingItem2 = getThingfromPos({x = topos.x, y = topos.y, z = topos.z, stackpos = 2})
    if(isInArray(ROPE_SPOT, groundItem.itemid) == TRUE) then
        newPos.y = newPos.y + 1
        newPos.z = newPos.z - 1		
		if((blockingItem.itemid > 0 and not isInArray(POOLS, blockingItem.itemid)) or isCreature(blockingItem.uid)) then
			doPlayerSendCancel(cid, "You cannot use this object.")
			
		else
			if(blockingItem2.itemid > 0 or isCreature(blockingItem.uid)) then
			doPlayerSendCancel(cid, "You cannot use this object.")	
				else		
				doTeleportThing(cid, newPos)
			end
		end		
    elseif(isInArray(OPENED_HOLE, groundItem.itemid) == TRUE or isInArray(OPENED_HOLE, item2.itemid) == TRUE or isInArray(OPENED_TRAP, groundItem.itemid) == TRUE or isInArray(DOWN_LADDER, groundItem.itemid) == TRUE) then
		newPos.y = newPos.y + 1
        local downPos = {x = topos.x, y = topos.y, z = topos.z + 1, stackpos = 255}
        local downItem = getThingfromPos(downPos)
        if(downItem.itemid > 0) then
            doTeleportThing(downItem.uid, newPos)
        else
            doPlayerSendCancel(cid, "You cannot use this object.")
        end
    end
    return true
end