# Aulas

Mini cursos de **2 horas**, para iniciantes. Cada aula está numa pasta própria, numerada **por
ordem de criação**, com o seu `README.md` de preparação e roteiro. Tudo funciona em
**Windows e Mac**.

Algumas aulas são **notebooks Jupyter** (01 a 04) e outras são feitas **no terminal**, seguindo o
roteiro do `README.md` (05 a 07).

| Nº | Aula | Formato | O que se aprende | Precisa de |
|---:|---|---|---|---|
| 01 | [🏛️ Agente de leis](01_agente_leis/) | notebook | **Python + LangChain + Weaviate**: coleta, parsing, chunking, schema, busca híbrida, tools, agente e memória. Em nuvem (Colab + Gemini) ou local (Docker + OpenAI/Cohere) | navegador (nuvem) **ou** Docker + Python (local) |
| 02 | [🔀 Versão n8n (sem código)](02_n8n/) | Docker | o mesmo agente com **nós visuais no n8n**: ingestão e agente, Weaviate + n8n no Docker | Docker, chave da OpenAI |
| 03 | [🐳 Docker do zero](03_docker/) | notebook | imagens, contêineres, portas, volumes, `Dockerfile`, redes, Docker Compose e o SDK de Python | Docker Desktop |
| 04 | [🤖 Automação com Python](04_automacao/) | notebook | Selenium, esperas, testes com pytest e Page Object; mouse e teclado com `pyautogui`; janelas com `pywinauto` (Windows) e AppleScript (Mac) | um navegador |
| 05 | [🧱 Flask + Postgres + Git](05_flask_postgres/) | terminal | criar um projeto, git e GitHub (`commit`, `push`, tag), `Dockerfile`, Docker Compose com Postgres, login com Flask-Login/Flask-WTF, gunicorn — em 7 passos, um commit por passo | Git, conta no GitHub, Docker Desktop |
| 06 | [🛡️ Segurança web](06_seguranca/) | terminal | vulnerabilidades conhecidas (OWASP) **em cima do app da aula 05**: SQL injection, XSS, CSRF, senhas, IDOR, `SECRET_KEY`/debug, SSTI, mass assignment — explorar e corrigir | Docker Desktop (feita a aula 05 antes) |
| 07 | [🐧 Linux no terminal](07_linux/) | terminal | comandos de shell: navegar, ler, criar, editar com `vim`, copiar, mover, apagar e buscar arquivos | WSL (Windows) ou Terminal (Mac) |

A aula [🐳 Docker do zero](03_docker/) é uma boa preparação para a [versão local](01_agente_leis/curso_agente_leis_local_docker.ipynb)
e a [versão n8n](02_n8n/) do curso principal, que sobem o Weaviate num contêiner.

## Como abrir um notebook (aulas 01, 03 e 04)

```bash
cd aulas/03_docker                   # ou 04_automacao, 01_agente_leis
python -m venv .venv
.venv\Scripts\activate               # Windows (PowerShell ou cmd)
source .venv/bin/activate            # Mac
pip install -r requirements.txt
jupyter notebook                     # ou abra o .ipynb no VS Code
```

> ⚠️ Abra o Jupyter **de dentro da pasta da aula**: os notebooks procuram os arquivos de
> exemplo a partir da pasta atual. No VS Code isso já acontece sozinho.

As aulas **no terminal** (05, 06, 07) não usam Jupyter: basta seguir o `README.md` de cada uma.
