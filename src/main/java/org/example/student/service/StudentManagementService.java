package org.example.student.service;

import java.util.List;

import org.example.student.dto.StudentManagementRequest;
import org.example.student.dto.StudentManagementResponse;
import org.example.student.model.StudentUser;
import org.example.student.repository.StudentUserRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
/**
 * Implements admin-side student management operations.
 */
public class StudentManagementService {

    private final StudentUserRepository studentUserRepository;

    public StudentManagementService(StudentUserRepository studentUserRepository) {
        this.studentUserRepository = studentUserRepository;
    }

    @Transactional(readOnly = true)
    /**
     * Loads all students and maps them into the admin management response model.
     *
     * @return list of students for the admin dashboard
     */
    public List<StudentManagementResponse> getAllStudents() {
        return studentUserRepository.findAll().stream()
                .map(student -> new StudentManagementResponse(
                        student.getId(),
                        student.getScholarId(),
                        student.getStudentName(),
                        student.isActive()))
                .toList();
    }

    @Transactional
    /**
     * Creates a new active student after enforcing scholar ID uniqueness.
     *
     * @param request student details submitted by the admin UI
     * @return saved student details for immediate UI refresh
     */
    public StudentManagementResponse createStudent(StudentManagementRequest request) {
        if (request.getPassword() == null || request.getPassword().isBlank()) {
            throw new IllegalArgumentException("Password is required for new students");
        }
        if (studentUserRepository.existsByScholarId(request.getScholarId())) {
            throw new IllegalArgumentException("Scholar ID already exists");
        }

        StudentUser studentUser = new StudentUser();
        studentUser.setScholarId(request.getScholarId());
        studentUser.setStudentName(request.getStudentName());
        studentUser.setPassword(request.getPassword());
        studentUser.setActive(true);

        // Persist and return the values used by the admin list view.
        StudentUser saved = studentUserRepository.save(studentUser);
        return new StudentManagementResponse(saved.getId(), saved.getScholarId(), saved.getStudentName(), saved.isActive());
    }

    @Transactional
    public StudentManagementResponse updateStudent(Long id, StudentManagementRequest request) {
        StudentUser student = studentUserRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Student not found"));

        student.setScholarId(request.getScholarId());
        student.setStudentName(request.getStudentName());
        if (request.getPassword() != null && !request.getPassword().isBlank()) {
            student.setPassword(request.getPassword());
        }

        StudentUser saved = studentUserRepository.save(student);
        return new StudentManagementResponse(saved.getId(), saved.getScholarId(), saved.getStudentName(), saved.isActive());
    }

    @Transactional
    public void deleteStudent(Long id) {
        if (!studentUserRepository.existsById(id)) {
            throw new IllegalArgumentException("Student not found");
        }
        studentUserRepository.deleteById(id);
    }
}
