# Scene 02: The Living Room
const TITLE := "SCENE 02\nThe Art Room"
const END_X := 7000.0
const END_AT := 999999.0   # you leave through the paint door
const PORTAL := {"paint": Vector2(6580, 600), "door": Vector2(6800, 600)}
const START := Vector2(100, 560)
const BURST_PICKUP := Vector2(0, 560)   # you already have the burst here
const PLATFORMS := [
	Rect2(-20, -900, 20, 1800), Rect2(7000, -900, 20, 1800),
	Rect2(0, 600, 2600, 300), Rect2(770, 240, 300, 30),
	Rect2(2900, 600, 1300, 300), Rect2(3770, 240, 300, 30),
	Rect2(4350, 520, 200, 30), Rect2(4700, 360, 200, 30), Rect2(5050, 360, 600, 30),
	Rect2(5900, 600, 1100, 300), Rect2(6170, 240, 300, 30),
]
const PAINT_DOORS := [Rect2(900, 270, 40, 330), Rect2(3900, 270, 40, 330), Rect2(6300, 270, 40, 330)]
const CHECKPOINTS := [Vector2(1100, 560), Vector2(3000, 560), Vector2(4100, 560), Vector2(5100, 320), Vector2(6000, 560)]
const WALKERS := [[1750.0, 584.0, 1400.0, 2400.0], [2100.0, 584.0, 1400.0, 2400.0], [5450.0, 344.0, 5250.0, 5630.0]]
const CHASERS := [[2600.0, 250.0, 3150.0, 4150.0]]
const GATES := []
const NOTES := [
	[Vector2(250, 450), "Red was her favourite. Hold L."],
	[Vector2(1300, 430), "They always come in pairs when I'm tired."],
	[Vector2(3100, 430), "It found you again. Push it away."],
	[Vector2(6450, 470), "It is safe here. The paint collects. (L)"],
]
