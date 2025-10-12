INSERT INTO MEMBERS (NAME, EMAIL, JOIN_DATE, IS_ACTIVE, ROLE) VALUES
('John Doe', 'john.doe@example.com', '2025-01-01 09:00:00', TRUE, 0),
('Jane Smith', 'jane.smith@example.com', '2025-01-15 09:00:00', TRUE, 1),
('Alice Johnson', 'alice.johnson@example.com', '2025-02-01 09:00:00', TRUE, 0);

INSERT INTO TIMECARD (MEMBER_ID, DATE, CHECK_IN, CHECK_OUT) VALUES
(1, '2025-03-01', '2025-03-01 09:00:00', '2025-03-01 17:00:00'),
(1, '2025-03-02', '2025-03-02 09:15:00', '2025-03-02 17:05:00'),
(2, '2025-03-01', '2025-03-01 08:45:00', '2025-03-01 16:45:00'),
(3, '2025-03-01', '2025-03-01 09:30:00', '2025-03-01 17:30:00');

INSERT INTO PAYROLL (MEMBER_ID, PAY_DATE, AMOUNT) VALUES
(1, '2025-03-15', 1500.00),
(2, '2025-03-15', 2000.00),
(3, '2025-03-15', 1800.00);

INSERT INTO LEAVE_REQUESTS (MEMBER_ID, START_DATE, END_DATE, STATUS) VALUES
(1, '2025-04-01', '2025-04-05', 0),
(2, '2025-04-10', '2025-04-12', 1),
(3, '2025-04-15', '2025-04-20', 2);

INSERT INTO CALENDAR_EVENTS (TITLE, DESCRIPTION, START_TIME, END_TIME, IS_ALL_DAY) VALUES
('Team Meeting', 'Monthly team meeting to discuss project updates.', '2025-03-05 10:00:00', '2025-03-05 11:00:00', FALSE),
('Company Holiday', 'Public holiday observed by the company.', '2025-04-01 00:00:00', '2025-04-01 23:59:59', TRUE),
('Project Deadline', 'Final deadline for the current project phase.', '2025-03-31 17:00:00', '2025-03-31 17:00:00', FALSE),
('John Doe Leave', 'John Doe is on leave.', '2025-04-01 00:00:00', '2025-04-05 23:59:59', TRUE);