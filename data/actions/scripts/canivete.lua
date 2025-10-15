local holes = {468, 481, 483, 7932}
local holeId = {294, 369, 370, 383, 392, 408, 409, 427, 428, 430, 462, 469, 470, 482, 484, 485, 489, 924, 3135, 3136}
local OPENED_HOLE = {294, 383, 469, 470, 482, 482, 485, 489, 430}
local OPENED_TRAP = {462}
local DOWN_LADDER = {369, 370, 408, 409, 427, 428, 3135, 3136, 5545, 5763}
local ROPE_SPOT = {384, 418}
local POOLS = {2016, 2017, 2018, 2019, 2020, 2021, 2025, 2026, 2027}
local allowed_items_inway = {2016, 2017, 2018, 2019, 2020, 2021, 1903, 1904, 1905}
local strExausted = 362521
local timeExausted = 0.3

local tempo = 20000

local arrayItens = {351, 352, 353, 354, 355}

local desertGrounds = {468, 481, 483}  -- IDs do chão do deserto
local scarabChance = 5  -- Chance em porcentagem para criar um Scarab
local scarabCoinChance = 1  -- Chance em porcentagem para criar um Scarab Coin

local function fechar(totals)
    topos = totals.topos
    local npos = {x = topos.x, y = topos.y, z = topos.z, stackpos = 0}
    local grounditem = getThingfromPos(npos)
    doRemoveItem(grounditem.uid, 1)
    local item = math.random(351, 355)
    local itam = doCreateItem(item, 1, npos)
    doSetItemActionId(itam, 55555)
end

local function isPositionInArea(pos, area)
    return pos.x >= area.minX and pos.x <= area.maxX and
           pos.y >= area.minY and pos.y <= area.maxY and
           pos.z == area.z
end

local function isInRestrictedAreas(pos)
    local area1 = {minX = 32925, maxX = 33349, minY = 32257, maxY = 32553, z = 0}
    local area2 = {minX = 32997, maxX = 33340, minY = 32526, maxY = 32900, z = 0}
    return isPositionInArea(pos, area1) or isPositionInArea(pos, area2)
end

function onUse(cid, item, fromPosition, itemEx, toPosition)
	if(toPosition.x == CONTAINER_POSITION) then
		doPlayerSendDefaultCancel(cid, RETURNVALUE_NOTPOSSIBLE)
		return true
	end

    local newPos = {x = toPosition.x, y = toPosition.y, z = toPosition.z, stackpos = 0}
    local groundItem = getThingfromPos(newPos)
    local blockingItem = getThingfromPos({x = toPosition.x, y = toPosition.y, z = toPosition.z, stackpos = 1})
    local blockingItem2 = getThingfromPos({x = toPosition.x, y = toPosition.y, z = toPosition.z, stackpos = 2})

    if isInArray(holes, itemEx.itemid) then
        doTransformItem(itemEx.uid, itemEx.itemid + 1)
        doDecayItem(itemEx.uid)
        return true
		
    elseif itemEx.itemid == 231 then
		if itemEx.actionid == 44444 then
            doTransformItem(itemEx.uid, 489)
            doDecayItem(itemEx.uid)
            return true
		end
		
		if getPlayerVocation(cid) >= 1 and getPlayerVocation(cid) <= 8 then
			if getPlayerStorageValue(cid, strExausted) >= os.time() then
				doSendMagicEffect(getThingPos(cid), 2)
				doPlayerSendTextMessage(cid, 23, "You are exhausted.")
				return true
			end

			if math.random(1, 100) <= scarabChance then
				local ret = doCreateMonster("Scarab", getClosestFreeTile(cid, getThingPos(itemEx.uid)), false)
				if type(ret) == "number" then
					doSendMagicEffect(getThingPos(ret), CONST_ME_TELEPORT)
				else
					doSendMagicEffect(toPosition, 2)
				end
			elseif math.random(1, 100) <= scarabCoinChance then
				doSendMagicEffect(toPosition, 2)
				doCreateItem(2159, 1, toPosition)
			else
				doSendMagicEffect(toPosition, 2)
			end

			setPlayerStorageValue(cid, strExausted, timeExausted + os.time())
			return true
		end
    elseif isInArray(ROPE_SPOT, groundItem.itemid) then
        newPos.y = newPos.y + 1
        newPos.z = newPos.z - 1
        if (blockingItem.itemid > 0 and not isInArray(POOLS, blockingItem.itemid)) or isCreature(blockingItem.uid) then
            doPlayerSendCancel(cid, "You cannot use this object.")
        else
            if blockingItem2.itemid > 0 or isCreature(blockingItem.uid) then
                doPlayerSendCancel(cid, "You cannot use this object.")
            else
                doTeleportThing(cid, newPos)
            end
        end
        return true
    elseif isInArray(OPENED_HOLE, groundItem.itemid) or isInArray(OPENED_TRAP, groundItem.itemid) or isInArray(DOWN_LADDER, groundItem.itemid) then
        newPos.y = newPos.y + 1
        local downPos = {x = toPosition.x, y = toPosition.y, z = toPosition.z + 1, stackpos = 255}
        local downItem = getThingfromPos(downPos)
        if downItem.itemid > 0 then
            doTeleportThing(downItem.uid, newPos)
        else
            doPlayerSendCancel(cid, "You cannot use this object.")
        end
        return true
    elseif isInArray(arrayItens, itemEx.itemid) and itemEx.actionid == 55555 then
        doTransformItem(itemEx.uid, 383)
        doSendMagicEffect(newPos, 2)
        local totals = {topos = toPosition}
        addEvent(fechar, tempo, totals)
        return true
    elseif itemEx.actionid == 44460 then
        doTransformItem(itemEx.uid, 351)
        doPlayerSendTextMessage(cid, 22, "Pick transformed.")
        return true
    elseif itemEx.actionid == 8090 and itemEx.itemid == 1304 then
        local chanceStone = math.random(1, 10)
        local playerHealth = math.random(10, 67)
        if chanceStone <= 2 then
            doTransformItem(itemEx.uid, 383)
            doSendMagicEffect(toPosition, 3)
            doCreatureAddHealth(cid, -playerHealth)
        else
            doCreatureAddHealth(cid, -playerHealth)
            doSendMagicEffect(toPosition, 2)
        end
        doPlayerSendTextMessage(cid, 22, "Pick used on special stone.")
        return true
    elseif itemEx.actionid == 7732 then
        local queda = {x = 32019, y = 32237, z = 10}
        local saida = {x = 32012, y = 32235, z = 9}
        if itemEx.itemid == 387 then
            if getPlayerStorageValue(cid, 7040) >= 1 then
                doPlayerSendTextMessage(cid, 22, "Everything came crashing down, and you almost died.")
                local hp = getCreatureHealth(cid) - 1
                doCreatureAddHealth(cid, -hp)
                doTeleportThing(cid, queda)
                doSendMagicEffect(getPlayerPosition(cid), 15)
            else
                doPlayerSendTextMessage(cid, 22, "Careful, it could collapse.")
            end
        elseif itemEx.itemid == 1303 or itemEx.itemid == 1301 then
            doTeleportThing(cid, saida)
            doSendMagicEffect(getPlayerPosition(cid), 15)
            doPlayerSendTextMessage(cid, 22, "You used the pick to escape.")
        end
        return true
    elseif itemEx.itemid == 2782 then
        doTransformItem(itemEx.uid, 2781)
        doDecayItem(itemEx.uid)
        return true
    elseif itemEx.itemid == 1499 then
        doRemoveItem(itemEx.uid)
        return true
    elseif itemEx.itemid == 2739 then
        doTransformItem(itemEx.uid, 2737)
        doCreateItem(2694, 1, toPosition)
        doDecayItem(itemEx.uid)
        return true
    end

    return destroyItem(cid, itemEx, toPosition)
end
