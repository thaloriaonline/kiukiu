function onUse(cid, item, frompos, item2, topos)
    local premiumDays = {
        [8796] = {days = 7, effect = 12, message = "7"},
        [8797] = {days = 15, effect = 12, message = "15"},
        [8510] = {days = 30, effect = 12, message = "30"},
        [8511] = {days = 90, effect = 14, message = "90"},
        [8512] = {days = 180, effect = 14, message = "180"},
        [8795] = {days = 365, effect = 13, message = "365"}
    }
    
    local premiumInfo = premiumDays[item.itemid]
    
    if not premiumInfo then
        return false
    end

    if getTilePzInfo(getPlayerPosition(cid)) then
        if doRemoveItem(item.uid, 1) then
            doSendMagicEffect(frompos, premiumInfo.effect)
            doPlayerAddPremiumDays(cid, premiumInfo.days)
            doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You have received " .. premiumInfo.message .. " premium days. You need to log in again to activate your premium days.")
        end
    else
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "You can only use this item inside a protection zone!")
        doSendMagicEffect(frompos, CONST_ME_POFF)
    end
    
    return true
end
