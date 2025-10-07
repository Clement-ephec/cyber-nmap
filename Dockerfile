# Utilise une image de base légère
FROM debian:stable-slim

# Met à jour et installe nmap
RUN apt-get update && \
    apt-get install -y nmap && \
    apt-get clean

# Copie le script dans l'image
COPY entrypoint.sh /entrypoint.sh

# Rend le script exécutable
RUN chmod +x /entrypoint.sh

# Définit le point d'entrée
ENTRYPOINT ["/entrypoint.sh"]
