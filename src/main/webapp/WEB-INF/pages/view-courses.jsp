<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Courses</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">
</head>

<body class="bg-light">

<jsp:include page="navbar.jsp"/>

<div class="container my-5">

    <div class="d-flex justify-content-between align-items-center mb-4">

        <h3>All Courses</h3>

        <a href="${pageContext.request.contextPath}/add-course"
           class="btn btn-warning">
            + Add Course
        </a>

    </div>

    <form action="${pageContext.request.contextPath}/search-course"
          method="get"
          class="row g-2 mb-4">

        <div class="col-md-6">
            <input type="text"
                   name="keyword"
                   class="form-control"
                   placeholder="Search Course Name"
                   value="${param.keyword}">
        </div>

        <div class="col-auto">
            <button type="submit" class="btn btn-primary">
                Search
            </button>
        </div>

        <div class="col-auto">
            <a href="${pageContext.request.contextPath}/view-courses"
               class="btn btn-secondary">
                Reset
            </a>
        </div>

    </form>


<a href="${pageContext.request.contextPath}/daily-course-report"
   class="btn btn-success">
   Daily Report
</a>

<a href="${pageContext.request.contextPath}/monthly-course-report"
   class="btn btn-primary">
   Monthly Report
</a>
<br>
<br>


    <div class="table-responsive">

        <table class="table table-bordered table-striped bg-white">

            <thead class="table-dark">
                <tr>
                    <th>Course Name</th>
                    <th>Duration</th>
                    <th>Fees</th>
                    <th>Description</th>
                    <th>Actions</th>
                </tr>
            </thead>

            <tbody>

                <c:forEach items="${courses}" var="c">

                    <tr>
                        <td>${c.courseName}</td>
                        <td>${c.duration}</td>
                        <td>${c.fees}</td>
                        <td>${c.description}</td>
                        <td>
                            <a href="${pageContext.request.contextPath}/edit-course/${c.courseId}"
                               class="btn btn-sm btn-warning">
                                Edit
                            </a>

                            <a href="${pageContext.request.contextPath}/delete-course/${c.courseId}"
                               class="btn btn-sm btn-danger"
                               onclick="return confirm('Delete this course?')">
                                Delete
                            </a>
                        </td>
                    </tr>

                </c:forEach>

            </tbody>

        </table>

    </div>

</div>

<jsp:include page="footer.jsp"/>

</body>
</html>