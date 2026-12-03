# Versão vulnerável: Mass assignment (A04/A08)

⚠️ **Código inseguro de propósito.** Rode só na sua máquina, nunca na internet.

**A falha.** O cadastro copia campos do formulário direto para o modelo (inclui `contador`/`is_admin`).

**Subir:**

```bash
cp .env.example .env          # Windows: copy .env.example .env
docker compose up -d --build
# abra http://localhost:8000  (cadastre-se e entre)
```

**Explorar (resumo).** No POST do cadastro, mande também `is_admin=on` e `contador=99999`.

**Derrubar:**

```bash
docker compose down -v
```

📖 O roteiro completo desta falha — o que é, como explorar passo a passo e **como corrigir** — está no
[README da aula](../../README.md#08--mass-assignment-a04a08). A correção é o app seguro da
[aula 05](../../../05_flask_postgres/projeto_completo/).
