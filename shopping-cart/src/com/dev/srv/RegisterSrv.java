package com.dev.srv;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dev.beans.UserBean;
import com.dev.service.impl.UserServiceImpl;

/**
 * Servlet implementation class RegisterSrv
 */
@WebServlet("/RegisterSrv")
public class RegisterSrv extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		response.setContentType("text/html");

		String userName = request.getParameter("username");
		Long mobileNo = Long.parseLong(request.getParameter("mobile"));
		String emailId = request.getParameter("email");
		String address = request.getParameter("address");
		int pinCode = Integer.parseInt(request.getParameter("pincode"));
		String password = request.getParameter("password");
		String confirmPassword = request.getParameter("confirmPassword");

		String status = "";

		if (password != null && password.equals(confirmPassword)) {

			UserBean user = new UserBean(userName, mobileNo, emailId, address, pinCode, password);
			UserServiceImpl dao = new UserServiceImpl();

			status = dao.registerUser(user);

			// ✅ SUCCESS → redirect to login page
			if (status != null && status.toLowerCase().contains("success")) {
				response.sendRedirect("login.jsp?message=Registration Successful. Please Login");
				return;
			}

		} else {
			status = "Password not matching!";
		}

		// ❌ FAILURE → stay on register page
		response.sendRedirect("register.jsp?message=" + status);
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		doPost(request, response);
	}
}
