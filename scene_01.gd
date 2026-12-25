# Scene 01: The Missing Scene. Change numbers here to edit the level.
const TITLE := "SCENE 01\nThe House"
const END_X := 12000.0
const END_AT := 11880.0
const START := Vector2(100, 560)

# Rect2(x, y, width, height)
const PLATFORMS := [
	Rect2(-20, -900, 20, 1800), Rect2(12000, -900, 20, 1800),
	Rect2(0, 600, 900, 300),        # bedroom
	Rect2(1200, 600, 2400, 300),    # corridor: blot, door
	Rect2(2600, 240, 300, 30),      # door frame
	Rect2(3700, 520, 200, 30), Rect2(4050, 440, 200, 30),   # climb
	Rect2(4350, 260, 850, 30),      # upper walkway
	Rect2(4700, 80, 250, 30),       # secret
	Rect2(5350, 380, 200, 30), Rect2(5700, 500, 200, 30),
	Rect2(6000, 600, 900, 300),     # rest
	Rect2(7200, 560, 160, 30), Rect2(7650, 520, 150, 30),   # missing floor
	Rect2(8050, 440, 150, 30), Rect2(8500, 520, 150, 30),
	Rect2(8900, 600, 2000, 300),    # final corridor
	Rect2(10100, 240, 300, 30),     # second door frame
	Rect2(11200, 600, 800, 300),    # exit
	Rect2(11600, 240, 300, 30),     # painted door frame
]
const CHECKPOINTS := [Vector2(1300, 560), Vector2(2450, 560), Vector2(3450, 560), Vector2(4450, 220),
	Vector2(6100, 560), Vector2(7725, 480), Vector2(9000, 560), Vector2(11300, 560)]
# [x, y, left limit, right limit]
const WALKERS := [[1850.0, 584.0, 1500.0, 2250.0], [9500.0, 584.0, 9200.0, 9800.0]]
# unkillable: [home x, home y, wakes when body passes this x, gives up at this x]
const CHASERS := [[6500.0, 300.0, 6950.0, 8900.0], [10300.0, 200.0, 10450.0, 11200.0]]
# gate rect and the rope that holds it
const GATES := [
	{"rect": Rect2(2800, 270, 30, 330), "top": Vector2(2680, 270), "bottom": Vector2(2680, 490)},
	{"rect": Rect2(10300, 270, 30, 330), "top": Vector2(10180, 270), "bottom": Vector2(10180, 490)},
]
const BURST_PICKUP := Vector2(11480, 560)
const PAINT_DOORS := [Rect2(11730, 270, 40, 330)]
const NOTES := [
	[Vector2(150, 420), "Her room. I drew it first."],
	[Vector2(520, 470), "I leave myself here... then I come back. (K, K)"],
	[Vector2(1450, 430), "Hallway. I'll redraw this blot on the weekend."],
	[Vector2(2250, 380), "I tied the kitchen door shut. Only a cut opens it."],
	[Vector2(4400, 200), "Stairs to the attic. Finish after the test."],
	[Vector2(4700, 30), "I can't draw her ending."],
	[Vector2(6150, 450), "I can't erase that thing. Run."],
	[Vector2(7000, 430), "I never finished this floor."],
	[Vector2(9100, 450), "Too much homework. Tomorrow."],
	[Vector2(11330, 480), "I spilled all my red here."],
	[Vector2(11800, 200), "END OF SCENE 01"],
]
