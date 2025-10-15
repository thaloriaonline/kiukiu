function onLogin(cid)
registerCreatureEvent(cid,"tiraoutfit")
local female = 258
local male = 267
local outfit = getCreatureOutfit(cid)
local lookType = outfit.lookType
if isPremium(cid) then
setPlayerStorageValue(cid, 9898, 1)
elseif getPlayerStorageValue(cid, 9898) == 1 and not isPremium(cid) then
if getPlayerSex(cid) == 0 then
	doCreatureChangeOutfit(cid, {lookType = female, lookHead = outfit.lookHead, lookBody = outfit.lookBody, lookLegs = outfit.lookLegs, lookFeet = outfit.lookFeet})
	else
	doCreatureChangeOutfit(cid, {lookType = male, lookHead = outfit.lookHead, lookBody = outfit.lookBody, lookLegs = outfit.lookLegs, lookFeet = outfit.lookFeet})
end
setPlayerStorageValue(cid, 9898, -1)
end
return TRUE
end