extends RigidBody3D

@onready var _1: RayCast3D = %"1"
@onready var _2: RayCast3D = %"2"
@onready var _3: RayCast3D = %"3"
@onready var _4: RayCast3D = %"4"
@onready var _5: RayCast3D = %"5"
@onready var _6: RayCast3D = %"6"
@onready var _7: RayCast3D = %"7"
@onready var _8: RayCast3D = %"8"
@onready var _9: RayCast3D = %"9"
@onready var _10: RayCast3D = %"10"
@onready var _11: RayCast3D = %"11"
@onready var _12: RayCast3D = %"12"

@onready var click_1: AudioStreamPlayer3D = %Click1
@onready var click_2: AudioStreamPlayer3D = %Click2
@onready var click_3: AudioStreamPlayer3D = %Click3
@onready var click_4: AudioStreamPlayer3D = %Click4

@onready var still_time: Timer = %StillTime


@export var Settled = false
@export var NumberLanded = null
@export var Hovering = false
@export var Using = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if self.linear_velocity.is_zero_approx() and not Settled:
		if still_time.is_stopped():
			still_time.start()
	
	if Settled and Hovering and Input.is_action_just_pressed("RollDice"):
		if not get_parent().score.BDiceActive.size() == 5 or is_in_group("Using"):
			get_parent().Land(NumberLanded, not Using, self)
			Using = not Using



func _on_still_time_timeout() -> void:
	if self.linear_velocity.is_zero_approx():
		if  _1.is_colliding() and  _1.get_collider().is_in_group("Board"):
			NumberLanded = 1
			freeze = true
			Settled = true
		elif  _2.is_colliding() and  _2.get_collider().is_in_group("Board"):
			NumberLanded = 2
			freeze = true
			Settled = true
		elif  _3.is_colliding() and  _3.get_collider().is_in_group("Board"):
			NumberLanded = 3
			freeze = true
			Settled = true
		elif  _4.is_colliding() and  _4.get_collider().is_in_group("Board"):
			NumberLanded = 4
			freeze = true
			Settled = true
		elif  _5.is_colliding() and  _5.get_collider().is_in_group("Board"):
			NumberLanded = 5
			freeze = true
			Settled = true
		elif  _6.is_colliding() and  _6.get_collider().is_in_group("Board"):
			NumberLanded = 6
			freeze = true
			Settled = true
		elif  _7.is_colliding() and  _7.get_collider().is_in_group("Board"):
			NumberLanded = 7
			freeze = true
			Settled = true
		elif  _8.is_colliding() and  _8.get_collider().is_in_group("Board"):
			NumberLanded = 8
			freeze = true
			Settled = true
		elif  _9.is_colliding() and  _9.get_collider().is_in_group("Board"):
			NumberLanded = 9
			freeze = true
			Settled = true
		elif  _10.is_colliding() and  _10.get_collider().is_in_group("Board"):
			NumberLanded = 10
			freeze = true
			Settled = true
		elif  _11.is_colliding() and  _11.get_collider().is_in_group("Board"):
			NumberLanded = 11
			freeze = true
			Settled = true
		elif  _12.is_colliding() and  _12.get_collider().is_in_group("Board"):
			NumberLanded = 12
			freeze = true
			Settled = true
		else:
			self.linear_velocity = Vector3(randf_range(-5,5), 4, randf_range(-5,5))
			click_1.pitch_scale = randf_range(0.9, 1.1)
			click_1.play()


func _on_mouse_entered() -> void:
	Hovering = true


func _on_mouse_exited() -> void:
	Hovering = false

@export var min_impact_speed: float = 1
@export var sound_cooldown: float = 0.4

var last_sound_time: float = 0.0

func _on_body_entered(_body: Node) -> void:
	
	var current_time := Time.get_ticks_msec() / 1000.0
	
	if current_time - last_sound_time < sound_cooldown:
		return
	
	if linear_velocity.length() < min_impact_speed:
		return
	
	last_sound_time = current_time
	
	var Clicks = randi_range(1,4)
	if Clicks == 1:
		click_1.pitch_scale = randf_range(0.9, 1.1)
		click_1.play()
	if Clicks == 2:
		click_2.pitch_scale = randf_range(0.9, 1.1)
		click_2.play()
	if Clicks == 3:
		click_3.pitch_scale = randf_range(0.9, 1.1)
		click_3.play()
	if Clicks == 4:
		click_4.pitch_scale = randf_range(0.9, 1.1)
		click_4.play()
