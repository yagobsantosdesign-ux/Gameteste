extends CanvasLayer
## HUD = a camada de interface por cima do jogo (vida, itens, etc).
## É aqui que a sua especialização em UI/UX entra no jogo.
##
## Mantemos limpo e minimalista de propósito: hierarquia clara, sem ruído.
## TODO(UI): troque a ProgressBar padrão por uma barra estilizada (Theme do
## Godot ou um sprite do image-extender) quando quiser dar a sua cara.

@onready var health_bar: ProgressBar = $Margin/VBox/HealthBar
@onready var health_label: Label = $Margin/VBox/Label


## Conectado ao sinal health_changed do Player (veja scripts/main.gd).
func set_health(current: int, maximum: int) -> void:
	health_bar.max_value = maximum
	health_bar.value = current
	health_label.text = "Vida  %d / %d" % [current, maximum]
