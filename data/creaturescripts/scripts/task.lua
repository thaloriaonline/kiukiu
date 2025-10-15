function onKill(cid, target, damage, flags)
    local result = Task.getMonster(0, getCreatureName((target)))  
    local task   = {}

    if not result then
      return true
    end 

    task = json.decode(result)  
    
    if(getPlayerStorageValue(cid, task[1].strQuant) <= 0) then 
      return true
    end 
    
    if ((getPlayerStorageValue(cid, task[1].strStart) < getPlayerStorageValue(cid, task[1].strQuant))) then
        if getPlayerStorageValue(cid, task[1].strStart) <= 0 then 
            setPlayerStorageValue(cid, task[1].strStart, 1)
        else 
            setPlayerStorageValue(cid, task[1].strStart, getPlayerStorageValue(cid, task[1].strStart) + 1)  
        end    
		
		
		
		local party = getPlayerParty(cid)
		if party then
			for _, pid in ipairs(getPartyMembers(party)) do
					if cid ~= pid then
						if ((getPlayerStorageValue(pid, task[1].strStart) < getPlayerStorageValue(pid, task[1].strQuant))) then
							if isOnScreen(getCreaturePosition(target), getCreaturePosition(pid)) then
								contagem = getPlayerStorageValue(pid, task[1].strQuant)
	 
								if (contagem == -1) then contagem = 1 end
									if not tonumber(contagem) then return true end
	 
									if getPlayerStorageValue(pid, task[1].strStart) >= 1 then 
										setPlayerStorageValue(pid, task[1].strStart, getPlayerStorageValue(pid, task[1].strStart) + 1)  
										doPlayerSendTextMessage(pid, MESSAGE_EVENT_ADVANCE, "[Task-System] Defeated ["..getPlayerStorageValue(pid, task[1].strStart).."/"..getPlayerStorageValue(pid, task[1].strQuant).."] - "..getCreatureName((target))..' Task')
									end	
							end
					end
			end
		end
	end
		
		
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "[Task-System] Defeated ["..getPlayerStorageValue(cid, task[1].strStart).."/"..getPlayerStorageValue(cid, task[1].strQuant).."] - "..getCreatureName((target))..' Task')
    end        
  
    if ((getPlayerStorageValue(cid, task[1].strStart) >= getPlayerStorageValue(cid, task[1].strQuant))) then
        local result = json.decode(Task.calculateTask(0, getCreatureName((target)), getPlayerStorageValue(cid, task[1].strStart)))
        setPlayerStorageValue(cid, task[1].strStart, -1)
        setPlayerStorageValue(cid, task[1].strQuant, -1)
        doPlayerAddMoney(cid, result[1].gold)
        doPlayerAddExperience(cid, result[1].exp)
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "[Task-System] Congratulations you completed the task of "..getCreatureName((target)).. '')
        return true
    end 
    return true
  end
  
  function isOnScreen(position, comparePosition)
	if math.abs(position.y - comparePosition.y) > 6 or math.abs(position.x - comparePosition.x) > 7 or position.z ~= comparePosition.z then
		return false 
	end
	return true
end