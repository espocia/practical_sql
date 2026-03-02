/*
Here are two exercise top help you explore concepts related to databases, tables,
and data relantionship
*/

/*
1. Imagine you're building a database to catalog all the animal at your local zoo.
You want one table to track the kinds of animal in the collection and other another
table to track the species on each animal. Write CREATE TABLE statements
for each table that include some of the columns you need. Why did you include
the columns you chose ?
*/

CREATE TABLE species(
	id BIGSERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL UNIQUE,
	scientific_name VARCHAR(150),
	created_at TIMESTAMP DEFAULT NOW()
)

CREATE TABLE animal(
	id BIGSERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	age INT,
	species_id INT NOT NULL,
	created_at TIMESTAMP DEFAULT NOW(),

	CONSTRAINT fk_species
		FOREIGN KEY (species_id)
		REFERENCES species (id)
		ON DELETE CASCADE
)

