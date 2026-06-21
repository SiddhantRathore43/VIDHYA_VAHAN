package org.example.student.controller;

import jakarta.validation.Valid;
import org.example.student.dto.StudentLoginRequest;
import org.example.student.dto.StudentLoginResponse;
import org.example.student.service.StudentLoginService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/student")
/**
 * Exposes student authentication endpoints used by the student login screen.
 */
public class StudentLoginController {

    private final StudentLoginService studentLoginService;

    public StudentLoginController(StudentLoginService studentLoginService) {
        this.studentLoginService = studentLoginService;
    }

    @PostMapping("/login")
    /**
     * Validates the submitted student credentials and returns a UI-ready response body.
     *
     * @param request student login payload from the browser
     * @return login result with success flag and student details when credentials match
     */
    public ResponseEntity<StudentLoginResponse> login(@Valid @RequestBody StudentLoginRequest request) {
        return ResponseEntity.ok(studentLoginService.login(request));
    }
}
