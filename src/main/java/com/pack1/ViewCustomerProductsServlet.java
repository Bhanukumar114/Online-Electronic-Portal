package com.pack1;

import java.util.ArrayList;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/viewProducts")
public class ViewCustomerProductsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res) {
        try {
            ArrayList<ProductBean> al = new ViewCustomerProductsDAO().getProducts();

            req.setAttribute("plist", al);

            req.getRequestDispatcher("ViewProducts.jsp").forward(req, res);

        } catch(Exception e) { e.printStackTrace(); }
    }
}