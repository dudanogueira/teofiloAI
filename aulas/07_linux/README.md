# 🐧 Linux no terminal

Aula de **2 horas** para iniciantes: os comandos de shell que você mais vai usar — navegar entre
pastas, ler, criar, editar (com o **vim**), copiar, mover, apagar e **buscar** arquivos. É a base
para quase todas as outras aulas (Docker, Flask, o agente de leis): todas vivem no terminal.

Você pratica numa pasta de brinquedo (`praticar/`), gerada por um script, que pode refazer do zero
quando quiser.

## Preparação (faça antes da aula)

Você precisa de um terminal com **bash** (ou zsh) e os utilitários do Linux/Unix.

| | Como abrir |
|---|---|
| 🪟 **Windows** | Instale o **WSL** (Linux dentro do Windows): no PowerShell **como administrador**, rode `wsl --install` e reinicie. Abra **"Ubuntu"** no menu Iniciar. Os comandos desta aula são os do Ubuntu. |
| 🍎 **Mac** | Abra o **Terminal** (Spotlight → "Terminal"). Já vem com tudo. |

> ℹ️ O Mac é um Unix "primo" do Linux: os comandos do dia a dia (`ls`, `cd`, `cat`, `cp`, `mv`,
> `mkdir`, `rm`, `vim`) são **iguais**. Uns poucos, como `find` e `grep`, têm opções a mais no Linux
> (GNU) do que no Mac (BSD). Onde isso aparece, a aula avisa. Se quiser o **mesmo** Linux da turma no
> Mac, dá para fazer tudo dentro de um contêiner: `docker run -it --rm -v "$PWD":/trabalho -w /trabalho ubuntu bash`.

## Como usar esta aula

Baixe/clone o repositório, entre nesta pasta e gere a pasta de prática:

```bash
cd aulas/07_linux
bash preparar.sh      # cria a pasta praticar/
cd praticar
```

> 🔄 **Errou feio e quer recomeçar?** Volte uma pasta (`cd ..`) e rode `bash preparar.sh` de novo:
> ele apaga a `praticar/` e cria tudo outra vez.

A `praticar/` tem este formato:

```
praticar/
├── notas.md  lista_compras.txt  poema.txt  orcamento.csv
├── documentos/   (carta.txt, curriculo.txt, rascunho.txt)
├── fotos/        (vazia)
├── projetos/
│   ├── site/     (index.html, style.css)
│   └── script/   (ola.sh)
└── logs/         (app.log, acesso.log)
```

## Roteiro

| Parte | Assunto | Tempo |
|---|---|---|
| 1 | Onde estou? `pwd`, `ls`, `cd`, Tab, `clear`, `history` | 15 min |
| 2 | Ler arquivos: `cat`, `less`, `head`, `tail`, `wc` | 15 min |
| 3 | Criar pastas e arquivos: `mkdir`, `touch`, `>` e `>>` | 15 min |
| 4 | Editar com o **vim** | 20 min |
| 5 | Copiar, mover, renomear, apagar: `cp`, `mv`, `rm`, `rmdir` | 20 min |
| 6 | Buscar: `find`, `grep` e canos (`|`) | 20 min |
| 7 | Extras úteis: `man`, `chmod +x`, curingas `*`/`?` | 10 min |
| 8 | Colinha de comandos | 5 min |

Dica geral: aperte **Tab** para o terminal completar nomes de arquivo, e **seta para cima** para
repetir um comando anterior.

---

## Parte 1 — Onde estou? (15 min)

- `pwd` — *print working directory*: mostra em que pasta você está.
- `ls` — lista o que tem na pasta. Variações: `ls -l` (detalhes), `ls -a` (mostra ocultos, que
  começam com `.`), `ls -lh` (tamanhos "humanos": KB, MB).
- `cd pasta` — entra na pasta. `cd ..` sobe uma; `cd ~` vai para a sua casa; `cd -` volta para a
  anterior.
- `clear` (ou `Ctrl+L`) — limpa a tela. `history` — lista os comandos que você já deu.

```bash
pwd
ls
ls -la
cd documentos
pwd
cd ..
```

🎯 **Exercício:** entre em `projetos/site`, confirme com `pwd` que você está lá, liste os arquivos e
volte para a `praticar` com um único comando.

<details><summary>Solução</summary>

```bash
cd projetos/site
pwd
ls
cd ../..
```
</details>

---

## Parte 2 — Ler arquivos (15 min)

- `cat arquivo` — joga o conteúdo inteiro na tela (bom para arquivos pequenos).
- `less arquivo` — abre para **navegar**: setas para rolar, `/palavra` para buscar, `q` para sair.
- `head arquivo` — as primeiras 10 linhas; `head -n 3` as 3 primeiras.
- `tail arquivo` — as últimas 10 linhas; `tail -n 3` as 3 últimas; `tail -f` acompanha um arquivo
  que cresce (ótimo para logs — saia com `Ctrl+C`).
- `wc arquivo` — conta linhas, palavras e caracteres; `wc -l` só as linhas.

```bash
cat lista_compras.txt
less poema.txt          # navegue e saia com q
head -n 3 logs/app.log
tail -n 2 logs/app.log
wc -l logs/app.log
```

🎯 **Exercício:** quantas linhas tem o `poema.txt`? E qual é a **última** linha do `logs/acesso.log`?

<details><summary>Solução</summary>

```bash
wc -l poema.txt
tail -n 1 logs/acesso.log
```
</details>

---

## Parte 3 — Criar pastas e arquivos (15 min)

- `mkdir nome` — cria uma pasta. `mkdir -p a/b/c` cria a árvore inteira de uma vez.
- `touch arquivo` — cria um arquivo vazio (ou atualiza a data de um que já existe).
- `>` e `>>` — mandam a saída de um comando para um arquivo. `>` **substitui** o conteúdo; `>>`
  **acrescenta** no fim.

```bash
mkdir backup
touch backup/vazio.txt
echo "primeira linha" > backup/anotacoes.txt    # cria/substitui
echo "segunda linha"  >> backup/anotacoes.txt    # acrescenta
cat backup/anotacoes.txt
```

> ⚠️ `>` apaga o que havia no arquivo sem perguntar. Quando quiser **adicionar**, use `>>`.

🎯 **Exercício:** crie a pasta `praticar/entregas/2026` de uma vez só e, dentro dela, um arquivo
`leia-me.txt` com a linha `entregas de 2026`.

<details><summary>Solução</summary>

```bash
mkdir -p entregas/2026
echo "entregas de 2026" > entregas/2026/leia-me.txt
cat entregas/2026/leia-me.txt
```
</details>

---

## Parte 4 — Editar com o vim (20 min)

O **vim** é um editor de texto que está em praticamente todo servidor Linux. Ele tem **modos**, e é
por isso que assusta no começo — mas o básico são poucos comandos.

Abra o arquivo de notas:

```bash
vim notas.md
```

- Você começa no **modo normal** (os comandos, não digita texto ainda).
- Aperte **`i`** para entrar no **modo de inserção** (aí sim você digita normalmente).
- Aperte **`Esc`** para voltar ao modo normal.
- No modo normal:
  - **`:w`** salva (*write*).
  - **`:q`** sai (*quit*). **`:wq`** salva e sai. **`:q!`** sai **sem** salvar (descarta tudo).
  - **`u`** desfaz a última mudança.
  - **`/palavra`** busca; `n` vai para a próxima ocorrência.
  - **`G`** vai para o fim do arquivo; **`gg`** para o começo.

> 😅 **Travou e não sai?** Aperte `Esc` e digite `:q!` e Enter. Isso sai de quase qualquer situação.
> Prefere algo mais simples? O `nano arquivo` mostra os atalhos na tela (`Ctrl+O` salva, `Ctrl+X` sai).

🎯 **Exercício:** no `notas.md`, entre no modo de inserção, troque a linha do `TODO:` por
`FEITO: editei com o vim`, salve e saia. Confira com `cat notas.md`.

<details><summary>Passo a passo</summary>

1. `vim notas.md`
2. Vá até a linha do `TODO` (setas), posicione e aperte `i`.
3. Apague o texto antigo e digite o novo.
4. `Esc`, depois `:wq` e Enter.
5. `cat notas.md`
</details>

---

## Parte 5 — Copiar, mover, renomear, apagar (20 min)

- `cp origem destino` — copia. `cp -r` copia uma **pasta** inteira (com o que tem dentro).
- `mv origem destino` — **move**. Se o destino for um nome novo na mesma pasta, ele **renomeia**.
- `rm arquivo` — apaga um arquivo. `rm -r pasta` apaga uma pasta e tudo dentro.
- `rmdir pasta` — apaga uma pasta **vazia**.

```bash
cp documentos/carta.txt documentos/carta-copia.txt    # copiar
mv documentos/carta-copia.txt fotos/                   # mover para outra pasta
mv fotos/carta-copia.txt fotos/carta2.txt              # renomear
rm documentos/rascunho.txt                             # apagar um arquivo
cp -r projetos backup-projetos                         # copiar uma pasta inteira
```

> 🚨 **Cuidado com o `rm`.** Ele **não** manda para a lixeira: apagou, foi. E `rm -rf` apaga uma
> pasta inteira sem perguntar. Confira sempre o caminho antes de apertar Enter — principalmente se
> for algo como `rm -rf /` ou `rm -rf ~`.

🎯 **Exercício:** copie `lista_compras.txt` para dentro de `documentos/` com o nome `compras.txt`,
depois mova o `orcamento.csv` para dentro de `documentos/` também. Liste a `documentos/` no fim.

<details><summary>Solução</summary>

```bash
cp lista_compras.txt documentos/compras.txt
mv orcamento.csv documentos/
ls documentos
```
</details>

---

## Parte 6 — Buscar (20 min)

Procurar **arquivos** pelo nome/tipo é com o `find`; procurar **texto dentro** dos arquivos é com o
`grep`.

**`find`** — varre a partir de uma pasta (`.` é a pasta atual):

```bash
find . -name "*.log"         # todos os arquivos terminados em .log
find . -type d               # só as pastas
find . -type f -name "*.txt" # só arquivos .txt
```

> 🍎 No Mac o `find . -size +1k` usa `k`, `M`...; no Linux (GNU) também. Já `find . -size +1c`
> (bytes) funciona nos dois. É um dos poucos pontos em que as opções diferem.

**`grep`** — acha linhas que contêm um texto:

```bash
grep ERRO logs/app.log       # linhas com ERRO
grep -i erro logs/app.log    # -i ignora maiúsc/minúsc
grep -n ERRO logs/app.log    # -n mostra o número da linha
grep -c ERRO logs/app.log    # -c conta quantas linhas
grep -r ana .                # -r procura em todos os arquivos, recursivo
```

**Canos (`|`)** ligam um comando ao outro — a saída de um vira a entrada do seguinte:

```bash
cat logs/app.log | grep ERRO | wc -l     # quantas linhas de ERRO existem
ls documentos | grep txt                 # só os nomes com "txt"
```

🎯 **Exercício:** quantas linhas do `logs/app.log` contêm `ERRO`? E encontre, a partir da
`praticar/`, todos os arquivos cujo nome termina em `.sh`.

<details><summary>Solução</summary>

```bash
grep -c ERRO logs/app.log         # (ou: cat logs/app.log | grep ERRO | wc -l)
find . -name "*.sh"
```
</details>

---

## Parte 7 — Extras úteis (10 min)

- `man comando` — o **manual** do comando (saia com `q`). Quase todo comando também aceita
  `--help`, ex.: `ls --help`.
- **Permissão de execução.** Um script só roda se tiver permissão. `chmod +x` dá essa permissão;
  depois você roda com `./`:

  ```bash
  cat projetos/script/ola.sh     # veja o que ele faz
  ./projetos/script/ola.sh       # erro: permissão negada
  chmod +x projetos/script/ola.sh
  ./projetos/script/ola.sh       # agora roda
  ```

- **Curingas** (o shell expande antes de rodar): `*` combina com qualquer coisa, `?` com um
  caractere. `ls *.txt` lista os `.txt`; `rm backup/*` apaga tudo dentro de `backup/`.

🎯 **Exercício:** dê permissão de execução ao `ola.sh` (se ainda não deu) e rode-o. Depois use um
curinga para listar, de uma vez, todos os arquivos `.txt` e `.md` da pasta atual.

<details><summary>Solução</summary>

```bash
chmod +x projetos/script/ola.sh
./projetos/script/ola.sh
ls *.txt *.md
```
</details>

---

## Parte 8 — Colinha de comandos

| Comando | O que faz |
|---|---|
| `pwd` | mostra a pasta atual |
| `ls` / `ls -la` | lista arquivos / com detalhes e ocultos |
| `cd pasta` / `cd ..` / `cd ~` | entra / sobe / vai para a sua casa |
| `cat` / `less` | mostra tudo / navega um arquivo (saia com `q`) |
| `head` / `tail` / `tail -f` | começo / fim / acompanha o fim |
| `wc -l` | conta linhas |
| `mkdir -p` / `touch` | cria pasta(s) / cria arquivo vazio |
| `>` / `>>` | grava (substitui) / acrescenta no fim |
| `cp` / `cp -r` | copia arquivo / pasta |
| `mv` | move **ou** renomeia |
| `rm` / `rm -r` / `rmdir` | apaga arquivo / pasta / pasta vazia |
| `find . -name "*.x"` | acha arquivos pelo nome |
| `grep texto arquivo` | acha o texto dentro do arquivo |
| `comando1 \| comando2` | liga a saída de um à entrada do outro |
| `chmod +x` + `./script` | torna executável e roda |
| `man comando` / `comando --help` | ajuda |

> **vim em 6 teclas:** `i` escreve · `Esc` para de escrever · `:w` salva · `:q` sai · `:wq` salva e
> sai · `:q!` sai sem salvar.

## Problemas comuns

| Sintoma | Causa e solução |
|---|---|
| `command not found` (Windows) | Você está no PowerShell/cmd, não no Linux. Abra o **Ubuntu** (WSL). |
| `No such file or directory` | O nome/caminho está errado. `ls` para ver o que existe e **Tab** para completar. |
| `Permission denied` ao rodar um script | Falta `chmod +x no-script` (veja a Parte 7). |
| Entrei no vim e não consigo sair | `Esc`, depois `:q!` e Enter. |
| `rm` apagou algo sem querer | Não há lixeira no terminal. Rode `bash preparar.sh` (uma pasta acima) para refazer a `praticar/`. |
| `praticar/` ficou bagunçada | Volte com `cd ..` e rode `bash preparar.sh` de novo: ela é recriada do zero. |
