<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

	<!-- ============================================================
         NAVBAR
         ============================================================ -->
	<nav class="navbar navbar-expand-lg" id="nav">
		<div class="container">
			<a class="navbar-brand" href="#">
				<div class="blogo">
					<div class="bico">
						<i class="fas fa-utensils"></i>
					</div>
					<div>
						<div class="bname">
							Slay Wi<span>th Art</span>
						</div>
						<div class="bsub">Beautiful Art Of Pipe , Quilling And Clay</div>
					</div>
				</div>
			</a>
			<button class="navbar-toggler border-0" type="button"
				data-bs-toggle="collapse" data-bs-target="#navmenu">
				<i class="fas fa-bars"
					style="color: var(--primary); font-size: 1.35rem;"></i>
			</button>
			<div class="collapse navbar-collapse" id="navmenu">
				<ul class="navbar-nav mx-auto">
					<li class="nav-item"><a class="nav-link active" href="#hero">Home</a></li>
					<li class="nav-item"><a class="nav-link" href="#about">About</a></li>
					<li class="nav-item"><a class="nav-link" href="#menu">Menu</a></li>
					<li class="nav-item"><a class="nav-link" href="#chefs">Chefs</a></li>
					<li class="nav-item"><a class="nav-link" href="login.jsp">Login</a></li>
					<li class="nav-item"><a class="nav-link" href="registration.jsp">Registration</a></li>
					<li class="nav-item"><a class="nav-link" href="#testimonials">Reviews</a></li>
					<li class="nav-item"><a class="nav-link"
						href="#contact-section">Contact</a></li>
				</ul>
				<div class="d-flex align-items-center gap-1">
					<!-- FIX 1: Search button -->
					
					
					

					<a href="cart.jsp" class="nav-link nav-cta"><i
						class="fas fa-shopping-bag me-1"></i>Cart</a>
				</div>
			</div>
		</div>
	</nav>

	<!-- ============================================================
         HERO
         ============================================================ -->
	<section id="hero">
		<div class="hs hs1"></div>
		<div class="hs hs2"></div>
		<div class="hbgtxt">FOOD</div>
		<div class="container">
			<div class="row align-items-center g-5" style="min-height: 88vh;">
				<div class="col-lg-6">

					<h1 class="htitle">
						Delicious <span class="hl">Fast Food</span><br />for Every Moment
					</h1>
					<p class="hdesc">Experience bold flavors crafted from premium
						ingredients. From crispy burgers to gourmet pizzas - every bite is
						an adventure worth savoring.</p>
					<div class="d-flex flex-wrap gap-3 mb-2">
						<a href="#menu" class="btn-red"><i class="fas fa-utensils"></i>Explore
							Menu</a>
						<!-- FIX 2: Magnific popup video trigger -->
						<a href="https://www.youtube.com/watch?v=RXv_uIN6e-Y"
							class="magnific_popup btn-play popup-youtube">
							<div class="pico">
								<i class="fas fa-play"></i>
							</div> <span>Watch Our Story</span>
						</a>
					</div>
					<div class="hstats d-flex gap-3 flex-wrap mt-4">
						<div class="hstat">
							<span class="snum">850<em>+</em></span><small>Happy
								Customers</small>
						</div>
						<div class="sdiv"></div>
						<div class="hstat">
							<span class="snum">120<em>+</em></span><small>Menu Items</small>
						</div>
						<div class="sdiv"></div>
						<div class="hstat">
							<span class="snum">15<em>+</em></span><small>Expert Chefs</small>
						</div>
						<div class="sdiv"></div>
						<div class="hstat">
							<span class="snum">12<em>yr</em></span><small>Experience</small>
						</div>
					</div>
				</div>
				<div class="col-lg-6">
					<div style="position: relative; text-align: center;">
						<div class="hcircle">
							<img src="img\hamper.png" alt="Burger" />
						</div>
						<div class="fcard fc1">
							<div class="fcoi r">
								<i class="fas fa-fire"></i>
							</div>
							<div>
								<span class="fcnum">Hot Deal</span><span class="fcsm">30%
									off today</span>
							</div>
						</div>
						<div class="fcard fc2">
							<div class="fcoi y">
								<i class="fas fa-star"></i>
							</div>
							<div>
								<span class="fcnum">4.9/5</span><span class="fcsm">2k+
									reviews</span>
							</div>
						</div>
						<div class="fcard fc3">
							<div class="fcoi g">
								<i class="fas fa-clock"></i>
							</div>
							<div>
								<span class="fcnum">20 min</span><span class="fcsm">Fast
									delivery</span>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</section>
</body>
</html>