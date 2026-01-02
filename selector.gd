extends VideoStreamPlayer

@onready var audio_player: AudioStreamPlayer = %AudioStreamPlayer
@onready var coin: AnimatedSprite2D = %AnimatedSprite2D
@onready var vignette: TextureRect = %Vignette
@onready var parent: Control = $".."
@export var videos: Array[VideoStream]

var video: bool = false:
	set(new_value):
		video = new_value
		if video: stream = videos[1]
		else: stream = videos[0]
		play()

var throwing: bool = false

func _physics_process(delta: float) -> void:
	if !parent.visible or throwing == true: return
	
	if Input.is_action_just_pressed("move_up") or Input.is_action_just_pressed("move_down"):
		video = !video
	
	elif Input.is_action_just_pressed("enter"):
		coin.show()
		throwing = true
		if randi() % 2 == 0:
			coin.play("heads")
		else:
			coin.play("tails")
		audio_player.play()
		coin.animation_finished.connect(func(): throwing = false)
