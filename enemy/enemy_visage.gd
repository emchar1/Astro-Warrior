extends Enemy
class_name EnemyVisage

# PROPERTIES


# FUNCTIONS

func _init() -> void:
	scene = preload("res://enemy/enemy_visage.tscn")
	config = preload("res://resources/enemy_visage.tres")


func _move(_delta: float) -> void:
	velocity.y = enemy_config.speed
