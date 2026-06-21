package org.example.admin.repository;

import java.util.Optional;

import org.example.admin.model.AdminUser;
import org.springframework.data.jpa.repository.JpaRepository;

public interface AdminUserRepository extends JpaRepository<AdminUser, Long> {

    Optional<AdminUser> findByAdminId(String adminId);
}
