# Étape « builder » : installe toutes les dépendances, y compris les
# devDependencies (Jest, ESLint, Supertest). Cette étape sert de base au
# service "app" du docker-compose.yml, utilisé en développement local et
# pour exécuter les tests en CI (docker compose run --rm app npm test).
#
# Image de base : node:22-alpine, et non node:20-alpine. Node.js 20 a
# atteint sa fin de vie le 30 avril 2026 : depuis cette date, plus aucun
# correctif de sécurité officiel n'est publié pour cette branche, ce qui
# explique l'accumulation de vulnérabilités critiques/élevées détectées
# par les scanners (Docker Scout, Docker DX) sur les images node:20-alpine
# encore en circulation. Node.js 22 est la version LTS actuellement
# maintenue (support jusqu'en avril 2027) et reste compatible avec la
# contrainte "engines": { "node": ">=20.0.0" } du package.json fourni.
FROM node:22-alpine AS builder

WORKDIR /app

COPY package*.json ./
RUN npm ci

COPY . .

# Étape finale : image de production, légère, sans outils de build ni de
# test. C'est cette étape (la dernière du fichier) qui est construite par
# défaut par "docker build ." sans option --target, et c'est elle qui est
# taguée et évaluée au job build de la CI (Pilier 3b).
FROM node:22-alpine AS final

# Mise à jour des paquets système Alpine au moment du build, pour intégrer
# les correctifs de sécurité publiés après la création de l'image de base
# (openssl, busybox, zlib, etc.). Ce n'est pas un substitut au choix d'une
# version de Node.js maintenue, mais un filet de sécurité complémentaire :
# une image de base à jour peut tout de même embarquer des paquets système
# corrigés depuis sa dernière publication.
RUN apk update && apk upgrade --no-cache

WORKDIR /app
ENV NODE_ENV=production

COPY package*.json ./
RUN npm ci --omit=dev

COPY --from=builder /app/src ./src

USER node

EXPOSE 3000

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD node -e "require('http').get('http://localhost:3000/health',(res)=>{process.exit(res.statusCode===200?0:1);}).on('error',()=>process.exit(1));"

CMD ["node", "src/server.js"]