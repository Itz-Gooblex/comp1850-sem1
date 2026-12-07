CREATE TABLE loyalty_accounts(
    account_id INTEGER,customer_id INTEGER,
    date_created TEXT CHECK (date_created LIKE '____-__-__'), 
    tier TEXT CHECK (tier IN ('Low', 'Mid', 'High'))
    PRIMARY KEY(account_id)
    FOREIGN KEY(customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE loyalty_transactions(
    order_id INTEGER,
    reward_id INTEGER,
    point_cost INTEGER CHECK(point_cost > 0),
    PRIMARY KEY(order_id, reward_id)
);

CREATE TABLE rewards(
    reward_id INTEGER,
    customer_id INTEGER,
    name TEXT NOT NULL, 
    point_cost INTEGER CHECK(point_cost > 0),
    tier_required TEXT,
    PRIMARY KEY(reward_id)
);