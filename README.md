# Curso: IA, dados e infraestrutura — da legislação de Teófilo Otoni ao Docker

Este repositório reúne **aulas de 2 horas**, para iniciantes, que giram em torno de um projeto
real: um **agente de IA que responde perguntas sobre as leis do município de Teófilo Otoni/MG**,
citando a fonte. Em volta dele, aulas de apoio ensinam a infraestrutura e as ferramentas que o
projeto usa — Docker, Linux, Flask, automação — cada uma numa pasta própria, com o seu `README.md`.

Tudo funciona em **Windows e Mac**.

## Índice das aulas

As aulas são numeradas **por ordem de criação** (não de dificuldade — veja o caminho sugerido
abaixo). Cada pasta é autossuficiente.

| Nº | Aula | O que se aprende | Precisa de |
|---:|---|---|---|
| 01 | [🏛️ Agente de leis](aulas/01_agente_leis/) | **Python + LangChain + Weaviate**: coleta, parsing, chunking, schema, busca híbrida, tools, agente e memória. Em nuvem (Colab + Gemini) ou local (Docker + OpenAI/Cohere) | navegador (nuvem) **ou** Docker + Python (local) |
| 02 | [🔀 Versão n8n (sem código)](aulas/02_n8n/) | O mesmo agente montado com **nós visuais no n8n**: um workflow de ingestão e outro com o agente, Weaviate + n8n no Docker | Docker, chave da OpenAI |
| 03 | [🐳 Docker do zero](aulas/03_docker/) | imagens, contêineres, portas, volumes, `Dockerfile`, redes, Docker Compose e o SDK de Python | Docker Desktop |
| 04 | [🤖 Automação com Python](aulas/04_automacao/) | Selenium, esperas, testes com pytest e Page Object; mouse e teclado com `pyautogui`; janelas com `pywinauto` (Windows) e AppleScript (Mac) | um navegador |
| 05 | [🧱 Flask + Postgres + Git](aulas/05_flask_postgres/) | criar um projeto, git e GitHub, `Dockerfile`, Docker Compose com Postgres, login com Flask-Login/Flask-WTF, gunicorn — em 7 passos | Git, conta no GitHub, Docker Desktop |
| 06 | [🛡️ Segurança web](aulas/06_seguranca/) | vulnerabilidades conhecidas (OWASP) **em cima do app da aula 05**: SQL injection, XSS, CSRF, senhas, IDOR, `SECRET_KEY`/debug, SSTI, mass assignment — como explorar e como corrigir | Docker Desktop (feita a aula 05 antes) |
| 07 | [🐧 Linux no terminal](aulas/07_linux/) | comandos de shell: navegar, ler, criar, editar com `vim`, copiar, mover, apagar e buscar arquivos | WSL (Windows) ou Terminal (Mac) |

> Índice detalhado, com a preparação de cada aula, em [`aulas/README.md`](aulas/README.md).

## Caminho sugerido

A numeração é cronológica; para **aprender do zero**, uma ordem que funciona bem é:

1. **[🐧 Linux](aulas/07_linux/)** e **[🐳 Docker](aulas/03_docker/)** — o terminal e os contêineres que todo o resto usa.
2. **[🧱 Flask + Postgres](aulas/05_flask_postgres/)** — construir e empacotar um app de verdade.
3. **[🛡️ Segurança](aulas/06_seguranca/)** — quebrar e consertar esse mesmo app.
4. **[🏛️ Agente de leis](aulas/01_agente_leis/)** (o coração do curso) e a sua **[🔀 versão n8n](aulas/02_n8n/)**.

A **[🤖 Automação](aulas/04_automacao/)** é independente e pode entrar quando quiser.

## Como começar

O curso principal é a **[aula 01 — Agente de leis](aulas/01_agente_leis/)**. Para uma turma, a
versão **nuvem** (Google Colab) é a mais simples: ninguém instala nada.

[![Abrir no Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/dudanogueira/teofiloAI/blob/main/aulas/01_agente_leis/curso_agente_leis_teofilo_otoni.ipynb)
