package org.example.student.dto;

public class StudentManagementResponse {

    private final Long id;
    private final String scholarId;
    private final String studentName;
    private final boolean active;

    public StudentManagementResponse(Long id, String scholarId, String studentName, boolean active) {
        this.id = id;
        this.scholarId = scholarId;
        this.studentName = studentName;
        this.active = active;
    }

    public Long getId() {
        return id;
    }

    public String getScholarId() {
        return scholarId;
    }

    public String getStudentName() {
        return studentName;
    }

    public boolean isActive() {
        return active;
    }
}
