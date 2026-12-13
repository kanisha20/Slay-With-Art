<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Spark Admin - Premium Bootstrap 5 Admin Dashboard
	Template</title>

<!-- SEO Optimization -->
<meta name="description"
	content="Spark Admin - Premium Bootstrap 5 Admin Dashboard Template">
<meta name="author" content="Spark Admin Team">

<!-- Favicon -->
<link rel="icon" type="image/png" href="assets/images/favicon.ico">

<!-- Local Third-Party Libraries (100% Offline Compatible) -->
<link rel="stylesheet"
	href="assets/libs/bootstrap/css/bootstrap.min.css">
<link rel="stylesheet"
	href="assets/libs/bootstrap-icons/bootstrap-icons.css">
<link rel="stylesheet" href="assets/libs/apexcharts/apexcharts.css">
<link rel="stylesheet" href="assets/libs/flatpickr/flatpickr.min.css">

<!-- Main Design System & Custom Stylesheet -->
<link rel="stylesheet" href="assets/css/main.css">
</head>
<body>
	<%@ include file="sidebar.jsp"%>
	<!-- ==========================================
         START: Main Content Area
         ========================================== -->
	<div class="main-wrapper">
		<%@ include file="header.jsp"%>
		<%@ include file="footer.jsp"%>

		<!-- Local Third-Party Libraries Script dependencies -->
		<script src="assets/libs/bootstrap/js/bootstrap.bundle.min.js"></script>
		<script src="assets/libs/apexcharts/apexcharts.min.js"></script>
		<script src="assets/libs/flatpickr/flatpickr.min.js"></script>

		<!-- Local dashboard interactions controller -->
		<script src="assets/js/dashboard.js"></script>
</body>
</html>