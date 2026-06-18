extends Node2D
## Cena principal: junta MUNDO (chão + fundo) + PERSONAGEM + HUD.

## Tamanho de cada tile do chão (em pixels) e dimensões do mapa.
const TILE := 64
const COLS := 24
const ROWS := 16


func _ready() -> void:
	_build_placeholder_ground()
	# Liga o personagem ao HUD: quando a vida muda, a barra atualiza sozinha.
	# Esse padrão (sinal -> função) é o jeito "Godot" de conectar lógica e UI.
	$Player.health_changed.connect($HUD.set_health)


## Desenha um chão xadrez de placeholder.
## TODO(arte): substitua tudo isto por um nó TileMapLayer usando o TILESET
## que você gerar no image-extender. Passo a passo em art/README.md.
func _build_placeholder_ground() -> void:
	var ground := $Ground
	for y in ROWS:
		for x in COLS:
			var tile := Polygon2D.new()
			tile.color = Color(0.18, 0.32, 0.20) if (x + y) % 2 == 0 else Color(0.21, 0.37, 0.23)
			tile.polygon = PackedVector2Array([
				Vector2(0, 0), Vector2(TILE, 0),
				Vector2(TILE, TILE), Vector2(0, TILE),
			])
			tile.position = Vector2(x * TILE, y * TILE)
			ground.add_child(tile)
