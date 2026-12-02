package com.pack1;

import java.sql.*;
public class CustomerLoginDAO 
{
	    public CustomerBean login(String uname, String pword) {
	        CustomerBean cb = null;

	        try {
	            Connection con = DBConnect.getCon();

	            PreparedStatement ps = con.prepareStatement(
	                "SELECT * FROM customer WHERE uname=? AND pword=?"
	            );

	            ps.setString(1, uname);
	            ps.setString(2, pword);

	            ResultSet rs = ps.executeQuery();

	            if(rs.next()) {
	                cb = new CustomerBean();
	                cb.setUname(rs.getString(1));
	                cb.setFname(rs.getString(3));
	            }

	        } catch(Exception e) { e.printStackTrace(); }

	        return cb;
	    }
}
