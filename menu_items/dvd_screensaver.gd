extends RigidBody2D

@export var speed = 400.0

var direction = Vector2(1, 1).normalized()

##worsk ish but should be hard coded...
func _ready():
	gravity_scale = 0
	linear_velocity = direction * speed

func _integrate_forces(state):
	if state.get_contact_count() > 0:
		linear_velocity = linear_velocity.normalized() + speed
