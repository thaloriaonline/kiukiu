function onUse(cid, item, fromPosition, itemEx, toPosition)
    local areaFrom = {x = 34065, y = 32228, z = 9}
    local areaTo = {x = 34081, y = 32245, z = 9}
    local validMonsters = {
        ["Dark Azrak Kormok"] = true
    }

    local monstersFound = false
    for x = areaFrom.x, areaTo.x do
        for y = areaFrom.y, areaTo.y do
            local pos = {x = x, y = y, z = areaFrom.z, stackpos = 253}
            local creature = getTopCreature(pos).uid
            if creature > 0 and isMonster(creature) and not getCreatureMaster(creature) and validMonsters[getCreatureName(creature)] then
                monstersFound = true
                break
            end
        end
        if monstersFound then break end
    end

    if monstersFound then
        doSendMagicEffect(getThingPos(cid), CONST_ME_POFF)
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You need to kill Dark Azrak Kormok.")
    else
        doTransformItem(item.uid, item.itemid + 1)
        doTeleportThing(cid, toPosition, true)
    end
    
    return true
end