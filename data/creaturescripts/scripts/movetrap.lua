local function getItemId(item)
    if type(item) == "number" then
        return item
    end
    
    return 0
end

local function setItemId(item, itemId)
    local itemPos = {x = item.x, y = item.y, z = item.z}
    doRemoveItem(item.uid)
    doCreateItem(itemId, 1, itemPos)
end

function onMoveItem(moveitem, frompos, topos, cid)
    local trapId = 2579 -- ID da armadilha aberta
    local trapClosedId = 2578 -- ID da armadilha fechada
    local isTrapMoved = getItemId(moveitem) == trapId and frompos ~= topos and topos.x ~= 0
    
    if not isTrapMoved then
        return true
    end
    
    setItemId(moveitem, trapClosedId)
    doPlayerSendCancel(cid, "Sorry not possible.")
    
    return false
end
