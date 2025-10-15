local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_EXPLOSIONAREA)
setCombatParam(combat, COMBAT_PARAM_DISTANCEEFFECT, CONST_ANI_FIRE)
-- setCombatFormula(combat, COMBAT_FORMULA_LEVELMAGIC, -0.6, 0, -1.1, 0)

local area = createCombatArea(AREA_CROSS1X1)
setCombatArea(combat, area)

-- Adicinei esse trecho

function onGetFormulaValues(cid, level, skill, attack, factor)
	if (getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8) then
		local skillTotal = (skill*0.6) + (level*0.4) -- 72 + 5 = 192 lvl 50 skill 80 22
		return -(skillTotal * 2.5), -(skillTotal * 3.3) --3.5 is better, believe...
	else
		local skillTotal = (skill*0.6) + (level*0.4) -- 72 + 5 = 192 lvl 50 skill 80 22
		return -(skillTotal * 1.8), -(skillTotal * 2.5) --3.5 is better, believe...
	end
end


setCombatCallback(combat, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")

-- Até aqui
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
