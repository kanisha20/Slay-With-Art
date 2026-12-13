
<%@ page import="com.model.CustomerModel" %>

<%
    CustomerModel model =
        (CustomerModel) session.getAttribute("model");

    if (model == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String msg = request.getParameter("msg");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit My Profile</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f5f5f5;
        }

        .profile-box {
            width: 400px;
            max-width: 90%;
            margin: 70px auto;
            padding: 30px;
            background: white;
            border-radius: 12px;
            box-shadow: 0 3px 15px #ccc;
            box-sizing: border-box;
        }

        h2 {
            text-align: center;
            color: #3D405B;
        }

        label {
            display: block;
            margin-top: 15px;
        }

        input {
            width: 100%;
            padding: 12px;
            margin: 10px 0;
            box-sizing: border-box;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        button {
            background: #3D405B;
            color: white;
            padding: 12px;
            border: none;
            width: 100%;
            cursor: pointer;
            border-radius: 5px;
            margin-top: 15px;
        }

        button:hover {
            background: #292c43;
        }

        .message {
            text-align: center;
        }

        .back {
            display: block;
            text-align: center;
            margin-top: 20px;
            color: #3D405B;
            text-decoration: none;
        }
    </style>
</head>

<body>

<div class="profile-box">

    <h2>Edit My Profile</h2>

    <% if ("success".equals(msg)) { %>
        <p class="message" style="color:green;">
            Profile updated successfully!
        </p>
    <% } else if ("failed".equals(msg)) { %>
        <p class="message" style="color:red;">
            Profile update failed!
        </p>
    <% } else if ("invalid".equals(msg)) { %>
        <p class="message" style="color:red;">
            Please enter valid names (maximum 25 characters).
        </p>
    <% } %>

    <form action="CustomerController" method="post">

        <input type="hidden" name="action" value="updateprofile">

        <label>First Name</label>
        <input type="text"
               name="firstname"
               value="<%= model.getFirstname() == null ? "" : model.getFirstname() %>"
               maxlength="25"
               required>

        <label>Last Name</label>
        <input type="text"
               name="lastname"
               value="<%= model.getLastname() == null ? "" : model.getLastname() %>"
               maxlength="25"
               required>

        <label>Email</label>
        <input type="email"
               value="<%= model.getEmail() == null ? "" : model.getEmail() %>"
               readonly>

        <button type="submit"><a href="cust-home.jsp">Save Changes</a></button>

    </form>

    <a href="cust-home.jsp" class="back">Back to Home</a>

</div>

</body>
</html>
