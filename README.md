# Catalogo de Productos con Carrito - Java Web

## Autor

- **Nombre:** Kevin Ramirez
- **Codigo:** 02220131008
- **Programa:** Ingenieria de Sistemas
- **Unidad:** Unidad 5 - Fundamentos de Java Web (Servlets y JSP)
- **Actividad:** Post-Contenido 2
- **Fecha:** 20/04/2026

---

## Descripcion del proyecto

Este proyecto consiste en una aplicacion web desarrollada en Java utilizando Servlets, JSP, JSTL y Expression Language. La aplicacion implementa un catalogo de productos con funcionalidades de busqueda, filtrado por categoria y un carrito de compras gestionado mediante sesion HTTP.

Se aplican conceptos clave como el ciclo GET/POST, uso de `RequestDispatcher`, redirecciones, manejo de sesiones y separacion de responsabilidades entre modelo, vista y controlador.

---

## Objetivo

Construir una aplicacion web funcional que:

- Muestre un catalogo de productos
- Permita buscar productos por nombre
- Permita filtrar productos por categoria
- Permita agregar productos a un carrito en sesion
- Permita visualizar y limpiar el carrito
- Aplique correctamente el flujo HTTP (GET, POST, forward, redirect)

---

## Tecnologias utilizadas

- Java JDK 17
- Apache Tomcat 10.x
- Maven
- JSP
- JSTL
- HTML5 + CSS3
- IntelliJ IDEA

---

## Estructura del proyecto

```text
catalogo-web/
├── src/main/java/com/ejemplo/
│   ├── model/
│   │   ├── Producto.java
│   │   └── CarritoItem.java
│   └── servlet/
│       ├── CatalogoServlet.java
│       ├── CarritoServlet.java
│       └── ConfirmacionServlet.java
├── src/main/webapp/
│   ├── WEB-INF/
│   │   ├── web.xml
│   │   └── views/
│   │       ├── catalogo.jsp
│   │       ├── carrito.jsp
│   │       └── confirmacion.jsp
│   ├── css/
│   │   └── estilos.css
│   └── index.jsp
└── pom.xml
```

---

## Funcionalidades implementadas

### Catalogo

- Visualizacion de productos
- Busqueda por nombre
- Filtro por categoria

### Carrito

- Agregar productos al carrito
- Incremento automatico de cantidad
- Visualizacion de productos agregados
- Calculo de subtotal por producto
- Limpieza del carrito

### Flujo HTTP

- GET para mostrar vistas
- POST para acciones de carrito
- Redirecciones despues de POST

---

## Ejecucion del proyecto

### 1. Clonar el repositorio correcto

```bash
git clone https://github.com/kevinjavierramirez55-tech/ramirez-post2-u5.git
```

### 2. Abrir el proyecto en IntelliJ IDEA

### 3. Compilar el proyecto

```bash
mvn clean package
```

### 4. Configurar Apache Tomcat

- Instalar Apache Tomcat 10.x
- Run -> Edit Configurations
- Clic en +
- Seleccionar Tomcat Server -> Local
- Desplegar el artefacto `catalogo-web:war exploded`

### 5. Ejecutar la aplicacion

Abrir en el navegador:

```text
http://localhost:8080/catalogo-web/catalogo
```

---

## Checkpoints de verificacion

- El proyecto compila sin errores
- Se muestran los productos al acceder a `/catalogo`
- La busqueda filtra correctamente los resultados
- El filtro por categoria funciona correctamente
- Se pueden agregar productos al carrito
- Al agregar el mismo producto, aumenta la cantidad
- El carrito muestra subtotales correctamente
- El boton "Limpiar carrito" vacia el contenido
- La vista `/confirmacion` muestra el detalle del pedido

---

## Repositorio GitHub

Repositorio de entrega:

```text
https://github.com/kevinjavierramirez55-tech/ramirez-post2-u5
```

## Evidencias

La carpeta `evidencias/` debe contener capturas de:

- Compilacion correcta del proyecto
- Vista del catalogo
- Busqueda por nombre
- Filtro por categoria
- Agregar al carrito
- Incremento de cantidad del mismo producto
- Limpieza del carrito
- Vista de confirmacion del pedido
