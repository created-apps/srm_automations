-- Per-student provisioning state for a case whose Drive folder, WhatsApp
-- group, mentor and COSMIC project remain shared.
CREATE TABLE IF NOT EXISTS public.project_setup_students (
  case_id uuid NOT NULL REFERENCES public.group_cases(id) ON DELETE CASCADE,
  case_student_id uuid NOT NULL REFERENCES public.case_students(id) ON DELETE CASCADE,
  cosmic_student_id text,
  cosmic_user_id text,
  account_status text NOT NULL DEFAULT 'PENDING'
    CHECK (account_status IN ('PENDING', 'OK', 'FAILED', 'SKIPPED')),
  drive_access_status text NOT NULL DEFAULT 'PENDING'
    CHECK (drive_access_status IN ('PENDING', 'OK', 'FAILED', 'SKIPPED')),
  pending_cosmic_credentials jsonb,
  credentials_delivered_at timestamptz,
  attempts integer NOT NULL DEFAULT 0,
  last_error text,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY (case_id, case_student_id)
);

CREATE INDEX IF NOT EXISTS project_setup_students_case_status
  ON public.project_setup_students(case_id, account_status);

ALTER TABLE public.project_setup_students ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON public.project_setup_students FROM anon, authenticated;
