<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Profile</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<jsp:include page="navbar.jsp"/>

<div class="container my-5">
<div class="row justify-content-center">
<div class="col-lg-6">
<div class="card shadow">
<div class="card-header bg-warning"><h4>Edit Profile</h4></div>
<div class="card-body">

<form action="${pageContext.request.contextPath}/profile/edit" method="post">
    <div class="mb-3"><label class="form-label">Full Name</label><input type="text" name="name" class="form-control" value="${student.name}" required></div>
    <div class="mb-3"><label class="form-label">Phone</label><input type="text" name="phone" class="form-control" value="${student.phone}" required></div>
    <div class="mb-3"><label class="form-label">Department</label><input type="text" name="department" class="form-control" value="${student.department}" required></div>
    <button type="submit" class="btn btn-warning w-100">Save Changes</button>
</form>

</div>
</div>
</div>
</div>
</div>

<jsp:include page="footer.jsp"/>
</body>
</html>
