package com.grade;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class AddStudentServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String name  = request.getParameter("name");
        int    marks = Integer.parseInt(request.getParameter("marks"));

        StudentDAO.addStudent(name, marks);

        response.sendRedirect("students");
    }
}
