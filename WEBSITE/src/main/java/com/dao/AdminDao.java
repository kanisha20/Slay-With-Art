
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

import com.model.itemsModel;
import com.model.subitemsModel;
import com.util.DBUtil;

public class AdminDao {

    Connection cn = null;

    // ADD NEW ITEMS
    public int addNewItems(itemsModel im) {

        int x = 0;

        String qry = "INSERT INTO items(itemname,image) VALUES(?,?)";

        try {
            cn = new DBUtil().getConnectionData();

            PreparedStatement st = cn.prepareStatement(qry);

            st.setString(1, im.getItemname());
            st.setString(2, im.getImage());

            x = st.executeUpdate();

            st.close();
            cn.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return x;
    }

    // ADD NEW SUB ITEMS
    public int addNewSubItems(subitemsModel sim) {

        int x = 0;

        String qry = "INSERT INTO subitems(itemid,subitemname,provideitem,price,img) VALUES(?,?,?,?,?)";

        try {
            cn = new DBUtil().getConnectionData();

            PreparedStatement st = cn.prepareStatement(qry);

            st.setInt(1, sim.getItemid());
            st.setString(2, sim.getSubitemname());
            st.setString(3, sim.getProvideitem());
            st.setString(4, sim.getPrice());
            st.setString(5, sim.getImg());

            x = st.executeUpdate();

            st.close();
            cn.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return x;
    }
}
