
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Sweet Payment | Slay With Art</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: "Segoe UI", Arial, sans-serif;
    background: #fff8f1;
    color: #242020;
    min-height: 100vh;
}

/* Header */
.navbar {
    background: #ffffff;
    padding: 18px 7%;
    display: flex;
    justify-content: space-between;
    align-items: center;
    box-shadow: 0 5px 20px rgba(60, 35, 20, 0.08);
}

.logo {
    font-family: Georgia, serif;
    font-size: 30px;
    font-weight: bold;
}

.logo span {
    color: #e92316;
}

.logo small {
    display: block;
    font-family: Arial, sans-serif;
    font-size: 9px;
    letter-spacing: 3px;
    color: #aaa;
    margin-top: 3px;
}

.nav-note {
    color: #e92316;
    font-size: 14px;
}

/* Main section */
.payment-wrapper {
    min-height: calc(100vh - 90px);
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 40px 18px;
    background:
        radial-gradient(circle at 15% 20%,
        #ffe7dc 0, transparent 30%),
        radial-gradient(circle at 90% 80%,
        #ffe2e0 0, transparent 28%),
        #fff8f1;
}

.payment-card {
    width: 100%;
    max-width: 470px;
    background: #ffffff;
    border-radius: 28px;
    padding: 38px 34px;
    text-align: center;
    box-shadow: 0 18px 55px rgba(110, 48, 35, 0.12);
    border: 1px solid #fff0e8;
}

.heart {
    width: 76px;
    height: 76px;
    margin: 0 auto 20px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 24px;
    background: #fff0e9;
    color: #e92316;
    font-size: 35px;
    box-shadow: 0 8px 20px rgba(233, 35, 22, 0.10);
}

h1 {
    font-family: Georgia, serif;
    font-size: 34px;
    margin-bottom: 12px;
    line-height: 1.2;
}

h1 span {
    color: #e92316;
}

.subtitle {
    color: #858080;
    font-size: 14px;
    line-height: 1.7;
    margin-bottom: 27px;
}

/* Amount box */
.amount-box {
    background: #fff8f3;
    border: 1px dashed #f0b5a8;
    border-radius: 18px;
    padding: 20px;
    margin-bottom: 24px;
}

.amount-label {
    color: #8b8280;
    font-size: 13px;
    margin-bottom: 8px;
}

.amount-value {
    color: #e92316;
    font-family: Georgia, serif;
    font-size: 36px;
    font-weight: bold;
    overflow-wrap: anywhere;
}

/* Pay button */
.pay-btn {
    width: 100%;
    padding: 17px;
    border: none;
    border-radius: 50px;
    background: linear-gradient(135deg, #f33122, #c91c12);
    color: #ffffff;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
    box-shadow: 0 10px 22px rgba(220, 37, 23, 0.24);
    transition: transform 0.2s, box-shadow 0.2s;
}

.pay-btn:hover {
    transform: translateY(-3px);
    box-shadow: 0 14px 27px rgba(220, 37, 23, 0.32);
}

.pay-btn:disabled {
    opacity: 0.65;
    cursor: wait;
    transform: none;
}

.secure-note {
    margin-top: 19px;
    font-size: 12px;
    color: #898080;
}

.secure-note span {
    color: #23835b;
    font-weight: bold;
}

.payment-footer {
    margin-top: 27px;
    padding-top: 19px;
    border-top: 1px solid #f4e9e3;
    color: #a19a96;
    font-size: 12px;
}

.error-message {
    color: #d51f16;
    font-size: 13px;
    margin: 0 0 15px;
    overflow-wrap: anywhere;
}

@media (max-width: 480px) {
    .navbar {
        padding: 15px 20px;
    }

    .logo {
        font-size: 25px;
    }

    .nav-note {
        font-size: 12px;
    }

    .payment-card {
        padding: 30px 22px;
        border-radius: 23px;
    }

    h1 {
        font-size: 29px;
    }
}
</style>

<script src="https://checkout.razorpay.com/v1/checkout.js"></script>

<script>
var RazorpayOrderId;

async function CreateOrderID() {
    const price = Number(document.getElementById("amount").value);
    const errorBox = document.getElementById("errorMessage");
    const payButton = document.getElementById("payButton");

    errorBox.textContent = "";

    if (!Number.isFinite(price) || price <= 0) {
        errorBox.textContent = "Please check the payment amount.";
        return;
    }

    payButton.disabled = true;
    payButton.textContent = "Preparing Secure Payment...";

    try {
        const response = await fetch(
            "OrderCreation?amount=" + encodeURIComponent(price)
        );

        if (!response.ok) {
            throw new Error("Order creation failed. HTTP " + response.status);
        }

        const orderId = (await response.text()).trim();

        if (!orderId.startsWith("order_")) {
            throw new Error("Invalid order ID returned: " + orderId);
        }

        RazorpayOrderId = orderId;
        OpenCheckOut();

    } catch (error) {
        console.error(error);
        errorBox.textContent = error.message;
    } finally {
        payButton.disabled = false;
        payButton.textContent = "♥  Pay Securely Now";
    }
}

function OpenCheckOut() {
    var price = Number(document.getElementById("amount").value);

    var options = {
        "key": "rzp_test_TneuN1K8li0vzk",
        "amount": Math.round(price * 100),
        "currency": "INR",
        "name": "Slay With Art",
        "description": "Your Order Payment",
        "order_id": RazorpayOrderId,

        "callback_url":
            "http://localhost:8080/WEBSITE/cust-home.jsp",

        "prefill": {
            "name": "rahul sanghavi",
            "email": "rahulsanghavi.tops@gmail.com",
            "contact": "9016545414"
        },

        "notes": {
            "address": "s.nagar"
        },

        "theme": {
            "color": "#e92316"
        },

        "modal": {
            "ondismiss": function() {
                document.getElementById("errorMessage").textContent =
                    "Payment window closed. You can try again.";
            }
        }
    };

    var rzp1 = new Razorpay(options);

    rzp1.on("payment.failed", function(response) {
        console.error("Payment failed:", response.error);

        document.getElementById("errorMessage").textContent =
            response.error.description || "Payment failed. Please try again.";
    });

    rzp1.open();
}
</script>
</head>

<body>

<header class="navbar">
    <div class="logo">
        Slay With Art<span></span>
        <small>Beautiful Art Of Pipe , Quilling And Clay</small>
    </div>

    <div class="nav-note">Made with ♥ for you</div>
</header>

<main class="payment-wrapper">
    <section class="payment-card">

        <div class="heart">♥</div>

        <h1>Almost <span>There!</span></h1>

        <p class="subtitle">
            Just one little step left.<br>
            Complete your payment and enjoy your order!
        </p>

        <div class="amount-box">
            <div class="amount-label">Your total amount</div>

            <div class="amount-value">
                ₹<span id="displayAmount">0.00</span>
            </div>
        </div>

        <div id="errorMessage" class="error-message" role="alert"></div>

        <button type="button" id="payButton" class="pay-btn"
                onclick="CreateOrderID()">
            ♥ &nbsp; Pay Securely Now
        </button>

        <p class="secure-note">
            <span>✓ Secure checkout</span> &nbsp;|&nbsp;
            Powered by Razorpay
        </p>

        <div class="payment-footer">
            Thank you for choosing Slay With Art! ♥<br>
            A little happiness in every order.
        </div>

        <%
            String price = request.getParameter("price");
            if (price == null) {
                price = "";
            }
        %>

        <input type="hidden" id="amount"
               value="<%= price %>">

    </section>
</main>

<script>
(function() {
    const amountField = document.getElementById("amount");
    const display = document.getElementById("displayAmount");
    const price = Number(amountField.value);

    if (amountField.value.trim() !== "" &&
        Number.isFinite(price) && price > 0) {
        display.textContent = price.toLocaleString("en-IN", {
            minimumFractionDigits: 2,
            maximumFractionDigits: 2
        });
    } else {
        display.textContent = "0.00";
        document.getElementById("errorMessage").textContent =
            "Order amount is missing. Please return to your order page.";
        document.getElementById("payButton").disabled = true;
    }
})();
</script>

</body>
</html>