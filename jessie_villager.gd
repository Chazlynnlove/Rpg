extends Control

var stor: Array[String] = ["Get out of my park, brat!",
"My dad bought this park so its mine!", 
"Go find another villager to bother", 
"I have no respect for them or you.", 
"Villager Jessie is in the park.", 
"I am the most beautiful girl in the world!", 
"Everyone knows pandas are the cutest!", 
"Now go on and play with your little amature friends. I have a life to live."
]

var page: int = 0

@onready var button: Button = %Button
@onready var story_label: Label = %Story

func _ready() -> void:
	if not button.pressed.is_connected(_on_button_pressed):
		button.pressed.connect(_on_button_pressed)
	update_page()

func _on_button_pressed() -> void:
	page += 1
	if page < stor.size():
		update_page()
	else:
		Win.win += 1
		get_tree().change_scene_to_file("res://main.tscn")


func update_page() -> void:
	story_label.text = stor[page]
