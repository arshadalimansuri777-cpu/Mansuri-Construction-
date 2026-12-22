# WorkerBook — Live Setup (done 2026-12-22)

- Supabase project `workerbook`, Mumbai (ap-south-1), tables companies/profiles/workers/projects/attendance, RLS on, RPC `create_company_and_profile`.
- Email auth ON (OTP + password). Phone OTP OFF — paid SMS lagega, baad me.
- Vercel project `workerbook-preview`, env vars `SUPABASE_URL` + `SUPABASE_ANON_KEY` (Production/Preview/Development).
- Frontend config `/api/config` se aata hai. Service role key kahin use nahi hoti.
- Free plan abhi; `companies.plan` free/paid + feature_flags ready hai.
