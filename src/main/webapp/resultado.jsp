<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>Resultado</title>
</head>
<body>

<c:if test="${param.numero == 7 || param.numero == 12}">
    <h1>¡Pantalla de Ganador!</h1>
    <p>¡Felicidades! Ganaste con el número: <strong>${param.numero}</strong></p>
</c:if>

<c:if test="${param.numero == 3 || param.numero == 10}">
    <h1>¡Pantalla de Perdedor!</h1>
    <p>Has perdido: <strong>${param.numero}</strong></p>
    <p><em>Aviso: Suerte para la próxima.</em></p>
</c:if>

<br>
<a href="index.jsp">Volver al inicio</a>

</body>
</html>
