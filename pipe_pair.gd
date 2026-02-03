extends CharacterBody2D

const spacing = 20
#const offset = 0 # max -> 95  min -> -34
const speed = -70

const score_audio = preload("res://score.wav")

var stupidwrdnd = false

func _ready() -> void:
	$birbdetector.monitoring = true
	$audio.stream = score_audio
	reset()
	random_pos()   

func random_pos():
	var offset = randi_range(-34, 95)
	#print(offset)
	$pipe1.position.y = offset - ($pipe1.texture.get_height()/2) - spacing
	$pipe2.position.y = offset + ($pipe2.texture.get_height()/2) + spacing
	$col1.position.y = offset - ($pipe1.texture.get_height()/2) - spacing
	$col2.position.y = offset + ($pipe2.texture.get_height()/2) + spacing
	$birbdetector.position.y = offset
	#$birbdetector/colider.shape.set_size(Vector2())

func reset(): 
	$pipe1.global_position.x = 400
	$pipe2.global_position.x = 400
	$col1.global_position.x = 400
	$col2.global_position.x = 400
	$birbdetector.global_position.x = 400

func _physics_process(delta: float) -> void:
	if not Global.dead:
		velocity.x = speed
		if not stupidwrdnd: stupidwrdnd = true
	else:
		velocity.x = 0
		# zrup to po resecie game over iykyk
		if stupidwrdnd:
			reset()
			stupidwrdnd = false
			
	move_and_slide()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if position.x < -30: 
		position.x = get_viewport_rect().size.x + 20
		random_pos()


func _on_birbdetector_body_shape_exited(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	if body == get_tree().get_nodes_in_group("player")[0] and not Global.dead: 
		Global.score_up()
		$audio.play()
		print("Score: ", Global.score)
