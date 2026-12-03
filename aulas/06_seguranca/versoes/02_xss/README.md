# Versão vulnerável: XSS armazenado (A03)

⚠️ **Código inseguro de propósito.** Rode só na sua máquina, nunca na internet.

**A falha.** O nome de exibição aparece no `/mural` com `| safe`, então HTML/JS do usuário é executado.

**Subir:**

```bash
cp .env.example .env          # Windows: copy .env.example .env
docker compose up -d --build
# abra http://localhost:8000  (cadastre-se e entre)
```

**Explorar (resumo).** Em **Perfil**, salve `<img src=x onerror="alert(document.cookie)">` e abra `/mural`.

**Derrubar:**

```bash
docker compose down -v
```

📖 O roteiro completo desta falha — o que é, como explorar passo a passo e **como corrigir** — está no
[README da aula](../../README.md#02--xss-armazenado-a03). A correção é o app seguro da
[aula 05](../../../05_flask_postgres/projeto_completo/).
