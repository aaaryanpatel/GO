extends Control

# --- Node References ---
# These paths are automatically linked in the Godot editor after attaching the script
@onready var background_music = $MainMenuMusicPlayer
@onready var button_click_sound = $ButtonClickSound
# The buttons should be linked via their signals, but referencing them explicitly
# can be useful for dynamic styling or disabling, so we'll keep them here.
@onready var tutorial_button = $VBoxContainer/TutorialButton
@onready var gameplay_button = $VBoxContainer/GameplayButton
@onready var credits_button = $VBoxContainer/CreditsButton
@onready var exit_button = $VBoxContainer/ExitButton

# --- Initialization ---

func _ready():
	# Start the background music when the main menu scene loads
	background_music.play()

# --- Button Signal Handlers ---
# These functions are called when the corresponding buttons emit the 'pressed()' signal.

func _on_tutorial_button_pressed():
	button_click_sound.play()
	# Defer the scene change to ensure the sound effect has time to play
	call_deferred("transition_to_tutorial")

func _on_gameplay_button_pressed():
	button_click_sound.play()
	call_deferred("transition_to_gameplay")

func _on_credits_button_pressed():
	button_click_sound.play()
	call_deferred("transition_to_credits")

func _on_exit_button_pressed():
	button_click_sound.play()
	# Wait briefly before quitting the game so the player hears the sound
	await get_tree().create_timer(0.3).timeout
	SceneManager.quit_game()

# --- Deferred Scene Transitions ---

# Calls the global SceneManager AutoLoad to navigate.
func transition_to_tutorial():
	SceneManager.change_scene(SceneManager.SCENE_TUTORIAL)

func transition_to_gameplay():
	SceneManager.change_scene(SceneManager.SCENE_GAMEPLAY)

func transition_to_credits():
	SceneManager.change_scene(SceneManager.SCENE_CREDITS)
