# Electronic shop

## Setup

1. Create database and load SQL:
   psql -U postgres -d electronics_db -f schema.sql

2. Create virtual environment:
   python -m venv venv 
   venv\scripts\activate

3. Install dependencies:
   pip install -r requirements.txt

4.Set DATABASE_URL in .env:
  DATABASE_URL=postgresql://postgres:YOUR_PASSWORD@localhost:5432/electronics_db

5. Run main.py to see queries:
   python main.py   

