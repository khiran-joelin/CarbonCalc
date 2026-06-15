-- ============================================================
--  DUMMY DATA — CarbonTracker
-- ============================================================

-- ============================================================
--  USERS
--  BCrypt hash of 'password123'
-- ============================================================

INSERT INTO users (name, email, password, created_at, role, active) VALUES
  ('Deepika Vishwakarma',    'deepika@example.com',   '$2a$10$7EqJtq98hPqEX7fNZaFWoOa1GlKUCGKFfbFGkBvORCr7xU5HGqOHi', NOW() - INTERVAL '60 days', 'ADMIN', TRUE),
  ('Priya Mehta',   'priya@example.com',   '$2a$10$7EqJtq98hPqEX7fNZaFWoOa1GlKUCGKFfbFGkBvORCr7xU5HGqOHi', NOW() - INTERVAL '45 days', 'USER',  TRUE),
  ('Rohan Verma',   'rohan@example.com',   '$2a$10$7EqJtq98hPqEX7fNZaFWoOa1GlKUCGKFfbFGkBvORCr7xU5HGqOHi', NOW() - INTERVAL '30 days', 'USER',  TRUE),
  ('Sneha Patel',   'sneha@example.com',   '$2a$10$7EqJtq98hPqEX7fNZaFWoOa1GlKUCGKFfbFGkBvORCr7xU5HGqOHi', NOW() - INTERVAL '20 days', 'USER',  TRUE),
  ('Karan Joshi',   'karan@example.com',   '$2a$10$7EqJtq98hPqEX7fNZaFWoOa1GlKUCGKFfbFGkBvORCr7xU5HGqOHi', NOW() - INTERVAL '10 days', 'USER',  TRUE);

-- ============================================================
--  AUTH TOKENS
-- ============================================================

INSERT INTO auth_tokens (refresh_token, expires_at, user_id) VALUES
  ('token-aarav-001',  NOW() + INTERVAL '7 days', 1),
  ('token-priya-001',  NOW() + INTERVAL '7 days', 2),
  ('token-rohan-001',  NOW() + INTERVAL '7 days', 3),
  ('token-sneha-001',  NOW() + INTERVAL '7 days', 4),
  ('token-karan-001',  NOW() + INTERVAL '7 days', 5);

-- ============================================================
--  BADGE TEMPLATES
-- ============================================================

INSERT INTO badge_templates (name, code, description, condition_text, icon, active, created_at, updated_at, created_by) VALUES
  ('First Log',       'FIRST_LOG',       'Awarded for logging your first carbon entry',        'Log your very first carbon entry',             '🌱', TRUE, NOW(), NOW(), 'system'),
  ('Week Warrior',    'WEEK_WARRIOR',    'Awarded for logging every day for 7 days',           'Log carbon data 7 days in a row',              '🔥', TRUE, NOW(), NOW(), 'system'),
  ('Goal Getter',     'GOAL_GETTER',     'Awarded for completing your first goal',             'Complete at least one reduction goal',         '🎯', TRUE, NOW(), NOW(), 'system'),
  ('Green Shopper',   'GREEN_SHOPPER',   'Awarded for making your first marketplace purchase', 'Purchase any item from the marketplace',       '🛒', TRUE, NOW(), NOW(), 'system'),
  ('Eco Starter',     'ECO_STARTER',     'Awarded for completing the lifestyle survey',        'Submit the lifestyle survey at least once',    '🌍', TRUE, NOW(), NOW(), 'system'),
  ('Top Reducer',     'TOP_REDUCER',     'Awarded for reaching the top 3 on the leaderboard', 'Appear in top 3 of weekly leaderboard',        '🏆', TRUE, NOW(), NOW(), 'system'),
  ('Survey Master',   'SURVEY_MASTER',   'Awarded for submitting 5 surveys',                  'Submit the lifestyle survey 5 or more times',  '📋', TRUE, NOW(), NOW(), 'system'),
  ('Carbon Crusher',  'CARBON_CRUSHER',  'Awarded for reducing total emission below 5 kg/day','Keep total daily emission below 5 kg for a week','💪', TRUE, NOW(), NOW(), 'system');

-- ============================================================
--  BADGES  (awarded to users)
-- ============================================================

INSERT INTO badges (user_id, badge_name, description, awarded_at) VALUES
  (1, 'First Log',      'Logged first carbon entry',              NOW() - INTERVAL '59 days'),
  (1, 'Week Warrior',   'Logged every day for 7 days',            NOW() - INTERVAL '52 days'),
  (1, 'Top Reducer',    'Reached top 3 on the leaderboard',       NOW() - INTERVAL '40 days'),
  (2, 'First Log',      'Logged first carbon entry',              NOW() - INTERVAL '44 days'),
  (2, 'Eco Starter',    'Completed the lifestyle survey',         NOW() - INTERVAL '43 days'),
  (2, 'Goal Getter',    'Completed first reduction goal',         NOW() - INTERVAL '30 days'),
  (3, 'First Log',      'Logged first carbon entry',              NOW() - INTERVAL '29 days'),
  (3, 'Green Shopper',  'Made first marketplace purchase',        NOW() - INTERVAL '20 days'),
  (4, 'First Log',      'Logged first carbon entry',              NOW() - INTERVAL '19 days'),
  (4, 'Eco Starter',    'Completed the lifestyle survey',         NOW() - INTERVAL '18 days'),
  (5, 'First Log',      'Logged first carbon entry',              NOW() - INTERVAL '9 days');

-- ============================================================
--  GOALS
-- ============================================================

INSERT INTO goals (user_id, goal_title, category, reduction_target, timeframe, description, target_emission, current_emission, progress_percentage, status, start_date, end_date, created_at) VALUES
  (1, 'Cut Car Emissions',        'Transport', 30, 'Next 30 days', 'Switch to public transport thrice a week',  8.00,  5.50,  68.75, 'ACTIVE',    CURRENT_DATE - 20, CURRENT_DATE + 10, NOW() - INTERVAL '20 days'),
  (1, 'Reduce Meat Intake',       'Food',      20, 'Next 30 days', 'Go vegetarian at least 4 days a week',     6.00,  6.00, 100.00, 'COMPLETED', CURRENT_DATE - 40, CURRENT_DATE - 10, NOW() - INTERVAL '40 days'),
  (2, 'Lower Electricity Usage',  'Energy',    25, 'Next 30 days', 'Turn off appliances when not in use',      5.00,  2.50,  50.00, 'ACTIVE',    CURRENT_DATE - 15, CURRENT_DATE + 15, NOW() - INTERVAL '15 days'),
  (2, 'Walk More',                'Transport', 40, 'Next 7 days',  'Walk instead of driving for short trips',  3.00,  3.00, 100.00, 'COMPLETED', CURRENT_DATE - 30, CURRENT_DATE - 23, NOW() - INTERVAL '30 days'),
  (3, 'Go Solar',                 'Energy',    50, 'Next 30 days', 'Use renewable energy sources',             4.00,  1.00,  25.00, 'ACTIVE',    CURRENT_DATE - 10, CURRENT_DATE + 20, NOW() - INTERVAL '10 days'),
  (4, 'Vegan Week',               'Food',      35, 'Next 7 days',  'Go fully vegan for one week',              3.50,  0.00,   0.00, 'ACTIVE',    CURRENT_DATE -  5, CURRENT_DATE +  2, NOW() - INTERVAL '5 days'),
  (5, 'Cycle to Work',            'Transport', 60, 'Next 30 days', 'Cycle to work every day this month',       2.00,  0.50,  25.00, 'ACTIVE',    CURRENT_DATE -  3, CURRENT_DATE + 27, NOW() - INTERVAL '3 days');

-- ============================================================
--  CARBON LOGS  (last 14 days per active user)
-- ============================================================

INSERT INTO carbon_logs (user_id, date, transport_emission, food_emission, energy_emission, total_emission, transport_mode, distance_per_day, fuel_type, diet_type, meals_per_day, eating_out_frequency, monthly_electricity, renewable) VALUES
  -- Aarav (user 1)
  (1, CURRENT_DATE -  1,  2.50, 1.80, 1.20,  5.50, 'PUBLIC',  12.0, NULL,     'VEG',     3, 'RARELY',  180.0, FALSE),
  (1, CURRENT_DATE -  2,  3.00, 2.10, 1.50,  6.60, 'CAR',     18.0, 'PETROL', 'VEG',     3, 'WEEKLY',  180.0, FALSE),
  (1, CURRENT_DATE -  3,  1.00, 1.50, 1.10,  3.60, 'BIKE',     5.0, NULL,     'VEG',     3, 'RARELY',  180.0, FALSE),
  (1, CURRENT_DATE -  4,  2.80, 2.00, 1.30,  6.10, 'CAR',     20.0, 'PETROL', 'NON_VEG', 3, 'WEEKLY',  180.0, FALSE),
  (1, CURRENT_DATE -  5,  0.00, 1.60, 1.00,  2.60, 'WFH',      0.0, NULL,     'VEG',     3, 'RARELY',  180.0, TRUE),
  (1, CURRENT_DATE -  6,  2.50, 1.80, 1.20,  5.50, 'PUBLIC',  12.0, NULL,     'VEG',     3, 'RARELY',  180.0, FALSE),
  (1, CURRENT_DATE -  7,  3.20, 2.40, 1.60,  7.20, 'CAR',     22.0, 'DIESEL', 'NON_VEG', 3, 'OFTEN',   180.0, FALSE),
  -- Priya (user 2)
  (2, CURRENT_DATE -  1,  1.20, 1.30, 0.80,  3.30, 'BIKE',     8.0, NULL,     'VEG',     3, 'RARELY',  120.0, TRUE),
  (2, CURRENT_DATE -  2,  0.00, 1.20, 0.70,  1.90, 'WFH',      0.0, NULL,     'VEGAN',   3, 'RARELY',  120.0, TRUE),
  (2, CURRENT_DATE -  3,  1.50, 1.40, 0.90,  3.80, 'PUBLIC',  10.0, NULL,     'VEG',     3, 'WEEKLY',  120.0, TRUE),
  (2, CURRENT_DATE -  4,  1.20, 1.30, 0.80,  3.30, 'BIKE',     8.0, NULL,     'VEGAN',   3, 'RARELY',  120.0, TRUE),
  (2, CURRENT_DATE -  5,  0.00, 1.10, 0.70,  1.80, 'WFH',      0.0, NULL,     'VEGAN',   3, 'RARELY',  120.0, TRUE),
  -- Rohan (user 3)
  (3, CURRENT_DATE -  1,  4.50, 3.20, 2.10,  9.80, 'CAR',     30.0, 'PETROL', 'NON_VEG', 3, 'DAILY',   250.0, FALSE),
  (3, CURRENT_DATE -  2,  4.20, 3.00, 2.00,  9.20, 'CAR',     28.0, 'PETROL', 'NON_VEG', 3, 'OFTEN',   250.0, FALSE),
  (3, CURRENT_DATE -  3,  3.80, 2.80, 1.90,  8.50, 'CAR',     25.0, 'DIESEL', 'NON_VEG', 3, 'OFTEN',   250.0, FALSE),
  -- Sneha (user 4)
  (4, CURRENT_DATE -  1,  1.00, 1.00, 0.60,  2.60, 'PUBLIC',   9.0, NULL,     'VEGAN',   2, 'RARELY',   90.0, TRUE),
  (4, CURRENT_DATE -  2,  0.50, 0.90, 0.50,  1.90, 'BIKE',     5.0, NULL,     'VEGAN',   2, 'RARELY',   90.0, TRUE),
  (4, CURRENT_DATE -  3,  1.00, 1.00, 0.60,  2.60, 'PUBLIC',   9.0, NULL,     'VEG',     2, 'RARELY',   90.0, TRUE),
  -- Karan (user 5)
  (5, CURRENT_DATE -  1,  2.00, 2.50, 1.50,  6.00, 'CAR',     15.0, 'PETROL', 'NON_VEG', 3, 'WEEKLY',  200.0, FALSE),
  (5, CURRENT_DATE -  2,  0.80, 2.20, 1.30,  4.30, 'BIKE',     8.0, NULL,     'VEG',     3, 'RARELY',  200.0, FALSE);

-- ============================================================
--  SURVEYS
-- ============================================================

INSERT INTO surveys (user_id, transport_mode, diet_type, energy_usage, frequency, created_at) VALUES
  (1, 'PUBLIC',  'VEG',     180.0, '{"eating_out":"RARELY","logging":"DAILY"}',   NOW() - INTERVAL '59 days'),
  (2, 'BIKE',    'VEGAN',   120.0, '{"eating_out":"RARELY","logging":"WEEKLY"}',  NOW() - INTERVAL '44 days'),
  (2, 'WFH',     'VEGAN',   110.0, '{"eating_out":"RARELY","logging":"DAILY"}',   NOW() - INTERVAL '20 days'),
  (3, 'CAR',     'NON_VEG', 250.0, '{"eating_out":"DAILY","logging":"RARELY"}',   NOW() - INTERVAL '29 days'),
  (4, 'PUBLIC',  'VEGAN',    90.0, '{"eating_out":"RARELY","logging":"WEEKLY"}',  NOW() - INTERVAL '19 days'),
  (5, 'CAR',     'NON_VEG', 200.0, '{"eating_out":"WEEKLY","logging":"WEEKLY"}',  NOW() - INTERVAL '9 days');

-- ============================================================
--  MARKETPLACE ITEMS
-- ============================================================

INSERT INTO marketplace_items (item_name, item_type, price, description, carbon_offset_value, rating, badge, impact_progress_percent, price_unit, header_icon, banner_key, created_at, updated_at, created_by) VALUES
  ('Solar Panel Kit',          'renewable-energy',    15000.00, 'Home solar starter kit — reduce grid dependency by 60%',      500.00, 4.9, 'popular', 85, 'unit',  '☀️', 'renewable-energy',    NOW(), NOW(), 'admin'),
  ('Carbon Offset Certificate','carbon-offset',        2500.00, 'Offset 1 tonne of CO₂ via verified reforestation projects',   1000.00, 4.8, 'popular', 90, 'unit',  '🌳', 'carbon-offset',       NOW(), NOW(), 'admin'),
  ('Electric Cycle',           'sustainable-living',   8000.00, 'Zero-emission daily commute solution',                         200.00, 4.7, NULL,      60, 'unit',  '🚲', 'sustainable-living',  NOW(), NOW(), 'admin'),
  ('LED Bulb Pack (10)',        'sustainable-living',    499.00, 'Switch to energy-efficient LED lighting at home',              20.00, 4.5, 'new',     40, 'pack',  '💡', 'sustainable-living',  NOW(), NOW(), 'admin'),
  ('Bamboo Cutlery Set',        'environmental',         299.00, 'Replace single-use plastic with sustainable bamboo',           10.00, 4.6, NULL,      30, 'set',   '🍴', 'environmental',       NOW(), NOW(), 'admin'),
  ('Wind Energy Subscription',  'renewable-energy',    1200.00, 'Monthly subscription to wind-powered electricity grid',       300.00, 4.7, 'limited', 70, 'month', '💨', 'renewable-energy',    NOW(), NOW(), 'admin'),
  ('Compost Bin Kit',           'environmental',         650.00, 'Convert food waste into fertiliser at home',                   15.00, 4.4, 'new',     35, 'unit',  '♻️', 'environmental',       NOW(), NOW(), 'admin'),
  ('Tree Plantation Drive',     'carbon-offset',         500.00, 'Plant 10 trees in your name via partnered NGOs',              100.00, 4.9, 'popular', 95, 'drive', '🌿', 'carbon-offset',       NOW(), NOW(), 'admin');

-- ============================================================
--  TRANSACTIONS
-- ============================================================

INSERT INTO transactions (user_id, marketplace_item_id, amount, carbon_offset, status, created_at) VALUES
  (1, 2,  2500.00, 1000.00, 'SUCCESS', NOW() - INTERVAL '50 days'),
  (1, 1, 15000.00,  500.00, 'SUCCESS', NOW() - INTERVAL '35 days'),
  (2, 4,   499.00,   20.00, 'SUCCESS', NOW() - INTERVAL '30 days'),
  (2, 5,   299.00,   10.00, 'SUCCESS', NOW() - INTERVAL '25 days'),
  (3, 3,  8000.00,  200.00, 'SUCCESS', NOW() - INTERVAL '18 days'),
  (3, 7,   650.00,   15.00, 'SUCCESS', NOW() - INTERVAL '10 days'),
  (4, 8,   500.00,  100.00, 'SUCCESS', NOW() - INTERVAL '12 days'),
  (4, 6,  1200.00,  300.00, 'SUCCESS', NOW() - INTERVAL '8 days'),
  (5, 2,  2500.00, 1000.00, 'SUCCESS', NOW() - INTERVAL '5 days'),
  (5, 4,   499.00,   20.00, 'SUCCESS', NOW() - INTERVAL '3 days');

-- ============================================================
--  NOTIFICATIONS
-- ============================================================

INSERT INTO notifications (user_id, title, message, type, is_read, hidden_for_user, created_at, updated_at, admin_name) VALUES
  (1, 'Welcome to CarbonTracker!',   'Start logging your daily activities to track your carbon footprint.',     'EMISSION',    TRUE,  FALSE, NOW() - INTERVAL '60 days', NOW() - INTERVAL '60 days', NULL),
  (1, 'Badge Earned 🏆',             'Congratulations! You earned the "Week Warrior" badge.',                   'BADGE',       TRUE,  FALSE, NOW() - INTERVAL '52 days', NOW() - INTERVAL '52 days', NULL),
  (1, 'Goal Completed! 🎯',          'You successfully completed your "Reduce Meat Intake" goal.',              'GOAL',        TRUE,  FALSE, NOW() - INTERVAL '10 days', NOW() - INTERVAL '10 days', NULL),
  (2, 'Welcome to CarbonTracker!',   'Start logging your daily activities to track your carbon footprint.',     'EMISSION',    TRUE,  FALSE, NOW() - INTERVAL '45 days', NOW() - INTERVAL '45 days', NULL),
  (2, 'Goal Progress Update 📈',     'You are 50% towards your "Lower Electricity Usage" goal. Keep it up!',   'GOAL',        FALSE, FALSE, NOW() - INTERVAL '5 days',  NOW() - INTERVAL '5 days',  NULL),
  (3, 'High Emission Alert ⚠️',      'Your emissions today are above your weekly average. Try using public transport.', 'EMISSION', FALSE, FALSE, NOW() - INTERVAL '1 days', NOW() - INTERVAL '1 days', NULL),
  (4, 'Badge Earned 🌍',             'You earned the "Eco Starter" badge for completing the lifestyle survey.','BADGE',       FALSE, FALSE, NOW() - INTERVAL '18 days', NOW() - INTERVAL '18 days', NULL),
  (5, 'Welcome to CarbonTracker!',   'Start logging your daily activities to track your carbon footprint.',     'EMISSION',    FALSE, FALSE, NOW() - INTERVAL '10 days', NOW() - INTERVAL '10 days', NULL),
  (NULL, 'Platform Maintenance 🔧',  'Scheduled maintenance on Sunday 2 AM–4 AM. The app may be unavailable.', 'EMISSION',    FALSE, FALSE, NOW() - INTERVAL '3 days',  NOW() - INTERVAL '3 days',  'Aarav Shah');

-- ============================================================
--  ADMIN AUDIT LOGS
-- ============================================================

INSERT INTO admin_audit_logs (created_at, admin_user_id, admin_name, admin_email, action, details, ip_address) VALUES
  (NOW() - INTERVAL '55 days', 1, 'Aarav Shah', 'aarav@example.com', 'USER_CREATED',       'Created user account for priya@example.com',             '192.168.1.10'),
  (NOW() - INTERVAL '45 days', 1, 'Aarav Shah', 'aarav@example.com', 'BADGE_AWARDED',      'Manually awarded ECO_STARTER badge to user ID 2',        '192.168.1.10'),
  (NOW() - INTERVAL '30 days', 1, 'Aarav Shah', 'aarav@example.com', 'MARKETPLACE_ADDED',  'Added marketplace item: Solar Panel Kit (ID 1)',          '192.168.1.10'),
  (NOW() - INTERVAL '20 days', 1, 'Aarav Shah', 'aarav@example.com', 'NOTIFICATION_SENT',  'Broadcast maintenance notification to all users',         '192.168.1.10'),
  (NOW() - INTERVAL '10 days', 1, 'Aarav Shah', 'aarav@example.com', 'USER_DEACTIVATED',   'Attempted deactivation of test account (rolled back)',    '192.168.1.10'),
  (NOW() -  INTERVAL '5 days', 1, 'Aarav Shah', 'aarav@example.com', 'MARKETPLACE_UPDATED','Updated price of Wind Energy Subscription (ID 6)',        '192.168.1.10');

-- ============================================================
--  WEEKLY LEADERBOARD SNAPSHOTS
-- ============================================================

INSERT INTO weekly_leaderboard (week_start, week_end, user_id, user_name, rank_position, emission_reduction, goals_completed, badges_earned, score, created_at) VALUES
  -- Week 2 weeks ago
  (CURRENT_DATE - 14, CURRENT_DATE - 8, 2, 'Priya Mehta',  1, 42.5, 1, 2, 98.5, NOW() - INTERVAL '7 days'),
  (CURRENT_DATE - 14, CURRENT_DATE - 8, 4, 'Sneha Patel',  2, 38.0, 0, 1, 82.0, NOW() - INTERVAL '7 days'),
  (CURRENT_DATE - 14, CURRENT_DATE - 8, 1, 'Aarav Shah',   3, 30.0, 1, 1, 74.0, NOW() - INTERVAL '7 days'),
  (CURRENT_DATE - 14, CURRENT_DATE - 8, 5, 'Karan Joshi',  4, 22.0, 0, 0, 55.0, NOW() - INTERVAL '7 days'),
  (CURRENT_DATE - 14, CURRENT_DATE - 8, 3, 'Rohan Verma',  5, 10.0, 0, 1, 38.0, NOW() - INTERVAL '7 days'),
  -- Current week
  (CURRENT_DATE - 7,  CURRENT_DATE,     4, 'Sneha Patel',  1, 50.0, 1, 1, 105.0, NOW()),
  (CURRENT_DATE - 7,  CURRENT_DATE,     2, 'Priya Mehta',  2, 45.0, 0, 1,  95.0, NOW()),
  (CURRENT_DATE - 7,  CURRENT_DATE,     1, 'Aarav Shah',   3, 35.0, 1, 0,  78.0, NOW()),
  (CURRENT_DATE - 7,  CURRENT_DATE,     5, 'Karan Joshi',  4, 20.0, 0, 0,  48.0, NOW()),
  (CURRENT_DATE - 7,  CURRENT_DATE,     3, 'Rohan Verma',  5,  8.0, 0, 0,  28.0, NOW());