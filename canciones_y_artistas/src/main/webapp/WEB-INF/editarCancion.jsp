<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ page isErrorPage="true" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Editar Canción</title>
    <link rel="stylesheet" href="/css/styles.css">
</head>

<body>

<h1>Editar Canción</h1>

<form:form method="POST" action="/canciones/procesa/editar" modelAttribute="cancion">
    <input type="hidden" name="_method" value="PUT"/>

    <div>
        <form:label path="titulo">Título:</form:label>
        <form:input type="text" path="titulo"/>
        <form:errors path="titulo" cssClass="error"/>
    </div>

    <div>
        <form:label path="artista">Artista:</form:label>
        <form:input type="text" path="artista"/>
        <form:errors path="artista" cssClass="error"/>
    </div>

    <div>
        <form:label path="album">Álbum:</form:label>
        <form:input type="text" path="album"/>
        <form:errors path="album" cssClass="error"/>
    </div>

    <div>
        <form:label path="genero">Género:</form:label>
        <form:input type="text" path="genero"/>
        <form:errors path="genero" cssClass="error"/>
    </div>

    <div>
        <form:label path="idioma">Idioma:</form:label>
        <form:input type="text" path="idioma"/>
        <form:errors path="idioma" cssClass="error"/>
    </div>

    <input type="hidden" name="id" value="${cancion.id}"/>


    <button type="submit">Guardar Cambios</button>

</form:form>

<br>
<a href="/canciones">Volver a la lista de canciones</a>

</body>
</html>
