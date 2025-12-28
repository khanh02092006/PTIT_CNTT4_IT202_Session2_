
DROP DATABASE IF EXISTS ex8_ss02_it202;

CREATE DATABASE ex8_ss02_it202;
USE ex8_ss02_it202;

CREATE TABLE customer (
    customer_id CHAR(10) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    cccd VARCHAR(12) NOT NULL,
    phone VARCHAR(15) NOT NULL,

    CONSTRAINT pk_customer PRIMARY KEY (customer_id),
    CONSTRAINT uq_customer_cccd UNIQUE (cccd),
    CONSTRAINT uq_customer_phone UNIQUE (phone)
);

CREATE TABLE account (
    account_id CHAR(12) NOT NULL,
    customer_id CHAR(10) NOT NULL,
    balance DECIMAL(15,2) NOT NULL DEFAULT 0,

    CONSTRAINT pk_account PRIMARY KEY (account_id),
    CONSTRAINT fk_account_customer FOREIGN KEY (customer_id)
        REFERENCES customer(customer_id),
    CONSTRAINT chk_account_balance CHECK (balance >= 0)
);

CREATE TABLE partner (
    partner_id CHAR(10) NOT NULL,
    partner_name VARCHAR(100) NOT NULL,

    CONSTRAINT pk_partner PRIMARY KEY (partner_id)
);


CREATE TABLE tuition_bill (
    bill_id CHAR(12) NOT NULL,
    partner_id CHAR(10) NOT NULL,
    customer_id CHAR(10) NOT NULL,
    amount DECIMAL(15,2) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'UNPAID',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_tuition_bill PRIMARY KEY (bill_id),
    CONSTRAINT fk_bill_partner FOREIGN KEY (partner_id)
        REFERENCES partner(partner_id),
    CONSTRAINT fk_bill_customer FOREIGN KEY (customer_id)
        REFERENCES customer(customer_id),
    CONSTRAINT chk_bill_amount CHECK (amount > 0)
);


CREATE TABLE transaction (
    transaction_id CHAR(15) NOT NULL,
    account_id CHAR(12) NOT NULL,
    bill_id CHAR(12) NOT NULL,
    amount DECIMAL(15,2) NOT NULL,
    transaction_status VARCHAR(20) NOT NULL DEFAULT 'PENDING',
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_transaction PRIMARY KEY (transaction_id),
    CONSTRAINT fk_transaction_account FOREIGN KEY (account_id) REFERENCES account(account_id),
    CONSTRAINT fk_transaction_bill FOREIGN KEY (bill_id)  REFERENCES tuition_bill(bill_id),
    CONSTRAINT uq_transaction_bill UNIQUE (bill_id),
    CONSTRAINT chk_transaction_amount CHECK (amount > 0)
);
