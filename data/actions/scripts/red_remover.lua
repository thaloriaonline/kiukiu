function onUse(cid, item) 
    
    if not getTileInfo(getThingPos(cid)).protection then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE,"You cannot remove your red skull outside the protection zone.")
    	return true
   	end
	
	if battle == true and getCreatureCondition(cid, CONDITION_INFIGHT) == TRUE then
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_DEFAULT, "You cannot remove red skull with battle.")
            return TRUE
        end
        if getCreatureSkullType(cid) == SKULL_RED then
                        -- db.executeQuery("UPDATE `killers` SET `unjustified` = 0 WHERE `id` IN (SELECT `kill_id` FROM `player_killers` WHERE `player_id` = " .. getPlayerGUID(cid) .. ")")
                        doCreatureSetSkullType(cid,0)
                        doPlayerSendTextMessage(cid, 27, "This item removes your red skull. But your Frags continue, if you exceed the limits (Daily, Weekly, Monthly) you can still be banned for killing too many players. Use the !frags command to view your frags.")
                        doSendMagicEffect(getPlayerPosition(cid), CONST_ME_MAGIC_RED)
                        doPlayerSetSkullEnd(cid, 0, getPlayerSkullType(cid))
                        doPlayerRemoveItem(cid,moeda,COST)
                        doSendMagicEffect(getPlayerPosition(cid), effect)
						doRemoveItem(item.uid, 1)
                        doRemoveCreature(cid)
              
        else
                doPlayerSendCancel(cid, "You are not red skull.")
        end
    return true
end


		


-- function onUse(cid, item, frompos, item2, topos)
	-- local playerSkull = getCreatureSkullType(cid)
	-- local skulls = {SKULL_RED, SKULL_BLACK}
	-- if isInArray(skulls, playerSkull) then
		-- doCreatureSetSkullType(cid, 0)
		-- doRemoveItem(item.uid, 1)
		-- db.executeQuery("UPDATE `players` SET `skulltime` = 0")
		-- doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Your skull has been removed!! But your Frags continue, if you exceed the limits (Daily, Weekly, Monthly) you can still be banned for killing too many players. Use the !frags command to view your frags.")
	-- else
		-- doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You need to be red skull to use this item.")
	-- end
	-- return true
-- end 