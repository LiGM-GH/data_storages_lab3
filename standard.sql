CREATE TABLE category (
  id SERIAL PRIMARY KEY,
  name VARCHAR(80) NOT NULL,
  ancestor INTEGER REFERENCES category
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

CREATE TABLE employee (
  id SERIAL PRIMARY KEY,
  name VARCHAR(80) NOT NULL,
  email VARCHAR(100) NOT NULL
);

CREATE TABLE bucket (
  id INTEGER PRIMARY KEY,
  employee INTEGER NOT NULL REFERENCES employee,
  client INTEGER NOT NULL REFERENCES client
);

CREATE TABLE product (
  id SERIAL PRIMARY KEY,
  name VARCHAR(80) NOT NULL,
  description TEXT,
  amount INTEGER NOT NULL,
  price INTEGER NOT NULL,
  category INTEGER REFERENCES category
);

CREATE TABLE ordered_product (
  bucket INTEGER NOT NULL REFERENCES bucket,
  product INTEGER NOT NULL REFERENCES product,
  amount INTEGER NOT NULL,
  PRIMARY KEY (bucket, product)
);
