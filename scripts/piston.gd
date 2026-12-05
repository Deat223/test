extends Node3D

@export_enum("red", "blue", "green") var color: String = "red"
# red = slow
# blue = normal
# green = fast

@onready var audio_stream_player_3d: AudioStreamPlayer3D = $AudioStreamPlayer3D

@export var bounce_force_red: float = 6.0
@export var bounce_force_blue: float = 10.0
@export var bounce_force_green: float = 12.5

@onready var collision: Area3D = $collision
@onready var animation_player: AnimationPlayer = $launcher/AnimationPlayer
@onready var body: MeshInstance3D = $launcher/body
@onready var pusher: MeshInstance3D = $launcher/pusher
@onready var shaft: MeshInstance3D = $launcher/shaft


func _ready() -> void:
	update_launcher_colors()


func update_launcher_colors() -> void:
	var gray := Color(0.455, 0.455, 0.455, 1.0)
	set_mesh_color(body, gray)
	set_mesh_color(shaft, gray)
	
	match color:
		"red":
			set_mesh_color(pusher, Color(1.0, 0.0, 0.0, 1.0))
		"blue":
			set_mesh_color(pusher, Color(0.0, 0.0, 1.0, 1.0))
		"green":
			set_mesh_color(pusher, Color(0.0, 1.0, 0.0, 1.0))
		_:
			push_warning("Launcher has an unset or invalid color: '%s'" % color)


func set_mesh_color(mesh: MeshInstance3D, new_color: Color) -> void:
	var mat := StandardMaterial3D.new()
	mat.albedo_color = new_color
	mesh.material_override = mat


func _on_collision_body_entered(other_body: Node3D) -> void:
	if other_body.is_in_group("player") and other_body.has_method("launch"):
		animation_player.play("activate")
		audio_stream_player_3d.play()
		
		var force: float = 0.0
		match color:
			"red":
				force = bounce_force_red
			"blue":
				force = bounce_force_blue
			"green":
				force = bounce_force_green
		
		other_body.launch(global_basis.y.normalized() * force)


func _on_color_timer_timeout() -> void:
	update_launcher_colors()
