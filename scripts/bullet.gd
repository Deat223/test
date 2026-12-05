extends RigidBody3D

@export var speed: float = 12.0
@export var damage: int = 25

@onready var mesh_instance_3d: MeshInstance3D = $Area3D/MeshInstance3D
@onready var audio_stream_player_3d: AudioStreamPlayer3D = $AudioStreamPlayer3D
@onready var area_3d: Area3D = $Area3D

func _ready() -> void:
	freeze = false
	continuous_cd = true
	gravity_scale = 0.0

	if mesh_instance_3d.material_override == null:
		mesh_instance_3d.material_override = StandardMaterial3D.new()
	else:
		mesh_instance_3d.material_override = mesh_instance_3d.material_override.duplicate()

	match global.bullet_type:
		"fast":
			speed = 20.0
			mesh_instance_3d.material_override.albedo_color = Color(0.0, 1.0, 0.0, 1.0)
		"slow":
			speed = 4.0
			mesh_instance_3d.material_override.albedo_color = Color(1.0, 0.0, 0.0, 1.0)
		"breaker":
			speed = 12.0
			mesh_instance_3d.material_override.albedo_color = Color(1.0, 0.0, 1.0, 1.0)


	add_to_group("bullet")
	add_to_group(global.bullet_type)
	if global.bounce == true:
		add_to_group("bounce")
	else:
		pass
	area_3d.add_to_group(global.bullet_type)

	var lifetime := 30.0 if is_in_group("slow") else 15.0
	get_tree().create_timer(lifetime).timeout.connect(queue_free)

func launch(shoot_transform: Transform3D) -> void:
	global_transform = shoot_transform
	linear_velocity = -shoot_transform.basis.z * speed

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body == self or body.is_in_group("player") or body.is_in_group("bullet"):
		return

	
	audio_stream_player_3d.play()

	if not is_in_group("bounce"):
		hide()
		area_3d.set_deferred("monitoring", false)
		linear_velocity = Vector3.ZERO
		await audio_stream_player_3d.finished
		queue_free()
