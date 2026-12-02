package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class CustomerRegisterDAO {

    public int register(CustomerBean cb) {
        int k = 0;
        try {
            Connection con = DBConnect.getCon();

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO customer VALUES(?,?,?,?,?,?,?)"
            );

            ps.setString(1, cb.getUname());
            ps.setString(2, cb.getPword());
            ps.setString(3, cb.getFname());
            ps.setString(4, cb.getLname());
            ps.setString(5, cb.getAddr());
            ps.setString(6, cb.getMail());
            ps.setString(7, cb.getPhno());

            k = ps.executeUpdate();

        } catch(Exception e) { e.printStackTrace(); }

        return k;
    }
}