extends Sprite2D

var has_mouse: bool
var slider_min:= 256.0
var slider_max:= 896.0
@onready var gamemanager: Node = $"../Gamemanager"
var config = ConfigFile.new()
var target_bac

func _process(_delta: float) -> void:
	if has_mouse and Input.is_action_pressed("left_click"):
		var mouse_x = get_global_mouse_position().x
		if mouse_x <= slider_min: global_position.x = 256.0
		elif mouse_x >= slider_max: global_position.x = 896.0
		else: global_position.x = mouse_x
		target_bac = roundf(((global_position.x-slider_min)/(slider_max-slider_min))*100.0) + 1
		gamemanager.amount_change(target_bac)

func _on_area_2d_mouse_entered() -> void:
	has_mouse = true
	
func _on_area_2d_mouse_exited() -> void:
	has_mouse = false
	print(target_bac)
	config.set_value("concentration", "amount", target_bac)
	config.save("user://concentrations.cfg")
