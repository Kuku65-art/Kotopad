
extends Area2D

signal missed

@export var fall_speed: float = 200.0
@export var points: int = 1

@onready var sprite: Sprite2D = $Sprite2D

var cat_textures: Array[Texture2D] = [
	preload("res://assets/cats/кот1.png"),
	preload("res://assets/cats/кот2.png"),
	preload("res://assets/cats/кот3.png")
]

func _process(delta: float) -> void:
	position.y += fall_speed * delta

	var screen_height = get_viewport_rect().size.y

	if position.y > screen_height + 50:
		missed.emit()
		queue_free()
		
func set_cat_type(cat_type: int) -> void:
	print("Sprite найден: ", get_node_or_null("Sprite2D"))
	print("Тип котика: ", cat_type)

	var sprite_node = get_node_or_null("Sprite2D")

	sprite_node.texture = cat_textures[cat_type]
