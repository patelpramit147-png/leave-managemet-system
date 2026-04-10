package com.leave.dao;

import com.leave.model.LeaveRequest;
import com.leave.model.LeaveRequest.Status;
import com.leave.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import java.util.List;
import java.util.Optional;

/**
 * DAO for all LeaveRequest-related database operations.
 */
public class LeaveDao {

    // ── Create ────────────────────────────────────────────────────────────────

    /**
     * Persists a new leave request.
     *
     * @return generated leaveId, or -1 on failure
     */
    public int save(LeaveRequest request) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            session.persist(request);
            tx.commit();
            return request.getLeaveId();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
            return -1;
        }
    }

    // ── Read ──────────────────────────────────────────────────────────────────

    /**
     * Finds a leave request by primary key.
     */
    public Optional<LeaveRequest> findById(int leaveId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return Optional.ofNullable(session.get(LeaveRequest.class, leaveId));
        } catch (Exception e) {
            e.printStackTrace();
            return Optional.empty();
        }
    }

    /**
     * Returns all leave requests for a given employee, newest first.
     */
    public List<LeaveRequest> findByEmployee(int employeeId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<LeaveRequest> query = session.createQuery(
                    "FROM LeaveRequest lr " +
                    "WHERE lr.employee.id = :empId " +
                    "ORDER BY lr.appliedOn DESC",
                    LeaveRequest.class);
            query.setParameter("empId", employeeId);
            return query.list();
        } catch (Exception e) {
            e.printStackTrace();
            return List.of();
        }
    }

    /**
     * Returns all leave requests across all employees (admin view), newest first.
     */
    public List<LeaveRequest> findAll() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                    "FROM LeaveRequest lr " +
                    "JOIN FETCH lr.employee " +
                    "ORDER BY lr.appliedOn DESC",
                    LeaveRequest.class).list();
        } catch (Exception e) {
            e.printStackTrace();
            return List.of();
        }
    }

    /**
     * Returns only PENDING requests (for admin action panel).
     */
    public List<LeaveRequest> findPending() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                    "FROM LeaveRequest lr " +
                    "JOIN FETCH lr.employee " +
                    "WHERE lr.status = :status " +
                    "ORDER BY lr.appliedOn ASC",
                    LeaveRequest.class)
                    .setParameter("status", Status.PENDING)
                    .list();
        } catch (Exception e) {
            e.printStackTrace();
            return List.of();
        }
    }

    // ── Update ────────────────────────────────────────────────────────────────

    /**
     * Updates the status of a leave request to APPROVED or REJECTED.
     *
     * @param leaveId  the request to update
     * @param status   new status
     * @return true if the update succeeded
     */
    public boolean updateStatus(int leaveId, Status status) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();

            LeaveRequest request = session.get(LeaveRequest.class, leaveId);
            if (request == null) {
                tx.rollback();
                return false;
            }
            request.setStatus(status);
            session.merge(request);
            tx.commit();
            return true;
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
            return false;
        }
    }

    // ── Stats ─────────────────────────────────────────────────────────────────

    /**
     * Counts leave requests for an employee grouped by status.
     * Returns array: [pending, approved, rejected]
     */
    public long[] countByStatus(int employeeId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            long[] counts = new long[3];
            Status[] statuses = {Status.PENDING, Status.APPROVED, Status.REJECTED};
            for (int i = 0; i < statuses.length; i++) {
                Query<Long> q = session.createQuery(
                        "SELECT COUNT(lr) FROM LeaveRequest lr " +
                        "WHERE lr.employee.id = :empId AND lr.status = :status",
                        Long.class);
                q.setParameter("empId", employeeId);
                q.setParameter("status", statuses[i]);
                counts[i] = q.uniqueResult();
            }
            return counts;
        } catch (Exception e) {
            e.printStackTrace();
            return new long[]{0, 0, 0};
        }
    }
}
