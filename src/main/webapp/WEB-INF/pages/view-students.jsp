<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Students</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

</head>
<body class="bg-light">


<jsp:include page="navbar.jsp"/>
<div class="container mt-5">

    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2>All Students</h2>

        <a href="${pageContext.request.contextPath}/add-student"
           class="btn btn-primary">
            + Add Student
        </a>
    </div>

    <!-- Search Form -->
    <div class="row mb-4">

        <div class="col-md-8">

            <form action="${pageContext.request.contextPath}/search-student"
                  method="get"
                  class="d-flex">

                <input type="text"
                       name="name"
                       class="form-control me-2"
                       placeholder="Search Student Name">

                <button class="btn btn-success me-2">
                    Search
                </button>

                <a href="${pageContext.request.contextPath}/view-students"
                   class="btn btn-secondary">
                    Show All
                </a>

            </form>

        </div>

    </div>



<a href="${pageContext.request.contextPath}/daily-report"
   class="btn btn-success">
   Daily Report
</a>

<a href="${pageContext.request.contextPath}/monthly-report"
   class="btn btn-primary">
   Monthly Report
</a>
<br>
<br>
    <!-- Student Table -->

    <table class="table table-bordered table-striped">

        <thead class="table-dark">

        <tr>

            <th>Roll No</th>
            <th>Name</th>
            <th>Phone</th>
            <th>Department</th>
            <th>Marks</th>
            <th>Course</th>
            <th width="180">Action</th>

        </tr>

        </thead>

        <tbody>

        <c:choose>

            <c:when test="${not empty students}">

                <c:forEach items="${students}" var="s">

                    <tr>

                        <td>${s.rollNo}</td>
                        <td>${s.name}</td>
                        <td>${s.phone}</td>
                        <td>${s.department}</td>
                        <td>${s.marks}</td>
                        <td>${s.course.courseName}</td>

                        <td>

                            <a href="${pageContext.request.contextPath}/edit-student/${s.studentId}"
                               class="btn btn-warning btn-sm">
                                Edit
                            </a>

                            <a href="${pageContext.request.contextPath}/delete-student/${s.studentId}"
                               class="btn btn-danger btn-sm"
                               onclick="return confirm('Are you sure you want to delete this student?');">
                                Delete
                            </a>

                        </td>

                    </tr>

                </c:forEach>

            </c:when>

            <c:otherwise>

                <tr>

                    <td colspan="7" class="text-center text-danger">

                        No Student Found

                    </td>

                </tr>

            </c:otherwise>

        </c:choose>

        </tbody>

    </table>

</div>

</body>
</html>