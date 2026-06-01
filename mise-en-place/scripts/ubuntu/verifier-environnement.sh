#!/usr/bin/env bash
# Ce script vérifie les outils installés.

set -u
echo "Utilisateur : $USER"
echo "Dossier actuel : $(pwd)"
echo

check_cmd() {
  local cmd="$1"
  if command -v "$cmd" >/dev/null 2>&1; then
    echo "[OK] $cmd est disponible."
    "$cmd" --version 2>/dev/null | head -n 1 || true
  else
    echo "$cmd n'est pas disponible."
  fi
  echo
}

check_cmd git
check_cmd docker

if command -v docker >/dev/null 2>&1; then
  echo "Vérification Docker Compose :"
  docker compose version || echo "Docker Compose ne répond pas."
  echo
  echo "Test hello-world :"
  docker run --rm hello-world || echo "Vérifiez les droits Docker ou reconnectez-vous après ajout au groupe docker."
else
  echo "Docker Engine et Docker Compose doivent être installés."
fi
