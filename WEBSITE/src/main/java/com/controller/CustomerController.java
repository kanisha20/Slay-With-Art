
package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;
import java.util.Map;
import java.util.HashMap;
import java.util.LinkedHashMap;

import com.dao.CustomerDao;
import com.model.CustomerModel;
import com.model.bookmodel;

@WebServlet("/CustomerController")
public class CustomerController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    public CustomerController() {
        super();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect("cust-home.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        CustomerDao dao = new CustomerDao();
        HttpSession session = request.getSession();

        String action = request.getParameter("action");

        try {

            // REGISTER
            if ("register".equals(action)) {

                CustomerModel model = new CustomerModel();

                model.setFirstname(request.getParameter("firstname"));
                model.setLastname(request.getParameter("lastname"));
                model.setAddress(request.getParameter("address"));
                model.setCity(request.getParameter("city"));

                model.setPincode(
                    Integer.parseInt(request.getParameter("pincode"))
                );

                model.setMobno(request.getParameter("mobno"));
                model.setEmail(request.getParameter("email"));
                model.setPassword(request.getParameter("password"));

                int result = dao.doRegistration(model);

                if (result > 0) {
                    response.sendRedirect("login.jsp");
                } else {
                    response.sendRedirect("register.jsp?error=1");
                }
                return;
            }

            // LOGIN
            else if ("login".equals(action)) {

                CustomerModel loginModel = new CustomerModel();

                loginModel.setEmail(request.getParameter("email"));
                loginModel.setPassword(request.getParameter("password"));

                CustomerModel model = dao.doLogin(loginModel);

                if (model != null) {

                    session.setAttribute("model", model);
                    session.setAttribute("firstname", model.getFirstname());
                    session.setAttribute("lastname", model.getLastname());
                    session.setAttribute("email", model.getEmail());
                    session.setAttribute("mobno", model.getMobno());
                    session.setAttribute("address", model.getAddress());
                    session.setAttribute("city", model.getCity());
                    session.setAttribute("pincode", model.getPincode());

                    response.sendRedirect("cust-home.jsp");

                } else {
                    response.sendRedirect("login.jsp?error=invalid");
                }
                return;
            }

            // ADD TO CART
            else if ("addtocart".equals(action)) {

                CustomerModel model =
                    (CustomerModel) session.getAttribute("model");

                if (model == null) {
                    response.sendRedirect("login.jsp");
                    return;
                }

                String id = request.getParameter("subitemid");

                System.out.println("Received subitemid: " + id);

                if (id == null || id.trim().isEmpty()) {
                    response.sendRedirect("cart.jsp?error=missingid");
                    return;
                }

                int subitemid = Integer.parseInt(id.trim());

                String price = dao.getSubItemPrice(subitemid);

                System.out.println("Item ID: " + subitemid);
                System.out.println("Item price: " + price);

                if (price == null || price.trim().isEmpty()) {
                    response.sendRedirect("cust-home.jsp?error=item");
                    return;
                }

                Double.parseDouble(price.replace(",", "").trim());

                bookmodel bmodel = new bookmodel();

                bmodel.setSubitemid(subitemid);
                bmodel.setCustomerid(model.getCustomerid());
                bmodel.setPrice(price.replace(",", "").trim());

                bmodel.setBookdate(
                    java.time.LocalDate.now().toString()
                );

                bmodel.setBooktime(
                    java.time.LocalTime.now().withNano(0).toString()
                );

                bmodel.setBookstatus("Pending");

                int result = dao.bookitem(bmodel);

                System.out.println("Cart insert result: " + result);

                if (result > 0) {
                    response.sendRedirect("cart.jsp?added=1");
                } else {
                    response.sendRedirect("cust-home.jsp?error=cart");
                }
                return;
            }

            // ADD HAMPER
            else if ("addhamper".equals(action)) {

                CustomerModel model =
                    (CustomerModel) session.getAttribute("model");

                if (model == null) {
                    response.sendRedirect("login.jsp");
                    return;
                }

                String id = request.getParameter("hamperId");

                String name;
                String image;
                double price;

                if ("bloom".equals(id)) {

                    name = "Bloom Box";
                    price = 1499.00;
                    image = "img/blog/hamper1.jpg";

                } else if ("petals".equals(id)) {

                    name = "Paper Petals Box";
                    price = 2499.00;
                    image = "img/blog/hamper2.jpg";

                } else if ("cutie".equals(id)) {

                    name = "Cutie Charm Box";
                    price = 1999.00;
                    image = "img/blog/hamper3.jpg";

                } else {
                    response.sendRedirect("hamper.jsp?error=item");
                    return;
                }

                @SuppressWarnings("unchecked")
                Map<String, Map<String, Object>> hamperCart =
                    (Map<String, Map<String, Object>>)
                    session.getAttribute("hamperCart");

                if (hamperCart == null) {

                    hamperCart = new LinkedHashMap<>();

                    session.setAttribute("hamperCart", hamperCart);
                }

                Map<String, Object> item = hamperCart.get(id);

                if (item == null) {

                    item = new HashMap<>();

                    item.put("id", id);
                    item.put("name", name);
                    item.put("price", price);
                    item.put("image", image);
                    item.put("quantity", 1);

                    hamperCart.put(id, item);

                } else {

                    int q = ((Number) item.get("quantity")).intValue();

                    item.put("quantity", Math.min(99, q + 1));
                }

                response.sendRedirect("cart.jsp?added=1");
                return;
            }

            // UPDATE HAMPER QUANTITY
            else if ("updatehamperquantity".equals(action)) {

                CustomerModel model =
                    (CustomerModel) session.getAttribute("model");

                if (model == null) {
                    response.sendRedirect("login.jsp");
                    return;
                }

                String id = request.getParameter("hamperId");

                int quantity = Integer.parseInt(
                    request.getParameter("quantity")
                );

                @SuppressWarnings("unchecked")
                Map<String, Map<String, Object>> hamperCart =
                    (Map<String, Map<String, Object>>)
                    session.getAttribute("hamperCart");

                if (hamperCart != null &&
                    hamperCart.containsKey(id) &&
                    quantity >= 1 && quantity <= 99) {

                    hamperCart.get(id).put("quantity", quantity);
                }

                response.sendRedirect("cart.jsp");
                return;
            }

            // REMOVE HAMPER
            else if ("removehamper".equals(action)) {

                CustomerModel model =
                    (CustomerModel) session.getAttribute("model");

                if (model == null) {
                    response.sendRedirect("login.jsp");
                    return;
                }

                @SuppressWarnings("unchecked")
                Map<String, Map<String, Object>> hamperCart =
                    (Map<String, Map<String, Object>>)
                    session.getAttribute("hamperCart");

                if (hamperCart != null) {
                    hamperCart.remove(request.getParameter("hamperId"));
                }

                response.sendRedirect("cart.jsp");
                return;
            }

            // CHECKOUT HAMPERS
            else if ("checkouthampers".equals(action)) {

                CustomerModel model =
                    (CustomerModel) session.getAttribute("model");

                if (model == null) {
                    response.sendRedirect("login.jsp");
                    return;
                }

                @SuppressWarnings("unchecked")
                Map<String, Map<String, Object>> hamperCart =
                    (Map<String, Map<String, Object>>)
                    session.getAttribute("hamperCart");

                if (hamperCart == null || hamperCart.isEmpty()) {
                    response.sendRedirect("cart.jsp");
                    return;
                }

                double total = 0;

                for (Map<String, Object> item : hamperCart.values()) {

                    double price =
                        ((Number) item.get("price")).doubleValue();

                    int quantity =
                        ((Number) item.get("quantity")).intValue();

                    total += price * quantity;
                }

                response.sendRedirect(
                    "payment.jsp?price=" +
                    java.net.URLEncoder.encode(
                        String.format(java.util.Locale.US, "%.2f", total),
                        java.nio.charset.StandardCharsets.UTF_8
                    )
                );
                return;
            }

            // UPDATE REGULAR ITEM QUANTITY
            else if ("updatequantity".equals(action)) {

                CustomerModel model =
                    (CustomerModel) session.getAttribute("model");

                if (model == null) {
                    response.sendRedirect("login.jsp");
                    return;
                }

                int cartid = Integer.parseInt(
                    request.getParameter("cartid")
                );

                int quantity = Integer.parseInt(
                    request.getParameter("quantity")
                );

                if (quantity >= 1 && quantity <= 99) {

                    dao.updateCartQuantity(
                        cartid,
                        model.getCustomerid(),
                        quantity
                    );
                }

                response.sendRedirect("cart.jsp");
                return;
            }

            // REMOVE REGULAR ITEM
            else if ("removeitem".equals(action)) {

                CustomerModel model =
                    (CustomerModel) session.getAttribute("model");

                if (model == null) {
                    response.sendRedirect("login.jsp");
                    return;
                }

                int cartid = Integer.parseInt(
                    request.getParameter("cartid")
                );

                dao.removeCartItem(
                    cartid,
                    model.getCustomerid()
                );

                response.sendRedirect("cart.jsp");
                return;
            }

            // BOOK ITEM
            else if ("book".equals(action)) {

                CustomerModel model =
                    (CustomerModel) session.getAttribute("model");

                if (model == null) {
                    response.sendRedirect("login.jsp");
                    return;
                }

                int subitemid = Integer.parseInt(
                    request.getParameter("subitemid")
                );

                String price = dao.getSubItemPrice(subitemid);

                if (price == null) {
                    response.sendRedirect("cust-home.jsp?error=item");
                    return;
                }

                bookmodel bmodel = new bookmodel();

                bmodel.setSubitemid(subitemid);
                bmodel.setCustomerid(model.getCustomerid());
                bmodel.setPrice(price);

                bmodel.setBookdate(
                    java.time.LocalDate.now().toString()
                );

                bmodel.setBooktime(
                    java.time.LocalTime.now().withNano(0).toString()
                );

                bmodel.setBookstatus("Pending");

                int result = dao.bookitem(bmodel);

                if (result > 0) {

                    response.sendRedirect(
                        "payment.jsp?price=" +
                        java.net.URLEncoder.encode(
                            price,
                            java.nio.charset.StandardCharsets.UTF_8
                        )
                    );

                } else {
                    response.sendRedirect("cust-home.jsp?error=book");
                }

                return;
            }

            // CHECKOUT REGULAR ITEMS + HAMPERS
            else if ("checkout".equals(action)) {

                CustomerModel model =
                    (CustomerModel) session.getAttribute("model");

                if (model == null) {
                    response.sendRedirect("login.jsp");
                    return;
                }

                List<Map<String, Object>> items =
                    dao.getCartItems(model.getCustomerid());

                double total = 0;
                int totalItems = 0;

                if (items != null) {

                    for (Map<String, Object> item : items) {

                        double price =
                            ((Number) item.get("price")).doubleValue();

                        int quantity =
                            ((Number) item.get("quantity")).intValue();

                        total += price * quantity;
                        totalItems += quantity;
                    }
                }

                @SuppressWarnings("unchecked")
                Map<String, Map<String, Object>> hamperCart =
                    (Map<String, Map<String, Object>>)
                    session.getAttribute("hamperCart");

                if (hamperCart != null) {

                    for (Map<String, Object> item :
                            hamperCart.values()) {

                        double price =
                            ((Number) item.get("price")).doubleValue();

                        int quantity =
                            ((Number) item.get("quantity")).intValue();

                        total += price * quantity;
                        totalItems += quantity;
                    }
                }

                if (totalItems == 0) {
                    response.sendRedirect("cart.jsp");
                    return;
                }

                response.sendRedirect(
                    "payment.jsp?price=" +
                    java.net.URLEncoder.encode(
                        String.format(java.util.Locale.US, "%.2f", total),
                        java.nio.charset.StandardCharsets.UTF_8
                    )
                );
                return;
            }
            
            


            // UPDATE CUSTOMER PROFILE
            else if ("updateprofile".equals(action)) {

                CustomerModel model =
                    (CustomerModel) session.getAttribute("model");

                if (model == null) {
                    response.sendRedirect("login.jsp");
                    return;
                }

                String firstname = request.getParameter("firstname");
                String lastname = request.getParameter("lastname");

                if (firstname == null || lastname == null ||
                    firstname.trim().isEmpty() ||
                    lastname.trim().isEmpty() ||
                    firstname.trim().length() > 25 ||
                    lastname.trim().length() > 25) {

                    response.sendRedirect("editprofile.jsp?msg=invalid");
                    return;
                }

                firstname = firstname.trim();
                lastname = lastname.trim();

                boolean result = dao.updateCustomerProfile(
                    model.getCustomerid(),
                    firstname,
                    lastname
                );

                if (result) {

                    model.setFirstname(firstname);
                    model.setLastname(lastname);

                    session.setAttribute("model", model);
                    session.setAttribute("firstname", firstname);
                    session.setAttribute("lastname", lastname);

                    response.sendRedirect("cust-home.jsp");

                } else {

                    response.sendRedirect("editprofile.jsp?msg=failed");

                }

                return;
            }


            // UPDATE CUSTOMER ADDRESS
            else if ("updateaddress".equals(action)) {

                CustomerModel model =
                    (CustomerModel) session.getAttribute("model");

                if (model == null) {
                    response.sendRedirect("login.jsp");
                    return;
                }

                String address = request.getParameter("address");
                String city = request.getParameter("city");
                String pincode = request.getParameter("pincode");

                if (address == null || address.trim().isEmpty() ||
                    city == null || city.trim().isEmpty() ||
                    pincode == null || !pincode.matches("\\d{6}")) {

                    response.sendRedirect("cart.jsp?updated=invalid");
                    return;
                }

                boolean result = dao.updateCustomerAddress(
                    model.getCustomerid(),
                    address.trim(),
                    city.trim(),
                    pincode.trim()
                );

                if (result) {

                    // Update session model
                    model.setAddress(address.trim());
                    model.setCity(city.trim());
                    model.setPincode(Integer.parseInt(pincode.trim()));

                    session.setAttribute("model", model);

                    // Update separate session attributes
                    session.setAttribute("address", address.trim());
                    session.setAttribute("city", city.trim());
                    session.setAttribute(
                        "pincode",
                        Integer.parseInt(pincode.trim())
                    );

                    response.sendRedirect("cart.jsp?updated=success");

                } else {

                    response.sendRedirect("cart.jsp?updated=failed");
                }

                return;
            }

            // UNKNOWN ACTION
            else {

                response.sendRedirect("cust-home.jsp");
                return;
            }

        } catch (NumberFormatException e) {

            e.printStackTrace();
            response.sendRedirect("cart.jsp?error=invalid");

        } catch (Exception e) {

            e.printStackTrace();
            response.sendRedirect("cart.jsp?error=failed");
        }
    }
}
