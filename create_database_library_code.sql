DROP DATABASE IF EXISTS `sql_library`;
CREATE DATABASE `sql_library`; 
USE `sql_library`;

SET NAMES utf8 ;
SET character_set_client = utf8mb4 ;

CREATE TABLE Branch
(
Branch_no VARCHAR(10),
Manager_id VARCHAR(10),
Branch_address VARCHAR(30),
Contact_no VARCHAR(10),
CHECK (Contact_no REGEXP '^07'),
PRIMARY KEY (Branch_no)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
DESC Branch;

CREATE TABLE Employee
(
Emp_id VARCHAR(10),
Emp_name VARCHAR(30),
Position VARCHAR(30),
Salary DECIMAL(10,2),
CHECK (Emp_id REGEXP'^M|E'),
PRIMARY KEY (Emp_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
DESC Employee;

CREATE TABLE Customer
(
Customer_Id VARCHAR(10),
Customer_name VARCHAR(30),
Customer_address VARCHAR(30),
Reg_date DATE,
CHECK(Customer_Id REGEXP '^C'),
PRIMARY KEY(Customer_Id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
DESC Customer;

CREATE TABLE Books
(
ISBN VARCHAR(25) PRIMARY KEY,
Book_title VARCHAR(80),
Category VARCHAR(30),
Rental_Price DECIMAL(10,2),
Status ENUM('Yes','No'),
Author VARCHAR(30),
Publisher VARCHAR(30)
)ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
DESC Books;

CREATE TABLE IssueStatus
(
Issue_Id VARCHAR(10),
Issued_cust VARCHAR(30),
Issued_book_name VARCHAR(80),
Issue_date DATE,
Isbn_book VARCHAR(25),
PRIMARY KEY(Issue_Id),
CONSTRAINT fk_customers FOREIGN KEY (Issued_cust) REFERENCES Customer(Customer_id) on DELETE CASCADE,
CONSTRAINT fk_books FOREIGN KEY (Isbn_book) REFERENCES Books(ISBN) on DELETE CASCADE
)ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
DESC IssueStatus;

CREATE TABLE ReturnStatus
(
Return_Id VARCHAR(10),
Return_cust VARCHAR(30),
Return_book_name VARCHAR(80),
Return_date DATE,
isbn_book2 VARCHAR(25),
PRIMARY KEY(Return_Id),
CONSTRAINT fk_isbnr_book2 FOREIGN KEY (isbn_book2) REFERENCES books(ISBN) on DELETE CASCADE
)ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
DESC returnstatus;



INSERT INTO Branch VALUES 
('B001', 'M001', 'Str. Panduri 7', '0785140279'),
('B002', 'M002', 'Str. Iuliu-Maniu 35', '0755437827'),
('B003', 'M003', 'Str. 1 Decembrie 1918', '0765782563');

INSERT INTO Employee VALUES
('M001', 'Marius Stefanescu', 'Manager', 60000.00),
('E101', 'George Avramescu', 'Asistent', 45000.00),
('E401', 'Ioan Florescu', 'Asistent', 44000.00),
('E102', 'Alexandru Tatarescu', 'Bibliotecar', 50000.00),
('E103', 'Teodor Pintilescu', 'Bibliotecar', 48000.00),
('E104', 'Andreea Maxim', 'Funcționar', 42000.00),
('E404', 'Irina Stan', 'Funcționar', 42500.00),
('M002', 'Mircea Giurgiuveanu', 'Manager', 62000.00),
('E201', 'Catalin Dobre', 'Asistent', 43000.00),
('E402', 'Marina Popescu', 'Asistent', 43500.00),
('E202', 'Bogdan Negoita', 'Bibliotecar', 51000.00),
('E204', 'Rares Joghiu', 'Bibliotecar', 49000.00),
('E203', 'Anastasia Mara', 'Funcționar', 44000.00),
('E405', 'Lucian Petre', 'Funcționar', 41500.00),
('M003', 'Daria Avram', 'Manager', 64000.00),
('E303', 'Stefan Sirbu', 'Asistent', 46000.00),
('E403', 'Paul Rusu', 'Asistent', 44500.00),
('E302', 'Andrei Costandache', 'Bibliotecar', 47000.00),
('E304', 'Catalina Dumitru', 'Bibliotecar', 42000.00),
('E301', 'Denis Marius', 'Funcționar', 43000.00),
('E406', 'Simona Enache', 'Funcționar', 42800.00);

INSERT INTO Customer VALUES
('C001', 'Mircea Banescu', 'Str. Panduri 8', '2024-02-08'),
('C002', 'Miruna Toderica', 'Str. Gugesti 12', '2024-04-12'),
('C003', 'Laurentiu Mitrea', 'Str. Trandafirilor 26', '2023-12-11'),
('C004', 'Darius Dumitriu', 'Str. Diamantelor 8', '2024-12-03'),
('C005', 'Tudor Stalone', 'Str. Jiului 32', '2024-07-26'),
('C006', 'David Mariusescu', 'Str. Crizantemelor 23', '2024-11-22'),
('C007', 'Vlad Burlacu', 'Str. Sasilor 2', '2024-06-10'),
('C008', 'Adrian Popescu', 'Calea Victoriei 45', '2024-03-15'),
('C009', 'Ioana Ionescu', 'Str. Lalelelor 12', '2024-05-22'),
('C010', 'Mihai Georgescu', 'Bdul. Unirii 78', '2024-06-30'),
('C011', 'Elena Dumitrescu', 'Str. Mărășești 34', '2024-07-05'),
('C012', 'Vasile Radu', 'Str. Avram Iancu 56', '2024-08-13'),
('C013', 'Gabriela Stanescu', 'Str. Tineretului 89', '2024-09-20'),
('C014', 'Florin Marinescu', 'Str. Păcii 23', '2024-10-10'),
('C015', 'Anca Popa', 'Str. Moșilor 11', '2024-11-15'),
('C016', 'Dan Iliescu', 'Str. Călărași 90', '2024-12-01'),
('C017', 'Maria Vasilescu', 'Str. Nicolae Iorga 33', '2025-01-10'),
('C018', 'Ion Andrei', 'Str. Bălcescu 44', '2025-02-20'),
('C019', 'Mihail Costache', 'Str. Mihai Eminescu 21', '2025-03-05'),
('C020', 'Diana Tudor', 'Str. Călărași 65', '2025-04-15'),
('C021', 'Radu Petrescu', 'Str. Victoriei 99', '2025-05-25'),
('C022', 'Ioana Gheorghe', 'Str. Păcii 77', '2025-06-10'),
('C023', 'Alexandru Stoica', 'Str. Avram Iancu 12', '2025-07-20'),
('C024', 'Elena Radu', 'Str. Unirii 88', '2025-08-30'),
('C025', 'Mihai Ionescu', 'Str. Tineretului 54', '2025-09-15'),
('C026', 'Gabriela Popescu', 'Str. Lalelelor 19', '2025-10-05'),
('C027', 'Sorin Marinescu', 'Str. Teilor 7', '2024-01-18'),
('C028', 'Oana Mihail', 'Str. Izvoarelor 3', '2024-02-28'),
('C029', 'Cristian Petcu', 'Str. Florilor 16', '2024-03-22'),
('C030', 'Raluca Balan', 'Str. Plopilor 5', '2024-04-09'),
('C031', 'Victor Pavel', 'Str. Salcâmilor 14', '2024-05-03'),
('C032', 'Alina Stoian', 'Str. Pompiliu 27', '2024-05-28'),
('C033', 'Marius Enescu', 'Str. Nicolae Bălcescu 2', '2024-06-17'),
('C034', 'Simona Iancu', 'Str. Zorilor 10', '2024-07-29'),
('C035', 'Bogdan Marinescu', 'Str. Libertății 6', '2024-08-21'),
('C036', 'Larisa Tudor', 'Str. Codrului 4', '2024-09-02'),
('C037', 'Petru Neagu', 'Str. Teilor 33', '2024-09-25'),
('C038', 'Carmen Rădulescu', 'Bd. Carol I 12', '2024-10-14'),
('C039', 'Ovidiu Botez', 'Str. Mărăști 29', '2024-11-07'),
('C040', 'Mihaela Drăghici', 'Str. Eroilor 18', '2024-11-30'),
('C041', 'Paul Marinescu', 'Str. Turnului 21', '2024-12-19'),
('C042', 'Andreea Simă', 'Str. Răsăritului 9', '2025-01-08'),
('C043', 'Robert Luca', 'Str. Arinului 15', '2025-02-02'),
('C044', 'Denisa Oprea', 'Str. Liliacului 40', '2025-02-25'),
('C045', 'Florin Munteanu', 'Str. Mărășești 5', '2025-03-18'),
('C046', 'Eliza Pop', 'Str. Teilor 58', '2025-04-06'),
('C047', 'Sergiu Marin', 'Str. Viilor 11', '2025-04-27'),
('C048', 'Adina Nistor', 'Str. Brașovului 23', '2025-05-16'),
('C049', 'Lucian Preda', 'Str. Ștefan cel Mare 7', '2025-06-04'),
('C050', 'Irina Cosma', 'Str. Plevnei 2', '2025-06-28'),
('C051', 'Victor Costin', 'Str. Câmpului 31', '2025-07-12'),
('C052', 'Bianca Matei', 'Str. Piatra Craiului 19', '2025-08-01'),
('C053', 'Dumitru Ene', 'Str. Gării 8', '2025-08-22'),
('C054', 'Roxana Ilie', 'Str. Tighina 17', '2025-09-09'),
('C055', 'Paulina Voicu', 'Str. Turnului 3', '2025-09-28'),
('C056', 'Gabriel Zamfir', 'Str. Lalelelor 5', '2025-10-20');

INSERT INTO Books VALUES
('978-606-0012345', 'Povestiri din Carpați', 'Fiction', 24.90, 'Yes', 'Ion Creangă', 'Editura Transilvania'),
('978-606-0023456', 'Istoria României pentru tineri', 'History', 39.50, 'Yes', 'Anca Popescu', 'Editura Humanitas'),
('978-973-0011223', 'Ghidul programatorului Python', 'Technology', 59.99, 'Yes', 'Andrei Ionescu', 'OReilly Media'),
('978-973-4455667', 'Secretele marketingului digital', 'Business', 45.00, 'Yes', 'Mihai Georgescu', 'Polirom'),
('978-606-0099887', 'Jocurile regilor', 'Fantasy', 29.90, 'Yes', 'Adrian Matei', 'Nemira'),
('978-606-0077744', 'Manual de algebra liniară', 'Science', 69.90, 'Yes', 'Ioana Tudor', 'Editura Didactica'),
('978-606-0044332', 'Mic dicționar de termeni juridici', 'Reference', 19.50, 'Yes', 'Cătălin Radu', 'Curtea Veche'),
('978-973-1112233', 'Romanele iubirii', 'Romance', 22.00, 'No', 'Elena Marinescu', 'Editura Litera'),
('978-606-0088559', 'Detectivul din cartier', 'Mystery', 27.75, 'Yes', 'Sorina Pavel', 'RAO'),
('978-606-0033221', 'Healthy Living: nutriție practică', 'Health', 34.20, 'Yes', 'Diana Vlăduț', 'Bookzone'),
('978-606-0066778', 'Introducere în filozofie', 'Non-Fiction', 31.00, 'Yes', 'Radu Filip', 'Humanitas'),
('978-973-2223344', 'Enciclopedia copiilor', 'Children', 49.90, 'No', 'Anca Marin', 'Girasol'),
('978-606-0055990', 'Programare C++ avansat', 'Technology', 54.50, 'Yes', 'Marius Popa', 'Editura Tehnică'),
('978-606-0022776', 'Povestiri urbane', 'Fiction', 18.40, 'Yes', 'Vlad Ionescu', 'Editura Trei'),
('978-606-0011999', 'Biografia unui vis', 'Biography', 36.00, 'Yes', 'Oana Rusu', 'Curtea Veche'),
('978-606-0101010', 'Strategii pentru start-up', 'Business', 42.00, 'No', 'George Preda', 'Polirom'),
('978-606-0111213', 'Astronomie pentru amatori', 'Science', 33.30, 'Yes', 'Mihail Enescu', 'Editura Ştiințifică'),
('978-606-0131415', 'Arta conversației', 'Self-Help', 21.99, 'Yes', 'Irina Dumitru', 'Editura Humanitas'),
('978-606-0141617', 'Călătorii în Europa', 'Travel', 28.50, 'Yes', 'Petru Neagu', 'Bookzone'),
('978-606-0151819', 'Poezii alese', 'Poetry', 16.00, 'Yes', 'Maria Voinea', 'Editura Cartea Românească'),
('978-606-0162021', 'Gândirea critică azi', 'Non-Fiction', 29.90, 'Yes', 'Roxana Istrate', 'Editura Rao'),
('978-973-0163032', 'Misterele istoriei românești', 'History', 38.50, 'Yes', 'Vlad Pop', 'Curtea Veche'),
('978-606-0174043', 'Arhitectura modernă', 'Art', 54.00, 'Yes', 'Alina Munteanu', 'Meridiane'),
('978-606-0185054', 'Bazele economiei', 'Business', 46.20, 'Yes', 'Ciprian Florescu', 'Editura Economică'),
('978-973-0196065', 'Povești pentru copii mici', 'Children', 19.80, 'Yes', 'Mihaela Roșu', 'Girasol'),
('978-606-0207076', 'Fotografie digitală', 'Hobby', 33.40, 'Yes', 'Alex Dima', 'Bookzone'),
('978-606-0218087', 'Roman polițist contemporan', 'Mystery', 27.00, 'No', 'Camelia Voinescu', 'Editura Trei'),
('978-606-0229098', 'Gastronomie regională', 'Cooking', 31.50, 'Yes', 'Lucia Marin', 'Polirom'),
('978-973-0230109', 'Programare Java pentru începători', 'Technology', 58.99, 'Yes', 'Ionut Barbu', 'Editura Tehnică'),
('978-606-0241210', 'Curs de limba engleză', 'Education', 24.70, 'Yes', 'Raluca Mănescu', 'Humanitas Edu'),
('978-606-0252321', 'Mituri și legende', 'Fiction', 21.90, 'Yes', 'Sergiu Olaru', 'Nemira'),
('978-973-0263432', 'De la hobby la afacere', 'Business', 44.00, 'No', 'Andreea Bălan', 'Publicații Economice'),
('978-606-0274543', 'Antrenament pentru minte', 'Self-Help', 22.50, 'Yes', 'Daniel Mărculescu', 'Editura Rao'),
('978-606-0285654', 'Civilizații antice', 'History', 39.99, 'Yes', 'Ovidiu Cernat', 'Curtea Veche'),
('978-606-0296765', 'Povești scurte românești', 'Fiction', 18.50, 'Yes', 'Mariana Tudor', 'Cartea Românească'),
('978-973-0307876', 'Sănătatea femeii', 'Health', 35.20, 'Yes', 'Dr. Ana Popa', 'Medical Press'),
('978-606-0318987', 'Design interior practic', 'Home', 28.40, 'No', 'Mirela Ene', 'Editura Simetria'),
('978-606-0329098', 'Călătorii exotice', 'Travel', 37.00, 'Yes', 'Vlad Ciobanu', 'Bookzone'),
('978-973-0330101', 'Eseuri contemporane', 'Non-Fiction', 26.75, 'Yes', 'Cătălina Neagu', 'Humanitas'),
('978-606-0341212', 'Poezii moderne', 'Poetry', 17.60, 'Yes', 'Teodora Sima', 'Editura Paralela 45');

INSERT INTO IssueStatus VALUES
('I001', 'C001', 'Povestiri din Carpați', '2024-02-10', '978-606-0012345'),
('I002', 'C005', 'Istoria României pentru tineri', '2024-04-20', '978-606-0023456'),
('I003', 'C010', 'Ghidul programatorului Python', '2024-07-01', '978-973-0011223'),
('I004', 'C012', 'Secretele marketingului digital', '2024-08-18', '978-973-4455667'),
('I005', 'C007', 'Jocurile regilor', '2024-06-15', '978-606-0099887'),
('I006', 'C015', 'Manual de algebra liniară', '2024-11-20', '978-606-0077744'),
('I007', 'C020', 'Mic dicționar de termeni juridici', '2025-04-02', '978-606-0044332'),
('I008', 'C023', 'Romanele iubirii', '2025-07-21', '978-973-1112233'),
('I009', 'C030', 'Detectivul din cartier', '2024-04-12', '978-606-0088559'),
('I010', 'C033', 'Healthy Living: nutriție practică', '2024-06-20', '978-606-0033221'),
('I011', 'C002', 'Introducere în filozofie', '2024-04-15', '978-606-0066778'),
('I012', 'C028', 'Enciclopedia copiilor', '2024-03-05', '978-973-2223344'),
('I013', 'C006', 'Programare C++ avansat', '2024-11-25', '978-606-0055990'),
('I014', 'C009', 'Povestiri urbane', '2024-05-30', '978-606-0022776'),
('I015', 'C014', 'Biografia unui vis', '2024-10-18', '978-606-0011999'),
('I016', 'C034', 'Strategii pentru start-up', '2024-07-30', '978-606-0101010'),
('I017', 'C041', 'Astronomie pentru amatori', '2024-12-22', '978-606-0111213'),
('I018', 'C044', 'Arta conversației', '2025-02-27', '978-606-0131415'),
('I019', 'C047', 'Călătorii în Europa', '2025-04-28', '978-606-0141617'),
('I020', 'C049', 'Poezii alese', '2025-06-06', '978-606-0151819'),
('I021', 'C052', 'Gândirea critică azi', '2025-08-05', '978-606-0162021'),
('I022', 'C055', 'Misterele istoriei românești', '2025-09-01', '978-973-0163032'),
('I023', 'C019', 'Arhitectura modernă', '2025-03-12', '978-606-0174043'),
('I024', 'C040', 'Bazele economiei', '2024-11-10', '978-606-0185054'),
('I025', 'C036', 'Povești pentru copii mici', '2024-09-05', '978-973-0196065');

INSERT INTO RetrunStatus VALUES 
('R001', 'C001', 'Povestiri din Carpați', '2024-03-01', '978-606-0012345'),
('R002', 'C005', 'Istoria României pentru tineri', '2024-05-01', '978-606-0023456'),
('R003', 'C010', 'Ghidul programatorului Python', '2024-07-20', '978-973-0011223'),
('R004', 'C012', 'Secretele marketingului digital', '2024-09-01', '978-973-4455667'),
('R005', 'C007', 'Jocurile regilor', '2024-07-01', '978-606-0099887'),
('R006', 'C015', 'Manual de algebra liniară', '2024-12-01', '978-606-0077744'),
('R007', 'C023', 'Mic dicționar de termeni juridici', '2025-07-25', '978-606-0044332'),
('R008', 'C030', 'Romanele iubirii', '2024-05-01', '978-973-1112233'),
('R009', 'C033', 'Detectivul din cartier', '2024-06-30', '978-606-0088559'),
('R010', 'C033', 'Healthy Living: nutriție practică', '2024-04-15', '978-606-0033221'),
('R011', 'C002', 'Introducere în filozofie', '2024-05-01', '978-606-0066778'),
('R012', 'C028', 'Enciclopedia copiilor', '2024-03-20', '978-973-2223344');











