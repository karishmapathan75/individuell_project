from queries import get_all_prodcuts, get_products_by_brand, get_customer_orders

def print_results(rows):
    for row in rows:
        print(dict(row))

if __name__ == "__main__":
  print("All Produts:")
  print_results(get_all_products())

print("\nApple Products:")
print_results(get_products_by_brand("Apple"))

print("nOrders for customer 1:")
print_results(get_customer_orders(1))


