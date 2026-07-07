-- Lua script for MySQL CRUD operations on employees table with prepared statements

local luasql = require("luasql.mysql")

-- MySQL connection details
local env = luasql.mysql()
local conn = env:connect("your_database_name", "your_username", "your_password", "localhost", 3306)

if not conn then
    print("Failed to connect to the database.")
    return
end

print("Connected to the database.")

-- Function to create a new employee
local function create_employee(first_name, last_name, salary, admition)
    local stmt = conn:prepare("INSERT INTO employees (first_name, last_name, salary, admition) VALUES (?, ?, ?, ?)")
    local result = stmt:execute(first_name, last_name, salary, admition)
    if result then
        print("Employee created successfully.")
    else
        print("Failed to create employee.")
    end
    stmt:close()
end

-- Function to read all employees
local function read_employees()
    local cursor = conn:execute("SELECT * FROM employees")
    if cursor then
        print("Employees:")
        local row = cursor:fetch({}, "a")
        while row do
            print(string.format("ID: %s, First Name: %s, Last Name: %s, Salary: %.2f, Admition: %s",
                row.id, row.first_name, row.last_name, row.salary, row.admition))
            row = cursor:fetch(row, "a")
        end
        cursor:close()
    else
        print("Failed to fetch employees.")
    end
end

 -- Function to update an employee's salary

local function update_employee_salary(employee_id, new_salary)
    local stmt = conn:prepare("UPDATE employees SET salary = ? WHERE id = ?")
    local result = stmt:execute(new_salary, employee_id)
    if result then
        print("Employee salary updated successfully.")
    else
        print("Failed to update employee salary.")
    end
    stmt:close()
end

-- Function to delete an employee

local function delete_employee(employee_id)
    local stmt = conn:prepare("DELETE FROM employees WHERE id = ?")
    local result = stmt:execute(employee_id)
    if result then
        print("Employee deleted successfully.")
    else
        print("Failed to delete employee.")
    end
    stmt:close()
end

-- Main program
print("\nChoose an operation:")
print("1. Create Employee")
print("2. Read Employees")
print("3. Update Employee Salary")
print("4. Delete Employee")
print("5. Exit")

while true do
    io.write("\nEnter your choice: ")
    local choice = tonumber(io.read())

    if choice == 1 then
        io.write("Enter first name: ")
        local first_name = io.read()
        io.write("Enter last name: ")
        local last_name = io.read()
        io.write("Enter salary: ")
        local salary = tonumber(io.read())
        io.write("Enter admition date (YYYY-MM-DD): ")
        local admition = io.read()
        create_employee(first_name, last_name, salary, admition)
    elseif choice == 2 then
        read_employees()
    elseif choice == 3 then
        io.write("Enter employee ID to update: ")
        local employee_id = tonumber(io.read())
        io.write("Enter new salary: ")
        local new_salary = tonumber(io.read())
        update_employee_salary(employee_id, new_salary)
    elseif choice == 4 then
        io.write("Enter employee ID to delete: ")
        local employee_id = tonumber(io.read())
        delete_employee(employee_id)
    elseif choice == 5 then
        print("Exiting program.")
        break
    else
        print("Invalid choice. Please try again.")
    end
end

-- Close the connection
conn:close()
env:close()
