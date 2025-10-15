local players = 0
local wallPos = {x = 32692, y = 32102, z = 10}
local wallId = 1036

function onStepIn(cid, item, position, fromPosition)
   players = players + 1
    local wall = getTileItemById(wallPos, wallId)
	
    if players >= 1 and wall.uid > 0 then
        doRemoveItem(wall.uid, 1)
    end
end

function onStepOut(cid, item, position, fromPosition)
    players = players - 1
    local wall = getTileItemById(wallPos, wallId)
	
    if players < 1 and wall.uid <= 0 then
        doCreateItem(wallId, 1, wallPos)
    end
end