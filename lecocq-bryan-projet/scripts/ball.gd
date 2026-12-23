class_name Boule
extends Area2D

signal ramassee(points: int)

enum TypeBoule { NORMALE, DOREE}

@export var vitesse_chute: float = 150.0
var type: TypeBoule = TypeBoule.NORMALE


func _ready() -> void:
	body_entered.connect(_on_body_entered)
	if type == TypeBoule.DOREE:
		modulate = Color.GOLD

func _physics_process(delta: float) -> void:
	position.y += vitesse_chute * delta
	
	#supprime la boule si elle sort de l ecran
	if position.y > get_viewport_rect().size.y + 50:
		queue_free()

func get_points() -> int:
	if type == TypeBoule.DOREE:
		return 3
	return 1

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		ramassee.emit(get_points())
	queue_free()
