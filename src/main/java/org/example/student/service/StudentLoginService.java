package org.example.student.service;

import org.example.student.dto.StudentLoginRequest;
import org.example.student.dto.StudentLoginResponse;
import org.example.student.model.StudentUser;
import org.example.student.repository.StudentUserRepository;
import org.springframework.stereotype.Service;

@Service
/**
 * Handles student login validation against persisted student users.
 */
public class StudentLoginService {

    private static final String INVALID_CREDENTIALS_MESSAGE = "Please enter valid id or password";

    private final StudentUserRepository studentUserRepository;

    public StudentLoginService(StudentUserRepository studentUserRepository) {
        this.studentUserRepository = studentUserRepository;
    }

    /**
     * Finds the student by scholar ID and builds the login result expected by the UI.
     *
     * @param request student login request containing scholar ID and password
     * @return successful login response or a validation-style failure response
     */
    public StudentLoginResponse login(StudentLoginRequest request) {
        return studentUserRepository.findByScholarId(request.getScholarId())
                .map(student -> buildResponse(student, request.getPassword()))
                .orElseGet(() -> new StudentLoginResponse(false, INVALID_CREDENTIALS_MESSAGE, null, null));
    }

    /**
     * Applies account-state and password checks before returning a login response.
     *
     * @param studentUser persisted student record
     * @param password password submitted from the login form
     * @return response describing whether login can proceed
     */
    private StudentLoginResponse buildResponse(StudentUser studentUser, String password) {
        // Block access for disabled accounts before checking the password.
        if (!studentUser.isActive()) {
            return new StudentLoginResponse(false, "Student account is inactive", null, null);
        }

        // Return the same invalid-credentials message for a wrong password.
        if (!studentUser.getPassword().equals(password)) {
            return new StudentLoginResponse(false, INVALID_CREDENTIALS_MESSAGE, null, null);
        }

        // Successful login returns the identifiers needed by the student dashboard.
        return new StudentLoginResponse(true, "Student login successful", studentUser.getScholarId(), studentUser.getStudentName());
    }
}
