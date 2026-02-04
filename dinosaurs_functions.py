import mysql.connector

def print_table(connection):
    print("These are the available tables to view: dinosaurs, family, location, location_has_dinosaurs, time_period")
    table = input("Which table would you like to print? ").strip()

    valid_tables = ["dinosaurs", "family", "time_period", "location", "location_has_dinosaurs"]

    if table not in valid_tables:
        print("Invalid table name.")
        return
    
    cursor = connection.cursor()

    query = f"SELECT * FROM {table};"
    cursor.execute(query)

    rows = cursor.fetchall()

    for row in rows:
        print(row)

    cursor.close()

def insert_dinosaur(connection):
    cursor = connection.cursor()
    sql = """
        INSERT INTO dinosaurs (dinosaur_id, dinosaur_name, dinosaurs_scientific_name, family_id, time_period_id)
        VALUES (%s, %s, %s, %s, %s)
    """
    id = input("Enter the id for the dinosaur: ").strip()
    name = input("Enter the name of the dinosaur to add to the database: ").strip()
    scientific = input("Enter the scientific name of the dinosaur: ").strip()
    family_id = input("Enter the family id: ").strip()
    time_period_id = input("Enter the time period id: ").strip()


    cursor.execute(sql, (id, name, scientific, family_id, time_period_id))
    connection.commit()
    cursor.close()

def edit_dinosaur(connection):
    cursor = connection.cursor()

    print("\n=== Edit Dinosaur ===")
    dinosaur_id = input("Enter the ID of the dinosaur to edit: ")

    # Check if the dinosaur exists
    cursor.execute("SELECT * FROM dinosaurs WHERE dinosaur_id = %s", (dinosaur_id,))
    result = cursor.fetchone()

    if not result:
        print("No dinosaur found with that ID.")
        cursor.close()
        return

    print("\nWhat would you like to update?")
    print("1. Name")
    print("2. Scientific Name")
    print("3. Family ID")
    print("4. Time Period ID")
    print("5. Cancel")

    choice = input("Choose an option: ")

    if choice == "1":
        new_value = input("Enter new dinosaur name: ")
        sql = "UPDATE dinosaurs SET dinosaur_name = %s WHERE dinosaur_id = %s"
        cursor.execute(sql, (new_value, dinosaur_id))

    elif choice == "2":
        new_value = input("Enter new scientific name: ")
        sql = "UPDATE dinosaurs SET dinosaurs_scientific_name = %s WHERE dinosaur_id = %s"
        cursor.execute(sql, (new_value, dinosaur_id))

    elif choice == "3":
        new_value = input("Enter new family ID: ")
        sql = "UPDATE dinosaurs SET family_id = %s WHERE dinosaur_id = %s"
        cursor.execute(sql, (new_value, dinosaur_id))

    elif choice == "4":
        new_value = input("Enter new time period ID: ")
        sql = "UPDATE dinosaurs SET time_period_id = %s WHERE dinosaur_id = %s"
        cursor.execute(sql, (new_value, dinosaur_id))

    elif choice == "5":
        print("Edit cancelled.")
        cursor.close()
        return

    else:
        print("Invalid choice.")
        cursor.close()
        return

    connection.commit()
    cursor.close()
    print("Dinosaur updated successfully.")

def delete_dinosaur(connection):
    cursor = connection.cursor()

    print("\n=== Delete Dinosaur ===")
    dinosaur_id = input("Enter the ID of the dinosaur to delete: ")

    # Check if the dinosaur exists
    cursor.execute("SELECT dinosaur_name FROM dinosaurs WHERE dinosaur_id = %s", (dinosaur_id,))
    result = cursor.fetchone()

    if not result:
        print("No dinosaur found with that ID.")
        cursor.close()
        return

    dinosaur_name = result[0]
    print(f"\nYou are about to delete: {dinosaur_name}")
    confirm = input("Are you sure you want to delete this dinosaur? (y/n): ").strip().lower()

    if confirm != "y":
        print("Deletion cancelled.")
        cursor.close()
        return

    # Perform the deletion
    cursor.execute("DELETE FROM dinosaurs WHERE dinosaur_id = %s", (dinosaur_id,))
    connection.commit()
    cursor.close()

    print("Dinosaur deleted successfully.")

def view_dinosaur_details(connection):
    cursor = connection.cursor()

    print("\n=== View Dinosaur Details ===")
    dinosaur_id = input("Enter the ID of the dinosaur: ")

    # JOIN across dinosaurs, time_period, and location tables
    sql = """
        SELECT 
            d.dinosaur_name,
            t.time_period,
            l.continent
        FROM dinosaurs d
        JOIN time_period t ON d.time_period_id = t.time_period_id
        JOIN location_has_dinosaurs ld ON d.dinosaur_id = ld.dinosaur_id
        JOIN location l ON ld.continent_id = l.continent_id
        WHERE d.dinosaur_id = %s
    """

    cursor.execute(sql, (dinosaur_id,))
    results = cursor.fetchall()

    if not results:
        print("No dinosaur found with that ID, or no location data available.")
        cursor.close()
        return

    print("\n=== Dinosaur Information ===")
    for row in results:
        name, period, location = row
        print(f"Name: {name}")
        print(f"Time Period: {period}")
        print(f"Found In: {location}")
        print("---------------------------")

    cursor.close()