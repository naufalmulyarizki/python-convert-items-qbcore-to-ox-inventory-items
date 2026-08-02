return {
	['testburger'] = {
		label = 'Test Burger',
		weight = 220,
		degrade = 60,
		limit = 3,
		client = {
			status = { hunger = 400000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
			export = 'ox_inventory_examples.testburger'
		},
		server = {
			test = 'what an amazingly delicious burger, amirite?'
		},
		buttons = {
			{
				label = 'Lick it',
				action = function(slot)
					print('You licked the burger')
				end
			},
			{
				label = 'Squeeze it',
				action = function(slot)
					print('You squeezed the burger :(')
				end
			},
			{
				label = 'What do you call a vegan burger?',
				group = 'Hamburger Puns',
				action = function(slot)
					print('A misteak.')
				end
			},
			{
				label = 'What do frogs like to eat with their hamburgers?',
				group = 'Hamburger Puns',
				action = function(slot)
					print('French flies.')
				end
			},
			{
				label = 'Why were the burger and fries running?',
				group = 'Hamburger Puns',
				action = function(slot)
					print(json.encode(slot))
				end
			}
		},
	},

	['crafting_bench_w'] = {
		label = 'Weapon Crafting Bench',
		weight = 5000,
		stack = false,
		close = true,
		description = 'Placeable weapon crafting bench',
		consume = 0,
		buttons = {
			{
				label = 'Place Crafting Bench',
				action = function(slot)
					exports.SJCrafting:placeCraftingBench(slot)
				end
			}
		}
	},

	['police_crafting_bench'] = {
		label = 'Police Equipment Bench', 
		weight = 5000,
		stack = false,
		close = true,
		description = 'Placeable police equipment bench',
		consume = 0,
		buttons = {
			{
				label = 'Place Crafting Bench',
				action = function(slot)
					exports.SJCrafting:placeCraftingBench(slot)
				end
			}
		}
	},

	['steel_plate'] = {
		label = 'Steel Plate',
		weight = 4536, -- Match to config.lua
		stack = false,
		close = true,
		description = 'Heavy steel armor plate. Provides maximum durability but significant weight.',
	},

	['uhmwpe_plate'] = {
		label = 'UHMWPE Plate',
		weight = 1814, -- Match to config.lua
		stack = false,
		close = true,
		description = 'Ultra-high molecular weight polyethylene plate. Lightweight with excellent protection.',
	},

	['ceramic_plate'] = {
		label = 'Ceramic Plate',
		weight = 3175, -- Match to config.lua
		stack = false,
		close = true,
		description = 'Ceramic composite armor plate. Good protection with moderate weight.',
	},

	['kevlar_plate'] = {
		label = 'Kevlar Plate',
		weight = 1361, -- Match to config.lua
		stack = false,
		close = true,
		description = 'Lightweight kevlar armor plate. Minimal weight but limited durability.',
	},

	----------------------------------------
	-- BROKEN PLATES
	----------------------------------------
	['brokenplate'] = {
		label = 'Broken Armor Plate',
		weight = 2000, -- 2 kg average weight, will be set to actual plate weight when broken
		stack = true,
		close = true,
		description = 'A damaged armor plate. Can be sold for scrap or potentially repaired.',
	},

	----------------------------------------
	-- PLATE CARRIERS
	----------------------------------------
	['heavypc'] = {
		label = 'Heavy Plate Carrier',
		weight = 2000, -- placeholder, set baseWeight in containers.lua
		stack = false,
		close = true,
		description = 'Heavy-duty plate carrier with 4 plate slots. Drag to armor slot to equip.',
		buttons = {
			{
				label = 'Open Plate Carrier',
				action = function(slot)
					exports.SJArmor:openPlateCarrier(slot, 'heavypc')
				end
			},
			{
				label = 'Equip Plate Carrier',
				action = function(slot)
					exports.SJArmor:equipPlateCarrier(slot, 'heavypc')
				end
			},
			{
				label = 'Unequip Plate Carrier',
				action = function(slot)
					exports.SJArmor:unequipPlateCarrier()
				end
			}
		}
	},

	['lightpc'] = {
		label = 'Light Plate Carrier',
		weight = 1000, -- placeholder, set baseWeight in containers.lua
		stack = false,
		close = true,
		description = 'Lightweight plate carrier with 2 plate slots. Drag to armor slot to equip.',
		buttons = {
			{
				label = 'Open Plate Carrier',
				action = function(slot)
					exports.SJArmor:openPlateCarrier(slot, 'lightpc')
				end
			},
			{
				label = 'Equip Plate Carrier',
				action = function(slot)
					exports.SJArmor:equipPlateCarrier(slot, 'lightpc')
				end
			},
			{
				label = 'Unequip Plate Carrier',
				action = function(slot)
					exports.SJArmor:unequipPlateCarrier()
				end
			}
		}
	},

	['mediumpc'] = {
		label = 'Medium Plate Carrier',
		weight = 1500, -- Should match baseWeight from containers.lua
		stack = false,
		close = true,
		description = 'Medium plate carrier with 3 plate slots. Drag to armor slot to equip.',
		buttons = {
			{
				label = 'Open Plate Carrier',
				action = function(slot)
					exports.SJArmor:openPlateCarrier(slot, 'mediumpc')
				end
			},
			{
				label = 'Equip Plate Carrier',
				action = function(slot)
					exports.SJArmor:equipPlateCarrier(slot, 'mediumpc')
				end
			},
			{
				label = 'Unequip Plate Carrier',
				action = function(slot)
					exports.SJArmor:unequipPlateCarrier()
				end
			}
		}
	},

	['stolen_converter'] = {
		label = 'Stolen Catalytic Converter',
		weight = 5000,
		stack = true,
		close = true,
		description = 'A catalytic converter removed from a vehicle'
	},

	['prescription'] = {
		label = 'Prescription',
		weight = 300,
		stack = false,
		close = true,
		description = "A piece of paper used for pharmacies"
	},
	
	['prescriptionpad'] = {
		label = 'Prescription Pad',
		weight = 300,
		stack = false,
		close = true,
		description = "A prescription pad used by doctors to write prescriptions"
	},

	['ghostcam'] = {
		label = 'Ghost Camera',
		weight = 100,
		stack = true,
		close = true,
		consume = 0,
		description = 'A camera for capturing spookies.',
		server = {
			export = 'randol_ghosthunting.ghostcam',
		},
	},

	["cw_tracking_pair"] = {
		label = "GPS Tracker & receiver",
		description = "A GPS tracker and a receiver for it",
		weight = 1,
		stack = false,
		close = true
	},

	["cw_receiver"] = {
		label = "Tracker receiver",
		description = "A receiver for a GPS tracker",
		weight = 1,
		stack = false,
		close = true
	},
	
	["cw_tracker"] = {
		label = "A GPS Tracker",
		description = "A GPS tracker",
		weight = 1,
		stack = false,
		close = true
	},

	['tire_plug'] = {
		label = 'Tire Plug',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['laundry_card'] = {
		label = 'Laundry Card',
		weight = 1,
		stack = true,
		close = true,
		description = 'Card required to wash dirty money at the laundromat.'
	},


	['froogle_glasses'] = {
		label = 'Froogle Glasses',
		weight = 1,
		stack = false,
		close = true,
		description = 'A broken pair of froogle glasses? what could they be?'
	},

	['tracker'] = {
		label = 'Tracker',
		description = "The app that lets you track the whereabouts of your fellow mates.",
		weight = 100,
		client = {
			remove = function(total)
				if total < 1 then
					TriggerServerEvent('cad-jobblips:removePlayer')
				end
			end
		},
		server = {
			export = 'cad-jobblips.useTracker'
		}
	},

	['battery'] = {
        label = 'Battery',
        weight = 50000,
        description = "A energy filled battery"
    },

	["access_keycard"] = {
		label = "Akses Keycard",
		weight = 3000,
		stack = true,
		close = true,
		description = "",
	},

	["headbag"] = {
		label = "Headbag",
		weight = 3000,
		stack = true,
		close = true,
		description = "",
	},

	["murstein"] = {
		label = "Murstein",
		weight = 3000,
		stack = true,
		close = true,
		description = "Murstein",
		client = {
			event = "banngass"
		},
	},

	['armor_plate1'] = {
		label = 'Armor Plate',
		weight = 1000,
		stack = true,
		description = 'A basic armor plate for street protection',
		client = {
			image = "armorplate.png",
		}
	},
	
	['armor_plate2'] = {
		label = 'Police Armor Plate',
		weight = 1000,
		stack = true,
		description = 'High-quality police-grade armor plate',
		client = {
			image = "armorplate.png",
		}
	},
	
	['armor_vest'] = {
		label = 'Armor Vest',
		weight = 1000,
		stack = true,
		description = 'A Vest To Apply Plates',
		client = {
			image = "armor_vest.png",
		}
	},

	-- CW NOTES

	["cwnotepad"] = {
		label = "Note Pad",
		weight = 300,
		stack = false,
		close = true,
		allowArmed = true,
		description = "Use this to write notes",
	},

	["cwnote"] = {
		label = "Note",
		weight = 350,
		stack = false,
		close = true,
		allowArmed = true,
		client = {
			export = 'cw-notes.useitem'
		},
		description = "A note",
	},

	-- Cosumbles

	["melonmelon"] = {
		label = "Melon",
		weight = 220,
		stack = true,
		close = true,
		client = {
			--- Removed status = { hunger = 200000 },
			anim = {
				dict = 'mp_player_inteat@burger',
				clip = 'mp_player_int_eat_burger_fp'
			},
			prop = {
				model = 'prop_cs_burger_01',
				pos = { x = 0.02, y = 0.02, y = -0.02},
				rot = { x = 0.0, y = 0.0, y = 0.0}
			},
			usetime = 2500,
		},
		--- melons_consumables Addition
		server = {
			export = "melons_consumables.consumable",
			effect = {type = "alcol", name = "drunk", duration = 30},
			status = {hunger = 10, thirst = 20, stress = 0},
		},
	},

	-- Keep Companion

	-- ================ Keep-companion ================
	['keepcompanionhusky'] = {
		label = 'Husky',
		weight = 5000,
		stack = false,
		close = true,
		description = "Also the nickname everyone calls you behind your back."
	},
	['keepcompanionpoodle'] = {
		label = 'Poodle',
		weight = 5000,
		stack = false,
		close = true,
		description = "This dog's haircut is more expensive than your car."
	},
	['keepcompanionrottweiler'] = {
		label = 'Rottweiler',
		weight = 5000,
		stack = false,
		close = true,
		description = "A butcher's best friend."
	},
	['keepcompanionwesty'] = {
		label = 'Westie',
		weight = 5000,
		stack = false,
		close = true,
		description = "A great breed for hunting rats, and wearing cute sweaters."
	},
	['keepcompanioncat'] = {
		label = 'Cat',
		weight = 5000,
		stack = false,
		close = true,
		description = "What's new pussycat?"
	},
	['keepcompanionpug'] = {
		label = 'Pug',
		weight = 5000,
		stack = false,
		close = true,
		description = "The snorting haunts you in your sleep."
	},
	['keepcompanionretriever'] = {
		label = 'Retriever',
		weight = 5000,
		stack = false,
		close = true,
		description = "America's favorite dog."
	},
	['keepcompanionshepherd'] = {
		label = 'Border Collie',
		weight = 5000,
		stack = false,
		close = true,
		description = "Useful to heard your flock of sheep."
	},
	['keepcompanionrabbit'] = {
		label = 'Rabbit',
		weight = 5000,
		stack = false,
		close = true,
		description = "Boing boing boing boing."
	},
	['keepcompanionhen'] = {
		label = 'Hen',
		weight = 5000,
		stack = false,
		close = true,
		description = "A best friend AND lunch. Two for one!"
	},
	['keepcompanionrat'] = {
		label = 'Rat',
		weight = 5000,
		stack = false,
		close = true,
		description = "Snitches get stiches, but rats get scritches."
	},
	['keepcompanionk9unit'] = {
		label = 'K9 Unit Malinois',
		weight = 5000,
		stack = false,
		close = true,
		description = "LSPD exclusive K9."
	},

	---
	--- pet items ----
	['petfood'] = {
		label = 'Pet Food',
		weight = 500,
		stack = true,
		close = true,
		description = "Nom nom for your pom pom."
	},
	['collarpet'] = {
		label = 'Pet Collar',
		weight = 500,
		stack = false,
		close = true,
		description = "Rename your pet."
	},
	['firstaidforpet'] = {
		label = 'Pet First-aid Kit',
		weight = 500,
		stack = true,
		close = true,
		description = "Bring your pet back from the dead again and again."
	},
	['petnametag'] = {
		label = 'Pet Name Tag',
		weight = 500,
		stack = true,
		close = true,
		description = "rename your pet."
	},
	['petwaterbottleportable'] = {
		label = 'Pet Water Bottle',
		weight = 500,
		stack = false,
		close = true,
		description = "Water for your pet. Stop trying to drink this."
	},
	['petgroomingkit'] = {
		label = 'Pet Grooming Kit',
		weight = 500,
		stack = false,
		close = true,
		description = "Now your pet can pass a wave check."
	},

	-- Cuci Mobill

	['pressure_washer'] = {
		label = 'Washer',
		weight = 0,
		close = true,
		allowArmed = true,
		stack = false,
	},

	-- CW Crafting

	['cw_blueprint'] = {
		label = 'Blueprint',
		weight = 0,
		close = true,
		allowArmed = true,
		stack = false,
	},

	-- hotrodtune

	['hotrodtune'] = {
        label = 'Hotrod Tune',
        weight = 1,
        degrade = 100,
        client = {
        image = 'hotrodtune.png', -- Add this image to `ox_inventory/web/images/`
        	export = 'enzo-hotrodshake.applyHotrodTune' -- Handles the entire process (animation + progress bar)
        },
        server = {
        	export = 'enzo-hotrodshake.saveHotrodTune' -- Saves the plate to the database
        },
        consume = 1 -- Removes the item after use
    },

	--Drug Runs

	['strange_token'] = {
		label = 'Strange Token',
		weight = 0,
		stack = true,
		close = true,
	},

	['suspicious_package'] = {
		label = 'Suspicious Package',
		weight = 0,
		stack = true,
		close = true,
	},

	--Anchor

	['anchor'] = {
		label = 'Anchor',
		weight = 0,
		stack = true,
		close = true,
	},

	--Police Tracker

	['police_tracker'] = {
		label = 'Police Tracker',
		weight = 0,
		stack = true,
		close = true,
	},

	--Reporter

	['newscamera'] = {
		label = 'News Camera',
		weight = 0,
		stack = false,
		close = true,
		consume = 0,
		client = {
			export = 'mp-newsjob.newscamera',
			image = 'newscam.png'
		},
	},

	['newsboom'] = {
		label = 'News Boom',
		weight = 0,
		stack = false,
		close = true,
		consume = 0,
		client = {
			export = 'mp-newsjob.newsboom',
			image = 'newsbmic.png'
		},
	},

	['newsmic'] = {
		label = 'News Mic',
		weight = 0,
		stack = false,
		close = true,
		consume = 0,
		client = {
			export = 'mp-newsjob.newsmic',
			image = 'newsmic.png'
		},
	},

	['newslight'] = {
		label = 'News Light',
		weight = 0,
		stack = false,
		close = true,
		consume = 0,
		client = {
			export = 'mp-newsjob.newslight',
			image = 'newsmic.png'
		},
	},

	-- Bag Outfit

	['outfitbag_10'] = {
		label = 'Outfit Bag',
		weight = 0,
		stack = false,
		close = true,
		consume = 0,
		client = {
			export = 'LGF_OutfitBag.placeBag'
		},
	},


	--Card Member GYM

	['gym_pass'] = {
		label = 'Gym Membership',
		weight = 0,
		stack = false,
		description = 'Lifetime Gym Membership',
	},

	--Lighter

	['zippo_lighter'] = {
		label = 'Lighter',
		weight = 0,
		stack = true,
		close = true,
		description = '',
	},

	-- Add other Bag 

	-- Night Vision

	['nightvisiongoggles'] = {
        decay = true,
        degrade = 8064,
        label = 'Night Vision Goggles',
        price = 5000,
        weight = 1000,
        stack = false,
        description = 'Mil-Spec. High price, low quality.',
        allowArmed = true,
        client = {
            export = 'mp-nvg.nightvision'
        },
        -- dropModel = `bkr_prop_duffel_bag_01a` -- If using Renewed-Itemsdrops
    },

    ['thermalgoggles'] = {
        decay = true,
        degrade = 8064,
        label = 'Thermal Vision Goggles',
        price = 5000,
        weight = 1000,
        stack = false,
        description = 'Nerd-Spec. High price, high quality.',
        allowArmed = true,
        client = {
            export = 'mp-nvg.thermalvision'
        },
        dropModel = `bkr_prop_duffel_bag_01a`
    },

	--

	["c4_briefcase"] = {
		label = "C4",
		weight = 100,
		stack = true,
		close = true,
		description = '',
	},

	-- Santa

	-- Copy From Here to ox_inventory/data/items.lua (Make Sure to Add comma before adding this data)
    ['santa_small_gift'] = {
        label = 'Gift Box [S]',
        description = 'A charming box filled with festive surprises and petite holiday treats.',
        weight = 1000,
        stack = true,
        client = {
            image = 'santa_small_gift.png'
        },
        server = {
            export = 'risky_santa.santa_small_gift'
        }
    },
	
    ['santa_large_gift'] = {
        label = 'Gift Box [L]',
        description = 'A generous box overflowing with premium holiday treasures and joyful surprises.',
        weight = 2000,
        stack = true,
        client = {
            image = 'santa_large_gift.png'
        },
        server = {
            export = 'risky_santa.santa_large_gift'
        }
    },

	["fibres"] = { 
		label = "Fibres", 
		weight = 10, 
		stack = true, 
		close = false, 
		description = "A handful of fibres.", 
	},

	-- RC CAR

	['rc-bandito'] = {
		label = 'RC Bandito',
		description = 'A remote controlled car',
		weight = 2000,
		stack = false,
	},

	-- Tresure Hunt
	
	["metaldetector"] = {
		label = "Metal Detector",
		weight = 200,
		stack = true,
		close = true,
		description = '*beep*, *beep*',
	},
	
	["treasuremap"] = {
		label = "Treasure Map",
		weight = 100,
		stack = true,
		close = true,
		description = 'Shrivelled up paper',
	},
	
	["emeraldore"] = {
		label = "Emerald Ore",
		weight = 100,
		stack = true,
		close = true,
		description = 'Shiny Rock',
	},
	
	["diamondore"] = {
		label = "Diamond Ore",
		weight = 100,
		stack = true,
		close = true,
		description = 'Shiny Rock',
	},
	
	["goldore"] = {
		label = "Gold Ore",
		weight = 100,
		stack = true,
		close = true,
		description = 'Shiny Rock',
	},

	['campfire'] = {
		label = 'Campfire',
		weight = 25,
		stack = true,
		close = true,
		description = '',
	},

	['tent'] = {
		label = 'Tent',
		weight = 25,
		stack = true,
		close = true,
		description = '',
	},

	['weed_bad_ql'] = {
		label = 'Esrar Kötü Kalite',
		weight = 25,
		stack = true,
		close = true,
		description = 'Esrar Kötü Kalite',
		client = {
			image = 'weed-bad-ql.png',
		}
	},

	['weed_max_ql'] = {
		label = 'Esrar Yüksek Kalite',
		weight = 25,
		stack = true,
		close = true,
		description = 'Esrar Yüksek Kalite',
		client = {
			image = 'weed-max-ql.png',
		}
	},
	['leaves_weed_bad_ql'] = {
		label = 'Esrar Yaprağı Kötü Kalite',
		weight = 25,
		stack = true,
		close = true,
		description = 'Esrar Yaprağı Kötü Kalite',
		client = {
			image = 'leaves-weed-bad-ql.png',
		}
	},
	['leaves_weed_max_ql'] = {
		label = 'Esrar Yaprağı Yüksek Kalite',
		weight = 25,
		stack = true,
		close = true,
		description = 'Esrar Yaprağı Yüksek Kalite',
		client = {
			image = 'leaves-weed-max-ql.png',
		}
	},
	['package_weed_bad_ql'] = {
		label = 'Paketlenmiş Esrar Kötü Kalite',
		weight = 25,
		stack = true,
		close = true,
		description = 'Paketlenmiş Esrar Kötü Kalite',
		client = {
			image = 'package-weed-bad-ql.png',
		}
	},
	['package_weed_max_ql'] = {
		label = 'Paketlenmiş Esrar Yüksek Kalite',
		weight = 25,
		stack = true,
		close = true,
		description = 'Paketlenmiş Esrar Yüksek Kalite',
		client = {
			image = 'package-weed-max-ql.png',
		}
	},
	['emptypackage'] = {
		label = 'Uyuşturucu paketlemek için boş paket',
		weight = 25,
		stack = true,
		close = true,
		description = 'Boş Paket',
		client = {
			image = 'weed_baggy_empty.png',
		}
	},
	['scissors'] = {
		label = 'Makas',
		weight = 25,
		stack = true,
		close = true,
		description = 'Makas',
		client = {
			image = 'scissors.png',
		}
	},

	['moneywash_key'] = { 
		label = 'Laundromat Key', 
		weight = 1, 
		stack = false, 
		description = 'This can be used to access the Laundromat.' 
	},

    ['moneywash_token'] = {
		label = 'Laundromat Token', 
		weight = 1, 
		stack = true, 
		description = 'This can be used at the Laundromat to start a wash.' 
	},

    ['wet_bills'] = { 
		label = 'Wet Bills', 
		weight = 1, 
		stack = true, 
		description = 'Needs to be dried and bagged.' 
	},

	-- Badge 

	['stevo_policebadge'] = {
		label = 'Police Badge',
		weight = 250,
		stack = false,
	},

	-- Notepad

	["notepad"] = {
		label = "Notepad",
		weight = 160,
		close = true,
		client = {
		--   event = 'nalajcie_notepad:openNotepad'
		export = 'fores_notepad.notepad'
		}
	  },
	  
	  ["notepad_sheet"] = {
		label = "Notepad Sheet",
		weight = 2,
		stack = false,
		close = true,
		client = {
		  event = 'nalajcie_notepad:openread'
		}
	  },

	-- Add this to your `data/items.lua`.
	['halloween_pumpkin'] = {
		label = 'Pumpkin',
		weight = 100,
		stack = true,
		description = 'A spooky Halloween pumpkin!'
	},

	['pumpkin'] = {
		label = 'Pumpkin',
		weight = 100,
		stack = true,
		consume = 0,
		close = false,
		description = 'Halloween Pumpkin'
	},

	['scrunchie'] = {
		label = 'Ikat Rambut',
		weight = 100,
		stack = true,
		close = false,
		description = 'Ikat Rambut'
	},

	-- Car 

	['license_id'] = {
        label = 'ID Card',
        weight = 100,
        consume = 0,
        description = 'Your Personal Document',
        client = {
            export = 'LGF_DocumentSystem.manageDocument'
        }
    },
    ['license_car'] = {
        label = 'Drive Card',
        weight = 150,
        consume = 0,
        description = 'Your Driving License',
        client = {
            export = 'LGF_DocumentSystem.manageDocument'
        }
    },
    ['license_weapon'] = {
        label = 'Weapon License',
        weight = 200,
        consume = 0,
        description = 'License to Carry Weapons',
        client = {
            export = 'LGF_DocumentSystem.manageDocument'
        }
    },
    ['license_boat'] = {
        label = 'License Boat',
        weight = 120,
        consume = 0,
        description = 'License to Operate Boats',
        client = {
            export = 'LGF_DocumentSystem.manageDocument'
        }
    },

	-- Machine Washing

	['machine_washing'] = {
		label = 'Machine Washing',
		weight = 1000,
		stack = false,
		close = false,
		description = nil,
		client = {
			image = 'washingmachine.png',
		},
	},

	-- Stevo advancedvineyard

	['empty_bottle'] = {
		label = 'Empty bottle', 
		weight = 100, 
		stack = true,
		close = true, 
		description = nil
	},

	['emptywinebottle'] = {
		label = 'Empty Wine bottle', 
		weight = 100, 
		stack = true,
		close = true, 
		description = nil
	},

	['redgrape'] = {
		label = 'Red Grape', 
		weight = 100, 
		stack = true,
		close = true, 
		description = nil
	},

	['redwinebottle'] = {
		label = 'Red Wine Bottle', 
		weight = 100, 
		stack = true,
		close = true, 
		description = nil
	},

	['whitegrape'] = {
		label = 'White Grape', 
		weight = 100, 
		stack = true,
		close = true, 
		description = nil
	},

	['whitewinebottle'] = {
		label = 'White Wine Bottle', 
		weight = 100, 
		stack = true,
		close = true, 
		description = nil
	},

	-- Human Lab Robbery

	['special_documents'] = {
		label = 'Special Documents', 
		weight = 100, 
		stack = true,
		close = true, 
		description = 'I wonder where you can take these documents too'
	}, 

	['transponder'] = {
		label = 'Transponder',
		weight = 100, 
		stack = true,
		close = true,
		description = ''
	},

	['trojan_usb'] = {
		label = 'Trojan USB',
		weight = 100, 
		stack = true,
		close = true,
		description = ''
	},


	['vaultlaptop'] = {
		label = 'Laptop',
		weight = 100, 
		stack = true,
		close = true,
		description = ''
	},
	

	-- sd-hauntedhouse

	['haunted_token'] = { 
		label = 'Token Haunted', 
		weight = 0, 
		stack = true,
		close = true,
		description = nil
	},

	-- Money Wash

	['deluxemoneywash'] = { 
		label = 'Deluxe Money Wash', 
		weight = 0, 
		stack = true,
		close = true,
		description = nil
	},

	['oldmoneywash'] = { 
		label = 'Deluxe Money Wash', 
		weight = 0, 
		stack = true,
		close = true,
		description = nil
	},

	-- Mail

	['per_mail'] = { 
		label = 'Personal Mail', 
		weight = 0, 
		stack = true,
		close = true,
		description = 'Personal Mail.  Open it?'
	},

	['gov_mail'] = { 
		label = 'Government Mail', 
		weight = 50,
		weight = 0, 
		stack = true,
		close = true,
		description = 'Government Mail.  Open it?' 
	},

	['jnk_mail'] = { 
		label = 'Junk Mail', 
		weight = 50,
		stack = true,
		close = true,
		description = 'Junk Mail.  Useless.' 
	},

	['birthday_card'] = { 
		label = 'Birthday Card',
		weight = 50, 
		stack = true,
		close = true,
		description = 'Happy Birthday to... someone...' 
	},

	['grad_card'] = { 
		label = 'Graduation Card', 
		weight = 50, 
		stack = true,
		close = true,
		description = 'Congratulations!' 
	},

	['western_union_check'] = { 
		label = 'Western Union Check', 
		weight = 50, 
		stack = true,
		close = true,
		description = 'Someone owed someone money.'
	},

	['random_letter'] = {  
		label = 'Random Letter', 
		weight = 50, 
		stack = true,
		close = true,
		description = 'Just a random letter.  Useless.'
	},

	['social_security'] = { 
		label = 'Social Security Check', 
		weight = 50, 
		stack = true,
		close = true,
		description = 'Try not to feel bad...' 
	},

	['tax_return'] = { 
		label = 'Tax Return', 
		weight = 50, 
		stack = true,
		close = true,
		description = 'Someones tax return wooo!' 
	},

	["emsbag"] 	= {		
		label = "emsbag", 	
		weight = 150, 		
		stack = true,
		close = true,
		description = ""
	},

	['hunting_license'] = {
		name = 'hunting_license', 
		label = 'Jaktlicens', 
		weight = 0, 
		stack = true,
		close = true,
		description = 'En licens som krävs för att jaga lagligt'
	},

	['bombkit'] = {        
		label = 'Bomb Defusing Kit', 
		weight = 1000, 
		stack = true,
		close = true,
		description = 'Bomb Defusing Kit' 
	},

	['testbomb'] = {      
		label = 'Test Bomb',
		weight = 1000,
		stack = true,
		close = true,
		description = 'A fake bomb for testing purposes' 
	},
	
	['bombbag']  = { 
		name = 'bombbag',      
		label = 'Bomb Disposal Bag', 
		weight = 1000, 
		stack = true,
		close = true,
		description = 'A bag for holding bombs' 
	},

	-- Groupe

	['cash_bag'] = {
    	label = 'Gruppe 6 Cash Bag',
    	weight = 1000,
		name = 'cash_bag',
		description = "Bag full of un-inked cash",
		useable = true,
    },
	['inked_cash_bag'] = {
    	label = 'Gruppe 6 Inked Cash Bag',
    	weight = 1000,
		name = 'inked_cash_bag',
		description = "Bag full of useless inked cash.",
		useable = true,
    },

	-- Drone

	["drone"] = {
		label = "Drone",
		weight = 0,
		close = true,
		stack = false,
		description = "Drone",
	},

	-- Gym Pass

	["giftbox"] = {
		label = "Gift Box",
		weight = 0,
		close = true,
		stack = false,
		description = "Gift Box",
	},

	-- Gym Pass

	["gym_pass"] = {
		label = "Gym Membership",
		weight = 0,
		close = true,
		stack = false,
		description = "Lifetime Gym Membership",
		client = {
			image = "gym_pass.png",
		}
	},

	-- Badge Polisi

	["spoofferi"] = {
		label = "Spoffer",
		weight = 3,
		stack = true,
		close = false,
	},

	-- Badge Polisi

	["stevo_policebadge"] = {
		label = "Badge Police",
		weight = 3,
		stack = true,
		close = false,
	},

	-- Items Crafting Gho Test

	["weap_craftingtable"] = {
		label = "Crafting Table",
		weight = 3,
		stack = true,
		close = false,
	},

	["weed_joint"] = {
		label = "Weed joint",
		weight = 3,
		stack = true,
		close = false,
	},

	["weed_papers"] = {
		label = "Weed Papers",
		weight = 3,
		stack = true,
		close = false,
	},

	["weed_budclean"] = {
		label = "Weed Budclean",
		weight = 3,
		stack = true,
		close = false,
	},

	["starter_pack"] = {
		label = "Starter Pack",
		weight = 3,
		stack = true,
		close = false,
		description = "Starter Pack",
		client = {
			image = "starter_pack.png",
		}
	},

	['bodycam'] = { 
		label = 'Bodycam', 
		weight = 500, 
		stack = false, 
		close = true 
	},

	['dashcam'] = { 
		label = 'Dashcam', 
		weight = 500, 
		stack = false, 
		close = true 
	},

	-- -- Crafting:
	["weap_bench"] = {
		label = "Weapons Bench",
		weight = 4000,
		stack = true,
		close = true,
		description = "A bench to craft weapons",
		client = {
			image = "pure_bench.png",
		}
	},

	["misc_bench"] = {
		label = "Misc Bench",
		weight = 4000,
		stack = true,
		close = true,
		description = "A bench to craft miscellaneous items",
		client = {
			image = "pure_bench.png",
		}
	},

	-- Blueprints:
	["blueprint_molotov"] = {
		label = "Molotov Blueprint",
		weight = 4000,
		stack = true,
		close = true,
		description = "A Blueprint to craft Molotovs",
		client = {
			image = "pure_blueprint.png",
		}
	},


	["blueprint_grip"] = {
		label = "Grip Blueprint",
		weight = 4000,
		stack = true,
		close = true,
		description = "A Blueprint to craft a Weapons Grip",
		client = {
			image = "pure_blueprint.png",
		}
	},

	["blueprint_suppressor"] = {
		label = "Suppressor Blueprint",
		weight = 4000,
		stack = true,
		close = true,
		description = "A Blueprint to craft Suppressors",
		client = {
			image = "pure_blueprint.png",
		}
	},

	["blueprint_extendedclip"] = {
		label = "Extended Clip Blueprint",
		weight = 4000,
		stack = true,
		close = true,
		description = "A Blueprint to craft Extended Clips",
		client = {
			image = "pure_blueprint.png",
		}
	},

	["blueprint_scope"] = {
		label = "Scope Blueprint",
		weight = 4000,
		stack = true,
		close = true,
		description = "A Blueprint to craft Scopes",
		client = {
			image = "pure_blueprint.png",
		}
	},

	["blueprint_specialcarbine"] = {
		label = "Special Carbine Blueprint",
		weight = 4000,
		stack = true,
		close = true,
		description = "A Blueprint to craft a Special Carbine",
		client = {
			image = "pure_blueprint.png",
		}
	},

	["blueprint_assaultrifle"] = {
		label = "Assault Rifle Blueprint",
		weight = 4000,
		stack = true,
		close = true,
		description = "A Blueprint to craft a Assault Rifle",
		client = {
			image = "pure_blueprint.png",
		}
	},

	["blueprint_advancedrifle"] = {
		label = "Advanced Rifle Blueprint",
		weight = 4000,
		stack = true,
		close = true,
		description = "A Blueprint to craft a Advanced Rifle",
		client = {
			image = "pure_blueprint.png",
		}
	},

	["blueprint_sawnoffshotgun"] = {
		label = "Sawn Off Shotgun Blueprint",
		weight = 4000,
		stack = true,
		close = true,
		description = "A Blueprint to craft a Sawn Off Shotgun",
		client = {
			image = "pure_blueprint.png",
		}
	},

	["blueprint_machinepistol"] = {
		label = "Machine Pistol Blueprint",
		weight = 4000,
		stack = true,
		close = true,
		description = "A Blueprint to craft a Machine Pistol",
		client = {
			image = "pure_blueprint.png",
		}
	},

	["blueprint_microsmg"] = {
		label = "Micro SMG Blueprint",
		weight = 4000,
		stack = true,
		close = true,
		description = "A Blueprint to craft a Micro SMG",
		client = {
			image = "pure_blueprint.png",
		}
	},


	-- Chain

	['chain1'] = {
		label = 'Chain 1',
        weight = 100,
		consume = 0,
        server = {
			export = 'cad-clothing.useItem'
		},
	},
    ['mask1'] = {
		label = 'Mask 1',
        weight = 100,
		consume = 0,
        server = {
			export = 'cad-clothing.useItem'
		},
	},
    ['band1'] = {
		label = 'Band 1',
        weight = 100,
		consume = 0,
        server = {
			export = 'cad-clothing.useItem'
		},
	},

	-- Key Money Wash

	["laundrymat_keycard"] = {
		label = "Laundrymat Keycard",
		weight = 1,
		stack = false,
		description = "This can be used to access a laundrymat",
		client = {
			image = "securityblack.png",
		}
	},

	-- Casino

	["casino_goldchip"]  = {			 
		label = "Casino Chip", 			
		weight = 0, 		
		stack = true,
		close = true,   
		description = "Diamond Casino Chip"
	},
	
	["casino_member"]  = {		
		label = "Casino Membership", 		
		weight = 500, 		
		stack = true,
		close = true, 
		description = "Diamond Casino Member Card"
	},
	
	["casino_vip"] = {			 	 
		label = "V.I.P Membership", 		
		weight = 500, 		
		stack = true,
		close = true, 
		description = "Diamond Casino V.I.P Card"
	},
	
	["spikestrips"] = {			 	 
		label = "SpikeTraps", 		
		weight = 500, 		
		stack = true,
		close = true, 
		description = ""
	},

	

	-- Bottle Spin

	["spinbottle"] = {
		label = "Bottle",
		weight = 500,
		stack = false,
		close = true,
		description = "Just a bottle",
		client = {
			image = "spinbottle.png",
		}
	},

	-- Skateboard

	['skateboard'] 	= {			
		label = 'Skateboard', 				
		weight = 3000, 		
		stack = true,
		close = true,
		description = 'Skateboard Player'
	},

	-- Lean

	["lean"] = {
		label = "Lean",
		weight = 0,
		stack = true,
		close = true,
		description = "Lean...",
		client = {
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ld_flow_bottle`, pos = vec3(0.03, 0.03, 0.02), rot = vec3(0.0, 0.0, -1.5) },
			usetime = 2500,
			cancel = true,
			export = "stag_lean.useLean",
			image = "lean.png",
		}
	},

	["kurkakola"] = {
		label = "Kurka Kola",
		weight = 200,
		stack = true,
		close = true,
		client = {
			image = 'cola.png'
		}
	},

	["antihistemine"] = {
		label = "Antihistemine",
		weight = 200,
		stack = true,
		close = true,
	},

	-- Dx Drugs

	["unprocessed_meth"] = {
		label = "Unprocessed Meth",
		weight = 200,
		stack = true,
		close = true,
	},

	["meth"] = {
		label = "Meth",
		weight = 200,
		stack = true,
		close = true,
	},

	["coke_small_brick"] = {
		label = "Coke Small Brick",
		weight = 200,
		stack = true,
		close = true,
	},

	["cokebaggy"] = {
		label = "Coke Baggy",
		weight = 200,
		stack = true,
		close = true,
	},


	-- Phone Tracker

	["phonetracker"] = {
		label = "Tracker",
		weight = 200,
		stack = false,
		close = true,
	},

	-- Trap Phone

	["trap_phone"] = {
		label = "Trap Phone",
		weight = 200,
		stack = false,
		close = true,
	},

	-- Status item

	['status_item'] = {
		label = 'Status Item',
		weight = 100,
		stack = true,
		close = true,
		client = {
			export = 'zh_statusitem.status_item',
		}
	},

	-- CCTV Camera

	['camera_pd'] = {
		label = 'PD Camera',
		weight = 3000,
		stack = false,
		close = true,
		consume = 0,
		server = {
			export = 'sf_camerasecurity.cam_camera_pd'
		},
		client = {
			image = 'camera_pd.png',
		}	
	},
	
	['camera_ems'] = {
		label = 'EMS Camera',
		weight = 3000,
		stack = false,
		close = true,
		consume = 0,
		server = {
			export = 'sf_camerasecurity.cam_camera_ems'
		},
		client = {
			image = 'camera_ems.png',
		}	
	},
	
	['camera_citizen'] = {
		label = 'Camera',
		weight = 3000,
		stack = false,
		close = true,
		consume = 0,
		server = {
			export = 'sf_camerasecurity.cam_camera_citizen'
		},
		client = {
			image = 'camera_citizen.png',
		}	
	},
	
	['camera_viewer'] = {
		label = 'Camera Viewer',
		weight = 1000,
		stack = false,
		close = true,
		consume = 0,
		server = {
			export = 'sf_camerasecurity.cam_camera_viewer'
		},
		client = {
			image = 'camera_viewer.png',
		}	
	},
	
	['camera_paper'] = {
		label = 'Camera Signal Paper',
		weight = 200,
		stack = false,
		close = true,
		consume = 0,
		server = {
			export = 'sf_camerasecurity.cam_camera_paper'
		},
		client = {
			image = 'camera_paper.png',
		}	
	},
	
	['camera_tablet'] = {
		label = 'CamView Tablet',
		weight = 2000,
		stack = false,
		close = true,
		consume = 0,
		server = {
			export = 'sf_camerasecurity.cam_camera_tablet'
		},
		client = {
			image = 'camera_tablet.png',
		}	
	},
	
	['vpn'] = {
		label = 'VPN Router',
		weight = 1000,
		stack = false
	},

	-- Dash Cam

	['dashcam']  = {
		label = 'Dash Cam', 
		weight = 0, 
		stack = true,
		close = true,
		description = '' 
	},
	

	-- Ejector Sittor

	['ejectbutton']  = {
		label = 'Ejector Button', 
		weight = 0, 
		stack = true,
		close = true,
		description = 'Ejecto Seato' 
	},
	
	['ejectbuttonpassenger']  = { 
		label = 'Passenger Ejector Button', 
		weight = 0, 
		stack = true,
		close = true, 
		description = 'Ejecto Seato' 
	},

	-- BurgerShot

	['burgerbag'] = {
		label = 'To Go Bag',
		weight = 100,
		stack = false,
		description = "To go bag from Burgershot container your food!"
	},

	["rawbeef"] = {
		label = "Raw Beef",
		weight = 100,
		stack = true,
		description = "Raw beef!!",
	},

	["rawchicken"] = {
		label = "Raw Chicken",
		weight = 100,
		stack = true,
		description = "Raw chicken breast!",
	},

	["rawpotato"] = {
		label = "Raw Potato",
		weight = 100,
		stack = true,
		description = "Uncooked Potato!",
	},

	["rawonion"] = {
		label = "Raw Onion",
		weight = 100,
		stack = true,
		description = "Uncooked Onion!",
	},

	["slicedonion"] = {
		label = "Sliced Onion",
		weight = 100,
		stack = true,
		description = "Onion Slices!",
	},

	["rawbacon"] = {
		label = "Raw Bacon",
		weight = 100,
		stack = true,
		description = "Raw BACON!!",
	},

	["cookedbacon"] = {
		label = "Cooked Bacon",
		weight = 100,
		stack = true,
		description = "Cooked Bacon!",
	},

	["burgerpatty"] = {
		label = "Burger Patty",
		weight = 100,
		stack = true,
		description = "Cooked Burger Patty!",
	},

	["salt"] = {
		label = "Salt",
		weight = 100,
		stack = true,
		description = "Salt!",
	},

	["breadcrumbs"] = {
		label = "Breadcrumbs",
		weight = 100,
		stack = true,
	},

	["burger_shotnuggets"] = {
		label = "Burgershot Chicken Nuggets",
		weight = 100,
		stack = true,
		description = "Best nuggets in town!",
		client = {
			status = { hunger = 200000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
		},
	},

	["burger_fries"] = {
		label = "Burgershot Fries",
		weight = 100,
		stack = true,
		description = "Best fries in town!",
		client = {
			status = { hunger = 200000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
		},
	},

	["burger_shotrings"] = {
		label = "Burgershot Onion Rings",
		weight = 100,
		stack = true,
		description = "Best onion rings in town!",
		client = {
			status = { hunger = 200000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
		},
	},

	["bacon_cheeseburger"] = {
		label = "Bacon Cheeseburger",
		weight = 100,
		stack = true,
		description = "Burgershots finest!",
		client = {
			status = { hunger = 200000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
		},
	},

	["burger_bleeder"] = {
		label = "Bleeder Burger",
		weight = 100,
		stack = true,
		description = "Bleeder burger!",
		client = {
			status = { hunger = 200000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
		},
	},

	["burger_heartstopper"] = {
		label = "Heartstopper Burger",
		weight = 100,
		stack = true,
		description = "Heartstopper burger!",
		client = {
			status = { hunger = 200000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
		},
	},

	["burger_moneyshot"] = {
		label = "Moneyshot Burger",
		weight = 100,
		stack = true,
		description = "Moneyshot burger!",
		client = {
			status = { hunger = 200000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
		},
	},

	["burger_torpedo"] = {
		label = "Torpedo Burger",
		weight = 100,
		stack = true,
		description = "Torpedo burger!",
		client = {
			status = { hunger = 200000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
		},
	},

	["burgerbun"] = {
		label = "Burger Buns",
		weight = 100,
		stack = true,
	},

	["cheese"] = {
		label = "Cheese",
		weight = 100,
		stack = true,
	},

	["burger_softdrink"] = {
		label = "Soft Drink",
		weight = 100,
		stack = true,
		client = {
			status = { thirst = 200000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ecola_can`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
			usetime = 2500,
		}
	},

	["burger_coffee"] = {
		label = "Coffee",
		weight = 100,
		stack = true,
		client = {
			status = { thirst = 200000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ecola_can`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
			usetime = 2500,
		}
	},

	["cola"] = {
		label = "Cola",
		weight = 100,
		stack = true,
	},

	["emptycup"] = {
		label = "Empty Cup",
		weight = 100,
		stack = true,
	},

	["coffeebeans"] = {
		label = "Coffee Beans",
		weight = 100,
		stack = true,
	},

	["creamer"] = {
		label = "Creamer",
		weight = 100,
		stack = true,
	},

	["groundbeef"] = {
		label = "Ground Beef",
		weight = 100,
		stack = true,
	},

	["groundchicken"] = {
		label = "Ground Chicken",
		weight = 100,
		stack = true,
	},

	["slicedpotato"] = {
		label = "Sliced Potatoes",
		weight = 100,
		stack = true,
	},

	-- IK-MASKS
    ['hockeymask']  = {                   
        label = 'Hockey Mask',              
        weight = 1,  		
        stack = true,
		close = true,	
        description = ''
    },

    ['blackbandana'] = {            
        label = 'Black Bandana',            
        weight = 1,  		
        stack = true,
		close = true,
        description = ''
    },

    ['tshirtmask'] = {                  
        label = 'Tshirt Mask',              
        weight = 1,  		
        stack = true,
		close = true,	
        description = ''
    },

    ['scarecrowmask'] = {          
        label = 'Scarecrow Mask',           
        weight = 1,  		
        stack = true,
		close = true,	
        description = ''
    },

    ['monkeymask'] = {                  
        label = 'Monkey Mask',              
        weight = 1,  		
        stack = true,
		close = true,
        description = ''
    },

    ['pigmask'] = {                     
        label = 'Pig Mask',                 
        weight = 1,  		
        stack = true,
		close = true, 	
        description = ''
    },

    ['longnose'] = {                     
        label = 'Long Nose',               
        weight = 1,  		
        stack = true,
		close = true, 		
        description = ''
    },

    ['bluemask'] = {			        
        label = 'Blue Mask',                
        weight = 1,  		
        stack = true,
		close = true,	
        description = ''
    },

    ['silvermask'] = {                  
        label = 'Silver Mask',              
        weight = 1,  		
        stack = true,
		close = true,	
        description = ''
    },

    ['goldmask'] = {                      
        label = 'Please Gold Mask',         
        weight = 1,  		
        stack = true,
		close = true,	
        description = ''
    },

    ['bagmask'] = {                      
        label = 'Bag Mask',                 
        weight = 1,  		
        stack = true,
		close = true, 	
        description = ''
    },

    ['greenmask'] = {                     
        label = 'Green Mask',               
        weight = 1,  		
        stack = true,
		close = true, 	
        description = ''
    },

    ['balaclava']  = {                   
        label = 'Balaclava',     
        weight = 1,            
        stack = true,
		close = true, 		
        description = ''
    },

    ['balaclava2'] = {                   
        label = 'Balaclava 2',              
        weight = 1,  		
        stack = true,
		close = true, 		
        description = ''
    },

    ['chinesemask'] = {                   
        label = 'Chinese Mask',            
        weight = 1,  		
        stack = true,
		close = true, 	 	
        description = ''
    },

    ['clownmask'] = {                   
        label = 'Clown Mask',               
        weight = 1,  		
        stack = true,
		close = true, 
        description = ''
    },

    ['gorillamask'] = {                
        label = 'Gorilla Mask',            
        weight = 1,  		
        stack = true,
		close = true,	
        description = ''
    },
    
    ['horsemask'] = {                 
        label = 'Horse Mask',               
        weight = 1,  		
        stack = true,
		close = true,	
        description = ''
    },

    ['unicornmask'] = {                   
        label = 'Unicorn Mask',             
        weight = 1,  		
        stack = true,
		close = true,	
        description = ''
    },

    ['skullmask'] = {                    
        label = 'Skull Mask',               
        weight = 1,  		
        stack = true,
		close = true, 	
        description = ''
    },

    ['facemask'] = {                   
        label = 'Face Mask',                
        weight = 1,  		
        stack = true,
		close = true,	
        description = ''
    },

    ['sockmask'] = {                     
        label = 'Red Sock Mask',            
        weight = 1,  		
        stack = true,
		close = true, 	
        description = ''
    },

	-- Spray System
	
	["spraycan"] = {
		label = "Spray Can",
		weight = 0,
		stack = true,
		close = true,
		description = ""
	},

	["sprayremover"] = {
		label = "Spray Remover",
		weight = 0,
		stack = true,
		close = true,
		description = ""
	},

	-- Item Box

	['box_ammo_9'] = {
        label = 'Ammo Case: 9x9mm (x120)',
        weight = 5,
        --consume = 0,
        description = "A case of stuff to make problems go away",
        client = {
            anim = { dict = 'anim@amb@clubhouse@tutorial@bkr_tut_ig3@', 
            clip = 'machinic_loop_mechandplayer', flag = 3 },
            prop = { model = 'prop_box_ammo02a', -- need badge props repo
            pos = vec3(0.0, 0.7, -0.40), 
            rot = vec3(0.00, 0.00, 90.00), 
            bone = 56604  },
            disable = { move = false, car = false, combat = false },
            usetime = 5000,
        }
    },

	['box_ammo_45'] = {
        label = 'Ammo Case: .45 ACP (x120)',
        weight = 5,
        --consume = 0,
        description = "A case of stuff to make problems go away",
        client = {
            anim = { dict = 'anim@amb@clubhouse@tutorial@bkr_tut_ig3@', 
            clip = 'machinic_loop_mechandplayer', flag = 3 },
            prop = { model = 'prop_box_ammo02a', -- need badge props repo
            pos = vec3(0.0, 0.7, -0.40), 
            rot = vec3(0.00, 0.00, 90.00), 
            bone = 56604  },
            disable = { move = false, car = false, combat = false },
            usetime = 5000,
        }
    },

	['box_ammo_50'] = {
        label = 'Ammo Case: .50 AE (x120)',
        weight = 5,
        --consume = 0,
        description = "A case of stuff to make problems go away",
        client = {
            anim = { dict = 'anim@amb@clubhouse@tutorial@bkr_tut_ig3@', 
            clip = 'machinic_loop_mechandplayer', flag = 3 },
            prop = { model = 'prop_box_ammo02a', -- need badge props repo
            pos = vec3(0.0, 0.7, -0.40), 
            rot = vec3(0.00, 0.00, 90.00), 
            bone = 56604  },
            disable = { move = false, car = false, combat = false },
            usetime = 5000,
        }
    },

	['box_ammo_rifle'] = {
        label = 'Ammo Case: 5.56 (x60)',
        weight = 5,
        --consume = 0,
        description = "A case of stuff to make problems go away",
        client = {
            anim = { dict = 'anim@amb@clubhouse@tutorial@bkr_tut_ig3@', 
            clip = 'machinic_loop_mechandplayer', flag = 3 },
            prop = { model = 'prop_box_ammo02a', -- need badge props repo
            pos = vec3(0.0, 0.7, -0.40), 
            rot = vec3(0.00, 0.00, 90.00), 
            bone = 56604  },
            disable = { move = false, car = false, combat = false },
            usetime = 5000,
        }
    },

	['box_ammo_rifle2'] = {
        label = 'Ammo Case: 7.62 (x60)',
        weight = 5,
        --consume = 0,
        description = "A case of stuff to make problems go away",
        client = {
            anim = { dict = 'anim@amb@clubhouse@tutorial@bkr_tut_ig3@', 
            clip = 'machinic_loop_mechandplayer', flag = 3 },
            prop = { model = 'prop_box_ammo02a', -- need badge props repo
            pos = vec3(0.0, 0.7, -0.40), 
            rot = vec3(0.00, 0.00, 90.00), 
            bone = 56604  },
            disable = { move = false, car = false, combat = false },
            usetime = 5000,
        }
    },

	['box_ammo_shotgun'] = {
        label = 'Ammo Case: !2 Guage (x10)',
        weight = 5,
        --consume = 0,
        description = "A case of stuff to make problems go away",
        client = {
            anim = { dict = 'anim@amb@clubhouse@tutorial@bkr_tut_ig3@', 
            clip = 'machinic_loop_mechandplayer', flag = 3 },
            prop = { model = 'prop_box_ammo02a', -- need badge props repo
            pos = vec3(0.0, 0.7, -0.40), 
            rot = vec3(0.00, 0.00, 90.00), 
            bone = 56604  },
            disable = { move = false, car = false, combat = false },
            usetime = 5000,
        }
    },

	['box_ammo_sniper'] = {
        label = 'Ammo Case: 7.62 NATO (x10)',
        weight = 5,
        --consume = 0,
        description = "A case of stuff to make problems go away",
        client = {
            anim = { dict = 'anim@amb@clubhouse@tutorial@bkr_tut_ig3@', 
            clip = 'machinic_loop_mechandplayer', flag = 3 },
            prop = { model = 'prop_box_ammo02a', -- need badge props repo
            pos = vec3(0.0, 0.7, -0.40), 
            rot = vec3(0.00, 0.00, 90.00), 
            bone = 56604  },
            disable = { move = false, car = false, combat = false },
            usetime = 5000,
        }
    },

	["fitbit"] = {
		label = "Fit Bit",
		weight = 0,
		stack = true,
		close = true,
		description = ""
	},

	-- Badge 

	["specialbadge"] = {
		label = "Badge",
		weight = 0,
		stack = true,
		close = true,
		description = ""
	},

	['roadblock_item'] = { 
		name = 'roadblock_item', 
		label = 'RoadBlock', 
		stack = true,
		close = true,
		description = "Set up a roadblock as a police officer." ,
		client = {
			event = 'sm-jobextras:client:setupRoadblock'
		}
	},

	["policebag"] = {
		label = "Police Bag",
		weight = 0,
		stack = true,
		close = true,
		description = ""
	},

	["neoncontroller"] = {
		label = "Neon Controller",
		weight = 0,
		stack = true,
		close = true,
		description = ""
	},

	["neonbox"] = {
		label = "Neon Box",
		weight = 0,
		stack = true,
		close = true,
		description = ""
	},

	-- Hairbrand

	["hairband"] = {
		label = "Hair Band",
		weight = 0,
		stack = true,
		close = true,
		description = "Make Your Hair Disappear"
	},

	-- Car Heist
	
	["heist_papers"] = {
		label = "Vehicle Papers",
		weight = 0,
		stack = false,
		close = true,
		description = "Delivery documents.",
		client = {
			image = "heist_papers.png",
		}
	},

	-- KTP 

	['idcard'] = {
		label = 'KTP Warga', 
		weight = 0, 
		stack = true,
		close = true,
	},

	-- Stolean 

	['coughsyrup'] = {
		label = 'Cough Syrup', 
		weight = 0, 
		stack = true,
		close = true,
		description = 'A Styrofoam cup'
	},

	['sprite'] = {
		label = 'Sprite', 
		weight = 0, 
		stack = true,
		close = true,
		description = 'Sprite'
	},

	['jollyrancherbag'] = {
		label = 'Jolly Rancher Bag', 
		weight = 0, 
		stack = true,
		close = true,
		description = 'Bag full of Jolly Ranchers'
	},

	['jollyranchers'] = {
		label = 'Jolly Ranchers', 
		weight = 0, ['type'] = 'item', 
		stack = true,
		close = true,
		description = 'Some Jolly Ranchers'
	},

	['foamcup'] = {
		label = 'Styrofoam Cup', 
		weight = 0, 
		stack = true,
		close = true,
		description = 'A Styrofoam cup'
	},

	['leancup'] = { 
		label = 'Lean Cup', 
		weight = 0, 
		stack = true,
		close = true,
		description = 'Purple Drank'
	},

	['leanbottle'] = {
		label = 'Lean Bottle', 
		weight = 0, 
		stack = true,
		close = true, 
		description = 'Purple Drank'
	},

	-- Alat bobol metters

	['screwdriverset'] = {
		label = "Screwdriver",
		weight = 750,
		stack = true,
		description = nil
	},

	--Remove TV

	['remotecontrol'] = {
		label = "Remote control",
		weight = 10,
		stack = false,
		consume = 0,
		description = "Oh, will you watch tv?",
		client = {
		  event = "tgg-remotetv:use",
		  },
	},

	-- Finger Print

	["policetablet"] = {
		label = "Police Tablet",
		weight = 5000,
		stack = false,
		close = true,
		description = "A mobile fingerprint tablet.",
		client = {
			image = "policetablet.png",
		}
	},

	-- Car Jack

	['carjack'] = {
		label = 'Car Jack',
		weight = 10000,
		close = true,
		stack = true,
	},

	-- Dart

	['dart'] = {
		label = "Dart",
		weight = 750,
		stack = true,
		description = nil
	},

	-- Signs

	['minecraft_sign'] = {
		label = "Minecraft Sign",
		weight = 750,
		stack = true,
		description = "A Sign"
	},

	['floor_sign'] = {
		label = "Floor Sign",
		weight = 1000,
		stack = true,
		description = "A Metal Floor Sign"
	},

	-- Shield

	["policeshield"] = {
		label = 'Police Shield',
		weight = 1,
		stack = true,
		description = "",
		client = {
			event = 'mmpoliceshield:use'
		},
	},

	["shield"] = {
		label = 'Police Shield',
		weight = 1,
		stack = true,
		close = true,
		description = "",
	},

	-- Football

	["football"] = {
		label = 'Football',
		weight = 1,
		stack = true,
		description = ""
	},
	["basketball"] = {
		label = 'Basketball',
		weight = 1,
		stack = true,
		description = ""
	},
	["baseball"] = {
		label = 'Baseball',
		weight = 1,
		stack = true,
		description = ""
	},
	["soccer"] = {
		label = 'Soccer Ball',
		weight = 1,
		stack = true,
		description = ""
	},

	['namechangevoucher'] = {		
		label = 'Name Change Voucher', 		    	 
		weight = 200, 		
		stack = true,
		close = true,  	                   
		description = ''
	},

	['blankmarriagecertificate'] = { 		
		label = 'Blank Marriage Certificate', 		 
		weight = 200, 		
		stack = true,
		close = true,                    
		description = ''
	},

	['filledcertificate'] = {		
		label = 'Filled Certificate', 		    	 
		weight = 200, 		
		stack = true,
		close = true,                    
		description = ''
	},

	['portablechair']  = {				
        label = 'Portable Chair', 			
        weight = 500, 	
		stack = true,
		close = true,		
        description = 'Shouldnt have skipped leg day!'
    },

	-- Trash Loot

	["gloves"]  = {                              
        label = 'Clean Gloves',                      
        weight = 0,        
        stack = true,
		close = true,  
        description = 'Some clean gloves for yo filthy ahh...'
    },

	-- Jim Recycle

	["recyclablematerial"]  = {
		label = "Recycle Box",      
		weight = 100, 
		stack = true,
		close = true,  
		description = "A box of Recyclable Materials"
	},
	
	["bottle"] = {            
		label = "Empty Bottle",     
		weight= 10, 
		stack = true,
		close = true,  
		description = "A glass bottle"
	},
	  
	["can"]  = {            
		label = "Empty Can",        
		weight = 10, 
		stack = true,
		close = true,  
		description = "An empty can, good for recycling"
	},

	-- qb-metaldetecting 

	["metaldetector"] = {
		label = "Metal Detector",
		weight = 200,
		stack = true,
		close = true,
		description = "Detect Metal beep"
	},

	-- common detectable items
	["metaltrash"] = {
		label = "Metal Trash",
		weight = 200,
		stack = true,
		close = true,
		description = "Trashed Metal"
	},
	["irontrash"] = {
		label = "Iron Trash",
		weight = 200,
		stack = true,
		close = true,
		description = "Trashed Iron"
	},
	["bulletcasings"] = {
		label = "Bullet Casings",
		weight = 200,
		stack = true,
		close = true,
		description = "Bullet Casings"
	},
	["aluminumcan"] = {
		label = "Aluminium Can",
		weight = 200,
		stack = true,
		close = true,
		description = "Alumunim Cans"
	},
	["brokenknife"] = {
		label = "Broken Knife",
		weight = 200,
		stack = true,
		close = true,
		description = "Rusted Knife"
	},
	["brokendetector"] = {
		label = "Broken Detector",
		weight = 200,
		stack = true,
		close = true,
		description = "A broken metal detector"
	},
	["brokenphone"] = {
		label = "Broken Phone",
		weight = 200,
		stack = true,
		close = true,
		description = "Broken Phone"
	},
	["housekeys"] = {
		label = "House Keys",
		weight = 200,
		stack = true,
		close = true,
		description = "Random House Keys"
	},

	-- rare detectable items

	["brokengameboy"] = {
		label = "Broken Gameboy",
		weight = 200,
		stack = true,
		close = true,
		description = "A Broken Gameboy"
	},
	["burriedtreasure"] = {
		label = "Burried treasure",
		weight = 200,
		stack = true,
		close = true,
		description = "Burried Treasure, woah"
	},
	["treasurekey"] = {
		label = "Treasure key",
		weight = 200,
		stack = true,
		close = true,
		description = "A key? Maybe for treasure"
	},
	["antiquecoin"] = {
		label = "Antique Coin",
		weight = 200,
		stack = true,
		close = true,
		description = "This seems old..."
	},
	["goldennugget"] = {
		label = "The Mojave Nugget",
		weight = 200,
		stack = true,
		close = true,
		description = "This seems valuable, hmm"
	},
	["goldcoin"] = {
		label = "Gold coin",
		weight = 200,
		stack = true,
		close = true,
		description = "o.O GOLD!"
	},
	["ancientcoin"] = {
		label = "Ancient Coin",
		weight = 200,
		stack = true,
		close = true,
		description = "This seems really old and unique."
	},
	["ww2relic"] = {
		label = "WW2 Relic",
		weight = 200,
		stack = true,
		close = true,
		description = "I rememeber this from history class."
	},
	["steeltrash"] = {
		label = "Steel Trash",
		weight = 200,
		stack = true,
		close = true,
		description = "A steel can"
	},
	["pocketwatch"] = {
		label = "Pocket Watch",
		weight = 200,
		stack = true,
		close = true,
		description = "A pocket watch"
	},

	-- other items
	["gameboy"] = {
		label = "Gameboy",
		weight = 200,
		stack = true,
		close = true,
		description = "A working Gameboy."
	},

	-- Bags Keep

	["backpack1"] = {
		label = "backpack1",
		weight = 15,
		stack = false,
		close = true,
		description = "A stylish backpack"
   },
   ["backpack2"] = {
		label = "backpack2",
		weight = 15,
		stack = false,
		close = true,
		description = "A stylish backpack"
   },
   ["duffle1"] = {
		label = "Duffle bag",
		weight = 15,
		stack = false,
		close = true,
		description = "A stylish duffle bag"
   },
   ["briefcase"] = {
		label = "Briefcase",
		weight = 10,
		stack = false,
		close = true,
		description = "A portable rectangular case used for carrying important documents, files, or other personal belongings."
   },
   ["paramedicbag"] = {
		label = "Paramedic bag",
		weight = 5,
		stack = false,
		close = true,
		description = "A medical bag used by paramedics, containing essential supplies for emergency care."
   },
   ["policepouches"] = {
		label = "Police Pouch",
		weight = 5,
		stack = false,
		close = true,
		description = "A pouch used by police officers to store and carry essential supplies such as handcuffs, pepper spray, and other tactical equipment."
   },
   ["policepouches1"] = {
		label = "Police Pouch",
		weight = 5,
		stack = false,
		close = true,
		description = "A larger version of the police pouch used to store additional tactical gear and equipment."
   },
   
   ["briefcaselockpicker"] = {
		label = "Briefcase Lockpicker",
		weight = 0.5,
		stack = true,
		close = true,
		description = "Briefcase Lockpicker"
   },

	-- crafting-blueprint
	["blueprint_document"] = {
		label = "Blueprint",
		weight= 100,
		stack = true,
		close = true,
		description = "A blueprint document that help you craft."
	},

	['rentalpapers'] = {
		label = "Rental Papers",
		weight = 0,
		stack = false,
		close = false,
		description = "Rental Papers",
		client = {
			image = "rentalpapers.png",
		},
	},

	['diamond_dice'] = {
		label = 'Diamond Dice',
		weight =50,
		stack = false,
		close = true,
		consume = 0.05, --20 uses
		description = 'Rolls 2d20',
		metadata = {
			dices = 2,
			sides = 20,
		}
	},
	
	['wooden_dice'] = {
		label = 'Wooden Dice',
		weight = 50,
		stack = true,
		close = true,
		consume = 0.1, -- 10 uses
		description = 'Rolls 1d6',
		metadata = {
			dices = 1,
			sides = 6
		}
	},

	['rental_papers'] = {
		label = "Rental Papers",
		weight = 0,
		stack = false,
		close = false,
		description = "Rental Papers",
		client = {
			image = "rentalpapers.png",
		},
	},

	-- Chopshop
	['carparts'] = {
		label = 'Car Parts',
		weight = 100,
		stack = true,
		close = false,
	},

	-- Mainan Claw Machine

	['claw_machine'] = {
        label = 'Claw Machine',
        weight = 10000,
        stack = false,
        close = false,
        durability = 100,
        description = "A claw machine, let's make some profit!",
        client = {
            export = 'fd_claw.clawMachine'
        }
    },

    ['humpy_tee_plushie'] = {
        label = 'Humpy tee plushie',
        weight = 1000,
        stack = false,
        close = false,
        description = "Plush plush!",
        client = {
            export = 'fd_claw.usedPlushie'
        }
    },

    ['muffy_tee_plushie'] = {
        label = 'Muffy tee plushie',
        weight = 1000,
        stack = false,
        close = false,
        description = "Plush plush!",
        client = {
            export = 'fd_claw.usedPlushie'
        }
    },

    ['saki_tee_plushie'] = {
        label = 'Saki tee plushie',
        weight = 1000,
        stack = false,
        close = false,
        description = "Plush plush!",
        client = {
            export = 'fd_claw.usedPlushie'
        }
    },

    ['poopie_tee_plushie'] = {
        label = 'Poopie tee plushie',
        weight = 1000,
        stack = false,
        close = false,
        description = "Plush plush!",
        client = {
            export = 'fd_claw.usedPlushie'
        }
    },

    ['smoker_tee_plushie'] = {
        label = 'Smoker tee plushie',
        weight = 1000,
        stack = false,
        close = false,
        description = "Plush plush!",
        client = {
            export = 'fd_claw.usedPlushie'
        }
    },

    ['grindy_tee_plushie'] = {
        label = 'Grindy tee plushie',
        weight = 1000,
        stack = false,
        close = false,
        description = "Plush plush!",
        client = {
            export = 'fd_claw.usedPlushie'
        }
    },

    ['princess_tee_plushie'] = {
        label = 'Princess tee plushie',
        weight = 1000,
        stack = false,
        close = false,
        description = "Plush plush!",
        client = {
            export = 'fd_claw.usedPlushie'
        }
    },

    ['wasabi_kitty_tee_plushie'] = {
        label = 'Wasabi Kitty tee plushie',
        weight = 1000,
        stack = false,
        close = false,
        description = "Plush plush!",
        client = {
            export = 'fd_claw.usedPlushie'
        }
    },

    ['master_tee_plushie'] = {
        label = 'Master tee plushie',
        weight = 1000,
        stack = false,
        close = false,
        description = "Plush plush!",
        client = {
            export = 'fd_claw.usedPlushie'
        }
    },

	['asammafenat'] = {
		label = 'Asam Mafenat',
		weight = 15,
		client = {
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ecola_can`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
			disable = { move = false, car = true, combat = true },
			usetime = 2500,
		}
	},


	['bandage'] = {
		label = 'Bandage',
		weight = 15,
		client = {
			anim = { dict = 'amb@world_human_clipboard@male@idle_a', clip = 'idle_c', flag = 49 },
			prop = { model = `prop_ld_health_pack`, bone = 18905, pos = vec3(0.15, 0.08, 0.1), rot = vec3(180.0, 220.0, 0.0) },
			disable = { move = false, car = true, combat = true },
			usetime = 10000,
		}
	},

	['antidepresan'] = {
		label = 'Anti Depresan',
		weight = 220,
		client = {
			status = { stress = -250000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ecola_can`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
			disable = { move = false, car = true, combat = true },
			usetime = 2500,
		},
	},

	['vitamin'] = {
		label = 'Vitamin C',
		weight = 220,
		client = {
			status = { stress = -250000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ecola_can`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
			disable = { move = false, car = true, combat = true },
			usetime = 2500,
		},
	},


	['depakote'] = {
		label = 'Depakote ER',
		weight = 220,
		client = {
			status = { stress = -100000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ecola_can`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
			disable = { move = false, car = true, combat = true },
			usetime = 2500,
		},
	},

	['alprazolam'] = {
		label = 'Alprazolam',
		weight = 220,
		client = {
			status = { stress = -150000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ecola_can`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
			disable = { move = false, car = true, combat = true },
			usetime = 2500,
		},
	},
	
	['black_money'] = {
		label = 'Dirty Money',
	},

	-- Makanan --
	['burger'] = {
		label = 'Burger',
		weight = 20,
		client = {
			status = { hunger = 250000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
			--notification = 'You ate a delicious burger'
		},
	},
	['roti'] = {
		label = 'Roti',
		weight = 20,
		--egrade = 7200,
		client = {
			status = { hunger = 150000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
			--notification = 'You ate a delicious roti'
		},
	},

	['nasib'] = {
		label = 'Nasi Bungkus',
		weight = 20,
		degrade = 7200,
		client = {
			status = { hunger = 250000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
			--notification = 'You ate a delicious Nasi Katsu'
		},
	},

	["siomay"] = {
		label = "Siomay",
		weight = 2,
		stack = true,
		close = true,
		degrade = 21600,
		client = {
			status = { hunger = 250000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
			--notification = 'You ate a delicious Nasi Katsu'
		},
	},

	['chocolate'] = {
		label = 'Coklat',
		weight = 20,
		degrade = 7200,
		client = {
			status = { happiness = 250000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
			--notification = 'You ate a delicious Ramen'
		},
	},

	['permen'] = {
		label = 'Permen',
		weight = 20,
		degrade = 7200,
		client = {
			status = { happiness = 100000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
			--notification = 'You ate a delicious Ramen'
		},
	},

	['ramen'] = {
		label = 'Ramen',
		weight = 20,
		degrade = 7200,
		client = {
			status = { hunger = 350000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
			--notification = 'You ate a delicious Ramen'
		},
	},
	['sushi'] = {
		label = 'Sushi',
		weight = 20,
		degrade = 7200,
		client = {
			status = { hunger = 250000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
			--notification = 'You ate a delicious Sushi'
		},
	},
	['satekulit'] = {
		label = 'Sate Kulit',
		weight = 20,
		degrade = 7200,
		client = {
			status = { hunger = 250000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
			--notification = 'You ate a delicious Sate Kulit'
		},
	},
	['pizza'] = {
		label = 'Pizza Ajah',
		weight = 20,
		degrade = 21600,
		client = {
			status = { hunger = 250000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
			--notification = 'You ate a delicious Pizza'
		},
	},
	['nasikatsu'] = {
		label = 'Nasi Katsu',
		weight = 20,
		degrade = 21600,
		client = {
			status = { hunger = 250000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
			--notification = 'You ate a delicious Nasi Katsu'
		},
	},
	['barberqueteriyaki'] = {
		label = 'BBQ Teriyaki',
		weight = 20,
		degrade = 21600,
		client = {
			status = { hunger = 500000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
			--notification = 'You ate a delicious Barberque Teriyaki'
		},
	},
	['chickenrice'] = {
		label = 'Chicken Rice',
		weight = 20,
		degrade = 21600,
		client = {
			status = { hunger = 450000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
			--notification = 'You ate a delicious Chicken Rice'
		},
	},
	['torisignature'] = {
		label = 'Ramen Signature',
		weight = 20,
		degrade = 21600,
		client = {
			status = { hunger = 450000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
			--notification = 'You ate a delicious Ramen Tori'
		},
	},
	['satayy'] = {
		label = 'Sate Kambing',
		weight = 20,
		degrade = 21600,
		client = {
			status = { hunger = 450000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
			--notification = 'You ate a delicious Ramen Tori'
		},
	},
	['noodlee'] = {
		label = 'Beef Noodle',
		weight = 20,
		degrade = 21600,
		client = {
			status = { hunger = 450000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
			--notification = 'You ate a delicious Ramen Tori'
		},
	},
	['sushii'] = {
		label = 'Sushi',
		weight = 20,
		degrade = 21600,
		client = {
			status = { hunger = 450000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
			--notification = 'You ate a delicious Ramen Tori'
		},
	},
	['beefwagyu'] = {
		label = 'Beef Wagyu',
		weight = 20,
		degrade = 21600,
		client = {
			status = { hunger = 650000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
			--notification = 'You ate a delicious Ramen Tori'
		},
	},
	['oxtailsoup'] = {
		label = 'Wagyu Oxtail Soup',
		weight = 20,
		degrade = 21600,
		client = {
			status = { hunger = 650000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
			--notification = 'You ate a delicious Ramen Tori'
		},
	},
	['friedmushroom'] = {
		label = 'Fried Mushroom',
		weight = 20,
		degrade = 21600,
		client = {
			status = { hunger = 650000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
			--notification = 'You ate a delicious Ramen Tori'
		},
	},
	['clasicnegroni'] = {
		label = 'Clasic Negroni',
		weight = 20,
		degrade = 21600,
		client = {
			status = { thirst = 650000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ecola_can`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
			usetime = 2500,
			--notification = 'You quenched your thirst with cola'
		}
	},

	['coffe'] = {
		label = 'Kopi',
		weight = 20,
		degrade = 21600,
		client = {
			status = { thirst = 650000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ecola_can`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
			usetime = 2500,
			--notification = 'You quenched your thirst with cola'
		}
	},

	['sunriseteqila'] = {
		label = 'Sunrise Teqila',
		weight = 20,
		degrade = 21600,
		client = {
			status = { thirst = 650000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ecola_can`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
			usetime = 2500,
			--notification = 'You quenched your thirst with cola'
		}
	},
	['cocobanana'] = {
		label = 'Coco Banana',
		weight = 20,
		degrade = 21600,
		client = {
			status = { thirst = 650000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ecola_can`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
			usetime = 2500,
			--notification = 'You quenched your thirst with cola'
		}
	},
	-- Minuman --
	['cola'] = {
		label = 'Coca-Cola',
		weight = 10,
		degrade = 21600,
		client = {
			status = { thirst = 450000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ecola_can`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
			usetime = 2500,
			--notification = 'You quenched your thirst with cola'
		}
	},
	['sundaesmoothie'] = {
		label = 'Sundae Smoothie',
		weight = 10,
		degrade = 21600,
		client = {
			status = { thirst = 450000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ecola_can`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
			usetime = 2500,
			--notification = 'You quenched your thirst with cola'
		}
	},
	['caramelmachiato'] = {
		label = 'Caramel Machiato',
		weight = 10,
		degrade = 21600,
		client = {
			status = { thirst = 450000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ecola_can`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
			usetime = 2500,
			--notification = 'You quenched your thirst with cola'
		}
	},
	['jealousorange'] = {
		label = 'Jealous Orange',
		weight = 10,
		degrade = 21600,
		client = {
			status = { thirst = 450000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ecola_can`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
			usetime = 2500,
			--notification = 'You quenched your thirst with cola'
		}
	},
	['jusjeruk'] = {
		label = 'Jus Jeruk',
		weight = 10,
		degrade = 21600,
		client = {
			status = { thirst = 450000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ecola_can`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
			usetime = 2500,
			--notification = 'You quenched your thirst with Jus Jeruk'
		}
	},
	['mangojuss'] = {
		label = 'Mango Juice',
		weight = 10,
		degrade = 21600,
		client = {
			status = { thirst = 450000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ecola_can`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
			usetime = 2500,
			--notification = 'You quenched your thirst with Jus Jeruk'
		}
	},
	['escocolate'] = {
		label = 'Ice Chocolate',
		weight = 10,
		degrade = 21600,
		client = {
			status = { thirst = 450000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ecola_can`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
			usetime = 2500,
			--notification = 'You quenched your thirst with Jus Jeruk'
		}
	},
	['mojitoo'] = {
		label = 'Ice Mojito',
		weight = 10,
		degrade = 21600,
		client = {
			status = { thirst = 450000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ecola_can`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
			usetime = 2500,
			--notification = 'You quenched your thirst with Jus Jeruk'
		}
	},
	['grapejuice'] = {
		label = 'Jus Anggur',
		weight = 10,
		degrade = 21600,
		client = {
			status = { thirst = 450000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ecola_can`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
			usetime = 2500,
			--notification = 'You quenched your thirst with Jus Jeruk'
		}
	},
	['kopi'] = {
		label = 'Kopi',
		weight = 10,
		degrade = 21600,
		client = {
			status = { thirst = 450000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ecola_can`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
			usetime = 2500,
			--notification = 'You quenched your thirst with Kopi'
		}
	},
	['icetea'] = {
		label = 'Es Teh',
		weight = 10,
		degrade = 21600,
		client = {
			status = { thirst = 450000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ecola_can`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
			usetime = 2500,
			--notification = 'You quenched your thirst with Es Teh'
		}
	},
	['soju'] = {
		label = 'Soju',
		weight = 10,
		degrade = 21600,
		client = {
			status = { drunk = 450000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ecola_can`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
			usetime = 2500,
			--notification = 'Astaghfirullah, anda mabok.'
		}
	},

	['wine'] = {
		label = 'Wine',
		weight = 10,
		degrade = 21600,
		client = {
			status = { drunk = 450000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ecola_can`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
			usetime = 2500,
			--notification = 'Astaghfirullah, anda mabok.'
		}
	},

	['amer'] = {
		label = 'Anggur Merah',
		weight = 10,
		degrade = 21600,
		client = {
			status = { drunk = 450000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ecola_can`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
			usetime = 2500,
			--notification = 'Astaghfirullah, anda mabok.'
		}
	},

	['arak'] = {
		label = 'Arak',
		weight = 10,
		degrade = 21600,
		client = {
			status = { drunk = 450000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ecola_can`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
			usetime = 2500,
			--notification = 'Astaghfirullah, anda mabok.'
		}
	},

	['parachute'] = {
		label = 'Parachute',
		weight = 8000,
		stack = false,
		client = {
			anim = { dict = 'clothingshirt', clip = 'try_shirt_positive_d' },
			usetime = 1500
		}
	},

	['hairspray'] = {
		label = 'Hairspray',
  		description = 'A can of hairspray to restyle your hair',
		weight = 1,
		stack = false,
		close = true,
		consume = 0,
		client = {
			event = 'bostra-hairstyle:client:openMenu'
		},
	},

	-- tems bag clothes 

	["clothing_bag"] = {
		label = "Clothing Bag", 								
		weight = 100, 	
		stack = true,
		close = true,	
		description = ""
	},

	-- Items rings 

	["gallery_aquamarine-ring"] = {
		label = "Aquamarine Ring", 
		weight = 0, 		
		stack = true,
		close = true,   
		description = ""
	},
	["gallery_citrine-ring"] = { 	 
		label = "Citrine Ring",    
		weight = 0, 		
		stack = true,
		close = true, 
		description = ""
	},
	["gallery_diamond-ring"] = {
		label = "Diamond Ring",   
		weight = 0, 		
		stack = true,
		close = true, 
		description = ""
	},

	["gallery_jade-ring"] = {	 
		label = "Jade Ring",       
		weight = 0, 		
		stack = true,
		close = true,  
		description = ""
	},

	["gallery_onyx-ring"] = {	 
		label = "Onyx Ring",       
		weight = 0, 		
		stack = true,
		close = true,  
		description = ""
	},

	["gallery_ruby-ring"] = {
		label = "Ruby Ring",      
		weight = 0, 		
		stack = true,
		close = true,  
		description = ""
	},
	
	["gallery_sapphire-ring"]	= {
		label = "Sapphire Ring",   
		weight = 0, 		
		stack = true,
		close = true,  
		description = ""
	},

	["gallery_tanzanite-ring"] = {
		label = "Tanzanite Ring", 
		weight = 0, 		
		stack = true,
		close = true, 
		description = ""
	},

	['racing_gps'] = {
        label= 'Racing GPS', 
        weight = 500, 
        stack = false,
		close = true, 
        description = 'Wroom wroom.'
    },

	-- Item Ganti KTP

	['edit_names'] = {
        label = 'ID edit_names',
        weight = 15, 
        stack = true,
        close = true,
        description = 'you can change your name with this card'
    },

	-- Items Casino 

	["casino_goldchip"] = {	 
		label = "Casino Chip", 			
		weight = 0, 		
		stack = true,
		close = true,  
		description = "Diamond Casino Chip"
	},

	["casino_member"] = {	 
		label = "Casino Membership", 		
		weight = 500, 		
		stack = true,
		close = true, 
		description = "Diamond Casino Member Card"
	},

	["casino_vip"]  = {	 	 
		label = "V.I.P Membership", 		
		weight = 500, 		
		stack = true,
		close = true,  
		description = "Diamond Casino V.I.P Card"
	},

	['garbage'] = {
		label = 'Garbage',
	},

	['bunga'] = {
		label = 'Bunga',
		degrade = 7200,
		weight = 1,
		stack = true,
		close = true,
		consume = 0
	},

	['paperbag'] = {
		label = 'Paper Bag',
		weight = 1,
		stack = false,
		close = false,
		consume = 0
	},

	['first_aid_kit'] = {
		label = 'First Aid Kit',
		weight = 1,
		stack = false,
		close = false,
		consume = 0
	},

	['foodbag'] = {
		label = 'Food Bag',
		weight = 1000,
		stack = false,
		close = false,
		description = 'To carry your food around.'
	},

	['medikit'] = {
		label = 'Medkit',
		weight = 1,
		stack = true,
		close = false,
		client = {
			anim = { dict = 'amb@world_human_clipboard@male@idle_a', clip = 'idle_c', flag = 49 },
			prop = { model = `prop_ld_health_pack`, bone = 18905, pos = vec3(0.15, 0.08, 0.1), rot = vec3(180.0, 220.0, 0.0) },
			disable = { move = false, car = true, combat = true },
			usetime = 10000,
		}
	},

	['panties'] = {
		label = 'Knickers',
		weight = 10,
		consume = 0,
		client = {
			status = { thirst = -100000, stress = -25000 },
			usetime = 2500,
		}
	},

	["customizableplate"] = {
		label = "customizableplate",
		weight = 200,
		stack = false,
		close = true,
	},

	['bread'] = {
		label = 'Bread',
		weight = 190,
		stack = false,
		consume = 0,
	},

	['nitrocannister'] = {
		label = 'Nitro Can',
		weight = 100,
		stack = false,
		consume = 0,
	},

	['wrench'] = {
		label = 'Wrench',
		weight = 100,
		stack = false,
		consume = 0,
	},

	['kanebo'] = {
		label = 'Kanebo',
		weight = 100,
		stack = true,
		consume = 1,
		client = {
			--anim = { dict = 'anim@amb@clubhouse@tutorial@bkr_tut_ig3@', clip = 'machinic_loop_mechandplayer' },
			disable = { move = true, car = true, combat = true },
			usetime = 5000,
			cancel = true
		}
	},

	['money'] = {
		label = 'Money',
	},

	['mustard'] = {
		label = 'Mustard',
		weight = 500,
		client = {
			status = { hunger = 25000, thirst = 25000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_food_mustard`, pos = vec3(0.01, 0.0, -0.07), rot = vec3(1.0, 1.0, -1.5) },
			usetime = 2500,
			--notification = 'You.. drank mustard'
		}
	},

	['water'] = {
		label = 'Aqua',
		weight = 50,
		client = {
			status = { thirst = 150000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ld_flow_bottle`, pos = vec3(0.03, 0.03, 0.02), rot = vec3(0.0, 0.0, -1.5) },
			usetime = 2500,
			cancel = true,
			--notification = 'You drank some refreshing water'
		}
	},

	['hack_usb'] = {
		label = 'hack_usb',
		weight = 10,
		stack = true,
		close = true,
		description = ''
	},

	['moneywash_card'] = {
		label = 'moneywash_card',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['armor'] = {
		label = 'Armor',
		weight = 10000,
		stack = true,
		close = true,
		description = 'Armor',
		client = {
			anim = { dict = 'clothingshirt', clip = 'try_shirt_positive_d' },
            usetime = 4000
		}
	},

	['copper'] = {
		label = 'Tembaga',
		weight = 150,
		stack = true,
		close = true,
		description = '',
	},

	-- Mech Item

	['drift'] = {
        label = 'Drift',
        weight = 50,
        stack = true,
        close = true,
    },

	['fixkit'] = {
        label = 'Repair Kit',
        weight = 50,
        stack = true,
        close = true,
        consume = 0,
    },

	['tyrekit'] = {
		label = 'Tyrekit Kit',
		weight = 120,
		stack = true,
		close = true,
		description = '',
		client = {
			anim = { scenario = '"CODE_HUMAN_MEDIC_KNEEL' },
			export = 'nabstore-item.tyrekit:onUse',
			disable = { move = true, car = true, combat = true },
			usetime = 10000,
			label = 'Menggunakan Tyrekit',
			cancel = true
		}
	},

	['weaponrepairkit'] = {
		label = 'Toolkit Senjata',
		weight = 120,
		stack = true,
		close = true,
		description = ''
	},

	['repairkit'] = {
		label = 'Tool Kit',
		weight = 10,
		stack = true,
		close = true,
		description = nil,
		client = {
			anim = { dict = 'mini@repair', clip = 'fixing_a_player' },
			export = 'nabstore-item.esx_mechanicjob:onFixtool',
			disable = { move = true, car = true, combat = true },
			usetime = 20000,
			label = 'Menggunakan Toolkikt',
			cancel = true
		},
	},

	['ore_copper'] = {
		label = 'Copper Ore',
		weight = 5,
		stack = true,
		close = true,
		description = ''
	},

	['ore_iron'] = {
		label = 'Iron Ore',
		weight = 10,
		stack = true,
		close = true,
		description = ''
	},

	['ore_gold'] = {
		label = 'Gold Ore',
		weight = 25,
		stack = true,
		close = true,
		description = ''
	},

	['ore_diamond'] = {
		label = 'Diamond Ore',
		weight = 50,
		stack = true,
		close = true,
		description = ''
	},

	['ore_blackdiamond'] = {
		label = 'Black Diamond Ore',
		weight = 50,
		stack = true,
		close = true,
		description = ''
	},

	['diamond'] = {
		label = 'Diamond',
		weight = 150,
		stack = true,
		close = true,
		description = ''
	},

	['black_diamond'] = {
		label = 'Black Diamond',
		weight = 120,
		stack = true,
		close = true,
		description = ''
	},

	['gold'] = {
		label = 'Gold',
		weight = 150,
		stack = true,
		close = true,
		description = ''
	},

	['iron'] = {
		label = 'Iron',
		weight = 150,
		stack = true,
		close = true,
		description = ''
	},

	['iron'] = {
		label = 'Iron',
		weight = 150,
		stack = true,
		close = true,
		description = ''
	},

	['batukapurs'] = {
		label = 'Batu Kapur',
		weight = 150,
		stack = true,
		close = true,
		description = ''
	},

	['semenn'] = {
		label = 'Semen',
		weight = 150,
		stack = true,
		close = true,
		description = ''
	},

	['metalscrap'] = {
		label = 'Metalscrap',
		weight = 40,
		stack = true,
		close = true,
		description = ''
	},

	['aluminum'] = {
		label = 'Alumunium',
		weight = 40,
		stack = true,
		close = true,
		description = ''
	},

	['steel'] = {
		label = 'Steel',
		weight = 40,
		stack = true,
		close = true,
		description = ''
	},

	['rubber'] = {
		label = 'Rubber',
		weight = 40,
		stack = true,
		close = true,
		description = ''
	},

	['glass'] = {
		label = 'Glass',
		weight = 40,
		stack = true,
		close = true,
		description = ''
	},

	['broken_components'] = {
		label = 'Komponen Rusak',
		weight = 40,
		stack = true,
		close = true,
		description = ''
	},

	['gunpowder'] = {
		label = 'Bubuk Mesiu',
		weight = 40,
		stack = true,
		close = true,
		description = ''
	},

	['coal'] = {
		label = 'Coal',
		weight = 50,
		stack = true,
		close = true,
		description = ''
	},

	['wool'] = {
		label = 'Kapas',
		weight = 120,
		stack = true,
		close = true,
		description = ''
	},


	['printerdocument'] = {
		label = 'Dokumen',
		weight = 120,
		stack = false,
		close = false,
		description = '',
		client = {
			export = 'naufal-printer.printer:useitem'
		}
	},

	['kertashvs'] = {
		label = 'Kertas HVS',
		weight = 120,
		stack = true,
		close = true,
		description = ''
	},

	['blindfold'] = {
		label = 'Karung',
		weight = 120,
		stack = true,
		close = true,
		description = ''
	},

	['kain'] = {
		label = 'Kain',
		weight = 120,
		stack = true,
		close = true,
		description = ''
	},

	['pakaian'] = {
		label = 'Pakaian',
		weight = 150,
		stack = true,
		close = true,
		description = ''
	},


	['nabstorekit'] = {
		label = 'Staterpack Kit',
		weight = 120,
		stack = true,
		close = true,
		description = 'You Claimed A Starterpack',
		-- client = {
		-- 	export = 'zh-vehbox.zh-vehbox:client:ClaimVehicle'
		-- }
	},

	['fabric'] = {
		label = 'Fabric',
		weight = 120,
		stack = true,
		close = true,
		description = ''
	},

	['clothe'] = {
		label = 'Clothe',
		weight = 40,
		stack = true,
		close = true,
		description = ''
	},

	['wood'] = {
		label = 'Wood',
		weight = 120,
		stack = true,
		close = true,
		description = ''
	},

	['teropong'] = {
		label = 'Teropong',
		weight = 10,
		stack = true,
		close = true,
		description = '',
		client = {
			event = 'binoculars:Activate'
		}
	},

	['packaged_wood'] = {
		label = 'Kayu Paket',
		weight = 150,
		stack = true,
		close = true,
		description = ''
	},

	['crab'] = {
		label = 'Crab',
		weight = 50,
		stack = true,
		close = true,
		description = ''
	},

	['packed_crab'] = {
		label = 'Packed Crab',
		weight = 50,
		stack = true,
		close = true,
		description = ''
	},

	['packed_shrimp'] = {
		label = 'Packed Shrimp',
		weight = 50,
		stack = true,
		close = true,
		description = ''
	},

	['shrimp'] = {
		label = 'Shrimp',
		weight = 50,
		stack = true,
		close = true,
		description = ''
	},

	['fish'] = {
		label = 'Fish',
		weight = 50,
		stack = true,
		close = true,
		description = ''
	},

	['tuna'] = {
		label = 'Tuna',
		weight = 650,
		stack = true,
		close = false,
	},
	
	['salmon'] = {
		label = 'Salmon',
		weight = 50,
		stack = true,
		close = false,
	},

	['beef'] = {
		label = 'Beef',
		weight = 50,
		stack = true,
		close = false,
	},

	['mushroom'] = {
		label = 'Mushroom',
		weight = 50,
		stack = true,
		close = false,
	},

	['trout'] = {
		label = 'Trout',
		weight = 250,
		stack = true,
		close = false,
	},

	['anchovy'] = {
		label = 'Anchovy',
		weight = 50,
		stack = true,
		close = false,
	},

	['fishbait'] = {
		label = 'Fish Bait',
		weight = 50,
		stack = true,
		close = false,
	},

	['fishingrod'] = {
		label = 'Fishing Rod',
		weight = 800,
		stack = true,
		close = true,
	},

	['alive_chicken'] = {
		label = 'Ayam Hidup',
		weight = 120,
		stack = true,
		close = true,
		description = ''
	},

	['slaughtered_chicken'] = {
		label = 'Ayam Potong',
		weight = 120,
		stack = true,
		close = true,
		description = ''
	},

	['padi'] = {
        label = 'Padi',
		description = 'padi yang bagus, jual ke pemilik restaurant di kota untuk harga yg mahal/ jual ke toko buah',
        weight = 1000,
        stack = true,
        close = true,
    },

	['packaged_chicken'] = {
		label = 'Kemasan Ayam',
		weight = 150,
		stack = true,
		close = true,
		description = ''
	},

	['fishbait'] = {
		label = 'fish bait',
		weight = 30,
		stack = true,
		close = true,
		description = ''
	},

	['fishingrod'] = {
		label = 'fishing rod',
		weight = 2,
		stack = true,
		close = true,
		description = ''
	},

	['shark'] = {
		label = 'shark',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

-- Item Clothes

	['uwupurpleplush'] = { 
		label = "uWu Purple Plush", 
		weight = 200, 
		stack = true,
		close = true, 
		client = {
			export = 'glo_jobs.qb-uwujob:client:uwupurpleplush'
		},
		description = "Its just a uWu Plush Toy"
	},

	['uwugreenplush'] = {
		label = "uWu Green Plush", 
		weight = 200, 
		stack = true,
		close = true,
		client = {
			export = 'glo_jobs.qb-uwujob:client:uwugreenplush'
		},
		description = "Its just a uWu Plush Toy"
	},

	['uwublueplush'] = {
		label = "uWu Blue Plush", 
		weight = 200, 
		stack = true,
		close = true,
		client = {
			export = 'glo_jobs.qb-uwujob:client:uwublueplush'
		},
		description = "Its just a uWu Plush Toy"
	},

	['uwubrownplush'] = {
		label = "uWu Brown Plush", 
		weight = 200, 
		stack = true,
		close = true,
		client = {
			export = 'glo_jobs.qb-uwujob:client:uwubrownplush'
		},
		description = "Its just a uWu Plush Toy"
	},

	['uwuyellowplush'] = {
		label = "uWu Yellow Plush", 
		weight = 200, 
		stack = true,
		close = true, 
		client = {
			export = 'glo_jobs.qb-uwujob:client:uwuyellowplush'
		},
		description = "Its just a uWu Plush Toy"
	},

	['uwuredplush'] = {
		label = "uWu Red Plush", 
		weight = 200, 
		stack = true,
		close = true, 
		client = {
			export = 'glo_jobs.qb-uwujob:client:uwuredplush'
		},
		description = "Its just a uWu Plush Toy"
	},

	['uwugreenrareplush'] = { 
		label = "uWu Rare Green Plush", 
		weight = 200, 
		stack = true,
		close = true,
		client = {
			export = 'glo_jobs.qb-uwujob:client:uwugreenrareplush'
		},
		description = "Its just a uWu Plush Toy"
	},

	['uwupinkrareplush'] = {
		label = "uWu Rare Pink Plush", 
		weight = 200, 
		stack = true,
		close = true,
		client = {
			export = 'glo_jobs.qb-uwujob:client:uwupinkrareplush'
		},
		description = "Its just a uWu Plush Toy"
	},

	['ishar'] = {
		label = 'Ishar Valorant',
		weight = 1,
		stack = true,
		close = true,
		client = {
			remove = function(count)
				if count < 1 then
					TriggerEvent('valorant:client:deleteobject')
				end
			end
		},
		description = ''
	},

	['killjoy_babyshop'] = {
		label = 'Kill Joy Valorant',
		weight = 1,
		stack = true,
		close = true,
		client = {
			remove = function(count)
				if count < 1 then
					TriggerEvent('valorant:client:deleteobject')
				end
			end
		},
		description = ''
	},

	['sage_babyshop'] = {
		label = 'Sage Valorant',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},
	
	['reyna_babyshop'] = {
		label = 'Reyna Valorant',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['cypher_babyshop'] = {
		label = 'Cypher Valorant',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['jett_babyshop'] = {
		label = 'Jett Valorant',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},


	['backpack_chubbycat'] = {
		label = 'Backpack Chubby Cat',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['backpack_chubbypenguin'] = {
		label = 'Backpack Chubby Penguin',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['catponchoblack'] = {
		label = 'Cat Poncho Black',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['catponchoblue'] = {
		label = 'Cat Poncho Blue',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['catponchogreen'] = {
		label = 'Cat Poncho Green',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['catponchopink'] = {
		label = 'Cat Poncho Pink',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['catponchowhite'] = {
		label = 'Cat Poncho White',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['catponchoyellow'] = {
		label = 'Cat Poncho Yellow',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['hatsluffy'] = {
		label = 'Hats Luffy',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['starleon'] = {
		label = 'Starleon',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['sharkleon'] = {
		label = 'SharkLeon',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['werewolfleon'] = {
		label = 'Were Wolf Leon',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['hatwerewolf'] = {
		label = 'hat Were Wolf Leon',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['wolfreon'] = {
		label = 'Wolf Reon',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['wolfleon'] = {
		label = 'Wolf Leon',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['sharky'] = {
		label = 'Sharky',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['bousi_01'] = {
		label = 'Bousi 01',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['perched_01'] = {
		label = 'Perched 01',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['deer_01'] = {
		label = 'Deer 01',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['catexcited'] = {
		label = 'Cat Excited',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['bearshibanita'] = {
		label = 'Bear Shibanita',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['backpackshibanita'] = {
		label = 'Backpack Shibanita',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},	

	['heatsonhead'] = {
		label = 'Heats On Head',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},
	
	['magiccirclerad'] = {
		label = 'Magic Circle Rad',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['magiccircleorange'] = {
		label = 'Magic Circle Orange',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['dino'] = {
		label = 'Dino',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['charmender'] = {
		label = 'Charmander',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['cryingcat'] = {
		label = 'Crying Cat',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['doghat'] = {
		label = 'Dog Hat',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['dragon'] = {
		label = 'Dragon',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['fallguysdragon'] = {
		label = 'Fall Guys Dragon',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['fallguyviking'] = {
		label = 'Fall Guys Viking',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['funshinebear'] = {
		label = 'Fun Shine Bear',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['happycat'] = {
		label = 'Happy Cat',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['harmonybear'] = {
		label = 'Harmony Bear',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['hatchopper'] = {
		label = 'Hat Chopper',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['hatshibanita'] = {
		label = 'Hat Shibanita',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['hungrycat'] = {
		label = 'Hungry Cat',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['inosuke'] = {
		label = 'Inosuke',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['keroppi'] = {
		label = 'Keroppi',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['luffy'] = {
		label = 'Luffy',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['patcheel'] = {
		label = 'Pat Cheel',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['pikachu'] = {
		label = 'Pikachu',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['plushpandapo'] = {
		label = 'Plush Panda Po',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['rainbowcat'] = {
		label = 'Rainbowcat',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['sharebear'] = {
		label = 'Share Bear',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['shibanita'] = {
		label = 'Shibanita',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['teapotrex'] = {
		label = 'Teapotrex',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['turtle'] = {
		label = 'sea turtle',
		weight = 3,
		stack = true,
		close = true,
		description = ''
	},

	['turtlebait'] = {
		label = 'turtle bait',
		weight = 10,
		stack = true,
		close = true,
		description = ''
	},

	['usb_prisonbreak'] = {
		label = 'Usb Prison',
		weight = 10,
		stack = true,
		close = true,
		description = ''
	},

	['blackdiamond'] = {
		label = 'Black Diamond',
		weight = 10,
		stack = true,
		close = true,
		description = ''
	},

	['jewel'] = {
		label = 'Jewel',
		weight = 10,
		stack = true,
		close = true,
		description = ''
	},

	['diamond_ring'] = {
		label = 'Diamond Ring',
		weight = 10,
		stack = true,
		close = true,
		description = ''
	},

	['diamond_chain'] = {
		label = 'Diamond Chain',
		weight = 10,
		stack = true,
		close = true,
		description = ''
	},

	['goldchain'] = {
		label = 'Gold Chain',
		weight = 10,
		stack = true,
		close = true,
		description = ''
	},

	['card_hack'] = {
		label = 'Kartu Hacking',
		weight = 10,
		stack = true,
		close = true,
		description = ''
	},

	['hackertablet'] = {
		label = 'Shop Hacking Tablet',
		weight = 100,
		stack = true,
		close = true,
		description = ''
	},

	['police_stormram'] = {
		label = 'Stormram',
		weight = 100,
		stack = true,
		close = true,
		description = ''
	},

	['lockpick'] = {
		label = 'Lockpick',
		weight = 100,
		stack = true,
		close = true,
		description = ''
	},

	['grapplehook'] = {
		label = 'Grapple Hook',
		weight = 100,
		stack = true,
		close = true,
		description = '',
		client = {
			export = 'qb-grapplegun.qb-grapplegun:client:UseGrappleGun'
		}
	},

	['advancedlockpick'] = {
		label = 'Advanced Lockpick',
		weight = 100,
		stack = true,
		close = true,
		description = ''
	},

	['scissors'] = {
		label = 'scissors',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['ziptieremover'] = {
		label = 'ziptie remover',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['zipties'] = {
		label = 'zipties',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['meat'] = {
		label = 'Meat',
		weight = 150,
		stack = true,
		close = true,
		description = ''
	},

	['leather'] = {
		label = 'Leather',
		weight = 150,
		stack = true,
		close = true,
		description = ''
	},

	['plastic'] = {
		label = 'Plastik',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['watergalon'] = {
		label = 'Galon Water',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	["syphoningkit"] = {					
        label = "Syphoning Kit", 			
        weight = 5000, 		
        stack = false,
		close = true, 
        description = "A kit made to siphon gasoline from vehicles",
    },

	["jerrycan"] = {				
        label = "Jerry Can", 				
        weight = 15000, 	
        stack = false,
		close = true,
        description = "A Jerry Can made to hold gasoline."
    },

	['galon'] = {
		label = 'Galon',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	-- ['wheelchair'] = {
	-- 	label = 'wheelchair',
	-- 	weight = 1,
	-- 	stack = true,
	-- 	close = false,
	-- 	description = ''
	-- },

	['wheelchair'] = {
		label = 'wheelchair',
		weight = 1,
		stack = false,
		close = true,
		client = {
			event = 'tnj-vehicles:wheelchair'
		},
		description = ''
	},

	['hoverboard'] = {
		label = 'Hoverboard',
		weight = 1,
		stack = false,
		close = true,
		client = {
			event = 'tnj-vehicles:hoverboard'
		},
		description = ''
	},

	-- ['skateboard'] = {
	-- 	label = 'Skateboard',
	-- 	weight = 1,
	-- 	stack = false,
	-- 	close = true,
	-- 	client = {
	-- 		event = 'jim-skateboard:PickPlace'
	-- 	},
	-- 	description = ''
	-- },

	-- Pet Shop

	['petfood'] = {
		label = 'Pet Food',
		weight = 500,
		stack = true,
		close = true,
		description = 'Ball'
	},

	['tennisball'] = {
		label = 'Tennis Ball',
		weight = 500,
		stack = true,
		close = true,
		description = 'Food'
	},	

	-- Sign Robbery
	['dontblockintersectionsign'] = {
		label = 'Dont Block Section Sign',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['leftturnsign'] = {
		label = 'Left Turn Sign',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['noparkingsign'] = {
		label = 'No Parking Sign',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},	

	['notrespassingsign'] = {
		label = 'No Tres Passing Sign',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},	

	['rightturnsign'] = {
		label = 'Right Turn Sign',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['stopsign'] = {
		label = 'Stop Sign',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['uturnsign'] = {
		label = 'U Turn Sign',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['walkingmansign'] = {
		label = 'Walking Man Sign',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},	

	['yieldsign'] = {
		label = 'Yield Sign',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},	

--Penyelam

	['diving_gear'] = {
		label = 'Diving Gear',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['diving_fill'] = {
		label = 'Diving Fill',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['dendrogyra_coral'] = {
		label = 'Dendrogyra',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['antipatharia_coral'] = {
		label = 'Antipatharia',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['petrol'] = {
		label = 'Petrol',
		weight = 120,
		stack = true,
		close = true,
		description = ''
	},

	['petrol_raffin'] = {
		label = 'Petrol Raffin',
		weight = 120,
		stack = true,
		close = true,
		description = ''
	},

	['essence'] = {
		label = 'Paket Minyak',
		weight = 150,
		stack = true,
		close = true,
		description = ''
	},

	['bagofcash'] = {
		label = 'bagofcash',
		weight = 5,
		stack = true,
		close = true,
		description = ''
	},

	['sorted_money'] = {
		label = 'sorted_money',
		weight = 10,
		stack = true,
		close = true,
		description = ''
	},

	['meth'] = {
		label = 'Meth',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['methbag'] = {
		label = 'methbag',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	-- Tanaman QbCore
	['weedseed'] = {
		label = 'weedseed',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['weed'] = {
		label = 'Kanabis',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['plantpot'] = {
		label = 'Pot Tanaman Kanabis',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['plantpotmeth'] = {
		label = 'Tong Meth',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['coke_seed'] = {
		label = 'Biji Coke',
		weight = 100,
		stack = true,
		close = true,
		description = '',
		client = {
			event = 'nanem:useItem'
		}
	},

	['weed_seed'] = {
		label = 'Biji Kanabis',
		weight = 100,
		stack = true,
		close = true,
		description = '',
		client = {
			event = 'nanem:useItem'
		}
	},

	['weedplant_seedm'] = {
		label = 'Male Weed Seed',
		weight = 100,
		stack = true,
		close = true,
		description = ''
	},

	['weedplant_seedf'] = {
		label = 'Female Weed Seed',
		weight = 100,
		stack = true,
		close = true,
		description = ''
	},

	['weedplant_branch'] = {
		label = 'Weed Branch',
		weight = 100,
		stack = true,
		close = true,
		description = ''
	},

	['weedplant_weed'] = {
		label = 'Dried Weed',
		weight = 100,
		stack = true,
		close = true,
		description = ''
	},

	['weedplant_packedweed'] = {
		label = 'Packed Weed',
		weight = 100,
		stack = true,
		close = true,
		description = ''
	},

	['weedplant_package'] = {
		label = 'Suspicious Package',
		weight = 100,
		stack = true,
		close = true,
		description = ''
	},

	['weed_nutrition'] = {
		label = 'Plant Fertilizer',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['water_bottle'] = {
		label = 'Water Bottle',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['empty_weed_bag'] = {
		label = 'Empty Weed Bag',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['acetone'] = {
		label = 'acetone',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['amonia'] = {
		label = 'amonia',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['coke'] = {
		label = 'Coke',
		weight = 100,
		stack = true,
		close = true,
		description = ''
	},

	['coke_pooch'] = {
		label = 'Coke Package',
		weight = 100,
		stack = true,
		close = true,
		client = {
			status = { stress = -250000, drunk = 250000 },
			anim = { dict = 'anim@safehouse@bong', clip = 'bong_stage3' },
			prop = { model = `hei_heist_sh_bong_01`, bone = 18905, pos = vec3(0.10, -0.25, 0.0), rot = vec3(95.0, 190.0, 180.0) },
			disable = { move = false, car = true, combat = true },
			usetime = 10000,
		},
		description = ''
	},

	['meth_pooch'] = {
		label = 'Meth Package',
		weight = 100,
		stack = true,
		close = true,
		client = {
			status = { stress = -250000, drunk = 250000, happiness = 200000 },
			anim = { dict = 'anim@safehouse@bong', clip = 'bong_stage3' },
			prop = { model = `hei_heist_sh_bong_01`, bone = 18905, pos = vec3(0.10, -0.25, 0.0), rot = vec3(95.0, 190.0, 180.0) },
			disable = { move = false, car = true, combat = true },
			usetime = 10000,
		},
		description = ''
	},

	-- Petasan

	['firework1'] = {
		label = 'Firework 1',
		weight = 100,
		stack = true,
		close = true,
		description = ''
	},	

	['firework2'] = {
		label = 'Firework 2',
		weight = 100,
		stack = true,
		close = true,
		description = ''
	},	

	['firework3'] = {
		label = 'Firework 3',
		weight = 100,
		stack = true,
		close = true,
		description = ''
	},	

	['firework4'] = {
		label = 'Firework 4',
		weight = 100,
		stack = true,
		close = true,
		description = ''
	},	

	-- End oF Petasan

	['moonshine'] = {
		label = 'straight moonshine',
		weight = 100,
		stack = true,
		close = true,
		description = ''
	},

	['moonshine_pooch'] = {
		label = 'bottled moonshine',
		weight = 100,
		stack = true,
		close = true,
		description = ''
	},


	['kursiportable'] = {
		label = 'Kursi Portable',
		weight = 100,
		stack = true,
		close = true,
		description = ''
	},
	
	['polaroid'] = {
		label = 'Polaroid',
		weight = 900,
		close = true,
		stack = false,
	},

	['album'] = {
		label = 'Album',
		weight = 70,
		close = true,
		stack = false,
	},

	['camera'] = {
		label = 'Camera',
		weight = 900,
		close = true,
		stack = false,
	},
	
	['photo'] = {
		label = 'Photo',
		weight = 70,
		close = true,
		stack = false,
	},

	['photo2'] = {
		label = 'Photo Polaroid',
		weight = 70,
		close = true,
		stack = true,
	},

	['kertasfoto'] = {
		label = 'Kertas Photo',
		weight = 70,
		close = true,
		stack = true,
	},

	['printerpolaroid'] = {
		label = 'Printer Polaroid',
		weight = 70,
		close = true,
		stack = true,
	},

	['fatture'] = {
		label = 'Bill',
		weight = 1,
		stack = true,
		close = true,
		description = nil,
	},

	['backpack'] = {
		label = 'Backpack',
		weight = 220,
		stack = false,
		consume = 0,
		client = {
			export = 'glo_base.openBackpack'
		}
	},

	['walking_stick'] = {
		label = 'Tongkat Bantu ',
		weight = 220,
		stack = false,
		close = true,
		client = {
			export = 'glo_walkingsticks.stg_walkingstick'
		},
	},

	['painkillers'] = {
		label = 'Painkillers',
		weight = 10,
		stack = true,
		close = true,
		description = nil
	},

	['ifaks'] = {
		label = 'Ifaks',
		weight = 10,
		stack = true,
		close = true,
		client = {
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ecola_can`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
			disable = { move = false, car = true, combat = true },
			usetime = 2500,
		},
		description = nil
	},

	['opium'] = {
		label = 'opium',
		weight = 100,
		stack = true,
		close = true,
		description = ''
	},

	['ammonia'] = {
		label = 'ammonia',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['coca'] = {
		label = 'unpackaged cocain',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['labcard'] = {
		label = 'lab card',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['packagedcoca'] = {
		label = 'packaged cocain',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['packagedmeth'] = {
		label = 'packaged meth',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['packagedweed'] = {
		label = 'packaged weed',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['sacid'] = {
		label = 'sodyum benzoat',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['blowtorch'] = {
		label = 'blowtorch',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['c4'] = {
		label = 'c4',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['alucisetas'] = {
		label = 'jamur halusinogen',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['bijigandum'] = {
		label = 'biji gandum',
		weight = 10,
		stack = true,
		close = true,
		description = ''
	},

	['bijikelapa'] = {
		label = 'biji kelapa',
		weight = 10,
		stack = true,
		close = true,
		description = ''
	},

	['cannabis'] = {
		label = 'cannabis',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['chemicals'] = {
		label = 'chemicals',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['calculator'] = {
		label = 'Calculator',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['chemicalslisence'] = {
		label = 'chemicals license',
		weight = 0,
		stack = true,
		close = true,
		description = ''
	},

	['coca_leaf'] = {
		label = 'coca leaf',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['cutted_wood'] = {
		label = 'Kayu Potong',
		weight = 100,
		stack = true,
		close = true,
		description = ''
	},

	['gandum'] = {
		label = 'gandum',
		weight = 10,
		stack = true,
		close = true,
		description = ''
	},

	['haribo'] = {
		label = 'permen haribo',
		weight = 10,
		stack = true,
		close = true,
		description = ''
	},

	['heroin'] = {
		label = 'heroin',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['hydrochloric_acid'] = {
		label = 'hydrochloric acid',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['id_card_f'] = {
		label = 'malicious access card',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['kelapa'] = {
		label = 'buah kelapa',
		weight = 10,
		stack = true,
		close = true,
		description = ''
	},

	['lsa'] = {
		label = 'lsa',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['lsd'] = {
		label = 'lsd',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['marijuana'] = {
		label = 'marijuana',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['moneywash'] = {
		label = 'moneywash license',
		weight = 0,
		stack = true,
		close = true,
		description = ''
	},

	['packaged_plank'] = {
		label = 'paket kayu',
		weight = 120,
		stack = true,
		close = true,
		description = ''
	},

	['pesticid'] = {
		label = 'pestisida',
		weight = 10,
		stack = true,
		close = true,
		description = ''
	},

	['poppyresin'] = {
		label = 'poppy resin',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['secure_card'] = {
		label = 'secure id card',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['setahas'] = {
		label = 'jamur',
		weight = 10,
		stack = true,
		close = true,
		description = ''
	},

	['sodium_hydroxide'] = {
		label = 'sodium hydroxide',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['stancerkit'] = {
		label = 'alat stancer',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['stone'] = {
		label = 'Batu',
		weight = 200,
		stack = true,
		close = true,
		description = ''
	},

	['sulfuric_acid'] = {
		label = 'sulfuric acid',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['boombox'] = {
		label = 'boombox',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['guide'] = {
		label = 'Buku Panduan',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['thionyl_chloride'] = {
		label = 'thionyl chloride',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['washed_stone'] = {
		label = 'Batu cuci',
		weight = 200,
		stack = true,
		close = true,
		description = ''
	},

	['serbukkapur'] = {
		label = 'Serbuk Kapur',
		weight = 200,
		stack = true,
		close = true,
		description = ''
	},

	['thermal_charge'] = {
		label = 'thermal_charge',
		weight = 250,
		stack = true,
		close = true,
		description = ''
	},

	['weapon_patrolcan'] = {
		label = 'jerigen',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['mleko'] = {
		label = 'Susu',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['kotaksusu'] = {
		label = 'Kotak Susu',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},

	['heavyarmor'] = {
		label = 'Heavy Armor',
		weight = 10000,
		stack = true,
		client = {
			anim = { dict = 'clothingshirt', clip = 'try_shirt_positive_d' },
            usetime = 4000
		}
	},

	['b_apel'] = {
		label = 'Bibit Apel',
		weight = 1,
		stack = true,
		close = true,
		description = '',
	},

	['b_tomat'] = {
		label = 'Bibit Tomat',
		weight = 1,
		stack = true,
		close = true,
		description = '',
	},

	['b_padi'] = {
		label = 'Bibit Padi',
		weight = 1,
		stack = true,
		close = true,
		description = '',
	},

	['b_tebu'] = {
		label = 'Bibit Tebu',
		weight = 1,
		stack = true,
		close = true,
		description = '',
	},

	['b_cabe'] = {
		label = 'Bibit Cabe',
		weight = 1,
		stack = true,
		close = true,
		description = '',
	},

	['b_stroberi'] = {
		label = 'Bibit Stroberi',
		weight = 1,
		stack = true,
		close = true,
		description = '',
	},

	['b_jeruk'] = {
		label = 'Bibit Jeruk',
		weight = 1,
		stack = true,
		close = true,
		description = '',
	},

	['bibit_cabe'] = {
		label = 'bibit cabe',
		weight = 1,
		stack = true,
		close = true,
		description = '',
		client = {
			event = 'nanem:useItem'
		}
	},

	['bibit_daunbawang'] = {
		label = 'bibit daun bawang',
		weight = 1,
		stack = true,
		close = true,
		description = '',
		client = {
			event = 'nanem:useItem'
		}
	},

	['bibit_jeruk'] = {
		label = 'bibit jeruk',
		weight = 1,
		stack = true,
		close = true,
		description = '',
		client = {
			event = 'nanem:useItem'
		}
	},

	['bibit_kentang'] = {
		label = 'bibit kentang',
		weight = 1,
		stack = true,
		close = true,
		description = '',
		client = {
			event = 'nanem:useItem'
		}
	},

	['bibit_tebu'] = {
		label = 'bibit tebu',
		weight = 1,
		stack = true,
		close = true,
		description = '100',
		client = {
			event = 'nanem:useItem'
		}
	},

	['bibit_teh'] = {
		label = 'bibit teh',
		weight = 1,
		stack = true,
		close = true,
		description = '',
		client = {
			event = 'nanem:useItem'
		}
	},

	['bibit_tomat'] = {
		label = 'bibit tomat',
		weight = 1,
		stack = true,
		close = true,
		description = '',
		client = {
			event = 'nanem:useItem'
		}
	},
	
	['jeruk'] = {
		label = 'jeruk',
		weight = 120,
		stack = true,
		close = true,
		description = ''
	},

	['cabe'] = {
		label = 'cabe',
		weight = 120,
		stack = true,
		close = true,
		description = ''
	},

	['note'] = {
		label = 'Notes',
		weight = 120,
		stack = true,
		close = true,
		description = '',
		-- client = {
		-- 	export = 'notepad.lkrp_notepad:OpenNotepadGui'
		-- }
	},

	['tomat'] = {
		label = 'tomat',
		weight = 120,
		stack = true,
		close = true,
		description = ''
	},

	['sususapi'] = {
		label = 'Susu Sapi',
		weight = 150,
		stack = true,
		description = 'Susu Sapi Segar ! bukan susu ... ',
		client = {
			status = { drunk = -100000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ecola_can`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
			usetime = 2500,
			--notification = 'You quenched your thirst with Jus Jeruk'
		}
	},

	['degan'] = {
		label = 'Degan',
		weight = 150,
		stack = true,
		description = '',
		client = {
			status = { drunk = -1000000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ecola_can`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
			usetime = 5000,
			--notification = 'You quenched your thirst with Jus Jeruk'
		}
	},

	['coconut'] = {
        label = 'Kelapa',
		description = '',
        weight = 150,
        stack = true,
        close = true,
    },

	['pisang'] = {
		label = 'Buah pisang',
		weight = 150,
		stack = true,
        close = true,
		description = 'Buah pisang ini sangatlah lezat !',
	},

	['apel'] = {
		label = 'Buah apel',
		weight = 150,
		stack = true,
		consume = 0,
		description = 'Buah apel ini sangatlah lezat !',
	},

	['kentang'] = {
		label = 'kentang',
		weight = 2,
		stack = true,
		close = true,
		description = ''
	},
	['lettuce'] = {
        label = 'Selada',
		description = 'selada yang bagus, jual ke pemilik restaurant di kota untuk harga yg mahal/ jual ke toko buah',
        weight = 150,
        stack = true,
        close = true,
    },

	['strawberry'] = {
        label = 'Strawberry',
		description = 'strawberry yang bagus, jual ke pemilik restaurant di kota untuk harga yg mahal/ jual ke toko buah',
        weight = 150,
        stack = true,
        close = true,
    },

	['daun_bawang'] = {
		label = 'daun bawang',
		weight = 120,
		stack = true,
		close = true,
		description = ''
	},

	['grape'] = {
		label = 'Anggur',
		weight = 120,
		stack = true,
		close = true,
		description = ''
	},

	['tebu'] = {
		label = 'tebu',
		weight = 120,
		stack = true,
		close = true,
		description = ''
	},

	['scallot'] = {
		label = 'scallot',
		weight = 120,
		stack = true,
		close = true,
		description = ''
	},

	['teh'] = {
		label = 'teh',
		weight = 120,
		stack = true,
		close = true,
		description = ''
	},
	-- Bahan Pedagang --
	['beras'] = {
		label = 'Beras',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},
	['daging'] = {
		label = 'Daging',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},
	['kulit'] = {
		label = 'Kulit',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},
	['tepung'] = {
		label = 'Tepung Terigu',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},
	['minyak'] = {
		label = 'Minyak Goreng',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},
	['kopi_bubuk'] = {
		label = 'Biji Kopi',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},
	['esbatu'] = {
		label = 'Es Batu',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},
	['caramel'] = {
		label = 'Caramel',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},
	['gula'] = {
		label = 'Gula Batu',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},
	['mie'] = {
		label = 'Mie Mentah',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},
	['daunteh'] = {
		label = 'Daun Teh',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},
	['sayuran'] = {
		label = 'Sayuran',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},
	-- Lainnya --
	-- ['contract'] = {
	-- 	label = 'Kontrak Kendaraan',
	-- 	weight = 1,
	-- 	stack = true,
	-- 	close = true,
	-- 	description = '',
	-- },

	['contract'] = {
		label = 'Contract',
		consume = 0,
		stack = false,
		close = true,
		weight = 1,
		client = {
			export = 'krs_contract.contract'
		}
	},

	['tiketoplas'] = {
		label = 'Tiket Oplas',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},
	['obat'] = {
		label = 'Obat Netralisir',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},
	['bgaram'] = {
		label = 'Garam',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},
	['paycheck'] = {
		label = 'Paycheck',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},
	['laptop_h'] = {
		label = 'laptop_h',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},
	['tabungoksigen'] = {
		label = 'Tabung Oksigen',
		weight = 1,
		stack = true,
		close = true,
		description = ''
	},
	['blood'] = { -- name must be the same as in server side
		label = 'Blood',
		weight = 40,
		stack = true,
		close = true,
	},
	['megaphone'] = {
		label = 'Megaphone',
		weight = 10,
		stack = true,
		close = true,
	},

	['uvlight'] = {
		label = 'uv flashlight',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['redwoods'] = {
        label = 'Redwoods',
        weight = 0,
        stack = false,
        close = true,
        description = 'Pack of Original Red Wood Killer Cigarettes',
        consume = 0,
        client = {
            status = { stress = -100000 },
            anim = { dict = 'amb@world_human_aa_smoke@male@idle_a', clip = 'idle_c', flag = 49 },
            prop = { model = 'prop_cs_ciggy_01', pos = { x = 0.00, y = 0.0, z = -0.00}, rot = { x = 0.0, y = 0.0, z = 0.0}, bone = 28422 },
            usetime = 15000,
            label = 'SMOKING A CIGARETTE . . .',
        },
        buttons = {
            {
                label = 'Remove Cigarette',
                action = function(slot)
                    TriggerServerEvent('gr8_stuff:item:removeCig', slot, {indent=true})
                end
            },
        }
    },

	['bagofdope'] = {
		label = 'bag of dope',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['dopebag'] = {
		label = 'ziplock bag',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['drugscales'] = {
		label = 'drug scales',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['highgradefemaleseed'] = {
		label = 'female dope seed+',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['highgradefert'] = {
		label = 'high-grade fertilizer',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['highgrademaleseed'] = {
		label = 'male dope seed+',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['lowgradefemaleseed'] = {
		label = 'female dope seed',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['lowgradefert'] = {
		label = 'low-grade fertilizer',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['lowgrademaleseed'] = {
		label = 'male dope seed',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['purifiedwater'] = {
		label = 'purified water',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['trimmedweed'] = {
		label = 'trimmed weed',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['wateringcan'] = {
		label = 'watering can',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['cashroll'] = {
		label = 'cashroll',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},
	
	['laptop'] = {
		label = 'laptop',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['dia_box'] = {
		label = 'Diamond Box',
		weight = 2,
		stack = true,
		close = true,
		description = nil
	},

	['gold_bar'] = {
		label = 'gold bar',
		weight = 2,
		stack = true,
		close = true,
		description = nil
	},

	['id_card'] = {
		label = 'id card',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},
	
    ['weed_leaf'] = {
        label = 'Daun Gele',
        weight = 200,
        stack = true,
        close = false,
        server = {},
        client = {}
    },

    ['weed_dry'] = {
        label = 'Gele Kering',
        weight = 150,
        stack = true,
        close = false,
        server = {},
        client = {}
    },

    ['weed_pooch'] = {
        label = 'Kemasang Kanabis',
        weight = 250,
        stack = true,
        close = false,
        client = {
			status = { stress = -250000, drunk = 250000 },
			anim = { dict = 'anim@safehouse@bong', clip = 'bong_stage3' },
			prop = { model = `hei_heist_sh_bong_01`, bone = 18905, pos = vec3(0.10, -0.25, 0.0), rot = vec3(95.0, 190.0, 180.0) },
			disable = { move = false, car = true, combat = true },
			usetime = 10000,
		},
    },

    ['meth_seed'] = {
        label = 'Bubuk Meth',
        weight = 150,
        stack = true,
        close = false,
		client = {
			event = 'nanem:useItem'
		}
    },

    ['meth_liquid'] = {
        label = 'Meth', ---SEMENTARA ARTHUR GANTI
        weight = 200,
        stack = true,
        close = false,
        server = {},
        client = {}
    },

    ['meth_pooch'] = {
        label = 'Paketan Meth',
        weight = 250,
        stack = true,
        close = false,
        client = {
			status = { stress = -250000, drunk = 250000 },
			anim = { dict = 'anim@safehouse@bong', clip = 'bong_stage3' },
			prop = { model = `hei_heist_sh_bong_01`, bone = 18905, pos = vec3(0.10, -0.25, 0.0), rot = vec3(95.0, 190.0, 180.0) },
			disable = { move = false, car = true, combat = true },
			usetime = 10000,
		},
    },

	['tablet'] = {
		label = 'tablet',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_adder'] = {
		label = 'adder engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_airbus'] = {
		label = 'airbus engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_airtug'] = {
		label = 'airtug engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_akula'] = {
		label = 'akula engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_akuma'] = {
		label = 'akuma engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_alkonost'] = {
		label = 'alkonost engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_alpha'] = {
		label = 'alpha engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_alphaz1'] = {
		label = 'alphaz1 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['bulu'] = {
		label = 'Bulu Ayam',
		weight = 120,
		stack = true,
		close = true,
		description = ''
	},

	['engine_ambulance'] = {
		label = 'ambulance engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_annihilator'] = {
		label = 'annihilator engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_annihilator2'] = {
		label = 'annihilator2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_apc'] = {
		label = 'apc engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_ardent'] = {
		label = 'ardent engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_armytanker'] = {
		label = 'armytanker engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_armytrailer'] = {
		label = 'armytrailer engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_armytrailer2'] = {
		label = 'armytrailer2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_asbo'] = {
		label = 'asbo engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_asea'] = {
		label = 'asea engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_asea2'] = {
		label = 'asea2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_asterope'] = {
		label = 'asterope engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_autarch'] = {
		label = 'autarch engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_avarus'] = {
		label = 'avarus engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_avenger'] = {
		label = 'avenger engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_avenger2'] = {
		label = 'avenger2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_avisa'] = {
		label = 'avisa engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_b16b'] = {
		label = 'b16b engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_bagger'] = {
		label = 'bagger engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_baletrailer'] = {
		label = 'baletrailer engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_baller'] = {
		label = 'baller engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_baller2'] = {
		label = 'baller2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_baller3'] = {
		label = 'baller3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_baller4'] = {
		label = 'baller4 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_baller5'] = {
		label = 'baller5 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_baller6'] = {
		label = 'baller6 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_banshee'] = {
		label = 'banshee engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_banshee2'] = {
		label = 'banshee2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_barracks'] = {
		label = 'barracks engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_barracks2'] = {
		label = 'barracks2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_barracks3'] = {
		label = 'barracks3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_barrage'] = {
		label = 'barrage engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_bati'] = {
		label = 'bati engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_bati2'] = {
		label = 'bati2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_benson'] = {
		label = 'benson engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_besra'] = {
		label = 'besra engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_bestiagts'] = {
		label = 'bestiagts engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_bf400'] = {
		label = 'bf400 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_bfinjection'] = {
		label = 'bfinjection engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_biff'] = {
		label = 'biff engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_bifta'] = {
		label = 'bifta engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_bison'] = {
		label = 'bison engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_bison2'] = {
		label = 'bison2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_bison3'] = {
		label = 'bison3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_bjxl'] = {
		label = 'bjxl engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_blade'] = {
		label = 'blade engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_blazer'] = {
		label = 'blazer engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_blazer2'] = {
		label = 'blazer2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_blazer3'] = {
		label = 'blazer3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_blazer4'] = {
		label = 'blazer4 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_blazer5'] = {
		label = 'blazer5 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_blimp'] = {
		label = 'blimp engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_blimp2'] = {
		label = 'blimp2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_blimp3'] = {
		label = 'blimp3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_blista'] = {
		label = 'blista engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_blista2'] = {
		label = 'blista2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_blista3'] = {
		label = 'blista3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_bmx'] = {
		label = 'bmx engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_boattrailer'] = {
		label = 'boattrailer engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_bobcatxl'] = {
		label = 'bobcatxl engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_bodhi2'] = {
		label = 'bodhi2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_bombushka'] = {
		label = 'bombushka engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_boxville'] = {
		label = 'boxville engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_boxville2'] = {
		label = 'boxville2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_boxville3'] = {
		label = 'boxville3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_boxville4'] = {
		label = 'boxville4 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_boxville5'] = {
		label = 'boxville5 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_brawler'] = {
		label = 'brawler engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_brickade'] = {
		label = 'brickade engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_brioso'] = {
		label = 'brioso engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_brioso2'] = {
		label = 'brioso2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_bruiser'] = {
		label = 'bruiser engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_bruiser2'] = {
		label = 'bruiser2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_bruiser3'] = {
		label = 'bruiser3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_brutus'] = {
		label = 'brutus engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_brutus2'] = {
		label = 'brutus2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_brutus3'] = {
		label = 'brutus3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_btype'] = {
		label = 'btype engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_btype2'] = {
		label = 'btype2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_btype3'] = {
		label = 'btype3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_buccaneer'] = {
		label = 'buccaneer engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_buccaneer2'] = {
		label = 'buccaneer2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_buffalo'] = {
		label = 'buffalo engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_buffalo2'] = {
		label = 'buffalo2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_buffalo3'] = {
		label = 'buffalo3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_bulldozer'] = {
		label = 'bulldozer engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_bullet'] = {
		label = 'bullet engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_burrito'] = {
		label = 'burrito engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_burrito2'] = {
		label = 'burrito2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_burrito3'] = {
		label = 'burrito3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_burrito4'] = {
		label = 'burrito4 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_burrito5'] = {
		label = 'burrito5 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_bus'] = {
		label = 'bus engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_buzzard'] = {
		label = 'buzzard engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_buzzard2'] = {
		label = 'buzzard2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_cablecar'] = {
		label = 'cablecar engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_caddy'] = {
		label = 'caddy engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_caddy2'] = {
		label = 'caddy2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_caddy3'] = {
		label = 'caddy3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_calico'] = {
		label = 'calico engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_camper'] = {
		label = 'camper engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_caracara'] = {
		label = 'caracara engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_caracara2'] = {
		label = 'caracara2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_carbonizzare'] = {
		label = 'carbonizzare engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_carbonrs'] = {
		label = 'carbonrs engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_cargobob'] = {
		label = 'cargobob engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_cargobob2'] = {
		label = 'cargobob2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_cargobob3'] = {
		label = 'cargobob3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_cargobob4'] = {
		label = 'cargobob4 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_cargoplane'] = {
		label = 'cargoplane engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_casco'] = {
		label = 'casco engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_cavalcade'] = {
		label = 'cavalcade engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_cavalcade2'] = {
		label = 'cavalcade2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_cerberus'] = {
		label = 'cerberus engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_cerberus2'] = {
		label = 'cerberus2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_cerberus3'] = {
		label = 'cerberus3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_cheburek'] = {
		label = 'cheburek engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_cheetah'] = {
		label = 'cheetah engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_cheetah2'] = {
		label = 'cheetah2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_chernobog'] = {
		label = 'chernobog engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_chimera'] = {
		label = 'chimera engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_chino'] = {
		label = 'chino engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_chino2'] = {
		label = 'chino2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_cliffhanger'] = {
		label = 'cliffhanger engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_clique'] = {
		label = 'clique engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_club'] = {
		label = 'club engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_coach'] = {
		label = 'coach engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_cog55'] = {
		label = 'cog55 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_cog552'] = {
		label = 'cog552 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_cogcabrio'] = {
		label = 'cogcabrio engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_cognoscenti'] = {
		label = 'cognoscenti engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_cognoscenti2'] = {
		label = 'cognoscenti2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_comet2'] = {
		label = 'comet2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_comet3'] = {
		label = 'comet3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_comet4'] = {
		label = 'comet4 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_comet5'] = {
		label = 'comet5 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_comet6'] = {
		label = 'comet6 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_contender'] = {
		label = 'contender engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_coquette'] = {
		label = 'coquette engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_coquette2'] = {
		label = 'coquette2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_coquette3'] = {
		label = 'coquette3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_coquette4'] = {
		label = 'coquette4 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_cruiser'] = {
		label = 'cruiser engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_crusader'] = {
		label = 'crusader engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_cuban800'] = {
		label = 'cuban800 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_cutter'] = {
		label = 'cutter engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_cyclone'] = {
		label = 'cyclone engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_cypher'] = {
		label = 'cypher engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_daemon'] = {
		label = 'daemon engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_daemon2'] = {
		label = 'daemon2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_deathbike'] = {
		label = 'deathbike engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_deathbike2'] = {
		label = 'deathbike2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_deathbike3'] = {
		label = 'deathbike3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_defiler'] = {
		label = 'defiler engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_deluxo'] = {
		label = 'deluxo engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_deveste'] = {
		label = 'deveste engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_deviant'] = {
		label = 'deviant engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_diablous'] = {
		label = 'diablous engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_diablous2'] = {
		label = 'diablous2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_dilettante'] = {
		label = 'dilettante engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_dilettante2'] = {
		label = 'dilettante2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_dinghy'] = {
		label = 'dinghy engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_dinghy2'] = {
		label = 'dinghy2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_dinghy3'] = {
		label = 'dinghy3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_dinghy4'] = {
		label = 'dinghy4 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_dinghy5'] = {
		label = 'dinghy5 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_dloader'] = {
		label = 'dloader engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_docktrailer'] = {
		label = 'docktrailer engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_docktug'] = {
		label = 'docktug engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_dodo'] = {
		label = 'dodo engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_dominator'] = {
		label = 'dominator engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_dominator2'] = {
		label = 'dominator2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_dominator3'] = {
		label = 'dominator3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_dominator4'] = {
		label = 'dominator4 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_dominator5'] = {
		label = 'dominator5 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_dominator6'] = {
		label = 'dominator6 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_dominator7'] = {
		label = 'dominator7 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_dominator8'] = {
		label = 'dominator8 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_double'] = {
		label = 'double engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_drafter'] = {
		label = 'drafter engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_dubsta'] = {
		label = 'dubsta engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_dubsta2'] = {
		label = 'dubsta2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_dubsta3'] = {
		label = 'dubsta3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_dukes'] = {
		label = 'dukes engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_dukes2'] = {
		label = 'dukes2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_dukes3'] = {
		label = 'dukes3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_dump'] = {
		label = 'dump engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_dune'] = {
		label = 'dune engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_dune2'] = {
		label = 'dune2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_dune3'] = {
		label = 'dune3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_dune4'] = {
		label = 'dune4 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_dune5'] = {
		label = 'dune5 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_duster'] = {
		label = 'duster engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_dynasty'] = {
		label = 'dynasty engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_elegy'] = {
		label = 'elegy engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_elegy2'] = {
		label = 'elegy2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_ellie'] = {
		label = 'ellie engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_emerus'] = {
		label = 'emerus engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_emperor'] = {
		label = 'emperor engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_emperor2'] = {
		label = 'emperor2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_emperor3'] = {
		label = 'emperor3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_enduro'] = {
		label = 'enduro engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_entity2'] = {
		label = 'entity2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_entityxf'] = {
		label = 'entityxf engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_esskey'] = {
		label = 'esskey engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_euros'] = {
		label = 'euros engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_everon'] = {
		label = 'everon engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_exemplar'] = {
		label = 'exemplar engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_f620'] = {
		label = 'f620 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_faction'] = {
		label = 'faction engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_faction2'] = {
		label = 'faction2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_faction3'] = {
		label = 'faction3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_fagaloa'] = {
		label = 'fagaloa engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_faggio'] = {
		label = 'faggio engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_faggio2'] = {
		label = 'faggio2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_faggio3'] = {
		label = 'faggio3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_fbi'] = {
		label = 'fbi engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_fbi2'] = {
		label = 'fbi2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_fcr'] = {
		label = 'fcr engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_fcr2'] = {
		label = 'fcr2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_felon'] = {
		label = 'felon engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_felon2'] = {
		label = 'felon2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_feltzer2'] = {
		label = 'feltzer2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_feltzer3'] = {
		label = 'feltzer3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_firetruk'] = {
		label = 'firetruk engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_fixter'] = {
		label = 'fixter engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_flashgt'] = {
		label = 'flashgt engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_flatbed'] = {
		label = 'flatbed engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_fmj'] = {
		label = 'fmj engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_forklift'] = {
		label = 'forklift engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_formula'] = {
		label = 'formula engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_formula2'] = {
		label = 'formula2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_fq2'] = {
		label = 'fq2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_freecrawler'] = {
		label = 'freecrawler engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_freight'] = {
		label = 'freight engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_freightcar'] = {
		label = 'freightcar engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_freightcar2'] = {
		label = 'freightcar2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_freightcont1'] = {
		label = 'freightcont1 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_freightcont2'] = {
		label = 'freightcont2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_freightgrain'] = {
		label = 'freightgrain engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_freighttrailer'] = {
		label = 'freighttrailer engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_frogger'] = {
		label = 'frogger engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_frogger2'] = {
		label = 'frogger2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_fugitive'] = {
		label = 'fugitive engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_furia'] = {
		label = 'furia engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_furoregt'] = {
		label = 'furoregt engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_fusilade'] = {
		label = 'fusilade engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_futo'] = {
		label = 'futo engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_futo2'] = {
		label = 'futo2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_gargoyle'] = {
		label = 'gargoyle engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_gauntlet'] = {
		label = 'gauntlet engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_gauntlet2'] = {
		label = 'gauntlet2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_gauntlet3'] = {
		label = 'gauntlet3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_gauntlet4'] = {
		label = 'gauntlet4 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_gauntlet5'] = {
		label = 'gauntlet5 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_gb200'] = {
		label = 'gb200 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_gburrito'] = {
		label = 'gburrito engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_gburrito2'] = {
		label = 'gburrito2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_glendale'] = {
		label = 'glendale engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_glendale2'] = {
		label = 'glendale2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_gp1'] = {
		label = 'gp1 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_graintrailer'] = {
		label = 'graintrailer engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_granger'] = {
		label = 'granger engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_gresley'] = {
		label = 'gresley engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_growler'] = {
		label = 'growler engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_gt500'] = {
		label = 'gt500 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_guardian'] = {
		label = 'guardian engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_habanero'] = {
		label = 'habanero engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_hakuchou'] = {
		label = 'hakuchou engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_hakuchou2'] = {
		label = 'hakuchou2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_halftrack'] = {
		label = 'halftrack engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_handler'] = {
		label = 'handler engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_hauler'] = {
		label = 'hauler engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_hauler2'] = {
		label = 'hauler2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_havok'] = {
		label = 'havok engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_hellion'] = {
		label = 'hellion engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_hermes'] = {
		label = 'hermes engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_hexer'] = {
		label = 'hexer engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_hotknife'] = {
		label = 'hotknife engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_hotring'] = {
		label = 'hotring engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_howard'] = {
		label = 'howard engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_hunter'] = {
		label = 'hunter engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_huntley'] = {
		label = 'huntley engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_hustler'] = {
		label = 'hustler engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_hydra'] = {
		label = 'hydra engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_imorgon'] = {
		label = 'imorgon engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_impaler'] = {
		label = 'impaler engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_impaler2'] = {
		label = 'impaler2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_impaler3'] = {
		label = 'impaler3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_impaler4'] = {
		label = 'impaler4 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_imperator'] = {
		label = 'imperator engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_imperator2'] = {
		label = 'imperator2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_imperator3'] = {
		label = 'imperator3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_infernus'] = {
		label = 'infernus engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_infernus2'] = {
		label = 'infernus2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_ingot'] = {
		label = 'ingot engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_innovation'] = {
		label = 'innovation engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_insurgent'] = {
		label = 'insurgent engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_insurgent2'] = {
		label = 'insurgent2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_insurgent3'] = {
		label = 'insurgent3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_intruder'] = {
		label = 'intruder engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_issi2'] = {
		label = 'issi2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_issi3'] = {
		label = 'issi3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_issi4'] = {
		label = 'issi4 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_issi5'] = {
		label = 'issi5 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_issi6'] = {
		label = 'issi6 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_issi7'] = {
		label = 'issi7 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_italigtb'] = {
		label = 'italigtb engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_italigtb2'] = {
		label = 'italigtb2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_italigto'] = {
		label = 'italigto engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_italirsx'] = {
		label = 'italirsx engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_jackal'] = {
		label = 'jackal engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_jb700'] = {
		label = 'jb700 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_jb7002'] = {
		label = 'jb7002 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_jester'] = {
		label = 'jester engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_jester2'] = {
		label = 'jester2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_jester3'] = {
		label = 'jester3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_jester4'] = {
		label = 'jester4 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_jet'] = {
		label = 'jet engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_jetmax'] = {
		label = 'jetmax engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_journey'] = {
		label = 'journey engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_jugular'] = {
		label = 'jugular engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_kalahari'] = {
		label = 'kalahari engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_kamacho'] = {
		label = 'kamacho engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_kanjo'] = {
		label = 'kanjo engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_khamelion'] = {
		label = 'khamelion engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_khanjali'] = {
		label = 'khanjali engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_komoda'] = {
		label = 'komoda engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_kosatka'] = {
		label = 'kosatka engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_krieger'] = {
		label = 'krieger engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_kuruma'] = {
		label = 'kuruma engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_kuruma2'] = {
		label = 'kuruma2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_landstalker'] = {
		label = 'landstalker engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_landstalker2'] = {
		label = 'landstalker2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_lazer'] = {
		label = 'lazer engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_le7b'] = {
		label = 'le7b engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_lectro'] = {
		label = 'lectro engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_lguard'] = {
		label = 'lguard engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_limo2'] = {
		label = 'limo2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_locust'] = {
		label = 'locust engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_longfin'] = {
		label = 'longfin engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_lurcher'] = {
		label = 'lurcher engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_luxor'] = {
		label = 'luxor engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_luxor2'] = {
		label = 'luxor2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_lynx'] = {
		label = 'lynx engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_mamba'] = {
		label = 'mamba engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_mammatus'] = {
		label = 'mammatus engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_manana'] = {
		label = 'manana engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_manana2'] = {
		label = 'manana2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_manchez'] = {
		label = 'manchez engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_manchez2'] = {
		label = 'manchez2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_marquis'] = {
		label = 'marquis engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_marshall'] = {
		label = 'marshall engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_massacro'] = {
		label = 'massacro engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_massacro2'] = {
		label = 'massacro2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_maverick'] = {
		label = 'maverick engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_menacer'] = {
		label = 'menacer engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_mesa'] = {
		label = 'mesa engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_mesa2'] = {
		label = 'mesa2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_mesa3'] = {
		label = 'mesa3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_metrotrain'] = {
		label = 'metrotrain engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_michelli'] = {
		label = 'michelli engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_microlight'] = {
		label = 'microlight engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_miljet'] = {
		label = 'miljet engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_minitank'] = {
		label = 'minitank engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_minivan'] = {
		label = 'minivan engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_minivan2'] = {
		label = 'minivan2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_mixer'] = {
		label = 'mixer engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_mixer2'] = {
		label = 'mixer2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_mogul'] = {
		label = 'mogul engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_molotok'] = {
		label = 'molotok engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_monroe'] = {
		label = 'monroe engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_monster'] = {
		label = 'monster engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_monster3'] = {
		label = 'monster3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_monster4'] = {
		label = 'monster4 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_monster5'] = {
		label = 'monster5 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_moonbeam'] = {
		label = 'moonbeam engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_moonbeam2'] = {
		label = 'moonbeam2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_mower'] = {
		label = 'mower engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_mule'] = {
		label = 'mule engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_mule2'] = {
		label = 'mule2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_mule3'] = {
		label = 'mule3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_mule4'] = {
		label = 'mule4 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_nebula'] = {
		label = 'nebula engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_nemesis'] = {
		label = 'nemesis engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_neo'] = {
		label = 'neo engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_neon'] = {
		label = 'neon engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_nero'] = {
		label = 'nero engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_nero2'] = {
		label = 'nero2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_nexus'] = {
		label = 'nexus engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['stancerkit'] = {
		label = 'Stancer Kit',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_nightblade'] = {
		label = 'nightblade engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['prop1'] = {
		label = 'Prop 1',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_nightshade'] = {
		label = 'nightshade engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_nightshark'] = {
		label = 'nightshark engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_nimbus'] = {
		label = 'nimbus engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_ninef'] = {
		label = 'ninef engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_ninef2'] = {
		label = 'ninef2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_nokota'] = {
		label = 'nokota engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_novak'] = {
		label = 'novak engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_omnis'] = {
		label = 'omnis engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_openwheel1'] = {
		label = 'openwheel1 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_openwheel2'] = {
		label = 'openwheel2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_oppressor'] = {
		label = 'oppressor engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_oppressor2'] = {
		label = 'oppressor2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_oracle'] = {
		label = 'oracle engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_oracle2'] = {
		label = 'oracle2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_osiris'] = {
		label = 'osiris engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_outlaw'] = {
		label = 'outlaw engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_packer'] = {
		label = 'packer engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_panto'] = {
		label = 'panto engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_paradise'] = {
		label = 'paradise engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_paragon'] = {
		label = 'paragon engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_paragon2'] = {
		label = 'paragon2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_pariah'] = {
		label = 'pariah engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_patriot'] = {
		label = 'patriot engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_patriot2'] = {
		label = 'patriot2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_patrolboat'] = {
		label = 'patrolboat engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_pbus'] = {
		label = 'pbus engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_pbus2'] = {
		label = 'pbus2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_pcj'] = {
		label = 'pcj engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_penetrator'] = {
		label = 'penetrator engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_penumbra'] = {
		label = 'penumbra engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_penumbra2'] = {
		label = 'penumbra2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_peyote'] = {
		label = 'peyote engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_peyote2'] = {
		label = 'peyote2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_peyote3'] = {
		label = 'peyote3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_pfister811'] = {
		label = 'pfister811 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_phantom'] = {
		label = 'phantom engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_phantom2'] = {
		label = 'phantom2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_phantom3'] = {
		label = 'phantom3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_phoenix'] = {
		label = 'phoenix engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_picador'] = {
		label = 'picador engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_pigalle'] = {
		label = 'pigalle engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_police'] = {
		label = 'police engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_police2'] = {
		label = 'police2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_police3'] = {
		label = 'police3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_police4'] = {
		label = 'police4 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_policeb'] = {
		label = 'policeb engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_policeold1'] = {
		label = 'policeold1 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_policeold2'] = {
		label = 'policeold2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_policet'] = {
		label = 'policet engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_polmav'] = {
		label = 'polmav engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_pony'] = {
		label = 'pony engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_pony2'] = {
		label = 'pony2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_pounder'] = {
		label = 'pounder engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['huntingbait'] = {
		label = 'Hunting Bait',
		weight = 1,
		stack = true,
		close = true,
		description = 'Hunting Bait'
	}, 

	['engine_pounder2'] = {
		label = 'pounder2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_prairie'] = {
		label = 'prairie engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_pranger'] = {
		label = 'pranger engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_predator'] = {
		label = 'predator engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_premier'] = {
		label = 'premier engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_previon'] = {
		label = 'previon engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_primo'] = {
		label = 'primo engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_primo2'] = {
		label = 'primo2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_proptrailer'] = {
		label = 'proptrailer engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_prototipo'] = {
		label = 'prototipo engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_pyro'] = {
		label = 'pyro engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_radi'] = {
		label = 'radi engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_raiden'] = {
		label = 'raiden engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_raketrailer'] = {
		label = 'raketrailer engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_rallytruck'] = {
		label = 'rallytruck engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_rancherxl'] = {
		label = 'rancherxl engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_rancherxl2'] = {
		label = 'rancherxl2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_rapidgt'] = {
		label = 'rapidgt engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_rapidgt2'] = {
		label = 'rapidgt2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_rapidgt3'] = {
		label = 'rapidgt3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_raptor'] = {
		label = 'raptor engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_ratbike'] = {
		label = 'ratbike engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_ratloader'] = {
		label = 'ratloader engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_ratloader2'] = {
		label = 'ratloader2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_rb26dett'] = {
		label = 'rb26dett engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_rcbandito'] = {
		label = 'rcbandito engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_reaper'] = {
		label = 'reaper engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_rebel'] = {
		label = 'rebel engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_rebel2'] = {
		label = 'rebel2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_rebla'] = {
		label = 'rebla engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_regina'] = {
		label = 'regina engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_remus'] = {
		label = 'remus engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_rentalbus'] = {
		label = 'rentalbus engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_retinue'] = {
		label = 'retinue engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_retinue2'] = {
		label = 'retinue2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_revolter'] = {
		label = 'revolter engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_rhapsody'] = {
		label = 'rhapsody engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_rhino'] = {
		label = 'rhino engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_riata'] = {
		label = 'riata engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_riot'] = {
		label = 'riot engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_riot2'] = {
		label = 'riot2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_ripley'] = {
		label = 'ripley engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_rocoto'] = {
		label = 'rocoto engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_rogue'] = {
		label = 'rogue engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_romero'] = {
		label = 'romero engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_rrocket'] = {
		label = 'rrocket engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_rt3000'] = {
		label = 'rt3000 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_rubble'] = {
		label = 'rubble engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_ruffian'] = {
		label = 'ruffian engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_ruiner'] = {
		label = 'ruiner engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_ruiner2'] = {
		label = 'ruiner2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_ruiner3'] = {
		label = 'ruiner3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_rumpo'] = {
		label = 'rumpo engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_rumpo2'] = {
		label = 'rumpo2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_rumpo3'] = {
		label = 'rumpo3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_ruston'] = {
		label = 'ruston engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_rx713b'] = {
		label = 'rx713b engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_s80'] = {
		label = 's80 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_sabregt'] = {
		label = 'sabregt engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_sabregt2'] = {
		label = 'sabregt2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_sadler'] = {
		label = 'sadler engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_sadler2'] = {
		label = 'sadler2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_sanchez'] = {
		label = 'sanchez engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_sanchez2'] = {
		label = 'sanchez2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_sanctus'] = {
		label = 'sanctus engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_sandking'] = {
		label = 'sandking engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_sandking2'] = {
		label = 'sandking2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_savage'] = {
		label = 'savage engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_savestra'] = {
		label = 'savestra engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_sc1'] = {
		label = 'sc1 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_scarab'] = {
		label = 'scarab engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_scarab2'] = {
		label = 'scarab2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_scarab3'] = {
		label = 'scarab3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_schafter2'] = {
		label = 'schafter2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_schafter3'] = {
		label = 'schafter3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_schafter4'] = {
		label = 'schafter4 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_schafter5'] = {
		label = 'schafter5 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_schafter6'] = {
		label = 'schafter6 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_schlagen'] = {
		label = 'schlagen engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_schwarzer'] = {
		label = 'schwarzer engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_scorcher'] = {
		label = 'scorcher engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_scramjet'] = {
		label = 'scramjet engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_scrap'] = {
		label = 'scrap engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_seabreeze'] = {
		label = 'seabreeze engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_seashark'] = {
		label = 'seashark engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_seashark2'] = {
		label = 'seashark2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_seashark3'] = {
		label = 'seashark3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_seasparrow'] = {
		label = 'seasparrow engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_seasparrow2'] = {
		label = 'seasparrow2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_seasparrow3'] = {
		label = 'seasparrow3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_seminole'] = {
		label = 'seminole engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_seminole2'] = {
		label = 'seminole2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_sentinel'] = {
		label = 'sentinel engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_sentinel2'] = {
		label = 'sentinel2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_sentinel3'] = {
		label = 'sentinel3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_serrano'] = {
		label = 'serrano engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_seven70'] = {
		label = 'seven70 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_shamal'] = {
		label = 'shamal engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_sheava'] = {
		label = 'sheava engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_sheriff'] = {
		label = 'sheriff engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_sheriff2'] = {
		label = 'sheriff2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_shotaro'] = {
		label = 'shotaro engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_skylift'] = {
		label = 'skylift engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_slamtruck'] = {
		label = 'slamtruck engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_slamvan'] = {
		label = 'slamvan engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_slamvan2'] = {
		label = 'slamvan2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_slamvan3'] = {
		label = 'slamvan3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_slamvan4'] = {
		label = 'slamvan4 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_slamvan5'] = {
		label = 'slamvan5 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_slamvan6'] = {
		label = 'slamvan6 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_sovereign'] = {
		label = 'sovereign engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_specter'] = {
		label = 'specter engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_specter2'] = {
		label = 'specter2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_speeder'] = {
		label = 'speeder engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_speeder2'] = {
		label = 'speeder2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_speedo'] = {
		label = 'speedo engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_speedo2'] = {
		label = 'speedo2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_speedo4'] = {
		label = 'speedo4 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_squaddie'] = {
		label = 'squaddie engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_squalo'] = {
		label = 'squalo engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_stafford'] = {
		label = 'stafford engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_stalion'] = {
		label = 'stalion engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_stalion2'] = {
		label = 'stalion2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_stanier'] = {
		label = 'stanier engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_starling'] = {
		label = 'starling engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_stinger'] = {
		label = 'stinger engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_stingergt'] = {
		label = 'stingergt engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_stockade'] = {
		label = 'stockade engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_stockade3'] = {
		label = 'stockade3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_stratum'] = {
		label = 'stratum engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_streiter'] = {
		label = 'streiter engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_stretch'] = {
		label = 'stretch engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_strikeforce'] = {
		label = 'strikeforce engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_stromberg'] = {
		label = 'stromberg engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_stryder'] = {
		label = 'stryder engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_stunt'] = {
		label = 'stunt engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_submersible'] = {
		label = 'submersible engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_submersible2'] = {
		label = 'submersible2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_sugoi'] = {
		label = 'sugoi engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_sultan'] = {
		label = 'sultan engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_sultan2'] = {
		label = 'sultan2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_sultan3'] = {
		label = 'sultan3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_sultanrs'] = {
		label = 'sultanrs engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_suntrap'] = {
		label = 'suntrap engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_superd'] = {
		label = 'superd engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_supervolito'] = {
		label = 'supervolito engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_supervolito2'] = {
		label = 'supervolito2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_supra2jzgtett'] = {
		label = 'supra2jzgtett engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_surano'] = {
		label = 'surano engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_surfer'] = {
		label = 'surfer engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_surfer2'] = {
		label = 'surfer2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_surge'] = {
		label = 'surge engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_swift'] = {
		label = 'swift engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_swift2'] = {
		label = 'swift2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_swinger'] = {
		label = 'swinger engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_t20'] = {
		label = 't20 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_taco'] = {
		label = 'taco engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tailgater'] = {
		label = 'tailgater engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tailgater2'] = {
		label = 'tailgater2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_taipan'] = {
		label = 'taipan engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tampa'] = {
		label = 'tampa engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tampa2'] = {
		label = 'tampa2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tampa3'] = {
		label = 'tampa3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tanker'] = {
		label = 'tanker engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tanker2'] = {
		label = 'tanker2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tankercar'] = {
		label = 'tankercar engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_taxi'] = {
		label = 'taxi engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_technical'] = {
		label = 'technical engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_technical2'] = {
		label = 'technical2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_technical3'] = {
		label = 'technical3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tempesta'] = {
		label = 'tempesta engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_terbyte'] = {
		label = 'terbyte engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tezeract'] = {
		label = 'tezeract engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_thrax'] = {
		label = 'thrax engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_thrust'] = {
		label = 'thrust engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_thruster'] = {
		label = 'thruster engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tigon'] = {
		label = 'tigon engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tiptruck'] = {
		label = 'tiptruck engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tiptruck2'] = {
		label = 'tiptruck2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_titan'] = {
		label = 'titan engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_toreador'] = {
		label = 'toreador engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_torero'] = {
		label = 'torero engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tornado'] = {
		label = 'tornado engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tornado2'] = {
		label = 'tornado2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tornado3'] = {
		label = 'tornado3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tornado4'] = {
		label = 'tornado4 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tornado5'] = {
		label = 'tornado5 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tornado6'] = {
		label = 'tornado6 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_toro'] = {
		label = 'toro engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_toro2'] = {
		label = 'toro2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_toros'] = {
		label = 'toros engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tourbus'] = {
		label = 'tourbus engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_towtruck'] = {
		label = 'towtruck engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_towtruck2'] = {
		label = 'towtruck2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tr2'] = {
		label = 'tr2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tr3'] = {
		label = 'tr3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tr4'] = {
		label = 'tr4 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tractor'] = {
		label = 'tractor engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tractor2'] = {
		label = 'tractor2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tractor3'] = {
		label = 'tractor3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_trailerlarge'] = {
		label = 'trailerlarge engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_trailerlogs'] = {
		label = 'trailerlogs engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_trailers'] = {
		label = 'trailers engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_trailers2'] = {
		label = 'trailers2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_trailers3'] = {
		label = 'trailers3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_trailers4'] = {
		label = 'trailers4 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_trailersmall'] = {
		label = 'trailersmall engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_trailersmall2'] = {
		label = 'trailersmall2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_trash'] = {
		label = 'trash engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_trash2'] = {
		label = 'trash2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_trflat'] = {
		label = 'trflat engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tribike'] = {
		label = 'tribike engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tribike2'] = {
		label = 'tribike2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tribike3'] = {
		label = 'tribike3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_trophytruck'] = {
		label = 'trophytruck engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_trophytruck2'] = {
		label = 'trophytruck2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tropic'] = {
		label = 'tropic engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tropic2'] = {
		label = 'tropic2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tropos'] = {
		label = 'tropos engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tug'] = {
		label = 'tug engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tula'] = {
		label = 'tula engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tulip'] = {
		label = 'tulip engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_turismo2'] = {
		label = 'turismo2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_turismor'] = {
		label = 'turismor engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tvtrailer'] = {
		label = 'tvtrailer engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tyrant'] = {
		label = 'tyrant engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_tyrus'] = {
		label = 'tyrus engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_utillitruck'] = {
		label = 'utillitruck engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_utillitruck2'] = {
		label = 'utillitruck2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_utillitruck3'] = {
		label = 'utillitruck3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_vacca'] = {
		label = 'vacca engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_vader'] = {
		label = 'vader engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_vagner'] = {
		label = 'vagner engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_vagrant'] = {
		label = 'vagrant engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_valkyrie'] = {
		label = 'valkyrie engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_valkyrie2'] = {
		label = 'valkyrie2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_vamos'] = {
		label = 'vamos engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_vectre'] = {
		label = 'vectre engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_velum'] = {
		label = 'velum engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_velum2'] = {
		label = 'velum2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_verlierer2'] = {
		label = 'verlierer2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_verus'] = {
		label = 'verus engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_vestra'] = {
		label = 'vestra engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_vetir'] = {
		label = 'vetir engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_veto'] = {
		label = 'veto engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_veto2'] = {
		label = 'veto2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_vigero'] = {
		label = 'vigero engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_vigilante'] = {
		label = 'vigilante engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_vindicator'] = {
		label = 'vindicator engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_virgo'] = {
		label = 'virgo engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_virgo2'] = {
		label = 'virgo2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_virgo3'] = {
		label = 'virgo3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_viseris'] = {
		label = 'viseris engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_visione'] = {
		label = 'visione engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_volatol'] = {
		label = 'volatol engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_volatus'] = {
		label = 'volatus engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_voltic'] = {
		label = 'voltic engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_voltic2'] = {
		label = 'voltic2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_voodoo'] = {
		label = 'voodoo engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_voodoo2'] = {
		label = 'voodoo2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_vortex'] = {
		label = 'vortex engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_vstr'] = {
		label = 'vstr engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_warrener'] = {
		label = 'warrener engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_washington'] = {
		label = 'washington engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_wastelander'] = {
		label = 'wastelander engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_weevil'] = {
		label = 'weevil engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_windsor'] = {
		label = 'windsor engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_windsor2'] = {
		label = 'windsor2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_winky'] = {
		label = 'winky engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_wolfsbane'] = {
		label = 'wolfsbane engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_xa21'] = {
		label = 'xa21 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_xls'] = {
		label = 'xls engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_xls2'] = {
		label = 'xls2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_yosemite'] = {
		label = 'yosemite engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_yosemite2'] = {
		label = 'yosemite2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_yosemite3'] = {
		label = 'yosemite3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_youga'] = {
		label = 'youga engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_youga2'] = {
		label = 'youga2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_youga3'] = {
		label = 'youga3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_z190'] = {
		label = 'z190 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_zentorno'] = {
		label = 'zentorno engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_zhaba'] = {
		label = 'zhaba engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_zion'] = {
		label = 'zion engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_zion2'] = {
		label = 'zion2 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_zion3'] = {
		label = 'zion3 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_zombiea'] = {
		label = 'zombiea engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_zombieb'] = {
		label = 'zombieb engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_zorrusso'] = {
		label = 'zorrusso engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_zr350'] = {
		label = 'zr350 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_zr380'] = {
		label = 'zr380 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_zr3802'] = {
		label = 'zr3802 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_zr3803'] = {
		label = 'zr3803 engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['engine_ztype'] = {
		label = 'Ztype Engine',
		weight = 1,
		stack = true,
		close = true,
		description = nil
	},

	['black_phone'] = {
		label = 'Black Phone',
		weight = 10,
		stack = true,
		close = true,
		client = {
			export = 'drugsell.ox-drugs:usePhone'
		},
		description = nil
	},

	['blue_phone'] = {
		label = 'Blue Phone',
		weight = 10,
		stack = true,
		close = true,
		description = nil
	},

	['tenda'] = {
		label = 'Tenda',
		weight = 10,
		stack = true,
		close = true,
		description = nil
	},

	['gold_phone'] = {
		label = 'Gold Phone',
		weight = 10,
		stack = true,
		close = true,
		description = nil
	},

	["classic_phone"] = {
		label = 'Classic Phone',
		weight = 10,
		stack = true,
		close = true,
		description = nil
	},

	['electric_saw'] = {
		label = 'electricsaw',
		weight = 1000,
		stack = false,
		close = false,
	},
	["wood_log"] = {
		label = "woodlog",
		weight = 500,
		stack = true,
		close = true,
	},
	["woodplank"] = {
		label = "woodplank",
		weight = 500,
		stack = true,
		close = true,
	}, 

	['phone'] = {
		label = 'Phone',
		weight = 10,
		stack = true,
		close = true,
		description = nil
	},

	['radio'] = {
		label = 'Radio',
		weight = 100,
		stack = true,
		close = true,
		client = {
			-- export = 'ac_radio.openRadio',
			remove = function(total)
				-- Disconnets a player from the radio when all his radio items are removed.
				if total < 1 and GetConvar('radio_noRadioDisconnect', 'true') == 'true' then
					exports["nab_radio"]:leaveradio()
				end
			end
		}
	},

	["riot"] = {      				
		label = "Shiled Police 1",	 				
		weight = 2000, 	    
		stack = true,
		close = true,
		description = nil
	},
	  
	["riot2"] = {	  	
		label = "Shiled Police 2", 			
		weight = 100, 		
		stack = true,
		close = true,
		description = nil
	},

	['cardholder'] = {
		label = 'Card Holder',
		weight = 10,
		stack = true,
		close = true,
		description = nil
	},

	-- Licence --

	['identification'] = {
		label = 'KTP',
		weight = 0,
		stack = false,
		close = true,
		consume = 0,
		client = {
			export = 'srp_identification.identification'
		}
	},
	['drivers_license'] = {
		label = 'SIM',
		weight = 0,
		stack = false,
		close = true,
		consume = 0,
		client = {
			export = 'srp_identification.identification'
		}
	},

	['firearms_license'] = {
		label = 'Lisensi Senjata',
		weight = 0,
		stack = false,
		close = true,
		consume = 0,
		client = {
			export = 'srp_identification.identification'
		}
	},

	['sima'] = {
		label = 'SIM A',
		weight = 0,
		stack = false,
		close = true,
		consume = 0,
		client = {
			export = 'srp_identification.identification'
		}
	},

	['simb'] = {
		label = 'SIM B',
		weight = 0,
		stack = false,
		close = true,
		consume = 0,
		client = {
			export = 'srp_identification.identification'
		}
	},

	['simc'] = {
		label = 'SIM C',
		weight = 0,
		stack = false,
		close = true,
		consume = 0,
		client = {
			export = 'srp_identification.identification'
		}
	},

	['bpjs'] = {
		label = 'Kartu BPJS',
		weight = 0,
		stack = false,
		close = true,
		consume = 0,
		client = {
			export = 'srp_identification.identification'
		}
	},

	['kartupengenalems'] = {
		label = 'KTA EMS',
		weight = 0,
		stack = false,
		close = true,
		consume = 0,
		client = {
			export = 'srp_identification.identification'
		}
	},

	['kartupengenalmekanik'] = {
		label = 'KTA Mekanik',
		weight = 0,
		stack = false,
		close = true,
		consume = 0,
		client = {
			export = 'srp_identification.identification'
		}
	},

	['kartupengenalpedagang'] = {
		label = 'KTA Pedagang',
		weight = 0,
		stack = false,
		close = true,
		consume = 0,
		client = {
			export = 'srp_identification.identification'
		}
	},

	['kartupengenalpemerintah'] = {
		label = 'KTA Pemerintah',
		weight = 0,
		stack = false,
		close = true,
		consume = 0,
		client = {
			export = 'srp_identification.identification'
		}
	},

	['kartupengenalpolisi'] = {
		label = 'KTA Polisi',
		weight = 0,
		stack = false,
		close = true,
		consume = 0,
		client = {
			export = 'srp_identification.identification'
		}
	},

	['kartukesehatan'] = {
		label = 'Kartu Kesehatan',
		weight = 0,
		stack = false,
		close = true,
		consume = 0,
		client = {
			export = 'srp_identification.identification'
		}
	},

	['kartupasien'] = {
		label = 'Kartu Pasien',
		weight = 0,
		stack = false,
		close = true,
		consume = 0,
		client = {
			export = 'srp_identification.identification'
		}
	},

	['skwb'] = {
		label = 'SKWB',
		weight = 0,
		stack = false,
		close = true,
		consume = 0,
		client = {
			export = 'srp_identification.identification'
		}
	},

	-- == END OF LICENCE == --

	['greenlight_phone'] = {
		label = 'Green Light Phone',
		weight = 10,
		stack = true,
		close = true,
		description = nil
	},

	['green_phone'] = {
		label = 'Green Phone',
		weight = 10,
		stack = true,
		close = true,
		description = nil
	},

	['phone_hack'] = {
		label = 'Phone Hack',
		weight = 10,
		stack = true,
		close = true,
		description = nil
	},

	['phone_module'] = {
		label = 'Phone Module',
		weight = 10,
		stack = true,
		close = true,
		description = nil
	},

	['pink_phone'] = {
		label = 'Pink Phone',
		weight = 10,
		stack = true,
		close = true,
		description = nil
	},

	['powerbank'] = {
		label = 'Power Bank',
		weight = 10,
		stack = true,
		close = true,
		description = nil
	},

	['red_phone'] = {
		label = 'Red Phone',
		weight = 10,
		stack = true,
		close = true,
		description = nil
	},

	['wet_radio'] = {
		label = 'Wet Radio',
		weight = 10,
		stack = true,
		close = true,
		description = nil
	},

	['wet_black_phone'] = {
		label = 'Wet Black Phone',
		weight = 10,
		stack = true,
		close = true,
		description = nil
	},

	['wet_phone'] = {
		label = 'Wet Phone',
		weight = 10,
		stack = true,
		close = true,
		description = nil
	},

	['wet_blue_phone'] = {
		label = 'Wet Blue Phone',
		weight = 10,
		stack = true,
		close = true,
		description = nil
	},

	['wet_classic_phone'] = {
		label = 'Wet Classic Phone',
		weight = 10,
		stack = true,
		close = true,
		description = nil
	},

	['wet_gold_phone'] = {
		label = 'Wet Gold Phone',
		weight = 10,
		stack = true,
		close = true,
		description = nil
	},

	['wet_greenlight_phone'] = {
		label = 'Wet Green Light Phone',
		weight = 10,
		stack = true,
		close = true,
		description = nil
	},

	['wet_green_phone'] = {
		label = 'Wet Green Phone',
		weight = 10,
		stack = true,
		close = true,
		description = nil
	},

	['wet_pink_phone'] = {
		label = 'Wet Pink Phone',
		weight = 10,
		stack = true,
		close = true,
		description = nil
	},

	['wet_red_phone'] = {
		label = 'Wet Red Phone',
		weight = 10,
		stack = true,
		close = true,
		description = nil
	},

	['wet_white_phone'] = {
		label = 'Wet White Phone',
		weight = 10,
		stack = true,
		close = true,
		description = nil
	},

	['white_phone'] = {
		label = 'White Phone',
		weight = 10,
		stack = true,
		close = true,
		description = nil
	},

	['tunerlaptop'] = {
		label = 'Turn Laptop',
		weight = 10,
		stack = true,
		close = true,
		description = nil
	},

	['nitro'] = {
		label = 'Nitro',
		weight = 10,
		stack = true,
		close = true,
		description = nil
	},

	['nitro_bottle'] = {
		label = 'Nitro Botol Level 1',
		weight = 10,
		stack = true,
		close = true,
		description = nil
	},

	['nitrobottle2'] = {
		label = 'Nitro Botol Level 2',
		weight = 10,
		stack = true,
		close = true,
		description = nil
	},

	['nitrobottle3'] = {
		label = 'Nitro Botol Level 3',
		weight = 10,
		stack = true,
		close = true,
		description = nil
	},

	['nitro100shot'] = {
		label = 'Nitro Shot Level 1',
		weight = 10,
		stack = true,
		close = true,
		description = nil
	},

	['nitro50shot'] = {
		label = 'Nitro Shot Level 2',
		weight = 10,
		stack = true,
		close = true,
		description = nil
	},

	['nitro200shot'] = {
		label = 'Nitro Shot Level 3',
		weight = 10,
		stack = true,
		close = true,
		description = nil
	},

	-- ['scrap_nich'] = {
	-- 	label = 'MetalScrap',
	-- 	weight = 1000,
	-- 	stack = true,
	-- 	close = true,
	-- 	description = nil
	-- },

	['kardus_nich'] = {
		label = 'Kardus Bekas',
		weight = 500,
		stack = true,
		close = true,
		description = nil
	},
		
	['kaleng_nich'] = {
		label = 'Kaleng Bekas',
		weight = 1000,
		stack = true,
		close = true,
		description = nil
	},
		
	['botol_nich'] = {
		label = 'Botol Plastik Bekas',
		weight = 500,
		stack = true,
		close = true,
		description = nil
	},
		
	['beling_nich'] = {
		label = 'Botol Beling Bekas',
		weight = 500,
		stack = true,
		close = true,
		description = nil
	},
		
	['buku_nich'] = {
		label = 'Buku Bekas',
		weight = 500,
		stack = true,
		close = true,
		description = nil
	},
			
	['kawat_nich'] = {
		label = 'Kawat Bekas',
		weight = 1000,
		stack = true,
		close = true,
		description = nil
	},
			
	['kabel_nich'] = {
		label = 'Kabel Bekas',
		weight = 1000,
		stack = true,
		close = true,
		description = nil
	},
			
	['galon_nich'] = {
		label = 'Galon Bekas',
		weight = 500,
		stack = true,
		close = true,
		description = nil
	},
			
	['ban_nich'] = {
		label = 'Ban Bekas',
		weight = 1000,
		stack = true,
		close = true,
		description = nil
	},

	['strukbelanja'] = {
		label = 'Struk Pembayaran',
		weight = 1,
		stack = true,
		close = true,
		description = nil,
	}, 
	['net_cracker'] = {
		label = 'Net Cracker',
		weight = 1,
		stack = true,
		close = true,
		description = nil,
	}, 
	['thermite'] = {
		label = 'Thermite',
		weight = 1,
		stack = true,
		close = true,
		description = nil,
	}, 
	['kunci_hengki'] = {
		label = 'Kunci Rumah Hengki',
		weight = 1,
		stack = true,
		close = true,
		description = 'Dilarang Keras Mengambil Kunci Rumah',
	}, 
	['kunci_ciro'] = {
		label = 'Kunci Rumah Ciro',
		weight = 1,
		stack = true,
		close = true,
		description = 'Dilarang Keras Mengambil Kunci Rumah',
	}, 
	['kunci_ruthven'] = {
		label = 'Kunci Rumah Ruthven',
		weight = 1,
		stack = true,
		close = true,
		description = 'Dilarang Keras Mengambil Kunci Rumah',
	}, 
	['kunci_givari'] = {
		label = 'Kunci Rumah Givari',
		weight = 0,
		stack = true,
		close = true,
		description = 'Dilarang Keras Mengambil Kunci Rumah',
	}, 
	['kartudisnaker'] = {
		label = 'Kartu Disnaker',
		weight = 10,
		stack = true,
		close = true,
		description = 'Disnaker Dilarang Keras Untuk Di Begal',
	}, 
	['bppistol'] = {
		label = 'Blueprint Pistol',
		description = 'Blueprint Pistol',
		weight = 100,
		stack = true,
		close = true,
	},
	['bpsmg'] = {
		label = 'Blueprint SMG',
		description = 'Blueprint SMG',
		weight = 100,
		stack = true,
		close = true,
	},	
	['bprifle'] = {
		label = 'Blueprint Rifle',
		description = 'Blueprint Rifle',
		weight = 100,
		stack = true,
		close = true,
	},
	['bpsniper'] = {
		label = 'Blueprint Sniper',
		description = 'Blueprint Sniper',
		weight = 100,
		stack = true,
		close = true,
	},
	['gunbarrel'] = {
		label = 'Gun Barrel',
		description = 'Gun Barrel',
		weight = 100,
		stack = true,
		close = true,
	},
	['gunframe'] = {
		label = 'Gun Frame',
		description = 'Gun Frame',
		weight = 100,
		stack = true,
		close = true,
	},
	['gunstock'] = {
		label = 'Gun Stock',
		description = 'Gun Stock',
		weight = 100,
		stack = true,
		close = true,
	},
	['guntrigger'] = {
		label = 'Gun Trigger',
		description = 'Gun Trigger',
		weight = 100,
		stack = true,
		close = true,
	},
	['highgradefemaleseed'] = {
		label = 'Female Dope Seed+',
		description = 'Female Dope Seed+',
		weight = 100,
		stack = true,
		close = true,
	},
	['bibitweed'] = {
		label = 'Bibit Weed',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},
	['lowgradefemaleseed'] = {
		label = 'Female Dope Seed',
		description = 'Female Dope Seed',
		weight = 100,
		stack = true,
		close = true,
	},
	['highgrademaleseed'] = {
		label = 'Male Dope Seed+',
		description = 'Male Dope Seed+',
		weight = 100,
		stack = true,
		close = true,
	},
	['lowgrademaleseed'] = {
		label = 'Male Dope Seed',
		description = 'Male Dope Seed',
		weight = 100,
		stack = true,
		close = true,
	},
	['highgradefert'] = {
		label = 'Pupuk HighGrade',
		description = 'High-Grade Fertilizer',
		weight = 500,
		degrade = 21600,
		stack = true,
		close = true,
	},
	['lowgradefert'] = {
		label = 'Low-Grade Fertilizer',
		description = 'Low-Grade Fertilizer',
		weight = 100,
		stack = true,
		close = true,
	},
	['purifiedwater'] = {
		label = 'Cairan Kimia',
		description = '',
		weight = 500,
		degrade = 21600,
		stack = true,
		close = true,
	},
	['wateringcan'] = {
		label = 'wateringcan',
		description = 'wateringcan',
		weight = 100,
		stack = true,
		close = true,
	},
	['dopebag'] = {
		label = 'Plastik',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},
	['bagofdope'] = {
		label = 'Paket Weed',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},
		['paket_padi'] = {
		label = 'Paket Padi',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},
		['paket_apel'] = {
		label = 'Paket Apel',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},
		['paket_kentang'] = {
		label = 'Paket Kentang',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},
		['paket_strawberry'] = {
		label = 'Paket Strawberry',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},
		['paket_kelapa'] = {
		label = 'Paket Kelapa',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},
	['paket_selada'] = {
		label = 'Paket Selada',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['drugscales'] = {
		label = 'Timbangan',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	-- Pokemon Go

	['boosterbox'] = {
		label = 'Boosterbox',
		description = 'Box Of Card Packs',
		weight = 100,
		stack = true,
		close = true,
	},

	['boosterpack'] = {
		label = 'Boosterpack',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['abra'] = {
		label = 'Abra',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['aerodactyl'] = {
		label = 'Aerodactyl',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['alakazam'] = {
		label = 'Alakazam',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['arbok'] = {
		label = 'Arbok',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['arcanine'] = {
		label = 'Arcanine',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['articuno'] = {
		label = 'Articuno',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['beedrill'] = {
		label = 'Beedrill',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['bellsprout'] = {
		label = 'Bellsprout',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['blastoise'] = {
		label = 'Blastoise',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['boulderbadge'] = {
		label = 'boulderbadge',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['butterfree'] = {
		label = 'Butterfree',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['cascadebadge'] = {
		label = 'CascadeBadge',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['caterpie'] = {
		label = 'Caterpie',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['chansey'] = {
		label = 'Chansey',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['charizard'] = {
		label = 'Charizard',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['charmander'] = {
		label = 'Charmander',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['charmeleon'] = {
		label = 'Charmeleon',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['clefable'] = {
		label = 'Clefable',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['clefairy'] = {
		label = 'Clefairy',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['cloyster'] = {
		label = 'Cloyster',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['cubone'] = {
		label = 'Cubone',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['dewgong'] = {
		label = 'Dewgong',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['diglett'] = {
		label = 'Diglett',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['ditto'] = {
		label = 'Ditto',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['dodrio'] = {
		label = 'Dodrio',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['doduo'] = {
		label = 'Doduo',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['dragonair'] = {
		label = 'Dragonair',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['dragonite'] = {
		label = 'Dragonite',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['dratini'] = {
		label = 'Dratini',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['drowzee'] = {
		label = 'Drowzee',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['dugtrio'] = {
		label = 'Dugtrio',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['earthbadge'] = {
		label = 'Earth Badge',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['eevee'] = {
		label = 'Eevee',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['ekans'] = {
		label = 'Ekans',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['electabuzz'] = {
		label = 'Electabuzz',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['electrode'] = {
		label = 'Electrode',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['exeggcute'] = {
		label = 'Exeggcute',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['exeggutor'] = {
		label = 'Exeggutor',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['farfetchd'] = {
		label = 'Farfetchd',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['fearow'] = {
		label = 'Fearow',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['flareon'] = {
		label = 'Flareon',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['gastly'] = {
		label = 'Gastly',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['gengar'] = {
		label = 'Gengar',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['geodude'] = {
		label = 'Geodude',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['gloom'] = {
		label = 'Gloom',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['golbat'] = {
		label = 'Golbat',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['goldeen'] = {
		label = 'Goldeen',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['golduck'] = {
		label = 'Golduck',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['golem'] = {
		label = 'Golem',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['graveler'] = {
		label = 'Graveler',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['grimer'] = {
		label = 'Grimer',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['growlithe'] = {
		label = 'Growlithe',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['gyarados'] = {
		label = 'Gyarados',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['haunter'] = {
		label = 'Haunter',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['hitmonchan'] = {
		label = 'Hitmonchan',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['hitmonlee'] = {
		label = 'Hitmonlee',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['horsea'] = {
		label = 'Horsea',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['hypno'] = {
		label = 'Hypno',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['ivysaur'] = {
		label = 'Ivysaur',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['jigglypuff'] = {
		label = 'Jigglypuff',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['jolteon'] = {
		label = 'Jolteon',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['jynx'] = {
		label = 'Jynx',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},
	
	['kabuto'] = {
		label = 'Kabuto',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['kabutops'] = {
		label = 'Kabutops',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['kadabra'] = {
		label = 'Kadabra',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['kakuna'] = {
		label = 'Kakuna',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['kangaskhan'] = {
		label = 'Kangaskhan',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['kingler'] = {
		label = 'Kingler',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['koffing'] = {
		label = 'Koffing',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['krabby'] = {
		label = 'Krabby',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['lapras'] = {
		label = 'Lapras',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['lickitung'] = {
		label = 'Lickitung',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['machamp'] = {
		label = 'Machamp',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['machoke'] = {
		label = 'Machoke',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['machop'] = {
		label = 'Machop',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['magikarp'] = {
		label = 'Magikarp',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['magmar'] = {
		label = 'Magmar',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['magnemite'] = {
		label = 'magnemite',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},
	
	['magneton'] = {
		label = 'Magneton',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['mankey'] = {
		label = 'Mankey',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['marowak'] = {
		label = 'Marowak',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['marshbadge'] = {
		label = 'MarshBadge',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['meowth'] = {
		label = 'Meowth',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['metapod'] = {
		label = 'Metapod',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['mew'] = {
		label = 'Mew',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['mewtwo'] = {
		label = 'Mewtwo',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['moltres'] = {
		label = 'Moltres',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['mrmime'] = {
		label = 'Mr_mime',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['muk'] = {
		label = 'Muk',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['nidoking'] = {
		label = 'Nidoking',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['nidoqueen'] = {
		label = 'Nidoqueen',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['nidoran'] = {
		label = 'Nidoran',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['nidorina'] = {
		label = 'Nidorina',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['nidorino'] = {
		label = 'Nidorino',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['nidorino'] = {
		label = 'Nidorino',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['ninetails'] = {
		label = 'Ninetails',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['oddish'] = {
		label = 'Oddish',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['omanyte'] = {
		label = 'Omanyte',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['omastar'] = {
		label = 'Omastar',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['onix'] = {
		label = 'Onix',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['paras'] = {
		label = 'Paras',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['parasect'] = {
		label = 'Parasect',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['persian'] = {
		label = 'Persian',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['pidgeotto'] = {
		label = 'Pidgeotto',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['pidgey'] = {
		label = 'Pidgey',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['pikachu'] = {
		label = 'Pikachu',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['pinsir'] = {
		label = 'Pinsir',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['poliwag'] = {
		label = 'Poliwag',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['polywhirl'] = {
		label = 'Polywhirl',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['poliwrath'] = {
		label = 'Poliwrath',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['ponyta'] = {
		label = 'Ponyta',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['porygon'] = {
		label = 'Porygon',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['primeape'] = {
		label = 'Primeape',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['psyduck'] = {
		label = 'Psyduck',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['raichu'] = {
		label = 'Raichu',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['rainbowbadge'] = {
		label = 'RainbowBadge',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['rapidash'] = {
		label = 'Rapidash',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['raticate'] = {
		label = 'Raticate',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['rattata'] = {
		label = 'Rattata',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['rhydon'] = {
		label = 'Rhydon',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['rhydon'] = {
		label = 'Rhydon',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['rhyhorn'] = {
		label = 'Rhyhorn',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['sandshrew'] = {
		label = 'Sandshrew',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['sandslash'] = {
		label = 'Sandslash',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['scyther'] = {
		label = 'Scyther',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['seadra'] = {
		label = 'Seadra',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['seaking'] = {
		label = 'Seaking',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['seel'] = {
		label = 'Seel',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['shellder'] = {
		label = 'Shellder',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['slowbro'] = {
		label = 'Slowbro',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['slowpoke'] = {
		label = 'Slowpoke',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['snorlax'] = {
		label = 'Snorlax',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['soulbadge'] = {
		label = 'SoulBadge',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['spearow'] = {
		label = 'Spearow',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['squirtle'] = {
		label = 'Squirtle',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['starmie'] = {
		label = 'Starmie',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['staryu'] = {
		label = 'Staryu',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['tangela'] = {
		label = 'Tangela',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['tauros'] = {
		label = 'Tauros',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['tentacool'] = {
		label = 'Tentacool',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['tentacruel'] = {
		label = 'Tentacruel',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['thunderbadge'] = {
		label = 'ThunderBadge',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['togepi'] = {
		label = 'Togepi',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['trophybadge'] = {
		label = 'Trophy Badge',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['vaporeon'] = {
		label = 'Vaporeon',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['venomoth'] = {
		label = 'Venomoth',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['venonat'] = {
		label = 'Venonat',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['venusaur'] = {
		label = 'Venusaur',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['victreebel'] = {
		label = 'Victreebel',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['victreebel'] = {
		label = 'Victreebel',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['vileplume'] = {
		label = 'Vileplume',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['volcanobadge'] = {
		label = 'Volcano Badge',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['voltorb'] = {
		label = 'Voltorb',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['vulpix'] = {
		label = 'Vulpix',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['wartortle'] = {
		label = 'Wartortle',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['weedle'] = {
		label = 'Weedle',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['weepinbell'] = {
		label = 'Weepinbell',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['weezing'] = {
		label = 'Weezing',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['wigglytuff'] = {
		label = 'Wigglytuff',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['zapdos'] = {
		label = 'Zapdos',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['zubat'] = {
		label = 'Zubat',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['bulbasaur'] = {
		label = 'Bulbasaur',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['pidgeot'] = {
		label = 'Pidgeot',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['blastoisev'] = {
		label = 'Blastoise V',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['charizardv'] = {
		label = 'Charizard V',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['mewv'] = {
		label = 'Mew V',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['pikachuv'] = {
		label = 'Pikachu V',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['snorlaxv'] = {
		label = 'Snorlax V',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['venusaurv'] = {
		label = 'Venusaur V',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['blastoisevmax'] = {
		label = 'Blastoise Vmax',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['mewtwogx'] = {
		label = 'Mewtwo Vmax',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['snorlaxvmax'] = {
		label = 'Snorlax Vmax',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['venusaurvmax'] = {
		label = 'Venusaur Vmax',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['vmaxcharizard'] = {
		label = 'Charizard Vmax',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['vmaxpikachu'] = {
		label = 'Pikachu Vmax',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['rainbowmewtwogx'] = {
		label = 'Rainbow Mewtwo',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['rainbowvmaxcharizard'] = {
		label = 'Rainbow Charizard',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['rainbowvmaxpikachu'] = {
		label = 'Rainbow Pikachu',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['snorlaxvmaxrainbow'] = {
		label = 'Rainbox Snorlax',
		description = '',
		weight = 100,
		stack = true,
		close = true,
	},

	['pokebox'] = {
		label = 'Pokebox',
		weight = 220,
		stack = false,
		consume = 0,
		client = {
			export = 'glo_base.openBoxPokemon'
		}
	},

	['ironore'] = {
		label = 'Bijih Besi',
		weight = 50,
		stack = true,
		close = true,
		description = ''
	},

	['copperore'] = {
		label = 'Bijih Tembaga',
		weight = 50,
		stack = true,
		close = true,
		description = ''
	},

	['goldore'] = {
		label = 'Bijih Emas',
		weight = 50,
		stack = true,
		close = true,
		description = ''
	},

	['diamondore'] = {
		label = 'Bijih Diamond',
		weight = 50,
		stack = true,
		close = true,
		description = ''
	},

	['silverore'] = {
		label = 'Bijih Perak',
		weight = 50,
		stack = true,
		close = true,
		description = ''
	},

	['cryptostick'] = {
		label = 'Cryptostick',
		weight = 30,
		stack = true,
		close = true,
		description = ''
	},

	['pcb'] = {
		label = 'Papan PCB',
		weight = 30,
		stack = true,
		close = true,
		description = ''
	},

	['airgaram'] = {
		label = 'Air Garam',
		weight = 30,
		stack = true,
		close = true,
		description = ''
	},
	
		['cukaapel'] = {
		label = 'Cuka Apel',
		weight = 30,
		stack = true,
		close = true,
		description = ''
	},
	
		['bawangputih'] = {
		label = 'Bawang Putih',
		weight = 30,
		stack = true,
		close = true,
		description = ''
	},
	
		['lemon'] = {
		label = 'Lemon',
		weight = 30,
		stack = true,
		close = true,
		description = ''
	},
	
		['madu'] = {
		label = 'Madu',
		weight = 30,
		stack = true,
		close = true,
		description = ''
	},
	
		['kunyit'] = {
		label = 'Kunyit',
		weight = 30,
		stack = true,
		close = true,
		description = ''
	},
	
		['jahe'] = {
		label = 'Jahe',
		weight = 30,
		stack = true,
		close = true,
		description = ''
	},
	
		['pcb'] = {
		label = 'Papan PCB',
		weight = 30,
		stack = true,
		close = true,
		description = ''
	},
	
		['serai'] = {
		label = 'Serai',
		weight = 30,
		stack = true,
		close = true,
		description = ''
	},
	
		['kayumanis'] = {
		label = 'Kayu Manis',
		weight = 30,
		stack = true,
		close = true,
		description = ''
	},
	
		['jerukpurut'] = {
		label = 'Jeruk Purut',
		weight = 30,
		stack = true,
		close = true,
		description = ''
	},
	
		['cengkeh'] = {
		label = 'Cengkeh',
		weight = 30,
		stack = true,
		close = true,
		description = ''
	},
	
		['rosemary'] = {
		label = 'Rosemary',
		weight = 30,
		stack = true,
		close = true,
		description = ''
	},
	
		['daunmint'] = {
		label = 'Daun Mint',
		weight = 30,
		stack = true,
		close = true,
		description = ''
	},
	
		['daunkemangi'] = {
		label = 'Daun Kemangi',
		weight = 30,
		stack = true,
		close = true,
		description = ''
	},
	
		['lidahbuaya'] = {
		label = 'Lidah Buaya',
		weight = 30,
		stack = true,
		close = true,
		description = ''
	},
	
		
		['lengkuas'] = {
		label = 'Lengkuas',
		weight = 30,
		stack = true,
		close = true,
		description = ''
	},

	['kasa'] = {
		label = 'Kasa',
		weight = 30,
		stack = true,
		close = true,
		description = ''
	},

	['plester'] = {
		label = 'Plester Perban',
		weight = 30,
		stack = true,
		close = true,
		description = ''
	},

	['mangoo'] = {
		label = 'Mangga',
		weight = 30,
		stack = true,
		close = true,
		description = ''
	},

	['cocoaa'] = {
		label = 'Cocoa',
		weight = 30,
		stack = true,
		close = true,
		description = ''
	},
	['jackhammer'] = {
		label = 'Jack Hammer',
		weight = 10,
		stack = false,
		close = true,
	},
	['pickaxe'] = {
		label = 'Pickaxe',
		weight = 10,
		stack = false,
		close = true,
	},
	['shovel'] = {
		label = 'Shovel',
		weight = 10,
		stack = false,
		close = true,
	},
	
	['full_bucket'] = {
		label = 'Full Bucket',
		weight = 10,
		stack = true,
		close = false,
	},
	['empty_bucket'] = {
		label = 'Empty Bucket',
		weight =  10,
		stack = true,
		close = false,
	},
	['gem_rock'] = {
		label = 'Gem Rock',
		weight = 60,
		stack = true,
		close = false,
	},

	["gold_ring"] = {	  	  	
		label = "Gold Ring", 				
		weight = 200, 		
		stack = true,
		close = true,   
		description = ""
	},

	["diamond_ring"]  = { 	  	
		label = "Diamond Ring", 			
		weight = 200, 		
		stack = true,
		close = true,   
		description = ""
	},

	["ruby_ring"]  = {		  	  	
		label = "Ruby Ring", 				
		weight = 200, 		
		stack = true,
		close = true,  
		description = ""
	},

	["sapphire_ring"] = {	  	
		label = "Sapphire Ring", 			
		weight = 200, 		
		stack = true,
		close = true,  
		description = ""
	},

	["emerald_ring"] = {	  	  	
		label = "Emerald Ring", 			
		weight = 200, 		
		stack = true,
		close = true, 
		description = ""
	},

	["silver_ring"] = {		  		
		label = "Silver Ring", 				
		weight = 200, 		
		stack = true,
		close = true,  
		description = ""
	},

	["diamond_ring_silver"] = {  	
		label = "Diamond Ring Silver", 		
		weight = 200, 		
		stack = true,
		close = true,   
		description = ""
	},

	["ruby_ring_silver"] = {	  	
		label = "Ruby Ring Silver", 		
		weight = 200, 		
		stack = true,
		close = true,  
		description = ""
	},

	["sapphire_ring_silver"] = { 		 	
		label = "Sapphire Ring Silver", 	
		weight = 200, 		
		stack = true,
		close = true,   
		description = ""
	},

	["emerald_ring_silver"] = {		  	
		label = "Emerald Ring Silver", 		
		weight = 200, 		
		stack = true,
		close = true,  
		description = ""
	},

	["goldchain"] = {	  	  	
		label = "Golden Chain", 			
		weight = 200, 		
		stack = true,
		close = true,   
		description = ""
	},

	["diamond_necklace"] = { 	
		label = "Diamond Necklace", 		
		weight = 200, 		
		stack = true,
		close = true,  
		description = ""
	},

	["ruby_necklace"] = {			  	
		label = "Ruby Necklace", 			
		weight = 200, 		
		stack = true,
		close = true,   
		description = ""
	},

	["sapphire_necklace"] = {	
		label = "Sapphire Necklace", 		
		weight = 200, 		
		stack = true,
		close = true,  
		description = ""
	},

	["emerald_necklace"] = { 	
		label = "Emerald Necklace", 		
		weight = 200, 		
		stack = true,
		close = true,   
		description = ""
	},

	["silverchain"] = {		  	 	
		label = "Silver Chain", 			
		weight = 200, 		
		stack = true,
		close = true,   
		description = ""
	},

	["diamond_necklace_silver"] = {	
		label = "Diamond Necklace Silver", 	
		weight = 200, 		
		stack = true,
		close = true,    
		description = ""
	},

	["ruby_necklace_silver"] = {	
		label = "Ruby Necklace Silver", 	
		weight = 200, 		
		stack = true,
		close = true,    
		description = ""
	},

	["sapphire_necklace_silver"] = {
		label = "Sapphire Necklace Silver", 
		weight = 200, 		
		stack = true,
		close = true,   
		description = ""
	},

	["emerald_necklace_silver"] = {
		label = "Emerald Necklace Silver", 	
		weight = 200, 		
		stack = true,
		close = true,   
		description = ""
	},

	["goldearring"] = {			  	
		label = "Golden Earrings", 			
		weight = 200, 		
		stack = true,
		close = true,  
		description = ""
	},

	["diamond_earring"] = {		  	
		label = "Diamond Earrings", 		
		weight = 200, 		
		stack = true,
		close = true,  
		description = ""
	},

	["ruby_earring"] = {		  		
		label = "Ruby Earrings", 			
		weight = 200, 		
		stack = true,
		close = true, 
		description = ""
	},

	["sapphire_earring"] = {		
		label = "Sapphire Earrings", 		
		weight = 200, 		
		stack = true,
		close = true, 
		description = ""
	},

	["emerald_earring"] = {
		label = "Emerald Earrings", 		
		weight = 200, 		
		stack = true,
		close = true, 
		description = ""
	},

	["silverearring"]	= {			
		label = "Silver Earrings", 			
		weight = 200, 		
		stack = true,
		close = true,    
		description = ""
	},

	["diamond_earring_silver"] = {	
		label = "Diamond Earrings Silver", 	
		weight = 200, 		
		stack = true,
		close = true,    
		description = ""
	},

	["ruby_earring_silver"] = {
		label = "Ruby Earrings Silver", 	
		weight = 200, 		
		stack = true,
		close = true, 
		description = ""
	},

	["sapphire_earring_silver"] = {
		label = "Sapphire Earrings Silver", 
		weight = 200, 		
		stack = true,
		close = true,  
		description = ""
	},

	["emerald_earring_silver"] = {
		label = "Emerald Earrings Silver", 	
		weight = 200, 		
		stack = true,
		close = true,  
		description = ""
	},

	["GADGET_PARACHUTE"] = {
		label = "Parasut",
		weight = 10,
		stack = true,
		close = true,
	},

	["HeavyArmor"] = {
		label = "Heavy Body Armor",
		weight = 10,
		stack = true,
		close = true,
	},

	["MedArmor"] = {
		label = "Medium Body Armor",
		weight = 10,
		stack = true,
		close = true,
	},

	["SmallArmor"] = {
		label = "Light Body Armor",
		weight = 10,
		stack = true,
		close = true,
	},

	["absinthe"] = {
		label = "Liquid",
		weight = 10,
		stack = true,
		close = true,
	},

	["allumunium"] = {
		label = "Besi",
		weight = 2,
		stack = true,
		close = true,
	},

	["ammo"] = {
		label = "Peluru",
		weight = 2,
		stack = true,
		close = true,
	},

	["asiram"] = {
		label = "Alat Siram",
		weight = 1,
		stack = true,
		close = true,
	},

	["beer"] = {
		label = "Bir Bintang",
		weight = 1,
		stack = true,
		close = true,
	},

	["bibit_apel"] = {
		label = "Bibit Apel",
		weight = 5,
		stack = true,
		close = true,
	},

	["bibit_micin"] = {
		label = "Bibit Sabu",
		weight = 5,
		stack = true,
		close = true,
	},

	["bibit_sianida"] = {
		label = "Bibit Sinte",
		weight = 5,
		stack = true,
		close = true,
	},

	["bibitsayuran"] = {
		label = "Bibit Sayuran",
		weight = 1,
		stack = true,
		close = true,
	},

	["biji_cabe"] = {
		label = "Biji Cabe",
		weight = 2,
		stack = true,
		close = true,
	},

	["bijic"] = {
		label = "Biji Coklat",
		weight = 1,
		stack = true,
		close = true,
	},

	["bijisayuran"] = {
		label = "Sayuran",
		weight = 1,
		stack = true,
		close = true,
	},

	["bkopi"] = {
		label = "Biji Kopi",
		weight = 2,
		stack = true,
		close = true,
	},

	["blowpipe"] = {
		label = "Pipa",
		weight = 10,
		stack = true,
		close = true,
	},

	["borax"] = {
		label = "Borax",
		weight = 1,
		stack = true,
		close = true,
	},

	["borax_paket"] = {
		label = "Borax Paket",
		weight = 2,
		stack = true,
		close = true,
	},

	["botol"] = {
		label = "Botol",
		weight = 2,
		stack = true,
		close = true,
	},

	["botolg"] = {
		label = "Botol Garam",
		weight = 2,
		stack = true,
		close = true,
	},

	["botolk"] = {
		label = "Botol Kopi",
		weight = 1,
		stack = true,
		close = true,
	},

	["bubur"] = {
		label = "Bubur",
		weight = 10,
		stack = true,
		close = true,
	},

	["bulletproof"] = {
		label = "Armor",
		weight = 10,
		stack = true,
		close = true,
	},

	["c4_bank"] = {
		label = "Bom",
		weight = 10,
		stack = true,
		close = true,
	},

	["cacing"] = {
		label = "Cacing",
		weight = 1,
		stack = true,
		close = true,
	},

	["carokit"] = {
		label = "Body Kit",
		weight = 10,
		stack = true,
		close = true,
	},

	["carotool"] = {
		label = "Tools",
		weight = 10,
		stack = true,
		close = true,
	},

	["champagne"] = {
		label = "Champanhe",
		weight = 10,
		stack = true,
		close = true,
	},

	["chip"] = {
		label = "Chip",
		weight = 0,
		stack = true,
		close = true,
	},

	["chips"] = {
		label = "Keripik Kentang",
		weight = 1,
		stack = true,
		close = true,
	},

	["cigarett"] = {
		label = "Rokok",
		weight = 10,
		stack = true,
		close = true,
	},

	["clip"] = {
		label = "Peluru",
		weight = 7,
		stack = true,
		close = true,
	},

	["cocacola"] = {
		label = "Coca Cola",
		weight = 4,
		stack = true,
		close = true,
	},

	["coffe"] = {
		label = "Kopi",
		weight = 5,
		stack = true,
		close = true,
	},

	["coklat"] = {
		label = "Coklat",
		weight = 2,
		stack = true,
		close = true,
	},

	["cupcake"] = {
		label = "Cookie",
		weight = 10,
		stack = true,
		close = true,
	},

	["dteh"] = {
		label = "Daun Teh",
		weight = 2,
		stack = true,
		close = true,
	},

	["fixtool"] = {
		label = "Repair Tools",
		weight = 10,
		stack = true,
		close = true,
	},

	["flashlight"] = {
		label = "Lampe",
		weight = 10,
		stack = true,
		close = true,
	},

	["garam"] = {
		label = "Garam",
		weight = 1,
		stack = true,
		close = true,
	},

	["gazbottle"] = {
		label = "Gas botol",
		weight = 10,
		stack = true,
		close = true,
	},

	["grip"] = {
		label = "Grip",
		weight = 1,
		stack = true,
		close = true,
	},

	["hamburger"] = {
		label = "hamburger",
		weight = 3,
		stack = true,
		close = true,
	},

	["hiu"] = {
		label = "Hiu",
		weight = 10,
		stack = true,
		close = true,
	},

	["idcard"] = {
		label = "idcard",
		weight = 10,
		stack = true,
		close = true,
	},

	["jamu"] = {
		label = "Jamu",
		weight = 5,
		stack = true,
		close = true,
	},

	["jewels"] = {
		label = "Perhiasan",
		weight = 10,
		stack = true,
		close = true,
	},

	["kalkulator"] = {
		label = "Kalkulator",
		weight = 10,
		stack = true,
		close = true,
	},

	["kartuopls"] = {
		label = "Kartu Oplas",
		weight = 10,
		stack = true,
		close = true,
	},

	["key"] = {
		label = "key",
		weight = 10,
		stack = true,
		close = true,
	},

	["kompas"] = {
		label = "kompas",
		weight = 10,
		stack = true,
		close = true,
	},

	["kroda"] = {
		label = "Kursi Roda",
		weight = 15,
		stack = true,
		close = true,
	},

	["licenseplate"] = {
		label = "Plat Nomor",
		weight = 10,
		stack = true,
		close = true,
	},

	["lighter"] = {
		label = "Korek",
		weight = 10,
		stack = true,
		close = true,
	},

	["micin"] = {
		label = "Sabu",
		weight = 1,
		stack = true,
		close = true,
	},

	["micin_saset"] = {
		label = "Sabu Saset",
		weight = 2,
		stack = true,
		close = true,
	},

	["milk"] = {
		label = "Susu",
		weight = 2,
		stack = true,
		close = true,
	},

	["nasi"] = {
		label = "NASI",
		weight = 10,
		stack = true,
		close = true,
	},

	-- ["notepad"] = {
	-- 	label = "Notepad",
	-- 	weight = 5,
	-- 	stack = true,
	-- 	close = true,
	-- },

	["pancingan"] = {
		label = "Alat Pancing",
		weight = 15,
		stack = true,
		close = true,
	},

	["paok123"] = {
		label = "PAOK",
		weight = 1,
		stack = true,
		close = true,
	},

	["penyu"] = {
		label = "Penyu",
		weight = 10,
		stack = true,
		close = true,
	},

	["weapon_microsmg"] = {
		label = "Micro UZI",
		weight = 10,
		stack = true,
		close = true,
	},

	["whisky"] = {
		label = "Whisky",
		weight = 4,
		stack = true,
		close = true,
	},

	["policekey"] = {
		label = "Kunci [o",
		weight = 10,
		stack = true,
		close = true,
	},

	["powerade"] = {
		label = "Powerade",
		weight = 10,
		stack = true,
		close = true,
	},

	["protein_shake"] = {
		label = "Jus Alpukat",
		weight = 10,
		stack = true,
		close = true,
	},

	["raspberry"] = {
		label = "Alat Peretas",
		weight = 10,
		stack = true,
		close = true,
	},

	["redbull"] = {
		label = "Redbull",
		weight = 10,
		stack = true,
		close = true,
	},

	["sandwich"] = {
		label = "Sandwich",
		weight = 3,
		stack = true,
		close = true,
	},

	["sianida"] = {
		label = "Sinte",
		weight = 1,
		stack = true,
		close = true,
	},

	["sianida_paket"] = {
		label = "Sinte Saset",
		weight = 2,
		stack = true,
		close = true,
	},

	["skck"] = {
		label = "SKCK",
		weight = 10,
		stack = true,
		close = true,
	},

	["sportlunch"] = {
		label = "sportlunch",
		weight = 4,
		stack = true,
		close = true,
	},

	["tehc"] = {
		label = "Teh Celup",
		weight = 2,
		stack = true,
		close = true,
	},

	["tequila"] = {
		label = "Tequila",
		weight = 10,
		stack = true,
		close = true,
	},

	["unicornid"] = {
		label = "Import ticket",
		weight = 10,
		stack = true,
		close = true,
	},

	["vittvin"] = {
		label = "White Wine",
		weight = 10,
		stack = true,
		close = true,
	},

	["vodka"] = {
		label = "Vodka",
		weight = 10,
		stack = true,
		close = true,
	},

	["vodkaredbull"] = {
		label = "Vodka-Redbull",
		weight = 10,
		stack = true,
		close = true,
	},

	-- Qb Random Box

	['randombox'] = {	            	
        label = "Random Box", 	       	
        weight = 300, 		
        stack = true,
		close = true,
		description = ''
    },

    ['randomcase'] = {            	
        label = "Random Case", 	       	
        weight = 300, 		
        stack = true,
		close = true,
		description = ''
    },

	['randombag'] = {           	
        label = "Random Bag", 	       	
        weight = 300, 		
        stack = true,
		close = true,
		description = ''
    },

    ['randomammo'] = {        	
        label = "Old Ammo Case", 	   	
        weight = 300, 		
        stack = true,
		close = true,
		description = ''
    },

    ['randommedkit'] = {            	
        label = "Old Medkit", 	       	
        weight = 300, 		
        stack = true,
		close = true,
		description = ''
    },

    ['randomgun'] = {           	
        label = "Gun Case", 	       	
        weight = 300, 		
        stack = true,
		close = true,
		description = ''
    },

	-- Bangku

	["chair1"] = {  			
		label = "Black Couch",				
		weight = 100, 		
        stack = true,
		close = true,
		description = "" 
	},

	["chair2"] = { 	    			
		label = "Wood Lounger",				
		weight = 100, 		
	    stack = true,
		close = true,
		description = "" 
	},

	["chair3"] = {	    			
		label = "Metal Deco Chair",			
		weight = 100, 		
	    stack = true,
		close = true,
		description = "" 
	},

	["chair4"] = { 			
		label = "Old Metal Chair",			
		weight = 100, 		
        stack = true,
		close = true,  
		description = "" 
	},

	["chair5"] = {	    			
		label = "Old Office Chair",			
		weight = 100, 		
		stack = true,
		close = true, 
		description = "" 
	},

	["chair6"] = {	    			
		label = "Grey Dining Chair",		
		weight = 100, 		
		stack = true,
		close = true,  
		description = "" 
	},

	["chair7"] = {  			
		label = "Fancy Dining Chair",		
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair8"] = {	    			
		label = "Lime Couch",				
		weight = 100, 		
		stack = true,
		close = true,  
		description = "" 
	},

	["chair9"] = { 	    			
		label = "Standard Dining Chair",	
		weight = 100, 		
        stack = true,
		close = true, 
		description = ""
	},

	["chair10"] = {    			
		label = "Black Office Couch",		
		weight = 100, 		
		stack = true,
		close = true,    
		description = "" 
	},

	["chair11"] = {	    			
		label = "Black Office Chair",		
		weight = 100, 		
		stack = true,
		close = true,   
		description = ""
	},

	["chair12"] = {    			
		label = "Used Brown Office Chair",	
		weight = 100, 		
		stack = true,
		close = true, 
		description = "" 
	},

	["chair13"] = {   			
		label = "Orange Leather Chair",		
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair14"] = {    			
		label = "White Leather Chair",		
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair15"] = {    			
		label = "Old Dining Chair",			
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair16"] = {	    			
		label = "White Dining Chair",		
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair17"] = {    		
		label = "Green Couch",				
		weight = 100, 		
		stack = true,
		close = true,   
		description = ""
	},

	["chair18"] = {    			
		label = "Blue Dining Chair",		
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair19"] = {	    			
		label = "White Dining Chair",		
		weight = 100, 	
		stack = true,
		close = true,   
		description = "" 
	},

	["chair20"] = {  	    			
		label = "Blue Office Chair",		
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair21"] = {	    			
		label = "Metal Lawn Chair",			
		weight = 100, 		
		stack = true,
		close = true,  
		description = "" 
	},

	["chair22"] = { 	    			
		label = "Posh Dining Chair",		
		weight = 100, 		
		stack = true,
		close = true, 
		description = "" 
	},

	["chair23"] = {   			
		label = "Posh White Dining Chair",	
		weight = 100, 		
		stack = true,
		close = true,  
		description = "" 
	},

	["chair24"] = { 	    			
		label = "Old White Chair",			
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair25"] = {   			
		label = "Red Plastic Chair",		
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair26"] = { 	    			
		label = "Blue Plastic Chair",		
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair27"] = { 	    			
		label = "Black Leather Chair",		
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair28"] = {	    			
		label = "Grey Office Chair",		
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair29"] = {   			
		label = "Blue Office Chair",		
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair30"] = { 	    			
		label = "Light Grey Office Chair",	
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair31"] = {   			
		label = "Black Office Chair",		
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair32"] = {   			
		label = "Luxury Office Chair",		
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair33"] = {    			
		label = "Black Comfy Office Chair",	
		weight = 100, 		
		stack = true,
		close = true, 
		description = "" 
	},

	["chair34"] = {  	    			
		label = "Red Office Chair",			
		weight = 100, 		
		stack = true,
		close = true,   
		description = ""
	},

	["chair35"] = {			
		label = "Ergonomic Office Chair",	
		weight = 100, 		
		stack = true,
		close = true, 
		description = "" 
	},

	["chair36"] = { 	    			
		label = "Comfy Ergonomic Office Chair",
		weight = 100, 	
		stack = true,
		close = true,   
		description = "" 
	},

	["chair37"] = { 	    			
		label = "Dark Brown Dining Chair",	
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair38"] = {	    			
		label = "Ol' Rocking Chair",		
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair39"] = {   			
		label = "Striped Wicker Chair",		
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair40"] = {   			
		label = "Grey Leather Chair",		
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair41"] = {  	    			
		label = "Grey Metal Chair",			
		weight = 100, 		
		stack = true,
		close = true,  
		description = "" 
	},

	["chair42"] = {   			
		label = "Brown Metal Chair",		
		weight = 100, 		
		stack = true,
		close = true,  
		description = "" 
	},

	["chair43"] = {   			
		label = "Wicker Lawn Chair",		
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair44"] = {	    			
		label = "Old Posh Dining Chair",	
		weight = 100, 		
		stack = true,
		close = true, 
		description = "" 
	},
	
	["chair45"] = {		
		label = "Dark Brown Dining Chair",	
		weight = 100, 		
		stack = true,
		close = true,  
		description = "" 
	},

	["chair46"] = {  			
		label = "White Dining Chair",		
		weight = 100, 		
		stack = true,
		close = true, 
		description = "" 
	},

	["chair47"] = {    			
		label = "Black Wicker Chair",	
		weight = 100, 		
		stack = true,
		close = true,  
		description = "" 
	},

	["chair48"] = {    		
		label = "Brown Metal Dining Chair",	
		weight = 100, 		
		stack = true,
		close = true,   
		description = ""
	},

	["chair49"] = {			
		label = "Brown Wodd Dining Chair",	
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair50"]	= {    			
		label = "Plastic Lawn Chair",		
		weight = 100, 		
		stack = true,
		close = true,  
		description = ""
	},

	["chair51"] = {  	    			
		label = "Green Lawn Chair",			
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair52"] = { 	    			
		label = "Worn Metal Chair",			
		weight = 100, 		
		stack = true,
		close = true,  
		description = "" 
	},

	["chair53"] = {	    			
		label = "Fancy Garden Chair",		
		weight = 100, 		
		stack = true,
		close = true,  
		description = "" 
	},

	["chair54"] = {  	    			
		label = "Old Wooden Chair",			
		weight = 100, 		
		stack = true,
		close = true,  
		description = "" 
	},

	["chair55"] = { 			
		label = "Old Metal ",				
		weight = 100, 		
		stack = true,
		close = true,    
		description = "" 
	},

	["chair56"] = {   			
		label = "Old Couch",				
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair57"] = {	    			
		label = "Purple Leather Chair",		
		weight = 100, 		
		stack = true,
		close = true,  
		description = ""
	},

	["chair58"] = {	    			
		label = "Zebra Print Couch",		
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair59"]	= { 	    			
		label = "Lime Chair",				
		weight = 100, 		
		stack = true,
		close = true, 
		description = "" 
	},

	["chair60"] = { 			
		label = "Brown Office Chair",		
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair61"] = {	    			
		label = "Cream Chair",				
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair62"] = {	    			
		label = "Green Camping Chair",		
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair63"] = { 	    			
		label = "Blue Camping Chair",		
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair64"] = {   			
		label = "Striped Camping Chair",	
		weight = 100, 		
		stack = true,
		close = true, 
		description = "" 
	},

	["chair65"] = {  			
		label = "Posh Lounger",				
		weight = 100, 	
		stack = true,
		close = true,   
		description = "" 
	},

	["chair66"] = {	    	
		label = "Yellow Wicker Chair",		
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair67"] = {	    			
		label = "White Metal Dining Chair",	
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair68"] = {	    			
		label = "White Metal Dining Chair 2",
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair69"] = {   			
		label = "Dark Material Dining Chair",
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},
	
	["chair70"] = {  	    			
		label = "Dark Brown Metal Chair",	
		weight = 100, 		
		stack = true,
		close = true,  
		description = "" 
	},

	["chair71"] = { 			
		label = "Brown Lounger",			
		weight = 100, 		
		stack = true,
		close = true,  
		description = "" 
	},

	["chair72"] = {  			
		label = "Grey Sun Lounger",			
		weight = 100, 		
		stack = true,
		close = true, 
		description = ""
	},

	["chair73"] = {	    			
		label = "Dark Brown Wood Chair",	
		weight = 100, 		
		stack = true,
		close = true, 
		description = "" 
	},

	["chair74"] = {  	    		
		label = "Yellow Deco Chair",		
		weight = 100, 		
		stack = true,
		close = true,  
		description = "" 
	},

	["chair75"] = {    			
		label = "Oak Chair",				
		weight = 100, 		
		stack = true,
		close = true,  
		description = "" 
	},

	["chair76"] = {  	    			
		label = "Black Deco Chair",			
		weight = 100, 		
		stack = true,
		close = true,   
		description = ""
	},

	["chair77"] = { 	    			
		label = "Yellow Office Chair",		
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair78"] = {
		label = "Wine Red Chair",			
		weight = 100, 		
		stack = true,
		close = true,   
		description = ""
	},

	["chair79"] = {	    			
		label = "Black Office Chair",		
		weight = 100, 		
		stack = true,
		close = true,    
		description = "" 
	},

	["chair80"] = {   			
		label = "Orange Louncher",			
		weight = 100, 		
		stack = true,
		close = true, 
		description = "" 
	},

	["chair81"] = { 	    			
		label = "Blue Deco Chair",		
		weight = 100, 		
		stack = true,
		close = true,  
		description = "" 
	},

	["chair82"] = {    			
		label = "Small Black Stool",		
		weight = 100, 		
		stack = true,
		close = true, 
		description = "" 
	},
	
	["chair83"] = {    		
		label = "Orange Couch",				
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair84"] = {    			
		label = "Orange Deco Couch",		
		weight = 100, 		
		stack = true,
		close = true,  
		description = "" 
	},

	["chair85"] = {  		
		label = "Wine Red Couch",		
		weight = 100, 		
		stack = true,
		close = true,    
		description = "" 
	},

	["chair86"] = {   			
		label = "Red Couch",				
		weight = 100, 		
		stack = true,
		close = true,    
		description = "" 
	},

	["chair87"] = { 			
		label = "White Couch",				
		weight = 100, 		
		stack = true,
		close = true,    
		description = "" 
	},

	["chair88"] = {	    			
		label = "Black Deco Couch",			
		weight = 100, 		
		stack = true,
		close = true,  
		description = "" 
	},

	["chair89"]	= {   			
		label = "Light Blue Couch",			
		weight = 100, 	
		stack = true,
		close = true,   
		description = "" 
	},

	["chair90"] = {    			
		label = "White Couch",				
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair91"] = {	    			
		label = "White Leather Chair",		
		weight = 100, 		
		stack = true,
		close = true,    
		description = "" 
	},
	
	["chair92"] = {   			
		label = "Brown Couch",				
		weight = 100, 		
		stack = true,
		close = true,  
		description = "" 
	},

	["chair93"] = {    			
		label = "Brown Luxury Office Chair",
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair94"] = { 	    			
		label = "Grey Luxury Office Chair",	
		weight = 100, 		
		stack = true,
		close = true,  
		description = ""
	},

	["chair95"] = { 	    			
		label = "Dark Brown Couch",			
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair96"] = {	    			
		label = "Light Brown Metal Chair",	
		weight = 100, 		
		stack = true,
		close = true,    
		description = "" 
	},

	["chair97"]	= {  	    			
		label = "Plastic Lawn Chair 2",		
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair98"]	= {	    			
		label = "Red/Green Gamer Chair",	
		weight = 100, 		
		stack = true,
		close = true,  
	 	description = ""
	},
	
	["chair99"]	= { 	    			
		label = "Gamer Chair",			
		weight = 100, 		
		stack = true,
		close = true,    
		description = ""
	},

	["chair100"] = {    		
		label = "Blue Metal Chair",			
		weight = 100, 		
		stack = true,
		close = true,   
		description = ""
	},

	["chair101"] = {    			
		label = "Black Deco Chair",			
		weight = 100, 	
		stack = true,
		close = true,  
		description = "" 
	},

	["chair102"] = {	    			
		label = "Red Deco Chair",		
		weight = 100, 		
		stack = true,
		close = true,   
		description = ""
	},

	["chair103"] = {	    			
		label = "Green Metal Dining Chair", 
		weight = 100, 		
		stack = true,
		close = true,  
		description = "" 
	},

	["chair104"] = {	    			
		label = "Blue Metal Dining Chair",	
		weight = 100, 		
		stack = true,
		close = true,    
		description = "" 
	},

	["chair105"] = {	    			
		label = "Light Material Dining Chair",
		weight = 100, 	
		stack = true,
		close = true,   
		description = "" 
	},

	["chair106"] = {  	    		
		label = "Purple Deco Chair",		
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair107"] = { 	    			
		label = "Red Deco Chair",			
		weight = 100, 		
		stack = true,
		close = true,   
		description = "" 
	},

	["chair108"] = {    			
		label = "White Casino Chair",		
		weight = 100, 		
		stack = true,
		close = true,  
		description = "" 
	},

	["chair109"] = { 	    			
		label = "Cream Wicker Chair",		
		weight = 100, 		
		stack = true,
		close = true, 
		description = "" 
	},

	["chair110"] = {    	
		label = "Black Metal Dining Chair",	
		weight = 100, 		
		stack = true,
		close = true,    
		description = "" 
	},

	-- Car boost

	["mdlaptop"] = {    	
		label = "Laptop Car",	
		weight = 100, 		
		stack = true,
		close = true,    
		description = "" 
	},

	["car_door"] = {    	
		label = "Car Door",	
		weight = 100, 		
		stack = true,
		close = true,    
		description = "" 
	},

	["car_hood"] = {    	
		label = "Car Hood",	
		weight = 100, 		
		stack = true,
		close = true,    
		description = "" 
	},

	["car_trunk"] = {    	
		label = "Car Trunk",	
		weight = 100, 		
		stack = true,
		close = true,    
		description = "" 
	},

	["giftbox_small"] = {
		label = "Small Giftbox",
		weight = 15,
		stack = true,
		close = true,
	},

	["giftbox_large"] = {
		label = "Large Giftbox",
		weight = 25,
		stack = true,
		close = true,
	},

	["candycane"] = {
		label = "Candy Cane",
		weight = 1,
		stack = true,
		close = true,
	},

	["giftbox_medium"] = {
		label = "Medium Giftbox",
		weight = 20,
		stack = true,
		close = true,
	},

	-- Item

	["gojo"] = {
		label = "Gojo",
		weight = 20,
		stack = true,
		close = true,
		client = {
			export = 'acc.onuseprop'
		},
	},

	-- Lation Mining
	['ls_pickaxe'] = {
		label = 'Pickaxe',
		weight = 100
	},
	
	['ls_copper_pickaxe'] = {
		label = 'Copper Pickaxe',
		weight = 100
	},
	
	['ls_iron_pickaxe'] = {
		label = 'Iron Pickaxe',
		weight = 100
	},
	
	['ls_silver_pickaxe'] = {
		label = 'Silver Pickaxe',
		weight = 100
	},
	
	['ls_gold_pickaxe'] = {
		label = 'Gold Pickaxe',
		weight = 100
	},
	
	['ls_copper_ore'] = {
		label = 'Copper Ore',
		weight = 100
	},
	
	['ls_coal_ore'] = {
		label = 'Coal Ore',
		weight = 100
	},
	
	['ls_iron_ore'] = {
		label = 'Iron Ore',
		weight = 100
	},
	
	['ls_silver_ore'] = {
		label = 'Silver Ore',
		weight = 100
	},
	
	['ls_gold_ore'] = {
		label = 'Gold Ore',
		weight = 100
	},
	
	['ls_copper_ingot'] = {
		label = 'Copper Ingot',
		weight = 500
	},
	
	['ls_iron_ingot'] = {
		label = 'Iron Ingot',
		weight = 500
	},
	
	['ls_silver_ingot'] = {
		label = 'Silver Ingot',
		weight = 500
	},
	
	['ls_gold_ingot'] = {
		label = 'Gold Ingot',
		weight = 500
	},

	-- Printer

	["low_printer"] = {
		label = "Impressora pequena",
		weight = 500,
		stack = true,
		close = true,
		client = {
			export = 'mt_printers.usePrinter'
		}
	},

	["print_document"] = {
		label = "Documento impresso",
		weight = 0,
		stack = true,
		close = true,
		client = {
			export = 'mt_printers.useDocument'
		}
	},

	["printer_paper"] = {
		label = "Papel em branco",
		weight = 0,
		stack = true,
		close = true,
	},

	['small_safe'] = {
		label = 'Small Safe',
		weight = 220,
		description = 'A small personal safe for storing valuable items',
		client = {
			export = 'sj_safes.small_safe'
		},
	},

	['large_safe'] = {
		label = 'Large Safe',
		weight = 500,
		description = 'A large safe for storing many valuable items',
		client = {
			export = 'sj_safes.large_safe'
		},
	}, 
}