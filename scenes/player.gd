extends Node2D

# --- Node References ---
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var hitbox_l: Area2D = $HitboxL
@onready var hitbox_r: Area2D = $HitboxR
@onready var hurtbox: Area2D = $Hurtbox
@onready var hitbox_timer: Timer = $HitboxTimer

# --- Player States ---
enum State { IDLE, PUNCH_L, PUNCH_R, DODGE_R }
var state: State = State.IDLE

# --- Constants ---
const DODGE_TIME := 0.3
const DODGE_OFFSET_X := 26  # How far player leans when dodging

# --- Called when the node enters the scene tree ---
func _ready() -> void:
	sprite.play("idle")
	hitbox_l.monitoring = false
	hitbox_r.monitoring = false
	hitbox_timer.timeout.connect(_on_HitboxTimer_timeout)


# --- Handle Inputs ---
func _process(_delta: float) -> void:
	if state != State.IDLE:
		return

	if Input.is_action_just_pressed("punch_left"):
		_punch_left()
	elif Input.is_action_just_pressed("punch_right"):
		_punch_right()
	elif Input.is_action_just_pressed("dodge_right"):
		_dodge_right()


# --- Punch Left ---
func _punch_left() -> void:
	state = State.PUNCH_L
	sprite.play("punch_L")

	hitbox_l.monitoring = true
	hitbox_r.monitoring = false
	hitbox_timer.start()

	await sprite.animation_finished
	state = State.IDLE
	sprite.play("idle")


# --- Punch Right ---
func _punch_right() -> void:
	state = State.PUNCH_R
	sprite.play("punch_R")

	hitbox_r.monitoring = true
	hitbox_l.monitoring = false
	hitbox_timer.start()

	await sprite.animation_finished
	state = State.IDLE
	sprite.play("idle")


# --- Dodge Right ---
func _dodge_right() -> void:
	state = State.DODGE_R
	sprite.play("dodge_R")

	var start_x := position.x
	position.x = start_x + DODGE_OFFSET_X
	await get_tree().create_timer(DODGE_TIME).timeout
	position.x = start_x

	state = State.IDLE
	sprite.play("idle")


# --- Turn Off Hitboxes When Timer Ends ---
func _on_HitboxTimer_timeout() -> void:
	hitbox_l.monitoring = false
	hitbox_r.monitoring = false
