extends Node3D


@export var swivel_speed = -15
@onready var camera: Node3D = $camera

@onready var wind: AudioStreamPlayer3D = $world/sounds/wind
@onready var wind_timer: Timer = $world/sounds/wind_timer
@onready var blip: AudioStreamPlayer = $world/sounds/Blip

@onready var level_1: Button = $CanvasLayer/Control/level1
@onready var level_2: Button = $CanvasLayer/Control/level2
@onready var level_3: Button = $CanvasLayer/Control/level3
@onready var level_4: Button = $CanvasLayer/Control/level4
@onready var level_5: Button = $CanvasLayer/Control/level5
@onready var level_6: Button = $CanvasLayer/Control/level6
@onready var level_7: Button = $CanvasLayer/Control/level7
@onready var level_8: Button = $CanvasLayer/Control/level8
@onready var level_9: Button = $CanvasLayer/Control/level9
@onready var level_10: Button = $CanvasLayer/Control/level10
@onready var level_11: Button = $CanvasLayer/Control/level11
@onready var level_12: Button = $CanvasLayer/Control/level12
@onready var level_13: Button = $CanvasLayer/Control/level13
@onready var level_14: Button = $CanvasLayer/Control/level14
@onready var level_15: Button = $CanvasLayer/Control/level15

@onready var timer: Timer = $Timer



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	wind_timer.wait_time = randf_range(5, 10)
	wind_timer.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	camera.rotation.y += swivel_speed * 0.01 * delta
	
	
	if global.level1beat == true:
		level_1.disabled = false
	
	if global.level2beat == true:
		level_2.disabled = false
	
	if global.level3beat == true:
		level_3.disabled = false
	
	if global.level4beat == true:
		level_4.disabled = false
	
	if global.level5beat == true:
		level_5.disabled = false
	
	if global.level6beat == true:
		level_6.disabled = false
	
	if global.level7beat == true:
		level_7.disabled = false
	
	if global.level8beat == true:
		level_8.disabled = false
	
	if global.level9beat == true:
		level_9.disabled = false
	
	if global.level10beat == true:
		level_10.disabled = false
	
	if global.level11beat == true:
		level_11.disabled = false
	
	if global.level12beat == true:
		level_12.disabled = false
	
	if global.level13beat == true:
		level_13.disabled = false
	
	if global.level14beat == true:
		level_14.disabled = false
	
	if global.level15beat == true:
		level_15.disabled = false



func _on_wind_timer_timeout() -> void:
	wind.pitch_scale = randf_range(0.8, 1.2)
	wind.play()


func _on_back_button_up() -> void:
	SceneTransition.change_scene(1)
	timer.start()


func _on_level_1_button_up() -> void:
	blip.play()
	get_tree().change_scene_to_file("res://scenes/levels/level_1.tscn")


func _on_level_2_button_up() -> void:
	blip.play()
	get_tree().change_scene_to_file("res://scenes/levels/level_2.tscn")


func _on_level_3_button_up() -> void:
	blip.play()
	global.slow_unlock = true
	get_tree().change_scene_to_file("res://scenes/levels/level_3.tscn")


func _on_level_4_button_up() -> void:
	blip.play()
	get_tree().change_scene_to_file("res://scenes/levels/level_4.tscn")


func _on_level_5_button_up() -> void:
	blip.play()
	get_tree().change_scene_to_file("res://scenes/levels/level_5.tscn")


func _on_level_6_button_up() -> void:
	blip.play()
	global.breaker_unlock = true
	global.slow_unlock = true
	get_tree().change_scene_to_file("res://scenes/levels/level_6.tscn")


func _on_level_7_button_up() -> void:
	blip.play()
	get_tree().change_scene_to_file("res://scenes/levels/level_7.tscn")


func _on_level_8_button_up() -> void:
	blip.play()
	get_tree().change_scene_to_file("res://scenes/levels/level_8.tscn")


func _on_level_9_button_up() -> void:
	blip.play()
	get_tree().change_scene_to_file("res://scenes/levels/level_9.tscn")


func _on_level_10_button_up() -> void:
	blip.play()
	get_tree().change_scene_to_file("res://scenes/levels/level_10.tscn")


func _on_level_11_button_up() -> void:
	blip.play()
	get_tree().change_scene_to_file("res://scenes/levels/level_11.tscn")


func _on_level_12_button_up() -> void:
	blip.play()
	get_tree().change_scene_to_file("res://scenes/levels/level_12.tscn")


func _on_level_13_button_up() -> void:
	blip.play()
	get_tree().change_scene_to_file("res://scenes/levels/level_13.tscn")


func _on_level_14_button_up() -> void:
	blip.play()
	get_tree().change_scene_to_file("res://scenes/levels/level_14.tscn")


func _on_level_15_button_up() -> void:
	blip.play()
	get_tree().change_scene_to_file("res://scenes/levels/level_15.tscn")


func _on_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/levels/main_menu.tscn")
