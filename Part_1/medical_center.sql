CREATE TABLE doctors (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL
);

CREATE TABLE patients (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL
);

CREATE TABLE visits (
  id SERIAL PRIMARY KEY,
  doctor_id INTEGER REFERENCES doctors(id),
  patient_id INTEGER REFERENCES patients(id),
  visit_date DATE NOT NULL
);

CREATE TABLE diseases (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL
);

CREATE TABLE visit_diseases (
  visit_id INTEGER REFERENCES visits(id),
  disease_id INTEGER REFERENCES diseases(id),
  PRIMARY KEY (visit_id, disease_id)
);