# Versão vulnerável: IDOR (acesso por id na URL) (A01)

⚠️ **Código inseguro de propósito.** Rode só na sua máquina, nunca na internet.

**A falha.** `/contador/<id>` devolve o contador de qualquer usuário, sem checar o dono.

**Subir:**

```bash
cp .env.example .env          # Windows: copy .env.example .env
docker compose up -d --build
# abra http://localhost:8000  (cadastre-se e entre)
```

**Explorar (resumo).** Abra `http://localhost:8000/contador/1`, `/2`, `/3`... e veja o de todo mundo.

**Derrubar:**

```bash
docker compose down -v
```

📖 O roteiro completo desta falha — o que é, como explorar passo a passo e **como corrigir** — está no
[README da aula](../../README.md#05--idor-acesso-por-id-na-url-a01). A correção é o app seguro da
[aula 05](../../../05_flask_postgres/projeto_completo/).
