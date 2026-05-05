package za.ac.tut.web;

import za.ac.tut.model.entity.Student;
import java.io.IOException;
import java.util.List;
import javax.ejb.EJB;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import za.ac.tut.model.bl.StudentFacadeLocal;

/**
 * @author MemaniV
 */
public class GetClasslistPerAgeGroupServlet extends HttpServlet {
    @EJB StudentFacadeLocal sfl;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Integer minAge = Integer.parseInt(request.getParameter("min_age"));
        Integer maxAge = Integer.parseInt(request.getParameter("max_age"));

        Long numStudentsPerAgeRange = sfl.getNumberOfStudentsPerAgeRange(minAge, maxAge);
        List<Student> students = sfl.getStudentsPerAgeRange(minAge, maxAge);

        request.setAttribute("students", students);
        request.setAttribute("numStudentsPerAgeRange", numStudentsPerAgeRange);

        RequestDispatcher disp = request.getRequestDispatcher("get_classlist_per_age_outcome.jsp");
        disp.forward(request, response);
    }
}