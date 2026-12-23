extends Node2D


@export var boule_scene: PackedScene
@export var temps_bonus: float = 1.0
@export var nombre_boules: int = 2

var score: int = 0

# variable appélé des éléments de l'ui
@onready var label: Label = $CanvasLayer/Label
@onready var temps_label: Label = $CanvasLayer/TempsLabel
@onready var partie_timer: Timer = $PartieTimer
@onready var ecran_fin: ColorRect = $CanvasLayer/EcranFin
@onready var score_final: Label = $CanvasLayer/EcranFin/CenterContainer/VBoxContainer/ScoreFinal
@onready var retry: Button = $CanvasLayer/EcranFin/CenterContainer/VBoxContainer/Retry

func _ready() -> void:
	label.text = "Score : 0"
	ecran_fin.hide()
	$Timer.timeout.connect(_creer_boule)
	partie_timer.timeout.connect(_fin_de_partie)
	retry.pressed.connect(_on_retry)
	
func _process(_delta: float) -> void:
	temps_label.text = "Temps : " + str(ceili(partie_timer.time_left))
	
func _creer_boule() -> void:
	var largeur := get_viewport_rect().size.x
	for i in range(nombre_boules):
		var boule := boule_scene.instantiate() as Boule
		boule.position = Vector2(randf_range(20.0, largeur - 20.0), -20.0)
		if randf() < 0.2:
			boule.type = Boule.TypeBoule.DOREE
		boule.ramassee.connect(_on_boule_ramassee)
		add_child(boule)

func _on_boule_ramassee(points: int) -> void:
	score += points
	label.text = "Score : " + str(score)
	partie_timer.start(partie_timer.time_left + temps_bonus)

func _fin_de_partie() -> void:
	temps_label.text = "Temps : 0"
	score_final.text = "Score final : " + str(score)

	#supprime les boules encore présentes
	for enfant in get_children():
		if enfant is Boule:
			enfant.queue_free()
	
	ecran_fin.show()
	get_tree().paused = true

func _on_retry() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()
 
