<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<script>
	var request=new XMLHttpRequest();

	function searchInfo() {
	    var name = document.forms["vinform"].elements["name"].value;
	    var searchBox = document.getElementById("search");

	    if (name.trim() === "") {
	        searchBox.innerHTML = "";
	        return;
	    }

	    var request = new XMLHttpRequest();

	    request.onreadystatechange = function() {
	        if (request.readyState === 4) {
	            if (request.status === 200) {
	                searchBox.innerHTML = request.responseText;
	            } else {
	                searchBox.innerHTML = "Search failed. Please try again.";
	            }
	        }
	    };

	    request.open(
	        "GET",
	        "AjaxSearch.jsp?val=" + encodeURIComponent(name),
	        true
	    );

	    request.send();
	}

</script>
</head>
<body>

	<!-- ============================================================
         NAVBAR
         ============================================================ -->
	<nav class="navbar navbar-expand-lg" id="nav">
		<div class="container">
			<a class="navbar-brand" href="#">
				<div class="blogo">
					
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
					<li class="nav-item"><a class="nav-link"href="#contact-section">Contact</a></li>
					<!-- <li class="nav-item"><a class="nav-link" href="registration.jsp">Registration</a></li>
					<li class="nav-item"><a class="nav-link" href="login.jsp">Login</a></li>
					<li class="nav-item"><a class="nav-link"href="login.jsp">Logout</a></li> -->
				</ul>
				<div class="d-flex align-items-center gap-1">
					<!-- FIX 1: Search button -->
					
					
					<%-- <div class="dropdown ms-2">
						 <span class="slbl" data-bs-toggle="dropdown" 
							class="navbar-profile-name d-none d-md-inline">
							Welcome , <%= session.getAttribute("firstname") %></span>
					</div> --%>
				
				
<div class="dropdown ms-2">

    <span class="slbl navbar-profile-name"
          data-bs-toggle="dropdown"
          aria-expanded="false"
          style="cursor: pointer;">

        Welcome, <%= session.getAttribute("firstname") %> ▼

    </span>

    <ul class="dropdown-menu dropdown-menu-end">

        <li>
            <a class="dropdown-item text-danger" href="editProfile.jsp">
                <i class="fa fa-sign-out-alt me-2"></i>
                Edit Profile
            </a>
        </li>

        <li><hr class="dropdown-divider"></li>

        <li>
            <a class="dropdown-item text-danger" href="login.jsp">
                <i class="fa fa-sign-out-alt me-2"></i>
                Logout
            </a>
        </li>

    </ul>

</div>
				
<form name="vinform" onsubmit="return false;">
	<button id="navSearchBtn" title="Search">
						<i class="fas fa-search"></i>
					</button>
    <input type="text"
           name="name"
           placeholder=""
           autocomplete="off"
           onkeyup="searchInfo()">

    <div id="search"></div>
</form>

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
		
		<div class="container">
			<div class="row align-items-center g-5" style="min-height: 88vh;">
				<div class="col-lg-6">

					<h1 class="htitle">
						Turn Your <span class="hl">Imagination</span><br />Into Art!
					</h1>
					<p class="hdesc">Welcome to Slay With Art, where creativity meets cuteness! 
					Discover a beautiful collection of handmade creations crafted with love, 
					imagination, and a little sparkle. From colorful pipe cleaner flowers to 
					delicate quilling designs and adorable clay creations, every piece tells its own story.</p>
					<div class="d-flex flex-wrap gap-3 mb-2">
						<a href="hamper.jsp"  value="action" class="btn-red"></i>Special Hampers</a>
						<!-- FIX 2: Magnific popup video trigger -->
						<a href="https://youtu.be/luUFN4FQfcU?si=ACAuEkl9AaYD-yMg"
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
							<span class="snum">3<em></em></span><small>Main Items</small>
						</div>
						<div class="sdiv"></div>
						<div class="hstat">
							<span class="snum">10<em>+</em></span><small>Sub Items</small>
						</div>
						<div class="sdiv"></div>
						<div class="hstat">
							<span class="snum">Hampers<em></em></span><small>Customizable Also Available</small>
						</div>
					</div>
				</div>
				<div class="col-lg-6">
					<div style="position: relative; text-align: center;">
						<div class="hcircle">
							<img src="img/bannerr.png" alt="Burger" />
						</div>
						
						
					</div>
				</div>
			</div>
		</div>
	</section>
</body>
</html>