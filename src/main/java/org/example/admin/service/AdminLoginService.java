package org.example.admin.service;

import org.example.admin.dto.AdminLoginRequest;
import org.example.admin.dto.AdminLoginResponse;
import org.example.admin.model.AdminUser;
import org.example.admin.repository.AdminUserRepository;
import org.springframework.stereotype.Service;

@Service
/**
 * Handles admin login validation against persisted admin users.
 */
public class AdminLoginService {

    private static final String INVALID_CREDENTIALS_MESSAGE = "Please enter valid id or password";

    private final AdminUserRepository adminUserRepository;

    public AdminLoginService(AdminUserRepository adminUserRepository) {
        this.adminUserRepository = adminUserRepository;
    }

    /**
     * Finds the admin by ID and builds the login result expected by the UI.
     *
     * @param request admin login request containing ID and password
     * @return successful login response or a validation-style failure response
     */
    public AdminLoginResponse login(AdminLoginRequest request) {
        return adminUserRepository.findByAdminId(request.getAdminId())
                .map(admin -> buildResponse(admin, request.getPassword()))
                .orElseGet(() -> new AdminLoginResponse(false, INVALID_CREDENTIALS_MESSAGE, null, null));
    }

    /**
     * Applies account-state and password checks before returning a login response.
     *
     * @param adminUser persisted admin record
     * @param password password submitted from the login form
     * @return response describing whether login can proceed
     */
    private AdminLoginResponse buildResponse(AdminUser adminUser, String password) {
        // Block access for disabled accounts before checking the password.
        if (!adminUser.isActive()) {
            return new AdminLoginResponse(false, "Admin account is inactive", null, null);
        }

        // Return the same invalid-credentials message for a wrong password.
        if (!adminUser.getPassword().equals(password)) {
            return new AdminLoginResponse(false, INVALID_CREDENTIALS_MESSAGE, null, null);
        }

        // Successful login returns the identifiers needed by the admin dashboard.
        return new AdminLoginResponse(true, "Admin login successful", adminUser.getAdminId(), adminUser.getAdminName());
    }
}
