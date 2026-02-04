import mysql.connector
import dinosaurs_functions 

df = dinosaurs_functions

# Connects to the database (number 1)
connection = mysql.connector.connect(
    host="localhost",
    user="root",
    password="", # <-- Enter your mySQL Workbench password here
    database="dinosaurs"
)

# Running the requirements
# 1. Connect to database
# 2. Query Data 
# 3. Add to DataBase 
# 4. Update data in database 
# 5. Delete data from database
# 6. Use a JOIN (Stretch challenge)


def main():
    running = True

    while running:
        print("\n=== Main Menu ===")
        print("1. View Table")
        print("2. View Specific Dinosaur")
        print("3. Insert Dinosaur")
        print("4. Edit Dinosaur")
        print("5. Delete Dinosaur")
        print("6. Quit Program")

        choice = input("Choose an option: ")

        if choice == "1":
            df.print_table(connection)
        elif choice == "2":
            df.view_dinosaur_details(connection)
        elif choice == "3":
            df.insert_dinosaur(connection)
        elif choice == "4":
            df.edit_dinosaur(connection)
        elif choice == "5":
            df.delete_dinosaur(connection)
        elif choice == "6":
            print("Goodbye!")
            running = False
        else:
            print("Invalid choice. Try again.")


main()