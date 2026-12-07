CAREERPATH AI — QUICK START

WINDOWS
1. Extract the ZIP fully.
2. Install Python 3.11 or 3.12 (enable Add Python to PATH).
3. Double-click START_PROJECT.bat.
4. Wait for dependency installation and browser launch.
5. Open http://127.0.0.1:5000 if needed. Keep the terminal open. Press Ctrl+C to stop.

VS CODE
Open the extracted CareerPath_AI folder in VS Code. In its terminal run:
  py -3.11 -m venv .venv
  .venv\Scripts\Activate.ps1
  pip install -r requirements.txt
  copy .env.example .env
  python run.py

MACOS / LINUX
  python3 -m venv .venv
  source .venv/bin/activate
  pip install -r requirements.txt
  cp .env.example .env
  python run.py

LOCAL ADMIN DEMO ONLY
URL: http://127.0.0.1:5000/admin/login
Username: admind
Password: admind2
Change credentials and secret key before public hosting.

The SQLite database is created automatically and starts empty. The previous database was removed from this distribution because it contained participant names and private account tokens.
