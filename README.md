# CareerPath AI — Project
CareerPath AI is an intelligent career guidance and recommendation web application built with Python and Flask. It analyzes students' education, skills, interests, and aptitude to provide personalized career recommendations, skill-gap analysis, and career insights through an interactive research dashboard.

A Flask-based career assessment and explainable career recommendation website, with a research dashboard, SQLite persistence, reference datasets, and a modular API.

## Included
- Public career exploration and student assessment website
- Explainable weighted career matching and skill-gap suggestions
- Research dashboard and consent-filtered participant analytics
- Education, career, skills, and aptitude reference datasets in `1_Data/`
- Admin area, bookmarks, CSV export, and SQLite database auto-creation
- Modular API under `/api/v2/` and automated tests

## Requirements
- Python 3.11 or 3.12 recommended
- Internet access for first-time package installation
- Windows, macOS, or Linux

## Quick start — Windows
1. Extract this ZIP completely.
2. Install Python 3.11 or 3.12 and enable **Add Python to PATH**.
3. Double-click `START_PROJECT.bat`.
4. Wait for setup, then open `http://127.0.0.1:5000`.
5. Keep the terminal open while using the site; press `Ctrl+C` to stop.

Or use VS Code terminal:
```powershell
py -3.11 -m venv .venv
.venv\Scripts\Activate.ps1
python -m pip install --upgrade pip
pip install -r requirements.txt
copy .env.example .env
python run.py
```

## macOS / Linux
```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
pip install -r requirements.txt
cp .env.example .env
python run.py
```
Then visit `http://127.0.0.1:5000`.

## Admin login (local demo only)
- URL: `http://127.0.0.1:5000/admin/login`
- Username: `admind`
- Password: `admind2`

These are development-only defaults. Change them before any public deployment by setting `CAREERPATH_ADMIN_USER` and `CAREERPATH_ADMIN_PASSWORD` in `.env`. Set a random `CAREERPATH_SECRET_KEY` of at least 32 characters. For production also set `CAREERPATH_ENV=production`, use HTTPS, and deploy behind a production WSGI server. Never use the demo credentials publicly.

## Tests and data checks
```bash
pytest -q
python 8_Tests/check_data_files.py
```

## API endpoints
- `GET /api/v2/health`
- `GET /api/v2/reference/classifications`
- `GET /api/v2/reference/careers`
- `GET /api/v2/data-quality`
- `POST /api/v2/recommendations`

## Project structure
```text
CareerPath_AI/
├── 1_Data/                 # Master reference JSON and CSV template
├── 7_Website/              # Main Flask website implementation
├── 8_Tests/                # Reference-data validation helper
├── 9_Documentation/        # Research and technical documentation
├── careerpath/             # Modular services and API routes
├── tests/                  # Automated unit tests
├── run.py                  # Application entry point
├── requirements.txt
└── START_PROJECT.bat       # Windows setup and launcher
```

## Important notes
- The SQLite database is created automatically on first run. The original bundled database was intentionally excluded because it contained participant names, private owner tokens, and an administrator account. This clean package starts with an empty database.
- Do not upload `.env`, `.db`/`.sqlite3` files, participant exports, or secrets to GitHub.
- The project is a research prototype. Its career catalogue is an illustrative reference dataset, not a verified labour-market source. Recommendation match scores are not measured prediction accuracy. Research statistics describe only eligible, consented records stored in the local installation.
- GitHub Pages cannot run this Flask/Python backend. For a public live website, deploy the Flask app to a Python-capable host and configure persistent storage, secrets, and HTTPS.

🌟If you found CareerPath AI useful or insightful, consider giving this Project repository a ⭐ star on GitHub!
