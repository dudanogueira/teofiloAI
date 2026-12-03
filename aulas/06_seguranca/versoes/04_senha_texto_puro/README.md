# Versão vulnerável: Senha em texto puro (A02)

⚠️ **Código inseguro de propósito.** Rode só na sua máquina, nunca na internet.

**A falha.** `definir_senha()` guarda a senha sem hash.

**Subir:**

```bash
cp .env.example .env          # Windows: copy .env.example .env
docker compose up -d --build
# abra http://localhost:8000  (cadastre-se e entre)
```

**Explorar (resumo).** `docker compose exec db psql -U contador -c "select nome, senha_hash from usuarios"`.

**Derrubar:**

```bash
docker compose down -v
```

📖 O roteiro completo desta falha — o que é, como explorar passo a passo e **como corrigir** — está no
[README da aula](../../README.md#04--senha-em-texto-puro-a02). A correção é o app seguro da
[aula 05](../../../05_flask_postgres/projeto_completo/).
