extends Area2D
var speed = 800
@export var damage : int
@export var weapon_IMG : Texture2D
@export var weapon_id : int
@export var weapon_name : String
@export var is_melee : bool
@onready var weapon_hitbox: Area2D = $WeaponHitbox
@onready var areacollision: CollisionShape2D = $WeaponHitbox/Areacollision


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group("Player")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var velocity = Vector2.ZERO
	if Input.is_action_pressed("Left"):
		velocity.x -= 1
	if Input.is_action_pressed("Right"):
		velocity.x += 1
	if Input.is_action_pressed("Down"):
		velocity.y += 1
	if Input.is_action_pressed("Up"):
		velocity.y -= 1
		
	if velocity.length() > 0:
		velocity = velocity.normalized() * speed
		
	position += velocity * delta
	
	if Input.is_action_pressed("Attack") and is_melee:
		areacollision.disabled = false
	else:
		areacollision.disabled = true
		
	################   #
	#WEAPON HANDLER####  #
	################   #
	damage = PlayerInfo.damage
	weapon_IMG = PlayerInfo.weapon_IMG
	weapon_id = PlayerInfo.weapon_id
	weapon_name = PlayerInfo.weapon_name
	is_melee = PlayerInfo.is_melee
	


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.has_method("Damage"):
		area.damage()
