package com.pack1;

import java.sql.*;

public class BuyProductDAO {

    public ProductBean getProduct(String pcode) {
        ProductBean pb = null;

        try {
            Connection con = DBConnect.getCon();

            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM product WHERE pcode=?"
            );

            ps.setString(1, pcode);

            ResultSet rs = ps.executeQuery();

            if(rs.next()) {
                pb = new ProductBean();
                pb.setP_code(rs.getString(1));
                pb.setP_name(rs.getString(2));
                pb.setP_comp(rs.getString(3));
                pb.setP_price(rs.getString(4));
                pb.setP_qty(rs.getString(5));
            }

        } catch(Exception e) { e.printStackTrace(); }

        return pb;
    }
}