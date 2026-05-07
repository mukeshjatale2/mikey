"""
Run this script to populate the database with sample workers.
Usage: python manage.py shell < seed_data.py
  OR add it as a management command.
"""
import os, django
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'Worksure.settings')
django.setup()

from django.contrib.auth.models import User
from accounts.models import UserProfile
from services.models import WorkerProfile

workers_data = [
    {'first_name':'Rajesh','last_name':'Kumar','email':'rajesh@worksure.in','skill':'electrician','exp':8,'price':450,'rating':4.9,'bio':'Certified electrician with 8 years of experience in residential and commercial electrical work.','jobs':342},
    {'first_name':'Priya','last_name':'Sharma','email':'priya@worksure.in','skill':'cleaner','exp':5,'price':300,'rating':4.8,'bio':'Professional cleaner specializing in home deep cleaning and sanitization services.','jobs':210},
    {'first_name':'Mohammed','last_name':'Ali','email':'mohammed@worksure.in','skill':'plumber','exp':12,'price':500,'rating':4.7,'bio':'Expert plumber with 12 years experience fixing all types of pipe and drainage issues.','jobs':580},
    {'first_name':'Suresh','last_name':'Patil','email':'suresh@worksure.in','skill':'carpenter','exp':10,'price':600,'rating':5.0,'bio':'Master carpenter specializing in modular furniture, doors, and custom woodwork.','jobs':420},
    {'first_name':'Arjun','last_name':'Desai','email':'arjun@worksure.in','skill':'painter','exp':6,'price':380,'rating':4.6,'bio':'Interior and exterior painter with expertise in texture painting and waterproofing.','jobs':178},
    {'first_name':'Deepak','last_name':'Yadav','email':'deepak@worksure.in','skill':'ac_repair','exp':9,'price':550,'rating':4.9,'bio':'AC technician specializing in service, gas refill, and installation of all AC brands.','jobs':295},
]

for w in workers_data:
    username = w['email'].split('@')[0]
    if not User.objects.filter(username=username).exists():
        user = User.objects.create_user(
            username=username, email=w['email'], password='worksure123',
            first_name=w['first_name'], last_name=w['last_name']
        )
        UserProfile.objects.create(user=user, is_worker=True, phone='+91 98765 43210')
        WorkerProfile.objects.create(
            user=user, skill=w['skill'], experience=w['exp'],
            price_per_hour=w['price'], rating=w['rating'],
            bio=w['bio'], jobs_completed=w['jobs'],
            location='Aurangabad, Maharashtra'
        )
        print(f"Created worker: {user.get_full_name()}")
    else:
        print(f"Worker already exists: {w['first_name']} {w['last_name']}")

# Create a demo customer
if not User.objects.filter(username='demo_user').exists():
    user = User.objects.create_user(
        username='demo_user', email='demo@worksure.in', password='demo1234',
        first_name='Anjali', last_name='Mehta'
    )
    UserProfile.objects.create(user=user, is_worker=False, phone='+91 99999 00000')
    print("Created demo customer: demo@worksure.in / demo1234")

print("\n=== Seed complete! ===")
print("Demo customer: demo@worksure.in / demo1234")
print("Demo worker: rajesh@worksure.in / worksure123")
