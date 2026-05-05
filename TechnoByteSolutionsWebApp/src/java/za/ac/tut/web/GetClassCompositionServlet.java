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
public class GetClassCompositionServlet extends HttpServlet {
    @EJB StudentFacadeLocal sfl;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Double avgAge = sfl.getAverageAge();
        Long numMales = sfl.getNumberOfStudentsPerGender('M');
        Long numFemales = sfl.getNumberOfStudentsPerGender('F');
        List<Student> maleStudents = sfl.getStudentsPerGender('M');
        List<Student> femaleStudents = sfl.getStudentsPerGender('F');

        request.setAttribute("avgAge", avgAge);
        request.setAttribute("numMales", numMales);
        request.setAttribute("numFemales", numFemales);
        request.setAttribute("maleStudents", maleStudents);
        request.setAttribute("femaleStudents", femaleStudents);

        RequestDispatcher disp = request.getRequestDispatcher("get_class_composition_outcome.jsp");
        disp.forward(request, response);
    }
}