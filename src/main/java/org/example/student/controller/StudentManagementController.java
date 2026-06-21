package org.example.student.controller;

import java.util.List;

import org.example.student.dto.StudentManagementRequest;
import org.example.student.dto.StudentManagementResponse;
import org.example.student.service.StudentManagementService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import jakarta.validation.Valid;

@RestController
@RequestMapping("/api/admin/students")
/**
 * Exposes admin-side student management endpoints.
 */
public class StudentManagementController {

    private final StudentManagementService studentManagementService;

    public StudentManagementController(StudentManagementService studentManagementService) {
        this.studentManagementService = studentManagementService;
    }

    @GetMapping
    /**
     * Returns all students for the admin management screen.
     *
     * @return list of students currently available in the system
     */
    public ResponseEntity<List<StudentManagementResponse>> getAllStudents() {
        return ResponseEntity.ok(studentManagementService.getAllStudents());
    }

    @PostMapping
    /**
     * Creates a new student record from the admin add-student form.
     *
     * @param request student details submitted by the admin UI
     * @return created student details
     */
    public ResponseEntity<StudentManagementResponse> createStudent(@Valid @RequestBody StudentManagementRequest request) {
        return ResponseEntity.ok(studentManagementService.createStudent(request));
    }

    @PutMapping("/{id}")
    public ResponseEntity<StudentManagementResponse> updateStudent(@PathVariable Long id,
            @Valid @RequestBody StudentManagementRequest request) {
        return ResponseEntity.ok(studentManagementService.updateStudent(id, request));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteStudent(@PathVariable Long id) {
        studentManagementService.deleteStudent(id);
        return ResponseEntity.noContent().build();
    }
}
