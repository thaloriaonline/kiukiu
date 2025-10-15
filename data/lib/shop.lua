Shop = {}
local itens = {
					-- Thaloria ITEMS --	
					
					[1] = {
							id 		   = 8725,
							idmale 	   = 0,
							image 	   = 8514,
							name 	   = "Thaloria Necklace",
							price 	   = 10,
							idcategory  = 7921,
							description = "Fast regen amulet. This item does NOT PREVENT DROP. So that you don't lose items when you die, you must use it on an AOL."
						},
					
					[2] = {
							id 		   = 5772,
							idmale 	   = 0,
							image 	   = 5600,
							name 	   = "Thaloria Ring",
							price 	   = 10,
							idcategory  = 7921,
							description = "Fast Regen and +1 Magic Level."
						},
					
					[3] = {
							id 		   = 8095,
							idmale 	   = 0,
							image 	   = 7916,
							name 	   = "Thaloria Boots",
							price 	   = 10,
							idcategory  = 7921,
							description = "Fast Regen and +10 speed."
						},

					[4] = {
							id 		   = 2173,
							idmale 	   = 0,
							image 	   = 3057,
							name 	   = "Amulet of Loss",
							price 	   = 10,
							idcategory  = 7921,
							description = "An amulet that protects you from crying."
						},
					
					-- CASSINO COINS --	
					
					[5] = {
							id 		    = 8537,
							idmale 	    = 0,
							image 	    = 8325,
							name 	    = "Cassino Coin",
							price 	    = 25,
							idcategory  = 8325,
							activequant = true,
							description = "Coin to try your luck at the casino."
						},
					
					-- ACCESS ITEMS --
					
					[6] = {
						   id 		   = 8515,
						   idmale 	   = 0,
						   image 	   = 8301,
						   name 	   = "Rashid and Postman Access",
						   price 	   = 10,
						   idcategory  = 8602,
						   description = "Receive Rashid access and complete Postman in one click."
						},							
					
					[7] = {
							id 		    = 8514,
							idmale 	    = 0,
							image 	    = 8300,
							name 	    = "Blue Djinn Access",
							price 	    = 10,
							idcategory  = 8602,
							description = "This scroll gives you permission to sell or buy items from the Blue Djinn."
						},
					
					[8] = {
							id 		    = 8513,
							idmale 	    = 0,
							image 	    = 8299,
							name 	    = "Green Djinn Access",
							price 	    = 10,
							idcategory  = 8602,
							description = "This scroll gives you permission to sell or buy items from the Green Djinn."
						},
					
					[9] = {
							id 		   = 8814,
							idmale 	   = 0,
							image 	   = 8602,
							name 	   = "Avar Tar Book",
							price 	   = 15,
							idcategory  = 8602,
							description = "Ability to buy all available blessings at once from Avar Tar. They cost 10% more."
						},
						
					-- OUTFITS --
					-- GRUPO 1 --
					[10] = {
						id 		   = 8325,
						idmale 	   = 0,
						image 	   = 8146,
						name 	   = "Golden Outfit Addon",
						price 	   = 150,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
						},	
						
					[11] = {
						id 		   = 8587,
						idmale 	   = 1,
						image 	   = 8375,
						name 	   = "New Mage Outfit Doll",
						price 	   = 150,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },
					  
					[12] = {
						id 		   = 8588,
						idmale 	   = 1,
						image 	   = 8376,
						name 	   = "New Summoner Outfit Doll",
						price 	   = 150,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },		
					
					-- GRUPO 2 --
					[13] = {
						id 		   = 8330,
						idmale 	   = 1,
						image 	   = 8151,
						name 	   = "New Citizen Outfit Doll",
						price 	   = 20,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },
					
					[14] = {
						id 		   = 8553,
						idmale 	   = 1,
						image 	   = 8341,
						name 	   = "New Hunter Outfit Doll",
						price 	   = 20,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },
					
					[15] = {
						id 		   = 8556,
						idmale 	   = 1,
						image 	   = 8344,
						name 	   = "New Knight Outfit Doll",
						price 	   = 20,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },
					   
					[16] = {
						id 		   = 8557,
						idmale 	   = 1,
						image 	   = 8345,
						name 	   = "New Nobleman Outfit Doll",
						price 	   = 20,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },
					
					[17] = {
						id 		   = 8558,
						idmale 	   = 1,
						image 	   = 8346,
						name 	   = "New Warrior Outfit Doll",
						price 	   = 20,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },
					   
					[18] = {
						id 		   = 8328,
						idmale 	   = 1,
						image 	   = 8149,
						name 	   = "Druid Outfit Doll",
						price 	   = 20,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },
					
					[19] = {
						id 		   = 8327,
						idmale 	   = 1,
						image 	   = 8148,
						name 	   = "Oriental Outfit Doll",
						price 	   = 20,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },
					   
					[20] = {
						id 		   = 8560,
						idmale 	   = 1,
						image 	   = 8348,
						name 	   = "Wizzard Outfit Doll",
						price 	   = 20,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },
					
					-- GRUPO 3 --
					[21] = {
						id 		   = 8572,
						idmale 	   = 1,
						image 	   = 8360,
						name 	   = "Afflicted Outfit Doll",
						price 	   = 40,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },
					   
					[22] = {
						id 		   = 8329,
						idmale 	   = 1,
						image 	   = 8150,
						name 	   = "Assassin Outfit Doll",
						price 	   = 40,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },
					
					[23] = {
						id 		   = 8559,
						idmale 	   = 1,
						image 	   = 8347,
						name 	   = "Barbarian Outfit Doll",
						price 	   = 40,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },
					
					[24] = {
						id 		   = 8561,
						idmale 	   = 1,
						image 	   = 8349,
						name 	   = "Beggar Outfit Doll",
						price 	   = 40,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },
					
					[25] = {
						id 		   = 8562,
						idmale 	   = 1,
						image 	   = 8350,
						name 	   = "Brotherhood Outfit Doll",
						price 	   = 40,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },
					   
					[26] = {
						id 		   = 8563,
						idmale 	   = 1,
						image 	   = 8351,
						name 	   = "Demon Hunter Outfit Doll",
						price 	   = 40,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },
					   
					[27] = {
						id 		   = 8564,
						idmale 	   = 1,
						image 	   = 8352,
						name 	   = "Jester Outfit Doll",
						price 	   = 40,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },
					   
					[28] = {
						id 		   = 8567,
						idmale 	   = 1,
						image 	   = 8355,
						name 	   = "Pirate Outfit Doll",
						price 	   = 40,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },
					   
					[29] = {
						id 		   = 8568,
						idmale 	   = 1,
						image 	   = 8356,
						name 	   = "Shaman Outfit Doll",
						price 	   = 40,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },
					   
					-- GRUPO 4 --   
					[30] = {
						id 		   = 8577,
						idmale 	   = 1,
						image 	   = 8365,
						name 	   = "Elementalist Outfit Doll",
						price 	   = 60,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },
					   
					[31] = {
						id 		   = 8578,
						idmale 	   = 1,
						image 	   = 8366,
						name 	   = "Entrepreneur Outfit Doll",
						price 	   = 60,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   }, 
					   
					[32] = {
						id 		   = 8579,
						idmale 	   = 1,
						image 	   = 8367,
						name 	   = "Festive Outfit Doll",
						price 	   = 60,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },
					   
					[33] = {
						id 		   = 8582,
						idmale 	   = 1,
						image 	   = 8370,
						name 	   = "Insectoid Outfit Doll",
						price 	   = 60,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },
					   
					[34] = {
						id 		   = 8326,
						idmale 	   = 1,
						image 	   = 8147,
						name 	   = "Newly Wed Outfit Doll",
						price 	   = 60,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   }, 
					  
					[35] = {
						id 		   = 8565,
						idmale 	   = 1,
						image 	   = 8353,
						name 	   = "Nightmare Outfit Doll",
						price 	   = 60,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },
					   
					[36] = {
						id 		   = 8566,
						idmale 	   = 1,
						image 	   = 8354,
						name 	   = "Norseman Outfit Doll",
						price 	   = 60,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },
					   
					[37] = {
						id 		   = 8569,
						idmale 	   = 1,
						image 	   = 8357,
						name 	   = "Warmaster Outfit Doll",
						price 	   = 60,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },
					   
					[38] = {
						id 		   = 8570,
						idmale 	   = 1,
						image 	   = 8358,
						name 	   = "Wayfarer Outfit Doll",
						price 	   = 60,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },
					   
					[39] = {
						id 		   = 8571,
						idmale 	   = 1,
						image 	   = 8359,
						name 	   = "Yalaharian Outfit Doll",
						price 	   = 60,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },
					   
					-- GRUPO 5 --
					[40] = {
						id 		   = 8573,
						idmale 	   = 1,
						image 	   = 8361,
						name 	   = "Champion Outfit Doll",
						price 	   = 80,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },
					   
					[41] = {
						id 		   = 8574,
						idmale 	   = 1,
						image 	   = 8362,
						name 	   = "Chaos Acolyte Outfit Doll",
						price 	   = 80,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },					   
					
					[42] = {
						id 		   = 8575,
						idmale 	   = 1,
						image 	   = 8363,
						name 	   = "Crystal Warlord Outfit Doll",
						price 	   = 80,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },
					   
					[43] = {
						id 		   = 8576,
						idmale 	   = 1,
						image 	   = 8364,
						name 	   = "Death Herald Outfit Doll",
						price 	   = 80,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },  
					   
					[44] = {
						id 		   = 8580,
						idmale 	   = 1,
						image 	   = 8368,
						name 	   = "Grove Keeper Outfit Doll",
						price 	   = 80,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },
					   
					[45] = {
						id 		   = 8581,
						idmale 	   = 1,
						image 	   = 8369,
						name 	   = "Herbalist Outfit Doll",
						price 	   = 80,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },
					   
					[46] = {
						id 		   = 8583,
						idmale 	   = 1,
						image 	   = 8371,
						name 	   = "Lupine Warden Outfit Doll",
						price 	   = 80,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },					 
					
					[47] = {
						id 		   = 8584,
						idmale 	   = 1,
						image 	   = 8372,
						name 	   = "Makeshift Warrior Outfit Doll",
						price 	   = 80,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },
					
					[48] = {
						id 		   = 8585,
						idmale 	   = 1,
						image 	   = 8373,
						name 	   = "Soil Guardian Outfit Doll",
						price 	   = 80,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },
					
					
					[49] = {
						id 		   = 8586,
						idmale 	   = 1,
						image 	   = 8374,
						name 	   = "Spirit Caller Outfit Doll",
						price 	   = 80,
						idcategory  = 8347,
						description = "Outfit and all addons. (Male and Female)"
					   },
					 
					-- HOUSE - DECORATION --
					
					[50] = {
						id 		    = 8197,
						idmale 	    = 0,
						image 	    = 8071,
						name 	    = "Royal Closet",
						price 	    = 10,
						idcategory  = 8067,
						description = "A beautiful cabinet for you to store your things. It has 20 slots."
					},
					
					[51] = {
						id 		    = 8265,
						idmale 	    = 0,
						image 	    = 8073,
						name 	    = "Royal Chest",
						price 	    = 10,
						idcategory  = 8067,
						description = "A beautiful chest for you to store your treasures. It has 8 slots."
					},
					
					[52] = {
						id 		    = 8195,
						idmale 	    = 0,
						image 	    = 8067,
						name 	    = "Royal Chair",
						price 	    = 10,
						idcategory  = 8067,
						description = "A beautiful chair to relax in."
					},
					
					[53] = {
						id 		    = 8196,
						idmale 	    = 0,
						image 	    = 8069,
						name 	    = "Royal Table",
						price 	    = 10,
						idcategory  = 8067,
						description = "A marvelous table to serve food to your guests."
					},
					
					[54] = {
						id 		    = 8272,
						idmale 	    = 0,
						image 	    = 8116,
						name 	    = "Golden Box",
						price 	    = 20,
						idcategory  = 8067,
						description = "A chest with gold, purely decorative and does not function as a chest."
					},
					
					[55] = {
						id 		    = 8271,
						idmale 	    = 0,
						image 	    = 8115,
						name 	    = "Goldens Cub",
						price 	    = 10,
						idcategory  = 8067,
						description = "Decorative gold cubes to show that you possess great wealth."
					},
					
					[56] = {
						id 		    = 8191,
						idmale 	    = 0,
						image 	    = 8047,
						name 	    = "Bear Puff",
						price 	    = 10,
						idcategory  = 8067,
						description = "A giant teddy bear to gift to your beloved."
					},
					
					
					[57] = {
						id 		    = 8267,
						idmale 	    = 0,
						image 	    = 8108,
						name 	    = "Skillow Pet",
						price 	    = 10,
						idcategory  = 8067,
						description = "A very fast pet squirrel."
					},
					
					[58] = {
						id 		    = 8268,
						idmale 	    = 0,
						image 	    = 8111,
						name 	    = "Dodge Pet",
						price 	    = 10,
						idcategory  = 8067,
						description = "A very cute kitten for you to take care of when you are at home."
					},
					
					[59] = {
						id 		    = 8269,
						idmale 	    = 0,
						image 	    = 8112,
						name 	    = "Fish Pet",
						price 	    = 10,
						idcategory  = 8067,
						description = "Nothing better than taking care of a beautiful fish in an aquarium."
					},
					
					[60] = {
						id 		    = 8270,
						idmale 	    = 0,
						image 	    = 8114,
						name 	    = "Aquarius Pet",
						price 	    = 10,
						idcategory  = 8067,
						description = "An aquarium fish that can also be a beautiful lamp."
					},
					
					[61] = {
						id 		    = 8185,
						idmale 	    = 0,
						image 	    = 8593,
						name 	    = "Invigorating Bed",
						price 	    = 15,
						idcategory  = 8067,
						description = "A very invigorating bed, it will help you have a great night's sleep."
					},
					
					[62] = {
						id 		    = 8186,
						idmale 	    = 0,
						image 	    = 8592,
						name 	    = "Comfort Bed",
						price 	    = 15,
						idcategory  = 8067,
						description = "An extremely comfortable bed. You will have great nights of sleep."
					},
					
					[63] = {
						id 		    = 8193,
						idmale 	    = 0,
						image 	    = 8591,
						name 	    = "Royal Bed",
						price 	    = 15,
						idcategory  = 8067,
						description = "In this bed, you will sleep like a king or queen."
					},
					
					[64] = {
						id 		    = 8181,
						idmale 	    = 0,
						image 	    = 8001,
						name 	    = "Gold Tapestry",
						price 	    = 10,
						idcategory  = 8067,
						description = "A beautiful blue carpet with golden details."
					},
					
					[65] = {
						id 		    = 8182,
						idmale 	    = 0,
						image 	    = 8019,
						name 	    = "White Carmouce",
						price 	    = 10,
						idcategory  = 8067,
						description = "A white suede rug with fur. Very comfortable."
					},
					
					[66] = {
						id 		    = 8183,
						idmale 	    = 0,
						image 	    = 8022,
						name 	    = "Brown Carmouce",
						price 	    = 10,
						idcategory  = 8067,
						description = "A brown suede rug with fur. Very comfortable."
					},
					
					[67] = {
						id 		    = 8184,
						idmale 	    = 0,
						image 	    = 8024,
						name 	    = "Bear Tapestry",
						price 	    = 10,
						idcategory  = 8067,
						description = "A marvelous rug made of bear skin."
					},
					
					[68] = {
						id 		    = 8187,
						idmale 	    = 0,
						image 	    = 8038,
						name 	    = "Energy Tapestry",
						price 	    = 10,
						idcategory  = 8067,
						description = "A rug with energy details. Very beautiful."
					},
					
					[69] = {
						id 		    = 8188,
						idmale 	    = 0,
						image 	    = 8040,
						name 	    = "Red Tapestry",
						price 	    = 10,
						idcategory  = 8067,
						description = "A marvelous red carpet to decorate your floor."
					},
					
					[70] = {
						id 		    = 8189,
						idmale 	    = 0,
						image 	    = 8042,
						name 	    = "Fur Tapestry",
						price 	    = 10,
						idcategory  = 8067,
						description = "A beautiful synthetic fur rug, lovely for decorating your home."
					},
					
					[71] = {
						id 		    = 8192,
						idmale 	    = 0,
						image 	    = 8050,
						name 	    = "Boar Carmouce",
						price 	    = 10,
						idcategory  = 8067,
						description = "A beautiful rug made of boar skin."
					},
					
					[72] = {
						id 		    = 8273,
						idmale 	    = 0,
						image 	    = 8118,
						name 	    = "Balls Tapestry",
						price 	    = 10,
						idcategory  = 8067,
						description = "A unique rug made with several colorful balls."
					},
					
					[73] = {
						id 		    = 8274,
						idmale 	    = 0,
						image 	    = 8120,
						name 	    = "Cubs Tapestry",
						price 	    = 10,
						idcategory  = 8067,
						description = "A unique rug made with several colorful cubs."
					},
					
					[74] = {
						id 		    = 8275,
						idmale 	    = 0,
						image 	    = 8122,
						name 	    = "Flowers Camource",
						price 	    = 10,
						idcategory  = 8067,
						description = "A beautiful flower cambric for you to decorate your home."
					},
					
					-- BACKPACKS --
						
					[75] = {
						   id 		   = 8786,
						   idmale 	   = 0,
						   image 	   = 8575,
						   name 	   = "Thaloria's Lightpack",
						   price 	   = 15,
						   idcategory  = 8575,
						   description = "This backpack emits white light, has 28 slots, and weighs 5oz."
						},
						
					[76] = {
						   id 		   = 8769,
						   idmale 	   = 0,
						   image 	   = 8558,
						   name 	   = "Greenlight Backpack",
						   price 	   = 10,
						   idcategory  = 8575,
						   description = "This backpack emits green light, has 24 slots, and weighs 10oz."
						},
					
					[77] = {
						   id 		   = 8770,
						   idmale 	   = 0,
						   image 	   = 8559,
						   name 	   = "Yellowlight Backpack",
						   price 	   = 10,
						   idcategory  = 8575,
						   description = "This backpack emits yellow light, has 24 slots, and weighs 10oz."
						},
						
					[78] = {
						   id 		   = 8771,
						   idmale 	   = 0,
						   image 	   = 8560,
						   name 	   = "Bluelight Backpack",
						   price 	   = 10,
						   idcategory  = 8575,
						   description = "This backpack emits blue light, has 24 slots, and weighs 10oz."
						},
					
					[79] = {
						   id 		   = 8772,
						   idmale 	   = 0,
						   image 	   = 8561,
						   name 	   = "Redlight Backpack",
						   price 	   = 10,
						   idcategory  = 8575,
						   description = "This backpack emits red light, has 24 slots, and weighs 10oz."
						},
						
					[80] = {
							id 		   = 8718,
							idmale 	   = 0,
							image 	   = 8507,
							name 	   = "Key Ring",
							price 	   = 5,
							idcategory  = 8575,
							description = "A beautiful keychain, very large. 20 Slots, and weighs 0.50oz."
						},
					
					-- THINGS --	
						
					[81] = {
						id 		    = 8806,
						idmale 	    = 0,
						image 	    = 8594,
						name 	    = "Thaloria Multitool",
						price 	    = 10,
						idcategory  = 8594,
						description = "This item has the functions of ROPE, SHOVEL, PICK, and MACHETE."
					},	
					
					[82] = {
						id 		    = 8813,
						idmale 	    = 0,
						image 	    = 8601,
						name 	    = "Full Bless Sphere",
						price 	    = 15,
						idcategory  = 8594,
						description = "This item blesses you with ALL 5 Blessings."
					},
					
					[83] = {
							id 		   = 8670,
							idmale 	   = 0,
							image 	   = 8458,
							name 	   = "Red Skull Remover",
							price 	   = 50,
							idcategory  = 8594,
							description = "Removes your RED SKULL but does NOT remove the FRAGS!"
						},
						
					-- BOSS KEYS --
					
					[84] = {
							id 		    = 8519,
							idmale 	    = 0,
							image 	    = 8307,
							name 	    = "Falkor Boss Key",
							price 	    = 5,
							idcategory  = 8594,
							activequant = true,
							description = "This key gives access to Falkor room."
						},
					
					[85] = {
							id 		    = 8520,
							idmale 	    = 0,
							image 	    = 8308,
							name 	    = "Devil Vorga Boss Key",
							price 	    = 10,
							idcategory  = 8594,
							activequant = true,
							description = "This key gives access to the Devil Vorga Room."
						},
					[86] = {
							id 		    = 8521,
							idmale 	    = 0,
							image 	    = 8309,
							name 	    = "Azrak Kormok Boss Key",
							price 	    = 15,
							idcategory  = 8594,
							activequant = true,
							description = "This key gives access to the Azrak Kormok Room."
						},
					
					[87] = {
						   id 		   = 8787,
						   idmale 	   = 0,
						   image 	   = 8576,
						   name 	   = "Thaloria's Bag",
						   price 	   = 5,
						   idcategory  = 8575,
						   description = "This bag has 12 slots, and weighs 3oz."
						},
						
					[88] = {
						id 		    = 8801,
						idmale 	    = 0,
						image 	    = 8590,
						name 	    = "Loot Note",
						price 	    = 40,
						idcategory  = 7921,
						description = "Write items you want to loot followed by loot backpack, if loot backpack is not written you will loot to anywhere. (e.g., gold coin, yellow backpack)"
					},					
					
					-- CONTINUACAO DAS SPECIAL COINS
					[89] = {
							id 		    = 8552,
							idmale 	    = 0,
							image 	    = 8340,
							name 	    = "Thaloria Coin",
							price 	    = 1,
							idcategory  = 8325,
							activequant = true,
							description = "Thaloria Coin is the currency used to purchase items in the Store."
						},
						
					[90] = {
							id 		    = 8763,
							idmale 	    = 0,
							image 	    = 8552,
							name 	    = "House Coin",
							price 	    = 5,
							idcategory  = 8325,
							activequant = true,
							description = "House Coin is the currency used to purchase Houses."
						},
						
					[91] = {
						id 		    = 8815,
						idmale 	    = 0,
						image 	    = 8608,
						name 	    = "Gold Converter",
						price 	    = 20,
						idcategory  = 7921,
						description = "(Infinity) Transforms gold and platinum stacks."
					},
					
					[92] = {
						id 		    = 8817,
						idmale 	    = 0,
						image 	    = 8610,
						name 	    = "Infinity Chocolate",
						price 	    = 15,
						idcategory  = 7921,
						description = "This food is infinity."
					},
					
					[93] = {
						id 		    = 8843,
						idmale 	    = 0,
						image 	    = 8649,
						name 	    = "Elite Task Scroll",
						price 	    = 100,
						idcategory  = 8602,
						description = "Unlock full access to all tasks."
					},
					
					[94] = {
						id 		    = 8555,
						idmale 	    = 0,
						image 	    = 8343,
						name 	    = "Scroll 25% Bonus Experience",
						price 	    = 50,
						idcategory  = 8594,
						description = "When using this scroll, you will receive 25% more experience. Once activated, the timer keeps running and does not stop even if you log out."
					},
					
					[95] = {
						id 		    = 8554,
						idmale 	    = 0,
						image 	    = 8342,
						name 	    = "Scroll 10% Bonus Experience",
						price 	    = 20,
						idcategory  = 8594,
						description = "When using this scroll, you will receive 10% more experience. Once activated, the timer keeps running and does not stop even if you log out."
					},
					
					[96] = {
						id 		    = 5744,
						idmale 	    = 0,
						image 	    = 5542,
						name 	    = "Temple Teleport Scroll",
						price 	    = 5,
						idcategory  = 8594,
						description = "It has 1 charge. When used, it teleports the player to the temple of their hometown."
					},
					
					[97] = {
						id 		    = 5541,
						idmale 	    = 0,
						image 	    = 2834,
						name 	    = "Boss Hub Access",
						price 	    = 40,
						idcategory  = 8602,
						description = "Using this item grants you access to the Boss Hub in Thais."
					},
					
					[98] = {
						id 		    = 8843,
						idmale 	    = 0,
						image 	    = 8649,
						name 	    = "Elite Task Scroll",
						price 	    = 100,
						idcategory  = 8649,
						description = "Unlock full access to all tasks."
					},
					
					[99] = {
						id 		    = 8555,
						idmale 	    = 0,
						image 	    = 8343,
						name 	    = "Scroll 25% Bonus Experience",
						price 	    = 50,
						idcategory  = 8649,
						description = "When using this scroll, you will receive 25% more experience. Once activated, the timer keeps running and does not stop even if you log out."
					},
					
					[100] = {
						id 		    = 8554,
						idmale 	    = 0,
						image 	    = 8342,
						name 	    = "Scroll 10% Bonus Experience",
						price 	    = 20,
						idcategory  = 8649,
						description = "When using this scroll, you will receive 10% more experience. Once activated, the timer keeps running and does not stop even if you log out."
					},
					
					[101] = {
						id 		    = 5744,
						idmale 	    = 0,
						image 	    = 5542,
						name 	    = "Temple Teleport Scroll",
						price 	    = 5,
						idcategory  = 8649,
						description = "It has 1 charge. When used, it teleports the player to the temple of their hometown."
					},
					
					[102] = {
						id 		    = 5541,
						idmale 	    = 0,
						image 	    = 2834,
						name 	    = "Boss Hub Access",
						price 	    = 40,
						idcategory  = 8649,
						description = "Using this item grants you access to the Boss Hub in Thais."
					},
					
					[103] = {
							id 		    = 8919,
							idmale 	    = 0,
							image 	    = 8721,
							name 	    = "Nefertum Boss Key",
							price 	    = 20,
							idcategory  = 8649,
							activequant = true,
							description = "This key gives access to Nefertum room."
					},
					
					[104] = {
							id 		    = 8919,
							idmale 	    = 0,
							image 	    = 8721,
							name 	    = "Nefertum Boss Key",
							price 	    = 20,
							idcategory  = 8594,
							activequant = true,
							description = "This key gives access to Nefertum room."
					},
					
					[105] = {
						id 		    = 8066,
						idmale 	    = 0,
						image 	    = 7887,
						name 	    = "Rare Blacksmith Hammer",
						price 	    = 20,
						idcategory  = 8649,
						description = "This blacksmith's hammer grants a 20% higher success chance in refining. You can only use it 1x."
					},
					
					[106] = {
						id 		    = 8066,
						idmale 	    = 0,
						image 	    = 7887,
						name 	    = "Rare Blacksmith Hammer",
						price 	    = 20,
						idcategory  = 8594,
						description = "This blacksmith's hammer grants a 20% higher success chance in refining. You can only use it 1x."
					},
				
				}

function Shop:Exist(paramsaux)
  local retorno = {}
  for l = 1, (#itens) do 
	if itens[l].id == paramsaux then 	
	  retorno = {itens[l].price , itens[l].quant} 
    end
  end	
  return retorno
end 			