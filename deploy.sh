#!/bin/bash

# ==============================================================================
# Script de Despliegue Automático para el Microservicio de Mensajes
# ==============================================================================
#
# Este script automatiza todo el proceso de despliegue:
# 1. Compila y empaqueta la aplicación Java.
# 2. Construye la imagen del contenedor con Docker.
# 3. Sube la imagen a Google Artifact Registry.
# 4. Despliega la nueva versión en Google Cloud Run.
#
# REQUISITOS:
# - gcloud CLI instalado y autenticado.
# - Maven instalado.
# - Permisos para gestionar Cloud Build, Artifact Registry y Cloud Run.
#

# --- Configuración ---
# Termina el script si un comando falla
set -e

# Variables de configuración (ajusta si es necesario)
PROJECT_ID="brave-night-475522-t8"
REGION="us-central1"
SERVICE_NAME="messages-service"
REPO_NAME="my-java-repo"
INSTANCE_NAME="messages-instance"
DB_NAME="messages_db"
DB_USER="postgres"

# Nombre de la imagen del contenedor
IMAGE_TAG="${REGION}-docker.pkg.dev/${PROJECT_ID}/${REPO_NAME}/${SERVICE_NAME}"

# --- Inicio del Despliegue ---

echo "🚀 Iniciando el despliegue automático de '${SERVICE_NAME}'..."

# 1. Pedir la contraseña de la base de datos de forma segura
read -s -p "🔑 Por favor, introduce la contraseña para el usuario '${DB_USER}': " DB_PASS
echo # Nueva línea después de la entrada

if [ -z "$DB_PASS" ]; then
    echo "❌ Error: La contraseña no puede estar vacía."
    exit 1
fi

# 2. Empaquetar la aplicación
echo "📦 Paso 1/5: Empaquetando la aplicación con Maven..."
mvn clean install

# 3. Preparar los artefactos para la construcción de la imagen
echo "🛠️ Paso 2/5: Preparando el directorio de despliegue..."
DEPLOY_DIR="deployment"
rm -rf ${DEPLOY_DIR} # Limpiar el directorio anterior
mkdir -p ${DEPLOY_DIR}
cp target/demo-0.0.1-SNAPSHOT.jar ${DEPLOY_DIR}/app.jar
# Crear el Dockerfile dentro del directorio de despliegue
cat > ${DEPLOY_DIR}/Dockerfile <<- EOM
# Use a base image with Java runtime
FROM eclipse-temurin:17-jre-jammy
WORKDIR /app
COPY app.jar .
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
EOM

# 4. Construir y subir la imagen a Artifact Registry
echo "🏗️ Paso 3/5: Construyendo y subiendo la imagen del contenedor a Artifact Registry..."
(cd ${DEPLOY_DIR} && gcloud builds submit --tag ${IMAGE_TAG})

# 5. Desplegar en Cloud Run
echo "☁️ Paso 4/5: Desplegando la nueva versión en Cloud Run..."

# Construir la URL de la base de datos
DB_URL="jdbc:postgresql:///${DB_NAME}?cloudSqlInstance=${PROJECT_ID}:${REGION}:${INSTANCE_NAME}&socketFactory=com.google.cloud.sql.postgres.SocketFactory"

gcloud run deploy ${SERVICE_NAME} \
  --image=${IMAGE_TAG} \
  --platform=managed \
  --region=${REGION} \
  --allow-unauthenticated \
  --add-cloudsql-instances=${PROJECT_ID}:${REGION}:${INSTANCE_NAME} \
  --set-env-vars="SPRING_PROFILES_ACTIVE=postgres" \
  --set-env-vars="DB_USER=${DB_USER}" \
  --set-env-vars="DB_PASS=${DB_PASS}" \
  --set-env-vars="DB_URL=${DB_URL}"

# 6. Limpieza y finalización
echo "🧹 Paso 5/5: Limpiando archivos temporales..."
rm -rf ${DEPLOY_DIR}

SERVICE_URL=$(gcloud run services describe ${SERVICE_NAME} --platform managed --region ${REGION} --format 'value(status.url)')

echo "✅ ¡Despliegue completado con éxito!"
echo "   URL del servicio: ${SERVICE_URL}"
