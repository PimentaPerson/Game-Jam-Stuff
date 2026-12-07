extends ColorRect
var weapons_possible : Array = ["Stick","Calculator"]
var weapons_swapped : Array
var already_looted = false
var has_weapon

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	if already_looted == false and PlayerInfo.weapon_id <= 0:
		weapons_possible[0] = 1
		weapons_possible[1] = 2
		var loot = weapons_possible.pick_random()
		print(loot)
		PlayerInfo.weapon_id = loot
		print(PlayerInfo.weapon_id)
		
	if PlayerInfo.weapon_id > 0 and already_looted == false:
		swap()
	
	
	
func swap():
	pass
	
func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Preparation.tscn")
