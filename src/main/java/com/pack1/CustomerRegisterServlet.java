package com.pack1;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/creg")
public class CustomerRegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res) {
        try {
            CustomerBean cb = new CustomerBean();

            cb.setUname(req.getParameter("uname"));
            cb.setPword(req.getParameter("pword"));
            cb.setFname(req.getParameter("fname"));
            cb.setLname(req.getParameter("lname"));
            cb.setAddr(req.getParameter("addr"));
            cb.setMail(req.getParameter("mail"));
            cb.setPhno(req.getParameter("phno"));

            int k = new CustomerRegisterDAO().register(cb);

            if(k > 0) {
            	req.getSession().setAttribute("cbean", cb);
            	req.setAttribute("msg", "Registration Successful");
            }

            req.getRequestDispatcher("CustomerHome.jsp").forward(req, res);

        } catch(Exception e) { e.printStackTrace(); }
    }
}