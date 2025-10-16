extends PlayerStateGravityBase

var is_attacking: bool = false

func start():
	is_attacking = true
	_perform_attack()

func on_physics_process(delta) -> void:
	player.velocity.x = 0
	handle_gravity(delta)
	controlled_node.move_and_slide()

func _perform_attack() -> void:
	player.play_animation(player.animations.ATTACKING)
	await player.animation_player.animation_finished
	
	is_attacking = false
	_check_next_state()

func _check_next_state() -> void:
	if Input.is_action_pressed("move_left") or Input.is_action_pressed("move_right"):
		state_machine.change_to(player.state.Run)
	else:
		state_machine.change_to(player.state.Idle)

func on_input(_event):
	if is_attacking:
		return
	if not Input.is_action_pressed("move_left") and not Input.is_action_pressed("move_right"): 
		state_machine.change_to(player.state.Idle)
	else:
		state_machine.change_to(player.state.Run)
