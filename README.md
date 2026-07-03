<img width="1757" height="845" alt="Captura de pantalla (402)" src="https://github.com/user-attachments/assets/8fdbdb96-4d88-441e-b745-73921c58b076" />
<img width="1740" height="830" alt="Captura de pantalla (403)" src="https://github.com/user-attachments/assets/d113f41b-42bd-4ede-a287-5c35c42c7a44" />
<img width="1743" height="840" alt="Captura de pantalla (404)" src="https://github.com/user-attachments/assets/f63ca41f-f99f-4579-8e03-9f052c6f7698" />
<img width="1742" height="815" alt="Captura de pantalla (406)" src="https://github.com/user-attachments/assets/1bc83394-881c-41b5-9be0-c23fe2eb0d25" />
<img width="1710" height="817" alt="Captura de pantalla (407)" src="https://github.com/user-attachments/assets/2b9df61f-2f2b-4d17-8fdd-e6dbfd9ef1e5" />
<img width="1721" height="809" alt="Captura de pantalla (409)" src="https://github.com/user-attachments/assets/6f72eb8c-0945-43f5-9f04-307693611da1" />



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
