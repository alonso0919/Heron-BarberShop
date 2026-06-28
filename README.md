#Heron

Proyecto de comercio electrónico desarrollado en PHP y MySQL para ejecutarse en un entorno local con XAMPP.

#Funcionalidades

- Registro e inicio de sesión de usuarios.
- Catálogo de servicios y carrito de compras.
- Checkout con Conekta en modo de pruebas.
- Facturación con Facturama Sandbox.
- Persistencia de información en MySQL.
- Webhooks y seguimiento del estado de pago.

#Requisitos

- PHP 8 o superior con extensiones "mysqli", "curl" y "mbstring".
- Apache y MySQL/MariaDB, por ejemplo mediante XAMPP.
- Credenciales Sandbox propias de Conekta y Facturama.

#Instalación local

1- Copia la carpeta del proyecto dentro de "htdocs".
2- Importa "heron.sql" desde phpMyAdmin.
3- Copia ".env.example" como ".env".
4- Completa en ".env" tus credenciales Sandbox y los datos de la base de datos.
5- Abre el proyecto desde "http://localhost/heron/".

#Seguridad

Las credenciales no están incluidas en este repositorio. El archivo ".env" está excluido 

#Alcance

Este proyecto fue creado con fines académicos. Las integraciones de pago y facturación están configuradas para ambientes de prueba; no está preparado para uso productivo sin una revisión adicional de seguridad, validaciones, manejo de errores y despliegue.
