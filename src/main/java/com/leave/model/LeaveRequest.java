package com.leave.model;

import jakarta.persistence.*;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.temporal.ChronoUnit;

/**
 * Hibernate entity mapped to the `leave_requests` table.
 */
@Entity
@Table(name = "leave_requests")
public class LeaveRequest {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "leaveId")
    private int leaveId;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "employeeId", nullable = false)
    private Employee employee;

    @Column(name = "fromDate", nullable = false)
    private LocalDate fromDate;

    @Column(name = "toDate", nullable = false)
    private LocalDate toDate;

    @Column(name = "reason", nullable = false, columnDefinition = "TEXT")
    private String reason;

    /**
     * Status values: PENDING, APPROVED, REJECTED
     */
    @Enumerated(EnumType.STRING)
    @Column(name = "status", nullable = false)
    private Status status = Status.PENDING;

    @Column(name = "appliedOn", updatable = false)
    private LocalDateTime appliedOn;

    @Column(name = "updatedOn")
    private LocalDateTime updatedOn;

    // ── Enum ──────────────────────────────────────────────────────────────────

    public enum Status {
        PENDING, APPROVED, REJECTED
    }

    // ── Lifecycle ─────────────────────────────────────────────────────────────

    @PrePersist
    protected void onCreate() {
        appliedOn = LocalDateTime.now();
        updatedOn = LocalDateTime.now();
    }

    @PreUpdate
    protected void onUpdate() {
        updatedOn = LocalDateTime.now();
    }

    // ── Constructors ──────────────────────────────────────────────────────────

    public LeaveRequest() {}

    public LeaveRequest(Employee employee, LocalDate fromDate,
                        LocalDate toDate, String reason) {
        this.employee = employee;
        this.fromDate = fromDate;
        this.toDate   = toDate;
        this.reason   = reason;
        this.status   = Status.PENDING;
    }

    // ── Helper ────────────────────────────────────────────────────────────────

    /** Returns number of days (inclusive) for this leave request. */
    public long getDays() {
        return ChronoUnit.DAYS.between(fromDate, toDate) + 1;
    }

    // ── Getters & Setters ─────────────────────────────────────────────────────

    public int getLeaveId()                         { return leaveId; }
    public void setLeaveId(int leaveId)             { this.leaveId = leaveId; }

    public Employee getEmployee()                   { return employee; }
    public void setEmployee(Employee employee)       { this.employee = employee; }

    public LocalDate getFromDate()                  { return fromDate; }
    public void setFromDate(LocalDate fromDate)     { this.fromDate = fromDate; }

    public LocalDate getToDate()                    { return toDate; }
    public void setToDate(LocalDate toDate)         { this.toDate = toDate; }

    public String getReason()                       { return reason; }
    public void setReason(String reason)            { this.reason = reason; }

    public Status getStatus()                       { return status; }
    public void setStatus(Status status)            { this.status = status; }

    public LocalDateTime getAppliedOn()             { return appliedOn; }
    public LocalDateTime getUpdatedOn()             { return updatedOn; }

    @Override
    public String toString() {
        return "LeaveRequest{leaveId=" + leaveId
                + ", employee=" + (employee != null ? employee.getName() : "null")
                + ", from=" + fromDate + ", to=" + toDate
                + ", status=" + status + "}";
    }
}
