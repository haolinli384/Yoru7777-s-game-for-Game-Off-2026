extends Area2D

@export var target:String
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if target == "blue":
		$middle.self_modulate = Color("0d00aa")
	elif target == "yellow":
		$middle.self_modulate = Color("d9b829")
	elif target == "green":
		$middle.self_modulate = Color("006b3c")
	elif target == "red":
		$middle.self_modulate = Color("92232eff")
	elif target == "pink":
		$middle.self_modulate = Color("cc7898")
	elif target == "cyan":
		$middle.self_modulate = Color("78bdb5")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body:Node2D) -> void:
	if body is CharacterBody2D:
		get_parent().get_parent().update_color(target)
		


func _on_button_pressed() -> void:
	var main = get_parent().get_parent()
	if main.click_unlock == true:
		main.update_color(target)
	else:
		pass
