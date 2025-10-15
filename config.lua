	-- TESTE DE NOVO FRAG SISTEM
		-- Owner Data
	ownerName = "DWTEAM"
	ownerEmail = "suport@thaloria.com"
	url = "https://thaloria.com"
	location = "Brasil"

	-- Messages
	motd = "Welcome to the Thaloria!"
	serverName = "Thaloria"
	loginMessage = ""
	displayGamemastersWithOnlineCommand = false

	-- MySql
	sqlType = "mysql"
	sqlHost = "localhost"
	sqlPort = 3306
	sqlUser = "root"
	sqlPass = "w69498325"
	sqlDatabase = "europa"
	sqlFile = ""
	sqlKeepAlive = 0
	mysqlReadTimeout = 10
	mysqlWriteTimeout = 10
	mysqlReconnectionAttempts = 999
	encryptionType = "sha1"
	passwordType = "sha1"

	-- World / Ip / Port
	worldId = 0
	ip = "192.168.1.87"
	worldType = "open"
	bindOnlyGlobalAddress = false
	loginPort = 7171
	gamePort = "7172"
	statusPort = 7171
	loginOnlyWithLoginServer = false

	-- Account manager
	accountManager = false
	namelockManager = true
	newPlayerChooseVoc = true
	newPlayerSpawnPosX = 32097
	newPlayerSpawnPosY = 32219
	newPlayerSpawnPosZ = 7
	newPlayerTownId = 2
	newPlayerLevel = 1
	newPlayerMagicLevel = 0
	generateAccountNumber = false
	generateAccountSalt = false

	-- Limits on frags / Time
	fragsLimit = 1 * 10 * 60 * 60
	fragsSecondLimit = 1 * 10 * 60 * 60
	fragsThirdLimit =  1 * 10 * 60 * 60

	-- Red Skull Config
	fragsToRedSkull = 6
	fragsSecondToRedSkull = 50
	fragsThirdToRedSkull = 180

	-- Black Skull Config
	fragsToBlackSkull = 9
	fragsSecondToBlackSkull = 10
	fragsThirdToBlackSkull = 20
	blackSkulledDeathHealth = 40
	blackSkulledDeathMana = 0
	blackSkullLength = 3 * 24 * 60 * 60
	useBlackSkull = false

	-- Banishment Config
	-- killsBanLength works only if useBlackSkull option is disabled.
	notationsToBan = 3
	warningsToFinalBan = 4
	warningsToDeletion = 5
	banLength = 3 * 24 * 60 * 60
	killsBanLength = 1 * 24 * 60 * 60
	finalBanLength = 365 * 24 * 60 * 60
	ipBanLength = 365 * 24 * 60 * 60
	fragsToBanishment = 3
    broadcastBanishments = false
	
	-- Battle
	-- NOTE: showHealth/ManaChangeForMonsters inherites from showHealth/ManaChange.
	protectionLevel = 0
	pvpTileIgnoreLevelAndVocationProtection = false
	allowFightback = true
	pzLocked = 60 * 1000
	huntingDuration = 60 * 1000
	criticalHitMultiplier = 1
	displayCriticalHitNotify = false
	removeWeaponAmmunition = true
	removeWeaponCharges = true
	removeRuneCharges = true
	whiteSkullTime = 15 * 60 * 1000
	advancedFragList = true
	useFragHandler = true
	noDamageToSameLookfeet = false
	showHealthChange = true
	showManaChange = true
	showHealthChangeForMonsters = false
	showManaChangeForMonsters = false
	fieldOwnershipDuration = 5 * 1000
	stopAttackingAtExit = true
	loginProtectionPeriod = 1 * 1000
	deathLostPercent = 12
	stairhopDelay = 0
	pushCreatureDelay = 0.8 * 1000
	deathContainerId = 1987
	gainExperienceColor = 215
	addManaSpentInPvPZone = false
	recoverManaAfterDeathInPvPZone = false
	squareColor = 0
	
	-- RSA
	-- NOTE: These should not be changed unless you know what your doing!
	-- Prime1 - known as p; Prime2 - known as q; Public - known as e;
	-- Modulus - known as n; Private - known as d.
	-- How make custom client with custom RSA Key: http://vapus.net/customclient

	rsaPrime1 = "12874456664598686008745033155033328042315414678225615214275570540368579827839802567449914867730837238864672264974694347396160394853205509638496656600494863"
	rsaPrime2 = "11416928506056054444814229441703504793018099559116807176949552065811267253371717972843920621083376751837129039468945828107784132660475142108090906398317327"
	rsaPublic = "65537"
	rsaModulus = "146986751294040089864003469803218056846910971563427542715930271852393079631905615839200547880532369129713670165921136650284024235150534823921501212408902607401067535755306542024284115249008142058664207588393228305281421765889087577472223151956194151332120610713052887385160595861209980992640345561898707391201"
	rsaPrivate = "93601249347780171664621829024329804300608549174177717437579290560870543133770983893574555827183696129811714156957943100278521559268389159429634124214918906930428366039138580282881548645606668765238092348525976390487022745439630951624693415945336474652303792033857356169083232770050903929055833950210208917657"


    -- OTX Server Extras Features
		-- Battle
		optionalWarAttackableAlly = true
		fistBaseAttack = 7
		criticalHitChance = 7
		noDamageToGuildMates = false
			-- if true then no damage, if false then damage
		noDamageToPartyMembers = false
			-- if true then no damage, if false then damage

		-- Rook System
		rookLevelTo = 5
		rookLevelToLeaveRook = 8
		rookTownId = 12
		useRookSystem = false

		-- Paralyze delay
		paralyzeDelay = 1500

		-- GUI
		premiumDaysToAddByGui = 0

		-- Depot and Miscellaneous
		-- set playerFollowExhaust to 2000 if someone causes lags and kicks by following unreachable creatures too often
		useCapacity = true
		defaultDepotSize = 2000
		defaultDepotSizePremium = 5000
		enableProtectionQuestForGM = true
		cleanItemsInMap = false
		playerFollowExhaust = 2000

		-- 8.7x + config
		monsterSpawnWalkback = false
		allowBlockSpawn = true
		classicEquipmentSlots = true

		-- Summons and monsters
		NoShareExpSummonMonster = true

		-- Others
		enableLootBagDisplay = false
		attackImmediatelyAfterLoggingIn = false
		exhaustionNPC = true
		exhaustionInSecondsNPC = 1.0

		-- Old Configs
		tileHeightBlock = true
		useStamina = false
		autoStack = true
		runesHitTopCreature = false
		charlistBasicInfo = true
		classicDamageOnWeapons = true
		
		-- ConfigSpells
		noAttackHealingSimultaneus = true
		enableCooldowns = false

	-- Connection config
	loginTries = 5
	retryTimeout = 5 * 1000
	loginTimeout = 60 * 1000
	maxPlayers = 3000
	displayOnOrOffAtCharlist = true
	onePlayerOnlinePerAccount = true
	allowClones = 0
	statusTimeout = 1000
	replaceKickOnLogin = true
	forceSlowConnectionsToDisconnect = false
	premiumPlayerSkipWaitList = false
	packetsPerSecond = 70

	-- Deathlist
	deathListEnabled = true
	deathListRequiredTime = 0 * 60 * 1000
	deathAssistCount = 3
	maxDeathRecords = 3
	multipleNames = true

	-- Guilds
	-- NOTE: externalGuildWarsManagement supports Automatic Account Creator(webpage or whatever you want)
	externalGuildWarsManagement = false
	ingameGuildManagement = false
	levelToFormGuild = 8
	premiumDaysToFormGuild = 5
	guildNameMinLength = 4
	guildNameMaxLength = 20

	-- Houses
	buyableAndSellableHouses = true
	houseNeedPremium = false
	bedsRequirePremium = false
	levelToBuyHouse = 8
	housesPerAccount = 1
	houseRentAsPrice = false
	housePriceAsRent = false
	housePriceEachSquare = 2
	houseRentPeriod = "never"
	houseCleanOld = 365 * 24 * 60 * 60
	guildHalls = false
	houseSkipInitialRent = true
	houseProtection = true

	-- Item usage
	timeBetweenActions = 100
	timeBetweenExActions = 500
	timeBetweenCustomActions = 500
	checkCorpseOwner = false
	maximumDoorLevel = 999
	tradeLimit = 100
	canOnlyRopePlayers = false

	-- Map
	-- NOTE: storeTrash costs more memory, but will perform alot faster cleaning.
	-- houseDataStorage usage may be found at how-use-internal-functions.log
	mapAuthor = "DW TEAM"
	randomizeTiles = true
	houseDataStorage = "binary-tilebased"
	storeTrash = true
	cleanProtectedZones = true
	mapName = "world.otbm"

	-- Mailbox
	mailMaxAttempts = 5
	mailBlockPeriod = 30 * 60 * 1000
	mailAttemptsFadeTime = 5 * 60 * 1000
	mailboxDisabledTowns = "12"
		-- Example disable rook depot (temple) "4"
		-- mailboxDisabledTowns = "4"

	-- Startup
	-- For Linux use "-1" is default
	-- daemonize works only on *nix, same as niceLevel
	daemonize = false
	defaultPriority = "higher"
	niceLevel = 5
	serviceThreads = 1
	coresUsed = "-1" 
	startupDatabaseOptimization = true
	removePremiumOnInit = false
	confirmOutdatedVersion = false
	skipItemsVersionCheck = true

	-- Muted buffer
	maxMessageBuffer = 10

	-- Miscellaneous
	dataDirectory = "data/"
	logsDirectory = "data/logs/"
	disableOutfitsForPrivilegedPlayers = false
	bankSystem = true
	spellNameInsteadOfWords = false
	emoteSpells = false
	unifiedSpells = true
	promptExceptionTracerErrorBox = true
	storePlayerDirection = true
	savePlayerData = true
	monsterLootMessage = 3
	monsterLootMessageType = 22
	separateViplistPerCharacter = false
	vipListDefaultLimit = 100
	vipListDefaultPremiumLimit = 200

	-- Outfits
	allowChangeOutfit = true
	allowChangeColors = true
	allowChangeAddons = true
	addonsOnlyPremium = false

	-- Ghost mode
	ghostModeInvisibleEffect = true
	ghostModeSpellEffects = true

	-- Limits
	idleWarningTime = 14 * 60 * 1000
	idleKickTime = 30 * 60 * 1000
	expireReportsAfterReads = 1
	playerQueryDeepness = -1
	protectionTileLimit = 80
	houseTileLimit = 20
	tileLimit = 80

	-- Premium-related
	freePremium = true
	premiumForPromotion = false
	updatePremiumStateAtStartup = false

	-- Blessings
	blessings = true
	blessingOnlyPremium = false
	blessingReductionBase = 30
	blessingReductionDecrement = 5
	eachBlessReduction = 8
	useFairfightReduction = false
	pvpBlessingThreshold = 40
	fairFightTimeRange = 60

	-- Rates
	experienceStages = false
	rateExperience = 30.0
	rateExperienceFromPlayers = 0
	levelToOfflineTraining = 8
	rateSkill = 2.0
	rateSkillOffline = 0.5
	rateMagic = 2.0
	rateMagicOffline = 0.5
	rateLoot = 3
	rateSpawnMin = 8
	rateSpawnMax = 10
	formulaLevel = 5.0
	formulaMagic = 1.0
		-- Monster rates
		rateMonsterHealth = 1.0
		rateMonsterMana = 1.0
		rateMonsterAttack = 1.0
		rateMonsterDefense = 1.0

	-- Experience from players
	minLevelThresholdForKilledPlayer = 0.9
	maxLevelThresholdForKilledPlayer = 1.1

	-- Stamina System
	rateStaminaLoss = 0
	rateStaminaGain = 3
	rateStaminaThresholdGain = 12
	staminaRatingLimitTop = 40 * 60
	staminaRatingLimitBottom = 14 * 60
	staminaLootLimit = 14 * 60
	rateStaminaAboveNormal = 1.1
	rateStaminaUnderNormal = 1.1
	staminaThresholdOnlyPremium = true

	-- Party System
	experienceShareRadiusX = 30
	experienceShareRadiusY = 30
	experienceShareRadiusZ = 1
	experienceShareLevelDifference = 2 / 3
	extraPartyExperienceLimit = 0
	extraPartyExperiencePercent = 0
	experienceShareActivity = 2 * 60 * 1000

	-- Global save
	globalSaveEnabled = true
	globalSaveHour = 22
	globalSaveMinute = 00
	shutdownAtGlobalSave = true
	cleanMapAtGlobalSave = true

	-- Spawns
	minRateSpawn = 1
	maxRateSpawn = 1
	deSpawnRange = 2
	deSpawnRadius = 999999

	-- Summons
	maxPlayerSummons = 2
	teleportAllSummons = false
	teleportPlayerSummons = false

	-- Logs
	disableLuaErrors = false
	adminLogs = true
	displayPlayersLogging = true
	prefixChannelLogs = ""
	runFile = "run.log"
	outputLog = "out.log"
	truncateLogOnStartup = false
	logPlayersStatements = false

	-- Manager
	-- NOTE: managerPassword left blank disables manager.
	managerPort = 7171
	managerLogs = true
	managerPassword = ""
	managerLocalhostOnly = true
	managerConnectionsLimit = 1

	-- Admin
	-- NOTE: adminPassword left blank disables manager.
	-- Set to anything if you set adminRequireLogin to false.
	-- adminEncryption available options: rsa1024xtea;
	-- remember to set correct data!
	adminPort = 7171
	adminPassword = ""
	adminLocalhostOnly = true
	adminConnectionsLimit = 1
	adminRequireLogin = true
	adminEncryption = ""
	adminEncryptionData = ""

	-- Don't edit use at your own risk
	saveGlobalStorage = true
	bufferMutedOnSpellFailure = false
	
	-- additional exp percentage per party member
    extraPartyExperiencePercentPerMember = 60

    -- max members to multiply (set 0 to disable additional exp)
    extraPartyExperienceMemberLimit = 10
	
	-- Security KEY Otclient
	securityKey = "e11d7358491bbd34973ecedf77701a2f"

