extends Node2D

var bg_color:Color
var click_unlock = false
var glasses = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_color("yellow")
	for child in $hidden.get_children():
		child.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func update_color(target_color:String):
	$blue.collision_enabled = true
	$yellow.collision_enabled = true
	$green.collision_enabled = true
	$red.collision_enabled = true
	$pink.collision_enabled = true
	$cyan.collision_enabled = true
	for child in $moving.get_children():
		if "color" in child:
			child.get_node("CollisionShape2D").set_deferred("disabled",false)
	if glasses == false:
		$player/Main.texture = load("res://art/main.png")
	
	if target_color == "blue":
		bg_color = Color("0d00aa")
		$blue.collision_enabled = false
		if glasses == false:
			$player/Main.texture = load("res://art/main_h.png")
		
	elif target_color == "yellow":
		bg_color = Color("d9b829")
		$yellow.collision_enabled = false
	elif target_color == "green":
		bg_color = Color("006b3c")
		$green.collision_enabled = false
	elif target_color == "red":
		bg_color = Color("92232eff")
		$red.collision_enabled = false
		if glasses == false:
			$player/Main.texture = load("res://art/main_s.png")
	elif target_color == "pink":
		bg_color = Color("cc7898")
		$pink.collision_enabled = false
	elif target_color == "cyan":
		bg_color = Color("78bdb5")
		$cyan.collision_enabled = false
		
	for child in $moving.get_children():
		if "color" in child:
			child.get_node("CollisionShape2D").set_deferred("disabled",child.color == target_color)
		
		
	$bg.color = bg_color
	
func unlock_glasses():
	glasses = true
	$player/Main.texture = load("res://art/wearing.png")
	for child in $hidden.get_children():
		child.visible = true
