local POOLS = {2016, 2017, 2018, 2019, 2020, 2019, 2020, 2021, 2025, 2026, 2027, 893}
local WATERS = {494, 495, 496, 497, 498, 499, 500, 501, 502, 503, 504, 505, 566, 567, 568, 569, 570, 571, 572, 573, 574, 575, 576, 577, 578, 579, 580, 581, 582, 583, 584, 585, 586, 587 , 588, 589, 590, 591, 592, 593, 594, 595, 596, 597, 606, 607, 608, 609, 610, 611, 612, 613, 614, 615, 616, 617, 630, 631, 632, 633, 634, 635, 636, 637, 658, 659, 660, 661, 662, 663, 664, 665, 666, 667, 668, 669, 3246, 3247, 3248, 3249, 3250, 3251, 3252, 3253, 3254, 3255, 3256, 3257, 3553, 3554, 3555, 3556, 3557, 3558, 3559, 3560, 3561, 3562, 3563, 3564, 3565, 3566, 3567, 3568, 4608, 4609, 4610, 4611, 4612, 4613, 4614, 4615, 4616, 4617, 4618, 4619, 4620, 4621, 4622, 4623, 4624, 4625, 4626}
local stackitem
local stackitemx
local exaustedstr = 94622
local timeexausted = 1

local ITEM_RUM_FLASK = 2006
local SPLASH_CONTAINER = 2016

local TYPE_EMPTY = 0
local TYPE_WATER = 1
local TYPE_BLOOD = 2
local TYPE_BEER = 3
local TYPE_SLIME = 4
local TYPE_LEMONADE = 5
local TYPE_MILK = 6
local TYPE_MANA_FLUID = 7
local TYPE_LIFE_FLUID = 10
local TYPE_OIL = 11
local TYPE_URINE = 13
local TYPE_COCONUT_MILK = 14
local TYPE_WINE = 15
local TYPE_MUD = 19
local TYPE_FRUIT_JUICE = 21
local TYPE_LAVA = 26
local TYPE_RUM = 27
local TYPE_SWAMP = 28
local TYPE_TEA = 35

local oilLamps = {[2046] = 2044}
local casks = {[1771] = TYPE_WATER, [1772] = TYPE_BEER, [1773] = TYPE_WINE}
local alcoholDrinks = {TYPE_BEER, TYPE_WINE, TYPE_RUM}
local poisonDrinks = {TYPE_SLIME, TYPE_SWAMP}

local exhaust = createConditionObject(CONDITION_EXHAUST)
setConditionParam(exhaust, CONDITION_PARAM_TICKS, 4)

local drunk = createConditionObject(CONDITION_DRUNK)
setConditionParam(drunk, CONDITION_PARAM_TICKS, 60000)

local poison = createConditionObject(CONDITION_POISON)
setConditionParam(poison, CONDITION_PARAM_DELAYED, true) -- Condition will delay the first damage from when it's added
setConditionParam(poison, CONDITION_PARAM_MINVALUE, -50) -- Minimum damage the condition can do at total
setConditionParam(poison, CONDITION_PARAM_MAXVALUE, -120) -- Maximum damage
setConditionParam(poison, CONDITION_PARAM_STARTVALUE, -5) -- The damage the condition will do on the first hit
setConditionParam(poison, CONDITION_PARAM_TICKINTERVAL, 4000) -- Delay between damages
setConditionParam(poison, CONDITION_PARAM_FORCEUPDATE, true) -- Re-update condition when adding it(ie. min/max value)

local burn = createConditionObject(CONDITION_FIRE)
setConditionParam(burn, CONDITION_PARAM_DELAYED, true) -- Condition will delay the first damage from when it's added
setConditionParam(burn, CONDITION_PARAM_MINVALUE, -70) -- Minimum damage the condition can do at total
setConditionParam(burn, CONDITION_PARAM_MAXVALUE, -150) -- Maximum damage
setConditionParam(burn, CONDITION_PARAM_STARTVALUE, -10) -- The damage the condition will do on the first hit
setConditionParam(burn, CONDITION_PARAM_TICKINTERVAL, 10000) -- Delay between damages
setConditionParam(burn, CONDITION_PARAM_FORCEUPDATE, true) -- Re-update condition when adding it(ie. min/max value)

local config = {
	removeOnUse = "no",
	usableOnTarget = "no", -- can be used on target? (fe. healing friend)
	range = -1,
	realAnimation = "no", -- make text effect visible only for players in range 1x1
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
setCombatParam(combat, COMBAT_PARAM_DISPEL, CONDITION_POISON)


local function getPlayers(from, to)
	local t = {}
	for x = from.x, to.x do
		for y = from.y, to.y do
			local pos = {x = x, y = y, z = from.z}
			local creatures = getTileInfo(pos).creatures
			if creatures ~= 0 then
				pos.stackpos = 1
				local c = getThingfromPos(pos)
				while c.uid ~= 0 do
					if c.itemid == 1 and c.type == 1 then
					    if isPlayer(c.uid) then
						  table.insert(t, c.uid)
						end  
						
						if #t == creatures then
							break
						end
					end
					pos.stackpos = pos.stackpos + 1
					c = getThingfromPos(pos)
				end
			end
		end
	end
	return t
end

function onUse(cid, item, fromPosition, itemEx, toPosition)
	if(hasCondition(cid, CONDITION_EXHAUST) == TRUE) then
		doPlayerSendDefaultCancel(cid, RETURNVALUE_YOUAREEXHAUSTED)
		return true
	end

	if(doComparePositions(getCreaturePosition(cid), toPosition))then
		itemEx.uid = cid
	end

		if(itemEx.uid == cid) then
		  if(item.type == TYPE_EMPTY) then
			doPlayerSendCancel(cid, "It is empty.")
			return true
		  end

		if(item.type == TYPE_MANA_FLUID) then
		  
		  if getPlayerStorageValue(cid, exaustedstr) > os.time() then
		    doPlayerSendCancel(cid, "You are exausted.")	
			return false
		  end	
		    
		  
		  if(not isPlayer(itemEx.uid) or (not config.usableOnTarget and cid ~= itemEx.uid)) then
		     if(config.splash < 1) then
			   return true
		     end

		     if(toPosition.x == CONTAINER_POSITION) then
			    toPosition = getThingPosition(item.uid)
		     end

		    doDecayItem(doCreateItem(POOL, config.splash, toPosition))
		    doRemoveItem(item.uid, 1)
			
		    if(not config.flask or config.removeOnUse) then
			  return true
		    end

		    if(fromPosition.x ~= CONTAINER_POSITION) then
				-- doCreateItem(config.flask,0, fromPosition)
				doRemoveItem(item.uid, 1)
			else
				doPlayerAddItem(cid, config.flask, 0)
			end
		    return true
	      end

	      if(config.range > 0 and cid ~= itemEx.uid and getDistanceBetween(getCreaturePosition(cid), getCreaturePosition(itemEx.uid)) > config.range) then
		    return true
	      end

	      if(not doCombat(cid, combat, numberToVariant(itemEx.uid))) then
		   return true
	      end
		  
		   local t = getPlayers(toPosition, toPosition)
			if #t > 0 then 
				for i = 1, #t do 
				  stackitem = getCreaturePosition(t[i]).stackpos
				end	
			end	
			
			-- print('Quantidade jogadores: ' ..tostring(stackitem))
			-- print('Stackpos: '..toPosition.stackpos)
			
			if stackitem >= 3 then
			  if toPosition.stackpos == 2 then
			    toPosition.stackpos = toPosition.stackpos +1
			  end	
			end 
			
			if stackitem >= 5 then
			  if toPosition.stackpos > 3 then
			    toPosition.stackpos = toPosition.stackpos +2
			  end	
			end 
			
			
			
			if toPosition.stackpos < stackitem then
			  for _, v in pairs(POOLS) do
		        stackitemx = getTileItemById(toPosition, v)
				break
			  end	
			  
			  if stackitemx.uid <= 0 then
			    doDecayItem(doCreateItem(POOL, config.splash, toPosition))
			  end	
			  return false
			end 
			
	 
	     if(not config.realAnimation) then
			if(not doCreatureAddMana(itemEx.uid, math.random(55, 105))) then
				return false
			end
			setPlayerStorageValue(cid, exaustedstr, os.time()+timeexausted)
		    doCreatureSay(itemEx.uid, "Aaaah...", TALKTYPE_ORANGE_1)
			doSendMagicEffect(getThingPosition(itemEx.uid), CONST_ME_MAGIC_BLUE)
			
	     else
		   for i, tid in ipairs(getSpectators(getThingPosition(itemEx.uid), 1, 1)) do
			  if(isPlayer(tid)) then
			     if(not doCreatureAddMana(itemEx.uid, math.random(55, 105))) then
				   return false
			     end
				  doCreatureSay(itemEx.uid, "Aaaah...", TALKTYPE_ORANGE_1, false, tid)
				  --doSendMagicEffect(getThingPosition(itemEx.uid), CONST_ME_MAGIC_BLUE)
			  end
	        end
	      end

	    doRemoveItem(item.uid, 1)
	    if(not config.flask or config.removeOnUse) then
		  return true
	    end
		
		
	    if(fromPosition.x ~= CONTAINER_POSITION) then
		  -- doCreateItem(config.flask,0, fromPosition)
		  doRemoveItem(item.uid, 1)
	    else
		  -- doPlayerAddItem(cid, config.flask, 0)
		  doRemoveItem(item.uid, 1)
	    
	  end
	  return true
	end  
    	 
	
		if(item.type == TYPE_LIFE_FLUID) then
			if(not doCreatureAddHealth(itemEx.uid, math.random(55, 105))) then
				return false
			end
            doAddCondition(cid, exhaust)
			doCreatureSay(itemEx.uid, "Aaaah...")
			--doSendMagicEffect(toPosition, CONST_ME_MAGIC_BLUE)
		elseif(isInArray(alcoholDrinks, item.type)) then
			if(not doTargetCombatCondition(0, cid, drunk, CONST_ME_NONE)) then
				return false
			end

			doCreatureSay(cid, "Aaah...")
		elseif(isInArray(poisonDrinks, item.type)) then
			if(not doTargetCombatCondition(0, cid, poison, CONST_ME_NONE)) then
				return false
			end

			doCreatureSay(cid, "Urgh!")
		elseif(item.type == TYPE_LAVA) then
			if(not doTargetCombatCondition(0, cid, burn, CONST_ME_NONE)) then
				return false
			end

			doCreatureSay(cid, "Urgh!")
		else
			doCreatureSay(cid, "Gulp.")
		end

		doChangeTypeItem(item.uid, TYPE_EMPTY) 
		return true
	end

	if(not isCreature(itemEx.uid)) then
		local getAgua = getThingfromPos({x = toPosition.x, y = toPosition.y, z = toPosition.z, stackpos = 0}) -- usado para verificar se é um local que contem agua, para enxer os potions de agua

		if(item.type == TYPE_EMPTY) then
		
			if isInArray(WATERS, getAgua.itemid) then
				-- agua = getFluidSourceType(itemEx.itemid)
				doChangeTypeItem(item.uid, TYPE_WATER)
				return true
			end

			if(isItemFluidContainer(itemEx.itemid) and itemEx.type ~= TYPE_EMPTY) then
				doChangeTypeItem(item.uid, itemEx.type)
				doChangeTypeItem(itemEx.uid, TYPE_EMPTY)
				return true
			end			
			

			local tmp = casks[itemEx.itemid]
			if tmp then
				tmp = getFluidSourceType(itemEx.itemid)
				doChangeTypeItem(item.uid, tmp)
				return true
			end

			if (itemEx.itemid == SPLASH_CONTAINER or itemEx.itemid == 2025) then
				if (itemEx.type == TYPE_MANA_FLUID or itemEx.type == TYPE_LIFE_FLUID) then
					doPlayerSendCancel(cid, "It is empty.")					
				else
					doChangeTypeItem(item.uid, itemEx.type)
					doSendMagicEffect(fromPosition, CONST_ME_MAGIC_BLUE)
					doRemoveItem(itemEx.uid, 1) 						
				end
				return true
			end				
			

			doPlayerSendCancel(cid, "It is empty.")
			return true
		end

		local tmp = oilLamps[itemEx.itemid]
		if(item.type == TYPE_OIL and tmp ~= nil) then
			doTransformItem(itemEx.uid, tmp)
			doChangeTypeItem(item.uid, TYPE_NONE)
			return true
		end

		if    (item.type == TYPE_MANA_FLUID or item.type == TYPE_LIFE_FLUID) then
					doPlayerSendCancel(cid, "It is empty.")					
		else
			if(isItemFluidContainer(itemEx.itemid) and itemEx.type == TYPE_EMPTY) then -- Verifica se o pote q vou usar está cheio
				doChangeTypeItem(itemEx.uid, item.type) -- Transforma o pote vazio em pote com o liquido do outro
				doChangeTypeItem(item.uid, TYPE_EMPTY)	-- Transforma o pote que usei em pote vazio	
				return true
			end	
		end
		
		

		if(hasProperty(itemEx.uid, CONST_PROP_BLOCKSOLID)) then
			return false
		end
	end

	if(item.type == TYPE_EMPTY) then
		doPlayerSendCancel(cid, "It is empty.")
		return true
	end

	local ret = RETURNVALUE_NOERROR
    local fluid_pool = doCreateItemEx(2025, item.type)

    ret = doTileAddItemEx(toPosition, fluid_pool)
    if ret == RETURNVALUE_NOERROR then
		doDecayItem(fluid_pool)
	end
	
		doChangeTypeItem(item.uid, TYPE_EMPTY)
	return true
end