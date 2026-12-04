#!/usr/bin/env bash
# Pone tu nombre/email de Git como autor de todos los commits, actualiza los
# identificadores de commit citados en el plan y sube el proyecto a GitHub.
# Uso:  bash tool/subir_a_github.sh https://github.com/USUARIO/REPO.git
set -e
URL="$1"
[ -z "$URL" ] && { echo "Uso: bash tool/subir_a_github.sh URL_DEL_REPO"; exit 1; }
cd "$(dirname "$0")/.."

git config --unset user.name  2>/dev/null || true
git config --unset user.email 2>/dev/null || true
if [ -z "$(git config user.name)" ] || [ -z "$(git config user.email)" ]; then
  echo "Falta tu identidad de Git. Ejecuta primero:"
  echo '  git config --global user.name "Tu Nombre"'
  echo '  git config --global user.email "tu_email_de_github@ejemplo.com"'
  exit 1
fi
echo "Autor de los commits: $(git config user.name) <$(git config user.email)>"

# Guardar los hash antiguos por mensaje
git log --format='%h %s' > /tmp/rpg_hash_antes.txt
# Reescribir el autor de todos los commits
git -c core.editor=true rebase --root --exec 'git commit --amend --no-edit --reset-author -q' -q
git log --format='%h %s' > /tmp/rpg_hash_despues.txt

# Sustituir en el plan los hash antiguos por los nuevos
python3 - <<'PY'
antes = dict(l.split(' ', 1)[::-1] for l in open('/tmp/rpg_hash_antes.txt').read().splitlines())
despues = dict(l.split(' ', 1)[::-1] for l in open('/tmp/rpg_hash_despues.txt').read().splitlines())
p = 'docs/PLAN_DE_PRUEBAS.md'
s = open(p, encoding='utf-8').read()
for msg, viejo in antes.items():
    nuevo = despues.get(msg)
    if nuevo:
        s = s.replace(viejo, nuevo)
open(p, 'w', encoding='utf-8').write(s)
PY
if ! git diff --quiet; then
  git add docs/PLAN_DE_PRUEBAS.md
  git commit -q -m "Actualizar identificadores de commit en el plan de pruebas"
fi
git log --oneline

git remote remove origin 2>/dev/null || true
git remote add origin "$URL"
git push -u origin main
echo "Subido a $URL"
