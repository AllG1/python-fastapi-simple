CREATE TABLE members (
    id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name        VARCHAR(100) NOT NULL,
    email       VARCHAR(100) UNIQUE NOT NULL,
    join_date   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    leave_date  TIMESTAMP,
    is_active   BOOLEAN DEFAULT TRUE,
    role        SMALLINT DEFAULT 0
);

COMMENT ON TABLE members IS 'Table to store member information';
COMMENT ON COLUMN members.id IS 'Unique identifier for each member';
COMMENT ON COLUMN members.name IS 'Full name of the member';
COMMENT ON COLUMN members.email IS 'Email address of the member';
COMMENT ON COLUMN members.join_date IS 'Date when the member joined';
COMMENT ON COLUMN members.leave_date IS 'Date when the member left';
COMMENT ON COLUMN members.is_active IS 'Indicates if the member is currently active';
COMMENT ON COLUMN members.role IS '0: User, 1: Admin, 2: Super Admin';

CREATE TABLE timecard (
    id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    member_id   INTEGER NOT NULL REFERENCES members(id),
    date        DATE NOT NULL,
    check_in    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    check_out   TIMESTAMP
);

COMMENT ON TABLE timecard IS 'Table to store timecard entries for members';
COMMENT ON COLUMN timecard.id IS 'Unique identifier for each timecard entry';
COMMENT ON COLUMN timecard.member_id IS 'Reference to the member';
COMMENT ON COLUMN timecard.date IS 'Date of the timecard entry';
COMMENT ON COLUMN timecard.check_in IS 'Check-in time';
COMMENT ON COLUMN timecard.check_out IS 'Check-out time';

CREATE TABLE payroll (
    id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    member_id   INTEGER NOT NULL REFERENCES members(id),
    pay_date    DATE NOT NULL,
    amount      NUMERIC(10, 2) NOT NULL
);

COMMENT ON TABLE payroll IS 'Table to store payroll information for members';
COMMENT ON COLUMN payroll.id IS 'Unique identifier for each payroll entry';
COMMENT ON COLUMN payroll.member_id IS 'Reference to the member';
COMMENT ON COLUMN payroll.pay_date IS 'Date of the payroll';
COMMENT ON COLUMN payroll.amount IS 'Amount paid';


CREATE TABLE leave_requests (
    id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    member_id   INTEGER NOT NULL REFERENCES members(id),
    start_date  DATE NOT NULL,
    end_date    DATE NOT NULL,
    status      SMALLINT DEFAULT 0
);

COMMENT ON TABLE leave_requests IS 'Table to store leave requests from members';
COMMENT ON COLUMN leave_requests.id IS 'Unique identifier for each leave request';
COMMENT ON COLUMN leave_requests.member_id IS 'Reference to the member';
COMMENT ON COLUMN leave_requests.start_date IS 'Start date of the leave';
COMMENT ON COLUMN leave_requests.end_date IS 'End date of the leave';
COMMENT ON COLUMN leave_requests.status IS '0: Pending, 1: Approved, 2: Rejected';


CREATE TABLE notifications (
    id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    member_id   INTEGER NOT NULL REFERENCES members(id),
    message     VARCHAR(1000) NOT NULL,
    is_read     BOOLEAN DEFAULT FALSE,
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

COMMENT ON TABLE notifications IS 'Table to store notifications for members';
COMMENT ON COLUMN notifications.id IS 'Unique identifier for each notification';
COMMENT ON COLUMN notifications.member_id IS 'Reference to the member';
COMMENT ON COLUMN notifications.message IS 'Notification message';
COMMENT ON COLUMN notifications.is_read IS 'Indicates if the notification has been read';
COMMENT ON COLUMN notifications.created_at IS 'Timestamp when the notification was created';


CREATE TABLE calendar_events (
    id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title       VARCHAR(255) NOT NULL,
    description VARCHAR(1000),
    start_time  TIMESTAMP NOT NULL,
    end_time    TIMESTAMP NOT NULL,
    is_all_day  BOOLEAN DEFAULT FALSE
);

COMMENT ON TABLE calendar_events IS 'Table to store calendar events';
COMMENT ON COLUMN calendar_events.id IS 'Unique identifier for each calendar event';
COMMENT ON COLUMN calendar_events.title IS 'Title of the event';
COMMENT ON COLUMN calendar_events.description IS 'Description of the event';
COMMENT ON COLUMN calendar_events.start_time IS 'Start time of the event';
COMMENT ON COLUMN calendar_events.end_time IS 'End time of the event';
COMMENT ON COLUMN calendar_events.is_all_day IS 'Indicates if the event lasts all day';
