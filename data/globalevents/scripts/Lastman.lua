local createpos = {x = 32365, y = 32239, z = 7} -- Every 2h where will the Teleport Appear
 local topos = {x = 32400, y = 32204, z = 7} -- Where will the Teleport take you
 local msg = "Last man standing event TP has now been closed! It will open again in 2 hours! All participants get Ready for a Fight!"
 local timetoclose = 120 -- in second

 local function remove()
 local tp = getTileItemById(createpos,1387).uid
 if tp ~= 0 then
 doRemoveItem(tp)
 doBroadcastMessage(msg)
 end
 end

 function onThink(interval)
 doCreateTeleport(1387, topos, createpos)
 doBroadcastMessage("Last man standing event TP is now open!\nCatch the teleport within "..timetoclose.." seconds! Teleport is Located in Events Room.")
 addEvent(remove,timetoclose*1000)
 return true
 end