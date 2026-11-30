CREATE TABLE public.job_applications (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    company TEXT NOT NULL,

    role TEXT NOT NULL,

    status TEXT NOT NULL DEFAULT 'saved',

    salary NUMERIC(12, 2),

    notes TEXT,

    CONSTRAINT valid_application_status
        CHECK (
            status IN (
                'saved',
                'applied',
                'interview',
                'offer',
                'rejected'
            )
        ),

    CONSTRAINT valid_salary
        CHECK (salary >= 0),

    CONSTRAINT valid_company
        CHECK (LENGTH(TRIM(company)) > 0),

    CONSTRAINT valid_role
        CHECK (LENGTH(TRIM(role)) > 0)
);

ALTER TABLE public.job_applications
ENABLE ROW LEVEL SECURITY;
