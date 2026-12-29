# O Último Acampamento
## Documento de Design — Game Studio 1

## 1. Visão geral
- **Gênero:** terror de sobrevivência e aventura.
- **Visual:** 3D em primeira pessoa.
- **Motor:** Godot 4.x.
- **Plataforma inicial:** Windows 64-bit; objetivo futuro: Steam.
- **Formato:** single-player, com foco em exploração, tensão e descoberta.
- **Tom:** terror atmosférico, suspense e mistério; violência sugerida, sem gore explícito.

## 2. Premissa
Um menino participa de um acampamento em uma região isolada da mata brasileira. Depois de uma noite cansativa, ele adormece em sua barraca. Durante a madrugada, acorda com um ruído estranho. Ao sair, percebe que todos desapareceram.

O acampamento está destruído: barracas rasgadas, mochilas e roupas espalhadas, marcas de arrasto na terra e sinais de luta. Procurando os amigos, o menino encontra um deles aparentemente morto e o reconhece por um objeto pessoal que os dois compartilhavam. A descoberta deixa claro que algo terrível aconteceu enquanto ele dormia — e que talvez seja o único sobrevivente.

Sem saber o que atacou o grupo, ele segue rastros pela mata. Encontra uma casa de madeira abandonada, onde pode buscar abrigo e suprimentos. Bilhetes, fotografias, objetos e pistas ambientais revelam aos poucos que a floresta esconde algo ligado às lendas do folclore brasileiro.

Desde pequeno, o menino usa um colar com um amuleto de proteção que pertence à família há muitas gerações. Ele foi passado de pai para filho desde os tempos dos tataravós, acompanhado de histórias e alertas contados pelos tataravós, bisavós e avós sobre as lendas e perigos daquela região. O amuleto é uma herança de família e um símbolo dessa tradição; não significa que o menino tenha poderes especiais ou uma ligação sobrenatural de sangue.

Na noite do ataque, o amuleto ajuda o menino a sobreviver. Em meio ao caos, a criatura não consegue alcançá-lo enquanto ele está protegido dentro da barraca, como se alguma força ligada ao amuleto a mantivesse afastada naquele momento. O menino não compreende o que aconteceu. O amuleto não é uma proteção absoluta: não o torna invencível, não impede todos os perigos e não substitui a necessidade de fugir, esconder-se e tomar decisões para sobreviver. A forma exata como ele o protegeu pode permanecer parcialmente inexplicada.

**Pergunta central:** o que aconteceu naquela noite, quem — ou o que — atacou o acampamento, e como o amuleto conseguiu ajudar o menino a sobreviver?

**Fantasia do jogador:** sentir-se vulnerável em uma floresta brasileira enorme e ameaçadora, investigar uma tragédia e sobreviver usando atenção, inteligência e coragem.

## 3. Pilares da experiência
1. **Mistério investigativo:** reconstruir os acontecimentos por rastros, objetos, bilhetes e lembranças.
2. **Medo pela atmosfera:** neblina, mata fechada, sons distantes, silêncio repentino e luz limitada.
3. **Sobrevivência simples:** administrar lanterna, energia e poucos suprimentos.
4. **Folclore brasileiro:** criaturas com comportamentos e sinais próprios.
5. **Protagonista vulnerável:** evitar, distrair, esconder-se e fugir; não ser um combatente.

## 4. Estrutura narrativa sugerida
### Prólogo — O Acampamento Vazio
- O jogo começa com o menino dormindo dentro da barraca.
- Um ruído o desperta; ele chama pelos amigos, mas ninguém responde.
- Tutorial natural: sair da barraca, pegar a lanterna e explorar o acampamento.
- O jogador encontra barracas destruídas, roupas, mochilas e marcas estranhas.
- Encontra um amigo caído e o reconhece por uma pulseira, chaveiro ou objeto compartilhado. A cena deve ser triste e perturbadora, sem mostrar violência gráfica.
- Um ruído na mata interrompe a investigação e força o menino a fugir.
- Objetivo: descobrir uma rota para sair do acampamento e encontrar abrigo.

### Capítulo 1 — Rastros na Escuridão
- O menino segue marcas pelo chão e encontra sinais de que algo arrastou objetos para dentro da mata.
- Pistas contraditórias sugerem que o grupo tentou fugir em direções diferentes.
- Primeira aparição indireta do Curupira: pegadas invertidas e um assobio distante.
- Objetivo: alcançar uma construção avistada entre as árvores.

### Capítulo 2 — A Casa Abandonada
- O jogador encontra uma casa de madeira esquecida na mata.
- Explora cômodos simples e procura pilhas, comida, mapa, chave e anotações.
- Fotografias e registros antigos sugerem que outros desaparecimentos ocorreram na região.
- A casa funciona como ponto de respiro, mas não é totalmente segura.
- Objetivo: encontrar pistas que expliquem os símbolos e abrir uma saída bloqueada.

### Capítulo 3 — As Lendas Estão Vivas
- O jogador aprende a reconhecer sinais de entidades do folclore.
- O Curupira passa de presença distante a ameaça ativa em perseguições curtas.
- Sons e aparições do Saci, Boitatá e Iara ampliam o mistério, sem exigir quatro inimigos complexos desde o início.
- Objetivo: recuperar uma pista ou equipamento que permita alcançar uma área mais afastada.

### Capítulo 4 — O Que Aconteceu
- O menino reúne evidências sobre a noite do desaparecimento.
- Registros antigos e relatos dos moradores apresentam as lendas que os antepassados da família contavam e explicam por que o amuleto era tratado como proteção.
- O menino começa a considerar que o amuleto realmente o ajudou a sobreviver ao ataque, embora não saiba exatamente como.
- Descobre que o ataque pode estar ligado a algo que o grupo encontrou ou perturbou; sua sobrevivência não foi necessariamente sorte, mas o amuleto também não garante que ele esteja seguro.
- Final sugerido: o jogador alcança um caminho de saída, mas ouve novamente o sinal que marcou o início da noite. O destino dos demais amigos e a verdadeira natureza da mata podem sustentar uma continuação.

## 5. Criaturas do folclore
As criaturas são adaptações ficcionais inspiradas no folclore brasileiro. Cada uma terá uma regra simples e sinais reconhecíveis.

- **Curupira — O Guardião dos Caminhos:** deixa rastros invertidos e confunde trilhas. A ameaça principal do primeiro protótipo.
- **Saci — O Trapaceiro:** provoca redemoinhos, desloca objetos, cria ruídos e pode apagar a lanterna por instantes.
- **Boitatá — A Luz na Escuridão:** surge como brilho serpenteando entre as árvores; pode marcar perigo ou atrair para uma rota errada.
- **Iara — O Chamado do Rio:** sua voz aparece perto da água; seguir o canto sem investigar pode levar a uma área perigosa.

As aparições serão graduais. Na primeira versão jogável, implementar somente o Curupira como ameaça funcional. As outras criaturas entram inicialmente como sons, silhuetas e pistas ambientais.

## 6. Mecânicas principais
- **Movimento:** andar, correr por pouco tempo e agachar/esconder-se.
- **Lanterna:** ilumina o caminho e consome bateria; pilhas podem ser encontradas.
- **Interação:** examinar bilhetes, fotografias e objetos; abrir portas e recolher itens.
- **Inventário pequeno:** poucos espaços, com itens essenciais e leitura simples.
- **Sobrevivência:** barra de energia para corrida; sem fome, sede ou crafting complexo na primeira versão.
- **Perseguição:** esconder-se, quebrar linha de visão e escapar; sem armas de fogo.
- **Investigação:** encontrar pistas e montar uma sequência simples dos acontecimentos em um caderno.
- **Amuleto de proteção:** herança familiar passada por gerações, preservada por causa das antigas histórias e lendas da região. Ajuda o menino a sobreviver a uma situação específica, mas não funciona como escudo permanente, detector de criaturas ou arma.
- **Objetivos:** tarefas curtas e claras, comunicadas pelo ambiente e pelo caderno.

## 7. Primeiro protótipo jogável
Experiência de aproximadamente 10–15 minutos:
1. Acampamento noturno com barracas, fogueira apagada e trilha curta.
2. Início dentro da barraca; jogador desperta e sai para investigar.
3. Encontrar roupas e mochilas espalhadas e uma pista importante do amigo desaparecido.
4. Seguir rastros até uma pequena área de floresta com neblina.
5. Encontrar a casa abandonada com dois ou três cômodos.
6. Recolher pilhas, mapa rasgado e chave.
7. Ouvir e avistar o Curupira; esconder-se durante uma perseguição curta.
8. Abrir a saída da casa e alcançar uma trilha, terminando com uma nova pista sobre o desaparecimento.

**Fora do escopo inicial:** mundo aberto, multiplayer, combate complexo, fabricação de itens, clima dinâmico avançado, quatro criaturas com IA completa e mapa enorme.

## 8. Direção visual e sonora
- Mata brasileira densa e úmida, com árvores altas, cipós, folhas, barro e água.
- Acampamento com barracas, mochilas, roupas, utensílios e fogueira apagada.
- Paleta fria, sombras profundas e pequenos pontos quentes vindos da lanterna.
- Névoa usada para limitar a visão sem esconder a jogabilidade.
- Sons em camadas: insetos, sapos, vento, galhos, água e ruídos que parecem acompanhar o jogador.
- Música discreta; priorizar silêncio e áudio espacial.
- Evitar sustos constantes. O medo cresce com expectativa, descoberta e encontros raros.
- Representar as pistas de violência por objetos, marcas e encenação ambiental, sem imagens gráficas explícitas.

## 9. Diretrizes de produção
- Construir em Godot 4.x com renderizador Compatibility.
- Usar assets próprios ou licenciados adequadamente; registrar créditos e licenças.
- Criar primeiro uma única área pequena e otimizada.
- Testar frequentemente no hardware-alvo antes de aumentar efeitos e densidade de cenário.
- Não usar imagens, modelos, músicas ou personagens protegidos sem autorização.

## 10. Perguntas em aberto
- Nome definitivo do protagonista e dos amigos.
- Quem é o amigo reconhecido e qual objeto os conecta?
- Região brasileira fictícia que inspira a mata.
- O que o grupo encontrou ou fez antes de dormir?
- Qual é a aparência e o nome do amuleto, e quais histórias os mais velhos contavam sobre ele?
- Como mostrar que o amuleto ajudou naquela noite sem transformá-lo em proteção infalível?
- Tom do final: esperançoso, misterioso ou ambíguo?
