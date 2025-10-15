local maxStackpos = 255
local minStackpos = 1

function chekcStackItem(Itempos)
    for stack=1, maxStackpos do
        Itempos.stackpos = stack
        local thing = getThingFromPosition(Itempos)
        if thing.itemid == 2579 and not isCreature(thing.uid) then
            if isMovable(thing.uid) then
                doTransformItem(thing.uid, thing.itemid - 1)
            end
        end
    end
end


function onStepIn(cid, item, pos)
	if item.itemid ~= 2579 then 
		return false 
	end	

	chekcStackItem(pos)

	if (getTilePzInfo(pos) == FALSE) then
		if ((isPlayer(cid) == FALSE)) then
			doTargetCombatHealth(0, cid, COMBAT_PHYSICALDAMAGE, -10, -30, CONST_ME_NONE)
		end
	end
	doTransformItem(item.uid, item.itemid - 1)
	return true
end