package com.datingapp.controller;

import java.io.IOException;
import java.io.PrintWriter;

import com.datingapp.dao.DaterDAO;
import com.datingapp.dto.Dater;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/SignUp")
public class SignUpServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       

    public SignUpServlet() {
        super();
     
    }

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		response.setContentType("text/html");
		PrintWriter o=response.getWriter();
		String username=request.getParameter("username");
		String fullname=request.getParameter("fullname");
		long phone=Long.parseLong(request.getParameter("phone"));
		String email=request.getParameter("email");
		int age=Integer.parseInt(request.getParameter("age"));
		String gender=request.getParameter("gender");
		String password=request.getParameter("password");
		String conpassword=request.getParameter("conpassword");
		if(password.equals(conpassword) && (age>=18)) {
			Dater d=new Dater(username,fullname,phone,email,age,gender,password);
			boolean isInserted=DaterDAO.insert(d);
			if(isInserted==true) {
				
				RequestDispatcher rd=request.getRequestDispatcher("Login.jsp");
				rd.include(request, response);
			}
			else {
				o.println("UserName Already exists!!");
				
			}
		}
		else {
			if(age<18) {
				o.println("OOPS!! Your Age Should be Above 18..");
			}
			if(!password.equals(conpassword)){
				o.println("Entered Password not Matched!! Please enter Matching Password..");
			}
			
		}
		
	}

}
