
# Imagen base de Nginx ligera
FROM nginx:1.27-alpine

# Eliminar contenido predeterminado de Nginx
RUN rm -rf /usr/share/nginx/html/*

# Copiar los archivos de la aplicación
COPY src/ /usr/share/nginx/html/

# Exponer el puerto HTTP del contenedor
EXPOSE 80

# Iniciar Nginx en primer plano
CMD ["nginx", "-g", "daemon off;"]
