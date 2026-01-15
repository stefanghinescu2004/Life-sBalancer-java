<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Coșul Tău - Life's Balancer</title>
    <link rel="stylesheet" href="styles/pagina1.css">
    <style>
        .cart-section { padding: 100px 0; background-color: var(--light-bg); min-height: 80vh; }
        .cart-table { width: 100%; border-collapse: collapse; background: #fff; box-shadow: 0 5px 15px rgba(0,0,0,0.1); border-radius: 8px; overflow: hidden; }
        .cart-table th { background: var(--primary-color); color: #fff; padding: 15px; text-align: left; }
        .cart-table td { padding: 15px; border-bottom: 1px solid #eee; color: var(--secondary-color); }
        .action-btn { padding: 5px 10px; border-radius: 4px; text-decoration: none; font-size: 0.9rem; border: none; cursor: pointer; }
        .btn-delete { background: #e74c3c; color: #fff; }
        .btn-update { background: var(--secondary-color); color: #fff; }
        .input-edit { padding: 5px; border: 1px solid #ddd; border-radius: 4px; width: 100px; }
    </style>
</head>
<body>

<header class="header">
    <div class="container nav-container">
        <h1 class="logo">Life's <span class="highlight">Balancer</span></h1>
        <nav class="navbar">
            <ul>
                <li><a href="pagina1.jsp">Înapoi la Servicii</a></li>
            </ul>
        </nav>
    </div>
</header>

<section class="cart-section">
    <div class="container">
        <div class="section-title">
            <h2>Coșul Tău de Cumpărături</h2>
            <p>Gestionează abonamentele selectate</p>
        </div>

        <table class="cart-table">
            <thead>
            <tr>
                <th>Plan</th>
                <th>Preț</th>
                <th>Perioadă (Editabil)</th>
                <th>Acțiuni</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="item" items="${listItems}">
                <tr>
                    <td><c:out value="${item.numePlan}" /></td>
                    <td><c:out value="${item.pret}" /> RON</td>

                    <td>
                        <form action="cart" method="post" style="display:flex; gap:5px;">
                            <input type="hidden" name="action" value="update">
                            <input type="hidden" name="id" value="${item.id}">

                            <select name="perioada" class="input-edit">
                                <option value="1 Luna" ${item.perioada == '1 Luna' ? 'selected' : ''}>1 Lună</option>
                                <option value="6 Luni" ${item.perioada == '6 Luni' ? 'selected' : ''}>6 Luni</option>
                                <option value="1 An" ${item.perioada == '1 An' ? 'selected' : ''}>1 An</option>
                            </select>
                            <button type="submit" class="action-btn btn-update">Save</button>
                        </form>
                    </td>

                    <td>
                        <a href="cart?action=delete&id=<c:out value='${item.id}' />" class="action-btn btn-delete">Șterge</a>
                    </td>
                </tr>
            </c:forEach>

            <c:if test="${empty listItems}">
                <tr>
                    <td colspan="4" style="text-align:center;">Coșul este gol. <a href="pagina1.jsp">Vezi servicii</a></td>
                </tr>
            </c:if>
            </tbody>
        </table>
    </div>
</section>

</body>
</html>