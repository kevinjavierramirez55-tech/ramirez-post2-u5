<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Carrito de Compras</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilos.css">
</head>
<body>
    <main class="page-shell">
        <section class="page-card">
            <header class="hero hero-compact">
                <p class="eyebrow">Sesion activa</p>
                <h1>Carrito de Compras</h1>
                <p class="hero-copy">Resumen temporal del pedido almacenado en memoria de sesion.</p>
            </header>

            <section class="panel panel-actions">
                <a href="${pageContext.request.contextPath}/catalogo" class="button button-secondary">Volver al catalogo</a>
            </section>

            <c:choose>
                <c:when test="${empty items}">
                    <section class="panel">
                        <p class="empty-message">Tu carrito esta vacio. <a href="${pageContext.request.contextPath}/catalogo">Ir al catalogo</a>.</p>
                    </section>
                </c:when>
                <c:otherwise>
                    <section class="panel">
                        <div class="table-wrap">
                            <table>
                                <thead>
                                    <tr>
                                        <th>Producto</th>
                                        <th>Categoria</th>
                                        <th>Precio unitario</th>
                                        <th>Cantidad</th>
                                        <th>Subtotal</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:set var="totalCarrito" value="0" />
                                    <c:set var="cantidadTotal" value="0" />
                                    <c:forEach var="item" items="${items}">
                                        <tr>
                                            <td>${item.producto.nombre}</td>
                                            <td>${item.producto.categoria}</td>
                                            <td class="price">
                                                <fmt:formatNumber value="${item.producto.precio}" type="currency" currencySymbol="$"/>
                                            </td>
                                            <td>${item.cantidad}</td>
                                            <td class="price">
                                                <fmt:formatNumber value="${item.subtotal}" type="currency" currencySymbol="$"/>
                                            </td>
                                        </tr>
                                        <c:set var="totalCarrito" value="${totalCarrito + item.subtotal}" />
                                        <c:set var="cantidadTotal" value="${cantidadTotal + item.cantidad}" />
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </section>

                    <section class="panel summary-grid">
                        <article class="summary-card">
                            <span class="summary-label">Total de items</span>
                            <strong>${cantidadTotal}</strong>
                        </article>
                        <article class="summary-card">
                            <span class="summary-label">Total a pagar</span>
                            <strong><fmt:formatNumber value="${totalCarrito}" type="currency" currencySymbol="$"/></strong>
                        </article>
                    </section>

                    <section class="panel panel-actions">
                        <form class="inline-form" method="post" action="${pageContext.request.contextPath}/carrito">
                            <input type="hidden" name="accion" value="limpiar">
                            <button type="submit" class="button button-danger">Limpiar carrito</button>
                        </form>
                        <a href="${pageContext.request.contextPath}/confirmacion" class="button button-primary">Confirmar pedido</a>
                    </section>
                </c:otherwise>
            </c:choose>
        </section>
    </main>
</body>
</html>
