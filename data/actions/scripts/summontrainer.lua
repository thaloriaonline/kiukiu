function onUse(cid, item, fromPosition, itemEx, toPosition)

          -----  Config  -----
       local MonsterName = "monk"
       local MaximoSummon = 1
         -----  Config  -----

       local summons = getCreatureSummons(cid)
       if(table.maxn(summons) < MaximoSummon) then -- no summons
	doConvinceCreature(cid, doCreateMonster(MonsterName, getCreaturePosition(cid)))
else
           for _, pid in ipairs(summons) do
               doRemoveCreature(pid)
           end
       end
return true
end