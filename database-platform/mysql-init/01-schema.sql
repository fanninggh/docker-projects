USE devops_db;

CREATE TABLE projects (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    technology_stack VARCHAR(500),
    status ENUM('Planning', 'In Progress', 'Completed') DEFAULT 'Planning',
    started_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE daily_logs (
    id INT PRIMARY KEY AUTO_INCREMENT,
    date DATE NOT NULL,
    week INT NOT NULL,
    day INT NOT NULL,
    focus_area VARCHAR(200) NOT NULL,
    hours_invested DECIMAL(4,1),
    containers_deployed INT DEFAULT 0,
    code_commits INT DEFAULT 0,
    achievements TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO daily_logs (date, week, day, focus_area, hours_invested, containers_deployed, code_commits, achievements)
VALUES 
    ('2026-02-16', 1, 1, 'Docker Fundamentals', 3.5, 3, 6, 'LinkedIn updated, Custom Docker image built, 3 containers deployed'),
    ('2026-02-17', 1, 2, 'Docker Compose', 0, 5, 0, 'Multi-container platform with 5 services');

INSERT INTO projects (name, description, technology_stack, status, started_date)
VALUES 
    ('DevOps Learning Journey', '8-week intensive DevOps training', 'Docker, K8s, Terraform, CI/CD', 'In Progress', '2026-02-16'),
    ('Database Platform', 'Multi-database environment with Docker Compose', 'MySQL, PostgreSQL, MongoDB, Redis', 'In Progress', '2026-02-17');

SELECT 'Database Initialized!' as Status;
SELECT * FROM daily_logs;
SELECT * FROM projects;
