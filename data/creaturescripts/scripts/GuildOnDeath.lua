function onPrepareDeath(cid, lastHitKiller, mostDamageKiller)  
  
  if not isPlayer(lastHitKiller[1]) then
    return true
  end
  
  if getCreatureSkullType(cid) > SKULL_GREEN then
    return true
  end	
  
  if getPlayerGuildId(cid) <= 0 and getPlayerGuildId(lastHitKiller[1]) <= 0 then
    return true
  end	
  
	-- local playerGuild = getPlayerGuildId(cid)
	-- local spectator = getSpectators(getCreaturePosition(cid), 8, 8, false)
	-- local guildPlayers = {}	

	-- if spectator and #spectator > 0 then
		-- for k, v in ipairs(spectator) do
			-- if getPlayerGuildId(v) == playerGuild then 
				-- table.insert(guildPlayers, v)
				-- contatodor = contador + v
				-- print(v)
			-- end
		-- end
	-- end

	-- if getPlayerGuildId(cid) <= 0 and #guildPlayers <= 2 then
		-- return true
	-- end
	
  local lvlKiller = getPlayerLevel(lastHitKiller[1])
  local	lvlTarget = getPlayerLevel(cid)
  
  local dif = tonumber((lvlKiller) / 3)    
  
  if ((lvlTarget) <= tonumber(dif) and getPlayerGuildId(cid) <= 0) then
    if doCreatureAddHealth(cid, getCreatureMaxHealth(cid) - getCreatureHealth(cid)) then
	  doCreatureAddHealth(cid, getCreatureMaxHealth(cid), 65535, 256, true)
	  doRemoveConditions(cid, false)
      doTeleportThing(cid, getTownTemplePosition(getPlayerTown(cid)))
	  doSendMagicEffect(getThingPos(cid), 10)
	  return false    
    end	
  end 
  return true
end  
