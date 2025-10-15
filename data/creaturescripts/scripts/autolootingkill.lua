function onKill(cid, target)
    if not isMonster(target) or isSummon(target) then
        return true
    end

    local v = getMonsterInfo(getCreatureName(target))
    if v and v.lookCorpse ~= 0 and #v.loot > 0 then
        addEvent(doSetAutoLootCorpseAid, 0, cid, getThingPos(target), v.lookCorpse)
    end
    return true
end