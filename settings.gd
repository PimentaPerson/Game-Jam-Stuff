extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	toggle_settings(Maingame.settings_state)
	get_node("ColorRect").size = global_scale

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func toggle_settings(turned_on: bool):
	visible = turned_on
	var children = get_children()
	for node in children:
		if node.name.ends_with("Button"):
			node.disabled = !turned_on
	Maingame.settings_state = turned_on


func _on_exit_button_pressed() -> void:
	get_tree().quit()


func _on_resume_button_pressed() -> void:
	toggle_settings(!Maingame.settings_state)
