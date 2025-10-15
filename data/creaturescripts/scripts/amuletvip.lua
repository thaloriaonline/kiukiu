function onDeath(cid, lastHitKiller, mostDamageKiller)
  if isPlayer(cid) then
    local skullType = getPlayerSkullType(cid)
    local necklace = getPlayerSlotItem(cid, CONST_SLOT_NECKLACE)
    if necklace.itemid == 8120 and skullType ~= SKULL_RED then
      doCreatureSetDropLoot(cid, false)
      doTransformItem(necklace.uid, 8725)
      return true
    end
  end
  return true
end