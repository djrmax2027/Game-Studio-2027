# Plano Consolidado do Protótipo — O Último Acampamento

## Identidade do projeto
- **Estúdio/projeto:** Game Studio 1
- **Jogo:** O Último Acampamento
- **Gênero:** terror e sobrevivência com investigação.
- **Perspectiva:** 3D em primeira pessoa, single-player.
- **Engine:** Godot 4.x, renderizador Compatibility.
- **Plataforma do protótipo:** Windows 64-bit.
- **Duração pretendida:** 10–15 minutos.
- **Estado:** planejamento consolidado; projeto inicial de Godot criado, ainda precisa ser aberto e testado no editor.

## Premissa oficial
Um menino participa de um acampamento em uma região isolada da mata brasileira. Ele adormece dentro da própria barraca e acorda durante a madrugada depois de ouvir um ruído. Ao sair, percebe que todos desapareceram. O acampamento está destruído, com barracas danificadas, roupas e mochilas espalhadas, marcas de luta e rastros pelo chão.

Durante a busca, ele encontra um amigo caído e o reconhece por um objeto pessoal compartilhado. A cena é triste e perturbadora, sem violência gráfica. Sem saber o que aconteceu, o menino segue pistas pela mata e acaba encontrando uma casa de madeira abandonada, onde procura abrigo e suprimentos.

### O amuleto — regra narrativa definitiva
O menino usa um colar com um amuleto de proteção que foi guardado e transmitido na família por muitas gerações, de pai para filho, desde os tempos dos tataravós. A família preservou o objeto por causa das lendas e histórias sobre os perigos daquela região, contadas pelos tataravós, bisavós e avós.

O amuleto não dá poderes ao menino, não o torna especial ou imbatível e não cria uma linhagem sobrenatural. Naquela noite específica, ele o ajudou a sobreviver ao ataque. A proteção foi circunstancial e limitada: o menino continua vulnerável e precisa correr, esconder-se, investigar e tomar decisões. A história não deve transformar o colar em escudo permanente, arma ou detector de criaturas. O modo exato como ajudou pode continuar misterioso.

## Experiência que queremos entregar
O jogador deve sentir que acordou no meio de uma tragédia e precisa entender o que aconteceu. O medo vem da exploração, do silêncio, dos sons da mata, das pistas incompletas e da ameaça que pode estar próxima. O protagonista não é um herói de ação: ele sobrevive evitando o perigo.

## Fluxo do protótipo (10–15 minutos)
1. **Despertar:** começar dentro da barraca; ruído distante, despertar e controle do personagem.
2. **Acampamento vazio:** sair, perceber a ausência dos amigos, encontrar barracas danificadas, roupas, mochilas e fogueira apagada.
3. **Pista emocional:** investigar o amigo reconhecido por pulseira, chaveiro ou outro objeto compartilhado; sem gore.
4. **Primeiros rastros:** encontrar marcas no barro e sinais de que algo entrou na floresta.
5. **Mata fechada:** seguir uma trilha curta com neblina, sons ambientes e pegadas invertidas.
6. **Casa abandonada:** entrar em uma construção pequena de dois ou três cômodos.
7. **Busca por recursos:** encontrar pilhas, um mapa rasgado, uma chave e anotações antigas.
8. **Ameaça:** ouvir e avistar o Curupira; sobreviver a uma perseguição curta usando um esconderijo e quebrando a linha de visão.
9. **Saída:** abrir a passagem bloqueada e alcançar a trilha final; uma última pista mantém o mistério.

## Sistemas mínimos
- Controle em primeira pessoa: WASD, mouse, corrida e agachar (agachar pode entrar após o movimento básico).
- Lanterna alternável e, numa etapa posterior, bateria limitada e pilhas coletáveis.
- Interação contextual com objetos, bilhetes, portas e itens.
- Inventário muito simples, apenas para itens-chave.
- Esconderijo e perseguição curta.
- Um único inimigo funcional no primeiro protótipo: Curupira.
- Amuleto presente visualmente no personagem e na narrativa; não implementar poderes ou botão mágico nesta primeira versão.
- Sem combate, armas, crafting, fome, sede, multiplayer ou mundo aberto.

## Direção de arte e áudio
- Mata brasileira densa, úmida e escura; barro, folhas, cipós, árvores e neblina moderada.
- Acampamento verossímil, com barracas, mochilas, roupas, utensílios e fogueira apagada.
- Paleta fria e sombras profundas; a lanterna cria o principal foco de luz quente.
- Sons ambientes em camadas: insetos, sapos, vento, água, galhos e assobios distantes.
- Música mínima; silêncio e áudio espacial devem sustentar a tensão.
- Violência sugerida por cenário e objetos, sem gore explícito.

## Escopo técnico e produção
- Manter uma única área pequena e otimizada.
- Construir primeiro blocos simples (blockout), sem depender de assets finais.
- Usar somente assets próprios ou com licença compatível; registrar créditos.
- Validar controles, colisões, iluminação e desempenho no computador-alvo antes de ampliar o cenário.
- Não considerar o protótipo testado até abrir o projeto no Godot, executar a cena e verificar controles e erros.

## Critérios de aceite
- O projeto abre no Godot 4.x sem erros de importação ou sintaxe.
- O jogador consegue andar, olhar ao redor, correr e alternar a lanterna.
- A sequência pode ser percorrida do interior da barraca até o acampamento, mata, casa e trilha final.
- As pistas comunicam que houve um ataque e que o amigo é reconhecido pelo objeto pessoal.
- O encontro com o Curupira pode ser vencido fugindo ou escondendo-se, sem combate.
- O protótipo dura aproximadamente 10–15 minutos e termina com uma pista/mistério em aberto.

## Fora do escopo
Mundo aberto, multiplayer, combate complexo, quatro criaturas com IA completa, crafting, fome/sede, clima dinâmico avançado, dublagem completa e acabamento visual final.

## Decisões ainda abertas
- Nome do protagonista e dos amigos.
- Qual objeto identifica o amigo.
- Nome e região fictícia da mata.
- Aparência material do amuleto (sem alterar sua função de proteção familiar).
- O que o grupo encontrou antes de dormir.
- Como encenar a proteção do amuleto sem explicar demais nem torná-lo infalível.
