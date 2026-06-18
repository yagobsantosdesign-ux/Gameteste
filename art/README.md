# Pasta de arte — image-extender → Godot

Aqui ficam os PNGs e manifestos que você gerar no **image-extender**.
Este guia mostra onde cada export encaixa no projeto.

---

## Passo 0 — Rodar o image-extender (uma vez)

1. Clone o repositório: `git clone https://github.com/boona13/image-extender`
2. Dentro da pasta: `npm install` e depois `npm run dev`
3. Abra `http://localhost:3000` no navegador.
4. Cole sua **chave OpenRouter** (crie em https://openrouter.ai). Custa ~US$0,03 por geração.

---

## O que gerar primeiro

| Estúdio no app | O que pedir | Salve em |
|----------------|-------------|----------|
| **Sprite Studio** | 1 personagem humano com `idle`, `walk`, `attack` | `art/player/` |
| **Tile Studio** | 1 tileset de chão (grama/terra) | `art/tiles/` |
| **Parallax Studio** | 1 fundo em camadas (céu/montanha/árvores) | `art/parallax/` |

Exporte PNG + o manifesto JSON. Coloque os arquivos nas subpastas acima.

---

## Como plugar no Godot

### 1) Personagem (sprite animado)
- No `scenes/player.tscn`, **delete** o nó `Body` (Polygon2D placeholder).
- Adicione um **AnimatedSprite2D** no lugar, com o mesmo nome ou ajuste o script.
- Crie um **SpriteFrames** e importe os quadros de `idle`, `walk`, `attack`.
- Em `scripts/player.gd`, troque as linhas marcadas com `ARTE:` por:
  - `$AnimatedSprite2D.play("walk")`, `"idle"`, `"attack"`.

### 2) Chão (tileset)
- Crie um nó **TileMapLayer** na cena `scenes/main.tscn`.
- Crie um **TileSet** apontando para o PNG de `art/tiles/`.
- Pinte o chão no editor.
- Em `scripts/main.gd`, apague a chamada `_build_placeholder_ground()` (o chão de teste).

### 3) Fundo (parallax)
- Em `scenes/main.tscn`, dentro de cada `ParallaxLayer`, **troque** o `ColorRect`
  por um **Sprite2D** com o PNG da camada correspondente.
- Ajuste `motion_scale` de cada camada (menor = mais ao fundo, move mais devagar).
- Pra repetir infinito, configure `motion_mirroring` no `ParallaxLayer`.

---

## Dica
Gere tudo com o mesmo "scene brief" (estilo/paleta) no image-extender pra manter
a coerência visual. Comece pequeno: 1 personagem + 1 tileset já dá um jogo com cara.
