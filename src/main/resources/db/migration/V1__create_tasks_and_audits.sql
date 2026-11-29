CREATE TABLE tasks (
                       id BIGSERIAL PRIMARY KEY,
                       task_name VARCHAR(255) NOT NULL,
                       description TEXT,
                       task_type VARCHAR(50) NOT NULL,
                       status VARCHAR(30) NOT NULL,
                       priority VARCHAR(20) NOT NULL,
                       retry_count INT NOT NULL DEFAULT 0,
                       max_retries INT NOT NULL DEFAULT 3,
                       file_name VARCHAR(255),
                       file_path VARCHAR(512),
                       total_records INT DEFAULT 0,
                       success_records INT DEFAULT 0,
                       failed_records INT DEFAULT 0,
                       error_message TEXT,
                       created_by VARCHAR(100),
                       uploaded_by VARCHAR(100),
                       created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
                       updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
                       uploaded_at TIMESTAMPTZ,
                       completed_at TIMESTAMPTZ
);

CREATE TABLE task_audits (
                             id BIGSERIAL PRIMARY KEY,
                             task_id BIGINT NOT NULL REFERENCES tasks(id) ON DELETE CASCADE,
                             action VARCHAR(100) NOT NULL,
                             from_status VARCHAR(30),
                             to_status VARCHAR(30) NOT NULL,
                             message TEXT,
                             performed_by VARCHAR(100) NOT NULL,
                             created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_tasks_status ON tasks(status);
CREATE INDEX idx_tasks_task_type ON tasks(task_type);
CREATE INDEX idx_tasks_created_at ON tasks(created_at DESC);
CREATE INDEX idx_task_audits_task_id ON task_audits(task_id);
CREATE INDEX idx_task_audits_created_at ON task_audits(created_at);