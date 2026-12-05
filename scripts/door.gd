extends Node3D

@onready var animation_player: AnimationPlayer = $door/AnimationPlayer
@onready var label_3d: Label3D = $Label3D
var font = load("res://assets/2d_assets/Chonky Bunny.ttf")

@onready var audio_stream_player_3d: AudioStreamPlayer3D = $AudioStreamPlayer3D

@export var button_num:int
var pressed_buttons:int
var open:bool

@onready var timer: Timer = $Timer
@onready var timer_2: Timer = $Timer2


func _ready() -> void:
	global.button_pressed.connect(pressed_button)
	global.button_unpressed.connect(unpressed_button)
	global.close_door.connect(close_door)
	open = false


func _process(_delta: float) -> void:
	label_3d.font = font
	label_3d.text = "Buttons Remaining: " + str(button_num - pressed_buttons)


func pressed_button():
	pressed_buttons += 1
	if pressed_buttons == button_num:
		animation_player.play("open")
		audio_stream_player_3d.play()
		open = true


func unpressed_button():
	pressed_buttons -= 1
	if open == true:
		animation_player.play("close")
		audio_stream_player_3d.play()
	


func close_door():
	if open == true:
		animation_player.play("close")
		audio_stream_player_3d.play()
		open = false
	timer_2.start()
	timer.start()


func _on_timer_timeout() -> void:
	
	if global.level == 15:
		global.end_game()
		global.game_end.emit()
	else:
		global.nextlevel()


func _on_timer_2_timeout() -> void:
	SceneTransition.change_scene(1)
