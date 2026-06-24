#!/usr/bin/env bash
set -euo pipefail

echo "=== Déploiement simulé — TrustiPro API ===" | tee deploy.log
echo "Date : $(date -u +"%Y-%m-%dT%H:%M:%SZ")" | tee -a deploy.log
echo "Commit : ${GITHUB_SHA:-local}" | tee -a deploy.log
echo "" | tee -a deploy.log

echo "[1/4] Connexion au serveur de recette (simulation)" | tee -a deploy.log
echo "  ssh deploy@vps-recette.trustipro.fake" | tee -a deploy.log

echo "[2/4] Récupération de la dernière image (simulation)" | tee -a deploy.log
echo "  docker pull trustipro-api:${GITHUB_SHA:-local}" | tee -a deploy.log

echo "[3/4] Redémarrage des conteneurs (simulation)" | tee -a deploy.log
echo "  docker compose down" | tee -a deploy.log
echo "  docker compose up -d" | tee -a deploy.log

echo "[4/4] Vérification post-déploiement (simulation)" | tee -a deploy.log
echo "  curl -f http://vps-recette.trustipro.fake/health" | tee -a deploy.log

echo "" | tee -a deploy.log
echo "Déploiement simulé terminé avec succès." | tee -a deploy.log