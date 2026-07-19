<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
<div class="container">

<a class="navbar-brand" href="${pageContext.request.contextPath}/">
<i class="fa-solid fa-graduation-cap"></i>
Student Management System
</a>

<button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navMenu">
<span class="navbar-toggler-icon"></span>
</button>

<div class="collapse navbar-collapse" id="navMenu">
<ul class="navbar-nav ms-auto align-items-lg-center">

<c:choose>
<c:when test="${not empty sessionScope.user}">

    <c:if test="${sessionScope.user.role == 'ADMIN'}">
        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/admin-dashboard">Dashboard</a></li>
        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/view-students">Students</a></li>
        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/view-courses">Courses</a></li>
    </c:if>

    <c:if test="${sessionScope.user.role == 'STUDENT'}">
        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/student-dashboard">Dashboard</a></li>
        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/profile">Profile</a></li>
        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/course">My Course</a></li>
    </c:if>

    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/logout">Logout</a></li>

</c:when>
<c:otherwise>
    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/login">Login</a></li>
    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/register">Register</a></li>
</c:otherwise>
</c:choose>

</ul>
</div>

</div>
</nav>
