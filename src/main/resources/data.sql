-- Passwords are encoded with BCrypt: "password123" -> $2a$10$Dow1DJ7tY79DbDeihdj5ZOV/XAIN5eVwZsMIfAf5BgU984wgKLFy
-- "admin123" -> $2a$10$EIXCh8ailqXFz3vY9VOGBevWXTjhFRentMUR3pvN8MPmMXxMvmP0e

INSERT INTO users (username, password, role) VALUES 
('user123', '$2a$10$Dow1DJ7tY79DbDeihdj5ZOV/XAIN5eVwZsMIfAf5BgU984wgKLFy', 'USER'),
('admin', '$2a$10$EIXCh8ailqXFz3vY9VOGBevWXTjhFRentMUR3pvN8MPmMXxMvmP0e', 'ADMIN');
