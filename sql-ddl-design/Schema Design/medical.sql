--Schema Design Explained
-- The medical center employs many doctors. Doctors and patients have a many-to-many relationship, which is handled using a join table. Each visit belongs to one doctor and one patient, and diagnoses are associated with visits to allow multiple diagnoses per visit.

CREATE TABLE medical_centers (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL
);

CREATE TABLE doctors (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    specialty TEXT,
    medical_center_id INTEGER REFERENCES medical_centers(id)
);

CREATE TABLE patients (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    date_of_birth DATE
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

CREATE TABLE visit_diagnoses (
    visit_id INTEGER REFERENCES visits(id),
    disease_id INTEGER REFERENCES diseases(id),
    PRIMARY KEY (visit_id, disease_id)
);
