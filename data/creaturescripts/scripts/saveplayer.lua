local config = { 
      saveInterval = 10 * 60,
      minSaveInterval = 4 * 60,
      maxSaveInterval = 9 * 60,
      storage = 1111
}

local function doSavePlayerAndHouse(cid)
    doPlayerSave(cid)
    doSaveHouse({getHouseByPlayerGUID(getPlayerGUID(cid))})
    return true
end

function saveRepeat(cid)
    if isPlayer(cid) then
        doSavePlayerAndHouse(cid)
        setPlayerStorageValue(cid, config.storage, addEvent(saveRepeat, config.saveInterval*1000, cid))
    end
    return true
end

function onLogin(cid)
    setPlayerStorageValue(cid, config.storage, addEvent(saveRepeat, math.random(config.minSaveInterval, config.maxSaveInterval) * 1000, cid))
    return true
end

function onLogout(cid)
    doSaveHouse({getHouseByPlayerGUID(getPlayerGUID(cid))})
    stopEvent(getPlayerStorageValue(cid, config.storage))
    return true
end