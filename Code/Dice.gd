extends RigidBody3D

@onready var _1: RayCast3D = %"1"
@onready var _2: RayCast3D = %"2"
@onready var _3: RayCast3D = %"3"
@onready var _4: RayCast3D = %"4"
@onready var _5: RayCast3D = %"5"
@onready var _6: RayCast3D = %"6"

@onready var still_time: Timer = %StillTime

@export var Settled = false
@export var NumberLanded = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if self.linear_velocity.is_zero_approx() and not Settled:
		if still_time.is_stopped():
			still_time.start()



func _on_still_time_timeout() -> void:
	if self.linear_velocity.is_zero_approx():
		freeze = true
		Settled = true
		if  _1.is_colliding() and  _1.get_collider().is_in_group("Board"):
			print(1)
			NumberLanded = 1
		if  _2.is_colliding() and  _2.get_collider().is_in_group("Board"):
			print(2)
			NumberLanded = 2
		if  _3.is_colliding() and  _3.get_collider().is_in_group("Board"):
			print(3)
			NumberLanded = 3
		if  _4.is_colliding() and  _4.get_collider().is_in_group("Board"):
			print(4)
			NumberLanded = 4
		if  _5.is_colliding() and  _5.get_collider().is_in_group("Board"):
			print(5)
			NumberLanded = 5
		if  _6.is_colliding() and  _6.get_collider().is_in_group("Board"):
			print(6)
			NumberLanded = 6
