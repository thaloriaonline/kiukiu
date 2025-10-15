local function isInvited(houseId, playerName)	
	if houseId == nil then
	  return false
	end  
	
	if playerName == nil then
	  return false
	end 
	
	if(string.find(string.lower(getHouseAccessList(houseId, 0x100)), playerName) or string.find(string.lower(getHouseAccessList(houseId, 0x101)), playerName)) then
		return true
	end

	return false
end

function onMoveItem(moveItem, frompos, position, cid)
    local house = tonumber(getTileInfo(position).house)
	local housetwo = tonumber(getTileInfo(frompos).house)
	
	if ((house == nil) and (housetwo == nil)) then
	  return true
	else  
	
	  if house ~= nil then
	    if ((getHouseByPlayerGUID(getPlayerGUID(cid)) == tonumber(house)) or (isInvited(house, string.lower(getCreatureName(cid))))) then
	       return true
	    else
	       doPlayerSendCancel(cid, "Sorry not possible.")
	       return false
	    end  
	  end	
	  
	  if housetwo ~= nil then
	    if ((getHouseByPlayerGUID(getPlayerGUID(cid)) == tonumber(housetwo)) or (isInvited(housetwo, string.lower(getCreatureName(cid))))) then
	       return true
	    else
	       doPlayerSendCancel(cid, "Sorry not possible.")
	       return false
	    end  
	  end	
  
	  if((getPlayerGroupId(cid) < 6) and (getTileInfo(position).house) and (getHouseOwner(getHouseFromPos(position)) ~= getPlayerGUID(cid)) and (not isInvited(getHouseFromPos(position), string.lower(getCreatureName(cid))))) then
		doPlayerSendCancel(cid, "You cannot throw there.")
	  else
		return true
	  end 
	end  
end