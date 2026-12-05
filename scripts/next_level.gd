extends Node3D


@export_enum("entrance", "exit") var type:String
@export var last_level:bool = false
@onready var area_3d: Area3D = $Area3D

@onready var audio_stream_player_3d: AudioStreamPlayer3D = $AudioStreamPlayer3D

@onready var door: Node3D = $door
@onready var animation_player: AnimationPlayer = $door/AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if type == "entrance":
		animation_player.play("open")
		audio_stream_player_3d.play()
		area_3d.queue_free()
	elif type == "exit":
		door.queue_free()



func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		global.close_door.emit()
