CREATE TABLE IF NOT EXISTS internships (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL CHECK (length(trim(title)) BETWEEN 1 AND 120),
    company TEXT NOT NULL CHECK (length(trim(company)) BETWEEN 1 AND 120),
    location TEXT NOT NULL CHECK (length(trim(location)) BETWEEN 1 AND 120),
    employment_type TEXT NOT NULL CHECK (employment_type IN ('onsite', 'hybrid', 'remote')),
    status TEXT NOT NULL CHECK (status IN ('saved', 'applied', 'interviewing', 'offered', 'rejected', 'withdrawn')),
    start_date TEXT,
    end_date TEXT,
    description TEXT CHECK (description IS NULL OR length(description) <= 2000),
    application_url TEXT CHECK (application_url IS NULL OR length(application_url) <= 2048),
    created_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ', 'now')),
    updated_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ', 'now')),
    CHECK (start_date IS NULL OR date(start_date) IS NOT NULL),
    CHECK (end_date IS NULL OR date(end_date) IS NOT NULL),
    CHECK (start_date IS NULL OR end_date IS NULL OR end_date >= start_date)
);

CREATE INDEX IF NOT EXISTS idx_internships_status ON internships(status);
CREATE INDEX IF NOT EXISTS idx_internships_updated_at ON internships(updated_at DESC);
