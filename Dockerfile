FROM mysql:5.5.62

# Variables de entorno
ENV MYSQL_ROOT_PASSWORD=root
ENV MYSQL_DATABASE=udlaverso_db

# Copiar el backup SQL para inicializar la base
COPY udlaverso_db.sql /docker-entrypoint-initdb.d/

EXPOSE 3306
