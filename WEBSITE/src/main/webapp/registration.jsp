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
				<h2 class="stitle">
				 <span>Registration Form</span>
				</h2>
			<div class="row g-4 align-items-start">
				<div class="col-lg-12" data-aos="fade-right">
					<div class="row g-3">
						<div class="col-sm-6">
								<input type="text"
									class="fctrl" placeholder="first name" name="firstname" />
							</div>
							<div class="col-sm-6">
								<input type="text"
									class="fctrl" placeholder="last name" name="lastname" />
							</div>
							
							<textarea rows="3" class="fctrl" cols="3" placeholder="address" name="address"></textarea>
							
							<div class="col-sm-6">
								<input type="text"
									class="fctrl" placeholder="city" name="city" />
							</div>
							<div class="col-sm-6">
							<input type="text"
									class="fctrl" placeholder="pincode" name="pincode" />
							</div>
							
							<div class="col-sm-12">
								<input type="tel"
									class="fctrl" placeholder="mobile number" name="mobno" />
							</div>
						
							<div class="col-sm-6">
								<input type="email"
									class="fctrl" placeholder="you@email.com" name="email" required/>
							</div>
							<div class="col-sm-6">
								<input type="password"
									class="fctrl" placeholder="password" name="password" 	required/>
							</div>
							<div class="col-12">
								<button class="btn-red w-100 justify-content-center" id="resBtn" value="register" name="action">
								<i> <a class="nav-link" href="login.jsp" name="action" value="login">
									Register</a></i>
								</button>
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