extends Node3D

@onready var credits_2: Node2D = $CanvasLayer/credits2
@onready var animation_player: AnimationPlayer = $AnimationPlayer

@onready var blip: AudioStreamPlayer = $Blip
@onready var timer: Timer = $CanvasLayer/Timer

@onready var camera: Node3D = $world/camera
@export var swivel_speed = 15

@onready var play: Button = $CanvasLayer/play
@onready var quit: Button = $CanvasLayer/quit
@onready var credits: Button = $CanvasLayer/credits

@onready var levels_timer: Timer = $levels_timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	global.game_end.connect(credits_roll)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	camera.rotation.y += swivel_speed * 0.01 * delta


func _on_play_button_up() -> void:
	blip.play()
	SceneTransition.change_scene(1)
	timer.start()
	
	


func _on_quit_button_up() -> void:
	blip.play()
	get_tree().quit()



func _on_credits_button_up() -> void:
	blip.play()
	animation_player.play("credits scroll")
	


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "credits scroll":
		animation_player.play("RESET")


func _on_levels_button_up() -> void:
	SceneTransition.change_scene(1)
	levels_timer.start()
	


func _on_timer_timeout() -> void:
	global.nextlevel()


func _on_levels_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/levels.tscn")


func credits_roll():
	animation_player.play("credits scroll")
