<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Agregar Artista</title>
</head>
<body>

    <h1>Agregar Nuevo Artista</h1>

    <form:form method="POST" action="/artistas/procesa/agregar" modelAttribute="artista">

        <p>
            <form:label path="nombre">Nombre:</form:label>
            <form:input path="nombre" />
            <form:errors path="nombre" cssClass="error"/>
        </p>

        <p>
            <form:label path="apellido">Apellido:</form:label>
            <form:input path="apellido" />
            <form:errors path="apellido" cssClass="error"/>
        </p>

        <p>
            <form:label path="biografia">Biografía:</form:label>
            <form:textarea path="biografia" rows="4" cols="30"/>
        </p>

        <button type="submit">Guardar Artista</button>

    </form:form>

    <br>
    <a href="/artistas">Volver a lista de artistas</a>

</body>
</html>
