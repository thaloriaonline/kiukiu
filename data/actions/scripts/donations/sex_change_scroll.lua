function onUse(cid, item, itemEx, toPosition)

local outfitf = {lookType = 136 , lookHead =  getCreatureOutfit(cid).lookHead, lookBody =  getCreatureOutfit(cid).lookBody, lookLegs =  getCreatureOutfit(cid).lookLegs, lookFeet =  getCreatureOutfit(cid).lookFeet}
local outfitm = {lookType = 128 , lookHead =  getCreatureOutfit(cid).lookHead, lookBody =  getCreatureOutfit(cid).lookBody, lookLegs =  getCreatureOutfit(cid).lookLegs, lookFeet =  getCreatureOutfit(cid).lookFeet}

 
local pos = getCreaturePosition(cid)
if (getTilePzInfo(getPlayerPosition(cid)) == TRUE) then
if (getPlayerSex(cid) == 1) then
doCreatureChangeOutfit(cid, outfitf)
doRemoveItem(item.uid, 1)
doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "YOU NEED TO LOG IN AGAIN TO CHANGE YOUR CHARACTER'S GENDER!")
doPlayerSetSex(cid, 0)
else
doCreatureChangeOutfit(cid, outfitm)
doRemoveItem(item.uid, 1)
doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "YOU NEED TO LOG IN AGAIN TO CHANGE YOUR CHARACTER'S GENDER.")
doPlayerSetSex(cid, 1)

end
else
doPlayerSendTextMessage(cid, 22, "You can only use this item inside protection zone!")
end
return true
end