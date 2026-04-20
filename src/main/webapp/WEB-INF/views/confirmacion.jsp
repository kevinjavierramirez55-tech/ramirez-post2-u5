<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Confirmacion de Pedido</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilos.css">
</head>
<body>
    <main class="page-shell">
        <section class="page-card">
            <header class="hero hero-compact">
                <p class="eyebrow">Paso final</p>
                <h1>Confirmacion de Pedido</h1>
                <p class="hero-copy">Vista final del pedido generado a partir del carrito en sesion.</p>
            </header>

            <c:choose>
                <c:when test="${empty sessionScope.carrito}">
                    <section class="panel">
                        <p class="empty-message">No hay items en el carrito para confirmar. <a href="${pageContext.request.contextPath}/catalogo">Ir al catalogo</a>.</p>
                    </section>
                </c:when>
                <c:otherwise>
                    <section class="panel confirmation-banner">
                        <p class="eyebrow">Pedido registrado</p>
                        <h2>La compra fue confirmada correctamente.</h2>
                        <p>Detalle del pedido generado desde la sesion actual.</p>
                    </section>

                    <section class="panel">
                        <div class="table-wrap">
                            <table>
                                <thead>
                                    <tr>
                                        <th>Producto</th>
                                        <th>Cantidad</th>
                                        <th>Precio unitario</th>
                                        <th>Subtotal</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:set var="totalPedido" value="0" />
                                    <c:set var="cantidadTotal" value="0" />
                                    <c:forEach var="item" items="${sessionScope.carrito.values()}">
                                        <tr>
                                            <td>${item.producto.nombre}</td>
                                            <td>${item.cantidad}</td>
                                            <td class="price">
                                                <fmt:formatNumber value="${item.producto.precio}" type="currency" currencySymbol="$"/>
                                            </td>
                                            <td class="price">
                                                <fmt:formatNumber value="${item.subtotal}" type="currency" currencySymbol="$"/>
                                            </td>
                                        </tr>
                                        <c:set var="totalPedido" value="${totalPedido + item.subtotal}" />
                                        <c:set var="cantidadTotal" value="${cantidadTotal + item.cantidad}" />
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </section>

                    <section class="panel summary-grid">
                        <article class="summary-card">
                            <span class="summary-label">Items confirmados</span>
                            <strong>${cantidadTotal}</strong>
                        </article>
                        <article class="summary-card">
                            <span class="summary-label">Total del pedido</span>
                            <strong><fmt:formatNumber value="${totalPedido}" type="currency" currencySymbol="$"/></strong>
                        </article>
                    </section>

                    <section class="panel order-data">
                        <p><strong>Numero de pedido:</strong> #${sessionScope.carrito.hashCode()}</p>
                        <p><strong>Fecha:</strong> <%= new java.util.Date() %></p>
                        <p><strong>Estado:</strong> Confirmado</p>
                    </section>

                    <section class="panel panel-actions">
                        <a href="${pageContext.request.contextPath}/catalogo" class="button button-primary">Volver al catalogo</a>
                    </section>
                </c:otherwise>
            </c:choose>
        </section>
    </main>
</body>
</html>
