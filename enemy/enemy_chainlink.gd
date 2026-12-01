extends Enemy
class_name EnemyChainlink

# PROPERTIES

var clone_spacing: float = 24.0
var destination_x: float = 0.0


# FUNCTIONS

func _init() -> void:
	scene = preload("res://enemy/enemy_chainlink.tscn")
	config = preload("res://resources/enemy_chainlink.tres")


func _ready() -> void:
	await get_tree().process_frame
	
	clones_count = 6
	
	if is_leader:
		destination_x = position.x
		_spawn_clones()


func _move(delta: float) -> void:
	super._move(delta)
	
	if abs(position.x - destination_x) >= 1.0:
		velocity.x = sign(destination_x - position.x) * enemy_config.speed
	else:
		velocity.x = 0.0


func _spawn_clones() -> void:
	for i in range(clones_count):
		var mult := i % 3
		var clone = scene.instantiate() as EnemyChainlink
		clone.is_leader = false
		
		GameState.add_child_to_game_scene(clone, "Enemies")
		
		clone.enemy_config = config.duplicate()
		clone.setup()
		clone.position = position
		
		clone.destination_x = position.x + \
			clone_spacing * (mult + 1) * (-1 if i > 2 else 1)
