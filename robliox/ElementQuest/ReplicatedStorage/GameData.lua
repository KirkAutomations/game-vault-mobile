-- GameData Module: All educational content for Element Quest
-- Place in ReplicatedStorage as a ModuleScript named "GameData"

local GameData = {}

---------------------------------------------------------------------------
-- PERIODIC TABLE DATA (first 36 elements + notable heavier ones)
---------------------------------------------------------------------------
GameData.Elements = {
	{number=1,  symbol="H",  name="Hydrogen",   category="Nonmetal",          color=Color3.fromRGB(255,255,255), fact="Lightest element; fuels stars through fusion."},
	{number=2,  symbol="He", name="Helium",      category="Noble Gas",         color=Color3.fromRGB(217,255,255), fact="Second most abundant element in the universe."},
	{number=3,  symbol="Li", name="Lithium",     category="Alkali Metal",      color=Color3.fromRGB(204,128,255), fact="Lightest metal; used in rechargeable batteries."},
	{number=4,  symbol="Be", name="Beryllium",   category="Alkaline Earth",    color=Color3.fromRGB(194,255,0),   fact="Very light and strong; used in aerospace."},
	{number=5,  symbol="B",  name="Boron",       category="Metalloid",         color=Color3.fromRGB(255,181,181), fact="Essential for plant growth and used in glass."},
	{number=6,  symbol="C",  name="Carbon",      category="Nonmetal",          color=Color3.fromRGB(144,144,144), fact="Basis of all known life; forms diamonds and graphite."},
	{number=7,  symbol="N",  name="Nitrogen",    category="Nonmetal",          color=Color3.fromRGB(48,80,248),   fact="Makes up 78% of Earth's atmosphere."},
	{number=8,  symbol="O",  name="Oxygen",      category="Nonmetal",          color=Color3.fromRGB(255,13,13),   fact="Essential for respiration; 21% of our atmosphere."},
	{number=9,  symbol="F",  name="Fluorine",    category="Halogen",           color=Color3.fromRGB(144,224,80),  fact="Most reactive nonmetal; used in toothpaste."},
	{number=10, symbol="Ne", name="Neon",        category="Noble Gas",         color=Color3.fromRGB(179,227,245), fact="Used in bright neon signs; glows red-orange."},
	{number=11, symbol="Na", name="Sodium",      category="Alkali Metal",      color=Color3.fromRGB(171,92,242),  fact="Reacts violently with water; essential nutrient."},
	{number=12, symbol="Mg", name="Magnesium",   category="Alkaline Earth",    color=Color3.fromRGB(138,255,0),   fact="Burns with brilliant white light; found in bones."},
	{number=13, symbol="Al", name="Aluminum",    category="Post-Transition",   color=Color3.fromRGB(191,166,166), fact="Most abundant metal in Earth's crust."},
	{number=14, symbol="Si", name="Silicon",     category="Metalloid",         color=Color3.fromRGB(240,200,160), fact="Key component of computer chips and sand."},
	{number=15, symbol="P",  name="Phosphorus",  category="Nonmetal",          color=Color3.fromRGB(255,128,0),   fact="Glows in the dark; essential for DNA and bones."},
	{number=16, symbol="S",  name="Sulfur",      category="Nonmetal",          color=Color3.fromRGB(255,255,48),  fact="Known since ancient times; smells like rotten eggs."},
	{number=17, symbol="Cl", name="Chlorine",    category="Halogen",           color=Color3.fromRGB(31,240,31),   fact="Used to purify water; green-yellow gas."},
	{number=18, symbol="Ar", name="Argon",       category="Noble Gas",         color=Color3.fromRGB(128,209,227), fact="Third most abundant gas in atmosphere."},
	{number=19, symbol="K",  name="Potassium",   category="Alkali Metal",      color=Color3.fromRGB(143,64,212),  fact="Essential for nerve function; found in bananas."},
	{number=20, symbol="Ca", name="Calcium",     category="Alkaline Earth",    color=Color3.fromRGB(61,255,0),    fact="Builds strong bones and teeth."},
	{number=21, symbol="Sc", name="Scandium",    category="Transition Metal",  color=Color3.fromRGB(230,230,230), fact="Used in aerospace alloys; very lightweight."},
	{number=22, symbol="Ti", name="Titanium",    category="Transition Metal",  color=Color3.fromRGB(191,194,199), fact="Strong as steel but 45% lighter."},
	{number=23, symbol="V",  name="Vanadium",    category="Transition Metal",  color=Color3.fromRGB(166,166,171), fact="Named after Norse goddess of beauty."},
	{number=24, symbol="Cr", name="Chromium",    category="Transition Metal",  color=Color3.fromRGB(138,153,199), fact="Makes stainless steel stainless; very shiny."},
	{number=25, symbol="Mn", name="Manganese",   category="Transition Metal",  color=Color3.fromRGB(156,122,199), fact="Essential for steel production."},
	{number=26, symbol="Fe", name="Iron",        category="Transition Metal",  color=Color3.fromRGB(224,102,51),  fact="Most used metal on Earth; core of our planet."},
	{number=27, symbol="Co", name="Cobalt",      category="Transition Metal",  color=Color3.fromRGB(240,144,160), fact="Used to make blue pigments since ancient Egypt."},
	{number=28, symbol="Ni", name="Nickel",      category="Transition Metal",  color=Color3.fromRGB(80,208,80),   fact="Used in coins and rechargeable batteries."},
	{number=29, symbol="Cu", name="Copper",      category="Transition Metal",  color=Color3.fromRGB(200,128,51),  fact="First metal used by humans; great conductor."},
	{number=30, symbol="Zn", name="Zinc",        category="Transition Metal",  color=Color3.fromRGB(125,128,176), fact="Protects iron from rust; boosts immune system."},
	{number=31, symbol="Ga", name="Gallium",     category="Post-Transition",   color=Color3.fromRGB(194,143,143), fact="Melts in your hand at 29.7 C (85.5 F)."},
	{number=32, symbol="Ge", name="Germanium",   category="Metalloid",         color=Color3.fromRGB(102,143,143), fact="Used in fiber optics and infrared lenses."},
	{number=33, symbol="As", name="Arsenic",     category="Metalloid",         color=Color3.fromRGB(189,128,227), fact="Known as a poison; used in semiconductors."},
	{number=34, symbol="Se", name="Selenium",    category="Nonmetal",          color=Color3.fromRGB(255,161,0),   fact="Essential trace element; used in solar cells."},
	{number=35, symbol="Br", name="Bromine",     category="Halogen",           color=Color3.fromRGB(166,41,41),   fact="Only nonmetal that is liquid at room temperature."},
	{number=36, symbol="Kr", name="Krypton",     category="Noble Gas",         color=Color3.fromRGB(92,184,209),  fact="Not Superman's home planet; used in flash photography."},
	-- Notable heavier elements
	{number=47, symbol="Ag", name="Silver",      category="Transition Metal",  color=Color3.fromRGB(192,192,192), fact="Best conductor of electricity; used in jewelry."},
	{number=79, symbol="Au", name="Gold",        category="Transition Metal",  color=Color3.fromRGB(255,209,35),  fact="Does not corrode; prized since ancient times."},
	{number=82, symbol="Pb", name="Lead",        category="Post-Transition",   color=Color3.fromRGB(87,89,97),    fact="Very dense and soft; Romans used it for pipes."},
	{number=92, symbol="U",  name="Uranium",     category="Actinide",          color=Color3.fromRGB(0,186,84),    fact="Fuel for nuclear power plants; slightly radioactive."},
	{number=118,symbol="Og", name="Oganesson",   category="Noble Gas",         color=Color3.fromRGB(66,158,176),  fact="Heaviest known element; first synthesized in 2002."},
}

-- Category colors for the periodic table display
GameData.CategoryColors = {
	["Nonmetal"]          = Color3.fromRGB(160, 230, 160),
	["Noble Gas"]         = Color3.fromRGB(160, 210, 255),
	["Alkali Metal"]      = Color3.fromRGB(220, 160, 255),
	["Alkaline Earth"]    = Color3.fromRGB(255, 240, 140),
	["Metalloid"]         = Color3.fromRGB(255, 200, 160),
	["Halogen"]           = Color3.fromRGB(140, 255, 200),
	["Transition Metal"]  = Color3.fromRGB(255, 180, 180),
	["Post-Transition"]   = Color3.fromRGB(200, 200, 200),
	["Actinide"]          = Color3.fromRGB(200, 255, 200),
}

---------------------------------------------------------------------------
-- PERIODIC TABLE QUIZ QUESTIONS
---------------------------------------------------------------------------
GameData.ElementQuizzes = {
	{q="What is the lightest element?", choices={"Hydrogen","Helium","Lithium","Carbon"}, answer=1},
	{q="Which element's symbol is 'Fe'?", choices={"Fluorine","Iron","Francium","Fermium"}, answer=2},
	{q="What element makes up 78% of Earth's atmosphere?", choices={"Oxygen","Carbon Dioxide","Nitrogen","Argon"}, answer=3},
	{q="Which element is essential for bones and teeth?", choices={"Iron","Calcium","Sodium","Potassium"}, answer=2},
	{q="What is the symbol for Gold?", choices={"Go","Gd","Au","Ag"}, answer=3},
	{q="Which element is used in rechargeable batteries?", choices={"Lead","Lithium","Neon","Argon"}, answer=2},
	{q="What category does Helium belong to?", choices={"Halogen","Alkali Metal","Noble Gas","Nonmetal"}, answer=3},
	{q="Which element glows in the dark?", choices={"Phosphorus","Chlorine","Zinc","Copper"}, answer=1},
	{q="What is the most abundant metal in Earth's crust?", choices={"Iron","Copper","Aluminum","Gold"}, answer=3},
	{q="Which element melts in your hand?", choices={"Mercury","Gallium","Cesium","Sodium"}, answer=2},
	{q="What element is the basis of all known life?", choices={"Oxygen","Nitrogen","Carbon","Silicon"}, answer=3},
	{q="Which element is named after a Norse goddess?", choices={"Thorium","Vanadium","Titanium","Scandium"}, answer=2},
	{q="What element makes stainless steel 'stainless'?", choices={"Nickel","Iron","Chromium","Manganese"}, answer=3},
	{q="What is the heaviest known element?", choices={"Uranium","Plutonium","Oganesson","Lawrencium"}, answer=3},
	{q="Which element is liquid at room temperature (nonmetal)?", choices={"Mercury","Bromine","Gallium","Francium"}, answer=2},
	{q="What element is used in bright signs that glow red-orange?", choices={"Argon","Xenon","Neon","Krypton"}, answer=3},
	{q="Symbol 'Na' represents which element?", choices={"Nitrogen","Neon","Sodium","Nickel"}, answer=3},
	{q="Which element was the first metal used by humans?", choices={"Iron","Bronze","Gold","Copper"}, answer=4},
	{q="How many elements are on the modern periodic table?", choices={"108","112","118","126"}, answer=3},
	{q="Who organized the first widely recognized periodic table?", choices={"Newton","Mendeleev","Einstein","Curie"}, answer=2},
}

---------------------------------------------------------------------------
-- PELOPONNESIAN WAR DATA
---------------------------------------------------------------------------
GameData.WarChapters = {
	{
		title = "Origins of the Conflict",
		year = "460-431 BC",
		text = "The Peloponnesian War was fought between Athens and Sparta, the two most powerful Greek city-states. Athens led the Delian League, a naval alliance, while Sparta led the Peloponnesian League, a land-based coalition. Tensions grew as Athens used Delian League funds to build the Parthenon and expand its empire. Sparta feared Athens' growing power would upset the balance in Greece.",
		image_desc = "Map of ancient Greece showing Athens and Sparta",
	},
	{
		title = "Pericles and Athenian Democracy",
		year = "461-429 BC",
		text = "Pericles was Athens' greatest leader during this era. He championed democracy, letting all male citizens vote on laws. He built the Long Walls connecting Athens to its port of Piraeus, making the city nearly unassailable by land. His strategy was to avoid land battles with Sparta's superior army and rely on Athens' powerful navy instead.",
		image_desc = "Pericles addressing the Athenian assembly",
	},
	{
		title = "The Archidamian War (Phase 1)",
		year = "431-421 BC",
		text = "Named after Spartan King Archidamus II, this first phase saw Sparta invade Athenian territory each summer, burning crops. Athenians retreated behind their walls and used their navy to raid Spartan coasts. A devastating plague struck Athens in 430 BC, killing roughly one-third of the population, including Pericles himself in 429 BC.",
		image_desc = "Spartan soldiers marching through farmland",
	},
	{
		title = "The Peace of Nicias",
		year = "421-415 BC",
		text = "Both sides were exhausted. The Peace of Nicias was signed in 421 BC, meant to last 50 years. However, neither side fully honored it. Skirmishes continued, alliances shifted, and the ambitious Athenian politician Alcibiades pushed for aggressive expansion, setting the stage for the war's most dramatic chapter.",
		image_desc = "Greek diplomats signing a peace treaty",
	},
	{
		title = "The Sicilian Expedition",
		year = "415-413 BC",
		text = "Athens launched a massive naval expedition to conquer Syracuse in Sicily. Alcibiades, one of its leaders, defected to Sparta after being recalled to face charges. The expedition was a catastrophic disaster: Athens lost over 200 ships and tens of thousands of soldiers. It was the greatest military catastrophe in Athenian history.",
		image_desc = "Athenian ships in the harbor of Syracuse",
	},
	{
		title = "The Decelean War (Phase 2)",
		year = "413-404 BC",
		text = "Sparta, advised by Alcibiades, established a permanent fort at Decelea near Athens, cutting off supply routes. Persia began funding the Spartan navy. Many of Athens' allies revolted. The Spartan admiral Lysander won the decisive Battle of Aegospotami in 405 BC, destroying the Athenian fleet.",
		image_desc = "Naval battle between Greek warships",
	},
	{
		title = "The Fall of Athens",
		year = "404 BC",
		text = "With its fleet destroyed and under siege, Athens surrendered in 404 BC. Sparta forced Athens to tear down the Long Walls, give up its navy, and accept an oligarchic government known as the Thirty Tyrants. The golden age of Athenian democracy was over. The war lasted 27 years and reshaped the Greek world forever.",
		image_desc = "The Long Walls of Athens being torn down",
	},
	{
		title = "Legacy and Lessons",
		year = "After 404 BC",
		text = "The historian Thucydides wrote the definitive account of the war, creating one of history's first works of political analysis. He showed how fear, honor, and self-interest drive nations to conflict. The war weakened all Greek city-states, eventually allowing Macedon under Philip II and Alexander the Great to conquer Greece.",
		image_desc = "Thucydides writing his historical account",
	},
}

GameData.WarQuizzes = {
	{q="Which two city-states fought the Peloponnesian War?", choices={"Athens & Thebes","Athens & Sparta","Sparta & Corinth","Rome & Athens"}, answer=2},
	{q="Who was the famous leader of Athens during the early war?", choices={"Socrates","Alexander","Pericles","Leonidas"}, answer=3},
	{q="What killed roughly a third of Athens' population?", choices={"Famine","Earthquake","A plague","Spartan attack"}, answer=3},
	{q="How long was the Peace of Nicias supposed to last?", choices={"10 years","25 years","50 years","100 years"}, answer=3},
	{q="Where did Athens send its disastrous expedition?", choices={"Persia","Egypt","Sicily","Crete"}, answer=3},
	{q="Who wrote the famous account of the Peloponnesian War?", choices={"Homer","Herodotus","Thucydides","Plato"}, answer=3},
	{q="What did Sparta force Athens to tear down after losing?", choices={"The Parthenon","The Long Walls","The Agora","The Acropolis"}, answer=2},
	{q="Which empire funded Sparta's navy in the later war?", choices={"Rome","Egypt","Persia","Carthage"}, answer=3},
	{q="What was Sparta's main military strength?", choices={"Navy","Cavalry","Land army","Siege weapons"}, answer=3},
	{q="What politician defected from Athens to Sparta?", choices={"Nicias","Alcibiades","Demosthenes","Cleon"}, answer=2},
	{q="What was the decisive naval battle that ended the war?", choices={"Salamis","Marathon","Aegospotami","Thermopylae"}, answer=3},
	{q="What government replaced Athenian democracy after defeat?", choices={"The Senate","The Thirty Tyrants","The Council","Spartan Kings"}, answer=2},
}

---------------------------------------------------------------------------
-- GINGERBREAD MAN DATA
---------------------------------------------------------------------------
GameData.GingerbreadChapters = {
	{
		title = "The Baking",
		text = "Once upon a time, a little old woman and a little old man lived in a cottage. One day, the woman decided to bake a gingerbread man. She mixed flour, ginger, sugar, and spices, shaped him carefully with raisin eyes and an icing smile, then placed him in the oven.",
		obstacle = "Oven Escape - Jump over the hot steam vents!",
	},
	{
		title = "The Escape",
		text = "When the oven door opened, the gingerbread man jumped out and ran! 'Stop! Stop!' cried the old woman and old man. But the gingerbread man shouted: 'Run, run, as fast as you can! You can't catch me, I'm the Gingerbread Man!'",
		obstacle = "Kitchen Run - Dodge the rolling pins and flour bags!",
	},
	{
		title = "The Farmyard Chase",
		text = "The gingerbread man ran past a cow who said 'Stop! I want to eat you!' Then past a horse who tried to catch him. But the gingerbread man was too fast for them all, and he kept singing his famous song as he ran.",
		obstacle = "Farm Dash - Run through the farmyard avoiding animals!",
	},
	{
		title = "The Fox at the River",
		text = "The gingerbread man came to a wide river. A sly fox appeared and offered to carry him across. 'Jump on my tail,' said the fox. As the water got deeper, the fox said 'Climb onto my back... now my head... now my nose.'",
		obstacle = "River Crossing - Jump across the lily pads!",
	},
	{
		title = "The Lesson",
		text = "SNAP! The fox flipped the gingerbread man into the air and gobbled him up! The moral: overconfidence can be your downfall, and not everyone who offers help has good intentions. Sometimes it's wise to be cautious, even when you feel unstoppable.",
		obstacle = "Final Quiz - Answer questions about the story!",
	},
}

GameData.GingerbreadQuizzes = {
	{q="Who baked the gingerbread man?", choices={"A princess","A little old woman","A baker","A witch"}, answer=2},
	{q="What did the gingerbread man shout while running?", choices={"Help me!","Catch me if you can!","Run run as fast as you can!","I'm free!"}, answer=3},
	{q="Which animals chased the gingerbread man?", choices={"Dog and cat","Cow and horse","Lion and bear","Pig and sheep"}, answer=2},
	{q="Who offered to carry him across the river?", choices={"A turtle","A duck","A frog","A fox"}, answer=4},
	{q="What happened to the gingerbread man at the end?", choices={"He escaped","He melted","The fox ate him","He became real"}, answer=3},
	{q="What is the moral of the story?", choices={"Always run fast","Don't trust everyone","Never bake cookies","Rivers are dangerous"}, answer=2},
	{q="What gave the gingerbread man his eyes?", choices={"Chocolate chips","Candy buttons","Raisins","Frosting"}, answer=3},
	{q="Where did the fox tell him to climb last?", choices={"His tail","His back","His head","His nose"}, answer=4},
}

return GameData
