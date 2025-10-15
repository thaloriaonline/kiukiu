function onUse(cid, item, frompos, item2, topos)
	if item.actionid==65241 then
		newpos = {x=32508, y=32176, z=14}
		doTeleportThing(cid,newpos)
		return true
	end
end