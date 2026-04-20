# Catalogo de Productos con Carrito - Java Web

## Autor

- **Nombre:** Kevin Ramirez
- **Codigo:** 02220131008
- **Programa:** Ingenieria de Sistemas
- **Unidad:** Unidad 5 - Fundamentos de Java Web (Servlets y JSP)
- **Actividad:** Post-Contenido 2
- **Fecha:** 20/04/2026

## Descripcion del proyecto

Aplicacion web desarrollada con Java, Servlets, JSP, JSTL y Expression Language para gestionar un catalogo de productos con carrito de compras en sesion HTTP.

El proyecto permite listar productos, buscarlos por nombre, filtrarlos por categoria, agregarlos al carrito, actualizar cantidades de forma acumulada y visualizar una confirmacion final del pedido. Tambien aplica el flujo correcto entre solicitudes `GET` y `POST`, uso de `RequestDispatcher`, redirecciones y manejo de sesion.

## Objetivos

- Mostrar un catalogo de productos disponible para consulta.
- Permitir busqueda de productos por nombre.
- Filtrar productos por categoria.
- Agregar productos a un carrito mantenido en sesion.
- Visualizar, confirmar y limpiar el carrito.
- Aplicar correctamente el flujo HTTP de una aplicacion Java Web.

## Tecnologias utilizadas

- Java JDK 17
- Apache Tomcat 10.x / 11.x
- Maven
- JSP
- JSTL
- HTML5
- CSS3
- IntelliJ IDEA

## Estructura del proyecto

```text
catalogo-web/
|-- src/main/java/com/ejemplo/
|   |-- model/
|   |   |-- Producto.java
|   |   `-- CarritoItem.java
|   `-- servlet/
|       |-- CatalogoServlet.java
|       |-- CarritoServlet.java
|       `-- ConfirmacionServlet.java
|-- src/main/webapp/
|   |-- WEB-INF/
|   |   |-- web.xml
|   |   `-- views/
|   |       |-- catalogo.jsp
|   |       |-- carrito.jsp
|   |       `-- confirmacion.jsp
|   |-- css/
|   |   `-- estilos.css
|   `-- index.jsp
`-- pom.xml
```

## Funcionalidades implementadas

- Visualizacion del catalogo de productos.
- Busqueda por nombre.
- Filtro por categoria.
- Agregado de productos al carrito.
- Incremento de cantidad al repetir un producto.
- Calculo de subtotales por item.
- Limpieza del carrito.
- Vista de confirmacion del pedido.

## Instrucciones de ejecucion

### 1. Clonar el repositorio

```bash
git clone https://github.com/kevinjavierramirez55-tech/ramirez-post2-u5.git
```

### 2. Abrir el proyecto en IntelliJ IDEA

Importar el proyecto Maven y esperar a que IntelliJ descargue e indexe las dependencias.

### 3. Compilar el proyecto

```bash
mvn clean package
```

### 4. Configurar Smart Tomcat o Apache Tomcat

- Verificar que el proyecto use el `docBase` apuntando a `src/main/webapp`.
- Configurar el `contextPath` como `/catalogo-web`.
- Si el puerto `8080` esta ocupado en el equipo, usar otro puerto disponible como `8081`.

### 5. Ejecutar la aplicacion

Abrir en el navegador una de estas rutas segun el puerto configurado:

```text
http://localhost:8080/catalogo-web/catalogo
http://localhost:8081/catalogo-web/catalogo
```

## Checkpoints de verificacion

- El proyecto compila sin errores.
- El catalogo carga correctamente.
- La busqueda por nombre funciona.
- El filtro por categoria funciona.
- Se pueden agregar productos al carrito.
- Si se agrega el mismo producto, aumenta la cantidad.
- El carrito calcula subtotales correctamente.
- El boton para limpiar carrito funciona.
- La vista de confirmacion muestra el detalle del pedido.

## Repositorio GitHub

```text
https://github.com/kevinjavierramirez55-tech/ramirez-post2-u5
```

## Capturas del proyecto

Las evidencias visuales del funcionamiento estan en la carpeta `evidencias/`.

### Compilacion correcta del proyecto

![Compilacion correcta](evidencias/aplicacion_compilando.png)

### Vista del catalogo

![Vista del catalogo](evidencias/lista%20de%20productos.png)

### Busqueda por nombre

![Busqueda por nombre](evidencias/filtro%20de%20productos.png)

### Filtro por categoria

![Filtro por categoria](evidencias/filtro%20de%20categorias.png)

### Agregar al carrito

![Agregar al carrito](evidencias/agregar%20al%20carrito.png)

### Incremento de cantidad del mismo producto

![Incremento de cantidad](evidencias/agregar%202%20veces%20mismo%20producto.png)

### Limpieza del carrito

![Limpieza del carrito](evidencias/limpiar%20carrito.png)
