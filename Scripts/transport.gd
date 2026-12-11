extends Area2D

@export var molecule_parent: Node2D
var transporting:= false
@export var exit_molecule: String
@export var offset: Vector2
@export var force: Vector2
var change_x := false
var change_y := false

func _ready() -> void:
	monitoring = true
	body_entered.connect(_on_transport_body_entered)
	$AnimatedSprite2D.play("default")
	if force.x == 0:
		change_x = true
	if force.y == 0:
		change_y = true

func _on_transport_body_entered(body: Node2D) -> void:
	if body.get_parent() == molecule_parent:
		$AnimatedSprite2D.play("pass through")
		transporting = true
		body.queue_free()
		
func _process(_delta: float) -> void:
	if transporting and !$AnimatedSprite2D.is_playing() and $AnimatedSprite2D.animation == "pass through":
		$AnimatedSprite2D.play("default")
		transporting = false
		var new_moley = load(exit_molecule).instantiate()
		new_moley.global_position += offset
		if change_x:
			force.x = randf_range(-20.0, 20.0)
		if change_y:
			force.y = randf_range(-20.0, 20.0)
		new_moley.force = force
		add_child(new_moley)
