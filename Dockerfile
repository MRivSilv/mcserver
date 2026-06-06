FROM eclipse-temurin:21-jre-alpine

# Directorio interno para el volumen
WORKDIR /data

# Instalamos curl usando apk (el gestor de Alpine)
RUN apk add --no-cache curl

# Descargamos el server.jar exacto que proporcionaste
RUN curl -o server.jar https://piston-data.mojang.com/v1/objects/97ccd4c0ed3f81bbb7bfacddd1090b0c56f9bc51/server.jar

# Aceptamos el EULA de Minecraft
RUN echo "eula=true" > eula.txt

# Copiamos tu archivo local de propiedades
COPY server.properties /data/server.properties

# Exponemos el puerto por defecto
EXPOSE 25565

# Arrancamos el servidor con 2GB de RAM
CMD ["java", "-Xmx2G", "-Xms2G", "-jar", "server.jar", "nogui"]
