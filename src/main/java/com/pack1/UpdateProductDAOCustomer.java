package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class UpdateProductDAOCustomer
{
	public int updateQty(String pcode, int reqQty) {
        int k = 0;

        try {
            Connection con = DBConnect.getCon();

            // Check stock
            PreparedStatement ps1 = con.prepareStatement(
                "SELECT pqty FROM product WHERE pcode=?"
            );
            ps1.setString(1, pcode);

            ResultSet rs = ps1.executeQuery();

            if(rs.next()) {
                int available = rs.getInt(1);

                if(available >= reqQty) {

                    PreparedStatement ps2 = con.prepareStatement(
                        "UPDATE product SET pqty=pqty-? WHERE pcode=?"
                    );

                    ps2.setInt(1, reqQty);
                    ps2.setString(2, pcode);

                    k = ps2.executeUpdate();
                }
            }

        } catch(Exception e) { e.printStackTrace(); }

        return k;
    }
}
