CREATE TABLE IF NOT EXISTS registrations (
 id TEXT PRIMARY KEY,
 registration_code TEXT NOT NULL UNIQUE,
 nama TEXT NOT NULL,
 nisn TEXT NOT NULL UNIQUE,
 tanggal_bootcamp TEXT NOT NULL DEFAULT '2027-01-16',
 whatsapp TEXT NOT NULL,
 alamat TEXT NOT NULL,
 asal_sekolah TEXT NOT NULL,
 kartu_pelajar_key TEXT NOT NULL,
 status TEXT NOT NULL DEFAULT 'Pending' CHECK(status IN ('Pending','Diterima','Ditolak')),
 certificate_key TEXT,
 certificate_uploaded_at TEXT,
 created_at TEXT NOT NULL DEFAULT (datetime('now'))
);
CREATE INDEX IF NOT EXISTS idx_registrations_created_at ON registrations(created_at);
CREATE INDEX IF NOT EXISTS idx_registrations_school ON registrations(asal_sekolah);
CREATE INDEX IF NOT EXISTS idx_registrations_status ON registrations(status);
