-- Reduz leituras de disco nas consultas mais frequentes do painel.
-- Seguro para executar no SQL Editor: so cria indices ausentes.

create index if not exists idx_dispatch_logs_company_created_at
  on public.dispatch_logs (company_id, created_at desc);

create index if not exists idx_dispatch_logs_company_status_created_at
  on public.dispatch_logs (company_id, status, created_at desc);

create index if not exists idx_dispatch_logs_schedule_created_at
  on public.dispatch_logs (schedule_id, created_at desc);

create index if not exists idx_schedules_company_active
  on public.schedules (company_id, is_active);

create index if not exists idx_contacts_company_active
  on public.contacts (company_id, is_active);

create index if not exists idx_reports_company_active_workspace
  on public.reports (company_id, is_active, workspace_id);
