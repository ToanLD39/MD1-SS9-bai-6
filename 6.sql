CREATE OR REPLACE FUNCTION update_product_price(p_category_id INT, p_increase_percent NUMERIC)
RETURNS VOID AS $$
DECLARE
    product_record RECORD;
BEGIN
    -- Cập nhật giá cho tất cả sản phẩm trong category_id
    FOR product_record IN
        SELECT product_id, price
        FROM Products
        WHERE category_id = p_category_id
    LOOP
        UPDATE Products
        SET price = price * (1 + p_increase_percent / 100)
        WHERE product_id = product_record.product_id;
    END LOOP;
END;
$$ LANGUAGE plpgsql;

CALL update_product_price(1, 10);

SELECT * FROM Products WHERE category_id = 1;
