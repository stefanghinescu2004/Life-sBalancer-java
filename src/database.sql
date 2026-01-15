USE lifesbalancer_db;

CREATE TABLE IF NOT EXISTS cos_cumparaturi (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nume_plan VARCHAR(50),
    pret DECIMAL(10, 2),
    perioada VARCHAR(50),
    data_adaugarii TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    );