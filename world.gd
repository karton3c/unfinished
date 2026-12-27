# The whole game as one continuous world.
# Left to right: Scene 01 (x -16800), Scene 02 (x -4800), hub. Cellar and under the table below.
const TITLE := "The House"
const MIN_X := -16800.0
const END_X := 5600.0
const END_AT := 999999.0
const KILL_Y := 1600.0
const START := Vector2(-16700, 160)
const BURST_PICKUP := Vector2(-5320, 160)
const SKETCHES := [Rect2(2580, 290, 90, 16), Rect2(2700, 390, 90, 16), Rect2(2820, 490, 90, 16)]
const PLATFORMS := [
	Rect2(-16820, -1300, 20, 1800),
	Rect2(-16800, 200, 900, 300),
	Rect2(-15600, 200, 2400, 300),
	Rect2(-14200, -160, 300, 30),
	Rect2(-13100, 120, 200, 30),
	Rect2(-12750, 40, 200, 30),
	Rect2(-12450, -140, 850, 30),
	Rect2(-12100, -320, 250, 30),
	Rect2(-11450, -20, 200, 30),
	Rect2(-11100, 100, 200, 30),
	Rect2(-10800, 200, 900, 300),
	Rect2(-9600, 160, 160, 30),
	Rect2(-9150, 120, 150, 30),
	Rect2(-8750, 40, 150, 30),
	Rect2(-8300, 120, 150, 30),
	Rect2(-7900, 200, 2000, 300),
	Rect2(-6700, -160, 300, 30),
	Rect2(-5600, 200, 800, 300),
	Rect2(-5200, -160, 300, 30),
	Rect2(-4800, 200, 2600, 300),
	Rect2(-4030, -160, 300, 30),
	Rect2(-1900, 200, 1300, 300),
	Rect2(-1030, -160, 300, 30),
	Rect2(-450, 120, 200, 30),
	Rect2(-100, -40, 200, 30),
	Rect2(250, -40, 600, 30),
	Rect2(1100, 200, 1100, 300),
	Rect2(1370, -160, 300, 30),
	Rect2(-3220, 520, 20, 1500),
	Rect2(5600, -2000, 20, 4000),
	Rect2(2200, 200, 350, 30),
	Rect2(2300, 600, 1400, 40),
	Rect2(2100, 700, 120, 30),
	Rect2(1920, 800, 120, 30),
	Rect2(1740, 900, 120, 30),
	Rect2(1560, 1000, 120, 30),
	Rect2(-1400, 1100, 2900, 300),
	Rect2(-3200, 1100, 950, 300),
	Rect2(3450, 400, 180, 30),
	Rect2(3700, 300, 130, 30),
	Rect2(3900, 200, 130, 30),
	Rect2(4080, 100, 1520, 30),
	Rect2(3780, 700, 120, 30),
	Rect2(3960, 800, 120, 30),
	Rect2(4140, 900, 120, 30),
	Rect2(4320, 1000, 1280, 40),
]
const GATES := [
	{"rect": Rect2(-14000, -130, 30, 330), "top": Vector2(-14120, -130), "bottom": Vector2(-14120, 90)},
	{"rect": Rect2(-6500, -130, 30, 330), "top": Vector2(-6620, -130), "bottom": Vector2(-6620, 90)},
]
const PAINT_DOORS := [
	Rect2(-5070, -130, 40, 330),
	Rect2(-3900, -130, 40, 330),
	Rect2(-900, -130, 40, 330),
	Rect2(1500, -130, 40, 330),
]
const CHECKPOINTS := [
	Vector2(-15500, 160),
	Vector2(-14350, 160),
	Vector2(-13350, 160),
	Vector2(-12350, -180),
	Vector2(-10700, 160),
	Vector2(-9075, 80),
	Vector2(-7800, 160),
	Vector2(-5500, 160),
	Vector2(-3700, 160),
	Vector2(-1800, 160),
	Vector2(-700, 160),
	Vector2(300, -80),
	Vector2(1200, 160),
	Vector2(-300, 1060),
	Vector2(-1150, 1060),
	Vector2(-2350, 1060),
	Vector2(2900, 560),
	Vector2(1300, 1060),
	Vector2(4400, 60),
	Vector2(4500, 960),
]
const WALKERS := [
	[-14950.0, 184.0, -15300.0, -14550.0],
	[-7300.0, 184.0, -7600.0, -7000.0],
	[-3050.0, 184.0, -3400.0, -2400.0],
	[-2700.0, 184.0, -3400.0, -2400.0],
	[650.0, -56.0, 450.0, 830.0],
	[800.0, 1084.0, 400.0, 1150.0],
]
const CHASERS := [
	[-10300.0, -100.0, -9850.0, -7900.0],
	[-6500.0, -200.0, -6350.0, -5600.0],
	[-2200.0, -150.0, -1650.0, -650.0],
]
const NOTES := [
	[Vector2(-16650, 20), "Her room. I drew it first."],
	[Vector2(-16280, 70), "I leave myself here... then I come back. (K, K)"],
	[Vector2(-15350, 30), "Hallway. I'll redraw this blot on the weekend."],
	[Vector2(-14550, -20), "I tied the kitchen door shut. Only a cut opens it."],
	[Vector2(-12400, -200), "Stairs to the attic. Finish after the test."],
	[Vector2(-12100, -370), "I can't draw her ending."],
	[Vector2(-10650, 50), "I can't erase that thing. Run."],
	[Vector2(-9800, 30), "I never finished this floor."],
	[Vector2(-7700, 50), "Too much homework. Tomorrow."],
	[Vector2(-5470, 80), "I spilled all my red here."],
	[Vector2(-4550, 50), "Red was her favourite. Hold L."],
	[Vector2(-3500, 30), "They always come in pairs when I'm tired."],
	[Vector2(-1700, 30), "It found you again. Push it away."],
	[Vector2(2230, 130), "No going back."],
	[Vector2(2500, 540), "Cellar"],
	[Vector2(3250, 540), "Attic. Jump from your own line."],
	[Vector2(3520, 700), "?"],
	[Vector2(500, 960), "The cellar."],
	[Vector2(-380, 950), "It can't see. It hears."],
	[Vector2(-900, 970), "E - take / throw"],
	[Vector2(-2450, 970), "Sewing kit. (L)"],
	[Vector2(-2640, 880), "Three buttons. (E)"],
	[Vector2(-3000, 970), "To be drawn."],
	[Vector2(4600, -40), "The attic. To be drawn."],
	[Vector2(4700, 860), "Not drawn yet."],
]

const UT_MIN_X := -3200.0   # left end of under the table
const FLOOR := 1100.0
const SPIDERS := [Vector2(-1250, 1084)]
const BUTTON := Vector2(-800, 1090)
const GAP := [-2250.0, -1400.0]
const KIT := Vector2(-2450, 1090)
const DOOR_X := -2750.0
const PEBBLES := [[-550.0, -440.0], [-1050.0, -930.0], [-2660.0, -2570.0]]
