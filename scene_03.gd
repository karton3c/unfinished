# Scene 03: Two Ways (test room)
const TITLE := "SCENE 03\nTwo Ways"
const END_X := 3200.0
const END_AT := 3000.0
const START := Vector2(100, 560)
const BURST_PICKUP := Vector2(0, 560)   # you already have the burst here

# Rect2(x, y, width, height)
const PLATFORMS := [
	Rect2(-20, -900, 20, 1800), Rect2(3200, -900, 20, 1800),
	Rect2(0, 600, 3200, 300),        # lower way
	Rect2(700, 500, 150, 30),        # step up
	Rect2(950, 400, 500, 30),        # upper way, part 1
	Rect2(1730, 400, 600, 30),       # upper way, part 2 (the gap needs K)
	Rect2(2000, 280, 350, 30),       # secret floor
	Rect2(2100, 100, 250, 30),       # secret roof
	Rect2(2320, 130, 30, 150),       # secret back wall
]
const PAINT_DOORS := [Rect2(2100, 130, 30, 150)]
const CHECKPOINTS := [Vector2(350, 560), Vector2(1100, 560), Vector2(1250, 360), Vector2(2600, 560)]
# [x, y, left limit, right limit]
const WALKERS := [[1400.0, 584.0, 1150.0, 1700.0], [2000.0, 584.0, 1800.0, 2250.0]]
const CHASERS := []
const GATES := []
const NOTES := [
	[Vector2(450, 470), "Up or down? I drew both."],
	[Vector2(1300, 330), "I forgot the middle. (K)"],
	[Vector2(2180, 220), "My secret."],
	[Vector2(2750, 470), "Both ways end here."],
]
