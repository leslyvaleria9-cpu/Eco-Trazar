EcoTrazar SpA - Sistema de Gestión y Trazabilidad de Residuos (Ley REP)
Plataforma backend y API REST desarrollada con Python, Django y Django REST Framework (DRF), conectada a MySQL, orientada a la gestión, trazabilidad y certificación de residuos industriales bajo la Ley N.º 20.920 (Ley REP) en Chile.

Descripción
EcoTrazar SpA presta servicios de recolección y transporte de residuos industriales en distintas comunas de la Región Metropolitana.

El sistema permite digitalizar el proceso de recolección, reemplazando registros en papel por una API REST centralizada. Cada retiro exige el registro de un comprobante fotográfico de pesaje para respaldar los kilogramos transportados y facilitar procesos de auditoría, trazabilidad y cumplimiento normativo.

Tecnologías Utilizadas
Python 3.12
Django 5.x
Django REST Framework (DRF)
MySQL / MariaDB
Pillow
Bruno (pruebas de API)

Funcionalidades
Gestión de empresas generadoras de residuos.
Registro de retiros y recolecciones.
Control de peso recolectado.
Carga obligatoria de fotografía del comprobante de pesaje.
Trazabilidad de residuos transportados.
API REST para integración con aplicaciones externas.
Almacenamiento de evidencia para procesos de certificación.


Instalación y Configuración Local

1. Clonar el repositorio
git clone (https://github.com/leslyvaleria9-cpu/Eco-Trazar.git)
cd ecotrazar_v2

2. Crear y activar entorno virtual
python -m venv env
Windows:
env\Scripts\activate
Linux/Mac:
source env/bin/activate

3. Instalar dependencias
pip install -r requirements.txt

4. Crear la base de datos
Ejecuta la siguiente sentencia en MySQL:

CREATE DATABASE ecotrazarsystem_v2
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

5. Ejecutar migraciones
python manage.py makemigrations
python manage.py migrate

7. Crear usuario administrador
python manage.py createsuperuser

8. Iniciar el servidor
python manage.py runserver
La aplicación quedará disponible en:

http://127.0.0.1:8000/


Estructura General
ecotrazar_v2/
│
├── manage.py
├── ecotrazar_v2/
├── media/
├── recursos_prueba/ (imagenes ficticias para probar el sistema de retiros)
├── sistema_residuos/ (App)
└── sql/ (respaldo BD)
├── templates/
├── .env/
├── .gitignore/
└── requirements.txt


Evidencia de Pesaje
Cada registro de recolección requiere una imagen asociada al comprobante de pesaje mediante el campo:

foto_comprobante_pesaje
Esta evidencia permite respaldar la información declarada y mantener la trazabilidad de los residuos transportados.

Autor
Proyecto académico desarrollado para la empresa ficticia de gestión y trazabilidad de residuos industriales bajo la normativa Ley REP de Chile.