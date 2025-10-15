local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_ICEDAMAGE)
setCombatParam(combat, COMBAT_PARAM_EFFECT, 35)
setCombatParam(combat, COMBAT_PARAM_DISTANCEEFFECT, 18)

local area = createCombatArea(AREA_CIRCLE3X3)
setCombatArea(combat, area)

function onGetFormulaValues(cid, level, maglevel)
	min = -((level * 2) + (maglevel * 3)) * 0.35
	max = -((level * 2) + (maglevel * 3)) * 0.65
	return min, max
end

setCombatCallback(combat, CALLBACK_PARAM_LEVELMAGICVALUE, "onGetFormulaValues")

local strExausted = 222001
local tempo = 0

function onCastSpell(cid, var)
	local vocations = {2, 6}
		if isInArray(vocations, getPlayerVocation(cid)) then
			if getPlayerStorageValue(cid, strExausted) >= os.time() then
			   doPlayerSendCancel(cid, "You are exhausted.")
			   return doSendMagicEffect(getThingPos(cid), 2)
			 else
			   setPlayerStorageValue(cid, strExausted, tempo + os.time())
			   return doCombat(cid, combat, var)
			end
		else
       doPlayerSendCancel(cid, 'This rune is only useable on Druids.')
   end
end