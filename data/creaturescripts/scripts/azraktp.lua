local tpId = 1387
local tps = {
        ["Azrak Kormok"] = {pos = {x = 33072, y = 31920, z = 9}, toPos = {x = 33096, y = 31923, z = 9}, time = 30},
}
 
function removeTp(tp)
        local t = getTileItemById(tp.pos, tpId)
        if t then
                doRemoveItem(t.uid, 1)
                doSendMagicEffect(tp.pos, CONST_ME_POFF)
        end
end
 
function onDeath(cid)
        local tp = tps[getCreatureName(cid)]
        if tp then
                doCreateTeleport(tpId, tp.toPos, tp.pos)
				doSendMagicEffect(tp.pos, 37)
                doCreatureSay(cid, "The teleport will disappear in "..tp.time.." seconds.", TALKTYPE_ORANGE_1)
                addEvent(removeTp, tp.time*1000, tp)
        end
        return TRUE
end