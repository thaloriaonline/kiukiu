function onUse(cid, item)
    if item.actionid == AUTOLOOTCORPSEAID and isCorpse(item.uid) then
        -- Remove a verificação de 'corpseowner'
        doPlayerAutoLoot(cid, item)
        if AUTOLOOTONLYONCE then
            -- Após o loot ser pego, remove o atributo para evitar autoloot múltiplo
            doItemEraseAttribute(item.uid, 'aid')
        end
        return false
    end
    return true
end


-- function onUse(cid, item)
    -- if item.actionid == AUTOLOOTCORPSEAID and isCorpse(item.uid) then
        -- local corpseowner = getItemAttribute(item.uid, 'corpseowner')
        -- if (corpseowner and getPlayerByGUID(corpseowner) == cid) or not corpseowner then
            -- doPlayerAutoLoot(cid, item)
            -- if AUTOLOOTONLYONCE then --- once corpse is opened it can't be auto looted anymore
                -- doItemEraseAttribute(item.uid, 'aid')
            -- end --- once corpse is opened it can't be auto looted anymore
        -- end
        -- return false
    -- end
    -- return true
-- end