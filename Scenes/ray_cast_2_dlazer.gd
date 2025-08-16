extends RayCast2D

@onready var player: Player = $"../.."
var is_casting = false : set = set_is_casting
var mouse_direction: Vector2
@onready var lazer_line = $Line2D
@onready var r_lazer_sound: AudioStreamPlayer = $"../R_laizer_sound"
@onready var hit_area: Area2D = $"../Hit_area"

@onready var particles := [
	$BeamParticules,
	$BeamParticules2,
	$BeamParticules3,
	$BeamParticules4,
	$BeamParticules5,
	$CastingParticles2D,
	$CollisionParticles2D2
]

func _ready():
	set_physics_process(false)
	lazer_line.points[1] = Vector2.ZERO

func _input(event):
	if event.is_action_pressed("hab_R"):
		if player.can_R_hab and Stats.mana >=20:
			if player.can_spell_r  and !player.on_R_cdr and !player.spin:
				Stats.expend_mana(20)
				player.on_R_cdr = true
				player.cdr_r.start()
				player.spell_R = true
				player.can_move = false
				player.is_moving =false
				player.animated_sprite.play("start_spell_r")
				mouse_direction = (get_global_mouse_position() - global_position).normalized()
				self.is_casting = true
				r_lazer_sound.play()
				player.set_shake(true)
				await get_tree().create_timer(8.0).timeout
				player.set_shake(false)
		

func _physics_process(delta):
	if not is_casting:
		return

	rotation = mouse_direction.angle()
	var cast_point = target_position
	if is_colliding():
		cast_point = to_local(get_collision_point())
	lazer_line.points[1] = cast_point
	# Suponiendo que tienes: var hit_area: Area2D
	hit_area.rotation = rotation
	hit_area.position = Vector2.ZERO
	(hit_area.get_node("CollisionShape2D") as CollisionShape2D).shape.size.x = lazer_line.points[1].length()


func set_is_casting(cast):
	is_casting = cast
	if is_casting:
		appear()
	else:
		#disappear()
		player.can_move = true
		player.is_moving =true
		$"../Hit_area/CollisionShape2D".disabled = true
	set_physics_process(is_casting)

func appear():
	$PointLight2D.energy = 0.5
	for p in particles:
		p.emitting = true

	var tween = create_tween()
	tween.tween_property(lazer_line, "width", 10, 1.5)

	tween.tween_callback(func ():
		var burst_tween = create_tween()
		burst_tween.tween_property(lazer_line, "width", 50, 0.2)
		burst_tween.parallel().tween_property($PointLight2D, "energy", 16, 0.2)

		# ✅ Aquí activamos el área justo cuando el láser llega a su punto máximo
		burst_tween.tween_callback(func ():
			$"../Hit_area/CollisionShape2D".disabled = false
			player.animated_sprite.play("spell_R_lanzar")

			var fade_tween = create_tween()
			fade_tween.tween_property(lazer_line, "width", 0, 0.2)
			fade_tween.parallel().tween_property($PointLight2D, "energy", 0, 0.2)

			fade_tween.tween_callback(func ():
				# ✅ Al finalizar, desactivamos el área
				$"../Hit_area/CollisionShape2D".disabled = true
				player.animated_sprite.play("Spell_r_finish")
				for p in particles:
					p.emitting = false
				is_casting = false
			)
		)
	)



func _on_hit_area_body_entered(body: Node2D) -> void:
	if body.has_method("take_damage"):
		body.take_damage(800) 


func _on_cdr_r_timeout() -> void:
	$"../../hab_ready_sound".play()
	player.on_R_cdr = false
	player.recuperacion_r.visible = false
