
CREATE DATABASE IF NOT EXISTS zhamstore;
USE zhamstore;

CREATE TABLE kategori (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(100),
    alias VARCHAR(3)
);

CREATE TABLE kasir (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100),
    email VARCHAR(100),
    password VARCHAR(255)
);

CREATE TABLE produk (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    sku VARCHAR(150),
    discount INT DEFAULT 0,
    kategori INT,
    berat INT,
    price INT,
    stock INT,
    sold INT DEFAULT 0,
    FOREIGN KEY (kategori) REFERENCES kategori(id)
);

CREATE TABLE transaksi (
    id INT AUTO_INCREMENT PRIMARY KEY,
    products TEXT,
    grand_total INT,
    cashier INT,
    kode VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (cashier) REFERENCES kasir(id)
);
