Task = {}
local monsters = {
                [1] = {
					id = 1,
					monster = "Acolyte of the Cult", -- OK
					image = "Acolyte_of_the_Cult.png",
					exp = 300,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97001,
					strQuant = 87001
				},

				[2] = {
					id = 2,
					monster = "Adept of the Cult", -- OK
					image = "Adept_of_the_Cult.png",
					exp = 400,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97002,
					strQuant = 87002
				},

				[3] = {
					id = 3, 
					monster = "Amazon", -- OK
					image = "Amazon.png",
					exp = 60,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97003,
					strQuant = 87003
				},

				[4] = {
					id = 4,
					monster = "Ancient Scarab", -- OK
					image = "Ancient_Scarab.png",
					exp = 720,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97004,
					strQuant = 87004
				},

				[5] = {
					id = 5,
					monster = "Assassin",
					image = "Assassin.png", -- OK
					exp = 105,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97005,
					strQuant = 87005
				},

				[6] = {
					id = 6,
					monster = "Bandit", -- OK
					image = "Bandit.png",
					exp = 65,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97006,
					strQuant = 87006
				},

				[7] = {
					id = 7,
					monster = "Banshee", -- OK
					image = "Banshee.png",
					exp = 900,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97007,
					strQuant = 87007
				},

				[8] = {
					id = 8,
					monster = "Barbarian Bloodwalker", -- OK
					image = "Barbarian_Bloodwalker.png",
					exp = 195,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97008,
					strQuant = 87008
				},

				[9] = {
					id = 9,
					monster = "Barbarian Brutetamer", -- OK
					image = "Barbarian_Brutetamer.png",
					exp = 90,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97009,
					strQuant = 87009
				},

				[10] = {
					id = 10,
					monster = "Barbarian Headsplitter", -- OK
					image = "Barbarian_Headsplitter.png",
					exp = 85,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97010,
					strQuant = 87010
				},

				[11] = {
					id = 11,
					monster = "Barbarian Skullhunter", -- OK
					image = "Barbarian_Skullhunter.png",
					exp = 85,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97011,
					strQuant = 87011
				},

				[12] = {
					id = 12,
					monster = "Behemoth", -- OK
					image = "Behemoth.png",
					exp = 2500,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97012,
					strQuant = 87012
				},

				[13] = {
					id = 13,
					monster = "Beholder", -- OK
					image = "Beholder.png",
					exp = 170,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97013,
					strQuant = 87013
				},

				[14] = {
					id = 14,
					monster = "Betrayed Wraith", -- OK
					image = "Betrayed_Wraith.png",
					exp = 3500,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97014,
					strQuant = 87014
				},

				[15] = {
					id = 15,
					monster = "Black Knight", -- OK
					image = "Black_Knight.png",
					exp = 1600,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97015,
					strQuant = 87015
				},

				[16] = {
					id = 16,
					monster = "Blightwalker", -- OK
					image = "Blightwalker.png",
					exp = 5850,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97016,
					strQuant = 87016
				},

				[17] = {
					id = 17,
					monster = "Blood Crab", -- OK
					image = "Blood_Crab.png",
					exp = 160,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97017,
					strQuant = 87017
				},

				[18] = {
					id = 18,
					monster = "Blue Djinn", -- OK
					image = "Blue_Djinn.png",
					exp = 215,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97018,
					strQuant = 87018
				},

				[19] = {
					id = 19,
					monster = "Bog Raider", -- OK
					image = "Bog_Raider.png",
					exp = 800,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97019,
					strQuant = 87019
				},

				[20] = {
					id = 20,
					monster = "Bonebeast", -- OK
					image = "Bonebeast.png",
					exp = 580,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97020,
					strQuant = 87020
				},

				[21] = {
					id = 21,
					monster = "Braindeath", -- OK
					image = "Braindeath.png",
					exp = 985,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97021,
					strQuant = 87021
				},

				[22] = {
					id = 22,
					monster = "Carniphila", -- OK
					image = "Carniphila.png",
					exp = 150,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97022,
					strQuant = 87022
				},				

				[23] = {
					id = 23,
					monster = "Cave Rat", -- OK
					image = "cave_rat.png",
					exp = 10,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97023,
					strQuant = 87023
				},

				[24] = {
					id = 24,
					monster = "Crocodile", -- OK
					image = "Crocodile.png", 
					exp = 40,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97024,
					strQuant = 87024
				},

				[25] = {
					id = 25,
					monster = "Crypt Shambler", -- OK
					image = "Crypt_Shambler.png",
					exp = 195,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97025,
					strQuant = 87025
				},

				[26] = {
					id = 26,
					monster = "Crystal Spider", -- OK
					image = "Crystal_Spider.png",
					exp = 900,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97026,
					strQuant = 87026
				},

				[27] = {
					id = 27,
					monster = "Cyclops", -- OK
					image = "Cyclops.png",
					exp = 185,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97027,
					strQuant = 87027
				},

				[28] = {
					id = 28,
					monster = "Damaged Worker Golem", -- OK
					image = "Damaged_Worker_Golem.png",
					exp = 95,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97028,
					strQuant = 87028
				},

				[29] = {
					id = 29,
					monster = "Dark Torturer", -- OK
					image = "Dark_Torturer.png",
					exp = 4650,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97029,
					strQuant = 87029
				},

				[30] = {
					id = 30,
					monster = "Dark Apprentice", -- OK
					image = "Dark_Apprentice.png",
					exp = 100,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97030,
					strQuant = 87030
				},

				[31] = {
					id = 31,
					monster = "Dark Magician", -- OK
					image = "Dark_Magician.png",
					exp = 185,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97031,
					strQuant = 87031
				},

				[32] = {
					id = 32,
					monster = "Dark Monk", -- OK
					image = "Dark_Monk.png",
					exp = 145,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97032,
					strQuant = 87032
				},

				[33] = {
					id = 33,
					monster = "Defiler", -- OK
					image = "Defiler.png",
					exp = 3700,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97033,
					strQuant = 87033
				},
				
				[34] = {
					id = 34,
					monster = "Demon", -- OK
					image = "Demon.png",
					exp = 6000,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97034,
					strQuant = 87034
				},

				[35] = {
					id = 35,
					monster = "Demon Skeleton", -- OK
					image = "Demon_Skeleton.png",
					exp = 240,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97035,
					strQuant = 87035
				},

				[36] = {
					id = 36,
					monster = "Destroyer", -- OK
					image = "Destroyer.png",
					exp = 2500,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97036,
					strQuant = 87036
				},

				[37] = {
					id = 37,
					monster = "Devil Eye", -- OK
					image = "Devil_Eye.png",
					exp = 2450,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97037,
					strQuant = 87037
				},

				[38] = {
					id = 38,
					monster = "Diabolic Imp", -- OK
					image = "Diabolic_Imp.png",
					exp = 2900,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97038,
					strQuant = 87038
				},

				[39] = {
					id = 39,
					monster = "Dragon Lord", -- OK
					image = "Dragon_Lord.png",
					exp = 2100,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97039,
					strQuant = 87039
				},

				[40] = {
					id = 40,
					monster = "Dragon", -- OK
					image = "Dragon.png",
					exp = 700,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97040,
					strQuant = 87040
				},

				[41] = {
					id = 41,
					monster = "Dragon Hatchling", -- OK
					image = "Dragon_Hatchling.png",
					exp = 185,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97041,
					strQuant = 87041
				},

				[42] = {
					id = 42,
					monster = "Dragon Lord Hatchling", -- OK
					image = "Dragon_Lord_Hatchling.png",
					exp = 645,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97042,
					strQuant = 87042
				},

				[43] = {
					id = 43,
					monster = "Dwarf Guard", -- OK
					image = "Dwarf_Guard.png",
					exp = 165,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97043,
					strQuant = 87043
				},

				[44] = {
					id = 44,
					monster = "Dwarf Soldier", -- OK
					image = "Dwarf_Soldier.png",
					exp = 70,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97044,
					strQuant = 87044
				},

				[45] = {
					id = 45,
					monster = "Dwarf", -- OK
					image = "Dwarf.png",
					exp = 45,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97045,
					strQuant = 87045
				},

				[46] = {
					id = 46,
					monster = "Earth Elemental", -- OK
					image = "Earth_Elemental.png",
					exp = 450,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97046,
					strQuant = 87046
				},

				[47] = {
					id = 47,
					monster = "Elder Beholder", -- OK
					image = "Elder_Beholder.png",
					exp = 280,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97047,
					strQuant = 87047
				},

				[48] = {
					id = 48,
					monster = "Elf", -- OK
					image = "Elf.png",
					exp = 42,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97048,
					strQuant = 87048
				},

				[49] = {
					id = 49,
					monster = "Elf Arcanist", -- OK
					image = "Elf_Arcanist.png",
					exp = 175,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97049,
					strQuant = 87049
				},

				[50] = {
					id = 50,
					monster = "Elf Scout", -- OK
					image = "Elf_Scout.png",
					exp = 75,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97050,
					strQuant = 87050
				},

				[51] = {
					id = 51,
					monster = "Enlightened of the Cult", -- OK
					image = "Enlightened_of_the_Cult.png",
					exp = 500,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97051,
					strQuant = 87051
				},
				
				[52] = {
					id = 52,
					monster = "Fire Elemental", -- OK
					image = "Fire_Elemental.png",
					exp = 220,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97052,
					strQuant = 87052
				},

				[53] = {
					id = 53,
					monster = "Frost Dragon", -- OK
					image = "Frost_Dragon.png",
					exp = 2100,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97053,
					strQuant = 87053
				},

				[54] = {
					id = 54,
					monster = "Frost Dragon Hatchling", -- OK
					image = "Frost_Dragon_Hatchling.png",
					exp = 745,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97054,
					strQuant = 87054
				},

				[55] = {
					id = 55,
					monster = "Frost Giant", -- OK
					image = "Frost_Giant.png",
					exp = 150,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97055,
					strQuant = 87055
				},

				[56] = {
					id = 56,
					monster = "Frost Giantess", -- OK
					image = "Frost_Giantess.png",
					exp = 150,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97056,
					strQuant = 87056
				},

				[57] = {
					id = 57,
					monster = "Frost Troll", -- OK
					image = "Frost_Troll.png",
					exp = 23,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97057,
					strQuant = 87057
				},

				[58] = {
					id = 58,
					monster = "Ghoul", -- OK
					image = "Ghoul.png",
					exp = 85,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97058,
					strQuant = 87058
				},

				[59] = {
					id = 59,
					monster = "Giant Spider", -- OK
					image = "Giant_Spider.png",
					exp = 900,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97059,
					strQuant = 87059
				},

				[60] = {
					id = 60,
					monster = "Gladiator", -- OK
					image = "Gladiator.png",
					exp = 90,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97060,
					strQuant = 87060
				},

				[61] = {
					id = 61,
					monster = "Goblin", -- OK
					image = "Goblin.png",
					exp = 25,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97061,
					strQuant = 87061
				},

				[62] = {
					id = 62,
					monster = "Green Djinn", -- OK
					image = "Green_Djinn.png",
					exp = 215,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97062,
					strQuant = 87062
				},

				[63] = {
					id = 63,
					monster = "Grim Reaper", -- OK
					image = "Grim_Reaper.png",
					exp = 5500,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97063,
					strQuant = 87063
				},

				[64] = {
					id = 64,
					monster = "Hand Of Cursed Fate", -- OK
					image = "Hand_Of_Cursed_Fate.png",
					exp = 5000,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97064,
					strQuant = 87064
				},

				[65] = {
					id = 65,
					monster = "Hellfire Fighter", -- OK
					image = "Hellfire_Fighter.png",
					exp = 3120,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97065,
					strQuant = 87065
				},

				[66] = {
					id = 66,
					monster = "Hellhound", -- OK
					image = "Hellhound.png",
					exp = 5440,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97066,
					strQuant = 87066
				},

				[67] = {
					id = 67,
					monster = "Hellspawn", -- OK
					image = "Hellspawn.png",
					exp = 2550,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97067,
					strQuant = 87067
				},

				[68] = {
					id = 68,
					monster = "Hero", -- OK
					image = "Hero.png",
					exp = 1200,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97068,
					strQuant = 87068
				},

				[69] = {
					id = 69,
					monster = "Hunter", -- OK
					image = "Hunter.png",
					exp = 150,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97069,
					strQuant = 87069
				},

				[70] = {
					id = 70,
					monster = "Hydra", -- OK
					image = "Hydra.png",
					exp = 2100,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97070,
					strQuant = 87070
				},

				[71] = {
					id = 71,
					monster = "Ice Golem", -- OK
					image = "Ice_Golem.png",
					exp = 295,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97071,
					strQuant = 87071
				},

				[72] = {
					id = 72,
					monster = "Infernalist", -- OK
					image = "Infernalist.png",
					exp = 4000,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97072,
					strQuant = 87072
				},

				[73] = {
					id = 73,
					monster = "Island Troll", -- OK
					image = "Island_Troll.png",
					exp = 20,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97073,
					strQuant = 87073
				},

				[74] = {
					id = 74,
					monster = "Juggernaut", -- OK
					image = "Juggernaut.png",
					exp = 11200,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97074,
					strQuant = 87074
				},

				[75] = {
					id = 75,
					monster = "Kongra", -- OK
					image = "Kongra.png",
					exp = 115,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97075,
					strQuant = 87075
				},

				[76] = {
					id = 76,
					monster = "Larva", -- OK
					image = "Larva.png",
					exp = 44,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97076,
					strQuant = 87076
				},

				[77] = {
					id = 77,
					monster = "Lizard Sentinel", -- OK
					image = "Lizard_Sentinel.png",
					exp = 110,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97077,
					strQuant = 87077
				},

				[78] = {
					id = 78,
					monster = "Lizard Snakecharmer", -- OK
					image = "Lizard_Snakecharmer.png",
					exp = 210,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97078,
					strQuant = 87078
				},

				[79] = {
					id = 79,
					monster = "Lizard Templar", -- OK
					image = "Lizard_Templar.png",
					exp = 155,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97079,
					strQuant = 87079
				},

				[80] = {
					id = 80,
					monster = "Lost Soul", -- OK
					image = "Lost_Soul.png",
					exp = 4000,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97080,
					strQuant = 87080
				},

				[81] = {
					id = 81,
					monster = "Mad Scientist", -- OK
					image = "Mad_Scientist.png",
					exp = 205,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97081,
					strQuant = 87081
				},

				[82] = {
					id = 82,
					monster = "Mammoth", -- OK
					image = "Mammoth.png",
					exp = 160,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97082,
					strQuant = 87082
				},

				[83] = {
					id = 83,
					monster = "Medusa", -- OK
					image = "Medusa.png",
					exp = 4050,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97083,
					strQuant = 87083
				},

				[84] = {
					id = 84,
					monster = "Merlkin", -- OK
					image = "Merlkin.png",
					exp = 145,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97084,
					strQuant = 87084
				},

				[85] = {
					id = 85,
					monster = "Minotaur", -- OK
					image = "Minotaur.png",
					exp = 50,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97085,
					strQuant = 87085
				},

				[86] = {
					id = 86,
					monster = "Minotaur Archer", -- OK
					image = "Minotaur_Archer.png",
					exp = 65,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97086,
					strQuant = 87086
				},

				[87] = {
					id = 87,
					monster = "Minotaur Guard", -- OK
					image = "Minotaur_Guard.png",
					exp = 160,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97087,
					strQuant = 87087
				},

				[88] = {
					id = 88,
					monster = "Minotaur Mage", -- OK
					image = "Minotaur_Mage.png",
					exp = 150,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97088,
					strQuant = 87088
				},

				[89] = {
					id = 89,
					monster = "Monk", -- OK
					image = "Monk.png",
					exp = 200,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97089,
					strQuant = 87089
				},

				[90] = {
					id = 90,
					monster = "Mummy", -- OK
					image = "Mummy.png",
					exp = 150,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97090,
					strQuant = 87090
				},

				[91] = {
					id = 91,
					monster = "Mutated Bat", -- OK
					image = "Mutated_Bat.png",
					exp = 615,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97091,
					strQuant = 87091
				},

				[92] = {
					id = 92,
					monster = "Mutated Human", -- OK
					image = "Mutated_Human.png",
					exp = 150,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97092,
					strQuant = 87092
				},

				[93] = {
					id = 93,
					monster = "Mutated Rat", -- OK
					image = "Mutated_Rat.png",
					exp = 450,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97093,
					strQuant = 87093
				},

				[94] = {
					id = 94,
					monster = "Necromancer", -- OK
					image = "Necromancer.png",
					exp = 580,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97094,
					strQuant = 87094
				},

				[95] = {
					id = 95,
					monster = "Nightmare", -- OK
					image = "Nightmare.png",
					exp = 1666,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97095,
					strQuant = 87095
				},

				[96] = {
					id = 96,
					monster = "Nightmare Scion", -- OK
					image = "Nightmare_Scion.png",
					exp = 1350,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97096,
					strQuant = 87096
				},

				[97] = {
					id = 97,
					monster = "Nomad", -- OK
					image = "Nomad.png",
					exp = 60,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97097,
					strQuant = 87097
				},

				[98] = {
					id = 98,
					monster = "Novice of the Cult", -- OK
					image = "Novice_of_the_Cult.png",
					exp = 100,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97098,
					strQuant = 87098
				},

				[99] = {
					id = 99,
					monster = "Orc", -- OK
					image = "Orc.png",
					exp = 25,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97099,
					strQuant = 87099
				},

				[100] = {
					id = 100,
					monster = "Orclops", -- OK
					image = "Orclops.png",
					exp = 1500,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97100,
					strQuant = 87100
				},

				[101] = {
					id = 101,
					monster = "Orclops Berserker", -- OK
					image = "Orclops_Berserker.png",
					exp = 3200,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97101,
					strQuant = 87101
				},

				[102] = {
					id = 102,
					monster = "Orclops Rockthrower", -- OK
					image = "Orclops_Rockthrower.png",
					exp = 2200,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97102,
					strQuant = 87102
				},

				[103] = {
					id = 103,
					monster = "Orc Berserker", -- OK
					image = "Orc_Berserker.png",
					exp = 195,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97103,
					strQuant = 87103
				},

				[104] = {
					id = 104,
					monster = "Orc Leader", -- OK
					image = "Orc_Leader.png",
					exp = 270,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97104,
					strQuant = 87104
				},

				[105] = {
					id = 105,
					monster = "Orc Rider", -- OK
					image = "Orc_Rider.png",
					exp = 110,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97105,
					strQuant = 87105
				},

				[106] = {
					id = 106,
					monster = "Orc Shaman", -- OK
					image = "Orc_Shaman.png",
					exp = 110,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97106,
					strQuant = 87106
				},

				[107] = {
					id = 107,
					monster = "Orc Spearman", -- OK
					image = "Orc_Spearman.png",
					exp = 38,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97107,
					strQuant = 87107
				},

				[108] = {
					id = 108,
					monster = "Orc Warlord", -- OK
					image = "Orc_Warlord.png",
					exp = 670,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97108,
					strQuant = 87108
				},

				[109] = {
					id = 109,
					monster = "Orc Warrior", -- OK
					image = "Orc_Warrior.png",
					exp = 50,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97109,
					strQuant = 87109
				},

				[110] = {
					id = 110,
					monster = "Phantasm", -- OK
					image = "Phantasm.png",
					exp = 4400,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97110,
					strQuant = 87110
				},

				[111] = {
					id = 111,
					monster = "Pirate Buccaneer", -- OK
					image = "Pirate_Buccaneer.png",
					exp = 250,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97111,
					strQuant = 87111
				},

				[112] = {
					id = 112,
					monster = "Pirate Corsair", -- OK
					image = "Pirate_Corsair.png",
					exp = 350,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97112,
					strQuant = 87112
				},

				[113] = {
					id = 113,
					monster = "Pirate Cutthroat", -- OK
					image = "Pirate_Cutthroat.png",
					exp = 175,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97113,
					strQuant = 87113
				},

				[114] = {
					id = 114,
					monster = "Pirate Marauder", -- OK
					image = "Pirate_Marauder.png",
					exp = 125,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97114,
					strQuant = 87114
				},

				[115] = {
					id = 115,
					monster = "Plaguesmith", -- OK
					image = "Plaguesmith.png",
					exp = 3555,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97115,
					strQuant = 87115
				},

				[116] = {
					id = 116,
					monster = "Priestess",
					image = "Priestess.png",
					exp = 420,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97116,
					strQuant = 87116
				},

				[117] = {
					id = 117,
					monster = "Quara Constrictor Scout", -- OK
					image = "Quara_Constrictor_Scout.png",
					exp = 200,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97117,
					strQuant = 87117
				},

				[118] = {
					id = 118,
					monster = "Quara Hydromancer Scout", -- OK
					image = "Quara_Hydromancer_Scout.png",
					exp = 800,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97118,
					strQuant = 87118
				},

				[119] = {
					id = 119,
					monster = "Quara Mantassin Scout", -- OK
					image = "Quara_Mantassin_Scout.png",
					exp = 100,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97119,
					strQuant = 87119
				},

				[120] = {
					id = 120,
					monster = "Quara Pincher Scout", -- OK
					image = "Quara_Pincher_Scout.png",
					exp = 600,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97120,
					strQuant = 87120
				},

				[121] = {
					id = 121,
					monster = "Quara Predator Scout", -- OK
					image = "Quara_Predator_Scout.png",
					exp = 400,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97121,
					strQuant = 87121
				},

				[122] = {
					id = 122,
					monster = "Quara Constrictor", -- OK
					image = "Quara_Constrictor.png",
					exp = 250,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97122,
					strQuant = 87122
				},

				[123] = {
					id = 123,
					monster = "Quara Hydromancer", -- OK
					image = "Quara_Hydromancer.png",
					exp = 800,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97123,
					strQuant = 87123
				},

				[124] = {
					id = 124,
					monster = "Quara Mantassin", -- OK
					image = "Quara_Mantassin.png",
					exp = 400,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97124,
					strQuant = 87124
				},

				[125] = {
					id = 125,
					monster = "Quara Pincher", -- OK
					image = "Quara_Pincher.png",
					exp = 1200,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97125,
					strQuant = 87125
				},

				[126] = {
					id = 126,
					monster = "Quara Predator", -- OK
					image = "Quara_Predator.png",
					exp = 1600,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97126,
					strQuant = 87126
				},

				[127] = {
					id = 127,
					monster = "Rotworm", -- OK
					image = "Rotworm.png",
					exp = 40,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97127,
					strQuant = 87127
				},

				[128] = {
					id = 128,
					monster = "Scarab", -- OK
					image = "Scarab.png",
					exp = 120,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97128,
					strQuant = 87128
				},

				[129] = {
					id = 129,
					monster = "Sea Serpent", -- OK
					image = "Sea_Serpent.png",
					exp = 2300,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97129,
					strQuant = 87129
				},

				[130] = {
					id = 130,
					monster = "Serpent Spawn", -- OK
					image = "Serpent_Spawn.png",
					exp = 3050,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97130,
					strQuant = 87130
				},

				[131] = {
					id = 131,
					monster = "Sibang", -- OK
					image = "Sibang.png",
					exp = 105,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97131,
					strQuant = 87131
				},

				[132] = {
					id = 132,
					monster = "Skeleton", -- OK
					image = "Skeleton.png",
					exp = 35,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97132,
					strQuant = 87132
				},

				[133] = {
					id = 133,
					monster = "Skull Demon", -- OK
					image = "Skull_Demon.png",
					exp = 6500,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97133,
					strQuant = 87133
				},

				[134] = {
					id = 134,
					monster = "Smuggler", -- OK
					image = "Smuggler.png",
					exp = 48,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97134,
					strQuant = 87134
				},

				[135] = {
					id = 135,
					monster = "Son Of Verminor", -- OK
					image = "Son_Of_Verminor.png",
					exp = 5900,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97135,
					strQuant = 87135
				},

				[136] = {
					id = 136,
					monster = "Stalker", -- OK
					image = "Stalker.png",
					exp = 90,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97136,
					strQuant = 87136
				},

				[137] = {
					id = 137,
					monster = "Swamp Troll", -- OK
					image = "Swamp_Troll.png",
					exp = 25,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97137,
					strQuant = 87137
				},

				[138] = {
					id = 138,
					monster = "Tarantula", -- OK
					image = "Tarantula.png",
					exp = 120,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97138,
					strQuant = 87138
				},

				[139] = {
					id = 139,
					monster = "Terror Bird", -- OK
					image = "Terror_Bird.png",
					exp = 150,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97139,
					strQuant = 87139
				},

				[140] = {
					id = 140,
					monster = "Tortoise", -- OK
					image = "Tortoise.png",
					exp = 90,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97140,
					strQuant = 87140
				},

				[141] = {
					id = 141,
					monster = "Troll", -- OK
					image = "Troll.png",
					exp = 20,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97141,
					strQuant = 87141
				},

				[142] = {
					id = 142,
					monster = "Undead Dragon", -- OK
					image = "Undead_Dragon.png",
					exp = 7200,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97142,
					strQuant = 87142
				},

				[143] = {
					id = 143,
					monster = "Valkyrie", -- OK
					image = "Valkyrie.png",
					exp = 85,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97143,
					strQuant = 87143
				},

				[144] = {
					id = 144,
					monster = "Vampire", -- OK
					image = "Vampire.png",
					exp = 305,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97144,
					strQuant = 87144
				},

				[145] = {
					id = 145,
					monster = "Warlock", -- OK
					image = "Warlock.png",
					exp = 4000,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97145,
					strQuant = 87145
				},

				[146] = {
					id = 146,
					monster = "War Golem", -- OK
					image = "War_Golem.png",
					exp = 2310,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97146,
					strQuant = 87146
				},

				[147] = {
					id = 147,
					monster = "War Wolf", -- OK
					image = "War_Wolf.png",
					exp = 55,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97147,
					strQuant = 87147
				},
				
				[148] = {
					id = 148,
					monster = "Wasp", -- OK
					image = "Wasp.png",
					exp = 24,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97148,
					strQuant = 87148
				},

				[149] = {
					id = 149,
					monster = "Wild Warrior", -- OK
					image = "Wild_Warrior.png",
					exp = 60,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97149,
					strQuant = 87149
				},

				[150] = {
					id = 150,
					monster = "Witch", -- OK
					image = "Witch.png",
					exp = 120,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97150,
					strQuant = 87150
				},

				[151] = {
					id = 151,
					monster = "Worker Golem", -- OK
					image = "Worker_Golem.png",
					exp = 1250,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97151,
					strQuant = 87151
				},

				[152] = {
					id = 152,
					monster = "Wyvern", -- OK
					image = "Wyvern.png",
					exp = 515,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97152,
					strQuant = 87152
				},

				[153] = {
					id = 153,
					monster = "Young Sea Serpent",
					image = "Young_Sea_Serpent.png", -- OK
					exp = 1000,
					gold = 0,
					divExp = 3,
					divGold = 1,
					minKill = 50,
					maxKill = 1000,
					strStart = 97153,
					strQuant = 87153
				}
					
			}	

function Task:getInfo(Aid)
  local retorno = {}
  for l = 1, (#monsters) do 
	  if monsters[l].id == Aid then
      table.insert(retorno, {
							gold      = monsters[l].gold,
              exp       = monsters[l].exp,
              strStart  = monsters[l].strStart,
              strQuant  = monsters[l].strQuant
						}
				)
      break
    end
  end
  return json.encode(retorno)
end 		

function Task:getMonster(AMonster)	
  local retorno = {}
  local valid = false 
    for l = 1, (#monsters) do 
	    if monsters[l].monster == AMonster then
			table.insert(retorno, {
									gold      = monsters[l].gold,
									exp       = monsters[l].exp,
									strStart  = monsters[l].strStart,
									strQuant  = monsters[l].strQuant
								}  
						)
						valid = true			
			break
    	end
    end	

  if valid then 	
    return json.encode(retorno)
  else 
	return false
  end		
end 


function Task:calculateTask(AMonster, AQuant)
  local money   = 0
  local exp     = 0
  local divexp  = 0
  local divgold = 0
  local minkill = 0
  local retorno = {}
  for l = 1, (#monsters) do 
	  if monsters[l].monster == AMonster then
      money   = monsters[l].gold
      exp     = monsters[l].exp
      divexp  = monsters[l].divExp
      divgold = monsters[l].divGold  
      minkill = monsters[l].minKill
      break
    end
  end

  if tonumber(AQuant) <= 0 then 
		return false
	end	

	local calcgold  = tonumber(money) / tonumber(divgold)
	local calcexp   = tonumber(exp) / tonumber(divexp)

	local rewardgold = calcgold * tonumber(AQuant)
	local rewardexp  = calcexp  * tonumber(AQuant)

  table.insert(retorno, {
      gold      = rewardgold,
      exp       = rewardexp
    }
  )
	
  return json.encode(retorno)

end	