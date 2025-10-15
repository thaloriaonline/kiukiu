function onStepIn(cid, item, position, fromPosition)
local rockPos = {x = 32916, y = 32072, z = 12}
    if isPlayer(cid) and item.actionid == 52333 then
	doTeleportThing(cid,rockPos)
    end
end