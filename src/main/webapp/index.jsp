<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Inicio - Juego de Azar</title>
</head>
<body>

<h1>Apuesta tu money</h1>
<p>Si sale 7 o 12 → eres ganador. <br>
    Si sale 3 o 10 → eres perdedor.</p>

<c:if test="${not empty mensaje}">
    <p style="color:red;">${mensaje} (Número: ${numero})</p>
</c:if>

<form action="ApostarServlet" method="POST">
    <button type="submit" style="padding: 10px 20px; cursor: pointer;">
        Apostar
    </button>
</form>

</body>
</html>
