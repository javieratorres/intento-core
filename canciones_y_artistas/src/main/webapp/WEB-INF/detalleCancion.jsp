<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page isErrorPage="true" %>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">              
        <title>Detalle cancion</title>
        <link rel="stylesheet" href="/css/styles.css">
<body>
    <h1> ${cancion.titulo} </h1>
    <p>Artista: ${cancion.artista} </p>
    <p>Álbum: ${cancion.album} </p>
    <p>Género: ${cancion.genero} </p>
    <p>Idioma: ${cancion.idioma} </p>
    <br>
    <%-- <a href="/canciones/formulario/editar/${cancion.id}">Editar Cancion</a> --%>
    <form action="/canciones/formulario/editar/${cancion.id}">
    <button type="submit">Editar Canción</button>
    </form>
    <br>
    <form action="/canciones/eliminar/{id}" method="POST">
        <input type="hidden" name="_method" value="DELETE"/>
    <button type="submit">Eliminar Canción</button>
    </form>
    <br>
    <a href="/canciones">Volver a la lista de canciones</a>

</body>
</html>