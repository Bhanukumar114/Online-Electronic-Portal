package com.pack1;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/buyProduct")
public class UpdateProductServletCustomer extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res) {
        try {
            String pcode = req.getParameter("pcode");
            int reqQty = Integer.parseInt(req.getParameter("reqqty"));

            int k = new UpdateProductDAO().updateQty(pcode, reqQty);

            if(k > 0) {
                req.setAttribute("msg", "Product Purchased Successfully!");
            } else {
                req.setAttribute("msg", "Insufficient Stock!");
            }

            req.getRequestDispatcher("OrderConfirmed.jsp").forward(req, res);

        } catch(Exception e) { e.printStackTrace(); }
    }
}