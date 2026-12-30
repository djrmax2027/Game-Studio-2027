# Bíblia Visual e Técnica — O Último Acampamento
Versão 1.0 — 30/12/2026

## 1. Princípio de direção
A referência visual 1 é a autoridade para fidelidade, anatomia, detalhamento, materiais e apresentação individual. A referência visual 2 orienta expansão do elenco, folclore, acampamento, ambientes e amplitude narrativa. A identidade final combina realismo fotográfico, câmera imersiva inspirada em bodycam e terror cinematográfico. As pranchas são referências de design: nunca devem ser importadas como textura única nem usadas como substituto de assets separados.

## 2. Regras de qualidade
- Proibido apresentar formas primitivas como asset final de personagem, criatura ou equipamento.
- Cada personagem, criatura, objeto e peça de cenário deve ter arquivo, nome, escala, materiais e função próprios.
- Anatomia humana plausível, silhuetas distintas, mãos/pés proporcionais e roupas com espessura, dobras, costuras e desgaste.
- Materiais PBR coerentes: albedo/base color, roughness, normal e metallic quando aplicável. Usar mapas ORM quando a plataforma/pipeline suportar.
- Geometria modular, pivôs úteis, colisões separadas da malha visual, LODs e níveis de detalhe.
- Texturas e modelos externos precisam de licença documentada e crédito no manifesto.
- Não inventar assets como se já estivessem implementados. O catálogo distingue PLANNED, BLOCKOUT, IMPORTED, INTEGRATED e VERIFIED.

## 3. Humanos — identidade bloqueada
| ID | Nome | Aparência obrigatória | Papel |
| H-001 | Rafael | Cabelo castanho-escuro, moletom preto | Protagonista; amuleto herdado |
| H-002 | Gabriel | Moreno, cabelo preto curto e cacheado, camiseta verde | Amigo |
| H-003 | Larissa | Cabelo castanho comprido, moletom rosa | Amiga |
| H-004 | Bia | Morena, cabelo crespo volumoso, camiseta preta | Amiga |
| H-005 | Pedro | Cabelo castanho, camiseta azul | Amigo |

Cada um requer malha individual, cabeça/rosto, corpo, cabelo, roupa, calçado e acessórios próprios; rig humanoide compatível com Godot; animações reutilizáveis sem compartilhar identidade visual. Variações de estado: limpo, sujo, molhado e rasgado. Não substituir Pedro por Diego: nomes e identidades deste quadro prevalecem.

## 4. Folclore — oito designs independentes
| ID | Entidade | Direção anatômica e visual |
| F-001 | Curupira | Guardião ágil; cabelo avermelhado, pés invertidos, pele e materiais orgânicos; primeiro encontro |
| F-002 | Saci | Figura pequena e ágil; gorro vermelho, uma perna, redemoinho/fumaça |
| F-003 | Boitatá | Serpente longa; escamas/pele orgânica e emissão luminosa controlada |
| F-004 | Mãe-d’Água | Entidade aquática; anatomia e silhueta próprias, pele/cabelos molhados |
| F-005 | Cuca | Criatura reptiliana de presença ameaçadora; rugosidade, escamas e expressão |
| F-006 | Iara | Entidade aquática humanoide; beleza inquietante sem estética infantil |
| F-007 | Boto-cor-de-rosa | Forma animal e forma humanoide com continuidade de identidade |
| F-008 | Mãe do Mato | Guardiã da mata; anatomia singular, integração com raízes, folhas e fibras |

Todas as criaturas precisam de modelo individual, rig/animação adequados ao comportamento, materiais PBR, silhueta legível à distância e versões de qualidade PC/mobile. Não usar um único esqueleto/mesh genérico para todas.

## 5. Props e equipamentos
IDs sugeridos: P-001 mochila; P-002 lanterna; P-003 celular; P-004 mapa; P-005 amuleto; P-006 faca; P-007 corda; P-008 rádio; P-009 garrafa; P-010 kit de primeiros socorros; P-011 barraca; P-012 saco de dormir; P-013 lata de alimento; P-014 fogareiro; P-015 câmera; P-016 documentos/fotos; P-017 roupas e vestígios; P-018 utensílios de acampamento.
Cada prop inclui dimensões em metros, origem/pivô, colisão, materiais, textura, estado de desgaste, ponto de interação e áudio opcional. Mochilas devem ter volume de tecido, painéis, bolsos, alças, costuras, fivelas, zíperes e deformação visual plausível. Celulares devem ter tela, vidro, moldura e danos. Facas e demais objetos são props narrativos, não sistemas de combate.

## 6. Ambientes modulares
- ENV-001 floresta densa brasileira: árvores de espécies e escalas variadas, casca, raízes, cipós, samambaias, arbustos, folhas individuais, chão orgânico, lama, pedras e poças.
- ENV-002 acampamento principal: barracas, fogueira, equipamentos, pegadas e pistas.
- ENV-003 cabana abandonada: estrutura modular de madeira, telhado danificado, interiores e props.
- ENV-004 ponte de madeira: tábuas, suportes, cordas/guarda-corpo e colisão.
- ENV-005 torre de observação: estrutura, escada, plataforma e pontos de vista.
- ENV-006 margem de rio: água, margens úmidas, pedras, raízes e vegetação.
- ENV-007 clareira ritualística: composição ambiental narrativa, sem sinalização artificial excessiva.
- ENV-008 esconderijos e áreas de exploração: cobertura, acessos e rotas alternativas.

A floresta deve ter densidade irregular, camadas de profundidade e corredores navegáveis. Evitar repetição óbvia de instâncias e vazios artificiais.

## 7. Materiais PBR e iluminação
Biblioteca inicial: M-001 casca úmida; M-002 madeira envelhecida; M-003 tecido de algodão; M-004 lona impermeável; M-005 couro gasto; M-006 metal oxidado; M-007 terra/folhas; M-008 lama; M-009 pedra molhada; M-010 pele/cabelo; M-011 vegetação. Configurar albedo, roughness e normal conforme material. Iluminação noturna legível: contraste cinematográfico, sombras controladas, névoa sutil e lanterna com cone visível e alcance funcional. Não escurecer tanto a ponto de ocultar objetivos.

## 8. Perfis de renderização
PC: malhas high-poly/normal bake, texturas 2K–4K conforme importância, sombras de maior qualidade, LODs e instancing.
Mobile/Web: mesma paleta e silhuetas; LODs agressivos, texturas 512–1K, atlas quando útil, materiais simples, instancing/multimesh, sombras seletivas, efeitos reduzidos e orçamento de memória explícito.
Os perfis devem compartilhar IDs e identidade visual; não duplicar personagens com designs diferentes.

## 9. Estrutura de pastas
Ver `ASSET_PIPELINE.md` e `ASSET_CATALOG.csv`. Cada asset final deve ter pasta individual ou nome de arquivo inequívoco, arquivo de licença/crédito e ficha técnica. Fontes externas não são consideradas integradas até o arquivo estar no repositório e ser validado na Godot.

## 10. Gates de aceitação
1. Design: identidade aprovada e coerente com esta bíblia.
2. Asset: malha, UV, materiais, escala, pivô e licença verificados.
3. Engine: importação Godot sem erros, colisão e interação testadas.
4. Performance: PC e mobile medidos separadamente.
5. Cena: leitura visual, navegação, iluminação e continuidade testadas.
6. Release: workflow passa import, smoke test e export antes de publicar.

## 11. Estado honesto do projeto
Esta bíblia e o catálogo definem o padrão e a organização. Não significam que os oito folclóricos, cinco humanos ou todos os props já tenham modelos finais. O catálogo marca o que está planejado, em blockout ou integrado. O teste atual só pode exibir assets realmente presentes e importados; novos modelos realistas precisam ser adicionados e validados individualmente.
