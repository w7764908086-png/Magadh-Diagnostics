// Table names are confirmed to exist in the current public schema.
// Column names and relationships are intentionally not guessed here.
export const EXISTING_TABLES = Object.freeze([
  'appointments', 'audit_logs', 'family_members', 'invoice_items', 'invoices',
  'patients', 'profiles', 'reports', 'services', 'visits'
]);

// Add field mappings only after the complete read-only schema audit is reviewed.
export const VERIFIED_SCHEMA = false;
