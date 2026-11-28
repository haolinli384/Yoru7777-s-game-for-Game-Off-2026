extends Area2D
@export var number:int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label.text = str(number)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	var main = get_parent().get_parent()
	for child in main.get_children():
		if child == main.get_node("gates"):
			var gates = child
			for gate in gates.get_children():
				if gate.number == number:
					gate.gone()
					
	var tween:= create_tween()
	tween.tween_property(self,"modulate:a",0.0,0.5)
	await tween.finished
	queue_free()
