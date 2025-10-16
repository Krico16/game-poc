class_name Player
extends CharacterBody2D

@onready var body: Node2D = $"."
@onready var animation_player: AnimatedSprite2D = $PlayerBody/PlayerSprite
@onready var damage_area: Area2D = $PlayerHitbox/PlayerDamageArea

var state: PlayerStateNames = PlayerStateNames.new()
var animations: PlayerAnimations = PlayerAnimations.new()


func set_facing_direction(x: float) -> void:
	if abs(x) > 0:
		if x < 0:
			animation_player.flip_h = true
			damage_area.scale.x = -1
		else:
			animation_player.flip_h = false
			damage_area.scale.x = 1

func is_facing_rigth() -> bool:
	return not animation_player.flip_h

func _process(_delta: float) -> void:
	set_facing_direction(velocity.x)

func play_animation(animation_name:String):
	animation_player.play(animation_name)
	await animation_player.animation_finished
