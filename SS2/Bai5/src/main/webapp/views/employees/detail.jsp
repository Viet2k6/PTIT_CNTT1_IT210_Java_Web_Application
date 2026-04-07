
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
<div class="container">
    <div class="card-header bg-primary text-white">
        <h4>Thông tin chi tiết: <c:out value="${e.name}"/></h4>
    </div>
    <div class="card-body">
        <ul class="list-group list-group-flush">
            <li class="list-group-item"><b>Mã nhân viên:</b> <c:out value="${e.code}"/></li>
            <li class="list-group-item"><b>Phòng ban:</b> <c:out value="${e.dept}"/></li>
            <li class="list-group-item"><b>Ngày vào làm:</b> <c:out value="${e.joinDate}"/></li>
            <li class="list-group-item"><b>Trạng thái:</b>
                <span class="badge ${e.status == 'Đang làm' ? 'bg-success' : (e.status == 'Nghỉ phép' ? 'bg-warning' : 'bg-info')}">
                        <c:out value="${e.status}"/>
                    </span>
            </li>
            <li class="list-group-item">
                <b>Mức lương:</b>
                <c:choose>
                    <c:when test="${sessionScope.role == 'hr_manager'}">
                            <span class="text-success font-weight-bold">
                                <fmt:formatNumber value="${e.salary}" pattern="#,###"/> VNĐ
                            </span>
                    </c:when>
                    <c:otherwise>
                        <span class="text-muted">*** (Ẩn do quyền hạn)</span>
                    </c:otherwise>
                </c:choose>
            </li>
        </ul>
    </div>
    <div class="card-footer">
        <a href="<c:url value='/employees'/>" class="btn btn-secondary">Quay lại danh sách</a>
    </div>
</div>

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
