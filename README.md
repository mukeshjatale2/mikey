# WorkSure – Django Web Application

## ⚡ ONE-CLICK SETUP

### Windows
```
Double-click:  setup_and_run.bat
```

### Mac / Linux
```bash
chmod +x setup_and_run.sh
./setup_and_run.sh
```

Both scripts will automatically:
1. Create a virtual environment (`venv/`)
2. Install Django inside it
3. Run database migrations
4. Seed 8 demo workers + demo accounts
5. Start the server at http://127.0.0.1:8000

---

## 🔧 Manual Setup (if scripts don't work)

```bash
# 1. Create and activate venv
python -m venv venv

# Windows:
venv\Scripts\activate

# Mac/Linux:
source venv/bin/activate

# 2. Install Django
pip install django

# 3. Create database tables
python manage.py migrate

# 4. Load demo data
python manage.py seed_data

# 5. Run server
python manage.py runserver
```

Open → http://127.0.0.1:8000

---

## 🔑 Demo Accounts

| Role     | Email                  | Password     |
|----------|------------------------|--------------|
| Customer | anjali@worksure.in     | customer123  |
| Worker   | rajesh@worksure.in     | worker123    |
| Admin    | admin (username)       | admin123     |

Admin panel → http://127.0.0.1:8000/admin/

---

## 📁 Project Structure

```
WorksureFinal/
├── setup_and_run.bat        ← Windows one-click launcher
├── setup_and_run.sh         ← Mac/Linux one-click launcher
├── manage.py
│
├── accounts/                ← Login, Signup, Logout
│   ├── models.py            → UserProfile
│   ├── views.py             → login_user, signup_user, logout_user
│   ├── urls.py
│   └── migrations/
│
├── services/                ← Home, Workers, Booking, Review
│   ├── models.py            → WorkerProfile, Booking, Review
│   ├── views.py             → home, worker_list, book_worker, etc.
│   ├── urls.py
│   ├── migrations/
│   ├── templatetags/
│   │   └── worksure_tags.py → {% is_worker %} safe filter
│   └── management/commands/
│       └── seed_data.py     → loads demo data
│
├── dashboard/               ← User + Worker dashboards
│   ├── views.py             → accept/reject/complete bookings
│   └── urls.py
│
├── templates/               ← All HTML pages
│   ├── base.html
│   ├── index.html
│   ├── login.html
│   ├── signup-user.html
│   ├── workers.html
│   ├── worker-detail.html
│   ├── booking.html
│   ├── booking-confirm.html
│   ├── dashboard-user.html
│   ├── dashboard-worker.html
│   ├── worker-requests.html
│   ├── services.html
│   └── review.html
│
└── static/
    ├── style.css
    └── script.js
```

---

## 🔗 All Working URLs

| URL | Page |
|-----|------|
| / | Home |
| /services/ | All Services |
| /workers/ | Find Workers |
| /workers/?skill=electrician | Filter by skill |
| /workers/<id>/ | Worker Profile |
| /book/<id>/ | Book a Worker |
| /booking/confirm/<id>/ | Booking Confirmed |
| /accounts/login/ | Login |
| /accounts/signup/ | Sign Up |
| /accounts/logout/ | Logout |
| /dashboard/user/ | Customer Dashboard |
| /dashboard/worker/ | Worker Dashboard |
| /dashboard/worker/requests/ | Job Requests |
| /admin/ | Django Admin |
