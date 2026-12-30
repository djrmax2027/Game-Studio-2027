# Reconstrução visual e otimização — O Último Acampamento

## Objetivo
Substituir o blockout geométrico por uma apresentação de terror cinematográfico realista, mantendo a jogabilidade funcional e garantindo desempenho mensurável em PC e Web. A imagem mais recente anexada à Issue #2 é a referência visual principal. A imagem antiga serve apenas como registro dos defeitos.

## Regras de segurança do projeto
- Trabalhar nesta branch; não sobrescrever a branch de referência nem a versão estável.
- Não remover nem reescrever controles, câmera, interação, objetivos ou progressão sem teste de regressão.
- Não declarar fotorealismo enquanto modelos humanos, vegetação e materiais reais não estiverem presentes e licenciados.
- Não baixar modelos de URLs de terceiros sem validar licença, origem, formato e integridade.
- Não confundir exportação Web bem-sucedida com FPS bom no navegador.

## Diagnóstico confirmado no código atual
- `opening_world.gd` ainda se descreve como blockout e monta cenário com primitivas.
- Há 270 árvores, até 320 tufos com 4 meshes cada, 105 pedras e cerca de 190 grupos de detritos; a cena cria muitos nós/meshes individualmente.
- Cada árvore pode instanciar seu próprio modelo e colisão. A vegetação cria materiais repetidos em cada folha.
- O chão principal depende do carregamento da textura PBR; o fallback é procedural e não substitui um conjunto completo de mapas PBR.
- O cadáver é composto por cápsulas, esferas e caixas; não há modelo humano realista no caminho atual.
- O navegador usa Compatibility / WebGL; o desktop usa Forward+. O Web tem menos efeitos, mas continua carregando uma cena pesada.
- A validação anterior falhou antes de importar o projeto: o container Godot usado no workflow não tinha `python3` (`python3: not found`). Isso é defeito do workflow, não erro confirmado do jogo.

## Etapas de implementação

### 1. Estabilidade e linha de base
- Preservar o commit atual como ponto de retorno.
- Registrar FPS, frametime, memória e tempo de carregamento em Web e PC, com a mesma resolução/câmera/cena.
- Testar movimento WASD, sprint, mouse-look, lanterna, interação, saída da barraca e descoberta de pistas.

### 2. Otimização de geometria e cena
- Consolidar árvores repetidas e vegetação em MultiMeshInstance3D quando apropriado; manter colisões apenas nos troncos próximos/necessários.
- Compartilhar meshes e materiais; eliminar criação de materiais duplicados por folha/objeto.
- Reduzir sombras dinâmicas a elementos relevantes; definir distância de sombra e LOD por perfil.
- Aplicar culling por distância e densidade gradual sem deixar a floresta vazia.
- Reduzir detritos e pedras pequenos; usar detalhes de textura/normal map em vez de milhares de objetos.
- Evitar `queue_redraw()` contínuo no minimapa quando o jogador estiver parado; atualizar em intervalo ou quando posição/rotação mudar.

### 3. Reconstrução de materiais e cenário
- Aplicar material PBR contínuo no terreno inteiro: albedo, roughness e normal, com UV/tiling consistente; lama e folhas como variação localizada sem placas soltas.
- Árvores com tronco/casca e copas de geometria orgânica, samambaias e folhagem em instâncias compartilhadas, raízes, galhos, folhas caídas.
- Barraca, mochilas, roupas, objetos de pista e corpo com materiais coerentes e silhuetas não primitivas.
- Corrigir a lanterna com cone realista, alcance e atenuação equilibrados; não depender de efeitos volumétricos caros no Web.
- Neblina, luar e luz da fogueira por perfil; efeitos cinematográficos completos apenas no desktop compatível.

### 4. Personagem e corpo
- Substituir o corpo geométrico por modelo humano rigged/GLB de licença verificável, com roupa e texturas. Não inventar modelo inexistente nem tratar uma imagem 2D como modelo 3D.
- Verificar escala, orientação, materiais, rig, colisão simples e custo de draw calls.
- Se não houver asset humano licenciado e adequado, deixar o ponto bloqueado e reportar claramente.

### 5. Perfis por plataforma
- Desktop: Forward+, sombras seletivas, SSAO/SSIL/glow/fog somente após teste de GPU.
- Web: Compatibility, sem SSAO/SSIL/volumetric fog; limitar resolução interna, sombras, luzes e densidade de instâncias.
- Mobile: perfil próprio conservador, sem assumir que o perfil Web equivale a mobile.
- Não forçar renderizador incompatível com a plataforma.

## Critérios de aceite
- Importação e parsing sem erros.
- Smoke test da cena de abertura e export Web concluídos.
- Testes de regressão dos controles e objetivos sem regressões.
- Capturas comparáveis antes/depois em mesma posição, resolução e iluminação.
- Medição real no navegador e no desktop; registrar FPS médio, 1% low/frametime, memória e GPU quando disponível.
- Metas iniciais: Web estável em 30 FPS em hardware de referência; desktop 60 FPS como objetivo, não promessa. Se não atingir, reduzir custo antes de adicionar efeitos.
- Nenhum asset de terceiros sem licença e créditos confirmados.

## Entrega
A branch só será considerada pronta quando código, assets, testes e capturas demonstrarem as correções. Workflow verde significa apenas que os testes automatizados definidos passaram; não prova sozinho o realismo nem o desempenho em todos os aparelhos.
