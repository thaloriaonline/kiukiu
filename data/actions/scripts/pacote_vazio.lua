function onUse(cid, item, fromPosition, itemEx, toPosition)
	if toPosition.x == CONTAINER_POSITION then
		doPlayerSendCancel(cid, "You can only use this packet in house!")
		return 1
	end
	if (not getTileInfo(toPosition).house) then
		doPlayerSendCancel(cid, "You can only use this packet in house!")
		return 1
	end	
	if isContainer(itemEx.uid) == true then
		if getContainerSize(itemEx.uid) > 0 then 
			doPlayerSendCancel(cid, "Remove items from inside container for packing.")
			return 1	
		end	
	end
	if (getTileInfo(toPosition).house) then
		if (itemEx.itemid == 8175 or itemEx.itemid == 8176 or itemEx.itemid == 8177 or itemEx.itemid == 8178) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 8172)
			doSendMagicEffect(toPosition, CONST_ME_POFF)		
		elseif (itemEx.itemid == 8224 or itemEx.itemid == 8225) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 8190)
			doSendMagicEffect(toPosition, CONST_ME_POFF)		
		elseif (itemEx.itemid == 8226 or itemEx.itemid == 8227) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 8191)	
			doSendMagicEffect(toPosition, CONST_ME_POFF)				
		elseif (itemEx.itemid == 8242 or itemEx.itemid == 8243) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 8194)
			doSendMagicEffect(toPosition, CONST_ME_POFF)		
		elseif (itemEx.itemid == 8250 or itemEx.itemid == 8251) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 8197)
			doSendMagicEffect(toPosition, CONST_ME_POFF)		
		elseif (itemEx.itemid == 8252 or itemEx.itemid == 8253 or itemEx.itemid == 8254 or itemEx.itemid == 8255) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 8265)
			doSendMagicEffect(toPosition, CONST_ME_POFF)		
		elseif (itemEx.itemid == 8244 or itemEx.itemid == 8245 or itemEx.itemid == 8246 or itemEx.itemid == 8247) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 8195)
			doSendMagicEffect(toPosition, CONST_ME_POFF)		
		elseif (itemEx.itemid == 8248 or itemEx.itemid == 8249) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 8196)
			doSendMagicEffect(toPosition, CONST_ME_POFF)		
		elseif (itemEx.itemid == 8256) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 8266)
			doSendMagicEffect(toPosition, CONST_ME_POFF)		
		elseif (itemEx.itemid == 8287 or itemEx.itemid == 8288) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 8267)
			doSendMagicEffect(toPosition, CONST_ME_POFF)		
		elseif (itemEx.itemid == 8289 or itemEx.itemid == 8290) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 8268)
			doSendMagicEffect(toPosition, CONST_ME_POFF)		
		elseif (itemEx.itemid == 8291) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 8269)	
			doSendMagicEffect(toPosition, CONST_ME_POFF)		
		elseif (itemEx.itemid == 8292 or itemEx.itemid == 8293) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 8270)
			doSendMagicEffect(toPosition, CONST_ME_POFF)		
		elseif (itemEx.itemid == 8294) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 8271)
			doSendMagicEffect(toPosition, CONST_ME_POFF)		
		elseif (itemEx.itemid == 8295) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 8272)
			doSendMagicEffect(toPosition, CONST_ME_POFF)
			
		elseif (itemEx.itemid == 1750 or itemEx.itemid == 1751 or itemEx.itemid == 1752 or itemEx.itemid == 1753) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 3938)
			doSendMagicEffect(toPosition, CONST_ME_POFF)	

		elseif (itemEx.itemid == 1615) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 3910)
			doSendMagicEffect(toPosition, CONST_ME_POFF)
			
		elseif (itemEx.itemid == 1619) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 3912)
			doSendMagicEffect(toPosition, CONST_ME_POFF)
			
		elseif (itemEx.itemid == 1616) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 3911)
			doSendMagicEffect(toPosition, CONST_ME_POFF)
			
		elseif (itemEx.itemid == 1614) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 3909)
			doSendMagicEffect(toPosition, CONST_ME_POFF)
			
		elseif (itemEx.itemid == 2080 or itemEx.itemid == 2081 or itemEx.itemid == 2082 or itemEx.itemid == 2083) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 3926)
			doSendMagicEffect(toPosition, CONST_ME_POFF)
			
		elseif (itemEx.itemid == 1732 or itemEx.itemid == 1733 or itemEx.itemid == 1734 or itemEx.itemid == 1735) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 3934)
			doSendMagicEffect(toPosition, CONST_ME_POFF)
			
		elseif (itemEx.itemid == 1724 or itemEx.itemid == 1725 or itemEx.itemid == 1726 or itemEx.itemid == 1727) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 3932)
			doSendMagicEffect(toPosition, CONST_ME_POFF)
			
		elseif (itemEx.itemid == 1714 or itemEx.itemid == 1715 or itemEx.itemid == 1716 or itemEx.itemid == 1717) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 3921)
			doSendMagicEffect(toPosition, CONST_ME_POFF)
			
		elseif (itemEx.itemid == 1658 or itemEx.itemid == 1659 or itemEx.itemid == 1660 or itemEx.itemid == 1661) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 3902)
			doSendMagicEffect(toPosition, CONST_ME_POFF)
		
		elseif (itemEx.itemid == 1447 or itemEx.itemid == 1464 or itemEx.itemid == 1463 or itemEx.itemid == 1465) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 3930)
			doSendMagicEffect(toPosition, CONST_ME_POFF)
			
		elseif (itemEx.itemid == 1446 or itemEx.itemid == 1461 or itemEx.itemid == 1460 or itemEx.itemid == 1462) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 3925)
			doSendMagicEffect(toPosition, CONST_ME_POFF)
			
		elseif (itemEx.itemid == 2084 or itemEx.itemid == 2085) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 3917)
			doSendMagicEffect(toPosition, CONST_ME_POFF)
			
		elseif (itemEx.itemid == 1666 or itemEx.itemid == 1667 or itemEx.itemid == 1668 or itemEx.itemid == 1669) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 3903)
			doSendMagicEffect(toPosition, CONST_ME_POFF)
		
		elseif (itemEx.itemid == 1442 or itemEx.itemid == 1476 or itemEx.itemid == 1477 or itemEx.itemid == 1478) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 3916)
			doSendMagicEffect(toPosition, CONST_ME_POFF)
			
		elseif (itemEx.itemid == 1650 or itemEx.itemid == 1651 or itemEx.itemid == 1652 or itemEx.itemid == 1653) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 3901)
			doSendMagicEffect(toPosition, CONST_ME_POFF)
			
		elseif (itemEx.itemid == 1670 or itemEx.itemid == 1671 or itemEx.itemid == 1672 or itemEx.itemid == 1673) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 3904)
			doSendMagicEffect(toPosition, CONST_ME_POFF)
			
		elseif (itemEx.itemid == 2602) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 3908)
			doSendMagicEffect(toPosition, CONST_ME_POFF)
			
		elseif (itemEx.itemid == 1775) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 3935)
			doSendMagicEffect(toPosition, CONST_ME_POFF)
		
		elseif (itemEx.itemid == 1774) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 5086)
			doSendMagicEffect(toPosition, CONST_ME_POFF)
			
		elseif (itemEx.itemid == 2101) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 3929)
			doSendMagicEffect(toPosition, CONST_ME_POFF)
		
		elseif (itemEx.itemid == 2064 or itemEx.itemid == 2065) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 3937)
			doSendMagicEffect(toPosition, CONST_ME_POFF)
			
		elseif (itemEx.itemid == 2098) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 3927)
			doSendMagicEffect(toPosition, CONST_ME_POFF)
		
		elseif (itemEx.itemid == 2095) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 3918)
			doSendMagicEffect(toPosition, CONST_ME_POFF)
			
		elseif (itemEx.itemid == 2104) then
			doRemoveItem(itemEx.uid, 1)
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 3928)
			doSendMagicEffect(toPosition, CONST_ME_POFF)
			
		else
			doPlayerSendCancel(cid, "This item cannot be bundled.")
		end
	else
		doPlayerSendCancel(cid, "You can only use this packet in house!")
	end

	return TRUE
end