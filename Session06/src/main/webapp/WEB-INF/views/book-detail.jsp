<%--
  Created by IntelliJ IDEA.
  User: PC
  Date: 10/04/2026
  Time: 1:21 CH
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
  <title>Chi tiết sách</title>
</head>
<body>

<h2>Thông tin chi tiết</h2>
<p><strong>ID:</strong> ${book.id}</p>
<p><strong>Tên sách:</strong> ${book.name}</p>
<p><strong>Tác giả:</strong> ${book.author}</p>
<p><strong>Giá bán:</strong> ${book.price}</p>

<a href="${pageContext.request.contextPath}/books">Quay lại danh sách</a>

</body>
</html>
