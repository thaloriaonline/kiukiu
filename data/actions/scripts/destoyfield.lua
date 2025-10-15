function onUse(cid, item, frompos, itemEx, topos)  

local fields = {1487,1488,1489,1490,1491,1492,1493,1494,1495,1496,1500,1501,1502,1503,1504} -- o id dos fields que poderão ser apagados
local exhaust = 1.8 -- em segundos
local runa = 2261
	if getPlayerMagLevel(cid) >= 3 then 
      if isInArray(fields, itemEx.itemid )then 
	
         if getPlayerStorageValue(cid, "dfield") - os.time() < 1 then 
            doRemoveItem(itemEx.uid)
            doSendMagicEffect(topos, CONST_ME_POFF)
            setPlayerStorageValue(cid, "dfield", os.time() + exhaust)
			doChangeTypeItem(item.uid, item.type-1)
         else
             doPlayerSendCancel(cid,"You're exhausted.")
             doSendMagicEffect(frompos, CONST_ME_POFF)
         end
         return true
      end
	else
		doPlayerSendCancel(cid,"You do not have enough magic level.")	
		doSendMagicEffect(frompos, CONST_ME_POFF)
		return true
	end
      doPlayerSendCancel(cid,"Sorry, not possible.")
      doSendMagicEffect(frompos, CONST_ME_POFF)
    return true
end