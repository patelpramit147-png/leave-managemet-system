package com.leave.dao;

import com.leave.model.Employee;
import com.leave.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import java.util.List;
import java.util.Optional;

/**
 * DAO for all Employee-related database operations.
 */
public class EmployeeDao {

    // ── Create ────────────────────────────────────────────────────────────────

    /**
     * Persists a new Employee to the database.
     *
     * @return the generated id, or -1 on failure
     */
    public int save(Employee employee) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            session.persist(employee);
            tx.commit();
            return employee.getId();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
            return -1;
        }
    }

    // ── Read ──────────────────────────────────────────────────────────────────

    /**
     * Finds an employee by primary key.
     */
    public Optional<Employee> findById(int id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return Optional.ofNullable(session.get(Employee.class, id));
        } catch (Exception e) {
            e.printStackTrace();
            return Optional.empty();
        }
    }

    /**
     * Finds an employee by email address (unique).
     */
    public Optional<Employee> findByEmail(String email) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Employee> query = session.createQuery(
                    "FROM Employee WHERE email = :email", Employee.class);
            query.setParameter("email", email);
            return query.uniqueResultOptional();
        } catch (Exception e) {
            e.printStackTrace();
            return Optional.empty();
        }
    }

    /**
     * Validates login credentials.
     *
     * @return the Employee if credentials match, otherwise empty
     */
    public Optional<Employee> authenticate(String email, String password) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Employee> query = session.createQuery(
                    "FROM Employee WHERE email = :email AND password = :password",
                    Employee.class);
            query.setParameter("email", email);
            query.setParameter("password", password);
            return query.uniqueResultOptional();
        } catch (Exception e) {
            e.printStackTrace();
            return Optional.empty();
        }
    }

    /**
     * Checks whether an email is already registered.
     */
    public boolean emailExists(String email) {
        return findByEmail(email).isPresent();
    }

    /**
     * Returns all employees (used by admin panel).
     */
    public List<Employee> findAll() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery("FROM Employee ORDER BY name", Employee.class).list();
        } catch (Exception e) {
            e.printStackTrace();
            return List.of();
        }
    }

    // ── Update ────────────────────────────────────────────────────────────────

    /**
     * Merges (updates) an existing Employee record.
     */
    public boolean update(Employee employee) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            session.merge(employee);
            tx.commit();
            return true;
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
            return false;
        }
    }
}
