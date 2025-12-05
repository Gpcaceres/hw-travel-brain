# Usamos Node 22 versión ligera (Alpine)
FROM node:22-alpine

# Creamos la carpeta de trabajo
WORKDIR /app

# Copiamos los archivos de dependencias primero
COPY package*.json ./

# Instalamos dependencias
RUN npm install

# Copiamos el resto de tu código
COPY . .

# Exponemos el puerto 3006
EXPOSE 3006

# Comando para iniciar
CMD ["node", "index.js"]