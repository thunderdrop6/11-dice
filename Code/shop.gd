extends Control

@onready var candy: TextureButton = %Candy
@onready var Money: Label = %money
@onready var amount_needed: Label3D = %"Amount Needed"

@onready var board: StaticBody3D = %Board
@onready var score: Label3D = %Score
@onready var cash: Label = %Cash
@onready var d_6_price: Label = %D6Price
@onready var d_4_price: Label = %D4Price
@onready var d_8_price: Label = %D8Price
@onready var d_12_price: Label = %D12Price

@onready var d_4_amount: Label3D = %D4Amount
@onready var d_6_amount: Label3D = %D6Amount
@onready var d_8_amount: Label3D = %D8Amount
@onready var d_12_amount: Label3D = %D12Amount

@onready var click: AudioStreamPlayer = %Click

var D4Price = 3
var D6Price = 3
var D8Price = 3
var D12Price = 3

var MaxDice = 15

func _on_texture_button_pressed() -> void:
	if score.Money > 0: 
		score.Money -= 1  
		Money.text = str(score.Money)
func _on_texture_button_2_pressed() -> void: 
	score.Money += 1  
	Money.text = str(score.Money)
func _on_texture_button_3_pressed() -> void:
	if score.Money > 10: 
		candy.visible = false
		score.Money -= 10 
		Money.text = str(score.Money)

func _ready() -> void:
	d_4_amount.text = "x" + str(board.MaxD4)
	d_6_amount.text = "x" + str(board.MaxD6)
	d_8_amount.text = "x" + str(board.MaxD8)
	d_12_amount.text = "x" + str(board.MaxD12)
	UpdatePrice()

func _on_exit_pressed() -> void:
	click.play()
	visible = false
	board.NewGame()
	board.NewRound()
	amount_needed.Next()

func UpdatePrice():
	D4Price = round((pow(1.75, board.MaxD4 + 1)) * 7)
	D6Price = round((pow(1.75, board.MaxD6 + 1)) * 8)
	D8Price = round((pow(1.75, board.MaxD8 + 1)) * 9)
	D12Price = round((pow(1.75, board.MaxD12 + 1)) * 11)
	
	d_4_price.text = "$" + str(D4Price)
	d_6_price.text = "$" + str(D6Price)
	d_8_price.text = "$" + str(D8Price)
	d_12_price.text = "$" + str(D12Price)

func _on_d_4_buy_pressed() -> void:
	click.play()
	if score.Money >= D4Price and board.MaxD4 + board.MaxD6 + board.MaxD8 <= MaxDice:
		score.Money -= D4Price
		board.MaxD4 += 1
		UpdatePrice()
		d_4_amount.text = "x" + str(board.MaxD4)
		
		cash.text = "$" + str(score.Money)


func _on_d_6_buy_pressed() -> void:
	click.play()
	if score.Money >= D6Price and board.MaxD4 + board.MaxD6 + board.MaxD8 <= MaxDice:
		score.Money -= D6Price
		board.MaxD6 += 1
		UpdatePrice()
		d_6_amount.text = "x" + str(board.MaxD6)
		
		d_6_price.text = "$" + str(D6Price)
		cash.text = "$" + str(score.Money)


func _on_d_8_buy_pressed() -> void:
	click.play()
	if score.Money >= D8Price and board.MaxD4 + board.MaxD6 + board.MaxD8 <= MaxDice:
		score.Money -= D8Price
		board.MaxD8 += 1
		UpdatePrice()
		d_8_amount.text = "x" + str(board.MaxD8)
		
		d_8_price.text = "$" + str(D8Price)
		cash.text = "$" + str(score.Money)


func _on_d_12_buy_pressed() -> void:
	click.play()
	if score.Money >= D12Price and board.MaxD4 + board.MaxD6 + board.MaxD8 <= MaxDice:
		score.Money -= D12Price
		board.MaxD12 += 1
		UpdatePrice()
		d_12_amount.text = "x" + str(board.MaxD12)
		
		d_12_price.text = "$" + str(D12Price)
		cash.text = "$" + str(score.Money)
