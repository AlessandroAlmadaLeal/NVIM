# Neovim Configuration (Personal Setup)


Atenção pessoal, esse texto foi gerado por IA. Fiquei um pouco cansado porque programei cada um desses arquivos no NVIM para ganhar mais prática com o editor. Particularmente não foi fácil mudar para ele, confesso que ainda uso o Kate para muita coisa, mas estou tentando... Se eu não me expor então nunca atingirei meu objetivo de usar um editor de linha de código e ganhar produtividade real. Vamos lá, fala chat...

Este repositório contém minha configuração pessoal do Neovim, utilizada diariamente como ambiente principal de desenvolvimento.

A proposta não é transformar o Neovim em uma IDE pesada, mas sim alcançar produtividade real, organização e previsibilidade, especialmente para quem migrou recentemente do VS Code e deseja manter agilidade sem abrir mão de controle e simplicidade.

Sistema principal: Linux (Debian Trixie)  
Terminal: Konsole  
Shell: ZSH  

---

## Filosofia da Configuração

- Uso diário como editor principal
- Configuração técnica, porém de caráter pessoal
- Modularização completa (separation of concerns)
- Prioridade para estabilidade e previsibilidade
- CoC utilizado como motor de autocomplete e LSP por maturidade
- Transparência visual adotada como recurso funcional
- Evitar excesso de abstrações e comportamentos implícitos

---

## Estrutura do Repositório

```text
nvim/
├── init.vim
├── coc-settings.json         # obsoleto, mantido só como ponteiro (ver seção CoC)
└── config/
    ├── plugins.vim
    ├── globalsets.vim
    ├── theme.vim
    ├── keymaps.vim
    ├── autocmd.vim
    ├── airline.vim
    ├── ale.vim
    ├── cocconfig.vim
    ├── coc-settings.json      # configuração real do CoC/LSP, fica aqui
    ├── telescope.vim
    ├── popup.vim
    └── identblankline.lua
```

---

## init.vim

O arquivo init.vim atua exclusivamente como ponto central de carregamento da configuração.

Ele não contém:
- opções globais
- mapeamentos de teclas
- configuração direta de plugins

Sua única responsabilidade é carregar os arquivos modulares localizados em config/, garantindo organização, legibilidade e facilidade de manutenção.

A ordem de carregamento respeita a seguinte hierarquia:
1. Plugins
2. Configurações globais (inclui a definição do `mapleader`, que precisa vir antes de qualquer mapeamento)
3. Tema
4. Mapeamentos de teclas
5. Autocomandos
6. Configurações específicas de plugins (airline, ALE, CoC, Telescope, indent-blankline)
7. Popup de atalhos (`popup.vim`), carregado por último

---

## CoC (autocomplete + LSP)

Arquivo: `cocconfig.vim`

O CoC é o motor central de LSP da config. Além dos mapeamentos padrão (`gd`, `gr`, `K`, `<leader>rn` etc.), ele define **onde procurar o `coc-settings.json`**:

```vim
let g:coc_config_home = expand('<sfile>:h')
```

Isso faz o CoC usar `config/coc-settings.json` em vez do padrão `~/.config/nvim/coc-settings.json`. O `coc-settings.json` que ainda existe na raiz do repositório é **obsoleto** — foi esvaziado e deixado só como um ponteiro comentado explicando a mudança, pode ser apagado quando quiser.

Extensões carregadas automaticamente via `g:coc_global_extensions` (equivalente a rodar `:CocInstall` em cada uma na primeira vez que o nvim abre):

| Extensão | Linguagem | Motor por trás |
|---|---|---|
| `coc-pyright` | Python | Pyright |
| `coc-rust-analyzer` | Rust | rust-analyzer |
| `coc-go` | Go | gopls |
| `coc-java` | Java | eclipse.jdt.ls |
| `coc-sh` | Shell/Bash | bash-language-server |
| `coc-json` | JSON | — |
| `coc-snippets` | (todas) | motor de snippets, usa `vim-snippets` |

COBOL não tem uma extensão CoC madura/oficial. O suporte a ele fica por conta do plugin `COBOL.vim` (syntax/indent/folding) somado ao linter customizado do ALE (ver seção ALE).

### `config/coc-settings.json`

Guarda ajustes finos por linguagem (inlay hints do Pyright e do rust-analyzer, `clippy` como check do Rust, `staticcheck` no gopls, `java.home` apontando pro JDK instalado, sinais de diagnóstico customizados etc.). Comentários `//` são permitidos nesse arquivo (formato JSONC).

---

## ALE (linting e formatação)

Arquivo: `ale.vim`

ALE cobre linting assíncrono e formatação ao salvar (`g:ale_fix_on_save = 1`) para as linguagens onde o LSP do CoC não é suficiente sozinho, ou onde faz sentido ter as duas coisas rodando:

| Linguagem | Linter | Fixer (ao salvar) |
|---|---|---|
| Python | `flake8`, `pylint` | — |
| Java | `checkstyle` | — |
| C / C++ | `gcc`/`clang`/`cppcheck`, `g++`/`clang`/`clangd`/`cppcheck` | — |
| Go | `govet` | `gofmt`, `goimports` |
| COBOL | `cobc` (linter customizado, ver abaixo) | — |
| Shell | `shellcheck` | `shfmt` |
| HTML / CSS / JS | `htmlhint` / `stylelint` / `eslint` | — |
| Rust | — (propositalmente) | `rustfmt` |
| Todas | — | `trim_whitespace` |

Rust não tem linter do ALE de propósito: o `coc-rust-analyzer` (LSP) já dá diagnóstico em tempo real, então rodar o ALE junto só duplicaria erros na tela. Só o `rustfmt` roda como fixer.

O linter de COBOL é customizado (`ale#linter#Define`), usa o compilador GnuCOBOL (`cobc -fsyntax-only -Wall`) pra checagem sintática sem gerar binário. O formato de erro do `cobc` varia um pouco entre versões do GnuCOBOL — se os erros não aparecerem certinho no seu ambiente, é só ajustar o `callback` dentro de `ale.vim`.

---

## Suporte a Linguagens

Linguagens com suporte "denso" (LSP completo via CoC + linting/formatação via ALE quando aplicável):

- **Python** — `coc-pyright` (tipagem, autocomplete, go-to-def) + `flake8`/`pylint` (ALE)
- **Rust** — `coc-rust-analyzer` (com `clippy` como check) + `rustfmt` no save
- **Go** — `coc-go`/gopls (com `staticcheck`) + `govet` + `gofmt`/`goimports` no save
- **Java** — `coc-java`/eclipse.jdt.ls (usa o `java.home` configurado em `coc-settings.json`) + `checkstyle`
- **Shell (bash/sh)** — `coc-sh`/bash-language-server + `shellcheck` + `shfmt` no save
- **COBOL** — syntax/indent/folding via plugin `COBOL.vim`, checagem sintática via ALE + `cobc` (GnuCOBOL)

### Dependências de sistema (fora do Neovim)

Nenhuma dessas é instalada pelo `:PlugInstall`/`:CocInstall` — precisam existir no sistema:

| Linguagem | Precisa ter no PATH |
|---|---|
| Python | `python3` (o Pyright roda via Node, não precisa de nada extra) |
| Rust | toolchain via `rustup`, componente `rustfmt` |
| Go | `go` (o `gopls` pode ser instalado de dentro do nvim com `:CocCommand go.install.gopls`) |
| Java | JDK 17+ (o `coc-java` baixa o eclipse.jdt.ls sozinho) |
| Shell | `shellcheck` e `shfmt` (pacotes do sistema/gerenciador de pacotes) |
| COBOL | `gnucobol`/`open-cobol` (fornece o `cobc`) |
| CoC (geral) | Node.js ≥ 18 |

---

## Plugins Principais

Gerenciador de plugins: vim-plug

Principais destaques:
- sonokai: tema principal
- vim-airline: statusline
- nerdtree: explorador de arquivos
- ale: linting assíncrono e formatação
- coc.nvim: autocomplete e suporte a LSP
- telescope.nvim: fuzzy finder
- indent-blankline.nvim: visualização de níveis de indentação
- vim-polyglot: suporte a múltiplas linguagens (syntax highlighting)
- COBOL.vim: suporte dedicado a COBOL (o polyglot não cobre essa linguagem)

Plugins específicos do Neovim são carregados de forma condicional.

---

## Configurações Globais

Arquivo: globalsets.vim

Inclui:
- definição do `mapleader` (espaço), usado por Telescope, CoC e pelo popup de atalhos
- numeração de linhas
- destaque da linha atual
- indentação com tabs (equivalente a 4 espaços)
- busca incremental e inteligente
- margem de rolagem (scroll offset)
- coluna de limite visual
- integração com clipboard do sistema
- suporte ao mouse
- comportamento consistente de splits
- codificação UTF-8
- `set hidden` — recomendação do próprio CoC, evita que buffers com alteração não salva travem a navegação via `gd`/`gr`/`CocList`

---

## Tema e Aparência

Tema utilizado: Sonokai (andromeda)

Características:
- suporte a true colors
- comentários em itálico
- destaque da palavra sob o cursor
- transparência habilitada

A transparência é utilizada de forma funcional, permitindo a visualização do conteúdo atrás do terminal, e não apenas como recurso estético.

---

## Keymaps

Arquivo: keymaps.vim

Principais atalhos:
- Navegação entre splits com Ctrl + hjkl
- Criação de splits com Alt + setas
- Abertura e foco no NERDTree
- Salvamento rápido com Ctrl + s
- Navegação entre abas
- Movimentação de linhas para cima e para baixo
- Seleção completa do buffer
- Reindentação global
- Abertura rápida de terminal horizontal
- `<leader>h` → abre o popup de ajuda paginado (5 páginas: arquivos, splits/edição, comandos clássicos do Vim, LSP/CoC, ALE/linguagens)

Os atalhos seguem uma lógica voltada à produtividade e à memória muscular. Todos os mapeamentos usam `noremap`/`nnoremap` (não-recursivos), pra evitar que outro plugin remapeando a mesma tecla de destino cause loop ou comportamento inesperado.

---

## Telescope

Atalhos principais:
- leader + ff: busca por arquivos
- leader + fg: busca por conteúdo
- leader + fb: buffers abertos
- leader + fh: documentação e ajuda

---

## Indent Blankline

Configuração híbrida utilizando Vimscript e Lua.

Inclui:
- caractere vertical para representação da indentação
- destaque visual customizado
- configuração específica para o ambiente Neovim

---

## Considerações Finais

Esta configuração reflete minha forma de trabalhar, pensar e organizar o ambiente de desenvolvimento.

Não se trata de uma configuração genérica nem voltada a atender todos os perfis, mas sim a oferecer um ambiente eficiente para quem busca:
- produtividade real
- controle
- clareza
- simplicidade bem estruturada

Sinta-se à vontade para adaptar, estudar ou reutilizar partes desta configuração.

---
