DROP TABLE IF EXISTS dim_addresses;
CREATE TABLE IF NOT EXISTS dim_addresses (
    address_id VARCHAR(255) -- Description for address_id,
    user_id VARCHAR(255) -- Description for user_id,
    city VARCHAR(255) -- Description for city,
    state VARCHAR(255) -- Description for state,
    FOREIGN KEY (address_id) REFERENCES address(id),
    FOREIGN KEY (user_id) REFERENCES user(id)
);


DROP TABLE IF EXISTS dim_addresses;
CREATE TABLE IF NOT EXISTS dim_addresses (
    address_id VARCHAR(255) -- Description for address_id,
    user_id VARCHAR(255) -- Description for user_id,
    city VARCHAR(255) -- Description for city,
    state VARCHAR(255) -- Description for state,
    FOREIGN KEY (address_id) REFERENCES address(id),
    FOREIGN KEY (user_id) REFERENCES user(id)
);


DROP TABLE IF EXISTS dim_categories;
CREATE TABLE IF NOT EXISTS dim_categories (
    category_id VARCHAR(255) -- Description for category_id,
    name VARCHAR(255) -- Description for name,
    FOREIGN KEY (category_id) REFERENCES category(id)
);


DROP TABLE IF EXISTS dim_categories;
CREATE TABLE IF NOT EXISTS dim_categories (
    category_id VARCHAR(255) -- Description for category_id,
    name VARCHAR(255) -- Description for name,
    FOREIGN KEY (category_id) REFERENCES category(id)
);


DROP TABLE IF EXISTS dim_coupons;
CREATE TABLE IF NOT EXISTS dim_coupons (
    coupon_id VARCHAR(255) -- Description for coupon_id,
    code VARCHAR(255) -- Description for code,
    discount VARCHAR(255) -- Description for discount,
    FOREIGN KEY (coupon_id) REFERENCES coupon(id)
);


DROP TABLE IF EXISTS dim_coupons;
CREATE TABLE IF NOT EXISTS dim_coupons (
    coupon_id VARCHAR(255) -- Description for coupon_id,
    code VARCHAR(255) -- Description for code,
    discount VARCHAR(255) -- Description for discount,
    FOREIGN KEY (coupon_id) REFERENCES coupon(id)
);


DROP TABLE IF EXISTS fact_orders;
CREATE TABLE IF NOT EXISTS fact_orders (
    order_id VARCHAR(255) -- Description for order_id,
    user_id VARCHAR(255) -- Description for user_id,
    product_id VARCHAR(255) -- Description for product_id,
    amount VARCHAR(255) -- Description for amount,
    FOREIGN KEY (order_id) REFERENCES order(id),
    FOREIGN KEY (user_id) REFERENCES user(id),
    FOREIGN KEY (product_id) REFERENCES product(id)
);


DROP TABLE IF EXISTS fact_orders;
CREATE TABLE IF NOT EXISTS fact_orders (
    order_id VARCHAR(255) -- Description for order_id,
    user_id VARCHAR(255) -- Description for user_id,
    product_id VARCHAR(255) -- Description for product_id,
    amount VARCHAR(255) -- Description for amount,
    FOREIGN KEY (order_id) REFERENCES order(id),
    FOREIGN KEY (user_id) REFERENCES user(id),
    FOREIGN KEY (product_id) REFERENCES product(id)
);


DROP TABLE IF EXISTS fact_order_coupons;
CREATE TABLE IF NOT EXISTS fact_order_coupons (
    order_coupon_id VARCHAR(255) -- Description for order_coupon_id,
    order_id VARCHAR(255) -- Description for order_id,
    coupon_id VARCHAR(255) -- Description for coupon_id,
    FOREIGN KEY (order_coupon_id) REFERENCES order_coupon(id),
    FOREIGN KEY (order_id) REFERENCES order(id),
    FOREIGN KEY (coupon_id) REFERENCES coupon(id)
);


DROP TABLE IF EXISTS fact_order_coupons;
CREATE TABLE IF NOT EXISTS fact_order_coupons (
    order_coupon_id VARCHAR(255) -- Description for order_coupon_id,
    order_id VARCHAR(255) -- Description for order_id,
    coupon_id VARCHAR(255) -- Description for coupon_id,
    FOREIGN KEY (order_coupon_id) REFERENCES order_coupon(id),
    FOREIGN KEY (order_id) REFERENCES order(id),
    FOREIGN KEY (coupon_id) REFERENCES coupon(id)
);


DROP TABLE IF EXISTS fact_payments;
CREATE TABLE IF NOT EXISTS fact_payments (
    payment_id VARCHAR(255) -- Description for payment_id,
    order_id VARCHAR(255) -- Description for order_id,
    amount VARCHAR(255) -- Description for amount,
    status VARCHAR(255) -- Description for status,
    FOREIGN KEY (payment_id) REFERENCES payment(id),
    FOREIGN KEY (order_id) REFERENCES order(id)
);


DROP TABLE IF EXISTS fact_payments;
CREATE TABLE IF NOT EXISTS fact_payments (
    payment_id VARCHAR(255) -- Description for payment_id,
    order_id VARCHAR(255) -- Description for order_id,
    amount VARCHAR(255) -- Description for amount,
    status VARCHAR(255) -- Description for status,
    FOREIGN KEY (payment_id) REFERENCES payment(id),
    FOREIGN KEY (order_id) REFERENCES order(id)
);


DROP TABLE IF EXISTS dim_products;
CREATE TABLE IF NOT EXISTS dim_products (
    product_id VARCHAR(255) -- Description for product_id,
    name VARCHAR(255) -- Description for name,
    category_id VARCHAR(255) -- Description for category_id,
    price VARCHAR(255) -- Description for price,
    FOREIGN KEY (product_id) REFERENCES product(id),
    FOREIGN KEY (category_id) REFERENCES category(id)
);


DROP TABLE IF EXISTS dim_products;
CREATE TABLE IF NOT EXISTS dim_products (
    product_id VARCHAR(255) -- Description for product_id,
    name VARCHAR(255) -- Description for name,
    category_id VARCHAR(255) -- Description for category_id,
    price VARCHAR(255) -- Description for price,
    FOREIGN KEY (product_id) REFERENCES product(id),
    FOREIGN KEY (category_id) REFERENCES category(id)
);


DROP TABLE IF EXISTS fact_reviews;
CREATE TABLE IF NOT EXISTS fact_reviews (
    review_id VARCHAR(255) -- Description for review_id,
    product_id VARCHAR(255) -- Description for product_id,
    user_id VARCHAR(255) -- Description for user_id,
    rating VARCHAR(255) -- Description for rating,
    comment VARCHAR(255) -- Description for comment,
    FOREIGN KEY (review_id) REFERENCES review(id),
    FOREIGN KEY (product_id) REFERENCES product(id),
    FOREIGN KEY (user_id) REFERENCES user(id)
);


DROP TABLE IF EXISTS fact_reviews;
CREATE TABLE IF NOT EXISTS fact_reviews (
    review_id VARCHAR(255) -- Description for review_id,
    product_id VARCHAR(255) -- Description for product_id,
    user_id VARCHAR(255) -- Description for user_id,
    rating VARCHAR(255) -- Description for rating,
    comment VARCHAR(255) -- Description for comment,
    FOREIGN KEY (review_id) REFERENCES review(id),
    FOREIGN KEY (product_id) REFERENCES product(id),
    FOREIGN KEY (user_id) REFERENCES user(id)
);


DROP TABLE IF EXISTS fact_sample_data;
CREATE TABLE IF NOT EXISTS fact_sample_data (
    id VARCHAR(255) -- Description for id,
    name VARCHAR(255) -- Description for name,
    age VARCHAR(255) -- Description for age,
    city VARCHAR(255) -- Description for city
);


DROP TABLE IF EXISTS fact_sample_data;
CREATE TABLE IF NOT EXISTS fact_sample_data (
    id VARCHAR(255) -- Description for id,
    name VARCHAR(255) -- Description for name,
    age VARCHAR(255) -- Description for age,
    city VARCHAR(255) -- Description for city
);


DROP TABLE IF EXISTS fact_shipments;
CREATE TABLE IF NOT EXISTS fact_shipments (
    shipment_id VARCHAR(255) -- Description for shipment_id,
    order_id VARCHAR(255) -- Description for order_id,
    address_id VARCHAR(255) -- Description for address_id,
    status VARCHAR(255) -- Description for status,
    FOREIGN KEY (shipment_id) REFERENCES shipment(id),
    FOREIGN KEY (order_id) REFERENCES order(id),
    FOREIGN KEY (address_id) REFERENCES address(id)
);


DROP TABLE IF EXISTS fact_shipments;
CREATE TABLE IF NOT EXISTS fact_shipments (
    shipment_id VARCHAR(255) -- Description for shipment_id,
    order_id VARCHAR(255) -- Description for order_id,
    address_id VARCHAR(255) -- Description for address_id,
    status VARCHAR(255) -- Description for status,
    FOREIGN KEY (shipment_id) REFERENCES shipment(id),
    FOREIGN KEY (order_id) REFERENCES order(id),
    FOREIGN KEY (address_id) REFERENCES address(id)
);


DROP TABLE IF EXISTS dim_users;
CREATE TABLE IF NOT EXISTS dim_users (
    user_id VARCHAR(255) -- Description for user_id,
    name VARCHAR(255) -- Description for name,
    email VARCHAR(255) -- Description for email,
    FOREIGN KEY (user_id) REFERENCES user(id)
);


DROP TABLE IF EXISTS dim_users;
CREATE TABLE IF NOT EXISTS dim_users (
    user_id VARCHAR(255) -- Description for user_id,
    name VARCHAR(255) -- Description for name,
    email VARCHAR(255) -- Description for email,
    FOREIGN KEY (user_id) REFERENCES user(id)
);
