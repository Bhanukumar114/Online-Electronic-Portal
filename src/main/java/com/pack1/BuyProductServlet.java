package com.pack1;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/buy")
public class BuyProductServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res) {
        try {
            String pcode = req.getParameter("pcode");

            ProductBean pb = new BuyProductDAO().getProduct(pcode);

            req.setAttribute("pbean", pb);

            req.getRequestDispatcher("BuyProduct.jsp").forward(req, res);

        } catch(Exception e) { e.printStackTrace(); }
    }
}