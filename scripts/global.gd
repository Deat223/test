extends Node
@warning_ignore_start("unused_signal")
signal button_pressed
signal button_unpressed
signal close_door
signal next_level
signal game_end
@warning_ignore_restore("unused_signal")
var bullet_type:String = "fast"
var bounce:bool = false
var level:int = 0

var restarts: int = 0



var fast_unlock: bool = true
var slow_unlock:bool = true
var breaker_unlock:bool = false
var bounce_unlock: bool = false





var level1beat:bool = false
var level2beat:bool = false
var level3beat:bool = false
var level4beat:bool = false
var level5beat:bool = false
var level6beat:bool = false
var level7beat:bool = false
var level8beat:bool = false
var level9beat:bool = false
var level10beat:bool = false
var level11beat:bool = false
var level12beat:bool = false
var level13beat:bool = false
var level14beat:bool = false
var level15beat:bool = false



func _ready() -> void:
	level = 0
	
	
	
	#highlight all and press ctrl+k to uncomment and comment
	
	level1beat = true
	level2beat = true
	level3beat = true
	level4beat = true
	level5beat = true
	level6beat = true
	level7beat = true
	level8beat = true
	level9beat = true
	level10beat = true
	level11beat = true
	level12beat = true
	level13beat = true
	level14beat = true
	level15beat = true
	
	
	
	
	
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:

	
	if Input.is_action_just_pressed("slot1") and fast_unlock == true:
		bullet_type = "fast"
	if Input.is_action_just_pressed("slot2") and slow_unlock == true:
		bullet_type = "slow"
	if Input.is_action_just_pressed("slot3") and breaker_unlock == true:
		bullet_type = "breaker"
	if Input.is_action_just_pressed("toggle_bounce") and bounce_unlock == true:
		if bounce == false:
			bounce = true
		elif bounce == true:
			bounce = false

func nextlevel():


	if get_tree().current_scene.scene_file_path == "res://scenes/levels/main_menu.tscn":
		get_tree().change_scene_to_file("res://scenes/levels/level_1.tscn")
		
	elif get_tree().current_scene.scene_file_path == "res://scenes/levels/level_1.tscn":
		get_tree().change_scene_to_file("res://scenes/levels/level_2.tscn")
		level1beat = true
		
	elif get_tree().current_scene.scene_file_path == "res://scenes/levels/level_2.tscn":
		get_tree().change_scene_to_file("res://scenes/levels/level_3.tscn")
		level2beat = true
	elif get_tree().current_scene.scene_file_path == "res://scenes/levels/level_3.tscn":
		get_tree().change_scene_to_file("res://scenes/levels/level_4.tscn")
		level3beat = true
		slow_unlock = true
	elif get_tree().current_scene.scene_file_path == "res://scenes/levels/level_4.tscn":
		get_tree().change_scene_to_file("res://scenes/levels/level_5.tscn")
		level4beat = true
	elif get_tree().current_scene.scene_file_path == "res://scenes/levels/level_5.tscn":
		get_tree().change_scene_to_file("res://scenes/levels/level_6.tscn")
		level5beat = true
		breaker_unlock = true
	elif get_tree().current_scene.scene_file_path == "res://scenes/levels/level_6.tscn":
		get_tree().change_scene_to_file("res://scenes/levels/level_7.tscn")
		level6beat = true
	elif get_tree().current_scene.scene_file_path == "res://scenes/levels/level_7.tscn":
		get_tree().change_scene_to_file("res://scenes/levels/level_8.tscn")
		level7beat = true
	elif get_tree().current_scene.scene_file_path == "res://scenes/levels/level_8.tscn":
		get_tree().change_scene_to_file("res://scenes/levels/level_9.tscn")
		level8beat = true
	elif get_tree().current_scene.scene_file_path == "res://scenes/levels/level_9.tscn":
		get_tree().change_scene_to_file("res://scenes/levels/level_10.tscn")
		level9beat = true
	elif get_tree().current_scene.scene_file_path == "res://scenes/levels/level_10.tscn":
		get_tree().change_scene_to_file("res://scenes/levels/level_11.tscn")
		level10beat = true
	elif get_tree().current_scene.scene_file_path == "res://scenes/levels/level_11.tscn":
		get_tree().change_scene_to_file("res://scenes/levels/level_12.tscn")
		level11beat = true
	elif get_tree().current_scene.scene_file_path == "res://scenes/levels/level_12.tscn":
		get_tree().change_scene_to_file("res://scenes/levels/level_13.tscn")
		level12beat = true
	elif get_tree().current_scene.scene_file_path == "res://scenes/levels/level_13.tscn":
		get_tree().change_scene_to_file("res://scenes/levels/level_14.tscn")
		level13beat = true
	elif get_tree().current_scene.scene_file_path == "res://scenes/levels/level_14.tscn":
		get_tree().change_scene_to_file("res://scenes/levels/level_15.tscn")
		level14beat = true
	elif get_tree().current_scene.scene_file_path == "res://scenes/levels/level_15.tscn":
		get_tree().change_scene_to_file("res://scenes/levels/level_16.tscn")
		level15beat = true

	print(level)


func reset_values():
	level = 1
	restarts = 0
	bullet_type = "fast"


func end_game():
	get_tree().change_scene_to_file("res://scenes/levels/main_menu.tscn")
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	
