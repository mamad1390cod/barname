-- ============================================================================
-- CHRONOS PRODUCTIVITY SUITE - SQLITE DATABASE SCHEMA (PRODUCTION GRADE)
-- Designed for .NET 9 EF Core / SQLite Encryption (SQLCipher / AES-256)
-- ============================================================================

PRAGMA foreign_keys = ON;
PRAGMA journal_mode = WAL; -- Write-Ahead Logging for high speed & concurrency
PRAGMA synchronous = NORMAL;

-- 1. CATEGORIES TABLE
CREATE TABLE IF NOT EXISTS Categories (
    Id TEXT PRIMARY KEY NOT NULL,
    Name TEXT NOT NULL UNIQUE,
    ColorHex TEXT NOT NULL DEFAULT '#E0F2FE',
    IconName TEXT NOT NULL DEFAULT 'BookOpen',
    IsCustom INTEGER NOT NULL DEFAULT 0,
    CreatedAt TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- 2. TASKS TABLE (Daily, Weekly, Monthly, Yearly scheduled items)
CREATE TABLE IF NOT EXISTS Tasks (
    Id TEXT PRIMARY KEY NOT NULL,
    Title TEXT NOT NULL,
    Description TEXT NULL,
    CategoryId TEXT NOT NULL,
    Priority TEXT NOT NULL CHECK(Priority IN ('low', 'medium', 'high')),
    StartTime TEXT NULL, -- "HH:MM"
    EndTime TEXT NULL,   -- "HH:MM"
    TaskDate TEXT NOT NULL, -- "YYYY-MM-DD"
    ColorHex TEXT NULL,
    IsCompleted INTEGER NOT NULL DEFAULT 0,
    CompletedAt TEXT NULL,
    CreatedAt TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY(CategoryId) REFERENCES Categories(Id) ON DELETE RESTRICT
);

CREATE INDEX IF NOT EXISTS IX_Tasks_TaskDate ON Tasks(TaskDate);
CREATE INDEX IF NOT EXISTS IX_Tasks_CategoryId ON Tasks(CategoryId);

-- 3. TASK TAGS TABLE (Many-to-Many mapping)
CREATE TABLE IF NOT EXISTS TaskTags (
    TaskId TEXT NOT NULL,
    Tag TEXT NOT NULL,
    PRIMARY KEY (TaskId, Tag),
    FOREIGN KEY(TaskId) REFERENCES Tasks(Id) ON DELETE CASCADE
);

-- 4. GOALS TABLE (Quantifiable targets)
CREATE TABLE IF NOT EXISTS Goals (
    Id TEXT PRIMARY KEY NOT NULL,
    Title TEXT NOT NULL,
    PeriodType TEXT NOT NULL CHECK(PeriodType IN ('daily', 'weekly', 'monthly', 'yearly')),
    TargetValue REAL NOT NULL,
    CurrentValue REAL NOT NULL DEFAULT 0,
    Unit TEXT NOT NULL, -- e.g. "ساعت", "جلسه"
    CategoryId TEXT NOT NULL,
    StartDate TEXT NOT NULL,
    EndDate TEXT NOT NULL,
    IsAchieved INTEGER NOT NULL DEFAULT 0,
    FOREIGN KEY(CategoryId) REFERENCES Categories(Id) ON DELETE CASCADE
);

-- 5. HABITS TABLE (Atomic Habit Tracker)
CREATE TABLE IF NOT EXISTS Habits (
    Id TEXT PRIMARY KEY NOT NULL,
    Title TEXT NOT NULL,
    CategoryId TEXT NOT NULL,
    CurrentStreak INTEGER NOT NULL DEFAULT 0,
    LongestStreak INTEGER NOT NULL DEFAULT 0,
    TargetDailyCount INTEGER NULL DEFAULT 1,
    IconName TEXT NOT NULL DEFAULT 'Flame',
    CreatedAt TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY(CategoryId) REFERENCES Categories(Id) ON DELETE SET NULL
);

-- 6. HABIT COMPLETION LOGS
CREATE TABLE IF NOT EXISTS HabitLogs (
    Id TEXT PRIMARY KEY NOT NULL,
    HabitId TEXT NOT NULL,
    LogDate TEXT NOT NULL, -- "YYYY-MM-DD"
    CompletedCount INTEGER NOT NULL DEFAULT 1,
    Timestamp TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY(HabitId) REFERENCES Habits(Id) ON DELETE CASCADE,
    UNIQUE(HabitId, LogDate)
);

-- 7. TIME LOGS TABLE (Recorded Timer sessions - Pomodoro/Stopwatch)
CREATE TABLE IF NOT EXISTS TimeLogs (
    Id TEXT PRIMARY KEY NOT NULL,
    TaskId TEXT NULL,
    CategoryId TEXT NOT NULL,
    ActivityTitle TEXT NOT NULL,
    DurationMinutes INTEGER NOT NULL CHECK(DurationMinutes > 0),
    LogDate TEXT NOT NULL, -- "YYYY-MM-DD"
    LoggedAt TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY(TaskId) REFERENCES Tasks(Id) ON DELETE SET NULL,
    FOREIGN KEY(CategoryId) REFERENCES Categories(Id) ON DELETE RESTRICT
);

CREATE INDEX IF NOT EXISTS IX_TimeLogs_LogDate ON TimeLogs(LogDate);

-- 8. NOTES & CHECKLISTS
CREATE TABLE IF NOT EXISTS Notes (
    Id TEXT PRIMARY KEY NOT NULL,
    Title TEXT NOT NULL,
    ContentMarkdown TEXT NULL,
    UpdatedAt TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS ChecklistItems (
    Id TEXT PRIMARY KEY NOT NULL,
    NoteId TEXT NOT NULL,
    ItemText TEXT NOT NULL,
    IsCompleted INTEGER NOT NULL DEFAULT 0,
    SortOrder INTEGER NOT NULL DEFAULT 0,
    FOREIGN KEY(NoteId) REFERENCES Notes(Id) ON DELETE CASCADE
);

-- 9. ACHIEVEMENTS & GAMIFICATION
CREATE TABLE IF NOT EXISTS Achievements (
    Id TEXT PRIMARY KEY NOT NULL,
    Title TEXT NOT NULL,
    Description TEXT NOT NULL,
    IconName TEXT NOT NULL,
    Progress REAL NOT NULL DEFAULT 0,
    MaxProgress REAL NOT NULL,
    IsUnlocked INTEGER NOT NULL DEFAULT 0,
    UnlockedAt TEXT NULL
);

-- 10. USER SETTINGS & PERFORMANCE CACHE
CREATE TABLE IF NOT EXISTS UserProfile (
    Key TEXT PRIMARY KEY NOT NULL,
    Value TEXT NOT NULL
);

-- Insert Default Categories
INSERT OR IGNORE INTO Categories (Id, Name, ColorHex, IconName, IsCustom) VALUES
('cat-1', 'مطالعه', '#E0F2FE', 'BookOpen', 0),
('cat-2', 'ورزش', '#DCFCE7', 'Dumbbell', 0),
('cat-3', 'استراحت', '#F3E8FF', 'Coffee', 0),
('cat-4', 'خواب', '#E0E7FF', 'Moon', 0),
('cat-5', 'بازی', '#FFEDD5', 'Gamepad2', 0),
('cat-6', 'کار', '#DBEAFE', 'Briefcase', 0),
('cat-7', 'یادگیری', '#FEF9C3', 'GraduationCap', 0),
('cat-8', 'شخصی', '#FCE7F3', 'User', 0);
