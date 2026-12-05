extends Node3D

@onready var button_collision: Area3D = $button_collision

@onready var cylinder: MeshInstance3D = $button/Cylinder

@onready var glass_breaking: AudioStreamPlayer3D = $glass_breaking
@onready var button_click: AudioStreamPlayer3D = $button_click

@onready var button_case: MeshInstance3D = $button/Cylinder_003


@onready var animation_player: AnimationPlayer = $AnimationPlayer

@onready var gpu_particles_3d: GPUParticles3D = $GPUParticles3D

@onready var timer: Timer = $Timer
@onready var timer_label: Label3D = $timer_label

var case_destroyed:bool = false


@export_group("timer button")
@export var timer_button:bool
@export var timer_wait_time:float = 3.0
var timer_started:bool
@export_group("color")
@export_enum("red", "green") var color: String

@export_group("button case")
@export var covered:bool 

func _ready() -> void:
	if cylinder.material_override:
		cylinder.material_override = cylinder.material_override.duplicate()

	if color == "red":
		cylinder.material_override.albedo_color = Color(1.0, 0.0, 0.0, 1.0)
	elif color == "green":
		cylinder.material_override.albedo_color = Color(0.0, 1.0, 0.0, 1.0)
	else:
		cylinder.material_override.albedo_color = Color(0.525, 0.525, 0.525, 1.0)
	
	timer.wait_time = timer_wait_time
	
	if covered == true:
		button_case.show()
	if covered == false:
		button_case.queue_free()
		case_destroyed = true

func _process(_delta: float) -> void:
	if timer_started == true:
		timer_label.text = str(snapped(timer.time_left, 0.01))

func _on_button_collision_area_entered(area: Area3D) -> void:
	if color == "green":
		if area.is_in_group("bullet") and area.is_in_group("fast") and case_destroyed == true:
			if not area.is_in_group("breaker"):
				if timer_button == true:
					button_collision.set_deferred("monitoring", false)
				else:
					button_collision.queue_free()
				global.button_pressed.emit()
				animation_player.play("press")
				button_click.play()
				button_click.pitch_scale = 1.35
				if timer_button == true:
					timer.start()
					timer_started = true
	elif color == "red":
		if area.is_in_group("bullet") and area.is_in_group("slow") and case_destroyed == true:
			if not area.is_in_group("breaker"):
				if timer_button == true:
					button_collision.set_deferred("monitoring", false)
				else:
					button_collision.queue_free()
				global.button_pressed.emit()
				animation_player.play("press")
				button_click.play()
				button_click.pitch_scale = 1.35
				if timer_button == true:
					timer.start()
					timer_started = true
	else:
		if area.is_in_group("bullet") and case_destroyed == true:
			if not area.is_in_group("breaker"):
				if timer_button == true:
					button_collision.set_deferred("monitoring", false)
				else:
					button_collision.queue_free()
				global.button_pressed.emit()
				animation_player.play("press")
				button_click.play()
				button_click.pitch_scale = 1.35
				if timer_button == true:
					timer.start()
					timer_started = true

func _on_button_case_area_entered(area: Area3D) -> void:
	if area.is_in_group("breaker") and covered == true and case_destroyed == false:
		if area.is_in_group("bullet"):
			case_destroyed = true
			button_case.queue_free()
			gpu_particles_3d.emitting = true
			glass_breaking.play()


func _on_timer_timeout() -> void:
	animation_player.play("unpress")
	button_collision.set_deferred("monitoring", true)
	global.button_unpressed.emit()
	timer_started = false
	timer_label.text = ""
	button_click.pitch_scale = 1
	button_click.play()
