<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Exercice 4 - Test Age</title>
</head>
<body>

<h2>Test de l’âge</h2>

<!-- Formulaire pour saisir l'âge -->
<form method="post">
    Entrez votre âge : 
    <input type="number" name="age" required>
    <input type="submit" value="Tester">
</form>

<br>


<c:set var="age" value="${param.age}" />

<!-- Vérifier si l’utilisateur a saisi un âge -->
<c:if test="${not empty age}">

    <!-- Condition pour Majeur / Mineur -->
    <c:choose>
        <c:when test="${age > 18}">
            <p style="color:green;">Majeur</p>
        </c:when>
        <c:otherwise>
            <p style="color:red;">Mineur</p>
        </c:otherwise>
    </c:choose>

</c:if>

</body>
</html>