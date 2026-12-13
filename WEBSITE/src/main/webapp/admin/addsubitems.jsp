<%@page import="java.sql.ResultSet"%>
<%@page import="com.util.DBUtil"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.PreparedStatement"%>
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


		<!-- Form Start -->
		<div class="container-fluid pt-4 px-4">
			<div class="row g-4">
				<div class="col-sm-12 col-xl-6">
					<div class="bg-light rounded h-100 p-4">
						<h6 class="mb-4">Add New Sub Item</h6>
						<form action="../AdminController" method="post"
							enctype="multipart/form-data">
							<!-- Custom dropdown select -->
					<div class="mb-3">
						<label for="selectControl" name="itemid" class="form-label-custom">Item Name</label> 
						<select class="form-select-custom" id="selectControl" name="itemid" >
							<option selected disabled >------- Select Item -------</option>
							<%
								Connection cn=new DBUtil().getConnectionData();
								String qry="select * from items";
								PreparedStatement st=cn.prepareStatement(qry);
								ResultSet rs=st.executeQuery();
								while(rs.next())
								{
									%>
								<option value="<%=rs.getInt(1)%>"><%=rs.getString(2)%></option>
								<% 
								}
								cn.close();
							%>
						</select>
					</div>
							<div class="mb-3">
								<label for="exampleInputEmail1" class="form-label">Sub Item
									Name</label> <input type="text" class="form-control" name="subitemname"
									id="exampleInputEmail1" aria-describedby="emailHelp">
							</div>
							<div class="mb-3">
								<label for="exampleInputEmail1" class="form-label">Provide Item
										</label> <input type="text" class="form-control" name="provideitem"
									id="exampleInputEmail1" aria-describedby="emailHelp">
							</div>
							<div class="mb-3">
								<label for="exampleInputEmail1" class="form-label">Price
										</label> <input type="text" class="form-control" name="price"
									id="exampleInputEmail1" aria-describedby="emailHelp">
							</div>
							<div class="mb-3">
								<label for="exampleInputPassword1" class="form-label">Image</label>
								<input type="file" class="form-control" name="image"
									id="exampleInputPassword1">
							</div>
							<button type="submit" name="action" value="addsubitems"
								class="btn-custom btn-custom-primary">Add Sub Items</button>
						</form>
					</div>
				</div>
			</div>
		</div>


	</div>

	<!-- Local Third-Party Libraries Script dependencies -->
	<script src="assets/libs/bootstrap/js/bootstrap.bundle.min.js"></script>
	<script src="assets/libs/apexcharts/apexcharts.min.js"></script>
	<script src="assets/libs/flatpickr/flatpickr.min.js"></script>

	<!-- Local dashboard interactions controller -->
	<script src="assets/js/dashboard.js"></script>

</body>
</html>