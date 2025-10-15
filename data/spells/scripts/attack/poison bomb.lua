local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_EARTHDAMAGE)
setCombatParam(combat, COMBAT_PARAM_DISTANCEEFFECT, CONST_ANI_POISON)
setCombatParam(combat, COMBAT_PARAM_CREATEITEM, 1490)

local area = createCombatArea(AREA_SQUARE1X1)
setCombatArea(combat, area)

local strExausted = 222001
local tempo = 0

function onCastSpell(cid, var)
    if getPlayerStorageValue(cid, strExausted) >= os.time() then
	   doPlayerSendCancel(cid, "You are exhausted.")
       return doSendMagicEffect(getThingPos(cid), 2)
     else
	   setPlayerStorageValue(cid, strExausted, tempo + os.time())
	   doRemoveCondition(cid, CONDITION_PARALYZE)
	   return doCombat(cid, combat, var)
	end
end

