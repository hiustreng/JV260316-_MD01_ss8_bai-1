CREATE TABLE order_detail(
    id SERIAL PRIMARY KEY ,
    order_id INT,
    product_name Varchar(100),
    quantity INT,
    unit_price NUMERIC
);
CREATE OR REPLACE PROCEDURE calculate_order_total(
    order_id_input INT,
    INOUT total NUMERIC DEFAULT 0
)
    LANGUAGE plpgsql
AS $$
BEGIN
    SELECT SUM(quantity * unit_price)
    INTO total
    FROM order_detail
    WHERE order_id = order_id_input;
    IF total IS NULL THEN
        total := 0;
    END IF;
END;
$$;
CALL calculate_order_total(1, 0);