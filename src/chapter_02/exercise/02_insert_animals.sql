/*
	2. Now create INSERT statements to load sample data into the tables,
	Create an additional INSERT statement for one of you tables. Purposely
	omit one of the required commas separating the entries in the VALUE
	clause of the quiery. What is the error message? Would it help you find 
	the error in the code. 
*/

INSERT INTO species (name, scientific_name)
VALUES
('Dog', 'Canis lupus familiaris'),
('Cat', 'Felis catus');

INSERT INTO animal (name, age, species_id)
VALUES
('Rocky', 4, (SELECT id FROM species WHERE name = 'Dog')),
('Tom', 2, (SELECT id FROM species WHERE name = 'Cat'));
