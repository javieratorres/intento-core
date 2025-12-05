<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">              
        <title>Canciones</title>
        <link rel="stylesheet" href="/css/styles.css">
    </head>
<body>
<h2>Agregar Canción</h2>

<form:form action="/canciones/procesa/agregar" method="post" modelAttribute="cancion">

    <div>
        <form:label path="titulo">Título:</form:label>
        <form:input path="titulo"/>
        <form:errors path="titulo" cssClass="error"/>
    </div>

    <%-- <div>
        <form:label path="artista">Artista:</form:label>
        <form:selec path="artista"/>
        <form:errors path="artista" cssClass="error"/>
    </div> --%>

    <select name="artistaId">
    <option value="">Seleccione un artista</option>
    <c:forEach var="artista" items="${listaArtistas}">
        <option value="${artista.id}">
            ${artista.nombre}
        </option>
    </c:forEach>
    </select>

    <div>
        <form:label path="album">Álbum:</form:label>
        <form:input path="album"/>
        <form:errors path="album" cssClass="error"/>
    </div>

    <div>
        <form:label path="genero">Género:</form:label>
        <form:input path="genero"/>
        <form:errors path="genero" cssClass="error"/>
    </div>

    <div>
        <form:label path="idioma">Idioma:</form:label>
        <form:input path="idioma"/>
        <form:errors path="idioma" cssClass="error"/>
    </div>

    <button type="submit">Agregar Canción</button>
</form:form>

<br>

<a href="/canciones">Volver a lista de canciones</a>
</body>
</html>
