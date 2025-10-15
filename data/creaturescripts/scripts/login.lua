local config = {
	loginMessage = getConfigValue('loginMessage'),
	useFragHandler = getBooleanFromString(getConfigValue('useFragHandler'))
}

local LearnSpells = {
    [1] = {spellname = "Light Healing", str = 1920},
    [2] = {spellname = "Force Strike", str = 1921},
    [3] = {spellname = "Flame Strike", str = 1922},
    [4] = {spellname = "Energy Strike", str = 1923},
    [5] = {spellname = "Fire Wave", str = 1924},
    [6] = {spellname = "Great Energy Beam", str = 1925},
    [7] = {spellname = "Berserk", str = 1926},
    [8] = {spellname = "Energy Wave", str = 1927},
    [9] = {spellname = "Ultimate Explosion", str = 1928},
    [10] = {spellname = "Poison Storm", str = 1929},
    [11] = {spellname = "Mass Mort", str = 1930},
    [12] = {spellname = "Energy Beam", str = 1931},
    [13] = {spellname = "Cure Poison", str = 1932},
    [14] = {spellname = "Intense Healing", str = 1933},
    [15] = {spellname = "Heal Friend", str = 1934},
    [16] = {spellname = "Light Heal Friend", str = 1935},
    [17] = {spellname = "Ultimate Healing", str = 1936},
    [18] = {spellname = "Mass Healing", str = 1937},
    [19] = {spellname = "Find Person", str = 1938},
    [20] = {spellname = "Magic Rope", str = 1939},
    [21] = {spellname = "Levitate", str = 1940},
    [22] = {spellname = "Great Light", str = 1941},
    [23] = {spellname = "Magic Shield", str = 1942},
    [24] = {spellname = "Haste", str = 1943},
    [25] = {spellname = "Challenge", str = 1944},
    [26] = {spellname = "Strong Haste", str = 1945},
    [27] = {spellname = "Creature Illusion", str = 1946},
    [28] = {spellname = "Ultimate Light", str = 1947},
    [29] = {spellname = "Cancel Invisibility", str = 1948},
    [30] = {spellname = "Invisibility", str = 1949},
    [31] = {spellname = "Wild Growth", str = 1950},
    [32] = {spellname = "Summon Creature", str = 1951},
    [33] = {spellname = "Conjure Arrow", str = 1952},
    [34] = {spellname = "Conjure Food", str = 1953},
    [35] = {spellname = "Conjure Poisoned Arrow", str = 1954},
    [36] = {spellname = "Conjure Bolt", str = 1955},
    [37] = {spellname = "Conjure Explosive Arrow", str = 1956},
    [38] = {spellname = "Enchant Staff", str = 1957},
    [39] = {spellname = "Conjure Power Bolt", str = 1958},
    [40] = {spellname = "Poison Field Rune", str = 1959},
    [41] = {spellname = "Light Magic Missile Rune", str = 1960},
    [42] = {spellname = "Fire Field Rune", str = 1961},
    [43] = {spellname = "Energy Field Rune", str = 1962},
    [44] = {spellname = "Great Fireball Rune", str = 1963},
    [45] = {spellname = "Poison Bomb Rune", str = 1964},
    [46] = {spellname = "Firebomb Rune", str = 1965},
    [47] = {spellname = "Soulfire Rune", str = 1966},
    [48] = {spellname = "Poison Wall Rune", str = 1967},
    [49] = {spellname = "Explosion Rune", str = 1968},
    [50] = {spellname = "Fire Wall Rune", str = 1969},
    [51] = {spellname = "Energybomb Rune", str = 1970},
    [52] = {spellname = "Energy Wall Rune", str = 1971},
    [53] = {spellname = "Sudden Death Rune", str = 1972},
    [54] = {spellname = "Antidote Rune", str = 1973},
    [55] = {spellname = "Intense Healing Rune", str = 1974},
    [56] = {spellname = "Ultimate Healing Rune", str = 1975},
    [57] = {spellname = "Convince Creature Rune", str = 1976},
    [58] = {spellname = "Animate Dead", str = 1977},
    [59] = {spellname = "Chameleon Rune", str = 1978},
    [60] = {spellname = "Destroy Field Rune", str = 1979},
    [61] = {spellname = "Desintegrate Rune", str = 1980},
    [62] = {spellname = "Magic Wall Rune", str = 1981},
    [63] = {spellname = "Paralyze Rune", str = 1982},
    [64] = {spellname = "Avalanche Rune", str = 1983},
    [65] = {spellname = "Fireball Rune", str = 1984},
	[66] = {spellname = "Heavy Magic Missile Rune", str = 1985},
}



function onLogin(cid)
	if(getBooleanFromString(getConfigValue('accountManager')) == false) then
		if (getCreatureName(cid) == "Account Manager") then
			return doRemoveCreature(cid, true)
		end
	end

    
	if getPlayerPremiumDays(cid) > 0 then 
		for l = 1, #LearnSpells do 
		   if not getPlayerLearnedInstantSpell(cid, LearnSpells[l].spellname) then
			  doPlayerLearnInstantSpell(cid, LearnSpells[l].spellname)
			  setPlayerStorageValue(cid, LearnSpells[l].str, 1)
		   end
		end 	
	end 	

	if getPlayerPremiumDays(cid) <= 0 then 
		for k = 1, #LearnSpells do 
		   if getPlayerLearnedInstantSpell(cid, LearnSpells[k].spellname) and getPlayerStorageValue(cid, LearnSpells[k].str) >= 1 then
			  doPlayerUnlearnInstantSpell(cid, LearnSpells[k].spellname)
			  setPlayerStorageValue(cid, LearnSpells[k].str, -1)
		   end
		end 	
	end  
	
	local loss = getConfigValue('deathLostPercent')
	if(loss ~= nil and getPlayerStorageValue(cid, "bless") ~= 5) then
		doPlayerSetLossPercent(cid, PLAYERLOSS_EXPERIENCE, loss * 10)
		doPlayerSetLossPercent(cid, PLAYERLOSS_ITEMS, 8)
		doPlayerSetLossPercent(cid, PLAYERLOSS_CONTAINERS, 100)
	end

	if(getPlayerStorageValue(cid, "death_bless") == 1) then
		local t = {PLAYERLOSS_EXPERIENCE, PLAYERLOSS_SKILLS, PLAYERLOSS_ITEMS, PLAYERLOSS_CONTAINERS}
		for i = 1, #t do
			doPlayerSetLossPercent(cid, t[i], 100)
		end
		setPlayerStorageValue(cid, "death_bless", 0)
	end

	local accountManager = getPlayerAccountManager(cid)
	if(accountManager == MANAGER_NONE) then
		local lastLogin, str = getPlayerLastLoginSaved(cid), config.loginMessage
		if(lastLogin > 0) then
			doPlayerSendTextMessage(cid, MESSAGE_STATUS_DEFAULT, str)
			str = "Your last visit was on " .. os.date("%a %b %d %X %Y", lastLogin) .. "."
		else
			str = str .. " Please choose your outfit."
			doPlayerSendOutfitWindow(cid)
		end

		doPlayerSendTextMessage(cid, MESSAGE_STATUS_DEFAULT, str)
	elseif(accountManager == MANAGER_NAMELOCK) then
		addEvent(valid(doCreatureSay), 500, cid, "Hello, it appears that your character has been locked for name violating rules, what new name would you like to have?", TALKTYPE_PRIVATE_NP, true, cid)
	elseif(accountManager == MANAGER_ACCOUNT) then
		addEvent(valid(doCreatureSay), 500, cid, "Hello, type 'account' to manage your account. If you would like to start over, type 'cancel' anywhere.", TALKTYPE_PRIVATE, true, cid)
	else
		addEvent(valid(doCreatureSay), 500, cid, "Hello, type 'account' to create an account or 'recover' to recover an account.", TALKTYPE_PRIVATE, true, cid)
	end

	if(not isPlayerGhost(cid)) then
		doSendMagicEffect(getCreaturePosition(cid), CONST_ME_TELEPORT)
	end
	
	
	local storageControl = 145378 -- Storage to control the addon delivery only once
    local storageNewMage = 9902   -- Storage for New Mage
    local storageNewSummoner = 9905 -- Storage for New Summoner

    local controlValue = getPlayerStorageValue(cid, storageControl)
    if controlValue == -1 then
        local mageValue = getPlayerStorageValue(cid, storageNewMage)
        local summonerValue = getPlayerStorageValue(cid, storageNewSummoner)

        if mageValue > 0 then
            doPlayerAddOutfit(cid, 495, 3) -- New Mage male with both addons
            doPlayerAddOutfit(cid, 496, 3) -- New Mage female with both addons
            setPlayerStorageValue(cid, storageControl, 1)
            doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Your New Mage addons have been adjusted.")
			if summonerValue > 0 then
            doPlayerAddOutfit(cid, 501, 3) -- New Summoner male with both addons
            doPlayerAddOutfit(cid, 502, 3) -- New Summoner female with both addons
            setPlayerStorageValue(cid, storageControl, 1)
            doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Your New Summoner addons have been adjusted.")
			end
        elseif summonerValue > 0 then
            doPlayerAddOutfit(cid, 501, 3) -- New Summoner male with both addons
            doPlayerAddOutfit(cid, 502, 3) -- New Summoner female with both addons
            setPlayerStorageValue(cid, storageControl, 1)
            doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Your New Summoner addons have been adjusted.")
			if mageValue > 0 then
            doPlayerAddOutfit(cid, 495, 3) -- New Mage male with both addons
            doPlayerAddOutfit(cid, 496, 3) -- New Mage female with both addons
            setPlayerStorageValue(cid, storageControl, 1)
            doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Your New Mage addons have been adjusted.")
			end
        end
    end
	

	
	registerCreatureEvent(cid, "Idle")
	registerCreatureEvent(cid, "Mail")
	registerCreatureEvent(cid, "PVPCreature")
	registerCreatureEvent(cid, "ReportBug")
	if(config.useFragHandler) then
		registerCreatureEvent(cid, "SkullCheck")
	end

	registerCreatureEvent(cid, "GuildEvents")
	registerCreatureEvent(cid, "AdvanceSave")
	registerCreatureEvent(cid, "FimVip")
	registerCreatureEvent(cid, "FimHouse")
	-- registerCreatureEvent(cid, "tiraoutfit")
    registerCreatureEvent(cid, "ExtendedOpcode")
	registerCreatureEvent(cid, "ExpGuild")
	registerCreatureEvent(cid, "GuildOnDeath")
	registerCreatureEvent(cid, "amuletvip")
	registerCreatureEvent(cid, "TaskSystem")
	registerCreatureEvent(cid, "atkoblivion")
	registerCreatureEvent(cid, "caston")
	registerCreatureEvent(cid, "dropevent")
	registerCreatureEvent(cid, "dropVorga")
	registerCreatureEvent(cid, "dropAzrak")
	registerCreatureEvent(cid, "AutoLooting")
	registerCreatureEvent(cid, "AutoLootingKill")
	registerCreatureEvent(cid, "GameStore")
	registerCreatureEvent(cid, "StorageBonus")
	registerCreatureEvent(cid, "StorageBonusThink")
	registerCreatureEvent(cid, "dropRare")
	registerCreatureEvent(cid, "magicConverter")
	registerCreatureEvent(cid, "OutfitBonusThink")
	registerCreatureEvent(cid, "OutfitBonusLogin")

    if (InitArenaScript ~= 0) then
    InitArenaScript = 1
    -- make arena rooms free
        for i = 42300, 42309 do
            setGlobalStorageValue(i, 0)
            setGlobalStorageValue(i+100, 0)
        end
    end
	doPlayerSendTextMessage(cid, TALKTYPE_PRIVATE, "Trading is allowed, but we are not responsible for losses.")
	doPlayerSendTextMessage(cid, TALKTYPE_PRIVATE, "The NPC Hermes Muambeiro buys all items from the Green Djinns, Blue Djinns and Rashid at half price. No need for access, it is to the right of Thais's DP.")
	doPlayerSendTextMessage(cid, TALKTYPE_PRIVATE, "New feature: to enable exp sharing use the !sharing command")
	
	
		registerCreatureEvent(cid, "ArenaKill")
	-- if he did not make full arena 1 he must start from zero
	if getPlayerStorageValue(cid, 42309) < 1 then
		for i = 42300, 42309 do
			setPlayerStorageValue(cid, i, 0)
		end
	end
	-- if he did not make full arena 2 he must start from zero
	if getPlayerStorageValue(cid, 42319) < 1 then
		for i = 42310, 42319 do
			setPlayerStorageValue(cid, i, 0)
		end
	end
	-- if he did not make full arena 3 he must start from zero
	if getPlayerStorageValue(cid, 42329) < 1 then
		for i = 42320, 42329 do
			setPlayerStorageValue(cid, i, 0)
		end
	end
	if getPlayerStorageValue(cid, 42355) == -1 then
		setPlayerStorageValue(cid, 42355, 0) -- did not arena level
	end
	setPlayerStorageValue(cid, 42350, 0) -- time to kick 0
	setPlayerStorageValue(cid, 42352, 0) -- is not in arena
return true
end

