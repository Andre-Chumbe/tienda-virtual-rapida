# Tienda Virtual Rápida

Tienda web de librería y regalería: catálogo por categorías, carrito, pedidos, puntos de cliente y panel de administración.

Proyecto final del curso Herramientas de Desarrollo (UTP, Huancayo, 2026), hecho en equipo.

![Catálogo de oficina](docs/catalogo.png)

## Qué incluye

- Catálogo por categorías, búsqueda y lista de deseos
- Carrito y registro de pedidos (pago simulado)
- Registro, inicio de sesión y recuperación de contraseña por correo
- Panel con ventas del día, pedidos y usuarios
- Libro de reclamaciones y tickets de soporte
- Imagen Docker y flujo de GitHub Actions para publicarla en Docker Hub

## Tecnologías

Java 21, Spring Boot 3, Spring Security, JPA, MySQL, HTML, CSS, JavaScript, Docker y GitHub Actions

## Cómo ejecutarlo

Necesitas Java 21, Maven y MySQL. Define las variables de `.env.example` en tu sistema y ejecuta:

```bash
mvn spring-boot:run
```

Con Docker (usa en `DB_URL` una dirección accesible desde el contenedor):

```bash
docker build -t tienda-virtual-rapida .
docker run -p 9000:9000 --env-file .env tienda-virtual-rapida
```

Abre http://localhost:9000. Si defines `DEMO_PASSWORD`, se crean los usuarios de prueba `admin@tiendavirtualrapida.com` y `cliente@tiendavirtualrapida.com`.

## Estado

Es un proyecto académico, no está listo para producción. El inicio de sesión genera un token JWT, pero la API todavía no lo exige en cada ruta. Ese es el siguiente paso.
