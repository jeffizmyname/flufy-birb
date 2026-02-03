extends Node

var dead = true
var score = 0
var best_score = 0
signal updateUI

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func score_up(): 
	score += 10
	updateUI.emit()
	
func score_reset(): 
	if score > best_score: best_score = score
	score = 0
	updateUI.emit()
