CREATE TABLE category (
  id SERIAL PRIMARY KEY,
  name VARCHAR(80) NOT NULL,
  ancestor INTEGER REFERENCES category
);

CREATE TABLE products (
  id INTEGER PRIMARY KEY,
  name VARCHAR(100),
  description TEXT,
  amount INTEGER NOT NULL,
  category INTEGER REFERENCES category
);

CREATE FUNCTION category_list (named_as VARCHAR(80)) RETURNS TABLE(id INTEGER, name VARCHAR(80), ancestor INTEGER) as $$
WITH RECURSIVE recursive_category AS (
  SELECT * FROM category WHERE name ILIKE $1
  UNION
  SELECT cat.* FROM category cat
  JOIN recursive_category recat
  ON recat.id = cat.ancestor
) SELECT * FROM recursive_category;
$$ LANGUAGE SQL;

CREATE TABLE client (
  id SERIAL PRIMARY KEY,
  name VARCHAR(80) NOT NULL
);

CREATE TABLE the_order (
  id INTEGER PRIMARY KEY,
  client INTEGER NOT NULL REFERENCES client
);

CREATE TABLE product (
  id SERIAL PRIMARY KEY,
  name VARCHAR(80) NOT NULL,
  amount INTEGER NOT NULL,
  price INTEGER NOT NULL,
  category INTEGER REFERENCES category
);

CREATE TABLE m2m_resolver_order_product (
  the_order INTEGER NOT NULL REFERENCES the_order,
  product INTEGER NOT NULL REFERENCES category,
  amount INTEGER NOT NULL,
  PRIMARY KEY (the_order, product)
);
