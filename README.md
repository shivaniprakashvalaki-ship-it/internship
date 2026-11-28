# CareerConnect (Flask + SQLite, flat folder, no Django)

## Run locally
    python -m venv venv
    venv\Scripts\activate            (Windows)   |   source venv/bin/activate   (Mac/Linux)
    pip install -r requirements.txt

    Windows (cmd):   set APP_DEBUG=1 & set ADMIN_EMAIL=admin@example.com & set ADMIN_PASSWORD=ChangeMe#123 & python app.py
    Mac/Linux:       APP_DEBUG=1 ADMIN_EMAIL=admin@example.com ADMIN_PASSWORD='ChangeMe#123' python app.py

Open http://127.0.0.1:5000. The database file is created automatically. The admin account is created from ADMIN_EMAIL / ADMIN_PASSWORD (min 8 chars).

## Supabase resume storage (already wired in app.py)
Project URL and publishable key are set as defaults in app.py (env vars SUPABASE_URL / SUPABASE_KEY override them).
1. Supabase Dashboard -> SQL Editor -> paste and run supabase_setup.sql (creates the private 'resumes' bucket + policies).
2. Without that step every upload fails with "Upload failed (storage status 4xx)".
3. SECURITY: with the publishable key, anyone holding the key can read every resume straight from Supabase's API.
   For real student data set SUPABASE_KEY to your SECRET key on the server only, and delete the two policies.

## Workflow
1. Recruiter registers -> admin logs in -> Admin panel -> Verify company.
2. Recruiter posts a listing (Pending) -> admin approves it.
3. Students register, complete profile, browse, save, apply. Recruiters update statuses.

## Deploy on Render
Push to GitHub -> New Blueprint (render.yaml). Set ADMIN_EMAIL and ADMIN_PASSWORD in the dashboard. SECRET_KEY is generated automatically.
WARNING: Render's free web service has an ephemeral disk, so the SQLite file is wiped on every redeploy/restart.
For real use add a Render persistent disk and set DB_PATH to a file on it (e.g. /var/data/careerconnect.db), or move to PostgreSQL.
