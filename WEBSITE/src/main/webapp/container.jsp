<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

	<!-- FIX 7 � GALLERY POPUP -->
	<div id="galPop">
		<div class="gpbox">
			<button class="gpclose" id="gpClose">
				<i class="fas fa-times"></i>
			</button>
			<img id="gpImg" src="" alt="" />
			<div class="gpcap">
				<h5 id="gpTitle"></h5>
				<p id="gpDesc"></p>
			</div>
			<div class="gpnav">
				<button id="gpPrev">
					<i class="fas fa-chevron-left me-1"></i>Prev
				</button>
				<button id="gpNext">
					Next <i class="fas fa-chevron-right ms-1"></i>
				</button>
			</div>
		</div>
	</div>

	<!-- BLOG -->
	<section id="blog">
		<div class="container">
			<div class="text-center mb-5" data-aos="fade-up">
				<span class="slbl">News &amp; Updates</span>
				<h2 class="stitle">
					Our Latest <span>Blog</span> Posts
				</h2>
				<div class="sline"></div>
			</div>
			<div class="row g-4">
				<div class="col-md-6 col-lg-4" data-aos="fade-up" data-aos-delay="0">
					<div class="blcard">
						<div class="blimg">
							<img src="img/blog/hamper1.jpg" alt="" />
						</div>
						<div class="bldatebdg">
								<span class="bd">20</span><span class="bm">Aug</span>
							</div>
						<div class="blbody">
							<div class="bltag">Bloom Box</div>
							<div class="bltit">
								<a href="#">A cheerful floral-themed hamper inspired by colourful handmade blooms and soft, pretty details.</a>
							</div>
							<div class="blmeta">
								<span><i class="fas fa-user"></i>Pipe-cleaner flower accents</span><span>
							</div>
							<a href="hamper.jsp" class="blmore">Read More <i
								class="fas fa-arrow-right"></i></a>
						</div>
					</div>
				</div>
				
				<div class="col-md-6 col-lg-4" data-aos="fade-up" data-aos-delay="0">
					<div class="blcard">
						<div class="blimg">
							<img src="img/blog/hamper2.jpg" alt="" />
						</div>
						<div class="bldatebdg">
								<span class="bd">12</span><span class="bm">May</span>
							</div>
						<div class="blbody">
							<div class="bltag">Paper Petals Box</div>
							<div class="bltit">
								<a href="#">A delicate art-inspired gift with lovely paper details for someone who appreciates thoughtful handmade gifts..</a>
							</div>
							<div class="blmeta">
								<span><i class="fas fa-user"></i>Pipe-cleaner flower accents</span><span>
							</div>
							<a href="hamper.jsp" class="blmore">Read More <i
								class="fas fa-arrow-right"></i></a>
						</div>
					</div>
				</div>
				
				<div class="col-md-6 col-lg-4" data-aos="fade-up" data-aos-delay="0">
					<div class="blcard">
						<div class="blimg">
							<img src="img/blog/hamper3.jpg" alt="" />
						</div>
						<div class="bldatebdg">
								<span class="bd">07</span><span class="bm">May</span>
							</div>
						<div class="blbody">
							<div class="bltag">Cutie Charm Box</div>
							<div class="bltit">
								<a href="#">A playful hamper concept with tiny clay-style treasures and adorable accessories for everyday joy.</a>
							</div>
							<div class="blmeta">
								<span><i class="fas fa-user"></i>Pipe-cleaner flower accents</span><span>
							</div>
							<a href="hamper.jsp" class="blmore">Read More <i
								class="fas fa-arrow-right"></i></a>
						</div>
					</div>
				</div>
				
			</div>
		</div>
	</section>

	<!-- ============================================================
         FIX 6 � CONTACT FORM
         ============================================================ -->
	<section id="contact-section">
		<div class="container">
			<div class="text-center mb-5" data-aos="fade-up">
				<span class="slbl">Get In Touch</span>
				<h2 class="stitle">
					Contact <span>Us</span>
				</h2>
				<div class="sline"></div>
				<p class="sdesc mx-auto" style="max-width: 480px;">Have a
					question, feedback, or want to plan a special event? We'd love to
					hear from you.</p>
			</div>
			<div class="row g-4">
				<div class="col-lg-4" data-aos="fade-right">
					<div class="ctdark">
						<h4>Let's Talk</h4>
						<p class="ctsub">We typically respond within 2 hours during
							business hours.</p>
						<div class="ctitem">
							<div class="cticon">
								<i class="fas fa-map-marker-alt"></i>
							</div>
							<div class="ctinfo">
								<strong>Address</strong><span>JivrajPark
									<br />
								</span>
							</div>
						</div>
						<div class="ctitem">
							<div class="cticon">
								<i class="fas fa-phone-alt"></i>
							</div>
							<div class="ctinfo">
								<strong>Phone</strong><span>7016956352</span>
							</div>
						</div>
						<div class="ctitem">
							<div class="cticon">
								<i class="fas fa-envelope"></i>
							</div>
							<div class="ctinfo">
								<strong>Email</strong><span>kanisha@gmail.com</span>
							</div>
						</div>
						<div class="ctitem">
							<div class="cticon">
								<i class="fas fa-clock"></i>
							</div>
							<div class="ctinfo">
								<strong>Working Hours</strong><span>Mon to Sat 11 AM - 07
									PM</span>
							</div>
						</div>
						<div class="ctsocrow">
							<a href="#"><i class="fab fa-facebook-f"></i></a> <a href="#"><i
								class="fab fa-instagram"></i></a> <a href="#"><i
								class="fab fa-twitter"></i></a> <a href="#"><i
								class="fab fa-youtube"></i></a>
						</div>
					</div>
				</div>
				<div class="col-lg-8" data-aos="fade-left">
					<div class="fcard">
						<div class="row g-3">
							<div class="col-sm-6">
								<label class="flbl">Your Name *</label><input type="text"
									class="fctrl" placeholder="" />
							</div>
							<div class="col-sm-6">
								<label class="flbl">Email Address *</label><input type="email"
									class="fctrl" placeholder="" />
							</div>
							<div class="col-sm-6">
								<label class="flbl">Phone Number</label><input type="tel"
									class="fctrl" placeholder="" />
							</div>
							<div class="col-12">
								<label class="flbl">Message *</label>
								<textarea class="fctrl" rows="5"
									placeholder=""></textarea>
							</div>
							<div class="col-12">
    <a href="cust-home.jsp" class="btn-red">
        <i class="fas fa-paper-plane"></i> Send Message
    </a>
</div>
						</div>
						<div class="sucmsg" id="ctcOk">
							<i class="fas fa-check-circle"></i>

						</div>
					</div>
				</div>
			</div>
		</div>
	</section>

</body>
</html>