# Hub: Crossroads
const TITLE := "Crossroads"
const END_X := 5600.0
const END_AT := 999999.0   # no end here
const KILL_Y := 1600.0     # falling below this kills you
const START := Vector2(2300, 176)
const BURST_PICKUP := Vector2(0, 560)

# Rect2(x, y, width, height)
const PLATFORMS := [
	Rect2(-3220, -2000, 20, 4000), Rect2(5600, -2000, 20, 4000),
	# upper left: where you came from, too high to return
	Rect2(2200, 200, 350, 30), Rect2(2180, -600, 20, 830),
	Rect2(2300, 600, 1400, 40),      # crossroads
	# lower left: cellar
	Rect2(2100, 700, 120, 30), Rect2(1920, 800, 120, 30), Rect2(1740, 900, 120, 30),
	Rect2(1560, 1000, 120, 30),
	# the cellar goes on to the left: under the table
	Rect2(-1400, 1100, 2900, 300), Rect2(-3200, 1100, 950, 300),
	# upper right: attic (first step needs K)
	Rect2(3450, 400, 180, 30), Rect2(3700, 300, 130, 30), Rect2(3900, 200, 130, 30),
	Rect2(4080, 100, 1520, 30),
	# lower right: placeholder
	Rect2(3780, 700, 120, 30), Rect2(3960, 800, 120, 30), Rect2(4140, 900, 120, 30),
	Rect2(4320, 1000, 1280, 40),
]
# drawn only, no collision: the stairs that are no longer there
const SKETCHES := [Rect2(2580, 290, 90, 16), Rect2(2700, 390, 90, 16), Rect2(2820, 490, 90, 16)]
const PAINT_DOORS := []
const CHECKPOINTS := [Vector2(-300, 1060), Vector2(-1150, 1060), Vector2(-2350, 1060), Vector2(2900, 560), Vector2(1300, 1060), Vector2(4400, 60), Vector2(4500, 960)]
const WALKERS := [[800.0, 1084.0, 400.0, 1150.0]]
const CHASERS := []
const GATES := []
const NOTES := [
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

# Under the Table (spiders and sound, see stealth.gd)
const MIN_X := -3200.0
const FLOOR := 1100.0
const SPIDERS := [Vector2(-1250, 1084)]
const BUTTON := Vector2(-800, 1090)
const GAP := [-2250.0, -1400.0]
const KIT := Vector2(-2450, 1090)
const DOOR_X := -2750.0
const PEBBLES := [[-550.0, -440.0], [-1050.0, -930.0], [-2660.0, -2570.0]]
