function onUse(cid, item, fromPosition, itemEx, toPosition)
    local areaFrom = {x = 31712, y = 32582, z = 9}
    local areaTo = {x = 31735, y = 32603, z = 9}
    local validMonsters = {
        ["Blaze(Easy)"] = true,
        ["Blaze(Medium)"] = true,
        ["Blaze(Hard)"] = true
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
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You need to kill all monsters in the room.")
    else
        doTransformItem(item.uid, item.itemid + 1)
        doTeleportThing(cid, toPosition, true)
    end
    
    return true
end