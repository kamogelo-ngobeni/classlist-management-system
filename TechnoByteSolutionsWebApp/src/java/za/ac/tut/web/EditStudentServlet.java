package za.ac.tut.web;

import za.ac.tut.model.entity.Student;
import java.io.IOException;
import java.util.Date;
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
public class EditStudentServlet extends HttpServlet {
    @EJB StudentFacadeLocal sfl;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String name = request.getParameter("name");
        String surname = request.getParameter("surname");
        Long studno = Long.parseLong(request.getParameter("studno"));
        Integer age = Integer.parseInt(request.getParameter("age"));
        Character gender = request.getParameter("gender").charAt(0);

        Student student = createStudent(name, surname, studno, age, gender);
        sfl.edit(student);

        RequestDispatcher disp = request.getRequestDispatcher("edit_outcome.jsp");
        disp.forward(request, response);
    }

    private Student createStudent(String name, String surname, Long studno,
            Integer age, Character gender) {
        Student student = new Student();
        student.setName(name);
        student.setSurname(surname);
        student.setGender(gender);
        student.setAge(age);
        student.setId(studno);
        student.setCreationDate(new Date());
        return student;
    }
}