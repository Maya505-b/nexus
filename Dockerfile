# Utiliser la dernière image Nginx
FROM nginx:latest

# Supprimer le contenu par défaut de Nginx
RUN rm -rf /usr/share/nginx/html/*

# Copier ton site (index.html, style.css, script.js) dans le conteneur
COPY ./ /usr/share/nginx/html/

# Exposer le port 80
EXPOSE 80
