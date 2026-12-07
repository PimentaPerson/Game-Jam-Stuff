extends Label
var can_open = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if can_open and Input.is_action_just_pressed("Interact"):
		get_tree().change_scene_to_file("res://Scenes/trashheap.tscn")


func _on_area_2d_area_entered(area: Area2D) -> void:
	can_open = true
	print("is_in_area")
