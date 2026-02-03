extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.updateUI.connect(update_ui)

func update_ui():
	$points.text = str("[center]",Global.score,"[/center]") 
	
	if Global.dead:
		$AnimationPlayer.play("game_over")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
