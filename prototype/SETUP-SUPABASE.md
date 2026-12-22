# Supabase Setup — Arsad ke steps (10 minute)

App abhi **Demo Mode** me hai (data phone/browser me). Real sab-phone-sync ke liye:

1. supabase.com pe free account banao, **New Project** banao (region: Mumbai ap-south-1).
2. Dashboard > **SQL Editor** me `supabase/schema.sql` ka poora code paste karke **Run** karo.
3. Dashboard > **Authentication > Providers**: Email ON rakho (OTP email pe free jayega).
   Phone OTP abhi OFF rakho — uske liye paid SMS (Twilio) lagega, baad me jodenge.
4. Dashboard > **Settings > API** se **Project URL** aur **anon public key** copy karo.
   **Ye keys chat me mat bhejna.**
5. Vercel project > Settings > Environment Variables me daalo:
   - `SUPABASE_URL` = Project URL
   - `SUPABASE_ANON_KEY` = anon key
6. Remy ko bolo "keys daal di" — phir demo mode hata ke real login + sync live kar dungi.

## Free abhi, Paid baad me
Schema me `companies.plan` (free/paid) aur `feature_flags` pehle se hai.
Paid launch pe sirf plan badlega, app dobara banana nahi padega. Updates Vercel se
auto-deploy honge; Play Store/App Store ke liye baad me isi code ko wrap karenge.
