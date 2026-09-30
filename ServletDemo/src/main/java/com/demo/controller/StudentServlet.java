package com.demo.controller;

import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import com.demo.dao.StudentDAO;
import com.demo.entity.Student;

@WebServlet("/")
public class StudentServlet extends HttpServlet {
    private StudentDAO studentDAO;

    public void init() {
        studentDAO = new StudentDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getServletPath();

        try {
            switch (action) {
                case "/new":
                    request.getRequestDispatcher("student-form.jsp").forward(request, response);
                    break;
                case "/insert":
                    studentDAO.insertStudent(new Student(
                            request.getParameter("name"),
                            request.getParameter("email"),
                            request.getParameter("course")
                    ));
                    response.sendRedirect("list");
                    break;
                case "/delete":
                    studentDAO.deleteStudent(Integer.parseInt(request.getParameter("id")));
                    response.sendRedirect("list");
                    break;
                case "/edit":
                    Student existing = studentDAO.selectStudent(Integer.parseInt(request.getParameter("id")));
                    request.setAttribute("student", existing);
                    request.getRequestDispatcher("student-form.jsp").forward(request, response);
                    break;
                case "/update":
                    studentDAO.updateStudent(new Student(
                            Integer.parseInt(request.getParameter("id")),
                            request.getParameter("name"),
                            request.getParameter("email"),
                            request.getParameter("course")
                    ));
                    response.sendRedirect("list");
                    break;
                default:
                    List<Student> list = studentDAO.selectAllStudents();
                    request.setAttribute("listStudent", list);
                    request.getRequestDispatcher("student-list.jsp").forward(request, response);
                    break;
            }
        } catch (Exception ex) {
            throw new ServletException(ex);
        }
    }
}