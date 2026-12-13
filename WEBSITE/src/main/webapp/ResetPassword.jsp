<%@page import="com.model.CustomerModel"%>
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
	<%@ include file="cust-header.jsp" %>
	<%-- <%@ include file="banner.jsp" %> --%>
	
	<!--================login_part Area =================-->
    <section class="login_part padding_top">
        <div class="container">
            <div class="row align-items-center">
       <%if(request.getAttribute("Otpmatch")!=null) {%>
                <div class="col-lg-6 col-md-6">
                    <div class="login_part_form">
                        <div class="login_part_form_iner">
                            <h3>Customer Reset Password</h3>
                            <form class="row contact_form" action="ForgotController" method="post">
                                
                                <div class="col-md-12 form-group p_star">
                                    <input type="password" class="form-control" id="password" name="newpassword" value=""
                                        placeholder="Password">
                                </div>
                                <br>
                                <br>
                                <div class="col-md-12 form-group p_star">
                                    <input type="password" class="form-control" id="password" name="Cpassword" value=""
                                        placeholder="Confirm Password">
                                </div>
                                <br>
                                <br>
                                <div class="col-md-12 form-group">
                                    
                                    <button type="submit" name="action" value="confirm" class="btn-red w-50 justify-content-center">
                                        Confirm
                                    </button>
                                  
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
                 <%}
else
{
	response.sendRedirect("SendOTP.jsp");
}
%>
            </div>
        </div>
    </section>
    <!--================login_part end =================-->
	
	
  <!--================login_part end =================-->
	
	
	<%@ include file="footer.jsp" %>


	<script src="js/jquery-3.7.1.min.js"></script>
	<script src="js/bootstrap.bundle.min.js"></script>
	<script src="js/aos.js"></script>
	<script src="js/swiper-bundle.min.js"></script>
	<script src="js/jquery.magnific-popup.min.js"></script>
	<script src="js/main.js"></script>
</body>
</html>