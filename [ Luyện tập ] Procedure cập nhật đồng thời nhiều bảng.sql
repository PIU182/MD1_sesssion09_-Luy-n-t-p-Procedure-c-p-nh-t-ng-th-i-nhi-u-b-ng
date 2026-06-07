CREATE  TABLE customers (
    customer_id SERIAL PRIMARY KEY ,
    name VARCHAR(100),
    total_spent NUMERIC(10, 2)
);

CREATE  TABLE orders (
    order_id SERIAL PRIMARY KEY ,
    customer_id INT REFERENCES customers(customer_id),
    total_amount NUMERIC(10 ,2)
);
INSERT INTO customers (name, total_spent) VALUES
    ('Nguyen Van A', 0),
    ('Tran Thi B', 0),
    ('Le Van C', 0);

CREATE OR REPLACE PROCEDURE add_order_and_update_customer(p_customer_id INT, p_amount NUMERIC(10, 2))
LANGUAGE plpgsql
AS $$
DECLARE
    v_customer_id INT;
BEGIN
    SELECT c.customer_id INTO v_customer_id FROM customers c
    WHERE c.customer_id = p_customer_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Customer not found';
    end if;

    INSERT INTO orders(customer_id, total_amount) VALUES
        (p_customer_id, p_amount);

    UPDATE customers
    SET total_spent = total_spent + p_amount
    WHERE customer_id = p_customer_id;

    EXCEPTION
    WHEN others THEN
    RAISE NOTICE 'Loi them don hang %', SQLERRM;
    ROLLBACK;
end;
$$;

CALL add_order_and_update_customer(2, 30);