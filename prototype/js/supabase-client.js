// Supabase-ready auth/data layer. Demo mode tab tak chalta hai jab tak
// Vercel env vars NEXT_PUBLIC_SUPABASE_URL / NEXT_PUBLIC_SUPABASE_ANON_KEY set na hon.
// Keys kabhi chat ya code me mat daalo — sirf Vercel > Settings > Environment Variables.
export const SUPABASE_URL = window.__ENV__?.SUPABASE_URL || "";
export const SUPABASE_ANON_KEY = window.__ENV__?.SUPABASE_ANON_KEY || "";
export const isLive = Boolean(SUPABASE_URL && SUPABASE_ANON_KEY);

export async function getClient() {
  if (!isLive) return null; // demo mode (localStorage)
  const { createClient } = await import("https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2/+esm");
  return createClient(SUPABASE_URL, SUPABASE_ANON_KEY);
}
// Email OTP (free): supabase.auth.signInWithOtp({ email })
// Verify:             supabase.auth.verifyOtp({ email, token, type: "email" })
// Password login:     supabase.auth.signInWithPassword({ email, password })
// Phone OTP baad me:  signInWithOtp({ phone }) — paid SMS provider (Twilio) lagega,
//                     companies.feature_flags.phone_otp se on hoga.
