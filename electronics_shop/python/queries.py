from sqlalchemy import text
from database import engine

def get_all_products():
    query = text("SELECT id, name, price, category, FROM products ORDER BY name")
    with engine.connect()as conn:
        return conn.execute(query).fetchall()
    
def get_products_by_brand(brand_name):
    query = text("""
       Select p.id,p.name,p.category
       FROM products p
       JOIN brands b ON p.brand_id = b.id
       WHERE LOWER(b.name) = LOWER(:brand)          
       ORDER BY p.name
       """) 
    with engine.connect() as conn:
        return conn.execute(query,{"brand":brand_name}).fetchall()

def get_customer_orders(customer_id):
    query = text("SELECT * FROM orders WHERE customer_id = :cid ORDER BY order_date DESC")
    with engine.connect() as conn:
        return conn.execute(query, {"cid": customer_id}).fetchall()
      
