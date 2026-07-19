<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Report</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" 
rel="stylesheet">

</head>

<body class="bg-light">

<div class="container mt-5">

<h3 class="mb-4">${title}</h3>


<table class="table table-bordered table-striped bg-white">

<thead class="table-dark">

<tr>
    <th>Roll No</th>
    <th>Name</th>
    <th>Department</th>
    <th>Course</th>
    <th>Created Date</th>
</tr>

</thead>


<tbody>

<c:choose>

<c:when test="${not empty students}">

<c:forEach items="${students}" var="s">

<tr>

    <td>${s.rollNo}</td>

    <td>${s.name}</td>

    <td>${s.department}</td>

    <td>${s.course.courseName}</td>

    <td>${s.createdAt}</td>

</tr>

</c:forEach>

</c:when>


<c:otherwise>

<tr>
    <td colspan="5" class="text-center text-danger">
        No Student Found
    </td>
</tr>

</c:otherwise>


</c:choose>

</tbody>


</table>

<a href="${pageContext.request.contextPath}/admin-dashboard"
class="btn btn-secondary">
Back
</a>

</div>

</body>
</html>