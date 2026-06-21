CREATE DATABASE IF NOT EXISTS vidhyavahan;
USE vidhyavahan;

CREATE TABLE IF NOT EXISTS admin_users (
    id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    admin_id VARCHAR(50) NOT NULL UNIQUE,
    admin_name VARCHAR(100) NOT NULL,
    password VARCHAR(255) NOT NULL,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO admin_users (admin_id, admin_name, password, active)
SELECT 'admin01', 'System Admin', 'admin123', TRUE
WHERE NOT EXISTS (
    SELECT 1
    FROM admin_users
    WHERE admin_id = 'admin01'
);
