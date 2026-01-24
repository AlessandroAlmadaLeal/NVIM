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
├── coc-settings.json
└── config/
    ├── plugins.vim
    ├── globalsets.vim
    ├── theme.vim
    ├── keymaps.vim
    ├── autocmd.vim
    ├── airline.vim
    ├── ale.vim
    ├── cocconfig.vim
    ├── telescope.vim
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
2. Configurações globais
3. Tema
4. Mapeamentos de teclas
5. Autocomandos
6. Configurações específicas de plugins

---

## coc-settings.json

Arquivo propositalmente minimalista.

Não há definição manual de language servers nem sobrescritas agressivas de comportamento.  
Os LSPs são instalados sob demanda por meio de extensões do CoC.

Essa abordagem:
- reduz complexidade desnecessária
- mantém comportamento previsível
- facilita backup e portabilidade
- reforça o uso do CoC como engine, não como framework extensivamente configurado

---

## Plugins Principais

Gerenciador de plugins: vim-plug

Principais destaques:
- sonokai: tema principal
- vim-airline: statusline
- nerdtree: explorador de arquivos
- ale: linting assíncrono
- coc.nvim: autocomplete e suporte a LSP
- telescope.nvim: fuzzy finder
- indent-blankline.nvim: visualização de níveis de indentação
- vim-polyglot: suporte a múltiplas linguagens

Plugins específicos do Neovim são carregados de forma condicional.

---

## Configurações Globais

Arquivo: globalsets.vim

Inclui:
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

Os atalhos seguem uma lógica voltada à produtividade e à memória muscular.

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
