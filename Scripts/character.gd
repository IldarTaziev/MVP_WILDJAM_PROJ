extends CharacterBody2D
class_name Character

@export var HP = 100
@export var SPEED = 70.0
@export var ACCELERATION = 1300
@export var FRICTION = 1100

@export var JUMP_VELOCITY = -320.0
@export var JUMP_CUT_MULTIPLIER = 0.35
@export var MAX_FALL_SPEED = -400
@export var FALL_MULTIPLIER = 1.5

@export var SHIFT_BOOST = 1.8

@export var treshold = 0.5

var last_direction =  0
var jump_cut_done = false
var jump_pop_node : Node
var stars_amount = 0
var is_dying:bool = false

var COYOTE_TIME = 0.1
var JUMP_BUFFER_TIME = 0.12
var COYOTE_TIMER = 0
var JUMP_BUFFER_TIMER = 0

enum State {IDLE, WALK, RUN, JUMP, FALL}
var current_state :State 

@onready var sprite = $AnimatedSprite2D
@onready var camera = $Camera2D
@onready var jump_sound_effect = $JumpSoundEffect

signal death
signal hp_changed(value)
signal stars_amount_changed(amount)
 
func _ready() -> void:
	hp_changed.emit(HP)

func _physics_process(delta: float) -> void:
	if is_dying:
		return
	_update_timers(delta)
	_apply_gravity(delta)
	_handle_jump_input()
	_handle_horizontal(delta)
	flip_sprite()
	move_and_slide()
	update_state()
	_update_animation()


func flip_sprite():
	if Input.get_axis("left", "right") != 0:
		if velocity.x > 0:
			$AnimatedSprite2D.flip_h = false
		else:
			$AnimatedSprite2D.flip_h = true


func _update_timers(delta):
	COYOTE_TIMER -= delta
	COYOTE_TIMER = max(COYOTE_TIMER, 0)
	JUMP_BUFFER_TIMER -= delta
	JUMP_BUFFER_TIMER = max(JUMP_BUFFER_TIMER, 0)
	if current_state == State.IDLE or current_state == State.RUN or current_state == State.WALK:
		COYOTE_TIMER = COYOTE_TIME


func _apply_gravity(delta):
	if not is_on_floor():
		if velocity.y > 0 :
			velocity += get_gravity() * FALL_MULTIPLIER * delta
			velocity.y = max(velocity.y , MAX_FALL_SPEED)
		else:
			velocity += get_gravity() * delta


func _handle_jump_input():
	if Input.is_action_just_pressed("up"):
		JUMP_BUFFER_TIMER = JUMP_BUFFER_TIME
		if (COYOTE_TIMER > 0.0 and JUMP_BUFFER_TIMER > 0.0):
			jump_sound_effect.play()
			velocity.y = JUMP_VELOCITY
			COYOTE_TIMER = 0
			JUMP_BUFFER_TIMER = 0
		elif jump_pop_node :
			if jump_pop_node.prepared:
				jump_sound_effect.play()
				velocity.y = JUMP_VELOCITY
				COYOTE_TIMER = 0
				JUMP_BUFFER_TIMER = 0
				jump_pop_node.work()
	if Input.is_action_just_released("up") and velocity.y < 0 and not jump_cut_done and not jump_pop_node:
		velocity.y *= JUMP_CUT_MULTIPLIER
		jump_cut_done = true


func _handle_horizontal(delta):
	var direction := Input.get_axis("left", "right")

	if direction:
		if Input.is_action_pressed("boost"):
			velocity = velocity.move_toward( Vector2(direction * SPEED * SHIFT_BOOST, velocity.y), ACCELERATION * delta * SHIFT_BOOST )
		else:
			velocity = velocity.move_toward( Vector2(direction * SPEED, velocity.y), ACCELERATION * delta )

	else:
		velocity = velocity.move_toward(Vector2(0,velocity.y), FRICTION*delta)


func update_state():
	if not is_on_floor():
		if velocity.y < 0:
			current_state = State.JUMP
		else:
			current_state = State.FALL
	else:
		jump_cut_done = false
		if Input.get_axis("left", "right"):
			if Input.is_action_pressed("boost"):
				current_state = State.RUN
			else:
				current_state = State.WALK
		else:
			current_state = State.IDLE


func _update_animation():
	match current_state:
		State.IDLE:
			sprite.play("default")
		State.WALK:
			if sprite.animation != "walk":
				sprite.play("walk")
		State.RUN:
			if sprite.animation != "run":
				sprite.play("run")
		State.JUMP:
			if sprite.animation != "jump":
				sprite.play("jump")
		State.FALL:
			if sprite.animation != "fall":
				sprite.play("fall")


func set_camera_bounds(rect:Rect2i):
	camera.set_limit(SIDE_TOP,rect.position.y)
	camera.set_limit(SIDE_RIGHT,rect.end.x)
	camera.set_limit(SIDE_BOTTOM,rect.end.y)
	camera.set_limit(SIDE_LEFT,rect.position.x)


func damage(damage_value):
	if is_dying:
		return
	dead()


func dead():
	if is_dying:
		return
	is_dying = true
	velocity = Vector2.ZERO
	await death_animation()
	death.emit()
	sprite.modulate = Color.WHITE
	sprite.scale = Vector2.ONE
	sprite.rotation = 0.0
	sprite.play("default")
	is_dying = false
	update_state()
	_update_animation()


func add_jump_pop(jump_pop : Node):
	jump_pop_node = jump_pop

func remove_jump_pop(jump_pop : Node):
	jump_pop_node = null
	
func collected():
	stars_amount += 1
	stars_amount_changed.emit(stars_amount)

func death_animation():
	var tw = create_tween().set_parallel(true)
	tw.tween_property(sprite, "modulate", Color(3,3,3,1),0.08).set_trans(Tween.TRANS_QUAD)
	tw.chain().tween_property(sprite, "modulate", Color(1,0.2,0.2,0),0.6).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
	
	tw.tween_property(sprite, "scale", Vector2(1.3,0.4),0.15).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_IN)
	tw.tween_property(sprite, "scale", Vector2(0.2,0.2),0.6).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
	
	tw.tween_property(sprite, "rotation", deg_to_rad(360),0.6).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
	await tw.finished
	
	
