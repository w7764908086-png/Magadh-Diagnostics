import { supabase, supabaseConfigured } from './supabase/client.js';
import { onAuthStateChange, getSession, getCurrentAppRole } from './supabase/auth.js';

// Keep the supplied V3.3 UI intact. This bootstrap adds no visual redesign.
// Database CRUD is deliberately gated until columns, FKs and RLS policies are verified.
window.MagadhApp = {
  configured: supabaseConfigured,
  supabase,
  auth: { onAuthStateChange, getSession, getCurrentAppRole },
  dataReady: false,
  status: supabaseConfigured ? 'supabase-configured-schema-audit-pending' : 'demo-mode-no-supabase-config'
};

if (supabaseConfigured) {
  getSession().then(async (session) => {
    window.MagadhApp.session = session;
    if (session) {
      try { window.MagadhApp.role = await getCurrentAppRole(); }
      catch (error) { console.warn('[Magadh Diagnostics] Role lookup unavailable:', error.message); }
    }
  }).catch((error) => console.error('[Magadh Diagnostics] Session check failed:', error.message));

  window.MagadhApp.unsubscribeAuth = onAuthStateChange(async (_event, session) => {
    window.MagadhApp.session = session;
    window.MagadhApp.role = session ? await getCurrentAppRole().catch(() => null) : null;
  });
}

console.info('[Magadh Diagnostics] Bootstrap loaded:', window.MagadhApp.status);
