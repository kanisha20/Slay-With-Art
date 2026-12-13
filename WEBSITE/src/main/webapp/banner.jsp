<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="com.util.DBUtil"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

	<!-- CATEGORY -->
	<section id="category">
		<div class="container">
			<div class="text-center mb-5" data-aos="fade-up">
				<span class="slbl">What We Offer</span>
				<h2 class="stitle">
					Browse by <span>Category</span>
				</h2>
				<div class="sline"></div>
				<p class="sdesc mx-auto" style="max-width: 480px;">Discover our collection of handmade
				 art, crafted with love, creativity, and attention to every little detail. 
				 From colorful flowers to delicate paper designs and adorable clay creations, 
				 find something special just for you!</p>
			</div>
			
			
<div class="row g-3 justify-content-center">
    <%
        Connection cn = new DBUtil().getConnectionData();
        String qry = "SELECT * FROM items";
        PreparedStatement st = cn.prepareStatement(qry);
        ResultSet rs = st.executeQuery();

        while (rs.next()) {
    %>

        <div class="col-6 col-sm-4 col-md-3 col-lg-2">
        <a href="viewsubitem.jsp?itemid=<%= rs.getInt(1) %>" 
        class="category-link">
            <div class="catcard">
                <img class="catimg"
                     src="<%= request.getContextPath() %>/itemimg/<%= rs.getString(3) %>"
                     alt="<%= rs.getString(2) %>" />

                <div class="catnm"><%= rs.getString(2) %></div>
                <div class="catct">Main Item</div>
            </div>
            </a>
        </div>

    <%
        }
        cn.close();
    %>
</div>

		</div>
	</section>
	<!-- ABOUT -->
	<section id="about">
		<div class="container">
			<div class="row align-items-center g-5">
				<div class="col-lg-5" data-aos="fade-right">
					<div class="astack">
						<div class="aexp">
							<span class="anum">3+</span><small>Years of<br />Excellence
							</small>
						</div>
						<div class="amain">
							<img src="img/p2.jpeg" alt="Restaurant" />
						</div>
						<div class="asm">
							<img src="img/hamper.png" alt="" />
						</div>
					</div>
				</div>
				<div class="col-lg-7" data-aos="fade-left">
					<span class="slbl">Our Story</span>
					<h2 class="stitle text-start">
						At Slay With Art, your imagination leads the way!  <br /> 
						<span>Pipe Cleaner Art, Quilling Art, and Clay Art.</span>
					</h2>
					<div class="sline lft"></div>
					<p class="sdesc mb-4">Find Your Favorite!

Explore our available designs, choose your favorite creation, and bring a little handmade happiness into your life.</p>
					<div class="mb-4">
						<div class="fti">
							<div>
								<h6>Pipe Cleaner Art</h6>
								<p>Beautiful handmade flowers, colorful bouquets, cute animals, and decorative creations to brighten your day.</p>
							</div>
						</div>
						<div class="fti">
							<div>
								<h6>Quilling Art</h6>
								<p>Elegant paper flowers, personalized name frames, handmade greeting cards, and intricate paper designs.</p>
							</div>
						</div>
						<div class="fti">
							<div>
								<h6>Clay Art</h6>
								<p>Cute clay charms, personalized keychains, miniature food designs, and unique handmade accessories.</p>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</section>
	<!-- ============================================================
         FIX 4 � MENU DETAIL POPUP MODAL
         ============================================================ -->
	<div id="menuPop">
		<div class="mpbox">
			<button class="mpclose" id="mpClose">
				<i class="fas fa-times"></i>
			</button>
			<div class="mpimg">
				<img id="mpImg" src="" alt="" />
			</div>
			<div class="mpbody">
				<div id="mpCat"></div>
				<div id="mpTitle"></div>
				<div id="mpStars"></div>
				<div id="mpDesc"></div>
				<div id="mpPrice"></div>
				<div class="mpmeta" id="mpMeta"></div>
				<div class="mpqty">
					<button class="mpqbtn" id="mpMinus">-</button>
					<span class="mpqnum" id="mpQnum">1</span>
					<button class="mpqbtn" id="mpPlus">+</button>
					<span style="font-size: .82rem; color: #aaa; margin-left: 9px;">portion</span>
				</div>
				<div class="mptags" id="mpTags"></div>
				<button class="mpaddcart" id="mpAddCart">
					<i class="fas fa-shopping-cart"></i>Add to Cart
				</button>
			</div>
		</div>
	</div>
	<!-- SPECIAL OFFER -->
	<section id="special">
		<div class="spbg"></div>
		<div class="container" style="position: relative; z-index: 2;">
			<div class="row align-items-center g-5">
				<div class="col-lg-6" data-aos="fade-right">
					<div class="sptag">
						<i class="fas fa-bolt me-1"></i>Limited Time Offer
					</div>
					<h2 class="sptitle">
						Our 3rd 
						<span>Anniversary </span> Celebration!
					</h2>
					<p class="spdesc">Three years of art, love, and creativity deserve 
					something special! To celebrate our 3 beautiful years, Slay With Art
					 brings you an amazing offer on our handmade creations.</p>
					<div class="cdwrap">
						<div class="cditem">
							<span class="cdnum" id="cdH">08</span><span class="cdlbl">Hours</span>
						</div>
						<div class="cditem">
							<span class="cdnum" id="cdM">45</span><span class="cdlbl">Minutes</span>
						</div>
						<div class="cditem">
							<span class="cdnum" id="cdS">30</span><span class="cdlbl">Seconds</span>
						</div>
					</div>
					<a href="hamper.jsp" name="action" class="btn-red"></i>Check Via Hampers...</a>
				</div>
				<div class="col-lg-6" data-aos="fade-left">
					<div class="spimgw">
						<div class="spglow"></div>
						<div class="sppbdg">
							<span class="old">₹ 1500</span><span class="np">₹ 1000</span>
						</div>
						<img src="img/c5.jpeg" alt="Special Burger" />
					</div>
				</div>
			</div>
		</div>
	</section>
</body>
</html>