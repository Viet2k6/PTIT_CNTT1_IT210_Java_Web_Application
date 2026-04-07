<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!doctype html>
<html lang="en">
<head>
    <title>Title</title>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">

    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css"
          integrity="sha384-ggOyR0iXCbMQv3Xipma34MD+dH/1fQ784/j6cY/iJTQUOhcWr7x9JvoRxT2MZw1T" crossorigin="anonymous">
</head>
<body>
<table class="table border">
    <thead>
    <tr>
        <th>STT</th><th>Họ tên</th><th>Lương</th><th>Trạng thái</th><th>Thao tác</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach var="e" items="${employees}" varStatus="s">
        <tr>
            <td>${s.count}</td>
            <td><c:out value="${e.name}"/></td>
            <td><fmt:formatNumber value="${e.salary}"/> VNĐ</td>
            <td>
                <c:choose>
                    <c:when test="${e.status == 'Đang làm'}"><span class="badge bg-success">Đang làm</span></c:when>
                    <c:when test="${e.status == 'Nghỉ phép'}"><span class="badge bg-warning">Nghỉ phép</span></c:when>
                    <c:otherwise><span class="badge bg-info">Thử việc</span></c:otherwise>
                </c:choose>
            </td>
            <td><a href="<c:url value='/employees/${e.code}'/>">Chi tiết</a></td>
        </tr>
    </c:forEach>
    </tbody>
    <tfoot>
    <tr><td colspan="5">Tổng lương Kỹ thuật: <fmt:formatNumber value="${totalTech}"/> VNĐ</td></tr>
    </tfoot>
</table>

<script src="https://code.jquery.com/jquery-3.3.1.slim.min.js"
        integrity="sha384-q8i/X+965DzO0rT7abK41JStQIAqVgRVzpbzo5smXKp4YfRvH+8abtTE1Pi6jizo"
        crossorigin="anonymous"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js"
        integrity="sha384-UO2eT0CpHqdSJQ6hJty5KVphtPhzWj9WO1clHTMGa3JDZwrnQq4sF86dIHNDz0W1"
        crossorigin="anonymous"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"
        integrity="sha384-JjSmVgyd0p3pXB1rRibZUAYoIIy6OrQ6VrjIEaFf/nJGzIxFDsf4x0xIM+B07jRM"
        crossorigin="anonymous"></script>
</body>
</html>
