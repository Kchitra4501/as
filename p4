#Smartphone Restocking
current_inventory = 3
minimum_safety_stock = 5
maximum_capacity = 20

print(f"Initial Inventory Check: {current_inventory} phones.")

#below the safety stock
if current_inventory < minimum_safety_stock:
    print("Inventory low! Initializing automated restocking loop...\n")

#Restock till maximum capacity
    while current_inventory < maximum_capacity:
        current_inventory += 1
        print(f"Added 1 phone. Current stock: {current_inventory}/20")

    print("\nRestocking complete. Shelf is at maximum capacity.")

