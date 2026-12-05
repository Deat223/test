extends Node3D

var bullet = preload("res://scenes/bullet.tscn")

@onready var camera_ray: RayCast3D = $"../Camera3D/cameraray"
@onready var bullet_spawn_point: Marker3D = $bullet_spawnPoint
@onready var slingshot: AudioStreamPlayer3D = $"../../slingshot"


func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("use_item") and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		slingshot.pitch_scale = randf_range(0.9, 1.2)
		slingshot.play(0.1)
		shoot()


func shoot() -> void:
	var target_point: Vector3

	if camera_ray.is_colliding():
		target_point = camera_ray.get_collision_point()
	else:
		target_point = camera_ray.to_global(camera_ray.target_position)

	var new_bullet = bullet.instantiate()
	get_tree().current_scene.add_child(new_bullet)

	# Aim the transform cleanly before passing it to the RigidBody3D
	var spawn_transform := Transform3D(Basis(), bullet_spawn_point.global_position)
	spawn_transform = spawn_transform.looking_at(target_point, Vector3.UP)

	new_bullet.launch(spawn_transform)
