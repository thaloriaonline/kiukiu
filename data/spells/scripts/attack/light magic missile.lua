local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TARGETCASTERORTOPMOST, 0)
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
setCombatParam(combat, COMBAT_PARAM_DISTANCEEFFECT, CONST_ANI_FIRE)
setCombatFormula(combat, COMBAT_FORMULA_LEVELMAGIC, -0.1, 0, -0.2, 0)

local strExausted = 222001
local tempo = 2

function onCastSpell(cid, var)
    if getPlayerStorageValue(cid, strExausted) >= os.time() then
	   doPlayerSendCancel(cid, "You are exhausted.")
       return doSendMagicEffect(getThingPos(cid), 2)
     else
	   setPlayerStorageValue(cid, strExausted, tempo + os.time())
	   return doCombat(cid, combat, var)
	end
end