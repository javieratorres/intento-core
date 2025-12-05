<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<html>
    <head>
        <meta charset="UTF-8">              
        <title>Artistas</title>
        <link rel="stylesheet" href="/css/styles.css">
    </head>
<body>
    <h1>Artistas</h1>

    <c:forEach var="artista" items="${listaArtistas}">
        <p>
            <a href="/artistas/detalle/${artista.id}">
                ${artista.nombre} ${artista.apellido}
            </a>
        </p>
    </c:forEach>

    <br>

    <a href="/artistas/formulario/agregar">Agregar Artista</a>
    <br><br>
    <a href="/canciones">Ir a canciones</a>

</body>