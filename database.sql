-- Task table
CREATE TABLE Task (
    id          INTEGER PRIMARY KEY,
    name        TEXT NOT NULL,
    description TEXT
);

-- Course table
CREATE TABLE Course (
    id          INTEGER PRIMARY KEY,
    name        TEXT NOT NULL,
    description TEXT
);

-- Student table
CREATE TABLE Student (
    id       INTEGER PRIMARY KEY,
    name     TEXT NOT NULL,
    birthday DATE,
    major    TEXT
);

-- Assignment table (links Task + Course)
CREATE TABLE Assignment (
    id         INTEGER PRIMARY KEY,
    id_task    INTEGER NOT NULL,
    id_course  INTEGER NOT NULL,
    FOREIGN KEY (id_task)   REFERENCES Task(id),
    FOREIGN KEY (id_course) REFERENCES Course(id)
);

-- Completion table (which student did which assignment and when)
CREATE TABLE Completion (
    id            INTEGER PRIMARY KEY,
    id_assignment INTEGER NOT NULL,
    id_student    INTEGER NOT NULL,
    time          DATETIME NOT NULL,
    FOREIGN KEY (id_assignment) REFERENCES Assignment(id),
    FOREIGN KEY (id_student)    REFERENCES Student(id)
);

-- Credits table (grades & credits per course per student)
CREATE TABLE Credits (
    id          INTEGER PRIMARY KEY,
    id_course   INTEGER NOT NULL,
    id_student  INTEGER NOT NULL,
    date        DATE,
    grade       REAL,
    credits     REAL,
    FOREIGN KEY (id_course)  REFERENCES Course(id),
    FOREIGN KEY (id_student) REFERENCES Student(id)
);



