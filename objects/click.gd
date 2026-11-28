extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		var tween:= create_tween()
		tween.tween_property(self,"modulate:a",0.0,0.5)
		var main = get_parent()
		main.click_unlock = true
		var text = main.get_node("text")
		text.get_node("Label6").visible = true
			
		
