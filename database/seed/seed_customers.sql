-- BankMind AI: Customer Seed Data
-- Generated using Python Faker
-- Total synthetic customers: 100

USE bankmind_ai;

START TRANSACTION;

INSERT INTO customers (
    branch_id,
    customer_number,
    first_name,
    last_name,
    date_of_birth,
    email,
    phone,
    address,
    city,
    state,
    postal_code,
    country,
    kyc_status,
    customer_status
)
VALUES
    (4, 'CUST2026000001', 'Harita', 'Raval', '1956-06-18', 'fiyazkaur@example.org', '9547105270', '010, Thaker', 'Jaunpur', 'West Bengal', '917224', 'India', 'VERIFIED', 'ACTIVE'),
    (5, 'CUST2026000002', 'Amara', 'Batta', '1962-12-25', 'waidabarman@example.com', '7439894896', 'H.No. 83
Hans Zila', 'Bhopal', 'Punjab', '870733', 'India', 'REJECTED', 'ACTIVE'),
    (4, 'CUST2026000003', 'Vamakshi', 'Chatterjee', '1960-02-27', 'luthraaarnav@example.org', '8767661260', '67/991, Khare Street', 'Hyderabad', 'Sikkim', '838147', 'India', 'VERIFIED', 'ACTIVE'),
    (4, 'CUST2026000004', 'Amruta', 'Kibe', '2003-03-10', 'bansalayush@example.org', '7944476995', 'H.No. 90, Palla Street', 'Burhanpur', 'Meghalaya', '718906', 'India', 'VERIFIED', 'ACTIVE'),
    (3, 'CUST2026000005', 'Sudiksha', 'Chakrabarti', '1968-07-01', 'ddyal@example.com', '7742259617', '79/80
Anne Path', 'Tadipatri', 'Manipur', '454978', 'India', 'PENDING', 'ACTIVE'),
    (4, 'CUST2026000006', 'Ekalinga', 'Solanki', '1982-05-12', 'azaan25@example.com', '7088125481', '99/028, Chauhan Chowk', 'Muzaffarpur', 'Nagaland', '466966', 'India', 'VERIFIED', 'ACTIVE'),
    (2, 'CUST2026000007', 'Patrick', 'Bose', '1967-09-16', 'orajan@example.net', '6814179337', '43/010
Dhar Chowk', 'Anand', 'Telangana', '959993', 'India', 'PENDING', 'ACTIVE'),
    (5, 'CUST2026000008', 'Aditya', 'Chaudhuri', '1980-07-06', 'ysalvi@example.net', '6968433545', '67/43
Sachdeva Street', 'Meerut', 'Meghalaya', '995812', 'India', 'VERIFIED', 'ACTIVE'),
    (1, 'CUST2026000009', 'Ekani', 'Wason', '2004-05-23', 'skhanna@example.org', '8584745005', '459, Singh Street', 'Saharsa', 'Madhya Pradesh', '168423', 'India', 'VERIFIED', 'ACTIVE'),
    (2, 'CUST2026000010', 'Anita', 'Chatterjee', '1954-06-16', 'sehgallaksh@example.org', '8200971580', 'H.No. 70, Kale Nagar', 'Bareilly', 'Uttarakhand', '357009', 'India', 'VERIFIED', 'ACTIVE'),
    (2, 'CUST2026000011', 'Manthan', 'Chadha', '1963-06-12', 'avnichatterjee@example.net', '8689454480', 'H.No. 698, Narayan Marg', 'Pune', 'Nagaland', '981329', 'India', 'PENDING', 'ACTIVE'),
    (4, 'CUST2026000012', 'Nisha', 'Palla', '1943-10-06', 'parthchhabra@example.com', '8688156915', 'H.No. 879
Dora', 'Patna', 'Tripura', '186446', 'India', 'VERIFIED', 'ACTIVE'),
    (1, 'CUST2026000013', 'Bhavna', 'Shan', '1986-02-15', 'omajaamble@example.org', '8612889119', '35/38, Acharya Ganj', 'Kochi', 'Maharashtra', '855328', 'India', 'VERIFIED', 'BLOCKED'),
    (1, 'CUST2026000014', 'Manbir', 'Chauhan', '1999-04-27', 'jkata@example.org', '6883112517', '22/680, Sura', 'Jaipur', 'Punjab', '596226', 'India', 'VERIFIED', 'ACTIVE'),
    (4, 'CUST2026000015', 'Dalaja', 'Setty', '1976-04-30', 'vasanaparikh@example.org', '8317415402', '68/33, Badami Circle', 'Siwan', 'Odisha', '146366', 'India', 'VERIFIED', 'INACTIVE'),
    (5, 'CUST2026000016', 'Nilima', 'Datta', '1956-01-08', 'xnori@example.org', '8472708939', '67/79
Srinivas Street', 'Sagar', 'Chhattisgarh', '480655', 'India', 'VERIFIED', 'ACTIVE'),
    (2, 'CUST2026000017', 'Yahvi', 'Palan', '1942-01-03', 'chakrabortychanchal@example.org', '7347787937', 'H.No. 058
Oza Path', 'Ulhasnagar', 'Andhra Pradesh', '680958', 'India', 'PENDING', 'INACTIVE'),
    (5, 'CUST2026000018', 'Omisha', 'Natarajan', '1988-12-13', 'zmistry@example.net', '6099738108', '82/282
Pall Marg', 'Bongaigaon', 'Punjab', '024740', 'India', 'VERIFIED', 'INACTIVE'),
    (4, 'CUST2026000019', 'Darsh', 'Kunda', '1980-02-28', 'vanya44@example.com', '6692536906', 'H.No. 589
Bandi Ganj', 'Siliguri', 'Telangana', '444807', 'India', 'VERIFIED', 'ACTIVE'),
    (1, 'CUST2026000020', 'Ubika', 'Gera', '1984-01-24', 'sabharwalpavani@example.com', '6923437741', '976
Kuruvilla', 'Ahmedabad', 'Manipur', '805826', 'India', 'VERIFIED', 'INACTIVE'),
    (5, 'CUST2026000021', 'Praneel', 'Jayaraman', '1963-11-23', 'zlata@example.org', '8344909085', 'H.No. 780, Gera Path', 'Davanagere', 'Arunachal Pradesh', '241755', 'India', 'PENDING', 'ACTIVE'),
    (5, 'CUST2026000022', 'Ojas', 'Kota', '2005-06-20', 'chameli42@example.org', '8896082877', 'H.No. 92, Narain Zila', 'Bhopal', 'Manipur', '097666', 'India', 'REJECTED', 'ACTIVE'),
    (1, 'CUST2026000023', 'Chatura', 'Bali', '1956-10-09', 'sampathmohammed@example.org', '9917433866', '62
Pillay Zila', 'Bulandshahr', 'Odisha', '002767', 'India', 'VERIFIED', 'ACTIVE'),
    (3, 'CUST2026000024', 'Girik', 'Taneja', '1971-10-12', 'nigamranbir@example.org', '6510088784', 'H.No. 058, Kothari Street', 'North Dumdum', 'Tamil Nadu', '147632', 'India', 'REJECTED', 'ACTIVE'),
    (3, 'CUST2026000025', 'Ekansh', 'Kumer', '1975-08-30', 'mitalfiyaz@example.org', '9499522783', '99, Krishna Ganj', 'Bathinda', 'Telangana', '638186', 'India', 'VERIFIED', 'ACTIVE'),
    (5, 'CUST2026000026', 'Alexander', 'Sarraf', '2001-04-21', 'bhattojas@example.com', '7361742106', '12/609, Bava Street', 'Muzaffarnagar', 'Nagaland', '763149', 'India', 'VERIFIED', 'ACTIVE'),
    (3, 'CUST2026000027', 'Ishita', 'Shah', '1992-01-25', 'uapte@example.net', '9694902488', 'H.No. 10, Kuruvilla Ganj', 'Miryalaguda', 'Arunachal Pradesh', '863138', 'India', 'VERIFIED', 'INACTIVE'),
    (4, 'CUST2026000028', 'Bhanumati', 'Biswas', '2003-12-28', 'saxenalopa@example.com', '9492309959', 'H.No. 718
Devan', 'Erode', 'Uttar Pradesh', '945677', 'India', 'VERIFIED', 'ACTIVE'),
    (1, 'CUST2026000029', 'Dalbir', 'Prabhakar', '1998-08-05', 'gauri71@example.org', '9238259623', 'H.No. 413, Balay Road', 'Alwar', 'Andhra Pradesh', '920255', 'India', 'VERIFIED', 'ACTIVE'),
    (5, 'CUST2026000030', 'Pallavi', 'Gandhi', '1987-04-06', 'hritiksarna@example.org', '6176889726', '64, Chandran Road', 'Dharmavaram', 'Arunachal Pradesh', '258402', 'India', 'VERIFIED', 'ACTIVE'),
    (1, 'CUST2026000031', 'Banjeet', 'Bala', '1991-08-21', 'mkunda@example.net', '7069934265', '86
Baria Zila', 'Gangtok', 'Uttar Pradesh', '185688', 'India', 'VERIFIED', 'ACTIVE'),
    (1, 'CUST2026000032', 'Robert', 'Sankaran', '1991-11-09', 'echaudhry@example.com', '7655285809', '21/825, Varkey Circle', 'Lucknow', 'Bihar', '898543', 'India', 'VERIFIED', 'ACTIVE'),
    (2, 'CUST2026000033', 'Yahvi', 'Tailor', '1983-01-21', 'gunbir44@example.net', '9387059850', 'H.No. 24
Nagarajan Chowk', 'Chinsurah', 'Uttar Pradesh', '051100', 'India', 'VERIFIED', 'ACTIVE'),
    (3, 'CUST2026000034', 'Ekansh', 'Rege', '1948-02-14', 'cheemabimala@example.com', '6425380208', 'H.No. 63, Sengupta', 'Bhavnagar', 'Tripura', '128957', 'India', 'VERIFIED', 'ACTIVE'),
    (2, 'CUST2026000035', 'Jeet', 'Garde', '1965-07-17', 'anamikabanerjee@example.org', '8054822085', '74/24
Bajwa', 'Nagaon', 'Chhattisgarh', '505073', 'India', 'VERIFIED', 'ACTIVE'),
    (4, 'CUST2026000036', 'Tristan', 'Sabharwal', '1983-10-25', 'lilazachariah@example.com', '6399893082', 'H.No. 777, Dhawan Chowk', 'Nizamabad', 'Arunachal Pradesh', '186322', 'India', 'VERIFIED', 'ACTIVE'),
    (1, 'CUST2026000037', 'Manan', 'Kale', '1982-09-08', 'sarkarvedhika@example.net', '9403444967', '782
Dhar Street', 'Madanapalle', 'Rajasthan', '098093', 'India', 'VERIFIED', 'BLOCKED'),
    (1, 'CUST2026000038', 'Charan', 'Yadav', '1954-09-29', 'chatura16@example.net', '9241211984', '272
Halder Chowk', 'Durg', 'Nagaland', '959367', 'India', 'PENDING', 'ACTIVE'),
    (1, 'CUST2026000039', 'Amruta', 'Varma', '1993-03-03', 'bbala@example.com', '9001257825', '58
Chana Street', 'Kakinada', 'Gujarat', '893717', 'India', 'PENDING', 'ACTIVE'),
    (4, 'CUST2026000040', 'Krishna', 'Kibe', '1969-04-22', 'tanmayinatarajan@example.net', '7549960046', '308, Lal Ganj', 'Aurangabad', 'Punjab', '092225', 'India', 'VERIFIED', 'ACTIVE'),
    (2, 'CUST2026000041', 'Jeremiah', 'Keer', '1977-07-04', 'hravi@example.com', '8048094502', '79/755, Iyengar Zila', 'Pali', 'Arunachal Pradesh', '348387', 'India', 'VERIFIED', 'INACTIVE'),
    (4, 'CUST2026000042', 'Netra', 'Minhas', '1990-01-06', 'avimerchant@example.org', '6364980378', '706
Tiwari', 'Sirsa', 'Uttarakhand', '337581', 'India', 'VERIFIED', 'ACTIVE'),
    (1, 'CUST2026000043', 'Arin', 'Patla', '1993-04-13', 'masonsangha@example.net', '8545912089', '526, Sekhon Street', 'Jamalpur', 'Uttarakhand', '650236', 'India', 'VERIFIED', 'ACTIVE'),
    (2, 'CUST2026000044', 'Meghana', 'Dewan', '1995-03-16', 'pateljanya@example.net', '7418868645', '92, Kade Chowk', 'Alappuzha', 'Arunachal Pradesh', '449408', 'India', 'VERIFIED', 'ACTIVE'),
    (3, 'CUST2026000045', 'Pavani', 'Goyal', '1986-01-18', 'echaudhry@example.org', '6327465681', '20/180
Minhas Chowk', 'Dhule', 'Himachal Pradesh', '672589', 'India', 'VERIFIED', 'ACTIVE'),
    (3, 'CUST2026000046', 'Azad', 'Jani', '1970-12-20', 'raghavanvidhi@example.net', '8342987594', '07
Sidhu Road', 'Jalna', 'Nagaland', '853968', 'India', 'VERIFIED', 'ACTIVE'),
    (3, 'CUST2026000047', 'Yauvani', 'Kumer', '1943-07-13', 'xnarula@example.org', '7546487514', '16, Butala Street', 'Bally', 'Himachal Pradesh', '947306', 'India', 'REJECTED', 'ACTIVE'),
    (3, 'CUST2026000048', 'Lopa', 'Sandhu', '1988-04-13', 'lakshmibiswas@example.net', '6135029096', 'H.No. 427
Mangat', 'Guntakal', 'Mizoram', '865213', 'India', 'REJECTED', 'ACTIVE'),
    (3, 'CUST2026000049', 'Harsh', 'Chopra', '1979-11-02', 'shuklafariq@example.net', '8732666138', 'H.No. 15
Sur Marg', 'Gudivada', 'Nagaland', '505982', 'India', 'VERIFIED', 'ACTIVE'),
    (2, 'CUST2026000050', 'Chatresh', 'Kata', '2003-12-07', 'mohini29@example.net', '7172469773', 'H.No. 42
Sarraf Chowk', 'Machilipatnam', 'Odisha', '227513', 'India', 'PENDING', 'ACTIVE'),
    (5, 'CUST2026000051', 'Dev', 'Jain', '1969-12-30', 'sagarbhavani@example.net', '6862708318', '43/37, Chakraborty Nagar', 'New Delhi', 'Goa', '432456', 'India', 'PENDING', 'ACTIVE'),
    (4, 'CUST2026000052', 'Luke', 'Kala', '1962-06-29', 'lajita74@example.com', '6030973209', 'H.No. 54
Khalsa', 'Ujjain', 'Telangana', '219768', 'India', 'VERIFIED', 'ACTIVE'),
    (4, 'CUST2026000053', 'Meghana', 'Ranganathan', '1969-12-22', 'maxbarad@example.org', '6852742544', '47, Jayaraman Road', 'Tenali', 'Punjab', '370968', 'India', 'REJECTED', 'ACTIVE'),
    (2, 'CUST2026000054', 'Caleb', 'Bera', '1963-01-18', 'arjunlalla@example.net', '7858695824', '83/22, Saxena Chowk', 'Vadodara', 'Tamil Nadu', '867303', 'India', 'VERIFIED', 'BLOCKED'),
    (1, 'CUST2026000055', 'Vasatika', 'Dube', '1944-09-28', 'otaneja@example.net', '9245587287', 'H.No. 422
Dutta Chowk', 'Kurnool', 'Telangana', '113078', 'India', 'VERIFIED', 'ACTIVE'),
    (1, 'CUST2026000056', 'Zayyan', 'Parikh', '1991-01-07', 'kavya29@example.net', '7825496338', '16
Bhandari', 'Kanpur', 'Gujarat', '250065', 'India', 'VERIFIED', 'ACTIVE'),
    (2, 'CUST2026000057', 'Alka', 'Sami', '1960-11-29', 'aarinimahal@example.org', '7032612983', '822, Kamdar Street', 'Dhule', 'Meghalaya', '361052', 'India', 'PENDING', 'INACTIVE'),
    (3, 'CUST2026000058', 'Jonathan', 'Kadakia', '1949-10-03', 'rsampath@example.org', '7710214518', 'H.No. 827
Patel Road', 'Gangtok', 'Himachal Pradesh', '326742', 'India', 'VERIFIED', 'INACTIVE'),
    (2, 'CUST2026000059', 'Rachita', 'Sankar', '2007-04-29', 'chatura85@example.com', '6555535098', '23
Prabhu Street', 'Pali', 'Himachal Pradesh', '704301', 'India', 'VERIFIED', 'ACTIVE'),
    (1, 'CUST2026000060', 'Rachita', 'Madan', '1973-03-06', 'girish34@example.com', '9066939515', '06/515
Chand Circle', 'Muzaffarnagar', 'Punjab', '500466', 'India', 'VERIFIED', 'INACTIVE'),
    (2, 'CUST2026000061', 'Michael', 'Srivastava', '1984-11-23', 'rajata52@example.net', '6640217849', '15/942, Kara Nagar', 'Patiala', 'Mizoram', '532617', 'India', 'VERIFIED', 'BLOCKED'),
    (4, 'CUST2026000062', 'Ridhi', 'Dua', '1947-02-10', 'wedwin@example.org', '9907802758', '131, Nori Circle', 'Thiruvananthapuram', 'Karnataka', '303730', 'India', 'VERIFIED', 'ACTIVE'),
    (1, 'CUST2026000063', 'Aadhya', 'Peri', '1951-02-18', 'ganesanjagvi@example.com', '7347113455', '74/426, Char Nagar', 'Dhanbad', 'Maharashtra', '885771', 'India', 'VERIFIED', 'INACTIVE'),
    (1, 'CUST2026000064', 'Onkar', 'Oak', '1982-03-27', 'drajagopalan@example.com', '7925219526', '14/980
Banerjee Zila', 'Maheshtala', 'Manipur', '921020', 'India', 'VERIFIED', 'ACTIVE'),
    (3, 'CUST2026000065', 'Nicholas', 'Thaker', '1941-04-21', 'snazareth@example.org', '9540326229', 'H.No. 419
Chaudhuri', 'Chapra', 'Jharkhand', '359506', 'India', 'VERIFIED', 'ACTIVE'),
    (1, 'CUST2026000066', 'Advik', 'Dugar', '1986-06-01', 'kotatanvi@example.net', '8736327611', '59/999
Bail Ganj', 'Dehradun', 'Mizoram', '058042', 'India', 'PENDING', 'ACTIVE'),
    (1, 'CUST2026000067', 'Ekaraj', 'Sastry', '1977-01-13', 'rayronith@example.com', '6598112702', '701
Gopal Street', 'Amaravati', 'Maharashtra', '787050', 'India', 'PENDING', 'INACTIVE'),
    (4, 'CUST2026000068', 'Nicholas', 'Mahal', '1990-10-25', 'turvi39@example.com', '7558983983', '73/86
Mallick Path', 'Bhopal', 'Manipur', '089368', 'India', 'REJECTED', 'INACTIVE'),
    (2, 'CUST2026000069', 'Aradhana', 'Rout', '1949-11-25', 'charitapurohit@example.net', '7228870851', '95/52, Sami Street', 'Kirari Suleman Nagar', 'Uttarakhand', '987627', 'India', 'VERIFIED', 'ACTIVE'),
    (3, 'CUST2026000070', 'Indrajit', 'Nayar', '1996-04-10', 'hemaarya@example.org', '7251804281', '33/079
Natarajan Street', 'Mehsana', 'Odisha', '721495', 'India', 'VERIFIED', 'ACTIVE'),
    (4, 'CUST2026000071', 'Nitara', 'Ramachandran', '2006-12-03', 'ramaswamyaahana@example.com', '7595836033', '06/80, Dasgupta Ganj', 'Kottayam', 'Telangana', '896933', 'India', 'VERIFIED', 'INACTIVE'),
    (2, 'CUST2026000072', 'Rayaan', 'Shetty', '2007-02-08', 'hrai@example.org', '8577134629', '77/035, Agate Path', 'Burhanpur', 'Jharkhand', '506873', 'India', 'VERIFIED', 'ACTIVE'),
    (1, 'CUST2026000073', 'Tristan', 'Dash', '1987-05-05', 'rhayre@example.net', '7785284621', '10/265
Hayer Circle', 'Bongaigaon', 'Sikkim', '267866', 'India', 'VERIFIED', 'INACTIVE'),
    (2, 'CUST2026000074', 'Urmi', 'Sarin', '1944-07-05', 'fdalia@example.com', '9377259072', '53
Borde Path', 'Surat', 'Bihar', '169347', 'India', 'VERIFIED', 'ACTIVE'),
    (1, 'CUST2026000075', 'Girindra', 'Deol', '1986-11-12', 'vasanamand@example.com', '7994444919', 'H.No. 050
Pillai Path', 'Bardhaman', 'Meghalaya', '421344', 'India', 'VERIFIED', 'ACTIVE'),
    (1, 'CUST2026000076', 'Gagan', 'Gokhale', '1942-11-29', 'chandran19@example.com', '9832817011', '318
Rege Zila', 'Kozhikode', 'Uttar Pradesh', '312527', 'India', 'VERIFIED', 'ACTIVE'),
    (3, 'CUST2026000077', 'Vrinda', 'Kaul', '1991-04-01', 'kadakiaharshil@example.com', '8786886438', '84/944
Sen Road', 'Bhavnagar', 'Maharashtra', '920285', 'India', 'VERIFIED', 'ACTIVE'),
    (1, 'CUST2026000078', 'Hema', 'Kala', '1993-11-27', 'widisha30@example.org', '8892030929', '63/811
Patla', 'Avadi', 'Uttarakhand', '410296', 'India', 'REJECTED', 'BLOCKED'),
    (2, 'CUST2026000079', 'Harsh', 'Kara', '1973-03-28', 'ishwar26@example.net', '6471593257', '21/17, Kade Zila', 'Loni', 'Arunachal Pradesh', '960301', 'India', 'VERIFIED', 'ACTIVE'),
    (5, 'CUST2026000080', 'Karan', 'Pau', '1947-01-04', 'divyamandal@example.com', '7128061819', 'H.No. 147
Ghosh Marg', 'Kishanganj', 'Assam', '801323', 'India', 'VERIFIED', 'ACTIVE'),
    (2, 'CUST2026000081', 'Ekalinga', 'Nanda', '1953-10-24', 'dubereyansh@example.org', '6257448508', 'H.No. 18
Tripathi Ganj', 'Bijapur', 'Sikkim', '534088', 'India', 'REJECTED', 'ACTIVE'),
    (5, 'CUST2026000082', 'Ekiya', 'Jhaveri', '1977-09-15', 'kaiwalla@example.org', '6861509535', '34/770
Raju Circle', 'Barasat', 'Jharkhand', '423086', 'India', 'VERIFIED', 'ACTIVE'),
    (2, 'CUST2026000083', 'Mason', 'More', '1995-01-31', 'naksh92@example.com', '6724235803', 'H.No. 326, Chaudhry', 'Nangloi Jat', 'Goa', '011117', 'India', 'VERIFIED', 'INACTIVE'),
    (2, 'CUST2026000084', 'Bhanumati', 'Bhardwaj', '1973-07-29', 'mohammeddara@example.org', '9373677013', '86, Hayre Zila', 'Purnia', 'Gujarat', '361732', 'India', 'VERIFIED', 'INACTIVE'),
    (4, 'CUST2026000085', 'Indrajit', 'Kaur', '1955-10-28', 'divandamini@example.com', '7290812392', '497, Patel Chowk', 'Bikaner', 'Mizoram', '501891', 'India', 'VERIFIED', 'INACTIVE'),
    (4, 'CUST2026000086', 'Ekani', 'Karpe', '1993-04-22', 'dayalyochana@example.net', '6845259092', '71/607
Dubey', 'Anantapuram', 'Punjab', '358853', 'India', 'VERIFIED', 'ACTIVE'),
    (2, 'CUST2026000087', 'Chatura', 'Verma', '1982-06-26', 'tdivan@example.net', '8810932671', '875, Bajaj Chowk', 'Asansol', 'Odisha', '669997', 'India', 'VERIFIED', 'ACTIVE'),
    (1, 'CUST2026000088', 'Wridesh', 'Keer', '1954-12-16', 'emitter@example.org', '8425627834', 'H.No. 765, Nagy Chowk', 'Madanapalle', 'Gujarat', '330250', 'India', 'VERIFIED', 'INACTIVE'),
    (1, 'CUST2026000089', 'Tripti', 'Sawhney', '1986-01-05', 'kaipingle@example.net', '9024850989', '89/76
Samra Nagar', 'Unnao', 'Sikkim', '350739', 'India', 'VERIFIED', 'ACTIVE'),
    (4, 'CUST2026000090', 'Fitan', 'Dube', '1992-01-27', 'wloke@example.org', '6903171286', 'H.No. 664
Shukla Circle', 'Rewa', 'Rajasthan', '067461', 'India', 'PENDING', 'ACTIVE'),
    (5, 'CUST2026000091', 'Damini', 'Mahajan', '2001-04-14', 'haritasingh@example.com', '7769624452', '01/801, Parekh Street', 'Dhanbad', 'Andhra Pradesh', '729893', 'India', 'VERIFIED', 'ACTIVE'),
    (4, 'CUST2026000092', 'Dipta', 'Chauhan', '1964-11-29', 'rravel@example.com', '9648047205', 'H.No. 730, Kota Ganj', 'Parbhani', 'Odisha', '378954', 'India', 'VERIFIED', 'ACTIVE'),
    (5, 'CUST2026000093', 'Rachana', 'Brahmbhatt', '1958-12-17', 'bimaladeo@example.org', '9261388227', 'H.No. 88
Setty Road', 'New Delhi', 'Punjab', '039896', 'India', 'VERIFIED', 'ACTIVE'),
    (4, 'CUST2026000094', 'Vasana', 'Doctor', '1988-08-04', 'mchoudhry@example.net', '9990236940', 'H.No. 254
Venkatesh Street', 'Bijapur', 'Telangana', '795008', 'India', 'PENDING', 'ACTIVE'),
    (1, 'CUST2026000095', 'Victor', 'Pillai', '1945-01-26', 'bramakrishnan@example.org', '7581077106', '73/373
Randhawa Road', 'Tiruchirappalli', 'Punjab', '382858', 'India', 'VERIFIED', 'ACTIVE'),
    (5, 'CUST2026000096', 'Ekta', 'Rajagopal', '2004-10-27', 'wyatt44@example.org', '9642848779', 'H.No. 061, Nori Road', 'Ambala', 'Madhya Pradesh', '977038', 'India', 'VERIFIED', 'ACTIVE'),
    (3, 'CUST2026000097', 'Pratyush', 'Buch', '1988-05-29', 'kapoorgaurangi@example.org', '6850500749', '34
Hegde Zila', 'Varanasi', 'Punjab', '699344', 'India', 'PENDING', 'ACTIVE'),
    (3, 'CUST2026000098', 'Yagnesh', 'Sha', '2000-02-01', 'agrawalfalan@example.org', '8974395947', '78, Soman Street', 'Gurgaon', 'Andhra Pradesh', '770083', 'India', 'VERIFIED', 'ACTIVE'),
    (3, 'CUST2026000099', 'Varenya', 'Tailor', '1987-08-02', 'isandal@example.com', '6341702530', '30/453
Anne Zila', 'Thanjavur', 'Uttarakhand', '657591', 'India', 'VERIFIED', 'ACTIVE'),
    (2, 'CUST2026000100', 'Pushti', 'Chaudhry', '1987-10-25', 'mandcharvi@example.org', '8963434425', 'H.No. 11, Lata', 'Nizamabad', 'Arunachal Pradesh', '119702', 'India', 'VERIFIED', 'ACTIVE');

COMMIT;