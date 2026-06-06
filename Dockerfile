# 1. Usamos la imagen oficial de Java 21
FROM openjdk:21-slim

# 2. Definimos el directorio de trabajo interno (mapealo a tu Volume de Railway como /data)
WORKDIR /data

# 3. Instalamos curl para descargar el archivo
RUN apt-get update && apt-get install -y curl && rm -rf /var/lib/apt/lists/*

# 4. Descargamos el server.jar usando el enlace exacto que proporcionaste
RUN curl -o server.jar https://piston-data.mojang.com/v1/objects/97ccd4c0ed3f81bbb7bfacddd1090b0c56f9bc51/server.jar

# 5. Aceptamos el EULA de Minecraft
RUN echo "eula=true" > eula.txt

# 6. Copiamos tu archivo local de propiedades
COPY server.properties /data/server.properties

# 7. Exponemos el puerto por defecto
EXPOSE 25565

# 8. Arrancamos el servidor asignando 2GB de memoria RAM
CMD ["java", "-Xmx2G", "-Xms2G", "-jar", "server.jar", "nogui"]
