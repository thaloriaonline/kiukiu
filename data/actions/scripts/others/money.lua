function onUse(cid, item, frompos, item2, topos)
--Gold Coins--
   	if getPlayerItemCount(cid, 2148) == 100 then
	doPlayerRemoveItem(cid,2148,100)
   	doPlayerAddItem(cid,2152,1)

--Platinum Coin--	
	elseif getPlayerItemCount(cid, 2152) == 100 then
	doPlayerRemoveItem(cid,2152,100)
   	doPlayerAddItem(cid,2160,1)
	elseif getPlayerItemCount(cid, 2152) <= 99 then
	doPlayerRemoveItem(cid,2152,1)
   	doPlayerAddItem(cid,2148,100)
	
--Crystal Coin--
	elseif getPlayerItemCount(cid, 2160) <= 100 then
	doPlayerRemoveItem(cid,2160,1)
   	doPlayerAddItem(cid,2152,100)
	end	
return true
end