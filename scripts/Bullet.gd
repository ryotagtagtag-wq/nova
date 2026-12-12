class_name Bullet

extends Area2D

@export var speed: float = -500.0
@export var damage: int = 1

var life_timer: Timer

func _ready() -> void:
	life_timer = get_node("LifeTimer")
	life_timer.timeout.connect(queue_free)
	body_entered.connect(_on_body_entered)
	var shape := RectangleShape2D.new()
	shape.size = Vector2(6, 14)
	get_node("CollisionShape2D").shape = shape

func _process(delta: float) -> void:
	position += Vector2(0, speed) * delta
	if position.y < -20:
		queue_free()

func _on_body_entered(body: Node2D) -> void:
	if body.get_class() == "Enemy":
		body.take_damage(damage)
		queue_free()
