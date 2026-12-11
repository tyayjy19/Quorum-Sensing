extends RigidBody2D

var force: Vector2

func _ready() -> void:
	linear_velocity = force
