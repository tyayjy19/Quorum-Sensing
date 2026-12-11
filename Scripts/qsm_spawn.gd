extends Node2D

var concentration := 1
var config = ConfigFile.new()
var rate := 1.0
@export var qsm: String
@export var type: String
@export var force: Vector2
var change_x := false
var change_y := false
@export var offset: Vector2
@export var screen: String
@export var button: Node

func _ready() -> void:
	button.button_down.connect(_on_button_button_down)
	config.load("user://concentrations.cfg")
	for section in config.get_sections():
		concentration = config.get_value(section, "amount")
	match type:
		"AIP_internal":
			if concentration > 75: rate = 1
			elif concentration >50: rate = 3
			else: rate = 5
			var timer = $timer
			timer.start(3)
		"AIP_external":
			if concentration > 75: rate = 0.5
			elif concentration >50: rate = 3
			else: rate = 0
			if rate != 0:
				var timer = $timer
				timer.start(rate)
	if force.x == 0:
		change_x = true
	if force.y == 0:
		change_y = true
	
	
func _on_timer_timeout() -> void:
	var new_moley = load(qsm).instantiate()
	new_moley.global_position += offset
	if change_x:
		force.x = randf_range(-20.0, 20.0)
	if change_y:
		force.y = randf_range(-20.0, 20.0)
	new_moley.force = force
	add_child(new_moley)


func _on_button_button_down() -> void:
	var bacteria_screen = load("res://Scenes/bacteria_screen.tscn").instantiate()
	get_tree().root.add_child(bacteria_screen)
	get_node(screen).queue_free()
	
