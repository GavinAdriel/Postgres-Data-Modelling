--DLL for users log cumulated fact table

CREATE TABLE users_cumulated(
    user_id TEXT,
    dates_active DATE[],
    date DATE,
    primary key (user_id, date)
);