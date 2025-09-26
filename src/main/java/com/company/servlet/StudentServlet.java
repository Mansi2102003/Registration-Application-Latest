package com.company.servlet;

	import com.company.model.Student;
	import jakarta.servlet.*;
	import jakarta.servlet.http.*;
	import java.io.*;
	import java.sql.*;

	public class StudentServlet extends HttpServlet {
	    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	        // Read form data
	        Student student = new Student();
	        student.setName(request.getParameter("name"));
	        student.setFatherName(request.getParameter("fatherName"));
	        student.setMotherName(request.getParameter("motherName"));
	        student.setEmail(request.getParameter("email"));
	        student.setPhone(request.getParameter("phone"));
	        student.setAddress(request.getParameter("address"));
	        student.setCourse(request.getParameter("course"));

	        String percentageStr = request.getParameter("percentage12");
	        student.setPercentage12(percentageStr.isEmpty() ? 0 : Double.parseDouble(percentageStr));

	        student.setGujcetGrade(request.getParameter("gujCateGrade"));
	        student.setJeeGrade(request.getParameter("jeeGrade"));

	        // JDBC Connection
	        String url = "jdbc:postgresql://localhost:5432/studentdb";
	        String user = "postgres";
	        String password = "mansi0210";

	        try {
	            Class.forName("org.postgresql.Driver");
	            Connection con = DriverManager.getConnection(url, user, password);
	            PreparedStatement ps = con.prepareStatement(
	                "INSERT INTO students(name, father_name, mother_name, email, phone, address, course, percentage12, gujcet_grade, jee_grade) " +
	                "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)"
	            );
	            ps.setString(1, student.getName());
	            ps.setString(2, student.getFatherName());
	            ps.setString(3, student.getMotherName());
	            ps.setString(4, student.getEmail());
	            ps.setString(5, student.getPhone());
	            ps.setString(6, student.getAddress());
	            ps.setString(7, student.getCourse());
	            ps.setDouble(8, student.getPercentage12());
	            ps.setString(9, student.getGujcetGrade());
	            ps.setString(10, student.getJeeGrade());

	            ps.executeUpdate();
	            ps.close();
	            con.close();

	            response.sendRedirect("success.jsp");
	        } catch(Exception e) {
	            e.printStackTrace();
	            response.getWriter().println("Error: " + e.getMessage());
	        }
	    }
	}

