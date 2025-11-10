extends Control
"""Displays arena timer and simple interaction tips."""

@onready var info_label: Label = $MarginContainer/VBoxContainer/InfoLabel
@onready var timer_label: Label = $MarginContainer/VBoxContainer/TimerLabel

var controller: Node = null

func set_controller(controller_ref: Node) -> void:
    controller = controller_ref

func _process(delta: float) -> void:
    if controller == null:
        return
    var time_limit: float = controller.time_limit
    var remaining := max(time_limit - controller.elapsed, 0.0)
    timer_label.text = "Tiempo restante: %.1f" % remaining
