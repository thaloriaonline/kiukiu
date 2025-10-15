local tempo = 20000

local POOLS = {2016, 2017, 2018, 2019, 2020, 2019, 2020, 2021, 2025, 2026, 2027}
local controller = false
local strExausted  = 362521
local timeExausted = 0.3

local function fechar(totals)
topos = totals.topos
local npos = {x=topos.x, y=topos.y, z=topos.z, stackpos=0}
local grounditem = getThingfromPos(npos)
doRemoveItem(grounditem.uid,1)
local item = 231
local itam = doCreateItem(item,1,npos)
   doSetItemActionId(itam,44444) 
end

function onUse(cid, item, frompos, item2, topos)

aID = 44444 --Action Id the ground tile must have to turn into a hole.
ticks = 120 --How many seconds the hole will last before turning into a normal tile again
topos = {x=topos.x, y=topos.y, z=topos.z}
GRASS = {4526, 4527, 4528, 4529, 4530, 4531, 4532, 4533, 4534, 4535, 4536, 4537, 4538, 4529, 4540, 4541, 4567, 4568, 4569, 4756}
DIRT = {351, 352, 353, 354, 355, 231, 468, 481, 293}
SNOW = {671, 6683, 6684, 6685, 6686, 7002}
DENY = {383, 384, 385, 392, 418, 469, 470, 482, 484, 485, 489}
CHANCE = math.random(1,300)

  if ((item2.itemid ~= item)) then
  
	  if ((not isInArray(GRASS, item2.itemid)) and (not controller)) then
		controller = false
	  else
		controller = true
	  end	
	
	  if ((not isInArray(DIRT, item2.itemid)) and (not controller)) then
		controller = false
	  else
		controller = true
	  end
	
	  if ((not isInArray(SNOW, item2.itemid)) and (not controller)) then
		controller = false
	  else
		controller = true
	  end
	
	  if ((not isInArray(DENY, item2.itemid)) and (not controller)) then
	 	controller = false
	  else
		controller = true
	  end
  end
  
	
	if not controller then
	  return false
	end  	


npos = {x=topos.x, y=topos.y, z=topos.z, stackpos=0} 
npos2 = {x=topos.x, y=topos.y, z=topos.z, stackpos=1} 
grounditem = getThingfromPos(npos)
grounditem2 = getThingfromPos(npos2)

if item2.actionid == aID then
	if isInArray(GRASS, item2.itemid) == 1 then
		doTransformItem(item2.uid,470)
		
	elseif isInArray(DIRT, item2.itemid) == 1 then
		doTransformItem(item2.uid,383)
	
	elseif isInArray(POOLS, grounditem2.itemid) and grounditem.itemid == 231 and grounditem.actionid == 44444 then
		  doTransformItem(grounditem.uid,489)
          doSendMagicEffect(npos,2)
          totals ={topos = topos}
          addEvent(fechar, tempo, totals)	
		  doPlayerSendTextMessage(cid,23,"Sorry! not possible.")
		  
	elseif grounditem.itemid == 231 and grounditem.actionid == 44444 then
          doTransformItem(grounditem.uid,489)
          doSendMagicEffect(npos,2)
          totals ={topos = topos}
          addEvent(fechar, tempo, totals)	
		  
	elseif isInArray(SNOW, item2.itemid) == 1 then
		doTransformItem(item2.uid,485)
		elseif isInArray(DENY, item2.itemid) == 1 then
		doPlayerSendTextMessage(cid,23,"Sorry! not possible.")	
	end

    elseif(isInArray(HOLES, item2.itemid)) then
	 if(item2.itemid ~= 8579) then
		item2.itemid = item2.itemid + 1
	  else
		item2.itemid = 8585
	end


	doTransformItem(item2.uid, item2.itemid)
	doDecayItem(item2.uid)
	return true
	
	elseif item2.actionid <= 0 then
	if item2.itemid == 231 then
	    if getPlayerStorageValue(cid, strExausted) >= os.time() then
		  doSendMagicEffect(getThingPos(cid), 2)
		  return doPlayerSendTextMessage(cid,23, "You are exausted")
		end
		  
		if getPlayerVocation(cid) >= 1 and getPlayerVocation(cid) <= 8 then
			if math.random(1, 100) > 95 then
			  local ret = doCreateMonster("Scarab", getClosestFreeTile(cid, getThingPos(item2.uid)), false)
			  
			  if type(ret) == "number" then
			    doSendMagicEffect(getThingPos(ret), CONST_ME_TELEPORT)
			  else
				 doSendMagicEffect(topos, 2)
			  end	 
			    
			  
			elseif math.random(1, 100) == 5 then
			  doSendMagicEffect(topos, 2)
			  doCreateItem(2159,1, topos)
			else
			  doSendMagicEffect(topos, 2)
			end
			setPlayerStorageValue(cid, strExausted, timeExausted + os.time())
		end
    elseif item2.itemid == 468 then		
		doTransformItem(item2.uid,469)
	elseif item2.itemid == 481 then		
		doTransformItem(item2.uid,482)
	elseif item2.itemid == 293 then		
		doTransformItem(item2.uid,294)
	end
  end
  return true
end

