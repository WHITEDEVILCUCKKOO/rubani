ALTER TABLE video_files ADD COLUMN IF NOT EXISTS part_no INT UNSIGNED NOT NULL DEFAULT 1, ADD COLUMN IF NOT EXISTS part_title VARCHAR(191) NULL;
ALTER TABLE lecture_videos ADD COLUMN IF NOT EXISTS part_no INT UNSIGNED NOT NULL DEFAULT 1;
INSERT IGNORE INTO permissions(code,description) VALUES ('videos.download','Download original video from CRM');
