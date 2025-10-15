-- NOTE: This needs update acccording to potions.lua!
local config = {
	removeOnUse = "no",
	usableOnTarget = "no", -- can be used on target? (fe. healing friend)
	range = -1,
	realAnimation = "yes", -- make text effect visible only for players in range 1x1
	flask = 2006,
	splash = 7
}

config.removeOnUse = getBooleanFromString(config.removeOnUse)
config.usableOnTarget = getBooleanFromString(config.usableOnTarget)
config.realAnimation = getBooleanFromString(config.realAnimation)

local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_MAGIC_BLUE)
setCombatParam(combat, COMBAT_PARAM_TARGETCASTERORTOPMOST, true)
setCombatParam(combat, COMBAT_PARAM_AGGRESSIVE, false)

function onUse(cid, item, fromPosition, itemEx, toPosition)
	-- -- SE meu alvo não for um player ou Se não estiver configurado para usar no outro player OU se o alvo não for um player.
	if(not isPlayer(itemEx.uid) or (not config.usableOnTarget and cid ~= itemEx.uid)) then
		-- -- Verifica se o ID da poça no chão que esta configurado em CONFIG Slpash é menor que 1. Isso funciona para não cair poça no chao.
		if(config.splash < 1) then
			return true
		end
		-- -- Se a posição que eu for usar for um CONTAINER, Salva a posição do ITEM que cliquei na variavel toPosition. Cria a poça (POOL), com id do Splash (no caso 7 mana) na posição que eu usar e remove o item.
		if(toPosition.x == CONTAINER_POSITION) then
			toPosition = getThingPosition(item.uid)
		end

		doDecayItem(doCreateItem(POOL, config.splash, toPosition))
		doRemoveItem(item.uid, 1)
		-- -- so verifica se não tem flask configurado ou se esta configurado para não remover o pote
		if(not config.flask or config.removeOnUse) then
			return true
		end
		-- -- Aqui verifica se voce usar direto do Chao, ai ele quando voce usa ele cria o flask vazio pra sua bp ou pro proprio sqm do chao caso nao tenha espaço na bp.
		if(fromPosition.x ~= CONTAINER_POSITION) then
			doCreateItem(config.flask,0, fromPosition)
		else
			doPlayerAddItem(cid, config.flask, 0)
		end

		return true
	end
	-- -- Verifica a distancia do Usuario
	if(config.range > 0 and cid ~= itemEx.uid and getDistanceBetween(getCreaturePosition(cid), getCreaturePosition(itemEx.uid)) > config.range) then
		return true
	end
	-- --
	-- if(not doCombat(cid, combat, numberToVariant(itemEx.uid))) then
		-- return true
	-- end
	

		doSendMagicEffect(getThingPosition(itemEx.uid), CONST_ME_MAGIC_BLUE)
		if(not config.realAnimation) then
			doCreatureSay(itemEx.uid, "Aaaah...", TALKTYPE_ORANGE_1)
			
			if(not doPlayerAddMana(itemEx.uid, math.random(60, 90))) then
				return false
			end
			doAddCondition(cid, exhaust)
		else
			for i, tid in ipairs(getSpectators(getThingPosition(itemEx.uid), 1, 1)) do
				if(isPlayer(tid)) then
					doCreatureSay(itemEx.uid, "Aaaah...", TALKTYPE_ORANGE_1, false, tid)
					if(not doPlayerAddMana(itemEx.uid, math.random(60, 90))) then
					return false
				end
				doAddCondition(cid, exhaust)
				end
			end
	end
		

	doRemoveItem(item.uid, 1)
	if(not config.flask or config.removeOnUse) then
		return true
	end

	if(fromPosition.x ~= CONTAINER_POSITION) then
		doCreateItem(config.flask, fromPosition)
	else
		doPlayerAddItem(cid, config.flask, 0)
	end

	return true
end
