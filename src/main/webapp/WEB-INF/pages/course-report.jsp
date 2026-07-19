<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ taglib prefix="c"
uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">

<title>${title}</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

</head>

<body class="bg-light">

<jsp:include page="navbar.jsp"/>

<div class="container my-5">

    <h3 class="mb-4">${title}</h3>

    <table class="table table-bordered table-striped bg-white">

        <thead class="table-dark">

        <tr>
            <th>ID</th>
            <th>Course Name</th>
            <th>Duration</th>
            <th>Fees</th>
            <th>Description</th>
            <th>Created Date</th>
        </tr>

        </thead>

        <tbody>

        <c:forEach items="${courses}" var="c">

            <tr>
                <td>${c.courseId}</td>
                <td>${c.courseName}</td>
                <td>${c.duration}</td>
                <td>${c.fees}</td>
                <td>${c.description}</td>
                <td>${c.createdDate}</td>
            </tr>

        </c:forEach>

        <c:if test="${empty courses}">
            <tr>
                <td colspan="6" class="text-center text-danger">
                    No Course Found
                </td>
            </tr>
        </c:if>

        </tbody>

    </table>

    <a href="${pageContext.request.contextPath}/view-courses"
       class="btn btn-secondary">
        Back
    </a>

</div>

<jsp:include page="footer.jsp"/>

</body>
</html>