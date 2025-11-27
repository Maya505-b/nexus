#!/bin/bash

# Nom de l'image et du conteneur
IMAGE_NAME="nexus"
CONTAINER_NAME="nexus-container"

# Création simple du Dockerfile
cat > Dockerfile <<EOF
# Utiliser la dernière image Nginx
FROM nginx:latest

# Supprimer le contenu par défaut de Nginx
RUN rm -rf /usr/share/nginx/html/*

# Copier ton site (index.html, style.css, script.js) dans le conteneur
COPY ./ /usr/share/nginx/html/

# Exposer le port 80
EXPOSE 80
EOF

echo "Dockerfile créé ✅"

# Build de l'image
sudo docker build -t $IMAGE_NAME .

# Supprimer l'ancien conteneur s'il existe
if [ "$(sudo docker ps -a -q -f name=$CONTAINER_NAME)" ]; then
    sudo docker rm -f $CONTAINER_NAME
fi

# Lancer le conteneur
sudo docker run -d -p 8080:80 --name $CONTAINER_NAME $IMAGE_NAME

echo "Site lancé sur http://localhost:8080 ✅"

