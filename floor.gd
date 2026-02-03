extends Sprite2D

@export var floor_speed = 40

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if position.x <= -(get_viewport_rect().size.x/2):
		position.x = get_viewport_rect().size.x + get_viewport_rect().size.x/2 - 1
	else:
		position.x -= floor_speed * delta
	
