function onUse(cid, item, frompos, itemEx, topos)
	if item.itemid == 3551 then -- ID da porta
		-- Porta perto do NPC
		if (item.actionid == 42357 and getPlayerStorageValue(cid,42351) == 1) then -- Verifica o Action da porta perto do NPC e se o Player comprou o acesso.
			doTransformItem(item.uid, item.itemid+1)
			toposit = {x=topos.x, y=topos.y, z=topos.z}
			doTeleportThing(cid,toposit)
			return true
		end
		
		-- porta de recompensa EASY
		if item.actionid == 42366 and getPlayerStorageValue(cid,42355) >= 1 then
			doTransformItem(item.uid, item.itemid+1)
			toposit = {x=topos.x, y=topos.y, z=topos.z}
			doTeleportThing(cid,toposit)
			return true
		-- porta de recompensa Medio
		elseif item.actionid == 42376 and getPlayerStorageValue(cid,42355) >= 2 then
			doTransformItem(item.uid, item.itemid+1)
			toposit = {x=topos.x, y=topos.y, z=topos.z}
			doTeleportThing(cid,toposit)
			return true
		-- porta de recompensa Hard
		elseif item.actionid == 42386 and getPlayerStorageValue(cid,42355) == 3 then
			doTransformItem(item.uid, item.itemid+1)
			toposit = {x=topos.x, y=topos.y, z=topos.z}
			doTeleportThing(cid,toposit)
			return true
		end
	end
	return FALSE
end

-- BACKUP PRA VER COMO VERIFICAR O LADO QUE O PLAYER ESTA E JOGAR PRO OUTRO
-- local cidPosition = getCreaturePosition(cid)
	-- if item.actionid ~= 42357 then
		-- if (item.actionid == 42366 and getPlayerStorageValue(cid,42355) >= 1) or (item.actionid == 42376 and getPlayerStorageValue(cid,42355) >= 2) or (item.actionid == 42386 and getPlayerStorageValue(cid,42355) == 3) then
			-- if cidPosition.x < toPosition.x then
				-- doTeleportThing(cid, {x=toPosition.x+1,y=toPosition.y,z=toPosition.z}, TRUE)
			-- else
				-- doTeleportThing(cid, {x=toPosition.x-1,y=toPosition.y,z=toPosition.z}, TRUE)
			-- end
			-- return TRUE
		-- else
			-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You can not enter room.")
			-- return TRUE
		-- end
	-- elseif (item.actionid == 42357 and getPlayerStorageValue(cid,42351) == 1) then
		-- if cidPosition.x < toPosition.x then
			-- doTeleportThing(cid, {x=toPosition.x+1,y=toPosition.y,z=toPosition.z}, TRUE)
		-- else
			-- doTeleportThing(cid, {x=toPosition.x-1,y=toPosition.y,z=toPosition.z}, TRUE)
		-- end
		-- return TRUE
	-- else
		-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You must pay first.")
		-- return TRUE
	-- end