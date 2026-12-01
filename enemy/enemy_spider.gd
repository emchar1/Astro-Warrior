extends Enemy
class_name EnemySpider

# PROPERTIES

var should_follow_player: bool = false


# FUNCTIONS

func _init() -> void:
	scene = preload("res://enemy/enemy_spider.tscn")
	config = preload("res://resources/enemy_spider.tres")


func _ready() -> void:
	await get_tree().process_frame
	
	clones_count = 6
	
	if is_leader:
		_spawn_clones()


func _move(_delta: float) -> void:
	if not is_instance_valid(player):
		return
	
	if position.y >= GameState.screen_size.y * 6/8 and not should_follow_player:
		should_follow_player = true
	
	if should_follow_player:
		velocity = position.direction_to(player.position) * enemy_config.speed
	else:
		velocity = Vector2(0.0, enemy_config.speed)


func _spawn_clones() -> void:
	for i in range(clones_count):
		var mult := i % 3
		var clone = scene.instantiate() as EnemySpider
		clone.is_leader = false
		clone.player = player
		
		GameState.add_child_to_game_scene(clone, "Enemies")
		
		clone.anim_sprite.frame = randi_range(
			0,
			clone.anim_sprite.sprite_frames.get_frame_count("form_m") - 1
		)
		
		clone.enemy_config = config.duplicate()
		clone.setup()
		clone.position = position
		
		clone.position.x += 32.0 * (mult + 1) * (-1 if i > 2 else 1)
		clone.position.y += 16.0 * (mult + 1)
	pass
