#!/usr/bin/env bash
# Monta (ou refaz) a pasta ./praticar para os exercícios da aula de Linux.
# É idempotente: pode rodar quantas vezes quiser — sempre recomeça do zero.
#
#   bash preparar.sh
#
set -eu
cd "$(dirname "$0")"

# Começa limpo
rm -rf praticar
mkdir -p praticar/documentos praticar/fotos praticar/projetos/site \
         praticar/projetos/script praticar/logs

cd praticar

# --- arquivos de texto soltos ---
cat > notas.md <<'EOF'
# Minhas notas

- comprar pão
- estudar Linux
- terminar a aula

TODO: editar este arquivo com o vim.
EOF

cat > lista_compras.txt <<'EOF'
arroz
feijão
café
pão
leite
EOF

cat > poema.txt <<'EOF'
No meio do caminho tinha uma pedra
tinha uma pedra no meio do caminho
tinha uma pedra
no meio do caminho tinha uma pedra.

(Carlos Drummond de Andrade)
EOF

cat > orcamento.csv <<'EOF'
item,valor
aluguel,1200
mercado,650
transporte,300
internet,120
EOF

# --- documentos/ ---
cat > documentos/carta.txt <<'EOF'
Prezado leitor,

Esta é uma carta de exemplo para praticar copiar e mover arquivos.

Abraço.
EOF

cat > documentos/curriculo.txt <<'EOF'
Nome: Fulano de Tal
Cargo: Pessoa que está aprendendo Linux
Habilidades: cat, ls, cd, grep
EOF

cat > documentos/rascunho.txt <<'EOF'
rascunho que depois vamos apagar
EOF

# --- projetos/ ---
cat > projetos/site/index.html <<'EOF'
<!doctype html>
<h1>Olá, mundo!</h1>
<p>Página de exemplo.</p>
EOF

cat > projetos/site/style.css <<'EOF'
body { font-family: sans-serif; }
EOF

# Um script SEM permissão de execução de propósito (o aluno dá chmod +x).
cat > projetos/script/ola.sh <<'EOF'
#!/usr/bin/env bash
echo "Olá! Este script rodou porque você deu chmod +x nele."
EOF

# --- logs/ (para praticar head/tail/grep) ---
cat > logs/app.log <<'EOF'
2026-12-01 09:00:01 INFO   aplicação iniciada
2026-12-01 09:00:02 INFO   conectado ao banco
2026-12-01 09:03:10 ERRO   falha ao salvar o pedido 1234
2026-12-01 09:05:00 INFO   usuário ana entrou
2026-12-01 09:07:42 ERRO   tempo esgotado no pagamento
2026-12-01 09:09:15 INFO   usuário bia entrou
2026-12-01 09:10:30 ERRO   conexão recusada pelo serviço de e-mail
2026-12-01 09:12:00 INFO   relatório gerado
EOF

cat > logs/acesso.log <<'EOF'
200 GET /
200 GET /sobre
404 GET /pagina-que-nao-existe
200 GET /contato
500 POST /pedido
EOF

echo "Pronto! A pasta 'praticar' foi criada em: $(pwd)"
echo "Entre nela com:  cd praticar"
