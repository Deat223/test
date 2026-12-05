extends Node3D

var music_play:int
@onready var timer: Timer = $Timer

@onready var music_1: AudioStreamPlayer = $music1
@onready var music_2: AudioStreamPlayer = $music2
@onready var music_3: AudioStreamPlayer = $music3
@onready var music_4: AudioStreamPlayer = $music4
@onready var music_5: AudioStreamPlayer = $music5
@onready var music_6: AudioStreamPlayer = $music6


func _ready() -> void:
	music_play = randi_range(1, 6)
	if music_play == 1:
		music_1.play()
	elif music_play == 2:
		music_2.play()
	elif music_play == 3:
		music_3.play()
	elif music_play == 4:
		music_4.play()
	elif music_play == 5:
		music_5.play()
	elif music_play == 6:
		music_6.play()

func _on_timer_timeout() -> void:
	music_play = randi_range(1, 6)
	if music_play == 1:
		music_1.play()
	elif music_play == 2:
		music_2.play()
	elif music_play == 3:
		music_3.play()
	elif music_play == 4:
		music_4.play()
	elif music_play == 5:
		music_5.play()
	elif music_play == 6:
		music_6.play()


func _on_music_1_finished() -> void:
	timer.wait_time = randf_range(5, 20)
	timer.start()


func _on_music_2_finished() -> void:
	timer.wait_time = randf_range(5, 20)
	timer.start()


func _on_music_3_finished() -> void:
	timer.wait_time = randf_range(5, 20)
	timer.start()


func _on_music_4_finished() -> void:
	timer.wait_time = randf_range(5, 20)
	timer.start()


func _on_music_5_finished() -> void:
	timer.wait_time = randf_range(5, 20)
	timer.start()


func _on_music_6_finished() -> void:
	timer.wait_time = randf_range(5, 20)
	timer.start()
