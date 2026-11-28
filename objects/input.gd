extends Area2D

@export var target:String
@export var number:int
var output = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body:Node2D) -> void:
	if body is CharacterBody2D:
		var main = get_parent().get_parent()
		target = main.target_color
		var fa = get_parent()
		for child in fa.get_children():
			if child.output == true and child.number == number:
				child.update(target)
		
		


func _on_button_pressed() -> void:
	var main = get_parent().get_parent()

func update():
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
	else:
		$middle.self_modulate = Color(0.492, 0.492, 0.492, 1.0)
		
