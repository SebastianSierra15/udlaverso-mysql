FROM mysql:5.5.62

# Variables de entorno
ENV MYSQL_ROOT_PASSWORD=root
ENV MYSQL_DATABASE=udlaverso_db

# Copiar el backup SQL para inicializar la base
COPY udlaverso_db.sql /docker-entrypoint-initdb.d/001_udlaverso_db.sql
COPY 002_contenido_realista.sql /docker-entrypoint-initdb.d/002_contenido_realista.sql

EXPOSE 3306
