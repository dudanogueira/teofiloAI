# Versão vulnerável: SSTI (A03)

⚠️ **Código inseguro de propósito.** Rode só na sua máquina, nunca na internet.

**A falha.** `/ola` monta o template com `render_template_string` e o texto da URL.

**Subir:**

```bash
cp .env.example .env          # Windows: copy .env.example .env
docker compose up -d --build
# abra http://localhost:8000  (cadastre-se e entre)
```

**Explorar (resumo).** `curl -g 'http://localhost:8000/ola?nome={{7*7}}'` responde `Olá, 49!` (o `-g` evita que o curl engula as chaves).

**Derrubar:**

```bash
docker compose down -v
```

📖 O roteiro completo desta falha — o que é, como explorar passo a passo e **como corrigir** — está no
[README da aula](../../README.md#07--ssti-template-com-dado-do-usuário-a03). A correção é o app seguro da
[aula 05](../../../05_flask_postgres/projeto_completo/).
