local tempo = 20000
local controller = false

local function fechar(totals)
topos = totals.topos
local npos = {x=topos.x, y=topos.y, z=topos.z, stackpos=0}
local grounditem = getThingfromPos(npos)
doRemoveItem(grounditem.uid,1)
local item = math.random(351,355)
local itam = doCreateItem(item,1,npos)
   doSetItemActionId(itam,55555) 
end


local arrayItens = {351, 352, 353, 354, 355}

function onUse(cid, item, frompos, item2, topos)
 
  if ((not isInArray(arrayItens, item2.itemid)) and (not controller)) then
    controller = false
  else 
    controller = true  
  end  
  
  if ((item2.actionid ~= 44460) and (not controller)) then
    controller = false
  else 
    controller = true  
  end 
  
  if ((item2.actionid ~= 8090) and (not controller)) then
    controller = false
  else 
    controller = true  
  end
  
  if ((item2.actionid ~= 7732) and (not controller)) then
    controller = false
  else 
    controller = true  
  end
  
  if not controller then
    return false
  end	

if item2.itemid == 0 then
	return 0
end 
	npos = {x=topos.x, y=topos.y, z=topos.z, stackpos=0}
	grounditem = getThingfromPos(npos)
if grounditem.itemid == 351 and grounditem.actionid == 55555 then
          doTransformItem(grounditem.uid,383)
          doSendMagicEffect(npos,2)
                     totals ={topos = topos}
          addEvent(fechar, tempo, totals)

elseif grounditem.itemid == 352 and grounditem.actionid == 55555 then
          doTransformItem(grounditem.uid,383)
          doSendMagicEffect(npos,2)
                     totals ={topos = topos}
          addEvent(fechar, tempo, totals)

elseif grounditem.itemid == 353 and grounditem.actionid == 55555 then
          doTransformItem(grounditem.uid,383)
          doSendMagicEffect(npos,2)
                     totals ={topos = topos}
          addEvent(fechar, tempo, totals)

elseif grounditem.itemid == 354 and grounditem.actionid == 55555 then
          doTransformItem(grounditem.uid,383)
          doSendMagicEffect(npos,2)
                     totals ={topos = topos}
          addEvent(fechar, tempo, totals)

elseif grounditem.itemid == 355 and grounditem.actionid == 55555 then
          doTransformItem(grounditem.uid,383)
          doSendMagicEffect(npos,2)
          totals ={topos = topos}
          addEvent(fechar, tempo, totals)

elseif item2.actionid == 44460 then
	doTransformItem(item2.uid,351)
		  
elseif item2.actionid == 8090 and item2.itemid == 1304 then
CHANCESTONE = math.random(1,10)
PLAYERHEALTH = math.random(10,67)
	if CHANCESTONE <= 2 then
	doTransformItem(item2.uid,383)
	doSendMagicEffect(topos, 3)
	doCreatureAddHealth(cid, -PLAYERHEALTH)
	else
	doCreatureAddHealth(cid, -PLAYERHEALTH)
	doSendMagicEffect(topos, 2)
	end

elseif item2.actionid == 7732 then
	local queda = {x = 32019, y = 32237, z = 10}
	local saida = {x = 32012, y = 32235, z = 9}
	if item2.itemid == 387 then
		if getPlayerStorageValue(cid, 7040) >= 1 then
			doPlayerSendTextMessage(cid,22,"Everything came crashing down, and you almost died.")
			hp = getCreatureHealth(cid) - 1
			doCreatureAddHealth(cid,-hp)
			doTeleportThing(cid,queda)
			doSendMagicEffect(getPlayerPosition(cid),15)			
		else
			doPlayerSendTextMessage(cid,22,"Careful, it could collapse.")
		end
	elseif item2.itemid == 1303 or item2.itemid == 1301 then
		doTeleportThing(cid,saida)
		doSendMagicEffect(getPlayerPosition(cid),15)
	end
else
return 0
end
return 1
end