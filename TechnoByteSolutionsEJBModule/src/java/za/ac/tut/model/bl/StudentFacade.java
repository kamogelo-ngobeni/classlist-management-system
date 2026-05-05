/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package za.ac.tut.model.bl;

import java.util.List;
import javax.annotation.security.RolesAllowed;
import javax.ejb.Stateless;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;
import za.ac.tut.model.entity.Student;

/**
 *
 * @author kamog
 */
@Stateless
public class StudentFacade extends AbstractFacade<Student> implements StudentFacadeLocal {

    @PersistenceContext(unitName = "TechnoByteSolutionsEJBModulePU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }

    public StudentFacade() {
        super(Student.class);
    }
    @RolesAllowed("lecturer")
     @Override
    public Long getNumberOfStudentsPerGender(Character gender) {
        String queryStr = "SELECT count(s) FROM Student s WHERE s.gender = ?1";
        Query query = em.createQuery(queryStr);
        query.setParameter(1, gender);
        Long cnt = (Long)query.getSingleResult();
        return cnt;
    }
     @RolesAllowed("lecturer")
    @Override
    public List<Student> getStudentsPerGender(Character gender) {
        String queryStr = "SELECT s FROM Student s WHERE s.gender = ?1";
        Query query = em.createQuery(queryStr);
        query.setParameter(1, gender);
        List<Student> students = (List<Student>)query.getResultList();
        return students;
    }
     @RolesAllowed("lecturer")
    @Override
    public Double getAverageAge() {
        String queryStr = "SELECT avg(s.age) FROM Student s";
        Query query = em.createQuery(queryStr);
        Double cnt = (Double)query.getSingleResult();
        return cnt;
    }
     @RolesAllowed("lecturer")
    @Override
    public Long getNumberOfStudentsPerAgeRange(Integer minAge, Integer maxAge) {
        String queryStr = "SELECT count(s) FROM Student s WHERE s.age >= ?1 AND s.age <= ?2";
        Query query = em.createQuery(queryStr);
        query.setParameter(1, minAge);
        query.setParameter(2, maxAge);
        Long cnt = (Long)query.getSingleResult();
        return cnt;
    }
 @RolesAllowed("lecturer")
    @Override
    public List<Student> getStudentsPerAgeRange(Integer minAge, Integer maxAge) {
        String queryStr = "SELECT s FROM Student s WHERE s.age >= ?1 AND s.age <= ?2";
        Query query = em.createQuery(queryStr);
        query.setParameter(1, minAge);
        query.setParameter(2, maxAge);
        List<Student> students = (List<Student>)query.getResultList();
        return students;
    }
    
}
