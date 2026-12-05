extends CharacterBody3D

@export var SPEED: float = 5.0
@export var SPRINT_SPEED: float = 7.5
@export var JUMP_VELOCITY: float = 4.5
@export var mouse_sens: float = 0.002
@export var min_look_angle: float = -85.0
@export var max_look_angle: float = 85.0
@export var walk_step_interval: float = 0.5
@export var run_step_interval: float = 0.3

@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer

@onready var neck: Node3D = $neck
@onready var crosshair: CanvasLayer = $crosshair

@onready var slingshot: AudioStreamPlayer3D = $slingshot
@onready var walk: AudioStreamPlayer3D = $walk
@onready var run: AudioStreamPlayer3D = $run


@onready var pause_menu: CanvasLayer = $pause_menu


var external_velocity: Vector3 = Vector3.ZERO
var bounce_timer: float = 0.0
var step_timer: float = 0.0

@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _ready() -> void:
	crosshair.offset = get_viewport().get_visible_rect().size / 2
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _physics_process(delta: float) -> void:
	if bounce_timer > 0.0:
		bounce_timer -= delta

	if not is_on_floor():
		velocity += get_gravity() * delta
	elif bounce_timer <= 0.0:
		# Reset bounce momentum once back on the ground
		external_velocity = Vector3.ZERO

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var input_dir := Input.get_vector("left", "right", "up", "down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	var current_speed := SPRINT_SPEED if Input.is_action_pressed("sprint") else SPEED
	var move_vel := Vector3.ZERO
	
	if direction != Vector3.ZERO and is_on_floor():
		step_timer -= delta
		if Input.is_action_pressed("sprint"):
			animation_player.play("run")
			if step_timer <= 0.0:
				run.play()
				step_timer = run_step_interval
		else:
			animation_player.play("walk")
			if step_timer <= 0.0:
				walk.play()
				step_timer = walk_step_interval
	else:
		step_timer = 0.0
		if direction == Vector3.ZERO:
			animation_player.play("RESET")

	if direction:
		move_vel.x = direction.x * current_speed
		move_vel.z = direction.z * current_speed
	else:
		# Smoothly slow down player input without erasing bounce momentum
		var current_input_x := velocity.x - external_velocity.x
		var current_input_z := velocity.z - external_velocity.z
		move_vel.x = move_toward(current_input_x, 0, current_speed)
		move_vel.z = move_toward(current_input_z, 0, current_speed)

	velocity.x = move_vel.x + external_velocity.x
	velocity.z = move_vel.z + external_velocity.z

	move_and_slide()

func launch(force: Vector3) -> void:
	velocity.y = force.y
	external_velocity = Vector3(force.x, 0.0, force.z)
	bounce_timer = 0.15 # Prevents immediate ground reset on the launch frame

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		pause_menu.hide()
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	elif event.is_action_pressed("pause"):
		pause_menu.show()
		audio_stream_player.play()
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		rotate_y(-event.relative.x * mouse_sens)
		neck.rotate_x(-event.relative.y * mouse_sens)
		neck.rotation.x = clamp(
			neck.rotation.x, 
			deg_to_rad(min_look_angle), 
			deg_to_rad(max_look_angle)
		)


func _on_timer_timeout() -> void:
	get_tree().reload_current_scene()


func _on_timer_2_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/levels/main_menu.tscn")
