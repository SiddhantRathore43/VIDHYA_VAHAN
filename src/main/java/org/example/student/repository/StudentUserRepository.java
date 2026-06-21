package org.example.student.repository;

import java.util.Optional;

import org.example.student.model.StudentUser;
import org.springframework.data.jpa.repository.JpaRepository;

public interface StudentUserRepository extends JpaRepository<StudentUser, Long> {

    Optional<StudentUser> findByScholarId(String scholarId);

    boolean existsByScholarId(String scholarId);
}
