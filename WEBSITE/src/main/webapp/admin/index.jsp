<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Login Screen - Spark Admin Premium Bootstrap 5 Admin
	Dashboard Template</title>

<!-- SEO Optimization -->
<meta name="description"
	content="Login Screen - Spark Admin Premium Bootstrap 5 Admin Dashboard Template">
<meta name="author" content="Spark Admin Team">

<!-- Favicon -->
<link rel="icon" type="image/png" href="assets/images/favicon.ico">

<!-- Local Third-Party Libraries (100% Offline Compatible) -->
<link rel="stylesheet"
	href="assets/libs/bootstrap/css/bootstrap.min.css">
<link rel="stylesheet"
	href="assets/libs/bootstrap-icons/bootstrap-icons.css">

<!-- Main Design System & Custom Stylesheet -->
<link rel="stylesheet" href="assets/css/main.css">
</head>
<body>

	<!-- ==========================================
         START: Authentication Container & Login Card
         ========================================== -->
	<div class="login-wrapper">
		<!-- Glowing background shapes for modern visual appearance -->
		<div class="login-bg-shape login-bg-shape-1"></div>
		<div class="login-bg-shape login-bg-shape-2"></div>

		<!-- Main centered login card -->
		<div class="login-card">

			<!-- Brand Identity -->
			<a href="dashboard.jsp" class="login-brand text-decoration-none">
				<i class="bi bi-asterisk"></i> <span>Admin</span>
			</a>

			
			<!-- Login Form -->
			<form action="../AdminController" method="post" id="loginForm"
				class="needs-validation" novalidate>

				<!-- Email Input Group -->
				<div class="login-form-group">
					<label for="email" class="login-form-label">User Name</label>
					<div class="login-input-group">
						<i class="bi bi-envelope input-icon"></i> <input type="text"
							id="email" class="login-input" placeholder="username"
							name="username" required>
					</div>
				</div>

				<!-- Password Input Group -->
				<div class="login-form-group">
					<label for="password" class="login-form-label">Password</label>
					<div class="login-input-group">
						<i class="bi bi-shield-lock input-icon"></i> <input type="text"
							id="password" class="login-input login-input-password"
							placeholder="password" name="password" required>
						
					</div>
				</div>

				<!-- Submit Button -->
				<button type="submit" class="btn-login" id="btn-submit" name="action" value="login">
					<span>Log In</span> <i class="bi bi-arrow-right"></i>
				</button>

			</form>

			<!-- Local Bootstrap bundle -->
			<script src="assets/libs/bootstrap/js/bootstrap.bundle.min.js"></script>

			<!-- Custom Authentication interactions script -->
			<script src="assets/js/auth.js"></script>
</body>
</html>
