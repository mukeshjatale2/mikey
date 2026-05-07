#!/bin/bash
set -e

echo ""
echo "============================================"
echo "  WorkSure Django Project – Auto Setup"
echo "============================================"
echo ""

# ── Step 1: Create virtual environment ──────────────────────────────────────
echo "[1/5] Creating virtual environment..."
python3 -m venv venv
echo "      Done."

# ── Step 2: Activate venv ───────────────────────────────────────────────────
echo "[2/5] Activating virtual environment..."
source venv/bin/activate

# ── Step 3: Install Django ───────────────────────────────────────────────────
echo "[3/5] Installing Django (requires internet)..."
pip install django --quiet
echo "      Django installed."

# ── Step 4: Run migrations ───────────────────────────────────────────────────
echo "[4/5] Running database migrations..."
python manage.py migrate --run-syncdb
echo "      Database ready."

# ── Step 5: Seed demo data ───────────────────────────────────────────────────
echo "[5/5] Loading demo workers and accounts..."
python manage.py seed_data

echo ""
echo "============================================"
echo "  Server starting at http://127.0.0.1:8000"
echo "============================================"
echo ""
echo "  Demo accounts:"
echo "  Customer : anjali@worksure.in  / customer123"
echo "  Worker   : rajesh@worksure.in  / worker123"
echo "  Admin    : http://127.0.0.1:8000/admin  (admin / admin123)"
echo ""
echo "  Press Ctrl+C to stop the server."
echo ""

# Open browser
(sleep 2 && open http://127.0.0.1:8000 2>/dev/null || xdg-open http://127.0.0.1:8000 2>/dev/null) &

python manage.py runserver
