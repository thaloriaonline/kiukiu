function onUse(cid, item, frompos, item2, topos)
	if getPlayerStorageValue(cid, 49742) > 0 then
		doPlayerSendTextMessage(cid,22,"You already have this ability.")
		return true
	end
	if doPlayerRemoveItem(cid, 8068, 1) then
		setPlayerStorageValue(cid, 49742, 1)
		doPlayerSendTextMessage(cid,22,"You received the ability to convert gold.")
	end
	return true
end

--function onUse(cid, item, frompos, item2, topos)
-- local quantidadeGold = getPlayerItemCount(cid, 2148)
-- local quantidadePlatinum = getPlayerItemCount(cid, 2148)
--Gold Coins--
	-- if getPlayerItemCount(cid, 2148) >= 100 then 
		-- for i=1, quantidadeGold, 1 do
			-- if getPlayerItemCount(cid, 2148) < 100 then
				-- break
			-- else
				-- doPlayerRemoveItem(cid, 2148, 100)
				-- doPlayerAddItem(cid,2152,1)			
			-- end
		-- end	
	-- end
--Platinum Coins--
	-- if getPlayerItemCount(cid, 2152) >= 100 then 
		-- for i=1, quantidadePlatinum, 1 do
			-- if getPlayerItemCount(cid, 2152) < 100 then
				-- break
			-- else
				-- doPlayerRemoveItem(cid, 2152, 100)
				-- doPlayerAddItem(cid,2160,1)			
			-- end
		-- end
	-- end
	-- return true
-- end