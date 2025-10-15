function onStepIn(cid, item, position, fromPosition)
local rockPos = {x = 32023, y = 32728, z = 9}
    if isPlayer(cid) and item.actionid == 52334 then
	doTeleportThing(cid,rockPos)
    end
end