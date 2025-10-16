extends PlayerStateGravityBase

func start():
	player.play_animation(player.animations.IDLE)

func on_physics_process(delta) -> void:
	player.velocity.x = 0
	handle_gravity(delta)
	controlled_node.move_and_slide()
	
	
func on_input(_event):
	if Input.is_action_pressed("move_left") or Input.is_action_pressed("move_right"):
		state_machine.change_to(player.state.Run)
	if Input.is_action_pressed("move_attack"):
		state_machine.change_to(player.state.Attack)
