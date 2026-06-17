extends CharacterBody2D

const SPEED = 80.0

@export var punkt_lewy: float = 100
@export var punkt_prawy: float = -100

var kierunek = 1.0

func _physics_process(delta):
	if not is_on_floor():
		velocity += get_gravity() * delta

	velocity.x = SPEED * kierunek

	if global_position.x >= punkt_prawy:
		kierunek = -1.0
		$Sprite2D.flip_h = true
	elif global_position.x <= punkt_lewy:
		kierunek = 1.0
		$Sprite2D.flip_h = false

	move_and_slide()
