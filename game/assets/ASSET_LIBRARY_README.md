# Biblioteca de assets — O Último Acampamento

## Fontes e licenças

O pipeline de reconstrução visual baixa, durante a validação e exportação, os seguintes recursos:

- **Poly Haven (CC0):** Forest Ground 01, Mud Forest, Bark Brown 01 e Leafy Grass — mapas Diffuse, Roughness e Normal OpenGL em JPG 1K.
- **Poly Haven (CC0):** Tree Small 02 — modelo de árvore broadleaf. O pipeline gera uma cópia GLB otimizada para tempo real por decimação no Blender.
- **Poly Haven (CC0):** Tree Stump 01 — modelo de toco com dependências locais.
- Licenças e manifesto são registrados em `game/assets/polyhaven/ASSET_CREDITS.txt`.

Poly Haven solicita que projetos que usam a API pública indiquem a origem dos assets. O HUD exibe o crédito de assets Poly Haven; os arquivos de licença/créditos acompanham o projeto.

## Pipeline

1. `python3 game/tools/download_polyhaven_assets.py` baixa os mapas PBR e modelos glTF/GLB com dependências.
2. `game/tools/optimize_tree_asset.py` importa a árvore no Blender, reduz a geometria e exporta GLB.
3. Godot importa os arquivos antes do teste de abertura e da exportação Web.
4. O workflow falha se faltar qualquer textura ou o modelo otimizado, em vez de aprovar silenciosamente um cenário geométrico.

## Regras de produção

- Não usar pranchas de referência como texturas de jogo.
- Não afirmar que um recurso foi integrado antes de ele existir no projeto e passar pelo import do Godot.
- Manter modelos GLB individuais, mapas PBR, créditos/licenças e LODs quando disponíveis.
- O catálogo deve distinguir assets planejados, baixados, importados, integrados e verificados.
- Modelos de personagens devem ser rigged e ter pose/roupas adequadas ao protagonista; não substituir o protagonista por um modelo estático incompatível só para marcar a tarefa como concluída.

## Limitações desta etapa

O personagem principal e o cadáver ainda precisam de modelos humanos próprios, rigging, roupas de acampamento e animações adequadas. A biblioteca gratuita selecionada nesta etapa resolve a base ambiental (texturas, árvore e toco), mas não substitui esse trabalho de personagem.
