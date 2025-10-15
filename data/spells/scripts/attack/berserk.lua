local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_HITAREA)
setCombatParam(combat, COMBAT_PARAM_USECHARGES, true)

local area = createCombatArea(AREA_SQUARE1X1)
setCombatArea(combat, area)

function onGetFormulaValues(cid, level, skill, attack, factor)
local skillTotal = (skill*0.4) + (attack*0.5) + (level*0.3) -- lvl 107 skill 80 atk 50 = 32+25+32 = 89 * 2.1 = 149    ----   56+32+30=108*3,8 = MIN = 275 - MAX = 373
return -(skillTotal * 3.1), -(skillTotal * 4.0) --3.5 is better, believe...
end

setCombatCallback(combat, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")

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









-- local combat = createCombatObject()
-- setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
-- setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_HITAREA)
-- setCombatFormula(combat, COMBAT_FORMULA_LEVELMAGIC, -0.8, -0, -1.4, 0)

-- local arr = {
-- {1, 1, 1},
-- {1, 3, 1},
-- {1, 1, 1}
-- }

-- local area = createCombatArea(arr)
-- setCombatArea(combat, area)

-- function onCastSpell(cid, var)
    -- if exhaustion.check(cid, 30030) then
	 -- doPlayerSendCancel(cid, "You are exhausted.")
     -- else
	-- exhaustion.set(cid, 30030, 1)
	-- return doCombat(cid, combat, var)
	-- end
-- end