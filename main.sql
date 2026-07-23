CREATE TABLE profiles (
    profile_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    about_me TEXT NOT NULL,
    github_url VARCHAR(255) DEFAULT NULL,
    linkedin_url VARCHAR(255) DEFAULT NULL,
    twitter_url VARCHAR(255) DEFAULT NULL     
);

CREATE TABLE skills (
    skill_id INT AUTO_INCREMENT PRIMARY KEY,
    skill_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE projects (
    project_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    description TEXT NOT NULL,
    repo_link VARCHAR(255) NOT NULL,
    backend_repo VARCHAR(255) DEFAULT NULL,
    live_link VARCHAR(255),
    image_path VARCHAR(255) DEFAULT NULL,
    profile_id INT NOT NULL,
    show_on_cv BOOLEAN DEFAULT TRUE,
    see_how_it_works VARCHAR(255) DEFAULT NULL,
    display_order INT DEFAULT 0,
    foreign key(profile_id) references profiles(profile_id) on delete cascade
);

-- Each person's skills
CREATE TABLE profile_skills (
    profile_id INT,
    skill_id INT,
    PRIMARY KEY (profile_id, skill_id),
    FOREIGN KEY (profile_id) REFERENCES profiles(profile_id) ON DELETE CASCADE,
    FOREIGN KEY (skill_id) REFERENCES skills(skill_id) ON DELETE CASCADE
);

-- Skills used in each project
CREATE TABLE project_skills (
    project_id INT,
    skill_id INT,
    PRIMARY KEY (project_id, skill_id),
    FOREIGN KEY (project_id) REFERENCES projects(project_id) ON DELETE CASCADE,
    FOREIGN KEY (skill_id) REFERENCES skills(skill_id) ON DELETE CASCADE
);