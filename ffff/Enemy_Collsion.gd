extends CharacterBody2D

func _ready():
	$HitBox.body_entered.connect(_on_hit)

func _on_hit(body):
	if body is CharacterBody2D:
		body.global_position = body.pozycja_startowa
		body.velocity = Vector2.ZERO
