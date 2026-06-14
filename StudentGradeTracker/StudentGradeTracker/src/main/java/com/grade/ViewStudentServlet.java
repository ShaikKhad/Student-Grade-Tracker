package com.grade;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class ViewStudentServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        List<Student> list = StudentDAO.getAllStudents();
        request.setAttribute("students", list);
        RequestDispatcher rd = request.getRequestDispatcher("/students.jsp");
        rd.forward(request, response);
    }
}
