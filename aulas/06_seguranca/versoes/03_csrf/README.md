# Versão vulnerável: CSRF (A01)

⚠️ **Código inseguro de propósito.** Rode só na sua máquina, nunca na internet.

**A falha.** A proteção CSRF foi desligada e `/incrementar` aceita GET.

**Subir:**

```bash
cp .env.example .env          # Windows: copy .env.example .env
docker compose up -d --build
# abra http://localhost:8000  (cadastre-se e entre)
```

**Explorar (resumo).** Abra um HTML com `<img src="http://localhost:8000/incrementar">` no mesmo navegador logado.

**Derrubar:**

```bash
docker compose down -v
```

📖 O roteiro completo desta falha — o que é, como explorar passo a passo e **como corrigir** — está no
[README da aula](../../README.md#03--csrf-a01). A correção é o app seguro da
[aula 05](../../../05_flask_postgres/projeto_completo/).
