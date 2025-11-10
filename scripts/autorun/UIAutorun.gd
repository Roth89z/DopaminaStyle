extends Control
"""Lightweight UI showing autorun player stats."""

@onready var hp_label: Label = $MarginContainer/VBoxContainer/HPLabel
@onready var atk_label: Label = $MarginContainer/VBoxContainer/AtkLabel
@onready var gold_label: Label = $MarginContainer/VBoxContainer/GoldLabel

var player: Node = null

func set_player(player_ref: Node) -> void:
    player = player_ref

func _process(delta: float) -> void:
    if not player:
        return
    hp_label.text = "HP: %d / %d" % [player.hp, player.max_hp]
    atk_label.text = "ATK: %d DEF: %d" % [player.atk, player.def]
    gold_label.text = "Gold: %d" % player.gold
