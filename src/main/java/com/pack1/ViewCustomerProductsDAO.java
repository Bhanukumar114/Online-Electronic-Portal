package com.pack1;

import java.sql.*;
import java.util.*;

public class ViewCustomerProductsDAO {

    public ArrayList<ProductBean> getProducts() {
        ArrayList<ProductBean> al = new ArrayList<>();

        try {
            Connection con = DBConnect.getCon();

            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM product"
            );

            ResultSet rs = ps.executeQuery();

            while(rs.next()) {
                ProductBean pb = new ProductBean();
                pb.setP_code(rs.getString(1));
                pb.setP_name(rs.getString(2));
                pb.setP_comp(rs.getString(3));
                pb.setP_price(rs.getString(4));
                pb.setP_qty(rs.getString(5));

                al.add(pb);
            }

        } catch(Exception e) { e.printStackTrace(); }

        return al;
    }
}