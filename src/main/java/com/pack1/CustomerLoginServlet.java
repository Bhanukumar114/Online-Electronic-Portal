
package com.pack1;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/clogin")
public class CustomerLoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res) {
        try {
            String uname = req.getParameter("uname");
            String pword = req.getParameter("pword");

            CustomerBean cb = new CustomerLoginDAO().login(uname, pword);

            if(cb != null) {
                HttpSession hs = req.getSession();
                hs.setAttribute("cbean", cb);

                req.getRequestDispatcher("CustomerHome.jsp").forward(req, res);
            } else {
                res.getWriter().println("Invalid Login");
            }

        } catch(Exception e) { e.printStackTrace(); }
    }
}