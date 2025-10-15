local players = 0
local wallPos = {x = 32225, y = 32282, z = 9}
local wallId = 424
local ladder = 432

function onStepIn(cid, item, position, fromPosition)
   players = players + 1
   
    local wall = getTileItemById(wallPos, wallId)
	
    if players >= 1 and wall.uid > 0 then
        doRemoveItem(wall.uid, 1)
		doCreateItem(ladder, 1, wallPos)
    end
end

function onStepOut(cid, item, position, fromPosition)
    players = players - 1
	
	
    local ladderd = getTileItemById(wallPos, ladder)
	
    if players < 1 and ladderd.uid <= 0 then
		doRemoveItem(getTileItemById({x=32225, y=32282, z=9}, 432).uid, 1)
		doCreateItem(424,1,{x=32225, y=32282, z=9})		
		
    end
end