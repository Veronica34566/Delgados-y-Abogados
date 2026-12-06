# Sistema Delgados y Abogados

API REST desarrollada con Python, Flask y MySQL para gestionar expedientes legales.

## Tecnologías utilizadas
- Python
- Flask
- MySQL
- MySQL Connector
- Postman

## Instalación

Instalar las dependencias:

pip install -r requirements.txt

## Configuración

Crear el archivo config.py con los datos de conexión a MySQL.

## Ejecutar el sistema

python app.py

La API estará disponible en:

http://127.0.0.1:5000

## Endpoints principales

- GET /api/conexion
- GET /api/expedientes
- GET /api/expedientes/id
- POST /api/expedientes
- PUT /api/expedientes/id
- DELETE /api/expedientes/id