local function doSavePlayerAndHouse(cid)
    if isPlayer(cid) then
        doPlayerSave(cid, true)

        local house = getHouseByPlayerGUID(getPlayerGUID(cid))
        if house then
            doSaveHouse(house)
        end
    end
    return true
end

function onLogout(cid)
    doSavePlayerAndHouse()
    return true
end