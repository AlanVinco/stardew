extends Node2D
@onready var btn_book: Button = $AreaBooks/btn_book
@onready var books_layer: CanvasLayer = $BooksLayer
@onready var book_1: Button = $BooksLayer/SubViewportContainer/SubViewport/MarginContainer/HBoxContainer/book1
@onready var book_2: Button = $BooksLayer/SubViewportContainer/SubViewport/MarginContainer/HBoxContainer/book2
@onready var book_3: Button = $BooksLayer/SubViewportContainer/SubViewport/MarginContainer/HBoxContainer/book3
@onready var book_4: Button = $BooksLayer/SubViewportContainer/SubViewport/MarginContainer/HBoxContainer/book4
@onready var book_5: Button = $BooksLayer/SubViewportContainer/SubViewport/MarginContainer/HBoxContainer/book5

var quantity1 = 1000
var quantity2 = 10000
var quantity3 = 100000
var quantity4 = 1000000
var quantity5 = 10000000

var book1 = "book1"
var book2 = "book2"
var book3 = "book3"
var book4 = "book4"


func _ready() -> void:
	check_phase()

func check_phase():
	
	if GlobalStats.crafting_phase == "piedra" and GlobalStats.money >= quantity1 and book1 not in GlobalStats.unlocked_book:
		book_1.disabled = false
	

func _on_area_books_body_entered(body: Node2D) -> void:
	if body is Player:
		btn_book.visible = true

func _on_area_books_body_exited(body: Node2D) -> void:
	if body is Player:
		btn_book.visible = false


func _on_btn_book_pressed() -> void:
	books_layer.visible = true
	
	if Global.player_node:
		Global.player_node.inventory_hotbar.visible = false

func _on_btn_close_pressed() -> void:
	books_layer.visible = false
	Global.player_node.inventory_hotbar.visible = true


##DESBLOQUEA HAB SEX
func _on_book_1_pressed() -> void:
	buy_book(quantity1, book1, book_1)

func buy_book(quantity, book, node):
	GlobalStats.money -= quantity
	GlobalStats.book = book
	node.disabled = true
	print(GlobalStats.unlocked_book)
