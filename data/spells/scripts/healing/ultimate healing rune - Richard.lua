local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_HEALING)
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_MAGIC_BLUE)
setCombatParam(combat, COMBAT_PARAM_AGGRESSIVE, false)
setCombatParam(combat, COMBAT_PARAM_DISPEL, CONDITION_PARALYZE)

function onGetFormulaValues(cid, level, maglevel)
	min = (level * 2 + maglevel * 3) * 2.4
	max = (level * 2 + maglevel * 3) * 2.8

	if min < 250 then
		min = 250
	end
	return min, max
end

local function onTarget(cid, pos)
    local getPos = pos
    print("a2")
    getPos.stackpos = STACKPOS_TOP_MOVEABLE_ITEM_OR_CREATURE
    print("a3")
   local topStack = getThingFromPos(getPos)
    print("a4")
    if isPlayer(topStack.uid) then
        print("a5")
        doSendMagicEffect(getPos, CONST_ME_MAGIC_BLUE)
        print("a6")
        return doCombat(topStack.uid, combat)
    end
    print("a7")
end

function onCastSpell(cid, var)
    print("a1")
    return onTarget(cid, var)
end

setCombatCallback(combat, CALLBACK_PARAM_TARGETTILE, "onGetFormulaValues")