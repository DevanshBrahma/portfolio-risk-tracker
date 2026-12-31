CREATE TABLE users (
    id            SERIAL PRIMARY KEY,
    email         VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    created_at    TIMESTAMP DEFAULT NOW()
);

CREATE TABLE stocks (
    id     SERIAL PRIMARY KEY,
    symbol VARCHAR(20) UNIQUE NOT NULL,
    name   VARCHAR(100) NOT NULL,
    sector VARCHAR(50)
);

CREATE TABLE transactions (
    id         SERIAL PRIMARY KEY,
    user_id    INT NOT NULL REFERENCES users(id),
    stock_id   INT NOT NULL REFERENCES stocks(id),
    type       VARCHAR(4) NOT NULL CHECK (type IN ('BUY','SELL')),
    quantity   INT NOT NULL CHECK (quantity > 0),
    price      NUMERIC(12,2) NOT NULL CHECK (price > 0),
    trade_date DATE NOT NULL
);

CREATE TABLE prices (
     stock_id INT NOT NULL REFERENCES stocks(id),
     price_date DATE NOT NULL,
     close_price NUMERIC(12,2) NOT NULL CHECK(close_price>0),
    PRIMARY KEY(stock_id,price_date)
);