extends Node

var bacteria_num:= 1
var bacteria_list: Array
const BACTERIUM = preload("res://Scenes/bacterium.tscn")

func _ready() -> void:
	print('hello')
	for i in bacteria_num:
		_add_bacteria()
		
func amount_change(i: int) -> void:
	while (i != bacteria_list.size()):
		if (i < bacteria_list.size()):
			bacteria_list.pop_at(randi_range(0, bacteria_list.size()-1)).queue_free()
		elif (i > bacteria_list.size()):
			_add_bacteria()
		elif (i == bacteria_list.size()):
			break

func _add_bacteria() -> void:
		var bacterium = BACTERIUM.instantiate()
		bacterium.position = Vector2(randf_range(0.0+96.0, 1152.0-96.0), randf_range(0.0+96.0, 648.0-96.0))
		bacterium.linear_velocity = Vector2(randf_range(-20.0, 20.0), randf_range(-20.0, 20.0))
		add_child(bacterium)
		bacteria_list.append(bacterium)
		

func _on_button_button_down() -> void:
	var molecule_screen = load("res://Scenes/molecule_screen.tscn").instantiate()
	get_tree().root.add_child(molecule_screen)
	get_node("/root/bacteria_screen").queue_free()
	

func _on_button_2_button_down() -> void:
	var ahl_screen = load("res://Scenes/ahl_screen.tscn").instantiate()
	get_tree().root.add_child(ahl_screen)
	get_node("/root/bacteria_screen").queue_free()
