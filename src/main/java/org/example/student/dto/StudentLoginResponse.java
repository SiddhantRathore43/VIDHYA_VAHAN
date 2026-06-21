package org.example.student.dto;

public class StudentLoginResponse {

    private final boolean success;
    private final String message;
    private final String scholarId;
    private final String studentName;

    public StudentLoginResponse(boolean success, String message, String scholarId, String studentName) {
        this.success = success;
        this.message = message;
        this.scholarId = scholarId;
        this.studentName = studentName;
    }

    public boolean isSuccess() {
        return success;
    }

    public String getMessage() {
        return message;
    }

    public String getScholarId() {
        return scholarId;
    }

    public String getStudentName() {
        return studentName;
    }
}
