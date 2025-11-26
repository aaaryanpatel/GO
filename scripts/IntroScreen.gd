extends Control

# References to the AudioStreamPlayer nodes in the scene
# You must rename the nodes in the scene to match these paths if different.
@onready var intro_music_player: AudioStreamPlayer2D = $IntroMusicPlayer
@onready var button_sfx_player: AudioStreamPlayer2D = $ButtonClickPlayer

# Called when the node enters the scene tree for the first time.
func _ready():
	# 1. Start the main intro music immediately
	if intro_music_player:
		intro_music_player.play()

# --- Button Handler ---

func _on_StartButton_pressed():
	"""
	Handles the click of the Start button.
	1. Plays the click sound effect.
	2. Stops the background music.
	3. Uses the SceneManager to move to the Main Menu.
	"""
	if button_sfx_player:
		button_sfx_player.play()
	
	# Wait briefly for the click sound to start playing before switching scenes
	await get_tree().create_timer(0.1).timeout
	
	# Stop music before switching, or it will continue until the next scene loads
	if intro_music_player.playing:
		intro_music_player.stop()
		
	# Use the global SceneManager AutoLoad to switch the scene
	SceneManager.change_scene(SceneManager.SCENE_MAIN_MENU)
