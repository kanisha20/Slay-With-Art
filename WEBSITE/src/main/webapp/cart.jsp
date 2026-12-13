
<%@ page import="com.dao.CustomerDao" %>
<%@ page import="com.model.CustomerModel" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.util.Locale" %>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%!
    private String money(double amount) {
        return String.format(Locale.US, "%,.2f", amount);
    }
%>

<%
CustomerModel model = (CustomerModel) session.getAttribute("model");

if (model == null) {
    response.sendRedirect("login.jsp");
    return;
}

CustomerDao dao = new CustomerDao();

List<Map<String, Object>> cartItems =
        dao.getCartItems(model.getCustomerid());

@SuppressWarnings("unchecked")
Map<String, Map<String, Object>> hamperCart =
        (Map<String, Map<String, Object>>) session.getAttribute("hamperCart");

double regularTotal = 0;
double hamperTotal = 0;

int regularCount = 0;
int hamperCount = 0;

if (cartItems != null) {
    for (Map<String, Object> item : cartItems) {
        Object p = item.get("price");
        Object q = item.get("quantity");

        if (p instanceof Number && q instanceof Number) {
            regularTotal += ((Number) p).doubleValue()
                    * ((Number) q).intValue();

            regularCount += ((Number) q).intValue();
        }
    }
}

if (hamperCart != null) {
    for (Map<String, Object> item : hamperCart.values()) {
        Object p = item.get("price");
        Object q = item.get("quantity");

        if (p instanceof Number && q instanceof Number) {
            hamperTotal += ((Number) p).doubleValue()
                    * ((Number) q).intValue();

            hamperCount += ((Number) q).intValue();
        }
    }
}

double grandTotal = regularTotal + hamperTotal;
int totalItems = regularCount + hamperCount;
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Slay With Art | Cart Page</title>

    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700;800&family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <link href="css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/all.min.css">

    <style>
        :root {
            --red: #e9271b;
            --ink: #202020;
            --cream: #f8f4ef;
            --muted: #77716d;
        }

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            background: var(--cream);
            color: var(--ink);
            font-family: 'Poppins', sans-serif;
        }

        .topbar {
            background: #fff;
            box-shadow: 0 4px 20px #0000000d;
            padding: 18px 0;
        }

        .brand {
            font: 800 1.45rem 'Playfair Display', serif;
            color: var(--ink);
            text-decoration: none;
        }

        .brand span,
        .heading h1 span {
            color: var(--red);
        }

        .cart-wrap {
            max-width: 1100px;
            margin: 38px auto;
            padding: 0 16px;
        }

        .cart-panel {
            background: #fff;
            border-radius: 20px;
            padding: clamp(18px, 3vw, 32px);
            box-shadow: 0 12px 35px #2222220d;
            margin-bottom: 22px;
        }

        .heading {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            flex-wrap: wrap;
            margin-bottom: 22px;
        }

        .heading h1 {
            font: 800 clamp(1.8rem, 3vw, 2.5rem) 'Playfair Display', serif;
            margin: 0;
        }

        .section-title {
            font: 700 1.35rem 'Playfair Display', serif;
            margin: 0 0 10px;
        }

        .item-row {
            display: grid;
            grid-template-columns: minmax(0, 1fr) auto;
            gap: 18px;
            align-items: center;
            padding: 20px 0;
            border-bottom: 1px solid #eee5dc;
        }

        .item-name {
            font-weight: 700;
            font-size: 1.03rem;
            overflow-wrap: anywhere;
        }

        .item-price {
            color: var(--red);
            font-weight: 700;
            margin-top: 5px;
        }

        .qty {
            display: flex;
            align-items: center;
            gap: 8px;
            margin-top: 10px;
            flex-wrap: wrap;
        }

        .qty form {
            display: inline-flex;
            margin: 0;
        }

        .qty-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            border: 1px solid #ddd;
            background: #fff;
            border-radius: 6px;
            width: 34px;
            height: 34px;
            line-height: 1;
            cursor: pointer;
            font-size: 18px;
        }

        .qty-btn:hover {
            background: #fff2ef;
            border-color: #efb8ad;
            color: var(--red);
        }

        .qty-btn:disabled {
            opacity: 0.45;
            cursor: not-allowed;
        }

        .btn-red,
        .btn-outline {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            border-radius: 8px;
            padding: 11px 17px;
            font-weight: 600;
            text-decoration: none;
            cursor: pointer;
            font-family: inherit;
            white-space: nowrap;
        }

        .btn-red {
            border: 0;
            background: var(--red);
            color: #fff;
        }

        .btn-red:hover {
            background: #c91f15;
            color: #fff;
        }

        .btn-outline {
            background: #fff;
            border: 1px solid #efb8ad;
            color: var(--red);
        }

        .btn-outline:hover {
            background: #fff2ef;
            color: var(--red);
        }

        .empty {
            text-align: center;
            padding: 32px 15px;
        }

        .empty i {
            font-size: 2.3rem;
            color: var(--red);
            margin-bottom: 14px;
        }

        .empty h2 {
            font: 700 1.55rem 'Playfair Display', serif;
        }

        .grand-total {
            background: #fff;
            border-radius: 16px;
            padding: 22px 26px;
            box-shadow: 0 8px 25px #2222220a;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 16px;
            flex-wrap: wrap;
            margin-bottom: 40px;
        }

        .grand-total strong {
            font-size: 1.65rem;
            color: var(--red);
        }

        .total-breakdown {
            color: var(--muted);
            font-size: 0.9rem;
        }

        .actions {
            display: flex;
            gap: 10px;
            align-items: center;
            flex-wrap: wrap;
        }
        
.customer-details {
    display: block;
}

.customer-info h2 {
    color: #e9271b;
    font-weight: 700;
    font-size: 28px;
    margin-bottom: 5px;
}

#addressForm label {
    display: block;
    font-weight: 600;
    margin-top: 12px;
}

#addressForm input {
    width: 100%;
    max-width: 450px;
    padding: 11px 14px;
    border: 1px solid #eadbd5;
    border-radius: 9px;
    margin-top: 6px;
    outline: none;
    font-family: 'Poppins', sans-serif;
}

#addressForm input:focus {
    border-color: #e9271b;
    box-shadow: 0 0 5px #e9271b30;
}
        

        @media (max-width: 600px) {
            .item-row {
                grid-template-columns: minmax(0, 1fr);
                gap: 14px;
            }

            .item-actions {
                display: flex;
                justify-content: space-between;
                align-items: center;
                gap: 12px;
                text-align: left !important;
            }

            .item-actions .mb-3 {
                margin-bottom: 0 !important;
            }

            .grand-total {
                padding: 18px;
            }

            .actions {
                width: 100%;
            }

            .actions > a,
            .actions > form {
                flex: 1;
            }

            .actions > form button {
                width: 100%;
            }
        }
    </style>
</head>

<body>

<header class="topbar">
    <div class="container d-flex align-items-center justify-content-between gap-3 flex-wrap">

        <a class="brand" href="hamper.jsp">
            Slay <span>With Art</span>
        </a>

        <div class="d-flex gap-2 flex-wrap">
            <a class="btn-outline" href="cust-home.jsp">
                <i class="fas fa-arrow-left"></i>
                Shop Items
            </a>

            <a class="btn-outline" href="hamper.jsp">
                <i class="fas fa-gift"></i>
                Explore Spacial Hampers
            </a>
        </div>

    </div>
</header>



<main class="cart-wrap">

 
<section class="grand-total customer-details">

    <div class="customer-info">

        <strong class="slbl"><%= model.getFirstname() %></strong>

        <div class="text-muted">
            Mobile: <%= model.getMobno() %>
        </div>

        <div class="d-flex flex-wrap gap-3 text-muted">
            <span>Address: <%= model.getAddress() %></span>
            <span>City: <%= model.getCity() %></span>
            <span>Pincode: <%= model.getPincode() %></span>
        </div>

        <button type="button" class="btn-outline mt-3"
                onclick="showAddressForm()">
            <i class="fas fa-edit"></i> Edit Address
        </button>

        <form action="CustomerController" method="post"
              id="addressForm" style="display:none; margin-top:20px;">

            <input type="hidden" name="action" value="updateaddress">

            <label>Address</label>
            <input type="text" name="address"
                   value="<%= model.getAddress() %>" required>

            <label>City</label>
            <input type="text" name="city"
                   value="<%= model.getCity() %>" required>

            <label>Pincode</label>
            <input type="text" name="pincode"
                   value="<%= model.getPincode() %>"
                   maxlength="6" pattern="[0-9]{6}" required>

            <div class="mt-3">
                <button type="submit" class="btn-red">
                    <i class="fas fa-save"></i> Save Address
                </button>

                <button type="button" class="btn-outline"
                        onclick="hideAddressForm()">
                    Cancel
                </button>
            </div>

        </form>

    </div>

</section>
<%
String updated = request.getParameter("updated");

if ("success".equals(updated)) {
%>
    <p style="color:green; font-weight:bold;">
        <i class="fas fa-check-circle"></i>
        Address updated successfully!
    </p>
<%
} else if ("failed".equals(updated)) {
%>
    <p style="color:red; font-weight:bold;">
        Address update failed. Please try again.
    </p>
<%
}
%>

<script>
function showAddressForm() {
    document.getElementById("addressForm").style.display = "block";
}

function hideAddressForm() {
    document.getElementById("addressForm").style.display = "none";
}
</script>

	  <%--  --%>
	
    <section class="cart-panel">

        <div class="heading">
            <h1>Your <span>Shopping Cart</span></h1>

            <span class="text-muted">
                <%= totalItems %> item(s) total
            </span>
        </div>

        <p class="text-muted">
            Your regular products and spacial hampers are displayed together.
        </p>

        <% if ((cartItems == null || cartItems.isEmpty())
                && (hamperCart == null || hamperCart.isEmpty())) { %>

            <div class="empty">
                <i class="fas fa-shopping-basket"></i>

                <h2>Your cart is empty</h2>

                <p class="text-muted">
                    Add products or hampers to get started.
                </p>

                <a class="btn-red" href="cust-home.jsp">
                    Continue Shopping
                </a>
            </div>

        <% } else { %>

            <!-- REGULAR PRODUCTS -->

            <% if (cartItems != null && !cartItems.isEmpty()) { %>

                <h2 class="section-title">
                    <i class="fas fa-shopping-basket"></i>
                    Regular Items
                </h2>

                <% for (Map<String, Object> item : cartItems) {

                    int cartid =
                        ((Number) item.get("cartid")).intValue();

                    String itemName =
                        String.valueOf(item.get("subitemname"));

                    double price =
                        ((Number) item.get("price")).doubleValue();

                    int quantity =
                        ((Number) item.get("quantity")).intValue();

                    double subtotal = price * quantity;
                %>

                    <article class="item-row">

                        <div>
                            <div class="item-name">
                                <%= itemName %>
                            </div>

                            <div class="item-price">
                                ₹<%= money(price) %> each
                            </div>

                            <div class="qty">

                                <form action="CustomerController" method="post">
                                    <input type="hidden" name="action" value="updatequantity">
                                    <input type="hidden" name="cartid" value="<%= cartid %>">
                                    <input type="hidden" name="quantity" value="<%= quantity - 1 %>">

                                    <button class="qty-btn"
                                            type="submit"
                                            <%= quantity <= 1 ? "disabled" : "" %>>
                                        −
                                    </button>
                                </form>

                                <span>
                                    Qty: <strong><%= quantity %></strong>
                                </span>

                                <form action="CustomerController" method="post">
                                    <input type="hidden" name="action" value="updatequantity">
                                    <input type="hidden" name="cartid" value="<%= cartid %>">
                                    <input type="hidden" name="quantity" value="<%= quantity + 1 %>">

                                    <button class="qty-btn"
                                            type="submit"
                                            <%= quantity >= 99 ? "disabled" : "" %>>
                                        +
                                    </button>
                                </form>

                            </div>
                        </div>

                        <div class="item-actions text-end">

                            <div class="fw-bold mb-3">
                                ₹<%= money(subtotal) %>
                            </div>

                            <form action="CustomerController"
                                  method="post"
                                  onsubmit="return confirm('Remove this item from your cart?');">

                                <input type="hidden" name="action" value="removeitem">
                                <input type="hidden" name="cartid" value="<%= cartid %>">

                                <button class="btn-outline" type="submit">
                                    <i class="fas fa-trash"></i>
                                    Remove
                                </button>
                            </form>

                        </div>

                    </article>

                <% } %>

            <% } %>

            <!-- HAMPERS -->

            <% if (hamperCart != null && !hamperCart.isEmpty()) { %>

                <h2 class="section-title mt-4">
                    <i class="fas fa-gift"></i>
                   Spacial Hamper Items
                </h2>

                <% for (Map<String, Object> item : hamperCart.values()) {

                    String id = String.valueOf(item.get("id"));
                    String name = String.valueOf(item.get("name"));

                    double price =
                        ((Number) item.get("price")).doubleValue();

                    int quantity =
                        ((Number) item.get("quantity")).intValue();

                    double subtotal = price * quantity;
                %>

                    <article class="item-row">

                        <div>
                            <div class="item-name">
                                <%= name %>
                                <span class="text-muted small">(Hamper)</span>
                            </div>

                            <div class="item-price">
                                ₹<%= money(price) %> each
                            </div>

                            <div class="qty">

                                <form action="CustomerController" method="post">
                                    <input type="hidden" name="action" value="updatehamperquantity">
                                    <input type="hidden" name="hamperId" value="<%= id %>">
                                    <input type="hidden" name="quantity" value="<%= quantity - 1 %>">

                                    <button class="qty-btn"
                                            type="submit"
                                            <%= quantity <= 1 ? "disabled" : "" %>>
                                        −
                                    </button>
                                </form>

                                <span>
                                    Qty: <strong><%= quantity %></strong>
                                </span>

                                <form action="CustomerController" method="post">
                                    <input type="hidden" name="action" value="updatehamperquantity">
                                    <input type="hidden" name="hamperId" value="<%= id %>">
                                    <input type="hidden" name="quantity" value="<%= quantity + 1 %>">

                                    <button class="qty-btn"
                                            type="submit"
                                            <%= quantity >= 99 ? "disabled" : "" %>>
                                        +
                                    </button>
                                </form>

                            </div>
                        </div>

                        <div class="item-actions text-end">

                            <div class="fw-bold mb-3">
                                ₹<%= money(subtotal) %>
                            </div>

                            <form action="CustomerController"
                                  method="post"
                                  onsubmit="return confirm('Remove this hamper?');">

                                <input type="hidden" name="action" value="removehamper">
                                <input type="hidden" name="hamperId" value="<%= id %>">

                                <button class="btn-outline" type="submit">
                                    <i class="fas fa-trash"></i>
                                    Remove
                                </button>
                            </form>

                        </div>

                    </article>

                <% } %>

            <% } %>

        <% } %>

    </section>

    <!-- TOTAL AND EXISTING CHECKOUT BUTTON -->

    <section class="grand-total">

        <div>
            <div class="text-muted">Total Amount</div>

            <strong>₹<%= money(grandTotal) %></strong>
        </div>

        <div class="total-breakdown">
            <div>
                Regular items: ₹<%= money(regularTotal) %>
            </div>

            <div>
                Spacial Hampers: ₹<%= money(hamperTotal) %>
            </div>

            <div>
                <%= regularCount %> regular item(s) +
                <%= hamperCount %> spacial hamper item(s)
            </div>
        </div>

        <div class="actions">

            <a class="btn-outline" href="cust-home.jsp">
                Continue Shopping
            </a>

            <% if (totalItems > 0) { %>

                <form action="CustomerController"
                      method="post"
                      class="m-0">

                    <input type="hidden"
                           name="action"
                           value="checkout">

                    <button class="btn-red" type="submit">
                        <i class="fas fa-lock"></i>
                        Checkout
                    </button>

                </form>

            <% } %>

        </div>

    </section>

</main>

</body>
</html>
