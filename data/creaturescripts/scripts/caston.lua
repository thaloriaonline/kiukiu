function onLogin(cid)
    local data = getPlayerSpectators(cid)
    if not data.broadcast then
        data.broadcast = true
        doPlayerSetSpectators(cid, data)
    end
    return true
end