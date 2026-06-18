# Game Test — Meu primeiro RPG 2D

Primeiro projeto de jogo do Yago, focado em aprender **UI/UX e visual de games**.
Motor: **Godot 4**. Arte: gerada por IA no **image-extender**.

O jogo já roda **agora**, com formas geométricas no lugar da arte (placeholders).
Conforme você gera a arte, vai trocando os placeholders pelos sprites — sem mexer na lógica.

---

## Como abrir e rodar

1. Instale o **Godot 4** (versão "standard"): https://godotengine.org/download
2. Abra o Godot → **Import** → selecione o arquivo `project.godot` desta pasta.
3. Aperte **F5** (ou o ▶ no canto superior direito) pra rodar.

### Controles
| Ação | Tecla |
|------|-------|
| Andar | **WASD** ou **setas** |
| Atacar | **Espaço** |
| Levar dano (teste do HUD) | **T** |

O que você vê: um personagem (quadrado azul) que anda em 8 direções, um marcador
amarelo mostrando pra onde ele olha, um "golpe" vermelho ao atacar, o chão em tiles,
um fundo em camadas (parallax) e uma barra de vida no canto.

---

## Estrutura do projeto

```
scenes/   -> as "telas"/cenas montadas (main, player, hud)
scripts/  -> a lógica em GDScript (movimento, ataque, HUD)
art/      -> coloque aqui a arte do image-extender (veja art/README.md)
```

Cada lugar que recebe arte está marcado no código com `TODO(arte)` ou `ARTE:`.

---

## Roadmap: como se cria o visual de um jogo 2D

Os conceitos por trás de cada dúvida sua (personagem, ambiente, movimento, ataque):

1. **Sprite** — uma imagem 2D do jogo (o personagem, uma pedra, um item).
2. **Sprite sheet / frames** — vários quadros numa folha única. Trocar os quadros
   rápido = animação. O personagem "andando" são ~4-8 quadros em loop.
3. **Ciclos de animação** — `idle` (parado), `walk` (andando), `attack` (atacando).
   No Godot isso vive num **AnimatedSprite2D**. O image-extender já entrega esses ciclos.
4. **Tiles e tilemap** — cenários são montados com peças quadradas repetíveis (tiles).
   No Godot: **TileMapLayer** + um **TileSet**. Hoje usamos um chão de placeholder.
5. **Parallax** — várias camadas de fundo em velocidades diferentes dão profundidade
   (céu quase parado, montanhas lentas, chão rápido). Está em `ParallaxBackground`.
6. **Movimento e ataque** — código liga *input → estado → animação*. Veja `scripts/player.gd`.
7. **UI/UX (sua trilha!)** — HUD, menus, inventário, feedback. Comece pelo `scenes/hud.tscn`.

### Próximos passos sugeridos
- Trocar os placeholders pela arte real (siga `art/README.md`).
- Adicionar um inimigo simples que toma dano com o ataque.
- Criar uma tela de início (menu) e um inventário — ótimos exercícios de UI/UX.

---

## Pipeline de arte (resumo)
Veja o passo a passo completo em [`art/README.md`](art/README.md).
