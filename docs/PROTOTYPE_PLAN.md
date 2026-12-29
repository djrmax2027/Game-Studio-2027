# Plano Consolidado — O Último Acampamento (Mobile)

## Identidade e plataforma

- **Projeto:** Game Studio 1
- **Jogo:** O Último Acampamento
- **Gênero:** terror e sobrevivência com investigação.
- **Perspectiva:** 3D em primeira pessoa, single-player.
- **Engine:** Godot 4.4.1.
- **Renderizador:** Compatibility.
- **Plataformas-alvo atuais:** Android e iOS.
- **Plataforma auxiliar de teste:** Web mobile via GitHub Pages.
- **Fora do foco nesta fase:** PC e Steam. Não criar nem otimizar builds de computador agora.
- **Duração pretendida do primeiro protótipo:** 10–15 minutos.

## Diretriz mobile-first

Toda decisão técnica e de design deve partir de um celular com tela sensível ao toque. A interface, controles, legibilidade, orientação, desempenho, áudio e tamanho dos recursos precisam funcionar em uma variedade de aparelhos Android e iPhone.

A experiência principal será em **modo paisagem**, com controles de primeira pessoa:
- Direcional virtual à esquerda para caminhar (analógico poderá ser adicionado após validar a ergonomia).
- Área de arraste à direita para olhar ao redor.
- Botões táteis grandes para correr, lanterna e interação.
- Elementos de interface posicionados dentro das áreas seguras da tela.
- Opções para sensibilidade da câmera, volume e qualidade gráfica, conforme a necessidade dos testes.

A versão Web publicada é uma forma de testar rapidamente a experiência pelo navegador. Ela não substitui os aplicativos nativos Android e iOS.

## Entregas por plataforma

### Android
1. Criar e revisar o preset Android no Godot.
2. Preparar SDK, platform-tools, build-tools e JDK compatíveis.
3. Definir identificador do pacote, orientação, ícone e permissões mínimas.
4. Gerar APK de desenvolvimento.
5. Instalar e testar em aparelho Android real.
6. Corrigir desempenho, toque, áudio, resolução e ciclo de vida do aplicativo.
7. Preparar assinatura de release e AAB quando chegar a etapa de distribuição.

### iOS
1. Criar e revisar o preset iOS no Godot.
2. Definir Bundle Identifier e configurações de exportação.
3. Exportar o projeto para Xcode.
4. Compilar, assinar e testar em iPhone usando macOS e Xcode.
5. Preparar certificados, provisioning profile e distribuição por TestFlight/App Store quando necessário.

A geração final de um aplicativo iOS assinado exige o fluxo de ferramentas da Apple em macOS/Xcode. A publicação Web no Safari não equivale a um aplicativo iOS instalado.

## Premissa oficial

Um menino participa de um acampamento em uma região isolada da mata brasileira. Ele adormece dentro da própria barraca e acorda durante a madrugada depois de ouvir um ruído. Ao sair, percebe que todos desapareceram. O acampamento está destruído, com barracas danificadas, roupas e mochilas espalhadas e rastros pelo chão.

Durante a busca, encontra uma pista pessoal que o faz reconhecer um amigo. Sem saber o que aconteceu, segue sinais pela mata e encontra uma casa de madeira abandonada, onde procura abrigo e suprimentos.

### O amuleto — regra narrativa definitiva

O menino usa um colar com um amuleto de proteção transmitido na família por muitas gerações. A família preservou o objeto por causa das lendas e histórias sobre os perigos daquela região, contadas pelos tataravós, bisavós e avós.

O amuleto ajudou o menino a sobreviver àquele ataque específico. Não lhe dá poderes, não o torna especial ou invencível, não é arma, detector ou escudo permanente. Ele continua vulnerável e precisa correr, esconder-se, investigar e tomar decisões. O modo exato como o amuleto ajudou pode permanecer misterioso.

## Fluxo do protótipo (10–15 minutos)

1. Despertar dentro da barraca.
2. Sair e descobrir o acampamento vazio.
3. Encontrar a pista emocional do amigo, sem violência gráfica.
4. Seguir rastros até a mata.
5. Explorar uma trilha curta com sons e pegadas invertidas.
6. Encontrar uma casa de madeira abandonada.
7. Buscar recursos simples: pilhas, mapa rasgado, chave e anotações.
8. Avistar o Curupira e sobreviver a uma perseguição curta usando esconderijo e linha de visão.
9. Alcançar a trilha final e descobrir uma pista que mantém o mistério.

## Sistemas mínimos

- Movimento e câmera em primeira pessoa controlados por toque.
- Corrida com botão tátil.
- Lanterna com botão tátil; bateria limitada poderá entrar depois.
- Interação contextual por botão tátil.
- Inventário simples apenas para itens-chave.
- Esconderijo e perseguição curta.
- Um único inimigo funcional no primeiro protótipo: Curupira.
- Sem combate, armas, crafting, fome, sede, multiplayer ou mundo aberto.

## Direção visual, áudio e desempenho mobile

- Mata brasileira densa, úmida e escura, com geometria e materiais econômicos.
- Iluminação e sombras com custo controlado; limitar luzes dinâmicas e efeitos caros.
- Texturas dimensionadas para memória móvel e compressão adequada.
- Reduzir partículas, transparências, pós-processamento e quantidade de objetos visíveis quando necessário.
- Carregar a área por partes e evitar cenas excessivamente grandes.
- Áudio ambiente espacial para vento, insetos, sapos, água, galhos e assobios distantes, com compressão e tamanhos apropriados.
- Priorizar estabilidade, boa resposta dos controles, bateria e temperatura do aparelho antes de aumentar fidelidade gráfica.
- Oferecer configurações de qualidade caso a diversidade de aparelhos exija.

## Critérios de aceite mobile

- Interface e controles funcionam em telas de diferentes tamanhos e proporções.
- Direcional virtual, corrida, lanterna e interação respondem ao toque simultâneo; arraste em área livre para olhar.
- Jogador consegue andar, olhar, correr, acionar lanterna e interagir usando somente toque.
- Texto e botões permanecem legíveis e respeitam áreas seguras.
- A cena abre e mantém desempenho estável em aparelhos Android e iPhone de teste.
- Áudio, foco, pausa e retorno do aplicativo funcionam corretamente.
- Exportação Android (APK) é instalada e testada em aparelho real.
- Exportação iOS é compilada e testada em iPhone pelo fluxo Xcode.
- A sequência do protótipo pode ser percorrida sem bloqueios ou travamentos.

## Fora do escopo nesta fase

- Build, otimização e distribuição para PC/Steam.
- Mundo aberto, multiplayer, combate complexo, quatro criaturas com IA completa, crafting, fome/sede, clima dinâmico avançado e dublagem completa.
- Recursos gráficos que comprometam estabilidade em celulares.

## Decisões narrativas ainda abertas

- Nome do protagonista e dos amigos.
- Objeto pessoal que identifica o amigo.
- Nome e região fictícia da mata.
- Aparência material do amuleto, sem alterar sua função de proteção familiar.
- O que o grupo encontrou antes de dormir.
- Como encenar a proteção do amuleto sem torná-lo infalível.
