package org.example.admin.controller;

import jakarta.validation.Valid;
import org.example.admin.dto.AdminLoginRequest;
import org.example.admin.dto.AdminLoginResponse;
import org.example.admin.service.AdminLoginService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/admin")
/**
 * Exposes admin authentication endpoints used by the login screen.
 */
public class AdminLoginController {

    private final AdminLoginService adminLoginService;

    public AdminLoginController(AdminLoginService adminLoginService) {
        this.adminLoginService = adminLoginService;
    }

    @PostMapping("/login")
    /**
     * Validates the submitted admin credentials and returns a UI-ready response body.
     *
     * @param request admin login payload from the browser
     * @return login result with success flag and admin details when credentials match
     */
    public ResponseEntity<AdminLoginResponse> login(@Valid @RequestBody AdminLoginRequest request) {
        AdminLoginResponse response = adminLoginService.login(request);
        return ResponseEntity.ok(response);
    }
}
