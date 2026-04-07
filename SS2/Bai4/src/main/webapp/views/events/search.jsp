<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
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
    <h2>Kết quả tìm kiếm cho: <c:out value="${keyword}" /></h2>
    <p>Tìm thấy ${totalFound} sự kiện.</p>

    <c:choose>
        <c:when test="${empty events}">
            <p>Không tìm thấy sự kiện nào phù hợp.</p>
        </c:when>
        <c:otherwise>
            <table>
                <tr>
                    <th>STT</th>
                    <th>Tên sự kiện</th>
                    <th>Ngày tổ chức</th>
                    <th>Giá vé</th>
                    <th>Vé còn lại</th>
                    <th>Thao tác</th>
                </tr>
                <c:forEach var="e" items="${events}" varStatus="status">
                    <tr>
                        <td>${status.count}</td>
                        <td><c:out value="${e.name}" /></td>
                        <td>${e.eventDate}</td>
                        <td>
                            <c:choose>
                                <c:when test="${e.price == 0}"><b>MIỄN PHÍ</b></c:when>
                                <c:otherwise>
                                    <fmt:formatNumber value="${e.price}" pattern="#,###" /> VNĐ
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td>
                            <c:choose>
                                <c:when test="${e.remainingTickets == 0}">
                                    <span >HẾT VÉ</span>
                                </c:when>
                                <c:when test="${e.remainingTickets < 10}">
                                    <span >Sắp hết (còn ${e.remainingTickets} vé)</span>
                                </c:when>
                                <c:otherwise>
                                    <span >${e.remainingTickets}</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td>
                            <c:url var="bookUrl" value="/events/${e.id}/book" />
                            <c:choose>
                                <c:when test="${e.remainingTickets == 0}">
                                    <span >Đặt vé</span>
                                </c:when>
                                <c:otherwise>
                                    <a href="${bookUrl}">Đặt vé</a>
                                </c:otherwise>
                            </c:choose>
                        </td>
                    </tr>
                </c:forEach>
            </table>
        </c:otherwise>
    </c:choose>
    <hr>
    <c:if test="${not empty events}">
        <p>Sự kiện đầu tiên: <strong>${fn:toUpperCase(events[0].name)}</strong></p>
    </c:if>
    <p>Số ký tự từ khóa: ${fn:length(keyword)} ký tự.</p>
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