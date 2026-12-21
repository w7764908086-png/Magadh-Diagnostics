-- MAGADH DIAGNOSTICS — READ-ONLY SUPABASE SCHEMA AUDIT
-- Safe to run in Supabase SQL Editor.
-- This script only reads metadata. It does not create, alter, or delete anything.

-- 1) Columns, types, defaults, nullability for the existing app tables.
select
  c.table_name,
  c.ordinal_position,
  c.column_name,
  c.data_type,
  c.udt_name,
  c.is_nullable,
  c.column_default
from information_schema.columns c
where c.table_schema = 'public'
  and c.table_name in (
    'appointments','audit_logs','family_members','invoice_items',
    'invoices','patients','profiles','reports','services','visits'
  )
order by c.table_name, c.ordinal_position;

-- 2) Primary keys, foreign keys, unique/check constraints.
select
  tc.table_name,
  tc.constraint_name,
  tc.constraint_type,
  kcu.column_name,
  ccu.table_name as foreign_table_name,
  ccu.column_name as foreign_column_name,
  rc.update_rule,
  rc.delete_rule
from information_schema.table_constraints tc
left join information_schema.key_column_usage kcu
  on tc.constraint_name = kcu.constraint_name
 and tc.constraint_schema = kcu.constraint_schema
left join information_schema.constraint_column_usage ccu
  on tc.constraint_name = ccu.constraint_name
 and tc.constraint_schema = ccu.constraint_schema
left join information_schema.referential_constraints rc
  on tc.constraint_name = rc.constraint_name
 and tc.constraint_schema = rc.constraint_schema
where tc.table_schema = 'public'
  and tc.table_name in (
    'appointments','audit_logs','family_members','invoice_items',
    'invoices','patients','profiles','reports','services','visits'
  )
order by tc.table_name, tc.constraint_type, tc.constraint_name;

-- 3) RLS enabled/forced status.
select
  n.nspname as schema_name,
  c.relname as table_name,
  c.relrowsecurity as rls_enabled,
  c.relforcerowsecurity as rls_forced
from pg_class c
join pg_namespace n on n.oid = c.relnamespace
where n.nspname = 'public'
  and c.relkind = 'r'
  and c.relname in (
    'appointments','audit_logs','family_members','invoice_items',
    'invoices','patients','profiles','reports','services','visits'
  )
order by c.relname;

-- 4) Existing RLS policies.
select
  schemaname,
  tablename,
  policyname,
  permissive,
  roles,
  cmd,
  qual,
  with_check
from pg_policies
where schemaname = 'public'
  and tablename in (
    'appointments','audit_logs','family_members','invoice_items',
    'invoices','patients','profiles','reports','services','visits'
  )
order by tablename, policyname;

-- 5) Triggers and their definitions on the app tables.
select
  event_object_table as table_name,
  trigger_name,
  event_manipulation,
  action_timing,
  action_orientation,
  action_statement
from information_schema.triggers
where trigger_schema = 'public'
  and event_object_table in (
    'appointments','audit_logs','family_members','invoice_items',
    'invoices','patients','profiles','reports','services','visits'
  )
order by event_object_table, trigger_name, event_manipulation;

-- 6) Public-schema functions that may be used by triggers/RPC.
select
  n.nspname as schema_name,
  p.proname as function_name,
  pg_get_function_identity_arguments(p.oid) as arguments,
  pg_get_function_result(p.oid) as return_type,
  pg_get_functiondef(p.oid) as definition
from pg_proc p
join pg_namespace n on n.oid = p.pronamespace
where n.nspname = 'public'
order by p.proname;

-- 7) Storage buckets (metadata only; does not expose file contents).
select id, name, public, file_size_limit, allowed_mime_types
from storage.buckets
order by name;
