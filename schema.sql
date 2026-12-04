  CREATE TABLE IF NOT EXISTS menu_items (
      id SERIAL PRIMARY KEY,
      name VARCHAR(120) NOT NULL,
      description TEXT NOT NULL DEFAULT '',
      price NUMERIC(10, 2) NOT NULL CHECK (price >= 0)
  );

  INSERT INTO menu_items (name, description, price) VALUES
      ('Chocolate Chip Cookies', 'Butter, brown sugar, flour, and dark chocolate', 12.00),
      ('Chewy Oatmeal Raisin', 'Rolled oats, cinnamon, and plump raisins', 11.00);
      