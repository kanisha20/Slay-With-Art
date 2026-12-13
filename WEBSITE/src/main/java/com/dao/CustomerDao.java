
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.List;
import java.util.Map;
import java.util.ArrayList;
import java.util.HashMap;

import com.model.CustomerModel;
import com.model.bookmodel;
import com.util.DBUtil;

public class CustomerDao {

    // Customer Registration
    public int doRegistration(CustomerModel rmodel) {

        int x = 0;

        String qry = "INSERT INTO customer(firstname,lastname,address,city,pincode,mobno,email,password) VALUES(?,?,?,?,?,?,?,?)";

        try (
            Connection cn = new DBUtil().getConnectionData();
            PreparedStatement st = cn.prepareStatement(qry)
        ) {

            st.setString(1, rmodel.getFirstname());
            st.setString(2, rmodel.getLastname());
            st.setString(3, rmodel.getAddress());
            st.setString(4, rmodel.getCity());
            st.setInt(5, rmodel.getPincode());
            st.setString(6, rmodel.getMobno());
            st.setString(7, rmodel.getEmail());
            st.setString(8, rmodel.getPassword());

            x = st.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return x;
    }

    // Customer Login
    public CustomerModel doLogin(CustomerModel lmodel) {

        CustomerModel model = null;

        String qry = "SELECT * FROM customer WHERE email=? AND password=?";

        try (
            Connection cn = new DBUtil().getConnectionData();
            PreparedStatement st = cn.prepareStatement(qry)
        ) {

            st.setString(1, lmodel.getEmail());
            st.setString(2, lmodel.getPassword());

            try (ResultSet rs = st.executeQuery()) {

                if (rs.next()) {

                    model = new CustomerModel();

                    model.setCustomerid(rs.getInt(1));
                    model.setFirstname(rs.getString(2));
                    model.setLastname(rs.getString(3));
                    model.setAddress(rs.getString(4));
                    model.setCity(rs.getString(5));
                    model.setPincode(rs.getInt(6));
                    model.setMobno(rs.getString(7));
                    model.setEmail(rs.getString(8));
                    model.setPassword(rs.getString(9));
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return model;
    }

    // Get Product Name
    public String getSubItemName(int subitemid) {

        String subitemname = "";

        String qry = "SELECT subitemname FROM subitems WHERE subitemid=?";

        try (
            Connection cn = new DBUtil().getConnectionData();
            PreparedStatement st = cn.prepareStatement(qry)
        ) {

            st.setInt(1, subitemid);

            try (ResultSet rs = st.executeQuery()) {

                if (rs.next()) {
                    subitemname = rs.getString("subitemname");
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return subitemname;
    }

    // Get Product Price
    public String getSubItemPrice(int subitemid) {

        String price = null;

        String qry = "SELECT price FROM subitems WHERE subitemid=?";

        try (
            Connection cn = new DBUtil().getConnectionData();
            PreparedStatement st = cn.prepareStatement(qry)
        ) {

            st.setInt(1, subitemid);

            try (ResultSet rs = st.executeQuery()) {

                if (rs.next()) {
                    price = rs.getString("price");
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return price;
    }

    // Add Regular Item to Cart
    public int bookitem(bookmodel bmodel) {

        int x = 0;

        String qry =
            "INSERT INTO cart(subitemid,customerid,price,bookdate,booktime,bookstatus) " +
            "VALUES(?,?,?,?,?,?)";

        try (
            Connection cn = new DBUtil().getConnectionData();
            PreparedStatement st = cn.prepareStatement(qry)
        ) {

            st.setInt(1, bmodel.getSubitemid());
            st.setInt(2, bmodel.getCustomerid());
            st.setString(3, bmodel.getPrice());
            st.setString(4, bmodel.getBookdate());
            st.setString(5, bmodel.getBooktime());
            st.setString(6, bmodel.getBookstatus());

            x = st.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return x;
    }

    // Get Cart Items
    public List<Map<String, Object>> getCartItems(int customerid) {

        List<Map<String, Object>> items = new ArrayList<>();

        String qry =
            "SELECT c.cartid, c.subitemid, s.subitemname, " +
            "s.img AS image, c.price, c.quantity " +
            "FROM cart c " +
            "JOIN subitems s ON c.subitemid = s.subitemid " +
            "WHERE c.customerid = ? AND c.bookstatus = 'Pending' " +
            "ORDER BY c.cartid DESC";

        try (
            Connection cn = new DBUtil().getConnectionData();
            PreparedStatement st = cn.prepareStatement(qry)
        ) {

            st.setInt(1, customerid);

            try (ResultSet rs = st.executeQuery()) {

                while (rs.next()) {

                    Map<String, Object> item = new HashMap<>();

                    item.put("cartid", rs.getInt("cartid"));
                    item.put("subitemid", rs.getInt("subitemid"));
                    item.put("subitemname", rs.getString("subitemname"));
                    item.put("image", rs.getString("image"));
                    item.put("price", rs.getDouble("price"));
                    item.put("quantity", rs.getInt("quantity"));

                    items.add(item);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return items;
    }

    // Update Cart Item Quantity
    public boolean updateCartQuantity(
        int cartid,
        int customerid,
        int quantity
    ) {

        if (quantity < 1 || quantity > 99) {
            return false;
        }

        String qry =
            "UPDATE cart SET quantity=? " +
            "WHERE cartid=? AND customerid=? AND bookstatus='Pending'";

        try (
            Connection cn = new DBUtil().getConnectionData();
            PreparedStatement st = cn.prepareStatement(qry)
        ) {

            st.setInt(1, quantity);
            st.setInt(2, cartid);
            st.setInt(3, customerid);

            return st.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // Remove Cart Item
    public boolean removeCartItem(int cartid, int customerid) {

        String qry =
            "DELETE FROM cart " +
            "WHERE cartid=? AND customerid=? AND bookstatus='Pending'";

        try (
            Connection cn = new DBUtil().getConnectionData();
            PreparedStatement st = cn.prepareStatement(qry)
        ) {

            st.setInt(1, cartid);
            st.setInt(2, customerid);

            return st.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // UPDATE CUSTOMER ADDRESS
    public boolean updateCustomerAddress(
        int customerid,
        String address,
        String city,
        String pincode
    ) {

        String qry =
            "UPDATE customer SET address=?, city=?, pincode=? " +
            "WHERE customerid=?";

        try (
            Connection cn = new DBUtil().getConnectionData();
            PreparedStatement ps = cn.prepareStatement(qry)
        ) {

            ps.setString(1, address);
            ps.setString(2, city);

            // Your database pincode column is handled as an integer
            ps.setInt(3, Integer.parseInt(pincode));

            ps.setInt(4, customerid);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
    


    // UPDATE CUSTOMER PROFILE
    public boolean updateCustomerProfile(
            int customerid,
            String firstname,
            String lastname) {

        String qry =
            "UPDATE customer SET firstname=?, lastname=? WHERE customerid=?";

        try (
            Connection cn = new DBUtil().getConnectionData();
            PreparedStatement ps = cn.prepareStatement(qry)
        ) {

            ps.setString(1, firstname);
            ps.setString(2, lastname);
            ps.setInt(3, customerid);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }


}
