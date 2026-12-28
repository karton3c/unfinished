# The whole game as one continuous world.
# Left to right: Scene 01 (x -16800), Scene 02 (x -4800), hub. Cellar and under the table below.
const TITLE := "The House"
const MIN_X := -16800.0
const END_X := 5600.0
const END_AT := 999999.0
const KILL_Y := 1600.0
const START := Vector2(-16700, -3840)
const BURST_PICKUP := Vector2(-5320, -3840)
const SKETCHES := [Rect2(2580, 290, 90, 16), Rect2(2700, 390, 90, 16), Rect2(2820, 490, 90, 16)]
const PLATFORMS := [
	# the long drop: no way back up
	Rect2(2180, -3770, 20, 3950),
	Rect2(2900, -4200, 20, 4380),
	Rect2(-16820, -5300, 20, 1800),
	Rect2(-16800, -3800, 900, 300),
	Rect2(-15600, -3800, 2400, 300),
	Rect2(-14200, -4160, 300, 30),
	Rect2(-13100, -3880, 200, 30),
	Rect2(-12750, -3960, 200, 30),
	Rect2(-12450, -4140, 850, 30),
	Rect2(-12100, -4320, 250, 30),
	Rect2(-11450, -4020, 200, 30),
	Rect2(-11100, -3900, 200, 30),
	Rect2(-10800, -3800, 900, 300),
	Rect2(-9600, -3840, 160, 30),
	Rect2(-9150, -3880, 150, 30),
	Rect2(-8750, -3960, 150, 30),
	Rect2(-8300, -3880, 150, 30),
	Rect2(-7900, -3800, 2000, 300),
	Rect2(-6700, -4160, 300, 30),
	Rect2(-5600, -3800, 3400, 300),
	Rect2(-5200, -4160, 300, 30),
	Rect2(-1900, -3800, 1300, 300),
	Rect2(-1030, -4160, 300, 30),
	Rect2(-450, -3880, 200, 30),
	Rect2(-100, -4040, 200, 30),
	Rect2(250, -4040, 600, 30),
	Rect2(1100, -3800, 1100, 300),
	Rect2(1370, -4160, 300, 30),
	Rect2(-3220, 520, 20, 1500),
	Rect2(5600, -2000, 20, 4000),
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
	{"rect": Rect2(-14000, -4130, 30, 330), "top": Vector2(-14120, -4130), "bottom": Vector2(-14120, -3910)},
	{"rect": Rect2(-6500, -4130, 30, 330), "top": Vector2(-6620, -4130), "bottom": Vector2(-6620, -3910)},
]
const PAINT_DOORS := [
	Rect2(-5070, -4130, 40, 330),
	Rect2(-900, -4130, 40, 330),
	Rect2(1500, -4130, 40, 330),
]
const CHECKPOINTS := [
	Vector2(-15500, -3840),
	Vector2(-14350, -3840),
	Vector2(-13350, -3840),
	Vector2(-12350, -4180),
	Vector2(-10700, -3840),
	Vector2(-9075, -3920),
	Vector2(-7800, -3840),
	Vector2(-5500, -3840),
	Vector2(-3700, -3840),
	Vector2(-1800, -3840),
	Vector2(-700, -3840),
	Vector2(300, -4080),
	Vector2(1200, -3840),
	Vector2(-300, 1060),
	Vector2(-1150, 1060),
	Vector2(-2350, 1060),
	Vector2(2320, 560),
	Vector2(1300, 1060),
	Vector2(4400, 60),
	Vector2(4500, 960),
]
const WALKERS := [
	[-14950.0, -3816.0, -15300.0, -14550.0],
	[-7300.0, -3816.0, -7600.0, -7000.0],
	[-3050.0, -3816.0, -3400.0, -2400.0],
	[-2700.0, -3816.0, -3400.0, -2400.0],
	[650.0, -4056.0, 450.0, 830.0],
	[800.0, 1084.0, 400.0, 1150.0],
]
const CHASERS := [
	[-10300.0, -4100.0, -9850.0, -7900.0],
	[-6500.0, -4200.0, -6350.0, -5600.0],
	[-2200.0, -4150.0, -1650.0, -650.0],
]
const NOTES := [
	[Vector2(-16650, -3980), "Her room. I drew it first."],
	[Vector2(-16280, -3930), "I leave myself here... then I come back. (K, K)"],
	[Vector2(-15350, -3970), "Hallway. I'll redraw this blot on the weekend."],
	[Vector2(-14550, -4020), "I tied the kitchen door shut. Only a cut opens it."],
	[Vector2(-12400, -4200), "Stairs to the attic. Finish after the test."],
	[Vector2(-12100, -4370), "I can't draw her ending."],
	[Vector2(-10650, -3950), "I can't erase that thing. Run."],
	[Vector2(-9800, -3970), "I never finished this floor."],
	[Vector2(-7700, -3950), "Too much homework. Tomorrow."],
	[Vector2(-5470, -3920), "I spilled all my red here."],
	[Vector2(-5250, -3990), "Red was her favourite. Hold L."],
	[Vector2(-3500, -3970), "They always come in pairs when I'm tired."],
	[Vector2(-1700, -3970), "It found you again. Push it away."],
	[Vector2(2010, -3870), "No going back."],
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
