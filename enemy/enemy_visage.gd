extends Enemy
class_name EnemyVisage

# PROPERTIES

var clone_offset: Vector2 = Vector2(32.0, 64.0)
var screen_width: float = GameState.screen_size.x

var did_swoop_attack: bool = false
var should_move_right: bool = true


# FUNCTIONS

func _init() -> void:
	scene = preload("res://enemy/enemy_visage.tscn")
	config = preload("res://resources/enemy_visage.tres")


func _ready() -> void:
	await get_tree().process_frame
	
	if enemy_config.type == EnemyConfig.Type.FORM_LB:
		clones_count = 5
	else:
		clones_count = 3
	
	if is_leader:
		initial_position = position
		
		match enemy_config.type:
			EnemyConfig.Type.FORM_LA:
				initial_position.x = screen_width * 1/3
			EnemyConfig.Type.FORM_LB:
				initial_position.x = screen_width * 1/2 - clone_offset.x * 1/2
				should_move_right = randi_range(0, 1) == 1
			EnemyConfig.Type.FORM_LC:
				initial_position.x = screen_width * 1/5
			EnemyConfig.Type.FORM_LD:
				initial_position.x = screen_width * 1/3
			EnemyConfig.Type.FORM_LE, EnemyConfig.Type.FORM_LG:
				initial_position.x = screen_width * 2/5
				should_move_right = false
			EnemyConfig.Type.FORM_LF, EnemyConfig.Type.FORM_LH:
				initial_position.x = screen_width * 2/5 - clone_offset.x
		
		position = initial_position
		_spawn_clones()


func _move(_delta: float) -> void:
	velocity.y = enemy_config.speed
	
	if position.y >= GameState.screen_size.y / 2 and not did_swoop_attack:
		did_swoop_attack = true
		
		if should_move_right:
			velocity.x = enemy_config.speed
			anim_sprite.play("form_l_r")
		else:
			velocity.x = -enemy_config.speed
			anim_sprite.play("form_l_l")
	
	if abs(position.x - initial_position.x) >= clone_offset.x:
		velocity.x = 0.0
		anim_sprite.play("form_l")


func _spawn_clones() -> void:
	for i in range(clones_count):
		var clone = scene.instantiate() as EnemyVisage
		clone.is_leader = false
		
		GameState.add_child_to_game_scene(clone, "Enemies")
		
		clone.enemy_config = enemy_config.duplicate()
		clone.setup()
		clone.position = initial_position
		
		if i > 0:
			clone.position.y -= clone_offset.y
		
		match enemy_config.type:
			EnemyConfig.Type.FORM_LA:
				if i == 0:
					clone.position.x += screen_width * 1/3
				elif i == 1:
					clone.position.x -= clone_offset.x
				elif i == 2:
					clone.position.x += screen_width * 1/3 - clone_offset.x
			EnemyConfig.Type.FORM_LB:
				if i == 0:
					clone.position.x = screen_width * 1/2 + clone_offset.x * 1/2
					clone.should_move_right = should_move_right
				elif i == 1:
					clone.position.x -= clone_offset.x
				elif i == 2:
					clone.position.x = screen_width * 1/2 + clone_offset.x * 3/2
					clone.should_move_right = false
				elif i == 3:
					clone.position.x -= 2 * clone_offset.x
				elif i == 4:
					clone.position.x = screen_width * 1/2 + clone_offset.x * 5/2
					clone.should_move_right = false
			EnemyConfig.Type.FORM_LC:
				if i == 0:
					clone.position.x += screen_width * 3/5
					clone.should_move_right = false
				elif i == 1:
					clone.position.x += clone_offset.x
				elif i == 2:
					clone.position.x += screen_width * 3/5 - clone_offset.x
					clone.should_move_right = false
			EnemyConfig.Type.FORM_LD:
				if i == 0:
					clone.position.x += screen_width * 1/3
					clone.should_move_right = false
				elif i == 1:
					pass
				elif i == 2:
					clone.position.x += screen_width * 1/3
					clone.should_move_right = false
			EnemyConfig.Type.FORM_LE, EnemyConfig.Type.FORM_LG:
				if i == 0:
					clone.position.x += screen_width * 1/5
				elif i == 1:
					clone.position.x -= clone_offset.x
				elif i == 2:
					clone.position.x += screen_width * 1/5 + clone_offset.x
					clone.should_move_right = false
			EnemyConfig.Type.FORM_LF, EnemyConfig.Type.FORM_LH:
				if i == 0:
					clone.position.x += screen_width * 1/5 + 2 * clone_offset.x
					clone.should_move_right = false
				elif i == 1:
					clone.position.x += clone_offset.x
					clone.should_move_right = false
				elif i == 2:
					clone.position.x += screen_width * 1/5 + clone_offset.x
		
		clone.initial_position = clone.position
		clones.append(clone)
