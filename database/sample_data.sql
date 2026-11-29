-- ============================================================================
-- Disaster Management and Emergency Response System
-- Realistic Sample Data Seed Script
-- All passwords are stored as SHA-256 hashes (never plain text)
-- 'admin123'    -> 240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9
-- 'rescue123'   -> a684b3979ea2ca9997193f2f8a42f6d21798ec4e1f7d5ca760086bc113b2c159
-- 'volunteer123'-> 1a7d65f5739bf8d3dfeb8bb1db4cfc3b392a83262438ea2316e6d7285183db76
-- ============================================================================

USE disaster_management_db;

-- Clear previous sample records if needed (respecting foreign key order)
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE audit_logs;
TRUNCATE TABLE shelter_registrations;
TRUNCATE TABLE resource_distributions;
TRUNCATE TABLE help_requests;
TRUNCATE TABLE victims;
TRUNCATE TABLE assignments;
TRUNCATE TABLE volunteers;
TRUNCATE TABLE shelters;
TRUNCATE TABLE resources;
TRUNCATE TABLE rescue_teams;
TRUNCATE TABLE disasters;
TRUNCATE TABLE users;
SET FOREIGN_KEY_CHECKS = 1;

-- ----------------------------------------------------------------------------
-- 1. Insert Users
-- ----------------------------------------------------------------------------
INSERT INTO users (user_id, full_name, username, password_hash, phone, role, status) VALUES
(1, 'Dr. Rajesh Deshmukh (Director, NDMA)', 'admin', '240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9', '+91-98201-11000', 'Admin', 'Active'),
(2, 'Insp. Vikram Rathore (NDRF Lead)', 'officer_vikram', '1ae660dae3897fd562e05c36ca0acd1fe7f1547a2f9e038d23b11c2dbc705573', '+91-98201-22001', 'Rescue Officer', 'Active'),
(3, 'Cmdr. Arjun Nair (Coast Guard)', 'officer_arjun', '1ae660dae3897fd562e05c36ca0acd1fe7f1547a2f9e038d23b11c2dbc705573', '+91-98201-22002', 'Rescue Officer', 'Active'),
(4, 'Ananya Iyer (Medical Volunteer)', 'volunteer_ananya', '25a21eab5feca60534fc732ff65e27984b61e43d0c7a4614b9710cd01456c37a', '+91-98201-33001', 'Volunteer', 'Active'),
(5, 'Rohan Kulkarni (Logistics Volunteer)', 'volunteer_rohan', '25a21eab5feca60534fc732ff65e27984b61e43d0c7a4614b9710cd01456c37a', '+91-98201-33002', 'Volunteer', 'Active');

-- ----------------------------------------------------------------------------
-- 2. Insert Disaster Incidents
-- ----------------------------------------------------------------------------
INSERT INTO disasters (disaster_id, title, disaster_type, description, location, severity, people_affected, status, reported_at) VALUES
(1, 'Godavari Basin Flash Flood', 'Flood', 'Catastrophic flash flooding following heavy torrential monsoon rains. 3 residential sectors inundated.', 'Sector 4 & 5, Nashik River Basin, Maharashtra', 'Critical', 450, 'Response in Progress', NOW() - INTERVAL 12 HOUR),
(2, 'Andheri Industrial Estate Commercial Fire', 'Fire', 'Multi-alarm industrial structure fire with heavy toxic smoke spreading to adjacent apartment blocks.', 'MIDC Phase 2, Andheri East, Mumbai', 'High', 120, 'Response in Progress', NOW() - INTERVAL 6 HOUR),
(3, 'Konkan Coastal Cyclone & Storm Surge', 'Cyclone', 'Severe cyclonic storm approaching coastal shoreline with storm surge up to 4 meters anticipated.', 'Ratnagiri Coastal District, Maharashtra', 'Critical', 1200, 'Reported', NOW() - INTERVAL 3 HOUR),
(4, 'Western Ghats Foothills Landslide', 'Landslide', 'Sudden landslide blocking Pune-Satara Highway and threatening 15 rural hillside residences.', 'Km 45, Sahyadri Ghat Section', 'Medium', 35, 'Verified', NOW() - INTERVAL 1 DAY),
(5, 'Kutch Suburban Seismic Tremor', 'Earthquake', 'Magnitude 5.2 seismic tremor causing structural cracks in community hospital and local schools.', 'Bhuj North Suburb, Gujarat', 'Low', 15, 'Resolved', NOW() - INTERVAL 3 DAY);

-- ----------------------------------------------------------------------------
-- 3. Insert Rescue Teams
-- ----------------------------------------------------------------------------
INSERT INTO rescue_teams (team_id, team_name, team_leader, contact_number, team_size, skills, equipment, availability) VALUES
(1, 'NDRF 5th Bn Aquatic Taskforce', 'Insp. Vikram Rathore', '+91-98201-22001', 12, 'Flood Rescue, Swiftwater Navigation, Boat Operation, CPR', '4 Inflatable Rafts, 30 Life Jackets, 2 Outboard Motors, Medical Kits', 'Busy'),
(2, 'Agni Hazmat & Fire Brigade', 'Capt. Suresh Verma', '+91-98201-22010', 16, 'Structural Firefighting, Smoke Extraction, Hazmat Containment, Search & Rescue', '2 Fire Trucks, Breathing Apparatus, Thermal Cameras, Hydraulic Cutters', 'Busy'),
(3, 'Garuda Mountain & Urban SAR', 'Cmdr. Arjun Nair', '+91-98201-22002', 10, 'Canine Search, Trench Rescue, Drone Reconnaissance, Heavy Lifting', '2 Search Drones, Acoustic Listening Devices, Winches, Hydraulic Jacks', 'Available'),
(4, 'Sanjeevani Emergency Medical Squad', 'Dr. Meera Kulkarni', '+91-98201-22030', 8, 'Trauma Triage, Advanced Life Support, Mobile Surgical Care, Field First Aid', '2 Mobile Ambulances, Defibrillators, Oxygen Concentrators, Trauma Bags', 'Available'),
(5, 'Sankat Mochan Rapid Evacuation Corps', 'Sub-Insp. Karthik Reddy', '+91-98201-22040', 14, 'Mass Evacuation, Shoreline Transport, Traffic Management, Crowd Control', '3 All-Terrain Troop Transports, Megaphones, High-Water Ford Vehicles', 'Available');

-- ----------------------------------------------------------------------------
-- 4. Insert Rescue Team Assignments
-- ----------------------------------------------------------------------------
INSERT INTO assignments (assignment_id, disaster_id, team_id, assigned_by, assigned_at, assignment_status) VALUES
(1, 1, 1, 1, NOW() - INTERVAL 10 HOUR, 'Active'),
(2, 2, 2, 1, NOW() - INTERVAL 5 HOUR, 'Active');

-- ----------------------------------------------------------------------------
-- 5. Insert Victims
-- ----------------------------------------------------------------------------
INSERT INTO victims (victim_id, disaster_id, full_name, age, contact_number, group_size, location, assistance_required, medical_status) VALUES
(1, 1, 'Ramesh Patil', 42, '+91-98201-44001', 4, 'Terrace of House 42, Sector 4, Nashik', 'Rooftop evacuation needed; water rising fast', 'Hypothermia symptoms'),
(2, 1, 'Savita Deshpande', 68, '+91-98201-44002', 2, 'Flat 2B, Shanti Niketan Society', 'Wheelchair-bound senior citizen needing transport', 'Diabetic, needs insulin & dry shelter'),
(3, 2, 'Imran Shaikh', 35, '+91-98201-44003', 1, '3rd Floor Balcony, MIDC Commercial Hub', 'Smoke inhalation, trapped by stairwell flames', 'Acute Respiratory Distress'),
(4, 3, 'Priya Sharma', 29, '+91-98201-44004', 5, 'Koliwada Pier 3, Ratnagiri Coast', 'Early evacuation shelter for family with 2 toddlers', 'Normal'),
(5, 4, 'Mahesh Jadhav', 55, '+91-98201-44005', 3, 'Km 46 Hilltop Hamlet, Sahyadri Ghat', 'Isolated by debris flow, power cut, road blocked', 'Minor abrasions');

-- ----------------------------------------------------------------------------
-- 6. Insert Help Requests
-- ----------------------------------------------------------------------------
INSERT INTO help_requests (request_id, victim_id, disaster_id, request_type, priority, description, status, assigned_team_id, created_at) VALUES
(1, 1, 1, 'Rescue assistance', 'Critical', 'Water reached 2nd floor ceiling; family of 4 stranded on sloping corrugated roof.', 'In Progress', 1, NOW() - INTERVAL 9 HOUR),
(2, 2, 1, 'Medical assistance', 'High', 'Elderly diabetic lady needs immediate insulin dose and dry transfer.', 'Assigned', 1, NOW() - INTERVAL 8 HOUR),
(3, 3, 2, 'Evacuation', 'Critical', 'Individual stranded on balcony due to burning stairwell; heavy black toxic smoke.', 'In Progress', 2, NOW() - INTERVAL 4 HOUR),
(4, 4, 3, 'Shelter', 'High', 'Coastal family needs early transport to inland concrete shelter ahead of storm surge.', 'Pending', NULL, NOW() - INTERVAL 2 HOUR),
(5, 5, 4, 'Food and water', 'Medium', 'Debris road cut-off; family requires 48-hour rations and potable water supply.', 'Pending', NULL, NOW() - INTERVAL 18 HOUR);

-- ----------------------------------------------------------------------------
-- 7. Insert Relief Resources
-- ----------------------------------------------------------------------------
INSERT INTO resources (resource_id, resource_name, category, quantity, unit, storage_location, minimum_stock) VALUES
(1, 'Ready-to-Eat Emergency Meal Rations', 'Food', 2500, 'Packets', 'Central Disaster Logistics Depot - Warehouse A', 500),
(2, 'Purified Drinking Water (1L Bottles)', 'Water', 4800, 'Bottles', 'Central Disaster Logistics Depot - Warehouse B', 1000),
(3, 'Comprehensive First Aid Trauma Kits', 'Medical', 120, 'Kits', 'Red Cross Medical Station - Bay 1', 30),
(4, 'Broad-Spectrum Antibiotics & Antiseptics', 'Medical', 45, 'Boxes', 'Red Cross Medical Station - Bay 2', 50), -- LOW STOCK WARNING
(5, 'Thermal Emergency Blankets', 'Shelter Supplies', 850, 'Pieces', 'Civil Defense Armory - Sector North', 200),
(6, 'High-Grade Rescue Life Jackets', 'Rescue Equipment', 25, 'Units', 'Port Authority Maritime Store', 50), -- LOW STOCK WARNING
(7, 'Heavy-Duty Inflatable Rescue Dinghies', 'Rescue Equipment', 6, 'Boats', 'Coast Guard Boathouse Pier 1', 4),
(8, 'Family Temporary Relief Tents (6-person)', 'Shelter Supplies', 180, 'Tents', 'Civil Defense Armory - Sector South', 40),
(9, 'Assorted Emergency Weather Clothing Kits', 'Clothing', 620, 'Sets', 'Community Relief Center Annex', 150);

-- ----------------------------------------------------------------------------
-- 8. Insert Resource Distributions
-- ----------------------------------------------------------------------------
INSERT INTO resource_distributions (distribution_id, resource_id, disaster_id, quantity_distributed, distributed_by, distribution_date, notes) VALUES
(1, 1, 1, 350, 1, NOW() - INTERVAL 8 HOUR, 'Initial ration delivery to Sector 4 flood relief staging point'),
(2, 2, 1, 600, 1, NOW() - INTERVAL 8 HOUR, 'Drinking water bottles dispatched via Zodiac rafts'),
(3, 3, 2, 25, 1, NOW() - INTERVAL 4 HOUR, 'Trauma kits dispatched to on-scene triage tent at Downtown fire'),
(4, 5, 1, 150, 1, NOW() - INTERVAL 7 HOUR, 'Thermal blankets provided to flood victims rescued from rooftop');

-- ----------------------------------------------------------------------------
-- 9. Insert Shelters
-- ----------------------------------------------------------------------------
INSERT INTO shelters (shelter_id, shelter_name, location, total_capacity, current_occupancy, contact_number, status) VALUES
(1, 'Shivaji Nagar Community Hall', '100 Station Road, Nashik', 300, 85, '+91-98201-77001', 'Open'),
(2, 'Andheri Sports Complex Arena', '450 Veera Desai Road, Mumbai', 600, 240, '+91-98201-77002', 'Open'),
(3, 'Sahyadri Vidyalaya School Gym', '1200 Tilak Road, Pune', 200, 195, '+91-98201-77003', 'Open'),
(4, 'Ratnagiri Port Terminal Hall', 'Jetty Road, Ratnagiri Coast', 150, 150, '+91-98201-77004', 'Full');

-- ----------------------------------------------------------------------------
-- 10. Insert Shelter Registrations
-- ----------------------------------------------------------------------------
INSERT INTO shelter_registrations (registration_id, shelter_id, victim_id, people_count, check_in_time, status) VALUES
(1, 1, 2, 2, NOW() - INTERVAL 6 HOUR, 'Active'),
(2, 2, 4, 5, NOW() - INTERVAL 1 HOUR, 'Active');

-- ----------------------------------------------------------------------------
-- 11. Insert Volunteers
-- ----------------------------------------------------------------------------
INSERT INTO volunteers (volunteer_id, user_id, skills, availability, assigned_task) VALUES
(1, 4, 'Registered Nurse, Triage Nursing, Wound Dressing', 'Assigned', 'Managing medical triage desk at Civic Memorial Center'),
(2, 5, 'Heavy Vehicle Driving, Forklift Certified, Inventory Tracking', 'Available', 'Standby for logistics truck dispatch');

-- ----------------------------------------------------------------------------
-- 12. Insert Audit Logs
-- ----------------------------------------------------------------------------
INSERT INTO audit_logs (log_id, user_id, action, entity_type, entity_id, action_timestamp, details) VALUES
(1, 1, 'USER_LOGIN', 'User', 1, NOW() - INTERVAL 12 HOUR, 'Administrator logged in from headquarters terminal'),
(2, 1, 'CREATE_DISASTER', 'Disaster', 1, NOW() - INTERVAL 12 HOUR, 'Registered new Critical Flood disaster at River Valley'),
(3, 1, 'ASSIGN_TEAM', 'Assignment', 1, NOW() - INTERVAL 10 HOUR, 'Allocated Alpha Aquatic Taskforce to River Valley Flood'),
(4, 1, 'DISTRIBUTE_RESOURCE', 'ResourceDistribution', 1, NOW() - INTERVAL 8 HOUR, 'Distributed 350 food packets to River Valley Flood');
