extends CharacterBody2D
## Personagem do jogador.
## Cobre as 4 dúvidas do Yago na prática: MOVIMENTO (8 direções),
## ATAQUE (tecla espaço) e como o VISUAL reage ao estado.
##
## TODO(arte): hoje o corpo é um Polygon2D (placeholder geométrico).
## Quando você gerar o sprite no image-extender, troque o nó "Body" por um
## AnimatedSprite2D e use as linhas marcadas com "ARTE:" abaixo.
## Passo a passo em art/README.md.

@export var speed: float = 220.0
@export var max_health: int = 100

var health: int
var facing: Vector2 = Vector2.DOWN
var is_attacking: bool = false

## Emitido sempre que a vida muda — o HUD escuta isso e atualiza a barra.
signal health_changed(current: int, maximum: int)

@onready var body: Polygon2D = $Body
@onready var facing_marker: Polygon2D = $Facing
@onready var attack_effect: Polygon2D = $AttackEffect
@onready var attack_timer: Timer = $AttackTimer


func _ready() -> void:
	health = max_health
	attack_effect.visible = false
	health_changed.emit(health, max_health)


func _physics_process(_delta: float) -> void:
	# --- MOVIMENTO em 8 direções ---
	# get_vector lê os 4 inputs e já devolve um vetor normalizado nas diagonais.
	var input_dir := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = input_dir * speed
	move_and_slide()

	if input_dir != Vector2.ZERO:
		facing = input_dir.normalized()
		facing_marker.rotation = facing.angle()
		# ARTE: $AnimatedSprite2D.play("walk")
		body.color = Color(0.25, 0.70, 0.95)  # placeholder do estado "andando"
	else:
		# ARTE: $AnimatedSprite2D.play("idle")
		body.color = Color(0.20, 0.55, 0.80)  # placeholder do estado "parado"

	# --- ATAQUE ---
	if Input.is_action_just_pressed("attack") and not is_attacking:
		_attack()

	# Tecla T: tira 10 de vida — só pra você ver o HUD reagindo no teste.
	if Input.is_action_just_pressed("test_damage"):
		take_damage(10)


func _attack() -> void:
	is_attacking = true
	# ARTE: $AnimatedSprite2D.play("attack")
	# Posiciona o "golpe" na frente do personagem, na direção em que ele olha.
	attack_effect.position = facing * 36.0
	attack_effect.rotation = facing.angle()
	attack_effect.visible = true
	attack_timer.start()


func _on_attack_timer_timeout() -> void:
	attack_effect.visible = false
	is_attacking = false


## Chame de qualquer lugar (inimigo, armadilha) pra causar dano.
func take_damage(amount: int) -> void:
	health = clampi(health - amount, 0, max_health)
	health_changed.emit(health, max_health)
