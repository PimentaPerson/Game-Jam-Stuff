extends Node
var damage : int
var weapon_IMG : Texture2D
var weapon_id : int
var weapon_name : String
var is_melee : bool


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if weapon_id == 2:
		weapon_name = "Calculator"
		damage = 2
		is_melee = true
		weapon_id = 2
		print(weapon_name)
	if weapon_id == 1:
		weapon_name = "Stick"
		damage = 3
		is_melee = true
		weapon_id = 1
		print(weapon_name)
		
