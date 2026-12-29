# Game Studio 1 — O Último Acampamento

Projeto de jogo **3D de terror e sobrevivência**, desenvolvido no Godot 4.4.1 com prioridade exclusiva para celulares.

## Plataformas-alvo

- **Android** — aplicativo nativo (APK para testes e AAB para distribuição).
- **iPhone/iOS** — aplicativo nativo (exportação iOS e empacotamento com Xcode).
- **Web mobile** — versão de teste já publicada para abrir pelo navegador do celular.

**Diretriz atual:** não desenvolver, otimizar nem preparar uma versão para PC/Steam neste momento. Toda decisão de interface, desempenho, controles, resolução, áudio e conteúdo deve priorizar telas sensíveis ao toque e hardware móvel.

## Estado atual

- Projeto Godot 4.4.1, renderizador Compatibility.
- Cena inicial 3D em primeira pessoa.
- Controles de toque para a versão Web.
- Exportação Web validada pelo GitHub Actions e publicação pelo GitHub Pages concluída.
- Próxima etapa: organizar a base mobile, validar Android nativo e preparar o fluxo de exportação iOS.

## Organização

- `docs/`: conceito, plano e decisões técnicas.
- `game/`: projeto Godot.
- `assets/`: arte, áudio e recursos.
- `builds/`: instruções e notas de versões exportadas.

## Regra de desenvolvimento

Antes de adicionar sistemas ou ampliar cenários, avaliar o impacto em bateria, aquecimento, memória, tamanho do aplicativo, taxa de quadros e usabilidade por toque. Manter cenas pequenas, recursos otimizados e interface legível em diferentes proporções de tela.
