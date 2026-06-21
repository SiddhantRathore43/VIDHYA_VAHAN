package org.example.admin.dto;

public class AdminLoginResponse {

    private final boolean success;
    private final String message;
    private final String adminId;
    private final String adminName;

    public AdminLoginResponse(boolean success, String message, String adminId, String adminName) {
        this.success = success;
        this.message = message;
        this.adminId = adminId;
        this.adminName = adminName;
    }

    public boolean isSuccess() {
        return success;
    }

    public String getMessage() {
        return message;
    }

    public String getAdminId() {
        return adminId;
    }

    public String getAdminName() {
        return adminName;
    }
}
