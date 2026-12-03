# Versão vulnerável: SQL Injection no login (A03)

⚠️ **Código inseguro de propósito.** Rode só na sua máquina, nunca na internet.

**A falha.** O `/login` monta a query colando o nome digitado dentro do SQL.

**Subir:**

```bash
cp .env.example .env          # Windows: copy .env.example .env
docker compose up -d --build
# abra http://localhost:8000  (cadastre-se e entre)
```

**Explorar (resumo).** No campo **Usuário** do login, digite `' OR '1'='1' --` e qualquer senha.

**Derrubar:**

```bash
docker compose down -v
```

📖 O roteiro completo desta falha — o que é, como explorar passo a passo e **como corrigir** — está no
[README da aula](../../README.md#01--sql-injection-no-login-a03). A correção é o app seguro da
[aula 05](../../../05_flask_postgres/projeto_completo/).
