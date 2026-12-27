# Under the Table, room 1. Read from right to left.
const TITLE := "Under the Table"
const END_X := 3200.0
const END_AT := 999999.0
const START := Vector2(3050, 560)
const BURST_PICKUP := Vector2(0, 560)
const PLATFORMS := [
	Rect2(-20, -900, 20, 1800), Rect2(3200, -900, 20, 1800),
	Rect2(1800, 600, 1400, 300), Rect2(0, 600, 1180, 300),   # gap: only a web gets you across
]
const PAINT_DOORS := []
const CHECKPOINTS := [Vector2(2900, 560), Vector2(2050, 560), Vector2(850, 560)]
const WALKERS := []
const CHASERS := []
const GATES := []
const SPIDERS := [Vector2(1950, 584)]
const BUTTON := Vector2(2400, 590)
const KIT := Vector2(950, 590)   # sewing kit: burst next to it for more buttons
const DOOR_X := 450.0           # needs 3 buttons
const GAP := [1180.0, 1800.0]
const PEBBLES := [[2650.0, 2760.0], [2150.0, 2270.0], [700.0, 820.0]]   # [from x, to x]
const NOTES := [
	[Vector2(2820, 450), "It can't see. It hears."],
	[Vector2(2300, 470), "E - take / throw"],
	[Vector2(950, 470), "Sewing kit. (L)"],
	[Vector2(560, 380), "Three buttons. (E)"],
	[Vector2(200, 470), "To be drawn."],
]
