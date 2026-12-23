extends CharacterBody2D

@export var speed:float = 200.0

@onready var sprite: Sprite2D = $Sprite2D

func _physics_process(delta: float) -> void:
	# Gravité du personnage
	if not is_on_floor():
		velocity += get_gravity() * delta
	var direction := Input.get_axis("left", "right")
	velocity.x = direction * speed
	if direction != 0.0:
		sprite.flip_h = direction < 0.0
	move_and_slide()
