# O Último Acampamento
## Documento de Design — Game Studio 1

## 1. Visão geral
- **Gênero:** terror de sobrevivência e aventura.
- **Visual:** 3D em primeira pessoa.
- **Motor:** Godot 4.x.
- **Plataforma inicial:** Windows 64-bit; objetivo futuro: Steam.
- **Formato:** jogo single-player, com foco em exploração, tensão e fuga.
- **Classificação pretendida:** terror atmosférico, sem violência gráfica explícita.

## 2. Premissa
Um menino participa de um acampamento em uma região isolada da mata brasileira. Durante a noite, ele se afasta do grupo ao seguir uma luz entre as árvores. Quando tenta retornar, as trilhas parecem diferentes e os sons da floresta escondem presenças estranhas.

Perdido, ele encontra uma antiga casa de madeira abandonada. Lá há pistas de que outras pessoas já desapareceram naquela mata. Para sobreviver, precisará explorar com cuidado, encontrar suprimentos, entender os sinais das criaturas do folclore brasileiro e descobrir como reencontrar o grupo.

**Fantasia do jogador:** sentir-se pequeno e vulnerável em uma floresta enorme, escura e misteriosa — usando inteligência, atenção e coragem para escapar.

## 3. Pilares da experiência
1. **Medo pela atmosfera:** neblina, árvores fechadas, sons distantes, silêncio repentino e luz limitada.
2. **Sobrevivência simples:** administrar lanterna, energia e poucos suprimentos; sem sistemas excessivamente complexos.
3. **Folclore brasileiro:** criaturas inspiradas em lendas, com comportamentos reconhecíveis e encontros memoráveis.
4. **Exploração com propósito:** encontrar pistas, chaves e itens que abrem novos caminhos.
5. **Protagonista vulnerável:** o menino não é um combatente. A regra principal é evitar, distrair, esconder-se e fugir.

## 4. Estrutura narrativa sugerida
### Capítulo 1 — O Desaparecimento
- Pequena introdução no acampamento, com os amigos e o monitor.
- O protagonista se afasta e perde o caminho.
- Tutorial natural de movimento, lanterna e interação.
- Primeiro sinal de que algo está seguindo o jogador.
- Objetivo: alcançar uma luz distante e encontrar abrigo.

### Capítulo 2 — A Casa na Mata
- O jogador encontra uma casa de madeira abandonada.
- Explora cômodos simples e encontra pilhas, comida, um mapa incompleto e anotações.
- Descobre que a floresta parece confundir quem tenta sair.
- A casa funciona como ponto de respiro e referência, mas não é totalmente segura.

### Capítulo 3 — Os Sinais da Floresta
- O jogador aprende a reconhecer pistas deixadas por uma entidade.
- Trilhas, pegadas e sons conduzem a uma área nova.
- Uma criatura passa a perseguir o protagonista em trechos curtos.
- Objetivo: recuperar uma peça de equipamento ou pista necessária para encontrar o grupo.

### Capítulo 4 — O Caminho de Volta
- O jogador usa o que aprendeu para atravessar a mata.
- Reúne pistas sobre o paradeiro dos amigos.
- Final com escolha simples: seguir os sinais do caminho ou confiar em uma última pista misteriosa.

## 5. Criaturas do folclore
As criaturas devem ser ameaçadoras e misteriosas, sem transformar o jogo em combate de ação. Cada uma terá uma regra fácil de aprender.

- **Curupira — O Guardião dos Caminhos:** deixa rastros invertidos e faz o jogador se perder. O desafio é observar sinais e não seguir pegadas sem pensar.
- **Saci — O Trapaceiro:** apaga ou desloca fontes de luz, faz barulhos e cria distrações. O jogador precisa manter a calma e recuperar o rumo.
- **Boitatá — A Luz na Escuridão:** surge como um brilho serpenteando entre as árvores. Pode indicar perigo ou atrair o jogador para uma área errada.
- **Iara — O Chamado do Rio:** sua voz aparece perto da água. Seguir o canto sem investigar pode levar a um caminho perigoso.

As aparições serão graduais. Na primeira versão jogável, implementar apenas uma criatura funcional — preferencialmente o Curupira — e deixar as demais como aparições, sons ou pistas.

## 6. Mecânicas principais
- **Movimento:** andar, correr por pouco tempo e agachar/esconder-se.
- **Lanterna:** ilumina o caminho e consome bateria; pilhas podem ser encontradas.
- **Interação:** examinar bilhetes, abrir portas, recolher itens e acionar objetos.
- **Inventário pequeno:** poucos espaços, com itens essenciais e leitura simples.
- **Sobrevivência:** uma barra de energia/stamina para corrida; sem fome, sede ou crafting complexo na primeira versão.
- **Perseguição:** esconder-se, quebrar linha de visão e escapar; sem armas de fogo.
- **Objetivos:** tarefas curtas e claras, indicadas por pistas do ambiente e um caderno simples.

## 7. Primeiro protótipo jogável
O primeiro protótipo deve ser pequeno e terminar em aproximadamente 10–15 minutos:
1. Caminho curto na floresta com neblina e iluminação limitada.
2. Controles em primeira pessoa e lanterna funcional.
3. Casa abandonada com dois ou três cômodos exploráveis.
4. Três itens para encontrar: pilhas, mapa rasgado e chave.
5. Um encontro de tensão com o Curupira, usando perseguição simples e esconderijo.
6. Um objetivo final: abrir a saída da casa e alcançar uma trilha segura.

**Fora do escopo inicial:** mundo aberto, multiplayer, combate complexo, fabricação de itens, clima dinâmico avançado, muitas criaturas simultâneas e mapa enorme.

## 8. Direção visual e sonora
- Mata brasileira densa, úmida e escura, com árvores altas, cipós, folhas, barro e água.
- Paleta natural fria, sombras profundas e pequenos pontos quentes vindos da lanterna ou de luzes distantes.
- Névoa usada para limitar a visão sem esconder a jogabilidade.
- Sons em camadas: insetos, sapos, vento, galhos, água e ruídos que parecem acompanhar o jogador.
- Música discreta; priorizar silêncio e áudio espacial para criar tensão.
- Evitar sustos constantes. O medo deve crescer com expectativa e encontros raros.

## 9. Diretrizes de produção
- Construir em Godot 4.x com renderizador Compatibility para favorecer compatibilidade.
- Usar assets próprios ou licenciados adequadamente; registrar créditos e licenças.
- Criar primeiro uma única área pequena e otimizada.
- Testar frequentemente no hardware-alvo antes de aumentar efeitos e densidade de cenário.
- Não usar imagens, modelos, músicas ou personagens protegidos sem autorização.

## 10. Perguntas em aberto
- Nome definitivo do protagonista e dos amigos.
- Região brasileira fictícia que inspira a mata.
- Motivo pelo qual o grupo foi acampar.
- Tom do final: esperançoso, misterioso ou ambíguo.
