# Teste no iPhone pelo navegador

Este projeto agora tem uma configuração de exportação Web e um fluxo do GitHub Actions para gerar e publicar a versão HTML5 no GitHub Pages.

## Controles de toque

- Direcional no canto inferior esquerdo: movimentar.
- Correr: manter pressionado.
- Arrastar o lado direito da tela: olhar ao redor.
- Luz: ligar/desligar a lanterna.
- Examinar: interagir com a pista quando estiver perto e olhando para ela.

## Publicação

1. No GitHub, abra **Settings → Pages** do repositório.
2. Em **Build and deployment**, selecione **GitHub Actions** como fonte.
3. Abra **Actions** e execute o workflow **Build and publish iPhone web test** (ou faça um novo push na branch de protótipo).
4. Quando o workflow terminar com sucesso, o GitHub exibirá o endereço publicado no ambiente `github-pages`.

O link só estará pronto depois que a exportação e a publicação terminarem com sucesso. O projeto ainda precisa de validação real no Godot e no Safari do iPhone; esta configuração automatiza a exportação, mas não substitui o teste no aparelho.

## Observações

- A exportação Web do Godot 4 usa WebAssembly e WebGL 2.0 e exige o renderizador Compatibility.
- O desempenho no navegador do iPhone pode ser inferior ao de uma versão nativa.
- Se o Safari apresentar falhas gráficas ou de desempenho, teste também em um navegador baseado em Chromium.
