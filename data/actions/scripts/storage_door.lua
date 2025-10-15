function onUse(cid, item, frompos, item2, topos)
	if getPlayerStorageValue(cid,52200)  >= 1 and  item.actionid == 10538 then
		if (item.itemid == 1257) then
			doTransformItem(item.uid, item.itemid+1)
			topos = {x=topos.x, y=topos.y, z=topos.z}
			doTeleportThing(cid,topos)
			end
	elseif getPlayerStorageValue(cid,15200)  == 1 and  item.actionid == 10539 then
		if (item.itemid == 1255) then
			doTransformItem(item.uid, item.itemid+1)
			topos = {x=topos.x, y=topos.y, z=topos.z}
			doTeleportThing(cid,topos)
			end
	
	else 
		doPlayerSendTextMessage(cid,22,"You do not have permission to open this door.")
	end
return true
end












-- local cfg = {
	-- [action id]
	-- [10538] = {
		-- is_vertical = false, -- a porta é vertical? (false = horizontal)
		-- need_storage = {52200, 1}, -- storage e valor necessário
		-- fail_message = {"You need to speak to the Palimuth to gain access to this room..", MESSAGE_INFO_DESCR} -- mensagem caso não ter a storage
	-- },
	-- [10539] = {
		-- is_vertical = true,
		-- need_storage = {15200, 1},
		-- fail_message = {"You need to finish the waves in the arena to gain access to this room..", MESSAGE_INFO_DESCR}
	-- },
-- }


-- function onUse(cid, item, fromPosition, itemEx, toPosition)
	-- local t = cfg[item.actionid]
	-- if (not t) then
		-- return false
	-- end

	-- local storageValue = tonumber(getCreatureStorage(cid, t.need_storage[1])) or -1
	-- if (storageValue < t.need_storage[2]) then
		-- doPlayerSendTextMessage(cid, t.fail_message[2], t.fail_message[1])
		-- return true
	-- end

	-- if (t.is_vertical) then
		-- if (itemEx.itemid == 1255) then
			-- doTransformItem(itemEx.uid, itemEx.itemid+1)
			-- topos = {x=toPosition.x, y=toPosition.y, z=toPosition.z}
			-- doTeleportThing(cid,topos)
		-- end	
	-- else
		-- if (itemEx.itemid == 1257) then
			-- doTransformItem(itemEx.uid, itemEx.itemid+1)
			-- topos = {x=toPosition.x, y=toPosition.y, z=toPosition.z}
			-- doTeleportThing(cid,topos)
		-- end	
	-- end

	-- doTeleportThing(cid, destination, false)
	-- doSendMagicEffect(position, CONST_ME_TELEPORT)
	-- doSendMagicEffect(destination, CONST_ME_TELEPORT)
	-- return true
-- end
