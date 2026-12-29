# O Último Acampamento — Godot Mobile

Projeto 3D de terror e sobrevivência feito no Godot 4.4.1. O desenvolvimento atual é **mobile-first e destinado a Android e iOS**. A versão Web publicada serve para testes rápidos no navegador do celular.

> Não preparar build para PC/Steam nesta fase. Não desenhar a interface pensando em teclado e mouse como plataforma principal.

## Plataformas e entregas

1. **Web mobile (teste):** já exportada e publicada no GitHub Pages.
2. **Android nativo:** próxima plataforma a preparar; primeiro APK de teste, depois AAB quando o jogo estiver pronto para distribuição.
3. **iOS nativo:** exportar o projeto Godot para Xcode e gerar/assinar o aplicativo em ambiente macOS com Xcode. A exportação iOS não é concluída apenas pelo navegador ou pelo iPhone.

## Regras mobile

- Primeira pessoa com controles totalmente por toque.
- Analógico virtual no lado esquerdo para movimentação.
- Arrastar no lado direito para controlar a câmera.
- Botões grandes e espaçados para correr, lanterna e interagir.
- Interface adaptável a retrato/paisagem; o jogo deve priorizar **paisagem (16:9 ou proporções próximas)** para a experiência 3D.
- Respeitar recortes de tela, notch/Dynamic Island, áreas seguras e diferentes densidades.
- Evitar texto pequeno; legendas e mensagens precisam ser legíveis em tela de celular.
- Preferir iluminação, sombras, partículas e efeitos moderados; controlar quantidade de objetos e luzes dinâmicas.
- Testar aquecimento, consumo de bateria, memória e estabilidade em aparelhos reais.
- Manter o renderizador Compatibility e recursos gráficos compatíveis com celulares.

## Testar a versão Web

Abra no navegador do celular:
https://djrmax2027.github.io/Game-Studio-2027/

Controles atuais da versão Web:
- Direcional virtual à esquerda: movimentar.
- Correr: manter pressionado.
- Luz: ligar/desligar lanterna.
- Arrastar o lado direito: olhar ao redor.
- Olhar/Examinar: interagir com o objeto quando estiver diante dele.

## Exportação nativa — preparação

### Android
- Instalar templates de exportação da mesma versão do Godot.
- Configurar Android SDK, platform-tools, build-tools e JDK compatíveis com a versão do Godot.
- Criar preset Android no projeto.
- Configurar identificador único do pacote, orientação paisagem, ícone e permissões mínimas.
- Gerar primeiro um APK de desenvolvimento e testar em aparelho Android real.
- Configurar assinatura de release e AAB apenas na etapa de distribuição.

### iOS
- Criar preset iOS no Godot e definir Bundle Identifier.
- Exportar o projeto para um projeto Xcode.
- Usar macOS com Xcode para compilar, assinar e instalar em iPhone.
- Configurar certificados, provisioning profile e conta Apple Developer quando for distribuir por TestFlight/App Store.
- Não prometer instalação nativa direta no iPhone a partir do GitHub Pages: a versão Web é diferente de um aplicativo iOS assinado.

## O que já existe no protótipo

- Cena inicial com o jogador dentro de uma barraca.
- Controlador em primeira pessoa.
- Acampamento noturno provisório com barraca danificada, mochila, roupas, fogueira apagada e marcas no chão.
- Borda de floresta.
- Mensagens de abertura, objetivo inicial e gatilho ao sair da barraca.
- Objeto pessoal do amigo para investigar.
- Lanterna e controles de toque na versão Web.

## Próximas prioridades

1. Consolidar a interface e os controles de toque para diferentes tamanhos de celular.
2. Criar preset Android e gerar APK de teste.
3. Medir desempenho e corrigir problemas em aparelho real.
4. Otimizar gráficos, áudio, memória e carregamento para celulares.
5. Preparar exportação iOS via Xcode/macOS.
6. Continuar a narrativa e ampliar o cenário sem perder desempenho mobile.

## Limites e regra narrativa

O projeto ainda é um blockout em desenvolvimento. Faltam modelos finais, animações, áudio completo, interações, casa abandonada, IA do Curupira e sequência narrativa completa.

O amuleto é um objeto familiar de proteção transmitido por gerações. Ele ajudou o menino naquela noite específica, mas não lhe dá poderes nem o torna invencível.

## Validação

A exportação Web foi validada no GitHub Actions e a versão publicada foi aberta e testada pelo usuário no iPhone. Android nativo e iOS nativo ainda precisam de builds e testes próprios; não marcar essas plataformas como concluídas antes da validação em aparelhos reais.
