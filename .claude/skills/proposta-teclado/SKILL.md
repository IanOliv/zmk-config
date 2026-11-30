---
name: proposta-teclado
description: Use sempre que sugerir ou propor qualquer alteração no teclado Corne (tecla, camada, acesso a camada, remap, combo, mod-tap, config). Antes de aplicar no keymap, adiciona uma aba (slot) no artifact "Camadas do Corne" mostrando visualmente a proposta.
---

# Proposta de teclado com preview visual

Regra: toda sugestão de mudança no teclado vira uma **aba nova** no artifact, com o teclado desenhado. Mostrar o desenho antes de editar `config/corne.keymap`.

## Artifact

- URL: https://claude.ai/artifact/LWRBgR8GnFizGtUUUHq327 (título "Camadas do Corne")
- Fonte versionada: `.claude/skills/proposta-teclado/artifact.html` (use se o artifact não puder ser lido)

## Passos

1. Ler o artifact: `Artifact` com `action: "read"` e a URL acima. Copiar o HTML para o scratchpad como `camadas-corne.html`. Se a leitura falhar, copiar `artifact.html` desta pasta.
2. Montar a proposta como dados: qual camada muda, qual tecla (linha, coluna ou polegar), valor atual e valor novo. Se houver mais de uma alternativa, uma por cartão (A, B, C), a recomendada marcada.
3. Adicionar uma entrada em `L` no JS, antes do `];` que fecha o array, igual à aba "Tarefa 3": `{name:"<nome curto>",n:"?",ok:true,special:true}` e uma função que desenha os cartões com `card()`, `boardOf()` e `withTh()`. Reaproveitar o padrão de `showTask3()`, trocando o texto.
   - Cada cartão mostra o teclado Default (ou a camada afetada) com a tecla alterada em laranja (`entryKeys`).
   - Quando o usuário puder escolher a tecla, usar o teclado clicável (opção C de `showTask3`).
   - Se a aba exige `if(layer.special)` diferente por proposta, trocar por um campo `render` na entrada e chamar `layer.render()`.
4. Publicar com `Artifact` `url` + `file_path` + `edits` (não criar artifact novo).
5. Responder com o link e as opções (A/B/C, uma recomendada). Só editar o keymap depois da escolha.
6. Depois de aplicar no keymap, atualizar a camada desenhada em `L` para refletir o novo estado e salvar a cópia em `.claude/skills/proposta-teclado/artifact.html`.

## Convenções do desenho

- Corne: 3 linhas x 6 colunas por metade, mais 3 polegares por metade. Ordem dos bindings no keymap: linha 1 (12), linha 2 (12), linha 3 (12), polegares (6).
- Cores: laranja = abre camada ou tecla alterada; azul = modificador; verde = Bluetooth; cinza `▽` = `&trans`.
- Texto em português, curto.
