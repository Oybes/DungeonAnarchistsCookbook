-- Auto-generated Dungeon Chase Gear & WoW: Forever Campfire Data from Maxroll
local _, NS = ...
NS.CampfireReference = {
    { prof = "Cooking",        feature = "Basic Campfire Kit",  buff = "Allows up to 3 additional camp features." },
    { prof = "First Aid",      feature = "First Aid Kit",       buff = "Extra Stamina (like Power Word: Fortitude)." },
    { prof = "Fishing",        feature = "Fish Bowl",           buff = "% All Stats (like Blessing of Kings)." },
    { prof = "Alchemy",        feature = "Mana Well",           buff = "Mana regen (like Blessing of Wisdom)." },
    { prof = "Herbalism",      feature = "Incense Candle",      buff = "Intellect (like Arcane Intellect)." },
    { prof = "Enchanting",     feature = "Enchanted Lute",      buff = "Armor (like Mark of the Wild)." },
    { prof = "Skinning",       feature = "Camp Chair",          buff = "Crit Chance (like Moonkin/Leader Aura)." },
    { prof = "Mining",         feature = "Lodestone",           buff = "Attack Power (like Blessing of Might)." },
    { prof = "Blacksmithing",  feature = "Sharpening Wheel",    buff = "Strength / Agility (like Strength of Earth)." },
    { prof = "Tailoring",      feature = "Faction Banner",      buff = "Spirit (like Divine Spirit)." },
    { prof = "Leatherworking", feature = "Camp Tent",           buff = "Extra Rested XP bonus!" },
}

NS.GearData = {
    ["DRUID"] = {
        ["Balance"] = {
            campfire = {
                "Alchemy",
                "For combat elixiers and potions while also providing you Blessing of Wisdom via Mana Well.Mana Well is replaced by Fermenter at 140 skill and by Alchemy Laboratoryat 300.",
                "Herbalism",
                "For for Alchemy materials like herbs and flows. You also get the intelligence buff Arcane Intellect.Incense Candle is replaced by Greenhouse at 140 skill and by Seed Hybridizer at 300.",
            },
            dungeons = {
                { min = 13, max = 18, range = "13-18", name = "Hall of Thanes", items = "Golemheart Stave, Fang of Magmatus, Robes of the Disgraced Thane" },
                { min = 13, max = 18, range = "13-18", name = "Ragefire Chasm", items = "Trogg Scepter, Robe of Evocation, Crystalline Cuffs" },
                { min = 15, max = 20, range = "15-20", name = "Ruins of Lorderon", items = "Witherbite Bracers, Scepter of the Abandoned, Tuskwrap Belt" },
                { min = 15, max = 25, range = "15-25", name = "Wailing Caverns", items = "Living Root, Skum's Bucket, Armor of the Fang" },
                { min = 18, max = 23, range = "18-23", name = "The Deadmines", items = "Buzzer Blade, Lavishly Jeweled Ring, Emberstone Staff" },
                { min = 22, max = 30, range = "22-30", name = "Shadowfang Keep", items = "Sorcerer Collar, Worgenbane Talisman, Belt of Arugal, Feline Mantle" },
                { min = 22, max = 30, range = "22-30", name = "The Stockade", items = "Dark Horde Band, Red Wool Cloak, Kam's Walking Stick, Demolition Girdle" },
                { min = 24, max = 32, range = "24-32", name = "Blackfathom Deeps", items = "Ghamoo-ra's Bind, Naga Battle Gloves, Cursed Murloc Eye, Rod of the Sleepwalker, Gaze Dreamer Pants, Moss Cinch, Glowing Thresher Cape" },
                { min = 24, max = 29, range = "24-29", name = "Excavation Site: Wetlands", items = "Glinteye Slippers, Garb of Florid Feathers, Raptor's Gaze, Ring of Power Regulation" },
            },
        },
        ["Restoration"] = {
            campfire = {
                "Alchemy",
                "For combat elixiers and potions while also providing you Blessing of Wisdom via Mana Well.Mana Well is replaced by Fermenter at 140 skill and by Alchemy Laboratoryat 300.",
                "Herbalism",
                "For Alchemy materials like flowers and herbs. You also get the intelligence buff Arcane Intellect.Incense Candle is replaced by Greenhouse at 140 skill and by Seed Hybridizer at 300.",
            },
            dungeons = {
                { min = 13, max = 18, range = "13-18", name = "Hall of Thanes", items = "Golemheart Stave, Fang of Magmatus, Robes of the Disgraced Thane, Ephemeral Choker" },
                { min = 13, max = 18, range = "13-18", name = "Ragefire Chasm", items = "Trogg Scepter, Robe of Evocation, Crystalline Cuffs" },
                { min = 15, max = 20, range = "15-20", name = "Ruins of Lorderon", items = "Witherbite Bracers, Scepter of the Abandoned, Tuskwrap Belt, Rotmender's Leggings, Rotmender's Treads" },
                { min = 15, max = 25, range = "15-25", name = "Wailing Caverns", items = "Robe of the Moccasin, Slither Cord, Skum's Bucket, Serpent Gloves, Living Root, Slime-encrusted Pads, Feyscale Cloak" },
                { min = 18, max = 23, range = "18-23", name = "The Deadmines", items = "Ogre Loincloth, Buzzer Blade, Lavishly Jeweled Ring, Corsair's Overshirt, Emberstone Staff" },
                { min = 22, max = 30, range = "22-30", name = "Shadowfang Keep", items = "Sorcerer Collar, Worgenbane Talisman, Bloody Apron, Odo's Ley Staff, Girdle of the Blindwatcher, Feline Mantle, Robes of Arugal" },
                { min = 22, max = 30, range = "22-30", name = "The Stockade", items = "Dark Horde Band, Red Wool Cloak, Kam's Walking Stick, Demolition Girdle, Bridgebreaker Bindings" },
                { min = 24, max = 32, range = "24-32", name = "Blackfathom Deeps", items = "Ghamoo-ra's Bind, Naga Battle Gloves, Cursed Murloc Eye, Rod of the Sleepwalker, Gaze Dreamer Pants, Moss Cinch, Glowing Thresher Cape" },
                { min = 24, max = 29, range = "24-29", name = "Excavation Site: Wetlands", items = "Glinteye Slippers, Garb of Florid Feathers, Raptor's Gaze, Ring of Power Regulation" },
            },
        },
        ["Feral Combat"] = {
            campfire = {
                "Leatherworking",
                "To craft yourself gear. The Camp Tent provides a rested experience bonus.Camp Tent is replaced by Tanning Rack at 140 skill and by Sewing Machine at 300.",
                "Skinning",
                "Gather reagents for your Leatherworking, also provides you Moonkin Aura via Camp TentCamp Chair is replaced by Field Guide at 140 skill and by Trapper's Workbench at 300.",
            },
            dungeons = {
                { min = 13, max = 18, range = "13-18", name = "Hall of Thanes", items = "Spiritwraith Drape, Flamefist Grips, Direhammer Leggings" },
                { min = 13, max = 18, range = "13-18", name = "Ragefire Chasm", items = "Subterranean Cape, Cavedweller Bracers, Chasm Walkers" },
                { min = 15, max = 20, range = "15-20", name = "Ruins of Lorderon", items = "Witherbite Bracers, Segmented Spider Leg, Bloodied Chestwraps" },
                { min = 15, max = 25, range = "15-25", name = "Wailing Caverns", items = "Belt of the Fang, Leggings of the Fang, Armor of the Fang, Glowing Lizardscale Cloak, Footpads of the Fang, Deep Fathom Ring, Gloves of the Fang" },
                { min = 18, max = 23, range = "18-23", name = "The Deadmines", items = "Rhahk'Zor's Hammer, Ogre Loincloth, Miner's Cape, Gold-flecked Gloves, Lavishly Jeweled Ring, Smite's Mighty Hammer, First Mate Band, Blackened Defias Belt, Blackened Defias Armor, Cape of the Brotherhood" },
                { min = 22, max = 30, range = "22-30", name = "Shadowfang Keep", items = "Silverlaine's Family Seal, Black Wolf Bracers, Fenrus' Hide, Feline Mantle, Wolfmaster Cape, Worgpelt Leggings" },
                { min = 22, max = 30, range = "22-30", name = "The Stockade", items = "Executioner Mantle, Blackrock Harness, Defias Jailbreakers, Graverobber's Shovel, Boneslicer, Demolition Girdle" },
                { min = 24, max = 32, range = "24-32", name = "Blackfathom Deeps", items = "Naga Battle Gloves, Cursed Murloc Eye, Bands of Serra'kis, Twilight Maul" },
                { min = 24, max = 29, range = "24-29", name = "Excavation Site: Wetlands", items = "Supple Bellyskin Leggings, Garb of Florid Feathers" },
            },
        },
    },
    ["HUNTER"] = {
        ["Beast Mastery (Reccomended)"] = {
            campfire = {
                "Skinning",
                "Great early gold generation either by selling to a vendor or putting on the Auction House.Camp Chair is replaced by Field Guide at 140 Skinning skill and by Trapper's Workbench at 300.",
                "Leatherworking",
                "Enables you to craft yourself powerful equipment as you level and at level 60.Camp Tent is great for leveling; it is replaced by Tanning Rack at 140 Leatherworking skill and by Sewing Machine at 300.",
            },
            dungeons = {
                { min = 13, max = 18, range = "13-18", name = "Hall of Thanes", items = "Spiritwraith Drape, Ephemeral Choker, Flamefist GripsDirehammer Leggings" },
                { min = 13, max = 18, range = "13-18", name = "Ragefire Chasm", items = "Barbaric CrossbowChasm Walkers" },
                { min = 15, max = 20, range = "15-20", name = "Ruins of Lordaeron", items = "Segmented Spider LegWitherbite BracersBloodied Chestwraps" },
                { min = 15, max = 25, range = "15-25", name = "Wailing Caverns", items = "Serpent's Shoulders Leggings of the FangVenomstrikeFootpads of the FangGloves of the Fang Belt of the FangGlowing Lizardscale Cloak" },
                { min = 18, max = 23, range = "18-23", name = "The Deadmines", items = "Buzz SawLavishly Jeweled RingImpaling HarpoonThief's BladeCruel BarbBlackened Defias Armor" },
                { min = 22, max = 30, range = "22-30", name = "Shadowfang Keep", items = "Fenrus' HideWolfmaster CapeBlack Wolf Bracers" },
                { min = 22, max = 30, range = "22-30", name = "The Stockade", items = "Executioner MantleDefias JailbreakersConcealed Hand CrossbowPrison ShankDefias Renegade Ring" },
                { min = 24, max = 32, range = "24-32", name = "Blackfathom Deeps", items = "Naga Heartpiercer" },
                { min = 24, max = 29, range = "24-29", name = "Excavation Site: Wetlands", items = "Garb of Florid FeathersGolemsight Long Gun" },
            },
        },
        ["Survival Melee Fun (40+ only)"] = {
            campfire = {
                "Skinning",
                "Great early gold generation either by selling to a vendor or putting on the Auction House.Camp Chair is replaced by Field Guide at 140 Skinning skill and by Trapper's Workbench at 300.",
                "Leatherworking",
                "Enables you to craft yourself powerful equipment as you level and at level 60.Camp Tent is great for leveling; it is replaced by Tanning Rack at 140 Leatherworking skill and by Sewing Machine at 300.",
            },
            dungeons = {
                { min = 13, max = 18, range = "13-18", name = "Hall of Thanes", items = "Spiritwraith Drape, Ephemeral Choker, Flamefist GripsDirehammer Leggings" },
                { min = 13, max = 18, range = "13-18", name = "Ragefire Chasm", items = "Barbaric CrossbowChasm Walkers" },
                { min = 15, max = 20, range = "15-20", name = "Ruins of Lordaeron", items = "Segmented Spider LegWitherbite BracersBloodied Chestwraps" },
                { min = 15, max = 25, range = "15-25", name = "Wailing Caverns", items = "Serpent's Shoulders Leggings of the FangVenomstrikeFootpads of the FangGloves of the Fang Belt of the FangGlowing Lizardscale Cloak" },
                { min = 18, max = 23, range = "18-23", name = "The Deadmines", items = "Buzz SawLavishly Jeweled RingImpaling HarpoonThief's BladeCruel BarbBlackened Defias Armor" },
                { min = 22, max = 30, range = "22-30", name = "Shadowfang Keep", items = "Fenrus' HideWolfmaster CapeBlack Wolf Bracers" },
                { min = 22, max = 30, range = "22-30", name = "The Stockade", items = "Executioner MantleDefias JailbreakersConcealed Hand CrossbowPrison ShankDefias Renegade Ring" },
                { min = 24, max = 32, range = "24-32", name = "Blackfathom Deeps", items = "Naga Heartpiercer" },
                { min = 24, max = 29, range = "24-29", name = "Excavation Site: Wetlands", items = "Garb of Florid FeathersGolemsight Long Gun" },
            },
        },
    },
    ["MAGE"] = {
        ["Frost"] = {
            campfire = {
                "Skinning",
                "For early levels it can be worth to pickup skinning and vendor all the rewards for some early money. Swap to Tailoring at level 10.",
                "Tailoring",
                "For Bags, easily craftable gear and Divine Spirit buff via Faction Banner.Faction Banner is replaced by Spinning Wheel at 140 Tailoring skill and by Loom at 300.",
                "Enchanting",
                "For an easy access to Wands in addition to increasing your Armor and Stats with Enchanted Lute.At 140 Enchanting, the Enchanted Lute is replaced by Arcane Salvager and by Arcane Forge at 300.",
            },
            dungeons = {
                { min = 13, max = 18, range = "13-18", name = "Hall of Thanes", items = "Golemheart Stave, Ephemeral Choker, Robes of the Disgraced Thane" },
                { min = 13, max = 18, range = "13-18", name = "Ragefire Chasm", items = "Robe of Evocation, Crystalline Cuffs." },
                { min = 15, max = 20, range = "15-20", name = "Ruins of Lordaeron", items = "Tuskwrap Belt, Rotmender's Treads, Coldspire Staff" },
                { min = 15, max = 25, range = "15-25", name = "Wailing Caverns", items = "Snake Eye Kaleidoscope, Serpent Gloves, Firebelcher" },
                { min = 18, max = 23, range = "18-23", name = "The Deadmines", items = "Ogre Loincloth, Buzzer Blade, Lavishly Jeweled Ring, Cookie's Stirring Rod, Emberstone Staff" },
                { min = 22, max = 30, range = "22-30", name = "Shadowfang Keep", items = "Sorcerer Collar, Blade of Silverlaine, Belt of Arugal, Robes of Arugal" },
                { min = 22, max = 30, range = "22-30", name = "The Stockade", items = "Dark Horde Band, Debt Collector, Kam's Walking Stick" },
                { min = 24, max = 32, range = "24-32", name = "Blackfathom Deeps", items = "Ghamoo-ra's Bind, Cursed Murloc Eye, Rod of the Sleepwalker, Gaze Dreamer Pants" },
                { min = 24, max = 29, range = "24-29", name = "Excavation Site: Wetlands", items = "Glinteye Slippers, Raptor's Gaze, Ring of Power Regulation" },
            },
        },
        ["Fire"] = {
            campfire = {
                "Skinning",
                "For early levels it can be worth to pickup skinning and vendor all the rewards for some early money. Swap to Tailoring at level 10.",
                "Tailoring",
                "For Bags, easily craftable gear and Divine Spirit buff via Faction Banner.Faction Banner is replaced by Spinning Wheel at 140 Tailoring skill and by Loom at 300.",
                "Enchanting",
                "For an easy access to Wands in addition to increasing your Armor and Stats with Enchanted Lute.At 140 Enchanting, the Enchanted Lute is replaced by Arcane Salvager and by Arcane Forge at 300.",
            },
            dungeons = {
                { min = 13, max = 18, range = "13-18", name = "Hall of Thanes", items = "Golemheart Stave, Ephemeral Choker, Robes of the Disgraced Thane" },
                { min = 13, max = 18, range = "13-18", name = "Ragefire Chasm", items = "Robe of Evocation, Crystalline Cuffs." },
                { min = 15, max = 20, range = "15-20", name = "Ruins of Lordaeron", items = "Tuskwrap Belt, Rotmender's Treads, Coldspire Staff" },
                { min = 15, max = 25, range = "15-25", name = "Wailing Caverns", items = "Snake Eye Kaleidoscope, Serpent Gloves, Firebelcher" },
                { min = 18, max = 23, range = "18-23", name = "The Deadmines", items = "Ogre Loincloth, Buzzer Blade, Lavishly Jeweled Ring, Cookie's Stirring Rod, Emberstone Staff" },
                { min = 22, max = 30, range = "22-30", name = "Shadowfang Keep", items = "Sorcerer Collar, Blade of Silverlaine, Belt of Arugal, Robes of Arugal" },
                { min = 22, max = 30, range = "22-30", name = "The Stockade", items = "Dark Horde Band, Debt Collector, Kam's Walking Stick" },
                { min = 24, max = 32, range = "24-32", name = "Blackfathom Deeps", items = "Ghamoo-ra's Bind, Cursed Murloc Eye, Rod of the Sleepwalker, Gaze Dreamer Pants" },
                { min = 24, max = 29, range = "24-29", name = "Excavation Site: Wetlands", items = "Glinteye Slippers, Raptor's Gaze, Ring of Power Regulation" },
            },
        },
        ["Arcane"] = {
            campfire = {
                "Skinning",
                "For early levels it can be worth to pickup skinning and vendor all the rewards for some early money. Swap to Tailoring at level 10.",
                "Tailoring",
                "For Bags, easily craftable gear and Divine Spirit buff via Faction Banner.Faction Banner is replaced by Spinning Wheel at 140 Tailoring skill and by Loom at 300.",
                "Enchanting",
                "For an easy access to Wands in addition to increasing your Armor and Stats with Enchanted Lute.At 140 Enchanting, the Enchanted Lute is replaced by Arcane Salvager and by Arcane Forge at 300.",
            },
            dungeons = {
                { min = 13, max = 18, range = "13-18", name = "Hall of Thanes", items = "Golemheart Stave, Ephemeral Choker, Robes of the Disgraced Thane" },
                { min = 13, max = 18, range = "13-18", name = "Ragefire Chasm", items = "Robe of Evocation, Crystalline Cuffs." },
                { min = 15, max = 20, range = "15-20", name = "Ruins of Lordaeron", items = "Tuskwrap Belt, Rotmender's Treads, Coldspire Staff" },
                { min = 15, max = 25, range = "15-25", name = "Wailing Caverns", items = "Snake Eye Kaleidoscope, Serpent Gloves, Firebelcher" },
                { min = 18, max = 23, range = "18-23", name = "The Deadmines", items = "Ogre Loincloth, Buzzer Blade, Lavishly Jeweled Ring, Cookie's Stirring Rod, Emberstone Staff" },
                { min = 22, max = 30, range = "22-30", name = "Shadowfang Keep", items = "Sorcerer Collar, Blade of Silverlaine, Belt of Arugal, Robes of Arugal" },
                { min = 22, max = 30, range = "22-30", name = "The Stockade", items = "Dark Horde Band, Debt Collector, Kam's Walking Stick" },
                { min = 24, max = 32, range = "24-32", name = "Blackfathom Deeps", items = "Ghamoo-ra's Bind, Cursed Murloc Eye, Rod of the Sleepwalker, Gaze Dreamer Pants" },
                { min = 24, max = 29, range = "24-29", name = "Excavation Site: Wetlands", items = "Glinteye Slippers, Raptor's Gaze, Ring of Power Regulation" },
            },
        },
    },
    ["PALADIN"] = {
        ["Retribution"] = {
            campfire = {
                "Blacksmithing",
                "Craft gear upgrades and get the Strength of Earth Totem buff via Sharpening Wheel.Sharpening Wheel is replaced by Anvil at skill 140 and by Master Forge at skill 300.",
                "Enchanting",
                "Very useful for disenchanting old gear and non-upgrade gear you find while leveling and turning it into dust as well as additional armor via Enchanted Lute.Enchanted Lute is replaced by Arcane Salvager at skill 140 and by Arcane Forge at skill 300.",
            },
            dungeons = {
                { min = 13, max = 18, range = "13-18", name = "Hall of Thanes", items = "Treads of the Protector Golem, Kindlegem Girdle, Golemguard Chest" },
                { min = 13, max = 18, range = "13-18", name = "Ragefire Chasm", items = "Subterranean Cape, Cavedweller Bracers" },
                { min = 15, max = 20, range = "15-20", name = "Ruins of Lordaeron", items = "Abomination Bones, Atrophic Girdle, Grip of Fear, Bonerust Leggings, Vilewalkers, Corpse Chopper" },
                { min = 15, max = 25, range = "15-25", name = "Wailing Caverns", items = "Mutant Scale Breastplate" },
                { min = 18, max = 23, range = "18-23", name = "The Deadmines", items = "Rockslicer, Miner's Cape, Cape of the Brotherhood, First Mate Band" },
                { min = 22, max = 30, range = "22-30", name = "Shadowfang Keep", items = "Silverlaine's Family Seal, Arced War Axe, Half-Eaten Boots, Wolfmaster Cape, Phantom Armor" },
                { min = 22, max = 30, range = "22-30", name = "The Stockade", items = "Ogre Grips, Graverobber's Shovel, Jimmied Handcuffs" },
                { min = 24, max = 32, range = "24-32", name = "Blackfathom Deeps", items = "Algae Fists, Bands of Serra'kis" },
                { min = 24, max = 29, range = "24-29", name = "Excavation Site: Wetlands", items = "Supple Bellyskin Leggings, Raptorclaw Greaves, Saltscale Girdle, Reliquary Mantle" },
            },
        },
        ["Protection"] = {
            campfire = {
                "Blacksmithing",
                "Craft gear upgrades and get the Strength of Earth Totem buff via Sharpening Wheel.Sharpening Wheel is replaced by Anvil at skill 140 and by Master Forge at skill 300.",
                "Enchanting",
                "Very useful for disenchanting old gear and non-upgrade gear you find while leveling and turning it into dust as well as additional armor via Enchanted Lute.Enchanted Lute is replaced by Arcane Salvager at skill 140 and by Arcane Forge at skill 300.",
            },
            dungeons = {
                { min = 13, max = 18, range = "13-18", name = "Hall of Thanes", items = "Treads of the Protector Golem, Kindlegem Girdle, Golemguard Chest, Durgen's Crescent Axe" },
                { min = 13, max = 18, range = "13-18", name = "Ragefire Chasm", items = "Subterranean Cape, Cavedweller Bracers" },
                { min = 15, max = 20, range = "15-20", name = "Ruins of Lordaeron", items = "Abomination Bones, Atrophic Girdle, Grip of Fear, Bonerust Leggings, Vilewalkers, Corpse Chopper, Mirror of Rath'mael" },
                { min = 15, max = 25, range = "15-25", name = "Wailing Caverns", items = "Mutant Scale Breastplate, Kresh's Back, Worn Turtle Shell Shield," },
                { min = 18, max = 23, range = "18-23", name = "The Deadmines", items = "Rockslicer, Miner's Cape, Cape of the Brotherhood, Gold-plated Buckler, First Mate Band" },
                { min = 22, max = 30, range = "22-30", name = "Shadowfang Keep", items = "Silverlaine's Family Seal, Arced War Axe, Half-Eaten Boots, Wolfmaster Cape, Phantom Armor, Butcher's Slicer, Baron's Scepter, Commander's Crest" },
                { min = 22, max = 30, range = "22-30", name = "The Stockade", items = "Ogre Grips, Graverobber's Shovel, Jimmied Handcuffs, Hamhock's Cleaver" },
                { min = 24, max = 32, range = "24-32", name = "Blackfathom Deeps", items = "Algae Fists, Bands of Serra'kis, Darkwater Talwar" },
                { min = 24, max = 29, range = "24-29", name = "Excavation Site: Wetlands", items = "Supple Bellyskin Leggings, Raptorclaw Greaves, Saltscale Girdle, Reliquary Mantle" },
            },
        },
        ["Holy"] = {
            campfire = {
                "Blacksmithing",
                "Craft gear upgrades and get the Strength of Earth Totem buff via Sharpening Wheel.Sharpening Wheel is replaced by Anvil at skill 140 and by Master Forge at skill 300.Despite the blacksmithing buff not being as good for Holy as it is for the other specs available to Paladin its still recommended due to being able to craft your own gear upgrades.",
                "Enchanting",
                "Very useful for disenchanting old gear and non-upgrade gear you find while leveling and turning it into dust as well as additional armor via Enchanted Lute.Enchanted Lute is replaced by Arcane Salvager at skill 140 and by Arcane Forge at skill 300.",
            },
            dungeons = {
                { min = 13, max = 18, range = "13-18", name = "Hall of Thanes", items = "Ephemeral Choker, Aetherwisp Bracers, Robes of the Disgraced Thane" },
                { min = 13, max = 18, range = "13-18", name = "Ragefire Chasm", items = "Trogg Scepter, Robe of Evocation, Crystalline Cuffs" },
                { min = 15, max = 20, range = "15-20", name = "Ruins of Lordaeron", items = "Witherbite Bracers, Tuskwrap Belt, Grip of Fear, Scepter of the Abandoned, Phantom Armor, Haunting Blade, Rotmender's Treads" },
                { min = 15, max = 25, range = "15-25", name = "Wailing Caverns", items = "Snake Eye Kaleidoscope, Robe of the Moccasin, Armor of the Fang, Slither Cord, Skum's Bucket, Serpent Gloves, Seedcloud Buckler, Slime-encrusted Pads, Feyscale Cloak" },
                { min = 18, max = 23, range = "18-23", name = "The Deadmines", items = "Ogre Loincloth, Rhahk'Zor's Hammer, Taskmaster Axe, Lavishly Jeweled Ring, Smelting Pants, Lookie's Spyglass, Corsair's Overshirt" },
                { min = 22, max = 30, range = "22-30", name = "Shadowfang Keep", items = "Sorcerer Collar, Bloody Apron, Worgenbane Talisman, Blade of Silverlaine, Girdle of the Blindwatcher, Feline Mantle, Robes of Arugal, Belt of Arugal, Haunting Blade" },
                { min = 22, max = 30, range = "22-30", name = "The Stockade", items = "Repurposed Rack, Dark Horde Band, Red Wool Cloak, Debt Collector, Bridgebreaker Bindings, Demolition Girdle" },
                { min = 24, max = 32, range = "24-32", name = "Blackfathom Deeps", items = "Ghamoo-ra's Bind, Naga Battle Gloves, Reef Axe, Gaze Dreamer Pants, Glowing Thresher Cape, Leech Pants, Moss Cinch" },
                { min = 24, max = 29, range = "24-29", name = "Excavation Site: Wetlands", items = "Saltscale Girdle, Glinteye Slippers, Raptor's Gaze, Ring of Power Regulation" },
            },
        },
    },
    ["PRIEST"] = {
        ["Level 1-39"] = {
            campfire = {
                "Tailoring",
                "For Bags and easily craftable gear, some of which are very powerful Bind on Pickup items.",
                "Enchanting",
                "For an easy access to Wands in addition to increasing your Armor and Stats with Enchanted Lute.Enchanted Lute is replaced by Arcane Salvager at 140 Enchanting skill and by Arcane Forge at 300.",
            },
            dungeons = {
                { min = 13, max = 18, range = "13-18", name = "Hall of Thanes", items = "Fang of Magmatus, Ephemeral Choker, Robes of the Disgraced Thane" },
                { min = 13, max = 18, range = "13-18", name = "Ragefire Chasm", items = "Robe of Evocation, Crystalline Cuffs" },
                { min = 15, max = 20, range = "15-20", name = "Ruins of Lordaeron", items = "Leftover Abomination Skin, Tuskwrap Belt, Rotmender's Treads" },
                { min = 15, max = 25, range = "15-25", name = "Wailing Caverns", items = "Snake Eye Kaleidoscope, Serpent Gloves, Firebelcher, Robe of the Moccasin" },
                { min = 18, max = 23, range = "18-23", name = "The Deadmines", items = "Ogre Loincloth, Buzzer Blade, Lavishly Jeweled Ring, Cookie's Stirring Rod, Emberstone Staff, Corsair's Overshirt" },
                { min = 22, max = 30, range = "22-30", name = "Shadowfang Keep", items = "Sorcerer Collar, Belt of Arugal, Robes of Arugal, Odo's Ley Staff" },
                { min = 22, max = 30, range = "22-30", name = "The Stockade", items = "Dark Horde Band, Kam's Walking Stick, Red Wool Cloak" },
                { min = 24, max = 32, range = "24-32", name = "Blackfathom Deeps", items = "Ghamoo-ra's Bind, Cursed Murloc Eye, Rod of the Sleepwalker, Gaze Dreamer Pants, Glowing Thresher Cape" },
                { min = 24, max = 29, range = "24-29", name = "Excavation Site: Wetlands", items = "Glinteye Slippers, Raptor's Gaze, Ring of Power Regulation" },
            },
        },
        ["Level 40+ Shadow"] = {
            campfire = {
                "Tailoring",
                "For Bags and easily craftable gear, some of which are very powerful Bind on Pickup items.",
                "Enchanting",
                "For an easy access to Wands in addition to increasing your Armor and Stats with Enchanted Lute.Enchanted Lute is replaced by Arcane Salvager at 140 Enchanting skill and by Arcane Forge at 300.",
            },
            dungeons = {
                { min = 13, max = 18, range = "13-18", name = "Hall of Thanes", items = "Fang of Magmatus, Ephemeral Choker, Robes of the Disgraced Thane" },
                { min = 13, max = 18, range = "13-18", name = "Ragefire Chasm", items = "Robe of Evocation, Crystalline Cuffs" },
                { min = 15, max = 20, range = "15-20", name = "Ruins of Lordaeron", items = "Leftover Abomination Skin, Tuskwrap Belt, Rotmender's Treads" },
                { min = 15, max = 25, range = "15-25", name = "Wailing Caverns", items = "Snake Eye Kaleidoscope, Serpent Gloves, Firebelcher, Robe of the Moccasin" },
                { min = 18, max = 23, range = "18-23", name = "The Deadmines", items = "Ogre Loincloth, Buzzer Blade, Lavishly Jeweled Ring, Cookie's Stirring Rod, Emberstone Staff, Corsair's Overshirt" },
                { min = 22, max = 30, range = "22-30", name = "Shadowfang Keep", items = "Sorcerer Collar, Belt of Arugal, Robes of Arugal, Odo's Ley Staff" },
                { min = 22, max = 30, range = "22-30", name = "The Stockade", items = "Dark Horde Band, Debt Collector, Kam's Walking Stick, Red Wool Cloak" },
                { min = 24, max = 32, range = "24-32", name = "Blackfathom Deeps", items = "Ghamoo-ra's Bind, Cursed Murloc Eye, Rod of the Sleepwalker, Gaze Dreamer Pants, Glowing Thresher Cape" },
                { min = 24, max = 29, range = "24-29", name = "Excavation Site: Wetlands", items = "Glinteye Slippers, Raptor's Gaze, Ring of Power Regulation" },
            },
        },
        ["Level 40 + Healer"] = {
            campfire = {
                "Tailoring",
                "For Bags and easily craftable gear, some of which are very powerful Bind on Pickup items.",
                "Enchanting",
                "For an easy access to Wands in addition to increasing your Armor and Stats with Enchanted Lute.Enchanted Lute is replaced by Arcane Salvager at 140 Enchanting skill and by Arcane Forge at 300.",
            },
            dungeons = {
                { min = 13, max = 18, range = "13-18", name = "Hall of Thanes", items = "Fang of Magmatus, Ephemeral Choker, Robes of the Disgraced Thane" },
                { min = 13, max = 18, range = "13-18", name = "Ragefire Chasm", items = "Robe of Evocation, Crystalline Cuffs" },
                { min = 15, max = 20, range = "15-20", name = "Ruins of Lordaeron", items = "Leftover Abomination Skin, Tuskwrap Belt, Rotmender's Treads" },
                { min = 15, max = 25, range = "15-25", name = "Wailing Caverns", items = "Snake Eye Kaleidoscope, Serpent Gloves, Firebelcher, Robe of the Moccasin" },
                { min = 18, max = 23, range = "18-23", name = "The Deadmines", items = "Ogre Loincloth, Buzzer Blade, Lavishly Jeweled Ring, Cookie's Stirring Rod, Emberstone Staff, Corsair's Overshirt" },
                { min = 22, max = 30, range = "22-30", name = "Shadowfang Keep", items = "Sorcerer Collar, Belt of Arugal, Robes of Arugal, Odo's Ley Staff" },
                { min = 22, max = 30, range = "22-30", name = "The Stockade", items = "Dark Horde Band, Debt Collector, Kam's Walking Stick, Red Wool Cloak" },
                { min = 24, max = 32, range = "24-32", name = "Blackfathom Deeps", items = "Ghamoo-ra's Bind, Cursed Murloc Eye, Rod of the Sleepwalker, Gaze Dreamer Pants, Glowing Thresher Cape" },
                { min = 24, max = 29, range = "24-29", name = "Excavation Site: Wetlands", items = "Glinteye Slippers, Raptor's Gaze, Ring of Power Regulation" },
            },
        },
    },
    ["ROGUE"] = {
        ["Combat"] = {
            campfire = {
            },
            dungeons = {
                { min = 13, max = 18, range = "13-18", name = "Hall of Thanes", items = "Flamefist Grips, Direhammer Leggings, Durgen's Crescent Axe" },
                { min = 13, max = 18, range = "13-18", name = "Ragefire Chasm", items = "Cursed Felblade, Chanting Blade, Bone Knuckles, Subterranean Cape" },
                { min = 15, max = 20, range = "15-20", name = "Ruins of Lordaeron", items = "Meathook Slicer, Witherbite Bracers, Vileblood Scimitar" },
                { min = 15, max = 25, range = "15-25", name = "Wailing Caverns", items = "Embrace of the Viper set, Snake Eye Kaleidoscope, Tail Spike" },
                { min = 18, max = 23, range = "18-23", name = "The Deadmines", items = "Miner's Cape, Thief's Blade, Cruel Barb, Blackened Defias Belt" },
                { min = 22, max = 30, range = "22-30", name = "Shadowfang Keep", items = "Butcher's Cleaver, Black Wolf Bracers, Worgpelt Leggings, Meteor Shard" },
                { min = 22, max = 30, range = "22-30", name = "The Stockade", items = "Blackrock Harness, Prison Shank, Hamhock's Cleaver" },
                { min = 24, max = 32, range = "24-32", name = "Blackfathom Deeps", items = "Bands of Serra'kis, Bite of Serra'kis" },
                { min = 24, max = 29, range = "24-29", name = "Excavation Site: Wetlands", items = "Garb of Florid Feathers, Supple Bellyskin Leggings" },
            },
        },
        ["Subtlety 30+"] = {
            campfire = {
            },
            dungeons = {
                { min = 13, max = 18, range = "13-18", name = "Hall of Thanes", items = "Flamefist Grips, Direhammer Leggings, Durgen's Crescent Axe" },
                { min = 13, max = 18, range = "13-18", name = "Ragefire Chasm", items = "Cursed Felblade, Chanting Blade, Bone Knuckles, Subterranean Cape" },
                { min = 15, max = 20, range = "15-20", name = "Ruins of Lordaeron", items = "Meathook Slicer, Witherbite Bracers, Vileblood Scimitar" },
                { min = 15, max = 25, range = "15-25", name = "Wailing Caverns", items = "Embrace of the Viper set, Snake Eye Kaleidoscope, Tail Spike" },
                { min = 18, max = 23, range = "18-23", name = "The Deadmines", items = "Miner's Cape, Thief's Blade, Cruel Barb, Blackened Defias Belt" },
                { min = 22, max = 30, range = "22-30", name = "Shadowfang Keep", items = "Butcher's Cleaver, Black Wolf Bracers, Worgpelt Leggings, Meteor Shard" },
                { min = 22, max = 30, range = "22-30", name = "The Stockade", items = "Blackrock Harness, Prison Shank, Hamhock's Cleaver" },
                { min = 24, max = 32, range = "24-32", name = "Blackfathom Deeps", items = "Bands of Serra'kis, Bite of Serra'kis" },
                { min = 24, max = 29, range = "24-29", name = "Excavation Site: Wetlands", items = "Garb of Florid Feathers, Supple Bellyskin Leggings" },
            },
        },
        ["Assassination 40+"] = {
            campfire = {
            },
            dungeons = {
                { min = 13, max = 18, range = "13-18", name = "Hall of Thanes", items = "Flamefist Grips, Direhammer Leggings, Durgen's Crescent Axe" },
                { min = 13, max = 18, range = "13-18", name = "Ragefire Chasm", items = "Cursed Felblade, Chanting Blade, Bone Knuckles, Subterranean Cape" },
                { min = 15, max = 20, range = "15-20", name = "Ruins of Lordaeron", items = "Meathook Slicer, Witherbite Bracers, Vileblood Scimitar" },
                { min = 15, max = 25, range = "15-25", name = "Wailing Caverns", items = "Embrace of the Viper set, Snake Eye Kaleidoscope, Tail Spike" },
                { min = 18, max = 23, range = "18-23", name = "The Deadmines", items = "Miner's Cape, Thief's Blade, Cruel Barb, Blackened Defias Belt" },
                { min = 22, max = 30, range = "22-30", name = "Shadowfang Keep", items = "Butcher's Cleaver, Black Wolf Bracers, Worgpelt Leggings, Meteor Shard" },
                { min = 22, max = 30, range = "22-30", name = "The Stockade", items = "Blackrock Harness, Prison Shank, Hamhock's Cleaver" },
                { min = 24, max = 32, range = "24-32", name = "Blackfathom Deeps", items = "Bands of Serra'kis, Bite of Serra'kis" },
                { min = 24, max = 29, range = "24-29", name = "Excavation Site: Wetlands", items = "Garb of Florid Feathers, Supple Bellyskin Leggings" },
            },
        },
    },
    ["SHAMAN"] = {
        ["Enhancement"] = {
            campfire = {
                "Leatherworking",
                "Provides you with well-statted items like Totemic Leather Belt and Totemic Leather Gloves that are not replaced for many levels.Camp Tent allows you easy access to 5% Rested Experience every hour.",
                "Skinning",
                "Provides you with mats to craft Leatherworking gear and supplies you with raw gold if needed. Camp Chair is one of your best buffs and allows your Campfire to always have it.",
                "Mining",
                "A great buff provided that you are not playing with a Paladin.",
            },
            dungeons = {
                { min = 13, max = 18, range = "13-18", name = "Hall of Thanes", items = "Ironforge Greathammer (Quest)" },
                { min = 13, max = 18, range = "13-18", name = "Ragefire Chasm", items = "Subterranean Cape, Chasm Walkers, Axe of Orgrimmar (Quest)" },
                { min = 15, max = 20, range = "15-20", name = "Ruins of Lordaeron", items = "Witherbite Bracers, Forsaken Greataxe (Quest)" },
                { min = 15, max = 25, range = "15-25", name = "Wailing Caverns", items = "Snake Eye Kaleidoscope, Leggings of the Fang,Armor of the Fang, Gloves of the Fang, Hammerbone (Quest)" },
                { min = 18, max = 23, range = "18-23", name = "The Deadmines", items = "Rockslicer, Ogre Loincloth, Miner's Cape,Smite's Mighty Hammer, First Mate Band, Blackened Defias Belt, Blackened Defias Armor, Blackened Defias Leggings" },
                { min = 22, max = 30, range = "22-30", name = "Shadowfang Keep", items = "Silverlaine's Family Seal, Arced War Axe, Black Wolf Bracers,Girdle of the Blindwatcher, Worgpelt Leggings, Seal of Sylvanas (Quest)" },
                { min = 22, max = 30, range = "22-30", name = "The Stockade", items = "Executioner Mantle, Blackrock Harness, Dark Horde Band, Graverobber's Shovel, Demolition Girdle, Headbasher (Quest)" },
                { min = 24, max = 32, range = "24-32", name = "Blackfathom Deeps", items = "Naga Battle Gloves, Bands of Serra'kis, Moss Cinch,Cultist's Armguards (Quest), Dreamer's Chestguard (Quest)" },
                { min = 24, max = 29, range = "24-29", name = "Excavation Site: Wetlands", items = "Supple Bellyskin Leggings, Ring of Power Regulation, Heavehammer (Quest)" },
            },
        },
        ["Elemental"] = {
            campfire = {
                "Leatherworking",
                "Provides you with well-statted items like Totemic Leather Belt and Totemic Leather Gloves that are not replaced for many levels.Camp Tent allows you easy access to 5% Rested Experience every hour.",
                "Skinning",
                "Provides you with mats to craft Leatherworking gear and supplies you with raw gold if needed. Camp Chair is one of your best buffs and allows your Campfire to always have it.",
                "Alchemy",
                "Mana Well greatly helps your mana regeneration while leveling.",
            },
            dungeons = {
                { min = 13, max = 18, range = "13-18", name = "Hall of Thanes", items = "Ephemeral Choker, Aetherwisp Bracers, Golemheart Stave, Robes of the Disgraced Thane" },
                { min = 13, max = 18, range = "13-18", name = "Ragefire Chasm", items = "Crystalline Cuffs, Robe of Evocation, Staff of Orgrimmar (Quest)" },
                { min = 15, max = 20, range = "15-20", name = "Ruins of Lordaeron", items = "Witherbite Bracers, Tuskwrap Belt, Gnarled Necromancer's Staff (Quest)" },
                { min = 15, max = 25, range = "15-25", name = "Wailing Caverns", items = "Snake Eye Kaleidoscope, Serpent Gloves, Feyscale Cloak, Crescent Staff (Quest)" },
                { min = 18, max = 23, range = "18-23", name = "The Deadmines", items = "Lavishly Jeweled Ring, Emberstone Staff" },
                { min = 22, max = 30, range = "22-30", name = "Shadowfang Keep", items = "Sorcerer Collar, Worgenbane Talisman, Girdle of the Blindwatcher, Feline Mantle, Belt of Arugal" },
                { min = 22, max = 30, range = "22-30", name = "The Stockade", items = "Dark Horde Band, Kam's Walking Stick, Demolition Girdle" },
                { min = 24, max = 32, range = "24-32", name = "Blackfathom Deeps", items = "Ghamoo-ra's Bind, Rod of the Sleepwalker, Gaze Dreamer Pants, Moss Cinch" },
                { min = 24, max = 29, range = "24-29", name = "Excavation Site: Wetlands", items = "Glinteye Slippers, Reliquary Mantle, Ring of Power Regulation" },
            },
        },
        ["Restoration"] = {
            campfire = {
                "Leatherworking",
                "Provides you with well-statted items like Totemic Leather Belt and Totemic Leather Gloves that are not replaced for many levels.Camp Tent allows you easy access to 5% Rested Experience every hour.",
                "Skinning",
                "Provides you with mats to craft Leatherworking gear and supplies you with raw gold if needed. Camp Chair is one of your best buffs and allows your Campfire to always have it.",
                "Alchemy",
                "Mana Well greatly helps your mana regeneration while leveling.",
            },
            dungeons = {
                { min = 13, max = 18, range = "13-18", name = "Hall of Thanes", items = "Ephemeral Choker, Aetherwisp Bracers, Golemheart Stave,Robes of the Disgraced Thane" },
                { min = 13, max = 18, range = "13-18", name = "Ragefire Chasm", items = "Crystalline Cuffs, Robe of Evocation, Staff of Orgrimmar (Quest)" },
                { min = 15, max = 20, range = "15-20", name = "Ruins of Lordaeron", items = "Witherbite Bracers, Tuskwrap Belt, Rotmender's Treads,Gnarled Necromancer's Staff (Quest)" },
                { min = 15, max = 25, range = "15-25", name = "Wailing Caverns", items = "Snake Eye Kaleidoscope, Robe of the Moccasin, Serpent Gloves, Feyscale Cloak, Living Root" },
                { min = 18, max = 23, range = "18-23", name = "The Deadmines", items = "Ogre Loincloth, Taskmaster Axe, Lavishly Jeweled Ring,Corsair's Overshirt, Staff of Westfall (Quest)" },
                { min = 22, max = 30, range = "22-30", name = "Shadowfang Keep", items = "Sorcerer Collar, Bloody Apron, Worgenbane Talisman, Odo's Ley Staff, Girdle of the Blindwatcher, Feline Mantle,Belt of Arugal, Robes of Arugal" },
                { min = 22, max = 30, range = "22-30", name = "The Stockade", items = "Dark Horde Band, Kam's Walking Stick, Demolition Girdle" },
                { min = 24, max = 32, range = "24-32", name = "Blackfathom Deeps", items = "Ghamoo-ra's Bind, Naga Battle Gloves, Rod of the Sleepwalker, Gaze Dreamer Pants, Glowing Thresher Cape, Moss Cinch, Leech Pants" },
                { min = 24, max = 29, range = "24-29", name = "Excavation Site: Wetlands", items = "Glinteye Slippers, Reliquary Mantle, Ring of Power Regulation,Healer's Staff (Quest)" },
            },
        },
    },
    ["WARLOCK"] = {
        ["Drain Life Affliction"] = {
            campfire = {
                "Tailoring",
                "For Bags, easy craftable gear while also providing you with Divine Spirit via Faction Banner.Faction Banner is replaced by Spinning Wheel at 140 Tailoring skill and by Loom at 300.",
                "Enchanting",
                "For an easy access to Wands in addition to increasing your Armor and Stats with Enchanted Lute.Enchanted Lute is replaced by Arcane Salvager at 140 Enchanting skill and by Arcane Forge at 300.",
            },
            dungeons = {
                { min = 13, max = 18, range = "13-18", name = "Hall of Thanes", items = "Golemheart Stave, Ephemeral Choker, Robes of the Disgraced Thane" },
                { min = 13, max = 18, range = "13-18", name = "Ragefire Chasm", items = "Robe of Evocation, Crystalline Cuffs." },
                { min = 15, max = 20, range = "15-20", name = "Ruins of Lordaeron", items = "Leftover Abomination Skin, Tuskwrap Belt, Rotmender's Treads," },
                { min = 15, max = 25, range = "15-25", name = "Wailing Caverns", items = "Snake Eye Kaleidoscope, Serpent Gloves, Firebelcher" },
                { min = 18, max = 23, range = "18-23", name = "The Deadmines", items = "Ogre Loincloth, Buzzer Blade, Lavishly Jeweled Ring, Cookie's Stirring Rod, Emberstone Staff" },
                { min = 22, max = 30, range = "22-30", name = "Shadowfang Keep", items = "Sorcerer Collar, Blade of Silverlaine, Belt of Arugal, Robes of Arugal" },
                { min = 22, max = 30, range = "22-30", name = "The Stockade", items = "Dark Horde Band, Debt Collector, Kam's Walking Stick" },
                { min = 24, max = 32, range = "24-32", name = "Blackfathom Deeps", items = "Ghamoo-ra's Bind, Cursed Murloc Eye, Rod of the Sleepwalker, Gaze Dreamer Pants" },
                { min = 24, max = 29, range = "24-29", name = "Excavation Site: Wetlands", items = "Glinteye Slippers, Raptor's Gaze, Ring of Power Regulation" },
            },
        },
        ["Deep Destruction"] = {
            campfire = {
                "Tailoring",
                "For Bags, easily craftable gear and Divine Spirit buff via Faction Banner.Faction Banner is replaced by Spinning Wheel at 140 Tailoring skill and by Loom at 300.",
                "Enchanting",
                "For an easy access to Wands in addition to increasing your Armor and Stats with the Enchanted Lute.At 140 Enchanting, the Enchanted Lute is replaced by Arcane Salvager and by Arcane Forge at 300.",
            },
            dungeons = {
                { min = 13, max = 18, range = "13-18", name = "Hall of Thanes", items = "Golemheart Stave, Ephemeral Choker, Robes of the Disgraced Thane" },
                { min = 13, max = 18, range = "13-18", name = "Ragefire Chasm", items = "Robe of Evocation, Crystalline Cuffs." },
                { min = 15, max = 20, range = "15-20", name = "Ruins of Lordaeron", items = "Leftover Abomination Skin, Tuskwrap Belt, Rotmender's Treads," },
                { min = 15, max = 25, range = "15-25", name = "Wailing Caverns", items = "Snake Eye Kaleidoscope, Serpent Gloves, Firebelcher" },
                { min = 18, max = 23, range = "18-23", name = "The Deadmines", items = "Ogre Loincloth, Buzzer Blade, Lavishly Jeweled Ring, Cookie's Stirring Rod, Emberstone Staff" },
                { min = 22, max = 30, range = "22-30", name = "Shadowfang Keep", items = "Sorcerer Collar, Blade of Silverlaine, Belt of Arugal, Robes of Arugal" },
                { min = 22, max = 30, range = "22-30", name = "The Stockade", items = "Dark Horde Band, Debt Collector, Kam's Walking Stick" },
                { min = 24, max = 32, range = "24-32", name = "Blackfathom Deeps", items = "Ghamoo-ra's Bind, Cursed Murloc Eye, Rod of the Sleepwalker, Gaze Dreamer Pants" },
                { min = 24, max = 29, range = "24-29", name = "Excavation Site: Wetlands", items = "Glinteye Slippers, Raptor's Gaze, Ring of Power Regulation" },
            },
        },
        ["Shadow Demonology"] = {
            campfire = {
                "Tailoring",
                "For Bags, easy craftable gear while also providing you with Divine Spirit via Faction Banner.Faction Banner is replaced by Spinning Wheel at 140 Tailoring skill and by Loom at 300.",
                "Enchanting",
                "For an easy access to Wands in addition to increasing your Armor and Stats with Enchanted Lute.Enchanted Lute is replaced by Arcane Salvager at 140 Enchanting skill and by Arcane Forge at 300.",
            },
            dungeons = {
                { min = 13, max = 18, range = "13-18", name = "Hall of Thanes", items = "Golemheart Stave, Ephemeral Choker, Robes of the Disgraced Thane" },
                { min = 13, max = 18, range = "13-18", name = "Ragefire Chasm", items = "Robe of Evocation, Crystalline Cuffs." },
                { min = 15, max = 20, range = "15-20", name = "Ruins of Lordaeron", items = "Leftover Abomination Skin, Tuskwrap Belt, Rotmender's Treads," },
                { min = 15, max = 25, range = "15-25", name = "Wailing Caverns", items = "Snake Eye Kaleidoscope, Serpent Gloves, Firebelcher" },
                { min = 18, max = 23, range = "18-23", name = "The Deadmines", items = "Ogre Loincloth, Buzzer Blade, Lavishly Jeweled Ring," },
                { min = 22, max = 30, range = "22-30", name = "Shadowfang Keep", items = "Sorcerer Collar, Blade of Silverlaine, Belt of Arugal, Robes of Arugal" },
                { min = 22, max = 30, range = "22-30", name = "The Stockade", items = "Dark Horde Band, Debt Collector, Kam's Walking Stick" },
                { min = 24, max = 32, range = "24-32", name = "Blackfathom Deeps", items = "Ghamoo-ra's Bind, Cursed Murloc Eye, Rod of the Sleepwalker, Gaze Dreamer Pants" },
                { min = 24, max = 29, range = "24-29", name = "Excavation Site: Wetlands", items = "Glinteye Slippers, Raptor's Gaze, Ring of Power Regulation" },
            },
        },
    },
    ["WARRIOR"] = {
        ["Arms"] = {
            campfire = {
                "Blacksmithing",
                "Good to craft usable items and the Sharpening Wheel is a decent buff.",
                "Mining",
                "Good for ore but the buff can be easily replaced by a Blessing of Might.",
                "Skinning",
                "Great buff option and a money making profession.",
            },
            dungeons = {
                { min = 13, max = 18, range = "13-18", name = "Hall of Thanes", items = "Kindlegem Girdle, Treads of the Protector Golem, Golemguard Chest" },
                { min = 13, max = 18, range = "13-18", name = "Ragefire Chasm", items = "Subterranean Cape, Cavedweller Bracers" },
                { min = 15, max = 20, range = "15-20", name = "Ruins of Lordaeron", items = "Abomination Bones, Atrophic Girdle, Bonerust Leggings, Phantom Armor" },
                { min = 17, max = 22, range = "17-22", name = "Shadowfang Keep", items = "Silverlaine's Family Seal, Half-Eaten Boots, Wolfmaster Cape, Phantom Armor" },
                { min = 18, max = 23, range = "18-23", name = "The Deadmines", items = "Miner's Cape, First Mate Band, Cape of the Brotherhood" },
                { min = 18, max = 23, range = "18-23", name = "Wailing Caverns", items = "Cobrahn's Grasp, Mutant Scale Breastplate" },
                { min = 25, max = 30, range = "25-30", name = "City of Dalaran", items = "Refractory Scaleguards" },
                { min = 25, max = 30, range = "25-30", name = "The Stockade", items = "Ogre Grips, Jimmied Handcuffs" },
                { min = 27, max = 32, range = "27-32", name = "Backfathom Deeps", items = "Algae Fists, Treacherous Treads" },
                { min = 27, max = 32, range = "27-32", name = "SM: Graveyard", items = "Polished Skullcap, Ironspine's Eye, Ironspine's Ribcage, Ghostshard Talisman" },
                { min = 29, max = 34, range = "29-34", name = "Gnomeregan", items = "Grubbis Paws" },
                { min = 36, max = 31, range = "36-31", name = "Excavation Site: Wetlands", items = "Supple Bellyskin Leggings, Reliquary Mantle" },
            },
        },
        ["Fury"] = {
            campfire = {
                "Blacksmithing",
                "Good to craft usable items and the Sharpening Wheel is a decent buff.",
                "Mining",
                "Good for ore but the buff can be easily replaced by a Blessing of Might.",
                "Skinning",
                "Great buff option and a money making profession.",
            },
            dungeons = {
                { min = 13, max = 18, range = "13-18", name = "Hall of Thanes", items = "Kindlegem Girdle, Treads of the Protector Golem, Golemguard Chest" },
                { min = 13, max = 18, range = "13-18", name = "Ragefire Chasm", items = "Subterranean Cape, Cavedweller Bracers" },
                { min = 15, max = 20, range = "15-20", name = "Ruins of Lordaeron", items = "Abomination Bones, Atrophic Girdle, Bonerust Leggings, Phantom Armor" },
                { min = 17, max = 22, range = "17-22", name = "Shadowfang Keep", items = "Silverlaine's Family Seal, Half-Eaten Boots, Wolfmaster Cape, Phantom Armor" },
                { min = 18, max = 23, range = "18-23", name = "The Deadmines", items = "Miner's Cape, First Mate Band, Cape of the Brotherhood" },
                { min = 18, max = 23, range = "18-23", name = "Wailing Caverns", items = "Cobrahn's Grasp, Mutant Scale Breastplate" },
                { min = 25, max = 30, range = "25-30", name = "City of Dalaran", items = "Refractory Scaleguards" },
                { min = 25, max = 30, range = "25-30", name = "The Stockade", items = "Ogre Grips, Jimmied Handcuffs" },
                { min = 27, max = 32, range = "27-32", name = "Backfathom Deeps", items = "Algae Fists, Treacherous Treads" },
                { min = 27, max = 32, range = "27-32", name = "SM: Graveyard", items = "Polished Skullcap, Ironspine's Eye, Ironspine's Ribcage, Ghostshard Talisman" },
                { min = 29, max = 34, range = "29-34", name = "Gnomeregan", items = "Grubbis Paws" },
                { min = 36, max = 31, range = "36-31", name = "Excavation Site: Wetlands", items = "Supple Bellyskin Leggings, Reliquary Mantle" },
            },
        },
        ["Protection"] = {
            campfire = {
                "Blacksmithing",
                "Good to craft usable items and the Sharpening Wheel is a decent buff.",
                "Mining",
                "Good for ore but the buff can be easily replaced by a Blessing of Might.",
                "Skinning",
                "Great buff option and a money making profession.",
            },
            dungeons = {
                { min = 13, max = 18, range = "13-18", name = "Hall of Thanes", items = "Kindlegem Girdle, Treads of the Protector Golem, Golemguard Chest" },
                { min = 13, max = 18, range = "13-18", name = "Ragefire Chasm", items = "Subterranean Cape, Cavedweller Bracers" },
                { min = 15, max = 20, range = "15-20", name = "Ruins of Lordaeron", items = "Abomination Bones, Atrophic Girdle, Bonerust Leggings, Phantom Armor" },
                { min = 17, max = 22, range = "17-22", name = "Shadowfang Keep", items = "Silverlaine's Family Seal, Half-Eaten Boots, Wolfmaster Cape, Phantom Armor" },
                { min = 18, max = 23, range = "18-23", name = "The Deadmines", items = "Miner's Cape, First Mate Band, Cape of the Brotherhood" },
                { min = 18, max = 23, range = "18-23", name = "Wailing Caverns", items = "Cobrahn's Grasp, Mutant Scale Breastplate" },
                { min = 25, max = 30, range = "25-30", name = "City of Dalaran", items = "Refractory Scaleguards" },
                { min = 25, max = 30, range = "25-30", name = "The Stockade", items = "Ogre Grips, Jimmied Handcuffs" },
                { min = 27, max = 32, range = "27-32", name = "Backfathom Deeps", items = "Algae Fists, Treacherous Treads" },
                { min = 27, max = 32, range = "27-32", name = "SM: Graveyard", items = "Polished Skullcap, Ironspine's Eye, Ironspine's Ribcage, Ghostshard Talisman" },
                { min = 29, max = 34, range = "29-34", name = "Gnomeregan", items = "Grubbis Paws" },
                { min = 36, max = 31, range = "36-31", name = "Excavation Site: Wetlands", items = "Supple Bellyskin Leggings, Reliquary Mantle" },
            },
        },
    },
}

-- ============================================================
-- SOLO CRAWLER LOOT — OPEN-WORLD QUEST CHASE GEAR (WoW: Forever)
-- No dungeons required! Automatically filtered by player faction & class.
-- ============================================================
NS.OpenWorldGear = {
    -- Universal must-have WoW: Forever solo open-world items (all classes)
    ALL = {
        { min = 18, max = 26, range = "18-26", faction = "Alliance", zone = "Duskwood",       quest = "Dead Night Watch Guard (/target Night Watch Guard)", item = "The Night Watchman's Torch (Utility / Light Source)" },
        { min = 22, max = 28, range = "22-28", faction = "Alliance", zone = "Ashenvale",      quest = "Velene Starstrike (Silverwind Refuge)",              item = "Light of Elune (10s Invulnerability Panic Button!)" },
        { min = 23, max = 30, range = "23-30", faction = "Horde",    zone = "Mulgore",        quest = "Muln Earthfury (NW Mulgore)",                        item = "Transformative Cocoon (Top Horde Solo Utility)" },
        { min = 22, max = 30, range = "22-30", faction = "Alliance", zone = "Stormwind",      quest = "The Attack! / Stormwind Chain",                      item = "Seal of Wrynn (Strong All-Stats Ring)" },
        { min = 22, max = 30, range = "22-30", faction = "Horde",    zone = "Silverpine",     quest = "Arugal Must Die / Undercity Chain",                  item = "Seal of Sylvanas (Strong All-Stats Ring)" },
        { min = 38, max = 45, range = "38-45", faction = "Both",     zone = "Badlands",       quest = "This Is Going to Be Hard (Lotwil Veriatus)",         item = "Nifty Stopwatch (+40% Run Speed Trinket!) & Mirage Mirror" },
        { min = 43, max = 49, range = "43-49", faction = "Both",     zone = "Tanaris",        quest = "Chief Engineer Bilgewhizzle (Gadgetzan)",            item = "Mason's Fraternity Ring (Strong Mid-Game Ring)" },
        { min = 48, max = 54, range = "48-54", faction = "Horde",    zone = "Hinterlands",    quest = "Job Opening: Guard Captain (Revantusk Village)",     item = "Rune of the Guard Captain (Pre-Raid BiS Trinket!)" },
        { min = 48, max = 54, range = "48-54", faction = "Alliance", zone = "Hinterlands",    quest = "Aerie Peak Elite / Troll Chains",                    item = "Hinterlands Solo Trinket & Ring Upgrades" },
        { min = 50, max = 56, range = "50-56", faction = "Both",     zone = "Un'Goro Crater", quest = "It's a Secret to Everybody (Linken's Chain)",        item = "Linken's Boomerang (Stun/Disarm Trinket) & Spirit of Aquementas" },
        { min = 50, max = 55, range = "50-55", faction = "Both",     zone = "Class Trainer",  quest = "Level 50 Class Quest Chain",                         item = "Spec-Tailored Level 50 Class Quest Reward (High Priority!)" },
        { min = 55, max = 60, range = "55-60", faction = "Both",     zone = "Mount Hyjal",    quest = "Sebelia (Mount Hyjal — WoW: Forever)",               item = "Hyjal Postal Clasp & Satchel (Endgame Solo Utility/Bag!)" },
        { min = 56, max = 60, range = "56-60", faction = "Both",     zone = "E. Plaguelands", quest = "In Dreams (Tirion Fordring Chain)",                  item = "Mark of Fordring (Melee BiS Neck) / Fordring's Seal (Healer Ring)" },
        { min = 56, max = 60, range = "56-60", faction = "Both",     zone = "E. Plaguelands", quest = "The Battle of Darrowshire",                          item = "Darrowspike (Caster) / Legplates of the Chromatic Defier" },
    },

    -- Class-specific open-world solo quest & crafted chase upgrades
    WARLOCK = {
        { min = 5,  max = 15, range = "5-15",  faction = "Both",     zone = "AH / Enchanting", quest = "Crafted / Auction House (Huge Solo Power Spike)",   item = "Lesser Magic Wand (Lvl 5) -> Greater Magic Wand (Lvl 13)" },
        { min = 16, max = 24, range = "16-24", faction = "Alliance", zone = "Westfall",        quest = "The People's Militia / Defias Chain",               item = "Staff of Westfall / Westfall Caster Cloth" },
        { min = 16, max = 24, range = "16-24", faction = "Horde",    zone = "The Barrens",     quest = "Crossroads / Stolen Silver / Centaur Chains",       item = "Barrens Caster Staff & Spirit/Int Cloth" },
        { min = 26, max = 33, range = "26-33", faction = "Alliance", zone = "Duskwood",        quest = "The Legend of Stalvan (Darkshire)",                 item = "Ring of Precision / Duskwood Shadow Gear" },
        { min = 33, max = 40, range = "33-40", faction = "Both",     zone = "Ratchet / Barrens", quest = "The Binding / Warlock Class Chain (Strahad)",     item = "Orb of Dar'Orahil / Enchanted Gold Bloodrobe (Lvl 35)" },
    },
    MAGE = {
        { min = 5,  max = 15, range = "5-15",  faction = "Both",     zone = "AH / Enchanting", quest = "Crafted / Auction House (Huge Solo Power Spike)",   item = "Lesser Magic Wand (Lvl 5) -> Greater Magic Wand (Lvl 13)" },
        { min = 10, max = 16, range = "10-16", faction = "Both",     zone = "Capital City",    quest = "Level 10 Mage Class Quest",                         item = "Arcane Orb (Early Off-Hand)" },
        { min = 26, max = 32, range = "26-32", faction = "Both",     zone = "Capital City",    quest = "High Sorcerer Andromath / Speak with Deino",        item = "Astral Knot Robe / Nether-lace Robe" },
        { min = 30, max = 36, range = "30-36", faction = "Both",     zone = "Dustwallow Marsh", quest = "Journey to the Marsh (Tabetha)",                   item = "Icefury Wand / Nether Force Wand / Ragefire Wand" },
        { min = 35, max = 42, range = "35-42", faction = "Both",     zone = "Dustwallow Marsh", quest = "Return to the Marsh (Tabetha)",                    item = "Celestial Orb (BiS Mid-Game Off-Hand!)" },
    },
    PRIEST = {
        { min = 5,  max = 15, range = "5-15",  faction = "Both",     zone = "AH / Enchanting", quest = "Crafted / Auction House (#1 Priest Solo Upgrade!)", item = "Lesser Magic Wand (Lvl 5) -> Greater Magic Wand (Lvl 13)" },
        { min = 18, max = 26, range = "18-26", faction = "Alliance", zone = "Ashenvale",       quest = "Raene's Cleansing / Bathran's Hair",                item = "Dartol's Rod / Spirit & Spell Power Cloth" },
        { min = 25, max = 32, range = "25-32", faction = "Both",     zone = "Hillsbrad / Duskwood", quest = "Solo Zone Chains (Spirit + Wand Upgrades)",    item = "Gravestone Scepter / High-Spirit Staff" },
        { min = 40, max = 48, range = "40-48", faction = "Both",     zone = "Tanaris / Feralas", quest = "Wastewander / Gordunni Chains",                   item = "Shadow Spell Power & Spirit Cloth Upgrades" },
    },
    DRUID = {
        { min = 14, max = 22, range = "14-22", faction = "Alliance", zone = "Darkshore / Westfall", quest = "Tower of Althalaxx / Defias Chain",            item = "High-Agility / Spirit Leather & 2H Staff" },
        { min = 14, max = 22, range = "14-22", faction = "Horde",    zone = "The Barrens",     quest = "Serena Bloodfeather / Echeyakee",                   item = "Crescent Staff / Agility Leather Upgrades" },
        { min = 26, max = 34, range = "26-34", faction = "Both",     zone = "Thousand Needles", quest = "Test of Endurance / Shimmering Flats",             item = "Feral AP / Agility Leather & Balance Spirit Gear" },
        { min = 40, max = 48, range = "40-48", faction = "Both",     zone = "Feralas / Tanaris", quest = "The High Wilderness / Screecher Spirits",         item = "Feral Combat Mace/Staff & Idol Upgrades" },
    },
    HUNTER = {
        { min = 12, max = 20, range = "12-20", faction = "Alliance", zone = "Loch Modan / Darkshore", quest = "Bingles / Crocolisk Hunting",                item = "Early High-DPS Bow/Gun + Agility Leather" },
        { min = 12, max = 20, range = "12-20", faction = "Horde",    zone = "The Barrens",     quest = "Echeyakee / Harpy Raiders",                         item = "Raptor Hunter's Bow / Agility Leather" },
        { min = 28, max = 36, range = "28-36", faction = "Both",     zone = "Stranglethorn",   quest = "Hemet Nesingwary (Tiger/Panther/Raptor Mastery)",   item = "Green Hills / Nesingwary Agility Gear" },
        { min = 38, max = 45, range = "38-45", faction = "Both",     zone = "Stranglethorn",   quest = "Big Game Hunter (King Bangalash)",                  item = "Master Hunter's Bow / Master Hunter's Rifle (Huge Solo Upgrade!)" },
    },
    PALADIN = {
        { min = 20, max = 28, range = "20-28", faction = "Alliance", zone = "Stormwind",       quest = "The Test of Righteousness (Class Quest)",           item = "Verigan's Fist (Massive 2H Mace — Carries to Lvl 32+!)" },
        { min = 20, max = 28, range = "20-28", faction = "Horde",    zone = "Tirisfal / Undercity", quest = "Paladin Class Weapon Quest",                   item = "Wolfsbane (Massive Horde Paladin 2H Weapon!)" },
        { min = 28, max = 35, range = "28-35", faction = "Alliance", zone = "Duskwood",        quest = "Mor'Ladim (Solo/Duo Chain)",                        item = "Archeus (Strong 2H Sword Upgrade)" },
        { min = 40, max = 48, range = "40-48", faction = "Both",     zone = "Badlands / Tanaris", quest = "Plate Unlock at Lvl 40 + Zone Chains",           item = "Strength / Stamina Plate & Slow 2H Weapon" },
    },
    ROGUE = {
        { min = 14, max = 22, range = "14-22", faction = "Alliance", zone = "Westfall",        quest = "The People's Militia / Klaven's Tower",             item = "Slow Main-Hand Sword/Mace + Fast Off-Hand" },
        { min = 14, max = 22, range = "14-22", faction = "Horde",    zone = "The Barrens",     quest = "Mission: Possible But Not Probable / Barrens",      item = "Wingblade (Fast Sword) & Agility Leather" },
        { min = 28, max = 36, range = "28-36", faction = "Both",     zone = "STV / Shimmering Flats", quest = "Nesingwary Safari / Shimmering Flats",       item = "High-Damage Slow MH Sword & Agility Leather" },
        { min = 45, max = 54, range = "45-54", faction = "Both",     zone = "Desolace / Tanaris", quest = "Solo Sword/Dagger Quest Chains",                 item = "Thrash Blade (Extra-Swing Proc Sword!)" },
    },
    SHAMAN = {
        { min = 15, max = 24, range = "15-24", faction = "Horde",    zone = "The Barrens",     quest = "Call of Water / Barrens Elite Chains",              item = "Crescent Staff / Slow 2H Mace for Windfury" },
        { min = 15, max = 24, range = "15-24", faction = "Alliance", zone = "Wetlands / Loch Modan", quest = "Call of Water / Wetlands Chains",             item = "Slow 2H Mace/Axe & Intellect/Spirit Mail" },
        { min = 30, max = 38, range = "30-38", faction = "Both",     zone = "STV / Arathi",    quest = "Call of Air / Nesingwary Chains",                   item = "Slow 2H Weapon (Enhancement) / Spell Crit Staff (Ele)" },
        { min = 40, max = 50, range = "40-50", faction = "Both",     zone = "Tanaris / Hinterlands", quest = "Mail Armor Unlock at Lvl 40 + Zone Quests",   item = "Mail Strength/Agility (Enh) or Int/Spell Power (Ele)" },
    },
    WARRIOR = {
        { min = 16, max = 24, range = "16-24", faction = "Alliance", zone = "Westfall / Loch Modan", quest = "The People's Militia / Mercenaries",          item = "High-DPS 2H Sword/Axe & Stamina/Str Mail" },
        { min = 16, max = 24, range = "16-24", faction = "Horde",    zone = "The Barrens",     quest = "Weapons of Choice / Barrens Chains",                item = "Cauldron Stirrer / Heavy 2H Axe" },
        { min = 28, max = 34, range = "28-34", faction = "Alliance", zone = "Duskwood",        quest = "Mor'Ladim (Darkshire)",                             item = "Archeus (Great 2H Sword before Whirlwind Axe)" },
        { min = 30, max = 42, range = "30-42", faction = "Both",     zone = "Barrens / Arathi", quest = "Cyclonian (Warrior Level 30 Class Quest!)",        item = "Whirlwind Axe / Sword / Mace (THE Iconic Solo Carry Weapon!)" },
    },
}

-- ============================================================
-- MORDECAI'S WAYPOINT HELPER (Native WoW Map Pin + TomTom fallback!)
-- ============================================================
local zoneMapIdCache = {}

local function ResolveZoneMapID(zoneName, fallbackId)
    if not zoneName or not C_Map or not C_Map.GetMapInfo then return fallbackId end
    if zoneMapIdCache[zoneName] then return zoneMapIdCache[zoneName] end

    local zLow = zoneName:lower()
    if fallbackId then
        local ok, info = pcall(C_Map.GetMapInfo, fallbackId)
        if ok and info and info.name and info.name:lower():find(zLow, 1, true) then
            zoneMapIdCache[zoneName] = fallbackId
            return fallbackId
        end
    end

    -- Scan Azeroth map tree dynamically so it works on both Classic & modern map IDs
    if C_Map.GetMapChildrenInfo then
        for _, rootId in ipairs({ 947, 1414, 1415, 12, 13 }) do
            local okC, children = pcall(C_Map.GetMapChildrenInfo, rootId, nil, true)
            if okC and type(children) == "table" then
                for _, ch in ipairs(children) do
                    if ch and ch.name and ch.mapID and ch.name:lower():find(zLow, 1, true) then
                        zoneMapIdCache[zoneName] = ch.mapID
                        return ch.mapID
                    end
                end
            end
        end
    end

    return fallbackId
end

function NS.SetMordecaiWaypoint(wp)
    if not wp or not wp.zone or not wp.x or not wp.y then
        NS.Print("|cffff5252Mordecai:|r No waypoint coordinates available for this trainer.")
        return false
    end

    local mapID = ResolveZoneMapID(wp.zone, wp.mapID)
    local setNative = false
    local setTomTom = false

    if mapID and C_Map and C_Map.SetUserWaypoint and UiMapPoint and UiMapPoint.CreateFromCoordinates then
        local ok = pcall(function()
            if C_Map.CanSetUserWaypointOnMap and not C_Map.CanSetUserWaypointOnMap(mapID) then
                return
            end
            local pt = UiMapPoint.CreateFromCoordinates(mapID, wp.x / 100, wp.y / 100)
            C_Map.SetUserWaypoint(pt)
            if C_SuperTrack and C_SuperTrack.SetSuperTrackedUserWaypoint then
                C_SuperTrack.SetSuperTrackedUserWaypoint(true)
            end
            setNative = true
        end)
        if not ok then setNative = false end
    end

    if mapID and TomTom and TomTom.AddWaypoint then
        local okT = pcall(TomTom.AddWaypoint, TomTom, mapID, wp.x / 100, wp.y / 100, {
            title = (wp.npc or "Trainer") .. " (" .. wp.zone .. ")",
            persistent = false,
            minimap = true,
            world = true,
        })
        if okT then setTomTom = true end
    end

    if setNative or setTomTom then
        local tag = setTomTom and "Map Pin + TomTom" or "Map Pin"
        NS.Print(string.format("|cffff8c00Mordecai:|r %s set -> |cffffd100%s|r in |cffffffff%s (%.0f, %.0f)|r!",
            tag, wp.npc or "Trainer", wp.zone, wp.x, wp.y))
        if PlaySound and SOUNDKIT and SOUNDKIT.UI_MAP_WAYPOINT_CLICK_TO_PLACE then
            pcall(PlaySound, SOUNDKIT.UI_MAP_WAYPOINT_CLICK_TO_PLACE, "Master")
        end
        return true
    else
        NS.Print(string.format("|cffffb74dMordecai:|r Could not place automatic pin on |cffffffff%s|r — head manually to |cffffd100%s (%s, %.0f, %.0f)|r!",
            wp.zone, wp.npc or "Trainer", wp.zone, wp.x, wp.y))
        return false
    end
end

-- ============================================================
-- MORDECAI'S PROFESSION TRAINER GUIDE (All 12 Professions, Alliance & Horde)
-- Covers Expert (150-225) & Artisan (225-300) Trainers, Books & Quests!
-- ============================================================
NS.ProfessionTrainers = {
    {
        name = "Alchemy",
        key = "alchemy",
        expert = {
            Alliance = "Ainethil — Darnassus (Craftsmen's Terrace, 55, 24) [Lvl 20+, Skill 125+]",
            Horde    = "Doctor Herbert Halsey — Undercity (Apothecarium, 47, 73) [Lvl 20+, Skill 125+]",
        },
        expertWP = {
            Alliance = { npc = "Ainethil (Expert Alchemy)", zone = "Darnassus", mapID = 1457, x = 55, y = 24 },
            Horde    = { npc = "Doctor Herbert Halsey (Expert Alchemy)", zone = "Undercity", mapID = 1458, x = 47, y = 73 },
        },
        artisan = {
            Alliance = "Kylanna Windwhisper — Feathermoon Stronghold, Feralas (32, 43) [Lvl 35+, Skill 200+]",
            Horde    = "Rogvar — Stonard, Swamp of Sorrows (48, 55) [Lvl 35+, Skill 200+]",
        },
        artisanWP = {
            Alliance = { npc = "Kylanna Windwhisper (Artisan Alchemy)", zone = "Feralas", mapID = 1444, x = 32, y = 43 },
            Horde    = { npc = "Rogvar (Artisan Alchemy)", zone = "Swamp of Sorrows", mapID = 1435, x = 48, y = 55 },
        },
    },
    {
        name = "Blacksmithing",
        key = "blacksmithing",
        expert = {
            Alliance = "Bengus Deepforge — Ironforge (The Great Forge, 52, 41) [Lvl 20+, Skill 125+]",
            Horde    = "Saru Steelfury — Orgrimmar (Valley of Honor, 82, 23) [Lvl 20+, Skill 125+]",
        },
        expertWP = {
            Alliance = { npc = "Bengus Deepforge (Expert BS)", zone = "Ironforge", mapID = 1455, x = 52, y = 41 },
            Horde    = { npc = "Saru Steelfury (Expert BS)", zone = "Orgrimmar", mapID = 1454, x = 82, y = 23 },
        },
        artisan = {
            Alliance = "Brikk Keencraft — Booty Bay, Stranglethorn Vale (29, 75) [Lvl 35+, Skill 200+]",
            Horde    = "Brikk Keencraft — Booty Bay, Stranglethorn Vale (29, 75) [Lvl 35+, Skill 200+]",
        },
        artisanWP = {
            Alliance = { npc = "Brikk Keencraft (Artisan BS)", zone = "Stranglethorn Vale", mapID = 1434, x = 29, y = 75 },
            Horde    = { npc = "Brikk Keencraft (Artisan BS)", zone = "Stranglethorn Vale", mapID = 1434, x = 29, y = 75 },
        },
    },
    {
        name = "Enchanting",
        key = "enchanting",
        expert = {
            Alliance = "Kitta Firewind — Tower of Azora, Elwynn Forest (64, 70) [Lvl 20+, Skill 125+]",
            Horde    = "Hgarth — Sun Rock Retreat, Stonetalon Mountains (49, 57) [Lvl 20+, Skill 125+]",
        },
        expertWP = {
            Alliance = { npc = "Kitta Firewind (Expert Enchanting)", zone = "Elwynn Forest", mapID = 1429, x = 64, y = 70 },
            Horde    = { npc = "Hgarth (Expert Enchanting)", zone = "Stonetalon Mountains", mapID = 1442, x = 49, y = 57 },
        },
        artisan = {
            Alliance = "Annora — Inside Uldaman Dungeon, Badlands (42, 13 entrance!) [Lvl 35+, Skill 200+]",
            Horde    = "Annora — Inside Uldaman Dungeon, Badlands (42, 13 entrance!) [Lvl 35+, Skill 200+]",
        },
        artisanWP = {
            Alliance = { npc = "Uldaman Entrance -> Annora", zone = "Badlands", mapID = 1418, x = 42, y = 13 },
            Horde    = { npc = "Uldaman Entrance -> Annora", zone = "Badlands", mapID = 1418, x = 42, y = 13 },
        },
    },
    {
        name = "Engineering",
        key = "engineering",
        expert = {
            Alliance = "Springspindle Fizzlegear — Ironforge (Tinker Town, 68, 44) [Lvl 20+, Skill 125+]",
            Horde    = "Roxxik — Orgrimmar (Valley of Honor, 76, 25) [Lvl 20+, Skill 125+]",
        },
        expertWP = {
            Alliance = { npc = "Springspindle Fizzlegear (Expert Eng)", zone = "Ironforge", mapID = 1455, x = 68, y = 44 },
            Horde    = { npc = "Roxxik (Expert Eng)", zone = "Orgrimmar", mapID = 1454, x = 76, y = 25 },
        },
        artisan = {
            Alliance = "Buzzek Bracketswing — Gadgetzan, Tanaris (52, 27) [Lvl 35+, Skill 200+]",
            Horde    = "Buzzek Bracketswing — Gadgetzan, Tanaris (52, 27) [Lvl 35+, Skill 200+]",
        },
        artisanWP = {
            Alliance = { npc = "Buzzek Bracketswing (Artisan Eng)", zone = "Tanaris", mapID = 1446, x = 52, y = 27 },
            Horde    = { npc = "Buzzek Bracketswing (Artisan Eng)", zone = "Tanaris", mapID = 1446, x = 52, y = 27 },
        },
    },
    {
        name = "Herbalism",
        key = "herbalism",
        expert = {
            Alliance = "Any Capital Trainer — Stormwind (Tannysa, 45, 78) / Ironforge / Darnassus [Skill 125+]",
            Horde    = "Any Capital Trainer — Orgrimmar (Jandi, 55, 39) / Undercity / Thunder Bluff [Skill 125+]",
        },
        expertWP = {
            Alliance = { npc = "Tannysa (Herbalism)", zone = "Stormwind", mapID = 1453, x = 45, y = 78 },
            Horde    = { npc = "Jandi (Herbalism)", zone = "Orgrimmar", mapID = 1454, x = 55, y = 39 },
        },
        artisan = {
            Alliance = "Any Capital Trainer — Stormwind (Tannysa, 45, 78) / Ironforge / Darnassus [Skill 200+]",
            Horde    = "Any Capital Trainer — Orgrimmar (Jandi, 55, 39) / Undercity / Thunder Bluff [Skill 200+]",
        },
        artisanWP = {
            Alliance = { npc = "Tannysa (Herbalism)", zone = "Stormwind", mapID = 1453, x = 45, y = 78 },
            Horde    = { npc = "Jandi (Herbalism)", zone = "Orgrimmar", mapID = 1454, x = 55, y = 39 },
        },
    },
    {
        name = "Leatherworking",
        key = "leatherworking",
        expert = {
            Alliance = "Telonis — Darnassus (Craftsmen's Terrace, 64, 21) [Lvl 20+, Skill 125+]",
            Horde    = "Una — Thunder Bluff (Middle Rise, 41, 42) [Lvl 20+, Skill 125+]",
        },
        expertWP = {
            Alliance = { npc = "Telonis (Expert LW)", zone = "Darnassus", mapID = 1457, x = 64, y = 21 },
            Horde    = { npc = "Una (Expert LW)", zone = "Thunder Bluff", mapID = 1456, x = 41, y = 42 },
        },
        artisan = {
            Alliance = "Drakk Stonehand — Aerie Peak, The Hinterlands (13, 43) [Lvl 35+, Skill 200+]",
            Horde    = "Hahrana Ironhide — Camp Mojache, Feralas (74, 43) [Lvl 35+, Skill 200+]",
        },
        artisanWP = {
            Alliance = { npc = "Drakk Stonehand (Artisan LW)", zone = "The Hinterlands", mapID = 1425, x = 13, y = 43 },
            Horde    = { npc = "Hahrana Ironhide (Artisan LW)", zone = "Feralas", mapID = 1444, x = 74, y = 43 },
        },
    },
    {
        name = "Mining",
        key = "mining",
        expert = {
            Alliance = "Any Capital Trainer — Ironforge (Geofram Bouldertoe, 50, 26) / Stormwind [Skill 125+]",
            Horde    = "Any Capital Trainer — Orgrimmar (Makaru, 73, 27) / Undercity / Thunder Bluff [Skill 125+]",
        },
        expertWP = {
            Alliance = { npc = "Geofram Bouldertoe (Mining)", zone = "Ironforge", mapID = 1455, x = 50, y = 26 },
            Horde    = { npc = "Makaru (Mining)", zone = "Orgrimmar", mapID = 1454, x = 73, y = 27 },
        },
        artisan = {
            Alliance = "Any Capital Trainer — Ironforge (Geofram Bouldertoe, 50, 26) / Stormwind [Skill 200+]",
            Horde    = "Any Capital Trainer — Orgrimmar (Makaru, 73, 27) / Undercity / Thunder Bluff [Skill 200+]",
        },
        artisanWP = {
            Alliance = { npc = "Geofram Bouldertoe (Mining)", zone = "Ironforge", mapID = 1455, x = 50, y = 26 },
            Horde    = { npc = "Makaru (Mining)", zone = "Orgrimmar", mapID = 1454, x = 73, y = 27 },
        },
    },
    {
        name = "Skinning",
        key = "skinning",
        expert = {
            Alliance = "Any Capital Trainer — Stormwind (Maris Granger, 72, 62) / Ironforge / Darnassus [Skill 125+]",
            Horde    = "Any Capital Trainer — Orgrimmar (Thuwd, 63, 45) / Undercity / Thunder Bluff [Skill 125+]",
        },
        expertWP = {
            Alliance = { npc = "Maris Granger (Skinning)", zone = "Stormwind", mapID = 1453, x = 72, y = 62 },
            Horde    = { npc = "Thuwd (Skinning)", zone = "Orgrimmar", mapID = 1454, x = 63, y = 45 },
        },
        artisan = {
            Alliance = "Any Capital Trainer — Stormwind (Maris Granger, 72, 62) / Ironforge / Darnassus [Skill 200+]",
            Horde    = "Any Capital Trainer — Orgrimmar (Thuwd, 63, 45) / Undercity / Thunder Bluff [Skill 200+]",
        },
        artisanWP = {
            Alliance = { npc = "Maris Granger (Skinning)", zone = "Stormwind", mapID = 1453, x = 72, y = 62 },
            Horde    = { npc = "Thuwd (Skinning)", zone = "Orgrimmar", mapID = 1454, x = 63, y = 45 },
        },
    },
    {
        name = "Tailoring",
        key = "tailoring",
        expert = {
            Alliance = "Georgio Bolero — Stormwind (Mage Quarter, 43, 73) [Lvl 20+, Skill 125+]",
            Horde    = "Josef Gregorian — Undercity (Magic Quarter, 70, 30) [Lvl 20+, Skill 125+]",
        },
        expertWP = {
            Alliance = { npc = "Georgio Bolero (Expert Tailoring)", zone = "Stormwind", mapID = 1453, x = 43, y = 73 },
            Horde    = { npc = "Josef Gregorian (Expert Tailoring)", zone = "Undercity", mapID = 1458, x = 70, y = 30 },
        },
        artisan = {
            Alliance = "Timothy Worthington — Theramore Isle, Dustwallow Marsh (66, 51) [Lvl 35+, Skill 200+]",
            Horde    = "Daryl Stack — Tarren Mill, Hillsbrad Foothills (63, 20) [Lvl 35+, Skill 200+]",
        },
        artisanWP = {
            Alliance = { npc = "Timothy Worthington (Artisan Tailoring)", zone = "Dustwallow Marsh", mapID = 1445, x = 66, y = 51 },
            Horde    = { npc = "Daryl Stack (Artisan Tailoring)", zone = "Hillsbrad Foothills", mapID = 1424, x = 63, y = 20 },
        },
    },
    {
        name = "Cooking",
        key = "cooking",
        expert = {
            Alliance = "Book (Expert Cookbook): Shandrina — Silverwind Refuge, Ashenvale (49, 67) [Skill 125+]",
            Horde    = "Book (Expert Cookbook): Wulan — Shadowprey Village, Desolace (26, 69) [Skill 125+]",
        },
        expertWP = {
            Alliance = { npc = "Shandrina (Expert Cookbook)", zone = "Ashenvale", mapID = 1440, x = 49, y = 67 },
            Horde    = { npc = "Wulan (Expert Cookbook)", zone = "Desolace", mapID = 1443, x = 26, y = 69 },
        },
        artisan = {
            Alliance = "Quest (Clamlette Surprise): Dirge Quikcleave — Gadgetzan, Tanaris (52, 28) [Lvl 35+, Skill 225]",
            Horde    = "Quest (Clamlette Surprise): Dirge Quikcleave — Gadgetzan, Tanaris (52, 28) [Lvl 35+, Skill 225]",
        },
        artisanWP = {
            Alliance = { npc = "Dirge Quikcleave (Artisan Cooking)", zone = "Tanaris", mapID = 1446, x = 52, y = 28 },
            Horde    = { npc = "Dirge Quikcleave (Artisan Cooking)", zone = "Tanaris", mapID = 1446, x = 52, y = 28 },
        },
    },
    {
        name = "First Aid",
        key = "first aid",
        expert = {
            Alliance = "Book (Under Wraps): Deneb Walker — Stromgarde Keep, Arathi Highlands (27, 58) [Skill 125+]",
            Horde    = "Book (Under Wraps): Balai Lok'Wein — Brackenwall Village, Dustwallow Marsh (36, 30) [Skill 125+]",
        },
        expertWP = {
            Alliance = { npc = "Deneb Walker (Expert First Aid)", zone = "Arathi Highlands", mapID = 1417, x = 27, y = 58 },
            Horde    = { npc = "Balai Lok'Wein (Expert First Aid)", zone = "Dustwallow Marsh", mapID = 1445, x = 36, y = 30 },
        },
        artisan = {
            Alliance = "Quest (Triage): Doctor Gustaf VanHowzen — Theramore Isle, Dustwallow Marsh (67, 48) [Lvl 35+, Skill 225]",
            Horde    = "Quest (Triage): Doctor Gregory Victor — Hammerfall, Arathi Highlands (73, 36) [Lvl 35+, Skill 225]",
        },
        artisanWP = {
            Alliance = { npc = "Dr. Gustaf VanHowzen (Artisan First Aid)", zone = "Dustwallow Marsh", mapID = 1445, x = 67, y = 48 },
            Horde    = { npc = "Dr. Gregory Victor (Artisan First Aid)", zone = "Arathi Highlands", mapID = 1417, x = 73, y = 36 },
        },
    },
    {
        name = "Fishing",
        key = "fishing",
        expert = {
            Alliance = "Book (The Bass and You): Old Man Heming — Booty Bay, Stranglethorn Vale (27, 77) [Skill 125+]",
            Horde    = "Book (The Bass and You): Old Man Heming — Booty Bay, Stranglethorn Vale (27, 77) [Skill 125+]",
        },
        expertWP = {
            Alliance = { npc = "Old Man Heming (Expert Fishing)", zone = "Stranglethorn Vale", mapID = 1434, x = 27, y = 77 },
            Horde    = { npc = "Old Man Heming (Expert Fishing)", zone = "Stranglethorn Vale", mapID = 1434, x = 27, y = 77 },
        },
        artisan = {
            Alliance = "Quest (Nat Pagle, Angler Extreme): Nat Pagle — Dustwallow Marsh (58, 60) [Lvl 35+, Skill 225]",
            Horde    = "Quest (Nat Pagle, Angler Extreme): Nat Pagle — Dustwallow Marsh (58, 60) [Lvl 35+, Skill 225]",
        },
        artisanWP = {
            Alliance = { npc = "Nat Pagle (Artisan Fishing)", zone = "Dustwallow Marsh", mapID = 1445, x = 58, y = 60 },
            Horde    = { npc = "Nat Pagle (Artisan Fishing)", zone = "Dustwallow Marsh", mapID = 1445, x = 58, y = 60 },
        },
    },
}

function NS.GetMordecaiTrainerTip(profName, skillVal)
    if not profName or not skillVal then return nil end
    local low = profName:lower()
    local faction = (UnitFactionGroup and UnitFactionGroup("player")) or "Alliance"
    if faction ~= "Horde" then faction = "Alliance" end

    for _, p in ipairs(NS.ProfessionTrainers) do
        if low:find(p.key, 1, true) then
            if skillVal == 140 or skillVal == 150 then
                return p.name, "Expert (150-225)", p.expert[faction]
            elseif skillVal == 215 or skillVal == 225 then
                return p.name, "Artisan (225-300)", p.artisan[faction]
            end
        end
    end
    return nil
end

-- ============================================================
-- MORDECAI'S WEAPON MASTERS (Weapon Skill Trainers, Alliance & Horde)
-- ============================================================
NS.WeaponMasters = {
    Alliance = {
        { npc = "Woo Ping",          city = "Stormwind (Trade District, 57, 57)",    weapons = "Crossbows, Daggers, Polearms, Staves, 1H Swords, 2H Swords", wp = { npc = "Woo Ping (Weapon Master)", zone = "Stormwind", mapID = 1453, x = 57, y = 57 } },
        { npc = "Buliwyf Stonehand", city = "Ironforge (Military Ward, 61, 89)",     weapons = "Fist Weapons, Guns, 1H Axes, 2H Axes, 1H Maces, 2H Maces",   wp = { npc = "Buliwyf Stonehand (Weapon Master)", zone = "Ironforge", mapID = 1455, x = 61, y = 89 } },
        { npc = "Bixi Wobblebonk",   city = "Ironforge (Military Ward, 61, 89)",     weapons = "Crossbows, Daggers, Thrown",                                  wp = { npc = "Bixi Wobblebonk (Weapon Master)", zone = "Ironforge", mapID = 1455, x = 61, y = 89 } },
        { npc = "Ilyenia Moonfire",  city = "Darnassus (Warrior's Terrace, 57, 46)", weapons = "Bows, Daggers, Fist Weapons, Staves, Thrown",                 wp = { npc = "Ilyenia Moonfire (Weapon Master)", zone = "Darnassus", mapID = 1457, x = 57, y = 46 } },
    },
    Horde = {
        { npc = "Hanashi",           city = "Orgrimmar (Valley of Honor, 81, 19)",   weapons = "Bows, 1H Axes, 2H Axes, Staves, Thrown",                      wp = { npc = "Hanashi (Weapon Master)", zone = "Orgrimmar", mapID = 1454, x = 81, y = 19 } },
        { npc = "Sayoc",             city = "Orgrimmar (Valley of Honor, 81, 19)",   weapons = "Bows, Daggers, Fist Weapons, 1H Axes, 2H Axes, Thrown",       wp = { npc = "Sayoc (Weapon Master)", zone = "Orgrimmar", mapID = 1454, x = 81, y = 19 } },
        { npc = "Ansekhwa",          city = "Thunder Bluff (Hunter Rise, 41, 62)",   weapons = "Guns, 1H Maces, 2H Maces, Staves",                            wp = { npc = "Ansekhwa (Weapon Master)", zone = "Thunder Bluff", mapID = 1456, x = 41, y = 62 } },
        { npc = "Archibald",         city = "Undercity (War Quarter, 57, 32)",       weapons = "Crossbows, Daggers, Polearms, 1H Swords, 2H Swords",          wp = { npc = "Archibald (Weapon Master)", zone = "Undercity", mapID = 1458, x = 57, y = 32 } },
    },
}
