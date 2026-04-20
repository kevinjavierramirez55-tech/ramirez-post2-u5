<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Catalogo de Productos</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilos.css">
</head>
<body>
    <main class="page-shell">
        <section class="page-card">
            <header class="hero">
                <p class="eyebrow">Unidad 5 - Java Web</p>
                <h1>Catalogo de Productos</h1>
                <p class="hero-copy">Busqueda por nombre, filtro por categoria y carrito en sesion.</p>
            </header>

            <section class="panel">
                <form class="toolbar" method="get" action="${pageContext.request.contextPath}/catalogo">
                    <label class="field">
                        <span>Busqueda</span>
                        <input type="text" name="q" value="${busqueda}" placeholder="Buscar producto">
                    </label>
                    <label class="field">
                        <span>Categoria</span>
                        <select name="cat">
                            <option value="">Todas las categorias</option>
                            <c:forEach var="cat" items="${categorias}">
                                <option value="${cat}" <c:if test="${cat eq catActual}">selected</c:if>>${cat}</option>
                            </c:forEach>
                        </select>
                    </label>
                    <div class="toolbar-actions">
                        <button type="submit" class="button button-primary">Buscar</button>
                        <a href="${pageContext.request.contextPath}/carrito" class="button button-secondary">Ver carrito</a>
                    </div>
                </form>
            </section>

            <section class="panel">
                <div class="table-wrap">
                    <table>
                        <thead>
                            <tr>
                                <th>Nombre</th>
                                <th>Categoria</th>
                                <th>Precio</th>
                                <th>Stock</th>
                                <th>Accion</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${empty productos}">
                                    <tr>
                                        <td colspan="5" class="empty-message">No se encontraron productos.</td>
                                    </tr>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach var="p" items="${productos}">
                                        <tr>
                                            <td>${p.nombre}</td>
                                            <td>${p.categoria}</td>
                                            <td class="price">
                                                <fmt:formatNumber value="${p.precio}" type="currency" currencySymbol="$"/>
                                            </td>
                                            <td>${p.stock}</td>
                                            <td>
                                                <form class="inline-form" method="post" action="${pageContext.request.contextPath}/carrito">
                                                    <input type="hidden" name="accion" value="agregar">
                                                    <input type="hidden" name="idProducto" value="${p.id}">
                                                    <button type="submit" class="button button-primary">Agregar</button>
                                                </form>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>
                </div>
            </section>
        </section>
    </main>
</body>
</html>
