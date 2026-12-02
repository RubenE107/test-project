# Etapa 1: Compilación
FROM node:20-alpine AS builder
WORKDIR /app
# Simulamos que instalamos dependencias y compilamos
COPY . .
# Este comando simula una compilación (crea una carpeta dist)
RUN mkdir dist && echo "<h1>Hola desde GitHub Actions - Atlas</h1>" > dist/index.html

# Etapa 2: Servidor final
FROM nginx:alpine
# Copiamos el resultado de la compilación a Nginx
COPY --from=builder /app/dist /usr/share/nginx/html
EXPOSE 80