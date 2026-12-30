# Pipeline de assets Godot

## Pastas
```
game/assets/
  characters/humans/<asset_id>/
  characters/folklore/<asset_id>/
  props/<category>/<asset_id>/
  environment/vegetation/<asset_id>/
  environment/structures/<asset_id>/
  materials/pbr/<material_id>/
  audio/<category>/
  manifests/
docs/visual-bible/
```

## Convenção
- IDs: H-### humanos, F-### folclore, P-### props, ENV-### ambientes, M-### materiais.
- Arquivos: `<id>_<slug>_lod0.glb`, `..._lod1.glb`, `<id>_<slug>_albedo.png`, `..._roughness.png`, `..._normal.png`.
- Uma entidade principal por GLB; acessórios separados quando interativos ou reutilizáveis.
- GLB preferido para entrega runtime; blend/source opcional em pasta source não importada pelo jogo.
- Escala métrica: 1 unidade Godot = 1 metro; Y para cima; pivô no chão para personagens/props de chão, pivô funcional para portas e objetos articulados.
- Rig humanoide com nomenclatura consistente e origem documentada; animações nomeadas por ação.
- Colisões simples e separadas da malha visual; evitar colisão trimesh em objetos dinâmicos.
- Materiais StandardMaterial3D/ORM compatíveis com Godot 4.4.1; validar canal normal OpenGL.
- Mobile: LOD, limite de materiais por mesh, texturas 512–1024, instancing e sombras seletivas.

## Estado do asset
PLANNED = especificado; BLOCKOUT = geometria provisória; IMPORTED = arquivo está no projeto; INTEGRATED = usado na cena; VERIFIED = importação, visual, colisão e performance testados.
Nunca promover um asset para VERIFIED só porque o arquivo existe.

## Manifesto e licença
Cada recurso externo deve incluir URL original, autor, licença, data de obtenção e modificações. Preferir CC0 ou licença permissiva compatível; não redistribuir asset sem autorização. O workflow deve falhar se um arquivo marcado como obrigatório não existir.

## Entrega por fases
1. Curupira e cinco humanos (malhas/rigs individuais).
2. Mochila, lanterna, celular, mapa e amuleto.
3. Vegetação, troncos, raízes, terreno e materiais PBR.
4. Acampamento e pistas.
5. Cabana, ponte, torre, rio e clareira.
6. Outras sete entidades folclóricas.
7. LOD, otimização, animações, iluminação e QA em PC/mobile.

## Minimapa de desenvolvimento
O minimapa deve ser baseado em coordenadas do mundo, não em texto fixo. Deve desenhar os limites reais de exploração, árvores, trilha, acampamento, cinco pistas, corpo/clareira e posição/direção do jogador. A posição do jogador atualiza continuamente; pistas mudam de estado ao serem examinadas. Se o jogador sair dos limites visíveis, o mapa deve continuar representando sua posição sem quebrar. A escala deve ser calculada a partir dos limites configurados.
