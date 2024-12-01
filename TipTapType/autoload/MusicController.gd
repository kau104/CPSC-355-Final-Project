extends Node

var menuMusic = load("res://Sound/732088__gregorquendel__tchaikovsky-the-seasons-12-december-christmas.mp3")
var candyMusic = load("res://Sound/game-music-loop-7-145285.mp3")
var tutorialMusdic = load("res://Sound/upbeat-fashion-lounge-186806.mp3")
var secretLevelMusic = load("res://Sound/happy-birthday-155461.mp3")
var beachMusic = load("res://Sound/holiday-paradise-fun-tropical-beach-music-246607.mp3")
var forestMusic = load("res://Sound/children-joy-sweet-fun-259047.mp3")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Music.stream = menuMusic

func play_musicFirstTime():
	if !$Music.playing:
		$Music.stream = menuMusic
		$Music.play()
		
func play_music():
		$Music.stream = menuMusic
		$Music.play()
		
func pauseMusic():
	$Music.stop()
	$Music.play()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func play_tutorialMusic():
	$Music.stream = tutorialMusdic
	$Music.play()	
	
func play_candyMusic():
	$Music.stream = candyMusic
	$Music.play()

func play_secretLevelMusic():
	$Music.stream = secretLevelMusic
	$Music.play()

func play_beachMusic():
	$Music.stream = beachMusic
	$Music.play()

func play_forestMusic():
	$Music.stream = forestMusic
	$Music.play()
