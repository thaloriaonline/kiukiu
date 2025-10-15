local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_MAGIC_BLUE)
setCombatParam(combat, COMBAT_PARAM_AGGRESSIVE, false)

local condition = createConditionObject(CONDITION_LIGHT)
setConditionParam(condition, CONDITION_PARAM_LIGHT_LEVEL, 8)
setConditionParam(condition, CONDITION_PARAM_LIGHT_COLOR, 215)
setConditionParam(condition, CONDITION_PARAM_TICKS, (11 * 60 + 35) * 1000)
setCombatCondition(combat, condition)

local strExausted = 222001
local tempo = 0

function onCastSpell(cid, var)
    if getPlayerStorageValue(cid, strExausted) >= os.time() then
	   doPlayerSendCancel(cid, "You are exhausted.")
       return doSendMagicEffect(getThingPos(cid), 2)
     else
	   setPlayerStorageValue(cid, strExausted, tempo + os.time())
	   return doCombat(cid, combat, var)
	end
end
