
local module = {}


local NOR, WAT, ELE, ICE, FLY, ROC, BUG, POI, PSY, GHO, STE, DAR, DRA, FAI, SHA, FIR, GRA, FIG, GRO, nan =
	"Normal", "Water", "Electric", "Ice", "Flying", "Rock", "Bug", "Poison", "Psychic", "Ghost", "Steel",
	"Dark", "Dragon", "Fairy", "Shadow", "Fire", "Grass", "Fighting", "Ground", "None"


-- Generally:
-- Speed = main series speed/2 (for fully evolved mons, min 25)
-- Health =
--     200-450 for first stage ((X - -) or (X -))
--     300-500 for middle stage ((- X -))
--     350-750 for fully evolved 2-stage or 1-stage ((- X) or (X))
--     400-850 for fully evolved 3-stage or legendary ((- - X) or (X))
--     550-1000 for mega evolved
-- Moves =
--     1-4 for first stage ((X - -) or (X -))
--     3-5 for middle stage ((- X -))
--     4-7 for fully evolved 2-stage or 1-stage ((- X) or (X))
--     4-7 for fully evolved 3-stage or legendary ((- - X) or (X))
--     5-9 for mega evolved

module.MonStats = {
	-- name = [hp, speed, moves=[]]
	["Default"] = {Types={nan,nan}, HP=5, Speed=16, Moves={}},



	["Bulbasaur"] = {Types={GRA,POI}, HP=300, Speed=22, Moves={"Vine Whip", "Poison Powder"}},
	["Ivysaur"] = {Types={GRA,POI}, HP=430, Speed=30, Moves={"Vine Whip", "Poison Powder", "Razor Leaf", "Giga Drain"}},
	["Venusaur"] = {Types={GRA,POI}, HP=700, Speed=40, Moves={"Vine Whip", "Poison Powder", "Razor Leaf", "Giga Drain", "Power Whip", "Frenzy Plant"}},

	["Charmander"] = {Types={FIR,nan}, HP=220, Speed=32, Moves={"Scratch", "Ember"}},
	["Charmeleon"] = {Types={FIR,nan}, HP=360, Speed=40, Moves={"Scratch", "Ember", "Dragon Claw", "Flame Burst"}},
	["Charizard"] = {Types={FIR,FLY}, HP=600, Speed=50, Moves={"Scratch", "Ember", "Dragon Claw", "Flame Burst", "Fly", "Blast Burn"}},

	["Squirtle"] = {Types={WAT,nan}, HP=360, Speed=21, Moves={"Bubble", "Water Pulse"}},
	["Wartortle"] = {Types={WAT,nan}, HP=490, Speed=29, Moves={"Bubble", "Water Pulse", "Aqua Tail", "Iron Defense"}},
	["Blastoise"] = {Types={WAT,nan}, HP=780, Speed=39, Moves={"Bubble", "Water Pulse", "Aqua Tail", "Iron Defense", "Water Spout", "Hydro Cannon"}},

	["Caterpie"] = {Types={BUG,nan}, HP=250, Speed=23, Moves={"Tackle", "String Shot"}},
	["Metapod"] = {Types={BUG,nan}, HP=450, Speed=15, Moves={"Tackle", "String Shot", "Harden"}},
	["Butterfree"] = {Types={BUG,FLY}, HP=530, Speed=35, Moves={"Tackle", "String Shot", "Harden", "Confusion", "Mega Drain", "Bug Buzz"}},

	["Weedle"] = {Types={BUG,POI}, HP=250, Speed=25, Moves={"Poison Sting"}},
	["Kakuna"] = {Types={BUG,POI}, HP=450, Speed=18, Moves={"Poison Sting", "Harden"}},
	["Beedrill"] = {Types={BUG,POI}, HP=530, Speed=38, Moves={"Poison Sting", "Harden", "Agility", "Struggle Bug", "Twineedle", "Acrobatics"}},

	["Sandshrew"] = {Types={GRO,nan}, HP=270, Speed=20, Moves={"Fury Swipes", "Mud Slap", "Earth Power"}},
	["Sandslash"] = {Types={GRO,nan}, HP=580, Speed=33, Moves={"Fury Swipes", "Mud Slap", "Earth Power", "Rock Slide", "Crush Claw"}},

	["Oddish"] = {Types={GRA,POI}, HP=510, Speed=25, Moves={"Acid", "Giga Drain", "Skull Bash", "Solar Beam"}},
	-- do -10 speed -200 hp and remove latter 3 moves

	["Diglett"] = {Types={GRO,nan}, HP=200, Speed=48, Moves={"Earthquake", "Rock Slide"}},
	["Dugtrio"] = {Types={GRO,nan}, HP=400, Speed=60, Moves={"Earthquake", "Rock Slide", "Thrash", "Earth Power", "Rock Blast"}},

	["Geodude"] = {Types={ROC,GRO}, HP=370, Speed=10, Moves={"Rollout", "Magnitude"}},
	["Graveler"] = {Types={ROC,GRO}, HP=450, Speed=18, Moves={"Rollout", "Magnitude", "Defense Curl", "Rock Blast", "Bulldoze"}},
	["Golem"] = {Types={ROC,GRO}, HP=800, Speed=25, Moves={"Rollout", "Magnitude", "Defense Curl", "Rock Blast", "Bulldoze", "Stone Edge", "Explosion"}},

	["Gastly"] = {Types={GHO,POI}, HP=220, Speed=40, Moves={"Night Shade", "Lick"}},
	["Haunter"] = {Types={GHO,POI}, HP=390, Speed=48, Moves={"Night Shade", "Lick", "Shadow Punch","Hypnosis", "Shadow Ball"}},
	["Gengar"] = {Types={GHO,POI}, HP=570, Speed=55, Moves={"Night Shade", "Lick", "Shadow Punch","Hypnosis", "Shadow Ball", "Psychic", "Dream Eater"}},

	["Onix"] = {Types={ROC,GRO}, HP=700, Speed=45, Moves={"Thrash", "Dragon Rage", "Bulldoze", "Head Smash", "Rock Climb"}},
	-- do -10 speed -200 hp and remove latter 2 moves

	["Exeggcute"] = {Types={GRA,PSY}, HP=300, Speed=20, Moves={"Bullet Seed", "Confusion", "Barrage"}},
	["Exeggutor"] = {Types={GRA,PSY}, HP=700, Speed=25, Moves={"Bullet Seed", "Confusion", "Barrage", "Egg Bomb", "Seed Bomb", "Psyshock", "Solar Beam"}},

	["Horsea"] = {Types={WAT,nan}, HP=260, Speed=30, Moves={"Water Gun", "Bubblebeam"}},
	["Seadra"] = {Types={WAT,nan}, HP=390, Speed=43, Moves={"Water Gun", "Bubblebeam", "Snipe Shot", "Dragon Pulse"}},
	["Kingdra"] = {Types={WAT,DRA}, HP=650, Speed=43, Moves={"Water Gun", "Bubblebeam", "Snipe Shot", "Dragon Pulse", "Draco Meteor", "Wave Crash"}},

	["Goldeen"] = {Types={WAT,nan}, HP=270, Speed=25, Moves={"Peck", "Water Sport", "Tail Whip"}},
	["Seaking"] = {Types={WAT,nan}, HP=600, Speed=40, Moves={"Peck", "Water Sport", "Tail Whip", "Dive", "Horn Drill"}},

	["Magikarp"] = {Types={WAT,nan}, HP=200, Speed=40, Moves={"Tackle", "Splash"}},
	["Gyarados"] = {Types={WAT,nan}, HP=650, Speed=41, Moves={"Tackle", "Splash", "Dragon Rage", "Thunderbolt", "Ice Beam", "Outrage", "Hyper Beam"}},

	["Eevee"] = {Types={NOR,nan}, HP=280, Speed=28, Moves={"Tackle"}},
	["Vaporeon"] = {Types={WAT,nan}, HP=660, Speed=33, Moves={"Tackle", "Bubble", "Aqua Ring", "Acid Armor", "Surf", "Hydro Pump"}},
	["Jolteon"] = {Types={ELE,nan}, HP=520, Speed=65, Moves={"Tackle", "Thunder Shock", "Thunder Wave", "Pin Missile", "Thunderbolt", "Thunder"}},
	["Flareon"] = {Types={FIR,nan}, HP=590, Speed=33, Moves={"Tackle", "Ember", "Fire Fang", "Play Rough", "Lava Plume", "Flare Blitz"}},
	["Espeon"] = {Types={PSY,nan}, HP=530, Speed=55, Moves={"Tackle", "Confusion", "Dazzling Gleam", "Shadow Ball", "Psyshock", "Psychic"}},
	["Umbreon"] = {Types={DAR,nan}, HP=680, Speed=33, Moves={"Tackle", "Bite", "Moonlight", "Shadow Ball", "Foul Play", "Dark Pulse"}},
	["Leafeon"] = {Types={GRA,nan}, HP=610, Speed=48, Moves={"Tackle", "Leech Seed", "Acrobatics", "X-Scissor", "Giga Drain", "Leaf Blade"}},
	["Glaceon"] = {Types={ICE,nan}, HP=630, Speed=33, Moves={"Tackle", "Powder Snow", "Icicle Spear", "Baby-Doll Eyes", "Ice Beam", "Blizzard"}},
	["Sylveon"] = {Types={ICE,nan}, HP=630, Speed=30, Moves={"Tackle", "Fairy Wind", "Baby-Doll Eyes", "Magical Leaf", "Draining Kiss", "Moonblast"}},

	["Porygon"] = {Types={NOR,nan}, HP=260, Speed=20, Moves={"Tackle", "Tri Attack", "Recover"}},
	["Porygon2"] = {Types={NOR,nan}, HP=700, Speed=30, Moves={"Tackle", "Tri Attack", "Recover", "Hyper Beam", "Psychic"}},
	["Porygon-Z"] = {Types={NOR,nan}, HP=550, Speed=45, Moves={"Tackle", "Tri Attack", "Recover", "Hyper Beam", "Zap Cannon", "Discharge"}},

	["Dratini"] = {Types={DRA,nan}, HP=300, Speed=25, Moves={"Dragon Rage", "Thunder Wave"}},
	["Dragonair"] = {Types={DRA,nan}, HP=490, Speed=35, Moves={"Dragon Rage", "Thunder Wave", "Aqua Tail", "Dragon Dance"}},
	["Dragonite"] = {Types={DRA,FLY}, HP=700, Speed=40, Moves={"Dragon Rage", "Thunder Wave", "Aqua Tail", "Dragon Dance", "Thunder", "Draco Meteor", "Hyper Beam"}},




--[[]]
	["Totodile"] = {Types={WAT,nan}, HP=360, Speed=21, Moves={"Aqua Jet", "Bite"}},
	["Croconaw"] = {Types={WAT,nan}, HP=490, Speed=29, Moves={"Aqua Jet", "Bite", "Ice Fang", "Whirlpool"}},
	["Feraligatr"] = {Types={WAT,nan}, HP=670, Speed=39, Moves={"Aqua Jet", "Bite", "Ice Fang", "Whirlpool", "Crunch", "Water Pledge"}},

	["Pichu"] = {Types={ELE,nan}, HP=200, Speed=30, Moves={"Volt Tackle", "Electro Ball"}},
	["Pikachu"] = {Types={ELE,nan}, HP=350, Speed=45, Moves={"Volt Tackle", "Electro Ball", "Agility", "Thunderbolt", "Thunder Punch", "Iron Tail"}},
	["Raichu"] = {Types={ELE,nan}, HP=510, Speed=55, Moves={"Volt Tackle", "Electro Ball", "Agility", "Thunderbolt", "Slam", "Thunder"}},
	--["Red Orb Pikachu"] = {Types={ELE,GRO}, HP=500, Speed=55, Moves={"Earth Power", "Flamethrower", "Thunder", "Iron Tail", "Pika-Papow"}},

	["Yanma"] = {Types={BUG,FLY}, HP=380, Speed=48, Moves={"Sonic Boom", "Air Cutter"}},
	["Yanmega"] = {Types={BUG,FLY}, HP=550, Speed=48, Moves={"Sonic Boom", "Air Cutter", "Ancient Power", "U-turn", "Wing Attack"}},

	["Wobbuffet"] = {Types={PSY,nan}, HP=10, Speed=90, Moves={"Giga Drain", "Splash"}},-- counter splash tickle mirrorcoat
	-- gimme a break

	["Pineco"] = {Types={BUG,nan}, HP=330, Speed=8, Moves={"Rapid Spin", "Self-Destruct"}},
	["Forretress"] = {Types={BUG,STE}, HP=770, Speed=25, Moves={"Rapid Spin", "Self-Destruct", "Mirror Shot", "Zap Cannon", "Heavy Slam"}},

	["Dunsparce"] = {Types={NOR,nan}, HP=660, Speed=25, Moves={"Rollout", "Curse", "Roost", "Body Slam", "Dragon Rush"}},

	["Qwilfish"] = {Types={POI,WAT}, HP=530, Speed=43, Moves={"Poison Sting", "Pin Missile", "Poison Jab", "Aqua Tail"}},

	["Slugma"] = {Types={FIR,nan}, HP=360, Speed=10, Moves={"Will-O-Wisp", "Smog"}},
	["Magcargo"] = {Types={FIR,ROC}, HP=640, Speed=25, Moves={"Will-O-Wisp", "Smog", "Lava Plume", "Flamethrower"}},

	["Swinub"] = {Types={ICE,GRO}, HP=330, Speed=25, Moves={"Mud Slap", "Ice Shard"}},
	["Piloswine"] = {Types={ICE,GRO}, HP=450, Speed=25, Moves={"Mud Slap", "Ice Shard", "Avalanche"}},
	["Mamoswine"] = {Types={ICE,GRO}, HP=610, Speed=40, Moves={"Mud Slap", "Ice Shard", "Avalanche", "Ancient Power", "Icicle Crash", "Blizzard"}},

	["Remoraid"] = {Types={WAT,nan}, HP=250, Speed=33, Moves={"Water Gun", "Psybeam", "Snipe Shot"}},
	["Octillery"] = {Types={WAT,nan}, HP=650, Speed=25, Moves={"Water Gun", "Psybeam", "Snipe Shot", "Hydro Pump", "Fire Blast", "Octazooka"}},

	--["Raikou"] = {Types={ELE,nan}, HP=670, Speed=58, Moves={"Crunch", "Thunderbolt", "Thunder Wave", "Shock Wave", "Extreme Speed", "Tumultuous Thunder"}},





	["Torchic"] = {Types={FIR,nan}, HP=240, Speed=23, Moves={"Ember", "Growl"}},
	["Combusken"] = {Types={FIR,FIG}, HP=400, Speed=28, Moves={"Ember", "Growl", "Double Kick", "Blaze Kick"}},
	["Blaziken"] = {Types={FIR,FIG}, HP=600, Speed=40, Moves={"Ember", "Growl", "Double Kick", "Blaze Kick", "High Jump Kick", "Overheat"}},

	["Taillow"] = {Types={NOR,FLY}, HP=220, Speed=43, Moves={"Peck", "Growl", "Quick Attack"}},
	["Swellow"] = {Types={NOR,FLY}, HP=490, Speed=43, Moves={"Peck", "Growl", "Quick Attack", "Fly", "Air Cutter", "Boomburst"}},

	["Nincada"] = {Types={BUG,GRO}, HP=280, Speed=20, Moves={"Scratch", "Sand Attack", "Cut"}},
	["Ninjask"] = {Types={BUG,FLY}, HP=410, Speed=80, Moves={"Scratch", "Sand Attack", "Slash", "X-Scissor"}},
	["Shedinja"] = {Types={BUG,GHO}, HP=1, Speed=25, Moves={"Scratch", "Sand Attack", "Fury Swipes", "Phantom Force", "Confuse Ray", "Shadow Ball"}},

	["Aron"] = {Types={STE,ROC}, HP=420, Speed=15, Moves={"Metal Claw", "Harden", "Rock Tomb"}},
	["Lairon"] = {Types={STE,ROC}, HP=550, Speed=20, Moves={"Metal Claw", "Harden", "Rock Tomb", "Iron Head", "Take Down"}},
	["Aggron"] = {Types={STE,ROC}, HP=850, Speed=25, Moves={"Metal Claw", "Harden", "Rock Tomb", "Iron Head", "Take Down", "Stone Edge", "Metal Burst"}},

	["Wailmer"] = {Types={WAT,nan}, HP=400, Speed=30, Moves={"Water Pulse", "Rest", "Rollout"}},
	["Wailord"] = {Types={WAT,nan}, HP=800, Speed=30, Moves={"Water Pulse", "Rest", "Rollout", "Aqua Tail", "Surf", "Water Spout"}},

	["Trapinch"] = {Types={GRO,nan}, HP=290, Speed=5, Moves={"Bite", "Mud Shot"}},
	["Vibrava"] = {Types={GRO,DRA}, HP=360, Speed=35, Moves={"Bite", "Mud Shot", "Sonic Boom", "Dragon Breath"}},
	["Flygon"] = {Types={GRO,DRA}, HP=600, Speed=50, Moves={"Bite", "Mud Shot", "Sonic Boom", "Dragon Breath", "Fire Blast", "Earthquake"}},

	["Swablu"] = {Types={NOR,FLY}, HP=300, Speed=25, Moves={"Take Down", "Gust", "Safeguard"}},
	["Altaria"] = {Types={DRA,FLY}, HP=600, Speed=40, Moves={"Take Down", "Gust", "Safeguard", "Roost", "Dragon Claw"}},

	["Baltoy"] = {Types={GRO,PSY}, HP=350, Speed=28, Moves={"Rapid Spin", "Psybeam", "Ancient Power"}},
	["Claydol"] = {Types={GRO,PSY}, HP=630, Speed=38, Moves={"Rapid Spin", "Psybeam", "Ancient Power", "Telekinesis", "Scorching Sands"}},

	["Bagon"] = {Types={DRA,nan}, HP=270, Speed=25, Moves={"Headbutt", "Ember"}},
	["Shelgon"] = {Types={DRA,nan}, HP=490, Speed=25, Moves={"Headbutt", "Ember", "Dragon Rush", "Fire Spin"}},
	["Salamence"] = {Types={DRA,FLY}, HP=640, Speed=50, Moves={"Headbutt", "Ember", "Dragon Rush", "Fire Spin", "Hurricane", "Outrage", "Draco Meteor"}},

	["Beldum"] = {Types={STE,PSY}, HP=350, Speed=15, Moves={"Take Down"}},
	["Metang"] = {Types={STE,PSY}, HP=500, Speed=25, Moves={"Take Down", "Agility", "Flash Cannon", "Psychic"}},
	["Metagross"] = {Types={STE,PSY}, HP=750, Speed=35, Moves={"Take Down", "Agility", "Flash Cannon", "Psychic", "Heavy Slam", "Meteor Mash", "Hyper Beam"}},
	
	["Groudon"] = {Types={GRO,nan}, HP=800, Speed=55, Moves={"Fire Blast", "Earthquake", "Bulldoze", "Stone Edge", "Heavy Slam", "Solar Beam", "Precipice Blades"}},
	
	
	
	
	
	["Shieldon"] = {Types={ROC,STE}, HP=410, Speed=15, Moves={"Iron Head", "Iron Defense", "Ancient Power"}},
	["Bastiodon"] = {Types={ROC,STE}, HP=810, Speed=25, Moves={"Iron Head", "Iron Defense", "Ancient Power", "Body Press", "Metal Burst"}},
	
	["Pachirisu"] = {Types={ELE,nan}, HP=460, Speed=48, Moves={"Shock Wave", "Bullet Seed", "Electro Ball", "Discharge", "Super Fang"}},

	["Gible"] = {Types={DRA,GRO}, HP=300, Speed=21, Moves={"Bite", "Bulldoze"}},
	["Gabite"] = {Types={DRA,GRO}, HP=460, Speed=41, Moves={"Bite", "Bulldoze", "Dragon Tail", "Dual Chop"}},
	["Garchomp"] = {Types={DRA,GRO}, HP=680, Speed=51, Moves={"Bite", "Bulldoze", "Dragon Tail", "Dual Chop", "Dragon Claw", "Dragon Rush", "Earthquake"}},

	["Munchlax"] = {Types={NOR,nan}, HP=370, Speed=3, Moves={"Lick", "Defense Curl", "Snore"}},
	["Snorlax"] = {Types={NOR,nan}, HP=720, Speed=25, Moves={"Lick", "Defense Curl", "Snore", "Yawn", "Body Slam", "Hyper Beam"}},
	
	["Riolu"] = {Types={FIG,nan}, HP=300, Speed=30, Moves={"Force Palm", "Bullet Punch", "Aura Sphere"}},
	["Lucario"] = {Types={FIG,STE}, HP=500, Speed=45, Moves={"Force Palm", "Bullet Punch", "Aura Sphere", "Drain Punch", "Sky Uppercut", "Focus Punch"}},
	
	
	
	
	

	--["Pinsir"] = {Types={BUG,nan}, HP=500, Speed=60, Moves={"Bug Bite", "Infestation", "Vacuum Wave", "X-Scissor", "Superpower"}},

	--["Heracross"] = {Types={BUG,FIG}, HP=570, Speed=54, Moves={"Tackle", "Infestation", "Vacuum Wave", "Megahorn", "Superpower"}},

	["Litwick"] = {Types={FIR,GHO}, HP=240, Speed=19, Moves={"Ember", "Smog", "Water Gun", "Dragon Pulse", "Blizzard", "Rock Slide"}},
	["Lampent"] = {Types={FIR,GHO}, HP=400, Speed=33, Moves={"Ember", "Smog", "Shadow Ball", "Flame Burst"}},
	["Chandelure"] = {Types={FIR,GHO}, HP=600, Speed=45, Moves={"Ember", "Smog", "Shadow Ball", "Flame Burst", "Inferno", "Fire Blast"}},

	["Mew"] = {Types={PSY,nan}, HP=600, Speed=50, Moves={"Pound", "Calm Mind", "Psychic", "Aura Sphere", "Surf", "Solar Beam", "Teleport"}},
	["Haxorus (Mew)"] = {Types={DRA,nan}, HP=400, Speed=30, Moves={"Dragon Claw", "Dragon Rage", "Teleport"}},
	["Kakuna (Mew)"] = {Types={BUG,POI}, HP=400, Speed=30, Moves={"X-Scissor", "Cocoon Gang", "Teleport"}},
	["Latios (Mew)"] = {Types={DRA,PSY}, HP=400, Speed=30, Moves={"TestAttack(thosewhoknow)", "Water Pulse", "Teleport"}},
	["Shiny Mew"] = {Types={PSY,nan}, HP=600, Speed=50, Moves={"Pound", "Calm Mind", "Psychic", "Aura Sphere", "Surf", "Solar Beam", "Teleport"}},
	["Shiny Haxorus (Mew)"] = {Types={DRA,nan}, HP=400, Speed=30, Moves={"Dragon Claw", "Dragon Rage", "Teleport"}},
	["Shiny Kakuna (Mew)"] = {Types={BUG,POI}, HP=400, Speed=30, Moves={"X-Scissor", "Cocoon Gang", "Teleport"}},
	["Shiny Latios (Mew)"] = {Types={DRA,PSY}, HP=400, Speed=30, Moves={"TestAttack(thosewhoknow)", "Water Pulse", "Teleport"}},

	["Ancient Mew"] = {Types={PSY,nan}, HP=700, Speed=60, Moves={"Ancient Power", "Fire Blast", "Blizzard", "Rock Slide"}},
	
	["Reshiram"] = {Types={DRA,FIR}, HP=800, Speed=50, Moves={"Ancient Power", "Dragon Pulse", "Fusion Flare", "Blue Flare", "Fire Fang", "Slash", "Hyper Voice"}},
	["Shiny Reshiram"] = {Types={DRA,FIR}, HP=800, Speed=50, Moves={"Ancient Power", "Dragon Pulse", "Fusion Flare", "Blue Flare", "Fire Fang", "Slash", "Hyper Voice"}},
	["Beta Celebi"] = {Types={DAR,PSY}, HP=1000, Speed=50, Moves={"Ember", "Leech Seed", "Solar Beam", "Tackle", "X-Scissor", "Cocoon Gang", "Shadow Ball"}},
}




return module

-- use this to print who learns each move
-- local moves = {} local moveIs = {} for mon, stats in require(game.ServerScriptService.Main.MonStats).MonStats do for i, move in stats.Moves do if not moveIs[move] then table.insert(moves, {move, "Learned by: ", mon..","}) moveIs[move] = #moves else table.insert(moves[moveIs[move]], mon..",") end end end table.sort(moves, function(a,b) return a[1]<b[1] end) local bigString = "" for i, moveArr in moves do for j, element in moveArr do bigString = bigString..element.." " end bigString = bigString:sub(1,#bigString-2).."\n" end print(bigString)

--[[
Acid Learned by:  Oddish
Acid Armor Learned by:  Vaporeon
Acrobatics Learned by:  Leafeon, Beedrill
Agility Learned by:  Raichu, Metang, Pikachu, Metagross, Beedrill
Air Cutter Learned by:  Yanmega, Yanma, Swellow
Ancient Power Learned by:  Bastiodon, Mamoswine, Baltoy, Yanmega, Claydol, Shieldon
Aqua Jet Learned by:  Feraligatr, Totodile, Croconaw
Aqua Ring Learned by:  Vaporeon
Aqua Tail Learned by:  Dragonair, Wartortle, Dragonite, Qwilfish, Wailord, Blastoise
Aura Sphere Learned by:  Riolu, Lucario
Avalanche Learned by:  Mamoswine, Piloswine
Baby-Doll Eyes Learned by:  Glaceon, Sylveon
Barrage Learned by:  Exeggutor, Exeggcute
Bite Learned by:  Feraligatr, Totodile, Flygon, Garchomp, Vibrava, Gabite, Trapinch, Croconaw, Umbreon, Gible
Blast Burn Learned by:  Charizard
Blaze Kick Learned by:  Combusken, Blaziken
Blizzard Learned by:  Glaceon, Mamoswine
Body Press Learned by:  Bastiodon
Body Slam Learned by:  Snorlax, Dunsparce
Boomburst Learned by:  Swellow
Bubble Learned by:  Wartortle, Vaporeon, Squirtle, Blastoise
Bubblebeam Learned by:  Horsea, Seadra, Kingdra
Bug Buzz Learned by:  Butterfree
Bulldoze Learned by:  Graveler, Garchomp, Gabite, Onix, Gible, Golem
Bullet Punch Learned by:  Riolu, Lucario
Bullet Seed Learned by:  Exeggutor, Pachirisu, Exeggcute
Confuse Ray Learned by:  Shedinja
Confusion Learned by:  Exeggutor, Butterfree, Espeon, Exeggcute
Crunch Learned by:  Feraligatr
Crush Claw Learned by:  Sandslash
Curse Learned by:  Dunsparce
Cut Learned by:  Nincada
Dark Pulse Learned by:  Umbreon
Dazzling Gleam Learned by:  Espeon
Defense Curl Learned by:  Munchlax, Graveler, Snorlax, Golem
Discharge Learned by:  Porygon-Z, Pachirisu
Dive Learned by:  Seaking
Double Kick Learned by:  Combusken, Blaziken
Draco Meteor Learned by:  Dragonite, Salamence, Kingdra
Dragon Breath Learned by:  Flygon, Vibrava
Dragon Claw Learned by:  Charizard, Garchomp, Altaria, Charmeleon
Dragon Dance Learned by:  Dragonair, Dragonite
Dragon Pulse Learned by:  Seadra, Kingdra
Dragon Rage Learned by:  Dragonair, Dragonite, Gyarados, Onix, Dratini
Dragon Rush Learned by:  Shelgon, Garchomp, Salamence, Dunsparce
Dragon Tail Learned by:  Garchomp, Gabite
Drain Punch Learned by:  Lucario
Draining Kiss Learned by:  Sylveon
Dream Eater Learned by:  Gengar
Dual Chop Learned by:  Garchomp, Gabite
Earth Power Learned by:  Sandshrew, Dugtrio, Sandslash
Earthquake Learned by:  Flygon, Garchomp, Diglett, Dugtrio
Egg Bomb Learned by:  Exeggutor
Electro Ball Learned by:  Raichu, Pichu, Pachirisu, Pikachu
Ember Learned by:  Charizard, Shelgon, Salamence, Combusken, Charmander, Bagon, Torchic, Charmeleon, Blaziken, Flareon
Explosion Learned by:  Golem
Fairy Wind Learned by:  Sylveon
Fire Blast Learned by:  Flygon, Octillery
Fire Fang Learned by:  Flareon
Fire Spin Learned by:  Shelgon, Salamence
Flame Burst Learned by:  Charizard, Charmeleon
Flamethrower Learned by:  Magcargo
Flare Blitz Learned by:  Flareon
Flash Cannon Learned by:  Metang, Metagross
Fly Learned by:  Charizard, Swellow
Focus Punch Learned by:  Lucario
Force Palm Learned by:  Riolu, Lucario
Foul Play Learned by:  Umbreon
Frenzy Plant Learned by:  Venusaur
Fury Swipes Learned by:  Sandshrew, Shedinja, Sandslash
Giga Drain Learned by:  Venusaur, Leafeon, Ivysaur, Wobbuffet, Oddish
Growl Learned by:  Taillow, Combusken, Torchic, Swellow, Blaziken
Gust Learned by:  Altaria, Swablu
Harden Learned by:  Butterfree, Aron, Kakuna, Aggron, Lairon, Metapod, Beedrill
Head Smash Learned by:  Onix
Headbutt Learned by:  Shelgon, Salamence, Bagon
Heavy Slam Learned by:  Forretress, Metagross
High Jump Kick Learned by:  Blaziken
Horn Drill Learned by:  Seaking
Hurricane Learned by:  Salamence
Hydro Cannon Learned by:  Blastoise
Hydro Pump Learned by:  Vaporeon, Octillery
Hyper Beam Learned by:  Porygon2, Snorlax, Dragonite, Porygon-Z, Gyarados, Metagross
Hypnosis Learned by:  Haunter, Gengar
Ice Beam Learned by:  Glaceon, Gyarados
Ice Fang Learned by:  Feraligatr, Croconaw
Ice Shard Learned by:  Mamoswine, Piloswine, Swinub
Icicle Crash Learned by:  Mamoswine
Icicle Spear Learned by:  Glaceon
Iron Defense Learned by:  Wartortle, Bastiodon, Shieldon, Blastoise
Iron Head Learned by:  Bastiodon, Aggron, Lairon, Shieldon
Iron Tail Learned by:  Pikachu
Lava Plume Learned by:  Magcargo, Flareon
Leaf Blade Learned by:  Leafeon
Leech Seed Learned by:  Leafeon
Lick Learned by:  Munchlax, Snorlax, Haunter, Gengar, Gastly
Magical Leaf Learned by:  Sylveon
Magnitude Learned by:  Geodude, Graveler, Golem
Mega Drain Learned by:  Butterfree
Metal Burst Learned by:  Bastiodon, Aggron
Metal Claw Learned by:  Aron, Aggron, Lairon
Meteor Mash Learned by:  Metagross
Mirror Shot Learned by:  Forretress
Moonblast Learned by:  Sylveon
Moonlight Learned by:  Umbreon
Mud Shot Learned by:  Flygon, Vibrava, Trapinch
Mud Slap Learned by:  Sandshrew, Mamoswine, Piloswine, Swinub, Sandslash
Night Shade Learned by:  Haunter, Gengar, Gastly
Octazooka Learned by:  Octillery
Outrage Learned by:  Salamence, Gyarados
Overheat Learned by:  Blaziken
Peck Learned by:  Taillow, Seaking, Swellow, Goldeen
Phantom Force Learned by:  Shedinja
Pin Missile Learned by:  Qwilfish, Jolteon
Play Rough Learned by:  Flareon
Poison Jab Learned by:  Qwilfish
Poison Powder Learned by:  Bulbasaur, Venusaur, Ivysaur
Poison Sting Learned by:  Kakuna, Qwilfish, Beedrill, Weedle
Powder Snow Learned by:  Glaceon
Power Whip Learned by:  Venusaur
Psybeam Learned by:  Remoraid, Baltoy, Claydol, Octillery
Psychic Learned by:  Porygon2, Espeon, Metang, Metagross, Gengar
Psyshock Learned by:  Exeggutor, Espeon
Quick Attack Learned by:  Taillow, Swellow
Rapid Spin Learned by:  Baltoy, Claydol, Forretress, Pineco
Razor Leaf Learned by:  Venusaur, Ivysaur
Recover Learned by:  Porygon2, Porygon, Porygon-Z
Rest Learned by:  Wailmer, Wailord
Rock Blast Learned by:  Graveler, Golem, Dugtrio
Rock Climb Learned by:  Onix
Rock Slide Learned by:  Diglett, Dugtrio, Sandslash
Rock Tomb Learned by:  Aron, Aggron, Lairon
Rollout Learned by:  Geodude, Graveler, Wailmer, Wailord, Dunsparce, Golem
Roost Learned by:  Altaria, Dunsparce
Safeguard Learned by:  Altaria, Swablu
Sand Attack Learned by:  Shedinja, Ninjask, Nincada
Scorching Sands Learned by:  Claydol
Scratch Learned by:  Charizard, Shedinja, Ninjask, Charmander, Nincada, Charmeleon
Seed Bomb Learned by:  Exeggutor
Self-Destruct Learned by:  Forretress, Pineco
Shadow Ball Learned by:  Shedinja, Haunter, Espeon, Umbreon, Gengar
Shadow Punch Learned by:  Haunter, Gengar
Shock Wave Learned by:  Pachirisu
Skull Bash Learned by:  Oddish
Sky Uppercut Learned by:  Lucario
Slam Learned by:  Raichu
Slash Learned by:  Ninjask
Smog Learned by:  Magcargo, Slugma
Snipe Shot Learned by:  Remoraid, Octillery, Seadra, Kingdra
Snore Learned by:  Munchlax, Snorlax
Solar Beam Learned by:  Exeggutor, Oddish
Sonic Boom Learned by:  Flygon, Vibrava, Yanmega, Yanma
Splash Learned by:  Gyarados, Wobbuffet, Magikarp
Stone Edge Learned by:  Aggron, Golem
String Shot Learned by:  Butterfree, Metapod, Caterpie
Struggle Bug Learned by:  Beedrill
Super Fang Learned by:  Pachirisu
Surf Learned by:  Vaporeon, Wailord
Tackle Learned by:  Porygon2, Leafeon, Glaceon, Porygon, Porygon-Z, Gyarados, Butterfree, Espeon, Vaporeon, Metapod, Eevee, Sylveon, Caterpie, Magikarp, Umbreon, Flareon, Jolteon
Tail Whip Learned by:  Seaking, Goldeen
Take Down Learned by:  Beldum, Metang, Altaria, Swablu, Aggron, Lairon, Metagross
Telekinesis Learned by:  Claydol
Thrash Learned by:  Onix, Dugtrio
Thunder Learned by:  Raichu, Dragonite, Jolteon
Thunder Punch Learned by:  Pikachu
Thunder Shock Learned by:  Jolteon
Thunder Wave Learned by:  Dragonair, Dragonite, Dratini, Jolteon
Thunderbolt Learned by:  Raichu, Gyarados, Pikachu, Jolteon
Tri Attack Learned by:  Porygon2, Porygon, Porygon-Z
Twineedle Learned by:  Beedrill
U-turn Learned by:  Yanmega
Vine Whip Learned by:  Bulbasaur, Venusaur, Ivysaur
Volt Tackle Learned by:  Raichu, Pichu, Pikachu
Water Gun Learned by:  Horsea, Remoraid, Octillery, Seadra, Kingdra
Water Pledge Learned by:  Feraligatr
Water Pulse Learned by:  Wartortle, Wailmer, Squirtle, Wailord, Blastoise
Water Sport Learned by:  Seaking, Goldeen
Water Spout Learned by:  Wailord, Blastoise
Wave Crash Learned by:  Kingdra
Whirlpool Learned by:  Feraligatr, Croconaw
Will-O-Wisp Learned by:  Magcargo, Slugma
Wing Attack Learned by:  Yanmega
X-Scissor Learned by:  Leafeon, Ninjask
Yawn Learned by:  Snorlax
Zap Cannon Learned by:  Porygon-Z, Forretress
]]