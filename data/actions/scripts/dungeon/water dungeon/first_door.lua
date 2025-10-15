function onUse(cid, item, fromPosition, itemEx, toPosition)
    local areaFrom = {x = 31461, y = 31071, z = 14}
    local areaTo = {x = 31495, y = 31096, z = 14}
    local validMonsters = {
        ["Shark Predator(Easy)"] = true,
        ["Shark Predator(Medium)"] = true,
        ["Shark Predator(Hard)"] = true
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
        doSendMagicEffect(toPosition, CONST_ME_TELEPORT)
    end
    
    return true
end