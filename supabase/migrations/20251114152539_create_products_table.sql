/*
  # Create Products Table for T-Shirts

  1. New Tables
    - `products`
      - `id` (uuid, primary key) - Unique identifier for each product
      - `name` (text) - Name of the t-shirt
      - `description` (text) - Description of the t-shirt
      - `price` (numeric) - Price of the t-shirt
      - `image_url` (text) - URL to the product image
      - `size` (text) - Available sizes (S, M, L, XL, etc.)
      - `color` (text) - Color of the t-shirt
      - `stock` (integer) - Number of items in stock
      - `created_at` (timestamp) - When the product was added
      
  2. Security
    - Enable RLS on `products` table
    - Add policy for public read access (anyone can view products)
    
  3. Sample Data
    - Insert a few sample t-shirt products for demonstration
*/

CREATE TABLE IF NOT EXISTS products (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  description text NOT NULL DEFAULT '',
  price numeric(10, 2) NOT NULL,
  image_url text NOT NULL DEFAULT '',
  size text NOT NULL DEFAULT 'M',
  color text NOT NULL DEFAULT 'White',
  stock integer NOT NULL DEFAULT 0,
  created_at timestamptz DEFAULT now()
);

ALTER TABLE products ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can view products"
  ON products
  FOR SELECT
  TO anon, authenticated
  USING (true);

INSERT INTO products (name, description, price, image_url, size, color, stock) VALUES
  ('Classic Cotton Tee', 'Comfortable everyday cotton t-shirt', 24.99, 'https://images.pexels.com/photos/8532616/pexels-photo-8532616.jpeg?auto=compress&cs=tinysrgb&w=800', 'M', 'White', 50),
  ('Vintage Graphic Tee', 'Retro style graphic print t-shirt', 29.99, 'https://images.pexels.com/photos/8532547/pexels-photo-8532547.jpeg?auto=compress&cs=tinysrgb&w=800', 'L', 'Black', 35),
  ('Premium V-Neck', 'Soft premium cotton v-neck t-shirt', 34.99, 'https://images.pexels.com/photos/8532616/pexels-photo-8532616.jpeg?auto=compress&cs=tinysrgb&w=800', 'M', 'Navy', 40),
  ('Organic Cotton Tee', 'Eco-friendly organic cotton t-shirt', 39.99, 'https://images.pexels.com/photos/8532547/pexels-photo-8532547.jpeg?auto=compress&cs=tinysrgb&w=800', 'S', 'Gray', 25);
