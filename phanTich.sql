create database phanTich;
use phanTich;
create table pharmacy_inventory (
	inventory_id int primary key auto_increment,
	drug_name varchar(255),
	batch_number varchar(50),
	expiry_date date,
	quantity int
);
insert into pharmacy_inventory (drug_name, batch_number, expiry_date, quantity) values
('Paracetamol 500mg', 'B001', '2027-01-15', 150),
('Amoxicillin 250mg', 'B002', '2026-12-01', 200),
('Vitamin C', 'B003', '2026-10-20', 300),
('Ibuprofen 400mg', 'B004', '2027-03-10', 180),
('Aspirin', 'B005', '2026-08-05', 120);
create index idx_drug_name on pharmacy_inventory (drug_name);
create index idx_expiry_date on pharmacy_inventory (expiry_date);
-- index riêng: ~0.0289
create index idx_both on pharmacy_inventory (drug_name, expiry_date);
-- index chung: ~0.0216
explain analyze select inventory_id, drug_name, batch_number, expiry_date, quantity
from pharmacy_inventory
where drug_name = 'Vitamin C' and expiry_date = '2026-10-20';
-- index sắp xếp từ A-Z / từ bé đến lớn trong khi like = '%keyword%' có % ở đầu nên index không biết tìm kiếm từ đâu => index bị vô hiệu
-- Khắc phục: bỏ % ở đầu => 'keyword%'