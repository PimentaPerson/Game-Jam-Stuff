extends Node2D

func _ready() -> void:
	pass # Replace with function body.


func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		if OS.get_keycode_string(event.keycode) == "Escape":
			if event.pressed:
				print("woah")
				get_node("Settings").toggle_settings(!Maingame.settings_state)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
