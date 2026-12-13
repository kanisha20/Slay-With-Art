
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*"%>

<%
String name = request.getParameter("val");

if (name == null || name.trim().isEmpty()) {
    return;
}

try {
    Class.forName("com.mysql.jdbc.Driver");

    try (Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/website", "root", "");
         PreparedStatement ps = con.prepareStatement(
            "SELECT * FROM subitems WHERE subitemname LIKE ?")) {

        // Search the word anywhere in the product name
        ps.setString(1, "%" + name.trim() + "%");

        try (ResultSet rs = ps.executeQuery()) {
            boolean found = false;

            while (rs.next()) {
                found = true;

                int itemId = rs.getInt("itemid");
                String subitemName = rs.getString("subitemname");

                out.print("<div style='padding:8px;border-bottom:1px solid #ddd;'>");
                out.print("<a style='display:block;text-decoration:none;color:#333;' href='viewsubitem.jsp?itemid="
                    + itemId + "'>");
                out.print(subitemName);
                out.print("</a>");
                out.print("</div>");
            }

            if (!found) {
                out.print("<p>No record found!</p>");
            }
        }
    }
} catch (Exception e) {
    application.log("AJAX item search failed", e);
    out.print("<p>Unable to search items. Please try again.</p>");
}
%>
