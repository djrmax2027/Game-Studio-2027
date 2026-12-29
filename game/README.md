# O Último Acampamento — Projeto Godot

Este diretório contém a primeira cena de abertura em blockout (geometria provisória) do protótipo.

## Abrir no computador
1. Instale/abra Godot 4.4.x.
2. Baixe ou clone o repositório.
3. No Godot, escolha **Importar** e selecione `game/project.godot`.
4. Abra o projeto e pressione F6/F5 ou o botão Executar Projeto.

## Controles no computador
- **WASD / setas:** movimentar.
- **Mouse:** olhar ao redor.
- **Shift:** correr.
- **F:** ligar/desligar lanterna.
- **E:** examinar a pulseira/objeto pessoal no acampamento quando estiver olhando diretamente para ele.
- **Esc:** liberar o mouse; clique para capturá-lo novamente.

## Controles no iPhone (versão Web)
- **Direcional à esquerda:** movimentar.
- **Correr:** manter pressionado para correr.
- **Luz:** ligar/desligar lanterna.
- **Arrastar o lado direito da tela:** olhar ao redor.
- **Olhar/Examinar:** acionar a interação quando estiver diante do objeto.

## O que já foi construído
- Cena inicial com o jogador começando dentro de uma barraca.
- Controlador em primeira pessoa anexado ao jogador.
- Estrutura provisória da barraca e abertura de saída.
- Acampamento noturno com fogueira apagada, barraca danificada, mochila, roupas e marcas no chão.
- Pequena borda de floresta com troncos e copas.
- Mensagens de abertura, objetivo inicial e gatilho ao sair da barraca.
- Objeto pessoal do amigo para investigar com E.
- Lanterna e controles de toque para a versão Web.

## Limites desta versão
É um **blockout jogável em desenvolvimento**, não uma versão final. Ainda faltam o modelo final do protagonista, animações, áudio, assets de qualidade, sistema completo de interação, bateria, inventário, casa abandonada, Curupira com IA e sequência narrativa completa. O amuleto continua sendo um objeto familiar de proteção: ajuda o menino naquela noite, mas não o torna invencível.

## Validação
A execução nº 5 do GitHub Actions confirmou que o Godot exportou o projeto para HTML5 e enviou o artefato. A publicação foi bloqueada apenas porque o GitHub Pages ainda não estava habilitado nas configurações do repositório. A execução no Safari e no editor Godot ainda precisa de teste real.
