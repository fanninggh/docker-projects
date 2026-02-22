CREATE TABLE IF NOT EXISTS microservices (
    id SERIAL PRIMARY KEY,
    service_name VARCHAR(100) NOT NULL,
    description TEXT,
    port INT,
    technology VARCHAR(50),
    status VARCHAR(20) DEFAULT 'running',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO microservices (service_name, description, port, technology, status)
VALUES 
    ('mysql', 'MySQL Database', 3306, 'MySQL 8.0', 'running'),
    ('postgres', 'PostgreSQL Database', 5432, 'PostgreSQL 15', 'running'),
    ('mongodb', 'MongoDB Database', 27017, 'MongoDB 7', 'running'),
    ('redis', 'Redis Cache', 6379, 'Redis 7', 'running'),
    ('phpmyadmin', 'MySQL Admin', 8080, 'phpMyAdmin', 'running');

SELECT 'PostgreSQL Initialized!' as status;
SELECT * FROM microservices ORDER BY service_name;
