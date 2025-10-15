-- local rp = {3, 7} -- Paladin
-- local rppos = {x = 32641, y = 32114, z = 9} -- local para onde sera teleportado
local fora = {x = 32641, y = 32141, z = 11} -- local para onde sera teleportado

local ms = {1, 5} -- Sorcerer
-- local ed = {2, 6} -- Druid
-- local ek = {4, 8} -- Knight

local mspos = {x = 32659, y = 32105, z = 9} -- local para onde sera teleportado
-- local edpos = {x = 32644, y = 32104, z = 9} -- local para onde sera teleportado
-- local ekpos = {x = 32676, y = 32088, z = 9} -- local para onde sera teleportado

function onStepIn(cid, player, position, FromPosition)
	-- if item.uid == 44455 then
		if isInArray(ms, getPlayerVocation(cid)) then
			doTeleportThing(cid, mspos)
		else	
			doTeleportThing(cid, fora)
		end
	-- end
	-- if item.uid == 44456 then
		-- if isInArray(ed, getPlayerVocation(cid)) then
			-- doTeleportThing(cid, edpos)
		-- else	
			-- doTeleportThing(cid, fora)
		-- end
	-- end	
	-- if isInArray(rp, getPlayerVocation(cid)) then
		-- doTeleportThing(cid, rppos)
	-- else	
		-- doTeleportThing(cid, fora)
	-- end	
	
	-- if item.uid == 44458 then
		-- if isInArray(ek, getPlayerVocation(cid)) then
			-- doTeleportThing(cid, ekpos)
		-- else	
			-- doTeleportThing(cid, fora)
		-- end
	-- end	
return true
end