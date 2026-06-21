-- =============================================
-- VIDHYA VAHAN - Real LNCT Bhopal Bus Data
-- 30 Routes x 2 Shifts = 60 Buses
-- Shift 1: College at 08:35 | Shift 2: College at 10:10
-- =============================================

-- ========== ADMIN USERS ==========
INSERT INTO admin_users (admin_id, admin_name, password, active) VALUES
('admin', 'Trishul Singh', 'admin123', true),
('mehul', 'Mehul Sahu', 'admin123', true),
('siddhanth', 'Siddhanth Rathore', 'admin123', true);

-- ========== STUDENT USERS ==========
INSERT INTO student_users (scholar_id, student_name, password, active) VALUES
('0827CS211001', 'Aarav Sharma', 'pass123', true),
('0827CS211002', 'Priya Patel', 'pass123', true),
('0827CS211003', 'Rohit Verma', 'pass123', true),
('0827CS211004', 'Ananya Singh', 'pass123', true),
('0827CS211005', 'Vikram Tiwari', 'pass123', true),
('0827EC211001', 'Neha Gupta', 'pass123', true),
('0827EC211002', 'Arjun Rajput', 'pass123', true),
('0827ME211001', 'Shreya Dubey', 'pass123', true),
('0827ME211002', 'Karan Malviya', 'pass123', true),
('0827IT211001', 'Pooja Jain', 'pass123', true);

-- ================================================================
-- SHIFT 1 BUSES (Arrive College 08:35) - Routes 1-30
-- ================================================================

INSERT INTO buses (id, bus_number, bus_name, route_name, driver_name, status, capacity, speed, campus_location) VALUES
(1,  'R01-S1', 'Route 1 (Shift 1)',  'Khanugaon - LNCT College',              'Ramesh Yadav',       'ACTIVE', 52, 35, 'LNCT Main Gate'),
(2,  'R02-S1', 'Route 2 (Shift 1)',  'Danish - LNCT College',                 'Suresh Patel',       'ACTIVE', 48, 30, 'LNCT Main Gate'),
(3,  'R03-S1', 'Route 3 (Shift 1)',  'Baaghsewaniya - LNCT College',          'Dinesh Kumar',       'ACTIVE', 52, 30, 'LNCT Main Gate'),
(4,  'R04-S1', 'Route 4 (Shift 1)',  'Amrai - LNCT College',                  'Manoj Singh',        'ACTIVE', 48, 30, 'LNCT Main Gate'),
(5,  'R05-S1', 'Route 5 (Shift 1)',  'Railway Colony - LNCT College',          'Ajay Thakur',        'ACTIVE', 45, 30, 'LNCT Main Gate'),
(6,  'R06-S1', 'Route 6 (Shift 1)',  'Vidya Sagar College - LNCT College',    'Prakash Verma',      'ACTIVE', 40, 30, 'LNCT Main Gate'),
(7,  'R07-S1', 'Route 7 (Shift 1)',  'Dana Pani - LNCT College',              'Bhupendra Soni',     'ACTIVE', 52, 30, 'LNCT Main Gate'),
(8,  'R08-S1', 'Route 8 (Shift 1)',  'Jyoti Talkies - LNCT College',          'Santosh Ahirwar',    'ACTIVE', 40, 35, 'LNCT Main Gate'),
(9,  'R09-S1', 'Route 9 (Shift 1)',  'Neelbad - LNCT College',                'Vijay Kushwaha',     'ACTIVE', 52, 30, 'LNCT Main Gate'),
(10, 'R10-S1', 'Route 10 (Shift 1)', 'Geetanjali Complex - LNCT College',     'Ravi Chouhan',       'ACTIVE', 48, 30, 'LNCT Main Gate'),
(11, 'R11-S1', 'Route 11 (Shift 1)', 'New Sabji Mandi - LNCT College',        'Deepak Raghuvanshi', 'ACTIVE', 52, 30, 'LNCT Main Gate'),
(12, 'R12-S1', 'Route 12 (Shift 1)', 'DIG - LNCT College',                    'Mukesh Lodhi',       'ACTIVE', 48, 30, 'LNCT Main Gate'),
(13, 'R13-S1', 'Route 13 (Shift 1)', 'Coach Factory - LNCT College',          'Kamal Jatav',        'ACTIVE', 45, 30, 'LNCT Main Gate'),
(14, 'R14-S1', 'Route 14 (Shift 1)', 'Famous Hotel - LNCT College',           'Govind Sharma',      'ACTIVE', 45, 30, 'LNCT Main Gate'),
(15, 'R15-S1', 'Route 15 (Shift 1)', 'Bharat Talkies - LNCT College',         'Narayan Dubey',      'ACTIVE', 48, 30, 'LNCT Main Gate'),
(16, 'R16-S1', 'Route 16 (Shift 1)', 'Bima Hospital - LNCT College',          'Hari Prasad',        'ACTIVE', 40, 35, 'LNCT Main Gate'),
(17, 'R17-S1', 'Route 17 (Shift 1)', 'Piplani - LNCT College',                'Rajendra Pandey',    'ACTIVE', 40, 30, 'LNCT Main Gate'),
(18, 'R18-S1', 'Route 18 (Shift 1)', 'New Minal - LNCT College',              'Umesh Tiwari',       'ACTIVE', 45, 30, 'LNCT Main Gate'),
(19, 'R19-S1', 'Route 19 (Shift 1)', 'Shravankanta - LNCT College',           'Pawan Malviya',      'ACTIVE', 40, 30, 'LNCT Main Gate'),
(20, 'R20-S1', 'Route 20 (Shift 1)', 'Bhartiya Niketan - LNCT College',       'Anil Rajak',         'ACTIVE', 45, 30, 'LNCT Main Gate'),
(21, 'R21-S1', 'Route 21 (Shift 1)', 'Ayodhya Nagar - LNCT College',          'Sanjay Meena',       'ACTIVE', 48, 30, 'LNCT Main Gate'),
(22, 'R22-S1', 'Route 22 (Shift 1)', 'Prakash Nagar - LNCT College',          'Vinod Ahirwar',      'ACTIVE', 40, 30, 'LNCT Main Gate'),
(23, 'R23-S1', 'Route 23 (Shift 1)', 'Ayappa Mandir - LNCT College',          'Balram Yadav',       'ACTIVE', 52, 30, 'LNCT Main Gate'),
(24, 'R24-S1', 'Route 24 (Shift 1)', 'Anand Nagar - LNCT College',            'Girish Namdeo',      'ACTIVE', 40, 30, 'LNCT Main Gate'),
(25, 'R25-S1', 'Route 25 (Shift 1)', 'Sehore - LNCT College',                 'Jagdish Prajapati',  'ACTIVE', 52, 35, 'LNCT Main Gate'),
(26, 'R26-S1', 'Route 26 (Shift 1)', 'Nayapura Kolar Road - LNCT College',    'Lakhan Dhurve',      'ACTIVE', 52, 30, 'LNCT Main Gate'),
(27, 'R27-S1', 'Route 27 (Shift 1)', 'Sarvdharam - LNCT College',             'Bhagwan Das',        'ACTIVE', 48, 30, 'LNCT Main Gate'),
(28, 'R28-S1', 'Route 28 (Shift 1)', 'Obedullah Ganj - LNCT College',         'Pappu Khan',         'ACTIVE', 52, 35, 'LNCT Main Gate'),
(29, 'R29-S1', 'Route 29 (Shift 1)', 'Vidisha - LNCT College',                'Trilok Chand',       'ACTIVE', 52, 40, 'LNCT Main Gate'),
(30, 'R30-S1', 'Route 30 (Shift 1)', 'J.K. Hospital - LNCT College',          'Mohan Lal',          'ACTIVE', 45, 30, 'LNCT Main Gate');

-- ================================================================
-- SHIFT 2 BUSES (Arrive College 10:10) - Routes 1-30
-- ================================================================

INSERT INTO buses (id, bus_number, bus_name, route_name, driver_name, status, capacity, speed, campus_location) VALUES
(31, 'R01-S2', 'Route 1 (Shift 2)',  'Khanugaon - LNCT College',              'Ramesh Yadav',       'ACTIVE', 52, 35, 'LNCT Main Gate'),
(32, 'R02-S2', 'Route 2 (Shift 2)',  'Danish - LNCT College',                 'Suresh Patel',       'ACTIVE', 48, 30, 'LNCT Main Gate'),
(33, 'R03-S2', 'Route 3 (Shift 2)',  'Baaghsewaniya - LNCT College',          'Dinesh Kumar',       'ACTIVE', 52, 30, 'LNCT Main Gate'),
(34, 'R04-S2', 'Route 4 (Shift 2)',  'Amrai - LNCT College',                  'Manoj Singh',        'ACTIVE', 48, 30, 'LNCT Main Gate'),
(35, 'R05-S2', 'Route 5 (Shift 2)',  'Railway Colony - LNCT College',          'Ajay Thakur',        'ACTIVE', 45, 30, 'LNCT Main Gate'),
(36, 'R06-S2', 'Route 6 (Shift 2)',  'Vidya Sagar College - LNCT College',    'Prakash Verma',      'ACTIVE', 40, 30, 'LNCT Main Gate'),
(37, 'R07-S2', 'Route 7 (Shift 2)',  'Dana Pani - LNCT College',              'Bhupendra Soni',     'ACTIVE', 52, 30, 'LNCT Main Gate'),
(38, 'R08-S2', 'Route 8 (Shift 2)',  'Jyoti Talkies - LNCT College',          'Santosh Ahirwar',    'ACTIVE', 40, 35, 'LNCT Main Gate'),
(39, 'R09-S2', 'Route 9 (Shift 2)',  'Neelbad - LNCT College',                'Vijay Kushwaha',     'ACTIVE', 52, 30, 'LNCT Main Gate'),
(40, 'R10-S2', 'Route 10 (Shift 2)', 'Geetanjali Complex - LNCT College',     'Ravi Chouhan',       'ACTIVE', 48, 30, 'LNCT Main Gate'),
(41, 'R11-S2', 'Route 11 (Shift 2)', 'New Sabji Mandi - LNCT College',        'Deepak Raghuvanshi', 'ACTIVE', 52, 30, 'LNCT Main Gate'),
(42, 'R12-S2', 'Route 12 (Shift 2)', 'DIG - LNCT College',                    'Mukesh Lodhi',       'ACTIVE', 48, 30, 'LNCT Main Gate'),
(43, 'R13-S2', 'Route 13 (Shift 2)', 'Coach Factory - LNCT College',          'Kamal Jatav',        'ACTIVE', 45, 30, 'LNCT Main Gate'),
(44, 'R14-S2', 'Route 14 (Shift 2)', 'Famous Hotel - LNCT College',           'Govind Sharma',      'ACTIVE', 45, 30, 'LNCT Main Gate'),
(45, 'R15-S2', 'Route 15 (Shift 2)', 'Bharat Talkies - LNCT College',         'Narayan Dubey',      'ACTIVE', 48, 30, 'LNCT Main Gate'),
(46, 'R16-S2', 'Route 16 (Shift 2)', 'Bima Hospital - LNCT College',          'Hari Prasad',        'ACTIVE', 40, 35, 'LNCT Main Gate'),
(47, 'R17-S2', 'Route 17 (Shift 2)', 'Piplani - LNCT College',                'Rajendra Pandey',    'ACTIVE', 40, 30, 'LNCT Main Gate'),
(48, 'R18-S2', 'Route 18 (Shift 2)', 'New Minal - LNCT College',              'Umesh Tiwari',       'ACTIVE', 45, 30, 'LNCT Main Gate'),
(49, 'R19-S2', 'Route 19 (Shift 2)', 'Shravankanta - LNCT College',           'Pawan Malviya',      'ACTIVE', 40, 30, 'LNCT Main Gate'),
(50, 'R20-S2', 'Route 20 (Shift 2)', 'Bhartiya Niketan - LNCT College',       'Anil Rajak',         'ACTIVE', 45, 30, 'LNCT Main Gate'),
(51, 'R21-S2', 'Route 21 (Shift 2)', 'Ayodhya Nagar - LNCT College',          'Sanjay Meena',       'ACTIVE', 48, 30, 'LNCT Main Gate'),
(52, 'R22-S2', 'Route 22 (Shift 2)', 'Prakash Nagar - LNCT College',          'Vinod Ahirwar',      'ACTIVE', 40, 30, 'LNCT Main Gate'),
(53, 'R23-S2', 'Route 23 (Shift 2)', 'Ayappa Mandir - LNCT College',          'Balram Yadav',       'ACTIVE', 52, 30, 'LNCT Main Gate'),
(54, 'R24-S2', 'Route 24 (Shift 2)', 'Anand Nagar - LNCT College',            'Girish Namdeo',      'ACTIVE', 40, 30, 'LNCT Main Gate'),
(55, 'R25-S2', 'Route 25 (Shift 2)', 'Sehore - LNCT College',                 'Jagdish Prajapati',  'ACTIVE', 52, 35, 'LNCT Main Gate'),
(56, 'R26-S2', 'Route 26 (Shift 2)', 'Nayapura Kolar Road - LNCT College',    'Lakhan Dhurve',      'ACTIVE', 52, 30, 'LNCT Main Gate'),
(57, 'R27-S2', 'Route 27 (Shift 2)', 'Sarvdharam - LNCT College',             'Bhagwan Das',        'ACTIVE', 48, 30, 'LNCT Main Gate'),
(58, 'R28-S2', 'Route 28 (Shift 2)', 'Obedullah Ganj - LNCT College',         'Pappu Khan',         'ACTIVE', 52, 35, 'LNCT Main Gate'),
(59, 'R29-S2', 'Route 29 (Shift 2)', 'Vidisha - LNCT College',                'Trilok Chand',       'ACTIVE', 52, 40, 'LNCT Main Gate'),
(60, 'R30-S2', 'Route 30 (Shift 2)', 'J.K. Hospital - LNCT College',          'Mohan Lal',          'ACTIVE', 45, 30, 'LNCT Main Gate');

-- ================================================================
-- SHIFT 1 BUS STOPS (All timings from Bus-Route-1st-Shift.pdf)
-- ================================================================

-- Route 1 S1: Khanugaon → College (08:35)
INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(1, 'Khanugaon',              '07:35 AM', 'Khanugaon',         23.2520, 77.3950, 1),
(1, 'Lalghati',               '07:45 AM', 'Lalghati',          23.2200, 77.4250, 2),
(1, 'Koh E Fiza',             '07:48 AM', 'Koh E Fiza',        23.2600, 77.4100, 3),
(1, 'Paripark',               '07:53 AM', 'TT Nagar',          23.2580, 77.4120, 4),
(1, 'Shajanabad Pani Tanki',  '07:55 AM', 'Shajanabad',        23.2610, 77.4050, 5),
(1, 'Thana',                  '07:57 AM', 'Old Bhopal',        23.2620, 77.4060, 6),
(1, 'Taj Mahal',              '07:58 AM', 'Old Bhopal',        23.2630, 77.4070, 7),
(1, 'Royal Market',           '08:00 AM', 'Old Bhopal',        23.2640, 77.4080, 8),
(1, 'Peer Gate',              '08:02 AM', 'Old Bhopal',        23.2650, 77.4060, 9),
(1, 'Moti Masjid',            '08:06 AM', 'Old Bhopal',        23.2660, 77.4040, 10),
(1, 'Kamla Park',             '08:08 AM', 'Old Bhopal',        23.2640, 77.4100, 11),
(1, 'Polytechnic',            '08:11 AM', 'Govindpura',        23.2400, 77.4200, 12),
(1, 'Link Road No.1',         '08:14 AM', 'Link Road',         23.2350, 77.4350, 13),
(1, 'LNCT College',           '08:35 AM', 'LNCT Campus',       23.2100, 77.4867, 14);

-- Route 2 S1: Danish → College (08:35)
INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(2, 'Danish Nagar',           '07:25 AM', 'Danish Nagar',      23.2560, 77.4250, 1),
(2, 'Akriti Eco City',        '07:30 AM', 'Akriti Eco City',   23.2540, 77.4280, 2),
(2, 'Indus Town',             '07:33 AM', 'Indus Town',        23.2500, 77.4310, 3),
(2, 'Rohit Nagar',            '07:35 AM', 'Rohit Nagar',       23.2470, 77.4340, 4),
(2, 'Trilanga',               '07:38 AM', 'Trilanga',          23.2440, 77.4360, 5),
(2, 'Aura Mall',              '07:39 AM', 'Aura Mall',         23.2420, 77.4370, 6),
(2, 'Shivay Complex',         '07:41 AM', 'Shivaji Nagar',     23.2400, 77.4380, 7),
(2, '1100 Quarters',          '07:45 AM', '1100 Quarters',     23.2380, 77.4400, 8),
(2, 'LNCT College',           '08:35 AM', 'LNCT Campus',       23.2100, 77.4867, 9);

-- Route 3 S1: Baaghsewaniya → College (08:35)
INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(3, 'Baaghsewaniya Police Station', '07:40 AM', 'Baaghsewaniya', 23.1900, 77.4150, 1),
(3, 'Raja Bhoj',              '07:43 AM', 'Raja Bhoj',         23.1930, 77.4180, 2),
(3, 'Central Plaza',          '07:46 AM', 'Central Plaza',     23.1960, 77.4200, 3),
(3, 'Mount Carmel',           '07:52 AM', 'Mount Carmel',      23.2000, 77.4220, 4),
(3, 'Rameshwaram',            '07:55 AM', 'Rameshwaram',       23.2040, 77.4250, 5),
(3, 'Global Park City',       '07:57 AM', 'Global Park',       23.2080, 77.4280, 6),
(3, 'Spring Valley',          '07:59 AM', 'Spring Valley',     23.2100, 77.4300, 7),
(3, 'Signature 360',          '08:01 AM', 'Signature 360',     23.2120, 77.4320, 8),
(3, 'LNCT College',           '08:35 AM', 'LNCT Campus',       23.2100, 77.4867, 9);

-- Route 4 S1: Amrai → College (08:35)
INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(4, 'Amrai',                  '07:40 AM', 'Amrai',             23.2150, 77.3900, 1),
(4, 'BDA',                    '07:45 AM', 'BDA Colony',        23.2180, 77.3950, 2),
(4, 'Sagar Public School',    '07:47 AM', 'Sagar School',      23.2200, 77.4000, 3),
(4, 'Barkheda Pathani',       '07:50 AM', 'Barkheda',          23.2230, 77.4050, 4),
(4, 'Vijay Market',           '07:52 AM', 'Vijay Market',      23.2260, 77.4080, 5),
(4, 'Adhaarshila',            '07:58 AM', 'Adhaarshila',       23.2290, 77.4120, 6),
(4, 'Rishipuram',             '08:01 AM', 'Rishipuram',        23.2320, 77.4160, 7),
(4, 'LNCT College',           '08:35 AM', 'LNCT Campus',       23.2100, 77.4867, 8);

-- Route 5 S1: Railway Colony → College (08:35)
INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(5, 'Railway Colony',         '07:40 AM', 'Railway Colony',    23.2690, 77.4170, 1),
(5, 'Shakti Nagar Complex',   '07:42 AM', 'Shakti Nagar',     23.2650, 77.4200, 2),
(5, 'Panchvati',              '07:44 AM', 'Panchvati',         23.2620, 77.4220, 3),
(5, 'Gulab Garden',           '07:46 AM', 'Gulab Garden',      23.2580, 77.4250, 4),
(5, 'Higher Secondary Square','07:48 AM', 'BHSS',              23.2540, 77.4280, 5),
(5, 'Piplani',                '07:53 AM', 'Piplani',           23.2180, 77.4700, 6),
(5, 'LNCT College',           '08:35 AM', 'LNCT Campus',       23.2100, 77.4867, 7);

-- Route 6 S1: Vidya Sagar College → College (08:35)
INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(6, 'Vidya Sagar College',    '08:10 AM', 'Vidya Sagar',       23.2510, 77.4380, 1),
(6, 'Awadhpuri Chouraha',     '08:13 AM', 'Awadhpuri',         23.2510, 77.4350, 2),
(6, 'SOS',                    '08:19 AM', 'SOS',               23.2480, 77.4400, 3),
(6, 'Gopal Nagar',            '08:21 AM', 'Gopal Nagar',       23.2450, 77.4430, 4),
(6, 'LNCT College',           '08:35 AM', 'LNCT Campus',       23.2100, 77.4867, 5);

-- Route 7 S1: Dana Pani → College (08:35)
INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(7, 'Dana Pani',              '07:35 AM', 'Dana Pani',         23.2650, 77.4020, 1),
(7, '12 No.',                 '07:40 AM', '12 No. Stop',       23.2600, 77.4050, 2),
(7, 'Sai Board',              '07:41 AM', 'Sai Board',         23.2570, 77.4070, 3),
(7, '11 No.',                 '07:42 AM', '11 No. Stop',       23.2550, 77.4080, 4),
(7, '10 No.',                 '07:44 AM', '10 No. Stop',       23.2530, 77.4100, 5),
(7, 'Fracture Hospital',      '07:46 AM', 'Fracture Hospital', 23.2500, 77.4120, 6),
(7, 'Habibganj Naka',         '07:50 AM', 'Habibganj',         23.2350, 77.4300, 7),
(7, 'Narmada Hospital',       '07:52 AM', 'Narmada Hospital',  23.2320, 77.4350, 8),
(7, 'Pragati Petrol Pump',    '07:55 AM', 'Pragati',           23.2280, 77.4400, 9),
(7, 'LNCT College',           '08:35 AM', 'LNCT Campus',       23.2100, 77.4867, 10);

-- Route 8 S1: Jyoti Talkies → College (08:35)
INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(8, 'Jyoti Talkies',          '08:05 AM', 'Jyoti Talkies',    23.2680, 77.4000, 1),
(8, 'Chetak Bridge',          '08:10 AM', 'Chetak Bridge',     23.2650, 77.4030, 2),
(8, 'LNCT College',           '08:35 AM', 'LNCT Campus',       23.2100, 77.4867, 3);

-- Route 9 S1: Neelbad → College (08:30)
INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(9, 'Neelbad',                '07:15 AM', 'Neelbad',           23.2050, 77.3750, 1),
(9, 'Bhadbhada',              '07:20 AM', 'Bhadbhada',         23.2100, 77.3800, 2),
(9, 'Police Line',            '07:25 AM', 'Police Line',       23.2150, 77.3850, 3),
(9, 'Depo',                   '07:30 AM', 'Bus Depot',         23.2200, 77.3900, 4),
(9, 'Jawahar Chowk',          '07:33 AM', 'Jawahar Chowk',    23.2300, 77.3950, 5),
(9, 'Rangmahal Chouraha',     '07:36 AM', 'Rangmahal',         23.2350, 77.3980, 6),
(9, 'Roshanpura Chouraha',    '07:38 AM', 'Roshanpura',        23.2400, 77.4000, 7),
(9, 'Teen Shed',              '07:40 AM', 'Teen Shed',         23.2430, 77.4020, 8),
(9, 'Mata Mandir',            '07:43 AM', 'Mata Mandir',       23.2450, 77.4050, 9),
(9, 'St Mary',                '07:47 AM', 'St Mary',           23.2470, 77.4070, 10),
(9, '5 No. Dudh Dairy',       '07:49 AM', 'Dudh Dairy',        23.2490, 77.4090, 11),
(9, '6 No.',                  '07:51 AM', '6 No. Stop',        23.2510, 77.4110, 12),
(9, 'Board Office',           '07:53 AM', 'Board Office',      23.2530, 77.4130, 13),
(9, 'LNCT College',           '08:30 AM', 'LNCT Campus',       23.2100, 77.4867, 14);

-- Route 10 S1: Geetanjali Complex → College (08:35)
INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(10, 'Geetanjali Complex',    '07:32 AM', 'Geetanjali',        23.2300, 77.4250, 1),
(10, 'PNT',                   '07:35 AM', 'PNT Colony',        23.2330, 77.4230, 2),
(10, 'Nehru Nagar',           '07:37 AM', 'Nehru Nagar',       23.2360, 77.4200, 3),
(10, 'Kamla Nagar Thana',     '07:40 AM', 'Kamla Nagar',       23.2390, 77.4180, 4),
(10, 'Vaishali Nagar',        '07:42 AM', 'Vaishali Nagar',    23.2420, 77.4160, 5),
(10, 'MANIT',                 '07:48 AM', 'MANIT Campus',      23.2450, 77.4140, 6),
(10, 'Second Stop',           '07:50 AM', 'Second Stop',       23.2400, 77.4200, 7),
(10, 'LNCT College',          '08:35 AM', 'LNCT Campus',       23.2100, 77.4867, 8);

-- Route 11 S1: New Sabji Mandi → College (08:30)
INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(11, 'New Sabji Mandi',       '07:35 AM', 'Sabji Mandi',       23.2700, 77.4100, 1),
(11, 'Ganesh Nagar',          '07:38 AM', 'Ganesh Nagar',      23.2680, 77.4080, 2),
(11, 'Foota Maqbara',         '07:39 AM', 'Foota Maqbara',     23.2670, 77.4060, 3),
(11, 'Bus Stand',             '07:41 AM', 'Bus Stand',          23.2660, 77.4040, 4),
(11, 'Alpana',                '07:44 AM', 'Alpana Talkies',     23.2640, 77.4020, 5),
(11, 'Sangam Talkies',        '07:47 AM', 'Sangam Talkies',    23.2620, 77.4000, 6),
(11, 'Jaishree Hostel',       '07:48 AM', 'Jaishree Hostel',   23.2600, 77.3980, 7),
(11, 'Bajariya Police Station','07:50 AM', 'Bajariya',          23.2580, 77.3960, 8),
(11, 'Pushpa Nagar',          '07:52 AM', 'Pushpa Nagar',      23.2560, 77.3940, 9),
(11, 'LNCT College',          '08:30 AM', 'LNCT Campus',       23.2100, 77.4867, 10);

-- Route 12 S1: DIG → College (08:35)
INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(12, 'DIG',                   '07:50 AM', 'DIG Bungalow',      23.2750, 77.4050, 1),
(12, 'Sindhi Colony',         '07:52 AM', 'Sindhi Colony',      23.2730, 77.4030, 2),
(12, 'Bhopal Talkies',        '07:55 AM', 'Bhopal Talkies',    23.2710, 77.4010, 3),
(12, 'Bus Stand',             '07:58 AM', 'Bus Stand',          23.2660, 77.4040, 4),
(12, 'Lady Hospital',         '08:02 AM', 'Lady Hospital',      23.2640, 77.4060, 5),
(12, 'Lily Talkies',          '08:03 AM', 'Lily Talkies',       23.2620, 77.4080, 6),
(12, 'Zinci',                 '08:06 AM', 'Zinci',              23.2590, 77.4100, 7),
(12, 'Prabhat',               '08:08 AM', 'Prabhat Cinema',     23.2300, 77.4500, 8),
(12, 'LNCT College',          '08:35 AM', 'LNCT Campus',        23.2100, 77.4867, 9);

-- Route 13 S1: Coach Factory → College (08:35)
INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(13, 'Coach Factory',         '07:40 AM', 'Coach Factory',      23.2700, 77.3800, 1),
(13, 'Dwarka Nagar',          '07:43 AM', 'Dwarka Nagar',       23.2680, 77.3830, 2),
(13, 'Railway Station',       '07:45 AM', 'Bhopal Junction',    23.2690, 77.4170, 3),
(13, 'Habibia School',        '07:46 AM', 'Habibia School',     23.2660, 77.4100, 4),
(13, 'Pushpa Nagar',          '07:48 AM', 'Pushpa Nagar',       23.2560, 77.3940, 5),
(13, 'LNCT College',          '08:35 AM', 'LNCT Campus',        23.2100, 77.4867, 6);

-- Route 14 S1: Famous Hotel → College (08:35)
INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(14, 'Famous Hotel',          '07:50 AM', 'Famous Hotel',       23.2430, 77.4350, 1),
(14, 'Ashoka Garden Thana',   '07:52 AM', 'Ashoka Garden',      23.2430, 77.4380, 2),
(14, 'Dussera Maidan',        '07:54 AM', 'Dussera Maidan',     23.2400, 77.4400, 3),
(14, 'Gopi Hotel',            '07:56 AM', 'Gopi Hotel',         23.2370, 77.4420, 4),
(14, 'Prabhat',               '07:58 AM', 'Prabhat Cinema',     23.2300, 77.4500, 5),
(14, 'LNCT College',          '08:35 AM', 'LNCT Campus',        23.2100, 77.4867, 6);

-- Route 15 S1: Bharat Talkies → College (08:35)
INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(15, 'Bharat Talkies',        '08:05 AM', 'Bharat Talkies',     23.2350, 77.4450, 1),
(15, 'Barkhedi',              '08:08 AM', 'Barkhedi',            23.2320, 77.4480, 2),
(15, 'Capital Petrol Pump',   '08:10 AM', 'Capital Pump',        23.2290, 77.4500, 3),
(15, 'Prabhat',               '08:12 AM', 'Prabhat Cinema',      23.2300, 77.4500, 4),
(15, 'Apsara',                '08:14 AM', 'Apsara Talkies',      23.2270, 77.4520, 5),
(15, 'Bijli Gate',            '08:16 AM', 'Bijli Gate',           23.2250, 77.4540, 6),
(15, 'LNCT College',          '08:35 AM', 'LNCT Campus',         23.2100, 77.4867, 7);

-- Route 16 S1: Bima Hospital → College (08:35)
INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(16, 'Bima Hospital',         '08:15 AM', 'Bima Hospital',       23.2230, 77.4560, 1),
(16, 'LNCT College',          '08:35 AM', 'LNCT Campus',         23.2100, 77.4867, 2);

-- Route 17 S1: Piplani → College (08:35)
INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(17, 'Piplani',               '08:15 AM', 'Piplani',             23.2180, 77.4700, 1),
(17, 'Kalpana Nagar',         '08:18 AM', 'Kalpana Nagar',       23.2160, 77.4730, 2),
(17, 'LNCT College',          '08:35 AM', 'LNCT Campus',         23.2100, 77.4867, 3);

-- Route 18 S1: New Minal → College (08:35)
INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(18, 'New Minal',             '07:55 AM', 'New Minal',           23.2100, 77.4400, 1),
(18, 'Minal',                 '07:57 AM', 'Minal Residency',     23.2120, 77.4420, 2),
(18, 'J.K. Road',             '08:00 AM', 'J.K. Road',           23.2150, 77.4450, 3),
(18, 'Sanskriti Hostel',      '08:15 AM', 'Sanskriti',           23.2130, 77.4600, 4),
(18, 'LNCT College',          '08:35 AM', 'LNCT Campus',         23.2100, 77.4867, 5);

-- Route 19 S1: Shravankanta → College (08:35)
INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(19, 'Shravankanta',          '08:00 AM', 'Shravankanta',        23.2250, 77.4550, 1),
(19, 'Tea Point Nizamuddin',  '08:02 AM', 'Nizamuddin',          23.2230, 77.4570, 2),
(19, 'Bharat Nagar',          '08:04 AM', 'Bharat Nagar',        23.2210, 77.4590, 3),
(19, 'LNCT College',          '08:35 AM', 'LNCT Campus',         23.2100, 77.4867, 4);

-- Route 20 S1: Bhartiya Niketan → College (08:35)
INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(20, 'Bhartiya Niketan',      '07:55 AM', 'Bhartiya Niketan',    23.2350, 77.4400, 1),
(20, 'Gautam Nagar',          '07:55 AM', 'Gautam Nagar',        23.2330, 77.4420, 2),
(20, 'Rachna Nagar',          '07:58 AM', 'Rachna Nagar',        23.2310, 77.4450, 3),
(20, 'Subhas Nagar Fatak',    '08:00 AM', 'Subhas Nagar',        23.2290, 77.4470, 4),
(20, 'Prabhat',               '08:02 AM', 'Prabhat Cinema',      23.2300, 77.4500, 5),
(20, 'LNCT College',          '08:35 AM', 'LNCT Campus',         23.2100, 77.4867, 6);

-- Route 21 S1: Ayodhya Nagar → College (08:35)
INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(21, 'Ayodhya Nagar',         '08:10 AM', 'Ayodhya Nagar',       23.2700, 77.4300, 1),
(21, 'Narela Jod',            '08:15 AM', 'Narela Jod',          23.2680, 77.4320, 2),
(21, 'Rajiv Nagar',           '08:17 AM', 'Rajiv Nagar',         23.2660, 77.4340, 3),
(21, 'Tanatan Dhaba',         '08:17 AM', 'Tanatan Dhaba',       23.2640, 77.4360, 4),
(21, 'Prakash Nagar',         '08:19 AM', 'Prakash Nagar',       23.2620, 77.4380, 5),
(21, 'LNCT College',          '08:35 AM', 'LNCT Campus',         23.2100, 77.4867, 6);

-- Route 22 S1: Prakash Nagar → College (08:35)
INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(22, 'Prakash Nagar',         '08:05 AM', 'Prakash Nagar',       23.2620, 77.4380, 1),
(22, 'Sabji Mandi',           '08:07 AM', 'Sabji Mandi',         23.2600, 77.4400, 2),
(22, 'Siddhartha Lake',       '08:12 AM', 'Siddhartha Lake',     23.2580, 77.4420, 3),
(22, 'Patel Nagar',           '08:17 AM', 'Patel Nagar',         23.2560, 77.4440, 4),
(22, 'LNCT College',          '08:35 AM', 'LNCT Campus',         23.2100, 77.4867, 5);

-- Route 23 S1: Ayappa Mandir → College (08:35)
INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(23, 'Ayappa Mandir',         '07:30 AM', 'Ayappa Mandir',       23.2800, 77.3900, 1),
(23, 'Gandhi Nagar',          '07:40 AM', 'Gandhi Nagar',        23.2750, 77.3950, 2),
(23, 'Asharam Bapu Chouraha', '07:45 AM', 'Asharam Bapu',        23.2700, 77.4000, 3),
(23, 'Karond',                '07:55 AM', 'Karond Circle',       23.2580, 77.3900, 4),
(23, 'Peoples Hospital',      '07:58 AM', 'Peoples Hospital',    23.2600, 77.3950, 5),
(23, 'Bhanpur',               '08:00 AM', 'Bhanpur',             23.2650, 77.4100, 6),
(23, 'Sagar Estate',          '08:03 AM', 'Sagar Estate',        23.2680, 77.4150, 7),
(23, 'Ayodhya Nagar',         '08:05 AM', 'Ayodhya Nagar',       23.2700, 77.4300, 8),
(23, 'LNCT College',          '08:35 AM', 'LNCT Campus',         23.2100, 77.4867, 9);

-- Route 24 S1: Anand Nagar → College (08:35)
INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(24, 'Anand Nagar',           '08:20 AM', 'Anand Nagar',         23.2550, 77.4460, 1),
(24, 'Siddhartha Lake',       '08:22 AM', 'Siddhartha Lake',     23.2580, 77.4420, 2),
(24, 'Patel Nagar',           '08:24 AM', 'Patel Nagar',         23.2560, 77.4440, 3),
(24, 'LNCT College',          '08:35 AM', 'LNCT Campus',         23.2100, 77.4867, 4);

-- Route 25 S1: Sehore → College (08:35)
INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(25, 'Sehore Bus Stand',      '07:00 AM', 'Sehore',              23.2000, 77.0900, 1),
(25, 'Bairagarh',             '07:30 AM', 'Bairagarh Station',   23.2690, 77.3770, 2),
(25, 'Lalghati',              '07:40 AM', 'Lalghati',            23.2200, 77.4250, 3),
(25, 'Panchvati',             '07:43 AM', 'Panchvati',           23.2620, 77.4220, 4),
(25, 'Data Colony',           '07:46 AM', 'Data Colony',          23.2650, 77.4250, 5),
(25, 'Asharam Bapu Chouraha', '07:50 AM', 'Asharam Bapu',        23.2700, 77.4000, 6),
(25, 'Rajiv Gandhi',          '07:55 AM', 'Rajiv Gandhi Sq',     23.2680, 77.4050, 7),
(25, 'Karond',                '08:00 AM', 'Karond Circle',       23.2580, 77.3900, 8),
(25, 'LNCT College',          '08:35 AM', 'LNCT Campus',         23.2100, 77.4867, 9);

-- Route 26 S1: Nayapura Kolar Road → College (08:35)
INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(26, 'Nayapura Kolar Road',   '07:30 AM', 'Nayapura',            23.1750, 77.4400, 1),
(26, 'Banjari',               '07:35 AM', 'Banjari',             23.1800, 77.4350, 2),
(26, 'Bimakunj',              '07:37 AM', 'Bimakunj',            23.1850, 77.4300, 3),
(26, 'Shalimar',              '07:40 AM', 'Shalimar Garden',     23.1900, 77.4280, 4),
(26, 'Bansal Hospital',       '07:42 AM', 'Bansal Hospital',     23.2000, 77.4250, 5),
(26, 'Manisha Market',        '07:44 AM', 'Manisha Market',      23.2050, 77.4230, 6),
(26, 'Shaitan Singh Chouraha','07:45 AM', 'Shaitan Singh',       23.2100, 77.4210, 7),
(26, '1100 Quarters',         '07:47 AM', '1100 Quarters',       23.2380, 77.4400, 8),
(26, 'E-7',                   '07:49 AM', 'E-7 Arera Colony',    23.2200, 77.4350, 9),
(26, '7 No.',                 '07:51 AM', '7 No. Stop',          23.2250, 77.4300, 10),
(26, 'Parul Hospital',        '07:53 AM', 'Parul Hospital',      23.2300, 77.4280, 11),
(26, 'Board Office Chouraha', '07:55 AM', 'Board Office',        23.2530, 77.4130, 12),
(26, 'LNCT College',          '08:35 AM', 'LNCT Campus',         23.2100, 77.4867, 13);

-- Route 27 S1: Sarvdharam → College (08:35)
INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(27, 'Sarvdharam',            '07:40 AM', 'Sarvdharam',          23.1850, 77.4550, 1),
(27, 'Kali Mata Mandir Chunabhatti','07:44 AM','Chunabhatti',     23.2380, 77.4480, 2),
(27, 'Suyash Hospital',       '07:47 AM', 'Suyash Hospital',     23.1900, 77.4600, 3),
(27, 'Petrol Pump',           '07:50 AM', 'Petrol Pump',         23.1930, 77.4630, 4),
(27, 'Kolar Guest House',     '07:55 AM', 'Kolar',               23.1750, 77.4400, 5),
(27, 'Akshay Hospital',       '07:57 AM', 'Akshay Hospital',     23.1780, 77.4430, 6),
(27, 'Char Imli Tiraha',      '07:59 AM', 'Char Imli',           23.2000, 77.4500, 7),
(27, 'LNCT College',          '08:35 AM', 'LNCT Campus',         23.2100, 77.4867, 8);

-- Route 28 S1: Obedullah Ganj → College (08:35)
INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(28, 'Obedullah Ganj',        '07:10 AM', 'Obedullah Ganj',      23.1300, 77.5300, 1),
(28, 'Mandideep',             '07:30 AM', 'Mandideep',            23.0850, 77.5100, 2),
(28, 'Samardha',              '07:35 AM', 'Samardha',             23.1200, 77.5000, 3),
(28, '11 Mile',               '07:38 AM', '11 Mile',              23.1500, 77.4900, 4),
(28, 'Misrod',                '07:42 AM', 'Misrod',               23.1980, 77.4730, 5),
(28, 'Vidya Nagar',           '07:45 AM', 'Vidya Nagar',          23.2050, 77.4780, 6),
(28, 'Bagh Sewaniya',         '07:47 AM', 'Bagh Sewaniya',        23.1650, 77.5050, 7),
(28, 'LNCT College',          '08:35 AM', 'LNCT Campus',          23.2100, 77.4867, 8);

-- Route 29 S1: Vidisha → College (08:35)
INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(29, 'Vidisha City Center',   '06:55 AM', 'Vidisha',              23.5260, 77.8060, 1),
(29, 'Raisen',                '07:35 AM', 'Raisen',               23.3320, 77.7860, 2),
(29, 'LNCT College',          '08:35 AM', 'LNCT Campus',          23.2100, 77.4867, 3);

-- Route 30 S1: J.K. Hospital → College (08:35)
INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(30, 'J.K. Hospital',         '07:35 AM', 'J.K. Hospital',        23.2050, 77.4350, 1),
(30, 'Bima Kunj',             '07:40 AM', 'Bima Kunj',            23.2080, 77.4380, 2),
(30, 'Bansal Hospital',       '07:50 AM', 'Bansal Hospital',      23.2000, 77.4250, 3),
(30, 'Manisha Market',        '07:52 AM', 'Manisha Market',       23.2050, 77.4230, 4),
(30, 'Basnskhedi',            '08:00 AM', 'Basnskhedi',           23.2100, 77.4500, 5),
(30, 'LNCT College',          '08:35 AM', 'LNCT Campus',          23.2100, 77.4867, 6);

-- ================================================================
-- SHIFT 2 BUS STOPS (All timings from Bus-Route-Shift-2.pdf)
-- ================================================================

-- Route 1 S2: Khanugaon → College (10:10)
INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(31, 'Khanugaon',             '09:10 AM', 'Khanugaon',          23.2520, 77.3950, 1),
(31, 'Lalghati',              '09:20 AM', 'Lalghati',           23.2200, 77.4250, 2),
(31, 'Koh E Fiza',            '09:23 AM', 'Koh E Fiza',         23.2600, 77.4100, 3),
(31, 'Paripark',              '09:28 AM', 'TT Nagar',           23.2580, 77.4120, 4),
(31, 'Shajanabad Pani Tanki', '09:30 AM', 'Shajanabad',         23.2610, 77.4050, 5),
(31, 'Thana',                 '09:32 AM', 'Old Bhopal',         23.2620, 77.4060, 6),
(31, 'Taj Mahal',             '09:33 AM', 'Old Bhopal',         23.2630, 77.4070, 7),
(31, 'Royal Market',          '09:35 AM', 'Old Bhopal',         23.2640, 77.4080, 8),
(31, 'Peer Gate',             '09:37 AM', 'Old Bhopal',         23.2650, 77.4060, 9),
(31, 'Moti Masjid',           '09:41 AM', 'Old Bhopal',         23.2660, 77.4040, 10),
(31, 'Kamla Park',            '09:43 AM', 'Old Bhopal',         23.2640, 77.4100, 11),
(31, 'Polytechnic',           '09:46 AM', 'Govindpura',         23.2400, 77.4200, 12),
(31, 'Link Road No.1',        '09:49 AM', 'Link Road',          23.2350, 77.4350, 13),
(31, 'LNCT College',          '10:10 AM', 'LNCT Campus',        23.2100, 77.4867, 14);

-- Route 2 S2: Danish → College (10:10)
INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(32, 'Danish Nagar',          '09:10 AM', 'Danish Nagar',       23.2560, 77.4250, 1),
(32, 'Akriti Eco City',       '09:15 AM', 'Akriti Eco City',    23.2540, 77.4280, 2),
(32, 'Indus Town',            '09:18 AM', 'Indus Town',         23.2500, 77.4310, 3),
(32, 'Rohit Nagar',           '09:20 AM', 'Rohit Nagar',        23.2470, 77.4340, 4),
(32, 'Trilanga',              '09:23 AM', 'Trilanga',           23.2440, 77.4360, 5),
(32, 'Aura Mall',             '09:24 AM', 'Aura Mall',          23.2420, 77.4370, 6),
(32, 'Shivay Complex',        '09:26 AM', 'Shivaji Nagar',      23.2400, 77.4380, 7),
(32, '1100 Quarters',         '09:30 AM', '1100 Quarters',      23.2380, 77.4400, 8),
(32, 'LNCT College',          '10:10 AM', 'LNCT Campus',        23.2100, 77.4867, 9);

-- Route 3 S2: Baaghsewaniya → College (10:10)
INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(33, 'Baaghsewaniya Police Station','09:15 AM','Baaghsewaniya', 23.1900, 77.4150, 1),
(33, 'Raja Bhoj',             '09:18 AM', 'Raja Bhoj',          23.1930, 77.4180, 2),
(33, 'Central Plaza',         '09:21 AM', 'Central Plaza',      23.1960, 77.4200, 3),
(33, 'Mount Carmel',          '09:27 AM', 'Mount Carmel',       23.2000, 77.4220, 4),
(33, 'Rameshwaram',           '09:30 AM', 'Rameshwaram',        23.2040, 77.4250, 5),
(33, 'Global Park City',      '09:32 AM', 'Global Park',        23.2080, 77.4280, 6),
(33, 'Spring Valley',         '09:34 AM', 'Spring Valley',      23.2100, 77.4300, 7),
(33, 'Signature 360',         '09:36 AM', 'Signature 360',      23.2120, 77.4320, 8),
(33, 'LNCT College',          '10:10 AM', 'LNCT Campus',        23.2100, 77.4867, 9);

-- Route 4 S2: Amrai → College (10:10)
INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(34, 'Amrai',                 '09:15 AM', 'Amrai',              23.2150, 77.3900, 1),
(34, 'BDA',                   '09:20 AM', 'BDA Colony',         23.2180, 77.3950, 2),
(34, 'Sagar Public School',   '09:22 AM', 'Sagar School',       23.2200, 77.4000, 3),
(34, 'Barkheda Pathani',      '09:25 AM', 'Barkheda',           23.2230, 77.4050, 4),
(34, 'Vijay Market',          '09:27 AM', 'Vijay Market',       23.2260, 77.4080, 5),
(34, 'Adhaarshila',           '09:33 AM', 'Adhaarshila',        23.2290, 77.4120, 6),
(34, 'Rishipuram',            '09:36 AM', 'Rishipuram',         23.2320, 77.4160, 7),
(34, 'LNCT College',          '10:10 AM', 'LNCT Campus',        23.2100, 77.4867, 8);

-- Routes 5-30 S2 (same stops, Shift 2 timings)
INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(35, 'Railway Colony',        '09:15 AM', 'Railway Colony',     23.2690, 77.4170, 1),
(35, 'Shakti Nagar Complex',  '09:17 AM', 'Shakti Nagar',      23.2650, 77.4200, 2),
(35, 'Panchvati',             '09:19 AM', 'Panchvati',          23.2620, 77.4220, 3),
(35, 'Gulab Garden',          '09:21 AM', 'Gulab Garden',       23.2580, 77.4250, 4),
(35, 'Higher Secondary Square','09:23 AM','BHSS',               23.2540, 77.4280, 5),
(35, 'Piplani',               '09:28 AM', 'Piplani',            23.2180, 77.4700, 6),
(35, 'LNCT College',          '10:10 AM', 'LNCT Campus',        23.2100, 77.4867, 7);

INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(36, 'Vidya Sagar College',   '09:45 AM', 'Vidya Sagar',        23.2510, 77.4380, 1),
(36, 'Awadhpuri Chouraha',    '09:48 AM', 'Awadhpuri',          23.2510, 77.4350, 2),
(36, 'SOS',                   '09:54 AM', 'SOS',                23.2480, 77.4400, 3),
(36, 'Gopal Nagar',           '09:56 AM', 'Gopal Nagar',        23.2450, 77.4430, 4),
(36, 'LNCT College',          '10:10 AM', 'LNCT Campus',        23.2100, 77.4867, 5);

INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(37, 'Dana Pani',             '09:10 AM', 'Dana Pani',          23.2650, 77.4020, 1),
(37, '12 No.',                '09:15 AM', '12 No. Stop',        23.2600, 77.4050, 2),
(37, 'Sai Board',             '09:16 AM', 'Sai Board',          23.2570, 77.4070, 3),
(37, '11 No.',                '09:17 AM', '11 No. Stop',        23.2550, 77.4080, 4),
(37, '10 No.',                '09:19 AM', '10 No. Stop',        23.2530, 77.4100, 5),
(37, 'Fracture Hospital',     '09:21 AM', 'Fracture Hospital',  23.2500, 77.4120, 6),
(37, 'Habibganj Naka',        '09:25 AM', 'Habibganj',          23.2350, 77.4300, 7),
(37, 'Narmada Hospital',      '09:27 AM', 'Narmada Hospital',   23.2320, 77.4350, 8),
(37, 'Pragati Petrol Pump',   '09:30 AM', 'Pragati',            23.2280, 77.4400, 9),
(37, 'LNCT College',          '10:10 AM', 'LNCT Campus',        23.2100, 77.4867, 10);

INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(38, 'Jyoti Talkies',         '09:40 AM', 'Jyoti Talkies',     23.2680, 77.4000, 1),
(38, 'Chetak Bridge',         '09:45 AM', 'Chetak Bridge',      23.2650, 77.4030, 2),
(38, 'LNCT College',          '10:10 AM', 'LNCT Campus',        23.2100, 77.4867, 3);

INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(39, 'Neelbad',               '08:50 AM', 'Neelbad',            23.2050, 77.3750, 1),
(39, 'Bhadbhada',             '08:55 AM', 'Bhadbhada',          23.2100, 77.3800, 2),
(39, 'Police Line',           '09:00 AM', 'Police Line',        23.2150, 77.3850, 3),
(39, 'Depo',                  '09:05 AM', 'Bus Depot',          23.2200, 77.3900, 4),
(39, 'Jawahar Chowk',         '09:08 AM', 'Jawahar Chowk',     23.2300, 77.3950, 5),
(39, 'Rangmahal Chouraha',    '09:11 AM', 'Rangmahal',          23.2350, 77.3980, 6),
(39, 'Roshanpura Chouraha',   '09:13 AM', 'Roshanpura',         23.2400, 77.4000, 7),
(39, 'Teen Shed',             '09:15 AM', 'Teen Shed',          23.2430, 77.4020, 8),
(39, 'Mata Mandir',           '09:18 AM', 'Mata Mandir',        23.2450, 77.4050, 9),
(39, 'St Mary',               '09:22 AM', 'St Mary',            23.2470, 77.4070, 10),
(39, '5 No. Dudh Dairy',      '09:24 AM', 'Dudh Dairy',         23.2490, 77.4090, 11),
(39, '6 No.',                 '09:26 AM', '6 No. Stop',         23.2510, 77.4110, 12),
(39, 'Board Office',          '09:28 AM', 'Board Office',       23.2530, 77.4130, 13),
(39, 'LNCT College',          '10:05 AM', 'LNCT Campus',        23.2100, 77.4867, 14);

INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(40, 'Geetanjali Complex',    '09:07 AM', 'Geetanjali',         23.2300, 77.4250, 1),
(40, 'PNT',                   '09:10 AM', 'PNT Colony',         23.2330, 77.4230, 2),
(40, 'Nehru Nagar',           '09:12 AM', 'Nehru Nagar',        23.2360, 77.4200, 3),
(40, 'Kamla Nagar Thana',     '09:15 AM', 'Kamla Nagar',        23.2390, 77.4180, 4),
(40, 'Vaishali Nagar',        '09:17 AM', 'Vaishali Nagar',     23.2420, 77.4160, 5),
(40, 'MANIT',                 '09:23 AM', 'MANIT Campus',       23.2450, 77.4140, 6),
(40, 'Second Stop',           '09:25 AM', 'Second Stop',        23.2400, 77.4200, 7),
(40, 'LNCT College',          '10:10 AM', 'LNCT Campus',        23.2100, 77.4867, 8);

INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(41, 'New Sabji Mandi',       '09:10 AM', 'Sabji Mandi',        23.2700, 77.4100, 1),
(41, 'Ganesh Nagar',          '09:13 AM', 'Ganesh Nagar',       23.2680, 77.4080, 2),
(41, 'Foota Maqbara',         '09:14 AM', 'Foota Maqbara',      23.2670, 77.4060, 3),
(41, 'Bus Stand',             '09:16 AM', 'Bus Stand',           23.2660, 77.4040, 4),
(41, 'Alpana',                '09:19 AM', 'Alpana Talkies',      23.2640, 77.4020, 5),
(41, 'Sangam Talkies',        '09:22 AM', 'Sangam Talkies',     23.2620, 77.4000, 6),
(41, 'Jaishree Hostel',       '09:23 AM', 'Jaishree Hostel',    23.2600, 77.3980, 7),
(41, 'Bajariya Police Station','09:25 AM','Bajariya',            23.2580, 77.3960, 8),
(41, 'Pushpa Nagar',          '09:27 AM', 'Pushpa Nagar',       23.2560, 77.3940, 9),
(41, 'LNCT College',          '10:05 AM', 'LNCT Campus',        23.2100, 77.4867, 10);

INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(42, 'DIG',                   '09:25 AM', 'DIG Bungalow',       23.2750, 77.4050, 1),
(42, 'Sindhi Colony',         '09:27 AM', 'Sindhi Colony',       23.2730, 77.4030, 2),
(42, 'Bhopal Talkies',        '09:30 AM', 'Bhopal Talkies',     23.2710, 77.4010, 3),
(42, 'Bus Stand',             '09:33 AM', 'Bus Stand',           23.2660, 77.4040, 4),
(42, 'Lady Hospital',         '09:37 AM', 'Lady Hospital',       23.2640, 77.4060, 5),
(42, 'Lily Talkies',          '09:38 AM', 'Lily Talkies',        23.2620, 77.4080, 6),
(42, 'Zinci',                 '09:41 AM', 'Zinci',               23.2590, 77.4100, 7),
(42, 'Prabhat',               '09:43 AM', 'Prabhat Cinema',      23.2300, 77.4500, 8),
(42, 'LNCT College',          '10:10 AM', 'LNCT Campus',         23.2100, 77.4867, 9);

INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(43, 'Coach Factory',         '09:15 AM', 'Coach Factory',       23.2700, 77.3800, 1),
(43, 'Dwarka Nagar',          '09:18 AM', 'Dwarka Nagar',        23.2680, 77.3830, 2),
(43, 'Railway Station',       '09:20 AM', 'Bhopal Junction',     23.2690, 77.4170, 3),
(43, 'Habibia School',        '09:21 AM', 'Habibia School',      23.2660, 77.4100, 4),
(43, 'Pushpa Nagar',          '09:23 AM', 'Pushpa Nagar',        23.2560, 77.3940, 5),
(43, 'LNCT College',          '10:10 AM', 'LNCT Campus',         23.2100, 77.4867, 6);

INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(44, 'Famous Hotel',          '09:25 AM', 'Famous Hotel',        23.2430, 77.4350, 1),
(44, 'Ashoka Garden Thana',   '09:27 AM', 'Ashoka Garden',       23.2430, 77.4380, 2),
(44, 'Dussera Maidan',        '09:29 AM', 'Dussera Maidan',      23.2400, 77.4400, 3),
(44, 'Gopi Hotel',            '09:31 AM', 'Gopi Hotel',          23.2370, 77.4420, 4),
(44, 'Prabhat',               '09:33 AM', 'Prabhat Cinema',      23.2300, 77.4500, 5),
(44, 'LNCT College',          '10:10 AM', 'LNCT Campus',         23.2100, 77.4867, 6);

INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(45, 'Bharat Talkies',        '09:40 AM', 'Bharat Talkies',      23.2350, 77.4450, 1),
(45, 'Barkhedi',              '09:43 AM', 'Barkhedi',             23.2320, 77.4480, 2),
(45, 'Capital Petrol Pump',   '09:45 AM', 'Capital Pump',         23.2290, 77.4500, 3),
(45, 'Prabhat',               '09:47 AM', 'Prabhat Cinema',       23.2300, 77.4500, 4),
(45, 'Apsara',                '09:49 AM', 'Apsara Talkies',       23.2270, 77.4520, 5),
(45, 'Bijli Gate',            '09:51 AM', 'Bijli Gate',            23.2250, 77.4540, 6),
(45, 'LNCT College',          '10:10 AM', 'LNCT Campus',          23.2100, 77.4867, 7);

INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(46, 'Bima Hospital',         '09:50 AM', 'Bima Hospital',        23.2230, 77.4560, 1),
(46, 'LNCT College',          '10:10 AM', 'LNCT Campus',          23.2100, 77.4867, 2);

INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(47, 'Piplani',               '09:50 AM', 'Piplani',              23.2180, 77.4700, 1),
(47, 'Kalpana Nagar',         '09:52 AM', 'Kalpana Nagar',        23.2160, 77.4730, 2),
(47, 'LNCT College',          '10:10 AM', 'LNCT Campus',          23.2100, 77.4867, 3);

INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(48, 'New Minal',             '09:30 AM', 'New Minal',            23.2100, 77.4400, 1),
(48, 'Minal',                 '09:32 AM', 'Minal Residency',      23.2120, 77.4420, 2),
(48, 'J.K. Road',             '09:35 AM', 'J.K. Road',            23.2150, 77.4450, 3),
(48, 'Sanskriti Hostel',      '09:50 AM', 'Sanskriti',            23.2130, 77.4600, 4),
(48, 'LNCT College',          '10:10 AM', 'LNCT Campus',          23.2100, 77.4867, 5);

INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(49, 'Shravankanta',          '09:35 AM', 'Shravankanta',         23.2250, 77.4550, 1),
(49, 'Tea Point Nizamuddin',  '09:37 AM', 'Nizamuddin',           23.2230, 77.4570, 2),
(49, 'Bharat Nagar',          '09:39 AM', 'Bharat Nagar',         23.2210, 77.4590, 3),
(49, 'LNCT College',          '10:10 AM', 'LNCT Campus',          23.2100, 77.4867, 4);

INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(50, 'Bhartiya Niketan',      '09:30 AM', 'Bhartiya Niketan',     23.2350, 77.4400, 1),
(50, 'Gautam Nagar',          '09:30 AM', 'Gautam Nagar',         23.2330, 77.4420, 2),
(50, 'Rachna Nagar',          '09:33 AM', 'Rachna Nagar',         23.2310, 77.4450, 3),
(50, 'Subhas Nagar Fatak',    '09:35 AM', 'Subhas Nagar',         23.2290, 77.4470, 4),
(50, 'Prabhat',               '09:37 AM', 'Prabhat Cinema',       23.2300, 77.4500, 5),
(50, 'LNCT College',          '10:10 AM', 'LNCT Campus',          23.2100, 77.4867, 6);

INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(51, 'Ayodhya Nagar',         '09:45 AM', 'Ayodhya Nagar',        23.2700, 77.4300, 1),
(51, 'Narela Jod',            '09:50 AM', 'Narela Jod',           23.2680, 77.4320, 2),
(51, 'Rajiv Nagar',           '09:52 AM', 'Rajiv Nagar',          23.2660, 77.4340, 3),
(51, 'Tanatan Dhaba',         '09:52 AM', 'Tanatan Dhaba',        23.2640, 77.4360, 4),
(51, 'Prakash Nagar',         '09:54 AM', 'Prakash Nagar',        23.2620, 77.4380, 5),
(51, 'LNCT College',          '10:10 AM', 'LNCT Campus',          23.2100, 77.4867, 6);

INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(52, 'Prakash Nagar',         '09:40 AM', 'Prakash Nagar',        23.2620, 77.4380, 1),
(52, 'Sabji Mandi',           '09:42 AM', 'Sabji Mandi',          23.2600, 77.4400, 2),
(52, 'Siddhartha Lake',       '09:47 AM', 'Siddhartha Lake',      23.2580, 77.4420, 3),
(52, 'Patel Nagar',           '09:52 AM', 'Patel Nagar',          23.2560, 77.4440, 4),
(52, 'LNCT College',          '10:10 AM', 'LNCT Campus',          23.2100, 77.4867, 5);

INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(53, 'Ayappa Mandir',         '09:05 AM', 'Ayappa Mandir',        23.2800, 77.3900, 1),
(53, 'Gandhi Nagar',          '09:15 AM', 'Gandhi Nagar',         23.2750, 77.3950, 2),
(53, 'Asharam Bapu Chouraha', '09:20 AM', 'Asharam Bapu',         23.2700, 77.4000, 3),
(53, 'Karond',                '09:30 AM', 'Karond Circle',        23.2580, 77.3900, 4),
(53, 'Peoples Hospital',      '09:33 AM', 'Peoples Hospital',     23.2600, 77.3950, 5),
(53, 'Bhanpur',               '09:35 AM', 'Bhanpur',              23.2650, 77.4100, 6),
(53, 'Sagar Estate',          '09:38 AM', 'Sagar Estate',         23.2680, 77.4150, 7),
(53, 'Ayodhya Nagar',         '09:40 AM', 'Ayodhya Nagar',        23.2700, 77.4300, 8),
(53, 'LNCT College',          '10:10 AM', 'LNCT Campus',          23.2100, 77.4867, 9);

INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(54, 'Anand Nagar',           '09:55 AM', 'Anand Nagar',          23.2550, 77.4460, 1),
(54, 'Siddhartha Lake',       '09:57 AM', 'Siddhartha Lake',      23.2580, 77.4420, 2),
(54, 'Patel Nagar',           '09:59 AM', 'Patel Nagar',          23.2560, 77.4440, 3),
(54, 'LNCT College',          '10:10 AM', 'LNCT Campus',          23.2100, 77.4867, 4);

INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(55, 'Sehore Bus Stand',      '08:35 AM', 'Sehore',               23.2000, 77.0900, 1),
(55, 'Bairagarh',             '09:05 AM', 'Bairagarh Station',    23.2690, 77.3770, 2),
(55, 'Lalghati',              '09:15 AM', 'Lalghati',             23.2200, 77.4250, 3),
(55, 'Panchvati',             '09:18 AM', 'Panchvati',            23.2620, 77.4220, 4),
(55, 'Data Colony',           '09:21 AM', 'Data Colony',           23.2650, 77.4250, 5),
(55, 'Asharam Bapu Chouraha', '09:25 AM', 'Asharam Bapu',         23.2700, 77.4000, 6),
(55, 'Rajiv Gandhi',          '09:30 AM', 'Rajiv Gandhi Sq',      23.2680, 77.4050, 7),
(55, 'Karond',                '09:35 AM', 'Karond Circle',        23.2580, 77.3900, 8),
(55, 'LNCT College',          '10:10 AM', 'LNCT Campus',          23.2100, 77.4867, 9);

INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(56, 'Nayapura Kolar Road',   '09:05 AM', 'Nayapura',             23.1750, 77.4400, 1),
(56, 'Banjari',               '09:10 AM', 'Banjari',              23.1800, 77.4350, 2),
(56, 'Bimakunj',              '09:12 AM', 'Bimakunj',             23.1850, 77.4300, 3),
(56, 'Shalimar',              '09:15 AM', 'Shalimar Garden',      23.1900, 77.4280, 4),
(56, 'Bansal Hospital',       '09:17 AM', 'Bansal Hospital',      23.2000, 77.4250, 5),
(56, 'Manisha Market',        '09:19 AM', 'Manisha Market',       23.2050, 77.4230, 6),
(56, 'Shaitan Singh Chouraha','09:20 AM', 'Shaitan Singh',        23.2100, 77.4210, 7),
(56, '1100 Quarters',         '09:22 AM', '1100 Quarters',        23.2380, 77.4400, 8),
(56, 'E-7',                   '09:24 AM', 'E-7 Arera Colony',     23.2200, 77.4350, 9),
(56, '7 No.',                 '09:26 AM', '7 No. Stop',           23.2250, 77.4300, 10),
(56, 'Parul Hospital',        '09:28 AM', 'Parul Hospital',       23.2300, 77.4280, 11),
(56, 'Board Office Chouraha', '09:30 AM', 'Board Office',         23.2530, 77.4130, 12),
(56, 'LNCT College',          '10:10 AM', 'LNCT Campus',          23.2100, 77.4867, 13);

INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(57, 'Sarvdharam',            '09:15 AM', 'Sarvdharam',           23.1850, 77.4550, 1),
(57, 'Kali Mata Mandir Chunabhatti','09:19 AM','Chunabhatti',      23.2380, 77.4480, 2),
(57, 'Suyash Hospital',       '09:22 AM', 'Suyash Hospital',      23.1900, 77.4600, 3),
(57, 'Petrol Pump',           '09:25 AM', 'Petrol Pump',          23.1930, 77.4630, 4),
(57, 'Kolar Guest House',     '09:30 AM', 'Kolar',                23.1750, 77.4400, 5),
(57, 'Akshay Hospital',       '09:32 AM', 'Akshay Hospital',      23.1780, 77.4430, 6),
(57, 'Char Imli Tiraha',      '09:34 AM', 'Char Imli',            23.2000, 77.4500, 7),
(57, 'LNCT College',          '10:10 AM', 'LNCT Campus',          23.2100, 77.4867, 8);

INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(58, 'Obedullah Ganj',        '08:45 AM', 'Obedullah Ganj',       23.1300, 77.5300, 1),
(58, 'Mandideep',             '09:05 AM', 'Mandideep',             23.0850, 77.5100, 2),
(58, 'Samardha',              '09:10 AM', 'Samardha',              23.1200, 77.5000, 3),
(58, '11 Mile',               '09:13 AM', '11 Mile',               23.1500, 77.4900, 4),
(58, 'Misrod',                '09:17 AM', 'Misrod',                23.1980, 77.4730, 5),
(58, 'Vidya Nagar',           '09:20 AM', 'Vidya Nagar',           23.2050, 77.4780, 6),
(58, 'Bagh Sewaniya',         '09:22 AM', 'Bagh Sewaniya',         23.1650, 77.5050, 7),
(58, 'LNCT College',          '10:10 AM', 'LNCT Campus',           23.2100, 77.4867, 8);

INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(59, 'Vidisha City Center',   '08:35 AM', 'Vidisha',               23.5260, 77.8060, 1),
(59, 'Raisen',                '09:05 AM', 'Raisen',                23.3320, 77.7860, 2),
(59, 'LNCT College',          '10:10 AM', 'LNCT Campus',           23.2100, 77.4867, 3);

INSERT INTO bus_stops (bus_id, stop_name, arrival_time, campus_location, latitude, longitude, stop_order) VALUES
(60, 'J.K. Hospital',         '09:10 AM', 'J.K. Hospital',         23.2050, 77.4350, 1),
(60, 'Bima Kunj',             '09:15 AM', 'Bima Kunj',             23.2080, 77.4380, 2),
(60, 'Bansal Hospital',       '09:25 AM', 'Bansal Hospital',       23.2000, 77.4250, 3),
(60, 'Manisha Market',        '09:27 AM', 'Manisha Market',        23.2050, 77.4230, 4),
(60, 'Basnskhedi',            '09:35 AM', 'Basnskhedi',            23.2100, 77.4500, 5),
(60, 'LNCT College',          '10:10 AM', 'LNCT Campus',           23.2100, 77.4867, 6);
