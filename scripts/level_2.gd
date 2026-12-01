extends LevelBase

# PROPERTIES

var spawn_form_i: Array[bool] = [
	false, false, false,
	false, false, false, false
]
var spawn_form_j: Array[bool] = [false, false, false, false]
var spawn_form_k: Array[bool] = [false, false]
var spawn_form_l: Array[bool] = [
	false, false, false, false,
	false, false, false, false
]
var spawn_form_m: Array[bool] = [false, false, false, false]
var spawn_form_n: Array[bool] = [false, false, false, false]


# FUNCTIONS

func _spawn_enemies() -> void:
	# ASTEROIDS
	if checkpoint < 100 and position.y >= 100 and not spawn_form_i[0]:
		spawn_form_i[0] = true
		
		for i in range(15):
			_spawn_enemy_helper(
				EnemyConfig.Type.FORM_I,
				Vector2(randf_range(0, GameState.screen_size.x), -8.0)
			)
			
			await get_tree().create_timer(0.15).timeout
	
	if checkpoint < 175 and position.y >= 175 and not spawn_form_i[1]:
		spawn_form_i[1] = true
		
		for i in range(15):
			_spawn_enemy_helper(
				EnemyConfig.Type.FORM_I,
				Vector2(randf_range(0, GameState.screen_size.x), -8.0)
			)
			
			await get_tree().create_timer(0.15).timeout
	
	if checkpoint < 250 and position.y >= 250 and not spawn_form_i[2]:
		spawn_form_i[2] = true
		
		for i in range(15):
			_spawn_enemy_helper(
				EnemyConfig.Type.FORM_I,
				Vector2(randf_range(0, GameState.screen_size.x), -8.0)
			)
			
			await get_tree().create_timer(0.15).timeout
	
	# ICICLES
	if checkpoint < 350 and position.y >= 350 and not spawn_form_j[0]:
		spawn_form_j[0] = true
		
		for i in randi_range(5, 8):
			_spawn_enemy_helper(
				EnemyConfig.Type.FORM_J,
				Vector2(randf_range(16.0, GameState.screen_size.x - 16.0), -8.0)
			)
			
			await get_tree().create_timer(0.5).timeout
	
	if checkpoint < 450 and position.y >= 450 and not spawn_form_j[1]:
		spawn_form_j[1] = true
		
		for i in randi_range(5, 10):
			_spawn_enemy_helper(
				EnemyConfig.Type.FORM_J,
				Vector2(randf_range(16.0, GameState.screen_size.x - 16.0), -8.0)
			)
			
			await get_tree().create_timer(0.5).timeout
	
	if checkpoint < 550 and position.y >= 550 and not spawn_form_j[2]:
		spawn_form_j[2] = true
		
		for i in randi_range(10, 15):
			_spawn_enemy_helper(
				EnemyConfig.Type.FORM_J,
				Vector2(randf_range(16.0, GameState.screen_size.x - 16.0), -8.0)
			)
			
			await get_tree().create_timer(0.25).timeout
	
	if checkpoint < 650 and position.y >= 650 and not spawn_form_j[3]:
		spawn_form_j[3] = true
		
		for i in randi_range(5, 10):
			_spawn_enemy_helper(
				EnemyConfig.Type.FORM_J,
				Vector2(randf_range(16.0, GameState.screen_size.x - 16.0), -8.0)
			)
			
			await get_tree().create_timer(0.25).timeout
	
	# LITTLE GREEN MAN
	if checkpoint < 700 and position.y >= 700 and not spawn_form_k[0]:
		spawn_form_k[0] = true
		
		_spawn_enemy_helper(
			EnemyConfig.Type.FORM_K,
			Vector2(0.0, -8.0)
		)
	
	# VISAGE
	if checkpoint < 850 and position.y >= 850 and not spawn_form_l[0]:
		spawn_form_l[0] = true
		
		_spawn_enemy_helper(
			EnemyConfig.Type.FORM_LA,
			Vector2(0.0, -8.0)
		)
	
	if checkpoint < 910 and position.y >= 910 and not spawn_form_l[1]:
		spawn_form_l[1] = true
		
		_spawn_enemy_helper(
			EnemyConfig.Type.FORM_LB,
			Vector2(0.0, -8.0)
		)
	
	if checkpoint < 970 and position.y >= 970 and not spawn_form_l[2]:
		spawn_form_l[2] = true
		
		_spawn_enemy_helper(
			EnemyConfig.Type.FORM_LC,
			Vector2(0.0, -8.0)
		)
	
	if checkpoint < 1040 and position.y >= 1040 and not spawn_form_l[3]:
		spawn_form_l[3] = true
		
		_spawn_enemy_helper(
			EnemyConfig.Type.FORM_LD,
			Vector2(0.0, -8.0)
		)
	
	# SPIDERS
	if checkpoint < 1100 and position.y >= 1100 and not spawn_form_m[0]:
		spawn_form_m[0] = true
		
		_spawn_enemy_helper(
			EnemyConfig.Type.FORM_M,
			Vector2(GameState.screen_size.x / 2, -64.0)
		)
	
	if checkpoint < 1200 and position.y >= 1200 and not spawn_form_m[1]:
		spawn_form_m[1] = true
		
		_spawn_enemy_helper(
			EnemyConfig.Type.FORM_M,
			Vector2(GameState.screen_size.x / 2, -64.0)
		)
	
	# CHAINLINKS
	if checkpoint < 1350 and position.y >= 1350 and not spawn_form_n[0]:
		spawn_form_n[0] = true
		
		_spawn_enemy_helper(
			EnemyConfig.Type.FORM_N,
			Vector2(GameState.screen_size.x / 2, -8.0)
		)
	
	if checkpoint < 1410 and position.y >= 1410 and not spawn_form_n[1]:
		spawn_form_n[1] = true
		
		_spawn_enemy_helper(
			EnemyConfig.Type.FORM_N,
			Vector2(GameState.screen_size.x / 2, -8.0)
		)
	
	if checkpoint < 1470 and position.y >= 1470 and not spawn_form_n[2]:
		spawn_form_n[2] = true
		
		_spawn_enemy_helper(
			EnemyConfig.Type.FORM_N,
			Vector2(GameState.screen_size.x / 2, -8.0)
		)
	
	if checkpoint < 1530 and position.y >= 1530 and not spawn_form_n[3]:
		spawn_form_n[3] = true
		
		_spawn_enemy_helper(
			EnemyConfig.Type.FORM_N,
			Vector2(GameState.screen_size.x / 2, -8.0)
		)
	
	# MID-CHECKPOINT - 1550
	
	# ASTEROIDS
	if checkpoint < 1625 and position.y >= 1625 and not spawn_form_i[3]:
		spawn_form_i[3] = true
		
		for i in range(15):
			_spawn_enemy_helper(
				EnemyConfig.Type.FORM_I,
				Vector2(randf_range(0, GameState.screen_size.x), -8.0)
			)
			
			await get_tree().create_timer(0.15).timeout
	
	if checkpoint < 1700 and position.y >= 1700 and not spawn_form_i[4]:
		spawn_form_i[4] = true
		
		for i in range(15):
			_spawn_enemy_helper(
				EnemyConfig.Type.FORM_I,
				Vector2(randf_range(0, GameState.screen_size.x), -8.0)
			)
			
			await get_tree().create_timer(0.15).timeout
	
	if checkpoint < 1775 and position.y >= 1775 and not spawn_form_i[5]:
		spawn_form_i[5] = true
		
		for i in range(15):
			_spawn_enemy_helper(
				EnemyConfig.Type.FORM_I,
				Vector2(randf_range(0, GameState.screen_size.x), -8.0)
			)
			
			await get_tree().create_timer(0.15).timeout
	
	if checkpoint < 1850 and position.y >= 1850 and not spawn_form_i[6]:
		spawn_form_i[6] = true
		
		for i in range(15):
			_spawn_enemy_helper(
				EnemyConfig.Type.FORM_I,
				Vector2(randf_range(0, GameState.screen_size.x), -8.0)
			)
			
			await get_tree().create_timer(0.15).timeout
	
	# SPIDERS
	if checkpoint < 1900 and position.y >= 1900 and not spawn_form_m[2]:
		spawn_form_m[2] = true
		
		_spawn_enemy_helper(
			EnemyConfig.Type.FORM_M,
			Vector2(GameState.screen_size.x / 2, -64.0)
		)
	
	if checkpoint < 2000 and position.y >= 2000 and not spawn_form_m[3]:
		spawn_form_m[3] = true
		
		_spawn_enemy_helper(
			EnemyConfig.Type.FORM_M,
			Vector2(GameState.screen_size.x / 2, -64.0)
		)
