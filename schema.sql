CREATE TABLE vrinda_store_order_lines (
            line_id INTEGER PRIMARY KEY,
            order_id TEXT NOT NULL,
            order_date TEXT NOT NULL,
            status TEXT NOT NULL,
            channel TEXT NOT NULL,
            category TEXT NOT NULL,
            quantity INTEGER NOT NULL,
            currency TEXT NOT NULL,
            amount_inr NUMERIC NOT NULL
        );
