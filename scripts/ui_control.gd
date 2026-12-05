extends Node2D

@onready var crosshair: CanvasLayer = $"../crosshair"
@onready var ui: CanvasLayer = $"../UI"



@onready var toggle_anim: AnimationPlayer = $"../UI/toggle_anim"


@onready var pause_menu: CanvasLayer = $"../pause_menu"
@onready var restart: Button = $"../pause_menu/restart"
@onready var main_menu: Button = $"../pause_menu/main_menu"
@onready var quit: Button = $"../pause_menu/quit"

@onready var audio_stream_player: AudioStreamPlayer = $"../AudioStreamPlayer"

@onready var restart_timer: Timer = $"../Timer"
@onready var menu_timer: Timer = $"../Timer2"


@onready var toggle_icon: Sprite2D = $"../UI/toggle"
@onready var fast_icon: Sprite2D = $"../UI/fast_icon"
@onready var slow_icon: Sprite2D = $"../UI/slow_icon"
@onready var breaker_icon: Sprite2D = $"../UI/breaker_icon"
@onready var _1: Label = $"../UI/1"
@onready var fast: Label = $"../UI/fast"
@onready var f: Label = $"../UI/f"
@onready var bounce: Label = $"../UI/bounce"
@onready var _2: Label = $"../UI/2"
@onready var slow: Label = $"../UI/slow"
@onready var _3: Label = $"../UI/3"
@onready var breaker: Label = $"../UI/breaker"


func _ready() -> void:
	pause_menu.hide()
	if global.bounce == true:
		toggle_anim.play("toggle_on")
 




func _process(_delta: float) -> void:
	if global.fast_unlock == false:
		fast_icon.hide()
		_1.hide()
		fast.hide()
	if global.slow_unlock == false:
		slow_icon.hide()
		_2.hide()
		slow.hide()
	if global.breaker_unlock == false:
		breaker_icon.hide()
		_3.hide()
		breaker.hide()
	if global.bounce_unlock == false:
		toggle_icon.hide()
		f.hide()
		bounce.hide()
	
	if global.fast_unlock == true:
		fast_icon.show()
		_1.show()
		fast.show()
	if global.slow_unlock == true:
		slow_icon.show()
		_2.show()
		slow.show()
	if global.breaker_unlock == true:
		breaker_icon.show()
		_3.show()
		breaker.show()
	if global.bounce_unlock == true:
		toggle_icon.show()
		f.show()
		bounce.show()
	
	
	if global.bullet_type == "fast":
		fast_icon.self_modulate = Color(0.537, 0.537, 0.537, 1.0)
		slow_icon.self_modulate = Color(1,1,1,1)
		breaker_icon.self_modulate = Color(1,1,1,1)
	if global.bullet_type == "slow":
		fast_icon.self_modulate = Color(1,1,1,1)
		slow_icon.self_modulate = Color(0.537, 0.537, 0.537, 1.0)
		breaker_icon.self_modulate = Color(1,1,1,1)
	if global.bullet_type == "breaker":
		fast_icon.self_modulate = Color(1,1,1,1)
		slow_icon.self_modulate = Color(1,1,1,1)
		breaker_icon.self_modulate = Color(0.537, 0.537, 0.537, 1.0)


	if Input.is_action_just_pressed("toggle_bounce") and global.bounce == false:
		toggle_anim.play("toggle_off")
	elif Input.is_action_just_pressed("toggle_bounce") and global.bounce == true:
		toggle_anim.play("toggle_on")



func _on_restart_button_up() -> void:
	audio_stream_player.play()
	global.restarts += 1
	SceneTransition.change_scene(1)
	restart_timer.start()
	
	


func _on_main_menu_button_up() -> void:
	audio_stream_player.play()
	SceneTransition.change_scene(1)
	menu_timer.start()
	


func _on_quit_button_up() -> void:
	pause_menu.hide()
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	audio_stream_player.play()
