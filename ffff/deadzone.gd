extends Area2D

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body is CharacterBody2D:
		body.global_position = body.pozycja_startowa
		body.velocity = Vector2.ZERO
