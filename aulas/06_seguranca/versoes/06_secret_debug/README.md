# Versão vulnerável: SECRET_KEY previsível + debug (A05)

⚠️ **Código inseguro de propósito.** Rode só na sua máquina, nunca na internet.

**A falha.** A `SECRET_KEY` é fixa (`"dev"`) no código e o servidor roda com `debug=True`.

**Subir:**

```bash
cp .env.example .env          # Windows: copy .env.example .env
docker compose up -d --build
# abra http://localhost:8000  (cadastre-se e entre)
```

**Explorar (resumo).** `flask-unsign --sign --cookie "{'_user_id': '1'}" --secret 'dev'`; e abra `/boom` para o debugger.

**Derrubar:**

```bash
docker compose down -v
```

📖 O roteiro completo desta falha — o que é, como explorar passo a passo e **como corrigir** — está no
[README da aula](../../README.md#06--secret_key-previsível--debug-ligado-a05). A correção é o app seguro da
[aula 05](../../../05_flask_postgres/projeto_completo/).
