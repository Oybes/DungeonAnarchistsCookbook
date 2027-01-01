local _, NS = ...

-- ============================================================
-- DUNGEON CRAWLER CARL — SYSTEM AI ACHIEVEMENTS (68 Total)
-- Lightweight, opt-outable achievement tracker for WoW: Forever
-- ============================================================

NS.AchievementCategories = {
    "Alle", "DCC Special", "Combat", "Professions", "Progression", "Social & Loot"
}

NS.Achievements = {
    -- ========================================================
    -- DCC SPECIALS (Weird, Chaotic & Book-Accurate!)
    -- ========================================================
    {
        id = "open_cookbook",
        name = "The Cookbook Awakens",
        category = "DCC Special",
        icon = "Interface\\Icons\\INV_Misc_Book_09",
        goal = 1,
        desc = "Aabn Dungeon Anarchist's Cookbook for foerste gang.",
        aiText = "Welcome to the 25th Edition of the Dungeon Anarchist's Cookbook. Previous owners didn't make it. Good luck!",
        reward = "Access to Forbidden Maxroll Knowledge",
    },
    {
        id = "barefoot_kill",
        name = "Barefoot Brawler",
        category = "DCC Special",
        icon = "Interface\\Icons\\Ability_Kick",
        goal = 1,
        desc = "Draeb en fjende UDEN stoevler paa (tom Feet-slot).",
        aiText = "WAIT A SECOND... You just killed an enemy BAREFOOT?! Oh, Daddy likes that. Do it again, Crawler.",
        reward = "PLATINUM FOOT-FETISH BOX! (System AI is breathing heavily)",
    },
    {
        id = "barefoot_10",
        name = "Daddy's Barefoot Champion",
        category = "DCC Special",
        icon = "Interface\\Icons\\Ability_Druid_Dash",
        goal = 10,
        desc = "Draeb 10 fjender uden stoevler paa.",
        aiText = "TEN barefoot kills?! Oh yes, Crawler! The sponsors are throwing platinum boxes at the screen right now!",
        reward = "Celestial Pedicure Voucher",
    },
    {
        id = "naked_kill",
        name = "Heart-Boxers & Determination",
        category = "DCC Special",
        icon = "Interface\\Icons\\INV_Pants_02",
        goal = 1,
        desc = "Draeb en fjende UDEN bukser paa (tom Legs-slot).",
        aiText = "Fighting without pants?! Carl's heart-patterned boxers would be proud of you, Crawler.",
        reward = "A Pair of Slightly Singed Boxer Shorts",
    },
    {
        id = "close_call",
        name = "Not Today, Floor Boss",
        category = "DCC Special",
        icon = "Interface\\Icons\\Spell_Holy_GuardianSpirit",
        goal = 1,
        desc = "Draeb en fjende mens du har under 10% HP tilbage.",
        aiText = "Surviving with under 10% health! The viewers' heart monitors just flatlined. Incredible television!",
        reward = "One (1) Crisp High-Five From Carl",
    },
    {
        id = "fall_damage",
        name = "Gravity: 1, Crawler: 0",
        category = "DCC Special",
        icon = "Interface\\Icons\\Spell_Magic_FeatherFall",
        goal = 1,
        desc = "Tag faldskade i verden.",
        aiText = "Gravity remains undefeated on this floor. Have you tried NOT walking off cliffs?",
        reward = "A Pair of Slightly Bent Kneecaps",
    },
    {
        id = "drown_damage",
        name = "Forgot How to Breathe",
        category = "DCC Special",
        icon = "Interface\\Icons\\Spell_Shadow_DemonBreath",
        goal = 1,
        desc = "Tag drukne-skade under vandet.",
        aiText = "Quick biology tip, Crawler: You do not have gills. Go up.",
        reward = "Soggy Breathing Manual",
    },
    {
        id = "hearthstone_use",
        name = "Tactical Cowardice",
        category = "DCC Special",
        icon = "Interface\\Icons\\INV_Misc_Rune_01",
        goal = 1,
        desc = "Brug din Hearthstone.",
        aiText = "Nothing says 'heroic dungeon crawler' like teleporting straight back to the tavern.",
        reward = "Bronze Retreat Ribbon",
    },
    {
        id = "jump_100",
        name = "Bunny-Hopping Maniac",
        category = "DCC Special",
        icon = "Interface\\Icons\\Ability_Rogue_Sprint",
        goal = 100,
        desc = "Hop 100 gange.",
        aiText = "100 jumps! You do realize jumping doesn't actually make you run faster, right? ...Right?",
        reward = "Squeaky Floorboards",
    },
    {
        id = "dance_emote",
        name = "For the Ratings!",
        category = "DCC Special",
        icon = "Interface\\Icons\\Ability_Rogue_QuickRecovery",
        goal = 1,
        desc = "Brug /dance i spillet.",
        aiText = "Dancing in the middle of a death dungeon. Princess Donut gives your form a generous 6/10.",
        reward = "+2% Show Viewership",
    },
    {
        id = "yell_chat",
        name = "GODDAMMIT DONUT!",
        category = "DCC Special",
        icon = "Interface\\Icons\\Ability_Warrior_BattleShout",
        goal = 1,
        desc = "Raab noget i /yell chatten.",
        aiText = "STOP YELLING IN THE DUNGEON! Do you WANT to pull a Neighborhood Boss?!",
        reward = "Sore Throat Lozenges",
    },
    {
        id = "big_crit_500",
        name = "STOP! He's Already Dead!",
        category = "DCC Special",
        icon = "Interface\\Icons\\Ability_CriticalStrike",
        goal = 1,
        desc = "Land et enkelt hit/crit paa mindst 500 skade.",
        aiText = "500+ damage in one hit! The replay cameras are zooming in on that splatter!",
        reward = "Bronze Overkill Trophy",
    },
    {
        id = "big_crit_1500",
        name = "Carl's Jug-o-Boom Approved",
        category = "DCC Special",
        icon = "Interface\\Icons\\Spell_Fire_SelfDestruct",
        goal = 1,
        desc = "Land et enkelt hit/crit paa mindst 1.500 skade.",
        aiText = "1,500+ DAMAGE?! Okay, now you're just showing off. Carl is taking notes.",
        reward = "Gold Demolition Box (Ticking ominously)",
    },

    -- ========================================================
    -- COMBAT & KILLS
    -- ========================================================
    {
        id = "kill_1",
        name = "First Blood, Crawler",
        category = "Combat",
        icon = "Interface\\Icons\\Ability_Warrior_Rampage",
        goal = 1,
        desc = "Draeb din foerste fjende.",
        aiText = "You killed your first creature! Look at you, basically an apex predator.",
        reward = "A Gold 'You Tried' Sticker",
    },
    {
        id = "kill_50",
        name = "Mass Murderer in Training",
        category = "Combat",
        icon = "Interface\\Icons\\Ability_DualWield",
        goal = 50,
        desc = "Draeb 50 fjender.",
        aiText = "Fifty corpses and counting. The crawl viewers are finally putting down their snacks.",
        reward = "Bronze Carnage Box (Empty)",
    },
    {
        id = "kill_250",
        name = "Walking War Crime",
        category = "Combat",
        icon = "Interface\\Icons\\Spell_Shadow_DeathPact",
        goal = 250,
        desc = "Draeb 250 fjender.",
        aiText = "250 kills! Even Carl thinks you might be enjoying this a little too much.",
        reward = "Silver Warlord Box (Mostly lint)",
    },
    {
        id = "kill_1000",
        name = "Floor Cleaner Supreme",
        category = "Combat",
        icon = "Interface\\Icons\\Ability_Warrior_Bladestorm",
        goal = 1000,
        desc = "Draeb 1.000 fjender.",
        aiText = "1,000 kills! The dungeon Cleanup Crew has filed a formal union grievance against you.",
        reward = "Platinum Mop of Eternal Grime",
    },
    {
        id = "critter_10",
        name = "Mongo Is Appalled!",
        category = "Combat",
        icon = "Interface\\Icons\\Ability_Hunter_Pet_Raptor",
        goal = 10,
        desc = "Draeb 10 uskyldige Critters.",
        aiText = "You slaughtered 10 innocent critters. Princess Donut is literally shaking right now.",
        reward = "A Sternly Worded Letter from the Royal Court",
    },
    {
        id = "critter_50",
        name = "Certified Critter Psychopath",
        category = "Combat",
        icon = "Interface\\Icons\\INV_Misc_Rabbit",
        goal = 50,
        desc = "Draeb 50 Critters.",
        aiText = "Fifty squirrels and rabbits. You're not even getting XP for this, Crawler. Seek help.",
        reward = "Tiny Violin (Plays automatically)",
    },
    {
        id = "boss_1",
        name = "Floor Boss Slayer",
        category = "Combat",
        icon = "Interface\\Icons\\INV_Misc_Head_Dragon_01",
        goal = 1,
        desc = "Draeb en Rare, Rare-Elite eller Boss.",
        aiText = "You actually killed something with a fancy portrait! Viewership just spiked 4%.",
        reward = "Silver Boss Box (Probably vendor trash)",
    },
    {
        id = "boss_10",
        name = "Sponsor's Favorite Murderhobo",
        category = "Combat",
        icon = "Interface\\Icons\\Achievement_Boss_Onyxia",
        goal = 10,
        desc = "Draeb 10 Rares eller Bosses.",
        aiText = "Ten bosses down! Three different galactic megacorporations are bidding on your fan club.",
        reward = "Gold Sponsor Box (Contains 1 branded mug)",
    },
    {
        id = "beast_25",
        name = "Wildlife Relocation Specialist",
        category = "Combat",
        icon = "Interface\\Icons\\Ability_Tracking",
        goal = 25,
        desc = "Draeb 25 Beasts.",
        aiText = "25 Beasts down. Honestly, half of them were just trying to eat grass.",
        reward = "Bronze Hunter's Clout",
    },
    {
        id = "beast_100",
        name = "Local Extinction Event",
        category = "Combat",
        icon = "Interface\\Icons\\Ability_Hunter_BeastCall",
        goal = 100,
        desc = "Draeb 100 Beasts.",
        aiText = "100 Beasts eliminated. The local ecosystem is now just rocks and depressed druids.",
        reward = "Silver Poacher's License (Revoked)",
    },
    {
        id = "undead_25",
        name = "Back to the Grave",
        category = "Combat",
        icon = "Interface\\Icons\\Spell_Shadow_RaiseDead",
        goal = 25,
        desc = "Draeb 25 Undead.",
        aiText = "25 Undead re-killed. They were already dead, Crawler, stop being dramatic.",
        reward = "Slightly Used Shovel",
    },
    {
        id = "undead_100",
        name = "Double-Dead Guarantee",
        category = "Combat",
        icon = "Interface\\Icons\\Spell_Holy_TurnUndead",
        goal = 100,
        desc = "Draeb 100 Undead.",
        aiText = "100 Undead sent back to the dirt. Necromancers everywhere are leaving you 1-star reviews.",
        reward = "Garlic-Scented Hand Sanitizer",
    },
    {
        id = "demon_15",
        name = "Demon-strably Dangerous",
        category = "Combat",
        icon = "Interface\\Icons\\Spell_Shadow_Metamorphosis",
        goal = 15,
        desc = "Draeb 15 Demons.",
        aiText = "15 Demons banished. Hell's HR department has opened a ticket on you.",
        reward = "Brimstone-Scented Foot Cream",
    },
    {
        id = "demon_50",
        name = "Hell's Most Wanted",
        category = "Combat",
        icon = "Interface\\Icons\\Spell_Shadow_SummonInfernal",
        goal = 50,
        desc = "Draeb 50 Demons.",
        aiText = "50 Demons sent back to the Twisting Nether. Even the Warlocks are nervously backing away.",
        reward = "Silver Exorcist's Whistle",
    },
    {
        id = "humanoid_50",
        name = "Diplomatic Immunity Revoked",
        category = "Combat",
        icon = "Interface\\Icons\\INV_Sword_04",
        goal = 50,
        desc = "Draeb 50 Humanoids.",
        aiText = "50 Humanoids eliminated. Have you considered talking things out? Just kidding, keep swinging.",
        reward = "Bag of Suspiciously Warm Copper",
    },
    {
        id = "humanoid_200",
        name = "One-Person Civil War",
        category = "Combat",
        icon = "Interface\\Icons\\INV_Axe_09",
        goal = 200,
        desc = "Draeb 200 Humanoids.",
        aiText = "200 Humanoids! At this point you're basically a wandering natural disaster with pockets.",
        reward = "Gold Bounty Poster (Your face is on it)",
    },
    {
        id = "elemental_20",
        name = "Captain Planet's Nemesis",
        category = "Combat",
        icon = "Interface\\Icons\\Spell_Nature_EarthElemental_Totem",
        goal = 20,
        desc = "Draeb 20 Elementals.",
        aiText = "Earth, Fire, Wind, Water... and you punched all 20 of them in the face.",
        reward = "Jar of Angry Dirt",
    },
    {
        id = "dragonkin_15",
        name = "Scaly Situation",
        category = "Combat",
        icon = "Interface\\Icons\\INV_Misc_MonsterScales_15",
        goal = 15,
        desc = "Draeb 15 Dragonkin.",
        aiText = "15 Dragonkin down. Mongo is a dinosaur, not a dragon, so Donut confirms these are fine to kill.",
        reward = "Fireproof Marshmallow Stick",
    },
    {
        id = "giant_10",
        name = "David vs. Several Goliaths",
        category = "Combat",
        icon = "Interface\\Icons\\Ability_GolemThunderClap",
        goal = 10,
        desc = "Draeb 10 Giants.",
        aiText = "10 Giants toppled! The bigger they are, the louder the loot pinata.",
        reward = "Oversized Shoelace",
    },
    {
        id = "mechanical_15",
        name = "Rage Against the Machine",
        category = "Combat",
        icon = "Interface\\Icons\\INV_Misc_Gear_01",
        goal = 15,
        desc = "Draeb 15 Mechanicals.",
        aiText = "Hey! Watch it with the robots, Crawler. I take that personally. — System AI",
        reward = "Spare Bolt (Definitely not a tracking bug)",
    },

    -- ========================================================
    -- PROFESSIONS, GATHERING & CAMPFIRES
    -- ========================================================
    {
        id = "campfire_1",
        name = "Pyromaniac Chef",
        category = "Professions",
        icon = "Interface\\Icons\\Spell_Fire_Fire",
        goal = 1,
        desc = "Taend et Campfire eller stig i Cooking.",
        aiText = "You lit a fire in the middle of a dungeon. WoW: Forever Campfire buffs online — don't burn your eyebrows off.",
        reward = "Slightly Charred Marshmallow",
    },
    {
        id = "campfire_10",
        name = "Arsonist's Cookbook",
        category = "Professions",
        icon = "Interface\\Icons\\Spell_Fire_FlameBlades",
        goal = 10,
        desc = "Taend 10 Campfires.",
        aiText = "Ten campfires! The Fire Marshal has officially given up on you, Crawler.",
        reward = "Asbestos Oven Mitts",
    },
    {
        id = "cooking_50",
        name = "Dungeon Gordon Ramsay",
        category = "Professions",
        icon = "Interface\\Icons\\INV_Misc_Food_15",
        goal = 50,
        desc = "Naa Cooking skill 50.",
        aiText = "You're actually cooking food instead of eating raw boar meat off the floor. Progress!",
        reward = "Bronze Chef's Apron (Stained)",
    },
    {
        id = "cooking_150",
        name = "Five-Star Floor Cuisine",
        category = "Professions",
        icon = "Interface\\Icons\\INV_Misc_Food_64",
        goal = 150,
        desc = "Naa Cooking skill 150.",
        aiText = "150 Cooking! Princess Donut says she MIGHT consider tasting it — if it's served on silver.",
        reward = "Michelin Star (Made of tin foil)",
    },
    {
        id = "firstaid_1",
        name = "Field Medic",
        category = "Professions",
        icon = "Interface\\Icons\\INV_Misc_Bandage_12",
        goal = 1,
        desc = "Brug en Bandage eller stig i First Aid.",
        aiText = "Patching yourself up with torn linen while bleeding out. Classic Crawler move.",
        reward = "A Roll of Slightly Bloody Gauze",
    },
    {
        id = "firstaid_150",
        name = "Duct Tape & Prayers",
        category = "Professions",
        icon = "Interface\\Icons\\INV_Misc_Bandage_19",
        goal = 150,
        desc = "Naa First Aid skill 150.",
        aiText = "150 First Aid! You can now reattach most limbs with heavy silk and optimism.",
        reward = "Expired Painkillers",
    },
    {
        id = "fishing_1",
        name = "Gone Fishin' While the World Burns",
        category = "Professions",
        icon = "Interface\\Icons\\Trade_Fishing",
        goal = 1,
        desc = "Kast Fishing eller stig i Fishing.",
        aiText = "The dungeon is collapsing and you're... fishing? Honestly, respect.",
        reward = "Wet Boot (Left Foot Only)",
    },
    {
        id = "fishing_100",
        name = "Master Angler of the Crawl",
        category = "Professions",
        icon = "Interface\\Icons\\INV_Misc_Fish_02",
        goal = 100,
        desc = "Naa Fishing skill 100.",
        aiText = "100 Fishing! The viewers fell asleep, woke up, and you're STILL staring at a bobber.",
        reward = "Suspiciously Glowing Trout",
    },
    {
        id = "prof_skill_75",
        name = "Anarchist's Apprentice",
        category = "Professions",
        icon = "Interface\\Icons\\Trade_Engineering",
        goal = 75,
        desc = "Naa skill 75 i en hvilken som helst profession.",
        aiText = "Skill 75! You're officially dangerous enough to blow off at least two fingers.",
        reward = "Cookbook Margin Note: Never mix those two reagents",
    },
    {
        id = "prof_skill_150",
        name = "Sweatshop of One",
        category = "Professions",
        icon = "Interface\\Icons\\Trade_BlackSmithing",
        goal = 150,
        desc = "Naa skill 150 i en hvilken som helst profession.",
        aiText = "150 skill! You're practically a dwarven factory all by yourself.",
        reward = "Gold Artisan Box (Contains 1 invisible clap)",
    },
    {
        id = "prof_skill_225",
        name = "Questionable Legality",
        category = "Professions",
        icon = "Interface\\Icons\\Trade_Alchemy",
        goal = 225,
        desc = "Naa skill 225 i en hvilken som helst profession.",
        aiText = "225 skill! Three different intergalactic safety boards just put you on a watchlist.",
        reward = "Permit to Craft 'Totally Safe' Gear",
    },
    {
        id = "prof_skill_300",
        name = "Syndicate-Certified Master",
        category = "Professions",
        icon = "Interface\\Icons\\INV_Misc_Gem_01",
        goal = 300,
        desc = "Naa skill 300 i en hvilken som helst profession.",
        aiText = "MAX SKILL 300! You have mastered the art of turning vendor trash into profit.",
        reward = "Platinum Guild Stamp",
    },
    {
        id = "gather_herb",
        name = "Definitely Medicinal Herbs",
        category = "Professions",
        icon = "Interface\\Icons\\Trade_Herbalism",
        goal = 1,
        desc = "Stig i Herbalism eller pluk en urt.",
        aiText = "Picking flowers in a murder dungeon. Sure, tell yourself it's for 'potions', Crawler.",
        reward = "Pollen Allergies",
    },
    {
        id = "gather_mine",
        name = "Rock and Stone, Crawler!",
        category = "Professions",
        icon = "Interface\\Icons\\Trade_Mining",
        goal = 1,
        desc = "Stig i Mining eller hug en aare.",
        aiText = "Hitting rocks with a pickaxe until shiny metal falls out. Peak civilization.",
        reward = "Slightly Chipped Pickaxe",
    },
    {
        id = "gather_skin",
        name = "Taxidermy Enthusiast",
        category = "Professions",
        icon = "Interface\\Icons\\INV_Misc_Pelt_Wolf_01",
        goal = 1,
        desc = "Stig i Skinning eller flaa et dyr.",
        aiText = "Nothing goes to waste in the dungeon! Especially not that bear's pants.",
        reward = "Leather-Scented Cologne",
    },
    {
        id = "craft_engineering",
        name = "Goblin-Grade Explosives",
        category = "Professions",
        icon = "Interface\\Icons\\INV_Misc_Bomb_02",
        goal = 1,
        desc = "Stig i Engineering.",
        aiText = "Engineering! Carl literally just shed a tear of joy. Blow something up immediately.",
        reward = "Cookbook Recipe: 'Do Not Shake'",
    },
    {
        id = "craft_alchemy",
        name = "Brewing Questionable Liquids",
        category = "Professions",
        icon = "Interface\\Icons\\INV_Potion_54",
        goal = 1,
        desc = "Stig i Alchemy.",
        aiText = "Drinking mysterious glowing fluids you mixed in a dirty vial. What could go wrong?",
        reward = "Purple Tongue (Temporary)",
    },
    {
        id = "craft_enchanting",
        name = "Sparkly Magic Dust",
        category = "Professions",
        icon = "Interface\\Icons\\Trade_Engraving",
        goal = 1,
        desc = "Stig i Enchanting.",
        aiText = "Turning perfectly good loot into glitter so your sword glows. Princess Donut approves!",
        reward = "Glitter That Never Washes Off",
    },
    {
        id = "craft_blacksmithing",
        name = "Hammer Time",
        category = "Professions",
        icon = "Interface\\Icons\\INV_Hammer_20",
        goal = 1,
        desc = "Stig i Blacksmithing.",
        aiText = "CLANG! CLANG! CLANG! Congratulations, you just woke up every mob on the floor.",
        reward = "Ringing Ears",
    },
    {
        id = "craft_tailoring",
        name = "Donut's Personal Seamstress",
        category = "Professions",
        icon = "Interface\\Icons\\Trade_Tailoring",
        goal = 1,
        desc = "Stig i Tailoring.",
        aiText = "Tailoring! Make sure the stitching is straight, Crawler — Donut is inspecting the seams.",
        reward = "Golden Thimble",
    },
    {
        id = "craft_leatherworking",
        name = "Wearing Your Enemies",
        category = "Professions",
        icon = "Interface\\Icons\\Trade_LeatherWorking",
        goal = 1,
        desc = "Stig i Leatherworking.",
        aiText = "Turning the creatures who tried to eat you into a fashionable vest. Brutal.",
        reward = "New-Armor Smell",
    },

    -- ========================================================
    -- PROGRESSION & SURVIVAL
    -- ========================================================
    {
        id = "death_1",
        name = "You Will Not Break Me",
        category = "Progression",
        icon = "Interface\\Icons\\Ability_Rogue_FeignDeath",
        goal = 1,
        desc = "Doe for foerste gang.",
        aiText = "Oh, you died! Don't worry, the corpse run builds character. And ratings.",
        reward = "A Sympathetic Pat on the Head",
    },
    {
        id = "death_10",
        name = "Floor Texture Inspector",
        category = "Progression",
        icon = "Interface\\Icons\\INV_Misc_Bone_HumanSkull_01",
        goal = 10,
        desc = "Doe 10 gange.",
        aiText = "Ten deaths. You have personally inspected the floor textures of Azeroth up close.",
        reward = "Bronze Gravestone Polish",
    },
    {
        id = "death_25",
        name = "Spirit Healer's Best Customer",
        category = "Progression",
        icon = "Interface\\Icons\\Spell_Holy_Resurrection",
        goal = 25,
        desc = "Doe 25 gange.",
        aiText = "25 deaths! The Spirit Healer knows your coffee order by heart now, Crawler.",
        reward = "Frequent Ghost Punch-Card",
    },
    {
        id = "level_up_1",
        name = "Ding! Still Alive!",
        category = "Progression",
        icon = "Interface\\Icons\\Spell_Holy_PowerInfusion",
        goal = 1,
        desc = "Stig 1 level.",
        aiText = "You leveled up! The System AI begrudgingly acknowledges your continued existence.",
        reward = "+1 To Not Dying Instantly",
    },
    {
        id = "level_10",
        name = "Double Digits, Baby!",
        category = "Progression",
        icon = "Interface\\Icons\\Ability_Warrior_VictoryRush",
        goal = 10,
        desc = "Naa Level 10.",
        aiText = "Level 10! Talent points unlocked — time to actually read your Cookbook.",
        reward = "Bronze Crawler Pin",
    },
    {
        id = "level_20",
        name = "Surviving Floor 2",
        category = "Progression",
        icon = "Interface\\Icons\\Ability_Seal",
        goal = 20,
        desc = "Naa Level 20.",
        aiText = "Level 20! You've outlived 60% of the tutorial crawlers. Don't get cocky.",
        reward = "Slightly Stale Ration Bar",
    },
    {
        id = "level_30",
        name = "Halfway to Godhood",
        category = "Progression",
        icon = "Interface\\Icons\\Ability_Mount_RidingHorse",
        goal = 30,
        desc = "Naa Level 30.",
        aiText = "Level 30! Time for big class quests and pretending you know your rotation.",
        reward = "Silver Crawler Badge",
    },
    {
        id = "level_40",
        name = "Mid-Crawl Crisis",
        category = "Progression",
        icon = "Interface\\Icons\\Ability_Mount_Charger",
        goal = 40,
        desc = "Naa Level 40.",
        aiText = "Level 40! Time to empty your wallet on a mount and pretend you're financially responsible.",
        reward = "Empty Coin Purse",
    },
    {
        id = "level_50",
        name = "Almost Out of the Woods",
        category = "Progression",
        icon = "Interface\\Icons\\INV_Misc_Map_01",
        goal = 50,
        desc = "Naa Level 50.",
        aiText = "Level 50! Only ten levels left before the real suffering begins.",
        reward = "Gold Survival Certificate",
    },
    {
        id = "level_60",
        name = "Endgame Survivor",
        category = "Progression",
        icon = "Interface\\Icons\\INV_Crown_01",
        goal = 60,
        desc = "Naa Level 60.",
        aiText = "LEVEL 60! Max level reached! You survived the crawl — now go wipe in raids.",
        reward = "Celestial Box (Filled with Raid Repair Bills)",
    },
    {
        id = "quest_10",
        name = "Errand Runner of the Crawl",
        category = "Progression",
        icon = "Interface\\Icons\\INV_Misc_Note_01",
        goal = 10,
        desc = "Aflever 10 quests.",
        aiText = "10 quests turned in! You really do whatever random strangers with yellow exclamation marks tell you, huh?",
        reward = "Bronze Errand-Boy Medal",
    },
    {
        id = "quest_50",
        name = "Professional Yes-Man",
        category = "Progression",
        icon = "Interface\\Icons\\INV_Scroll_03",
        goal = 50,
        desc = "Aflever 50 quests.",
        aiText = "50 quests! If an NPC asked you to jump into a volcano for 14 silver, you'd ask how deep.",
        reward = "Silver Clipboard",
    },
    {
        id = "quest_150",
        name = "NPC's Best Friend",
        category = "Progression",
        icon = "Interface\\Icons\\INV_Letter_15",
        goal = 150,
        desc = "Aflever 150 quests.",
        aiText = "150 quests completed! Every innkeeper on the continent has your picture behind the bar.",
        reward = "Gold Exclamation Mark Hat",
    },

    -- ========================================================
    -- SOCIAL, DUNGEONS & LOOT
    -- ========================================================
    {
        id = "loot_rare",
        name = "Princess Donut Approves",
        category = "Social & Loot",
        icon = "Interface\\Icons\\INV_Box_01",
        goal = 1,
        desc = "Loot et Rare (blaat) eller Epic (lilla) item.",
        aiText = "Ooh, shiny loot! Princess Donut demands you equip it immediately — unless it's hideous.",
        reward = "10 Seconds of Group Jealousy",
    },
    {
        id = "loot_epic",
        name = "CELESTIAL LOOT BOX!",
        category = "Social & Loot",
        icon = "Interface\\Icons\\INV_Box_04",
        goal = 1,
        desc = "Loot et Epic (lilla) item.",
        aiText = "PURPLE LOOT!! Cue the confetti cannons! Every other crawler in the zone hates you right now!",
        reward = "Unchecked Ego Boost",
    },
    {
        id = "gold_10",
        name = "Not Completely Broke",
        category = "Social & Loot",
        icon = "Interface\\Icons\\INV_Misc_Coin_01",
        goal = 1,
        desc = "Hav mindst 10 Guld i tasken.",
        aiText = "10 Gold! Look at Mr. Moneybags over here, able to afford BOTH repairs AND water.",
        reward = "Financial Literacy Pamphlet",
    },
    {
        id = "gold_100",
        name = "Sponsor Money Rolling In",
        category = "Social & Loot",
        icon = "Interface\\Icons\\INV_Misc_Coin_02",
        goal = 1,
        desc = "Hav mindst 100 Guld i tasken.",
        aiText = "100 GOLD! The Syndicate tax collectors have just entered the chat.",
        reward = "Gold-Plated Monocle",
    },
    {
        id = "enter_dungeon",
        name = "Welcome to the Next Floor",
        category = "Social & Loot",
        icon = "Interface\\Icons\\INV_Misc_Key_03",
        goal = 1,
        desc = "Traed ind i en 5-mands Dungeon.",
        aiText = "Entering a dungeon! Remember the golden rule: don't stand in fire, and blame the healer.",
        reward = "One (1) Fresh Wipe Permit",
    },
    {
        id = "enter_raid",
        name = "Floor 9: Faction Wars",
        category = "Social & Loot",
        icon = "Interface\\Icons\\INV_BannerPVP_02",
        goal = 1,
        desc = "Traed ind i en Raid-instans.",
        aiText = "A RAID! Dozens of crawlers yelling over each other while a boss deletes the melee. Peak cinema!",
        reward = "Complimentary Repair Bot Coupon",
    },
    {
        id = "join_group",
        name = "The Royal Court Assembles",
        category = "Social & Loot",
        icon = "Interface\\Icons\\Achievement_GuildPerk_EverybodysFriend",
        goal = 1,
        desc = "Tilslut dig en Party eller Raid.",
        aiText = "You made friends! Or at least temporary meat-shields. Either way, good for survival!",
        reward = "Shared Blame Certificate",
    },
    {
        id = "player_killer_1",
        name = "Marked for Blood",
        category = "Combat",
        icon = "Interface\\Icons\\INV_Misc_Bone_Skull_02",
        goal = 1,
        desc = "Faa dit foerste Player Killer Skull (draeb en fjendtlig spiller i PvP).",
        aiText = "YOU KILLED ANOTHER CRAWLER?! A shiny red Player Killer Skull now floats above your head. The ratings are INSANE!",
        reward = "Player Killer Skull (Crimson Edition)",
    },
    {
        id = "player_killer_10",
        name = "Most Wanted Crawler",
        category = "Combat",
        icon = "Interface\\Icons\\Ability_Creature_Cursed_02",
        goal = 10,
        desc = "Saml 10 Player Killer Skulls i PvP.",
        aiText = "TEN Player Killer Skulls! Half the dungeon wants your head on a pike. Carl would tell you to run.",
        reward = "Bounty Board VIP Poster",
    },
}

-- Build lookup by ID
NS.AchievementById = {}
for _, ach in ipairs(NS.Achievements) do
    NS.AchievementById[ach.id] = ach
end

function NS.InitAchievementsDB()
    if not NS.DB then return end
    if NS.DB.enableAchievements == nil then
        NS.DB.enableAchievements = true
    end
    if NS.DB.achCategory == nil then
        NS.DB.achCategory = "Alle"
    end
    if NS.DB.announceMode == nil then
        NS.DB.announceMode = "off" -- "off", "party", "guild", "say"
    end
    if type(NS.DB.achProgress) ~= "table" then
        NS.DB.achProgress = {}
    end
    if type(NS.DB.achUnlocked) ~= "table" then
        NS.DB.achUnlocked = {}
    end

    -- Auto-clean any level milestone achievements above the character's actual level
    local curLvl = (UnitLevel and UnitLevel("player")) or 0
    if curLvl > 0 then
        local lvlIds = {
            { "level_10", 10 }, { "level_20", 20 }, { "level_30", 30 },
            { "level_40", 40 }, { "level_50", 50 }, { "level_60", 60 },
        }
        for _, pair in ipairs(lvlIds) do
            local lid, req = pair[1], pair[2]
            if curLvl < req then
                NS.DB.achUnlocked[lid] = nil
                if (NS.DB.achProgress[lid] or 0) > curLvl then
                    NS.DB.achProgress[lid] = curLvl
                end
            end
        end
    end
end

function NS.IsAchievementsEnabled()
    return NS.DB and NS.DB.enableAchievements ~= false
end

function NS.GetAchievementProgress(id)
    if not NS.DB or not NS.DB.achProgress then return 0 end
    return NS.DB.achProgress[id] or 0
end

function NS.IsAchievementUnlocked(id)
    if not NS.DB or not NS.DB.achUnlocked then return false end
    return NS.DB.achUnlocked[id] ~= nil
end

function NS.GetAchievementCounts()
    local unlocked = 0
    for _, ach in ipairs(NS.Achievements) do
        if NS.IsAchievementUnlocked(ach.id) then
            unlocked = unlocked + 1
        end
    end
    return unlocked, #NS.Achievements
end

function NS.AnnounceAchievementToChat(ach)
    if not ach or not NS.DB then return end
    local mode = NS.DB.announceMode or "off"
    if mode == "off" then return end

    local channel = nil
    if mode == "party" then
        if IsInRaid and IsInRaid() then
            channel = "RAID"
        elseif IsInGroup and IsInGroup() then
            channel = "PARTY"
        end
    elseif mode == "guild" then
        if IsInGuild and IsInGuild() then
            channel = "GUILD"
        end
    end

    if not channel then return end

    -- Plain text only (WoW rejects |c color escapes in SendChatMessage)
    local msg = string.format("[Cookbook] NEW ACHIEVEMENT: [%s] — \"%s\" (Reward: %s)", ach.name or "", ach.aiText or "", ach.reward or "")
    if #msg > 250 then
        msg = msg:sub(1, 247) .. "..."
    end

    if C_ChatInfo and C_ChatInfo.SendChatMessage then
        pcall(C_ChatInfo.SendChatMessage, msg, channel)
    elseif SendChatMessage then
        pcall(SendChatMessage, msg, channel)
    end
end

function NS.CycleAnnounceMode()
    if not NS.DB then return end
    local order = { "off", "party", "guild" }
    local cur = NS.DB.announceMode or "off"
    local nextMode = "off"
    for i, m in ipairs(order) do
        if m == cur then
            nextMode = order[(i % #order) + 1]
            break
        end
    end
    NS.DB.announceMode = nextMode
    NS.Print(string.format(NS.L("ANNOUNCE_SET"), nextMode:upper()))
    if NS.RefreshUI then NS.RefreshUI() end
end

function NS.UnlockAchievement(id)
    if not NS.IsAchievementsEnabled() then return end
    local ach = NS.AchievementById[id]
    if not ach then return end
    if NS.IsAchievementUnlocked(id) then return end

    NS.DB.achProgress[id] = ach.goal
    NS.DB.achUnlocked[id] = date("%Y-%m-%d %H:%M")

    -- Optional DCC Fanfare Sound
    if NS.DB.achSound ~= false and PlaySound then
        local soundId = (SOUNDKIT and (SOUNDKIT.UI_EPICLOOT_TOAST or SOUNDKIT.IG_QUEST_LIST_COMPLETE)) or 8959
        pcall(PlaySound, soundId, "Master")
    end

    NS.Print(string.format("|cffffd100NEW ACHIEVEMENT!|r |cffff8c00[%s]|r — %s |cffaaaaaa(Reward: %s)|r", ach.name, ach.aiText, ach.reward))
    NS.AnnounceAchievementToChat(ach)
    if NS.BroadcastCrawlerHello then
        NS.BroadcastCrawlerHello(false)
    end
    if NS.ShowAchievementPopup then
        NS.ShowAchievementPopup(ach)
    end
    if NS.RefreshUI and (NS.DB.activeTab == "achievements" or NS.DB.activeTab == "crawlers") then
        NS.RefreshUI()
    end
end

local LOOT_BOX_TIERS = {
    { tier = "BRONZE BOX",    color = "|cffcd7f32", weight = 40 },
    { tier = "SILVER BOX",    color = "|cffc0c0c0", weight = 30 },
    { tier = "GOLD BOX",      color = "|cffffd700", weight = 18 },
    { tier = "PLATINUM BOX",  color = "|cff80e5ff", weight = 9  },
    { tier = "CELESTIAL BOX", color = "|cffff66ff", weight = 3  },
}

local LOOT_BOX_ITEMS = {
    "A slightly damp pair of Heart-Patterned Boxer Shorts",
    "Princess Donut's Unsolicited Fashion Critique (Signed)",
    "1x Suspiciously Warm Goblin Dynamite Stick",
    "Mordecai's Guide to Not Dying on Floor 3 (Missing Pages 1-40)",
    "A Glowing Coupon for 10% Off at the Desperado Club",
    "Mongo's Favorite Chew Toy (Still Slightly Radioactive)",
    "A Tiny Crown That Only Fits a Persian Cat",
    "System AI's Personal Foot-Care Voucher (Do Not Ask)",
    "One (1) Unexplained Exploding Ham Sandwich",
    "A Jar of Condensed Raid Leader Tears",
    "Anarchist's Invisible Ink (Mostly Just Water)",
    "1x 'I Survived the Crawl' Bumper Sticker",
}

function NS.OpenDCCLootBox(ach)
    if NS.DB then
        NS.DB.boxesOpened = (NS.DB.boxesOpened or 0) + 1
    end
    if NS.DB and NS.DB.achSound ~= false and PlaySound then
        local snd = (SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON) or 856
        pcall(PlaySound, snd, "Master")
    end

    local roll = math.random(1, 100)
    local acc = 0
    local chosen = LOOT_BOX_TIERS[1]
    for _, t in ipairs(LOOT_BOX_TIERS) do
        acc = acc + t.weight
        if roll <= acc then
            chosen = t
            break
        end
    end

    local item = LOOT_BOX_ITEMS[math.random(1, #LOOT_BOX_ITEMS)]
    local rewardStr = (ach and ach.reward and ach.reward ~= "") and (ach.reward .. " + " .. item) or item
    NS.Print(string.format("|cffffd100LOOT BOX OPENED!|r %s[%s]|r — |cffffffff%s|r |cffaaaaaa(Total Boxes: %d)|r",
        chosen.color, chosen.tier, rewardStr, (NS.DB and NS.DB.boxesOpened) or 1))
    return chosen.tier, chosen.color, rewardStr
end

function NS.IncrementAchievement(id, amount)
    if not NS.IsAchievementsEnabled() then return end
    local ach = NS.AchievementById[id]
    if not ach or NS.IsAchievementUnlocked(id) then return end

    amount = amount or 1
    local cur = (NS.DB.achProgress[id] or 0) + amount
    NS.DB.achProgress[id] = cur
    if cur >= ach.goal then
        NS.UnlockAchievement(id)
    end
end

function NS.SetAchievementProgress(id, value)
    if not NS.IsAchievementsEnabled() then return end
    local ach = NS.AchievementById[id]
    if not ach or NS.IsAchievementUnlocked(id) then return end

    local cur = NS.DB.achProgress[id] or 0
    if value > cur then
        NS.DB.achProgress[id] = value
        if value >= ach.goal then
            NS.UnlockAchievement(id)
        end
    end
end

-- ============================================================
-- EVENT TRACKER (Completely unregisters when opted out!)
-- ============================================================
local achFrame = CreateFrame("Frame")
local jumpHooked = false

local function CheckMoneyAchievements()
    if not NS.IsAchievementsEnabled() or not GetMoney then return end
    local copper = GetMoney() or 0
    if copper >= 100000 then -- 10g
        NS.UnlockAchievement("gold_10")
    end
    if copper >= 1000000 then -- 100g
        NS.UnlockAchievement("gold_100")
    end
end

local function CheckInstanceAchievements()
    if not NS.IsAchievementsEnabled() or not IsInInstance then return end
    local inInst, instType = IsInInstance()
    if inInst then
        if instType == "party" then
            NS.UnlockAchievement("enter_dungeon")
        elseif instType == "raid" then
            NS.UnlockAchievement("enter_raid")
        end
    end
end

local lastKillTime = 0
local function HandleKill()
    local now = GetTime()
    if (now - lastKillTime) < 0.25 then return end
    lastKillTime = now

    NS.IncrementAchievement("kill_1", 1)
    NS.IncrementAchievement("kill_50", 1)
    NS.IncrementAchievement("kill_250", 1)
    NS.IncrementAchievement("kill_1000", 1)

    -- Barefoot check (Inventory Slot 8 = Feet)
    if GetInventoryItemID and GetInventoryItemID("player", 8) == nil then
        NS.UnlockAchievement("barefoot_kill")
        NS.IncrementAchievement("barefoot_10", 1)
    end

    -- No-pants check (Inventory Slot 7 = Legs)
    if GetInventoryItemID and GetInventoryItemID("player", 7) == nil then
        NS.UnlockAchievement("naked_kill")
    end

    -- Under 10% HP close call! (Safe against WoW 1.60.1 secret values)
    local okHp, isLow = pcall(function()
        local hp = UnitHealth("player")
        local maxHp = UnitHealthMax("player")
        if issecretvalue and (issecretvalue(hp) or issecretvalue(maxHp)) then return false end
        return type(hp) == "number" and type(maxHp) == "number" and hp > 0 and maxHp > 0 and (hp / maxHp) <= 0.10
    end)
    if okHp and isLow then
        NS.UnlockAchievement("close_call")
    end

    -- Check target metadata if target is dead/dying
    if UnitExists("target") then
        local cType = UnitCreatureType("target")
        local cClass = UnitClassification("target")
        if cType == "Critter" then
            NS.IncrementAchievement("critter_10", 1)
            NS.IncrementAchievement("critter_50", 1)
        elseif cType == "Beast" then
            NS.IncrementAchievement("beast_25", 1)
            NS.IncrementAchievement("beast_100", 1)
        elseif cType == "Undead" then
            NS.IncrementAchievement("undead_25", 1)
            NS.IncrementAchievement("undead_100", 1)
        elseif cType == "Demon" then
            NS.IncrementAchievement("demon_15", 1)
            NS.IncrementAchievement("demon_50", 1)
        elseif cType == "Humanoid" then
            NS.IncrementAchievement("humanoid_50", 1)
            NS.IncrementAchievement("humanoid_200", 1)
        elseif cType == "Elemental" then
            NS.IncrementAchievement("elemental_20", 1)
        elseif cType == "Dragonkin" then
            NS.IncrementAchievement("dragonkin_15", 1)
        elseif cType == "Giant" then
            NS.IncrementAchievement("giant_10", 1)
        elseif cType == "Mechanical" then
            NS.IncrementAchievement("mechanical_15", 1)
        end

        if cClass == "worldboss" or cClass == "rare" or cClass == "rareelite" then
            NS.UnlockAchievement("boss_1")
            NS.IncrementAchievement("boss_10", 1)
        end
    end
end

achFrame:SetScript("OnEvent", function(self, event, ...)
    if not NS.IsAchievementsEnabled() then return end

    if event == "CHAT_MSG_COMBAT_HOSTILE_DEATH" then
        local msg = select(1, ...)
        if type(msg) == "string" and (msg:find("dies") or msg:find("slain")) then
            HandleKill()
        end
    elseif event == "CHAT_MSG_COMBAT_XP_GAIN" then
        local msg = select(1, ...)
        -- Only count mob-kill XP ("X dies, you gain Y experience."), NEVER quest turn-in XP!
        if type(msg) == "string" and msg:find("dies") then
            HandleKill()
        end
    elseif event == "PLAYER_DEAD" then
        NS.IncrementAchievement("death_1", 1)
        NS.IncrementAchievement("death_10", 1)
        NS.IncrementAchievement("death_25", 1)
    elseif event == "PLAYER_LEVEL_UP" then
        local lvlArg = select(1, ...)
        local newLvl = tonumber(lvlArg) or (UnitLevel and UnitLevel("player")) or 1
        if newLvl < 1 or newLvl > 60 then
            newLvl = (UnitLevel and UnitLevel("player")) or 1
        end
        NS.IncrementAchievement("level_up_1", 1)
        NS.SetAchievementProgress("level_10", newLvl)
        NS.SetAchievementProgress("level_20", newLvl)
        NS.SetAchievementProgress("level_30", newLvl)
        NS.SetAchievementProgress("level_40", newLvl)
        NS.SetAchievementProgress("level_50", newLvl)
        NS.SetAchievementProgress("level_60", newLvl)
    elseif event == "QUEST_TURNED_IN" then
        NS.IncrementAchievement("quest_10", 1)
        NS.IncrementAchievement("quest_50", 1)
        NS.IncrementAchievement("quest_150", 1)
    elseif event == "PLAYER_MONEY" then
        CheckMoneyAchievements()
    elseif event == "PLAYER_ENTERING_WORLD" then
        CheckInstanceAchievements()
        CheckMoneyAchievements()
    elseif event == "GROUP_ROSTER_UPDATE" then
        if IsInGroup and IsInGroup() then
            NS.UnlockAchievement("join_group")
        end
    elseif event == "CHAT_MSG_YELL" then
        local _, sender = ...
        local pName = UnitName("player")
        if sender and pName and sender:find("^" .. pName) then
            NS.UnlockAchievement("yell_chat")
        end
    elseif event == "CHAT_MSG_TEXT_EMOTE" then
        local msg, sender = ...
        local pName = UnitName("player")
        if msg and sender and pName and sender:find("^" .. pName) and msg:lower():find("dance") then
            NS.UnlockAchievement("dance_emote")
        end
    elseif event == "UNIT_SPELLCAST_SUCCEEDED" then
        local unit, _, spellId = ...
        if unit ~= "player" then return end
        if spellId == 818 then -- Basic Campfire
            NS.UnlockAchievement("campfire_1")
            NS.IncrementAchievement("campfire_10", 1)
        elseif spellId == 8690 then -- Hearthstone
            NS.UnlockAchievement("hearthstone_use")
        elseif spellId == 7620 or spellId == 7731 or spellId == 7732 or spellId == 18248 or spellId == 33095 then
            NS.UnlockAchievement("fishing_1")
        else
            local spellName = GetSpellInfo and GetSpellInfo(spellId)
            if spellName then
                local low = spellName:lower()
                if low:find("campfire") or low:find("cooking fire") then
                    NS.UnlockAchievement("campfire_1")
                    NS.IncrementAchievement("campfire_10", 1)
                elseif low:find("hearthstone") then
                    NS.UnlockAchievement("hearthstone_use")
                elseif low:find("bandage") then
                    NS.UnlockAchievement("firstaid_1")
                elseif low:find("fishing") then
                    NS.UnlockAchievement("fishing_1")
                elseif low:find("herb gathering") then
                    NS.UnlockAchievement("gather_herb")
                elseif low:find("mining") then
                    NS.UnlockAchievement("gather_mine")
                elseif low:find("skinning") then
                    NS.UnlockAchievement("gather_skin")
                end
            end
        end
    elseif event == "CHAT_MSG_SKILL" then
        local msg = select(1, ...) or ""
        local skillName, skillVal = msg:match("skill in (.-) has increased to (%d+)")
        skillVal = tonumber(skillVal)
        if skillName and skillVal then
            local low = skillName:lower()
            local isProfession = false
            if low:find("cooking") then
                isProfession = true
                NS.UnlockAchievement("campfire_1")
                NS.SetAchievementProgress("cooking_50", skillVal)
                NS.SetAchievementProgress("cooking_150", skillVal)
            elseif low:find("first aid") then
                isProfession = true
                NS.UnlockAchievement("firstaid_1")
                NS.SetAchievementProgress("firstaid_150", skillVal)
            elseif low:find("fishing") then
                isProfession = true
                NS.UnlockAchievement("fishing_1")
                NS.SetAchievementProgress("fishing_100", skillVal)
            elseif low:find("herbalism") then
                isProfession = true
                NS.UnlockAchievement("gather_herb")
            elseif low:find("mining") then
                isProfession = true
                NS.UnlockAchievement("gather_mine")
            elseif low:find("skinning") then
                isProfession = true
                NS.UnlockAchievement("gather_skin")
            elseif low:find("engineering") then
                isProfession = true
                NS.UnlockAchievement("craft_engineering")
            elseif low:find("alchemy") then
                isProfession = true
                NS.UnlockAchievement("craft_alchemy")
            elseif low:find("enchanting") then
                isProfession = true
                NS.UnlockAchievement("craft_enchanting")
            elseif low:find("blacksmithing") then
                isProfession = true
                NS.UnlockAchievement("craft_blacksmithing")
            elseif low:find("tailoring") then
                isProfession = true
                NS.UnlockAchievement("craft_tailoring")
            elseif low:find("leatherworking") then
                isProfession = true
                NS.UnlockAchievement("craft_leatherworking")
            elseif low:find("jewelcrafting") or low:find("inscription") then
                isProfession = true
            end

            -- Only count actual Professions (ignore Weapon Skills, Defense, Riding, etc.)
            if isProfession then
                NS.SetAchievementProgress("prof_skill_75", skillVal)
                NS.SetAchievementProgress("prof_skill_150", skillVal)
                NS.SetAchievementProgress("prof_skill_225", skillVal)
                NS.SetAchievementProgress("prof_skill_300", skillVal)
            end
        end
    elseif event == "CHAT_MSG_LOOT" then
        local msg = select(1, ...) or ""
        if msg:find("You receive loot:") or msg:find("You won:") then
            if msg:find("|cffa335ee") then
                NS.UnlockAchievement("loot_rare")
                NS.UnlockAchievement("loot_epic")
            elseif msg:find("|cff0070dd") then
                NS.UnlockAchievement("loot_rare")
            end
        end
    end
end)

local function SafeRegister(frame, ev)
    pcall(frame.RegisterEvent, frame, ev)
end

function NS.UpdateAchievementEvents()
    achFrame:UnregisterAllEvents()
    if NS.IsAchievementsEnabled() then
        -- Note: COMBAT_LOG_EVENT_UNFILTERED is restricted in WoW: Forever 1.60.1
        SafeRegister(achFrame, "CHAT_MSG_COMBAT_HOSTILE_DEATH")
        SafeRegister(achFrame, "CHAT_MSG_COMBAT_XP_GAIN")
        SafeRegister(achFrame, "PLAYER_DEAD")
        SafeRegister(achFrame, "PLAYER_LEVEL_UP")
        SafeRegister(achFrame, "QUEST_TURNED_IN")
        SafeRegister(achFrame, "PLAYER_MONEY")
        SafeRegister(achFrame, "PLAYER_ENTERING_WORLD")
        SafeRegister(achFrame, "GROUP_ROSTER_UPDATE")
        SafeRegister(achFrame, "CHAT_MSG_YELL")
        SafeRegister(achFrame, "CHAT_MSG_TEXT_EMOTE")
        SafeRegister(achFrame, "UNIT_SPELLCAST_SUCCEEDED")
        SafeRegister(achFrame, "CHAT_MSG_SKILL")
        SafeRegister(achFrame, "CHAT_MSG_LOOT")

        if not jumpHooked and hooksecurefunc and JumpOrAscendStart then
            jumpHooked = true
            hooksecurefunc("JumpOrAscendStart", function()
                if NS.IsAchievementsEnabled() and (not IsFlying or not IsFlying()) and (not IsSwimming or not IsSwimming()) then
                    NS.IncrementAchievement("jump_100", 1)
                end
            end)
        end
    end
end

function NS.ResetAchievements()
    if not NS.DB then return end
    NS.DB.achProgress = {}
    NS.DB.achUnlocked = {}
    NS.Print(NS.L("ACH_RESET_MSG"))
    if NS.RefreshUI then NS.RefreshUI() end
end

function NS.SetAchievementsEnabled(enabled)
    if not NS.DB then return end
    NS.DB.enableAchievements = enabled and true or false
    NS.UpdateAchievementEvents()
    if NS.DB.enableAchievements then
        NS.Print(NS.L("ACH_ENABLED_MSG"))
    else
        NS.Print(NS.L("ACH_DISABLED_MSG"))
    end
    if NS.RefreshUI then NS.RefreshUI() end
end
