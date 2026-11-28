extends Area2D

var camera
var tween : Tween
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		var camera = body.get_node("Camera2D")
		tween = create_tween()

		tween.tween_property(
			camera, "position_smoothing_speed", 60.0, 0.6)
		await tween.finished

		camera.reset_smoothing()
		camera.position_smoothing_enabled = false


func _on_body_exited(body: Node2D) -> void:
	if body is CharacterBody2D:
		if body.tping == false:
			if tween:
				tween.kill()
			var camera = body.get_node("Camera2D")
			camera.position_smoothing_enabled = true
			camera.position_smoothing_speed = 5.0
