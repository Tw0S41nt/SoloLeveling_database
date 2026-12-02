CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    goal VARCHAR(50),
    chest TINYINT,
    biceps TINYINT,
    triceps TINYINT,
    traps TINYINT,
    delts TINYINT,
    back TINYINT,
    quads TINYINT,
    glutes TINYINT,
    calves TINYINT,
    hamstrings TINYINT
);

CREATE TABLE exercises (
    exercise_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    description VARCHAR(1000),
    image VARCHAR(255),
    video VARCHAR(255),
    body_part VARCHAR(20),
    primary_muscle VARCHAR(20),
    secondary_muscle VARCHAR(20)
);

CREATE TABLE templates (
    template_id INT AUTO_INCREMENT PRIMARY KEY,
    day_of_week VARCHAR(10) NOT NULL,
    user_id INT NOT NULL,
    CONSTRAINT fk_templates_users 
        FOREIGN KEY (user_id) REFERENCES users(user_id) 
        ON DELETE CASCADE
);

CREATE TABLE template_exercises (
    template_id INT NOT NULL,
    exercise_id INT NOT NULL,
    PRIMARY KEY (template_id, exercise_id),
    CONSTRAINT fk_te_templates 
        FOREIGN KEY (template_id) REFERENCES templates(template_id) 
        ON DELETE CASCADE,
    CONSTRAINT fk_te_exercises 
        FOREIGN KEY (exercise_id) REFERENCES exercises(exercise_id) 
        ON DELETE CASCADE
);

-- Default development user and exercises.
INSERT IGNORE INTO users (user_id, name, goal, chest, biceps, triceps, traps, delts, back, quads, glutes, calves, hamstrings) VALUES
(1, 'Gym Mouse', 'Hypertrophy', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

INSERT IGNORE INTO exercises (exercise_id, name, description, body_part, primary_muscle, secondary_muscle) VALUES
(1, 'Bench Press', 'Barbell bench press on a flat bench.', 'Upper', 'Chest', 'Triceps'),
(2, 'Squat', 'Barbell back squat.', 'Lower', 'Quads', 'Glutes'),
(3, 'Bicep Curl', 'Standing dumbbell curl.', 'Upper', 'Biceps', NULL),
(4, 'Overhead Press', 'Standing overhead press.', 'Upper', 'Delts', 'Triceps'),
(5, 'Lat Pulldown', 'Pull the bar toward the upper chest.', 'Upper', 'Back', 'Biceps'),
(6, 'Tricep Pushdown', 'Extend the elbows using a cable machine.', 'Upper', 'Triceps', NULL),
(7, 'Romanian Deadlift', 'Hip hinge with a barbell.', 'Lower', 'Hamstrings', 'Glutes'),
(8, 'Calf Raise', 'Raise the heels while standing.', 'Lower', 'Calves', NULL),
(9, 'Dumbbell Shrug', 'Raise the shoulders while holding dumbbells.', 'Upper', 'Traps', NULL),
(10, 'Hip Thrust', 'Extend the hips against resistance.', 'Lower', 'Glutes', 'Hamstrings');

-- One empty workout template for each day for Gym Mouse.
INSERT INTO templates (template_id, day_of_week, user_id) VALUES
(1, 'Monday', 1),
(2, 'Tuesday', 1),
(3, 'Wednesday', 1),
(4, 'Thursday', 1),
(5, 'Friday', 1),
(6, 'Saturday', 1),
(7, 'Sunday', 1);

-- Leave template_exercises empty until the user selects exercises.
