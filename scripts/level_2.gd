extends LevelBase

# PROPERTIES

var spawn_form_i: Array[bool] = [
	false, false, false,
	false, false, false, false,
	false, false, false, false
]
var spawn_form_j: Array[bool] = [
	false, false, false, false,
	false, false, false, false,
	false, false, false, false
]
var spawn_form_k: Array[bool] = [false, false]
var spawn_form_l: Array[bool] = [
	false, false, false, false,
	false, false, false, false,
]
var spawn_form_m: Array[bool] = [false, false, false, false]
var spawn_form_n: Array[bool] = [
	false, false, false, false,
	false, false, false, false
]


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
	
	# ICICLES
	if checkpoint < 2100 and position.y >= 2100 and not spawn_form_j[4]:
		spawn_form_j[4] = true
		
		for i in randi_range(5, 8):
			_spawn_enemy_helper(
				EnemyConfig.Type.FORM_J,
				Vector2(randf_range(16.0, GameState.screen_size.x - 16.0), -8.0)
			)
			
			await get_tree().create_timer(0.5).timeout
	
	if checkpoint < 2180 and position.y >= 2180 and not spawn_form_j[5]:
		spawn_form_j[5] = true
		
		for i in randi_range(5, 10):
			_spawn_enemy_helper(
				EnemyConfig.Type.FORM_J,
				Vector2(randf_range(16.0, GameState.screen_size.x - 16.0), -8.0)
			)
			
			await get_tree().create_timer(0.5).timeout
	
	if checkpoint < 2260 and position.y >= 2260 and not spawn_form_j[6]:
		spawn_form_j[6] = true
		
		for i in randi_range(10, 15):
			_spawn_enemy_helper(
				EnemyConfig.Type.FORM_J,
				Vector2(randf_range(16.0, GameState.screen_size.x - 16.0), -8.0)
			)
			
			await get_tree().create_timer(0.25).timeout
	
	if checkpoint < 2340 and position.y >= 2340 and not spawn_form_j[7]:
		spawn_form_j[7] = true
		
		for i in randi_range(5, 10):
			_spawn_enemy_helper(
				EnemyConfig.Type.FORM_J,
				Vector2(randf_range(16.0, GameState.screen_size.x - 16.0), -8.0)
			)
			
			await get_tree().create_timer(0.25).timeout
	
	# VISAGE
	if checkpoint < 2420 and position.y >= 2420 and not spawn_form_l[4]:
		spawn_form_l[4] = true
		
		_spawn_enemy_helper(
			EnemyConfig.Type.FORM_LE,
			Vector2(0.0, -8.0)
		)
	
	if checkpoint < 2480 and position.y >= 2480 and not spawn_form_l[5]:
		spawn_form_l[5] = true
		
		_spawn_enemy_helper(
			EnemyConfig.Type.FORM_LF,
			Vector2(0.0, -8.0)
		)
	
	if checkpoint < 2540 and position.y >= 2540 and not spawn_form_l[6]:
		spawn_form_l[6] = true
		
		_spawn_enemy_helper(
			EnemyConfig.Type.FORM_LG,
			Vector2(0.0, -8.0)
		)
	
	if checkpoint < 2600 and position.y >= 2600 and not spawn_form_l[7]:
		spawn_form_l[7] = true
		
		_spawn_enemy_helper(
			EnemyConfig.Type.FORM_LH,
			Vector2(0.0, -8.0)
		)
	
	# LITTLE GREEN MAN
	if checkpoint < 2700 and position.y >= 2700 and not spawn_form_k[1]:
		spawn_form_k[1] = true
		
		_spawn_enemy_helper(
			EnemyConfig.Type.FORM_K,
			Vector2(0.0, -8.0)
		)
	
	# CHAINLINKS
	if checkpoint < 2900 and position.y >= 2900 and not spawn_form_n[4]:
		spawn_form_n[4] = true
		
		_spawn_enemy_helper(
			EnemyConfig.Type.FORM_N,
			Vector2(GameState.screen_size.x / 2, -8.0)
		)
	
	if checkpoint < 2960 and position.y >= 2960 and not spawn_form_n[5]:
		spawn_form_n[5] = true
		
		_spawn_enemy_helper(
			EnemyConfig.Type.FORM_N,
			Vector2(GameState.screen_size.x / 2, -8.0)
		)
	
	if checkpoint < 3020 and position.y >= 3020 and not spawn_form_n[6]:
		spawn_form_n[6] = true
		
		_spawn_enemy_helper(
			EnemyConfig.Type.FORM_N,
			Vector2(GameState.screen_size.x / 2, -8.0)
		)
	
	if checkpoint < 3080 and position.y >= 3080 and not spawn_form_n[7]:
		spawn_form_n[7] = true
		
		_spawn_enemy_helper(
			EnemyConfig.Type.FORM_N,
			Vector2(GameState.screen_size.x / 2, -8.0)
		)
	
	# ASTEROIDS
	if checkpoint < 3175 and position.y >= 3175 and not spawn_form_i[7]:
		spawn_form_i[7] = true
		
		for i in range(15):
			_spawn_enemy_helper(
				EnemyConfig.Type.FORM_I,
				Vector2(randf_range(0, GameState.screen_size.x), -8.0)
			)
			
			await get_tree().create_timer(0.15).timeout
	
	# BOSS-CHECKPOINT - 3180
	
	if checkpoint < 3250 and position.y >= 3250 and not spawn_form_i[8]:
		spawn_form_i[8] = true
		
		for i in range(15):
			_spawn_enemy_helper(
				EnemyConfig.Type.FORM_I,
				Vector2(randf_range(0, GameState.screen_size.x), -8.0)
			)
			
			await get_tree().create_timer(0.15).timeout
	
	if checkpoint < 3325 and position.y >= 3325 and not spawn_form_i[9]:
		spawn_form_i[9] = true
		
		for i in range(15):
			_spawn_enemy_helper(
				EnemyConfig.Type.FORM_I,
				Vector2(randf_range(0, GameState.screen_size.x), -8.0)
			)
			
			await get_tree().create_timer(0.15).timeout
	
	if checkpoint < 3400 and position.y >= 3400 and not spawn_form_i[10]:
		spawn_form_i[10] = true
		
		for i in range(15):
			_spawn_enemy_helper(
				EnemyConfig.Type.FORM_I,
				Vector2(randf_range(0, GameState.screen_size.x), -8.0)
			)
			
			await get_tree().create_timer(0.15).timeout
	
	# ICICLES
	if checkpoint < 3500 and position.y >= 3500 and not spawn_form_j[8]:
		spawn_form_j[8] = true
		
		for i in randi_range(5, 8):
			_spawn_enemy_helper(
				EnemyConfig.Type.FORM_J,
				Vector2(randf_range(16.0, GameState.screen_size.x - 16.0), -8.0)
			)
			
			await get_tree().create_timer(0.5).timeout
	
	if checkpoint < 3580 and position.y >= 3580 and not spawn_form_j[9]:
		spawn_form_j[9] = true
		
		for i in randi_range(5, 10):
			_spawn_enemy_helper(
				EnemyConfig.Type.FORM_J,
				Vector2(randf_range(16.0, GameState.screen_size.x - 16.0), -8.0)
			)
			
			await get_tree().create_timer(0.5).timeout
	
	if checkpoint < 3660 and position.y >= 3660 and not spawn_form_j[10]:
		spawn_form_j[10] = true
		
		for i in randi_range(10, 15):
			_spawn_enemy_helper(
				EnemyConfig.Type.FORM_J,
				Vector2(randf_range(16.0, GameState.screen_size.x - 16.0), -8.0)
			)
			
			await get_tree().create_timer(0.25).timeout
	
	if checkpoint < 3740 and position.y >= 3740 and not spawn_form_j[11]:
		spawn_form_j[11] = true
		
		for i in randi_range(5, 10):
			_spawn_enemy_helper(
				EnemyConfig.Type.FORM_J,
				Vector2(randf_range(16.0, GameState.screen_size.x - 16.0), -8.0)
			)
			
			await get_tree().create_timer(0.25).timeout
	
	# BOSS FIGHT
	if position.y >= boss_fight and not did_trigger_boss:
		did_trigger_boss = true
		_spawn_boss_helper(BossConfig.Type.NEBIROS)
		boss_triggered.emit()
