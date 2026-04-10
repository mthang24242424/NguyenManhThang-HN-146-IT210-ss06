<%--
  Created by IntelliJ IDEA.
  User: PC
  Date: 10/04/2026
  Time: 1:19 CH
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
  <title>ListBook</title>
  <style>
    .highlight {
      background-color: red;
      font-weight: bold;
    }
  </style>
</head>
<body>

<h2>Danh sách Book</h2>
<table border="1" cellpadding="8" cellspacing="0">
  <tr>
    <th>ID</th>
    <th>Tên sách</th>
    <th>Tác giả</th>
    <th>Giá bán</th>
    <th>Chi tiết</th>
  </tr>
  <c:forEach var="book" items="${books}">
    <tr class="${book.price >= 300000 ? 'highlight' : ''}">
      <td>${book.id}</td>
      <td>${book.name}</td>
      <td>${book.author}</td>
      <td>${book.price}</td>
      <td>
        <a href="${pageContext.request.contextPath}/books/${book.id}">Xem chi tiết</a>
      </td>
    </tr>
  </c:forEach>
</table>

</body>
</html>
