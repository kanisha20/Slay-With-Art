
<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.Connection" %>
<%@ page import="com.util.DBUtil" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
    
    <%
String itemid = request.getParameter("itemid");
out.println("Received itemid = " + itemid);
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Slay With Art | View Sub Items Page</title>

    <link href="css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<section id="menu">
    <div class="container">

        <div class="text-center mb-5">
            <span class="slbl">What We Offer</span>
            <h2 class="stitle">Browse <span>Sub Items</span></h2>
            <div class="sline"></div>
            <p class="sdesc mx-auto">Explore our available items.</p>
        </div>

        <div class="row g-3 justify-content-center">

            
<%
    Connection cn = new DBUtil().getConnectionData();
    String qry = "SELECT * FROM subitems WHERE itemid=?";
    PreparedStatement st = cn.prepareStatement(qry);
    st.setInt(1, Integer.parseInt(request.getParameter("itemid")));
    ResultSet rs = st.executeQuery();

    while (rs.next()) {
%>

<div class="col-sm-4 col-lg-2 mwrap" data-aos="fade-up" >
    <div class="mcard"
         data-img="<%= request.getContextPath() %>/subitemimg/<%= rs.getString(6) %>"
         data-title="<%= rs.getString(3) %>"
         data-cat="Sub Item"
         data-price="₹<%= rs.getString(5) %>"
         data-desc="<%= rs.getString(4) %>" >

        <div class="mimg" >
            <img
                src="<%= request.getContextPath() %>/subitemimg/<%= rs.getString(6) %>"
                alt="<%= rs.getString(3) %>" />
        </div>

        <div class="mbody">
            <div class="mcat">Sub Item</div>

            <div class="mtit">
                <%= rs.getString(3) %>
            </div>

            <div class="mdesc">
                <%= rs.getString(4) %>
            </div>

            <div class="mfoot">
                <div>
                    <div class="mprice">
                        ₹<%= rs.getString(5) %>
                    </div>
                </div>

                

<form action="CustomerController" method="post" style="margin:0;">
    <input type="hidden" name="action" value="addtocart">
    <input type="hidden" name="subitemid" value="<%=rs.getInt(1)%>">

    <button type="submit" class="madd" title="Add to Cart">
        <i class="fas fa-plus">+</i>
    </button>
</form>

                 
            </div>
        </div>

    </div>
</div>

<%
    }
 
    cn.close();
%>

</section>

</body>
</html>
