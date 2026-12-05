extends CanvasLayer

@onready var color_rect: ColorRect = $ColorRect

func change_scene(duration: float = 0.4) -> void:
	# Block mouse clicks during the transition
	color_rect.mouse_filter = Control.MOUSE_FILTER_STOP
	
	# Fade to black
	var tween := create_tween()
	tween.tween_property(color_rect, "modulate:a", 1.0, duration)
	await tween.finished
	
	# Switch the scene
	
	
	# Fade back in
	var fade_in := create_tween()
	fade_in.tween_property(color_rect, "modulate:a", 0.0, duration)
	await fade_in.finished
	
	# Re-enable mouse clicks
	color_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
