CREATE TABLE imported_customers (
                                    id BIGSERIAL PRIMARY KEY,
                                    task_id BIGINT REFERENCES tasks(id) ON DELETE SET NULL,
                                    customer_name VARCHAR(255) NOT NULL,
                                    email VARCHAR(255),
                                    phone VARCHAR(50),
                                    country VARCHAR(100),
                                    imported_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_imported_customers_task_id ON imported_customers(task_id);
CREATE INDEX idx_imported_customers_email ON imported_customers(email);