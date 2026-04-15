# DBMS Lab Project

This project demonstrates a simple frontend-backend setup with MySQL database.

## Setup Instructions

1. **MySQL Setup:**
   - Ensure MySQL server is running.
   - Create a database named `dbms_lab` or run the `project.sql` file to create it.
   - Copy `.env.example` to `.env` and update the MySQL credentials there.

2. **Run the SQL script:**
   - Open MySQL command line or a MySQL client.
   - Run: `source project.sql` or execute the contents of `project.sql`.

3. **Install Dependencies:**
   - Run: `npm install`

4. **Start the Server:**
   - Run: `node server.js`
   - The server will run on http://localhost:3000

5. **Open the Frontend:**
   - Option 1: Open `index.html` directly in your web browser (may have CORS issues).
   - Option 2: Run `npm run serve` to start a local server on http://localhost:8080, then open that URL.

## Features

- View all products from the MySQL table.
- Add new products through the web interface.
- Edit existing products through the web interface.
- Delete products through the web interface.
- Execute SQL queries directly through the web interface.
- Make changes using MySQL command line and refresh the frontend.
- Changes are reflected immediately in the frontend.

## Using MySQL Command Line

You can also make changes directly in MySQL and see them reflected on the frontend:

1. **Open MySQL command line:**
   ```bash
   mysql -u root -p
   ```

2. **Select your database:**
   ```sql
   USE dbms_lab;
   ```

3. **Execute queries:**
   ```sql
   INSERT INTO products (name, price) VALUES ('New Product', 19.99);
   UPDATE products SET price = 24.99 WHERE id = 1;
   DELETE FROM products WHERE id = 2;
   ```

4. **After making changes, click the "Refresh" button** in the web interface to see your changes.

## API Endpoints

- GET /api/products - Get all products
- POST /api/products - Add a new product
- PUT /api/products/:id - Update a product
- DELETE /api/products/:id - Delete a product
- POST /api/execute-query - Execute custom SQL query