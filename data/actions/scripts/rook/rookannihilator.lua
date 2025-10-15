 -- Annihilator script by GriZzm0
 -- Room check and monster removal by Tworn
 
 --Variables used:

 -- player?pos  = The position of the players before teleport.
 -- player?  = Get the thing from playerpos.
 --player?level = Get the players levels.
 --questslevel  = The level you have to be to do this quest.
 --questtatus?  = Get the quest status of the players.
 --demon?pos  = The position of the demons.
 --nplayer?pos  = The position where the players should be teleported too.
 --trash= position to send the demons to when clearing, 1 sqm in middle of nowhere is enough
 -- starting = Upper left point of the annihilator room area.
 -- ending = Bottom right point of the annihilator room area.
 
 --UniqueIDs used:

 --5010 = The switch.
 --5011 = Demon Armor chest.
 --5012 = Magic Sword chest.
 --5013 = Stonecutter Axe chest.
 --5014 = Present chest.


function onUse(cid, item, frompos, item2, topos)
if item.uid == 5010 then
 if item.itemid == 1946 then

 player1pos = {x = 32077, y = 32323, z = 12, stackpos=253}
 player1 = getThingfromPos(player1pos)

 player2pos = {x = 32076, y = 32323, z = 12, stackpos=253}
 player2 = getThingfromPos(player2pos)

 player3pos = {x = 32075, y = 32323, z = 12, stackpos=253}
 player3 = getThingfromPos(player3pos)

 player4pos = {x = 32074, y = 32323, z = 12, stackpos=253}
 player4 = getThingfromPos(player4pos)


	 if player1.itemid > 0 and player2.itemid > 0 and player3.itemid > 0 and player4.itemid > 0 then

  player1level = getPlayerLevel(player1.uid)
  player2level = getPlayerLevel(player2.uid)
  player3level = getPlayerLevel(player3.uid)
  player4level = getPlayerLevel(player4.uid)

  questlevel = 50

  if player1level >= questlevel and player2level >= questlevel and player3level >= questlevel and player4level >= questlevel then

	  queststatus1 = getPlayerStorageValue(player1.uid,8170)
	  queststatus2 = getPlayerStorageValue(player2.uid,8170)
	  queststatus3 = getPlayerStorageValue(player3.uid,8170)
	  queststatus4 = getPlayerStorageValue(player4.uid,8170)

	  if queststatus1 == -1 and queststatus2 == -1 and queststatus3 == -1 and queststatus4 == -1 then
	--if 1==1 then
	demon1pos = {x = 32067, y = 32304, z = 12}
	demon2pos = {x = 32069, y = 32304, z = 12}
	demon3pos = {x = 32068, y = 32308, z = 12}
	demon4pos = {x = 32070, y = 32308, z = 12}
	demon5pos = {x = 32071, y = 32306, z = 12}
	demon6pos = {x = 32072, y = 32306, z = 12}
 
   doSummonCreature("Fire Devil", demon1pos)
   doSummonCreature("Fire Devil", demon2pos)
   doSummonCreature("Fire Devil", demon3pos)
   doSummonCreature("Fire Devil", demon4pos)
   doSummonCreature("Fire Elemental", demon5pos)
   doSummonCreature("Fire Elemental", demon6pos)

	nplayer1pos = {x = 32070, y = 32306, z = 12}
	nplayer2pos = {x = 32069, y = 32306, z = 12}
	nplayer3pos = {x = 32068, y = 32306, z = 12}
	nplayer4pos = {x = 32067, y = 32306, z = 12}

   doSendMagicEffect(player1pos,2)
   doSendMagicEffect(player2pos,2)
   doSendMagicEffect(player3pos,2)
   doSendMagicEffect(player4pos,2)

   doTeleportThing(player1.uid,nplayer1pos)
   doTeleportThing(player2.uid,nplayer2pos)
   doTeleportThing(player3.uid,nplayer3pos)
   doTeleportThing(player4.uid,nplayer4pos)

	 doSendMagicEffect(nplayer1pos,10)
	 doSendMagicEffect(nplayer2pos,10)
	 doSendMagicEffect(nplayer3pos,10)
	 doSendMagicEffect(nplayer4pos,10)

	 doTransformItem(item.uid,1945)

	else
	 doPlayerSendCancel(cid,"Someone has already done this quest")
	end
   else
	doPlayerSendCancel(cid,"Your level is too low")
   end
  else
  doPlayerSendCancel(cid,"You need 4 players in your team.")
  end
 end
 if item.itemid == 1945 then
doPlayerSendCancel(cid,"someone have already made this quest today.")
end
end

-- Recompensa Elvish Bow
if item.uid == 5011 then
	queststatus = getPlayerStorageValue(cid,110)
	if queststatus == -1 then
		if getPlayerFreeCap(cid) <= 30 then
			doPlayerSendTextMessage(cid,22,"You need 30 cap or more to loot this!")
			return TRUE
			end
		doPlayerSendTextMessage(cid,22,"You have found a elvish bow.")
		doPlayerAddItem(cid,5751,1)
		setPlayerStorageValue(cid,110,1)
	else
		doPlayerSendTextMessage(cid,22,"It is empty.")
	end
end

-- Fire Sword
if item.uid == 5012 then
	queststatus = getPlayerStorageValue(cid,110)
	if queststatus ~= 1 then
		if getPlayerFreeCap(cid) <= 30 then
			doPlayerSendTextMessage(cid,22,"You need 30 cap or more to loot this!")
			return TRUE
			end
	doPlayerSendTextMessage(cid,22,"You have found a fire sword.")
	doPlayerAddItem(cid,2392,1)
	setPlayerStorageValue(cid,110,1)
	else
	doPlayerSendTextMessage(cid,22,"It is empty.")
	end
end

-- Fire Axe
if item.uid == 5013 then
	queststatus = getPlayerStorageValue(cid,110)
	if queststatus ~= 1 then
		if getPlayerFreeCap(cid) <= 50 then
			doPlayerSendTextMessage(cid,22,"You need 50 cap or more to loot this!")
			return TRUE
			end
		doPlayerSendTextMessage(cid,22,"You have found a fire axe.")
		doPlayerAddItem(cid,2432,1)
		setPlayerStorageValue(cid,110,1)
	else
		doPlayerSendTextMessage(cid,22,"It is empty.")
	end
end

-- Skull Staff
if item.uid == 5014 then
	queststatus = getPlayerStorageValue(cid,110)
	if queststatus ~= 1 then
		if getPlayerFreeCap(cid) <= 20 then
			doPlayerSendTextMessage(cid,22,"You need 20 cap or more to loot this!")
			return TRUE
			end
		doPlayerSendTextMessage(cid,22,"You have found a skull staff")
		doPlayerAddItem(cid,2436,1)
		setPlayerStorageValue(cid,110,1)
	else
		doPlayerSendTextMessage(cid,22,"It is empty.")
	end
end
 return 1
end
