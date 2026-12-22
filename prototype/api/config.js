// Serves public Supabase config to the browser.
// SUPABASE_ANON_KEY is the publishable/anon key — safe in browser, RLS protects data.
// Never expose service_role here.
export default function handler(req, res) {
  res.setHeader('Cache-Control', 'no-store');
  res.status(200).json({
    supabaseUrl: process.env.SUPABASE_URL || '',
    supabaseAnonKey: process.env.SUPABASE_ANON_KEY || ''
  });
}
