<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>


<!DOCTYPE html>
<html>
<head>
    <title>Detalle de Artista</title>
</head>
<body>

    <h1>Detalle de Artista</h1>

    <p><strong>Nombre:</strong> ${artista.nombre}</p>
    <p><strong>Apellido:</strong> ${artista.apellido}</p>
    <p><strong>Biografía:</strong> ${artista.biografia}</p>
    <p><strong>ID:</strong> ${artista.id}</p>
    <p><strong>Fecha creación:</strong> ${artista.createdAt}</p>
    <p><strong>Fecha actualización:</strong> ${artista.updatedAt}</p>

    <h2>Canciones</h2>

    <c:choose>
        <c:when test="${empty artista.canciones}">
            <p>Este artista aún no tiene canciones.</p>
        </c:when>
        <c:otherwise>
            <ul>
                <c:forEach var="cancion" items="${artista.canciones}">
                    <li>${cancion.titulo}</li>
                </c:forEach>
            </ul>
        </c:otherwise>
    </c:choose>

    <br>
    <a href="/artistas">Volver a lista de artistas</a>

</body>