extends Label3D

@onready var pin: Sprite3D = %Pin
@onready var round_count: Label3D = %RoundCount
@onready var score: Label3D = %Score
@onready var amount_needed: Label3D = %"Amount Needed"
@onready var death: Control = %Death
@onready var win: Control = %Win

@onready var colored_lights: SpotLight3D = %ColoredLights
@onready var spot_light_3d_2: SpotLight3D = %SpotLight3D2
@onready var spot_light_3d_4: SpotLight3D = %SpotLight3D4

const point1 = 97
const point2 = 81
const point3 = 62
const point4 = 37
const point5 = 6
const point6 = -17
const point7 = -38
const point8 = -54
const point9 = -72
const point10 = -80

var NewPoint = 97
@export var Round = 1
@export var Goal = 100


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if not Round == 11:
		pin.rotation.z = lerpf(pin.rotation.z, deg_to_rad(NewPoint), 0.01)
	else:
		pin.rotation.z = lerpf(pin.rotation.z, pin.rotation.z +50, 0.01)

func RoundCheck():
	if Round == 1:
		NewPoint = point1
		Goal = 100
	if Round == 2:
		NewPoint = point2
		Goal = 1000
	if Round == 3:
		NewPoint = point3
		Goal = 4000
	if Round == 4:
		NewPoint = point4
		Goal = 6000
	if Round == 5:
		NewPoint = point5
		Goal = 7500
	if Round == 6:
		NewPoint = point6
		Goal = 15000
	if Round == 7:
		NewPoint = point7
		Goal = 30000
	if Round == 8:
		NewPoint = point8
		Goal = 45000
	if Round == 9:
		NewPoint = point9
		Goal = 50000
	if Round == 10:
		NewPoint = point10
		Goal = 60000
	if Round == 11:
		NewPoint = point10
		Goal = 90000
		colored_lights.light_color = Color.RED
		spot_light_3d_2.light_color = Color.RED
		spot_light_3d_4.light_color = Color.RED
		
	round_count.text = "Round " + str(Round)
	amount_needed.text = str(Goal)

func Next():
	if score.Score >= Goal:
		if not Round == 11:
			Round += 1
			RoundCheck()
		else:
			win.visible = true
	else:
		death.visible = true
		print("fuck")
