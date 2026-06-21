package org.example.student.dto;

import jakarta.validation.constraints.NotBlank;

public class StudentManagementRequest {

    @NotBlank(message = "Scholar ID is required")
    private String scholarId;

    @NotBlank(message = "Student name is required")
    private String studentName;

    private String password;

    public String getScholarId() {
        return scholarId;
    }

    public void setScholarId(String scholarId) {
        this.scholarId = scholarId;
    }

    public String getStudentName() {
        return studentName;
    }

    public void setStudentName(String studentName) {
        this.studentName = studentName;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }
}
