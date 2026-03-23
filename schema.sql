-- Run this in Neon SQL Editor to create the tables

CREATE TABLE IF NOT EXISTS apps (
  id SERIAL PRIMARY KEY,
  app_name VARCHAR(255) NOT NULL,
  app_type VARCHAR(100) DEFAULT 'Web App',
  tech_stack TEXT DEFAULT '',
  environment VARCHAR(100) DEFAULT 'Development',
  deployment_url TEXT DEFAULT '',
  server_cloud VARCHAR(255) DEFAULT '',
  database_used VARCHAR(255) DEFAULT '',
  app_owner VARCHAR(255) DEFAULT '',
  status VARCHAR(100) DEFAULT 'In Progress',
  notes TEXT DEFAULT '',
  version VARCHAR(50) DEFAULT '',
  repo TEXT DEFAULT '',
  ci_cd VARCHAR(255) DEFAULT '',
  last_updated DATE DEFAULT CURRENT_DATE,
  created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS change_log (
  id SERIAL PRIMARY KEY,
  change_date DATE NOT NULL DEFAULT CURRENT_DATE,
  app_name VARCHAR(255) NOT NULL,
  change_type VARCHAR(100) DEFAULT 'Deployment',
  from_version VARCHAR(50) DEFAULT '',
  to_version VARCHAR(50) DEFAULT '',
  environment VARCHAR(100) DEFAULT 'Production',
  changed_by VARCHAR(255) DEFAULT '',
  approved_by VARCHAR(255) DEFAULT '',
  description TEXT DEFAULT '',
  rollback BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Seed initial data from your Excel

INSERT INTO apps (id, app_name, app_type, tech_stack, environment, deployment_url, server_cloud, database_used, app_owner, status, notes) VALUES
(1, 'Bess App', 'Mobile App', 'Backend-Fast API. Frontend-Expo+React Native', 'Development', 'apk file', 'AWS EC2', 'PostgreSQL', 'Priyank Rajput and Tarun', 'Testing', 'Bess app to manage and tracking of bess'),
(2, 'Marketing Data Store Website', 'Web App', 'Backend-Node js, Frontend-nextjs', 'Production', 'https://ornate-marketing-app-web.vercel.app/dashboard', 'Vercel/AWS', 'PostgreSQL', 'Priyank Rajput', 'Live', 'to store all dashboard data'),
(3, 'Marketing Unityess Website', 'Web App', 'Backend-Express nodejs, Frontend-nextjs, vite', 'Production', 'https://marketing-web-zeta.vercel.app/', 'Vercel', 'Static Website', 'Tarun', 'Live', 'Unityess static marketing website'),
(4, 'Inverter App', 'Mobile App', 'Backend-Django, Frontend-Expo', 'Production', 'apk file', 'Vercel/AWS', 'PostgreSQL', 'Priyank and Tarun', 'Live', 'Inverter field testing app for testing the app on field'),
(5, 'Fateh Sir Compliance Portal', 'Web App', 'Backend-Fast API, Frontend-nextjs', 'Development', '', 'Development', 'PostgreSQL', 'Priyank and Anustha', 'Testing', 'Compliance portal dashboard to show data'),
(6, 'BESS Sizing + Solar + BD Workflow', 'Web App', 'React + Node.js', 'Development', 'https://unityess-bess-portal.vercel.app/bd', 'Vercel', 'PostgreSQL', 'Anushtha', 'Live', 'Bess sizing and solar EPC (configuration) and BD workflow'),
(7, 'Procurement Portal', 'Web App', 'React + Node.js', 'Development', 'https://frontend-inky-delta-91.vercel.app/director', 'Vercel and Fly.io', 'PostgreSQL', 'Anushtha', 'Live', 'Procurement tracking end-to-end'),
(8, 'Kusum Sales Intel', 'Web App', '', 'Development', 'https://anushthashalin.github.io/kusum-dashboard/', 'GitHub + Vercel', 'PostgreSQL', 'Anushtha', 'Live', 'Sales Lead for Sanjay Sir'),
(9, 'Strategy Portal', 'Web App', 'React + Node.js', 'Planning', '', 'Vercel and Fly.io', 'PostgreSQL', 'Anushtha', 'In Progress', ''),
(10, 'Proposal Portal', 'Web App', 'HTML/Scripts', 'Production', 'https://kedarb1234.github.io/Unity-ESS/UnityESS_Proposal_Suite.html', 'GDrive', 'No DB', 'Kedar', 'Live', 'Generate proposal and NDA document'),
(11, 'Document Fetcher', 'Web App', 'HTML/Scripts', 'Production', 'https://kedarb1234.github.io/Unity-ESS/fetcher.html', 'GDrive', 'No DB', 'Kedar', 'Live', 'Document fetcher use for fetch document'),
(12, 'PriceList 26-27', 'Web App', 'HTML/Scripts', 'Production', '', 'GDrive', 'No DB', 'Kedar', 'Live', ''),
(13, 'Certification Portal', 'Web App', 'HTML/Scripts', 'Development', '', '', '', '', 'In Progress', '');

SELECT setval('apps_id_seq', 13);

INSERT INTO change_log (id, change_date, app_name, change_type, from_version, to_version, environment, changed_by, approved_by, description, rollback) VALUES
(1, '2026-03-15', 'User Auth Service', 'Deployment', 'v2.2.0', 'v2.3.1', 'Production', 'Amit Sharma', 'Rahul Verma', 'JWT refresh token expiry fix', FALSE),
(2, '2026-03-10', 'Admin Dashboard', 'Deployment', 'v3.0.2', 'v3.1.0', 'Production', 'Priya Menon', 'Mehul Joshi', 'Role-based access control added', FALSE),
(3, '2026-03-08', 'Payment Gateway API', 'Hotfix', 'v1.5.1', 'v1.5.2', 'Production', 'Rahul Verma', 'Tanvi Singh', 'Timeout handling on 3rd party call', FALSE),
(4, '2026-03-05', 'CMS Platform', 'Deployment', 'v2.0.3', 'v2.0.4', 'Production', 'Mehul Joshi', 'Amit Sharma', 'Media library performance patch', FALSE),
(5, '2026-02-28', 'Reporting Service', 'Rollback', 'v3.0.0', 'v2.9.8', 'Production', 'Tanvi Singh', 'Divya Rao', 'High memory usage — rolled back', TRUE),
(6, '2026-03-22', 'Search Service', 'Initial Deploy', '—', 'v1.3.0', 'Development', 'Aakash Gupta', 'Karan Patel', 'New service first deploy to dev', FALSE),
(7, '2026-03-18', 'Notification Service', 'Deployment', 'v1.0.5', 'v1.1.0', 'Staging', 'Karan Patel', 'Priya Menon', 'Push notification template upgrades', FALSE);

SELECT setval('change_log_id_seq', 7);
