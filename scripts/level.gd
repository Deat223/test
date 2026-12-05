extends Node3D

@onready var wind: AudioStreamPlayer3D = $world/sounds/wind
@onready var wind_timer: Timer = $world/sounds/wind_timer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if get_tree().current_scene.scene_file_path == "res://scenes/levels/level_1.tscn":
		global.level = 1
		global.fast_unlock = true
		global.slow_unlock = false
		global.breaker_unlock = false
		global.bounce_unlock = false
		global.bounce = false
		global.bullet_type = "fast"
	elif get_tree().current_scene.scene_file_path == "res://scenes/levels/level_2.tscn":
		global.level = 2
		global.fast_unlock = true
		global.slow_unlock = false
		global.breaker_unlock = false
		global.bounce_unlock = false
		global.bounce = false
		global.bullet_type = "fast"
	elif get_tree().current_scene.scene_file_path == "res://scenes/levels/level_3.tscn":
		global.level = 3
		global.fast_unlock = true
		global.slow_unlock = true
		global.breaker_unlock = false
		global.bounce_unlock = false
		global.bounce = false
		global.bullet_type = "fast"
	elif get_tree().current_scene.scene_file_path == "res://scenes/levels/level_4.tscn":
		global.level = 4
		global.fast_unlock = true
		global.slow_unlock = true
		global.breaker_unlock = false
		global.bounce_unlock = false
		global.bounce = false
		global.bullet_type = "fast"
	elif get_tree().current_scene.scene_file_path == "res://scenes/levels/level_5.tscn":
		global.level = 5
		global.fast_unlock = true
		global.slow_unlock = true
		global.breaker_unlock = false
		global.bounce_unlock = false
		global.bounce = false
		global.bullet_type = "fast"
	elif get_tree().current_scene.scene_file_path == "res://scenes/levels/level_6.tscn":
		global.level = 6
		global.fast_unlock = true
		global.slow_unlock = true
		global.breaker_unlock = true
		global.bounce_unlock = false
		global.bounce = false
		global.bullet_type = "fast"
	elif get_tree().current_scene.scene_file_path == "res://scenes/levels/level_7.tscn":
		global.level = 7
		global.fast_unlock = true
		global.slow_unlock = true
		global.breaker_unlock = true
		global.bounce_unlock = false
		global.bounce = false
		global.bullet_type = "fast"
	elif get_tree().current_scene.scene_file_path == "res://scenes/levels/level_8.tscn":
		global.level = 8
		global.fast_unlock = true
		global.slow_unlock = true
		global.breaker_unlock = true
		global.bounce_unlock = true
		global.bounce = false
		global.bullet_type = "fast"
	elif get_tree().current_scene.scene_file_path == "res://scenes/levels/level_9.tscn":
		global.level = 9
		global.fast_unlock = true
		global.slow_unlock = true
		global.breaker_unlock = true
		global.bounce_unlock = true
		global.bounce = false
		global.bullet_type = "fast"
	elif get_tree().current_scene.scene_file_path == "res://scenes/levels/level_10.tscn":
		global.level = 10
		global.fast_unlock = true
		global.slow_unlock = true
		global.breaker_unlock = true
		global.bounce_unlock = true
		global.bounce = false
		global.bullet_type = "fast"
	elif get_tree().current_scene.scene_file_path == "res://scenes/levels/level_11.tscn":
		global.level = 11
		global.fast_unlock = true
		global.slow_unlock = true
		global.breaker_unlock = true
		global.bounce_unlock = true
		global.bounce = false
		global.bullet_type = "fast"
	elif get_tree().current_scene.scene_file_path == "res://scenes/levels/level_12.tscn":
		global.level = 12
		global.fast_unlock = true
		global.slow_unlock = true
		global.breaker_unlock = true
		global.bounce_unlock = true
		global.bounce = false
		global.bullet_type = "fast"
	elif get_tree().current_scene.scene_file_path == "res://scenes/levels/level_13.tscn":
		global.level = 13
		global.fast_unlock = true
		global.slow_unlock = true
		global.breaker_unlock = true
		global.bounce_unlock = true
		global.bounce = false
		global.bullet_type = "fast"
	elif get_tree().current_scene.scene_file_path == "res://scenes/levels/level_14.tscn":
		global.level = 14
		global.fast_unlock = true
		global.slow_unlock = true
		global.breaker_unlock = true
		global.bounce_unlock = true
		global.bounce = false
		global.bullet_type = "fast"
	elif get_tree().current_scene.scene_file_path == "res://scenes/levels/level_15.tscn":
		global.level = 15
		global.fast_unlock = true
		global.slow_unlock = true
		global.breaker_unlock = true
		global.bounce_unlock = true
		global.bounce = false
		global.bullet_type = "fast"




func _on_wind_finished() -> void:
	wind_timer.wait_time = randf_range(1, 1)
	wind_timer.start()


func _on_wind_timer_timeout() -> void:
	wind.pitch_scale = randf_range(0.8, 1.4)
	wind.play(3)
