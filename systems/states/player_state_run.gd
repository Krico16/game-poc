extends PlayerStateGravityBase

func on_physics_process(delta) -> void:
	controlled_node.play_animation(controlled_node.animations.RUN)
	controlled_node.velocity.x = Input.get_axis("move_left","move_right") * 300
	
	handle_gravity(delta)
	controlled_node.move_and_slide()

func on_input(_event):
	# seria mejor usar el parametro _event para obtener la información del evento
	if not Input.is_action_pressed("move_left") and not Input.is_action_pressed("move_right"): 
		state_machine.change_to(player.state.Idle)
	if Input.is_action_pressed("move_attack"):
		state_machine.change_to(player.state.Attack)
