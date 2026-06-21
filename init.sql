CREATE TABLE IF NOT EXISTS products (
                                        id SERIAL PRIMARY KEY,
                                        name VARCHAR(255) NOT NULL,
    price DECIMAL(10, 2) NOT NULL
    );
INSERT INTO products (name, price) VALUES ('Laptop', 4500.00), ('Myszka', 150.00), ('Klawiatura', 300.00);