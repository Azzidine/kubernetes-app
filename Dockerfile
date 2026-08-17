
FROM node:20-alpine

# Dossier de travail dans le conteneur
WORKDIR /app

# Copier uniquement les fichiers de dépendances d'abord

COPY package*.json ./

# Installer les dépendances (uniquement celles de production)
RUN npm install --omit=dev

# Copier le reste du code source
COPY . .

# Exposer le port utilisé par l'application
EXPOSE 3000

# Commande de démarrage du conteneur
CMD ["node", "Server.js"]










