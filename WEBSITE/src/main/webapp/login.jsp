<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Slay With Art</title>
<meta charset="UTF-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="author" content="Sarab">
<meta name="description"
	content="Sarab - Fast Food & Restaurant HTML Template">
<title>Slay With Art | Login Page </title>
<link
	href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;700;900&family=Poppins:wght@300;400;500;600;700&family=Dancing+Script:wght@700&display=swap"
	rel="stylesheet" />
<!-- Bootstrap 5.3 -->
<link href="css/bootstrap.min.css" rel="stylesheet" />
<link href="css/aos.css" rel="stylesheet" />
<link href="css/swiper-bundle.min.css" rel="stylesheet" />
<link rel="stylesheet" href="css/all.min.css" />
<link rel="stylesheet" href="css/magnific-popup.css" />
<link rel="stylesheet" href="css/style.css" />
</head>
<body>
	<%-- <%@ include file="header.jsp"%> --%>
		<!-- RESERVATION FORM -->
		<form action="CustomerController" method="post">
	<section id="reservation">
		<div class="container">
			<div class="text-center mb-5" data-aos="fade-up">
				<span class="slbl">Do First</span>
				<h2 class="stitle">
				 <span>Login</span>
				</h2>
			<div class="row g-4 align-items-start">
				<div class="col-lg-4" data-aos="fade-right">
					<div
						style="background: var(--dark); border-radius: 18px; padding: 36px;">
						<h4 style="color: #fff; font-size: 1.3rem; margin-bottom: 8px;">Customer Registration</h4>
						<p
							style="color: rgba(255, 255, 255, .55); font-size: .85rem; margin-bottom: 26px;">Have You Register
								Or Not ? </p>
						<div class="d-flex flex-column gap-3">
							<div class="d-flex align-items-center gap-3">
								
								<div class="col-12">
								<button class="btn-red w-100 justify-content-center" id="resBtn">
									<i> <a class="nav-link" href="registration.jsp" name="action" value="registration">Creat An Account</a></i>
								</button>
							</div>
							</div>
						</div>
					</div>
				</div>
				<div class="col-lg-8" data-aos="fade-left">
					<div class="fcard">
						<div class="row g-2">
							<div class="col-sm-12">
								<label class="flbl">Email Address *</label><input type="email"
									class="fctrl" placeholder="you@email.com" name="email" required />
							</div>
							<div class="col-sm-12">
								<label class="flbl">Password *</label><input type="password"
									class="fctrl" placeholder="password" name="password" required />
							</div>
							<div class="col-12">
								<button class="btn-red w-100 justify-content-center" id="resBtn" name="action" value="login">
									<a class="nav-link" href="cust-home.jsp">Log In</a>
								</button>
							</div>
							 <a href="forgotpassword.jsp" class="slbl">Forget Password ?<a>
						</div>
					</div>
				</div>
			</div>
		</div>
	</section>
	</form>
	<%@ include file="footer.jsp"%>




	<!-- Floating cart -->
	<!-- <div class="cartfl"><i class="fas fa-shopping-cart"></i><span>My Cart</span><div class="ccount" id="cartCount">0</div></div> -->
	<!-- Back to top -->
	<button id="btt" onclick="window.scrollTo({top:0,behavior:'smooth'})">
		<i class="fas fa-chevron-up"></i>
	</button>

	<script src="js/jquery-3.7.1.min.js"></script>
	<script src="js/bootstrap.bundle.min.js"></script>
	<script src="js/aos.js"></script>
	<script src="js/swiper-bundle.min.js"></script>
	<script src="js/jquery.magnific-popup.min.js"></script>
	<script src="js/main.js"></script>
</body>
</html>