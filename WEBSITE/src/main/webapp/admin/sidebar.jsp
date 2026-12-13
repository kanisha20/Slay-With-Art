<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<!-- ==========================================
         START: Sidebar Component
         Highly polished, dark-green sticky navigation
         ========================================== -->
	<div class="sidebar-wrapper" id="sidebar">
		<!-- Brand Logo / Identity -->
		<a href="index.html" class="sidebar-brand"> <i
			class="bi bi-asterisk"></i> <span>Spark Admin</span>
		</a>

		<!-- Navigation Menu -->
		<div class="flex-grow-1 overflow-y-auto">
			<!-- Group: Menu -->
			<div class="sidebar-menu-section">
				<div class="sidebar-menu-title">Menu</div>
				<ul class="sidebar-menu-list">
					<li class="sidebar-menu-item"><a href="dashboard.jsp"
						class="sidebar-menu-link active" id="menu-overview"
						title="Overview"> <i class="bi bi-grid-fill"></i> <span>Dashboard</span>
					</a></li>
				</ul>
			</div>

			<div class="sidebar-menu-section">
				<div class="sidebar-menu-title">Components</div>
				<ul class="sidebar-menu-list">
					<li class="sidebar-menu-item"><a href="additems.jsp"
						class="sidebar-menu-link" id="menu-basictables"
						title="Basic Tables"> <span>Add Items</span>
					</a></li>
					<li class="sidebar-menu-item"><a href="addsubitems.jsp"
						class="sidebar-menu-link" id="menu-uiforms"
						title="Forms and Input"> <span>Add Sub Items</span>
					</a></li>
					<li class="sidebar-menu-item"><a href="tables-basic.html"
						class="sidebar-menu-link" id="menu-basictables"
						title="Basic Tables"> <span>View Items</span>
					</a></li>
					<li class="sidebar-menu-item"><a href="ui-forms.html"
						class="sidebar-menu-link" id="menu-uiforms"
						title="Forms and Input"> <span>View Sub Items</span>
					</a></li>
				</ul>
			</div>

			<!-- Group: Pages -->
			<div class="sidebar-menu-section">
				<div class="sidebar-menu-title">Pages</div>
				<ul class="sidebar-menu-list">
					<li class="sidebar-menu-item"><a href="page-blank.html"
						class="sidebar-menu-link" id="menu-blankpage" title="Blank Page">
							<i class="bi bi-file-earmark"></i> <span>Blank Page</span>
					</a></li>
					<li class="sidebar-menu-item"><a href="page-login.html"
						class="sidebar-menu-link" id="menu-loginpage" title="Login Page">
							<i class="bi bi-box-arrow-in-right"></i> <span>Login
								Screen</span>
					</a></li>
					<li class="sidebar-menu-item"><a href="page-404.html"
						class="sidebar-menu-link" id="menu-404" title="404 Page"> <i
							class="bi bi-slash-circle"></i> <span>Error 404</span>
					</a></li>
				</ul>
			</div>
		</div>

		<!-- Sidebar Profile Card (Dynamic Footer) -->
		<div class="sidebar-profile">
			<img src="assets/images/avatar.png" alt="Administrator"
				class="sidebar-profile-img"
				onerror="this.src='https://images.unsplash.com/photo-1534528741775-53994a69daeb?q=80&w=256&auto=format&fit=crop'">
			<div class="sidebar-profile-info">
				<div class="sidebar-profile-name">Administrator</div>
				<div class="sidebar-profile-email">admin@email.com</div>
			</div>
		</div>
	</div>
	<!-- ==========================================
         END: Sidebar Component
         ========================================== -->

</body>
</html>