extends Node2D

# Get references to all your child nodes
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var hitbox_l: Area2D = $HitboxL
@onready var hitbox_r: Area2D = $HitboxR
@onready var hurtbox: Area2D = $Hurtbox
@onready var hitbox_timer: Timer = $HitboxTimer

# State machine for cleaner control
enum State { IDLE, PUNCH_L, PUNCH_R }
var state: State = State.IDLE

func _ready() -> void:
	sprite.play("idle")
	# Make sure hitboxes are off initially
	hitbox_l.monitoring = false
	hitbox_r.monitoring = false
	# Connect timer signal (in case not connected in editor)
	hitbox_timer.timeout.connect(_on_HitboxTimer_timeout)


func _process(_delta: float) -> void:
	# Prevent overlapping animations
	if state != State.IDLE:
		return

	# Input for left punch
	if Input.is_action_just_pressed("punch_left"):
		_punch_left()

	# Input for right punch
	elif Input.is_action_just_pressed("punch_right"):
		_punch_right()


# --- Punch Left ---
func _punch_left() -> void:
	state = State.PUNCH_L
	sprite.play("punch_L")

	# Activate left hitbox
	hitbox_l.monitoring = true
	hitbox_r.monitoring = false
	hitbox_timer.start()

	# Wait for animation to finish
	await sprite.animation_finished
	state = State.IDLE
	sprite.play("idle")


# --- Punch Right ---
func _punch_right() -> void:
	state = State.PUNCH_R
	sprite.play("punch_R")

	# Activate right hitbox
	hitbox_r.monitoring = true
	hitbox_l.monitoring = false
	hitbox_timer.start()

	# Wait for animation to finish
	state = State.IDLE
	sprite.play("idle")


# --- Timer turns off hitboxes ---
func _on_HitboxTimer_timeout() -> void:
	hitbox_l.monitoring = false
	hitbox_r.monitoring = false
